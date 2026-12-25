// 原图：code/ch08_64.png（487×58px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 175.32pt, height: 20.88pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.26pt, 1.26pt, 10.86pt, "leaders coordinators     isolates"),
  (27.18pt, 13.14pt, 10.86pt, "67          122          250"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（175.32×20.88pt）
  draw.rect((0, 0), (175.32, -20.88), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
