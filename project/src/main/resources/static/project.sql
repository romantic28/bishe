CREATE DATABASE IF NOT EXISTS project_db CHARACTER SET utf8;
USE `project_db`;
DROP TABLE IF EXISTS `slides`;
CREATE TABLE `slides` (
  `slides_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '轮播图ID',
  `title` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '标题',
  `content` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '内容',
  `url` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '链接',
  `img` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '轮播图',
  `hits` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '点击量',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`slides_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='轮播图';
DROP TABLE IF EXISTS `auth`;
CREATE TABLE `auth` (
  `auth_id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '授权ID',
  `user_group` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '用户组',
  `mod_name` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '模块名',
  `table_name` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '表名',
  `page_title` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '页面标题',
  `path` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '路由路径',
  `parent` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '父级菜单',
  `parent_sort` int(10) NOT NULL DEFAULT '0' COMMENT '父级菜单排序',
  `position` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '位置',
  `mode` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '_blank' COMMENT '跳转方式',
  `add` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '是否可增加',
  `del` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '是否可删除',
  `set` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '是否可修改',
  `get` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '是否可查看',
  `field_add` text CHARACTER SET utf8 COLLATE utf8_general_ci COMMENT '添加字段',
  `field_set` text CHARACTER SET utf8 COLLATE utf8_general_ci COMMENT '修改字段',
  `field_get` text CHARACTER SET utf8 COLLATE utf8_general_ci COMMENT '查询字段',
  `table_nav_name` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '跨表导航名称',
  `table_nav` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '跨表导航',
  `option` text CHARACTER SET utf8 COLLATE utf8_general_ci COMMENT '配置',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`auth_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='用户权限管理';
DROP TABLE IF EXISTS `upload`;
CREATE TABLE `upload` (
  `upload_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '上传ID',
  `name` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '文件名',
  `path` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '访问路径',
  `file` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '文件路径',
  `display` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '显示顺序',
  `father_id` int(11) DEFAULT '0' COMMENT '父级ID',
  `dir` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '文件夹',
  `type` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '文件类型',
  PRIMARY KEY (`upload_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='文件上传';
insert into `upload` values ('1','movie.mp4','/upload/movie.mp4','',null,'0',null,'video');
DROP TABLE IF EXISTS `subject`;
CREATE TABLE `subject` (
  `subject_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '科目ID',
  `name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '科目名称',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`subject_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='科目';
insert into `subject` values ('1','科目1','2026-03-07 09:14:13','2026-03-07 09:14:13');
DROP TABLE IF EXISTS `message_inform`;
CREATE TABLE `message_inform` (
  `inform_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '通知ID',
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '通知人ID',
  `title` varchar(255) DEFAULT NULL COMMENT '标题',
  `state` varchar(255) DEFAULT NULL COMMENT '状态',
  `type` varchar(64) DEFAULT NULL COMMENT '分类',
  `content` varchar(255) DEFAULT NULL COMMENT '内容',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`inform_id`) USING BTREE,
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC COMMENT='通知记录';
DROP TABLE IF EXISTS `sensitive_vocabulary`;
CREATE TABLE `sensitive_vocabulary` (
  `sensitive_vocabulary_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '敏感词汇ID',
  `sensitive_vocabulary` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '敏感词汇',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`sensitive_vocabulary_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='敏感词汇';
DROP TABLE IF EXISTS `user_group`;
CREATE TABLE `user_group` (
  `group_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT COMMENT '用户组ID',
  `display` smallint(4) unsigned NOT NULL DEFAULT '100' COMMENT '显示顺序',
  `name` varchar(16) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '名称',
  `description` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '描述',
  `source_table` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '来源表',
  `source_field` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '来源字段',
  `source_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '来源ID',
  `register` smallint(1) unsigned DEFAULT '0' COMMENT '注册位置',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`group_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='用户组';
DROP TABLE IF EXISTS `article`;
CREATE TABLE `article` (
  `article_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT COMMENT '文章id',
  `title` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '标题',
  `type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '0' COMMENT '文章分类',
  `hits` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '点击数',
  `praise_len` int(11) NOT NULL DEFAULT '0' COMMENT '点赞数',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `source` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '来源',
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '来源地址',
  `tag` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '标签',
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '正文',
  `img` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '封面图',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '文章描述',
  PRIMARY KEY (`article_id`,`title`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='文章';
DROP TABLE IF EXISTS `access_token`;
CREATE TABLE `access_token` (
  `token_id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '临时访问牌ID',
  `token` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '临时访问牌',
  `info` text CHARACTER SET utf8 COLLATE utf8_general_ci COMMENT '信息',
  `maxage` int(2) NOT NULL DEFAULT '2' COMMENT '最大寿命：默认2小时',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `user_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '用户编号',
  PRIMARY KEY (`token_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='登陆访问时长';
DROP TABLE IF EXISTS `code_token`;
CREATE TABLE `code_token` (
  `code_token_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '验证码ID',
  `token` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL COMMENT '令牌',
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL COMMENT '验证码',
  `expire_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '失效时间',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`code_token_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=COMPACT COMMENT='验证码';
DROP TABLE IF EXISTS `collect`;
CREATE TABLE `collect` (
  `collect_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '收藏ID',
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '收藏人ID',
  `source_table` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '来源表',
  `source_field` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '来源字段',
  `source_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '来源ID',
  `title` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '标题',
  `img` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '封面',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`collect_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='收藏';
DROP TABLE IF EXISTS `exam_question_database`;
CREATE TABLE `exam_question_database` (
  `exam_question_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `subject_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci DEFAULT NULL COMMENT '科目名称',
  `type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '类型',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '题目',
  `question_item` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '选项',
  `answer` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '参考答案',
  `score` double(8,2) DEFAULT NULL COMMENT '总分',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`exam_question_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='试题库';
insert into `exam_question_database` values ('3','科目1','单选题','以下哪种颜色不属于三原色？','A. 红色
B. 绿色
C. 紫色
D. 蓝色','C. 紫色','10.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('4','科目1','单选题','计算机中负责存储临时数据的部件是（ ）。','A. 硬盘
B. 内存
C. 显卡
D. 电源','B. 内存','10.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('5','科目1','单选题','在Excel中，用于计算总和的函数是（ ）。','A. AVERAGE()
B. SUM()
C. MAX()
D. COUNT()','B. SUM()','10.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('6','科目1','单选题','以下哪种文件格式是视频格式？','A. MP3
B. JPG
C. MP4
D. DOCX','C. MP4','10.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('7','科目1','单选题','“WWW”是以下哪个术语的缩写？','A. World Wide Web
B. Wireless Web World
C. Web World Wide
D. Wide World Web','A. World Wide Web','10.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('8','科目1','单选题','以下哪种设备属于输入设备？','A. 显示器
B. 打印机
C. 键盘
D. 音箱','C. 键盘','10.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('9','科目1','单选题','在Word中，调整文字大小的选项在哪个菜单？','A. 插入
B. 页面布局
C. 字体
D. 审阅','C. 字体','10.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('10','科目1','单选题','在数学中，圆的周长公式是（ ）。','A. πr²
B. 2πr
C. 4πr
D. πd','B. 2πr','10.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('11','科目1','单选题','以下哪种语言不属于编程语言？','A. Python
B. Java
C. HTML
D. Excel','D. Excel','10.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('12','科目1','单选题','以下哪种动物不属于猫科？','A. 狮子
B. 老虎
C. 狼
D. 猎豹','C. 狼','10.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('13','科目1','单选题','水的化学式是（ ）。','A. CO2
B. H2O
C. O2
D. NaCl','B. H2O','10.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('14','科目1','单选题','在Excel中，筛选数据的功能在哪个选项卡？','A. 开始
B. 插入
C. 数据
D. 视图','C. 数据','10.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('15','科目1','单选题','以下哪个国家不属于亚洲？','A. 日本
B. 澳大利亚
C. 印度
D. 韩国','B. 澳大利亚','10.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('16','科目1','单选题','计算机病毒主要通过什么传播？','A. 空气
B. 网络和U盘
C. 声音
D. 光线','B. 网络和U盘','10.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('17','科目1','单选题','以下哪个品牌主要生产CPU？','A.NVIDIA
B.Intel
C. AMD
D. 三星','B.Intel','10.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('18','科目1','单选题','在浏览器中，用于清除缓存数据的快捷键是？','A.F5
B.Ctrl+F5
C. Ctrl+H
D. Ctrl+Shift+Delete','D. Ctrl+Shift+Delete','10.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('19','科目1','单选题','人体每天需要喝多少毫升水？（健康建议量）','A. 500-1000ml
B. 1500-2000ml
C. 2500-3000ml
D. 4000ml以上','B. 1500-2000ml','10.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('20','科目1','单选题','以下哪种生活习惯最有利于预防颈椎病？','A. 长时间低头玩手机
B. 保持正确坐姿，定时活动颈部
C. 睡高枕头
D. 长期保持同一姿势工作','B. 保持正确坐姿，定时活动颈部','10.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('21','科目1','多选题','下列哪些是常见的操作系统？（ ）','A. Windows
B. Photoshop
C. Linux
D. macOS','A. Windows|C. Linux|D. macOS','20.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('22','科目1','多选题','以下哪些是中国的传统节日？（ ）','A. 圣诞节
B. 春节
C. 端午节
D. 万圣节','B. 春节|C. 端午节','20.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('23','科目1','多选题','下列哪些设备可以连接Wi-Fi？（ ）','A. 智能手机
B. 智能电视
C. 普通电风扇
D. 无线耳机','A. 智能手机|B. 智能电视|D. 无线耳机','20.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('24','科目1','多选题','以下哪些是搜索引擎？（ ）','A. Google
B. Facebook
C. Bing
D. YouTube','A. Google|C. Bing','20.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('25','科目1','多选题','下列哪些是常见的数据存储单位？（ ）','A. GB
B. MHz
C. TB
D. KB','A. GB|C. TB|D. KB','20.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('26','科目1','多选题','下列哪些是常见的编程语言？（ ）','A. Python
B. Java
C. Excel
D. HTML','A. Python|B. Java','20.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('27','科目1','多选题','下列哪些是中国的传统节日？（ ）','A. 春节
B. 圣诞节
C. 中秋节
D. 感恩节','A. 春节|C. 中秋节','20.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('28','科目1','多选题','下列哪些设备有触摸屏功能？（ ）','A. 智能手机
B. 传统电视
C. 平板电脑
D. 台式电脑（无触屏）','A. 智能手机|C. 平板电脑','20.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('29','科目1','多选题','下列哪些是合法的电子邮件地址组成部分？（ ）','A.@符号
B.空格
C.点号(.)
D.下划线(_)','A.@符号|C.点号(.)|D.下划线(_)','20.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('30','科目1','多选题','下列哪些行为可能导致电脑中毒？（ ）','A.下载不明来源软件
B.点击陌生链接
C. 使用正版杀毒软件
D.插入他人U盘','A.下载不明来源软件|B.点击陌生链接|D.插入他人U盘','20.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('31','科目1','判断题','太阳是太阳系的中心天体。（ ）','A.是
B.否','A.是','5.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('32','科目1','判断题','硬盘和内存的作用完全相同。（ ）','A.是
B.否','B.否','5.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('33','科目1','判断题','HTML是一种编程语言。（ ）','A.是
B.否','B.否','5.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('34','科目1','判断题','1GB等于1024MB。（ ）','A.是
B.否','A.是','5.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('35','科目1','判断题','PDF是一种可编辑的文档格式。（ ）','A.是
B.否','B.否','5.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('36','科目1','判断题','所有的哺乳动物都生活在陆地上。（ ）','A.是
B.否','B.否','5.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('37','科目1','判断题','Wi-Fi和蓝牙都是无线通信技术。（ ）','A.是
B.否','A.是','5.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('38','科目1','判断题','"云计算"是指通过网络提供计算服务。（ ）','A.是
B.否','A.是','5.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('39','科目1','判断题','所有网站都以"www"开头。（ ）','A.是
B.否','B.否','5.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('40','科目1','判断题','路由器的主要功能是放大WiFi信号。（ ）','A.是
B.否','B.否','5.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('41','科目1','填空题','计算机中最小的存储单位是______。','','位（bit）','5.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('42','科目1','填空题','在Excel中，求平均值的函数是______。','','AVERAGE（）','5.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('43','科目1','填空题','计算机存储容量的基本单位是______。','','字节（Byte）','5.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('44','科目1','填空题','在Word中，粘贴的快捷键是______。','','Ctrl+V','5.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('45','科目1','填空题','中国最长的河流是______。','','长江','5.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('46','科目1','填空题','世界卫生组织建议成年人每天食盐摄入量不超过______克。','','5','5.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('47','科目1','填空题','人体正常体温范围是______℃。','','36-37','5.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('48','科目1','填空题','鸡蛋在常温下保存不宜超过______天。','','7','5.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('49','科目1','填空题','睡眠不足容易导致______激素分泌紊乱。','','褪黑素','5.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('50','科目1','填空题','中国居民膳食指南建议每天摄入______种以上食物。','','12','5.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('51','科目1','主观题','请简述互联网对现代生活的影响（不少于100字）。','','互联网极大改变了人们的生活方式，例如：信息获取更便捷（如搜索引擎）、沟通效率提升（如社交软件）、商业模式革新（如电子商务）。同时，它也带来隐私安全等挑战。','15.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('52','科目1','主观题','家庭急救箱中应该常备哪些物品？请列出10种必需品并说明用途。','','创可贴（小伤口处理）
碘伏棉签（消毒）
弹性绷带（包扎）
体温计（发热监测）
退烧药（如布洛芬）','15.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('53','科目1','主观题','论述信息技术对现代教育的影响。','','积极：资源丰富（MOOC）、个性化学习（AI测评）
挑战：数字鸿沟、信息过载','15.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `exam_question_database` values ('54','科目1','主观题','请设计一个家庭垃圾分类实施方案。','','四分类法：
可回收物（蓝色）：纸类、塑料、玻璃等
有害垃圾（红色）：电池、过期药品
厨余垃圾（绿色）：食物残渣
其他垃圾（灰色）：受污染物品','15.0','2026-03-07 09:14:13','2026-03-07 09:14:13');
DROP TABLE IF EXISTS `subject_exam`;
CREATE TABLE `subject_exam` (
  `exam_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT COMMENT '考试id',
  `subject_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '考试名称：[2,32]',
  `duration` int(11) DEFAULT NULL COMMENT '答题时长',
  `score` double(8,2) DEFAULT '0.00' COMMENT '总分',
  `status` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '状态：启用、禁用',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间：',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间：',
  `user_id` int(11) DEFAULT NULL COMMENT '出题人',
  `open_start` datetime DEFAULT NULL COMMENT '开放开始时间',
  `open_end` datetime DEFAULT NULL COMMENT '开放结束时间',
  `reuse_state` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '多次答题：启用、禁用',
  PRIMARY KEY (`exam_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='考试';
insert into `subject_exam` values ('5','科目1','试卷1','90','100.0','启用','2026-03-07 09:14:13','2026-03-07 09:14:13','1','2026-01-01 00:00:00.0','2026-12-31 23:59:59.0','启用');
insert into `subject_exam` values ('6','科目1','试卷2','60','100.0','启用','2026-03-07 09:14:13','2026-03-07 09:14:13','1','2026-01-01 00:00:00.0','2026-12-31 23:59:59.0','启用');
insert into `subject_exam` values ('7','科目1','试卷3','60','100.0','启用','2026-03-07 09:14:13','2026-03-07 09:14:13','1','2026-01-01 00:00:00.0','2026-12-31 23:59:59.0','启用');
DROP TABLE IF EXISTS `subject_user_answer`;
CREATE TABLE `subject_user_answer` (
  `user_answer_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT COMMENT '用户答题ID',
  `user_id` mediumint(8) NOT NULL COMMENT '用户ID',
  `exam_id` mediumint(8) unsigned NOT NULL DEFAULT '0' COMMENT '考试id',
  `score` double(8,2) DEFAULT '0.00' COMMENT '分数',
  `answers` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '答案',
  `score_detail` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '评分详情',
  `objective_score` double(8,2) DEFAULT '0.00' COMMENT '客观题得分',
  `subjective_score` double(8,2) DEFAULT '0.00' COMMENT '主观题得分',
  `score_state` tinyint(2) DEFAULT '0' COMMENT '评分状态',
  `nickname` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '提交人',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `comment_desc` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '评语',
  PRIMARY KEY (`user_answer_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='用户答题';
DROP TABLE IF EXISTS `user_answer_wrong`;
CREATE TABLE `user_answer_wrong` (
  `user_answer_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT COMMENT '用户错题ID',
  `subject_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci DEFAULT NULL COMMENT '科目名称',
  `question_item` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci DEFAULT NULL COMMENT '选项',
  `title` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci DEFAULT NULL COMMENT '题目',
  `type` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci DEFAULT NULL COMMENT '题目类型',
  `exam_id` mediumint(8) unsigned NOT NULL DEFAULT '0' COMMENT '考试ID',
  `score` double(8,2) DEFAULT '0.00' COMMENT '分数',
  `answers` text CHARACTER SET utf8 COLLATE utf8_unicode_ci COMMENT '用户提交的答案',
  `answer` text CHARACTER SET utf8 COLLATE utf8_unicode_ci COMMENT '参考答案',
  `score_detail` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '评分详情',
  `objective_score` double(8,2) DEFAULT '0.00' COMMENT '客观题得分',
  `subjective_score` double(8,2) DEFAULT '0.00' COMMENT '主观题得分',
  `score_state` tinyint(2) DEFAULT '0' COMMENT '评分状态',
  `nickname` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '提交人',
  `user_id` int(11) NOT NULL COMMENT '提交人ID',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`user_answer_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='用户错题';
DROP TABLE IF EXISTS `notice`;
CREATE TABLE `notice` (
  `notice_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT COMMENT '公告ID',
  `title` varchar(125) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '标题',
  `content` longtext CHARACTER SET utf8 COLLATE utf8_general_ci COMMENT '正文',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`notice_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='公告';
insert into `notice` values ('1','系统维护通知','<p>网站升级通知</p><p>尊敬的客户，为了提供更好的用户体验，我们将于本周三凌晨1:00-5:00进行系统维护升级，期间可能出现短暂服务中断。建议您提前保存操作数据，感谢您的理解与支持！</p>','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `notice` values ('2','新功能上线','<p>搜索功能已优化升级！现已正式开放使用，支持关键词搜索，快去体验检索服务吧~</p>','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `notice` values ('3','客服时间调整','<p>人工客服服务时间已延长为每日8:00-22:00（含节假日），智能客服24小时在线，随时为您解答问题。</p>','2026-03-07 09:14:13','2026-03-07 09:14:13');
insert into `notice` values ('4','规范提示','<p>请遵守《用户行为守则》：禁止发布广告、虚假信息及不当内容。共同维护友善的网络环境，违规账号将受到限制。</p>','2026-03-07 09:14:13','2026-03-07 09:14:13');
DROP TABLE IF EXISTS `article_type`;
CREATE TABLE `article_type` (
  `type_id` smallint(5) unsigned NOT NULL AUTO_INCREMENT COMMENT '分类ID',
  `display` smallint(4) unsigned NOT NULL DEFAULT '100' COMMENT '显示顺序',
  `name` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '分类名称',
  `father_id` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '上级分类ID',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '描述',
  `icon` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '分类图标',
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '外链地址',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`type_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='文章分类';
DROP TABLE IF EXISTS `praise`;
CREATE TABLE `praise` (
  `praise_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '点赞ID',
  `user_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '点赞人',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `source_table` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '来源表',
  `source_field` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '来源字段',
  `source_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '来源ID',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '点赞状态:1为点赞，0已取消',
  `img` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `title` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`praise_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='点赞';
DROP TABLE IF EXISTS `hits`;
CREATE TABLE `hits` (
  `hits_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '点赞ID',
  `user_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '点赞人',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `source_table` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '来源表',
  `source_field` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '来源字段',
  `source_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '来源ID',
  PRIMARY KEY (`hits_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='用户点击';
DROP TABLE IF EXISTS `subject_exam_question`;
CREATE TABLE `subject_exam_question` (
  `exam_question_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT COMMENT '试题ID',
  `subject_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci DEFAULT NULL COMMENT '科目名称',
  `type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '类型',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '题目',
  `question_item` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '选项',
  `answer` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '参考答案',
  `score` double(8,2) DEFAULT NULL COMMENT '总分',
  `question_order` int(11) DEFAULT NULL COMMENT '排序',
  `exam_id` mediumint(8) unsigned NOT NULL COMMENT '所属试卷',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `answer_analysis` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '答案解析',
  PRIMARY KEY (`exam_question_id`) USING BTREE,
  KEY `exam_id` (`exam_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='试题';
insert into `subject_exam_question` values ('287','科目1','单选题','在数学中，圆的周长公式是（ ）。','A. πr²
B. 2πr
C. 4πr
D. πd','B. 2πr','10.0','1','5','2026-03-07 09:14:14','2026-03-07 09:14:14',null);
insert into `subject_exam_question` values ('288','科目1','单选题','人体每天需要喝多少毫升水？（健康建议量）','A. 500-1000ml
B. 1500-2000ml
C. 2500-3000ml
D. 4000ml以上','B. 1500-2000ml','10.0','3','5','2026-03-07 09:14:14','2026-03-07 09:14:14',null);
insert into `subject_exam_question` values ('289','科目1','单选题','以下哪种语言不属于编程语言？','A. Python
B. Java
C. HTML
D. Excel','D. Excel','10.0','2','5','2026-03-07 09:14:14','2026-03-07 09:14:14',null);
insert into `subject_exam_question` values ('290','科目1','多选题','以下哪些是搜索引擎？（ ）','A. Google
B. Facebook
C. Bing
D. YouTube','A. Google|C. Bing','20.0','4','5','2026-03-07 09:14:14','2026-03-07 09:14:14',null);
insert into `subject_exam_question` values ('291','科目1','多选题','下列哪些设备有触摸屏功能？（ ）','A. 智能手机
B. 传统电视
C. 平板电脑
D. 台式电脑（无触屏）','A. 智能手机|C. 平板电脑','20.0','5','5','2026-03-07 09:14:14','2026-03-07 09:14:14',null);
insert into `subject_exam_question` values ('292','科目1','多选题','下列哪些是合法的电子邮件地址组成部分？（ ）','A.@符号
B.空格
C.点号(.)
D.下划线(_)','A.@符号|C.点号(.)|D.下划线(_)','20.0','6','5','2026-03-07 09:14:14','2026-03-07 09:14:14',null);
insert into `subject_exam_question` values ('293','科目1','判断题','硬盘和内存的作用完全相同。（ ）','A.是
B.否','B.否','5.0','7','5','2026-03-07 09:14:14','2026-03-07 09:14:14',null);
insert into `subject_exam_question` values ('294','科目1','判断题','太阳是太阳系的中心天体。（ ）','A.是
B.否','A.是','5.0','8','5','2026-03-07 09:14:14','2026-03-07 09:14:14',null);
insert into `subject_exam_question` values ('295','科目1','填空题','计算机中最小的存储单位是______。','','位（bit）','5.0','9','5','2026-03-07 09:14:14','2026-03-07 09:14:14',null);
insert into `subject_exam_question` values ('296','科目1','主观题','请简述互联网对现代生活的影响（不少于100字）。','','互联网极大改变了人们的生活方式，例如：信息获取更便捷（如搜索引擎）、沟通效率提升（如社交软件）、商业模式革新（如电子商务）。同时，它也带来隐私安全等挑战。','15.0','10','5','2026-03-07 09:14:14','2026-03-07 09:14:14',null);
insert into `subject_exam_question` values ('297','科目1','单选题','水的化学式是（ ）。','A. CO2
B. H2O
C. O2
D. NaCl','B. H2O','10.0','2','6','2026-03-07 09:14:14','2026-03-07 09:14:14',null);
insert into `subject_exam_question` values ('298','科目1','单选题','计算机病毒主要通过什么传播？','A. 空气
B. 网络和U盘
C. 声音
D. 光线','B. 网络和U盘','10.0','3','6','2026-03-07 09:14:14','2026-03-07 09:14:14',null);
insert into `subject_exam_question` values ('299','科目1','单选题','以下哪种颜色不属于三原色？','A. 红色
B. 绿色
C. 紫色
D. 蓝色','C. 紫色','10.0','1','6','2026-03-07 09:14:14','2026-03-07 09:14:14',null);
insert into `subject_exam_question` values ('300','科目1','单选题','计算机中负责存储临时数据的部件是（ ）。','A. 硬盘
B. 内存
C. 显卡
D. 电源','B. 内存','10.0','5','6','2026-03-07 09:14:14','2026-03-07 09:14:14',null);
insert into `subject_exam_question` values ('301','科目1','单选题','在Excel中，筛选数据的功能在哪个选项卡？','A. 开始
B. 插入
C. 数据
D. 视图','C. 数据','10.0','4','6','2026-03-07 09:14:14','2026-03-07 09:14:14',null);
insert into `subject_exam_question` values ('302','科目1','多选题','下列哪些是常见的数据存储单位？（ ）','A. GB
B. MHz
C. TB
D. KB','A. GB|C. TB|D. KB','20.0','6','6','2026-03-07 09:14:14','2026-03-07 09:14:14',null);
insert into `subject_exam_question` values ('303','科目1','多选题','以下哪些是搜索引擎？（ ）','A. Google
B. Facebook
C. Bing
D. YouTube','A. Google|C. Bing','20.0','7','6','2026-03-07 09:14:14','2026-03-07 09:14:14',null);
insert into `subject_exam_question` values ('304','科目1','判断题','"云计算"是指通过网络提供计算服务。（ ）','A.是
B.否','A.是','5.0','8','6','2026-03-07 09:14:14','2026-03-07 09:14:14',null);
insert into `subject_exam_question` values ('305','科目1','填空题','在Excel中，求平均值的函数是______。','','AVERAGE（）','5.0','9','6','2026-03-07 09:14:14','2026-03-07 09:14:14',null);
insert into `subject_exam_question` values ('306','科目1','主观题','论述信息技术对现代教育的影响。','','积极：资源丰富（MOOC）、个性化学习（AI测评）
挑战：数字鸿沟、信息过载','15.0','10','6','2026-03-07 09:14:14','2026-03-07 09:14:14',null);
insert into `subject_exam_question` values ('307','科目1','单选题','以下哪种文件格式是视频格式？','A. MP3
B. JPG
C. MP4
D. DOCX','C. MP4','10.0','1','7','2026-03-07 09:14:14','2026-03-07 09:14:14',null);
insert into `subject_exam_question` values ('308','科目1','单选题','计算机中负责存储临时数据的部件是（ ）。','A. 硬盘
B. 内存
C. 显卡
D. 电源','B. 内存','10.0','2','7','2026-03-07 09:14:14','2026-03-07 09:14:14',null);
insert into `subject_exam_question` values ('309','科目1','多选题','以下哪些是搜索引擎？（ ）','A. Google
B. Facebook
C. Bing
D. YouTube','A. Google|C. Bing','20.0','3','7','2026-03-07 09:14:14','2026-03-07 09:14:14',null);
insert into `subject_exam_question` values ('310','科目1','多选题','下列哪些是中国的传统节日？（ ）','A. 春节
B. 圣诞节
C. 中秋节
D. 感恩节','A. 春节|C. 中秋节','20.0','4','7','2026-03-07 09:14:14','2026-03-07 09:14:14',null);
insert into `subject_exam_question` values ('311','科目1','多选题','下列哪些是常见的数据存储单位？（ ）','A. GB
B. MHz
C. TB
D. KB','A. GB|C. TB|D. KB','20.0','5','7','2026-03-07 09:14:14','2026-03-07 09:14:14',null);
insert into `subject_exam_question` values ('312','科目1','判断题','硬盘和内存的作用完全相同。（ ）','A.是
B.否','B.否','5.0','6','7','2026-03-07 09:14:14','2026-03-07 09:14:14',null);
insert into `subject_exam_question` values ('313','科目1','判断题','PDF是一种可编辑的文档格式。（ ）','A.是
B.否','B.否','5.0','7','7','2026-03-07 09:14:14','2026-03-07 09:14:14',null);
insert into `subject_exam_question` values ('314','科目1','填空题','计算机中最小的存储单位是______。','','位（bit）','5.0','8','7','2026-03-07 09:14:14','2026-03-07 09:14:14',null);
insert into `subject_exam_question` values ('315','科目1','填空题','在Excel中，求平均值的函数是______。','','AVERAGE（）','5.0','9','7','2026-03-07 09:14:14','2026-03-07 09:14:14',null);
insert into `subject_exam_question` values ('316','科目1','主观题','论述信息技术对现代教育的影响。','','积极：资源丰富（MOOC）、个性化学习（AI测评）
挑战：数字鸿沟、信息过载','15.0','10','7','2026-03-07 09:14:14','2026-03-07 09:14:14',null);
DROP TABLE IF EXISTS `releasing_notices`;
CREATE TABLE `releasing_notices` (
  `notices_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '通知ID',
  `title` varchar(255) DEFAULT NULL COMMENT '通知标题',
  `type` varchar(64) DEFAULT NULL COMMENT '通知方式',
  `content` varchar(255) DEFAULT NULL COMMENT '通知内容',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`notices_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC COMMENT='通知发布';
DROP TABLE IF EXISTS `progress`;
CREATE TABLE `progress` (
  `progress_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT COMMENT '进度ID',
  `user_id` mediumint(8) DEFAULT NULL COMMENT '用户ID',
  `title` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '标题',
  `source_table` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '来源表',
  `source_field` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '来源字段',
  `source_id` int(11) DEFAULT NULL COMMENT '来源ID',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`progress_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC COMMENT='进度表';
DROP TABLE IF EXISTS `comment`;
CREATE TABLE `comment` (
  `comment_id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '评论ID',
  `user_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '评论人ID',
  `reply_to_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '回复评论ID',
  `content` longtext CHARACTER SET utf8 COLLATE utf8_general_ci COMMENT '内容',
  `nickname` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '昵称',
  `avatar` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '头像地址',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `source_table` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '来源表',
  `source_field` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '来源字段',
  `source_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '来源ID',
  `hidden` tinyint(4) DEFAULT '0' COMMENT '是否隐藏',
  `sticky` tinyint(4) DEFAULT '0' COMMENT '是否置顶',
  PRIMARY KEY (`comment_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='评论';
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
  `user_id` int(8) unsigned NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `state` smallint(1) unsigned NOT NULL DEFAULT '1' COMMENT '账户状态：(1可用|2异常|3已冻结|4已注销)',
  `user_group` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '所在用户组',
  `login_time` timestamp NULL DEFAULT NULL COMMENT '上次登录时间',
  `phone` varchar(11) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '手机号码',
  `phone_state` smallint(1) unsigned NOT NULL DEFAULT '0' COMMENT '手机认证：(0未认证|1审核中|2已认证)',
  `username` varchar(16) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '用户名',
  `nickname` varchar(16) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT '' COMMENT '昵称',
  `password` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '密码',
  `email` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT '' COMMENT '邮箱',
  `email_state` smallint(1) unsigned NOT NULL DEFAULT '0' COMMENT '邮箱认证：(0未认证|1审核中|2已认证)',
  `avatar` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '头像地址',
  `open_id` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '针对获取用户信息字段',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `vip_level` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '会员等级',
  `vip_discount` double(10,2) DEFAULT '0.00' COMMENT '会员折扣',
  `integral` int(11) DEFAULT '0' COMMENT '积分',
  `balance` double(10,2) DEFAULT '0.00' COMMENT '余额',
  `ip` varchar(45) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT 'IPv4/IPv6地址',
  `device_hash` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '设备指纹',
  `emergency_name` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '紧急联系人',
  `emergency_mobile` varchar(32) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '紧急联系电话',
  PRIMARY KEY (`user_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='用户账户';
insert into `user` values ('1','1','管理员','2025-10-09 09:20:03.0',null,'0','admin','admin','bfd59291e825b5f2bbf1eb76569f8fe7','','0','/api/upload/admin_avatar.jpg',null,'2026-03-07 09:14:14',null,'0.0','0','0.0',null,null,null,null);
ALTER TABLE `user` DROP COLUMN balance;
ALTER TABLE `user` DROP COLUMN integral;
ALTER TABLE `user` DROP COLUMN vip_level;
ALTER TABLE `user` DROP COLUMN vip_discount;
ALTER TABLE `user` DROP COLUMN ip;
ALTER TABLE `user` DROP COLUMN device_hash;
ALTER TABLE `user` DROP COLUMN emergency_name;
ALTER TABLE `user` DROP COLUMN emergency_mobile;
UPDATE `user` SET password = 'asd123';
UPDATE user SET avatar = '/api/upload/admin_avatar.jpg';
DROP TABLE IF EXISTS `student_users`;
CREATE TABLE `student_users`(student_users_id int(11) NOT NULL AUTO_INCREMENT COMMENT '学生用户ID',
`student_name` varchar(64) comment '学生姓名',
`student_number` varchar(64) NOT NULL UNIQUE comment '学生学号',
`student_mobile_phone` varchar(16) NOT NULL UNIQUE comment '学生手机',
`examine_state` varchar(16) DEFAULT '已通过' NOT NULL comment '审核状态',
`user_id` int(11) DEFAULT '0' NOT NULL comment '用户ID',
`create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
`create_by` int(11) DEFAULT '1' NOT NULL comment '创建用户ID',
`update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
PRIMARY KEY (student_users_id))ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 comment '学生用户';
insert into `student_users` values (1,'黄伟','S005','13800138004','已通过',2,'2026-03-07 09:14:14',1,'2026-03-07 09:14:14');
insert into user(user_group,username,nickname,password,avatar) values ('学生用户','yonghu1','yonghu1','asd123','/api/upload/default_avatar.jpg');
insert into `student_users` values (2,'张华','S007','13800138011','已通过',3,'2026-03-07 09:14:14',1,'2026-03-07 09:14:14');
insert into user(user_group,username,nickname,password,avatar) values ('学生用户','yonghu2','yonghu2','asd123','/api/upload/default_avatar.jpg');
insert into `student_users` values (3,'郑浩','S010','13800138009','已通过',4,'2026-03-07 09:14:14',1,'2026-03-07 09:14:14');
insert into user(user_group,username,nickname,password,avatar) values ('学生用户','yonghu3','yonghu3','asd123','/api/upload/default_avatar.jpg');

DROP TABLE IF EXISTS `teacher_user`;
CREATE TABLE `teacher_user`(teacher_user_id int(11) NOT NULL AUTO_INCREMENT COMMENT '教师用户ID',
`teachers_name` varchar(64) comment '教师姓名',
`teachers_work_number` varchar(64) NOT NULL UNIQUE comment '教师工号',
`teachers_mobile_phone` varchar(16) NOT NULL UNIQUE comment '教师手机',
`teacher_qualification` varchar(255) comment '教师资质',
`examine_state` varchar(16) DEFAULT '未审核' NOT NULL comment '审核状态',
`user_id` int(11) DEFAULT '0' NOT NULL comment '用户ID',
`create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
`create_by` int(11) DEFAULT '1' NOT NULL comment '创建用户ID',
`update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
PRIMARY KEY (teacher_user_id))ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 comment '教师用户';
insert into `teacher_user` values (1,'赵磊','T002','13611112222','','已通过',5,'2026-03-07 09:14:14',1,'2026-03-07 09:14:14');
insert into user(user_group,username,nickname,password,avatar) values ('教师用户','yonghu4','yonghu4','asd123','/api/upload/default_avatar.jpg');
insert into `teacher_user` values (2,'郑浩','T007','13987654321','','已通过',6,'2026-03-07 09:14:14',1,'2026-03-07 09:14:14');
insert into user(user_group,username,nickname,password,avatar) values ('教师用户','yonghu5','yonghu5','asd123','/api/upload/default_avatar.jpg');
insert into `teacher_user` values (3,'马琳','T012','13755556666','','已通过',7,'2026-03-07 09:14:14',1,'2026-03-07 09:14:14');
insert into user(user_group,username,nickname,password,avatar) values ('教师用户','yonghu6','yonghu6','asd123','/api/upload/default_avatar.jpg');

DROP TABLE IF EXISTS `course_class_nameification`;
CREATE TABLE `course_class_nameification`(course_class_nameification_id int(11) NOT NULL AUTO_INCREMENT COMMENT '课程分类ID',
`course_category` varchar(64) comment '课程类别',
`create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
`create_by` int(11) DEFAULT '1' NOT NULL comment '创建用户ID',
`update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
PRIMARY KEY (course_class_nameification_id))ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 comment '课程分类';
insert into `course_class_nameification` values (1,'职业技能','2026-03-07 09:14:14',1,'2026-03-07 09:14:14');
insert into `course_class_nameification` values (2,'考试认证','2026-03-07 09:14:14',1,'2026-03-07 09:14:14');
insert into `course_class_nameification` values (3,'语言学习','2026-03-07 09:14:14',1,'2026-03-07 09:14:14');
insert into `course_class_nameification` values (4,'中小学教育','2026-03-07 09:14:14',1,'2026-03-07 09:14:14');
insert into `course_class_nameification` values (5,'科学技术','2026-03-07 09:14:14',1,'2026-03-07 09:14:14');
insert into `course_class_nameification` values (6,'人文社科','2026-03-07 09:14:14',1,'2026-03-07 09:14:14');
insert into `course_class_nameification` values (7,'商业管理','2026-03-07 09:14:14',1,'2026-03-07 09:14:14');
insert into `course_class_nameification` values (8,'健康养生','2026-03-07 09:14:14',1,'2026-03-07 09:14:14');
insert into `course_class_nameification` values (9,'音乐艺术','2026-03-07 09:14:14',1,'2026-03-07 09:14:14');
insert into `course_class_nameification` values (10,'生活兴趣','2026-03-07 09:14:14',1,'2026-03-07 09:14:14');
insert into `course_class_nameification` values (11,'设计创意','2026-03-07 09:14:14',1,'2026-03-07 09:14:14');
insert into `course_class_nameification` values (12,'编程开发','2026-03-07 09:14:14',1,'2026-03-07 09:14:14');

DROP TABLE IF EXISTS `course_information`;
CREATE TABLE `course_information`(course_information_id int(11) NOT NULL AUTO_INCREMENT COMMENT '课程信息ID',
`course_number` varchar(64) NOT NULL UNIQUE comment '课程编号',
`course_name` varchar(64) comment '课程名称',
`course_category` varchar(64) comment '课程类别',
`teacher_user` int(11) DEFAULT 0 comment '教师用户',
`teachers_name` varchar(64) comment '教师姓名',
`class_name_time` varchar(64) comment '上课时间',
`difficulty_level` varchar(64) comment '难度级别',
`course_cover` varchar(255) comment '课程封面',
`course_introduction` text comment '课程简介',
`course_specificss` longtext comment '课程详情',
`hits` int(11) DEFAULT 0 NOT NULL comment '点击数',
`praise_len` int(11) DEFAULT 0 NOT NULL comment '点赞数',
`collect_len` int(11) DEFAULT 0 NOT NULL comment '收藏数',
`comment_len` int(11) DEFAULT 0 NOT NULL comment '评论数',
`examine_state` varchar(16) DEFAULT '未审核' NOT NULL comment '审核状态',
`recommend` int(11) DEFAULT '0' NOT NULL comment '智能推荐',
`check_item` longtext comment '检查项',
`course_selection_information_limit_times` int(8) DEFAULT 1 NOT NULL comment '选课限制次数',
`create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
`create_by` int(11) DEFAULT '1' NOT NULL comment '创建用户ID',
`update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
PRIMARY KEY (course_information_id))ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 comment '课程信息';
insert into `course_information` values (1,'EN123','金融投资入门','专业基础课程',0,'赵磊','周三8:50','中级','/api/upload/1816338179100246016.jpg','课程简介1','此处可上传文字、图片、视频、超链接等内容区1',512,611,500,0,'已通过',0,'',1,'2026-03-07 09:14:14',1,'2026-03-07 09:14:14');
insert into `course_information` values (2,'AR335','世界历史概览','研讨班课程',0,'王芳','周二9:30','殿堂','/api/upload/1816338153888284673.jpg','课程简介2','此处可上传文字、图片、视频、超链接等内容区2',729,612,606,0,'已通过',0,'',1,'2026-03-07 09:14:14',1,'2026-03-07 09:14:14');
insert into `course_information` values (3,'GE150','微观经济学原理','专业核心课程',0,'刘洋','周日15:45','基础','/api/upload/1816338127933931521.jpg','课程简介3','此处可上传文字、图片、视频、超链接等内容区3',746,960,675,0,'已通过',0,'',1,'2026-03-07 09:14:14',1,'2026-03-07 09:14:14');
insert into `course_information` values (4,'PS520','公共演讲技巧','专业选修课程',0,'孙丽','周三10:15','专家','/api/upload/1816338104672321537.jpg','课程简介4','此处可上传文字、图片、视频、超链接等内容区4',547,68,321,0,'已通过',0,'',1,'2026-03-07 09:14:14',1,'2026-03-07 09:14:14');
insert into `course_information` values (5,'CH301','环境科学导论','跨学科综合课程',0,'朱涛','周六9:00','传奇','/api/upload/1816337971155042305.jpg','课程简介5','此处可上传文字、图片、视频、超链接等内容区5',260,340,503,0,'已通过',0,'',1,'2026-03-07 09:14:14',1,'2026-03-07 09:14:14');
insert into `course_information` values (6,'ST610','数据结构与算法','公共必修课程',0,'陈静','周五19:00','初级','/api/upload/1816338010740883456.jpg','课程简介6','此处可上传文字、图片、视频、超链接等内容区6',209,384,40,0,'已通过',0,'',1,'2026-03-07 09:14:14',1,'2026-03-07 09:14:14');
insert into `course_information` values (7,'HI450','基础心理学','在线开放课程',0,'马琳','周二15:00','宗师','/api/upload/1868941158533562368.jpg','课程简介7','此处可上传文字、图片、视频、超链接等内容区7',10,528,986,0,'已通过',0,'',1,'2026-03-07 09:14:14',1,'2026-03-07 09:14:14');
insert into `course_information` values (8,'MA205','数字艺术设计','实验实践课程',0,'郑浩','周四14:00','高级','/api/upload/1868941062601441280.jpg','课程简介8','此处可上传文字、图片、视频、超链接等内容区8',554,241,337,0,'已通过',0,'',1,'2026-03-07 09:14:14',1,'2026-03-07 09:14:14');
insert into `course_information` values (9,'EC401','跨文化沟通','国际学分课程',0,'吴强','周四11:30','进阶','/api/upload/1868941110714302465.jpg','课程简介9','此处可上传文字、图片、视频、超链接等内容区9',954,516,909,0,'已通过',0,'',1,'2026-03-07 09:14:14',1,'2026-03-07 09:14:14');
insert into `course_information` values (10,'BI207','生物化学基础','创新创业课程',0,'周敏','周五16:20','大师','/api/upload/1816337989677088768.jpg','课程简介10','此处可上传文字、图片、视频、超链接等内容区10',576,184,276,0,'已通过',0,'',1,'2026-03-07 09:14:14',1,'2026-03-07 09:14:14');
insert into `course_information` values (11,'PH110','Python编程基础','项目制课程',0,'李娜','周一13:10','精通','/api/upload/1816338063287123969.jpg','课程简介11','此处可上传文字、图片、视频、超链接等内容区11',457,399,486,0,'已通过',0,'',1,'2026-03-07 09:14:14',1,'2026-03-07 09:14:14');
insert into `course_information` values (12,'CS101','创意写作入门','通识教育课程',0,'张伟','周一8:00','入门','/api/upload/1816337949390798849.jpg','课程简介12','此处可上传文字、图片、视频、超链接等内容区12',947,601,422,0,'已通过',0,'',1,'2026-03-07 09:14:14',1,'2026-03-07 09:14:14');

DROP TABLE IF EXISTS `course_selection_information`;
CREATE TABLE `course_selection_information`(course_selection_information_id int(11) NOT NULL AUTO_INCREMENT COMMENT '选课信息ID',
`course_number` varchar(64) comment '课程编号',
`course_name` varchar(64) comment '课程名称',
`course_category` varchar(64) comment '课程类别',
`teacher_user` int(11) DEFAULT 0 comment '教师用户',
`teachers_name` varchar(64) comment '教师姓名',
`student_users` int(11) DEFAULT 0 comment '学生用户',
`student_name` varchar(64) comment '学生姓名',
`number_of_elective_courses` varchar(64) NOT NULL comment '选课人数',
`course_selection_description` text comment '选课说明',
`examine_state` varchar(16) DEFAULT '未审核' NOT NULL comment '审核状态',
`examine_reply` varchar(255) DEFAULT '' comment '审核回复',
`lecture_record_limit_times` int(8) DEFAULT 0 NOT NULL comment '授课限制次数',
`teaching_resources_limit_times` int(8) DEFAULT 0 NOT NULL comment '教学资源限制次数',
`create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
`create_by` int(11) DEFAULT '1' NOT NULL comment '创建用户ID',
`update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
PRIMARY KEY (course_selection_information_id))ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 comment '选课信息';
insert into `course_selection_information` values (1,'CH301','基础心理学','国际学分课程',0,'孙丽',0,'陈静','选课人数1','选课说明1','已通过','',0,0,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `course_selection_information` values (2,'MA205','跨文化沟通','实验实践课程',0,'朱涛',0,'郑浩','选课人数2','选课说明2','已通过','',0,0,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `course_selection_information` values (3,'PS520','公共演讲技巧','项目制课程',0,'王芳',0,'张华','选课人数3','选课说明3','已通过','',0,0,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `course_selection_information` values (4,'ST610','生物化学基础','跨学科综合课程',0,'吴强',0,'孙悦','选课人数4','选课说明4','已通过','',0,0,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `course_selection_information` values (5,'GE150','数据结构与算法','专业基础课程',0,'陈静',0,'黄伟','选课人数5','选课说明5','已通过','',0,0,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `course_selection_information` values (6,'BI207','金融投资入门','研讨班课程',0,'李娜',0,'周敏','选课人数6','选课说明6','已通过','',0,0,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `course_selection_information` values (7,'EN123','Python编程基础','在线开放课程',0,'郑浩',0,'王芳','选课人数7','选课说明7','已通过','',0,0,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `course_selection_information` values (8,'PH110','微观经济学原理','专业选修课程',0,'刘洋',0,'吴磊','选课人数8','选课说明8','已通过','',0,0,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `course_selection_information` values (9,'EC401','世界历史概览','公共必修课程',0,'马琳',0,'刘洋','选课人数9','选课说明9','已通过','',0,0,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `course_selection_information` values (10,'HI450','数字艺术设计','创新创业课程',0,'周敏',0,'林娜','选课人数10','选课说明10','已通过','',0,0,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `course_selection_information` values (11,'AR335','环境科学导论','专业核心课程',0,'赵磊',0,'赵强','选课人数11','选课说明11','已通过','',0,0,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `course_selection_information` values (12,'CS101','创意写作入门','通识教育课程',0,'张伟',0,'李明','选课人数12','选课说明12','已通过','',0,0,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');

DROP TABLE IF EXISTS `lecture_record`;
CREATE TABLE `lecture_record`(lecture_record_id int(11) NOT NULL AUTO_INCREMENT COMMENT '授课记录ID',
`course_number` varchar(64) comment '课程编号',
`course_name` varchar(64) comment '课程名称',
`course_category` varchar(64) comment '课程类别',
`teacher_user` int(11) DEFAULT 0 comment '教师用户',
`teachers_name` varchar(64) comment '教师姓名',
`student_users` int(11) DEFAULT 0 comment '学生用户',
`student_name` varchar(64) comment '学生姓名',
`lecture_title` varchar(64) comment '授课标题',
`lecture_time` datetime comment '授课时间',
`teaching_content` text comment '授课内容',
`lecture_documents` varchar(255) comment '授课文件',
`learning_behavior_limit_times` int(8) DEFAULT 0 NOT NULL comment '学习打卡限制次数',
`student_evaluation_limit_times` int(8) DEFAULT 1 NOT NULL comment '评价限制次数',
`course_work_limit_times` int(8) DEFAULT 0 NOT NULL comment '布置作业限制次数',
`create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
`create_by` int(11) DEFAULT '1' NOT NULL comment '创建用户ID',
`update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
PRIMARY KEY (lecture_record_id))ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 comment '授课记录';
insert into `lecture_record` values (1,'CH301','基础心理学','研讨班课程',0,'孙丽',0,'郑浩','数据分析基础：Excel与可视化技巧','2026-03-07 09:14:15','授课内容1','',0,1,0,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `lecture_record` values (2,'BI207','环境科学导论','实验实践课程',0,'陈静',0,'刘洋','心理健康维护：压力管理与情绪调节','2026-03-07 09:14:15','授课内容2','',0,1,0,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `lecture_record` values (3,'EC401','Python编程基础','国际学分课程',0,'朱涛',0,'赵强','跨文化沟通：全球化背景下的交流策略','2026-03-07 09:14:15','授课内容3','',0,1,0,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `lecture_record` values (4,'EN123','公共演讲技巧','专业选修课程',0,'刘洋',0,'陈静','金融基础知识：理财与投资入门','2026-03-07 09:14:15','授课内容4','',0,1,0,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `lecture_record` values (5,'AR335','金融投资入门','创新创业课程',0,'王芳',0,'吴磊','创新思维训练：突破常规的思考方法','2026-03-07 09:14:15','授课内容5','',0,1,0,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `lecture_record` values (6,'MA205','微观经济学原理','专业核心课程',0,'周敏',0,'黄伟','高效时间管理：提升工作与生活效率','2026-03-07 09:14:15','授课内容6','',0,1,0,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `lecture_record` values (7,'PH110','世界历史概览','跨学科综合课程',0,'郑浩',0,'张华','Python编程入门：从零到一','2026-03-07 09:14:15','授课内容7','',0,1,0,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `lecture_record` values (8,'ST610','跨文化沟通','在线开放课程',0,'赵磊',0,'王芳','人工智能导论：理解AI的核心概念','2026-03-07 09:14:15','授课内容8','',0,1,0,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `lecture_record` values (9,'GE150','数据结构与算法','专业基础课程',0,'马琳',0,'孙悦','团队协作与领导力：打造高效团队','2026-03-07 09:14:15','授课内容9','',0,1,0,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `lecture_record` values (10,'HI450','生物化学基础','公共必修课程',0,'吴强',0,'林娜','项目管理实战：从规划到执行','2026-03-07 09:14:15','授课内容10','',0,1,0,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `lecture_record` values (11,'PS520','数字艺术设计','项目制课程',0,'李娜',0,'周敏','公共演讲艺术：自信表达的秘诀','2026-03-07 09:14:15','授课内容11','',0,1,0,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `lecture_record` values (12,'CS101','创意写作入门','通识教育课程',0,'张伟',0,'李明','高效沟通技巧：职场表达的艺术','2026-03-07 09:14:15','授课内容12','',0,1,0,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');

DROP TABLE IF EXISTS `learning_behavior`;
CREATE TABLE `learning_behavior`(learning_behavior_id int(11) NOT NULL AUTO_INCREMENT COMMENT '学习行为ID',
`course_number` varchar(64) comment '课程编号',
`course_name` varchar(64) comment '课程名称',
`course_category` varchar(64) comment '课程类别',
`teacher_user` int(11) DEFAULT 0 comment '教师用户',
`teachers_name` varchar(64) comment '教师姓名',
`student_users` int(11) DEFAULT 0 comment '学生用户',
`student_name` varchar(64) comment '学生姓名',
`study_date` date comment '学习日期',
`learning_duration` double(8,2) DEFAULT 0 comment '学习时长',
`learning_period` varchar(64) comment '学习时段',
`watch_progress` varchar(64) comment '观看进度',
`learning_days` double(8,2) DEFAULT 0 comment '学习天数',
`study_habit` varchar(64) comment '学习习惯',
`learn_to_punch_in` text comment '学习打卡',
`learning_report` varchar(255) comment '学习报告',
`vuser_ideo_completion_rate` double(8,2) DEFAULT 0 comment '视频完成率',
`create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
`create_by` int(11) DEFAULT '1' NOT NULL comment '创建用户ID',
`update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
PRIMARY KEY (learning_behavior_id))ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 comment '学习行为';
insert into `learning_behavior` values (1,'ST610','环境科学导论','跨学科综合课程',0,'周敏',0,'周敏','2026-03-07',1,'3:00-4:30','73%',1,'环境管理','学习打卡1','',1,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `learning_behavior` values (2,'EC401','生物化学基础','公共必修课程',0,'李娜',0,'黄伟','2026-03-07',2,'23:00-0:30','8%',2,'思维导图','学习打卡2','',2,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `learning_behavior` values (3,'PS520','世界历史概览','研讨班课程',0,'吴强',0,'王芳','2026-03-07',3,'8:00-9:30','15%',3,'错题整理','学习打卡3','',3,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `learning_behavior` values (4,'CH301','数字艺术设计','实验实践课程',0,'郑浩',0,'刘洋','2026-03-07',4,'21:00-22:30','58%',4,'分散学习','学习打卡4','',4,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `learning_behavior` values (5,'MA205','跨文化沟通','专业基础课程',0,'朱涛',0,'林娜','2026-03-07',5,'17:00-18:30','42%',5,'主动提问','学习打卡5','',5,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `learning_behavior` values (6,'HI450','数据结构与算法','专业选修课程',0,'马琳',0,'吴磊','2026-03-07',6,'1:00-2:30','85%',6,'限时练习','学习打卡6','',6,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `learning_behavior` values (7,'AR335','公共演讲技巧','在线开放课程',0,'刘洋',0,'赵强','2026-03-07',7,'19:00-20:30','92%',7,'定期自测','学习打卡7','',7,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `learning_behavior` values (8,'EN123','Python编程基础','专业核心课程',0,'陈静',0,'孙悦','2026-03-07',8,'13:00-14:30','30%',8,'健康作息','学习打卡8','',8,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `learning_behavior` values (9,'BI207','微观经济学原理','国际学分课程',0,'孙丽',0,'张华','2026-03-07',9,'10:00-11:30','65%',9,'深度阅读','学习打卡9','',9,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `learning_behavior` values (10,'GE150','基础心理学','项目制课程',0,'王芳',0,'陈静','2026-03-07',10,'15:00-16:30','23%',10,'目标分解','学习打卡10','',10,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `learning_behavior` values (11,'PH110','金融投资入门','创新创业课程',0,'赵磊',0,'郑浩','2026-03-07',11,'5:00-6:30','50%',11,'教学相长','学习打卡11','',11,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `learning_behavior` values (12,'CS101','创意写作入门','通识教育课程',0,'张伟',0,'李明','2026-03-07',12,'6:00-7:30','0%',12,'定时复习','学习打卡12','',12,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');

DROP TABLE IF EXISTS `student_evaluation`;
CREATE TABLE `student_evaluation`(student_evaluation_id int(11) NOT NULL AUTO_INCREMENT COMMENT '学生评价ID',
`course_number` varchar(64) comment '课程编号',
`course_name` varchar(64) comment '课程名称',
`course_category` varchar(64) comment '课程类别',
`teacher_user` int(11) DEFAULT 0 comment '教师用户',
`teachers_name` varchar(64) comment '教师姓名',
`student_users` int(11) DEFAULT 0 comment '学生用户',
`student_name` varchar(64) comment '学生姓名',
`lecture_title` varchar(64) comment '授课标题',
`evaluation_grade` varchar(64) comment '评价等级',
`evaluation_content` text comment '评价内容',
`create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
`create_by` int(11) DEFAULT '1' NOT NULL comment '创建用户ID',
`update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
PRIMARY KEY (student_evaluation_id))ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 comment '学生评价';
insert into `student_evaluation` values (1,'EC401','生物化学基础','公共必修课程',0,'周敏',0,'孙悦','用户体验设计原理','评价等级1','评价内容1','2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `student_evaluation` values (2,'HI450','跨文化沟通','专业核心课程',0,'孙丽',0,'黄伟','短视频创作与运营实战','评价等级2','评价内容2','2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `student_evaluation` values (3,'GE150','环境科学导论','实验实践课程',0,'郑浩',0,'郑浩','人工智能基础与应用','评价等级3','评价内容3','2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `student_evaluation` values (4,'ST610','金融投资入门','创新创业课程',0,'刘洋',0,'林娜','数字营销策略解析','评价等级4','评价内容4','2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `student_evaluation` values (5,'CH301','基础心理学','跨学科综合课程',0,'朱涛',0,'陈静','商务英语与跨文化交流','评价等级5','评价内容5','2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `student_evaluation` values (6,'BI207','世界历史概览','专业选修课程',0,'马琳',0,'吴磊','心理健康与压力管理','评价等级6','评价内容6','2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `student_evaluation` values (7,'AR335','微观经济学原理','项目制课程',0,'陈静',0,'周敏','Python数据分析入门','评价等级7','评价内容7','2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `student_evaluation` values (8,'EN123','数据结构与算法','专业基础课程',0,'李娜',0,'赵强','创新思维与问题解决','评价等级8','评价内容8','2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `student_evaluation` values (9,'PS520','数字艺术设计','国际学分课程',0,'王芳',0,'张华','金融理财与风险控制','评价等级9','评价内容9','2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `student_evaluation` values (10,'PH110','公共演讲技巧','研讨班课程',0,'赵磊',0,'王芳','项目管理实战指南','评价等级10','评价内容10','2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `student_evaluation` values (11,'MA205','Python编程基础','在线开放课程',0,'吴强',0,'刘洋','领导力发展与团队建设','评价等级11','评价内容11','2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `student_evaluation` values (12,'CS101','创意写作入门','通识教育课程',0,'张伟',0,'李明','高效沟通技巧','评价等级12','评价内容12','2026-03-07 09:14:15',1,'2026-03-07 09:14:15');

DROP TABLE IF EXISTS `teaching_resources`;
CREATE TABLE `teaching_resources`(teaching_resources_id int(11) NOT NULL AUTO_INCREMENT COMMENT '教学资源ID',
`course_number` varchar(64) comment '课程编号',
`course_name` varchar(64) comment '课程名称',
`course_category` varchar(64) comment '课程类别',
`teacher_user` int(11) DEFAULT 0 comment '教师用户',
`teachers_name` varchar(64) comment '教师姓名',
`student_users` int(11) DEFAULT 0 comment '学生用户',
`student_name` varchar(64) comment '学生姓名',
`resource_title` varchar(64) comment '资源标题',
`resource_category` varchar(64) comment '资源类别',
`resource_content` text comment '资源内容',
`resource_file` varchar(255) comment '资源文件',
`create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
`create_by` int(11) DEFAULT '1' NOT NULL comment '创建用户ID',
`update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
PRIMARY KEY (teaching_resources_id))ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 comment '教学资源';
insert into `teaching_resources` values (1,'PH110','公共演讲技巧','专业选修课程',0,'刘洋',0,'郑浩','《英语口语突破：情景对话与实战演练》','资源类别1','资源内容1','','2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `teaching_resources` values (2,'HI450','生物化学基础','跨学科综合课程',0,'陈静',0,'孙悦','《数学思维训练：逻辑推理与问题解决》','资源类别2','资源内容2','','2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `teaching_resources` values (3,'MA205','环境科学导论','专业核心课程',0,'朱涛',0,'黄伟','《物理原理探究：实验验证与现象解析》','资源类别3','资源内容3','','2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `teaching_resources` values (4,'BI207','微观经济学原理','国际学分课程',0,'赵磊',0,'赵强','《编程入门：Python基础与实践项目》','资源类别4','资源内容4','','2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `teaching_resources` values (5,'CH301','Python编程基础','专业基础课程',0,'李娜',0,'王芳','《历史人物深度解读：影响时代的关键选择》','资源类别5','资源内容5','','2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `teaching_resources` values (6,'EN123','数字艺术设计','公共必修课程',0,'王芳',0,'刘洋','《心理健康教育：情绪管理与压力应对》','资源类别6','资源内容6','','2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `teaching_resources` values (7,'ST610','金融投资入门','创新创业课程',0,'郑浩',0,'陈静','《趣味化学实验：生活中的科学探索》','资源类别7','资源内容7','','2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `teaching_resources` values (8,'PS520','基础心理学','研讨班课程',0,'孙丽',0,'张华','《地理探索：世界自然奇观与人文景观》','资源类别8','资源内容8','','2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `teaching_resources` values (9,'GE150','数据结构与算法','实验实践课程',0,'吴强',0,'吴磊','《生物多样性保护：生态系统与物种保育》','资源类别9','资源内容9','','2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `teaching_resources` values (10,'AR335','跨文化沟通','项目制课程',0,'周敏',0,'林娜','《艺术鉴赏入门：从古典到现代的风格演变》','资源类别10','资源内容10','','2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `teaching_resources` values (11,'EC401','世界历史概览','在线开放课程',0,'马琳',0,'周敏','《写作技巧提升：从构思到表达的完整指南》','资源类别11','资源内容11','','2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `teaching_resources` values (12,'CS101','创意写作入门','通识教育课程',0,'张伟',0,'李明','《高效课堂：互动教学策略全解析》','资源类别12','资源内容12','','2026-03-07 09:14:15',1,'2026-03-07 09:14:15');

DROP TABLE IF EXISTS `course_work`;
CREATE TABLE `course_work`(course_work_id int(11) NOT NULL AUTO_INCREMENT COMMENT '课程作业ID',
`course_number` varchar(64) comment '课程编号',
`course_name` varchar(64) comment '课程名称',
`course_category` varchar(64) comment '课程类别',
`teacher_user` int(11) DEFAULT 0 comment '教师用户',
`teachers_name` varchar(64) comment '教师姓名',
`student_users` int(11) DEFAULT 0 comment '学生用户',
`student_name` varchar(64) comment '学生姓名',
`arrangement_no` varchar(64) comment '布置编号',
`job_title` varchar(64) comment '作业标题',
`deadline_for_submission` date comment '提交期限',
`job_requirements` text comment '作业要求',
`scoring_criteria` text comment '评分标准',
`job_submission_rate` double(8,2) DEFAULT 0 comment '作业提交率',
`student_homework_limit_times` int(8) DEFAULT 1 NOT NULL comment '提交作业限制次数',
`create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
`create_by` int(11) DEFAULT '1' NOT NULL comment '创建用户ID',
`update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
PRIMARY KEY (course_work_id))ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 comment '课程作业';
insert into `course_work` values (1,'CH301','金融投资入门','创新创业课程',0,'陈静',0,'吴磊','H8','《短视频平台对流行文化传播的作用研究》','2026-03-07','作业要求1','评分标准1',1,1,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `course_work` values (2,'AR335','生物化学基础','专业核心课程',0,'孙丽',0,'林娜','E5','《区块链技术在金融领域的应用与挑战》','2026-03-07','作业要求2','评分标准2',2,1,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `course_work` values (3,'HI450','基础心理学','专业基础课程',0,'周敏',0,'黄伟','L12','《全球气候变化政策比较研究》','2026-03-07','作业要求3','评分标准3',3,1,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `course_work` values (4,'ST610','Python编程基础','跨学科综合课程',0,'朱涛',0,'刘洋','F6','《企业数字化转型中的风险管理策略》','2026-03-07','作业要求4','评分标准4',4,1,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `course_work` values (5,'EC401','世界历史概览','公共必修课程',0,'王芳',0,'郑浩','J10','《文艺复兴时期艺术与科学的关系探讨》','2026-03-07','作业要求5','评分标准5',5,1,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `course_work` values (6,'GE150','数字艺术设计','项目制课程',0,'李娜',0,'陈静','C3','《跨文化交际中的非语言沟通差异研究》','2026-03-07','作业要求6','评分标准6',6,1,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `course_work` values (7,'PH110','环境科学导论','国际学分课程',0,'郑浩',0,'孙悦','I9','《 CRISPR基因编辑技术的伦理与法律边界》','2026-03-07','作业要求7','评分标准7',7,1,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `course_work` values (8,'BI207','微观经济学原理','专业选修课程',0,'马琳',0,'张华','G7','《唐诗中的自然意象与文化内涵》','2026-03-07','作业要求8','评分标准8',8,1,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `course_work` values (9,'EN123','公共演讲技巧','研讨班课程',0,'吴强',0,'赵强','B2','《乡村振兴背景下农村电商发展模式分析》','2026-03-07','作业要求9','评分标准9',9,1,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `course_work` values (10,'PS520','跨文化沟通','在线开放课程',0,'刘洋',0,'周敏','K11','《城市垃圾分类政策实施效果评估》','2026-03-07','作业要求10','评分标准10',10,1,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `course_work` values (11,'MA205','数据结构与算法','实验实践课程',0,'赵磊',0,'王芳','D4','《社交媒体对青少年心理健康的影响分析》','2026-03-07','作业要求11','评分标准11',11,1,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');
insert into `course_work` values (12,'CS101','创意写作入门','通识教育课程',0,'张伟',0,'李明','A1','《人工智能伦理问题研究》','2026-03-07','作业要求12','评分标准12',12,1,'2026-03-07 09:14:15',1,'2026-03-07 09:14:15');

DROP TABLE IF EXISTS `student_homework`;
CREATE TABLE `student_homework`(student_homework_id int(11) NOT NULL AUTO_INCREMENT COMMENT '学生作业ID',
`course_number` varchar(64) comment '课程编号',
`course_name` varchar(64) comment '课程名称',
`course_category` varchar(64) comment '课程类别',
`teacher_user` int(11) DEFAULT 0 comment '教师用户',
`teachers_name` varchar(64) comment '教师姓名',
`student_users` int(11) DEFAULT 0 comment '学生用户',
`student_name` varchar(64) comment '学生姓名',
`arrangement_no` varchar(64) comment '布置编号',
`job_title` varchar(64) comment '作业标题',
`date_of_submission` date comment '提交日期',
`job_file` varchar(255) comment '作业文件',
`teacher_rating` double(8,2) DEFAULT 0 comment '教师评分',
`feedback_comments` text comment '反馈评语',
`create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
`create_by` int(11) DEFAULT '1' NOT NULL comment '创建用户ID',
`update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
PRIMARY KEY (student_homework_id))ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 comment '学生作业';
insert into `student_homework` values (1,'AR335','基础心理学','专业核心课程',0,'吴强',0,'张华','C3','《乡村振兴背景下农村电商发展模式分析》','2026-03-07','',1,'反馈评语1','2026-03-07 09:14:16',1,'2026-03-07 09:14:16');
insert into `student_homework` values (2,'PS520','环境科学导论','跨学科综合课程',0,'赵磊',0,'孙悦','H8','《 CRISPR基因编辑技术的伦理与法律边界》','2026-03-07','',2,'反馈评语2','2026-03-07 09:14:16',1,'2026-03-07 09:14:16');
insert into `student_homework` values (3,'ST610','金融投资入门','研讨班课程',0,'刘洋',0,'王芳','E5','《全球气候变化政策比较研究》','2026-03-07','',3,'反馈评语3','2026-03-07 09:14:16',1,'2026-03-07 09:14:16');
insert into `student_homework` values (4,'PH110','公共演讲技巧','公共必修课程',0,'周敏',0,'周敏','F6','《区块链技术在金融领域的应用与挑战》','2026-03-07','',4,'反馈评语4','2026-03-07 09:14:16',1,'2026-03-07 09:14:16');
insert into `student_homework` values (5,'CH301','Python编程基础','在线开放课程',0,'王芳',0,'林娜','G7','《文艺复兴时期艺术与科学的关系探讨》','2026-03-07','',5,'反馈评语5','2026-03-07 09:14:16',1,'2026-03-07 09:14:16');
insert into `student_homework` values (6,'MA205','世界历史概览','专业基础课程',0,'陈静',0,'刘洋','K11','《城市垃圾分类政策实施效果评估》','2026-03-07','',6,'反馈评语6','2026-03-07 09:14:16',1,'2026-03-07 09:14:16');
insert into `student_homework` values (7,'BI207','数据结构与算法','专业选修课程',0,'马琳',0,'郑浩','D4','《唐诗中的自然意象与文化内涵》','2026-03-07','',7,'反馈评语7','2026-03-07 09:14:16',1,'2026-03-07 09:14:16');
insert into `student_homework` values (8,'HI450','生物化学基础','实验实践课程',0,'郑浩',0,'陈静','I9','《短视频平台对流行文化传播的作用研究》','2026-03-07','',8,'反馈评语8','2026-03-07 09:14:16',1,'2026-03-07 09:14:16');
insert into `student_homework` values (9,'GE150','跨文化沟通','项目制课程',0,'李娜',0,'吴磊','L12','《社交媒体对青少年心理健康的影响分析》','2026-03-07','',9,'反馈评语9','2026-03-07 09:14:16',1,'2026-03-07 09:14:16');
insert into `student_homework` values (10,'EN123','数字艺术设计','国际学分课程',0,'孙丽',0,'赵强','J10','《跨文化交际中的非语言沟通差异研究》','2026-03-07','',10,'反馈评语10','2026-03-07 09:14:16',1,'2026-03-07 09:14:16');
insert into `student_homework` values (11,'EC401','微观经济学原理','创新创业课程',0,'朱涛',0,'黄伟','B2','《企业数字化转型中的风险管理策略》','2026-03-07','',11,'反馈评语11','2026-03-07 09:14:16',1,'2026-03-07 09:14:16');
insert into `student_homework` values (12,'CS101','创意写作入门','通识教育课程',0,'张伟',0,'李明','A1','《人工智能伦理问题研究》','2026-03-07','',12,'反馈评语12','2026-03-07 09:14:16',1,'2026-03-07 09:14:16');

ALTER TABLE `course_selection_information` ADD COLUMN extra text comment '额外信息', ADD COLUMN source_table varchar(255) comment '来源表', ADD COLUMN source_id int(10) DEFAULT 0 comment '来源ID', ADD COLUMN source_user_id int(10) DEFAULT 0 comment '来源用户';
ALTER TABLE `student_evaluation` ADD COLUMN extra text comment '额外信息', ADD COLUMN source_table varchar(255) comment '来源表', ADD COLUMN source_id int(10) DEFAULT 0 comment '来源ID', ADD COLUMN source_user_id int(10) DEFAULT 0 comment '来源用户';
ALTER TABLE `course_work` ADD COLUMN extra text comment '额外信息', ADD COLUMN source_table varchar(255) comment '来源表', ADD COLUMN source_id int(10) DEFAULT 0 comment '来源ID', ADD COLUMN source_user_id int(10) DEFAULT 0 comment '来源用户';
ALTER TABLE `lecture_record` ADD COLUMN extra text comment '额外信息', ADD COLUMN source_table varchar(255) comment '来源表', ADD COLUMN source_id int(10) DEFAULT 0 comment '来源ID', ADD COLUMN source_user_id int(10) DEFAULT 0 comment '来源用户';
ALTER TABLE `teaching_resources` ADD COLUMN extra text comment '额外信息', ADD COLUMN source_table varchar(255) comment '来源表', ADD COLUMN source_id int(10) DEFAULT 0 comment '来源ID', ADD COLUMN source_user_id int(10) DEFAULT 0 comment '来源用户';
ALTER TABLE `learning_behavior` ADD COLUMN extra text comment '额外信息', ADD COLUMN source_table varchar(255) comment '来源表', ADD COLUMN source_id int(10) DEFAULT 0 comment '来源ID', ADD COLUMN source_user_id int(10) DEFAULT 0 comment '来源用户';
ALTER TABLE `student_homework` ADD COLUMN extra text comment '额外信息', ADD COLUMN source_table varchar(255) comment '来源表', ADD COLUMN source_id int(10) DEFAULT 0 comment '来源ID', ADD COLUMN source_user_id int(10) DEFAULT 0 comment '来源用户';
insert into `auth` values ('1','管理员','学生用户','student_users','学生用户','/student_users/table','','0','','_blank','1','1','1','1','student_name,student_number,student_mobile_phone','student_name,student_number,student_mobile_phone','student_name,student_number,student_mobile_phone',null,'0','{"import_db":true}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('2','管理员','学生用户','student_users','用户详情','/student_users/view','','0','','_blank','1','1','1','1','student_name,student_number,student_mobile_phone','student_name,student_number,student_mobile_phone','student_name,student_number,student_mobile_phone',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('3','管理员','教师用户','teacher_user','教师用户','/teacher_user/table','','0','','_blank','1','1','1','1','teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification','teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification','teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification',null,'0','{"examine":true}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('4','管理员','教师用户','teacher_user','用户详情','/teacher_user/view','','0','','_blank','1','1','1','1','teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification','teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification','teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('5','管理员','课程分类','course_class_nameification','课程分类','/course_class_nameification/table','','0','','_blank','1','1','1','1','course_category','course_category','course_category',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('6','管理员','课程分类','course_class_nameification','分类详情','/course_class_nameification/view','','0','','_blank','1','1','1','1','course_category','course_category','course_category',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('7','管理员','课程信息','course_information','课程信息','/course_information/table','','0','','_blank','1','1','1','1','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss',null,'0','{"examine":true,"can_show_comment":true}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('8','管理员','课程信息','course_information','信息详情','/course_information/view','','0','','_blank','1','1','1','1','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss',null,'0','{"can_limits":true}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('9','管理员','课程信息','course_information','课程信息','/course_information/list','','0','top','_blank','1','1','1','1','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('10','管理员','课程信息','course_information','信息详情','/course_information/details','','0','','_blank','1','1','1','1','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss',null,'0','{"can_comment":true,"can_show_comment":true}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('11','管理员','选课信息','course_selection_information','选课信息','/course_selection_information/table','','0','','_blank','1','1','1','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description',null,'0','{"examine":true}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('12','管理员','选课信息','course_selection_information','信息详情','/course_selection_information/view','','0','','_blank','1','1','1','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('13','管理员','选课信息','course_selection_information','选课信息','/course_selection_information/edit','','0','','_blank','1','1','1','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('14','管理员','授课记录','lecture_record','授课记录','/lecture_record/table','','0','','_blank','1','1','1','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('15','管理员','授课记录','lecture_record','记录详情','/lecture_record/view','','0','','_blank','1','1','1','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents',null,'0','{"can_limits":true}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('16','管理员','学习行为','learning_behavior','学习行为','/learning_behavior/table','','0','','_blank','0','0','0','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate',null,'0','{"figure":false}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('17','管理员','学习行为','learning_behavior','行为详情','/learning_behavior/view','','0','','_blank','0','0','0','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('18','管理员','学生评价','student_evaluation','学生评价','/student_evaluation/table','','0','','_blank','1','1','1','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('19','管理员','学生评价','student_evaluation','评价详情','/student_evaluation/view','','0','','_blank','1','1','1','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('20','管理员','教学资源','teaching_resources','教学资源','/teaching_resources/table','','0','','_blank','1','1','1','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('21','管理员','教学资源','teaching_resources','资源详情','/teaching_resources/view','','0','','_blank','1','1','1','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('22','管理员','课程作业','course_work','课程作业','/course_work/table','','0','','_blank','1','1','1','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate',null,'0','{"figure":true}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('23','管理员','课程作业','course_work','作业详情','/course_work/view','','0','','_blank','1','1','1','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate',null,'0','{"can_limits":true}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('24','管理员','学生作业','student_homework','学生作业','/student_homework/table','','0','','_blank','0','0','0','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file,teacher_rating,feedback_comments','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file,teacher_rating,feedback_comments','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file,teacher_rating,feedback_comments',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('25','管理员','学生作业','student_homework','作业详情','/student_homework/view','','0','','_blank','0','0','0','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file,teacher_rating,feedback_comments','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file,teacher_rating,feedback_comments','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file,teacher_rating,feedback_comments',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('26','管理员','科目管理','subject','科目列表','/subject/table','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('27','管理员','科目管理','subject','科目详情','/subject/view','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('28','管理员','题库管理','exam_question_database','题库列表','/exam_question_database/table','','0','','_blank','1','1','1','1','','','',null,'0','{"export_db":true,"import_db":true}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('29','管理员','题库管理','exam_question_database','题库详情','/exam_question_database/view','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('30','管理员','在线测试','subject_exam','在线测试','/subject_exam/table','','0','','_blank','1','1','1','1','','','',null,'0','{"subject_exam":true,"figure":true,"teacher":true,"answers":true,"give_score":true}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('31','管理员','在线测试','subject_exam','测试详情','/subject_exam/view','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('32','管理员','在线测试','subject_exam','在线测试','/subject_exam/list','','0','','_blank','1','1','1','1','','','',null,'0','{"answers":true}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('33','管理员','在线测试','subject_exam','测试详情','/subject_exam/details','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('34','管理员','错题管理','user_answer_wrong','错题列表','/user_answer_wrong/table','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('35','管理员','错题管理','user_answer_wrong','错题详情','/user_answer_wrong/view','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('36','管理员','新闻资讯','article','新闻资讯','/article/table','','0','','_blank','1','1','1','1','','','',null,'0','{"print":true,"export_db":true,"import_db":true}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('37','管理员','新闻资讯','article','资讯详情','/article/view','','0','','_blank','1','1','1','1','','','',null,'0','{"print":true}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('38','管理员','新闻资讯','article','新闻资讯','/article/list','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('39','管理员','新闻资讯','article','资讯详情','/article/details','','0','','_blank','1','1','1','1','','','',null,'0','{"can_comment":true,"can_show_comment":true}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('40','管理员','资讯分类','article_type','资讯分类','/article_type/table','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('41','管理员','资讯分类','article_type','分类详情','/article_type/view','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('42','管理员','系统公告','notice','系统公告','/notice/table','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('43','管理员','系统公告','notice','公告详情','/notice/view','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('44','管理员','系统公告','notice','系统公告','/notice/list','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('45','管理员','系统公告','notice','公告详情','/notice/details','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('46','管理员','我的收藏','collect','收藏记录','/collect/list','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('47','管理员','我的点赞','praise','点赞记录','/praise/list','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('48','管理员','评论','comment','评论管理','/comment/table','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('49','管理员','评论','comment','评论详情','/comment/view','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('50','管理员','评论','comment','我的评论','/comment/list','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('51','管理员','评论','comment','评论详情','/comment/details','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('52','管理员','AI问答','iframe','AI客服','/iframe/iframe110','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('53','管理员','AI问答','web','AI客服','/web/index110','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('54','游客','学生用户','student_users','学生用户','/student_users/table','','0','','_blank','1','0','0','0','student_name,student_number,student_mobile_phone','student_name,student_number,student_mobile_phone','student_name,student_number,student_mobile_phone',null,'0','{"import_db":false}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('55','游客','学生用户','student_users','用户详情','/student_users/view','','0','','_blank','1','0','0','0','student_name,student_number,student_mobile_phone','student_name,student_number,student_mobile_phone','student_name,student_number,student_mobile_phone',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('56','游客','教师用户','teacher_user','教师用户','/teacher_user/table','','0','','_blank','1','0','0','0','teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification','teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification','teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification',null,'0','{"examine":false}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('57','游客','教师用户','teacher_user','用户详情','/teacher_user/view','','0','','_blank','1','0','0','0','teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification','teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification','teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('58','游客','课程分类','course_class_nameification','课程分类','/course_class_nameification/table','','0','','_blank','0','0','0','0','course_category','course_category','course_category',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('59','游客','课程分类','course_class_nameification','分类详情','/course_class_nameification/view','','0','','_blank','0','0','0','0','course_category','course_category','course_category',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('60','游客','课程信息','course_information','课程信息','/course_information/table','','0','','_blank','0','0','0','0','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss',null,'0','{"examine":false,"can_show_comment":false}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('61','游客','课程信息','course_information','信息详情','/course_information/view','','0','','_blank','0','0','0','0','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss',null,'0','{"can_limits":false}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('62','游客','课程信息','course_information','课程信息','/course_information/list','','0','top','_blank','0','0','0','1','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('63','游客','课程信息','course_information','信息详情','/course_information/details','','0','','_blank','0','0','0','1','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss',null,'0','{"can_comment":false,"can_show_comment":false}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('64','游客','选课信息','course_selection_information','选课信息','/course_selection_information/table','','0','','_blank','0','0','0','0','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description',null,'0','{"examine":false}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('65','游客','选课信息','course_selection_information','信息详情','/course_selection_information/view','','0','','_blank','0','0','0','0','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('66','游客','选课信息','course_selection_information','选课信息','/course_selection_information/edit','','0','','_blank','0','0','0','0','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('67','游客','授课记录','lecture_record','授课记录','/lecture_record/table','','0','','_blank','0','0','0','0','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('68','游客','授课记录','lecture_record','记录详情','/lecture_record/view','','0','','_blank','0','0','0','0','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents',null,'0','{"can_limits":false}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('69','游客','学习行为','learning_behavior','学习行为','/learning_behavior/table','','0','','_blank','0','0','0','0','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate',null,'0','{"figure":false}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('70','游客','学习行为','learning_behavior','行为详情','/learning_behavior/view','','0','','_blank','0','0','0','0','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('71','游客','学生评价','student_evaluation','学生评价','/student_evaluation/table','','0','','_blank','0','0','0','0','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('72','游客','学生评价','student_evaluation','评价详情','/student_evaluation/view','','0','','_blank','0','0','0','0','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('73','游客','教学资源','teaching_resources','教学资源','/teaching_resources/table','','0','','_blank','0','0','0','0','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('74','游客','教学资源','teaching_resources','资源详情','/teaching_resources/view','','0','','_blank','0','0','0','0','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('75','游客','课程作业','course_work','课程作业','/course_work/table','','0','','_blank','0','0','0','0','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate',null,'0','{"figure":false}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('76','游客','课程作业','course_work','作业详情','/course_work/view','','0','','_blank','0','0','0','0','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate',null,'0','{"can_limits":false}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('77','游客','学生作业','student_homework','学生作业','/student_homework/table','','0','','_blank','0','0','0','0','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file,teacher_rating,feedback_comments','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file,teacher_rating,feedback_comments','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file,teacher_rating,feedback_comments',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('78','游客','学生作业','student_homework','作业详情','/student_homework/view','','0','','_blank','0','0','0','0','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file,teacher_rating,feedback_comments','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file,teacher_rating,feedback_comments','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file,teacher_rating,feedback_comments',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('79','游客','科目管理','subject','科目列表','/subject/table','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('80','游客','科目管理','subject','科目详情','/subject/view','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('81','游客','题库管理','exam_question_database','题库列表','/exam_question_database/table','','0','','_blank','0','0','0','0','','','',null,'0','{"export_db":false,"import_db":false}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('82','游客','题库管理','exam_question_database','题库详情','/exam_question_database/view','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('83','游客','在线测试','subject_exam','在线测试','/subject_exam/table','','0','','_blank','0','0','0','0','','','',null,'0','{"subject_exam":false,"figure":false,"teacher":false,"answers":false,"give_score":false}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('84','游客','在线测试','subject_exam','测试详情','/subject_exam/view','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('85','游客','在线测试','subject_exam','在线测试','/subject_exam/list','','0','','_blank','0','0','0','1','','','',null,'0','{"answers":false}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('86','游客','在线测试','subject_exam','测试详情','/subject_exam/details','','0','','_blank','0','0','0','1','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('87','游客','错题管理','user_answer_wrong','错题列表','/user_answer_wrong/table','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('88','游客','错题管理','user_answer_wrong','错题详情','/user_answer_wrong/view','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('89','游客','新闻资讯','article','新闻资讯','/article/table','','0','','_blank','0','0','0','0','','','',null,'0','{"print":false,"export_db":false,"import_db":false}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('90','游客','新闻资讯','article','资讯详情','/article/view','','0','','_blank','0','0','0','0','','','',null,'0','{"print":false}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('91','游客','新闻资讯','article','新闻资讯','/article/list','','0','','_blank','0','0','0','1','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('92','游客','新闻资讯','article','资讯详情','/article/details','','0','','_blank','0','0','0','1','','','',null,'0','{"can_comment":false,"can_show_comment":false}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('93','游客','资讯分类','article_type','资讯分类','/article_type/table','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('94','游客','资讯分类','article_type','分类详情','/article_type/view','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('95','游客','系统公告','notice','系统公告','/notice/table','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('96','游客','系统公告','notice','公告详情','/notice/view','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('97','游客','系统公告','notice','系统公告','/notice/list','','0','','_blank','0','0','0','1','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('98','游客','系统公告','notice','公告详情','/notice/details','','0','','_blank','0','0','0','1','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('99','游客','我的收藏','collect','收藏记录','/collect/list','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('100','游客','我的点赞','praise','点赞记录','/praise/list','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('101','游客','评论','comment','评论管理','/comment/table','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('102','游客','评论','comment','评论详情','/comment/view','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('103','游客','评论','comment','我的评论','/comment/list','','0','','_blank','0','0','0','1','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('104','游客','评论','comment','评论详情','/comment/details','','0','','_blank','0','0','0','1','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('105','游客','AI问答','iframe','AI问答','/iframe/iframe110','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('106','游客','AI问答','web','AI问答','/web/index110','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('107','学生用户','学生用户','student_users','学生用户','/student_users/table','','0','','_blank','0','0','0','0','student_name,student_number,student_mobile_phone','student_name,student_number,student_mobile_phone','student_name,student_number,student_mobile_phone',null,'0','{"import_db":false}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('108','学生用户','学生用户','student_users','用户详情','/student_users/view','','0','','_blank','0','0','1','1','student_name,student_number,student_mobile_phone','student_name,student_number,student_mobile_phone','student_name,student_number,student_mobile_phone',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('109','学生用户','教师用户','teacher_user','教师用户','/teacher_user/table','','0','','_blank','0','0','0','0','teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification','teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification','teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification',null,'0','{"examine":false}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('110','学生用户','教师用户','teacher_user','用户详情','/teacher_user/view','','0','','_blank','0','0','0','0','teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification','teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification','teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('111','学生用户','课程分类','course_class_nameification','课程分类','/course_class_nameification/table','','0','','_blank','0','0','0','0','course_category','course_category','course_category',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('112','学生用户','课程分类','course_class_nameification','分类详情','/course_class_nameification/view','','0','','_blank','0','0','0','0','course_category','course_category','course_category',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('113','学生用户','课程信息','course_information','课程信息','/course_information/table','','0','','_blank','0','0','0','0','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss',null,'0','{"examine":false,"can_show_comment":false}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('114','学生用户','课程信息','course_information','信息详情','/course_information/view','','0','','_blank','0','0','0','0','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss',null,'0','{"can_limits":false}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('115','学生用户','课程信息','course_information','课程信息','/course_information/list','','0','top','_blank','1','1','1','1','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('116','学生用户','课程信息','course_information','信息详情','/course_information/details','','0','','_blank','1','1','1','1','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss',null,'0','{"can_comment":true,"can_show_comment":true}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('117','学生用户','选课信息','course_selection_information','选课信息','/course_selection_information/table','','0','','_blank','0','0','0','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description',null,'0','{"examine":false}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('118','学生用户','选课信息','course_selection_information','信息详情','/course_selection_information/view','','0','','_blank','0','0','0','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('119','学生用户','选课信息','course_selection_information','选课信息','/course_selection_information/edit','','0','','_blank','1','1','1','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('120','学生用户','授课记录','lecture_record','授课记录','/lecture_record/table','','0','','_blank','0','0','0','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('121','学生用户','授课记录','lecture_record','记录详情','/lecture_record/view','','0','','_blank','0','0','0','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents',null,'0','{"can_limits":false}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('122','学生用户','学习行为','learning_behavior','学习行为','/learning_behavior/table','','0','','_blank','1','0','0','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate',null,'0','{"figure":false}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('123','学生用户','学习行为','learning_behavior','行为详情','/learning_behavior/view','','0','','_blank','1','0','0','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('124','学生用户','学生评价','student_evaluation','学生评价','/student_evaluation/table','','0','','_blank','1','0','0','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('125','学生用户','学生评价','student_evaluation','评价详情','/student_evaluation/view','','0','','_blank','1','0','0','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('126','学生用户','教学资源','teaching_resources','教学资源','/teaching_resources/table','','0','','_blank','0','0','0','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('127','学生用户','教学资源','teaching_resources','资源详情','/teaching_resources/view','','0','','_blank','0','0','0','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('128','学生用户','课程作业','course_work','课程作业','/course_work/table','','0','','_blank','0','0','0','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate',null,'0','{"figure":false}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('129','学生用户','课程作业','course_work','作业详情','/course_work/view','','0','','_blank','0','0','0','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate',null,'0','{"can_limits":false}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('130','学生用户','学生作业','student_homework','学生作业','/student_homework/table','','0','','_blank','1','0','0','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file,teacher_rating,feedback_comments','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file,teacher_rating,feedback_comments',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('131','学生用户','学生作业','student_homework','作业详情','/student_homework/view','','0','','_blank','1','0','0','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file,teacher_rating,feedback_comments','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file,teacher_rating,feedback_comments',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('132','学生用户','科目管理','subject','科目列表','/subject/table','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('133','学生用户','科目管理','subject','科目详情','/subject/view','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('134','学生用户','题库管理','exam_question_database','题库列表','/exam_question_database/table','','0','','_blank','0','0','0','0','','','',null,'0','{"export_db":false,"import_db":false}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('135','学生用户','题库管理','exam_question_database','题库详情','/exam_question_database/view','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('136','学生用户','在线测试','subject_exam','在线测试','/subject_exam/table','','0','','_blank','0','0','0','0','','','',null,'0','{"subject_exam":false,"figure":true,"teacher":false,"answers":false,"give_score":false}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('137','学生用户','在线测试','subject_exam','测试详情','/subject_exam/view','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('138','学生用户','在线测试','subject_exam','在线测试','/subject_exam/list','','0','','_blank','1','1','1','1','','','',null,'0','{"answers":true}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('139','学生用户','在线测试','subject_exam','测试详情','/subject_exam/details','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('140','学生用户','错题管理','user_answer_wrong','错题列表','/user_answer_wrong/table','','0','','_blank','0','0','0','1','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('141','学生用户','错题管理','user_answer_wrong','错题详情','/user_answer_wrong/view','','0','','_blank','0','0','0','1','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('142','学生用户','新闻资讯','article','新闻资讯','/article/table','','0','','_blank','0','0','0','0','','','',null,'0','{"print":false,"export_db":false,"import_db":false}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('143','学生用户','新闻资讯','article','资讯详情','/article/view','','0','','_blank','0','0','0','0','','','',null,'0','{"print":false}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('144','学生用户','新闻资讯','article','新闻资讯','/article/list','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('145','学生用户','新闻资讯','article','资讯详情','/article/details','','0','','_blank','1','1','1','1','','','',null,'0','{"can_comment":true,"can_show_comment":true}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('146','学生用户','资讯分类','article_type','资讯分类','/article_type/table','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('147','学生用户','资讯分类','article_type','分类详情','/article_type/view','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('148','学生用户','系统公告','notice','系统公告','/notice/table','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('149','学生用户','系统公告','notice','公告详情','/notice/view','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('150','学生用户','系统公告','notice','系统公告','/notice/list','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('151','学生用户','系统公告','notice','公告详情','/notice/details','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('152','学生用户','我的收藏','collect','收藏记录','/collect/list','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('153','学生用户','我的点赞','praise','点赞记录','/praise/list','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('154','学生用户','评论','comment','评论管理','/comment/table','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('155','学生用户','评论','comment','评论详情','/comment/view','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('156','学生用户','评论','comment','我的评论','/comment/list','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('157','学生用户','评论','comment','评论详情','/comment/details','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('158','学生用户','AI问答','iframe','AI问答','/iframe/iframe110','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('159','学生用户','AI问答','web','AI客服','/web/index110','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('160','教师用户','学生用户','student_users','学生用户','/student_users/table','','0','','_blank','0','0','0','0','student_name,student_number,student_mobile_phone','student_name,student_number,student_mobile_phone','student_name,student_number,student_mobile_phone',null,'0','{"import_db":false}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('161','教师用户','学生用户','student_users','用户详情','/student_users/view','','0','','_blank','0','0','0','0','student_name,student_number,student_mobile_phone','student_name,student_number,student_mobile_phone','student_name,student_number,student_mobile_phone',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('162','教师用户','教师用户','teacher_user','教师用户','/teacher_user/table','','0','','_blank','0','0','0','0','teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification','teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification','teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification',null,'0','{"examine":false}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('163','教师用户','教师用户','teacher_user','用户详情','/teacher_user/view','','0','','_blank','0','0','1','1','teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification','teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification','teachers_name,teachers_work_number,teachers_mobile_phone,teacher_qualification',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('164','教师用户','课程分类','course_class_nameification','课程分类','/course_class_nameification/table','','0','','_blank','0','0','0','0','course_category','course_category','course_category',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('165','教师用户','课程分类','course_class_nameification','分类详情','/course_class_nameification/view','','0','','_blank','0','0','0','0','course_category','course_category','course_category',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('166','教师用户','课程信息','course_information','课程信息','/course_information/table','','0','','_blank','1','1','1','1','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss',null,'0','{"examine":false,"can_show_comment":true}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('167','教师用户','课程信息','course_information','信息详情','/course_information/view','','0','','_blank','1','1','1','1','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss',null,'0','{"can_limits":false}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('168','教师用户','课程信息','course_information','课程信息','/course_information/list','','0','top','_blank','1','1','1','1','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('169','教师用户','课程信息','course_information','信息详情','/course_information/details','','0','','_blank','1','1','1','1','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss','course_number,course_name,course_category,teacher_user,teachers_name,class_name_time,difficulty_level,course_cover,course_introduction,course_specificss',null,'0','{"can_comment":true,"can_show_comment":true}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('170','教师用户','选课信息','course_selection_information','选课信息','/course_selection_information/table','','0','','_blank','0','0','0','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description',null,'0','{"examine":true}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('171','教师用户','选课信息','course_selection_information','信息详情','/course_selection_information/view','','0','','_blank','0','0','0','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('172','教师用户','选课信息','course_selection_information','选课信息','/course_selection_information/edit','','0','','_blank','0','0','0','0','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,number_of_elective_courses,course_selection_description',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('173','教师用户','授课记录','lecture_record','授课记录','/lecture_record/table','','0','','_blank','1','0','0','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents',null,'0','{}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('174','教师用户','授课记录','lecture_record','记录详情','/lecture_record/view','','0','','_blank','1','0','0','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,lecture_time,teaching_content,lecture_documents',null,'0','{"can_limits":false}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('175','教师用户','学习行为','learning_behavior','学习行为','/learning_behavior/table','','0','','_blank','0','0','0','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate',null,'0','{"figure":true}','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `auth` values ('176','教师用户','学习行为','learning_behavior','行为详情','/learning_behavior/view','','0','','_blank','0','0','0','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,study_date,learning_duration,learning_period,watch_progress,learning_days,study_habit,learn_to_punch_in,learning_report,vuser_ideo_completion_rate',null,'0','{}','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
insert into `auth` values ('177','教师用户','学生评价','student_evaluation','学生评价','/student_evaluation/table','','0','','_blank','0','0','0','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content',null,'0','{}','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
insert into `auth` values ('178','教师用户','学生评价','student_evaluation','评价详情','/student_evaluation/view','','0','','_blank','0','0','0','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,lecture_title,evaluation_grade,evaluation_content',null,'0','{}','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
insert into `auth` values ('179','教师用户','教学资源','teaching_resources','教学资源','/teaching_resources/table','','0','','_blank','1','0','0','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file',null,'0','{}','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
insert into `auth` values ('180','教师用户','教学资源','teaching_resources','资源详情','/teaching_resources/view','','0','','_blank','1','0','0','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,resource_title,resource_category,resource_content,resource_file',null,'0','{}','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
insert into `auth` values ('181','教师用户','课程作业','course_work','课程作业','/course_work/table','','0','','_blank','1','0','0','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate',null,'0','{"figure":true}','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
insert into `auth` values ('182','教师用户','课程作业','course_work','作业详情','/course_work/view','','0','','_blank','1','0','0','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,deadline_for_submission,job_requirements,scoring_criteria,job_submission_rate',null,'0','{"can_limits":false}','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
insert into `auth` values ('183','教师用户','学生作业','student_homework','学生作业','/student_homework/table','','0','','_blank','0','0','1','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file,teacher_rating,feedback_comments','teacher_rating,feedback_comments','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file,teacher_rating,feedback_comments',null,'0','{}','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
insert into `auth` values ('184','教师用户','学生作业','student_homework','作业详情','/student_homework/view','','0','','_blank','0','0','1','1','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file,teacher_rating,feedback_comments','teacher_rating,feedback_comments','course_number,course_name,course_category,teacher_user,teachers_name,student_users,student_name,arrangement_no,job_title,date_of_submission,job_file,teacher_rating,feedback_comments',null,'0','{}','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
insert into `auth` values ('185','教师用户','科目管理','subject','科目列表','/subject/table','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
insert into `auth` values ('186','教师用户','科目管理','subject','科目详情','/subject/view','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
insert into `auth` values ('187','教师用户','题库管理','exam_question_database','题库列表','/exam_question_database/table','','0','','_blank','1','1','1','1','','','',null,'0','{"export_db":true,"import_db":true}','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
insert into `auth` values ('188','教师用户','题库管理','exam_question_database','题库详情','/exam_question_database/view','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
insert into `auth` values ('189','教师用户','在线测试','subject_exam','在线测试','/subject_exam/table','','0','','_blank','1','1','1','1','','','',null,'0','{"subject_exam":true,"figure":true,"teacher":true,"answers":false,"give_score":true}','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
insert into `auth` values ('190','教师用户','在线测试','subject_exam','测试详情','/subject_exam/view','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
insert into `auth` values ('191','教师用户','在线测试','subject_exam','在线测试','/subject_exam/list','','0','','_blank','0','0','0','0','','','',null,'0','{"answers":false}','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
insert into `auth` values ('192','教师用户','在线测试','subject_exam','测试详情','/subject_exam/details','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
insert into `auth` values ('193','教师用户','错题管理','user_answer_wrong','错题列表','/user_answer_wrong/table','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
insert into `auth` values ('194','教师用户','错题管理','user_answer_wrong','错题详情','/user_answer_wrong/view','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
insert into `auth` values ('195','教师用户','新闻资讯','article','新闻资讯','/article/table','','0','','_blank','0','0','0','0','','','',null,'0','{"print":false,"export_db":false,"import_db":false}','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
insert into `auth` values ('196','教师用户','新闻资讯','article','资讯详情','/article/view','','0','','_blank','0','0','0','0','','','',null,'0','{"print":false}','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
insert into `auth` values ('197','教师用户','新闻资讯','article','新闻资讯','/article/list','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
insert into `auth` values ('198','教师用户','新闻资讯','article','资讯详情','/article/details','','0','','_blank','1','1','1','1','','','',null,'0','{"can_comment":true,"can_show_comment":true}','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
insert into `auth` values ('199','教师用户','资讯分类','article_type','资讯分类','/article_type/table','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
insert into `auth` values ('200','教师用户','资讯分类','article_type','分类详情','/article_type/view','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
insert into `auth` values ('201','教师用户','系统公告','notice','系统公告','/notice/table','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
insert into `auth` values ('202','教师用户','系统公告','notice','公告详情','/notice/view','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
insert into `auth` values ('203','教师用户','系统公告','notice','系统公告','/notice/list','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
insert into `auth` values ('204','教师用户','系统公告','notice','公告详情','/notice/details','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
insert into `auth` values ('205','教师用户','我的收藏','collect','收藏记录','/collect/list','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
insert into `auth` values ('206','教师用户','我的点赞','praise','点赞记录','/praise/list','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
insert into `auth` values ('207','教师用户','评论','comment','评论管理','/comment/table','','0','','_blank','0','1','0','1','','','',null,'0','{}','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
insert into `auth` values ('208','教师用户','评论','comment','评论详情','/comment/view','','0','','_blank','0','1','0','1','','','',null,'0','{}','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
insert into `auth` values ('209','教师用户','评论','comment','我的评论','/comment/list','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
insert into `auth` values ('210','教师用户','评论','comment','评论详情','/comment/details','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
insert into `auth` values ('211','教师用户','AI问答','iframe','AI问答','/iframe/iframe110','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
insert into `auth` values ('212','教师用户','AI问答','web','AI问答','/web/index110','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
insert into `user_group` values ('1','100','管理员',null,'','','0','0','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `user_group` values ('2','100','游客',null,'','','0','0','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `user_group` values ('3','100','学生用户',null,'student_users','student_users_id','0','3','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
insert into `user_group` values ('4','100','教师用户',null,'teacher_user','teacher_user_id','0','1','2026-03-07 09:14:16.0','2026-03-07 09:14:16.0');
ALTER TABLE `comment` ADD FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON DELETE CASCADE;
ALTER TABLE `collect` ADD FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON DELETE CASCADE;
ALTER TABLE `praise` ADD FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON DELETE CASCADE;
ALTER TABLE `subject_exam_question` ADD FOREIGN KEY (`exam_id`) REFERENCES `subject_exam` (`exam_id`) ON DELETE CASCADE;
ALTER TABLE `subject_user_answer` ADD FOREIGN KEY (`exam_id`) REFERENCES `subject_exam` (`exam_id`) ON DELETE CASCADE;
ALTER TABLE `user_answer_wrong` ADD FOREIGN KEY (`exam_id`) REFERENCES `subject_exam` (`exam_id`) ON DELETE CASCADE;
insert into `slides` values ('1','轮播图1','内容1','https://www.baidu.com','/api/upload/1969922401588215808.jpg','605','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
insert into `slides` values ('2','轮播图2','内容2','https://www.163.com','/api/upload/1969922401625964545.jpg','156','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
insert into `slides` values ('3','轮播图3','内容3','https://www.jd.com','/api/upload/1969922401609187328.jpg','893','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
insert into `article` values ('1','数字平台为职业教育、终身学习提供更多资源','学习平台','47','0','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0',null,null,null,'<p>教育部召开新闻发布会，教育部职业教育与成人教育司副司长李英利在会上介绍了数字化在学习型社会建设中的应用情况。</p><p><br></p><p>一是学习型社会建设图景更加清晰。研制《学习型社会建设推进工程实施方案》，印发《学习型社会建设重点任务》，部署了学习型城市建设、县域社区学习中心建设、学历继续教育教学改革、非学历教育改革创新、三教统筹协同创新等重点任务。</p><p><br></p><p>二是学习型城市网络更加健全。聚焦数字化赋能学习型城市，以加入全球学习型城市网络的10个城市为示范，以城带乡、城乡一体，着力打牢城市数字基座，2023年推动80个城市申请加入全国学习型城市网络。</p><p><br></p><p>三是终身教育学习资源更加多元。建强终身教育平台，开展“能者为师”“智慧助老”专项行动，开放共享近8万门优质微课；推出“全民阅读、书香中国”线上学习活动专区，上线超过1万本电子书。截至2023年底，终身教育平台累计上线资源100余万个，服务学习者3600万余人次。</p><p><br></p><p>四是智慧教育平台应用更加丰富。升级改造国家智慧教育公共服务平台职教版块，加强数字资源开发与供给，新增“企业资源”“工匠精神”“智慧教研室”等专栏，2023年新接入虚拟仿真、在线精品课、专业教学资源库等2.8万个，累计汇聚各类优质资源727万余条。</p><p><br></p><p>五是老年大学办学体系更加完善。2023年3月，国家老年大学挂牌成立。截至2023年底，已成立40家老年大学分部、3000个老年学习中心、5.5万个老年学习点。全国老年教育公共服务平台围绕“德学康乐为”五个类别上线课程43.6万门，总时长408.9万分钟，线上注册用户234.1万人，服务5640万人次学习。</p><p><br></p><p>六是终身学习活动周品牌效应更加彰显。2023年，紧紧围绕“让学习成为一种生活方式”这一主题，广泛开展主题阅读、数字阅读分享、线上社会大讲堂、“社长（总编）荐书”等活动，有3200余万群众参与，人数再创新高。自2005年起，我们已连续举办19届全民终身学习活动周，累计带动4亿多群众参与。</p>','/api/upload/1834858953738027008.jpg',null);
insert into `article` values ('2','深耕新质生产力，推动行业高质量发展','学习平台','822','0','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0',null,null,null,'<p>北京量子之歌科技有限公司（量子之歌），作为一家以科技创新为核心驱动力的企业，正通过其独特的“科技+服务”双轮驱动战略，不断深耕新质生产力领域，并在银发经济中展现出强大的影响力和市场潜力。</p><p>科技创新，赋能新质生产力</p><p>量子之歌自成立以来，始终致力于前沿数字化技术的研发与应用，通过组建专业的产研团队，为直播教学、智慧教学、远程互动及优化线上学习体验提供了坚实的技术支持。公司创新性推出的“CTA模型”（即“C－课程、T－工具、A－人工智能技术”三大支柱），不仅丰富了教学内容，优化了学习工具，还通过人工智能技术的深度应用，为用户带来了前所未有的个性化学习体验。</p><p>此外，量子之歌还自主研发了多项数字化产品，如在线直播课“智能磨课”系统、智能交互辅助系统以及内容安全智能审核系统等，这些产品的广泛应用，不仅提升了课程内容研发与审核的效率，还加强了用户反馈机制，形成了从需求洞察到服务创新的闭环，进一步推动了教学模式的优化和课程内容的创新。</p><p>服务升级，深耕银发经济</p><p>在科技创新的同时，量子之歌也积极响应国家发展银发经济的号召，通过全面升级其使命和愿景，即“助力生活美好久长——Live Better, Live Longer”和“成为大人们最喜爱和信赖的长期伙伴——Become a Long-term Partner Loved and Trusted by Adult Users”，展现了对中老年人多元化美好生活需求的深刻理解和不懈追求。</p><p><br></p><p>量子之歌旗下三大平台——金融素养知识学习平台“启牛学堂”、个人价值提升终身学习平台“讲真”以及中老年兴趣学习平台“千尺学堂”，全面覆盖了不同人群的学习需求，特别是为中老年人群提供了丰富多样的学习资源和服务。公司不仅在教育领域深耕细作，还逐步延伸至消费、健康等银发群体日常生活的各个方面，以满足中老年人“社交+悦己”的需求，带来更加差异化、个性化的服务体验。</p><p>展望未来，量子之歌将继续秉持“科技+服务”的双轮驱动战略，深耕新质生产力的沃土，在推动行业高质量发展的同时，致力于为更多国人提供个性化、趣味化、专业化的学习体验。特别是在银发经济领域，量子之歌将积极响应国家政策导向，持续拓展服务领域、创新服务模式和提升产品质量，为银发经济注入更多活力，努力成为推动该领域发展的中坚力量。</p>','/api/upload/1834858696614608897.jpg',null);
insert into `article` values ('3','以技术升级促进教育公平','学习平台','284','0','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0',null,null,null,'<p>在当前国家高度重视教育公平与信息化的宏观背景下，一系列旨在促进教育资源均衡配置、提升教育质量的政策措施相继出台。这些政策不仅为教育行业指明了发展方向，也为像聚趣教育这样的在线教育平台提供了广阔的发展空间。聚趣教育深刻理解国家政策的核心要义，将其视为推动自身发展、履行社会责任的重要契机。因此，公司积极调整战略方向，加大在教育科技领域的研发投入，力求通过技术创新为教育公平贡献自己的力量。</p><p><br></p><p>聚趣教育深知，教育公平不仅仅是每个人获取知识的权利，更是社会进步的基石。作为一家多语种在线语言教育公司，聚趣教育长期助力各类学员实现留学梦想。然而，由于教育资源的不均衡分布，许多地区的学生在追求留学目标时面临重重困难。为此，聚趣教育投入大量资源研发全新的AI交互型学习APP——“小聚”，旨在利用技术力量缩小地域差异，确保全球学生平等享受高水平的教育资源。</p><p><br></p><p>技术升级亮点：小聚APP的个性化学习革命</p><p><br></p><p>“小聚”APP是聚趣教育技术创新的重要成果，它采用了最前沿的AI技术，包括自然语言处理、深度学习、大数据分析等，以实现对学生学习行为的精准捕捉和分析。通过智能算法，小聚能够根据学生的知识水平、学习习惯、兴趣偏好等多维度信息，为其量身定制个性化的学习计划和教学资源。这种高度个性化的学习体验，不仅能够有效提升学生的学习效率，还能激发他们的学习兴趣和动力，帮助他们更好地掌握知识和技能。</p><p><br></p><p><br></p><p>AI智能引擎的深度应用</p><p><br></p><p>小聚APP采用先进的自然语言处理技术(NLP)，能够准确理解学生的语音和文字输入，实现流畅的人机交互。通过智能识别学生的语言习惯和表达方式，APP能够提供更加贴近学生需求的学习资源和建议。此外，小聚APP借助深度学习算法，能够对学生的学习数据进行深度挖掘和分析，发现潜在的学习规律和趋势。这些分析结果将直接应用于个性化学习路径的制定和智能推荐系统的优化。</p><p><br></p><p>个性化学习路径的精准定制</p><p><br></p><p>小聚APP通过收集学生的语言习惯、学习行为、学习偏好等多维度信息，构建出详尽的用户画像。这些画像不仅包括学生的基本信息，还涵盖了他们的学习风格、兴趣点以及潜在的学习难点。基于用户画像，小聚APP的智能推荐系统能够为学生推荐最适合他们的学习资源和课程。这些推荐不仅考虑了学生的学习水平和目标，还充分考虑了他们的兴趣和需求，确保学习过程既高效又有趣。</p><p><br></p><p>智能测评与实时反馈</p><p><br></p><p>小聚APP内置了强大的AI测评系统，能够对学生的学习成果进行实时测评和反馈。测评内容涵盖了知识点掌握情况、技能运用水平等多个方面，确保评估结果的全面性和准确性。测评结束后，小聚APP会生成详细的个性化反馈报告。这些报告不仅指出了学生的优点和不足，还提供了具体的改进建议和学习策略。学生可以根据报告中的指导调整学习方向和方法，实现自我提升。</p><p><br></p><p>携手共创教育公平新篇章</p><p><br></p><p>教育公平是一个复杂而庞大的系统工程，需要全社会的共同努力和协作。聚趣教育深知自己在这一进程中的责任和使命，但同时也认识到仅凭一己之力难以完全实现教育公平的目标。因此，聚趣教育在此诚挚地呼吁所有同行加入到这一伟大的事业中来。</p><p><br></p><p>聚趣呼吁教育机构能够打破传统的教学模式束缚，积极引入先进的教育科技手段，为学生提供更加个性化、高效的学习体验;聚趣呼吁技术企业能够发挥自身优势，不断创新和研发出更多有利于教育公平的技术产品和服务;聚趣呼吁社会各界能够关注和支持教育公平事业，共同为构建更加公平、开放、高质量的教育体系贡献力量。</p><p><br></p><p>聚趣教育将继续深耕教育科技领域，秉持“科技赋能教育、促进教育公平”的核心理念，深化科技与教育的融合创新，为全球学习者创造更加公平、优质的学习环境，不断探索和实践更多有利于教育公平和高质量发展的新模式、新路径。聚趣相信，在国家政策的引领下和全体同行的共同努力下，一定能够共同开创教育公平的新篇章，让优质教育之光照亮每一个角落，让每一位学习者都能拥有美好的未来!</p>','/api/upload/1871759260765913088.jpg',null);
insert into `article` values ('4','新时代的大学生应该如何运用网络平台进行学习 ','学习平台','641','0','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0',null,null,null,'<p>新时代的大学生，既是学习的主体，又是网络的主体，掌握并运用好网络平台，对于他们个人的学习和成长都具有重要的意义。我们必须认识到，新时代的大学生不仅要用好互联网，还要善于运用互联网，因为互联网已经成为大学生生活和学习中不可或缺的一部分。当代大学生是新时代的主人，他们在享受网络带来便利的同时，也需要深入思考如何才能使网络平台成为促进学习、提升自我、健康成长的重要平台。</p><p><br></p><p>一、充分利用网络学习资源，优化自己的知识结构</p><p><br></p><p>当代大学生，在学习过程中，要树立终身学习的理念，不断优化自己的知识结构，提升自身素质。网络学习资源非常丰富，在选择和使用网络资源时，要注重知识的科学性和严谨性。</p><p><br></p><p>一些所谓的“资源”往往是没有经过严格审核的信息，其中不乏大量的虚假信息、反动信息甚至是有害信息，大学生一定要注意辨别信息真伪。</p><p><br></p><p>在知识更新加快、学习任务日益繁重的情况下，我们更需要把目光投向传统媒体和网络媒体，因为这些媒体都是经过严格审核和筛选后发布的。在这些媒体上所发布的信息是经过核实和审核的，具有权威性和准确性。我们可以利用这些传统媒体所提供的资源进行学习，还可以通过网络平台向其他领域的专业人士进行学习。网络平台上有大量专业人士为我们提供优质学习资源和服务，对于我们优化自己的知识结构、提升自身素质具有重要意义。</p><p><br></p><p>二、深入分析网络学习信息，不断提高自己的专业水平</p><p><br></p><p>网络学习资源是海量的，学生在选择时不能仅凭兴趣，而要选择自己所需要的资源，充分利用网络学习资源，才能满足自己的学习需求。目前，网上学习资源比较丰富，包括课程、课件、图书、视频等，其中课程是大学生比较熟悉和感兴趣的。学习过程中，学生要对这些课程进行认真分析研究，认真学习相关专业知识和技能。只有这样，才能更好地掌握和运用网络资源进行学习。</p><p><br></p><p>网络学习资源是一把“双刃剑”，在给学生带来便利的同时也会带来一些负面影响。因此，学生在利用网络平台进行学习时要认真分析网络教学资源的优劣之处。网上的课件、视频等教学资源虽然丰富了学生的知识体系，但也存在一些问题。有的课件只注重形式而忽视了内容，有的只注重某一方面而忽略了其他方面。这些问题都需要学生认真分析、总结、研究，从而提高自己的专业水平。</p><p><br></p><p>三、积极利用网络交流平台，锻炼自己的人际交往能力</p><p><br></p><p>我们要善于利用网络交流平台，积极地参与到各种形式的社会交往活动中去，在这个过程中不断锻炼自己的人际交往能力。由于网络信息的交流具有匿名性，因此，同学之间、师生之间可以畅所欲言，进行无顾忌的交流和沟通。在这样一个氛围自由的环境中，同学们可以畅所欲言，不受任何约束。新时代的大学生必须认识到，与人交流、沟通是一种能力，是一个人素质的综合体现。</p><p><br></p><p>因此，我们应该在网络平台上与同学进行各种形式的交流、沟通。通过网络平台与同学们进行面对面的沟通交流，不仅可以锻炼自己的口头表达能力、人际交往能力，还能拓宽自己的知识面。通过与同学们在网络平台上的交流、沟通、互动，可以增进同学之间的友谊，为将来大家毕业以后更好地开展工作奠定良好的基础。当然，在交流中也要注意把握分寸、讲究礼仪、不能随心所欲。</p><p><br></p><p>四、积极利用网络开展各种活动，锻炼自己的实践能力</p><p><br></p><p>新时代的大学生要充分利用网络平台开展各种活动，锻炼自己的实践能力，在这个过程中，要不断地提升自己，使自己获得全面发展。比如，利用网络平台开展创业实践活动，通过创建个人网站、企业网站、微信公众号等形式，利用网络开展营销、宣传、策划等活动。在这个过程中，要不断提升自己的综合素质和专业技能。</p><p><br></p><p>再比如，通过网络开展社团活动和各种活动，丰富自己的课余生活和实践能力。再比如，可以通过网络组织各种志愿者活动和公益活动等。在这个过程中，要不断地提升自己的组织能力、团队协作能力和沟通表达能力。总之，新时代的大学生要充分利用网络平台进行学习、提升自我、锻炼自己，使网络成为自己成长的重要平台。</p><p><br></p><p>“互联网+”时代已经来临，我们每一位大学生都应该积极适应这个新时代，为推动我国的教育事业发展而努力奋斗！</p><p><br></p><p>五、充分利用网络资源，发挥其在学习中的积极作用</p><p><br></p><p>当今，互联网已经成为人们学习的重要资源，在这种情况下，我们要充分利用网络平台，发挥其在学习中的积极作用。首先要加强学习资源建设，根据实际需要建设和更新相关的学习资源。</p><p><br></p><p>其次要充分利用互联网，尤其是专业网站，包括一些专业性的视频网站和专业论坛等，这些网站不仅能够丰富学生的学习资源，还能让学生及时了解相关专业领域的新知识、新技术、新进展等。再次要积极组织开展网络教育活动，如网上论坛、网上调查、网上竞赛等。</p><p><br></p><p>总之，我们要充分发挥网络平台在学习中的积极作用，不断增强学生参与网络学习的主动性和积极性，让网络平台成为学生学习的重要资源和平台。</p><p><br></p><p>以上是我对新时代大学生如何运用网络平台进行学习的一些看法和建议。</p><p><br></p><p>六、善于利用网络拓展视野，不断更新自己的知识结构</p><p><br></p><p>当今的世界已经进入了信息时代，知识经济时代，终身学习成为时代潮流。新时代的大学生要善于利用网络拓展视野，不断更新自己的知识结构，开阔眼界，获取新知。网络就像一个浩瀚的知识海洋，需要我们去探索和汲取。利用网络学习，我们可以根据自己的兴趣爱好、职业理想和人生规划等来选择学习内容，有目的地浏览新闻、阅读报刊、浏览网站等，以拓宽自己的知识面。</p>','/api/upload/1834859500889178113.jpg',null);
insert into `article` values ('5','“金彭学院”揭牌 打造学习型企业推动创新发展','学习平台','484','0','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0',null,null,null,'<p>江苏金彭集团发起成立的“金彭学堂”正式揭牌，金彭集团董事长鹿守光、各职能部门负责人、受聘讲师等50余人参加仪式。“金彭学堂”的成立是金彭集团着力打造学习型企业的重要平台，标志着金彭集团在推动人才培养、经营管理方面迈上新台阶。</p><p>“金彭学堂”校长由金彭集团董事长鹿守光担任，配置副校长、执行校长各1名，下设管理系、专业技能系、供应链系、营销系、教务部等5个系（部）。金彭集团培训总监、金彭学堂执行校长李强介绍，“学堂围绕‘战略驱动、人才培养、人才评价、知识管理’四大功能定位，开展管理‘训战’、专业培训、营销培训、供应链培训、新员工培训、资源平台六大培训业务，旨在为金彭培养行业领先的专业与管理人才。”</p><p>“个人因学习而成长，企业因学习而发展，民族因学习而进步，国家因学习而富强。”仪式上，金彭集团董事长、金彭学堂校长鹿守光表示，打造学习型企业是推动企业创新持续发展的重要一环，“金彭学堂是人才成长的摇篮，愿大家在此汲取智慧力量，勇攀事业高峰。”</p><p>揭牌仪式上，西安交通大学管理学博士、深圳明微管理咨询公司创始人薄连明教授获聘为首席客座教授，北京理工大学管理学院教授马宝龙等5人获聘为客座教授。薄连明现场讲授了题为《卓越领导力，企业艰难时期的核心竞争力》的讲座。</p><p>除了启动金彭学堂，金彭集团线上学习平台已先期上线，致力于打造员工的学习“掌中宝”、指尖 “加油站”。截至目前，该平台已上线1000余门优质课程，员工学习时长累计8700多小时。</p>','/api/upload/1834858022409601025.jpg',null);
insert into `article` values ('6','点猫科技入选深圳市人工智能教育云资源平台','学习平台','799','0','2026-03-07 09:14:17.0','2026-03-07 09:14:17.0',null,null,null,'<p>来源：咸宁新闻网2024-09-13 17:21:42</p><p>分享</p><p>近日，点猫科技正式入选深圳市人工智能教育云资源平台，为全市中小学提供人工智能教学资源和平台支撑服务，全方位助力深圳市人工智能教育普及工作，推动人工智能进校园，让每一位学生和老师都能从中受益。</p><p><br></p><p>深圳市人工智能教育云资源平台由深圳市教育局在《深圳市推进中小学人工智能教育工作方案》中提出。该工作方案旨在全面落实《教育部等十八部门关于加强新时代中小学科学教育工作的意见》《基础教育课程教学改革深化行动方案》等文件精神，进一步推动深圳人工智能教育学习资源的多元化、优质化发展，一体化推进教育、科技、人才高质量发展，全面提升中小学生人工智能素养。</p><p><br></p><p>工作方案中指出，要打造中小学人工智能教育支撑平台，市级提供基础资源包与托底学习平台，并联动社会各界开发人工智能教育拓展资源包、模型库与工具集，培育优质资源多元共建的开发应用新生态，建设智慧化人工智能教育平台与装备。目前点猫科技、腾讯、科大讯飞等优秀企业均已接入该平台。</p><p><br></p><p>点猫科技积极发挥自身优势，在深圳教育云资源平台上为全市中小学提供了集教学管理与课程资源一体化的人工智能云平台，支持教学开展、编程创作、数据管理、学情分析等多种场景;同时依照《深圳市义务教育人工智能教育课程纲要》指导，按照不同教学需求和学生基础上线一大批高质量人工智能课程，为一线教师提供优质教学资源，激发学生们的学习兴趣，培养利用人工智能技术和工具解决问题的意识和能力。</p><p><br></p><p>自成立以来，点猫科技始终专注人工智能编程教育，已为全国60000余所中小学提供编程教育服务。此次入选深圳市人工智能教育托底平台，是对其教育教学质量与企业实力的再度认可。接下来，点猫科技将继续以优质教育资源和服务助力人工智能教育发展，着力培养更多顺应时代发展要求和具有人工智能创新潜质的青少年群体，为教育强国建设和深圳打造教育强市贡献自身力量。</p>','/api/upload/1834857831921090561.jpg',null);
insert into `article_type` values ('1','100','学习平台','0',null,null,null,'2026-03-07 09:14:17.0','2026-03-07 09:14:17.0');
