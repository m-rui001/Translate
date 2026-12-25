// =====================================================================
// 图 9.29 —— 城堡/宫殿建筑群总平面
// 原图：figures/fig_9.29.jpg（477×757）
// 外框内为大型院落，左上与右下为两组密集房址（斜线墙体），
// 中部留空；编号 1–28 标示各房间/遗迹；下方为 15 m 比例尺、
// 指北针与 1/2/3 三类图例。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 477
#let H = 757
#let u = 11.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.4pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let wall = rgb("#4c4c4c")
#let thin = (paint: ink, thickness: 0.5pt)
#let lw = (paint: ink, thickness: 0.9pt)

// 带斜线填充的墙体段
#let hwall(x1, y1, x2, y2, th: 6) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: wall, thickness: th * u * 1cm, cap: "butt"))
  let len = calc.sqrt((x2 - x1) * (x2 - x1) + (y2 - y1) * (y2 - y1))
  let n = int(len / 7)
  for i in range(n) {
    let t = (i + 0.5) / n
    let x = x1 + (x2 - x1) * t
    let y = y1 + (y2 - y1) * t
    draw.line(P(x - 2, y - 3), P(x + 2, y + 3), stroke: (paint: rgb("#c8c8c8"), thickness: 0.55pt))
  }
}
// 房间矩形（四边墙，内空白）
#let room(x1, y1, x2, y2, th: 5) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: none)
  hwall(x1, y1, x2, y1, th: th); hwall(x2, y1, x2, y2, th: th); hwall(x2, y2, x1, y2, th: th); hwall(x1, y2, x1, y1, th: th)
}
#let tag(x, y, s, sz: 6.6pt) = draw.content(P(x, y), text(size: sz)[#s], anchor: "center")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 外围大框（双线）
  draw.rect(P(24, 8), P(468, 700), stroke: lw)
  draw.rect(P(38, 22), P(452, 686), stroke: thin)

  // ================= 左上建筑群 =================
  // 竖向主墙与横向主墙
  hwall(44, 26, 44, 318, th: 7); hwall(44, 318, 126, 318, th: 7)
  hwall(78, 26, 78, 160, th: 6)
  hwall(122, 26, 122, 122, th: 7)
  hwall(170, 26, 170, 122, th: 6)
  hwall(210, 26, 210, 150, th: 6)
  hwall(210, 150, 270, 150, th: 6)
  // 横向房间分隔
  for y in (60, 92, 122, 150, 190, 222, 256, 286) {
    hwall(44, y, 210, y, th: 6)
  }
  // 上部小房间
  room(48, 26, 122, 60, th: 5); room(48, 64, 122, 92, th: 5)
  room(126, 26, 170, 60, th: 5); room(126, 64, 170, 92, th: 5)
  room(174, 26, 210, 60, th: 5); room(174, 64, 210, 92, th: 5)
  room(48, 96, 78, 190, th: 5); room(82, 96, 122, 122, th: 5)
  room(126, 96, 170, 150, th: 5); room(82, 126, 122, 190, th: 5)
  room(48, 194, 78, 286, th: 5); room(82, 194, 150, 222, th: 5)
  room(82, 226, 150, 256, th: 5); room(82, 260, 150, 286, th: 5)
  room(154, 194, 210, 286, th: 5)
  // 左侧通道与门道缺口
  draw.line(P(44, 122), P(82, 122), stroke: (paint: white, thickness: 2.5pt))
  draw.line(P(44, 190), P(82, 190), stroke: (paint: white, thickness: 2.5pt))
  draw.line(P(122, 60), P(126, 60), stroke: (paint: white, thickness: 2.5pt))
  // 门/台阶短线
  for i in range(5) { draw.line(P(48 + i * 7, 132), P(48 + i * 7, 146), stroke: thin) }
  for i in range(4) { draw.line(P(86 + i * 8, 330), P(86 + i * 8, 344), stroke: thin) }
  // 编号
  for (x, y, s) in ((62, 42, "2"), (100, 78, "3"), (148, 44, "4"), (192, 42, "5"), (98, 108, "6"), (62, 112, "7"), (150, 124, "8"), (190, 116, "9"), (62, 158, "10"), (100, 158, "11"), (100, 206, "12"), (100, 240, "13"), (100, 272, "14"), (180, 238, "15"), (60, 300, "16"), (120, 300, "17"), (180, 300, "18"), (250, 158, "19")) { tag(x, y, s) }

  // 中段长通道/外墙（细双线）
  draw.line(P(44, 350), P(160, 350), P(160, 360), P(56, 360), P(56, 610), P(70, 610), P(70, 400), P(180, 400), P(180, 420), P(90, 420), P(90, 640), P(230, 640), stroke: lw)
  // 小室与编号 20–28
  room(90, 330, 130, 370, th: 4); room(90, 380, 130, 420, th: 4)
  tag(110, 350, "20"); tag(110, 400, "21")
  room(100, 470, 140, 500, th: 4); tag(120, 485, "22")
  room(100, 510, 140, 540, th: 4); tag(120, 525, "23")
  room(100, 550, 140, 580, th: 4); tag(120, 565, "24")
  room(100, 590, 140, 620, th: 4); tag(120, 605, "25")
  room(100, 630, 140, 660, th: 4); tag(120, 645, "26")
  // 外侧墙
  draw.line(P(50, 300), P(50, 670), P(120, 670), stroke: lw)
  tag(62, 336, "1"); tag(64, 600, "27"); tag(148, 640, "28")

  // ================= 右下建筑群 =================
  // 倾斜矩形外框（-8° 左右）
  let ang = -7deg
  let cx = 350
  let cy = 560
  let rot(x, y) = (cx + (x - cx) * calc.cos(ang) - (y - cy) * calc.sin(ang), cy + (x - cx) * calc.sin(ang) + (y - cy) * calc.cos(ang))
  // 斜向主墙
  hwall(272, 500, 420, 495, th: 7)
  hwall(420, 495, 430, 648, th: 7)
  hwall(430, 648, 280, 654, th: 7)
  hwall(280, 654, 272, 500, th: 7)
  // 内部隔墙
  for y in (530, 560, 590, 620) {
    if y < 600 { hwall(272, y, 344, y, th: 5) }
  }
  for y in (525, 555, 585, 615, 645) {
    hwall(352, y, 418, y, th: 5)
  }
  for x in (300, 320, 340, 370, 398) { hwall(x, 500, x, 545, th: 4) }
  for x in (300, 320, 340) { hwall(x, 545, x, 590, th: 4) }
  for x in (350, 374, 398) { hwall(x, 590, x, 650, th: 4) }
  // 小矩形块（右缘）
  for j in range(4) { draw.rect(P(430, 520 + j * 22), P(452, 534 + j * 22), stroke: thin) }
  // 斜外框
  draw.line(P(rot(250, 470).at(0), rot(250, 470).at(1)), P(rot(445, 465).at(0), rot(445, 465).at(1)), P(rot(460, 670).at(0), rot(460, 670).at(1)), P(rot(262, 676).at(0), rot(262, 676).at(1)), close: true, stroke: lw)
  // 编号（多已画在左上/中段，右下仅补 1–28 中的少量）
  tag(310, 515, "12"); tag(360, 515, "13"); tag(360, 545, "14"); tag(310, 615, "25"); tag(360, 635, "26")

  // ================= 比例尺、指北针、图例 =================
  // 比例尺 0–15 m
  draw.line(P(20, 728), P(128, 728), stroke: (paint: ink, thickness: 1.0pt))
  for i in range(0, 4) { draw.line(P(20 + i * 36, 723), P(20 + i * 36, 733), stroke: thin) }
  draw.content(P(20, 740), text(size: 5.8pt)[0], anchor: "center")
  draw.content(P(128, 740), text(size: 5.8pt)[15 m], anchor: "center")
  // 指北针
  draw.line(P(150, 724), P(150, 742), stroke: lw)
  draw.line(P(150, 724), P(144, 734), P(150, 731), P(156, 734), close: true, fill: ink, stroke: thin)
  // 图例
  for (i, s) in ((1, "1"), (2, "2"), (3, "3")) {
    let x = 196 + (i - 1) * 46
    if i == 1 { draw.rect(P(x, 728), P(x + 16, 738), fill: wall, stroke: thin) }
    else if i == 2 { draw.rect(P(x, 728), P(x + 16, 738), fill: rgb("#d8d8d8"), stroke: thin); for k in range(4) { draw.line(P(x + k * 4, 738), P(x + 4 + k * 4, 728), stroke: thin) } }
    else { draw.rect(P(x, 728), P(x + 16, 738), fill: white, stroke: thin) }
    draw.content(P(x + 22, 733), text(size: 6.2pt)[#s], anchor: "west")
  }
})