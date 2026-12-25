// 图 5.4  各州真实支持率与模型估计值散点图
// 原图 1040×740 像素；每个点代表一个州，虚线为 y=x 参考线。
#import "@preview/cetz:0.5.3"
#set page(width: 16.00cm, height: 11.38cm, margin: 0pt, fill: white)
#let S = 16.00cm / 1040
#let P(x, y) = (x, -y)
// (州缩写, 像素 x, 像素 y)
#let pts = (
  ("OR", 592, 49),
  ("WA", 707, 181),
  ("CA", 686, 225),
  ("MA", 680, 240),
  ("MD", 712, 261),
  ("CO", 684, 264),
  ("VA", 697, 317),
  ("UT", 688, 331),
  ("MN", 378, 349),
  ("NY", 631, 372),
  ("TX", 514, 406),
  ("IL", 686, 408),
  ("NV", 858, 416),
  ("NJ", 699, 422),
  ("NC", 620, 427),
  ("CT", 537, 444),
  ("AR", 208, 452),
  ("IA", 485, 470),
  ("KY", 580, 478),
  ("LA", 633, 482),
  ("AZ", 922, 486),
  ("TN", 531, 495),
  ("WI", 501, 497),
  ("IN", 711, 497),
  ("FL", 792, 518),
  ("AL", 607, 525),
  ("OH", 750, 535),
  ("MO", 527, 539),
  ("PA", 728, 554),
  ("SC", 559, 575),
  ("OK", 548, 586),
)
#cetz.canvas(length: S, {
  import cetz.draw: *
  rect(P(0, 0), P(1040, 740), fill: white, stroke: none)
  for x in (207.5, 311.0, 415.0, 517.0, 621.0, 725.0, 829.0, 933.0) {
    line(P(x, 91.0), P(x, 606.0), stroke: (paint: rgb("#e5e5e5"), thickness: 0.55pt))
  }
  for y in (91.0, 164.0, 238.0, 311.0, 385.5, 459.0, 533.0, 606.0) {
    line(P(207.5, y), P(933.0, y), stroke: (paint: rgb("#e5e5e5"), thickness: 0.55pt))
  }
  let yof(v) = 91.0 + (0.525 - v) / 0.025 * 73.57
  line(P(207.5, yof(0.0)), P(207.5 + 0.55 / 0.1 * 103.64, yof(0.55)), stroke: (paint: rgb("#555555"), thickness: 0.6pt, dash: "dashed"))
  for (st, x, y) in pts {
    circle(P(x, y), radius: 3.05, fill: rgb("#555555"), stroke: none)
  }
  let placed = ()
  let cand = ((-9, -10, right), (9, -10, left), (-9, 9, right), (9, 9, left),
              (0, -17, center), (0, 15, center), (-13, 0, right), (13, 0, left))
  for (st, x, y) in pts {
    let best = cand.at(0)
    for c in cand {
      let lx = x + c.at(0); let ly = y + c.at(1)
      let ok = lx > 125 and lx < 1000 and ly > 20 and ly < 631.0
      for q in placed { if calc.abs(q.at(0)-lx) < 32 and calc.abs(q.at(1)-ly) < 15 { ok = false } }
      if ok { best = c; break }
    }
    let lx = x + best.at(0); let ly = y + best.at(1)
    placed.push((lx, ly))
    content(P(lx, ly), align: (best.at(2) + horizon), text(size: 8.2pt, font: "Arial", st))
  }
  content(P(45, 300), align: (center + horizon), text(size: 10pt, font: "Arial", "真实值"))
  content(P(520, 695), align: (center + horizon), text(size: 10pt, font: "Arial")[估计值])
  for (v, x) in ((0.0, 207.5), (0.2, 415.0), (0.4, 621.0), (0.6, 829.0)) {
    content(P(x, 634.0), text(size: 8.6pt, font: "Arial", str(v)))
  }
  for (v, y) in ((0.5, 164.0), (0.45, 311.0), (0.4, 459.0), (0.35, 606.0)) {
    content(P(199.5, y), align: (right + horizon), text(size: 8.6pt, font: "Arial", str(v)))
  }
  content(P(560, 724), align: (center + horizon), text(size: 8.8pt, font: "Arial")[相关系数 = 0.15，平均绝对误差 = 0.093])
})
