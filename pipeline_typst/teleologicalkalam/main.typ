#show "…": it => text(font: "Noto Serif SC", it)
// ============================================================
//  《再论目的论论证与卡拉姆宇宙论论证》中文译本 —— 主文件
//  Andrew Loke, The Teleological and Kalam Cosmological Arguments Revisited
//  Palgrave Macmillan / Springer Nature, 2022
//  Typst 0.15.1
// ============================================================
#import "template.typ": *

#show: book

#include "front.typ"

// ---------- 目录 ----------
#pagebreak()
#set page(numbering: "i", number-align: center, header: none)
#block(above: 0.2em, below: 1.1em)[
  #set par(first-line-indent: 0pt)
  #text(font: ("Noto Sans SC", "Times New Roman"), size: 20pt, weight: "bold", fill: accent)[目录]
]
#outline(title: none, depth: 2, indent: auto)

// ---------- 正文 ----------
#pagebreak()
#set page(numbering: "1", number-align: center, header: context {
  let pg = counter(page).get().first()
  if pg > 1 {
    let chs = query(heading.where(level: 1).before(here()))
    let name = if chs.len() > 0 { chs.last().body } else { [再论目的论论证与卡拉姆宇宙论论证] }
    set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.7pt, fill: ink-soft)
    grid(
      columns: (1fr, auto),
      align(left)[再论目的论论证与卡拉姆宇宙论论证],
      align(right)[#name],
    )
    v(-3pt)
    line(length: 100%, stroke: 0.4pt + rule-gray)
  }
})
#counter(page).update(1)

#include "chapters/ch01.typ"
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"
#include "chapters/ch08.typ"
#include "chapters/bibliography.typ"
