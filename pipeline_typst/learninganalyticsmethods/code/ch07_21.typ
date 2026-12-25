// code/ch07_21.png：代码片段（手写矢量文本块，内容按原截屏逐行转录）
// 原图 516×166 px；页面按原图比例，字号与行距按原图测量换算。
#set page(width: 185.76pt, height: 59.76pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 10.80pt, fill: black)
#set par(leading: 0.61em, spacing: 0pt)
#pad(left: 1.80pt, top: 0.56pt, raw(block: true, lang: "r", "events |>\n  group_by(user) |>\n  arrange(ts) |>\n  mutate(ts_diff = ts - lag(ts)) |>\n  ungroup() -> events"))
