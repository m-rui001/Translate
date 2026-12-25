// code/ch07_45.png：代码片段（手写矢量文本块，内容按原截屏逐行转录）
// 原图 844×544 px；页面按原图比例，字号与行距按原图测量换算。
#set page(width: 303.84pt, height: 195.84pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 9.61pt, fill: black)
#set par(leading: 0.63em, spacing: 0pt)
#pad(left: 1.80pt, top: 0.62pt, raw(block: true, lang: "r", "build_RF_regression_model <- function(dataset) {\n\n  n_features <- ncol(dataset)-1\n  default_mtry <- round(sqrt(n_features))\n  grid <- expand.grid(.mtry = (default_mtry-1):(default_mtry+1))\n\n  ctrl <- trainControl(method = \"CV\",\n                       number = 10)\n\n  rf <- train(x = dataset |> select(-Final_grade),\n              y = dataset$Final_grade,\n              method = \"rf\",\n              metric = \"RMSE\",\n              tuneGrid = grid,\n              trControl = ctrl)\n\n  rf$finalModel\n}"))
