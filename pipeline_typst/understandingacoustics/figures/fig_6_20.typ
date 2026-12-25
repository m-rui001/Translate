// =====================================================================
// 图 6.20 —— 修正贝塞尔函数 I0, I1, K0, K1 随 x 的变化曲线
// 原图：pipeline_typst/understandingacoustics/figures/fig_6_20.png（463×398 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 463
#let Hp = 398
#let Wc = 10
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "en")

#let ink = luma(20)
#let x0 = 38
#let yb = 372
#let x1 = 428
#let yt = 14
#let xmax = 4.4
#let ymax = 3.6
#let X(v) = x0 + v / xmax * (x1 - x0)
#let Y(v) = yb - v / ymax * (yb - yt)

#let fact(n) = {
  let r = 1.0
  for k in range(1, n + 1) { r *= k }
  r
}
#let bessel-i(n, x) = {
  let s = 0.0
  for k in range(0, 24) {
    let p = x / 2
    let term = if p == 0 {
      if 2 * k + n == 0 { 1.0 } else { 0.0 }
    } else {
      calc.pow(p, 2 * k + n) / (fact(k) * fact(k + n))
    }
    s += term
  }
  s
}
#let bessel-k(n, x) = {
  if x < 0.35 {
    if n == 0 { -calc.ln(x / 2) - 0.5772 } else { 1 / x + 0.2 }
  } else {
    let corr = if n == 0 { 1 - 1 / (8 * x) + 9 / (128 * x * x) } else { 1 + 3 / (8 * x) - 15 / (128 * x * x) }
    calc.sqrt(calc.pi / (2 * x)) * calc.exp(-x) * corr
  }
}

#let plot-fn(f, xa, xb, stroke) = {
  let M = 240
  for i in range(0, M) {
    let v1 = xa + (xb - xa) * i / M
    let v2 = xa + (xb - xa) * (i + 1) / M
    let y1 = f(v1)
    let y2 = f(v2)
    if y1 >= 0 and y1 <= ymax + 0.1 and y2 >= 0 and y2 <= ymax + 0.1 {
      draw.line(P(X(v1), Y(y1)), P(X(v2), Y(y2)), stroke: stroke)
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(x0, yb), P(x1 + 14, yb), stroke: 0.8pt + ink)
  draw.line(P(x0, yt), P(x0, yb), stroke: 0.8pt + ink)
  // 坐标轴箭头
  draw.line(P(x1 + 14, yb), P(x1 + 2, yb - 5), stroke: 0.8pt + ink)
  draw.line(P(x1 + 14, yb), P(x1 + 2, yb + 5), stroke: 0.8pt + ink)
  // 刻度（无数字）
  for i in range(1, 5) {
    draw.line(P(X(i), yb - 5), P(X(i), yb + 5), stroke: 0.6pt + ink)
  }
  for j in range(0, 4) {
    draw.line(P(x0 - 5, Y(j)), P(x0 + 5, Y(j)), stroke: 0.6pt + ink)
  }

  // 四条曲线
  plot-fn(x => bessel-i(0, x), 0.0, 2.4, 1.2pt + ink)
  plot-fn(x => bessel-i(1, x), 0.0, 3.0, (paint: ink, thickness: 1.2pt, dash: (1.5pt, 2.5pt)))
  plot-fn(x => bessel-k(0, x), 0.05, 4.3, (paint: ink, thickness: 1.2pt, dash: (5pt, 3pt)))
  plot-fn(x => bessel-k(1, x), 0.05, 4.3, (paint: ink, thickness: 1.2pt, dash: (6pt, 3pt, 1.5pt, 3pt)))

  // 图例
  draw.line(P(100, 26), P(145, 26), stroke: 1.2pt + ink)
  draw.content(P(152, 26), text(size: 11pt)[$I_0 (x)$], anchor: "west")
  draw.line(P(100, 62), P(145, 62), stroke: (paint: ink, thickness: 1.2pt, dash: (1.5pt, 2.5pt)))
  draw.content(P(152, 62), text(size: 11pt)[$I_1 (x)$], anchor: "west")
  draw.line(P(100, 98), P(145, 98), stroke: (paint: ink, thickness: 1.2pt, dash: (5pt, 3pt)))
  draw.content(P(152, 98), text(size: 11pt)[$K_0 (x)$], anchor: "west")
  draw.line(P(100, 134), P(145, 134), stroke: (paint: ink, thickness: 1.2pt, dash: (6pt, 3pt, 1.5pt, 3pt)))
  draw.content(P(152, 134), text(size: 11pt)[$K_1 (x)$], anchor: "west")
})
