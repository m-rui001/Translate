// =====================================================================
// 图 11.6 —— 功能点规模与工作量（双对数坐标）
// 原图：figures/11.6.png（773×1902，裁去上方空白，保留散点图）
// 棕色 + 为实测；红/绿/蓝直线为四种不同模型/分位的拟合。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red, blue, green

#let W = 773
#let H = 1000
#let oy = 920
#let wcm = 11.8
#let K = kit(W, H, wcm, ox: 0, oy: oy)
#let (P, L, line, txt, mark, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(19), lang: "zh", region: "cn")

#context canvas({
  bg()
  let brn = rgb("#995522")
  let grn = rgb("#00a000")
  let x0 = 90
  let x1 = 742
  let yb = 950
  let yt = 28
  let X(v) = x0 + (calc.log(v, base: 10) - calc.log(60, base: 10)) / (calc.log(2200, base: 10) - calc.log(60, base: 10)) * (x1 - x0)
  let Y(v) = yb - (calc.log(v, base: 10) - calc.log(300, base: 10)) / (calc.log(12000, base: 10) - calc.log(300, base: 10)) * (yb - yt)

  axes(x0, yb, x1, yt,
    xt: ((X(100), "100"), (X(200), "200"), (X(500), "500"), (X(1000), "1000"), (X(2000), "2000")),
    yt: ((Y(500), "500"), (Y(1000), "1000"), (Y(2000), "2000"), (Y(5000), "5000"), (Y(10000), "10000")),
    w: 2.0, tick: 8, px: 20, xlabel: [规模（功能点）], ylabel: [工作量（小时）])

  // 四条拟合直线
  line(((X(60), Y(340)), (X(2200), Y(4300))), c: red, w: 2.6)
  line(((X(60), Y(550)), (X(2200), Y(6300))), c: grn, w: 2.4)
  line(((X(90), Y(300)), (X(2200), Y(2700))), c: grn, w: 2.4)
  line(((X(115), Y(300)), (X(2200), Y(9500))), c: blue, w: 2.4)

  // 棕色 + 数据点
  let pts = (
    (80, 620), (90, 570), (140, 520), (150, 1000), (170, 300), (230, 900), (350, 750),
    (500, 1500), (550, 1700), (850, 820), (900, 800), (900, 2400), (1200, 2500),
    (1650, 2000), (1700, 5900), (900, 10000),
  )
  for (xv, yv) in pts {
    mark(X(xv), Y(yv), kind: "plus", r: 9, c: brn, w: 2.4)
  }
})
