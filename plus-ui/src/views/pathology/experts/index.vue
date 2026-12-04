<template>
  <div class="tp-scope view on">
  <div class="page-head">
      <h1>专家库</h1>
      <div class="desc">在册 46 人 · 在线 12 人 · 今日上限 5 例/人，满额退出分配池</div>
      <div class="spacer"></div>
      <button class="btn">资质审核</button>
      <button class="btn pri">邀请专家</button>
    </div>

    <div class="card panel" style="margin-bottom:13px">
      <h4>在线专家 <span class="mini-note" style="font-weight:400">按亚专科匹配，今日已接满 5 例自动退出分配池</span></h4>
      <div class="exp-grid">
        <div class="exp-card">
          <div class="exp-top"><div class="exp-av" style="background:linear-gradient(140deg,#3F8EE0,#1A5FA8)">张</div><div><b>张明远</b><span>主任医师 · 市一院</span></div></div>
          <div class="exp-meta"><span class="chip" style="height:22px;font-size:11px">乳腺</span><span class="chip" style="height:22px;font-size:11px">消化道</span></div>
          <div class="exp-foot"><span><span class="on-dot"></span>在线</span><span>本月 23 例 · 4.1h</span></div>
        </div>
        <div class="exp-card">
          <div class="exp-top"><div class="exp-av" style="background:linear-gradient(140deg,#48A38C,#1F7A63)">李</div><div><b>李慧</b><span>副主任医师 · 市一院</span></div></div>
          <div class="exp-meta"><span class="chip" style="height:22px;font-size:11px">甲状腺</span><span class="chip" style="height:22px;font-size:11px">冰冻</span></div>
          <div class="exp-foot"><span><span class="on-dot"></span>在线</span><span>本月 31 例 · 2.8h</span></div>
        </div>
        <div class="exp-card">
          <div class="exp-top"><div class="exp-av" style="background:linear-gradient(140deg,#8A6FD1,#5B44A8)">陈</div><div><b>陈立</b><span>主任医师 · 省肿瘤医院</span></div></div>
          <div class="exp-meta"><span class="chip" style="height:22px;font-size:11px">胸部</span><span class="chip" style="height:22px;font-size:11px">细胞学</span></div>
          <div class="exp-foot"><span><span class="on-dot"></span>在线</span><span>本月 12 例 · 5.6h</span></div>
        </div>
        <div class="exp-card">
          <div class="exp-top"><div class="exp-av" style="background:linear-gradient(140deg,#C97B4E,#96522C)">王</div><div><b>王芳</b><span>主治医师 · 云溪县人民医院</span></div></div>
          <div class="exp-meta"><span class="chip" style="height:22px;font-size:11px">常规</span><span class="chip" style="height:22px;font-size:11px">技术室</span></div>
          <div class="exp-foot"><span><span class="on-dot"></span>在线</span><span>本月 8 例 · 6.2h</span></div>
        </div>
        <div class="exp-card">
          <div class="exp-top"><div class="exp-av" style="background:linear-gradient(140deg,#5B8CD6,#2E5FA3)">周</div><div><b>周涛</b><span>副主任医师 · 市二院</span></div></div>
          <div class="exp-meta"><span class="chip" style="height:22px;font-size:11px">呼吸</span><span class="chip" style="height:22px;font-size:11px">感染</span></div>
          <div class="exp-foot"><span style="color:#b4312b">离线 · 2 天</span><span>本月 6 例</span></div>
        </div>
        <div class="exp-card">
          <div class="exp-top"><div class="exp-av" style="background:linear-gradient(140deg,#4E9DC0,#256F92)">赵</div><div><b>赵敏</b><span>主任医师 · 省人民医院</span></div></div>
          <div class="exp-meta"><span class="chip" style="height:22px;font-size:11px">妇科</span><span class="chip" style="height:22px;font-size:11px">宫颈</span></div>
          <div class="exp-foot"><span><span class="on-dot"></span>在线</span><span>本月 19 例 · 3.4h</span></div>
        </div>
      </div>
    </div>

    <div class="card panel">
      <h4>资质与会诊量 <span class="mini-note" style="font-weight:400">执业证、会诊授权、亚专科方向三项齐全才可接单</span></h4>
      <table class="slides-tbl">
        <thead><tr><th>专家</th><th>执业机构</th><th>亚专科</th><th>资质</th><th>本月会诊</th><th>今日接诊</th><th>响应中位</th><th>状态</th></tr></thead>
        <tbody>
          <tr><td><b>张明远</b></td><td>市一院 · 病理科</td><td>甲状腺 / 消化道</td><td><span class="pill done">三项齐全</span></td><td>23</td><td><span class="used">3 / 5</span></td><td>4.1h</td><td><span class="pill live">可接诊</span></td></tr>
          <tr><td><b>李慧</b></td><td>市一院 · 病理科</td><td>甲状腺 / 冰冻</td><td><span class="pill done">三项齐全</span></td><td>31</td><td><span class="used full">5 / 5</span></td><td>2.8h</td><td><span class="pill sign">今日已满</span></td></tr>
          <tr><td><b>陈立</b></td><td>省肿瘤医院 · 病理科</td><td>胸部 / 细胞学</td><td><span class="pill done">三项齐全</span></td><td>12</td><td><span class="used">2 / 5</span></td><td>5.6h</td><td><span class="pill live">可接诊</span></td></tr>
          <tr><td><b>周涛</b></td><td>市二院 · 病理科</td><td>呼吸 / 感染</td><td><span class="pill wait">授权将到期</span></td><td>6</td><td><span class="used">0 / 5</span></td><td>7.1h</td><td><span class="pill sign">暂停接单</span></td></tr>
          <tr><td><b>赵敏</b></td><td>省人民医院 · 病理科</td><td>妇科 / 宫颈</td><td><span class="pill done">三项齐全</span></td><td>19</td><td><span class="used">1 / 5</span></td><td>3.4h</td><td><span class="pill live">可接诊</span></td></tr>
        </tbody>
      </table>
    </div>
  </div>
</template>

<script setup lang="ts">
import { onMounted, nextTick } from 'vue';
import { useRouter } from 'vue-router';
import '@/views/pathology/styles/prototype.scss';

defineOptions({ name: 'TpExperts' });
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
