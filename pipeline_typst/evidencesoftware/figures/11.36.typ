// =====================================================================
// 图 11.36 —— 真阳性率与误报率的阶梯模型（ROC 型曲线）
// 原图：figures/11.36.png（762×687）
// 折线由红→橙→黄→绿→青→蓝分段着色，黑十字为各级拐点，
// 拐点旁标有对应的概率数值。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red, blue

#let W = 762
#let H = 687
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, mark, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(26), lang: "zh", region: "cn")

#context canvas({
  bg()
  let org = rgb("#ff7000")
  let yel = rgb("#d8e800")
  let grn = rgb("#00d800")
  let cyan = rgb("#00e0e0")
  let x0 = 130
  let x1 = 748
  let yb = 600
  let yt = 18
  let X(v) = x0 + v * (x1 - x0)
  let Y(v) = yb - v * (yb - yt)

  axes(x0, yb, x1, yt,
    xt: ((X(0.0), "0.0"), (X(0.2), "0.2"), (X(0.4), "0.4"), (X(0.6), "0.6"), (X(0.8), "0.8"), (X(1.0), "1.0")),
    yt: ((Y(0.0), "0.0"), (Y(0.2), "0.2"), (Y(0.4), "0.4"), (Y(0.6), "0.6"), (Y(0.8), "0.8"), (Y(1.0), "1.0")),
    w: 2.6, tick: 10, px: 26, xlabel: [误报], ylabel: [真阳性])
  draw.line(P(x0, 10), P(x0, yb), stroke: st(c: ink, w: 2.6))

  let pts = ((0.0, 0.0), (0.2, 0.4), (0.4, 0.6), (0.6, 0.8), (0.8, 1.0), (1.0, 1.0))
  let cols = (red, org, yel, grn, cyan, blue)
  for i in range(5) {
    let (xa, ya) = pts.at(i)
    let (xb, yb2) = pts.at(i + 1)
    // 垂直线 + 水平线
    draw.line(P(X(xa), Y(ya)), P(X(xa), Y(yb2)), stroke: st(c: cols.at(i), w: 2.6))
    draw.line(P(X(xa), Y(yb2)), P(X(xb), Y(yb2)), stroke: st(c: cols.at(i), w: 2.6))
  }
  // 最后一段蓝色水平线（0.8→1.0, y=1）
  draw.line(P(X(0.8), Y(1.0)), P(X(1.0), Y(1.0)), stroke: st(c: blue, w: 2.6))

  // 黑色十字与数值标签
  let labels = (
    (0.0, 0.0, none), (0.0, 0.2, "0.9"), (0.2, 0.4, "0.81"), (0.2, 0.4, "0.72"),
    (0.4, 0.6, "0.6"), (0.4, 0.6, "0.53"), (0.6, 0.8, "0.44"), (0.6, 0.8, "0.39"),
    (0.8, 1.0, "0.28"), (0.8, 1.0, "0.16"), (1.0, 1.0, "0.09"),
  )
  for (xv, yv, lab) in ((0.0, 0.2, "0.9"), (0.2, 0.4, "0.81"), (0.4, 0.6, "0.6"), (0.6, 0.8, "0.44"), (0.8, 1.0, "0.28"), (1.0, 1.0, "0.09")) {
    mark(X(xv), Y(yv), kind: "plus", r: 10, c: black, w: 2.6)
  }
  txt(X(0.045), Y(0.22), [0.9], px: 27, anchor: "west")
  txt(X(0.175), Y(0.42), [0.81], px: 27, anchor: "east")
  txt(X(0.245), Y(0.42), [0.72], px: 27, anchor: "west")
  txt(X(0.375), Y(0.62), [0.6], px: 27, anchor: "east")
  txt(X(0.445), Y(0.62), [0.53], px: 27, anchor: "west")
  txt(X(0.575), Y(0.82), [0.44], px: 27, anchor: "east")
  txt(X(0.645), Y(0.82), [0.39], px: 27, anchor: "west")
  txt(X(0.775), Y(1.02), [0.28], px: 27, anchor: "east")
  txt(X(0.845), Y(1.02), [0.16], px: 27, anchor: "west")
  txt(X(1.03), Y(1.02), [0.09], px: 27, anchor: "east")
})
