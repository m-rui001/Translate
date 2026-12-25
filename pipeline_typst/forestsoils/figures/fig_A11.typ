// =====================================================================
// 图 A.11 —— 大平原研究区土地资源区（Land Resource Regions）分布图
// 原图：figures/fig_A11.png（794×993 px）
// 左侧 11 项土地资源区图例；右侧大平原 10 州按土地资源区填色；
// 左下 "Area of Interest" 插图；底部比例尺 0–250–500 km。
// 注：为简化矢量示意，保留图例、州界、配色与版式。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 794
#let H = 993
#let u = 13.0 / W
#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let poly(..pts, fill: none, stroke: none) = draw.line(..pts, close: true, fill: fill, stroke: stroke)
#let ell(x, y, rx, ry, fill) = draw.circle(P(x, y), radius: ((rx + ry) / 2) * u, fill: fill, stroke: none)

#let ink = rgb("#1a1a1a")
#let T(x, y, body, anchor: "west", size: 7.5pt, fill: ink, weight: "regular") = {
  draw.content(P(x, y), anchor: anchor, text(font: ("Arial", "Noto Sans SC"), size: size, fill: fill, weight: weight, body))
}
#let state = (paint: rgb("#1a1a1a"), thickness: 1.0pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ---------- 研究区轮廓 ----------
  let region = ((258, 18), (486, 35), (492, 90), (688, 92), (692, 172), (658, 252), (652, 300), (742, 306), (748, 362), (750, 430), (764, 470), (772, 540), (788, 600), (790, 720), (784, 860), (760, 945), (744, 978), (736, 978), (720, 905), (700, 860), (640, 846), (600, 862), (560, 900), (510, 934), (470, 900), (450, 830), (400, 816), (362, 820), (352, 792), (362, 735), (350, 702), (330, 610), (328, 560), (345, 512), (300, 492), (280, 430), (262, 360), (262, 240), (248, 150))
  poly(..region.map(p => P(p.at(0), p.at(1))), fill: rgb("#a8c8a8"), stroke: state)
  // 填色分区（简化）
  // Northern Great Plains Spring Wheat（绿）——北部与东北部
  poly(P(258, 18), P(486, 35), P(492, 90), P(688, 92), P(692, 172), P(658, 252), P(540, 240), P(480, 180), P(400, 120), P(330, 150), P(262, 150), fill: rgb("#5aa89a"))
  // Rocky Mountain Range and Forests（蓝）与 Western Range and Irrigated（灰）
  poly(P(248, 150), P(330, 140), P(360, 220), P(340, 320), P(280, 380), P(262, 300), fill: rgb("#5aa0c8"))
  poly(P(262, 360), P(340, 330), P(400, 330), P(440, 420), P(430, 500), P(345, 512), P(300, 492), P(280, 430), fill: rgb("#a0a0a0"))
  poly(P(360, 220), P(470, 200), P(500, 300), P(450, 400), P(380, 360), fill: rgb("#b8c8d8"))
  // Western Great Plains Range and Irrigated（浅绿）——中部
  poly(P(420, 180), P(600, 180), P(640, 250), P(640, 420), P(600, 480), P(480, 480), P(430, 420), P(450, 300), fill: rgb("#a8c8a8"))
  // Central Great Plains Winter Wheat and Range（紫）——南部大区
  poly(P(470, 480), P(650, 420), P(748, 430), P(772, 540), P(788, 600), P(740, 640), P(660, 660), P(560, 660), P(480, 640), P(430, 560), fill: rgb("#b8b8d8"))
  // Central Feed Grains and Livestock（粉）——东缘
  poly(P(650, 300), P(742, 306), P(748, 362), P(750, 430), P(740, 470), P(690, 460), P(650, 420), P(640, 350), fill: rgb("#f0c8c8"))
  // East and Central Farming and Forests（橙黄）——东南角
  poly(P(720, 560), P(772, 540), P(788, 600), P(790, 640), P(760, 640), P(730, 620), fill: rgb("#e8b860"))
  // Southwest Plateaus and Plains Range and Cotton（浅紫）——德州中南部
  poly(P(560, 660), P(660, 660), P(700, 740), P(680, 820), P(600, 860), P(520, 860), P(470, 800), P(500, 740), fill: rgb("#d8c0d8"))
  // Southwestern Prairies Cotton and Forage（青绿）——德州中东部
  poly(P(660, 660), P(730, 660), P(780, 720), P(784, 800), P(740, 860), P(680, 840), P(640, 780), fill: rgb("#7ab8b8"))
  // South Atlantic and Gulf Slope Cash Crops, Forest, and Livestock（浅蓝）——东南角
  poly(P(730, 700), P(784, 700), P(790, 800), P(760, 860), P(730, 840), P(720, 760), fill: rgb("#c8e0e0"))
  // Western Range and Irrigated（灰）——德州西端
  poly(P(352, 792), P(430, 780), P(470, 820), P(450, 830), P(400, 816), P(362, 820), fill: rgb("#a0a0a0"))
  // Atlantic and Gulf Coast Lowland Forest and Crop（浅灰绿）——南部海岸
  poly(P(700, 860), P(760, 900), P(744, 978), P(720, 940), P(690, 890), fill: rgb("#d0d0c8"))
  // 零散浅绿/青斑块
  ell(430, 760, 22, 30, rgb("#7ab8b8"))
  ell(650, 560, 20, 24, rgb("#7ab8b8"))
  ell(660, 700, 16, 20, rgb("#7ab8b8"))

  // ---------- 州界 ----------
  for l in (((486, 35), (492, 90)), ((688, 92), (692, 172)), ((492, 90), (688, 92)), ((400, 98), (486, 35)), ((352, 190), (400, 98)), ((330, 190), (420, 190)), ((420, 190), (520, 105)), ((420, 190), (420, 390)), ((640, 300), (690, 360)), ((650, 300), (742, 306)), ((500, 560), (660, 540)), ((536, 560), (540, 760)), ((600, 560), (740, 560)), ((350, 702), (600, 700)), ((350, 702), (362, 735)), ((362, 735), (420, 760))) {
    draw.line(P(l.at(0).at(0), l.at(0).at(1)), P(l.at(1).at(0), l.at(1).at(1)), stroke: state)
  }

  // ---------- 左侧图例 ----------
  T(15, 18, [土地资源区], size: 11pt, weight: "bold")
  let items = (
    (rgb("#d0d0c8"), "大西洋与墨西哥湾\n沿岸低地森林\n与作物区"),
    (rgb("#f0c8c8"), "中部饲料谷物\n与畜牧区"),
    (rgb("#b8b8d8"), "中部大平原\n冬小麦与牧场区"),
    (rgb("#e8b860"), "东部与中部\n农牧林区"),
    (rgb("#5aa89a"), "北部大平原\n春小麦区"),
    (rgb("#5aa0c8"), "落基山\n牧场与森林区"),
    (rgb("#c8e0e0"), "南大西洋与\n墨西哥湾坡地\n经济作物、森林\n与畜牧区"),
    (rgb("#d8c0d8"), "西南高原与\n平原牧场\n及棉花区"),
    (rgb("#7ab8b8"), "西南部草原\n棉花与饲草区"),
    (rgb("#a8c8a8"), "西部大平原\n牧场与灌溉区"),
    (rgb("#a0a0a0"), "西部牧场\n与灌溉区"),
  )
  let yy = 68
  for (c, lab) in items {
    let nl = lab.split("\n").len()
    let blockh = nl * 15 + 9
    draw.rect(P(12, yy), P(32, yy + 22), fill: c, stroke: (paint: rgb("#8a8a8a"), thickness: 0.5pt))
    let lys = lab.split("\n")
    for (j, line) in lys.enumerate() {
      T(40, yy + 12 + j * 15, line, size: 7pt)
    }
    yy += blockh
  }

  // ---------- Area of Interest 插图 ----------
  draw.rect(P(12, 752), P(340, 940), stroke: (paint: ink, thickness: 1.2pt), fill: white)
  T(18, 764, [研究区], size: 9.5pt)
  let us = (P(23, 788), P(31, 786), P(40, 790), P(48, 804), P(44, 821), P(39, 842), P(51, 858), P(61, 874), P(73, 886), P(77, 897), P(88, 906), P(101, 911), P(109, 906), P(121, 903), P(136, 899), P(143, 905), P(155, 903), P(167, 908), P(184, 910), P(196, 906), P(208, 913), P(218, 915), P(221, 906), P(227, 906), P(233, 914), P(244, 923), P(259, 926), P(270, 925), P(278, 915), P(288, 901), P(282, 891), P(281, 875), P(290, 871), P(293, 860), P(305, 855), P(308, 847), P(299, 836), P(316, 820), P(324, 803), P(328, 795), P(323, 792), P(317, 807), P(305, 809), P(296, 814), P(288, 817), P(279, 821), P(272, 818), P(264, 816), P(256, 816), P(247, 819), P(233, 819), P(224, 816), P(215, 814), P(207, 811), P(198, 809), P(189, 808), P(178, 807), P(166, 805), P(155, 804), P(143, 802), P(132, 798), P(120, 797), P(106, 796), P(91, 794), P(77, 793), P(62, 791), P(48, 790), P(36, 789), P(28, 787))
  poly(..us, fill: rgb("#e8e8e8"), stroke: (paint: rgb("#8a8a8a"), thickness: 0.7pt))
  for l in (((60, 800), (62, 840)), ((100, 792), (100, 840)), ((140, 796), (140, 860)), ((180, 796), (180, 900)), ((220, 800), (220, 912)), ((260, 805), (260, 900)), ((292, 810), (292, 870)), ((80, 818), (180, 815)), ((130, 840), (300, 845)), ((160, 865), (270, 860))) {
    draw.line(P(l.at(0).at(0), l.at(0).at(1)), P(l.at(1).at(0), l.at(1).at(1)), stroke: (paint: rgb("#9a9a9a"), thickness: 0.5pt))
  }
  let roi = ((86, 796), (100, 796), (100, 812), (140, 812), (140, 828), (180, 828), (180, 842), (206, 842), (206, 884), (226, 892), (252, 916), (270, 906), (270, 876), (252, 862), (252, 842), (206, 842))
  draw.line(..roi.map(p => P(p.at(0), p.at(1))), close: true, stroke: (paint: ink, thickness: 2.4pt))

  // ---------- 比例尺 ----------
  draw.line(P(355, 968), P(660, 968), stroke: (paint: ink, thickness: 1.2pt))
  for (xx, lab) in ((355, [0]), (470, [250]), (660, [500 km])) {
    draw.line(P(xx, 960), P(xx, 968), stroke: (paint: ink, thickness: 1.2pt))
    T(xx, 988, lab, anchor: "center", size: 10pt)
  }
  for xx in (395, 438, 512, 555, 600, 632) {
    draw.line(P(xx, 968), P(xx, 974), stroke: (paint: ink, thickness: 0.8pt))
  }
})
