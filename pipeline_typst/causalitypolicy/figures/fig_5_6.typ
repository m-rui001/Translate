// 图 5.6  各州真实支持率与模型估计值散点图
// 原图 1040×741 像素；每个点代表一个州，虚线为 y=x 参考线。
#import "@preview/cetz:0.5.3"
#set page(width: 16.00cm, height: 11.40cm, margin: 0pt, fill: white)
#let S = 16.00cm / 1040
#let P(x, y) = (x, -y)
// (州缩写, 像素 x, 像素 y)
#let pts = (
  ("OR", 502, 49),
  ("WA", 562, 181),
  ("CA", 715, 224),
  ("MA", 630, 239),
  ("MD", 470, 260),
  ("CO", 923, 264),
  ("VA", 602, 317),
  ("UT", 596, 330),
  ("MN", 449, 349),
  ("NY", 534, 372),
  ("TX", 549, 406),
  ("IL", 485, 408),
  ("NV", 405, 415),
  ("NC", 438, 421),
  ("NJ", 468, 426),
  ("CT", 517, 443),
  ("AR", 394, 451),
  ("IA", 402, 468),
  ("MI", 341, 470),
  ("KY", 209, 477),
  ("LA", 358, 481),
  ("AZ", 509, 485),
  ("TN", 492, 494),
  ("WI", 234, 496),
  ("IN", 357, 496),
  ("GA", 334, 498),
  ("OK", 404, 517),
  ("FL", 279, 524),
  ("OH", 356, 534),
  ("AL", 370, 538),
  ("MO", 321, 553),
  ("PA", 351, 574),
  ("SC", 309, 585),
)
#cetz.canvas(length: S, {
  import cetz.draw: *
  rect(P(0, 0), P(1040, 741), fill: white, stroke: none)
  for x in (200.5, 301.0, 401.0, 503.0, 603.0, 703.0, 803.0, 905.0) {
    line(P(x, 90.0), P(x, 605.5), stroke: (paint: rgb("#e5e5e5"), thickness: 0.55pt))
  }
  for y in (90.0, 164.0, 237.0, 311.0, 384.5, 458.0, 532.0, 605.5) {
    line(P(200.5, y), P(905.0, y), stroke: (paint: rgb("#e5e5e5"), thickness: 0.55pt))
  }
  let yof(v) = 90.0 + (0.525 - v) / 0.025 * 73.64
  line(P(200.5, yof(0.0)), P(200.5 + 0.55 / 0.1 * 100.64, yof(0.55)), stroke: (paint: rgb("#555555"), thickness: 0.6pt, dash: "dashed"))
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
      let ok = lx > 125 and lx < 1000 and ly > 20 and ly < 630.5
      for q in placed { if calc.abs(q.at(0)-lx) < 32 and calc.abs(q.at(1)-ly) < 15 { ok = false } }
      if ok { best = c; break }
    }
    let lx = x + best.at(0); let ly = y + best.at(1)
    placed.push((lx, ly))
    content(P(lx, ly), align: (best.at(2) + horizon), text(size: 8.2pt, font: "Arial", st))
  }
  content(P(45, 300), align: (center + horizon), text(size: 10pt, font: "Arial", "真实值"))
  content(P(520, 696), align: (center + horizon), text(size: 10pt, font: "Arial")[估计值])
  for (v, x) in ((0.0, 200.5), (0.2, 401.0), (0.4, 603.0), (0.6, 803.0)) {
    content(P(x, 633.5), text(size: 8.6pt, font: "Arial", str(v)))
  }
  for (v, y) in ((0.5, 164.0), (0.45, 311.0), (0.4, 458.0), (0.35, 605.5)) {
    content(P(192.5, y), align: (right + horizon), text(size: 8.6pt, font: "Arial", str(v)))
  }
  content(P(560, 725), align: (center + horizon), text(size: 8.8pt, font: "Arial")[相关系数 = 0.06，平均绝对误差 = 0.021])
})
