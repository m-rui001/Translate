// =====================================================================
// 图 11.2 —— 代码行数与经过天数的关系（FreeBSD）
// 原图：figures/11.2.png（768×1135，裁去上方空白，保留下方散点图）
// 青色 + 为提交记录，红线为线性拟合（截距约 1000 行）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red

#let W = 768
#let H = 730
#let oy = 400
#let wcm = 13.3
#let K = kit(W, H, wcm, ox: 0, oy: oy)
#let (P, L, line, txt, mark, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(19), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cyan = rgb("#00b8c8")
  let x0 = 62
  let x1 = 740
  let yb = 690
  let yt = 18
  let X(v) = x0 + v / 4600 * (x1 - x0)
  let Y(v) = yb - v / 1480 * (yb - yt)

  axes(x0, yb, x1, yt,
    xt: ((X(0), "0"), (X(1000), "1000"), (X(2000), "2000"), (X(3000), "3000"), (X(4000), "4000")),
    yt: ((Y(0), "0"), (Y(200), "200"), (Y(400), "400"), (Y(600), "600"), (Y(800), "800"), (Y(1000), "1000"), (Y(1200), "1200"), (Y(1400), "1400")),
    w: 2.0, tick: 7, px: 18, xlabel: [经过天数], ylabel: [代码行数（千行）])

  // 红色拟合直线
  line(((X(0), Y(80)), (X(4550), Y(1440))), c: red, w: 2.8)

  // 青色 + 散点：沿逐渐加速的阶梯带分布
  let seed = 19
  for i in range(120) {
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let d = 60 + seed / 2147483648 * 4200
    let base = 0.000095 * d * d + 0.05 * d + 60
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let noise = (seed / 2147483648 - 0.5) * (180 + 0.05 * d)
    let v = calc.max(20, calc.min(1420, base + noise))
    mark(X(d), Y(v), kind: "plus", r: 5.2, c: cyan, w: 1.9)
  }
})
