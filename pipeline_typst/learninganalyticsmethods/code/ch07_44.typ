// code/ch07_44.png：代码片段（手写矢量文本块，内容按原截屏逐行转录）
// 原图 873×133 px；页面按原图比例，字号与行距按原图测量换算。
#set page(width: 314.28pt, height: 47.88pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 7.62pt, fill: black)
#set par(leading: 0.53em, spacing: 0pt)
#pad(left: 1.80pt, top: 0.71pt, raw(block: true, lang: "r", "create_dataset_for_grade_prediction <- function(events_data, current_week, grades) {\n  features <- create_event_based_features(events_data, current_week)\n  grades |>\n    select(user, Final_grade) |>\n    inner_join(features, by = \"user\")\n}"))
