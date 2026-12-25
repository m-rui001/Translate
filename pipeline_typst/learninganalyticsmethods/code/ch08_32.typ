// code/ch08_32.png：代码片段（手写矢量文本块，内容按原截屏逐行转录）
// 原图 893×138 px；页面按原图比例，字号与行距按原图测量换算。
#set page(width: 321.48pt, height: 49.68pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 9.55pt, fill: black)
#set par(leading: 0.53em, spacing: 0pt)
#pad(left: 1.80pt, top: 0.62pt, raw(block: true, lang: "r", "rescaled_centroids <- t(apply(KM[[K]]$centers, 1, function(r) {\n                            r * attr(sdf, \"scaled:scale\") + attr(sdf,\n                            \"scaled:center\")\n                            } ))\nround(rescaled_centroids, 4)"))
