#import "../_vec_common.typ": *
// 三表联合 PCA 第二个视图：Dim1 vs Dim2，含三组（绿/橙/紫）
#fig(720, 560, 11.5 / 720, P => {
  gpanel(P, 110, 30, 600, 450, xg: (220, 330, 440, 550), yg: (60, 170, 280, 390))
  draw.line(P(330, 30), P(330, 450), stroke: (paint: black, thickness: 0.9pt, dash: "dashed"))
  draw.line(P(110, 260), P(600, 260), stroke: (paint: black, thickness: 0.9pt, dash: "dashed"))
  let green = rgb("#2a9d8f")
  let orange = rgb("#e07b39")
  let purple = rgb("#6a5acd")
  // 橙色族（左中至右下）
  let op = ((130, 175), (250, 90), (330, 115), (450, 230), (445, 340), (400, 415), (350, 390), (250, 310), (180, 300), (130, 230))
  draw.line(..op.map(((x, y)) => P(x, y)), closed: true, fill: orange.transparentize(88%), stroke: (paint: orange, thickness: 1.3pt))
  for (s, x, y) in (("IBSP", 130, 190), ("20DF", 255, 185), ("IBSC", 290, 230), ("CNTRDF", 165, 235),
    ("CNTR23DF", 190, 280), ("CNTRCF", 300, 265), ("IBSM", 235, 290), ("20MF", 230, 330), ("IBSD", 310, 320),
    ("20CF", 470, 245), ("CNTR23PF", 400, 280), ("CNTRPF", 415, 335), ("CNTR23CF", 360, 370),
    ("CNTR23MF", 425, 390), ("CNTRMF", 360, 420)) {
    t(P, x, y, s, size: 8pt, fill: orange, anchor: "center")
    draw.line(P(x - 5, y - 4), P(x + 5, y + 4), stroke: (paint: orange, thickness: 1pt))
    draw.line(P(x - 5, y + 4), P(x + 5, y - 4), stroke: (paint: orange, thickness: 1pt))
  }
  // 绿色族（右上）
  let gp = ((350, 60), (430, 75), (460, 120), (455, 190), (430, 220), (360, 200), (340, 140))
  draw.line(..gp.map(((x, y)) => P(x, y)), closed: true, fill: green.transparentize(88%), stroke: (paint: green, thickness: 1.3pt))
  for (s, x, y) in (("IBSCb", 320, 55), ("IC", 435, 75), ("CM", 360, 95), ("ID", 390, 130), ("CC", 415, 155),
    ("CP", 460, 165), ("CntrPb", 405, 200), ("IBSC", 345, 185), ("IP", 420, 235), ("CD", 365, 215)) {
    t(P, x, y, s, size: 8pt, fill: green, anchor: "center")
    draw.circle(P(x + 10, y), radius: 2.5pt, fill: green, stroke: none)
  }
  // 紫色族（左上）
  let pp = ((320, 60), (370, 110), (360, 200), (345, 185), (330, 110))
  draw.line(..pp.map(((x, y)) => P(x, y)), closed: true, fill: purple.transparentize(88%), stroke: (paint: purple, thickness: 1.2pt))
  for (s, x, y) in (("IBS1", 300, 58), ("IBS1_CntrCb", 320, 145), ("IBSPb", 335, 235), ("IBS1", 320, 255)) {
    t(P, x, y, s, size: 8pt, fill: purple, anchor: "center")
    draw.rect(P(x - 3, y + 10), P(x + 3, y + 16), fill: purple, stroke: none)
  }
  t(P, 350, 500, [Dim1 (20.3%)], size: 9pt, anchor: "center")
  t(P, 32, 235, [Dim2 (16.4%)], size: 9pt, anchor: "center", rot: -90deg)
  for (x, s) in ((225, [-50]), (385, [0]), (545, [50])) { t(P, x, 475, s, size: 8pt, anchor: "center") }
  for (y, s) in ((65, [40]), (170, [0]), (390, [-40])) { t(P, 102, y, s, size: 8pt, anchor: "end") }
  // 图例
  t(P, 625, 170, [分组], size: 9pt)
  for (i, (c, kind, lab)) in ((green, "circle", [1]), (orange, "tri", [2]), (purple, "方形", [3])).enumerate() {
    let y = 195 + i * 45
    draw.rect(P(615, y), P(640, y + 25), fill: white, stroke: (paint: c, thickness: 1.2pt))
    if kind == "circle" { draw.circle(P(627, y + 12), radius: 3pt, fill: c, stroke: none) }
    else if kind == "tri" { draw.line(P(627, y + 7), P(620, y + 18), P(634, y + 18), closed: true, fill: c, stroke: none) }
    else { draw.rect(P(623, y + 8), P(631, y + 16), fill: c, stroke: none) }
    t(P, 648, y + 12, lab, size: 8pt)
  }
})
