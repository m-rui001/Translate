// 原图：code/ch09_16.png（822×778px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 295.92pt, height: 280.08pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (2.52pt, 1.26pt, 10.83pt, "# add mixing probabilities corresponding to profiles"),
  (2.16pt, 12.42pt, 10.91pt, "means <- means |>"),
  (13.32pt, 24.30pt, 10.85pt, "add_column(MixPro = mod$parameters$pro[means$Profile])"),
  (2.16pt, 37.44pt, 11.16pt, "means"),
  (1.80pt, 56.70pt, 10.80pt, "# A tibble: 9 x 4"),
  (11.88pt, 68.94pt, 10.88pt, "Profile Variable    Mean MixPro"),
  (12.24pt, 80.82pt, 10.84pt, "<fct>   <fct>      <dbl>  <dbl>"),
  (2.52pt, 92.70pt, 10.85pt, "1 1       BehvEngmnt  3.70  0.290"),
  (1.80pt, 104.58pt, 10.89pt, "2 1       CognEngmnt  2.29  0.290"),
  (1.80pt, 116.46pt, 10.89pt, "3 1       EmotEngmnt  2.74  0.290"),
  (1.80pt, 128.70pt, 10.86pt, "4 2       BehvEngmnt  4.71  0.162"),
  (1.80pt, 140.58pt, 10.89pt, "5 2       CognEngmnt  3.70  0.162"),
  (1.80pt, 152.46pt, 10.89pt, "6 2       EmotEngmnt  4.73  0.162"),
  (1.80pt, 164.70pt, 10.88pt, "7 3       BehvEngmnt  4.26  0.548"),
  (1.80pt, 176.58pt, 10.89pt, "8 3       CognEngmnt  3.02  0.548"),
  (1.80pt, 188.46pt, 10.89pt, "9 3       EmotEngmnt  3.74  0.548"),
  (2.52pt, 211.86pt, 9.23pt, "# plot the means of the latent profiles"),
  (2.52pt, 221.22pt, 9.27pt, "ggplot(means, aes(x = Variable, y = Mean,"),
  (82.44pt, 231.66pt, 9.28pt, "group = Profile,"),
  (82.80pt, 241.74pt, 9.28pt, "shape = Profile,"),
  (82.80pt, 251.10pt, 9.27pt, "color = Profile)) +"),
  (11.52pt, 260.82pt, 9.22pt, "geom_point(aes(size = MixPro)) +"),
  (11.52pt, 271.26pt, 9.23pt, "geom_line(linewidth = 0.5) +"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（295.92×280.08pt）
  draw.rect((0, 0), (295.92, -280.08), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
