// 图 13.35：3×3 网格声压符号分布（+ − + / − + − / + − +）
#set page(width: 14cm, height: 7.97cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 22pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 402
#let H = 229
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 3×3 网格线
  for x in (8, 136, 268, 396) {
    draw.line(P(x, 6), P(x, 224), stroke: 1.4pt + ink)
  }
  for y in (6, 78, 150, 224) {
    draw.line(P(6, y), P(398, y), stroke: 1.4pt + ink)
  }
  // 各格符号
  let cells = (
    ("+", 72, 40), ("-", 202, 46), ("+", 333, 40),
    ("-", 72, 118), ("+", 202, 118), ("-", 333, 118),
    ("+", 72, 190), ("-", 202, 196), ("+", 333, 190),
  )
  for (sym, x, y) in cells {
    draw.content(P(x, y), anchor: "center", text(size: 28pt, weight: "bold", fill: ink)[#sym])
  }
})
