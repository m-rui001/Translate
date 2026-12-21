#import "template.typ": *

#show: book

#cover()

#pagebreak()
#set page(numbering: none)
#import "chapters/ch00_copyright.typ": copyright-page
#copyright-page()

#pagebreak()
#set page(numbering: "i", header: none)
#counter(page).update(1)
#outline(title: [目　录], depth: 2, indent: 1.1em)

#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)
#mainmatter()

#include "chapters/ch00_front.typ"

#parthead("第一部分", "理论")

#include "chapters/ch01.typ"
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"
#include "chapters/ch08.typ"

#parthead("第二部分", "应用")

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

#include "chapters/ch99_back.typ"
