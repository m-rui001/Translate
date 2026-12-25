// ============================================================
// 图 6.5：生物质与煤分别制粉/燃烧后共用锅炉发电流程
// 原图 884×157 px
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 2.84cm, margin: 0pt)
#set text(font: font, size: 10pt)
#let W = 884
#let H = 157

#canvas(length: 16cm / 884, {
  rect(0, 0, W, H, fill: white)
  let box(x, y, w, h, label, fill: white) = {
    rect(x, y, w, h, fill: fill, stroke: (paint: ink, thickness: 1pt))
    txt(x + w / 2, y + h / 2, label, size: 10.5pt, fill: ink)
  }
  // 左上：生物质 → 制粉与燃烧器
  box(18, 8, 122, 45, "生物质")
  arrow(140, 30, 271, 30, col: ink, w: 1.2pt, markscale: 0.5)
  box(272, 8, 148, 45, "磨煤机+燃烧器", fill: rgb("#e7e6e6"))
  // 左下：煤 → 制粉与燃烧器
  box(18, 75, 122, 45, "煤炭")
  arrow(140, 97, 271, 97, col: ink, w: 1.2pt, markscale: 0.5)
  box(272, 78, 148, 42, "磨煤机+燃烧器", fill: rgb("#e7e6e6"))
  // 两路汇入锅炉
  arrow(420, 30, 512, 58, col: ink, w: 1.2pt, markscale: 0.5)
  arrow(420, 98, 512, 64, col: ink, w: 1.2pt, markscale: 0.5)
  box(512, 36, 129, 51, "锅炉")
  // 锅炉 → 汽轮机
  arrow(641, 61, 742, 61, col: ink, w: 1.2pt, markscale: 0.5)
  box(743, 38, 129, 50, "蒸汽轮机")
})
