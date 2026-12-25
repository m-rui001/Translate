// 图 9.3  不同同行评议模型下评审者行为对已发表论文平均质量的影响
// 四个柱：unreliable / fair / indirect reciprocity / direct reciprocity；
// 前三柱为保密同行评议（深色填充），最后一柱为开放同行评议（浅灰填充）。
#import "@preview/cetz:0.5.3"
#set page(width: 16cm, height: 14.34cm, margin: 0pt, fill: white)
#let S = 16cm / 1409
#let P(x, y) = (x, -y)
// 柱体数据: (左边, 右边, 高度值, 是否浅色)
#let bars = (
  (153, 428, 0.2868, false),
  (458, 733, 0.5896, false),
  (763, 1039, 0.2711, false),
  (1068, 1344, 0.1659, true),
)
#let ybase = 1152.0
#let yscale = 1730.0
#cetz.canvas(length: S, {
  import cetz.draw: *
  rect(P(0, 0), P(1409, 1263), fill: white, stroke: none)
  // 背景网格线
  for v in (0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6) {
    let gy = ybase - v * yscale
    line(P(110, gy), P(1365, gy), stroke: (paint: rgb("#e8e8e8"), thickness: 0.7pt))
  }
  for gx in (285, 575, 865, 1150) {
    line(P(gx, 70), P(gx, ybase), stroke: (paint: rgb("#e8e8e8"), thickness: 0.7pt))
  }
  // 柱体
  for (x1, x2, h, light) in bars {
    let gy = ybase - h * yscale
    rect(P(x1, gy), P(x2, ybase), fill: if light { rgb("#d9d9d9") } else { rgb("#1a1a1a") }, stroke: if light { (paint: rgb("#111111"), thickness: 1.6pt) } else { none })
  }
  // 坐标轴刻度与标签
  for v in (0.0, 0.2, 0.4) {
    let gy = ybase - v * yscale
    content(P(100, gy), align: (right + horizon), text(size: 11pt, font: "Arial", str(v)))
  }
  content(P(45, 560), align: (center + horizon), text(size: 12pt, font: "Arial", "平均发表质量"))
  for (cx, lbl) in ((290, "不可靠"), (595, "一般"), (901, "间接互惠"), (1206, "直接互惠")) {
    content(P(cx, 1215), align: (center + horizon), text(size: 11pt, font: "Arial", lbl))
  }
})
