// =====================================================================
// 图 10.16 —— 两平行大平板向黑体环境散热及两侧加反射屏的两种情形
// 原图：figures/fig10-16-zh.png（1072×455）
// 说明：T1 = 400 K、ε1 = 0.3 与 T2 = 300 K、ε2 = 0.5；
//       情形 a) 两侧向黑体环境敞开；情形 b) 两侧放置反射屏。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1072
#let H = 455
#let wcm = 12.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.6pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左壁（T1 = 400 K） =================
  draw.line(P(100, 40), P(100, 400), stroke: st(ink, 3.0pt))
  for y in range(45, 395, step: 16) {
    pl(((100, y), (118, y + 14)), stroke: st(ink, 1.1pt))
  }
  txt(50, 220, rotate(-90deg, reflow: true)[$T_1 = 400 "K"$], size: 9pt)
  // ε1 引线
  curve(((105, 290), (135, 285), (185, 285)), stroke: st(ink, 1.0pt))
  txt(200, 290, [$epsilon_1 = 0.3$], size: 9pt, anchor: "west")

  // ================= 右壁（T2 = 300 K） =================
  draw.line(P(975, 40), P(975, 400), stroke: st(ink, 3.0pt))
  for y in range(45, 395, step: 16) {
    pl(((975, y), (993, y + 14)), stroke: st(ink, 1.1pt))
  }
  txt(1035, 220, rotate(-90deg, reflow: true)[$T_2 = 300 "K"$], size: 9pt)
  // ε2 引线
  curve(((970, 300), (940, 295), (895, 295)), stroke: st(ink, 1.0pt))
  txt(880, 300, [$epsilon_2 = 0.5$], size: 9pt, anchor: "east")

  // ================= 中间说明文字 =================
  txt(530, 55, [情形 a)], size: 10pt)
  txt(530, 110, [两侧向黑体环境敞开], size: 10pt)
  txt(530, 175, [情形 b)], size: 10pt)
  txt(530, 230, [两侧放置反射屏], size: 10pt)
  // 指向底部间隙的箭头
  arr((760, 265), (600, 395), t: 1.2pt, scale: 0.6)

  // ================= 底部间隙线 =================
  pl(((80, 400), (430, 400)), stroke: st(ink, 1.4pt))
  pl(((520, 400), (700, 400)), stroke: st(ink, 1.4pt))
  pl(((760, 400), (1030, 400)), stroke: st(ink, 1.4pt))
})
