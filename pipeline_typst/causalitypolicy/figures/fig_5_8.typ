// 图 5.8  各州真实支持率与模型估计值散点图
// 原图 1040×740 像素；每个点代表一个州，虚线为 y=x 参考线。
#import "@preview/cetz:0.5.3"
#set page(width: 16.00cm, height: 11.38cm, margin: 0pt, fill: white)
#let S = 16.00cm / 1040
#let P(x, y) = (x, -y)
// (州缩写, 像素 x, 像素 y)
#let pts = (
  ("OR", 772, 47),
  ("WA", 712, 179),
  ("CA", 889, 223),
  ("MA", 757, 238),
  ("MD", 581, 258),
  ("CO", 923, 262),
  ("VA", 628, 315),
  ("UT", 598, 329),
  ("MN", 525, 347),
  ("NY", 719, 370),
  ("TX", 625, 404),
  ("IL", 528, 406),
  ("NV", 642, 414),
  ("NC", 443, 419),
  ("NJ", 517, 425),
  ("CT", 598, 442),
  ("AR", 349, 449),
  ("IA", 424, 467),
  ("MI", 394, 468),
  ("KY", 209, 476),
  ("LA", 441, 480),
  ("GA", 530, 484),
  ("TN", 496, 493),
  ("WI", 256, 495),
  ("IN", 454, 495),
  ("OK", 351, 497),
  ("FL", 485, 516),
  ("AL", 370, 523),
  ("OH", 385, 533),
  ("MO", 423, 536),
  ("PA", 351, 552),
  ("SC", 368, 573),
  ("AZ", 294, 584),
)
#cetz.canvas(length: S, {
  import cetz.draw: *
  rect(P(0, 0), P(1040, 740), fill: white, stroke: none)
  for x in (204.5, 335.0, 465.0, 595.5, 726.0, 856.0) {
    line(P(x, 88.0), P(x, 604.0), stroke: (paint: rgb("#e5e5e5"), thickness: 0.55pt))
  }
  for y in (88.0, 162.0, 235.5, 309.0, 383.0, 457.0, 531.0, 604.0) {
    line(P(204.5, y), P(856.0, y), stroke: (paint: rgb("#e5e5e5"), thickness: 0.55pt))
  }
  let yof(v) = 88.0 + (0.525 - v) / 0.025 * 73.71
  line(P(204.5, yof(0.0)), P(204.5 + 0.55 / 0.1 * 130.30, yof(0.55)), stroke: (paint: rgb("#555555"), thickness: 0.6pt, dash: "dashed"))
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
      let ok = lx > 125 and lx < 1000 and ly > 20 and ly < 629.0
      for q in placed { if calc.abs(q.at(0)-lx) < 32 and calc.abs(q.at(1)-ly) < 15 { ok = false } }
      if ok { best = c; break }
    }
    let lx = x + best.at(0); let ly = y + best.at(1)
    placed.push((lx, ly))
    content(P(lx, ly), align: (best.at(2) + horizon), text(size: 8.2pt, font: "Arial", st))
  }
  content(P(45, 300), align: (center + horizon), text(size: 10pt, font: "Arial", "真实值"))
  content(P(520, 695), align: (center + horizon), text(size: 10pt, font: "Arial")[估计值])
  for (v, x) in ((0.0, 204.5), (0.2, 465.0), (0.4, 726.0)) {
    content(P(x, 632.0), text(size: 8.6pt, font: "Arial", str(v)))
  }
  for (v, y) in ((0.5, 162.0), (0.45, 309.0), (0.4, 457.0), (0.35, 604.0)) {
    content(P(196.5, y), align: (right + horizon), text(size: 8.6pt, font: "Arial", str(v)))
  }
  content(P(560, 724), align: (center + horizon), text(size: 8.8pt, font: "Arial")[相关系数 = 0.01，平均绝对误差 = 0.013])
})
