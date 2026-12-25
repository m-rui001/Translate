// 原图：code/ch12_21.png（296×100px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 106.56pt, height: 36.00pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.56pt, 1.08pt, 10.84pt, "[1] 7430.028"),
  (0.47pt, 26.28pt, 10.91pt, "BIC(fit_hmm_2$model)"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（106.56×36.00pt）
  draw.rect((0, 0), (106.56, -36.00), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
