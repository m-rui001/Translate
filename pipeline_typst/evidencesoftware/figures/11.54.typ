// =====================================================================
// 图 11.54 —— 20 个 C 语言系统中特性宏用法的幂律/指数拟合（5×4 面板）
// 原图：figures/11.54.png（1404×1224）
// 每幅：棕色 + 为项目；红线（幂律直线）与青线（指数下凹曲线）为两种拟合；
// 红色/青色数字为对应拟合的指数/系数。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red

#let W = 1404
#let H = 1224
#let wcm = 16.6
#let K = kit(W, H, wcm)
#let (P, L, line, txt, mark, axes, smooth, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.axes, K.smooth, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(17), lang: "zh", region: "cn")

#context canvas({
  bg()
  let brn = rgb("#c07050")
  let cyan = rgb("#00e0e0")
  let numsr = (("0.31", "0.434"), ("0.162", "0.17"), ("0.02", "0.244"), ("0.05", "0.648"),
               ("0.76", "0.012"), ("0.208", "0.96"), ("0.026", "0.026"), ("0.832", "0.614"),
               ("0.158", "0.324"), ("0.002", "0.714"), ("0.798", "0.026"), ("0", "0.17"),
               ("0.764", "0.008"), ("0.04", "0.752"), ("0.952", "0.002"), ("0", "0"),
               ("0.214", "0.752"), ("0.062", "0.004"), ("0.032", "0.052"), ("0.514", "0"))
  let xmaxs = (50, 80, 200, 150, 50, 250, 500, 700, 80, 200, 300, 600, 150, 100, 600, 700, 200, 100, 500, 500)
  let ymaxs = (1.0, 0.5, 0.5, 0.5, 0.7, 0.5, 0.5, 0.5, 1.0, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5, 1.0, 1.0, 0.5, 0.5, 1.0)

  for i in range(5) {
    for j in range(4) {
      let idx = i * 4 + j
      let x0 = 50 + j * 336
      let x1 = x0 + 274
      let y1 = 22 + i * 240
      let yb = y1 + 196
      let xmax = xmaxs.at(idx)
      let ymax = ymaxs.at(idx)
      let X(v) = x0 + (calc.log(v, base: 10) - 0) / calc.log(xmax, base: 10) * (x1 - x0)
      let Y(v) = yb - (calc.log(v, base: 10) + 1.4) / (calc.log(ymax, base: 10) + 1.4) * (yb - y1)
      axes(x0, yb, x1, y1,
        xt: ((X(1), "1"), (X(5), "5"), (X(10), "10"), (X(50), "50")),
        yt: if ymax >= 0.8 {
          ((Y(1.0), "1.00"), (Y(0.2), "0.20"), (Y(0.01), "0.010"))
        } else {
          ((Y(0.5), "0.500"), (Y(0.05), "0.050"), (Y(0.005), "0.005"))
        },
        w: 1.5, tick: 5, px: 15, xlabel: [离散度])
      // 棕色 + 数据点
      for k in range(55) {
        let r1 = calc.fract(calc.sin((idx * 60 + k) * 12.9898 + 0.4) * 43758.5453)
        let r2 = calc.fract(calc.sin((idx * 60 + k) * 78.233 + 1.7) * 12345.678)
        let lx = calc.abs(r1) * calc.log(xmax, base: 10) * 0.92
        let xv = calc.pow(10, lx)
        let ly = calc.log(ymax, base: 10) - 0.55 * lx + (calc.abs(r2) - 0.5) * 0.45
        mark(X(xv), Y(calc.max(0.003, calc.min(ymax, calc.pow(10, ly)))), kind: "plus", r: 4.4, c: brn, w: 1.8)
      }
      // 红线：幂律直线
      line(((X(1), Y(ymax)), (X(xmax * 0.9), Y(ymax * calc.pow(xmax * 0.9, -0.55)))), c: red, w: 1.8)
      // 青线：指数下凹曲线
      let cp = ()
      for k in range(41) {
        let lx = k / 40 * calc.log(xmax, base: 10) * 0.95
        let xv = calc.pow(10, lx)
        let yv = ymax * calc.pow(xmax, -0.25) * calc.exp(-lx * 0.16)
        cp.push((X(xv), Y(calc.max(0.002, yv))))
      }
      line(cp, c: cyan, w: 1.8)
      // 红/青数值
      txt(x1 - 2, y1 + 22, numsr.at(idx).at(0), px: 18, c: red, anchor: "east")
      txt(x0 + 18, yb - 26, numsr.at(idx).at(1), px: 18, c: cyan, anchor: "west")
      if idx == 3 { txt(x1 - 2, y1 + 4, [GitHub–本地], px: 18, anchor: "east") }
    }
  }
})
