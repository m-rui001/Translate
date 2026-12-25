// code/ch07_13.png：代码片段（手写矢量文本块，内容按原截屏逐行转录）
// 原图 896×296 px；页面按原图比例，字号与行距按原图测量换算。
#set page(width: 322.56pt, height: 106.56pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 10.71pt, fill: black)
#set par(leading: 0.61em, spacing: 0pt)
#pad(left: 1.80pt, top: 0.57pt, raw(block: true, lang: "r", "# Keep only the variables to be used for further analysis and\n# Rename some of the remaining ones to keep naming consistent\nevents |>\n  select(user, timecreated, course_week, action) |>\n  rename(week = course_week, ts = timecreated) -> events\n\n# Save the prepared data in the R native format\ndir.create(\"preprocessed_data\")\nsaveRDS(events, \"preprocessed_data/events.RDS\")"))
