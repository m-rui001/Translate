// =====================================================================
// 图 11.61 —— 某 C 语言项目每天缺陷数量的自相关函数
// 原图：figures/11.61.png（764×1736，裁去上方留白，保留下方 ACF 图）
// 橙色棒为各滞后自相关；蓝色虚线为 95% 置信界限。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 745
#let H = 740
#let oy = 985
#let wcm = 10.3
#let K = kit(W, H, wcm, ox: 0, oy: oy)
#let (P, L, line, txt, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(26), lang: "zh", region: "cn")

#context canvas({
  bg()
  let oc = rgb("#c86050")
  let x0 = 148
  let x1 = 712
  let yb = 650
  let yt = 30
  let X(v) = x0 + v / 102 * (x1 - x0)
  let Y(v) = yb - v * (yb - yt)

  axes(x0, yb, x1, yt,
    xt: ((X(0), "0"), (X(20), "20"), (X(40), "40"), (X(60), "60"), (X(80), "80"), (X(100), "100")),
    yt: ((Y(0), "0.0"), (Y(0.2), "0.2"), (Y(0.4), "0.4"), (Y(0.6), "0.6"), (Y(0.8), "0.8"), (Y(1.0), "1.0")),
    w: 2.8, tick: 10, px: 28, xlabel: [滞后], ylabel: [ACF])

  // 每个滞后的橙色竖线
  for i in range(101) {
    let v = if i == 0 { 1.0 }
    else if calc.rem(i, 7) == 0 { 0.36 + 0.07 * calc.sin(i * 0.7) }
    else if calc.rem(i, 7) == 1 { 0.28 + 0.06 * calc.sin(i * 1.1) }
    else { 0.07 + 0.06 * calc.abs(calc.sin(i * 1.8)) }
    draw.line(P(X(i), yb), P(X(i), Y(v)), stroke: st(c: oc, w: 2.6))
  }
  // 置信界蓝虚线
  draw.line(P(x0, Y(0.052)), P(x1, Y(0.052)), stroke: st(c: rgb("#1020b0"), w: 2.8, dash: "dashed"))
})
