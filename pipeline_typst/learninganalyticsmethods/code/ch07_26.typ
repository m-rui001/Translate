// code/ch07_26.png：代码片段（手写矢量文本块，内容按原截屏逐行转录）
// 原图 888×53 px；页面按原图比例，字号与行距按原图测量换算。
#set page(width: 319.68pt, height: 19.08pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 7.11pt, fill: black)
#set par(leading: 0.30em, spacing: 0pt)
#pad(left: 1.80pt, top: 0.74pt, raw(block: true, lang: "r", "events_with_sessions |>\n  select(user, session_id, id, ts, date, week, action) |>\n  mutate(...) -> events_with_sessions"))
