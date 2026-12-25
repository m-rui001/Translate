// 图 12.3 脉动球源的球面波阵面：外圈虚线 R = λ/4、内圈实线 a 与位移 ξ1
#set page(width: 12.2cm, height: 12.15cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 717
#let H = 714
#let u = 12.2 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let cx = 365
  let cy = 360
  // 外圈虚线圆 R = λ/4
  draw.circle(P(cx, cy), radius: 318 * u, stroke: 1.4pt + ink, dash: "dashed")
  // 内圈实线圆 a
  draw.circle(P(cx, cy), radius: 78 * u, stroke: 1.6pt + ink)
  // 内圈外一层点线圆（ξ1 位置）
  draw.circle(P(cx, cy), radius: 95 * u, stroke: 1.2pt + ink, dash: "dotted")
  // 半径 R 箭头与标注
  draw.line(P(cx, cy), P(cx - 230, cy - 220), stroke: 1.3pt + ink, mark: (end: "stealth", fill: ink, scale: 0.8))
  draw.content(P(cx - 200, cy - 250), anchor: "center", rotate(-46deg, reflow: true, text(size: 11pt)[$R = lambda \/ 4$]))
  // 半径 a 箭头与标注
  draw.line(P(cx, cy), P(cx + 60, cy - 62), stroke: 1.3pt + ink, mark: (end: "stealth", fill: ink, scale: 0.8))
  draw.content(P(cx + 95, cy - 62), anchor: "west", text(size: 11pt)[$a$])
  // ξ1 箭头
  draw.line(P(cx + 30, cy - 95), P(cx + 62, cy - 102), stroke: 1.1pt + ink, mark: (end: "stealth", fill: ink, scale: 0.7))
  draw.content(P(cx + 120, cy - 118), anchor: "west", text(size: 10.5pt)[$xi_1$])
})
