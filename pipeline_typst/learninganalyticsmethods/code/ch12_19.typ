// 原图：code/ch12_19.png（897×100px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 322.92pt, height: 36.00pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (4.75pt, 1.08pt, 9.01pt, "[1] -3534.304 -3534.304 -3534.304 -3534.304 -3534.304 -3534.304 -3534.304"),
  (4.75pt, 10.08pt, 9.01pt, "[8] -3534.304 -3534.304 -3534.304 -3534.304 -3534.304 -3534.305 -3534.305"),
  (0.43pt, 19.44pt, 9.01pt, "[15] -3534.305 -3534.306 -3534.308 -3534.310 -3534.332 -3534.335 -3534.335"),
  (0.43pt, 28.44pt, 9.01pt, "[22] -3534.335 -3534.336 -3534.337 -3534.337"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（322.92×36.00pt）
  draw.rect((0, 0), (322.92, -36.00), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
