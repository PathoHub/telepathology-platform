<template>
  <div class="tp-scope view on">
  <div class="page-head">
      <h1>会诊诊断报告</h1>
      <div class="desc">P2026-1182 · 王** 女 52 岁 · 胃窦黏膜活检</div>
      <div class="spacer"></div>
      <span class="pill wait">草稿 · 待签发</span>
    </div>

    <div class="rep-grid">
      <div class="card rep-doc">
        <div class="rh"><b>远程病理会诊报告</b><span class="mini-note">模板：胃黏膜活检会诊报告</span><span class="pill sign">草稿</span></div>
        <div class="body">
          <div class="patient-strip">
            <div>患者<b>王** · 女 · 52 岁</b></div>
            <div>病理号<b>P2026-1182</b></div>
            <div>送检医院<b>云溪县人民医院</b></div>
            <div>取材部位<b>胃窦黏膜</b></div>
          </div>

          <div class="rfield">
            <div class="top"><label>镜下所见</label><span class="req">必填</span><span class="spacer"></span><span class="mini-note">按住麦克风口述，自动转写</span></div>
            <textarea class="ta" id="findings">胃窦黏膜慢性炎，固有层可见较多淋巴浆细胞浸润，腺体排列尚规则，未见明确异型增生及肿瘤性病变。HP 染色：阳性。</textarea>
            <div class="voice">
              <button class="mic" id="micBtn" title="语音输入">
                <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"><rect x="9" y="3" width="6" height="11" rx="3"></rect><path d="M6 11a6 6 0 0 0 12 0M12 17v4M9 21h6"></path></svg>
              </button>
              <div class="wave"><i style="--h:8px"></i><i style="--h:14px"></i><i style="--h:18px"></i><i style="--h:10px"></i><i style="--h:16px"></i><i style="--h:6px"></i><i style="--h:12px"></i><i style="--h:17px"></i><i style="--h:9px"></i><i style="--h:13px"></i><i style="--h:7px"></i><i style="--h:15px"></i><i style="--h:11px"></i><i style="--h:8px"></i></div>
              <span class="st" id="micSt">点击麦克风开始语音输入</span>
              <button class="polish" id="polishBtn">AI 润色</button>
            </div>
          </div>

          <div class="rfield">
            <div class="top"><label>病理诊断</label><span class="req">必填</span></div>
            <textarea class="ta" id="diagnosisTa">（胃窦黏膜）慢性非萎缩性胃炎，伴 HP 感染；未见明确肿瘤性病变，建议临床规范抗 HP 治疗并随访。</textarea>
          </div>

          <div class="f2" style="gap:12px">
            <div class="rfield">
              <div class="top"><label>免疫组化 / 特殊染色</label></div>
              <textarea class="ta short">HP 染色（+）；CK 未见异常表达。</textarea>
            </div>
            <div class="rfield">
              <div class="top"><label>建议</label></div>
              <textarea class="ta short">结合临床，抗 HP 治疗后复查胃镜；如症状持续，建议再次活检。</textarea>
            </div>
          </div>

          <div class="rfield" style="margin-bottom:0">
            <div class="top"><label>会诊专家</label><span class="mini-note">3 位专家意见已并入草稿</span></div>
            <div style="display:flex;gap:8px;flex-wrap:wrap">
              <span class="tag">张明远 · 主任医师 · 主持</span>
              <span class="tag">李慧 · 副主任医师</span>
              <span class="tag">陈立 · 主治医师</span>
            </div>
          </div>
        </div>
        <div class="rep-foot">
          <span class="mini-note">签发后报告将回传至送检医院，并归档至该病例。</span>
          <button class="btn">预览 PDF</button>
          <button class="btn">保存草稿</button>
          <button class="btn pri">签发报告</button>
        </div>
      </div>

      <div>
        <div class="card sign-card" style="border-color:#CFE0FF">
          <h4>AI 助手 <span class="mini-note" style="font-weight:400">输出只作建议，医生确认后写入</span></h4>
          <div class="ai-row">
            <button class="btn sm pri" id="aiDraftBtn">生成报告草稿</button>
            <button class="btn sm" id="aiQcBtn">质控检查</button>
          </div>

          <div class="q-item"><span class="tagw">缺失</span><p>3 位会诊专家仅 1 位签名，会诊专家栏不完整</p><button>定位</button></div>
          <div class="q-item"><span class="tagw amber">不一致</span><p>「镜下所见」写 HP 阳性，「病理诊断」未提 HP 感染</p><button>比对</button></div>
          <div class="q-item"><span class="tagw amber">术语</span><p>建议「腺体排列尚规则」改为「腺体排列规则，未见异型增生」</p><button>采纳</button></div>
          <div class="q-item"><span class="tagw blue">提示</span><p>本病例与 P2025-0921 高度相似，可参考其诊断表述</p><button>查看</button></div>

          <p class="lbl" style="margin-top:12px">术语与既往报告检索</p>
          <div class="ai-search"><input class="inp2" id="aiQuery" placeholder="HP 阳性 慢性胃炎 诊断模板"><button class="btn sm" id="aiSearchBtn">检索</button></div>
          <div class="ai-hits" id="aiHits">
            <div class="hit"><b>P2025-0921 · 胃窦活检 · 相似度 0.86</b><span>慢性非萎缩性胃炎，HP(+)，建议规范抗 HP 治疗并随访</span></div>
            <div class="hit"><b>院内模板 · 胃炎（HP 阳性）</b><span>模板库 · 本月被引用 12 次 · 来源可见</span></div>
          </div>
          <div class="mini-note" style="margin-top:8px">姓名、住院号、病理号出域前已脱敏；超时自动降级为规则模板。</div>
        </div>

        <div class="card sign-card">
          <h4>切片对照 <span class="mini-note" style="font-weight:400">P2026-1182_01</span></h4>
          <div class="ref-slide">
            <canvas class="tissue" data-seed="21"></canvas>
          </div>
          <div style="display:flex;gap:6px;margin-top:8px">
            <div class="ref-slide" style="flex:1"><canvas class="tissue" data-seed="22" style="height:64px"></canvas></div>
            <div class="ref-slide" style="flex:1"><canvas class="tissue" data-seed="23" style="height:64px"></canvas></div>
          </div>
          <div class="mini-note" style="margin-top:7px;display:flex;justify-content:space-between"><span>HE · 40× · 当前视野 20×</span><span>3 张切片</span></div>
          <div class="mini-note" style="margin-top:4px">点击缩略切换对照切片，截图可直接插入报告附件。</div>
        </div>

        <div class="card sign-card">
          <h4>常用术语</h4>
          <div class="terms" id="termList">
            <button>慢性非萎缩性胃炎</button>
            <button>淋巴浆细胞浸润</button>
            <button>腺体排列紊乱</button>
            <button>未见明确肿瘤性病变</button>
            <button>建议临床随访</button>
          </div>
          <div class="mini-note" style="margin-top:9px">点击插入到「镜下所见」末尾，可再手动调整。</div>
        </div>

        <div class="card sign-card">
          <h4>引用专家意见</h4>
          <div class="ref"><div class="hd">李慧 · 10:02</div><p>胃窦黏膜慢性炎，固有层较多淋巴浆细胞浸润，建议加做 HP 染色确认。</p><button class="use">引用到镜下所见</button></div>
          <div class="ref"><div class="hd">陈立 · 10:05</div><p>局部腺体排列稍乱，需除外不典型增生，建议结合 IHC 观察。</p><button class="use">引用到镜下所见</button></div>
          <div class="ref" style="margin-bottom:0"><div class="hd">张明远 · 10:08</div><p>整体符合慢性非萎缩性胃炎表现，未见明确肿瘤性病变。</p><button class="use">引用到病理诊断</button></div>
        </div>

        <div class="card sign-card">
          <h4>签发信息</h4>
          <div class="sign-row"><span class="av">张</span><span>签发医生</span><span class="sp"></span><b style="font-weight:500">张明远</b></div>
          <div class="sign-row"><span class="av" style="background:#f2f5f9;color:#6b7788">初</span><span>初诊医师</span><span class="sp"></span><span>李慧 · 12-02 15:40</span></div>
          <div class="sign-row"><span class="av" style="background:#f2f5f9;color:#6b7788">复</span><span>复审医师</span><span class="sp"></span><span>张明远 · 12-03 09:10</span></div>
          <div class="sign-row"><span class="av" style="background:#f2f5f9;color:#6b7788">双</span><span>双签状态</span><span class="sp"></span><span style="color:#0f8a6b">已双签</span></div>
          <div class="sign-row"><span class="av" style="background:#f2f5f9;color:#6b7788">签</span><span>电子签名</span><span class="sp"></span><span style="color:#0f8a6b">已绑定</span></div>
          <div class="sign-row"><span class="av" style="background:#f2f5f9;color:#6b7788">时</span><span>签发时间</span><span class="sp"></span><span>签发时自动生成</span></div>
          <div class="sign-row" style="border-top:1px dashed var(--line);margin-top:6px;padding-top:9px"><span>报告编号</span><span class="sp"></span><span style="color:var(--muted)">HC-2026-0219</span></div>
        </div>

        <div class="card sign-card" style="margin-bottom:0">
          <h4>语音转写说明</h4>
          <div class="mini-note" style="line-height:1.8">口述内容实时转为文字，专业词表已加载（病理术语）；转写结果需医生确认后才能写入报告。一期同时提供 AI 润色，仅整理语句与术语，不改医学结论。</div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { onMounted, nextTick } from 'vue';
import { useRouter } from 'vue-router';
import '@/views/pathology/styles/prototype.scss';

defineOptions({ name: 'TpReport' });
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
