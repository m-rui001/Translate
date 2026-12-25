// =====================================================================
// 图 9.x —— 带函数标签的二部图表示示例（原图 ch9_labeled_bip.png，870×198 px）
// 在二部图边上标注分配函数：●→d1 标 λe.5，d3→d2 标 λe.if e ⊒ 3 then ⊤ else ⊥。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16.0
#let PW = 870
#let PH = 198
#let u = W / PW
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let top-y = 37
#let bot-y = 165
#let xs = (205, 285, 380, 470)

#let dot(cx, cy) = draw.circle(P(cx, cy), radius: 5.5 * u, fill: black, stroke: none)
#let arr(a, b) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 1.3pt,
  mark: (end: "stealth", fill: black, scale: 1.7))

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---- 两排节点 ----
  dot(xs.at(0), top-y)
  dot(xs.at(0), bot-y)
  for i in range(1, 4) {
    draw.content(P(xs.at(i), top-y), text(size: 16.5pt)[$d_#i$], anchor: "center")
    draw.content(P(xs.at(i), bot-y), text(size: 16.5pt)[$d_#i$], anchor: "center")
  }

  // ---- 边与函数标签 ----
  // ● → ●
  arr((205, 45), (205, 156))
  // ● → d1，标签 λe.5
  arr((211, 45), (279, 153))
  draw.content(P(298, 104), text(size: 14.5pt)[$lambda e.5$], anchor: "center")
  // d3 → d2，标签 λe.if e ⊒ 3 then ⊤ else ⊥
  arr((462, 55), (387, 153))
  draw.content(P(578, 103), text(size: 12pt)[
    $lambda e."if" e ⊒ 3 "then" ⊤ "else" ⊥$
  ], anchor: "center")
})
