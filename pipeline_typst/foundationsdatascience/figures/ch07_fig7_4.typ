// 图 7.4：二分矩阵 (a)、其 2 维嵌入坐标 (b) 与对应的三点散点 (c)
#set page(width: 17cm, height: 6.07cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 13pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1747.0
#let PH = 624.0
#let u = 17cm / PW
#let P(x, y) = (x * u, -y * u)

// 高圆括号
#let paren(x, y0, y1, bulge, stroke: 2.2pt) = {
  let ym = (y0 + y1) / 2
  let half = (y1 - y0) / 2
  let pts = range(0, 33).map(i => {
    let y = y0 + (y1 - y0) * i / 32
    let t = (y - ym) / half
    P(x - bulge * (1 - t * t), y)
  })
  draw.line(..pts, stroke: stroke)
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- (a) 9×9 邻接矩阵 ----------
  let rows = (
    "111111000", "111111000", "111111000", "111111000",
    "111111111", "111111111", "000011000", "000011000", "000011000",
  )
  let x0 = 180
  let y0 = 40
  let dx = 60
  let dy = 58
  paren(75, y0 - 5, y0 + 9 * dy + 10, 34)
  paren(775, y0 - 5, y0 + 9 * dy + 10, -34)
  for (r, row) in rows.enumerate() {
    for c in range(row.len()) {
      draw.content(P(x0 + c * dx, y0 + r * dy), anchor: "center", text(size: 15pt)[#row.at(c)])
    }
  }
  draw.content(P(420, 620), anchor: "center", text(size: 16pt)[$(a)$])

  // ---------- (b) 9×2 嵌入坐标 ----------
  let vals = (
    ("0.33", "0.31"), ("0.33", "0.31"), ("0.33", "0.31"), ("0.33", "0.31"),
    ("0.44", "−0.09"), ("0.44", "−0.09"),
    ("0.24", "−0.49"), ("0.24", "−0.49"), ("0.24", "−0.49"),
  )
  let bx = 870
  let bdx = 95
  paren(805, y0 - 5, y0 + 9 * dy + 10, 34)
  paren(1125, y0 - 5, y0 + 9 * dy + 10, -34)
  for (r, row) in vals.enumerate() {
    for (c, s) in row.enumerate() {
      draw.content(P(bx + c * bdx, y0 + r * dy), anchor: "center", text(size: 15pt)[#s])
    }
  }
  draw.content(P(965, 620), anchor: "center", text(size: 16pt)[$(b)$])

  // ---------- (c) 散点 ----------
  draw.line(P(1290, 45), P(1290, 560), stroke: 1.0pt)
  draw.line(P(1235, 300), P(1700, 300), stroke: 1.0pt)
  for (x, y) in ((1415, 165), (1480, 285), (1390, 520)) {
    draw.circle(P(x, y), radius: 14 * u, fill: rgb("#888888"), stroke: 1.0pt)
  }
  draw.content(P(1490, 620), anchor: "center", text(size: 16pt)[$(c)$])
})
