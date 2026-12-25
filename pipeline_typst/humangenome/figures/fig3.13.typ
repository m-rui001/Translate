// 图 3.13 —— 二倍体基因型矩阵 G（红/蓝个体）、祖源矩阵 Q 与等位基因频率矩阵 P
// 原图 1568×723 手绘
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1568
#let H = 723
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let rd = rgb("#f07060")
  let bl = rgb("#6ab8e0")
  let w = 5pt
  txt(640, 40, "SNP 位点", size: 12pt)
  for i in range(10) { txt(440 + i * 72, 100, str(i + 1), size: 11.2pt) }
  // 红/蓝行底色与数字
  let rows = (
    (0, 0, 2, 2, 1, 0, 0, 0, 2, 2),
    (2, 1, 1, 0, 1, 2, 1, 2, 1, 1),
    (1, 2, 0, 1, 0, 2, 2, 1, 0, 0),
    (0, 1, 2, 2, 2, 0, 1, 0, 2, 2),
    (1, 2, 0, 0, 0, 1, 2, 1, 1, 0),
    (1, 0, 2, 1, 2, 0, 0, 1, 1, 2),
    (0, 0, 1, 2, 2, 1, 0, 0, 2, 1),
    (2, 2, 0, 0, 1, 2, 0, 2, 0, 1),
  )
  for (r, row) in rows.enumerate() {
    let y = 150 + r * 68
    let col = if r in (0, 3, 5, 6) { rd } else { bl }
    rect(400, y - 22, 1080, y + 22, fill: col, stroke: none)
    for (c, v) in row.enumerate() { txt(440 + c * 72, y + 10, str(v), size: 12pt) }
    txt(330, y + 10, str(r + 1), size: 12pt)
  }
  // 方括号
  ln((385, 120), (385, 650), stroke: st(o, w)); ln((385, 120), (415, 120), stroke: st(o, w)); ln((385, 650), (415, 650), stroke: st(o, w))
  ln((1095, 120), (1095, 650), stroke: st(o, w)); ln((1065, 120), (1095, 120), stroke: st(o, w)); ln((1065, 650), (1095, 650), stroke: st(o, w))
  txt(20, 400, "个体", size: 12pt, anchor: "west")
  // 箭头到 Q
  arr((1135, 430), (1270, 430), col: o, t: 6pt, scale: 0.8)
  txt(1200, 400, "Q =", size: 12pt)
  // Q 矩阵
  let qrows = ((1, 0), (0, 1), (0, 1), (1, 0), (0, 1), (1, 0), (1, 0), (0, 1))
  ln((1335, 130), (1335, 650), stroke: st(o, w)); ln((1335, 130), (1365, 130), stroke: st(o, w)); ln((1335, 650), (1365, 650), stroke: st(o, w))
  ln((1500, 130), (1500, 650), stroke: st(o, w)); ln((1470, 130), (1500, 130), stroke: st(o, w)); ln((1470, 650), (1500, 650), stroke: st(o, w))
  for (r, row) in qrows.enumerate() {
    let y = 150 + r * 68
    let col = if row.at(0) == 1 { rd } else { bl }
    rect(1345, y - 22, 1490, y + 22, fill: col, stroke: none)
    txt(1380, y + 12, str(row.at(0)), size: 11.2pt); txt(1440, y + 12, str(row.at(1)), size: 11.2pt)
  }
  // 单体第二列
  let ones = (1, 2, 2, 1, 2, 1, 1, 2)
  ln((1580, 130), (1580, 650), stroke: st(o, w)); ln((1580, 130), (1600, 130), stroke: st(o, w)); ln((1580, 650), (1600, 650), stroke: st(o, w))
  ln((1650, 130), (1650, 650), stroke: st(o, w)); ln((1630, 130), (1650, 130), stroke: st(o, w)); ln((1630, 650), (1650, 650), stroke: st(o, w))
  for (r, v) in ones.enumerate() {
    let y = 150 + r * 68
    let col = if v == 1 { rd } else { bl }
    rect(1588, y - 22, 1642, y + 22, fill: col, stroke: none)
    txt(1615, y + 12, str(v), size: 11.2pt)
  }
  txt(1560, 720, "个体", size: 11.2pt, angle: 90deg)
  // 下方 P 矩阵
  arr((740, 670), (740, 750), col: o, t: 6pt, scale: 0.8)
  txt(300, 840, "P =", size: 12.7pt)
  ln((415, 760), (415, 910), stroke: st(o, w)); ln((415, 760), (445, 760), stroke: st(o, w)); ln((415, 910), (445, 910), stroke: st(o, w))
  ln((1010, 760), (1010, 910), stroke: st(o, w)); ln((980, 760), (1010, 760), stroke: st(o, w)); ln((980, 910), (1010, 910), stroke: st(o, w))
  let prow1 = (".2", ".1", ".8", "-", "-", "-", "-", "-", "-", "-")
  let prow2 = (".8", ".7", ".1", "-", "-", "-", "-", "-", "-", "-")
  rect(425, 772, 980, 822, fill: rd, stroke: none); rect(425, 842, 980, 892, fill: bl, stroke: none)
  for (i, v) in prow1.enumerate() { txt(440 + i * 55, 808, v, size: 9.7pt) }
  for (i, v) in prow2.enumerate() { txt(440 + i * 55, 878, v, size: 9.7pt) }
})
