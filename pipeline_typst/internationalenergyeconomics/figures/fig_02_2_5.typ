// ============================================================
// 图 2.5：管道输送成本构成（四项占比，浮动柱形/瀑布式）
// 原图 830×404 px；0–100% 纵轴，每 10% 一格
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 7.79cm, margin: 0pt)
#set text(font: font, size: 8pt)
#let W = 830
#let H = 404

#canvas(length: 16cm / 830, {
  rect(0, 0, W, H, fill: white)
  let base = 368.0
  let top = 17.0
  let ky = (base - top) / 100.0
  // 纵轴 0–100%，每 10% 刻度
  for i in range(0, 11) {
    let y = base - i * 10 * ky
    txt(55, y, str(i * 10) + "%", size: 7.6pt, fill: navy, weight: "bold", anchor: "east")
    if i == 0 { seg(72, y, 810, y, col: rgb("#c8c8c8"), w: 0.8pt) }
  }
  // 四个浮动块：起点/终点百分比、颜色、标签
  let blocks = (
    (114, 190, 0, 28, rgb("#2f3b85"), "燃料成本", white),
    (305, 381, 29, 60, rgb("#2ea2d3"), "人员", white),
    (495, 571, 59, 88, rgb("#bdbdbd"), "服务成本", white),
    (686, 762, 88, 100, rgb("#177d35"), "维护", white),
  )
  for (x0, x1, lo, hi, col, lab, tc) in blocks {
    let y1 = base - hi * ky
    let y2 = base - lo * ky
    rect(x0, y1, x1 - x0, y2 - y1, fill: col)
    txt((x0 + x1) / 2, (y1 + y2) / 2 - 8, str(hi - lo) + "%", size: 8.5pt, fill: tc, weight: "bold")
    txt((x0 + x1) / 2, 384, lab, size: 8pt, fill: navy, weight: "bold")
  }
})
