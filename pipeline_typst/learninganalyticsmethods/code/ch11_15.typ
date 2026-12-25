// 原图：code/ch11_15.png（857×87px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 308.52pt, height: 31.32pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.13pt, 1.44pt, 9.26pt, "colors <- c(\"#28a41f\", \"#FFDF3C\", \"#e01a4f\")"),
  (1.13pt, 11.88pt, 9.24pt, "clus_seq <- seqdef(clus_seq_df , 2:9,"),
  (85.37pt, 22.32pt, 9.24pt, "alphabet = sort(engagement_levels), cpal = colors)"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（308.52×31.32pt）
  draw.rect((0, 0), (308.52, -31.32), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
