// =====================================================================
// 图 11.99 —— 发掘区平面图（含 F–J / 8–11 网格、主要墙体、灰坑与水井）
// 原图：figures/fig_11.99.jpg（606×414）
// 说明：左侧为图例（Key），中右部为方格网内的遗迹平面：粗灰带为墙体
//       （major wall / partition wall / bench），细线为塌落线/边界，
//       点线圆为灰坑（pit），同心圆为灶（oven），小石块群为石堆。
//       墙体位置按原图近似描绘。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 606
#let H = 414
#let u = 13.5 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 13.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.2pt, lang: "zh", region: "cn")

#let wallfill = rgb("#9e9e9e")
#let walledge = rgb("#6b6b6b")
#let benchfill = rgb("#c4c4c4")

// 粗墙带：矩形（x1,y1–x2,y2）
#let wrect(x1, y1, x2, y2, fill: wallfill) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: fill, stroke: (paint: walledge, thickness: 0.3pt))
}
// 斜墙带：四点闭合多边形
#let wpoly(pts, fill: wallfill) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  draw.line(..arr, close: true, fill: fill, stroke: (paint: walledge, thickness: 0.3pt))
}
// 细线
#let fl(pts, th: 0.4pt) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  draw.line(..arr, stroke: (paint: black, thickness: th))
}
// 文字
#let t(x, y, s, s1: 5.0pt, anchor: "center") = {
  draw.content(P(x, y), text(size: s1)[#s], anchor: anchor)
}
// 小石块
#let stone(x, y, r: 1.6) = {
  draw.circle(P(x, y), radius: r * u, fill: none, stroke: (paint: black, thickness: 0.35pt))
}
// 点线圆（灰坑）
#let pit(x, y, r) = {
  draw.circle(P(x, y), radius: r * u, fill: white, stroke: (paint: black, thickness: 0.55pt, dash: (1.4pt, 1.6pt)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 外边界与大轮廓 ----------------
  let bnd = (
    (8, 14), (92, 38), (98, 62), (140, 72), (150, 58), (188, 54), (212, 74),
    (250, 84), (300, 88), (330, 95), (332, 72), (318, 68), (320, 40), (345, 36),
    (350, 18), (376, 16), (380, 58), (400, 64), (402, 76), (452, 80), (456, 100),
    (505, 104), (530, 128), (550, 132), (550, 150), (590, 160), (590, 358),
    (520, 366), (440, 380), (340, 394), (250, 400), (140, 400), (120, 360),
    (146, 335), (150, 300), (180, 280), (190, 230), (190, 160), (140, 140),
    (95, 112), (60, 84), (30, 74), (8, 70),
  )
  fl(bnd, th: 0.65pt)

  // ---------------- 网格线（细虚线）与网格标注 ----------------
  let gxs = (190, 295, 400, 505)
  let gys = (150, 235, 312, 378)
  for x in gxs {
    fl(((x, 40), (x, 385)), th: 0.3pt)
  }
  for y in gys {
    fl(((150, y), (590, y)), th: 0.3pt)
  }
  // 列标号
  t(10, 12, "E8", s1: 5.6pt)
  t(90, 24, "F8", s1: 5.6pt)
  t(192, 34, "G8", s1: 5.6pt)
  t(305, 48, "H8", s1: 5.6pt)
  t(410, 60, "I8", s1: 5.6pt)
  t(510, 78, "J8", s1: 5.6pt)
  t(90, 112, "F9", s1: 5.6pt)
  t(195, 100, "G9", s1: 5.6pt)
  t(305, 102, "H9", s1: 5.6pt)
  t(410, 102, "I9", s1: 5.6pt)
  t(512, 102, "J9", s1: 5.6pt)
  t(80, 212, "F10", s1: 5.6pt)
  t(195, 205, "G10", s1: 5.6pt)
  t(305, 205, "H10", s1: 5.6pt)
  t(410, 205, "I10", s1: 5.6pt)
  t(512, 205, "J10", s1: 5.6pt)
  t(80, 307, "F11", s1: 5.6pt)
  t(195, 307, "G11", s1: 5.6pt)
  t(305, 310, "H11", s1: 5.6pt)
  t(410, 312, "I11", s1: 5.6pt)
  t(512, 312, "J11", s1: 5.6pt)

  // ---------------- 主要墙体 ----------------
  // E8/F8 上部
  wrect(10, 48, 92, 56)
  wrect(18, 58, 26, 70)
  wrect(50, 58, 58, 78)
  wpoly(((92, 38), (100, 38), (100, 62), (140, 72), (140, 80), (92, 68)))
  // G8 顶部斜墙与短墙
  wpoly(((248, 52), (300, 68), (298, 80), (246, 64)))
  wrect(300, 78, 332, 86)
  wrect(320, 40, 328, 72)
  wrect(350, 18, 358, 52, fill: benchfill)
  wrect(376, 16, 384, 58, fill: benchfill)
  wrect(345, 48, 376, 56, fill: benchfill)
  wrect(386, 58, 402, 66)
  // H8/I8 上部房间
  wrect(402, 76, 408, 130)
  wrect(402, 122, 452, 130)
  wrect(450, 80, 458, 130)
  wrect(456, 100, 505, 108)
  wrect(505, 108, 512, 130)
  wrect(520, 128, 550, 136)
  wrect(550, 132, 558, 158)
  wrect(560, 158, 590, 166)
  // H8 中部大墙体
  wrect(332, 88, 408, 98)
  wrect(350, 96, 358, 142)
  wrect(350, 134, 402, 143)
  wrect(396, 134, 404, 170)
  wrect(420, 130, 428, 170)
  // I9 房间
  wrect(458, 138, 466, 200)
  wrect(466, 138, 520, 146)
  wrect(520, 138, 528, 190)
  wrect(470, 192, 528, 200)
  wrect(500, 170, 508, 200)
  // J9/J10 右部
  wpoly(((528, 190), (592, 200), (592, 210), (528, 200)))
  wrect(560, 210, 592, 220)
  // G9 中部
  wrect(196, 148, 296, 156)
  wrect(252, 158, 296, 166, fill: benchfill)
  wrect(248, 96, 256, 162)
  wrect(296, 96, 304, 166)
  // H9 灰坑与隔墙
  wrect(332, 150, 340, 188)
  wrect(384, 156, 392, 188)
  // G10 左中部
  wrect(60, 168, 68, 236)
  wrect(100, 168, 188, 176)
  wrect(140, 140, 148, 176)
  wrect(92, 200, 100, 236)
  wrect(126, 200, 134, 236)
  wrect(100, 232, 134, 240)
  // F10 房间与长凳
  wrect(60, 250, 110, 258)
  wrect(60, 258, 68, 300)
  wrect(102, 258, 110, 300)
  wrect(70, 290, 104, 298, fill: benchfill)
  // G10/G11
  wrect(188, 176, 196, 280)
  wrect(188, 270, 262, 278)
  wrect(254, 230, 262, 278)
  wrect(214, 230, 254, 238, fill: benchfill)
  // H10 大墙
  wrect(300, 196, 332, 204)
  wrect(332, 196, 340, 270)
  wrect(300, 262, 404, 270)
  wrect(396, 240, 404, 270)
  // I10 右部
  wrect(430, 200, 438, 258)
  wrect(430, 250, 462, 258)
  wrect(466, 200, 474, 240)
  wrect(474, 232, 510, 240)
  wrect(508, 200, 516, 260)
  wrect(516, 200, 560, 208)
  wrect(552, 208, 560, 262)
  // H11 与 I11 下部
  wrect(300, 300, 364, 308)
  wrect(356, 270, 364, 340)
  wrect(300, 300, 308, 340)
  wrect(250, 338, 400, 346)
  wrect(394, 320, 402, 390)
  wrect(340, 386, 448, 394)
  wrect(440, 350, 448, 394)
  // G11 下部
  wrect(74, 358, 84, 396)
  wrect(76, 378, 98, 386)
  wrect(100, 340, 108, 396)
  wrect(180, 346, 250, 354)
  wrect(212, 354, 220, 396)
  // F11 左下房间
  wrect(10, 276, 60, 284)
  wrect(20, 306, 60, 314)
  wrect(20, 284, 28, 380)
  wrect(52, 284, 60, 340)
  wrect(10, 380, 100, 388)
  wrect(30, 360, 54, 368, fill: benchfill)
  wrect(74, 356, 96, 382)
  // 石砌小结构（左下）
  for i in range(0, 4) {
    for j in range(0, 4) {
      draw.circle(P(78 + i * 5.0 + (if calc.odd(j) {5} else {0}), 360 + j * 5.5), radius: 2.0 * u, fill: none, stroke: (paint: black, thickness: 0.35pt))
    }
  }
  wrect(72, 354, 98, 384, fill: none)

  // 底部斜切边界（细线）
  fl(((10, 400), (180, 360), (260, 400)), th: 0.4pt)
  fl(((260, 400), (380, 392), (445, 380)), th: 0.4pt)

  // ---------------- 细部：灰坑、水井、石块群 ----------------
  pit(360, 232, 11)
  pit(400, 236, 6)
  // 水井（well 注记）
  draw.circle(P(352, 300), radius: 13 * u, fill: white, stroke: (paint: black, thickness: 0.55pt))
  t(352, 300, "井", s1: 5.6pt)
  // B15 编号与圆形遗迹
  draw.circle(P(108, 190), radius: 6 * u, fill: white, stroke: (paint: black, thickness: 0.6pt))
  fl(((108, 196), (112, 204)), th: 0.4pt)
  t(112, 212, "B15", s1: 5.8pt)
  // 右下石块群
  let st = ((404, 286), (410, 292), (418, 290), (424, 296), (430, 292), (438, 298),
            (414, 302), (422, 306), (432, 304), (440, 308), (420, 312), (428, 316),
            (436, 318), (446, 314), (452, 320), (460, 318), (466, 324), (472, 320),
            (430, 326), (438, 330), (448, 326), (456, 332), (464, 328))
  for p in st { stone(p.at(0), p.at(1)) }
  // 左上与右侧零散石块
  for p in ((396, 60), (388, 66), (405, 70), (566, 300), (572, 306), (580, 302)) {
    stone(p.at(0), p.at(1))
  }

  // ---------------- 指北针与比例尺 ----------------
  draw.line(P(348, 368), P(341, 386), P(348, 380), P(355, 386), close: true, fill: black, stroke: none)
  t(348, 396, "N", s1: 6.4pt)
  let sx = 432
  let sy = 372
  let seg = 12
  for i in range(0, 8) {
    let f = if i == 0 { white } else if i <= 2 { white } else { if calc.even(i) { black } else { white } }
    draw.rect(P(sx + i * seg, sy), P(sx + (i + 1) * seg, sy + 5), fill: f, stroke: (paint: black, thickness: 0.4pt))
  }
  t(sx, sy - 8, "0", s1: 5.2pt)
  t(sx + 4 * seg, sy - 8, "5", s1: 5.2pt)
  t(sx + 8 * seg, sy - 8, "10 m", s1: 5.2pt)

  // ---------------- 左侧图例 KEY ----------------
  t(38, 120, "KEY", s1: 6.0pt, anchor: "west")
  // major wall：折线粗墙符号
  fl(((24, 138), (32, 146), (30, 162), (38, 170)), th: 1.3pt)
  t(54, 156, "主墙", s1: 4.8pt, anchor: "west")
  // partition wall：斜线填充条
  draw.rect(P(22, 180), P(44, 188), fill: white, stroke: (paint: black, thickness: 0.4pt))
  for i in range(0, 5) {
    fl(((25 + i * 4, 188), (28 + i * 4, 180)), th: 0.35pt)
  }
  t(54, 184, "隔墙", s1: 4.8pt, anchor: "west")
  // stones：石块群
  for p in ((24, 206), (30, 204), (27, 211), (33, 210)) {
    draw.circle(P(p.at(0), p.at(1)), radius: 3.2 * u, fill: rgb("#8a8a8a"), stroke: (paint: rgb("#555555"), thickness: 0.35pt))
  }
  t(54, 208, "石块", s1: 4.8pt, anchor: "west")
  // mud-bricks：小方块
  for p in ((24, 232), (32, 228), (36, 236), (28, 240)) {
    draw.line(P(p.at(0) - 4, p.at(1) - 3), P(p.at(0) + 4, p.at(1) - 3), P(p.at(0) + 4, p.at(1) + 3), P(p.at(0) - 4, p.at(1) + 3), close: true, fill: white, stroke: (paint: black, thickness: 0.4pt))
  }
  t(54, 234, "泥砖", s1: 4.8pt, anchor: "west")
  // platform or bench：U 形
  fl(((24, 258), (24, 276), (42, 276), (42, 258)), th: 0.8pt)
  t(54, 267, "平台 或 台", s1: 4.8pt, anchor: "west")
  // storage bin：弧形
  fl(((26, 292), (38, 292), (44, 300), (38, 310), (26, 310)), th: 0.8pt)
  fl(((30, 296), (40, 296), (42, 302), (32, 306)), th: 0.5pt)
  t(54, 300, "储物仓", s1: 4.8pt, anchor: "west")
  // oven：同心圆
  draw.circle(P(32, 326), radius: 7 * u, fill: rgb("#cfcfcf"), stroke: (paint: black, thickness: 0.5pt))
  draw.circle(P(32, 326), radius: 3 * u, fill: white, stroke: (paint: black, thickness: 0.45pt))
  t(54, 326, "烤炉", s1: 4.8pt, anchor: "west")
  // burnt surface：小点簇
  for p in ((28, 342), (32, 340), (35, 344), (30, 346), (33, 348)) {
    draw.circle(P(p.at(0), p.at(1)), radius: 1.1 * u, fill: rgb("#777777"), stroke: none)
  }
  t(54, 344, "烧土面", s1: 4.8pt, anchor: "west")
  // pit：点线圆
  pit(32, 364, 8)
  t(54, 364, "坑", s1: 4.8pt, anchor: "west")

  // 图例下方比例尺 0–5 m
  let kx = 14
  let ky = 390
  draw.line(P(kx, ky), P(kx + 104, ky), stroke: (paint: black, thickness: 0.55pt))
  for i in range(0, 6) {
    let xx = kx + i * 104 / 5.0
    draw.line(P(xx, ky - 4), P(xx, ky + 4), stroke: (paint: black, thickness: 0.5pt))
    t(xx, ky - 10, str(i), s1: 4.8pt)
  }
  t(kx + 104 + 4, ky - 10, "m", s1: 4.8pt, anchor: "west")
  t(kx + 52, ky + 10, "比例尺", s1: 4.8pt)


})