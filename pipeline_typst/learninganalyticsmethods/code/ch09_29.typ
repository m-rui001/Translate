// 原图：code/ch09_29.png（376×123px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 135.36pt, height: 44.28pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.44pt, 1.62pt, 9.24pt, "df_entropy |>"),
  (10.44pt, 11.34pt, 9.23pt, "group_by(clusters) |>"),
  (10.80pt, 21.42pt, 9.26pt, "summarise(count = n(),"),
  (54.36pt, 31.86pt, 8.37pt, "mean = mean(entropy),"),
  (55.08pt, 41.22pt, 8.70pt, "sd = sd(entropy))"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（135.36×44.28pt）
  draw.rect((0, 0), (135.36, -44.28), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
