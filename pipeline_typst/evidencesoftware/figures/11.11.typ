// =====================================================================
// 图 11.11 —— 安全领域工作年限与检测到的漏洞百分比
// 原图：figures/11.11.png（761×784）
// 绿色 + 为实测；红线为线性下降拟合；蓝线为折线拟合。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red, blue

#let W = 761
#let H = 784
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, mark, axes, smooth, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.axes, K.smooth, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(21), lang: "zh", region: "cn")

#context canvas({
  bg()
  let grn = rgb("#00e000")
  let x0 = 98
  let x1 = 738
  let yb = 690
  let yt = 30
  let X(v) = x0 + v / 7.3 * (x1 - x0)
  let Y(v) = yb - v / 106 * (yb - yt)

  axes(x0, yb, x1, yt,
    xt: ((X(0), "0"), (X(1), "1"), (X(2), "2"), (X(3), "3"), (X(4), "4"), (X(5), "5"), (X(6), "6"), (X(7), "7")),
    yt: ((Y(0), "0"), (Y(20), "20"), (Y(40), "40"), (Y(60), "60"), (Y(80), "80"), (Y(100), "100")),
    w: 2.2, tick: 8, px: 21, xlabel: [安全领域工作年限], ylabel: [检测到的漏洞百分比])
  draw.line(P(x0, 16), P(x0, yb), stroke: st(c: ink, w: 2.2))

  // 红线线性下降
  line(((X(0), Y(73)), (X(7.2), Y(9))), c: red, w: 2.8)
  // 蓝线折线
  let bp = ((0, 53.5), (0.6, 58), (1.0, 60), (1.5, 61), (2.0, 61.5), (2.5, 60.5), (3.0, 58), (3.5, 51), (4.0, 43), (4.5, 35), (5.0, 27), (5.5, 18), (6.0, 9), (6.45, 0))
  line(smooth(bp.map(p => (X(p.at(0)), Y(p.at(1)))), sub: 4), c: blue, w: 2.8)

  // 绿色 + 数据点
  let pts = (
    (0, 0), (1, 0), (2, 0), (3, 0), (5, 0), (7, 0),
    (0, 100), (1, 100), (2, 100), (3, 100),
    (0, 75), (1, 50), (1, 36), (1, 29),
    (2, 80), (2, 75), (2, 65), (2, 62), (2, 57), (2, 37), (2, 28), (2, 13),
    (3, 75), (3, 40),
    (4, 67), (4, 23),
    (5, 33),
  )
  for (xv, yv) in pts {
    mark(X(xv), Y(yv), kind: "plus", r: 9, c: grn, w: 2.4)
  }
})
