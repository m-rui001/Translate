// 原图：code/ch09_27.png（562×76px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 202.32pt, height: 27.36pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.08pt, 1.26pt, 9.14pt, "# Entropy:"),
  (1.08pt, 10.62pt, 9.27pt, "E <- 1 + sum(probs * log(probs))/(n * log(K))"),
  (1.08pt, 21.06pt, 9.76pt, "E"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（202.32×27.36pt）
  draw.rect((0, 0), (202.32, -27.36), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
