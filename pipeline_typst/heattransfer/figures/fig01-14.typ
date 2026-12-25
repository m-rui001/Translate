// =====================================================================
// 图 1.14 —— 入射辐射能流在表面上的吸收、反射与透射
// 原图：figures/fig01-14.png（1088×657 px）
// 关系：αq 吸收 + ρq 反射 + τq 透射
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let Hpx = 657
#let u = W / 1088
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(1088, 657), fill: white, stroke: none)

  // 平板（上下表面平行，左右波浪断口）
  let y0 = 350
  let y1 = 445
  draw.line(P(120, y0), P(980, y0), stroke: 2.2pt)
  draw.line(P(120, y1), P(980, y1), stroke: 2.2pt)
  // 左侧波浪断口
  draw.line(
    ..(P(120, y0), P(105, y0 + 20), P(125, y0 + 45), P(105, y0 + 70), P(120, y1)),
    curve: "catmull-rom", stroke: 2.2pt,
  )
  // 右侧波浪断口
  draw.line(
    ..(P(980, y0), P(995, y0 + 20), P(975, y0 + 45), P(995, y0 + 70), P(980, y1)),
    curve: "catmull-rom", stroke: 2.2pt,
  )

  // 入射能量流（粗箭头，从左上射向平板）
  let ix = 540
  let iy = 335
  draw.line(P(260, 120), P(ix, iy), stroke: 3.4pt)
  draw.line(P(ix, iy), P(500, 305), stroke: 3.4pt)
  draw.line(P(ix, iy), P(520, 330), stroke: 3.4pt)
  draw.content(P(360, 100), text(size: fs(26))[$q thin W \\/ m^2$], anchor: "west")
  draw.content(P(390, 165), text(size: fs(24))[（入射），], anchor: "west")
  draw.content(P(390, 200), text(size: fs(24))[能流], anchor: "west")
  draw.content(P(390, 235), text(size: fs(24))[], anchor: "west")

  // 反射（粗虚线，向右上）
  let rx = 540
  let ry = 330
  draw.line(P(rx, ry), P(870, 120), stroke: (paint: black, thickness: 3pt, dash: "dashed"))
  draw.line(P(870, 120), P(840, 132), stroke: 3pt)
  draw.line(P(870, 120), P(842, 150), stroke: 3pt)
  draw.content(P(760, 185), text(size: fs(25))[$rho q$（反射）], anchor: "west")

  // 透射（粗虚线，向右下）
  draw.line(P(rx + 20, ry + 15), P(860, 560), stroke: (paint: black, thickness: 3pt, dash: "dashed"))
  draw.line(P(860, 560), P(840, 538), stroke: 3pt)
  draw.line(P(860, 560), P(832, 548), stroke: 3pt)
  draw.content(P(760, 590), text(size: fs(25))[$tau q$（透射）], anchor: "west")

  // 吸收（平板内）
  draw.content(P(210, 405), text(size: fs(26))[$alpha q$（吸收）], anchor: "west")
  // 表面处的吸收散射短箭头
  for i in range(-2, 3) {
    let a = i * 0.35
    draw.line(P(ix, iy), P(ix + 42 * calc.cos(a), iy + 42 * calc.sin(a) + 10), stroke: 2.6pt)
  }
})
