// =====================================================================
// 图 11.23 —— Linux 内核安装量与发布日期后的时长（双对数纵轴）
// 原图：figures/11.23.png（773×761）
// 棕色 + 为各版本安装量；绿/蓝线为增长趋势（原地发布后时间）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, blue

#let W = 773
#let H = 761
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, mark, axes, smooth, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.axes, K.smooth, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(20), lang: "zh", region: "cn")

#context canvas({
  bg()
  let brn = rgb("#c0603a")
  let grn = rgb("#00c000")
  let x0 = 108
  let x1 = 740
  let yb = 682
  let yt = 24
  let X(v) = x0 + v / 5600 * (x1 - x0)
  let Y(v) = yb - (calc.log(v, base: 10) - 0) / 5.2 * (yb - yt)

  axes(x0, yb, x1, yt,
    xt: ((X(0), "0"), (X(1000), "1000"), (X(2000), "2000"), (X(3000), "3000"), (X(4000), "4000"), (X(5000), "5000")),
    yt: ((Y(1), "1"), (Y(100), "100"), (Y(10000), "10000")),
    w: 2.0, tick: 8, px: 19, xlabel: [时长（天）], ylabel: [安装量])

  // 棕色 + 大量版本点（对数均匀 + 簇状条带）
  let seed = 97
  for i in range(900) {
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let d = 150 + seed / 2147483648 * 5200
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let r = seed / 2147483648
    // 主带 10–8000 及上方离群点
    let ly = if calc.rem(i, 9) == 0 { 1.0 + r * 4.2 } else { 1.0 + r * 3.2 }
    let yv = calc.pow(10, ly)
    if yv > 1 and yv < 80000 {
      mark(X(d), Y(yv), kind: "plus", r: 3.4, c: brn, w: 1.3)
    }
  }

  // 绿色与蓝色趋势线
  let gp = ((100, 2000), (800, 2600), (1500, 3000), (2200, 3500), (2800, 3700), (3500, 3700), (4300, 4400), (5000, 4800), (5500, 5200))
  line(smooth(gp.map(p => (X(p.at(0)), Y(p.at(1)))), sub: 6), c: grn, w: 2.8)
  let bp = ((100, 1300), (700, 1900), (1400, 2400), (2000, 2900), (2500, 4400), (2800, 6400), (3000, 6500), (3300, 6000), (3700, 5000), (4200, 5200), (4800, 5600), (5500, 7400))
  line(smooth(bp.map(p => (X(p.at(0)), Y(p.at(1)))), sub: 6), c: blue, w: 2.8)
})
