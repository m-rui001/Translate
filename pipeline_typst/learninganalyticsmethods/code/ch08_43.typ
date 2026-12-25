// 原图：code/ch08_43.png（846×220px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 304.56pt, height: 79.20pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.44pt, 1.62pt, 9.27pt, "plot(hc_minkowski3_complete, labels=FALSE,"),
  (23.40pt, 11.34pt, 9.54pt, "main=\"\", xlab=\"Minkowski Distance (p=3) with Complete Linkage\")"),
  (1.44pt, 21.42pt, 9.27pt, "plot(hc_manhattan_single, labels=FALSE,"),
  (23.40pt, 31.50pt, 9.24pt, "main=\"\", xlab=\"Manhattan Distance with Single Linkage\")"),
  (1.44pt, 41.22pt, 9.29pt, "plot(hc_gower_average, labels=FALSE,"),
  (23.40pt, 51.30pt, 9.24pt, "main=\"\", xlab=\"Gower Distance with Average Linkage\")"),
  (1.44pt, 61.38pt, 9.30pt, "plot(hc_euclidean_ward, labels=FALSE,"),
  (23.40pt, 71.46pt, 9.24pt, "main=\"\", xlab=\"Euclidean Distance with the Ward Criterion\")"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（304.56×79.20pt）
  draw.rect((0, 0), (304.56, -79.20), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
