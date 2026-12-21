#import "template.typ": *
#show: book

#cover-page()
#title-page()
#toc-page()

#set page(numbering: "i")
#include "chapters/forewords.typ"

#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/ch01.typ"

#part-page("第一部分", "方法学层面", "Part I Methodological Aspects")
#include "chapters/ch02.typ"

#include "chapters/ch03.typ"

#part-page("第二部分", "法律、伦理与质量层面", "Part II Legal, Ethical, and Quality Aspects")
#include "chapters/ch04.typ"

#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"

#part-page("第三部分", "技术层面", "Part III Technological Aspects")
#include "chapters/ch08.typ"

#part-page("第四部分", "应用案例与洞见", "Part IV Use Cases and Insights")
#include "chapters/ch09.typ"
#include "chapters/ch10.typ"

#include "chapters/ch11.typ"

#include "chapters/ch12.typ"

#include "chapters/ch13.typ"

#include "chapters/ch14.typ"
