// 图 9.16（正文内小图）增广包络振荡：u_r(t) = -(S t / 2Ω) cos Ωt 与包络 |S t / 2Ω|
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13.5cm, height: 4.30cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt)
#let W = 1130
#let H = 360
#let u = 13.5 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左侧公式
  draw.content(P(18, 190), anchor: "west", text(15pt)[$u_r (t) = - frac(S t, 2 Ω) cos Ω t$])
  // 右侧坐标系
  let ox = 525
  let oy = 165
  draw.line(P(ox, 340), P(ox, 15), stroke: (paint: black, thickness: 0.9pt), mark: (end: "stealth", fill: black, scale: 0.6))
  draw.line(P(ox, oy), P(1100, oy), stroke: (paint: black, thickness: 0.9pt), mark: (end: "stealth", fill: black, scale: 0.6))
  draw.content(P(ox + 12, 24), anchor: "west", text(9pt)[$u_r (t)$])
  draw.content(P(1068, oy - 22), anchor: "center", text(10pt)[t])
  // 上下包络：|St/2Ω| 线性增长（绿上、浅蓝下）
  draw.line(P(ox, oy), P(1048, 30), stroke: (paint: rgb("#2c9e44"), thickness: 1pt))
  draw.line(P(ox, oy), P(1048, 330), stroke: (paint: rgb("#4fc3e8"), thickness: 1pt))
  // 振荡曲线：-(t)*cos(Ω t) 形式
  let pts = ()
  for k in range(0, 201) {
    let x = ox + k / 200 * 507
    let amp = (x - ox) / 507 * 138
    let ph = (x - ox) / 507 * 5.65 * calc.pi
    pts.push(P(x, oy - amp * calc.cos(ph)))
  }
  draw.line(..pts, stroke: (paint: rgb("#2c2cc8"), thickness: 1pt))
  // 包络标注 |St/2Ω|（沿绿线斜放）
  draw.content(P(770, 96), anchor: "center", text(10pt, rotate(-13deg)[$|S t \/ 2 Ω|$]))
})
