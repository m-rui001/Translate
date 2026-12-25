// 图 1.31：孤立波包引起的水平折射：射线路径与强度
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1136
#let H = 620
#let u = 0.01074
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 2×2 面板：上排散焦，下排聚焦；左排声线路径，右排强度
  let x0 = 110
  let x1 = 1070
  let y1a = 48
  let y1b = 258
  let y2a = 318
  let y2b = 548
  // 四个面板边框
  for (a, b, c, d) in ((x0, y1a, 560, y1b), (590, y1a, x1, y1b), (x0, y2a, 560, y2b), (590, y2a, x1, y2b)) {
    box(P, a, b, c, d, fill: rgb("#f7f7f7"), stroke: luma(70), sw: 0.7pt)
  }
  tx(P, 85, 150, "(a) 散焦", size: 9pt, rot: -90deg)
  tx(P, 85, 430, "(b) 聚焦", size: 9pt, rot: -90deg)
  tx(P, 335, 78, "声线路径", size: 8pt)
  tx(P, 830, 78, "PE 强度", size: 8pt)
  // 左上：散射线
  for k in range(-4, 5) {
    curve(P, ((130, 150), (300, 145 + k * 6), (430, 160 + k * 14), (540, 130 + k * 22)), n: 8, paint: rgb("#555555"), thick: 0.8pt)
  }
  // 右上：散焦强度（弥散浅斑）
  for k in range(0, 7) {
    curve(P, ((610, 140 + k * 10), (730, 120 + k * 12), (850, 150 + k * 8), (1040, 130 + k * 14)), n: 8, paint: luma(150), thick: 2pt)
  }
  // 左下：聚焦射线
  for k in range(-4, 5) {
    curve(P, ((130, 460), (300, 430 + k * 2), (420, 435 + k * 9), (540, 380 + k * 20)), n: 8, paint: rgb("#333333"), thick: 0.8pt)
  }
  // 右下：聚焦强度（会聚到一点后发散）
  poly(P, ((610, 330), (740, 450), (610, 545)), fill: luma(205), stroke: none)
  for k in range(0, 9) {
    curve(P, ((610, 455 + k * 3 - 20), (760, 470 - 10), (900, 480 + k * 8 - 30), (1040, 420 + k * 16 - 40)), n: 8, paint: luma(90), thick: 1pt)
  }
})
