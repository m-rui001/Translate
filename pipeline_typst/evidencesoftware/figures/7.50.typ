// =====================================================================
// 图 7.50 —— 条件语句（以子句数量分组）的百分比分布（对数纵轴）
// 原图：figures/7.50.png（749×758 px）
// 横轴：子句（1–5）；纵轴：条件（百分比，0.1–100，对数）。
// 多条彩色折线；长尾由原图量取近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 749
#set page(width: W*1cm, height: 758 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let cols = (
  rgb("#D02020"), rgb("#FF0000"), rgb("#FF7F0E"), rgb("#FFBB00"), rgb("#20A020"),
  rgb("#2ECC71"), rgb("#00BFA5"), rgb("#17BECF"), rgb("#1F77B4"), rgb("#0040FF"),
  rgb("#3355CC"), rgb("#7F3FBF"), rgb("#E040A0"), rgb("#C00080"), rgb("#8B0000"),
  rgb("#8CC63F"), rgb("#D8D020"), rgb("#00A0A0"), rgb("#8050D0"), rgb("#E06060"),
)
#let rnd(i) = { let v = calc.sin(i * 12.9898 + 8.8) * 43758.5453; v - calc.floor(v) }

#context canvas({
  draw.rect(P(0, 0), P(749, 758), fill: white, stroke: none)
  let (x0, y0, x1, y1) = (100, 40, 680, 570)
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.1pt + K)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.1pt + K)
  for (i, t) in ("1", "2", "3", "4", "5").enumerate() {
    let x = x0 + i * (x1 - x0) / 4
    draw.line(P(x, y1), P(x, y1 + 6), stroke: 1pt + K)
    draw.content(P(x, y1 + 24), [#t], anchor: "center")
  }
  for (i, t) in ("0.1", "0.5", "1.0", "5.0", "10.0", "50.0", "100.0").enumerate() {
    let y = y1 - i * (y1 - y0) / 6
    draw.line(P(x0 - 6, y), P(x0, y), stroke: 1pt + K)
    draw.content(P(x0 - 10, y), [#t], anchor: "east")
  }
  draw.content(P(390, 630), [子句], anchor: "center")
  draw.content(P(38, 305), text(rotate(-90deg, reflow: true)[条件（百分比）]), anchor: "center")
  // 多条衰减折线
  for k in range(20) {
    let decay = 1.0 + 0.9 * (k / 19)
    let pts = ()
    for i in range(5) {
      let n = i + 1
      let pct = 100 * calc.pow(0.5, (n - 1) * decay) * (0.75 + 0.5 * rnd(k * 10 + i))
      let lv = calc.ln(calc.max(0.1, calc.min(100, pct))) / calc.ln(10)
      let yy = y1 - (lv + 1) / 3 * (y1 - y0)
      pts.push(P(x0 + i * (x1 - x0) / 4, calc.max(y0, calc.min(y1, yy))))
    }
    for i in range(4) { draw.line(pts.at(i), pts.at(i + 1), stroke: 0.9pt + cols.at(k)) }
  }
})
