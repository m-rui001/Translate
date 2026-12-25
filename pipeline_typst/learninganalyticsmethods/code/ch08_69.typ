// 原图：code/ch08_69.png（357×157px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 128.52pt, height: 56.52pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (74.16pt, 1.62pt, 10.90pt, "Experience"),
  (1.08pt, 13.14pt, 10.94pt, "Clusters        1  2  3"),
  (11.88pt, 25.38pt, 10.88pt, "leaders      17 23 27"),
  (11.88pt, 37.26pt, 10.87pt, "coordinators 40 34 48"),
  (11.88pt, 49.14pt, 10.89pt, "isolates     61 93 96"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（128.52×56.52pt）
  draw.rect((0, 0), (128.52, -56.52), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
