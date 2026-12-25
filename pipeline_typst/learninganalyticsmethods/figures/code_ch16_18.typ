// 原图：code/ch16_18.png（932×131px）。正文段落（非代码）截图重绘为矢量文本：
// 衬线字体，逐行按原图断行与像素位置摆放；其中 “vis.js” 为斜体。
#set page(width: 335.52pt, height: 47.16pt, margin: 0pt, fill: white)
#set text(font: "Times New Roman", size: 9.8pt, fill: black)

#place(top + left, dx: 1.44pt, dy: 1.08pt)[
  visNetwork is an R package for network visualization that uses the #emph[vis.js] javascript
]
#place(top + left, dx: 1.44pt, dy: 12.96pt)[
  library. It is based on htmlwidgets, and therefore it is compatible with Shiny, R
]
#place(top + left, dx: 1.44pt, dy: 24.84pt)[
  Markdown documents, and RStudio viewer. To access its functions, we must first
]
#place(top + left, dx: 1.44pt, dy: 36.72pt)[
  load the visNetwork package:
]
