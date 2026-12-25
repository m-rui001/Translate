// 图 10.11：三点立方核（tricube-like 核），|x|≈0 处宽阔平台，在 |x|=1 处平滑衰减到零
#set page(width: 12cm, height: (12 * 378 / 414) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 414
#let H = 378
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
// 横轴 -1..1 映射到 px58..404；纵轴 0..1 映射到 px319..9
#let X(x) = 231.0 + x * 173.0
#let Y(y) = 319.0 - y * 310.0
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  draw.rect(P(58, 9), P(404, 319), stroke: 0.8pt + ink)
  // 平顶部分 |x| <= 0.45，outside 用余弦平滑降到 0（|x|=1）
  let pts = ()
  for i in range(0, 241) {
    let x = -1.0 + i * (2.0 / 240)
    let a = calc.abs(x)
    let y = if a <= 0.45 { 1.0 } else { 0.5 * (1 + calc.cos(calc.pi * (a - 0.45) / 0.55)) }
    pts.push(P(X(x), Y(y)))
  }
  draw.line(..pts, stroke: 0.9pt + ink)
})
