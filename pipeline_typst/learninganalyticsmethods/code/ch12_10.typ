// 原图：code/ch12_10.png（518×491px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 186.48pt, height: 176.76pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.74pt, 1.44pt, 10.87pt, "Initial probabilities :"),
  (1.50pt, 12.96pt, 10.89pt, "State 1 State 2"),
  (11.95pt, 25.20pt, 10.89pt, "0.657   0.343"),
  (1.01pt, 49.32pt, 10.83pt, "Transition probabilities :"),
  (48.21pt, 61.92pt, 11.27pt, "to"),
  (1.42pt, 73.08pt, 10.91pt, "from      State 1 State 2"),
  (11.87pt, 84.96pt, 10.87pt, "State 1  0.9089  0.0911"),
  (11.87pt, 97.20pt, 10.90pt, "State 2  0.0391  0.9609"),
  (1.01pt, 121.32pt, 10.88pt, "Emission probabilities :"),
  (58.96pt, 133.56pt, 10.96pt, "symbol_names"),
  (1.75pt, 145.44pt, 10.87pt, "state_names Isolate Mediator Leader"),
  (22.29pt, 156.96pt, 10.89pt, "State 1  0.4418    0.525 0.0336"),
  (22.29pt, 169.20pt, 10.86pt, "State 2  0.0242    0.478 0.4980"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（186.48×176.76pt）
  draw.rect((0, 0), (186.48, -176.76), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
