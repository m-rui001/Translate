// =====================================================================
// 图 11.28 —— 每位作者活动类型数与作者工作量、模型比率（上下两幅）
// 原图：figures/11.28.png（761×1493）
// 上：棕色 + 为作者工作量（对数纵轴 1–100000）；
// 下：红/绿/蓝 + 为线性/二次项/指数模型的比率（对数纵轴 1e-3–1e3）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red, blue

#let W = 761
#let H = 1493
#let wcm = 11.9
#let K = kit(W, H, wcm)
#let (P, L, line, rect, txt, mark, axes, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.mark, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(22), lang: "zh", region: "cn")

#context canvas({
  bg()
  let brn = rgb("#c0603a")
  let grn = rgb("#00e000")
  let x0 = 112
  let x1 = 736

  // ---------------- 上图：作者工作量 ----------------
  let yb = 636
  let yt = 26
  let X(v) = x0 + (v - 0.5) / 13.2 * (x1 - x0)
  let Y(v) = yb - (calc.log(v, base: 10) - 0) / 5.5 * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((X(2), "2"), (X(4), "4"), (X(6), "6"), (X(8), "8"), (X(10), "10"), (X(12), "12")),
    yt: ((Y(1), "1"), (Y(100), "100"), (Y(10000), "10000")),
    w: 2.2, tick: 8, px: 22, xlabel: [每位作者活动类型], ylabel: [作者工作量])

  for xv in range(1, 14) {
    let seed = 19 + xv * 11
    let n = 34 + xv * 3
    for i in range(n) {
      seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
      let r = seed / 2147483648
      // 对数分布：中心随 x 增加而上升
      let ly = (0.6 + 0.22 * xv) + (r - 0.5) * (2.2 + 0.08 * xv)
      if xv >= 11 and i > n - 5 { ly = 3.8 + 0.4 * r }
      let yy = calc.pow(10, calc.max(0, calc.min(5.15, ly)))
      mark(X(xv + (r - 0.5) * 0.32), Y(yy), kind: "plus", r: 4.6, c: brn, w: 1.9)
    }
  }

  // ---------------- 下图：模型比率 ----------------
  let yb2 = 1424
  let yt2 = 780
  let X2(v) = x0 + (v + 0.5) / 13.2 * (x1 - x0)
  let Y2(v) = yb2 - (calc.log(v, base: 10) + 3.3) / 7.2 * (yb2 - yt2)
  axes(x0, yb2, x1, yt2,
    xt: ((X2(0), "0"), (X2(2), "2"), (X2(4), "4"), (X2(6), "6"), (X2(8), "8"), (X2(10), "10"), (X2(12), "12")),
    yt: ((Y2(1e-3), "1e-03"), (Y2(1e-1), "1e-01"), (Y2(1e1), "1e+01"), (Y2(1e3), "1e+03")),
    w: 2.2, tick: 8, px: 22, xlabel: [每位作者活动类型], ylabel: [比率])

  for xv in range(1, 13) {
    for (k, col, bias, spread) in ((0, red, 0.8, 0.7), (1, grn, 0.0, 0.9), (2, blue, -1.0, 1.0)) {
      let seed = 131 + xv * 17 + k * 7
      for i in range(40) {
        seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
        let r = seed / 2147483648
        let ly = bias + 0.25 * xv + (r - 0.5) * spread * (2.0 + 0.05 * xv)
        if k == 0 { ly += 0.6 }
        if k == 2 { ly -= 1.2 }
        let vv = calc.pow(10, calc.max(-2.85, calc.min(3.4, ly)))
        let xx = X2(xv + (k - 1) * 0.18 + (r - 0.5) * 0.10)
        mark(xx, Y2(vv), kind: "plus", r: 4.0, c: col, w: 1.8)
      }
    }
  }

  // 图例（左下）
  rect(X2(0.8), Y2(0.010), X2(1.1), Y2(0.0055), fill: red, c: black, w: 1.5)
  txt(X2(1.4), Y2(0.0075), [线性], px: 24, anchor: "west")
  rect(X2(0.8), Y2(0.0024), X2(1.1), Y2(0.0013), fill: grn, c: black, w: 1.5)
  txt(X2(1.4), Y2(0.0018), [二次项], px: 24, anchor: "west")
  rect(X2(0.8), Y2(0.00055), X2(1.1), Y2(0.00030), fill: blue, c: black, w: 1.5)
  txt(X2(1.4), Y2(0.00042), [指数], px: 24, anchor: "west")
})
