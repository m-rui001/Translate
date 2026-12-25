// 原图：code/ch11_34.png（784×140px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 282.24pt, height: 50.40pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.49pt, 1.44pt, 9.27pt, "transitionPlot(transition_matrix,"),
  (135.05pt, 11.88pt, 9.27pt, "fill_start_box = colors,"),
  (134.69pt, 21.60pt, 9.24pt, "txt_start_clr = \"black\","),
  (135.05pt, 31.68pt, 9.32pt, "cex = 1,"),
  (134.69pt, 41.04pt, 9.30pt, "box_txt = rev(engagement_levels))"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（282.24×50.40pt）
  draw.rect((0, 0), (282.24, -50.40), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
