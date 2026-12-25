// 原图：code/ch09_17.png（799×140px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 287.64pt, height: 50.40pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.44pt, 1.62pt, 9.23pt, "labs(x = NULL, y = \"Latent profiles means\") +"),
  (1.80pt, 11.70pt, 9.24pt, "scale_color_manual(values = mclust.options(\"classPlotColors\")) +"),
  (1.80pt, 21.42pt, 9.23pt, "scale_size(range = c(1, 3), guide = \"none\") +"),
  (1.44pt, 31.50pt, 9.20pt, "theme_bw() +"),
  (1.44pt, 41.58pt, 9.26pt, "theme(legend.position = \"top\")"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（287.64×50.40pt）
  draw.rect((0, 0), (287.64, -50.40), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
