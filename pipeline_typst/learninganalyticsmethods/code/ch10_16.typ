// 原图：code/ch10_16.png（469×166px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 168.84pt, height: 59.76pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.08pt, 1.62pt, 10.86pt, "summary(Seqobject)"),
  (1.08pt, 13.50pt, 10.89pt, "seq_stats <- seqstatd(Seqobject)"),
  (1.08pt, 25.38pt, 10.89pt, "seq_stats$Frequencies"),
  (1.08pt, 37.62pt, 10.92pt, "seq_stats$Entropy"),
  (1.08pt, 49.50pt, 10.90pt, "seq_stats$ValidStates"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（168.84×59.76pt）
  draw.rect((0, 0), (168.84, -59.76), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
