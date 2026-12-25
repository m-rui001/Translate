// 图 5.1  各州支持减少警察预算的受访者百分比（目标估计量）
// 原图为水平点图，按百分比从高到低排列 33 个州；采用原图像素坐标(1040×737)。
#import "@preview/cetz:0.5.3"
#set page(width: 16cm, height: 11.34cm, margin: 0pt, fill: white)
#let S = 16cm / 1040
#let P(x, y) = (x, -y)
#let states = (
  ("OR", 925, 31),
  ("WA", 747, 50),
  ("CA", 688, 69),
  ("MA", 667, 88),
  ("CO", 639, 107),
  ("MD", 633, 126),
  ("VA", 562, 145),
  ("UT", 543, 164),
  ("MN", 517, 183),
  ("NY", 488, 202),
  ("IL", 441, 221),
  ("TX", 437, 240),
  ("NV", 428, 259),
  ("NC", 420, 278),
  ("NJ", 414, 297),
  ("CT", 390, 316),
  ("AR", 378, 334),
  ("MI", 355, 353),
  ("IA", 354, 373),
  ("KY", 342, 392),
  ("AZ", 338, 411),
  ("LA", 335, 430),
  ("GA", 321, 449),
  ("TN", 317, 468),
  ("WI", 317, 487),
  ("IN", 317, 506),
  ("OK", 291, 525),
  ("FL", 282, 544),
  ("AL", 266, 563),
  ("OH", 263, 582),
  ("MO", 242, 601),
  ("PA", 215, 620),
  ("SC", 196, 639),
)
#cetz.canvas(length: S, {
  import cetz.draw: *
  rect(P(0, 0), P(1040, 737), fill: white, stroke: none)
  for (i, (st, x, y)) in states.enumerate() {
    line(P(166, y), P(868, y), stroke: (paint: rgb("#e5e5e5"), thickness: 0.55pt))
    content(P(155, y), align: (right + horizon), text(size: 8.4pt, font: "Arial", st))
    circle(P(x, y), radius: 3.05, fill: rgb("#333333"), stroke: none)
  }
  for v in (0.35, 0.3625, 0.375, 0.3875, 0.40, 0.4125, 0.425, 0.4375, 0.45, 0.4625, 0.475, 0.4875, 0.50, 0.5125) {
    let x = 166.5 + (v - 0.35) * 4000
    if x <= 868 {
      line(P(x, 21), P(x, 690), stroke: (paint: rgb("#e5e5e5"), thickness: 0.55pt))
    }
  }
  content(P(80, 370), align: (center + horizon), text(size: 10pt, font: "Arial", "州"))
  content(P(517, 722), align: (center + horizon), text(size: 10.5pt, font: "Arial")[支持警务改革政策的比例（%）])
  for v in (0.35, 0.40, 0.45, 0.50) {
    content(P(166.5 + (v - 0.35) * 4000, 700), text(size: 8.8pt, font: "Arial", str(v)))
  }
})
