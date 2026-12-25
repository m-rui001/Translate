// =====================================================================
// 图 15.10 —— 影印平板（replica plating）操作流程（CeTZ 手工重绘）
// 原图：fig_15.10.jpeg（975×1008 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 975
#let H = 1008
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let purple = rgb("#8A4AA8")
#let agar = rgb("#F0C878")
#let lagar = rgb("#F8E0B0")
#let yellow = rgb("#F8E838")
#let gray = rgb("#B0B0B0")
// 琼脂平板（侧视：椭圆底 + 侧壁 + 顶椭圆）
#let plate(cx, cy, rx: 150, ry: 65, col: agar, topc: agar) = {
  // 底部侧面
  draw.line(P(cx - rx, cy), P(cx - rx, cy + 35), stroke: 2pt)
  draw.line(P(cx + rx, cy), P(cx + rx, cy + 35), stroke: 2pt)
  draw.arc(P(cx, cy + 35), start: 180deg, stop: 360deg, radius: rx * u, stroke: 2pt)
  draw.rect(P(cx - rx + 2, cy), P(cx + rx - 2, cy + 35), fill: col, stroke: none)
  draw.arc(P(cx, cy + 35), start: 180deg, stop: 360deg, radius: (rx - 2) * u, fill: col, stroke: none)
  // 顶面椭圆
  draw.circle(P(cx, cy), radius: rx * u, fill: topc, stroke: 1.6pt)
  draw.rect(P(cx - rx + 2, cy - 2), P(cx + rx - 2, cy + 2), fill: topc, stroke: none)
  draw.arc(P(cx, cy), start: 0deg, stop: 180deg, radius: rx * u, stroke: 1.6pt)
  draw.arc(P(cx, cy), start: 180deg, stop: 360deg, radius: rx * u, stroke: 1.6pt)
}
// 菌落小椭圆
#let colony(x, y, c: yellow) = draw.rect(P(x - 9, y - 4), P(x + 9, y + 4), radius: 4 * u, fill: c, stroke: none)
// 滤膜薄片（白椭圆）
#let filt(cx, cy, rx: 140, ry: 55, fillc: white) = draw.circle(P(cx, cy), radius: rx * u, fill: fillc, stroke: 1.4pt)
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(487, 50), text(size: 12.86pt, weight: "bold", fill: ink)[影印平板法], anchor: "center")
  // 左上：滤膜与箭头
  draw.circle(P(150, 300), radius: 148 * u, fill: white, stroke: 1.6pt)
  draw.content(P(120, 285), text(size: 9.53pt, weight: "bold", fill: ink)[过滤], anchor: "center")
  draw.bezier(P(160, 320), P(200, 340), P(210, 390), P(210, 430), stroke: 5pt)
  draw.line(P(198, 418), P(210, 438), P(224, 420), stroke: 5pt)
  draw.bezier(P(155, 320), P(190, 330), P(200, 350), P(205, 370), stroke: 5pt)
  // 原始平板
  plate(200, 500, rx: 145, ry: 60, col: agar, topc: agar)
  for p in ((110,490),(170,470),(230,475),(275,490),(140,505),(200,510),(260,510),(120,535),(180,540),(240,545),(210,460),(275,520),(295,480)) {
    colony(p.at(0), p.at(1))
  }
  draw.content(P(210, 610), text(size: 8.57pt, weight: "bold", fill: ink)[原始平板], anchor: "center")
  // 平板 2（右上）：倒置培养皿 + 盖子
  plate(815, 455, rx: 145, ry: 55, col: agar, topc: lagar)
  // 一系列打开的培养皿盖子（扇形排布）
  for i in range(9) {
    let a = 180deg - i * 22.5deg
    let cx = 710 + 150 * calc.cos(a) * 0.4
    let cy = 250 - 120 * calc.sin(a)
    draw.circle(P(cx, cy), radius: 120 * u, fill: rgb("#F8F8F8"), stroke: 1.2pt)
  }
  // 盖子上的小菌落
  for p in ((640,255),(680,250),(720,245),(760,240),(800,235)) {
    colony(p.at(0), p.at(1), c: white)
  }
  // 虚线弯箭头（拿起滤膜）
  for k in range(16) {
    let t = k / 15
    let x = 575 + 160 * t
    let y = 258 - 10 * calc.sin(t * 3.14159) + 30 * t
    draw.circle(P(x, y), radius: 3.2 * u, fill: ink, stroke: none)
  }
  draw.line(P(738, 274), P(745, 282), P(752, 270), stroke: 4pt)
  // "将滤膜倒置在新鲜琼脂平板上"
  draw.line(P(380, 478), P(655, 478), stroke: 5pt)
  draw.line(P(638, 462), P(660, 478), P(638, 494), stroke: 5pt)
  draw.content(P(520, 435), text(size: 9.53pt, weight: "bold", fill: ink)[启用反向筛选], anchor: "center")
  draw.content(P(520, 515), text(size: 9.53pt, weight: "bold", fill: ink)[新鲜琼脂平板], anchor: "center")
  // 斜箭头 incubate
  draw.line(P(745, 560), P(600, 670), stroke: 5pt)
  draw.line(P(590, 648), P(596, 672), P(618, 660), stroke: 5pt)
  draw.content(P(680, 610), text(size: 8.57pt, weight: "bold", fill: ink, rotate(-40deg, reflow: true)[培养]), anchor: "center")
  // 底部平板（长出的菌落）
  plate(487, 700, rx: 145, ry: 55, col: agar, topc: rgb("#F8F8F8"))
  for p in ((410,680),(460,670),(510,675),(555,685),(400,705),(450,710),(505,705),(555,715),(415,730),(465,735),(520,738),(565,700),(480,692),(530,695)) {
    colony(p.at(0), p.at(1))
  }
  // 底部说明
  draw.content(P(487, 825), text(size: 10.95pt, weight: "bold", style: "italic", fill: purple)[replica plate with #text(fill: purple)[影印]], anchor: "center")
  draw.content(P(487, 875), text(size: 10.95pt, weight: "bold", fill: purple)[colonies #text(fill: ink, style: "normal", weight: "bold")[在上部生长]], anchor: "center")
  draw.content(P(487, 925), text(size: 10.95pt, weight: "bold", fill: ink)[surface of the #text(fill: purple, style: "italic")[影印滤膜]], anchor: "center")
  draw.content(P(487, 985), text(size: 9.53pt, weight: "bold", style: "italic", fill: ink)[选定的克隆……], anchor: "center")
})
