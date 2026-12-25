// 图 23.22：完全连接的链式结构有向无环图
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上为原点，y 向下），便于逐点核对原图
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 13cm, height: 3.1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let u = 13cm / 738
#let P(x, y) = (x * u, -y * u)   // 像素坐标 → 画布坐标
#let ink = rgb("#000000")
#let gray = rgb("#7f7f7f")
#let blue = rgb("#0000ff")
#let red = rgb("#ff0000")
#let white = rgb("#ffffff")

#context canvas({
  // 满幅白色底板，固定包围盒
  draw.rect(P(0, 0), P(738, 176), fill: white, stroke: none)
  draw.circle(P(230, 31), radius: (40 * u, 22 * u), fill: white, stroke: (paint: ink, thickness: 1.2pt))
  draw.circle(P(475, 31), radius: (40 * u, 22 * u), fill: white, stroke: (paint: ink, thickness: 1.2pt))
  draw.circle(P(705, 31), radius: (26 * u, 22 * u), fill: white, stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(230, 31), anchor: "center", text(size: 10pt, fill: ink)[$S_(t-2)$])
  draw.content(P(475, 31), anchor: "center", text(size: 10pt, fill: ink)[$S_(t-1)$])
  draw.content(P(705, 31), anchor: "center", text(size: 10pt, fill: ink)[$S_t$])
  draw.rect(P(200, 134), P(260, 166), fill: white, stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(230, 150), anchor: "center", text(size: 10pt, fill: ink)[$X_(t-2)$])
  draw.rect(P(446, 134), P(506, 166), fill: white, stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(476, 150), anchor: "center", text(size: 10pt, fill: ink)[$X_(t-1)$])
  draw.rect(P(686, 134), P(724, 166), fill: white, stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(705, 150), anchor: "center", text(size: 10pt, fill: ink)[$X_t$])
  draw.line(P(9, 31), P(190, 31), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.45, fill: ink))
  draw.line(P(270, 31), P(435, 31), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.45, fill: ink))
  draw.line(P(515, 31), P(679, 31), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.45, fill: ink))
  draw.line(P(230, 53), P(230, 134), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.45, fill: ink))
  draw.line(P(475, 53), P(475, 134), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.45, fill: ink))
  draw.line(P(705, 53), P(705, 134), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.45, fill: ink))
  draw.line(P(9, 140), P(196, 56), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.45, fill: ink))
  draw.line(P(260, 150), P(440, 57), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.45, fill: ink))
  draw.line(P(506, 150), P(681, 57), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.45, fill: ink))
})
