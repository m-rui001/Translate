#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *
#import "cover_b2.typ": b2cover-page
#show: book

#b2cover-page()
#title-page()
#copyright-page()

#set page(numbering: "i")
#counter(page).update(1)
#toc-page()

#pagebreak()
#include "chapters/00_front.typ"

#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)

// 导论
#include "chapters/ch01a.typ"

// 第一部分：语境化移动医疗
#partpage([第一部分　语境化移动医疗], en: "Part I: Contextualising mHealth", sub: [移动医疗的社会语境与日常实践])

#include "chapters/ch02a.typ"
#include "chapters/ch02b.typ"
#include "chapters/ch02c.typ"

#include "chapters/ch03a.typ"
#include "chapters/ch03b.typ"

#include "chapters/ch04a.typ"
#include "chapters/ch04b.typ"
#include "chapters/ch04c.typ"

#include "chapters/ch05a.typ"
#include "chapters/ch05b.typ"
#include "chapters/ch05c.typ"

// 第二部分：为移动医疗提供洞见
#partpage([第二部分　为移动医疗提供洞见], en: "Part II: Informing mHealth", sub: [民族志洞见如何启发卫生服务与移动医疗干预])

#include "chapters/ch06a.typ"
#include "chapters/ch06b.typ"

#include "chapters/ch07a.typ"
#include "chapters/ch07b.typ"

// 第三部分：设计移动医疗
#partpage([第三部分　设计移动医疗], en: "Part III: Designing mHealth", sub: [从田野出发设计移动医疗干预])

#include "chapters/ch08a.typ"
#include "chapters/ch08b.typ"
#include "chapters/ch08c.typ"

#include "chapters/ch09a.typ"
#include "chapters/ch09b.typ"
#include "chapters/ch09c.typ"
#include "chapters/ch09d.typ"

#include "chapters/ch10a.typ"
#include "chapters/ch10b.typ"
#include "chapters/ch10c.typ"

// 结论
#include "chapters/ch11a.typ"
