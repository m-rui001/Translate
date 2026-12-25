// =====================================================================
// 图 8.40 —— 彩陶盘、高足杯与铜器组合（1–8）
// 原图：figures/fig_8.40.jpg（631×758）
// 1 高足杯；2 彩陶盘（俯视 + 侧视）；3、4 彩陶罐；5 纹饰展开带；
// 6 小罐剖面；7 铜针/镞；8 铜匕首/Mace-pin。附 0–10 cm、0–20 cm 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 631
#let H = 758
#let u = 11.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.4pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let gray = rgb("#e4e4e4")
#let thin = (paint: ink, thickness: 0.6pt)
#let lw = (paint: ink, thickness: 1.1pt)

#let lab(x, y, s, sz: 7.0pt) = draw.content(P(x, y), text(size: sz)[#s], anchor: "center")
// 对称罐体：右半轮廓points + 左半
#let sym(pts, fill: gray) = {
  let x0 = pts.first().at(0)
  let full = pts + pts.rev().map(p => (2 * x0 - p.at(0), p.at(1)))
  draw.line(..full.map(((x, y)) => P(x, y)), fill: fill, stroke: lw, close: true)
}
// 水平纹饰带
#let band(x1, x2, y, h, kind: "锯齿") = {
  draw.rect(P(x1, y), P(x2, y + h), fill: ink, stroke: none)
  let n = int((x2 - x1) / 12)
  for i in range(n) {
    let xx = x1 + i * 12 + 3
    if kind == "锯齿" { draw.line(P(xx, y + h), P(xx + 4, y + 2), P(xx + 8, y + h), stroke: (paint: white, thickness: 0.7pt)) }
    else if kind == "tri" { draw.line(P(xx, y + h), P(xx + 6, y + 2), P(xx + 12, y + h), fill: white, stroke: none, close: true) }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 1 高足杯 =================
  draw.line(P(90, 30), P(60, 34), P(54, 48), P(62, 62), P(78, 68), P(82, 150), P(76, 250), P(60, 292), P(40, 310), P(40, 318), P(140, 318), P(140, 310), P(120, 292), P(104, 250), P(108, 150), P(112, 68), P(128, 62), P(136, 48), P(130, 34), P(100, 30), close: true, fill: gray, stroke: lw)
  // 杯身横线
  for y in (90, 115, 140, 165, 190, 215, 240, 265) { draw.line(P(82, y), P(106, y), stroke: thin) }
  lab(160, 180, "1")
  // 比例尺 0–10 cm（左上）
  draw.line(P(20, 350), P(24, 430), stroke: lw)
  for i in range(5) { draw.line(P(14 + i * 2, 350 + i * 20), P(24, 350 + i * 20), stroke: thin) }
  draw.content(P(10, 350), text(size: 5.8pt)[0], anchor: "east")
  draw.content(P(8, 430), text(size: 5.8pt)[10 cm], anchor: "east")

  // ================= 2 大陶盘（俯视） =================
  draw.circle(P(310, 110), radius: (150 * u, 76 * u), fill: gray, stroke: lw)
  draw.circle(P(310, 110), radius: (140 * u, 68 * u), stroke: thin)
  // 六个点状花纹椭圆
  for (x, y) in ((222, 84), (270, 82), (316, 82), (360, 86), (242, 128), (300, 130), (354, 130)) {
    draw.circle(P(x, y), radius: (14 * u, 8 * u), stroke: thin)
    for i in range(3) { for j in range(2) { draw.circle(P(x - 8 + i * 8, y - 3 + j * 6), radius: 1.5 * u, fill: ink, stroke: none) } }
  }
  // 侧视（下）
  draw.line(P(160, 200), P(460, 200), P(455, 214), P(430, 220), P(400, 220), P(396, 240), P(386, 256), P(366, 256), P(356, 240), P(352, 220), P(330, 218), P(320, 236), P(300, 236), P(290, 218), P(266, 218), P(258, 244), P(238, 250), P(220, 244), P(212, 218), P(180, 212), P(160, 200), close: true, fill: gray, stroke: lw)
  lab(400, 262, "2")
  // 比例尺 0–20 cm
  draw.line(P(236, 198), P(336, 198), stroke: lw)
  draw.content(P(236, 190), text(size: 5.6pt)[0], anchor: "center")
  draw.content(P(286, 190), text(size: 5.6pt)[10], anchor: "center")
  draw.content(P(336, 190), text(size: 5.6pt)[20 cm], anchor: "center")

  // ================= 8 铜匕首与锥 =================
  // 匕首（左）
  draw.line(P(500, 34), P(516, 34), P(518, 76), P(526, 84), P(520, 90), P(512, 78), P(504, 78), P(496, 90), P(490, 84), P(498, 76), close: true, fill: gray, stroke: lw)
  draw.line(P(502, 90), P(508, 130), P(508, 176), P(504, 214), P(508, 176), P(514, 130), P(514, 90), stroke: lw)
  draw.circle(P(508, 212), radius: 4 * u, stroke: thin)
  // 锥（右）
  draw.line(P(540, 34), P(554, 40), P(556, 78), P(548, 92), P(544, 78), P(544, 40), close: true, fill: gray, stroke: lw)
  draw.line(P(550, 92), P(552, 180), P(550, 212), stroke: lw)
  lab(530, 240, "8")

  // ================= 5 纹饰展开带 =================
  // 左：硬折线纹
  draw.rect(P(206, 276), P(296, 330), fill: rgb("#f2f2f2"), stroke: lw)
  for i in range(5) { draw.line(P(214 + i * 16, 326), P(222 + i * 16, 282), P(230 + i * 16, 326), stroke: lw) }
  for y in (282, 326) { draw.line(P(206, y), P(296, y), stroke: lw) }
  lab(200, 326, "5")
  // 右：连续弧纹
  draw.rect(P(306, 276), P(470, 330), fill: rgb("#f2f2f2"), stroke: lw)
  for i in range(4) { draw.circle(P(330 + i * 38, 330), radius: (18 * u, 20 * u), stroke: lw); draw.circle(P(330 + i * 38, 330), radius: (9 * u, 10 * u), stroke: thin) }
  for i in range(12) { draw.line(P(310 + i * 13, 280), P(316 + i * 13, 296), stroke: thin) }

  // ================= 6 小罐 =================
  draw.line(P(330, 372), P(300, 380), P(294, 404), P(302, 430), P(330, 448), P(366, 430), P(374, 404), P(368, 380), P(330, 372), close: true, fill: gray, stroke: lw)
  draw.line(P(330, 372), P(320, 358), P(322, 348), P(330, 344), P(338, 348), P(340, 358), P(330, 372), stroke: lw)
  draw.line(P(300, 392), P(368, 392), stroke: thin); draw.line(P(298, 408), P(370, 408), stroke: thin)
  lab(394, 410, "6")

  // ================= 7 铜针/凿 =================
  draw.line(P(480, 350), P(590, 350), P(590, 360), P(550, 364), P(546, 420), P(536, 440), P(524, 440), P(520, 420), P(520, 362), P(480, 358), close: true, fill: gray, stroke: lw)
  draw.circle(P(564, 355), radius: 5 * u, stroke: thin)
  lab(474, 390, "7")

  // ================= 3 彩陶罐（左大） =================
  let p3 = ((150, 400), (170, 410), (182, 440), (176, 470), (190, 520), (210, 580), (210, 640), (190, 690), (160, 710), (140, 710))
  // 右半轮廓镜像（x0=150）
  let full3 = p3 + p3.rev().map(p => (300 - p.at(0), p.at(1)))
  draw.line(..full3.map(((x, y)) => P(x, y)), fill: gray, stroke: lw, close: true)
  // 左半纹饰带
  draw.line(P(160, 410), P(142, 420), P(138, 450), P(148, 468), stroke: lw)
  band(140, 205, 480, 14, kind: "tri"); band(138, 210, 520, 10, kind: "锯齿")
  band(142, 208, 560, 14, kind: "tri"); band(145, 205, 610, 12, kind: "锯齿")
  // 局部黑色三角/网纹
  draw.line(P(160, 440), P(180, 456), P(160, 472), P(146, 456), close: true, fill: ink, stroke: none)
  // 左半竖线纹
  for i in range(4) { draw.line(P(148 + i * 8, 590), P(148 + i * 8, 630), stroke: thin) }
  lab(214, 704, "3")

  // ================= 4 彩陶罐（右） =================
  let p4 = ((410, 500), (430, 510), (440, 540), (436, 570), (450, 620), (466, 680), (456, 720), (436, 740), (420, 740))
  let full4 = p4 + p4.rev().map(p => (820 - p.at(0), p.at(1)))
  draw.line(..full4.map(((x, y)) => P(x, y)), fill: gray, stroke: lw, close: true)
  draw.line(P(420, 500), P(412, 486), P(420, 478), P(436, 478), P(444, 486), P(436, 500), stroke: lw)
  // 纹饰
  band(412, 460, 610, 12, kind: "tri"); band(410, 468, 660, 12, kind: "锯齿")
  draw.line(P(422, 530), P(444, 548), P(422, 566), P(406, 548), close: true, fill: ink, stroke: none)
  for i in range(3) { draw.line(P(416 + i * 8, 572), P(416 + i * 8, 598), stroke: thin) }
  lab(474, 740, "4")
})