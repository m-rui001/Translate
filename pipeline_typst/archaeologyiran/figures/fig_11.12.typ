// =====================================================================
// 图 11.12 —— 哈桑卢（Hasanlu）城堡期 IVb 金属武器图版（Danti 2013b 图 17.16）
// 原图：figures/fig_11.12.jpg（644×877）
// 说明：图版编号 A–W：A–D 狼牙棒头（正视/侧视），E 石质棒头，F 斧，G/H/I 长矛，
//       J–N 箭头/小镞，O 短剑，P 剑柄（带镶嵌），Q/R 短剑与柄，S/T/U/V 长剑与剑身，
//       W 双刃长剑；实心菱形为剖面符号；右下 0–5 cm 比例尺；
//       底部英文说明逐行列出版本与材质归属（铁/铜/石/骨/金/木）。
//       器物线图为简化轮廓示意（按原图位置量取近似）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 644
#let H = 877
#let u = 13.5 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 13.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 6pt, lang: "zh", region: "cn")

#let ink = rgb("#1b1b1b")

// 多边形（可闭合填充）
#let pl(pts, th: 0.7pt, col: ink, close: false, fill: none) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  draw.line(close: close, ..arr, stroke: (paint: col, thickness: th), fill: fill)
}
// 矩形
#let box(x0, y0, x1, y1, th: 0.7pt, fill: none) = {
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: ink, thickness: th), fill: fill)
}
// 圆/椭圆轮廓
#let circ(x, y, r, th: 0.7pt, fill: none) = {
  draw.circle(P(x, y), radius: r * L, stroke: (paint: ink, thickness: th), fill: fill)
}
#let oval(x, y, rx, ry, th: 0.7pt, fill: none) = {
  draw.ellipse(P(x, y), radius: (rx * L, ry * L), stroke: (paint: ink, thickness: th), fill: fill)
}
// 标注字母
#let lab(x, y, s, sz: 7pt) = {
  draw.content(P(x, y), text(size: sz, weight: "bold")[#s], anchor: "center")
}
// 实心菱形（剖面符号）
#let diamond(x, y, hx: 14, hy: 8) = {
  pl(((x - hx, y), (x, y - hy), (x + hx, y), (x, y + hy)), close: true, fill: ink)
}
// 长条叶片状剑身：从左端 (x0, y) 到右端尖 (x1, y)，最大半宽 w
#let blade(x0, y, x1, w, th: 0.7pt) = {
  let mid = x0 + (x1 - x0) * 0.7
  pl(((x0, y - w * 0.85), (mid, y - w), (x1, y), (mid, y + w), (x0, y + w * 0.85)), close: true, th: th)
}
// 带圆头剑柄：圆头 + 握把 + 护手
#let hilt(x, y, len: 70, w: 9, th: 0.7pt) = {
  circ(x + 8, y, 9, th: th)
  box(x + 17, y - w, x + len, y + w, th: th)
  // 握把上横纹
  for i in range(3) {
    draw.line(P(x + 24 + i * 12, y - w), P(x + 24 + i * 12, y + w), stroke: (paint: ink, thickness: 0.5pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== A–D 狼牙棒头 ====================
  // A：多刺圆盘顶视 + 侧视
  circ(45, 42, 26, th: 0.7pt)
  for i in range(8) {
    let a = 2 * calc.pi * i / 8
    circ(45 + 26 * calc.cos(a), 42 + 26 * calc.sin(a), 6, th: 0.6pt)
  }
  circ(45, 42, 8, th: 0.6pt)
  // A 侧视：束腰柱 + 刺
  pl(((14, 112), (24, 100), (44, 96), (66, 100), (76, 112), (72, 132), (58, 148), (32, 148), (18, 132)), close: true)
  for (dx, dy) in ((14, 104), (14, 128), (76, 104), (76, 128)) { circ(dx, dy, 4, th: 0.6pt) }
  // B：太阳花形棒头
  circ(135, 42, 28, th: 0.7pt)
  for i in range(12) {
    let a = 2 * calc.pi * i / 12
    draw.line(P(135 + 28 * calc.cos(a), 42 + 28 * calc.sin(a)), P(135 + 40 * calc.cos(a), 42 + 40 * calc.sin(a)), stroke: (paint: ink, thickness: 0.6pt))
  }
  circ(135, 42, 8, th: 0.6pt)
  pl(((108, 108), (118, 96), (135, 92), (152, 96), (162, 108), (158, 136), (150, 152), (120, 152), (112, 136)), close: true)
  for (dx, dy) in ((104, 100), (104, 124), (166, 100), (166, 124), (135, 88)) { circ(dx, dy, 4.5, th: 0.6pt) }
  // C：多瓣棒头
  circ(228, 45, 26, th: 0.7pt)
  for i in range(8) {
    let a = 2 * calc.pi * i / 8
    circ(228 + 27 * calc.cos(a), 45 + 27 * calc.sin(a), 7, th: 0.6pt)
  }
  circ(228, 45, 9, th: 0.6pt)
  pl(((200, 108), (212, 96), (228, 92), (244, 96), (256, 108), (252, 140), (242, 156), (214, 156), (204, 140)), close: true)
  for (dx, dy) in ((216, 92), (240, 92), (210, 118), (246, 118), (228, 86)) { circ(dx, dy, 5, th: 0.6pt) }
  // D：花形棒头 + 侧视
  circ(320, 45, 26, th: 0.7pt)
  for i in range(8) {
    let a = 2 * calc.pi * i / 8 + 0.39
    circ(320 + 28 * calc.cos(a), 45 + 28 * calc.sin(a), 7, th: 0.6pt)
  }
  circ(320, 45, 12, th: 0.6pt)
  circ(320, 45, 6, th: 0.6pt)
  pl(((292, 108), (302, 96), (320, 92), (338, 96), (348, 108), (344, 140), (334, 152), (306, 152), (296, 140)), close: true)
  circ(320, 128, 9, th: 0.6pt)
  lab(11, 150, "A")
  lab(97, 152, "B")
  lab(180, 158, "C")
  lab(285, 154, "D")

  // ==================== F 斧 ====================
  // 斧身（左深色楔形）+ 柄部
  pl(((348, 22), (372, 18), (372, 48), (356, 46), (352, 34)), close: true, fill: ink)
  pl(((372, 18), (402, 22), (406, 48), (372, 48)), close: true)
  box(372, 48, 382, 98, th: 0.7pt)
  circ(396, 22, 7, th: 0.6pt)
  lab(332, 104, "F")

  // ==================== E 石质棒头 ====================
  circ(365, 150, 26, th: 0.7pt)
  circ(365, 150, 12, th: 0.6pt)
  // 下侧视（半填充）
  pl(((340, 190), (356, 182), (374, 182), (390, 190), (392, 222), (384, 236), (352, 236), (340, 220)), close: true)
  pl(((340, 190), (356, 182), (356, 236), (352, 236), (340, 220)), close: true, fill: ink)
  lab(325, 236, "E")
  // 竖线（垂直墙/剖面标记）
  draw.line(P(365, 100), P(365, 124), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(365, 246), P(365, 270), stroke: (paint: ink, thickness: 0.6pt))

  // ==================== G/H/I 长矛 ====================
  // G：长叶形矛头
  pl(((482, 16), (496, 60), (498, 110), (492, 130), (500, 170), (482, 300), (466, 170), (474, 130), (468, 110), (470, 60)), close: true)
  draw.line(P(482, 40), P(482, 290), stroke: (paint: ink, thickness: 0.5pt))
  lab(500, 312, "G")
  // H：柳叶形矛头（有銎）
  pl(((540, 16), (554, 60), (556, 110), (550, 130), (554, 180), (540, 205), (526, 180), (530, 130), (524, 110), (526, 60)), close: true)
  box(534, 190, 546, 250, th: 0.7pt)
  lab(520, 250, "H")
  // I：细长矛
  pl(((602, 16), (616, 60), (616, 120), (610, 140), (614, 200), (610, 300), (602, 300), (598, 200), (602, 140), (596, 120), (596, 60)), close: true)
  draw.line(P(606, 30), P(606, 240), stroke: (paint: ink, thickness: 0.5pt))
  lab(586, 330, "I")

  // ==================== J–N 箭头/镞 ====================
  // J
  pl(((30, 182), (44, 190), (48, 210), (42, 225), (44, 250), (30, 258), (16, 250), (18, 225), (12, 210), (16, 190)), close: true)
  lab(15, 246, "J")
  // K
  pl(((86, 184), (96, 190), (98, 215), (92, 232), (92, 258), (82, 262), (74, 258), (74, 232), (68, 215), (70, 190)), close: true)
  lab(78, 250, "K")
  // L
  pl(((132, 190), (141, 196), (143, 220), (138, 236), (138, 258), (132, 262), (126, 258), (126, 236), (121, 220), (123, 196)), close: true)
  lab(120, 250, "L")
  // M
  pl(((180, 194), (188, 200), (190, 224), (185, 240), (185, 256), (180, 258), (175, 256), (175, 240), (170, 224), (172, 200)), close: true)
  lab(168, 250, "M")
  // N
  pl(((220, 190), (230, 196), (240, 212), (236, 228), (230, 240), (229, 258), (219, 258), (218, 240), (212, 228), (208, 212), (210, 196)), close: true)
  draw.line(P(219, 196), P(219, 250), stroke: (paint: ink, thickness: 0.5pt))
  lab(210, 254, "N")

  // ==================== 剖面菱形 ====================
  diamond(172, 290, hx: 12, hy: 20)
  diamond(303, 300, hx: 6, hy: 12)
  diamond(396, 135, hx: 26, hy: 12)
  diamond(580, 55, hx: 22, hy: 8)
  diamond(438, 350, hx: 7, hy: 14)
  diamond(432, 460, hx: 6, hy: 12)
  diamond(60, 512, hx: 6, hy: 14)
  diamond(632, 526, hx: 16, hy: 12)
  diamond(236, 592, hx: 12, hy: 22)
  // 小圆/剖面标记
  circ(40, 300, 21, th: 0.7pt)
  circ(40, 300, 7, th: 0.6pt)

  // ==================== O 短剑 ====================
  pl(((248, 276), (268, 268), (300, 270), (350, 272), (400, 284), (350, 296), (300, 292), (268, 294), (248, 286)), close: true)
  draw.line(P(262, 280), P(390, 286), stroke: (paint: ink, thickness: 0.5pt))
  lab(248, 286, "O")

  // ==================== P 剑柄（带镶嵌） ====================
  // 柄首圆盘
  circ(420, 322, 10, th: 0.7pt)
  circ(420, 322, 5, th: 0.6pt)
  // 镶嵌握把（黑白相间方格）
  for i in range(4) {
    draw.rect(P(432 + i * 14, 312), P(446 + i * 14, 334), fill: (if calc.rem(i, 2) == 0 { ink } else { white }), stroke: (paint: ink, thickness: 0.6pt))
  }
  // 护手：两端卷曲 + 中央菱形
  pl(((488, 312), (530, 300), (576, 306), (588, 322), (576, 338), (530, 344), (488, 334)), close: true)
  pl(((530, 312), (552, 322), (530, 332), (512, 322)), close: true)
  // 缠绕纹（护手两侧短线）
  for i in range(5) {
    draw.line(P(492 + i * 7, 306), P(496 + i * 7, 316), stroke: (paint: ink, thickness: 0.5pt))
    draw.line(P(492 + i * 7, 330), P(496 + i * 7, 340), stroke: (paint: ink, thickness: 0.5pt))
  }
  lab(404, 352, "P")

  // ==================== Q 短剑（带柄） ====================
  hilt(14, 400, len: 82, w: 10)
  pl(((96, 386), (140, 380), (166, 394), (200, 394), (200, 406), (166, 406), (140, 420), (96, 414)), close: true)
  box(200, 390, 260, 409, th: 0.7pt) // 剑身根部
  for i in range(5) { draw.line(P(208 + i * 10, 390), P(208 + i * 10, 409), stroke: (paint: ink, thickness: 0.5pt)) }
  blade(260, 400, 690, 10)
  lab(32, 430, "Q")

  // ==================== R 短剑 ====================
  box(285, 392, 320, 408, th: 0.7pt)
  // 护手（弯月形）
  pl(((320, 384), (350, 382), (390, 392), (430, 392), (470, 400), (480, 404), (480, 412), (470, 418), (430, 420), (390, 420), (350, 430), (320, 424)), close: true)
  draw.line(P(330, 404), P(470, 408), stroke: (paint: ink, thickness: 0.5pt))
  // 下垂圆环
  draw.line(P(310, 410), P(304, 432), stroke: (paint: ink, thickness: 0.7pt))
  circ(302, 440, 9, th: 0.7pt)
  for i in range(5) {
    draw.line(P(360 + i * 22, 394), P(364 + i * 22, 402), stroke: (paint: ink, thickness: 0.5pt))
  }
  lab(272, 422, "R")

  // ==================== S 长剑 ====================
  // 圆头 + 柄
  circ(30, 480, 20, th: 0.7pt)
  circ(30, 480, 10, th: 0.6pt)
  pl(((50, 460), (130, 456), (134, 500), (50, 500)), close: true)
  // 护手链饰（一串小环）
  for i in range(6) {
    circ(150 + (if calc.rem(i, 2) == 0 { 0 } else { 5 }), 432 + i * 12, 6, th: 0.6pt)
  }
  // 剑身
  blade(130, 480, 420, 12)
  draw.line(P(140, 480), P(400, 480), stroke: (paint: ink, thickness: 0.5pt))
  lab(28, 512, "S")

  // ==================== T 长剑 ====================
  // 柄首（双盘）+ 缠绕柄 + 剑身
  circ(20, 540, 12, th: 0.7pt)
  pl(((30, 524), (60, 526), (62, 554), (30, 556)), close: true)
  box(60, 528, 120, 552, th: 0.7pt)
  for i in range(4) { draw.line(P(68 + i * 12, 528), P(72 + i * 12, 552), stroke: (paint: ink, thickness: 0.5pt)) }
  // 柄下横条纹（残木柄）
  for i in range(4) {
    draw.line(P(22, 562 + i * 4), P(66, 566 + i * 4), stroke: (paint: ink, thickness: 0.5pt))
  }
  blade(120, 540, 430, 11)
  box(122, 530, 148, 550, th: 0.6pt)
  lab(14, 580, "T")

  // ==================== U 长剑 ====================
  circ(28, 630, 18, th: 0.7pt)
  pl(((46, 612), (80, 608), (150, 612), (152, 650), (80, 650), (46, 646)), close: true)
  // 柄上横棱
  for i in range(4) { draw.line(P(60 + i * 16, 610), P(60 + i * 16, 650), stroke: (paint: ink, thickness: 0.5pt)) }
  blade(150, 630, 435, 13)
  // 刃缘波动线（残损）
  for i in range(10) {
    draw.line(P(170 + i * 24, 618), P(178 + i * 24, 624), stroke: (paint: ink, thickness: 0.5pt))
  }
  lab(30, 674, "U")

  // ==================== V 剑身 ====================
  circ(28, 708, 20, th: 0.7pt)
  circ(28, 708, 8, th: 0.6pt)
  box(48, 690, 110, 730, th: 0.7pt)
  blade(110, 708, 440, 18)
  draw.line(P(120, 700), P(400, 700), stroke: (paint: ink, thickness: 0.5pt))
  lab(30, 748, "V")

  // ==================== W 双刃长剑（两件并排） ====================
  // 左件
  pl(((532, 452), (546, 500), (548, 560), (540, 600), (546, 640), (548, 690), (540, 730), (524, 730), (518, 690), (520, 640), (512, 600), (516, 560), (516, 500)), close: true)
  draw.line(P(532, 470), P(532, 720), stroke: (paint: ink, thickness: 0.5pt))
  // 右件
  pl(((580, 452), (594, 500), (596, 560), (588, 600), (594, 640), (596, 690), (588, 730), (572, 730), (566, 690), (568, 640), (560, 600), (564, 560), (564, 500)), close: true)
  draw.line(P(580, 470), P(580, 720), stroke: (paint: ink, thickness: 0.5pt))
  // 柄部孔点
  circ(532, 646, 2, th: 0.6pt)
  circ(532, 690, 2, th: 0.6pt)
  lab(520, 736, "W")

  // ==================== 比例尺 0–5 cm ====================
  draw.line(P(560, 722), P(636, 722), stroke: (paint: ink, thickness: 0.9pt))
  for i in range(6) {
    draw.line(P(560 + i * 15, 718), P(560 + i * 15, 726), stroke: (paint: ink, thickness: 0.6pt))
  }
  draw.content(P(554, 708), text(size: 7pt)[0], anchor: "center")
  draw.content(P(628, 708), text(size: 7pt)[5 cm], anchor: "center")

  // ==================== 底部说明文字 ====================
  let cap = (
    "铁器时代 II Weaponry 来自 哈桑卢泰佩 高土丘 (A–C, E–H, J–M, O–T, V, W)",
    "与 Graves (D, I, N, U). 铁: G, H, J–M, O, P (石叶), Q, R (石叶), S (石叶), T (石叶),",
    "U (石叶), V (石叶); 铜/青铜: A–D, I, N, P (hilt), R (hilt), S (chain), U (grip); 石: E,",
    "F, P (grip) ; 骨: S (把手 inlay); 金: T (hilt trim); 木: C (grip), W (grip).",
  )
  for (i, line) in cap.enumerate() {
    draw.content(P(10, 792 + i * 26), text(size: 7.4pt)[#line], anchor: "west")
  }
})
