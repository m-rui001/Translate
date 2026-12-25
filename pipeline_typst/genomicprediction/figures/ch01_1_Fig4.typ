// 图 1.4：数据类型分类树
#import "../fig_common.typ": *
#let W = 1382
#let H = 433
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let box(x1, y1, x2, y2, lines, size: 10pt) = {
    rect(P, x1, y1, x2, y2, fill: white, stroke: black, w: 1pt)
    ctext-lines(P, (x1 + x2) / 2, (y1 + y2) / 2 - (lines.len() - 1) * 8, lines, size: size, lh: 16, font: ("Arial",))
  }
  box(482, 5, 860, 75, ("数据", "类型"))
  // 连接线
  ln(P, 671, 75, 671, 142, w: 1pt)
  ln(P, 305, 142, 305, 95, w: 1pt)
  ln(P, 671, 95, 1051, 95, w: 1pt)
  ln(P, 1051, 95, 1051, 142, w: 1pt)
  box(120, 142, 490, 210, ("定性", "（分类）"))
  box(855, 142, 1247, 210, ("定量", "（数值）"))
  // 下级连接
  ln(P, 305, 210, 305, 290, w: 1pt)
  ln(P, 1051, 210, 1051, 250, w: 1pt)
  ln(P, 122, 250, 1252, 250, w: 1pt)
  for x in (122, 493, 859, 1252) { ln(P, x, 250, x, 290, w: 1pt) }
  box(5, 290, 240, 415, ("名义", "（无序）"))
  box(368, 290, 618, 415, ("有序", "（有序）"))
  box(738, 290, 980, 415, ("连续", "（定距/定比）"))
  box(1132, 290, 1375, 415, ("离散", "（计数）"))
})
