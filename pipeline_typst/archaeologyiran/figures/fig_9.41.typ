// =====================================================================
// 图 9.41 —— 遗址地形与分区图（左）+ 发掘区航拍照片 2–6（右）
// 原图：figures/fig_9.41.jpg（1055×1106）
// 说明：左为等高线地形图，含方格坐标网与字母分区（A–T），并以颜色标示：
//   紫色 = Monumental area（纪念性建筑区）、Central quarters（中部居住区）、
//   Residential area（居住区）；绿色 = Craftsmen quarters（工匠区）；
//   灰色 = Graveyard area（墓地）；粉红 = Industrial areas（手工业区）；
//   另注 Burnt building area（焚毁建筑区）。右列 5 幅发掘航拍照片编号 2–6。
//   底部：指北针与 0–500 m 比例尺。图中各名称旁有引线箭头指向对应区域。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1055
#let H = 1106
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let contour = rgb("#8e8e8e")
#let gridc = rgb("#6e6e6e")
#let purp = rgb("#c6c4e2")
#let purpd = rgb("#8e8cb8")
#let grn = rgb("#b8cbb4")
#let grnd = rgb("#7a9478")
#let gry = rgb("#a8a8a6")
#let gryd = rgb("#6e6e6c")
#let pink = rgb("#e6b8a8")
#let pinkd = rgb("#b88472")

// 标注文字（居中）
#let txt(x, y, s, sz: 12pt) = draw.content(P(x, y), text(size: sz)[#s], anchor: "center")
// 带箭头引线
#let arrow(x1, y1, x2, y2) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: ink, thickness: 1.2pt))
  // 箭头（在终点）
  let dx = x2 - x1
  let dy = y2 - y1
  let L = calc.sqrt(dx * dx + dy * dy)
  if L > 0.1 {
    let ux = dx / L
    let uy = dy / L
    let px = -uy
    let py = ux
    let a = 13
    let b = 4.5
    draw.line(P(x2, y2), P(x2 - ux * a + px * b, y2 - uy * a + py * b),
      P(x2 - ux * a - px * b, y2 - uy * a - py * b), close: true, fill: ink, stroke: none)
  }
}
// 区域多边形（半透明填色 + 描边）
#let zone(pts, fill, stroke) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true,
    fill: fill.transparentize(60%), stroke: (paint: stroke, thickness: 0.8pt))
}
// 等高线波状闭合环
#let contourRing(cx, cy, rx, ry, n: 18, noise: 0.16, seed: 1.0) = {
  let pts = ()
  for k in range(n) {
    let a = k * 2 * calc.pi / n
    let f = 1 + noise * calc.sin(3 * a + seed) + noise * 0.6 * calc.cos(5 * a + seed * 2.3)
    pts.push((cx + rx * f * calc.cos(a), cy + ry * f * calc.sin(a)))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, stroke: (paint: contour, thickness: 0.4pt))
}
// 航拍照片（土色底 + 墙迹）
#let photo(x0, y0, x1, y1, num, variant: 1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#b49a70"), stroke: none)
  // 土色斑驳
  for i in range(14) {
    let fx = calc.fract(i * 0.6180339 + 0.23 + variant * 0.1)
    let fy = calc.fract(i * 0.7548776 + 0.31 + variant * 0.07)
    draw.circle(P(x0 + fx * (x1 - x0), y0 + fy * (y1 - y0)), radius: (12 + 16 * calc.fract(i * 0.3)) * u,
      fill: if calc.even(i) { rgb("#a28458") } else { rgb("#c6ac80") }, stroke: none)
  }
  let cx = (x0 + x1) / 2
  let cy = (y0 + y1) / 2
  let w = x1 - x0
  let h = y1 - y0
  if variant == 1 {
    // 大面积长条墙基网格（照片 2）
    for k in range(5) {
      draw.line(P(x0 + w * 0.12, y0 + h * (0.2 + k * 0.14)), P(x0 + w * 0.88, y0 + h * (0.28 + k * 0.12)),
        stroke: (paint: rgb("#d8c49c"), thickness: 5pt))
      draw.line(P(x0 + w * 0.12, y0 + h * (0.23 + k * 0.14)), P(x0 + w * 0.88, y0 + h * (0.31 + k * 0.12)),
        stroke: (paint: rgb("#4a3a24"), thickness: 1.8pt))
    }
    for k in range(3) {
      draw.line(P(x0 + w * (0.25 + k * 0.25), y0 + h * 0.16), P(x0 + w * (0.3 + k * 0.22), y0 + h * 0.82),
        stroke: (paint: rgb("#d8c49c"), thickness: 4pt))
    }
  } else if variant == 2 {
    // 方形房间与小坑（照片 3）
    for (rx, ry, rw, rh) in ((0.14, 0.2, 0.3, 0.26), (0.52, 0.22, 0.3, 0.24), (0.2, 0.6, 0.32, 0.22), (0.58, 0.58, 0.26, 0.26)) {
      draw.rect(P(x0 + w * rx, y0 + h * ry), P(x0 + w * (rx + rw), y0 + h * (ry + rh)),
        fill: rgb("#8a6e44"), stroke: (paint: rgb("#d4bc94"), thickness: 3pt))
      draw.rect(P(x0 + w * (rx + 0.06), y0 + h * (ry + 0.06)), P(x0 + w * (rx + rw * 0.5), y0 + h * (ry + rh * 0.5)),
        fill: rgb("#3a2c18"), stroke: none)
    }
  } else if variant == 3 {
    // 多室格网（照片 4、6）
    for r in range(5) {
      for c in range(5) {
        if calc.rem(r * 5 + c, 3) != 0 {
          draw.rect(P(x0 + w * (0.18 + c * 0.13), y0 + h * (0.16 + r * 0.13)),
            P(x0 + w * (0.18 + (c + 0.85) * 0.13), y0 + h * (0.16 + (r + 0.8) * 0.13)),
            fill: rgb("#8a6c44"), stroke: (paint: rgb("#d8c29a"), thickness: 2.2pt))
        }
      }
    }
    // 斜向大墙
    draw.line(P(x0 + w * 0.12, y0 + h * 0.86), P(x0 + w * 0.88, y0 + h * 0.6), stroke: (paint: rgb("#d8c29a"), thickness: 4pt))
  } else {
    // 细密小巷网格（照片 5）
    for r in range(7) {
      draw.line(P(x0 + w * 0.2, y0 + h * (0.14 + r * 0.11)), P(x0 + w * 0.8, y0 + h * (0.16 + r * 0.11)),
        stroke: (paint: rgb("#d8c29e"), thickness: 2.2pt))
    }
    for c in range(6) {
      draw.line(P(x0 + w * (0.2 + c * 0.12), y0 + h * 0.14), P(x0 + w * (0.22 + c * 0.11), y0 + h * 0.88),
        stroke: (paint: rgb("#d8c29e"), thickness: 2.2pt))
    }
  }
  // 编号
  draw.content(P(x0 + 4, y1 + 12), text(size: 10pt)[#num], anchor: "west")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：地形等高线（底图） =================
  // 主要山丘：左中、上中、下部等（同心不规则环）
  let hills = (
    (150, 230, 70, 90, 1), (200, 330, 60, 80, 2), (250, 470, 55, 70, 3),
    (330, 180, 80, 70, 4), (250, 560, 70, 60, 5), (330, 640, 80, 80, 6),
    (230, 760, 90, 70, 7), (360, 850, 80, 80, 8), (170, 900, 90, 70, 9),
    (560, 430, 80, 70, 10), (620, 560, 80, 70, 11), (600, 760, 90, 80, 12),
    (660, 900, 70, 80, 13), (470, 300, 70, 80, 14), (480, 520, 60, 70, 15),
    (480, 760, 70, 70, 16), (550, 230, 70, 60, 17), (420, 100, 60, 50, 18),
    (100, 640, 60, 80, 19), (130, 860, 70, 70, 20), (700, 360, 50, 60, 21),
  )
  for hl in hills {
    for k in range(6) {
      let sc = 1 - k * 0.15
      contourRing(hl.at(0) + k * 1.2, hl.at(1) - k * 0.4, hl.at(2) * sc, hl.at(3) * sc, n: 18, noise: 0.17, seed: hl.at(4) + k)
    }
  }
  // 下部低地稀疏波线
  for k in range(6) {
    draw.hobby(P(350 + k * 8, 950), P(430, 945 + k * 7), P(520, 955 + k * 8), P(620, 945 + k * 7), P(700, 952 + k * 8),
      stroke: (paint: contour, thickness: 0.35pt))
  }

  // ================= 颜色分区（半透明覆盖于等高线之上） =================
  // 紫色：纪念性区（上中）
  zone(((252, 100), (292, 72), (350, 80), (410, 112), (460, 168), (486, 230), (474, 300),
    (430, 336), (374, 326), (330, 286), (296, 220), (268, 170)), purp, purpd)
  // 紫色：中部居住区
  zone(((372, 330), (450, 290), (540, 300), (620, 286), (700, 300), (732, 350), (736, 440),
    (702, 520), (656, 590), (612, 660), (552, 700), (490, 680), (450, 610), (430, 510),
    (410, 420)), purp, purpd)
  // 紫色：居住区（右下）
  zone(((560, 620), (620, 590), (690, 590), (742, 640), (744, 730), (700, 800), (630, 838),
    (574, 820), (552, 750)), purp, purpd)
  // 粉红：下部（焚毁建筑区一带）
  zone(((492, 610), (556, 660), (580, 720), (562, 790), (510, 820), (500, 740), (492, 680)), purp, purpd)

  // 绿色：工匠区
  zone(((194, 180), (244, 150), (300, 172), (306, 250), (290, 320), (312, 380), (304, 452),
    (262, 472), (222, 444), (196, 380), (212, 320), (190, 250)), grn, grnd)
  // 灰色：墓地
  zone(((168, 468), (224, 440), (280, 444), (326, 480), (350, 540), (400, 596), (438, 650),
    (470, 700), (464, 770), (420, 812), (360, 836), (300, 822), (240, 840), (190, 800),
    (160, 730), (150, 650), (156, 560), (162, 510)), gry, gryd)
  // 粉红：手工业区（左下两个）
  zone(((42, 760), (86, 746), (128, 770), (142, 812), (112, 846), (64, 840), (38, 806)), pink, pinkd)
  zone(((118, 640), (160, 618), (202, 648), (228, 718), (236, 800), (258, 880), (266, 930),
    (240, 962), (180, 980), (112, 970), (82, 930), (100, 870), (104, 780), (96, 700)), pink, pinkd)
  // 粉红：底部中央小块
  zone(((164, 944), (242, 928), (272, 968), (262, 1000), (196, 1012), (160, 988)), pink, pinkd)

  // ================= 坐标方格网 =================
  let gx = (78, 183, 327, 500, 700)
  let gy = (160, 300, 440, 600, 770, 930, 1010)
  for x in gx { draw.line(P(x, 100), P(x, 1012), stroke: (paint: gridc, thickness: 0.5pt)) }
  for y in gy { draw.line(P(30, y), P(752, y), stroke: (paint: gridc, thickness: 0.5pt)) }
  // 外框坐标注记（底边/上边/左边，极小字）
  for (x, s) in ((78, "500E"), (183, "1000E"), (327, "1500E"), (500, "2000E"), (700, "2500E")) {
    draw.content(P(x, 1020), text(size: 4.6pt)[#s], anchor: "center")
    draw.content(P(x, 96), text(size: 4.6pt)[#s], anchor: "center")
  }
  for (y, s) in ((160, "3000N"), (300, "2500N"), (440, "2000N"), (600, "1500N"), (770, "1000N"), (930, "500N"), (1010, "0")) {
    draw.content(P(24, y), text(size: 4.6pt, rotate(-90deg, reflow: true)[#s]), anchor: "center")
  }
  // 区域字母（A–T）
  let letters = (
    (168, 286, "A"), (170, 190, "B"), (300, 150, "C"), (590, 186, "D"), (120, 428, "E"),
    (560, 366, "F"), (520, 426, "G"), (282, 640, "H"), (402, 762, "I"), (578, 560, "J"),
    (420, 890, "K"), (332, 622, "L"), (432, 720, "M"), (452, 470, "N"), (470, 308, "O"),
    (512, 908, "P"), (622, 790, "Q"), (700, 812, "R"), (682, 640, "S"), (612, 430, "T"),
  )
  for (x, y, s) in letters { draw.content(P(x, y), text(size: 11pt)[#s], anchor: "center") }

  // ================= 名称标注与箭头 =================
  txt(482, 40, "Monumental")
  txt(482, 62, "区")
  arrow(470, 80, 404, 282)

  txt(100, 150, "Craftsmen")
  txt(100, 172, "区")
  arrow(150, 182, 252, 246)

  txt(694, 316, "中 区")
  arrow(628, 336, 538, 452)

  txt(92, 528, "墓地")
  txt(92, 550, "区")
  arrow(150, 548, 212, 592)

  txt(700, 664, "居住")
  txt(700, 686, "区")
  arrow(690, 636, 664, 590)
  arrow(730, 690, 706, 760)

  txt(610, 778, "烧毁建筑")
  txt(610, 800, "区")
  arrow(570, 750, 548, 650)

  txt(78, 1036, "手工业")
  txt(78, 1058, "areas")
  arrow(110, 1010, 88, 822)
  arrow(144, 1008, 206, 956)

  // ================= 与照片的引线 =================
  arrow(742, 204, 770, 200)   // 照片2
  arrow(352, 360, 772, 318)   // 照片3
  arrow(738, 556, 770, 500)   // 照片4
  arrow(560, 720, 768, 680)   // 照片5
  arrow(300, 978, 762, 900)   // 照片6

  // ================= 右：照片 2–6 =================
  photo(776, 26, 1044, 196, "2", variant: 1)
  photo(776, 208, 1044, 390, "3", variant: 2)
  photo(776, 410, 1044, 586, "4", variant: 3)
  photo(776, 604, 1044, 776, "5", variant: 4)
  photo(776, 794, 1044, 1028, "6", variant: 3)

  // ================= 指北针 =================
  draw.line(P(388, 1066), P(420, 1036), P(410, 1036), P(414, 1068), close: true, fill: ink, stroke: none)
  draw.line(P(402, 1080), P(420, 1036), P(410, 1036), stroke: (paint: ink, thickness: 1pt))

  // ================= 比例尺 0–500 m =================
  let sx = 470
  let sy = 1062
  let seg = 50
  for k in range(5) {
    draw.rect(P(sx + k * seg, sy), P(sx + (k + 1) * seg, sy + 8),
      fill: if calc.even(k) { rgb("#1a1a1a") } else { rgb("#f4f4f4") }, stroke: (paint: rgb("#1a1a1a"), thickness: 0.5pt))
  }
  draw.content(P(sx - 6, sy - 14), text(size: 12pt)[0], anchor: "center")
  draw.content(P(sx + 5 * seg + 40, sy - 14), text(size: 11pt)[500 m], anchor: "center")
})
