// =====================================================================
// 图 13.9 —— 七种参数（P1~P7）的半正态得分与绝对效应
// 原图：figures/13.9.png（738×772）
// 红色 + 为各参数点，旁边标注参数名。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 738
#let H = 772
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, mark, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let redc = rgb("#e01010")
  let x0 = 140
  let x1 = 720
  let yb = 690
  let yt = 30
  let X(v) = x0 + v / 28 * (x1 - x0)
  let Y(v) = yb - (v + 0.3) / 2.4 * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((X(5), "5"), (X(10), "10"), (X(15), "15"), (X(20), "20"), (X(25), "25")),
    yt: ((Y(0.5), "0.5"), (Y(1.0), "1.0"), (Y(1.5), "1.5")),
    w: 3.0, tick: 12, px: 29, xlabel: [绝对效应], ylabel: [半正态得分])
  let pts = (("P6", 3, 0.22), ("P5", 3, -0.05), ("P2", 10, 0.50), ("P1", 14, 0.76), ("P3", 20, 0.96), ("P7", 22, 1.28), ("P4", 26, 1.78))
  for (name, xv, yv) in pts {
    mark(X(xv), Y(yv), kind: "plus", r: 9, c: redc, w: 3.0)
    txt(X(xv) + 28, Y(yv), name, px: 28, anchor: "west")
  }
})
