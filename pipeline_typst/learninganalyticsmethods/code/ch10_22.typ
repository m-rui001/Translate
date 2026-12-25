// 原图：code/ch10_22.png（835×178px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 300.60pt, height: 64.08pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.44pt, 1.62pt, 9.29pt, "substitution_cost_constant <- seqsubm("),
  (10.08pt, 12.06pt, 9.25pt, "Seqobject,            # Sequence object"),
  (9.72pt, 21.78pt, 9.45pt, "method = \"CONSTANT\", # Method to determine costs"),
  (10.44pt, 31.86pt, 9.24pt, "cval = 2,             # Substitution cost"),
  (10.08pt, 41.94pt, 9.23pt, "time.varying = FALSE, # Does not allow the cost to vary over time"),
  (9.72pt, 51.66pt, 9.22pt, "with.missing = TRUE,  # Allows for missingness state"),
  (9.72pt, 61.74pt, 8.41pt, "miss.cost = 1,              # Cost for substituting a missing state"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（300.60×64.08pt）
  draw.rect((0, 0), (300.60, -64.08), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
