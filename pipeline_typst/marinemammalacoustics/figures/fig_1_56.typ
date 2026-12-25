// 图 1.56：桩顶锤击引起桩壁隆起
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 853
#let H = 692
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 桩体、锤、土/水层与沿桩传播的隆起
  box(P, 70, 85, 790, 560, fill: rgb("#f3f3f3"), stroke: luma(120), sw: 0.6pt)
  ln(P, ((70, 150), (790, 150)), paint: rgb("#8ab6d6"), thick: 1.2pt)
  ln(P, ((70, 500), (790, 500)), paint: rgb("#b08a5a"), thick: 1.2pt)
  tx(P, 120, 120, "水", size: 10pt, fill: rgb("#2a6a9a"))
  tx(P, 120, 530, "土", size: 10pt, fill: rgb("#8a5a2a"))
  // 灰色桩体
  box(P, 360, 150, 500, 560, fill: rgb("#9a9a9a"), stroke: luma(40), sw: 0.9pt)
  // 桩顶锤
  box(P, 385, 35, 475, 130, fill: rgb("#7a7a7a"), stroke: luma(30), sw: 0.9pt)
  tx(P, 430, 25, "落锤", size: 9pt)
  arr(P, 430, 132, 430, 160, paint: red, thick: 1.2pt)
  tx(P, 520, 70, "击", size: 9pt, fill: red, anchor: "west")
  // 早期（红）和稍晚（蓝）隆起
  for (yy, col, dx) in ((300, red, 0), (390, rgb("#1f4ed8"), 0)) {
    // 左侧半椭圆隆起
    curve(P, ((360, yy - 42), (325, yy - 30), (305, yy), (325, yy + 30), (360, yy + 42)), n: 8, paint: col, thick: 2pt)
    // 右侧半椭圆隆起
    curve(P, ((500, yy - 42), (535, yy - 30), (555, yy), (535, yy + 30), (500, yy + 42)), n: 8, paint: col, thick: 2pt)
  }
  tx(P, 270, 255, "早期", size: 8pt, fill: red, anchor: "east")
  tx(P, 270, 415, "后期", size: 8pt, fill: rgb("#1f4ed8"), anchor: "east")
  // 传播距离 L 双箭头
  arr(P, 590, 300, 590, 390, paint: ink, thick: 1pt, both: true)
  tx(P, 610, 345, "L", size: 11pt, anchor: "west")
  // 桩壁位移公式
  tx(P, 660, 300, "θ = tan⁻¹", size: 8.5pt, anchor: "west")
  tx(P, 660, 325, "Δr", size: 8.5pt, anchor: "west")
  // 水听器阵列（底部黑点）
  for k in range(0, 7) {
    let xx = 220 + k * 38
    ln(P, ((xx, 560), (xx, 585)), paint: luma(80), thick: 0.8pt)
    circ(P, xx, 590, 5, fill: ink, stroke: none)
  }
  tx(P, 330, 610, "水听器阵列", size: 8pt)
  // 距离/方向标注
  arr(P, 70, 650, 780, 650, paint: ink, thick: 0.9pt)
  tx(P, 425, 672, "距离", size: 9pt)
  tx(P, 745, 240, "θ", size: 10pt)
})
