// code/ch07_30.png：代码片段（手写矢量文本块，内容按原截屏逐行转录）
// 原图 858×219 px；页面按原图比例，字号与行距按原图测量换算。
#set page(width: 308.88pt, height: 78.84pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 8.78pt, fill: black)
#set par(leading: 0.63em, spacing: 0pt)
#pad(left: 1.80pt, top: 0.66pt, raw(block: true, lang: "r", "create_dataset_for_course_success_prediction <- function(events_data,\n                                                         current_week,\n                                                         grades) {\n  features <- create_event_based_features(events_data, current_week)\n  grades |>\n    select(user, Course_outcome) |>\n    inner_join(features, by = \"user\")\n}"))
