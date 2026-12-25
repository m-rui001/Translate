// =====================================================================
// 图 7.1 —— 静水压强分布：竖直壁面（左）与水平底面（右）
// 原图：figures/fig7.1.png（791×234）
// 左：竖直墙上三角形分布的红色压力箭头；右：水平底面上均匀的红色压力箭头。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 791
#let H = 234
#let k = kit(W, H, wcm: 14.0)
#let (P, arr, txt, curve, u) = (k.P, k.arr, k.txt, k.curve, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let red = rgb("#e02020")
#let blue = rgb("#1f77b4")

// 地面剖面线（y0 为地面线，x0..x1）
#let ground(x0, x1, y0) = {
  draw.line(P(x0, y0), P(x1, y0), stroke: st(ink, 2.0pt))
  let x = x0 + 4
  while x < x1 - 8 {
    draw.line(P(x, y0 + 2), P(x + 12, y0 + 16), stroke: st(ink, 1.2pt))
    draw.line(P(x + 12, y0 + 2), P(x, y0 + 16), stroke: st(ink, 1.2pt))
    x += 17
  }
}
// 水面三角符号
#let wtri(x, y) = {
  draw.line(P(x - 11, y - 10), P(x + 11, y - 10), P(x, y + 3), close: true,
    fill: blue, stroke: st(blue, 0.8pt))
  draw.line(P(x - 8, y + 6), P(x + 8, y + 6), stroke: st(blue, 1.0pt))
  draw.line(P(x - 5, y + 10), P(x + 5, y + 10), stroke: st(blue, 1.0pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左图：竖直墙面 =================
  // 水面
  draw.line(P(0, 45), P(385, 45), stroke: st(blue, 1.8pt))
  wtri(165, 45)
  ground(0, 420, 188)
  // 竖直墙
  draw.line(P(381, 22), P(381, 188), stroke: st(ink, 6.0pt))

  // 三角形压力分布
  draw.line(P(280, 188), P(371, 45), stroke: st(red, 2.0pt))
  draw.line(P(280, 188), P(371, 188), stroke: st(red, 2.0pt))
  for i in range(0, 10) {
    let t = i / 9
    let y = 188 - t * 143
    let xs = 280 + t * 91
    draw.line(P(xs, y), P(369, y), stroke: st(red, 2.2pt),
      mark: (end: "triangle", scale: 0.65, fill: red))
  }
  txt(250, 162, [$p = rho g h$], size: 17pt)

  // 深度尺寸 h、h'、z
  draw.line(P(78, 45), P(78, 188), stroke: st(ink, 1.6pt))
  draw.line(P(66, 54), P(90, 36), stroke: st(ink, 2.0pt))
  draw.line(P(66, 197), P(90, 179), stroke: st(ink, 2.0pt))
  txt(64, 120, [$h$], size: 15pt)
  // h'：自水面至 z 平面
  draw.line(P(135, 45), P(135, 100), stroke: st(ink, 2.4pt),
    mark: (end: "triangle", scale: 0.9, fill: ink))
  txt(152, 62, [$h'$], size: 15pt)
  // z：自水底向上
  draw.line(P(135, 188), P(135, 138), stroke: st(ink, 2.4pt),
    mark: (end: "triangle", scale: 0.9, fill: ink))
  txt(152, 152, [$z$], size: 15pt)

  // ================= 右图：水平底面 =================
  draw.line(P(420, 45), P(925, 45), stroke: st(blue, 1.8pt))
  wtri(615, 45)
  ground(420, 791, 188)
  // 均匀向下的压力箭头
  for xx in (484, 515, 548, 580, 615, 650, 685, 720, 755, 790, 825, 860, 895) {
    draw.line(P(xx, 50), P(xx, 182), stroke: st(red, 2.4pt),
      mark: (end: "triangle", scale: 0.75, fill: red))
  }
  txt(512, 162, [$p = rho g h$], size: 17pt)

  // 深度 h
  draw.line(P(920, 45), P(920, 188), stroke: st(ink, 1.6pt))
  draw.line(P(908, 54), P(932, 36), stroke: st(ink, 2.0pt))
  draw.line(P(908, 197), P(932, 179), stroke: st(ink, 2.0pt))
  txt(905, 120, [$h$], size: 15pt)
})
