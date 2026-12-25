// =====================================================================
// 图 13.22 —— 七个配置变量下的时间（毫秒）点估计与误差线
// 原图：figures/13.22.png（678×739）
// 彩色水平短横线与竖线为均值及区间；横轴标签“变量”。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 678
#let H = 739
#let wcm = 11.8
#let K = kit(W, H, wcm)
#let (P, L, line, txt, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cols = (rgb("#e01010"), rgb("#f09010"), rgb("#d8d010"), rgb("#50d810"), rgb("#10c060"), rgb("#10c8d8"), rgb("#1020e0"), rgb("#8010d0"))
  let x0 = 130
  let x1 = 650
  let yb = 650
  let yt = 30
  let Y(v) = yb - (v - 578) / 29 * (yb - yt)
  draw.line(P(x0, yb), P(x1, yb), stroke: st(c: ink, w: 3.0))
  draw.line(P(x0, yb), P(x0, yt), stroke: st(c: ink, w: 3.0))
  for v in (580, 585, 590, 595, 600, 605) {
    draw.line(P(x0, Y(v)), P(x0 - 12, Y(v)), stroke: st(c: ink, w: 2.6))
    txt(x0 - 22, Y(v), str(v), px: 29, anchor: "east")
  }
  txt((x0 + x1) / 2, yb + 64, [变量], px: 32)
  // 7 个点：中心、误差范围、颜色
  let pts = ((580, 578.6, 579.3, 1), (596, 593.0, 594.2, 5), (599, 597.0, 597.7, 3), (590, 586.2, 588.2, 4), (603, 597.2, 598.4, 6), (604, 594.2, 596.2, 7), (602, 600.8, 602.2, 8))
  for i in range(7) {
    let (cx, lo, hi, ci) = pts.at(i)
    let x = x0 + (i + 0.7) * (x1 - x0) / 8
    let col = cols.at(ci - 1)
    draw.line(P(x - 26, Y(lo)), P(x + 26, Y(lo)), stroke: st(c: col, w: 4.0))
    draw.line(P(x - 26, Y(hi)), P(x + 26, Y(hi)), stroke: st(c: col, w: 4.0))
    draw.line(P(x, Y(lo)), P(x, Y(hi)), stroke: st(c: col, w: 4.0))
    draw.line(P(x - 12, Y(cx)), P(x + 12, Y(cx)), stroke: st(c: col, w: 4.0))
  }
})
