// =====================================================================
// p298_0 —— 幼虫可得性（Larval availability）随季节变化曲线
// 原图：p298_0.jpg（975×550）
// 内容：纵轴 Larval availability（High / Low 定性），横轴 Summer → Autumn → Winter →
//       Spring → Summer；绿色单峰曲线（冬季—春季高峰）；"Autumn break" 标注及蓝色箭头。
// 说明：曲线由原图绿色像素逐段追踪，坐标按像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 975
#let H = 550
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")

#let c-green = rgb("#6ac040")
#let c-blue = rgb("#4a9ad0")

#let pts = (
  (225, 476), (250, 474), (280, 473), (310, 471), (340, 470), (370, 467),
  (400, 463), (430, 456), (460, 444), (475, 430), (490, 409), (505, 375),
  (520, 332), (535, 285), (550, 248), (565, 220), (580, 195), (595, 175),
  (610, 160), (625, 148), (640, 142), (655, 142), (670, 145), (680, 160),
  (690, 195), (700, 226), (710, 290), (720, 355), (730, 412), (745, 440),
  (760, 455), (790, 465), (820, 468), (850, 470), (880, 470), (910, 469),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标轴 ----------------
  draw.line(P(200, 484), P(940, 484), stroke: st(ink, 1.2pt))
  draw.line(P(200, 484), P(200, 45), stroke: st(ink, 1.2pt))
  // x 刻度与季节
  let seasons = ((245, "夏季"), (400, "秋季"), (560, "冬季"), (745, "春季"), (850, "夏季"))
  for s in seasons {
    draw.line(P(s.at(0), 484), P(s.at(0), 470), stroke: st(ink, 1pt))
    txt(s.at(0), 510, s.at(1), size: 8.5pt)
  }
  // y 定性标注
  txt(175, 103, [高], size: 8.5pt, anchor: "east")
  txt(175, 448, [低], size: 8.5pt, anchor: "east")
  txt(78, 245, [幼虫可获性], size: 8.8pt, weight: "bold", angle: -90deg)

  // ---------------- 绿色曲线 ----------------
  pl(pts, stroke: st(c-green, 2.4pt))

  // ---------------- Autumn break 标注 ----------------
  txt(430, 290, [秋季], size: 8.5pt)
  txt(430, 315, [秋季萌发], size: 8.5pt)
  draw.line(P(436, 342), P(436, 430), stroke: st(c-blue, 2pt), mark: (start: "stealth", end: "stealth", scale: 0.9, fill: c-blue))
})
