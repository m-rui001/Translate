// =====================================================================
// 图 6.53 —— 陶器组合（a–v：碗、杯、罐与带流器）
// 原图：figures/fig_6.53.jpg（584×382）
// 说明：每件器物左半为外壁（细点/斜线表示陶衣与纹饰），右半为剖面轮廓
//       （粗黑为器壁断面）；下方与中部两处黑白比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 584
#let H = 382
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let ln = (paint: ink, thickness: 0.6pt)
#let bold = (paint: ink, thickness: 2pt)
#let fine = (paint: rgb("#555555"), thickness: 0.35pt)

// 点纹/细斜线填充（陶衣质感）
#let stipple(x1, y1, x2, y2, cols: 6, rows: 3) = {
  for i in range(0, cols) {
    for j in range(0, rows) {
      let x = x1 + (x2 - x1) * (i + 0.5) / cols
      let y = y1 + (y2 - y1) * (j + 0.5) / rows
      draw.line(P(x - 2, y + 1), P(x + 2, y - 1), stroke: fine)
    }
  }
}
// 简化碗/杯：左半外壁，右半剖面
#let vessel(x1, x2, yt, yb, style: "直", rimout: 0, th: bold) = {
  let w = x2 - x1
  let xm = x1 + w * 0.5
  draw.line(P(x1, yt), P(x2, yt), stroke: ln)
  if style == "round" {
    draw.line(P(x1, yt), P(x1 + w * 0.02, yt + (yb - yt) * 0.55), P(x1 + w * 0.14, yb), P(xm, yb), stroke: ln)
    draw.line(P(xm, yb), P(x2 - w * 0.14, yb), P(x2 - w * 0.02, yt + (yb - yt) * 0.55), P(x2, yt), stroke: ln)
  } else if style == "car" {
    draw.line(P(x1, yt), P(x1 + w * 0.06, yb - (yb - yt) * 0.12), P(x1 + w * 0.18, yb), P(xm, yb), stroke: ln)
    draw.line(P(xm, yb), P(x2 - w * 0.04, yb), stroke: th)
    draw.line(P(x2 - w * 0.04, yb), P(x2 + rimout, yt), stroke: ln)
  } else if style == "sag" {
    draw.line(P(x1, yt), P(x1 + w * 0.10, yt + (yb - yt) * 0.6), P(x1 + w * 0.30, yb), P(xm, yb), stroke: ln)
    draw.line(P(xm, yb), P(x2 - w * 0.05, yb), stroke: th)
    draw.line(P(x2 - w * 0.05, yb), P(x2 + rimout, yt), stroke: ln)
  } else {
    draw.line(P(x1, yt), P(x1 + w * 0.16, yb), P(xm, yb), stroke: ln)
    draw.line(P(xm, yb), P(x2 - w * 0.06, yb), stroke: th)
    draw.line(P(x2 - w * 0.06, yb), P(x2 + rimout, yt), stroke: ln)
  }
  draw.line(P(xm, yt), P(xm, yb), stroke: ln)
}
#let lab(x, y, s) = draw.content(P(x, y), text(size: 8pt)[#s], anchor: "center")
// 比例尺（黑白段）
#let scalebar(x, y, w) = {
  for k in range(0, 4) {
    let fc = if calc.rem(k, 2) == 0 { ink } else { white }
    draw.rect(P(x + k * w / 4, y), P(x + (k + 1) * w / 4, y + 5), fill: fc, stroke: (paint: ink, thickness: 0.4pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 左上：a–g ----------------
  vessel(8, 88, 10, 40, style: "car", rimout: 4)
  stipple(12, 13, 46, 36, cols: 8, rows: 4)
  lab(64, 48, "a")
  vessel(116, 182, 14, 40, style: "car", rimout: 4)
  stipple(120, 17, 146, 36, cols: 6, rows: 4)
  lab(160, 48, "b")
  // c、d：带小底座
  vessel(10, 68, 54, 78, style: "直")
  stipple(20, 57, 38, 74, cols: 5, rows: 3)
  draw.line(P(26, 80), P(32, 88), P(42, 88), P(48, 80), stroke: ln)
  lab(44, 94, "c")
  vessel(96, 142, 60, 82, style: "直")
  stipple(106, 62, 118, 78, cols: 4, rows: 3)
  draw.line(P(110, 84), P(114, 90), P(124, 90), P(128, 84), stroke: ln)
  lab(122, 96, "d")
  vessel(158, 204, 60, 90, style: "car")
  stipple(166, 64, 178, 82, cols: 5, rows: 3)
  lab(184, 98, "e")

  // f、g：宽碗
  vessel(8, 78, 100, 128, style: "car")
  stipple(16, 104, 38, 122, cols: 7, rows: 4)
  lab(54, 138, "f")
  vessel(108, 176, 100, 126, style: "car")
  stipple(120, 104, 140, 120, cols: 6, rows: 4)
  lab(154, 138, "g")

  // h：长浅盘
  vessel(8, 152, 148, 190, style: "sag")
  stipple(14, 154, 76, 184, cols: 12, rows: 2)
  lab(86, 198, "h")

  // i、j
  vessel(8, 56, 214, 248, style: "直")
  stipple(12, 218, 30, 242, cols: 4, rows: 3)
  lab(36, 256, "i")
  vessel(58, 136, 214, 244, style: "直")
  stipple(64, 218, 94, 240, cols: 6, rows: 3)
  lab(100, 252, "j")

  // k
  vessel(10, 122, 258, 292, style: "直")
  stipple(16, 262, 64, 288, cols: 8, rows: 3)
  lab(76, 300, "k")

  // ---------------- 中上：l, q ----------------
  // l 大圆腹罐（无颈，敞口）
  draw.line(P(248, 22), P(360, 22), stroke: ln)
  draw.line(P(248, 22), P(235, 55), P(232, 78), P(246, 96), P(282, 104), P(318, 100),
    P(348, 84), P(360, 62), P(360, 22), stroke: ln)
  // 左半陶衣纹理
  stipple(240, 32, 296, 94, cols: 10, rows: 5)
  // 右半剖面粗黑
  let lpts = ((300, 104), (322, 99), (348, 84), (360, 62), (360, 24), (352, 24), (352, 60), (342, 80), (322, 93), (300, 98))
  draw.line(..lpts.map(p => P(p.at(0), p.at(1))), close: true, fill: ink, stroke: none)
  lab(296, 114, "l")

  // q：小口折腹罐
  draw.line(P(248, 140), P(304, 140), stroke: ln)
  draw.line(P(248, 140), P(242, 170), P(258, 196), P(290, 198), P(318, 178), P(322, 150), P(304, 140), stroke: ln)
  stipple(248, 152, 276, 190, cols: 6, rows: 4)
  draw.line(P(302, 144), P(316, 150), P(318, 176), P(290, 196), stroke: bold)
  lab(310, 206, "q")

  // ---------------- 右上：m, n, o, p, r ----------------
  // m 小碗
  vessel(382, 424, 22, 46, style: "car")
  stipple(386, 25, 400, 42, cols: 4, rows: 3)
  lab(416, 54, "m")
  // n 小杯
  vessel(386, 426, 62, 76, style: "直")
  stipple(388, 64, 402, 74, cols: 4, rows: 2)
  lab(418, 84, "n")
  // o 高领罐
  draw.line(P(444, 14), P(490, 14), P(488, 30), P(496, 52), P(494, 82), P(486, 106), P(458, 106),
    P(448, 82), P(445, 52), P(448, 30), close: true, stroke: ln)
  draw.line(P(446, 16), P(452, 32), P(458, 106), stroke: ln)
  stipple(452, 36, 470, 102, cols: 5, rows: 7)
  draw.line(P(488, 30), P(490, 80), P(484, 104), stroke: bold)
  lab(502, 62, "o")
  // p 带双耳罐
  draw.line(P(424, 106), P(472, 106), P(474, 124), P(488, 134), P(482, 164), P(456, 170),
    P(428, 164), P(420, 134), P(436, 124), close: true, stroke: ln)
  // 双耳
  draw.line(P(428, 112), P(414, 120), P(412, 138), P(422, 146), stroke: ln)
  draw.line(P(468, 112), P(482, 120), P(486, 138), P(476, 146), stroke: ln)
  stipple(430, 130, 450, 162, cols: 5, rows: 4)
  lab(448, 180, "p")
  // r 带流器（碗口流）
  draw.line(P(452, 150), P(528, 150), stroke: ln)
  draw.line(P(452, 150), P(450, 178), P(466, 192), P(494, 196), P(516, 186), P(528, 160), P(538, 148), stroke: ln)
  draw.line(P(528, 160), P(518, 186), stroke: bold)
  lab(532, 200, "r")

  // ---------------- 右下：s 大罐 ----------------
  draw.line(P(246, 222), P(276, 216), P(300, 224), P(316, 244), P(352, 262), P(362, 290),
    P(356, 322), P(330, 344), P(286, 352), P(258, 340), P(244, 310), P(240, 270), P(244, 240), close: true, stroke: ln)
  // 口沿
  draw.line(P(250, 228), P(270, 218), P(294, 226), P(306, 240), stroke: ln)
  // 肩部放射状条纹
  for k in range(0, 9) {
    let a = 0.55 + k * 0.14
    draw.line(P(268 + 6 * calc.cos(a), 232 + 6 * calc.sin(a)), P(268 + 44 * calc.cos(a), 232 + 44 * calc.sin(a)), stroke: ln)
  }
  draw.line(P(250, 260), P(300, 250), P(340, 262), stroke: ln)
  stipple(256, 264, 296, 336, cols: 7, rows: 5)
  // 右半粗黑轮廓
  draw.line(P(300, 224), P(316, 244), P(352, 262), P(362, 290), P(356, 322), P(330, 344), P(286, 352),
    stroke: (paint: ink, thickness: 2.6pt))
  lab(304, 366, "s")

  // ---------------- 右下角：t, u, v ----------------
  vessel(460, 500, 212, 236, style: "car")
  stipple(464, 215, 480, 232, cols: 4, rows: 3)
  lab(508, 230, "t")
  vessel(456, 508, 248, 272, style: "直")
  stipple(462, 250, 482, 268, cols: 5, rows: 3)
  lab(516, 268, "u")
  // v 大罐
  draw.line(P(444, 294), P(520, 294), stroke: ln)
  draw.line(P(444, 294), P(456, 306), P(464, 340), P(474, 360), P(500, 360), P(512, 340), P(522, 306), P(520, 294), stroke: ln)
  stipple(448, 310, 482, 354, cols: 7, rows: 5)
  draw.line(P(510, 298), P(520, 306), P(512, 340), P(500, 358), stroke: bold)
  lab(528, 356, "v")

  // ---------------- 比例尺 ----------------
  scalebar(84, 142, 24)
  scalebar(382, 150, 24)
})