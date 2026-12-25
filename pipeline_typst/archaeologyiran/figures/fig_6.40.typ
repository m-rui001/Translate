// =====================================================================
// 图 6.40 —— 苏萨（Susa）遗址总体平面图
// 原图：figures/fig_6.40.jpg（542×515）
// 说明：浅灰色块为土丘（Acropole、Ville Royale、Ville des Artisans、Donjon
//       等）；白色小方块/网格为宫殿与神庙基址；西侧为 Chaour 河道。
//       所有遗址、建筑与发掘区名称（法/英文）按原图位置保留；
//       左下为指北针与 0–250 m 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 542
#let H = 515
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.2pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let mound = rgb("#dcdcdc")
#let mound2 = rgb("#efefef")
#let ln = (paint: ink, thickness: 0.6pt)
#let ln2 = (paint: ink, thickness: 0.4pt)

#let lbl(x, y, s, sz: 6.2pt, anchor: "center") = draw.content(P(x, y), text(size: sz)[#s], anchor: anchor)
// 灰色土丘（不规则闭合多边形）
#let hill(pts, fill: mound) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: none)
// 白色建筑基址块
#let bldg(pts) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: ln)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 河道（Chaour River） =================
  draw.line(P(48, 0), P(64, 120), P(86, 250), P(96, 360), P(74, 515), P(108, 515),
    P(128, 370), P(116, 250), P(94, 120), P(78, 0), close: true, fill: rgb("#f0f0f0"), stroke: none)
  draw.line(P(56, 0), P(74, 120), P(96, 250), P(104, 360), P(86, 515), stroke: (paint: rgb("#b0b0b0"), thickness: 0.5pt))
  draw.content(P(74, 262), text(size: 7.5pt, rotate(-76deg, reflow: true)[沙乌尔河]), anchor: "center")

  // ================= 土丘底色（浅灰块） =================
  // 北部/阿帕达纳台地
  hill(((128, 0), (350, 0), (390, 56), (356, 120), (300, 168), (230, 176), (160, 152), (126, 96)))
  // 阿克罗波尔（中央偏左）
  hill(((128, 168), (196, 154), (272, 170), (300, 220), (284, 296), (240, 336), (168, 340), (128, 300), (112, 228)))
  hill(((136, 184), (200, 168), (264, 186), (286, 226), (274, 288), (232, 322), (168, 326), (134, 292), (120, 234)), fill: rgb("#cfcfcf"))
  // 王城（Ville Royale）
  hill(((250, 200), (350, 188), (430, 228), (468, 300), (462, 382), (398, 424), (326, 400),
    (290, 356), (272, 290)))
  hill(((272, 232), (352, 216), (424, 252), (452, 310), (444, 372), (392, 402), (332, 382),
    (300, 344), (286, 290)), fill: rgb("#cfcfcf"))
  // 工匠城（Ville des Artisans）与东侧
  hill(((446, 40), (500, 30), (528, 90), (518, 200), (540, 300), (540, 470), (498, 478),
    (470, 410), (462, 300), (452, 200)))
  hill(((472, 120), (512, 128), (524, 200), (510, 280), (480, 280), (466, 210)), fill: rgb("#e5e5e5"))
  // 卫城（Donjon）南部
  hill(((316, 360), (388, 344), (424, 404), (410, 496), (348, 504), (322, 448)))
  hill(((334, 396), (386, 380), (408, 428), (398, 480), (352, 486), (334, 444)), fill: rgb("#ececec"))
  // 零散小丘
  hill(((400, 0), (500, 0), (520, 40), (470, 64), (410, 50)), fill: mound2)
  hill(((470, 440), (540, 430), (540, 515), (490, 515)), fill: mound2)
  hill(((20, 20), (110, 18), (116, 100), (30, 108)), fill: mound2)

  // ================= 左上：Palace of Artaxerxes II 平面 =================
  // 建筑平面线图（嵌套矩形与廊道）
  bldg(((14, 30), (90, 20), (108, 56), (104, 98), (44, 106), (6, 74)))
  draw.line(P(20, 38), P(82, 30), P(96, 58), P(92, 90), P(48, 96), P(16, 72), close: true, stroke: ln)
  draw.line(P(32, 48), P(66, 44), P(74, 66), P(56, 86), P(36, 78), P(28, 60), close: true, stroke: ln)
  draw.line(P(14, 30), P(24, 56), P(10, 72), stroke: ln2)
  draw.line(P(90, 20), P(98, 44), P(104, 98), stroke: ln2)
  for k in range(3) { draw.line(P(36 + k * 12, 46), P(40 + k * 12, 62), stroke: ln2) }
  lbl(58, 120, "宫殿 的 Artaxerxes II", sz: 7pt)

  // ================= 上中：Apadana 与周边神庙 =================
  // Apadana 大字
  lbl(254, 20, "阿帕达纳宫", sz: 10pt)
  // 阶梯状外台基
  draw.line(P(190, 60), P(214, 42), P(310, 34), P(338, 48), P(340, 84), P(310, 104),
    P(212, 106), P(188, 88), close: true, fill: rgb("#e6e6e6"), stroke: ln2)
  bldg(((198, 66), (216, 52), (302, 46), (324, 58), (326, 84), (302, 98), (218, 100), (196, 86)))
  // 大厅柱网（网格）
  draw.rect(P(222, 62), P(296, 92), fill: white, stroke: ln)
  for k in range(6) {
    draw.line(P(232 + k * 11, 64), P(232 + k * 11, 90), stroke: ln2)
    draw.line(P(224, 68 + k * 4), P(294, 68 + k * 4), stroke: ln2)
  }
  // 东侧门廊与 Temple of Inshushinak
  draw.line(P(300, 46), P(330, 44), P(338, 70), P(322, 84), stroke: ln)
  draw.line(P(326, 76), P(352, 60), P(366, 70), P(350, 86), P(330, 86), stroke: ln)
  bldg(((342, 60), (358, 54), (366, 66), (352, 74)))
  lbl(310, 82, "因舒希纳克神庙", sz: 6.4pt)

  // Palace of Darius（中央大院落平面）
  bldg(((214, 94), (248, 86), (288, 92), (304, 84), (310, 116), (292, 150), (244, 160), (218, 140), (206, 116)))
  // 内部房间网格
  draw.line(P(222, 104), P(278, 98), P(288, 138), P(240, 148), close: true, stroke: ln2)
  for k in range(4) { draw.line(P(230 + k * 14, 100), P(234 + k * 14, 146), stroke: ln2) }
  for k in range(3) { draw.line(P(222, 112 + k * 10), P(286, 106 + k * 10), stroke: ln2) }
  // 东侧附属小间
  draw.line(P(304, 100), P(326, 96), P(330, 116), P(306, 122), close: true, stroke: ln)
  lbl(260, 142, "宫殿 的 Darius", sz: 6.8pt)

  // Museum 小方块
  draw.line(P(140, 152), P(156, 148), P(160, 158), P(152, 164), P(146, 162), P(140, 166), close: true,
    fill: rgb("#4a4a4a"), stroke: none)
  lbl(108, 160, "Museum", sz: 6.6pt)

  // ================= Acropole 区域 =================
  // Chateau 建筑轮廓
  draw.line(P(188, 180), P(214, 176), P(222, 190), P(210, 204), P(190, 202), P(184, 190), close: true,
    fill: rgb("#f4f4f4"), stroke: ln)
  for k in range(2) { draw.rect(P(194 + k * 12, 182 + k * 2), P(202 + k * 12, 196 + k * 2), fill: none, stroke: ln2) }
  lbl(222, 178, "城堡", sz: 5.6pt)
  lbl(168, 218, "卫城", sz: 10pt)

  // Temple of Inshushinak（Acropole 上）
  bldg(((156, 230), (188, 224), (196, 246), (172, 256), (152, 248)))
  draw.line(P(164, 234), P(184, 230), P(190, 244), P(170, 250), close: true, stroke: ln2)
  lbl(178, 262, "因舒希纳克神庙", sz: 6pt)

  // Temple of Ninhursag of Susa
  draw.rect(P(226, 226), P(246, 246), fill: white, stroke: ln)
  draw.line(P(232, 228), P(232, 244), stroke: ln2)
  lbl(250, 244, "宁胡尔萨格神庙 的 苏萨", sz: 6pt)

  // Temple of Shutruk-Nahhunte II（小长条）
  draw.line(P(246, 250), P(278, 244), P(280, 258), P(250, 264), close: true, fill: white, stroke: ln)
  draw.line(P(258, 248), P(260, 260), stroke: ln2)
  lbl(256, 270, "舒特鲁克-纳胡特 II 神庙", sz: 5.6pt)

  // Tomb of Daniel（半圆/拱形）
  draw.line(P(86, 184), P(94, 176), P(102, 186), P(94, 194), close: true, fill: white, stroke: ln)
  lbl(88, 172, "但以理墓", sz: 6pt)
  // 聚落小点（Acropole 西部）
  for k in range(18) {
    let a = k * 33deg
    draw.circle(P(152 + 14 * calc.cos(a), 286 + 12 * calc.sin(a)), radius: 1.2 * u, fill: rgb("#888888"), stroke: none)
  }
  // Témoin of Morgan
  draw.line(P(176, 286), P(192, 282), P(198, 296), P(186, 304), P(174, 298), close: true,
    fill: rgb("#d8d8d8"), stroke: ln)
  lbl(224, 304, "Témoin 的 Morgan", sz: 5.6pt)

  // ================= Ville Royale 与各发掘区（VR / VB） =================
  lbl(322, 280, "王室城", sz: 9.5pt)
  // VR I（小圆）
  draw.circle(P(220, 336), radius: 8 * u, fill: rgb("#efefef"), stroke: ln)
  for k in range(3) { draw.line(P(214, 334 + k * 3), P(226, 332 + k * 3), stroke: ln2) }
  lbl(218, 352, "VR I", sz: 5.4pt)
  // VR II、VR III
  draw.line(P(276, 348), P(294, 344), P(298, 358), P(280, 362), close: true, fill: rgb("#efefef"), stroke: ln)
  lbl(274, 370, "VR II", sz: 5.4pt)
  draw.line(P(302, 344), P(322, 340), P(326, 354), P(306, 358), close: true, fill: rgb("#e2e2e2"), stroke: ln)
  lbl(306, 336, "VR III", sz: 5.4pt)
  // VB I、V.B II、V.B V–VII
  draw.circle(P(300, 368), radius: 6 * u, fill: rgb("#f4f4f4"), stroke: ln)
  lbl(300, 356, "VB I", sz: 5.4pt)
  draw.circle(P(318, 378), radius: 7 * u, fill: rgb("#f0f0f0"), stroke: ln)
  lbl(330, 390, "V.B II", sz: 5.4pt)
  draw.circle(P(330, 370), radius: 6 * u, fill: rgb("#e8e8e8"), stroke: ln)
  lbl(346, 372, "V.B V-VII", sz: 5.2pt)

  // Porte des Artisans
  draw.line(P(418, 286), P(432, 280), P(438, 300), P(424, 308), close: true, fill: white, stroke: ln)
  draw.line(P(424, 288), P(430, 300), stroke: ln2)
  lbl(404, 310, "工匠门", sz: 5.6pt)

  // 工匠城与阿契美尼德村
  lbl(496, 278, "城 DES ARTISANS", sz: 7.5pt)
  draw.content(P(480, 160), text(size: 6.4pt)[Acaemenid], anchor: "center")
  draw.content(P(480, 170), text(size: 6.4pt)[村庄], anchor: "center")
  // 工匠城小建筑群
  for (bx, by) in ((478, 250), (496, 234), (506, 262), (490, 292), (514, 286)) {
    draw.line(P(bx, by), P(bx + 10, by - 4), P(bx + 12, by + 10), P(bx + 2, by + 14), close: true,
      fill: white, stroke: ln2)
  }

  // Donjon
  lbl(388, 460, "主塔", sz: 9pt)
  // Donjon 内的墙/塔基
  draw.line(P(344, 444), P(372, 438), P(374, 466), P(346, 472), close: true, fill: white, stroke: ln)
  draw.line(P(356, 442), P(358, 468), stroke: ln2)

  // ================= 指北针与比例尺 =================
  draw.line(P(18, 505), P(18, 476), stroke: (paint: ink, thickness: 1.4pt))
  draw.line(P(18, 476), P(10, 494), P(18, 488), P(26, 494), close: true, fill: ink, stroke: none)
  lbl(6, 506, "N", sz: 5.5pt)
  let sx0 = 8
  let sy = 496
  for k in range(6) {
    draw.rect(P(sx0 + k * 14, sy), P(sx0 + (k + 1) * 14, sy + 3.5),
      fill: if calc.even(k) { ink } else { white }, stroke: (paint: ink, thickness: 0.4pt))
  }
  lbl(sx0 - 2, sy - 6, "0", sz: 5pt)
  lbl(sx0 + 6 * 14 + 22, sy + 2, "250 m", sz: 5.5pt)
})
