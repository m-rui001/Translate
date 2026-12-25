// =====================================================================
// 图 6.8 —— 第一类贝塞尔函数 J0(x), J1(x), J2(x)（0 ≤ x ≤ 15）
// 原图：pipeline_typst/understandingacoustics/figures/fig_6_8.png（655×475 px）
// 曲线由幂级数直接计算，保证零点/极值与数学函数一致。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 655
#let Hp = 475
#let Wc = 12.5
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "en")

#let ink = luma(25)
#let x0 = 12
#let y0 = 310
#let sx = 41.9
#let sy = 290
#let X(v) = x0 + v * sx
#let Y(v) = y0 - v * sy

// 阶乘
#let fact(n) = {
  let r = 1.0
  for k in range(1, n + 1) { r *= k }
  r
}
// 第一类贝塞尔函数 J_n(x) 的幂级数
#let bessel(n, x) = {
  let s = 0.0
  for k in range(0, 22) {
    let p = x / 2
    let term = if p == 0 {
      if 2 * k + n == 0 { 1.0 } else { 0.0 }
    } else {
      calc.pow(p, 2 * k + n) / (fact(k) * fact(k + n))
    }
    if calc.rem(k, 2) == 0 { s += term } else { s -= term }
  }
  s
}

// 绘制一条 J_n 曲线
#let plot-bessel(n, stroke) = {
  let M = 300
  for i in range(0, M) {
    let xa = 15 * i / M
    let xb = 15 * (i + 1) / M
    draw.line(P(X(xa), Y(bessel(n, xa))), P(X(xb), Y(bessel(n, xb))), stroke: stroke)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(x0, 4), P(x0, 470), stroke: 0.7pt + luma(140))
  draw.line(P(x0, y0), P(650, y0), stroke: 0.7pt + luma(140))
  // x 刻度与标注
  for (v, lab) in ((0, "0"), (5, "5"), (10, "10"), (15, "15")) {
    draw.line(P(X(v), y0 - 5), P(X(v), y0 + 5), stroke: 0.6pt + luma(140))
    draw.content(P(X(v) + 4, y0 + 20), text(size: 9pt)[#lab], anchor: "center")
  }
  // y 刻度
  for v in (1, 0, -0.5) {
    draw.line(P(x0 - 5, Y(v)), P(x0 + 5, Y(v)), stroke: 0.6pt + luma(140))
  }
  draw.content(P(x0 + 8, y0 + 20), text(size: 9pt)[0], anchor: "west")

  // 曲线
  plot-bessel(0, 1.4pt + ink)
  plot-bessel(1, (paint: ink, thickness: 1.4pt, dash: (5pt, 3pt)))
  plot-bessel(2, (paint: ink, thickness: 1.5pt, dash: (1.5pt, 2.5pt)))

  // 图例（右上）
  draw.content(P(300, 45), text(size: 12pt)[$J_0 (x)$], anchor: "west")
  draw.line(P(223, 45), P(295, 45), stroke: 1.2pt + ink)
  draw.content(P(300, 98), text(size: 12pt)[$J_1 (x)$], anchor: "west")
  draw.line(P(223, 98), P(295, 98), stroke: (paint: ink, thickness: 1.2pt, dash: (5pt, 3pt)))
  draw.content(P(300, 152), text(size: 12pt)[$J_2 (x)$], anchor: "west")
  draw.line(P(223, 152), P(295, 152), stroke: (paint: ink, thickness: 1.2pt, dash: (1.5pt, 2.5pt)))
})
