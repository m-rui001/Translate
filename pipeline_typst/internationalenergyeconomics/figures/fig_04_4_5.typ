// ============================================================
// 图 4.5：不同制氢路线的 CO2 强度与氢气成本区间
// 原图 611×416 px；矩形块表示各技术成本/排放范围
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 10.89cm, margin: 0pt)
#set text(font: font, size: 8pt)
#let W = 611
#let H = 416

#canvas(length: 16cm / 611, {
  rect(0, 0, W, H, fill: white)
  // 坐标框：x 0→25px，5→555px；y 0→358px，30→34px
  let x0 = 25.0
  let x1 = 555.0
  let y0 = 358.0
  let y1 = 34.0
  // 网格（x 每 1，y 每 5）
  for i in range(0, 6) {
    let x = x0 + i * (x1 - x0) / 5.0
    seg(x, y1 - 8, x, y0, col: rgb("#dcdcdc"), w: 0.6pt)
    seg(x, y0, x, y0 + 5, col: ink, w: 0.6pt)
    txt(x, y0 + 15, str(i), size: 8.5pt, fill: ink)
  }
  for i in range(0, 7) {
    let y = y0 - i * 5 * (y0 - y1) / 30.0
    seg(x0, y, x1, y, col: rgb("#dcdcdc"), w: 0.6pt)
    seg(x0 - 5, y, x0, y, col: ink, w: 0.6pt)
    txt(x0 - 9, y, str(i * 5), size: 8.5pt, fill: ink, anchor: "east")
  }
  draw.rect((x0, -y0), (x1, -(y1 - 8)), stroke: (paint: ink, thickness: 0.9pt), fill: none)
  rtxt(10, 195, "二氧化碳强度（千克二氧化碳/千克氢）", size: 9pt, fill: ink, weight: "bold")
  txt(295, 398, "氢气成本（欧元/千克氢）", size: 9.5pt, fill: ink, weight: "bold")

  // 像素坐标换算
  let X(v) = x0 + v * (x1 - x0) / 5.0
  let Y(v) = y0 - v * (y0 - y1) / 30.0
  let box(xa, xb, ya, yb, col) = {
    rect(X(xa), Y(yb), X(xb) - X(xa), Y(ya) - Y(yb), fill: col)
  }
  // 各技术区间块（先画底层，再画重叠层）
  box(1.0, 2.05, 14.3, 31.3, rgb("#a6a6a6"))       // Coal
  box(1.0, 2.2, 9.1, 17.3, rgb("#9c625b"))         // SMR
  box(1.32, 3.5, 3.5, 10.3, rgb("#c9b872"))        // Coal+CCS
  box(1.0, 2.1, 1.9, 9.3, rgb("#7ac3c4"))          // Pyrolysis
  box(1.33, 2.8, 3.5, 10.2, rgb("#6b4f8a"))        // SMR+CCS
  box(2.25, 4.95, 0.25, 1.9, rgb("#1f5c2e"))       // Electrolysis
  // 标签
  txt(X(1.55), Y(24.0), "煤炭", size: 10pt, fill: ink)
  txt(X(1.62), Y(13.2), "SMR", size: 10pt, fill: ink)
  txt(X(2.08), Y(6.7), "SMR+", size: 9pt, fill: ink)
  txt(X(2.08), Y(4.8), "碳捕集与封存", size: 9pt, fill: ink)
  txt(X(3.12), Y(7.6), "煤+", size: 9pt, fill: ink)
  txt(X(3.12), Y(5.7), "碳捕集与封存", size: 9pt, fill: ink)
  txt(X(1.32), Y(2.9), "热解", size: 8.5pt, fill: ink, weight: "bold")
  txt(X(3.55), Y(1.05), "电解", size: 8.5pt, fill: white)
})
