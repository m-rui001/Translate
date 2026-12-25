// =====================================================================
// 图 12.10 —— 特征线网格：Δt = Δx/a 时，由 (j−1, i−1)、(j+1, i−1) 求 (j, i)
// 原图：figures/fig12.10.png（469×371）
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

  // 坐标轴 t（上）与 x（右）
  draw.line(P(68, 293), P(68, 30), stroke: st(ink, 1.5pt), mark: (end: "stealth", scale: 0.7, fill: ink))
  draw.line(P(68, 293), P(440, 293), stroke: st(ink, 1.5pt), mark: (end: "stealth", scale: 0.7, fill: ink))
  txt(58, 40, [$t$], size: 15pt)
  txt(448, 290, [$x$], size: 15pt)

  // 特征点：(j,i) 在上，(j−1,i−1) 左下，(j+1,i−1) 右下
  let top = (243, 65)
  let lft = (110, 248)
  let rgt = (375, 248)
  draw.line(P(top.at(0), top.at(1)), P(lft.at(0), lft.at(1)), stroke: st(ink, 1.6pt))
  draw.line(P(top.at(0), top.at(1)), P(rgt.at(0), rgt.at(1)), stroke: st(ink, 1.6pt))
  for p in (top, lft, rgt) {
    draw.circle(P(p.at(0), p.at(1)), radius: 4.5 * u, fill: ink, stroke: none)
  }
  // 轴上的刻度与标签
  draw.line(P(68, 65), P(76, 65), stroke: st(ink, 1.3pt))
  draw.line(P(68, 248), P(76, 248), stroke: st(ink, 1.3pt))
  draw.line(P(110, 293), P(110, 285), stroke: st(ink, 1.3pt))
  draw.line(P(243, 293), P(243, 285), stroke: st(ink, 1.3pt))
  draw.line(P(375, 293), P(375, 285), stroke: st(ink, 1.3pt))
  txt(42, 65, [$i$], size: 15pt)
  txt(42, 248, [$i-1$], size: 15pt)
  txt(110, 318, [$j-1$], size: 15pt)
  txt(243, 318, [$j$], size: 15pt)
  txt(375, 318, [$j+1$], size: 15pt)
  txt(160, 155, [$C^+$], size: 15pt, style: "italic")
  txt(295, 155, [$C^-$], size: 15pt, style: "italic")
})
