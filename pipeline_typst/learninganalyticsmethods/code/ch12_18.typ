// 原图：code/ch12_18.png（863×364px）代码/输出截图。
// 手写矢量代码块：逐行录入原图文本，按原图像素坐标（1px = 0.36pt）定位，不含位图。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 310.68pt, height: 131.04pt, margin: 0pt, fill: white)
#set text(font: "Courier New", size: 7pt)

// 逐行内容：(行左起点 pt, 行顶起点 pt, 字号 pt, 文本)
#let code-lines = (
  (1.72pt, 1.44pt, 10.87pt, "# Set seed for randomisation"),
  (2.10pt, 12.60pt, 10.95pt, "set.seed(1)"),
  (1.73pt, 37.44pt, 10.84pt, "# Build and estimate a HMM with four states"),
  (1.73pt, 48.60pt, 11.41pt, "hidden_markov_model_3 <- build_hmm(roles_seq, n_states = 4)"),
  (1.73pt, 72.72pt, 10.86pt, "fit_hmm_3 <- fit_model(hidden_markov_model_3,"),
  (12.53pt, 84.60pt, 10.86pt, "control_em = list(restart = list(times = 100))"),
  (2.45pt, 96.84pt, 11.27pt, ")"),
  (1.73pt, 120.60pt, 10.88pt, "fit_hmm_3$em_results$best_opt_restart"),
)

#context canvas(length: 1pt, {
  // 白色满幅底板固定包围盒（310.68×131.04pt）
  draw.rect((0, 0), (310.68, -131.04), fill: white, stroke: none)
  for (x, y, f, ln) in code-lines {
    draw.content((x, -y), anchor: "north-west", padding: 0pt,
      text(font: "Courier New", size: f, fill: rgb("#003a4f"), raw(ln)))
  }
})
