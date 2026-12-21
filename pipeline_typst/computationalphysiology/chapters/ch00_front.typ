#import "../template.typ": *

#h1[丛书编委会与丛书简介]

#h2[丛书编委会]
#block(width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.55em)
  #grid(
    columns: (5.6em, 1fr),
    column-gutter: 0.6em,
    row-gutter: 0.38em,
    align: (left + top, left + top),
    text(fill: accent, weight: "bold")[主编], [Joakim Sundnes（Simula 研究实验室，挪威奥斯陆）],
    text(fill: accent, weight: "bold")[编委], [Kimberly J. McCabe（Simula 研究实验室，挪威奥斯陆）],
    [], [Andrew D. McCulloch（加州大学圣迭戈分校工程医学研究所与生物工程系，美国加州拉霍亚）],
    [], [Aslak Tveito（Simula 研究实验室，挪威奥斯陆）],
    text(fill: accent, weight: "bold")[执行编辑], [Jennifer Hazen（Simula 研究实验室，挪威奥斯陆）],
  )
]

#h2[关于本丛书]
2016 年，Springer 与 Simula 共同推出了一套名为 Simula SpringerBriefs on Computing 的开放获取丛书，旨在为 Simula 专长的研究领域提供简明扼要的介绍，包括科学计算、软件工程、通信系统、机器学习和网络安全。这些书籍面向研究生、研究人员、专业人士以及所有对计算科学怀有浓厚兴趣的读者；每一卷都对该领域的最新进展作紧凑的概述，并提出该领域至关重要的批判性问题。

过去十年间，Simula 对计算生理学的关注显著增长：可兴奋组织（脑与心脏）的多尺度数学模型日趋复杂和精确。本子系列是 Simula SpringerBriefs 的一个新分支，专门聚焦计算生理学。本系列的每一卷都将介绍并探讨计算生理学的一个或多个子领域，并展示为回答该领域基本研究问题而开发的模型与工具。在可能的情况下，所使用的软件将公开提供。

通过出版 Simula SpringerBriefs on Computing 及其计算生理学子系列，Simula 研究实验室践行其重视研究教育的使命。丛书的书籍由编委邀请出版；有兴趣在丛书中出版的作者，欢迎与编委会的任何成员联系。

#h1[丛书前言]

亲爱的读者：

Simula SpringerBriefs on Computing 丛书创办于 2016 年，其宗旨是出版计算科学中精选领域的简明导论和最新研究综述。如今的研究日益跨学科，学生和经验丰富的研究人员常常都需要了解一个新领域的基础知识、工具和方法。这一过程可能颇具挑战，通常牵涉到对具有不同记号、术语和表述风格的多学科文献的大量阅读。本丛书旨在通过阐释某一特定跨学科领域的重要概念与理论（且不预设读者具备广博的学科知识），勾勒开放的研究挑战并提出该领域的关键问题，从而减轻这一学习负担。

Simula 在计算生理学方面拥有一个重大研究计划，其中包括与加州大学圣迭戈分校（UC San Diego）长期而紧密的合作。为体现这一研究重点，我们于 2020 年设立了名为 Simula SpringerBriefs on Computing – Reports on Computational Physiology 的新子系列。该子系列既收录计算生理学精选领域的入门与高级著作，也用于出版由 Simula、奥斯陆大学和加州大学圣迭戈分校组织的年度计算生理学暑期学校的学生报告集。暑期学校每年 6 月开学，学生们先在奥斯陆度过两周，学习研究心脏和脑时常用的数学模型的原理。在奥斯陆期间，学生们会被分配一个研究项目，并在整个夏季加以完成。8 月，他们前往圣地亚哥，再进行一周的培训和项目工作，并作最终成果报告。每年，学生们的创造力都令我们印象深刻，我们也常常看到足以发展为科学论文的研究结果。从 2021 年的暑期学校开始，我们让课程更进一步：每个团队都要以一篇能够通过严格同行评审的科学研究报告来结束自己的项目，并作为本新系列中的出版物发表。

主系列和子系列中的所有作品都在 SpringerOpen 框架下出版，这样作者便可利用该系列先行发表手稿的初版，日后将其扩展为更广泛主题的完整专著。由于这些简讯可在线免费获取，作者并不直接获得销售收入；不过，每完成一部书稿都会获得报酬。简讯均基于编委会成员的邀请而撰写。

我们非常欢迎有关可能选题的建议，有兴趣的作者可与编委会成员联系。

#block(width: 100%, above: 1.2em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #text(size: 9.6pt)[2023 年 3 月]
  #v(0.3em)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1.2em,
    row-gutter: 0.35em,
    [Dr. Joakim Sundnes\ #text(size: 8.8pt, fill: luma(80), "sundnes@simula.no")],
    [Dr. Kimberly J. McCabe\ #text(size: 8.8pt, fill: luma(80), "kimberly@simula.no")],
    [Dr. Andrew McCulloch\ #text(size: 8.8pt, fill: luma(80), "amcculloch@ucsd.edu")],
    [Dr. Aslak Tveito\ #text(size: 8.8pt, fill: luma(80), "aslak@simula.no")],
  )
]

#h1[前言]

自 2014 年以来，我们每年都会组织计算生理学暑期学校。学校于每年 6 月开学，研究生们先在奥斯陆度过两周，学习研究心脏和脑时常用的数学模型的基本原理。在奥斯陆的学习结束后，学生们会领到一项在夏季完成的研究项目。8 月，学生们前往加州大学圣迭戈分校汇报自己的研究成果。每年，学生们的进步都令我们由衷赞叹，我们也常常看到其中蕴含着科学论文的雏形。

从 2021 年的暑期学校开始，我们把课程又向前推进了一步，力求每个项目都以一篇能够通过严格同行评审的科学研究报告作结，并作为本新系列（Simula SpringerBriefs on Computing – Reports on Computational Physiology）中的出版物发表。

这一课程调整的一个好处是，我们有机会向学生介绍科学写作。为确保学生在最短时间内获得最好的入门指导，我们委托 Nature 提供专业的科学写作入门培训。学生们参加 Nature Masterclasses 工作坊，以提升高质量科学写作与发表方面的技能。该工作坊专门针对计算生理学领域的出版物量身定制，让学生能够就自己的报告获得实时反馈。

我们要强调，本系列中的稿件都是基于暑期学校期间所分配的密集研究项目而成的简短报告。每篇报告针对生理学中一个重要的具体问题，并简明扼要地总结研究发现（8—15 页）。我们并不要求研究结果必须是全新的科学成果；它们也可以重现或补充此前的计算研究或实验发现。所考虑的生理学问题应表述清晰，数学模型应以同行能够读懂的方式加以定义，所使用的软件在可能时应公开提供。本系列的所有报告都要经过项目内其他学生和导师的同行评审。

我们要衷心感谢与 Springer Nature 的富有成效的合作，特别感谢数学、计算科学与工程执行编辑 Martin Peters 博士。

#block(width: 100%, above: 1.2em)[
  #set par(first-line-indent: 0pt, leading: 0.82em, spacing: 0.45em)
  #text(size: 9.8pt)[Simula SpringerBriefs on Computing – Reports on Computational Physiology 编委会：]
  #v(0.35em)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1.2em,
    row-gutter: 0.32em,
    [Kimberly J McCabe\ #text(size: 8.8pt, fill: luma(80))[挪威奥斯陆]],
    [Andrew D McCulloch],
    [Aslak Tveito],
    [Jennifer L Hazen],
  )
  #v(0.35em)
  #text(size: 9.2pt, fill: luma(70))[2023 年 11 月]
]

#h1[致谢]

计算生理学 Simula 暑期学校是一项团队事业，许多科学家贡献出自己的时间为学生授课并指导项目。我们谨向各位授课教师和项目导师致以诚挚谢意，感谢他们的专业知识和热情参与：Hermenegild Arevalo 博士、Pietro Benedusi 博士、Jørgen Dokken 博士、Andrew Edwards 博士、Ada Johanne Ellingsrud 博士、Henrik Finsberg 博士、Nickolas Forsch 博士、Konstantin Holzhausen、Zeinab Jahed 博士、Mikkel Lepperød 博士、Glenn Lines 博士、Molly Maleckar 博士、Maria Hernandez Mesa、Kimberly McCabe 博士、Andrew McCulloch 博士、Lena Myklebust、Oscar Odeigah、Padmini Rangamani 博士、Marie Rognes 博士、Vemund Schøyen、Joakim Sundnes 博士、Marte Julie Sætra 博士、Aslak Tveito 博士、Julie Johanne Uv、Daniela Valdez-Jasso 博士、Kristian Valen-Sendstad 博士和 Samuel Wall 博士。

暑期学校的行政事务由 Kimberly McCabe 博士、Andy Edwards 博士、Nickolas Forsch 博士、Rachel Thomas 博士、Stian Engen 博士和 Hanie Tampus 协助。在加州大学圣迭戈分校，Jennifer Stowe 为我们提供了至关重要的行政支持。本卷的排版工作由 Jennifer Hazen 博士提供支持。

计算生理学 Simula 暑期学校通过 Simula—奥斯陆大学—加州大学圣迭戈分校博士联合培养计划（SUURPh）获得支持，该计划由挪威教育与研究部资助。此外，学校还获得了挪威研究理事会 INTPART 流动资助项目 SIMENT 的经费支持，并获得 Digital Life Norway（DLN）的学生流动资助。
