// =====================================================================
// 图 17.5  重构误差分布（4 面板，对数纵轴）与离散指数
// 原图：fig_17_5.png（1001×812 px）。四面板：(a) Good capture
// (Index of Dispersion: 0.67)；(b) Insufficient capture (2.39)；
// (c) 0.02；(d) 0.14。柱高为按原图直方图形态的近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 1001
#let H = 812
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Serif SC"), size: 8pt, lang: "zh")
#let blue = rgb("#1f77b4")

#canvas({
  draw.rect(P(0, 0), P(1001, 812), fill: white, stroke: none)
  let panel(ox, oy, idx, caption, shape) = {
    let x0 = ox + 64; let pw = 380; let y0 = oy + 40; let ph = 230
    let X(e) = x0 + e / 10 * pw
    let Y(lg) = y0 + ph - (lg + 4) / 5 * ph
    // 网格
    for lg in (-4, -3, -2, -1, 0, 1) {
      draw.line(P(x0, Y(lg)), P(x0 + pw, Y(lg)), stroke: 0.4pt + luma(215))
      let lab = if lg == 0 { [1] } else if lg > 0 { [$10^1$] } else { [$10^(#lg)$] }
      draw.content(P(x0 - 6, Y(lg)), text(size: 7.4pt, lab), anchor: "east")
    }
    for e in (0, 2, 4, 6, 8, 10) {
      draw.line(P(X(e), y0), P(X(e), y0 + ph), stroke: 0.4pt + luma(215))
      draw.content(P(X(e), y0 + ph + 12), text(size: 8pt)[#e], anchor: "center")
    }
    // 标题、指数
    draw.content(P(x0 + pw / 2, oy + 8), text(size: 12pt)[重构误差分布], anchor: "center")
    draw.content(P(x0 + pw - 4, oy + 28), text(size: 10pt)[离散指数：#idx], anchor: "east")
    // 直方柱：用 60 个 bin
    for b in range(60) {
      let e = (b + 0.5) / 60 * 10
      let dens = shape(e)
      if dens <= 0 { continue }
      let lg = calc.log(dens) / calc.log(10)
      let h = (lg + 4) / 5 * ph
      draw.rect(P(X(b / 60 * 10), y0 + ph - h), P(X((b + 1) / 60 * 10) - 1, y0 + ph), fill: blue, stroke: none)
    }
    draw.rect(P(x0, y0), P(x0 + pw, y0 + ph), fill: none, stroke: 0.7pt + black)
    draw.content(P(x0 + pw / 2, y0 + ph + 28), text(size: 9pt)[重构误差], anchor: "center")
    draw.content(P(ox + 18, y0 + ph / 2), text(size: 9pt, rotate(-90deg)[密度]), anchor: "center")
    draw.content(P(x0 + pw / 2, y0 + ph + 54), text(size: 10pt, caption), anchor: "center")
  }
  // (a) 极度集中：几乎全部在 e≈0.02
  let sa(e) = if e < 0.02 { 12 } else if e < 0.06 { 0.004 } else if calc.rem(e * 31, 1) < 0.02 and e < 4 { 0.0008 } else { 0 }
  panel(0, 0, [0.67], [（a）采集条件良好。], sa)
  // (b) 较宽的双段分布 0–6
  let sb(e) = calc.exp(-e * 1.05) * 8 + (if e < 0.15 { 8 } else { 0 }) + 0.0009
  panel(480, 0, [2.39], [（b）采集条件不足。], sb)
  // (c)
  let sc(e) = if e < 0.4 { calc.exp(-((e - 0.25) / 0.16) * ((e - 0.25) / 0.16)) * 2.4 + 0.0006 } else if e < 0.8 { 0.0006 } else { 0 }
  panel(0, 410, [0.02], [（c）采集条件良好。], sc)
  // (d)
  let sd(e) = if e < 1.2 { calc.exp(-e * 3.2) * 3.0 + 0.004 } else { 0.0003 }
  panel(480, 410, [0.14], [（d）采集条件不足。], sd)
})
