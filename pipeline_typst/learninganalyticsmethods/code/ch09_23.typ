// 原图：code/ch09_23.png（562×893px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 202.32pt, height: 321.48pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.44pt, 1.08pt, 11.06pt, "Means:"),
  (2.16pt, 12.24pt, 10.67pt, "[,,1]"),
  (32.76pt, 24.84pt, 10.88pt, "BehvEngmnt CognEngmnt EmotEngmnt"),
  (1.80pt, 36.36pt, 10.89pt, "2.5%    3.478885   1.816859   2.121577"),
  (1.80pt, 48.60pt, 10.85pt, "97.5%   3.815991   2.447267   2.960526"),
  (2.16pt, 60.12pt, 10.69pt, "[,,2]"),
  (32.76pt, 72.72pt, 10.88pt, "BehvEngmnt CognEngmnt EmotEngmnt"),
  (1.80pt, 84.60pt, 10.87pt, "2.5%    4.620202   3.521108   4.495329"),
  (1.80pt, 96.48pt, 10.87pt, "97.5%   4.900447   3.946966   4.867349"),
  (2.16pt, 108.00pt, 10.69pt, "[,,3]"),
  (32.76pt, 120.96pt, 10.88pt, "BehvEngmnt CognEngmnt EmotEngmnt"),
  (1.80pt, 132.48pt, 10.89pt, "2.5%    4.092707   2.835722   3.512692"),
  (1.80pt, 144.36pt, 10.85pt, "97.5%   4.369398   3.149737   3.908160"),
  (1.44pt, 169.20pt, 10.95pt, "Variances:"),
  (2.16pt, 180.00pt, 10.67pt, "[,,1]"),
  (32.76pt, 192.96pt, 10.88pt, "BehvEngmnt CognEngmnt EmotEngmnt"),
  (1.80pt, 204.48pt, 10.87pt, "2.5%   0.3925919  0.2235505  0.5453094"),
  (1.80pt, 216.36pt, 10.86pt, "97.5%  0.7894949  0.4924710  0.9944741"),
  (2.16pt, 228.24pt, 10.69pt, "[,,2]"),
  (32.76pt, 240.84pt, 10.88pt, "BehvEngmnt CognEngmnt EmotEngmnt"),
  (1.80pt, 252.36pt, 10.89pt, "2.5%  0.01602006  0.3225734 0.01935046"),
  (1.80pt, 264.60pt, 10.89pt, "97.5% 0.10643442  0.5867531 0.15708500"),
  (2.16pt, 276.12pt, 10.69pt, "[,,3]"),
  (32.76pt, 288.72pt, 10.88pt, "BehvEngmnt CognEngmnt EmotEngmnt"),
  (1.80pt, 300.60pt, 10.89pt, "2.5%   0.1571746  0.2842534  0.2288972"),
  (1.80pt, 312.48pt, 10.89pt, "97.5%  0.2816023  0.3952229  0.4188765"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（202.32×321.48pt）
  draw.rect((0, 0), (202.32, -321.48), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
