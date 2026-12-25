// =====================================================================
// 图 10.20 —— 论文中 p 值的分布（双对数坐标）
// 原图：figures/10.20.png（755×748）
// 红曲线为分段拟合；青色 + 为各论文的实测 p 值。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red

#let W = 755
#let H = 748
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, rtxt, mark, axes, smooth, bg, st) = (K.P, K.L, K.line, K.txt, K.rtxt, K.mark, K.axes, K.smooth, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(18), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cyan = rgb("#00c8d8")
  let x0 = 58
  let x1 = 732
  let yb = 644
  let yt = 22
  let LX(v) = x0 + (calc.log(v, base: 10) + 3) / 3 * (x1 - x0)
  let LY(v) = yb - (calc.log(v, base: 10) - 2) / 2.78 * (yb - yt)

  axes(x0, yb, x1, yt,
    xt: ((LX(0.001), "0.001"), (LX(0.01), "0.01"), (LX(0.1), "0.1"), (LX(0.5), "0.5"), (LX(1), "1")),
    yt: ((LY(100), "100"), (LY(1000), "1000"), (LY(10000), "10000")),
    w: 2.0, tick: 7, px: 17, xlabel: [p 值], ylabel: [论文])
  // 次刻度（对数）
  for e in (-3, -2, -1, 0) {
    for m in (2, 3, 4, 5, 6, 7, 8, 9) {
      let v = m * calc.pow(10, e)
      if v > 0.001 and v < 1 {
        draw.line(P(LX(v), yb), P(LX(v), yb + 4), stroke: st(c: ink, w: 1.3))
      }
    }
  }

  // 分段拟合曲线
  let ctrl = ((0.001, 40000), (0.01, 12000), (0.05, 5000), (0.10, 3500), (0.15, 2600), (0.18, 1700), (0.22, 300), (0.40, 140), (0.70, 108), (1.0, 100))
  let pp = ctrl.map(p => (LX(p.at(0)), LY(p.at(1))))
  line(smooth(pp, sub: 8), c: red, w: 2.8)

  // 青色 + 实测点（围绕拟曲线散布）
  let seed = 41
  for i in range(150) {
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let r1 = seed / 2147483648
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let r2 = seed / 2147483648
    let lx = -3 + r1 * 3
    let v = calc.pow(10, lx)
    // 拟合曲线值（分段近似）
    let base = if v < 0.18 { 40000 * calc.pow(v / 0.001, -0.42) } else if v < 0.25 { 1700 * calc.pow(0.22 / v, 3.2) } else { 300 * calc.pow(0.22 / v, 1.4) }
    let yv = base * calc.exp(0.55 * (r2 - 0.5))
    let yv2 = calc.min(45000, calc.max(80, yv))
    mark(LX(v), LY(yv2), kind: "plus", r: 4.6, c: cyan, w: 1.8)
  }
})
