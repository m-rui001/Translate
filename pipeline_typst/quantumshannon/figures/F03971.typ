// F03971：Alice 将参考系 R 本地保留、把 A 经信道（Channel）发送给 Bob，最后在 Bob 端联合测量的协议示意
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 345 / 1214, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 1214
#let H = 345
#let u = 14 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let red = rgb("#e02020")
#let blue = rgb("#26348f")
#let purple = rgb("#92278f")
#let gray = rgb("#777777")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 30, fnt: "Times New Roman") = draw.content(
  P(x, y), anchor: "center", text(font: fnt, size: L(sz * 1.55), fill: ink, body)
)
#let Box(x0, y0, x1, y1) = {
  draw.rect(P(x0 + 7, y0 + 7), P(x1 + 7, y1 + 7), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(5)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // Alice/Bob 分界虚线与文字
  draw.line(P(0, 230), P(1214, 230), stroke: (paint: gray, thickness: L(4), dash: "dashed"))
  T(48, 182, "Alice", sz: 30, fnt: "Arial")
  T(48, 270, "Bob", sz: 30, fnt: "Arial")

  // 紫色参考系线路 R
  draw.line(P(146, 106), P(215, 43), P(945, 43), stroke: (paint: purple, thickness: L(6)), join: "round")
  T(238, 20, [$R$], sz: 34)

  // 红色 A 线路：apex → 本地水平 → 斜下穿过边界
  draw.line(P(146, 106), P(215, 174), P(325, 174), P(387, 230), stroke: (paint: red, thickness: L(6)), join: "round")
  T(248, 152, [$A$], sz: 34)

  // 蓝色线路：斜下 → 水平 → Channel 箱 → 水平 → 斜上
  draw.line(P(387, 230), P(475, 290), P(503, 290), stroke: (paint: blue, thickness: L(6)), join: "round")
  Box(503, 251, 694, 332)
  T(598, 292, "信道", sz: 28, fnt: "Arial")
  draw.line(P(694, 290), P(760, 290), P(820, 235), stroke: (paint: blue, thickness: L(6)), join: "round")
  T(735, 268, [$B$], sz: 34)

  // 红线上行回到测量箱
  draw.line(P(820, 235), P(880, 174), P(945, 174), stroke: (paint: red, thickness: L(6)), join: "round")

  // 测量箱与表盘
  Box(945, 22, 1084, 193)
  let cx = 1015
  let cy = 185
  let pts = ()
  for i in range(25) {
    let ang = 180deg - i * 180deg / 24
    pts.push(P(cx + 44 * calc.cos(ang), cy - 44 * calc.sin(ang)))
  }
  draw.line(..pts, stroke: (paint: ink, thickness: L(4)))
  draw.line(P(1016, 176), P(1046, 96), P(1051, 102), close: true, fill: ink, stroke: none)
  // 输出经典比特
  draw.line(P(1084, 108), P(1184, 108), stroke: (paint: ink, thickness: L(12)))
})
