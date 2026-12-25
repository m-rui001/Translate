// =====================================================================
// 图 11.88 —— 50 个应用的源码行数与三种测试覆盖率百分比的关系
// 原图：figures/11.88.png（750×733）
// 红 +：人工与 Dynodroid；绿 +：仅 Dynodroid；蓝 +：仅人工。
// 横轴为对数尺度的应用代码行数，纵轴为覆盖行百分比。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red

#let W = 750
#let H = 733
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, rect, txt, mark, axes, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.mark, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let grn = rgb("#10e010")
  let blu = rgb("#1020e0")
  let x0 = 145
  let x1 = 730
  let yb = 620
  let yt = 30
  let X(v) = x0 + (calc.log(v, base: 10) - 2) / (calc.log(30000, base: 10) - 2) * (x1 - x0)
  let Y(v) = yb - v / 1.05 * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((X(100), "100"), (X(500), "500"), (X(2000), "2000"), (X(5000), "5000"), (X(20000), "20000")),
    yt: ((Y(0.2), "0.2"), (Y(0.4), "0.4"), (Y(0.6), "0.6"), (Y(0.8), "0.8"), (Y(1.0), "1.0")),
    w: 3.0, tick: 12, px: 29, xlabel: [应用代码行数], ylabel: [覆盖行百分比])

  // 红 +：人工与 Dynodroid（多数高覆盖，部分低覆盖）
  let red_pts = ()
  for i in range(55) {
    let r1 = calc.fract(calc.sin(i * 12.9898 + 0.7) * 43758.5453)
    let r2 = calc.fract(calc.sin(i * 78.233 + 2.2) * 12345.678)
    let xv = calc.pow(10, 2.15 + 1.15 * calc.abs(r1))
    let yv = if i < 42 { 0.70 + 0.32 * r2 } else { 0.10 + 0.42 * r2 }
    mark(X(xv), Y(calc.min(1.02, yv)), kind: "plus", r: 7.5, c: rgb("#e01010"), w: 2.8)
  }
  // 绿 +：仅 Dynodroid（低覆盖）
  for i in range(48) {
    let r1 = calc.fract(calc.sin(i * 43.12 + 1.7) * 31574.123)
    let r2 = calc.fract(calc.sin(i * 19.77 + 3.1) * 54321.987)
    let xv = calc.pow(10, 2.25 + 1.55 * calc.abs(r1))
    let yv = 0.02 + 0.36 * calc.pow(calc.abs(r2), 2.2)
    mark(X(xv), Y(yv), kind: "plus", r: 7.5, c: grn, w: 2.8)
  }
  // 蓝 +：仅人工（分布较散）
  for i in range(50) {
    let r1 = calc.fract(calc.sin(i * 31.21 + 2.7) * 21357.331)
    let r2 = calc.fract(calc.sin(i * 57.91 + 4.3) * 65432.123)
    let xv = calc.pow(10, 2.05 + 2.0 * calc.abs(r1))
    let yv = if i < 14 { 0.48 + 0.46 * r2 } else { 0.03 + 0.40 * r2 }
    mark(X(xv), Y(calc.min(0.95, yv)), kind: "plus", r: 7.5, c: blu, w: 2.8)
  }
  // 图例
  rect(210, 370, 244, 404, fill: rgb("#f01010"), c: black, w: 2.6)
  txt(258, 387, [人工与 Dynodroid], px: 33, anchor: "west")
  rect(210, 444, 244, 478, fill: grn, c: black, w: 2.6)
  txt(258, 461, [Dynodroid], px: 33, anchor: "west")
  rect(210, 518, 244, 552, fill: blu, c: black, w: 2.6)
  txt(258, 535, [人工], px: 33, anchor: "west")
})
