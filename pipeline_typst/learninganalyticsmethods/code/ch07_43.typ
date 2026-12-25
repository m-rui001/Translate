// code/ch07_43.png：代码片段（手写矢量文本块，内容按原截屏逐行转录）
// 原图 778×154 px；页面按原图比例，字号与行距按原图测量换算。
#set page(width: 280.08pt, height: 55.44pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 8.32pt, fill: black)
#set par(leading: 0.63em, spacing: 0pt)
#pad(left: 1.80pt, top: 0.68pt, raw(block: true, lang: "r", "rf <- build_RF_regression_model(train_ds)\neval_rf <- get_regression_evaluation_measures(rf, train_ds, test_ds)\n\n  regression_models[[k]] <- rf\n  regression_eval[[k]] <- eval_rf\n}"))
