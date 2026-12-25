// =====================================================================
// 图 8.46 —— 换能器/声管装置的轴向剖面装配图（无文字标注）
// 原图：pipeline_typst/understandingacoustics/figures/fig_8_46.png（1118×294 px）
// 说明：按原图外轮廓与装配关系用矢量线框示意重绘（左右两半为同轴结构）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 1118
#let Hp = 294
#let Wc = 15
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")

#let ink = luma(35)
#let thin = 0.6pt + ink
#let mid = 0.9pt + ink

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 中心轴线
  draw.line(P(10, 147), P(1108, 147), stroke: (paint: luma(150), thickness: 0.5pt, dash: (8pt, 4pt, 1.5pt, 4pt)))

  // ============ 左端：圆筒形头腔与内部机构 ============
  // 外壳圆筒（左端圆弧封头 + 上下平壁）
  draw.line(P(48, 32), P(360, 32), stroke: mid)
  draw.line(P(48, 262), P(360, 262), stroke: mid)
  draw.line(P(48, 32), P(20, 76), P(20, 218), P(48, 262), stroke: mid)
  draw.line(P(42, 40), P(28, 78), P(28, 216), P(42, 254), stroke: thin)
  // 左端盖板/法兰（上下厚条）
  draw.line(P(290, 8), P(420, 8), stroke: mid)
  draw.line(P(290, 286), P(420, 286), stroke: mid)
  draw.line(P(290, 8), P(290, 96), stroke: mid)
  draw.line(P(420, 8), P(420, 96), stroke: mid)
  draw.line(P(290, 286), P(290, 198), stroke: mid)
  draw.line(P(420, 286), P(420, 198), stroke: mid)
  // 腔体内上下隔板
  draw.line(P(150, 96), P(360, 96), stroke: mid)
  draw.line(P(150, 198), P(360, 198), stroke: mid)
  draw.line(P(92, 66), P(92, 96), stroke: mid)
  draw.line(P(92, 198), P(92, 228), stroke: mid)
  // 左侧多层圆盘/线圈组件（阶梯轮廓）
  draw.line(P(40, 110), P(76, 110), P(76, 96), P(110, 96), P(110, 116), P(150, 116), stroke: mid)
  draw.line(P(40, 184), P(76, 184), P(76, 198), P(110, 198), P(110, 178), P(150, 178), stroke: mid)
  // 线圈（中部弹簧折线）
  for (y0, y1) in ((120, 140), (154, 174)) {
    draw.rect(P(70, y0), P(130, y1), stroke: thin)
    for k in range(0, 8) {
      let yy = y0 + k * (y1 - y0) / 8
      draw.line(P(74, yy), P(126, yy + 2), stroke: 0.4pt + ink)
    }
    draw.line(P(130, (y0 + y1) / 2), P(210, (y0 + y1) / 2), stroke: mid)
  }
  // 内部斜撑杆
  draw.line(P(150, 112), P(238, 78), stroke: mid)
  draw.line(P(150, 182), P(238, 216), stroke: mid)
  draw.line(P(140, 126), P(230, 96), stroke: thin)
  draw.line(P(140, 168), P(230, 198), stroke: thin)
  // 中部垂直支柱与方柱
  draw.line(P(238, 78), P(238, 216), stroke: mid)
  draw.rect(P(246, 100), P(282, 194), stroke: mid, fill: white)
  draw.line(P(264, 100), P(264, 194), stroke: thin)
  // 左腔右侧收缩锥段
  draw.line(P(300, 96), P(430, 110), P(430, 32), stroke: mid)
  draw.line(P(300, 198), P(430, 184), P(430, 262), stroke: mid)
  // 上部凸台与螺栓
  draw.rect(P(300, 4), P(360, 32), stroke: mid, fill: white)
  draw.rect(P(360, 10), P(420, 32), stroke: mid, fill: white)
  draw.rect(P(368, 250), P(404, 286), stroke: mid, fill: white)
  // 左侧小凸台
  draw.rect(P(56, 4), P(84, 30), stroke: mid, fill: white)
  draw.rect(P(250, 6), P(282, 30), stroke: mid, fill: white)
  // 法兰上的紧固件（小圆圈）
  for bx in (300, 330, 380, 410) {
    draw.circle(P(bx, 22), radius: 4.5 * u, stroke: 0.7pt + ink, fill: white)
    draw.circle(P(bx, 272), radius: 4.5 * u, stroke: 0.7pt + ink, fill: white)
  }

  // ============ 中央细长管 ============
  draw.line(P(430, 110), P(500, 120), P(770, 120), P(850, 110), stroke: mid)
  draw.line(P(430, 184), P(500, 174), P(770, 174), P(850, 184), stroke: mid)

  // ============ 右端：扩张段与端盖组件 ============
  // 扩张锥段
  draw.line(P(850, 110), P(920, 60), P(1000, 60), stroke: mid)
  draw.line(P(850, 184), P(920, 234), P(1000, 234), stroke: mid)
  // 右腔上下台阶
  draw.line(P(920, 60), P(920, 24), P(1000, 24), P(1000, 60), stroke: mid)
  draw.line(P(920, 234), P(920, 270), P(1000, 270), P(1000, 234), stroke: mid)
  // 上部凸块
  draw.rect(P(900, 8), P(950, 24), stroke: mid, fill: white)
  draw.rect(P(900, 270), P(950, 286), stroke: mid, fill: white)
  draw.rect(P(922, 34), P(960, 60), stroke: mid, fill: white)
  draw.rect(P(922, 234), P(960, 260), stroke: mid, fill: white)
  // 右侧法兰盘（多层竖直）
  draw.line(P(1000, 24), P(1000, 270), stroke: mid)
  for x in (1016, 1036, 1056, 1076) {
    draw.line(P(x, 16), P(x, 278), stroke: mid)
    draw.line(P(x + 8, 20), P(x + 8, 274), stroke: thin)
  }
  // 右端凸起法兰（大）
  draw.rect(P(1036, 2), P(1080, 20), stroke: mid, fill: white)
  draw.rect(P(1036, 274), P(1080, 292), stroke: mid, fill: white)
  // 右端半圆封头
  draw.line(P(1076, 24), P(1104, 70), P(1104, 224), P(1076, 270), stroke: mid)
  draw.line(P(1076, 34), P(1096, 76), P(1096, 218), P(1076, 260), stroke: thin)
  // 紧固件小圆
  for bx in (926, 958, 992) {
    draw.circle(P(bx, 44), radius: 4 * u, stroke: 0.7pt + ink, fill: white)
    draw.circle(P(bx, 250), radius: 4 * u, stroke: 0.7pt + ink, fill: white)
  }
  // 右腔内部竖隔板
  draw.line(P(1000, 60), P(1016, 60), P(1016, 234), P(1000, 234), stroke: thin)
  draw.line(P(882, 142), P(882, 152), stroke: thin)
})
