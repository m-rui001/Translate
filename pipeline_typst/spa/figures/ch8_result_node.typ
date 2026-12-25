// =====================================================================
// 图 8.x —— 返回语句建模为对 result 的赋值（原图 ch8_result_node.png，225×123 px）
// 上方箭头进入方框，框内为 result = E（result 用等宽字体，E 用数学斜体）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 8.0
#let PW = 225
#let PH = 123
#let u = W / PW
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---- 方框 ----
  draw.rect(P(21, 65), P(202, 105), fill: white, stroke: 1.6pt)

  // ---- 框内文字：等宽 result、等号与数学斜体 E ----
  draw.content(P(110, 85), text(size: 21pt)[
    #text(font: ("Consolas", "DejaVu Sans Mono"))[result] #h(0.15em) $= E$
  ], anchor: "center")

  // ---- 上方入边箭头（箭头头部较大，紧贴方框顶边）----
  draw.line(P(105, 0), P(105, 59), stroke: 2.0pt,
    mark: (end: "stealth", fill: black, scale: 2.0))
})
