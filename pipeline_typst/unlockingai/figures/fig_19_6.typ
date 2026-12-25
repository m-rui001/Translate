// =====================================================================
// 图 19.6  Runtime 对比：方案 A（5.4 年）与方案 B（11.6 年）及运行时间增益
// 原图：fig_19_6.png（1032×409 px）。左：柱状图；右：Runtime Gain 曲线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 1032
#let H = 409
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let blue = rgb("#1f77b4")
#let orange = rgb("#f08a24")
#let green = rgb("#2f9a3a")

#canvas({
  draw.rect(P(0, 0), P(1032, 409), fill: white, stroke: none)
  // ---------- 左：Runtime 柱状图 ----------
  let x0 = 70; let pw = 370; let y0 = 24; let y1 = 340
  let Y(v) = y1 - v / 12 * (y1 - y0)
  for v in (0, 2, 4, 6, 8, 10, 12) {
    draw.line(P(x0, Y(v)), P(x0 + pw, Y(v)), stroke: 0.5pt + luma(215))
    draw.content(P(x0 - 8, Y(v)), text(size: 9pt)[#v], anchor: "east")
  }
  draw.rect(P(x0, y0), P(x0 + pw, y1), fill: none, stroke: 0.7pt + black)
  draw.rect(P(x0 + 96, Y(5.4)), P(x0 + 176, Y(0)), fill: blue, stroke: 0.8pt + black)
  draw.rect(P(x0 + 226, Y(11.6)), P(x0 + 306, Y(0)), fill: orange, stroke: 0.8pt + black)
  draw.content(P(x0 + 136, y1 + 16), text(size: 10pt)[运行时间 A], anchor: "center")
  draw.content(P(x0 + 266, y1 + 16), text(size: 10pt)[运行时间 B], anchor: "center")
  draw.content(P(x0 + 42, (y0 + y1) / 2), text(size: 11pt)[#rotate(-90deg)[Runtime \[years\]]], anchor: "center")
  // ---------- 右：Runtime Gain ----------
  let x2 = 560; let pw2 = 420; let y2a = 24; let y2b = 340
  let Xg(g) = x2 + (g - 0.1) / 0.75 * pw2
  let Yg(v) = y2b - (v - 2) / 5 * (y2b - y2a)
  for v in (2, 3, 4, 5, 6, 7) {
    draw.line(P(x2, Yg(v)), P(x2 + pw2, Yg(v)), stroke: 0.5pt + luma(215))
    draw.content(P(x2 - 8, Yg(v)), text(size: 9pt)[#v], anchor: "east")
  }
  for g in (0.2, 0.3, 0.5, 0.7, 0.8) {
    draw.line(P(Xg(g), y2a), P(Xg(g), y2b), stroke: 0.5pt + luma(215))
    draw.content(P(Xg(g), y2b + 16), text(size: 9pt)[#if g == 0.8 { "0.8" } else { str(g) }], anchor: "center")
  }
  // 曲线
  let pts = ()
  for i in range(0, 121) {
    let g = 0.15 + i / 120 * 0.65
    let v = 2.15 + 4.2 * calc.exp(-((g - 0.15) / 0.12) * ((g - 0.15) / 0.12))
    pts.push(P(Xg(g), Yg(v)))
  }
  draw.line(..pts, stroke: 2pt + green)
  draw.rect(P(x2, y2a), P(x2 + pw2, y2b), fill: none, stroke: 0.7pt + black)
  draw.content(P(x2 + pw2 / 2, y2b + 36), text(size: 10pt)[运行时间增益比], anchor: "center")
  draw.content(P(x2 + 30, (y2a + y2b) / 2), text(size: 11pt)[#rotate(-90deg)[运行时间增益]], anchor: "center")
})
