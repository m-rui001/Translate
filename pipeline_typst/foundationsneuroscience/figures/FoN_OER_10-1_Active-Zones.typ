// ============================================================
//  图：突触前末梢的活性区与储备池（FoN_OER_10-1_Active-Zones，1281x739）
//  突触前末梢（左）内含小分子神经递质囊泡与神经肽；右侧膜上
//  深紫色致密突起为活性区，囊泡在此锚定并释放递质。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 739 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#let MB = rgb("#b9b3e6")   // 膜脂双层淡紫色
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 739), fill: white, stroke: none)

  // ---------- 突触前末梢轮廓（右端圆钝的囊袋） ----------
  // 外膜：自左上沿弧线到右侧再绕回左下
  draw.bezier(P(330, 130), P(600, 150), P(460, 150), P(540, 160), stroke: 3pt + MB)
  draw.bezier(P(600, 150), P(780, 250), P(720, 180), P(770, 215), stroke: 3pt + MB)
  draw.bezier(P(780, 250), P(800, 430), P(802, 330), P(802, 370), stroke: 3pt + MB)
  draw.bezier(P(800, 430), P(760, 600), P(795, 520), P(780, 570), stroke: 3pt + MB)
  draw.bezier(P(760, 600), P(560, 690), P(680, 650), P(630, 675), stroke: 3pt + MB)
  draw.bezier(P(560, 690), P(380, 660), P(470, 680), P(420, 675), stroke: 3pt + MB)
  draw.bezier(P(380, 660), P(300, 500), P(330, 600), P(310, 550), stroke: 3pt + MB)
  draw.bezier(P(300, 500), P(280, 300), P(285, 420), P(280, 360), stroke: 3pt + MB)
  draw.bezier(P(280, 300), P(330, 130), P(290, 210), P(305, 170), stroke: 3pt + MB)

  // 膜上的小颗粒（磷脂头部示意）
  for i in range(26) {
    let a = i * 14deg
    draw.circle(P(300 + calc.cos(a) * 150, 410 + calc.sin(a) * 250), radius: 0.03, fill: MB, stroke: none)
  }

  // 左侧转运体（蓝色多跨膜蛋白）
  for (tx, ty) in ((300, 150), (300, 660)) {
    draw.rect(P(tx - 20, ty - 20), P(tx + 20, ty + 20), fill: LBLUE, stroke: 1.2pt + DBLUE, radius: 0.05)
    draw.line(P(tx - 8, ty - 20), P(tx - 8, ty + 20), stroke: 0.8pt + DBLUE)
    draw.line(P(tx + 8, ty - 20), P(tx + 8, ty + 20), stroke: 0.8pt + DBLUE)
  }

  // 囊泡：淡灰圆圈内装蓝色小递质点
  let vesicles = ((560, 310, 46), (620, 400, 46), (470, 420, 50), (540, 480, 42), (680, 520, 42), (570, 600, 40))
  for (cx, cy, r) in vesicles {
    draw.circle(P(cx, cy), radius: r * u, fill: rgb("#f4f4f8"), stroke: 1.2pt + DGRAY)
    for (dx, dy) in ((-14, -10), (10, -12), (0, 10), (14, 8), (-12, 12)) {
      draw.circle(P(cx + dx, cy + dy), radius: 0.055, fill: rgb("#3fa9d8"), stroke: 0.6pt + DBLUE)
    }
  }
  // 储备池中的大囊泡（含紫色神经肽）
  for (cx, cy) in ((420, 300), (430, 610)) {
    draw.circle(P(cx, cy), radius: 0.50, fill: rgb("#f4f4f8"), stroke: 1.2pt + DGRAY)
    for dy in (-18, 0, 18) {
      draw.rect(P(cx - 20, cy + dy - 6), P(cx + 20, cy + dy + 6), fill: PURPLE, stroke: 0.8pt + black, radius: 0.03)
    }
  }

  // 右侧活性区（深紫色致密突起）
  for (xx, yy) in ((790, 270), (800, 370), (790, 470), (760, 570), (690, 650)) {
    draw.rect(P(xx - 26, yy - 14), P(xx + 14, yy + 14), fill: rgb("#6a2d84"), stroke: 1pt + black, radius: 0.06)
  }

  // 活性区括号与标签
  draw.line(P(845, 255), P(845, 520), stroke: 1.4pt + black)
  ARR(P(845, 255), P(810, 255), stroke: 1.2pt + black, scale: 0.45)
  ARR(P(845, 520), P(810, 520), stroke: 1.2pt + black, scale: 0.45)
  T(P(865, 390), [活性区], size: 10.5pt, anchor: "start")

  // 图例（左上）
  draw.circle(P(110, 80), radius: 0.10, fill: rgb("#3fa9d8"), stroke: 0.7pt + DBLUE)
  T(P(135, 70), [小分子神经递质], size: 8.5pt, anchor: "start")
  draw.rect(P(96, 143), P(124, 155), fill: PURPLE, stroke: 0.8pt + black, radius: 0.02)
  T(P(135, 151), [神经肽], size: 8.5pt, anchor: "start")

  T(P(560, 232), [储备池], size: 9pt)
  T(P(470, 715), [突触前末梢], size: 10.5pt)
})
