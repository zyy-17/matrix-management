-- 如果不存在则创建 tlias 数据库
CREATE DATABASE IF NOT EXISTS tlias DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;

USE tlias;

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
-- Table structure for table `clazz`
--

DROP TABLE IF EXISTS `clazz`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clazz` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID,主键',
  `name` varchar(30) NOT NULL COMMENT '班级名称',
  `room` varchar(20) DEFAULT NULL COMMENT '班级教室',
  `begin_date` date NOT NULL COMMENT '开课时间',
  `end_date` date NOT NULL COMMENT '结课时间',
  `master_id` int unsigned DEFAULT NULL COMMENT '班主任ID, 关联员工表ID',
  `subject` tinyint unsigned NOT NULL COMMENT '学科, 1:java, 2:前端, 3:大数据, 4:Python, 5:Go, 6: 嵌入式',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='班级表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clazz`
--

LOCK TABLES `clazz` WRITE;
/*!40000 ALTER TABLE `clazz` DISABLE KEYS */;
INSERT INTO `clazz` VALUES (1,'JavaEE就业163期','212','2024-04-30','2024-06-29',10,1,'2024-06-01 17:08:23','2024-06-01 17:39:58'),(2,'前端就业90期','210','2024-07-10','2024-01-20',3,2,'2024-06-01 17:45:12','2024-06-01 17:45:12'),(3,'JavaEE就业165期','108','2024-06-15','2024-12-25',6,1,'2024-06-01 17:45:40','2024-06-01 17:45:40'),(4,'JavaEE就业166期','D105','2024-07-20','2027-02-06',19,6,'2024-06-01 17:46:10','2024-06-01 17:46:10'),(5,'大数据就业58期','209','2024-08-01','2024-02-15',7,3,'2024-06-01 17:51:21','2024-06-01 17:51:21'),(6,'JavaEE就业167期','325','2024-11-20','2024-05-10',36,1,'2024-11-15 11:35:46','2024-12-13 14:31:24'),(7,'Java就业21班','A101','2025-09-01','2026-02-01',1,1,'2026-06-02 15:20:19','2026-06-02 15:20:19'),(8,'前端开发15班','B209','2025-10-15','2026-03-15',2,2,'2026-06-02 15:20:19','2026-06-06 23:20:55'),(9,'大数据进阶08班','C301','2025-11-01','2026-04-01',3,3,'2026-06-02 15:20:19','2026-06-02 15:20:19'),(10,'Python全栈05班','D401','2025-11-20','2026-04-20',4,4,'2026-06-02 15:20:19','2026-06-02 15:20:19'),(11,'Go后端02班','E502','2025-12-01','2026-05-01',4,5,'2026-06-02 15:20:19','2026-06-13 12:16:31'),(12,'嵌入式开发01班','A102','2025-08-15','2026-01-15',6,6,'2026-06-02 15:20:19','2026-06-02 15:20:19'),(13,'Java基础09班','B203','2025-07-01','2025-12-01',1,1,'2026-06-02 15:20:19','2026-06-02 15:20:19'),(14,'前端大神03班','C302','2025-06-10','2025-11-10',2,2,'2026-06-02 15:20:19','2026-06-02 15:20:19'),(15,'Python入门12班','D402','2025-05-01','2025-10-01',3,4,'2026-06-02 15:20:19','2026-06-02 15:20:19'),(16,'大数据零基础01班','E509','2025-04-01','2025-09-01',6,3,'2026-06-02 15:20:19','2026-06-02 15:20:19'),(17,'Java就业22班','A103','2026-02-15','2026-07-15',1,1,'2026-06-02 15:20:19','2026-06-02 15:20:19'),(18,'前端开发16班','B204','2026-03-01','2026-08-01',2,2,'2026-06-02 15:20:19','2026-06-02 15:20:19'),(19,'大数据进阶09班','C303','2026-03-20','2026-08-20',3,3,'2026-06-02 15:20:19','2026-06-02 15:20:19'),(20,'Python全栈06班','D403','2026-04-01','2026-09-01',4,4,'2026-06-02 15:20:19','2026-06-02 15:20:19'),(21,'Go后端03班','E504','2026-04-15','2026-09-15',5,5,'2026-06-02 15:20:19','2026-06-02 15:20:19'),(22,'嵌入式开发02班','A104','2026-05-01','2026-10-01',6,6,'2026-06-02 15:20:19','2026-06-02 15:20:19'),(23,'Java就业23班','B205','2026-01-10','2026-06-10',1,1,'2026-06-02 15:20:19','2026-06-02 15:20:19'),(24,'前端开发17班','C304','2026-02-01','2026-07-01',2,2,'2026-06-02 15:20:19','2026-06-02 15:20:19'),(25,'Python全栈07班','D404','2026-05-15','2026-11-15',3,4,'2026-06-02 15:20:19','2026-06-02 15:20:19'),(26,'Java架构师01班','E505','2026-03-10','2026-09-10',4,1,'2026-06-02 15:20:19','2026-06-02 15:20:19'),(27,'Java暑期强化01班','A201','2026-07-01','2026-12-01',1,1,'2026-06-02 15:20:19','2026-06-02 15:20:19'),(28,'前端暑期班05班','B301','2026-07-15','2026-12-15',2,2,'2026-06-02 15:20:19','2026-06-02 15:20:19'),(30,'Python人工智能01班','D501','2026-08-15','2027-01-15',4,4,'2026-06-02 15:20:19','2026-06-02 15:20:19'),(32,'嵌入式实战03班','A202','2026-10-01','2027-03-01',6,6,'2026-06-02 15:20:19','2026-06-02 15:20:19'),(33,'Java就业24班','B302','2026-11-01','2027-04-01',1,1,'2026-06-02 15:20:19','2026-06-02 15:20:19'),(34,'前端开发18班','C402','2026-12-01','2027-05-01',2,2,'2026-06-02 15:20:19','2026-06-02 15:20:19'),(35,'大数据进阶10班','D502','2027-01-01','2027-06-01',3,3,'2026-06-02 15:20:19','2026-06-02 15:20:19'),(36,'Python全栈08班','E602','2027-02-01','2027-07-01',4,4,'2026-06-02 15:20:19','2026-06-02 15:20:19'),(37,'Java基础开发56班','B112','2025-05-06','2027-06-09',2,1,'2026-06-02 16:12:02','2026-06-02 16:12:02'),(38,'后端大神43班','A505','2025-05-04','2025-06-18',10,3,'2026-06-02 16:12:55','2026-06-02 16:12:55'),(39,'大数据基础开发66班','C404','2022-06-05','2030-06-11',37,3,'2026-06-06 23:20:17','2026-06-06 23:20:29');
/*!40000 ALTER TABLE `clazz` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dept`
--

DROP TABLE IF EXISTS `dept`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dept` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID, 主键',
  `name` varchar(10) NOT NULL COMMENT '部门名称',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='部门表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dept`
--

LOCK TABLES `dept` WRITE;
/*!40000 ALTER TABLE `dept` DISABLE KEYS */;
INSERT INTO `dept` VALUES (1,'学工部','2024-09-25 09:47:40','2024-09-25 09:47:40'),(2,'教研部','2024-09-25 09:47:40','2024-09-09 15:17:04'),(3,'咨询部','2024-09-25 09:47:40','2024-09-30 21:26:24'),(4,'就业部','2024-09-25 09:47:40','2024-09-25 09:47:40'),(9,'研发部','2026-05-22 19:39:58','2026-05-22 19:39:58'),(10,'编辑部','2026-05-22 19:40:47','2026-05-22 21:15:25'),(11,'财务部','2026-05-22 19:58:10','2026-05-22 19:58:10'),(12,'运维部','2026-05-22 21:22:00','2026-06-03 16:44:02'),(18,'记者部','2026-05-23 13:55:41','2026-05-23 13:55:41'),(29,'科技部','2026-06-12 21:28:20','2026-06-12 21:28:20'),(30,'体育部','2026-06-13 19:16:34','2026-06-13 19:18:48');
/*!40000 ALTER TABLE `dept` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emp`
--

DROP TABLE IF EXISTS `emp`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `emp` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID, 主键',
  `username` varchar(20) NOT NULL COMMENT '用户名',
  `password` varchar(32) DEFAULT '123456' COMMENT '密码',
  `name` varchar(10) NOT NULL COMMENT '姓名',
  `gender` tinyint unsigned NOT NULL COMMENT '性别, 1:男, 2:女',
  `phone` char(11) NOT NULL COMMENT '手机号',
  `job` tinyint unsigned DEFAULT NULL COMMENT '职位, 1 班主任, 2 讲师, 3 学工主管, 4 教研主管, 5 咨询师',
  `salary` int unsigned DEFAULT NULL COMMENT '薪资',
  `image` varchar(255) DEFAULT NULL COMMENT '头像',
  `entry_date` date DEFAULT NULL COMMENT '入职日期',
  `dept_id` int unsigned DEFAULT NULL COMMENT '部门ID',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `phone` (`phone`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='员工表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emp`
--

LOCK TABLES `emp` WRITE;
/*!40000 ALTER TABLE `emp` DISABLE KEYS */;
INSERT INTO `emp` VALUES (1,'shinaian','123456','施耐庵',1,'13309090001',4,15000,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2000-01-01',2,'2023-10-20 16:35:33','2023-10-20 16:35:33'),(2,'songjiang','123456','宋江',1,'13309090002',2,8600,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2015-01-01',2,'2023-10-20 16:35:33','2023-10-20 16:35:33'),(3,'lujunyi','123456','卢俊义',1,'13309090003',2,8900,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2008-05-01',2,'2023-10-20 16:35:33','2023-10-20 16:35:33'),(4,'wuyong','123456','吴用',1,'13309090004',2,9200,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2007-01-01',2,'2023-10-20 16:35:33','2023-10-20 16:35:33'),(6,'sunerniang','123456','孙二娘',2,'13309090015',2,10900,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2011-05-01',2,'2023-10-20 16:35:33','2023-10-20 16:35:33'),(7,'liying','12345678','李应',1,'13309090017',1,5800,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2015-03-21',1,'2023-10-20 16:35:33','2023-10-20 16:35:33'),(10,'yangzhi','123456','杨志',1,'13309090013',1,5300,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2012-11-01',1,'2023-10-20 16:35:33','2023-10-20 16:35:33'),(14,'shijin','123456','史进',1,'13309090014',2,10600,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2002-08-01',2,'2023-10-20 16:35:33','2023-10-20 16:35:33'),(16,'luzhishen','123456','鲁智深',1,'13309090016',2,9600,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2010-01-01',2,'2023-10-20 16:35:33','2023-10-20 16:35:33'),(18,'shiqian','123456','时迁',1,'13309090018',2,10200,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2015-01-01',2,'2023-10-20 16:35:33','2023-10-20 16:35:33'),(19,'gudasao','123456','顾大嫂',2,'13309090019',2,10500,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2008-01-01',2,'2023-10-20 16:35:33','2023-10-20 16:35:33'),(20,'ruanxiaoer','123456','阮小二',1,'13309090020',2,10800,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2018-01-01',2,'2023-10-20 16:35:33','2023-10-20 16:35:33'),(21,'ruanxiaowu','123456','阮小五',1,'13309090021',5,5200,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2015-01-01',3,'2023-10-20 16:35:33','2023-10-20 16:35:33'),(22,'ruanxiaoqi','123456','阮小七',1,'13309090022',5,5500,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2016-01-01',3,'2023-10-20 16:35:33','2023-10-20 16:35:33'),(23,'ruanji','123456','阮籍',1,'13309090023',5,5800,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2012-01-01',3,'2023-10-20 16:35:33','2023-10-20 16:35:33'),(24,'tongwei','123456','童威',1,'13309090024',5,5000,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2006-01-01',3,'2023-10-20 16:35:33','2023-10-20 16:35:33'),(25,'tongmeng','123456','童猛',1,'13309090025',5,4800,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2002-01-01',3,'2023-10-20 16:35:33','2023-10-20 16:35:33'),(26,'yanshun','123456','燕顺',1,'13309090026',5,5400,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2011-01-01',3,'2023-10-20 16:35:33','2023-10-20 16:35:33'),(27,'lijun','123456','李俊',1,'13309090027',2,6600,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2004-01-01',2,'2023-10-20 16:35:33','2023-10-20 16:35:33'),(28,'lizhong','123456','李忠',1,'13309090028',5,5000,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2007-01-01',3,'2023-10-20 16:35:33','2023-10-20 16:35:33'),(30,'liyun','123456','李云',1,'13309090030',NULL,NULL,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2020-03-01',NULL,'2023-10-20 16:35:33','2023-10-20 16:35:33'),(36,'linghuchong','123456','令狐冲',1,'18809091212',2,6800,'https://web-framework.oss-cn-hangzhou.aliyuncs.com/2023/1.jpg','2023-10-19',2,'2023-10-20 20:30:00','2023-10-20 20:30:00'),(42,'wangwu','123456','王五',1,'15756015608',4,9000,'','2026-05-03',9,'2026-05-30 11:31:27','2026-05-30 11:31:27'),(44,'sunqi','123456','孙七',2,'17549873899',4,8888,'https://zyy6917.oss-cn-beijing.aliyuncs.com/2026/05/6dc2d733-3ace-4f6e-8a95-b8bf1b668300.png','2026-04-27',12,'2026-05-30 15:03:37','2026-05-31 16:19:39'),(47,'zhangxiaohan','123456','张晓涵',2,'17451348596',4,8000,'https://zyy6917.oss-cn-beijing.aliyuncs.com/2026/05/4e6d9fb1-d971-4443-819f-cbf98e7eb488.jpg','2026-05-03',11,'2026-05-31 15:08:35','2026-05-31 15:08:35'),(48,'liuxiaoyu','123456','刘小宇',1,'15848965632',3,8999,'https://zyy6917.oss-cn-beijing.aliyuncs.com/2026/05/76c20b97-c37f-40cb-b4c5-2bc5e6b924b8.jpg','2026-04-26',12,'2026-05-31 16:50:47','2026-06-04 13:45:12'),(49,'sunjiu','123456','孙九',2,'14625698463',3,9000,NULL,'2026-06-03',1,'2026-06-13 12:20:07','2026-06-13 12:20:07');
/*!40000 ALTER TABLE `emp` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emp_expr`
--

DROP TABLE IF EXISTS `emp_expr`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `emp_expr` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID, 主键',
  `emp_id` int unsigned DEFAULT NULL COMMENT '员工ID',
  `begin` date DEFAULT NULL COMMENT '开始时间',
  `end` date DEFAULT NULL COMMENT '结束时间',
  `company` varchar(50) DEFAULT NULL COMMENT '公司名称',
  `job` varchar(50) DEFAULT NULL COMMENT '职位',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='工作经历';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emp_expr`
--

LOCK TABLES `emp_expr` WRITE;
/*!40000 ALTER TABLE `emp_expr` DISABLE KEYS */;
INSERT INTO `emp_expr` VALUES (8,47,'2026-04-26','2026-05-11','阿里','后端开发'),(9,47,'2026-05-15','2026-05-30','字节跳动','算法工程师'),(10,44,'2026-05-01','2026-05-05','拼夕夕','前台'),(11,44,'2026-05-07','2026-05-19','转转','回收手机'),(17,38,'2026-05-01','2026-05-11','阿里巴巴','前端开发'),(18,38,'2026-05-13','2026-05-21','腾讯','算法工程师'),(19,48,'2026-05-01','2026-05-05','英伟达','工程师'),(20,48,'2026-05-12','2026-05-24','阿里','前台'),(21,48,'2026-05-25','2026-05-31','苹果','芯片研究'),(22,49,'2026-06-10','2026-06-27','百度','Java开发');
/*!40000 ALTER TABLE `emp_expr` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emp_log`
--

DROP TABLE IF EXISTS `emp_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `emp_log` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID, 主键',
  `operate_time` datetime DEFAULT NULL COMMENT '操作时间',
  `info` varchar(2000) DEFAULT NULL COMMENT '日志信息',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='员工日志表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emp_log`
--

LOCK TABLES `emp_log` WRITE;
/*!40000 ALTER TABLE `emp_log` DISABLE KEYS */;
INSERT INTO `emp_log` VALUES (1,'2026-05-30 15:03:37','新增员工Emp(id=44, username=sunqi, password=null, name=孙七, gender=2, phone=17549873652, job=4, salary=8000, image=, entryDate=2026-04-27, deptId=12, createTime=2026-05-30T15:03:36.615429900, updateTime=2026-05-30T15:03:36.615429900, deptName=null, exprList=null)'),(2,'2026-05-31 11:15:50','新增员工Emp(id=45, username=zhangxiaoyu, password=null, name=张小宇, gender=1, phone=19654893269, job=3, salary=9000, image=https://zyy6917.oss-cn-beijing.aliyuncs.com/2026/05/4088085f-4507-482a-953c-7c93663fb55a.jpg, entryDate=2026-04-27, deptId=12, createTime=2026-05-31T11:15:50.318865, updateTime=2026-05-31T11:15:50.318865, deptName=null, exprList=null)'),(3,'2026-05-31 13:30:51','新增员工Emp(id=46, username=zhouxiaoqiao, password=null, name=周小乔, gender=2, phone=14869874526, job=5, salary=9000, image=https://zyy6917.oss-cn-beijing.aliyuncs.com/2026/05/e0787246-4fee-47bc-98ab-266a55d8f813.png, entryDate=2026-05-25, deptId=18, createTime=2026-05-31T13:30:51.336095700, updateTime=2026-05-31T13:30:51.336095700, deptName=null, exprList=[EmpExpr(id=null, empId=46, begin=2026-05-05, end=2026-05-18, company=腾讯, job=后端开发), EmpExpr(id=null, empId=46, begin=2026-05-25, end=2026-05-31, company=百度, job=全站工程师)])'),(4,'2026-05-31 15:08:35','新增员工Emp(id=47, username=zhangxiaohan, password=null, name=张晓涵, gender=2, phone=17451348596, job=4, salary=8000, image=https://zyy6917.oss-cn-beijing.aliyuncs.com/2026/05/4e6d9fb1-d971-4443-819f-cbf98e7eb488.jpg, entryDate=2026-05-03, deptId=11, createTime=2026-05-31T15:08:34.690510900, updateTime=2026-05-31T15:08:34.690510900, deptName=null, exprList=[EmpExpr(id=null, empId=47, begin=2026-04-26, end=2026-05-11, company=阿里, job=后端开发), EmpExpr(id=null, empId=47, begin=2026-05-15, end=2026-05-30, company=字节跳动, job=算法工程师)])'),(5,'2026-05-31 16:50:47','新增员工Emp(id=48, username=zhangxiaoyu, password=null, name=张小宇, gender=1, phone=15848965632, job=3, salary=80000, image=https://zyy6917.oss-cn-beijing.aliyuncs.com/2026/05/76c20b97-c37f-40cb-b4c5-2bc5e6b924b8.jpg, entryDate=2026-04-26, deptId=4, createTime=2026-05-31T16:50:47.454112300, updateTime=2026-05-31T16:50:47.454112300, deptName=null, exprList=[EmpExpr(id=null, empId=48, begin=2026-05-01, end=2026-05-05, company=英伟达, job=工程师), EmpExpr(id=null, empId=48, begin=2026-05-12, end=2026-05-24, company=阿里, job=前台)])'),(6,'2026-06-13 12:20:07','新增员工Emp(id=49, username=sunjiu, password=null, name=孙九, gender=2, phone=14625698463, job=3, salary=9000, image=null, entryDate=2026-06-03, deptId=1, createTime=2026-06-13T12:20:07.135914100, updateTime=2026-06-13T12:20:07.135914100, deptName=null, exprList=[EmpExpr(id=null, empId=49, begin=2026-06-10, end=2026-06-27, company=百度, job=Java开发)])'),(7,'2026-06-13 19:25:04','新增员工Emp(id=50, username=test, password=null, name=test, gender=2, phone=15426458453, job=4, salary=8000, image=, entryDate=2026-06-14, deptId=10, createTime=2026-06-13T19:25:03.831356400, updateTime=2026-06-13T19:25:03.832356600, deptName=null, exprList=[EmpExpr(id=null, empId=50, begin=2026-06-01, end=2026-07-23, company=阿里, job=后端开发), EmpExpr(id=null, empId=50, begin=2026-07-30, end=2027-07-07, company=腾讯, job=算法工程师)])');
/*!40000 ALTER TABLE `emp_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `operate_log`
--

DROP TABLE IF EXISTS `operate_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `operate_log` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `operate_emp_id` int unsigned DEFAULT NULL COMMENT '操作人ID',
  `operate_time` datetime DEFAULT NULL COMMENT '操作时间',
  `class_name` varchar(100) DEFAULT NULL COMMENT '操作的类名',
  `method_name` varchar(100) DEFAULT NULL COMMENT '操作的方法名',
  `method_params` varchar(2000) DEFAULT NULL COMMENT '方法参数',
  `return_value` varchar(2000) DEFAULT NULL COMMENT '返回值',
  `cost_time` bigint unsigned DEFAULT NULL COMMENT '方法执行耗时, 单位:ms',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='操作日志表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `operate_log`
--

LOCK TABLES `operate_log` WRITE;
/*!40000 ALTER TABLE `operate_log` DISABLE KEYS */;
INSERT INTO `operate_log` VALUES (1,1,'2026-06-06 19:53:05','com.itheima.controller.DeptController','add','[Dept(id=null, name=123, createTime=2026-06-06T19:53:04.903807800, updateTime=2026-06-06T19:53:04.903807800)]','Result(code=1, msg=success, data=null)',26),(2,1,'2026-06-06 19:53:10','com.itheima.controller.DeptController','updateById','[Dept(id=22, name=123666, createTime=2026-06-06T19:53:05, updateTime=2026-06-06T19:53:10.456263)]','Result(code=1, msg=success, data=null)',15),(3,1,'2026-06-06 19:53:13','com.itheima.controller.DeptController','deleteById','[22]','Result(code=1, msg=success, data=null)',20),(4,4,'2026-06-06 20:56:55','com.itheima.controller.DeptController','add','[Dept(id=null, name=666, createTime=2026-06-06T20:56:55.092870100, updateTime=2026-06-06T20:56:55.092870100)]','Result(code=1, msg=success, data=null)',43),(5,4,'2026-06-06 20:57:03','com.itheima.controller.DeptController','updateById','[Dept(id=23, name=666145, createTime=2026-06-06T20:56:55, updateTime=2026-06-06T20:57:02.582061300)]','Result(code=1, msg=success, data=null)',9),(6,4,'2026-06-06 20:57:05','com.itheima.controller.DeptController','deleteById','[23]','Result(code=1, msg=success, data=null)',32),(7,18,'2026-06-06 21:45:49','com.itheima.controller.DeptController','add','[Dept(id=null, name=865, createTime=2026-06-06T21:45:49.376436200, updateTime=2026-06-06T21:45:49.376436200)]','Result(code=1, msg=success, data=null)',27),(8,18,'2026-06-06 21:45:55','com.itheima.controller.DeptController','updateById','[Dept(id=24, name=865999, createTime=2026-06-06T21:45:49, updateTime=2026-06-06T21:45:55.372214700)]','Result(code=1, msg=success, data=null)',7),(9,18,'2026-06-06 21:45:58','com.itheima.controller.DeptController','deleteById','[24]','Result(code=1, msg=success, data=null)',10),(10,10,'2026-06-06 23:20:17','com.itheima.controller.ClazzController','save','[Clazz(id=null, name=大数据基础开发66班, room=C404, beginDate=2022-06-05, endDate=2030-06-11, masterId=44, subject=3, createTime=2026-06-06T23:20:16.670529100, updateTime=2026-06-06T23:20:16.670529100, masterName=null, status=null)]','Result(code=1, msg=success, data=null)',57),(11,10,'2026-06-06 23:20:29','com.itheima.controller.ClazzController','update','[Clazz(id=39, name=大数据基础开发66班, room=C404, beginDate=2022-06-05, endDate=2030-06-11, masterId=37, subject=3, createTime=2026-06-06T23:20:17, updateTime=2026-06-06T23:20:28.788155400, masterName=孙七, status=null)]','Result(code=1, msg=success, data=null)',21),(12,10,'2026-06-06 23:20:55','com.itheima.controller.ClazzController','update','[Clazz(id=8, name=前端开发15班, room=B209, beginDate=2025-10-15, endDate=2026-03-15, masterId=2, subject=2, createTime=2026-06-02T15:20:19, updateTime=2026-06-06T23:20:54.710498700, masterName=宋江, status=null)]','Result(code=1, msg=success, data=null)',14),(13,24,'2026-06-06 23:21:38','com.itheima.controller.DeptController','add','[Dept(id=null, name=567, createTime=2026-06-06T23:21:37.606412400, updateTime=2026-06-06T23:21:37.606412400)]','Result(code=1, msg=success, data=null)',15),(14,24,'2026-06-06 23:21:45','com.itheima.controller.DeptController','updateById','[Dept(id=25, name=567123, createTime=2026-06-06T23:21:38, updateTime=2026-06-06T23:21:44.594018200)]','Result(code=1, msg=success, data=null)',15),(15,24,'2026-06-06 23:21:47','com.itheima.controller.DeptController','deleteById','[25]','Result(code=1, msg=success, data=null)',17),(16,2,'2026-06-07 16:40:47','com.itheima.controller.DeptController','add','[Dept(id=null, name=999, createTime=2026-06-07T16:40:46.606225600, updateTime=2026-06-07T16:40:46.606225600)]','Result(code=1, msg=success, data=null)',32),(17,2,'2026-06-07 16:40:52','com.itheima.controller.DeptController','updateById','[Dept(id=26, name=999666, createTime=2026-06-07T16:40:47, updateTime=2026-06-07T16:40:52.462071600)]','Result(code=1, msg=success, data=null)',10),(18,2,'2026-06-07 16:40:55','com.itheima.controller.DeptController','deleteById','[26]','Result(code=1, msg=success, data=null)',22),(19,2,'2026-06-07 16:43:04','com.itheima.controller.DeptController','add','[Dept(id=null, name=111, createTime=2026-06-07T16:43:03.513889800, updateTime=2026-06-07T16:43:03.514881100)]','Result(code=1, msg=success, data=null)',38),(20,2,'2026-06-07 16:43:09','com.itheima.controller.DeptController','updateById','[Dept(id=27, name=1116656, createTime=2026-06-07T16:43:04, updateTime=2026-06-07T16:43:09.148035700)]','Result(code=1, msg=success, data=null)',18),(21,2,'2026-06-07 16:43:12','com.itheima.controller.DeptController','deleteById','[27]','Result(code=1, msg=success, data=null)',20),(26,3,'2026-06-12 20:53:38','com.itheima.controller.ClazzController','save','[Clazz(id=null, name=budsdbsa, room=132423, beginDate=2026-06-01, endDate=2026-06-17, masterId=6, subject=3, createTime=2026-06-12T20:53:38.452926700, updateTime=2026-06-12T20:53:38.452926700, masterName=null, status=null)]','Result(code=1, msg=success, data=null)',62),(27,3,'2026-06-12 20:53:47','com.itheima.controller.ClazzController','update','[Clazz(id=41, name=budsdbsa, room=132423, beginDate=2026-06-01, endDate=2026-06-17, masterId=6, subject=5, createTime=2026-06-12T20:53:38, updateTime=2026-06-12T20:53:47.442673600, masterName=孙二娘, status=null)]','Result(code=1, msg=success, data=null)',18),(28,3,'2026-06-12 20:53:51','com.itheima.controller.ClazzController','delete','[41]','Result(code=1, msg=success, data=null)',27),(29,3,'2026-06-12 21:28:20','com.itheima.controller.DeptController','add','[Dept(id=null, name=科技部, createTime=2026-06-12T21:28:19.634727200, updateTime=2026-06-12T21:28:19.634727200)]','Result(code=1, msg=success, data=null)',21),(30,2,'2026-06-13 12:16:31','com.itheima.controller.ClazzController','update','[Clazz(id=11, name=Go后端02班, room=E502, beginDate=2025-12-01, endDate=2026-05-01, masterId=4, subject=5, createTime=2026-06-02T15:20:19, updateTime=2026-06-13T12:16:30.859229300, masterName=null, status=null)]','Result(code=1, msg=success, data=null)',24),(31,2,'2026-06-13 19:16:34','com.itheima.controller.DeptController','add','[Dept(id=null, name=运营部, createTime=2026-06-13T19:16:34.284571900, updateTime=2026-06-13T19:16:34.284571900)]','Result(code=1, msg=success, data=null)',26),(32,2,'2026-06-13 19:18:48','com.itheima.controller.DeptController','updateById','[Dept(id=30, name=体育部, createTime=2026-06-13T19:16:34, updateTime=2026-06-13T19:18:47.510873100)]','Result(code=1, msg=success, data=null)',15);
/*!40000 ALTER TABLE `operate_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student`
--

DROP TABLE IF EXISTS `student`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID,主键',
  `name` varchar(10) NOT NULL COMMENT '姓名',
  `no` char(10) NOT NULL COMMENT '学号',
  `gender` tinyint unsigned NOT NULL COMMENT '性别, 1: 男, 2: 女',
  `phone` varchar(11) NOT NULL COMMENT '手机号',
  `id_card` char(18) NOT NULL COMMENT '身份证号',
  `is_college` tinyint unsigned NOT NULL COMMENT '是否来自于院校, 1:是, 0:否',
  `address` varchar(100) DEFAULT NULL COMMENT '联系地址',
  `degree` tinyint unsigned DEFAULT NULL COMMENT '最高学历, 1:初中, 2:高中, 3:大专, 4:本科, 5:硕士, 6:博士',
  `graduation_date` date DEFAULT NULL COMMENT '毕业时间',
  `clazz_id` int unsigned NOT NULL COMMENT '班级ID, 关联班级表ID',
  `violation_count` tinyint unsigned NOT NULL DEFAULT '0' COMMENT '违纪次数',
  `violation_score` tinyint unsigned NOT NULL DEFAULT '0' COMMENT '违纪扣分',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `no` (`no`),
  UNIQUE KEY `phone` (`phone`),
  UNIQUE KEY `id_card` (`id_card`)
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='学员表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student`
--

LOCK TABLES `student` WRITE;
/*!40000 ALTER TABLE `student` DISABLE KEYS */;
INSERT INTO `student` VALUES (1,'段誉','2022000001',1,'18800000001','110120000300200001',1,'北京市昌平区建材城西路1号',2,'2027-07-17',9,0,0,'2024-11-14 21:22:19','2026-06-03 15:41:52'),(2,'萧峰','2022000002',1,'18800210003','110120000300200002',1,'北京市昌平区建材城西路2号',2,'2022-07-01',1,0,0,'2024-11-14 21:22:19','2024-11-14 21:22:19'),(3,'虚竹','2022000003',1,'18800013001','110120000300200003',1,'北京市昌平区建材城西路3号',2,'2024-07-01',1,0,0,'2024-11-14 21:22:19','2024-11-14 21:22:19'),(4,'萧远山','2022000004',1,'18800003211','110120000300200004',1,'北京市昌平区建材城西路4号',5,'2024-07-01',5,0,0,'2024-11-14 21:22:19','2026-06-03 15:42:13'),(5,'阿朱','2022000005',2,'18800160002','110120000300200005',1,'北京市昌平区建材城西路5号',4,'2020-07-01',1,0,0,'2024-11-14 21:22:19','2024-11-14 21:22:19'),(6,'阿紫','2022000006',2,'18800000034','110120000300200006',1,'北京市昌平区建材城西路6号',4,'2021-07-01',2,0,0,'2024-11-14 21:22:19','2024-11-14 21:22:19'),(8,'康敏','2022000008',2,'18800000077','110120000300200008',1,'北京市昌平区建材城西路8号',5,'2024-07-01',2,0,0,'2024-11-14 21:22:19','2024-11-14 21:22:19'),(9,'徐长老','2022000009',1,'18800000341','110120000300200009',1,'北京市昌平区建材城西路9号',6,'2024-07-01',21,2,13,'2024-11-14 21:22:19','2026-06-03 17:19:22'),(11,'钟万仇','2022000011',1,'18800000391','110120000300200011',1,'北京市昌平区建材城西路11号',4,'2021-07-01',1,1,20,'2024-11-14 21:22:19','2026-06-03 17:18:31'),(12,'崔百泉','2022000012',1,'18800000781','110120000300200018',1,'北京市昌平区建材城西路12号',5,'2026-07-18',27,6,17,'2024-11-14 21:22:19','2024-12-13 14:33:58'),(13,'耶律洪基','2022000013',1,'18800008901','110120000300200013',1,'北京市昌平区建材城西路13号',4,'2024-07-01',2,0,0,'2024-11-14 21:22:19','2024-11-15 16:21:21'),(14,'天山童姥','2022000014',2,'18800009201','110120000300200014',1,'北京市昌平区建材城西路14号',4,'2024-07-01',1,0,0,'2024-11-14 21:22:19','2024-11-15 16:21:17'),(15,'刘竹庄','2022000015',1,'18800009401','110120000300200015',1,'北京市昌平区建材城西路15号',3,'2020-07-01',4,3,23,'2024-11-14 21:22:19','2026-06-03 17:19:10'),(16,'李春来','2022000016',1,'18800008501','110120000300200016',1,'北京市昌平区建材城西路16号',4,'2021-07-01',4,0,0,'2024-11-14 21:22:19','2024-11-14 21:22:19'),(17,'王语嫣','2022000017',2,'18800007601','110120000300200017',1,'北京市昌平区建材城西路17号',2,'2022-07-01',4,0,0,'2024-11-14 21:22:19','2024-11-14 21:22:19'),(20,'陈琪琪','2026000002',2,'15463255896','345624200610308964',1,'安徽工业大学',4,'2026-06-20',6,1,40,'2026-06-03 14:57:46','2026-06-03 17:18:43'),(21,'林文瀚','2026000054',1,'18922335678','340502199905122416',1,'安徽省马鞍山市花山区湖东路街道',3,'2028-06-10',18,1,10,'2026-06-03 16:01:18','2026-06-03 17:18:23'),(22,'沈思瑶','2026000006',2,'17755669821','340203200003211527',1,'安徽省芜湖市镜湖区北京路',5,'2026-06-11',35,1,5,'2026-06-03 16:41:33','2026-06-03 17:19:15'),(23,'吴佳宁','2026000013',2,'18633227791','330108199907152245',0,'浙江省杭州市滨江区长河街道',5,'2024-06-27',19,0,0,'2026-06-03 16:50:06','2026-06-03 16:50:06'),(24,'林青霞','2026000101',2,'13800000001','110101199001010011',1,'上海市',4,'2025-06-01',11,0,0,'2026-06-03 19:20:14','2026-06-03 19:20:14'),(25,'张曼玉','2026000102',2,'13800000002','110101199001010012',1,'上海市',4,'2025-06-01',11,0,0,'2026-06-03 19:20:14','2026-06-03 19:20:14'),(26,'王祖贤','2026000103',2,'13800000003','110101199001010013',0,'香港',3,'2025-06-01',11,0,0,'2026-06-03 19:20:14','2026-06-03 19:20:14'),(27,'钟楚红','2026000104',2,'13800000004','110101199001010014',1,'香港',4,'2025-06-01',11,0,0,'2026-06-03 19:20:14','2026-06-03 19:20:14'),(28,'邱淑贞','2026000105',2,'13800000005','110101199001010015',1,'澳门',4,'2025-06-01',11,2,23,'2026-06-03 19:20:14','2026-06-13 19:28:57'),(29,'周润发','2026000106',1,'13800000006','110101199001010016',0,'广东省',3,'2024-06-01',11,1,5,'2026-06-03 19:20:14','2026-06-05 13:47:46'),(30,'刘德华','2026000107',1,'13800000007','110101199001010017',1,'广东省',4,'2024-06-01',11,0,0,'2026-06-03 19:20:14','2026-06-03 19:20:14'),(31,'郭富城','2026000201',1,'13900000001','110101199001010021',1,'深圳市',4,'2025-06-01',12,0,0,'2026-06-03 19:20:14','2026-06-03 19:20:14'),(32,'黎明','2026000202',1,'13900000002','110101199001010022',1,'深圳市',4,'2025-06-01',12,0,0,'2026-06-03 19:20:14','2026-06-03 19:20:14'),(33,'张学友','2026000203',1,'13900000003','110101199001010023',0,'广州市',5,'2023-06-01',12,0,0,'2026-06-03 19:20:14','2026-06-03 19:20:14'),(34,'梁朝伟','2026000204',1,'13900000004','110101199001010024',1,'广州市',4,'2025-06-01',12,0,0,'2026-06-03 19:20:14','2026-06-03 19:20:14'),(35,'苏格拉底','2026000901',1,'13700000001','110101198001010091',1,'希腊',6,'2022-06-01',13,0,0,'2026-06-03 19:20:14','2026-06-03 19:20:14'),(36,'柏拉图','2026000902',1,'13700000002','110101198001010092',1,'希腊',6,'2022-06-01',14,0,0,'2026-06-03 19:20:14','2026-06-03 19:20:14'),(37,'亚里士多德','2026000903',1,'13700000003','110101198001010093',1,'希腊',5,'2023-06-01',15,0,0,'2026-06-03 19:20:14','2026-06-03 19:20:14'),(38,'令狐冲','2026000301',1,'13500000001','110101199501010031',1,'华山',3,'2024-06-01',13,0,0,'2026-06-03 19:20:14','2026-06-03 19:20:14'),(39,'任盈盈','2026000302',2,'13500000002','110101199501010032',1,'黑木崖',4,'2025-06-01',14,0,0,'2026-06-03 19:20:14','2026-06-03 19:20:14'),(40,'岳灵珊','2026000303',2,'13500000003','110101199501010033',1,'华山',2,'2025-06-01',15,0,0,'2026-06-03 19:20:14','2026-06-03 19:20:14'),(41,'张九','2026010009',2,'15789562345','365621200610259846',1,'安徽工业大学',6,'2028-06-16',37,0,0,'2026-06-05 13:47:38','2026-06-05 13:47:38');
/*!40000 ALTER TABLE `student` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

