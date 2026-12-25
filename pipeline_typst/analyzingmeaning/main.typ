#show "…": it => text(font: "Noto Serif SC", it)
// 分析意义：语义学与语用学导论（第三版）
// Paul R. Kroeger 著，坟头草译
#import "template.typ": *
#import "refs.typ": *

#show: book

#include "frontmatter.typ"

// 第一编 基础概念
= 基础概念 <unit:1>
#include "chapters/ch01.typ"
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"

// 第二编 词义
= 词义 <unit:2>
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"

// 第三编 含义（会话隐涵）
= 含义（会话隐涵） <unit:3>
#include "chapters/ch08.typ"
#include "chapters/ch09.typ"
#include "chapters/ch10.typ"
#include "chapters/ch11.typ"

// 第四编 组合语义学
= 组合语义学 <unit:4>
#include "chapters/ch12.typ"
#include "chapters/ch13.typ"
#include "chapters/ch14.typ"
#include "chapters/ch15.typ"

// 第五编 情态、条件句与因果关系
= 情态、条件句与因果关系 <unit:5>
#include "chapters/ch16.typ"
#include "chapters/ch17.typ"
#include "chapters/ch18.typ"
#include "chapters/ch19.typ"

// 第六编 时态与体
= 时态与体 <unit:6>
#include "chapters/ch20.typ"
#include "chapters/ch21.typ"
#include "chapters/ch22.typ"

// 参考文献
#pagebreak(weak: true)
#counter("example").update(0)
#set heading(numbering: none)
#heading(level: 1, numbering: none, outlined: true, bookmarked: true)[参考文献]
#set cite(form: "normal")
#set bibliography(style: "ieee")
#bibliography("bibliography.bib", title: none)
