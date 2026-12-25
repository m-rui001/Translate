#show "…": it => text(font: "Noto Serif SC", it)
// 机器人学基础 —— 中文 Typst 书稿主文件
#import "template.typ": *
#import "cover.typ": cover
#import "cover_b2.typ": b2cover-page
#show: book

// ===== 封面 =====
#b2cover-page()
#pagebreak()

// ===== 前置部分 =====
#include "frontmatter.typ"

// ===== 正文：阿拉伯数字页码从 1 开始 =====
#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)

// ---- 第一部分 ----
#ch-title[第一部分　语境化设计]
#align(center)[#v(0.4em)#text(size: 12pt, font: "Times New Roman", fill: rgb("#666666"))[Contextual Design]]
#pagebreak()
#include "chapters/ch01.typ"

#include "chapters/ch02.typ"

#include "chapters/ch03.typ"

#include "chapters/ch04.typ"

#include "chapters/ch05.typ"

#include "chapters/ch06.typ"

// ---- 第二部分 ----
#ch-title[第二部分　嵌入式设计]
#align(center)[#v(0.4em)#text(size: 12pt, font: "Times New Roman", fill: rgb("#666666"))[Embedded Design]]
#pagebreak()
#include "chapters/ch07.typ"

#include "chapters/ch08.typ"

#include "chapters/ch09.typ"

#include "chapters/ch10.typ"

#include "chapters/ch11.typ"

#include "chapters/ch12.typ"

// ---- 第三部分 ----
#ch-title[第三部分　交互设计]
#align(center)[#v(0.4em)#text(size: 12pt, font: "Times New Roman", fill: rgb("#666666"))[Interaction Design]]
#pagebreak()
#include "chapters/ch13.typ"

#include "chapters/ch14.typ"

#include "chapters/ch15.typ"

#include "chapters/ch16.typ"

// ---- 第四部分 ----
#ch-title[第四部分　项目实践]
#align(center)[#v(0.4em)#text(size: 12pt, font: "Times New Roman", fill: rgb("#666666"))[Projects]]
#pagebreak()
#include "chapters/ch17.typ"

#include "chapters/ch18.typ"

#include "index.typ"
