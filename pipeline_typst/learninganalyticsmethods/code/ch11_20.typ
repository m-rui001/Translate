// 原图：code/ch11_20.png（763×399px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 274.68pt, height: 143.64pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.37pt, 1.44pt, 10.86pt, "[>] 142 sequences with 3 distinct states"),
  (1.37pt, 21.24pt, 10.86pt, "[>] creating a 'sm' with a substitution cost of 2"),
  (1.37pt, 41.40pt, 10.86pt, "[>] creating 3x3 substitution-cost matrix using 2 as"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（274.68×143.64pt）
  draw.rect((0, 0), (274.68, -143.64), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
