// 图 4.7：Cook(2017) 提出的训练集、验证（调优）集与测试集划分表
#import "../fig_common.typ": *
#let W = 1381
#let H = 557
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 表头
  draw.line(P(0, 0), P(1381, 0), P(1381, 65), P(0, 65), close: true, stroke: (paint: black, thickness: 1.2pt))
  draw.content(P(60, 33), text(font: sans-font, size: 16pt, "折"), anchor: "center", padding: 0pt)
  draw.content(P(420, 33), text(font: sans-font, size: 16pt, "训练"), anchor: "center", padding: 0pt)
  draw.content(P(860, 33), text(font: sans-font, size: 16pt, "测试"), anchor: "center", padding: 0pt)
  ln(P, 255, 0, 255, 557, w: 1.2pt)
  ln(P, 665, 0, 665, 557, w: 1.2pt)
  let rows = (
    ("1", "I7, I4, I6, I9, I2, I3, I4, I4, I8,\nI6, I8, I7", "I1, I5, I10, I11, I12"),
    ("2", "I2, I8, I5, I6, I1, I4, I5, I11, I1\n1,I8,I10, I5", "I3, I7, I9, I12"),
    ("3", "I5, I9, I11, I3, I10, I5, I7, I2, I\n3, I11, I6, I9", "I1, I4, I8, I12"),
    ("4", "I10, I12, I9, I7, I4, I3, I1, I9,\nI3, I2, I1, I6", "I5, I8, I11"),
    ("5", "I2, I10, I5, I12, I3,\nI6, I3, I7, I6, I6, I5, I7", "I1, I4, I8, I9"),
  )
  let ys = (65, 125, 200, 285, 372, 458, 557)
  for i in range(5) {
    let (n, tr, te) = rows.at(i)
    let y1 = ys.at(i)
    let y2 = ys.at(i + 1)
    if i > 0 { ln(P, 0, y1, 1381, y1, w: 1.2pt) }
    draw.content(P(18, (y1 + y2) / 2), text(font: sans-font, size: 16pt, n), anchor: "west", padding: 0pt)
    // 训练集文字按行拆分
    let trlines = tr.split("\n")
    for (j, s) in trlines.enumerate() {
      draw.content(P(272, y1 + 32 + j * 38), text(font: sans-font, size: 16pt, s), anchor: "west", padding: 0pt)
    }
    draw.content(P(678, y1 + 32), text(font: sans-font, size: 16pt, te), anchor: "west", padding: 0pt)
  }
})
