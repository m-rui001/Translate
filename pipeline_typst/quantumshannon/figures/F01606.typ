// F01606：信道 N_{A→B} 与其 Stinespring/测量表示（右侧）等价示意
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 310 / 1731, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 1731
#let H = 310
#let u = 14 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let red = rgb("#e02020")
#let blue = rgb("#26348f")
#let gray = rgb("#8c8c8c")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 30, fnt: "Times New Roman") = draw.content(
  P(x, y), anchor: "center", text(font: fnt, size: L(sz * 1.55), fill: ink, body)
)
// 带阴影白框
#let Box(x0, y0, x1, y1) = {
  draw.rect(P(x0 + 7, y0 + 7), P(x1 + 7, y1 + 7), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(5)))
}
// 测量表盘：半圆弧 + 指针
#let Gauge(cx, cy, r, tipx, tipy) = {
  let pts = ()
  for i in range(25) {
    let ang = 180deg - i * 180deg / 24
    pts.push(P(cx + r * calc.cos(ang), cy - r * 0.92 * calc.sin(ang)))
  }
  draw.line(..pts, stroke: (paint: ink, thickness: L(3.6)))
  draw.line(P(cx - r * 0.1, cy - r * 0.12), P(tipx, tipy), P(tipx + 5, tipy + 5), close: true, fill: ink, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 左侧：信道 N_{A→B} ============
  draw.line(P(0, 91), P(134, 91), stroke: (paint: red, thickness: L(6.5)))
  Box(134, 10, 438, 174)
  T(286, 93, [$cal(N)_(A -> B)$], sz: 54)
  // 输出红线：水平 → 斜下（红）→ 斜下（蓝）→ 水平（蓝）
  draw.line(P(438, 91), P(502, 91), P(612, 204), stroke: (paint: red, thickness: L(6.5)), join: "round")
  draw.line(P(612, 204), P(710, 307), P(788, 307), stroke: (paint: blue, thickness: L(6.5)), join: "round")
  T(75, 68, [$A$], sz: 34)
  T(780, 278, [$B$], sz: 34)

  // 分界虚线
  draw.line(P(0, 204), P(860, 204), stroke: (paint: gray, thickness: L(4), dash: "dashed"))

  // 等号
  T(870, 150, [$=$], sz: 40)

  // ============ 右侧：测量表示 ============
  // 虚线圆角框
  draw.rect(P(1076, 10), P(1375, 205), radius: L(18), stroke: (paint: gray, thickness: L(4.5), dash: "dashed"))

  draw.line(P(920, 91), P(1166, 91), stroke: (paint: red, thickness: L(6.5)))
  Box(1166, 52, 1267, 132)
  Gauge(1216, 116, 34, 1242, 68)
  // 测量头上方的小黑块与 k 标签
  draw.line(P(1194, 52), P(1194, 34), stroke: (paint: ink, thickness: L(9)))
  T(1224, 26, [$k$], sz: 28)
  draw.line(P(1267, 91), P(1444, 91), P(1610, 260), stroke: (paint: red, thickness: L(6.5)), join: "round")
  draw.line(P(1610, 260), P(1653, 307), P(1729, 307), stroke: (paint: blue, thickness: L(6.5)), join: "round")
  T(1032, 66, [$A$], sz: 34)
  T(1700, 278, [$B$], sz: 34)
})
