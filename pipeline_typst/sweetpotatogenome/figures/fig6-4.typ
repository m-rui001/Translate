// 图 6.4：薯肉颜色的随机效应多区间作图（P 值分布 + 单倍型效应）
// 原图：figures/fig6-4.png（1442×871 px）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_sweet_lib.typ": *
#let W = 15
#let PW = 1442
#let PH = 871
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh")
#let x0 = 70
#let x1 = 1180
#let y0 = 470
#let ytop = 50
#let yof(v) = y0 - v / 6 * (y0 - ytop)
#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  panel(P, 14, 28, "(a)")
  draw.line(P(x0, y0), P(x1, y0), stroke: 0.9pt + ink)
  draw.line(P(x0, y0), P(x0, ytop), stroke: 0.9pt + ink)
  for v in (0, 1, 2, 3, 4, 5, 6) {
    draw.line(P(x0, yof(v)), P(x1, yof(v)), stroke: 0.3pt + rgb(210, 210, 210))
    draw.content(P(x0 - 8, yof(v)), text(size: 6.5pt)[#v], anchor: "east")
  }
  draw.content(P(28, 260), rotate(-90deg, reflow: true, text(size: 8pt)[−log₁₀ P]), anchor: "center")
  draw.content(P(620, 498), text(size: 8pt)[染色体], anchor: "center")
  // 曼哈顿式分布
  let cw = (x1 - x0) / 15
  for c in range(0, 15) {
    let a = x0 + c * cw
    let b = a + cw
    for k in range(0, 55) {
      let fx = pr(k, c * 5 + 1)
      let x = a + 3 + fx * (cw - 6)
      let bump = if c == 2 { calc.exp(-((fx - 0.55) * 5) * ((fx - 0.55) * 5)) } else if c == 11 { calc.exp(-((fx - 0.6) * 5) * ((fx - 0.6) * 5)) } else { 0 }
      let yv = 0.4 + 0.6 * pr(k, c * 5 + 2) + bump * (if c == 2 { 4.3 } else { 3.0 })
      draw.circle(P(x, yof(yv)), radius: 1.0 * u, fill: rgb(80, 80, 80), stroke: none)
    }
    draw.content(P((a + b) / 2, y0 + 16), text(size: 6.5pt)[#(c + 1)], anchor: "center")
  }
  // QTL 三角标记与 h_q² 标注
  for (cx, txt) in ((x0 + 2.55 * cw, "h_q² = 0.536"), (x0 + 11.55 * cw, "h_q² = 0.293")) {
    draw.line(P(cx, yof(6.3)), P(cx - 8, yof(6.8) + 4), P(cx + 8, yof(6.8) + 4), close: true, fill: rgb(20, 20, 20), stroke: none)
    draw.content(P(cx + 10, yof(5.9)), text(size: 7.5pt)[#txt], anchor: "west")
  }
  // 阈值线
  draw.line(P(x0, yof(3.2)), P(x1, yof(3.2)), stroke: (paint: rgb(40, 100, 180), thickness: 0.7pt, dash: (3pt, 2pt)))

  // 面板 b：两个 QTL 的单倍型预测效应（蓝增红减）
  panel(P, 14, 620, "(b)")
  let bx0 = 100
  let bx1 = 1260
  draw.line(P(bx0, 800), P(bx1, 800), stroke: 0.9pt + ink)
  draw.line(P(bx0, 650), P(bx0, 800), stroke: 0.9pt + ink)
  draw.content(P(52, 730), rotate(-90deg, reflow: true, text(size: 8pt)[对均值的影响]), anchor: "center")
  draw.content(P(680, 840), text(size: 8pt)[QTL 处的亲本单倍型], anchor: "center")
  // 两个 QTL 区域，各 4 根柱（蓝/红）
  for (g, cx) in ((0, 330), (1, 760)) {
    draw.content(P(cx, 640), text(size: 8.5pt, weight: "bold")[#(if g == 0 { "3 号染色体 QTL" } else { "12 号染色体 QTL" })], anchor: "center")
    for k in range(0, 4) {
      let x = cx - 130 + k * 68
      let sign = if g == 0 { if k < 2 { -1 } else { 0.6 } } else { if k < 2 { 0.5 } else { -0.8 } }
      let h = sign * 55
      draw.rect(P(x, 730), P(x + 46, 730 - h), fill: if h > 0 { rgb(50, 110, 190) } else { rgb(200, 50, 45) }, stroke: none)
      draw.content(P(x + 23, 730 + 12), text(size: 6.5pt)[H#(k + 1)], anchor: "center")
    }
    draw.line(P(cx - 170, 730), P(cx + 170, 730), stroke: 0.7pt + ink)
  }
})
