// ch05_44：R 代码/控制台输出（原书 code/ch05_44.png 截图的矢量文本重排）
// 原图 882×491 px；按原书显示宽度 317.5pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 317.5pt, height: 176.7pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 7.16pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 7.16pt)
#show raw: set par(leading: 3.70pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("corrs <- correlation(
  all_combined,
  select = c(\"Frequency.Total\", \"Grade.Theory\", \"Final_grade\")
)
corrs

# Correlation Matrix (pearson-method)

Parameter1    |   Parameter2 |    r |     95% CI | t(128) |         p
-------------------------------------------------------------------
Frequency.Total | Grade.Theory | 0.31 | [0.15, 0.46] |   3.75 | < .001***
Frequency.Total |  Final_grade | 0.51 | [0.37, 0.63] |   6.76 | < .001***
Grade.Theory    |  Final_grade | 0.45 | [0.30, 0.58] |   5.69 | < .001***

p-value adjustment method: Holm (1979)
Observations: 130", lang: "r", block: true))
