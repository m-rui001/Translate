// 原图：code/ch08_67.png（837×364px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 301.32pt, height: 131.04pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.44pt, 1.26pt, 10.85pt, "# A tibble: 8 x 4"),
  (12.24pt, 13.50pt, 10.88pt, "centrality                leaders coordinators isolates"),
  (12.24pt, 25.74pt, 10.84pt, "<chr>                       <dbl>        <dbl>    <dbl>"),
  (2.16pt, 37.26pt, 10.86pt, "1 InDegree                    17.1          1.1      1.98"),
  (1.80pt, 49.14pt, 10.88pt, "2 OutDegree                   18.8          1.68     3.62"),
  (1.44pt, 61.38pt, 10.86pt, "3 Closeness_total              0            0        0"),
  (1.44pt, 73.26pt, 10.82pt, "4 Betweenness                943.          21.2     99.1"),
  (1.80pt, 85.14pt, 10.88pt, "5 Eigen                        0.13         0.01     0.03"),
  (1.80pt, 97.38pt, 10.89pt, "6 Diffusion.degree          1466.         132.     742."),
  (1.44pt, 109.26pt, 10.87pt, "7 Coreness                    17.2          2.56     4.58"),
  (1.44pt, 121.14pt, 10.85pt, "8 Cross_clique_connectivity  220.           4.53    12.6"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（301.32×131.04pt）
  draw.rect((0, 0), (301.32, -131.04), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
