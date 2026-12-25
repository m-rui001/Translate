#import "../_vec_common.typ": *
// 秩阈值 PCA：Dim1 vs Dim2，两组（绿圆 / 橙三角）多边形
#fig(832, 560, 12 / 832, P => {
  gpanel(P, 120, 30, 700, 470, xg: (230, 345, 460, 575), yg: (60, 170, 280, 390))
  draw.line(P(345, 30), P(345, 470), stroke: (paint: black, thickness: 0.9pt, dash: "dashed"))
  draw.line(P(120, 280), P(700, 280), stroke: (paint: black, thickness: 0.9pt, dash: "dashed"))
  let green = rgb("#2a9d8f")
  let orange = rgb("#e07b39")
  let op = ((200, 230), (260, 145), (330, 70), (400, 85), (490, 130), (570, 210), (530, 275), (420, 300), (280, 285), (190, 250))
  draw.line(..op.map(((x, y)) => P(x, y)), closed: true, fill: orange.transparentize(88%), stroke: (paint: orange, thickness: 1.3pt))
  for (s, x, y) in (("CNTRMF", 390, 75), ("CNTR23MF", 495, 125), ("CNTR23CF", 430, 160), ("CNTRPF", 440, 190),
    ("CNTR23PF", 505, 205), ("CNTRCF", 435, 230), ("20MF", 250, 190), ("20DF", 300, 235), ("IBSD", 315, 170),
    ("20PF", 360, 210), ("IBSP", 190, 255), ("CNTRDF", 215, 270), ("IBSM", 340, 275), ("20CF", 430, 295), ("IBS1", 390, 285)) {
    t(P, x, y, s, size: 8pt, fill: orange, anchor: "center")
    draw.line(P(x - 5, y - 4), P(x + 5, y + 4), stroke: (paint: orange, thickness: 1pt))
    draw.line(P(x - 5, y + 4), P(x + 5, y - 4), stroke: (paint: orange, thickness: 1pt))
  }
  let gp = ((350, 300), (420, 320), (480, 360), (470, 420), (400, 450), (360, 400), (345, 340))
  draw.line(..gp.map(((x, y)) => P(x, y)), closed: true, fill: green.transparentize(88%), stroke: (paint: green, thickness: 1.3pt))
  for (s, x, y) in (("CD", 370, 320), ("IP", 460, 340), ("CC", 440, 375), ("CP", 490, 385), ("IM", 330, 385),
    ("CM", 365, 425), ("ID", 400, 450), ("IC", 460, 465)) {
    t(P, x, y, s, size: 8pt, fill: green, anchor: "center")
    draw.circle(P(x + 8, y + 2), radius: 2.5pt, fill: green, stroke: none)
  }
  t(P, 360, 520, [Dim1 (22%)], size: 9pt, anchor: "center")
  t(P, 32, 250, [Dim2 (16.2%)], size: 9pt, anchor: "center", rot: -90deg)
  for (x, s) in ((225, [-50]), (390, [0]), (550, [50])) { t(P, x, 500, s, size: 8pt, anchor: "center") }
  for (y, s) in ((65, [40]), (170, [0]), (390, [-40])) { t(P, 112, y, s, size: 8pt, anchor: "end") }
  t(P, 750, 170, [分组], size: 9pt)
  draw.rect(P(740, 195), P(765, 220), fill: white, stroke: (paint: green, thickness: 1.2pt))
  draw.circle(P(752, 207), radius: 3pt, fill: green, stroke: none)
  t(P, 773, 207, [1], size: 8pt)
  draw.rect(P(740, 240), P(765, 265), fill: white, stroke: (paint: orange, thickness: 1.2pt))
  draw.line(P(752, 245), P(745, 258), P(759, 258), closed: true, fill: orange, stroke: none)
  t(P, 773, 252, [2], size: 8pt)
})
