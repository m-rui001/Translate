// code/ch07_29.png：代码片段（手写矢量文本块，内容按原截屏逐行转录）
// 原图 759×273 px；页面按原图比例，字号与行距按原图测量换算。
#set page(width: 273.24pt, height: 98.28pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 7.77pt, fill: black)
#set par(leading: 0.80em, spacing: 0pt)
#pad(left: 1.80pt, top: 0.71pt, raw(block: true, lang: "r", "                    p = 0.8, list = FALSE)\n  train_ds <- ds[train_indices,]\n  test_ds <- ds[-train_indices,]\n\n  rf <- build_RF_course_success_model(train_ds)\n\n  eval_rf <- predict_all_course_success_prediction_measures(rf, test_ds)\n  models[[k]] <- rf\n  eval_measures[[k]] <- eval_rf\n}"))
