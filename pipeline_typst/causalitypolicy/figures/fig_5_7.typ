// 图 5.7  各州真实支持率与模型估计值散点图
// 原图 1040×728 像素；每个点代表一个州，虚线为 y=x 参考线。
#import "@preview/cetz:0.5.3"
#set page(width: 16.00cm, height: 11.20cm, margin: 0pt, fill: white)
#let S = 16.00cm / 1040
#let P(x, y) = (x, -y)
// (州缩写, 像素 x, 像素 y)
#let pts = (
  ("OR", 755, 47),
  ("WA", 786, 177),
  ("CA", 909, 220),
  ("MA", 803, 235),
  ("MD", 655, 255),
  ("CO", 885, 259),
  ("VA", 643, 311),
  ("UT", 532, 324),
  ("MN", 582, 343),
  ("NY", 712, 365),
  ("TX", 673, 399),
  ("IL", 604, 400),
  ("NJ", 604, 419),
  ("CT", 630, 436),
  ("AR", 396, 443),
  ("IA", 480, 460),
  ("MI", 382, 461),
  ("KY", 207, 469),
  ("LA", 380, 473),
  ("GA", 539, 477),
  ("TN", 521, 486),
  ("WI", 233, 488),
  ("IN", 404, 488),
  ("OK", 326, 490),
  ("FL", 378, 508),
  ("AL", 291, 516),
  ("OH", 365, 525),
  ("MO", 381, 529),
  ("PA", 367, 544),
  ("SC", 365, 564),
  ("AZ", 341, 575),
)
#cetz.canvas(length: S, {
  import cetz.draw: *
  rect(P(0, 0), P(1040, 728), fill: white, stroke: none)
  for x in (236.0, 353.0, 470.0, 588.5, 706.0, 823.0, 939.5) {
    line(P(x, 88.0), P(x, 595.0), stroke: (paint: rgb("#e5e5e5"), thickness: 0.55pt))
  }
  for y in (88.0, 160.0, 233.0, 305.0, 378.0, 450.0, 523.0, 595.0) {
    line(P(236.0, y), P(939.5, y), stroke: (paint: rgb("#e5e5e5"), thickness: 0.55pt))
  }
  let yof(v) = 88.0 + (0.525 - v) / 0.025 * 72.43
  line(P(236.0, yof(0.0)), P(236.0 + 0.55 / 0.1 * 117.25, yof(0.55)), stroke: (paint: rgb("#555555"), thickness: 0.6pt, dash: "dashed"))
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
      let ok = lx > 125 and lx < 1000 and ly > 20 and ly < 620.0
      for q in placed { if calc.abs(q.at(0)-lx) < 32 and calc.abs(q.at(1)-ly) < 15 { ok = false } }
      if ok { best = c; break }
    }
    let lx = x + best.at(0); let ly = y + best.at(1)
    placed.push((lx, ly))
    content(P(lx, ly), align: (best.at(2) + horizon), text(size: 8.2pt, font: "Arial", st))
  }
  content(P(45, 300), align: (center + horizon), text(size: 10pt, font: "Arial", "真实值"))
  content(P(520, 683), align: (center + horizon), text(size: 10pt, font: "Arial")[估计值])
  for (v, x) in ((0.0, 236.0), (0.2, 470.0), (0.4, 706.0), (0.6, 939.5)) {
    content(P(x, 623.0), text(size: 8.6pt, font: "Arial", str(v)))
  }
  for (v, y) in ((0.5, 160.0), (0.45, 305.0), (0.4, 450.0), (0.35, 595.0)) {
    content(P(228.0, y), align: (right + horizon), text(size: 8.6pt, font: "Arial", str(v)))
  }
  content(P(560, 712), align: (center + horizon), text(size: 8.8pt, font: "Arial")[相关系数 = 0.03，平均绝对误差 = 0.019])
})
