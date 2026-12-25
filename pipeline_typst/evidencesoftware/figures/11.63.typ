// =====================================================================
// 图 11.63 —— 两个 AR 模型与两个 MA 模型的偏自相关函数
// 原图：figures/11.63.png（747×1303）
// 四个纵向面板，橙色棒为 PACF，蓝色虚线为 ±95% 置信界。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 747
#let H = 1303
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(27), lang: "zh", region: "cn")

#context canvas({
  bg()
  let oc = rgb("#c86050")
  let blu = rgb("#1020c0")
  // (yt, yb, ylo, ymax, data, equ)
  let panels = (
    (20, 280, -0.1, 0.72, ((1, 0.7), (2, 0), (3, 0.02), (4, 0.03), (5, 0.0), (6, 0.01), (7, 0.03), (8, 0.01), (9, 0.0), (10, 0.0)), [$x_t = 0.8 x_(t-1) + w_t$], true),
    (330, 590, -0.55, 0.12, ((1, -0.5), (2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (8, 0), (9, -0.05), (10, 0)), [$x_t = -0.5 x_(t-1) + w_t$], false),
    (635, 900, -0.32, 0.48, ((1, 0.45), (2, -0.31), (3, 0.19), (4, -0.15), (5, 0.08), (6, -0.06), (7, 0.08), (8, 0.03), (9, 0.06), (10, -0.03)), [$x_t = 0.8 w_(t-1) + w_t$], true),
    (930, 1170, -0.38, 0.12, ((1, -0.35), (2, -0.23), (3, -0.07), (4, -0.07), (5, -0.04), (6, -0.01), (7, 0.02), (8, -0.03), (9, -0.01), (10, 0.07)), [$x_t = -0.5 w_(t-1) + w_t$], false),
  )
  for (yt, yb, ylo, ymax, data, equ, ylab-left) in panels {
    let x0 = 122
    let x1 = 700
    let X(v) = x0 + (v - 0.6) / 10.0 * (x1 - x0)
    let Y(v) = yb - (v - ylo) / (ymax - ylo) * (yb - yt)
    let ticks = if ymax < 0.75 {
      ((Y(0.6), "0.6"), (Y(0.4), "0.4"), (Y(0.2), "0.2"), (Y(0.0), "0.0"))
    } else if ylo < -0.5 {
      ((Y(0.0), "0.0"), (Y(-0.1), "-0.1"), (Y(-0.2), "-0.2"), (Y(-0.3), "-0.3"), (Y(-0.4), "-0.4"), (Y(-0.5), "-0.5"))
    } else if ymax > 0.47 {
      ((Y(0.4), "0.4"), (Y(0.2), "0.2"), (Y(0.0), "0.0"), (Y(-0.2), "-0.2"))
    } else {
      ((Y(0.0), "0.0"), (Y(-0.1), "-0.1"), (Y(-0.2), "-0.2"), (Y(-0.3), "-0.3"))
    }
    axes(x0, Y(0), x1, yt,
      xt: ((X(2), "2"), (X(4), "4"), (X(6), "6"), (X(8), "8"), (X(10), "10")),
      yt: ticks, w: 2.6, tick: 8, px: 25, ylabel: [偏自相关])
    draw.line(P(x0 - 8, Y(0.06)), P(x1, Y(0.06)), stroke: st(c: blu, w: 2.6, dash: "dashed"))
    draw.line(P(x0 - 8, Y(-0.06)), P(x1, Y(-0.06)), stroke: st(c: blu, w: 2.6, dash: "dashed"))
    draw.line(P(x0 - 8, Y(0)), P(x1, Y(0)), stroke: st(c: ink, w: 2.6))
    for (lag, v) in data {
      draw.line(P(X(lag), Y(0)), P(X(lag), Y(v)), stroke: st(c: oc, w: 3.2))
    }
    if ylab-left { txt(X(5.4), yt + 42, equ, px: 29) } else { txt(X(5.4), yb - 46, equ, px: 29) }
    txt(X(5.4), yb + 34, [滞后], px: 27)
  }
})
