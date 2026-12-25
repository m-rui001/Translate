// F03376：使用 H、CNOT 与恒等信道 id_{A'→B} 制备并向 B 发送纠缠的线路
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 482 / 986, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 986
#let H = 482
#let u = 14 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let red = rgb("#e02020")
#let blue = rgb("#26348f")
#let gray = rgb("#8c8c8c")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 34) = draw.content(
  P(x, y), anchor: "center", text(font: "Times New Roman", size: L(sz * 1.55), fill: ink, body)
)
#let Box(x0, y0, x1, y1) = {
  draw.rect(P(x0 + 7, y0 + 7), P(x1 + 7, y1 + 7), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(5)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 初态标签
  T(35, 50, [$|0 angle_A$], sz: 36)
  T(35, 267, [$|0 angle_(A')$], sz: 36)

  // 上比特：红线 → H → 控制点 → 远距离延伸并斜下
  draw.line(P(65, 47), P(127, 47), stroke: (paint: red, thickness: L(6.5)))
  Box(127, 11, 203, 93)
  T(165, 52, [$H$], sz: 44)
  draw.line(P(203, 47), P(832, 47), P(958, 372), stroke: (paint: red, thickness: L(6.5)), join: "round")
  draw.circle(P(253, 47), radius: L(12), fill: ink, stroke: none)

  // 下比特：红线 → 受控 ⊕ → id 箱 → 斜下
  draw.line(P(65, 267), P(231, 267), stroke: (paint: red, thickness: L(6.5)))
  draw.line(P(253, 47), P(253, 267), stroke: (paint: ink, thickness: L(5)))
  draw.circle(P(253, 267), radius: L(22), fill: white, stroke: (paint: ink, thickness: L(5)))
  draw.line(P(233, 267), P(273, 267), stroke: (paint: ink, thickness: L(5)))
  draw.line(P(253, 247), P(253, 287), stroke: (paint: ink, thickness: L(5)))
  draw.line(P(275, 267), P(311, 267), stroke: (paint: red, thickness: L(6.5)))
  Box(311, 213, 472, 314)
  T(391, 266, [$op("id")_(A' -> B)$], sz: 50)
  draw.line(P(472, 267), P(510, 267), P(613, 373), stroke: (paint: red, thickness: L(6.5)), join: "round")

  // 分界虚线
  draw.line(P(0, 373), P(986, 373), stroke: (paint: gray, thickness: L(4), dash: "dashed"))

  // B 侧蓝色：斜下 → 水平 → 斜上汇入上比特红线末端
  draw.line(P(613, 373), P(763, 478), P(858, 478), P(958, 372), stroke: (paint: blue, thickness: L(6.5)), join: "round")
  T(820, 442, [$B$], sz: 38)
})
