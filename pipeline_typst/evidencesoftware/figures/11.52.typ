// =====================================================================
// 图 11.52 —— 自 1990 年 1 月 1 日以来的天数与千行源代码数
// 原图：figures/11.52.png（761×740）
// 青色 + 为源码度量；红线为逻辑增长拟合。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red

#let W = 761
#let H = 740
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, mark, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(23), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cyan = rgb("#00eef0")
  let x0 = 112
  let x1 = 738
  let yb = 660
  let yt = 26
  let X(v) = x0 + v / 8300 * (x1 - x0)
  let Y(v) = yb - v / 1160 * (yb - yt)

  axes(x0, yb, x1, yt,
    xt: ((X(2000), "2000"), (X(4000), "4000"), (X(6000), "6000"), (X(8000), "8000")),
    yt: ((Y(200), "200"), (Y(400), "400"), (Y(600), "600"), (Y(800), "800"), (Y(1000), "1000")),
    w: 2.4, tick: 9, px: 24, xlabel: [距 1990 年 1 月 1 日天数], ylabel: [千行源代码])

  // 红色逻辑曲线
  let rp = ()
  for i in range(121) {
    let v = i / 120 * 8200
    let yv = 1080 / (1 + calc.exp(-(v - 3700) / 930))
    rp.push((X(v), Y(yv)))
  }
  line(rp, c: red, w: 3.0)

  // 青色 + 密集数据点（沿逻辑曲线）
  let seed = 97
  for i in range(260) {
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let v = 100 + seed / 2147483648 * 7800
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let base = 1080 / (1 + calc.exp(-(v - 3700) / 930))
    let yv = base * (0.90 + 0.22 * seed / 2147483648)
    mark(X(v), Y(calc.min(1140, yv)), kind: "plus", r: 6.0, c: cyan, w: 2.0)
  }
  for (v, yv) in ((5200, 1030), (5400, 1070), (5600, 1040), (6000, 1035), (6200, 1040), (6600, 1070), (7000, 1060), (7600, 1085), (8100, 1090), (8300, 1040)) {
    mark(X(v), Y(yv), kind: "plus", r: 8.0, c: cyan, w: 2.4)
  }
})
