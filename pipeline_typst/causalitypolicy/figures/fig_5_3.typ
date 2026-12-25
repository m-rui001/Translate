// 图 5.3  各州真实支持率与模型估计值散点图
// 原图 1040×731 像素；每个点代表一个州，虚线为 y=x 参考线。
#import "@preview/cetz:0.5.3"
#set page(width: 16.00cm, height: 11.25cm, margin: 0pt, fill: white)
#let S = 16.00cm / 1040
#let P(x, y) = (x, -y)
// (州缩写, 像素 x, 像素 y)
#let pts = (
  ("OR", 403, 46),
  ("WA", 476, 178),
  ("CA", 710, 221),
  ("MA", 452, 236),
  ("MD", 546, 257),
  ("CO", 920, 261),
  ("VA", 739, 314),
  ("UT", 818, 327),
  ("MN", 510, 346),
  ("NY", 676, 368),
  ("TX", 658, 402),
  ("IL", 620, 404),
  ("NV", 439, 412),
  ("NC", 663, 417),
  ("NJ", 544, 423),
  ("CT", 422, 440),
  ("AR", 355, 447),
  ("IA", 424, 464),
  ("MI", 390, 466),
  ("KY", 305, 474),
  ("LA", 275, 477),
  ("AZ", 716, 481),
  ("TN", 791, 491),
  ("WI", 314, 493),
  ("IN", 401, 493),
  ("GA", 389, 495),
  ("FL", 392, 514),
  ("AL", 344, 521),
  ("OH", 735, 531),
  ("MO", 375, 534),
  ("PA", 388, 549),
  ("SC", 207, 570),
  ("OK", 588, 581),
)
#cetz.canvas(length: S, {
  import cetz.draw: *
  rect(P(0, 0), P(1040, 731), fill: white, stroke: none)
  for x in (196.0, 302.0, 409.0, 515.0, 621.0, 726.5, 832.0, 938.0) {
    line(P(x, 87.0), P(x, 602.0), stroke: (paint: rgb("#e5e5e5"), thickness: 0.55pt))
  }
  for y in (87.0, 160.0, 234.0, 308.0, 381.0, 454.5, 528.5, 602.0) {
    line(P(196.0, y), P(938.0, y), stroke: (paint: rgb("#e5e5e5"), thickness: 0.55pt))
  }
  let yof(v) = 87.0 + (0.525 - v) / 0.025 * 73.57
  line(P(196.0, yof(0.0)), P(196.0 + 0.55 / 0.1 * 106.00, yof(0.55)), stroke: (paint: rgb("#555555"), thickness: 0.6pt, dash: "dashed"))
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
      let ok = lx > 125 and lx < 1000 and ly > 20 and ly < 627.0
      for q in placed { if calc.abs(q.at(0)-lx) < 32 and calc.abs(q.at(1)-ly) < 15 { ok = false } }
      if ok { best = c; break }
    }
    let lx = x + best.at(0); let ly = y + best.at(1)
    placed.push((lx, ly))
    content(P(lx, ly), align: (best.at(2) + horizon), text(size: 8.2pt, font: "Arial", st))
  }
  content(P(45, 300), align: (center + horizon), text(size: 10pt, font: "Arial", "真实值"))
  content(P(520, 686), align: (center + horizon), text(size: 10pt, font: "Arial")[估计值])
  for (v, x) in ((0.0, 196.0), (0.2, 409.0), (0.4, 621.0), (0.6, 832.0)) {
    content(P(x, 630.0), text(size: 8.6pt, font: "Arial", str(v)))
  }
  for (v, y) in ((0.5, 160.0), (0.45, 308.0), (0.4, 454.5), (0.35, 602.0)) {
    content(P(188.0, y), align: (right + horizon), text(size: 8.6pt, font: "Arial", str(v)))
  }
  content(P(560, 715), align: (center + horizon), text(size: 8.8pt, font: "Arial")[相关系数 = 0.31，平均绝对误差 = 0.028])
})
