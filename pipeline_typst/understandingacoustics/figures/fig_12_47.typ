// 图 12.47 四极子沿 x–z 平面的符号分布（+ − − +）
#set page(width: 11.0cm, height: 10.87cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 542
#let H = 535
#let u = 11.0 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#let plussign(cx, cy) = {
  draw.circle(P(cx, cy), radius: 25 * u, stroke: 1.6pt + ink)
  draw.line(P(cx - 11, cy), P(cx + 11, cy), stroke: 1.6pt + ink)
  draw.line(P(cx, cy - 11), P(cx, cy + 11), stroke: 1.6pt + ink)
}
#let minusign(cx, cy) = {
  draw.circle(P(cx, cy), radius: 25 * u, stroke: 1.6pt + ink)
  draw.line(P(cx - 11, cy), P(cx + 11, cy), stroke: 1.6pt + ink)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // x 轴与 z 轴
  draw.line(P(5, 262), P(530, 262), stroke: 1.6pt + ink, mark: (end: "stealth", fill: ink, scale: 0.85))
  draw.line(P(268, 530), P(268, 30), stroke: 1.6pt + ink, mark: (end: "stealth", fill: ink, scale: 0.85))
  draw.content(P(520, 288), anchor: "center", text(size: 13pt, style: "italic")[x])
  draw.content(P(255, 30), anchor: "east", text(size: 13pt, style: "italic")[z])
  // 四个符号
  minusign(185, 165)
  plussign(350, 165)
  plussign(185, 365)
  minusign(350, 365)
})
