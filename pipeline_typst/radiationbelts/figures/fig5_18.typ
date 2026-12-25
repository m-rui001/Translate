// =====================================================================
// 图 5.18 —— 磁层顶激发的快压缩磁声波与环向剪切阿尔芬波耦合（CeTZ 重绘）
// 原图：pipeline_typst/radiationbelts/figures/fig5_18.png（787×445 px）
// 右端地球（半黑半白）；三条闭合磁力线；蓝色箭头 = 环向模（沿赤道面），
// 品红箭头 = 压缩模（沿磁力线）；左上方标 Toroidal mode，左下方标 Compressional mode。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 787
#let H = 445
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)

#let cblue = rgb("#2f5fb5")
#let cmag = rgb("#c02a7a")

#canvas({
  bg(W, H, u)

  // 地球（右端，半黑半白）
  let ex = 705
  let ey = 225
  circ(ex, ey, 52, u, fill: white, color: ink, w: lw(1.4, u))
  let half = ()
  for k in range(0, 19) {
    let a = -90deg + k * 10deg
    half.push((ex + 52 * calc.cos(a), ey + 52 * calc.sin(a)))
  }
  poly(half, u, fill: ink, color: ink, w: 0.1pt)

  // 三条闭合磁力线（从地球向北/向南延伸的椭圆弧）
  for (rx, ry) in ((120, 80), (285, 105), (425, 128)) {
    oval(ex - rx - 20, ey, rx, ry, u, fill: none, color: ink, w: lw(1.2, u))
  }

  // 环向模：蓝色水平箭头（沿赤道面，向右）
  arrow((80, ey), (210, ey), u, color: cblue, w: lw(2.2, u), scale: 0.9)
  arrow((265, ey), (420, ey), u, color: cblue, w: lw(2.2, u), scale: 0.9)
  arrow((490, ey), (650, ey), u, color: cblue, w: lw(2.2, u), scale: 0.9)

  // 压缩模：品红箭头沿磁力线向外/向内
  for (x, y1, y2) in ((210, 150, 190), (210, 300, 260), (420, 125, 165), (420, 325, 285),
                      (545, 105, 145), (545, 345, 305)) {
    arrow((x, y1), (x, y2), u, color: cmag, w: lw(1.8, u), scale: 0.8)
  }

  // 文字标注
  draw.content(P(190, 72, u), anchor: "center", text(font: pfont, size: 12pt, fill: cblue)[环向模])
  draw.content(P(210, 385, u), anchor: "center", text(font: pfont, size: 12pt, fill: cmag)[压缩模])
})
