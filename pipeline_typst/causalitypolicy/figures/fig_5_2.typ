// 图 5.2  各州真实支持率与模型估计值散点图
// 原图 1040×737 像素；每个点代表一个州，虚线为 y=x 参考线。
#import "@preview/cetz:0.5.3"
#set page(width: 16.00cm, height: 11.34cm, margin: 0pt, fill: white)
#let S = 16.00cm / 1040
#let P(x, y) = (x, -y)
// (州缩写, 像素 x, 像素 y)
#let pts = (
  ("OR", 536, 46),
  ("WA", 650, 179),
  ("CA", 637, 222),
  ("CO", 680, 258),
  ("MD", 701, 262),
  ("VA", 688, 316),
  ("UT", 631, 329),
  ("MN", 373, 348),
  ("NY", 621, 371),
  ("TX", 485, 405),
  ("IL", 677, 407),
  ("NV", 914, 415),
  ("NC", 650, 420),
  ("NJ", 640, 426),
  ("CT", 578, 443),
  ("AR", 207, 451),
  ("IA", 477, 468),
  ("MI", 511, 470),
  ("KY", 583, 477),
  ("LA", 640, 481),
  ("AZ", 925, 485),
  ("TN", 549, 494),
  ("WI", 464, 496),
  ("IN", 722, 496),
  ("GA", 536, 498),
  ("OK", 701, 517),
  ("FL", 604, 525),
  ("OH", 751, 534),
  ("AL", 511, 538),
  ("MO", 701, 553),
  ("PA", 536, 574),
  ("SC", 553, 585),
)
#cetz.canvas(length: S, {
  import cetz.draw: *
  rect(P(0, 0), P(1040, 737), fill: white, stroke: none)
  for x in (207.0, 305.5, 404.0, 503.0, 601.5, 700.5, 799.0, 898.0) {
    line(P(x, 88.0), P(x, 606.0), stroke: (paint: rgb("#e5e5e5"), thickness: 0.55pt))
  }
  for y in (88.0, 162.0, 235.5, 310.0, 384.0, 458.0, 532.0, 606.0) {
    line(P(207.0, y), P(898.0, y), stroke: (paint: rgb("#e5e5e5"), thickness: 0.55pt))
  }
  let yof(v) = 88.0 + (0.525 - v) / 0.025 * 74.00
  line(P(207.0, yof(0.0)), P(207.0 + 0.55 / 0.1 * 98.71, yof(0.55)), stroke: (paint: rgb("#555555"), thickness: 0.6pt, dash: "dashed"))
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
  content(P(520, 692), align: (center + horizon), text(size: 10pt, font: "Arial")[估计值])
  for (v, x) in ((0.0, 207.0), (0.2, 404.0), (0.4, 601.5), (0.6, 799.0)) {
    content(P(x, 634.0), text(size: 8.6pt, font: "Arial", str(v)))
  }
  for (v, y) in ((0.5, 162.0), (0.45, 310.0), (0.4, 458.0), (0.35, 606.0)) {
    content(P(199.0, y), align: (right + horizon), text(size: 8.6pt, font: "Arial", str(v)))
  }
  content(P(560, 721), align: (center + horizon), text(size: 8.8pt, font: "Arial")[相关系数 = 0.05，平均绝对误差 = 0.097])
})
