// 原图：code/ch10_24.png（697×311px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 250.92pt, height: 111.96pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (0.00pt, 1.62pt, 10.86pt, "[>] 9383 sequences with 12 distinct states"),
  (0.00pt, 21.78pt, 10.85pt, "[>] checking ’sm’ (size and triangle inequality)"),
  (0.00pt, 41.58pt, 10.84pt, "[>] 4062 distinct  sequences"),
  (0.00pt, 61.74pt, 9.96pt, "[>] min/max  sequence  lengths:  2/49"),
  (0.00pt, 81.54pt, 10.85pt, "[>] computing distances using the OM metric"),
  (0.00pt, 101.70pt, 10.84pt, "[>] elapsed time: 7.807 secs"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（250.92×111.96pt）
  draw.rect((0, 0), (250.92, -111.96), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
