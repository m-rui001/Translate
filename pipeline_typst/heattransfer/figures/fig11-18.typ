// =====================================================================
// 图 11.18 —— 浓度边界层（y = δ_c）与壁面处的扩散通量 / 速度分布
// 原图：figures/fig11-18.png（1459×421）
// 说明：从壁面 y = 0 到边界面 e（y = δ_c），m2 由 m2,s 降到 m2,e；
//       右端为 u_e 对应的速度边界层分布。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1459
#let H = 421
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.0pt, lang: "zh", region: "cn")

#let red = rgb("#8c1c1c")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 坐标轴 =================
  arr((200, 345), (200, 15), t: 2.4pt, scale: 0.75)
  arr((80, 330), (1400, 330), t: 2.4pt, scale: 0.75)

  // ================= 边界 e（y = δ_c）虚线 =================
  draw.line(P(200, 105), P(1150, 105), stroke: st(ink, 2.0pt, dash: (14pt, 9pt)))
  txt(250, 112, [$e$], size: 9pt)
  txt(1120, 112, [$e$], size: 9pt)
  txt(5, 100, [$y = delta_c$], size: 11pt)

  // ================= 壁面 s（y = 0）实线与阴影 =================
  draw.line(P(95, 330), P(1450, 330), stroke: st(ink, 3.4pt))
  for i in range(0, 60) {
    let xx = 145 + i * 22
    pl(((xx, 332), (xx + 10, 348)), stroke: st(ink, 1.1pt))
  }
  txt(5, 320, [$y = 0$], size: 11pt)
  txt(215, 322, [$s$], size: 9pt)
  txt(1150, 322, [$s$], size: 9pt)

  // ================= 质量分数曲线 m2 =================
  let m2 = ()
  for i in range(0, 24) {
    let t = i / 23
    m2.push((350 + t * 240, 110 + 212 * calc.pow(t, 1.5)))
  }
  curve(m2, stroke: st(red, 2.6pt))
  draw.circle(P(350, 110), radius: 8 * u, fill: red, stroke: none)
  draw.circle(P(590, 322), radius: 8 * u, fill: red, stroke: none)
  txt(365, 72, [$m_(2,e)$], size: 11pt)
  txt(510, 265, [$m_(2,s)$], size: 11pt)

  // ================= 通量箭头 =================
  arr((800, 350), (800, 130), t: 2.2pt, scale: 0.7)
  txt(815, 185, [$n_(2,s)$], size: 11pt)
  arr((900, 330), (900, 215), t: 2.2pt, scale: 0.7)
  txt(925, 265, [$j_(2,s)$], size: 11pt)

  // ================= 右端速度边界层 =================
  draw.line(P(1150, 110), P(1150, 345), stroke: st(red, 2.0pt))
  let ucurve = ()
  for i in range(0, 22) {
    let t = i / 21
    ucurve.push((1150 + 165 * calc.pow(t, 0.35), 330 - t * 220))
  }
  curve(ucurve, stroke: st(red, 2.8pt))
  // 速度剖面箭头
  for yy in (145, 190, 235, 275, 310) {
    let t = (330 - yy) / 220
    let xx = 1150 + 165 * calc.pow(calc.max(t, 0.001), 0.35)
    arr((1150, yy), (xx, yy), t: 1.8pt, scale: 0.55)
  }
  txt(1230, 80, [$u_e$], size: 12pt)
})
