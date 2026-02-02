/*
 Navicat Premium Data Transfer

 Source Server         : agent-kefu
 Source Server Type    : PostgreSQL
 Source Server Version : 170007 (170007)
 Source Host           : localhost:5432
 Source Catalog        : kefu_db
 Source Schema         : public

 Target Server Type    : PostgreSQL
 Target Server Version : 170007 (170007)
 File Encoding         : 65001

 Date: 03/02/2026 02:09:43
*/


-- ----------------------------
-- Table structure for price_change_log
-- ----------------------------
DROP TABLE IF EXISTS "price_change_log";
CREATE TABLE "price_change_log" (
  "log_id" uuid NOT NULL DEFAULT uuid_generate_v4(),
  "sku_id" uuid NOT NULL,
  "old_price" numeric(10,2) NOT NULL,
  "new_price" numeric(10,2) NOT NULL,
  "change_reason" varchar(100) COLLATE "pg_catalog"."default",
  "effective_from" timestamptz(6) NOT NULL,
  "effective_to" timestamptz(6),
  "reference_id" uuid,
  "reference_type" varchar(50) COLLATE "pg_catalog"."default",
  "operator_id" uuid,
  "operator_type" varchar(20) COLLATE "pg_catalog"."default",
  "created_at" timestamptz(6) DEFAULT CURRENT_TIMESTAMP
)
;
COMMENT ON TABLE "price_change_log" IS '价格变更记录表 - 跟踪价格变化历史';

-- ----------------------------
-- Records of price_change_log
-- ----------------------------
BEGIN;
INSERT INTO "price_change_log" ("log_id", "sku_id", "old_price", "new_price", "change_reason", "effective_from", "effective_to", "reference_id", "reference_type", "operator_id", "operator_type", "created_at") VALUES ('deb60aba-3bc9-4ef9-9552-f01bc41b905f', '26373278-f686-4396-b8bd-18f2232a3531', 3499.00, 2999.00, 'promotion', '2025-12-05 01:27:33.938034+08', NULL, NULL, NULL, NULL, 'admin', '2026-02-03 01:27:33.938034+08'), ('8dc578a3-8124-4a93-bf48-13be66b9c393', '57a8385e-abe5-4947-bb19-603acd4a9bc9', 3499.00, 2999.00, 'promotion', '2025-12-05 01:27:33.938034+08', NULL, NULL, NULL, NULL, 'admin', '2026-02-03 01:27:33.938034+08'), ('0098e375-9fea-4596-91bb-9b383e1640c6', '7129e2df-534c-40f1-a0e7-5e6b2701c72a', 2499.00, 1999.00, 'promotion', '2025-12-05 01:27:33.938034+08', NULL, NULL, NULL, NULL, 'admin', '2026-02-03 01:27:33.938034+08'), ('1b6b0031-1272-4154-81be-f6cf73ee7e0e', '25106d84-ed54-4f96-b508-51359da411fe', 1999.00, 1799.00, 'promotion', '2025-12-05 01:27:33.938034+08', NULL, NULL, NULL, NULL, 'admin', '2026-02-03 01:27:33.938034+08'), ('efae4d81-3cc5-46a2-bf38-0f48948ee73e', 'c8bd8bf1-23b0-4cdd-b58a-104ebb0379ff', 4999.00, 4599.00, 'promotion', '2025-12-05 01:27:33.938034+08', NULL, NULL, NULL, NULL, 'admin', '2026-02-03 01:27:33.938034+08'), ('be9eae38-d5d9-4a92-b6e9-0e64e30a731a', 'e41e86e1-0120-4dcc-b17b-3fd093c405a7', 1099.00, 899.00, 'promotion', '2025-12-05 01:27:33.938034+08', NULL, NULL, NULL, NULL, 'admin', '2026-02-03 01:27:33.938034+08');
COMMIT;

-- ----------------------------
-- Table structure for product
-- ----------------------------
DROP TABLE IF EXISTS "product";
CREATE TABLE "product" (
  "product_id" uuid NOT NULL DEFAULT uuid_generate_v4(),
  "product_code" varchar(50) COLLATE "pg_catalog"."default" NOT NULL,
  "name" varchar(200) COLLATE "pg_catalog"."default" NOT NULL,
  "brand" varchar(100) COLLATE "pg_catalog"."default",
  "category" varchar(100) COLLATE "pg_catalog"."default" NOT NULL,
  "sub_category" varchar(100) COLLATE "pg_catalog"."default",
  "description" text COLLATE "pg_catalog"."default",
  "main_image_url" varchar(500) COLLATE "pg_catalog"."default",
  "image_urls" text[] COLLATE "pg_catalog"."default",
  "features" jsonb,
  "specifications" jsonb,
  "warranty_period" int4,
  "created_at" timestamptz(6) DEFAULT CURRENT_TIMESTAMP,
  "updated_at" timestamptz(6) DEFAULT CURRENT_TIMESTAMP,
  "is_active" bool DEFAULT true
)
;
COMMENT ON TABLE "product" IS '商品SPU表 - 存储静态商品信息';

-- ----------------------------
-- Records of product
-- ----------------------------
BEGIN;
INSERT INTO "product" ("product_id", "product_code", "name", "brand", "category", "sub_category", "description", "main_image_url", "image_urls", "features", "specifications", "warranty_period", "created_at", "updated_at", "is_active") VALUES ('c3f26016-09a5-4e00-a759-894856117037', 'SR-1001', '智能扫拖一体机器人X1', 'RoboClean', '扫地机器人', '扫拖一体', '全能扫拖机器人，自动集尘，自动洗拖布', NULL, NULL, '{"APP控制": true, "激光导航": true, "自动集尘": true, "语音控制": true, "自动洗拖布": true}', '{"噪音": "65dB", "水箱容量": "300ml", "清扫面积": "200㎡", "电池容量": "5200mAh", "运行时间": "180分钟"}', NULL, '2026-02-03 01:09:19.39791+08', '2026-02-03 01:09:19.39791+08', 't'), ('871d1bdc-1084-4d8b-beb3-b371600fd6df', 'SR-1002', '激光导航扫地机器人S2', 'iRobot', '扫地机器人', '激光导航', '智能激光导航，高效清扫，智能规划路径', NULL, NULL, '{"APP控制": true, "虚拟墙": true, "定时清扫": true, "激光导航": true, "自动回充": true}', '{"噪音": "60dB", "尘盒容量": "0.5L", "清扫面积": "150㎡", "电池容量": "3000mAh", "运行时间": "120分钟"}', 12, '2026-02-03 01:27:33.735335+08', '2026-02-03 01:27:33.735335+08', 't'), ('d4f50187-99f1-4bcb-ab22-3aab83cc5f5a', 'SR-1003', '扫拖一体机器人T3', 'Xiaomi', '扫地机器人', '扫拖一体', '米家扫拖一体机器人，小爱同学语音控制', NULL, NULL, '{"多层地图": true, "扫拖一体": true, "断点续扫": true, "激光导航": true, "语音控制": true}', '{"噪音": "58dB", "水箱容量": "200ml", "清扫面积": "250㎡", "电池容量": "5200mAh", "运行时间": "150分钟"}', 12, '2026-02-03 01:27:33.735335+08', '2026-02-03 01:27:33.735335+08', 't'), ('95918f1a-ca69-422f-9bc4-80c8c493e793', 'SR-1004', '自动集尘扫地机器人C1', 'Ecovacs', '扫地机器人', '自动集尘', '自动集尘基站，75天免倒垃圾', NULL, NULL, '{"3D避障": true, "地毯识别": true, "激光导航": true, "自动集尘": true, "视频管家": true}', '{"噪音": "67dB", "清扫面积": "300㎡", "电池容量": "6000mAh", "运行时间": "200分钟", "集尘袋容量": "4L"}', 36, '2026-02-03 01:27:33.735335+08', '2026-02-03 01:27:33.735335+08', 't'), ('20d2824c-339d-4718-a300-f7f080d42533', 'SR-1005', '入门级扫地机器人B1', 'Haier', '扫地机器人', '入门级', '经济实用型扫地机器人，适合小户型', NULL, NULL, '{"防缠绕": true, "防跌落": true, "自动回充": true, "随机导航": true}', '{"噪音": "65dB", "尘盒容量": "0.4L", "清扫面积": "100㎡", "电池容量": "2600mAh", "运行时间": "90分钟"}', 12, '2026-02-03 01:27:33.735335+08', '2026-02-03 01:27:33.735335+08', 't');
COMMIT;

-- ----------------------------
-- Table structure for purchase_record
-- ----------------------------
DROP TABLE IF EXISTS "purchase_record";
CREATE TABLE "purchase_record" (
  "purchase_id" uuid NOT NULL DEFAULT uuid_generate_v4(),
  "user_id" uuid NOT NULL,
  "sku_id" uuid NOT NULL,
  "order_number" varchar(50) COLLATE "pg_catalog"."default" NOT NULL,
  "quantity" int4 NOT NULL DEFAULT 1,
  "unit_price" numeric(10,2) NOT NULL,
  "total_amount" numeric(10,2) NOT NULL,
  "discount_amount" numeric(10,2) DEFAULT 0,
  "final_amount" numeric(10,2) NOT NULL,
  "payment_method" varchar(50) COLLATE "pg_catalog"."default",
  "payment_status" varchar(20) COLLATE "pg_catalog"."default" DEFAULT 'pending'::character varying,
  "payment_time" timestamptz(6),
  "shipping_address" text COLLATE "pg_catalog"."default",
  "shipping_method" varchar(50) COLLATE "pg_catalog"."default",
  "shipping_status" varchar(20) COLLATE "pg_catalog"."default" DEFAULT 'pending'::character varying,
  "shipping_time" timestamptz(6),
  "delivery_time" timestamptz(6),
  "warranty_start_date" date,
  "warranty_end_date" date,
  "serial_number" varchar(100) COLLATE "pg_catalog"."default",
  "purchase_channel" varchar(50) COLLATE "pg_catalog"."default",
  "customer_notes" text COLLATE "pg_catalog"."default",
  "admin_notes" text COLLATE "pg_catalog"."default",
  "is_gift" bool DEFAULT false,
  "gift_message" text COLLATE "pg_catalog"."default",
  "refund_reason" text COLLATE "pg_catalog"."default",
  "refund_time" timestamptz(6),
  "created_at" timestamptz(6) DEFAULT CURRENT_TIMESTAMP,
  "updated_at" timestamptz(6) DEFAULT CURRENT_TIMESTAMP
)
;
COMMENT ON TABLE "purchase_record" IS '购买记录表 - 存储用户购买记录';

-- ----------------------------
-- Records of purchase_record
-- ----------------------------
BEGIN;
INSERT INTO "purchase_record" ("purchase_id", "user_id", "sku_id", "order_number", "quantity", "unit_price", "total_amount", "discount_amount", "final_amount", "payment_method", "payment_status", "payment_time", "shipping_address", "shipping_method", "shipping_status", "shipping_time", "delivery_time", "warranty_start_date", "warranty_end_date", "serial_number", "purchase_channel", "customer_notes", "admin_notes", "is_gift", "gift_message", "refund_reason", "refund_time", "created_at", "updated_at") VALUES ('40486231-6c52-4c3f-9213-0245d689fc0e', 'f145ac99-b2a7-4df5-8ba3-2b2236644260', '26373278-f686-4396-b8bd-18f2232a3531', 'ORD20260203-0001', 1, 2999.00, 2999.00, 0.00, 2999.00, 'alipay', 'paid', '2026-01-04 01:27:33.878363+08', '朝阳区建国路88号', 'express', 'delivered', '2026-01-05 01:27:33.878363+08', '2026-01-06 01:27:33.878363+08', '2026-01-06', '2027-02-03', NULL, 'website', NULL, NULL, 'f', NULL, NULL, NULL, '2026-02-03 01:27:33.878363+08', '2026-02-03 01:27:33.878363+08'), ('ed5232f0-066c-4140-bf59-09ea1f97bc42', 'f145ac99-b2a7-4df5-8ba3-2b2236644260', '7129e2df-534c-40f1-a0e7-5e6b2701c72a', 'ORD20260203-0002', 1, 1999.00, 1999.00, 0.00, 1999.00, 'alipay', 'paid', '2026-01-04 01:27:33.878363+08', '朝阳区建国路88号', 'express', 'delivered', '2026-01-05 01:27:33.878363+08', '2026-01-06 01:27:33.878363+08', '2026-01-06', '2027-02-03', NULL, 'website', NULL, NULL, 'f', NULL, NULL, NULL, '2026-02-03 01:27:33.878363+08', '2026-02-03 01:27:33.878363+08'), ('7b0df9c6-5a8f-49b6-8dd2-d7366476c9d6', 'f145ac99-b2a7-4df5-8ba3-2b2236644260', '25106d84-ed54-4f96-b508-51359da411fe', 'ORD20260203-0003', 1, 1799.00, 1799.00, 0.00, 1799.00, 'alipay', 'paid', '2026-01-04 01:27:33.878363+08', '朝阳区建国路88号', 'express', 'delivered', '2026-01-05 01:27:33.878363+08', '2026-01-06 01:27:33.878363+08', '2026-01-06', '2027-02-03', NULL, 'website', NULL, NULL, 'f', NULL, NULL, NULL, '2026-02-03 01:27:33.878363+08', '2026-02-03 01:27:33.878363+08'), ('3a42f608-61ba-4960-a2b8-2fabdf9ccf33', 'f145ac99-b2a7-4df5-8ba3-2b2236644260', 'c8bd8bf1-23b0-4cdd-b58a-104ebb0379ff', 'ORD20260203-0004', 1, 4599.00, 4599.00, 0.00, 4599.00, 'alipay', 'paid', '2026-01-04 01:27:33.878363+08', '朝阳区建国路88号', 'express', 'delivered', '2026-01-05 01:27:33.878363+08', '2026-01-06 01:27:33.878363+08', '2026-01-06', '2027-02-03', NULL, 'website', NULL, NULL, 'f', NULL, NULL, NULL, '2026-02-03 01:27:33.878363+08', '2026-02-03 01:27:33.878363+08'), ('ffb855dd-4408-45ab-a9bf-c371c8270b86', 'f145ac99-b2a7-4df5-8ba3-2b2236644260', 'e41e86e1-0120-4dcc-b17b-3fd093c405a7', 'ORD20260203-0005', 1, 899.00, 899.00, 0.00, 899.00, 'alipay', 'paid', '2026-01-04 01:27:33.878363+08', '朝阳区建国路88号', 'express', 'delivered', '2026-01-05 01:27:33.878363+08', '2026-01-06 01:27:33.878363+08', '2026-01-06', '2027-02-03', NULL, 'website', NULL, NULL, 'f', NULL, NULL, NULL, '2026-02-03 01:27:33.878363+08', '2026-02-03 01:27:33.878363+08'), ('d8fc27d5-67cf-4ef3-87fe-8e8e230fd2c4', '5bdc5848-1c51-44d7-ae23-03cc6d76d32e', '26373278-f686-4396-b8bd-18f2232a3531', 'ORD20260203-0006', 1, 2999.00, 2999.00, 0.00, 2999.00, 'alipay', 'paid', '2026-01-04 01:27:33.878363+08', '浦东新区张江路123号', 'express', 'delivered', '2026-01-05 01:27:33.878363+08', '2026-01-06 01:27:33.878363+08', '2026-01-06', '2027-02-03', NULL, 'website', NULL, NULL, 'f', NULL, NULL, NULL, '2026-02-03 01:27:33.878363+08', '2026-02-03 01:27:33.878363+08'), ('968c900a-f954-4ac4-bcf1-edf6319f3fed', '5bdc5848-1c51-44d7-ae23-03cc6d76d32e', '7129e2df-534c-40f1-a0e7-5e6b2701c72a', 'ORD20260203-0007', 1, 1999.00, 1999.00, 0.00, 1999.00, 'alipay', 'paid', '2026-01-04 01:27:33.878363+08', '浦东新区张江路123号', 'express', 'delivered', '2026-01-05 01:27:33.878363+08', '2026-01-06 01:27:33.878363+08', '2026-01-06', '2027-02-03', NULL, 'website', NULL, NULL, 'f', NULL, NULL, NULL, '2026-02-03 01:27:33.878363+08', '2026-02-03 01:27:33.878363+08'), ('7c35c3d9-b254-4f61-a757-08893ce84477', '5bdc5848-1c51-44d7-ae23-03cc6d76d32e', '25106d84-ed54-4f96-b508-51359da411fe', 'ORD20260203-0008', 1, 1799.00, 1799.00, 0.00, 1799.00, 'alipay', 'paid', '2026-01-04 01:27:33.878363+08', '浦东新区张江路123号', 'express', 'delivered', '2026-01-05 01:27:33.878363+08', '2026-01-06 01:27:33.878363+08', '2026-01-06', '2027-02-03', NULL, 'website', NULL, NULL, 'f', NULL, NULL, NULL, '2026-02-03 01:27:33.878363+08', '2026-02-03 01:27:33.878363+08'), ('2b23dd44-9c34-4505-9fd2-7ddb888685fa', '5bdc5848-1c51-44d7-ae23-03cc6d76d32e', 'c8bd8bf1-23b0-4cdd-b58a-104ebb0379ff', 'ORD20260203-0009', 1, 4599.00, 4599.00, 0.00, 4599.00, 'alipay', 'paid', '2026-01-04 01:27:33.878363+08', '浦东新区张江路123号', 'express', 'delivered', '2026-01-05 01:27:33.878363+08', '2026-01-06 01:27:33.878363+08', '2026-01-06', '2027-02-03', NULL, 'website', NULL, NULL, 'f', NULL, NULL, NULL, '2026-02-03 01:27:33.878363+08', '2026-02-03 01:27:33.878363+08'), ('a5c1e380-3de5-4991-8331-06274d02cb61', '5bdc5848-1c51-44d7-ae23-03cc6d76d32e', 'e41e86e1-0120-4dcc-b17b-3fd093c405a7', 'ORD20260203-0010', 1, 899.00, 899.00, 0.00, 899.00, 'alipay', 'paid', '2026-01-04 01:27:33.878363+08', '浦东新区张江路123号', 'express', 'delivered', '2026-01-05 01:27:33.878363+08', '2026-01-06 01:27:33.878363+08', '2026-01-06', '2027-02-03', NULL, 'website', NULL, NULL, 'f', NULL, NULL, NULL, '2026-02-03 01:27:33.878363+08', '2026-02-03 01:27:33.878363+08'), ('27175451-c622-454e-a7af-f298bcbe36e6', '155b4309-eca1-4887-8230-50e6fc82b48b', '57a8385e-abe5-4947-bb19-603acd4a9bc9', 'ORD20260119-0001', 2, 2999.00, 5998.00, 100.00, 5898.00, 'wechat', 'paid', '2026-01-19 01:27:33.900178+08', '锦江区春熙路202号', 'express', 'delivered', '2026-01-20 01:27:33.900178+08', '2026-01-21 01:27:33.900178+08', '2026-01-21', '2027-01-21', NULL, 'app', NULL, NULL, 'f', NULL, NULL, NULL, '2026-02-03 01:27:33.900178+08', '2026-02-03 01:27:33.900178+08'), ('a94315eb-802d-483c-8fc3-99bd608704fc', '155b4309-eca1-4887-8230-50e6fc82b48b', '25106d84-ed54-4f96-b508-51359da411fe', 'ORD20260119-0002', 2, 1799.00, 3598.00, 100.00, 3498.00, 'wechat', 'paid', '2026-01-19 01:27:33.900178+08', '锦江区春熙路202号', 'express', 'delivered', '2026-01-20 01:27:33.900178+08', '2026-01-21 01:27:33.900178+08', '2026-01-21', '2027-01-21', NULL, 'app', NULL, NULL, 'f', NULL, NULL, NULL, '2026-02-03 01:27:33.900178+08', '2026-02-03 01:27:33.900178+08'), ('91eb4305-4c9d-4007-9e5b-284a3837c976', '155b4309-eca1-4887-8230-50e6fc82b48b', 'e41e86e1-0120-4dcc-b17b-3fd093c405a7', 'ORD20260119-0003', 2, 899.00, 1798.00, 100.00, 1698.00, 'wechat', 'paid', '2026-01-19 01:27:33.900178+08', '锦江区春熙路202号', 'express', 'delivered', '2026-01-20 01:27:33.900178+08', '2026-01-21 01:27:33.900178+08', '2026-01-21', '2027-01-21', NULL, 'app', NULL, NULL, 'f', NULL, NULL, NULL, '2026-02-03 01:27:33.900178+08', '2026-02-03 01:27:33.900178+08'), ('33d67800-d71d-4c9c-b709-7199b7e40db4', 'd1fb55f0-e655-4c60-894f-db9cc6249c11', '57a8385e-abe5-4947-bb19-603acd4a9bc9', 'ORD20260119-0004', 2, 2999.00, 5998.00, 100.00, 5898.00, 'wechat', 'paid', '2026-01-19 01:27:33.900178+08', '江汉区解放大道303号', 'express', 'delivered', '2026-01-20 01:27:33.900178+08', '2026-01-21 01:27:33.900178+08', '2026-01-21', '2027-01-21', NULL, 'app', NULL, NULL, 'f', NULL, NULL, NULL, '2026-02-03 01:27:33.900178+08', '2026-02-03 01:27:33.900178+08'), ('70c91f5c-b4ad-48f0-9983-5bc3fe72f1c0', 'd1fb55f0-e655-4c60-894f-db9cc6249c11', '25106d84-ed54-4f96-b508-51359da411fe', 'ORD20260119-0005', 2, 1799.00, 3598.00, 100.00, 3498.00, 'wechat', 'paid', '2026-01-19 01:27:33.900178+08', '江汉区解放大道303号', 'express', 'delivered', '2026-01-20 01:27:33.900178+08', '2026-01-21 01:27:33.900178+08', '2026-01-21', '2027-01-21', NULL, 'app', NULL, NULL, 'f', NULL, NULL, NULL, '2026-02-03 01:27:33.900178+08', '2026-02-03 01:27:33.900178+08'), ('48e6d597-d3a5-47be-a6f9-a4848df44e63', 'd1fb55f0-e655-4c60-894f-db9cc6249c11', 'e41e86e1-0120-4dcc-b17b-3fd093c405a7', 'ORD20260119-0006', 2, 899.00, 1798.00, 100.00, 1698.00, 'wechat', 'paid', '2026-01-19 01:27:33.900178+08', '江汉区解放大道303号', 'express', 'delivered', '2026-01-20 01:27:33.900178+08', '2026-01-21 01:27:33.900178+08', '2026-01-21', '2027-01-21', NULL, 'app', NULL, NULL, 'f', NULL, NULL, NULL, '2026-02-03 01:27:33.900178+08', '2026-02-03 01:27:33.900178+08');
COMMIT;

-- ----------------------------
-- Table structure for sku
-- ----------------------------
DROP TABLE IF EXISTS "sku";
CREATE TABLE "sku" (
  "sku_id" uuid NOT NULL DEFAULT uuid_generate_v4(),
  "product_id" uuid NOT NULL,
  "sku_code" varchar(50) COLLATE "pg_catalog"."default" NOT NULL,
  "color" varchar(50) COLLATE "pg_catalog"."default",
  "size" varchar(50) COLLATE "pg_catalog"."default",
  "model" varchar(100) COLLATE "pg_catalog"."default",
  "price" numeric(10,2) NOT NULL,
  "original_price" numeric(10,2),
  "cost_price" numeric(10,2),
  "stock_quantity" int4 NOT NULL DEFAULT 0,
  "safety_stock" int4 DEFAULT 10,
  "reserved_quantity" int4 DEFAULT 0,
  "status" varchar(20) COLLATE "pg_catalog"."default" DEFAULT 'active'::character varying,
  "weight" numeric(8,2),
  "dimensions" jsonb,
  "barcode" varchar(100) COLLATE "pg_catalog"."default",
  "qr_code" varchar(100) COLLATE "pg_catalog"."default",
  "created_at" timestamptz(6) DEFAULT CURRENT_TIMESTAMP,
  "updated_at" timestamptz(6) DEFAULT CURRENT_TIMESTAMP,
  "last_stock_update" timestamptz(6),
  "last_price_update" timestamptz(6)
)
;
COMMENT ON TABLE "sku" IS '商品SKU表 - 存储动态商品信息（价格、库存等）';

-- ----------------------------
-- Records of sku
-- ----------------------------
BEGIN;
INSERT INTO "sku" ("sku_id", "product_id", "sku_code", "color", "size", "model", "price", "original_price", "cost_price", "stock_quantity", "safety_stock", "reserved_quantity", "status", "weight", "dimensions", "barcode", "qr_code", "created_at", "updated_at", "last_stock_update", "last_price_update") VALUES ('26373278-f686-4396-b8bd-18f2232a3531', 'c3f26016-09a5-4e00-a759-894856117037', 'SR-1001-BLACK', '黑色', '标准版', 'X1-Standard', 2999.00, 3499.00, NULL, 50, 10, 0, 'active', NULL, NULL, NULL, NULL, '2026-02-03 01:09:19.421202+08', '2026-02-03 01:09:19.421202+08', NULL, NULL), ('57a8385e-abe5-4947-bb19-603acd4a9bc9', 'c3f26016-09a5-4e00-a759-894856117037', 'SR-1001-WHITE', '白色', '标准版', 'X1-Standard', 2999.00, 3499.00, 2200.00, 30, 5, 0, 'active', 4.20, '{"width": 35, "height": 10, "length": 35}', NULL, NULL, '2026-02-03 01:27:33.777679+08', '2026-02-03 01:27:33.777679+08', NULL, NULL), ('7129e2df-534c-40f1-a0e7-5e6b2701c72a', '871d1bdc-1084-4d8b-beb3-b371600fd6df', 'SR-1002-SILVER', '银色', '标准版', 'S2-Standard', 1999.00, 2499.00, 1500.00, 80, 10, 0, 'active', 3.80, '{"width": 33, "height": 9, "length": 33}', NULL, NULL, '2026-02-03 01:27:33.793085+08', '2026-02-03 01:27:33.793085+08', NULL, NULL), ('25106d84-ed54-4f96-b508-51359da411fe', 'd4f50187-99f1-4bcb-ab22-3aab83cc5f5a', 'SR-1003-WHITE', '白色', '标准版', 'T3-Standard', 1799.00, 1999.00, 1300.00, 100, 15, 0, 'active', 3.50, '{"width": 34, "height": 9.5, "length": 34}', NULL, NULL, '2026-02-03 01:27:33.808423+08', '2026-02-03 01:27:33.808423+08', NULL, NULL), ('c8bd8bf1-23b0-4cdd-b58a-104ebb0379ff', '95918f1a-ca69-422f-9bc4-80c8c493e793', 'SR-1004-BLACK', '黑色', '旗舰版', 'C1-Pro', 4599.00, 4999.00, 3200.00, 25, 3, 0, 'active', 5.50, '{"width": 40, "height": 12, "length": 40}', NULL, NULL, '2026-02-03 01:27:33.826051+08', '2026-02-03 01:27:33.826051+08', NULL, NULL), ('e41e86e1-0120-4dcc-b17b-3fd093c405a7', '20d2824c-339d-4718-a300-f7f080d42533', 'SR-1005-BLUE', '蓝色', '入门版', 'B1-Basic', 899.00, 1099.00, 650.00, 150, 20, 0, 'active', 2.80, '{"width": 30, "height": 8, "length": 30}', NULL, NULL, '2026-02-03 01:27:33.842339+08', '2026-02-03 01:27:33.842339+08', NULL, NULL);
COMMIT;

-- ----------------------------
-- Table structure for stock_change_log
-- ----------------------------
DROP TABLE IF EXISTS "stock_change_log";
CREATE TABLE "stock_change_log" (
  "log_id" uuid NOT NULL DEFAULT uuid_generate_v4(),
  "sku_id" uuid NOT NULL,
  "change_type" varchar(20) COLLATE "pg_catalog"."default" NOT NULL,
  "change_quantity" int4 NOT NULL,
  "previous_quantity" int4 NOT NULL,
  "new_quantity" int4 NOT NULL,
  "reference_id" uuid,
  "reference_type" varchar(50) COLLATE "pg_catalog"."default",
  "notes" text COLLATE "pg_catalog"."default",
  "operator_id" uuid,
  "operator_type" varchar(20) COLLATE "pg_catalog"."default",
  "created_at" timestamptz(6) DEFAULT CURRENT_TIMESTAMP
)
;
COMMENT ON TABLE "stock_change_log" IS '库存变更记录表 - 跟踪库存变化历史';

-- ----------------------------
-- Records of stock_change_log
-- ----------------------------
BEGIN;
INSERT INTO "stock_change_log" ("log_id", "sku_id", "change_type", "change_quantity", "previous_quantity", "new_quantity", "reference_id", "reference_type", "notes", "operator_id", "operator_type", "created_at") VALUES ('c9c745ae-b65e-42e8-9070-ad074bd50810', '26373278-f686-4396-b8bd-18f2232a3531', 'restock', 100, 0, 100, NULL, 'initial_stock', '初始库存', NULL, 'system', '2026-02-03 01:27:33.915735+08'), ('ac5e51c5-aab3-4c8d-a2c0-bd3aab3d82f4', '57a8385e-abe5-4947-bb19-603acd4a9bc9', 'restock', 100, 0, 100, NULL, 'initial_stock', '初始库存', NULL, 'system', '2026-02-03 01:27:33.915735+08'), ('57219896-780e-44b0-b75b-caad60c6c5dc', '7129e2df-534c-40f1-a0e7-5e6b2701c72a', 'restock', 100, 0, 100, NULL, 'initial_stock', '初始库存', NULL, 'system', '2026-02-03 01:27:33.915735+08'), ('bf34835a-8f29-4769-8f1d-08e9b415ba55', '25106d84-ed54-4f96-b508-51359da411fe', 'restock', 100, 0, 100, NULL, 'initial_stock', '初始库存', NULL, 'system', '2026-02-03 01:27:33.915735+08'), ('d28a360b-ea92-4ee7-9798-c615e0555ee9', 'c8bd8bf1-23b0-4cdd-b58a-104ebb0379ff', 'restock', 100, 0, 100, NULL, 'initial_stock', '初始库存', NULL, 'system', '2026-02-03 01:27:33.915735+08'), ('3554bee1-bc20-46aa-a121-02f7d9715520', 'e41e86e1-0120-4dcc-b17b-3fd093c405a7', 'restock', 100, 0, 100, NULL, 'initial_stock', '初始库存', NULL, 'system', '2026-02-03 01:27:33.915735+08');
COMMIT;

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS "user";
CREATE TABLE "user" (
  "user_id" uuid NOT NULL DEFAULT uuid_generate_v4(),
  "username" varchar(50) COLLATE "pg_catalog"."default" NOT NULL,
  "email" varchar(100) COLLATE "pg_catalog"."default" NOT NULL,
  "phone" varchar(20) COLLATE "pg_catalog"."default",
  "password_hash" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "full_name" varchar(100) COLLATE "pg_catalog"."default",
  "nickname" varchar(50) COLLATE "pg_catalog"."default",
  "gender" varchar(10) COLLATE "pg_catalog"."default",
  "birth_date" date,
  "avatar_url" varchar(500) COLLATE "pg_catalog"."default",
  "country" varchar(50) COLLATE "pg_catalog"."default",
  "province" varchar(50) COLLATE "pg_catalog"."default",
  "city" varchar(50) COLLATE "pg_catalog"."default",
  "address" text COLLATE "pg_catalog"."default",
  "zip_code" varchar(20) COLLATE "pg_catalog"."default",
  "membership_level" varchar(20) COLLATE "pg_catalog"."default" DEFAULT 'regular'::character varying,
  "total_points" int4 DEFAULT 0,
  "available_points" int4 DEFAULT 0,
  "registration_source" varchar(50) COLLATE "pg_catalog"."default",
  "last_login_at" timestamptz(6),
  "is_email_verified" bool DEFAULT false,
  "is_phone_verified" bool DEFAULT false,
  "is_active" bool DEFAULT true,
  "created_at" timestamptz(6) DEFAULT CURRENT_TIMESTAMP,
  "updated_at" timestamptz(6) DEFAULT CURRENT_TIMESTAMP
)
;
COMMENT ON TABLE "user" IS '用户表 - 存储用户基本信息';

-- ----------------------------
-- Records of user
-- ----------------------------
BEGIN;
INSERT INTO "user" ("user_id", "username", "email", "phone", "password_hash", "full_name", "nickname", "gender", "birth_date", "avatar_url", "country", "province", "city", "address", "zip_code", "membership_level", "total_points", "available_points", "registration_source", "last_login_at", "is_email_verified", "is_phone_verified", "is_active", "created_at", "updated_at") VALUES ('f145ac99-b2a7-4df5-8ba3-2b2236644260', 'zhangsan', 'zhangsan@example.com', '13800138001', '$2b$12$abcdefghijklmnopqrstuv', '张三', '三哥', 'male', '1990-05-15', NULL, '中国', '北京', '北京市', '朝阳区建国路88号', NULL, 'gold', 5000, 3500, 'website', NULL, 't', 't', 't', '2026-02-03 01:27:33.859466+08', '2026-02-03 01:27:33.859466+08'), ('5bdc5848-1c51-44d7-ae23-03cc6d76d32e', 'lisi', 'lisi@example.com', '13800138002', '$2b$12$abcdefghijklmnopqrstuv', '李四', '小李', 'male', '1985-08-22', NULL, '中国', '上海', '上海市', '浦东新区张江路123号', NULL, 'platinum', 12000, 8000, 'app', NULL, 't', 't', 't', '2026-02-03 01:27:33.859466+08', '2026-02-03 01:27:33.859466+08'), ('c24cb2d4-1b26-4ffa-931b-77d4c4a29ac8', 'wangwu', 'wangwu@example.com', '13800138003', '$2b$12$abcdefghijklmnopqrstuv', '王五', '小王', 'female', '1992-11-30', NULL, '中国', '广东', '广州市', '天河区体育西路456号', NULL, 'silver', 2000, 1500, 'wechat', NULL, 't', 't', 't', '2026-02-03 01:27:33.859466+08', '2026-02-03 01:27:33.859466+08'), ('8386986d-8be1-4a9e-a0eb-843f41bd37e8', 'zhaoliu', 'zhaoliu@example.com', '13800138004', '$2b$12$abcdefghijklmnopqrstuv', '赵六', '六哥', 'male', '1988-03-10', NULL, '中国', '浙江', '杭州市', '西湖区文三路789号', NULL, 'regular', 500, 500, 'website', NULL, 't', 'f', 't', '2026-02-03 01:27:33.859466+08', '2026-02-03 01:27:33.859466+08'), ('585703ec-4a7e-48bd-996c-6da363c45282', 'sunqi', 'sunqi@example.com', '13800138005', '$2b$12$abcdefghijklmnopqrstuv', '孙七', '七七', 'female', '1995-07-18', NULL, '中国', '江苏', '南京市', '鼓楼区中山路101号', NULL, 'gold', 6000, 4500, 'app', NULL, 't', 't', 't', '2026-02-03 01:27:33.859466+08', '2026-02-03 01:27:33.859466+08'), ('155b4309-eca1-4887-8230-50e6fc82b48b', 'zhouba', 'zhouba@example.com', '13800138006', '$2b$12$abcdefghijklmnopqrstuv', '周八', '周哥', 'male', '1983-12-05', NULL, '中国', '四川', '成都市', '锦江区春熙路202号', NULL, 'platinum', 15000, 10000, 'website', NULL, 't', 't', 't', '2026-02-03 01:27:33.859466+08', '2026-02-03 01:27:33.859466+08'), ('d1fb55f0-e655-4c60-894f-db9cc6249c11', 'wujiu', 'wujiu@example.com', '13800138007', '$2b$12$abcdefghijklmnopqrstuv', '吴九', '九妹', 'female', '1993-09-25', NULL, '中国', '湖北', '武汉市', '江汉区解放大道303号', NULL, 'silver', 1800, 1200, 'wechat', NULL, 't', 't', 't', '2026-02-03 01:27:33.859466+08', '2026-02-03 01:27:33.859466+08'), ('8caebb37-d3f8-41b1-ba9e-90d37322a03c', 'zhengshi', 'zhengshi@example.com', '13800138008', '$2b$12$abcdefghijklmnopqrstuv', '郑十', '小郑', 'male', '1991-04-12', NULL, '中国', '陕西', '西安市', '雁塔区科技路404号', NULL, 'regular', 300, 300, 'app', NULL, 't', 'f', 't', '2026-02-03 01:27:33.859466+08', '2026-02-03 01:27:33.859466+08');
COMMIT;

-- ----------------------------
-- Function structure for update_sku_price_timestamp
-- ----------------------------
DROP FUNCTION IF EXISTS "update_sku_price_timestamp"();
CREATE FUNCTION "update_sku_price_timestamp"()
  RETURNS "pg_catalog"."trigger" AS $BODY$
BEGIN
    IF OLD.price != NEW.price THEN
        NEW.last_price_update = CURRENT_TIMESTAMP;
    END IF;
    RETURN NEW;
END;
$BODY$
  LANGUAGE plpgsql VOLATILE
  COST 100;

-- ----------------------------
-- Function structure for update_sku_stock_timestamp
-- ----------------------------
DROP FUNCTION IF EXISTS "update_sku_stock_timestamp"();
CREATE FUNCTION "update_sku_stock_timestamp"()
  RETURNS "pg_catalog"."trigger" AS $BODY$
BEGIN
    IF OLD.stock_quantity != NEW.stock_quantity THEN
        NEW.last_stock_update = CURRENT_TIMESTAMP;
    END IF;
    RETURN NEW;
END;
$BODY$
  LANGUAGE plpgsql VOLATILE
  COST 100;

-- ----------------------------
-- Function structure for update_updated_at_column
-- ----------------------------
DROP FUNCTION IF EXISTS "update_updated_at_column"();
CREATE FUNCTION "update_updated_at_column"()
  RETURNS "pg_catalog"."trigger" AS $BODY$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$BODY$
  LANGUAGE plpgsql VOLATILE
  COST 100;

-- ----------------------------
-- Function structure for uuid_generate_v1
-- ----------------------------
DROP FUNCTION IF EXISTS "uuid_generate_v1"();
CREATE FUNCTION "uuid_generate_v1"()
  RETURNS "pg_catalog"."uuid" AS '$libdir/uuid-ossp', 'uuid_generate_v1'
  LANGUAGE c VOLATILE STRICT
  COST 1;

-- ----------------------------
-- Function structure for uuid_generate_v1mc
-- ----------------------------
DROP FUNCTION IF EXISTS "uuid_generate_v1mc"();
CREATE FUNCTION "uuid_generate_v1mc"()
  RETURNS "pg_catalog"."uuid" AS '$libdir/uuid-ossp', 'uuid_generate_v1mc'
  LANGUAGE c VOLATILE STRICT
  COST 1;

-- ----------------------------
-- Function structure for uuid_generate_v3
-- ----------------------------
DROP FUNCTION IF EXISTS "uuid_generate_v3"("namespace" uuid, "name" text);
CREATE FUNCTION "uuid_generate_v3"("namespace" uuid, "name" text)
  RETURNS "pg_catalog"."uuid" AS '$libdir/uuid-ossp', 'uuid_generate_v3'
  LANGUAGE c IMMUTABLE STRICT
  COST 1;

-- ----------------------------
-- Function structure for uuid_generate_v4
-- ----------------------------
DROP FUNCTION IF EXISTS "uuid_generate_v4"();
CREATE FUNCTION "uuid_generate_v4"()
  RETURNS "pg_catalog"."uuid" AS '$libdir/uuid-ossp', 'uuid_generate_v4'
  LANGUAGE c VOLATILE STRICT
  COST 1;

-- ----------------------------
-- Function structure for uuid_generate_v5
-- ----------------------------
DROP FUNCTION IF EXISTS "uuid_generate_v5"("namespace" uuid, "name" text);
CREATE FUNCTION "uuid_generate_v5"("namespace" uuid, "name" text)
  RETURNS "pg_catalog"."uuid" AS '$libdir/uuid-ossp', 'uuid_generate_v5'
  LANGUAGE c IMMUTABLE STRICT
  COST 1;

-- ----------------------------
-- Function structure for uuid_nil
-- ----------------------------
DROP FUNCTION IF EXISTS "uuid_nil"();
CREATE FUNCTION "uuid_nil"()
  RETURNS "pg_catalog"."uuid" AS '$libdir/uuid-ossp', 'uuid_nil'
  LANGUAGE c IMMUTABLE STRICT
  COST 1;

-- ----------------------------
-- Function structure for uuid_ns_dns
-- ----------------------------
DROP FUNCTION IF EXISTS "uuid_ns_dns"();
CREATE FUNCTION "uuid_ns_dns"()
  RETURNS "pg_catalog"."uuid" AS '$libdir/uuid-ossp', 'uuid_ns_dns'
  LANGUAGE c IMMUTABLE STRICT
  COST 1;

-- ----------------------------
-- Function structure for uuid_ns_oid
-- ----------------------------
DROP FUNCTION IF EXISTS "uuid_ns_oid"();
CREATE FUNCTION "uuid_ns_oid"()
  RETURNS "pg_catalog"."uuid" AS '$libdir/uuid-ossp', 'uuid_ns_oid'
  LANGUAGE c IMMUTABLE STRICT
  COST 1;

-- ----------------------------
-- Function structure for uuid_ns_url
-- ----------------------------
DROP FUNCTION IF EXISTS "uuid_ns_url"();
CREATE FUNCTION "uuid_ns_url"()
  RETURNS "pg_catalog"."uuid" AS '$libdir/uuid-ossp', 'uuid_ns_url'
  LANGUAGE c IMMUTABLE STRICT
  COST 1;

-- ----------------------------
-- Function structure for uuid_ns_x500
-- ----------------------------
DROP FUNCTION IF EXISTS "uuid_ns_x500"();
CREATE FUNCTION "uuid_ns_x500"()
  RETURNS "pg_catalog"."uuid" AS '$libdir/uuid-ossp', 'uuid_ns_x500'
  LANGUAGE c IMMUTABLE STRICT
  COST 1;

-- ----------------------------
-- View structure for product_sku_details
-- ----------------------------
DROP VIEW IF EXISTS "product_sku_details";
CREATE VIEW "product_sku_details" AS  SELECT p.product_id,
    p.product_code,
    p.name AS product_name,
    p.brand,
    p.category,
    p.sub_category,
    p.description,
    s.sku_id,
    s.sku_code,
    s.color,
    s.size,
    s.model,
    s.price,
    s.original_price,
    s.stock_quantity,
    s.status AS sku_status,
    s.created_at AS sku_created_at
   FROM product p
     LEFT JOIN sku s ON p.product_id = s.product_id
  WHERE p.is_active = true AND s.status::text = 'active'::text;

-- ----------------------------
-- View structure for user_purchase_details
-- ----------------------------
DROP VIEW IF EXISTS "user_purchase_details";
CREATE VIEW "user_purchase_details" AS  SELECT u.user_id,
    u.username,
    u.email,
    u.full_name,
    pr.purchase_id,
    pr.order_number,
    pr.quantity,
    pr.unit_price,
    pr.total_amount,
    pr.final_amount,
    pr.payment_status,
    pr.shipping_status,
    p.name AS product_name,
    s.sku_code,
    s.color,
    s.model,
    pr.created_at AS purchase_date
   FROM "user" u
     JOIN purchase_record pr ON u.user_id = pr.user_id
     JOIN sku s ON pr.sku_id = s.sku_id
     JOIN product p ON s.product_id = p.product_id;

-- ----------------------------
-- Indexes structure for table price_change_log
-- ----------------------------
CREATE INDEX "idx_price_log_created_at" ON "price_change_log" USING btree (
  "created_at" "pg_catalog"."timestamptz_ops" ASC NULLS LAST
);
CREATE INDEX "idx_price_log_effective_from" ON "price_change_log" USING btree (
  "effective_from" "pg_catalog"."timestamptz_ops" ASC NULLS LAST
);
CREATE INDEX "idx_price_log_sku_id" ON "price_change_log" USING btree (
  "sku_id" "pg_catalog"."uuid_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table price_change_log
-- ----------------------------
ALTER TABLE "price_change_log" ADD CONSTRAINT "price_change_log_pkey" PRIMARY KEY ("log_id");

-- ----------------------------
-- Indexes structure for table product
-- ----------------------------
CREATE INDEX "idx_product_brand" ON "product" USING btree (
  "brand" COLLATE "pg_catalog"."default" "pg_catalog"."text_ops" ASC NULLS LAST
);
CREATE INDEX "idx_product_category" ON "product" USING btree (
  "category" COLLATE "pg_catalog"."default" "pg_catalog"."text_ops" ASC NULLS LAST
);
CREATE INDEX "idx_product_created_at" ON "product" USING btree (
  "created_at" "pg_catalog"."timestamptz_ops" ASC NULLS LAST
);
CREATE INDEX "idx_product_is_active" ON "product" USING btree (
  "is_active" "pg_catalog"."bool_ops" ASC NULLS LAST
);

-- ----------------------------
-- Triggers structure for table product
-- ----------------------------
CREATE TRIGGER "update_product_updated_at" BEFORE UPDATE ON "product"
FOR EACH ROW
EXECUTE PROCEDURE "public"."update_updated_at_column"();

-- ----------------------------
-- Uniques structure for table product
-- ----------------------------
ALTER TABLE "product" ADD CONSTRAINT "product_product_code_key" UNIQUE ("product_code");

-- ----------------------------
-- Primary Key structure for table product
-- ----------------------------
ALTER TABLE "product" ADD CONSTRAINT "product_pkey" PRIMARY KEY ("product_id");

-- ----------------------------
-- Indexes structure for table purchase_record
-- ----------------------------
CREATE INDEX "idx_purchase_created_at" ON "purchase_record" USING btree (
  "created_at" "pg_catalog"."timestamptz_ops" ASC NULLS LAST
);
CREATE INDEX "idx_purchase_order_number" ON "purchase_record" USING btree (
  "order_number" COLLATE "pg_catalog"."default" "pg_catalog"."text_ops" ASC NULLS LAST
);
CREATE INDEX "idx_purchase_payment_status" ON "purchase_record" USING btree (
  "payment_status" COLLATE "pg_catalog"."default" "pg_catalog"."text_ops" ASC NULLS LAST
);
CREATE INDEX "idx_purchase_payment_time" ON "purchase_record" USING btree (
  "payment_time" "pg_catalog"."timestamptz_ops" ASC NULLS LAST
);
CREATE INDEX "idx_purchase_shipping_status" ON "purchase_record" USING btree (
  "shipping_status" COLLATE "pg_catalog"."default" "pg_catalog"."text_ops" ASC NULLS LAST
);
CREATE INDEX "idx_purchase_sku_id" ON "purchase_record" USING btree (
  "sku_id" "pg_catalog"."uuid_ops" ASC NULLS LAST
);
CREATE INDEX "idx_purchase_user_id" ON "purchase_record" USING btree (
  "user_id" "pg_catalog"."uuid_ops" ASC NULLS LAST
);

-- ----------------------------
-- Triggers structure for table purchase_record
-- ----------------------------
CREATE TRIGGER "update_purchase_record_updated_at" BEFORE UPDATE ON "purchase_record"
FOR EACH ROW
EXECUTE PROCEDURE "public"."update_updated_at_column"();

-- ----------------------------
-- Uniques structure for table purchase_record
-- ----------------------------
ALTER TABLE "purchase_record" ADD CONSTRAINT "purchase_record_order_number_key" UNIQUE ("order_number");

-- ----------------------------
-- Primary Key structure for table purchase_record
-- ----------------------------
ALTER TABLE "purchase_record" ADD CONSTRAINT "purchase_record_pkey" PRIMARY KEY ("purchase_id");

-- ----------------------------
-- Indexes structure for table sku
-- ----------------------------
CREATE INDEX "idx_sku_created_at" ON "sku" USING btree (
  "created_at" "pg_catalog"."timestamptz_ops" ASC NULLS LAST
);
CREATE INDEX "idx_sku_price" ON "sku" USING btree (
  "price" "pg_catalog"."numeric_ops" ASC NULLS LAST
);
CREATE INDEX "idx_sku_product_id" ON "sku" USING btree (
  "product_id" "pg_catalog"."uuid_ops" ASC NULLS LAST
);
CREATE INDEX "idx_sku_sku_code" ON "sku" USING btree (
  "sku_code" COLLATE "pg_catalog"."default" "pg_catalog"."text_ops" ASC NULLS LAST
);
CREATE INDEX "idx_sku_status" ON "sku" USING btree (
  "status" COLLATE "pg_catalog"."default" "pg_catalog"."text_ops" ASC NULLS LAST
);
CREATE INDEX "idx_sku_stock_quantity" ON "sku" USING btree (
  "stock_quantity" "pg_catalog"."int4_ops" ASC NULLS LAST
);

-- ----------------------------
-- Triggers structure for table sku
-- ----------------------------
CREATE TRIGGER "update_sku_price_timestamp" BEFORE UPDATE ON "sku"
FOR EACH ROW
EXECUTE PROCEDURE "public"."update_sku_price_timestamp"();
CREATE TRIGGER "update_sku_stock_timestamp" BEFORE UPDATE ON "sku"
FOR EACH ROW
EXECUTE PROCEDURE "public"."update_sku_stock_timestamp"();
CREATE TRIGGER "update_sku_updated_at" BEFORE UPDATE ON "sku"
FOR EACH ROW
EXECUTE PROCEDURE "public"."update_updated_at_column"();

-- ----------------------------
-- Uniques structure for table sku
-- ----------------------------
ALTER TABLE "sku" ADD CONSTRAINT "sku_sku_code_key" UNIQUE ("sku_code");

-- ----------------------------
-- Primary Key structure for table sku
-- ----------------------------
ALTER TABLE "sku" ADD CONSTRAINT "sku_pkey" PRIMARY KEY ("sku_id");

-- ----------------------------
-- Indexes structure for table stock_change_log
-- ----------------------------
CREATE INDEX "idx_stock_log_change_type" ON "stock_change_log" USING btree (
  "change_type" COLLATE "pg_catalog"."default" "pg_catalog"."text_ops" ASC NULLS LAST
);
CREATE INDEX "idx_stock_log_created_at" ON "stock_change_log" USING btree (
  "created_at" "pg_catalog"."timestamptz_ops" ASC NULLS LAST
);
CREATE INDEX "idx_stock_log_reference" ON "stock_change_log" USING btree (
  "reference_id" "pg_catalog"."uuid_ops" ASC NULLS LAST,
  "reference_type" COLLATE "pg_catalog"."default" "pg_catalog"."text_ops" ASC NULLS LAST
);
CREATE INDEX "idx_stock_log_sku_id" ON "stock_change_log" USING btree (
  "sku_id" "pg_catalog"."uuid_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table stock_change_log
-- ----------------------------
ALTER TABLE "stock_change_log" ADD CONSTRAINT "stock_change_log_pkey" PRIMARY KEY ("log_id");

-- ----------------------------
-- Indexes structure for table user
-- ----------------------------
CREATE INDEX "idx_user_created_at" ON "user" USING btree (
  "created_at" "pg_catalog"."timestamptz_ops" ASC NULLS LAST
);
CREATE INDEX "idx_user_email" ON "user" USING btree (
  "email" COLLATE "pg_catalog"."default" "pg_catalog"."text_ops" ASC NULLS LAST
);
CREATE INDEX "idx_user_is_active" ON "user" USING btree (
  "is_active" "pg_catalog"."bool_ops" ASC NULLS LAST
);
CREATE INDEX "idx_user_membership_level" ON "user" USING btree (
  "membership_level" COLLATE "pg_catalog"."default" "pg_catalog"."text_ops" ASC NULLS LAST
);
CREATE INDEX "idx_user_phone" ON "user" USING btree (
  "phone" COLLATE "pg_catalog"."default" "pg_catalog"."text_ops" ASC NULLS LAST
);

-- ----------------------------
-- Triggers structure for table user
-- ----------------------------
CREATE TRIGGER "update_user_updated_at" BEFORE UPDATE ON "user"
FOR EACH ROW
EXECUTE PROCEDURE "public"."update_updated_at_column"();

-- ----------------------------
-- Uniques structure for table user
-- ----------------------------
ALTER TABLE "user" ADD CONSTRAINT "user_username_key" UNIQUE ("username");
ALTER TABLE "user" ADD CONSTRAINT "user_email_key" UNIQUE ("email");
ALTER TABLE "user" ADD CONSTRAINT "user_phone_key" UNIQUE ("phone");

-- ----------------------------
-- Primary Key structure for table user
-- ----------------------------
ALTER TABLE "user" ADD CONSTRAINT "user_pkey" PRIMARY KEY ("user_id");

-- ----------------------------
-- Foreign Keys structure for table price_change_log
-- ----------------------------
ALTER TABLE "price_change_log" ADD CONSTRAINT "price_change_log_sku_id_fkey" FOREIGN KEY ("sku_id") REFERENCES "sku" ("sku_id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- ----------------------------
-- Foreign Keys structure for table purchase_record
-- ----------------------------
ALTER TABLE "purchase_record" ADD CONSTRAINT "purchase_record_sku_id_fkey" FOREIGN KEY ("sku_id") REFERENCES "sku" ("sku_id") ON DELETE RESTRICT ON UPDATE NO ACTION;
ALTER TABLE "purchase_record" ADD CONSTRAINT "purchase_record_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "user" ("user_id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- ----------------------------
-- Foreign Keys structure for table sku
-- ----------------------------
ALTER TABLE "sku" ADD CONSTRAINT "sku_product_id_fkey" FOREIGN KEY ("product_id") REFERENCES "product" ("product_id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- ----------------------------
-- Foreign Keys structure for table stock_change_log
-- ----------------------------
ALTER TABLE "stock_change_log" ADD CONSTRAINT "stock_change_log_sku_id_fkey" FOREIGN KEY ("sku_id") REFERENCES "sku" ("sku_id") ON DELETE CASCADE ON UPDATE NO ACTION;
