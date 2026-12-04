<template>
  <div class="tp-scope view on">
  <div class="page-head">
      <h1>标本与切片</h1>
      <div class="desc">今日核收 4 例 · 待取材 2 例 · 待切片 1 例</div>
      <div class="spacer"></div>
      <button class="btn">打印条码</button>
      <button class="btn pri">扫描核收</button>
    </div>

    <div class="card" style="padding:11px 13px;margin-bottom:13px;display:flex;gap:9px;align-items:center;flex-wrap:wrap">
      <input class="inp2" style="width:250px" placeholder="扫描或输入标本条码 / 病理号">
      <button class="btn sm">核收</button>
      <span class="mini-note">拒收原因：</span>
      <span class="chip" style="height:24px;font-size:11px">标本量不足</span>
      <span class="chip" style="height:24px;font-size:11px">容器错误</span>
      <span class="chip" style="height:24px;font-size:11px">信息不符</span>
      <span class="chip" style="height:24px;font-size:11px">固定不当</span>
      <span class="chip" style="height:24px;font-size:11px">标本干燥</span>
      <span class="chip" style="height:24px;font-size:11px">未贴条码</span>
    </div>

    <div class="card panel" style="margin-bottom:13px">
      <h4>标本流转 <span class="mini-note" style="font-weight:400">三级实体：标本 → 蜡块 → 玻片，条码贯穿</span></h4>
      <table class="slides-tbl">
        <thead><tr><th>标本号</th><th>病理号</th><th>患者</th><th>部位 / 类型</th><th>接收时间</th><th>状态</th><th style="text-align:right">操作</th></tr></thead>
        <tbody>
          <tr><td><b>S26-0412</b></td><td>P2026-1182</td><td>王** · 女 52</td><td>胃窦黏膜 · 活检</td><td>今日 08:42</td><td><span class="pill live">已核收</span></td><td style="text-align:right"><button class="btn sm ghost" data-go="case">查看</button></td></tr>
          <tr><td><b>S26-0413</b></td><td>P2026-1175</td><td>李** · 男 43</td><td>甲状腺左叶 · 切除</td><td>今日 09:05</td><td><span class="pill wait">待取材</span></td><td style="text-align:right"><button class="btn sm ghost" data-go="case">查看</button></td></tr>
          <tr><td><b>S26-0414</b></td><td>P2026-1188</td><td>孙** · 女 36</td><td>宫颈 · 活检</td><td>今日 09:31</td><td><span class="pill" style="background:#fdecea;color:#b4312b">已拒收</span></td><td style="text-align:right"><button class="btn sm ghost">原因</button></td></tr>
          <tr><td><b>S26-0415</b></td><td>P2026-1189</td><td>何** · 男 58</td><td>右肺上叶 · 穿刺</td><td>今日 10:02</td><td><span class="pill wait">待取材</span></td><td style="text-align:right"><button class="btn sm ghost" data-go="case">查看</button></td></tr>
          <tr><td><b>S26-0408</b></td><td>P2026-1168</td><td>陈** · 女 38</td><td>右乳肿块 · 切除</td><td>昨日 16:20</td><td><span class="pill done">已出片</span></td><td style="text-align:right"><button class="btn sm ghost" data-go="consult">阅片</button></td></tr>
        </tbody>
      </table>
    </div>

    <div class="card panel">
      <h4>技术室核对 <span class="mini-note" style="font-weight:400">P2026-1182 · 取材 3 块 · 切片 3 张</span></h4>
      <div class="stp">
        <span class="s done"><span class="n">✓</span>取材 · A1-A3</span><span class="line"></span>
        <span class="s done"><span class="n">✓</span>包埋 · 蜡块 3</span><span class="line"></span>
        <span class="s done"><span class="n">✓</span>切片 · 片号 3</span><span class="line"></span>
        <span class="s done"><span class="n">✓</span>染色 · HE 2 / IHC 1</span>
      </div>
      <table class="slides-tbl">
        <thead><tr><th>蜡块 / 片号</th><th>类型</th><th>核对</th><th>切片质量</th><th>扫描</th><th style="text-align:right">操作</th></tr></thead>
        <tbody>
          <tr><td><b>A1 · 01</b></td><td><span class="pill he">HE</span></td><td><span class="pill done">已核对</span></td><td>优 · 厚薄均匀</td><td>40× · 已生成</td><td style="text-align:right"><button class="btn sm ghost">重切</button></td></tr>
          <tr><td><b>A2 · 02</b></td><td><span class="pill he">HE</span></td><td><span class="pill done">已核对</span></td><td>良 · 轻度折叠</td><td>40× · 已生成</td><td style="text-align:right"><button class="btn sm ghost">重切</button></td></tr>
          <tr><td><b>A3 · 03</b></td><td><span class="pill ihc">IHC</span></td><td><span class="pill wait">待核对</span></td><td>—</td><td>20× · 待扫描</td><td style="text-align:right"><button class="btn sm ghost">深切</button></td></tr>
        </tbody>
      </table>
    </div>
  </div>
</template>

<script setup lang="ts">
import { onMounted, nextTick } from 'vue';
import { useRouter } from 'vue-router';
import '@/views/pathology/styles/prototype.scss';

defineOptions({ name: 'TpSpecimen' });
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
