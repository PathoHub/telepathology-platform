"""Extract the prototype's full CSS into a scoped SCSS file for the Vue shell.

Global tokens (variables, resets) stay at top level; every component rule is nested
under `.tp-scope` so it cannot collide with plus-ui's own layout classes.
Every Vue view root must carry `class="tp-scope"`.
"""
import re
from pathlib import Path

root = Path(__file__).resolve().parent.parent
src = (root / "index.html").read_text(encoding="utf-8")
css = re.search(r"<style>(.*?)</style>", src, re.S).group(1)
css = css.replace("云镜", "远程病理会诊平台")

marker = "/* ===== 顶栏 / 标签栏 ===== */"
pos = css.index(marker)
head, body = css[:pos], css[pos:]

out = head + "\n/* 原型组件样式：仅在 .tp-scope 内生效，避免与 plus-ui 布局冲突 */\n.tp-scope{\n" + body + "\n}\n"

# 每个业务视图的根元素同时带 tp-scope 与 view：需要顶层选择器约束宽度，
# 否则被上面 .tp-scope{ .view{...} } 的后代规则覆盖，导致大屏全屏铺开不居中。
out += """
/* ===== 根视图自身 ===== */
.tp-scope.view{
  display:block;
  width:100%;
  max-width:1480px;
  margin:0 auto;
  padding:20px 24px 32px;
}
.tp-scope.view .grid{grid-template-columns:repeat(auto-fill,minmax(258px,1fr))}
.tp-scope.view .wb-grid{grid-template-columns:minmax(0,1fr) 300px}
@media (max-width:1180px){
  .tp-scope.view .wb-grid{grid-template-columns:1fr}
}
"""

dest = root / "plus-ui/src/views/pathology/styles/prototype.scss"
dest.parent.mkdir(parents=True, exist_ok=True)
dest.write_text(out, encoding="utf-8")
print("wrote", dest.relative_to(root), len(out), "chars")
