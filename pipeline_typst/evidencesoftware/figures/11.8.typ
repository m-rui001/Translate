// =====================================================================
// 图 11.8 —— Linux 内核规模随天数的增长与二次模型
// 原图：figures/11.8.png（760×1723，裁去上方空白，保留曲线图）
// 绿色 + 为实测；红线为二次拟合；红虚线为置信带；蓝竖线为峰值位置。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red, blue

#let W = 760
#let H = 720
#let oy = 980
#let wcm = 10.3
#let K = kit(W, H, wcm, ox: 0, oy: oy)
#let (P, L, line, txt, mark, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(20), lang: "zh", region: "cn")

#context canvas({
  bg()
  let grn = rgb("#00e000")
  let x0 = 78
  let x1 = 740
  let yb = 690
  let yt = 22
  let X(v) = x0 + (v - 3000) / 4500 * (x1 - x0)
  let Y(v) = yb - (v - 1) / 7.3 * (yb - yt)

  axes(x0, yb, x1, yt,
    xt: ((X(3000), "3000"), (X(4000), "4000"), (X(5000), "5000"), (X(6000), "6000"), (X(7000), "7000")),
    yt: ((Y(1), "1"), (Y(2), "2"), (Y(3), "3"), (Y(4), "4"), (Y(5), "5"), (Y(6), "6"), (Y(7), "7"), (Y(8), "8")),
    w: 2.0, tick: 8, px: 19, xlabel: [天数], ylabel: [Linux 内核规模（MLOC）])

  // 二次拟合及置信带
  let f(v) = -0.00000052 * calc.pow(v - 5900, 2) + 7.8
  let c1 = ()
  let c2 = ()
  let c3 = ()
  for i in range(91) {
    let v = 3000 + i / 90 * 4500
    let yy = f(v)
    c1.push((X(v), Y(yy)))
    c2.push((X(v), Y(yy + 0.38)))
    c3.push((X(v), Y(yy - 0.38)))
  }
  line(c1, c: red, w: 2.4)
  line(c2, c: red, w: 1.8, dash: "dashed")
  line(c3, c: red, w: 1.8, dash: "dashed")

  // 蓝竖线（峰值/预测点）
  draw.line(P(X(5250), yb), P(X(5250), Y(8.1)), stroke: st(c: blue, w: 2.4))

  // 绿色 + 实测点
  let pts = ((3020, 4.3), (3100, 4.4), (3170, 4.7), (3240, 4.9), (3310, 5.0), (3380, 5.1), (3460, 5.0), (3550, 5.1), (3640, 5.2), (3730, 5.4), (3820, 5.6), (3910, 5.9), (4000, 5.8), (4100, 6.0), (4200, 6.1), (4290, 6.3), (4380, 6.4), (4470, 6.6), (4560, 6.6), (4650, 6.8), (4740, 7.0), (4830, 7.2), (4920, 7.3), (5010, 7.6), (5100, 7.9), (5170, 8.0), (5220, 8.2))
  for (xv, yv) in pts {
    mark(X(xv), Y(yv), kind: "plus", r: 9, c: grn, w: 2.4)
  }
})
