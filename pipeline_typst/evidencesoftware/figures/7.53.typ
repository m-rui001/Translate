// =====================================================================
// 图 7.53 —— 数字字面量的首位数字分布（本福特定律 vs 浮动/整型/十六进制）
// 原图：figures/7.53.png（761×788 px）
// 横轴：数字（1–9，A–F）；纵轴：数字字面量（百分比，0–40）。
// 图例：本福特定律（红）、浮动（绿）、整型（青）、十六进制（紫）。
// 顶部文字：provided by Piantadosi.  Github–Local。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 761
#set page(width: W*1cm, height: 788 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let RD = rgb("#D02020")
#let GR = rgb("#60D020")
#let CY = rgb("#20C0C0")
#let PUR = rgb("#8020C0")

#let digits = ("1", "2", "3", "4", "5", "6", "7", "8", "9", "A", "B", "C", "D", "E", "F")
// 原图近似读数（百分比）
#let ser_ben = (30.1, 17.6, 12.5, 9.7, 7.9, 6.7, 5.8, 5.1, 4.6, 0, 0, 0, 0, 0, 0)
#let ser_flt = (41.5, 24.0, 13.5, 7.5, 18.0, 6.0, 5.5, 4.0, 2.5, 0, 0, 0, 0, 0, 0)
#let ser_int = (42.5, 20.0, 11.5, 8.5, 6.5, 5.5, 4.5, 3.5, 2.5, 0, 0, 0, 0, 0, 0)
#let ser_hex = (8.5, 10.0, 5.2, 8.0, 5.5, 6.5, 7.5, 5.2, 8.8, 8.0, 5.2, 7.0, 6.5, 5.0, 11.5)

#let polyline(vals, col) = {
  let pts = ()
  for (i, v) in vals.enumerate() {
    if v > 0 {
      pts.push(P(100 + i * 42, 600 - v / 45 * 520))
    }
  }
  for i in range(pts.len() - 1) { draw.line(pts.at(i), pts.at(i + 1), stroke: 1.4pt + col) }
}

#context canvas({
  draw.rect(P(0, 0), P(761, 788), fill: white, stroke: none)
  let (x0, y0, x1, y1) = (100, 50, 720, 600)
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.1pt + K)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.1pt + K)
  for (i, d) in digits.enumerate() {
    let x = 100 + i * (620 / 14)
    draw.line(P(x, y1), P(x, y1 + 6), stroke: 1pt + K)
    draw.content(P(x, y1 + 24), [#d], anchor: "center")
  }
  for (i, t) in ("0", "10", "20", "30", "40").enumerate() {
    let y = y1 - i * (y1 - y0) / 4
    draw.line(P(x0 - 6, y), P(x0, y), stroke: 1pt + K)
    draw.content(P(x0 - 10, y), [#t], anchor: "east")
  }
  draw.content(P(410, 680), [数字], anchor: "center")
  draw.content(P(36, 320), text(rotate(-90deg, reflow: true)[数字字面量（百分比）]), anchor: "center")
  // 三条曲线：横坐标按 15 个位置均分
  for (vals, col) in ((ser_ben, RD), (ser_flt, GR), (ser_int, CY), (ser_hex, PUR)) {
    let pts = ()
    for (i, v) in vals.enumerate() {
      if v > 0 { pts.push(P(100 + i * (620 / 14), y1 - v / 45 * (y1 - y0))) }
    }
    for i in range(pts.len() - 1) { draw.line(pts.at(i), pts.at(i + 1), stroke: 1.5pt + col) }
  }
  draw.content(P(130, 35), text(size: 8pt)[provided by Piantadosi.], anchor: "west")
  draw.content(P(430, 35), text(size: 10pt, fill: rgb("#D020A0"))[Github–Local], anchor: "west")
  for (k, lab) in ("本福特定律", "浮动", "整型", "十六进制").enumerate() {
    let ly = 80 + k * 44
    draw.rect(P(480, ly - 14), P(504, ly + 4), fill: (RD, GR, CY, PUR).at(k), stroke: 0.8pt + K)
    draw.content(P(512, ly - 5), text(size: 9pt)[#lab], anchor: "west")
  }
})
