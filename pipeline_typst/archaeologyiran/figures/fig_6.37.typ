// =====================================================================
// 图 6.37 —— 彩陶器形与纹样（A–N，半剖复原图）
// 原图：figures/fig_6.37.jpg（525×757）
// 说明：上方为一件大口径器物的弧形纹带复原；A–N 为各陶器半剖复原
//       （左半示纹样、右半示器壁剖面），纹样含横带、圆点、三角、拱形
//       与网格；底部中央附 0–5 cm 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 525
#let H = 757
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.5pt, lang: "zh", region: "cn")

#let ink = rgb("#151515")
#let ln = (paint: ink, thickness: 0.7pt)
#let ln2 = (paint: ink, thickness: 0.45pt)
#let lbl(x, y, s, sz: 7.5pt) = draw.content(P(x, y), text(size: sz)[#s], anchor: "center")

// 半剖复原图通用绘制：左半有纹样/轮廓，右半为黑色器壁剖面线
// pts 给出外轮廓（左上口沿、左下底、中轴底、中轴口沿），right-wall 给出右半壁厚
#let profile(pts, wallw: 6) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: ln)
}

// 拱形纹（倒 U 形），位于 [x0,x1]×[ytop,ybot]
#let arches(x0, x1, ytop, ybot, n: 3, thick: 1.6) = {
  for k in range(n) {
    let xa = x0 + (x1 - x0) * k / n
    let xm = xa + (x1 - x0) / (2 * n)
    let xb = xa + (x1 - x0) / n
    // 用折线近似半圆拱
    let pts = ()
    for j in range(9) {
      let a = (180 - j * 180 / 8) * 1deg
      pts.push(P(xm + (xb - xa) / 2 * calc.cos(a), ybot + (ytop - ybot) * calc.sin(a)))
    }
    draw.line(..pts, stroke: (paint: ink, thickness: thick * 1pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶部：弧形纹带复原 =================
  // 同心弧带（半径 210 与 185，圆心在 (320, 330)）
  for (r, w) in ((210, 3), (196, 2), (182, 4), (166, 2.4)) {
    let pts = ()
    for j in range(27) {
      let a = (190 - j * 3.6) * 1deg
      pts.push(P(320 + r * calc.cos(a), 330 + r * calc.sin(a)))
    }
    draw.line(..pts, stroke: (paint: ink, thickness: w * 1pt))
  }
  // 弧带间的小矩形纹（沿弧分布）
  for k in range(9) {
    let a = (192 - k * 9.5) * 1deg
    let cx = 320 + 188 * calc.cos(a)
    let cy = 330 + 188 * calc.sin(a)
    // 小方格（按切向旋转近似为斜矩形）
    let tx = -calc.sin(a)
    let ty = calc.cos(a)
    let nx = calc.cos(a)
    let ny = calc.sin(a)
    let sq = ()
    for (u1, v1) in ((-10, -5), (10, -5), (10, 5), (-10, 5)) {
      sq.push(P(cx + u1 * tx - v1 * nx, cy + u1 * ty - v1 * ny))
    }
    draw.line(..sq, close: true, fill: white, stroke: ink)
  }

  // ================= 上层：A、B、F =================
  // A：敞口杯，口沿黑带 + 横纹 + 三角
  draw.line(P(48, 160), P(148, 158), P(150, 170), P(128, 196), P(112, 220), P(104, 236),
    P(86, 240), P(70, 232), P(64, 210), P(54, 190), close: true, stroke: ln)
  draw.line(P(148, 158), P(156, 220), P(120, 244), stroke: ln)
  draw.rect(P(60, 160), P(142, 170), fill: ink, stroke: none)
  for k in range(3) { draw.line(P(66, 178 + k * 9), P(140, 176 + k * 9), stroke: ln2) }
  for k in range(4) { draw.line(P(84 + k * 8, 184), P(90 + k * 8, 198), P(84 + k * 8, 198), close: true, fill: ink, stroke: none) }
  lbl(105, 254, "A")
  // B：深腹杯，口沿黑带 + 竖条 + 窗口
  draw.line(P(196, 160), P(296, 158), P(298, 170), P(280, 204), P(262, 238), P(240, 244),
    P(214, 244), P(200, 228), P(194, 196), close: true, stroke: ln)
  draw.line(P(296, 158), P(306, 222), P(264, 250), stroke: ln)
  draw.rect(P(206, 160), P(286, 170), fill: ink, stroke: none)
  for k in range(4) {
    draw.line(P(214 + k * 18, 176), P(214 + k * 18, 196), stroke: ln2)
    draw.line(P(228 + k * 18, 176), P(228 + k * 18, 196), stroke: ln2)
  }
  draw.rect(P(210, 188), P(286, 202), fill: ink, stroke: none)
  lbl(246, 256, "B")
  // F：小残片（黑三角/菱形）
  draw.line(P(350, 178), P(356, 164), P(364, 166), P(362, 194), P(354, 200), close: true, stroke: ln)
  draw.line(P(372, 166), P(444, 156), P(456, 176), P(436, 192), P(378, 196), close: true,
    fill: ink, stroke: ln)
  draw.line(P(392, 168), P(416, 184), stroke: rgb("#ffffff"), thickness: 2pt)
  draw.line(P(424, 162), P(444, 180), stroke: rgb("#ffffff"), thickness: 2pt)
  draw.line(P(380, 178), P(430, 176), stroke: rgb("#ffffff"), thickness: 2pt)
  lbl(406, 208, "F")

  // ================= 第二层：C（宽口鼓腹碗，点带+倒三角） =================
  draw.line(P(150, 238), P(350, 234), P(352, 248), P(336, 278), P(322, 314), P(304, 338),
    P(250, 344), P(196, 336), P(172, 310), P(160, 276), close: true, stroke: ln)
  draw.line(P(350, 234), P(358, 300), P(320, 342), stroke: ln)
  // 三行圆点带
  for r in range(2) {
    for k in range(7) { draw.circle(P(172 + k * 24, 256 + r * 18), radius: 6 * u, fill: white, stroke: ln) }
  }
  // 中间黑带（含倒三角）
  draw.rect(P(164, 282), P(342, 296), fill: ink, stroke: none)
  for k in range(4) {
    draw.line(P(186 + k * 36, 296), P(204 + k * 36, 296), P(195 + k * 36, 314), close: true, fill: ink, stroke: none)
  }
  // 底行圆点
  for k in range(6) { draw.circle(P(182 + k * 24, 324), radius: 6 * u, fill: white, stroke: ln) }
  lbl(196, 352, "C")

  // ================= D、I、G、H 小残片 =================
  // D：三角形小件带弧线
  draw.line(P(366, 252), P(374, 240), P(382, 252), P(378, 290), P(368, 286), close: true, stroke: ln)
  draw.line(P(386, 246), P(420, 244), P(424, 258), P(408, 272), P(388, 270), close: true, stroke: ln)
  draw.line(P(392, 254), P(412, 262), stroke: ln2)
  lbl(402, 300, "D")
  // I：小尖角片
  draw.line(P(368, 284), P(374, 272), P(380, 286), P(376, 320), P(368, 318), close: true,
    fill: ink, stroke: ln)
  draw.line(P(388, 282), P(406, 280), P(410, 298), P(392, 306), close: true, stroke: ln)
  lbl(392, 322, "I")
  // E：小杯+小弧
  draw.line(P(146, 296), P(182, 294), P(180, 304), P(168, 320), P(150, 318), close: true, stroke: ln)
  draw.line(P(182, 294), P(188, 310), P(166, 324), stroke: ln)
  draw.rect(P(152, 298), P(176, 304), fill: ink, stroke: none)
  lbl(140, 332, "E")
  // 小弧片（E 右）
  draw.line(P(196, 304), P(216, 296), P(242, 298), P(252, 312), P(240, 322), P(214, 326),
    P(198, 320), close: true, stroke: ln)
  draw.line(P(204, 310), P(228, 304), P(244, 314), stroke: ln2)
  // G：小三角（竖条）
  draw.line(P(270, 288), P(302, 288), P(298, 332), P(282, 336), close: true, stroke: ln)
  for k in range(4) { draw.line(P(278 + k * 5, 294), P(280 + k * 5, 330), stroke: ln2) }
  lbl(288, 348, "G")
  // H：菱形小片
  draw.line(P(392, 300), P(412, 294), P(432, 306), P(434, 328), P(414, 338), P(394, 326), close: true, stroke: ln)
  for k in range(3) { draw.line(P(402 + k * 8, 304), P(408 + k * 8, 330), stroke: ln2) }
  lbl(414, 350, "H")

  // ================= 下层：J 大碗、K 深桶 =================
  // J：宽口大碗，口沿黑带+横条+小网格，右半剖面黑条
  draw.line(P(10, 370), P(270, 368), P(272, 390), P(250, 420), P(222, 470), P(190, 530),
    P(150, 566), P(100, 574), P(56, 558), P(28, 510), P(14, 440), close: true, stroke: ln)
  // 右半剖面壁厚
  draw.line(P(270, 368), P(274, 398), P(250, 456), P(210, 524), P(160, 572), stroke: (paint: ink, thickness: 2.6pt))
  // 黑色口沿带
  draw.rect(P(10, 396), P(272, 418), fill: ink, stroke: none)
  // 小方格带
  for k in range(6) {
    draw.rect(P(24 + k * 40, 370), P(50 + k * 40, 394), fill: none, stroke: ln2)
    for j in range(2) { draw.line(P(34 + k * 40 + j * 10, 372), P(34 + k * 40 + j * 10, 392), stroke: ln2) }
  }
  // 中轴虚线
  draw.line(P(150, 372), P(150, 560), stroke: (paint: ink, thickness: 0.4pt, dash: (4pt, 3pt)))
  lbl(150, 586, "J")

  // K：深桶，口沿黑带，拱形纹 + 网格 + 黑块
  draw.line(P(280, 376), P(500, 366), P(508, 402), P(510, 470), P(490, 540), P(450, 584),
    P(400, 600), P(348, 594), P(308, 560), P(288, 500), P(282, 430), close: true, stroke: ln)
  draw.line(P(500, 366), P(508, 394), stroke: (paint: ink, thickness: 3pt))
  draw.line(P(282, 430), P(290, 506), P(314, 566), P(360, 598), stroke: (paint: ink, thickness: 0.4pt, dash: (4pt, 3pt)))
  // 口沿黑带
  draw.rect(P(282, 376), P(500, 392), fill: ink, stroke: none)
  // 左侧拱形纹
  arches(290, 344, 402, 452, n: 2, thick: 1.8)
  // 中上部网格/黑块
  draw.rect(P(350, 396), P(382, 444), fill: ink, stroke: none)
  for k in range(3) {
    draw.line(P(346 + k * 8, 400), P(350 + k * 8, 440), stroke: rgb("#ffffff"), thickness: 1pt)
    draw.line(P(380 + k * 6, 400), P(384 + k * 6, 440), stroke: rgb("#ffffff"), thickness: 1pt)
  }
  // 大拱形纹（两道）
  arches(388, 470, 416, 468, n: 2, thick: 2.2)
  draw.line(P(350, 452), P(452, 448), stroke: (paint: ink, thickness: 2pt))
  // 中轴虚线
  draw.line(P(392, 372), P(390, 596), stroke: (paint: ink, thickness: 0.5pt, dash: (4pt, 3pt)))
  lbl(430, 596, "K")

  // ================= 下层：L、M、N =================
  // L：小杯+小弧
  draw.line(P(100, 592), P(138, 590), P(138, 604), P(126, 630), P(108, 634), P(98, 618), close: true, stroke: ln)
  draw.rect(P(106, 594), P(132, 602), fill: ink, stroke: none)
  for k in range(3) { draw.line(P(108 + k * 8, 612), P(108 + k * 8, 626), stroke: ln2) }
  draw.line(P(146, 606), P(166, 598), P(186, 606), P(192, 626), P(170, 636), P(148, 628), close: true, stroke: ln)
  draw.line(P(152, 612), P(180, 618), stroke: ln2)
  lbl(150, 644, "L")

  // M：折腹碗
  draw.line(P(20, 650), P(172, 646), P(176, 660), P(160, 688), P(140, 714), P(90, 720),
    P(46, 710), P(28, 684), close: true, stroke: ln)
  draw.line(P(172, 646), P(178, 690), P(142, 722), stroke: ln)
  draw.rect(P(28, 652), P(170, 664), fill: ink, stroke: none)
  for k in range(5) { draw.rect(P(40 + k * 26, 668), P(56 + k * 26, 682), fill: ink, stroke: none) }
  draw.line(P(34, 690), P(166, 686), stroke: ln2)
  // 右上黑弧口沿片
  draw.line(P(196, 656), P(232, 646), P(260, 648), P(266, 660), P(240, 668), P(204, 668), close: true,
    fill: ink, stroke: ln)
  lbl(120, 736, "M")

  // N：宽口深碗，口沿黑带+拱形纹带
  draw.line(P(298, 606), P(492, 600), P(506, 630), P(506, 690), P(490, 724), P(456, 744),
    P(392, 750), P(336, 740), P(304, 712), P(292, 664), close: true, stroke: ln)
  draw.line(P(492, 600), P(506, 630), stroke: (paint: ink, thickness: 2.6pt))
  draw.rect(P(296, 618), P(494, 634), fill: ink, stroke: none)
  // 拱形纹带
  for k in range(4) {
    let xa = 310 + k * 44
    draw.line(P(xa, 664), P(xa, 648), P(xa + 10, 640), P(xa + 28, 640), P(xa + 36, 648),
      P(xa + 36, 664), stroke: (paint: ink, thickness: 2pt))
    draw.line(P(xa + 8, 664), P(xa + 8, 652), P(xa + 16, 646), P(xa + 24, 652), P(xa + 24, 664), stroke: ln2)
  }
  draw.line(P(300, 672), P(498, 668), stroke: (paint: ink, thickness: 2pt))
  // 中轴与底部黑带
  draw.line(P(396, 604), P(392, 744), stroke: (paint: ink, thickness: 0.5pt, dash: (4pt, 3pt)))
  draw.rect(P(386, 736), P(462, 750), fill: ink, stroke: none)
  lbl(396, 584, "N")

  // ================= 比例尺 0–5 cm =================
  let sx0 = 270
  let sy = 728
  draw.line(P(sx0, sy), P(sx0 + 42, sy), stroke: (paint: ink, thickness: 1pt))
  for k in range(3) { draw.line(P(sx0 + k * 21, sy - 5), P(sx0 + k * 21, sy + 5), stroke: ln) }
  lbl(sx0 - 2, sy + 14, "0", sz: 6pt)
  lbl(sx0 + 52, sy + 14, "5cm", sz: 6pt)
  // 小箭头指示（原图比例尺带小箭头）
  draw.line(P(sx0 - 12, sy), P(sx0 - 4, sy), stroke: ln)
  draw.line(P(sx0 - 8, sy - 3), P(sx0 - 12, sy), P(sx0 - 8, sy + 3), stroke: ln)
})
