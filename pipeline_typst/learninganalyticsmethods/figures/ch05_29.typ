// ch05_29：R 代码/控制台输出（原书 code/ch05_29.png 截图的矢量文本重排）
// 原图 730×117 px；按原书显示宽度 262.8pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 262.8pt, height: 42.1pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.17pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.17pt)
#show raw: set par(leading: 3.61pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("ttest_paired <- t.test(
  Frequency.Total ~ AchievingGroup, data = all_combined, paired = TRUE
)
ttest_paired", lang: "r", block: true))
