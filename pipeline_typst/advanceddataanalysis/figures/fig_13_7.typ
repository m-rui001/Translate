// 图 13.7：县级位置的经纬度散点图，灰度表示密度/权重（无分割线）
#set page(width: 11cm, height: (11 * 736 / 826) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 826
#let H = 736
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let X(lon) = 155.0 + (lon + 124.0) * 63.9
#let Y(lat) = 517.0 - (lat - 34.0) * 61.0
#let cloud = ca-cloud(n: 1150)
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  draw-cloud(P, X, Y, cloud)
  mapaxes(P)
})
