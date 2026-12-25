// code/ch06_53.png：代码片段（手写矢量文本块，内容按原截屏逐行转录）
// 原图 892×158 px；页面按原图比例，字号与行距按原图测量换算。
#set page(width: 321.12pt, height: 56.88pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 10.27pt, fill: black)
#set par(leading: 0.64em, spacing: 0pt)
#pad(left: 1.80pt, top: 0.59pt, raw(block: true, lang: "r", "ggplot(events, aes(x = as.Date(timecreated), color = Action )) +\n  scale_fill_viridis_d() +\n  geom_line(stat = \"count\") +\n  xlab(\"Date\") +\n  ylab(\"Number of events\")"))
