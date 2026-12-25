// 图 20.8：上下两幅对比的图模型（Z 与 S 分别位于 I–Y 路径上）
#set page(width: 11cm, height: (11 * 418 / 554) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 554
#let H = 418
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  // 上幅
  dbox(P(85, 52), 13 * u, 10 * u, [$I$])
  dbox(P(250, 32), 13 * u, 10 * u, [$X$])
  dcirc(P(250, 100), 16 * u, [$Z$])
  dcirc(P(430, 35), 17 * u, [$U$])
  dbox(P(430, 92), 13 * u, 10 * u, [$Y$])
  darr(P(98, 50), P(236, 36))
  darr(P(85, 63), P(236, 92))
  darr(P(420, 49), P(266, 37))
  darr(P(430, 52), P(430, 79))
  darr(P(265, 38), P(421, 84))
  darr(P(266, 100), P(416, 95))
  // 下幅
  dbox(P(85, 250), 13 * u, 10 * u, [$I$])
  dbox(P(250, 225), 13 * u, 10 * u, [$X$])
  dcirc(P(250, 295), 16 * u, [$S$])
  dcirc(P(430, 230), 17 * u, [$U$])
  dbox(P(430, 288), 13 * u, 10 * u, [$Y$])
  darr(P(98, 250), P(236, 229))
  darr(P(236, 290), P(100, 256))
  darr(P(420, 244), P(266, 230))
  darr(P(430, 247), P(430, 275))
  darr(P(265, 231), P(421, 281))
  darr(P(266, 295), P(416, 289))
})
