#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *
#import "figures.typ": *
#show: book

#cover-page()
#title-page()
#include "chapters/frontmatter.typ"
#toc-page()

#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/preface.typ"
#part-page("第一编", "导论", "Introduction")
#include "chapters/ch01.typ"
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#part-page("第二编", "文件中的数据", "Data in Files")
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"
#part-page("第三编", "数据库中的数据", "Data in Databases")
#include "chapters/ch08.typ"
#include "chapters/ch09.typ"
#include "chapters/ch10.typ"
#part-page("第四编", "特殊类型的数据", "Special Types of Data")
#include "chapters/ch11.typ"
#include "chapters/ch12.typ"
#include "chapters/ch13.typ"
#part-page("第五编", "结语", "Conclusion")
#include "chapters/ch14.typ"
#include "chapters/refs.typ"
#include "chapters/index.typ"
