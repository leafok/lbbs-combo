-- MySQL dump 10.13  Distrib 8.4.7, for Linux (x86_64)
--
-- Host: 192.168.2.14    Database: lbbs
-- ------------------------------------------------------
-- Server version	8.4.7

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
-- Table structure for table `admin_config`
--

DROP TABLE IF EXISTS `admin_config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin_config` (
  `AID` smallint NOT NULL AUTO_INCREMENT,
  `UID` mediumint NOT NULL DEFAULT '0',
  `begin_dt` datetime DEFAULT NULL,
  `end_dt` datetime DEFAULT NULL,
  `enable` tinyint unsigned NOT NULL DEFAULT '1',
  `major` tinyint unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`AID`),
  KEY `UID` (`UID`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin_config`
--

LOCK TABLES `admin_config` WRITE;
/*!40000 ALTER TABLE `admin_config` DISABLE KEYS */;
INSERT INTO `admin_config` VALUES (1,1,'2026-01-01 00:00:00','2036-01-01 00:00:00',1,1);
/*!40000 ALTER TABLE `admin_config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `article_favorite`
--

DROP TABLE IF EXISTS `article_favorite`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `article_favorite` (
  `UID` mediumint NOT NULL,
  `AID` int NOT NULL,
  PRIMARY KEY (`UID`,`AID`),
  KEY `AID` (`AID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `article_favorite`
--

LOCK TABLES `article_favorite` WRITE;
/*!40000 ALTER TABLE `article_favorite` DISABLE KEYS */;
/*!40000 ALTER TABLE `article_favorite` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ban_user_list`
--

DROP TABLE IF EXISTS `ban_user_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ban_user_list` (
  `BID` smallint NOT NULL AUTO_INCREMENT,
  `SID` smallint NOT NULL DEFAULT '0',
  `UID` mediumint NOT NULL DEFAULT '0',
  `day` smallint NOT NULL DEFAULT '0',
  `ban_UID` mediumint NOT NULL DEFAULT '0',
  `ban_dt` datetime DEFAULT NULL,
  `ban_ip` varchar(20) DEFAULT NULL,
  `unban_UID` mediumint NOT NULL DEFAULT '0',
  `unban_dt` datetime DEFAULT NULL,
  `unban_ip` varchar(20) DEFAULT NULL,
  `enable` tinyint unsigned NOT NULL DEFAULT '1',
  `reason` mediumtext,
  PRIMARY KEY (`BID`),
  KEY `ban_UID` (`ban_UID`),
  KEY `SID` (`SID`),
  KEY `day` (`day`),
  KEY `UID` (`UID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ban_user_list`
--

LOCK TABLES `ban_user_list` WRITE;
/*!40000 ALTER TABLE `ban_user_list` DISABLE KEYS */;
/*!40000 ALTER TABLE `ban_user_list` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bbs`
--

DROP TABLE IF EXISTS `bbs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bbs` (
  `AID` int NOT NULL AUTO_INCREMENT,
  `SID` smallint NOT NULL DEFAULT '0',
  `TID` mediumint NOT NULL DEFAULT '0',
  `UID` mediumint NOT NULL DEFAULT '0',
  `username` varchar(20) DEFAULT NULL,
  `nickname` varchar(20) DEFAULT NULL,
  `title` varchar(80) DEFAULT NULL,
  `CID` mediumint NOT NULL DEFAULT '0',
  `sub_dt` datetime DEFAULT NULL,
  `sub_ip` varchar(20) DEFAULT NULL,
  `reply_note` tinyint unsigned NOT NULL DEFAULT '0',
  `visible` tinyint unsigned NOT NULL DEFAULT '1',
  `view_count` smallint NOT NULL DEFAULT '0',
  `exp` mediumint NOT NULL DEFAULT '0',
  `last_reply_dt` datetime DEFAULT NULL,
  `last_reply_UID` mediumint NOT NULL DEFAULT '0',
  `last_reply_username` varchar(20) DEFAULT NULL,
  `last_reply_nickname` varchar(20) DEFAULT NULL,
  `transship` tinyint unsigned NOT NULL DEFAULT '0',
  `lock` tinyint unsigned NOT NULL DEFAULT '0',
  `reply_count` smallint NOT NULL DEFAULT '0',
  `icon` smallint DEFAULT NULL,
  `length` mediumint NOT NULL DEFAULT '0',
  `excerption` tinyint unsigned NOT NULL DEFAULT '0',
  `ontop` tinyint unsigned NOT NULL DEFAULT '0',
  `static` tinyint unsigned NOT NULL DEFAULT '0',
  `gen_ex` tinyint unsigned NOT NULL DEFAULT '0',
  `m_del` tinyint unsigned NOT NULL DEFAULT '0',
  `old_SID` smallint NOT NULL DEFAULT '0',
  `attachment_count` smallint NOT NULL DEFAULT '0',
  PRIMARY KEY (`AID`),
  UNIQUE KEY `CID` (`CID`),
  KEY `UID` (`UID`),
  KEY `sub_dt` (`sub_dt`),
  KEY `bbs_list` (`SID`, `TID`, `ontop` DESC, `sub_dt` DESC),
  KEY `bbs_recent` (`SID`, `sub_dt`),
  KEY `bbs_mixed` (`SID`, `ontop` DESC, `sub_dt` DESC),
  KEY `bbs_cover` (`SID`, `TID`, `visible`, `title`),
  KEY `TID` (`TID`),
  KEY `last_reply_UID` (`last_reply_UID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bbs`
--

LOCK TABLES `bbs` WRITE;
/*!40000 ALTER TABLE `bbs` DISABLE KEYS */;
/*!40000 ALTER TABLE `bbs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bbs_article_op`
--

DROP TABLE IF EXISTS `bbs_article_op`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bbs_article_op` (
  `MID` int NOT NULL AUTO_INCREMENT,
  `AID` int NOT NULL DEFAULT '0',
  `UID` mediumint NOT NULL DEFAULT '0',
  `type` char(1) NOT NULL DEFAULT '',
  `op_dt` datetime DEFAULT NULL,
  `op_ip` varchar(20) DEFAULT NULL,
  `complete` tinyint unsigned NOT NULL DEFAULT '1',
  PRIMARY KEY (`MID`),
  KEY `AID` (`AID`),
  KEY `UID` (`UID`),
  KEY `type` (`type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bbs_article_op`
--

LOCK TABLES `bbs_article_op` WRITE;
/*!40000 ALTER TABLE `bbs_article_op` DISABLE KEYS */;
/*!40000 ALTER TABLE `bbs_article_op` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bbs_content`
--

DROP TABLE IF EXISTS `bbs_content`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bbs_content` (
  `CID` int NOT NULL AUTO_INCREMENT,
  `AID` int NOT NULL DEFAULT '0',
  `content` longtext,
  PRIMARY KEY (`CID`),
  KEY `AID` (`AID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bbs_content`
--

LOCK TABLES `bbs_content` WRITE;
/*!40000 ALTER TABLE `bbs_content` DISABLE KEYS */;
/*!40000 ALTER TABLE `bbs_content` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bbs_msg`
--

DROP TABLE IF EXISTS `bbs_msg`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bbs_msg` (
  `MID` int NOT NULL AUTO_INCREMENT,
  `type` enum('private','reply','sysop','mention','like') NOT NULL,
  `fromUID` mediumint NOT NULL DEFAULT '0',
  `toUID` mediumint NOT NULL DEFAULT '0',
  `subject` varchar(80) NOT NULL,
  `content` longtext,
  `send_dt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `send_ip` varchar(20) NOT NULL DEFAULT '',
  `new` tinyint unsigned NOT NULL DEFAULT '1',
  `deleted` tinyint unsigned NOT NULL DEFAULT '0',
  `s_deleted` tinyint unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`MID`),
  KEY `fromUID` (`fromUID`),
  KEY `toUID` (`toUID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bbs_msg`
--

LOCK TABLES `bbs_msg` WRITE;
/*!40000 ALTER TABLE `bbs_msg` DISABLE KEYS */;
/*!40000 ALTER TABLE `bbs_msg` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `email`
--

DROP TABLE IF EXISTS `email`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `email` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `fromemail` varchar(30) DEFAULT NULL,
  `fromname` varchar(30) DEFAULT NULL,
  `toemail` varchar(30) DEFAULT NULL,
  `toname` varchar(30) DEFAULT NULL,
  `subject` varchar(80) DEFAULT NULL,
  `body` longtext,
  `set_dt` datetime DEFAULT NULL,
  `send_dt` datetime DEFAULT NULL,
  `complete` tinyint unsigned NOT NULL DEFAULT '0',
  `error` tinyint unsigned NOT NULL DEFAULT '0',
  `error_msg` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `complete` (`complete`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email`
--

LOCK TABLES `email` WRITE;
/*!40000 ALTER TABLE `email` DISABLE KEYS */;
/*!40000 ALTER TABLE `email` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ex_dir`
--

DROP TABLE IF EXISTS `ex_dir`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ex_dir` (
  `FID` mediumint NOT NULL AUTO_INCREMENT,
  `dir` varchar(255) CHARACTER SET utf8mb4 DEFAULT NULL,
  `name` varchar(50) CHARACTER SET utf8mb4 DEFAULT NULL,
  `SID` smallint NOT NULL DEFAULT '0',
  `enable` tinyint unsigned NOT NULL DEFAULT '0',
  `dt` datetime DEFAULT NULL,
  PRIMARY KEY (`FID`),
  KEY `SID` (`SID`),
  KEY `dir` (`dir`(50))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ex_dir`
--

LOCK TABLES `ex_dir` WRITE;
/*!40000 ALTER TABLE `ex_dir` DISABLE KEYS */;
/*!40000 ALTER TABLE `ex_dir` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ex_file`
--

DROP TABLE IF EXISTS `ex_file`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ex_file` (
  `AID` int NOT NULL DEFAULT '0',
  `FID` smallint NOT NULL DEFAULT '0',
  PRIMARY KEY (`AID`),
  KEY `FID` (`FID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ex_file`
--

LOCK TABLES `ex_file` WRITE;
/*!40000 ALTER TABLE `ex_file` DISABLE KEYS */;
/*!40000 ALTER TABLE `ex_file` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `friend_list`
--

DROP TABLE IF EXISTS `friend_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `friend_list` (
  `ID` mediumint NOT NULL AUTO_INCREMENT,
  `UID` mediumint NOT NULL DEFAULT '0',
  `fUID` mediumint NOT NULL DEFAULT '0',
  PRIMARY KEY (`ID`),
  KEY `fUID` (`fUID`),
  KEY `UID` (`UID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `friend_list`
--

LOCK TABLES `friend_list` WRITE;
/*!40000 ALTER TABLE `friend_list` DISABLE KEYS */;
/*!40000 ALTER TABLE `friend_list` ENABLE KEYS */;
UNLOCK TABLES;

--
-- NNTP bridge (innbbsd >= 2.0.0). The four tables are optional at runtime:
-- bbsd.conf.default keeps news_server empty and innd_port 0, so the bridge stays
-- disabled until it is configured. DDL follows leafok_bbs TODO/sql/2026-12-13_innd_tables.sql.
--

--
-- Table structure for table `innd_access`
--

DROP TABLE IF EXISTS `innd_access`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `innd_access` (
  `ID` smallint unsigned NOT NULL AUTO_INCREMENT,
  `ip` varchar(45) NOT NULL DEFAULT '' COMMENT 'IPv4/IPv6 精确匹配',
  `server` varchar(50) NOT NULL DEFAULT '' COMMENT '该对端所属上游名',
  `port` smallint unsigned NOT NULL DEFAULT '0' COMMENT '出站连接端口，0 用 news_port',
  `use_post` tinyint unsigned NOT NULL DEFAULT '0' COMMENT '作为出站目标时用 POST',
  `use_ihave` tinyint unsigned NOT NULL DEFAULT '0' COMMENT '作为出站目标时用 IHAVE',
  `control` tinyint unsigned NOT NULL DEFAULT '0',
  `ihave` tinyint unsigned NOT NULL DEFAULT '0',
  `enable` tinyint unsigned NOT NULL DEFAULT '1',
  `comment` varchar(120) NOT NULL DEFAULT '',
  PRIMARY KEY (`ID`),
  KEY `ip` (`ip`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `innd_access`
--

LOCK TABLES `innd_access` WRITE;
/*!40000 ALTER TABLE `innd_access` DISABLE KEYS */;
-- The demo peer is the `inn2` service, pinned to 172.30.100.3 on the `news-net`
-- network in docker-compose.yml. This one row serves both directions:
-- inbound  - innbbsd_passive.c matches the connecting source address against `ip`
--            exactly ("WHERE ip = ? AND enable = 1"), and `ihave` = 1 is what lets
--            that peer stream CHECK/IHAVE/TAKETHIS into innd_port (7777 by default).
-- outbound - `ip` is the connect target, and innbbsd resolves it with inet_pton
--            (AF_INET) only, so a container name would never work here. Hence the
--            static address. `port` 0 falls back to news_port, whose default is 119.
-- `use_ihave` = 1 with `use_post` = 0 keeps the transfer on IHAVE: the send path
-- prefers IHAVE whenever both flags are set, and pull_groups skips peers without
-- use_post, so no MODE READER session is opened at all.
-- `control` stays 0: no query reads innd_access.control, inbound `Control: cancel`
-- is handled from the article header regardless of this column.
INSERT INTO `innd_access` (`ID`,`ip`,`server`,`port`,`use_post`,`use_ihave`,`control`,`ihave`,`enable`,`comment`) VALUES (1,'172.30.100.3','inn2',0,0,1,0,1,1,'INN 2 demo peer, IHAVE in both directions');
/*!40000 ALTER TABLE `innd_access` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `innd_conf`
--

DROP TABLE IF EXISTS `innd_conf`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `innd_conf` (
  `ID` int unsigned NOT NULL AUTO_INCREMENT,
  `newsgroup` varchar(255) NOT NULL DEFAULT '',
  `server` varchar(50) NOT NULL DEFAULT '' COMMENT '上游名，与 innd_access.server 对应',
  `SID` smallint NOT NULL DEFAULT '0',
  `in` tinyint unsigned NOT NULL DEFAULT '0' COMMENT '1=接受入站',
  `out` tinyint unsigned NOT NULL DEFAULT '0' COMMENT '1=允许出站',
  `passive_mode` tinyint unsigned NOT NULL DEFAULT '1' COMMENT '1=只由 7777 被动喂，0=主动 GROUP/HEAD/BODY 拉',
  `cancel` tinyint unsigned NOT NULL DEFAULT '0' COMMENT '1=接受 Control: cancel',
  `last_in_art_id` int unsigned NOT NULL DEFAULT '0',
  `last_in_msg_id` varchar(255) NOT NULL DEFAULT '',
  `last_in_dt` datetime DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `newsgroup` (`newsgroup`),
  KEY `server` (`server`),
  KEY `server_newsgroup` (`server`,`newsgroup`),
  KEY `SID` (`SID`),
  KEY `in` (`in`),
  KEY `out` (`out`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `innd_conf`
--

LOCK TABLES `innd_conf` WRITE;
/*!40000 ALTER TABLE `innd_conf` DISABLE KEYS */;
-- Maps the Test section (SID 2, sname `Test`) onto the `inn2` peer, in both
-- directions, over the group name both sides use:
-- outbound - the send path looks the peer up with "SELECT server FROM innd_conf
--            WHERE SID = ? AND `out` = 1", so `server` has to equal the
--            innd_access.server string above.
-- inbound  - a streamed article is routed by "`in` = 1 AND server = <peer name> AND
--            newsgroup IN (<Newsgroups>)", so inn2 must feed exactly this group.
-- `passive_mode` = 1 means the bridge never runs an active GROUP/HEAD/BODY pull for
-- the group; every article arrives on the innd_port stream instead. `cancel` = 0
-- drops the cancel-only sweep for it as well (innd_conf is what preflight requires
-- at least one row of, see innbbsd_main.c).
INSERT INTO `innd_conf` (`ID`,`newsgroup`,`server`,`SID`,`in`,`out`,`passive_mode`,`cancel`) VALUES (1,'cn.bbs.test','inn2',2,1,1,1,0);
/*!40000 ALTER TABLE `innd_conf` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `innd_log`
--

DROP TABLE IF EXISTS `innd_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `innd_log` (
  `ID` int unsigned NOT NULL AUTO_INCREMENT,
  `msg_id` varchar(255) NOT NULL DEFAULT '',
  `SID` smallint NOT NULL DEFAULT '0',
  `server` varchar(50) NOT NULL DEFAULT '' COMMENT '入站来源 / 出站目标上游',
  `AID` int NOT NULL DEFAULT '0',
  `dir` enum('I','O') NOT NULL DEFAULT 'I',
  `code` smallint NOT NULL DEFAULT '0' COMMENT '0=待发/未确认，240=成功，其余为远端返回码',
  `attempts` tinyint unsigned NOT NULL DEFAULT '0',
  `dt` datetime DEFAULT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `server_msg` (`server`,`msg_id`),
  KEY `dir_code` (`dir`,`code`),
  KEY `SID` (`SID`),
  KEY `AID` (`AID`),
  KEY `dt` (`dt`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `innd_state`
--

DROP TABLE IF EXISTS `innd_state`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `innd_state` (
  `ID` tinyint unsigned NOT NULL DEFAULT '1',
  `last_op_mid` int unsigned NOT NULL DEFAULT '0',
  `last_run_dt` datetime DEFAULT NULL,
  `last_error` varchar(120) NOT NULL DEFAULT '',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `innd_state`
--

LOCK TABLES `innd_state` WRITE;
/*!40000 ALTER TABLE `innd_state` DISABLE KEYS */;
INSERT INTO `innd_state` (`ID`, `last_op_mid`) VALUES (1,0);
/*!40000 ALTER TABLE `innd_state` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `section_class`
--

DROP TABLE IF EXISTS `section_class`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `section_class` (
  `CID` smallint NOT NULL AUTO_INCREMENT,
  `cname` varchar(20) DEFAULT NULL,
  `title` varchar(20) DEFAULT NULL,
  `enable` tinyint unsigned NOT NULL DEFAULT '1',
  `sort_order` smallint NOT NULL DEFAULT '10',
  PRIMARY KEY (`CID`),
  KEY `sort_order` (`sort_order`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `section_class`
--

LOCK TABLES `section_class` WRITE;
/*!40000 ALTER TABLE `section_class` DISABLE KEYS */;
INSERT INTO `section_class` VALUES (1,'SYS','系统管理',1,10);
/*!40000 ALTER TABLE `section_class` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `section_config`
--

DROP TABLE IF EXISTS `section_config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `section_config` (
  `SID` smallint NOT NULL AUTO_INCREMENT,
  `sname` varchar(20) DEFAULT NULL,
  `CID` smallint NOT NULL DEFAULT '0',
  `title` varchar(20) DEFAULT NULL,
  `comment` varchar(255) DEFAULT NULL,
  `topic_retention` smallint NOT NULL DEFAULT '0',
  `announcement` longtext,
  `enable` tinyint unsigned NOT NULL DEFAULT '1',
  `exp_get` tinyint unsigned NOT NULL DEFAULT '0',
  `recommend` tinyint unsigned NOT NULL DEFAULT '0',
  `set_UID` mediumint DEFAULT '0',
  `set_dt` datetime DEFAULT NULL,
  `set_ip` varchar(20) DEFAULT NULL,
  `sort_order` smallint NOT NULL DEFAULT '10',
  `ex_gen_tm` datetime DEFAULT NULL,
  `ex_update` tinyint unsigned NOT NULL DEFAULT '0',
  `ex_menu_tm` datetime DEFAULT NULL,
  `ex_menu_update` tinyint NOT NULL DEFAULT '0',
  `read_user_level` smallint NOT NULL DEFAULT '0',
  `write_user_level` smallint NOT NULL DEFAULT '0',
  PRIMARY KEY (`SID`),
  KEY `CID` (`CID`),
  KEY `write_user_level` (`write_user_level`),
  KEY `sort_order` (`sort_order`),
  KEY `read_user_level` (`read_user_level`),
  KEY `sname` (`sname`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `section_config`
--

LOCK TABLES `section_config` WRITE;
/*!40000 ALTER TABLE `section_config` DISABLE KEYS */;
INSERT INTO `section_config` VALUES (1,'SYSOP',1,'论坛管理','',0,'',1,1,1,1,'2026-01-01 00:00:00','127.0.0.1',1,NULL,1,NULL,1,0,1),(2,'Test',1,'测试区','',0,'',1,0,0,1,'2026-01-01 00:00:00','127.0.0.1',2,NULL,1,NULL,1,1,1);
/*!40000 ALTER TABLE `section_config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `section_favorite`
--

DROP TABLE IF EXISTS `section_favorite`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `section_favorite` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `UID` mediumint NOT NULL DEFAULT '0',
  `SID` smallint NOT NULL DEFAULT '0',
  PRIMARY KEY (`ID`),
  KEY `UID` (`UID`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `section_favorite`
--

LOCK TABLES `section_favorite` WRITE;
/*!40000 ALTER TABLE `section_favorite` DISABLE KEYS */;
INSERT INTO `section_favorite` VALUES (3,1,1);
/*!40000 ALTER TABLE `section_favorite` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `section_master`
--

DROP TABLE IF EXISTS `section_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `section_master` (
  `MID` smallint NOT NULL AUTO_INCREMENT,
  `SID` smallint NOT NULL DEFAULT '0',
  `UID` mediumint NOT NULL DEFAULT '0',
  `begin_dt` datetime DEFAULT NULL,
  `end_dt` datetime DEFAULT NULL,
  `enable` tinyint unsigned NOT NULL DEFAULT '1',
  `major` tinyint unsigned NOT NULL DEFAULT '0',
  `memo` text,
  PRIMARY KEY (`MID`),
  KEY `SID` (`SID`),
  KEY `UID` (`UID`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `section_master`
--

LOCK TABLES `section_master` WRITE;
/*!40000 ALTER TABLE `section_master` DISABLE KEYS */;
INSERT INTO `section_master` VALUES (1,1,1,'2026-01-01 00:00:00','2036-01-01 00:00:00',1,1,NULL);
/*!40000 ALTER TABLE `section_master` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `send_pass_log`
--

DROP TABLE IF EXISTS `send_pass_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `send_pass_log` (
  `ID` mediumint NOT NULL AUTO_INCREMENT,
  `UID` mediumint NOT NULL DEFAULT '0',
  `dt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `ip` varchar(20) NOT NULL DEFAULT '',
  PRIMARY KEY (`ID`),
  KEY `UID` (`UID`),
  KEY `dt` (`dt`,`ip`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `send_pass_log`
--

LOCK TABLES `send_pass_log` WRITE;
/*!40000 ALTER TABLE `send_pass_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `send_pass_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upload_file`
--

DROP TABLE IF EXISTS `upload_file`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `upload_file` (
  `AID` mediumint NOT NULL AUTO_INCREMENT,
  `ref_AID` mediumint NOT NULL DEFAULT '0',
  `UID` mediumint NOT NULL DEFAULT '0',
  `size` mediumint NOT NULL DEFAULT '0',
  `filename` varchar(255) NOT NULL DEFAULT '',
  `check` tinyint unsigned NOT NULL DEFAULT '0',
  `deny` tinyint unsigned NOT NULL DEFAULT '0',
  `deleted` tinyint unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`AID`),
  KEY `check` (`check`),
  KEY `UID` (`UID`),
  KEY `ref_AID` (`ref_AID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upload_file`
--

LOCK TABLES `upload_file` WRITE;
/*!40000 ALTER TABLE `upload_file` DISABLE KEYS */;
/*!40000 ALTER TABLE `upload_file` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_err_login_log`
--

DROP TABLE IF EXISTS `user_err_login_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_err_login_log` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `username` varchar(14) DEFAULT NULL,
  `password` varchar(12) DEFAULT NULL,
  `login_dt` datetime DEFAULT NULL,
  `login_ip` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `login_dt` (`login_dt`,`login_ip`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_err_login_log`
--

LOCK TABLES `user_err_login_log` WRITE;
/*!40000 ALTER TABLE `user_err_login_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_err_login_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_life_log`
--

DROP TABLE IF EXISTS `user_life_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_life_log` (
  `ID` mediumint NOT NULL AUTO_INCREMENT,
  `UID` mediumint NOT NULL DEFAULT '0',
  `set_UID` mediumint NOT NULL DEFAULT '0',
  `life` smallint NOT NULL DEFAULT '0',
  `dt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `ip` varchar(20) NOT NULL DEFAULT '',
  PRIMARY KEY (`ID`),
  KEY `set_UID` (`set_UID`),
  KEY `UID` (`UID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_life_log`
--

LOCK TABLES `user_life_log` WRITE;
/*!40000 ALTER TABLE `user_life_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_life_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_list`
--

DROP TABLE IF EXISTS `user_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_list` (
  `UID` mediumint NOT NULL AUTO_INCREMENT,
  `username` varchar(20) NOT NULL DEFAULT '',
  `password` varchar(64) NOT NULL DEFAULT '',
  `temp_password` varchar(64) NOT NULL,
  `enable` tinyint unsigned NOT NULL DEFAULT '1',
  `verified` tinyint unsigned NOT NULL DEFAULT '0',
  `p_login` tinyint unsigned NOT NULL DEFAULT '1',
  `p_post` tinyint unsigned NOT NULL DEFAULT '1',
  `p_msg` tinyint unsigned NOT NULL DEFAULT '1',
  PRIMARY KEY (`UID`),
  UNIQUE KEY `username` (`username`),
  KEY `verified` (`verified`),
  KEY `enable` (`enable`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_list`
--

LOCK TABLES `user_list` WRITE;
/*!40000 ALTER TABLE `user_list` DISABLE KEYS */;
INSERT INTO `user_list` VALUES (1,'sysop','','55b8624bb2d098bf1c01a7ad884f0037244ac4bd08b447462cb8b00000e954ba',1,1,1,1,1);
/*!40000 ALTER TABLE `user_list` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_login_log`
--

DROP TABLE IF EXISTS `user_login_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_login_log` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `UID` mediumint NOT NULL DEFAULT '0',
  `login_dt` datetime DEFAULT NULL,
  `login_ip` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `UID` (`UID`),
  KEY `login_dt` (`login_dt`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_login_log`
--

LOCK TABLES `user_login_log` WRITE;
/*!40000 ALTER TABLE `user_login_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_login_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_modify_email_verify`
--

DROP TABLE IF EXISTS `user_modify_email_verify`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_modify_email_verify` (
  `MID` mediumint NOT NULL AUTO_INCREMENT,
  `UID` mediumint NOT NULL DEFAULT '0',
  `email` varchar(30) DEFAULT NULL,
  `verify_code` varchar(10) NOT NULL DEFAULT '',
  `complete` tinyint unsigned NOT NULL DEFAULT '0',
  `dt` datetime DEFAULT NULL,
  `ip` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`MID`),
  UNIQUE KEY `verify_code` (`verify_code`),
  KEY `UID` (`UID`),
  KEY `complete` (`complete`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_modify_email_verify`
--

LOCK TABLES `user_modify_email_verify` WRITE;
/*!40000 ALTER TABLE `user_modify_email_verify` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_modify_email_verify` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_modify_log`
--

DROP TABLE IF EXISTS `user_modify_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_modify_log` (
  `MID` mediumint NOT NULL AUTO_INCREMENT,
  `UID` mediumint NOT NULL DEFAULT '0',
  `modify_dt` datetime DEFAULT NULL,
  `modify_ip` varchar(20) DEFAULT NULL,
  `complete` tinyint unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`MID`),
  KEY `UID` (`UID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_modify_log`
--

LOCK TABLES `user_modify_log` WRITE;
/*!40000 ALTER TABLE `user_modify_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_modify_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_nickname`
--

DROP TABLE IF EXISTS `user_nickname`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_nickname` (
  `NID` mediumint NOT NULL AUTO_INCREMENT,
  `UID` mediumint NOT NULL DEFAULT '0',
  `nickname` varchar(20) NOT NULL DEFAULT '',
  `begin_dt` datetime DEFAULT NULL,
  `begin_reason` char(1) DEFAULT NULL,
  `end_dt` datetime DEFAULT NULL,
  `end_reason` char(1) DEFAULT NULL,
  PRIMARY KEY (`NID`),
  KEY `UID` (`UID`),
  KEY `nickname` (`nickname`),
  KEY `begin_dt` (`begin_dt`),
  KEY `end_dt` (`end_dt`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_nickname`
--

LOCK TABLES `user_nickname` WRITE;
/*!40000 ALTER TABLE `user_nickname` DISABLE KEYS */;
INSERT INTO `user_nickname` VALUES (1,1,'懂王','2026-01-01 00:00:00','R',NULL,NULL);
/*!40000 ALTER TABLE `user_nickname` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_online`
--

DROP TABLE IF EXISTS `user_online`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_online` (
  `SID` varchar(32) NOT NULL DEFAULT '',
  `UID` mediumint NOT NULL DEFAULT '0',
  `ip` varchar(20) NOT NULL DEFAULT '',
  `current_action` varchar(20) NOT NULL DEFAULT '',
  `login_tm` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `last_tm` datetime DEFAULT NULL,
  PRIMARY KEY (`SID`) USING BTREE,
  KEY `login_tm` (`login_tm`),
  KEY `UID` (`UID`),
  KEY `last_tm` (`last_tm`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_online`
--

LOCK TABLES `user_online` WRITE;
/*!40000 ALTER TABLE `user_online` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_online` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_pubinfo`
--

DROP TABLE IF EXISTS `user_pubinfo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_pubinfo` (
  `UID` mediumint NOT NULL DEFAULT '0',
  `nickname` varchar(20) DEFAULT NULL,
  `email` varchar(30) DEFAULT NULL,
  `gender` char(1) NOT NULL DEFAULT 'M',
  `qq` varchar(10) DEFAULT NULL,
  `introduction` mediumtext,
  `photo` smallint DEFAULT '0',
  `photo_enable` tinyint(1) NOT NULL DEFAULT '0',
  `photo_ext` varchar(5) NOT NULL DEFAULT '',
  `life` smallint NOT NULL DEFAULT '15',
  `exp` mediumint DEFAULT '0',
  `visit_count` mediumint NOT NULL DEFAULT '0',
  `gender_pub` tinyint unsigned NOT NULL DEFAULT '0',
  `last_login_dt` datetime DEFAULT NULL,
  `last_logout_dt` datetime DEFAULT NULL,
  `sign_1` mediumtext,
  `sign_2` mediumtext,
  `sign_3` mediumtext,
  `upload_limit` int NOT NULL DEFAULT '1048576',
  `login_notify_dt` datetime DEFAULT NULL,
  `user_timezone` varchar(50) NOT NULL DEFAULT '',
  `game_money` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`UID`),
  UNIQUE KEY `nickname` (`nickname`),
  KEY `life` (`life`),
  KEY `login_notify_dt` (`login_notify_dt`),
  KEY `exp` (`exp`),
  KEY `last_login_dt` (`last_login_dt`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_pubinfo`
--

LOCK TABLES `user_pubinfo` WRITE;
/*!40000 ALTER TABLE `user_pubinfo` DISABLE KEYS */;
INSERT INTO `user_pubinfo` VALUES (1,'懂王','zhangsan@example.com','M','','',0,0,'',999,0,4,1,'2026-01-01 00:00:00','2026-01-01 00:00:00','','','',1048576,NULL,'Asia/Shanghai',0);
/*!40000 ALTER TABLE `user_pubinfo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_reginfo`
--

DROP TABLE IF EXISTS `user_reginfo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_reginfo` (
  `UID` mediumint NOT NULL DEFAULT '0',
  `name` varchar(10) DEFAULT NULL,
  `birthday` datetime DEFAULT NULL,
  `signup_dt` datetime DEFAULT NULL,
  `signup_ip` varchar(20) DEFAULT NULL,
  `memo` mediumtext,
  PRIMARY KEY (`UID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_reginfo`
--

LOCK TABLES `user_reginfo` WRITE;
/*!40000 ALTER TABLE `user_reginfo` DISABLE KEYS */;
INSERT INTO `user_reginfo` VALUES (1,'张三','1995-09-01 00:00:00','2026-01-01 00:00:00','127.0.0.1',NULL);
/*!40000 ALTER TABLE `user_reginfo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_score`
--

DROP TABLE IF EXISTS `user_score`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_score` (
  `UID` mediumint NOT NULL DEFAULT '0',
  `score` mediumint NOT NULL DEFAULT '0',
  `last_exp` mediumint NOT NULL DEFAULT '0',
  `exp_left` mediumint NOT NULL DEFAULT '0',
  PRIMARY KEY (`UID`),
  KEY `score` (`score`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_score`
--

LOCK TABLES `user_score` WRITE;
/*!40000 ALTER TABLE `user_score` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_score` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_score_log`
--

DROP TABLE IF EXISTS `user_score_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_score_log` (
  `ID` mediumint NOT NULL AUTO_INCREMENT,
  `UID` mediumint NOT NULL DEFAULT '0',
  `score_change` mediumint NOT NULL DEFAULT '0',
  `reason` varchar(50) DEFAULT NULL,
  `dt` datetime DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `UID` (`UID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_score_log`
--

LOCK TABLES `user_score_log` WRITE;
/*!40000 ALTER TABLE `user_score_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_score_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `view_article_log`
--

DROP TABLE IF EXISTS `view_article_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `view_article_log` (
  `AID` int NOT NULL DEFAULT '0',
  `UID` mediumint NOT NULL DEFAULT '0',
  `dt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`AID`,`UID`),
  UNIQUE KEY `UID` (`UID`,`AID`),
  KEY `dt` (`dt`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `view_article_log`
--

LOCK TABLES `view_article_log` WRITE;
/*!40000 ALTER TABLE `view_article_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `view_article_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `visit_log`
--

DROP TABLE IF EXISTS `visit_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `visit_log` (
  `VID` int NOT NULL AUTO_INCREMENT,
  `dt` datetime DEFAULT NULL,
  `ip` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`VID`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `visit_log`
--

LOCK TABLES `visit_log` WRITE;
/*!40000 ALTER TABLE `visit_log` DISABLE KEYS */;
INSERT INTO `visit_log` VALUES (1,'2026-01-06 19:23:59','172.19.0.1');
/*!40000 ALTER TABLE `visit_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- NNTP bridge pseudo author. innbbsd stores inbound articles under this UID; the
-- value has to match innd_uid in conf/bbsd.conf, whose built-in default is
-- INND_uid_default = 2333 (lbbs include/bbs.h). The username/nickname of this row are
-- not what an article shows (bbs.username/bbs.nickname carry it), but the three rows
-- are required together: view_user.php INNER JOINs user_reginfo and reads birthday as
-- a date. life = 999 is one of the values login.c treats as never expiring, so the
-- account cannot be aged out. Kept out of the user_* dump sections above because a
-- re-dump of those tables would drop it.
--

SET @innd_uid = 2333;
INSERT IGNORE INTO `user_list` (`UID`, `username`, `password`, `temp_password`, `enable`, `verified`, `p_login`, `p_post`, `p_msg`)
VALUES (@innd_uid, 'nntp', '', '', 1, 1, 1, 1, 1);
INSERT IGNORE INTO `user_pubinfo` (`UID`, `nickname`, `email`, `gender`, `life`, `last_login_dt`)
VALUES (@innd_uid, 'cn.bbs', 'nntp@bbs.example.com', 'M', 999, NOW());
INSERT IGNORE INTO `user_reginfo` (`UID`, `name`, `birthday`, `signup_dt`, `signup_ip`)
VALUES (@innd_uid, 'nntp', '1970-01-01 00:00:00', NOW(), NULL);
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-06 19:36:53
