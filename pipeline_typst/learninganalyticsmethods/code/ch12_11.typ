// 原图：code/ch12_11.png（850×129px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 306.00pt, height: 46.44pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.37pt, 1.44pt, 10.94pt, "plot(fit_hmm$model,"),
  (11.81pt, 13.68pt, 10.90pt, "ncol.legend = 4, legend.prop = 0.2,"),
  (12.17pt, 26.28pt, 10.85pt, "edge.label.color = \"black\", vertex.label.color = \"black\""),
  (2.09pt, 37.44pt, 11.27pt, ")"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（306.00×46.44pt）
  draw.rect((0, 0), (306.00, -46.44), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
