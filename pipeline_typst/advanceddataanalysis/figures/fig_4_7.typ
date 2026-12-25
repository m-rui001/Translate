// 图 4.7：交叉验证根均方误差随带宽的变化（实线为 r，虚线为 s，灰线为真实噪声 σ）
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
  draw.content(P(58, 331), anchor: "north", text(size: 10pt, fill: ink)[0.005])
  draw.line(P(103, 319), P(103, 326), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(103, 331), anchor: "north", text(size: 10pt, fill: ink)[0.010])
  draw.line(P(147, 319), P(147, 326), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(147, 331), anchor: "north", text(size: 10pt, fill: ink)[0.020])
  draw.line(P(190, 319), P(190, 326), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(190, 331), anchor: "north", text(size: 10pt, fill: ink)[0.050])
  draw.line(P(235, 319), P(235, 326), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(235, 331), anchor: "north", text(size: 10pt, fill: ink)[0.100])
  draw.line(P(279, 319), P(279, 326), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(279, 331), anchor: "north", text(size: 10pt, fill: ink)[0.200])
  draw.line(P(326, 319), P(326, 326), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(326, 331), anchor: "north", text(size: 10pt, fill: ink)[0.500])
  draw.line(P(51, 319), P(58, 319), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(48, 319), anchor: "east", text(size: 10pt, fill: ink, [0.0]))
  draw.line(P(51, 270), P(58, 270), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(48, 270), anchor: "east", text(size: 10pt, fill: ink, [0.1]))
  draw.line(P(51, 221), P(58, 221), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(48, 221), anchor: "east", text(size: 10pt, fill: ink, [0.2]))
  draw.line(P(51, 172), P(58, 172), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(48, 172), anchor: "east", text(size: 10pt, fill: ink, [0.3]))
  draw.line(P(51, 122), P(58, 122), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(48, 122), anchor: "east", text(size: 10pt, fill: ink, [0.4]))
  draw.line(P(51, 73), P(58, 73), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(48, 73), anchor: "east", text(size: 10pt, fill: ink, [0.5]))
  draw.line(P(51, 24), P(58, 24), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(48, 24), anchor: "east", text(size: 10pt, fill: ink, [0.6]))
  draw.content(P(231.0, 346), anchor: "north", text(size: 11pt, fill: ink)[带宽])
  draw.content(P(22, 163.5), anchor: "center", text(size: 11pt, fill: ink, rotate(-90deg, reflow: true)[交叉验证均方根 MSE]))
  draw.line(P(58, 274.75), P(404, 274.75), stroke: (paint: gray, thickness: 1.0pt))
  draw.line(P(57.86190946470019, 265.9), P(98.22071358029496, 268.85), P(138.5795176958897, 272.39), P(162.18790467746328, 273.275), P(191.9309547323501, 273.275), P(232.28975884794488, 274.16), P(272.6485629635396, 274.16), P(296.2569499451132, 274.16), P(313.0073670791344, 273.275), P(326.0, 271.8), stroke: (paint: ink, thickness: 1.0pt, dash: "dashed"))
  draw.line(P(57.86190946470019, 257.05), P(98.22071358029496, 261.475), P(138.5795176958897, 265.9), P(162.18790467746328, 265.9), P(178.93832181148446, 260.0), P(191.9309547323501, 242.3), P(202.54670879305803, 221.64999999999998), P(211.52220096256858, 201.0), P(219.29712592707918, 186.25), P(232.28975884794488, 171.5), P(255.89814582951846, 159.7), P(272.6485629635396, 156.75), P(296.2569499451132, 158.225), P(326.0, 159.7), stroke: (paint: ink, thickness: 1.3pt))
})
