// 图 4.8：训练—验证—测试的五次划分表
#import "../fig_common.typ": *
#let W = 1384
#let H = 229
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let yb = (0, 45, 91, 137, 183, 229)
  for i in range(1, 6) { ln(P, 0, yb.at(i), W, yb.at(i), w: 1pt) }
  ln(P, 0, 0, W, 0, w: 1pt)
  ln(P, 190, 0, 190, H, w: 0.9pt)
  // 每行的分区边界（x 坐标）
  let rows = (
    ("划分 1", (190, 735, "TRN"), (735, 985, "TST"), (985, 1384, "VAL")),
    ("划分 2", (190, 645, "TRN"), (645, 795, "TST"), (795, 1040, "VAL"), (1040, 1384, "TRN")),
    ("划分 3", (190, 360, "TRN"), (360, 505, "TST"), (505, 680, "VAL"), (680, 1384, "TRN")),
    ("划分 4", (190, 345, "TST"), (345, 505, "VAL"), (505, 1384, "TRN")),
    ("划分 5", (190, 345, "VAL"), (345, 1040, "TRN"), (1040, 1384, "TST")),
  )
  for (i, row) in rows.enumerate() {
    let y1 = yb.at(i)
    let y2 = yb.at(i + 1)
    draw.content(P(10, (y1 + y2) / 2), text(font: ("Times New Roman",), size: 15pt, row.at(0)), anchor: "west", padding: 0pt)
    let segs = row.slice(1)
    for (k, seg) in segs.enumerate() {
      let (a, b, t) = seg
      if k > 0 { ln(P, a, y1, a, y2, w: 0.9pt) }
      draw.content(P((a + b) / 2, (y1 + y2) / 2), text(font: ("Times New Roman",), size: 15pt, t), anchor: "center", padding: 0pt)
    }
  }
})
