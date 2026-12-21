#import "template.typ": *
#show: book

// ===== 封面 =====
#page(margin: (top: 3cm, bottom: 3cm, x: 2.5cm), numbering: none)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.9em)
  #align(center)[#block[
  #v(3.2cm)
  #text(font: ("Noto Serif SC", "Times New Roman"), size: 31pt, weight: "bold")[法律人格理论]
  #v(0.8em)
  #text(size: 13pt, fill: rgb("#444444"))[A Theory of Legal Personhood]
  #v(2.2cm)
  #text(size: 14pt)[维萨·A. J. 库尔基 著]
  #v(0.5em)
  #text(size: 11pt)[Visa A. J. Kurki]
  #v(1.1cm)
  #text(size: 11pt)[牛津大学出版社 · 牛津法律哲学丛书]
  #v(3.8cm)
  #text(size: 10.5pt, fill: rgb("#555555"))[坟头草 译]
  ]]
]

// ===== 前置页（罗马页码） =====
#set page(paper: "a4", margin: (top: 2.3cm, bottom: 2.3cm, x: 2.2cm), numbering: "i")
#counter(page).update(1)

#include "chapters/00_front.typ"

// ===== 正文（阿拉伯页码，从 1 起） =====
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/01_intro.typ"
#include "chapters/02_ch1.typ"
#include "chapters/03_ch2.typ"
#include "chapters/04_ch3.typ"
#include "chapters/05_ch4.typ"
#include "chapters/06_ch5.typ"
#include "chapters/07_ch6.typ"
#include "chapters/08_ch7.typ"
#include "chapters/09_bib.typ"
#include "chapters/10_copyright.typ"
#include "chapters/11_index.typ"
