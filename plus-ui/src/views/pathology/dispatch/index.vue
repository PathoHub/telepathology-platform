<template>
  <div class="tp-scope view on">
  <div class="page-head">
      <h1>派单台</h1>
      <div class="desc">待分配 2 例 · 今日已派 7 例 · 超时预警 1 例</div>
      <div class="spacer"></div>
      <span class="mini-note">当前身份：平台处置专员 何蕾</span>
    </div>

    <div class="dispatch-grid">
      <div class="card panel">
        <h4>待分配队列 <span class="mini-note" style="font-weight:400">按紧急度与等待时长排序</span></h4>
        <div class="dq" id="dqList">
          <div class="dq-item on">
            <div class="dq-hd"><b>P2026-1175 · 甲状腺左叶结节</b><span class="pill wait">加急 · 剩 5 小时</span></div>
            <div class="dq-meta">青川县人民医院 · 李** 男 43 · 2 张切片 · 管理员 周敏 发起</div>
            <div class="dq-ft"><span>申请 09:12 · 已等待 48 分钟</span><button class="btn sm">查看</button></div>
          </div>
          <div class="dq-item">
            <div class="dq-hd"><b>P2026-1140 · 子宫内膜样组织</b><span class="pill">常规 · 剩 3 天</span></div>
            <div class="dq-meta">宁河县人民医院 · 赵** 女 47 · 1 张切片 · 管理员 孙倩 发起</div>
            <div class="dq-ft"><span>申请 昨日 17:30 · 已等待 16 小时</span><button class="btn sm">查看</button></div>
          </div>
        </div>
        <p class="set-note">冻结/冰冻会诊不进队列，直接进入绿色通道并电话通知值班专家。</p>
      </div>

      <div class="card panel">
        <h4>分配 <span class="mini-note" style="font-weight:400">P2026-1175 · 亚专科：甲状腺</span></h4>

        <div class="f2">
          <div>
            <p class="lbl">派单方式</p>
            <div class="seg" id="dispMode">
              <button class="on" data-mode="auto">自动匹配</button><button data-mode="manual">手动派单</button>
            </div>
          </div>
          <div>
            <p class="lbl">亚专科</p>
            <select class="inp2"><option>甲状腺</option><option>乳腺</option><option>消化道</option><option>妇科 / 宫颈</option></select>
          </div>
        </div>

        <div style="margin-top:12px">
          <p class="lbl">候选专家 <span class="mini-note">按匹配度排序，满额自动置灰</span></p>
          <table class="slides-tbl">
            <thead><tr><th>专家</th><th>亚专科</th><th>状态</th><th>今日已接</th><th>响应中位</th><th style="text-align:right">操作</th></tr></thead>
            <tbody>
              <tr><td><b>张明远</b><span class="mini-note"> · 市一院</span></td><td>甲状腺</td><td><span class="pill live">在线</span></td><td><span class="used">3 / 5</span></td><td>2.1h</td><td style="text-align:right"><button class="btn sm pri" data-assign="张明远">派给他</button></td></tr>
              <tr><td><b>李慧</b><span class="mini-note"> · 市一院</span></td><td>甲状腺</td><td><span class="pill live">在线</span></td><td><span class="used full">5 / 5</span></td><td>1.8h</td><td style="text-align:right"><span class="mini-note">已满，不可派</span></td></tr>
              <tr><td><b>陈立</b><span class="mini-note"> · 省肿瘤</span></td><td>胸部 / 甲状腺</td><td><span class="pill live">在线</span></td><td><span class="used">2 / 5</span></td><td>3.4h</td><td style="text-align:right"><button class="btn sm" data-assign="陈立">派给他</button></td></tr>
              <tr><td><b>周涛</b><span class="mini-note"> · 市二院</span></td><td>呼吸 / 甲状腺</td><td><span class="pill wait">离线</span></td><td><span class="used">0 / 5</span></td><td>7.1h</td><td style="text-align:right"><span class="mini-note">离线，不可派</span></td></tr>
            </tbody>
          </table>
        </div>

        <div style="margin-top:12px">
          <p class="lbl">改派说明（跨亚专科必填）</p>
          <input class="inp2" placeholder="例：李慧已满额，张明远当日接诊 3 例，经与申请医院沟通改派">
        </div>

        <div class="upload-foot" style="margin-top:14px">
          <span class="mini-note">派单后专家 30 分钟未接单，自动升级提醒并回到队列。</span>
          <button class="btn">退回申请</button>
          <button class="btn pri" id="autoAssign">自动匹配并派单</button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { onMounted, nextTick } from 'vue';
import { useRouter } from 'vue-router';
import '@/views/pathology/styles/prototype.scss';

defineOptions({ name: 'TpDispatch' });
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
