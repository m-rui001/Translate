// 图 2.5：半无限扩散层中浓度分布随时间的演化 c(x, t)
// 左侧蓝色渐变楔形为初始耗尽区（t=0 附近），三条黑色曲线表示不同时刻的浓度分布；
// 蓝色箭头表示时间 t 增大方向。原图 907 × 676 px
#set page(width: 10cm, height: 10 * 676 / 907 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 15pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 907
#let H = 676
#let CW = 10
#let u = CW / W
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#000000")
#let c-arrow = rgb("#1b5d8e")
#let c-dark = rgb("#1a5d8e")
#let c-light = rgb("#bcd6ed")

#let pts(list) = list.map(((x, y)) => P(x, y))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 蓝色渐变楔形区域（初始浓度耗尽区）
  draw.line(..pts(((139, 100), (518, 100), (139, 479))), close: true,
    fill: gradient.linear(c-dark, c-light, angle: 55deg), stroke: none)

  // 坐标轴
  draw.line(P(139, 0), P(139, 654), stroke: 1.8pt + c-ink)
  draw.line(P(137, 100), P(865, 100), stroke: 1.8pt + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: 1.2)))

  // 三条不同时刻的浓度分布曲线
  let c1 = ((139, 303), (150, 292), (173, 270), (213, 230), (251, 190),
    (292, 150), (303, 140), (315, 130), (330, 120), (339, 115),
    (349, 110), (358, 106), (368, 102), (378, 100))
  let c2 = ((139, 480), (151, 470), (191, 430), (231, 390), (269, 350),
    (307, 310), (345, 270), (385, 230), (430, 190), (480, 150),
    (494, 140), (512, 130), (533, 120), (545, 115), (560, 110),
    (573, 106), (590, 102), (598, 100))
  let c3 = ((139, 648), (150, 640), (198, 590), (237, 550), (277, 510),
    (316, 470), (356, 430), (395, 390), (435, 350), (476, 310),
    (517, 270), (561, 230), (609, 190), (670, 150), (689, 140),
    (711, 130), (738, 120), (754, 115), (773, 110), (782, 108),
    (793, 106), (805, 104), (820, 102), (838, 100))
  draw.line(..pts(c1), stroke: 1.1pt + c-ink)
  draw.line(..pts(c2), stroke: 1.1pt + c-ink)
  draw.line(..pts(c3), stroke: 1.1pt + c-ink)

  // 时间方向箭头（深蓝）
  draw.line(P(182, 135), P(474, 427), stroke: 2.0pt + c-arrow,
    mark: (end: (symbol: "stealth", fill: c-arrow, scale: 1.4)))

  // 文字标注
  draw.content(P(68, 76), text(size: 15pt)[$c_"eq"$], anchor: "center")
  draw.content(P(78, 478), text(size: 15pt)[$c_0$], anchor: "center")
  draw.content(P(504, 47), text(size: 15pt)[$delta$], anchor: "center")
  draw.content(P(791, 58), text(size: 15pt)[$x$], anchor: "center")
  draw.content(P(426, 276), text(size: 15pt)[$t$], anchor: "center")
})
