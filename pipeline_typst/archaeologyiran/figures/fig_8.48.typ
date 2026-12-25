// =====================================================================
// 图 8.48 —— 石构遗迹与铜器窖藏
// 原图：figures/fig_8.48.jpg（935×381）
// 左：石墙平面与 A–A'、B–B' 剖面；中：石砌坑平面与剖面；
// 右：陶罐及铜器（1–7）。石料以灰阶多边形示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 935
#let H = 381
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.6pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let stone = rgb("#cfcfcf")
#let dstone = rgb("#9e9e9e")
#let thin = (paint: ink, thickness: 0.5pt)
#let lw = (paint: ink, thickness: 0.9pt)

#let rock(pts, col: stone) = draw.line(..pts.map(((x, y)) => P(x, y)), fill: col, stroke: thin, close: true)
#let lab(x, y, s, sz: 6.8pt) = draw.content(P(x, y), text(size: sz)[#s], anchor: "center")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧：石墙平面 =================
  // 外围石墙（带石缝）
  let wallpath = ((20, 20), (215, 16), (232, 36), (228, 168), (210, 184), (26, 186), (18, 170), (18, 34))
  draw.line(..wallpath.map(((x, y)) => P(x, y)), close: true, stroke: lw, fill: rgb("#dcdcdc"))
  // 石块纹理（多排错缝）
  for j in range(0, 6) {
    let y = 32 + j * 24
    draw.line(P(28, y), P(214, y), stroke: (paint: ink, thickness: 0.45pt))
    for i in range(0, 9) {
      let x = 34 + i * 22 + if calc.even(j) { 8 } else { 0 }
      if x < 218 { draw.line(P(x, y), P(x + 2, y + 24), stroke: (paint: rgb("#666666"), thickness: 0.4pt)) }
    }
  }
  // 右部凸出小室
  draw.rect(P(120, 56), P(188, 116), stroke: lw, fill: rgb("#eeeeee"))
  for i in range(4) { draw.line(P(120 + i * 17, 56), P(120 + i * 17, 116), stroke: (paint: ink, thickness: 0.4pt)) }
  for j in range(3) { draw.line(P(120, 56 + j * 20), P(188, 56 + j * 20), stroke: (paint: ink, thickness: 0.4pt)) }
  // 线 A-A' 与 B-B'
  draw.line(P(20, 100), P(240, 100), stroke: (paint: ink, thickness: 0.6pt, dash: (5pt, 3pt)))
  draw.line(P(60, 10), P(160, 196), stroke: (paint: ink, thickness: 0.6pt, dash: (5pt, 3pt)))
  lab(14, 100, "A"); lab(244, 100, "A′")
  lab(56, 8, "B"); lab(164, 202, "B′")
  // 指北针、比例尺
  draw.line(P(300, 30), P(300, 10), stroke: lw); draw.line(P(300, 10), P(294, 20), P(300, 18), P(306, 20), close: true, fill: ink, stroke: thin)
  lab(300, 40, "N", sz: 7.4pt)
  for (i, s) in ((0, "0"), (1, "1")) {
    draw.line(P(240 + i * 30, 190), P(240 + i * 30, 196), stroke: thin)
    draw.content(P(240 + i * 30, 204), text(size: 6.0pt)[#s], anchor: "center")
  }
  draw.content(P(270, 204), text(size: 6.0pt)[m], anchor: "center")

  // A-A' 剖面
  lab(60, 216, "A", sz: 7.0pt); lab(240, 216, "A′", sz: 7.0pt)
  draw.line(P(68, 224), P(236, 224), stroke: lw)
  // 剖面石块
  for i in range(6) {
    let x = 70 + i * 28
    rock(((x, 224), (x + 24, 224), (x + 25, 246), (x + 2, 248)))
  }
  draw.line(P(68, 250), P(238, 250), stroke: lw)
  lab(150, 262, "0", sz: 5.8pt); lab(200, 262, "1 m", sz: 5.8pt)
  // B-B' 剖面
  lab(300, 216, "B", sz: 7.0pt); lab(390, 216, "B′", sz: 7.0pt)
  draw.line(P(308, 224), P(384, 224), stroke: lw)
  rock(((310, 224), (336, 224), (338, 248), (312, 250)))
  rock(((338, 224), (366, 224), (368, 244), (340, 248)))
  rock(((366, 224), (382, 224), (382, 250), (368, 244)))
  draw.line(P(308, 252), P(384, 252), stroke: lw)

  // ================= 中部：石砌坑平面与剖面 =================
  // 平面（圆角方形石围）
  draw.rect(P(420, 22), P(560, 160), stroke: lw, fill: rgb("#f0f0f0"))
  // 石砌边框
  for i in range(8) {
    let t = i / 7
    rock(((420 + t * 140, 22), (420 + t * 140 + 17, 22), (420 + t * 140 + 17, 44), (420 + t * 140, 44)))
    rock(((420 + t * 140, 138), (420 + t * 140 + 17, 138), (420 + t * 140 + 17, 160), (420 + t * 140, 160)))
  }
  for j in range(5) {
    rock(((420, 44 + j * 19), (442, 44 + j * 19), (442, 62 + j * 19), (420, 62 + j * 19)))
    rock(((538, 44 + j * 19), (560, 44 + j * 19), (560, 62 + j * 19), (538, 62 + j * 19)))
  }
  // 内部器物与编号
  draw.circle(P(470, 70), radius: 12 * u, stroke: lw); lab(470, 70, "1", sz: 6.4pt)
  draw.circle(P(510, 66), radius: 8 * u, stroke: thin); lab(510, 66, "2", sz: 6.2pt)
  draw.circle(P(492, 110), radius: 13 * u, stroke: lw); lab(492, 110, "3", sz: 6.4pt)
  draw.line(P(520, 98), P(542, 96), stroke: lw); lab(530, 108, "4", sz: 6.2pt)
  draw.line(P(526, 116), P(546, 122), stroke: lw); lab(536, 130, "5", sz: 6.2pt)
  draw.circle(P(466, 130), radius: 8 * u, stroke: thin); lab(466, 140, "6", sz: 6.2pt)
  lab(520, 140, "7", sz: 6.2pt)
  // 剖面 A'
  lab(416, 182, "A′", sz: 7.0pt); lab(566, 182, "B′", sz: 7.0pt)
  draw.line(P(424, 190), P(560, 190), stroke: lw)
  for i in range(5) {
    let x = 428 + i * 26
    rock(((x, 190), (x + 22, 190), (x + 23, 208), (x + 2, 210)), col: dstone)
  }
  // 器物剖面
  draw.line(P(444, 190), P(440, 176), P(458, 168), P(468, 180), P(466, 190), stroke: lw)
  draw.line(P(510, 190), P(506, 178), P(520, 174), P(526, 186), P(524, 190), stroke: lw)
  draw.line(P(488, 190), P(484, 170), P(498, 168), P(502, 190), stroke: lw)
  lab(480, 218, "A′–B′", sz: 6.2pt)

  // ================= 右侧：陶罐与铜器 =================
  // 罐 1（大陶罐）
  draw.line(P(660, 110), P(644, 98), P(640, 78), P(650, 62), P(648, 48), P(660, 44), P(672, 48), P(670, 62), P(680, 78), P(676, 98), P(660, 110), close: true, stroke: lw, fill: rgb("#ededed"))
  draw.line(P(654, 62), P(666, 62), stroke: thin)
  lab(660, 124, "1", sz: 7.0pt)
  // 2 铜刀
  draw.line(P(700, 60), P(760, 48), P(762, 56), P(706, 70), close: true, stroke: lw, fill: rgb("#e0e0e0"))
  lab(732, 46, "2", sz: 7.0pt)
  // 3 铜针/锥
  draw.line(P(710, 100), P(770, 86), stroke: lw); draw.line(P(770, 86), P(764, 90), stroke: thin)
  lab(742, 96, "3", sz: 7.0pt)
  // 4 铜凿
  draw.rect(P(700, 118), P(748, 126), stroke: lw, fill: rgb("#eaeaea")); draw.line(P(748, 118), P(770, 122), P(748, 126), stroke: lw)
  lab(736, 138, "4", sz: 7.0pt)
  // 5 铜斧
  draw.line(P(690, 170), P(730, 156), P(748, 168), P(744, 194), P(720, 188), P(708, 196), P(694, 186), close: true, stroke: lw, fill: rgb("#dedede"))
  lab(720, 206, "5", sz: 7.0pt)
  // 6 铜镞
  draw.line(P(800, 40), P(810, 58), P(804, 74), P(798, 58), close: true, stroke: lw)
  lab(812, 54, "6", sz: 7.0pt)
  // 7 铜针
  draw.line(P(800, 100), P(802, 140), stroke: lw); draw.circle(P(802, 96), radius: 4 * u, stroke: thin)
  lab(812, 122, "7", sz: 7.0pt)
  // 比例尺 10 cm
  draw.line(P(690, 300), P(810, 300), stroke: lw)
  lab(690, 314, "0", sz: 6.2pt); lab(810, 314, "10 cm", sz: 6.2pt)
  for (i, s) in ((0, "0"), (1, "1 m")) {
    draw.line(P(680 + i * 80, 340), P(680 + i * 80, 346), stroke: thin)
    draw.content(P(680 + i * 80, 354), text(size: 6.0pt)[#s], anchor: "center")
  }
})