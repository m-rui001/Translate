// 图 6.13 任务映射/调度（绿色、黄色、蓝色条块）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 258 / 703, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(703, 258, wcm: 14)
  bg()
  // 顶部刻度与竖虚线
  for i in range(1, 9) {
    let x = 70 + i * 75
    ln(x, 20, x, 200, lw: 0.5, dash: (2pt, 3pt))
    txt(x, 14, str(i), px: 18)
  }
  // 四条横向线
  let ys = (50, 95, 140, 185)
  for y in ys { ln(30, y, 690, y, lw: 0.8) }
  // 绿色长条
  rect(60, 82, 180, 95, fill: rgb("#2ca02c"), stroke: ink, lw: 0.7)
  rect(260, 82, 380, 95, fill: rgb("#2ca02c"), stroke: ink, lw: 0.7)
  rect(470, 82, 560, 95, fill: rgb("#2ca02c"), stroke: ink, lw: 0.7)
  // 黄色块
  rect(100, 32, 130, 48, fill: rgb("#f2e21a"), stroke: ink, lw: 0.7)
  rect(230, 32, 265, 48, fill: rgb("#f2e21a"), stroke: ink, lw: 0.7)
  rect(350, 32, 390, 48, fill: rgb("#f2e21a"), stroke: ink, lw: 0.7)
  rect(450, 32, 495, 48, fill: rgb("#f2e21a"), stroke: ink, lw: 0.7)
  rect(560, 32, 600, 48, fill: rgb("#f2e21a"), stroke: ink, lw: 0.7)
  rect(640, 32, 675, 48, fill: rgb("#f2e21a"), stroke: ink, lw: 0.7)
  // 蓝色块
  rect(180, 128, 240, 142, fill: rgb("#7fb3d5"), stroke: ink, lw: 0.7)
  rect(300, 128, 360, 142, fill: rgb("#7fb3d5"), stroke: ink, lw: 0.7)
  rect(430, 128, 490, 142, fill: rgb("#7fb3d5"), stroke: ink, lw: 0.7)
  // 箭头
  for x in (80, 210, 340, 460, 580) {
    arr(x, 65, x, 78, lw: 0.7, scale: 0.25)
  }
  // 时间轴
  arr(30, 220, 690, 220, lw: 0.9, scale: 0.35)
  txt(700, 220, $t$, px: 19, style: "italic")
  for i in range(1, 10) {
    let x = 40 + i * 75
    ln(x, 216, x, 224, lw: 0.6)
    txt(x, 240, str(i), px: 16)
  }
})
