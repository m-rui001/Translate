// ch05_26：R 代码/控制台输出（原书 code/ch05_26.png 截图的矢量文本重排）
// 原图 768×54 px；按原书显示宽度 276.5pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 276.5pt, height: 19.4pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.14pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.14pt)
#show raw: set par(leading: 2.08pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("ttest_two <- t.test(Frequency.Total ~ AchievingGroup, data = all_combined)
ttest_two", lang: "r", block: true))
