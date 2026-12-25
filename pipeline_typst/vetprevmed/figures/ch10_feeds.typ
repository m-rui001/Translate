// =====================================================================
// 图 ch10_feeds —— 动物性饲料（左）与植物性饲料（右）来源示意
// 原图：ch10_feeds.png（1000 × 767 px）
// 两只灰色饲料袋背靠背：左袋画骨、牛排，右袋画麦穗、玉米
// =====================================================================
#set page(width: 12cm, height: 767 / 1000 * 12cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Source Han Sans SC", "Microsoft YaHei"), lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 12 / 1000
#let P(x, y) = (x * u, -y * u)

// 配色
#let grey = rgb("#6e6e6e")
#let grey-dark = rgb("#5c5c5c")
#let maroon = rgb("#8a0c24")
#let maroon-deep = rgb("#5a0014")
#let red = rgb("#c8243f")
#let yellow = rgb("#ffd95a")
#let corn-yellow = rgb("#f7c531")
#let green = rgb("#5aa62e")
#let green-dark = rgb("#3f7d1f")
#let ink = rgb("#8a1226")
#let line-col = rgb("#5a5a5a")

// 标注文字（右侧对齐/左侧对齐）
#let lab(text-str, x, y, align) = draw.content(P(x, y), anchor: align, text(size: 11.5pt, fill: ink)[#text-str])
// 水平引线
#let leader(x1, x2, y, col: line-col) = draw.line(P(x1, y), P(x2, y), stroke: (paint: col, thickness: 0.9pt))

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(1000, 767), fill: white, stroke: none)

  // ============ 灰色饲料袋（左右背靠背，中缝 x=520） ============
  // 左袋底座大团
  draw.catmull(P(242, 480), P(280, 446), P(360, 432), P(460, 424), P(520, 442), P(520, 660), P(470, 670), P(410, 652), P(350, 664), P(300, 660), P(262, 616), P(244, 552), close: true, fill: grey, stroke: none)
  // 右袋底座大团
  draw.catmull(P(520, 442), P(580, 424), P(690, 432), P(750, 468), P(788, 520), P(786, 590), P(748, 640), P(690, 660), P(620, 652), P(560, 670), P(520, 660), close: true, fill: grey, stroke: none)
  // 左袋上身（带波浪顶）
  draw.catmull(P(430, 135), P(470, 134), P(480, 158), P(488, 100), P(515, 96), P(520, 130), P(520, 452), P(430, 452), P(430, 180), close: true, fill: grey, stroke: none)
  // 右袋上身（镜像波浪顶）
  draw.catmull(P(520, 130), P(526, 96), P(554, 100), P(560, 134), P(590, 168), P(620, 180), P(620, 452), P(520, 452), close: true, fill: grey, stroke: none)
  // 左袋顶部两处圆凸
  draw.catmull(P(398, 120), P(400, 82), P(426, 66), P(456, 72), P(472, 92), P(470, 120), P(452, 122), P(448, 100), P(430, 92), P(418, 104), P(416, 122), close: true, fill: grey, stroke: none)
  draw.catmull(P(472, 122), P(476, 90), P(500, 76), P(530, 82), P(548, 100), P(550, 120), P(532, 120), P(530, 100), P(514, 94), P(498, 102), P(492, 122), close: true, fill: grey, stroke: none)
  // 右袋顶部圆凸
  draw.catmull(P(548, 122), P(552, 86), P(580, 70), P(612, 78), P(630, 98), P(632, 126), P(612, 126), P(610, 102), P(594, 92), P(574, 100), P(568, 126), close: true, fill: grey, stroke: none)
  draw.catmull(P(612, 126), P(614, 92), P(636, 78), P(660, 86), P(670, 108), P(662, 134), P(646, 130), P(648, 108), P(636, 100), P(626, 112), P(626, 130), close: true, fill: grey, stroke: none)

  // 袋口深红扎带（左 + 右）
  draw.rect(P(430, 156), P(520, 188), radius: 4 * u, fill: maroon, stroke: none)
  draw.rect(P(520, 156), P(622, 184), radius: 4 * u, fill: maroon, stroke: none)

  // ============ 左袋：骨头 + 牛排 ============
  // 黄色长骨（斜立在袋中）
  draw.catmull(P(452, 268), P(476, 270), P(488, 292), P(486, 320), P(492, 360), P(494, 420), P(482, 452), P(456, 452), P(448, 420), P(444, 360), P(434, 314), P(434, 286), close: true, fill: yellow, stroke: none)
  draw.circle(P(455, 278), radius: 18 * u, fill: yellow, stroke: none)
  draw.circle(P(436, 308), radius: 15 * u, fill: yellow, stroke: none)
  // 牛排外圈（红）
  draw.catmull(P(330, 560), P(336, 520), P(370, 490), P(420, 482), P(470, 488), P(510, 512), P(520, 552), P(508, 592), P(470, 622), P(420, 628), P(370, 612), P(336, 592), close: true, fill: red, stroke: none)
  // 牛排内部（深红）
  draw.catmull(P(346, 556), P(352, 522), P(386, 500), P(430, 494), P(474, 500), P(506, 524), P(512, 556), P(500, 588), P(466, 606), P(420, 610), P(376, 596), P(350, 578), close: true, fill: maroon-deep, stroke: none)
  // 骨髓（白色圆 + 灰心）
  draw.circle(P(466, 518), radius: 26 * u, fill: rgb("#f2f2f2"), stroke: none)
  draw.circle(P(468, 520), radius: 12 * u, fill: rgb("#c9c9c9"), stroke: none)

  // ============ 右袋：麦穗 + 玉米 ============
  // 麦秆（暗红）
  draw.line(P(572, 238), P(572, 462), stroke: (paint: maroon, thickness: 3.0pt))
  // 麦粒/叶片（暗红，左右交错、向上收尖）
  for i in range(6) {
    let y = 256 + i * 34
    let hw = 28 + i * 2
    // 右叶
    draw.catmull(P(574, y + 26), P(574 + hw * 0.7, y + 12), P(574 + hw, y), P(574 + hw * 0.6, y + 28), close: true, fill: maroon, stroke: none)
    // 左叶（部分为黄色）
    if i < 4 {
      draw.catmull(P(570, y + 26), P(570 - hw * 0.7, y + 12), P(570 - hw, y), P(570 - hw * 0.6, y + 28), close: true, fill: yellow, stroke: none)
    } else {
      draw.catmull(P(570, y + 26), P(570 - hw * 0.7, y + 12), P(570 - hw, y), P(570 - hw * 0.6, y + 28), close: true, fill: maroon, stroke: none)
    }
  }
  // 麦穗顶（暗红箭头状）
  draw.catmull(P(572, 306), P(562, 270), P(572, 236), P(582, 270), close: true, fill: maroon, stroke: none)

  // 玉米外绿苞叶
  draw.catmull(P(552, 470), P(580, 442), P(630, 434), P(682, 448), P(702, 482), P(692, 520), P(660, 550), P(610, 560), P(566, 540), P(548, 504), close: true, fill: green, stroke: none)
  draw.catmull(P(560, 500), P(600, 470), P(650, 464), P(690, 486), P(672, 530), P(630, 556), P(586, 548), P(558, 524), close: true, fill: green-dark, stroke: none)
  // 玉米穗（黄色椭圆 + 网格）
  draw.catmull(P(578, 472), P(608, 448), P(650, 452), P(678, 486), P(664, 528), P(626, 548), P(588, 532), close: true, fill: corn-yellow, stroke: none)
  for i in range(4) {
    draw.catmull(P(590 + i * 20, 466 + i * 6), P(606 + i * 18, 496 + i * 4), P(596 + i * 16, 530 - i * 2), stroke: (paint: rgb("#e0a01e"), thickness: 0.9pt))
  }
  for i in range(4) {
    draw.catmull(P(578 + i * 8, 486 + i * 10), P(632 + i * 6, 476 + i * 12), P(672 - i * 4, 486 + i * 10), stroke: (paint: rgb("#e0a01e"), thickness: 0.9pt))
  }
  // 右侧绿色外叶
  draw.catmull(P(660, 528), P(700, 520), P(706, 480), P(688, 452), P(700, 490), P(680, 520), close: true, fill: green, stroke: none)

  // ============ 标题 ============
  draw.content(P(232, 96), anchor: "center", text(size: 13pt, fill: ink)[动物性饲料])
  draw.content(P(786, 96), anchor: "center", text(size: 13pt, fill: ink)[植物性饲料])

  // ============ 左侧标签与引线 ============
  lab("肉", 288, 168, "east")
  leader(306, 430, 168)
  lab("奶制品", 288, 216, "east")
  leader(306, 430, 216)
  lab("副产物", 288, 264, "east")
  leader(306, 430, 264)
  lab("羽毛粉", 288, 312, "east")
  leader(306, 374, 312)
  // 羽毛粉引线的黄色段
  draw.line(P(374, 312), P(434, 312), stroke: (paint: yellow, thickness: 1.4pt))
  lab("骨粉", 288, 360, "east")
  leader(306, 374, 360)
  draw.line(P(374, 360), P(452, 360), stroke: (paint: yellow, thickness: 1.4pt))
  lab("血粉", 288, 408, "east")
  leader(306, 430, 408)
  lab("乳", 288, 452, "east")
  leader(306, 430, 452)

  // ============ 右侧标签与引线 ============
  lab("整株植物", 716, 182, "west")
  leader(646, 710, 182)
  lab("种子", 766, 224, "west")
  leader(646, 760, 224)
  lab("残渣或", 766, 268, "west")
  leader(646, 760, 268)
  lab("副产物", 766, 312, "west")
  leader(646, 760, 312)
  lab("提取物", 766, 356, "west")
  leader(646, 760, 356)
  lab("部分", 780, 400, "west")
  leader(646, 774, 400)
})
