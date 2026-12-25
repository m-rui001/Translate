// 原图：code/ch08_63.png（821×112px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 295.56pt, height: 40.32pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.44pt, 1.80pt, 9.26pt, "final_pam$clustering <- factor(final_pam$clustering,"),
  (139.32pt, 11.88pt, 9.01pt, "labels=c(\"leaders\",  \"coordinators\","),
  (180.00pt, 21.60pt, 9.21pt, "\"isolates\"))"),
  (1.08pt, 31.32pt, 9.24pt, "table(final_pam$clustering)"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（295.56×40.32pt）
  draw.rect((0, 0), (295.56, -40.32), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
