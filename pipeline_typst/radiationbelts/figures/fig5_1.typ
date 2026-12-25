// =====================================================================
// 图 5.1 —— 等离子体不稳定性的分布函数判据（CeTZ 重绘）
// 原图：pipeline_typst/radiationbelts/figures/fig5_1.png（787×653 px）
// 纵轴 f(v_z²)，横轴 v_z²；实线为带小鼓包的分布；两条虚线之间标
// unstable region（∂f/∂v_z² > 0 的不稳定区），鼓包峰位标 V0²。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 787
#let H = 653
#let u = 12 / W
#set page(width: 12cm, height: H * u * 1cm, margin: 0pt)

#canvas({
  bg(W, H, u)

  // 坐标轴
  arrow((55, 555), (755, 555), u, color: ink, w: lw(1.8, u), scale: 0.9)
  arrow((55, 555), (55, 38), u, color: ink, w: lw(1.8, u), scale: 0.9)
  draw.content(P(60, 55, u), anchor: "west", text(font: sfont, size: 10pt)[$f(v_z^2)$])
  draw.content(P(738, 605, u), anchor: "center", text(font: sfont, size: 10pt)[$v_z^2$])

  // 分布曲线（主下降 + 小鼓包）
  let pts = (
    (55, 110), (130, 108), (200, 140), (270, 235), (330, 345), (395, 455),
    (455, 505), (520, 490), (575, 425), (625, 410), (668, 425), (700, 485), (735, 520),
  )
  curve(pts, u, color: ink, w: lw(1.9, u))

  // 不稳定区两条竖虚线
  draw.line(P(435, 165, u), P(435, 555, u), stroke: (paint: ink, thickness: lw(1.2, u), dash: (7pt, 5pt)))
  draw.line(P(668, 165, u), P(668, 555, u), stroke: (paint: ink, thickness: lw(1.2, u), dash: (7pt, 5pt)))
  draw.content(P(555, 200, u), anchor: "center", text(font: pfont, size: 10pt)[不稳定])
  draw.content(P(555, 226, u), anchor: "center", text(font: pfont, size: 10pt)[区域])
  // V0^2 标注（位于第二虚线下方）
  draw.content(P(668, 590, u), anchor: "center", text(font: sfont, size: 11pt)[$V_0^2$])
})
