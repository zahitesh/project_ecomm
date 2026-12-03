-- MySQL dump 10.13  Distrib 8.4.13, for Linux (aarch64)
--
-- Host: localhost    Database: order_management
-- ------------------------------------------------------
-- Server version	8.4.13

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `id` binary(16) NOT NULL,
  `image_url` varchar(500) DEFAULT NULL,
  `line_total` decimal(12,2) NOT NULL,
  `original_unit_price` decimal(12,2) DEFAULT NULL,
  `product_id` varchar(100) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `quantity` int NOT NULL,
  `sku` varchar(100) DEFAULT NULL,
  `unit_price` decimal(12,2) NOT NULL,
  `order_id` binary(16) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKbioxgbv59vetrxe0ejfubep1w` (`order_id`),
  CONSTRAINT `FKbioxgbv59vetrxe0ejfubep1w` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (0x69E7BE6BA2C747BDA67B9CCB8B63C952,'/assets/images/product.svg?title=FlexCord%20240W%20Braided%20USB-C%20Cable%20%282-Pack%29&category=smartphones-accessories&view=Studio%20Front%20View&variant=0',49.98,29.99,'39','FlexCord 240W Braided USB-C Cable (2-Pack)',2,'PHN-S23-305',24.99,0xCB2589D4627446A99197BE450451D859),(0x72A2AE5EC1EC4DED947FB11667F2CE0F,NULL,24.99,24.99,'39','FlexCord 240W Braided USB-C Cable (2-Pack)',1,NULL,24.99,0xD056FA17C8574BCF95009965BA8E6D07),(0x741B05407850456EA2F0A7977FE40091,'/assets/images/product.svg?title=FlexCord%20240W%20Braided%20USB-C%20Cable%20%282-Pack%29&category=smartphones-accessories&view=Studio%20Front%20View&variant=0',49.98,29.99,'39','FlexCord 240W Braided USB-C Cable (2-Pack)',2,'PHN-S23-305',24.99,0x626BD73DEEEA4CEBB1A0111A686AC01E),(0x873C16523C974F3F989689DEF914E413,NULL,24.99,24.99,'39','FlexCord 240W Braided USB-C Cable (2-Pack)',1,NULL,24.99,0x727A8483C1824502B4971D58C6BFEFDD),(0x8CC95A0B73B3456AB0CF4148CA055B8B,'/assets/images/product.svg?title=FlexCord%20240W%20Braided%20USB-C%20Cable%20%282-Pack%29&category=smartphones-accessories&view=Studio%20Front%20View&variant=0',49.98,29.99,'39','FlexCord 240W Braided USB-C Cable (2-Pack)',2,'PHN-S23-305',24.99,0xE239EFBF286544FF9D9DBBC32147F6A2),(0xA1EE4996D8E14D549EABA993CEB0486D,NULL,24.99,24.99,'39','FlexCord 240W Braided USB-C Cable (2-Pack)',1,NULL,24.99,0x2FEC1B0C56444FCFA9E3FD0539035D6A),(0xADF2193F047C40D181DD6EC0468E935D,'/assets/images/product.svg?title=FlexCord%20240W%20Braided%20USB-C%20Cable%20%282-Pack%29&category=smartphones-accessories&view=Studio%20Front%20View&variant=0',49.98,29.99,'39','FlexCord 240W Braided USB-C Cable (2-Pack)',2,'PHN-S23-305',24.99,0x915D8F567D2841B8BA93D36C5DA5674B),(0xC5D766F275044B10A50AA11D835DC0EB,NULL,49.98,24.99,'39','FlexCord 240W Braided USB-C Cable (2-Pack)',2,NULL,24.99,0x03C23F6946DF4C8E8979DC91EB72E1AC),(0xE06FDA2E65D841CE8D6ED566DB060215,'/assets/images/product.svg?title=FlexCord%20240W%20Braided%20USB-C%20Cable%20%282-Pack%29&category=smartphones-accessories&view=Studio%20Front%20View&variant=0',49.98,29.99,'39','FlexCord 240W Braided USB-C Cable (2-Pack)',2,'PHN-S23-305',24.99,0x6239CF0C9D0D48879E3396CB03822102),(0xEADA1C0BDC0940B6BCEA7F853EC3F777,NULL,24.99,24.99,'39','FlexCord 240W Braided USB-C Cable (2-Pack)',1,NULL,24.99,0xEF5A49ED405443CC873DF2E4A6720F5A);
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_tracking_events`
--

DROP TABLE IF EXISTS `order_tracking_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_tracking_events` (
  `id` binary(16) NOT NULL,
  `description` varchar(500) NOT NULL,
  `event_timestamp` datetime(6) NOT NULL,
  `location` varchar(200) DEFAULT NULL,
  `status` enum('CANCELLED','CONFIRMED','DELIVERED','OUT_FOR_DELIVERY','PACKED','PAYMENT_FAILED','PENDING_PAYMENT','PROCESSING','REFUNDED','SHIPPED') NOT NULL,
  `updated_by` varchar(100) DEFAULT NULL,
  `order_id` binary(16) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_tracking_order_id` (`order_id`),
  KEY `idx_tracking_timestamp` (`event_timestamp`),
  CONSTRAINT `FKpiysrnkv9a30xirabwtyd0poj` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_tracking_events`
--

LOCK TABLES `order_tracking_events` WRITE;
/*!40000 ALTER TABLE `order_tracking_events` DISABLE KEYS */;
INSERT INTO `order_tracking_events` VALUES (0x0067E205DE154A56ABC5A6DACDCA1517,'Order created. Awaiting payment verification from Payment Service.','2026-12-02 11:47:23.705507','Order Management System','PENDING_PAYMENT','order-management-service',0x03C23F6946DF4C8E8979DC91EB72E1AC),(0x013FC727B2E44A2C947D1CA680C0B675,'Packed and sealed','2026-12-02 11:34:55.855838','Austin Fulfillment','PACKED','logistics-system',0x915D8F567D2841B8BA93D36C5DA5674B),(0x0F35DE98A08C4057A4B44DE8A335DA91,'Order created. Awaiting payment verification from Payment Service.','2026-12-02 11:34:55.257170','Order Management System','PENDING_PAYMENT','order-management-service',0x915D8F567D2841B8BA93D36C5DA5674B),(0x0F3DCEF0B5DE4DD69A56587742AEC899,'Moved to PACKED','2026-12-02 11:47:23.069830','Seattle Logistics','PACKED','logistics-system',0x6239CF0C9D0D48879E3396CB03822102),(0x26633A66127149ECB6D7B38F7E82076F,'Picking items','2026-12-02 11:34:33.279979','Austin Fulfillment','PROCESSING','logistics-system',0xCB2589D4627446A99197BE450451D859),(0x2A7EE02503E341289FB852E49F728A56,'Payment failed: Simulated payment decline requested by test instrument','2026-12-01 18:47:11.175981','Payment Verification Gateway','PAYMENT_FAILED','payment-service',0x727A8483C1824502B4971D58C6BFEFDD),(0x2B7EE673E60C46A0AB8F18C4ECD7FDE3,'Shipped with MockExpress Logistics','2026-12-02 11:34:33.312901','Dallas Hub','SHIPPED','logistics-system',0xCB2589D4627446A99197BE450451D859),(0x329557A18993430F89FB9A28F67AC09B,'Package handed over to carrier MockExpress Logistics','2026-12-01 18:47:11.113738','Oakland Distribution Hub','SHIPPED','carrier-webhook',0xE239EFBF286544FF9D9DBBC32147F6A2),(0x38263EA0AFE148D8B073BCA757DE09DA,'Payment confirmed via MOCK_STRIPE (Txn: TXN-20261202-2409D41D, Receipt: RCPT-20261202-DB5948A3).','2026-12-02 11:47:22.529452','Payment Verification Gateway','CONFIRMED','payment-service',0x6239CF0C9D0D48879E3396CB03822102),(0x383C9FF986194EB898F4DF88CF10CB26,'Order created. Awaiting payment verification from Payment Service.','2026-12-02 11:34:32.499755','Order Management System','PENDING_PAYMENT','order-management-service',0xCB2589D4627446A99197BE450451D859),(0x3978CA3BF35440D3B8167B1B997624AD,'Payment failed: Simulated payment decline requested by test instrument','2026-12-02 11:47:23.740414','Payment Verification Gateway','PAYMENT_FAILED','payment-service',0x03C23F6946DF4C8E8979DC91EB72E1AC),(0x3C9ECF4B2AA04F1A9833DE33F4A43B56,'Delivered to recipient','2026-12-02 11:34:33.333967','500 Congress Ave, Austin','DELIVERED','logistics-system',0xCB2589D4627446A99197BE450451D859),(0x43153DB09B024816983E66957AA3740A,'Order created. Awaiting payment verification from Payment Service.','2026-12-02 11:47:22.211802','Order Management System','PENDING_PAYMENT','order-management-service',0x6239CF0C9D0D48879E3396CB03822102),(0x46193A98456A4184A0CD2B71254840CA,'Order packed and labeled for courier','2026-12-01 18:44:45.578804','Fulfillment Center - San Jose','PACKED','carrier-webhook',0x626BD73DEEEA4CEBB1A0111A686AC01E),(0x49A9B9680D984A94B7EE8E4D26CEDA2A,'Order created. Awaiting payment verification from Payment Service.','2026-12-01 18:44:45.714880','Order Management System','PENDING_PAYMENT','order-management-service',0xD056FA17C8574BCF95009965BA8E6D07),(0x4C88AFFECE62496BBF4BB79119877697,'Courier is out for delivery','2026-12-01 18:44:45.598715','San Francisco Local Facility','OUT_FOR_DELIVERY','carrier-webhook',0x626BD73DEEEA4CEBB1A0111A686AC01E),(0x602DB4DA1F8D436DA89919335E914D15,'Order created. Awaiting payment verification from Payment Service.','2026-12-01 18:44:44.770121','Order Management System','PENDING_PAYMENT','order-management-service',0x626BD73DEEEA4CEBB1A0111A686AC01E),(0x639BBD2B818F432D9B045DD7CE601E1C,'Courier is out for delivery','2026-12-01 18:47:11.123183','San Francisco Local Facility','OUT_FOR_DELIVERY','carrier-webhook',0xE239EFBF286544FF9D9DBBC32147F6A2),(0x6701C9CA1A1041D2866476EABEC0EA02,'Moved to PROCESSING','2026-12-02 11:47:23.048633','Seattle Logistics','PROCESSING','logistics-system',0x6239CF0C9D0D48879E3396CB03822102),(0x692827FF7B83491FA0E1504C6126038E,'Out for delivery','2026-12-02 11:34:55.888163','Austin Local Hub','OUT_FOR_DELIVERY','logistics-system',0x915D8F567D2841B8BA93D36C5DA5674B),(0x69A5FB9019B7414E9CF692C4A4C05A36,'Payment confirmed via MOCK_STRIPE (Txn: TXN-20261202-952E43E9, Receipt: RCPT-20261202-B5CD3814).','2026-12-02 11:34:32.799309','Payment Verification Gateway','CONFIRMED','payment-service',0xCB2589D4627446A99197BE450451D859),(0x7D007BF291C24D4FA29DA388221A5817,'Packed and sealed','2026-12-02 11:34:33.299974','Austin Fulfillment','PACKED','logistics-system',0xCB2589D4627446A99197BE450451D859),(0x86AD61EE938A4021AA259DAA1B0CA870,'Shipped with MockExpress Logistics','2026-12-02 11:34:55.876403','Dallas Hub','SHIPPED','logistics-system',0x915D8F567D2841B8BA93D36C5DA5674B),(0x875BAB2E04224FF8935742071EC3A1E5,'Order is being picked at warehouse','2026-12-01 18:47:11.090131','Fulfillment Center - San Jose','PROCESSING','carrier-webhook',0xE239EFBF286544FF9D9DBBC32147F6A2),(0x934B977258A6448FA30C80CCA5155A3F,'Payment failed: Simulated payment decline requested by test instrument','2026-12-01 18:44:45.729977','Payment Verification Gateway','PAYMENT_FAILED','payment-service',0xD056FA17C8574BCF95009965BA8E6D07),(0x9ACDF6D36ABE42E282F852A384DBECD2,'Moved to DELIVERED','2026-12-02 11:47:23.105907','Seattle Logistics','DELIVERED','logistics-system',0x6239CF0C9D0D48879E3396CB03822102),(0xA28A36529B5D430CBAD4E19ED56443BA,'Payment confirmed via MOCK_STRIPE (Txn: TXN-20261201-54F90AA4, Receipt: RCPT-20261201-F1010DBA).','2026-12-01 18:47:10.477238','Payment Verification Gateway','CONFIRMED','payment-service',0xE239EFBF286544FF9D9DBBC32147F6A2),(0xA2B2075D4E3B4EF889BB87BB434D252C,'Order created. Awaiting payment verification from Payment Service.','2026-12-01 18:47:11.162461','Order Management System','PENDING_PAYMENT','order-management-service',0x727A8483C1824502B4971D58C6BFEFDD),(0xA4C36B44F93643D7836C05BBF7A8057C,'Payment confirmed via MOCK_RAZORPAY (Txn: TXN-20261202-D5B0CD37, Receipt: RCPT-20261202-0BF86555).','2026-12-02 11:47:23.194938','Payment Verification Gateway','CONFIRMED','payment-service',0x2FEC1B0C56444FCFA9E3FD0539035D6A),(0xA4ED7CACFFA547D59AA30EE979C3DA4C,'Payment confirmed via MOCK_STRIPE (Txn: TXN-20261201-A5A5DDCB, Receipt: RCPT-20261201-B58409CF).','2026-12-01 18:44:44.998271','Payment Verification Gateway','CONFIRMED','payment-service',0x626BD73DEEEA4CEBB1A0111A686AC01E),(0xA93B6D6130AE4D69A61431CF8052DADA,'Order packed and labeled for courier','2026-12-01 18:47:11.102449','Fulfillment Center - San Jose','PACKED','carrier-webhook',0xE239EFBF286544FF9D9DBBC32147F6A2),(0xA9AF9E675D2944239CE716BC8C841723,'Payment refunded (Txn: TXN-20261202-77855428).','2026-12-02 11:34:56.536295','Payment Verification Gateway','REFUNDED','payment-service',0xEF5A49ED405443CC873DF2E4A6720F5A),(0xA9CEAC5EB2564CA98EF250E9029DB040,'Moved to SHIPPED','2026-12-02 11:47:23.081413','Seattle Logistics','SHIPPED','logistics-system',0x6239CF0C9D0D48879E3396CB03822102),(0xAACDC41F24F045A3A5A228BFBF2E91BF,'Payment confirmed via MOCK_STRIPE (Txn: TXN-20261202-66968EC8, Receipt: RCPT-20261202-C50FC528).','2026-12-02 11:34:55.316216','Payment Verification Gateway','CONFIRMED','payment-service',0x915D8F567D2841B8BA93D36C5DA5674B),(0xAB174C57C4804D4E9EEDAF2C887FFC99,'Delivered to front desk; signed by Aarav Mehta','2026-12-01 18:44:45.607689','221B Market Street, San Francisco','DELIVERED','carrier-webhook',0x626BD73DEEEA4CEBB1A0111A686AC01E),(0xC1D01D82756548C299D5F9EF407C9762,'Out for delivery','2026-12-02 11:34:33.323202','Austin Local Hub','OUT_FOR_DELIVERY','logistics-system',0xCB2589D4627446A99197BE450451D859),(0xCAF82CA3CB504102A5DEB50D779E0A04,'Delivered to front desk; signed by Aarav Mehta','2026-12-01 18:47:11.132845','221B Market Street, San Francisco','DELIVERED','carrier-webhook',0xE239EFBF286544FF9D9DBBC32147F6A2),(0xD18281D6843E406AB6FDB4086696CAD1,'Order created. Awaiting payment verification from Payment Service.','2026-12-01 18:47:10.371338','Order Management System','PENDING_PAYMENT','order-management-service',0xE239EFBF286544FF9D9DBBC32147F6A2),(0xD8891DE7147B448499001958E383A0D1,'Order cancelled: Customer changed mind','2026-12-02 11:34:56.468321','Order Management System','CANCELLED','customer',0xEF5A49ED405443CC873DF2E4A6720F5A),(0xD89B985B6938494C8BBA9C0E8FA62ED9,'Picking items','2026-12-02 11:34:55.845486','Austin Fulfillment','PROCESSING','logistics-system',0x915D8F567D2841B8BA93D36C5DA5674B),(0xEB59EBF8272B43619CF6A338959057DA,'Delivered to recipient','2026-12-02 11:34:55.896491','500 Congress Ave, Austin','DELIVERED','logistics-system',0x915D8F567D2841B8BA93D36C5DA5674B),(0xED3E951CA78549FBB6C1808437E06C65,'Order is being picked at warehouse','2026-12-01 18:44:45.561308','Fulfillment Center - San Jose','PROCESSING','carrier-webhook',0x626BD73DEEEA4CEBB1A0111A686AC01E),(0xEE1CE23FB53F4D508EDF80BC6A58EDE5,'Payment confirmed via MOCK_RAZORPAY (Txn: TXN-20261202-77855428, Receipt: RCPT-20261202-CFA89F4F).','2026-12-02 11:34:55.960475','Payment Verification Gateway','CONFIRMED','payment-service',0xEF5A49ED405443CC873DF2E4A6720F5A),(0xF2E4B9505BBA40D888D30D74071C5AB0,'Package handed over to carrier MockExpress Logistics','2026-12-01 18:44:45.589372','Oakland Distribution Hub','SHIPPED','carrier-webhook',0x626BD73DEEEA4CEBB1A0111A686AC01E),(0xF772DEA58E38485FA0ACAD6EE3ACFF6E,'Order created. Awaiting payment verification from Payment Service.','2026-12-02 11:47:23.125991','Order Management System','PENDING_PAYMENT','order-management-service',0x2FEC1B0C56444FCFA9E3FD0539035D6A),(0xF95C78971B0C4A71B6DB1E6EAC5EA898,'Order created. Awaiting payment verification from Payment Service.','2026-12-02 11:34:55.913923','Order Management System','PENDING_PAYMENT','order-management-service',0xEF5A49ED405443CC873DF2E4A6720F5A),(0xFBD9A97096A64A3EB07294AEBB5B5380,'Moved to OUT_FOR_DELIVERY','2026-12-02 11:47:23.093770','Seattle Logistics','OUT_FOR_DELIVERY','logistics-system',0x6239CF0C9D0D48879E3396CB03822102);
/*!40000 ALTER TABLE `order_tracking_events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` binary(16) NOT NULL,
  `cancellation_reason` varchar(500) DEFAULT NULL,
  `cancelled_at` datetime(6) DEFAULT NULL,
  `carrier` varchar(100) DEFAULT NULL,
  `confirmation_number` varchar(64) DEFAULT NULL,
  `confirmed_at` datetime(6) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `currency` varchar(10) NOT NULL,
  `delivered_at` datetime(6) DEFAULT NULL,
  `address_line1` varchar(255) NOT NULL,
  `address_line2` varchar(255) DEFAULT NULL,
  `city` varchar(100) NOT NULL,
  `country` varchar(100) NOT NULL,
  `delivery_instructions` varchar(500) DEFAULT NULL,
  `recipient_email` varchar(255) DEFAULT NULL,
  `recipient_name` varchar(150) NOT NULL,
  `recipient_phone` varchar(30) NOT NULL,
  `postal_code` varchar(30) NOT NULL,
  `state` varchar(100) NOT NULL,
  `discount_total` decimal(12,2) NOT NULL,
  `estimated_delivery_at` datetime(6) DEFAULT NULL,
  `order_notes` varchar(1000) DEFAULT NULL,
  `order_number` varchar(64) NOT NULL,
  `payment_method` enum('BUY_NOW_PAY_LATER','CASH_ON_DELIVERY','CREDIT_CARD','DEBIT_CARD','NET_BANKING','UPI','WALLET') NOT NULL,
  `payment_receipt_number` varchar(100) DEFAULT NULL,
  `payment_status` varchar(40) NOT NULL,
  `payment_transaction_id` varchar(100) DEFAULT NULL,
  `shipping_fee` decimal(12,2) NOT NULL,
  `status` enum('CANCELLED','CONFIRMED','DELIVERED','OUT_FOR_DELIVERY','PACKED','PAYMENT_FAILED','PENDING_PAYMENT','PROCESSING','REFUNDED','SHIPPED') NOT NULL,
  `stock_deducted` bit(1) NOT NULL,
  `subtotal` decimal(12,2) NOT NULL,
  `tax_amount` decimal(12,2) NOT NULL,
  `total_amount` decimal(12,2) NOT NULL,
  `tracking_number` varchar(80) DEFAULT NULL,
  `updated_at` datetime(6) NOT NULL,
  `user_email` varchar(255) DEFAULT NULL,
  `user_id` varchar(128) NOT NULL,
  `user_verification_status` enum('PENDING','REJECTED','VERIFIED') NOT NULL,
  `user_verified` bit(1) NOT NULL,
  `version` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKnthkiu7pgmnqnu86i2jyoe2v7` (`order_number`),
  UNIQUE KEY `UKfi780gqfyuk4dcb2xqyybwixh` (`confirmation_number`),
  UNIQUE KEY `UKnew938pg97mqegt6j0irfoimc` (`tracking_number`),
  KEY `idx_orders_user_id` (`user_id`),
  KEY `idx_orders_status` (`status`),
  KEY `idx_orders_created_at` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (0x03C23F6946DF4C8E8979DC91EB72E1AC,NULL,NULL,'MockExpress Logistics',NULL,NULL,'2026-12-02 11:47:23.726119','USD',NULL,'100 Pine St',NULL,'Seattle','USA',NULL,'gw.user.23b2b268@example.com','Kabir Verma','+1-555-0188','98101','WA',0.00,'2026-12-07 11:47:23.705487',NULL,'ORD-20261202-4E9990','UPI',NULL,'FAILED','TXN-20261202-979CDDCA',0.00,'PAYMENT_FAILED',0x00,49.98,0.00,49.98,'TRK-749B7DFB91','2026-12-02 11:47:23.770547','gw.user.23b2b268@example.com','48dd3d38-a664-4802-a749-0b180a1d48ed','PENDING',0x00,1),(0x2FEC1B0C56444FCFA9E3FD0539035D6A,NULL,NULL,'MockExpress Logistics','CONF-20261202-293D0E','2026-12-02 11:47:23.194938','2026-12-02 11:47:23.144385','USD',NULL,'100 Pine St',NULL,'Seattle','USA',NULL,'gw.user.23b2b268@example.com','Kabir Verma','+1-555-0188','98101','WA',0.00,'2026-12-07 11:47:23.125971',NULL,'ORD-20261202-87042D','UPI','RCPT-20261202-0BF86555','PAID','TXN-20261202-D5B0CD37',0.00,'CONFIRMED',0x01,24.99,0.00,24.99,'TRK-DDB6AC2455','2026-12-02 11:47:23.750359','gw.user.23b2b268@example.com','48dd3d38-a664-4802-a749-0b180a1d48ed','VERIFIED',0x01,1),(0x6239CF0C9D0D48879E3396CB03822102,NULL,NULL,'MockExpress Logistics','CONF-20261202-9BFC70','2026-12-02 11:47:22.529452','2026-12-02 11:47:22.255139','USD','2026-12-02 11:47:23.105907','100 Pine St',NULL,'Seattle','USA',NULL,'gw.user.23b2b268@example.com','Kabir Verma','+1-555-0188','98101','WA',10.00,'2026-12-07 11:47:22.211784',NULL,'ORD-20261202-A715F1','CREDIT_CARD','RCPT-20261202-DB5948A3','PAID','TXN-20261202-2409D41D',9.99,'DELIVERED',0x01,49.98,4.00,53.97,'TRK-6F91765DF1','2026-12-02 11:47:23.750359','gw.user.23b2b268@example.com','48dd3d38-a664-4802-a749-0b180a1d48ed','VERIFIED',0x01,6),(0x626BD73DEEEA4CEBB1A0111A686AC01E,NULL,NULL,'MockExpress Logistics','CONF-20261201-0E9FA5','2026-12-01 18:44:44.998271','2026-12-01 18:44:44.771551','USD','2026-12-01 18:44:45.607689','221B Market Street',NULL,'San Francisco','USA','Leave at front desk','e2e.user.dc900aef@example.com','Aarav Mehta','+1-555-0199','94105','CA',10.00,'2026-12-06 18:44:44.770002','E2E test order','ORD-20261201-39AC5D','CREDIT_CARD','RCPT-20261201-B58409CF','PAID','TXN-20261201-A5A5DDCB',9.99,'DELIVERED',0x01,49.98,4.00,53.97,'TRK-17AF5B3467','2026-12-01 18:44:45.609553','e2e.user.dc900aef@example.com','b5320d2a-f362-4364-a28c-cf5a0d9686a4','VERIFIED',0x01,0),(0x727A8483C1824502B4971D58C6BFEFDD,NULL,NULL,'MockExpress Logistics',NULL,NULL,'2026-12-01 18:47:11.162634','USD',NULL,'221B Market Street',NULL,'San Francisco','USA',NULL,'e2e.user.357d0f76@example.com','Aarav Mehta','+1-555-0199','94105','CA',0.00,'2026-12-06 18:47:11.162442',NULL,'ORD-20261201-661A81','UPI',NULL,'FAILED','TXN-20261201-FA7259B6',0.00,'PAYMENT_FAILED',0x00,24.99,0.00,24.99,'TRK-868230106A','2026-12-01 18:47:11.189482','e2e.user.357d0f76@example.com','419fd451-df37-4ebc-ad1a-92ad67d91301','PENDING',0x00,1),(0x915D8F567D2841B8BA93D36C5DA5674B,NULL,NULL,'MockExpress Logistics','CONF-20261202-F0CD44','2026-12-02 11:34:55.316216','2026-12-02 11:34:55.257284','USD','2026-12-02 11:34:55.896491','500 Congress Ave',NULL,'Austin','USA',NULL,'audit.user.41675766@example.com','Riya Sharma','+1-555-0142','78701','TX',10.00,'2026-12-07 11:34:55.257158','Full audit order','ORD-20261202-211364','CREDIT_CARD','RCPT-20261202-C50FC528','PAID','TXN-20261202-66968EC8',9.99,'DELIVERED',0x01,49.98,4.00,53.97,'TRK-872D862BB7','2026-12-02 11:34:55.935443','audit.user.41675766@example.com','c9437edb-c989-422e-9a50-f7dcd0da59ca','VERIFIED',0x01,6),(0xCB2589D4627446A99197BE450451D859,NULL,NULL,'MockExpress Logistics','CONF-20261202-DED38B','2026-12-02 11:34:32.799309','2026-12-02 11:34:32.501674','USD','2026-12-02 11:34:33.333967','500 Congress Ave',NULL,'Austin','USA',NULL,'audit.user.596ea7af@example.com','Riya Sharma','+1-555-0142','78701','TX',10.00,'2026-12-07 11:34:32.499621','Full audit order','ORD-20261202-060886','CREDIT_CARD','RCPT-20261202-B5CD3814','PAID','TXN-20261202-952E43E9',9.99,'DELIVERED',0x01,49.98,4.00,53.97,'TRK-F93FC2A604','2026-12-02 11:34:33.335949','audit.user.596ea7af@example.com','6429f8cc-af42-4457-b85d-9649f033d20d','VERIFIED',0x01,6),(0xD056FA17C8574BCF95009965BA8E6D07,NULL,NULL,'MockExpress Logistics',NULL,NULL,'2026-12-01 18:44:45.714988','USD',NULL,'221B Market Street',NULL,'San Francisco','USA',NULL,'e2e.user.dc900aef@example.com','Aarav Mehta','+1-555-0199','94105','CA',0.00,'2026-12-06 18:44:45.714864',NULL,'ORD-20261201-97A414','UPI',NULL,'PENDING',NULL,0.00,'PENDING_PAYMENT',0x00,24.99,0.00,24.99,'TRK-BFCD3395EB','2026-12-01 18:44:45.743819','e2e.user.dc900aef@example.com','b5320d2a-f362-4364-a28c-cf5a0d9686a4','VERIFIED',0x01,0),(0xE239EFBF286544FF9D9DBBC32147F6A2,NULL,NULL,'MockExpress Logistics','CONF-20261201-F7D1F9','2026-12-01 18:47:10.477238','2026-12-01 18:47:10.373145','USD','2026-12-01 18:47:11.132845','221B Market Street',NULL,'San Francisco','USA','Leave at front desk','e2e.user.357d0f76@example.com','Aarav Mehta','+1-555-0199','94105','CA',10.00,'2026-12-06 18:47:10.371220','E2E test order','ORD-20261201-6C810D','CREDIT_CARD','RCPT-20261201-F1010DBA','PAID','TXN-20261201-54F90AA4',9.99,'DELIVERED',0x01,49.98,4.00,53.97,'TRK-D5ECEBA925','2026-12-01 18:47:11.186349','e2e.user.357d0f76@example.com','419fd451-df37-4ebc-ad1a-92ad67d91301','VERIFIED',0x01,6),(0xEF5A49ED405443CC873DF2E4A6720F5A,'Customer changed mind','2026-12-02 11:34:56.468321','MockExpress Logistics','CONF-20261202-DBD7C2','2026-12-02 11:34:55.960475','2026-12-02 11:34:55.914080','USD',NULL,'500 Congress Ave',NULL,'Austin','USA',NULL,'audit.user.41675766@example.com','Riya Sharma','+1-555-0142','78701','TX',0.00,'2026-12-07 11:34:55.913905',NULL,'ORD-20261202-50A44B','UPI','RCPT-20261202-CFA89F4F','REFUNDED','TXN-20261202-77855428',0.00,'REFUNDED',0x00,24.99,0.00,24.99,'TRK-0149BF44B5','2026-12-02 11:34:56.548442','audit.user.41675766@example.com','c9437edb-c989-422e-9a50-f7dcd0da59ca','VERIFIED',0x01,3);
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `processed_kafka_events`
--

DROP TABLE IF EXISTS `processed_kafka_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `processed_kafka_events` (
  `event_id` varchar(128) NOT NULL,
  `processed_at` datetime(6) NOT NULL,
  `topic` varchar(128) NOT NULL,
  PRIMARY KEY (`event_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `processed_kafka_events`
--

LOCK TABLES `processed_kafka_events` WRITE;
/*!40000 ALTER TABLE `processed_kafka_events` DISABLE KEYS */;
INSERT INTO `processed_kafka_events` VALUES ('0b28a210-4878-4cc4-9a9e-fe73f9dbcd57','2026-12-02 11:47:23.206825','payment.events'),('0ba6314f-bc54-4cf1-bcd9-ae79f2dbf4a5','2026-12-01 18:44:45.742968','user.events'),('0fe9d14d-6341-4389-bc5c-5d8d46106984','2026-12-01 18:47:10.206508','user.events'),('1107fd87-8c6e-42bb-92cf-ce730f7990de','2026-12-02 11:47:23.769531','payment.events'),('15f1e954-9027-412b-bb11-9204904529c9','2026-12-01 18:44:44.862739','user.events'),('21bdfb5e-cfdb-48ea-a633-3032bb78a168','2026-12-02 11:34:55.080777','user.events'),('23112b85-e0d9-49ba-9b92-2490d9161d91','2026-12-02 11:34:55.344943','payment.events'),('24b1d7e9-c144-472a-bd2d-293b6c9e2201','2026-12-02 11:34:55.282454','user.events'),('266820fd-308a-4236-886a-ce18e36803c8','2026-12-02 11:47:23.751713','user.events'),('27799ede-e183-46df-b99c-aa9f9e2a567f','2026-12-02 11:34:32.962522','payment.events'),('2ef699aa-c0df-440b-a464-43aee3797826','2026-12-01 18:47:11.188599','payment.events'),('304fefcc-9a53-4d01-addc-65f14edefeef','2026-12-02 11:34:55.987531','payment.events'),('325fae45-b705-44ec-8f3e-d5648be86d8f','2026-12-01 18:47:10.435833','user.events'),('32f52277-dee8-472c-a1fe-99c7bc1d70c7','2026-12-01 18:44:45.178430','payment.events'),('3561ef67-6149-4cb4-9e9a-a5b8e931bc3f','2026-12-02 11:47:22.337343','user.events'),('37c52b18-30ef-46a7-945d-93270b15569c','2026-12-02 11:47:23.170162','user.events'),('50f975ee-19fa-42a1-9059-8a27a3e43c72','2026-12-01 18:44:44.519639','user.events'),('55ddda1a-5f96-43c7-9c2d-3292b7c2dad3','2026-12-02 11:47:21.273739','user.events'),('642840f0-8668-4f59-9450-50daec78c8f5','2026-12-02 11:34:55.936515','user.events'),('7b24cf2c-5031-42c2-a5bb-3e4797765b2d','2026-12-01 18:47:10.539466','payment.events'),('81a1307e-f333-450b-a912-23163cf44790','2026-12-02 11:47:21.100928','user.events'),('95e2a765-1640-406a-85b0-f2701bdee3f2','2026-12-02 11:34:32.580983','user.events'),('983c9310-ab48-4738-9def-fd4b92399d39','2026-12-01 18:44:45.743060','payment.events'),('99901ff6-8507-4199-b31d-4cbc97a860e0','2026-12-01 18:47:11.188052','user.events'),('c12dfdc0-a63b-48ed-8520-865487d54c1e','2026-12-01 18:44:31.974937','user.events'),('c138ebf7-2974-4afb-8263-994f3f536cba','2026-12-02 11:34:56.547468','payment.events'),('f71d43cd-4705-46de-b595-10cc51ec1292','2026-12-02 11:47:22.582211','payment.events'),('fec6effe-5923-4fb4-a85a-e0edb739e487','2026-12-02 11:34:31.804470','user.events');
/*!40000 ALTER TABLE `processed_kafka_events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'order_management'
--

--
-- Dumping routines for database 'order_management'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-03 10:46:08
