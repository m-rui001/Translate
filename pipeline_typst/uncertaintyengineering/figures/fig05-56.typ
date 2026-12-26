// =====================================================================
// 图 5.56 —— 直线电机驱动试验台：(a) 整体照片（灰度示意近似）、
//             (b) 3D CAD 剖视示意、(c) 局部照片（示意近似）
// 原图：figures/fig05-56.png（998×1063）
// 说明：三幅均为灰度矢量近似；部件编号 1–6、A、B、B1–B4、坐标轴与 100 mm 比例尺保留。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 998
#let H = 1063
#let wcm = 14.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.73 * 1cm, height: H * u * 1cm + 0.73 * 1cm, margin: 0.37cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal", rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)
#let ln(a, b, t: 0.8pt, paint: black) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, paint))
// 编号引线：标签在上、白点在下
#let clabel(x, y, s, pt) = {
  txt(x, y, s, size: 13pt, style: "italic")
  draw.line(P(x, y + 12), P(..pt), stroke: st(0.8pt, black))
  draw.circle(P(..pt), radius: 4 * u, fill: white, stroke: st(0.9pt, black))
}
// 坐标三轴
#let axes(ox, oy, s: 1) = {
  draw.line(P(ox, oy), P(ox, oy - 48 * s), stroke: st(1.1pt, black), mark: (end: "stealth", fill: black, scale: 0.45))
  draw.line(P(ox, oy), P(ox + 46 * s, oy), stroke: st(1.1pt, black), mark: (end: "stealth", fill: black, scale: 0.45))
  draw.line(P(ox, oy), P(ox + 18 * s, oy + 42 * s), stroke: st(1.1pt, black), mark: (end: "stealth", fill: black, scale: 0.45))
  txt(ox - 12, oy - 44 * s, [$z$], size: 12pt, style: "italic")
  txt(ox + 54 * s, oy + 2, [$x$], size: 12pt, style: "italic")
  txt(ox + 18 * s, oy + 56 * s, [$y$], size: 12pt, style: "italic")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ (a) 整体试验台照片（灰度近似）============
  // 透视底板（浅灰梯形）
  draw.line(P(28, 186), P(760, 88), P(986, 246), P(318, 300), close: true, fill: rgb("#e4e4e4"), stroke: none)
  // 导轨细线
  ln((330, 232), (840, 170), t: 1.5pt, paint: rgb("#c8c8c8"))
  // 左端电机（圆柱）
  draw.circle(P(64, 168), radius: (16 * u, 30 * u), fill: rgb("#d0d0d0"), stroke: st(0.6pt, rgb("#999999")))
  draw.rect(P(64, 138), P(136, 200), fill: rgb("#c4c4c4"), stroke: none)
  for k in range(5) {
    ln((76 + k * 12, 138), (76 + k * 12, 200), t: 0.6pt, paint: rgb("#a8a8a8"))
  }
  // 左座（浅灰块）
  draw.line(P(118, 112), P(216, 108), P(216, 198), P(118, 206), close: true, fill: rgb("#e8e8e8"), stroke: none)
  draw.line(P(118, 112), P(138, 98), P(236, 96), P(216, 108), close: true, fill: rgb("#f4f4f4"), stroke: none)
  // 联轴器（小圆柱）
  draw.rect(P(224, 148), P(284, 178), fill: rgb("#9a9a9a"), stroke: none)
  draw.circle(P(254, 150), radius: 12 * u, fill: rgb("#bcbcbc"), stroke: st(0.6pt, rgb("#777777")))
  // 中央方块（浅灰）
  draw.line(P(336, 108), P(452, 104), P(452, 216), P(336, 226), close: true, fill: rgb("#ececec"), stroke: none)
  draw.line(P(336, 108), P(360, 84), P(478, 82), P(452, 104), close: true, fill: rgb("#f8f8f8"), stroke: none)
  // 中央下方底座
  draw.rect(P(316, 224), P(486, 278), fill: rgb("#dcdcdc"), stroke: none)
  draw.rect(P(350, 236), P(460, 268), fill: rgb("#c8c8c8"), stroke: none)
  // 中间轴承座
  draw.rect(P(432, 144), P(486, 184), fill: rgb("#8a8a8a"), stroke: none)
  draw.circle(P(454, 162), radius: 12 * u, fill: rgb("#6a6a6a"), stroke: st(0.6pt, rgb("#444444")))
  // 长轴（细杆）
  draw.rect(P(280, 156), P(850, 170), fill: rgb("#7a7a7a"), stroke: none)
  // 中部小夹具（黑）
  draw.rect(P(616, 152), P(642, 190), fill: rgb("#4a4a4a"), stroke: none)
  // 右端轴承座
  draw.rect(P(810, 146), P(862, 186), fill: rgb("#8a8a8a"), stroke: none)
  draw.line(P(810, 146), P(840, 128), P(890, 130), P(862, 148), close: true, fill: rgb("#a8a8a8"), stroke: none)
  // 右座块
  draw.line(P(862, 144), P(960, 196), P(900, 250), P(808, 200), close: true, fill: rgb("#e6e6e6"), stroke: none)
  draw.line(P(862, 144), P(880, 128), P(974, 180), P(960, 196), close: true, fill: rgb("#f0f0f0"), stroke: none)
  // 坐标与比例尺
  axes(72, 294)
  draw.line(P(228, 328), P(272, 328), stroke: st(1.2pt, black))
  draw.line(P(228, 322), P(228, 334), stroke: st(1pt, black))
  draw.line(P(272, 322), P(272, 334), stroke: st(1pt, black))
  txt(250, 352, [100 mm], size: 12pt)
  // 编号标注
  clabel(170, 26, "4", (158, 160))
  clabel(268, 40, "5", (252, 152))
  clabel(474, 34, "A", (454, 154))
  clabel(560, 40, "1", (480, 164))
  clabel(628, 36, "6", (628, 172))
  clabel(808, 36, "B", (832, 164))
  clabel(360, 380, "2", (404, 250))
  clabel(870, 372, "3", (896, 228))
  txt(520, 398, [(a)], size: 13pt)

  // ============ (b) 3D CAD 剖视（轴测示意）============
  // 后部圆柱壳
  draw.circle(P(296, 690), radius: (86 * u, 86 * u), fill: rgb("#b8b8b8"), stroke: none)
  draw.circle(P(296, 690), radius: (52 * u, 52 * u), fill: rgb("#e2e2e2"), stroke: st(0.6pt, rgb("#888888")))
  // 前壳体块（多边形）
  draw.line(P(168, 616), P(316, 586), P(410, 640), P(410, 760), P(300, 812), P(168, 758), close: true,
    fill: rgb("#c8c8c8"), stroke: st(0.8pt, rgb("#777777")))
  // 顶部竖轴
  draw.rect(P(234, 500), P(282, 610), fill: rgb("#dcdcdc"), stroke: st(0.6pt, rgb("#999999")))
  draw.rect(P(304, 494), P(340, 620), fill: rgb("#ececec"), stroke: st(0.6pt, rgb("#999999")))
  // 中心孔（深色圆）
  draw.circle(P(310, 690), radius: (58 * u, 58 * u), fill: rgb("#8a8a8a"), stroke: none)
  draw.circle(P(310, 690), radius: (34 * u, 34 * u), fill: rgb("#5a5a5a"), stroke: none)
  // 前伸圆柱轴（斜向左下）
  draw.line(P(200, 748), P(100, 842), P(140, 868), P(240, 776), close: true, fill: rgb("#d8d8d8"), stroke: st(0.6pt, rgb("#999999")))
  draw.circle(P(120, 855), radius: (26 * u, 26 * u), fill: rgb("#e8e8e8"), stroke: st(0.6pt, rgb("#999999")))
  // 右侧螺杆（斜向右下）
  draw.line(P(390, 690), P(520, 752), P(506, 782), P(376, 720), close: true, fill: rgb("#b0b0b0"), stroke: st(0.6pt, rgb("#888888")))
  for k in range(8) {
    ln((392 + k * 15, 697 + k * 6.6), (384 + k * 15, 722 + k * 6.6), t: 0.6pt, paint: rgb("#777777"))
  }
  // 右下支座块与竖轴
  draw.line(P(450, 760), P(560, 742), P(600, 800), P(480, 822), close: true, fill: rgb("#cccccc"), stroke: st(0.6pt, rgb("#888888")))
  draw.rect(P(386, 790), P(434, 880), fill: rgb("#dedede"), stroke: st(0.6pt, rgb("#999999")))
  draw.rect(P(392, 860), P(428, 902), fill: rgb("#bcbcbc"), stroke: st(0.6pt, rgb("#999999")))
  // 螺栓头（前左）
  draw.circle(P(160, 664), radius: 18 * u, fill: rgb("#e4e4e4"), stroke: st(0.6pt, rgb("#999999")))
  draw.circle(P(150, 686), radius: 10 * u, fill: rgb("#d0d0d0"), stroke: st(0.5pt, rgb("#999999")))
  // 坐标轴
  axes(52, 840, s: 0.9)
  // 标注（上）
  clabel(146, 484, [B2], (160, 660))
  clabel(370, 464, [B4], (338, 580))
  clabel(482, 462, [B2], (404, 700))
  // 右侧螺杆端部的 B1（原图右上角另有一处 B1 标注）
  clabel(540, 492, [B1], (522, 748))
  // 标注（下）
  clabel(56, 1046, "1", (132, 852))
  clabel(152, 1046, [B1], (254, 790))
  clabel(332, 1046, [B3], (408, 872))
  // (b) 子图编号放在 (b) 图居中位置，避开 B3 标注
  txt(482, 1044, [(b)], size: 13pt)

  // ============ (c) 局部照片（灰度示意）============
  // 背景灰板
  draw.line(P(560, 600), P(952, 560), P(976, 960), P(590, 1016), close: true, fill: rgb("#e8e8e8"), stroke: none)
  // 圆形端盖
  draw.circle(P(770, 800), radius: 118 * u, fill: rgb("#c4c4c4"), stroke: st(0.6pt, rgb("#888888")))
  draw.circle(P(770, 800), radius: (86 * u, 92 * u), fill: rgb("#f0f0f0"), stroke: st(0.6pt, rgb("#999999")))
  draw.circle(P(770, 810), radius: (46 * u, 54 * u), fill: rgb("#3f3f3f"), stroke: none)
  // 四个螺栓
  for (bx, by) in ((712, 742), (830, 736), (700, 866), (836, 858)) {
    draw.circle(P(bx, by), radius: 14 * u, fill: rgb("#6e6e6e"), stroke: st(0.6pt, rgb("#444444")))
    draw.circle(P(bx, by), radius: 6 * u, fill: rgb("#444444"), stroke: none)
  }
  // 水平轴（左向）
  draw.line(P(660, 810), P(586, 822), P(590, 866), P(664, 854), close: true, fill: rgb("#b8b8b8"), stroke: st(0.6pt, rgb("#888888")))
  // 顶部螺杆
  draw.line(P(742, 700), P(776, 600), P(816, 606), P(782, 704), close: true, fill: rgb("#b0b0b0"), stroke: st(0.6pt, rgb("#888888")))
  for k in range(6) {
    ln((752 + k * 7, 690 - k * 15), (784 + k * 7, 696 - k * 15), t: 0.6pt, paint: rgb("#777777"))
  }
  // 右侧螺杆
  draw.line(P(838, 756), P(922, 744), P(930, 786), P(846, 798), close: true, fill: rgb("#d2d2d2"), stroke: st(0.6pt, rgb("#888888")))
  for k in range(4) {
    ln((856 + k * 16, 752 - k * 2), (858 + k * 16, 792 - k * 2), t: 0.6pt, paint: rgb("#999999"))
  }
  // 下部支架
  draw.line(P(726, 926), P(772, 922), P(788, 1006), P(740, 1012), close: true, fill: rgb("#c8c8c8"), stroke: st(0.6pt, rgb("#999999")))
  draw.rect(P(756, 890), P(796, 930), fill: rgb("#bcbcbc"), stroke: st(0.6pt, rgb("#999999")))
  // 坐标轴
  axes(590, 800, s: 0.85)
  // 标注
  clabel(694, 504, [B1], (744, 706))
  clabel(784, 504, [B3], (750, 624))
  clabel(914, 606, [B3], (918, 754))
  clabel(566, 1062, "1", (618, 838))
  clabel(672, 1058, [B2], (778, 894))
  txt(770, 1054, [(c)], size: 13pt)
})
