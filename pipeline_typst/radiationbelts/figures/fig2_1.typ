// =====================================================================
// 图 2.1 —— 磁场梯度引起的回旋半径微小变化导致梯度漂移（CeTZ 重绘）
// 原图：pipeline_typst/radiationbelts/figures/fig2_1.png（787×421 px）
// 内容：磁场梯度 ∇|B| 向上；上排粒子回旋半径较小（small r_L），
//       下排回旋半径较大（large r_L）；蓝色导心轨迹在梯度场中产生净漂移
//       （粗箭头向左），图中黑圈+蓝点为粒子回旋轨道示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 787
#let H = 421
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)

// 一个回旋粒子：黑圈 + 蓝色中心点
#let gyro(x, y, r: 14) = {
  circ(x, y, r, u, fill: white, color: ink, w: lw(2.0, u))
  draw.circle(P(x, y, u), radius: 4.5 * u, fill: rgb("#365f9c"), stroke: none)
}

#canvas({
  bg(W, H, u)

  // ---------- 左边梯度场标注 ∇|B| 与向上箭头 ----------
  draw.content(P(60, 220, u), anchor: "center", text(font: pfont, size: 17pt)[∇|B|])
  arrow((138, 290), (138, 150), u, color: ink, w: lw(2.0, u), scale: 0.9)

  // ---------- 上排：小回旋半径（间距密集） ----------
  for i in range(0, 12) {
    gyro(205 + i * 48, 78, r: 14)
  }
  // ---------- 中排：较稀疏的两行 ----------
  for x in (210, 340, 500, 640, 700) {
    gyro(x, 190, r: 14)
  }
  for x in (255, 565, 745) {
    gyro(x, 290, r: 14)
  }
  // ---------- 下排：大回旋半径（稀疏） ----------
  for x in (185, 455, 735) {
    gyro(x, 375, r: 14)
  }

  // ---------- 蓝色导心回旋轨迹（两个相邻回旋圈 + 底部净漂移） ----------
  // 左侧圈（在梯度场中半径上下不对称：上方略小、下方略大）
  let loop1 = ((300, 95), (360, 110), (400, 180), (392, 280), (340, 360), (290, 390),
               (235, 360), (195, 280), (190, 190), (230, 115), (300, 95))
  curve(loop1, u, color: rgb("#2f8fd8"), w: lw(1.8, u), close: true)
  // 右侧圈
  let loop2 = ((590, 95), (650, 110), (690, 180), (682, 280), (630, 360), (580, 390),
               (525, 360), (485, 280), (480, 190), (520, 115), (590, 95))
  curve(loop2, u, color: rgb("#2f8fd8"), w: lw(1.8, u), close: true)

  // 底部向西（左）的净漂移曲线与箭头
  curve(((880, 392), (700, 400), (520, 398), (360, 385), (240, 372)), u, color: rgb("#2f8fd8"), w: lw(1.8, u))
  arrow((260, 376), (205, 371), u, color: rgb("#2f8fd8"), w: lw(1.8, u), scale: 0.9)

  // ---------- 文字 ----------
  draw.content(P(310, 38, u), anchor: "center", text(font: pfont, size: 13pt, fill: rgb("#3b78b8"))[小 $r_L$])
  draw.content(P(355, 401, u), anchor: "center", text(font: pfont, size: 13pt, fill: rgb("#3b78b8"))[大 $r_L$])
})
