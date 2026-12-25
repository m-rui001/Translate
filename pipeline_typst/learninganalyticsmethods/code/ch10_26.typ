// 原图：code/ch10_26.png（876×110px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 315.36pt, height: 39.60pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.26pt, 1.62pt, 8.81pt, "Cuts <- cutree(clusters_sessionsh, k = 3)"),
  (1.26pt, 11.70pt, 8.80pt, "Groups <- factor(Cuts, labels = paste(\"Cluster\", 1:3))"),
  (1.62pt, 21.42pt, 8.79pt, "seqplot(Seqobject, type = \"d\", group = Groups, cex.legend = 0.8, ncol = 2,"),
  (35.46pt, 31.50pt, 8.80pt, "cex.axis = 0.6, legend.prop = 0.2, border = NA)"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（315.36×39.60pt）
  draw.rect((0, 0), (315.36, -39.60), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
