// code/ch07_37.png：代码片段（手写矢量文本块，内容按原截屏逐行转录）
// 原图 888×136 px；页面按原图比例，字号与行距按原图测量换算。
#set page(width: 319.68pt, height: 48.96pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 8.59pt, fill: black)
#set par(leading: 0.68em, spacing: 0pt)
#pad(left: 1.80pt, top: 0.67pt, raw(block: true, lang: "r", "ds <- create_dataset_for_grade_prediction(events_with_sessions, 1, results)\n\nset.seed(2023)\ntrain_indices <- createDataPartition(ds$Final_grade, p = 0.8, list = FALSE)\ntrain_ds <- ds[train_indices,] |> select(-user)"))
