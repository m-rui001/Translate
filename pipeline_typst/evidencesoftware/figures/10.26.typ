// =====================================================================
// 图 10.26 —— 投标金额的核密度估计（大纲 / 详细 / B 详细）
// 原图：figures/10.26.png（751×2642，裁去上方正文，保留底部密度图）
// 红：大纲；绿：详细；蓝：B 详细。图例为彩色方块。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red, blue

#let W = 751
#let H = 1082
#let oy = 1560
#let wcm = 6.6
#let K = kit(W, H, wcm, ox: 0, oy: oy)
#let (P, L, line, rect, txt, rtxt, bg, st, smooth) = (K.P, K.L, K.line, K.rect, K.txt, K.rtxt, K.bg, K.st, K.smooth)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(22), lang: "zh", region: "cn")

#context canvas({
  bg()
  let grn = rgb("#00e000")
  let x0 = 86
  let x1 = 700
  let yb = 1004
  let yt = 360
  let X(v) = x0 + v * (x1 - x0)
  let Y(v) = yb - v * (yb - yt)

  // 轴
  draw.line(P(x0, yb), P(x1, yb), stroke: st(c: ink, w: 2.0))
  draw.line(P(x0, yt), P(x0, yb), stroke: st(c: ink, w: 2.0))
  rtxt(46, 690, 90deg, [密度], px: 26)
  txt((x0 + x1) / 2, 1072, [投标金额], px: 24)

  // 图例
  rect(104, 398, 128, 422, fill: red, c: black, w: 1.5)
  txt(176, 410, [大纲], px: 24, anchor: "west")
  rect(104, 446, 128, 470, fill: grn, c: black, w: 1.5)
  txt(176, 458, [详细], px: 24, anchor: "west")
  rect(104, 494, 128, 518, fill: blue, c: black, w: 1.5)
  txt(176, 506, [B 详细], px: 24, anchor: "west")

  // 三条密度曲线（归一化横坐标 0..1，峰值高度 0..1）
  let redp = ((0.27, 0.0), (0.31, 0.08), (0.34, 0.30), (0.38, 0.74), (0.41, 0.80), (0.45, 0.68), (0.49, 0.85), (0.53, 0.60), (0.58, 0.42), (0.63, 0.28), (0.69, 0.16), (0.76, 0.05), (0.82, 0.0))
  let grnp = ((0.29, 0.0), (0.34, 0.08), (0.38, 0.22), (0.44, 0.34), (0.48, 0.44), (0.51, 0.62), (0.54, 0.90), (0.57, 0.98), (0.60, 0.92), (0.64, 0.80), (0.69, 0.58), (0.74, 0.34), (0.79, 0.16), (0.84, 0.0))
  let blup = ((0.04, 0.0), (0.10, 0.05), (0.17, 0.12), (0.23, 0.22), (0.30, 0.34), (0.37, 0.44), (0.43, 0.56), (0.49, 0.66), (0.53, 0.75), (0.57, 0.74), (0.61, 0.64), (0.66, 0.48), (0.72, 0.30), (0.79, 0.14), (0.86, 0.04), (0.92, 0.0))
  line(smooth(redp.map(p => (X(p.at(0)), Y(p.at(1)))), sub: 8), c: red, w: 2.6)
  line(smooth(grnp.map(p => (X(p.at(0)), Y(p.at(1)))), sub: 8), c: grn, w: 2.6)
  line(smooth(blup.map(p => (X(p.at(0)), Y(p.at(1)))), sub: 8), c: blue, w: 2.6)
})
