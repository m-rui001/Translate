// 图 8.3：频率依赖选择下两种表型的适合度线（蓝实线 w_A 下降、红虚线 w_B 上升）及箭头所示选择方向
#set page(width: 8.52cm, height: 7.08cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 882
#let H = 733
#let u = 8.52 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)
#let blue = rgb("#1f4e79")
#let red = rgb("#b03a2e")

// 双线箭头：两条平行横线 + 空心三角箭头
#let arrow(x0, x1, y, dir) = {
  // dir = -1 向左；dir = +1 向右
  let tip = if dir < 0 { x0 } else { x1 }
  let tail = if dir < 0 { x1 } else { x0 }
  draw.line(P(tail, y - 5.5), P(tip - dir * 6, y - 5.5), stroke: 1.4pt + ink)
  draw.line(P(tail, y + 5.5), P(tip - dir * 6, y + 5.5), stroke: 1.4pt + ink)
  // 空心箭头头部：两条斜翼 + 底边
  draw.line(..(P(tip, y), P(tip - dir * 16, y - 12), P(tip - dir * 16, y + 12)), close: true, stroke: 1.4pt + ink)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 坐标轴 ----
  draw.line(P(23, 10), P(23, 612), stroke: 1.2pt + ink)
  draw.line(P(23, 612), P(863, 612), stroke: 1.2pt + ink)
  for x in (23, 441, 860) { draw.line(P(x, 612), P(x, 600), stroke: 1.2pt + ink) }

  // ---- 适合度线：w_A 蓝实线、w_B 红虚线，交于 p_A = 0.5 ----
  draw.line(P(23, 101), P(860, 401), stroke: 1.6pt + blue)
  draw.line(P(23, 399), P(860, 101), stroke: (paint: red, thickness: 1.6pt, dash: (5pt, 3pt)))

  // 交点实心点
  draw.circle(P(441, 251), radius: 9 * u, fill: ink, stroke: none)

  // ---- 标注 ----
  draw.content(P(680, 395), anchor: "center", text(size: 12.5pt, fill: blue)[$w_A$])
  draw.content(P(755, 208), anchor: "center", text(size: 12.5pt, fill: red)[$w_B$])

  // ---- 选择方向箭头（左：向 0；右：向 1）----
  arrow(217, 253, 119, -1)
  arrow(636, 671, 119, 1)

  draw.content(P(23, 642), anchor: "center", text(size: 11pt, fill: ink)[0])
  draw.content(P(441, 642), anchor: "center", text(size: 11pt, fill: ink)[0.5])
  draw.content(P(858, 642), anchor: "center", text(size: 11pt, fill: ink)[1])
  draw.content(P(440, 706), anchor: "center", text(size: 12pt, fill: ink)[$p_A$])
})
