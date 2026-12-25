// 原图：code/ch10_30.png（900×82px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 324.00pt, height: 29.52pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.08pt, 1.98pt, 8.79pt, "grouping <- Clustered_range$clustering$cluster4"),
  (1.44pt, 11.70pt, 8.81pt, "seqplot(Seqobject, type = \"d\", group = grouping, cex.legend = 0.9, ncol = 6,"),
  (35.28pt, 21.42pt, 8.80pt, "cex.axis = 0.6, legend.prop = 0.2, border = NA)"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（324.00×29.52pt）
  draw.rect((0, 0), (324.00, -29.52), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
