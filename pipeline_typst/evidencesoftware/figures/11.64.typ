// =====================================================================
// 图 11.64 —— 六种语言源码缩进的自相关函数（2 列 × 3 行）
// 原图：figures/11.64.png（1418×1015）
// 橙色棒为各滞后的 ACF；蓝色虚线为 95% 置信界。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 1418
#let H = 1015
#let wcm = 16.6
#let K = kit(W, H, wcm)
#let (P, L, line, txt, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(26), lang: "zh", region: "cn")

#context canvas({
  bg()
  let oc = rgb("#c86050")
  let blu = rgb("#1020c0")
  let names = ("cpp", "java", "pl", "c", "php", "py")
  for idx in range(6) {
    let row = calc.div-euclid(idx, 2)
    let col = calc.rem(idx, 2)
    let x0 = 92 + col * 690
    let x1 = x0 + 610
    let yt = 30 + row * 328
    let yb = yt + 262
    let X(v) = x0 + v / 102 * (x1 - x0)
    let Y(v) = yb - v * (yb - yt)
    axes(x0, yb, x1, yt,
      xt: ((X(0), "0"), (X(20), "20"), (X(40), "40"), (X(60), "60"), (X(80), "80"), (X(100), "100")),
      yt: ((Y(0), "0.0"), (Y(0.5), "0.5"), (Y(1.0), "1.0")),
      w: 2.2, tick: 8, px: 22)
    draw.line(P(x0, Y(0.08)), P(x1, Y(0.08)), stroke: st(c: blu, w: 2.2, dash: "dashed"))
    draw.line(P(x0, Y(0)), P(x1, Y(0)), stroke: st(c: ink, w: 2.2))
    for lag in range(101) {
      let v = if lag == 0 { 1.0 }
      else if idx == 0 { 0.06 + 0.07 * calc.abs(calc.sin(lag * 0.7)) + (if calc.rem(lag, 20) < 4 { 0.04 } else { 0 }) }
      else if idx == 1 { 0.05 + 0.09 * calc.abs(calc.sin(lag * 0.9)) + (if calc.rem(lag, 25) < 5 { 0.05 } else { 0 }) }
      else if idx == 2 { if lag == 13 { 0.38 } else if lag == 27 { 0.42 } else if lag == 40 { 0.28 } else { 0.04 + 0.05 * calc.abs(calc.sin(lag * 0.5)) } }
      else if idx == 3 { if lag == 12 { 0.42 } else if lag == 25 { 0.34 } else if lag == 38 { 0.3 } else { 0.05 + 0.05 * calc.abs(calc.sin(lag * 0.6)) } }
      else if idx == 4 { if calc.rem(lag, 6) == 0 and lag > 0 { 0.42 * calc.pow(0.88, calc.div-euclid(lag, 6)) } else { 0.03 + 0.04 * calc.abs(calc.sin(lag * 0.8)) } }
      else { if calc.rem(lag, 8) == 0 and lag > 0 { 0.48 * calc.pow(0.82, calc.div-euclid(lag, 8)) } else { 0.03 + 0.04 * calc.abs(calc.sin(lag * 0.7)) } }
      draw.line(P(X(lag), Y(0)), P(X(lag), Y(calc.min(1.0, v))), stroke: st(c: oc, w: 1.8))
    }
    txt(x0 + 6, yt - 2, names.at(idx), px: 26, anchor: "south-west")
  }
})
