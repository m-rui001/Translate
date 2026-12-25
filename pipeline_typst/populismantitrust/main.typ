#show "…": it => text(font: "Noto Serif SC", it)
// 民粹主义与反垄断：民粹政府对竞争法体系的影响
// Maciej Bernatt 著，坟头草 译
#import "template.typ": *
#import "figures/figures.typ": *

#show: book

#include "chapters/front.typ"

// ===== 正文开始 =====
#set page(numbering: "1", header: context {
  let p = counter(page).get().first()
  if p > 1 [
    #set text(size: 8pt, fill: rgb("#7f8790"), font: ("Times New Roman", "Noto Serif SC"))
    #h(1fr) #running-head #h(1fr)
  ]
})
#counter(page).update(1)

#include "chapters/part1.typ"
#include "chapters/ch01.typ"
#include "chapters/ch02.typ"
#include "chapters/part2.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/part3.typ"
#include "chapters/ch06.typ"
#include "chapters/part4.typ"
#include "chapters/ch07.typ"
#include "chapters/bib.typ"
#include "chapters/index.typ"
