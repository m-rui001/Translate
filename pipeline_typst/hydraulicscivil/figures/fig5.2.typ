// =====================================================================
// 图 5.2 —— 收缩流道控制体（x 方向，左/右端面法向 n）
// 原图：figures/fig5.2.png（787×323）
// 两端虚线为控制面，流速 u_l（左）、u_r（右）与法向 n 均水平；
// 上下壁面平滑收缩，中间箭头表示 x 方向。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 787
#let H = 323
#let k = kit(W, H, wcm: 13.5)
#let (P, arr, txt, curve, u) = (k.P, k.arr, k.txt, k.curve, k.u)

#set page(width: 13.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 13pt, lang: "zh", region: "cn")

#let dashl = (6pt, 4pt)

#let top = ((182, 22), (210, 24), (240, 29), (270, 35), (300, 43), (330, 52),
  (360, 62), (390, 72), (420, 81), (450, 90), (480, 98), (510, 104),
  (540, 108), (570, 111), (600, 112))
#let bot = ((182, 295), (210, 290), (240, 285), (270, 279), (300, 271),
  (330, 262), (360, 253), (390, 243), (420, 233), (450, 224), (480, 216),
  (510, 210), (540, 206), (570, 203), (600, 202))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 上下壁面（粗实线）
  curve(top, stroke: st(ink, 2.4pt))
  curve(bot, stroke: st(ink, 2.4pt))
  // 左右控制面（虚线）
  draw.line(P(182, 22), P(182, 295), stroke: st(ink, 1.8pt, dash: dashl))
  draw.line(P(600, 112), P(600, 202), stroke: st(ink, 1.8pt, dash: dashl))

  // 速度与法向箭头
  let y = 157
  // 左：u_l
  draw.line(P(0, y), P(80, y), stroke: st(ink, 1.8pt),
    mark: (end: "stealth", scale: 1.0, fill: ink))
  txt(30, 132, [$u#sub[l]$], size: 15pt)
  // 左控制面法向（向左）
  draw.line(P(180, y), P(108, y), stroke: st(ink, 1.8pt),
    mark: (end: "stealth", scale: 1.0, fill: ink))
  txt(140, 132, [$arrow(n)$], size: 15pt)
  // 中部 x 轴
  draw.line(P(335, y), P(410, y), stroke: st(ink, 1.8pt),
    mark: (end: "stealth", scale: 1.0, fill: ink))
  txt(366, 132, [$x$], size: 15pt)
  // 右控制面法向（向右）
  draw.line(P(600, y), P(660, y), stroke: st(ink, 1.8pt),
    mark: (end: "stealth", scale: 1.0, fill: ink))
  txt(622, 132, [$arrow(n)$], size: 15pt)
  // 右：u_r
  draw.line(P(720, y), P(786, y), stroke: st(ink, 1.8pt),
    mark: (end: "stealth", scale: 1.0, fill: ink))
  txt(752, 132, [$u#sub[r]$], size: 15pt)
})
