// 图 17.8：各簇的均值与标准差诊断图（数字 1–9 标出簇编号）
#set page(width: 11cm, height: (11 * 736 / 818) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 818
#let H = 736
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let X(v) = 135.0 + v * 3.3
#let Y(v) = 606.0 - v * 7.3
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  draw.rect(P(107, 8), P(799, 629), stroke: 0.9pt + ink)
  xaxis(P, 629, ((135, [0]), (300, [50]), (465, [100]), (630, [150]), (795, [200])))
  yaxis(P, 107, ((606, [0]), (460, [20]), (314, [40]), (168, [60]), (22, [80])))
  draw.content(P(453, 700), text(size: 9pt)[聚类均值], anchor: "center")
  draw.content(P(36, 320), text(size: 9pt, rotate(-90deg, reflow: true)[聚类标准差]), anchor: "center")
  for (x, y, lab) in ((0,3,[1]),(0,2,[2]),(6,4,[3]),(8,5,[4]),(22,8,[5]),(40,12,[7]),(68,21,[6]),(112,38,[8]),(197,80,[9])) {
    draw.content(P(X(x), Y(y)), text(size: 9pt, fill: ink, lab), anchor: "center")
  }
})
