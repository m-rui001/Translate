// =====================================================================
// 图 11.20 —— 放射性核素的靶器官（嗜器官性）：
// 中央人体（淡灰轮廓 + 骨骼/内脏示意）向两侧投影淡蓝光束，
// 左侧：Lungs（Am, Pu, Po）、Lymph nodes（Po）、Kidney（Co, Po, U）、
//   Ovaries/Testicles（Pu）；右侧：Thyroid gland（I）、Liver（Am, Cf, Co,
//   Cu, Pu, Po）、Spleen（Ir, Po）、Bone Marrow（Am, Pu, P, Po）、
//   Bone（Am, Cf, Cu, P, Pu, Ra, Sr, Th, U, Y）。
// 原图：fig_11.20.png（1248×727 px）
// 纯 CeTZ：人体/器官为简化矢量示意，光束、箭头、文字框逐项重现。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 727
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 7pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)

#let ink = rgb("#1a1a1a")
#let purple = rgb("#6a3a6a")
#let organ = rgb("#b088b0")
#let organ2 = rgb("#d8c0d8")
#let beam = rgb("#c8d8ec")

#let fpg(..pts, fill: none, stroke: none, th: 1pt) = draw.line(..pts, close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
#let L(x1, y1, x2, y2, fill: ink, th: 1pt) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: fill, thickness: th))
#let disc(cx, cy, r, fill: none, stroke: none, th: 1pt) = draw.circle(P(cx, cy), radius: r * u, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
#let ell(cx, cy, rx, ry, fill: none, stroke: none, th: 1pt) = {
  let pts = ()
  for i in range(28) {
    let a = i / 28 * 2 * calc.pi
    pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
}
// 左向箭头
#let aleft(x, y, len: 90) = {
  L(x, y, x - len, y, fill: ink, th: 1.4pt)
  L(x - len, y, x - len + 9, y - 5, fill: ink, th: 1.4pt)
  L(x - len, y, x - len + 9, y + 5, fill: ink, th: 1.4pt)
}
// 右向箭头
#let aright(x, y, len: 70) = {
  L(x, y, x + len, y, fill: ink, th: 1.4pt)
  L(x + len, y, x + len - 9, y - 5, fill: ink, th: 1.4pt)
  L(x + len, y, x + len - 9, y + 5, fill: ink, th: 1.4pt)
}
// 紫色核素框
#let nbox(x1, y1, x2, y2, rows) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: (paint: rgb("#5a3a6a"), thickness: 1.6pt), radius: 3 * u)
  let n = rows.len()
  for i in range(n) {
    T((x1 + x2) / 2, (y1 + y2) / 2 + (i - (n - 1) / 2) * 24, rows.at(i), size: 7.2pt, weight: "bold")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 淡蓝光束（从身体到各器官，半透明） =================
  let fans = (
    ((560, 340), (230, 60), (330, 155)),
    ((560, 340), (225, 165), (330, 240)),
    ((560, 350), (230, 295), (315, 365)),
    ((555, 400), (275, 470), (345, 510)),
    ((555, 410), (310, 545), (375, 600)),
    ((600, 330), (790, 5), (865, 70)),
    ((600, 340), (740, 145), (870, 210)),
    ((600, 350), (800, 280), (865, 350)),
    ((590, 400), (795, 430), (865, 500)),
    ((590, 420), (740, 590), (865, 675)),
  )
  for (apex, a, b) in fans {
    fpg(P(apex.at(0), apex.at(1)), P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), fill: beam.transparentize(45%), stroke: none)
  }

  // ================= 中央人体（淡灰透明轮廓 + 内部器官/骨骼示意） =================
  let body = rgb("#e0e0e2")
  let bd = rgb("#c0c0c4")
  // 头、颈
  disc(598, 96, 26, fill: body, stroke: bd, th: 1pt)
  // 躯干
  fpg(P(560, 130), P(640, 130), P(660, 190), P(662, 280), P(645, 360), P(650, 420), P(620, 420), P(600, 420), P(562, 420), P(558, 360), P(540, 280), P(540, 190), fill: body, stroke: bd, th: 1pt)
  // 双臂
  fpg(P(540, 160), P(520, 160), P(498, 300), P(505, 390), P(522, 392), P(535, 300), P(548, 220), fill: body, stroke: bd, th: 1pt)
  fpg(P(660, 160), P(680, 160), P(702, 300), P(695, 390), P(678, 392), P(665, 300), P(652, 220), fill: body, stroke: bd, th: 1pt)
  // 双腿
  fpg(P(562, 420), P(602, 420), P(600, 560), P(596, 700), P(570, 700), P(566, 560), fill: body, stroke: bd, th: 1pt)
  fpg(P(600, 420), P(648, 420), P(652, 560), P(648, 700), P(622, 700), P(618, 560), fill: body, stroke: bd, th: 1pt)
  // 骨骼示意：颅骨、脊柱、肋骨、骨盆、股骨
  ell(598, 94, 16, 19, fill: rgb("#f0f0f0"), stroke: bd, th: 1pt)
  L(598, 118, 598, 380, fill: rgb("#e8e8e8"), th: 5pt)
  for i in range(6) {
    L(568, 165 + i * 18, 630, 165 + i * 18, fill: rgb("#e8e8e8"), th: 3pt)
  }
  // 骨盆
  fpg(P(566, 380), P(600, 372), P(634, 380), P(650, 420), P(630, 440), P(600, 428), P(570, 440), P(550, 420), fill: rgb("#ececec"), stroke: bd, th: 1pt)
  // 股骨（左腿可见，加粗淡白）
  L(625, 540, 632, 660, fill: rgb("#f0f0f0"), th: 7pt)
  ell(632, 668, 9, 14, fill: rgb("#f0f0f0"), stroke: bd, th: 1pt)
  // 内脏示意（淡灰）：气管/肺/肝/胃/肠/膀胱
  L(598, 118, 598, 160, fill: rgb("#c8c8cc"), th: 4pt)
  fpg(P(560, 170), P(585, 160), P(596, 190), P(594, 235), P(565, 240), fill: rgb("#d8d8dc"))
  fpg(P(602, 190), P(610, 160), P(636, 170), P(634, 240), P(604, 235), fill: rgb("#d8d8dc"))
  fpg(P(548, 250), P(590, 240), P(600, 270), P(580, 300), P(545, 285), fill: rgb("#d0d0d6"))
  ell(616, 275, 30, 26, fill: rgb("#d4d4d8"))
  for i in range(5) {
    L(560, 315 + i * 14, 640, 322 + i * 14, fill: rgb("#d8d8dc"), th: 8pt)
  }
  // 膀胱
  disc(598, 405, 14, fill: rgb("#d8d8dc"))
  // 甲状腺示意（颈部小蝶形）
  fpg(P(586, 122), P(594, 114), P(598, 120), P(602, 114), P(610, 122), P(606, 134), P(590, 134), fill: organ2)

  // ================= 左侧器官 =================
  // 肺
  L(282, 55, 282, 78, fill: rgb("#c8a8c8"), th: 5pt)
  fpg(P(280, 82), P(252, 62), P(238, 80), P(234, 120), P(250, 150), P(276, 140), P(280, 100), fill: organ)
  fpg(P(286, 82), P(314, 62), P(328, 80), P(332, 120), P(316, 150), P(290, 140), P(286, 100), fill: organ)
  T(283, 110, [肺], size: 6.4pt)
  aleft(222, 110, len: 96)
  nbox(4, 95, 122, 128, ("Am, Pu, Po",))
  // 淋巴结（肺轮廓 + 红结点）
  fpg(P(282, 158), P(245, 168), P(232, 200), P(246, 235), P(282, 240), P(318, 235), P(332, 200), P(318, 168), fill: rgb("#f0ecf0"), stroke: rgb("#8a8a8a"), th: 1pt)
  L(282, 165, 282, 235, fill: rgb("#8a8a8a"), th: 1.4pt)
  for (dx, dy) in ((268, 182), (296, 182), (258, 200), (306, 200), (272, 218), (292, 218), (240, 212), (324, 212), (250, 225), (312, 225)) {
    disc(dx, dy, 4.5, fill: rgb("#c04a4a"))
  }
  T(285, 205, [淋巴结], size: 6.4pt)
  aleft(215, 208, len: 95)
  nbox(60, 198, 115, 228, ("Po",))
  // 肾
  fpg(P(250, 300), P(278, 292), P(305, 308), P(310, 338), P(292, 360), P(262, 358), P(245, 340), P(240, 320), fill: organ)
  disc(290, 325, 12, fill: rgb("#f0e4f0"))
  L(300, 335, 318, 360, fill: rgb("#d8b0d0"), th: 5pt)
  T(285, 340, [肾], size: 6.4pt)
  aleft(225, 345, len: 50)
  nbox(30, 315, 170, 355, ("Co, Po, U",))
  // 卵巢 + 睾丸
  ell(305, 485, 26, 16, fill: organ2)
  fpg(P(290, 472), P(322, 480), P(330, 492), P(310, 500), P(288, 492), fill: organ)
  fpg(P(310, 470), P(345, 478), P(350, 490), P(325, 495), fill: organ2)
  T(335, 520, [卵巢], size: 6.4pt)
  fpg(P(312, 560), P(335, 542), P(368, 552), P(374, 578), P(352, 600), P(320, 592), fill: organ)
  ell(340, 562, 18, 10, fill: organ2)
  T(365, 580, [睾丸], size: 6.4pt)
  // 花括号（卵巢/睾丸）
  let br = ((275, 470), (268, 500), (270, 575), (262, 590), (255, 600), (262, 612), (268, 625), (275, 640))
  for i in range(br.len() - 1) {
    L(br.at(i).at(0), br.at(i).at(1), br.at(i + 1).at(0), br.at(i + 1).at(1), fill: ink, th: 1.2pt)
  }
  aleft(185, 575, len: 50)
  nbox(65, 560, 115, 592, ("Pu",))

  // ================= 右侧器官 =================
  // 甲状腺
  fpg(P(805, 12), P(822, 4), P(830, 14), P(838, 4), P(855, 12), P(858, 42), P(845, 62), P(830, 70), P(815, 62), P(802, 42), fill: organ)
  for (dx, dy) in ((815, 25), (845, 25), (830, 45), (808, 48), (852, 48), (830, 22), (820, 36), (840, 36)) {
    disc(dx, dy, 4.5, fill: organ2)
  }
  T(840, 68, [甲状腺], size: 6.4pt)
  aright(895, 68, len: 80)
  nbox(1000, 55, 1045, 88, ("I",))
  // 肝
  fpg(P(745, 170), P(760, 148), P(800, 142), P(845, 150), P(870, 172), P(862, 200), P(830, 210), P(795, 205), P(760, 198), fill: organ)
  T(838, 176, [肝], size: 6.4pt)
  aright(890, 176, len: 85)
  nbox(985, 163, 1240, 197, ("Am, Cf, Co, Cu, Pu, Po",))
  // 脾
  fpg(P(805, 292), P(820, 282), P(850, 288), P(860, 315), P(852, 340), P(830, 348), P(812, 330), fill: organ)
  T(848, 320, [脾], size: 6.4pt)
  aright(895, 320, len: 80)
  nbox(980, 308, 1070, 342, ("Ir, Po",))
  // 骨髓（股骨近端 + 斑点）
  fpg(P(815, 445), P(840, 430), P(862, 442), P(865, 470), P(848, 500), P(835, 495), P(838, 465), P(822, 470), P(805, 488), P(795, 470), fill: organ2, stroke: organ, th: 1pt)
  for (dx, dy) in ((820, 450), (830, 442), (842, 446), (828, 462), (845, 458), (838, 478), (852, 470), (815, 470), (850, 488), (825, 480)) {
    disc(dx, dy, 4, fill: organ)
  }
  T(848, 490, [骨髓], size: 6.4pt)
  aright(890, 490, len: 85)
  nbox(975, 478, 1170, 512, ("Am, Pu, P, Po",))
  // 骨（股骨）
  fpg(P(755, 605), P(790, 590), P(830, 600), P(838, 615), P(845, 660), P(862, 672), P(840, 682), P(820, 670), P(812, 630), P(778, 625), fill: organ2, stroke: organ, th: 1pt)
  disc(840, 620, 6, fill: organ2)
  T(810, 640, [骨], size: 6.4pt)
  aright(875, 640, len: 75)
  nbox(950, 622, 1240, 682, ("Am, Cf, Cu, P, Pu, Ra, Sr,", "Th, U, Y"))
})
