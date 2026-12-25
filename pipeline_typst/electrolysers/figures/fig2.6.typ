// 图 2.6：Sand 时间附近的浓差极化：η = b ln( j / (j_* (1 − j/j_lim)) )
// 当 j → j_lim 时过电位发散，对应特征时间 t_Sand。原图 946 × 551 px
#set page(width: 12cm, height: 12 * 551 / 946 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 18pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 946
#let H = 551
#let CW = 12
#let u = CW / W
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#000000")
#let c-blue = rgb("#bcd6ed")

#let pts(list) = list.map(((x, y)) => P(x, y))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴（带箭头）
  draw.line(P(57, 441), P(57, 26), stroke: 2.4pt + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: 1.5)))
  draw.line(P(55, 437), P(859, 437), stroke: 2.4pt + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: 1.5)))

  // 蓝色过电位曲线（在 t_Sand 处趋于竖直）
  let curve = ((57, 402), (110, 392), (160, 382), (210, 371.5), (260, 360),
    (310, 348.5), (360, 336), (410, 322.5), (460, 307.5), (510, 289.5),
    (560, 268), (610, 242), (660, 208), (680, 187), (700, 159.5),
    (710, 141), (720, 119), (725, 105.5), (730, 89), (735, 75),
    (740, 62))
  draw.line(..pts(curve), stroke: 3.4pt + c-blue)

  // t_Sand 位置竖直虚线
  draw.line(P(738, 58), P(738, 437),
    stroke: (paint: c-ink, thickness: 1.8pt, dash: (10pt, 7pt)))

  // 公式与轴标
  draw.content(P(372, 186), text(size: 18pt)[
    $eta = b ln (frac(j, j_(*)(1 - j \/ j_"lim")))$
  ], anchor: "center")
  draw.content(P(899, 448), text(size: 18pt)[$t$], anchor: "center")
  draw.content(P(738, 500), text(size: 18pt)[$t_"Sand"$], anchor: "center")
})
