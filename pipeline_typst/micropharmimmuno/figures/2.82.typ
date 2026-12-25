// =====================================================================
// 图 2.82 —— 血凝试验与血凝抑制试验原理（A/B/C 三行对照）
// 原图：2.82.jpg（758×516）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 758
#let H = 516
#let k = kit(W, H, wcm: 13.0)
#let (P, circle, curve, pl, txt, rect) = (k.P, k.circle, k.curve, k.pl, k.txt, k.rect)
#set page(width: 13.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.4pt, lang: "zh")

#let border = rgb("#3a4a8a")
#let hdrc = rgb("#e6e6f2")
#let rbc = rgb("#e85448")
#let rbc-d = rgb("#a83a30")
#let rbc-l = rgb("#f8a096")
#let virc = rgb("#c8d4e8")
#let vird = rgb("#6a7a9a")
#let gold = rgb("#c8a848")
#let gold-d = rgb("#8a7020")
#let green = rgb("#8cc04a")
#let green-d = rgb("#5a7a20")

// 红细胞
#let redcell(x, y, r) = {
  circle(x, y, r, fill: rbc, stroke: st(rbc-d, 1.6pt))
  circle(x, y, r * 0.62, fill: rgb("#e86a5c"), stroke: none)
  circle(x - r * 0.3, y - r * 0.3, r * 0.3, fill: rbc-l, stroke: none)
}
// 病毒颗粒（蓝灰刺球）
#let virus(x, y, r) = {
  for i in range(10) {
    let a = i * 36deg
    draw.line(P(x + r * calc.cos(a), y + r * calc.sin(a)), P(x + (r + 4) * calc.cos(a), y + (r + 4) * calc.sin(a)),
              stroke: st(vird, 1.6pt))
  }
  circle(x, y, r, fill: virc, stroke: st(vird, 1.4pt))
  for i in range(4) {
    let a = i * 1.4
    circle(x + r * 0.4 * calc.cos(a), y + r * 0.4 * calc.sin(a), 2, fill: rgb("#5a6a9a"), stroke: none)
  }
}
// 抗体（黄色小 Y）
#let antibody(x, y, rot) = {
  let a = if type(rot) == angle { rot / 1rad } else { rot }
  let rp(px, py) = (x + px * calc.cos(a) - py * calc.sin(a), y + px * calc.sin(a) + py * calc.cos(a))
  for (p1, p2) in (((0, 6), (0, 0)), ((0, 0), (-9, -10)), ((0, 0), (9, -10))) {
    let q1 = rp(p1.at(0), p1.at(1))
    let q2 = rp(p2.at(0), p2.at(1))
    draw.line(P(q1.at(0), q1.at(1)), P(q2.at(0), q2.at(1)),
              stroke: (paint: gold-d, thickness: 5.4pt, cap: "round"))
    draw.line(P(q1.at(0), q1.at(1)), P(q2.at(0), q2.at(1)),
              stroke: (paint: gold, thickness: 3pt, cap: "round"))
  }
}
// 微孔板孔（圆环 + 中心点或红色弥散）
#let well(cx, cy, mode) = {
  circle(cx, cy, 32, fill: white, stroke: st(border, 2pt))
  if mode == "neg" {
    circle(cx, cy, 6, fill: rbc, stroke: st(rbc-d, 1pt))
  } else {
    // 弥散红色红细胞网（同心渐淡圆）
    for r in (28, 24, 19, 14, 8) {
      let alpha = 0.25
    }
    circle(cx, cy, 29, fill: rgb("#ef8a7c"), stroke: none)
    circle(cx, cy, 23, fill: rgb("#e85a4a"), stroke: none)
    circle(cx, cy, 16, fill: rgb("#d83a2a"), stroke: none)
    circle(cx, cy, 8, fill: rgb("#c82818"), stroke: none)
    circle(cx, cy, 32, fill: none, stroke: st(border, 2pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 表头 ----
  rect(0, 0, 758, 50, fill: hdrc, stroke: st(border, 1.4pt))
  txt(222, 25, [组分], size: 9.6pt, weight: "bold")
  txt(438, 25, [相互作用], size: 9.6pt, weight: "bold")
  txt(646, 25, [微量滴定结果], size: 9.6pt, weight: "bold")

  // ---- 行标签 ----
  for (y0, lab) in ((50, [A]), (206, [B]), (362, [C])) {
    rect(0, y0, 58, y0 + 154, fill: hdrc, stroke: st(border, 1.2pt))
    txt(29, y0 + 77, lab, size: 10.5pt, weight: "bold")
  }

  // ================= 行 A =================
  // Components：RBCs
  txt(222, 62, [红细胞], size: 9pt)
  for (x, y) in ((182, 96), (220, 86), (256, 96), (182, 134), (220, 142)) { redcell(x, y, 14) }
  // Interaction：RBCs
  for (x, y) in ((414, 92), (450, 84), (486, 94), (414, 130), (450, 138)) { redcell(x, y, 14) }
  // 结果：No reaction
  txt(644, 70, [无反应], size: 9pt)
  well(644, 132, "neg")

  // ================= 行 B =================
  // Components：Virus + RBCs
  txt(104, 222, [病毒], size: 9pt)
  for (x, y) in ((86, 260), (112, 252), (100, 276), (126, 272), (92, 294), (118, 290)) { virus(x, y, 11) }
  txt(150, 276, [+], size: 14pt)
  txt(222, 222, [红细胞], size: 9pt)
  for (x, y) in ((192, 256), (226, 246), (258, 258), (192, 290), (228, 296), (262, 286)) { redcell(x, y, 14) }
  // 绿色反应箭头 →
  draw.line(P(304, 270), P(348, 270), stroke: st(green-d, 9pt), mark: (end: "triangle", fill: green-d, scale: 1.8))
  // Interaction：血凝团（红细胞与病毒交联成团）
  for (x, y) in ((410, 258), (440, 244), (470, 256), (432, 278), (462, 290), (490, 274), (422, 300), (486, 302)) {
    redcell(x, y, 13)
  }
  for (x, y) in ((424, 268), (452, 268), (476, 284), (440, 292), (466, 246), (410, 282)) { virus(x, y, 10) }
  // 等号
  txt(534, 270, [=], size: 13pt, weight: "bold")
  // 结果：Hemagglutination
  txt(644, 222, [血凝], size: 9pt)
  well(644, 282, "pos")

  // ================= 行 C =================
  // Components：Virus + Antibody + RBCs
  txt(96, 378, [病毒], size: 9pt)
  for (x, y) in ((80, 414), (106, 406), (94, 430), (120, 426), (88, 448), (114, 444)) { virus(x, y, 11) }
  txt(140, 424, [+], size: 14pt)
  txt(240, 378, [抗体], size: 9pt)
  for (x, y, r) in ((212, 404, 10deg), (240, 400, -20deg), (268, 408, 30deg), (226, 422, 60deg),
                    (254, 424, -50deg), (280, 426, 10deg), (240, 444, 80deg), (206, 444, -60deg)) {
    antibody(x, y, r)
  }
  txt(140, 486, [+], size: 14pt)
  txt(196, 486, [红细胞], size: 9pt)
  for (x, y) in ((232, 476), (264, 470), (296, 482), (244, 500), (280, 500)) { redcell(x, y, 13) }
  // 箭头 →
  draw.line(P(310, 470), P(352, 470), stroke: st(green-d, 9pt), mark: (end: "triangle", fill: green-d, scale: 1.8))
  // Interaction：抗体包裹病毒（不血凝），红细胞分散
  for (x, y, r) in ((416, 420, 10deg), (446, 412, -20deg), (476, 420, 30deg), (432, 444, 60deg),
                    (462, 446, -50deg), (492, 440, 10deg)) {
    virus(x, y, 11)
    antibody(x + 12, y - 10, r)
  }
  for (x, y) in ((410, 484), (446, 490), (484, 486), (456, 502), (420, 504)) { redcell(x, y, 13) }
  txt(534, 470, [=], size: 13pt, weight: "bold")
  // 结果：Hemagglutination inhibition
  txt(644, 380, [血凝], size: 9pt)
  txt(644, 398, [抑制], size: 9pt)
  well(644, 460, "neg")

  // ---- 网格线 ----
  for x in (58, 362, 520) {
    draw.line(P(x, 50), P(x, 516), stroke: st(border, 1.4pt))
  }
  for y in (50, 206, 362) {
    draw.line(P(0, y), P(758, y), stroke: st(border, 1.4pt))
  }
  draw.rect(P(0, 0), P(758, 516), stroke: st(border, 1.4pt), fill: none)
})
