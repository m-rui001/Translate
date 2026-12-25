// F03969：恒等信道 id_{A→B} 与一般信道 N_{A→B} 发送 |ψ⟩_A 的对比（左侧纯态保持，右侧输出 ρ_B）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 354 / 2107, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 2107
#let H = 354
#let u = 14 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let red = rgb("#e02020")
#let blue = rgb("#26348f")
#let gray = rgb("#777777")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 34, fnt: "Times New Roman") = draw.content(
  P(x, y), anchor: "center", text(font: fnt, size: L(sz * 1.55), fill: ink, body)
)
#let Box(x0, y0, x1, y1) = {
  draw.rect(P(x0 + 7, y0 + 7), P(x1 + 7, y1 + 7), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(5)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 两个子图的灰色外框
  draw.rect(P(1, 1), P(981, 352), stroke: (paint: rgb("#666666"), thickness: L(2)))
  draw.rect(P(1145, 1), P(2106, 352), stroke: (paint: rgb("#666666"), thickness: L(2)))
  T(1062, 176, "Vs.", sz: 30, fnt: "Arial")

  // ============ 左：恒等信道 ============
  T(130, 92, [$|psi angle_A$], sz: 36)
  draw.line(P(290, 95), P(326, 95), stroke: (paint: red, thickness: L(6)))
  Box(326, 44, 487, 146)
  T(406, 96, [$op("id")_(A -> B)$], sz: 46)
  draw.line(P(487, 95), P(535, 95), P(630, 207), stroke: (paint: red, thickness: L(6)), join: "round")
  draw.line(P(630, 207), P(735, 310), P(870, 310), stroke: (paint: blue, thickness: L(6)), join: "round")
  draw.line(P(90, 207), P(860, 207), stroke: (paint: gray, thickness: L(4), dash: "dashed"))
  T(930, 310, [$|psi angle_B$], sz: 36)

  // ============ 右：一般信道 ============
  T(1285, 92, [$|psi angle_A$], sz: 36)
  draw.line(P(1410, 95), P(1396, 95), stroke: (paint: red, thickness: L(6)))
  Box(1396, 27, 1641, 160)
  T(1518, 96, [$cal(N)_(A -> B)$], sz: 52)
  draw.line(P(1641, 95), P(1690, 95), P(1790, 207), stroke: (paint: red, thickness: L(6)), join: "round")
  draw.line(P(1790, 207), P(1890, 310), P(2020, 310), stroke: (paint: blue, thickness: L(6)), join: "round")
  draw.line(P(1250, 207), P(2015, 207), stroke: (paint: gray, thickness: L(4), dash: "dashed"))
  T(2062, 310, [$rho_B$], sz: 36)
})
