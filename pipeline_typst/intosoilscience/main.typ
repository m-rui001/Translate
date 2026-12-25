#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *
#import "cover_b2.typ": b2cover-page
// 正文中变量下标的原始写法（如 cmol_c、CEC_clay、SO_x）统一渲染为下标，避免下划线裸露
#show regex("cmol_c"): it => [cmol#sub[c]]
#show regex("CEC_clay"): it => [CEC#sub[clay]]
#show regex("CEC_OM"): it => [CEC#sub[OM]]
#show regex("CEC_i"): it => [CEC#sub[i]]
#show regex("F_clay"): it => [F#sub[clay]]
#show regex("F_OM"): it => [F#sub[OM]]
#show regex("F_i"): it => [F#sub[i]]
#show regex("F_m"): it => [F#sub[m]]
#show regex("F_s"): it => [F#sub[s]]
#show regex("F_v"): it => [F#sub[v]]
#show regex("F_k"): it => [F#sub[k]]
#show regex("SO_x"): it => [SO#sub[x]]
#show regex("NO_x"): it => [NO#sub[x]]
#show regex("V_s"): it => [V#sub[s]]
#show regex("D_b"): it => [D#sub[b]]
#show regex("D_p"): it => [D#sub[p]]
#show regex("M_s"): it => [M#sub[s]]
#show regex("E_h"): it => [E#sub[h]]
#show regex("EC_w"): it => [EC#sub[w]]
#show regex("EC_c"): it => [EC#sub[c]]
#show: book

#b2cover-page()
#title-page()
#license-page()

#set page(numbering: "i", header: none)
#counter(page).update(1)

#include "chapters/frontmatter.typ"

#pagebreak()
#align(center)[
  #set par(first-line-indent: 0pt, justify: false)
  #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 21pt, weight: "bold", fill: accent)[目　录]
]
#v(0.65em)
#outline(title: none, depth: 2, indent: auto)

#pagebreak()
#set page(numbering: "1")
#counter(page).update(1)

#include "chapters/part1.typ"
#include "chapters/part2.typ"
#include "chapters/part3.typ"
#include "chapters/part4.typ"
#include "chapters/part5.typ"
#include "chapters/part6.typ"
#include "chapters/part7.typ"
#include "chapters/part8.typ"
#include "chapters/part9.typ"
#include "chapters/part10.typ"
#include "chapters/part11.typ"
#include "chapters/backmatter.typ"
