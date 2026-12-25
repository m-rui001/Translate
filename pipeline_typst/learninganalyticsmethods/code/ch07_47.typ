// code/ch07_47.png：代码片段（手写矢量文本块，内容按原截屏逐行转录）
// 原图 793×163 px；页面按原图比例，字号与行距按原图测量换算。
#set page(width: 285.48pt, height: 58.68pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 10.78pt, fill: black)
#set par(leading: 0.61em, spacing: 0pt)
#pad(left: 1.80pt, top: 0.56pt, raw(block: true, lang: "r", "regression_eval_df <- bind_rows(regression_eval)\nregression_eval_df |>\n  mutate(WEEK = 1:5) |>\n  mutate(across(R2:MAE, \\(x) round(x, digits = 4))) |>\n  select(WEEK, R2, RMSE, MAE)"))
