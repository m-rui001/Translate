#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *
#import "cover_b2.typ": b2cover-page
#show: book

#b2cover-page()
#title-page()

#set page(numbering: "i")
#counter(page).update(1)
#toc-page()

#pagebreak()
#include "chapters/00_about.typ"
#include "chapters/01_intro.typ"

#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/02_part1.typ"
#include "chapters/03_s1_1.typ"
#include "chapters/04_s1_2.typ"
#include "chapters/05_s1_3.typ"
#include "chapters/06_s1_4.typ"
#include "chapters/07_part2.typ"
#include "chapters/08_s2_1.typ"
#include "chapters/09_s2_2.typ"
#include "chapters/10_s2_3.typ"
#include "chapters/11_s2_4.typ"
#include "chapters/12_s2_5.typ"
#include "chapters/13_part3.typ"
#include "chapters/14_goals.typ"
#include "chapters/15_s3_1.typ"
#include "chapters/16_s3_2.typ"
#include "chapters/17_s3_3.typ"
#include "chapters/18_s3_4.typ"
#include "chapters/19_s3_5.typ"
#include "chapters/20_s3_6.typ"
#include "chapters/21_concl.typ"
#include "chapters/22_refs.typ"
#include "chapters/23_index.typ"
