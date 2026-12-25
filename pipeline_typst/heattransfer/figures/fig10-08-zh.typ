// =====================================================================
// 图 10.8 —— 两个微元表面 dA1、dA2 之间的辐射换热几何关系
// 原图：figures/fig10-08-zh.png（1505×1006）
// 说明：dA1 与 dA2 相距 s，法线 n 与连线夹角分别为 β1、β2；
//       dQ_net = dQ1→2 − dQ2→1。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1505
#let H = 1006
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.0pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左下：微元面 dA1（平板 1） =================
  let p1 = ((30, 940), (200, 860), (410, 890), (270, 962))
  pl(p1, fill: white, stroke: st(ink, 1.8pt), close: true)
  // 微元 dA1（粗黑小块）
  pl(((200, 900), (265, 912)), stroke: st(ink, 6pt))
  // 面内阴影
  for i in range(0, 5) {
    pl(((60 + i * 18, 925 - i * 8), (110 + i * 18, 935 - i * 8)), stroke: st(ink, 0.7pt))
  }
  for i in range(0, 5) {
    pl(((330 + i * 12, 895 - i * 5), (365 + i * 12, 905 - i * 5)), stroke: st(ink, 0.7pt))
  }
  txt(185, 930, [d$A_1$], size: 8.6pt)
  txt(420, 920, [$T_1$], size: 8.6pt)
  // 法线 n（竖直向上）
  arr((270, 850), (270, 520), t: 1.8pt, scale: 0.8)
  txt(245, 600, [$n$], size: 8.6pt)
  // 直角标记
  pl(((270, 830), (292, 830), (292, 852)), stroke: st(ink, 0.9pt))
  // β1 角弧
  let s0 = (270, 850)
  let s1 = (1180, 270)
  // 连线 s（粗线）
  draw.line(P(s0.at(0), s0.at(1)), P(s1.at(0), s1.at(1)), stroke: st(ink, 2.6pt))
  // β1 角度弧（法线与 s 之间）
  let a1 = calc.atan2(-(s1.at(1) - s0.at(1)), s1.at(0) - s0.at(0))
  let arc1 = ()
  for i in range(0, 16) {
    let a = 90deg - i * (90deg - a1) / 15
    arc1.push((270 + 95 * calc.cos(a), 850 - 95 * calc.sin(a)))
  }
  pl(arc1, stroke: st(ink, 1.0pt))
  txt(320, 690, [$beta_1$], size: 9pt)
  arr((355, 700), (305, 735), t: 1.0pt, scale: 0.5)

  // ================= 右上：微元面 dA2（曲面 2） =================
  // 曲面外轮廓
  let p2 = ((1180, 105), (1330, 42), (1455, 55), (1478, 165), (1470, 285), (1400, 325),
    (1240, 318), (1190, 245))
  curve(p2, fill: white, stroke: st(ink, 1.8pt), close: true)
  // 曲面内阴影
  for i in range(0, 7) {
    pl(((1215 + i * 8, 105 - i * 3), (1290 + i * 8, 95 - i * 3)), stroke: st(ink, 0.7pt))
  }
  for i in range(0, 8) {
    pl(((1310 + i * 13, 280 + i * 2), (1400 + i * 12, 300 + i * 2)), stroke: st(ink, 0.7pt))
  }
  // 微元 dA2（粗黑块）
  pl(((1300, 150), (1345, 175)), stroke: st(ink, 6pt))
  txt(1235, 150, [d$A_2$], size: 8.6pt)
  txt(1390, 40, [$T_2$], size: 8.6pt)
  // dA2 法线
  arr((1325, 155), (1090, 265), t: 1.8pt, scale: 0.8)
  txt(1090, 285, [$n$], size: 8.6pt)
  // 直角标记
  pl(((1305, 175), (1285, 190), (1305, 205)), stroke: st(ink, 0.9pt))

  // β2 角弧（dA2 法线与 -s 方向之间）
  txt(1065, 145, [$beta_2$], size: 9pt)
  let arc2 = ()
  for i in range(0, 16) {
    let a = 145deg + i * 12deg / 15
    arc2.push((1310 + 130 * calc.cos(a), 160 - 130 * calc.sin(a)))
  }
  pl(arc2, stroke: st(ink, 1.0pt))
  arr((1095, 175), (1145, 210), t: 1.0pt, scale: 0.5)
  // 右向小箭头（n 方向）
  arr((980, 290), (1055, 270), t: 1.1pt, scale: 0.5)

  // ================= 公式与距离标注 =================
  txt(1160, 500, [d$Q_"net"$ = d$Q$(1 to 2) − d$Q$(2 to 1)], size: 9pt)
  txt(980, 715, [热量传播距离 = $s$], size: 9pt)
  pl(((900, 705), (840, 680), (700, 620), (630, 585)), stroke: st(ink, 1.0pt))
  // 连线上的方向箭头（s 方向）
  draw.line(P(1245, 250), P(1290, 235), stroke: st(ink, 2.6pt))
})
