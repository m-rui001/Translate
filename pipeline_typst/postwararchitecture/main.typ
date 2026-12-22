#import "template.typ": *
#show: book

#include "chapters/00_front.typ"

#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/01.typ"
#include "chapters/02.typ"
#include "chapters/03.typ"

// ==================== 第一部分 ====================
#pagebreak()
#v(6.2cm)
#align(center, block(width: 100%, {
  set par(first-line-indent: 0pt, justify: false, leading: 0.7em)
  text(font: ("Noto Sans SC", "Times New Roman"), size: 11pt, fill: accent2, tracking: 0.15em)[第一部分]
  v(0.5cm)
  heading(level: 1, numbering: none, outlined: true, bookmarked: true)[第一部分　人物与论争]
  v(0.35cm)
  text(font: ("Times New Roman", "Noto Serif SC"), size: 10.5pt, fill: luma(110), style: "italic")[Personae and Debates]
}))
#pagebreak()

#include "chapters/04.typ"
#include "chapters/05.typ"
#include "chapters/06.typ"
#include "chapters/07.typ"

// ==================== 第二部分 ====================
#pagebreak()
#v(6.2cm)
#align(center, block(width: 100%, {
  set par(first-line-indent: 0pt, justify: false, leading: 0.7em)
  text(font: ("Noto Sans SC", "Times New Roman"), size: 11pt, fill: accent2, tracking: 0.15em)[第二部分]
  v(0.5cm)
  heading(level: 1, numbering: none, outlined: true, bookmarked: true)[第二部分　设计战后城市]
  v(0.35cm)
  text(font: ("Times New Roman", "Noto Serif SC"), size: 10.5pt, fill: luma(110), style: "italic")[Designing the Post-war City]
}))
#pagebreak()

#include "chapters/08.typ"
#include "chapters/09.typ"
#include "chapters/10.typ"
#include "chapters/11.typ"

// ==================== 第三部分 ====================
#pagebreak()
#v(6.2cm)
#align(center, block(width: 100%, {
  set par(first-line-indent: 0pt, justify: false, leading: 0.7em)
  text(font: ("Noto Sans SC", "Times New Roman"), size: 11pt, fill: accent2, tracking: 0.15em)[第三部分]
  v(0.5cm)
  heading(level: 1, numbering: none, outlined: true, bookmarked: true)[第三部分　建设福利国家]
  v(0.35cm)
  text(font: ("Times New Roman", "Noto Serif SC"), size: 10.5pt, fill: luma(110), style: "italic")[Building the Welfare State]
}))
#pagebreak()

#include "chapters/12.typ"
#include "chapters/13.typ"
#include "chapters/14.typ"
#include "chapters/15.typ"
#include "chapters/16_index.typ"
