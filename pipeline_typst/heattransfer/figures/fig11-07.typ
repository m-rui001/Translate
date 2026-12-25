// =====================================================================
// 图 11.7 —— 控制体 R（边界 S）与其上的微元面 dS、通量 j_i 与速度 v
// 原图：figures/fig11-07.png（1128×858）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1128
#let H = 858
#let wcm = 12.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.0pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 控制体边界 S =================
  let S = ((140, 190), (160, 140), (250, 95), (360, 88), (470, 108), (570, 158), (655, 225),
    (720, 305), (775, 405), (812, 520), (812, 610), (780, 700), (705, 762), (600, 812),
    (490, 832), (390, 812), (300, 742), (210, 650), (130, 530), (82, 450), (58, 400),
    (62, 300), (102, 230))
  curve(S, stroke: st(ink, 2.6pt), close: true)
  // 边界左下角散点（示意壁面附近）
  for i in range(0, 140) {
    let a = 110 + calc.rem(i * 13, 150) * 1.0
    let t = 0.55 + calc.rem(i * 7, 40) / 100
    let xx = 300 + calc.rem(i * 31, 430)
    let yy = 590 + 235 * calc.abs(calc.sin(i * 0.7)) * (0.5 + 0.5 * calc.rem(i * 3, 10) / 10)
    if yy < 830 {
      draw.circle(P(xx, yy), radius: 1.2 * u, fill: ink, stroke: none)
    }
  }
  txt(115, 220, [$S$], size: 11pt)
  txt(250, 405, [$R$], size: 11pt)

  // ================= 表面微元 dS（小平行四边形） =================
  let dS = ((500, 295), (610, 205), (735, 325), (615, 408))
  pl(dS, fill: white, stroke: st(ink, 2.2pt), close: true)
  draw.circle(P(608, 305), radius: 4 * u, fill: ink, stroke: none)

  // 法向量 dS 箭头
  arr((612, 298), (718, 152), t: 2.2pt, scale: 0.8)
  txt(735, 150, [$arrow(S)$], size: 11pt)
  // 通量 j_i 箭头
  arr((608, 300), (680, 92), t: 2.2pt, scale: 0.8)
  txt(670, 55, [$arrow(j_i)$], size: 11pt)
  // 速度 v 箭头
  arr((608, 310), (855, 318), t: 2.2pt, scale: 0.8)
  txt(872, 320, [$arrow(v)$], size: 11pt)
  // 表面微元内的短法线
  draw.line(P(585, 315), P(635, 292), stroke: st(ink, 1.2pt))
  draw.line(P(602, 285), P(618, 335), stroke: st(ink, 1.2pt))

  // dS 引线与文字
  curve(((440, 220), (465, 218), (490, 240), (540, 250)), stroke: st(ink, 1.2pt))
  arr((525, 247), (548, 252), t: 1.2pt, scale: 0.5)
  txt(420, 218, [d$S$], size: 10pt)
  txt(790, 160, [单位法向量与 d$S$], size: 11pt)
  txt(790, 220, [的乘积], size: 11pt)
  txt(790, 280, [], size: 11pt)

  // ================= dR 微元立方体与 r_i =================
  let cube = ((525, 600), (575, 592), (608, 610), (608, 638), (560, 648), (525, 628))
  pl(cube, stroke: st(ink, 1.8pt, dash: (8pt, 5pt)), close: true)
  pl(((525, 600), (560, 618), (608, 610)), stroke: st(ink, 1.4pt, dash: (6pt, 4pt)))
  pl(((560, 618), (560, 648)), stroke: st(ink, 1.4pt, dash: (6pt, 4pt)))
  txt(355, 600, [d$R$], size: 10pt)
  curve(((420, 605), (450, 602), (480, 620), (525, 624)), stroke: st(ink, 1.2pt))
  arr((510, 622), (532, 626), t: 1.2pt, scale: 0.5)

  // 位置矢量 r_i
  draw.circle(P(665, 515), radius: 9 * u, fill: ink, stroke: none)
  draw.line(P(675, 515), P(900, 522), stroke: st(ink, 2.4pt, dash: (12pt, 6pt)))
  curve(((900, 522), (925, 522), (940, 535), (965, 530)), stroke: st(ink, 1.2pt))
  txt(985, 525, [$r_i$], size: 11pt)
})
