// =====================================================================
// 图 7.4 —— 泰佩·马利安（Tepe Malyan）发掘区地层剖面示意
// 原图：figures/fig_7.4.jpg（642×757）
// 阶梯状探方剖面：左为人工土丘（Témoin de Morgan），右为发掘探沟
// （Tranchée de Mecquenem, Sondage 2），分 Period I/II/III；
// 左侧圈号为层位 9–27，图中标注各小层号（601–782 等）。
// 本图按原图几何做简化手绘，层线、编号与分期文字完整保留。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 642
#let H = 757
#let u = 12.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.6pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let gray = rgb("#8a8a8a")
#let lw = (paint: ink, thickness: 1.0pt)
#let thin = (paint: ink, thickness: 0.5pt)

// 圆号（左侧层位编号）
#let cnum(x, y, s, r: 13) = {
  draw.circle(P(x, y), radius: r * u, stroke: (paint: ink, thickness: 0.8pt))
  draw.content(P(x, y), text(size: 8.2pt)[#s], anchor: "center")
}
// 层号文字
#let n(x, y, s, sz: 6.4pt) = draw.content(P(x, y), text(size: sz)[#s], anchor: "center")
// 水平层线
#let hl(x1, x2, y) = draw.line(P(x1, y), P(x2, y), stroke: thin)
// 斜线填充带（简单平行短线）
#let hatchband(x1, x2, y1, y2, n: 18, seed: 1) = {
  let st = seed
  for i in range(n) {
    st = calc.rem(st * 1103515245 + 12345, 2147483648)
    let fx = calc.rem(st, 1000) / 1000
    let x = x1 + (x2 - x1) * (i + fx) / n
    draw.line(P(x, y2), P(x - 6, y1), stroke: (paint: ink, thickness: 0.45pt))
  }
}
// 泥砖块（小矩形堆）
#let bricks(x, y, n: 3, rows: 2) = {
  for j in range(rows) { for i in range(n) { draw.rect(P(x + i * 9 + j * 3, y + j * 7), P(x + i * 9 + 8 + j * 3, y + j * 7 + 6), fill: rgb("#e8e8e8"), stroke: thin) } }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 总体轮廓 =================
  // 顶部土丘轮廓
  let top = ((108, 14), (250, 2), (386, 14), (396, 80), (400, 150), (402, 214), (360, 236), (360, 300), (340, 320), (350, 380), (420, 420), (470, 470), (500, 540), (504, 700), (490, 730))
  draw.line(..top.map(((x, y)) => P(x, y)), stroke: (paint: ink, thickness: 1.3pt))
  // 左侧土丘边界（底部收缩）
  draw.line(P(108, 14), P(116, 200), P(140, 300), P(150, 370), P(130, 430), P(150, 480), P(200, 520), P(256, 550), P(260, 700), P(250, 730), stroke: (paint: ink, thickness: 1.3pt))

  // ================= 左上部：层 9–14 =================
  // 粗黑层线
  for (y, a, b) in ((78, 122, 380), (100, 120, 388), (120, 118, 392), (136, 116, 396)) {
    draw.line(P(a, y), P(b, y + 2), stroke: (paint: ink, thickness: 3.0pt))
  }
  hatchband(120, 392, 138, 152, n: 28, seed: 3)
  hatchband(120, 392, 162, 180, n: 26, seed: 5)
  // Galerie de Morgan 椭圆
  draw.circle(P(320, 52), radius: (42 * u, 28 * u), stroke: lw)
  draw.circle(P(320, 52), radius: (32 * u, 20 * u), stroke: thin)
  draw.content(P(320, 52), rotate(-18deg, reflow: true, text(size: 6.6pt)[Galerie 德摩根]), anchor: "center")
  // 圈号 9–14
  cnum(22, 82, "9"); cnum(26, 116, "10"); cnum(32, 158, "11"); cnum(36, 206, "12"); cnum(42, 250, "13"); cnum(50, 290, "14")

  // ================= 中部：Period III =================
  // 层界线
  for y in (306, 330, 360, 390, 420, 450, 475) { hl(104, 400, y) }
  // 斜线/砖块带
  hatchband(104, 400, 310, 326, n: 40, seed: 7)
  hatchband(104, 400, 450, 468, n: 40, seed: 9)
  // 砖墙/探方壁
  bricks(112, 330, n: 6, rows: 3); bricks(260, 362, n: 4, rows: 3); bricks(152, 394, n: 3, rows: 2); bricks(226, 396, n: 3, rows: 2)
  bricks(152, 454, n: 3, rows: 3); bricks(230, 452, n: 3, rows: 3)
  // 层号
  for (x, y, s) in ((138, 336, "609"), (236, 334, "629"), (338, 332, "601"), (372, 342, "603"), (126, 372, "668"), (266, 370, "671"), (310, 378, "669"), (218, 398, "678"), (174, 408, "689"), (260, 406, "705"), (184, 434, "782"), (238, 436, "713"), (310, 434, "728"), (140, 458, "1"), (182, 458, "751"), (268, 460, "750")) { n(x, y, s) }
  draw.content(P(160, 304), text(size: 8.0pt)[Témoin 德摩根], anchor: "center")
  draw.line(P(392, 244), P(560, 244), stroke: (paint: ink, thickness: 0.8pt, dash: (6pt, 3pt)))
  draw.content(P(470, 262), text(size: 7.4pt, style: "italic")[梅克内姆探沟 (探沟 2)], anchor: "center")

  // ================= 下中部：Period II =================
  // 层线
  for y in (500, 530, 560, 590, 620) { hl(120, 410, y) }
  hatchband(120, 410, 586, 604, n: 30, seed: 11)
  hatchband(200, 350, 600, 616, n: 20, seed: 13)
  // 倾斜层界线
  draw.line(P(240, 520), P(320, 540), P(380, 590), P(420, 630), stroke: thin)
  draw.line(P(180, 560), P(260, 580), P(330, 620), P(400, 660), stroke: thin)
  // 砖墙
  bricks(140, 480, n: 3, rows: 3); bricks(230, 480, n: 3, rows: 3)
  bricks(140, 536, n: 3, rows: 3); bricks(230, 530, n: 3, rows: 3)
  // 圈号 15–24
  cnum(66, 324, "15"); cnum(72, 360, "16"); cnum(78, 396, "17"); cnum(86, 430, "18"); cnum(60, 462, "19"); cnum(54, 496, "20"); cnum(60, 532, "21"); cnum(70, 568, "22"); cnum(84, 606, "23"); cnum(74, 640, "24")
  // 层号
  for (x, y, s) in ((148, 510, "1"), (148, 520, "2"), (238, 510, "1"), (238, 522, "2"), (244, 590, "916"), (330, 636, "746"), (294, 690, "756")) { n(x, y, s) }
  // 斜向探方边坡
  draw.line(P(350, 500), P(420, 540), P(464, 600), P(500, 680), stroke: (paint: ink, thickness: 1.1pt))

  // ================= 右下：Period I =================
  // 探沟/坑状轮廓
  draw.line(P(350, 620), P(430, 636), P(480, 650), P(510, 680), P(510, 720), stroke: lw)
  for (y, a, b) in ((660, 360, 492), (690, 350, 500), (720, 340, 500), (744, 360, 500)) { draw.line(P(a, y), P(b, y), stroke: thin) }
  hatchband(458, 504, 700, 740, n: 16, seed: 17)
  // 砖墙/探方
  bricks(408, 646, n: 2, rows: 2); bricks(426, 634, n: 2, rows: 2)
  bricks(386, 700, n: 3, rows: 2); bricks(438, 712, n: 3, rows: 2)
  // 层号
  for (x, y, s) in ((416, 640, "615"), (380, 652, "617"), (448, 654, "613"), (478, 662, "607"), (426, 672, "653"), (390, 682, "619"), (452, 688, "623"), (360, 710, "703"), (414, 708, "704"), (470, 706, "676"), (486, 700, "638"), (450, 722, "701"), (490, 718, "697"), (436, 740, "706"), (488, 744, "675")) { n(x, y, s) }
  // 圈号 25–27
  cnum(84, 680, "25"); cnum(90, 722, "26"); cnum(100, 756, "27")

  // ================= 分期文字 =================
  draw.content(P(580, 332), text(size: 8.6pt)[第 III 期], anchor: "center")
  draw.content(P(580, 440), text(size: 8.6pt)[第 II 期], anchor: "center")
  draw.content(P(580, 632), text(size: 8.6pt)[第 I 期], anchor: "center")
})