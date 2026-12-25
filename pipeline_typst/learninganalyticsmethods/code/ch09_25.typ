// 原图：code/ch09_25.png（724×379px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 260.64pt, height: 136.44pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.44pt, 1.26pt, 10.85pt, "5 2       CognEngmnt  3.70  0.162  3.52  3.95"),
  (1.44pt, 13.14pt, 10.85pt, "6 2       EmotEngmnt  4.73  0.162  4.50  4.87"),
  (1.44pt, 25.02pt, 10.89pt, "7 3       BehvEngmnt  4.26  0.548  4.09  4.37"),
  (1.44pt, 37.26pt, 10.85pt, "8 3       CognEngmnt  3.02  0.548  2.84  3.15"),
  (1.44pt, 49.14pt, 10.83pt, "9 3       EmotEngmnt  3.74  0.548  3.51  3.91"),
  (2.16pt, 73.26pt, 9.24pt, "ggplot(means, aes(x = Variable, y = Mean, group = Profile,"),
  (82.44pt, 83.70pt, 9.24pt, "shape = Profile, color = Profile)) +"),
  (11.16pt, 93.42pt, 9.22pt, "geom_point(aes(size = MixPro)) +"),
  (11.16pt, 103.50pt, 9.23pt, "geom_line(linewidth = 0.5) +"),
  (11.16pt, 113.22pt, 9.24pt, "geom_errorbar(aes(ymin = lower, ymax = upper),"),
  (73.44pt, 123.66pt, 9.23pt, "linewidth = 0.5, width = 0.1) +"),
  (11.16pt, 133.38pt, 9.31pt, "labs(x = NULL, y = \"Latent profiles means\") +"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（260.64×136.44pt）
  draw.rect((0, 0), (260.64, -136.44), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
