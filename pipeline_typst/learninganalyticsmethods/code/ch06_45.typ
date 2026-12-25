// code/ch06_45.png：代码片段（手写矢量文本块，内容按原截屏逐行转录）
// 原图 890×130 px；页面按原图比例，字号与行距按原图测量换算。
#set page(width: 320.40pt, height: 46.80pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 8.12pt, fill: black)
#set par(leading: 0.68em, spacing: 0pt)
#pad(left: 1.80pt, top: 0.69pt, raw(block: true, lang: "r", "events |> filter(user == \"9d744e5bf\") |> ggplot(aes(x = as.Date(timecreated) )) +\n  geom_line(stat = \"count\", color = \"turquoise\", linewidth = 2)  +\n  geom_point(stat = \"count\",  color = \"purple\", size = 2, stroke = 1)  +\n  xlab (\"Date\")  +\n  ylab(\"Number of events\")"))
