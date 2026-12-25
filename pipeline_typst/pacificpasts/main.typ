#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *

#show: book

// ---------------- 封面 / 扉页 / 版权 / 目录 / 插图目录 ----------------
#cover-page()
#title-page()
#copyright-page()
#toc-page()
#set page(numbering: "i")
#figs-page()

// ---------------- 前置部分（罗马页码） ----------------
#set page(numbering: "i")
#include "chapters/front.typ"

// ---------------- 正文（阿拉伯页码） ----------------
#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/ch01.typ"

#part([第一部分　早期欧洲对太平洋的探索（16 世纪至 1870 年代）], en: [Part 1: Early European exploration in the Pacific, 1500s – 1870s])
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"

#part([第二部分　最早的考古发掘（1870 年代至 1910 年代）], en: [Part 2: The first archaeological excavations, 1870s – 1910s])
#include "chapters/ch08.typ"
#include "chapters/ch09.typ"
#include "chapters/ch10.typ"
#include "chapters/ch11.typ"
#include "chapters/ch12.typ"
#include "chapters/ch13.typ"
#include "chapters/ch14.typ"
#include "chapters/ch15.typ"
#include "chapters/ch16.typ"
#include "chapters/ch17.typ"
#include "chapters/ch18.typ"

#part([第三部分　人类学与考古学的蓬勃发展（1918–45）], en: [Part 3: The burgeoning field of anthropology and archaeology, 1918–45])
#include "chapters/ch19.typ"
#include "chapters/ch20.typ"
#include "chapters/ch21.typ"
#include "chapters/ch22.typ"
#include "chapters/ch23.typ"
#include "chapters/ch24.typ"
#include "chapters/ch25.typ"

#part([第四部分　太平洋考古学的职业化（1945 年至今）], en: [Part 4: Archaeology as a profession in the Pacific, 1945–present])
#include "chapters/ch26.typ"
#include "chapters/ch27.typ"
#include "chapters/ch28.typ"
#include "chapters/ch29.typ"
#include "chapters/ch30.typ"
#include "chapters/ch31.typ"
#include "chapters/ch32.typ"
#include "chapters/ch33.typ"
#include "chapters/ch34.typ"
#include "chapters/ch35.typ"
#include "chapters/ch36.typ"

#include "chapters/appendix.typ"
#include "chapters/index.typ"
