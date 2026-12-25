// 原图：code/ch08_46.png（263×99px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 94.68pt, height: 35.64pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (2.52pt, 1.44pt, 10.77pt, "[1] 1 2 2 2 1 1"),
  (15.12pt, 21.96pt, 10.85pt, "table(hc_ward2)"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（94.68×35.64pt）
  draw.rect((0, 0), (94.68, -35.64), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
