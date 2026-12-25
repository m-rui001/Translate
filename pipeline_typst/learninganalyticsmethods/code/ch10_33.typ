// 原图：code/ch10_33.png（849×66px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 305.64pt, height: 23.76pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.98pt, 1.62pt, 10.83pt, "implicaton_plot <- seqimplic(Seqobject, group = grouping)"),
  (1.62pt, 13.50pt, 11.27pt, "plot(implicaton_plot, conf.level = 0.95, cex.legend = 0.7)"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（305.64×23.76pt）
  draw.rect((0, 0), (305.64, -23.76), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
