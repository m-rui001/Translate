// 图 9.10 声道频率随年份的变化：(上) ~60 Hz Unit 2 分量 (下) ~100 Hz Unit 3 分量
#set page(width: 9.5cm, height: 13.33cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 565
#let H = 793
#let u = 9.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let gl = luma(225)
#let blue = rgb("#2a3fa8")
#let red = rgb("#c94a2a")
#let green = rgb("#2a9a4a")

// 散点+趋势面板
#let trendpanel(y0, y1, title, ymin, ymax, ytick, slope, seed) = {
  draw.content(P(283, y0 - 10), anchor: "center", text(size: 13pt, fill: ink)[#title])
  let x0 = 62
  let x1 = 548
  let py0 = y0 + 14
  let py1 = y1 - 46
  draw.rect(P(x0, py0), P(x1, py1), fill: white, stroke: 0.8pt + ink)
  let fx(year) = x0 + (year - 2001.6) / 10.8 * (x1 - x0)
  let fy(v) = py1 - (v - ymin) / (ymax - ymin) * (py1 - py0)
  for v in ytick {
    draw.line(P(x0, fy(v)), P(x1, fy(v)), stroke: 0.35pt + gl)
    draw.content(P(x0 - 8, fy(v)), anchor: "east", text(size: 10pt, fill: ink)[#v])
  }
  for yr in range(2002, 2013) {
    draw.line(P(fx(yr), py0), P(fx(yr), py1), stroke: 0.3pt + gl)
    draw.content(P(fx(yr), py1 + 16), anchor: "center", text(size: 10pt, fill: ink)[#yr])
  }
  draw.content(P(x0 - 36, (py0 + py1) / 2), anchor: "center", text(size: 11pt, fill: ink, rotate(-90deg, reflow: true)[频率（Hz）]))
  draw.content(P((x0 + x1) / 2, py1 + 40), anchor: "center", text(size: 12pt, fill: ink)[年份])
  // 散点（蓝+红）与趋势线
  let mid = (ymin + ymax) / 2
  for i in range(0, 190) {
    let yr = 2002 + calc.rem(calc.abs(calc.sin(i * 12.9898 + seed) * 437), 1.0) * 10.2
    let base = mid + slope * (yr - 2007)
    let jit = (calc.sin(i * 78.233 + seed) - 0.5) * (ymax - ymin) * 0.16
    let v = base + jit
    let col = if calc.rem(i, 3) == 0 { red } else { blue }
    draw.circle(P(fx(yr), fy(calc.max(ymin + 0.5, calc.min(ymax - 0.5, v)))), radius: 3.2 * u, fill: col, stroke: none)
  }
  // 回归线（蓝）
  draw.line(P(fx(2002), fy(mid + slope * (2002 - 2007))), P(fx(2012.2), fy(mid + slope * (2012.2 - 2007))), stroke: 2.0pt + blue)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  trendpanel(26, 380, "~ 60 Hz Unit 2 Component", 48, 86, (50, 55, 60, 65, 70, 75, 80, 85), 0.55, 1.0)
  trendpanel(424, 786, "~ 100 Hz Unit 3 Component", 100, 126, (100, 105, 110, 115, 120, 125), 1.05, 2.3)
})
