<template>
  <div class="tp-scope view on" ref="rootEl">
  <div class="room">
      <div class="room-left">
        <div class="h">本病例切片 3</div>
        <div class="mini-slide on"><canvas class="tissue" data-seed="21"></canvas><div class="cap"><b>01 · HE</b><span>40×</span></div></div>
        <div class="mini-slide"><canvas class="tissue" data-seed="22"></canvas><div class="cap"><b>02 · HE</b><span>40×</span></div></div>
        <div class="mini-slide"><canvas class="tissue" data-seed="23"></canvas><div class="cap"><b>03 · IHC</b><span>20×</span></div></div>
        <div class="h" style="margin-top:4px">标注 4</div>
        <div class="mini-note" style="color:#8798a9;line-height:1.9;font-size:10.5px">
          ● 1 腺体结构紊乱<br>
          ● 2 细胞核增大<br>
          ● 3 可疑浸润灶<br>
          ● 4 淋巴浆细胞浸润
        </div>
      </div>

      <div class="room-center">
        <div class="room-top">
          <div class="case" style="white-space:nowrap"><b>P2026-1182</b> · 王** 女 52 · 胃窦黏膜</div>
          <div class="sep"></div>
          <div class="ctrl-badge" style="white-space:nowrap"><span class="d"></span><span>主控</span></div>
          <div class="spacer"></div>
          <div class="tm" style="white-space:nowrap">常规 · 00:12:48</div>
        </div>

        <div class="viewer" id="viewer">
          <canvas id="mainCanvas"></canvas>
          <div class="v-tools">
            <button title="放大" data-view="in">＋</button>
            <button title="缩小" data-view="out">－</button>
            <button title="适应窗口" data-view="fit">⤢</button>
            <div class="div"></div>
            <button class="on" title="浏览（拖拽平移）" data-tool="browse">✥</button>
            <button title="标注（框选 ROI）" data-tool="mark">✎</button>
            <button title="测量（拖拽画线）" data-tool="measure">↔</button>
            <button title="截图（存入报告附件）" data-tool="shot">▣</button>
          </div>
          <div class="v-tip"><span class="d"></span><span>其他 2 位专家视图与您同步</span></div>
          <div class="zoom-lv" id="zoomLv">20×</div>
          <div class="zoom-presets" id="zoomPresets">
            <button data-lv="80">80×</button>
            <button data-lv="40">40×</button>
            <button class="on" data-lv="20">20×</button>
            <button data-lv="10">10×</button>
            <button data-lv="4">4×</button>
            <button data-lv="1">1×</button>
          </div>
          <div class="nav-map">
            <canvas id="navCanvas"></canvas>
            <div class="lab"><span>定位图</span><span>WHOLE SLIDE</span></div>
          </div>
        </div>

        <div class="room-bar">
          <button class="rbtn on" title="麦克风">
            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"><rect x="9" y="3" width="6" height="11" rx="3"></rect><path d="M6 11a6 6 0 0 0 12 0M12 17v4M9 21h6"></path></svg>
          </button>
          <button class="rbtn" title="摄像头">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"><rect x="3" y="6.5" width="12.5" height="11" rx="2.4"></rect><path d="M15.5 10.5l5-3v9l-5-3z"></path></svg>
          </button>
          <button class="rbtn" title="共享切片">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"><rect x="3" y="4.5" width="18" height="12" rx="2"></rect><path d="M8 20h8M12 16.5v3.5"></path></svg>
          </button>
          <div class="sep" style="width:1px;height:18px;background:#2a3441"></div>
          <span class="txt">同一时间仅 1 人可操作，其余人跟随</span>
          <div class="spacer"></div>
          <button class="ask" id="ctrlBtn">申请控制权</button>
          <button class="rbtn danger" title="退出会诊">
            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round"><path d="M12 3.5v8"></path><path d="M7.6 6.2a7 7 0 1 0 8.8 0"></path></svg>
          </button>
        </div>
      </div>

      <div class="room-right">
        <div class="sec">
          <h5><span>病例资料</span><span>P2026-1182</span></h5>
          <div class="kv-dark">
            <span>送检医院</span><div>云溪县人民医院</div>
            <span>取材部位</span><div>胃窦黏膜（活检 3 块）</div>
            <span>临床诊断</span><div>上腹隐痛 3 月，HP 待查</div>
            <span>申请专家</span><div>李慧 · 12-01 09:26</div>
            <span>会诊类型</span><div>常规 · 3 位专家 · 时限 3 个工作日</div>
            <span>切片</span><div>HE 2 张、IHC 1 张 · 共 5.3 GB</div>
          </div>
        </div>
        <div class="sec">
          <h5><span>参会专家 3 / 4</span><span>邀请</span></h5>
          <div class="persons">
            <div class="person"><div class="av">张</div><div class="nm">张明远<span>主持人 · 主任医师</span></div><div class="st ctrl">主控</div></div>
            <div class="person"><div class="av g">李</div><div class="nm">李慧<span>副主任医师</span></div><div class="st">跟随</div></div>
            <div class="person"><div class="av p">陈</div><div class="nm">陈立<span>主治医师</span></div><div class="st mute">静音</div></div>
            <div class="person"><div class="av" style="background:#3a4653">+</div><div class="nm" style="color:#7f8fa1">待接受邀请<span>周敏 · 未入会</span></div></div>
          </div>
        </div>

        <div class="sec" style="flex:1;min-height:0;display:flex;flex-direction:column">
          <h5><span>专家初步意见</span><span>3 条</span></h5>
          <div class="opinions">
            <div class="op"><div class="top"><b>李慧</b><span>10:02</span></div><p>胃窦黏膜慢性炎，固有层较多淋巴浆细胞浸润，建议加做 HP 染色确认。</p></div>
            <div class="op unread"><div class="top"><b>陈立</b><span>10:05</span></div><p>局部腺体排列稍乱，需除外不典型增生，建议结合 IHC 观察。</p></div>
            <div class="op"><div class="top"><b>张明远</b><span>10:08</span></div><p>整体符合慢性非萎缩性胃炎表现，未见明确肿瘤性病变。</p></div>
          </div>
          <div style="margin-top:9px" class="chat-line"><b>张明远：</b>我把 3 号可疑区域放大一下，大家一起看。</div>
          <div class="chat-line" style="margin-top:5px"><b>李慧：</b>看到了，这一块腺体结构确实比较拥挤。</div>
        </div>

        <div class="sec">
          <h5><span>AI 辅助</span><span>试用</span></h5>
          <div class="op"><div class="top"><b>可疑区域</b><span>1 处</span></div><p>3 号区域腺体拥挤、核浆比增高，建议重点观察并结合 IHC。</p></div>
          <div class="chat-line" style="margin-top:7px"><b>相似病例：</b>P2025-0931 · 胃窦低级别上皮内瘤变（相似度 87%）</div>
        </div>

        <div class="report-cta">
          <b>会诊结论</b>
          <span>3 位专家意见已汇总，可由主持人整理为报告草稿。</span>
          <button data-go="report">生成报告草稿</button>
        </div>
      </div>
    </div>
    <div class="room-foot"><span>原型演示 · 患者与切片均为示例数据</span><span>按住画面拖拽移动 · 滚轮或双指缩放</span></div>
  </div>
</template>

<script setup lang="ts">
import { onMounted, onActivated, onBeforeUnmount, nextTick, ref } from 'vue';
import { useRouter } from 'vue-router';
import { ElMessage } from 'element-plus';
import '@/views/pathology/styles/prototype.scss';

defineOptions({ name: 'TpConsult' });
const router = useRouter();
const rootEl = ref<HTMLElement | null>(null);

// 本组件内所有查询都限定在 rootEl，避免 keep-alive 下多个视图共用 id 串台。
const q = <T extends Element = HTMLElement>(sel: string) => rootEl.value?.querySelector<T>(sel) ?? null;
const qa = <T extends Element = HTMLElement>(sel: string) => Array.from(rootEl.value?.querySelectorAll<T>(sel) ?? []);
const toast = (msg: string) => ElMessage({ message: msg, type: 'success', duration: 1500, plain: true });

// 原型里的 data-go 属性在这里统一转成路由跳转；工作区/管理区分属两条路径前缀。
const ROUTE_MAP: Record<string, string> = {
  workbench: '/pathology/workbench', case: '/pathology/case',
  consult: '/pathology/consult', report: '/pathology/report',
  apply: '/pathology/apply', upload: '/pathology/upload', specimen: '/pathology/specimen',
  dispatch: '/manage/dispatch', admin: '/manage/admin', experts: '/manage/experts',
  qc: '/manage/qc', archive: '/manage/archive', logs: '/manage/logs'
};
function bindNav() {
  qa<HTMLElement>('[data-go]').forEach((el) => {
    el.onclick = (ev) => {
      ev.preventDefault();
      router.push(ROUTE_MAP[el.dataset.go || ''] || '/pathology/workbench').catch(() => {});
    };
  });
}

/* ========== 伪随机 + 组织纹理（仅用于原型示意，接真 WSI 后替换为 OpenSeadragon） ========== */
function rng(seed: number) {
  let s = seed >>> 0;
  return () => { s = (s * 1664525 + 1013904223) >>> 0; return s / 4294967296; };
}
function tissue(seed: number, w: number, h: number): HTMLCanvasElement {
  const c = document.createElement('canvas'); c.width = w; c.height = h;
  const x = c.getContext('2d')!; const r = rng(seed);
  const g = x.createLinearGradient(0, 0, w, h);
  g.addColorStop(0, '#f7e7ea'); g.addColorStop(0.5, '#f2d8de'); g.addColorStop(1, '#f8eaec');
  x.fillStyle = g; x.fillRect(0, 0, w, h);
  for (let i = 0; i < 26; i++) {
    const cx = r() * w, cy = r() * h, rad = 60 + r() * 220;
    const rg = x.createRadialGradient(cx, cy, 0, cx, cy, rad);
    const dark = r() > 0.5;
    rg.addColorStop(0, dark ? 'rgba(214,168,182,.55)' : 'rgba(252,238,240,.85)');
    rg.addColorStop(1, 'rgba(255,255,255,0)');
    x.fillStyle = rg; x.beginPath(); x.ellipse(cx, cy, rad, rad * (0.55 + r() * 0.5), r() * 3.14, 0, 6.3); x.fill();
  }
  for (let i = 0; i < 120; i++) {
    const cx = r() * w, cy = r() * h, rad = 6 + r() * 26;
    x.beginPath(); x.lineWidth = 1.2 + r() * 1.6;
    x.strokeStyle = 'rgba(150,86,120,' + (0.12 + r() * 0.18) + ')';
    x.ellipse(cx, cy, rad * 1.4, rad, 0.3 + r() * 2.5, 0, 6.3); x.stroke();
  }
  for (let i = 0; i < 3600; i++) {
    const cx = r() * w, cy = r() * h, rr = 0.7 + r() * 2.4;
    x.beginPath();
    x.fillStyle = r() > 0.85 ? 'rgba(96,52,140,.55)' : 'rgba(122,74,158,' + (0.18 + r() * 0.42) + ')';
    x.ellipse(cx, cy, rr * 1.25, rr, r() * 3.14, 0, 6.3); x.fill();
  }
  for (let i = 0; i < 40; i++) {
    const x1 = r() * w, y1 = r() * h, x2 = x1 + (r() - 0.5) * 260, y2 = y1 + (r() - 0.5) * 260;
    x.beginPath(); x.moveTo(x1, y1);
    x.quadraticCurveTo((x1 + x2) / 2 + (r() - 0.5) * 70, (y1 + y2) / 2 + (r() - 0.5) * 70, x2, y2);
    x.strokeStyle = 'rgba(226,190,201,' + (0.25 + r() * 0.3) + ')'; x.lineWidth = 2 + r() * 6; x.stroke();
  }
  const im = x.getImageData(0, 0, w, h), d = im.data;
  for (let i = 0; i < d.length; i += 4) { const n = (r() * 16) - 8; d[i] += n; d[i + 1] += n; d[i + 2] += n; }
  x.putImageData(im, 0, 0);
  return c;
}
const texCache: Record<number, HTMLCanvasElement> = {};
function tex(seed: number): HTMLCanvasElement {
  if (!texCache[seed]) texCache[seed] = tissue(seed, 1400, 1050);
  return texCache[seed];
}

/* ========== 缩略图铺满 ========== */
function paintThumbs() {
  qa<HTMLCanvasElement>('canvas.tissue').forEach((cv) => {
    if (cv.dataset.painted) return;
    cv.dataset.painted = '1';
    const seed = Number(cv.dataset.seed || 11);
    const box = cv.parentElement!;
    const dpr = Math.min(2, window.devicePixelRatio || 1);
    const w = box.clientWidth || 240, h = box.clientHeight || 180;
    cv.width = Math.max(1, Math.round(w * dpr)); cv.height = Math.max(1, Math.round(h * dpr));
    const x = cv.getContext('2d')!; const src = tex(seed);
    const sc = Math.max(cv.width / src.width, cv.height / src.height);
    const sw = src.width * sc, sh = src.height * sc;
    x.drawImage(src, (cv.width - sw) / 2, (cv.height - sh) / 2, sw, sh);
  });
}

/* ========== 会诊室切片视图 ========== */
const view = { x: 0, y: 0, scale: 1 };
let fitScale = 1;
let mainCv: HTMLCanvasElement | null = null;
let navCv: HTMLCanvasElement | null = null;

function fitView() {
  const stage = q<HTMLElement>('#viewer');
  mainCv = q<HTMLCanvasElement>('#mainCanvas');
  navCv = q<HTMLCanvasElement>('#navCanvas');
  if (!stage || !mainCv) return;
  const dpr = Math.min(2, window.devicePixelRatio || 1);
  const w = stage.clientWidth, h = stage.clientHeight;
  if (!w || !h) return;
  mainCv.width = Math.max(1, Math.round(w * dpr)); mainCv.height = Math.max(1, Math.round(h * dpr));
  const src = tex(21);
  const s = Math.max(mainCv.width / src.width, mainCv.height / src.height) * 1.02;
  view.scale = s; fitScale = s;
  view.x = (mainCv.width - src.width * s) / 2;
  view.y = (mainCv.height - src.height * s) / 2;
  renderViewer(); drawNav();
}
function renderViewer() {
  if (!mainCv || !mainCv.width) return;
  const x = mainCv.getContext('2d')!;
  x.setTransform(1, 0, 0, 1, 0, 0);
  x.fillStyle = '#070a0e'; x.fillRect(0, 0, mainCv.width, mainCv.height);
  x.save();
  x.translate(view.x, view.y); x.scale(view.scale, view.scale);
  x.drawImage(tex(21), 0, 0);
  // 标注示意（仅在放大后可见的若干标记）
  x.strokeStyle = 'rgba(255,86,86,.9)'; x.lineWidth = 2 / view.scale;
  x.beginPath(); x.ellipse(760, 470, 86, 64, 0.3, 0, 6.3); x.stroke();
  x.strokeStyle = 'rgba(255,196,84,.95)';
  x.beginPath(); x.moveTo(520, 300); x.lineTo(640, 360); x.stroke();
  x.restore();
  const lv = q<HTMLElement>('#zoomLv');
  if (lv) {
    const rel = view.scale / fitScale;
    const lab = rel >= 2.2 ? '80×' : rel >= 1.5 ? '40×' : rel >= 0.9 ? '20×' : rel >= 0.55 ? '10×' : rel >= 0.35 ? '4×' : '1×';
    lv.textContent = lab;
    qa<HTMLElement>('#zoomPresets button').forEach((b) => b.classList.toggle('on', b.dataset.lv + '×' === lab));
  }
}
let drag: { x: number; y: number; vx: number; vy: number } | null = null;
function onPointerDown(e: PointerEvent) {
  if (!mainCv) return;
  drag = { x: e.clientX, y: e.clientY, vx: view.x, vy: view.y };
  mainCv.setPointerCapture(e.pointerId);
}
function onPointerMove(e: PointerEvent) {
  if (!drag || !mainCv) return;
  const k = mainCv.width / mainCv.clientWidth;
  view.x = drag.vx + (e.clientX - drag.x) * k;
  view.y = drag.vy + (e.clientY - drag.y) * k;
  renderViewer();
}
function onPointerUp() { drag = null; }
function onWheel(e: WheelEvent) {
  if (!mainCv) return;
  e.preventDefault();
  zoomAt(e.offsetX * mainCv.width / mainCv.clientWidth, e.offsetY * mainCv.height / mainCv.clientHeight, e.deltaY < 0 ? 1.16 : 0.86);
}
function zoomAt(px: number, py: number, f: number) {
  const ns = Math.max(0.25, Math.min(6, view.scale * f));
  const k = ns / view.scale;
  view.x = px - (px - view.x) * k; view.y = py - (py - view.y) * k; view.scale = ns;
  renderViewer(); drawNav();
}
function zoomToLevel(lv: number) {
  const mult: Record<number, number> = { 1: 0.25, 4: 0.4, 10: 0.62, 20: 1, 40: 1.6, 80: 2.6 };
  const target = fitScale * (mult[lv] ?? 1);
  const k = target / view.scale;
  if (!mainCv) return;
  const cx = mainCv.width / 2, cy = mainCv.height / 2;
  view.x = cx - (cx - view.x) * k; view.y = cy - (cy - view.y) * k; view.scale = target;
  renderViewer(); drawNav();
  toast('已切换到 ' + lv + '× 视野（全员视图同步）');
}

/* ========== 定位图 ========== */
function drawNav() {
  if (!navCv || !mainCv) return;
  const dpr = Math.min(2, window.devicePixelRatio || 1);
  navCv.width = Math.round(130 * dpr); navCv.height = Math.round(98 * dpr);
  const x = navCv.getContext('2d')!; const src = tex(21);
  x.drawImage(src, 0, 0, navCv.width, navCv.height);
  const sx = navCv.width / src.width, sy = navCv.height / src.height;
  const vw = mainCv.width / view.scale, vh = mainCv.height / view.scale;
  const rx = (-view.x / view.scale) * sx, ry = (-view.y / view.scale) * sy;
  x.strokeStyle = '#2f81f7'; x.lineWidth = 2;
  x.strokeRect(rx, ry, Math.min(vw * sx, navCv.width - rx), Math.min(vh * sy, navCv.height - ry));
}

/* ========== 控件绑定 ========== */
function bindControls() {
  mainCv = q<HTMLCanvasElement>('#mainCanvas');
  navCv = q<HTMLCanvasElement>('#navCanvas');
  if (mainCv) {
    mainCv.onpointerdown = onPointerDown;
    mainCv.onpointermove = onPointerMove;
    mainCv.onpointerup = onPointerUp;
    mainCv.onpointercancel = onPointerUp;
    mainCv.onwheel = onWheel;
  }
  qa<HTMLButtonElement>('[data-view]').forEach((b) => {
    b.onclick = () => {
      const act = b.dataset.view;
      if (!mainCv) return;
      const cx = mainCv.width / 2, cy = mainCv.height / 2;
      if (act === 'in') zoomAt(cx, cy, 1.25);
      else if (act === 'out') zoomAt(cx, cy, 0.8);
      else fitView();
    };
  });
  qa<HTMLButtonElement>('#zoomPresets button').forEach((b) => {
    b.onclick = () => zoomToLevel(Number(b.dataset.lv));
  });
  const toolTips: Record<string, string> = {
    browse: '浏览模式：拖拽平移、滚轮或双指缩放',
    mark: '标注模式：框选区域生成 ROI，可附到报告',
    measure: '测量模式：拖拽画线，显示实际尺寸（示意）',
    shot: '已截图并加入报告附件（示意）'
  };
  qa<HTMLButtonElement>('.v-tools [data-tool]').forEach((b) => {
    b.onclick = () => {
      qa<HTMLElement>('.v-tools [data-tool]').forEach((x) => x.classList.remove('on'));
      if (b.dataset.tool !== 'shot') b.classList.add('on');
      toast(toolTips[b.dataset.tool || ''] || '');
    };
  });
  const ctrlBtn = q<HTMLButtonElement>('#ctrlBtn');
  let mine = true;
  if (ctrlBtn) ctrlBtn.onclick = () => {
    mine = !mine;
    ctrlBtn.textContent = mine ? '移交控制权' : '申请控制权';
    const badge = q<HTMLElement>('.ctrl-badge span:last-child');
    if (badge) badge.textContent = mine ? '您持有主控权' : '李慧持有主控权';
    const tip = q<HTMLElement>('.v-tip span:last-child');
    if (tip) tip.textContent = mine ? '其他 2 位专家视图与您同步' : '已申请控制权，等待李慧移交';
    toast(mine ? '已获得切片主控权' : '已释放主控权，请求已发送给李慧');
  };
}

let resizeHandler: (() => void) | null = null;
onMounted(async () => {
  await nextTick();
  bindNav();
  paintThumbs();
  bindControls();
  fitView();
  resizeHandler = () => fitView();
  window.addEventListener('resize', resizeHandler);
});
// keep-alive 从其他标签切回时，容器尺寸可能已变，重新适配一次。
onActivated(async () => { await nextTick(); fitView(); });
onBeforeUnmount(() => { if (resizeHandler) window.removeEventListener('resize', resizeHandler); });
</script>
