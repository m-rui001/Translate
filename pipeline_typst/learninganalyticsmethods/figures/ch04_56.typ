// ch04_56：R 代码/控制台输出（原书 code/ch04_56.png 截图的矢量文本重排）
// 原图 762×296 px；按原书显示宽度 274.3pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 274.3pt, height: 106.6pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.67pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.67pt)
#show raw: set par(leading: 2.84pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("results <- results |>
  mutate(
    AchievingGroup = factor(
      case_when(
        ntile(Final_grade, 2) == 1 ~ \"Low achiever\",
        ntile(Final_grade, 2) == 2 ~ \"High achiever\"
      )
    )
  )", lang: "r", block: true))
