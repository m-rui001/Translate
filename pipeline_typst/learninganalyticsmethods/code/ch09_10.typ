// 原图：code/ch09_10.png（634×125px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 228.24pt, height: 45.00pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.44pt, 1.44pt, 10.93pt, "Best BIC values:"),
  (69.48pt, 13.68pt, 11.68pt, "VVI,3       VVI,4      VVV,3"),
  (1.44pt, 25.56pt, 10.87pt, "BIC      -4521.213 -4526.905884 -4533.57166"),
  (1.44pt, 37.44pt, 10.88pt, "BIC diff     0.000    -5.693183   -12.35896"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（228.24×45.00pt）
  draw.rect((0, 0), (228.24, -45.00), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
