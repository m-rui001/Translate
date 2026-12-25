// 图 10.16 亥姆霍兹共振器（大腔 V + 短颈 A_H、有效长度 L_eff）安装在主管道上
#set page(width: 12.2cm, height: 7.48cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 544
#let H = 342
#let u = 12.2 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 主管道上下壁（水平线）
  draw.line(P(5, 178), P(539, 178), stroke: 1.6pt + ink)
  draw.line(P(5, 338), P(539, 338), stroke: 1.6pt + ink)
  // 腔体圆（顶部与颈部相接）
  draw.circle(P(280, 78), radius: 68 * u, stroke: 1.8pt + ink)
  draw.content(P(280, 78), anchor: "center", text(size: 12pt, style: "italic")[V])
  // 短颈两条竖壁
  let nx = 46
  let y0 = 130
  let y1 = 200
  draw.line(P(280 - nx, y0), P(280 - nx, y1), stroke: 1.8pt + ink)
  draw.line(P(280 + nx, y0), P(280 + nx, y1), stroke: 1.8pt + ink)
  // 颈部下端虚线半圆（开口边界）
  let arc = ()
  for k in range(25) {
    let a = 180deg + k * 7.2deg
    arc.push(P(280 + nx * calc.cos(a), 200 + nx * 0.72 * calc.sin(a)))
  }
  draw.line(..arc, stroke: 1.1pt + ink, dash: "dashed")
  // L_eff 尺寸标注：上下箭头与两条参考横线
  draw.line(P(360, 88), P(445, 88), stroke: 1pt + ink)
  draw.line(P(360, 198), P(445, 198), stroke: 1pt + ink)
  draw.line(P(415, 92), P(415, 130), stroke: 1pt + ink, mark: (end: "stealth", fill: ink, scale: 0.7))
  draw.line(P(415, 190), P(415, 150), stroke: 1pt + ink, mark: (end: "stealth", fill: ink, scale: 0.7))
  draw.content(P(415, 55), anchor: "center", text(size: 10pt)[$L_"eff"$])
  // A_H 箭头（由下向上指向颈部开口）
  draw.line(P(280, 275), P(280, 208), stroke: 1.1pt + ink, mark: (end: "stealth", fill: ink, scale: 0.75))
  draw.content(P(280, 300), anchor: "center", text(size: 10.5pt)[$A_H$])
  // 主管道截面积 A 标注
  draw.content(P(65, 280), anchor: "center", text(size: 11pt, style: "italic")[A])
  draw.content(P(495, 280), anchor: "center", text(size: 11pt, style: "italic")[A])
})
