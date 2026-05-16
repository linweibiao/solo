-- MySQL dump 10.13  Distrib 5.7.44, for Linux (x86_64)
--
-- Host: localhost    Database: cl492347199
-- ------------------------------------------------------
-- Server version	5.7.44

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `cl492347199`
--

/*!40000 DROP DATABASE IF EXISTS `cl492347199`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `cl492347199` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `cl492347199`;

--
-- Table structure for table `chat`
--

DROP TABLE IF EXISTS `chat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chat` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `adminid` bigint(20) DEFAULT NULL COMMENT '管理员id',
  `ask` longtext COLLATE utf8mb4_unicode_ci COMMENT '提问内容',
  `reply` longtext COLLATE utf8mb4_unicode_ci COMMENT '回复内容',
  `isreply` int(11) DEFAULT NULL COMMENT '是否回复',
  `admin_table_name` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '管理表',
  `user_table_name` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户表',
  `is_read` int(11) DEFAULT '0' COMMENT '已读1/未读0',
  `user_name` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `user_image` longtext COLLATE utf8mb4_unicode_ci COMMENT '用户头像',
  `type` int(11) DEFAULT '1' COMMENT '内容(1:文本,2:图片,3:视频,4:文件,5:表情)',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='客服聊天';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chat`
--

LOCK TABLES `chat` WRITE;
/*!40000 ALTER TABLE `chat` DISABLE KEYS */;
INSERT INTO `chat` VALUES (1,'2026-04-29 07:40:22',1,'提问内容1','回复内容1',1,'管理表1','用户表1',1,'用户名1','file/chatUser_image1.jpg,file/chatUser_image2.jpg,file/chatUser_image3.jpg',1,1),(2,'2026-04-29 07:40:22',2,'提问内容2','回复内容2',2,'管理表2','用户表2',2,'用户名2','file/chatUser_image2.jpg,file/chatUser_image3.jpg,file/chatUser_image4.jpg',2,2),(3,'2026-04-29 07:40:22',3,'提问内容3','回复内容3',3,'管理表3','用户表3',3,'用户名3','file/chatUser_image3.jpg,file/chatUser_image4.jpg,file/chatUser_image5.jpg',3,3),(4,'2026-04-29 07:40:22',4,'提问内容4','回复内容4',4,'管理表4','用户表4',4,'用户名4','file/chatUser_image4.jpg,file/chatUser_image5.jpg,file/chatUser_image6.jpg',4,4),(5,'2026-04-29 07:40:22',5,'提问内容5','回复内容5',5,'管理表5','用户表5',5,'用户名5','file/chatUser_image5.jpg,file/chatUser_image6.jpg,file/chatUser_image7.jpg',5,5),(6,'2026-04-29 07:40:22',6,'提问内容6','回复内容6',6,'管理表6','用户表6',6,'用户名6','file/chatUser_image6.jpg,file/chatUser_image7.jpg,file/chatUser_image8.jpg',6,6),(7,'2026-04-29 07:40:22',7,'提问内容7','回复内容7',7,'管理表7','用户表7',7,'用户名7','file/chatUser_image7.jpg,file/chatUser_image8.jpg,file/chatUser_image9.jpg',7,7),(8,'2026-04-29 07:40:22',8,'提问内容8','回复内容8',8,'管理表8','用户表8',8,'用户名8','file/chatUser_image8.jpg,file/chatUser_image9.jpg,file/chatUser_image10.jpg',8,8),(9,'2026-04-29 07:40:22',9,'提问内容9','回复内容9',9,'管理表9','用户表9',9,'用户名9','file/chatUser_image9.jpg,file/chatUser_image10.jpg,file/chatUser_image11.jpg',9,9),(10,'2026-04-29 07:40:22',10,'提问内容10','回复内容10',10,'管理表10','用户表10',10,'用户名10','file/chatUser_image10.jpg,file/chatUser_image11.jpg,file/chatUser_image12.jpg',10,10);
/*!40000 ALTER TABLE `chat` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chathelper`
--

DROP TABLE IF EXISTS `chathelper`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chathelper` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `ask` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '提问内容',
  `reply` longtext COLLATE utf8mb4_unicode_ci COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='聊天助手';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chathelper`
--

LOCK TABLES `chathelper` WRITE;
/*!40000 ALTER TABLE `chathelper` DISABLE KEYS */;
INSERT INTO `chathelper` VALUES (1,'2026-04-29 07:40:22','提问内容1','回复内容1'),(2,'2026-04-29 07:40:22','提问内容2','回复内容2'),(3,'2026-04-29 07:40:22','提问内容3','回复内容3'),(4,'2026-04-29 07:40:22','提问内容4','回复内容4'),(5,'2026-04-29 07:40:22','提问内容5','回复内容5'),(6,'2026-04-29 07:40:22','提问内容6','回复内容6'),(7,'2026-04-29 07:40:22','提问内容7','回复内容7'),(8,'2026-04-29 07:40:22','提问内容8','回复内容8'),(9,'2026-04-29 07:40:22','提问内容9','回复内容9'),(10,'2026-04-29 07:40:22','提问内容10','回复内容10');
/*!40000 ALTER TABLE `chathelper` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称',
  `value` longtext COLLATE utf8mb4_unicode_ci COMMENT '值',
  `url` longtext COLLATE utf8mb4_unicode_ci COMMENT '链接',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='轮播图';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,'2026-04-29 07:40:22','swiper1','file/swiperPicture1.jpg',NULL),(2,'2026-04-29 07:40:22','swiper2','file/swiperPicture2.jpg',NULL),(3,'2026-04-29 07:40:22','swiper3','file/swiperPicture3.jpg',NULL),(13,'2026-04-29 07:40:22','qf','{\"appId\":\"117884844\", \"apiKey\":\"50N8GH58d5JjrhSwaVhtpFpw\",\"secretKey\":\"P99xHvudQo8o435m5uDOKnh1VIUlosLr\"}',NULL);
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `diaoliaofenlei`
--

DROP TABLE IF EXISTS `diaoliaofenlei`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `diaoliaofenlei` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `diaoliaofenlei` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '调料分类',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='调料分类';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `diaoliaofenlei`
--

LOCK TABLES `diaoliaofenlei` WRITE;
/*!40000 ALTER TABLE `diaoliaofenlei` DISABLE KEYS */;
INSERT INTO `diaoliaofenlei` VALUES (1,'2026-04-29 07:40:22','调味品'),(2,'2026-04-29 07:40:22','调味品'),(3,'2026-04-29 07:40:22','调味品'),(4,'2026-04-29 07:40:22','调味品'),(5,'2026-04-29 07:40:22','厨具'),(6,'2026-04-29 07:40:22','调味品'),(7,'2026-04-29 07:40:22','厨具'),(8,'2026-04-29 07:40:22','厨具'),(9,'2026-04-29 07:40:22','调味品'),(10,'2026-04-29 07:40:22','调味品');
/*!40000 ALTER TABLE `diaoliaofenlei` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jiatingdiaoliao`
--

DROP TABLE IF EXISTS `jiatingdiaoliao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jiatingdiaoliao` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `diaoliaomingcheng` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '调料名称',
  `diaoliaofenlei` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '调料分类',
  `pinpai` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '品牌',
  `guige` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '规格',
  `chandi` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '产地',
  `jieshao` longtext COLLATE utf8mb4_unicode_ci COMMENT '介绍',
  `fengmian` longtext COLLATE utf8mb4_unicode_ci COMMENT '封面',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='家庭调料';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jiatingdiaoliao`
--

LOCK TABLES `jiatingdiaoliao` WRITE;
/*!40000 ALTER TABLE `jiatingdiaoliao` DISABLE KEYS */;
INSERT INTO `jiatingdiaoliao` VALUES (1,'2026-04-29 07:40:22','番茄酱','调味品','亨氏','300g','上海','酸甜番茄酱拌面蘸食皆宜','file/jiatingdiaoliao_番茄酱1.jpg,file/jiatingdiaoliao_番茄酱2.jpg,file/jiatingdiaoliao_番茄酱3.jpg'),(2,'2026-04-29 07:40:22','陈皮','调味品','广陈皮','50g','广东','三年陈陈皮香味醇厚','file/jiatingdiaoliao_陈皮1.jpg,file/jiatingdiaoliao_陈皮2.jpg,file/jiatingdiaoliao_陈皮3.jpg'),(3,'2026-04-29 07:40:22','豆瓣酱','调味品','蜀香','500g','四川','传统发酵红油豆瓣酱咸香入味','file/jiatingdiaoliao_豆瓣酱1.jpg,file/jiatingdiaoliao_豆瓣酱2.jpg,file/jiatingdiaoliao_豆瓣酱3.jpg'),(4,'2026-04-29 07:40:22','香叶','调味品','味之源','50g','云南','香叶干燥完整香味浓郁','file/jiatingdiaoliao_香叶1.jpg,file/jiatingdiaoliao_香叶2.jpg,file/jiatingdiaoliao_香叶3.jpg'),(5,'2026-04-29 07:40:22','玻璃饭盒','厨具','乐扣乐扣','三件套','上海','密封玻璃饭盒可微波加热','file/jiatingdiaoliao_玻璃饭盒1.jpg,file/jiatingdiaoliao_玻璃饭盒2.jpg,file/jiatingdiaoliao_玻璃饭盒3.jpg'),(6,'2026-04-29 07:40:22','生抽','调味品','海天','500ml','广东','酿造生抽咸淡适中提鲜增味','file/jiatingdiaoliao_生抽1.jpg,file/jiatingdiaoliao_生抽2.jpg,file/jiatingdiaoliao_生抽3.jpg'),(7,'2026-04-29 07:40:22','不锈钢锅铲','厨具','苏泊尔','单个装','浙江','加厚不锈钢锅铲不易变形','file/jiatingdiaoliao_不锈钢锅铲1.jpg,file/jiatingdiaoliao_不锈钢锅铲2.jpg,file/jiatingdiaoliao_不锈钢锅铲3.jpg'),(8,'2026-04-29 07:40:22','定制餐具','厨具','雅厨坊','套装6件','广东','家用陶瓷餐具套装耐高温易清洗','file/jiatingdiaoliao_定制餐具1.jpg,file/jiatingdiaoliao_定制餐具2.jpg,file/jiatingdiaoliao_定制餐具3.jpg'),(9,'2026-04-29 07:40:22','黄豆酱','调味品','欣和','800g','山东','原味黄豆酱拌饭炒菜均可','file/jiatingdiaoliao_黄豆酱1.jpg,file/jiatingdiaoliao_黄豆酱2.jpg,file/jiatingdiaoliao_黄豆酱3.jpg'),(10,'2026-04-29 07:40:22','八角','调味品','味香居','100g','广西','无硫熏八角香气浓郁','file/jiatingdiaoliao_八角1.jpg,file/jiatingdiaoliao_八角2.jpg,file/jiatingdiaoliao_八角3.jpg');
/*!40000 ALTER TABLE `jiatingdiaoliao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu`
--

DROP TABLE IF EXISTS `menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `menu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `menujson` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '菜单',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='菜单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu`
--

LOCK TABLES `menu` WRITE;
/*!40000 ALTER TABLE `menu` DISABLE KEYS */;
INSERT INTO `menu` VALUES (1,'2026-04-29 07:40:22','[{\"backMenu\":[{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-link\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"popupRemind\",\"menu\":\"弹窗提醒\",\"menuJump\":\"列表\",\"tableName\":\"popup_remind\"}],\"fontClass\":\"icon-common10\",\"menu\":\"弹窗提醒管理\",\"unicode\":\"&#xedd1;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-rank\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"storeup\",\"menu\":\"我的收藏\",\"menuJump\":\"1\",\"tableName\":\"storeup\"}],\"fontClass\":\"icon-common10\",\"menu\":\"我的收藏管理\",\"unicode\":\"&#xedd1;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-news\",\"buttons\":[\"查看\"],\"classname\":\"jiatingdiaoliao\",\"menu\":\"家庭调料\",\"menuJump\":\"列表\",\"tableName\":\"jiatingdiaoliao\"}],\"menu\":\"家庭调料管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-addressbook\",\"buttons\":[\"查看\"],\"classname\":\"shicaixinxi\",\"menu\":\"食材信息\",\"menuJump\":\"列表\",\"tableName\":\"shicaixinxi\"}],\"menu\":\"食材信息管理\"}],\"hasBackLogin\":\"否\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"是\",\"hasFrontRegister\":\"是\",\"pathName\":\"yonghu\",\"roleName\":\"用户\",\"tableName\":\"yonghu\"},{\"backMenu\":[{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-time\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"shicaileibie\",\"menu\":\"食材类别\",\"menuJump\":\"列表\",\"tableName\":\"shicaileibie\"}],\"fontClass\":\"icon-common33\",\"menu\":\"食材类别管理\",\"unicode\":\"&#xee6a;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-qrcode\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"jiatingdiaoliao\",\"menu\":\"家庭调料\",\"menuJump\":\"列表\",\"tableName\":\"jiatingdiaoliao\"}],\"fontClass\":\"icon-common45\",\"menu\":\"家庭调料管理\",\"unicode\":\"&#xef3b;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-link\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"popupRemind\",\"menu\":\"弹窗提醒\",\"menuJump\":\"列表\",\"tableName\":\"popup_remind\"}],\"fontClass\":\"icon-common10\",\"menu\":\"弹窗提醒管理\",\"unicode\":\"&#xedd1;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-send\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"chathelper\",\"menu\":\"聊天助手\",\"menuJump\":\"列表\",\"tableName\":\"chathelper\"}],\"fontClass\":\"icon-common14\",\"menu\":\"聊天助手管理\",\"unicode\":\"&#xedfb;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"美食统计\",\"首页总数\",\"首页统计\"],\"appFrontIcon\":\"cuIcon-time\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"美食统计\",\"首页总数\",\"首页统计\"],\"classname\":\"shicaixinxi\",\"menu\":\"食材信息\",\"menuJump\":\"列表\",\"tableName\":\"shicaixinxi\"}],\"fontClass\":\"icon-common47\",\"menu\":\"食材信息管理\",\"unicode\":\"&#xef63;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-medal\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"yonghu\",\"menu\":\"用户\",\"menuJump\":\"列表\",\"tableName\":\"yonghu\"}],\"fontClass\":\"icon-user3\",\"menu\":\"用户管理\",\"unicode\":\"&#xef99;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-shop\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"diaoliaofenlei\",\"menu\":\"调料分类\",\"menuJump\":\"列表\",\"tableName\":\"diaoliaofenlei\"}],\"fontClass\":\"icon-common35\",\"menu\":\"调料分类管理\",\"unicode\":\"&#xee8c;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-similar\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"chat\",\"menu\":\"客服聊天\",\"menuJump\":\"列表\",\"tableName\":\"chat\"}],\"fontClass\":\"icon-common14\",\"menu\":\"客服聊天管理\",\"unicode\":\"&#xedfb;\"},{\"child\":[{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-link\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"config\",\"menu\":\"轮播图\",\"menuJump\":\"列表\",\"tableName\":\"config\"},{\"allButtons\":[\"菜单管理\"],\"appFrontIcon\":\"cuIcon-brand\",\"buttons\":[\"菜单管理\"],\"classname\":\"menu\",\"menu\":\"菜单\",\"menuJump\":\"列表\",\"tableName\":\"menu\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-flashlightopen\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"users\",\"menu\":\"管理员\",\"menuJump\":\"列表\",\"tableName\":\"users\"},{\"allButtons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"appFrontIcon\":\"cuIcon-rank\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"classname\":\"syslog\",\"menu\":\"操作日志\",\"menuJump\":\"列表\",\"tableName\":\"syslog\"}],\"fontClass\":\"icon-common22\",\"menu\":\"系统功能管理\",\"unicode\":\"&#xee04;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-news\",\"buttons\":[\"查看\"],\"classname\":\"jiatingdiaoliao\",\"menu\":\"家庭调料\",\"menuJump\":\"列表\",\"tableName\":\"jiatingdiaoliao\"}],\"menu\":\"家庭调料管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-addressbook\",\"buttons\":[\"查看\"],\"classname\":\"shicaixinxi\",\"menu\":\"食材信息\",\"menuJump\":\"列表\",\"tableName\":\"shicaixinxi\"}],\"menu\":\"食材信息管理\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"pathName\":\"users\",\"roleName\":\"管理员\",\"tableName\":\"users\"}]');
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `popup_remind`
--

DROP TABLE IF EXISTS `popup_remind`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `popup_remind` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '发布人用户ID',
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '标题',
  `type` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '私人' COMMENT '类型',
  `brief` longtext COLLATE utf8mb4_unicode_ci COMMENT '简介',
  `content` longtext COLLATE utf8mb4_unicode_ci COMMENT '内容',
  `remind_time` datetime DEFAULT NULL COMMENT '提醒时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='弹窗提醒';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `popup_remind`
--

LOCK TABLES `popup_remind` WRITE;
/*!40000 ALTER TABLE `popup_remind` DISABLE KEYS */;
INSERT INTO `popup_remind` VALUES (1,'2026-04-29 07:41:44',60,'11','私人','11','<p>11</p>','2026-04-29 15:42:00');
/*!40000 ALTER TABLE `popup_remind` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shicaileibie`
--

DROP TABLE IF EXISTS `shicaileibie`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `shicaileibie` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shicaileibie` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '食材类别',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='食材类别';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shicaileibie`
--

LOCK TABLES `shicaileibie` WRITE;
/*!40000 ALTER TABLE `shicaileibie` DISABLE KEYS */;
INSERT INTO `shicaileibie` VALUES (1,'2026-04-29 07:40:22','水产'),(2,'2026-04-29 07:40:22','菌菇'),(3,'2026-04-29 07:40:22','菌菇'),(4,'2026-04-29 07:40:22','蔬菜'),(5,'2026-04-29 07:40:22','肉类'),(6,'2026-04-29 07:40:22','蔬菜'),(7,'2026-04-29 07:40:22','水产'),(8,'2026-04-29 07:40:22','菌菇'),(9,'2026-04-29 07:40:22','水产'),(10,'2026-04-29 07:40:22','菌菇');
/*!40000 ALTER TABLE `shicaileibie` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shicaixinxi`
--

DROP TABLE IF EXISTS `shicaixinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `shicaixinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shicaimingcheng` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '食材名称',
  `shicaileibie` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '食材类别',
  `chandi` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '产地',
  `guige` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '规格',
  `danjia` double DEFAULT NULL COMMENT '单价',
  `baozhiqi` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '保质期',
  `guoqiriqi` date DEFAULT NULL COMMENT '过期日期',
  `chucunfangshi` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '储存方式',
  `shicaijianshao` longtext COLLATE utf8mb4_unicode_ci COMMENT '食材简绍',
  `fengmian` longtext COLLATE utf8mb4_unicode_ci COMMENT '封面',
  `storeup_number` int(11) DEFAULT '0' COMMENT '收藏数',
  `clicktime` datetime DEFAULT NULL COMMENT '最近点击时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='食材信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shicaixinxi`
--

LOCK TABLES `shicaixinxi` WRITE;
/*!40000 ALTER TABLE `shicaixinxi` DISABLE KEYS */;
INSERT INTO `shicaixinxi` VALUES (1,'2026-04-29 07:40:22','小龙虾','水产','湖北','500g/份',38,'1','2026-04-29','冷藏','肉质Q弹辣味十足适合麻辣十三香蒜蓉','file/shicaixinxi_小龙虾1.jpg,file/shicaixinxi_小龙虾2.jpg,file/shicaixinxi_小龙虾3.jpg',1,'2026-04-29 15:40:22'),(2,'2026-04-29 07:40:22','金针菇','菌菇','河北','200g/份',6.8,'5','2026-04-29','冷藏','菌盖小巧菌柄细长口感脆嫩适合涮煮凉拌','file/shicaixinxi_金针菇1.jpg,file/shicaixinxi_金针菇2.jpg,file/shicaixinxi_金针菇3.jpg',2,'2026-04-29 15:40:22'),(3,'2026-04-29 07:40:22','蟹味菇','菌菇','江苏','150g/份',5.5,'4','2026-04-29','冷藏','口感脆嫩带有蟹味适合涮锅炒菜做汤','file/shicaixinxi_蟹味菇1.jpg,file/shicaixinxi_蟹味菇2.jpg,file/shicaixinxi_蟹味菇3.jpg',3,'2026-04-29 15:40:22'),(4,'2026-04-29 07:40:22','西兰花','蔬菜','云南','400g/份',8.5,'5','2026-04-29','冷藏','口感脆嫩富含膳食纤维适合清炒蒜蓉凉拌','file/shicaixinxi_西兰花1.jpg,file/shicaixinxi_西兰花2.jpg,file/shicaixinxi_西兰花3.jpg',4,'2026-04-29 15:40:22'),(5,'2026-04-29 07:40:22','五花肉','肉类','湖南','500g/份',28,'10','2026-04-29','冷藏','肥瘦相间层次分明适合红烧扣肉炒菜','file/shicaixinxi_五花肉1.jpg,file/shicaixinxi_五花肉2.jpg,file/shicaixinxi_五花肉3.jpg',5,'2026-04-29 15:40:22'),(6,'2026-04-29 07:40:22','洋葱','蔬菜','江苏徐州','500g/份',3.8,'45','2026-04-29','常温通风','口感辛辣富含前列腺素A适合炒菜凉拌烧烤','file/shicaixinxi_洋葱1.jpg,file/shicaixinxi_洋葱2.jpg,file/shicaixinxi_洋葱3.jpg',6,'2026-04-29 15:40:22'),(7,'2026-04-29 07:40:22','黄花鱼','水产','浙江宁波','400g/份',52,'3','2026-04-29','冷藏','肉质鲜嫩味道鲜美适合清蒸香煎炖汤','file/shicaixinxi_黄花鱼1.jpg,file/shicaixinxi_黄花鱼2.jpg,file/shicaixinxi_黄花鱼3.jpg',7,'2026-04-29 15:40:22'),(8,'2026-04-29 07:40:22','杏鲍菇','菌菇','福建','300g/份',9.8,'8','2026-04-29','冷藏','肉质肥厚口感脆嫩似鲍鱼适合切片炒炖凉拌','file/shicaixinxi_杏鲍菇1.jpg,file/shicaixinxi_杏鲍菇2.jpg,file/shicaixinxi_杏鲍菇3.jpg',8,'2026-04-29 15:40:22'),(9,'2026-04-29 07:40:22','带鱼','水产','渤海湾','500g/份',28.5,'180','2026-04-29','冷冻','肉质鲜嫩味道香浓适合香煎红烧糖醋','file/shicaixinxi_带鱼1.jpg,file/shicaixinxi_带鱼2.jpg,file/shicaixinxi_带鱼3.jpg',9,'2026-04-29 15:40:22'),(10,'2026-04-29 07:40:22','竹荪','菌菇','贵州','50g/份',35,'180','2026-04-29','常温密封','口感脆嫩营养丰富适合煲汤涮煮','file/shicaixinxi_竹荪1.jpg,file/shicaixinxi_竹荪2.jpg,file/shicaixinxi_竹荪3.jpg',10,'2026-04-29 15:40:22');
/*!40000 ALTER TABLE `shicaixinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `storeup`
--

DROP TABLE IF EXISTS `storeup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `storeup` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) DEFAULT NULL COMMENT 'refid',
  `tablename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '表名',
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称',
  `picture` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `type` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '1' COMMENT '类型(1:收藏,21:赞,22:踩,31:竞拍参与,41:关注)',
  `inteltype` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '推荐类型',
  `remark` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='我的收藏';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `storeup`
--

LOCK TABLES `storeup` WRITE;
/*!40000 ALTER TABLE `storeup` DISABLE KEYS */;
INSERT INTO `storeup` VALUES (1,'2026-04-29 07:42:06',1,'popupremind','11','','61',NULL,NULL,60);
/*!40000 ALTER TABLE `storeup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `syslog`
--

DROP TABLE IF EXISTS `syslog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `syslog` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `operation` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户操作',
  `method` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '请求方法',
  `params` longtext COLLATE utf8mb4_unicode_ci COMMENT '请求参数',
  `time` bigint(20) DEFAULT NULL COMMENT '请求时长(毫秒)',
  `ip` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'ip地址',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='操作日志';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `syslog`
--

LOCK TABLES `syslog` WRITE;
/*!40000 ALTER TABLE `syslog` DISABLE KEYS */;
/*!40000 ALTER TABLE `syslog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `password` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `role` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '管理员' COMMENT '角色',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='管理员';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'2026-04-29 07:40:22','admin','admin','管理员');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yonghu`
--

DROP TABLE IF EXISTS `yonghu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yonghu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yonghuzhanghao` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户账号',
  `mima` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `yonghuxingming` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户姓名',
  `touxiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `xingbie` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '性别',
  `lianxifangshi` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '联系方式',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yonghuzhanghao` (`yonghuzhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yonghu`
--

LOCK TABLES `yonghu` WRITE;
/*!40000 ALTER TABLE `yonghu` DISABLE KEYS */;
INSERT INTO `yonghu` VALUES (51,'2026-04-29 07:40:22','251','123456','高思涵','file/yonghu_高思涵1.jpg,file/yonghu_高思涵2.jpg,file/yonghu_高思涵3.jpg','女','13512345678'),(52,'2026-04-29 07:40:22','250','123456','马子轩','file/yonghu_马子轩1.jpg,file/yonghu_马子轩2.jpg,file/yonghu_马子轩3.jpg','男','13955667788'),(53,'2026-04-29 07:40:22','249','123456','何雨欣','file/yonghu_何雨欣1.jpg,file/yonghu_何雨欣2.jpg,file/yonghu_何雨欣3.jpg','女','13822334455'),(54,'2026-04-29 07:40:22','248','123456','林泽阳','file/yonghu_林泽阳1.jpg,file/yonghu_林泽阳2.jpg,file/yonghu_林泽阳3.jpg','男','13966778899'),(55,'2026-04-29 07:40:22','238','123456','郑舒然','file/yonghu_郑舒然1.jpg,file/yonghu_郑舒然2.jpg,file/yonghu_郑舒然3.jpg','女','15855667788'),(56,'2026-04-29 07:40:22','244','123456','蒋欣怡','file/yonghu_蒋欣怡1.jpg,file/yonghu_蒋欣怡2.jpg,file/yonghu_蒋欣怡3.jpg','女','13755667788'),(57,'2026-04-29 07:40:22','236','123456','周婉清','file/yonghu_周婉清1.jpg,file/yonghu_周婉清2.jpg,file/yonghu_周婉清3.jpg','女','13422334455'),(58,'2026-04-29 07:40:22','246','123456','韩雨桐','file/yonghu_韩雨桐1.jpg,file/yonghu_韩雨桐2.jpg,file/yonghu_韩雨桐3.jpg','女','13722334455'),(59,'2026-04-29 07:40:22','240','123456','冯语涵','file/yonghu_冯语涵1.jpg,file/yonghu_冯语涵2.jpg,file/yonghu_冯语涵3.jpg','女','15622334455'),(60,'2026-04-29 07:40:22','241','123456','陈思远','file/yonghu_陈思远1.jpg,file/yonghu_陈思远2.jpg,file/yonghu_陈思远3.jpg','男','13812345678');
/*!40000 ALTER TABLE `yonghu` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-29 16:27:28
