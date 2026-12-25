// 原图：code/ch10_19.png（875×138px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 315.00pt, height: 49.68pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.08pt, 1.62pt, 8.80pt, "seqplot(Seqobject, type = \"I\", cex.legend = 0.6, ncol = 6, cex.axis = 0.6,"),
  (34.92pt, 11.70pt, 8.82pt, "legend.prop = 0.2, border = NA)"),
  (1.08pt, 31.50pt, 8.80pt, "seqplot(Seqobject, type = \"I\", cex.legend = 0.6, ncol = 6, cex.axis = 0.6,"),
  (34.92pt, 41.58pt, 8.80pt, "legend.prop = 0.2, border = NA, sortv = \"from.start\")"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（315.00×49.68pt）
  draw.rect((0, 0), (315.00, -49.68), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
