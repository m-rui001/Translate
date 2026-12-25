// 原图：code/ch09_13.png（895×1026px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 322.20pt, height: 369.36pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.08pt, 1.26pt, 9.24pt, "Mclust VVI (diagonal, varying volume and shape) model with 3 components:"),
  (1.08pt, 21.42pt, 9.31pt, "Prior: defaultPrior()"),
  (5.76pt, 41.94pt, 9.26pt, "log-likelihood   n df       BIC       ICL"),
  (28.08pt, 52.02pt, 9.29pt, "-2194.856 717 20 -4521.213 -4769.174"),
  (1.08pt, 71.82pt, 9.21pt, "Clustering table:"),
  (10.80pt, 81.90pt, 9.27pt, "1   2   3"),
  (1.80pt, 91.62pt, 9.20pt, "184 119 414"),
  (1.08pt, 111.78pt, 9.29pt, "Mixing probabilities:"),
  (37.44pt, 121.50pt, 9.23pt, "1         2         3"),
  (1.44pt, 131.58pt, 9.25pt, "0.2895147 0.1620776 0.5484078"),
  (1.08pt, 151.74pt, 9.35pt, "Means:"),
  (69.48pt, 160.74pt, 8.40pt, "[,1]      [,2]      [,3]"),
  (1.08pt, 171.54pt, 9.28pt, "BehvEngmnt 3.704041 4.713234 4.257355"),
  (1.08pt, 181.62pt, 9.24pt, "CognEngmnt 2.287057 3.699530 3.017293"),
  (1.08pt, 191.34pt, 9.28pt, "EmotEngmnt 2.738969 4.733899 3.737286"),
  (1.08pt, 211.50pt, 9.37pt, "Variances:"),
  (2.88pt, 220.50pt, 8.98pt, "[,,1]"),
  (50.04pt, 231.30pt, 9.25pt, "BehvEngmnt CognEngmnt EmotEngmnt"),
  (1.08pt, 241.38pt, 9.27pt, "BehvEngmnt  0.5022148  0.0000000  0.0000000"),
  (1.08pt, 251.10pt, 9.24pt, "CognEngmnt  0.0000000  0.3909235  0.0000000"),
  (1.08pt, 261.18pt, 9.28pt, "EmotEngmnt  0.0000000  0.0000000  0.7674268"),
  (2.88pt, 270.54pt, 8.99pt, "[,,2]"),
  (50.04pt, 280.98pt, 9.25pt, "BehvEngmnt CognEngmnt EmotEngmnt"),
  (1.08pt, 291.06pt, 9.48pt, "BehvEngmnt  0.0737948  0.0000000 0.0000000"),
  (1.08pt, 301.14pt, 9.46pt, "CognEngmnt  0.0000000  0.4150514 0.0000000"),
  (1.08pt, 310.86pt, 9.28pt, "EmotEngmnt  0.0000000  0.0000000 0.05540526"),
  (2.88pt, 320.22pt, 8.99pt, "[,,3]"),
  (50.04pt, 331.02pt, 9.25pt, "BehvEngmnt CognEngmnt EmotEngmnt"),
  (1.08pt, 340.74pt, 9.26pt, "BehvEngmnt  0.2048374  0.0000000  0.0000000"),
  (1.08pt, 350.82pt, 9.24pt, "CognEngmnt  0.0000000  0.3327557  0.0000000"),
  (1.08pt, 360.90pt, 9.28pt, "EmotEngmnt  0.0000000  0.0000000  0.2795838"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（322.20×369.36pt）
  draw.rect((0, 0), (322.20, -369.36), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
