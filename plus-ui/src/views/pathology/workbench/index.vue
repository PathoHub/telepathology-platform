<template>
  <div class="tp-scope view on">
  <div class="page-head">
      <h1>待我会诊</h1>
      <div class="desc">共 6 例待处理，其中 1 例会诊进行中</div>
      <div class="spacer"></div>
      <button class="btn" data-go="upload">+ 新建病例</button>
    </div>

    <div class="stats">
      <div class="card stat"><span class="lab">在办病例</span><span class="num a">6<small>例</small></span></div>
      <div class="card stat"><span class="lab">进行中会诊</span><span class="num b">1<small>场</small></span></div>
      <div class="card stat"><span class="lab">待我签发报告</span><span class="num c">3<small>份</small></span></div>
      <div class="card stat"><span class="lab">本周已完成</span><span class="num d">12<small>例</small></span></div>
    </div>

    <div class="wb-grid">
      <div>
        <div class="filters" id="wbChips">
          <button class="chip on" data-filter="all">全部<span class="cnt">6</span></button>
          <button class="chip" data-filter="wait">待会诊<span class="cnt">3</span></button>
          <button class="chip" data-filter="live">会诊中<span class="cnt">1</span></button>
          <button class="chip" data-filter="sign">待签发<span class="cnt">1</span></button>
          <button class="chip" data-filter="done">已出报告<span class="cnt">1</span></button>
          <div class="search">
            <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="11" cy="11" r="7"></circle><path d="M16.5 16.5L21 21"></path></svg>
            <input id="wbSearch" placeholder="搜索患者姓名 / 病理号 / 送检医院">
          </div>
        </div>

        <div class="grid">
          <div class="card slide-card" data-state="live" data-kw="王 P2026-1182 云溪县人民医院 胃窦黏膜 HE">
            <div class="thumb"><span class="wb-flag">新</span><canvas class="tissue" data-seed="21"></canvas><span class="type">HE · 胃窦黏膜</span><span class="pill live state">会诊中</span><span class="count">3 张切片</span></div>
            <div class="cbody">
              <div class="p"><b>王**</b><span class="sex">女 · 52 岁</span></div>
              <div class="site">云溪县人民医院 · 胃窦黏膜活检</div>
              <div class="meta">病理号 P2026-1182 · 12-01 · 剩余 2 天</div>
            </div>
            <div class="cfoot"><button class="btn sm" data-go="case">病例详情</button><button class="btn sm pri" data-go="consult">加入会诊</button></div>
          </div>

          <div class="card slide-card" data-state="wait" data-kw="李 P2026-1175 青川县人民医院 甲状腺 HE">
            <div class="thumb"><span class="wb-flag amber">加急</span><canvas class="tissue" data-seed="34"></canvas><span class="type">HE · 甲状腺</span><span class="pill wait state">待会诊</span><span class="count">2 张切片</span></div>
            <div class="cbody">
              <div class="p"><b>李**</b><span class="sex">男 · 43 岁</span></div>
              <div class="site">青川县人民医院 · 甲状腺左叶结节</div>
              <div class="meta">病理号 P2026-1175 · 11-30 · 加急 剩 6 小时</div>
            </div>
            <div class="cfoot"><button class="btn sm" data-go="case">病例详情</button><button class="btn sm pri" data-go="consult">开始阅片</button></div>
          </div>

          <div class="card slide-card" data-state="wait" data-kw="陈 P2026-1168 云溪县人民医院 右乳肿块 IHC">
            <div class="thumb"><canvas class="tissue" data-seed="47"></canvas><span class="type">IHC · 乳腺</span><span class="pill wait state">待会诊</span><span class="count">4 张切片</span></div>
            <div class="cbody">
              <div class="p"><b>陈**</b><span class="sex">女 · 38 岁</span></div>
              <div class="site">云溪县人民医院 · 右乳肿块</div>
              <div class="meta">病理号 P2026-1168 · 11-30 · 剩余 2 天</div>
            </div>
            <div class="cfoot"><button class="btn sm" data-go="case">病例详情</button><button class="btn sm pri" data-go="consult">开始阅片</button></div>
          </div>

          <div class="card slide-card" data-state="sign" data-kw="周 P2026-1152 青川县人民医院 右肺上叶 HE">
            <div class="thumb"><canvas class="tissue" data-seed="58"></canvas><span class="type">HE · 肺</span><span class="pill sign state">待签发</span><span class="count">3 张切片</span></div>
            <div class="cbody">
              <div class="p"><b>周**</b><span class="sex">男 · 61 岁</span></div>
              <div class="site">青川县人民医院 · 右肺上叶占位</div>
              <div class="meta">病理号 P2026-1152 · 11-28 · 待签发 剩 1 天</div>
            </div>
            <div class="cfoot"><button class="btn sm" data-go="case">病例详情</button><button class="btn sm pri" data-go="report">填写报告</button></div>
          </div>

          <div class="card slide-card" data-state="wait" data-kw="赵 P2026-1140 宁河县人民医院 子宫内膜 HE">
            <div class="thumb"><canvas class="tissue" data-seed="69"></canvas><span class="type">HE · 子宫内膜</span><span class="pill wait state">待会诊</span><span class="count">1 张切片</span></div>
            <div class="cbody">
              <div class="p"><b>赵**</b><span class="sex">女 · 47 岁</span></div>
              <div class="site">宁河县人民医院 · 子宫内膜样组织</div>
              <div class="meta">病理号 P2026-1140 · 11-27 · 剩余 3 天</div>
            </div>
            <div class="cfoot"><button class="btn sm" data-go="case">病例详情</button><button class="btn sm pri" data-go="consult">开始阅片</button></div>
          </div>

          <div class="card slide-card" data-state="done" data-kw="吴 P2026-1128 云溪县人民医院 淋巴结 IHC">
            <div class="thumb"><canvas class="tissue" data-seed="83"></canvas><span class="type">IHC · 淋巴结</span><span class="pill done state">已出报告</span><span class="count">2 张切片</span></div>
            <div class="cbody">
              <div class="p"><b>吴**</b><span class="sex">女 · 55 岁</span></div>
              <div class="site">云溪县人民医院 · 左腋窝淋巴结</div>
              <div class="meta">病理号 P2026-1128 · 11-26 · 已完成</div>
            </div>
            <div class="cfoot"><button class="btn sm" data-go="case">病例详情</button><button class="btn sm" data-go="report">查看报告</button></div>
          </div>
        </div>
      </div>

      <div>
        <div class="card aside-card">
          <h4>今日会诊日程</h4>
          <div class="sch"><div class="t">09:30</div><div class="d"><b>P2026-1182 胃窦黏膜</b><span>3 位专家 · 张明远主持</span></div><button class="join" data-go="consult">进入</button></div>
          <div class="sch"><div class="t">14:00</div><div class="d"><b>P2026-1175 甲状腺结节</b><span>2 位专家 · 待确认</span></div><button class="join">查看</button></div>
          <div class="sch"><div class="t">16:30</div><div class="d"><b>P2026-1168 右乳肿块</b><span>4 张切片 · 已预约</span></div><button class="join">查看</button></div>
        </div>
        <div class="card aside-card">
          <h4>快捷操作</h4>
          <div class="quick">
            <a href="#workbench" data-go="upload"><span class="ico">+</span><span>新建病例</span></a>
            <a href="#apply" data-go="apply"><span class="ico">◎</span><span>申请会诊</span></a>
            <a href="#report" data-go="report"><span class="ico">✎</span><span>写诊断报告</span></a>
            <a href="#case" data-go="case"><span class="ico">▤</span><span>病例档案</span></a>
          </div>
        </div>
        <div class="card aside-card">
          <h4>会诊提示</h4>
          <div class="mini-note" style="line-height:1.8">进入会诊后由主持人默认持有切片主控权；需要亲自操作时点「申请控制权」，同一时间仅一人可操作，其余人视图自动跟随。</div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { onMounted, nextTick } from 'vue';
import { useRouter } from 'vue-router';
import '@/views/pathology/styles/prototype.scss';

defineOptions({ name: 'TpWorkbench' });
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
