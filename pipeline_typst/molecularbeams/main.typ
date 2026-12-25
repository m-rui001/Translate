#show "…": it => text(font: "Noto Serif SC", it)
// 《物理与化学中的分子束：从奥托·斯特恩的开创性探索到当代成就》
// 原书：Molecular Beams in Physics and Chemistry: From Otto Stern's Pioneering Exploits to Present-Day Feats
// 编者：Bretislav Friedrich, Horst Schmidt-Böcking
// Springer Cham, 2021, CC BY 4.0, DOI 10.1007/978-3-030-63963-1
// 中文翻译：坟头草

#import "template.typ": *
#import "cover_b2.typ": b2cover-page

#set document(
  title: "物理与化学中的分子束：从奥托·斯特恩的开创性探索到当代成就（坟头草译）",
  author: "Bretislav Friedrich、Horst Schmidt-Böcking 编；坟头草 译",
)

#b2cover-page()

// ================= 版权页 =================
#page(header: none, numbering: none)[
  #set par(first-line-indent: 0em, leading: 0.9em, justify: true)
  #v(8.2cm)
  #text(size: 8.8pt, fill: luma(70))[
    原书：*Molecular Beams in Physics and Chemistry: From Otto Stern's Pioneering Exploits to Present-Day Feats*，Bretislav Friedrich、Horst Schmidt-Böcking 编，Springer Nature Switzerland AG，Cham，2021。ISBN 978-3-030-63962-4；eBook ISBN 978-3-030-63963-1。DOI：`https://doi.org/10.1007/978-3-030-63963-1`。\
    版权声明：© 2021 编者与各章作者。本书以知识共享署名 4.0 国际许可协议（CC BY 4.0）开放获取出版，允许以任何媒介或格式使用、共享、改编、分发与复制，只要适当署名原作者与来源、提供许可协议链接并说明是否作出修改。中文译本仅供学习研究之用。\
    中文版说明：全书据英文原版译出，保留原书 27 章、全部图、表、公式、参考文献与章节编号。
  ]
]

// ================= 前言（罗马页码） =================
#show: book
#set page(paper: "a4", margin: (x: 2.15cm, top: 2.25cm, bottom: 2.15cm), header: none, numbering: "i")
#counter(page).update(1)
#include "chapters/front.typ"

// ================= 目录 =================
#page(header: none)[
  #set par(first-line-indent: 0em)
  #show outline.entry.where(level: 1): it => {
    v(0.5em, weak: true)
    strong(it)
  }
  #show outline.entry.where(level: 2): it => {
    set text(size: 9.6pt)
    it
  }
  #align(center, text(size: 18pt, weight: "bold", font: ("Times New Roman", "Noto Sans SC"), tracking: 0.12em)[目　录])
  #v(0.5em)
  #outline(title: none, depth: 2)
]

// ================= 正文 =================
#set page(
  paper: "a4",
  margin: (x: 2.15cm, top: 2.25cm, bottom: 2.15cm),
  numbering: "1",
  number-align: center,
  header: context {
    let p = counter(page).get().first()
    if p > 2 {
      set text(size: 8pt, fill: luma(130), font: ("Times New Roman", "Noto Sans SC"))
      let hs = query(heading.where(level: 1))
      let cur = none
      for h in hs {
        if h.location().page() <= here().page() { cur = h }
      }
      if cur != none {
        align(center)[#cur.body #h(0.35em) · #h(0.35em) 坟头草译]
      }
    }
  },
)
#counter(page).update(1)
#set heading(numbering: none)

// 第一部分
#include "chapters/part1.typ"
#include "chapters/ch01.typ"
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"
#include "chapters/ch08.typ"
#include "chapters/ch09.typ"
#include "chapters/ch10.typ"
// 第二部分
#include "chapters/part2.typ"
#include "chapters/ch11.typ"
#include "chapters/ch12.typ"
#include "chapters/ch13.typ"
#include "chapters/ch14.typ"
#include "chapters/ch15.typ"
// 第三部分
#include "chapters/part3.typ"
#include "chapters/ch16.typ"
#include "chapters/ch17.typ"
#include "chapters/ch18.typ"
// 第四部分
#include "chapters/part4.typ"
#include "chapters/ch19.typ"
#include "chapters/ch20.typ"
#include "chapters/ch21.typ"
#include "chapters/ch22.typ"
// 第五部分
#include "chapters/part5.typ"
#include "chapters/ch23.typ"
#include "chapters/ch24.typ"
#include "chapters/ch25.typ"
// 第六部分
#include "chapters/part6.typ"
#include "chapters/ch26.typ"
#include "chapters/ch27.typ"
