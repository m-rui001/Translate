#import "../_vec_common.typ": *
// Ekman 数据非度量 MDS（第一视图）
#fig(736, 720, 11 / 736, P => {
  gpanel(P, 85, 40, 700, 650, xg: (175, 290, 405, 520, 635), yg: (65, 195, 325, 455, 590))
  let pts = (
    ("w490", 125, 345, rgb("#1f7a5a")), ("w472", 105, 500, rgb("#1f4fd8")), ("w465", 125, 540, rgb("#1f4fd8")),
    ("w445", 185, 580, rgb("#1f4fd8")), ("w434", 215, 600, rgb("#1f4fd8")),
    ("w504", 210, 175, rgb("#2ecc40")), ("w537", 250, 130, rgb("#2ecc40")), ("w555", 295, 105, rgb("#2ecc40")),
    ("w584", 445, 165, rgb("#f5a623")), ("w600", 520, 210, rgb("#e74c3c")), ("w610", 560, 290, rgb("#e74c3c")),
    ("w628", 545, 335, rgb("#e74c3c")), ("w651", 520, 370, rgb("#c0392b")), ("w674", 500, 400, rgb("#7b1f1f")),
  )
  for (s, x, y, c) in pts {
    draw.circle(P(x, y), radius: 4.5pt, fill: c, stroke: none)
    t(P, x - 10, y - 18, s, size: 8.5pt, anchor: "center")
  }
  t(P, 385, 700, [MDS1], size: 10pt, anchor: "center")
  t(P, 30, 345, [MDS2], size: 10pt, anchor: "center", rot: -90deg)
  for (x, s) in ((140, [-0.25]), (350, [0.00]), (560, [0.25])) { t(P, x, 672, s, size: 8pt, anchor: "center") }
  for (y, s) in ((65, [0.50]), (195, [0.25]), (325, [0.00]), (455, [-0.25])) { t(P, 76, y, s, size: 8pt, anchor: "end") }
})
