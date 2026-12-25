// =====================================================================
// 图 22.9 —— 美国 RTO/ISO 区域与电力/天然气定价节点分布图
// 原图：fig_22_22_9.png（884×515 px）
// 说明：本图为示意地图：各 RTO/ISO 区域用原图配色块表示，
//       ⊕ 标记为电力定价地点（Electricity pricing location），
//       ⊗ 标记为天然气定价地点（Natural gas pricing location）。
//       地理轮廓与区域边界为简化矢量示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 884
#let H0 = 515
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#let txt(x, y, s, size: 8pt, fill: luma(30), anchor: "center", weight: "regular") = {
  draw.content(P(x, y), text(size: size, fill: fill, weight: weight)[#s], anchor: anchor)
}

#let poly(pts, fill, stroke: none, sw: 0.5pt) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
}

// 定价节点符号：kind = "e"（电力，圆圈内十字）或 "g"（天然气，圆圈内斜十字）
#let node(x, y, kind: "e") = {
  draw.circle(P(x, y), radius: 6.5 * u * 1cm, fill: white, stroke: (paint: black, thickness: 1pt))
  if kind == "e" {
    draw.line(P(x - 6.5, y), P(x + 6.5, y), stroke: (paint: black, thickness: 1pt))
    draw.line(P(x, y - 6.5), P(x, y + 6.5), stroke: (paint: black, thickness: 1pt))
  } else {
    draw.line(P(x - 4.5, y - 4.5), P(x + 4.5, y + 4.5), stroke: (paint: black, thickness: 1pt))
    draw.line(P(x - 4.5, y + 4.5), P(x + 4.5, y - 4.5), stroke: (paint: black, thickness: 1pt))
  }
  // 外伸短线（十字准星）
  draw.line(P(x - 12, y), P(x - 9, y), stroke: (paint: black, thickness: 0.9pt))
  draw.line(P(x + 9, y), P(x + 12, y), stroke: (paint: black, thickness: 0.9pt))
  draw.line(P(x, y - 12), P(x, y - 9), stroke: (paint: black, thickness: 0.9pt))
  draw.line(P(x, y + 9), P(x, y + 12), stroke: (paint: black, thickness: 0.9pt))
}

// 颜色
#let c-grey = rgb("#D6D2C4")
#let c-tan = rgb("#D8B66A")
#let c-yellow = rgb("#F2D51F")
#let c-green = rgb("#B8D08A")
#let c-red = rgb("#B04A45")
#let c-blue = rgb("#8CBED6")
#let c-brown = rgb("#C8A36A")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // ---------- 美国本土地图（简化轮廓） ----------
  let us = (
    (62, 42), (120, 38), (220, 32), (330, 28), (430, 26), (520, 30),
    (590, 40), (640, 45), (680, 22), (710, 8), (735, 14), (742, 45),
    (760, 72), (795, 96), (786, 126), (768, 148), (778, 176), (764, 200),
    (784, 228), (752, 250), (745, 282), (720, 300), (690, 300), (680, 330),
    (700, 360), (680, 400), (650, 430), (620, 455), (590, 460), (560, 445),
    (540, 425), (510, 420), (480, 415), (455, 400), (430, 395), (400, 385),
    (370, 392), (340, 405), (310, 415), (285, 400), (298, 372), (282, 352),
    (250, 360), (215, 345), (180, 332), (148, 322), (125, 300), (103, 285),
    (118, 262), (90, 255), (78, 228), (66, 200), (70, 155), (60, 105),
  )
  poly(us, c-grey)

  // ---------- RTO/ISO 彩色区域（简化色块） ----------
  // CAISO（加州，黄）
  poly(((62, 150), (112, 140), (140, 190), (148, 244), (132, 290), (100, 272), (80, 240), (62, 200)), c-yellow)
  // SPP（中南部，绿）
  poly(((335, 150), (470, 155), (470, 318), (410, 330), (355, 330), (330, 290), (335, 220)), c-green)
  // MISO（中西部，棕黄）
  poly(((400, 60), (545, 58), (620, 82), (648, 130), (640, 200), (600, 250), (500, 252), (465, 205), (455, 155), (395, 150), (380, 105)), c-tan)
  // NYISO（纽约州，绿）
  poly(((640, 82), (700, 78), (708, 128), (650, 142)), rgb("#B7CE6A"))
  // ISO-NE（新英格兰，绿）
  poly(((712, 48), (752, 40), (766, 82), (720, 92)), rgb("#B7CE6A"))
  // PJM（东部，红）
  poly(((602, 132), (650, 140), (708, 132), (762, 118), (760, 200), (710, 240), (622, 238), (604, 196)), c-red)
  // ERCOT（得州，蓝）
  poly(((330, 368), (465, 365), (500, 405), (475, 452), (382, 448), (342, 415)), c-blue)
  // 东南部（棕）
  poly(((500, 258), (748, 255), (700, 365), (650, 430), (600, 455), (560, 440), (525, 420), (495, 415), (465, 400), (455, 330)), c-brown)

  // 区域边界细线（简化）
  let bl(a, b) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: white, thickness: 0.7pt))
  bl((400, 60), (395, 150))
  bl((600, 120), (600, 240))
  bl((620, 240), (752, 250))
  bl((500, 252), (500, 258))
  bl((465, 350), (465, 400))
  bl((330, 290), (500, 300))
  bl((70, 155), (112, 140))

  // ---------- 区域文字 ----------
  txt(365, 228, "SPP", size: 11pt, fill: luma(120), weight: "bold")
  txt(490, 162, "MISO", size: 10pt, fill: luma(110))
  txt(642, 184, "PJM", size: 8pt, fill: luma(235))
  txt(668, 108, "NYISO", size: 9pt, fill: luma(70))
  txt(728, 24, "ONPE", size: 8pt, fill: luma(90))
  txt(395, 385, "ERCOT", size: 11pt, fill: luma(110), weight: "bold")
  txt(58, 242, "CAISO", size: 8pt, fill: luma(110))

  // ---------- 定价地点标记与标签 ----------
  // 西北/西部
  node(85, 58, kind: "e"); txt(100, 58, "西北部（Mid-Columbia）", size: 7.2pt, anchor: "west")
  node(55, 118, kind: "e"); txt(68, 118, "Malin", size: 7.2pt, anchor: "west")
  node(48, 210, kind: "e"); txt(60, 201, "北加州（NP-15）", size: 7.2pt, anchor: "west")
  node(45, 188, kind: "g"); txt(58, 178, "PG&E城市门站", size: 7.2pt, anchor: "west")
  node(62, 275, kind: "g"); txt(76, 286, "南加州城市门站", size: 7.2pt, anchor: "west")
  node(85, 297, kind: "e"); txt(70, 314, "南部", size: 7.2pt, anchor: "center")
  txt(70, 328, "加利福尼亚", size: 7.2pt, anchor: "center")
  txt(70, 342, "(SP-15)", size: 7.2pt, anchor: "center")
  node(155, 278, kind: "g"); txt(168, 272, "SoCal-Ehrenberg", size: 7.2pt, anchor: "west")
  node(150, 297, kind: "e"); txt(163, 292, "西南部（Palo Verde）", size: 7.2pt, anchor: "west")

  // 中部/东部
  node(585, 155, kind: "g"); txt(597, 150, "芝加哥城市门站", size: 7.2pt, anchor: "west")
  node(555, 205, kind: "e"); txt(548, 200, "中西部（Indiana Hub）", size: 7.2pt, anchor: "east")
  node(660, 168, kind: "e"); txt(722, 214, "中大西洋", size: 7.2pt)
  txt(722, 228, "(PJM West)", size: 7.2pt)
  node(760, 60, kind: "g"); txt(874, 62, "新英格兰", size: 7.2pt, anchor: "east")
  txt(874, 76, "(Mass Hub)", size: 7.2pt, anchor: "east")
  node(795, 98, kind: "g"); txt(804, 106, "Algonquin", size: 7.2pt, anchor: "west")
  node(752, 155, kind: "e"); txt(760, 172, "Ico M-3", size: 7.2pt, anchor: "west")

  // 南部
  node(420, 335, kind: "e"); txt(432, 332, "得克萨斯（ERCOT北部）", size: 7.2pt, anchor: "west")
  node(470, 348, kind: "g"); txt(482, 348, "Henry Hub", size: 7.2pt, anchor: "west")

  // ---------- 图例 ----------
  node(110, 410, kind: "e"); txt(128, 410, "电价定价地点", size: 7.5pt, anchor: "west")
  node(110, 432, kind: "g"); txt(128, 432, "天然气定价地点", size: 7.5pt, anchor: "west")

  // ---------- 底部注释 ----------
  txt(70, 492, "注：彩色区域表示区域输电组织（RTO）/独立系统运营商（ISO）。", size: 6.8pt, anchor: "west")
  txt(70, 508, "来源：美国能源信息署，依据Ventyx Energy Velocity Suite数据。", size: 6.8pt, anchor: "west")
})
