// =====================================================================
// 图 ch14_reptile_hearts —— 蜥蜴、蛇、鳄鱼、龟的心脏结构对比
// 原图：ch14_reptile_hearts.png（881 × 750 px）
// 2×2 四格：灰色动物剪影 + 红色心脏（主动脉弓、肺动脉、左右心房、左右心室）
// =====================================================================
#set page(width: 11cm, height: 750 / 881 * 11cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Source Han Sans SC", "Microsoft YaHei"), lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 11 / 881
#let P(x, y) = (x * u, -y * u)

// 配色
#let ink = rgb("#111111")
#let sil = rgb("#d2d2d2")
#let heart-red = rgb("#e04444")
#let heart-dark = rgb("#b82828")
#let heart-light = rgb("#f07a7a")
#let aorta = rgb("#c82a2a")
#let pulm = rgb("#5a74b8")
#let atria = rgb("#cf3a3a")
#let loop-col = rgb("#f7e6c8")
#let blue-loop = rgb("#e8eef7")

// 心脏：cx,cy 中心，sc 缩放
#let heart(cx, cy, sc: 1.0) = {
  let Q(x, y) = P(cx + x * sc, cy + y * sc)

  // ---- 顶部大血管 ----
  // 肺动脉（蓝，由右心室向上弯出）
  draw.catmull(Q(-10, -70), Q(-6, -112), Q(18, -128), Q(42, -104), Q(48, -66), stroke: (paint: pulm, thickness: 11pt * sc))
  draw.catmull(Q(-10, -70), Q(-6, -112), Q(18, -128), Q(42, -104), stroke: (paint: rgb("#7a94d0"), thickness: 3pt * sc))
  // 主动脉弓（红，向上再向右弯下）
  draw.catmull(Q(18, -72), Q(14, -128), Q(56, -152), Q(90, -122), Q(96, -72), stroke: (paint: aorta, thickness: 12pt * sc))
  // 主动脉三条分支
  draw.line(Q(26, -132), Q(2, -166), stroke: (paint: aorta, thickness: 7pt * sc))
  draw.line(Q(52, -148), Q(52, -180), stroke: (paint: aorta, thickness: 7pt * sc))
  draw.line(Q(78, -138), Q(108, -162), stroke: (paint: aorta, thickness: 7pt * sc))

  // ---- 心房（顶部两侧红色小囊） ----
  draw.catmull(Q(-74, -42), Q(-70, -78), Q(-42, -92), Q(-16, -78), Q(-14, -52), Q(-40, -38), close: true, fill: atria, stroke: (paint: heart-dark, thickness: 1.2pt))
  draw.catmull(Q(16, -56), Q(22, -82), Q(52, -90), Q(80, -72), Q(84, -42), Q(56, -28), Q(26, -36), close: true, fill: heart-light, stroke: (paint: heart-dark, thickness: 1.2pt))

  // ---- 心室主体（大心形） ----
  draw.catmull(
    Q(-88, 2), Q(-86, -34), Q(-56, -42), Q(-30, -30), Q(-8, -44), Q(18, -32),
    Q(52, -38), Q(88, -22), Q(96, 16), Q(86, 62), Q(58, 98), Q(22, 122),
    Q(-8, 128), Q(-40, 112), Q(-72, 78), Q(-90, 40),
    close: true, fill: heart-red, stroke: (paint: heart-dark, thickness: 1.6pt),
  )
  // 左心室高光
  draw.catmull(Q(-70, 10), Q(-56, 52), Q(-34, 86), Q(-22, 96), Q(-42, 100), Q(-68, 68), Q(-80, 30), close: true, fill: heart-light, stroke: none)
  // 室间隔线
  draw.catmull(Q(-4, -28), Q(2, 30), Q(-4, 98), stroke: (paint: heart-dark, thickness: 2.0pt))
  // 心尖阴影
  draw.catmull(Q(20, 100), Q(44, 86), Q(52, 66), Q(40, 94), Q(18, 114), close: true, fill: rgb("#c83030"), stroke: none)

  // ---- 内部血流环路（浅色粗线） ----
  draw.catmull(Q(-50, -56), Q(-58, -8), Q(-44, 48), Q(-16, 86), Q(6, 50), Q(2, -12), Q(8, -62), stroke: (paint: loop-col, thickness: 4.2pt * sc))
  draw.catmull(Q(46, -58), Q(42, -4), Q(48, 54), Q(26, 82), Q(8, 44), Q(6, -18), Q(12, -70), stroke: (paint: blue-loop, thickness: 4.0pt * sc))
}

// 标注文字
#let lab(x, y, s, anchor: "west", size: 7.6pt) = draw.content(P(x, y), anchor: anchor, text(size: size, weight: "bold", fill: ink)[#s])
// 引线
#let lead(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: ink, thickness: 0.9pt))

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(881, 750), fill: white, stroke: none)

  // ================= 左上：蜥蜴 =================
  // 灰蜥蜴剪影
  draw.catmull(P(156, 62), P(204, 48), P(262, 56), P(322, 40), P(350, 36), P(330, 54), P(298, 70), P(284, 86), P(318, 94), P(318, 100), P(280, 94), P(244, 84), P(214, 98), P(210, 92), P(226, 76), P(188, 80), P(148, 94), P(144, 88), P(172, 70), close: true, fill: sil, stroke: none)
  draw.catmull(P(148, 62), P(118, 56), P(96, 70), P(92, 96), P(98, 120), P(128, 136), P(152, 130), P(136, 118), P(116, 96), P(122, 74), P(156, 72), close: true, fill: sil, stroke: none)
  // 名称
  lab(24, 34, "蜥蜴")
  // 心脏
  heart(238, 236, sc: 1.0)
  // 标注
  lab(24, 125, "右主动脉")
  lead(94, 128, 198, 150)
  lab(24, 165, "肺动脉")
  lead(84, 168, 202, 172)
  lab(346, 122, "左主动脉", anchor: "east")
  lead(304, 142, 284, 154)
  lab(348, 146, "右心房")
  lab(384, 174, "左心房")
  lab(24, 330, "右心室")
  lead(92, 326, 194, 300)
  lab(300, 330, "左心室")
  lead(290, 316, 272, 300)

  // ================= 右上：蛇 =================
  // 灰蛇剪影（S 形）
  draw.catmull(P(736, 52), P(780, 36), P(824, 44), P(858, 68), P(872, 96), P(854, 112), P(822, 96), P(804, 76), P(778, 68), P(756, 72), close: true, fill: sil, stroke: none)
  draw.catmull(P(742, 60), P(764, 46), P(792, 56), P(824, 86), P(856, 110), P(866, 118), P(838, 122), P(806, 104), P(778, 76), P(750, 72), close: true, fill: sil, stroke: none)
  lab(666, 38, "蛇")
  // 心脏
  heart(744, 240, sc: 1.0)
  lab(676, 124, "右主动脉")
  lead(748, 140, 752, 154)
  lab(670, 162, "肺动脉")
  lead(738, 170, 750, 174)
  lab(784, 120, "左主动脉")
  lead(786, 136, 804, 152)
  lab(812, 148, "右心房")
  lab(808, 176, "左心房")
  lab(682, 350, "右心室")
  lead(748, 342, 752, 306)
  lab(786, 350, "左心室")
  lead(784, 334, 772, 316)

  // ================= 左下：鳄鱼 =================
  // 灰鳄鱼剪影
  draw.catmull(P(128, 418), P(170, 400), P(240, 396), P(292, 404), P(346, 396), P(372, 402), P(356, 420), P(330, 430), P(318, 458), P(308, 458), P(300, 428), P(254, 436), P(238, 462), P(226, 462), P(220, 432), P(186, 438), P(172, 466), P(162, 466), P(160, 436), P(138, 434), close: true, fill: sil, stroke: none)
  lab(24, 400, "鳄鱼")
  // 心脏（室间隔不完全——表现 4 腔但可分流）
  heart(226, 580, sc: 1.0)
  lab(24, 478, "右主动脉")
  lab(24, 508, "肺动脉")
  lead(84, 512, 196, 538)
  lab(398, 470, "左主动脉")
  lead(394, 490, 372, 510)
  lab(390, 505, "帕尼扎孔")
  lead(388, 520, 332, 514)
  lab(24, 565, "右心房")
  lab(420, 575, "左心房")
  lab(24, 718, "右心室")
  lead(88, 704, 180, 648)
  lab(360, 718, "左心室")
  lead(320, 704, 296, 660)
  // 版权
  draw.content(P(14, 746), anchor: "west", text(size: 7.2pt, fill: ink)[2008 大英百科全书公司])

  // ================= 右下：龟 =================
  // 灰龟剪影
  draw.catmull(P(690, 452), P(704, 430), P(748, 418), P(792, 424), P(822, 446), P(820, 468), P(788, 478), P(742, 476), P(700, 470), close: true, fill: sil, stroke: none)
  draw.catmull(P(694, 448), P(680, 440), P(674, 454), P(686, 464), close: true, fill: sil, stroke: none)
  lab(560, 405, "龟")
  // 心脏
  heart(680, 624, sc: 1.0)
  lab(544, 520, "右主动脉")
  lead(626, 522, 654, 548)
  lab(540, 600, "肺动脉")
  lead(606, 600, 644, 592)
  lab(798, 525, "左主动脉")
  lead(794, 540, 756, 532)
  lab(818, 550, "右心房")
  lab(818, 630, "左心房")
  lab(556, 736, "右心室")
  lead(620, 722, 652, 682)
  lab(752, 736, "左心室")
  lead(742, 720, 716, 682)
})
