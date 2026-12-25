// ch05_45：R 代码/控制台输出（原书 code/ch05_45.png 截图的矢量文本重排）
// 原图 649×334 px；按原书显示宽度 233.6pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 233.6pt, height: 120.2pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.33pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.33pt)
#show raw: set par(leading: 3.39pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("summary(corrs)

# Correlation Matrix (pearson-method)

Parameter        | Final_grade | Grade.Theory
----------------------------------------------
Frequency.Total  |      0.51*** |      0.31***
Grade.Theory     |      0.45*** |

p-value adjustment method: Holm (1979)", lang: "r", block: true))
