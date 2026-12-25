// =====================================================================
// 图 2.9 —— 通电电阻棒（长度 L、截面积 A）的焦耳热与导热类比
// 原图：figures/fig02-09.png（1131×610 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let Hpx = 610
#let u = W / 1131
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(1131, 610), fill: white, stroke: none)

  // 电阻棒外形（长圆柱）
  let x0 = 160
  let x1 = 930
  let cy = 265
  let ry = 38
  // 棒身矩形
  draw.line(P(x0, cy - ry), P(x1, cy - ry), stroke: 2pt)
  draw.line(P(x0, cy + ry), P(x1, cy + ry), stroke: 2pt)
  // 左端椭圆
  draw.arc(P(x0, cy), radius: ry * u * 1cm, start: 90deg, stop: 270deg, stroke: 2pt)
  // 右端椭圆
  draw.arc(P(x1, cy), radius: ry * u * 1cm, start: -90deg, stop: 90deg, stroke: 2pt)
  // 表面阴影小点
  for i in range(40) {
    let x = x0 + 30 + calc.rem(i * 19, 720)
    let y = cy + ry - 6 + calc.rem(i * 7, 10)
    draw.circle(P(x, y), radius: 1.4 * u * 1cm, fill: black, stroke: none)
  }
  draw.content(P(555, cy + 3), text(size: fs(26))[电阻], anchor: "center")

  // 截面积 A（斜线填充的小椭圆）
  let ax = 400
  draw.arc(P(ax, cy), radius: ry * u * 1cm, start: 0deg, stop: 180deg, stroke: 1.4pt)
  draw.line(P(ax, cy - ry), P(ax, cy + ry), stroke: 1.4pt)
  // 填充斜线
  for i in range(-3, 4) {
    draw.line(P(ax - 35 + i * 12, cy - ry + 5), P(ax - 10 + i * 12, cy + ry - 5), stroke: 1.0pt)
  }
  // A 引线
  draw.line(P(ax - 25, cy + 35), P(235, 380), stroke: 1.6pt)
  draw.line(P(235, 380), P(190, 380), stroke: 1.6pt)
  draw.content(P(180, 380), text(size: fs(24))[$A$], anchor: "east")

  // 长度 L 尺寸线
  draw.line(P(x0, 145), P(x1, 145), stroke: 1.6pt)
  draw.line(P(x0, 145), P(x0 + 24, 136), stroke: 1.6pt)
  draw.line(P(x0, 145), P(x0 + 24, 154), stroke: 1.6pt)
  draw.line(P(x1, 145), P(x1 - 24, 136), stroke: 1.6pt)
  draw.line(P(x1, 145), P(x1 - 24, 154), stroke: 1.6pt)
  // 延伸线
  draw.line(P(x0, 140), P(x0, 225), stroke: 1.2pt)
  draw.line(P(x1, 140), P(x1, 225), stroke: 1.2pt)
  draw.content(P(560, 125), text(size: fs(26))[$L$], anchor: "center")

  // 导线回路（左线向上接棒左端，右线向下接电池）
  draw.line(P(x0 - ry, cy), P(60, cy), stroke: 2pt)
  draw.line(P(60, cy), P(60, 500), stroke: 2pt)
  draw.line(P(60, 500), P(560, 500), stroke: 2pt)
  draw.line(P(x1 + ry, cy), P(1010, cy), stroke: 2pt)
  draw.line(P(1010, cy), P(1010, 500), stroke: 2pt)
  draw.line(P(1010, 500), P(660, 500), stroke: 2pt)
  // 电池
  for i in range(4) {
    let x = 570 + i * 24
    let h = if calc.rem(i, 2) == 0 { 56 } else { 30 }
    draw.line(P(x, 500 - h / 2), P(x, 500 + h / 2), stroke: 3pt)
  }
  draw.content(P(615, 565), text(size: fs(25))[$Delta V$], anchor: "center")

  // 电流 I 箭头（弯曲）
  draw.line(P(820, 355), P(920, 355), stroke: 2.2pt)
  draw.line(P(820, 355), P(845, 346), stroke: 2.2pt)
  draw.line(P(820, 355), P(845, 364), stroke: 2.2pt)
  draw.content(P(770, 345), text(size: fs(25))[$I$], anchor: "east")
  // 右侧弯曲电流路径
  draw.line(..(P(930, 345), P(990, 360), P(995, 420), P(950, 430)), curve: "catmull-rom", stroke: 2pt)
  draw.line(P(950, 430), P(975, 420), stroke: 2pt)
  draw.line(P(950, 430), P(975, 440), stroke: 2pt)
})
