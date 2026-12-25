// 原图：code/ch15_02.png（821×97px）；重排为三行等宽代码，保证 URL 行不溢出。
#set page(width: 330pt, height: auto, margin: 2pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 8pt)
#show raw: set text(size: 8pt, font: "DejaVu Sans Mono")

#raw(block: true, lang: "r", "URL<-
  \"https://github.com/lamethods/data/raw/main/8_examples/\"
SNA_example1 <- import(paste0(URL, \"SNA_example1.xlsx\"))")
