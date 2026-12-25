// 图 7.2 官方贫困率与补充贫困率（2009–2022）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1020
#let H = 442
#let wcm = 15.5
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#7d7d7d")
#let blue = rgb("#4a6a9a")
#let orange = rgb("#d17a45")

#let X(year) = 70 + (year - 2009) * (940 - 70) / (2022 - 2009)
#let Y(v) = 390 - v * (340 / 18)
#let official = ((2009,14.4),(2010,15.0),(2011,15.1),(2012,15.0),(2013,14.8),(2014,14.8),(2015,14.2),(2016,13.5),(2017,12.7),(2018,12.3),(2019,11.8),(2020,10.5),(2021,11.4),(2022,11.6))
#let spm = ((2009,15.1),(2010,15.9),(2011,16.1),(2012,16.0),(2013,15.7),(2014,15.6),(2015,14.4),(2016,14.0),(2017,13.9),(2018,13.1),(2019,12.2),(2020,9.1),(2021,7.8),(2022,12.4))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(48, 12, [美国贫困人口百分比], size: fs(19), anchor: "north-west")
  for (v, y) in ((18, 50), (16, 88), (14, 126), (12, 164), (10, 202), (8, 240), (6, 277), (4, 315), (2, 353), (0, 390)) {
    ln((50, y), (945, y), col: gridc, t: 1.1pt)
    txt(44, y, str(v), size: fs(17))
  }
  ln((50, 50), (50, 392), col: gray, t: 2.0pt)
  ln((50, 390), (945, 390), col: gray, t: 2.0pt)
  // 官方贫困率（橙）
  pl(official.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: (paint: orange, thickness: 3.6pt))
  // 补充贫困率（蓝）
  pl(spm.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: (paint: blue, thickness: 3.6pt))
  // 两条说明
  txt(190, 54, [补充贫困指标（包括项目福利）], size: fs(18), fill: blue, anchor: "north-west")
  txt(190, 218, [官方贫困率（仅市场收入）], size: fs(18), fill: orange, anchor: "north-west")
  // 端点数值
  txt(44, 108, [15.1], size: fs(17), anchor: "north-west")
  txt(44, 132, [14.4], size: fs(17), anchor: "north-west")
  txt(948, 158, [*12.4*], size: fs(17), anchor: "north-west")
  txt(948, 182, [*11.5*], size: fs(17), anchor: "north-west")
  // 年份
  for yr in range(2009, 2023) {
    txt(X(yr), 404, str(yr), size: fs(16))
  }
})
