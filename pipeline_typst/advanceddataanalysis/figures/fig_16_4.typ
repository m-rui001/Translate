// 图 16.4：因子个数 q 与对应 p 值（对数纵轴，虚线为显著性阈值）
#set page(width: 11cm, height: (11 * 377 / 414) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 414
#let H = 377
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
// q 1..4 → px71..392；log10(p) 每十倍 30px，1e-03 位于 px68
#let X(q) = 71.0 + (q - 1.0) * 107.0
#let Y(lg) = 68.0 - (lg + 3.0) * 30.0
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  draw.rect(P(58, 17), P(404, 319), stroke: 0.9pt + ink)
  // x 轴刻度
  for (q, lab) in ((1.0, [1.0]), (1.5, [1.5]), (2.0, [2.0]), (2.5, [2.5]), (3.0, [3.0]), (3.5, [3.5]), (4.0, [4.0])) {
    draw.line(P(X(q), 319), P(X(q), 326), stroke: 0.8pt + ink)
    draw.content(P(X(q), 334), text(size: 7pt, fill: ink, lab), anchor: "center")
  }
  draw.content(P(230, 363), text(size: 8pt)[q（因子数）], anchor: "center")
  // y 轴对数刻度（每十倍小刻度，标注 1e-03/1e-05/1e-07/1e-09）
  for k in range(0, 9) {
    let lg = -2.0 - k
    draw.line(P(58, Y(lg)), P(51, Y(lg)), stroke: 0.8pt + ink)
  }
  for (lg, lab) in ((-3, [1e-03]), (-5, [1e-05]), (-7, [1e-07]), (-9, [1e-09])) {
    draw.content(P(38, Y(lg)), text(size: 6.5pt, fill: ink, rotate(-90deg, reflow: true, lab)), anchor: "center")
  }
  draw.content(P(18, 170), text(size: 8pt, rotate(-90deg, reflow: true)[p 值]), anchor: "center")
  // 显著性虚线阈值
  draw.line(P(58, Y(-1.5)), P(404, Y(-1.5)), stroke: (paint: ink, thickness: 0.7pt, dash: "dashed"))
  // 空心圆点
  for (q, lg) in ((1.0, -10.5), (2.0, -5.4), (3.0, -2.55), (4.0, -1.55)) {
    draw.circle(P(X(q), Y(lg)), radius: 2.4pt, fill: white, stroke: 0.7pt + ink)
  }
})
