// code/ch08_35.png：代码片段（手写矢量文本块，内容按原截屏逐行转录）
// 原图 819×261 px；页面按原图比例，字号与行距按原图测量换算。
#set page(width: 294.84pt, height: 93.96pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 10.60pt, fill: black)
#set par(leading: 0.62em, spacing: 0pt)
#pad(left: 1.80pt, top: 0.57pt, raw(block: true, lang: "r", "K <- 10\nWCTD_euclidean <- numeric(K)\npam_euclidean <- list()\nfor(k in 1:K) {\n  pam_euclidean[[k]] <- pam(dist_euclidean, k=k,\n                            variant=\"faster\", nstart=50)\n  WCTD_euclidean[k] <- pam_euclidean[[k]]$objective[2]\n}"))
