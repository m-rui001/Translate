// =====================================================================
// 图 4.1 —— 宇宙中的能量（Energy in the Universe）
// 原图：figures/fig_4.1.png（831×763）
// 圆代表宇宙，内部列举各种能量形式；左侧 “us” 箭头指向地球/人类所在位置。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 831
#let H = 763
#let k = kit(W, H, wcm: 12.0)
#let (P, circle, ln, txt, u) = (k.P, k.circle, k.ln, k.txt, k.u)

#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.26pt, lang: "zh", region: "cn")

#let big(x, y, body) = txt(x, y, body, size: 7.16pt, weight: "bold")
#let E(x, y, sb, size: 7.49pt) = draw.content(P(x, y), anchor: "center",
  text(font: "Times New Roman", weight: "bold", size: size)[E#sub[#sb]])

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题与圆（宇宙）
  txt(470, 42, [宇宙中的能量], size: 8.46pt, weight: "bold")
  circle(480, 425, 315, fill: none, stroke: st(ink, 1.4pt))
  txt(475, 735, [宇宙], size: 7.81pt, weight: "bold")

  // 各种能量形式
  E(570, 185, [动力学的])
  E(340, 265, [化学物质])
  E(445, 365, [等等])
  E(650, 360, [声音])
  E(360, 470, [电的])
  E(560, 505, [质量])
  E(365, 565, [质量])
  E(675, 550, [热量])

  // us 箭头 + 地球位置圆点
  txt(73, 355, [us], size: 7.16pt, weight: "bold")
  ln((120, 348), (180, 378), stroke: st(ink, 2.2pt), mark: (end: "stealth", scale: 0.7, fill: ink))
  for (x, y) in ((190, 348), (207, 372), (215, 358), (200, 395), (230, 398)) {
    circle(x, y, 6.5, fill: ink)
  }
})
