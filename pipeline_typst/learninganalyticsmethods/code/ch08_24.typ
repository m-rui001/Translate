// code/ch08_24.png：代码片段（手写矢量文本块，内容按原截屏逐行转录）
// 原图 848×66 px；页面按原图比例，字号与行距按原图测量换算。
#set page(width: 305.28pt, height: 23.76pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 8.03pt, fill: black)
#set par(leading: 1.09em, spacing: 0pt)
#pad(left: 1.80pt, top: 0.69pt, raw(block: true, lang: "r", "KMPP <- replicate(10,\n                 list(kmeans(sdf, iter.max=100, centers=kmeans_pp(sdf, K=3))))"))
