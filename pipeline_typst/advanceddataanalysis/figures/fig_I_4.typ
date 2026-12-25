// 图 I.4：三元有向图（X→Y，X→M_Y）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上为原点，y 向下），便于逐点核对原图
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 9cm, height: 8.31cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let u = 9cm / 236
#let P(x, y) = (x * u, -y * u)   // 像素坐标 → 画布坐标
#let ink = rgb("#000000")
#let gray = rgb("#7f7f7f")
#let blue = rgb("#0000ff")
#let red = rgb("#ff0000")
#let white = rgb("#ffffff")

#context canvas({
  // 满幅白色底板，固定包围盒
  draw.rect(P(0, 0), P(236, 218), fill: white, stroke: none)
  draw.circle(P(80, 60), radius: (32 * u, 22 * u), fill: white, stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(80, 60), anchor: "center", text(size: 10pt, fill: ink)[$X$])
  draw.circle(P(160, 170), radius: (32 * u, 22 * u), fill: white, stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(160, 170), anchor: "center", text(size: 10pt, fill: ink)[$Y$])
  draw.circle(P(110, 155), radius: (50 * u, 20 * u), fill: white, stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(110, 155), anchor: "center", text(size: 10pt, fill: ink)[$M_Y$])
  draw.line(P(96, 70), P(148, 150), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.45, fill: ink))
  draw.line(P(80, 84), P(102, 133), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.45, fill: ink))
})
