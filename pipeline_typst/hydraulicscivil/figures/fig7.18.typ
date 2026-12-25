// =====================================================================
// 图 7.18 —— 淹没斜平面（三维投影）上的几何与压力中心关系
// 原图：figures/fig7.18.png（1013×707）
// 标出水面、平面四角与 b₁、b₂、h、h'、e、η、CG、P、z、ζ 等尺寸/作用点。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1013
#let H = 707
#let k = kit(W, H, wcm: 14.0)
#let (P, txt, u) = (k.P, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let blue = rgb("#1f77b4")
#let dotl = (1.6pt, 3.2pt)

// 倾斜平面四角（三维投影）
#let A = (183, 410)
#let B = (385, 55)
#let C = (665, 210)
#let D = (455, 530)

// 尺寸斜线（端点短划）
#let dimline(a, b, lab, lx, ly, ang: 0deg) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(ink, 2.0pt))
  draw.line(P(a.at(0) - 5, a.at(1) + 9), P(a.at(0) + 9, a.at(1) - 8), stroke: st(ink, 2.2pt))
  draw.line(P(b.at(0) - 5, b.at(1) + 9), P(b.at(0) + 9, b.at(1) - 8), stroke: st(ink, 2.2pt))
  txt(lx, ly, lab, size: 16pt, angle: ang)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 水面
  draw.line(P(0, 20), P(405, 20), stroke: st(blue, 2.2pt))
  let wtri(x, y) = {
    draw.line(P(x - 13, y - 11), P(x + 13, y - 11), P(x, y + 4), close: true,
      fill: blue, stroke: st(blue, 0.8pt))
    draw.line(P(x - 9, y + 7), P(x + 9, y + 7), stroke: st(blue, 1.2pt))
    draw.line(P(x - 6, y + 12), P(x + 6, y + 12), stroke: st(blue, 1.2pt))
  }
  wtri(135, 20)

  // 平面（厚边）
  draw.line(P(A.at(0), A.at(1)), P(B.at(0), B.at(1)), stroke: st(ink, 4.0pt))
  draw.line(P(B.at(0), B.at(1)), P(C.at(0), C.at(1)), stroke: st(ink, 4.0pt))
  draw.line(P(C.at(0), C.at(1)), P(D.at(0), D.at(1)), stroke: st(ink, 4.0pt))
  draw.line(P(D.at(0), D.at(1)), P(A.at(0), A.at(1)), stroke: st(ink, 4.0pt))

  // 顶部小平面（水面处斜元）
  draw.line(P(300, 20), P(385, 55), stroke: st(ink, 2.4pt))
  draw.line(P(330, 20), P(415, 55), stroke: st(ink, 2.4pt))
  draw.line(P(300, 20), P(330, 20), stroke: st(ink, 2.4pt))
  draw.line(P(385, 55), P(415, 55), stroke: st(ink, 2.4pt))

  // 投影虚线
  draw.line(P(385, 55), P(665, 210), stroke: st(ink, 1.6pt, dash: dotl))
  draw.line(P(415, 20), P(900, 310), stroke: st(ink, 1.6pt, dash: dotl))
  draw.line(P(330, 20), P(183, 410), stroke: st(ink, 1.6pt, dash: dotl))
  draw.line(P(183, 410), P(455, 530), stroke: st(ink, 1.6pt, dash: dotl))
  draw.line(P(455, 530), P(985, 385), stroke: st(ink, 1.6pt, dash: dotl))
  // 平面内虚线（过 CG/P 的投影）
  draw.line(P(240, 375), P(800, 390), stroke: st(ink, 1.4pt, dash: dotl))
  draw.line(P(365, 280), P(610, 505), stroke: st(ink, 1.4pt, dash: dotl))

  // 重心 CG 与压力中心 P
  draw.line(P(428, 398), P(443, 412), stroke: st(ink, 1.8pt))
  draw.line(P(443, 398), P(428, 412), stroke: st(ink, 1.8pt))
  txt(482, 392, [CG], size: 17pt)
  draw.line(P(462, 430), P(477, 444), stroke: st(ink, 1.8pt))
  draw.line(P(477, 430), P(462, 444), stroke: st(ink, 1.8pt))
  txt(474, 452, [$P$], size: 16pt)
  // e 尺寸（斜向）
  draw.line(P(500, 428), P(528, 470), stroke: st(ink, 1.8pt))
  draw.line(P(494, 434), P(506, 424), stroke: st(ink, 2.0pt))
  draw.line(P(522, 476), P(534, 466), stroke: st(ink, 2.0pt))
  txt(530, 448, [$e$], size: 16pt)

  // η 高度（从 P 到平面底边）
  draw.line(P(360, 490), P(350, 430), stroke: st(ink, 2.2pt),
    mark: (end: "triangle", scale: 0.9, fill: ink))
  txt(342, 458, [$eta$], size: 16pt)

  // 左侧 z 尺寸
  // z2
  draw.line(P(48, 20), P(48, 410), stroke: st(ink, 2.0pt))
  draw.line(P(38, 28), P(58, 12), stroke: st(ink, 2.2pt))
  draw.line(P(38, 418), P(58, 402), stroke: st(ink, 2.2pt))
  txt(26, 200, [$z#sub[2]$], size: 17pt)
  // zP
  draw.line(P(93, 20), P(93, 330), stroke: st(red, 2.0pt))
  txt(78, 152, [$z#sub[P]$], size: 17pt, angle: -90deg)
  draw.line(P(83, 28), P(103, 12), stroke: st(ink, 2.2pt))
  draw.line(P(83, 338), P(103, 322), stroke: st(ink, 2.2pt))
  // zCG
  draw.line(P(180, 20), P(180, 240), stroke: st(ink, 2.0pt))
  txt(142, 185, [$z#sub[CG]$], size: 17pt)
  draw.line(P(170, 28), P(190, 12), stroke: st(ink, 2.2pt))
  draw.line(P(170, 248), P(190, 232), stroke: st(ink, 2.2pt))
  // z1
  draw.line(P(212, 20), P(212, 165), stroke: st(ink, 2.0pt))
  draw.line(P(202, 28), P(222, 12), stroke: st(ink, 2.2pt))
  txt(196, 88, [$z#sub[1]$], size: 17pt)

  // h' 与箭头、ζ 与 ε 角
  draw.line(P(255, 42), P(255, 92), stroke: st(ink, 2.8pt),
    mark: (end: "triangle", scale: 1.2, fill: ink))
  txt(272, 46, [$h'$], size: 17pt)
  draw.line(P(300, 20), P(330, 20), stroke: st(ink, 2.0pt))
  // ε 角
  draw.line(P(385, 20), P(415, 55), stroke: st(ink, 1.8pt))
  txt(345, 46, [$epsilon$], size: 17pt)
  draw.line(P(350, 45), P(370, 75), stroke: st(ink, 1.6pt))
  // ζ 箭头
  draw.line(P(300, 20), P(365, 130), stroke: st(ink, 2.0pt),
    mark: (end: "triangle", scale: 1.0, fill: ink))
  txt(318, 118, [$zeta$], size: 17pt)

  // b1、b2 尺寸（斜边延长）
  dimline((388, 172), (710, 365), [$b#sub[1]$], 562, 250, ang: -30deg)
  dimline((318, 482), (498, 590), [$b#sub[2]$], 398, 545, ang: -30deg)

  // 右侧 ζ 尺寸系列
  dimline((745, 255), (795, 385), [$zeta#sub[1]$], 750, 355, ang: -72deg)
  dimline((795, 440), (842, 560), [$zeta#sub[2]$], 765, 495, ang: -72deg)
  dimline((835, 300), (905, 590), [$zeta#sub[CG]$], 848, 420, ang: -72deg)
  dimline((880, 335), (940, 600), [$zeta#sub[P]$], 880, 430, ang: -72deg)
  // h（平面法向高度）
  dimline((700, 365), (790, 545), [$h$], 655, 485, ang: -66deg)
})
