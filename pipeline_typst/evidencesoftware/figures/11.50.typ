// =====================================================================
// 图 11.50 —— 不同数据子集的逻辑方程外推比较（Linux SLOC）
// 原图：figures/11.50.png（761×742）
// 棕色 + 为观测；红/绿/紫/青曲线分别为用不同天数子集拟合的外推。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red

#let W = 761
#let H = 742
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, mark, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(23), lang: "zh", region: "cn")

#context canvas({
  bg()
  let brn = rgb("#c07060")
  let grn = rgb("#00e000")
  let pur = rgb("#800080")
  let cyan = rgb("#00e0e0")
  let x0 = 84
  let x1 = 734
  let yb = 660
  let yt = 26
  let X(v) = x0 + v / 6100 * (x1 - x0)
  let Y(v) = yb - v / 8.4 * (yb - yt)

  axes(x0, yb, x1, yt,
    xt: ((X(0), "0"), (X(1000), "1000"), (X(2000), "2000"), (X(3000), "3000"), (X(4000), "4000"), (X(5000), "5000"), (X(6000), "6000")),
    yt: ((Y(0), "0"), (Y(2), "2"), (Y(4), "4"), (Y(6), "6"), (Y(8), "8")),
    w: 2.4, tick: 8, px: 23, xlabel: [1.0 版本发布天数], ylabel: [Linux 内核规模（MLOC）])

  // 第一条红色曲线（早期子集，陡升冲出顶部）
  let r1 = ()
  for i in range(81) {
    let v = i / 80 * 4300
    let yv = 8.6 / (1 + calc.exp(-(v - 2950) / 640))
    r1.push((X(v), Y(yv)))
  }
  line(r1, c: red, w: 2.8)
  // 绿色曲线（预测到 5300 达 8.3）
  let r2 = ()
  for i in range(101) {
    let v = i / 100 * 5350
    let yv = 8.5 / (1 + calc.exp(-(v - 3050) / 760))
    r2.push((X(v), Y(yv)))
  }
  line(r2, c: grn, w: 2.8)
  // 紫色曲线（平缓至 7.6）
  let r3 = ()
  for i in range(121) {
    let v = i / 120 * 6050
    let yv = 7.75 / (1 + calc.exp(-(v - 2900) / 880))
    r3.push((X(v), Y(yv)))
  }
  line(r3, c: pur, w: 2.8)
  // 青色曲线（更早饱和至 6.8）
  let r4 = ()
  for i in range(121) {
    let v = i / 120 * 6050
    let yv = 6.8 / (1 + calc.exp(-(v - 2700) / 760))
    r4.push((X(v), Y(yv)))
  }
  line(r4, c: cyan, w: 2.8)

  // 棕色 + 观测点
  let seed = 83
  for i in range(190) {
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let v = 80 + seed / 2147483648 * 5250
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let base = 7.75 / (1 + calc.exp(-(v - 2900) / 880))
    let yv = base * (0.94 + 0.12 * seed / 2147483648)
    mark(X(v), Y(calc.min(8.3, yv)), kind: "plus", r: 8.0, c: brn, w: 2.4)
  }
  for (v, yv) in ((5100, 8.35), (5300, 8.3)) {
    mark(X(v), Y(yv), kind: "plus", r: 10, c: brn, w: 2.6)
  }
})
