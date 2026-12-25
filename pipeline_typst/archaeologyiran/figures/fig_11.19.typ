// =====================================================================
// 图 11.19 —— 哈桑卢，“埋葬行动 3”，铁器时代 II（Danti 与 Cifarelli 2015: 图 18）
// 原图：figures/fig_11.19.jpg（521×757）
// 说明：左侧 A 为长串珠饰（多排小珠与隔珠）；B 为长条形金属饰片（残片轮廓）；
//       C 为剖面/器壁（仅 C）；K 为同心圆盘；右上框为“Excavator's Sketch of
//       SK105 and SK106”（石砌边框、两具骨架 SK105/SK106、随葬品位置
//       A,B,C,D,E,F,G,H,I,J、0–40 cm 比例尺、指北针）；中部 D–J：管状饰、
//       碗 E（剖面与平视）、针/耳环 G、三件手镯/串珠环 H、I、J；
//       底部框 L–R：珠饰 1–7、块状物 M、花饰圆片 N、环 O、珠 P（×89）、
//       小件 Q（×13）、轮形坠 R（×4）；左下 0–5 cm 比例尺。
//       器物细节为简化线描示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 521
#let H = 757
#let u = 12.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 5.8pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let grey = rgb("#9a9a9a")
#let greyf = rgb("#d0d0d0")

// 折线
#let pl(pts, th: 0.7pt, col: ink, close: false, dash: none, fill: none) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  if dash == none { draw.line(close: close, ..arr, stroke: (paint: col, thickness: th), fill: fill) }
  else { draw.line(close: close, ..arr, stroke: (paint: col, thickness: th, dash: dash), fill: fill) }
}
// 矩形
#let box(x0, y0, x1, y1, th: 0.8pt, col: ink, fill: none) = {
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: col, thickness: th), fill: fill)
}
// 椭圆
#let ell(x, y, rx, ry, th: 0.7pt, fill: white, col: ink) = {
  draw.circle(P(x, y), radius: (rx * L, ry * L), fill: fill, stroke: (paint: col, thickness: th))
}
// 圆
#let cc(x, y, r, th: 0.7pt, fill: white, col: ink) = {
  draw.circle(P(x, y), radius: r * L, fill: fill, stroke: (paint: col, thickness: th))
}
// 标注字母
#let lab(x, y, s, sz: 6.6pt) = {
  draw.content(P(x, y), text(size: sz, weight: "bold")[#s], anchor: "center")
}
// 文字
#let t(x, y, s, sz: 5.8pt, anchor: "center") = {
  draw.content(P(x, y), text(size: sz)[#s], anchor: anchor)
}
// 比例尺（分段，黑白块）
#let scale(x, y, w: 60, n: 5, labels: ()) = {
  for i in range(n) {
    draw.rect(P(x + i * w / n, y), P(x + (i + 1) * w / n, y + 4), fill: (if calc.rem(i, 2) == 0 { ink } else { white }), stroke: (paint: ink, thickness: 0.5pt))
  }
  draw.line(P(x, y), P(x + w, y), stroke: (paint: ink, thickness: 0.8pt))
}
// 小珠串（沿竖向排列的小圆）
#let beadrow(x, y0, y1, r: 3.2, step: 6.4, col: ink) = {
  let n = int((y1 - y0) / step)
  for i in range(n + 1) {
    cc(x, y0 + i * step, r, th: 0.6pt)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 左侧：A 长串珠饰 ====================
  // 底色边线（串珠两侧的系线）
  pl(((20, 22), (20, 668)), th: 0.6pt)
  pl(((46, 22), (46, 668)), th: 0.6pt)
  pl(((78, 22), (78, 668)), th: 0.6pt)
  // 三串珠（小圆紧密排列）
  for (x, r, st) in ((14, 3.4, 7.2), (33, 3.1, 6.4), (62, 2.6, 5.4)) {
    let n = int(646 / st)
    for i in range(n + 1) {
      cc(x, 24 + i * st, r, th: 0.55pt)
    }
  }
  // 串珠间隔片（较大的扁环，按原图分段）
  for yy in (110, 185, 255, 320, 392, 470, 540, 610) {
    for (x, r) in ((14, 5.5), (33, 5.0), (62, 4.2)) {
      cc(x, yy, r, th: 0.6pt)
      cc(x, yy + 3, r, th: 0.6pt)
    }
  }
  // 底部坠饰（一排小珠 + 底端横杆）
  for i in range(10) {
    cc(8 + i * 7, 672, 2.6, th: 0.6pt)
  }
  draw.line(P(4, 678), P(80, 678), stroke: (paint: ink, thickness: 0.7pt))
  // 串珠右侧的短竖饰片
  pl(((95, 60), (104, 64), (108, 120), (104, 180), (96, 176), (92, 110)), th: 0.7pt)
  pl(((112, 82), (122, 86), (126, 150), (120, 210), (112, 206)), th: 0.7pt)
  pl(((92, 240), (104, 236), (108, 320), (100, 360), (92, 340)), th: 0.7pt)
  pl(((104, 430), (112, 426), (114, 520), (106, 560)), th: 0.7pt)
  pl(((88, 480), (96, 476), (98, 540), (90, 560)), th: 0.7pt)
  lab(24, 690, "A")
  // A 比例尺 0–5 cm
  draw.line(P(12, 715), P(112, 715), stroke: (paint: ink, thickness: 0.8pt))
  for i in range(6) { draw.line(P(12 + i * 20, 711), P(12 + i * 20, 719), stroke: (paint: ink, thickness: 0.6pt)) }
  t(12, 704, "0", sz: 6pt)
  t(118, 704, "5 cm", sz: 6pt)

  // ==================== B：长条饰片 ====================
  // 左件：长叶形轮廓
  pl(((150, 20), (164, 18), (180, 40), (186, 100), (184, 160), (176, 200), (166, 206), (156, 180), (150, 110), (146, 50)), th: 0.8pt)
  // 右件：细长条
  pl(((190, 30), (200, 26), (208, 70), (210, 130), (206, 200), (196, 204), (190, 160), (188, 90)), th: 0.8pt)
  lab(112, 178, "B")
  // 下方：残片轮廓（B/C 区域，锯齿形残边）
  pl(((160, 228), (190, 220), (220, 230), (228, 280), (224, 340), (232, 400), (226, 460), (230, 520), (222, 580), (200, 600), (170, 596), (158, 560), (164, 500), (156, 440), (162, 380), (158, 320), (160, 270)), th: 0.8pt)
  // 内部裂纹
  pl(((166, 250), (190, 262), (214, 252), (220, 286), (196, 300), (176, 290)), th: 0.6pt)
  pl(((170, 330), (200, 340), (222, 360), (216, 400), (186, 410), (166, 390)), th: 0.6pt)
  pl(((168, 440), (206, 452), (222, 486), (208, 520), (180, 530), (164, 500)), th: 0.6pt)
  pl(((170, 548), (210, 552), (216, 580), (190, 592), (166, 580)), th: 0.6pt)
  // 中间折线（残片分界）
  pl(((182, 230), (180, 320), (176, 420), (178, 520), (184, 596)), th: 0.5pt, col: grey)
  lab(52, 596, "C")
  // C 比例尺 0–5 cm（C only）
  draw.line(P(72, 604), P(132, 604), stroke: (paint: ink, thickness: 0.8pt))
  for i in range(6) { draw.line(P(72 + i * 12, 600), P(72 + i * 12, 608), stroke: (paint: ink, thickness: 0.5pt)) }
  t(88, 594, "0", sz: 5.4pt)
  t(130, 594, "5 cm", sz: 5.4pt)
  t(150, 612, "C only", sz: 5.6pt)

  // ==================== K：同心圆盘 ====================
  cc(152, 712, 36, th: 0.9pt)
  cc(152, 712, 26, th: 0.8pt)
  cc(152, 712, 16, th: 0.8pt)
  cc(152, 712, 6, th: 0.7pt)
  draw.line(P(152, 712), P(152, 676), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(152, 712), P(186, 712), stroke: (paint: ink, thickness: 0.6pt))
  lab(152, 745, "K")

  // ==================== 右上框：SK105 / SK106 探方草图 ====================
  box(182, 6, 510, 288, th: 1.0pt)
  // 北边石块（一排灰块，不规则）
  let stones = ((218, 26, 12, 7), (246, 24, 13, 8), (278, 28, 12, 7), (302, 26, 10, 7), (330, 32, 12, 8), (360, 34, 14, 8), (392, 40, 10, 7), (424, 48, 9, 6), (286, 46, 10, 6), (316, 52, 9, 5))
  for s in stones {
    pl(((s.at(0) - s.at(2), s.at(1)), (s.at(0) - s.at(2) * 0.6, s.at(1) - s.at(3)), (s.at(0) + s.at(2) * 0.5, s.at(1) - s.at(3) * 0.9), (s.at(0) + s.at(2), s.at(1) + s.at(3) * 0.3), (s.at(0) + s.at(2) * 0.4, s.at(1) + s.at(3)), (s.at(0) - s.at(2) * 0.5, s.at(1) + s.at(3) * 0.8)), th: 0.7pt, close: true, fill: greyf)
  }
  // 虚线（右上角未发掘/边界矩形）
  pl(((300, 20), (400, 18), (470, 22), (476, 40), (470, 68), (410, 70), (360, 64)), th: 0.6pt, dash: (3pt, 2pt))
  pl(((300, 20), (298, 64), (360, 64)), th: 0.6pt, dash: (3pt, 2pt))
  // 南边石块（底边一排）
  for (cx, cy, w, h) in ((206, 190, 18, 22), (240, 200, 18, 16), (262, 192, 12, 18), (292, 184, 12, 20), (318, 192, 14, 16), (346, 188, 12, 16), (378, 196, 16, 14), (410, 186, 12, 16), (440, 196, 14, 14), (470, 204, 12, 16), (492, 202, 12, 14)) {
    pl(((cx - w / 2, cy - h / 2), (cx, cy - h / 2 - 2), (cx + w / 2, cy - h / 2), (cx + w / 2, cy + h / 2), (cx, cy + h / 2 + 2), (cx - w / 2, cy + h / 2)), th: 0.7pt, close: true, fill: greyf)
  }
  // 骨架（SK105 左：散乱骨骼线）
  // 腿骨/长骨（斜线）
  draw.line(P(238, 96), P(300, 130), stroke: (paint: grey, thickness: 1.0pt))
  draw.line(P(252, 84), P(312, 116), stroke: (paint: grey, thickness: 1.0pt))
  draw.line(P(268, 92), P(330, 142), stroke: (paint: grey, thickness: 1.0pt))
  draw.line(P(252, 130), P(286, 160), stroke: (paint: grey, thickness: 1.0pt))
  draw.line(P(240, 150), P(252, 170), stroke: (paint: grey, thickness: 1.0pt))
  // 肋骨/脊柱（短横线列）
  for i in range(6) {
    draw.line(P(204 + i * 6, 72 + i * 3), P(224 + i * 6, 86 + i * 3), stroke: (paint: grey, thickness: 0.8pt))
  }
  // 头骨（左上小圆）
  cc(206, 66, 9, th: 0.8pt, col: grey)
  draw.line(P(198, 60), P(214, 72), stroke: (paint: grey, thickness: 0.7pt))
  // 骨盆（椭圆）
  cc(244, 118, 7, th: 0.7pt, col: grey)
  // SK105 的随葬品字母
  lab(194, 48, "D", sz: 6.4pt)
  lab(228, 70, "A, B, C, G", sz: 6.2pt)
  lab(202, 96, "F", sz: 6.4pt)
  lab(210, 178, "E", sz: 6.4pt)
  lab(254, 172, "H, I, J", sz: 6.2pt)
  lab(240, 104, "SK105", sz: 7.4pt)
  // SK106（右侧：零散骨骼 + 器物）
  draw.line(P(356, 96), P(400, 120), stroke: (paint: grey, thickness: 1.0pt))
  draw.line(P(340, 100), P(386, 132), stroke: (paint: grey, thickness: 1.0pt))
  draw.line(P(374, 82), P(420, 108), stroke: (paint: grey, thickness: 1.0pt))
  draw.line(P(372, 110), P(420, 146), stroke: (paint: grey, thickness: 1.0pt))
  cc(374, 86, 6, th: 0.7pt, col: grey)
  cc(398, 152, 9, th: 0.8pt)
  cc(420, 100, 9, th: 0.8pt)
  cc(452, 92, 9, th: 0.8pt)
  pl(((376, 92), (392, 80), (400, 96)), th: 0.7pt, close: true)
  cc(430, 130, 12, th: 0.7pt)
  pl(((424, 140), (434, 150), (428, 164)), th: 0.7pt)
  lab(398, 112, "SK106", sz: 7.4pt)
  // 比例尺 0–40 cm
  draw.line(P(190, 230), P(250, 230), stroke: (paint: ink, thickness: 0.8pt))
  for i in range(5) { draw.line(P(190 + i * 15, 226), P(190 + i * 15, 234), stroke: (paint: ink, thickness: 0.6pt)) }
  t(190, 244, "0", sz: 6pt)
  t(262, 240, "40 cm", sz: 6.4pt)
  // 指北针（框内右侧）
  draw.line(P(492, 150), P(492, 182), stroke: (paint: ink, thickness: 0.8pt))
  pl(((492, 150), (497, 168), (492, 164), (487, 168)), th: 0.7pt, close: true, fill: ink)
  t(491, 194, "N", sz: 6.6pt)
  // 框底说明文字
  t(346, 274, "Excavator's Sketch 的 SK105 与 SK106", sz: 7.4pt)

  // ==================== 中部 D–J 器物 ====================
  // D：管状饰（小圆管 + 螺旋）
  pl(((384, 300), (410, 298), (414, 314), (390, 318)), th: 0.8pt, close: true)
  pl(((412, 300), (426, 304), (430, 320), (416, 322)), th: 0.8pt)
  cc(196, 316, 12, th: 0.9pt)
  cc(196, 316, 8, th: 0.7pt)
  lab(170, 330, "D", sz: 6.6pt)
  // E：碗（剖面图：左侧弧线 + 口沿 + 底部 + 右侧斜线）
  pl(((178, 344), (182, 400), (196, 430), (320, 430), (408, 420), (424, 344)), th: 1.0pt)
  pl(((178, 344), (310, 346), (424, 344)), th: 1.0pt)
  // 碗内壁（双线）
  pl(((184, 352), (188, 396), (200, 424), (316, 424), (398, 414), (416, 352)), th: 0.6pt)
  // 剖面中“F”字（碗内壁处）
  lab(212, 396, "F", sz: 6.6pt)
  lab(166, 446, "E", sz: 6.6pt)
  // G：两根长针 + 耳环
  // 针 1（带球形头）
  pl(((460, 330), (466, 332), (468, 420), (462, 446), (454, 430), (456, 360)), th: 0.8pt, close: true)
  cc(464, 326, 5, th: 0.8pt)
  // 针 2（带环头）
  cc(492, 326, 6, th: 0.8pt, fill: greyf)
  pl(((486, 336), (498, 336), (502, 430), (492, 446), (484, 430), (482, 360)), th: 0.8pt, close: true)
  // 耳环（小椭圆 + 环）
  cc(478, 458, 6, th: 0.8pt)
  cc(492, 458, 6, th: 0.8pt)
  lab(476, 470, "G", sz: 6.6pt)
  // H / I / J：三件手镯（串珠环/扭线环）
  // H：圆环，外圈由小珠组成
  let ring(cx, cy, r1, r2, n, kind: "珠") = {
    for i in range(n) {
      let a = 2 * calc.pi * i / n
      let x1 = cx + r1 * calc.cos(a)
      let y1 = cy + r1 * calc.sin(a)
      let x2 = cx + r2 * calc.cos(a)
      let y2 = cy + r2 * calc.sin(a)
      if kind == "珠" {
        draw.circle(P((x1 + x2) / 2, (y1 + y2) / 2), radius: (r1 - r2) * 0.55 * L, stroke: (paint: ink, thickness: 0.6pt), fill: white)
      } else {
        draw.line(P(x1, y1), P(x2, y2), stroke: (paint: ink, thickness: 1.6pt))
      }
    }
    draw.circle(P(cx, cy), radius: r1 * L, stroke: (paint: ink, thickness: 0.7pt))
    draw.circle(P(cx, cy), radius: r2 * L, stroke: (paint: ink, thickness: 0.7pt))
  }
  ring(206, 530, 46, 36, 40, kind: "珠")
  lab(184, 578, "H", sz: 6.6pt)
  // I：开口环（C 形，串珠）
  for i in range(32) {
    let a = calc.pi * 0.9 + i * (2 * calc.pi * 0.86 / 32)
    let cx = 322 + 48 * calc.cos(a)
    let cy = 530 + 46 * calc.sin(a)
    draw.circle(P(cx, cy), radius: 5 * L, stroke: (paint: ink, thickness: 0.6pt), fill: white)
  }
  lab(310, 582, "I", sz: 6.6pt)
  // J：圆环（扭线/珠串）
  for i in range(44) {
    let a = 2 * calc.pi * i / 44
    let cx = 446 + 46 * calc.cos(a)
    let cy = 530 + 46 * calc.sin(a)
    draw.line(P(cx - 4, cy - 2), P(cx + 4, cy + 2), stroke: (paint: ink, thickness: 1.2pt))
  }
  lab(430, 566, "J", sz: 6.6pt)

  // ==================== 底部框 L–R ====================
  box(184, 598, 510, 730, th: 1.0pt)
  // L：珠饰 1–7（不同形状的小珠）
  // 1 圆柱形
  pl(((206, 622), (218, 620), (220, 652), (208, 654)), th: 0.7pt, close: true)
  for i in range(4) { draw.line(P(208, 628 + i * 6), P(219, 627 + i * 6), stroke: (paint: ink, thickness: 0.5pt)) }
  // 2 球形
  cc(238, 632, 9, th: 0.8pt)
  draw.line(P(232, 626), P(244, 638), stroke: (paint: ink, thickness: 0.5pt))
  // 3 扁珠
  cc(258, 648, 7, th: 0.8pt)
  // 4 楔形
  pl(((216, 654), (232, 650), (236, 664), (220, 668)), th: 0.7pt, close: true)
  // 5 长珠
  pl(((232, 660), (244, 658), (246, 676), (234, 678)), th: 0.7pt, close: true)
  // 6 小珠
  cc(198, 660, 5, th: 0.7pt)
  // 7 大椭圆珠
  cc(274, 634, 8, th: 0.8pt)
  cc(274, 654, 8, th: 0.8pt)
  for (x, y, s) in ((224, 612, "1"), (252, 608, "2"), (272, 616, "3"), (212, 690, "4"), (244, 688, "5"), (202, 638, "6"), (296, 640, "7")) {
    t(x, y, s, sz: 5.2pt)
  }
  lab(196, 690, "L", sz: 6.6pt)
  // M：块状物（深色不规则小块，共 4）
  for (cx, cy, w) in ((330, 630, 12), (356, 624, 10), (336, 654, 12), (362, 650, 11)) {
    pl(((cx - w, cy - 4), (cx - w * 0.3, cy - 8), (cx + w, cy - 2), (cx + w * 0.5, cy + 6), (cx - w * 0.6, cy + 4)), th: 0.7pt, close: true, fill: rgb("#555555"))
  }
  lab(326, 672, "M", sz: 6.6pt)
  // N：花饰圆片（上下两件：放射纹 + 同心环）
  cc(396, 618, 16, th: 0.9pt)
  for i in range(12) { draw.line(P(396, 618), P(396 + 14 * calc.cos(i * 0.52), 618 + 14 * calc.sin(i * 0.52)), stroke: (paint: ink, thickness: 0.5pt)) }
  cc(396, 618, 5, th: 0.7pt)
  cc(396, 642, 14, th: 0.9pt)
  for i in range(10) { draw.line(P(388, 646), P(404, 638), stroke: (paint: ink, thickness: 0.5pt)) }
  lab(392, 672, "N", sz: 6.6pt)
  // O：环（大圆环 + 内圆 + 下侧横条）
  cc(476, 636, 26, th: 0.9pt)
  cc(476, 636, 14, th: 0.8pt)
  draw.line(P(446, 666), P(506, 666), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(446, 670), P(506, 670), stroke: (paint: ink, thickness: 0.7pt))
  lab(474, 686, "O", sz: 6.6pt)
  // P：小珠串（3 颗竖排，x89）
  for i in range(3) { cc(310, 700 + i * 8, 3.6, th: 0.6pt) }
  t(318, 704, "x89", sz: 5.2pt, anchor: "west")
  lab(310, 722, "P", sz: 6.6pt)
  // Q：小件（同心圆 + 弯钩，x13）
  cc(420, 700, 10, th: 0.8pt)
  cc(420, 700, 5, th: 0.7pt)
  pl(((410, 716), (414, 706), (426, 706), (430, 716), (422, 720)), th: 0.7pt, close: true)
  t(436, 706, "x13", sz: 5.2pt, anchor: "west")
  lab(418, 726, "Q", sz: 6.6pt)
  // R：轮形坠（圆 + 辐条 + 三角坠，x4）
  cc(496, 692, 20, th: 0.9pt)
  for i in range(6) { draw.line(P(496, 692), P(496 + 18 * calc.cos(i * 1.05), 692 + 18 * calc.sin(i * 1.05)), stroke: (paint: ink, thickness: 0.5pt)) }
  pl(((484, 712), (508, 712), (496, 728)), th: 0.8pt, close: true)
  t(518, 720, "x4", sz: 5.2pt, anchor: "west")
  lab(476, 730, "R", sz: 6.6pt)
  // 框内比例尺 0–5 cm
  scale(200, 716, w: 70, n: 5)
  t(200, 706, "0", sz: 5.6pt)
  t(276, 706, "5 cm", sz: 5.6pt)
})
