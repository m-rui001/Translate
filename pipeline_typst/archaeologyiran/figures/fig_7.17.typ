// =====================================================================
// 图 7.17 —— 陶塑蹲坐兽/猴形小像三视图（侧面、背面、侧面）
// 原图：figures/fig_7.17.jpg（667×457）
// 说明：三幅照片的矢量示意：米黄色陶胎，表面残留红彩细斑点与暗色污迹；
//       头部具长吻、圆耳，一臂横抱胸前，后肢屈蹲；中为背面（双足分开）。
//       下方附 0–5 cm 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 667
#let H = 457
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let clay = rgb("#d6c8ac")
#let clayd = rgb("#b8a888")
#let claydd = rgb("#8e7e62")
#let red = rgb("#b86a58")
#let ln = (paint: rgb("#6a5c44"), thickness: 0.6pt)

// 陶胎底色 + 红彩斑点与污渍
#let speckle(x0, y0, x1, y1, n: 70) = {
  for i in range(n) {
    let fx = calc.fract(i * 0.6180339 + 0.21)
    let fy = calc.fract(i * 0.7548776 + 0.47)
    let x = x0 + (x1 - x0) * fx
    let y = y0 + (y1 - y0) * fy
    if calc.even(i) {
      draw.circle(P(x, y), radius: (1.2 + 0.8 * calc.fract(i * 0.33)) * u, fill: red, stroke: none)
    } else {
      draw.circle(P(x, y), radius: (1.5 + 1.2 * calc.fract(i * 0.51)) * u, fill: clayd, stroke: none)
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：左侧视（头朝左） =================
  // 头部（长吻、圆耳）
  draw.line(P(40, 54), P(54, 28), P(82, 18), P(112, 26), P(132, 44), P(176, 58), P(188, 76),
    P(176, 92), P(140, 98), P(108, 100), P(84, 96), P(58, 84), P(42, 70), close: true,
    fill: clay, stroke: ln)
  // 耳（顶部圆突）
  draw.hobby(P(52, 34), P(56, 14), P(76, 8), P(90, 22), stroke: (paint: rgb("#6a5c44"), thickness: 1.6pt))
  // 眼与吻部线
  draw.circle(P(112, 38), radius: 5 * u, fill: clayd, stroke: ln)
  draw.line(P(140, 58), P(176, 66), P(184, 78), stroke: ln)
  draw.line(P(150, 72), P(180, 82), stroke: ln)
  // 横抱的前臂（长条圆角）
  draw.line(P(62, 108), P(118, 100), P(190, 100), P(196, 114), P(188, 130), P(120, 130),
    P(64, 124), close: true, fill: clayd, stroke: ln)
  // 躯干（直立、圆腹）
  draw.line(P(46, 130), P(120, 128), P(196, 132), P(236, 170), P(256, 220), P(252, 270),
    P(224, 310), P(190, 342), P(150, 350), P(96, 344), P(54, 330), P(26, 300), P(16, 250),
    P(18, 190), P(30, 152), close: true, fill: clay, stroke: ln)
  // 背部暗污
  draw.line(P(30, 160), P(16, 220), P(22, 290), P(50, 330), P(84, 340), P(60, 290), P(54, 220),
    P(62, 170), close: true, fill: clayd, stroke: none)
  // 屈蹲的后肢（侧面，折角）
  draw.line(P(222, 250), P(268, 236), P(276, 258), P(284, 340), P(304, 372), P(300, 392),
    P(262, 400), P(222, 390), P(196, 366), P(182, 330), P(188, 288), close: true, fill: clay, stroke: ln)
  // 足（底）
  draw.line(P(196, 366), P(222, 390), P(262, 400), P(300, 392), P(304, 404), P(258, 412),
    P(206, 400), P(182, 380), close: true, fill: clayd, stroke: ln)
  // 皮肤褶皱线
  draw.hobby(P(40, 232), P(76, 250), P(120, 246), P(168, 222), stroke: ln)
  draw.hobby(P(220, 300), P(248, 286), P(268, 300), stroke: ln)
  speckle(20, 120, 300, 400, n: 80)

  // ================= 中：背面视（双足分立） =================
  // 头（圆顶，后脑有毛刷状短纹）
  draw.line(P(300, 52), P(312, 28), P(344, 20), P(376, 26), P(392, 46), P(390, 72),
    P(376, 92), P(344, 98), P(312, 92), P(298, 74), close: true, fill: clay, stroke: ln)
  // 后脑粗糙毛纹
  for k in range(7) { draw.line(P(334 + k * 4, 52 + k), P(338 + k * 4, 86 - k), stroke: (paint: claydd, thickness: 2pt)) }
  // 颈/肩横带
  draw.line(P(284, 102), P(344, 94), P(404, 100), P(410, 118), P(400, 132), P(344, 128),
    P(288, 132), P(280, 118), close: true, fill: clayd, stroke: ln)
  // 躯干（直背）
  draw.line(P(282, 130), P(344, 126), P(402, 130), P(428, 166), P(442, 220), P(438, 276),
    P(420, 326), P(396, 366), P(352, 376), P(304, 372), P(270, 350), P(252, 300), P(246, 240),
    P(256, 178), close: true, fill: clay, stroke: ln)
  // 背部红色斑带（中段）
  draw.line(P(266, 170), P(310, 160), P(366, 162), P(410, 176), P(406, 200), P(360, 188),
    P(310, 186), P(262, 196), close: true, fill: rgb("#cb9a86"), stroke: none)
  // 两腿之间的直缝与双足
  draw.line(P(344, 196), P(340, 372), stroke: (paint: rgb("#6a5c44"), thickness: 2.2pt))
  draw.line(P(296, 366), P(318, 392), P(336, 392), P(336, 374), close: true, fill: clayd, stroke: ln)
  draw.line(P(350, 374), P(350, 392), P(374, 394), P(390, 370), close: true, fill: clayd, stroke: ln)
  // 足端红彩
  draw.line(P(298, 384), P(334, 384), stroke: (paint: red, thickness: 2pt))
  draw.line(P(352, 386), P(388, 386), stroke: (paint: red, thickness: 2pt))
  // 腰带线
  draw.hobby(P(254, 220), P(300, 230), P(384, 226), P(436, 216), stroke: ln)
  speckle(250, 110, 440, 390, n: 80)

  // ================= 右：右侧视（头朝右） =================
  // 头（长吻朝右，鼻尖）
  draw.line(P(548, 48), P(566, 26), P(600, 18), P(630, 28), P(650, 48), P(664, 64),
    P(650, 84), P(608, 92), P(574, 94), P(552, 82), P(544, 64), close: true, fill: clay, stroke: ln)
  // 耳
  draw.hobby(P(560, 30), P(566, 12), P(588, 8), P(598, 22), stroke: (paint: rgb("#6a5c44"), thickness: 1.6pt))
  // 眼
  draw.circle(P(606, 40), radius: 5 * u, fill: clayd, stroke: ln)
  // 横抱前臂
  draw.line(P(536, 102), P(590, 96), P(652, 98), P(658, 116), P(644, 132), P(588, 128),
    P(536, 124), close: true, fill: clayd, stroke: ln)
  // 躯干（厚背、圆腹）
  draw.line(P(492, 132), P(558, 128), P(634, 138), P(654, 180), P(660, 236), P(648, 286),
    P(620, 330), P(592, 352), P(552, 356), P(510, 344), P(478, 312), P(464, 262), P(462, 206),
    P(472, 158), close: true, fill: clay, stroke: ln)
  // 背部暗污
  draw.line(P(474, 168), P(464, 230), P(474, 296), P(510, 336), P(548, 346), P(520, 296),
    P(512, 230), P(520, 176), close: true, fill: clayd, stroke: none)
  // 屈蹲后肢（朝左）
  draw.line(P(478, 250), P(438, 240), P(430, 264), P(424, 342), P(408, 372), P(414, 392),
    P(452, 400), P(492, 390), P(514, 364), P(526, 330), P(520, 288), close: true, fill: clay, stroke: ln)
  draw.line(P(492, 366), P(452, 400), P(414, 392), P(408, 404), P(456, 414), P(510, 400),
    P(530, 380), close: true, fill: clayd, stroke: ln)
  draw.hobby(P(520, 236), P(560, 230), P(606, 244), P(636, 276), stroke: ln)
  speckle(410, 120, 660, 400, n: 70)

  // ================= 比例尺 0–5 cm =================
  let sx0 = 258
  let sy = 436
  let seg = 32
  for k in range(5) {
    draw.rect(P(sx0 + k * seg, sy), P(sx0 + (k + 1) * seg, sy + 7),
      fill: if calc.even(k) { rgb("#222222") } else { rgb("#f0f0f0") }, stroke: (paint: rgb("#222222"), thickness: 0.5pt))
  }
  draw.content(P(sx0 - 2, sy - 10), text(size: 9pt)[0], anchor: "center")
  draw.content(P(sx0 + 5 * seg + 6, sy - 10), text(size: 9pt)[5 cm], anchor: "center")
})
