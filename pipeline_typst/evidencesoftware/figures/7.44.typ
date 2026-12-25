// =====================================================================
// 图 7.44 —— 各 Java 版本代码风格一致性（均值百分比）随时间的变化
// 原图：figures/7.44.png（748×751 px）
// 横轴：日期（2006–2018）；纵轴：一致性（均值百分比，50–100）。
// 图例为 Java 版本 2.0–3.6.0；曲线按原图走势近似重绘。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 748
#set page(width: W*1cm, height: 751 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.5pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let cols = (
  rgb("#D62728"), rgb("#FF7F0E"), rgb("#FFBB00"), rgb("#8CC63F"), rgb("#2CA02C"),
  rgb("#2ECC71"), rgb("#00BFA5"), rgb("#17BECF"), rgb("#1F77B4"), rgb("#0040FF"),
  rgb("#3355CC"), rgb("#7F3FBF"), rgb("#E040A0"), rgb("#C00080"), rgb("#D81B60"),
)
#let vers = ("2.0","2.2","2.3","2.4","2.4.3","2.5","2.6","2.7","2.7.2","3.0","3.1","3.2","3.3.0","3.5.0","3.6.0")

#context canvas({
  draw.rect(P(0, 0), P(748, 751), fill: white, stroke: none)
  let (x0, y0, x1, y1) = (100, 40, 660, 420)
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.1pt + K)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.1pt + K)
  for (i, t) in ("2006", "2008", "2010", "2012", "2014", "2016", "2018").enumerate() {
    let x = x0 + i * (x1 - x0) / 6
    draw.line(P(x, y1), P(x, y1 + 6), stroke: 1pt + K)
    draw.content(P(x, y1 + 22), text(size: 7pt)[#t], anchor: "center")
  }
  for (i, t) in ("50", "60", "70", "80", "90", "100").enumerate() {
    let y = y1 - i * (y1 - y0) / 5
    draw.line(P(x0 - 6, y), P(x0, y), stroke: 1pt + K)
    draw.content(P(x0 - 10, y), text(size: 7pt)[#t], anchor: "east")
  }
  draw.content(P(380, 475), [日期], anchor: "center")
  draw.content(P(45, 230), text(rotate(-90deg, reflow: true)[一致性（均值百分比）]), anchor: "center")
  // 近似轨迹：起点/终点不同
  let ends = (47.0, 100.0, 62.0, 90.0, 49.0, 84.0, 49.0, 100.0, 100.0, 65.0, 66.0, 90.0, 95.0, 70.0, 100.0)
  let starts = (95.0, 92.0, 93.0, 94.0, 93.0, 91.0, 95.0, 96.0, 97.0, 92.0, 93.0, 94.0, 96.0, 95.0, 97.0)
  for k in range(15) {
    let pts = ()
    for i in range(13) {
      let t = i / 12
      let v = starts.at(k) + (ends.at(k) - starts.at(k)) * calc.pow(t, 1.4) + 2.5 * calc.sin(t * 5 + k)
      pts.push(P(x0 + t * (x1 - x0), y1 - calc.max(0, calc.min(1, (v - 45) / 55)) * (y1 - y0)))
    }
    for i in range(12) { draw.line(pts.at(i), pts.at(i + 1), stroke: 1.15pt + cols.at(k)) }
  }
  // 图例
  for k in range(15) {
    let lx = 90 + calc.rem(k, 2) * 130
    let ly = 500 + int(k / 2) * 25
    if k < 15 {
      draw.rect(P(lx, ly - 9), P(lx + 14, ly + 5), fill: cols.at(k), stroke: 0.6pt + K)
      draw.content(P(lx + 20, ly - 2), text(size: 7pt)[#(vers.at(k))], anchor: "west")
    }
  }
})
