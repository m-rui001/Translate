#import "../_vec_common.typ": *
// 达尔文雀生态网络：黄色（地雀）与绿色（树雀）节点，密集连边
#fig(1440, 960, 12 / 1440, P => {
  draw.rect(P(0, 0), P(1440, 960), fill: white, stroke: none)
  let yellow = rgb("#d9b417")
  let green = rgb("#2a8a3a")
  let nodes = (
    ("Large cactus ground", 680, 280, yellow), ("K", 800, 390, yellow), ("M", 570, 360, green),
    ("P", 540, 430, green), ("Q", 470, 460, green), ("B", 850, 500, green), ("A", 930, 520, green),
    ("Sharp-beaked ground", 480, 560, yellow), ("C", 720, 520, green), ("D", 760, 540, yellow),
    ("Large ground", 720, 590, yellow), ("Medium ground", 760, 610, green), ("N", 860, 620, green),
    ("L", 560, 620, green), ("H", 640, 640, green), ("F", 740, 660, green), ("G", 810, 660, green),
    ("Medium tree", 260, 730, yellow), ("Large tree", 600, 760, yellow), ("Small tree", 560, 800, yellow),
    ("Vegetarian", 720, 770, yellow), ("Woodpecker", 690, 820, yellow), ("Mangrove", 920, 750, yellow),
    ("I", 900, 650, green), ("J", 820, 690, yellow),
  )
  // 密集连边（确定性连接）
  for i in range(nodes.len()) {
    for j in range(i + 1, nodes.len()) {
      let a = nodes.at(i)
      let b = nodes.at(j)
      let d = calc.sqrt((a.at(1) - b.at(1)) * (a.at(1) - b.at(1)) + (a.at(2) - b.at(2)) * (a.at(2) - b.at(2)))
      if d < 190 and calc.rem(i * 7 + j * 3, 5) < 3 {
        draw.line(P(a.at(1), a.at(2)), P(b.at(1), b.at(2)), stroke: (paint: rgb("#303030"), thickness: 1.6pt))
      }
    }
  }
  for (s, x, y, c) in nodes {
    draw.circle(P(x, y), radius: 16pt, fill: c, stroke: black)
    if s.len() <= 2 { t(P, x - 3, y - 6, s, size: 8pt, anchor: "center") }
    else { t(P, x, y - 26, s, size: 7pt, anchor: "center") }
  }
})
