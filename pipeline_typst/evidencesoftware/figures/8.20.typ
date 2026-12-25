// =====================================================================
// 图 8.20 —— Eclipse 中潜在错误报告时间与首次响应时间的箱线图（含缺口）
// 原图：figures/8.20.png（634×624 px）
// 纵轴（对数）：秒（1e+02–1e+08）。右图带凹口（notch）。
// 图中标注：潜在离群值、上铰链、第二四分位数、中位数、第一四分位数、下四分位数。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 9.6
#let u = W / 634
#set page(width: W*1cm, height: 624 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let YEL = rgb("#FFFF8C")

#let box(xc, y_lo, y_q1, y_med, y_q3, y_hi, notch: none, col: YEL) = {
  draw.line(P(xc, y_q3), P(xc, y_hi), stroke: 1.4pt + K)
  draw.line(P(xc, y_lo), P(xc, y_q1), stroke: 1.4pt + K)
  draw.line(P(xc - 25, y_hi), P(xc + 25, y_hi), stroke: 1.6pt + K)
  draw.line(P(xc - 25, y_lo), P(xc + 25, y_lo), stroke: 1.6pt + K)
  if notch == none {
    draw.rect(P(xc - 48, y_q3), P(xc + 48, y_q1), fill: col, stroke: 1.6pt + K)
  } else {
    let (nw, ny) = notch
    draw.line(P(xc - 48, y_q3), P(xc - 48, y_q1), P(xc - 48 + nw, y_med), P(xc - 48, y_q1))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(634, 624), fill: white, stroke: none)
  draw.line(P(68, 25), P(68, 500), stroke: 1.1pt + K)
  draw.line(P(68, 500), P(610, 500), stroke: 1.1pt + K)
  // 左箱线图与右（带缺口）箱线图（数值为原图近似）
  // 左：上端约 1e7，上铰链 1e5，中位 3e4，下铰链 1e3，下端 2e2
  box(190, 460, 380, 330, 250, 120)
  // 右：带缺口
  draw.line(P(440, 250), P(440, 120), stroke: 1.4pt + K)
  draw.line(P(440, 460), P(440, 380), stroke: 1.4pt + K)
  draw.line(P(415, 120), P(465, 120), stroke: 1.6pt + K)
  draw.line(P(415, 460), P(465, 460), stroke: 1.6pt + K)
  draw.line(P(392, 250), P(392, 380), P(440, 330), P(392, 380), close: true, fill: YEL, stroke: 1.6pt + K)
  draw.line(P(392, 250), P(488, 250), stroke: 1.6pt + K)
  draw.line(P(440, 330), P(488, 330), stroke: 1.6pt + K)
  draw.line(P(488, 250), P(488, 380), stroke: 1.6pt + K)
  draw.line(P(392, 330), P(392, 250), stroke: 1.6pt + K)
  // 坐标与标注
  for (y, t) in ((40, "1e+08"), (132, "1e+07"), (224, "1e+06"), (316, "1e+05"), (408, "1e+04"), (500, "1e+03")) {
    draw.content(P(60, y), text(size: 8pt)[#t], anchor: "east")
  }
  for (y, t) in ((40, "潜在离群值"), (132, "上铰链"), (224, "第二四分位数"), (316, "中位数"), (408, "第一四分位数"), (500, "下四分位数")) {
    draw.content(P(515, y), text(size: 8pt, fill: rgb("#0066CC"))[#t], anchor: "west")
    draw.line(P(250, y), P(510, y), stroke: (paint: rgb("#0066CC"), thickness: 0.6pt, dash: "dotted"))
  }
})
