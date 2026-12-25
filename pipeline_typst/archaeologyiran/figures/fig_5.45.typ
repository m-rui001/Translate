// =====================================================================
// 图 5.45 —— 石雕人形/面具纹器物三视图（侧面、正面、背面）
// 原图：figures/fig_5.45.jpg（723×382）
// 说明：线图为器物三视图，黑色块为眼孔/凹槽；下方附 0–3 cm 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 723
#let H = 382
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let ln = (paint: ink, thickness: 0.6pt)
#let dash = (paint: ink, thickness: 0.6pt, dash: (4pt, 3pt))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：侧面 =================
  let lpts = ((4, 238), (12, 222), (20, 200), (22, 180), (18, 155), (30, 130), (48, 105),
    (72, 82), (100, 60), (128, 38), (155, 16), (178, 4), (205, 2), (222, 12), (230, 38),
    (230, 72), (215, 125), (198, 180), (188, 240), (175, 278), (140, 280), (100, 278),
    (78, 282), (44, 268), (18, 250))
  draw.line(..lpts.map(p => P(p.at(0), p.at(1))), close: true, stroke: ln)
  // 眼孔（黑色）
  draw.line(P(44, 130), P(62, 126), P(58, 138), P(42, 150), close: true, fill: ink, stroke: none)
  draw.line(P(22, 160), P(28, 148), P(40, 132), stroke: ln)
  // 侧面内轮廓线
  draw.line(P(202, 132), P(204, 160), P(190, 190), P(170, 215), P(150, 230), stroke: ln)
  draw.line(P(198, 175), P(180, 200), P(162, 220), P(140, 235), stroke: ln)

  // ================= 中：正面 =================
  let cpts = ((310, 292), (300, 270), (308, 260), (302, 210), (270, 205), (262, 180),
    (265, 158), (280, 152), (300, 158), (295, 110), (308, 60), (330, 22), (352, 5),
    (378, 2), (398, 15), (412, 55), (420, 110), (418, 158), (440, 152), (460, 160),
    (468, 185), (458, 205), (430, 210), (425, 250), (435, 275), (432, 285), (400, 292),
    (382, 288))
  draw.line(..cpts.map(p => P(p.at(0), p.at(1))), close: true, stroke: ln)
  // 两耳外轮廓
  draw.line(P(300, 160), P(268, 168), P(260, 190), P(268, 214), P(292, 228), P(300, 250), stroke: ln)
  draw.line(P(420, 160), P(452, 168), P(468, 188), P(458, 212), P(436, 228), P(428, 250), stroke: ln)
  // 眼孔（两个黑色楔形）
  draw.line(P(298, 158), P(330, 152), P(336, 170), P(332, 188), P(312, 182), close: true, fill: ink, stroke: none)
  draw.line(P(388, 152), P(410, 148), P(416, 164), P(400, 184), P(388, 174), close: true, fill: ink, stroke: none)
  // 鼻/口线（虚线）
  draw.line(P(350, 190), P(350, 222), P(362, 232), P(372, 220), P(372, 190), stroke: dash)
  draw.line(P(360, 230), P(360, 244), stroke: dash)

  // ================= 右：背面 =================
  let rpts = ((610, 288), (596, 280), (590, 264), (592, 220), (575, 214), (550, 212),
    (536, 200), (530, 178), (538, 158), (560, 148), (583, 154), (588, 110), (596, 62),
    (612, 28), (635, 12), (658, 8), (680, 18), (702, 50), (717, 90), (722, 122),
    (712, 148), (724, 172), (722, 200), (708, 222), (690, 240), (684, 262), (676, 280),
    (655, 286), (640, 282))
  draw.line(..rpts.map(p => P(p.at(0), p.at(1))), close: true, stroke: ln)
  // 左耳
  draw.line(P(583, 158), P(552, 162), P(540, 185), P(548, 210), P(572, 226), P(585, 248), stroke: ln)
  draw.line(P(600, 228), P(596, 250), stroke: ln)
  // 右耳
  draw.line(P(710, 150), P(724, 162), P(726, 190), P(712, 214), P(692, 230), P(680, 248), stroke: ln)
  draw.line(P(678, 228), P(682, 250), stroke: ln)
  // 背部虚线三角
  draw.line(P(606, 212), P(622, 180), P(635, 206), P(640, 270), stroke: dash)
  draw.line(P(640, 270), P(628, 272), P(606, 212), stroke: dash)
  // 底部小凸榫
  draw.line(P(610, 288), P(612, 296), P(648, 298), P(652, 288), stroke: ln)

  // ================= 比例尺 =================
  let sx = 304
  let sy = 345
  draw.rect(P(sx, sy), P(sx + 75, sy + 12), fill: ink, stroke: none)
  draw.rect(P(sx + 25, sy), P(sx + 50, sy + 12), fill: white, stroke: none)
  draw.rect(P(sx, sy), P(sx + 75, sy + 12), fill: none, stroke: ln)
  draw.content(P(sx, sy - 14), text(size: 10pt)[0], anchor: "center")
  draw.content(P(sx + 82, sy - 14), text(size: 10pt)[3 cm], anchor: "west")

  // 左上/右侧小刻度短线
  draw.line(P(232, 3), P(260, 3), stroke: ln)
  draw.line(P(488, 3), P(516, 3), stroke: ln)
  draw.line(P(232, 286), P(260, 286), stroke: ln)
  draw.line(P(488, 286), P(516, 286), stroke: ln)
})