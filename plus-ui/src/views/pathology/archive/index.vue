<template>
  <div class="tp-scope view on">
  <div class="page-head">
      <h1>玻片借还与归档</h1>
      <div class="desc">在借 6 片 · 逾期 1 片 · 本月归档 214 片</div>
      <div class="spacer"></div>
      <button class="btn">归还登记</button>
      <button class="btn pri">借片登记</button>
    </div>

    <div class="stats">
      <div class="card stat"><span class="lab">当前在借</span><span class="num a">6<small>片</small></span></div>
      <div class="card stat"><span class="lab">逾期未还</span><span class="num" style="color:#b4312b">1<small>片</small></span></div>
      <div class="card stat"><span class="lab">本月借出</span><span class="num c">18<small>片</small></span></div>
      <div class="card stat"><span class="lab">本年归档</span><span class="num d">2,184<small>片</small></span></div>
    </div>

    <div class="case-grid">
      <div>
        <div class="card panel" style="margin-bottom:13px">
          <h4>在借记录 <span class="mini-note" style="font-weight:400">借片须扫描片号，归还须核对张数与破损</span></h4>
          <table class="slides-tbl">
            <thead><tr><th style="width:108px">片号</th><th style="width:84px">病例 · 部位</th><th style="width:88px">借用人 · 科室</th><th>借出 → 应还</th><th style="width:74px">状态</th><th style="width:54px;text-align:right">操作</th></tr></thead>
            <tbody>
              <tr><td style="white-space:nowrap"><b>P2026-1168-01</b></td><td>乳腺 · HE</td><td>刘敏 · 肿瘤内科</td><td>12-01 14:20 → 12-08</td><td><span class="pill live">在借</span></td><td style="text-align:right"><button class="btn sm ghost">归还</button></td></tr>
              <tr><td style="white-space:nowrap"><b>P2026-1168-02</b></td><td>乳腺 · IHC</td><td>刘敏 · 肿瘤内科</td><td>12-01 14:20 → 12-08</td><td><span class="pill live">在借</span></td><td style="text-align:right"><button class="btn sm ghost">归还</button></td></tr>
              <tr><td style="white-space:nowrap"><b>P2026-1152-03</b></td><td>肺 · HE</td><td>周涛 · 呼吸内科</td><td>11-24 09:10 → 12-01</td><td><span class="pill" style="background:#fdecea;color:#b4312b">逾期 2 天</span></td><td style="text-align:right"><button class="btn sm ghost">催还</button></td></tr>
              <tr><td style="white-space:nowrap"><b>P2026-1175-01</b></td><td>甲状腺 · HE</td><td>李慧 · 病理科</td><td>12-02 16:40 → 12-09</td><td><span class="pill live">在借</span></td><td style="text-align:right"><button class="btn sm ghost">归还</button></td></tr>
              <tr><td style="white-space:nowrap"><b>P2026-1175-04</b></td><td>甲状腺 · 冰冻</td><td>李慧 · 病理科</td><td>12-02 16:40 → 12-09</td><td><span class="pill live">在借</span></td><td style="text-align:right"><button class="btn sm ghost">归还</button></td></tr>
            </tbody>
          </table>
        </div>

        <div class="card panel">
          <h4>归档批次 <span class="mini-note" style="font-weight:400">按病理号段整批入柜，位置到排 / 层 / 盒</span></h4>
          <table class="slides-tbl">
            <thead><tr><th style="width:68px">批次</th><th style="width:126px">病理号范围</th><th style="width:42px">片数</th><th>存放位置</th><th style="width:46px">归档人</th><th style="width:72px">时间</th><th style="width:66px">状态</th></tr></thead>
            <tbody>
              <tr><td style="white-space:nowrap"><b>A26-1202</b></td><td>P2026-1141 ~ 1160</td><td>63</td><td>A 区 · 3 排 · 2 层 · 盒 12-18</td><td>王芳</td><td>12-02 17:30</td><td><span class="pill done">已归档</span></td></tr>
              <tr><td style="white-space:nowrap"><b>A26-1203</b></td><td>P2026-1161 ~ 1182</td><td>58</td><td>A 区 · 3 排 · 3 层 · 盒 1-9</td><td>王芳</td><td>今日 09:15</td><td><span class="pill done">已归档</span></td></tr>
              <tr><td style="white-space:nowrap"><b>A26-1204</b></td><td>P2026-1183 ~ 1190</td><td>31</td><td>待入柜</td><td>—</td><td>待归档</td><td><span class="pill wait">待入柜</span></td></tr>
            </tbody>
          </table>
          <div class="stp">
            <span class="s done"><span class="n">✓</span>清点张数</span><span class="line"></span>
            <span class="s done"><span class="n">✓</span>核对病理号</span><span class="line"></span>
            <span class="s"><span class="n">3</span>装盒贴标</span><span class="line"></span>
            <span class="s"><span class="n">4</span>入柜登记</span>
          </div>
        </div>
      </div>

      <div>
        <div class="card aside-card">
          <h4>逾期与待办</h4>
          <div class="sch"><div class="t" style="color:#b4312b">逾期</div><div class="d"><b>P2026-1152-03</b><span>周涛 · 已借 9 天，超期 2 天</span></div><button class="btn sm ghost">催还</button></div>
          <div class="sch"><div class="t" style="color:#c77700">待入柜</div><div class="d"><b>A26-1204 · 31 片</b><span>今日 16:00 前完成装盒</span></div><button class="btn sm ghost">处理</button></div>
          <div class="sch"><div class="t">待核对</div><div class="d"><b>P2026-1189-02</b><span>归还片数 2，系统登记 2</span></div><button class="btn sm ghost">核对</button></div>
        </div>
        <div class="card aside-card">
          <h4>借还规则</h4>
          <div class="mini-note" style="line-height:1.8">院内借片默认 7 天，可续借一次；片号与病理号绑定，借出即锁定，归还时逐片扫描销账；破损或丢失在借还记录里留痕，触发补片流程；原始切片不出院，院外会诊只调数字切片。</div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { onMounted, nextTick } from 'vue';
import { useRouter } from 'vue-router';
import '@/views/pathology/styles/prototype.scss';

defineOptions({ name: 'TpArchive' });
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
