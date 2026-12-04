<template>
  <div class="tp-scope view on">
  <div class="page-head">
      <h1>会诊申请</h1>
      <div class="desc">由基层医院管理员发起 · 一院一名管理员</div>
      <div class="spacer"></div>
      <span class="mini-note">当前身份：云溪县人民医院 · 医院管理员 王建国</span>
    </div>

    <div class="apply-grid">
      <div class="card panel">
        <h4><span class="no">1</span>选择病例与切片 <span class="mini-note" style="font-weight:400">申请前须完成切片上传与转码</span></h4>
        <div class="case-pick" id="casePick">
          <button class="cp on" data-path="P2026-1175" data-sub="甲状腺">
            <span class="av">李</span>
            <div><b>李** · 男 43</b><span>P2026-1175 · 甲状腺左叶结节 · 2 张切片</span></div>
            <span class="cp-tag">加急</span>
          </button>
          <button class="cp" data-path="P2026-1168" data-sub="乳腺">
            <span class="av">陈</span>
            <div><b>陈** · 女 38</b><span>P2026-1168 · 右乳肿块 · 4 张切片</span></div>
            <span class="cp-tag gray">常规</span>
          </button>
          <button class="cp" data-path="P2026-1140" data-sub="妇科 / 宫颈">
            <span class="av">赵</span>
            <div><b>赵** · 女 47</b><span>P2026-1140 · 子宫内膜样组织 · 1 张切片</span></div>
            <span class="cp-tag gray">常规</span>
          </button>
        </div>

        <div style="margin-top:12px">
          <p class="lbl">本次送诊切片（默认全选，可按片号取消）</p>
          <table class="slides-tbl">
            <thead><tr><th style="width:34px">选择</th><th>片号</th><th>染色</th><th>扫描倍率</th><th>质控</th></tr></thead>
            <tbody>
              <tr><td><span class="cbx on"></span></td><td><b>01</b></td><td><span class="pill he">HE</span></td><td>40×</td><td><span class="pill done">优</span></td></tr>
              <tr><td><span class="cbx on"></span></td><td><b>02</b></td><td><span class="pill he">HE</span></td><td>40×</td><td><span class="pill done">良</span></td></tr>
              <tr><td><span class="cbx on"></span></td><td><b>03</b></td><td><span class="pill ihc">IHC</span></td><td>20×</td><td><span class="pill done">优</span></td></tr>
            </tbody>
          </table>
        </div>
        <p class="set-note">切片不随申请下载到本地，专家在平台内流式阅片；原始文件与转码结果均留存在院内。</p>
      </div>

      <div class="card panel">
        <h4><span class="no">2</span>会诊设置</h4>
        <div class="f2">
          <div>
            <p class="lbl">会诊类型</p>
            <div class="seg" id="applyType">
              <button class="on">常规</button><button>加急</button><button>冰冻</button>
            </div>
          </div>
          <div>
            <p class="lbl">亚专科（第一约束）</p>
            <select class="inp2" id="applySub">
              <option>甲状腺</option><option>乳腺</option><option>消化道</option><option>妇科 / 宫颈</option><option>胸部</option><option>淋巴造血</option>
            </select>
          </div>
        </div>
        <p class="set-note" id="subNote">按所选亚专科匹配专家；如需跨科目，须由处置专员改派并记录原因。</p>

        <div style="margin-top:12px">
          <p class="lbl">分配模式</p>
          <div class="seg" id="applyMode">
            <button class="on" data-mode="auto">自动分配</button><button data-mode="manual">指定专家</button>
          </div>
        </div>

        <div id="autoBox" style="margin-top:10px">
          <div class="rule-box">
            <div class="rb-row"><span>匹配顺序</span><b>亚专科 → 在线 → 当日已接量</b></div>
            <div class="rb-row"><span>派单对象</span><b>平台处置专员（人工确认后发出）</b></div>
            <div class="rb-row"><span>响应时限</span><b>常规 2 小时 / 加急 15 分钟 / 冰冻 30 分钟</b></div>
          </div>
          <p class="set-note">自动模式先给尚未满额、同亚专科且在线的专家，派单结果与理由全程留痕。</p>
        </div>

        <div id="manualBox" class="hide" style="margin-top:10px">
          <p class="lbl">指定专家（今日已接 / 上限）</p>
          <div class="exp-pick" id="applyExperts">
            <button class="ep on" data-sub="甲状腺" data-used="3" data-max="5"><span class="av">张</span><div><b>张明远</b><span>甲状腺 · 今日 3 / 5</span></div><span class="ck">✓</span></button>
            <button class="ep full" data-sub="甲状腺" data-used="5" data-max="5"><span class="av">李</span><div><b>李慧</b><span>甲状腺 · 今日 5 / 5 · 已满</span></div><span class="ck">✕</span></button>
            <button class="ep" data-sub="妇科 / 宫颈" data-used="1" data-max="5"><span class="av">赵</span><div><b>赵敏</b><span>妇科 / 宫颈 · 今日 1 / 5</span></div><span class="ck">✓</span></button>
          </div>
          <p class="set-note" id="fullNote">已达日接诊上限的专家不可指定，平台会在提交时拒绝并提示。</p>
        </div>

        <div class="upload-foot" style="margin-top:14px">
          <span class="mini-note">提交后生成会诊单，专家端与处置专员端同时可见。</span>
          <button class="btn">保存草稿</button>
          <button class="btn pri" id="submitApply">提交会诊申请</button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { onMounted, nextTick } from 'vue';
import { useRouter } from 'vue-router';
import '@/views/pathology/styles/prototype.scss';

defineOptions({ name: 'TpApply' });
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
