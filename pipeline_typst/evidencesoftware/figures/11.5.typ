// =====================================================================
// 图 11.5 —— 公司成立天数与代码行数（上下两幅残差诊断）
// 原图：figures/11.5.png（759×2827，裁去上方留白，保留两幅图）
// 上：绿色 + 为实测，红线为拟合，红色虚线为残差；
// 下：同一数据，红/蓝两条拟合线与蓝色虚线残差。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red, blue

#let W = 759
#let H = 1520
#let oy = 1280
#let wcm = 6.4
#let K = kit(W, H, wcm, ox: 0, oy: oy)
#let (P, L, line, txt, mark, axes, smooth, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.axes, K.smooth, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(22), lang: "zh", region: "cn")

#context canvas({
  bg()
  let grn = rgb("#00e000")
  let x0 = 78
  let x1 = 732
  let X(v) = x0 + (calc.log(v, base: 10) - calc.log(400, base: 10)) / (calc.log(1700, base: 10) - calc.log(400, base: 10)) * (x1 - x0)

  // 上图
  let yb = 660
  let yt = 30
  let Y(v) = yb - (calc.log(v, base: 10) - calc.log(3500, base: 10)) / (calc.log(15000, base: 10) - calc.log(3500, base: 10)) * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((X(400), "400"), (X(600), "600"), (X(800), "800"), (X(1000), "1000"), (X(1400), "1400")),
    yt: ((Y(4000), "4000"), (Y(6000), "6000"), (Y(8000), "8000"), (Y(10000), "10000"), (Y(12000), "12000"), (Y(14000), "14000")),
    w: 2.0, tick: 8, px: 20, xlabel: [公司成立天数], ylabel: [代码行数])
  // 红色拟合线
  line(((X(400), Y(3600)), (X(1700), Y(14500))), c: red, w: 2.4)
  // 绿色点与红色残差竖线
  let pts = ((450, 4300), (470, 4500), (500, 4700), (520, 4900), (560, 5100), (600, 5400), (640, 5600), (680, 5800), (720, 6100), (760, 6400), (800, 6600), (850, 7000), (900, 7200), (950, 7400), (1000, 8100), (1050, 8400), (1100, 9000), (1150, 9800), (1200, 11000), (1300, 12000))
  for (xv, yv) in pts {
    mark(X(xv), Y(yv), kind: "plus", r: 8, c: grn, w: 2.2)
    let fit = 3600 * calc.pow(xv / 400, 1.75)
    draw.line(P(X(xv), Y(yv)), P(X(xv), Y(fit)), stroke: st(c: red, w: 1.5, dash: "dashed"))
  }

  // 下图
  let yb2 = 1490
  let yt2 = 820
  let Y2(v) = yb2 - (calc.log(v, base: 10) - calc.log(3500, base: 10)) / (calc.log(15000, base: 10) - calc.log(3500, base: 10)) * (yb2 - yt2)
  axes(x0, yb2, x1, yt2,
    xt: ((X(400), "400"), (X(600), "600"), (X(800), "800"), (X(1000), "1000"), (X(1400), "1400")),
    yt: ((Y2(4000), "4000"), (Y2(6000), "6000"), (Y2(8000), "8000"), (Y2(10000), "10000"), (Y2(12000), "12000"), (Y2(14000), "14000")),
    w: 2.0, tick: 8, px: 20, xlabel: [公司成立天数], ylabel: [代码行数])
  line(((X(400), Y2(3800)), (X(1700), Y2(13000))), c: red, w: 2.4)
  line(((X(400), Y2(4000)), (X(1700), Y2(11500))), c: blue, w: 2.4)
  for (xv, yv) in pts {
    mark(X(xv), Y2(yv), kind: "plus", r: 8, c: grn, w: 2.2)
    let fit = 4000 * calc.pow(xv / 400, 1.55)
    draw.line(P(X(xv), Y2(yv)), P(X(xv), Y2(fit)), stroke: st(c: blue, w: 1.5, dash: "dashed"))
  }
})
