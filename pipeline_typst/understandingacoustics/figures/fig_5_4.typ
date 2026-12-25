// =====================================================================
// 图 5.4 —— 机械装置装配图（专利式线图，左：正视图；右：端视图）
// 原图：pipeline_typst/understandingacoustics/figures/fig_5_4.png（1120×515 px）
// 说明：复杂机械零件按原图布局以线框示意重绘，保留全部零件编号与引线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 1120
#let Hp = 515
#let Wc = 16
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "en")

#let ink = luma(25)
#let thin = 0.6pt + ink

// 引线与编号
#let label(x, y, s, dx: 0, dy: 0, anchor: "center") = {
  draw.content(P(x, y), text(size: 8pt, style: "italic")[#s], anchor: anchor)
  if dx != 0 or dy != 0 {
    draw.line(P(x, y), P(x + dx, y + dy), stroke: 0.4pt + ink)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // ==================== 左图：正视图 ====================
  // 顶部横梁（74）
  draw.rect(P(40, 52), P(562, 82), stroke: 0.9pt + ink, fill: white)
  draw.line(P(40, 60), P(562, 60), stroke: thin)
  draw.line(P(40, 74), P(562, 74), stroke: thin)
  // 横梁上的夹块
  for (bx, bw) in ((67, 16), (108, 12), (148, 14), (196, 14), (336, 14), (430, 12), (472, 14), (512, 16), (548, 14)) {
    draw.rect(P(bx, 44), P(bx + bw, 92), stroke: 0.7pt + ink, fill: white)
  }
  // 顶部中央支座（75）
  draw.rect(P(318, 46), P(362, 12), stroke: 0.9pt + ink, fill: white)
  draw.circle(P(340, 26), radius: 6 * u, stroke: 0.8pt + ink, fill: white)
  draw.line(P(326, 34), P(354, 34), stroke: thin)
  draw.rect(P(332, 4), P(348, 12), stroke: 0.8pt + ink, fill: white)
  label(390, 20, "75", dx: -28, dy: 16)
  label(388, 62, "74", dx: -26, dy: -12)

  // 左右立柱（端部夹持座）
  draw.rect(P(38, 104), P(96, 302), stroke: 0.9pt + ink, fill: white)
  draw.rect(P(490, 104), P(542, 302), stroke: 0.9pt + ink, fill: white)
  for (bx, by0, by1) in ((38, 122, 132), (38, 276, 286), (490, 122, 132), (490, 276, 286)) {
    draw.line(P(bx, by0), P(bx + 52, by0), stroke: thin)
    draw.line(P(bx, by1), P(bx + 52, by1), stroke: thin)
  }
  // 立柱内的虚线结构
  for (bx, by) in ((52, 130), (502, 130)) {
    draw.line(P(bx, by), P(bx, by + 160), stroke: (paint: ink, thickness: 0.5pt, dash: (3pt, 2pt)))
    draw.line(P(bx + 24, by), P(bx + 24, by + 160), stroke: (paint: ink, thickness: 0.5pt, dash: (3pt, 2pt)))
  }

  // 水平丝杠（上 72a、下 72f）
  draw.rect(P(80, 176), P(505, 190), stroke: 0.8pt + ink, fill: white)
  draw.rect(P(80, 230), P(505, 244), stroke: 0.8pt + ink, fill: white)
  // 丝杠两端轴承/卡箍
  for (bx, by) in ((88, 170), (176, 170), (456, 170), (486, 170), (88, 224), (176, 224), (456, 224), (486, 224)) {
    draw.rect(P(bx, by), P(bx + 16, by + 26), stroke: 0.8pt + ink, fill: white)
  }
  // 中央支架与棱镜组件
  draw.rect(P(238, 130), P(322, 262), stroke: 0.9pt + ink, fill: white)
  draw.line(P(238, 168), P(322, 168), stroke: thin)
  draw.line(P(238, 224), P(322, 224), stroke: thin)
  // 中央椭圆（镜面/透镜）
  draw.circle(P(280, 182), radius: 26 * u, stroke: 0.9pt + ink, fill: white)
  draw.circle(P(280, 212), radius: 22 * u, stroke: 0.9pt + ink, fill: white)
  draw.line(P(252, 182), P(308, 182), stroke: 0.5pt + ink)
  draw.line(P(256, 212), P(304, 212), stroke: 0.5pt + ink)
  draw.rect(P(254, 128), P(306, 142), stroke: thin, fill: white)
  draw.rect(P(254, 250), P(306, 264), stroke: thin, fill: white)

  // 中央下垂立轴（14, 16, 11, 13）
  draw.rect(P(282, 264), P(336, 476), stroke: 1pt + ink, fill: white)
  draw.line(P(282, 350), P(336, 350), stroke: thin)
  draw.line(P(282, 392), P(336, 392), stroke: thin)
  draw.line(P(282, 438), P(336, 438), stroke: thin)
  // 轴内部虚线剖面
  draw.line(P(292, 270), P(292, 470), stroke: (paint: ink, thickness: 0.5pt, dash: (3pt, 3pt)))
  draw.line(P(326, 270), P(326, 470), stroke: (paint: ink, thickness: 0.5pt, dash: (3pt, 3pt)))
  // 地面线（轴两侧）
  draw.line(P(170, 388), P(282, 388), stroke: 0.7pt + ink)
  draw.line(P(336, 388), P(440, 388), stroke: 0.7pt + ink)

  // 左图编号与引线
  label(18, 72, "3", dx: 22, dy: 16)
  label(566, 72, "3", dx: -22, dy: 16)
  label(586, 32, "5", dx: -20, dy: 16)
  label(586, 302, "5", dx: -20, dy: -18)
  label(185, 150, "41", dx: 24, dy: 14)
  label(188, 286, "72g", dx: 10, dy: -10)
  label(188, 348, "72f", dx: 10, dy: -8)
  label(370, 156, "40", dx: 26, dy: 10)
  label(372, 176, "37a", dx: 20, dy: 16)
  label(380, 224, "37b", dx: 22, dy: 6)
  label(372, 274, "37c", dx: 20, dy: -10)
  label(370, 306, "37d", dx: 24, dy: -14)
  label(244, 136, "37g", dx: 18, dy: 10)
  label(288, 148, "70", dx: 16, dy: 10)
  label(288, 336, "70", dx: 16, dy: 10)
  label(184, 142, "37h", dx: 10, dy: 10)
  label(120, 224, "35", dx: 26, dy: 12)
  label(100, 262, "32", dx: 26, dy: 8)
  label(225, 210, "37e", dx: 20, dy: 12)
  label(225, 240, "37f", dx: 20, dy: 12)
  label(300, 432, "16", dx: -20, dy: 12)
  label(350, 360, "14", dx: 16, dy: 10)
  label(350, 438, "11", dx: 16, dy: 10)
  label(350, 486, "13", dx: 16, dy: 12)
  label(446, 172, "72a", dx: 18, dy: 10)
  label(448, 256, "72c", dx: 18, dy: 14)

  // “FIG. 5” 图号（原图左下）
  draw.content(P(84, 430), text(size: 11pt, style: "italic")[Fig. 5], anchor: "center")

  // ==================== 右图：端视图 ====================
  let cx = 860
  // 外罩（拱形机架）
  draw.line(P(716, 476), P(716, 260), P(740, 210), P(800, 150), P(860, 110), P(930, 120), P(990, 180), P(1040, 250), P(1056, 476), stroke: 1pt + ink, close: true)
  draw.line(P(730, 476), P(730, 250), P(752, 205), P(805, 158), P(852, 132), P(914, 140), P(966, 192), P(1014, 250), P(1042, 476), stroke: thin)
  // 顶部安装耳（75）
  draw.line(P(850, 60), P(850, 104), P(872, 104), P(872, 60), P(860, 44), stroke: 0.9pt + ink, close: true)
  draw.circle(P(860, 68), radius: 8 * u, stroke: 0.8pt + ink, fill: white)
  draw.circle(P(860, 86), radius: 5 * u, stroke: 0.7pt + ink, fill: white)
  label(930, 62, "75", dx: -38, dy: 10)
  // 上部圆轮（74）
  draw.circle(P(860, 132), radius: 30 * u, stroke: 1pt + ink, fill: white)
  draw.circle(P(860, 132), radius: 20 * u, stroke: 0.6pt + ink, fill: none)
  label(940, 128, "74", dx: -48, dy: 8)
  // 大圆盘（41）
  draw.circle(P(860, 226), radius: 50 * u, stroke: 1.1pt + ink, fill: white)
  draw.circle(P(860, 226), radius: 38 * u, stroke: 0.8pt + ink, fill: none)
  draw.circle(P(860, 226), radius: 8 * u, stroke: 0.8pt + ink, fill: white)
  label(944, 178, "41", dx: -52, dy: 24)
  // 中部矩形机架与连杆
  draw.rect(P(778, 246), P(946, 400), stroke: 0.9pt + ink, fill: white)
  draw.rect(P(796, 268), P(928, 344), stroke: 0.8pt + ink, fill: white)
  draw.line(P(796, 306), P(928, 306), stroke: thin)
  // 中央竖向主轴（16）
  draw.rect(P(838, 330), P(882, 476), stroke: 1pt + ink, fill: white)
  draw.line(P(848, 340), P(848, 470), stroke: thin)
  draw.line(P(872, 340), P(872, 470), stroke: thin)
  // 四组曲柄臂（37a–37d）与轮盘
  for (px, py, rr) in ((748, 330, 28), (882, 330, 28), (738, 416, 30), (872, 416, 30)) {
    draw.circle(P(px, py), radius: rr * u, stroke: 0.9pt + ink, fill: white)
    draw.circle(P(px, py), radius: 7 * u, stroke: 0.8pt + ink, fill: white)
    draw.line(P(px, py), P(px + rr * 1.15, py - rr * 0.55), stroke: 1.6pt + ink)
  }
  // 上下横连杆（20）
  draw.line(P(756, 306), P(906, 306), stroke: 1.8pt + ink)
  draw.line(P(744, 396), P(902, 396), stroke: 1.8pt + ink)
  label(808, 322, "20", dx: -10, dy: 12)
  label(808, 408, "20", dx: -10, dy: 14)
  // 右图编号
  label(700, 190, "37a", dx: 26, dy: 24)
  label(704, 240, "32", dx: 30, dy: 14)
  label(760, 262, "32", dx: 12, dy: -8)
  label(1030, 218, "26", dx: -40, dy: 22)
  label(1038, 256, "37b", dx: -30, dy: 6)
  label(1084, 294, "35", dx: -30, dy: 8)
  label(1032, 412, "37d", dx: -36, dy: 12)
  label(780, 452, "37c", dx: 22, dy: 16)
  label(912, 470, "16", dx: -16, dy: 10)
})
