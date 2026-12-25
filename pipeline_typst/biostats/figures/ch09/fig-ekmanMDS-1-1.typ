#import "../_vec_common.typ": *
// Ekman 数据度量 MDS：样本点按颜色分组并标注编号
#fig(736, 720, 11 / 736, P => {
  gpanel(P, 85, 40, 700, 650, xg: (175, 290, 405, 520, 635), yg: (65, 195, 325, 455, 590))
  let pts = (
    ("w490", 105, 320, rgb("#1f7a5a")), ("w472", 125, 540, rgb("#1f4fd8")), ("w465", 140, 580, rgb("#1f4fd8")),
    ("w445", 190, 625, rgb("#1f4fd8")), ("w434", 225, 645, rgb("#1f4fd8")),
    ("w504", 185, 150, rgb("#2ecc40")), ("w537", 225, 100, rgb("#2ecc40")), ("w555", 270, 75, rgb("#2ecc40")),
    ("w584", 450, 190, rgb("#f5a623")), ("w600", 535, 265, rgb("#e74c3c")), ("w610", 585, 365, rgb("#e74c3c")),
    ("w628", 570, 400, rgb("#e74c3c")), ("w651", 545, 430, rgb("#c0392b")), ("w674", 520, 455, rgb("#7b1f1f")),
  )
  for (s, x, y, c) in pts {
    draw.circle(P(x, y), radius: 4.5pt, fill: c, stroke: none)
    t(P, x - 10, y - 18, s, size: 8.5pt, anchor: "center")
  }
  t(P, 385, 700, [MDS1], size: 10pt, anchor: "center")
  t(P, 30, 345, [MDS2], size: 10pt, anchor: "center", rot: -90deg)
  for (x, s) in ((180, [-0.25]), (385, [0.00]), (590, [0.25])) { t(P, x, 672, s, size: 8pt, anchor: "center") }
  for (y, s) in ((65, [0.50]), (195, [0.25]), (325, [0.00]), (455, [-0.25])) { t(P, 76, y, s, size: 8pt, anchor: "end") }
})
