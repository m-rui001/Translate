// 原图：code/ch09_26.png（837×140px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 301.32pt, height: 50.40pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.44pt, 1.62pt, 9.25pt, "probs <- mod$z                    # posterior conditional probs"),
  (1.44pt, 10.98pt, 9.24pt, "probs_map <- apply(probs, 1, max) # maximum a posteriori probs"),
  (2.16pt, 21.42pt, 9.24pt, "clusters <- mod$classification    # cluster assignment for each obs"),
  (1.44pt, 31.50pt, 9.26pt, "n <- mod$n                        # number of obs"),
  (1.80pt, 41.58pt, 9.25pt, "K <- mod$G                        # number of latent profiles"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（301.32×50.40pt）
  draw.rect((0, 0), (301.32, -50.40), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
