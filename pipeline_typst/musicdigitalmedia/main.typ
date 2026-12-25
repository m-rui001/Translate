#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *
#import "figures.typ": *

#show: book

// ---------------- 封面 / 扉页 / 版权 ----------------
#cover-page()
#title-page()
#copyright-page()

// ---------------- 目录（罗马页码） ----------------
#toc-page()

// ---------------- 正文（阿拉伯页码） ----------------
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/00_front.typ"
#include "chapters/01_intro.typ"
#include "chapters/02_ch2.typ"
#include "chapters/03_ch3.typ"
#include "chapters/04_ch4.typ"
#include "chapters/05_ch5.typ"
#include "chapters/06_ch6.typ"
#include "chapters/07_ch7.typ"
#include "chapters/08_ch8.typ"
#include "chapters/09_ch9.typ"
#include "chapters/10_ch10.typ"
#include "chapters/11_index.typ"
