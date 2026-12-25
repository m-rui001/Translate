// ch04_70：R 代码/控制台输出（原书 code/ch04_70.png 截图的矢量文本重排）
// 原图 602×477 px；按原书显示宽度 216.7pt 设定等比例页面，使用 Typst 原生语法高亮（纯输出用纯文本）。
#set page(width: 216.7pt, height: 171.7pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.66pt, fill: rgb("#101010"), lang: "en")
#show raw: set text(font: ("DejaVu Sans Mono", "Consolas"), size: 8.66pt)
#show raw: set par(leading: 3.39pt, first-line-indent: 0pt, justify: false)
#place(top + left, dx: 1.50pt, dy: 1.50pt, raw("library(\"mice\")
set.seed(44)
events_types <- events_types |>
  rename(
    \"Ethics\" = \"Frequency.Ethics\",
    \"Social\" = \"Frequency.Social\",
    \"Practicals\" = \"Frequency.Practicals\"
  )
ampule_list <- events_types |>
  ungroup(user) |>
  select(Ethics:Practicals)|>
  as.data.frame() |>
  ampute(prop = 0.3)
events_types_mis <- ampule_list$amp |>", lang: "r", block: true))
