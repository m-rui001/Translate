// =====================================================================
// 图 8.26 —— 一维管中声压与体积速度分布（左：低频模态；右：高阶模态）
// 原图：pipeline_typst/understandingacoustics/figures/fig_8_26.png（1118×348 px）
// 三条曲线：实线黑（声压）、实线紫（线性分量）、虚线蓝（速度/另一分量）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 1118
#let Hp = 348
#let Wc = 15
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.2pt, lang: "en")

#let ink = luma(15)
#let purple = rgb("#7a2a9a")
#let blue = rgb("#1a5fa8")

// 一个面板：x 0..6，y ymin..ymax
#let panel(x0, x1, y0, y1, ymin, ymax, mode) = {
  draw.rect(P(x0, y0), P(x1, y1), stroke: 0.8pt + ink, fill: white)
  let X(v) = x0 + v / 6.0 * (x1 - x0)
  let Y(v) = y1 - (v - ymin) / (ymax - ymin) * (y1 - y0)
  // 刻度与数字
  let ystep = if ymax == 5 { 1 } else { 1 }
  for i in range(0, 7) {
    draw.line(P(X(i), y1), P(X(i), y1 - 6), stroke: 0.5pt + ink)
    draw.line(P(X(i), y0), P(X(i), y0 + 6), stroke: 0.5pt + ink)
    if i < 6 {
      draw.content(P(X(i), y1 + 12), text(size: 7pt)[#(i / 1)], anchor: "center")
      draw.content(P(X(i + 0.5), y1 + 12), text(size: 7pt)[#(i + 0.5)], anchor: "center")
    }
  }
  let yt = if ymax == 5 { (-6, -5, -4, -3, -2, -1, 0, 1, 2, 3, 4, 5) } else { (-4, -3, -2, -1, 0, 1, 2, 3, 4) }
  for v in yt {
    draw.line(P(x0, Y(v)), P(x0 + 6, Y(v)), stroke: 0.5pt + ink)
    draw.line(P(x1, Y(v)), P(x1 - 6, Y(v)), stroke: 0.5pt + ink)
    draw.content(P(x0 - 4, Y(v)), text(size: 7pt)[#v], anchor: "east")
  }
  // 轴标签
  draw.content(P((x0 + x1) / 2, y1 + 34), text(size: 9pt)[x(m)], anchor: "center")

  // 曲线采样
  let fba(x) = if mode == 0 { 5.0 * calc.cos(calc.pi * x / 5) } else { 3.65 * calc.cos(2 * calc.pi * x / 5) }
  let fpu(x) = if mode == 0 { 2.45 * (1 - x / 5) } else { 1.8 * (1 - x / 5) }
  let fbl(x) = if mode == 0 { -3.0 * calc.sin(calc.pi * x / 5) } else { -2.25 * calc.sin(2 * calc.pi * x / 5) }
  let M = 260
  for i in range(0, M) {
    let a = 5.0 * i / M
    let b = 5.0 * (i + 1) / M
    if b <= 5.0 {
      draw.line(P(X(a), Y(fba(a))), P(X(b), Y(fba(b))), stroke: 1.3pt + ink)
      draw.line(P(X(a), Y(fpu(a))), P(X(b), Y(fpu(b))), stroke: 1.3pt + purple)
      draw.line(P(X(a), Y(fbl(a))), P(X(b), Y(fbl(b))), stroke: (paint: blue, thickness: 1.3pt, dash: (4pt, 2.5pt)))
    }
  }
  // 零线（水平细线，y=0）
  draw.line(P(x0, Y(0)), P(x1, Y(0)), stroke: 0.6pt + ink)
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)
  panel(22, 520, 8, 276, -6, 5, 0)
  panel(600, 1098, 8, 276, -4, 4, 1)
})
