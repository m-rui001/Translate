#show "…": it => text(font: "Noto Serif SC", it)
// 《数据科学基础》中文译本 · 主文件
// 编译：typst compile main.typ "../../out/数据科学基础（坟头草译）.pdf"
#import "template.typ": *
#import "cover_b2.typ": b2cover-page

#show: book

#set document(
  title: "数据科学基础",
  author: ("Avrim Blum", "John Hopcroft", "Ravindran Kannan", "坟头草"),
)

#b2cover-page()
#imprint-page()

#set page(numbering: "i")
#counter(page).update(1)
#toc-page()

#pagebreak()
#set page(numbering: "1", header: context {
  let p = counter(page).get().first()
  if p > 0 {
    set text(size: 7.4pt, fill: luma(135), font: ("Times New Roman", "Noto Sans SC"))
    align(center)[数据科学基础　·　坟头草 译]
  }
})
#counter(page).update(1)
#include "chapters/ch01.typ"
#pagebreak()
#include "chapters/ch02.typ"
#pagebreak()
#include "chapters/ch03.typ"
#pagebreak()
#include "chapters/ch04.typ"
#pagebreak()
#include "chapters/ch05.typ"
#pagebreak()
#include "chapters/ch06.typ"
#pagebreak()
#include "chapters/ch07.typ"
#pagebreak()
#include "chapters/ch08.typ"
#pagebreak()
#include "chapters/ch09.typ"
#pagebreak()
#include "chapters/ch10.typ"
#pagebreak()
#include "chapters/ch11.typ"
#pagebreak()
#include "chapters/ch12.typ"
#pagebreak()
#include "chapters/backmatter.typ"
