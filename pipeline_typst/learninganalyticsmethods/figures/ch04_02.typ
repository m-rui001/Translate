// ch04_02：R 代码/控制台输出（原书 code/ch04_02.png 截图的矢量文本重排）
// 原图 769×128 px；按原书显示宽度 276.8pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 276.8pt, height: 46.1pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 5.91pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 5.91pt)
#show raw: set par(leading: 2.71pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("library(\"rio\")
url <- \"https://github.com/lamethods/data/raw/main/1_moodleLAcourse/\"
events <- import(paste0(url, \"Events.xlsx\"), setclass = \"tibble\")
results <- import(paste0(url, \"Results.xlsx\"), setclass = \"tibble\")
demographics <- import(paste0(url, \"Demographics.xlsx\"), setclass = \"tibble\")", lang: "r", block: true))
