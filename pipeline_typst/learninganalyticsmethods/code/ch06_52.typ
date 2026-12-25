// code/ch06_52.png：代码片段（手写矢量文本块，内容按原截屏逐行转录）
// 原图 896×179 px；页面按原图比例，字号与行距按原图测量换算。
#set page(width: 322.56pt, height: 64.44pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 9.57pt, fill: black)
#set par(leading: 0.65em, spacing: 0pt)
#pad(left: 1.80pt, top: 0.62pt, raw(block: true, lang: "r", "ggplot(df, aes(x = Frequency.Total, y = Final_grade,\n               fill = AchievingGroup, size = Frequency.Group_work)) +\n  geom_point(color = \"black\", pch = 21) +\n  scale_size_continuous(range = c(1, 7)) +\n  ylab(\"Final grade\") + xlab(\"Number of events\") +\n  labs(size = \"Group work\", fill = \"Achievement\")"))
