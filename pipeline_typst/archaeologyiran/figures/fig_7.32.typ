// =====================================================================
// 图 7.32 —— 泰佩·叶海亚（Tepe Yahya）Period IVC 原始埃兰泥板分布
// 原图：figures/fig_7.32.jpg（423×572）
// 上半为 Area A–E：探沟 TY 21–27 与房间 1a/1b/2/3/4 等分布，
// 橙色方块为原始埃兰泥板（Proto-Elamite tablet），棕色为空白泥板；
// 下半为 Area F–H（Rooms 5–7）与 TY 8–18；附 0–5 m 比例尺与指北针。
// 石墙以双线 + 短横纹理示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 423
#let H = 572
#let u = 10.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 10.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.4pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let wall = rgb("#777777")
#let orange = rgb("#d98a2b")
#let brown = rgb("#8f5b2a")
#let thin = (paint: ink, thickness: 0.45pt)

// 石墙带（双线 + 短横缝）
#let wallseg(pts, th: 7) = {
  draw.line(..pts.map(((x, y)) => P(x, y)), stroke: (paint: wall, thickness: th * u * 1cm, cap: "butt", join: "round"))
  // 浅色砖缝
  for i in range(1, pts.len()) {
    let (x1, y1) = pts.at(i - 1); let (x2, y2) = pts.at(i)
    let len = calc.sqrt((x2 - x1) * (x2 - x1) + (y2 - y1) * (y2 - y1))
    let n = int(len / 7)
    for k in range(n) {
      let t = (k + 0.5) / n
      let x = x1 + (x2 - x1) * t; let y = y1 + (y2 - y1) * t
      draw.line(P(x - 2.5, y - 2.5), P(x + 2.5, y + 2.5), stroke: (paint: rgb("#dddddd"), thickness: 0.55pt))
      draw.line(P(x - 2.5, y + 2.5), P(x + 2.5, y - 2.5), stroke: (paint: rgb("#dddddd"), thickness: 0.55pt))
    }
  }
}
// 泥板标记
#let tablet(x, y, lab) = {
  draw.rect(P(x - 5, y - 4), P(x + 5, y + 4), fill: orange, stroke: thin)
  draw.content(P(x - 8, y), text(size: 5.0pt)[#lab], anchor: "east")
}
#let blank(x, y) = draw.rect(P(x - 5, y - 3), P(x + 5, y + 3), fill: brown, stroke: thin)
#let area(x, y, s, sz: 6.4pt) = draw.content(P(x, y), text(size: sz)[#s], anchor: "center")
#let room(x, y, s, sz: 5.6pt) = draw.content(P(x, y), text(size: sz)[#s], anchor: "center")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 标题 =================
  draw.content(P(14, 16), text(size: 9.0pt, weight: "bold")[泰佩·叶海亚 时期 IVC], anchor: "west")
  draw.content(P(14, 30), text(size: 7.0pt, weight: "bold")[Distribution 的  原埃兰 与 空白泥板], anchor: "west")

  // ================= 图例 =================
  tablet(26, 54, "TY 20"); draw.content(P(34, 54), text(size: 5.0pt)[原埃兰泥板], anchor: "west")
  blank(26, 74); draw.content(P(34, 74), text(size: 5.0pt)[空白泥板], anchor: "west")
  // 指北针
  draw.line(P(150, 84), P(172, 34), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(172, 34), P(160, 48), P(170, 46), P(176, 54), close: true, fill: ink, stroke: thin)
  draw.content(P(164, 96), text(size: 6.0pt)[N], anchor: "center")
  // 比例尺 0–5 m
  draw.line(P(64, 120), P(160, 120), stroke: (paint: ink, thickness: 0.8pt))
  for i in range(6) { draw.line(P(64 + i * 19.2, 115), P(64 + i * 19.2, 125), stroke: thin) }
  draw.content(P(64, 110), text(size: 5.2pt)[0], anchor: "center")
  draw.content(P(160, 110), text(size: 5.2pt)[5 m], anchor: "center")

  // ================= 网格/分区线 =================
  draw.line(P(4, 4), P(418, 4), stroke: thin); draw.line(P(4, 4), P(4, 568), stroke: thin); draw.line(P(418, 4), P(418, 568), stroke: thin); draw.line(P(4, 568), P(418, 568), stroke: thin)
  // 水平分区线（虚）
  draw.line(P(4, 232), P(418, 232), stroke: (paint: ink, thickness: 0.4pt, dash: (5pt, 4pt)))
  draw.line(P(4, 426), P(418, 426), stroke: (paint: ink, thickness: 0.4pt, dash: (5pt, 4pt)))
  // 竖向分栏（A/B/C；W/E；H）
  draw.line(P(196, 4), P(196, 568), stroke: thin)
  draw.line(P(304, 4), P(304, 568), stroke: thin)
  // 分区字母
  draw.content(P(205, 18), text(size: 10pt, weight: "bold")[A], anchor: "center")
  draw.content(P(312, 18), text(size: 6.0pt)[区 A], anchor: "center")
  draw.content(P(20, 232), text(size: 10pt, weight: "bold")[BW], anchor: "center")
  draw.content(P(205, 238), text(size: 10pt, weight: "bold")[B], anchor: "center")
  draw.content(P(20, 436), text(size: 10pt, weight: "bold")[CW], anchor: "center")
  draw.content(P(205, 436), text(size: 10pt, weight: "bold")[C], anchor: "center")
  draw.content(P(380, 470), text(size: 6.0pt)[区 H], anchor: "center")

  // ================= 上半：Area A/B/C =================
  // Area A 弧形石墙/建筑
  wallseg(((206, 32), (250, 22), (300, 26), (340, 46), (350, 86), (336, 112)), th: 6)
  wallseg(((220, 40), (256, 32), (292, 34)), th: 4)
  area(350, 90, "区 A")
  wallseg(((270, 70), (330, 66), (360, 84)), th: 5)
  // 右上角弧形支墙
  wallseg(((384, 30), (410, 50), (414, 96), (402, 130), (390, 160)), th: 7)

  // Area B
  wallseg(((206, 84), (240, 80), (280, 92), (300, 120), (298, 160)), th: 6)
  wallseg(((230, 96), (260, 96), (280, 116)), th: 4)
  area(240, 108, "区 B")
  tablet(280, 84, "TY 21"); tablet(260, 84, "TY 27")
  // Area C
  wallseg(((300, 104), (330, 120), (350, 150), (350, 190)), th: 5)
  tablet(352, 132, "TY 26")
  area(310, 160, "区 C")
  // Area D
  area(276, 186, "区 D")
  // 斜向主石墙（Area D/E 分隔）
  wallseg(((206, 200), (250, 180), (300, 170), (360, 176), (404, 196), (412, 230)), th: 8)
  wallseg(((206, 208), (248, 190), (300, 182), (360, 188), (400, 208), (410, 242)), th: 5)
  // 右侧梳状房间/石墙
  for i in range(5) {
    let x = 338 + i * 14
    wallseg(((x, 180), (x + 8, 200)), th: 5)
    wallseg(((x, 200), (x + 10, 226)), th: 5)
  }
  tablet(350, 180, "TY 24"); tablet(390, 192, "TY 14"); tablet(392, 214, "TY 13"); tablet(370, 226, "TY 10"); tablet(342, 210, "TY 23"); tablet(356, 236, "TY 16")
  area(388, 190, "区 E")
  // 内部房间
  room(240, 206, "房间 1a"); room(262, 196, "房间 1b")
  wallseg(((206, 214), (230, 240), (260, 246), (290, 232)), th: 6)
  wallseg(((282, 190), (310, 210), (310, 240), (330, 250)), th: 5)
  tablet(232, 244, "TY 11, 14, 15, 17, 21"); tablet(250, 218, "")
  // 下方房间 2/3/4
  room(320, 274, "房间 2"); room(334, 300, "房间 3"); room(380, 294, "房间 4")
  wallseg(((240, 250), (270, 270), (310, 270), (350, 284)), th: 6)
  wallseg(((232, 272), (222, 300), (210, 320)), th: 5)
  room(260, 296, "房间 3")
  wallseg(((300, 284), (312, 312), (334, 320), (350, 322)), th: 5)
  tablet(252, 276, "TY 6"); tablet(290, 298, "TY 15")

  // ================= 下半：Area F / Rooms 5–7 =================
  wallseg(((30, 250), (80, 240), (130, 248), (180, 262), (200, 286)), th: 7)
  wallseg(((40, 262), (90, 254), (136, 262), (178, 276)), th: 5)
  // 房间 7
  wallseg(((46, 286), (76, 290), (76, 320), (100, 336), (150, 342), (190, 356)), th: 6)
  wallseg(((56, 300), (70, 302), (70, 326)), th: 5)
  room(56, 276, "房间 7")
  room(142, 390, "房间 5")
  wallseg(((110, 344), (160, 356), (196, 372)), th: 5)
  area(50, 318, "区 F", sz: 6.4pt)

  // ʻBlank Tabletsʼ + TY 18 区域
  wallseg(((184, 400), (214, 402), (236, 416)), th: 5)
  tablet(222, 416, "TY 18"); blank(220, 436); draw.content(P(228, 436), text(size: 5.0pt)[空白泥板], anchor: "west")
  // Room 6
  room(290, 352, "房间 6")
  wallseg(((304, 330), (360, 330), (384, 344)), th: 6)
  wallseg(((310, 344), (362, 346), (390, 360)), th: 5)
  // 右侧斜墙带（Room 4/6 外）
  wallseg(((306, 280), (350, 322), (386, 330), (410, 360)), th: 7)
  wallseg(((310, 288), (348, 332), (384, 340), (406, 370)), th: 5)

  // Area G 空白区 + 岩层轮廓
  area(200, 374, "区 G")
  draw.line(P(8, 360), P(26, 360), P(46, 392), P(64, 450), P(84, 480), P(100, 520), P(170, 540), P(190, 500), P(210, 440), P(230, 410), P(250, 430), P(270, 470), P(290, 500), P(300, 560), stroke: (paint: ink, thickness: 0.9pt))
  // C 区下方斜墙（Area H）
  for i in range(7) { wallseg(((260 + i * 18, 448), (272 + i * 18, 480)), th: 6) }
  wallseg(((250, 440), (320, 442), (380, 462), (410, 500)), th: 5)
})