#import "../_b1_cover.typ": b1-cover
#import "../template.typ": *

// ============================================================
//  封面
// ============================================================
#set page(header: none, numbering: none, margin: (x: 2.3cm, top: 2.2cm, bottom: 2.0cm))
#set par(first-line-indent: 0pt)

#b1-cover(
  layout: "dark",
  motif: "dag",
  bg: rgb("#0f2f3a"),
  bg2: rgb("#1a4a59"),
  accent: rgb("#e6b45c"),
  paper: rgb("#f3f1ea"),
  ink: rgb("#14222b"),
  light-ink: rgb("#cfdde3"),
  serif: false,
  tag: "PROGRAM ANALYSIS · 静态分析",
  title: "静态分析导论",
  subtitle: "抽象解释视角",
  orig: "Introduction to Static Analysis: An Abstract Interpretation Perspective",
  authors: "Xavier Rival　Kwangkeun Yi　著",
  authors-en: "Xavier Rival & Kwangkeun Yi",
  translator: "坟头草　译",
  source: "原著：The MIT Press，2020 · ISBN 978-0-262-04341-0",
  foot-right: "中文全译本 · 坟头草译",
  title-size: 44pt,
  sub-size: 25pt,
  auth-size: 10.8pt,
  en-size: 9pt,
  motif-x: 112mm,
  motif-y: 158mm,
  motif-scale: 0.9,
)

// ============================================================
//  图书信息与版权页（罗马数字第 i 页起）
// ============================================================
#set page(numbering: "i", number-align: center, header: none, margin: (inside: 2.15cm, outside: 1.9cm, top: 2.15cm, bottom: 2.0cm))
#counter(page).update(1)
#set par(first-line-indent: 0pt, leading: 0.86em, spacing: 0.7em)
#set text(size: 9.1pt)

#v(1.1em)
#text(font: ("Noto Sans SC", "Times New Roman"), size: 11.2pt, weight: "bold", fill: accent)[图书信息]
#v(0.5em)

#grid(
  columns: (5.8em, 1fr),
  column-gutter: 0.6em,
  row-gutter: 0.38em,
  [原书名], [Introduction to Static Analysis: An Abstract Interpretation Perspective],
  [作者], [Xavier Rival，Kwangkeun Yi],
  [出版者], [The MIT Press（Cambridge, Massachusetts；London, England）],
  [出版年], [2020],
  [ISBN], [978-0-262-04341-0（精装）；978-0-262-35665-7（电子版）],
  [LCCN], [2019010151],
  [中文译者], [坟头草],
)

#v(1.1em)
#text(font: ("Noto Sans SC", "Times New Roman"), size: 11.2pt, weight: "bold", fill: accent)[版权声明]
#v(0.4em)

原文版权 © 2020 Massachusetts Institute of Technology。保留所有权利。未经出版者书面许可，不得以任何形式或任何手段（电子或机械方式，包括 photocopying、recording 或信息存储与检索）复制或传播本书的任何部分。

作者姓名按字母顺序排列；两位作者贡献相同。

#v(0.9em)
中文译本依据 The MIT Press 2020 年版译出，仅供学习与研究使用。书中译名、中文表述与版式调整由译者完成；如有错漏，敬请方家指正。

#v(1fr)
#align(right)[
  #text(size: 8.8pt, fill: luma(95))[中文译本排版：Typst 0.15.1]
]

#pagebreak()

// ============================================================
//  献词
// ============================================================
#v(4.4cm)
#align(center)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em)
  #text(size: 12pt)[献给我们的父母]
]
#pagebreak()

// ============================================================
//  前言
// ============================================================
#set par(first-line-indent: (amount: 2em, all: true), justify: true, leading: 0.85em, spacing: 0.8em)
#set text(size: 10.4pt)

#heading(level: 1, outlined: true, bookmarked: true)[前言]

静态程序分析（简称*静态分析*）旨在不运行程序的前提下发现程序的语义性质。它最初在二十世纪七十年代被引入，用于支持编译器优化并指导高效机器代码的生成。此后，人们对静态分析的兴趣持续增长：它在程序开发的各个阶段都扮演着重要角色，包括规格说明的验证、程序的验证、优化代码的生成，以及软件应用的重构与维护。静态分析常用于为关键软件提供认证，也有助于提高通用软件的质量并支持激进的代码优化。因此，静态分析如今不仅与研究编程基础的计算机科学家相关，也与许多可以在日常工作中使用它的工程师和开发者相关。

本书的目的是介绍静态分析，并涵盖实现和使用静态分析工具背后的理论基础与实践考量。静态分析的科学文献浩如烟海，学生或一线工程师可能感到难以迅速入门。诚然，就许多具体主题而言，我们可以推荐优秀的科学论文，但它们往往对普通读者而言过于专门；因此，要找到能为非专家提供快速而全面介绍的优秀参考并不容易。本书正是要提供这样一份通论：它解释关键的基本概念（既包括理论，也包括实践视角），勾勒静态程序分析的研究现状，并且可以相对快速、轻松地读完。更具体地说，我们涵盖静态分析的数学基础（语义、语义抽象、程序不变量的计算），更高级的概念与技术（针对高级编程特征以及回答范围广泛的各种语义问题的抽象），以及实现和使用静态分析工具的技术。

另一方面，本书不可能对研究现状作出穷尽式的描述，原因很简单：每年发表的科学报告与论文数量远远超出任何个人所能吸收、甚至所需了解的范围。可以研究的实用技术与基本构造多得惊人，但其中许多可能只对一小群读者有用。因此我们认为，穷尽性不应成为本书的目标，大多数读者很可能需要补充覆盖其个人兴趣的其他材料。不过，我们希望本书能帮助所有读者迅速达到掌握静态分析基本原理的程度，并在需要时更轻松地获取更多知识。为了更好地做到这一点，我们力图以直观的方式呈现某些常常需要多年研究与实践经验才能充分理解和领会的思想与原则。

我们按章组织内容，读者可以根据自身的兴趣在第一遍阅读时跳过或略去其中的许多章节。此外，我们区分了几类读者画像——他们也是本书的目标读者——并针对每类读者就应从何处入手、如何处理各章给出具体建议：

#bullets(
  [*学生*（每章导语中简记为 [S]）：正在学习编程语言、编译器、程序分析或程序验证课程的学生，可以在本书中找到构建静态分析理论与实践知识的材料。我们希望高年级学生（例如专攻程序分析或验证的研究生）阅读大部分章节，并辅以额外读物；而低年级学生可以重点阅读前几章。],
  [*开发者*（[D]）：需要实现静态分析技术以解决实际问题的编程工具（例如编译器和程序验证器）开发者，既能找到所需的技术基础，也能看到带有实际代码的实践示例，从而了解实现静态分析器的常见途径。],
  [*使用者*（[U]）：静态分析工具的使用者需要了解静态分析器背后的一般原理以及如何配置分析。他们不仅能读到关于静态分析的一般概念，还能读到专门讨论静态分析工具使用（包括其配置以及分析结果的利用）的一章。],
)

#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[本书结构]　第 1、2 章对静态分析的主要原则作高层次介绍。第 1 章提供背景，以理解静态分析的目标以及它能够回答的问题；特别讨论了一个事实：关于程序的有趣语义性质是不可计算的。它还将静态分析与其他推理程序的技术作了比较。第 2 章以直观的图形方式介绍程序语义的抽象与程序的静态分析。这两章对所有读者都是基础性的。

第 3 至第 5 章形式化程序分析技术的科学基础，包括编程语言语义的定义、程序语义的抽象，以及保守程序不变量的计算。这几章不仅介绍最一般的方法，还介绍一些高级静态分析技术。“抽象”概念贯穿全书，因为它定义了静态分析可用来计算程序性质的逻辑谓词，因此在这里得到充分研究。第 3、4 章介绍语义、抽象与抽象解释诸概念，并以一个玩具语言为例说明它们如何工作。第 5 章描述若干构造抽象和静态分析算法的高级方法。希望全面理解基础的读者应阅读这三章。另一方面，静态分析工具的使用者第一遍阅读时可以略去部分材料，在需要时再回查这些章节。静态分析器的开发者也可采取类似策略，初读时跳过第 5 章，需要时再回来。

接下来的两章聚焦静态分析技术的实际实现与使用。第 6 章讨论静态分析工具的实践使用、它的配置，以及如何用分析结果回答具体的语义问题。这一章特别面向静态分析器的使用者，不过其内容对所有读者都应当有用。第 7 章回顾一个简单静态分析器的实现，给出源代码并讨论实现上的选择。它面向打算开发静态分析器的读者，不过其他读者若希望更深入地理解静态分析器的工作方式，也会发现它有用。主要对基础感兴趣的读者初读时至少可以跳过这两章。

再接下来的两章讨论更高级的应用。第 8 章回顾比第 3、4 章示例中更高级的编程语言特征，并讨论适用于它们的抽象。第 9 章研究比前面各章更复杂的语义性质，并突出应对它们的抽象。第 10 章讨论若干专门框架：它们不如第 3、4 章的一般框架那样普适，但能利用特定的编程语言特征或感兴趣的性质来建立高效的静态分析。这些章节通常侧重解决问题的总体思路与主要抽象。我们希望对这些议题感兴趣的读者进一步阅读额外材料。

最后，第 11 章总结静态分析的主要概念、若干进一步学习的路径，以及未来的一些挑战。

作为参考，附录 A 回顾全书使用的标准数学记号（即使没有离散数学和逻辑背景的读者也能阅读本书），附录 B 汇集正式章节核心定理的证明。

#pagebreak()
#heading(level: 1, outlined: true, bookmarked: true)[致谢]

我们感谢许多帮助本书得以问世的人。首先，我们感谢所有为静态分析领域的出现与发展作出贡献的杰出研究者和教授。特别是 Patrick Cousot 与 Radhia Cousot，他们建立了一个非常稳健、强大而一般的框架，用于设计静态分析，更一般地用于推理程序语义。自这些奠基性工作完成以来，许多研究科学家、开发者、工程师和先驱性最终用户为静态分析的发展与采用作出了贡献，极大地推动了研究现状。我们谨在此向他们所有人致谢。

许多同事通过讨论、思想和鼓励，直接或间接地参与了本书的酝酿，我们感谢他们所有人，尽管无法列出一份详尽的名单。我们特别感谢 Alex Aiken、Bor-Yuh Evan Chang、Cezara Drăgoi、Jérôme Feret、Kihong Heo、Chung-kil Hur、Woosuk Lee、Mayur Naik、Peter O’Hearn、Hakjoo Oh、Sukyoung Ryu、Makoto Tatsuda 和 Hongseok Yang。我们也感谢出版者邀请的匿名审稿人，他们富有成效的评论与建议极为有益。

本书基于我们职业生涯中的工作，并得到一系列研究基金的资助。Kwangkeun 感谢韩国国家研究基金会持续而慷慨的资助，包括国家创意研究计划（National Creative Research Initiatives）和卓越工程研究中心（Engineering Research Center of Excellence）。Kwangkeun 还感谢三星电子和 SparrowFasoo.com 的支持，这推动他的团队将一款静态分析工具从实验室工作台进一步推向产业化。Xavier 感谢法国国家研究署（Agence Nationale de la Recherche）和欧洲研究理事会（European Research Council）的支持。

我们还要感谢支持本书写作的机构，包括首尔国立大学（Seoul National University）、法国国家信息与自动化研究所（INRIA）、法国国家科学研究中心（CNRS）、巴黎高等师范学院（École Normale Supérieure de Paris）以及巴黎文理研究大学（Université Paris Sciences et Lettres，PSL University）。我们也感谢 MIT Press 的编辑 Marie Lee 和 Stephanie Cohen，自我们提出选题以来，她们在实现本书项目的过程中给予了专业协助。

最后但同样重要的是，Kwangkeun 对妻子 Young-ae 的关爱与照顾表达深切的感激；两位作者也由衷感谢家人和亲属的爱与鼓励。
