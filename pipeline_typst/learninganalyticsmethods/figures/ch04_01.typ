// ch04_01：R 代码/控制台输出（原书 code/ch04_01.png 截图的矢量文本重排）
// 原图 871×91 px；按原书显示宽度 313.6pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 313.6pt, height: 32.8pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 7.82pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 7.82pt)
#show raw: set par(leading: 2.10pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("library(\"readr\")
url <- \"https://github.com/lamethods/data/raw/main/2_moodleEdify/\"
lms <- read_csv(paste0(url, \"Final%20Dataset.csv\"))", lang: "r", block: true))
