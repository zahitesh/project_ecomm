# E-Commerce Microservices Platform (`project_ecomm`)

A modular, event-driven e-commerce backend built with **Java 21**, **Spring Boot 4.2.0**, **MySQL 8.4**, **MongoDB**, and **Apache Kafka**. Each microservice lives in its own dedicated Git repository and is wired into this superproject via **Git submodules** alongside a shared `docker-compose.yml` for local infrastructure.

---

## Table of Contents

- [Microservices Overview](#microservices-overview)
- [Architecture & Service Interactions](#architecture--service-interactions)
- [Infrastructure Stack (`docker-compose.yml`)](#infrastructure-stack-docker-composeyml)
- [Cloning with Submodules](#cloning-with-submodules)
- [How to Run the Project Locally](#how-to-run-the-project-locally)
  - [1. Prerequisites](#1-prerequisites)
  - [2. Start Infrastructure (MySQL, MongoDB, Kafka, Kafka UI)](#2-start-infrastructure-mysql-mongodb-kafka-kafka-ui)
  - [3. Build All Microservices](#3-build-all-microservices)
  - [4. Start All Microservices](#4-start-all-microservices)
  - [5. Verify Services & Kafka UI](#5-verify-services--kafka-ui)
- [End-to-End Smoke Test (cURL)](#end-to-end-smoke-test-curl)
- [Restoring the Pre-Seeded Data Dump (`data-dump/`)](#restoring-the-pre-seeded-data-dump-data-dump)
  - [1. Restore MySQL Databases](#1-restore-mysql-databases)
  - [2. Restore MongoDB (`cartservice`)](#2-restore-mongodb-cartservice)
  - [3. Recreate & Inspect / Replay Kafka Topics](#3-recreate--inspect--replay-kafka-topics)
- [Shared Security & Configuration](#shared-security--configuration)
- [Useful Submodule Commands](#useful-submodule-commands)
- [Stopping the Platform](#stopping-the-platform)

---

## Microservices Overview

| Module | Port | Data Store / Cache | Responsibilities | Repository |
|---|---|---|---|---|
| [`usermanagementservice`](./usermanagementservice/README.md) | `8083` | MySQL (`user_management`) | Registration, login, JWT (`HS256`) + session auth, social login/linking, profile & password reset, Kafka user verification | [zahitesh/usermanagementservice](https://github.com/zahitesh/usermanagementservice) |
| [`productcatalougeservice`](./productcatalougeservice/README.md) | `8082` | MySQL (`productcatalog`) + Optional Elasticsearch | Categories, product catalog, filtering/sorting, stock adjustment API, dynamic SVG artwork, seeded sample data | [zahitesh/productcatalougeservice](https://github.com/zahitesh/productcatalougeservice) |
| [`cartservice`](./cartservice/README.md) | `8081` | MongoDB (`cartservice`) + In-memory TTL cache | Persistent shopping carts, live price/stock sync, shipping/tax calculation, checkout orchestration | [zahitesh/cartservice](https://github.com/zahitesh/cartservice) |
| [`paymentservice`](./paymentservice/README.md) | `8084` | MySQL (`payment_service`) | Multi-method payment processing, mock gateways (`MOCK_STRIPE`, `MOCK_RAZORPAY`, `MOCK_BANK_NET`, `MOCK_COD`), receipts, audit logs, refunds | [zahitesh/paymentservice](https://github.com/zahitesh/paymentservice) |
| [`ordermanagementservice`](./ordermanagementservice/README.md) | `8085` | MySQL (`order_management`) | Upfront stock reservation & compensation, order creation, tracking milestones, cancellation, async saga orchestration | [zahitesh/ordermanagementservice](https://github.com/zahitesh/ordermanagementservice) |
| [`notificationservice`](./notificationservice/README.md) | `8086` | MySQL (`notification_service`) | Consumes Kafka events (`user.events`, `payment.events`, `order.status.updated`), idempotent mock SES/SNS dispatch & logs | [zahitesh/notificationservice](https://github.com/zahitesh/notificationservice) |

---

## Architecture & Service Interactions

```text
                        ┌────────────────────────────┐
                        │  usermanagementservice     │ :8083 (MySQL: user_management)
                        │  JWT Auth & User Profiles  │
                        └─────────────┬──────────────┘
                                      │ Kafka: user.events /
                                      │ order.user.verification.requested
┌──────────────────┐   REST    ┌──────▼──────┐   REST    ┌──────────────────────────┐
│ productcatalouge │◄──────────┤ cartservice ├──────────►│ ordermanagementservice   │
│ service   :8082  │◄──────────┤   :8081     │           │         :8085            │
│ (MySQL/ES)       │ stock/adj └──────┬──────┘           │   (MySQL: order_mgmt)    │
└──────────────────┘                  │                  └──────┬─────────┬─────────┘
                                      │ Kafka:                  │         │
                                      │ cart.events     Kafka:  │         │ Kafka:
                                      │                 order.  │         │ order.status.updated
                                      ▼                 payment.│         ▼
                             ┌─────────────────┐        req     │  ┌─────────────────────┐
                             │  Apache Kafka   │◄───────────────┘  │ notificationservice │
                             │     :9092       │──────────────────►│        :8086        │
                             └────────▲────────┘  payment.events   │ (MySQL: notif_svc)  │
                                      │                            └─────────────────────┘
                             ┌────────┴────────┐
                             │ paymentservice  │
                             │     :8084       │
                             │ (MySQL: payment)│
                             └─────────────────┘
```

### Kafka Topics

| Topic | Producer(s) | Consumer(s) | Purpose |
|---|---|---|---|
| `user.events` | `usermanagementservice` | `ordermanagementservice`, `notificationservice` | `USER_REGISTERED`, `PASSWORD_RESET_REQUESTED`, verification outcomes |
| `cart.events` | `cartservice` | Analytics / listeners | `CART_ITEM_ADDED`, `CART_ITEM_UPDATED`, `CART_ITEM_REMOVED`, `CART_CLEARED` |
| `order.user.verification.requested` | `ordermanagementservice` | `usermanagementservice` | Async user verification check on order creation |
| `order.payment.requested` | `ordermanagementservice` | `paymentservice` | Triggers async payment processing at checkout |
| `payment.events` | `paymentservice` | `ordermanagementservice`, `notificationservice` | `PAYMENT_CONFIRMED`, `PAYMENT_FAILED`, `PAYMENT_REFUNDED` |
| `order.status.updated` | `ordermanagementservice` | `usermanagementservice`, `notificationservice` | Order confirmation, shipping, delivery, and cancellation updates |

---

## Infrastructure Stack (`docker-compose.yml`)

| Service | Container | Host Port | Credentials / UI |
|---|---|---|---|
| MySQL `8.4` | `mysql` | `3306` | `root` / `rootpassword` (schemas auto-created via `createDatabaseIfNotExist=true`) |
| MongoDB | `mongodb` | `27017` | `admin` / `secretpassword` (`authSource=admin`) |
| Apache Kafka (KRaft) | `kafka` | `9092` | Bootstrap: `localhost:9092` |
| Kafka UI | `kafka-ui` | `8080` | Web UI at `http://localhost:8080` |

---

## Cloning with Submodules

Clone the superproject together with all 6 microservice submodules:

```bash
git clone --recurse-submodules https://github.com/zahitesh/project_ecomm.git
cd project_ecomm
```

If you already cloned without `--recurse-submodules`:

```bash
git submodule update --init --recursive
```

---

## How to Run the Project Locally

### 1. Prerequisites

- **Java 21** (`java -version`)
- **Docker** and **Docker Compose** (`docker compose version`)
- **curl** & **python3** / **jq** *(optional, for smoke testing)*

### 2. Start Infrastructure (MySQL, MongoDB, Kafka, Kafka UI)

From the root directory (`project_ecomm`):

```bash
docker compose up -d
```

Wait until containers are healthy:

```bash
docker compose ps
```

### 3. Build All Microservices

Build executable JARs for all 6 modules:

```bash
for svc in usermanagementservice productcatalougeservice cartservice paymentservice ordermanagementservice notificationservice; do
  echo "Building $svc..."
  (cd "$svc" && ./gradlew clean bootJar) || exit 1
done
```

### 4. Start All Microservices

Start the services in dependency order (either in separate terminals using `./gradlew bootRun`, or using the packaged JARs below):

#### Option A: Start All Services in Background with Log Files

```bash
mkdir -p logs

java -jar usermanagementservice/build/libs/usermanagementservice-0.0.1-SNAPSHOT.jar > logs/usermanagementservice.log 2>&1 &
java -jar productcatalougeservice/build/libs/productcatalougeservice-0.0.1-SNAPSHOT.jar > logs/productcatalougeservice.log 2>&1 &
java -jar paymentservice/build/libs/paymentservice-0.0.1-SNAPSHOT.jar > logs/paymentservice.log 2>&1 &
java -jar ordermanagementservice/build/libs/ordermanagementservice-0.0.1-SNAPSHOT.jar > logs/ordermanagementservice.log 2>&1 &
java -jar cartservice/build/libs/cartservice-0.0.1-SNAPSHOT.jar > logs/cartservice.log 2>&1 &
java -jar notificationservice/build/libs/notificationservice-0.0.1-SNAPSHOT.jar > logs/notificationservice.log 2>&1 &
```

#### Option B: Run Individually via Gradle (`bootRun`)

Run each in its own terminal tab:

```bash
# Terminal 1 — User Management (:8083)
cd usermanagementservice && ./gradlew bootRun

# Terminal 2 — Product Catalog (:8082, seeds 6 categories & 15 products automatically)
cd productcatalougeservice && ./gradlew bootRun

# Terminal 3 — Payment Service (:8084, seeds 4 mock gateways automatically)
cd paymentservice && ./gradlew bootRun

# Terminal 4 — Order Management (:8085)
cd ordermanagementservice && ./gradlew bootRun

# Terminal 5 — Cart Service (:8081)
cd cartservice && ./gradlew bootRun

# Terminal 6 — Notification Service (:8086)
cd notificationservice && ./gradlew bootRun
```

### 5. Verify Services & Kafka UI

Check that all ports are listening and inspect Kafka topics at `http://localhost:8080`:

```bash
for port in 8083 8082 8084 8085 8081 8086; do
  echo -n "Port $port: "
  lsof -iTCP:$port -sTCP:LISTEN -Pn >/dev/null && echo "UP" || echo "DOWN"
done
```

---

## End-to-End Smoke Test (cURL)

Once all 6 services are up, verify the full lifecycle from user registration to order confirmation and notification delivery:

### 1. Register a User (`:8083`)
```bash
curl -sS -X POST http://localhost:8083/api/v1/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "alice@example.com",
    "password": "StrongPass1!",
    "firstName": "Alice",
    "lastName": "Smith",
    "phoneNumber": "+1-555-0100"
  }'
```
Copy `id` (as `USER_ID`) and `accessToken` (as `TOKEN`) from the JSON response:

```bash
USER_ID="<USER_UUID_FROM_REGISTER>"
TOKEN="<ACCESS_TOKEN_FROM_REGISTER>"
```

### 2. Browse Seeded Products (`:8082`)
```bash
curl -sS "http://localhost:8082/api/v1/products?page=0&size=5"
```

### 3. Add Product `1` to Cart (`:8081`)
```bash
curl -sS -X POST "http://localhost:8081/api/v1/carts/${USER_ID}/items" \
  -H "Authorization: Bearer ${TOKEN}" \
  -H "Content-Type: application/json" \
  -d '{
    "productId": 1,
    "quantity": 1
  }'
```

### 4. Checkout Cart (`:8081` -> `:8085` -> `:8082` + Kafka -> `:8084`)
```bash
curl -sS -X POST "http://localhost:8081/api/v1/carts/${USER_ID}/checkout" \
  -H "Authorization: Bearer ${TOKEN}" \
  -H "Content-Type: application/json" \
  -d '{
    "deliveryAddress": {
      "fullName": "Alice Smith",
      "phoneNumber": "+1-555-0100",
      "email": "alice@example.com",
      "addressLine1": "221B Baker Street",
      "city": "London",
      "state": "Greater London",
      "postalCode": "NW1 6XE",
      "country": "UK"
    },
    "payment": {
      "method": "CREDIT_CARD",
      "cardHolderName": "Alice Smith",
      "cardLast4": "4242",
      "cardBrand": "VISA",
      "expiryMonth": 12,
      "expiryYear": 2028,
      "preferredGateway": "MOCK_STRIPE"
    }
  }'
```
Copy `orderNumber` from the checkout response (`ORDER_NUMBER="ORD-..."`).

### 5. Verify Confirmed Order, Payment Receipt, Tracking Update & Notifications
```bash
ORDER_NUMBER="<ORD_NUMBER_FROM_CHECKOUT>"

# Check Order status & confirmation (:8085) — transitions to CONFIRMED via Kafka payment.events
curl -sS "http://localhost:8085/api/v1/orders/${ORDER_NUMBER}" \
  -H "Authorization: Bearer ${TOKEN}" \
  -H "X-User-Id: ${USER_ID}"

# Check Payment & Receipt (:8084)
curl -sS "http://localhost:8084/api/v1/payments/order/${ORDER_NUMBER}/receipt" \
  -H "Authorization: Bearer ${TOKEN}"

# Advance delivery milestone to DELIVERED (:8085)
curl -sS -X PATCH "http://localhost:8085/api/v1/orders/${ORDER_NUMBER}/tracking" \
  -H "Authorization: Bearer ${TOKEN}" \
  -H "Content-Type: application/json" \
  -d '{
    "status": "DELIVERED",
    "location": "London - Customer Address",
    "description": "Delivered to recipient",
    "updatedBy": "courier"
  }'

# Check User Notifications (:8086) — welcome, payment confirmation, and order status alerts
curl -sS "http://localhost:8086/api/v1/notifications/user/${USER_ID}" \
  -H "Authorization: Bearer ${TOKEN}"
```

---

## Restoring the Pre-Seeded Data Dump (`data-dump/`)

The repository includes a complete snapshot of sample **MySQL**, **MongoDB**, and **Kafka** state under [`data-dump/`](./data-dump/README.md) (seeded catalog products, users, carts, orders, payments, receipts, notifications, and domain event logs).

Run the steps below **after `docker compose up -d`** (when the `mysql`, `mongodb`, and `kafka` containers are healthy) and **before** starting the Spring Boot microservices cleanly, or whenever you want to reset local state to this snapshot.

### 1. Restore MySQL Databases

Restores `app_db`, `user_management`, `productcatalog`, `order_management`, `payment_service`, and `notification_service`:

```bash
# Restore all 6 MySQL schemas at once
docker exec -i mysql mysql -uroot -prootpassword < data-dump/mysql/all_databases.sql
```

Or restore a single service schema individually:

```bash
docker exec -i mysql mysql -uroot -prootpassword -e "CREATE DATABASE IF NOT EXISTS productcatalog;"
docker exec -i mysql mysql -uroot -prootpassword productcatalog < data-dump/mysql/productcatalog.sql
```

Verify restored tables:

```bash
docker exec mysql mysql -uroot -prootpassword -e "SELECT table_schema, table_name, table_rows FROM information_schema.tables WHERE table_schema IN ('user_management','productcatalog','order_management','payment_service','notification_service') ORDER BY table_schema, table_name;"
```

### 2. Restore MongoDB (`cartservice`)

Restore the compressed `mongodump` archive (`carts` collection with sample carts, plus `orders`):

```bash
docker cp data-dump/mongodb/cartservice.archive.gz mongodb:/tmp/cartservice.archive.gz
docker exec mongodb mongorestore \
  -u admin -p secretpassword \
  --authenticationDatabase admin \
  --gzip --archive=/tmp/cartservice.archive.gz --drop
docker exec mongodb rm -f /tmp/cartservice.archive.gz
```

*(Alternatively, inspect human-readable Extended JSON documents in [`data-dump/mongodb/json/carts.json`](./data-dump/mongodb/json/carts.json).)*

### 3. Recreate & Inspect / Replay Kafka Topics

Create the 6 domain topics matching [`data-dump/kafka/topics_describe.txt`](./data-dump/kafka/topics_describe.txt) (3 partitions each, replication factor 1):

```bash
for topic in cart.events order.payment.requested order.status.updated order.user.verification.requested payment.events user.events; do
  docker exec kafka /opt/kafka/bin/kafka-topics.sh \
    --bootstrap-server localhost:9092 \
    --create --if-not-exists \
    --topic "$topic" \
    --partitions 3 --replication-factor 1
done
```

> **Optional Kafka Replay:** The MySQL dump already includes `processed_kafka_events` and `notifications.source_event_id`, so Kafka consumers deduplicate already-processed events. If you also want the Kafka topics in Kafka UI (`http://localhost:8080`) populated with the historical event stream from [`data-dump/kafka/topics/`](./data-dump/kafka/topics/), replay `key:json` pairs:

```bash
for log in data-dump/kafka/topics/*.log; do
  topic=$(basename "$log" .log)
  echo "Replaying $topic..."
  awk -F'\t' '{print $4 "\t" $5}' "$log" | docker exec -i kafka /opt/kafka/bin/kafka-console-producer.sh \
    --bootstrap-server localhost:9092 \
    --topic "$topic" \
    --property parse.key=true \
    --property key.separator=$'\t'
done
```

---

## Shared Security & Configuration

All services share consistent defaults out of the box so cross-service JWT validation and internal service calls work immediately without extra setup:

| Variable | Default Value | Used By |
|---|---|---|
| `JWT_SECRET` | `scaler-ecomm-super-secret-jwt-key-2026` | All 6 services (`HS256` token signing & verification) |
| `INTERNAL_SERVICE_SECRET` | `scaler-ecomm-internal-secret-2026` | `productcatalougeservice`, `cartservice`, `paymentservice`, `ordermanagementservice`, `notificationservice` (`X-Internal-Service-Secret`) |
| `SECURITY_REQUIRE_AUTH` | `true` | Enforce JWT / internal secret across services |
| `KAFKA_BOOTSTRAP_SERVERS` | `localhost:9092` | `usermanagementservice`, `cartservice`, `paymentservice`, `ordermanagementservice`, `notificationservice` |

---

## Useful Submodule Commands

```bash
# Check commit & branch status across all submodules
git submodule foreach 'echo "=== $name ===" && git status -s && git log -n 1 --oneline'

# Pull latest main for every submodule
git submodule update --remote --merge
```

---

## Stopping the Platform

```bash
# Stop background Spring Boot processes (if started via Option A)
pkill -f 'build/libs/.*service-0\.0\.1-SNAPSHOT\.jar'

# Stop Docker containers (add -v to wipe database/Kafka volumes)
docker compose down
```
