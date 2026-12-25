// 图 5.5  各州真实支持率与模型估计值散点图
// 原图 1040×741 像素；每个点代表一个州，虚线为 y=x 参考线。
#import "@preview/cetz:0.5.3"
#set page(width: 16.00cm, height: 11.40cm, margin: 0pt, fill: white)
#let S = 16.00cm / 1040
#let P(x, y) = (x, -y)
// (州缩写, 像素 x, 像素 y)
#let pts = (
  ("OR", 668, 49),
  ("WA", 710, 181),
  ("CA", 838, 225),
  ("MA", 606, 240),
  ("MD", 753, 260),
  ("CO", 846, 264),
  ("VA", 742, 317),
  ("UT", 923, 331),
  ("MN", 559, 349),
  ("NY", 661, 372),
  ("TX", 400, 406),
  ("IL", 821, 408),
  ("NV", 687, 415),
  ("NJ", 585, 427),
  ("CT", 589, 444),
  ("AR", 672, 451),
  ("IA", 266, 469),
  ("MI", 489, 470),
  ("KY", 598, 478),
  ("LA", 587, 482),
  ("GA", 884, 486),
  ("TN", 768, 495),
  ("WI", 209, 497),
  ("IN", 655, 497),
  ("OK", 241, 499),
  ("FL", 693, 518),
  ("AL", 504, 525),
  ("OH", 851, 535),
  ("MO", 237, 538),
  ("PA", 483, 554),
  ("SC", 390, 574),
  ("AZ", 647, 586),
)
#cetz.canvas(length: S, {
  import cetz.draw: *
  rect(P(0, 0), P(1040, 741), fill: white, stroke: none)
  for x in (253.5, 348.0, 441.0, 535.0, 628.0, 722.0, 815.0, 907.0) {
    line(P(x, 90.0), P(x, 606.0), stroke: (paint: rgb("#e5e5e5"), thickness: 0.55pt))
  }
  for y in (90.0, 164.0, 237.5, 311.0, 385.0, 459.0, 533.0, 606.0) {
    line(P(253.5, y), P(907.0, y), stroke: (paint: rgb("#e5e5e5"), thickness: 0.55pt))
  }
  let yof(v) = 90.0 + (0.525 - v) / 0.025 * 73.71
  line(P(253.5, yof(0.0)), P(253.5 + 0.55 / 0.1 * 93.36, yof(0.55)), stroke: (paint: rgb("#555555"), thickness: 0.6pt, dash: "dashed"))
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
  content(P(520, 696), align: (center + horizon), text(size: 10pt, font: "Arial")[估计值])
  for (v, x) in ((0.0, 253.5), (0.2, 441.0), (0.4, 628.0), (0.6, 815.0)) {
    content(P(x, 634.0), text(size: 8.6pt, font: "Arial", str(v)))
  }
  for (v, y) in ((0.5, 164.0), (0.45, 311.0), (0.4, 459.0), (0.35, 606.0)) {
    content(P(245.5, y), align: (right + horizon), text(size: 8.6pt, font: "Arial", str(v)))
  }
  content(P(560, 725), align: (center + horizon), text(size: 8.8pt, font: "Arial")[相关系数 = 0.33，平均绝对误差 = 0.053])
})
