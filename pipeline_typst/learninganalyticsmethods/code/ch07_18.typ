// code/ch07_18.png：代码片段（手写矢量文本块，内容按原截屏逐行转录）
// 原图 876×125 px；页面按原图比例，字号与行距按原图测量换算。
#set page(width: 315.36pt, height: 45.00pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 8.74pt, fill: black)
#set par(leading: 0.94em, spacing: 0pt)
#pad(left: 1.80pt, top: 0.66pt, raw(block: true, lang: "r", "results |>\n  mutate(Course_outcome = ifelse(test = Final_grade > median(Final_grade),\n                                 yes = \"High\", no = \"Low\")) |>\n  mutate(Course_outcome = factor(Course_outcome)) -> results"))
