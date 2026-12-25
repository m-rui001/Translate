// =====================================================================
// 图 12-2 —— 从科学前提直接推出行动的逻辑错误与修正后的逻辑
// 原图：figures/ch12_fig2.png（1122×364）
// 上：仅“科学前提 → 行动”的逻辑跳跃（错误）；
// 下：科学前提 + 价值前提 → 行动（正确）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1122
#let H = 364
#let kit = kit(W, H, wcm: 15.0)
#let (P, rect, ln, txt, pl, circle) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl, kit.circle)
#let u = kit.u

#set page(width: 15.60cm, height: 4.94cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let c-premise = rgb("#d9e2ec")
#let c-values = rgb("#fdf2d0")
#let c-red = rgb("#d9302a")
#let c-green = rgb("#2f9a4a")
#let c-purple = rgb("#5a3a9a")

#let box(x0, y0, x1, y1, fill, radius: 14pt) = rect(x0, y0, x1, y1, fill: fill, stroke: st(ink, 1.6pt), radius: radius)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上排：逻辑谬误 =================
  txt(35, 48, [逻辑错误], size: 17pt, style: "italic", fill: c-red, anchor: "west", weight: "bold")
  // 红色禁止符号
  circle(90, 85, 30, fill: rgb("#f0a0a0"), stroke: st(c-red, 3.2pt))
  ln((70, 65), (110, 105), stroke: st(c-red, 4.5pt))

  // 科学前提
  box(208, 12, 515, 152, c-premise)
  txt(360, 42, [科学前提], size: 14pt, weight: "bold")
  txt(360, 78, [（气候正在], size: 13pt)
  txt(360, 108, [变暖）], size: 13pt)

  // 箭头
  draw.line(P(530, 65), P(610, 65), stroke: st(ink, 4.0pt), mark: (end: "stealth", scale: 0.8, fill: ink))
  txt(620, 78, [行动], size: 18pt, style: "italic", fill: c-purple, weight: "bold", anchor: "west")

  // ================= 下排：修正后的逻辑 =================
  txt(15, 242, [纠正], size: 17pt, style: "italic", fill: c-green, anchor: "west", weight: "bold")
  txt(15, 285, [逻辑], size: 17pt, style: "italic", fill: c-green, anchor: "west", weight: "bold")
  // 绿色对勾
  pl(((55, 320), (75, 340), (105, 300)), stroke: st(c-green, 5.0pt))

  // 科学前提
  box(205, 190, 518, 355, c-premise)
  txt(362, 220, [科学前提], size: 14pt, weight: "bold")
  txt(362, 256, [（气候正在], size: 13pt)
  txt(362, 286, [变暖）], size: 13pt)

  // 加号
  txt(540, 282, [+], size: 34pt, weight: "bold")

  // 价值前提
  box(558, 190, 910, 355, c-values)
  txt(734, 220, [价值前提], size: 14pt, weight: "bold")
  txt(734, 256, [（这种变暖有害，并且], size: 13pt)
  txt(734, 286, [应加以应对）], size: 13pt)

  // 箭头
  draw.line(P(925, 270), P(1005, 270), stroke: st(ink, 4.0pt), mark: (end: "stealth", scale: 0.8, fill: ink))
  txt(1015, 282, [行动], size: 18pt, style: "italic", fill: c-purple, weight: "bold", anchor: "west")
})
