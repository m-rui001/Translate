#import "template.typ": *
#show: book

#cover-page()
#title-page()
#copyright-page()
#dedication-page()

#set page(numbering: "i")
#counter(page).update(1)
#toc-page()

#pagebreak()
#include "chapters/00_front.typ"

#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)

// 导论
#include "chapters/ch01.typ"

// 第一编：理论基础与挑战
#partpage([第一编　理论基础与挑战], en: "Part I: Key Theoretical Principles and Challenges", sub: [第 2—7 章　奠定全球公共卫生的社会科学理论视角])

#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"

// 第二编：理论实践
#partpage([第二编　理论实践], en: "Part II: Putting Theory into Practice", sub: [第 8—23 章　当代全球健康议题与社会科学实践])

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
#include "chapters/ch19.typ"
#include "chapters/ch20.typ"
#include "chapters/ch21.typ"
#include "chapters/ch22.typ"
#include "chapters/ch23.typ"
