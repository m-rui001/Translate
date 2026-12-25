// 图 1.5 —— 泪液与尿液的机械冲洗作用（中文重绘）
// 左：眼表与泪液；中：人体泌尿系统示意；右：肾、输尿管、膀胱、尿道与盆底肌
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1000
#let H = 580
#let wcm = 15
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#263845")
#let slate = rgb("#6f8494")
#let line-c = rgb("#b9c8d2")
#let skin = rgb("#f4ddcf")
#let skin-d = rgb("#c9a18d")
#let hair = rgb("#3c4853")
#let coral = rgb("#e3907b")
#let coral-d = rgb("#b5604e")
#let blue = rgb("#4f9dc5")
#let blue-d = rgb("#2f789e")
#let amber = rgb("#efc66f")
#let amber-d = rgb("#c39a40")
#let purple = rgb("#8a6fb0")
#let muscle = rgb("#a6b9c6")

#let smooth(pts, close: false, fill: none, stroke: none) = {
  draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), close: close, fill: fill, stroke: stroke)
}
#let lbl(x, y, s, anchor: "center", size: 10pt, fill: ink, weight: "bold") = {
  draw.content(P(x, y), anchor: anchor, text(size: size, weight: weight, fill: fill)[#s])
}
#let leader(x1, y1, x2, y2) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: slate.transparentize(20%), thickness: 0.9pt))
}
#let flow(x1, y1, x2, y2, col: blue, th: 2.4pt) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: col, thickness: th),
    mark: (end: "stealth", scale: 0.55, fill: col))
}
#let microbe(x, y, r: 3.2, col: purple) = {
  draw.circle(P(x, y), radius: r * u, fill: col.transparentize(15%), stroke: none)
  draw.circle(P(x - r * 0.3, y - r * 0.3), radius: r * 0.35 * u, fill: white.transparentize(10%), stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 左：眼部与泪液 ============
  draw.circle(P(170, 255), radius: 126 * u, fill: rgb("#f8e8dd"), stroke: none)

  // 眼白（杏仁形）
  let eye = (
    (78, 258), (98, 236), (124, 220), (154, 211), (184, 210), (214, 219), (240, 236), (262, 258),
    (240, 280), (214, 297), (184, 306), (154, 307), (124, 298), (98, 282),
  )
  smooth(eye, close: true, fill: white, stroke: (paint: ink, thickness: 2.2pt))

  // 虹膜、瞳孔与高光
  draw.circle(P(170, 258), radius: 35 * u, fill: rgb("#96714d"), stroke: (paint: rgb("#5a422c"), thickness: 1.6pt))
  draw.circle(P(170, 258), radius: 24 * u, fill: rgb("#b98a5c"), stroke: none)
  draw.circle(P(170, 258), radius: 15 * u, fill: rgb("#211b17"), stroke: none)
  draw.circle(P(160, 247), radius: 6 * u, fill: white.transparentize(8%), stroke: none)

  // 上睑褶皱
  smooth(((94, 232), (118, 204), (150, 188), (186, 186), (220, 197), (248, 220)),
    stroke: (paint: skin-d, thickness: 2.3pt))

  // 睫毛
  for k in range(8) {
    let t = k / 7
    let x = 106 + 132 * t
    let y = 220 - 9 * calc.sin(t * calc.pi) + 6 * calc.pow(t - 0.45, 2)
    let dx = (t - 0.5) * 10 - 3
    draw.line(P(x, y), P(x + dx, y - 17), stroke: (paint: ink, thickness: 1.8pt))
  }

  // 内眦泪管
  draw.circle(P(103, 272), radius: 7 * u, fill: rgb("#f0b0ac"), stroke: (paint: coral-d, thickness: 1.2pt))
  draw.circle(P(103, 272), radius: 2.4 * u, fill: coral-d, stroke: none)

  // 泪滴与冲洗方向
  let drop(x, y, s: 1) = {
    let pts = (
      (x, y - 24 * s), (x + 9 * s, y - 6 * s), (x + 15 * s, y + 7 * s), (x + 11 * s, y + 16 * s),
      (x, y + 19 * s), (x - 11 * s, y + 16 * s), (x - 15 * s, y + 7 * s), (x - 9 * s, y - 6 * s),
    )
    smooth(pts, close: true, fill: rgb("#dceef7"), stroke: (paint: blue, thickness: 1.6pt))
    draw.circle(P(x - 4 * s, y + 4 * s), radius: 2.6 * s * u, fill: white.transparentize(5%), stroke: none)
  }
  drop(255, 345, s: 1.0)
  drop(282, 382, s: 0.7)
  flow(252, 292, 286, 330, col: blue, th: 2.2pt)
  microbe(300, 344, r: 3.2)
  microbe(314, 362, r: 2.6, col: blue-d)
  microbe(292, 300, r: 2.4)

  // 标签
  lbl(82, 76, [睫毛], size: 10.5pt)
  leader(94, 88, 126, 202)
  lbl(270, 84, [眼睑], size: 10.5pt)
  leader(256, 96, 218, 194)
  lbl(64, 438, [泪管], size: 10.5pt, anchor: "west")
  leader(92, 424, 100, 282)
  lbl(286, 430, [泪液], size: 10.5pt)
  leader(278, 418, 260, 362)

  // ============ 中：人体与泌尿系统 ============
  draw.rect(P(332, 42), P(662, 548), radius: 0.55, fill: rgb("#f3f8fb"), stroke: none)

  // 人体轮廓（中性简化人形）
  // 手臂（先画深色底描边再覆盖肤色）
  for pts in (((456, 196), (428, 292), (422, 366)), ((538, 196), (566, 292), (572, 366))) {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))),
      stroke: (paint: skin-d, thickness: 13pt, cap: "round", join: "round"))
    draw.line(..pts.map(p => P(p.at(0), p.at(1))),
      stroke: (paint: skin, thickness: 10.5pt, cap: "round", join: "round"))
    draw.circle(P(pts.last().at(0), pts.last().at(1) + 9), radius: 9.5 * u, fill: skin, stroke: (paint: skin-d, thickness: 1.2pt))
  }
  // 双腿
  for pts in (((478, 420), (472, 546)), ((516, 420), (522, 546))) {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))),
      stroke: (paint: skin-d, thickness: 19pt, cap: "round", join: "round"))
    draw.line(..pts.map(p => P(p.at(0), p.at(1))),
      stroke: (paint: skin, thickness: 16.5pt, cap: "round", join: "round"))
  }
  // 脚
  for (fx, dir) in ((472, -1), (522, 1)) {
    draw.line(P(fx, 548), P(fx + dir * 15, 550), stroke: (paint: skin-d, thickness: 11.5pt, cap: "round"))
    draw.line(P(fx, 548), P(fx + dir * 15, 550), stroke: (paint: skin, thickness: 9.2pt, cap: "round"))
  }
  // 颈部
  draw.rect(P(485, 136), P(509, 172), fill: skin, stroke: (paint: skin-d, thickness: 1.4pt))
  // 躯干
  let torso = (
    (468, 170), (452, 186), (444, 222), (446, 286), (452, 342), (462, 392), (476, 430),
    (496, 438), (516, 430), (530, 392), (540, 342), (546, 286), (548, 222), (540, 186), (524, 170),
  )
  smooth(torso, close: true, fill: skin, stroke: (paint: skin-d, thickness: 1.8pt))
  // 头部与短发
  draw.circle(P(497, 108), radius: 32 * u, fill: skin, stroke: (paint: skin-d, thickness: 1.8pt))
  let hair-top = (
    (465, 106), (468, 86), (481, 75), (497, 72), (513, 75), (526, 86), (529, 106),
    (521, 96), (510, 88), (497, 86), (484, 88), (473, 96),
  )
  smooth(hair-top, close: true, fill: hair, stroke: none)

  // 泌尿系统
  // 双肾
  for s in (-1, 1) {
    let cx = 497 + s * 24
    let kd = (
      (cx, 248), (cx + s * 10, 244), (cx + s * 17, 255), (cx + s * 16, 270),
      (cx + s * 8, 282), (cx - s * 2, 284), (cx - s * 6, 274), (cx - s * 5, 262), (cx - s * 2, 254),
    )
    smooth(kd, close: true, fill: coral, stroke: (paint: coral-d, thickness: 1.6pt))
  }
  // 输尿管
  let ureter-l = ((473, 281), (478, 312), (488, 338), (494, 356))
  let ureter-r = ((521, 281), (516, 312), (506, 338), (500, 356))
  for pts in (ureter-l, ureter-r) {
    smooth(pts, stroke: (paint: blue-d, thickness: 5.2pt))
    smooth(pts, stroke: (paint: blue, thickness: 3.2pt))
  }
  flow(480, 310, 491, 342, col: blue, th: 1.6pt)
  flow(514, 310, 503, 342, col: blue, th: 1.6pt)
  // 膀胱
  let bladder = (
    (480, 366), (514, 366), (526, 378), (528, 396), (516, 414), (496, 420), (476, 414), (464, 396), (466, 378),
  )
  smooth(bladder, close: true, fill: coral, stroke: (paint: coral-d, thickness: 1.8pt))
  smooth(((480, 376), (512, 376), (518, 390), (508, 405), (496, 408), (484, 405), (474, 390)),
    close: true, fill: rgb("#f6c5b2"), stroke: none)
  // 尿道与尿液流出
  draw.line(P(496, 420), P(496, 450), stroke: (paint: blue-d, thickness: 4.6pt))
  draw.line(P(496, 420), P(496, 450), stroke: (paint: blue, thickness: 2.8pt))
  flow(496, 442, 496, 474, col: blue, th: 2.2pt)
  microbe(482, 486, r: 3.0)
  microbe(510, 492, r: 2.6, col: blue-d)
  microbe(498, 505, r: 2.4, col: purple)

  // ============ 右上：肾脏 ============
  draw.circle(P(830, 145), radius: 80 * u, fill: white, stroke: (paint: line-c, thickness: 2pt))
  let kidney = (
    (830, 106), (852, 104), (870, 120), (875, 146), (866, 170), (846, 186), (824, 188),
    (808, 176), (816, 156), (804, 140), (808, 120),
  )
  smooth(kidney, close: true, fill: coral, stroke: (paint: coral-d, thickness: 2pt))
  smooth(((840, 118), (858, 120), (864, 140), (860, 160)), stroke: (paint: rgb("#f4b9a8"), thickness: 3.2pt))
  // 肾盂
  smooth(((818, 146), (832, 138), (842, 148), (836, 164), (820, 162)),
    close: true, fill: rgb("#f7c8b6"), stroke: (paint: coral-d, thickness: 1.1pt))
  // 输尿管
  let ureter = ((818, 176), (802, 190), (790, 203), (784, 212))
  smooth(ureter, stroke: (paint: blue-d, thickness: 10pt))
  smooth(ureter, stroke: (paint: blue, thickness: 7pt))
  flow(804, 190, 786, 210, col: blue, th: 2.2pt)

  lbl(830, 32, [肾脏], size: 10.5pt)
  leader(830, 44, 830, 102)
  lbl(710, 270, [输尿管], size: 10.5pt, anchor: "east")
  leader(716, 256, 780, 214)

  // ============ 右下：膀胱与盆底肌 ============
  draw.circle(P(830, 405), radius: 88 * u, fill: white, stroke: (paint: line-c, thickness: 2pt))
  // 输尿管入膀胱
  for (x1, x2) in ((806, 814), (854, 846)) {
    let pts = ((x1, 318), (x1, 334), (x2, 348), (x2, 360))
    smooth(pts, stroke: (paint: blue-d, thickness: 7pt))
    smooth(pts, stroke: (paint: blue, thickness: 4.6pt))
  }
  // 膀胱壁与内腔
  let bl = (
    (780, 386), (786, 360), (810, 344), (830, 340), (850, 344), (874, 360), (880, 386),
    (876, 418), (858, 442), (830, 450), (802, 442), (784, 418),
  )
  smooth(bl, close: true, fill: coral, stroke: (paint: coral-d, thickness: 2pt))
  smooth(((792, 388), (798, 368), (816, 356), (830, 353), (844, 356), (862, 368), (868, 388),
          (864, 412), (850, 430), (830, 436), (810, 430), (796, 412)),
    close: true, fill: rgb("#f7c9b8"), stroke: none)
  // 尿道
  let uth = ((830, 450), (830, 466), (830, 480))
  smooth(uth, stroke: (paint: blue-d, thickness: 8pt))
  smooth(uth, stroke: (paint: blue, thickness: 5pt))
  flow(830, 474, 830, 496, col: blue, th: 2.2pt)
  // 盆底肌
  for (a, b) in (((792, 462), (822, 472)), ((868, 462), (838, 472))) {
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)),
      stroke: (paint: rgb("#7f97a7"), thickness: 10.5pt, cap: "round"))
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)),
      stroke: (paint: muscle, thickness: 7.5pt, cap: "round"))
  }
  // 冲洗掉落的微生物
  microbe(816, 510, r: 3.0)
  microbe(846, 515, r: 2.6, col: blue-d)
  microbe(831, 524, r: 2.4, col: purple)

  lbl(712, 398, [膀胱], size: 10.5pt, anchor: "east")
  leader(718, 400, 766, 398)
  lbl(830, 550, [尿道], size: 10.5pt)
  leader(830, 538, 830, 504)
  lbl(982, 510, [盆底肌], size: 10.5pt, anchor: "east")
  leader(888, 500, 872, 470)
})
