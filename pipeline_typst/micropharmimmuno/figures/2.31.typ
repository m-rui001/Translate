// =====================================================================
// 图 2.31 —— 衣原体（Chlamydia）的生活史：原体（EB）→ 网状体（RB）→ 包涵体
// 原图：2.31.jpg（766×726）
// 说明：顺时针环状流程，标注各阶段时间与结构名称。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 766
#let H = 726
#let k = kit(W, H, wcm: 13.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 13.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.2pt, lang: "zh")

#let cellc = rgb("#f4c85a")
#let cell-d = rgb("#c9962c")
#let cell-l = rgb("#fbe7a8")
#let eb = rgb("#9a8ad0")
#let eb-d = rgb("#5a4a98")
#let eb-l = rgb("#c8bce8")
#let rb = rgb("#e87a70")
#let rb-d = rgb("#a83a30")
#let rb-l = rgb("#f8b8b0")
#let gray = rgb("#8a7a68")

// 上皮细胞（圆角块 + 内部浅色椭圆）
#let cell(x0, y0, w: 172, h: 165, round: 44) = {
  draw.rect(P(x0, y0), P(x0 + w, y0 + h), fill: cellc, stroke: st(cell-d, 1.8pt), radius: round * k.u)
  // 内层亮斑（用椭圆近似）
  let pts = range(28).map(i => {
    let t = i / 28 * 2 * calc.pi
    (x0 + w * 0.5 + w * 0.30 * calc.cos(t), y0 + h * 0.58 + h * 0.24 * calc.sin(t))
  })
  curve(pts, fill: cell-l, stroke: none, close: true)
}
#let ebody(x, y, r: 5.2) = {
  circle(x, y, r, fill: eb-l, stroke: st(eb-d, 1.2pt))
  circle(x - r * 0.25, y - r * 0.25, r * 0.45, fill: rgb("#e4dcf8"), stroke: none)
}
#let rbody(x, y, rx: 10, ry: 6, rot: 0deg) = {
  let a = rot / 1rad
  let pts = range(14).map(i => {
    let t = i / 14 * 2 * calc.pi
    let lx = rx * calc.cos(t)
    let ly = ry * calc.sin(t)
    (x + lx * calc.cos(a) - ly * calc.sin(a), y + lx * calc.sin(a) + ly * calc.cos(a))
  })
  curve(pts, fill: rb-l, stroke: st(rb-d, 1.3pt), close: true)
  circle(x, y, 2.4, fill: rb, stroke: none)
}
// 柔和灰色流程箭头（弧形）
#let flow(pts, tip, dir) = {
  curve(pts, stroke: st(gray, 8pt))
  let l = calc.sqrt(dir.at(0) * dir.at(0) + dir.at(1) * dir.at(1))
  let (dx, dy) = (dir.at(0) / l, dir.at(1) / l)
  let (px, py) = (-dy, dx)
  let s = 9
  let bx = tip.at(0) - dx * s
  let by = tip.at(1) - dy * s
  pl((tip, (bx + px * s * 0.8, by + py * s * 0.8), (bx - px * s * 0.8, by - py * s * 0.8)),
     fill: gray, stroke: none, close: true)
}
// 带引线标注
#let lab(x, y, lines, lx, ly, anchor: "center") = {
  for i in range(lines.len()) {
    let ln = lines.at(i)
    txt(x, y + i * 17, ln, size: 8.4pt, anchor: anchor)
  }
  draw.line(P(lx, ly), P(x, y), stroke: st(ink, 1.1pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 顶部：上皮细胞 ----
  cell(292, 18, w: 140, h: 138, round: 40)
  txt(530, 50, [上皮细胞], size: 8.8pt)
  draw.line(P(522, 52), P(432, 80), stroke: st(ink, 1.1pt))

  // ---- 右上：原体侵入（12 hours）----
  cell(508, 166, w: 176, h: 160, round: 40)
  for (x, y) in ((524, 168), (548, 162), (572, 164), (600, 166), (538, 176)) { ebody(x, y) }
  ebody(556, 202) ; ebody(580, 186)
  lab(640, 112, ("原体",), 592, 142)
  draw.line(P(600, 162), P(652, 128), stroke: st(ink, 1.1pt))
  txt(598, 342, [12 小时], size: 8.4pt)
  flow(((432, 120), (466, 136), (486, 154)), (498, 162), (0.7, 0.7))

  // ---- 右中：网状体形成（24 hours）----
  cell(606, 356, w: 150, h: 160, round: 36)
  rbody(648, 374, rx: 11, ry: 6, rot: -30deg)
  rbody(672, 390, rx: 11, ry: 6, rot: 20deg)
  rbody(640, 404, rx: 10, ry: 6, rot: 40deg)
  lab(736, 300, ("网状体",), 672, 370)
  draw.line(P(716, 322), P(684, 368), stroke: st(ink, 1.1pt))
  txt(512, 510, [24 小时], size: 8.4pt)
  flow(((672, 328), (690, 340), (684, 360)), (680, 372), (-0.2, 0.9))

  // ---- 底部右：包涵体（Inclusion）----
  cell(510, 538, w: 176, h: 160, round: 40)
  // 包涵体（粉色椭圆，内部红点）
  let incl = range(26).map(i => {
    let t = i / 26 * 2 * calc.pi
    (590 + 50 * calc.cos(t), 588 + 28 * calc.sin(t))
  })
  curve(incl, fill: rgb("#f8d0cc"), stroke: st(rb-d, 1.4pt), close: true)
  for i in range(14) {
    let a = i * 2.4
    let rr = calc.rem(i * 0.37, 1.0)
    circle(590 + 36 * rr * calc.cos(a), 588 + 20 * rr * calc.sin(a), 4.6, fill: rb, stroke: st(rb-d, 1pt))
  }
  txt(736, 610, [包涵体], size: 8.8pt)
  draw.line(P(728, 612), P(646, 590), stroke: st(ink, 1.1pt))
  flow(((676, 520), (682, 534), (660, 544)), (640, 552), (-0.6, 0.6))

  // ---- 底部中：原体与网状体共存（48 hours）----
  cell(184, 542, w: 176, h: 160, round: 40)
  let incl2 = range(26).map(i => {
    let t = i / 26 * 2 * calc.pi
    (270 + 54 * calc.cos(t), 580 + 26 * calc.sin(t))
  })
  curve(incl2, fill: rgb("#f8d8cc"), stroke: st(rb-d, 1.2pt), close: true)
  for i in range(10) {
    circle(250 + i * 8, 574 + 14 * calc.sin(i * 1.4), 4.2, fill: rb, stroke: st(rb-d, 0.9pt))
    ebody(238 + i * 8.4, 594 + 8 * calc.cos(i * 1.1), r: 4.4)
  }
  txt(228, 504, [48 小时], size: 8.4pt)
  flow(((506, 638), (474, 640), (446, 628)), (432, 622), (-0.9, -0.3))

  // ---- 左中：大量原体 + 少量网状体 ----
  cell(22, 330, w: 176, h: 165, round: 40)
  let incl3 = range(26).map(i => {
    let t = i / 26 * 2 * calc.pi
    (110 + 56 * calc.cos(t), 388 + 34 * calc.sin(t))
  })
  curve(incl3, fill: rgb("#d8cff0"), stroke: st(eb-d, 1.4pt), close: true)
  for i in range(50) {
    let a = i * 2.399
    let rr = calc.sqrt(calc.rem(i * 0.618, 1.0))
    ebody(110 + 44 * rr * calc.cos(a), 388 + 24 * rr * calc.sin(a), r: 4.2)
  }
  rbody(88, 378, rx: 9, ry: 5, rot: 20deg)
  rbody(114, 398, rx: 9, ry: 5, rot: -25deg)
  lab(24, 314, ("原体",), 82, 356)
  draw.line(P(66, 330), P(92, 372), stroke: st(ink, 1.1pt))
  flow(((196, 548), (174, 520), (166, 500)), (162, 486), (-0.2, -1))

  // ---- 左上：原体裂解释放（72 hours）----
  cell(50, 132, w: 170, h: 165, round: 40)
  let incl4 = range(26).map(i => {
    let t = i / 26 * 2 * calc.pi
    (132 + 56 * calc.cos(t), 196 + 44 * calc.sin(t))
  })
  curve(incl4, fill: rgb("#c8bce8"), stroke: st(eb-d, 1.4pt), close: true)
  for i in range(60) {
    let a = i * 2.399
    let rr = calc.sqrt(calc.rem(i * 0.618, 1.0))
    ebody(132 + 46 * rr * calc.cos(a), 196 + 34 * rr * calc.sin(a), r: 4.0)
  }
  rbody(118, 190, rx: 8, ry: 5, rot: 10deg)
  rbody(146, 208, rx: 8, ry: 5, rot: -30deg)
  lab(64, 70, ("原体",), 100, 150)
  draw.line(P(80, 100), P(112, 158), stroke: st(ink, 1.1pt))
  txt(256, 296, [72 小时], size: 8.4pt)
  flow(((146, 330), (144, 314), (140, 300)), (138, 292), (-0.2, -1))

  // ---- 顶部左侧：释放出的游离原体 ----
  for (x, y) in ((150, 96), (168, 56), (188, 42), (206, 60), (226, 44), (240, 66), (162, 76),
                 (180, 86), (202, 36), (222, 84), (244, 42), (152, 52)) {
    ebody(x, y, r: 5)
  }
  txt(150, 20, [原体], size: 8.4pt)
  draw.line(P(196, 22), P(210, 40), stroke: st(ink, 1.1pt))
  draw.line(P(206, 26), P(232, 40), stroke: st(ink, 1.1pt))
  // 从左上细胞向上（释放）的箭头
  flow(((186, 140), (198, 108), (210, 88)), (216, 78), (0.5, -0.8))
  // 顶部细胞 → 右上细胞的连接箭头
  flow(((392, 112), (436, 130), (470, 146)), (484, 154), (0.7, 0.6))

  // ---- 中央标题 ----
  txt(385, 373, [衣原体生活史], size: 10.5pt, weight: "bold", style: "italic")
})
