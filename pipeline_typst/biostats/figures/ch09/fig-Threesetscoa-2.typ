#import "../_vec_common.typ": *
// 三表联合对应分析：列点（Column points - CA），三组多边形
#fig(640, 640, 10 / 640, P => {
  gpanel(P, 100, 40, 560, 560, xg: (190, 300, 410, 520), yg: (60, 175, 290, 405, 520))
  draw.line(P(340, 60), P(340, 560), stroke: (paint: black, thickness: 1pt, dash: "dashed"))
  draw.line(P(100, 290), P(560, 290), stroke: (paint: black, thickness: 1pt, dash: "dashed"))
  let green = rgb("#1f8a70")
  let orange = rgb("#d2691e")
  let purple = rgb("#6a5acd")
  let poly(pts, c, fillc, shape) = {
    draw.line(..pts.map(((x, y)) => P(x, y)), closed: true, fill: fillc, stroke: (paint: c, thickness: 1.2pt))
    for (x, y) in pts {
      if shape == "circle" { draw.circle(P(x, y), radius: 3pt, fill: c, stroke: none) }
      else if shape == "tri" { draw.line(P(x, y - 6), P(x - 5, y + 4), P(x + 5, y + 4), closed: true, fill: c, stroke: none) }
      else { draw.rect(P(x - 4, y - 4), P(x + 4, y + 4), fill: c, stroke: none) }
    }
  }
  poly(((130, 195), (200, 110), (285, 62), (330, 145), (320, 205)), green, green.transparentize(82%), "circle")
  poly(((335, 55), (430, 70), (460, 175), (455, 360), (410, 500), (355, 260), (345, 120)), orange, orange.transparentize(82%), "tri")
  poly(((115, 490), (330, 145), (320, 115), (305, 175)), purple, purple.transparentize(82%), "方形")
  t(P, 355, 35, [Column points - CA], size: 10pt, anchor: "center")
  t(P, 330, 610, [Dim1 (12.9%)], size: 9pt, anchor: "center")
  t(P, 25, 300, [Dim2 (11.1%)], size: 9pt, anchor: "center", rot: -90deg)
  for (x, s) in ((190, [-0.4]), (300, [-0.2]), (410, [0.0]), (520, [0.2])) { t(P, x, 580, s, size: 8pt, anchor: "center") }
  for (y, s) in ((65, [0.2]), (175, [0.0]), (290, [-0.2]), (405, [-0.4])) { t(P, 92, y, s, size: 8pt, anchor: "end") }
  // 图例
  t(P, 590, 220, [分组], size: 9pt)
  for (i, (c, s, lab)) in ((green, "circle", [1]), (orange, "tri", [2]), (purple, "方形", [3])).enumerate() {
    let y = 250 + i * 45
    draw.rect(P(585, y), P(610, y + 25), fill: white, stroke: (paint: c, thickness: 1.2pt))
    if s == "circle" { draw.circle(P(597, y + 12), radius: 3pt, fill: c, stroke: none) }
    else if s == "tri" { draw.line(P(597, y + 7), P(591, y + 18), P(603, y + 18), closed: true, fill: c, stroke: none) }
    else { draw.rect(P(593, y + 8), P(601, y + 16), fill: c, stroke: none) }
    t(P, 618, y + 12, lab, size: 8pt)
  }
})
