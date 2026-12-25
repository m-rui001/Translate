// =====================================================================
// 图 5.3 —— 反应 A + B ⇌ C + D 的活化能曲线
// 原图：figures/fig_5.3.jpeg（869×621）
// 纵轴 free energy（high→low），横轴 time；峰处标 transition complex A–B，
// 虚线与双向箭头标 activation energy；右侧标 uncatalyzed / inorganic catalyst。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 869
#let H = 621
#let k = kit(W, H, wcm: 14.0)
#let (P, ln, curve, txt, u) = (k.P, k.ln, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.16pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题与反应式
  txt(470, 38, [反应的活化能], size: 10.4pt, weight: "bold")
  txt(455, 92, [A + B  ⇌  C + D], size: 10.4pt, weight: "bold")

  // 坐标轴
  ln((150, 120), (150, 550), stroke: st(ink, 2pt))
  ln((150, 550), (865, 550), stroke: st(ink, 2pt))
  txt(105, 155, [高], size: 7.49pt, weight: "bold", anchor: "east")
  txt(70, 320, [自由\能量], size: 8.32pt, weight: "bold")
  txt(105, 520, [低], size: 7.49pt, weight: "bold", anchor: "east")
  txt(470, 588, [时间], size: 10.4pt, weight: "bold")

  // 能量曲线（反应物平台 → 过渡态峰 → 产物平台）
  curve(((172, 342), (240, 340), (300, 335), (350, 300), (400, 230), (450, 185),
         (500, 182), (545, 215), (585, 285), (620, 380), (660, 470), (700, 535),
         (760, 540), (860, 540)), stroke: st(ink, 1.8pt))

  // 反应物与产物标记
  txt(240, 322, [A + B], size: 8.73pt, weight: "bold")
  txt(800, 515, [C + D], size: 8.73pt, weight: "bold")

  // 过渡态与峰
  txt(230, 142, [过渡复合物：], size: 7.07pt, weight: "bold")
  txt(455, 140, [A—B], size: 9.98pt, weight: "bold")
  ln((500, 190), (590, 190), stroke: st(ink, 1.2pt))
  txt(600, 190, [未催化的], size: 7.07pt, weight: "bold", anchor: "west")
  ln((575, 238), (600, 232), stroke: st(ink, 1.2pt))
  txt(614, 232, [无机催化剂], size: 7.07pt, weight: "bold", anchor: "west")

  // 活化能虚线基线与双箭头
  ln((175, 345), (760, 345), stroke: st(ink, 1.1pt, dash: (2pt, 2pt)))
  txt(465, 258, [活化\能量], size: 7.9pt, weight: "bold", style: "italic")
  ln((487, 340), (487, 193), stroke: st(ink, 1.5pt),
     mark: (start: "stealth", end: "stealth", scale: 0.55, fill: ink))
})
