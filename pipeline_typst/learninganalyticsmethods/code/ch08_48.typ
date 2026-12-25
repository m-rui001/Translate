// 原图：code/ch08_48.png（723×69px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 260.28pt, height: 24.84pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.44pt, 1.62pt, 8.26pt, "kmeans_sil <- silhouette(kmeans(sdf, centers=kmeans_pp(sdf, K=4),"),
  (128.88pt, 9.54pt, 8.26pt, "iter.max=100)$cluster,"),
  (100.80pt, 17.82pt, 8.26pt, "dist_euclidean)"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（260.28×24.84pt）
  draw.rect((0, 0), (260.28, -24.84), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
