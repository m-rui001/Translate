// 原图：code/ch10_28.png（864×92px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 311.04pt, height: 33.12pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.44pt, 1.62pt, 8.58pt, "dissimilarities_tested <- dissimEUCLID"),
  (1.44pt, 10.98pt, 8.68pt, "Clustered <- hclust(as.dist(dissimilarities_tested), method = \"ward.D2\")"),
  (1.44pt, 20.70pt, 8.68pt, "Clustered_range <- as.clustrange(Clustered, diss = dissimilarities_tested,"),
  (141.12pt, 30.78pt, 8.88pt, "ncluster = 10)"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（311.04×33.12pt）
  draw.rect((0, 0), (311.04, -33.12), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
