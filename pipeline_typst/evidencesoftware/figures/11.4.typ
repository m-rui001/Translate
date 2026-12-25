// =====================================================================
// 图 11.4 —— 经过天数与代码行数（另一数据集）
// 原图：figures/11.4.png（761×748）
// 绿色 + 为实测；红线线性下降；蓝线为两条二次边界曲线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red, blue, green

#let W = 761
#let H = 748
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, mark, axes, smooth, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.axes, K.smooth, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(18), lang: "zh", region: "cn")

#context canvas({
  bg()
  let grn = rgb("#00e000")
  let x0 = 72
  let x1 = 740
  let yb = 650
  let yt = 22
  let X(v) = x0 + v / 25 * (x1 - x0)
  let Y(v) = yb - v / 950 * (yb - yt)

  axes(x0, yb, x1, yt,
    xt: ((X(0), "0"), (X(5), "5"), (X(10), "10"), (X(15), "15"), (X(20), "20"), (X(25), "25")),
    yt: ((Y(0), "0"), (Y(200), "200"), (Y(400), "400"), (Y(600), "600"), (Y(800), "800")),
    w: 2.0, tick: 7, px: 18, xlabel: [经过天数], ylabel: [代码行数（千行）])

  // 红色直线（下降）
  line(((X(0), Y(760)), (X(25), Y(500))), c: red, w: 2.6)
  // 两条蓝色曲线
  let up = ()
  let lo = ()
  for i in range(51) {
    let v = i / 50 * 25
    up.push((X(v), Y(60 + 5.2 * v)))
    lo.push((X(v), Y(20 + 12.0 * v - 0.42 * v * v)))
  }
  line(up, c: blue, w: 2.6)
  line(lo, c: blue, w: 2.6)

  // 绿色 + 散点
  let pts = (
    (0.3, 180), (1.5, 300), (1.9, 340), (2.0, 720), (2.2, 820), (2.4, 420), (2.5, 510),
    (3.6, 430), (6.5, 90), (7.5, 220), (8.2, 160), (8.6, 300), (9.2, 150), (9.3, 80),
    (9.4, 30), (10.5, 360), (11.1, 480), (12.0, 580), (12.4, 210), (13.6, 300),
    (15.3, 120), (17.5, 260), (18.1, 90), (19.2, 70), (20.4, 190), (22.3, 40),
  )
  for (xv, yv) in pts {
    mark(X(xv), Y(yv), kind: "plus", r: 9, c: grn, w: 2.4)
  }
})
