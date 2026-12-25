#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *
#import "figures.typ": *

#show: book

#cover-page()
#title-page()
#copyright-page()
#toc-page()

#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/00_front.typ"
#include "chapters/01_ch01.typ"
#include "chapters/02_ch02.typ"
#include "chapters/03_ch03.typ"
#include "chapters/04_ch04.typ"
#include "chapters/05_ch05.typ"
#include "chapters/06_ch06.typ"
#include "chapters/07_ch07.typ"
#include "chapters/08_ch08.typ"
#include "chapters/09_ch09.typ"
#include "chapters/10_ch10.typ"
#include "chapters/11_ch11.typ"
#include "chapters/12_ch12.typ"
#include "chapters/13_ch13.typ"
#include "chapters/14_ch14.typ"
#include "chapters/15_appendix.typ"
#include "chapters/16_index.typ"
