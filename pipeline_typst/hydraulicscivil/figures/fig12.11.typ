// =====================================================================
// 图 12.11 —— 仅用 C− 特征线由已知点确定未知点（自左上向右下）
// 原图：figures/fig12.11.png（469×371）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 469
#let H = 371
#let k = kit(W, H, wcm: 8.0)
#let (P, ln, txt, u) = (k.P, k.ln, k.txt, k.u)

#set page(width: 8.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 12pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  draw.line(P(68, 293), P(68, 30), stroke: st(ink, 1.5pt), mark: (end: "stealth", scale: 0.7, fill: ink))
  draw.line(P(68, 293), P(440, 293), stroke: st(ink, 1.5pt), mark: (end: "stealth", scale: 0.7, fill: ink))
  txt(58, 40, [$t$], size: 15pt)
  txt(448, 290, [$x$], size: 15pt)

  // C− 线：自 (j, i) 向右下到 (j+1, i−1)
  let top = (240, 72)
  let lft = (110, 248)
  let rgt = (375, 248)
  draw.line(P(top.at(0), top.at(1)), P(rgt.at(0), rgt.at(1)), stroke: st(ink, 1.6pt))
  draw.circle(P(top.at(0), top.at(1)), radius: 4.5 * u, fill: ink, stroke: none)
  draw.circle(P(rgt.at(0), rgt.at(1)), radius: 4.5 * u, fill: ink, stroke: none)
  draw.circle(P(lft.at(0), lft.at(1)), radius: 4.5 * u, fill: white, stroke: st(ink, 1.4pt))

  draw.line(P(68, 72), P(76, 72), stroke: st(ink, 1.3pt))
  draw.line(P(68, 248), P(76, 248), stroke: st(ink, 1.3pt))
  draw.line(P(110, 293), P(110, 285), stroke: st(ink, 1.3pt))
  draw.line(P(240, 293), P(240, 285), stroke: st(ink, 1.3pt))
  draw.line(P(375, 293), P(375, 285), stroke: st(ink, 1.3pt))
  txt(42, 72, [$i$], size: 15pt)
  txt(42, 248, [$i-1$], size: 15pt)
  txt(110, 318, [$j-1$], size: 15pt)
  txt(240, 318, [$j$], size: 15pt)
  txt(375, 318, [$j+1$], size: 15pt)
  txt(300, 155, [$C^-$], size: 15pt, style: "italic")
})
