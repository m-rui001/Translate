// code/ch06_67.png：代码片段（手写矢量文本块，内容按原截屏逐行转录）
// 原图 850×266 px；页面按原图比例，字号与行距按原图测量换算。
#set page(width: 306.00pt, height: 95.76pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 10.82pt, fill: black)
#set par(leading: 0.61em, spacing: 0pt)
#pad(left: 1.80pt, top: 0.56pt, raw(block: true, lang: "r", "events |>\n  group_by(user, Action) |>\n  count() |>\n  group_by(Action) |>\n  summarize(Mean = mean(n), SD = sd(n)) |>\n  gt() |>\n  fmt_number(decimals = 2, columns = where(is.numeric)) |>\n  cols_align(align = \"left\", columns = 1)"))
