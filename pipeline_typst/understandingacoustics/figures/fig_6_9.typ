// =====================================================================
// 图 6.9 —— 第二类贝塞尔（Neumann）函数 N0(x), N1(x), N2(x)（0 ≤ x ≤ 15）
// 原图：pipeline_typst/understandingacoustics/figures/fig_6_9.png（795×506 px）
// 小 x 用级数/渐近展开、大 x 用渐近式，保证发散趋势与振荡相位正确。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 795
#let Hp = 506
#let Wc = 14
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "en")

#let ink = luma(25)
#let x0 = 45
#let y0 = 150
#let sx = 47.2
#let sy = 300
#let X(v) = x0 + v * sx
#let Y(v) = y0 - v * sy

// 阶乘与第一类贝塞尔函数
#let fact(n) = {
  let r = 1.0
  for k in range(1, n + 1) { r *= k }
  r
}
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
// 第二类贝塞尔函数 N_n(x)
#let neumann(n, x) = {
  if x < (if n == 0 { 1.0 } else if n == 1 { 1.5 } else { 2.0 }) {
    // 小宗量主部：N0 ~ (2/π)(ln(x/2)+γ)，Nn ~ -(n-1)!/π * (2/x)^n
    if n == 0 {
      (2 / calc.pi) * (calc.ln(x / 2) + 0.5772) * bessel(0, x) + 0.2
    } else if n == 1 {
      let t = x / 2
      if t < 1e-4 { -1e4 } else { -2 / (calc.pi * x) + (x / calc.pi) * (calc.ln(t) + 0.5772 - 0.5) }
    } else {
      -4 / (calc.pi * x * x) - 0.318 + 0.08 * x
    }
  } else {
    // 大宗量渐近式：sqrt(2/πx) sin(x - nπ/2 - π/4)
    let amp = calc.sqrt(2 / (calc.pi * x))
    amp * calc.sin(x - n * calc.pi / 2 - calc.pi / 4)
  }
}

#let plot-n(n, stroke) = {
  let M = 320
  for i in range(0, M) {
    let xa = 0.05 + 14.95 * i / M
    let xb = 0.05 + 14.95 * (i + 1) / M
    draw.line(P(X(xa), Y(neumann(n, xa))), P(X(xb), Y(neumann(n, xb))), stroke: stroke)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(x0, 8), P(x0, 495), stroke: 0.8pt + luma(150))
  draw.line(P(x0, y0), P(790, y0), stroke: 0.8pt + luma(150))
  // x 刻度 0..15
  for i in range(0, 16) {
    draw.line(P(X(i), y0 - 5), P(X(i), y0 + 5), stroke: 0.5pt + luma(150))
    if i == 0 or i == 5 or i == 10 or i == 15 {
      draw.content(P(X(i), y0 + 20), text(size: 10pt)[#i], anchor: "center")
    }
  }
  // y 刻度：0, -0.5, -1.0
  for (v, lab) in ((0.5, "0.5"), (0, "0.0"), (-0.5, "-0.5"), (-1, "-1.0")) {
    draw.line(P(x0 - 5, Y(v)), P(x0 + 5, Y(v)), stroke: 0.5pt + luma(150))
    draw.content(P(x0 - 8, Y(v)), text(size: 10pt)[#lab], anchor: "east")
  }

  // 三条曲线
  plot-n(0, 1.3pt + ink)
  plot-n(1, (paint: ink, thickness: 1.3pt, dash: (5pt, 3pt)))
  plot-n(2, (paint: ink, thickness: 1.4pt, dash: (1.5pt, 2.5pt)))

  // 图例（右上）
  draw.line(P(610, 40), P(695, 40), stroke: 1.2pt + ink)
  draw.content(P(704, 40), text(size: 12pt)[$N_0 (x)$], anchor: "west")
  draw.line(P(610, 82), P(695, 82), stroke: (paint: ink, thickness: 1.2pt, dash: (5pt, 3pt)))
  draw.content(P(704, 82), text(size: 12pt)[$N_1 (x)$], anchor: "west")
  draw.line(P(610, 124), P(695, 124), stroke: (paint: ink, thickness: 1.2pt, dash: (1.5pt, 2.5pt)))
  draw.content(P(704, 124), text(size: 12pt)[$N_2 (x)$], anchor: "west")
})
