// =====================================================================
// 图 13.8 —— 平均 cint 性能随问题规模（大小）的变化
// 原图：figures/13.8.png（760×715）
// 红色虚线：映射；青色实线：pc。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 760
#let H = 715
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cyan = rgb("#18d8d8")
  let redc = rgb("#e01818")
  let x0 = 170
  let x1 = 720
  let yb = 630
  let yt = 40
  let X(v) = x0 + (calc.log(v, base: 10) - calc.log(32, base: 10)) / (calc.log(1000, base: 10) - calc.log(32, base: 10)) * (x1 - x0)
  let Y(v) = yb - (v - 8) / 56 * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((X(32), "32"), (X(1000), "1000")),
    yt: ((Y(10), "10"), (Y(20), "20"), (Y(30), "30"), (Y(40), "40"), (Y(50), "50"), (Y(60), "60")),
    w: 3.0, tick: 12, px: 29, xlabel: [大小], ylabel: [平均 cint 性能])
  // 映射：红色虚线（上）
  draw.line(P(X(32), Y(14)), P(X(1000), Y(60)), stroke: st(c: redc, w: 3.4))
  // pc：青色实线（下）
  draw.line(P(X(32), Y(7)), P(X(1000), Y(42)), stroke: st(c: cyan, w: 3.4))
  // 图例
  draw.line(P(500, 90), P(540, 90), stroke: st(c: redc, w: 3.0))
  txt(556, 90, [映射], px: 30, anchor: "west")
  draw.line(P(500, 140), P(540, 140), stroke: st(c: cyan, w: 3.0))
  txt(556, 140, [pc], px: 30, anchor: "west")
  txt(40, 70, [2.], px: 26)
})
