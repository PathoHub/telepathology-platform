-- 远程病理会诊平台：单壳单登录的菜单树 + 角色授权
-- 幂等设计：可重复执行。工作区 / 管理区在同一棵菜单树里按角色可见。
-- 组件路径对应 plus-ui/src/views/pathology/<key>/index.vue
-- 两个还没有 Vue 组件的页面（apply/upload）暂以内链方式指向原型，后续补齐组件后改成 C 类型。

SET NAMES utf8mb4;

-- 1) 两个一级目录：工作区、管理区
INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query_param, is_frame, is_cache, menu_type, visible, status, perms, icon, create_dept, create_by, create_time, remark)
SELECT 1761500000000000001, '工作区', 0, 1, 'pathology', 'Layout', '', 'N', 'Y', 'M', '0', '0', '', 'dashboard', NULL, 1, NOW(), '远程病理会诊平台-工作区目录'
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE menu_id = 1761500000000000001);

INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query_param, is_frame, is_cache, menu_type, visible, status, perms, icon, create_dept, create_by, create_time, remark)
SELECT 1761500000000000002, '管理区', 0, 2, 'manage', 'Layout', '', 'N', 'Y', 'M', '0', '0', '', 'system', NULL, 1, NOW(), '远程病理会诊平台-管理区目录'
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE menu_id = 1761500000000000002);

-- 2) 工作区菜单（菜单ID 17615000000000001xx）
INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query_param, is_frame, is_cache, menu_type, visible, status, perms, icon, remark)
SELECT 1761500000000000101, '工作台', 1761500000000000001, 1, 'workbench', 'pathology/workbench/index', '', 'N', 'Y', 'C', '0', '0', 'pathology:workbench:list', 'dashboard', '工作台-待我会诊' WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE menu_id = 1761500000000000101);
INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query_param, is_frame, is_cache, menu_type, visible, status, perms, icon, remark)
SELECT 1761500000000000102, '病例', 1761500000000000001, 2, 'case', 'pathology/case/index', '', 'N', 'Y', 'C', '0', '0', 'pathology:case:list', 'form', '病例档案' WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE menu_id = 1761500000000000102);
INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query_param, is_frame, is_cache, menu_type, visible, status, perms, icon, remark)
SELECT 1761500000000000103, '标本', 1761500000000000001, 3, 'specimen', 'pathology/specimen/index', '', 'N', 'Y', 'C', '0', '0', 'pathology:specimen:list', 'table', '标本管理' WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE menu_id = 1761500000000000103);
INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query_param, is_frame, is_cache, menu_type, visible, status, perms, icon, remark)
SELECT 1761500000000000104, '会诊室', 1761500000000000001, 4, 'consult', 'pathology/consult/index', '', 'N', 'Y', 'C', '0', '0', 'pathology:consult:list', 'peoples', '在线会诊室' WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE menu_id = 1761500000000000104);
INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query_param, is_frame, is_cache, menu_type, visible, status, perms, icon, remark)
SELECT 1761500000000000105, '申请会诊', 1761500000000000001, 5, 'apply', 'pathology/apply/index', '', 'N', 'Y', 'C', '0', '0', 'pathology:apply:list', 'clipboard', '会诊申请' WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE menu_id = 1761500000000000105);
INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query_param, is_frame, is_cache, menu_type, visible, status, perms, icon, remark)
SELECT 1761500000000000106, '报告', 1761500000000000001, 6, 'report', 'pathology/report/index', '', 'N', 'Y', 'C', '0', '0', 'pathology:report:list', 'education', '诊断报告' WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE menu_id = 1761500000000000106);
INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query_param, is_frame, is_cache, menu_type, visible, status, perms, icon, remark)
SELECT 1761500000000000107, '上传切片', 1761500000000000001, 7, 'upload', 'pathology/upload/index', '', 'N', 'Y', 'C', '0', '0', 'pathology:upload:list', 'upload', 'WSI 切片上传' WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE menu_id = 1761500000000000107);

-- 3) 管理区菜单（菜单ID 17615000000000002xx）
INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query_param, is_frame, is_cache, menu_type, visible, status, perms, icon, remark)
SELECT 1761500000000000201, '派单台', 1761500000000000002, 1, 'dispatch', 'pathology/dispatch/index', '', 'N', 'Y', 'C', '0', '0', 'pathology:dispatch:list', 'form', '会诊派单' WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE menu_id = 1761500000000000201);
INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query_param, is_frame, is_cache, menu_type, visible, status, perms, icon, remark)
SELECT 1761500000000000202, '专家库', 1761500000000000002, 2, 'experts', 'pathology/experts/index', '', 'N', 'Y', 'C', '0', '0', 'pathology:experts:list', 'peoples', '专家档案管理' WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE menu_id = 1761500000000000202);
INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query_param, is_frame, is_cache, menu_type, visible, status, perms, icon, remark)
SELECT 1761500000000000203, '质控指标', 1761500000000000002, 3, 'qc', 'pathology/qc/index', '', 'N', 'Y', 'C', '0', '0', 'pathology:qc:list', 'chart', 'PATH 质控指标' WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE menu_id = 1761500000000000203);
INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query_param, is_frame, is_cache, menu_type, visible, status, perms, icon, remark)
SELECT 1761500000000000204, '借还片', 1761500000000000002, 4, 'archive', 'pathology/archive/index', '', 'N', 'Y', 'C', '0', '0', 'pathology:archive:list', 'clipboard', '切片借还登记' WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE menu_id = 1761500000000000204);
INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query_param, is_frame, is_cache, menu_type, visible, status, perms, icon, remark)
SELECT 1761500000000000205, '接口日志', 1761500000000000002, 5, 'logs', 'pathology/logs/index', '', 'N', 'Y', 'C', '0', '0', 'pathology:logs:list', 'monitor', '院内接口日志' WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE menu_id = 1761500000000000205);
INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query_param, is_frame, is_cache, menu_type, visible, status, perms, icon, remark)
SELECT 1761500000000000206, '管理中心', 1761500000000000002, 6, 'admin', 'pathology/admin/index', '', 'N', 'Y', 'C', '0', '0', 'pathology:admin:list', 'system', '平台配置' WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE menu_id = 1761500000000000206);

-- 4) 授权给 superadmin 角色（超管通配所有菜单，这里显式写入保证菜单可见）
INSERT INTO sys_role_menu (role_id, menu_id)
SELECT 1761300000000000001, m.menu_id FROM sys_menu m
WHERE m.menu_id BETWEEN 1761500000000000001 AND 1761500000000000999
  AND NOT EXISTS (SELECT 1 FROM sys_role_menu rm WHERE rm.role_id = 1761300000000000001 AND rm.menu_id = m.menu_id);
