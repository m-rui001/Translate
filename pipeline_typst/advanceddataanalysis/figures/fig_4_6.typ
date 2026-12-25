// 图 4.6：不同窗半径 h 下平均估计 r(1.6)（实线）与 s(1.6)（虚线）的绝对误差（灰线为噪声标准差 σ）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上为原点，y 向下），便于逐点核对原图
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 10cm, height: 9.13cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let u = 10cm / 335
#let P(x, y) = (x * u, -y * u)   // 像素坐标 → 画布坐标
#let ink = rgb("#000000")
#let gray = rgb("#7f7f7f")
#let blue = rgb("#0000ff")
#let red = rgb("#ff0000")
#let white = rgb("#ffffff")

#context canvas({
  // 满幅白色底板，固定包围盒
  draw.rect(P(0, 0), P(335, 306), fill: white, stroke: none)
  draw.rect(P(48, 8), P(320, 257), fill: none, stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(48, 257), P(48, 264), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(48, 269), anchor: "north", text(size: 9.5pt, fill: ink)[0.01])
  draw.line(P(102, 257), P(102, 264), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(102, 269), anchor: "north", text(size: 9.5pt, fill: ink)[0.02])
  draw.line(P(153, 257), P(153, 264), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(153, 269), anchor: "north", text(size: 9.5pt, fill: ink)[0.05])
  draw.line(P(203, 257), P(203, 264), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(203, 269), anchor: "north", text(size: 9.5pt, fill: ink)[0.10])
  draw.line(P(254, 257), P(254, 264), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(254, 269), anchor: "north", text(size: 9.5pt, fill: ink)[0.20])
  draw.line(P(304, 257), P(304, 264), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(304, 269), anchor: "north", text(size: 9.5pt, fill: ink)[0.50])
  draw.line(P(320, 257), P(320, 264), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(320, 269), anchor: "north", text(size: 9.5pt, fill: ink)[1.00])
  draw.line(P(41, 257), P(48, 257), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(38, 257), anchor: "east", text(size: 9.5pt, fill: ink, [0.0]))
  draw.line(P(41, 209), P(48, 209), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(38, 209), anchor: "east", text(size: 9.5pt, fill: ink, [0.2]))
  draw.line(P(41, 162), P(48, 162), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(38, 162), anchor: "east", text(size: 9.5pt, fill: ink, [0.4]))
  draw.line(P(41, 114), P(48, 114), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(38, 114), anchor: "east", text(size: 9.5pt, fill: ink, [0.6]))
  draw.line(P(41, 67), P(48, 67), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(38, 67), anchor: "east", text(size: 9.5pt, fill: ink, [0.8]))
  draw.line(P(41, 20), P(48, 20), stroke: (paint: ink, thickness: 1.2pt))
  draw.content(P(38, 20), anchor: "east", text(size: 9.5pt, fill: ink, [1.0]))
  draw.content(P(184.0, 282), anchor: "north", text(size: 10.5pt, fill: ink)[平均窗口半径])
  draw.content(P(22, 132.5), anchor: "center", text(size: 10.5pt, fill: ink, rotate(-90deg, reflow: true)[误差绝对值]))
  draw.line(P(48, 221.45), P(320, 221.45), stroke: (paint: gray, thickness: 1.0pt))
  draw.line(P(48.0, 230.93), P(75.29338627353431, 230.93), P(91.25899376124939, 252.26), P(111.37328039313236, 249.89), P(124.62222229462597, 252.26), P(138.66666666666666, 253.445), P(165.96005294020097, 254.63), P(181.92566042791606, 252.26), P(193.25343921373525, 252.26), P(202.03994705979903, 249.89), P(209.21904670145037, 248.705), P(215.28888896129263, 247.52), P(220.54682548726956, 249.89), P(225.18465418916546, 246.335), P(229.33333333333331, 249.89), stroke: (paint: ink, thickness: 1.0pt, dash: "dashed"))
  draw.line(P(48.0, 221.45), P(63.96560748771509, 233.3), P(75.29338627353431, 233.3), P(84.0798941195981, 252.26), P(91.25899376124939, 253.445), P(102.5867725470686, 252.26), P(111.37328039313236, 245.15), P(118.5523800347837, 238.04), P(124.62222229462597, 233.3), P(129.8801588206029, 204.86), P(134.51798752249877, 176.42), P(138.66666666666666, 138.5), P(142.41960345434572, 110.06), P(148.99753060915322, 55.55000000000001), P(154.63227415438178, 36.589999999999975), P(159.56070220496352, 20.0), P(165.96005294020097, 15.259999999999991), P(171.46332379892843, 34.22), P(174.74656078626472, 48.44), P(181.92566042791606, 79.25), P(187.99550268775835, 95.83999999999997), P(193.25343921373525, 86.36000000000001), P(197.89126791563118, 62.660000000000025), P(202.03994705979903, 50.81), P(205.79288384747812, 55.55000000000001), P(209.21904670145037, 60.29000000000002), P(212.37081100228556, 69.76999999999998), P(218.00555454751412, 72.13999999999999), P(222.93398259809587, 62.660000000000025), P(225.18465418916546, 67.39999999999998), P(227.3136068795222, 72.13999999999999), P(229.33333333333331, 72.13999999999999), stroke: (paint: ink, thickness: 1.1pt))
})
