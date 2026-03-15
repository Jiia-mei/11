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
DROP TABLE IF EXISTS `message_inform`;
CREATE TABLE `message_inform` (
  `message_inform_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '通知ID',
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '通知人ID',
  `title` varchar(255) DEFAULT NULL COMMENT '标题',
  `state` varchar(255) DEFAULT NULL COMMENT '状态',
  `type` varchar(64) DEFAULT NULL COMMENT '分类',
  `content` varchar(255) DEFAULT NULL COMMENT '内容',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`message_inform_id`) USING BTREE,
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC COMMENT='通知记录';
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
DROP TABLE IF EXISTS `exam`;
CREATE TABLE `exam` (
  `exam_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT COMMENT '考试id',
  `name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '考试名称：[2,32]',
  `duration` int(11) DEFAULT NULL COMMENT '答题时长',
  `score` double(8,2) DEFAULT '0.00' COMMENT '总分',
  `status` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '状态：启用、禁用',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `open_start` datetime DEFAULT NULL COMMENT '开放开始时间',
  `open_end` datetime DEFAULT NULL COMMENT '开放结束时间',
  `reuse_state` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '启用' COMMENT '多次答题：启用、禁用',
  PRIMARY KEY (`exam_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=COMPACT COMMENT='考试';
insert into `exam` values ('1','软件开发基础','60','100.0','启用','2026-03-14 20:51:23','2026-03-14 20:51:23','2025-08-04 00:00:00.0','2026-09-19 00:00:00.0','启用');
insert into `exam` values ('2','英语综合能力测试','90','120.0','启用','2026-03-14 20:51:23','2026-03-14 20:51:23','2025-08-04 00:00:00.0','2027-09-18 00:00:00.0','启用');
insert into `exam` values ('3','软件测试工程师认证考试','70','100.0','禁用','2026-03-14 20:51:23','2026-03-14 20:51:23','2025-08-04 00:00:00.0','2026-09-04 23:59:59.0','启用');
DROP TABLE IF EXISTS `user_answer`;
CREATE TABLE `user_answer` (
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
DROP TABLE IF EXISTS `exam_question`;
CREATE TABLE `exam_question` (
  `exam_question_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID',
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
insert into `exam_question` values ('35','单选题','在软件开发中，"Agile"（敏捷开发）的核心原则是：','A. 严格的文档编写
B. 快速迭代和持续交付
C. 完全遵循初始计划
D. 仅由高级工程师参与','B. 快速迭代和持续交付','10.0','1','1','2026-03-14 20:51:23','2026-03-14 20:51:23','');
insert into `exam_question` values ('36','单选题','以下哪个不是常见的版本控制工具？','A. Git
B. SVN
C. Jira
D. Mercurial','C. Jira','10.0','2','1','2026-03-14 20:51:23','2026-03-14 20:51:23','');
insert into `exam_question` values ('37','单选题','以下哪个不是前端开发的核心技术？','A. HTML
B. CSS
C. SQL
D. JavaScript','C. SQL','10.0','3','1','2026-03-14 20:51:23','2026-03-14 20:51:23','');
insert into `exam_question` values ('38','多选题','以下属于软件开发生命周期（SDLC）阶段的是：','A. 需求分析
B. 编码
C. 市场推广
D. 测试','A. 需求分析|B. 编码|C. 市场推广','20.0','4','1','2026-03-14 20:51:23','2026-03-14 20:51:23','');
insert into `exam_question` values ('39','多选题','以下哪些是常见的编程范式？','A. 面向对象编程（OOP）
B. 函数式编程（FP）
C. 文档式编程
D. 声明式编程','A. 面向对象编程（OOP）|B. 函数式编程（FP）|D. 声明式编程','20.0','5','1','2026-03-14 20:51:23','2026-03-14 20:51:23','');
insert into `exam_question` values ('40','填空题','在面向对象编程中，四大基本特性是封装、继承、多态和______。','','抽象','5.0','6','1','2026-03-14 20:51:23','2026-03-14 20:51:23','');
insert into `exam_question` values ('41','填空题','填空题-RESTful API 使用的常见数据传输格式是______。','','JSON/XML','5.0','7','1','2026-03-14 20:51:23','2026-03-14 20:51:23','');
insert into `exam_question` values ('42','判断题','单元测试仅由测试工程师完成。（ ）','A.是
B.否','B.否','5.0','8','1','2026-03-14 20:51:23','2026-03-14 20:51:23','');
insert into `exam_question` values ('43','判断题','代码重构可以在不改变外部行为的情况下改进内部结构。（ ）','A.是
B.否','B.否','5.0','9','1','2026-03-14 20:51:23','2026-03-14 20:51:23','');
insert into `exam_question` values ('44','主观题','主观题-请简述你在开发过程中如何调试一个复杂Bug，并列出至少3个关键步骤。','','复现Bug
日志分析
单元测试隔离
修复验证','15.0','10','1','2026-03-14 20:51:23','2026-03-14 20:51:23','');
insert into `exam_question` values ('45','单选题','"She _____ to the store yesterday." 正确动词形式是：','A. go
B. goes
C. went
D. gone','C. went','10.0','1','2','2026-03-14 20:51:23','2026-03-14 20:51:23','');
insert into `exam_question` values ('46','单选题','下列哪个单词是形容词？','A. Quickly
B. Happiness
C. Beautiful
D. Running','C. Beautiful','10.0','2','2','2026-03-14 20:51:23','2026-03-14 20:51:23','');
insert into `exam_question` values ('47','单选题','SWOT分析中的“O”代表：','A. Opportunity
B. Objective
C. Operation
D. Organization','A. Opportunity','10.0','3','2','2026-03-14 20:51:23','2026-03-14 20:51:23','');
insert into `exam_question` values ('48','多选题','以下属于英语时态的是：','A. 过去完成时
B. 将来进行时
C. 虚拟语气
D. 被动语态','A. 过去完成时|B. 将来进行时','15.0','4','2','2026-03-14 20:51:23','2026-03-14 20:51:23','');
insert into `exam_question` values ('49','多选题','下列哪些是冠词？','A. The
B. A
C. An
D. Some','A. The|B. A|C. An','15.0','5','2','2026-03-14 20:51:23','2026-03-14 20:51:23','');
insert into `exam_question` values ('50','填空题','"I am interested _____ learning Spanish."。','','in','5.0','6','2','2026-03-14 20:51:23','2026-03-14 20:51:23','');
insert into `exam_question` values ('51','填空题','"He doesn’t like coffee, _____?"。','','does he','5.0','7','2','2026-03-14 20:51:23','2026-03-14 20:51:23','');
insert into `exam_question` values ('52','判断题','"Their" 和 "There" 发音相同但意义不同。（ ）','A.是
B.否','','5.0','8','2','2026-03-14 20:51:23','2026-03-14 20:51:23','A.是');
insert into `exam_question` values ('53','判断题','英语中所有名词的复数形式都加 "-s"。（ ）','A.是
B.否','B.否','5.0','9','2','2026-03-14 20:51:23','2026-03-14 20:51:23','');
insert into `exam_question` values ('54','主观题','主观题-写一篇80词左右的短文，描述你最喜欢的季节及原因。','','','20.0','10','2','2026-03-14 20:51:23','2026-03-14 20:51:23','内容完整（季节+原因）
语法正确
词汇丰富度
字数达标
（示例答案略，按实际作答评分）');
insert into `exam_question` values ('55','单选题','黑盒测试主要关注：','A. 代码内部逻辑
B. 软件功能需求
C. 内存泄漏问题
D. 代码覆盖率','B. 软件功能需求','10.0','1','3','2026-03-14 20:51:23','2026-03-14 20:51:23','');
insert into `exam_question` values ('56','单选题','以下哪个不是常见的测试类型？','A. 单元测试
B. 集成测试
C. 编译测试
D. 系统测试','C. 编译测试','10.0','2','3','2026-03-14 20:51:23','2026-03-14 20:51:23','');
insert into `exam_question` values ('57','单选题','机器学习中，监督学习和无监督学习的主要区别是：','A. 是否使用神经网络
A. 是否使用神经网络
B. 是否有标签数据
C. 是否使用GPU加速
D. 是否在线学习
C. 是否使用GPU加速
D. 是否在线学习','B. 是否有标签数据','10.0','3','3','2026-03-14 20:51:23','2026-03-14 20:51:23','');
insert into `exam_question` values ('58','多选题','软件测试的原则包括：','A. 测试显示缺陷的存在
B. 穷尽测试是不可能的
C. 测试可以证明软件没有缺陷
D. 缺陷具有群集效应','A. 测试显示缺陷的存在|B. 穷尽测试是不可能的|D. 缺陷具有群集效应','15.0','4','3','2026-03-14 20:51:23','2026-03-14 20:51:23','');
insert into `exam_question` values ('59','多选题','性能测试的指标包括：','A. 响应时间
B. 吞吐量
C. 代码行数
D. 并发用户数','A. 响应时间|B. 吞吐量|D. 并发用户数','15.0','5','3','2026-03-14 20:51:23','2026-03-14 20:51:23','');
insert into `exam_question` values ('60','填空题','测试用例设计方法中，等价类划分的目的是______。','','减少测试用例数量','5.0','6','3','2026-03-14 20:51:23','2026-03-14 20:51:23','');
insert into `exam_question` values ('61','填空题','填空题-Bug的生命周期从"新建"到最终"关闭"，中间必须经过______状态。','','验证/确认','5.0','7','3','2026-03-14 20:51:23','2026-03-14 20:51:23','');
insert into `exam_question` values ('62','判断题','自动化测试可以完全替代手工测试。（ ）','A.是
B.否','B.否','5.0','8','3','2026-03-14 20:51:23','2026-03-14 20:51:23','');
insert into `exam_question` values ('63','判断题','回归测试是在修改代码后重新执行之前的测试用例。（ ）','A.是
B.否','A.是','5.0','9','3','2026-03-14 20:51:23','2026-03-14 20:51:23','');
insert into `exam_question` values ('64','主观题','请设计一个登录功能的测试用例（至少包含5个测试点）。','','正确账号密码登录
错误密码登录
空密码登录
不存在的账号登录
密码明文显示检查','20.0','10','3','2026-03-14 20:51:23','2026-03-14 20:51:23','');
DROP TABLE IF EXISTS `notice`;
CREATE TABLE `notice` (
  `notice_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT COMMENT '公告ID',
  `title` varchar(125) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '标题',
  `content` longtext CHARACTER SET utf8 COLLATE utf8_general_ci COMMENT '正文',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`notice_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='公告';
insert into `notice` values ('1','系统维护通知','<p>网站升级通知</p><p>尊敬的客户，为了提供更好的用户体验，我们将于本周三凌晨1:00-5:00进行系统维护升级，期间可能出现短暂服务中断。建议您提前保存操作数据，感谢您的理解与支持！</p>','2026-03-14 20:51:23','2026-03-14 20:51:23');
insert into `notice` values ('2','新功能上线','<p>搜索功能已优化升级！现已正式开放使用，支持关键词搜索，快去体验检索服务吧~</p>','2026-03-14 20:51:23','2026-03-14 20:51:23');
insert into `notice` values ('3','客服时间调整','<p>人工客服服务时间已延长为每日8:00-22:00（含节假日），智能客服24小时在线，随时为您解答问题。</p>','2026-03-14 20:51:23','2026-03-14 20:51:23');
insert into `notice` values ('4','规范提示','<p>请遵守《用户行为守则》：禁止发布广告、虚假信息及不当内容。共同维护友善的网络环境，违规账号将受到限制。</p>','2026-03-14 20:51:23','2026-03-14 20:51:23');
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
DROP TABLE IF EXISTS `operation_log`;
CREATE TABLE `operation_log` (
  `operation_log_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '操作日志ID',
  `user_group` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '用户角色',
  `user_name` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '用户账号',
  `routes` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL COMMENT '模块名称',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`operation_log_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT COMMENT='操作日志表';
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
insert into `user` values ('1','1','管理员','2025-10-09 09:20:03.0',null,'0','admin','admin','bfd59291e825b5f2bbf1eb76569f8fe7','','0','/api/upload/admin_avatar.jpg',null,'2026-03-14 20:51:24',null,'0.0','0','0.0',null,null,null,null);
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
DROP TABLE IF EXISTS `ordinary_user`;
CREATE TABLE `ordinary_user`(ordinary_user_id int(11) NOT NULL AUTO_INCREMENT COMMENT '普通用户ID',
`user_name` varchar(64) comment '用户姓名',
`user_age` varchar(64) comment '用户年龄',
`user_gender` varchar(64) comment '用户性别',
`examine_state` varchar(16) DEFAULT '已通过' NOT NULL comment '审核状态',
`user_id` int(11) DEFAULT '0' NOT NULL comment '用户ID',
`create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
`create_by` int(11) DEFAULT '1' NOT NULL comment '创建用户ID',
`update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
PRIMARY KEY (ordinary_user_id))ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 comment '普通用户';
insert into `ordinary_user` values (1,'刘洋','41','用户性别1','已通过',2,'2026-03-14 20:51:24',1,'2026-03-14 20:51:24');
insert into user(user_group,username,nickname,password,avatar) values ('普通用户','yonghu1','yonghu1','asd123','/api/upload/default_avatar.jpg');
insert into `ordinary_user` values (2,'赵磊','22','用户性别2','已通过',3,'2026-03-14 20:51:24',1,'2026-03-14 20:51:24');
insert into user(user_group,username,nickname,password,avatar) values ('普通用户','yonghu2','yonghu2','asd123','/api/upload/default_avatar.jpg');
insert into `ordinary_user` values (3,'林娜','67','用户性别3','已通过',4,'2026-03-14 20:51:24',1,'2026-03-14 20:51:24');
insert into user(user_group,username,nickname,password,avatar) values ('普通用户','yonghu3','yonghu3','asd123','/api/upload/default_avatar.jpg');

DROP TABLE IF EXISTS `course_type`;
CREATE TABLE `course_type`(course_type_id int(11) NOT NULL AUTO_INCREMENT COMMENT '课程类型ID',
`course_type` varchar(64) comment '课程类型',
`create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
`create_by` int(11) DEFAULT '1' NOT NULL comment '创建用户ID',
`update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
PRIMARY KEY (course_type_id))ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 comment '课程类型';
insert into `course_type` values (1,'中医诊断学','2026-03-14 20:51:24',1,'2026-03-14 20:51:24');
insert into `course_type` values (2,'针灸学','2026-03-14 20:51:24',1,'2026-03-14 20:51:24');
insert into `course_type` values (3,'中医内科学','2026-03-14 20:51:24',1,'2026-03-14 20:51:24');
insert into `course_type` values (4,'中医外科学','2026-03-14 20:51:24',1,'2026-03-14 20:51:24');
insert into `course_type` values (5,'中药学','2026-03-14 20:51:24',1,'2026-03-14 20:51:24');
insert into `course_type` values (6,'中医骨伤科学','2026-03-14 20:51:24',1,'2026-03-14 20:51:24');
insert into `course_type` values (7,'中医妇科学','2026-03-14 20:51:24',1,'2026-03-14 20:51:24');
insert into `course_type` values (8,'方剂学','2026-03-14 20:51:24',1,'2026-03-14 20:51:24');
insert into `course_type` values (9,'中医养生学','2026-03-14 20:51:24',1,'2026-03-14 20:51:24');
insert into `course_type` values (10,'推拿学','2026-03-14 20:51:24',1,'2026-03-14 20:51:24');
insert into `course_type` values (11,'中医儿科学','2026-03-14 20:51:24',1,'2026-03-14 20:51:24');
insert into `course_type` values (12,'中医基础理论','2026-03-14 20:51:24',1,'2026-03-14 20:51:24');

DROP TABLE IF EXISTS `online_learning`;
CREATE TABLE `online_learning`(online_learning_id int(11) NOT NULL AUTO_INCREMENT COMMENT '在线学习ID',
`course_name` varchar(64) comment '课程名称',
`course_type` varchar(64) comment '课程类型',
`cover_image` varchar(255) comment '封面图片',
`release_date` date comment '发布日期',
`course_introduction` longtext comment '课程介绍',
`praise_len` int(11) DEFAULT 0 NOT NULL comment '点赞数',
`collect_len` int(11) DEFAULT 0 NOT NULL comment '收藏数',
`comment_len` int(11) DEFAULT 0 NOT NULL comment '评论数',
`check_item` longtext comment '检查项',
`create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
`create_by` int(11) DEFAULT '1' NOT NULL comment '创建用户ID',
`update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
PRIMARY KEY (online_learning_id))ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 comment '在线学习';
insert into `online_learning` values (1,'中医妇科学','中药学','/api/upload/1889864182006808577.jpg','2026-03-14','此处可上传文字、图片、视频、超链接等内容区1',548,948,0,'','2026-03-14 20:51:24',1,'2026-03-14 20:51:24');
insert into `online_learning` values (2,'推拿学','中医骨伤科学','/api/upload/1889864239032565760.jpg','2026-03-14','此处可上传文字、图片、视频、超链接等内容区2',717,491,0,'','2026-03-14 20:51:24',1,'2026-03-14 20:51:24');
insert into `online_learning` values (3,'针灸学','中医诊断学','/api/upload/1889864222121132032.jpg','2026-03-14','此处可上传文字、图片、视频、超链接等内容区3',376,110,0,'','2026-03-14 20:51:24',1,'2026-03-14 20:51:24');
insert into `online_learning` values (4,'方剂学','中医养生学','/api/upload/1889864087777574912.jpg','2026-03-14','此处可上传文字、图片、视频、超链接等内容区4',860,158,0,'','2026-03-14 20:51:24',1,'2026-03-14 20:51:24');
insert into `online_learning` values (5,'中药学','针灸学','/api/upload/1889864119364878336.jpg','2026-03-14','此处可上传文字、图片、视频、超链接等内容区5',307,299,0,'','2026-03-14 20:51:24',1,'2026-03-14 20:51:24');
insert into `online_learning` values (6,'中医内科学','推拿学','/api/upload/1889864203099963393.jpg','2026-03-14','此处可上传文字、图片、视频、超链接等内容区6',886,358,0,'','2026-03-14 20:51:24',1,'2026-03-14 20:51:24');
insert into `online_learning` values (7,'经络腧穴学','中医内科学','/api/upload/1889864163585425409.jpg','2026-03-14','此处可上传文字、图片、视频、超链接等内容区7',363,435,0,'','2026-03-14 20:51:24',1,'2026-03-14 20:51:24');
insert into `online_learning` values (8,'中医养生学','中医外科学','/api/upload/1889864133415796736.jpg','2026-03-14','此处可上传文字、图片、视频、超链接等内容区8',435,953,0,'','2026-03-14 20:51:24',1,'2026-03-14 20:51:24');
insert into `online_learning` values (9,'温病学','方剂学','/api/upload/1889864275283935233.jpg','2026-03-14','此处可上传文字、图片、视频、超链接等内容区9',96,394,0,'','2026-03-14 20:51:24',1,'2026-03-14 20:51:24');
insert into `online_learning` values (10,'中医儿科学','中医儿科学','/api/upload/1889864148183941121.jpg','2026-03-14','此处可上传文字、图片、视频、超链接等内容区10',391,739,0,'','2026-03-14 20:51:24',1,'2026-03-14 20:51:24');
insert into `online_learning` values (11,'中医诊断学','中医妇科学','/api/upload/1889864104949055488.jpg','2026-03-14','此处可上传文字、图片、视频、超链接等内容区11',738,638,0,'','2026-03-14 20:51:24',1,'2026-03-14 20:51:24');
insert into `online_learning` values (12,'中医基础理论','中医基础理论','/api/upload/1889864074087366657.jpg','2026-03-14','此处可上传文字、图片、视频、超链接等内容区12',342,376,0,'','2026-03-14 20:51:24',1,'2026-03-14 20:51:24');

DROP TABLE IF EXISTS `class_nameics_of_traditional_chinese_medicine`;
CREATE TABLE `class_nameics_of_traditional_chinese_medicine`(class_nameics_of_traditional_chinese_medicine_id int(11) NOT NULL AUTO_INCREMENT COMMENT '中医典籍ID',
`name_of_class_nameics` varchar(64) comment '典籍名称',
`class_nameification_of_class_nameical_books` varchar(64) comment '典籍分类',
`cover_image` varchar(255) comment '封面图片',
`annexes_of_class_nameical_books` varchar(255) comment '典籍附件',
`book_author` varchar(64) comment '典籍作者',
`book_age` varchar(64) comment '成书年代',
`main_contents` text comment '主要内容',
`academic_value` longtext comment '学术价值',
`praise_len` int(11) DEFAULT 0 NOT NULL comment '点赞数',
`collect_len` int(11) DEFAULT 0 NOT NULL comment '收藏数',
`comment_len` int(11) DEFAULT 0 NOT NULL comment '评论数',
`create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
`create_by` int(11) DEFAULT '1' NOT NULL comment '创建用户ID',
`update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
PRIMARY KEY (class_nameics_of_traditional_chinese_medicine_id))ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 comment '中医典籍';
insert into `class_nameics_of_traditional_chinese_medicine` values (1,'《难经》','本草','/api/upload/1889861945012518913.jpg','','钱乙','公元前221年','主要内容1','此处可上传文字、图片、视频、超链接等内容区1',114,859,0,'2026-03-14 20:51:25',1,'2026-03-14 20:51:25');
insert into `class_nameics_of_traditional_chinese_medicine` values (2,'《针灸甲乙经》','医案医话医论','/api/upload/1889861963773640705.jpg','','吴鞠通','公元800年','主要内容2','此处可上传文字、图片、视频、超链接等内容区2',274,374,0,'2026-03-14 20:51:25',1,'2026-03-14 20:51:25');
insert into `class_nameics_of_traditional_chinese_medicine` values (3,'《金匮要略》','诊法','/api/upload/1889860928262897665.jpg','','葛洪','1320年','主要内容3','此处可上传文字、图片、视频、超链接等内容区3',528,564,0,'2026-03-14 20:51:25',1,'2026-03-14 20:51:25');
insert into `class_nameics_of_traditional_chinese_medicine` values (4,'《本草纲目》','其他','/api/upload/1889861068939853824.jpg','','孙思邈','1789年','主要内容4','此处可上传文字、图片、视频、超链接等内容区4',756,196,0,'2026-03-14 20:51:25',1,'2026-03-14 20:51:25');
insert into `class_nameics_of_traditional_chinese_medicine` values (5,'《外台秘要》','伤寒金匮','/api/upload/1889862115791994880.jpg','','皇甫谧','1984年','主要内容5','此处可上传文字、图片、视频、超链接等内容区5',470,266,0,'2026-03-14 20:51:25',1,'2026-03-14 20:51:25');
insert into `class_nameics_of_traditional_chinese_medicine` values (6,'《千金要方》','临证各科','/api/upload/1889861930542170112.jpg','','李时珍','公元1世纪','主要内容6','此处可上传文字、图片、视频、超链接等内容区6',373,82,0,'2026-03-14 20:51:25',1,'2026-03-14 20:51:25');
insert into `class_nameics_of_traditional_chinese_medicine` values (7,'《神农本草经》','综合性著作','/api/upload/1889860975629172737.jpg','','王焘','1666年','主要内容7','此处可上传文字、图片、视频、超链接等内容区7',750,423,0,'2026-03-14 20:51:25',1,'2026-03-14 20:51:25');
insert into `class_nameics_of_traditional_chinese_medicine` values (8,'《医林改错》','方书','/api/upload/1889861901827964928.jpg','','岐伯','1925年','主要内容8','此处可上传文字、图片、视频、超链接等内容区8',262,118,0,'2026-03-14 20:51:25',1,'2026-03-14 20:51:25');
insert into `class_nameics_of_traditional_chinese_medicine` values (9,'《脉经》','养生','/api/upload/1889860960550649857.jpg','','朱震亨','1850年','主要内容9','此处可上传文字、图片、视频、超链接等内容区9',856,191,0,'2026-03-14 20:51:25',1,'2026-03-14 20:51:25');
insert into `class_nameics_of_traditional_chinese_medicine` values (10,'《温病条辨》','基础理论','/api/upload/1889861915736276993.jpg','','张仲景','1100年','主要内容10','此处可上传文字、图片、视频、超链接等内容区10',618,142,0,'2026-03-14 20:51:25',1,'2026-03-14 20:51:25');
insert into `class_nameics_of_traditional_chinese_medicine` values (11,'《伤寒杂病论》','针灸推拿','/api/upload/1889860942305427457.jpg','','华佗','1500年','主要内容11','此处可上传文字、图片、视频、超链接等内容区11',688,26,0,'2026-03-14 20:51:25',1,'2026-03-14 20:51:25');
insert into `class_nameics_of_traditional_chinese_medicine` values (12,'《灵枢素问》','医经','/api/upload/1889860914115510273.jpg','','黄帝','公元前5世纪','主要内容12','此处可上传文字、图片、视频、超链接等内容区12',828,358,0,'2026-03-14 20:51:25',1,'2026-03-14 20:51:25');

DROP TABLE IF EXISTS `type_of_traditional_chinese_medicine`;
CREATE TABLE `type_of_traditional_chinese_medicine`(type_of_traditional_chinese_medicine_id int(11) NOT NULL AUTO_INCREMENT COMMENT '中医类型ID',
`type_of_traditional_chinese_medicine` varchar(64) comment '中医类型',
`create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
`create_by` int(11) DEFAULT '1' NOT NULL comment '创建用户ID',
`update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
PRIMARY KEY (type_of_traditional_chinese_medicine_id))ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 comment '中医类型';
insert into `type_of_traditional_chinese_medicine` values (1,'特禀质','2026-03-14 20:51:25',1,'2026-03-14 20:51:25');
insert into `type_of_traditional_chinese_medicine` values (2,'血虚质','2026-03-14 20:51:25',1,'2026-03-14 20:51:25');
insert into `type_of_traditional_chinese_medicine` values (3,'痰湿质','2026-03-14 20:51:25',1,'2026-03-14 20:51:25');
insert into `type_of_traditional_chinese_medicine` values (4,'血燥质','2026-03-14 20:51:25',1,'2026-03-14 20:51:25');
insert into `type_of_traditional_chinese_medicine` values (5,'阳盛质','2026-03-14 20:51:25',1,'2026-03-14 20:51:25');
insert into `type_of_traditional_chinese_medicine` values (6,'血瘀质','2026-03-14 20:51:25',1,'2026-03-14 20:51:25');
insert into `type_of_traditional_chinese_medicine` values (7,'阳虚质','2026-03-14 20:51:25',1,'2026-03-14 20:51:25');
insert into `type_of_traditional_chinese_medicine` values (8,'湿热质','2026-03-14 20:51:25',1,'2026-03-14 20:51:25');
insert into `type_of_traditional_chinese_medicine` values (9,'气郁质','2026-03-14 20:51:25',1,'2026-03-14 20:51:25');
insert into `type_of_traditional_chinese_medicine` values (10,'平和质','2026-03-14 20:51:25',1,'2026-03-14 20:51:25');
insert into `type_of_traditional_chinese_medicine` values (11,'气虚质','2026-03-14 20:51:25',1,'2026-03-14 20:51:25');
insert into `type_of_traditional_chinese_medicine` values (12,'阴虚质','2026-03-14 20:51:25',1,'2026-03-14 20:51:25');

DROP TABLE IF EXISTS `propaganda_of_traditional_chinese_medicine`;
CREATE TABLE `propaganda_of_traditional_chinese_medicine`(propaganda_of_traditional_chinese_medicine_id int(11) NOT NULL AUTO_INCREMENT COMMENT '中医宣传ID',
`title_name` varchar(64) comment '标题名称',
`type_of_traditional_chinese_medicine` varchar(64) comment '中医类型',
`cover_image` varchar(255) comment '封面图片',
`promotional_vuser_ideo` varchar(255) comment '宣传视频',
`release_date` date comment '发布日期',
`main_contents` longtext comment '主要内容',
`praise_len` int(11) DEFAULT 0 NOT NULL comment '点赞数',
`collect_len` int(11) DEFAULT 0 NOT NULL comment '收藏数',
`comment_len` int(11) DEFAULT 0 NOT NULL comment '评论数',
`create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
`create_by` int(11) DEFAULT '1' NOT NULL comment '创建用户ID',
`update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
PRIMARY KEY (propaganda_of_traditional_chinese_medicine_id))ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 comment '中医宣传';
insert into `propaganda_of_traditional_chinese_medicine` values (1,'阴阳平衡，百病不生','气虚质','/api/upload/1880160650408230912.jpg','','2026-03-14','此处可上传文字、图片、视频、超链接等内容区1',57,389,0,'2026-03-14 20:51:25',1,'2026-03-14 20:51:25');
insert into `propaganda_of_traditional_chinese_medicine` values (2,'天人合一，养生之道','湿热质','/api/upload/1880160572780052481.jpg','','2026-03-14','此处可上传文字、图片、视频、超链接等内容区2',555,720,0,'2026-03-14 20:51:25',1,'2026-03-14 20:51:25');
insert into `propaganda_of_traditional_chinese_medicine` values (3,'传承国粹，守护健康','血虚质','/api/upload/1880160600034639873.jpg','','2026-03-14','此处可上传文字、图片、视频、超链接等内容区3',604,796,0,'2026-03-14 20:51:25',1,'2026-03-14 20:51:25');
insert into `propaganda_of_traditional_chinese_medicine` values (4,'调理身心，中医有方','气郁质','/api/upload/1880161022463967232.jpg','','2026-03-14','此处可上传文字、图片、视频、超链接等内容区4',94,538,0,'2026-03-14 20:51:25',1,'2026-03-14 20:51:25');
insert into `propaganda_of_traditional_chinese_medicine` values (5,'经络通畅，气血充盈','血燥质','/api/upload/1880160556942360577.jpg','','2026-03-14','此处可上传文字、图片、视频、超链接等内容区5',717,7,0,'2026-03-14 20:51:25',1,'2026-03-14 20:51:25');
insert into `propaganda_of_traditional_chinese_medicine` values (6,'药食同源，滋养生命','阳虚质','/api/upload/1880160607232065537.jpg','','2026-03-14','此处可上传文字、图片、视频、超链接等内容区6',755,773,0,'2026-03-14 20:51:25',1,'2026-03-14 20:51:25');
insert into `propaganda_of_traditional_chinese_medicine` values (7,'草本精华，焕发活力','痰湿质','/api/upload/1880160628115505152.jpg','','2026-03-14','此处可上传文字、图片、视频、超链接等内容区7',797,42,0,'2026-03-14 20:51:25',1,'2026-03-14 20:51:25');
insert into `propaganda_of_traditional_chinese_medicine` values (8,'古法今用，疗效说话','血瘀质','/api/upload/1880160657739874305.jpg','','2026-03-14','此处可上传文字、图片、视频、超链接等内容区8',969,497,0,'2026-03-14 20:51:25',1,'2026-03-14 20:51:25');
insert into `propaganda_of_traditional_chinese_medicine` values (9,'治未病先，中医之道','平和质','/api/upload/1880160564383055872.jpg','','2026-03-14','此处可上传文字、图片、视频、超链接等内容区9',594,570,0,'2026-03-14 20:51:25',1,'2026-03-14 20:51:25');
insert into `propaganda_of_traditional_chinese_medicine` values (10,'望闻问切，精准调理','阳盛质','/api/upload/1880160638563516417.jpg','','2026-03-14','此处可上传文字、图片、视频、超链接等内容区10',267,53,0,'2026-03-14 20:51:25',1,'2026-03-14 20:51:25');
insert into `propaganda_of_traditional_chinese_medicine` values (11,'千年智慧，自然疗法','特禀质','/api/upload/1880160615364820992.jpg','','2026-03-14','此处可上传文字、图片、视频、超链接等内容区11',604,78,0,'2026-03-14 20:51:25',1,'2026-03-14 20:51:25');
insert into `propaganda_of_traditional_chinese_medicine` values (12,'中医养生，健康一生','阴虚质','/api/upload/1880160548562141185.jpg','','2026-03-14','此处可上传文字、图片、视频、超链接等内容区12',819,561,0,'2026-03-14 20:51:25',1,'2026-03-14 20:51:25');

DROP TABLE IF EXISTS `master_lecture_hall`;
CREATE TABLE `master_lecture_hall`(master_lecture_hall_id int(11) NOT NULL AUTO_INCREMENT COMMENT '名师讲堂ID',
`title_name` varchar(64) comment '标题名称',
`name_of_instructor` varchar(64) comment '讲师姓名',
`cover_image` varchar(255) comment '封面图片',
`vuser_ideo_content` varchar(255) comment '视频内容',
`release_date` date comment '发布日期',
`introduction_of_lecture_hall` longtext comment '讲堂简介',
`praise_len` int(11) DEFAULT 0 NOT NULL comment '点赞数',
`collect_len` int(11) DEFAULT 0 NOT NULL comment '收藏数',
`comment_len` int(11) DEFAULT 0 NOT NULL comment '评论数',
`create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
`create_by` int(11) DEFAULT '1' NOT NULL comment '创建用户ID',
`update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
PRIMARY KEY (master_lecture_hall_id))ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 comment '名师讲堂';
insert into `master_lecture_hall` values (1,'经络探秘：气血运行的奥秘','周涛','/api/upload/1898939758906703873.jpg','','2026-03-14','此处可上传文字、图片、视频、超链接等内容区1',983,95,0,'2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `master_lecture_hall` values (2,'针灸入门：传统疗法的现代应用','孙悦','/api/upload/1898940523561877505.jpg','','2026-03-14','此处可上传文字、图片、视频、超链接等内容区2',25,251,0,'2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `master_lecture_hall` values (3,'亚健康调理：中医视角下的预防与改善','黄磊','/api/upload/1898939677121970177.jpg','','2026-03-14','此处可上传文字、图片、视频、超链接等内容区3',54,824,0,'2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `master_lecture_hall` values (4,'阴阳平衡与体质调理','马超','/api/upload/1898939816091844608.jpg','','2026-03-14','此处可上传文字、图片、视频、超链接等内容区4',946,692,0,'2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `master_lecture_hall` values (5,'中医美容：内在调理与外在养护','李娜','/api/upload/1898939799687921664.jpg','','2026-03-14','此处可上传文字、图片、视频、超链接等内容区5',17,424,0,'2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `master_lecture_hall` values (6,'拔罐刮痧：传统外治法的科学解读','王芳','/api/upload/1898939782684213249.jpg','','2026-03-14','此处可上传文字、图片、视频、超链接等内容区6',642,289,0,'2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `master_lecture_hall` values (7,'五脏六腑的功能与养护','赵静','/api/upload/1898939898581221376.jpg','','2026-03-14','此处可上传文字、图片、视频、超链接等内容区7',558,122,0,'2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `master_lecture_hall` values (8,'中药入门：常用药材与家庭应用','吴迪','/api/upload/1898939876661788673.jpg','','2026-03-14','此处可上传文字、图片、视频、超链接等内容区8',512,154,0,'2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `master_lecture_hall` values (9,'四季养生：春夏秋冬的调养法则','刘洋','/api/upload/1898939848392179713.jpg','','2026-03-14','此处可上传文字、图片、视频、超链接等内容区9',432,53,0,'2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `master_lecture_hall` values (10,'中医食疗：吃出健康的智慧','陈明','/api/upload/1898939924799815680.jpg','','2026-03-14','此处可上传文字、图片、视频、超链接等内容区10',192,924,0,'2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `master_lecture_hall` values (11,'情志养生：情绪与健康的内在联系','郑洁','/api/upload/1898940535935074304.jpg','','2026-03-14','此处可上传文字、图片、视频、超链接等内容区11',246,254,0,'2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `master_lecture_hall` values (12,'中医养生智慧：顺应自然的健康之道','张伟','/api/upload/1898939645283008513.jpg','','2026-03-14','此处可上传文字、图片、视频、超链接等内容区12',131,281,0,'2026-03-14 20:51:26',1,'2026-03-14 20:51:26');

DROP TABLE IF EXISTS `inheritance_activities`;
CREATE TABLE `inheritance_activities`(inheritance_activities_id int(11) NOT NULL AUTO_INCREMENT COMMENT '传承活动ID',
`activity_name` varchar(64) comment '活动名称',
`activity_type` varchar(64) comment '活动类型',
`cover_image` varchar(255) comment '封面图片',
`activity_time` varchar(64) comment '活动时间',
`activity_location` varchar(64) comment '活动地点',
`activity_introduction` longtext comment '活动介绍',
`praise_len` int(11) DEFAULT 0 NOT NULL comment '点赞数',
`collect_len` int(11) DEFAULT 0 NOT NULL comment '收藏数',
`comment_len` int(11) DEFAULT 0 NOT NULL comment '评论数',
`enrollment_information_limit_times` int(8) DEFAULT 0 NOT NULL comment '报名限制次数',
`create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
`create_by` int(11) DEFAULT '1' NOT NULL comment '创建用户ID',
`update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
PRIMARY KEY (inheritance_activities_id))ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 comment '传承活动';
insert into `inheritance_activities` values (1,'本草溯源采药游','中医四季养生指导','/api/upload/1880160650408230912.jpg','14:15','太极公园','此处可上传文字、图片、视频、超链接等内容区1',485,907,0,0,'2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `inheritance_activities` values (2,'耳穴埋豆降压课','中医经典诵读会','/api/upload/1880160572780052481.jpg','11:30','中医学校','此处可上传文字、图片、视频、超链接等内容区2',495,60,0,0,'2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `inheritance_activities` values (3,'中医智慧助眠沙龙','中药辨识体验','/api/upload/1880160564383055872.jpg','22:40','健康管理中心','此处可上传文字、图片、视频、超链接等内容区3',630,696,0,0,'2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `inheritance_activities` values (4,'小儿推拿护苗行动','药膳食疗制作','/api/upload/1880160615364820992.jpg','19:20','中医诊所','此处可上传文字、图片、视频、超链接等内容区4',417,701,0,0,'2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `inheritance_activities` values (5,'经络探秘养生营','中医音乐疗法体验','/api/upload/1880160607232065537.jpg','17:30','社区健康中心','此处可上传文字、图片、视频、超链接等内容区5',589,47,0,0,'2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `inheritance_activities` values (6,'五禽戏传承工坊','八段锦功法练习','/api/upload/1880160556942360577.jpg','21:10','中医养生馆','此处可上传文字、图片、视频、超链接等内容区6',561,417,0,0,'2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `inheritance_activities` values (7,'情志养生读书会','传统中药炮制观摩','/api/upload/1880161022463967232.jpg','10:30','医院中医科','此处可上传文字、图片、视频、超链接等内容区7',519,371,0,0,'2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `inheritance_activities` values (8,'香囊辟秽手作会','经络穴位按摩教学','/api/upload/1880160600034639873.jpg','20:00','针灸馆','此处可上传文字、图片、视频、超链接等内容区8',775,348,0,0,'2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `inheritance_activities` values (9,'四季药膳厨房','中医体质辨识咨询','/api/upload/1880160628115505152.jpg','8:00','中医文化博物馆','此处可上传文字、图片、视频、超链接等内容区9',7,433,0,0,'2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `inheritance_activities` values (10,'太极阴阳调和班','拔罐刮痧体验','/api/upload/1880160657739874305.jpg','15:00','中药材种植园','此处可上传文字、图片、视频、超链接等内容区10',673,954,0,0,'2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `inheritance_activities` values (11,'古法艾灸体验坊','中医情志调养沙龙','/api/upload/1880160638563516417.jpg','16:45','中医推拿馆','此处可上传文字、图片、视频、超链接等内容区11',242,91,0,0,'2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `inheritance_activities` values (12,'杏林春暖义诊行','中医养生讲座','/api/upload/1880160548562141185.jpg','9:00','中药房','此处可上传文字、图片、视频、超链接等内容区12',932,171,0,0,'2026-03-14 20:51:26',1,'2026-03-14 20:51:26');

DROP TABLE IF EXISTS `enrollment_information`;
CREATE TABLE `enrollment_information`(enrollment_information_id int(11) NOT NULL AUTO_INCREMENT COMMENT '报名信息ID',
`activity_name` varchar(64) comment '活动名称',
`activity_type` varchar(64) comment '活动类型',
`activity_time` varchar(64) comment '活动时间',
`activity_location` varchar(64) comment '活动地点',
`ordinary_user` int(11) DEFAULT 0 comment '普通用户',
`user_name` varchar(64) comment '用户姓名',
`registration_date` date comment '报名日期',
`registration_remarks` text comment '报名备注',
`examine_state` varchar(16) DEFAULT '未审核' NOT NULL comment '审核状态',
`examine_reply` varchar(255) DEFAULT '' comment '审核回复',
`create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
`create_by` int(11) DEFAULT '1' NOT NULL comment '创建用户ID',
`update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
PRIMARY KEY (enrollment_information_id))ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 comment '报名信息';
insert into `enrollment_information` values (1,'太极阴阳调和班','中医体质辨识咨询','15:00','社区健康中心',0,'张伟','2026-03-14','报名备注1','已通过','','2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `enrollment_information` values (2,'五禽戏传承工坊','八段锦功法练习','22:40','中医养生馆',0,'林娜','2026-03-14','报名备注2','已通过','','2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `enrollment_information` values (3,'四季药膳厨房','中医经典诵读会','16:45','医院中医科',0,'吴雪','2026-03-14','报名备注3','已通过','','2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `enrollment_information` values (4,'中医智慧助眠沙龙','中医情志调养沙龙','17:30','太极公园',0,'陈静','2026-03-14','报名备注4','已通过','','2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `enrollment_information` values (5,'小儿推拿护苗行动','传统中药炮制观摩','8:00','中医学校',0,'黄俊','2026-03-14','报名备注5','已通过','','2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `enrollment_information` values (6,'经络探秘养生营','拔罐刮痧体验','10:30','针灸馆',0,'王芳','2026-03-14','报名备注6','已通过','','2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `enrollment_information` values (7,'耳穴埋豆降压课','中医四季养生指导','11:30','中医诊所',0,'孙悦','2026-03-14','报名备注7','已通过','','2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `enrollment_information` values (8,'古法艾灸体验坊','中药辨识体验','14:15','中药材种植园',0,'刘洋','2026-03-14','报名备注8','已通过','','2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `enrollment_information` values (9,'情志养生读书会','经络穴位按摩教学','19:20','中医推拿馆',0,'徐强','2026-03-14','报名备注9','已通过','','2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `enrollment_information` values (10,'本草溯源采药游','中医音乐疗法体验','21:10','健康管理中心',0,'周涛','2026-03-14','报名备注10','已通过','','2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `enrollment_information` values (11,'香囊辟秽手作会','药膳食疗制作','20:00','中医文化博物馆',0,'赵磊','2026-03-14','报名备注11','已通过','','2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `enrollment_information` values (12,'杏林春暖义诊行','中医养生讲座','9:00','中药房',0,'李明','2026-03-14','报名备注12','已通过','','2026-03-14 20:51:26',1,'2026-03-14 20:51:26');

DROP TABLE IF EXISTS `learning_record`;
CREATE TABLE `learning_record`(learning_record_id int(11) NOT NULL AUTO_INCREMENT COMMENT '学习记录ID',
`ordinary_user` int(11) DEFAULT 0 comment '普通用户',
`user_name` varchar(64) comment '用户姓名',
`learning_name` varchar(64) comment '学习名称',
`learning_duration` varchar(64) comment '学习时长',
`types_of_learning` varchar(64) comment '学习类型',
`study_date` date comment '学习日期',
`learning_notes` text comment '学习备注',
`create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
`create_by` int(11) DEFAULT '1' NOT NULL comment '创建用户ID',
`update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
PRIMARY KEY (learning_record_id))ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 comment '学习记录';
insert into `learning_record` values (1,0,'刘洋','阴阳调和之道','2小时','学习类型1','2026-03-14','学习备注1','2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `learning_record` values (2,0,'吴雪','经络解密','5小时','学习类型2','2026-03-14','学习备注2','2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `learning_record` values (3,0,'赵磊','四时养生智慧','1.5小时','学习类型3','2026-03-14','学习备注3','2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `learning_record` values (4,0,'陈静','方剂寻踪','45分钟','学习类型4','2026-03-14','学习备注4','2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `learning_record` values (5,0,'周涛','脉诊精要','3小时','学习类型5','2026-03-14','学习备注5','2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `learning_record` values (6,0,'王芳','气血津液学说','30分钟','学习类型6','2026-03-14','学习备注6','2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `learning_record` values (7,0,'黄俊','本草纲目研习','3.5小时','学习类型7','2026-03-14','学习备注7','2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `learning_record` values (8,0,'张伟','五脏六腑养生','4.5小时','学习类型8','2026-03-14','学习备注8','2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `learning_record` values (9,0,'林娜','伤寒论精解','2.5小时','学习类型9','2026-03-14','学习备注9','2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `learning_record` values (10,0,'孙悦','金匮要略探微','1小时','学习类型10','2026-03-14','学习备注10','2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `learning_record` values (11,0,'徐强','针灸奥秘','4小时','学习类型11','2026-03-14','学习备注11','2026-03-14 20:51:26',1,'2026-03-14 20:51:26');
insert into `learning_record` values (12,0,'李明','岐黄探秘','15分钟','学习类型12','2026-03-14','学习备注12','2026-03-14 20:51:26',1,'2026-03-14 20:51:26');

ALTER TABLE `enrollment_information` ADD COLUMN extra text comment '额外信息', ADD COLUMN source_table varchar(255) comment '来源表', ADD COLUMN source_id int(10) DEFAULT 0 comment '来源ID', ADD COLUMN source_user_id int(10) DEFAULT 0 comment '来源用户';
insert into `auth` values ('1','管理员','普通用户','ordinary_user','普通用户','/ordinary_user/table','','0','','_blank','1','1','1','1','user_name,user_age,user_gender','user_name,user_age,user_gender','user_name,user_age,user_gender',null,'0','{"figure":true}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('2','管理员','普通用户','ordinary_user','用户详情','/ordinary_user/view','','0','','_blank','1','1','1','1','user_name,user_age,user_gender','user_name,user_age,user_gender','user_name,user_age,user_gender',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('3','管理员','课程类型','course_type','课程类型','/course_type/table','','0','','_blank','1','1','1','1','course_type','course_type','course_type',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('4','管理员','课程类型','course_type','类型详情','/course_type/view','','0','','_blank','1','1','1','1','course_type','course_type','course_type',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('5','管理员','在线学习','online_learning','在线学习','/online_learning/table','','0','','_blank','1','1','1','1','course_name,course_type,cover_image,release_date,course_introduction','course_name,course_type,cover_image,release_date,course_introduction','course_name,course_type,cover_image,release_date,course_introduction',null,'0','{"can_show_comment":true}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('6','管理员','在线学习','online_learning','学习详情','/online_learning/view','','0','','_blank','1','1','1','1','course_name,course_type,cover_image,release_date,course_introduction','course_name,course_type,cover_image,release_date,course_introduction','course_name,course_type,cover_image,release_date,course_introduction',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('7','管理员','在线学习','online_learning','在线学习','/online_learning/list','','0','top','_blank','1','1','1','1','course_name,course_type,cover_image,release_date,course_introduction','course_name,course_type,cover_image,release_date,course_introduction','course_name,course_type,cover_image,release_date,course_introduction',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('8','管理员','在线学习','online_learning','学习详情','/online_learning/details','','0','','_blank','1','1','1','1','course_name,course_type,cover_image,release_date,course_introduction','course_name,course_type,cover_image,release_date,course_introduction','course_name,course_type,cover_image,release_date,course_introduction',null,'0','{"can_comment":true,"can_show_comment":true}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('9','管理员','中医典籍','class_nameics_of_traditional_chinese_medicine','中医典籍','/class_nameics_of_traditional_chinese_medicine/table','','0','','_blank','1','1','1','1','name_of_class_nameics,class_nameification_of_class_nameical_books,cover_image,annexes_of_class_nameical_books,book_author,book_age,main_contents,academic_value','name_of_class_nameics,class_nameification_of_class_nameical_books,cover_image,annexes_of_class_nameical_books,book_author,book_age,main_contents,academic_value','name_of_class_nameics,class_nameification_of_class_nameical_books,cover_image,annexes_of_class_nameical_books,book_author,book_age,main_contents,academic_value',null,'0','{"can_show_comment":true}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('10','管理员','中医典籍','class_nameics_of_traditional_chinese_medicine','典籍详情','/class_nameics_of_traditional_chinese_medicine/view','','0','','_blank','1','1','1','1','name_of_class_nameics,class_nameification_of_class_nameical_books,cover_image,annexes_of_class_nameical_books,book_author,book_age,main_contents,academic_value','name_of_class_nameics,class_nameification_of_class_nameical_books,cover_image,annexes_of_class_nameical_books,book_author,book_age,main_contents,academic_value','name_of_class_nameics,class_nameification_of_class_nameical_books,cover_image,annexes_of_class_nameical_books,book_author,book_age,main_contents,academic_value',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('11','管理员','中医典籍','class_nameics_of_traditional_chinese_medicine','中医典籍','/class_nameics_of_traditional_chinese_medicine/list','','0','top','_blank','1','1','1','1','name_of_class_nameics,class_nameification_of_class_nameical_books,cover_image,annexes_of_class_nameical_books,book_author,book_age,main_contents,academic_value','name_of_class_nameics,class_nameification_of_class_nameical_books,cover_image,annexes_of_class_nameical_books,book_author,book_age,main_contents,academic_value','name_of_class_nameics,class_nameification_of_class_nameical_books,cover_image,annexes_of_class_nameical_books,book_author,book_age,main_contents,academic_value',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('12','管理员','中医典籍','class_nameics_of_traditional_chinese_medicine','典籍详情','/class_nameics_of_traditional_chinese_medicine/details','','0','','_blank','1','1','1','1','name_of_class_nameics,class_nameification_of_class_nameical_books,cover_image,annexes_of_class_nameical_books,book_author,book_age,main_contents,academic_value','name_of_class_nameics,class_nameification_of_class_nameical_books,cover_image,annexes_of_class_nameical_books,book_author,book_age,main_contents,academic_value','name_of_class_nameics,class_nameification_of_class_nameical_books,cover_image,annexes_of_class_nameical_books,book_author,book_age,main_contents,academic_value',null,'0','{"can_comment":true,"can_show_comment":true}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('13','管理员','中医类型','type_of_traditional_chinese_medicine','中医类型','/type_of_traditional_chinese_medicine/table','','0','','_blank','1','1','1','1','type_of_traditional_chinese_medicine','type_of_traditional_chinese_medicine','type_of_traditional_chinese_medicine',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('14','管理员','中医类型','type_of_traditional_chinese_medicine','类型详情','/type_of_traditional_chinese_medicine/view','','0','','_blank','1','1','1','1','type_of_traditional_chinese_medicine','type_of_traditional_chinese_medicine','type_of_traditional_chinese_medicine',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('15','管理员','中医宣传','propaganda_of_traditional_chinese_medicine','中医宣传','/propaganda_of_traditional_chinese_medicine/table','','0','','_blank','1','1','1','1','title_name,type_of_traditional_chinese_medicine,cover_image,promotional_vuser_ideo,release_date,main_contents','title_name,type_of_traditional_chinese_medicine,cover_image,promotional_vuser_ideo,release_date,main_contents','title_name,type_of_traditional_chinese_medicine,cover_image,promotional_vuser_ideo,release_date,main_contents',null,'0','{"can_show_comment":true}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('16','管理员','中医宣传','propaganda_of_traditional_chinese_medicine','宣传详情','/propaganda_of_traditional_chinese_medicine/view','','0','','_blank','1','1','1','1','title_name,type_of_traditional_chinese_medicine,cover_image,promotional_vuser_ideo,release_date,main_contents','title_name,type_of_traditional_chinese_medicine,cover_image,promotional_vuser_ideo,release_date,main_contents','title_name,type_of_traditional_chinese_medicine,cover_image,promotional_vuser_ideo,release_date,main_contents',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('17','管理员','中医宣传','propaganda_of_traditional_chinese_medicine','中医宣传','/propaganda_of_traditional_chinese_medicine/list','','0','top','_blank','1','1','1','1','title_name,type_of_traditional_chinese_medicine,cover_image,promotional_vuser_ideo,release_date,main_contents','title_name,type_of_traditional_chinese_medicine,cover_image,promotional_vuser_ideo,release_date,main_contents','title_name,type_of_traditional_chinese_medicine,cover_image,promotional_vuser_ideo,release_date,main_contents',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('18','管理员','中医宣传','propaganda_of_traditional_chinese_medicine','宣传详情','/propaganda_of_traditional_chinese_medicine/details','','0','','_blank','1','1','1','1','title_name,type_of_traditional_chinese_medicine,cover_image,promotional_vuser_ideo,release_date,main_contents','title_name,type_of_traditional_chinese_medicine,cover_image,promotional_vuser_ideo,release_date,main_contents','title_name,type_of_traditional_chinese_medicine,cover_image,promotional_vuser_ideo,release_date,main_contents',null,'0','{"can_comment":true,"can_show_comment":true}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('19','管理员','名师讲堂','master_lecture_hall','名师讲堂','/master_lecture_hall/table','','0','','_blank','1','1','1','1','title_name,name_of_instructor,cover_image,vuser_ideo_content,release_date,introduction_of_lecture_hall','title_name,name_of_instructor,cover_image,vuser_ideo_content,release_date,introduction_of_lecture_hall','title_name,name_of_instructor,cover_image,vuser_ideo_content,release_date,introduction_of_lecture_hall',null,'0','{"can_show_comment":true}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('20','管理员','名师讲堂','master_lecture_hall','讲堂详情','/master_lecture_hall/view','','0','','_blank','1','1','1','1','title_name,name_of_instructor,cover_image,vuser_ideo_content,release_date,introduction_of_lecture_hall','title_name,name_of_instructor,cover_image,vuser_ideo_content,release_date,introduction_of_lecture_hall','title_name,name_of_instructor,cover_image,vuser_ideo_content,release_date,introduction_of_lecture_hall',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('21','管理员','名师讲堂','master_lecture_hall','名师讲堂','/master_lecture_hall/list','','0','top','_blank','1','1','1','1','title_name,name_of_instructor,cover_image,vuser_ideo_content,release_date,introduction_of_lecture_hall','title_name,name_of_instructor,cover_image,vuser_ideo_content,release_date,introduction_of_lecture_hall','title_name,name_of_instructor,cover_image,vuser_ideo_content,release_date,introduction_of_lecture_hall',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('22','管理员','名师讲堂','master_lecture_hall','讲堂详情','/master_lecture_hall/details','','0','','_blank','1','1','1','1','title_name,name_of_instructor,cover_image,vuser_ideo_content,release_date,introduction_of_lecture_hall','title_name,name_of_instructor,cover_image,vuser_ideo_content,release_date,introduction_of_lecture_hall','title_name,name_of_instructor,cover_image,vuser_ideo_content,release_date,introduction_of_lecture_hall',null,'0','{"can_comment":true,"can_show_comment":true}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('23','管理员','传承活动','inheritance_activities','传承活动','/inheritance_activities/table','','0','','_blank','1','1','1','1','activity_name,activity_type,cover_image,activity_time,activity_location,activity_introduction','activity_name,activity_type,cover_image,activity_time,activity_location,activity_introduction','activity_name,activity_type,cover_image,activity_time,activity_location,activity_introduction',null,'0','{"figure":true,"can_show_comment":true}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('24','管理员','传承活动','inheritance_activities','活动详情','/inheritance_activities/view','','0','','_blank','1','1','1','1','activity_name,activity_type,cover_image,activity_time,activity_location,activity_introduction','activity_name,activity_type,cover_image,activity_time,activity_location,activity_introduction','activity_name,activity_type,cover_image,activity_time,activity_location,activity_introduction',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('25','管理员','传承活动','inheritance_activities','传承活动','/inheritance_activities/list','','0','top','_blank','1','1','1','1','activity_name,activity_type,cover_image,activity_time,activity_location,activity_introduction','activity_name,activity_type,cover_image,activity_time,activity_location,activity_introduction','activity_name,activity_type,cover_image,activity_time,activity_location,activity_introduction',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('26','管理员','传承活动','inheritance_activities','活动详情','/inheritance_activities/details','','0','','_blank','1','1','1','1','activity_name,activity_type,cover_image,activity_time,activity_location,activity_introduction','activity_name,activity_type,cover_image,activity_time,activity_location,activity_introduction','activity_name,activity_type,cover_image,activity_time,activity_location,activity_introduction',null,'0','{"can_comment":true,"can_show_comment":true}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('27','管理员','报名信息','enrollment_information','报名信息','/enrollment_information/table','','0','','_blank','1','1','1','1','activity_name,activity_type,activity_time,activity_location,ordinary_user,user_name,registration_date,registration_remarks','activity_name,activity_type,activity_time,activity_location,ordinary_user,user_name,registration_date,registration_remarks','activity_name,activity_type,activity_time,activity_location,ordinary_user,user_name,registration_date,registration_remarks',null,'0','{"examine":true}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('28','管理员','报名信息','enrollment_information','信息详情','/enrollment_information/view','','0','','_blank','1','1','1','1','activity_name,activity_type,activity_time,activity_location,ordinary_user,user_name,registration_date,registration_remarks','activity_name,activity_type,activity_time,activity_location,ordinary_user,user_name,registration_date,registration_remarks','activity_name,activity_type,activity_time,activity_location,ordinary_user,user_name,registration_date,registration_remarks',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('29','管理员','报名信息','enrollment_information','报名信息','/enrollment_information/edit','','0','','_blank','1','1','1','1','activity_name,activity_type,activity_time,activity_location,ordinary_user,user_name,registration_date,registration_remarks','activity_name,activity_type,activity_time,activity_location,ordinary_user,user_name,registration_date,registration_remarks','activity_name,activity_type,activity_time,activity_location,ordinary_user,user_name,registration_date,registration_remarks',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('30','管理员','学习记录','learning_record','学习记录','/learning_record/table','','0','','_blank','1','1','1','1','ordinary_user,user_name,learning_name,learning_duration,types_of_learning,study_date,learning_notes','ordinary_user,user_name,learning_name,learning_duration,types_of_learning,study_date,learning_notes','ordinary_user,user_name,learning_name,learning_duration,types_of_learning,study_date,learning_notes',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('31','管理员','学习记录','learning_record','记录详情','/learning_record/view','','0','','_blank','1','1','1','1','ordinary_user,user_name,learning_name,learning_duration,types_of_learning,study_date,learning_notes','ordinary_user,user_name,learning_name,learning_duration,types_of_learning,study_date,learning_notes','ordinary_user,user_name,learning_name,learning_duration,types_of_learning,study_date,learning_notes',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('32','管理员','在线测试','exam','在线测试','/exam/table','','0','','_blank','1','1','1','1','','','',null,'0','{"export_db":true,"answers":true,"give_score":true,"import_db":true,"setting":true}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('33','管理员','在线测试','exam','测试详情','/exam/view','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('34','管理员','在线测试','exam','在线测试','/exam/list','','0','','_blank','1','1','1','1','','','',null,'0','{"answers":true}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('35','管理员','在线测试','exam','测试详情','/exam/details','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('36','管理员','新闻资讯','article','新闻资讯','/article/table','','0','','_blank','1','1','1','1','','','',null,'0','{"print":true,"export_db":true,"import_db":true}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('37','管理员','新闻资讯','article','资讯详情','/article/view','','0','','_blank','1','1','1','1','','','',null,'0','{"print":true}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('38','管理员','新闻资讯','article','新闻资讯','/article/list','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('39','管理员','新闻资讯','article','资讯详情','/article/details','','0','','_blank','1','1','1','1','','','',null,'0','{"can_comment":true,"can_show_comment":true}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('40','管理员','资讯分类','article_type','资讯分类','/article_type/table','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('41','管理员','资讯分类','article_type','分类详情','/article_type/view','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('42','管理员','网站公告','notice','网站公告','/notice/table','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('43','管理员','网站公告','notice','公告详情','/notice/view','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('44','管理员','网站公告','notice','网站公告','/notice/list','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('45','管理员','网站公告','notice','公告详情','/notice/details','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('46','管理员','我的收藏','collect','我的收藏','/collect/list','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('47','管理员','我的点赞','praise','我的点赞','/praise/list','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('48','管理员','评论','comment','评论列表','/comment/table','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('49','管理员','评论','comment','评论详情','/comment/view','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('50','管理员','评论','comment','我的评论','/comment/list','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('51','管理员','评论','comment','评论详情','/comment/details','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('52','游客','普通用户','ordinary_user','普通用户','/ordinary_user/table','','0','','_blank','1','0','0','0','user_name,user_age,user_gender','user_name,user_age,user_gender','user_name,user_age,user_gender',null,'0','{"figure":false}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('53','游客','普通用户','ordinary_user','用户详情','/ordinary_user/view','','0','','_blank','1','0','0','0','user_name,user_age,user_gender','user_name,user_age,user_gender','user_name,user_age,user_gender',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('54','游客','课程类型','course_type','课程类型','/course_type/table','','0','','_blank','0','0','0','0','course_type','course_type','course_type',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('55','游客','课程类型','course_type','类型详情','/course_type/view','','0','','_blank','0','0','0','0','course_type','course_type','course_type',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('56','游客','在线学习','online_learning','在线学习','/online_learning/table','','0','','_blank','0','0','0','0','course_name,course_type,cover_image,release_date,course_introduction','course_name,course_type,cover_image,release_date,course_introduction','course_name,course_type,cover_image,release_date,course_introduction',null,'0','{"can_show_comment":false}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('57','游客','在线学习','online_learning','学习详情','/online_learning/view','','0','','_blank','0','0','0','0','course_name,course_type,cover_image,release_date,course_introduction','course_name,course_type,cover_image,release_date,course_introduction','course_name,course_type,cover_image,release_date,course_introduction',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('58','游客','在线学习','online_learning','在线学习','/online_learning/list','','0','top','_blank','0','0','0','1','course_name,course_type,cover_image,release_date,course_introduction','course_name,course_type,cover_image,release_date,course_introduction','course_name,course_type,cover_image,release_date,course_introduction',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('59','游客','在线学习','online_learning','学习详情','/online_learning/details','','0','','_blank','0','0','0','1','course_name,course_type,cover_image,release_date,course_introduction','course_name,course_type,cover_image,release_date,course_introduction','course_name,course_type,cover_image,release_date,course_introduction',null,'0','{"can_comment":false,"can_show_comment":false}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('60','游客','中医典籍','class_nameics_of_traditional_chinese_medicine','中医典籍','/class_nameics_of_traditional_chinese_medicine/table','','0','','_blank','0','0','0','0','name_of_class_nameics,class_nameification_of_class_nameical_books,cover_image,annexes_of_class_nameical_books,book_author,book_age,main_contents,academic_value','name_of_class_nameics,class_nameification_of_class_nameical_books,cover_image,annexes_of_class_nameical_books,book_author,book_age,main_contents,academic_value','name_of_class_nameics,class_nameification_of_class_nameical_books,cover_image,annexes_of_class_nameical_books,book_author,book_age,main_contents,academic_value',null,'0','{"can_show_comment":false}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('61','游客','中医典籍','class_nameics_of_traditional_chinese_medicine','典籍详情','/class_nameics_of_traditional_chinese_medicine/view','','0','','_blank','0','0','0','0','name_of_class_nameics,class_nameification_of_class_nameical_books,cover_image,annexes_of_class_nameical_books,book_author,book_age,main_contents,academic_value','name_of_class_nameics,class_nameification_of_class_nameical_books,cover_image,annexes_of_class_nameical_books,book_author,book_age,main_contents,academic_value','name_of_class_nameics,class_nameification_of_class_nameical_books,cover_image,annexes_of_class_nameical_books,book_author,book_age,main_contents,academic_value',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('62','游客','中医典籍','class_nameics_of_traditional_chinese_medicine','中医典籍','/class_nameics_of_traditional_chinese_medicine/list','','0','top','_blank','0','0','0','1','name_of_class_nameics,class_nameification_of_class_nameical_books,cover_image,annexes_of_class_nameical_books,book_author,book_age,main_contents,academic_value','name_of_class_nameics,class_nameification_of_class_nameical_books,cover_image,annexes_of_class_nameical_books,book_author,book_age,main_contents,academic_value','name_of_class_nameics,class_nameification_of_class_nameical_books,cover_image,annexes_of_class_nameical_books,book_author,book_age,main_contents,academic_value',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('63','游客','中医典籍','class_nameics_of_traditional_chinese_medicine','典籍详情','/class_nameics_of_traditional_chinese_medicine/details','','0','','_blank','0','0','0','1','name_of_class_nameics,class_nameification_of_class_nameical_books,cover_image,annexes_of_class_nameical_books,book_author,book_age,main_contents,academic_value','name_of_class_nameics,class_nameification_of_class_nameical_books,cover_image,annexes_of_class_nameical_books,book_author,book_age,main_contents,academic_value','name_of_class_nameics,class_nameification_of_class_nameical_books,cover_image,annexes_of_class_nameical_books,book_author,book_age,main_contents,academic_value',null,'0','{"can_comment":false,"can_show_comment":false}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('64','游客','中医类型','type_of_traditional_chinese_medicine','中医类型','/type_of_traditional_chinese_medicine/table','','0','','_blank','0','0','0','0','type_of_traditional_chinese_medicine','type_of_traditional_chinese_medicine','type_of_traditional_chinese_medicine',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('65','游客','中医类型','type_of_traditional_chinese_medicine','类型详情','/type_of_traditional_chinese_medicine/view','','0','','_blank','0','0','0','0','type_of_traditional_chinese_medicine','type_of_traditional_chinese_medicine','type_of_traditional_chinese_medicine',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('66','游客','中医宣传','propaganda_of_traditional_chinese_medicine','中医宣传','/propaganda_of_traditional_chinese_medicine/table','','0','','_blank','0','0','0','0','title_name,type_of_traditional_chinese_medicine,cover_image,promotional_vuser_ideo,release_date,main_contents','title_name,type_of_traditional_chinese_medicine,cover_image,promotional_vuser_ideo,release_date,main_contents','title_name,type_of_traditional_chinese_medicine,cover_image,promotional_vuser_ideo,release_date,main_contents',null,'0','{"can_show_comment":false}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('67','游客','中医宣传','propaganda_of_traditional_chinese_medicine','宣传详情','/propaganda_of_traditional_chinese_medicine/view','','0','','_blank','0','0','0','0','title_name,type_of_traditional_chinese_medicine,cover_image,promotional_vuser_ideo,release_date,main_contents','title_name,type_of_traditional_chinese_medicine,cover_image,promotional_vuser_ideo,release_date,main_contents','title_name,type_of_traditional_chinese_medicine,cover_image,promotional_vuser_ideo,release_date,main_contents',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('68','游客','中医宣传','propaganda_of_traditional_chinese_medicine','中医宣传','/propaganda_of_traditional_chinese_medicine/list','','0','top','_blank','0','0','0','1','title_name,type_of_traditional_chinese_medicine,cover_image,promotional_vuser_ideo,release_date,main_contents','title_name,type_of_traditional_chinese_medicine,cover_image,promotional_vuser_ideo,release_date,main_contents','title_name,type_of_traditional_chinese_medicine,cover_image,promotional_vuser_ideo,release_date,main_contents',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('69','游客','中医宣传','propaganda_of_traditional_chinese_medicine','宣传详情','/propaganda_of_traditional_chinese_medicine/details','','0','','_blank','0','0','0','1','title_name,type_of_traditional_chinese_medicine,cover_image,promotional_vuser_ideo,release_date,main_contents','title_name,type_of_traditional_chinese_medicine,cover_image,promotional_vuser_ideo,release_date,main_contents','title_name,type_of_traditional_chinese_medicine,cover_image,promotional_vuser_ideo,release_date,main_contents',null,'0','{"can_comment":false,"can_show_comment":false}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('70','游客','名师讲堂','master_lecture_hall','名师讲堂','/master_lecture_hall/table','','0','','_blank','0','0','0','0','title_name,name_of_instructor,cover_image,vuser_ideo_content,release_date,introduction_of_lecture_hall','title_name,name_of_instructor,cover_image,vuser_ideo_content,release_date,introduction_of_lecture_hall','title_name,name_of_instructor,cover_image,vuser_ideo_content,release_date,introduction_of_lecture_hall',null,'0','{"can_show_comment":false}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('71','游客','名师讲堂','master_lecture_hall','讲堂详情','/master_lecture_hall/view','','0','','_blank','0','0','0','0','title_name,name_of_instructor,cover_image,vuser_ideo_content,release_date,introduction_of_lecture_hall','title_name,name_of_instructor,cover_image,vuser_ideo_content,release_date,introduction_of_lecture_hall','title_name,name_of_instructor,cover_image,vuser_ideo_content,release_date,introduction_of_lecture_hall',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('72','游客','名师讲堂','master_lecture_hall','名师讲堂','/master_lecture_hall/list','','0','top','_blank','0','0','0','1','title_name,name_of_instructor,cover_image,vuser_ideo_content,release_date,introduction_of_lecture_hall','title_name,name_of_instructor,cover_image,vuser_ideo_content,release_date,introduction_of_lecture_hall','title_name,name_of_instructor,cover_image,vuser_ideo_content,release_date,introduction_of_lecture_hall',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('73','游客','名师讲堂','master_lecture_hall','讲堂详情','/master_lecture_hall/details','','0','','_blank','0','0','0','1','title_name,name_of_instructor,cover_image,vuser_ideo_content,release_date,introduction_of_lecture_hall','title_name,name_of_instructor,cover_image,vuser_ideo_content,release_date,introduction_of_lecture_hall','title_name,name_of_instructor,cover_image,vuser_ideo_content,release_date,introduction_of_lecture_hall',null,'0','{"can_comment":false,"can_show_comment":false}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('74','游客','传承活动','inheritance_activities','传承活动','/inheritance_activities/table','','0','','_blank','0','0','0','0','activity_name,activity_type,cover_image,activity_time,activity_location,activity_introduction','activity_name,activity_type,cover_image,activity_time,activity_location,activity_introduction','activity_name,activity_type,cover_image,activity_time,activity_location,activity_introduction',null,'0','{"figure":false,"can_show_comment":false}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('75','游客','传承活动','inheritance_activities','活动详情','/inheritance_activities/view','','0','','_blank','0','0','0','0','activity_name,activity_type,cover_image,activity_time,activity_location,activity_introduction','activity_name,activity_type,cover_image,activity_time,activity_location,activity_introduction','activity_name,activity_type,cover_image,activity_time,activity_location,activity_introduction',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('76','游客','传承活动','inheritance_activities','传承活动','/inheritance_activities/list','','0','top','_blank','0','0','0','1','activity_name,activity_type,cover_image,activity_time,activity_location,activity_introduction','activity_name,activity_type,cover_image,activity_time,activity_location,activity_introduction','activity_name,activity_type,cover_image,activity_time,activity_location,activity_introduction',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('77','游客','传承活动','inheritance_activities','活动详情','/inheritance_activities/details','','0','','_blank','0','0','0','1','activity_name,activity_type,cover_image,activity_time,activity_location,activity_introduction','activity_name,activity_type,cover_image,activity_time,activity_location,activity_introduction','activity_name,activity_type,cover_image,activity_time,activity_location,activity_introduction',null,'0','{"can_comment":false,"can_show_comment":false}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('78','游客','报名信息','enrollment_information','报名信息','/enrollment_information/table','','0','','_blank','0','0','0','0','activity_name,activity_type,activity_time,activity_location,ordinary_user,user_name,registration_date,registration_remarks','activity_name,activity_type,activity_time,activity_location,ordinary_user,user_name,registration_date,registration_remarks','activity_name,activity_type,activity_time,activity_location,ordinary_user,user_name,registration_date,registration_remarks',null,'0','{"examine":false}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('79','游客','报名信息','enrollment_information','信息详情','/enrollment_information/view','','0','','_blank','0','0','0','0','activity_name,activity_type,activity_time,activity_location,ordinary_user,user_name,registration_date,registration_remarks','activity_name,activity_type,activity_time,activity_location,ordinary_user,user_name,registration_date,registration_remarks','activity_name,activity_type,activity_time,activity_location,ordinary_user,user_name,registration_date,registration_remarks',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('80','游客','报名信息','enrollment_information','报名信息','/enrollment_information/edit','','0','','_blank','0','0','0','0','activity_name,activity_type,activity_time,activity_location,ordinary_user,user_name,registration_date,registration_remarks','activity_name,activity_type,activity_time,activity_location,ordinary_user,user_name,registration_date,registration_remarks','activity_name,activity_type,activity_time,activity_location,ordinary_user,user_name,registration_date,registration_remarks',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('81','游客','学习记录','learning_record','学习记录','/learning_record/table','','0','','_blank','0','0','0','0','ordinary_user,user_name,learning_name,learning_duration,types_of_learning,study_date,learning_notes','ordinary_user,user_name,learning_name,learning_duration,types_of_learning,study_date,learning_notes','ordinary_user,user_name,learning_name,learning_duration,types_of_learning,study_date,learning_notes',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('82','游客','学习记录','learning_record','记录详情','/learning_record/view','','0','','_blank','0','0','0','0','ordinary_user,user_name,learning_name,learning_duration,types_of_learning,study_date,learning_notes','ordinary_user,user_name,learning_name,learning_duration,types_of_learning,study_date,learning_notes','ordinary_user,user_name,learning_name,learning_duration,types_of_learning,study_date,learning_notes',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('83','游客','在线测试','exam','在线测试','/exam/table','','0','','_blank','0','0','0','0','','','',null,'0','{"export_db":false,"answers":false,"give_score":false,"import_db":false,"setting":false}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('84','游客','在线测试','exam','测试详情','/exam/view','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('85','游客','在线测试','exam','在线测试','/exam/list','','0','','_blank','0','0','0','1','','','',null,'0','{"answers":false}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('86','游客','在线测试','exam','测试详情','/exam/details','','0','','_blank','0','0','0','1','','','',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('87','游客','新闻资讯','article','新闻资讯','/article/table','','0','','_blank','0','0','0','0','','','',null,'0','{"print":false,"export_db":false,"import_db":false}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('88','游客','新闻资讯','article','资讯详情','/article/view','','0','','_blank','0','0','0','0','','','',null,'0','{"print":false}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('89','游客','新闻资讯','article','新闻资讯','/article/list','','0','','_blank','0','0','0','1','','','',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('90','游客','新闻资讯','article','资讯详情','/article/details','','0','','_blank','0','0','0','1','','','',null,'0','{"can_comment":false,"can_show_comment":false}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('91','游客','资讯分类','article_type','资讯分类','/article_type/table','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('92','游客','资讯分类','article_type','分类详情','/article_type/view','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('93','游客','网站公告','notice','网站公告','/notice/table','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('94','游客','网站公告','notice','公告详情','/notice/view','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('95','游客','网站公告','notice','网站公告','/notice/list','','0','','_blank','0','0','0','1','','','',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('96','游客','网站公告','notice','公告详情','/notice/details','','0','','_blank','0','0','0','1','','','',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('97','游客','我的收藏','collect','我的收藏','/collect/list','','0','','_blank','0','0','0','1','','','',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('98','游客','我的点赞','praise','我的点赞','/praise/list','','0','','_blank','0','0','0','1','','','',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('99','游客','评论','comment','评论列表','/comment/table','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('100','游客','评论','comment','评论详情','/comment/view','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('101','游客','评论','comment','我的评论','/comment/list','','0','','_blank','0','0','0','1','','','',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('102','游客','评论','comment','评论详情','/comment/details','','0','','_blank','0','0','0','1','','','',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('103','普通用户','普通用户','ordinary_user','普通用户','/ordinary_user/table','','0','','_blank','0','0','0','0','user_name,user_age,user_gender','user_name,user_age,user_gender','user_name,user_age,user_gender',null,'0','{"figure":false}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('104','普通用户','普通用户','ordinary_user','用户详情','/ordinary_user/view','','0','','_blank','0','0','1','1','user_name,user_age,user_gender','user_name,user_age,user_gender','user_name,user_age,user_gender',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('105','普通用户','课程类型','course_type','课程类型','/course_type/table','','0','','_blank','0','0','0','0','course_type','course_type','course_type',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('106','普通用户','课程类型','course_type','类型详情','/course_type/view','','0','','_blank','0','0','0','0','course_type','course_type','course_type',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('107','普通用户','在线学习','online_learning','在线学习','/online_learning/table','','0','','_blank','0','0','0','0','course_name,course_type,cover_image,release_date,course_introduction','course_name,course_type,cover_image,release_date,course_introduction','course_name,course_type,cover_image,release_date,course_introduction',null,'0','{"can_show_comment":false}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('108','普通用户','在线学习','online_learning','学习详情','/online_learning/view','','0','','_blank','0','0','0','0','course_name,course_type,cover_image,release_date,course_introduction','course_name,course_type,cover_image,release_date,course_introduction','course_name,course_type,cover_image,release_date,course_introduction',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('109','普通用户','在线学习','online_learning','在线学习','/online_learning/list','','0','top','_blank','1','1','1','1','course_name,course_type,cover_image,release_date,course_introduction','course_name,course_type,cover_image,release_date,course_introduction','course_name,course_type,cover_image,release_date,course_introduction',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('110','普通用户','在线学习','online_learning','学习详情','/online_learning/details','','0','','_blank','1','1','1','1','course_name,course_type,cover_image,release_date,course_introduction','course_name,course_type,cover_image,release_date,course_introduction','course_name,course_type,cover_image,release_date,course_introduction',null,'0','{"can_comment":true,"can_show_comment":true}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('111','普通用户','中医典籍','class_nameics_of_traditional_chinese_medicine','中医典籍','/class_nameics_of_traditional_chinese_medicine/table','','0','','_blank','0','0','0','0','name_of_class_nameics,class_nameification_of_class_nameical_books,cover_image,annexes_of_class_nameical_books,book_author,book_age,main_contents,academic_value','name_of_class_nameics,class_nameification_of_class_nameical_books,cover_image,annexes_of_class_nameical_books,book_author,book_age,main_contents,academic_value','name_of_class_nameics,class_nameification_of_class_nameical_books,cover_image,annexes_of_class_nameical_books,book_author,book_age,main_contents,academic_value',null,'0','{"can_show_comment":false}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('112','普通用户','中医典籍','class_nameics_of_traditional_chinese_medicine','典籍详情','/class_nameics_of_traditional_chinese_medicine/view','','0','','_blank','0','0','0','0','name_of_class_nameics,class_nameification_of_class_nameical_books,cover_image,annexes_of_class_nameical_books,book_author,book_age,main_contents,academic_value','name_of_class_nameics,class_nameification_of_class_nameical_books,cover_image,annexes_of_class_nameical_books,book_author,book_age,main_contents,academic_value','name_of_class_nameics,class_nameification_of_class_nameical_books,cover_image,annexes_of_class_nameical_books,book_author,book_age,main_contents,academic_value',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('113','普通用户','中医典籍','class_nameics_of_traditional_chinese_medicine','中医典籍','/class_nameics_of_traditional_chinese_medicine/list','','0','top','_blank','1','1','1','1','name_of_class_nameics,class_nameification_of_class_nameical_books,cover_image,annexes_of_class_nameical_books,book_author,book_age,main_contents,academic_value','name_of_class_nameics,class_nameification_of_class_nameical_books,cover_image,annexes_of_class_nameical_books,book_author,book_age,main_contents,academic_value','name_of_class_nameics,class_nameification_of_class_nameical_books,cover_image,annexes_of_class_nameical_books,book_author,book_age,main_contents,academic_value',null,'0','{}','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `auth` values ('114','普通用户','中医典籍','class_nameics_of_traditional_chinese_medicine','典籍详情','/class_nameics_of_traditional_chinese_medicine/details','','0','','_blank','1','1','1','1','name_of_class_nameics,class_nameification_of_class_nameical_books,cover_image,annexes_of_class_nameical_books,book_author,book_age,main_contents,academic_value','name_of_class_nameics,class_nameification_of_class_nameical_books,cover_image,annexes_of_class_nameical_books,book_author,book_age,main_contents,academic_value','name_of_class_nameics,class_nameification_of_class_nameical_books,cover_image,annexes_of_class_nameical_books,book_author,book_age,main_contents,academic_value',null,'0','{"can_comment":true,"can_show_comment":true}','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `auth` values ('115','普通用户','中医类型','type_of_traditional_chinese_medicine','中医类型','/type_of_traditional_chinese_medicine/table','','0','','_blank','0','0','0','0','type_of_traditional_chinese_medicine','type_of_traditional_chinese_medicine','type_of_traditional_chinese_medicine',null,'0','{}','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `auth` values ('116','普通用户','中医类型','type_of_traditional_chinese_medicine','类型详情','/type_of_traditional_chinese_medicine/view','','0','','_blank','0','0','0','0','type_of_traditional_chinese_medicine','type_of_traditional_chinese_medicine','type_of_traditional_chinese_medicine',null,'0','{}','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `auth` values ('117','普通用户','中医宣传','propaganda_of_traditional_chinese_medicine','中医宣传','/propaganda_of_traditional_chinese_medicine/table','','0','','_blank','0','0','0','0','title_name,type_of_traditional_chinese_medicine,cover_image,promotional_vuser_ideo,release_date,main_contents','title_name,type_of_traditional_chinese_medicine,cover_image,promotional_vuser_ideo,release_date,main_contents','title_name,type_of_traditional_chinese_medicine,cover_image,promotional_vuser_ideo,release_date,main_contents',null,'0','{"can_show_comment":false}','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `auth` values ('118','普通用户','中医宣传','propaganda_of_traditional_chinese_medicine','宣传详情','/propaganda_of_traditional_chinese_medicine/view','','0','','_blank','0','0','0','0','title_name,type_of_traditional_chinese_medicine,cover_image,promotional_vuser_ideo,release_date,main_contents','title_name,type_of_traditional_chinese_medicine,cover_image,promotional_vuser_ideo,release_date,main_contents','title_name,type_of_traditional_chinese_medicine,cover_image,promotional_vuser_ideo,release_date,main_contents',null,'0','{}','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `auth` values ('119','普通用户','中医宣传','propaganda_of_traditional_chinese_medicine','中医宣传','/propaganda_of_traditional_chinese_medicine/list','','0','top','_blank','1','1','1','1','title_name,type_of_traditional_chinese_medicine,cover_image,promotional_vuser_ideo,release_date,main_contents','title_name,type_of_traditional_chinese_medicine,cover_image,promotional_vuser_ideo,release_date,main_contents','title_name,type_of_traditional_chinese_medicine,cover_image,promotional_vuser_ideo,release_date,main_contents',null,'0','{}','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `auth` values ('120','普通用户','中医宣传','propaganda_of_traditional_chinese_medicine','宣传详情','/propaganda_of_traditional_chinese_medicine/details','','0','','_blank','1','1','1','1','title_name,type_of_traditional_chinese_medicine,cover_image,promotional_vuser_ideo,release_date,main_contents','title_name,type_of_traditional_chinese_medicine,cover_image,promotional_vuser_ideo,release_date,main_contents','title_name,type_of_traditional_chinese_medicine,cover_image,promotional_vuser_ideo,release_date,main_contents',null,'0','{"can_comment":true,"can_show_comment":true}','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `auth` values ('121','普通用户','名师讲堂','master_lecture_hall','名师讲堂','/master_lecture_hall/table','','0','','_blank','0','0','0','0','title_name,name_of_instructor,cover_image,vuser_ideo_content,release_date,introduction_of_lecture_hall','title_name,name_of_instructor,cover_image,vuser_ideo_content,release_date,introduction_of_lecture_hall','title_name,name_of_instructor,cover_image,vuser_ideo_content,release_date,introduction_of_lecture_hall',null,'0','{"can_show_comment":false}','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `auth` values ('122','普通用户','名师讲堂','master_lecture_hall','讲堂详情','/master_lecture_hall/view','','0','','_blank','0','0','0','0','title_name,name_of_instructor,cover_image,vuser_ideo_content,release_date,introduction_of_lecture_hall','title_name,name_of_instructor,cover_image,vuser_ideo_content,release_date,introduction_of_lecture_hall','title_name,name_of_instructor,cover_image,vuser_ideo_content,release_date,introduction_of_lecture_hall',null,'0','{}','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `auth` values ('123','普通用户','名师讲堂','master_lecture_hall','名师讲堂','/master_lecture_hall/list','','0','top','_blank','1','1','1','1','title_name,name_of_instructor,cover_image,vuser_ideo_content,release_date,introduction_of_lecture_hall','title_name,name_of_instructor,cover_image,vuser_ideo_content,release_date,introduction_of_lecture_hall','title_name,name_of_instructor,cover_image,vuser_ideo_content,release_date,introduction_of_lecture_hall',null,'0','{}','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `auth` values ('124','普通用户','名师讲堂','master_lecture_hall','讲堂详情','/master_lecture_hall/details','','0','','_blank','1','1','1','1','title_name,name_of_instructor,cover_image,vuser_ideo_content,release_date,introduction_of_lecture_hall','title_name,name_of_instructor,cover_image,vuser_ideo_content,release_date,introduction_of_lecture_hall','title_name,name_of_instructor,cover_image,vuser_ideo_content,release_date,introduction_of_lecture_hall',null,'0','{"can_comment":true,"can_show_comment":true}','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `auth` values ('125','普通用户','传承活动','inheritance_activities','传承活动','/inheritance_activities/table','','0','','_blank','0','0','0','0','activity_name,activity_type,cover_image,activity_time,activity_location,activity_introduction','activity_name,activity_type,cover_image,activity_time,activity_location,activity_introduction','activity_name,activity_type,cover_image,activity_time,activity_location,activity_introduction',null,'0','{"figure":false,"can_show_comment":false}','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `auth` values ('126','普通用户','传承活动','inheritance_activities','活动详情','/inheritance_activities/view','','0','','_blank','0','0','0','0','activity_name,activity_type,cover_image,activity_time,activity_location,activity_introduction','activity_name,activity_type,cover_image,activity_time,activity_location,activity_introduction','activity_name,activity_type,cover_image,activity_time,activity_location,activity_introduction',null,'0','{}','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `auth` values ('127','普通用户','传承活动','inheritance_activities','传承活动','/inheritance_activities/list','','0','top','_blank','1','1','1','1','activity_name,activity_type,cover_image,activity_time,activity_location,activity_introduction','activity_name,activity_type,cover_image,activity_time,activity_location,activity_introduction','activity_name,activity_type,cover_image,activity_time,activity_location,activity_introduction',null,'0','{}','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `auth` values ('128','普通用户','传承活动','inheritance_activities','活动详情','/inheritance_activities/details','','0','','_blank','1','1','1','1','activity_name,activity_type,cover_image,activity_time,activity_location,activity_introduction','activity_name,activity_type,cover_image,activity_time,activity_location,activity_introduction','activity_name,activity_type,cover_image,activity_time,activity_location,activity_introduction',null,'0','{"can_comment":true,"can_show_comment":true}','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `auth` values ('129','普通用户','报名信息','enrollment_information','报名信息','/enrollment_information/table','','0','','_blank','0','0','0','1','activity_name,activity_type,activity_time,activity_location,ordinary_user,user_name,registration_date,registration_remarks','activity_name,activity_type,activity_time,activity_location,ordinary_user,user_name,registration_date,registration_remarks','activity_name,activity_type,activity_time,activity_location,ordinary_user,user_name,registration_date,registration_remarks',null,'0','{"examine":false}','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `auth` values ('130','普通用户','报名信息','enrollment_information','信息详情','/enrollment_information/view','','0','','_blank','0','0','0','1','activity_name,activity_type,activity_time,activity_location,ordinary_user,user_name,registration_date,registration_remarks','activity_name,activity_type,activity_time,activity_location,ordinary_user,user_name,registration_date,registration_remarks','activity_name,activity_type,activity_time,activity_location,ordinary_user,user_name,registration_date,registration_remarks',null,'0','{}','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `auth` values ('131','普通用户','报名信息','enrollment_information','报名信息','/enrollment_information/edit','','0','','_blank','1','1','1','1','activity_name,activity_type,activity_time,activity_location,ordinary_user,user_name,registration_date,registration_remarks','activity_name,activity_type,activity_time,activity_location,ordinary_user,user_name,registration_date,registration_remarks','activity_name,activity_type,activity_time,activity_location,ordinary_user,user_name,registration_date,registration_remarks',null,'0','{}','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `auth` values ('132','普通用户','学习记录','learning_record','学习记录','/learning_record/table','','0','','_blank','1','1','0','1','ordinary_user,user_name,learning_name,learning_duration,types_of_learning,study_date,learning_notes','ordinary_user,user_name,learning_name,learning_duration,types_of_learning,study_date,learning_notes','ordinary_user,user_name,learning_name,learning_duration,types_of_learning,study_date,learning_notes',null,'0','{}','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `auth` values ('133','普通用户','学习记录','learning_record','记录详情','/learning_record/view','','0','','_blank','1','1','0','1','ordinary_user,user_name,learning_name,learning_duration,types_of_learning,study_date,learning_notes','ordinary_user,user_name,learning_name,learning_duration,types_of_learning,study_date,learning_notes','ordinary_user,user_name,learning_name,learning_duration,types_of_learning,study_date,learning_notes',null,'0','{}','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `auth` values ('134','普通用户','在线测试','exam','在线测试','/exam/table','','0','','_blank','0','0','0','0','','','',null,'0','{"export_db":false,"answers":false,"give_score":false,"import_db":false,"setting":false}','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `auth` values ('135','普通用户','在线测试','exam','测试详情','/exam/view','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `auth` values ('136','普通用户','在线测试','exam','在线测试','/exam/list','','0','','_blank','1','1','1','1','','','',null,'0','{"answers":true}','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `auth` values ('137','普通用户','在线测试','exam','测试详情','/exam/details','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `auth` values ('138','普通用户','新闻资讯','article','新闻资讯','/article/table','','0','','_blank','0','0','0','0','','','',null,'0','{"print":false,"export_db":false,"import_db":false}','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `auth` values ('139','普通用户','新闻资讯','article','资讯详情','/article/view','','0','','_blank','0','0','0','0','','','',null,'0','{"print":false}','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `auth` values ('140','普通用户','新闻资讯','article','新闻资讯','/article/list','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `auth` values ('141','普通用户','新闻资讯','article','资讯详情','/article/details','','0','','_blank','1','1','1','1','','','',null,'0','{"can_comment":true,"can_show_comment":true}','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `auth` values ('142','普通用户','资讯分类','article_type','资讯分类','/article_type/table','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `auth` values ('143','普通用户','资讯分类','article_type','分类详情','/article_type/view','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `auth` values ('144','普通用户','网站公告','notice','网站公告','/notice/table','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `auth` values ('145','普通用户','网站公告','notice','公告详情','/notice/view','','0','','_blank','0','0','0','0','','','',null,'0','{}','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `auth` values ('146','普通用户','网站公告','notice','网站公告','/notice/list','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `auth` values ('147','普通用户','网站公告','notice','公告详情','/notice/details','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `auth` values ('148','普通用户','我的收藏','collect','我的收藏','/collect/list','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `auth` values ('149','普通用户','我的点赞','praise','我的点赞','/praise/list','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `auth` values ('150','普通用户','评论','comment','评论列表','/comment/table','','0','','_blank','0','1','0','1','','','',null,'0','{}','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `auth` values ('151','普通用户','评论','comment','评论详情','/comment/view','','0','','_blank','0','1','0','1','','','',null,'0','{}','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `auth` values ('152','普通用户','评论','comment','我的评论','/comment/list','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `auth` values ('153','普通用户','评论','comment','评论详情','/comment/details','','0','','_blank','1','1','1','1','','','',null,'0','{}','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `user_group` values ('1','100','管理员',null,'','','0','0','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `user_group` values ('2','100','游客',null,'','','0','0','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
insert into `user_group` values ('3','100','普通用户',null,'ordinary_user','ordinary_user_id','0','3','2026-03-14 20:51:26.0','2026-03-14 20:51:26.0');
ALTER TABLE `comment` ADD FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON DELETE CASCADE;
ALTER TABLE `collect` ADD FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON DELETE CASCADE;
ALTER TABLE `praise` ADD FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON DELETE CASCADE;
ALTER TABLE `exam_question` ADD FOREIGN KEY (`exam_id`) REFERENCES `exam` (`exam_id`) ON DELETE CASCADE;
ALTER TABLE `user_answer` ADD FOREIGN KEY (`exam_id`) REFERENCES `exam` (`exam_id`) ON DELETE CASCADE;
insert into `slides` values ('1','轮播图1','内容1','https://www.baidu.com','/api/upload/1969964269726334977.jpg','941','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `slides` values ('2','轮播图2','内容2','https://www.163.com','/api/upload/1969954088732852224.jpg','23','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `slides` values ('3','轮播图3','内容3','https://www.jd.com','/api/upload/1969964305184980992.jpg','297','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
insert into `article` values ('1','这本中医药“宝典”里，藏着濒临失传的养生古籍！','中医养生','914','0','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0',null,null,null,'<p>典籍文献是中华文化绵延不绝、一脉相传的重要见证。中华典籍整理出版，是“十四五”规划中社会主义文化繁荣发展工程的一项重要内容，按照规划，将整理出版300种中华典籍，组织《永乐大典》、敦煌文献等重点古籍系统性保护整理出版。</p><p>中华典籍整理出版中，还有一个项目——《中华医藏》，它是大型中医药古籍编纂出版项目，目前已完成160余册。</p><p>《中华医藏》拟从现存近万种中医古籍及民族医药古籍中遴选出珍贵善本2289种，其中民族医药古籍224种，分阶段影印出版。</p><p class="ql-align-center"><br></p><p>国家古籍保护中心副主任、国家图书馆副馆长 张志清：我们取的是原点，过去可能印刷术也没有多好，所以拿到一个方子赶快抄录下来，我们取的是清代末期以前的中国医药的原点，大概2289种</p>','/api/upload/1878332680089632768.jpg',null);
insert into `article` values ('2','养生应温补，中医推荐这几招','中医养生','342','0','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0',null,null,null,'<p><span style="color: rgb(0, 0, 0);">　</span>每年农历十二月初八，是传统节日腊八节。在这一天，人们常常通过食用腊八粥等传统食品来滋补身体。湖南中医药大学第一附属医院脾胃病科主任医师喻斌教授指出，腊八节是养生的重要时刻，冬季阳气初升，阴气较盛，需要懂得固护阳气。因此，饮食居处均当以温补为主。<strong>温补以粥</strong>《本草纲目》记载：粥“极柔腻，与胃肠相得，最为饮食之妙诀也”。腊八粥的主要原材料是各种谷类、豆类，合理搭配可驱除体内寒气，有一定的保胃气、存津液的作用。在寒冷的冬季喝上一口腊八粥，不仅能够刺激食欲、增加热量，更是能暖胃消寒，起到扶阳补气的效果。平素口干咽干、潮热盗汗的阴虚体质者，可在腊八粥中加入百合、银耳、黄精、枸杞，有助于滋阴润燥；平素畏寒怕冷、四肢不温的阳虚体质者，可加入桂圆、核桃仁、板栗仁，有助于温阳补肾；平素油脂黏腻、胸闷痰多的痰湿体质者，可加入茯苓、薏米、山药，有助于化湿利水；小孩及上班族，可加入核桃、莲子、花生等坚果类食物，以补脑益智；爱美女士，可加入红枣、桂圆、红糖，以补充气血；脾胃不足者可食黄色腊八粥，主料以小米、燕麦、花生、土豆等为主；肝肾不足者可食黑色腊八粥，主料以黑米、黑豆、黑芝麻、核桃等为主。医生提醒，患胃食管反流病的患者，建议少食稀粥，可将粥煮稠，不要食后即刻躺下以防加重反流。脾胃虚弱、消化不良的患者要减少糯米、豆类、坚果等难消化的食物摄入。糖尿病患者，宜减少喝粥，并需去除含糖高的干果类，宜食荞麦、燕麦、大麦等，以控制血糖。<strong>温补以灸</strong>《素问·异法方宜论》云“脏寒生满病，其治宜灸焫”，指出艾灸可以扶补阳气、祛除寒邪。推荐以下几个居家艾灸可选的保健穴位：肾俞穴：在脊柱区域第2腰椎棘突下，后正中线旁开1.5寸。主治阳气不足或寒湿内盛所致的腰膝酸软、遗尿、遗精、带下病、月经病等。关元穴：在下腹部，脐中下三寸。主治各种寒邪侵袭所致的腹痛、腹泻、脏器下垂、脱肛、尿频、阳痿、早泄、宫寒、痛经等病症。命门穴：在两肾俞穴中央，第2腰椎棘突下，灸之有温肾补养之功效。中脘穴：在上腹部，脐中上3寸，前正中线上。主治脾胃虚弱引起的胃痛、胃寒、腹胀纳呆、呕吐等病症。足三里穴：在小腿外侧，犊鼻下3寸。常灸此穴可强身健体、平衡脾胃，主治较多胃肠道病症。<strong>温补于身</strong>冬季时节要注意保暖，闲时可以搓搓手心，刺激心包经，气血充足心力强；搓搓手背，疏通三焦经，通调水道代谢好；按压虎口，激活大肠经，脸色红润有光泽；揉揉鱼际，疏通肺经，抵御风寒不感冒。《黄帝内经》中提出“冬三月……早卧晚起，必待日光”，中老年人及小孩应尽量早点入睡，年轻人也要避免熬夜，尽可能在11点前入睡，以免耗伤精气神。早晨要等到太阳出来了再起床，有助于暖身补阳，鼓舞正气，避免外邪。</p>','/api/upload/1878334098779406337.jpg',null);
insert into `article` values ('3','提高机体抗寒能力（中医养生）','中医养生','611','0','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0',null,null,null,'<p>在冬季，一些老年人和女性易手脚冰凉，通常与阳气不足、气血运行无力有关。可以适当多吃一些补气养血的食物，如羊肉、红枣、乌鸡、桂圆、猪肝、党参、黄芪、当归、阿胶等。此外，可以根据个人口味搭配一些温阳补气散寒的食物，如生姜、洋葱、白芷、胡椒等，常见的做法有党参红枣炖乌鸡、胡椒猪肚汤、当归羊肉汤等。</p><p>气血不足的人往往会感觉乏力，推荐一个简单的方法——在阳光充足时边散步边晒肩背，可使人体皮肤产生维生素D，促进钙在肠道中的吸收，有助于预防骨质疏松。还可以艾灸督脉上的穴位，或根据自身情况选择特定经络上的穴位，例如，脾胃不好的人可以选足三里穴，容易痛经者可选关元穴，腿脚怕冷无力者可配合涌泉穴，肩颈怕风者可配合大椎穴等，起到温阳补气、温经散寒的作用，提高机体的抗寒能力和抗病能力。此外，将艾叶、川芎、防风煮水后泡脚，同样能起到温阳散寒、促进气血循行的作用。</p>','/api/upload/1878333418832396288.jpg',null);
insert into `article` values ('4','在这本书中探索国学文化中的中医养生智慧','中医养生','772','0','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0',null,null,null,'<p>中国青年报客户端讯（中青报·中青网记者 沈杰群）1月9日，《中医药国民典藏丛书·国学养生六讲》新书发布会在北京举行。</p><p>《国学养生六讲》作者、著名国学养生专家、中华中医药学会学术顾问、中国科协全国首席科学传播专家温长路，在活动中回顾了自己在中医药文化传播与知识普及道路上的艰辛历程，分享了《国学养生六讲》的创作初衷和心得体会。</p><p>温长路表示，《国学养生六讲》的诞生，源于他对国学和中医药文化的深厚情感。它的前身《国学养生丛书》获得了众多读者的认可，这让他深感荣幸，也激励着他在中医药文化普及道路上不断前进。此次出版的《国学养生六讲》在保持原有风格的基础上，进行了多方面的优化，内容与形式上均与时俱进。</p><p class="ql-align-center"><strong>活动现场。主办方供图</strong></p><p>温长路说，国学养生是中国式养生的精髓体现。它承载着中华民族长期积累的智慧，融合了传统文化与现代科学理念。在本书中，他从民俗风情、民谣谚语、俗言俚语、成语典故、民歌诗词及历史传说六大专题进行深入解读，从饮食起居到情志调养，从古代智慧到现代应用，力求用通俗易懂的语言，让大家领略国学养生的独特魅力，掌握适合自己的养生方法，建立良好的生活习惯。</p><p class="ql-align-center"><br></p>','/api/upload/1878332888357797889.jpg',null);
insert into `article` values ('5','中医建议：冬季适量吃点“凉”，更有助养生','中医养生','662','0','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0',null,null,null,'<p>在寒风凛冽的冬季，人们往往倾向于食用温热的食物来御寒保暖，然而，中医却提出了一个与众不同的养生建议：<strong>冬季吃点“凉”的更有助养生。</strong></p><p><strong>冬季吃点“凉”的养生智慧</strong></p><p>中医有<strong>“春夏养阳，秋冬养阴”</strong>的养生原则。冬季阴气盛、阳气衰，万物收敛闭藏，人体也应顺应这一自然规律，注重养阴。</p><p>凉性食物通常具有<strong>养阴、清热、润燥、生津的作用</strong>，适量食用有助于平衡体内的阴阳，达到养生的效果。</p><p>这里的“凉”并非指冰冷的食品，而是指<strong>性质偏凉的食物，如冬瓜、雪梨、萝卜等</strong>。</p><p class="ql-align-center"><br></p><p><strong>冬季适当食用凉性食物有哪些好处？</strong></p><p><strong>1.清热降火，缓解燥症</strong></p><p>冬季气候干燥，加之室内暖气等设备的使用，<strong>人们容易出现上火症状，如口干咽燥、咽喉疼痛、便秘等</strong>。</p><p>适当食用凉性食物，如冬瓜、雪梨、萝卜等，可以<strong>有效清热降火，缓解这些不适症状</strong>。凉性食物能够帮助身体排出多余的热量，平衡体内热气，从而保持身体的舒适和健康。</p>','/api/upload/1878333644632752128.jpg',null);
insert into `article` values ('6','熬夜人参茶、晚安水……奶茶市场刮起了“中医药”养生风','中医养生','877','0','2026-03-14 20:51:27.0','2026-03-14 20:51:27.0',null,null,null,'<p>《中华医藏》收录了我国现存最早的医学巨作《黄帝内经》到清末的中医药学著作，它们记录着中华民族几千年来抗击疾病、护卫健康、养生延年的丰富经验。在《中华医藏》养生卷中包含了74种古籍，其中不乏版本珍贵、具有极高学术价值或濒临失传的中医养生古籍。</p><p class="ql-align-center"><br></p><p>《中华医藏》专家委员会委员 李鸿涛：《中华医藏》养生卷里头有一部书叫做《颐身集》，收录的第一篇就是《摄生消息论》，实际上也是吸收了《黄帝内经》中春夏秋冬的四季养生法，按照四季养生的方式来体现中医药养生保健的理念。</p>','/api/upload/1878333107115917312.jpg',null);
insert into `article_type` values ('1','100','中医养生','0',null,null,null,'2026-03-14 20:51:27.0','2026-03-14 20:51:27.0');
