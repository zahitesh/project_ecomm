# Data Dump Snapshot (`data-dump`)

Local snapshot of **MySQL**, **MongoDB**, and **Apache Kafka** data exported from the `scaler_ecomm` Docker stack (`mysql`, `mongodb`, `kafka`).

> **Note on MySQL credentials**: `root` / `password` returned `ERROR 1045 (Access denied)` on the running `mysql` container, so MySQL dumps were taken using `root` / `rootpassword` (as defined in [docker-compose.yml](../docker-compose.yml)).

---

## Directory Layout

- `mysql/`
  - [all_databases.sql](./mysql/all_databases.sql) — combined dump (`--hex-blob --single-transaction --routines --triggers --events`) of `app_db`, `notification_service`, `order_management`, `payment_service`, `productcatalog`, and `user_management`
  - Individual schema dumps: `user_management.sql`, `productcatalog.sql`, `order_management.sql`, `payment_service.sql`, `notification_service.sql`, `app_db.sql`
  - [mysql_table_summary.txt](./mysql/mysql_table_summary.txt) — row counts snapshot per table
- `mongodb/`
  - `bson/cartservice/` — `mongodump` BSON + metadata backup (`carts`: 8 documents, `orders`: 0 documents)
  - [cartservice.archive.gz](./mongodb/cartservice.archive.gz) — compressed single-file `mongodump` archive
  - `json/` — human-readable Extended JSON exports (`carts.json`, `orders.json`)
- `kafka/`
  - [topics_describe.txt](./kafka/topics_describe.txt) — partition/ISR metadata for all 6 user topics
  - [topics_offsets_all.txt](./kafka/topics_offsets_all.txt) — end offsets per partition
  - [consumer_groups.txt](./kafka/consumer_groups.txt) — consumer group offsets & lag
  - `topics/` — clean tab-separated records (`CreateTime`, `Partition`, `Offset`, `Key`, `JSON Value`) consumed from beginning:
    - `cart.events.log` (1 record)
    - `order.payment.requested.log` (10 records)
    - `order.status.updated.log` (47 records)
    - `order.user.verification.requested.log` (10 records)
    - `payment.events.log` (11 records)
    - `user.events.log` (17 records)

---

## Restore Commands

### 1. Restore MySQL (`all_databases.sql`)
```bash
docker exec -i mysql mysql -uroot -prootpassword < data-dump/mysql/all_databases.sql
```

### 2. Restore MongoDB (`cartservice.archive.gz`)
```bash
docker cp data-dump/mongodb/cartservice.archive.gz mongodb:/tmp/cartservice.archive.gz
docker exec mongodb mongorestore \
  -u admin -p secretpassword \
  --authenticationDatabase admin \
  --gzip --archive=/tmp/cartservice.archive.gz --drop
docker exec mongodb rm -f /tmp/cartservice.archive.gz
```

### 3. Recreate & Replay Kafka Topics
```bash
for topic in cart.events order.payment.requested order.status.updated order.user.verification.requested payment.events user.events; do
  docker exec kafka /opt/kafka/bin/kafka-topics.sh \
    --bootstrap-server localhost:9092 \
    --create --if-not-exists \
    --topic "$topic" \
    --partitions 3 --replication-factor 1
done

for log in data-dump/kafka/topics/*.log; do
  topic=$(basename "$log" .log)
  awk -F'\t' '{print $4 "\t" $5}' "$log" | docker exec -i kafka /opt/kafka/bin/kafka-console-producer.sh \
    --bootstrap-server localhost:9092 \
    --topic "$topic" \
    --property parse.key=true \
    --property key.separator=$'\t'
done
```
