// =====================================================================
// 图 10.27 —— 任务实施估算的密度图（无说明 vs 有操作说明）
// 原图：figures/10.27.png（2084×2523，裁去上方 R 代码与正文，只保留底部图）
// 红：无指令；青：带指令。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red

#let W = 680
#let H = 780
#let oy = 1720
#let wcm = 16.6
#let K = kit(W, H, wcm, ox: 0, oy: oy)
#let (P, L, line, rect, txt, rtxt, axes, smooth, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.rtxt, K.axes, K.smooth, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(26), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cyan = rgb("#00e8f5")
  let x0 = 162
  let x1 = 650
  let yb = 706
  let yt = 96
  let X(v) = x0 + v / 5000 * (x1 - x0)
  let Y(v) = yb - v / 9.2e-4 * (yb - yt)

  axes(x0, yb, x1, yt,
    xt: ((X(0), "0"), (X(1000), "1000"), (X(2000), "2000"), (X(3000), "3000"), (X(4000), "4000"), (X(5000), "5000")),
    yt: ((Y(0), "0e+00"), (Y(2e-4), "2e-04"), (Y(4e-4), "4e-04"), (Y(6e-4), "6e-04"), (Y(8e-4), "8e-04")),
    w: 2.0, tick: 8, px: 24, xlabel: [估计值], ylabel: [密度])

  // 图例（右上）
  rect(432, 110, 464, 142, fill: red, c: black, w: 2.0)
  txt(486, 126, [无指令], px: 26, anchor: "west")
  rect(432, 164, 464, 196, fill: cyan, c: black, w: 2.0)
  txt(486, 180, [带指令], px: 26, anchor: "west")

  // 红色密度：高尖峰 + 肩部 + 尾部小峰
  let redp = ((0, 6.2e-4), (80, 8.0e-4), (220, 8.9e-4), (340, 8.5e-4), (500, 7.0e-4), (750, 4.6e-4), (1000, 2.8e-4), (1250, 1.65e-4), (1400, 1.48e-4), (1600, 1.62e-4), (1780, 1.35e-4), (1950, 0.55e-4), (2150, 0.10e-4), (2500, 0.02e-4), (3200, 0.01e-4), (4200, 0.02e-4), (4800, 0.35e-4), (5000, 0.75e-4))
  line(smooth(redp.map(p => (X(p.at(0)), Y(p.at(1)))), sub: 8), c: red, w: 2.6)

  // 青色密度：较低宽峰 + 第二峰
  let cyanp = ((0, 2.75e-4), (120, 3.2e-4), (280, 4.0e-4), (480, 4.45e-4), (650, 4.4e-4), (820, 3.9e-4), (1050, 3.1e-4), (1300, 2.35e-4), (1480, 2.05e-4), (1720, 2.10e-4), (1980, 2.30e-4), (2250, 2.15e-4), (2500, 1.75e-4), (2800, 1.25e-4), (3200, 0.72e-4), (3700, 0.28e-4), (4200, 0.08e-4), (4600, 0.02e-4), (5000, 0.05e-4))
  line(smooth(cyanp.map(p => (X(p.at(0)), Y(p.at(1)))), sub: 8), c: cyan, w: 2.6)
})
