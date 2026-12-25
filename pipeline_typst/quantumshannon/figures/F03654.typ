// F03654：替换信道 Δ_Z、Δ_X 与条件操作 X 的线路示意（A 直通，B1/B2 分支）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 369 / 1298, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 1298
#let H = 369
#let u = 14 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let red = rgb("#e02020")
#let blue = rgb("#26348f")
#let gray = rgb("#8c8c8c")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 30) = draw.content(
  P(x, y), anchor: "center", text(font: "Times New Roman", size: L(sz * 1.55), fill: ink, body)
)
#let Box(x0, y0, x1, y1) = {
  draw.rect(P(x0 + 7, y0 + 7), P(x1 + 7, y1 + 7), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(5)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 输入 A 与 Δ_Z 箱
  draw.line(P(9, 125), P(140, 125), stroke: (paint: red, thickness: L(6.5)))
  T(72, 100, [$A$], sz: 34)
  Box(140, 58, 297, 196)
  T(218, 128, [$Delta_Z$], sz: 52)
  // Δ_Z 上支输出到 Δ_X 箱
  draw.line(P(297, 87), P(544, 87), stroke: (paint: red, thickness: L(6.5)))
  T(330, 62, [$A$], sz: 34)

  // Δ_Z 下支输出：红斜线接蓝线，进入 B1（底部长水平线）
  draw.line(P(297, 173), P(365, 173), P(417, 218), stroke: (paint: red, thickness: L(6.5)), join: "round")
  draw.line(P(417, 218), P(557, 360), P(1255, 360), stroke: (paint: blue, thickness: L(6.5)), join: "round")
  T(580, 326, [$B_1$], sz: 34)

  // Δ_X 箱
  Box(544, 19, 701, 158)
  T(622, 90, [$Delta_X$], sz: 52)
  // Δ_X 上支红线：水平 → 斜下至虚线交点
  draw.line(P(701, 49), P(1100, 49), P(1261, 218), stroke: (paint: red, thickness: L(6.5)), join: "round")
  T(730, 22, [$A$], sz: 34)
  // Δ_X 下支：红斜线 → 蓝水平线 → X 箱 → 蓝线斜上汇合
  draw.line(P(701, 122), P(730, 122), P(895, 274), stroke: (paint: red, thickness: L(6.5)), join: "round")
  draw.line(P(895, 274), P(963, 274), stroke: (paint: blue, thickness: L(6.5)))
  Box(963, 235, 1041, 318)
  T(1002, 277, [$X$], sz: 40)
  draw.line(P(1041, 274), P(1208, 274), P(1261, 218), stroke: (paint: blue, thickness: L(6.5)), join: "round")
  T(920, 238, [$B_2$], sz: 34)
  // X 箱底部的控制点连到 B1
  draw.line(P(1002, 318), P(1002, 360), stroke: (paint: ink, thickness: L(5)))
  draw.circle(P(1002, 360), radius: L(13), fill: ink, stroke: none)

  // 分界虚线
  draw.line(P(0, 218), P(1298, 218), stroke: (paint: gray, thickness: L(4), dash: "dashed"))
})
