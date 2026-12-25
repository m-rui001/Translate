// 图 8.6  扇形磁铁中的场分布与受力：磁极（South/North）、中线面、弯曲磁力线与 F = qv×B
// 原图 709×509 px，蓝/红/棕色线稿
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12.5cm, height: 8.97cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.3pt)
#let W = 709
#let H = 509
#let u = 12.5 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#111111")
#let blue = rgb("#2647b8")
#let red = rgb("#d32a2a")
#let brown = rgb("#b07018")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴 y（左竖）与 r（中线面水平）
  draw.line(P(22, 495), P(22, 12), stroke: 1.3pt, mark: (end: "stealth", fill: blk, scale: 0.5))
  draw.line(P(0, 280), P(650, 280), stroke: 1.3pt, mark: (end: "stealth", fill: blk, scale: 0.5))
  draw.content(P(60, 26), anchor: "center", text(size: 13pt)[$y$])
  draw.content(P(636, 320), anchor: "center", text(size: 12pt)[$r$])
  // 半径 r 标注（左）
  draw.line(P(22, 240), P(22, 300), stroke: (paint: blue, thickness: 1.1pt), mark: (start: "stealth", end: "stealth", fill: blue, scale: 0.4))
  draw.content(P(40, 266), anchor: "west", text(size: 8.5pt, fill: blue)[$r$])
  draw.circle(P(28, 262), radius: 16 * u, stroke: (paint: blue, thickness: 1.1pt))
  // 磁极（South 上、North 下）：倾斜蓝线
  draw.line(P(70, 178), P(560, 58), stroke: (paint: blue, thickness: 2.0pt))
  draw.line(P(80, 386), P(560, 468), stroke: (paint: blue, thickness: 2.0pt))
  // 磁极垂直标记（小方框）
  draw.rect(P(132, 150), P(146, 166), stroke: (paint: blk, thickness: 0.9pt), fill: none)
  draw.line(P(120, 172), P(132, 152), stroke: 0.9pt)
  draw.rect(P(396, 68), P(412, 84), stroke: (paint: blk, thickness: 0.9pt), fill: none)
  draw.line(P(398, 52), P(408, 70), stroke: 0.9pt)
  draw.rect(P(508, 462), P(524, 476), stroke: (paint: blk, thickness: 0.9pt), fill: none)
  // 磁场横截面红色曲线（左、中、右三条）
  draw.line(P(126, 150), P(140, 200), P(152, 262), P(140, 340), P(118, 390), stroke: (paint: red, thickness: 1.2pt))
  draw.line(P(374, 88), P(384, 160), P(388, 250), P(386, 340), P(372, 420), stroke: (paint: red, thickness: 1.2pt))
  draw.line(P(548, 62), P(574, 140), P(582, 260), P(574, 360), P(532, 454), stroke: (paint: red, thickness: 1.2pt))
  // 两个场点（蓝点）与 F 箭头
  draw.circle(P(384, 228), radius: 7 * u, fill: blue, stroke: none)
  draw.line(P(384, 228), P(112, 290), stroke: (paint: brown, thickness: 1.6pt), mark: (end: "stealth", fill: brown, scale: 0.55))
  draw.content(P(236, 244), anchor: "center", text(size: 12pt, fill: brown)[$F$])
  draw.circle(P(386, 394), radius: 7 * u, fill: blue, stroke: none)
  draw.line(P(386, 394), P(170, 442), stroke: (paint: brown, thickness: 1.6pt), mark: (end: "stealth", fill: brown, scale: 0.55))
  draw.content(P(270, 388), anchor: "center", text(size: 12pt, fill: brown)[$F$])
  // 磁场 B 箭头（红）
  draw.line(P(370, 150), P(386, 96), stroke: (paint: red, thickness: 1.4pt), mark: (end: "stealth", fill: red, scale: 0.45))
  draw.content(P(406, 136), anchor: "center", text(size: 12pt, fill: red)[$B$])
  draw.line(P(392, 466), P(384, 414), stroke: (paint: red, thickness: 1.4pt), mark: (end: "stealth", fill: red, scale: 0.45))
  draw.content(P(412, 430), anchor: "center", text(size: 12pt, fill: red)[$B$])
  // 右侧 B = B_y 标注
  draw.line(P(612, 150), P(612, 198), stroke: (paint: red, thickness: 1.4pt), mark: (end: "stealth", fill: red, scale: 0.45))
  draw.content(P(638, 168), anchor: "center", text(size: 11pt, fill: red)[$B = B_y$])
  // 极性文字
  draw.content(P(340, 112), anchor: "center", text(size: 12pt, fill: blue, rotate(-12deg, reflow: true)[磁极（南）]))
  draw.content(P(350, 452), anchor: "center", text(size: 12pt, fill: blue, rotate(12deg, reflow: true)[磁极（北）]))
  draw.content(P(520, 262), anchor: "center", text(size: 10pt)[中])
  draw.content(P(520, 300), anchor: "center", text(size: 10pt)[平面])
})
