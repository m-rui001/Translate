// =====================================================================
// 图 7.11 —— 山羊与绵羊角心横切面形态对比（雌/雄、成/幼）
// 原图：figures/fig_7.11.jpg（592×382）
// 说明：黑实心圆为角心横切面，外伸线表示角鞘/横棱；左半为山羊（Goats），
//       右半为绵羊（Sheep）；标注 M362、M367、M346、M6 等标本号。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 592
#let H = 382
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let thick = (paint: ink, thickness: 2.4pt)
#let med = (paint: ink, thickness: 1.4pt)
#let thin = (paint: ink, thickness: 0.6pt)

// 环形外框（绵羊切面用细圆）
#let ring(cx, cy, r) = draw.circle(P(cx, cy), radius: r * u, stroke: thin)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 表头 ----------------
  draw.content(P(235, 16), text(size: 13pt)[山羊], anchor: "center")
  draw.content(P(492, 16), text(size: 13pt)[绵羊], anchor: "center")
  draw.content(P(153, 55), text(size: 11pt)[成人], anchor: "center")
  draw.content(P(258, 55), text(size: 11pt)[未成年个体], anchor: "center")
  draw.content(P(463, 55), text(size: 11pt)[成人], anchor: "center")
  draw.content(P(570, 55), text(size: 11pt)[未成年个体], anchor: "center")
  draw.content(P(30, 174), text(size: 11pt)[女性], anchor: "center")
  draw.content(P(32, 297), text(size: 11pt)[男性], anchor: "center")

  // ================= 上行：雌性 =================
  // ---- 山羊成体 M362 ----
  draw.content(P(148, 122), text(size: 10pt)[M362], anchor: "center")
  draw.circle(P(150, 172), radius: 13 * u, fill: ink, stroke: none)
  // 左右角鞘（外弧 + 内弧）
  draw.line(P(143, 183), P(120, 200), P(98, 206), stroke: thick)
  draw.line(P(157, 183), P(180, 200), P(202, 206), stroke: thick)
  draw.line(P(128, 196), P(112, 202), stroke: thin)
  draw.line(P(170, 196), P(188, 202), stroke: thin)
  draw.line(P(137, 184), P(116, 196), stroke: thin)
  draw.line(P(163, 184), P(184, 196), stroke: thin)

  // ---- 山羊幼体 M362b ----
  draw.content(P(256, 122), text(size: 10pt)[M362], anchor: "center")
  draw.content(P(277, 130), text(size: 7pt)[b], anchor: "west")
  draw.circle(P(258, 172), radius: 13 * u, fill: ink, stroke: none)
  // 短角鞘（矩形块 + 条纹）
  draw.line(P(243, 184), P(228, 192), P(224, 204), P(233, 206), stroke: thick)
  draw.line(P(273, 184), P(288, 192), P(292, 204), P(283, 206), stroke: thick)
  for k in range(0, 5) {
    draw.line(P(226 + k * 3, 194), P(230 + k * 3, 204), stroke: thin)
    draw.line(P(278 + k * 3, 194), P(274 + k * 3, 204), stroke: thin)
  }
  draw.line(P(250, 186), P(240, 196), stroke: med)
  draw.line(P(266, 186), P(276, 196), stroke: med)

  // ---- 绵羊成体 M346 ----
  draw.content(P(438, 122), text(size: 10pt)[M346], anchor: "center")
  ring(440, 186, 17)
  draw.line(P(440, 154), P(440, 224), stroke: (paint: ink, thickness: 3.2pt))
  draw.line(P(412, 186), P(472, 186), stroke: (paint: ink, thickness: 3.2pt))
  // 横棱短刻
  for k in range(0, 4) {
    draw.line(P(432, 160 + k * 7), P(448, 164 + k * 7), stroke: thin)
    draw.line(P(432, 208 + k * 4), P(448, 212 + k * 4), stroke: thin)
  }

  // ---- 绵羊幼体 M346a ----
  draw.content(P(568, 122), text(size: 10pt)[M346], anchor: "center")
  draw.content(P(585, 130), text(size: 7pt)[a], anchor: "west")
  ring(566, 186, 17)
  draw.line(P(566, 152), P(566, 224), stroke: (paint: ink, thickness: 3pt))
  draw.line(P(538, 186), P(598, 186), stroke: (paint: ink, thickness: 3pt))
  // 密集横棱（十字四周小齿）
  for k in range(0, 5) {
    draw.line(P(558, 158 + k * 6), P(574, 162 + k * 6), stroke: thin)
    draw.line(P(558, 206 + k * 4), P(574, 210 + k * 4), stroke: thin)
    draw.line(P(544 + k * 5, 178), P(544 + k * 5, 194), stroke: thin)
    draw.line(P(578 + k * 4, 178), P(578 + k * 4, 194), stroke: thin)
  }

  // ================= 下行：雄性 =================
  // ---- 山羊成体 M367 ----
  draw.content(P(146, 232), text(size: 10pt)[M367], anchor: "center")
  draw.circle(P(146, 264), radius: 9 * u, fill: ink, stroke: none)
  draw.line(P(139, 271), P(120, 335), stroke: thick)
  draw.line(P(153, 271), P(172, 335), stroke: thick)

  // ---- 山羊幼体 M367a ----
  draw.content(P(258, 232), text(size: 10pt)[M367], anchor: "center")
  draw.content(P(279, 240), text(size: 7pt)[a], anchor: "west")
  draw.circle(P(260, 264), radius: 9 * u, fill: ink, stroke: none)
  draw.line(P(253, 271), P(236, 335), stroke: thick)
  draw.line(P(267, 271), P(284, 335), stroke: thick)
  // 两腿间交叉横档
  draw.line(P(248, 286), P(274, 296), stroke: med)
  draw.line(P(272, 286), P(250, 296), stroke: med)
  draw.line(P(244, 300), P(278, 310), stroke: med)
  draw.line(P(276, 300), P(246, 310), stroke: med)

  // ---- 绵羊成体 M6 ----
  draw.content(P(432, 240), text(size: 10pt)[M6], anchor: "center")
  draw.line(P(432, 280), P(432, 340), stroke: (paint: ink, thickness: 3pt))
  draw.line(P(392, 310), P(472, 310), stroke: (paint: ink, thickness: 3pt))

  // ---- 绵羊幼体 M6a ----
  draw.content(P(548, 240), text(size: 10pt)[M6], anchor: "center")
  draw.content(P(566, 248), text(size: 7pt)[a], anchor: "west")
  draw.line(P(548, 276), P(548, 346), stroke: (paint: ink, thickness: 3pt))
  draw.line(P(510, 310), P(586, 310), stroke: (paint: ink, thickness: 3pt))
  // 双线方框
  draw.rect(P(524, 282), P(572, 332), stroke: (paint: ink, thickness: 2pt))
  draw.rect(P(530, 288), P(566, 326), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(524, 310), P(572, 310), stroke: thin)
})