// code/ch06_47.png：代码片段（手写矢量文本块，内容按原截屏逐行转录）
// 原图 851×233 px；页面按原图比例，字号与行距按原图测量换算。
#set page(width: 306.36pt, height: 83.88pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 10.83pt, fill: black)
#set par(leading: 0.61em, spacing: 0pt)
#pad(left: 1.80pt, top: 0.56pt, raw(block: true, lang: "r", "ggplot(df, aes(x = AchievingGroup, y = Frequency.Total)) +\n  geom_jitter() +\n  xlab(\"Achieving group\") +\n  ylab(\"Number of events\") +\n  theme(legend.position = \"bottom\",\n        legend.text = element_text(size = 7),\n        legend.title = element_blank())"))
