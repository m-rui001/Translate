// =====================================================================
// 图 ch4_loopints_03 —— 两圈被积函数的动量标记示意图
// 原图：figures/ch4_loopints_03_cn.png（1221×871 px）
// 上：带外动量 ±p 的自能气泡，环动量 k（上弧箭头向右）、k−p（下弧箭头向左）；
// 下：(a) 三角形一圈图，外动量 p1、p2、−(p1+p2) 与内部动量 k−p2、k+p1、k。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1221
#let H = 871
#let u = 15.0 / W
#set page(width: 15.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let LW = 2.5pt
#let ln(a, b) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: black, thickness: LW))
#let lab(x, y, body, size: 11pt, anchor: "center", angle: 0deg) = {
  let c = text(font: ("New Computer Modern Math", "Times New Roman"), size: size, fill: black, body)
  if angle != 0deg { c = rotate(angle, origin: center, reflow: true, c) }
  draw.content(P(x, y), anchor: anchor, c)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 上方：自能气泡 ----------
  let C = P(498, 127)
  let R = 78 * u
  draw.circle(C, radius: R, stroke: (paint: black, thickness: LW), fill: none)
  ln((340, 127), (426, 127))
  ln((570, 127), (650, 127))
  // 环动量 k：气泡上方顺时针小箭弧（向右）
  let Ra = 94 * u
  let arc-start(ang) = (C.at(0) + Ra * calc.cos(ang), C.at(1) + Ra * calc.sin(ang))
  draw.arc(arc-start(105deg), start: 105deg, stop: 75deg, radius: Ra, stroke: (paint: black, thickness: 1.8pt), mark: (end: "stealth", scale: 0.6, fill: black))
  // 环动量 k−p：气泡下方反向小箭弧（向左）
  draw.arc(arc-start(-75deg), start: -75deg, stop: -105deg, radius: Ra, stroke: (paint: black, thickness: 1.8pt), mark: (end: "stealth", scale: 0.6, fill: black))
  lab(480, 8, [$k$])
  lab(355, 108, [$-p$], anchor: "center")
  lab(650, 100, [$p$])
  lab(470, 286, [$k - p$])

  // ---------- 下方：(a) 三角形一圈图 ----------
  // 三条内线构成的三角形
  draw.line(P(465, 555), P(645, 465), stroke: (paint: black, thickness: LW))
  draw.line(P(645, 465), P(645, 655), stroke: (paint: black, thickness: LW))
  draw.line(P(465, 555), P(645, 655), stroke: (paint: black, thickness: LW))
  // 三条外线
  ln((388, 555), (465, 555))
  ln((645, 465), (688, 392))
  ln((645, 655), (690, 737))
  // 内部动量箭头：k−p2 沿上边向左上
  draw.line(P(600, 490), P(525, 520), stroke: (paint: black, thickness: 1.3pt), mark: (end: "stealth", scale: 0.55, fill: black))
  // k+p1 沿下边向右下
  draw.line(P(505, 606), P(578, 636), stroke: (paint: black, thickness: 1.3pt), mark: (end: "stealth", scale: 0.55, fill: black))
  // k 竖直向上（三角形内部右侧）
  draw.line(P(665, 600), P(665, 522), stroke: (paint: black, thickness: 1.3pt), mark: (end: "stealth", scale: 0.55, fill: black))
  // 动量标签
  lab(370, 520, [$-(p_1 + p_2)$])
  lab(712, 365, [$p_2$])
  lab(712, 790, [$p_1$], anchor: "center")
  lab(540, 478, [$k - p_2$], angle: -24deg)
  lab(535, 650, [$k + p_1$], angle: 24deg)
  lab(688, 558, [$k$], anchor: "west")
  lab(605, 828, [(a)])
})
