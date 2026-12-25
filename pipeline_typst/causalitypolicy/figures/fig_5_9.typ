// 图 5.9  各州真实支持率与模型估计值散点图
// 原图 1040×743 像素；每个点代表一个州，虚线为 y=x 参考线。
#import "@preview/cetz:0.5.3"
#set page(width: 16.00cm, height: 11.43cm, margin: 0pt, fill: white)
#let S = 16.00cm / 1040
#let P(x, y) = (x, -y)
// (州缩写, 像素 x, 像素 y)
#let pts = (
  ("OR", 861, 48),
  ("WA", 794, 181),
  ("CA", 925, 225),
  ("MA", 773, 240),
  ("MD", 564, 261),
  ("CO", 796, 264),
  ("VA", 578, 318),
  ("UT", 415, 331),
  ("MN", 566, 350),
  ("NY", 756, 373),
  ("TX", 627, 407),
  ("IL", 612, 409),
  ("NV", 549, 417),
  ("NC", 430, 422),
  ("NJ", 553, 428),
  ("CT", 599, 445),
  ("AR", 348, 452),
  ("IA", 416, 470),
  ("MI", 396, 472),
  ("KY", 208, 479),
  ("LA", 369, 483),
  ("AZ", 551, 487),
  ("TN", 462, 496),
  ("WI", 251, 498),
  ("IN", 430, 498),
  ("GA", 287, 500),
  ("OK", 439, 519),
  ("FL", 356, 527),
  ("OH", 354, 536),
  ("AL", 373, 540),
  ("MO", 352, 555),
  ("PA", 354, 576),
  ("SC", 297, 587),
)
#cetz.canvas(length: S, {
  import cetz.draw: *
  rect(P(0, 0), P(1040, 743), fill: white, stroke: none)
  for x in (232.0, 345.0, 461.0, 577.0, 691.0, 806.0, 922.0) {
    line(P(x, 90.0), P(x, 608.0), stroke: (paint: rgb("#e5e5e5"), thickness: 0.55pt))
  }
  for y in (90.0, 164.0, 238.0, 312.0, 386.0, 460.0, 534.0, 608.0) {
    line(P(232.0, y), P(922.0, y), stroke: (paint: rgb("#e5e5e5"), thickness: 0.55pt))
  }
  let yof(v) = 90.0 + (0.525 - v) / 0.025 * 74.00
  line(P(232.0, yof(0.0)), P(232.0 + 0.55 / 0.1 * 115.00, yof(0.55)), stroke: (paint: rgb("#555555"), thickness: 0.6pt, dash: "dashed"))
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
      let ok = lx > 125 and lx < 1000 and ly > 20 and ly < 633.0
      for q in placed { if calc.abs(q.at(0)-lx) < 32 and calc.abs(q.at(1)-ly) < 15 { ok = false } }
      if ok { best = c; break }
    }
    let lx = x + best.at(0); let ly = y + best.at(1)
    placed.push((lx, ly))
    content(P(lx, ly), align: (best.at(2) + horizon), text(size: 8.2pt, font: "Arial", st))
  }
  content(P(45, 300), align: (center + horizon), text(size: 10pt, font: "Arial", "真实值"))
  content(P(520, 698), align: (center + horizon), text(size: 10pt, font: "Arial")[估计值])
  for (v, x) in ((0.0, 232.0), (0.2, 461.0), (0.4, 691.0), (0.6, 922.0)) {
    content(P(x, 636.0), text(size: 8.6pt, font: "Arial", str(v)))
  }
  for (v, y) in ((0.5, 164.0), (0.45, 312.0), (0.4, 460.0), (0.35, 608.0)) {
    content(P(224.0, y), align: (right + horizon), text(size: 8.6pt, font: "Arial", str(v)))
  }
  content(P(560, 727), align: (center + horizon), text(size: 8.8pt, font: "Arial")[相关系数 = 0.03，平均绝对误差 = 0.013])
})
