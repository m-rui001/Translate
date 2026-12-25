// F03973：恒等信道 id_{A→B} 与一般信道 N_{A→B} 在参考系 R 存在时的对比（左：|ψ⟩_{RB}；右：σ_{RB}）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 579 / 2590, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 2590
#let H = 579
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
// 左/右子图公共结构：参考系紫线 + 虚线框
#let PanelFrame(ox, ty, refx) = {
  // 分界虚线
  draw.line(P(ox, 432), P(ox + 1219, 432), stroke: (paint: gray, thickness: L(4), dash: "dashed"))
  // Alice 局部虚线框（顶部 + 右侧竖边）
  draw.line(P(ox + 140, 207), P(ox + 400, 207), P(ox + 400, 432), stroke: (paint: gray, thickness: L(4), dash: "dashed"))
  T(ox + 320, ty, "参考", sz: 28, fnt: "Arial")
  T(ox + 290, 530, "Bob", sz: 28, fnt: "Arial")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 两个子图外框与 Vs.
  draw.rect(P(1, 1), P(1220, 577), stroke: (paint: rgb("#666666"), thickness: L(2)))
  draw.rect(P(1370, 1), P(2588, 577), stroke: (paint: rgb("#666666"), thickness: L(2)))
  T(1295, 285, "Vs.", sz: 28, fnt: "Arial")

  // ================= 左子图：恒等信道 =================
  PanelFrame(0, 45, 214)
  T(112, 165, [$|psi angle_(R A)$], sz: 36)
  // 紫线 R：apex → 斜上 → 水平 → 斜下
  draw.line(P(108, 205), P(214, 95), P(776, 95), P(1100, 425), stroke: (paint: purple, thickness: L(6)), join: "round")
  // 红线 A：apex → 斜下 → 水平 → id 箱 → 斜下
  draw.line(P(108, 205), P(214, 320), P(462, 320), stroke: (paint: red, thickness: L(6)), join: "round")
  T(300, 300, "Alice", sz: 28, fnt: "Arial")
  Box(462, 270, 623, 368)
  T(542, 321, [$op("id")_(A -> B)$], sz: 42)
  draw.line(P(623, 320), P(660, 320), P(766, 432), stroke: (paint: red, thickness: L(6)), join: "round")
  // 蓝线 B：斜下 → 水平 → 斜上汇合
  draw.line(P(766, 432), P(863, 535), P(1009, 535), P(1100, 425), stroke: (paint: blue, thickness: L(6)), join: "round")
  T(1165, 420, [$|psi angle_(R B)$], sz: 36)

  // ================= 右子图：一般信道 =================
  PanelFrame(1369, 45, 1580)
  T(1480, 165, [$|psi angle_(R A)$], sz: 36)
  draw.line(P(1470, 205), P(1580, 95), P(2144, 95), P(2465, 425), stroke: (paint: purple, thickness: L(6)), join: "round")
  draw.line(P(1470, 205), P(1580, 320), P(1738, 320), stroke: (paint: red, thickness: L(6)), join: "round")
  T(1650, 300, "Alice", sz: 28, fnt: "Arial")
  Box(1738, 252, 1983, 384)
  T(1860, 320, [$cal(N)_(A -> B)$], sz: 48)
  draw.line(P(1983, 320), P(2020, 320), P(2126, 432), stroke: (paint: red, thickness: L(6)), join: "round")
  draw.line(P(2126, 432), P(2230, 535), P(2378, 535), P(2465, 425), stroke: (paint: blue, thickness: L(6)), join: "round")
  T(2528, 420, [$sigma_(R B)$], sz: 36)
})
