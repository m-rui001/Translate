// =====================================================================
// 图 14.2 —— 身高/宽度数据的两组散点图（上：原始；下：分组着色）
// 原图：figures/14.2.png（745×1538）
// 上：棕色 +；下：青色/红色/棕色 +，呈上升带状分布。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 745
#let H = 1538
#let wcm = 11.8
#let K = kit(W, H, wcm)
#let (P, L, line, txt, mark, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(28), lang: "zh", region: "cn")

#context canvas({
  bg()
  let brn = rgb("#c06040")
  let cyan = rgb("#18d8e8")
  let redc = rgb("#e01818")
  let x0 = 150
  let x1 = 700
  let Yv(yb, yt, v) = yb - (v - 1.5) / 11 * (yb - yt)
  // 上面板
  let yb1 = 640
  let yt1 = 30
  let X(v) = x0 + (v - 1.5) / 6.5 * (x1 - x0)
  axes(x0, yb1, x1, yt1,
    xt: ((X(2), "2"), (X(3), "3"), (X(4), "4"), (X(5), "5"), (X(6), "6"), (X(7), "7")),
    yt: ((Yv(yb1, yt1, 2), "2"), (Yv(yb1, yt1, 4), "4"), (Yv(yb1, yt1, 6), "6"), (Yv(yb1, yt1, 8), "8"), (Yv(yb1, yt1, 10), "10"), (Yv(yb1, yt1, 12), "12")),
    w: 2.8, tick: 10, px: 25, xlabel: [宽度（英寸）], ylabel: [高度（英寸）])
  for i in range(120) {
    let r1 = calc.fract(calc.sin(i * 12.9898 + 0.5) * 43758.5453)
    let r2 = calc.fract(calc.sin(i * 78.233 + 2.3) * 12345.678)
    let xv = 2.0 + calc.abs(r1) * 4.8
    let yv = 2.2 + 0.75 * xv + (calc.abs(r2) - 0.45) * 2.2 + (if calc.abs(r1) > 0.7 { 2.0 } else { 0 })
    mark(X(xv), Yv(yb1, yt1, calc.max(2, calc.min(13, yv))), kind: "plus", r: 6.5, c: brn, w: 2.4)
  }
  // 下面板
  let yb2 = 1440
  let yt2 = 820
  axes(x0, yb2, x1, yt2,
    xt: ((X(2), "2"), (X(3), "3"), (X(4), "4"), (X(5), "5"), (X(6), "6"), (X(7), "7")),
    yt: ((Yv(yb2, yt2, 2), "2"), (Yv(yb2, yt2, 4), "4"), (Yv(yb2, yt2, 6), "6"), (Yv(yb2, yt2, 8), "8"), (Yv(yb2, yt2, 10), "10"), (Yv(yb2, yt2, 12), "12")),
    w: 2.8, tick: 10, px: 25, xlabel: [宽度（英寸）], ylabel: [高度（英寸）])
  for i in range(90) {
    let r1 = calc.fract(calc.sin(i * 12.9898 + 0.9) * 43758.5453)
    let r2 = calc.fract(calc.sin(i * 78.233 + 3.4) * 12345.678)
    let xv = 2.0 + calc.abs(r1) * 4.5
    let yv = 3.0 + 0.55 * xv + (calc.abs(r2) - 0.5) * 1.4
    let col = if calc.abs(r1) > 0.75 { cyan } else if calc.abs(r1) < 0.22 { redc } else { brn }
    mark(X(xv), Yv(yb2, yt2, calc.max(2, calc.min(13, yv))), kind: "plus", r: 6.5, c: col, w: 2.4)
  }
})
