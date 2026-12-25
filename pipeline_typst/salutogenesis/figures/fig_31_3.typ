// =====================================================================
// 图 31.3 —— 工作与工作情境语义差异量表（CeTZ 手工重绘）
// 原图 1500×802 px；9 行 × 7 个圆圈。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 15.0
#let PW = 1500
#let PH = 802
#let U = W / PW
#let P(x, y) = (x * U, -y * U)
#set page(width: W * 1cm, height: PH * U * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial"), size: 8pt, lang: "zh")
#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  draw.content(P(750, 55), text(size: 10pt, weight: "bold")[您个人对目前的工作和工作状况总体感觉如何？], anchor: "center")
  let rows = (
    ([1r], [易于管理的], [难以管理的]),
    ([2], [无意义的], [有意义的]),
    ([3r], [结构化的], [非结构化的]),
    ([4r], [容易\\ 影响力], [不可能\\ 影响力]),
    ([5], [微不足道的], [重要的]),
    ([6r], [清晰], [不清楚]),
    ([7r], [可控的], [无法控制的]),
    ([8], [没有回报的], [有益的]),
    ([9r], [可预测的], [不可预测的]),
  )
  let ytop = 110
  for (i, r) in rows.enumerate() {
    let y = ytop + i * 75
    let fillc = if calc.even(i) { rgb("#F2F2F2") } else { white }
    draw.rect(P(155, y), P(1350, y + 70), fill: fillc, stroke: stroke(paint: rgb("#BBB"), thickness: 0.4pt))
    draw.content(P(180, y + 35), text(size: 8pt, r.at(0)), anchor: "center")
    draw.content(P(310, y + 35), text(size: 8pt, r.at(1)), anchor: "west")
    draw.content(P(1190, y + 35), text(size: 8pt, r.at(2)), anchor: "east")
    for j in range(0, 7) {
      let x = 500 + j * 76
      draw.circle(P(x, y + 35), radius: 10 * U, stroke: stroke(thickness: 1pt), fill: white)
    }
  }
})
