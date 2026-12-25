// =====================================================================
// 图 11.32 —— 包含给定 LOC 的 Java 程序中使用的 API 数量
// 原图：figures/11.32.png（769×1715，裁去上方留白，保留散点图）
// 棕色 + 为各程序；红/蓝为泊松拟合，绿/青为置信带，黄为 loess。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red, blue

#let W = 769
#let H = 760
#let oy = 960
#let wcm = 10.5
#let K = kit(W, H, wcm, ox: 0, oy: oy)
#let (P, L, line, txt, mark, axes, smooth, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.axes, K.smooth, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(22), lang: "zh", region: "cn")

#context canvas({
  bg()
  let brn = rgb("#c0603a")
  let yel = rgb("#e8e800")
  let grn = rgb("#00e000")
  let cyan = rgb("#00e0e0")
  let x0 = 86
  let x1 = 736
  let yb = 682
  let yt = 26
  let X(v) = x0 + (calc.log(v, base: 10) - 2) / 6.5 * (x1 - x0)
  let Y(v) = yb - v / 27.5 * (yb - yt)

  axes(x0, yb, x1, yt,
    xt: ((X(1e3), "1e+03"), (X(1e5), "1e+05"), (X(1e7), "1e+07")),
    yt: ((Y(0), "0"), (Y(5), "5"), (Y(10), "10"), (Y(15), "15"), (Y(20), "20"), (Y(25), "25")),
    w: 2.2, tick: 8, px: 21, xlabel: [代码行数], ylabel: [API])

  // 棕色 + 密集散点（在 1e2–1e6 之间形成阶梯状带）
  let seed = 43
  for i in range(900) {
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let lx = 2.1 + seed / 2147483648 * 5.5
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let r = seed / 2147483648
    let base = 0.78 * (lx - 2.0) + 0.6
    let yv = base + r * (1.8 + 0.9 * calc.max(0, lx - 2.0)) - 0.5
    let yy = calc.max(0.15, calc.min(26.5, yv))
    mark(X(calc.pow(10, lx)), Y(yy), kind: "plus", r: 4.6, c: brn, w: 1.5)
  }

  // 拟合曲线
  let redp = ((1e2, 0.4), (1e3, 1.7), (1e4, 3.6), (1e5, 7.0), (1e6, 11.2), (1e7, 16.2), (1e8, 21.0))
  let blup = ((1e2, 1.35), (1e3, 2.3), (1e4, 4.0), (1e5, 7.4), (1e6, 11.5), (1e7, 16.0), (1e8, 19.5))
  let grnp = ((1e2, 2.55), (1e3, 3.1), (1e4, 4.6), (1e5, 7.9), (1e6, 12.4), (1e7, 18.0), (1e8, 22.5))
  let cynp = ((1e2, 2.15), (1e3, 2.6), (1e4, 4.0), (1e5, 7.1), (1e6, 11.0), (1e7, 16.0), (1e8, 20.5))
  let yelp = ((1e2, 0.95), (1e3, 1.0), (1e4, 1.9), (1e5, 5.5), (1e6, 9.8), (1e7, 15.5))
  line(smooth(redp.map(p => (X(p.at(0)), Y(p.at(1)))), sub: 8), c: red, w: 2.4)
  line(smooth(blup.map(p => (X(p.at(0)), Y(p.at(1)))), sub: 8), c: blue, w: 2.4)
  line(smooth(grnp.map(p => (X(p.at(0)), Y(p.at(1)))), sub: 8), c: grn, w: 2.4)
  line(smooth(cynp.map(p => (X(p.at(0)), Y(p.at(1)))), sub: 8), c: cyan, w: 2.4)
  line(smooth(yelp.map(p => (X(p.at(0)), Y(p.at(1)))), sub: 8), c: yel, w: 2.4)
})
