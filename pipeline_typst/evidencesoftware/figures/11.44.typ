// =====================================================================
// 图 11.44 —— 按沟通频率细分的估计工作量与实际工作量
// 原图：figures/11.44.png（755×708）
// 红色 +：每日沟通；青色 +：非每日；两条同色直线为各自拟合。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red

#let W = 755
#let H = 708
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, rect, txt, mark, axes, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.mark, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(21), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cyan = rgb("#00e8e8")
  let x0 = 84
  let x1 = 742
  let yb = 632
  let yt = 26
  let X(v) = x0 + (v - 500) / 14000 * (x1 - x0)
  let Y(v) = yb - (v - 500) / 16000 * (yb - yt)

  axes(x0, yb, x1, yt,
    xt: ((X(2000), "2000"), (X(6000), "6000"), (X(10000), "10000"), (X(14000), "14000")),
    yt: ((Y(5000), "5000"), (Y(10000), "10000"), (Y(15000), "15000")),
    w: 2.2, tick: 8, px: 21, xlabel: [估计值], ylabel: [实际值])

  // 红色拟合线与青色拟合线
  line(((X(900), Y(900)), (X(13200), Y(16000))), c: red, w: 2.6)
  line(((X(850), Y(750)), (X(5600), Y(9300))), c: cyan, w: 2.6)

  // 每日（红 +）
  let rpts = ((1100, 1400), (1600, 2100), (1800, 2100), (2000, 2000), (2300, 2700), (2600, 2600), (2800, 2800), (3200, 3900), (10000, 12800), (12800, 12800), (11500, 14700), (13000, 16000))
  for (xv, yv) in rpts { mark(X(xv), Y(yv), kind: "plus", r: 10, c: red, w: 2.6) }
  // 非每日（青 +）
  let cpts = ((800, 700), (950, 900), (1000, 1100), (1150, 1500), (1400, 4300), (5700, 11200), (5700, 7400))
  for (xv, yv) in cpts { mark(X(xv), Y(yv), kind: "plus", r: 10, c: cyan, w: 2.6) }

  // 图例（右下）
  rect(X(10000), Y(3200), X(10450), Y(2600), fill: red, c: black, w: 2.0)
  txt(X(10800), Y(2900), [每日], px: 28, anchor: "west")
  rect(X(10000), Y(1500), X(10450), Y(900), fill: cyan, c: black, w: 2.0)
  txt(X(10800), Y(1200), [非每日], px: 28, anchor: "west")
})
