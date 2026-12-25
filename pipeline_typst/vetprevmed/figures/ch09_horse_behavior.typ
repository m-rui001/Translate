// =====================================================================
// 图 ch09_horse_behavior —— 接近马匹的正确与错误方式
// 原图：ch09_horse_behavior.png（1000 × 1000 px）
// 左侧“正确”四条要点 + 灰马与黄衣男子；右侧“错误”三条要点 + 粉衣女子
// =====================================================================
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Source Han Sans SC", "Microsoft YaHei"), lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 12 / 1000
#let P(x, y) = (x * u, -y * u)

// 配色
#let maroon = rgb("#8a1020")
#let horse-grey = rgb("#d9d9d9")
#let horse-dark = rgb("#c9c9c9")
#let shirt-yellow = rgb("#f5c518")
#let pants-yellow = rgb("#f7dc62")
#let skin = rgb("#f0b896")
#let skin-w = rgb("#d9956f")
#let pink-top = rgb("#d62d58")
#let red-pants = rgb("#a50f28")
#let hair = rgb("#8a1020")

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(1000, 1000), fill: white, stroke: none)

  // ============ 中央：浅灰马剪影（面朝右） ============
  // 蓬松尾巴（左侧）
  draw.catmull(P(150, 430), P(116, 470), P(104, 540), P(112, 620), P(138, 690), P(140, 632), P(128, 590), P(152, 660), P(158, 610), P(148, 556), P(170, 610), P(176, 560), P(176, 500), P(190, 456), close: true, fill: horse-grey, stroke: none)
  // 躯干（背、臀、腹）
  draw.catmull(
    P(176, 420), P(240, 372), P(360, 360), P(480, 368), P(566, 356),
    P(606, 330), P(640, 286), P(678, 252), P(716, 256), P(752, 282),
    P(792, 312), P(800, 344), P(780, 366), P(744, 364), P(708, 376),
    P(676, 402), P(648, 430), P(622, 448), P(592, 500),
    P(560, 522), P(470, 528), P(392, 512), P(300, 500), P(240, 470), P(190, 444),
    close: true, fill: horse-grey, stroke: none,
  )
  // 耳朵
  draw.line(P(676, 254), P(672, 214), P(696, 244), close: true, fill: horse-grey, stroke: none)
  draw.line(P(700, 252), P(710, 212), P(724, 256), close: true, fill: horse-grey, stroke: none)
  // 鬃毛（沿颈脊）
  draw.catmull(P(612, 330), P(650, 292), P(680, 276), P(664, 304), P(642, 336), close: true, fill: horse-dark, stroke: none)
  // 前腿（近，略抬）
  draw.catmull(P(560, 510), P(556, 584), P(574, 652), P(578, 720), P(558, 758), P(570, 782), P(608, 776), P(612, 746), P(598, 704), P(598, 630), P(606, 540), close: true, fill: horse-grey, stroke: none)
  draw.catmull(P(592, 660), P(600, 720), P(604, 750), P(600, 772), P(582, 762), P(586, 720), close: true, fill: horse-dark, stroke: none)
  // 前腿（远）
  draw.catmull(P(516, 520), P(520, 600), P(534, 672), P(532, 726), P(520, 752), P(536, 770), P(568, 764), P(566, 738), P(556, 700), P(552, 640), P(556, 560), close: true, fill: horse-grey, stroke: none)
  // 后腿（近）
  draw.catmull(P(220, 468), P(212, 540), P(232, 604), P(224, 676), P(204, 732), P(188, 764), P(206, 786), P(246, 782), P(252, 750), P(244, 706), P(272, 636), P(288, 560), P(300, 486), close: true, fill: horse-grey, stroke: none)
  // 后腿（远）
  draw.catmull(P(310, 486), P(312, 560), P(322, 630), P(320, 700), P(310, 748), P(326, 778), P(362, 776), P(368, 748), P(354, 700), P(356, 640), P(370, 570), P(392, 500), close: true, fill: horse-grey, stroke: none)

  // ============ 左侧文字：正确 ============
  draw.content(P(120, 104), anchor: "west", text(size: 11.5pt, weight: "bold", fill: maroon)[正确])
  let good = (
    "· 以 45 度角接近马的肩部",
    "· 始终目光向下并保持冷静",
    "· 抚摸颈部和肩部",
    "· 如果马不放松就后退",
  )
  for (i, s) in good.enumerate() {
    draw.content(P(118, 166 + i * 38), anchor: "west", text(size: 7.4pt, fill: maroon)[#s])
  }
  // 黄色弯箭头：指向马肩
  draw.catmull(P(114, 292), P(140, 350), P(238, 368), P(230, 428), mark: (end: ">", fill: shirt-yellow, scale: 3.0), stroke: (paint: shirt-yellow, thickness: 5.2pt))

  // ============ 右侧文字：错误 ============
  draw.content(P(760, 786), anchor: "west", text(size: 11.5pt, weight: "bold", fill: maroon)[错误])
  let bad = (
    "· 直接站在马的正前方",
    "· 攻击性地快速接近",
    "· 没有温和地向马介绍自己",
  )
  for (i, s) in bad.enumerate() {
    draw.content(P(480, 830 + i * 35), anchor: "west", text(size: 7.4pt, fill: maroon)[#s])
  }

  // ============ 左中：黄衣男子（面向右，抚摸马肩） ============
  // 裤子（两条腿）
  draw.catmull(P(292, 548), P(340, 540), P(352, 640), P(360, 740), P(366, 820), P(350, 828), P(306, 822), P(296, 760), P(292, 680), P(274, 590), close: true, fill: pants-yellow, stroke: none)
  draw.catmull(P(352, 540), P(402, 552), P(414, 640), P(416, 730), P(420, 816), P(398, 824), P(356, 818), P(354, 740), P(348, 650), close: true, fill: pants-yellow, stroke: none)
  // 鞋
  draw.catmull(P(290, 804), P(340, 806), P(360, 826), P(360, 852), P(330, 862), P(294, 856), P(282, 832), close: true, fill: shirt-yellow, stroke: none)
  draw.catmull(P(366, 812), P(414, 808), P(446, 820), P(452, 846), P(420, 858), P(372, 852), P(360, 832), close: true, fill: shirt-yellow, stroke: none)
  // 躯干（黄色 T 恤）
  draw.catmull(P(300, 390), P(356, 372), P(410, 384), P(432, 428), P(420, 490), P(410, 552), P(352, 562), P(294, 548), P(278, 496), P(282, 430), close: true, fill: shirt-yellow, stroke: none)
  // 手臂（伸向右）
  draw.catmull(P(404, 400), P(434, 414), P(464, 432), P(470, 448), P(456, 464), P(428, 466), P(412, 452), close: true, fill: skin, stroke: none)
  // 手（张开）
  draw.circle(P(466, 440), radius: 16 * u, fill: skin, stroke: none)
  for dy in (-10, 0, 10) {
    draw.line(P(462, 444), P(490, 444 + dy), stroke: (paint: skin, thickness: 4.2pt))
  }
  // 颈 + 头（面朝右）
  draw.rect(P(344, 330), P(378, 390), radius: 10 * u, fill: skin, stroke: none)
  draw.catmull(P(332, 302), P(360, 286), P(392, 296), P(402, 322), P(406, 344), P(414, 356), P(402, 366), P(404, 386), P(380, 402), P(352, 398), P(336, 376), P(326, 344), P(326, 320), close: true, fill: skin, stroke: none)
  // 头发（酒红）与胡须
  draw.catmull(P(330, 300), P(350, 278), P(384, 278), P(396, 296), P(372, 290), P(344, 300), P(336, 330), P(324, 330), close: true, fill: hair, stroke: none)
  draw.catmull(P(352, 350), P(382, 344), P(402, 358), P(404, 384), P(384, 402), P(356, 400), P(346, 378), close: true, fill: hair, stroke: none)
  // 耳朵
  draw.circle(P(336, 344), radius: 9 * u, fill: skin, stroke: none)

  // ============ 右侧：粉衣女子（叉腰，面向左） ============
  // 头发 + 头
  draw.catmull(P(750, 300), P(764, 276), P(796, 270), P(820, 286), P(826, 320), P(820, 352), P(804, 368), P(784, 370), P(770, 360), P(752, 340), close: true, fill: hair, stroke: none)
  draw.catmull(P(768, 302), P(792, 294), P(810, 312), P(812, 340), P(798, 358), P(776, 356), P(762, 336), close: true, fill: skin-w, stroke: none)
  // 颈
  draw.rect(P(778, 344), P(806, 372), fill: skin-w, stroke: none)
  // 上衣（粉红）
  draw.catmull(P(742, 382), P(786, 368), P(826, 382), P(846, 420), P(852, 472), P(836, 500), P(748, 500), P(730, 468), P(726, 420), close: true, fill: pink-top, stroke: none)
  // 双腿（深红裤）
  draw.catmull(P(748, 490), P(800, 490), P(806, 560), P(802, 644), P(804, 706), P(772, 712), P(760, 642), P(758, 566), P(744, 540), close: true, fill: red-pants, stroke: none)
  draw.catmull(P(796, 490), P(848, 486), P(842, 552), P(834, 622), P(832, 706), P(798, 712), P(792, 640), P(794, 568), P(788, 522), close: true, fill: red-pants, stroke: none)
  // 鞋
  draw.catmull(P(742, 700), P(774, 704), P(792, 720), P(780, 734), P(742, 734), P(730, 720), close: true, fill: pink-top, stroke: none)
  draw.catmull(P(794, 702), P(832, 704), P(846, 720), P(832, 736), P(796, 734), P(786, 718), close: true, fill: pink-top, stroke: none)
  // 双臂叉腰：左上臂 + 前臂
  draw.line(P(742, 396), P(700, 432), P(724, 470), stroke: (paint: pink-top, thickness: 14pt))
  draw.line(P(842, 400), P(884, 432), P(860, 470), stroke: (paint: pink-top, thickness: 14pt))
  draw.circle(P(730, 472), radius: 13 * u, fill: skin-w, stroke: none)
  draw.circle(P(856, 472), radius: 13 * u, fill: skin-w, stroke: none)

  // 粉红弯箭头（此侧为错误接近方向：从右下向上）
  draw.catmull(P(846, 800), P(884, 766), P(878, 670), mark: (end: ">", fill: pink-top, scale: 2.8), stroke: (paint: pink-top, thickness: 5.2pt))
})
