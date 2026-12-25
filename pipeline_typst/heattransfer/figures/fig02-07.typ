// =====================================================================
// 图 2.7 —— 平壁导热问题及其温度分布解答
// 原图：figures/fig02-07.png（1521×759 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let Hpx = 759
#let u = W / 1521
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(1521, 759), fill: white, stroke: none)

  // ======================= Problem =======================
  let x0 = 150
  let x1 = 390
  let y0 = 175
  let y1 = 520
  // 平壁斜线填充
  for i in range(-2, 14) {
    let xa = x0 + i * 38
    let xs = calc.max(x0, xa)
    let ys = y0 + (xs - xa)
    let xe = calc.min(x1, xa + (y1 - y0))
    let ye = y0 + (xe - xa)
    if xe > xs {
      draw.line(P(xs, ys), P(xe, ye), stroke: 1.2pt)
    }
  }
  // 左右表面与底边
  draw.line(P(x0, y0), P(x0, y1), stroke: 3pt)
  draw.line(P(x1, y0), P(x1, y1), stroke: 3pt)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.8pt)
  // x 轴
  draw.line(P(110, y1), P(530, y1), stroke: 2pt)
  draw.line(P(530, y1), P(506, y1 - 8), stroke: 2pt)
  draw.line(P(530, y1), P(506, y1 + 8), stroke: 2pt)
  draw.content(P(555, y1), text(size: fs(24))[$x$], anchor: "center")
  draw.content(P(x0, y1 + 35), text(size: fs(22))[0], anchor: "center")
  draw.content(P(x1, y1 + 35), text(size: fs(22))[$L$], anchor: "center")

  // T1/T2 引出点
  draw.circle(P(x0, 330), radius: 8 * u * 1cm, fill: black, stroke: none)
  draw.line(P(x0 - 8, 330), P(105, 305), stroke: 1.4pt)
  draw.line(P(105, 305), P(70, 305), stroke: 1.4pt)
  draw.content(P(65, 305), text(size: fs(24))[$T_1$], anchor: "east")
  draw.circle(P(x1, 410), radius: 8 * u * 1cm, fill: black, stroke: none)
  draw.line(P(x1 + 8, 410), P(455, 435), stroke: 1.4pt)
  draw.line(P(455, 435), P(490, 435), stroke: 1.4pt)
  draw.content(P(495, 435), text(size: fs(24))[$T_2$], anchor: "west")

  draw.content(P(270, 700), text(size: fs(24))[问题], anchor: "center")

  // ======================= Solution =======================
  // 坐标轴
  draw.line(P(650, 520), P(650, 190), stroke: 2pt)
  draw.line(P(650, 520), P(1250, 520), stroke: 2pt)
  draw.line(P(650, 190), P(642, 210), stroke: 2pt)
  draw.line(P(650, 190), P(658, 210), stroke: 2pt)
  draw.line(P(1250, 520), P(1226, 512), stroke: 2pt)
  draw.line(P(1250, 520), P(1226, 528), stroke: 2pt)
  draw.content(P(630, 175), text(size: fs(24))[$T$], anchor: "center")
  draw.content(P(1275, 520), text(size: fs(24))[$x$], anchor: "center")
  draw.content(P(650, 555), text(size: fs(22))[0], anchor: "center")
  draw.content(P(960, 555), text(size: fs(22))[$L$], anchor: "center")

  // 温度直线：从 (650,T1) 到 (960,T2)
  draw.line(P(650, 255), P(960, 470), stroke: 2.2pt)
  // T1 标注
  draw.content(P(625, 255), text(size: fs(24))[$T_1$], anchor: "east")
  draw.line(P(650, 255), P(690, 255), stroke: 1.2pt)
  // T2 标注
  draw.line(P(960, 470), P(1010, 470), stroke: 1.2pt)
  draw.content(P(1020, 470), text(size: fs(24))[$T_2$], anchor: "west")
  draw.line(P(960, 470), P(960, 495), stroke: 1.2pt)

  // 公式引线
  draw.line(P(820, 360), P(890, 285), stroke: 1.4pt)
  draw.line(P(890, 285), P(925, 285), stroke: 1.4pt)
  draw.content(P(935, 285), text(size: fs(24))[$T = T_1 - (T_1 - T_2) / L thin x$], anchor: "west")

  draw.content(P(950, 700), text(size: fs(24))[解], anchor: "center")
})
