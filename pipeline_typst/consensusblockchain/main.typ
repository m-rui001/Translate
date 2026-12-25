#show "…": it => text(font: "Noto Serif SC", it)
#import "_b1_cover.typ": b1-cover
// 分布式共识与区块链基础（ Foundations of Distributed Consensus and Blockchains ）
// 原作者：Elaine Shi（2020 年预印草稿）；中文翻译：坟头草
#import "style.typ": *

#set document(title: "分布式共识与区块链基础", author: "Elaine Shi（伊莱恩·施）")
#set page(
  paper: "a4",
  margin: (x: 2.15cm, top: 2.35cm, bottom: 2.2cm),
  numbering: "1",
  header: context {
    if counter(page).get().first() > 1 {
      set text(size: 8pt, fill: luma(130))
      align(center)[分布式共识与区块链基础]
    }
  },
)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.5pt, lang: "zh", region: "cn")
#set par(justify: true, leading: 0.82em, first-line-indent: (amount: 2em, all: true))
#set heading(numbering: "1.1")
#set figure(numbering: none)
#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  block(above: 1.5em, below: 1.6em, {
    align(center, text(size: 10.5pt, fill: luma(110), tracking: 0.25em)[第 #counter(heading).display() 章])
    v(0.35em)
    align(center, text(size: 19pt, weight: "bold", it.body))
  })
}
#show heading.where(level: 2): it => block(above: 1.15em, below: 0.8em, text(size: 13.5pt, weight: "bold")[#counter(heading).display()　#it.body])
#show heading.where(level: 3): it => block(above: 0.95em, below: 0.8em, text(size: 11.5pt, weight: "bold")[#counter(heading).display()　#it.body])

// 参考文献不使用章节编号
#show heading.where(level: 1, outlined: false): it => block(above: 1.5em, below: 1.4em, align(center, text(size: 18pt, weight: "bold", it.body)))

#show link: set text(fill: rgb("#1f4e79"))
#show raw.where(block: true): it => block(
  width: 100%,
  inset: 8pt,
  fill: luma(248),
  stroke: 0.5pt + luma(220), radius: 2pt,
  breakable: true,
  text(size: 8.4pt, it),
)

// ---------- 封面 ----------
#b1-cover(
  layout: "dark",
  motif: "blocks",
  bg: rgb("#161b44"),
  bg2: rgb("#262e66"),
  accent: rgb("#5fd0d8"),
  paper: rgb("#f2f1f7"),
  ink: rgb("#14152b"),
  light-ink: rgb("#cfd9e6"),
  serif: false,
  tag: "DISTRIBUTED SYSTEMS · 分布式系统",
  title: "分布式共识与区块链基础",
  subtitle: "从飞机控制到加密货币的共识理论",
  orig: "Foundations of Distributed Consensus and Blockchains",
  edition-label: "2020 年预印草稿",
  authors: "伊莱恩·施　著",
  authors-en: "Elaine Shi",
  translator: "坟头草　译",
  source: "原著：作者自出版，2020",
  foot-right: "中文全译本 · 坟头草译",
  title-size: 36pt,
  sub-size: 20pt,
  auth-size: 12.5pt,
  en-size: 9pt,
  motif-x: 112mm,
  motif-y: 158mm,
  motif-scale: 0.9,
)

// ---------- 献词 ----------
#page(numbering: none)[
  #v(7cm)
  #align(center)[
    #text(size: 12pt, style: "italic")[
      谨以此书献给我深爱的母亲丁虹华（1952–2017），\
      她是我所认识的最善良、最有才华的人。
    ]
  ]
]

// ---------- 前言 ----------
#set heading(numbering: none)
#page(numbering: none)[
  #heading(level: 1, outlined: false)[前言]
  #set heading(numbering: "1.1")
  这是一份初步（也就是说，还相当粗糙）的草稿。在接下来的几年里，随着课程教学的展开，我会不断更新它。请随时回来查看最新版本。

  *致谢。* 首先感谢我的学生 Andrew Miller，大约五年前是他第一次让我对分布式共识产生了兴趣。我还要感谢我的同事 Rafael Pass：自打我加入康奈尔大学以来，他总是在百忙之中抽出时间与我讨论共识问题，也正是他建议我撰写这本教材。特别要感谢我最好的朋友与长期合作者 Hubert Chan，在将近二十年的岁月里，他与我一起讨论分布式共识、科研、生活、宇宙以及一切；并且总能理解我说“右”的时候其实想说的是“左”。

  许多人针对本书初稿提供了宝贵的反馈，包括 Elisaweta Masserova、Daniel Lavie、Tal Moran、Qixing Huang、Joerg Kliewer、Krishna Podder、Ling Ren、Kartik Nayak、Bryan Tantisujjatham 以及 Kai Zou。其中一些意见我仍在努力吸收。本书的部分章节得益于我研究生课程“CS6432 分布式共识与区块链”的学生们整理的课堂笔记。最后同样重要的是，感谢 Srini Devadas、Yan Gao、Jacob Leshno、Bruce Maggs 和 Dan Boneh 给予我的精神支持、帮助以及关于分布式共识的讨论。

  本书的部分工作受美国国家科学基金会（NSF）资助，项目编号为 CNS-1561209。

  如果你对本书或习题有任何意见或反馈，欢迎随时给我发邮件！

  #v(1.2em)
  #align(right)[Elaine (Runting) Shi，2020 年夏]
]
#set heading(numbering: "1.1")

// ---------- 目录 ----------
#page(numbering: "i")[
  #show heading: set text(size: 20pt, weight: "bold")
  #show heading: set block(sticky: true)
  #outline(title: [目录], depth: 2, indent: 1.2em)
]
#set page(numbering: "1")

#include "ch01.typ"
#include "ch02.typ"
#include "ch03.typ"
#include "ch04.typ"
#include "ch05.typ"
#include "ch06.typ"
#include "ch07.typ"
#include "ch08.typ"
#include "ch09.typ"
#include "ch10.typ"
#include "ch11.typ"
#include "ch12.typ"
#include "ch13.typ"
#include "ch14.typ"
#include "ch15.typ"
#include "ch16.typ"
#include "ch17.typ"
#include "ch18.typ"
#include "references.typ"
