// code/ch06_64.png：代码片段（手写矢量文本块，内容按原截屏逐行转录）
// 原图 571×163 px；页面按原图比例，字号与行距按原图测量换算。
#set page(width: 205.56pt, height: 58.68pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 10.71pt, fill: black)
#set par(leading: 0.62em, spacing: 0pt)
#pad(left: 1.80pt, top: 0.57pt, raw(block: true, lang: "r", "events |>\n  group_by(user, Action) |>\n  count() |>\n  group_by(Action) |>\n  summarize(Mean = mean(n), SD = sd(n))"))
