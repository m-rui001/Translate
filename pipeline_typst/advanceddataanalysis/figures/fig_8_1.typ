// 图 8.1：不同模型/维度下超额 MSE 随样本量 n 的收敛速率（对数横轴）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上为原点，y 向下），便于逐点核对原图
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 11cm, height: 9.99cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let u = 11cm / 415
#let P(x, y) = (x * u, -y * u)   // 像素坐标 → 画布坐标
#let ink = rgb("#000000")
#let gray = rgb("#7f7f7f")
#let blue = rgb("#0000ff")
#let red = rgb("#ff0000")
#let white = rgb("#ffffff")

#context canvas({
  // 满幅白色底板，固定包围盒
  draw.rect(P(0, 0), P(415, 377), fill: white, stroke: none)
  draw.rect(P(58, 8), P(404, 319), fill: none, stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(58, 319), P(58, 326), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(58, 331), anchor: "north", text(size: 10pt, fill: ink)[1])
  draw.line(P(115, 319), P(115, 326), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(115, 331), anchor: "north", text(size: 10pt, fill: ink)[10])
  draw.line(P(173, 319), P(173, 326), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(173, 331), anchor: "north", text(size: 10pt, fill: ink)[100])
  draw.line(P(231, 319), P(231, 326), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(231, 331), anchor: "north", text(size: 10pt, fill: ink)[1000])
  draw.line(P(289, 319), P(289, 326), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(289, 331), anchor: "north", text(size: 10pt, fill: ink)[10000])
  draw.line(P(51, 319), P(58, 319), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(48, 319), anchor: "east", text(size: 10pt, fill: ink, [0.0]))
  draw.line(P(51, 257), P(58, 257), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(48, 257), anchor: "east", text(size: 10pt, fill: ink, [0.2]))
  draw.line(P(51, 196), P(58, 196), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(48, 196), anchor: "east", text(size: 10pt, fill: ink, [0.4]))
  draw.line(P(51, 134), P(58, 134), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(48, 134), anchor: "east", text(size: 10pt, fill: ink, [0.6]))
  draw.line(P(51, 72), P(58, 72), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(48, 72), anchor: "east", text(size: 10pt, fill: ink, [0.8]))
  draw.line(P(51, 8), P(58, 8), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(48, 8), anchor: "east", text(size: 10pt, fill: ink, [1.0]))
  draw.content(P(231.0, 346), anchor: "north", text(size: 11pt, fill: ink)[n])
  draw.content(P(22, 163.5), anchor: "center", text(size: 11pt, fill: ink, rotate(-90deg, reflow: true)[超额 MSE]))
  draw.line(P(58.0, 172.83), P(115.75, 263.02), P(173.5, 297.23), P(231.25, 311.225), P(289.0, 315.89), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(58.0, 231.92), P(115.75, 259.90999999999997), P(173.5, 278.57), P(231.25, 287.9), P(289.0, 291.01), stroke: (paint: ink, thickness: 1.1pt, dash: "dashed"))
  draw.line(P(58.0, 278.57), P(115.75, 287.9), P(173.5, 297.23), P(231.25, 303.45), P(289.0, 306.56), stroke: (paint: ink, thickness: 1.0pt, dash: "dotted"))
  draw.rect(P(290, 20), P(404, 90), fill: white, stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(298, 36), P(330, 36), stroke: (paint: ink, thickness: 1.1pt))
  draw.content(P(338, 36), anchor: "west", text(size: 9pt, fill: ink)[$n^(-1)$])
  draw.line(P(298, 58), P(330, 58), stroke: (paint: ink, thickness: 1.1pt, dash: "dashed"))
  draw.content(P(338, 58), anchor: "west", text(size: 9pt, fill: ink)[$n^(-4 slash 5)$])
  draw.line(P(298, 80), P(330, 80), stroke: (paint: ink, thickness: 1.0pt, dash: "dotted"))
  draw.content(P(338, 80), anchor: "west", text(size: 9pt, fill: ink)[$n^(-1 slash 25)$])
})
