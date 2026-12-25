// code/ch07_25.png：代码片段（手写矢量文本块，内容按原截屏逐行转录）
// 原图 898×112 px；页面按原图比例，字号与行距按原图测量换算。
#set page(width: 323.28pt, height: 40.32pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 9.21pt, fill: black)
#set par(leading: 0.61em, spacing: 0pt)
#pad(left: 1.80pt, top: 0.64pt, raw(block: true, lang: "r", "events_with_sessions |>\n  group_by(session_id) |>\n  mutate(session_len = as.numeric(max(ts) - min(ts), units = \"secs\")) |>\n  ungroup() -> events_with_sessions"))
