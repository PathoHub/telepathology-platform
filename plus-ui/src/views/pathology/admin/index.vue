<template>
  <div class="tp-scope view on">
  <div class="page-head">
      <h1>管理中心</h1>
      <div class="desc">按项切换查看：会诊规则、机构账号、专家亚专科、审计与 AI 用量</div>
      <div class="spacer"></div>
      <div class="adm-pick">
        <span>管理项</span>
        <div class="wrap">
          <select id="adminPick" aria-label="管理项">
            <option value="rules">会诊规则</option>
            <option value="org">机构与账号</option>
            <option value="experts">专家与亚专科</option>
            <option value="audit">审计与留痕</option>
            <option value="ai">AI 能力与用量</option>
          </select>
        </div>
      </div>
      <span class="mini-note">当前身份：平台管理员</span>
    </div>

    <div class="stats">
      <div class="card stat"><span class="lab">接入医院</span><span class="num a">12<small>家</small></span></div>
      <div class="card stat"><span class="lab">在册专家</span><span class="num b">46<small>人</small></span></div>
      <div class="card stat"><span class="lab">待审资质</span><span class="num c">3<small>人</small></span></div>
      <div class="card stat"><span class="lab">今日会诊</span><span class="num d">9<small>例</small></span></div>
    </div>

    <div class="admin-grid">
      <div class="card panel on" data-mod="rules">
        <h4>会诊规则 <span class="mini-note" style="font-weight:400">改这条规则会影响所有新申请</span></h4>
        <div class="road-row"><span class="rl">每位专家每日接诊上限</span><div class="seg" id="capSeg"><button class="on">5 例</button><button>3 例</button></div></div>
        <div class="road-row"><span class="rl">自动分配权重</span><span class="rv">亚专科 60% · 在线 25% · 当日已接量 15%</span></div>
        <div class="road-row"><span class="rl">满额处理</span><span class="rv">自动退出可分配池；指定满额专家时拒绝提交</span></div>
        <div class="road-row"><span class="rl">接单超时升级</span><span class="rv">30 分钟未接单 → 通知处置专员 → 回队列</span></div>
        <div class="road-row"><span class="rl">跨亚专科改派</span><span class="rv">仅处置专员可操作，须填写原因并留痕</span></div>
        <p class="set-note">上限 3 例还是 5 例尚待院方确认，两档都保留在配置项里。</p>
      </div>

      <div class="card panel" data-mod="org">
        <h4>机构与账号 <span class="mini-note" style="font-weight:400">一院一名管理员，账号绑定执业信息</span></h4>
        <table class="slides-tbl">
          <thead><tr><th>医院</th><th>管理员</th><th>在办会诊</th><th>状态</th><th style="text-align:right">操作</th></tr></thead>
          <tbody>
            <tr><td><b>云溪县人民医院</b></td><td>王建国</td><td>3</td><td><span class="pill live">已启用</span></td><td style="text-align:right"><button class="btn sm ghost">配置</button></td></tr>
            <tr><td><b>青川县人民医院</b></td><td>周敏</td><td>2</td><td><span class="pill live">已启用</span></td><td style="text-align:right"><button class="btn sm ghost">配置</button></td></tr>
            <tr><td><b>宁河县人民医院</b></td><td>孙倩</td><td>1</td><td><span class="pill live">已启用</span></td><td style="text-align:right"><button class="btn sm ghost">配置</button></td></tr>
            <tr><td><b>临江县中医院</b></td><td class="muted">未指定</td><td>0</td><td><span class="pill wait">待开通</span></td><td style="text-align:right"><button class="btn sm">指定管理员</button></td></tr>
          </tbody>
        </table>
      </div>

      <div class="card panel" data-mod="experts">
        <h4>专家与亚专科 <span class="mini-note" style="font-weight:400">登记亚专科后才进入分配池</span></h4>
        <table class="slides-tbl">
          <thead><tr><th>专家</th><th>亚专科</th><th>今日</th><th>资质</th><th style="text-align:right">操作</th></tr></thead>
          <tbody>
            <tr><td><b>张明远</b></td><td>甲状腺 / 消化道</td><td><span class="used">3 / 5</span></td><td><span class="pill done">齐全</span></td><td style="text-align:right"><button class="btn sm ghost">调上限</button></td></tr>
            <tr><td><b>李慧</b></td><td>甲状腺 / 冰冻</td><td><span class="used full">5 / 5</span></td><td><span class="pill done">齐全</span></td><td style="text-align:right"><button class="btn sm ghost">调上限</button></td></tr>
            <tr><td><b>陈立</b></td><td>胸部 / 细胞学</td><td><span class="used">2 / 5</span></td><td><span class="pill done">齐全</span></td><td style="text-align:right"><button class="btn sm ghost">调上限</button></td></tr>
            <tr><td><b>周涛</b></td><td>呼吸 / 感染</td><td><span class="used">0 / 5</span></td><td><span class="pill wait">将到期</span></td><td style="text-align:right"><button class="btn sm ghost">调上限</button></td></tr>
          </tbody>
        </table>
      </div>

      <div class="card panel" data-mod="audit">
        <h4>审计与留痕 <span class="mini-note" style="font-weight:400">谁发起、怎么派、改派原因，都能倒查</span></h4>
        <div class="audit-list">
          <div class="ad"><span class="t">10:04</span><div><b>P2026-1175 派给张明远</b><span>处置专员 何蕾 · 自动匹配 · 甲状腺 · 当日 3/5</span></div></div>
          <div class="ad"><span class="t">09:12</span><div><b>P2026-1175 提交申请</b><span>青川县人民医院管理员 周敏 · 加急 · 2 张切片</span></div></div>
          <div class="ad"><span class="t">昨日 17:40</span><div><b>P2026-1140 改派</b><span>何蕾 · 跨亚专科（妇科→消化道）· 原因：本院无对应专家</span></div></div>
          <div class="ad"><span class="t">昨日 17:30</span><div><b>P2026-1140 提交申请</b><span>宁河县人民医院管理员 孙倩 · 常规 · 1 张切片</span></div></div>
        </div>
        <div class="upload-foot" style="margin-top:12px"><span class="mini-note">日志保留 3 年，支持按医院、专家、病理号导出。</span><button class="btn">导出审计日志</button></div>
      </div>

      <div class="card panel" data-mod="ai" style="grid-column:1/-1">
        <h4>AI 能力与用量 <span class="mini-note" style="font-weight:400">润色、草稿、质控、检索共用一个模型网关；超时或超额自动降级</span></h4>
        <div class="f2" style="gap:14px;align-items:start">
          <div>
            <table class="slides-tbl">
              <thead><tr><th>能力</th><th>状态</th><th>今日调用</th><th>评测门槛</th></tr></thead>
              <tbody>
                <tr><td><b>AI 润色</b></td><td><span class="pill live">开启</span></td><td>62 次 · 采纳 76%</td><td>错改率 ≤ 5%</td></tr>
                <tr><td><b>报告草稿</b></td><td><span class="pill live">开启</span></td><td>28 次</td><td>要点召回 ≥ 90%</td></tr>
                <tr><td><b>质控提示</b></td><td><span class="pill live">开启</span></td><td>35 次 · 命中 11</td><td>误报 ≤ 10%</td></tr>
                <tr><td><b>术语与既往检索</b></td><td><span class="pill live">开启</span></td><td>19 次</td><td>Top3 命中 ≥ 85%</td></tr>
                <tr><td><b>切片辅助描述</b></td><td><span class="pill wait">二期</span></td><td>—</td><td>暂不开放</td></tr>
              </tbody>
            </table>
          </div>
          <div>
            <div class="rule-box">
              <div class="rb-row"><span>今日总额度</span><b>144 / 500 次（29%）</b></div>
              <div class="rb-row"><span>平均响应</span><b>1.4 秒 · P95 2.9 秒</b></div>
              <div class="rb-row"><span>降级策略</span><b>超 3 秒或额度 80% → 规则模板</b></div>
              <div class="rb-row"><span>脱敏范围</span><b>姓名 / 住院号 / 病理号 出域前替换</b></div>
              <div class="rb-row"><span>评测集</span><b>30 例脱敏病例 · 每周复测</b></div>
            </div>
            <p class="set-note">任一能力评测不达标时单独关闭，不影响阅片、会诊与签发主流程；所有调用记入审计日志。</p>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { onMounted, nextTick } from 'vue';
import { useRouter } from 'vue-router';
import '@/views/pathology/styles/prototype.scss';

defineOptions({ name: 'TpAdmin' });
const router = useRouter();

// 原型里的 data-go 属性在这里统一转成路由跳转；工作区/管理区分属两条路径前缀。
const ROUTE_MAP: Record<string, string> = {
  workbench: '/pathology/workbench', case: '/pathology/case',
  consult: '/pathology/consult', report: '/pathology/report',
  apply: '/pathology/apply', upload: '/pathology/upload', specimen: '/pathology/specimen',
  dispatch: '/manage/dispatch', admin: '/manage/admin', experts: '/manage/experts',
  qc: '/manage/qc', archive: '/manage/archive', logs: '/manage/logs'
};
function bindNav(root: ParentNode = document) {
  root.querySelectorAll<HTMLElement>('[data-go]').forEach((el) => {
    el.onclick = (ev) => {
      ev.preventDefault();
      router.push(ROUTE_MAP[el.dataset.go || ''] || '/pathology/workbench').catch(() => {});
    };
  });
}

// 原型用 canvas 程序化生成切片缩略图；保持视觉一致，接真 WSI 后替换为 OpenSeadragon。
function rng(seed: number) {
  let s = seed >>> 0;
  return () => { s = (s * 1664525 + 1013904223) >>> 0; return s / 4294967296; };
}
function tissue(cv: HTMLCanvasElement, seed: number) {
  const w = cv.width || 280, h = cv.height || 170;
  cv.width = w; cv.height = h;
  const ctx = cv.getContext('2d');
  if (!ctx) return;
  const r = rng(seed);
  ctx.fillStyle = '#f6e3e9'; ctx.fillRect(0, 0, w, h);
  for (let i = 0; i < 520; i++) {
    const x = r() * w, y = r() * h, rad = 3 + r() * 9;
    ctx.beginPath(); ctx.arc(x, y, rad, 0, Math.PI * 2);
    ctx.fillStyle = 'rgba(' + (110 + Math.floor(r() * 60)) + ',' + (40 + Math.floor(r() * 40)) + ',' + (110 + Math.floor(r() * 60)) + ',' + (0.12 + r() * 0.25) + ')';
    ctx.fill();
  }
  for (let i = 0; i < 260; i++) {
    const x = r() * w, y = r() * h;
    ctx.beginPath(); ctx.ellipse(x, y, 1 + r() * 3, 1 + r() * 2, r() * 3, 0, Math.PI * 2);
    ctx.fillStyle = 'rgba(' + (170 + Math.floor(r() * 60)) + ',' + (80 + Math.floor(r() * 60)) + ',' + (150 + Math.floor(r() * 60)) + ',0.5)';
    ctx.fill();
  }
}
function paint() {
  document.querySelectorAll<HTMLCanvasElement>('canvas.tissue').forEach((cv) => {
    if (cv.dataset.painted) return;
    cv.dataset.painted = '1';
    tissue(cv, Number(cv.dataset.seed || 1));
  });
}

onMounted(async () => {
  await nextTick();
  bindNav();
  paint();
  // 工作台筛选 chips 的本地交互（原型行为，接真数据后由后端过滤替代）。
  const chips = Array.from(document.querySelectorAll<HTMLElement>('#wbChips .chip'));
  const cards = Array.from(document.querySelectorAll<HTMLElement>('.slide-card'));
  const search = document.getElementById('wbSearch') as HTMLInputElement | null;
  const apply = () => {
    const on = document.querySelector('#wbChips .chip.on') as HTMLElement | null;
    const filter = on?.dataset.filter || 'all';
    const kw = (search?.value || '').trim().toLowerCase();
    cards.forEach((card) => {
      const ok = (filter === 'all' || card.dataset.state === filter) &&
        (!kw || (card.dataset.kw || '').toLowerCase().includes(kw));
      (card as HTMLElement).style.display = ok ? '' : 'none';
    });
  };
  chips.forEach((chip) => chip.addEventListener('click', () => {
    chips.forEach((c) => c.classList.remove('on'));
    chip.classList.add('on');
    apply();
  }));
  search?.addEventListener('input', apply);
});
</script>
