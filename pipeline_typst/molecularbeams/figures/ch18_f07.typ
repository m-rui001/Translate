// 图 18.7　延迟线阳极上的多击图样与双脉冲分析（Multi-Hit pattern on detector）
// 左侧：探测器圆形屏上 7 个命中点及其 x/y 投影；右侧：双脉冲波形拟合与 2D 分布插图。
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1370
#let H = 473
#let w-cm = 14
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 5.2pt)
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ink = rgb("#111111")
  let teal = rgb("#3bbfa0")
  // 标题条
  draw.rect(P(5, 8), P(300, 48), fill: teal, stroke: none)
  draw.content(P(152, 28), text(size: 9.8pt, weight: "bold")[探测器上的多击图样])
  draw.content(P(720, 28), text(size: 9.8pt, weight: "bold")[双脉冲分析])

  // 圆形探测器屏
  draw.circle(P(277, 188), radius: 128 * u, stroke: 1.0pt + rgb("#888888"), fill: none)
  // 命中点（蓝/黄/红同心圆）
  let hit(x, y, r1: 8, r2: 14) = {
    draw.circle(P(x, y), radius: r2 * u, fill: rgb("#ffd400"), stroke: 2pt + rgb("#2f6fd0"))
    draw.circle(P(x, y), radius: r1 * u, fill: rgb("#2f6fd0"), stroke: none)
  }
  hit(252, 148, r1: 7, r2: 12)
  hit(352, 158, r1: 6, r2: 11)
  hit(290, 182, r1: 9, r2: 15)
  hit(326, 212, r1: 12, r2: 17)
  hit(232, 240, r1: 6, r2: 10)
  hit(350, 246, r1: 6, r2: 11)
  hit(292, 268, r1: 5, r2: 9)
  // 坐标轴标记 x, y
  draw.rect(P(44, 368), P(72, 398), fill: teal, stroke: none)
  draw.content(P(58, 383), text(size: 9.1pt, weight: "bold")[x])
  draw.rect(P(525, 38), P(553, 68), fill: teal, stroke: none)
  draw.content(P(539, 53), text(size: 9.1pt, weight: "bold")[y])
  // x 投影（下方基线 + 多峰曲线）
  draw.line(P(70, 405), P(385, 405), stroke: 1.4pt + ink)
  let xp = ((175, 405), (185, 395), (195, 382), (208, 360), (220, 300), (233, 255), (243, 330), (252, 372), (262, 376), (272, 380), (282, 368), (290, 355), (298, 250), (306, 300), (316, 360), (325, 378), (336, 360), (346, 348), (356, 375), (370, 400), (380, 405))
  draw.line(..xp.map(p => P(p.at(0), p.at(1))), stroke: 1.5pt + ink)
  // y 投影（右侧竖基线 + 峰曲线）
  draw.line(P(515, 55), P(515, 355), stroke: 1.4pt + ink)
  let yp = ((515, 105), (530, 112), (540, 130), (548, 175), (553, 185), (560, 150), (566, 140), (570, 168), (575, 195), (581, 185), (586, 165), (590, 160), (596, 185), (601, 175), (607, 145), (612, 160), (640, 170), (640, 345), (515, 345), (515, 300), (540, 290), (552, 250), (560, 160), (566, 178), (580, 205), (588, 175), (600, 190), (640, 205))
  draw.line(..yp.map(p => P(p.at(0), p.at(1))), stroke: 1.5pt + ink)
  // 竖轴顶部三角与 t0=0 标注
  draw.line(P(515, 55), P(507, 72), P(523, 72), stroke: 1.2pt + ink, close: true, fill: white)
  draw.content(P(495, 95), text(size: 5.9pt, rotate(90deg, reflow: true)[$t_0=0$]))
  draw.content(P(78, 390), text(size: 6.5pt)[$t_0=0$])
  // 底部说明框
  draw.rect(P(420, 372), P(650, 432), fill: teal, stroke: none)
  draw.content(P(535, 393), text(size: 9.1pt, weight: "bold")[信号投影])
  draw.content(P(535, 415), text(size: 9.1pt, weight: "bold")[延迟线阳极上])

  // 右侧：双脉冲波形（两个凹陷），绿色拟合线
  let wave = ((660, 175), (720, 170), (735, 140), (748, 185), (760, 230), (775, 250), (790, 225), (805, 195), (845, 160), (880, 148), (920, 140), (950, 152), (985, 155), (1010, 135), (1020, 150), (1035, 165), (1050, 170), (1065, 160), (1085, 148), (1110, 142), (1140, 138), (1165, 145), (1180, 160), (1190, 135), (1205, 120), (1230, 128), (1245, 115), (1260, 130), (1275, 100), (1290, 130), (1300, 190), (1310, 120), (1320, 80), (1330, 110), (1345, 95), (1360, 120))
  draw.line(..wave.map(p => P(p.at(0), p.at(1))), stroke: 1.4pt + ink)
  // 绿色拟合斜线（四个峰侧）
  draw.line(P(745, 78), P(780, 255), stroke: 1.8pt + rgb("#109020"))
  draw.line(P(838, 100), P(868, 245), stroke: 1.8pt + rgb("#109020"))
  draw.line(P(1300, 5), P(1308, 200), stroke: 1.8pt + rgb("#109020"))
  draw.line(P(1352, 5), P(1345, 230), stroke: 1.8pt + rgb("#109020"))
  // 红点（FWHM 半高点）
  for (x, y) in ((765, 192), (855, 190), (1306, 105), (1348, 115)) {
    draw.circle(P(x, y), radius: 7 * u, fill: rgb("#d02020"), stroke: none)
  }
  // 插图：Peakbreite vs Pulshoehe 2D 分布
  draw.rect(P(1015, 195), P(1165, 305), stroke: 1pt + ink, fill: white)
  draw.line(P(1025, 280), P(1160, 280), stroke: 1pt + ink)
  draw.line(P(1025, 200), P(1025, 280), stroke: 1pt + ink)
  // 点云（蓝色斜带）
  for k in range(0, 90) {
    let f = k / 90
    let px = 1085 + 14 * f + 4 * calc.sin(k * 2.3)
    let py = 205 + 68 * f + 6 * calc.sin(k * 1.7 + 0.4)
    draw.circle(P(px, py), radius: 1.8 * u, fill: rgb("#2f6fd0"), stroke: none)
  }
  draw.content(P(1120, 188), text(size: 5.2pt)[FWHM = 350 ps])
  draw.line(P(1045, 250), P(1140, 250), stroke: 2.0pt + rgb("#d02020"))
  draw.content(P(1058, 320), text(size: 5.2pt)[峰宽（ns）])
  draw.content(P(975, 250), text(size: 5.2pt, rotate(-90deg, reflow: true)[脉冲高度]))
  // 说明文字
  draw.content(P(790, 355), text(size: 5.9pt)[简单情形：])
  draw.content(P(790, 375), text(size: 5.9pt)[- 可见 2 个极大值])
  draw.content(P(790, 395), text(size: 5.9pt)[- 无中心位置])
  draw.content(P(1150, 355), text(size: 5.9pt)[复杂情形：])
  draw.content(P(1150, 375), text(size: 5.9pt)[- 仅可见 1 个峰])
  draw.content(P(1150, 395), text(size: 5.9pt)[- 但：])
  draw.content(P(1150, 415), text(size: 5.9pt)[- 脉冲的半高全宽和形状])
  draw.content(P(1150, 435), text(size: 5.9pt)[与标准形式不同])
  draw.content(P(1150, 455), text(size: 5.9pt, fill: rgb("#d02020"))[⇒ 仍待校正])
})
