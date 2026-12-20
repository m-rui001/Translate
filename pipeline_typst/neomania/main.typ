// 《新事狂》中文版
// Neomania: How Our Obsession With Innovation is Failing Science, and How to Restore Trust
// Krist Vaesen, Open Book Publishers, 2026 (CC BY-NC 4.0)
// 中文翻译：坟头草

#import "template.typ": *
#import "figures.typ": *

#show: book

#let pageref(lbl) = context {
  counter(page).at(locate(lbl)).first()
}

#set page(header: none)

// ==================== 封面 ====================
#page(margin: (x: 2.4cm, top: 2.6cm, bottom: 2.4cm), numbering: none)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(2.2cm)
  #align(center, {
    line(length: 22%, stroke: 0.8pt + c-rule)
    v(0.8em)
    text(size: 11pt, fill: c-muted, tracking: 0.22em)[NEOMANIA]
    v(0.9em)
    text(size: 38pt, weight: "bold", fill: c-deep)[新事狂]
    v(0.5em)
    text(size: 15pt, fill: ink)[创新执念如何令科学失灵，又该如何重建信任]
    v(1.2em)
    line(length: 22%, stroke: 0.8pt + c-rule)
  })
  #v(6.2cm)
  #align(center, {
    text(size: 13pt)[克里斯·瓦埃森　著]
    v(0.5em)
    text(size: 11.5pt, fill: c-muted)[Krist Vaesen]
    v(1.4em)
    text(size: 12pt)[坟头草　译]
  })
  #v(1fr)
  #align(center, {
    text(size: 9.5pt, fill: c-muted)[根据 Open Book Publishers 2026 年版译出]
    v(0.5em)
    text(size: 9.5pt, fill: c-muted)[CC BY-NC 4.0　Open Access]
  })
]

// ==================== 版权页 ====================
#set page(numbering: "i")
#set par(first-line-indent: 0pt)
#v(2.8cm)
#align(center, {
  text(size: 10.5pt)[
    *Neomania: How Our Obsession With Innovation is Failing Science, and How to Restore Trust* \
    by Krist Vaesen
  ]
  v(1.0em)
  text(size: 9.6pt)[
    First published in 2026 by Open Book Publishers, Cambridge, UK. \
    © 2026 Krist Vaesen. \
    Licensed under the Creative Commons Attribution-NonCommercial 4.0 \
    International license (CC BY-NC 4.0). \
    DOI: 10.11647/OBP.0507
  ]
  v(1.2em)
  text(size: 9.4pt)[
    ISBN Paperback: 978-1-80511-781-0 \
    ISBN Hardback: 978-1-80511-782-7 \
    ISBN Digital (PDF): 978-1-80511-783-4 \
    ISBN HTML: 978-1-80511-785-8 \
    ISBN EPUB: 978-1-80511-784-1
  ]
  v(1.2em)
  text(size: 9.2pt)[
    封面原图：Hush Naidoo Jade Photography（Unsplash）；封面设计：Jeevanjot Kaur Nagpal。\
    中文版由坟头草翻译，仅供非商业性阅读分享。
  ]
})
#v(1fr)
#align(center, text(size: 9pt, fill: c-muted)[献词可应要求提供。])

// ==================== 题词 ====================
#pagebreak()
#v(4.2cm)
#block(width: 82%, inset: (left: 8%, right: 8%))[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em, spacing: 0.7em)
  #text(size: 10.2pt)[
    我的意图不是证明我迄今一直正确；而是去发现我是否正确……是的，我们将重新质疑一切，把一切都再质疑一遍。我们将不是以七里靴的速度前进，而是以蜗牛的速度前行。今天我们得出的发现，明天我们就要从记录中划去；只有当我们再次发现它时，才会重新写入。而我们所希望发现的东西，如果真的发现了，我们也将特别不信任地看待它。
  ]
  #v(0.8em)
  #align(right, text(size: 9.6pt, fill: c-muted)[——伽利略，出自贝托尔特·布莱希特《伽利略传》])
]

// ==================== 目录 ====================
#pagebreak()
#show outline.entry: set text(size: 9pt)
#show outline.entry: set block(above: 0.36em, below: 0.36em)
#show outline.entry.where(level: 1): set text(weight: "bold")
#outline(title: [目　录], depth: 2)

// ==================== 插图目录 ====================
#pagebreak()
#let list-entry(num, cap, lbl) = block(width: 100%, above: 4pt, below: 4pt, {
  set par(first-line-indent: 0pt, justify: true, leading: 0.72em, spacing: 0.3em)
  grid(
    columns: (2.4em, 1fr, 2.4em),
    column-gutter: 0.5em,
    align: (left + top, left + top, right + top),
    text(size: 9.3pt)[*#num*],
    text(size: 9.3pt)[#cap],
    text(size: 9.3pt)[#pageref(lbl)],
  )
})
#heading(level: 1, numbering: none, outlined: false, bookmarked: true)[插图目录]
#v(0.6em)
#list-entry("1.1", [对问题“你曾尝试发表复现研究吗？”的调查回答。Baker (2016)。], <fig-1-1>)
#list-entry("1.2", [科学活动的四阶段模型（及相应危机），箭头表示知识稳健性的提升。作者绘图。], <fig-1-2>)
#list-entry("2.1", [1975—2014 年 PubMed 摘要中“innovative”“novel”“groundbreaking”“unprecedented”等词的相对频率随时间的变化。改编自 Vinkers 等 (2015)。], <fig-2-1>)
#list-entry("2.2", [“innovation”一词随时间的频率变化（Google Ngram）。注意 1960 年代以来的稳步上升。], <fig-2-2>)
#list-entry("3.1", [美国大学历年获授美国专利数量。注意 1980 年代初的陡增——这一增长紧随《拜杜法案》。改编自 Tseng & Raudensky (2014)。], <fig-3-1>)
#list-entry("4.1", [各学科数据集的下载量分布。横轴：数据集标识；纵轴：下载量。Quarati & Raffaghelli (2022)。], <fig-4-1>)
#list-entry("5.1", [在库恩看来，科学以循环方式进步。常规科学（缓慢、新颖性少）应当也的确构成科学工作的大宗。作者绘图。], <fig-5-1>)
#list-entry("6.1", [OMERACT 方法论的三个阶段。说明见正文。OMERACT (2021)。], <fig-6-1>)
#list-entry("6.2", [面向资助者的方案示意图。资助者首先组织共识会议，由研究者和其他利益相关者以自下而上的方式确定并发展研究纲领（见图 1.2）；随后资助者以四种方式（方案 1—4）支持选定的研究纲领。作者绘图。], <fig-6-2>)

// ==================== 表格目录 ====================
#pagebreak()
#heading(level: 1, numbering: none, outlined: false, bookmarked: true)[表格目录]
#v(0.6em)
#list-entry("2.1", [Biggi & Giuliani (2020) 的结果摘要。], <tab-2-1>)
#list-entry("4.1", [与数据管理和共享（DMS）相关的活动。], <tab-4-1>)
#list-entry("5.1", [大团队科学研究联盟示例。Coles 等 (2022a)。], <tab-5-1>)

// ==================== 正文 ====================
#pagebreak()
#set page(
  numbering: "1",
  header: context {
    let p = counter(page).get().first()
    if p > 1 {
      set text(size: 8pt, fill: luma(125), font: ("Times New Roman", "Noto Serif SC"))
      align(center)[新事狂：创新执念如何令科学失灵，又该如何重建信任]
    }
  },
)
#counter(page).update(1)
#set par(first-line-indent: (amount: 2em, all: true))

#include "chapters/00_introduction.typ"
#part-page("第一部分", "诊断")
#include "chapters/01_polycrisis.typ"
#include "chapters/02_neomania.typ"
#include "chapters/03_history.typ"
#part-page("第二部分", "疗法")
#include "chapters/04_open_science.typ"
#include "chapters/05_coordination.typ"
#include "chapters/06_programmes.typ"
#include "chapters/07_epilogue.typ"
#include "chapters/08_acknowledgements.typ"
#include "chapters/09_references.typ"
#include "chapters/10_index.typ"
#include "chapters/11_about.typ"
