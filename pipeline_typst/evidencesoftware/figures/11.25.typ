// =====================================================================
// 图 11.25 —— 1990–2001 年销量：正弦波 + 直线模型
// 原图：figures/11.25.png（761×775）
// 绿：原始数据；蓝：正弦波+直线拟合；红：分段直线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red, blue

#let W = 761
#let H = 775
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, rect, txt, axes, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(22), lang: "zh", region: "cn")

#context canvas({
  bg()
  let grn = rgb("#00e000")
  let x0 = 128
  let x1 = 738
  let yb = 682
  let yt = 26
  let X(v) = x0 + (v - 1989.4) / 12.4 * (x1 - x0)
  let Y(v) = yb - (v - 52) / 70 * (yb - yt)

  axes(x0, yb, x1, yt,
    xt: ((X(1990), "1990"), (X(1992), "1992"), (X(1994), "1994"), (X(1996), "1996"), (X(1998), "1998"), (X(2000), "2000")),
    yt: ((Y(60), "60"), (Y(70), "70"), (Y(80), "80"), (Y(90), "90"), (Y(100), "100"), (Y(110), "110"), (Y(120), "120")),
    w: 2.2, tick: 8, px: 22, xlabel: [日期], ylabel: [销量（百万）])
  draw.line(P(x0, 14), P(x0, yb), stroke: st(c: ink, w: 2.2))

  // 数据曲线（绿色，噪声较大）与模型曲线（蓝色）
  let gpts = ()
  let bpts = ()
  let seed = 37
  for i in range(241) {
    let yr = 1990.3 + i / 240 * 11.0
    let base = 74 + 2.4 * (yr - 1990) + (if yr > 1997.5 { -8 } else { 0 })
    let amp = if yr > 1998.2 { 8.0 } else { 8.5 }
    let phase = (yr - 1990) * 1.72
    let sine = amp * calc.sin(phase + 0.6)
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let noise = (seed / 2147483648 - 0.5) * 7.5
    let yv = calc.max(55, calc.min(119, base + sine + noise))
    gpts.push((X(yr), Y(yv)))
    bpts.push((X(yr), Y(base + sine)))
  }
  line(gpts, c: grn, w: 2.0)
  line(bpts, c: blue, w: 2.6)

  // 红色分段直线
  line(((X(1989.5), Y(69)), (X(1997.5), Y(102))), c: red, w: 2.8)
  line(((X(1997.5), Y(102)), (X(1997.5), Y(78))), c: red, w: 2.8)
  line(((X(1997.5), Y(78)), (X(2001), Y(78))), c: red, w: 2.8)

  // 图例
  rect(X(1992.9), Y(65.5), X(1993.3), Y(63.2), fill: red, c: black, w: 1.4)
  txt(X(1993.7), Y(64.5), [两条直线], px: 26, anchor: "west")
  rect(X(1992.9), Y(60.7), X(1993.3), Y(58.4), fill: grn, c: black, w: 1.4)
  txt(X(1993.7), Y(59.5), [数据], px: 26, anchor: "west")
  rect(X(1992.9), Y(55.7), X(1993.3), Y(53.4), fill: blue, c: black, w: 1.4)
  txt(X(1993.7), Y(54.5), [正弦波+直线], px: 26, anchor: "west")
})
