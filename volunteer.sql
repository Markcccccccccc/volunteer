/*
 Navicat Premium Dump SQL

 Source Server         : root
 Source Server Type    : MySQL
 Source Server Version : 80036 (8.0.36)
 Source Host           : localhost:3306
 Source Schema         : volunteer

 Target Server Type    : MySQL
 Target Server Version : 80036 (8.0.36)
 File Encoding         : 65001

 Date: 12/11/2024 19:05:42
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for account
-- ----------------------------
DROP TABLE IF EXISTS `account`;
CREATE TABLE `account`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `avatar` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `role` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `phone` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `email` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id` DESC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of account
-- ----------------------------
INSERT INTO `account` VALUES (5, 'aaaa', '123456', '小黑蚁志愿队', 'http://localhost:9090/files/1730945307870-logo.png', 'HOST', '18790145359', 'ze535367@163.com');
INSERT INTO `account` VALUES (4, 'aaa', '123456', '张三', 'http://localhost:9090/files/1730958557181-houseLogo.png', 'VOLUNTEER', '18790145359', '222keu@163.com');
INSERT INTO `account` VALUES (1, 'admin', '123456', '管理员', 'http://localhost:9090/files/1730958519615-DeWatermark.ai_1730943515605.png', 'ADMIN', '18790145359', 'ze535367@163.com');

-- ----------------------------
-- Table structure for activity
-- ----------------------------
DROP TABLE IF EXISTS `activity`;
CREATE TABLE `activity`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `picture` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `area` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `content` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `count` int NULL DEFAULT NULL,
  `begin_time` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `end_time` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `volunteer_time` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `state` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `hostid` int NOT NULL,
  PRIMARY KEY (`id` DESC) USING BTREE,
  INDEX `host_activity`(`hostid` ASC) USING BTREE,
  CONSTRAINT `host_activity` FOREIGN KEY (`hostid`) REFERENCES `account` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of activity
-- ----------------------------
INSERT INTO `activity` VALUES (9, '春季运动会', 'http://www7.zzu.edu.cn/__local/8/F7/33/2B2B2D1C18FEDB16E88D90950ED_FB71908E_157A3B.png', '本源体育场', '<p><strong>趁春暖花开，以运动之名</strong></p><p><strong>行青春之实，借运动诠释青春！</strong></p><p><strong>这是追逐梦想的春天舞台</strong></p><p><strong>也是英勇拼搏的青春赛场</strong></p><p><strong>让我们齐看运动场上彩旗飘</strong></p><p><strong>运动健儿勇争先！</strong></p>', 10, '2024-4-11 8:00', '2024-4-11 12:00', '4', 'or', 5);
INSERT INTO `activity` VALUES (8, '“青春向党，你我‘郑’young”荧光夜跑活动', 'https://www.zzu.edu.cn/__local/1/D8/2D/12214F7C41DEB2878179F177584_2B513CFB_16E8E.jpg', '北操', '<p>夜跑活动全程3500米，夜跑线路围绕中国共产党百年发展历史的重要节点来设置故事线，从1921年中国共产党的诞生、到1949年新中国成立、1978年改革开放，最终到2021年中国共产党建党100周年。活动开始前，同学们手举国旗，挥舞荧光棒，组成“1921”和“2021”的字样。选手化身荧光精灵，汇成一条耀眼的银河，点亮整个校园，为党的百年华诞送上美好祝愿。</p>', 50, '2021-3-30 18:00', '2021-3-30 22:00', '4', 'or', 5);
INSERT INTO `activity` VALUES (7, '文明校园--守护天鹅岛', 'https://ts1.cn.mm.bing.net/th/id/R-C.9ce049b8dd3a1c1606421524cf79078d?rik=DKWTDJ498yqiXw&riu=http%3a%2f%2fzjgroupedu.com%2fuploads%2fimage%2f20181011%2f1539240016128703.jpg&ehk=re%2fD3fcy0bmoDFYSaPl1SOObXBWewcEM8z0TdcxjVWI%3d&risl=&pid=ImgRaw&r=0', '眉湖', '<p>爱护我们的校园环境，从自身做起，从小事做起。遵守学校的规定，不攀折花草树木，不随地吐痰，保护校园环境，将垃圾自觉放入垃圾桶中，不乱扔果皮纸屑，保护校园环境。不做破坏者，不随意破坏学校的公共设施，不在墙壁上乱涂乱画，这些虽然是身边点点滴滴的小事，但一举一动都包含着我们对学校的爱。优美的校园环境倾注了每一位安中人的心血与汗水、聪明与睿智，所以我们应在校园中处处留意自己的行为，积极保护校园环境，并学会及时制止他人破坏校园环境的行为。</p>', 10, '2024-12-8 12:00', '2024-12-8 14:00', '2', 'or', 5);
INSERT INTO `activity` VALUES (6, '光盘行动', 'https://tse3-mm.cn.bing.net/th/id/OIP-C.gpqLBpZdyj-qOGSUoGdmrQHaFj?w=273&h=205&c=7&r=0&o=5&dpr=1.6&pid=1.7', '荷园二餐厅二楼', '<p>宣传光盘意义，督促同学践行光盘行动。</p>', 10, '2024-12-8 12:00', '2024-12-8 13:00', '1', 'or', 5);
INSERT INTO `activity` VALUES (4, '九月十日--研究生迎新活动', 'https://news.pku.edu.cn/images/2023-09/1fe1e53210a046939c1722a787822501.png', '南门', '<p>为确保新生入校有序进行，学校将西门、东门和南门设为迎新专用通道，同时为了方便新生运送物资车辆进入，特别设立了紫荆山落客区。早上6时许，100余名身着“红马甲”的研究生志愿者在各个入校点已准备就绪，迎接新同学们的到来</p>', 50, '2024-9-10 6:00', '2024-9-10 21:00', '4', 'or', 5);
INSERT INTO `activity` VALUES (3, '九月十日--研究生迎新活动', 'https://www.qztc.edu.cn/_upload/article/images/70/4d/ab6876534a369295ebee420a53d6/a91ff9ce-97cd-46a9-abdb-bd54740f5a52_d.png', '北门', '为确保新生入校有序进行，学校将西门、东门和南门设为迎新专用通道，同时为了方便新生运送物资车辆进入，特别设立了紫荆山落客区。早上6时许，100余名身着“红马甲”的研究生志愿者在各个入校点已准备就绪，迎接新同学们的到来。', 45, '2024-9-10 6:00', '2024-9-10 21:00', '4', 'yes', 5);
INSERT INTO `activity` VALUES (2, '十二五外展--口腔伴你，沐光同行', 'http://www7.zzu.edu.cn/__local/3/EE/E8/280486585383C565038B11A4D2C_00A7987D_C6CF5.png?e=.png', '中心体育场', '<p>12月5日，口腔医学院在新校区中心体育场开展\"你的笑容，我来守护\"主题志愿者外展活动。本次活动由院学生会社会实践部主办，活动是在本年度国际志愿者日来临之际，积极响应学校号召、结合我院实际情况而举办。本次活动分为三部分:口腔义诊，两位医生耐心地为前来就诊的同学检查口腔状况并解答疑惑；游戏环节，口腔医学院为同学们设置了知识竞赛、捏橡皮泥、与\"萌牙宝宝\"合照三个项目；志愿者和萌牙宝宝一起宣传，吸引来往同学参与到活动中。</p>', 10, '2024-12-25 8:00', '2024-12-25 18:00', '4', 'or', 5);
INSERT INTO `activity` VALUES (1, '十二五外展--宣传国际志愿者日', 'http://www5.zzu.edu.cn/__local/3/3C/13/3840335CAB3B62C596E1ABC760F_358B71D2_10037.jpg', '本源体育场', '志愿者为到来参观的同学详细介绍了我院服务队正在进行的志愿项目，并精心准备了志愿活动现场体验环节，帮助参观同学了解开展的志愿活动。工作人员还准备了10道与志愿相关的问题和趣味套圈小游戏增加参观者的体验感，让参观者感受到志愿活动的魅力。\r\n\r\n此次外展活动完美地展现出我院青协良好的精神风貌，提高了全校师生对志愿服务的认知度、关注度和参与度，更好地调动大家对志愿服务的热情与积极性。', 45, '2024-12-25 12:00', '2024-12-25 14:00', '2', 'yes', 5);

-- ----------------------------
-- Table structure for record
-- ----------------------------
DROP TABLE IF EXISTS `record`;
CREATE TABLE `record`  (
  `id` int NOT NULL,
  `picture` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `volunteer_time` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `date` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `state` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `user_id` int NOT NULL,
  `activity_id` int NOT NULL,
  `host_id` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `volunteer_record`(`user_id` ASC) USING BTREE,
  INDEX `activity_record`(`activity_id` ASC) USING BTREE,
  INDEX `host_record`(`host_id` ASC) USING BTREE,
  CONSTRAINT `activity_record` FOREIGN KEY (`activity_id`) REFERENCES `activity` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `host_record` FOREIGN KEY (`host_id`) REFERENCES `account` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `volunteer_record` FOREIGN KEY (`user_id`) REFERENCES `account` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of record
-- ----------------------------

-- ----------------------------
-- View structure for admin
-- ----------------------------
DROP VIEW IF EXISTS `admin`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `admin` AS select `account`.`id` AS `id`,`account`.`username` AS `username`,`account`.`password` AS `password`,`account`.`name` AS `name`,`account`.`avatar` AS `avatar`,`account`.`role` AS `role`,`account`.`phone` AS `phone`,`account`.`email` AS `email` from `account` where (`account`.`role` = 'ADMIN');

-- ----------------------------
-- View structure for host
-- ----------------------------
DROP VIEW IF EXISTS `host`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `host` AS select `account`.`id` AS `id`,`account`.`username` AS `username`,`account`.`password` AS `password`,`account`.`name` AS `name`,`account`.`avatar` AS `avatar`,`account`.`role` AS `role`,`account`.`phone` AS `phone`,`account`.`email` AS `email` from `account` where (`account`.`role` = 'HOST');

-- ----------------------------
-- View structure for volunteer
-- ----------------------------
DROP VIEW IF EXISTS `volunteer`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `volunteer` AS select `account`.`id` AS `id`,`account`.`username` AS `username`,`account`.`password` AS `password`,`account`.`name` AS `name`,`account`.`avatar` AS `avatar`,`account`.`role` AS `role`,`account`.`phone` AS `phone`,`account`.`email` AS `email` from `account` where (`account`.`role` = 'VOLUNTEER');

SET FOREIGN_KEY_CHECKS = 1;
