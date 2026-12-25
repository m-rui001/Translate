#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *

#show: book

#cover-page()
#title-page()
#imprint-page()
#toc-page()

#include "chapters/front.typ"

#part-heading("I", [导论])
#include "chapters/ch01.typ"

#part-heading("II", [起源、原则与约束])
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"

#part-heading("III", [跨文化、跨物种与跨领域研究])
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"
#include "chapters/ch08.typ"
#include "chapters/ch09.typ"
#include "chapters/ch10.typ"

#part-heading("IV", [结构、情感与历史])
#include "chapters/ch11.typ"
#include "chapters/ch12.typ"
#include "chapters/ch13.typ"
#include "chapters/ch14.typ"

#include "chapters/contributors.typ"
#include "chapters/index.typ"
