#import "../_vec_common.typ": *
// 三表联合 PCA：Dim1 vs Dim2，组 1（绿圆）与组 2（橙三角）
#fig(720, 560, 11.5 / 720, P => {
  gpanel(P, 110, 30, 600, 450, xg: (220, 330, 440, 550), yg: (60, 170, 280, 390))
  draw.line(P(330, 30), P(330, 450), stroke: (paint: black, thickness: 0.9pt, dash: "dashed"))
  draw.line(P(110, 260), P(600, 260), stroke: (paint: black, thickness: 0.9pt, dash: "dashed"))
  let green = rgb("#2a9d8f")
  let orange = rgb("#e07b39")
  // 橙色大族：上方多边形（带标签），近似点云
  let op = ((180, 205), (240, 130), (310, 55), (360, 65), (430, 105), (450, 200), (430, 260), (350, 290), (250, 265), (170, 230))
  draw.line(..op.map(((x, y)) => P(x, y)), closed: true, fill: orange.transparentize(88%), stroke: (paint: orange, thickness: 1.3pt))
  for (s, x, y) in (("CNTRMF", 345, 62), ("CNTR23MF", 420, 110), ("CNTR23CF", 390, 150), ("CNTRPF", 415, 185),
    ("CNTR23PF", 445, 205), ("CNTRCF", 380, 220), ("20MF", 190, 175), ("20DF", 255, 215), ("IBSD", 265, 155),
    ("20PF", 300, 195), ("IBSP", 150, 222), ("CNTRDF", 130, 255), ("IBSM", 290, 255), ("20CF", 360, 290), ("IBS1", 330, 270)) {
    t(P, x, y, s, size: 8pt, fill: orange, anchor: "center")
    draw.line(P(x - 5, y - 4), P(x + 5, y + 4), stroke: (paint: orange, thickness: 1pt))
    draw.line(P(x - 5, y + 4), P(x + 5, y - 4), stroke: (paint: orange, thickness: 1pt))
  }
  // 绿色族：右下方多边形
  let gp = ((330, 280), (360, 300), (420, 330), (450, 360), (460, 400), (410, 445), (360, 420), (340, 350))
  draw.line(..gp.map(((x, y)) => P(x, y)), closed: true, fill: green.transparentize(88%), stroke: (paint: green, thickness: 1.3pt))
  for (s, x, y) in (("CD", 335, 300), ("IP", 420, 320), ("CC", 400, 355), ("CP", 455, 370), ("IM", 300, 365),
    ("CM", 320, 415), ("ID", 355, 430), ("IC", 450, 430)) {
    t(P, x, y, s, size: 8pt, fill: green, anchor: "center")
    draw.circle(P(x + 8, y + 2), radius: 2.5pt, fill: green, stroke: none)
  }
  t(P, 350, 500, [Dim1 (22%)], size: 9pt, anchor: "center")
  t(P, 32, 235, [Dim2 (16.2%)], size: 9pt, anchor: "center", rot: -90deg)
  for (x, s) in ((225, [-50]), (385, [0]), (545, [50])) { t(P, x, 475, s, size: 8pt, anchor: "center") }
  for (y, s) in ((65, [40]), (170, [0]), (390, [-40])) { t(P, 102, y, s, size: 8pt, anchor: "end") }
  // 图例
  t(P, 625, 170, [分组], size: 9pt)
  draw.rect(P(615, 195), P(640, 220), fill: white, stroke: (paint: green, thickness: 1.2pt))
  draw.circle(P(627, 207), radius: 3pt, fill: green, stroke: none)
  t(P, 648, 207, [1], size: 8pt)
  draw.rect(P(615, 240), P(640, 265), fill: white, stroke: (paint: orange, thickness: 1.2pt))
  draw.line(P(627, 245), P(620, 258), P(634, 258), closed: true, fill: orange, stroke: none)
  t(P, 648, 252, [2], size: 8pt)
})
