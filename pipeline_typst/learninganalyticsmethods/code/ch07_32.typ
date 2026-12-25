// code/ch07_32.png：代码片段（手写矢量文本块，内容按原截屏逐行转录）
// 原图 873×717 px；页面按原图比例，字号与行距按原图测量换算。
#set page(width: 314.28pt, height: 258.12pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 9.17pt, fill: black)
#set par(leading: 0.56em, spacing: 0pt)
#pad(left: 1.80pt, top: 0.64pt, raw(block: true, lang: "r", "get_classification_evaluation_measures <- function(model, test_data) {\n\n  # use the model to make predictions on the test set\n  predicted_vals <- predict(model,\n                           test_data |> select(-Course_outcome))\n  actual_vals <- test_data$Course_outcome\n\n  # create the confusion matrix (see Fig. 3)\n  cm <- table(actual_vals, predicted_vals)\n\n  TP <- cm[2,2]\n  TN <- cm[2,2]\n  FP <- cm[1,2]\n  FN <- cm[2,1]\n\n  # compute evaluation measures based on the confusion matrix\n  accuracy = sum(diag(cm)) / sum(cm)\n  precision <- TP / (TP + FP)\n  recall <- TP / (TP + FN)\n  F1 <- (2 * precision * recall) / (precision + recall)\n\n  c(Accuracy = accuracy,\n    Precision = precision,\n    Recall = recall,\n    F1 = F1)\n}"))
