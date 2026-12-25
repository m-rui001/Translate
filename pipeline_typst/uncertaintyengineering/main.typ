#show "…": it => text(font: "Noto Serif SC", it)
#import "cover_b2.typ": b2cover-page
#import "template.typ": *

#show: book

// ---------------- 封面 / 扉页 / 版权 ----------------
#set page(numbering: none)
#b2cover-page()
#title-page()
#copyright-page()

// ---------------- 前置部分（罗马数字页码） ----------------
#set page(numbering: "i")
#counter(page).update(1)
#include "chapters/front.typ"

// ---------------- 目录 ----------------
#pagebreak(weak: true)
#toc-page()

// ---------------- 正文（阿拉伯页码） ----------------
#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/ch01.typ"
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch03b.typ"
#include "chapters/ch04.typ"
#include "chapters/ch04b.typ"
#include "chapters/ch04c.typ"
#include "chapters/refs04.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"
#include "chapters/ch08_correction.typ"
#include "chapters/ch09_glossary.typ"
