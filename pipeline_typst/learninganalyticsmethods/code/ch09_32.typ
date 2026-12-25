// 原图：code/ch09_32.png（809×385px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 291.24pt, height: 138.60pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.26pt, 1.62pt, 10.80pt, "# A tibble: 3 x 6"),
  (12.06pt, 14.22pt, 10.87pt, "clusters count  mean    sd   min   max"),
  (11.70pt, 26.10pt, 10.85pt, "<fct>    <int> <dbl> <dbl> <dbl> <dbl>"),
  (1.98pt, 37.62pt, 10.84pt, "1 1          184 0.864 0.160 0.513 1.00"),
  (1.26pt, 49.86pt, 10.89pt, "2 2          119 0.858 0.146 0.468 0.999"),
  (1.26pt, 61.74pt, 10.87pt, "3 3          414 0.850 0.135 0.502 0.996"),
  (1.98pt, 85.86pt, 9.25pt, "ggplot(df_AvePP, aes(y = clusters, x = pp,  fill = clusters)) +"),
  (10.98pt, 95.94pt, 9.26pt, "geom_density_ridges(stat = \"binline\", bins = 21,"),
  (100.26pt, 105.66pt, 9.26pt, "scale = 0.9, alpha = 0.5) +"),
  (11.34pt, 115.74pt, 9.24pt, "scale_x_continuous(breaks = seq(0, 1, by=0.1),"),
  (95.58pt, 125.82pt, 9.25pt, "limits = c(0, 1.05)) +"),
  (11.34pt, 135.90pt, 9.24pt, "scale_fill_manual(values = mclust.options(\"classPlotColors\")) +"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（291.24×138.60pt）
  draw.rect((0, 0), (291.24, -138.60), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
