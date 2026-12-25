// 图 27.2　辛加托卡沙丘复合体的地貌示意图（原图 1108×726 px）
// 语义：结合图 27.1 的沙丘、河漫滩、泛滥平原、古河道与海岸沙脊；红点标示
// 库卢库卢、马萨俱乐部与伯克斯（1973）VL16/1 遗址范围。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 11.08cm, height: 7.26cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 4.0pt, lang: "zh", region: "cn")

#let W = 1108
#let H = 726
#let u = 0.01cm
#let P(x, y) = (x * u, -y * u)

#let ink = rgb(35, 35, 35)
#let blue = rgb(45, 105, 155)
#let riverfill = rgb(180, 215, 235)
#let cream = rgb(247, 242, 226)
#let paleblue = rgb(236, 241, 246)
#let graygreen = rgb(225, 232, 225)
#let tan = rgb(170, 150, 110)
#let red = rgb(190, 45, 35)

#let txt(x, y, s, sz: 4.2pt, col: ink, anchor: "center", angle: 0deg, weight: "regular") = {
  let body = text(size: sz, fill: col, weight: if weight == "bold" { "bold" } else { "regular" }, s)
  if angle != 0deg { body = rotate(angle, reflow: true, body) }
  draw.content(P(x, y), body, anchor: anchor)
}

// 水平波状曲线（沙脊 / 沙丘纹理）
#let wave(x0, x1, y, amp: 4.0, period: 52.0, col: tan, th: 0.55pt, phase: 0.0, n: 60) = {
  let pts = ()
  for i in range(n + 1) {
    let x = x0 + (x1 - x0) * i / n
    let yy = y + amp * calc.sin((x - x0) * 360deg / period + phase) + 0.3 * amp * calc.sin((x - x0) * 720deg / period)
    pts.push(P(x, yy))
  }
  draw.line(..pts, stroke: (paint: col, thickness: th))
}

// 加号（线性沙脊符号）
#let plus(x, y, s: 4.0) = {
  draw.line(P(x - s, y), P(x + s, y), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(x, y - s), P(x, y + s), stroke: (paint: ink, thickness: 0.7pt))
}


// 椭圆（折线近似，用于河心岛、沙洲与浅滩）
#let oval(x, y, rx, ry, fill: white, stroke: (paint: ink, thickness: 0.7pt)) = {
  let pts = ()
  for i in range(40) {
    let a = i * 9deg
    pts.push(P(x + rx * calc.cos(a), y + ry * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 面状地貌单元 ----------------
  // 丘陵带（顶部）
  draw.line(P(12, 8), P(850, 8), P(830, 52), P(560, 62), P(300, 70), P(12, 70), close: true, fill: graygreen, stroke: none)
  // 三角洲平原
  draw.line(
    P(150, 62), P(830, 62), P(818, 305), P(700, 292), P(600, 300), P(480, 288),
    P(350, 310), P(150, 335), close: true, fill: paleblue, stroke: none,
  )
  // 沙丘区（浅米色）
  draw.line(
    P(130, 350), P(470, 290), P(620, 305), P(830, 420), P(900, 500), P(900, 560),
    P(780, 580), P(600, 570), P(480, 560), P(300, 550), P(140, 590), close: true,
    fill: cream, stroke: none,
  )

  // ---------------- 水系与河道 ----------------
  // 西加托卡河（右侧宽蓝带）
  draw.line(
    P(814, 78), P(808, 170), P(782, 250), P(800, 340), P(826, 430),
    P(836, 530), P(846, 640), P(840, 700),
    P(875, 700), P(882, 640), P(892, 530), P(878, 430), P(862, 340),
    P(841, 250), P(850, 170), P(854, 78), close: true,
    fill: riverfill, stroke: (paint: blue, thickness: 1.0pt),
  )
  draw.line(P(832, 250), P(840, 340), P(850, 430), P(860, 530), P(864, 640), stroke: (paint: blue, thickness: 1.6pt))

  // ---------------- 沙脊符号与边界 ----------------
  // 三角洲平原上的线性沙脊（+ 号阵列）
  for i in range(10) {
    for j in range(4) {
      plus(430 + i * 28, 102 + j * 13)
    }
  }
  // 三角洲平原边缘线
  draw.line(P(300, 100), P(700, 96), stroke: (paint: ink, thickness: 0.7pt))
  draw.rect(P(490, 96), P(640, 118), fill: paleblue, stroke: none)
  txt(566, 107, "三角洲平原边缘", sz: 4.0pt)

  // 古河道与古河岸（含河岸圆点）
  draw.line(P(205, 182), P(280, 140), P(360, 108), P(430, 86), P(520, 76), P(610, 74), P(700, 74), P(760, 72),
    stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(210, 185), P(330, 150), P(455, 105), P(560, 82), P(680, 76),
    stroke: (paint: ink, thickness: 0.55pt))
  for x in (238, 278, 350, 396, 420, 468, 492, 548, 604, 652, 700, 742, 758) {
    let y = 72 + calc.max(0, 520 - x) * 0.26 + calc.max(0, 350 - x) * 0.44
    draw.circle(P(x, y), radius: 3.4 * u, fill: white, stroke: (paint: ink, thickness: 0.6pt))
  }
  // 道路与便道
  draw.line(P(210, 186), P(470, 152), P(640, 128), stroke: (paint: ink, thickness: 0.5pt))
  draw.line(P(150, 300), P(470, 282), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(60, 330), P(480, 283), stroke: (paint: ink, thickness: 0.8pt, dash: (5pt, 2pt)))
  // 泛滥平原上的曲流虚线
  for (x0, y0, x1, y1, cx, cy) in (
    (710, 160, 850, 215, 770, 200),
    (715, 205, 860, 265, 790, 230),
    (730, 250, 830, 300, 790, 280),
    (690, 320, 840, 400, 760, 380),
    (720, 350, 880, 450, 800, 420),
    (900, 330, 960, 450, 940, 390),
  ) {
    // 用两段二次近似虚线曲线（折线加密）
    let pts = ()
    for i in range(13) {
      let t = i / 12
      let px = (1 - t) * (1 - t) * x0 + 2 * (1 - t) * t * cx + t * t * x1
      let py = (1 - t) * (1 - t) * y0 + 2 * (1 - t) * t * cy + t * t * y1
      pts.push(P(px, py))
    }
    draw.line(..pts, stroke: (paint: rgb(120, 130, 140), thickness: 0.55pt, dash: (4pt, 3pt)))
  }
  // 沙丘区内缘虚线
  draw.line(P(120, 326), P(300, 308), P(480, 286), P(610, 300), P(700, 318), P(810, 400), P(880, 470),
    stroke: (paint: ink, thickness: 0.8pt, dash: (6pt, 3pt)))

  // ---------------- 沙丘区内部波状沙脊 ----------------
  for (y, ph, x1) in (
    (360, 0.0, 600), (375, 1.2, 640), (392, 2.1, 700), (408, 0.6, 760),
    (425, 1.8, 800), (442, 2.6, 840), (458, 0.9, 870), (475, 2.0, 880),
    (492, 0.2, 870), (508, 1.5, 850),
  ) {
    wave(160, x1, y, amp: 3.2, period: 54.0, phase: ph * 40deg)
  }
  // 指向内陆的箭头
  for (x0, y0, x1, y1) in ((270, 400, 350, 365), (200, 490, 270, 450), (450, 450, 520, 415), (490, 498, 570, 460)) {
    draw.line(P(x0, y0), P(x1, y1), stroke: (paint: ink, thickness: 1.0pt))
    draw.line(P(x1, y1), P(x1 - 12, y1 + 1), P(x1 - 4, y1 + 10), close: false, stroke: (paint: ink, thickness: 1.0pt))
  }

  // ---------------- 滨海滩脊与潮间带 ----------------
  for (y, ph) in ((545, 0.0), (562, 1.0), (578, 2.0), (596, 0.4), (615, 1.5), (636, 2.4), (658, 0.8), (678, 1.8)) {
    wave(120, 980, y, amp: 4.5, period: 46.0, phase: ph * 35deg, th: 0.6pt)
  }
  // 锯齿状海滩岩单面山线
  let zig = ()
  for i in range(40) {
    let x = 120 + i * 22
    let y = 586 + (if calc.rem(i, 2) == 0 { -8 } else { 8 }) + 20 * calc.sin(x * 0.004)
    zig.push(P(x, y))
  }
  draw.line(..zig, stroke: (paint: ink, thickness: 0.8pt))

  // 左侧礁坪（斜线填充）
  draw.line(P(20, 540), P(106, 540), P(120, 610), P(80, 660), P(20, 682), close: true,
    fill: rgb(248, 246, 240), stroke: (paint: ink, thickness: 1.0pt))
  for k in range(0, 9) {
    let off = k * 12
    draw.line(P(16 + off, 682 - off * 0.4), P(60 + off, 540), stroke: (paint: ink, thickness: 0.5pt))
  }
  // 右下礁坪（斜线填充）
  draw.line(P(980, 620), P(1075, 620), P(1080, 690), P(975, 690), close: true,
    fill: rgb(248, 246, 240), stroke: (paint: ink, thickness: 1.0pt))
  for k in range(0, 10) {
    draw.line(P(968 + k * 12, 690), P(1010 + k * 12, 620), stroke: (paint: ink, thickness: 0.5pt))
  }
  // 河口沙洲与浅滩椭圆
  for (x, y, rx, ry) in ((850, 555, 38, 12), (860, 580, 30, 9), (955, 545, 30, 12), (975, 570, 22, 9), (1000, 505, 28, 12)) {
    oval(x, y, rx, ry, fill: rgb(248, 246, 240), stroke: (paint: ink, thickness: 0.7pt))
  }
  // 障壁沙坝
  draw.line(P(765, 610), P(780, 595), P(870, 590), P(890, 612), P(870, 640), P(770, 642), close: true,
    fill: rgb(238, 232, 212), stroke: (paint: ink, thickness: 0.8pt))
  for k in range(0, 7) {
    draw.line(P(780 + k * 14, 642), P(790 + k * 14, 594), stroke: (paint: ink, thickness: 0.4pt))
  }
  // 科罗瓦岛（河心岛）
  oval(852, 445, 40, 14, fill: white, stroke: (paint: ink, thickness: 1.1pt))

  // ---------------- 图例 ----------------
  draw.rect(P(18, 18), P(396, 108), fill: white, stroke: (paint: ink, thickness: 1.2pt))
  txt(30, 31, "图例", sz: 5.2pt, anchor: "west", weight: "bold")
  for i in range(4) {
    plus(36 + i * 15, 52, s: 3.4)
  }
  txt(120, 53, "三角洲平原上的线性沙脊", sz: 4.2pt, anchor: "west")
  // 古河岸三角符号
  draw.line(P(34, 76), P(42, 70), P(48, 78), close: true, fill: ink, stroke: none)
  txt(58, 75, "古河岸（西加托卡河旧河岸）", sz: 4.2pt, anchor: "west")
  // 岸礁潮滩矩形符号
  draw.rect(P(34, 89), P(48, 95), fill: white, stroke: (paint: ink, thickness: 0.7pt))
  txt(58, 93, "岸礁潮滩（近海）", sz: 4.2pt, anchor: "west")
  draw.circle(P(252, 92), radius: 3.6 * u, fill: white, stroke: (paint: ink, thickness: 0.7pt))
  txt(265, 93, "珊瑚", sz: 4.2pt, anchor: "west")

  // ---------------- 文字标注 ----------------
  txt(445, 48, "丘陵", sz: 4.6pt, anchor: "west")
  txt(300, 122, "沿河岸", sz: 4.2pt, anchor: "west")
  txt(520, 88, "古河道", sz: 4.6pt, anchor: "west")
  txt(330, 148, "古河岸", sz: 4.2pt, anchor: "west")
  txt(390, 160, "女王路公路", sz: 4.2pt, anchor: "west")
  txt(290, 196, "沃利沃利", sz: 4.2pt, anchor: "west")
  txt(480, 222, "三角洲平原", sz: 8.0pt, anchor: "center")
  txt(200, 298, "CSR 便道", sz: 4.2pt, anchor: "west")
  txt(552, 276, "沙丘区内缘", sz: 4.2pt, anchor: "center")
  txt(735, 295, "泛滥平原", sz: 4.4pt, anchor: "west")
  txt(730, 315, "曲流", sz: 4.4pt, anchor: "west")
  txt(800, 205, "西加托卡河", sz: 4.8pt, angle: -62deg)
  txt(992, 470, "河（三角洲）", sz: 4.2pt, anchor: "west")
  txt(990, 488, "泛滥平原", sz: 4.2pt, anchor: "west")
  txt(930, 250, "天然堤脊", sz: 4.2pt, angle: -78deg)
  txt(852, 445, "科罗瓦岛", sz: 4.5pt)
  txt(590, 400, "库卢库卢（Kulukulu）", sz: 4.0pt, anchor: "west")
  draw.circle(P(580, 425), radius: 5.2 * u, fill: red, stroke: none)
  txt(742, 470, "马萨俱乐部（Club Masa）", sz: 4.0pt, anchor: "west")
  draw.circle(P(700, 485), radius: 4.4 * u, fill: red, stroke: none)
  // 墓葬/遗址箭头
  draw.line(P(655, 535), P(594, 548), stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(594, 548), P(605, 542), P(606, 552), close: false, stroke: (paint: ink, thickness: 0.9pt))
  txt(660, 543, "墓葬/遗址", sz: 4.0pt, anchor: "west")
  draw.circle(P(582, 548), radius: 4.6 * u, fill: red, stroke: none)
  txt(370, 556, "伯克斯（1973）遗址 VL16/1 范围", sz: 4.2pt, anchor: "west")
  txt(390, 574, "（部分受波浪侵蚀）", sz: 4.2pt, anchor: "west")
  txt(35, 520, "礁坪端点", sz: 4.2pt, anchor: "west")
  txt(1000, 605, "礁坪端点", sz: 4.2pt, anchor: "west")
  txt(150, 630, "滨海滩脊—沙丘顶部", sz: 4.2pt, anchor: "west")
  txt(130, 666, "多道潮间带海滩岩单面山", sz: 4.2pt, anchor: "west")
  txt(38, 598, "岸礁潮滩（近海）", sz: 4.0pt, anchor: "west")
  txt(925, 530, "浅滩", sz: 4.2pt, anchor: "west")
  txt(900, 588, "潮汐临时", sz: 4.0pt, anchor: "west")
  txt(900, 603, "沙洲岛", sz: 4.0pt, anchor: "west")
  txt(720, 650, "障壁沙坝，具滩肩脊与越浪平原", sz: 4.2pt, anchor: "west")

  // ---------------- 比例尺与指北针 ----------------
  txt(850, 30, "0", sz: 4.2pt)
  txt(950, 30, "500", sz: 4.2pt)
  txt(1045, 30, "1000", sz: 4.2pt)
  draw.line(P(850, 46), P(1070, 46), stroke: (paint: ink, thickness: 1.8pt))
  for x in (850, 950, 1070) {
    draw.line(P(x, 38), P(x, 54), stroke: (paint: ink, thickness: 1.2pt))
  }
  txt(915, 60, "近似比例尺（米）", sz: 4.2pt)
  txt(1042, 92, "N", sz: 6.2pt, weight: "bold")
  draw.line(P(1042, 150), P(1042, 106), stroke: (paint: ink, thickness: 1.6pt))
  draw.line(P(1034, 120), P(1042, 106), P(1050, 120), stroke: (paint: ink, thickness: 1.6pt))

  // 地图外框
  draw.rect(P(12, 8), P(1094, 700), fill: none, stroke: (paint: ink, thickness: 1.2pt))
})
