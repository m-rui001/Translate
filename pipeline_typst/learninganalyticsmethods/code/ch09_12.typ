// 原图：code/ch09_12.png（836×160px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 300.96pt, height: 57.60pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (2.16pt, 1.62pt, 9.36pt, "mod <- Mclust(x, modelNames = \"VVI\", G = 3, prior = priorControl())"),
  (2.88pt, 11.34pt, 9.24pt, "summary(mod, parameters = TRUE)"),
  (1.08pt, 32.54pt, 9.30pt, "----------------------------------------------------"),
  (1.44pt, 44.10pt, 9.26pt, "Gaussian finite mixture model fitted by EM algorithm"),
  (1.08pt, 52.34pt, 9.30pt, "----------------------------------------------------"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（300.96×57.60pt）
  draw.rect((0, 0), (300.96, -57.60), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
