// 图 H.1：五节点有向图（A 与 B 双向相连，B→C→D，E→D）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上为原点，y 向下），便于逐点核对原图
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 9cm, height: 17.35cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let u = 9cm / 276
#let P(x, y) = (x * u, -y * u)   // 像素坐标 → 画布坐标
#let ink = rgb("#000000")
#let gray = rgb("#7f7f7f")
#let blue = rgb("#0000ff")
#let red = rgb("#ff0000")
#let white = rgb("#ffffff")

#context canvas({
  // 满幅白色底板，固定包围盒
  draw.rect(P(0, 0), P(276, 532), fill: white, stroke: none)
  draw.circle(P(70, 110), radius: (34 * u, 26 * u), fill: white, stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(70, 110), anchor: "center", text(size: 10pt, fill: ink)[$A$])
  draw.circle(P(190, 110), radius: (34 * u, 26 * u), fill: white, stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(190, 110), anchor: "center", text(size: 10pt, fill: ink)[$B$])
  draw.circle(P(130, 220), radius: (34 * u, 26 * u), fill: white, stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(130, 220), anchor: "center", text(size: 10pt, fill: ink)[$C$])
  draw.circle(P(130, 330), radius: (34 * u, 26 * u), fill: white, stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(130, 330), anchor: "center", text(size: 10pt, fill: ink)[$D$])
  draw.circle(P(60, 430), radius: (34 * u, 26 * u), fill: white, stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(60, 430), anchor: "center", text(size: 10pt, fill: ink)[$E$])
  draw.line(P(104, 110), P(156, 110), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.45, fill: ink))
  draw.line(P(156, 120), P(104, 120), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.45, fill: ink))
  draw.line(P(190, 136), P(150, 196), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.45, fill: ink))
  draw.line(P(130, 246), P(130, 304), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.45, fill: ink))
  draw.line(P(94, 430), P(112, 356), stroke: (paint: ink, thickness: 1.2pt), mark: (end: "stealth", scale: 0.45, fill: ink))
})
