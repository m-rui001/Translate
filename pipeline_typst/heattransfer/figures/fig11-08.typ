// =====================================================================
// 图 11.8 —— 水面附近 NH3 质量分数的分布与扩散方向
// 原图：figures/fig11-08.png（1147×964）
// 说明：界面（实线 y≈465）上侧为气体混合物（s 线），下侧为 NH3 水溶液
//       （u 线）；NH3 从溶液向气体扩散，界面两侧质量分数不连续。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1147
#let H = 964
#let wcm = 12.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.2pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 坐标轴 =================
  arr((320, 845), (320, 25), t: 2.0pt, scale: 0.7)
  txt(300, 40, [$x$], size: 11pt)
  arr((320, 845), (960, 865), t: 2.0pt, scale: 0.7)
  txt(900, 900, [$m_("NH"_3)$], size: 12pt)
  draw.line(P(320, 845), P(320, 865), stroke: st(ink, 1.6pt))
  draw.line(P(965, 860), P(965, 880), stroke: st(ink, 1.6pt))

  // ================= 界面与参考线 =================
  draw.line(P(78, 465), P(1100, 465), stroke: st(ink, 3.4pt))
  draw.line(P(350, 432), P(820, 432), stroke: st(ink, 2.0pt, dash: (14pt, 8pt)))
  draw.line(P(60, 502), P(840, 502), stroke: st(ink, 2.0pt, dash: (14pt, 8pt)))
  txt(350, 420, [$s$], size: 9.5pt)
  txt(825, 440, [$s$], size: 9.5pt)
  txt(350, 490, [$u$], size: 9.5pt)
  txt(840, 512, [$u$], size: 9.5pt)

  // ================= 两侧区域纹理 =================
  // 液相（界面下方）水平短线
  for i in range(0, 16) {
    let yy = 490 + i * 12
    let x0 = 105 + calc.rem(i * 23, 40)
    pl(((x0, yy), (x0 + 70 + calc.rem(i * 31, 90), yy)), stroke: st(ink, 0.9pt))
  }
  for i in range(0, 22) {
    let yy = 475 + i * 8
    let x0 = 600 + calc.rem(i * 29, 80)
    pl(((x0, yy), (x0 + 55, yy)), stroke: st(ink, 0.8pt))
  }
  // 气相（界面上方）散点
  for i in range(0, 70) {
    let xx = 830 + calc.rem(i * 37, 240)
    let yy = 360 + calc.rem(i * 19, 80)
    draw.circle(P(xx, yy), radius: 1.4 * u, fill: ink, stroke: none)
  }
  for i in range(0, 55) {
    let xx = 260 + calc.rem(i * 41, 280)
    let yy = 405 + calc.rem(i * 13, 45)
    draw.circle(P(xx, yy), radius: 1.2 * u, fill: ink, stroke: none)
  }

  // ================= 两条分布曲线 =================
  // 气相侧曲线（从界面 s 点向右上迅速上升）
  let gas = ()
  for i in range(0, 30) {
    let yy = 432 - i * 12
    let xx = 735 + 0.085 * (432 - yy) + 0.011 * calc.pow(432 - yy, 1.55)
    gas.push((calc.min(xx, 880), yy))
  }
  curve(gas, stroke: st(ink, 2.2pt))
  // 液相侧曲线（从界面 u 点向左下延伸）
  let liq = ()
  for i in range(0, 36) {
    let yy = 502 + i * 9.5
    let xx = 515 - 0.055 * (yy - 502) - 0.0056 * calc.pow(yy - 502, 1.65)
    liq.push((xx, yy))
  }
  curve(liq, stroke: st(ink, 2.2pt))
  // 界面两侧黑点
  draw.circle(P(735, 432), radius: 9 * u, fill: ink, stroke: none)
  draw.circle(P(515, 502), radius: 9 * u, fill: ink, stroke: none)
  // 竖向虚线与横轴标记
  draw.line(P(735, 432), P(735, 855), stroke: st(ink, 1.8pt, dash: (14pt, 8pt)))
  draw.line(P(515, 502), P(515, 855), stroke: st(ink, 1.8pt, dash: (14pt, 8pt)))
  txt(515, 900, [$m_("NH"_3 ",u")$], size: 11pt)
  txt(735, 900, [$m_("NH"_3 ",s")$], size: 11pt)

  // ================= 区域名称 =================
  txt(70, 485, [含水的], size: 9.8pt)
  txt(90, 525, [NH#sub[3] in], size: 9.8pt)
  txt(75, 565, [溶液], size: 9.8pt)
  txt(900, 385, [气体], size: 9.8pt)
  txt(900, 430, [混合物], size: 9.8pt)

  // 扩散方向
  txt(520, 635, [方向], size: 10pt)
  txt(520, 680, [NH#sub[3] diffusion in water], size: 10pt)
  arr((400, 595), (400, 725), t: 2.6pt, scale: 0.85)
})
