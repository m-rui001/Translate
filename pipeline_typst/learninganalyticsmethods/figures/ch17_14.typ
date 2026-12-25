// 原图：figures/ch17_14.png（868×528px）。度中心化随时间变化图（base R 折线图）。
// 纵轴 Series 1（0.1–0.5），横轴 Time（0–70，主刻度每 10）；曲线先升后稳定，于 t≈69 后骤降。
// 数据按原图像素逐点采样后录入。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_vec.typ": *

#let W = 868
#let H = 528
#let u = 14.0 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 14cm, height: 14 * 528 / 868 * 1cm, margin: 0pt, fill: white)

#let data = (
  (2.0, 0.337), (3.5, 0.336), (5.0, 0.344), (6.5, 0.346), (8.0, 0.350), (9.5, 0.421),
  (11.0, 0.415), (12.5, 0.402), (14.0, 0.410), (15.5, 0.417), (17.0, 0.443),
  (18.5, 0.447), (20.0, 0.443), (21.5, 0.453), (23.0, 0.463), (24.5, 0.469),
  (26.0, 0.491), (27.5, 0.485), (29.0, 0.501), (30.5, 0.504), (32.0, 0.499),
  (33.5, 0.471), (35.0, 0.455), (36.5, 0.458), (38.0, 0.452), (39.5, 0.452),
  (41.0, 0.431), (42.5, 0.442), (44.0, 0.434), (45.5, 0.474), (47.0, 0.491),
  (48.5, 0.504), (50.0, 0.484), (51.5, 0.470), (53.0, 0.456), (54.5, 0.425),
  (56.0, 0.428), (57.5, 0.407), (59.0, 0.405), (60.5, 0.411), (62.0, 0.417),
  (63.5, 0.410), (65.0, 0.410), (66.5, 0.405), (68.0, 0.390), (69.5, 0.322),
  (71.0, 0.188), (72.5, 0.025), (74.0, 0.021),
)

// 像素换算：x 轴 0→124px，10→221px（步长 96.9px/10）；y 0.5→28px，0.1→343px（78.75px/0.1）
#let px(t) = 124 + t * 9.69
#let py(v) = 28 + (0.5 - v) * 787.5

#context canvas({
  BG(P, W, H)
  draw.rect(P(106, 420), P(859, 7), fill: none, stroke: 1.1pt + rgb("#222222"))
  // 横轴主刻度 0..70 每 10
  for t in (0, 10, 20, 30, 40, 50, 60, 70) {
    let tx = px(t)
    draw.line(P(tx, 420), P(tx, 430), stroke: 0.9pt + rgb("#222222"))
    draw.content(P(tx, 462), text(font: "Arial", size: 13pt, fill: rgb("#222222"))[#t], padding: 0pt)
  }
  draw.content(P(500, 505), text(font: "Arial", size: 14pt, fill: rgb("#222222"))[时间], padding: 0pt)
  // 纵轴刻度 0.1..0.5
  for k in range(1, 6) {
    let v = k / 10
    let ty = py(v)
    draw.line(P(106, ty), P(96, ty), stroke: 0.9pt + rgb("#222222"))
    draw.content(P(80, ty), text(size: 13pt, fill: rgb("#222222"), rotate(-90deg)[#calc.round(v, digits: 1)]), padding: 0pt)
  }
  draw.content(P(18, 210), text(font: "Arial", size: 14pt, fill: rgb("#222222"), rotate(-90deg)[Series 1]), padding: 0pt)
  // 数据折线
  let pts = data.map(p => (px(p.at(0)), py(p.at(1))))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1.3pt + rgb("#111111"))
})
