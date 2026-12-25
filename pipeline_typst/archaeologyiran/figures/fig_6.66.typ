// =====================================================================
// 图 6.66 —— 塔利-巴昆 A 遗址（Tall-i Bakun A）发掘区与探方分布图
// 原图：figures/fig_6.66.jpg（597×758）
// 说明：外圈为遗址土丘范围，长方形长条为 1932 年 Trench I / II，
//       方框为各探方（BB/BC/CB 编号），内部黑色线条为夯土墙遗迹。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 597
#let H = 758
#let u = 13.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let ln = (paint: ink, thickness: 0.7pt)
#let thin = (paint: ink, thickness: 0.4pt)
#let wall = (paint: ink, thickness: 2.2pt)

// 小方框探方
#let square(x, y, s) = draw.rect(P(x, y), P(x + s, y + s), stroke: ln)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 土丘轮廓 ----------------
  let tel = ((212, 4), (160, 22), (144, 38), (150, 78), (144, 125), (126, 165), (119, 200),
    (105, 248), (100, 275), (94, 315), (91, 350), (64, 410), (43, 456), (52, 500),
    (63, 538), (57, 575), (59, 600), (78, 636), (94, 663), (128, 688), (156, 700),
    (206, 719), (263, 738), (325, 750), (375, 738), (425, 706), (475, 675), (500, 640),
    (513, 594), (542, 540), (550, 500), (572, 452), (575, 400), (584, 360), (581, 325),
    (578, 280), (563, 250), (554, 212), (544, 188), (520, 158), (494, 125), (460, 96),
    (425, 75), (385, 52), (350, 38), (300, 18), (250, 8))
  draw.line(..tel.map(p => P(p.at(0), p.at(1))), close: true, stroke: (paint: ink, thickness: 0.8pt))

  // ---------------- 指北针 ----------------
  draw.line(P(95, 70), P(95, 128), stroke: ln)
  draw.line(P(95, 70), P(89, 84), stroke: ln)
  draw.line(P(95, 70), P(101, 84), stroke: ln)
  draw.content(P(95, 60), text(size: 8.6pt)[N], anchor: "center")

  // ---------------- 1932 年发掘区（上部斜方框） ----------------
  draw.line(P(262, 122), P(432, 150), P(422, 268), P(252, 244), close: true, stroke: ln)
  // 内部墙网（用简化正交折线示意）
  let walls = (
    ((300, 140), (300, 180), (330, 180)), ((330, 150), (330, 210), (360, 210)),
    ((360, 158), (360, 230), (392, 230)), ((392, 166), (392, 205)),
    ((280, 160), (312, 160)), ((282, 195), (322, 198), (322, 222)),
    ((342, 178), (376, 180)), ((344, 202), (378, 204)),
    ((290, 224), (290, 240), (318, 242)), ((374, 216), (404, 220)),
    ((404, 190), (404, 250)), ((316, 226), (340, 228)),
    ((296, 146), (328, 150), (328, 166)), ((366, 160), (400, 162)),
    ((350, 188), (350, 214)), ((382, 218), (382, 240)),
    ((302, 208), (302, 232)), ((342, 228), (370, 232)),
  )
  for wl in walls {
    draw.line(..wl.map(p => P(p.at(0), p.at(1))), stroke: wall)
  }
  // 散落墙段
  draw.line(P(272, 140), P(282, 136), P(286, 156), P(274, 160), close: true, stroke: wall)
  draw.line(P(268, 190), P(280, 186), P(286, 210), P(274, 214), close: true, stroke: wall)

  // Herzfeld Trench 1928（左侧折线沟）
  draw.line(P(266, 160), P(240, 168), P(222, 188), P(232, 220), P(248, 228), stroke: ln)
  draw.line(P(270, 255), P(300, 270), P(322, 272), stroke: thin)

  // ---------------- Trench I / II（1932） ----------------
  // Trench I（斜向长条，右上延伸）
  draw.line(P(112, 280), P(504, 335), P(502, 352), P(110, 297), close: true, stroke: ln)
  // Trench II（斜向长条，横贯中部）
  draw.line(P(62, 446), P(530, 528), P(528, 548), P(60, 466), close: true, stroke: ln)
  // 1932 年发掘区与 Trench I 之间连接沟
  draw.line(P(330, 270), P(392, 280), P(398, 292), stroke: ln)

  // ---------------- 1937 年探方（BB 27–28, 37–39） ----------------
  square(292, 460, 100)
  // 内部墙网
  let w37 = (
    ((300, 468), (318, 468), (318, 490)), ((334, 466), (334, 498), (310, 498)),
    ((350, 468), (350, 508), (374, 508)), ((342, 512), (342, 548)),
    ((304, 504), (326, 504), (326, 524)), ((360, 524), (360, 554), (384, 554)),
    ((300, 534), (318, 534), (318, 550)), ((330, 530), (346, 530)),
    ((368, 466), (388, 466), (388, 482)), ((336, 482), (352, 482)),
    ((374, 494), (374, 516)), ((300, 518), (314, 518)),
  )
  for wl in w37 {
    draw.line(..wl.map(p => P(p.at(0), p.at(1))), stroke: (paint: ink, thickness: 1.6pt))
  }
  draw.circle(P(304, 508), radius: 4 * u, stroke: thin)
  draw.circle(P(322, 520), radius: 4 * u, stroke: thin)

  // ---------------- 日本探沟（Japanese Trench 1956） ----------------
  draw.line(P(202, 386), P(212, 384), P(220, 412), P(210, 414), close: true, stroke: ln)
  draw.line(P(207, 388), P(215, 410), stroke: (paint: ink, thickness: 1.2pt))

  // ---------------- 下方各探方 ----------------
  square(10, 480, 44)   // BB 60
  square(82, 482, 48)   // BB 62（内有小圆/石块）
  draw.circle(P(94, 498), radius: 4 * u, stroke: thin)
  draw.circle(P(104, 512), radius: 4 * u, stroke: thin)
  draw.circle(P(112, 524), radius: 4 * u, stroke: thin)
  square(157, 484, 44)  // BB 64
  square(308, 530, 62)  // BB 78（内有墙）
  draw.line(P(318, 538), P(330, 542), P(326, 560), P(342, 564), P(340, 580), stroke: wall)
  draw.line(P(348, 534), P(354, 552), P(338, 554), stroke: wall)
  draw.line(P(314, 572), P(332, 578), stroke: wall)
  square(388, 530, 44)  // BC 70
  square(242, 562, 56)  // BB 86（内有墙与圆）
  draw.line(P(250, 590), P(262, 588), P(266, 606), stroke: wall)
  draw.line(P(274, 592), P(286, 602), P(280, 612), stroke: wall)
  draw.line(P(254, 602), P(264, 610), stroke: wall)
  draw.circle(P(266, 580), radius: 4 * u, stroke: thin)
  // CB 06
  square(210, 642, 42)

  // ---------------- 文字标注 ----------------
  let txt(x, y, s, sz: 7pt, an: "center") = draw.content(P(x, y), text(size: sz)[#s], anchor: an)
  txt(345, 132, "区 的 1932", sz: 7.4pt)
  txt(345, 146, "发掘", sz: 7.4pt)
  txt(212, 142, "Herzfeld 探沟", sz: 7.4pt)
  txt(212, 156, "1928", sz: 7.4pt)
  txt(196, 322, "探沟 I", sz: 7.4pt)
  txt(196, 336, "1932", sz: 7.4pt)
  txt(342, 446, "BB 27–28, 37–39", sz: 7pt)
  txt(334, 572, "1937", sz: 7pt)
  txt(190, 430, "Japanese 探沟", sz: 7pt)
  txt(190, 444, "1956", sz: 7pt)
  txt(180, 510, "探沟 II", sz: 7pt)
  txt(180, 524, "1932", sz: 7pt)
  txt(500, 424, "Herzfeld 探沟", sz: 7pt)
  txt(500, 438, "1928", sz: 7pt)
  txt(32, 472, "BB 60", sz: 7pt, an: "west")
  txt(106, 474, "BB 62", sz: 7pt, an: "west")
  txt(179, 474, "BB 64", sz: 7pt, an: "west")
  txt(410, 518, "公元前 70", sz: 7pt, an: "west")
  txt(270, 552, "BB 86", sz: 7pt, an: "west")
  txt(231, 624, "CB 06", sz: 7pt, an: "west")
  txt(339, 520, "BB 78", sz: 7pt, an: "west")
  draw.content(P(12, 706), text(size: 13pt)[TALL-I BAKUN A], anchor: "west")

  // ---------------- 比例尺 ----------------
  let sx = 12
  let sy = 736
  draw.rect(P(sx, sy), P(sx + 46, sy + 5), fill: white, stroke: (paint: ink, thickness: 0.6pt))
  draw.rect(P(sx + 12, sy), P(sx + 24, sy + 5), fill: ink, stroke: none)
  draw.rect(P(sx + 24, sy), P(sx + 46, sy + 5), fill: ink, stroke: none)
  draw.content(P(sx, sy - 10), text(size: 6.6pt)[0], anchor: "center")
  draw.content(P(sx + 12, sy - 10), text(size: 6.6pt)[5], anchor: "center")
  draw.content(P(sx + 24, sy - 10), text(size: 6.6pt)[10], anchor: "center")
  draw.content(P(sx + 76, sy - 10), text(size: 6.6pt)[25 m], anchor: "center")
})