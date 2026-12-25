#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *
#import "cover_b2.typ": b2cover-page
#show: book

// ===== 封面 =====
#b2cover-page()

// ===== 前置页（罗马页码） =====
#set page(paper: "a4", margin: (top: 2.3cm, bottom: 2.3cm, x: 2.2cm), numbering: "i")
#counter(page).update(1)

#include "chapters/00_front.typ"

// ===== 正文（阿拉伯页码，从 1 起） =====
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/01_intro.typ"
#include "chapters/02_ch1.typ"
#include "chapters/03_ch2.typ"
#include "chapters/04_ch3.typ"
#include "chapters/05_ch4.typ"
#include "chapters/06_ch5.typ"
#include "chapters/07_ch6.typ"
#include "chapters/08_ch7.typ"
#include "chapters/09_bib.typ"
#include "chapters/10_copyright.typ"
#include "chapters/11_index.typ"
