// code/ch07_11.png：代码片段（手写矢量文本块，内容按原截屏逐行转录）
// 原图 876×156 px；页面按原图比例，字号与行距按原图测量换算。
#set page(width: 315.36pt, height: 56.16pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 7.19pt, fill: black)
#set par(leading: 0.62em, spacing: 0pt)
#pad(left: 1.80pt, top: 0.73pt, raw(block: true, lang: "r", "topical_action <- c(\"General\", \"Applications\", \"Theory\", \"Ethics\", \"Feedback\", \"La_types\")\n\nevents |>\n  mutate(action = ifelse(test = Action %in% topical_action,\n                 yes = str_glue(\"Materials_{Action}\"),\n                 no = Action),\n      .keep = \"unused\") -> events"))
