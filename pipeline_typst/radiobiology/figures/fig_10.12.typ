// =====================================================================
// 图 10.12 —— 太空飞行中宇航员各器官系统的急性效应（左）与
// 慢性效应（右）：中枢神经系统、免疫系统、皮肤、眼、总体癌症风险。
// 原图：fig_10.12.png（1247×748 px）
// 纯 CeTZ：宇航员内含器官/骨骼/血管的剖面以简化矢量示意近似；
// 左右两栏文字、图标（脑、免疫细胞、皮肤、眼）与紫色引线逐项重现。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1247
#let H = 748
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 8pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)

#let oval(cx, cy, rx, ry, fill: none, stroke: none, th: 1pt) = {
  let pts = ()
  for i in range(36) {
    let a = i / 36 * 2 * calc.pi
    pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
}
#let fpg(..pts, fill: none, stroke: none, th: 1pt) = draw.line(..pts, close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
#let L(x1, y1, x2, y2, fill: rgb("#2a2a2a"), th: 1pt) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: fill, thickness: th))
#let R(x1, y1, x2, y2, fill: none, stroke: none, th: 1pt) = draw.rect(P(x1, y1), P(x2, y2), fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })

// 紫色引线（含端点圆点）
#let purple = rgb("#5a2a6a")
#let lead(x1, y1, x2, y2) = {
  L(x1, y1, x2, y2, fill: purple, th: 1.4pt)
  oval(x2, y2, 8, 8, fill: purple)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // =====================================================
  // 顶部两栏标题
  // =====================================================
  T(295, 20, [急性效应], size: 10.5pt, weight: "bold")
  T(985, 20, [慢性效应], size: 10.5pt, weight: "bold")

  // =====================================================
  // 左侧脑图标（粉褐色）
  // =====================================================
  oval(55, 85, 42, 32, fill: rgb("#c89a9a"))
  oval(30, 105, 20, 24, fill: rgb("#b88888"))
  oval(80, 102, 22, 26, fill: rgb("#c89a9a"))
  oval(50, 130, 14, 16, fill: rgb("#a87a7a"))
  // 脑沟
  for (x1, y1, x2, y2) in ((35, 70, 60, 82), (50, 62, 56, 84), (70, 66, 66, 88), (37, 92, 62, 98), (68, 92, 88, 100)) {
    L(x1, y1, x2, y2, fill: rgb("#8a5a5a"), th: 1.2pt)
  }

  // =====================================================
  // 左栏：中枢神经系统
  // =====================================================
  T(112, 86, [中枢神经系统], size: 9.2pt, weight: "bold", anchor: "west")
  T(100, 111, [- 中枢神经功能下降], size: 8.2pt, anchor: "west")
  T(100, 139, [- 认知障碍], size: 8.2pt, anchor: "west")

  // =====================================================
  // 左栏：免疫系统（三个免疫细胞图标）
  // =====================================================
  oval(30, 348, 17, 16, fill: rgb("#8a8ab4"))
  oval(30, 348, 8, 8, fill: rgb("#6a6a94"))
  oval(72, 352, 17, 16, fill: rgb("#a48ab4"))
  oval(72, 352, 8, 8, fill: rgb("#7a5a8a"))
  oval(50, 392, 17, 16, fill: rgb("#9a9ac4"))
  oval(50, 392, 8, 8, fill: rgb("#6a6a9a"))
  T(115, 366, [免疫系统], size: 9.5pt, weight: "bold", anchor: "west")
  T(100, 394, [- 细胞组分破坏], size: 8.4pt, anchor: "west")
  T(100, 422, [- 细胞因子谱改变], size: 8.4pt, anchor: "west")
  T(100, 449, [- 细胞骨架改变], size: 8.4pt, anchor: "west")
  T(100, 476, [- 基因表达改变], size: 8.4pt, anchor: "west")
  T(100, 503, [- 染色体损伤], size: 8.4pt, anchor: "west")

  // =====================================================
  // 左栏：皮肤图标（分层的皮肤剖面）
  // =====================================================
  R(10, 540, 84, 600, fill: rgb("#e8c8a8"))
  R(10, 540, 84, 555, fill: rgb("#f0e0c0"))
  R(10, 555, 84, 575, fill: rgb("#e0b890"))
  R(10, 575, 84, 600, fill: rgb("#d0a070"))
  // 毛干（斜线）
  for i in range(6) {
    L(18 + i * 14, 555, 26 + i * 14, 530, fill: rgb("#8a6a4a"), th: 1.2pt)
  }
  T(112, 569, [皮肤], size: 9.3pt, weight: "bold", anchor: "west")
  T(105, 586, [- 红斑], size: 8.2pt, anchor: "west")
  T(105, 613, [- 炎症], size: 8.2pt, anchor: "west")
  T(105, 639, [- 萎缩], size: 8.2pt, anchor: "west")
  T(105, 665, [- 坏死], size: 8.2pt, anchor: "west")

  // =====================================================
  // 右栏：脑、眼图标与文字
  // =====================================================
  oval(1150, 88, 42, 32, fill: rgb("#c89a9a"))
  oval(1125, 108, 20, 24, fill: rgb("#b88888"))
  oval(1175, 105, 22, 26, fill: rgb("#c89a9a"))
  oval(1145, 132, 14, 16, fill: rgb("#a87a7a"))
  for (x1, y1, x2, y2) in ((1130, 72, 1155, 84), (1145, 64, 1151, 86), (1165, 68, 1161, 90), (1132, 94, 1157, 100), (1163, 94, 1183, 102)) {
    L(x1, y1, x2, y2, fill: rgb("#8a5a5a"), th: 1.2pt)
  }
  T(850, 86, [中枢神经系统], size: 9.2pt, weight: "bold", anchor: "west")
  T(850, 113, [- 树突减少], size: 8.2pt, anchor: "west")
  T(850, 141, [- 神经炎症], size: 8.2pt, anchor: "west")
  T(850, 168, [- 神经退行性变], size: 8.2pt, anchor: "west")
  // 眼图标（紫色）
  fpg(P(1120, 295), P(1150, 270), P(1185, 270), P(1215, 295), P(1185, 320), P(1150, 320), fill: rgb("#e8d8f0"), stroke: rgb("#5a2a6a"), th: 3pt)
  oval(1168, 295, 16, 16, fill: rgb("#7a3a8a"))
  oval(1168, 295, 8, 8, fill: rgb("#2a1a3a"))
  T(850, 262, [眼], size: 9.5pt, weight: "bold", anchor: "west")
  T(850, 294, [- 白内障], size: 8.4pt, anchor: "west")
  // 总体风险
  T(858, 573, [总体风险], size: 9.5pt, weight: "bold", anchor: "west")
  T(850, 600, [#"- 癌症风险增加"], size: 8.2pt, anchor: "west")

  // =====================================================
  // 中央：宇航员（剖面示意）
  // =====================================================
  // 双腿（白底、内侧灰影），带红色环带
  for (sx, sy) in ((1, 1), (-1, 1)) {
    let cx = 640
    // 左腿 x 565..620，右腿 x 660..715
  }
  // 左腿
  fpg(P(566, 470), P(620, 470), P(618, 650), P(600, 740), P(572, 740), P(560, 650), fill: rgb("#f0f0f0"), stroke: rgb("#b0b0b0"), th: 1.2pt)
  // 右腿
  fpg(P(660, 470), P(714, 470), P(720, 650), P(706, 740), P(678, 740), P(662, 650), fill: rgb("#f0f0f0"), stroke: rgb("#b0b0b0"), th: 1.2pt)
  // 靴子（灰）
  fpg(P(566, 720), P(610, 720), P(612, 750), P(560, 750), fill: rgb("#c8c8c8"))
  fpg(P(670, 720), P(714, 720), P(720, 750), P(668, 750), fill: rgb("#c8c8c8"))
  // 大腿红带
  R(560, 495, 620, 512, fill: rgb("#b03030"))
  R(660, 495, 720, 512, fill: rgb("#b03030"))
  R(560, 530, 620, 540, fill: rgb("#b03030"))
  R(660, 530, 720, 540, fill: rgb("#b03030"))
  // 躯干（白色外套）
  fpg(P(540, 170), P(600, 145), P(680, 145), P(740, 170), P(750, 330), P(725, 480), P(555, 480), P(530, 330), fill: rgb("#f4f4f4"), stroke: rgb("#b0b0b0"), th: 1.4pt)
  // 袖口/手套（两侧白色手臂 + 灰手套）
  // 左臂
  fpg(P(505, 180), P(545, 170), P(560, 300), P(550, 420), P(505, 425), P(490, 300), fill: rgb("#f4f4f4"), stroke: rgb("#b0b0b0"), th: 1.2pt)
  // 右臂
  fpg(P(735, 170), P(775, 180), P(790, 300), P(775, 425), P(730, 420), P(720, 300), fill: rgb("#f4f4f4"), stroke: rgb("#b0b0b0"), th: 1.2pt)
  // 手套（灰）
  fpg(P(498, 390), P(552, 390), P(556, 450), P(500, 450), fill: rgb("#c8c8c8"))
  fpg(P(728, 390), P(782, 390), P(780, 450), P(724, 450), fill: rgb("#c8c8c8"))
  for i in range(4) {
    L(504 + i * 13, 415, 504 + i * 13, 448, fill: rgb("#a0a0a0"), th: 1pt)
    L(734 + i * 13, 415, 734 + i * 13, 448, fill: rgb("#a0a0a0"), th: 1pt)
  }
  // 胸口开口（灰色框架，内露出器官）——左胸到腹部
  fpg(P(550, 215), P(720, 215), P(715, 460), P(560, 460), fill: rgb("#e4dcd0"), stroke: rgb("#a89a88"), th: 1.5pt)
  // ---- 器官 ----
  // 脑（头盔内粉红）
  oval(645, 110, 32, 34, fill: rgb("#e0a0a8"))
  // 气管（蓝色，向下）
  L(632, 150, 629, 230, fill: rgb("#4a6ab0"), th: 5pt)
  L(638, 150, 641, 230, fill: rgb("#4a6ab0"), th: 5pt)
  // 双肺（粉红）
  fpg(P(560, 235), P(590, 215), P(620, 230), P(624, 300), P(610, 325), P(565, 310), fill: rgb("#e08a9a"), stroke: rgb("#b06070"), th: 1pt)
  fpg(P(650, 230), P(680, 215), P(715, 240), P(722, 300), P(700, 330), P(660, 320), P(650, 290), fill: rgb("#e08a9a"), stroke: rgb("#b06070"), th: 1pt)
  // 肋骨/胸骨（白色弧线示意）
  for i in range(5) {
    draw.arc(P(590 + i * 4, 250 + i * 16), start: 200deg, stop: 340deg, radius: 55 * u, stroke: (paint: rgb("#d8d8d8"), thickness: 2pt))
    draw.arc(P(700 - i * 4, 250 + i * 16), start: 200deg, stop: 340deg, radius: 44 * u, stroke: (paint: rgb("#d8d8d8"), thickness: 2pt))
  }
  // 心脏（红色，居中偏右）
  oval(657, 285, 22, 26, fill: rgb("#c03040"))
  oval(650, 275, 10, 12, fill: rgb("#d84a58"))
  // 肝脏（棕红，右腹）
  fpg(P(560, 340), P(610, 325), P(640, 345), P(635, 385), P(590, 400), P(558, 378), fill: rgb("#b06a4a"), stroke: rgb("#8a4a30"), th: 1pt)
  // 胃（淡黄，左腹）
  oval(688, 365, 34, 30, fill: rgb("#e8d0a0"), stroke: rgb("#c0a870"), th: 1pt)
  // 小肠（盘曲，分红/橙）
  for i in range(5) {
    let y = 405 + i * 11
    draw.arc(P(615, y), start: 0deg, stop: 180deg, radius: 24 * u, stroke: (paint: rgb("#e8a0a0"), thickness: 5pt))
  }
  // 大肠（外圈粉）
  fpg(P(565, 385), P(565, 450), P(600, 462), fill: rgb("#e0a0a0"))
  L(568, 385, 568, 448, fill: rgb("#e8b0b0"), th: 8pt)
  L(700, 395, 700, 448, fill: rgb("#e8b0b0"), th: 8pt)
  L(570, 452, 700, 452, fill: rgb("#e8b0b0"), th: 8pt)
  // 血管：红色（动脉）与蓝色（静脉）自胸部下行至双腿
  for (x, col) in ((635, rgb("#c03040")), (645, rgb("#3a5ab0"))) {
    L(x, 150, x - 4, 480, fill: col, th: 2.4pt)
  }
  // 腿部血管（示意）
  for (x, col) in ((585, rgb("#c03040")), (600, rgb("#3a5ab0")), (680, rgb("#3a5ab0")), (695, rgb("#c03040"))) {
    L(x, 470, x, 735, fill: col, th: 2.2pt)
  }
  // 骨骼（腿部淡白长骨）
  R(580, 520, 590, 720, fill: rgb("#e8e0d0"))
  R(688, 520, 698, 720, fill: rgb("#e8e0d0"))
  // 头盔（灰色外圈 + 白色内衬 + 深色面窗）
  oval(643, 106, 62, 58, fill: rgb("#d8d8d8"), stroke: rgb("#9a9a9a"), th: 2pt)
  oval(643, 106, 46, 44, fill: rgb("#f4f4f4"))
  oval(643, 108, 32, 34, fill: rgb("#8a8a8a"))
  // 头盔两侧装置（耳罩，深灰）
  R(574, 88, 590, 130, fill: rgb("#6a6a6a"))
  R(696, 88, 712, 130, fill: rgb("#6a6a6a"))
  // 颈部环（灰）
  fpg(P(590, 150), P(696, 150), P(700, 168), P(586, 168), fill: rgb("#9a9a9a"))

  // =====================================================
  // 紫色引线与端点
  // =====================================================
  // 急性效应 → 头盔内脑
  L(430, 88, 588, 106, fill: purple, th: 1.4pt)
  oval(590, 107, 8, 8, fill: purple)
  // 头盔眼/面窗 → Eye 标签
  lead(590, 140, 835, 247)
  // 免疫系统 → 左臂手套处
  lead(400, 415, 512, 417)
  // 皮肤 → 左腿大腿处
  lead(405, 562, 548, 560)
})
