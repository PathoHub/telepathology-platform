# -*- coding: utf-8 -*-
"""从《远程病理会诊平台_数据库设计说明.docx》生成可执行的建表 SQL。

设计文档 41 张表，其中 4 张与 RuoYi-Vue-Plus 底座自带表冲突：
  sys_user / sys_role / sys_permission / user_role
这些表不重复创建，改为输出映射说明与所需扩展列（ALTER）。
其余 37 张表生成 CREATE TABLE，追加到 sql/init/05_pathology_business.sql。
"""
from docx import Document
from pathlib import Path
import re

BASE = Path(r"C:\Users\sheep\Desktop\Telepathology Platform")
DOCX = BASE / "docs" / "远程病理会诊平台_数据库设计说明.docx"
OUT = BASE / "sql" / "init" / "05_pathology_business.sql"

# 与底座冲突，不建表，只做映射
CONFLICT = {
    "sys_user": "复用 RuoYi sys_user（user_name=account, dept_id→institution_id 由新增列承载）",
    "sys_role": "复用 RuoYi sys_role",
    "sys_permission": "复用 RuoYi sys_menu（菜单/按钮/数据权限）",
    "user_role": "复用 RuoYi sys_user_role",
}
# 复合唯一约束覆盖（文档文字说明优先于字段表标记）
UNIQUE_OVERRIDE = {
    "expert_quota": ["expert_id", "stat_date"],
    "report": ["report_id", "version"],
}
# 非业务表：建设优先级说明表，不建库
EXCLUDE = {"phase_table"}

doc = Document(str(DOCX))

# 顺序扫描：Heading 3 表名 -> 紧跟的第一个表格
tables = iter(doc.tables)
blocks = []
for para in doc.paragraphs:
    text = para.text.strip()
    if not text:
        continue
    style = para.style.name if para.style else ""
    if style.startswith("Heading") and re.match(r"^[a-z][a-z0-9_]+", text):
        name = text.split()[0]
        try:
            tbl = next(tables)
        except StopIteration:
            break
        blocks.append((name, text, tbl))


def coldef(row):
    cells = [c.text.strip() for c in row.cells]
    if len(cells) < 5:
        return None
    name, typ, nullable, key, note = cells[:5]
    if not name or name.lower() in ("字段名", "阶段"):
        return None
    return {
        "name": name,
        "type": typ,
        "null": "NULL" if "是" in nullable else "NOT NULL",
        "key": key,
        "note": note.replace("\n", " "),
    }


def sql_escape(s):
    return s.replace("'", "''")


out = []
out.append("-- ============================================================")
out.append("-- 远程病理会诊平台 · 业务表 DDL（由数据库设计说明 V1.0 自动生成）")
out.append("-- 前置：01~04 为 RuoYi-Vue-Plus 底座表（82 张），本文件追加业务表")
out.append("-- 冲突处理：sys_user / sys_role / sys_permission / user_role 复用底座，不重复建表")
out.append("-- 生成脚本：scripts/gen_ddl.py   请勿直接在库上手改，改文档后重新生成")
out.append("-- ============================================================")
out.append("SET NAMES utf8mb4;")
out.append("")

created = []
skipped = []
for name, caption, tbl in blocks:
    cols = [c for r in tbl.rows[1:] if (c := coldef(r))]
    if not cols:
        continue
    if name in EXCLUDE:
        continue
    if name in CONFLICT:
        skipped.append((name, caption))
        continue

    pk = [c["name"] for c in cols if "PK" in c["key"]]
    uq = [c["name"] for c in cols if "UK" in c["key"]]
    if name in UNIQUE_OVERRIDE:
        uq = UNIQUE_OVERRIDE[name]

    lines = []
    for c in cols:
        line = f"  `{c['name']}` {c['type']} {c['null']}"
        if c["note"]:
            line += f" COMMENT '{sql_escape(c['note'])}'"
        lines.append(line)
    if pk:
        lines.append("  PRIMARY KEY (" + ", ".join(f"`{x}`" for x in pk) + ")")
    for i, u in enumerate(uq):
        lines.append(f"  UNIQUE KEY `uk_{name}_{i}` (`{u}`)")
    for c in cols:
        if "FK" in c["key"] and c["name"] not in pk:
            lines.append(f"  KEY `idx_{name}_{c['name']}` (`{c['name']}`)")

    comment = caption[len(name):].strip() or name
    out.append(f"-- {caption}")
    out.append(f"CREATE TABLE IF NOT EXISTS `{name}` (")
    out.append(",\n".join(lines))
    out.append(f") ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='{sql_escape(comment)}';")
    out.append("")
    created.append(name)

out.append("-- ============================================================")
out.append("-- 与底座冲突的表：改用下列映射，不执行 CREATE TABLE")
out.append("-- ============================================================")
for name, caption in skipped:
    out.append(f"-- {name}: {CONFLICT[name]}")
out.append("")
out.append("-- 底座 sys_user 扩展列（承载设计文档的 institution_id / role_type / license_no）")
out.append("-- MySQL 8.0 不支持 ADD COLUMN IF NOT EXISTS，用 information_schema 判断后动态执行，可重复运行")
out.append("DROP PROCEDURE IF EXISTS `sp_extend_sys_user`;")
out.append("DELIMITER $$")
out.append("CREATE PROCEDURE `sp_extend_sys_user`()")
out.append("BEGIN")
for col, typ, note, after in [
    ("institution_id", "bigint NULL", "所属机构", "dept_id"),
    ("role_type", "tinyint NULL", "1管理员 2基层医生技师 3专家 4平台专员 5平台管理员", "institution_id"),
    ("license_no", "varchar(64) NULL", "执业证书号", "role_type"),
]:
    out.append(f"  IF NOT EXISTS (SELECT 1 FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='sys_user' AND COLUMN_NAME='{col}') THEN")
    out.append(f"    SET @ddl = 'ALTER TABLE `sys_user` ADD COLUMN `{col}` {typ} COMMENT ''{note}'' AFTER `{after}`';")
    out.append("    PREPARE stmt FROM @ddl; EXECUTE stmt; DEALLOCATE PREPARE stmt;")
    out.append("  END IF;")
out.append("END$$")
out.append("DELIMITER ;")
out.append("CALL `sp_extend_sys_user`();")
out.append("DROP PROCEDURE IF EXISTS `sp_extend_sys_user`;")
out.append("")
out.append(f"-- 生成统计：业务表 {len(created)} 张，映射复用 {len(skipped)} 张，合计 {len(created)+len(skipped)} 张")
out.append("")

OUT.write_text("\n".join(out), encoding="utf-8")
print(f"written {OUT}")
print("created:", len(created), "skipped:", len(skipped))
print("tables:", ", ".join(created))
