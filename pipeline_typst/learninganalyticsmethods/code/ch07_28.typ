// code/ch07_28.png：代码片段（手写矢量文本块，内容按原截屏逐行转录）
// 原图 877×246 px；页面按原图比例，字号与行距按原图测量换算。
#set page(width: 315.72pt, height: 88.56pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 8.75pt, fill: black)
#set par(leading: 0.63em, spacing: 0pt)
#pad(left: 1.80pt, top: 0.66pt, raw(block: true, lang: "r", "models <- list()\neval_measures <- list()\n\nfor(k in 1:5) {\n\n  ds <- create_dataset_for_course_success_prediction(events_with_sessions,\n                                                     k, results)\n  set.seed(2023)\n  train_indices <- createDataPartition(ds$Course_outcome,"))
