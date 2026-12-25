// 原图：code/ch09_21.png（851×177px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 306.36pt, height: 63.72pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (2.52pt, 1.62pt, 10.89pt, "sboot <- summary(boot, what = \"ci\")"),
  (2.52pt, 14.22pt, 11.00pt, "sboot"),
  (0.72pt, 33.12pt, 12.20pt, "----------------------------------------------------"),
  (1.08pt, 47.34pt, 10.88pt, "Resampling confidence intervals"),
  (0.72pt, 57.24pt, 12.20pt, "----------------------------------------------------"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（306.36×63.72pt）
  draw.rect((0, 0), (306.36, -63.72), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
