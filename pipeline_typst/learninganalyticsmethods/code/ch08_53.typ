// 原图：code/ch08_53.png（455×227px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 163.80pt, height: 81.72pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (24.84pt, 1.62pt, 10.92pt, "cluster neighbor sil_width"),
  (0.00pt, 12.78pt, 10.86pt, "[1,]       1        2 0.4408007"),
  (0.00pt, 24.66pt, 10.86pt, "[2,]       2        1 0.7416708"),
  (0.00pt, 36.54pt, 10.86pt, "[3,]       2        1 0.7401549"),
  (0.00pt, 48.78pt, 10.86pt, "[4,]       2        1 0.4696606"),
  (0.00pt, 60.66pt, 10.86pt, "[5,]       1        2 0.2494557"),
  (0.00pt, 72.54pt, 10.86pt, "[6,]       1        2 0.1915306"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（163.80×81.72pt）
  draw.rect((0, 0), (163.80, -81.72), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
