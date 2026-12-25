// 原图：code/ch08_68.png（558×99px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 200.88pt, height: 35.64pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.80pt, 1.62pt, 10.87pt, "table(final_pam$clustering,"),
  (32.76pt, 13.50pt, 10.89pt, "merged_df$experience,"),
  (33.12pt, 25.38pt, 10.52pt, "dnn=c(\"Clusters\",  \"Experience\"))"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（200.88×35.64pt）
  draw.rect((0, 0), (200.88, -35.64), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
