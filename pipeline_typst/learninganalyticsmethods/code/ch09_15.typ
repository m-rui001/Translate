// 原图：code/ch09_15.png（678×274px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 244.08pt, height: 98.64pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.80pt, 1.26pt, 10.82pt, "# collect estimated means"),
  (1.44pt, 12.42pt, 10.90pt, "means <- data.frame(Profile = factor(1:mod$G),"),
  (106.56pt, 24.66pt, 10.83pt, "t(mod$parameters$mean)) |>"),
  (12.24pt, 36.54pt, 10.93pt, "pivot_longer(cols = -1,"),
  (80.28pt, 49.14pt, 10.89pt, "names_to = \"Variable\","),
  (80.28pt, 60.66pt, 10.90pt, "values_to = \"Mean\")"),
  (1.80pt, 85.14pt, 10.80pt, "# convert variable names to factor"),
  (28.80pt, 96.30pt, 10.90pt, "means$Variable <- factor(means$Variable, levels = c(\"BehvEngmnt\", \"CognEngmnt\", \"EmotEngmnt\"))"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（244.08×98.64pt）
  draw.rect((0, 0), (244.08, -98.64), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
