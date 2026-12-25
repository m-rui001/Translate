// ============================================================
// 图 2.14：LNG 接收站成本构成（浮动百分比柱）
// 原图 881×402 px；0–100%，每 10% 一格
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 7.30cm, margin: 0pt)
#set text(font: font, size: 8pt)
#let W = 881
#let H = 402

#canvas(length: 16cm / 881, {
  rect(0, 0, W, H, fill: white)
  let base = 364.0
  let top = 14.0
  let ky = (base - top) / 100.0
  let nv = rgb("#1f3864")
  for i in range(0, 11) {
    let y = base - i * 10 * ky
    txt(50, y, str(i * 10) + "%", size: 7.8pt, fill: nv, weight: "bold", anchor: "east")
    if i == 0 { seg(64, y, 868, y, col: rgb("#d0d0d0"), w: 0.8pt) }
  }
  // 五段：左边界、宽度、起止百分比、颜色、数值标签位置（白色/深蓝）
  let blocks = (
    (103, 65, 0, 58, rgb("#1f3864"), "58%", white, 0),
    (266, 66, 58, 82, rgb("#169fdb"), "24%", white, 0),
    (431, 66, 82, 91, rgb("#bdbdbd"), "9%", white, 0),
    (591, 66, 91, 96, rgb("#0b7a3b"), "5%", white, 0),
    (755, 66, 96, 100, rgb("#6b2c8f"), "4%", nv, 16),
  )
  for (x, w, lo, hi, col, lab, tc, dy) in blocks {
    let y1 = base - hi * ky
    let y2 = base - lo * ky
    rect(x, y1, w, y2 - y1, fill: col)
    txt(x + w / 2, (y1 + y2) / 2 + dy, lab, size: 8.5pt, fill: tc, weight: "bold")
  }
  txt(135, 386, "燃料气*", size: 8pt, fill: nv, weight: "bold")
  txt(299, 386, "维护与备件", size: 8pt, fill: nv, weight: "bold")
  txt(464, 386, "耗材", size: 8pt, fill: nv, weight: "bold")
  txt(624, 386, "人员", size: 8pt, fill: nv, weight: "bold")
  txt(788, 386, "其他", size: 8pt, fill: nv, weight: "bold")
})
