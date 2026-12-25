#show "…": it => text(font: "Noto Serif SC", it)
// ============================================================
//  《嵌入式系统设计：信息物理系统基础与物联网》中文译本 —— 主文件
//  Peter Marwedel, Embedded System Design, 4th ed., Springer 2021 (CC BY 4.0)
//  Typst 0.15.1
// ============================================================
#import "template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

#show: book

// ==================== 封面 ====================
#set page(header: none, numbering: none, margin: 0pt)
#block(width: 100%, height: 297mm, fill: rgb("#132f47"), {
  // 封面装饰：电路/信息物理系统示意
  place(top + right, dx: -10mm, dy: 18mm, canvas({
    import draw: *
    set-style(stroke: (paint: rgb("#3d6785"), thickness: 0.8pt), fill: none)
    let cx = 4.2; let cy = 3.6
    // 连接线
    for a in ((0.4, 6.2), (1.2, 0.8), (7.6, 6.4), (7.9, 1.0), (0.2, 3.4), (7.9, 4.3)) {
      line((cx, cy), a, stroke: (paint: rgb("#3d6785"), thickness: 0.7pt, dash: "dashed"))
      circle(a, radius: 0.07, fill: rgb("#d98b3a"), stroke: none)
    }
    // 芯片主体
    rect((cx - 1.25, cy - 1.25), (cx + 1.25, cy + 1.25), radius: 0.12, fill: rgb("#1d4a6b"), stroke: (paint: rgb("#8fb3cc"), thickness: 1pt))
    rect((cx - 0.72, cy - 0.72), (cx + 0.72, cy + 0.72), radius: 0.06, fill: rgb("#245c82"), stroke: (paint: rgb("#b8d0e0"), thickness: 0.7pt))
    content((cx, cy + 0.18), text(size: 15pt, fill: rgb("#f2f6fa"), {[CPS]}))
    content((cx, cy - 0.32), text(size: 7pt, fill: rgb("#d8e6f0"), {[嵌入式系统]}))
    // 芯片引脚
    for i in range(6) {
      let off = -0.9 + i * 0.36
      line((cx - 1.25, cy+off), (cx - 1.85, cy+off), stroke: (paint: rgb("#8fb3cc"), thickness: 0.7pt))
      line((cx + 1.25, cy+off), (cx + 1.85, cy+off), stroke: (paint: rgb("#8fb3cc"), thickness: 0.7pt))
      line((cx+off, cy - 1.25), (cx+off, cy - 1.85), stroke: (paint: rgb("#8fb3cc"), thickness: 0.7pt))
      line((cx+off, cy + 1.25), (cx+off, cy + 1.85), stroke: (paint: rgb("#8fb3cc"), thickness: 0.7pt))
    }
    content((0.55, 6.45), text(size: 7pt, fill: rgb("#c9d9e6"), {[感知]}))
    content((7.45, 6.65), text(size: 7pt, fill: rgb("#c9d9e6"), {[通信]}))
    content((0.55, 0.55), text(size: 7pt, fill: rgb("#c9d9e6"), {[控制]}))
    content((7.35, 0.75), text(size: 7pt, fill: rgb("#c9d9e6"), {[计算]}))
  }))
  pad(left: 22mm, right: 22mm, top: 88mm, bottom: 18mm)[
    #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 10.5pt, tracking: 0.18em, fill: rgb("#e0a45c"))[计算机科学与工程 · 嵌入式与信息物理系统]
    #v(9mm)
    #text(font: ("Times New Roman", "Noto Serif SC"), size: 38pt, weight: "bold", fill: rgb("#f5f8fb"))[嵌入式系统设计]
    #v(5mm)
    #text(font: ("Times New Roman", "Noto Serif SC"), size: 20pt, fill: rgb("#c9dcec"))[信息物理系统基础与物联网]
    #v(8mm)
    #block(width: 44mm, height: 0.9pt, fill: rgb("#d98b3a"))
    #v(8mm)
    #block(width: 140mm)[
      #set par(leading: 1.45em, first-line-indent: 0pt)
      #text(font: ("Times New Roman",), size: 13.5pt, fill: rgb("#dbe8f2"))[Embedded System Design]
      #v(0.5mm)
      #text(font: ("Times New Roman",), size: 11.5pt, fill: rgb("#b8cfe0"))[Embedded Systems Foundations of Cyber-Physical Systems, and the Internet of Things]
      #v(1.5mm)
      #text(size: 10pt, fill: rgb("#9dbbd0"))[Fourth Edition · Springer 2021]
    ]
    #v(1fr)
    #text(size: 13pt, fill: rgb("#eef4f9"))[Peter Marwedel　著]
    #v(2mm)
    #text(size: 9.5pt, fill: rgb("#a9c3d6"))[TU Dortmund University, Germany]
    #v(9mm)
    #text(size: 12pt, fill: rgb("#e0a45c"))[坟头草　译]
  ]
})

// ==================== 扉页 ====================
#pagebreak()
#set page(header: none, numbering: none, margin: (x: 22mm, y: 26mm))
#align(center)[
  #v(26mm)
  #text(font: ("Times New Roman", "Noto Serif SC"), size: 30pt, weight: "bold", fill: accent)[嵌入式系统设计]
  #v(3mm)
  #text(font: ("Times New Roman", "Noto Serif SC"), size: 16pt, fill: luma(52))[信息物理系统基础与物联网]
  #v(8mm)
  #text(font: ("Times New Roman",), size: 12pt, fill: luma(58))[Embedded System Design: Embedded Systems Foundations of Cyber-Physical Systems, and the Internet of Things]
  #v(26mm)
  #text(size: 13pt)[Peter Marwedel　著]
  #v(3mm)
  #text(size: 10pt, fill: luma(65))[Fourth Edition, Springer, 2021]
  #v(28mm)
  #text(size: 12pt, fill: luma(45))[坟头草　译]
]

// ==================== 版权与版本说明 ====================
#pagebreak()
#set page(header: none, numbering: "i", margin: (x: 22mm, y: 24mm))
#set par(first-line-indent: 0pt)
#v(18mm)
#text(font: ("Times New Roman", "Noto Serif SC"), size: 14pt, weight: "bold", fill: accent)[图书信息]
#v(3mm)
#line(length: 100%, stroke: 0.6pt + rule-gray)
#v(6mm)
#set text(size: 9.8pt)
#grid(columns: (auto, 1fr), column-gutter: 1.2em, row-gutter: 0.55em,
  [原书名], [Embedded System Design: Embedded Systems Foundations of Cyber-Physical Systems, and the Internet of Things],
  [作者], [Peter Marwedel（TU Dortmund University, Germany）],
  [版本], [Fourth Edition, Springer, 2021],
  [丛书], [Embedded Systems],
  [DOI], [https://doi.org/10.1007/978-3-030-60910-8],
  [许可], [Creative Commons Attribution 4.0 International（CC BY 4.0）开放获取],
  [中译书名], [嵌入式系统设计：信息物理系统基础与物联网],
  [译者], [坟头草],
)
#v(10mm)
#text(size: 9.6pt, fill: luma(60))[
  本书原著由 Springer Nature Switzerland AG 于 2021 年出版，以 CC BY 4.0 许可开放获取。中译本在保留原著章节结构、术语体系与引用编号的基础上译成中文，并按中文阅读习惯重新排版；所有图示、表格、公式与参考文献均依据原著整理或重绘。原著中图片与第三方材料的版权归各原权利人所有。中译本中的错误与疏漏由译者负责。
]
#v(6mm)
#text(size: 9.2pt, fill: luma(75))[
  原著引用格式与章节编号均保留不变。正文中的方括号编号（如 [303]）对应书末“参考文献”中的同号条目。图、表、公式与定义按原书章号编号，便于对照原著阅读。
]

// ==================== 前言 ====================
#pagebreak()
#set page(header: none, numbering: "i", margin: (inside: 2.05cm, outside: 1.75cm, top: 2.15cm, bottom: 1.95cm))
#set par(first-line-indent: (amount: 2em, all: true), leading: 0.85em, spacing: 0.8em, justify: true)

#heading(level: 1)[前言]

== 为什么应该读这本书？

在本书写作的 2020 年，所谓的智能系统正越来越多地进入人们的生活。这类系统利用计算机及其他形式的信息与通信技术（ICT）为人类提供服务，其中部分还采用了各种人工智能（AI）。例如，近年推出的汽车越来越具备自动驾驶能力。在航空电子和轨道交通领域，无人驾驶运输已经实现或即将成为现实。电网正变得更加智能，建筑也是如此。所有这些系统都建立在 ICT 与物理系统相结合的基础之上，这种结合称为信息物理系统（CPS）。这类系统可以定义为“由计算组件和物理组件协同构成并依赖这种协同运作的工程系统”[412]。由于物理世界与信息世界之间存在直接接口，信息物理系统必须是可信的。

物理世界在相关术语“物联网”（IoT）的定义中也扮演着关键角色，其中物理世界被称为“物”。物联网“描述了……各种设备……能够相互交互和协作，以达到共同目标”[185]。物联网应用的例子包括传感器网络，以及可以借助 GPS 信息重新回收的电动自行车。

CPS 和 IoT 这两个术语都概括并扩展了较早的“嵌入式系统”（ES）一词。嵌入式系统是嵌入到封闭产品中的信息处理系统 [371]。与“嵌入式系统”相比，CPS 和 IoT 更强调物理对象，例如汽车、飞机或智能设备。

嵌入式系统以及相应地信息物理系统可用性的急剧上升，早在 2001 年就已被预测：“信息技术（IT）正处于又一次革命的前夜。……由嵌入式计算机组成的网络系统……有可能从根本上改变人们与环境交互的方式：它们把一系列设备和传感器连接起来，使信息能够以前所未有的方式被采集、共享和处理……其在社会中的广泛使用……很可能使信息革命以往的里程碑相形见绌。”这段来自美国国家研究委员会报告 [410] 的引文，非常生动地描述了信息技术在嵌入式系统中的巨大影响。这场革命已经产生了重大影响，并且仍在继续。

普适计算与泛在计算、环境智能以及“工业 4.0”等术语，也都在指信息技术所引发变化的巨大影响。

嵌入式/信息物理系统与物联网的这种重要性，目前在许多现有课程体系中尚未得到很好的体现。然而，设计上述系统需要超越传统学科边界的跨学科知识与技能。由于相关领域非常广泛，获得这样一种宽广知识的概览相当困难。本书旨在帮助读者从相关领域的核心内容入手获取知识。确定这一知识核心本身已是一项挑战。本书希望在这种情形下提供一种解决之道：它为这类系统的第一门课程提供材料，并概述将 ICT 与物理对象集成的关键概念。书中既涵盖硬件方面，也涵盖软件方面。这与 ARTIST^[ARTIST 是欧洲嵌入式系统卓越网络的缩写（参见 http://www.artist-embedded.org 和 http://www.emsig.net）。] 的嵌入式系统课程指南是一致的：“嵌入式系统的开发不能忽视底层硬件特性。时序、存储器使用、功耗以及物理故障都很重要”[85]。

本书被设计为一本教科书。不过，本书提供的参考文献比一般教科书更多，并且有助于梳理该领域。因此，本书对教师和工程师也应有所帮助。对学生而言，丰富的参考文献有助于获取相关信息。

本书侧重于软件与硬件的基础。只有当特定产品和工具具有突出特性时才会提及。这同样符合 ARTIST 指南：“基础性知识如果在最初没有学过，在继续培训中确实很难真正掌握，我们必须重视它们”[85]。因此，本书超越了通过微控制器编程来教授嵌入式系统设计的层次。本书介绍嵌入式系统设计的基础，这些基础是设计 CPS 和 IoT 系统所必需的。通过这种方法，我们希望确保所讲授的内容不会很快过时。本书涵盖的概念应当在未来许多年内仍然具有意义。

本书在 ICT 相关工程课程体系中的定位在论文 [372] 中有详细说明。我们希望把该领域中最重要的主题彼此联系起来。这样就能避免 ARTIST 指南中提到的一个问题：“该领域的不成熟导致存在大量不同的工业实践，这常常源于文化习惯。……课程体系……集中于某一种技术，而没有呈现足够广阔的视角……结果，工业界很难找到受过充分训练、完全了解各种设计选择的工程师”[85]。

本书还应有助于弥合微控制器编程实践经验与更理论化问题之间的差距。此外，它应能激励学生和教师关注更多细节。本书对若干主题作了详细讨论，对另一些主题则只作简要介绍。这些简要章节的加入，是为了把若干相关问题置于全局背景中。此外，这种方式使教师能够在书中找到合适的衔接点，以添加自选的补充材料。凭借丰富的参考文献，本书也可以用作综合性教程，为延伸阅读提供指引。这些文献还可以激励读者在实验、项目和独立学习中充分利用本书，并成为研究的起点。

本书的范围包括规约技术、系统软件、应用映射、评估与确认、硬件组件、信息世界与物理世界之间的接口（即信息—物理接口，cyphy-interface），以及一些典型的优化与测试方法。本书从宽广的视角涵盖嵌入式系统及其与物理环境的接口，但无法覆盖所有相关领域。法律与社会经济方面、人机界面、数据分析、具体应用方面，以及对物理和通信的详细论述，都超出本书范围。对物联网的讨论则限于与嵌入式系统相关的领域。

== 谁应该读这本书？

本书面向以下读者：

#bullets((
  [计算机科学（CS）、计算机工程（CE）、电气工程（EE）专业的学生，以及其他信息与通信技术（ICT）相关领域、希望专攻嵌入式/信息物理系统或物联网的学生。本书适合已具备计算机硬件和软件基础知识的大三学生，也就是说，主要面向高年级本科生。^[这与 T. Abdelzaher 在 CPS 教育报告 [411] 中描述的课程体系一致。] 不过，如果嵌入式系统设计未列入本科培养计划，或者某些主题的讨论被推迟，本书也可用于研究生阶段。本书旨在为后续课程中更高级的主题打下基础。本书假定读者具备计算机科学基础知识；电气工程专业的学生可能需要补充阅读一些材料，才能完全理解本书内容。作为补偿，本书中的一些材料可能对电气工程学生来说已经熟悉。],
  [迄今从事系统硬件工作、需要更多转向嵌入式系统软件的工程师。本书应能提供足够的背景知识，以理解相关技术文献。],
  [希望在专注于具体研究领域之前，快速、广泛地了解嵌入式系统技术关键概念的博士生。],
  [为上述领域设计新课程体系的教授。],
))

== 本书与早期版本有何不同？

本书第一版于 2003 年出版。嵌入式系统领域发展迅速，出现了许多新成果，一些领域的侧重点也发生了变化。在某些情况下，需要对主题进行更详细的讨论。这些变化在 2007 年出版的德文第一版中已得到考虑，相应的更新也纳入了 2010 年底/2011 年初出版的第二版英文版。

在过去十年中，技术发生了更多变化：从单核系统明显转向多核系统；信息物理系统（CPS）和物联网（IoT）受到更多关注；功耗、热问题、功能安全和安保变得更加重要。总体而言，有必要出版本书的第三版。上述变化对第三版的若干章节产生了重大影响。该版纳入并联系了嵌入式系统中为 CPS 和 IoT 系统设计提供基础的那些方面。前言和引言经过重写以反映这些变化。规约与建模一章增加了偏微分方程和事务级建模（TLM）。本书在翻转课堂教学中的使用促使我们考虑更多细节，特别是规约技术。第三版的嵌入式系统硬件一章包括了多核、重写的存储器部分以及关于信息—物理接口的更多内容（包括脉宽调制 [PWM]）。现场可编程门阵列（FPGA）的描述得到更新，并简要加入了嵌入式系统安全问题。系统软件一章增加了嵌入式 Linux 一节以及关于资源访问协议的更多内容。在系统评估方面，新增了质量度量、安全/安保、能量模型和热问题等小节。该版对映射到执行平台一章进行了重构：引入了调度问题的标准分类，并增加了多核调度算法；删去了软硬件协同设计的描述。优化一章得到更新，图形也得到改进。此外还增加了习题（作业），并更清晰地区分了定义、定理、证明、代码和例子。

当前的第四版是首个以开放获取许可发布的版本。这一变化反映了通过互联网获取知识的重要性日益增加，其关键好处是学生可以免费使用这本教材。在准备第四版的过程中，第三版的所有章节都经过仔细审阅，并在需要时进行更新。还更正了第三版中发现的错误。弹跳球实验的描述得到扩展；功能安全与安保方面的内容经过重构；增加了更多与数据分析和人工智能相关的联系；参考文献得到更新；并尽可能澄清了作业（job）、任务（task）、线程（thread）与进程（process）之间的区别。对于这一版，本科课程通常难以在一学期内讲完整本书，教师可以选择适合本地需求和偏好的子集。

#v(0.3em)
#align(right)[
  #set par(first-line-indent: 0pt)
  德国，多特蒙德\
  Peter Marwedel\
  2021 年 1 月
]

// ==================== 致谢 ====================
#pagebreak()
#heading(level: 1)[致谢]

本书以开放获取许可出版，得到了以下机构的支持：

#bullets((
  [多特蒙德信息学中心（Informatik Centrum Dortmund，ICD）e.V.],

))

Michael Engel 和 Heiko Falk 审校了本版。Michael Engel 在我们课程的多次迭代中提供了宝贵帮助，包括制作了现在可在 YouTube 上观看的视频。

本书包含了许多受资助研究项目的成果。作者特别感谢德国研究基金会（DFG）对合作研究中心 SFB 876 的支持，对研究资助项目 Ma 943/10（FEHLER）以及该机构更早资助项目的支持，并感谢欧洲委员会对项目 MORE、Artist2、ArtistDesign、Hipeac(2)、PREDATOR、MNEMEE 和 MADNESS 的资助。这些项目为本书第三版和第四版的写作提供了极好的环境。Synopsys® Inc. 提供了对其 Virtualizer™ 虚拟平台的访问。

作者感谢以下同事提供的提示和材料：R. Dömer、D. Gajski、N. Dutt（加州大学欧文分校）、A. B. Kahng、R. Gupta（加州大学圣迭戈分校）、W. Kluge、R. von Hanxleden（基尔大学）、P. Buchholz、M. Engel、H. Krumm、O. Spinczyk（多特蒙德工业大学）、W. Müller、F. Rammig（帕德博恩大学）、W. Rosenstiel（蒂宾根大学）、L. Thiele（苏黎世联邦理工学院）、R. Wilhelm（萨尔兰大学）、G. C. Buttazzo（比萨大学）、H. Kopetz（维也纳工业大学）、J. P. Hayes（密歇根大学）以及 H. Takada（名古屋大学）。作者的博士生以及 David Hec、Thomas Wiederkehr、Thorsten Wilmer 和 Henning Garu 也提供了更正和贡献。当然，最终手稿中的所有错误和疏漏均由作者负责。

本书使用 LaTeX 排版系统并通过 TeXnicCenter 用户界面制作。图形使用 GNU Octave、xfig 图形编辑器的一个变体以及 PowerPoint® 生成。程序代码使用 Raph Levien、Kirill Tkachev、Michael Sharpe 和 mirabilos 设计的 Inconsolata zi4(varl,varqu) 字体包。作者感谢这些软件的作者对本工作的贡献。

作者同样感谢所有在本书写作期间耐心接受作者额外工作量以及由此导致的可支配时间减少的人。

// ==================== 作者简介 ====================
#pagebreak()
#heading(level: 1)[作者简介]

Peter Marwedel 出生于德国汉堡。他于 1974 年和 1987 年分别在基尔大学（德国）获得物理学自然科学博士学位（Dr. rer. nat.）和计算机科学任教资格（Dr. habil.）。1974 年至 1989 年，他在基尔大学计算机科学与应用数学研究所任教。自 1989 年起，他担任多特蒙德工业大学教授。1989 年至 2014 年，他在计算机科学系担任嵌入式系统讲席教授。他担任多特蒙德信息学中心（一家专门从事技术转移的本地公司）的主席。他曾于 1985/1986 年任帕德博恩大学客座教授，1995 年任加州大学欧文分校客座教授。1992 年至 1995 年，他担任计算机科学系主任，并担任欧洲嵌入式与实时系统卓越网络 ArtistDesign 的集群负责人。2015 年之前，他担任资源受限机器学习合作研究中心 SFB 876 的副主席。^[参见 http://www.sfb876.tu-dortmund.de。] 他于 1975 年开始从事高层综合研究（在 MIMOLA 项目背景下），并专注于超长指令字（VLIW）机器的综合。后来，他把嵌入式处理器的高效编译纳入研究范围，重点是可重定向性、存储器体系结构以及最坏情况执行时间优化。他的研究范围还包括处理器自测试程序综合、自动并行化、可靠计算、基于多媒体的教学、信息物理系统以及多核系统上的统计优化。他重视教学，由此产生了本教材、相应的 YouTube 视频、暑期学校讲座及其他教学活动。他于 2003 年获得所在大学的教学奖。

他是 IEEE 和 DATE Fellow，还获得了 ACM SIGDA 杰出服务奖、EDAA 终身成就奖和 ESWEEK 终身成就奖。

他已婚，有两个女儿和一个儿子。他的爱好包括徒步、摄影、骑自行车和模型铁路。

#v(0.3em)
#set par(first-line-indent: 0pt)
电子邮箱：peter.marwedel\@tu-dortmund.de\
网址：http://ls12-www.cs.tu-dortmund.de/~marwedel ，https://www.marwedel.eu/peter

// ==================== 常用数学符号 ====================
#pagebreak()
#heading(level: 1)[常用数学符号]

由于本书涉及许多领域，同一符号被用于不同目的的风险很高。因此，符号的选择尽量降低混淆风险。本表旨在帮助保持记号的一致性。

#block(width: 100%)[
  #set text(size: 8.7pt)
  #set par(first-line-indent: 0pt, leading: 0.66em, justify: false)
  #grid(
    columns: (auto, 1fr, auto, 1fr),
    column-gutter: (0.35em, 1.1em, 0.35em, 0.5em),
    row-gutter: 0.32em,
    align: (left + top, left + top, left + top, left + top),
    [$a$], [权重], [$a$], [分配],
    [$A$], [可用性（→可靠性）], [$A$], [面积],
    [$A$], [安培], [$b..$], [通信带宽],
    [$B$], [通信带宽], [$bold(c)$], [Petri 网的特征向量],
    [$c_p$], [比热容], [$c_v$], [体积热容],
    [$C_i$], [执行时间], [$C$], [电容],
    [$C$], [Petri 网条件集合], [$C_"th"$], [热容],
    [$degree C$], [摄氏度], [$d_i$], [绝对截止时间],
    [$D_i$], [相对截止时间], [$e(t)$], [输入信号],
    [$e$], [欧拉数（≈2.71828）], [$E$], [能量],
    [$E$], [图的边], [$f$], [频率],
    [$f(dot)$], [一般函数], [$f$], [概率密度],
    [$f_i$], [任务/作业 $i$ 的完成时间], [$F$], [概率分布],
    [$F$], [Petri 网的流关系], [$g$], [重力],
    [$g$], [运算放大器增益], [$g(t)$], [信号],
    [$G$], [图], [$h$], [高度],
    [$h(t)$], [信号], [$i$], [索引、任务/作业编号],
    [$I$], [电流], [$j$], [索引、相关任务/作业编号],
    [$J$], [作业集合], [$J$], [焦耳],
    [$J_j$], [作业 $j$], [$cal(J)$], [抖动],
    [$k$], [索引、处理器编号], [$k$], [玻尔兹曼常数（≈1.3807×10⁻²³ J/K）],
    [$K$], [开尔文], [$l$], [处理器编号],
    [$l_i$], [任务/作业 $i$ 的松弛度], [$L$], [处理器类型],
    [$L$], [导体长度], [$L_i$], [任务 $tau_i$ 的迟到量],
    [$L_max$], [最大迟到量], [$m$], [处理器数量],
    [$m$], [质量], [$m$], [米],
    [$m$], [毫（前缀）], [$M$], [Petri 网的标识],
    [$M S_max$], [完工时间], [$n$], [索引],
    [$n$], [任务/作业数量], [$N$], [网],
    [$NN$], [自然数集], [$O(dot)$], [兰道尔记号],
    [$p_i$], [任务 $tau_i$ 的优先级], [$p_i$], [Petri 网库所 $i$],
    [$P$], [功率], [$P(S)$], [信号量操作],
    [$Q$], [分辨率], [$Q$], [电荷],
    [$r_i$], [任务/作业 $i$ 的释放时间], [$R$], [可靠性],
    [$R_"th"$], [热阻], [$RR$], [实数集],
    [$s$], [时间索引], [$s$], [恢复系数],
    [$s_j$], [任务/作业 $j$ 的起始时间], [$s$], [秒],
    [$S$], [状态], [$S$], [信号量],
    [$S$], [调度], [$S_j$], [存储器 $j$ 的大小],
    [$t$], [时间], [$t_i$], [Petri 网的变迁 $i$],
    [$T$], [周期], [$T_i$], [任务 $tau_i$ 的周期],
    [$u_i$], [任务 $tau_i$ 的利用率], [$U..$], [利用率],
    [$U_max$], [最大利用率], [$v$], [速度],
    [$V$], [图的节点], [$V$], [电压],
    [$V$], [伏特], [$V_t$], [阈值电压],
    [$V(S)$], [信号量操作], [$V$], [体积],
    [$w(t)$], [信号], [$W(p, t)$], [Petri 网中的权重],
    [$W$], [瓦特], [$x$], [输入变量],
    [$x(t)$], [信号], [$X..$], [决策变量],
    [$y(t)$], [信号], [$Y..$], [决策变量],
    [$z(t)$], [信号], [$Z$], [计时器],
    [$Z$], [高阻态], [$ZZ$], [整数集],
    [$alpha..$], [实时演算中的到达曲线], [$alpha$], [翻转活动性],
    [$alpha$], [Pinedo 三元组第一分量], [$beta..$], [实时演算中的服务函数],
    [$beta$], [Pinedo 三元组第二分量], [$beta$], [最大利用率的倒数],
    [$gamma..$], [实时演算中的工作负载], [$gamma$], [Pinedo 三元组第三分量],
    [$Delta$], [时间区间], [$theta$], [温度],
    [$kappa$], [热导率], [$lambda$], [失效率],
    [$pi$], [圆周率（≈3.1415926）], [$pi$], [处理器集合],
    [$pi_i$], [处理器 $i$], [$rho$], [质量密度],
    [$tau_i$], [任务 $tau_i$], [$tau$], [任务集合],
    [$xi$], [RM-US 调度的阈值],
  )
]

// ==================== 目录 ====================
#pagebreak()
#set page(numbering: "i")
#heading(level: 1, outlined: false, bookmarked: true)[目　录]
#block[
  #set text(size: 9.7pt)
  #set par(first-line-indent: 0pt, leading: 0.62em, justify: false)
  #show outline.entry: set block(above: 0.3em, below: 0.3em)
  #outline(title: none, depth: 2)
]

// ==================== 正文 ====================
#pagebreak()
#set page(numbering: "1", header: context {
  let p = counter(page).get().first()
  let hs = query(heading.where(level: 1))
  let cur = hs.find(h => h.location().page() == here().page())
  let before = hs.filter(h => h.location().page() < here().page())
  if cur != none or before.len() > 0 or p > 1 {
    let name = if cur != none { cur.body } else if before.len() > 0 { before.last().body } else { [嵌入式系统设计] }
    set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.9pt, fill: ink-soft)
    grid(
      columns: (1fr, auto),
      align(left)[嵌入式系统设计：信息物理系统基础与物联网],
      align(right)[#name],
    )
    v(-3pt)
    line(length: 100%, stroke: 0.4pt + rule-gray)
  }
})
#counter(page).update(1)
#set par(first-line-indent: (amount: 2em, all: true), leading: 0.85em, spacing: 0.8em, justify: true)

#include "chapters/ch01.typ"
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"
#include "chapters/ch08.typ"
#include "chapters/appendices.typ"
#include "chapters/references.typ"
