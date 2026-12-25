// =====================================================================
// 图 11.59 —— 给定月份周期内每日邮件的预期最大值与 95% 置信区间
// 原图：figures/11.59.png（772×755）
// 黑色 + 为观测；红线为 GEP 拟合；上下灰色虚线为 95% 置信区间。
// 双对数坐标：重现期（月）与重现水平。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red

#let W = 772
#let H = 755
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, mark, axes, smooth, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.axes, K.smooth, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(24), lang: "zh", region: "cn")

#context canvas({
  bg()
  let gray = rgb("#b8b8b8")
  let x0 = 108
  let x1 = 744
  let yb = 670
  let yt = 26
  let X(v) = x0 + (calc.log(v, base: 10) - calc.log(5, base: 10)) / (calc.log(120, base: 10) - calc.log(5, base: 10)) * (x1 - x0)
  let Y(v) = yb - (calc.log(v, base: 10) - calc.log(60, base: 10)) / (calc.log(360, base: 10) - calc.log(60, base: 10)) * (yb - yt)

  axes(x0, yb, x1, yt,
    xt: ((X(5), "5"), (X(10), "10"), (X(20), "20"), (X(50), "50"), (X(100), "100")),
    yt: ((Y(100), "100"), (Y(150), "150"), (Y(200), "200"), (Y(250), "250"), (Y(300), "300"), (Y(350), "350")),
    w: 2.6, tick: 10, px: 26, xlabel: [重现期（月）], ylabel: [重现水平])

  // 置信区间虚线
  let up = ((5, 92), (8, 110), (12, 132), (18, 162), (25, 200), (40, 250), (60, 295), (85, 325), (115, 350))
  let lo = ((5, 62), (8, 68), (12, 72), (18, 78), (25, 82), (40, 88), (60, 92), (85, 95), (115, 96))
  line(smooth(up.map(p => (X(p.at(0)), Y(p.at(1)))), sub: 8), c: gray, w: 3.0, dash: "dashed")
  line(smooth(lo.map(p => (X(p.at(0)), Y(p.at(1)))), sub: 8), c: gray, w: 3.0, dash: "dashed")
  // 红色拟合线
  line(((X(5), Y(80)), (X(115), Y(270))), c: red, w: 3.0)
  // 黑色 + 观测
  let pts = ((5.1, 76), (5.4, 80), (6.2, 79), (6.8, 81), (7.6, 77), (8.0, 82), (8.6, 85), (9.0, 92), (9.5, 98), (10.2, 105), (13.5, 100), (15.5, 104), (19.5, 104), (27.5, 160), (53.0, 245))
  for (xv, yv) in pts { mark(X(xv), Y(yv), kind: "plus", r: 11, c: black, w: 3.0) }
})
