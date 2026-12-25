// code/ch07_19.png：代码片段（手写矢量文本块，内容按原截屏逐行转录）
// 原图 688×100 px；页面按原图比例，字号与行距按原图测量换算。
#set page(width: 247.68pt, height: 36.00pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 10.78pt, fill: black)
#set par(leading: 0.64em, spacing: 0pt)
#pad(left: 1.80pt, top: 0.56pt, raw(block: true, lang: "r", "results |>\n  select(user, Final_grade, Course_outcome) |>\n  saveRDS(\"preprocessed_data/final_grades.RDS\")"))
