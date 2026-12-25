// 图 5.7 沃尔玛的创新与“自然”垄断：规模经济使消费者受益
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1175
#let H = 542
#let wcm = 16.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")
#let g8 = rgb("#8f8f8f")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(20, 8, [例如，美国最大的 \ 食品杂货零售商是如何壮大的？], size: fs(25), fill: soft, anchor: "north-west")

  // ---- 沃尔玛招牌照片的矢量示意 ----
  rect(85, 100, 420, 255, fill: rgb("#7c93a6"))
  rect(85, 238, 420, 255, fill: rgb("#4a4a44"))
  rect(100, 100, 118, 250, fill: rgb("#3a3a36"))
  rect(368, 100, 390, 250, fill: rgb("#3a3a36"))
  ln((100, 100), (418, 100), col: rgb("#2e2e2a"), t: 4pt)
  rect(108, 112, 396, 248, fill: rgb("#f0efe8"), stroke: (paint: rgb("#2e2e2a"), thickness: 3pt))
  txt(252, 128, [总部位于], size: fs(17), weight: "bold", style: "italic", fill: rgb("#1e2a44"))
  txt(252, 168, [沃尔玛], size: fs(40), weight: "bold", fill: rgb("#1e2a44"))
  txt(252, 222, [配送中心 • 总办公室], size: fs(12.5), weight: "bold", fill: rgb("#1e2a44"))
  txt(126, 232, [沃尔玛 \ 百货公司], size: fs(8), fill: rgb("#1e2a44"), anchor: "north-west")

  // ---- 左下文字 ----
  txt(20, 266, [沃尔玛率先使用电子库存控制， \ 以降低成本并更精准管理库存：], size: fs(21), fill: soft, anchor: "north-west")
  txt(55, 352, [1962 – Company founded in Rogers, Arkansas \ 1975 -- First networked inventory control network \ 1977 – Use of network to order from suppliers \ 1983 – Use of bar codes at point of sale \ 1987 – Largest private US satellite-linked network], size: fs(20), fill: soft, anchor: "north-west")

  // ---- 右侧标题与图 ----
  txt(560, 12, [一些垄断源于带来更低价格的创新， \ 尽管存在市场势力], size: fs(25), anchor: "north-west")
  txt(660, 148, [P#sub[无]], size: fs(20))
  txt(650, 180, [P#sub[m]], size: fs(20))
  txt(642, 300, [MC#sub[m]], size: fs(20))
  ln((705, 112), (705, 380), col: ink, t: 3pt)
  ln((705, 380), (1000, 380), col: ink, t: 3pt)
  // 无创新供给（灰虚线，陡）
  ln((705, 205), (830, 112), col: soft, t: 3.2pt, dash: (10pt, 7pt))
  // 有创新供给（黑，较平）
  ln((705, 360), (920, 230), col: ink, t: 4.0pt)
  // 需求（灰）
  ln((705, 110), (960, 320), col: gray, t: 3.2pt)
  // 价格与数量虚线
  ln((700, 160), (755, 160), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  ln((700, 185), (805, 185), col: ink, t: 2.6pt, dash: (2pt, 4pt))
  ln((700, 300), (805, 300), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  ln((805, 185), (805, 380), col: ink, t: 2.6pt, dash: (2pt, 4pt))
  circle(800, 170, 11, fill: none, stroke: (paint: soft, thickness: 3pt))
  circle(805, 185, 11, fill: none, stroke: (paint: ink, thickness: 3pt))
  circle(805, 300, 9, fill: rgb("#d0d0d0"), stroke: (paint: ink, thickness: 2.4pt))
  txt(755, 388, [Q#sub[无]], size: fs(20))
  txt(795, 388, [Q#sub[m]], size: fs(20))
  arr((770, 392), (760, 368), col: ink, t: 2.2pt, scale: 0.4)
  arr((820, 392), (810, 360), col: ink, t: 2.2pt, scale: 0.4)
  txt(840, 112, [无垄断者创新时的 \ 供给 = MC], size: fs(20), fill: soft, anchor: "north-west")
  txt(875, 208, [垄断者创新后的 \ 供给 = MC], size: fs(21), weight: "bold", anchor: "north-west")
  txt(855, 300, [杂货服务的 \ 需求 = WTP], size: fs(20), fill: soft, anchor: "north-west")
  // 说明
  txt(575, 402, [This example is a “natural” monopoly, where consumers \ are better off due to a lower price with the innovation \ and market power (at P#sub[m]) than otherwise (at P#sub[无]).], size: fs(21), style: "italic", anchor: "north-west")
})
