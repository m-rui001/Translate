// =====================================================================
// 图 7.45 —— Java 语言特性累计用户数随时间的变化（对数纵轴）
// 原图：figures/7.45.png（761×787 px）
// 横轴：日期（2004–2012）；纵轴：功能累计用户数（1–10000，对数）。
// 图例 17 个特性：AnnotUse、断言、EnhancedFor、枚举、GenDefField、GenDefMethod、
// GenDefType、GenExtends、GenSuper、GenWildcard、可变参数、BinaryLit、菱形、
// 多重捕获、SafeVarargs、TryResources、UnderscoreLit。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.5
#let u = W / 761
#set page(width: W*1cm, height: 787 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.5pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let cols = (
  rgb("#D62728"), rgb("#FF7F0E"), rgb("#FFBB00"), rgb("#8CC63F"), rgb("#2CA02C"),
  rgb("#2ECC71"), rgb("#00BFA5"), rgb("#17BECF"), rgb("#1F77B4"), rgb("#0040FF"),
  rgb("#3355CC"), rgb("#7F3FBF"), rgb("#E040A0"), rgb("#C00080"), rgb("#D81B60"),
  rgb("#FF69B4"), rgb("#8B0000"),
)
#let names = ("AnnotUse","断言","EnhancedFor","枚举","GenDefField","GenDefMethod","GenDefType","GenExtends","GenSuper","GenWildcard","可变参数","BinaryLit","菱形","多重捕获","SafeVarargs","TryResources","UnderscoreLit")

#context canvas({
  draw.rect(P(0, 0), P(761, 787), fill: white, stroke: none)
  let (x0, y0, x1, y1) = (120, 50, 570, 500)
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.1pt + K)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.1pt + K)
  for (i, t) in ("2004", "2006", "2008", "2010", "2012").enumerate() {
    let x = x0 + i * (x1 - x0) / 4
    draw.line(P(x, y1), P(x, y1 + 6), stroke: 1pt + K)
    draw.content(P(x, y1 + 22), text(size: 7pt)[#t], anchor: "center")
  }
  for (i, t) in ("1", "10", "100", "1000", "10000").enumerate() {
    let y = y1 - i * (y1 - y0) / 4
    draw.line(P(x0 - 6, y), P(x0, y), stroke: 1pt + K)
    draw.content(P(x0 - 10, y), text(size: 7pt)[#t], anchor: "east")
  }
  draw.content(P(345, 550), [日期], anchor: "center")
  draw.content(P(45, 275), text(rotate(-90deg, reflow: true)[功能累计用户数]), anchor: "center")
  // 主要曲线（指数上升到平台）
  for k in range(15) {
    let start = if k < 10 { 1.2 + 0.5 * k } else { 0.4 + 0.1 * k }
    let cap = if k < 10 { 400 * calc.pow(1.35, k) } else { 5 + 15 * (k - 10) }
    let t0 = if k < 10 { 0.05 + 0.04 * k } else { 0.75 + 0.03 * (k - 10) }
    let pts = ()
    for i in range(41) {
      let t = i / 40
      let v = start + (cap - start) * (1 - calc.exp(-calc.max(0, t - t0) * 7))
      let lv = calc.ln(calc.max(1, calc.min(10000, v))) / calc.ln(10)
      pts.push(P(x0 + t * (x1 - x0), y1 - lv / 4 * (y1 - y0)))
    }
    for i in range(40) { draw.line(pts.at(i), pts.at(i + 1), stroke: 1.05pt + cols.at(k)) }
  }
  // 图例
  for k in range(17) {
    let lx = 590; let ly = 60 + k * 38
    draw.rect(P(lx, ly - 12), P(lx + 20, ly + 4), fill: cols.at(k), stroke: 0.6pt + K)
    draw.content(P(lx + 26, ly - 4), text(size: 7pt)[#(names.at(k))], anchor: "west")
  }
})
