// =====================================================================
// 图 7.27 —— 某材料的工艺窗口（扫描速度—变量 A/B 的阶梯区）
// 原图：figures/fig7.27.jpg（510×277）
// 结构：纵轴 变量 B、横轴 变量 A；橙色重叠矩形为工艺窗口，
//       绿色阶梯带为可行域；下方扫描速度箭头与生产率方向标注。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 510
#let H = 277
#let kit = kit(W, H, wcm: 10.0)
#let (P, rect, circle, ln, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u)

#set page(width: 10.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let orange = rgb("#f5c09a")
#let green = rgb("#8fd05a")
#let red = rgb("#d82020")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴（箭头）
  draw.line(P(40, 44), P(40, 196), stroke: st(black, 1.6pt), mark: (end: "stealth", scale: 0.5))
  draw.line(P(40, 196), P(490, 196), stroke: st(black, 1.6pt), mark: (end: "stealth", scale: 0.5))
  txt(8, 20, [变量 B], size: 11pt, fill: rgb("#222222"), anchor: "west")
  txt(440, 214, [变量 A], size: 11pt, fill: rgb("#222222"), anchor: "west")

  // 橙色工艺窗口（4 个错位叠放矩形）
  draw.rect(P(110, 92), P(230, 166), fill: orange, stroke: none)
  draw.rect(P(176, 68), P(288, 142), fill: orange, stroke: none)
  draw.rect(P(232, 60), P(344, 130), fill: orange, stroke: none)
  draw.rect(P(296, 44), P(420, 146), fill: orange, stroke: none)
  // 绿色可行阶梯带
  pl(((140, 154), (196, 154), (196, 130), (246, 130), (246, 106), (300, 106), (300, 76), (344, 76), (344, 56), (398, 56), (398, 126), (344, 126), (344, 122), (246, 122), (246, 146), (196, 146), (196, 162), (140, 162)), close: true, fill: green, stroke: none)

  // 下方扫描速度箭头（绿色）
  draw.line(P(112, 240), P(430, 240), stroke: st(rgb("#3a9a2a"), 2.0pt), mark: (end: "stealth", scale: 0.55))
  txt(256, 258, [扫描速度], size: 12pt, fill: rgb("#222222"))
  txt(96, 262, [– 生产率], size: 11pt, fill: red)
  txt(404, 262, [+ 生产率], size: 11pt, fill: rgb("#3a9a2a"))
})
