// 原图：code/ch11_32.png（860×140px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 309.60pt, height: 50.40pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.13pt, 1.80pt, 9.27pt, "Indices$Trajectory = trajectories"),
  (1.13pt, 21.60pt, 9.56pt, "Indices |> ggplot(aes(x = Trajectory, y = Prec, fill = Trajectory)) +"),
  (9.77pt, 31.32pt, 9.24pt, "geom_boxplot() + scale_fill_manual(values = colors) +"),
  (9.77pt, 41.40pt, 9.23pt, "theme_minimal() + theme(legend.position = \"none\")"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（309.60×50.40pt）
  draw.rect((0, 0), (309.60, -50.40), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
