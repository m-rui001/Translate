// 原图：code/ch08_62.png（716×295px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 257.76pt, height: 106.20pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.08pt, 1.62pt, 10.80pt, "df |>"),
  (11.88pt, 13.50pt, 10.84pt, "slice(as.numeric(final_pam$medoids)) |>"),
  (11.52pt, 25.38pt, 11.03pt, "round(4) |>"),
  (11.16pt, 37.62pt, 10.87pt, "mutate(size=table(final_pam$clustering)) |>"),
  (11.52pt, 49.50pt, 10.83pt, "left_join(slice(demog |>"),
  (105.84pt, 61.38pt, 10.88pt, "select(UID, experience),"),
  (95.40pt, 73.62pt, 11.27pt, "as.numeric(final_pam$medoids)),"),
  (63.72pt, 85.50pt, 10.88pt, "by=join_by(name == UID)) |>"),
  (11.88pt, 97.38pt, 10.89pt, "select(-name)"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（257.76×106.20pt）
  draw.rect((0, 0), (257.76, -106.20), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
