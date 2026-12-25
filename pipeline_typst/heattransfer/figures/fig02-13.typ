// =====================================================================
// 图 2.13 —— 带凝结与铜壁（可忽略热阻）的圆筒壁热阻网络
// 原图：figures/fig02-13.png（1128×539 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let Hpx = 539
#let u = W / 1128
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(1128, 539), fill: white, stroke: none)

  let xL = 130
  let xR = 620
  let yT = 110
  let yB = 400
  // 回路框架
  draw.line(P(xL, yT), P(300, yT), stroke: 2pt)
  draw.line(P(380, yT), P(xR, yT), stroke: 2pt)
  draw.line(P(xR, yT), P(xR, 130), stroke: 2pt)
  draw.line(P(xR, 200), P(xR, 240), stroke: 2pt)
  draw.line(P(xR, 310), P(xR, 360), stroke: 2pt)
  draw.line(P(xR, 360), P(xR, yB), stroke: 2pt)
  draw.line(P(xL, yB), P(250, yB), stroke: 2pt)
  draw.line(P(330, yB), P(xR, yB), stroke: 2pt)
  draw.line(P(xL, yT), P(xL, 205), stroke: 2pt)
  draw.line(P(xL, 270), P(xL, yB), stroke: 2pt)

  // 电池
  for i in range(4) {
    let y = 212 + i * 18
    let w = if calc.rem(i, 2) == 0 { 60 } else { 34 }
    draw.line(P(xL - w / 2, y), P(xL + w / 2, y), stroke: 2.6pt)
  }
  draw.content(P(xL - 38, 245), text(size: fs(22))[$Delta T$], anchor: "east")

  // 顶部凝结热阻（锯齿 + 标注 negligible）
  let pts1 = ()
  for i in range(11) {
    let x = 300 + 80 * i / 10
    let dy = if calc.rem(i, 2) == 1 { -14 } else { 0 }
    pts1.push(P(x, yT + dy))
  }
  draw.line(..pts1, stroke: 2pt)
  draw.content(P(230, 75), text(size: fs(21))[$R_("tcondensation") = "可忽略"$], anchor: "west")

  // 右上铜壁热阻
  let pts2 = ()
  for i in range(11) {
    let y = 200 - 70 * i / 10
    let dx = if calc.rem(i, 2) == 1 { 14 } else { 0 }
    pts2.push(P(xR + dx, 130 + 70 * i / 10))
  }
  draw.line(..pts2, stroke: 2pt)
  draw.content(P(xR + 30, 168), text(size: fs(21))[$R_("tcu") = "可忽略"$], anchor: "west")

  // 右下导热热阻
  let pts3 = ()
  for i in range(11) {
    let y = 310 - 70 * i / 10
    let dx = if calc.rem(i, 2) == 1 { 14 } else { 0 }
    pts3.push(P(xR + dx, 240 + 70 * i / 10))
  }
  draw.line(..pts3, stroke: 2pt)
  draw.content(P(xR + 30, 280), text(size: fs(21))[$R_("tcond") = ln(r_o \/ r_i) / (2 pi k_("mag"))$], anchor: "west")

  // 底部对流热阻
  let pts4 = ()
  for i in range(11) {
    let x = 250 + 80 * i / 10
    let dy = if calc.rem(i, 2) == 1 { -14 } else { 0 }
    pts4.push(P(x, yB + dy))
  }
  draw.line(..pts4, stroke: 2pt)
  draw.content(P(150, 465), text(size: fs(21))[$R_("tconv") = 1 \/ 2 pi r_o overline(h)$], anchor: "west")
})
