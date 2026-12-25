// =====================================================================
// 图 12-3 —— 科学、倡导者与怀疑论者的三段论对比
// 原图：figures/ch12_fig3.png（1122×718）
// 科学单独：科学前提 → 不行动；倡导者：科学前提 + 价值前提 → 行动；
// 怀疑论者：科学前提 + 不同价值前提 → 不行动。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1122
#let H = 718
#let kit = kit(W, H, wcm: 15.0)
#let (P, rect, ln, txt, pl) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl)
#let u = kit.u

#set page(width: 15.73cm, height: 9.67cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let c-premise = rgb("#d9e2ec")
#let c-values = rgb("#fdf2d0")
#let c-red = rgb("#d9302a")
#let c-green = rgb("#2f9a4a")
#let c-purple = rgb("#5a3a9a")

#let box(x0, y0, x1, y1, fill, radius: 16pt) = rect(x0, y0, x1, y1, fill: fill, stroke: st(ink, 1.6pt), radius: radius)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 第一行：科学单独 ============
  txt(50, 60, [科学], size: 14pt, weight: "bold", anchor: "west")
  txt(50, 90, [单独], size: 14pt, weight: "bold", anchor: "west")
  box(180, 5, 492, 132, c-premise)
  txt(336, 34, [科学前提], size: 15pt, weight: "bold")
  txt(336, 70, [（气候正在], size: 14pt)
  txt(336, 100, [变暖）], size: 14pt)
  draw.line(P(508, 65), P(588, 65), stroke: st(ink, 4.2pt), mark: (end: "stealth", scale: 0.8, fill: ink))
  txt(600, 65, [否], size: 20pt, style: "italic", fill: c-red, weight: "bold", anchor: "west")
  txt(600, 104, [行动], size: 20pt, style: "italic", fill: c-red, weight: "bold", anchor: "west")

  // ============ 第二行：气候倡导者 ============
  txt(50, 278, [气候], size: 14pt, weight: "bold", anchor: "west")
  txt(50, 308, [倡导者], size: 14pt, weight: "bold", anchor: "west")
  box(175, 232, 492, 358, c-premise)
  txt(334, 260, [科学前提], size: 15pt, weight: "bold")
  txt(334, 296, [（气候正在], size: 14pt)
  txt(334, 326, [变暖）], size: 14pt)
  txt(528, 288, [+], size: 36pt, weight: "bold")
  box(556, 232, 892, 358, c-values)
  txt(724, 260, [价值前提], size: 15pt, weight: "bold")
  txt(724, 296, [（这种变暖有害，并且], size: 13.5pt)
  txt(724, 326, [应加以应对）], size: 13.5pt)
  draw.line(P(910, 290), P(990, 290), stroke: st(ink, 4.2pt), mark: (end: "stealth", scale: 0.8, fill: ink))
  txt(1005, 302, [行动], size: 20pt, style: "italic", fill: c-green, weight: "bold", anchor: "west")

  // ============ 第三行：气候怀疑论者 ============
  txt(40, 520, [气候], size: 14pt, weight: "bold", anchor: "west")
  txt(40, 550, [怀疑者], size: 14pt, weight: "bold", anchor: "west")
  box(175, 470, 497, 586, c-premise)
  txt(336, 496, [科学前提], size: 15pt, weight: "bold")
  txt(336, 532, [（气候正在], size: 14pt)
  txt(336, 562, [变暖）], size: 14pt)
  txt(528, 525, [+], size: 36pt, weight: "bold")
  box(556, 466, 900, 708, c-values, radius: 22pt)
  txt(728, 496, [价值前提], size: 15pt, weight: "bold")
  txt(728, 532, [（这种变暖有害，但], size: 13.5pt)
  txt(728, 562, [改变行为以], size: 13.5pt)
  txt(728, 592, [应对气候变化], size: 13.5pt)
  txt(728, 622, [将导致社会], size: 13.5pt)
  txt(728, 652, [更严重的扰动）], size: 13.5pt)
  draw.line(P(916, 548), P(996, 548), stroke: st(ink, 4.2pt), mark: (end: "stealth", scale: 0.8, fill: ink))
  txt(1008, 550, [否], size: 20pt, style: "italic", fill: c-red, weight: "bold", anchor: "west")
  txt(1008, 600, [行动], size: 20pt, style: "italic", fill: c-red, weight: "bold", anchor: "west")
})
