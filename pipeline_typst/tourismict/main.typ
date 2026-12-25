#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *
#import "figures.typ": *

#show: book

// ---------------- 封面 / 扉页 / 版权 ----------------
#cover-page()
#title-page()
#copyright-page()

// ---------------- 前置部分（罗马页码） ----------------
#set page(numbering: "i", number-align: center)
#counter(page).update(1)
#include "chapters/front.typ"
#toc-page()

// ---------------- 正文（阿拉伯页码） ----------------
#set page(numbering: "1", number-align: center)
#counter(page).update(1)
#include "chapters/body.typ"
#include "chapters/authorindex.typ"
