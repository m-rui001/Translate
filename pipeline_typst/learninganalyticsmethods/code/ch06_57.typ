// code/ch06_57.png：代码片段（手写矢量文本块，内容按原截屏逐行转录）
// 原图 899×444 px；页面按原图比例，字号与行距按原图测量换算。
#set page(width: 323.64pt, height: 159.84pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 9.63pt, fill: black)
#set par(leading: 0.55em, spacing: 0pt)
#pad(left: 1.80pt, top: 0.62pt, raw(block: true, lang: "r", "p1 <- ggplot(df, aes(x = Frequency.Total, y = Final_grade)) +\n  geom_point() + ylab(\"Final grade\") + xlab(\"Number of events\")\np2 <- ggplot(df, aes(x = AchievingGroup, y = Frequency.Total)) +\n  geom_boxplot() + xlab(\"Achieving group\") + ylab(\"Number of events\")\np3 <- ggplot(df, aes(x = AchievingGroup, y = Frequency.Total)) +\n  geom_boxplot() + xlab(\"Achieving group\") + ylab(\"Number of events\")"))
