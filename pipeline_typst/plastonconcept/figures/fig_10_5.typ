// =====================================================================
// 图 10.5 —— 晶界对疲劳裂纹扩展速率的影响及晶内位错滑移示意
// 原图：figures/fig_10_5.png（1016×375）
// (a) 粗晶/细晶/无晶界/小裂纹扩展速率曲线；(b)(c) 裂纹穿过晶界与 Frank-Read 源发射位错
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 1016
#let H = 375
#let wcm = 15.0
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")

// 位错带：主干线 + 垂直短粗线
#let band(from, to, ts: (), len: 10, th: 1.3pt) = {
  let (x0, y0) = from
  let (x1, y1) = to
  let dx = x1 - x0
  let dy = y1 - y0
  let d = calc.sqrt(dx * dx + dy * dy)
  let nx = -dy / d
  let ny = dx / d
  draw.line(P(x0, y0), P(x1, y1), stroke: black + th)
  for t in ts {
    let x = x0 + dx * t
    let y = y0 + dy * t
    draw.line(P(x - nx * len, y - ny * len), P(x + nx * len, y + ny * len), stroke: black + 2.0pt)
  }
}

// 晶界六边形
#let poly(pts, fill: none) = ln(pts, fill: fill, stroke: black + 1.7pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) 裂纹扩展速率曲线 =================
  txt(8, 15, [(a)], size: 15pt, font: "Arial")
  arrow((66, 330), (66, 8), stroke: black + 1.5pt, fill: black, head: 10, wing: 5)
  arrow((66, 330), (330, 330), stroke: black + 1.5pt, fill: black, head: 10, wing: 5)
  // 原图纵轴无刻度数值
  txt(16, 172, [疲劳裂纹扩展速率（da/dN）], size: 8.8pt, weight: "bold", rot: 90deg)
  txt(195, 358, [应力强度因子范围，$Delta K$], size: 9pt)

  // 无晶界（实线）
  draw.line(P(86, 116), P(120, 108), P(160, 99), P(200, 88), P(240, 76), P(280, 60), P(290, 54), stroke: black + 1.0pt)
  txt(238, 52, [无晶界], size: 10pt)
  // 小裂纹扩展（实线）
  draw.line(P(86, 120), P(110, 117), P(140, 113), P(170, 112), P(198, 112), stroke: black + 1.0pt)
  txt(135, 98, [小裂纹扩展], size: 9pt, rot: -14deg)
  // 粗晶（点线）
  draw.line(
    P(86, 147), P(130, 147), P(155, 150), P(170, 165), P(180, 205), P(190, 170), P(205, 135),
    P(225, 110), P(250, 97), P(275, 85), P(295, 80),
    stroke: (paint: black, thickness: 1.0pt, dash: (array: (7pt, 4pt))),
  )
  txt(310, 86, [粗晶], size: 10.5pt)
  // 细晶（虚线）
  draw.line(
    P(86, 158), P(120, 160), P(140, 168), P(152, 205), P(162, 260), P(168, 305),
    P(178, 270), P(188, 220), P(200, 175), P(215, 145), P(235, 120), P(255, 105), P(280, 92),
    stroke: (paint: black, thickness: 1.0pt, dash: (array: (3pt, 3pt))),
  )
  txt(302, 120, [细晶], size: 10.5pt)

  // ================= (b) 晶内位错与晶界 =================
  txt(432, 15, [(b)], size: 15pt, font: "Arial")
  // 晶界六边形
  poly(((474, 68), (596, 68), (672, 190), (640, 325), (477, 325), (418, 193)))
  // 裂纹楔形
  draw.line(P(374, 208), P(515, 216), stroke: black + 1.3pt)
  draw.line(P(374, 228), P(515, 216), stroke: black + 1.3pt)
  txt(394, 219, [裂纹], size: 9.5pt, rot: -3deg)
  // 顶部 Frank-Read 源（位错双线 + 顶部黑点）
  band((515, 76), (662, 22), ts: (0.1, 0.28, 0.5, 0.72, 0.9), len: 9)
  draw.line(P(500, 90), P(520, 78), stroke: black + 1.2pt)
  circ(518, 25, 6.5, fill: black, stroke: none)
  txt(640, 74, [F–R 位错源], size: 10pt)
  // 晶内三组滑移带
  draw.line(P(515, 216), P(528, 195), stroke: black + 1.1pt)
  band((528, 195), (578, 82), ts: (0.25, 0.55, 0.85), len: 9)
  band((548, 318), (608, 132), ts: (0.18, 0.42, 0.66, 0.9), len: 9)
  band((610, 300), (678, 118), ts: (0.25, 0.6, 0.9), len: 9)
  circ(596, 185, 6.5, fill: black, stroke: none)
  txt(600, 205, [F–R 位错源], size: 9pt)
  circ(486, 300, 6.5, fill: black, stroke: none)
  circ(700, 88, 6.5, fill: black, stroke: none)
  txt(575, 350, [晶界], size: 11pt)

  // ================= (c) 裂纹穿越晶界 =================
  txt(746, 15, [(c)], size: 15pt, font: "Arial")
  // 上下两个晶粒（六边形）
  poly(((838, 48), (914, 48), (946, 114), (918, 183), (846, 183), (812, 115)))
  poly(((846, 183), (918, 183), (976, 258), (950, 335), (856, 335), (815, 258)))
  // 裂纹楔形
  draw.line(P(730, 258), P(840, 273), stroke: black + 1.3pt)
  draw.line(P(730, 285), P(840, 273), stroke: black + 1.3pt)
  txt(759, 270, [裂纹], size: 9.5pt, rot: -4deg)
  // 滑移带穿过上下晶粒（略弯曲）
  draw.line(P(842, 272), P(862, 232), P(886, 180), P(910, 130), P(940, 92), P(980, 22), stroke: black + 1.4pt)
  band((842, 272), (886, 180), ts: (0.35, 0.7), len: 8)
  band((886, 180), (980, 22), ts: (0.16, 0.34, 0.55, 0.78, 0.94), len: 9)
  txt(895, 350, [晶界], size: 11pt)
})
