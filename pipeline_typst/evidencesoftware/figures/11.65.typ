// =====================================================================
// 图 11.65 —— 每天启动的特性数量及去趋势结果
// 原图：figures/11.65.png（753×1307）
// 上：青 + 为每日数量，红线为拟合趋势；下：减去趋势后的数量与零趋势线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red

#let W = 753
#let H = 1307
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, mark, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(27), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cyan = rgb("#18c8e8")
  // 上面板：原始数量
  let x0 = 110
  let x1 = 730
  let X(v) = x0 + v / 3500 * (x1 - x0)
  let yt1 = 24
  let yb1 = 500
  let Y1(v) = yb1 - v / 26 * (yb1 - yt1)
  axes(x0, yb1, x1, yt1,
    xt: ((X(0), "0"), (X(1000), "1000"), (X(2000), "2000"), (X(3000), "3000")),
    yt: ((Y1(5), "5"), (Y1(10), "10"), (Y1(15), "15"), (Y1(20), "20"), (Y1(25), "25")),
    w: 2.8, tick: 10, px: 27, xlabel: [天数])
  // 数据点
  for i in range(420) {
    let d = 10 + i * 8.3
    let r1 = calc.fract(calc.sin(i * 12.9898) * 43758.5453)
    let r2 = calc.fract(calc.sin(i * 78.233) * 12345.678)
    let base = 15 - d / 350 * 7
    let v = base + (r1 - 0.5) * 4 * (if r2 > 0.6 { 2.2 } else { 1 })
    v = calc.max(1, calc.min(25, v))
    mark(X(d), Y1(v), kind: "plus", r: 4.2, c: cyan, w: 1.4)
  }
  line(((X(0), Y1(16)), (X(3500), Y1(5))), c: red, w: 3.0)

  // 下面板：去趋势
  let yt2 = 570
  let yb2 = 1080
  let Y2(v) = yb2 - (v + 9) / 30 * (yb2 - yt2)
  axes(x0, Y2(0), x1, yt2,
    xt: ((X(0), "0"), (X(1000), "1000"), (X(2000), "2000"), (X(3000), "3000")),
    yt: ((Y2(-8), "-8"), (Y2(-4), "-4"), (Y2(0), "0"), (Y2(4), "4"), (Y2(8), "8"), (Y2(12), "12"), (Y2(16), "16"), (Y2(20), "20")),
    w: 2.8, tick: 10, px: 27, xlabel: [天数])
  for i in range(420) {
    let d = 10 + i * 8.3
    let r1 = calc.fract(calc.sin(i * 91.345 + 2.1) * 31415.926)
    let v = (r1 - 0.5) * 13 + 3.5
    v = calc.max(-8, calc.min(20, v))
    mark(X(d), Y2(v), kind: "plus", r: 4.2, c: cyan, w: 1.4)
  }
  line(((X(0), Y2(4.5)), (X(3500), Y2(-5))), c: red, w: 3.0)
})
