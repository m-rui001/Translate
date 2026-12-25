// code/ch07_22.png：控制台输出（手写矢量文本块，内容按原截屏逐行转录）
// 原图 858×246 px；页面按原图比例，字号与行距按原图测量换算。
#set page(width: 308.88pt, height: 88.56pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 5.56pt, fill: black)
#set par(leading: 1.83em, spacing: 0pt)
#pad(left: 1.80pt, top: 0.81pt, raw(block: true, "events |> pull(ts_diff) -> ts_diff\n\nts_diff_hours = as.numeric(ts_diff, units = 'hours')\n\nsummary(ts_diff_hours)\n\n   Min. 1st Qu.  Median    Mean 3rd Qu.    Max.    NA's\n0.00000 0.00028 0.00028 1.40238 0.01694 307.05028     130"))
