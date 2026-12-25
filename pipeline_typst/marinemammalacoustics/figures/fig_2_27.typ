// 图 2.27：典型 3D 海洋地震勘探气枪阵列俯视布局
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 562
#let H = 460
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 三个子阵列（水平条带），每个子阵列上排列成簇气枪
  box(P, 40, 40, 520, 410, fill: white, stroke: luma(60), sw: 0.7pt)
  for (row, y0) in ((0, 85), (1, 185), (2, 285)) {
    // 子阵列拖缆
    ln(P, ((60, y0 + 35), (500, y0 + 35)), paint: ink, thick: 1.5pt)
    // 气枪簇（圆圈）
    for k in range(0, 10) {
      let cx = 90 + k * 42
      let cy = y0 + 35
      circ(P, cx, cy, 12, fill: luma(220), stroke: ink, sw: 0.8pt)
      circ(P, cx - 5, cy - 3, 4, fill: luma(120), stroke: none)
      circ(P, cx + 5, cy + 3, 4, fill: luma(120), stroke: none)
    }
    tx(P, 490, y0 + 70, "Subarray " + str(row + 1), size: 7pt, anchor: "east")
  }
  // 拖曳方向（从右到左）
  arr(P, 450, 380, 250, 380, paint: red, thick: 1.5pt)
  tx(P, 360, 400, "拖曳方向", size: 9pt, fill: red)
  // 说明
  tx(P, 280, 30, "3480 in³ 气枪阵列（30 支枪，3 个子阵）", size: 8pt)
  // 比例尺
  ln(P, ((70, 425), (170, 425)), paint: ink, thick: 1.2pt)
  tx(P, 120, 445, "枪支未按比例", size: 6.5pt)
})
