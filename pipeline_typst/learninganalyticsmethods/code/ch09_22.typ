// 原图：code/ch09_22.png（765×326px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 275.40pt, height: 117.36pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.44pt, 1.26pt, 10.87pt, "Model                      = VVI"),
  (1.80pt, 13.14pt, 10.84pt, "Num. of mixture components = 3"),
  (1.44pt, 25.02pt, 10.85pt, "Replications               = 999"),
  (1.44pt, 37.26pt, 10.85pt, "Type                       = nonparametric bootstrap"),
  (1.80pt, 49.14pt, 10.88pt, "Confidence level           = 0.95"),
  (1.44pt, 73.26pt, 10.90pt, "Mixing probabilities:"),
  (75.60pt, 85.14pt, 10.90pt, "1          2         3"),
  (1.80pt, 96.66pt, 10.89pt, "2.5%  0.1243841 0.08798243 0.4782555"),
  (1.80pt, 108.54pt, 10.85pt, "97.5% 0.3835502 0.25791041 0.6687084"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（275.40×117.36pt）
  draw.rect((0, 0), (275.40, -117.36), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
