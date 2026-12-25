// code/ch07_33.png：代码片段（手写矢量文本块，内容按原截屏逐行转录）
// 原图 865×166 px；页面按原图比例，字号与行距按原图测量换算。
#set page(width: 311.40pt, height: 59.76pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 10.83pt, fill: black)
#set par(leading: 0.61em, spacing: 0pt)
#pad(left: 1.80pt, top: 0.56pt, raw(block: true, lang: "r", "eval_df <- bind_rows(eval_measures)\neval_df |>\n  mutate(week = 1:5) |>\n  mutate(across(Accuracy:F1, \\(x) round(x, digits = 4))) |>\n  select(week, Accuracy:F1)"))
