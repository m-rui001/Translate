// ch05_02：R 代码/控制台输出（原书 code/ch05_02.png 截图的矢量文本重排）
// 原图 800×269 px；按原书显示宽度 288.0pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 288.0pt, height: 96.8pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.15pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 6.15pt)
#show raw: set par(leading: 4.28pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("library(\"rio\")
library(\"dplyr\")
library(\"tidyr\")
url <- \"https://github.com/lamethods/data/raw/main/1_moodleLAcourse/\"
events <- import(paste0(url, \"Events.xlsx\"), setclass = \"tibble\")
demographics <- import(paste0(url, \"Demographics.xlsx\"), setclass = \"tibble\")
results <- import(paste0(url, \"Results.xlsx\"), setclass = \"tibble\") |>
  mutate(
    AchievingGroup = factor(", lang: "r", block: true))
