// 原图：code/ch08_65.png（647×233px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 232.92pt, height: 83.88pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.08pt, 1.62pt, 10.80pt, "df |>"),
  (11.52pt, 13.50pt, 10.84pt, "group_by(clusters=final_pam$clustering) |>"),
  (11.88pt, 25.74pt, 10.85pt, "select(-name) |>"),
  (11.88pt, 37.62pt, 10.82pt, "summarise_all(mean) |>"),
  (11.16pt, 49.50pt, 10.85pt, "mutate_if(is.numeric, round, 2) |>"),
  (11.16pt, 61.74pt, 10.94pt, "pivot_longer(cols=-clusters,"),
  (79.20pt, 73.62pt, 10.87pt, "names_to=\"centrality\") |>"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（232.92×83.88pt）
  draw.rect((0, 0), (232.92, -83.88), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
