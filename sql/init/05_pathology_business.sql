-- ============================================================
-- 远程病理会诊平台 · 业务表 DDL（由数据库设计说明 V1.0 自动生成）
-- 前置：01~04 为 RuoYi-Vue-Plus 底座表（82 张），本文件追加业务表
-- 冲突处理：sys_user / sys_role / sys_permission / user_role 复用底座，不重复建表
-- 生成脚本：scripts/gen_ddl.py   请勿直接在库上手改，改文档后重新生成
-- ============================================================
SET NAMES utf8mb4;

-- sys_institution 机构表
CREATE TABLE IF NOT EXISTS `sys_institution` (
  `id` bigint NOT NULL COMMENT '机构 ID',
  `name` varchar(128) NOT NULL COMMENT '机构名称',
  `code` varchar(32) NOT NULL COMMENT '机构编码（跨机构定位）',
  `type` tinyint NOT NULL COMMENT '1 基层医院 2 上级医院 3 第三方 4 平台',
  `parent_id` bigint NULL COMMENT '上级机构',
  `status` tinyint NOT NULL COMMENT '1 启用 0 停用',
  `created_at` datetime NOT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_sys_institution_0` (`code`),
  KEY `idx_sys_institution_parent_id` (`parent_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='机构表';

-- expert_profile 专家档案表
CREATE TABLE IF NOT EXISTS `expert_profile` (
  `id` bigint NOT NULL COMMENT '档案 ID',
  `user_id` bigint NOT NULL COMMENT '关联用户',
  `specialty` varchar(64) NOT NULL COMMENT '擅长科目（specialty_dict）',
  `sub_specialty` varchar(64) NULL COMMENT '亚专科',
  `title` varchar(32) NULL COMMENT '职称',
  `qualification_status` tinyint NOT NULL COMMENT '资质三项是否齐全，决定是否可接单',
  `online_status` tinyint NOT NULL COMMENT '1 在线 0 离线',
  `daily_limit` int NOT NULL COMMENT '每日接单上限 3~5',
  `bio` text NULL COMMENT '专家简介',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_expert_profile_0` (`user_id`),
  KEY `idx_expert_profile_user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='专家档案表';

-- consult_application 会诊申请表
CREATE TABLE IF NOT EXISTS `consult_application` (
  `id` bigint NOT NULL COMMENT '申请编号（A-YYYYMMDD-NNN）',
  `institution_id` bigint NOT NULL COMMENT '申请机构',
  `applicant_id` bigint NOT NULL COMMENT '申请人（管理员）',
  `case_id` bigint NOT NULL COMMENT '关联病例病理号',
  `consult_type` tinyint NOT NULL COMMENT '1 常规 2 加急 3 冰冻',
  `specialty` varchar(64) NOT NULL COMMENT '所需擅长科目（下拉选择）',
  `dispatch_mode` tinyint NOT NULL COMMENT '1 手动 2 自动随机',
  `status` varchar(32) NOT NULL COMMENT '待受理/待派单/待接单/会诊中/已拒绝/已改派/已取消',
  `priority` tinyint NOT NULL COMMENT '1 优先 0 普通',
  `note` text NULL COMMENT '临床诉求与备注',
  `created_at` datetime NOT NULL COMMENT '提交时间',
  PRIMARY KEY (`id`),
  KEY `idx_consult_application_institution_id` (`institution_id`),
  KEY `idx_consult_application_applicant_id` (`applicant_id`),
  KEY `idx_consult_application_case_id` (`case_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='会诊申请表';

-- dispatch_order 派单表
CREATE TABLE IF NOT EXISTS `dispatch_order` (
  `id` bigint NOT NULL COMMENT '派单 ID',
  `application_id` bigint NOT NULL COMMENT '关联申请',
  `expert_id` bigint NOT NULL COMMENT '指派专家',
  `mode` tinyint NOT NULL COMMENT '1 手动 2 自动随机',
  `operator_id` bigint NULL COMMENT '操作人（专员；自动为 NULL 表示系统）',
  `assign_at` datetime NOT NULL COMMENT '派单时间',
  `accept_status` varchar(32) NOT NULL COMMENT '待接受/已接受/已拒绝/超时',
  `reject_reason` varchar(256) NULL COMMENT '拒绝原因',
  `is_reassign` tinyint NOT NULL COMMENT '是否改派',
  PRIMARY KEY (`id`),
  KEY `idx_dispatch_order_application_id` (`application_id`),
  KEY `idx_dispatch_order_expert_id` (`expert_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='派单表';

-- expert_quota 专家每日额度表
CREATE TABLE IF NOT EXISTS `expert_quota` (
  `id` bigint NOT NULL COMMENT 'ID',
  `expert_id` bigint NOT NULL COMMENT '专家',
  `stat_date` date NOT NULL COMMENT '统计日期（自然日）',
  `accepted_count` int NOT NULL COMMENT '当日已接单数',
  `daily_limit` int NOT NULL COMMENT '当日上限（3~5）',
  `reset_at` datetime NOT NULL COMMENT '重置时间（00:00）',
  `is_full` tinyint NOT NULL COMMENT '是否满额（派生字段）',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_expert_quota_0` (`expert_id`),
  UNIQUE KEY `uk_expert_quota_1` (`stat_date`),
  KEY `idx_expert_quota_expert_id` (`expert_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='专家每日额度表';

-- dispatch_log 派单日志表
CREATE TABLE IF NOT EXISTS `dispatch_log` (
  `id` bigint NOT NULL COMMENT '日志 ID',
  `application_id` bigint NOT NULL COMMENT '申请编号',
  `action` varchar(32) NOT NULL COMMENT '受理/手动派单/自动分配/改派/拒绝',
  `target` varchar(128) NOT NULL COMMENT '对象（申请→专家）',
  `operator` varchar(64) NOT NULL COMMENT '操作人（专员姓名或「平台系统」）',
  `reason` varchar(256) NULL COMMENT '操作原因',
  `created_at` datetime NOT NULL COMMENT '时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='派单日志表';

-- application_attachment 申请附件表
CREATE TABLE IF NOT EXISTS `application_attachment` (
  `id` bigint NOT NULL COMMENT '附件 ID',
  `application_id` bigint NOT NULL COMMENT '申请',
  `file_type` tinyint NOT NULL COMMENT '1 切片 2 报告 3 临床资料',
  `file_name` varchar(128) NOT NULL COMMENT '文件名',
  `file_uri` varchar(256) NOT NULL COMMENT '存储地址',
  `size_bytes` bigint NULL COMMENT '文件大小',
  PRIMARY KEY (`id`),
  KEY `idx_application_attachment_application_id` (`application_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='申请附件表';

-- case 病例表
CREATE TABLE IF NOT EXISTS `case` (
  `pathology_no` varchar(64) NOT NULL COMMENT '病理号（日期+流水）',
  `patient_name` varchar(64) NOT NULL COMMENT '患者姓名',
  `patient_ref` varchar(64) NULL COMMENT '患者主索引（EMPI）',
  `sex` tinyint NULL COMMENT '1 男 2 女',
  `age` int NULL COMMENT '年龄',
  `medical_record_no` varchar(64) NULL COMMENT '病历号',
  `institution_id` bigint NOT NULL COMMENT '送检机构',
  `site` varchar(128) NULL COMMENT '取材部位',
  `clinical_diagnosis` varchar(256) NULL COMMENT '临床诊断',
  `collected_at` datetime NOT NULL COMMENT '采集时间（时间戳1）',
  `received_at` datetime NOT NULL COMMENT '接收时间（时间戳2）',
  `reported_at` datetime NULL COMMENT '报告时间（时间戳3）',
  `status` varchar(32) NOT NULL COMMENT '病例状态',
  PRIMARY KEY (`pathology_no`),
  KEY `idx_case_institution_id` (`institution_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='病例表';

-- specimen 标本表
CREATE TABLE IF NOT EXISTS `specimen` (
  `id` bigint NOT NULL COMMENT '标本 ID',
  `pathology_no` varchar(64) NOT NULL COMMENT '病理号',
  `specimen_no` varchar(64) NOT NULL COMMENT '标本条码',
  `specimen_type` varchar(32) NOT NULL COMMENT '切除/活检/穿刺/细胞学',
  `fixative` varchar(64) NULL COMMENT '固定液类型',
  `fix_start` datetime NULL COMMENT '固定开始时间',
  `collected_at` datetime NOT NULL COMMENT '采集时间',
  `received_at` datetime NOT NULL COMMENT '接收时间',
  `status` varchar(32) NOT NULL COMMENT '已采集/运送中/已签收/已拒收/已取材/已留存',
  `reject_reason` varchar(128) NULL COMMENT '拒收原因码（六类）',
  PRIMARY KEY (`id`),
  KEY `idx_specimen_pathology_no` (`pathology_no`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='标本表';

-- block 蜡块表
CREATE TABLE IF NOT EXISTS `block` (
  `id` bigint NOT NULL COMMENT '蜡块 ID',
  `block_no` varchar(64) NOT NULL COMMENT '块号（病理号-序号-字母，如 20261203-01-A）',
  `specimen_id` bigint NOT NULL COMMENT '标本',
  `gross_text` text NULL COMMENT '大体描述',
  `block_count` int NULL COMMENT '取材块数（冰冻时效判定）',
  `remaining` varchar(64) NULL COMMENT '剩余组织量',
  `location` varchar(64) NULL COMMENT '存放位置',
  PRIMARY KEY (`id`),
  KEY `idx_block_specimen_id` (`specimen_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='蜡块表';

-- slide 玻片表
CREATE TABLE IF NOT EXISTS `slide` (
  `id` bigint NOT NULL COMMENT '玻片 ID',
  `slide_no` varchar(64) NOT NULL COMMENT '片号（合并片记为 AB）',
  `block_id` bigint NOT NULL COMMENT '蜡块',
  `slide_type` varchar(32) NOT NULL COMMENT 'HE/IHC/特殊染色/细胞涂片/冰冻',
  `stainer_run` varchar(64) NULL COMMENT '染色批次',
  `reagent_lot` varchar(64) NULL COMMENT '试剂批号',
  `quality_grade` varchar(16) NULL COMMENT '优良/合格/不合格',
  `scan_status` varchar(32) NOT NULL COMMENT '未扫描/已扫描/失败',
  PRIMARY KEY (`id`),
  KEY `idx_slide_block_id` (`block_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='玻片表';

-- wsi 数字切片表
CREATE TABLE IF NOT EXISTS `wsi` (
  `id` bigint NOT NULL COMMENT '切片 ID',
  `slide_id` bigint NOT NULL COMMENT '玻片',
  `sop_uid` varchar(128) NOT NULL COMMENT 'DICOM UID',
  `total_pixel_matrix` varchar(32) NULL COMMENT '总像素矩阵',
  `pyramid_levels` int NULL COMMENT '金字塔层级',
  `mpp` decimal(10,4) NULL COMMENT '微米每像素',
  `magnification` varchar(16) NULL COMMENT '标称倍率 20×/40×',
  `archive_uri` varchar(256) NOT NULL COMMENT '对象存储地址',
  `scan_at` datetime NULL COMMENT '扫描完成时间',
  `scan_status` varchar(32) NOT NULL COMMENT '扫描状态',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_wsi_0` (`sop_uid`),
  KEY `idx_wsi_slide_id` (`slide_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='数字切片表';

-- scan_task 扫描任务表
CREATE TABLE IF NOT EXISTS `scan_task` (
  `id` bigint NOT NULL COMMENT '任务 ID',
  `device_id` varchar(64) NOT NULL COMMENT '扫描仪编号',
  `slide_id` bigint NULL COMMENT '玻片',
  `status` varchar(32) NOT NULL COMMENT '排队/扫描中/完成/失败',
  `quality_check` varchar(256) NULL COMMENT '质量校验结果',
  `retry_count` int NOT NULL COMMENT '失败重试次数',
  `started_at` datetime NULL COMMENT '开始时间',
  PRIMARY KEY (`id`),
  KEY `idx_scan_task_slide_id` (`slide_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='扫描任务表';

-- consultation 会诊表
CREATE TABLE IF NOT EXISTS `consultation` (
  `id` bigint NOT NULL COMMENT '会诊 ID',
  `case_id` bigint NOT NULL COMMENT '病例',
  `application_id` bigint NULL COMMENT '申请',
  `type` tinyint NOT NULL COMMENT '1 即时 2 预约',
  `channel` tinyint NOT NULL COMMENT '1 常规 2 加急 3 冰冻',
  `status` varchar(32) NOT NULL COMMENT '待接单/会诊中/已结束/已归档',
  `host_id` bigint NULL COMMENT '主持人',
  `scheduled_at` datetime NULL COMMENT '预约时间',
  `started_at` datetime NULL COMMENT '开始时间',
  `ended_at` datetime NULL COMMENT '结束时间',
  PRIMARY KEY (`id`),
  KEY `idx_consultation_case_id` (`case_id`),
  KEY `idx_consultation_application_id` (`application_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='会诊表';

-- consult_participant 参会表
CREATE TABLE IF NOT EXISTS `consult_participant` (
  `id` bigint NOT NULL COMMENT 'ID',
  `consultation_id` bigint NOT NULL COMMENT '会诊',
  `expert_id` bigint NOT NULL COMMENT '专家',
  `role` tinyint NOT NULL COMMENT '1 主持人 2 参会专家',
  `accept_status` varchar(32) NOT NULL COMMENT '待接受/已接受/已拒绝',
  `joined_at` datetime NULL COMMENT '加入时间',
  PRIMARY KEY (`id`),
  KEY `idx_consult_participant_consultation_id` (`consultation_id`),
  KEY `idx_consult_participant_expert_id` (`expert_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='参会表';

-- room_state 会诊室视图状态表
CREATE TABLE IF NOT EXISTS `room_state` (
  `consultation_id` bigint NOT NULL COMMENT '会诊',
  `current_slide_id` bigint NULL COMMENT '当前切片',
  `center_x` decimal(10,2) NULL COMMENT '视图中心 X',
  `center_y` decimal(10,2) NULL COMMENT '视图中心 Y',
  `zoom` varchar(16) NULL COMMENT '缩放倍率',
  `rotation` decimal(10,2) NULL COMMENT '旋转角度',
  `controller_id` bigint NULL COMMENT '当前主控专家',
  `version` bigint NOT NULL COMMENT '递增状态序号（丢弃过期消息）',
  `updated_at` datetime NOT NULL COMMENT '更新时间',
  PRIMARY KEY (`consultation_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='会诊室视图状态表';

-- annotation 标注表
CREATE TABLE IF NOT EXISTS `annotation` (
  `id` bigint NOT NULL COMMENT '标注 ID',
  `consultation_id` bigint NOT NULL COMMENT '会诊',
  `slide_id` bigint NULL COMMENT '切片',
  `expert_id` bigint NOT NULL COMMENT '创建人',
  `x` int NOT NULL COMMENT '坐标 X',
  `y` int NOT NULL COMMENT '坐标 Y',
  `radius` int NULL COMMENT 'ROI 半径',
  `text` varchar(256) NULL COMMENT '标注文字',
  `created_at` datetime NOT NULL COMMENT '时间',
  PRIMARY KEY (`id`),
  KEY `idx_annotation_consultation_id` (`consultation_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='标注表';

-- measure 测量表
CREATE TABLE IF NOT EXISTS `measure` (
  `id` bigint NOT NULL COMMENT 'ID',
  `consultation_id` bigint NOT NULL COMMENT '会诊',
  `x1` int NOT NULL COMMENT '起点 X',
  `y1` int NOT NULL COMMENT '起点 Y',
  `x2` int NOT NULL COMMENT '终点 X',
  `y2` int NOT NULL COMMENT '终点 Y',
  `length_um` decimal(10,2) NULL COMMENT '长度（μm）',
  `expert_id` bigint NOT NULL COMMENT '测量人',
  PRIMARY KEY (`id`),
  KEY `idx_measure_consultation_id` (`consultation_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='测量表';

-- consult_message 讨论消息表
CREATE TABLE IF NOT EXISTS `consult_message` (
  `id` bigint NOT NULL COMMENT 'ID',
  `consultation_id` bigint NOT NULL COMMENT '会诊',
  `sender_id` bigint NOT NULL COMMENT '发送人',
  `content` text NOT NULL COMMENT '消息/转写文本',
  `type` tinyint NOT NULL COMMENT '1 文字 2 语音转写',
  `created_at` datetime NOT NULL COMMENT '时间',
  PRIMARY KEY (`id`),
  KEY `idx_consult_message_consultation_id` (`consultation_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='讨论消息表';

-- expert_opinion 专家意见表
CREATE TABLE IF NOT EXISTS `expert_opinion` (
  `id` bigint NOT NULL COMMENT 'ID',
  `consultation_id` bigint NOT NULL COMMENT '会诊',
  `expert_id` bigint NOT NULL COMMENT '专家',
  `microscopic` text NULL COMMENT '镜下所见',
  `diagnosis` text NOT NULL COMMENT '诊断意见',
  `ihc` text NULL COMMENT '免疫组化',
  `suggestion` text NULL COMMENT '建议',
  `is_quoted` tinyint NOT NULL COMMENT '是否被主持人引用',
  `submitted_at` datetime NOT NULL COMMENT '提交时间',
  PRIMARY KEY (`id`),
  KEY `idx_expert_opinion_consultation_id` (`consultation_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='专家意见表';

-- report 报告表
CREATE TABLE IF NOT EXISTS `report` (
  `report_id` bigint NOT NULL COMMENT '报告 ID',
  `version` int NOT NULL COMMENT '版本号',
  `consultation_id` bigint NOT NULL COMMENT '会诊',
  `status` varchar(32) NOT NULL COMMENT '草稿/初审/终审/已发布/已修订/已召回',
  `conclusion` text NOT NULL COMMENT '诊断结论（必填）',
  `conclusion_code` varchar(64) NULL COMMENT 'SNOMED / ICD-O-3 编码',
  `ihc_molecular` text NULL COMMENT 'IHC 与分子结果',
  `signed_by` bigint NULL COMMENT '签发医师',
  `reviewed_by` bigint NULL COMMENT '审核医师',
  `presented_form` varchar(256) NULL COMMENT 'PDF 报告地址',
  `tat_hours` decimal(10,2) NULL COMMENT '周转小时数',
  `issued_at` datetime NULL COMMENT '签发时间',
  PRIMARY KEY (`report_id`, `version`),
  UNIQUE KEY `uk_report_0` (`report_id`),
  UNIQUE KEY `uk_report_1` (`version`),
  KEY `idx_report_consultation_id` (`consultation_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='报告表';

-- report_revision 报告修订表
CREATE TABLE IF NOT EXISTS `report_revision` (
  `id` bigint NOT NULL COMMENT 'ID',
  `report_id` bigint NOT NULL COMMENT '报告 ID',
  `from_version` int NOT NULL COMMENT '原版本',
  `to_version` int NOT NULL COMMENT '新版本',
  `reason` varchar(256) NOT NULL COMMENT '修订原因',
  `operator_id` bigint NOT NULL COMMENT '操作人',
  `created_at` datetime NOT NULL COMMENT '时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='报告修订表';

-- report_template 报告模板表
CREATE TABLE IF NOT EXISTS `report_template` (
  `id` bigint NOT NULL COMMENT 'ID',
  `name` varchar(64) NOT NULL COMMENT '模板名称',
  `specialty` varchar(64) NULL COMMENT '适用科目',
  `fields_json` json NOT NULL COMMENT '字段配置（字段、顺序、必填）',
  `status` tinyint NOT NULL COMMENT '启用状态',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='报告模板表';

-- digital_signature 电子签名表
CREATE TABLE IF NOT EXISTS `digital_signature` (
  `id` bigint NOT NULL COMMENT 'ID',
  `report_id` bigint NOT NULL COMMENT '报告',
  `version` int NOT NULL COMMENT '版本',
  `signer_id` bigint NOT NULL COMMENT '签名人',
  `certificate` varchar(256) NOT NULL COMMENT '签名证书',
  `timestamp` datetime NOT NULL COMMENT '签名时间戳',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='电子签名表';

-- qc_metric 质控指标表
CREATE TABLE IF NOT EXISTS `qc_metric` (
  `id` bigint NOT NULL COMMENT 'ID',
  `code` varchar(32) NOT NULL COMMENT '指标编码（PATH-06 等）',
  `name` varchar(128) NOT NULL COMMENT '指标名称',
  `formula` varchar(256) NOT NULL COMMENT '计算公式',
  `threshold` varchar(64) NULL COMMENT '阈值（如 30 分钟）',
  `category` tinyint NOT NULL COMMENT '1 时效 2 合格率 3 一致性 4 资源',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_qc_metric_0` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='质控指标表';

-- qc_record 质控记录表
CREATE TABLE IF NOT EXISTS `qc_record` (
  `id` bigint NOT NULL COMMENT 'ID',
  `metric_code` varchar(32) NOT NULL COMMENT '指标',
  `period` varchar(16) NOT NULL COMMENT '统计周期',
  `numerator` decimal(12,2) NOT NULL COMMENT '分子',
  `denominator` decimal(12,2) NOT NULL COMMENT '分母',
  `result` decimal(10,4) NOT NULL COMMENT '结果',
  `alert_level` tinyint NULL COMMENT '预警级别',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='质控记录表';

-- audit_log 审计日志表
CREATE TABLE IF NOT EXISTS `audit_log` (
  `id` bigint NOT NULL COMMENT 'ID',
  `actor` varchar(64) NOT NULL COMMENT '操作人',
  `action` varchar(64) NOT NULL COMMENT '操作类型',
  `object` varchar(128) NOT NULL COMMENT '对象',
  `field` varchar(64) NULL COMMENT '变更字段',
  `before_value` varchar(256) NULL COMMENT '前值',
  `after_value` varchar(256) NULL COMMENT '后值',
  `ip` varchar(32) NULL COMMENT 'IP',
  `created_at` datetime NOT NULL COMMENT '时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='审计日志表';

-- consent_record 知情同意表
CREATE TABLE IF NOT EXISTS `consent_record` (
  `id` bigint NOT NULL COMMENT 'ID',
  `patient_ref` varchar(64) NOT NULL COMMENT '患者',
  `scope` varchar(128) NOT NULL COMMENT '授权范围',
  `valid_until` datetime NULL COMMENT '有效期',
  `created_at` datetime NOT NULL COMMENT '时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='知情同意表';

-- data_access_log 数据访问日志表
CREATE TABLE IF NOT EXISTS `data_access_log` (
  `id` bigint NOT NULL COMMENT 'ID',
  `user_id` bigint NOT NULL COMMENT '访问人',
  `object_type` varchar(32) NOT NULL COMMENT '对象类型（切片/报告）',
  `object_id` varchar(64) NOT NULL COMMENT '对象 ID',
  `action` varchar(32) NOT NULL COMMENT '查看/下载/分享',
  `created_at` datetime NOT NULL COMMENT '时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='数据访问日志表';

-- notification 通知表
CREATE TABLE IF NOT EXISTS `notification` (
  `id` bigint NOT NULL COMMENT 'ID',
  `receiver_id` bigint NOT NULL COMMENT '接收人',
  `type` varchar(32) NOT NULL COMMENT '申请受理/派单/报告/超时',
  `title` varchar(128) NOT NULL COMMENT '标题',
  `content` text NULL COMMENT '内容',
  `target` varchar(128) NULL COMMENT '跳转目标',
  `is_read` tinyint NOT NULL COMMENT '已读',
  `created_at` datetime NOT NULL COMMENT '时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='通知表';

-- if_message_log 接口报文流水表
CREATE TABLE IF NOT EXISTS `if_message_log` (
  `id` bigint NOT NULL COMMENT 'ID',
  `direction` varchar(16) NOT NULL COMMENT '入/出',
  `protocol` varchar(32) NOT NULL COMMENT 'HL7/DICOM/JSON',
  `endpoint` varchar(128) NOT NULL COMMENT '接口',
  `payload` text NULL COMMENT '报文摘要',
  `status` varchar(32) NOT NULL COMMENT '成功/失败',
  `retry_count` int NOT NULL COMMENT '重试次数',
  `created_at` datetime NOT NULL COMMENT '时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='接口报文流水表';

-- billing_record 计费记录表
CREATE TABLE IF NOT EXISTS `billing_record` (
  `id` bigint NOT NULL COMMENT 'ID',
  `application_id` bigint NOT NULL COMMENT '申请',
  `consult_type` tinyint NOT NULL COMMENT '会诊类型',
  `expert_level` varchar(32) NULL COMMENT '专家级别',
  `count` int NOT NULL COMMENT '次数',
  `amount` decimal(12,2) NULL COMMENT '金额',
  `settled_at` datetime NULL COMMENT '对账时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='计费记录表';

-- archive_batch 归档批次表
CREATE TABLE IF NOT EXISTS `archive_batch` (
  `id` bigint NOT NULL COMMENT 'ID',
  `batch_no` varchar(64) NOT NULL COMMENT '批次号',
  `scope` varchar(128) NOT NULL COMMENT '起止病理号',
  `entity_type` varchar(64) NOT NULL COMMENT '蜡块/玻片/WSI/涂片',
  `count` int NOT NULL COMMENT '数量',
  `location` varchar(128) NOT NULL COMMENT '保管位置',
  `archived_at` datetime NOT NULL COMMENT '归档时间',
  `retention_years` int NOT NULL COMMENT '保留年限（15/1/0.04）',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_archive_batch_0` (`batch_no`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='归档批次表';

-- loan_record 玻片借还表
CREATE TABLE IF NOT EXISTS `loan_record` (
  `id` bigint NOT NULL COMMENT 'ID',
  `loan_no` varchar(64) NOT NULL COMMENT '借出单号',
  `slide_ids` varchar(256) NOT NULL COMMENT '玻片号列表',
  `borrower` varchar(64) NOT NULL COMMENT '借用人',
  `purpose` varchar(64) NULL COMMENT '用途',
  `loan_at` datetime NOT NULL COMMENT '借出时间',
  `due_at` datetime NOT NULL COMMENT '应还时间',
  `return_at` datetime NULL COMMENT '归还时间',
  `status` varchar(32) NOT NULL COMMENT '在借/超期/已还',
  `diff_note` varchar(256) NULL COMMENT '差异说明',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='玻片借还表';

-- dict_item 通用字典表
CREATE TABLE IF NOT EXISTS `dict_item` (
  `id` bigint NOT NULL COMMENT 'ID',
  `dict_type` varchar(32) NOT NULL COMMENT '字典类型',
  `code` varchar(32) NOT NULL COMMENT '编码',
  `label` varchar(64) NOT NULL COMMENT '显示名',
  `sort` int NULL COMMENT '排序',
  `status` tinyint NOT NULL COMMENT '启用',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='通用字典表';

-- specialty_dict 擅长科目字典表
CREATE TABLE IF NOT EXISTS `specialty_dict` (
  `id` bigint NOT NULL COMMENT 'ID',
  `code` varchar(32) NOT NULL COMMENT '科目编码',
  `name` varchar(64) NOT NULL COMMENT '科目名称（乳腺病理等）',
  `sort` int NULL COMMENT '排序',
  `status` tinyint NOT NULL COMMENT '启用',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_specialty_dict_0` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='擅长科目字典表';

-- stain_dict 染色类型字典表
CREATE TABLE IF NOT EXISTS `stain_dict` (
  `id` bigint NOT NULL COMMENT 'ID',
  `code` varchar(32) NOT NULL COMMENT '编码',
  `name` varchar(64) NOT NULL COMMENT 'HE/IHC/特染/冰冻',
  `status` tinyint NOT NULL COMMENT '启用',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_stain_dict_0` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='染色类型字典表';

-- ============================================================
-- 与底座冲突的表：改用下列映射，不执行 CREATE TABLE
-- ============================================================
-- sys_user: 复用 RuoYi sys_user（user_name=account, dept_id→institution_id 由新增列承载）
-- sys_role: 复用 RuoYi sys_role
-- sys_permission: 复用 RuoYi sys_menu（菜单/按钮/数据权限）
-- user_role: 复用 RuoYi sys_user_role

-- 底座 sys_user 扩展列（承载设计文档的 institution_id / role_type / license_no）
-- MySQL 8.0 不支持 ADD COLUMN IF NOT EXISTS，用 information_schema 判断后动态执行，可重复运行
DROP PROCEDURE IF EXISTS `sp_extend_sys_user`;
DELIMITER $$
CREATE PROCEDURE `sp_extend_sys_user`()
BEGIN
  IF NOT EXISTS (SELECT 1 FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='sys_user' AND COLUMN_NAME='institution_id') THEN
    SET @ddl = 'ALTER TABLE `sys_user` ADD COLUMN `institution_id` bigint NULL COMMENT ''所属机构'' AFTER `dept_id`';
    PREPARE stmt FROM @ddl; EXECUTE stmt; DEALLOCATE PREPARE stmt;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='sys_user' AND COLUMN_NAME='role_type') THEN
    SET @ddl = 'ALTER TABLE `sys_user` ADD COLUMN `role_type` tinyint NULL COMMENT ''1管理员 2基层医生技师 3专家 4平台专员 5平台管理员'' AFTER `institution_id`';
    PREPARE stmt FROM @ddl; EXECUTE stmt; DEALLOCATE PREPARE stmt;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='sys_user' AND COLUMN_NAME='license_no') THEN
    SET @ddl = 'ALTER TABLE `sys_user` ADD COLUMN `license_no` varchar(64) NULL COMMENT ''执业证书号'' AFTER `role_type`';
    PREPARE stmt FROM @ddl; EXECUTE stmt; DEALLOCATE PREPARE stmt;
  END IF;
END$$
DELIMITER ;
CALL `sp_extend_sys_user`();
DROP PROCEDURE IF EXISTS `sp_extend_sys_user`;

-- 生成统计：业务表 37 张，映射复用 4 张，合计 41 张
