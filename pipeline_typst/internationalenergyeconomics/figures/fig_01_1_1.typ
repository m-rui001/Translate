// ============================================================
// 图 1.1：石油运输/物流/运维成本构成对比（三根 100% 堆积柱）
// 原图 750×454 px；三组成本按类别分解
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 9.69cm, margin: 0pt)
#set text(font: font, size: 9pt)
#let W = 750
#let H = 454

#canvas(length: 16cm / 750, {
  rect(0, 0, W, H, fill: white)
  let base = 438.0
  // 基线
  seg(42, base, 730, base, col: ink, w: 2pt)
  // 各柱顶部 100% 标注
  for xc in (230, 468, 675) { txt(xc, 18, "100%", size: 8pt, fill: ink) }

  // 第一根柱：Oil transportation / Fuel / Parts/Equipment / Service contracts / Staff
  rect(204, 28, 50, 86, fill: rgb("#b8569c"))
  rect(204, 114, 50, 46, fill: rgb("#e1252a"))
  rect(204, 160, 50, 70, fill: rgb("#fbbd08"))
  rect(204, 230, 50, 150, fill: rgb("#1fa88c"))
  rect(204, 380, 50, 58, fill: rgb("#1f9ede"))
  txt(150, 60, "石油", size: 12pt, fill: ink)
  txt(150, 80, "transportation", size: 12pt, fill: ink)
  txt(105, 150, "燃料", size: 12pt, fill: ink)
  txt(76, 204, "零部件/设备", size: 12pt, fill: ink)
  txt(100, 304, "服务", size: 12pt, fill: ink)
  txt(100, 326, "contracts", size: 12pt, fill: ink)
  txt(92, 406, "员工", size: 12pt, fill: ink)

  // 第二根柱：HSE / Logistics / Maintenance / Operations
  rect(442, 28, 50, 86, fill: rgb("#17623c"))
  rect(442, 114, 50, 86, fill: rgb("#5a63a8"))
  rect(442, 200, 50, 132, fill: rgb("#8a8a8a"))
  rect(442, 332, 50, 106, fill: rgb("#fbbd08"))
  txt(358, 62, "健康安全环保", size: 12pt, fill: ink)
  txt(340, 150, "物流", size: 12pt, fill: ink)
  txt(334, 286, "维护", size: 12pt, fill: ink)
  txt(338, 382, "运营", size: 12pt, fill: ink)

  // 第三根柱：Variable / Fixed
  rect(648, 28, 52, 168, fill: rgb("#e1252a"))
  rect(648, 196, 52, 242, fill: rgb("#00a651"))
  txt(584, 80, "可变", size: 12pt, fill: ink)
  txt(584, 292, "固定", size: 12pt, fill: ink)
})
