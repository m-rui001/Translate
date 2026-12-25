// 原图：code/ch09_28.png（883×301px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 317.88pt, height: 108.36pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (2.16pt, 1.44pt, 10.82pt, "[1] 0.6890602"),
  (1.08pt, 28.44pt, 10.83pt, "# Case-specific entropy contributions:"),
  (1.08pt, 39.96pt, 10.89pt, "Ei <- 1 + rowSums(probs * log(probs))/log(K)"),
  (1.44pt, 51.84pt, 11.03pt, "sum(Ei)/n"),
  (2.16pt, 74.16pt, 10.82pt, "[1] 0.6890602"),
  (1.08pt, 99.36pt, 9.24pt, "df_entropy  <- data.frame(clusters = as.factor(clusters), entropy = Ei)"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（317.88×108.36pt）
  draw.rect((0, 0), (317.88, -108.36), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
