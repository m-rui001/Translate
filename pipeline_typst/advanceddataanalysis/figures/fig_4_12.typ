// 图 4.12：均值响应随 $x^1$ 的变化：$x^2$ 取中位数（实线）、25% 分位数（虚线）与 75% 分位数（点线）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上为原点，y 向下），便于逐点核对原图
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 11cm, height: 10.02cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let u = 11cm / 414
#let P(x, y) = (x * u, -y * u)   // 像素坐标 → 画布坐标
#let ink = rgb("#000000")
#let gray = rgb("#7f7f7f")
#let blue = rgb("#0000ff")
#let red = rgb("#ff0000")
#let white = rgb("#ffffff")

#context canvas({
  // 满幅白色底板，固定包围盒
  draw.rect(P(0, 0), P(414, 377), fill: white, stroke: none)
  draw.rect(P(58, 8), P(404, 319), fill: none, stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(58, 319), P(58, 326), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(58, 331), anchor: "north", text(size: 10pt, fill: ink)[-3])
  draw.line(P(115, 319), P(115, 326), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(115, 331), anchor: "north", text(size: 10pt, fill: ink)[-2])
  draw.line(P(173, 319), P(173, 326), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(173, 331), anchor: "north", text(size: 10pt, fill: ink)[-1])
  draw.line(P(231, 319), P(231, 326), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(231, 331), anchor: "north", text(size: 10pt, fill: ink)[0])
  draw.line(P(289, 319), P(289, 326), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(289, 331), anchor: "north", text(size: 10pt, fill: ink)[1])
  draw.line(P(346, 319), P(346, 326), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(346, 331), anchor: "north", text(size: 10pt, fill: ink)[2])
  draw.line(P(404, 319), P(404, 326), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(404, 331), anchor: "north", text(size: 10pt, fill: ink)[3])
  draw.line(P(51, 319), P(58, 319), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(48, 319), anchor: "east", text(size: 10pt, fill: ink, [0.0]))
  draw.line(P(51, 256), P(58, 256), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(48, 256), anchor: "east", text(size: 10pt, fill: ink, [0.2]))
  draw.line(P(51, 194), P(58, 194), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(48, 194), anchor: "east", text(size: 10pt, fill: ink, [0.4]))
  draw.line(P(51, 131), P(58, 131), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(48, 131), anchor: "east", text(size: 10pt, fill: ink, [0.6]))
  draw.line(P(51, 68), P(58, 68), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(48, 68), anchor: "east", text(size: 10pt, fill: ink, [0.8]))
  draw.line(P(51, 8), P(58, 8), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(48, 8), anchor: "east", text(size: 10pt, fill: ink, [1.0]))
  draw.content(P(231.0, 346), anchor: "north", text(size: 11pt, fill: ink)[$x^1$])
  draw.content(P(22, 163.5), anchor: "center", text(size: 11pt, fill: ink, rotate(-90deg, reflow: true)[y]))
  draw.line(P(-0.10000000000002274, 312.78), P(57.599999999999994, 303.45), P(86.44999999999999, 256.8), P(115.3, 225.7), P(144.15, 147.95), P(173.0, 101.30000000000001), P(201.85, 70.19999999999999), P(230.7, 54.650000000000034), P(259.55, 63.98000000000002), P(288.4, 85.75), P(317.25, 188.38), P(346.1, 263.02), stroke: (paint: ink, thickness: 1.0pt, dash: "dashed"))
  draw.line(P(-0.10000000000002274, 319.0), P(57.599999999999994, 312.78), P(115.3, 278.57), P(144.15, 269.24), P(173.0, 263.02), P(201.85, 259.90999999999997), P(230.7, 238.14), P(259.55, 244.36), P(288.4, 278.57), P(317.25, 281.68), P(346.1, 281.68), stroke: (paint: ink, thickness: 1.0pt, dash: "dotted"))
  draw.line(P(-0.10000000000002274, 295.675), P(28.75, 294.12), P(57.599999999999994, 272.35), P(86.44999999999999, 225.7), P(115.3, 207.04000000000002), P(144.15, 126.18), P(161.46, 88.86000000000001), P(184.54, 79.53), P(207.62, 48.43000000000001), P(230.7, 45.31999999999999), P(253.78, 57.75999999999999), P(276.86, 60.870000000000005), P(299.94, 119.96000000000001), P(317.25, 163.5), P(334.56, 194.6), P(346.1, 225.7), stroke: (paint: ink, thickness: 1.3pt))
})
