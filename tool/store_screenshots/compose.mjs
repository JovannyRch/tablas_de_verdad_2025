// Frames the raw captures into 1080×1920 Play Store screenshots and the
// 1024×500 feature graphic, for every Play locale in copy.json.
//
//   node tool/store_screenshots/compose.mjs [playLocale,playLocale…]
//
// Input:  build/store_screenshots/raw/<appLang>/<shot>.png  (capture_test.dart)
//         tool/store_screenshots/copy.json  locales: playLocale → [copy, screens]
// Output: build/store_screenshots/final/<playLocale>/<shot>.png
//         build/store_screenshots/final/<playLocale>/featureGraphic.png
//
// Renders an HTML page per image with the local headless Chrome, so there are
// no npm packages. Fonts are the open Noto files fetch_fonts.sh downloads.
import { execFileSync } from 'node:child_process';
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const here = path.dirname(fileURLToPath(import.meta.url));
const root = path.resolve(here, '../..');
const out = path.join(root, 'build/store_screenshots');
const fonts = path.join(os.homedir(), '.cache/tablas_store_fonts');
const chrome =
  process.env.CHROME ??
  '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome';

const { locales, copy } = JSON.parse(
  fs.readFileSync(path.join(here, 'copy.json'), 'utf8'),
);
const wanted = process.argv[2]?.split(',') ?? Object.keys(locales);

// Raw captures are 1080×2340 with a 63 px (24 dp) status bar left blank.
const RAW = { w: 1080, h: 2340, statusBar: 63 };

const fontFor = {
  ja: "'Noto Sans JP'",
  zh: "'Noto Sans SC'",
  ko: "'Noto Sans KR'",
  hi: "'Noto Sans Devanagari'",
  he: "'Noto Sans Hebrew'",
};

// "|" in copy.json marks where CJK text (no spaces) may wrap.
const esc = (s) =>
  s
    .replace(/[&<>"]/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' })[c])
    .replaceAll('|', '<wbr>');

const fontFaces = `
@font-face{font-family:'Noto Sans';src:url('file://${fonts}/NotoSansVar.ttf');font-weight:100 900}
@font-face{font-family:'Noto Sans JP';src:url('file://${fonts}/NotoSansJP.ttf');font-weight:100 900}
@font-face{font-family:'Noto Sans SC';src:url('file://${fonts}/NotoSansSC.ttf');font-weight:100 900}
@font-face{font-family:'Noto Sans KR';src:url('file://${fonts}/NotoSansKR.ttf');font-weight:100 900}
@font-face{font-family:'Noto Sans Devanagari';src:url('file://${fonts}/NotoSansDevanagariVar.ttf');font-weight:100 900}
@font-face{font-family:'Noto Sans Hebrew';src:url('file://${fonts}/NotoSansHebrewVar.ttf');font-weight:100 900}
@font-face{font-family:'DejaVu';src:url('file://${root}/assets/fonts/DejaVuSans.ttf')}
html:is([lang=ja],[lang=ko],[lang=zh]) :is(h1,p){word-break:keep-all;line-break:strict}`;

const background = `
  background:
    radial-gradient(120% 70% at 50% 0%, #FFB45E 0%, rgba(255,180,94,0) 70%),
    linear-gradient(170deg, #FF9E3D 0%, #FF8A1F 55%, #F06A12 100%);`;

// Shrinks each [data-fit] element until it takes at most data-lines lines.
// One line's height is measured, not computed: fallback glyphs can make a
// line box taller than font-size × line-height.
const fitScript = `<script>
document.fonts.ready.then(() => {
  const lineHeight = (el) => {
    const keep = el.style.whiteSpace;
    el.style.whiteSpace = 'nowrap';
    const h = el.scrollHeight;
    el.style.whiteSpace = keep;
    return h;
  };
  for (const el of document.querySelectorAll('[data-fit]')) {
    const lines = +el.dataset.lines;
    let size = parseFloat(getComputedStyle(el).fontSize);
    while ((el.scrollHeight > lineHeight(el) * (lines + 0.5) ||
            el.scrollWidth > el.clientWidth + 1) && size > 20) {
      size -= 2;
      el.style.fontSize = size + 'px';
    }
  }
});
</script>`;

// Faint operator glyphs, echoing the app icon and the old feature graphic.
const glyphs = (list) =>
  list
    .map(
      ([g, x, y, size, rot]) =>
        `<div class="glyph" style="left:${x}px;top:${y}px;font-size:${size}px;transform:rotate(${rot}deg)">${g}</div>`,
    )
    .join('');

function screenshotPage(copyLang, screenLang, shot) {
  const [headline, subline] = copy[copyLang][shot];
  const raw = path.join(out, 'raw', screenLang, `${shot}.png`);
  const W = 1080;
  const H = 1920;
  const screenW = 680;
  const scale = screenW / RAW.w;
  const bar = RAW.statusBar * scale;
  const family = fontFor[copyLang] ?? "'Noto Sans'";
  const dir = copyLang === 'he' ? 'rtl' : 'ltr';
  return {
    size: [W, H],
    html: `<!DOCTYPE html><html lang="${copyLang}" dir="${dir}"><head><meta charset="utf-8"><style>${fontFaces}
*{margin:0;padding:0;box-sizing:border-box}
html,body{width:${W}px;height:${H}px;overflow:hidden}
body{font-family:${family},'Noto Sans',sans-serif;${background}position:relative;color:#fff}
.glyph{position:absolute;font-family:'DejaVu';color:rgba(255,255,255,.10);line-height:1;font-weight:700}
header{position:absolute;top:110px;left:70px;right:70px;text-align:center}
h1{font-size:86px;font-weight:800;line-height:1.1;letter-spacing:-1px;text-wrap:balance;
   text-shadow:0 2px 18px rgba(120,40,0,.18)}
p{margin-top:24px;font-size:40px;font-weight:500;line-height:1.3;color:rgba(255,255,255,.93);text-wrap:balance}
.phone{position:absolute;left:${(W - screenW) / 2 - 22}px;top:490px;width:${screenW + 44}px;padding:22px;
  border-radius:104px;background:linear-gradient(145deg,#3a3633,#16130f 40%,#0c0a08);
  box-shadow:0 0 0 3px rgba(255,255,255,.08) inset,0 50px 90px rgba(90,30,0,.45),0 12px 30px rgba(90,30,0,.30)}
.screen{position:relative;width:${screenW}px;height:${RAW.h * scale}px;border-radius:82px;overflow:hidden;background:#fff}
.screen img{position:absolute;top:0;left:0;width:${screenW}px;height:${RAW.h * scale}px}
.status{position:absolute;top:0;left:0;right:0;height:${bar}px;display:flex;align-items:center;direction:ltr;
  justify-content:space-between;padding:0 46px 0 58px;font:600 24px 'Noto Sans',sans-serif;color:#1d1b20}
.punch{position:absolute;top:${bar / 2 - 12}px;left:50%;margin-left:-12px;width:24px;height:24px;border-radius:50%;
  background:#0b0b0b;box-shadow:0 0 0 2px #1f1f1f}
</style></head><body>
${glyphs([
  ['∧', 60, 300, 210, -12],
  ['∨', 930, 360, 190, 10],
  ['¬', 30, 1180, 230, 0],
  ['⇒', 900, 1050, 200, -8],
  ['⊕', 100, 1700, 170, 6],
  ['⇔', 880, 1720, 180, 0],
])}
<header><h1 data-fit data-lines="2">${esc(headline)}</h1>
<p data-fit data-lines="2">${esc(subline)}</p></header>
<div class="phone"><div class="screen">
  <img src="file://${raw}">
  <div class="status"><span>9:41</span>
    <span style="display:flex;gap:12px;align-items:center">
      <svg width="28" height="21" viewBox="0 0 30 22"><path d="M15 21 1 6a20 20 0 0 1 28 0z" fill="#1d1b20"/></svg>
      <svg width="24" height="21" viewBox="0 0 26 22"><path d="M25 1v20H1z" fill="#1d1b20"/></svg>
      <svg width="15" height="25" viewBox="0 0 16 26"><rect x="4" width="8" height="3" rx="1" fill="#1d1b20"/><rect y="3" width="16" height="23" rx="3" fill="#1d1b20"/></svg>
    </span></div>
  <div class="punch"></div>
</div></div>
${fitScript}</body></html>`,
  };
}

// 1024×500 banner: icon + app name + tagline. Play overlays nothing on it,
// but it may be cropped at the edges on some surfaces, so text stays central.
function featurePage(copyLang) {
  const [headline] = copy[copyLang]['1_table'];
  const family = fontFor[copyLang] ?? "'Noto Sans'";
  const dir = copyLang === 'he' ? 'rtl' : 'ltr';
  const icon = path.join(root, 'assets/icon.png');
  const W = 1024;
  const H = 500;
  return {
    size: [W, H],
    html: `<!DOCTYPE html><html lang="${copyLang}" dir="${dir}"><head><meta charset="utf-8"><style>${fontFaces}
*{margin:0;padding:0;box-sizing:border-box}
html,body{width:${W}px;height:${H}px;overflow:hidden}
body{font-family:${family},'Noto Sans',sans-serif;${background}position:relative;color:#fff;
  display:flex;align-items:center;justify-content:center;gap:56px;padding:0 90px}
.glyph{position:absolute;font-family:'DejaVu';color:rgba(255,255,255,.12);line-height:1;font-weight:700}
img{width:230px;height:230px;border-radius:52px;box-shadow:0 24px 50px rgba(90,30,0,.35);flex:none;position:relative}
.text{position:relative;max-width:560px}
h1{font-size:64px;font-weight:800;line-height:1.08;letter-spacing:-1px;text-wrap:balance;
   text-shadow:0 2px 14px rgba(120,40,0,.18)}
.ops{margin-top:22px;font:700 40px 'DejaVu';letter-spacing:14px;color:rgba(255,255,255,.85);direction:ltr}
</style></head><body>
${glyphs([
  ['∧', 20, 20, 150, -12],
  ['⇒', 860, 330, 140, -8],
  ['∨', 900, 10, 120, 10],
  ['¬', 30, 360, 130, 0],
])}
<img src="file://${icon}">
<div class="text"><h1 data-fit data-lines="2">${esc(headline)}</h1>
<div class="ops">¬ ∧ ∨ ⇒ ⇔ ⊕</div></div>
${fitScript}</body></html>`,
  };
}

function render({ size: [w, h], html }, htmlPath, pngPath) {
  fs.writeFileSync(htmlPath, html);
  execFileSync(
    chrome,
    [
      '--headless=new',
      '--disable-gpu',
      '--hide-scrollbars',
      '--allow-file-access-from-files',
      '--force-device-scale-factor=1',
      `--window-size=${w},${h}`,
      '--virtual-time-budget=5000',
      `--screenshot=${pngPath}`,
      `file://${htmlPath}`,
    ],
    { stdio: 'ignore' },
  );
}

fs.mkdirSync(path.join(out, 'html'), { recursive: true });
// Locales that share copy + screens (es-419 / es-ES…) are rendered once.
const rendered = new Map();
for (const locale of wanted) {
  const pair = locales[locale];
  if (!pair) throw new Error(`unknown locale ${locale}`);
  const [copyLang, screenLang] = pair;
  const dir = path.join(out, 'final', locale);
  fs.rmSync(dir, { recursive: true, force: true });
  fs.mkdirSync(dir, { recursive: true });
  const key = pair.join('/');
  if (rendered.has(key)) {
    fs.cpSync(rendered.get(key), dir, { recursive: true });
    console.log(`${locale}  (= ${path.basename(rendered.get(key))})`);
    continue;
  }
  for (const shot of Object.keys(copy[copyLang])) {
    const base = `${copyLang}_${screenLang}_${shot}`;
    render(
      screenshotPage(copyLang, screenLang, shot),
      path.join(out, 'html', `${base}.html`),
      path.join(dir, `${shot}.png`),
    );
  }
  render(
    featurePage(copyLang),
    path.join(out, 'html', `${copyLang}_feature.html`),
    path.join(dir, 'featureGraphic.png'),
  );
  rendered.set(key, dir);
  console.log(locale);
}
