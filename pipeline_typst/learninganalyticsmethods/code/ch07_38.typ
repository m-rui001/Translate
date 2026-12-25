// code/ch07_38.png：代码片段（手写矢量文本块，内容按原截屏逐行转录）
// 原图 876×219 px；页面按原图比例，字号与行距按原图测量换算。
#set page(width: 315.36pt, height: 78.84pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 8.74pt, fill: black)
#set par(leading: 0.68em, spacing: 0pt)
#pad(left: 1.80pt, top: 0.66pt, raw(block: true, lang: "r", "# examine correlations among the variables: for a linear regression model,\n# they must not be highly mutually correlated\ncorrplot(train_ds |> select(-Final_grade) |> cor(),\n         method = \"number\", type = \"lower\",\n         diag = FALSE, order = 'hclust',\n         tl.cex = 0.75, tl.col = 'black', tl.srt = 30, number.cex = 0.65)"))
