// ============================================================
// 图 6.4：生物质与煤混合燃烧发电流程（共用锅炉方案）
// 原图 881×119 px
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 2.16cm, margin: 0pt)
#set text(font: font, size: 10pt)
#let W = 881
#let H = 119

#canvas(length: 16cm / 881, {
  rect(0, 0, W, H, fill: white)
  let box(x, y, w, h, label, fill: white, lh: 27) = {
    rect(x, y, w, h, fill: fill, stroke: (paint: ink, thickness: 1pt))
    txt(x + w / 2, y + lh, label, size: 11pt, fill: ink)
  }
  box(18, 8, 122, 45, "生物质")
  box(18, 68, 122, 43, "煤炭")
  // 两股原料合并
  seg(140, 30, 160, 30, col: ink, w: 1.2pt)
  seg(140, 90, 160, 90, col: ink, w: 1.2pt)
  seg(160, 30, 160, 90, col: ink, w: 1.2pt)
  arrow(160, 60, 201, 60, col: ink, w: 1.2pt, markscale: 0.5)
  box(200, 38, 218, 50, "分别或同时", fill: rgb("#e7e6e6"))
  arrow(418, 63, 513, 63, col: ink, w: 1.2pt, markscale: 0.5)
  box(512, 38, 129, 50, "锅炉")
  arrow(641, 63, 742, 63, col: ink, w: 1.2pt, markscale: 0.5)
  box(743, 38, 129, 50, "轮机")
})
