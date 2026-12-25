#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *
#import "refs.typ": refs-data

#show: book

// ---------------- 封面、扉页、版权页、丛书简介 ----------------
#include "chapters/00_cover.typ"
#include "chapters/01_front.typ"

// ---------------- 前置部分（罗马页码） ----------------
#set page(numbering: "i", header: none)
#counter(page).update(1)
#include "chapters/02_toc.typ"
#include "chapters/03_ack.typ"
#include "chapters/04_abbr.typ"

// ---------------- 正文（阿拉伯页码） ----------------
#pagebreak()
#set page(numbering: "1", header: runhead)
#counter(page).update(1)
#include "chapters/05_ch1.typ"
#include "chapters/06_ch2.typ"
#include "chapters/07_ch3.typ"
#include "chapters/08_ch4.typ"
#include "chapters/09_ch5.typ"
#include "chapters/10_ch6.typ"
#include "chapters/11_index.typ"
