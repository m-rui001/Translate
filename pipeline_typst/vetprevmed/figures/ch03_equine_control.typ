// =====================================================================
// 图 ch03_equine_control —— 马传染病控制：营养、疫苗接种、寄生虫控制、卫生管理
// 原图：ch03_equine_control.png（1000 × 1000 px）
// 中心为马剪影，四角浅灰面板各配示意图与文字。
// =====================================================================
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Source Han Sans SC", "Microsoft YaHei"), lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 12 / 1000
#let P(x, y) = (x * u, -y * u)

// 配色
#let maroon = rgb("#7a0f22")
#let panel = rgb("#f2f2f2")
#let grey-bag = rgb("#6f6f6f")
#let gold = rgb("#f0c64a")
#let yellow = rgb("#ffd95a")
#let pink = rgb("#e08a9a")
#let cream = rgb("#f3e2c0")
#let brown = rgb("#7a3b2a")
#let broom-gold = rgb("#e2b454")

// 一支麦穗简化图形：x 茎中心，y0 顶，y1 底，color 麦粒色
#let wheat(x, y0, y1, color) = {
  draw.line(P(x, y0), P(x, y1), stroke: (paint: color, thickness: 1.6pt))
  for i in range(4) {
    let y = y0 + 12 + i * 18
    for s in (-1, 1) {
      draw.catmull(P(x + s * 2, y + 12), P(x + s * 16, y), P(x + s * 22, y + 8), P(x + s * 14, y + 16), P(x + s * 3, y + 18), close: true, fill: color, stroke: none)
    }
  }
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(1000, 1000), fill: white, stroke: none)

  // 四块浅灰面板
  draw.rect(P(105, 198), P(458, 545), fill: panel, stroke: none)   // 左上：良好营养
  draw.rect(P(490, 195), P(895, 478), fill: panel, stroke: none)   // 右上：疫苗接种
  draw.rect(P(105, 578), P(580, 878), fill: panel, stroke: none)   // 左下：寄生虫控制
  draw.rect(P(615, 505), P(898, 878), fill: panel, stroke: none)   // 右下：卫生管理

  // 标题
  draw.content(P(500, 140), anchor: "center", text(size: 15pt, weight: "bold", fill: maroon)[马传染病控制])

  // ================= 左上：良好营养 =================
  draw.content(P(198, 278), anchor: "center", text(size: 9.6pt, weight: "bold", fill: maroon)[良好营养])
  // 原图右侧残留的小字（Food 被裁剩的字母）
  draw.content(P(256, 270), anchor: "center", text(size: 5.4pt, weight: "bold", fill: maroon)[od#linebreak()n])
  // 灰色饲料袋
  draw.catmull(
    P(270, 248), P(350, 248), P(366, 288), P(384, 320), P(388, 366),
    P(374, 396), P(345, 408), P(290, 408), P(254, 394), P(232, 360),
    P(236, 318), P(254, 286),
    close: true, fill: grey-bag, stroke: none,
  )
  // 袋口扎带（酒红）
  draw.rect(P(272, 260), P(350, 280), radius: 6 * u, fill: maroon, stroke: none)
  // 麦穗（黄色与暗红交替）
  wheat(292, 300, 352, rgb("#d7334f"))
  wheat(312, 292, 356, gold)
  wheat(332, 298, 356, rgb("#d7334f"))
  wheat(302, 286, 350, rgb("#ffe07a"))
  wheat(324, 286, 350, rgb("#ffe07a"))
  // 牛排（酒红肉 + 白色脂边）
  draw.catmull(P(242, 356), P(258, 336), P(290, 330), P(318, 342), P(330, 362), P(312, 384), P(276, 390), P(248, 378), close: true, fill: maroon, stroke: none)
  draw.catmull(P(264, 356), P(284, 346), P(308, 354), P(302, 372), P(278, 378), close: true, fill: cream, stroke: none)
  draw.circle(P(280, 362), radius: 5 * u, fill: rgb("#c8873a"), stroke: none)
  // 面包/玉米块（黄色）
  draw.catmull(P(318, 348), P(342, 336), P(350, 362), P(340, 382), P(320, 380), P(312, 366), close: true, fill: yellow, stroke: none)

  // ================= 右上：疫苗接种 =================
  draw.content(P(705, 238), anchor: "center", text(size: 10pt, weight: "bold", fill: maroon)[疫苗接种])
  // 注射器（水平，针尖朝右）
  draw.rect(P(600, 266), P(742, 298), radius: 6 * u, fill: maroon, stroke: none)
  // 刻度（浅黄竖线）
  for x in (636, 660, 684, 708, 726) {
    draw.line(P(x, 270), P(x, 294), stroke: (paint: rgb("#e0b050"), thickness: 1.0pt))
  }
  // 推杆与尾挡
  draw.rect(P(586, 274), P(600, 290), fill: maroon, stroke: none)
  draw.line(P(590, 256), P(590, 308), stroke: (paint: maroon, thickness: 3.4pt))
  // 针头座
  draw.catmull(P(742, 272), P(760, 280), P(760, 284), P(742, 292), close: true, fill: maroon, stroke: none)
  draw.line(P(760, 282), P(822, 282), stroke: (paint: rgb("#4a4a4a"), thickness: 1.0pt))

  // ================= 左下：寄生虫控制 =================
  draw.content(P(305, 814), anchor: "center", text(size: 10pt, weight: "bold", fill: maroon)[寄生虫控制])
  // 蜱虫（橙黄椭圆 + 六足 + 酒红描边）
  draw.circle(P(172, 718), radius: 20 * u, fill: gold, stroke: (paint: maroon, thickness: 1.8pt))
  draw.circle(P(172, 742), radius: 10 * u, fill: maroon, stroke: none)
  for ang in (20deg, 70deg, 110deg, 160deg, 200deg, 250deg, 290deg, 340deg) {
    let dx = calc.cos(ang) * 30
    let dy = calc.sin(ang) * 30
    draw.line(P(172 + calc.cos(ang) * 16, 718 - calc.sin(ang) * 16), P(172 + dx, 718 - dy), stroke: (paint: maroon, thickness: 1.4pt))
  }
  // 跳蚤（深酒红小椭圆 + 足）
  draw.catmull(P(158, 772), P(166, 762), P(178, 764), P(184, 774), P(178, 786), P(164, 786), close: true, fill: maroon, stroke: none)
  for (ax, ay) in ((152, 766), (150, 778), (156, 790), (186, 768), (188, 780)) {
    draw.line(P(168, 775), P(ax, ay), stroke: (paint: maroon, thickness: 1.2pt))
  }
  // 蠕虫（粉色弯曲粗线）
  draw.catmull(P(202, 746), P(216, 730), P(236, 748), P(226, 768), P(244, 778), P(252, 764), stroke: (paint: pink, thickness: 5.0pt))

  // ================= 右下：卫生管理 =================
  draw.content(P(835, 698), anchor: "center", text(size: 10pt, weight: "bold", fill: maroon)[卫生管理])
  // 原图小残字（s / I 竖排）
  draw.content(P(762, 676), anchor: "center", text(size: 6pt, weight: "bold", fill: maroon)[s#linebreak()I])
  // 扫帚柄（棕色斜线）
  draw.line(P(760, 558), P(705, 790), stroke: (paint: brown, thickness: 4.4pt))
  // 扫帚头（黄色散开刷毛）
  for (ex, ey) in ((658, 806), (668, 820), (682, 828), (700, 830), (718, 824), (734, 812), (746, 796)) {
    draw.line(P(700, 786), P(ex, ey), stroke: (paint: broom-gold, thickness: 2.2pt))
  }
  draw.catmull(P(690, 796), P(712, 790), P(736, 802), P(724, 814), P(700, 816), close: true, fill: rgb("#d9a03a"), stroke: none)
  // 水桶（酒红圆柱，顶口椭圆 + 深色水面）
  draw.catmull(P(728, 746), P(730, 790), P(734, 830), P(762, 852), P(792, 830), P(798, 790), P(800, 746), close: true, fill: maroon, stroke: none)
  draw.circle(P(764, 744), radius: 36 * u, fill: maroon, stroke: (paint: rgb("#e8d8c0"), thickness: 1.2pt))
  draw.circle(P(764, 744), radius: 28 * u, fill: rgb("#3b0a14"), stroke: none)

  // ================= 中央：马剪影（面朝右） =================
  // 尾巴（长而下垂，带发丝尖）
  draw.catmull(
    P(322, 486), P(298, 536), P(282, 606), P(276, 680), P(282, 730),
    P(292, 700), P(298, 744), P(308, 700), P(318, 722), P(320, 650),
    P(328, 566), P(340, 500),
    close: true, fill: maroon, stroke: none,
  )
  // 躯干 + 颈 + 头（剪影）
  draw.catmull(
    P(322, 486), P(360, 438), P(420, 412), P(494, 408), P(566, 426),
    P(608, 404), P(648, 360), P(692, 340), P(726, 342), P(752, 366),
    P(776, 398), P(782, 426), P(770, 448), P(744, 452), P(714, 444),
    P(690, 464), P(672, 502), P(662, 552), P(648, 584), P(600, 592),
    P(520, 596), P(440, 596), P(384, 566), P(336, 536),
    close: true, fill: maroon, stroke: none,
  )
  // 两耳
  draw.line(P(688, 342), P(680, 320), P(704, 336), close: true, fill: maroon, stroke: none)
  draw.line(P(714, 340), P(726, 322), P(734, 344), close: true, fill: maroon, stroke: none)
  // 鬃毛（颈后锯齿）
  draw.catmull(P(612, 406), P(642, 386), P(654, 398), P(632, 420), close: true, fill: maroon, stroke: none)
  // 后腿（左）
  draw.catmull(P(318, 512), P(310, 596), P(316, 674), P(302, 748), P(318, 778), P(342, 774), P(336, 700), P(342, 616), P(356, 536), close: true, fill: maroon, stroke: none)
  // 后腿（右）
  draw.catmull(P(360, 556), P(362, 630), P(382, 696), P(390, 748), P(402, 776), P(432, 770), P(424, 722), P(410, 650), P(406, 580), P(410, 536), close: true, fill: maroon, stroke: none)
  // 前腿（左）
  draw.catmull(P(552, 578), P(558, 646), P(576, 710), P(574, 752), P(584, 782), P(612, 778), P(612, 724), P(602, 656), P(598, 592), close: true, fill: maroon, stroke: none)
  // 前腿（右）
  draw.catmull(P(612, 560), P(620, 630), P(636, 694), P(632, 748), P(640, 778), P(670, 770), P(664, 716), P(656, 642), P(652, 574), P(650, 536), close: true, fill: maroon, stroke: none)
})
