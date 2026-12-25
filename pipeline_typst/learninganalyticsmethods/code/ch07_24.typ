// code/ch07_24.png：代码片段（手写矢量文本块，内容按原截屏逐行转录）
// 原图 879×220 px；页面按原图比例，字号与行距按原图测量换算。
#set page(width: 316.44pt, height: 79.20pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 8.77pt, fill: black)
#set par(leading: 0.68em, spacing: 0pt)
#pad(left: 1.80pt, top: 0.66pt, raw(block: true, lang: "r", "events |>\n  arrange(user, ts) |>\n  mutate(new_session = (is.na(ts_diff_hours)) | (ts_diff_hours >= 1.5)) |>\n  mutate(session_nr = cumsum(new_session))|>\n  mutate(session_id = paste0(user,\"_\", \"session_\",session_nr)) |>\n  ungroup() -> events_with_sessions"))
