// 原图：figures/ch18_24.png（930×649px）。R 控制台代码与 Welch 双样本 t 检验输出（ONA 差异检验）。
// 两个灰色代码块分别调用 t.test()，下方为 “##” 注释形式的检验结果；逐行以等宽字体重排。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_vec.typ": *

#let W = 930
#let H = 649
#let u = 14.0 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 14cm, height: 14 * 649 / 930 * 1cm, margin: 0pt, fill: white)

#let MONO = "Consolas"
#let INK = rgb("#1a1a1a")
#let fpx = 15.0 * 14.0 / W * 28.35 * 1pt
// 代码块背景
#context canvas({
  BG(P, W, H)
  draw.rect(P(0, 85), P(W, 0), fill: rgb("#f0f0f0"), stroke: none)
  draw.rect(P(0, 440), P(W, 393), fill: rgb("#f0f0f0"), stroke: none)
  let lines = (
    "#parametric tests",
    "t_test_d1 = t.test(ona_first_points_d1, ona_second_points_d1)",
    "t_test_d1",
    "",
    "##",
    "##  Welch Two Sample t-test",
    "##",
    "## data:   ona_first_points_d1 and ona_second_points_d1",
    "## t = -3.7729, df = 41.001, p-value = 0.0005111",
    "## alternative hypothesis: true difference in means is not equal to 0",
    "## 95 percent confidence interval:",
    "##  -0.18227713 -0.05517572",
    "## sample estimates:",
    "##    mean of x    mean of y",
    "## -0.05441628    0.06431015",
    "",
    "t_test_d2 = t.test(ona_first_points_d2, ona_second_points_d2)",
    "t_test_d2",
    "",
    "##",
    "##  Welch Two Sample t-test",
    "##",
    "## data:   ona_first_points_d2 and ona_second_points_d2",
    "## t = -6.9301e-16, df = 45.45, p-value = 1",
    "## alternative hypothesis: true difference in means is not equal to 0",
    "## 95 percent confidence interval:",
  )
  for (i, ln) in lines.enumerate() {
    let y = 12 + i * 24.2
    if ln != "" {
      let is-comment = ln.starts-with("#")
      let col = if i == 0 { rgb("#b06a1a") } else if is-comment { rgb("#3a3a3a") } else { INK }
      draw.content(P(8, y), text(font: MONO, size: fpx, fill: col)[#ln], anchor: "west", padding: 0pt)
    }
  }
})
