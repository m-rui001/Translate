// 原图：code/ch10_27.png（786×119px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 282.96pt, height: 42.84pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.44pt, 1.62pt, 8.56pt, "# Edit distances and sequences"),
  (1.44pt, 10.62pt, 8.57pt, "dissimOMstran <- seqdist(Seqobject, method = \"OMstran\", otto = 0.1,"),
  (104.76pt, 20.70pt, 8.60pt, "sm = substitution_cost_constant, indel = 1)"),
  (1.44pt, 30.78pt, 8.59pt, "dissimOMspell <- seqdist(Seqobject, method = \"OMspell\", expcost = 0,"),
  (105.12pt, 40.50pt, 8.58pt, "sm = substitution_cost_constant, indel = 1)"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（282.96×42.84pt）
  draw.rect((0, 0), (282.96, -42.84), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
