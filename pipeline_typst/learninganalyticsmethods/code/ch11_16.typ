// 原图：code/ch11_16.png（595×551px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 214.20pt, height: 198.36pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (0.66pt, 1.44pt, 10.83pt, "[>] 3 distinct states appear in the data:"),
  (20.45pt, 20.52pt, 10.88pt, "1 = Active"),
  (20.08pt, 39.24pt, 10.85pt, "2 = Average"),
  (19.71pt, 57.96pt, 10.95pt, "3 = Disengaged"),
  (0.67pt, 75.96pt, 10.84pt, "[>] state coding:"),
  (32.04pt, 94.68pt, 10.25pt, "[alphabet]   [label]     [long label]"),
  (20.54pt, 114.12pt, 10.87pt, "1  Active      Active     Active"),
  (20.17pt, 132.84pt, 10.88pt, "2  Average     Average    Average"),
  (19.80pt, 151.56pt, 10.87pt, "3  Disengaged  Disengaged Disengaged"),
  (0.65pt, 169.20pt, 10.86pt, "[>] 142 sequences in the data set"),
  (0.65pt, 187.92pt, 9.91pt, "[>] min/max  sequence  length:  8/8"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（214.20×198.36pt）
  draw.rect((0, 0), (214.20, -198.36), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
