// code/ch07_46.png：代码片段（手写矢量文本块，内容按原截屏逐行转录）
// 原图 902×577 px；页面按原图比例，字号与行距按原图测量换算。
#set page(width: 324.72pt, height: 207.72pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 8.58pt, fill: black)
#set par(leading: 0.65em, spacing: 0pt)
#pad(left: 1.80pt, top: 0.67pt, raw(block: true, lang: "r", "get_regression_evaluation_measures <- function(model, train_ds, test_data) {\n\n  predicted_vals <- predict(model,\n                            test_data |> select(-Final_grade))\n  actual_vals <- test_data$Final_grade\n\n  # R2 = 1 - RSS/TSS\n  # RSS - Residual Sum of Squares\n  RSS <- sum((predicted_vals - actual_vals)^2)\n  # TSS - Total Sum of Squares\n  TSS <- sum((median(train_ds$Final_grade) - actual_vals)^2)\n  R2 <- 1 - RSS/TSS\n\n  # RMSE = sqrt(RSS/N)\n  RMSE <- sqrt(RSS/nrow(test_ds))\n\n  # MAE = avg(abs(predicted - actual))\n  MAE <- mean(abs(predicted_vals - actual_vals))\n\n  c(R2 = R2, RMSE = RMSE, MAE = MAE)\n}"))
