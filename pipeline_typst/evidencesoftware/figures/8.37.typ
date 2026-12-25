// =====================================================================
// 图 8.37 —— Android 各版本市场份额百分比（按 Android 版本 / 按日期）
// 原图：figures/8.37.png（760×750 px）
// 四面板 2×2：左列柔和色、右列粗体色；上排按 Android 版本，下排按日期（2010–2015）。
// 多色叠加面积（堆叠）近似重绘，纵轴 0–100%。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 760
#set page(width: W*1cm, height: 750 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let cols_soft = (rgb("#C4D8EA"), rgb("#F2C9B8"), rgb("#BFE0C0"), rgb("#E0D0EA"), rgb("#F5E8B0"), rgb("#B8DCD8"))
#let cols_bold = (rgb("#3A6FB5"), rgb("#E06030"), rgb("#39A050"), rgb("#8A4AA8"), rgb("#E8C020"), rgb("#20A0A8"))
#let years = ("2010", "2011", "2012", "2013", "2014", "2015")

#let area_panel(x0, y0, w, h, cols, day) = {
  draw.line(P(x0, y0), P(x0, y0 + h), stroke: 1pt + K)
  draw.line(P(x0, y0 + h), P(x0 + w, y0 + h), stroke: 1pt + K)
  for (i, t) in ("0", "25", "50", "75", "100").enumerate() {
    let y = y0 + h - i * h / 4
    draw.content(P(x0 - 6, y), text(size: 6.5pt)[#t], anchor: "east")
  }
  let n = 6
  for k in range(n) {
    let share(t, k) = {
      let base = 100 / n
      let b = 0.5 + 0.5 * calc.sin(k * 1.9 + t * (if day { 3.0 } else { 1.5 }))
      base * (0.4 + 1.2 * b)
    }
    let lower = t => { let s = 0; for kk in range(k) { s += share(t, kk) }; s }
    let pts = ()
    for i in range(11) {
      let t = i / 10
      let yv = calc.min(100, lower(t) + share(t, k))
      pts.push((x0 + t * w, y0 + h - yv / 100 * h))
    }
    for i in range(10) {
      let ya = y0 + h - calc.min(100, lower(i / 10)) / 100 * h
      let yb = y0 + h - calc.min(100, lower((i + 1) / 10)) / 100 * h
      draw.line(P(pts.at(i).at(0), ya), P(pts.at(i + 1).at(0), yb), P(pts.at(i + 1).at(0), pts.at(i + 1).at(1)), P(pts.at(i).at(0), pts.at(i).at(1)), close: true, fill: cols.at(k), stroke: none)
    }
  }
  for (i, yr) in years.enumerate() {
    let x = x0 + i * w / 5
    draw.content(P(x, y0 + h + 18), text(size: 6.5pt)[#yr], anchor: "center")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(760, 750), fill: white, stroke: none)
  area_panel(70, 40, 300, 280, cols_soft, true)
  area_panel(440, 40, 290, 280, cols_bold, true)
  area_panel(70, 400, 300, 280, cols_soft, false)
  area_panel(440, 400, 290, 280, cols_bold, false)
  draw.content(P(220, 20), text(size: 10pt)[按 Android 版本], anchor: "center")
  draw.content(P(585, 20), text(size: 10pt)[按 Android 版本], anchor: "center")
  draw.content(P(220, 380), text(size: 10pt)[按日期], anchor: "center")
  draw.content(P(585, 380), text(size: 10pt)[按日期], anchor: "center")
  draw.content(P(30, 180), text(rotate(-90deg, reflow: true)[市场份额（%）]), anchor: "center")
  draw.content(P(30, 540), text(rotate(-90deg, reflow: true)[市场份额（%）]), anchor: "center")
})
