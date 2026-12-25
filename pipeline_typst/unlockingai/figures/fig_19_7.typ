// =====================================================================
// 图 19.7  F1 分数与窗口大小的关系（Usage vs No Usage）
// 原图：fig_19_7.png（1032×451 px）。数据点按原图量取：
//   Usage:   0→94.7, 2→96.1, 4→97.9, 6→98.7, 8→99.3, 10→99.6, 16→99.7, 40→99.8, 100→99.8, 200→99.8
//   No Usage:0→94.7, 2→96.1, 4→97.0, 6→98.3, 8→99.0, 10→99.3, 16→99.65, 40→99.75, 100→99.75, 200→99.75
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 1032
#let H = 451
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let blue = rgb("#1f6fb5")
#let orange = rgb("#f08a24")

#canvas({
  draw.rect(P(0, 0), P(1032, 451), fill: white, stroke: none)
  let x0 = 100; let pw = 840; let y0 = 20; let y1 = 380
  let X(w) = x0 + w / 200 * pw
  let Y(v) = y1 - (v - 94.5) / 5.5 * (y1 - y0)
  // 网格
  for v in (95, 96, 97, 98, 99, 100) {
    draw.line(P(x0, Y(v)), P(x0 + pw, Y(v)), stroke: 0.6pt + luma(210))
    draw.content(P(x0 - 10, Y(v)), text(size: 11pt)[#v], anchor: "east")
  }
  for w in (0, 25, 50, 75, 100, 125, 150, 175, 200) {
    draw.line(P(X(w), y0), P(X(w), y1), stroke: 0.6pt + luma(210))
    draw.content(P(X(w), y1 + 18), text(size: 11pt)[#w], anchor: "center")
  }
  draw.rect(P(x0, y0), P(x0 + pw, y1), fill: none, stroke: 0.8pt + luma(80))
  let xs = (0, 2, 4, 6, 8, 10, 16, 40, 100, 200)
  let ys1 = (94.7, 96.1, 97.9, 98.7, 99.3, 99.6, 99.7, 99.8, 99.8, 99.8)
  let ys2 = (94.7, 96.1, 97.0, 98.3, 99.0, 99.3, 99.65, 99.75, 99.75, 99.75)
  for (i, col) in ((0, blue), (1, orange)) {
    let ys = if i == 0 { ys1 } else { ys2 }
    let pts = ()
    for k in range(xs.len()) { pts.push(P(X(xs.at(k)), Y(ys.at(k)))) }
    draw.line(..pts, stroke: 1.6pt + col)
    for p in pts { draw.circle(p, radius: 5.5 * u, fill: col, stroke: none) }
  }
  draw.content(P(x0 + pw / 2, y1 + 46), text(size: 13pt)[Window Size \[\# Samples\]], anchor: "center")
  draw.content(P(34, (y0 + y1) / 2), text(size: 13pt)[#rotate(-90deg)[F1-Score [%]]], anchor: "center")
  // 图例
  draw.rect(P(X(150), Y(94.8)), P(X(198), Y(96.6)), fill: rgb("#ffffffcc"), stroke: 0.7pt + luma(180))
  draw.line(P(X(154), Y(96.1)), P(X(166), Y(96.1)), stroke: 1.6pt + blue)
  draw.circle(P(X(160), Y(96.1)), radius: 5 * u, fill: blue, stroke: none)
  draw.content(P(X(168), Y(96.1)), text(size: 11pt)[使用], anchor: "west")
  draw.line(P(X(154), Y(95.2)), P(X(166), Y(95.2)), stroke: 1.6pt + orange)
  draw.circle(P(X(160), Y(95.2)), radius: 5 * u, fill: orange, stroke: none)
  draw.content(P(X(168), Y(95.2)), text(size: 11pt)[未使用], anchor: "west")
})
