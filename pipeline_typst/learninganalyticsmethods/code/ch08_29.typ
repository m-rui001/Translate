// code/ch08_29.png：代码片段（手写矢量文本块，内容按原截屏逐行转录）
// 原图 867×422 px；页面按原图比例，字号与行距按原图测量换算。
#set page(width: 312.12pt, height: 151.92pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 9.72pt, fill: black)
#set par(leading: 0.61em, spacing: 0pt)
#pad(left: 1.80pt, top: 0.61pt, raw(block: true, lang: "r", "for(k in 1:K) { # loop over k=1,...,K\n\n  # Run K-means using K-Means++ initialisation:\n  # use the current k value and do so ten times if k > 1\n  KMPP    <- replicate(ifelse(k > 1, 10, 1),\n              list(kmeans(sdf, iter.max=100,\n                          centers=kmeans_pp(sdf, K=k))))\n\n  # Extract and store the solution which minimises the TWCSS\n  KM[[k]] <- KMPP[[which.min(sapply(KMPP, \"[[\", \"tot.withins\"))]]\n\n  # Extract the TWCSS value for the current value of k\n  TWCSS[k] <- KM[[k]]$tot.withins\n}"))
