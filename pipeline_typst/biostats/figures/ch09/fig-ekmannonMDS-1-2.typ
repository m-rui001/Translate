#import "../_vec_common.typ": *
// Ekman 数据非度量 MDS（第二视图，NmMDS1）
#fig(736, 720, 11 / 736, P => {
  gpanel(P, 85, 40, 700, 650, xg: (175, 290, 405, 520, 635), yg: (65, 195, 325, 455, 590))
  let pts = (
    ("w490", 110, 310, rgb("#1f7a5a")), ("w472", 105, 475, rgb("#1f4fd8")), ("w465", 120, 505, rgb("#1f4fd8")),
    ("w445", 200, 560, rgb("#1f4fd8")), ("w434", 235, 590, rgb("#1f4fd8")),
    ("w504", 165, 100, rgb("#2ecc40")), ("w537", 200, 70, rgb("#2ecc40")), ("w555", 240, 50, rgb("#2ecc40")),
    ("w584", 480, 80, rgb("#f5a623")), ("w600", 570, 160, rgb("#e74c3c")), ("w610", 610, 240, rgb("#e74c3c")),
    ("w628", 595, 280, rgb("#e74c3c")), ("w651", 570, 320, rgb("#c0392b")), ("w674", 545, 350, rgb("#7b1f1f")),
  )
  for (s, x, y, c) in pts {
    draw.circle(P(x, y), radius: 4.5pt, fill: c, stroke: none)
    t(P, x - 10, y - 18, s, size: 8.5pt, anchor: "center")
  }
  t(P, 385, 700, [NmMDS1], size: 10pt, anchor: "center")
  t(P, 30, 345, [NmMDS2], size: 10pt, anchor: "center", rot: -90deg)
  for (x, s) in ((150, [-0.50]), (300, [-0.25]), (450, [0.00]), (600, [0.25])) { t(P, x, 672, s, size: 8pt, anchor: "center") }
  for (y, s) in ((70, [0.50]), (195, [0.25]), (325, [0.00]), (455, [-0.25])) { t(P, 76, y, s, size: 8pt, anchor: "end") }
})
