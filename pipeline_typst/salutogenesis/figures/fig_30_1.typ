// =====================================================================
// 图 30.1 —— 大学健康与可持续发展战略框架（CeTZ 手工重绘）
// 原图 1500×1087 px。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 15.0
#let PW = 1500
#let PH = 1087
#let U = W / PW
#let P(x, y) = (x * U, -y * U)
#set page(width: W * 1cm, height: PH * U * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial"), size: 7.5pt, lang: "zh")
#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  let g1 = rgb("#BFBFBF")
  let g2 = rgb("#D9D9D9")
  let g3 = rgb("#A6A6A6")
  let lbl(x, y, body, sz: 8pt, fill: black, bold: false) = draw.content(P(x, y), text(size: sz, fill: fill, weight: if bold {"bold"} else {"regular"}, body), anchor: "center")
  // 顶部与底部驱动条（宽箭头形）
  draw.rect(P(300, 55), P(1080, 125), fill: g2, stroke: none)
  draw.content(P(690, 90), text(size: 9pt, weight: "bold")[高等教育驱动因素], anchor: "center")
  draw.rect(P(300, 960), P(1080, 1030), fill: g2, stroke: none)
  draw.content(P(690, 995), text(size: 9pt, weight: "bold")[公共卫生驱动因素], anchor: "center")
  // 左侧竖条
  draw.rect(P(30, 300), P(110, 500), fill: g2, stroke: none)
  draw.content(P(70, 400), rotate(90deg, reflow: false, text(size: 8pt)[基本原则]), anchor: "center")
  draw.rect(P(110, 300), P(200, 850), fill: g3, stroke: none)
  draw.content(P(155, 575), rotate(90deg, reflow: false, text(size: 8pt, fill: white, weight: "bold")[关键战略活动]), anchor: "center")
  // 右侧竖条
  draw.rect(P(1320, 300), P(1400, 500), fill: g2, stroke: none)
  draw.content(P(1360, 400), rotate(90deg, reflow: false, text(size: 8pt)[可交付成果和影响]), anchor: "center")
  // 中央 5 行横条
  let rows = (
    ([创造健康可持续的工作，\\ 学生、教职员工的学习和生活环境\\ & 访客], 8pt, g1, 210, 330),
    ([整个大学的方法], 9pt, g3, 370, 430),
    ([提高健康与可持续发展形象\\ 学习、研究和知识的发展\\ 交换], 8pt, g1, 470, 590),
    ([整个大学的方法], 9pt, g3, 630, 690),
    ([为健康、福祉做出贡献\\ 更广泛社区的可持续性], 8pt, g1, 730, 850),
  )
  for r in rows {
    let (body, sz, col, y0, y1) = r
    let fillc = if col == g3 { rgb("#999") } else { g1 }
    draw.rect(P(210, y0), P(1290, y1), fill: fillc, stroke: none)
    draw.content(P(750, (y0 + y1) / 2), text(size: sz, fill: if col == g3 { white } else { black }, weight: if col == g3 {"bold"} else {"regular"}, body), anchor: "center")
  }
  for x in (700, 780) {
    draw.line(P(x, 150), P(x, 200), stroke: stroke(thickness: 1.2pt), mark: (end: "stealth", fill: black, size: 4pt))
    draw.line(P(x, 860), P(x, 940), stroke: stroke(thickness: 1.2pt), mark: (end: "stealth", fill: black, size: 4pt))
  }
})
