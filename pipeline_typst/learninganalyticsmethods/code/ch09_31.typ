// 原图：code/ch09_31.png（870×176px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 313.20pt, height: 63.36pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.44pt, 1.62pt, 9.23pt, "# Average posterior probabilities by cluster:"),
  (1.44pt, 10.98pt, 9.24pt, "df_AvePP <- data.frame(clusters = as.factor(clusters), pp = probs_map)"),
  (1.44pt, 31.14pt, 9.21pt, "df_AvePP |>"),
  (10.44pt, 40.86pt, 9.23pt, "group_by(clusters) |>"),
  (10.80pt, 50.58pt, 9.26pt, "summarise(count = n(),"),
  (54.36pt, 60.66pt, 8.68pt, "mean = mean(pp))"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（313.20×63.36pt）
  draw.rect((0, 0), (313.20, -63.36), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
