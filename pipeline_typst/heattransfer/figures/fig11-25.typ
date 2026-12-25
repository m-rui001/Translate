// =====================================================================
// 图 11.25 —— 分子间势能随分子中心间距 r 的变化（Lennard-Jones 曲线）
// 原图：figures/fig11-25.png（702×812）
// 说明：势能在 r = σ 附近达到极小值。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 702
#let H = 812
#let wcm = 8.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let red = rgb("#8c1c1c")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 坐标轴 =================
  arr((30, 404), (660, 404), t: 2.6pt, scale: 0.8)
  draw.line(P(30, 30), P(30, 760), stroke: st(ink, 2.6pt))
  // 竖直虚线（渐近线 r = σ）
  draw.line(P(30, 30), P(30, 760), stroke: st(ink, 2.2pt, dash: (10pt, 6pt)))
  draw.line(P(62, 30), P(62, 760), stroke: st(ink, 1.8pt, dash: (10pt, 6pt)))
  // 势能极小值水平虚线
  draw.line(P(60, 690), P(120, 690), stroke: st(ink, 2.0pt, dash: (10pt, 6pt)))

  // ================= 势能曲线 =================
  let pot = ()
  for i in range(1, 80) {
    let r = 0.72 + i * 0.035
    let f = calc.pow(0.6 / r, 12) - calc.pow(0.6 / r, 6)
    let xx = 30 + r * 350
    let yy = 404 - (-f * 470 - 285) * 0.9
    pot.push((xx, calc.max(calc.min(yy, 770), 30)))
  }
  // 用参数化点手工构造典型 LJ 形状（更稳定）
  let p2 = ((32, 10), (34, 120), (36, 230), (39, 330), (43, 420), (48, 500), (54, 570),
    (61, 640), (70, 675), (80, 690), (92, 688), (110, 670), (135, 630), (170, 580),
    (215, 535), (275, 490), (350, 455), (440, 432), (540, 420), (650, 413))
  curve(p2, stroke: st(red, 3.4pt))

  // ================= 标注 =================
  txt(420, 505, [分子中心间距], size: 14pt)
  txt(420, 560, [], size: 14pt)
  txt(420, 615, [$r$], size: 14pt)
  txt(10, 780, [$sigma$], size: 16pt)
})
