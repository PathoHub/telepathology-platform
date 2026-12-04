<template>
  <div class="tp-scope view on">
  <div class="page-head">
      <h1>新建病例 · 上传切片</h1>
      <div class="desc">先建病例填患者信息，再为该病例上传一个或多个切片</div>
      <div class="spacer"></div>
      <span class="mini-note">当前身份：用户（云溪县人民医院）</span>
    </div>

    <div class="up-grid">
      <div class="card panel">
        <h4><span class="no">1</span>患者与送检信息</h4>
        <div class="f2">
          <div><p class="lbl">患者姓名</p><input class="inp2" value="王**"></div>
          <div><p class="lbl">性别 / 年龄</p><input class="inp2" value="女 / 52"></div>
          <div><p class="lbl">门诊 / 住院号</p><input class="inp2" value="MZ202611-0231"></div>
          <div><p class="lbl">病理号</p><input class="inp2" value="P2026-1182"></div>
          <div><p class="lbl">送检医院</p><input class="inp2" value="云溪县人民医院"></div>
          <div><p class="lbl">送检科室</p><input class="inp2" value="消化内科"></div>
          <div><p class="lbl">取材部位</p><input class="inp2" value="胃窦黏膜（活检 3 块）"></div>
          <div><p class="lbl">送检医生</p><input class="inp2" value="刘伟"></div>
        </div>
        <div style="margin-top:10px"><p class="lbl">临床诊断 / 病史</p><textarea class="ta short">上腹隐痛 3 月，胃镜示胃窦黏膜充血水肿，HP 待查。</textarea></div>
        <div style="margin-top:10px"><p class="lbl">切片类型（可多选）</p>
          <div class="type-tags">
            <button class="t on">HE 染色</button><button class="t">免疫组化 IHC</button><button class="t">特殊染色</button><button class="t">冰冻切片</button>
          </div>
        </div>
        <div class="upload-foot"><span class="mini-note">患者信息在切片上传前完成绑定，一个病例可绑定多个切片。</span><button class="btn">保存草稿</button><button class="btn pri">创建病例</button></div>
      </div>

      <div class="card panel">
        <h4><span class="no">2</span>上传扫描切片</h4>
        <div class="drop">
          <div class="big">
            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><path d="M12 16V4M7 9l5-5 5 5"></path><path d="M4 16v3a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2v-3"></path></svg>
          </div>
          <b>拖入切片文件，或点击选择</b>
          <span>支持 .svs / .ndpi / .mrxs / DICOM WSI，单文件建议 ≤ 4 GB</span>
          <em>上传后平台自动生成金字塔缩略图，Pad 端以流式方式加载，不下载原文件</em>
        </div>

        <div class="queue">
          <div class="q-row">
            <div class="fname"><b>P2026-1182_01_HE.svs</b><span>HE 染色 · 2.1 GB · 已生成缩略图</span></div>
            <div class="bar"><i style="width:100%"></i></div><div class="pct">100%</div>
          </div>
          <div class="q-row">
            <div class="fname"><b>P2026-1182_02_HE.svs</b><span>HE 染色 · 1.8 GB · 转换中</span></div>
            <div class="bar"><i style="width:72%"></i></div><div class="pct">72%</div>
          </div>
          <div class="q-row">
            <div class="fname"><b>P2026-1182_03_IHC.svs</b><span>免疫组化 · 1.4 GB · 排队中</span></div>
            <div class="bar"><i style="width:8%"></i></div><div class="pct">8%</div>
          </div>
        </div>

        <div class="upload-foot">
          <span class="mini-note">切片绑定该病例后自动进入「待会诊」队列，可指定会诊专家或发起会议。</span>
        </div>
      </div>
    </div>

    <div class="card panel" style="margin-top:14px">
      <h4><span class="no">3</span>转交本院管理员发起会诊</h4>
      <div style="display:flex;gap:22px;flex-wrap:wrap">
        <div style="flex:1;min-width:320px">
          <p class="lbl">建议亚专科与意向专家（管理员发起时确认）</p>
          <div class="expert-pick" id="expertPick">
            <button class="e on"><span class="av">张</span>张明远 · 消化病理<span class="ck">✓</span></button>
            <button class="e"><span class="av">李</span>李慧 · 消化病理<span class="ck">✓</span></button>
            <button class="e"><span class="av">陈</span>陈立 · 肿瘤病理<span class="ck">✓</span></button>
            <button class="e"><span class="av">周</span>周敏 · 消化病理<span class="ck">✓</span></button>
          </div>
          <p class="set-note">基层医院的会诊申请统一由本院管理员在「会诊申请」页发起；用户建病例、传切片后，这里生成一条待办交给管理员。</p>
        </div>
        <div style="min-width:250px">
          <p class="lbl">建议会诊方式</p>
          <div class="seg" id="modeSeg">
            <button class="on" data-mode="now">即时会诊</button>
            <button data-mode="plan">预约时间</button>
          </div>
          <div id="planField" class="hide" style="margin-top:10px">
            <p class="lbl">预约时间</p>
            <input class="inp2" type="datetime-local" value="2026-12-03T15:00">
          </div>
          <p class="set-note" id="modeNote">提交后立即通知受邀专家入会。</p>
        </div>
      </div>
      <div class="upload-foot">
        <span class="mini-note">管理员在「会诊申请」页选亚专科、定模式；会诊中一人操作、其余专家视图跟随。</span>
        <button class="btn">保存草稿</button>
        <button class="btn pri" id="submitConsult">交管理员发起</button>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { onMounted, nextTick } from 'vue';
import { useRouter } from 'vue-router';
import '@/views/pathology/styles/prototype.scss';

defineOptions({ name: 'TpUpload' });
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
