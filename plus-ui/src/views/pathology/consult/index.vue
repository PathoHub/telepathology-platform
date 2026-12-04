<template>
  <div class="tp-scope view on">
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
import { onMounted, nextTick } from 'vue';
import { useRouter } from 'vue-router';
import '@/views/pathology/styles/prototype.scss';

defineOptions({ name: 'TpConsult' });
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
