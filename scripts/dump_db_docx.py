# -*- coding: utf-8 -*-
"""把数据库设计文档完整导出到 txt（UTF-8），避免终端中文乱码。"""
from docx import Document
from pathlib import Path

base = Path(r"C:\Users\sheep\Desktop\Telepathology Platform")
src = base / "docs" / "远程病理会诊平台_数据库设计说明.docx"
out = base / "docs" / "数据库设计说明_全文.txt"

d = Document(str(src))
lines = []
lines.append(f"段落数={len(d.paragraphs)} 表格数={len(d.tables)}")
lines.append("")
lines.append("========== 段落 ==========")
for i, para in enumerate(d.paragraphs):
    t = para.text.strip()
    if t:
        style = para.style.name if para.style else ""
        lines.append(f"[P{i}][{style}] {t}")

lines.append("")
lines.append("========== 表格 ==========")
for ti, tbl in enumerate(d.tables):
    lines.append(f"\n--- 表 {ti}: {len(tbl.rows)}行 x {len(tbl.columns)}列 ---")
    for ri, row in enumerate(tbl.rows):
        cells = [c.text.strip().replace("\n", " / ") for c in row.cells]
        lines.append(f"  R{ri}: " + " | ".join(cells))

out.write_text("\n".join(lines), encoding="utf-8")
print(f"written {out} ({len(lines)} lines)")
