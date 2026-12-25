// 原图：code/ch10_15.png（892×100px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 321.12pt, height: 36.00pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.08pt, 1.62pt, 10.88pt, "Number_of_colors <- length(alphabet(Seqobject))"),
  (1.44pt, 13.50pt, 11.02pt, "colors <- met.brewer(name = \"VanGogh2\", n = Number_of_colors)"),
  (1.44pt, 25.74pt, 10.84pt, "cpal(Seqobject) <- colors"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（321.12×36.00pt）
  draw.rect((0, 0), (321.12, -36.00), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
