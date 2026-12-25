// 图 12.15 两垂直墙面角域中的点源及其三个镜像源（红点）
#set page(width: 12.2cm, height: 11.43cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 542
#let H = 508
#let u = 12.2 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let red = rgb("#c02020")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 两垂直墙面
  draw.line(P(165, 8), P(165, 352), stroke: 2.2pt + ink)
  draw.line(P(165, 352), P(532, 352), stroke: 2.2pt + ink)
  // 墙面斜线阴影（左侧、下方）
  for k in range(14) {
    let y = 18 + k * 25
    draw.line(P(165, y), P(138, y + 16), stroke: 1pt + ink)
  }
  for k in range(13) {
    let x = 180 + k * 28
    draw.line(P(x, 352), P(x - 16, 380), stroke: 1pt + ink)
  }
  // 真实声源（黑点）
  draw.circle(P(315, 185), radius: 18 * u, fill: ink, stroke: none)
  // 三个镜像源（红点）
  draw.circle(P(20, 185), radius: 18 * u, fill: red, stroke: none)
  draw.circle(P(20, 492), radius: 18 * u, fill: red, stroke: none)
  draw.circle(P(318, 492), radius: 18 * u, fill: red, stroke: none)
  // d/2 尺寸标注（水平）
  draw.line(P(165, 120), P(262, 120), stroke: 1pt + ink, mark: (start: "stealth", end: "stealth", fill: ink, scale: 0.65))
  draw.content(P(218, 110), anchor: "center", text(size: 11pt)[$d \/ 2$])
  // 黑点右侧竖直尺寸线
  draw.line(P(272, 112), P(272, 160), stroke: 1pt + ink)
  draw.line(P(315, 185), P(380, 185), stroke: 1pt + ink)
  draw.line(P(378, 195), P(378, 342), stroke: 1pt + ink, mark: (start: "stealth", end: "stealth", fill: ink, scale: 0.65))
  draw.content(P(398, 258), anchor: "west", text(size: 11pt)[$d$/2])
  draw.line(P(378, 352), P(378, 300), stroke: 1pt + ink)
})
