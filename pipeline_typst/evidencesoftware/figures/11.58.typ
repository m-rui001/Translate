// =====================================================================
// 图 11.58 —— log(SLOC) 与 log(文件数) 的密度散点及分位数线
// 原图：figures/11.58.png（773×753）
// 浅蓝散点为各模块；红/绿/蓝线分别为 50%、95%、5% 分位数。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red, blue

#let W = 773
#let H = 753
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, rect, txt, circle, axes, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.circle, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(26), lang: "zh", region: "cn")

#context canvas({
  bg()
  let grn = rgb("#00e000")
  let dotc = rgb("#7fb8d8")
  let x0 = 110
  let x1 = 744
  let yb = 652
  let yt = 26
  let X(v) = x0 + v / 11.0 * (x1 - x0)
  let Y(v) = yb - (v - 1.5) / 15.5 * (yb - yt)

  axes(x0, yb, x1, yt,
    xt: ((X(0), "0"), (X(2), "2"), (X(4), "4"), (X(6), "6"), (X(8), "8"), (X(10), "10")),
    yt: ((Y(2), "2"), (Y(4), "4"), (Y(6), "6"), (Y(8), "8"), (Y(10), "10"), (Y(12), "12"), (Y(14), "14"), (Y(16), "16")),
    w: 2.4, tick: 9, px: 25, xlabel: [log(文件数)], ylabel: [log(SLOC)])

  // 分位数线：y = a + b x
  line(((X(0), Y(5.2)), (X(11), Y(16.0))), c: red, w: 2.8)
  line(((X(0), Y(6.7)), (X(11), Y(16.8))), c: grn, w: 2.8)
  line(((X(0), Y(3.5)), (X(11), Y(15.6))), c: blue, w: 2.8)

  // 浅蓝散点云（沿 50% 线，对数正态噪声）
  let seed = 47
  for i in range(1300) {
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let xv = -0.25 + seed / 2147483648 * 11.4
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let r = seed / 2147483648
    let yv = 5.3 + 0.98 * xv + (r + seed / 2147483648 * 0.0 - 1) * 0
    // 用两个伪随机数近似正态
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let r2 = seed / 2147483648
    let gauss = (r + r2 - 1.0) * 2.0
    let yy = 5.3 + 0.98 * xv + gauss * (0.55 + 0.08 * calc.max(0, xv))
    if yy > 1.8 and yy < 16.8 and xv > -0.35 {
      circle(X(xv), Y(yy), 3.6, fill: dotc.transparentize(30%), c: dotc.transparentize(30%), w: 0.3)
    }
  }
  // 单个高离群点
  circle(X(7.0), Y(16.0), 4.5, fill: dotc, c: dotc, w: 0.5)

  // 图例（右下）
  rect(X(7.8), Y(5.0), X(8.2), Y(4.1), fill: red, c: black, w: 2.0)
  txt(X(8.5), Y(4.55), [50%分位数], px: 28, anchor: "west")
  rect(X(7.8), Y(3.3), X(8.2), Y(2.4), fill: grn, c: black, w: 2.0)
  txt(X(8.5), Y(2.85), [95%分位数], px: 28, anchor: "west")
  rect(X(7.8), Y(1.6), X(8.2), Y(0.7), fill: blue, c: black, w: 2.0)
  txt(X(8.5), Y(1.15), [5%分位数], px: 28, anchor: "west")
})
