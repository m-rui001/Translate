// F01609：信道 E_{MA→B} 与其受控版本 E^m_{A→B} 的等价示意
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
#let Box(x0, y0, x1, y1) = {
  draw.rect(P(x0 + 7, y0 + 7), P(x1 + 7, y1 + 7), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(5)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 左侧：E_{MA→B} ============
  draw.line(P(0, 91), P(134, 91), stroke: (paint: red, thickness: L(6.5)))
  draw.line(P(0, 143), P(134, 143), stroke: (paint: ink, thickness: L(12)))
  Box(134, 10, 438, 174)
  T(286, 93, [$cal(E)_(M A -> B)$], sz: 52)
  draw.line(P(438, 91), P(502, 91), P(612, 204), stroke: (paint: red, thickness: L(6.5)), join: "round")
  draw.line(P(612, 204), P(710, 307), P(788, 307), stroke: (paint: blue, thickness: L(6.5)), join: "round")
  T(68, 64, [$A$], sz: 34)
  T(68, 128, [$M$], sz: 34)
  T(780, 278, [$B$], sz: 34)

  // 分界虚线
  draw.line(P(0, 204), P(860, 204), stroke: (paint: gray, thickness: L(4), dash: "dashed"))
  T(870, 150, [$=$], sz: 40)

  // ============ 右侧：受控版本 E^m_{A→B} ============
  draw.rect(P(1076, 10), P(1375, 195), radius: L(18), stroke: (paint: gray, thickness: L(4.5), dash: "dashed"))
  draw.line(P(920, 91), P(1147, 91), stroke: (paint: red, thickness: L(6.5)))
  // 粗黑经典输入：水平向右后折向上接入受控信道箱底
  draw.line(P(920, 143), P(1135, 143), P(1135, 125), P(1147, 125), stroke: (paint: ink, thickness: L(12)), join: "round")
  Box(1147, 47, 1286, 125)
  T(1216, 86, [$cal(E)_(A -> B)^m$], sz: 32)
  draw.line(P(1286, 91), P(1444, 91), P(1610, 260), stroke: (paint: red, thickness: L(6.5)), join: "round")
  draw.line(P(1610, 260), P(1653, 307), P(1729, 307), stroke: (paint: blue, thickness: L(6.5)), join: "round")
  T(1012, 64, [$A$], sz: 34)
  T(1012, 128, [$M$], sz: 34)
  T(1700, 278, [$B$], sz: 34)
})
