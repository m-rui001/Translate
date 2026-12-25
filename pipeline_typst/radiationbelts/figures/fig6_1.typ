// =====================================================================
// 图 6.1 —— 两个初始条件略有不同的太阳风粒子经高纬幔进入磁层并到达
// 内等离子体片的输运示意图（CeTZ 重绘）
// 原图：pipeline_typst/radiationbelts/figures/fig6_1.png（1161×550 px）
// 标注：Mantle Source、Lobe、PSBL、CPS、Current Sheet、X Line；
// 两条蓝色粒子轨迹在高纬幔进入，最终汇聚到中心等离子体片（CPS）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 1161
#let H = 550
#let u = 16 / W
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)

#let cblu = rgb("#3a6fc0")
#let cbnd = rgb("#5a5a5a")

#canvas({
  bg(W, H, u)

  // ---------- 弓形激波/磁层顶（左侧鼻部）与磁尾轮廓 ----------
  // 外边界（弓形向左侧弯曲，向右侧展开为磁尾）
  curve(((40, 290), (55, 170), (120, 75), (230, 38), (420, 32), (700, 42),
         (950, 62), (1125, 100)), u, color: ink, w: lw(2.2, u))
  curve(((40, 290), (55, 420), (120, 500), (230, 525), (420, 528), (700, 520),
         (950, 505), (1125, 475)), u, color: ink, w: lw(2.2, u))
  // 磁层顶（内侧曲线）
  curve(((70, 290), (88, 190), (150, 108), (250, 78), (430, 72), (700, 82),
         (950, 102), (1125, 135)), u, color: cbnd, w: lw(1.2, u))
  curve(((70, 290), (88, 395), (150, 472), (250, 495), (430, 500), (700, 492),
         (950, 475), (1125, 445)), u, color: cbnd, w: lw(1.2, u))

  // ---------- 地球 ----------
  let ex = 175
  let ey = 290
  circ(ex, ey, 22, u, fill: white, color: ink, w: lw(1.2, u))
  let half = ()
  for k in range(0, 19) {
    let a = -90deg + k * 10deg
    half.push((ex + 22 * calc.cos(a), ey + 22 * calc.sin(a)))
  }
  poly(half, u, fill: ink, color: ink, w: 0.1pt)

  // ---------- 磁力线（磁尾瓣与中心等离子体片） ----------
  for k in range(0, 6) {
    let yy = 105 + k * 22
    curve(((250, yy), (430, yy - 6 + k * 3), (700, yy - 2), (1080, yy + 14)),
      u, color: rgb("#b0b0b0"), w: lw(1.0, u))
  }
  for k in range(0, 6) {
    let yy = 430 + k * 16
    curve(((250, yy), (430, yy + 4 - k * 2), (700, yy + 2), (1080, yy - 12)),
      u, color: rgb("#b0b0b0"), w: lw(1.0, u))
  }
  // 中心等离子体片（CPS）：两条蓝色边界 + 电流片中线
  curve(((160, 285), (300, 295), (550, 330), (800, 345), (1080, 340)), u, color: cblu, w: lw(1.4, u))
  curve(((160, 305), (300, 330), (550, 360), (800, 365), (1080, 350)), u, color: cblu, w: lw(1.4, u))
  draw.line(P(180, 296, u), P(1120, 348, u), stroke: (paint: rgb("#c05050"), thickness: lw(1.2, u), dash: (6pt, 4pt)))

  // ---------- 两条粒子轨迹（从高纬幔进入，到达 CPS） ----------
  let tr1 = ((250, 60), (300, 130), (360, 215), (450, 275), (590, 320), (760, 340), (980, 344))
  let tr2 = ((285, 52), (335, 128), (395, 225), (480, 290), (610, 335), (770, 352), (980, 350))
  curve(tr1, u, color: cblu, w: lw(1.8, u))
  curve(tr2, u, color: cblu, w: lw(1.8, u))
  arrow((360, 215), (390, 250), u, color: cblu, w: lw(1.6, u), scale: 0.7)
  arrow((395, 225), (425, 262), u, color: cblu, w: lw(1.6, u), scale: 0.7)

  // ---------- X 线（远尾重联线） ----------
  draw.line(P(1075, 235, u), P(1075, 440, u), stroke: (paint: ink, thickness: lw(2.2, u)))
  draw.line(P(1060, 250, u), P(1090, 250, u), stroke: (paint: ink, thickness: lw(1.4, u)))
  draw.line(P(1060, 425, u), P(1090, 425, u), stroke: (paint: ink, thickness: lw(1.4, u)))

  // ---------- 文字标签 ----------
  // Mantle Source（顶部箭头）
  draw.content(P(330, 195, u), anchor: "center", text(font: pfont, size: 11pt, style: "italic")[地幔源])
  arrow((330, 210), (365, 240), u, color: ink, w: lw(1.2, u), scale: 0.7)
  // Lobe
  draw.content(P(440, 30, u), anchor: "center", text(font: pfont, size: 11pt)[尾瓣])
  draw.content(P(440, 530, u), anchor: "center", text(font: pfont, size: 11pt)[尾瓣])
  // PSBL / CPS
  draw.content(P(700, 118, u), anchor: "center", text(font: pfont, size: 11pt)[PSBL])
  draw.content(P(700, 205, u), anchor: "center", text(font: pfont, size: 11pt)[CPS])
  // Current Sheet
  draw.content(P(760, 415, u), anchor: "center", text(font: pfont, size: 11pt)[电流片])
  // X Line
  draw.content(P(1075, 470, u), anchor: "center", text(font: pfont, size: 11pt)[X 线])
})
