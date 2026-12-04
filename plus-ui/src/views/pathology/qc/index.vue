<template>
  <div class="tp-scope view on">
  <div class="page-head">
      <h1>质控与报表</h1>
      <div class="desc">本月 · 6 项时效指标 · 数据截至今日 10:00</div>
      <div class="spacer"></div>
      <button class="btn">导出报表</button>
    </div>

    <div class="stats">
      <div class="card stat"><span class="lab">常规报告及时率</span><span class="num a">96<small>%</small></span></div>
      <div class="card stat"><span class="lab">冰冻 30 分钟达标</span><span class="num b">92<small>%</small></span></div>
      <div class="card stat"><span class="lab">双签完成率</span><span class="num c">100<small>%</small></span></div>
      <div class="card stat"><span class="lab">会诊响应中位数</span><span class="num d">4.2<small>h</small></span></div>
    </div>

    <div class="case-grid">
      <div>
        <div class="card panel" style="margin-bottom:13px">
          <h4>时效与质量指标</h4>
          <table class="slides-tbl">
            <thead><tr><th style="width:26%">指标</th><th>口径</th><th style="width:18%">本期</th><th style="width:16%">目标</th></tr></thead>
            <tbody>
              <tr><td>标本接收及时</td><td>接收时间距采集 ≤ 30 分钟</td><td>98.2%</td><td>≥95%</td></tr>
              <tr><td>常规报告及时</td><td>小标本 3 个工作日、其他 5 个工作日</td><td>96.0%</td><td>≥95%</td></tr>
              <tr><td>冰冻报告及时</td><td>以接收时间为起点 30 分钟内</td><td>92.0%</td><td>≥90%</td></tr>
              <tr><td>双签完成</td><td>初诊 + 复审双签后签发</td><td>100%</td><td>100%</td></tr>
              <tr><td>切片质量</td><td>厚薄、折叠、染色偏差抽检</td><td>优 88% / 良 11%</td><td>优 ≥85%</td></tr>
              <tr><td>会诊响应</td><td>接单到首次阅片</td><td>中位 4.2 小时</td><td>≤6 小时</td></tr>
            </tbody>
          </table>
        </div>

        <div class="card panel">
          <h4>近 7 日报告量</h4>
          <div class="bars">
            <div><div class="b" style="height:49px"></div><span class="l">11-27</span></div>
            <div><div class="b" style="height:65px"></div><span class="l">11-28</span></div>
            <div><div class="b" style="height:42px"></div><span class="l">11-29</span></div>
            <div><div class="b" style="height:28px"></div><span class="l">11-30</span></div>
            <div><div class="b" style="height:71px"></div><span class="l">12-01</span></div>
            <div><div class="b" style="height:84px"></div><span class="l">12-02</span></div>
            <div><div class="b" style="height:59px"></div><span class="l">今日</span></div>
          </div>
          <div class="mini-note" style="margin-top:6px">最高 12-02：14 份；最低 11-30：5 份</div>
        </div>
      </div>

      <div>
        <div class="card aside-card">
          <h4>待处理提醒</h4>
          <div class="sch"><div class="t" style="color:#b4312b">超时</div><div class="d"><b>P2026-1152 待签发</b><span>已超 26 小时 · 常规 3 个工作日</span></div><button class="join" data-go="report">处理</button></div>
          <div class="sch"><div class="t" style="color:#c77700">临界</div><div class="d"><b>P2026-1175 加急</b><span>剩 6 小时到期</span></div><button class="join" data-go="case">查看</button></div>
          <div class="sch"><div class="t">提醒</div><div class="d"><b>P2026-1189 待取材</b><span>已等 2 小时 10 分</span></div><button class="join" data-go="specimen">处理</button></div>
        </div>
        <div class="card aside-card">
          <h4>质控说明</h4>
          <div class="mini-note" style="line-height:1.8">指标按 PATH-01~13 口径自动计算：三时间戳（采集、接收、报告）缺一不可签发；冰冻以接收时间为起点计时；超时同时提醒责任医师与平台运营。</div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { onMounted, nextTick } from 'vue';
import { useRouter } from 'vue-router';
import '@/views/pathology/styles/prototype.scss';

defineOptions({ name: 'TpQc' });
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
