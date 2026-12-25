// ============================================================
// 图 2.11：LNG 液化厂各环节成本占比（浮动柱形图）
// 原图 881×382 px；纵轴 0–100%，每 10% 一格
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 6.94cm, margin: 0pt)
#set text(font: font, size: 8pt)
#let W = 881
#let H = 382

#canvas(length: 16cm / 881, {
  rect(0, 0, W, H, fill: white)
  let base = 322.0
  let top = 14.0
  let ky = (base - top) / 100.0
  let nv = rgb("#1f3864")
  // 纵轴 0–100%，每 10%
  for i in range(0, 11) {
    let y = base - i * 10 * ky
    txt(48, y, str(i * 10) + "%", size: 7.6pt, fill: nv, weight: "bold", anchor: "east")
    if i == 0 { seg(78, y, 868, y, col: rgb("#c8c8c8"), w: 0.8pt) }
  }
  // 四个浮动柱块：x 左、宽、起止百分比、颜色
  let blocks = (
    (112, 76, 0, 10, rgb("#2f3b85"), "10%"),
    (312, 86, 10, 52, rgb("#2ea2d3"), "42%"),
    (522, 78, 54, 81, rgb("#bdbdbd"), "27%"),
    (728, 76, 79, 100, rgb("#177d35"), "21%"),
  )
  for (x, w, lo, hi, col, lab) in blocks {
    let y1 = base - hi * ky
    let y2 = base - lo * ky
    rect(x, y1, w, y2 - y1, fill: col)
    txt(x + w / 2, (y1 + y2) / 2, lab, size: 8.5pt, fill: white, weight: "bold")
  }
  // 类别标签（两行或单行）
  txt(150, 338, "处理与", size: 8pt, fill: nv, weight: "bold")
  txt(150, 354, "分馏", size: 8pt, fill: nv, weight: "bold")
  txt(355, 338, "液化与", size: 8pt, fill: nv, weight: "bold")
  txt(355, 354, "制冷", size: 8pt, fill: nv, weight: "bold")
  txt(561, 338, "储存与", size: 8pt, fill: nv, weight: "bold")
  txt(561, 354, "卸船", size: 8pt, fill: nv, weight: "bold")
  txt(766, 346, "公用事业", size: 8pt, fill: nv, weight: "bold")
})
