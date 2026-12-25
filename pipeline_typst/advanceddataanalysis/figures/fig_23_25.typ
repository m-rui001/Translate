// 图 23.25：ARMA(1,1) 模型的有向无环图
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上为原点，y 向下），便于逐点核对原图
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 13cm, height: 2.53cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let u = 13cm / 906
#let P(x, y) = (x * u, -y * u)   // 像素坐标 → 画布坐标
#let ink = rgb("#000000")
#let gray = rgb("#7f7f7f")
#let blue = rgb("#0000ff")
#let red = rgb("#ff0000")
#let white = rgb("#ffffff")

#context canvas({
  // 满幅白色底板，固定包围盒
  draw.rect(P(0, 0), P(906, 176), fill: white, stroke: none)
  draw.circle(P(244, 31), radius: (42 * u, 22 * u), fill: white, stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(244, 31), anchor: "center", text(size: 10pt, fill: ink)[$Z_(t-3)$])
  draw.circle(P(491, 31), radius: (42 * u, 22 * u), fill: white, stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(491, 31), anchor: "center", text(size: 10pt, fill: ink)[$Z_(t-2)$])
  draw.circle(P(739, 31), radius: (42 * u, 22 * u), fill: white, stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(739, 31), anchor: "center", text(size: 10pt, fill: ink)[$Z_(t-1)$])
  draw.rect(P(214, 134), P(274, 166), fill: white, stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(244, 150), anchor: "center", text(size: 10pt, fill: ink)[$X_(t-3)$])
  draw.rect(P(461, 134), P(521, 166), fill: white, stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(491, 150), anchor: "center", text(size: 10pt, fill: ink)[$X_(t-2)$])
  draw.rect(P(709, 134), P(769, 166), fill: white, stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(739, 150), anchor: "center", text(size: 10pt, fill: ink)[$X_(t-1)$])
  draw.content(P(11, 31), anchor: "center", text(size: 12pt, fill: ink)[…])
  draw.line(P(38, 35), P(224, 126), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.45, fill: ink))
  draw.line(P(286, 48), P(472, 126), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(533, 48), P(720, 126), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(781, 48), P(906, 118), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(244, 53), P(244, 134), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.45, fill: ink))
  draw.line(P(491, 53), P(491, 134), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.45, fill: ink))
  draw.line(P(739, 53), P(739, 134), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.45, fill: ink))
  draw.content(P(11, 152), anchor: "center", text(size: 12pt, fill: ink)[…])
  draw.line(P(40, 153), P(214, 150), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.45, fill: ink))
  draw.line(P(274, 150), P(461, 150), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.45, fill: ink))
  draw.line(P(521, 150), P(709, 150), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.45, fill: ink))
  draw.line(P(769, 150), P(906, 150), stroke: (paint: ink, thickness: 1.2pt))
})
