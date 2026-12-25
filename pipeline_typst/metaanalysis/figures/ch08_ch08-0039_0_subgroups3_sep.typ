// ============================================================
// 图 8.2 具有连续预测变量和四项研究的元回归
// 原图：ch08_ch08-0039_0_subgroups3_sep.png（1060×771）
// 回归直线 θ̂ = θ + β·x，沿 x 方向四项研究的效应量分布（含抽样误差 ε）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1060
#let H = 771
#let k = kit(W, H, wcm: 11.0, font: "Times New Roman")
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let arr = k.arr
#let dot = k.dot

#set page(width: 11.0cm, height: 11.0cm * H / W, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let bell(cx, by, top, sd) = range(0, 140).map(i => {
  let x = cx - 3.2 * sd + i * 6.4 * sd / 139
  (x, by - (by - top) * calc.exp(-((x - cx) * (x - cx)) / (2 * sd * sd)))
})
#let study(cx, by, top, sd) = {
  let pts = bell(cx, by, top, sd)
  let poly = ((cx - 3.2 * sd, by),) + pts + ((cx + 3.2 * sd, by),)
  draw.line(..poly.map(p => P(p.at(0), p.at(1))), fill: rgb("#efefef"), stroke: none, close: true)
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 1.3pt))
  ln((cx, by), (cx, top + 6), stroke: st(rgb("#555555"), 0.7pt, dash: (1.2pt, 1.4pt)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 坐标轴 ----
  arr((97, 694), (97, 80), t: 1.8pt, scale: 0.6)
  arr((97, 694), (965, 694), t: 1.8pt, scale: 0.6)
  txt(95, 45, [$hat(theta)$], size: 14pt)
  txt(75, 608, [$theta$], size: 14pt)
  txt(80, 725, [0], size: 13pt)
  txt(1015, 695, [$x$], size: 17pt)

  // ---- 回归直线 ----
  ln((96, 605), (930, 115), stroke: st(rgb("#808080"), 2.2pt))

  // ---- 斜率三角形 ----
  draw.line(P(315, 480), P(467, 480), stroke: st(ink, 1.0pt), dash: (1.2pt, 1.6pt))
  draw.line(P(467, 480), P(467, 385), stroke: st(ink, 1.0pt), dash: (1.2pt, 1.6pt))
  txt(400, 508, [1], size: 13pt)
  txt(488, 436, [$beta$], size: 14pt)

  // ---- 4 项研究的分布 ----
  study(215, 552, 494, 40)
  study(511, 342, 285, 36)
  study(681, 263, 207, 34)
  study(850, 185, 121, 50)

  // 误差箭头与估计点
  // 研究 1：中心 215，估计点偏左 185
  ln((188, 540), (212, 540), stroke: st(ink, 0.8pt))
  dot(185, 540, 5, fill: rgb("#9a9a9a"))
  txt(196, 528, [$epsilon$], size: 7pt)
  txt(186, 568, [$hat(theta)$], size: 9pt)
  txt(216, 568, [$theta$], size: 9pt)
  // 研究 2：中心 511，估计点偏左 485
  ln((488, 332), (508, 332), stroke: st(ink, 0.8pt))
  dot(485, 332, 5, fill: rgb("#9a9a9a"))
  txt(494, 320, [$epsilon$], size: 7pt)
  txt(484, 358, [$hat(theta)$], size: 9pt)
  txt(512, 358, [$theta$], size: 9pt)
  // 研究 3：中心 681，估计点偏右 708
  ln((684, 252), (705, 252), stroke: st(ink, 0.8pt))
  dot(708, 252, 5, fill: rgb("#9a9a9a"))
  txt(694, 240, [$epsilon$], size: 7pt)
  txt(679, 276, [$theta$], size: 9pt)
  txt(706, 276, [$hat(theta)$], size: 9pt)
  // 研究 4：中心 850，估计点偏右 887
  ln((853, 158), (884, 158), stroke: st(ink, 0.8pt))
  dot(887, 158, 5, fill: rgb("#9a9a9a"))
  txt(868, 146, [$epsilon$], size: 7pt)
  txt(848, 200, [$theta$], size: 9pt)
  txt(887, 200, [$hat(theta)$], size: 9pt)
})
