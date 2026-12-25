// =====================================================================
// 图 10.14 —— 不同效应量下统计功效随样本量的变化
// 原图：figures/10.14.png（1492×799，裁去右侧正文，只保留左侧曲线图）
// 五条曲线自下而上对应效应量 0.1、0.3、0.5、0.7、0.9。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 622
#let H = 735
#let ox = 0
#let oy = 5
#let wcm = 16.6
#let K = kit(W, H, wcm, ox: ox, oy: oy)
#let (P, L, line, txt, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(18), lang: "zh", region: "cn")

#context canvas({
  bg()
  let x0 = 76
  let x1 = 614
  let yb = 672
  let yt = 16
  let X(v) = x0 + (v - 10) / 90 * (x1 - x0)
  let Y(v) = yb - v * (yb - yt)

  axes(x0, yb, x1, yt,
    xt: ((X(20), "20"), (X(40), "40"), (X(60), "60"), (X(80), "80"), (X(100), "100")),
    yt: ((Y(0.0), "0.0"), (Y(0.2), "0.2"), (Y(0.4), "0.4"), (Y(0.6), "0.6"), (Y(0.8), "0.8"), (Y(1.0), "1.0")),
    w: 2.0, tick: 7, px: 18, xlabel: [样本量], ylabel: [功效])
  draw.line(P(x0, 8), P(x0, yb), stroke: st(c: ink, w: 2.0))

  // 按 1-exp(-k*n) 形式拟合五条曲线，k 由 n=100 处的功效反解
  let labels = ("0.1", "0.3", "0.5", "0.7", "0.9")
  let yends = (0.15, 0.38, 0.60, 0.78, 0.95)
  for (j, ye) in yends.enumerate() {
    let k = -calc.ln(1 - ye) / 100
    let pts = ()
    for i in range(91) {
      let n = 10 + i
      pts.push((X(n), Y(1 - calc.exp(-k * n))))
    }
    line(pts, c: ink, w: 2.4)
    txt(X(97), Y(ye) - 26, labels.at(j), px: 19)
  }
})
