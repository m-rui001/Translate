// 图 7.4：抛物线 X = V(x2 - x1^2) 的偏移判别式有三个实分支：
//   抛物线本身（蓝）、代数中轴 M_X（红，x1 = 0）、
//   ED 判别式/渐屈线 Sigma_X（黄，-27 x1^2 + 2(2 x2 - 1)^3 = 0）。
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：与原图 (660, 405) 同比例
#let W = 11.0
#let H = 11.0 * 405 / 660
#let u = W / 660
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)

#let ink = rgb("#1c1c1b")
#let blue = rgb("#009ee3")
#let red = rgb("#e30513")
#let yellow = rgb("#ffdd00")

// 原图像素坐标的原点与比例尺
#let ox = 327.0
#let oy = 325.0
#let s = 48.7

#let px(x) = ox + s * x
#let py(y) = oy - s * y

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt, lang: "zh", region: "cn")
#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(660, 405), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(px(-6), py(-1)), P(px(6), py(-1)), stroke: (paint: ink, thickness: 1.6pt))
  draw.line(P(px(-6), py(-1)), P(px(-6), py(6)), stroke: (paint: ink, thickness: 1.6pt))
  // x 轴刻度：朝内（向上）
  for t in (-6, -4, -2, 0, 2, 4, 6) {
    draw.line(P(px(t), py(-1)), P(px(t), py(-1) + 0.13 * s), stroke: (paint: ink, thickness: 1.3pt))
    draw.content(P(px(t), py(-1) + 0.52 * s), text(size: 9.5pt, fill: ink)[#t], anchor: "center")
  }
  // y 轴刻度：朝内（向右）
  for t in (-1, 0, 1, 2, 3, 4, 5, 6) {
    draw.line(P(px(-6), py(t)), P(px(-6) + 0.13 * s, py(t)), stroke: (paint: ink, thickness: 1.3pt))
    draw.content(P(px(-6) - 0.22 * s, py(t)), text(size: 9.5pt, fill: ink)[#t], anchor: "east")
  }

  // 蓝色抛物线：x2 = x1^2（绘制到 y = 6 处）
  let par = ()
  for i in range(121) {
    let x = -2.45 + 4.90 * i / 120
    par.push(P(px(x), py(x * x)))
  }
  draw.line(..par, stroke: (paint: blue, thickness: 1.7pt))

  // 红色代数中轴：x1 = 0
  draw.line(P(px(0), py(-1)), P(px(0), py(6)), stroke: (paint: red, thickness: 1.7pt))

  // 黄色 ED 判别式：x2 = 1/2 + (13.5)^(1/3) |x1|^(2/3) / 2
  let evo = ()
  for i in range(241) {
    let x = -6.0 + 12.0 * i / 240
    let y = 0.5 + 0.5 * calc.pow(13.5, 1.0 / 3.0) * calc.pow(calc.abs(x), 2.0 / 3.0)
    evo.push(P(px(x), py(y)))
  }
  draw.line(..evo, stroke: (paint: yellow, thickness: 1.7pt))
})
