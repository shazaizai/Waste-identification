/*
 Navicat Premium Data Transfer

 Source Server         : localhost_3306
 Source Server Type    : MySQL
 Source Server Version : 50744
 Source Host           : localhost:3306
 Source Schema         : ruoyi-fastapi

 Target Server Type    : MySQL
 Target Server Version : 50744
 File Encoding         : 65001

 Date: 10/03/2026 15:48:51
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for apscheduler_jobs
-- ----------------------------
DROP TABLE IF EXISTS `apscheduler_jobs`;
CREATE TABLE `apscheduler_jobs`  (
  `id` varchar(191) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `next_run_time` double NULL DEFAULT NULL,
  `job_state` blob NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `ix_apscheduler_jobs_next_run_time`(`next_run_time`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of apscheduler_jobs
-- ----------------------------

-- ----------------------------
-- Table structure for gen_table
-- ----------------------------
DROP TABLE IF EXISTS `gen_table`;
CREATE TABLE `gen_table`  (
  `table_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_name` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '表名称',
  `table_comment` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '表描述',
  `sub_table_name` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '关联子表的表名',
  `sub_table_fk_name` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '子表关联的外键名',
  `class_name` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '实体类名称',
  `tpl_category` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT 'crud' COMMENT '使用的模板（crud单表操作 tree树表操作）',
  `tpl_web_type` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '前端模板类型（element-ui模版 element-plus模版）',
  `package_name` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '生成包路径',
  `module_name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '生成模块名',
  `business_name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '生成业务名',
  `function_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '生成功能名',
  `function_author` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '生成功能作者',
  `gen_type` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0' COMMENT '生成代码方式（0zip压缩包 1自定义路径）',
  `gen_path` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '/' COMMENT '生成路径（不填默认项目路径）',
  `options` varchar(1000) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '其它生成选项',
  `create_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`table_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '代码生成业务表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of gen_table
-- ----------------------------
INSERT INTO `gen_table` VALUES (1, 'sys_garbage_category', '垃圾类别表', NULL, NULL, 'SysGarbageCategory', 'crud', 'element-plus', 'module_category.category', 'category', 'CategoryClass', '垃圾类别', 'insistence', '0', '/', '{\"treeCode\": null, \"treeParentCode\": null, \"treeName\": null, \"parentMenuId\": 2000}', 'admin', '2026-01-27 11:10:25', 'admin', '2026-01-27 13:32:13', NULL);
INSERT INTO `gen_table` VALUES (2, 'sys_garbage_record', '垃圾记录表', NULL, NULL, 'SysGarbageRecord', 'crud', 'element-plus', 'module_category.categoryClassification', 'categoryClassification', 'categoryClassification', '垃圾分类', 'insistence', '0', '/', '{\"treeCode\": null, \"treeParentCode\": null, \"treeName\": null, \"parentMenuId\": 2000}', 'admin', '2026-01-27 11:10:25', 'admin', '2026-01-27 13:57:16', NULL);

-- ----------------------------
-- Table structure for gen_table_column
-- ----------------------------
DROP TABLE IF EXISTS `gen_table_column`;
CREATE TABLE `gen_table_column`  (
  `column_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_id` bigint(20) NULL DEFAULT NULL COMMENT '归属表编号',
  `column_name` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '列名称',
  `column_comment` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '列描述',
  `column_type` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '列类型',
  `python_type` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT 'PYTHON类型',
  `python_field` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT 'PYTHON字段名',
  `is_pk` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '是否主键（1是）',
  `is_increment` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '是否自增（1是）',
  `is_required` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '是否必填（1是）',
  `is_unique` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '是否唯一（1是）',
  `is_insert` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '是否为插入字段（1是）',
  `is_edit` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '是否编辑字段（1是）',
  `is_list` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '是否列表字段（1是）',
  `is_query` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '是否查询字段（1是）',
  `query_type` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT 'EQ' COMMENT '查询方式（等于、不等于、大于、小于、范围）',
  `html_type` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '显示类型（文本框、文本域、下拉框、复选框、单选框、日期控件）',
  `dict_type` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '字典类型',
  `sort` int(11) NULL DEFAULT NULL COMMENT '排序',
  `create_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`column_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 26 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '代码生成业务表字段' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of gen_table_column
-- ----------------------------
INSERT INTO `gen_table_column` VALUES (1, 1, 'category_id', '分类ID', 'bigint(20)', 'int', 'categoryId', '1', '1', '0', NULL, '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2026-01-27 11:10:25', 'admin', '2026-01-27 13:32:13');
INSERT INTO `gen_table_column` VALUES (2, 1, 'category_code', '分类编码（如recyclable）', 'varchar(50)', 'str', 'categoryCode', '0', '0', '1', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2026-01-27 11:10:25', 'admin', '2026-01-27 13:32:13');
INSERT INTO `gen_table_column` VALUES (3, 1, 'category_name', '分类名称（如可回收物）', 'varchar(100)', 'str', 'categoryName', '0', '0', '1', NULL, '1', '1', '1', '1', 'LIKE', 'input', '', 3, 'admin', '2026-01-27 11:10:25', 'admin', '2026-01-27 13:32:13');
INSERT INTO `gen_table_column` VALUES (4, 1, 'sort', '排序', 'int(4)', 'int', 'sort', '0', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2026-01-27 11:10:25', 'admin', '2026-01-27 13:32:13');
INSERT INTO `gen_table_column` VALUES (5, 1, 'status', '状态（0正常 1停用）', 'char(1)', 'str', 'status', '0', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'radio', '', 5, 'admin', '2026-01-27 11:10:25', 'admin', '2026-01-27 13:32:13');
INSERT INTO `gen_table_column` VALUES (6, 1, 'del_flag', '删除标志（0存在 2删除）', 'char(1)', 'str', 'delFlag', '0', '0', '0', NULL, '1', NULL, NULL, NULL, 'EQ', 'input', '', 6, 'admin', '2026-01-27 11:10:25', 'admin', '2026-01-27 13:32:13');
INSERT INTO `gen_table_column` VALUES (7, 1, 'create_by', '创建者', 'varchar(64)', 'str', 'createBy', '0', '0', '0', NULL, '1', NULL, NULL, NULL, 'EQ', 'input', '', 7, 'admin', '2026-01-27 11:10:25', 'admin', '2026-01-27 13:32:13');
INSERT INTO `gen_table_column` VALUES (8, 1, 'create_time', '创建时间', 'datetime', 'datetime', 'createTime', '0', '0', '0', NULL, '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 8, 'admin', '2026-01-27 11:10:25', 'admin', '2026-01-27 13:32:13');
INSERT INTO `gen_table_column` VALUES (9, 1, 'update_by', '更新者', 'varchar(64)', 'str', 'updateBy', '0', '0', '0', NULL, '1', '1', NULL, NULL, 'EQ', 'input', '', 9, 'admin', '2026-01-27 11:10:25', 'admin', '2026-01-27 13:32:13');
INSERT INTO `gen_table_column` VALUES (10, 1, 'update_time', '更新时间', 'datetime', 'datetime', 'updateTime', '0', '0', '0', NULL, '1', '1', NULL, NULL, 'EQ', 'datetime', '', 10, 'admin', '2026-01-27 11:10:25', 'admin', '2026-01-27 13:32:13');
INSERT INTO `gen_table_column` VALUES (11, 1, 'remark', '备注', 'varchar(500)', 'str', 'remark', '0', '0', '0', NULL, '1', '1', '1', NULL, 'EQ', 'input', '', 11, 'admin', '2026-01-27 11:10:25', 'admin', '2026-01-27 13:32:13');
INSERT INTO `gen_table_column` VALUES (12, 2, 'record_id', '记录ID', 'bigint(20)', 'int', 'recordId', '1', '1', '0', NULL, '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2026-01-27 11:10:25', 'admin', '2026-01-27 13:57:16');
INSERT INTO `gen_table_column` VALUES (13, 2, 'category_id', '垃圾类别ID（关联sys_garbage_category）', 'bigint(20)', 'int', 'categoryId', '0', '0', '1', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2026-01-27 11:10:25', 'admin', '2026-01-27 13:57:16');
INSERT INTO `gen_table_column` VALUES (14, 2, 'image_url', '垃圾图片路径（建议存服务器路径，而非Base64）', 'varchar(500)', 'str', 'imageUrl', '0', '0', '1', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2026-01-27 11:10:25', 'admin', '2026-01-27 13:57:16');
INSERT INTO `gen_table_column` VALUES (15, 2, 'status', '处理状态（0待处理 1已处理）', 'char(1)', 'str', 'status', '0', '0', '1', NULL, '1', '1', '1', '1', 'EQ', 'radio', '', 4, 'admin', '2026-01-27 11:10:25', 'admin', '2026-01-27 13:57:16');
INSERT INTO `gen_table_column` VALUES (16, 2, 'upload_user_id', '上传用户ID（关联sys_user）', 'bigint(20)', 'int', 'uploadUserId', '0', '0', '1', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2026-01-27 11:10:26', 'admin', '2026-01-27 13:57:16');
INSERT INTO `gen_table_column` VALUES (17, 2, 'upload_time', '上传时间', 'datetime', 'datetime', 'uploadTime', '0', '0', '1', NULL, '1', '1', '1', '1', 'EQ', 'datetime', '', 6, 'admin', '2026-01-27 11:10:26', 'admin', '2026-01-27 13:57:16');
INSERT INTO `gen_table_column` VALUES (18, 2, 'process_user_id', '处理用户ID（关联sys_user）', 'bigint(20)', 'int', 'processUserId', '0', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'input', '', 7, 'admin', '2026-01-27 11:10:26', 'admin', '2026-01-27 13:57:16');
INSERT INTO `gen_table_column` VALUES (19, 2, 'process_time', '处理时间', 'datetime', 'datetime', 'processTime', '0', '0', '0', NULL, '1', '1', '1', '1', 'EQ', 'datetime', '', 8, 'admin', '2026-01-27 11:10:26', 'admin', '2026-01-27 13:57:16');
INSERT INTO `gen_table_column` VALUES (20, 2, 'del_flag', '删除标志（0存在 2删除）', 'char(1)', 'str', 'delFlag', '0', '0', '0', NULL, '1', NULL, NULL, NULL, 'EQ', 'input', '', 9, 'admin', '2026-01-27 11:10:26', 'admin', '2026-01-27 13:57:16');
INSERT INTO `gen_table_column` VALUES (21, 2, 'create_by', '创建者', 'varchar(64)', 'str', 'createBy', '0', '0', '0', NULL, '1', NULL, NULL, NULL, 'EQ', 'input', '', 10, 'admin', '2026-01-27 11:10:26', 'admin', '2026-01-27 13:57:16');
INSERT INTO `gen_table_column` VALUES (22, 2, 'create_time', '创建时间', 'datetime', 'datetime', 'createTime', '0', '0', '0', NULL, '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 11, 'admin', '2026-01-27 11:10:26', 'admin', '2026-01-27 13:57:16');
INSERT INTO `gen_table_column` VALUES (23, 2, 'update_by', '更新者', 'varchar(64)', 'str', 'updateBy', '0', '0', '0', NULL, '1', '1', NULL, NULL, 'EQ', 'input', '', 12, 'admin', '2026-01-27 11:10:26', 'admin', '2026-01-27 13:57:16');
INSERT INTO `gen_table_column` VALUES (24, 2, 'update_time', '更新时间', 'datetime', 'datetime', 'updateTime', '0', '0', '0', NULL, '1', '1', NULL, NULL, 'EQ', 'datetime', '', 13, 'admin', '2026-01-27 11:10:26', 'admin', '2026-01-27 13:57:16');
INSERT INTO `gen_table_column` VALUES (25, 2, 'remark', '备注', 'varchar(500)', 'str', 'remark', '0', '0', '0', NULL, '1', '1', '1', NULL, 'EQ', 'input', '', 14, 'admin', '2026-01-27 11:10:26', 'admin', '2026-01-27 13:57:16');

-- ----------------------------
-- Table structure for sys_config
-- ----------------------------
DROP TABLE IF EXISTS `sys_config`;
CREATE TABLE `sys_config`  (
  `config_id` int(5) NOT NULL AUTO_INCREMENT COMMENT '参数主键',
  `config_name` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '参数名称',
  `config_key` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '参数键名',
  `config_value` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '参数键值',
  `config_type` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT 'N' COMMENT '系统内置（Y是 N否）',
  `create_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`config_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '参数配置表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_config
-- ----------------------------
INSERT INTO `sys_config` VALUES (1, '主框架页-默认皮肤样式名称', 'sys.index.skinName', 'skin-blue', 'Y', 'admin', '2026-01-19 13:55:53', '', NULL, '蓝色 skin-blue、绿色 skin-green、紫色 skin-purple、红色 skin-red、黄色 skin-yellow');
INSERT INTO `sys_config` VALUES (2, '用户管理-账号初始密码', 'sys.user.initPassword', '123456', 'Y', 'admin', '2026-01-19 13:55:53', '', NULL, '初始化密码 123456');
INSERT INTO `sys_config` VALUES (3, '主框架页-侧边栏主题', 'sys.index.sideTheme', 'theme-dark', 'Y', 'admin', '2026-01-19 13:55:53', '', NULL, '深色主题theme-dark，浅色主题theme-light');
INSERT INTO `sys_config` VALUES (4, '账号自助-验证码开关', 'sys.account.captchaEnabled', 'true', 'Y', 'admin', '2026-01-19 13:55:53', '', NULL, '是否开启验证码功能（true开启，false关闭）');
INSERT INTO `sys_config` VALUES (5, '账号自助-是否开启用户注册功能', 'sys.account.registerUser', 'true', 'Y', 'admin', '2026-01-19 13:55:53', 'admin', '2026-03-05 15:48:15', '是否开启注册用户功能（true开启，false关闭）');
INSERT INTO `sys_config` VALUES (6, '用户登录-黑名单列表', 'sys.login.blackIPList', '', 'Y', 'admin', '2026-01-19 13:55:53', '', NULL, '设置登录IP黑名单限制，多个匹配项以;分隔，支持匹配（*通配、网段）');
INSERT INTO `sys_config` VALUES (7, '用户管理-初始密码修改策略', 'sys.account.initPasswordModify', '1', 'Y', 'admin', '2026-01-19 13:55:53', '', NULL, '0：初始密码修改策略关闭，没有任何提示，1：提醒用户，如果未修改初始密码，则在登录时就会提醒修改密码对话框');
INSERT INTO `sys_config` VALUES (8, '用户管理-账号密码更新周期', 'sys.account.passwordValidateDays', '0', 'Y', 'admin', '2026-01-19 13:55:53', '', NULL, '密码更新周期（填写数字，数据初始化值为0不限制，若修改必须为大于0小于365的正整数），如果超过这个周期登录系统时，则在登录时就会提醒修改密码对话框');

-- ----------------------------
-- Table structure for sys_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_dept`;
CREATE TABLE `sys_dept`  (
  `dept_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '部门id',
  `parent_id` bigint(20) NULL DEFAULT 0 COMMENT '父部门id',
  `ancestors` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '祖级列表',
  `dept_name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '部门名称',
  `order_num` int(4) NULL DEFAULT 0 COMMENT '显示顺序',
  `leader` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '负责人',
  `phone` varchar(11) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '联系电话',
  `email` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '邮箱',
  `status` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0' COMMENT '部门状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`dept_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 110 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '部门表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_dept
-- ----------------------------
INSERT INTO `sys_dept` VALUES (100, 0, '0', '集团总公司', 0, '年糕', '15888888888', 'niangao@qq.com', '0', '0', 'admin', '2026-01-19 13:55:53', '', NULL);
INSERT INTO `sys_dept` VALUES (101, 100, '0,100', '深圳分公司', 1, '年糕', '15888888888', 'niangao@qq.com', '0', '0', 'admin', '2026-01-19 13:55:53', '', NULL);
INSERT INTO `sys_dept` VALUES (102, 100, '0,100', '长沙分公司', 2, '年糕', '15888888888', 'niangao@qq.com', '0', '0', 'admin', '2026-01-19 13:55:53', '', NULL);
INSERT INTO `sys_dept` VALUES (103, 101, '0,100,101', '研发部门', 1, '年糕', '15888888888', 'niangao@qq.com', '0', '0', 'admin', '2026-01-19 13:55:53', '', NULL);
INSERT INTO `sys_dept` VALUES (104, 101, '0,100,101', '市场部门', 2, '年糕', '15888888888', 'niangao@qq.com', '0', '0', 'admin', '2026-01-19 13:55:53', '', NULL);
INSERT INTO `sys_dept` VALUES (105, 101, '0,100,101', '测试部门', 3, '年糕', '15888888888', 'niangao@qq.com', '0', '0', 'admin', '2026-01-19 13:55:53', '', NULL);
INSERT INTO `sys_dept` VALUES (106, 101, '0,100,101', '财务部门', 4, '年糕', '15888888888', 'niangao@qq.com', '0', '0', 'admin', '2026-01-19 13:55:53', '', NULL);
INSERT INTO `sys_dept` VALUES (107, 101, '0,100,101', '运维部门', 5, '年糕', '15888888888', 'niangao@qq.com', '0', '0', 'admin', '2026-01-19 13:55:53', '', NULL);
INSERT INTO `sys_dept` VALUES (108, 102, '0,100,102', '市场部门', 1, '年糕', '15888888888', 'niangao@qq.com', '0', '0', 'admin', '2026-01-19 13:55:53', '', NULL);
INSERT INTO `sys_dept` VALUES (109, 102, '0,100,102', '财务部门', 2, '年糕', '15888888888', 'niangao@qq.com', '0', '0', 'admin', '2026-01-19 13:55:53', '', NULL);

-- ----------------------------
-- Table structure for sys_dict_data
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_data`;
CREATE TABLE `sys_dict_data`  (
  `dict_code` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '字典编码',
  `dict_sort` int(4) NULL DEFAULT 0 COMMENT '字典排序',
  `dict_label` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '字典标签',
  `dict_value` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '字典键值',
  `dict_type` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '字典类型',
  `css_class` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '样式属性（其他样式扩展）',
  `list_class` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '表格回显样式',
  `is_default` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT 'N' COMMENT '是否默认（Y是 N否）',
  `status` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_code`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 33 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '字典数据表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_dict_data
-- ----------------------------
INSERT INTO `sys_dict_data` VALUES (1, 1, '男', '0', 'sys_user_sex', '', '', 'Y', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '性别男');
INSERT INTO `sys_dict_data` VALUES (2, 2, '女', '1', 'sys_user_sex', '', '', 'N', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '性别女');
INSERT INTO `sys_dict_data` VALUES (3, 3, '未知', '2', 'sys_user_sex', '', '', 'N', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '性别未知');
INSERT INTO `sys_dict_data` VALUES (4, 1, '显示', '0', 'sys_show_hide', '', 'primary', 'Y', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '显示菜单');
INSERT INTO `sys_dict_data` VALUES (5, 2, '隐藏', '1', 'sys_show_hide', '', 'danger', 'N', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '隐藏菜单');
INSERT INTO `sys_dict_data` VALUES (6, 1, '正常', '0', 'sys_normal_disable', '', 'primary', 'Y', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (7, 2, '停用', '1', 'sys_normal_disable', '', 'danger', 'N', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (8, 1, '正常', '0', 'sys_job_status', '', 'primary', 'Y', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (9, 2, '暂停', '1', 'sys_job_status', '', 'danger', 'N', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (10, 1, '默认', 'default', 'sys_job_group', '', '', 'Y', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '默认分组');
INSERT INTO `sys_dict_data` VALUES (11, 2, '数据库', 'sqlalchemy', 'sys_job_group', '', '', 'N', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '数据库分组');
INSERT INTO `sys_dict_data` VALUES (12, 3, 'redis', 'redis', 'sys_job_group', '', '', 'N', '0', 'admin', '2026-01-19 13:55:53', '', NULL, 'reids分组');
INSERT INTO `sys_dict_data` VALUES (13, 1, '默认', 'default', 'sys_job_executor', '', '', 'N', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '线程池');
INSERT INTO `sys_dict_data` VALUES (14, 2, '进程池', 'processpool', 'sys_job_executor', '', '', 'N', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '进程池');
INSERT INTO `sys_dict_data` VALUES (15, 1, '是', 'Y', 'sys_yes_no', '', 'primary', 'Y', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '系统默认是');
INSERT INTO `sys_dict_data` VALUES (16, 2, '否', 'N', 'sys_yes_no', '', 'danger', 'N', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '系统默认否');
INSERT INTO `sys_dict_data` VALUES (17, 1, '通知', '1', 'sys_notice_type', '', 'warning', 'Y', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '通知');
INSERT INTO `sys_dict_data` VALUES (18, 2, '公告', '2', 'sys_notice_type', '', 'success', 'N', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '公告');
INSERT INTO `sys_dict_data` VALUES (19, 1, '正常', '0', 'sys_notice_status', '', 'primary', 'Y', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (20, 2, '关闭', '1', 'sys_notice_status', '', 'danger', 'N', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '关闭状态');
INSERT INTO `sys_dict_data` VALUES (21, 99, '其他', '0', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '其他操作');
INSERT INTO `sys_dict_data` VALUES (22, 1, '新增', '1', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '新增操作');
INSERT INTO `sys_dict_data` VALUES (23, 2, '修改', '2', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '修改操作');
INSERT INTO `sys_dict_data` VALUES (24, 3, '删除', '3', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '删除操作');
INSERT INTO `sys_dict_data` VALUES (25, 4, '授权', '4', 'sys_oper_type', '', 'primary', 'N', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '授权操作');
INSERT INTO `sys_dict_data` VALUES (26, 5, '导出', '5', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '导出操作');
INSERT INTO `sys_dict_data` VALUES (27, 6, '导入', '6', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '导入操作');
INSERT INTO `sys_dict_data` VALUES (28, 7, '强退', '7', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '强退操作');
INSERT INTO `sys_dict_data` VALUES (29, 8, '生成代码', '8', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '生成操作');
INSERT INTO `sys_dict_data` VALUES (30, 9, '清空数据', '9', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '清空操作');
INSERT INTO `sys_dict_data` VALUES (31, 1, '成功', '0', 'sys_common_status', '', 'primary', 'N', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (32, 2, '失败', '1', 'sys_common_status', '', 'danger', 'N', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '停用状态');

-- ----------------------------
-- Table structure for sys_dict_type
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_type`;
CREATE TABLE `sys_dict_type`  (
  `dict_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '字典主键',
  `dict_name` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '字典名称',
  `dict_type` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '字典类型',
  `status` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_id`) USING BTREE,
  UNIQUE INDEX `dict_type`(`dict_type`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '字典类型表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_dict_type
-- ----------------------------
INSERT INTO `sys_dict_type` VALUES (1, '用户性别', 'sys_user_sex', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '用户性别列表');
INSERT INTO `sys_dict_type` VALUES (2, '菜单状态', 'sys_show_hide', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '菜单状态列表');
INSERT INTO `sys_dict_type` VALUES (3, '系统开关', 'sys_normal_disable', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '系统开关列表');
INSERT INTO `sys_dict_type` VALUES (4, '任务状态', 'sys_job_status', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '任务状态列表');
INSERT INTO `sys_dict_type` VALUES (5, '任务分组', 'sys_job_group', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '任务分组列表');
INSERT INTO `sys_dict_type` VALUES (6, '任务执行器', 'sys_job_executor', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '任务执行器列表');
INSERT INTO `sys_dict_type` VALUES (7, '系统是否', 'sys_yes_no', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '系统是否列表');
INSERT INTO `sys_dict_type` VALUES (8, '通知类型', 'sys_notice_type', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '通知类型列表');
INSERT INTO `sys_dict_type` VALUES (9, '通知状态', 'sys_notice_status', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '通知状态列表');
INSERT INTO `sys_dict_type` VALUES (10, '操作类型', 'sys_oper_type', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '操作类型列表');
INSERT INTO `sys_dict_type` VALUES (11, '系统状态', 'sys_common_status', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '登录状态列表');

-- ----------------------------
-- Table structure for sys_garbage_category
-- ----------------------------
DROP TABLE IF EXISTS `sys_garbage_category`;
CREATE TABLE `sys_garbage_category`  (
  `category_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '分类ID',
  `category_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '分类编码（如recyclable）',
  `category_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '分类名称（如可回收物）',
  `sort` int(4) NULL DEFAULT 0 COMMENT '排序',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '删除标志（0存在 2删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`category_id`) USING BTREE,
  UNIQUE INDEX `uk_category_code`(`category_code`) USING BTREE COMMENT '分类编码唯一'
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '垃圾类别表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_garbage_category
-- ----------------------------
INSERT INTO `sys_garbage_category` VALUES (1, 'cans', '废金属', 1, '0', '0', '', '2026-01-27 11:07:55', 'admin', '2026-03-05 16:13:54', NULL);
INSERT INTO `sys_garbage_category` VALUES (2, 'glass', '废玻璃', 2, '0', '0', '', '2026-01-27 11:07:55', '', NULL, NULL);
INSERT INTO `sys_garbage_category` VALUES (3, 'plastic', '废塑料', 3, '0', '0', '', '2026-01-27 11:07:55', '', NULL, NULL);
INSERT INTO `sys_garbage_category` VALUES (4, 'Btest', '砖石废料', 4, '0', '0', '', '2026-01-27 11:07:55', '', NULL, NULL);

-- ----------------------------
-- Table structure for sys_garbage_record
-- ----------------------------
DROP TABLE IF EXISTS `sys_garbage_record`;
CREATE TABLE `sys_garbage_record`  (
  `record_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `category_id` bigint(20) NOT NULL COMMENT '垃圾类别ID（关联sys_garbage_category）',
  `image_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '垃圾图片路径（建议存服务器路径，而非Base64）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '0' COMMENT '处理状态（0待处理 1已处理）',
  `upload_user_id` bigint(20) NULL DEFAULT NULL COMMENT '上传用户ID（关联sys_user）',
  `upload_time` datetime NOT NULL COMMENT '上传时间',
  `process_user_id` bigint(20) NULL DEFAULT NULL COMMENT '处理用户ID（关联sys_user）',
  `process_time` datetime NULL DEFAULT NULL COMMENT '处理时间',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '删除标志（0存在 2删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`record_id`) USING BTREE,
  INDEX `idx_category_id`(`category_id`) USING BTREE COMMENT '分类ID索引',
  INDEX `idx_upload_user_id`(`upload_user_id`) USING BTREE COMMENT '上传用户索引',
  INDEX `idx_status`(`status`) USING BTREE COMMENT '处理状态索引'
) ENGINE = InnoDB AUTO_INCREMENT = 28 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '垃圾记录表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_garbage_record
-- ----------------------------
INSERT INTO `sys_garbage_record` VALUES (24, 3, '/profile/upload/2026/03/09/Monitoring_photo_test_25-Mar_11-31-09_01_20260309163343A417.jpg', '1', 1, '2026-03-09 08:33:44', 1, '2026-03-09 08:34:49', NULL, 'admin', '2026-03-09 16:33:44', 'admin', '2026-03-09 16:37:02', '建议根据材质 分类回收后再生造粒 ，用于制造新的塑料制品，或者通过化学分解（如热解）转化为燃料油。111');
INSERT INTO `sys_garbage_record` VALUES (25, 4, '/profile/upload/2026/03/09/254180.000000_20260309163353A530.png', '0', 1, '2026-03-09 08:33:53', 1, '2026-03-09 08:37:04', NULL, 'admin', '2026-03-09 16:33:53', 'admin', '2026-03-09 16:37:06', '建议进行破碎筛分，作为再生骨料用于道路基层、生产再生砖或混凝土砌块。22');
INSERT INTO `sys_garbage_record` VALUES (26, 1, '/profile/upload/2026/03/09/Monitoring_photo_2_test_25-Mar_12-06-41_01_20260309163411A125.jpg', '0', 1, '2026-03-09 08:34:12', NULL, NULL, NULL, 'admin', '2026-03-09 16:34:12', 'admin', '2026-03-09 16:34:12', NULL);
INSERT INTO `sys_garbage_record` VALUES (27, 2, '/profile/upload/2026/03/09/prepared_data_all_MGS_19-Oct_19-16-13_01_20260309163425A531.jpg', '0', 1, '2026-03-09 08:34:25', NULL, NULL, NULL, 'admin', '2026-03-09 16:34:25', 'admin', '2026-03-09 16:34:25', NULL);

-- ----------------------------
-- Table structure for sys_job
-- ----------------------------
DROP TABLE IF EXISTS `sys_job`;
CREATE TABLE `sys_job`  (
  `job_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '任务ID',
  `job_name` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT 'default' COMMENT '任务组名',
  `job_executor` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT 'default' COMMENT '任务执行器',
  `invoke_target` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '调用目标字符串',
  `job_args` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '位置参数',
  `job_kwargs` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '关键字参数',
  `cron_expression` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT 'cron执行表达式',
  `misfire_policy` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '3' COMMENT '计划执行错误策略（1立即执行 2执行一次 3放弃执行）',
  `concurrent` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '1' COMMENT '是否并发执行（0允许 1禁止）',
  `status` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0' COMMENT '状态（0正常 1暂停）',
  `create_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '备注信息',
  PRIMARY KEY (`job_id`, `job_name`, `job_group`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '定时任务调度表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_job
-- ----------------------------
INSERT INTO `sys_job` VALUES (1, '系统默认（无参）', 'default', 'default', 'module_task.scheduler_test.job', NULL, NULL, '0/10 * * * * ?', '3', '1', '1', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_job` VALUES (2, '系统默认（有参）', 'default', 'default', 'module_task.scheduler_test.job', 'test', NULL, '0/15 * * * * ?', '3', '1', '1', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_job` VALUES (3, '系统默认（多参）', 'default', 'default', 'module_task.scheduler_test.job', 'new', '{\"test\": 111}', '0/20 * * * * ?', '3', '1', '1', 'admin', '2026-01-19 13:55:53', '', NULL, '');

-- ----------------------------
-- Table structure for sys_job_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_job_log`;
CREATE TABLE `sys_job_log`  (
  `job_log_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '任务日志ID',
  `job_name` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '任务组名',
  `job_executor` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '任务执行器',
  `invoke_target` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '调用目标字符串',
  `job_args` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '位置参数',
  `job_kwargs` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '关键字参数',
  `job_trigger` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '任务触发器',
  `job_message` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '日志信息',
  `status` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0' COMMENT '执行状态（0正常 1失败）',
  `exception_info` varchar(2000) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '异常信息',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`job_log_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '定时任务调度日志表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_job_log
-- ----------------------------

-- ----------------------------
-- Table structure for sys_logininfor
-- ----------------------------
DROP TABLE IF EXISTS `sys_logininfor`;
CREATE TABLE `sys_logininfor`  (
  `info_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '访问ID',
  `user_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '用户账号',
  `ipaddr` varchar(128) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '登录IP地址',
  `login_location` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '登录地点',
  `browser` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '浏览器类型',
  `os` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '操作系统',
  `status` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0' COMMENT '登录状态（0成功 1失败）',
  `msg` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '提示消息',
  `login_time` datetime NULL DEFAULT NULL COMMENT '访问时间',
  PRIMARY KEY (`info_id`) USING BTREE,
  INDEX `idx_sys_logininfor_s`(`status`) USING BTREE,
  INDEX `idx_sys_logininfor_lt`(`login_time`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 135 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '系统访问记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_logininfor
-- ----------------------------
INSERT INTO `sys_logininfor` VALUES (100, 'admin', '', '未知', 'Chrome 143', 'Windows 10', '0', '登录成功', '2026-01-19 13:59:13');
INSERT INTO `sys_logininfor` VALUES (101, 'admin', '', '未知', 'Chrome 144', 'Windows 10', '0', '登录成功', '2026-01-27 10:31:28');
INSERT INTO `sys_logininfor` VALUES (102, 'admin', '', '未知', 'Chrome 144', 'Windows 10', '0', '登录成功', '2026-01-27 11:08:24');
INSERT INTO `sys_logininfor` VALUES (103, 'admin', '', '未知', 'Chrome 144', 'Windows 10', '0', '登录成功', '2026-01-27 13:30:47');
INSERT INTO `sys_logininfor` VALUES (104, 'admin', '', '未知', 'Chrome 144', 'Windows 10', '0', '登录成功', '2026-01-30 15:43:09');
INSERT INTO `sys_logininfor` VALUES (105, 'admin', '', '未知', 'Chrome 144', 'Windows 10', '0', '登录成功', '2026-02-03 09:55:35');
INSERT INTO `sys_logininfor` VALUES (106, 'admin', '', '未知', 'Chrome 144', 'Windows 10', '0', '登录成功', '2026-02-03 10:46:57');
INSERT INTO `sys_logininfor` VALUES (107, 'admin', '', '未知', 'Chrome 144', 'Windows 10', '0', '登录成功', '2026-02-03 16:00:59');
INSERT INTO `sys_logininfor` VALUES (108, 'admin', '', '未知', 'Chrome 145', 'Windows 10', '0', '登录成功', '2026-03-02 11:22:33');
INSERT INTO `sys_logininfor` VALUES (109, 'admin', '', '未知', 'Chrome 145', 'Windows 10', '0', '登录成功', '2026-03-02 13:48:36');
INSERT INTO `sys_logininfor` VALUES (110, 'admin', '', '未知', 'Chrome 145', 'Windows 10', '0', '登录成功', '2026-03-03 15:30:25');
INSERT INTO `sys_logininfor` VALUES (111, 'admin', '', '未知', 'Chrome 145', 'Windows 10', '0', '登录成功', '2026-03-04 08:45:46');
INSERT INTO `sys_logininfor` VALUES (112, 'admin', '', '未知', 'Chrome 145', 'Windows 10', '0', '登录成功', '2026-03-04 10:39:11');
INSERT INTO `sys_logininfor` VALUES (113, 'admin', '', '未知', 'Chrome 145', 'Windows 10', '1', '验证码错误', '2026-03-04 13:44:10');
INSERT INTO `sys_logininfor` VALUES (114, 'admin', '', '未知', 'Chrome 145', 'Windows 10', '0', '登录成功', '2026-03-04 13:44:13');
INSERT INTO `sys_logininfor` VALUES (115, 'admin', '', '未知', 'Chrome 145', 'Windows 10', '0', '登录成功', '2026-03-04 14:22:11');
INSERT INTO `sys_logininfor` VALUES (116, 'admin', '', '未知', 'Electron 39', 'Windows 10', '1', '密码错误', '2026-03-04 15:39:16');
INSERT INTO `sys_logininfor` VALUES (117, 'admin', '', '未知', 'Electron 39', 'Windows 10', '0', '登录成功', '2026-03-04 15:39:35');
INSERT INTO `sys_logininfor` VALUES (118, 'admin', '', '未知', 'Chrome 145', 'Windows 10', '0', '登录成功', '2026-03-04 15:40:52');
INSERT INTO `sys_logininfor` VALUES (119, 'admin', '', '未知', 'Chrome 145', 'Windows 10', '0', '登录成功', '2026-03-04 17:10:24');
INSERT INTO `sys_logininfor` VALUES (120, 'admin', '', '未知', 'Chrome 145', 'Windows 10', '0', '登录成功', '2026-03-04 17:23:23');
INSERT INTO `sys_logininfor` VALUES (121, 'test', '', '未知', 'Chrome 145', 'Windows 10', '0', '登录成功', '2026-03-04 17:24:12');
INSERT INTO `sys_logininfor` VALUES (122, 'admin', '', '未知', 'Chrome 145', 'Windows 10', '0', '登录成功', '2026-03-04 17:24:28');
INSERT INTO `sys_logininfor` VALUES (123, 'test', '', '未知', 'Chrome 145', 'Windows 10', '0', '登录成功', '2026-03-04 17:24:54');
INSERT INTO `sys_logininfor` VALUES (124, 'admin', '', '未知', 'Chrome 145', 'Windows 10', '0', '登录成功', '2026-03-04 17:25:46');
INSERT INTO `sys_logininfor` VALUES (125, 'admin', '', '未知', 'Chrome 145', 'Windows 10', '0', '登录成功', '2026-03-05 15:15:41');
INSERT INTO `sys_logininfor` VALUES (126, 'admin', '', '未知', 'Chrome 145', 'Windows 10', '0', '登录成功', '2026-03-05 16:05:14');
INSERT INTO `sys_logininfor` VALUES (127, 'admin', '', '未知', 'Electron 39', 'Windows 10', '0', '登录成功', '2026-03-05 16:17:38');
INSERT INTO `sys_logininfor` VALUES (128, 'test01', '', '未知', 'Chrome 145', 'Windows 10', '0', '登录成功', '2026-03-05 16:48:49');
INSERT INTO `sys_logininfor` VALUES (129, 'admin', '', '未知', 'Chrome 145', 'Windows 10', '1', '验证码已失效', '2026-03-05 16:54:09');
INSERT INTO `sys_logininfor` VALUES (130, 'admin', '', '未知', 'Chrome 145', 'Windows 10', '0', '登录成功', '2026-03-05 16:54:12');
INSERT INTO `sys_logininfor` VALUES (131, 'admin', '', '未知', 'Chrome 145', 'Windows 10', '0', '登录成功', '2026-03-05 17:05:12');
INSERT INTO `sys_logininfor` VALUES (132, 'admin', '', '未知', 'Chrome 145', 'Windows 10', '0', '登录成功', '2026-03-05 17:21:24');
INSERT INTO `sys_logininfor` VALUES (133, 'admin', '', '未知', 'Chrome 145', 'Windows 10', '0', '登录成功', '2026-03-09 15:32:27');
INSERT INTO `sys_logininfor` VALUES (134, 'admin', '', '未知', 'Electron 39', 'Windows 10', '0', '登录成功', '2026-03-09 15:39:09');

-- ----------------------------
-- Table structure for sys_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_menu`;
CREATE TABLE `sys_menu`  (
  `menu_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '菜单ID',
  `menu_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '菜单名称',
  `parent_id` bigint(20) NULL DEFAULT 0 COMMENT '父菜单ID',
  `order_num` int(4) NULL DEFAULT 0 COMMENT '显示顺序',
  `path` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '路由地址',
  `component` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '组件路径',
  `query` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '路由参数',
  `route_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '路由名称',
  `is_frame` int(1) NULL DEFAULT 1 COMMENT '是否为外链（0是 1否）',
  `is_cache` int(1) NULL DEFAULT 0 COMMENT '是否缓存（0缓存 1不缓存）',
  `menu_type` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '菜单类型（M目录 C菜单 F按钮）',
  `visible` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0' COMMENT '菜单状态（0显示 1隐藏）',
  `status` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0' COMMENT '菜单状态（0正常 1停用）',
  `perms` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '权限标识',
  `icon` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '#' COMMENT '菜单图标',
  `create_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '备注',
  PRIMARY KEY (`menu_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2013 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '菜单权限表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_menu
-- ----------------------------
INSERT INTO `sys_menu` VALUES (1, '系统管理', 0, 1, 'system', NULL, '', '', 1, 0, 'M', '0', '0', '', 'system', 'admin', '2026-01-19 13:55:53', '', NULL, '系统管理目录');
INSERT INTO `sys_menu` VALUES (2, '系统监控', 0, 2, 'monitor', NULL, '', '', 1, 0, 'M', '0', '0', '', 'monitor', 'admin', '2026-01-19 13:55:53', '', NULL, '系统监控目录');
INSERT INTO `sys_menu` VALUES (3, '系统工具', 0, 3, 'tool', NULL, '', '', 1, 0, 'M', '0', '0', '', 'tool', 'admin', '2026-01-19 13:55:53', '', NULL, '系统工具目录');
INSERT INTO `sys_menu` VALUES (100, '用户管理', 1, 1, 'user', 'system/user/index', '', '', 1, 0, 'C', '0', '0', 'system:user:list', 'user', 'admin', '2026-01-19 13:55:53', '', NULL, '用户管理菜单');
INSERT INTO `sys_menu` VALUES (101, '角色管理', 1, 2, 'role', 'system/role/index', '', '', 1, 0, 'C', '0', '0', 'system:role:list', 'peoples', 'admin', '2026-01-19 13:55:53', '', NULL, '角色管理菜单');
INSERT INTO `sys_menu` VALUES (102, '菜单管理', 1, 3, 'menu', 'system/menu/index', '', '', 1, 0, 'C', '0', '0', 'system:menu:list', 'tree-table', 'admin', '2026-01-19 13:55:53', '', NULL, '菜单管理菜单');
INSERT INTO `sys_menu` VALUES (103, '部门管理', 1, 4, 'dept', 'system/dept/index', '', '', 1, 0, 'C', '0', '0', 'system:dept:list', 'tree', 'admin', '2026-01-19 13:55:53', '', NULL, '部门管理菜单');
INSERT INTO `sys_menu` VALUES (104, '岗位管理', 1, 5, 'post', 'system/post/index', '', '', 1, 0, 'C', '0', '0', 'system:post:list', 'post', 'admin', '2026-01-19 13:55:53', '', NULL, '岗位管理菜单');
INSERT INTO `sys_menu` VALUES (105, '字典管理', 1, 6, 'dict', 'system/dict/index', '', '', 1, 0, 'C', '0', '0', 'system:dict:list', 'dict', 'admin', '2026-01-19 13:55:53', '', NULL, '字典管理菜单');
INSERT INTO `sys_menu` VALUES (106, '参数设置', 1, 7, 'config', 'system/config/index', '', '', 1, 0, 'C', '0', '0', 'system:config:list', 'edit', 'admin', '2026-01-19 13:55:53', '', NULL, '参数设置菜单');
INSERT INTO `sys_menu` VALUES (107, '通知公告', 1, 8, 'notice', 'system/notice/index', '', '', 1, 0, 'C', '0', '0', 'system:notice:list', 'message', 'admin', '2026-01-19 13:55:53', '', NULL, '通知公告菜单');
INSERT INTO `sys_menu` VALUES (108, '日志管理', 1, 9, 'log', '', '', '', 1, 0, 'M', '0', '0', '', 'log', 'admin', '2026-01-19 13:55:53', '', NULL, '日志管理菜单');
INSERT INTO `sys_menu` VALUES (109, '在线用户', 2, 1, 'online', 'monitor/online/index', '', '', 1, 0, 'C', '0', '0', 'monitor:online:list', 'online', 'admin', '2026-01-19 13:55:53', '', NULL, '在线用户菜单');
INSERT INTO `sys_menu` VALUES (110, '定时任务', 2, 2, 'job', 'monitor/job/index', '', '', 1, 0, 'C', '0', '0', 'monitor:job:list', 'job', 'admin', '2026-01-19 13:55:53', '', NULL, '定时任务菜单');
INSERT INTO `sys_menu` VALUES (111, '数据监控', 2, 3, 'druid', 'monitor/druid/index', '', '', 1, 0, 'C', '0', '0', 'monitor:druid:list', 'druid', 'admin', '2026-01-19 13:55:53', '', NULL, '数据监控菜单');
INSERT INTO `sys_menu` VALUES (112, '服务监控', 2, 4, 'server', 'monitor/server/index', '', '', 1, 0, 'C', '0', '0', 'monitor:server:list', 'server', 'admin', '2026-01-19 13:55:53', '', NULL, '服务监控菜单');
INSERT INTO `sys_menu` VALUES (113, '缓存监控', 2, 5, 'cache', 'monitor/cache/index', '', '', 1, 0, 'C', '0', '0', 'monitor:cache:list', 'redis', 'admin', '2026-01-19 13:55:53', '', NULL, '缓存监控菜单');
INSERT INTO `sys_menu` VALUES (114, '缓存列表', 2, 6, 'cacheList', 'monitor/cache/list', '', '', 1, 0, 'C', '0', '0', 'monitor:cache:list', 'redis-list', 'admin', '2026-01-19 13:55:53', '', NULL, '缓存列表菜单');
INSERT INTO `sys_menu` VALUES (116, '代码生成', 3, 2, 'gen', 'tool/gen/index', '', '', 1, 0, 'C', '0', '0', 'tool:gen:list', 'code', 'admin', '2026-01-19 13:55:53', '', NULL, '代码生成菜单');
INSERT INTO `sys_menu` VALUES (117, '系统接口', 3, 3, 'swagger', 'tool/swagger/index', '', '', 1, 0, 'C', '0', '0', 'tool:swagger:list', 'swagger', 'admin', '2026-01-19 13:55:53', '', NULL, '系统接口菜单');
INSERT INTO `sys_menu` VALUES (500, '操作日志', 108, 1, 'operlog', 'monitor/operlog/index', '', '', 1, 0, 'C', '0', '0', 'monitor:operlog:list', 'form', 'admin', '2026-01-19 13:55:53', '', NULL, '操作日志菜单');
INSERT INTO `sys_menu` VALUES (501, '登录日志', 108, 2, 'logininfor', 'monitor/logininfor/index', '', '', 1, 0, 'C', '0', '0', 'monitor:logininfor:list', 'logininfor', 'admin', '2026-01-19 13:55:53', '', NULL, '登录日志菜单');
INSERT INTO `sys_menu` VALUES (1000, '用户查询', 100, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:query', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1001, '用户新增', 100, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:add', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1002, '用户修改', 100, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:edit', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1003, '用户删除', 100, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:remove', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1004, '用户导出', 100, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:export', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1005, '用户导入', 100, 6, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:import', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1006, '重置密码', 100, 7, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:resetPwd', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1007, '角色查询', 101, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:query', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1008, '角色新增', 101, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:add', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1009, '角色修改', 101, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:edit', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1010, '角色删除', 101, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:remove', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1011, '角色导出', 101, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:export', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1012, '菜单查询', 102, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:query', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1013, '菜单新增', 102, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:add', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1014, '菜单修改', 102, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:edit', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1015, '菜单删除', 102, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:remove', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1016, '部门查询', 103, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:query', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1017, '部门新增', 103, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:add', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1018, '部门修改', 103, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:edit', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1019, '部门删除', 103, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:remove', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1020, '岗位查询', 104, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:query', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1021, '岗位新增', 104, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:add', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1022, '岗位修改', 104, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:edit', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1023, '岗位删除', 104, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:remove', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1024, '岗位导出', 104, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:export', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1025, '字典查询', 105, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:query', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1026, '字典新增', 105, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:add', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1027, '字典修改', 105, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:edit', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1028, '字典删除', 105, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:remove', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1029, '字典导出', 105, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:export', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1030, '参数查询', 106, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:query', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1031, '参数新增', 106, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:add', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1032, '参数修改', 106, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:edit', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1033, '参数删除', 106, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:remove', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1034, '参数导出', 106, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:export', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1035, '公告查询', 107, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:query', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1036, '公告新增', 107, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:add', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1037, '公告修改', 107, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:edit', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1038, '公告删除', 107, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:remove', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1039, '操作查询', 500, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:query', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1040, '操作删除', 500, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:remove', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1041, '日志导出', 500, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:export', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1042, '登录查询', 501, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:query', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1043, '登录删除', 501, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:remove', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1044, '日志导出', 501, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:export', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1045, '账户解锁', 501, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:unlock', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1046, '在线查询', 109, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:query', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1047, '批量强退', 109, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:batchLogout', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1048, '单条强退', 109, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:forceLogout', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1049, '任务查询', 110, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:query', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1050, '任务新增', 110, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:add', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1051, '任务修改', 110, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:edit', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1052, '任务删除', 110, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:remove', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1053, '状态修改', 110, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:changeStatus', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1054, '任务导出', 110, 6, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:export', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1055, '生成查询', 116, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:query', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1056, '生成修改', 116, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:edit', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1057, '生成删除', 116, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:remove', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1058, '导入代码', 116, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:import', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1059, '预览代码', 116, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:preview', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1060, '生成代码', 116, 6, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:code', '#', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2000, '垃圾分类', 0, 1, '/CategoryClassification', NULL, NULL, '', 1, 0, 'M', '0', '0', NULL, 'people', 'admin', '2026-01-27 11:35:11', 'admin', '2026-01-27 14:03:53', '');
INSERT INTO `sys_menu` VALUES (2001, '垃圾类别', 2000, 1, 'CategoryClass', 'category/CategoryClass/index', NULL, '', 1, 0, 'C', '0', '0', 'category:CategoryClass:list', '#', 'admin', '2026-01-27 13:33:12', '', NULL, '垃圾类别菜单');
INSERT INTO `sys_menu` VALUES (2002, '垃圾类别查询', 2001, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'category:CategoryClass:query', '#', 'admin', '2026-01-27 13:33:12', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2003, '垃圾类别新增', 2001, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'category:CategoryClass:add', '#', 'admin', '2026-01-27 13:33:12', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2004, '垃圾类别修改', 2001, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'category:CategoryClass:edit', '#', 'admin', '2026-01-27 13:33:12', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2005, '垃圾类别删除', 2001, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'category:CategoryClass:remove', '#', 'admin', '2026-01-27 13:33:12', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2006, '垃圾类别导出', 2001, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'category:CategoryClass:export', '#', 'admin', '2026-01-27 13:33:12', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2007, '垃圾分类', 2000, 1, 'categoryClassification', 'categoryClassification/categoryClassification/index', NULL, '', 1, 0, 'C', '0', '0', 'categoryClassification:categoryClassification:list', '#', 'admin', '2026-01-27 14:02:58', '', NULL, '垃圾分类菜单');
INSERT INTO `sys_menu` VALUES (2008, '垃圾分类查询', 2007, 1, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'categoryClassification:categoryClassification:query', '#', 'admin', '2026-01-27 14:02:58', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2009, '垃圾分类新增', 2007, 2, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'categoryClassification:categoryClassification:add', '#', 'admin', '2026-01-27 14:02:58', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2010, '垃圾分类修改', 2007, 3, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'categoryClassification:categoryClassification:edit', '#', 'admin', '2026-01-27 14:02:58', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2011, '垃圾分类删除', 2007, 4, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'categoryClassification:categoryClassification:remove', '#', 'admin', '2026-01-27 14:02:58', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2012, '垃圾分类导出', 2007, 5, '#', '', NULL, '', 1, 0, 'F', '0', '0', 'categoryClassification:categoryClassification:export', '#', 'admin', '2026-01-27 14:02:58', '', NULL, '');

-- ----------------------------
-- Table structure for sys_notice
-- ----------------------------
DROP TABLE IF EXISTS `sys_notice`;
CREATE TABLE `sys_notice`  (
  `notice_id` int(4) NOT NULL AUTO_INCREMENT COMMENT '公告ID',
  `notice_title` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '公告标题',
  `notice_type` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '公告类型（1通知 2公告）',
  `notice_content` longblob NULL COMMENT '公告内容',
  `status` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0' COMMENT '公告状态（0正常 1关闭）',
  `create_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`notice_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '通知公告表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_notice
-- ----------------------------

-- ----------------------------
-- Table structure for sys_oper_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_oper_log`;
CREATE TABLE `sys_oper_log`  (
  `oper_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '日志主键',
  `title` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '模块标题',
  `business_type` int(2) NULL DEFAULT 0 COMMENT '业务类型（0其它 1新增 2修改 3删除）',
  `method` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '方法名称',
  `request_method` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '请求方式',
  `operator_type` int(1) NULL DEFAULT 0 COMMENT '操作类别（0其它 1后台用户 2手机端用户）',
  `oper_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '操作人员',
  `dept_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '部门名称',
  `oper_url` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '请求URL',
  `oper_ip` varchar(128) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '主机地址',
  `oper_location` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '操作地点',
  `oper_param` varchar(2000) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '请求参数',
  `json_result` varchar(2000) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '返回参数',
  `status` int(1) NULL DEFAULT 0 COMMENT '操作状态（0正常 1异常）',
  `error_msg` varchar(2000) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '错误消息',
  `oper_time` datetime NULL DEFAULT NULL COMMENT '操作时间',
  `cost_time` bigint(20) NULL DEFAULT 0 COMMENT '消耗时间',
  PRIMARY KEY (`oper_id`) USING BTREE,
  INDEX `idx_sys_oper_log_bt`(`business_type`) USING BTREE,
  INDEX `idx_sys_oper_log_s`(`status`) USING BTREE,
  INDEX `idx_sys_oper_log_ot`(`oper_time`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 194 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '操作日志记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_oper_log
-- ----------------------------
INSERT INTO `sys_oper_log` VALUES (100, '代码生成', 6, 'module_generator.controller.gen_controller.import_gen_table()', 'POST', 1, 'admin', '研发部门', '/dev-api/tool/gen/importTable', '', '未知', '{\n  \"query_params\": {\n    \"tables\": \"sys_garbage_record,sys_garbage_category\"\n  }\n}', '{\"code\": 200, \"msg\": \"导入成功\", \"success\": true, \"time\": \"2026-01-27T11:10:25.510862\"}', 0, '', '2026-01-27 11:10:25', 38);
INSERT INTO `sys_oper_log` VALUES (101, '菜单管理', 1, 'module_admin.controller.menu_controller.add_system_menu()', 'POST', 1, 'admin', '研发部门', '/dev-api/system/menu', '', '未知', '{\n  \"json_body\": {\n    \"parentId\": 0,\n    \"menuName\": \"垃圾分类\",\n    \"menuType\": \"M\",\n    \"orderNum\": 1,\n    \"isFrame\": 1,\n    \"isCache\": 0,\n    \"visible\": \"0\",\n    \"status\": \"0\",\n    \"path\": \"/CategoryClassification\"\n  }\n}', '{\"code\": 200, \"msg\": \"新增成功\", \"success\": true, \"time\": \"2026-01-27T11:35:10.810331\"}', 0, '', '2026-01-27 11:35:11', 7);
INSERT INTO `sys_oper_log` VALUES (102, '代码生成', 2, 'module_generator.controller.gen_controller.edit_gen_table()', 'PUT', 1, 'admin', '研发部门', '/dev-api/tool/gen', '', '未知', '请求参数过长', '{\"code\": 200, \"msg\": \"更新成功\", \"success\": true, \"time\": \"2026-01-27T13:32:13.372941\"}', 0, '', '2026-01-27 13:32:13', 34);
INSERT INTO `sys_oper_log` VALUES (103, '代码生成', 8, 'module_generator.controller.gen_controller.batch_gen_code()', 'GET', 1, 'admin', '研发部门', '/dev-api/tool/gen/batchGenCode', '', '未知', '{\n  \"query_params\": {\n    \"tables\": \"sys_garbage_category\"\n  }\n}', '{\"code\": 200, \"message\": \"获取成功\"}', 0, '', '2026-01-27 13:32:17', 153);
INSERT INTO `sys_oper_log` VALUES (104, '代码生成', 2, 'module_generator.controller.gen_controller.edit_gen_table()', 'PUT', 1, 'admin', '研发部门', '/dev-api/tool/gen', '', '未知', '请求参数过长', '{\"code\": 200, \"msg\": \"更新成功\", \"success\": true, \"time\": \"2026-01-27T13:57:16.386025\"}', 0, '', '2026-01-27 13:57:16', 329);
INSERT INTO `sys_oper_log` VALUES (105, '代码生成', 8, 'module_generator.controller.gen_controller.batch_gen_code()', 'GET', 1, 'admin', '研发部门', '/dev-api/tool/gen/batchGenCode', '', '未知', '{\n  \"query_params\": {\n    \"tables\": \"sys_garbage_record\"\n  }\n}', '{\"code\": 200, \"message\": \"获取成功\"}', 0, '', '2026-01-27 13:57:41', 134);
INSERT INTO `sys_oper_log` VALUES (106, '菜单管理', 2, 'module_admin.controller.menu_controller.edit_system_menu()', 'PUT', 1, 'admin', '研发部门', '/dev-api/system/menu', '', '未知', '{\n  \"json_body\": {\n    \"menuId\": 2000,\n    \"menuName\": \"垃圾分类\",\n    \"parentId\": 0,\n    \"orderNum\": 1,\n    \"path\": \"/CategoryClassification\",\n    \"component\": null,\n    \"query\": null,\n    \"routeName\": \"\",\n    \"isFrame\": 1,\n    \"isCache\": 0,\n    \"menuType\": \"M\",\n    \"visible\": \"0\",\n    \"status\": \"0\",\n    \"perms\": null,\n    \"icon\": \"people\",\n    \"createBy\": \"admin\",\n    \"createTime\": \"2026-01-27T11:35:11\",\n    \"updateBy\": \"admin\",\n    \"updateTime\": \"2026-01-27T11:35:11\",\n    \"remark\": \"\"\n  }\n}', '{\"code\": 200, \"msg\": \"更新成功\", \"success\": true, \"time\": \"2026-01-27T14:03:52.989316\"}', 0, '', '2026-01-27 14:03:53', 265);
INSERT INTO `sys_oper_log` VALUES (107, '菜单管理', 3, 'module_admin.controller.menu_controller.delete_system_menu()', 'DELETE', 1, 'admin', '研发部门', '/dev-api/system/menu/4', '', '未知', '{\n  \"path_params\": {\n    \"menu_ids\": \"4\"\n  }\n}', '{\"code\": 601, \"msg\": \"菜单已分配,不允许删除\", \"success\": false, \"time\": \"2026-01-27T14:04:06.767972\"}', 1, '菜单已分配,不允许删除', '2026-01-27 14:04:07', 5);
INSERT INTO `sys_oper_log` VALUES (108, '菜单管理', 2, 'module_admin.controller.menu_controller.edit_system_menu()', 'PUT', 1, 'admin', '研发部门', '/dev-api/system/menu', '', '未知', '{\n  \"json_body\": {\n    \"menuId\": 4,\n    \"menuName\": \"若依官网\",\n    \"parentId\": 0,\n    \"orderNum\": 4,\n    \"path\": \"http://ruoyi.vip\",\n    \"component\": null,\n    \"query\": \"\",\n    \"routeName\": \"\",\n    \"isFrame\": 0,\n    \"isCache\": 0,\n    \"menuType\": \"M\",\n    \"visible\": \"1\",\n    \"status\": \"0\",\n    \"perms\": \"\",\n    \"icon\": \"guide\",\n    \"createBy\": \"admin\",\n    \"createTime\": \"2026-01-19T13:55:53\",\n    \"updateBy\": \"\",\n    \"updateTime\": null,\n    \"remark\": \"若依官网地址\"\n  }\n}', '{\"code\": 200, \"msg\": \"更新成功\", \"success\": true, \"time\": \"2026-01-27T14:04:14.438514\"}', 0, '', '2026-01-27 14:04:14', 5);
INSERT INTO `sys_oper_log` VALUES (109, '垃圾分类', 1, 'controller.categoryClassification_controller.add_categoryClassification_categoryClassification()', 'POST', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification', '', '未知', '{\n  \"json_body\": {\n    \"recordId\": null,\n    \"categoryId\": 3,\n    \"imageUrl\": \"/profile/upload/2026/03/04/Monitoring_photo_2_test_25-Mar_12-16-45_01_20260304112250A601.jpg\",\n    \"status\": \"0\",\n    \"uploadUserId\": 1,\n    \"uploadTime\": \"2026-03-04T03:22:50.104Z\",\n    \"processUserId\": null,\n    \"processTime\": null,\n    \"delFlag\": null,\n    \"createBy\": null,\n    \"createTime\": \"2026-03-04T03:22:50.104Z\",\n    \"updateBy\": null,\n    \"updateTime\": null,\n    \"remark\": null\n  }\n}', '{\"code\": 200, \"msg\": \"新增成功\", \"success\": true, \"time\": \"2026-03-04T11:22:50.135176\"}', 0, '', '2026-03-04 11:22:50', 5);
INSERT INTO `sys_oper_log` VALUES (110, '垃圾分类', 1, 'controller.categoryClassification_controller.add_categoryClassification_categoryClassification()', 'POST', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification', '', '未知', '{\n  \"json_body\": {\n    \"recordId\": null,\n    \"categoryId\": 3,\n    \"imageUrl\": \"/profile/upload/2026/03/04/Monitoring_photo_2_test_25-Mar_12-16-45_01_20260304155511A942.jpg\",\n    \"status\": \"0\",\n    \"uploadUserId\": 1,\n    \"uploadTime\": \"2026-03-04T07:55:11.212Z\",\n    \"processUserId\": null,\n    \"processTime\": null,\n    \"delFlag\": null,\n    \"createBy\": null,\n    \"createTime\": \"2026-03-04T07:55:11.212Z\",\n    \"updateBy\": null,\n    \"updateTime\": null,\n    \"remark\": null\n  }\n}', '{\"code\": 200, \"msg\": \"新增成功\", \"success\": true, \"time\": \"2026-03-04T15:55:11.245453\"}', 0, '', '2026-03-04 15:55:11', 7);
INSERT INTO `sys_oper_log` VALUES (111, '垃圾分类', 1, 'controller.categoryClassification_controller.add_categoryClassification_categoryClassification()', 'POST', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification', '', '未知', '{\n  \"json_body\": {\n    \"recordId\": null,\n    \"categoryId\": 1,\n    \"imageUrl\": \"/profile/upload/2026/03/04/Monitoring_photo_2_test_25-Mar_11-12-55_01_20260304171719A865.jpg\",\n    \"status\": \"0\",\n    \"uploadUserId\": 1,\n    \"uploadTime\": \"2026-03-04T09:17:19.833Z\",\n    \"processUserId\": null,\n    \"processTime\": null,\n    \"delFlag\": null,\n    \"createBy\": null,\n    \"createTime\": \"2026-03-04T09:17:19.833Z\",\n    \"updateBy\": null,\n    \"updateTime\": null,\n    \"remark\": null\n  }\n}', '{\"code\": 200, \"msg\": \"新增成功\", \"success\": true, \"time\": \"2026-03-04T17:17:19.862432\"}', 0, '', '2026-03-04 17:17:20', 4);
INSERT INTO `sys_oper_log` VALUES (112, '垃圾分类', 2, 'controller.categoryClassification_controller.edit_categoryClassification_categoryClassification()', 'PUT', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification', '', '未知', '{\n  \"json_body\": {\n    \"recordId\": 1,\n    \"categoryId\": 3,\n    \"imageUrl\": \"/profile/upload/2026/03/04/Monitoring_photo_test_25-Mar_11-31-09_01_20260304112033A298.jpg\",\n    \"status\": \"1\",\n    \"uploadUserId\": 1,\n    \"uploadTime\": \"2026-03-04T03:20:33\",\n    \"processUserId\": 1,\n    \"processTime\": \"2026-03-04T09:22:48.377Z\",\n    \"delFlag\": null,\n    \"createBy\": \"admin\",\n    \"createTime\": \"2026-03-04T11:20:33\",\n    \"updateBy\": \"admin\",\n    \"updateTime\": \"2026-03-04T11:20:33\",\n    \"remark\": \"测试\"\n  }\n}', '{\"code\": 200, \"msg\": \"更新成功\", \"success\": true, \"time\": \"2026-03-04T17:23:06.515675\"}', 0, '', '2026-03-04 17:23:07', 6);
INSERT INTO `sys_oper_log` VALUES (113, '用户管理', 1, 'controller.user_controller.add_system_user()', 'POST', 1, 'admin', '研发部门', '/dev-api/system/user', '', '未知', '{\n  \"json_body\": {\n    \"userName\": \"test\",\n    \"nickName\": \"test\",\n    \"password\": \"123456\",\n    \"status\": \"0\",\n    \"postIds\": [],\n    \"roleIds\": [\n      2\n    ]\n  }\n}', '{\"code\": 200, \"msg\": \"新增成功\", \"success\": true, \"time\": \"2026-03-04T17:23:49.372850\"}', 0, '', '2026-03-04 17:23:49', 197);
INSERT INTO `sys_oper_log` VALUES (114, '用户管理', 2, 'controller.user_controller.reset_system_user_pwd()', 'PUT', 1, 'admin', '研发部门', '/dev-api/system/user/resetPwd', '', '未知', '{\n  \"json_body\": {\n    \"userId\": 100,\n    \"password\": \"123456\"\n  }\n}', '{\"code\": 200, \"msg\": \"更新成功\", \"success\": true, \"time\": \"2026-03-04T17:24:00.125463\"}', 0, '', '2026-03-04 17:24:00', 203);
INSERT INTO `sys_oper_log` VALUES (115, '角色管理', 2, 'controller.role_controller.edit_system_role()', 'PUT', 1, 'admin', '研发部门', '/dev-api/system/role', '', '未知', '{\n  \"json_body\": {\n    \"roleId\": 2,\n    \"roleName\": \"普通角色\",\n    \"roleKey\": \"common\",\n    \"roleSort\": 2,\n    \"dataScope\": \"2\",\n    \"menuCheckStrictly\": true,\n    \"deptCheckStrictly\": true,\n    \"status\": \"0\",\n    \"delFlag\": \"0\",\n    \"createBy\": \"admin\",\n    \"createTime\": \"2026-01-19T13:55:53\",\n    \"updateBy\": \"\",\n    \"updateTime\": null,\n    \"remark\": \"普通角色\",\n    \"admin\": false,\n    \"menuIds\": [\n      1,\n      100,\n      1000,\n      1001,\n      1002,\n      1003,\n      1004,\n      1005,\n      1006,\n      101,\n      1007,\n      1008,\n      1009,\n      1010,\n      1011,\n      102,\n      1012,\n      1013,\n      1014,\n      1015,\n      103,\n      1016,\n      1017,\n      1018,\n      1019,\n      104,\n      1020,\n      1021,\n      1022,\n      1023,\n      1024,\n      105,\n      1025,\n      1026,\n      1027,\n      1028,\n      1029,\n      106,\n      1030,\n      1031,\n      1032,\n      1033,\n      1034,\n      107,\n      1035,\n      1036,\n      1037,\n      1038,\n      108,\n      500,\n      1039,\n      1040,\n      1041,\n      501,\n      1042,\n      1043,\n      1044,\n      1045,\n      2000,\n      2001,\n      2002,\n      2003,\n      2004,\n      2005,\n      2006,\n      2007,\n      2008,\n      2009,\n      2010,\n      2011,\n      2012,\n      2,\n      109,\n      1046,\n      1047,\n      1048,\n      110,\n      1049,\n      1050,\n      1051,\n      1052,\n      1053,\n      1054,\n      111,\n      112,\n      113,\n      114,\n      3,\n      115,\n      116,\n      1055,\n      1056,\n      1057,\n      1058,\n      1059,\n      1060,\n      117,\n      4\n    ]\n  }\n}', '{\"code\": 200, \"msg\": \"更新成功\", \"success\": true, \"time\": \"2026-03-04T17:24:41.246366\"}', 0, '', '2026-03-04 17:24:41', 19);
INSERT INTO `sys_oper_log` VALUES (116, '垃圾分类', 2, 'controller.categoryClassification_controller.edit_categoryClassification_categoryClassification()', 'PUT', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification', '', '未知', '{\n  \"json_body\": {\n    \"recordId\": 1,\n    \"categoryId\": 3,\n    \"imageUrl\": \"/profile/upload/2026/03/04/Monitoring_photo_test_25-Mar_11-31-09_01_20260304112033A298.jpg\",\n    \"status\": \"0\",\n    \"uploadUserId\": 1,\n    \"uploadTime\": \"2026-03-04T03:20:33\",\n    \"processUserId\": 1,\n    \"processTime\": \"2026-03-04T09:22:48\",\n    \"delFlag\": null,\n    \"createBy\": \"admin\",\n    \"createTime\": \"2026-03-04T11:20:33\",\n    \"updateBy\": \"admin\",\n    \"updateTime\": \"2026-03-04T17:23:07\",\n    \"remark\": \"测试\"\n  }\n}', '{\"code\": 200, \"msg\": \"更新成功\", \"success\": true, \"time\": \"2026-03-05T15:38:38.440169\"}', 0, '', '2026-03-05 15:38:38', 6);
INSERT INTO `sys_oper_log` VALUES (117, '通知公告', 3, 'controller.notice_controller.delete_system_notice()', 'DELETE', 1, 'admin', '研发部门', '/dev-api/system/notice/1', '', '未知', '{\n  \"path_params\": {\n    \"notice_ids\": \"1\"\n  }\n}', '{\"code\": 200, \"msg\": \"删除成功\", \"success\": true, \"time\": \"2026-03-05T15:47:41.892496\"}', 0, '', '2026-03-05 15:47:42', 5);
INSERT INTO `sys_oper_log` VALUES (118, '通知公告', 3, 'controller.notice_controller.delete_system_notice()', 'DELETE', 1, 'admin', '研发部门', '/dev-api/system/notice/2', '', '未知', '{\n  \"path_params\": {\n    \"notice_ids\": \"2\"\n  }\n}', '{\"code\": 200, \"msg\": \"删除成功\", \"success\": true, \"time\": \"2026-03-05T15:47:43.681134\"}', 0, '', '2026-03-05 15:47:44', 4);
INSERT INTO `sys_oper_log` VALUES (119, '参数管理', 2, 'controller.config_controller.edit_system_config()', 'PUT', 1, 'admin', '研发部门', '/dev-api/system/config', '', '未知', '{\n  \"json_body\": {\n    \"configId\": 5,\n    \"configName\": \"账号自助-是否开启用户注册功能\",\n    \"configKey\": \"sys.account.registerUser\",\n    \"configValue\": \"true\",\n    \"configType\": \"Y\",\n    \"createBy\": \"admin\",\n    \"createTime\": \"2026-01-19T13:55:53\",\n    \"updateBy\": \"\",\n    \"updateTime\": null,\n    \"remark\": \"是否开启注册用户功能（true开启，false关闭）\"\n  }\n}', '{\"code\": 200, \"msg\": \"更新成功\", \"success\": true, \"time\": \"2026-03-05T15:48:15.465805\"}', 0, '', '2026-03-05 15:48:15', 7);
INSERT INTO `sys_oper_log` VALUES (120, '垃圾分类', 1, 'controller.categoryClassification_controller.add_categoryClassification_categoryClassification()', 'POST', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification', '', '未知', '{\n  \"json_body\": {\n    \"recordId\": null,\n    \"categoryId\": 1,\n    \"imageUrl\": \"/profile/upload/2026/03/05/prepared_data_all_MGS-05-Nov_04-18-21_01 (2)_20260305154959A436.jpg\",\n    \"status\": \"0\",\n    \"uploadUserId\": 1,\n    \"uploadTime\": \"2026-03-05T07:49:59.037Z\",\n    \"processUserId\": null,\n    \"processTime\": null,\n    \"delFlag\": null,\n    \"createBy\": null,\n    \"createTime\": \"2026-03-05T07:49:59.037Z\",\n    \"updateBy\": null,\n    \"updateTime\": null,\n    \"remark\": null\n  }\n}', '{\"code\": 200, \"msg\": \"新增成功\", \"success\": true, \"time\": \"2026-03-05T15:49:59.066812\"}', 0, '', '2026-03-05 15:49:59', 5);
INSERT INTO `sys_oper_log` VALUES (121, '垃圾分类', 1, 'controller.categoryClassification_controller.add_categoryClassification_categoryClassification()', 'POST', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification', '', '未知', '{\n  \"json_body\": {\n    \"recordId\": null,\n    \"categoryId\": 2,\n    \"imageUrl\": \"/profile/upload/2026/03/05/prepared_data_all_MGS_19-Oct_19-16-13_01_20260305155953A219.jpg\",\n    \"status\": \"0\",\n    \"uploadUserId\": 1,\n    \"uploadTime\": \"2026-03-05T07:59:53.081Z\",\n    \"processUserId\": null,\n    \"processTime\": null,\n    \"delFlag\": null,\n    \"createBy\": null,\n    \"createTime\": \"2026-03-05T07:59:53.081Z\",\n    \"updateBy\": null,\n    \"updateTime\": null,\n    \"remark\": null\n  }\n}', '{\"code\": 200, \"msg\": \"新增成功\", \"success\": true, \"time\": \"2026-03-05T15:59:53.118701\"}', 0, '', '2026-03-05 15:59:53', 4);
INSERT INTO `sys_oper_log` VALUES (122, '个人信息', 2, 'controller.user_controller.change_system_user_profile_info()', 'PUT', 1, 'admin', '研发部门', '/dev-api/system/user/profile', '', '未知', '{\n  \"json_body\": {\n    \"nickName\": \"超级管理员\",\n    \"phonenumber\": \"15888888888\",\n    \"email\": \"test@163.com\",\n    \"sex\": \"1\"\n  }\n}', '{\"code\": 200, \"msg\": \"更新成功\", \"success\": true, \"time\": \"2026-03-05T16:02:46.343740\"}', 0, '', '2026-03-05 16:02:46', 23);
INSERT INTO `sys_oper_log` VALUES (123, '垃圾分类', 2, 'controller.categoryClassification_controller.edit_categoryClassification_categoryClassification()', 'PUT', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification', '', '未知', '{\n  \"json_body\": {\n    \"recordId\": 1,\n    \"categoryId\": 3,\n    \"imageUrl\": \"/profile/upload/2026/03/04/Monitoring_photo_test_25-Mar_11-31-09_01_20260304112033A298.jpg\",\n    \"status\": \"1\",\n    \"uploadUserId\": 1,\n    \"uploadTime\": \"2026-03-04T03:20:33\",\n    \"processUserId\": 1,\n    \"processTime\": \"2026-03-04T09:22:48\",\n    \"delFlag\": null,\n    \"createBy\": \"admin\",\n    \"createTime\": \"2026-03-04T11:20:33\",\n    \"updateBy\": \"admin\",\n    \"updateTime\": \"2026-03-05T15:38:38\",\n    \"remark\": \"测试\"\n  }\n}', '{\"code\": 200, \"msg\": \"更新成功\", \"success\": true, \"time\": \"2026-03-05T16:07:52.401517\"}', 0, '', '2026-03-05 16:07:52', 5);
INSERT INTO `sys_oper_log` VALUES (124, '垃圾类别', 2, 'controller.CategoryClass_controller.edit_category_CategoryClass()', 'PUT', 1, 'admin', '研发部门', '/dev-api/category/CategoryClass', '', '未知', '{\n  \"json_body\": {\n    \"categoryId\": 1,\n    \"categoryCode\": \"cans\",\n    \"categoryName\": \"废金\",\n    \"sort\": 1,\n    \"status\": \"0\",\n    \"delFlag\": \"0\",\n    \"createBy\": \"\",\n    \"createTime\": \"2026-01-27T11:07:55\",\n    \"updateBy\": \"\",\n    \"updateTime\": null,\n    \"remark\": null\n  }\n}', '{\"code\": 200, \"msg\": \"更新成功\", \"success\": true, \"time\": \"2026-03-05T16:13:19.944589\"}', 0, '', '2026-03-05 16:13:20', 4);
INSERT INTO `sys_oper_log` VALUES (125, '垃圾类别', 2, 'controller.CategoryClass_controller.edit_category_CategoryClass()', 'PUT', 1, 'admin', '研发部门', '/dev-api/category/CategoryClass', '', '未知', '{\n  \"json_body\": {\n    \"categoryId\": 1,\n    \"categoryCode\": \"cans\",\n    \"categoryName\": \"废金属\",\n    \"sort\": 1,\n    \"status\": \"0\",\n    \"delFlag\": \"0\",\n    \"createBy\": \"\",\n    \"createTime\": \"2026-01-27T11:07:55\",\n    \"updateBy\": \"admin\",\n    \"updateTime\": \"2026-03-05T16:13:20\",\n    \"remark\": null\n  }\n}', '{\"code\": 200, \"msg\": \"更新成功\", \"success\": true, \"time\": \"2026-03-05T16:13:54.310982\"}', 0, '', '2026-03-05 16:13:54', 4);
INSERT INTO `sys_oper_log` VALUES (126, '垃圾分类', 1, 'controller.categoryClassification_controller.add_categoryClassification_categoryClassification()', 'POST', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification', '', '未知', '{\n  \"json_body\": {\n    \"recordId\": null,\n    \"categoryId\": 0,\n    \"imageUrl\": \"/profile/upload/2026/03/05/316141.000000_20260305162659A113.png\",\n    \"status\": \"0\",\n    \"uploadUserId\": 1,\n    \"uploadTime\": \"2026-03-05T08:26:59.518Z\",\n    \"processUserId\": null,\n    \"processTime\": null,\n    \"delFlag\": null,\n    \"createBy\": null,\n    \"createTime\": \"2026-03-05T08:26:59.518Z\",\n    \"updateBy\": null,\n    \"updateTime\": null,\n    \"remark\": null\n  }\n}', '{\"code\": 200, \"msg\": \"新增成功\", \"success\": true, \"time\": \"2026-03-05T16:26:59.549186\"}', 0, '', '2026-03-05 16:27:00', 4);
INSERT INTO `sys_oper_log` VALUES (127, '垃圾分类', 2, 'controller.categoryClassification_controller.edit_categoryClassification_categoryClassification()', 'PUT', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification', '', '未知', '{\n  \"json_body\": {\n    \"recordId\": 2,\n    \"categoryId\": 3,\n    \"imageUrl\": \"/profile/upload/2026/03/04/Monitoring_photo_2_test_25-Mar_12-16-45_01_20260304112250A601.jpg\",\n    \"status\": \"1\",\n    \"uploadUserId\": 1,\n    \"uploadTime\": \"2026-03-04T03:22:50\",\n    \"processUserId\": 1,\n    \"processTime\": \"2026-03-05T08:34:12.758Z\",\n    \"delFlag\": null,\n    \"createBy\": \"admin\",\n    \"createTime\": \"2026-03-04T11:22:50\",\n    \"updateBy\": \"admin\",\n    \"updateTime\": \"2026-03-04T11:22:50\",\n    \"remark\": \"1\"\n  }\n}', '{\"code\": 200, \"msg\": \"更新成功\", \"success\": true, \"time\": \"2026-03-05T16:34:17.865775\"}', 0, '', '2026-03-05 16:34:18', 5);
INSERT INTO `sys_oper_log` VALUES (128, '垃圾分类', 3, 'controller.categoryClassification_controller.delete_categoryClassification_categoryClassification()', 'DELETE', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification/3', '', '未知', '{\n  \"path_params\": {\n    \"record_ids\": \"3\"\n  }\n}', '{\"code\": 200, \"msg\": \"删除成功\", \"success\": true, \"time\": \"2026-03-05T16:34:54.675499\"}', 0, '', '2026-03-05 16:34:55', 4);
INSERT INTO `sys_oper_log` VALUES (129, '垃圾分类', 1, 'controller.categoryClassification_controller.add_categoryClassification_categoryClassification()', 'POST', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification', '', '未知', '{\n  \"json_body\": {\n    \"recordId\": null,\n    \"categoryId\": 0,\n    \"imageUrl\": \"/profile/upload/2026/03/05/346185.000000_20260305163836A820.png\",\n    \"status\": \"0\",\n    \"uploadUserId\": 1,\n    \"uploadTime\": \"2026-03-05T08:38:36.358Z\",\n    \"processUserId\": null,\n    \"processTime\": null,\n    \"delFlag\": null,\n    \"createBy\": null,\n    \"createTime\": \"2026-03-05T08:38:36.358Z\",\n    \"updateBy\": null,\n    \"updateTime\": null,\n    \"remark\": null\n  }\n}', '{\"code\": 200, \"msg\": \"新增成功\", \"success\": true, \"time\": \"2026-03-05T16:38:36.390227\"}', 0, '', '2026-03-05 16:38:36', 3);
INSERT INTO `sys_oper_log` VALUES (130, '垃圾分类', 3, 'controller.categoryClassification_controller.delete_categoryClassification_categoryClassification()', 'DELETE', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification/7', '', '未知', '{\n  \"path_params\": {\n    \"record_ids\": \"7\"\n  }\n}', '{\"code\": 200, \"msg\": \"删除成功\", \"success\": true, \"time\": \"2026-03-05T16:42:04.903623\"}', 0, '', '2026-03-05 16:42:05', 4);
INSERT INTO `sys_oper_log` VALUES (131, '垃圾分类', 1, 'controller.categoryClassification_controller.add_categoryClassification_categoryClassification()', 'POST', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification', '', '未知', '{\n  \"json_body\": {\n    \"recordId\": null,\n    \"categoryId\": 3,\n    \"imageUrl\": \"/profile/upload/2026/03/05/Monitoring_photo_test_25-Mar_11-31-09_01_20260305170533A293.jpg\",\n    \"status\": \"0\",\n    \"uploadUserId\": 1,\n    \"uploadTime\": \"2026-03-05T09:05:33.723Z\",\n    \"processUserId\": null,\n    \"processTime\": null,\n    \"delFlag\": null,\n    \"createBy\": null,\n    \"createTime\": \"2026-03-05T09:05:33.723Z\",\n    \"updateBy\": null,\n    \"updateTime\": null,\n    \"remark\": null\n  }\n}', '{\"code\": 200, \"msg\": \"新增成功\", \"success\": true, \"time\": \"2026-03-05T17:05:33.751756\"}', 0, '', '2026-03-05 17:05:34', 3);
INSERT INTO `sys_oper_log` VALUES (132, '垃圾分类', 2, 'controller.categoryClassification_controller.edit_categoryClassification_categoryClassification()', 'PUT', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification', '', '未知', '{\n  \"json_body\": {\n    \"recordId\": 9,\n    \"categoryId\": 3,\n    \"imageUrl\": \"/profile/upload/2026/03/05/Monitoring_photo_test_25-Mar_11-31-09_01_20260305170533A293.jpg\",\n    \"status\": \"1\",\n    \"uploadUserId\": 1,\n    \"uploadTime\": \"2026-03-05T09:05:34\",\n    \"processUserId\": 1,\n    \"processTime\": \"2026-03-05T09:05:45.810Z\",\n    \"delFlag\": null,\n    \"createBy\": \"admin\",\n    \"createTime\": \"2026-03-05T17:05:34\",\n    \"updateBy\": \"admin\",\n    \"updateTime\": \"2026-03-05T17:05:34\",\n    \"remark\": \"测试\"\n  }\n}', '{\"code\": 200, \"msg\": \"更新成功\", \"success\": true, \"time\": \"2026-03-05T17:05:52.177587\"}', 0, '', '2026-03-05 17:05:52', 5);
INSERT INTO `sys_oper_log` VALUES (133, '垃圾分类', 3, 'controller.categoryClassification_controller.delete_categoryClassification_categoryClassification()', 'DELETE', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification/8', '', '未知', '{\n  \"path_params\": {\n    \"record_ids\": \"8\"\n  }\n}', '{\"code\": 200, \"msg\": \"删除成功\", \"success\": true, \"time\": \"2026-03-05T17:06:05.099258\"}', 0, '', '2026-03-05 17:06:05', 4);
INSERT INTO `sys_oper_log` VALUES (134, '菜单管理', 3, 'controller.menu_controller.delete_system_menu()', 'DELETE', 1, 'admin', '研发部门', '/dev-api/system/menu/4', '', '未知', '{\n  \"path_params\": {\n    \"menu_ids\": \"4\"\n  }\n}', '{\"code\": 601, \"msg\": \"菜单已分配,不允许删除\", \"success\": false, \"time\": \"2026-03-05T17:06:38.212843\"}', 1, '菜单已分配,不允许删除', '2026-03-05 17:06:38', 5);
INSERT INTO `sys_oper_log` VALUES (135, '菜单管理', 2, 'controller.menu_controller.edit_system_menu()', 'PUT', 1, 'admin', '研发部门', '/dev-api/system/menu', '', '未知', '{\n  \"json_body\": {\n    \"menuId\": 4,\n    \"menuName\": \"1\",\n    \"parentId\": 0,\n    \"orderNum\": 4,\n    \"path\": \"1\",\n    \"component\": null,\n    \"query\": \"\",\n    \"routeName\": \"\",\n    \"isFrame\": 0,\n    \"isCache\": 0,\n    \"menuType\": \"M\",\n    \"visible\": \"1\",\n    \"status\": \"1\",\n    \"perms\": \"\",\n    \"icon\": \"guide\",\n    \"createBy\": \"admin\",\n    \"createTime\": \"2026-01-19T13:55:53\",\n    \"updateBy\": \"admin\",\n    \"updateTime\": \"2026-01-27T14:04:14\",\n    \"remark\": \"若依官网地址\"\n  }\n}', '{\"code\": 500, \"msg\": \"修改菜单1失败，地址必须以http(s)://开头\", \"success\": false, \"time\": \"2026-03-05T17:07:09.201565\"}', 1, '修改菜单1失败，地址必须以http(s)://开头', '2026-03-05 17:07:09', 5);
INSERT INTO `sys_oper_log` VALUES (136, '菜单管理', 2, 'controller.menu_controller.edit_system_menu()', 'PUT', 1, 'admin', '研发部门', '/dev-api/system/menu', '', '未知', '{\n  \"json_body\": {\n    \"menuId\": 4,\n    \"menuName\": \"百度\",\n    \"parentId\": 0,\n    \"orderNum\": 4,\n    \"path\": \"www.baidu.com\",\n    \"component\": null,\n    \"query\": \"\",\n    \"routeName\": \"\",\n    \"isFrame\": 0,\n    \"isCache\": 0,\n    \"menuType\": \"M\",\n    \"visible\": \"1\",\n    \"status\": \"1\",\n    \"perms\": \"\",\n    \"icon\": \"guide\",\n    \"createBy\": \"admin\",\n    \"createTime\": \"2026-01-19T13:55:53\",\n    \"updateBy\": \"admin\",\n    \"updateTime\": \"2026-01-27T14:04:14\",\n    \"remark\": \"若依官网地址\"\n  }\n}', '{\"code\": 500, \"msg\": \"修改菜单百度失败，地址必须以http(s)://开头\", \"success\": false, \"time\": \"2026-03-05T17:07:21.752842\"}', 1, '修改菜单百度失败，地址必须以http(s)://开头', '2026-03-05 17:07:22', 5);
INSERT INTO `sys_oper_log` VALUES (137, '菜单管理', 2, 'controller.menu_controller.edit_system_menu()', 'PUT', 1, 'admin', '研发部门', '/dev-api/system/menu', '', '未知', '{\n  \"json_body\": {\n    \"menuId\": 4,\n    \"menuName\": \"百度\",\n    \"parentId\": 0,\n    \"orderNum\": 4,\n    \"path\": \"https://www.baidu.com/\",\n    \"component\": null,\n    \"query\": \"\",\n    \"routeName\": \"\",\n    \"isFrame\": 0,\n    \"isCache\": 0,\n    \"menuType\": \"M\",\n    \"visible\": \"1\",\n    \"status\": \"1\",\n    \"perms\": \"\",\n    \"icon\": \"guide\",\n    \"createBy\": \"admin\",\n    \"createTime\": \"2026-01-19T13:55:53\",\n    \"updateBy\": \"admin\",\n    \"updateTime\": \"2026-01-27T14:04:14\",\n    \"remark\": \"若依官网地址\"\n  }\n}', '{\"code\": 200, \"msg\": \"更新成功\", \"success\": true, \"time\": \"2026-03-05T17:07:32.712519\"}', 0, '', '2026-03-05 17:07:33', 7);
INSERT INTO `sys_oper_log` VALUES (138, '菜单管理', 3, 'controller.menu_controller.delete_system_menu()', 'DELETE', 1, 'admin', '研发部门', '/dev-api/system/menu/116', '', '未知', '{\n  \"path_params\": {\n    \"menu_ids\": \"116\"\n  }\n}', '{\"code\": 601, \"msg\": \"存在子菜单,不允许删除\", \"success\": false, \"time\": \"2026-03-05T17:08:22.780797\"}', 1, '存在子菜单,不允许删除', '2026-03-05 17:08:23', 3);
INSERT INTO `sys_oper_log` VALUES (139, '菜单管理', 3, 'controller.menu_controller.delete_system_menu()', 'DELETE', 1, 'admin', '研发部门', '/dev-api/system/menu/4', '', '未知', '{\n  \"path_params\": {\n    \"menu_ids\": \"4\"\n  }\n}', '{\"code\": 601, \"msg\": \"菜单已分配,不允许删除\", \"success\": false, \"time\": \"2026-03-05T17:08:26.612885\"}', 1, '菜单已分配,不允许删除', '2026-03-05 17:08:27', 4);
INSERT INTO `sys_oper_log` VALUES (140, '菜单管理', 2, 'controller.menu_controller.edit_system_menu()', 'PUT', 1, 'admin', '研发部门', '/dev-api/system/menu', '', '未知', '{\n  \"json_body\": {\n    \"menuId\": 4,\n    \"menuName\": \"百度\",\n    \"parentId\": 0,\n    \"orderNum\": 4,\n    \"path\": \"https://www.baidu.com/\",\n    \"component\": null,\n    \"query\": \"\",\n    \"routeName\": \"\",\n    \"isFrame\": 1,\n    \"isCache\": 0,\n    \"menuType\": \"M\",\n    \"visible\": \"1\",\n    \"status\": \"1\",\n    \"perms\": \"\",\n    \"icon\": \"guide\",\n    \"createBy\": \"admin\",\n    \"createTime\": \"2026-01-19T13:55:53\",\n    \"updateBy\": \"admin\",\n    \"updateTime\": \"2026-03-05T17:07:33\",\n    \"remark\": \"若依官网地址\"\n  }\n}', '{\"code\": 200, \"msg\": \"更新成功\", \"success\": true, \"time\": \"2026-03-05T17:08:36.321494\"}', 0, '', '2026-03-05 17:08:36', 5);
INSERT INTO `sys_oper_log` VALUES (141, '菜单管理', 3, 'controller.menu_controller.delete_system_menu()', 'DELETE', 1, 'admin', '研发部门', '/dev-api/system/menu/4', '', '未知', '{\n  \"path_params\": {\n    \"menu_ids\": \"4\"\n  }\n}', '{\"code\": 601, \"msg\": \"菜单已分配,不允许删除\", \"success\": false, \"time\": \"2026-03-05T17:08:38.094386\"}', 1, '菜单已分配,不允许删除', '2026-03-05 17:08:38', 4);
INSERT INTO `sys_oper_log` VALUES (142, '菜单管理', 2, 'controller.menu_controller.edit_system_menu()', 'PUT', 1, 'admin', '研发部门', '/dev-api/system/menu', '', '未知', '{\n  \"json_body\": {\n    \"menuId\": 4,\n    \"menuName\": \"百度\",\n    \"parentId\": 0,\n    \"orderNum\": 4,\n    \"path\": \"https://www.baidu.com/\",\n    \"component\": null,\n    \"query\": \"\",\n    \"routeName\": \"\",\n    \"isFrame\": 0,\n    \"isCache\": 0,\n    \"menuType\": \"M\",\n    \"visible\": \"0\",\n    \"status\": \"1\",\n    \"perms\": \"\",\n    \"icon\": \"guide\",\n    \"createBy\": \"admin\",\n    \"createTime\": \"2026-01-19T13:55:53\",\n    \"updateBy\": \"admin\",\n    \"updateTime\": \"2026-03-05T17:08:36\",\n    \"remark\": \"若依官网地址\"\n  }\n}', '{\"code\": 200, \"msg\": \"更新成功\", \"success\": true, \"time\": \"2026-03-05T17:09:14.123682\"}', 0, '', '2026-03-05 17:09:14', 5);
INSERT INTO `sys_oper_log` VALUES (143, '菜单管理', 2, 'controller.menu_controller.edit_system_menu()', 'PUT', 1, 'admin', '研发部门', '/dev-api/system/menu', '', '未知', '{\n  \"json_body\": {\n    \"menuId\": 4,\n    \"menuName\": \"百度\",\n    \"parentId\": 0,\n    \"orderNum\": 4,\n    \"path\": \"https://www.baidu.com/\",\n    \"component\": null,\n    \"query\": \"\",\n    \"routeName\": \"\",\n    \"isFrame\": 0,\n    \"isCache\": 0,\n    \"menuType\": \"M\",\n    \"visible\": \"0\",\n    \"status\": \"0\",\n    \"perms\": \"\",\n    \"icon\": \"guide\",\n    \"createBy\": \"admin\",\n    \"createTime\": \"2026-01-19T13:55:53\",\n    \"updateBy\": \"admin\",\n    \"updateTime\": \"2026-03-05T17:09:14\",\n    \"remark\": \"若依官网地址\"\n  }\n}', '{\"code\": 200, \"msg\": \"更新成功\", \"success\": true, \"time\": \"2026-03-05T17:09:32.361418\"}', 0, '', '2026-03-05 17:09:32', 5);
INSERT INTO `sys_oper_log` VALUES (144, '角色管理', 2, 'controller.role_controller.edit_system_role()', 'PUT', 1, 'admin', '研发部门', '/dev-api/system/role', '', '未知', '{\n  \"json_body\": {\n    \"roleId\": 2,\n    \"roleName\": \"普通角色\",\n    \"roleKey\": \"common\",\n    \"roleSort\": 2,\n    \"dataScope\": \"2\",\n    \"menuCheckStrictly\": true,\n    \"deptCheckStrictly\": true,\n    \"status\": \"0\",\n    \"delFlag\": \"0\",\n    \"createBy\": \"admin\",\n    \"createTime\": \"2026-01-19T13:55:53\",\n    \"updateBy\": \"admin\",\n    \"updateTime\": \"2026-03-04T17:24:41\",\n    \"remark\": \"普通角色\",\n    \"admin\": false,\n    \"menuIds\": [\n      1,\n      100,\n      1000,\n      1001,\n      1002,\n      1003,\n      1004,\n      1005,\n      1006,\n      101,\n      1007,\n      1008,\n      1009,\n      1010,\n      1011,\n      102,\n      1012,\n      1013,\n      1014,\n      1015,\n      103,\n      1016,\n      1017,\n      1018,\n      1019,\n      104,\n      1020,\n      1021,\n      1022,\n      1023,\n      1024,\n      105,\n      1025,\n      1026,\n      1027,\n      1028,\n      1029,\n      106,\n      1030,\n      1031,\n      1032,\n      1033,\n      1034,\n      107,\n      1035,\n      1036,\n      1037,\n      1038,\n      108,\n      500,\n      1039,\n      1040,\n      1041,\n      501,\n      1042,\n      1043,\n      1044,\n      1045,\n      2000,\n      2001,\n      2002,\n      2003,\n      2004,\n      2005,\n      2006,\n      2007,\n      2008,\n      2009,\n      2010,\n      2011,\n      2012,\n      2,\n      109,\n      1046,\n      1047,\n      1048,\n      110,\n      1049,\n      1050,\n      1051,\n      1052,\n      1053,\n      1054,\n      111,\n      112,\n      113,\n      114,\n      3,\n      115,\n      116,\n      1055,\n      1056,\n      1057,\n      1058,\n      1059,\n      1060,\n      117\n    ]\n  }\n}', '{\"code\": 200, \"msg\": \"更新成功\", \"success\": true, \"time\": \"2026-03-05T17:09:42.066124\"}', 0, '', '2026-03-05 17:09:42', 18);
INSERT INTO `sys_oper_log` VALUES (145, '菜单管理', 3, 'controller.menu_controller.delete_system_menu()', 'DELETE', 1, 'admin', '研发部门', '/dev-api/system/menu/4', '', '未知', '{\n  \"path_params\": {\n    \"menu_ids\": \"4\"\n  }\n}', '{\"code\": 200, \"msg\": \"删除成功\", \"success\": true, \"time\": \"2026-03-05T17:09:54.303012\"}', 0, '', '2026-03-05 17:09:54', 11);
INSERT INTO `sys_oper_log` VALUES (146, '角色管理', 2, 'controller.role_controller.edit_system_role()', 'PUT', 1, 'admin', '研发部门', '/dev-api/system/role', '', '未知', '{\n  \"json_body\": {\n    \"roleId\": 2,\n    \"roleName\": \"普通角色\",\n    \"roleKey\": \"common\",\n    \"roleSort\": 2,\n    \"dataScope\": \"2\",\n    \"menuCheckStrictly\": true,\n    \"deptCheckStrictly\": true,\n    \"status\": \"0\",\n    \"delFlag\": \"0\",\n    \"createBy\": \"admin\",\n    \"createTime\": \"2026-01-19T13:55:53\",\n    \"updateBy\": \"admin\",\n    \"updateTime\": \"2026-03-05T17:09:42\",\n    \"remark\": \"普通角色\",\n    \"admin\": false,\n    \"menuIds\": [\n      3,\n      1,\n      100,\n      1000,\n      1001,\n      1002,\n      1003,\n      1004,\n      1005,\n      1006,\n      101,\n      1007,\n      1008,\n      1009,\n      1010,\n      1011,\n      102,\n      1012,\n      1013,\n      1014,\n      1015,\n      103,\n      1016,\n      1017,\n      1018,\n      1019,\n      104,\n      1020,\n      1021,\n      1022,\n      1023,\n      1024,\n      105,\n      1025,\n      1026,\n      1027,\n      1028,\n      1029,\n      106,\n      1030,\n      1031,\n      1032,\n      1033,\n      1034,\n      107,\n      1035,\n      1036,\n      1037,\n      1038,\n      108,\n      500,\n      1039,\n      1040,\n      1041,\n      501,\n      1042,\n      1043,\n      1044,\n      1045,\n      2000,\n      2001,\n      2002,\n      2003,\n      2004,\n      2005,\n      2006,\n      2007,\n      2008,\n      2009,\n      2010,\n      2011,\n      2012,\n      2,\n      109,\n      1046,\n      1047,\n      1048,\n      110,\n      1049,\n      1050,\n      1051,\n      1052,\n      1053,\n      1054,\n      111,\n      112,\n      113,\n      114,\n      117\n    ]\n  }\n}', '{\"code\": 200, \"msg\": \"更新成功\", \"success\": true, \"time\": \"2026-03-05T17:10:09.424465\"}', 0, '', '2026-03-05 17:10:09', 12);
INSERT INTO `sys_oper_log` VALUES (147, '菜单管理', 3, 'controller.menu_controller.delete_system_menu()', 'DELETE', 1, 'admin', '研发部门', '/dev-api/system/menu/115', '', '未知', '{\n  \"path_params\": {\n    \"menu_ids\": \"115\"\n  }\n}', '{\"code\": 200, \"msg\": \"删除成功\", \"success\": true, \"time\": \"2026-03-05T17:10:28.769329\"}', 0, '', '2026-03-05 17:10:29', 6);
INSERT INTO `sys_oper_log` VALUES (148, '垃圾分类', 1, 'controller.categoryClassification_controller.add_categoryClassification_categoryClassification()', 'POST', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification', '', '未知', '{\n  \"json_body\": {\n    \"recordId\": null,\n    \"categoryId\": 0,\n    \"imageUrl\": \"/profile/upload/2026/03/05/300651.000000_20260305172144A342.png\",\n    \"status\": \"0\",\n    \"uploadUserId\": 1,\n    \"uploadTime\": \"2026-03-05T09:21:44.286Z\",\n    \"processUserId\": null,\n    \"processTime\": null,\n    \"delFlag\": null,\n    \"createBy\": null,\n    \"createTime\": \"2026-03-05T09:21:44.286Z\",\n    \"updateBy\": null,\n    \"updateTime\": null,\n    \"remark\": null\n  }\n}', '{\"code\": 200, \"msg\": \"新增成功\", \"success\": true, \"time\": \"2026-03-05T17:21:44.313325\"}', 0, '', '2026-03-05 17:21:44', 3);
INSERT INTO `sys_oper_log` VALUES (149, '垃圾分类', 2, 'controller.categoryClassification_controller.edit_categoryClassification_categoryClassification()', 'PUT', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification', '', '未知', '{\n  \"json_body\": {\n    \"recordId\": 10,\n    \"categoryId\": 0,\n    \"imageUrl\": \"/profile/upload/2026/03/05/300651.000000_20260305172144A342.png\",\n    \"status\": \"1\",\n    \"uploadUserId\": 1,\n    \"uploadTime\": \"2026-03-05T09:21:44\",\n    \"processUserId\": 1,\n    \"processTime\": \"2026-03-05T09:21:56.340Z\",\n    \"delFlag\": null,\n    \"createBy\": \"admin\",\n    \"createTime\": \"2026-03-05T17:21:44\",\n    \"updateBy\": \"admin\",\n    \"updateTime\": \"2026-03-05T17:21:44\",\n    \"remark\": \"测试\"\n  }\n}', '{\"code\": 200, \"msg\": \"更新成功\", \"success\": true, \"time\": \"2026-03-05T17:22:01.080917\"}', 0, '', '2026-03-05 17:22:01', 5);
INSERT INTO `sys_oper_log` VALUES (150, '垃圾分类', 3, 'controller.categoryClassification_controller.delete_categoryClassification_categoryClassification()', 'DELETE', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification/10', '', '未知', '{\n  \"path_params\": {\n    \"record_ids\": \"10\"\n  }\n}', '{\"code\": 200, \"msg\": \"删除成功\", \"success\": true, \"time\": \"2026-03-05T17:22:15.359297\"}', 0, '', '2026-03-05 17:22:15', 4);
INSERT INTO `sys_oper_log` VALUES (151, '垃圾分类', 1, 'controller.categoryClassification_controller.add_categoryClassification_categoryClassification()', 'POST', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification', '', '未知', '{\n  \"json_body\": {\n    \"recordId\": null,\n    \"categoryId\": 0,\n    \"imageUrl\": \"/profile/upload/2026/03/05/277406.000000_20260305172637A535.png\",\n    \"status\": \"0\",\n    \"uploadUserId\": 1,\n    \"uploadTime\": \"2026-03-05T09:26:37.380Z\",\n    \"processUserId\": null,\n    \"processTime\": null,\n    \"delFlag\": null,\n    \"createBy\": null,\n    \"createTime\": \"2026-03-05T09:26:37.380Z\",\n    \"updateBy\": null,\n    \"updateTime\": null,\n    \"remark\": null\n  }\n}', '{\"code\": 200, \"msg\": \"新增成功\", \"success\": true, \"time\": \"2026-03-05T17:26:37.406463\"}', 0, '', '2026-03-05 17:26:37', 4);
INSERT INTO `sys_oper_log` VALUES (152, '垃圾分类', 3, 'controller.categoryClassification_controller.delete_categoryClassification_categoryClassification()', 'DELETE', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification/6', '', '未知', '{\n  \"path_params\": {\n    \"record_ids\": \"6\"\n  }\n}', '{\"code\": 200, \"msg\": \"删除成功\", \"success\": true, \"time\": \"2026-03-05T17:26:43.090924\"}', 0, '', '2026-03-05 17:26:43', 3);
INSERT INTO `sys_oper_log` VALUES (153, '垃圾分类', 1, 'controller.categoryClassification_controller.add_categoryClassification_categoryClassification()', 'POST', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification', '', '未知', '{\n  \"json_body\": {\n    \"recordId\": null,\n    \"categoryId\": 0,\n    \"imageUrl\": \"/profile/upload/2026/03/05/300651.000000_20260305172659A573.png\",\n    \"status\": \"0\",\n    \"uploadUserId\": 1,\n    \"uploadTime\": \"2026-03-05T09:26:59.677Z\",\n    \"processUserId\": null,\n    \"processTime\": null,\n    \"delFlag\": null,\n    \"createBy\": null,\n    \"createTime\": \"2026-03-05T09:26:59.677Z\",\n    \"updateBy\": null,\n    \"updateTime\": null,\n    \"remark\": null\n  }\n}', '{\"code\": 200, \"msg\": \"新增成功\", \"success\": true, \"time\": \"2026-03-05T17:26:59.703688\"}', 0, '', '2026-03-05 17:27:00', 3);
INSERT INTO `sys_oper_log` VALUES (154, '垃圾分类', 3, 'controller.categoryClassification_controller.delete_categoryClassification_categoryClassification()', 'DELETE', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification/4', '', '未知', '{\n  \"path_params\": {\n    \"record_ids\": \"4\"\n  }\n}', '{\"code\": 200, \"msg\": \"删除成功\", \"success\": true, \"time\": \"2026-03-05T17:27:04.267972\"}', 0, '', '2026-03-05 17:27:04', 4);
INSERT INTO `sys_oper_log` VALUES (155, '垃圾分类', 3, 'controller.categoryClassification_controller.delete_categoryClassification_categoryClassification()', 'DELETE', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification/5', '', '未知', '{\n  \"path_params\": {\n    \"record_ids\": \"5\"\n  }\n}', '{\"code\": 200, \"msg\": \"删除成功\", \"success\": true, \"time\": \"2026-03-05T17:27:06.001990\"}', 0, '', '2026-03-05 17:27:06', 3);
INSERT INTO `sys_oper_log` VALUES (156, '垃圾分类', 1, 'controller.categoryClassification_controller.add_categoryClassification_categoryClassification()', 'POST', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification', '', '未知', '{\n  \"json_body\": {\n    \"recordId\": null,\n    \"categoryId\": 0,\n    \"imageUrl\": \"/profile/upload/2026/03/05/432363.000000_20260305172715A498.png\",\n    \"status\": \"0\",\n    \"uploadUserId\": 1,\n    \"uploadTime\": \"2026-03-05T09:27:15.624Z\",\n    \"processUserId\": null,\n    \"processTime\": null,\n    \"delFlag\": null,\n    \"createBy\": null,\n    \"createTime\": \"2026-03-05T09:27:15.624Z\",\n    \"updateBy\": null,\n    \"updateTime\": null,\n    \"remark\": null\n  }\n}', '{\"code\": 200, \"msg\": \"新增成功\", \"success\": true, \"time\": \"2026-03-05T17:27:15.651913\"}', 0, '', '2026-03-05 17:27:16', 3);
INSERT INTO `sys_oper_log` VALUES (157, '垃圾分类', 1, 'controller.categoryClassification_controller.add_categoryClassification_categoryClassification()', 'POST', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification', '', '未知', '{\n  \"json_body\": {\n    \"recordId\": null,\n    \"categoryId\": 1,\n    \"imageUrl\": \"/profile/upload/2026/03/09/Monitoring_photo_2_test_25-Mar_11-37-07_01_20260309154418A541.jpg\",\n    \"status\": \"0\",\n    \"uploadUserId\": 1,\n    \"uploadTime\": \"2026-03-09T07:44:18.579Z\",\n    \"processUserId\": null,\n    \"processTime\": null,\n    \"delFlag\": null,\n    \"createBy\": null,\n    \"createTime\": \"2026-03-09T07:44:18.579Z\",\n    \"updateBy\": null,\n    \"updateTime\": null,\n    \"remark\": null\n  }\n}', '{\"code\": 200, \"msg\": \"新增成功\", \"success\": true, \"time\": \"2026-03-09T15:44:18.610952\"}', 0, '', '2026-03-09 15:44:19', 8);
INSERT INTO `sys_oper_log` VALUES (158, '垃圾分类', 1, 'controller.categoryClassification_controller.add_categoryClassification_categoryClassification()', 'POST', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification', '', '未知', '{\n  \"json_body\": {\n    \"recordId\": null,\n    \"categoryId\": 2,\n    \"imageUrl\": \"/profile/upload/2026/03/09/prepared_data_all_MGS_19-Oct_21-29-58_01 (2)_20260309154443A608.jpg\",\n    \"status\": \"0\",\n    \"uploadUserId\": 1,\n    \"uploadTime\": \"2026-03-09T07:44:43.104Z\",\n    \"processUserId\": null,\n    \"processTime\": null,\n    \"delFlag\": null,\n    \"createBy\": null,\n    \"createTime\": \"2026-03-09T07:44:43.104Z\",\n    \"updateBy\": null,\n    \"updateTime\": null,\n    \"remark\": null\n  }\n}', '{\"code\": 200, \"msg\": \"新增成功\", \"success\": true, \"time\": \"2026-03-09T15:44:43.152235\"}', 0, '', '2026-03-09 15:44:43', 18);
INSERT INTO `sys_oper_log` VALUES (159, '垃圾分类', 2, 'controller.categoryClassification_controller.edit_categoryClassification_categoryClassification()', 'PUT', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification', '', '未知', '{\n  \"json_body\": {\n    \"recordId\": 11,\n    \"categoryId\": 0,\n    \"imageUrl\": \"/profile/upload/2026/03/05/277406.000000_20260305172637A535.png\",\n    \"status\": \"1\",\n    \"uploadUserId\": 1,\n    \"uploadTime\": \"2026-03-05T09:26:37\",\n    \"processUserId\": 1,\n    \"processTime\": \"2026-03-09T07:48:45.706Z\",\n    \"delFlag\": null,\n    \"createBy\": \"admin\",\n    \"createTime\": \"2026-03-05T17:26:37\",\n    \"updateBy\": \"admin\",\n    \"updateTime\": \"2026-03-05T17:26:37\",\n    \"remark\": \"建议进行 破碎筛分 ，作为再生骨料用于道路基层、生产再生砖或混凝土砌块。\"\n  }\n}', '{\"code\": 200, \"msg\": \"更新成功\", \"success\": true, \"time\": \"2026-03-09T15:48:50.257411\"}', 0, '', '2026-03-09 15:48:50', 7);
INSERT INTO `sys_oper_log` VALUES (160, '垃圾分类', 2, 'controller.categoryClassification_controller.edit_categoryClassification_categoryClassification()', 'PUT', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification', '', '未知', '{\n  \"json_body\": {\n    \"recordId\": 12,\n    \"categoryId\": 0,\n    \"imageUrl\": \"/profile/upload/2026/03/05/300651.000000_20260305172659A573.png\",\n    \"status\": \"0\",\n    \"uploadUserId\": 1,\n    \"uploadTime\": \"2026-03-05T09:27:00\",\n    \"processUserId\": 1,\n    \"processTime\": \"2026-03-09T07:48:52.317Z\",\n    \"delFlag\": null,\n    \"createBy\": \"admin\",\n    \"createTime\": \"2026-03-05T17:27:00\",\n    \"updateBy\": \"admin\",\n    \"updateTime\": \"2026-03-05T17:27:00\",\n    \"remark\": \"建议进行 破碎筛分 ，作为再生骨料用于道路基层、生产再生砖或混凝土砌块。\"\n  }\n}', '{\"code\": 200, \"msg\": \"更新成功\", \"success\": true, \"time\": \"2026-03-09T15:48:54.363511\"}', 0, '', '2026-03-09 15:48:54', 3);
INSERT INTO `sys_oper_log` VALUES (161, '垃圾分类', 2, 'controller.categoryClassification_controller.edit_categoryClassification_categoryClassification()', 'PUT', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification', '', '未知', '{\n  \"json_body\": {\n    \"recordId\": 14,\n    \"categoryId\": 1,\n    \"imageUrl\": \"/profile/upload/2026/03/09/Monitoring_photo_2_test_25-Mar_11-37-07_01_20260309154418A541.jpg\",\n    \"status\": \"1\",\n    \"uploadUserId\": 1,\n    \"uploadTime\": \"2026-03-09T07:44:19\",\n    \"processUserId\": 1,\n    \"processTime\": \"2026-03-09T07:51:13.712Z\",\n    \"delFlag\": null,\n    \"createBy\": \"admin\",\n    \"createTime\": \"2026-03-09T15:44:19\",\n    \"updateBy\": \"admin\",\n    \"updateTime\": \"2026-03-09T15:44:19\",\n    \"remark\": \"建议采用 回收熔炼 的方式，通过分选、破碎后重新进入冶炼环节，实现资源的循环利用。\"\n  }\n}', '{\"code\": 200, \"msg\": \"更新成功\", \"success\": true, \"time\": \"2026-03-09T15:51:16.305582\"}', 0, '', '2026-03-09 15:51:16', 4);
INSERT INTO `sys_oper_log` VALUES (162, '垃圾分类', 3, 'controller.categoryClassification_controller.delete_categoryClassification_categoryClassification()', 'DELETE', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification/1', '', '未知', '{\n  \"path_params\": {\n    \"record_ids\": \"1\"\n  }\n}', '{\"code\": 200, \"msg\": \"删除成功\", \"success\": true, \"time\": \"2026-03-09T16:12:41.747704\"}', 0, '', '2026-03-09 16:12:42', 5);
INSERT INTO `sys_oper_log` VALUES (163, '垃圾分类', 3, 'controller.categoryClassification_controller.delete_categoryClassification_categoryClassification()', 'DELETE', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification/2', '', '未知', '{\n  \"path_params\": {\n    \"record_ids\": \"2\"\n  }\n}', '{\"code\": 200, \"msg\": \"删除成功\", \"success\": true, \"time\": \"2026-03-09T16:12:44.735881\"}', 0, '', '2026-03-09 16:12:45', 4);
INSERT INTO `sys_oper_log` VALUES (164, '垃圾分类', 3, 'controller.categoryClassification_controller.delete_categoryClassification_categoryClassification()', 'DELETE', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification/9', '', '未知', '{\n  \"path_params\": {\n    \"record_ids\": \"9\"\n  }\n}', '{\"code\": 200, \"msg\": \"删除成功\", \"success\": true, \"time\": \"2026-03-09T16:12:46.339160\"}', 0, '', '2026-03-09 16:12:46', 3);
INSERT INTO `sys_oper_log` VALUES (165, '垃圾分类', 3, 'controller.categoryClassification_controller.delete_categoryClassification_categoryClassification()', 'DELETE', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification/11', '', '未知', '{\n  \"path_params\": {\n    \"record_ids\": \"11\"\n  }\n}', '{\"code\": 200, \"msg\": \"删除成功\", \"success\": true, \"time\": \"2026-03-09T16:12:48.142061\"}', 0, '', '2026-03-09 16:12:48', 4);
INSERT INTO `sys_oper_log` VALUES (166, '垃圾分类', 3, 'controller.categoryClassification_controller.delete_categoryClassification_categoryClassification()', 'DELETE', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification/12', '', '未知', '{\n  \"path_params\": {\n    \"record_ids\": \"12\"\n  }\n}', '{\"code\": 200, \"msg\": \"删除成功\", \"success\": true, \"time\": \"2026-03-09T16:12:49.785860\"}', 0, '', '2026-03-09 16:12:50', 3);
INSERT INTO `sys_oper_log` VALUES (167, '垃圾分类', 3, 'controller.categoryClassification_controller.delete_categoryClassification_categoryClassification()', 'DELETE', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification/13', '', '未知', '{\n  \"path_params\": {\n    \"record_ids\": \"13\"\n  }\n}', '{\"code\": 200, \"msg\": \"删除成功\", \"success\": true, \"time\": \"2026-03-09T16:12:51.299516\"}', 0, '', '2026-03-09 16:12:51', 4);
INSERT INTO `sys_oper_log` VALUES (168, '垃圾分类', 3, 'controller.categoryClassification_controller.delete_categoryClassification_categoryClassification()', 'DELETE', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification/14', '', '未知', '{\n  \"path_params\": {\n    \"record_ids\": \"14\"\n  }\n}', '{\"code\": 200, \"msg\": \"删除成功\", \"success\": true, \"time\": \"2026-03-09T16:12:53.249961\"}', 0, '', '2026-03-09 16:12:53', 4);
INSERT INTO `sys_oper_log` VALUES (169, '垃圾分类', 3, 'controller.categoryClassification_controller.delete_categoryClassification_categoryClassification()', 'DELETE', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification/15', '', '未知', '{\n  \"path_params\": {\n    \"record_ids\": \"15\"\n  }\n}', '{\"code\": 200, \"msg\": \"删除成功\", \"success\": true, \"time\": \"2026-03-09T16:12:55.241042\"}', 0, '', '2026-03-09 16:12:55', 4);
INSERT INTO `sys_oper_log` VALUES (170, '垃圾分类', 1, 'controller.categoryClassification_controller.add_categoryClassification_categoryClassification()', 'POST', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification', '', '未知', '{\n  \"json_body\": {\n    \"recordId\": null,\n    \"categoryId\": 3,\n    \"imageUrl\": \"/profile/upload/2026/03/09/277406.000000_20260309161301A174.png\",\n    \"status\": \"0\",\n    \"uploadUserId\": 1,\n    \"uploadTime\": \"2026-03-09T08:13:01.981Z\",\n    \"processUserId\": null,\n    \"processTime\": null,\n    \"delFlag\": null,\n    \"createBy\": null,\n    \"createTime\": \"2026-03-09T08:13:01.981Z\",\n    \"updateBy\": null,\n    \"updateTime\": null,\n    \"remark\": null\n  }\n}', '{\"code\": 200, \"msg\": \"新增成功\", \"success\": true, \"time\": \"2026-03-09T16:13:02.010132\"}', 0, '', '2026-03-09 16:13:02', 3);
INSERT INTO `sys_oper_log` VALUES (171, '垃圾分类', 1, 'controller.categoryClassification_controller.add_categoryClassification_categoryClassification()', 'POST', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification', '', '未知', '{\n  \"json_body\": {\n    \"recordId\": null,\n    \"categoryId\": 2,\n    \"imageUrl\": \"/profile/upload/2026/03/09/Monitoring_photo_2_test_25-Mar_14-18-01_01_20260309161318A105.jpg\",\n    \"status\": \"0\",\n    \"uploadUserId\": 1,\n    \"uploadTime\": \"2026-03-09T08:13:18.268Z\",\n    \"processUserId\": null,\n    \"processTime\": null,\n    \"delFlag\": null,\n    \"createBy\": null,\n    \"createTime\": \"2026-03-09T08:13:18.268Z\",\n    \"updateBy\": null,\n    \"updateTime\": null,\n    \"remark\": null\n  }\n}', '{\"code\": 200, \"msg\": \"新增成功\", \"success\": true, \"time\": \"2026-03-09T16:13:18.295267\"}', 0, '', '2026-03-09 16:13:18', 3);
INSERT INTO `sys_oper_log` VALUES (172, '垃圾分类', 1, 'controller.categoryClassification_controller.add_categoryClassification_categoryClassification()', 'POST', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification', '', '未知', '{\n  \"json_body\": {\n    \"recordId\": null,\n    \"categoryId\": 1,\n    \"imageUrl\": \"/profile/upload/2026/03/09/prepared_data_all_MGS_20-Oct_00-13-15_01_20260309161326A515.jpg\",\n    \"status\": \"0\",\n    \"uploadUserId\": 1,\n    \"uploadTime\": \"2026-03-09T08:13:26.066Z\",\n    \"processUserId\": null,\n    \"processTime\": null,\n    \"delFlag\": null,\n    \"createBy\": null,\n    \"createTime\": \"2026-03-09T08:13:26.066Z\",\n    \"updateBy\": null,\n    \"updateTime\": null,\n    \"remark\": null\n  }\n}', '{\"code\": 200, \"msg\": \"新增成功\", \"success\": true, \"time\": \"2026-03-09T16:13:26.092935\"}', 0, '', '2026-03-09 16:13:26', 4);
INSERT INTO `sys_oper_log` VALUES (173, '垃圾分类', 1, 'controller.categoryClassification_controller.add_categoryClassification_categoryClassification()', 'POST', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification', '', '未知', '{\n  \"json_body\": {\n    \"recordId\": null,\n    \"categoryId\": 0,\n    \"imageUrl\": \"/profile/upload/2026/03/09/Monitoring_photo_test_25-Mar_12-14-35_01_20260309161336A917.jpg\",\n    \"status\": \"0\",\n    \"uploadUserId\": 1,\n    \"uploadTime\": \"2026-03-09T08:13:36.331Z\",\n    \"processUserId\": null,\n    \"processTime\": null,\n    \"delFlag\": null,\n    \"createBy\": null,\n    \"createTime\": \"2026-03-09T08:13:36.331Z\",\n    \"updateBy\": null,\n    \"updateTime\": null,\n    \"remark\": null\n  }\n}', '{\"code\": 200, \"msg\": \"新增成功\", \"success\": true, \"time\": \"2026-03-09T16:13:36.359771\"}', 0, '', '2026-03-09 16:13:36', 3);
INSERT INTO `sys_oper_log` VALUES (174, '垃圾分类', 2, 'controller.categoryClassification_controller.edit_categoryClassification_categoryClassification()', 'PUT', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification', '', '未知', '{\n  \"json_body\": {\n    \"recordId\": 19,\n    \"categoryId\": 0,\n    \"imageUrl\": \"/profile/upload/2026/03/09/Monitoring_photo_test_25-Mar_12-14-35_01_20260309161336A917.jpg\",\n    \"status\": \"1\",\n    \"uploadUserId\": 1,\n    \"uploadTime\": \"2026-03-09T08:13:36\",\n    \"processUserId\": 1,\n    \"processTime\": \"2026-03-09T08:18:16.884Z\",\n    \"delFlag\": null,\n    \"createBy\": \"admin\",\n    \"createTime\": \"2026-03-09T16:13:36\",\n    \"updateBy\": \"admin\",\n    \"updateTime\": \"2026-03-09T16:13:36\",\n    \"remark\": \"建议采用 回收熔炼 的方式，通过分选、破碎后重新进入冶炼环节，实现资源的循环利用。\"\n  }\n}', '{\"code\": 200, \"msg\": \"更新成功\", \"success\": true, \"time\": \"2026-03-09T16:18:20.713301\"}', 0, '', '2026-03-09 16:18:21', 5);
INSERT INTO `sys_oper_log` VALUES (175, '垃圾分类', 1, 'controller.categoryClassification_controller.add_categoryClassification_categoryClassification()', 'POST', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification', '', '未知', '{\n  \"json_body\": {\n    \"recordId\": null,\n    \"categoryId\": 3,\n    \"imageUrl\": \"/profile/upload/2026/03/09/447850.000000_20260309161947A421.png\",\n    \"status\": \"0\",\n    \"uploadUserId\": 1,\n    \"uploadTime\": \"2026-03-09T08:19:47.850Z\",\n    \"processUserId\": null,\n    \"processTime\": null,\n    \"delFlag\": null,\n    \"createBy\": null,\n    \"createTime\": \"2026-03-09T08:19:47.850Z\",\n    \"updateBy\": null,\n    \"updateTime\": null,\n    \"remark\": null\n  }\n}', '{\"code\": 200, \"msg\": \"新增成功\", \"success\": true, \"time\": \"2026-03-09T16:19:47.883050\"}', 0, '', '2026-03-09 16:19:48', 2);
INSERT INTO `sys_oper_log` VALUES (176, '垃圾分类', 1, 'controller.categoryClassification_controller.add_categoryClassification_categoryClassification()', 'POST', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification', '', '未知', '{\n  \"json_body\": {\n    \"recordId\": null,\n    \"categoryId\": 0,\n    \"imageUrl\": \"/profile/upload/2026/03/09/Monitoring_photo_2_test_25-Mar_11-54-53_01_20260309162058A116.jpg\",\n    \"status\": \"0\",\n    \"uploadUserId\": 1,\n    \"uploadTime\": \"2026-03-09T08:20:58.636Z\",\n    \"processUserId\": null,\n    \"processTime\": null,\n    \"delFlag\": null,\n    \"createBy\": null,\n    \"createTime\": \"2026-03-09T08:20:58.636Z\",\n    \"updateBy\": null,\n    \"updateTime\": null,\n    \"remark\": null\n  }\n}', '{\"code\": 200, \"msg\": \"新增成功\", \"success\": true, \"time\": \"2026-03-09T16:20:58.672132\"}', 0, '', '2026-03-09 16:20:59', 4);
INSERT INTO `sys_oper_log` VALUES (177, '垃圾分类', 1, 'controller.categoryClassification_controller.add_categoryClassification_categoryClassification()', 'POST', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification', '', '未知', '{\n  \"json_body\": {\n    \"recordId\": null,\n    \"categoryId\": 1,\n    \"imageUrl\": \"/profile/upload/2026/03/09/prepared_data_all_MGS_19-Oct_21-29-58_01_20260309162120A322.jpg\",\n    \"status\": \"0\",\n    \"uploadUserId\": 1,\n    \"uploadTime\": \"2026-03-09T08:21:20.253Z\",\n    \"processUserId\": null,\n    \"processTime\": null,\n    \"delFlag\": null,\n    \"createBy\": null,\n    \"createTime\": \"2026-03-09T08:21:20.253Z\",\n    \"updateBy\": null,\n    \"updateTime\": null,\n    \"remark\": null\n  }\n}', '{\"code\": 200, \"msg\": \"新增成功\", \"success\": true, \"time\": \"2026-03-09T16:21:20.285625\"}', 0, '', '2026-03-09 16:21:20', 3);
INSERT INTO `sys_oper_log` VALUES (178, '垃圾分类', 1, 'controller.categoryClassification_controller.add_categoryClassification_categoryClassification()', 'POST', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification', '', '未知', '{\n  \"json_body\": {\n    \"recordId\": null,\n    \"categoryId\": 2,\n    \"imageUrl\": \"/profile/upload/2026/03/09/POSAD_1_10-Sep_18-33-09_01_20260309162138A549.jpg\",\n    \"status\": \"0\",\n    \"uploadUserId\": 1,\n    \"uploadTime\": \"2026-03-09T08:21:38.424Z\",\n    \"processUserId\": null,\n    \"processTime\": null,\n    \"delFlag\": null,\n    \"createBy\": null,\n    \"createTime\": \"2026-03-09T08:21:38.424Z\",\n    \"updateBy\": null,\n    \"updateTime\": null,\n    \"remark\": null\n  }\n}', '{\"code\": 200, \"msg\": \"新增成功\", \"success\": true, \"time\": \"2026-03-09T16:21:38.458301\"}', 0, '', '2026-03-09 16:21:38', 3);
INSERT INTO `sys_oper_log` VALUES (179, '垃圾分类', 3, 'controller.categoryClassification_controller.delete_categoryClassification_categoryClassification()', 'DELETE', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification/16', '', '未知', '{\n  \"path_params\": {\n    \"record_ids\": \"16\"\n  }\n}', '{\"code\": 200, \"msg\": \"删除成功\", \"success\": true, \"time\": \"2026-03-09T16:33:18.340523\"}', 0, '', '2026-03-09 16:33:18', 4);
INSERT INTO `sys_oper_log` VALUES (180, '垃圾分类', 3, 'controller.categoryClassification_controller.delete_categoryClassification_categoryClassification()', 'DELETE', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification/17', '', '未知', '{\n  \"path_params\": {\n    \"record_ids\": \"17\"\n  }\n}', '{\"code\": 200, \"msg\": \"删除成功\", \"success\": true, \"time\": \"2026-03-09T16:33:20.210119\"}', 0, '', '2026-03-09 16:33:20', 4);
INSERT INTO `sys_oper_log` VALUES (181, '垃圾分类', 3, 'controller.categoryClassification_controller.delete_categoryClassification_categoryClassification()', 'DELETE', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification/18', '', '未知', '{\n  \"path_params\": {\n    \"record_ids\": \"18\"\n  }\n}', '{\"code\": 200, \"msg\": \"删除成功\", \"success\": true, \"time\": \"2026-03-09T16:33:21.370851\"}', 0, '', '2026-03-09 16:33:21', 5);
INSERT INTO `sys_oper_log` VALUES (182, '垃圾分类', 3, 'controller.categoryClassification_controller.delete_categoryClassification_categoryClassification()', 'DELETE', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification/19', '', '未知', '{\n  \"path_params\": {\n    \"record_ids\": \"19\"\n  }\n}', '{\"code\": 200, \"msg\": \"删除成功\", \"success\": true, \"time\": \"2026-03-09T16:33:22.952277\"}', 0, '', '2026-03-09 16:33:23', 4);
INSERT INTO `sys_oper_log` VALUES (183, '垃圾分类', 3, 'controller.categoryClassification_controller.delete_categoryClassification_categoryClassification()', 'DELETE', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification/20', '', '未知', '{\n  \"path_params\": {\n    \"record_ids\": \"20\"\n  }\n}', '{\"code\": 200, \"msg\": \"删除成功\", \"success\": true, \"time\": \"2026-03-09T16:33:24.218180\"}', 0, '', '2026-03-09 16:33:24', 4);
INSERT INTO `sys_oper_log` VALUES (184, '垃圾分类', 3, 'controller.categoryClassification_controller.delete_categoryClassification_categoryClassification()', 'DELETE', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification/21', '', '未知', '{\n  \"path_params\": {\n    \"record_ids\": \"21\"\n  }\n}', '{\"code\": 200, \"msg\": \"删除成功\", \"success\": true, \"time\": \"2026-03-09T16:33:26.018136\"}', 0, '', '2026-03-09 16:33:26', 3);
INSERT INTO `sys_oper_log` VALUES (185, '垃圾分类', 3, 'controller.categoryClassification_controller.delete_categoryClassification_categoryClassification()', 'DELETE', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification/22', '', '未知', '{\n  \"path_params\": {\n    \"record_ids\": \"22\"\n  }\n}', '{\"code\": 200, \"msg\": \"删除成功\", \"success\": true, \"time\": \"2026-03-09T16:33:27.737186\"}', 0, '', '2026-03-09 16:33:28', 3);
INSERT INTO `sys_oper_log` VALUES (186, '垃圾分类', 3, 'controller.categoryClassification_controller.delete_categoryClassification_categoryClassification()', 'DELETE', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification/23', '', '未知', '{\n  \"path_params\": {\n    \"record_ids\": \"23\"\n  }\n}', '{\"code\": 200, \"msg\": \"删除成功\", \"success\": true, \"time\": \"2026-03-09T16:33:28.959941\"}', 0, '', '2026-03-09 16:33:29', 3);
INSERT INTO `sys_oper_log` VALUES (187, '垃圾分类', 1, 'controller.categoryClassification_controller.add_categoryClassification_categoryClassification()', 'POST', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification', '', '未知', '{\n  \"json_body\": {\n    \"recordId\": null,\n    \"categoryId\": 3,\n    \"imageUrl\": \"/profile/upload/2026/03/09/Monitoring_photo_test_25-Mar_11-31-09_01_20260309163343A417.jpg\",\n    \"status\": \"0\",\n    \"uploadUserId\": 1,\n    \"uploadTime\": \"2026-03-09T08:33:43.801Z\",\n    \"processUserId\": null,\n    \"processTime\": null,\n    \"delFlag\": null,\n    \"createBy\": null,\n    \"createTime\": \"2026-03-09T08:33:43.801Z\",\n    \"updateBy\": null,\n    \"updateTime\": null,\n    \"remark\": null\n  }\n}', '{\"code\": 200, \"msg\": \"新增成功\", \"success\": true, \"time\": \"2026-03-09T16:33:43.828622\"}', 0, '', '2026-03-09 16:33:44', 3);
INSERT INTO `sys_oper_log` VALUES (188, '垃圾分类', 1, 'controller.categoryClassification_controller.add_categoryClassification_categoryClassification()', 'POST', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification', '', '未知', '{\n  \"json_body\": {\n    \"recordId\": null,\n    \"categoryId\": 4,\n    \"imageUrl\": \"/profile/upload/2026/03/09/254180.000000_20260309163353A530.png\",\n    \"status\": \"0\",\n    \"uploadUserId\": 1,\n    \"uploadTime\": \"2026-03-09T08:33:53.019Z\",\n    \"processUserId\": null,\n    \"processTime\": null,\n    \"delFlag\": null,\n    \"createBy\": null,\n    \"createTime\": \"2026-03-09T08:33:53.019Z\",\n    \"updateBy\": null,\n    \"updateTime\": null,\n    \"remark\": null\n  }\n}', '{\"code\": 200, \"msg\": \"新增成功\", \"success\": true, \"time\": \"2026-03-09T16:33:53.046701\"}', 0, '', '2026-03-09 16:33:53', 3);
INSERT INTO `sys_oper_log` VALUES (189, '垃圾分类', 1, 'controller.categoryClassification_controller.add_categoryClassification_categoryClassification()', 'POST', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification', '', '未知', '{\n  \"json_body\": {\n    \"recordId\": null,\n    \"categoryId\": 1,\n    \"imageUrl\": \"/profile/upload/2026/03/09/Monitoring_photo_2_test_25-Mar_12-06-41_01_20260309163411A125.jpg\",\n    \"status\": \"0\",\n    \"uploadUserId\": 1,\n    \"uploadTime\": \"2026-03-09T08:34:11.564Z\",\n    \"processUserId\": null,\n    \"processTime\": null,\n    \"delFlag\": null,\n    \"createBy\": null,\n    \"createTime\": \"2026-03-09T08:34:11.564Z\",\n    \"updateBy\": null,\n    \"updateTime\": null,\n    \"remark\": null\n  }\n}', '{\"code\": 200, \"msg\": \"新增成功\", \"success\": true, \"time\": \"2026-03-09T16:34:11.593779\"}', 0, '', '2026-03-09 16:34:12', 4);
INSERT INTO `sys_oper_log` VALUES (190, '垃圾分类', 1, 'controller.categoryClassification_controller.add_categoryClassification_categoryClassification()', 'POST', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification', '', '未知', '{\n  \"json_body\": {\n    \"recordId\": null,\n    \"categoryId\": 2,\n    \"imageUrl\": \"/profile/upload/2026/03/09/prepared_data_all_MGS_19-Oct_19-16-13_01_20260309163425A531.jpg\",\n    \"status\": \"0\",\n    \"uploadUserId\": 1,\n    \"uploadTime\": \"2026-03-09T08:34:25.458Z\",\n    \"processUserId\": null,\n    \"processTime\": null,\n    \"delFlag\": null,\n    \"createBy\": null,\n    \"createTime\": \"2026-03-09T08:34:25.458Z\",\n    \"updateBy\": null,\n    \"updateTime\": null,\n    \"remark\": null\n  }\n}', '{\"code\": 200, \"msg\": \"新增成功\", \"success\": true, \"time\": \"2026-03-09T16:34:25.486170\"}', 0, '', '2026-03-09 16:34:25', 3);
INSERT INTO `sys_oper_log` VALUES (191, '垃圾分类', 2, 'controller.categoryClassification_controller.edit_categoryClassification_categoryClassification()', 'PUT', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification', '', '未知', '{\n  \"json_body\": {\n    \"recordId\": 24,\n    \"categoryId\": 3,\n    \"imageUrl\": \"/profile/upload/2026/03/09/Monitoring_photo_test_25-Mar_11-31-09_01_20260309163343A417.jpg\",\n    \"status\": \"1\",\n    \"uploadUserId\": 1,\n    \"uploadTime\": \"2026-03-09T08:33:44\",\n    \"processUserId\": 1,\n    \"processTime\": \"2026-03-09T08:34:48.787Z\",\n    \"delFlag\": null,\n    \"createBy\": \"admin\",\n    \"createTime\": \"2026-03-09T16:33:44\",\n    \"updateBy\": \"admin\",\n    \"updateTime\": \"2026-03-09T16:33:44\",\n    \"remark\": \"建议根据材质 分类回收后再生造粒 ，用于制造新的塑料制品，或者通过化学分解（如热解）转化为燃料油。\"\n  }\n}', '{\"code\": 200, \"msg\": \"更新成功\", \"success\": true, \"time\": \"2026-03-09T16:34:54.764228\"}', 0, '', '2026-03-09 16:34:55', 5);
INSERT INTO `sys_oper_log` VALUES (192, '垃圾分类', 2, 'controller.categoryClassification_controller.edit_categoryClassification_categoryClassification()', 'PUT', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification', '', '未知', '{\n  \"json_body\": {\n    \"recordId\": 24,\n    \"categoryId\": 3,\n    \"imageUrl\": \"/profile/upload/2026/03/09/Monitoring_photo_test_25-Mar_11-31-09_01_20260309163343A417.jpg\",\n    \"status\": \"1\",\n    \"uploadUserId\": 1,\n    \"uploadTime\": \"2026-03-09T08:33:44\",\n    \"processUserId\": 1,\n    \"processTime\": \"2026-03-09T08:34:49\",\n    \"delFlag\": null,\n    \"createBy\": \"admin\",\n    \"createTime\": \"2026-03-09T16:33:44\",\n    \"updateBy\": \"admin\",\n    \"updateTime\": \"2026-03-09T16:34:55\",\n    \"remark\": \"建议根据材质 分类回收后再生造粒 ，用于制造新的塑料制品，或者通过化学分解（如热解）转化为燃料油。111\"\n  }\n}', '{\"code\": 200, \"msg\": \"更新成功\", \"success\": true, \"time\": \"2026-03-09T16:37:02.170849\"}', 0, '', '2026-03-09 16:37:02', 5);
INSERT INTO `sys_oper_log` VALUES (193, '垃圾分类', 2, 'controller.categoryClassification_controller.edit_categoryClassification_categoryClassification()', 'PUT', 1, 'admin', '研发部门', '/dev-api/categoryClassification/categoryClassification', '', '未知', '{\n  \"json_body\": {\n    \"recordId\": 25,\n    \"categoryId\": 4,\n    \"imageUrl\": \"/profile/upload/2026/03/09/254180.000000_20260309163353A530.png\",\n    \"status\": \"0\",\n    \"uploadUserId\": 1,\n    \"uploadTime\": \"2026-03-09T08:33:53\",\n    \"processUserId\": 1,\n    \"processTime\": \"2026-03-09T08:37:03.871Z\",\n    \"delFlag\": null,\n    \"createBy\": \"admin\",\n    \"createTime\": \"2026-03-09T16:33:53\",\n    \"updateBy\": \"admin\",\n    \"updateTime\": \"2026-03-09T16:33:53\",\n    \"remark\": \"建议进行破碎筛分，作为再生骨料用于道路基层、生产再生砖或混凝土砌块。22\"\n  }\n}', '{\"code\": 200, \"msg\": \"更新成功\", \"success\": true, \"time\": \"2026-03-09T16:37:05.771019\"}', 0, '', '2026-03-09 16:37:06', 4);

-- ----------------------------
-- Table structure for sys_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_post`;
CREATE TABLE `sys_post`  (
  `post_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '岗位ID',
  `post_code` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '岗位编码',
  `post_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '岗位名称',
  `post_sort` int(4) NOT NULL COMMENT '显示顺序',
  `status` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`post_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '岗位信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_post
-- ----------------------------
INSERT INTO `sys_post` VALUES (1, 'ceo', '董事长', 1, '0', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_post` VALUES (2, 'se', '项目经理', 2, '0', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_post` VALUES (3, 'hr', '人力资源', 3, '0', 'admin', '2026-01-19 13:55:53', '', NULL, '');
INSERT INTO `sys_post` VALUES (4, 'user', '普通员工', 4, '0', 'admin', '2026-01-19 13:55:53', '', NULL, '');

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role`  (
  `role_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `role_name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '角色名称',
  `role_key` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '角色权限字符串',
  `role_sort` int(4) NOT NULL COMMENT '显示顺序',
  `data_scope` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '1' COMMENT '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）',
  `menu_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '菜单树选择项是否关联显示',
  `dept_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '部门树选择项是否关联显示',
  `status` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '角色状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`role_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '角色信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO `sys_role` VALUES (1, '超级管理员', 'admin', 1, '1', 1, 1, '0', '0', 'admin', '2026-01-19 13:55:53', '', NULL, '超级管理员');
INSERT INTO `sys_role` VALUES (2, '普通角色', 'common', 2, '2', 1, 1, '0', '0', 'admin', '2026-01-19 13:55:53', 'admin', '2026-03-05 17:10:09', '普通角色');

-- ----------------------------
-- Table structure for sys_role_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_dept`;
CREATE TABLE `sys_role_dept`  (
  `role_id` bigint(20) NOT NULL COMMENT '角色ID',
  `dept_id` bigint(20) NOT NULL COMMENT '部门ID',
  PRIMARY KEY (`role_id`, `dept_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '角色和部门关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role_dept
-- ----------------------------
INSERT INTO `sys_role_dept` VALUES (2, 100);
INSERT INTO `sys_role_dept` VALUES (2, 101);
INSERT INTO `sys_role_dept` VALUES (2, 105);

-- ----------------------------
-- Table structure for sys_role_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_menu`;
CREATE TABLE `sys_role_menu`  (
  `role_id` bigint(20) NOT NULL COMMENT '角色ID',
  `menu_id` bigint(20) NOT NULL COMMENT '菜单ID',
  PRIMARY KEY (`role_id`, `menu_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '角色和菜单关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role_menu
-- ----------------------------
INSERT INTO `sys_role_menu` VALUES (2, 1);
INSERT INTO `sys_role_menu` VALUES (2, 2);
INSERT INTO `sys_role_menu` VALUES (2, 3);
INSERT INTO `sys_role_menu` VALUES (2, 100);
INSERT INTO `sys_role_menu` VALUES (2, 101);
INSERT INTO `sys_role_menu` VALUES (2, 102);
INSERT INTO `sys_role_menu` VALUES (2, 103);
INSERT INTO `sys_role_menu` VALUES (2, 104);
INSERT INTO `sys_role_menu` VALUES (2, 105);
INSERT INTO `sys_role_menu` VALUES (2, 106);
INSERT INTO `sys_role_menu` VALUES (2, 107);
INSERT INTO `sys_role_menu` VALUES (2, 108);
INSERT INTO `sys_role_menu` VALUES (2, 109);
INSERT INTO `sys_role_menu` VALUES (2, 110);
INSERT INTO `sys_role_menu` VALUES (2, 111);
INSERT INTO `sys_role_menu` VALUES (2, 112);
INSERT INTO `sys_role_menu` VALUES (2, 113);
INSERT INTO `sys_role_menu` VALUES (2, 114);
INSERT INTO `sys_role_menu` VALUES (2, 117);
INSERT INTO `sys_role_menu` VALUES (2, 500);
INSERT INTO `sys_role_menu` VALUES (2, 501);
INSERT INTO `sys_role_menu` VALUES (2, 1000);
INSERT INTO `sys_role_menu` VALUES (2, 1001);
INSERT INTO `sys_role_menu` VALUES (2, 1002);
INSERT INTO `sys_role_menu` VALUES (2, 1003);
INSERT INTO `sys_role_menu` VALUES (2, 1004);
INSERT INTO `sys_role_menu` VALUES (2, 1005);
INSERT INTO `sys_role_menu` VALUES (2, 1006);
INSERT INTO `sys_role_menu` VALUES (2, 1007);
INSERT INTO `sys_role_menu` VALUES (2, 1008);
INSERT INTO `sys_role_menu` VALUES (2, 1009);
INSERT INTO `sys_role_menu` VALUES (2, 1010);
INSERT INTO `sys_role_menu` VALUES (2, 1011);
INSERT INTO `sys_role_menu` VALUES (2, 1012);
INSERT INTO `sys_role_menu` VALUES (2, 1013);
INSERT INTO `sys_role_menu` VALUES (2, 1014);
INSERT INTO `sys_role_menu` VALUES (2, 1015);
INSERT INTO `sys_role_menu` VALUES (2, 1016);
INSERT INTO `sys_role_menu` VALUES (2, 1017);
INSERT INTO `sys_role_menu` VALUES (2, 1018);
INSERT INTO `sys_role_menu` VALUES (2, 1019);
INSERT INTO `sys_role_menu` VALUES (2, 1020);
INSERT INTO `sys_role_menu` VALUES (2, 1021);
INSERT INTO `sys_role_menu` VALUES (2, 1022);
INSERT INTO `sys_role_menu` VALUES (2, 1023);
INSERT INTO `sys_role_menu` VALUES (2, 1024);
INSERT INTO `sys_role_menu` VALUES (2, 1025);
INSERT INTO `sys_role_menu` VALUES (2, 1026);
INSERT INTO `sys_role_menu` VALUES (2, 1027);
INSERT INTO `sys_role_menu` VALUES (2, 1028);
INSERT INTO `sys_role_menu` VALUES (2, 1029);
INSERT INTO `sys_role_menu` VALUES (2, 1030);
INSERT INTO `sys_role_menu` VALUES (2, 1031);
INSERT INTO `sys_role_menu` VALUES (2, 1032);
INSERT INTO `sys_role_menu` VALUES (2, 1033);
INSERT INTO `sys_role_menu` VALUES (2, 1034);
INSERT INTO `sys_role_menu` VALUES (2, 1035);
INSERT INTO `sys_role_menu` VALUES (2, 1036);
INSERT INTO `sys_role_menu` VALUES (2, 1037);
INSERT INTO `sys_role_menu` VALUES (2, 1038);
INSERT INTO `sys_role_menu` VALUES (2, 1039);
INSERT INTO `sys_role_menu` VALUES (2, 1040);
INSERT INTO `sys_role_menu` VALUES (2, 1041);
INSERT INTO `sys_role_menu` VALUES (2, 1042);
INSERT INTO `sys_role_menu` VALUES (2, 1043);
INSERT INTO `sys_role_menu` VALUES (2, 1044);
INSERT INTO `sys_role_menu` VALUES (2, 1045);
INSERT INTO `sys_role_menu` VALUES (2, 1046);
INSERT INTO `sys_role_menu` VALUES (2, 1047);
INSERT INTO `sys_role_menu` VALUES (2, 1048);
INSERT INTO `sys_role_menu` VALUES (2, 1049);
INSERT INTO `sys_role_menu` VALUES (2, 1050);
INSERT INTO `sys_role_menu` VALUES (2, 1051);
INSERT INTO `sys_role_menu` VALUES (2, 1052);
INSERT INTO `sys_role_menu` VALUES (2, 1053);
INSERT INTO `sys_role_menu` VALUES (2, 1054);
INSERT INTO `sys_role_menu` VALUES (2, 2000);
INSERT INTO `sys_role_menu` VALUES (2, 2001);
INSERT INTO `sys_role_menu` VALUES (2, 2002);
INSERT INTO `sys_role_menu` VALUES (2, 2003);
INSERT INTO `sys_role_menu` VALUES (2, 2004);
INSERT INTO `sys_role_menu` VALUES (2, 2005);
INSERT INTO `sys_role_menu` VALUES (2, 2006);
INSERT INTO `sys_role_menu` VALUES (2, 2007);
INSERT INTO `sys_role_menu` VALUES (2, 2008);
INSERT INTO `sys_role_menu` VALUES (2, 2009);
INSERT INTO `sys_role_menu` VALUES (2, 2010);
INSERT INTO `sys_role_menu` VALUES (2, 2011);
INSERT INTO `sys_role_menu` VALUES (2, 2012);

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `user_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `dept_id` bigint(20) NULL DEFAULT NULL COMMENT '部门ID',
  `user_name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '用户账号',
  `nick_name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '用户昵称',
  `user_type` varchar(2) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '00' COMMENT '用户类型（00系统用户）',
  `email` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '用户邮箱',
  `phonenumber` varchar(11) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '手机号码',
  `sex` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0' COMMENT '用户性别（0男 1女 2未知）',
  `avatar` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '头像地址',
  `password` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '密码',
  `status` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0' COMMENT '帐号状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `login_ip` varchar(128) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '最后登录IP',
  `login_date` datetime NULL DEFAULT NULL COMMENT '最后登录时间',
  `pwd_update_date` datetime NULL DEFAULT NULL COMMENT '密码最后更新时间',
  `create_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 102 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '用户信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, 103, 'admin', '超级管理员', '00', 'test@163.com', '15888888888', '1', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', '2026-03-09 15:39:09', '2026-01-19 13:55:53', 'admin', '2026-01-19 13:55:53', 'admin', '2026-03-05 16:02:46', '管理员');
INSERT INTO `sys_user` VALUES (2, 105, 'niangao', '年糕', '00', 'niangao@qq.com', '15666666666', '1', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', '2026-01-19 13:55:53', '2026-01-19 13:55:53', 'admin', '2026-01-19 13:55:53', '', NULL, '测试员');
INSERT INTO `sys_user` VALUES (100, NULL, 'test', 'test', '00', '', '', '0', '', '$2b$12$yT8CsFRF.O58cRr3exOKTewGRvvZ383VmZ0USxBUedZrujGfaUlAm', '0', '0', '', '2026-03-04 17:24:54', '2026-03-04 17:24:00', 'admin', '2026-03-04 17:23:49', 'admin', '2026-03-04 17:24:00', NULL);
INSERT INTO `sys_user` VALUES (101, NULL, 'test01', 'test01', '00', '', '', '0', '', '$2b$12$LgWuALq0IMq6djPIeOAiteeZ6Xrdj3OoImX76V3Nc84PKVxZJXnBW', '0', '0', '', '2026-03-05 16:48:49', '2026-03-05 16:48:42', '', '2026-03-05 14:08:48', '', '2026-03-05 14:08:48', NULL);

-- ----------------------------
-- Table structure for sys_user_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_post`;
CREATE TABLE `sys_user_post`  (
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `post_id` bigint(20) NOT NULL COMMENT '岗位ID',
  PRIMARY KEY (`user_id`, `post_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '用户与岗位关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user_post
-- ----------------------------
INSERT INTO `sys_user_post` VALUES (1, 1);
INSERT INTO `sys_user_post` VALUES (2, 2);

-- ----------------------------
-- Table structure for sys_user_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_role`;
CREATE TABLE `sys_user_role`  (
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `role_id` bigint(20) NOT NULL COMMENT '角色ID',
  PRIMARY KEY (`user_id`, `role_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '用户和角色关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user_role
-- ----------------------------
INSERT INTO `sys_user_role` VALUES (1, 1);
INSERT INTO `sys_user_role` VALUES (2, 2);
INSERT INTO `sys_user_role` VALUES (100, 2);

SET FOREIGN_KEY_CHECKS = 1;
