// =====================================================================
// 图 3.5 —— 作为能量函数的麦克斯韦分布与 kappa 分布（CeTZ 重绘）
// 原图：pipeline_typst/radiationbelts/figures/fig3_5.png（787×566 px）
// 纵轴 log(J)，横轴 log(W)；实线为 Maxwellian distribution（高能端指数截断），
// 虚线为 Kappa-distribution（高能端幂律长尾）；虚线处标注 log(W0)。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 787
#let H = 566
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)

#canvas({
  bg(W, H, u)

  let x0 = 105
  let y0 = 108
  let x1 = 700
  let yb = 520

  // 坐标轴
  arrow((x0, yb), (x1 + 12, yb), u, color: ink, w: lw(1.8, u), scale: 0.9)
  arrow((x0, yb), (x0, y0 - 10), u, color: ink, w: lw(1.8, u), scale: 0.9)
  rtxt(52, 365, u, text(font: sfont, size: 18pt)[log (J)])
  draw.content(P(500, 552, u), anchor: "center", text(font: sfont, size: 18pt)[log (W)])
  draw.content(P(250, 558, u), anchor: "center", text(font: sfont, size: 17pt)[log (W#sub[0])])

  // 竖直虚线：peak / W0 位置
  draw.line(P(270, yb, u), P(270, 150, u), stroke: (paint: rgb("#555555"), thickness: lw(1.1, u), dash: (4pt, 3pt)))

  // Maxwell 曲线：先升后陡降
  let maxw = (
    (150, 280), (185, 230), (220, 185), (250, 160), (270, 152), (300, 158),
    (335, 180), (370, 215), (405, 265), (440, 325), (470, 385), (495, 445), (512, 505),
  )
  curve(maxw, u, color: ink, w: lw(2.2, u))

  // Kappa 曲线：从 Maxwell 的转折点分叉，斜率较缓的虚线
  let kappa = (
    (405, 270), (445, 320), (490, 380), (540, 445), (590, 500), (620, 535),
  )
  curve(kappa, u, color: ink, w: lw(2.0, u), dash: (7pt, 5pt))

  // 标注与箭头
  draw.content(P(470, 50, u), anchor: "center", text(font: sfont, size: 18pt, weight: "bold")[Maxwell 分布])
  arrow((420, 80), (345, 180), u, color: ink, w: lw(1.8, u), scale: 0.9)
  draw.content(P(640, 300, u), anchor: "center", text(font: sfont, size: 17pt, weight: "bold")[Kappa 分布])
  arrow((600, 360), (500, 420), u, color: ink, w: lw(1.8, u), scale: 0.9)
})
