<template>
  <div class="tp-scope view on">
  <div class="card case-head">
      <div class="av">王</div>
      <div class="t">
        <div><b>王**</b><span>女 · 52 岁 · 门诊号 MZ202611-0231 · 病理号 P2026-1182</span></div>
        <div class="tags"><span class="tag">云溪县人民医院</span><span class="tag">消化内科</span><span class="tag">胃窦黏膜活检</span><span class="pill live">会诊中</span></div>
      </div>
      <div class="spacer"></div>
      <button class="btn" data-go="report">诊断报告</button>
      <button class="btn pri" data-go="consult">进入会诊室</button>
    </div>

    <div class="case-grid">
      <div>
        <div class="card panel" style="margin-bottom:14px">
          <h4>患者与送检信息</h4>
          <div class="kv" style="grid-template-columns:76px 1fr 76px 1fr">
            <div class="k">姓名</div><div class="v">王**</div>
            <div class="k">性别 / 年龄</div><div class="v">女 / 52 岁</div>
            <div class="k">门诊号</div><div class="v">MZ202611-0231</div>
            <div class="k">病理号</div><div class="v">P2026-1182</div>
            <div class="k">送检医院</div><div class="v">云溪县人民医院</div>
            <div class="k">送检科室</div><div class="v">消化内科</div>
            <div class="k">取材部位</div><div class="v">胃窦黏膜（活检 3 块）</div>
            <div class="k">送检医生</div><div class="v">刘伟</div>
            <div class="k">临床诊断</div><div class="v" style="grid-column:span 3">上腹隐痛 3 月，胃镜示胃窦黏膜充血水肿，HP 待查</div>
          </div>
        </div>

        <div class="card panel">
          <h4>切片列表 <span class="mini-note" style="font-weight:400;margin-left:4px">共 3 张 · 同一病例可包含不同类型切片</span></h4>
          <table class="slides-tbl">
            <thead><tr><th style="width:38%">切片</th><th>类型</th><th>扫描倍数</th><th>大小</th><th>状态</th><th style="text-align:right">操作</th></tr></thead>
            <tbody>
              <tr>
                <td><div class="nm"><div class="sw"><canvas class="tissue" data-seed="21"></canvas></div><b>P2026-1182_01</b></div></td>
                <td><span class="pill he">HE</span></td><td>40×</td><td>2.1 GB</td><td><span class="pill live">会诊中</span></td>
                <td style="text-align:right"><button class="btn sm ghost" data-go="consult">阅片</button></td>
              </tr>
              <tr>
                <td><div class="nm"><div class="sw"><canvas class="tissue" data-seed="22"></canvas></div><b>P2026-1182_02</b></div></td>
                <td><span class="pill he">HE</span></td><td>40×</td><td>1.8 GB</td><td><span class="pill wait">待会诊</span></td>
                <td style="text-align:right"><button class="btn sm ghost" data-go="consult">阅片</button></td>
              </tr>
              <tr>
                <td><div class="nm"><div class="sw"><canvas class="tissue" data-seed="23"></canvas></div><b>P2026-1182_03</b></div></td>
                <td><span class="pill ihc">IHC</span></td><td>20×</td><td>1.4 GB</td><td><span class="pill wait">待会诊</span></td>
                <td style="text-align:right"><button class="btn sm ghost" data-go="consult">阅片</button></td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>

      <div>
        <div class="card aside-card">
          <h4>会诊进度</h4>
          <div class="timeline">
            <div class="tl on"><b>已上传切片</b><span>12-01 09:20 · 基层上传端</span><p>3 张切片，含 HE 2 张、IHC 1 张</p></div>
            <div class="tl on"><b>发起会诊</b><span>12-01 09:26 · 张明远</span><p>邀请 3 位专家，预约 12-02 09:30</p></div>
            <div class="tl on"><b>会诊进行中</b><span>今日 09:31 开始</span><p>3 人在线，当前主控：张明远</p></div>
            <div class="tl"><b>出具报告</b><span>待完成</span></div>
          </div>
        </div>
        <div class="card aside-card">
          <h4>报告状态</h4>
          <div class="kv" style="grid-template-columns:62px 1fr">
            <div class="k">进度</div><div class="v">专家意见 3 / 3 已提交</div>
            <div class="k">汇总</div><div class="v">待主持人汇总签发</div>
            <div class="k">模板</div><div class="v">胃黏膜活检会诊报告</div>
          </div>
          <button class="btn pri" style="width:100%;margin-top:11px" data-go="report">去写报告</button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { onMounted, nextTick } from 'vue';
import { useRouter } from 'vue-router';
import '@/views/pathology/styles/prototype.scss';

defineOptions({ name: 'TpCase' });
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
