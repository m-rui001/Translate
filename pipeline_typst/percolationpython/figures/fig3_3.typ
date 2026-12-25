// 图 3.3：二维中尺寸为 s = 3 的团簇的 6 种可能构型及其周长格点数 t
// 黑色格点为团簇，带边框的白色格点为相邻的周长格点。
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14.5cm, height: 3.35cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "zh", region: "cn")

#let W = 1403
#let H = 324
#let u = 14.5 / W
#let P(x, y) = (x * u, -y * u)
#let cell = 47.6

// 每个构型：左上角像素坐标、逐行格点模式（'#'=占据，'.'=周长空位，' '=空白）
#let blocks = (
  (13, 12, (" . ", ".#.", ".#.", ".#.", " . ")),
  (203, 60, (" ... ", ".###.", " ... ")),
  (487, 36, (" .  ", ".#. ", ".##.", " .. ")),
  (725, 36, ("  . ", " .#.", ".##.", " .. ")),
  (962, 48, (" .. ", ".##.", " .#.", "  . ")),
  (1200, 48, (" .. ", ".##.", ".#. ", " .  ")),
)
// 每个构型的周长格点数 t
#let tvals = (8, 8, 7, 7, 7, 7)
// 图注中心横坐标（像素）
#let capx = (91, 329, 590, 827, 1065, 1302)

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  for (k, (x0, y0, rows)) in blocks.enumerate() {
    for (j, row) in rows.enumerate() {
      for (i, ch) in row.clusters().enumerate() {
        if ch != " " {
          let fill = if ch == "#" { black } else { white }
          draw.rect(P(x0 + i * cell, y0 + j * cell), P(x0 + (i + 1) * cell, y0 + (j + 1) * cell),
            fill: fill, stroke: (paint: black, thickness: 0.75pt))
        }
      }
    }
    // 图注 t = 8 或 t = 7
    draw.content(P(capx.at(k), 294), text(size: 9pt, style: "italic")[t=#tvals.at(k)])
  }
})
