// 图 17.5：高斯混合模型的对数似然随成分数 k（1..10）变化
#set page(width: 11cm, height: (11 * 377 / 414) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 414
#let H = 377
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let X(k) = 66.0 + k * 31.6
#let Y(v) = 300.0 - (v + 17500.0) * 0.12
#let pts = ((1,-17600),(2,-16330),(3,-15750),(4,-15580),(5,-15400),(6,-15370),(7,-15330),(8,-15310),(9,-15300),(10,-15295))
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  draw.rect(P(58, 9), P(404, 319), stroke: 0.9pt + ink)
  xaxis(P, 319, ((129, [2]), (192, [4]), (256, [6]), (319, [8]), (382, [10])), len: 5, size: 7pt)
  yaxis(P, 58, ((300, [-17500]), (240, [-17000]), (180, [-16500]), (120, [-16000]), (60, [-15500])), len: 5, size: 6.5pt)
  draw.content(P(230, 358), text(size: 9pt)[混合成分数], anchor: "center")
  draw.content(P(18, 165), text(size: 9pt, rotate(-90deg, reflow: true)[对数似然]), anchor: "center")
  for (k, v) in pts {
    draw.circle(P(X(k), Y(v)), radius: 2.2pt, fill: white, stroke: 0.65pt + ink)
  }
})
