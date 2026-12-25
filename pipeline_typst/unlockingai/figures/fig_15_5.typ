// =====================================================================
// 图 15.5  生产成本—产量关系（左：规模经济折线；右：带重置的锯齿折线）
// 原图：fig_15_5.png（990×361 px）。左右两幅坐标图，浅蓝折线；
// 右图两次跳跃处用竖直虚线连接。坐标按原图像素定位：
// 纵轴 x=82 / 596，横轴 y=297，纵轴顶 y=36，轴标字号与原图一致（约 5.2pt）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14.5
#let u = W / 990
#let H = 361
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.2pt, lang: "zh")
#let blue = rgb("#7fb3e8")

// 坐标轴：纵轴 (ox,297)→(ox,36)，横轴 (ox,297)→(ox+342,297)；轴标置于轴外不重叠
#let axes(ox) = {
  draw.line(P(ox, 297), P(ox, 36), stroke: 0.8pt + black, mark: (end: ">", fill: black, scale: 0.7))
  draw.line(P(ox, 297), P(ox + 342, 297), stroke: 0.8pt + black, mark: (end: ">", fill: black, scale: 0.7))
  draw.content(P(ox - 12, 68), text(size: 5.2pt)[Production], anchor: "east")
  draw.content(P(ox - 12, 86), text(size: 5.2pt)[costs], anchor: "east")
  draw.content(P(ox + 342, 312), text(size: 5.2pt)[数量], anchor: "east")
}

#canvas({
  draw.rect(P(0, 0), P(990, 361), fill: white, stroke: none)
  // 左图：规模经济（分段折线）
  axes(82)
  draw.line(P(82, 297), P(153, 178), P(201, 146), P(240, 121), P(291, 103), P(345, 86), P(408, 67), stroke: 1.3pt + blue)
  // 右图：带重置（锯齿）
  axes(596)
  draw.line(P(596, 297), P(704, 188), stroke: 1.3pt + blue)
  draw.line(P(704, 219), P(800, 153), stroke: 1.3pt + blue)
  draw.line(P(800, 195), P(920, 134), stroke: 1.3pt + blue)
  // 两处跳跃的竖直虚线
  draw.line(P(704, 188), P(704, 219), stroke: (paint: blue, thickness: 0.9pt, dash: (2pt, 2pt)))
  draw.line(P(800, 153), P(800, 195), stroke: (paint: blue, thickness: 0.9pt, dash: (2pt, 2pt)))
})
