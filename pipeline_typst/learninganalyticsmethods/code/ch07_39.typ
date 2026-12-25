// code/ch07_39.png：代码片段（手写矢量文本块，内容按原截屏逐行转录）
// 原图 891×55 px；页面按原图比例，字号与行距按原图测量换算。
#set page(width: 320.76pt, height: 19.80pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 8.78pt, fill: black)
#set par(leading: 0.73em, spacing: 0pt)
#pad(left: 1.80pt, top: 0.66pt, raw(block: true, lang: "r", "train_ds |> select(-c(session_cnt, Course_view_cnt,\n                      active_days_cnt, entropy_daily_cnts)) -> train_ds_sub"))
