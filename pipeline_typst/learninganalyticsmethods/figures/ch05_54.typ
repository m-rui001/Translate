// ch05_54：R 代码/控制台输出（原书 code/ch05_54.png 截图的矢量文本重排）
// 原图 840×171 px；按原书显示宽度 302.4pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 302.4pt, height: 61.6pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.14pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.14pt)
#show raw: set par(leading: 2.22pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("Call:
glm(formula = I(AchievingGroup == \"High achiever\") ~ Frequency.Applications +
    Frequency.Assignment + Frequency.La_types, family = binomial(link = \"logit\"),
    data = all_combined)


Coefficients:", lang: "r", block: true))
