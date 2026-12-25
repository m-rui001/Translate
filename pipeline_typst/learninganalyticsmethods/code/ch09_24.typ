// 原图：code/ch09_24.png（706×394px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 254.16pt, height: 141.84pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (2.16pt, 1.62pt, 10.91pt, "means <- means |>"),
  (13.32pt, 13.14pt, 11.13pt, "add_column(lower = as.vector(sboot$mean[1,]),"),
  (70.56pt, 25.38pt, 11.21pt, "upper = as.vector(sboot$mean[2,]))"),
  (2.16pt, 38.52pt, 11.16pt, "means"),
  (1.80pt, 59.94pt, 10.84pt, "# A tibble: 9 x 6"),
  (11.88pt, 72.18pt, 10.89pt, "Profile Variable    Mean MixPro lower upper"),
  (12.24pt, 84.42pt, 10.85pt, "<fct>   <fct>      <dbl>  <dbl> <dbl> <dbl>"),
  (2.52pt, 95.94pt, 10.85pt, "1 1       BehvEngmnt  3.70  0.290  3.48  3.82"),
  (1.80pt, 107.82pt, 10.89pt, "2 1       CognEngmnt  2.29  0.290  1.82  2.45"),
  (1.80pt, 120.06pt, 10.85pt, "3 1       EmotEngmnt  2.74  0.290  2.12  2.96"),
  (1.80pt, 131.94pt, 10.85pt, "4 2       BehvEngmnt  4.71  0.162  4.62  4.90"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（254.16×141.84pt）
  draw.rect((0, 0), (254.16, -141.84), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
