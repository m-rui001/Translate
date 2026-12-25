// =====================================================================
// 图 10.14 —— Fe-30Mn-3Si-3Al 与 Fe-23Mn-0.5C 的 S-N 曲线及疲劳裂纹形貌
// 原图：figures/fig_10_14.png（804×846）
// (a) 应力幅-失效循环次数曲线（含试样尺寸插图）；(b)(c)(d) 光学显微裂纹扩展形貌示意
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 804
#let H = 846
#let wcm = 14.0
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.5pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) S-N 图 =================
  txt(4, 18, [(a)], size: 11pt, weight: "bold")
  rect(147, 26, 735, 417, fill: none, stroke: black + 0.8pt)
  let px(n) = 147 + calc.log(n / 1e4, base: 10) / 4 * 588
  let py(s) = 417 - s / 450 * 391
  // y 轴刻度：0..450，主刻度 50，次刻度 10
  for i in range(0, 10) {
    let s = i * 50
    draw.line(P(147, py(s)), P(154, py(s)), stroke: black + 0.6pt)
    txt(140, py(s), str(s), size: 8.5pt, anchor: "east")
  }
  for i in range(1, 46) {
    let s = i * 10
    if calc.rem(s, 50) != 0 {
      draw.line(P(147, py(s)), P(151, py(s)), stroke: black + 0.5pt)
    }
  }
  // x 轴对数刻度
  for d in range(4, 9) {
    let x = px(calc.pow(10, d))
    draw.line(P(x, 417), P(x, 424), stroke: black + 0.6pt)
    txt(x, 440, [$10^#d$], size: 9pt)
  }
  for d in range(4, 8) {
    for m in range(2, 10) {
      let x = px(m * calc.pow(10, d))
      draw.line(P(x, 417), P(x, 421), stroke: black + 0.5pt)
    }
  }
  txt(40, 220, [应力幅值（MPa）], size: 11pt, weight: "bold", rot: 90deg)
  txt(440, 462, [失效循环数], size: 11pt, weight: "bold")

  // 两条拟合点线（虚线）
  let dot = (paint: black, thickness: 0.8pt, dash: "dotted")
  draw.line(
    P(155, 51), P(200, 72), P(260, 102), P(330, 138), P(410, 178), P(490, 218),
    P(560, 244), P(620, 258), P(700, 262), P(735, 262),
    stroke: dot,
  )
  draw.line(
    P(315, 55), P(370, 72), P(440, 100), P(510, 132), P(580, 166), P(630, 190),
    P(670, 204), P(700, 208), P(735, 208),
    stroke: dot,
  )

  // Fe-30Mn-3Si-3Al：× 形标记
  let cross(cx, cy, col: black, s: 5.5) = {
    draw.line(P(cx - s, cy - s), P(cx + s, cy + s), stroke: col + 0.9pt)
    draw.line(P(cx - s, cy + s), P(cx + s, cy - s), stroke: col + 0.9pt)
  }
  for (cx, cy) in ((172, 78), (190, 91), (208, 119), (270, 174), (340, 208), (393, 240), (424, 255), (452, 272), (735, 262)) {
    cross(cx, cy)
  }
  // Fe-23Mn-0.5C：空心圆
  let circle-pt(cx, cy) = circ(cx, cy, 5, fill: white, stroke: black + 0.9pt)
  for (cx, cy) in ((318, 72), (346, 68), (356, 72), (365, 82), (440, 104), (458, 121), (480, 143), (512, 160), (546, 186), (617, 200), (656, 262)) {
    circle-pt(cx, cy)
  }
  // 未断箭头
  arrow((658, 262), (726, 262), stroke: black + 2.0pt, head: 18, wing: 6)
  arrow((733, 262), (800, 262), stroke: black + 2.0pt, head: 18, wing: 6)
  arrow((735, 210), (800, 210), stroke: black + 2.0pt, head: 18, wing: 6)
  txt(285, 196, [Fe-30Mn-3Si-3Al], size: 9pt)
  txt(495, 96, [Fe-23Mn-0.5C], size: 9pt)
  txt(688, 42, [R = -1], size: 9pt)
  txt(686, 64, [30 Hz], size: 9pt)

  // unbroken 图例框
  rect(545, 322, 730, 390, fill: white, stroke: black + 0.8pt)
  arrow((598, 343), (668, 343), stroke: black + 1.2pt, head: 12, wing: 4.5)
  txt(634, 374, [未断], size: 10pt)

  // 试样尺寸示意插图
  let px0 = 150
  let py0 = 300
  // 梯形过渡的板状拉伸试样
  ln(((150, 330), (222, 330), (230, 313), (338, 313), (346, 330), (438, 330), (438, 388), (346, 388), (338, 371), (230, 371), (222, 388), (150, 388)), stroke: black + 0.6pt)
  draw.line(P(212, 313), P(212, 371), stroke: black + 0.5pt)
  draw.line(P(358, 313), P(358, 371), stroke: black + 0.5pt)
  draw.line(P(368, 300), P(368, 388), stroke: black + 0.4pt)
  draw.line(P(223, 300), P(223, 330), stroke: black + 0.4pt)
  txt(230, 302, [R5], size: 5pt, rot: 90deg)
  txt(271, 294, [R100], size: 5pt, rot: 90deg)
  txt(276, 324, [$phi 3$], size: 5.5pt, rot: 90deg)
  txt(288, 340, [12], size: 5.5pt)
  txt(200, 350, [20], size: 5.5pt)
  txt(240, 362, [4], size: 5.5pt)
  txt(300, 374, [60], size: 5.5pt)
  txt(340, 370, [36], size: 5.5pt)
  draw.line(P(150, 355), P(212, 355), stroke: black + 0.4pt)
  draw.line(P(230, 362), P(300, 362), stroke: black + 0.4pt)
  draw.line(P(300, 374), P(358, 374), stroke: black + 0.4pt)
  draw.line(P(250, 330), P(250, 371), stroke: black + 0.5pt)
  txt(398, 356, [$phi 6$], size: 5.5pt, rot: 90deg)
  txt(370, 378, [单位：mm], size: 5.5pt)

  // ================= 下方显微形貌 (b)(c)(d) =================
  let bg = rgb("#c9c9c9")
  rect(82, 528, 300, 835, fill: bg, stroke: none)
  rect(305, 528, 524, 835, fill: bg, stroke: none)
  rect(529, 528, 744, 835, fill: bg, stroke: none)
  // 面板 (b)：均匀基体 + 少量夹杂 / 孔洞
  let pore(x, y, r) = circ(x, y, r, fill: rgb("#8f8f8f"), stroke: none)
  for (x, y, r) in ((120, 620, 2), (150, 655, 1.5), (190, 700, 3), (220, 745, 2), (170, 775, 2.5), (110, 720, 2), (260, 630, 2), (235, 590, 1.5), (200, 820, 2)) {
    pore(x, y, r)
  }
  circ(243, 760, 12, fill: rgb("#6a6a6a"), stroke: none)
  // 面板 (c)：竖向裂纹
  for (x, y, r) in ((330, 600, 2), (350, 660, 1.5), (340, 720, 2), (490, 690, 1.5), (500, 770, 2), (330, 790, 2), (470, 620, 1.5)) {
    pore(x, y, r)
  }
  circ(472, 765, 11, fill: rgb("#6a6a6a"), stroke: none)
  draw.line(
    P(395, 535), P(391, 560), P(398, 585), P(393, 610), P(399, 640), P(392, 665),
    P(398, 690), P(394, 720), P(400, 745), P(394, 770), P(398, 795), P(396, 828),
    stroke: rgb("#1a1a1a") + 2.2pt,
  )
  circ(398, 685, 11, fill: rgb("#1a1a1a"), stroke: none)
  // 面板 (d)：主裂纹 + 分支与粗大夹杂
  for (x, y, r) in ((560, 580, 2), (610, 640, 1.5), (700, 600, 2), (720, 700, 2), (560, 730, 1.5), (680, 810, 2), (730, 790, 1.5)) {
    pore(x, y, r)
  }
  circ(715, 750, 12, fill: rgb("#6a6a6a"), stroke: none)
  draw.line(
    P(622, 534), P(618, 570), P(626, 600), P(620, 635), P(628, 665), P(620, 700),
    P(626, 735), P(618, 770), P(624, 800), P(620, 830),
    stroke: rgb("#1a1a1a") + 2.5pt,
  )
  draw.line(P(626, 690), P(660, 705), P(648, 730), P(628, 745), stroke: rgb("#1a1a1a") + 1.8pt)
  circ(624, 680, 12, fill: rgb("#1a1a1a"), stroke: none)
  circ(630, 745, 9, fill: rgb("#1a1a1a"), stroke: none)
  // 白色虚线参考线
  let wdash = (paint: white, thickness: 1.0pt, dash: "dashed")
  draw.line(P(305, 555), P(744, 555), stroke: wdash)
  draw.line(P(305, 790), P(744, 790), stroke: wdash)

  // 面板标签与比例尺
  txt(104, 548, [(b)], size: 11pt, fill: white)
  txt(318, 548, [(c)], size: 11pt, fill: white)
  txt(548, 548, [(d)], size: 11pt, fill: white)
  for (x0, x1, xc) in ((195, 285, 240), (382, 473, 427), (595, 685, 640)) {
    txt(xc, 538, [100 µm], size: 10pt, weight: "bold")
    draw.line(P(x0, 552), P(x1, 552), stroke: black + 2.2pt)
  }
  // 加载方向
  draw.line(P(92, 710), P(155, 710), stroke: black + 1.8pt)
  draw.line(P(108, 703), P(92, 710), P(108, 717), stroke: black + 1.8pt)
  draw.line(P(139, 703), P(155, 710), P(139, 717), stroke: black + 1.8pt)
  txt(102, 772, [加载], size: 11pt)
  txt(110, 795, [方向], size: 11pt)
})
