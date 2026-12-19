// 《内存一致性与缓存一致性引论（第二版）》
// 原作者：Vijay Nagarajan, Daniel J. Sorin, Mark D. Hill, David A. Wood
// 原书：A Primer on Memory Consistency and Cache Coherence, Second Edition (2020)
// 中文翻译：坟头草
#import "style.typ": *

#set document(title: "内存一致性与缓存一致性引论（第二版）", author: "Vijay Nagarajan, Daniel J. Sorin, Mark D. Hill, David A. Wood")
#set page(
  paper: "a4",
  margin: (x: 2.15cm, top: 2.3cm, bottom: 2.2cm),
  numbering: "1",
  number-align: center,
  header: context {
    let p = counter(page).get().first()
    if p > 1 {
      set text(size: 8pt, fill: luma(130), font: ("Noto Sans SC", "Times New Roman"))
      let hs = query(heading.where(level: 1))
      let cur = none
      for h in hs {
        if h.location().page() <= here().page() { cur = h }
      }
      if cur != none {
        align(center)[#cur.body #h(0.3em) · #h(0.3em) 坟头草译]
      }
    }
  },
)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.5pt, lang: "zh", region: "cn")
#set par(justify: true, leading: 0.82em, spacing: 0.82em, first-line-indent: (amount: 2em, all: true))
#set heading(numbering: "1.1")
#show heading: set text(font: ("Arial", "Noto Sans SC"), weight: "bold")

#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  block(above: 1.4em, below: 1.5em)[
    #set par(first-line-indent: 0em)
    #align(center)[
      #text(size: 10pt, fill: luma(110), tracking: 0.25em)[第 #counter(heading).display() 章]
      #v(0.35em)
      #text(size: 19pt, weight: "bold", it.body)
    ]
  ]
}
#show heading.where(level: 2): it => block(above: 1.15em, below: 0.6em)[
  #set par(first-line-indent: 0em)
  #text(size: 13pt, weight: "bold", fill: c-accent)[#counter(heading).display()　#it.body]
]
#show heading.where(level: 3): it => block(above: 0.95em, below: 0.45em)[
  #set par(first-line-indent: 0em)
  #text(size: 11.2pt, weight: "bold", fill: rgb("#233d5c"))[#counter(heading).display()　#it.body]
]
#if false [
  // 参考文献标题不编号
]
#show heading.where(level: 2, numbering: none): it => block(above: 1.1em, below: 0.55em)[
  #set par(first-line-indent: 0em)
  #text(size: 12.5pt, weight: "bold", fill: c-accent, it.body)
]
#show heading.where(level: 1, outlined: false): it => block(above: 1.4em, below: 1.2em, align(center, text(size: 18pt, weight: "bold", it.body)))

#show link: set text(fill: rgb("#1f4e79"))
#set math.equation(numbering: none)
#show raw: set text(font: ("Consolas", "Noto Sans SC"), size: 8.5pt)
#show raw.where(block: true): it => block(
  width: 100%, inset: 8pt, fill: luma(248), stroke: 0.5pt + luma(220), radius: 2pt,
  breakable: true, text(size: 8.5pt, it),
)
#set list(indent: 1.4em, body-indent: 0.5em)
#set enum(indent: 1.4em, body-indent: 0.5em)
#show list: set par(first-line-indent: 0em)
#show enum: set par(first-line-indent: 0em)
#show table: set par(first-line-indent: 0em, justify: false)
#show figure: set par(first-line-indent: 0em, justify: false)

// ---------- 封面 ----------
#page(numbering: none)[
  #v(3.0cm)
  #align(center)[
    #text(size: 10.5pt, fill: luma(110), tracking: 0.3em)[A PRIMER ON MEMORY CONSISTENCY AND CACHE COHERENCE]
    #v(0.4cm)
    #text(size: 10.5pt, fill: luma(110), tracking: 0.2em)[SECOND EDITION]
    #v(1.0cm)
    #text(size: 28pt, weight: "bold")[内存一致性与\ 缓存一致性引论]
    #v(0.5cm)
    #text(size: 13pt, fill: luma(90))[第二版]
    #v(2.0cm)
    #text(size: 14pt)[维贾伊·纳加拉詹（Vijay Nagarajan）\ 丹尼尔·J. 索林（Daniel J. Sorin）\ 马克·D. 希尔（Mark D. Hill）\ 大卫·A. 伍德（David A. Wood）　著]
    #v(1.8cm)
    #text(size: 15pt)[坟头草　译]
  ]
  #v(1fr)
  #align(center, text(size: 9pt, fill: luma(130))[本译本仅供学习交流，原文版权归原作者及出版方所有。])
]

// ---------- 版权与摘要 ----------
#page(numbering: none)[
  #set par(first-line-indent: 0em)
  #v(1.2cm)
  #text(size: 11.5pt, weight: "bold")[内容摘要]
  #v(0.4em)
  #text(size: 10pt)[
    许多现代计算机系统——包括同构与异构体系结构——都在硬件中支持共享内存。在共享内存系统中，每个处理器核都可以读写同一个共享地址空间。对共享内存机器而言，内存一致性模型定义了其内存系统在体系结构层面可见的行为。一致性定义给出了关于加载和存储（或内存读写）以及它们如何作用于内存的规则。作为支持内存一致性模型的一部分，许多机器还提供缓存一致性协议，确保数据的多份缓存副本保持最新。本引论旨在让读者对一致性与缓存一致性获得基本理解，既包括必须解决的问题，也包括多种解决方案。我们同时呈现高层概念以及来自真实系统的具体实例。

    本第二版反映了第一版以来十年的进展，除其他较为有限的改动外，新增了两章：一章讨论面向非 CPU 加速器（重点是 GPU）的一致性与缓存一致性；另一章介绍一致性与缓存一致性方面的形式化工作与工具。
  ]
  #v(1.0em)
  #text(size: 11.5pt, weight: "bold")[关键词]
  #v(0.3em)
  #text(size: 10pt)[计算机体系结构，内存一致性，缓存一致性，共享内存，内存系统，多核处理器，异构体系结构，GPU，加速器，语义，验证]
  #v(2.0cm)
  #text(size: 9.5pt, fill: luma(90))[
    原书：Vijay Nagarajan, Daniel J. Sorin, Mark D. Hill, and David A. Wood. \ *A Primer on Memory Consistency and Cache Coherence, Second Edition.* Synthesis Lectures on Computer Architecture #49. Springer / Morgan & Claypool, 2020. DOI: 10.1007/978-3-031-01764-3.
  ]
]

// ---------- 第二版前言 ----------
#page(numbering: none)[
  #heading(level: 1, outlined: false)[第二版前言]
  #set par(first-line-indent: (amount: 2em, all: true))
  本引论的第二版与近十年前出版的第一版（2011）相比，增加了两章，并作了其他一些适度修改。新增的第 10 章讨论非 CPU 加速器（主要是通用 GPU）方面的新兴工作，这些加速器常常把一致性与缓存一致性合在一起实现。新增的第 11 章介绍一致性与缓存一致性方面的形式化工作和工具，自本引论第一版以来，这些方面已取得长足进步。其他改动较为有限，包括：第 2 章扩展了缓存一致性的定义，以容纳第 10 章中类似 GPU 的解决方案；第 3 章和第 4 章分别讨论顺序一致性与 TSO 实施方面的新进展；第 5 章增加了 RISC-V 案例研究。

  本书第一版得到美国国家科学基金会（CNS-0551401、CNS-0720565、CCF-0916725、CCF-0444516 和 CCF-0811290）、桑迪亚/美国能源部（\#MSN123960/DOE890426）、半导体研究公司（合同 2009-HJ-1881）以及威斯康星大学（授予希尔的凯勒特奖）的部分资助。文中所表达的观点未必代表 NSF、桑迪亚、DOE 或 SRC 的立场。第二版由英国工程与自然科学研究理事会（EPSRC）资助爱丁堡大学的 EP/M027317/1 项目、美国国家科学基金会（CNS-1815656、CCF-1617824、CCF-1734706）以及授予希尔的约翰·P. 摩根里奇讲席教授职位资助。文中所表达的观点仅代表作者本人。

  作者感谢瓦西利奥斯·加夫列拉托斯、奥利维耶·吉鲁、丹尼尔·勒斯蒂格、凯利·肖、马修·辛克莱，以及希尔在 2019 年春季于威斯康星大学麦迪逊分校讲授的研究生并行计算机体系结构课程（CS/ECE 757）的学生们，他们富有洞见且细致的意见改进了本第二版；当然，最终内容仍由作者负责。

  作者还感谢玛格丽特·马托诺西、娜塔莉·恩赖特·杰格、迈克尔·摩根及其编辑团队使本版引论得以出版。

  维贾伊感谢尼维、萨特瓦、斯瓦拉，以及他的父母和岳父母的爱。维贾伊还感谢印度理工学院马德拉斯分校支持他的学术休假，新增章节的大部分写于这段时间。他尤其深情地回忆起在金奈“冬季”最热的时候，于 IIT Chemplast 球场参加板球网前训练的美好时光。

  丹感谢黛博拉、贾森和朱莉的爱，也感谢他们包容他花时间撰写另一版引论。

  马克感谢苏、妮可和格雷戈里的爱与支持。

  大卫感谢共同作者们包容他总在截止日期前赶工的工作方式，感谢父母罗杰和安·伍德激励他成为第二代计算机科学教授，感谢简、亚历克斯和扎克帮助他铭记生活真正的意义。

  #v(1.2em)
  #align(right)[维贾伊·纳加拉詹、丹尼尔·J. 索林、马克·D. 希尔、大卫·A. 伍德\ 2020 年 1 月]
]

// ---------- 第一版前言 ----------
#page(numbering: none)[
  #heading(level: 1, outlined: false)[第一版前言]
  #set par(first-line-indent: (amount: 2em, all: true))
  本引论面向那些已非正式地接触过内存一致性与缓存一致性、如今希望更详细了解其内涵的读者。读者对象包括计算机业界人士以及低年级研究生。

  我们假定读者熟悉计算机体系结构基础。无需记得托马苏洛算法的细节或类似内容，但我们确实期望读者理解体系结构状态、动态指令调度（乱序执行），以及如何利用缓存来降低访问存储结构的平均延迟等问题。

  本引论的首要目标是让读者对一致性与缓存一致性获得基本理解。这种理解既包括必须解决的问题，也包括各种各样的解决方案。我们既呈现高层概念，也给出真实系统中的具体实例。第二个目标是让读者意识到一致性与缓存一致性究竟有多么复杂。即使读者仅仅发现自己不知道什么——而尚未真正学会——这一发现也已是可观的收获。此外，由于这些主题极为广阔而复杂，详尽覆盖全部内容超出了本引论的范围。本引论并不以深入覆盖所有主题为目标，而是覆盖基础内容，并让读者了解哪些主题值得进一步深入钻研。

  在本引论编写过程中，我们得到了许多帮助与支持，在此致谢。感谢布莱克·赫克特曼实现、测试（并调试！）了本引论中的所有一致性协议。读者很快就会体会到一致性协议十分复杂，任何未经测试的协议我们都不敢信任，因此布莱克的工作极其宝贵。布莱克利用威斯康星 GEMS 仿真基础设施（http://www.cs.wisc.edu/gems/）实现并测试了所有这些协议。

  感谢特雷·凯恩和米洛·马丁审阅本引论早期草稿，并就其中多个主题进行了有益讨论。就本引论提供额外反馈的还有纽莎·阿尔达拉尼、阿尔卡普拉瓦·巴苏、布拉德·贝克曼、鲍勃·赛弗、辛格·文卡塔纳坦·瓦拉达拉詹、德里克·威廉姆斯和张蒙。尽管审阅者提供了很多好意见，他们未必认同本引论最终内容的全部观点。

  本工作得到美国国家科学基金会（CNS-0551401、CNS-0720565、CCF-0916725、CCF-0444516 和 CCF-0811290）、桑迪亚/美国能源部（\#MSN123960/DOE890426）、半导体研究公司（合同 2009-HJ-1881）以及威斯康星大学（授予希尔的凯勒特奖）的部分资助。文中所表达的观点未必代表 NSF、桑迪亚、DOE 或 SRC 的立场。

  丹感谢黛博拉、贾森和朱莉的爱，也感谢他们包容他花时间撰写又一本 Synthesis 讲座。丹感谢索尔叔叔最初帮助激励他成为一名工程师。最后，丹谨以此书纪念三十年的挚友拉斯蒂·斯奈德曼，所有有幸认识他的人都会深深地怀念他。

  马克感谢苏、妮可和格雷戈里的爱与支持。

  大卫感谢共同作者们包容他总在截止日期前赶工的工作方式，感谢父母罗杰和安·伍德激励他成为第二代计算机科学教授，感谢简、亚历克斯和扎克帮助他铭记生活真正的意义。

  #v(1.2em)
  #align(right)[丹尼尔·J. 索林、马克·D. 希尔、大卫·A. 伍德\ 2011 年]
]

// 目录前重置标题计数器
#counter(heading).update(0)
#set heading(numbering: "1.1")
#set page(numbering: "i")
#page[
  #show heading: set text(size: 19pt, weight: "bold")
  #outline(title: [目录], depth: 2, indent: 1.2em)
]
#set page(numbering: "1")
#set page(header: context {
  set text(size: 8pt, fill: luma(130), font: ("Noto Sans SC", "Times New Roman"))
  let hs = query(heading.where(level: 1))
  let cur = none
  for h in hs {
    if h.location().page() <= here().page() { cur = h }
  }
  if cur != none {
    align(center)[#cur.body #h(0.3em) · #h(0.3em) 坟头草译]
  }
})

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
#include "chapters/ch11.typ"
#include "chapters/bios.typ"
