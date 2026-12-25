// =====================================================================
// 图 6.17 —— 电容传声器实物照片（左）与剖面结构图（右）
// 原图：pipeline_typst/understandingacoustics/figures/fig_6_17.png（1026×426 px）
// 左半为照片，用灰阶矢量渐变示意近似；右半为线框剖面，保留全部标注。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 1026
#let Hp = 426
#let Wc = 15
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.6pt, lang: "en")

#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // ============== 左侧：实物照片（灰阶示意） ==============
  // 背景暗色渐变（用多条水平灰带近似）
  for i in range(0, 30) {
    let y0 = i * 14
    let g = int(55 + i * 1.2)
    draw.rect(P(0, y0), P(400, y0 + 14), fill: rgb(g, g, g), stroke: none)
  }
  // 圆柱形金属外壳（浅灰渐变）
  for i in range(0, 26) {
    let x0 = 60 + i * 11
    let g = int(80 + 120 * calc.sin(calc.pi * i / 25))
    draw.rect(P(x0, 55), P(x0 + 11, 350), fill: rgb(g, g, g), stroke: none)
  }
  // 顶部金属圆盘
  draw.line(P(60, 55), P(345, 55), stroke: 0.6pt + luma(40))
  draw.line(P(60, 350), P(345, 350), stroke: 0.6pt + luma(40))
  for i in range(0, 12) {
    let y = 70 + i * 22
    draw.line(P(70, y), P(340, y), stroke: 0.4pt + luma(150))
  }
  // 中心网格（交叉网）
  for i in range(0, 11) {
    draw.line(P(115 + i * 16, 140), P(115 + i * 16, 290), stroke: 0.4pt + luma(45))
    draw.line(P(105, 150 + i * 13), P(290, 150 + i * 13), stroke: 0.4pt + luma(45))
  }
  draw.rect(P(105, 140), P(290, 290), stroke: 0.7pt + luma(40), fill: none)
  // 环形压圈
  draw.line(P(70, 368), P(340, 368), stroke: 0.8pt + luma(170))

  // ============== 右侧：剖面结构图 ==============
  // 标注文字（左侧引线列）
  let labels = (
    (60, "织物层", 60, 650),
    (104, "环", 102, 650),
    (148, "垫隔圈", 146, 650),
    (194, "背极板", 192, 650),
    (240, "集成电路（FET）", 238, 650),
    (286, "印制电路", 284, 650),
    (310, "板", 308, 650),
  )
  for (ty, s, ty2, lx) in labels {
    draw.content(P(430, ty), text(size: 8pt)[#s], anchor: "west")
    draw.line(P(425, ty), P(lx - 5, ty + 0), stroke: 0.5pt + ink)
  }

  // 剖面主体：外壳（U 形剖面）
  draw.line(P(680, 40), P(680, 360), P(860, 360), P(860, 40), stroke: 1.0pt + ink)
  draw.line(P(694, 52), P(694, 300), P(846, 300), P(846, 52), stroke: 0.8pt + ink)
  // 内部层叠结构（从上到下）
  draw.rect(P(700, 58), P(840, 82), stroke: 0.8pt + ink, fill: luma(235))    // Cloth
  draw.rect(P(700, 86), P(840, 112), stroke: 0.8pt + ink, fill: luma(215))   // Ring
  draw.rect(P(700, 116), P(840, 168), stroke: 0.8pt + ink, fill: luma(120))  // Spacer
  // Backplate（带小孔）
  draw.rect(P(700, 172), P(840, 196), stroke: 0.8pt + ink, fill: luma(235))
  for i in range(0, 7) {
    draw.line(P(708 + i * 19, 174), P(708 + i * 19, 194), stroke: 0.5pt + ink)
  }
  // IC (FET) 小方块
  draw.rect(P(716, 214), P(748, 246), stroke: 0.8pt + ink, fill: luma(200))
  draw.line(P(700, 204), P(840, 204), stroke: 0.7pt + ink)
  // Printed circuit board
  draw.rect(P(694, 272), P(846, 298), stroke: 0.8pt + ink, fill: luma(190))
  // 底部引线
  draw.line(P(720, 300), P(720, 340), stroke: 0.7pt + ink)
  draw.line(P(820, 300), P(820, 340), stroke: 0.7pt + ink)
  // 剖面线（侧壁）
  for i in range(0, 20) {
    let y = 50 + i * 14
    draw.line(P(680, y), P(694, y + 10), stroke: 0.4pt + ink)
    draw.line(P(846, y), P(860, y + 10), stroke: 0.4pt + ink)
  }
  // 底部剖面线
  for i in range(0, 24) {
    let x = 688 + i * 8
    draw.line(P(x, 360), P(x + 14, 348), stroke: 0.35pt + luma(120))
    draw.line(P(x, 348), P(x + 14, 336), stroke: 0.35pt + luma(120))
  }

  // 右缘被裁切的两处标注（原图仅露出首字母）
  draw.line(P(880, 120), P(1016, 120), stroke: 0.5pt + ink)
  draw.content(P(1020, 120), text(size: 8pt)[D], anchor: "west")
  draw.line(P(880, 240), P(1016, 240), stroke: 0.5pt + ink)
  draw.content(P(1020, 240), text(size: 8pt)[H], anchor: "west")
})
