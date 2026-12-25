// 原图：code/ch08_42.png（846×248px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 304.56pt, height: 89.28pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.08pt, 1.62pt, 9.26pt, "hc_minkowski3_complete <- hclust(dist_minkowski3, method=\"complete\")"),
  (1.08pt, 21.42pt, 9.27pt, "hc_manhattan_single <- hclust(dist_manhattan, method=\"single\")"),
  (1.08pt, 41.22pt, 9.26pt, "hc_gower_average <- hclust(dist_gower, method=\"average\")"),
  (1.08pt, 61.38pt, 9.26pt, "hc_euclidean_ward <- hclust(dist_euclidean, method=\"ward.D2\")"),
  (1.08pt, 81.18pt, 9.26pt, "hc_euclidean2_centroid <- hclust(dist_euclidean^2, method=\"ward.D2\")"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（304.56×89.28pt）
  draw.rect((0, 0), (304.56, -89.28), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
