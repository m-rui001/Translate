// =====================================================================
// 图 11.7 —— 经过天数与代码行数（上下两个数据集的拟合对比）
// 原图：figures/11.7.png（761×1559）
// 青色 + 为数据点；红线为线性回归；上图残差用虚线表示。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red

#let W = 761
#let H = 1559
#let wcm = 11.4
#let K = kit(W, H, wcm)
#let (P, L, line, txt, mark, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(19), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cyan = rgb("#00b8c8")
  let x0 = 74
  let x1 = 742
  let X(v) = x0 + v / 5200 * (x1 - x0)

  // 两幅面板
  for (pi, yb, yt, intercept, slope, curve-k) in (
    (0, 770, 22, 0.0, 1.45, 0.0011),
    (1, 1520, 800, 0.35, 1.55, 0.00095),
  ) {
    let Y(v) = yb - v / 8.5 * (yb - yt)
    axes(x0, yb, x1, yt,
      xt: ((X(0), "0"), (X(1000), "1000"), (X(2000), "2000"), (X(3000), "3000"), (X(4000), "4000"), (X(5000), "5000")),
      yt: ((Y(0), "0"), (Y(2), "2"), (Y(4), "4"), (Y(6), "6"), (Y(8), "8")),
      w: 2.0, tick: 7, px: 17, xlabel: [经过天数], ylabel: [代码行数（百万）])
    // 红色拟合线
    line(((X(if pi == 0 { 420 } else { 80 }), Y(intercept)), (X(5200), Y(intercept + slope * 8.05))), c: red, w: 2.6)
    // 青色 +：沿二次加速带
    let seed = 13 + pi * 11
    for i in range(95) {
      seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
      let d = 150 + seed / 2147483648 * 4950
      let base = curve-k * d * d / 1000 + 0.15
      seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
      let noise = (seed / 2147483648 - 0.5) * 1.2
      let v = calc.max(0.1, calc.min(8.1, base + noise))
      mark(X(d), Y(v), kind: "plus", r: 5.2, c: cyan, w: 1.9)
    }
  }
})
