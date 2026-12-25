// code/ch06_54.png：代码片段（手写矢量文本块，内容按原截屏逐行转录）
// 原图 891×154 px；页面按原图比例，字号与行距按原图测量换算。
#set page(width: 320.76pt, height: 55.44pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 9.97pt, fill: black)
#set par(leading: 0.64em, spacing: 0pt)
#pad(left: 1.80pt, top: 0.60pt, raw(block: true, lang: "r", "ggplot(events, aes(x = as.Date(timecreated))) +\n  geom_area(stat = \"count\", fill = \"turquoise\", color = \"black\") +\n  facet_wrap(\"Action\") +\n  xlab(\"Date\") +\n  ylab(\"Number of events\")"))
