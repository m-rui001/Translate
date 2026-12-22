#import "../template.typ": *

// 本地辅助：图 2 中带左侧括号的紧凑 f-结构块
#let fbox(body) = block(
  stroke: (left: 0.65pt + luma(45)),
  inset: (left: 0.25em, y: 0.03em),
  body
)

// 本地辅助：生成一个 f-结构块；rows 为 (属性, 值) 二元数组
#let fnode(..rows) = fbox({
  set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.08em)
  set text(size: 6.1pt)
  grid(
    columns: (auto, auto), column-gutter: 0.38em, row-gutter: 0.32em,
    align: (left + top, left + top),
    ..rows.pos().map(r => {
      if type(r) == array and r.len() == 2 {
        (text(weight: "bold", size: 6.2pt, r.at(0)), r.at(1))
      } else {
        grid.cell(colspan: 2, r)
      }
    }).flatten()
  )
})

// 本地辅助：f-结构中的集合 { ... }
#let fset(..rows) = grid(
  columns: (auto, auto, auto), column-gutter: 0.1em,
  align: (left + top, left + top, left + top),
  text(size: 8pt)[{], fnode(..rows), text(size: 8pt)[}]
)

// 本地辅助：属性名前的灰色下标编号
#let na(n, label) = [#text(size: 4.9pt, fill: luma(115))[#n] #text(weight: "bold", size: 6.2pt, label)]

#chap(23, [计算实现与应用])
#byline[马丁·福斯特（Martin Forst）、特雷西·霍洛韦·金（Tracy Holloway King）]
#affil[马丁·福斯特：Cerence Inc.；特雷西·霍洛韦·金：Adobe Inc.]

#block(width: 100%, above: 0em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #set text(size: 8.4pt, fill: luma(85))
  Martin Forst & Tracy Holloway King. 2023. Computational implementations and applications. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 1083–1123. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185986.
]

#sec[引言]

LFG 的计算实现是由带 LFG 标注的 c-结构规则和词汇条目组成的计算机程序。LFG 从设计之初就被定位为具有计算可处理性，并且在多种语言的宽覆盖语法实现方面有着深厚的历史积累。与理论 LFG 一样，已实现的语法主要关注 c-结构和 f-结构，但由其生成的 f-结构被用作语义和抽象知识表示的输入；部分工作还着重于形态信息和音系信息以及论元结构的整合。从理论语言学的角度看，已实现的语法使语言学家能够检验各种分析，并观察语法不同部分之间的相互作用。从应用的角度看，机器翻译和问答等应用充分利用了抽象的 f-结构，以及 LFG 语法进行解析、生成和检测（不）语法性的能力。

解析时，这些程序以自然语言句子为输入，输出 c-结构和 f-结构，可能还输出语义等其他投射；生成时，它们以 f-结构为输入，生成合乎语法的自然语言句子。与理论 LFG 一样，这些已实现的语法遵守 LFG 的基本前提，如完整性、连贯性和唯一性。#footnote[这与那些生成类 f-结构表征但不使用 LFG 原理或机制的方法形成对比。参见第 3 节和 Cahill et al. 2002。] LFG 从设计之初就被定位为具有计算可处理性，并且在多种语言的宽覆盖实现方面有着深厚的历史积累，这主要归功于建立在 XLE 语法开发平台（Crouch et al. 2011）之上的 ParGram 项目（Butt, King, et al. 1999）。

语法工程（grammar engineering）涉及实现由语言学动机驱动的语法，以便能够处理自然语言话语和文本，生成深层的句法结构，有时还有语义结构。与理论 LFG 一样，已实现的语法主要关注 c-结构和 f-结构。所得的 f-结构已被广泛用作语义和抽象知识表示的输入。其他工作则关注形态信息和音系信息的整合以及论元结构，但总的来说，这些领域一直落后于理论文献中的提议。此外，已实现的 LFG 语法还被用于创建大规模树库和依存库，把一批句子语料映射到一组 f-结构或相关依存结构上。

我们首先介绍 LFG 的计算实现，展示具体的平台，并涉及核心组件、语法开发工具、模块化和运行时性能等方面（第 1 节）。然后讨论其对理论问题的启示（第 2 节）以及 ParGram 语法资源（第 3 节）。最后概述 LFG 已实现语法的现有应用与潜在应用（第 4 节）。

#sec[计算实现]

LFG 语法的计算实现聚焦于带标注的短语结构规则和词汇条目。这些实现致力于生成高质量的 f-结构，因为大多数应用都以 f-结构作为输入（第 4 节）。本节先介绍支持 LFG 实现的主要平台，然后概述这些平台所提供的核心组件，接着介绍一些具体的语法开发工具。最后讨论两个计算概念：模块化与性能。

#subsec[平台]

自从 LFG 作为一个语法框架诞生以来，已经出现了若干旨在大致按照 LFG 形式体系处理文本的平台。这些平台涵盖了从硕士项目（Minos 2014）和入门级的法语实现（Zweigenbaum 1991），到由工业界资助、持续活跃开发了二十多年的语法开发与处理平台——施乐语言环境（Xerox Linguistic Environment，XLE）。在适用范围和技术成熟度上介于两者之间的，是学术研究机构开发的系统，特别是 XLFG、SxLFG 和自由语言环境（Free Linguistic Environment，FLE）。许多系统的活跃开发已较为有限：如需了解当前状态和文档，应咨询各平台的所有者。

#subsubsec[XLFG 与 Elvex]

XLFG（Clément & Kinyon 2001）是一个解析平台，最初是为教学目的而实现的。#footnote[XLFG 可从 http://www.xlfg.org 获取。] 它已被用于验证处理多种语言现象的若干提议的可靠性（第 2 节），例如轭式搭配（zeugma）、小品词动词以及非成分并列（Clément 2019）。

XLFG 使用 Earley 解析器（Earley 1970）进行上下文无关解析，然后在紧缩的 c-结构表征上求解 f-结构约束（Maxwell & Kaplan 1989, 1993）。它以已分词的句子作为输入，并使用全词形词典进行词汇查找（第 1.2 节）。XLFG 不便于使用外部组件（如有限状态转换器）来执行分词或形态分析之类的预处理任务（第 1.2 节）。它主要被应用于解析法语和英语，即把法语或英语文本分析为 f-结构。最近，人们开始为生成器（即把 f-结构映射为文本）开展工作，使用 XLFG 风格的语法从 f-结构生成表层实现形式。这个生成器名为 Elvex。#footnote[Elvex 可从 https://github.com/lionelclement/Elvex 获取。]

#subsubsec[SxLFG]

SxLFG（Boullier & Sagot 2005）也是在 Lionel Clément 的参与下开发的，但主要作者是 INRIA 的 Pierre Boullier 和 Benoît Sagot。SxLFG 的首要关注点是大规模语料的深度非概率解析（Sagot & Boullier 2006），它采用稳健性技术来处理那些无法生成跨越整个句子的 c-结构的输入句子。其底层的上下文无关解析器是 SYNTAX 项目的 Earley 解析器。与 XLFG 和 XLE 一样，SxLFG 在紧缩的 c-结构表征上求解 f-结构约束。曾与 SxLFG 广泛配合使用的法语宽覆盖 LFG 实现包含一个大型法语全词形词典 Lefff 2（Sagot et al. 2006）。与 XLFG 一样，SxLFG 不便于使用外部组件（如有限状态转换器）来执行分词或形态分析之类的预处理任务（第 1.2 节）。SxLFG 是为解析而开发的，生成不在其范围之内。

#subsubsec[XLE（及作为前身的 GWW）与 XLE-Web]

施乐语言环境（Xerox Linguistic Environment，XLE）由施乐帕洛阿尔托研究中心（Palo Alto Research Center，PARC）的自然语言理论与技术（NLTT）小组开发。它最初是用 C 语言对早期用 Lisp 实现的语法编写者工作台（Grammar Writer’s Workbench，GWW；Kaplan & Maxwell 1996）的重新实现；GWW 至今仍可使用。十多个语言的 LFG 实现的开发曾由多个学术和工业团队使用 XLE 完成（参见第 3 节关于 ParGram 项目的介绍）。在 Powerset 搜索引擎中，XLE 与定制的宽覆盖英语语法结合使用，用于解析英语维基百科（Kaplan 2009）。

XLE 主要用于解析，但它包含一个生成器，能够高效地从 f-结构乃至紧缩的 f-结构图表生成表层实现形式（Maxwell 2006）。凭借这种双向能力，它支撑了机器翻译和句子压缩等应用（第 4 节），并曾被用于随机实现排序的研究项目（Cahill & Forst 2009）。

从一开始，XLE 就设计为使用有限状态转换器完成（去）分词以及形态分析与生成等低层处理步骤（第 1.2 节）。其接口可以直接配合施乐有限状态转换器格式的转换器使用，包括从 Foma 有限状态转换器转换而来的转换器；而且只需相对较少的编程工作，就能把其他外部组件集成到 XLE 语法中（例如，参见 Fang & King 2007 关于把非有限状态的中文分词器集成到 XLE 中文语法中的工作）。

除了从 c-结构到 f-结构的 𝜙 投射之外，XLE 解析器还支持从这两种表征中的任一种出发的进一步投射。其中之一是最优性结构（optimality structure），它以硬编码方式依据最优性标记来引导解析和生成过程（第 1.5 节）。把最优性标记用作一种稳健性机制，是 XLE 的众多扩展之一，这些扩展源于 PARC 小组与其 ParGram 伙伴的共同努力。

解析器和生成器的其他扩展旨在降低延迟，以及对（前 n 个）解析结果或实现形式进行排序。对于前者，最著名的机制是 c-结构剪枝（Cahill et al. 2008）。c-结构剪枝依赖以（部分）成分括号标注的语料数据，学习在计算代价高昂的 f-标注求解之前剔除极不可能的 c-结构。对于后者，XLE 中提供了一个组件，用于训练#footnote[训练数据由带标注括号的句子组成，这些数据可以从树库中导出，也可以手工创建（Riezler et al. 2002）。]和运用基于种类繁多的特征的最大熵模型（Riezler et al. 2002）。

除了解析器和生成器之外，XLE 还包含一个项重写（term-rewriting）组件。该组件最初是为基于转换的机器翻译开发的，但已被用于许多其他用途：识别并删除 f-结构中那些删除后不会太大幅改变对应句子意义的修饰语（Riezler et al. 2003）；树库（Rosén 2023 [本卷]）从一种依存导向格式向另一种格式的转换（Forst 2003）；f-结构的进一步规范化及/或语义表征的构造（Crouch & King 2006, Bobrow et al. 2007）；为解析排序（Forst 2007）和实现排序（Cahill & Forst 2009）提取特征。

目前，XLE 既被 ParGram 倡议（第 3 节）的学术成员使用，也被独立研究者使用。通过 XLE-Web，人们可以在线使用多种语言的 LFG 实现；XLE-Web 是卑尔根大学开发的 XLE 网页界面，同时也是该校开发的 INESS 基础设施的一部分（Rosén et al. 2009, 2012）。关于使用 INESS 进行解析库建设以及 LFG 解析库的更一般用途，详见 Rosén 2023 [本卷]。XLE 可免费用于非商业性研究用途。#footnote[XLE 可从 https://ling.sprachwiss.uni-konstanz.de/pages/xle/redmine.html 获取。] 超出这一范围的使用需要与 PARC 和施乐签订许可协议。

#subsubsec[FLE]

自由语言环境（Free Linguistic Environment，FLE）（Ćavar et al. 2016）旨在创建一个面向 LFG 的语法开发与解析环境，其许可证限制比 XLE 更宽松。它用 C++ 实现，使用与 XLE 相同的语法语法（grammar syntax），但采用 Apache 2.0 许可证。除 XLE 的上下文无关语法格式外，它还支持两种概率上下文无关语法格式。对于分词和形态分析，FLE 提供了到 Foma 转换器的接口。#footnote[Foma 支持导入和导出 XFST 格式，XFST 也支持 Foma 转换器。] FLE 尽可能使用开源组件。FLE 提供了基本的解析功能，但不包含能够为输入 f-结构生成表层字符串的生成器。#footnote[FLE 可从 https://gorilla.linguistlist.org/fle/ 获取。]

#subsec[核心组件]

上述 LFG 系统允许语法编写者使用与理论 LFG 类似的带标注短语结构规则和词汇条目来实现 LFG 语法。主要区别在于格式使用了更易于输入的变体，例如用 `^` 和 `!` 替代 ↑ 和 ↓ 之类的符号。

#ex(1)[
  #grid(columns: (auto, 1fr), column-gutter: 0.8em, row-gutter: 0.55em, align: (left + top, left + top),
    [理论记法：],
    [#grid(columns: (auto, auto, 1fr), column-gutter: 0.7em, row-gutter: 0.3em, align: (left + top, center + top, left + top),
      [#box[$"S" arrow.r$]], [NP], [VP],
      [ ], [#box[$(arrow.t "SUBJ") = arrow.b$]], [#box[$arrow.t = arrow.b$]]
    )],
    [实现（XLE 系统）记法：],
    [#grid(columns: (auto, 1fr), column-gutter: 0.7em, row-gutter: 0.3em, align: (left + top, left + top),
      [S -->],
      [NP: (^ SUBJ)=!; \ VP: ^=!.]
    )]
  )
]

#subsec[预处理]

为了实现一个 LFG 语法，必须先对待解析的文本进行预处理。预处理至少包含一个分词器（tokenizer），它把文本切分为词元（即词），并在必要时规范化大小写（例如，在英语中把句首大写的词转为小写，除非它们是专有名词）。这些规范化后的词元随后在词典中查找。已实现的词典与理论词典类似，由词、其词性以及 pred、case、number 等 f-结构标注组成。这些信息通过带标注的 c-结构规则整合进语法，与理论 LFG 中相同。许多实现还集成了一个形态分析器，把词的屈折形式与其词元（lemma）及形态信息关联起来。使用形态分析器时，文本先经过分词和大小写规范化，然后交由形态分析处理。形态分析的输出（词元和形态标签）再在词典中查找。这简化了词典：词典只需包含词元和形态标签，而不必包含所有屈折形式。这些形态分析器通常是有限状态转换器（finite-state transducer，FST；Beesley & Karttunen 2003），可同时用于解析和生成。#footnote[解析是从字符串（例如自然语言句子）到 c-结构和 f-结构的过程。生成是从 f-结构到自然语言字符串的过程。大多数理论 LFG 关注解析，尽管有些论述，尤其是 OT-LFG 的论述（参见 Sells 2001 中的论文），也讨论生成。] 关于使用 FST 为 LFG 语法进行预处理的更多细节，参见 Kaplan et al. 2004 和 Bögel et al. 2019；关于在 LFG 语法中整合外部开发的形态分析器和词典，参见 Kaplan & Newman 1997。

一个给定的屈折形式可能有多种形态分析。通常，所有分析都会作为输入提供给 LFG 语法，然后通过 c-结构规则和 f-结构约束来排除在该句子语境中不可行的分析（例如图 1 中 dogs 的动词分析）。使用词性（PoS）标注器进行预处理时，会给每个词标上其词性，如例 (2) 所示。这一信息可用于剪除部分形态分析，从而约束在句子上构建的 c-结构。由于即使对编辑良好的文本，词性标注器也并不完美，因此只保留某些标签，或在找不到分析时使用回退技术。关于把词性标注器整合进 LFG 及其他符号语法的更多细节，参见 Kaplan & King 2003 和 Dalrymple 2006。

#figblock(1, [预处理示例：分词与形态分析], [
  #align(center)[
    #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 1.2em, row-gutter: 0.28em, align: (left + top, left + top, left + top, left + top, left + top),
      [原文：], [Dogs], [barked], [.], [ ],
      [分词：], [Dogs], [barked], [.], [ ],
      [ ], [dogs], [ ], [ ], [ ],
      [形态分析：], [dog +Noun +Pl], [bark +Verb +Past], [. +Punct], [ ],
      [ ], [dog +Verb +3Sg], [ ], [ ], [ ]
    )
  ]
])

#ex(2)[
  Dogs/Noun barked/Verb and/Conj the/Det cat/Noun left/Verb ./Punct
]

#subsec[投射]

理论 LFG 提出了超出原有词典、c-结构和 f-结构的投射。这些投射的确切数量和组合是一个激烈争论的话题（Belyaev 2023 [本卷]）。它们包括：用于在词典中映射底层论元结构与语法功能的词汇映射理论（Lexical Mapping Theory，LMT）（Findlay et al. 2023 [本卷]）；音系与韵律投射（Bögel 2023 [本卷]）；语义与语义结构（Asudeh 2023 [本卷]）；以及用于语篇功能信息的信息结构（Zaenen 2023 [本卷]）。大多数 LFG 已实现语法并不包含这些附加投射，因为对于其所针对的应用而言，f-结构已经足够。即使包含其他投射，它们在格式以及投射或派生方式上也往往与理论中的对应物不同。主要被纳入的附加组件是语义组件。该组件基于 f-结构，通常不是一种投射，而是一个独立的后处理步骤，尽管在其发展的某些阶段，挪威的 ParGram 语法 NorGram（Dyvik et al. 2016, 2019）曾包含一个语义投射（Halvorsen 1983, Kaplan 1987, Halvorsen & Kaplan 1995），其表征采用最小递归语义（Minimal Recursion Semantics；Copestake et al. 2005）。语义组件包括 Glue 语义（Dalrymple et al. 1993, Meßmer & Zymla 2018）和有序重写规则（Crouch & King 2006）。有序重写规则已被扩展为抽象知识表示（Bobrow et al. 2007）。基于 XLE 的实现还曾用于形态结构（Butt et al. 1996）以及韵律结构和信息结构（Butt & King 1998），尽管这些都没有用于大规模语法。它们反而专注于检验理论假设，并确定不同语法组件之间的复杂相互作用（第 2 节）。LMT 缺乏实现，导致土耳其语和乌尔都语这类形态丰富语言的解析出现问题，其中被动构式与使役构式之间的相互作用在 LFG 实现中不易刻画（第 2 节；Çetinoǧlu et al. 2009）。

#subsec[歧义]

已实现的语法通常包含处理歧义的组件（参见第 1.5 节）。围绕歧义管理有三大方面：高效计算所有分析；紧凑表示歧义；消解歧义，使其无需被计算和表示。前两个方面在 Kaplan & Wedekind 2023 [本卷] 和 Rosén 2023 [本卷] 中讨论。语法编写者可以控制的组件包括：通过词性标注器和命名实体识别系统进行预处理，利用最优性理论标记偏好某些构式，以及对分析进行随机排序。

#subsec[配置]

在已实现的语法中，需要确定使用哪些组件（例如哪个分词器、形态分析器、词典以及哪些带标注的 c-结构规则），这必须在配置中加以规定（关于在 XLE 中如何完成，参见 Crouch et al. 2011）。这些配置可以有默认值，例如一个只在空格处切分句子、不处理大小写或标点的分词器；但大规模语法需要针对特定语言、往往还针对特定文本类型（例如报纸文本、推文）定制的组件。此外，为了便于快速扩展到可能包含新词汇和不寻常构式的特定应用，这些配置允许语法编写者指定在标准基础语法之上增补或覆盖的词典和规则（King & Maxwell 2007）。例如，为了解析英语生物学术论文，可以在标准书面英语语法中加入生物学术语的专用词典以及针对章节标题的专用 c-结构规则。

#subsec[语法开发工具]

为了帮助语法编写者管理大规模、宽覆盖的 LFG 语法，需要标准软件开发工具的专用变体。这些语法开发工具是任何 LFG 平台的一部分（第 1.1 节）。本章通篇使用 XLE（Crouch et al. 2011）中的例子，它是最广泛采用的 LFG 语法开发框架，并在 ParGram 项目中使用（第 3 节）。

#subsubsec[语法编写者界面]

用于创建 LFG 实现的语法开发工具，为创建带 LFG 功能标注的 c-结构规则和词典条目提供便利。有些平台，例如施乐的 Grammar Writer’s Workbench 和 XLFG，为规则和词典条目提供专门的界面。其他平台，例如 XLE，则使用 Emacs 或基于 Eclipse 的 eXLEpse（Rädle et al. 2011）之类的编辑器。这些界面提供了一种方式，可以把规则（即语法）应用于给定的输入字符串，并以人类可读和机器可读的格式输出 c-结构和 f-结构图。它们通常还提供工具来帮助调试问题，例如为什么一个良构的输入句子得不到分析，或者为什么分析不正确。

#subsubsec[宏与模板]

由于语法工程师希望高效地编码词典条目和语法规则中反复出现的模式，一些平台支持额外的记法。例如，XLE 支持正则表达式宏，它们可以展开为从一小段 f-标注到整条规则之间的任何内容；还支持 f-标注模板，例如允许对任意 c-结构范畴进行同类并列。在各种语言和领域的并行 LFG 实现之间共享模板定义，极大地有助于遵循商定的 f-结构约定（King et al. 2005）。例如，凡是在名词上指派数特征的地方都使用模板 number，就能确保始终使用同一个属性（例如 numb），并且以后若要改用另一个属性名（例如用 num 代替 numb），只需在一处修改。关于宏和模板在理论 LFG 中的作用，参见第 2 节。

#subsubsec[特征表与特征空间]

在像 LFG 这样具有无类型属性—值矩阵的语法形式体系中，严格来说并不需要声明 f-结构以及其他可能表征层级中所用属性的合法值。然而，从工程的角度看，确保只使用合法值是非常可取的；这样就能轻易发现由于拼写错误导致的意外偏差（Crouch & King 2008）。在开发多种语言的并行 LFG 实现（如 ParGram，第 3 节）时，对遵循一套约定的需求更为迫切。因此，XLE 支持特征声明，规定语法中允许使用的所有特征（即属性）及其值。可以组合多个特征声明，以检查语法代码是否遵守它们。在 ParGram 中，每个语法都把公共特征声明与一个语言特有的声明结合起来；后者增加额外的语言特有特征，并规定允许哪些值子集，例如英语中删除了 num 属性的 dual 值。

#subsubsec[作为测试套件的树库]

树库，尤其是 f-结构库（Rosén 2023 [本卷]），可以用作语法覆盖范围的详细、LFG 特有的测试套件。创建树库会凸显语法中缺失的构式和词汇。基于 INESS 的 Parsebanker（Rosén 2023 [本卷]）提供了基础设施，通过利用 c-结构和 f-结构判别式（Rosén et al. 2007）从 XLE 分析中快速挑选最佳解析。这些判别式作为解析库建设的一部分被保存下来，以便在语法演进时快速更新。随后对语法进行增强以处理这些情况，再用更新后的语法重新解析树库，并检查新版本的树库。这既有助于改进覆盖范围，也有助于确保语法的修改不会破坏以前已覆盖的构式。这种方法已被广泛用于挪威语（Dyvik et al. 2016）、波兰语（Patejuk & Przepiórkowski 2012）和沃洛夫语（Dione 2014）语法的开发。

#subsubsec[版本控制]

版本控制在软件开发中用于跟踪正在开发的软件的变化。与更广泛的软件开发一样，语法开发中的版本控制使语法编写者能够比较规则、词典条目或语法任何其他部分的两个版本，在需要时回退到之前的版本，并查看冲突的修改。版本控制系统还记录是谁做出了某项特定修改，这通过突出显示最近的修改（尤其是冲突的修改），使多人同时开发一个语法变得更加容易。据我们所知，eXLEpse（Rädle et al. 2011）是唯一一个支持多种版本控制系统的面向 LFG 的编辑器。由于 eXLEpse 基于 Eclipse，因此所有 Eclipse 版本控制插件都可以使用。不过，尽管 XLE 本身不提供版本控制系统，大多数大规模语法都使用标准的软件版本控制系统，如 SVN 或 Git。此外，提供已知可被语法解析的句子和分析进行回归测试，有助于确定新版本语法是否正常工作（Chatzichrisafis et al. 2007, de Paiva & King 2008）。

#subsubsec[文档]

与任何软件开发项目一样，记录已实现语法各个部分的功能十分重要。这采取词典和带标注短语结构规则中的注释形式，其中包括该部分语法能够解析的例句。Dipper 2003 设计了一个自文档化的语法系统，通过该系统，注释被抽取为规范的、独立的文档，以及该语法所覆盖构式的示例测试套件。

#subsec[模块化与系统集成]

LFG 是一种内在模块化的语言学理论，对词典、短语（成分）结构、功能结构、语义等具有不同的表征和组件。这一点在已实现的系统中得到突出体现，这些系统引入了另外两种模块化：语法组件的模块化（与语言学模块化相对应），以及这些组件内部的模块化（有助于更好的语法工程实践）。LFG 实现是软件系统，因此不同组件的模块化对于开发、扩展、维护和调试系统十分重要。本节描述语法组件的模块化如何帮助语法实现。

LFG 的一个核心信条是，语法的不同部分需要不同类型的表征。这在实现中得到了呼应：不同模块可以由不同的人创建，并使用不同类型的技术。与理论 LFG 一样，c-结构是一棵树，f-结构是一个属性—值矩阵，二者通过带标注的短语结构规则相关联。这些短语结构规则构成语法的一个模块。类似地，词典由词形、词性和 f-标注组成，它们构成另一个模块。这些词典可以为 LFG 语法专门定制，也可以从其他词汇资源转换而来（Kaplan & Newman 1997, Sheil & Ørsnes 2006, Przepiórkowski et al. 2014, Patejuk & Przepiórkowski 2014）。形态组件通常实现为有限状态转换器（Kaplan et al. 2004, Bögel et al. 2019），但也可以采用任何形式。#footnote[非 FST 的形态分析器在 XLE 中称为库转换器（library transducer）。] 例如，ParGram 中文语法使用了一个为 LFG 之外的目的而外部开发的、结合分词与词性标注的组件（Fang & King 2007）。语义的处理凸显了模块化的重要性：基于 LFG f-结构分析的语义表征有许多实现途径，包括把语义投射为属性—值矩阵（Halvorsen 1983, Halvorsen & Kaplan 1995, Asudeh 2006, Dyvik et al. 2016, 2019）、实现 Glue 语义（Dalrymple et al. 1993, Meßmer & Zymla 2018）以及使用有序重写规则（Crouch & King 2006）。如果没有模块化的系统，这种对刻画语义的最佳方式的探索将会十分困难。

在已实现的语法中保持模块化还有另外三个原因。第一，大规模语法通常有多位语法编写者。通过让词典、模板和带标注短语结构规则分别位于不同文件中，工作可以划分得使修改易于合并。为进一步帮助这一点，词典和短语结构规则通常由多个文件组成，例如词典可分为动词、封闭类词项和所有其他条目，短语结构规则可分为小句规则和名词性规则。第二，在更模块化的系统中，调试（即查找并修复语法中错误的过程）更为简单。通过让不同组件以及组件内的不同文件相互分离，语法的结构更易于看清，各条规则也更容易定位。测试套件（Chatzichrisafis et al. 2007, de Paiva & King 2008）的使用进一步有助于调试，其中包括基于语法规则注释中示例的测试套件（Dipper 2003）。即便实现了模块化，引入 OT 标记（第 1.5 节）仍会使调试更加复杂，因为某个分析可能由于与另一个分析竞争而无法浮现。第三个原因是，如第 1.2 节和第 1.3 节所述，除词典和带标注短语结构规则之外，LFG 实现还可以有分词器、形态分析器、模板、特征表等。这些通过配置文件组合在一起，配置文件编码了系统的不同模块及其相互作用方式。

#subsec[运行时性能]

当已实现的语法被用于检验语言学假设和分析（第 2 节）时，语法为句子提供分析的速度（即其延迟）通常并不重要。然而，几乎所有其他用途（第 4 节）都有延迟方面的考虑。LFG 实现提供了多种降低延迟的技术，有时以牺牲准确性和覆盖率为代价，例如可能会因为提前排除可能的结构而丢失某些分析（Kaplan et al. 2004）。LFG 语法的运行时性能有两个主要问题：歧义和延迟。这些考虑对解析和生成都适用；这里我们聚焦于解析。#footnote[关于 LFG 固有的形式与计算性质，参见 Kaplan & Wedekind 2023 [本卷]。]

歧义涉及赋予给定句子的多重分析（即 c-结构和 f-结构）。当没有语义或语用处理来引导在不同分析之间作出选择时，歧义问题会更加突出。这些歧义大致分为三类。第一，句子可以有多种分析，它们脱离语境看都是正确且同样合理的，例如在 I saw her duck 中，既可以是我看见一只鸟，也可以是我看见一个人蹲下。第二，句子可以有正确的分析，但即使脱离语境，其中一些也极不可能，例如在 I saw the child with the telescope 中，有两个合理的解读以 saw 为动词 see 的过去时，还有一个不合理的解读以 saw 为意为“用锯子切割”的动词的现在时，这只在离奇的魔术表演中才合理。第三，当语法允许不合语法的分析时也会产生歧义，这可能是有意作为回退机制，也可能是由于实现中的错误而无意造成的。Copperman & Segond 1996 对 LFG 语法中的歧义作了最早的一批详细阐述之一，比较了理论语言学文献中讨论的歧义与已实现语法中的歧义。King et al. 2004 详细讨论了 LFG 语法编写中的歧义，重点关注基于 XLE 的 LFG 实现。

语言在许多层面都包含歧义，从分词中确定词边界，到形态分析，到句法附着歧义，再到语义量词辖域等等。即使对于短句，这也可能导致数以千计的分析，并且计算每种分析都需要很长的处理时间。有效处理这种歧义主要有两种方式。一种是通过“紧缩”（packing；Maxwell & Kaplan 1989, 1993, Shemtov 1997）来处理歧义，并在每一层上高效地作用于紧缩表征。紧缩使操作只需对表征的共享部分执行一次，而不必枚举所有可能性并分别处理每一种。例如，XLE 的设计使得紧缩结构从分词和形态分析一直保持到句法 c-结构和 f-结构，进而进入可用于创建语义表征的有序重写规则系统（Crouch & King 2006）。处理歧义的另一种方式是在每一层选择最可能的分析。例如，如果一个词有多种形态分析（如英语 leaves），系统可以根据当时所拥有的信息（例如与 leaves 相邻的词及其可能的形态分析）选择最可能的一种。其缺点是，由于过早丢弃信息，正确的分析可能会丢失（Dalrymple 2006）。

最优性理论（Optimality Theory，OT）（Kuhn 2023 [本卷]）可用于让语法编写者偏好某些分析，甚至控制哪些语法规则处于活跃状态。Frank et al. 1998, 2001 提出扩展经典的 LFG 投射架构，纳入受 OT 启发的约束排序机制。一个新的投射——o-投射（o-projection）——规定可违反的约束，用以在相互竞争的不同分析中确定“胜出者”。在 XLE 系统中使用这种约束排序机制，可以从给定句子的可能分析集合中过滤掉许多歧义。例如，OT 标记可用于在像 They were eaten 这样含被动的系词小句中偏好动词分析而非形容词分析。XLE 还提供了缩小解析搜索空间的方法，使需要搜索的解析可能更少。这是通过一个特殊的 stoppoint 特征实现的，它属于 XLE 中纳入的最优性理论偏好机制的一部分（King et al. 2000）。

OT 标记可以分组，某些组只有在用原始 OT 标记集找不到解析时才适用。也就是说，XLE 会分多遍处理输入，在后续的重新解析阶段使用越来越大的语法版本。这些分组称为 stoppoint。stoppoint 有助于在存在合语法分析时排除不合语法的分析，并通过仅在无其他分析可用时才使用代价高昂且罕见的构式来加速解析器。如果能用较小的受限语法找到解，XLE 就会以此解终止；否则便触发重新解析阶段。这种方法可用于偏好多词表达，例如使 XLE 只有在不存在涉及该多词表达的有效分析时，才考虑涉及其各个单独成分的分析。除 OT 标记之外，c-结构剪枝（Cahill et al. 2008）以及词性标注和命名实体识别（Kaplan & King 2003, Dalrymple 2006, Krasnowska-Kieraś & Patejuk 2015）也可用于在合一之前排除不可能的 c-结构。

即便使用了 OT 标记，一个句子仍可能有许多有效解析。然而，下游应用通常期望以单一分析（即单一 f-结构）作为输入。为了把 LFG 语法用作这类应用的输入，可以使用统计方法选择最可能的分析（Riezler et al. 2002）。这些随机模型在已知正确分析的树库或依存库上训练。作为其变体，Dalrymple 2006 和 Krasnowska-Kieraś & Patejuk 2015 研究了使用随机词性标注器在构建 c-结构和 f-结构之前修剪潜在分析。

#sec[对理论问题的启示]

LFG 和 HPSG（Pollard & Sag 1994；从实现角度看，Bender & Emerson 2019）处于一个得天独厚的地位：不仅拥有理论语言学家群体，还拥有语法工程师群体，而且理论群体与语法工程群体之间有大量交叉。语法工程与理论语言学相互作用的领域有四个（King 2011, 2016）：利用语法工程验证语言学假设；语法工程所凸显的语言学问题；实现能力对理论分析的引导；以及对架构问题的洞见。理论与实现工作之间的正反馈循环，是 LFG 和 HPSG 相较于许多其他语言学理论具有明显优势的一个领域，因为它们拥有强大的共同体和可用资源。

#subsec[验证语言学假设]

语法工程可用于验证语言学假设（Bierwisch 1963, Müller 1999, Butt, Dipper, et al. 1999, Bender 2008, Bender et al. 2011, King 2011, Fokkens 2014, King 2016, Müller 2015）。把假设编码到已实现的语法中，不仅能凸显纸笔版本中可能遗漏的分析细节，还能揭示与其他语言现象的有趣相互作用，尤其是当所假设的分析被编码进一个宽覆盖语法时。这类例子有两个：限定词一致系统和韵律—句法接口的分析。

King & Dalrymple 2004 给出了限定词一致与名词并列的 LFG 分析，特别考察了一致特征的不确定性。为了检验所提出的系统，他们实现了一个玩具语法，包含每种类型的词汇条目以及足以涵盖限定词、形容词和动词与并列及非并列名词一致的句法结构。结果，作者得以确认他们的分析在形式上是可靠的，并解释了已知数据。这个玩具语法在 XLE 中相对容易实现，因为所有必要的组件（例如分配性特征）都已经具备。

实现 LFG 中韵律—句法相互作用的提议更具挑战性，因为文献中提出的一些机制在 XLE 之类的系统中并不都可用。Butt & King 1998 使用了一个已有的、非 LFG 的孟加拉语附着词分析，并加以实现，以检验韵律结构（p(rosodic)-structure）能否刻画理论分析中提出的概括，重点关注韵律结构与句法结构发生不匹配的地方。Bögel et al. 2009 则采用了一种颇为不同的接口方法，它建立在语法内用于分词和形态分析的有限状态转换器之上（第 1.2 节）。最后，Mittendorf & Sadler 2006 为威尔士语完成了某些音系—句法相互作用的大规模实现。

#subsec[实现装置]

编写大规模语法会凸显语法不同部分之间的相互作用，以及能够形式化陈述某些类型的概括的需要。这些需要催生了一些形式装置，其中一些已成为理论 LFG 分析的一部分，而另一些则仍是实现装置。引导了理论分析的实现能力包括：在英语和德语的助动词分析中使用复杂范畴；通过有限状态转换器的形态分析与 LFG c-结构之间的互动来分析威尔士语音系—句法相互作用；以及模板和宏的引入。

复杂范畴（complex categories；Crouch et al. 2011）是一种形式化的 c-结构装置。它们允许对 c-结构范畴作概括：范畴由一个固定成分和一个变量组成，其中变量可以把自己的值传递给规则右侧的其他复杂范畴。通过这种方式，它们使语法编写者能够借助记法捕捉概括。这种记法随后会自动编译为标准 c-结构规则。复杂范畴被用于约束英语中助动词和主要动词的顺序与形式（例如 They will have been promoted.）：每个助动词都陈述其意义和形式（例如 have 是 AUX[perf,base]，具有完成意义和基本形式，而 been 是 AUX[pass,perf]，具有被动意义和完成形式），而 VP 规则本身也是复杂范畴，反映其中心词，并据此对其补足语提出要求。

威尔士语辅音音变是一种现象，其中某些词的首辅音根据其音系和句法环境发生变化（Graver 2023 [本卷]）。为了同时刻画触发音变的形态音系与句法要求，Mittendorf & Sadler 2006 利用集成在 XLE 中的有限状态形态分析能力，通过在形态标签序列中编码边界条件来控制威尔士语辅音音变发生的位置。LFG 的模块化本质与有限状态形态分析这一实现装置相结合，为音变的不同触发类型提供了简洁的解决方案。

语言学文献中一个长期存在的争论，尤其对于 HPSG 和 LFG 这类基于约束的形式体系而言，是全面的、高效的语言学理论是否应包含类型层级以及它应起什么作用。历史上，HPSG 把类型作为理论的基础，而 LFG 则没有。然而，在语法工程中，能够高效地捕捉概括以及概括的例外十分重要。把模板引入 LFG 可用的形式装置，使概括与继承可以通过记法实现，而无需把完整的类型层级引入形式体系（Dalrymple, Kaplan & King 2004, Crouch & King 2008），因此模板的概念已成为理论 LFG 分析的一部分。与复杂范畴类似，模板和宏使语法编写者能通过记法捕捉概括，这些记法随后自动编译为标准 LFG c-结构规则和 f-结构规则。

另外两种在理论分析中日益受到重视的较次要形式装置是实例化（instantiation）和局部变量（local variables）（第三种是下一节讨论的限制算子）。从一开始，LFG 中的谓词（pred）就由于具有唯一的词汇索引（lexical index）而彼此不可合一（Kaplan & Bresnan 1982）。某些非 pred 特征也需要不可合一（Dalrymple 2001）。这可以通过实例化来刻画，其表示方式是在特征值后加一个下划线。例如，实例化英语小品词的形式值会阻止它们在一个句子中多次出现（例如 #sym.ast they threw out the garbage out）（英语示例见图 2，另见 Forst et al. 2010）。最后，局部变量把功能不确定性等式锚定到某个特定的 f-结构上，然后在其他标注中引用该 f-结构（Dalrymple 2001, Crouch et al. 2011）。当要对集合中的某个特定元素或某一类支配元素作出一组陈述时，就需要局部变量。例如，Szűcs 2019 使用局部变量来陈述匈牙利语话题左移位构式上的约束。

#subsec[架构问题]

实现种类繁多的现象（这是宽覆盖语法所必需的）会揭示理论中的架构问题。Çetinoǧlu et al. 2009 和 Bögel et al. 2019 描述了土耳其语和乌尔都语中被动与使役相互作用的有关问题。这些问题源于 LFG 中词汇规则与复杂谓语形成的互动方式：被动传统上被分析为涉及一条词汇规则，而使役通常被分析为复杂谓语。乌尔都语和土耳其语语法在带标注的 c-结构规则中使用限制算子（restriction operator；Kaplan & Wedekind 1993）来建模复杂谓语，包括使役。限制算子允许把 f-结构的某些特征限制掉，即让语法表现得好像这些特征不存在一样。这使得复杂谓语—论元结构可以动态构建（Butt et al. 2003, 2010）。相比之下，被动由作用于词典中谓语框架的词汇规则处理。这会预测被动化先于使役化应用，并且不可能通过降级或抑制使役的主语来使使役被动化。然而，这与乌尔都语和土耳其语的事实相反。为了解决乌尔都语和土耳其语 ParGram 语法中的这一问题，使役和被动都通过带标注短语结构规则中的限制来处理。在理论文献中，这个问题此前并未被凸显，因为对于土耳其语和乌尔都语式的形态句法，使役是在论元结构中处理的；但形态—句法接口上使役化与被动的相互作用表明，当使役化是形态过程而被动化是句法的一部分时，传统词汇规则无法给出正确的应用顺序。

总之，语法工程与理论语言学的互动有助于验证语言学假设、凸显复杂的语言学问题、提出新的形式能力，并揭示架构问题。理论与实现工作之间的正反馈循环，是 LFG 和 HPSG 具有明显优势的一个领域。

#sec[语法资源：ParGram]

上述系统被用于创建各种规模和规模不一的 LFG 语法。这些语法可用作应用的输入（第 4 节），或用于探索理论假设（第 2 节）。并行语法（Parallel Grammar，ParGram）项目是一个 LFG 研究者联盟，它以并行方式为类型学上多样的一组语言实现语法（Butt, King, et al. 1999, Butt et al. 2002），使用 XLE 的 LFG 解析器、生成器和语法开发平台。这种并行性在 f-结构空间最为显著：在可能的地方使用共同的特征和分析，而在语言句法要求时则有所不同。这种并行性由 LFG 理论、特征声明等语法工程组件以及语法编写者之间的半年度会议共同实现。#footnote[HPSG 的 DELPH-IN 联盟（Bender et al. 2002）后来也采用了类似的方法。]

ParGram 起初有三种语言：英语（Riezler et al. 2002）、法语（Frank 1996）和德语（Dipper 2003, Rohrer & Forst 2006）。它们为一份拖拉机手册开发了相互对齐的 f-结构分析，该手册以对齐语料的形式存在于这三种语言中。即使对于三种关系密切的语言，由于语言间存在根本性的句法差异，也明显不可能实现完全的 f-结构对齐（Butt, Dipper, et al. 1999）。后来，富士施乐企业研究集团和卑尔根大学分别以日语语法（Masuichi et al. 2003）和挪威语语法（Dyvik et al. 2016, 2019）加入了该倡议。参与 ParGram 的其他较长期的学术工作涉及乌尔都语（Butt & King 2002, 2007）和波兰语（Patejuk & Przepiórkowski 2012）LFG 实现的开发。最后，进一步的 ParGram 工作催生了阿拉伯语（Attia 2006, 2012）、汉语（Fang & King 2007）、丹麦语（Ørsnes 2006）、格鲁吉亚语（Meurer 2009）、匈牙利语（Laczkó & Rákosi 2008–2019）、印度尼西亚语（Arka et al. 2009, Arka 2012）、朝鲜语（Kim et al. 2003）、马达加斯加语（Dalrymple et al. 2006）、泰米尔语（Sarveswaran & Butt 2019）、提格里尼亚语（Kifle 2011）、土耳其语（Çetinoǧlu & Oflazer 2018）、威尔士语（Mittendorf & Sadler 2006）和沃洛夫语（Dione 2014）的计算 LFG 语法。

该项目造就了上述多种语言的 LFG 语法，从而增进了人们对特定构式的 LFG 分析中并行性（或其缺失）的理解。ParGram 项目所凸显的 LFG 分析与架构方面的主要问题包括：系词构式，特别是是否存在系词 be 谓词，以及被谓词化的论元是否带有主语（类 xcomp）或不带（predlink）（Dalrymple, Dyvik, et al. 2004, Attia 2008）；如何处理改变论元的关系，如被动、使役、受益、复杂谓语及其相互作用，包括形态与句法的相互作用（Bögel et al. 2019；参见第 2 节）；助动词是带谓词，还是只向 f-结构提供时态和体特征（Butt et al. 1996, Dyvik 1999）；分词和形态分析与 c-结构和 f-结构的相互作用，尤其是围绕威尔士语音变（Mittendorf & Sadler 2006）和乌尔都语复杂谓语（Bögel et al. 2019）之类的特征。此外，ParGram 项目还促进了语法开发平台的改进（第 1.2 节、第 1.3 节和第 1.5 节）以及分布式并行语法开发的最佳实践。

除了使用带标注短语结构规则来创建 c-结构和 f-结构表征的传统 LFG 风格 ParGram 语法之外，ParGram 项目还包含若干自动归纳的语法。这些语法生成与 ParGram 兼容的 f-结构，即使用与上述语法相同的特征空间的 f-结构，但它们是从树库和 f-结构库中学习得到的（Cahill et al. 2002）。这些语法具有稳健性，能为几乎任何句子生成 f-结构，代价是所产生的结构有时会违反完整性、连贯性等核心 LFG 原则。需要这种稳健性的应用参见第 4 节。

一个与 ParGram 类似且颇具影响力的倡议是通用依存（Universal Dependencies，UD）倡议（McDonald et al. 2013；另见 Haug 2023 [本卷]）。与 ParGram 一样，它旨在实现跨语言的并行表征，而且 UD 在句法依存和语法功能层面所作的许多区分上都追随 LFG（de Marneffe et al. 2014）。话虽如此，UD 使用的面向表层的依存结构无法像 ParGram 更抽象的 f-结构那样并行。Korsak 2018 和 Przepiórkowski & Patejuk 2020 讨论了 LFG 与 UD 之间的相似之处，并研究了 LFG f-结构与 UD 之间的映射。ParGram 与 UD 之间另一个值得注意的差异是：ParGram 一直在开发可逆的 XLE 语法，而 UD 只关注解析。

#sec[应用]

有些整合自然语言处理的应用只需要解析。对于这些应用，解析应当对拼写错误和语法错误、不寻常的构式、未知词等具有稳健性。此外，解析中的小问题对这些应用可能并不重要，因为系统性错误可以在系统内部得到补偿。语义搜索就是一个只需要解析、要求稳健且能容忍某些解析错误的应用。

其他应用，例如句子压缩、基于转换的机器翻译（MT）和对话代理，既需要解析也需要生成。使用生成的应用通常要求高度合乎语法的输出，因为用户对不合规的自然语言（如主谓一致错误）十分敏感。由于语料归纳的语法不易为控制生成而进行细化，诸如 LFG 语法之类手工编写的语法实现仍然是生成高质量文本的首选手段。

最后，有些应用需要语法性判断。语法检查器就是这种情况，包括通用语法检查器和用于计算机辅助语言学习（CALL）的语法检查器。在通用树库上训练的解析器无法用于此目的，因此这些应用是手工编写的语法实现的另一个天然适配领域。在我们看来，LFG 特别适合这一用途，因为其术语与语言教学中所使用的术语相对接近。

#subsec[需要深层特征与稳健性的应用]

对于主要需要自然语言理解的应用，解析需要对意外的词和构式具有稳健性。为了提供这些应用所需的稳健性，可以基于通用的大规模语法创建领域专用语法（Kim et al. 2003, King & Maxwell 2007）。然而，这通常不足以覆盖所有用例。LFG 语法可以使用形态猜测器来覆盖未知词汇（Dost & King 2009, Bögel et al. 2019），可以解析结构的片段，例如即使名词短语无法组成句子也为所有名词短语提供 f-结构（Riezler et al. 2003），还可以包含回退规则（mal-rule；Schneider & McCoy 1998, Reuer 2003, Khader 2003, Fortmann & Forst 2004, Bender et al. 2004），明确地刻画某些类型的不合语法现象，例如主谓一致错误。

语义搜索是一个受益于深层 LFG 表征的应用。作为一个搜索应用，其目标是找到与查询相关的文档，并且理想情况下高亮文档中与查询最相关的段落。语义搜索超越了关键词匹配，而是匹配查询中实体之间的关系。它可以包含完整的疑问句查询，也可以包含短语式查询。ParGram XLE 英语语法曾被用于 Powerset 公司的语义搜索引擎中搜索维基百科文章。通过对查询和文档使用 LFG 表征，它可以区分谁收购了 PeopleSoft 和 PeopleSoft 收购了谁：在第一个问题中 PeopleSoft 是宾语，在第二个问题中则是主语。通过使用片段语法作为后备，较长的句子可以被部分解析，例如一个并列句的第一个并列项即使第二个失败也能被解析。这与文章之间的冗余相结合，使得使用 LFG 语法超越关键词搜索成为可行。f-结构被映射到抽象知识表示，这些表示超越了语法功能而达到语义规则，例如把 Oracle acquired PeopleSoft、PeopleSoft was acquired by Oracle 乃至 Oracle’s acquisition of PeopleSoft 都映射到同一个抽象表示。

比语义搜索更复杂的应用是问答。与搜索不同，问答使用文档集合来寻找查询（通常以自然语言问题的形式出现）的答案，并将其呈现给用户。PARC Bridge 系统（Bobrow et al. 2007）以 XLE ParGram 英语语法为基础，使用有序重写规则、WordNet（Fellbaum 1998）和 VerbNet（Kipper et al. 2000, Levin 1993）之类的深层词汇资源以及 Cyc（Lenat 1995）之类的知识资源，把查询和文档映射到抽象知识表示。随后用一个基于图的算法把查询和文档相互匹配。一个有趣的扩展是执行蕴涵与矛盾检测（entailment and contradiction detection，ECD）（Bobrow et al. 2007），用一个基于图的模块判断一个句子是否蕴涵、矛盾于（或既不蕴涵也不矛盾于）另一个句子。ECD 依赖于对实体之间角色的理解（由 LFG 语法确定）以及详细的词汇知识。

Burton 2006 描述了一个教程系统，它使用 XLE 英语语法作为其语言理解组件。该教程系统由 Acuitus 提供，用于教授网络管理。课程包括一系列故障排除练习，学生在其中查找并解决问题。在这些练习中，计算机在学生请求帮助时或根据学生的操作提供帮助。系统会向学生提出混合的选择题、简答题和自然语言问题。使用自然语言互动的理念是鼓励学生超越选择题所能提供的范围进行思考，并允许更复杂的问题和答案。系统通过转换规则系统（Crouch 2006）把来自学生输入的 f-结构转换为语义解释。句法解析和语义都针对领域进行了调整，以提供更准确、更稳健的结果。

从历史上看，手工编写的 LFG 实现在稳健性（即为所有输入提供解析）和速度方面一直难以与机器学习的成分解析器或依存解析器竞争，即使它们在分析的系统性和细节方面往往更胜一筹，而且尽管机器学习解析器经常对 LFG 语法无法解析的输入产生不合逻辑的解析。由于这种速度和人们所感知的稳健性，基于机器学习的依存解析器越来越受欢迎，这在计算自然语言学习会议（CoNLL）系列共享任务中显而易见。有趣的是，CoNLL 任务现在常常整合 UD 表征（McDonald et al. 2013），可以将其视为粒度更细的 f-结构（关于 UD 的更多细节参见第 3 节）。如本章所述，手工语法、回退技术和统计解析选择的结合，使 LFG 和其他基于规则的语法能够用于要求稳健性的应用（另见 Ivanova et al. 2016）。

#subsec[需要语法性的应用]

某些应用不仅旨在把文本映射到更适合计算意义的表征，而且以抽象意义表征（包括 f-结构）为输入并将其映射到文本。这类应用包括句子压缩和基于转换的机器翻译；LFG 实现已被用于这两种应用，因为 f-结构足够抽象，便于进行某些转换，例如删除某些附加语或从源语言转换到目标语言。此外，由于语料归纳的语法不易为控制生成而进行细化，手工编写的语法实现仍然是生成高质量文本的首选手段。

句子压缩是摘要的一种形式（Knight & Marcu 2000, Jing 2000）。它接受一个长句，生成一个保留原句核心意义的较短句子。这要求能够识别原句的核心部分，并生成合乎语法的较短句子。Riezler et al. 2003 和 Crouch et al. 2004 使用 ParGram XLE 语法为英语创建了一个句子压缩系统。LFG f-结构被用来识别核心意义，例如通过删除否定之外的附加语。随后创建一个只包含这一核心意义的新 f-结构。这个新 f-结构再沿生成方向通过语法，生成更短的压缩句。由于它满足语法的良构条件，所以保证合乎语法。由于多个字符串（例如句子）可以映射到同一个 f-结构，因此常常可以从单个 f-结构生成不止一个压缩句。这可以通过 XLE 语法中的最优性理论标记部分地控制（Frank et al. 1998）。在剩余句子之间作出选择可以使用语言模型完成（Riezler et al. 2003）。一个相关的应用是笔记生成，即把较长的文本压缩为可读的笔记（Kaplan et al. 2005）。

机器翻译（MT）涉及把文本从一种语言（源语言）自动翻译成另一种语言（目标语言）。所得的译文必须保留意义并且合乎语法。LFG f-结构已被用于机器翻译（Oepen et al. 2004, Riezler & Maxwell 2006, Avramidis & Kuhn 2009, Graham et al. 2009, Graham 2012, Graham & van Genabith 2012, Homola & Coler 2012）。其理念是，f-结构比文本的表层形式更抽象地编码句子的意义，因此可以用作翻译的层级。也就是说，f-结构使翻译能够通过跨结构转换来实现，而不仅仅是逐词的中间语（Kaplan et al. 1989）。理论上，只需替换 f-结构中的 pred 值就能产生目标语言的 f-结构，然后便可用 LFG 语法生成译文。在实践中，f-结构仍然编码了足够多的语言特有句法信息，因此在生成步骤之前还需要应用额外的转换规则。例如，一种语言可能使用不定单数限定词（如英语 a），而另一种语言可能不使用，在这种情况下就必须在源语言中删除该限定词或在目标语言中插入它。

LOGON 机器翻译项目（Oepen et al. 2004）提供了一个有趣的途径：使用 LFG 挪威语 NorGram 语法解析，转换为语义 MRS（Copestake et al. 2005），再通过一个 HPSG 英语语法生成。虽然基于 LFG 的机器翻译系统可能比较脆弱，因为必须同时成功完成解析、转换和生成，但当产生出译文时，它在保留意义和合乎语法方面通常质量很高。

考虑 (3) 和 (4) 中的英语和德语句子，其对应的 f-结构展示在图 2 中。

#ex(3)[
  Across the city, monuments to prosperity have sprung up.
]

#ex(4)[
  #gloss((
    ("In", "in"),
    ("der", "the"),
    ("ganzen", "whole"),
    ("Stadt", "city"),
    ("sind", "be"),
    ("Denkmäler", "monuments"),
    ("des", "of.the"),
    ("Wohlstands", "prosperity"),
    ("entstanden.", "up.spring")
  ))
  #v(0.2em)
  Across the city, monuments to prosperity have sprung up.
]

除了对于属格附加语 NP 的德语分析与其他 ParGram 实现并不平行，以及德语有限状态形态分析把 Wohlstand 一词分解（从而在 Subj Adj-Gen 下产生一个 mod 依存）之外，这些 f-结构出乎意料地平行。（乍看之下，这一点被如下事实所掩盖：在德语 f-结构中，Topic 下的子 f-结构与 Adjunct 集合中的子 f-结构是相同的。）尽管英语句子由一个小品词动词作为中心词而德语句子不是，但两边中心动词都只有一个 pred 值；尽管英语句子的主语位于动词之前而德语句子的主语位于动词之后，但二者都出现在各自 f-结构的 subj 之下；尽管英语句子中的助动词是 have 而德语动词 entstehen 的完成时要求助动词 sein（“to be”），但两种助动词为 tns-asp 的 perf 贡献了相同的值。因此，转换组件可以专注于逐词的翻译等价关系，而让各语言特有的语法独立于所考虑的语言对来处理良构条件。一个非平凡翻译等价的例子是 across the city 与 in der ganzen Stadt（字面义为“在整个城市中”）之间的对应关系，因为英语短语在其他语境中（尤其是与运动动词组合时）也可能对应于 durch die Stadt（字面义为“穿过城市”）。

#figblock(2, [英语与德语翻译对应句的 f-结构], [
  #set text(size: 6.2pt)
  #set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.08em)
  #align(center)[
    #grid(columns: (auto, auto), column-gutter: 1.0em, align: (left + top, left + top))[
      #fnode(
        ("PRED", "‘spring#up〈[10:monument]〉’"),
        (na(19, [TNS-ASP]), "TENSE pres, PROG −_, PERF +_, MOOD indicative"),
        (na(1, [ADJUNCT]), fset(
          ("PRED", "‘across〈[3:city]〉’"),
          (na(8, [PSEM]), "{dir}"),
          (na(6, [OBJ]), fnode(
            ("PRED", "‘city’"),
            (na(7, [SPEC]), fnode(("DET", "PRED ‘the’"), ("DET-TYPE", "def"))),
            ("NTYPE", fnode((na(5, [NSEM]), fnode((na(4, [COMMON]), "count"))), ("NSYN", "common"))),
            (na(3, [PERS]), "3, NUM sg, CASE obl")
          )),
          (na(2, [PTTYPE]), "sem")
        )),
        (na(10, [SUBJ]), fnode(
          ("PRED", "‘monument’"),
          ("NTYPE", fnode((na(18, [NSEM]), fnode((na(17, [COMMON]), "count"))), ("NSYN", "common"))),
          (na(11, [ADJUNCT]), fset(
            ("PRED", "‘to〈[13:prosperity]〉’"),
            (na(16, [PSEM]), "{dir}"),
            (na(13, [OBJ]), fnode(
              ("PRED", "‘prosperity’"),
              ("NTYPE", fnode(("NSYN", "common"))),
              (na(3, [PERS]), "3, NUM sg, CASE obl"),
              (na(12, [PTTYPE]), "sem")
            ))
          )),
          (na(11, [PERS]), "3, NUM pl, CASE nom")
        )),
        (na(0, [VTYPE]), "main, PRT-FORM up_, PASSIVE −, CLAUSE-TYPE decl")
      )
    ][
      #fnode(
        ("PRED", "‘entstehen〈[18:Denkmal]〉’"),
        (na(3, [TOPIC]), fnode(
          (na(3, [OBJ]), fnode(
            ("PRED", "‘in〈[3:Stadt]〉’"),
            (na(12, [SPEC]), fnode(("DET", "PRED ‘die’"), ("DET-TYPE", "def"))),
            (na(10, [NTYPE]), fnode((na(11, [NSEM]), fnode((na(4, [COMMON]), "count"))), ("NSYN", "common"))),
            (na(4, [ADJUNCT]), fset(
              ("PRED", "‘ganz〈[3:Stadt]〉’"),
              ("SUBJ", "[3]"),
              (na(5, [DEGREE]), "positive, DEG-DIM pos, ATYPE attributive")
            )),
            (na(3, [PERS]), "3, NUM sg, GEND fem, CASE dat")
          ))
        )),
        (na(2, [PTTYPE]), "sem, PSEM loc"),
        (na(33, [TNS-ASP]), "TENSE pres, PERF +_, MOOD indicative"),
        (na(1, [ADJUNCT]), "{[2]}"),
        (na(18, [SUBJ]), fnode(
          ("PRED", "‘Denkmal’"),
          ("NTYPE", fnode((na(32, [NSEM]), fnode((na(31, [COMMON]), "count"))), ("NSYN", "common"))),
          (na(18, [ADJ-GEN]), fnode(
            ("PRED", "‘Stand’"),
            (na(29, [SPEC]), fnode(("DET", "PRED ‘die’"), ("DET-TYPE", "def"))),
            (na(26, [NTYPE]), fnode((na(27, [NSEM]), fnode((na(24, [COMMON]), "count"))), ("NSYN", "common"))),
            (na(23, [MOD]), "{[24 PRED ‘wohl’]}"),
            (na(19, [PERS]), "3, NUM sg, GEND masc, CASE gen")
          )),
          (na(18, [PERS]), "3, NUM pl, GEND neut, CASE nom")
        )),
        (na(0, [VTYPE]), "main, PASSIVE −, CLAUSE-TYPE decl")
      )
    ]
  ]
])

某些其他应用不需要语义表征或合乎语法的文本输出，但确实需要系统具备语法性的概念，因为其目的是高亮文本中不合语法（或其他不理想）的段落。此类系统可以面向产出文本的一般公众，也可以明确针对第二语言学习者，有时甚至针对具有特定母语背景的第二语言学习者。后一种应用在智能计算机辅助语言学习（ICALL）的背景下使用了 LFG 实现，通常辅以回退不良规则（mal-rule）（Rypa & Feuerman 1995, Reuer 2003, Khader 2003, Fortmann & Forst 2004）。mal-rule 是覆盖第二语言学习者典型产出不合语法构式的规则或规则扩展，例如限定词或形容词与中心名词不一致的名词短语、无单数可数中心名词但前面没有限定词的名词短语，或成分顺序不合语法、主谓一致错误等句子。由于第二语言学习者的典型错误在很大程度上取决于其母语以及他们掌握的其他语言，当受众的语言背景已知时，mal-rule 在其覆盖范围方面更容易得到优化。Berend et al. 2013 描述了一种利用英语 ParGram LFG 实现所提供特征的、基于机器学习的 ICALL 方法。

我们讨论的最后一个应用是用于车载电脑或移动设备个人助手的自然语言理解（NLU）组件。这些组件通常把基于语法的分析与基于深度学习的神经网络或从标注数据中学习得到的统计模型结合起来。此外，基于机器学习的 NLU 模型依赖大量来自相关领域的训练数据。由于这类数据难以收集且标注成本高昂，其中大部分是通过语法生成的。大多数用于此目的的语法很简单，主要是上下文无关语法。然而，随着用于 NLU 的语义表征日益精细，使用 LFG 这类更强大的语法形式体系来生成高质量的、合乎语法的训练数据也就成为可能。

#sec[结论]

本章对 LFG 的计算实现作了概述。LFG 从设计之初就具有计算可处理性，并且在多种语言的宽覆盖实现方面有着深厚的历史积累，这主要归功于建立在 XLE 语法开发平台之上的 ParGram 项目。与理论 LFG 一样，已实现的语法主要关注 c-结构和 f-结构，但在把所得的 f-结构用作语义和抽象知识表示的输入方面已开展了大量工作，部分工作还关注形态信息和音系信息以及论元结构的整合。ParGram 项目基于理论 LFG 的如下假设：语言在编码语法功能的 f-结构层面比在 c-结构层面更为相似。这种 f-结构相似性随后可在机器翻译等应用中加以利用。其他利用更抽象的 f-结构以及 LFG 语法解析、生成和检测（不）语法性能力的应用包括计算机辅助语言学习、问答和句子压缩。从理论语言学的角度看，已实现的语法使语言学家能够检验分析，并观察语法不同部分之间的相互作用。

#sec[致谢]

我们要感谢 Emily Bender、Gerlof Bouma、Ron Kaplan、Agnieszka Patejuk、Victoria Rosén、Annie Zaenen 以及两位匿名审稿人对本章提出的详细意见。所有遗留的错误由我们自己负责。

#refhead()

#refitem[Arka, I Wayan. 2012. Developing a deep grammar of Indonesian within the ParGram framework: Theoretical and implementational challenges. In *Proceedings of the 26th Pacific Asia Conference on Language, Information and Computation*, 19–38.]

#refitem[Arka, I Wayan, Avery D. Andrews, Mary Dalrymple, Meladel Mistica & Jane Simpson. 2009. A linguistic and computational morphosyntactic analysis for the applicative -i in Indonesian. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’09 conference*, 85–105. Stanford: CSLI Publications. http://csli-publications.stanford.edu/LFG/14/papers/lfg09arkaetal.pdf.]

#refitem[Asudeh, Ash. 2006. Direct compositionality and the architecture of LFG. In Miriam Butt, Mary Dalrymple & Tracy Holloway King (eds.), *Intelligent linguistic architectures: Variations on themes by Ronald M. Kaplan*, 363–387. Stanford: CSLI Publications.]

#refitem[Asudeh, Ash. 2023. Glue semantics. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 651–697. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185964.]

#refitem[Attia, Mohammed. 2006. Accommodating multiword expressions in an Arabic LFG grammar. In *Advances in Natural Language Processing (FinTAL 2006)* (Lecture Notes in Computer Science 4139), 87–98. DOI: 10.1007/11816508_11.]

#refitem[Attia, Mohammed. 2008. A unified analysis of copula constructions in LFG. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’08 conference*, 89–108. Stanford: CSLI Publications.]

#refitem[Attia, Mohammed. 2012. *Ambiguity in Arabic computational morphology and syntax: A study within the Lexical Functional Grammar framework*. Saarbrücken: LAP LAMBERT Academic Publishing.]

#refitem[Avramidis, Eleftherios & Jonas Kuhn. 2009. Exploiting XLE’s finite state interface in LFG-based statistical machine translation. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’09 conference*, 127–145. Stanford: CSLI Publications.]

#refitem[Beesley, Kenneth R. & Lauri Karttunen. 2003. *Finite state morphology*. Stanford: CSLI Publications.]

#refitem[Belyaev, Oleg. 2023. Introduction to LFG. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 3–22. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185934.]

#refitem[Bender, Emily M. 2008. Grammar engineering for linguistic hypothesis testing. In Nicholas Gaylord, Alexis Palmer & Elias Ponvert (eds.), *Proceedings of the Texas Linguistics Society X conference: Computational linguistics for less-studied languages*, 16–36. Stanford: CSLI Publications.]

#refitem[Bender, Emily M. & Guy Emerson. 2019. Computational linguistics and grammar engineering. In Stefan Müller, Anne Abeillé, Robert D. Borsley & Jean-Pierre Koenig (eds.), *Head-Driven Phrase Structure Grammar: The handbook* (Empirically Oriented Theoretical Morphology and Syntax), 1105–1153. Berlin: Language Science Press. DOI: 10.5281/zenodo.5599868.]

#refitem[Bender, Emily M., Dan Flickinger & Stephan Oepen. 2002. The Grammar Matrix: An open-source starter-kit for the rapid development of cross-linguistically consistent broad-coverage precision grammars. In John Carroll, Nelleke Oostdijk & Richard Sutcliffe (eds.), *COLING-GEE ’02: Proceedings of the 2002 workshop on Grammar Engineering and Evaluation*, 8–14. Taipei: Association for Computational Linguistics. DOI: 10.3115/1118783.1118785.]

#refitem[Bender, Emily M., Dan Flickinger & Stephan Oepen. 2011. Grammar engineering and linguistic hypothesis testing: Computational support for complexity in syntactic analysis. In Emily M. Bender & Jennifer E. Arnold (eds.), *Language from a cognitive perspective: Grammar, usage and processing*, 5–29. Stanford: CSLI Publications.]

#refitem[Bender, Emily M., Dan Flickinger, Stephan Oepen, Annemarie Walsh & Tim Baldwin. 2004. Arboretum: Using a precision grammar for grammar checking in CALL. In *Proceedings of the InSTIL/ICALL Symposium: NLP and speech technologies in advanced language learning systems*. Venice.]

#refitem[Berend, Gabor, Veronika Vincze, Sina Zarrieß & Richárd Farkas. 2013. LFG-based features for noun number and article grammatical errors. In *Proceedings of the 17th Conference on Computational Natural Language Learning: Shared task*, 62–67.]

#refitem[Bierwisch, Manfred. 1963. *Grammatik des deutschen Verbs* (Studia Grammatica II). Berlin: Akademie Verlag.]

#refitem[Bobrow, Daniel G., Bob Cheslow, Cleo Condoravdi, Lauri Karttunen, Tracy Holloway King, Rowan Nairn, Valeria de Paiva, Charlotte Price & Annie Zaenen. 2007. PARC’s bridge and question answering system. In Tracy Holloway King & Emily M. Bender (eds.), *Proceedings of the GEAF07 workshop*. Stanford: CSLI Publications. http://csli-publications.stanford.edu/GEAF/2007/geaf07-toc.html.]

#refitem[Bögel, Tina. 2023. Prosody and its interfaces. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 779–821. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185970.]

#refitem[Bögel, Tina, Miriam Butt, Ronald M. Kaplan, Tracy Holloway King & John T. III Maxwell. 2009. Prosodic phonology in LFG: A new proposal. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’09 conference*, 146–166. Stanford: CSLI Publications.]

#refitem[Bögel, Tina, Miriam Butt & Tracy Holloway King. 2019. Urdu morphology and beyond: Why grammars should not live without finite-state methods. In Cleo Condoravdi & Tracy Holloway King (eds.), *Tokens of meaning: Papers in honor of Lauri Karttunen*, 417–438. Stanford: CSLI Publications.]

#refitem[Boullier, Pierre & Benoît Sagot. 2005. Efficient and robust LFG parsing: SxLFG. In *Proceedings of the 9th International Workshop on Parsing Technologies (IWPT 2005)* (Parsing ’05), 1–10. Stroudsburg, PA: Association for Computational Linguistics. DOI: 10.3115/1654494.1654495.]

#refitem[Burton, Richard R. 2006. Using XLE in an intelligent tutoring system. In Miriam Butt, Mary Dalrymple & Tracy Holloway King (eds.), *Intelligent linguistic architectures: Variations on themes by Ronald M. Kaplan*, 75–90. Stanford: CSLI Publications.]

#refitem[Butt, Miriam, Stefanie Dipper, Anette Frank & Tracy Holloway King. 1999. Writing large-scale parallel grammars for English, French and German. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’99 conference*. Stanford: CSLI Publications.]

#refitem[Butt, Miriam, Helge Dyvik, Tracy Holloway King, Hiroshi Masuichi & Christian Rohrer. 2002. The Parallel Grammar Project. In John Carroll, Nelleke Oostdijk & Richard Sutcliffe (eds.), *COLING-GEE ’02: Proceedings of the 2002 workshop on Grammar Engineering and Evaluation*, 1–7. Taipei: Association for Computational Linguistics. DOI: 10.3115/1118783.1118786.]

#refitem[Butt, Miriam & Tracy Holloway King. 1998. Interfacing phonology with LFG. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’98 conference*. Stanford: CSLI Publications.]

#refitem[Butt, Miriam & Tracy Holloway King. 2002. Urdu and the Parallel Grammar project. In N. Calzolari, K.-S. Choi, A. Kawtrakul, A. Lenci & T. Takenobu (eds.), *Proceedings of the 3rd workshop on Asian Language Resources and International Standardization, 19th International Conference on Computational Linguistics (COLING ’02)*, 39–45. DOI: 10.3115/1118759.1118762.]

#refitem[Butt, Miriam & Tracy Holloway King. 2007. Urdu in a parallel grammar development environment. *Language Resources and Evaluation* 41(2). Special Issue on Asian Language Processing: State of the Art Resources and Processing, 191–207. DOI: 10.1007/s10579-007-9042-8.]

#refitem[Butt, Miriam, Tracy Holloway King & John T. III Maxwell. 2003. Complex predication via restriction. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’03 conference*, 92–104. Stanford: CSLI Publications. http://csli-publications.stanford.edu/LFG/8/pdfs/lfg03buttetal.pdf.]

#refitem[Butt, Miriam, Tracy Holloway King, María-Eugenia Niño & Frédérique Segond. 1999. *A grammar writer’s cookbook*. Stanford: CSLI Publications.]

#refitem[Butt, Miriam, Tracy Holloway King & Gillian Ramchand. 2010. Complex predication: Who made the child pinch the elephant? In Linda Ann Uyechi & Lian-Hee Wee (eds.), *Reality exploration and discovery: Pattern interaction in language and life*, 231–256. Stanford: CSLI Publications.]

#refitem[Butt, Miriam, María-Eugenia Niño & Frederique Segond. 1996. Multilingual processing of auxiliaries in LFG. In D. Gibbon (ed.), *Natural language processing and speech technology: Results of the 3rd KONVENS conference*, 111–122. Berlin: Mouton de Gruyter.]

#refitem[Cahill, Aoife & Martin Forst. 2009. Human evaluation of a German surface realisation ranker. In *Proceedings of the 12th conference of the European chapter of the ACL (EACL 2009)*, 112–120. Association for Computational Linguistics. DOI: 10.3115/1609067.1609079.]

#refitem[Cahill, Aoife, John T. III Maxwell, Paul Meurer, Christian Rohrer & Victoria Rosén. 2008. Speeding up LFG parsing using c-structure pruning. In *COLING 2008: Proceedings of the workshop on Grammar Engineering Across Frameworks*, 33–40. Manchester. DOI: 10.3115/1611546.1611551.]

#refitem[Cahill, Aoife, Mairéad McCarthy, Josef van Genabith & Andy Way. 2002. Parsing with PCFGs and automatic f-structure annotation. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’02 conference*, 76–95. Stanford: CSLI Publications.]

#refitem[Ćavar, Damir, Lwin Moe, Hai Hu & Kenneth Steimel. 2016. Preliminary results from the Free Linguistic Environment project. In Doug Arnold, Miriam Butt, Berthold Crysmann, Tracy Holloway King & Stefan Müller (eds.), *Proceedings of the joint 2016 conference on Head-Driven Phrase Structure Grammar and Lexical Functional Grammar*, 161–181. Stanford: CSLI Publications.]

#refitem[Çetinoǧlu, Özlem, Miriam Butt & Kemal Oflazer. 2009. Mono/bi-clausality of Turkish causatives. In Sıla Ay, Özgur Aydın, İclâl Ergenç, Seda Gökmen, Selçuk İşsever & Dilek Peçenek (eds.), *Essays on Turkish linguistics: Proceedings of the 14th International Conference on Turkish Linguistics*. Wiesbaden: Harrassowitz Verlag.]

#refitem[Çetinoǧlu, Özlem & Kemal Oflazer. 2018. Deep parsing of Turkish with Lexical-Functional Grammar. In Kemal Oflazer & Murat Saraçlar (eds.), *Turkish natural language processing* (Theory and Applications of Natural Language Processing), 175–206. Dordrecht: Springer. DOI: 10.1007/978-3-319-90165-7_9.]

#refitem[Chatzichrisafis, Nikos, Richard Crouch, Tracy Holloway King, Rowan Nairn, Manny Rayner & Marianne Santaholma. 2007. Regression testing for grammar-based systems. In Tracy Holloway King & Emily M. Bender (eds.), *Proceedings of the GEAF07 workshop*, 128–143. Stanford: CSLI Publications. http://csli-publications.stanford.edu/GEAF/2007/geaf07-toc.html.]

#refitem[Clément, Lionel. 2019. Une étude de la coordination des propositions avec ellipse en français : Formalisation et application avec XLFG. *Langue française* 203. 35–52. DOI: 10.3917/lf.203.0035.]

#refitem[Clément, Lionel & Alexandra Kinyon. 2001. XLFG: An LFG parsing scheme for French. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’01 conference*, 47–65. Stanford: CSLI Publications.]

#refitem[Copestake, Ann, Dan Flickinger, Ivan A. Sag & Carl Pollard. 2005. Minimal Recursion Semantics: An introduction. *Research on Language and Computation* 3. 281–332. DOI: 10.1007/s11168-006-6327-9.]

#refitem[Copperman, Max & Frederique Segond. 1996. Computational grammars and ambiguity: The bare bones of the situation. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’96 conference*. Stanford: CSLI Publications.]

#refitem[Crouch, Richard. 2006. Packed rewriting for mapping text to semantics and KR. In Miriam Butt, Mary Dalrymple & Tracy Holloway King (eds.), *Intelligent linguistic architectures: Variations on themes by Ronald M. Kaplan*. Stanford: CSLI Publications.]

#refitem[Crouch, Richard, Mary Dalrymple, Ronald M. Kaplan, Tracy Holloway King, John T. III Maxwell & Paula S. Newman. 2011. *XLE Documentation*. Xerox Palo Alto Research Center. Palo Alto, CA. https://ling.sprachwiss.uni-konstanz.de/pages/xle/doc/xle_toc.html.]

#refitem[Crouch, Richard & Tracy Holloway King. 2006. Semantics via f-structure rewriting. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’06 conference*, 145–165. Stanford: CSLI Publications.]

#refitem[Crouch, Richard & Tracy Holloway King. 2008. Type-checking in formally non-typed systems. In *Proceedings of the ACL workshop on Software Engineering, Testing, and Quality Assurance for Natural Language Processing*, 3–4. Association for Computational Linguistics. DOI: 10.3115/1622110.1622112.]

#refitem[Crouch, Richard, Tracy Holloway King, John T. III Maxwell, Stefan Riezler & Annie Zaenen. 2004. Exploiting f-structure input for sentence condensation. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’04 conference*, 167–187. Stanford: CSLI Publications.]

#refitem[Dalrymple, Mary. 2001. *Lexical Functional Grammar* (Syntax and Semantics 34). New York: Academic Press. DOI: 10.1163/9781849500104.]

#refitem[Dalrymple, Mary. 2006. How much can part-of-speech tagging help parsing? *Natural Language Engineering* 12. 373–389. DOI: 10.1017/s1351324905004079.]

#refitem[Dalrymple, Mary, Helge Dyvik & Tracy Holloway King. 2004. Copular complements: Closed or open? In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’04 conference*, 188–198. Stanford: CSLI Publications. http://csli-publications.stanford.edu/LFG/9/pdfs/lfg04ddk.pdf.]

#refitem[Dalrymple, Mary, Ronald M. Kaplan & Tracy Holloway King. 2004. Linguistic generalizations over descriptions. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’04 conference*, 199–208. Stanford: CSLI Publications.]

#refitem[Dalrymple, Mary, Ronald M. Kaplan, John T. III Maxwell & Annie Zaenen (eds.). 1995. *Formal issues in Lexical-Functional Grammar*. Stanford: CSLI Publications.]

#refitem[Dalrymple, Mary, John Lamping & Vijay Saraswat. 1993. LFG semantics via constraints. In *Proceedings of the 6th conference of the European chapter of the ACL (EACL 1993)*, 97–105. Association for Computational Linguistics. DOI: 10.3115/976744.976757.]

#refitem[Dalrymple, Mary, Maria Liakata & Lisa Mackie. 2006. Tokenization and morphological analysis for Malagasy. *International Journal of Computational Linguistics & Chinese Language Processing* 11(4). 315–332.]

#refitem[de Marneffe, Marie-Catherine, Timothy Dozat, Natalia Silveira, Katri Haverinen, Filip Ginter, Joakim Nivre & Christopher D. Manning. 2014. Universal Stanford dependencies: A cross-linguistic typology. In *Proceedings of the 9th International Conference on Language Resources and Evaluation (LREC’14)*. Reykjavik.]

#refitem[de Paiva, Valeria & Tracy Holloway King. 2008. Designing testsuites for grammar-based systems in applications. In *COLING 2008: Proceedings of the workshop on Grammar Engineering Across Frameworks*, 49–56. Manchester. DOI: 10.3115/1611546.1611553.]

#refitem[Dione, Cheikh M. Bamba. 2014. LFG parse disambiguation for Wolof. *Journal of Language Modelling* 2(1). 105–165. DOI: 10.15398/jlm.v2i1.81.]

#refitem[Dipper, Stefanie. 2003. Implementing and documenting large-scale grammars – German LFG. *Arbeitspapiere des Instituts für Maschinelle Sprachverarbeitung (AIMS)* 9(1).]

#refitem[Dost, Ascander & Tracy Holloway King. 2009. Using large-scale parser output to guide grammar development. In Tracy Holloway King & Marianne Santaholma (eds.), *Proceedings of the 2009 workshop on Grammar Engineering Across Frameworks (GEAF 2009)*, 63–70. Association for Computational Linguistics. DOI: 10.3115/1690359.1690367.]

#refitem[Dyvik, Helge. 1999. The universality of f-structure: Discovery or stipulation? The case of modals. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’99 conference*, 1–11. Stanford: CSLI Publications.]

#refitem[Dyvik, Helge, Gyri Smørdal Losnegaard & Victoria Rosén. 2019. Multiword expressions in an LFG grammar for Norwegian. In Yannick Parmentier & Jakub Waszczuk (eds.), *Representation and parsing of multiword expressions*. Berlin: Language Science Press. DOI: 10.5281/zenodo.2579037.]

#refitem[Dyvik, Helge, Paul Meurer, Victoria Rosén, Koenraad De Smedt, Petter Haugereid, Gyri Smørdal Losnegaard, Gunn Inger Lyse & Martha Thunes. 2016. NorGramBank: A ‘deep’ treebank for Norwegian. In Nicoletta Calzolari, Khalid Choukri, Thierry Declerck, Marko Grobelnik, Bente Maegaard, Joseph Mariani, Asunción Moreno, Jan Odijk & Stelios Piperidis (eds.), *Proceedings of the 10th International Conference on Language Resources and Evaluation (LREC’16)*, 3555–3562. Portorož. http://www.lrec-conf.org/proceedings/lrec2016/summaries/943.html.]

#refitem[Earley, Jay. 1970. An efficient context-free parsing algorithm. *Communications of the ACM* 13(2). 94–102. DOI: 10.1145/362007.362035.]

#refitem[Fang, Ji & Tracy Holloway King. 2007. An LFG Chinese grammar for machine use. In Tracy Holloway King & Emily M. Bender (eds.), *Proceedings of the GEAF07 workshop*, 144–160. Stanford: CSLI Publications. http://csli-publications.stanford.edu/GEAF/2007/geaf07-toc.html.]

#refitem[Fellbaum, Christiane (ed.). 1998. *Wordnet: An electronic lexical database*. Cambridge, MA: The MIT Press. DOI: 10.7551/mitpress/7287.001.0001.]

#refitem[Findlay, Jamie Y., Roxanne Taylor & Anna Kibort. 2023. Argument structure and mapping theory. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 699–778. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185966.]

#refitem[Fokkens, Antske Sibelle. 2014. *Enhancing empirical research for linguistically motivated precision grammars*. Saarbrücken: Universität des Saarlandes. (Doctoral dissertation).]

#refitem[Forst, Martin. 2003. Treebank conversion – Establishing a testsuite for a broad-coverage LFG from the TIGER treebank. In *Proceedings of the 4th International Workshop on Linguistically Interpreted Corpora (LINC-03) at EACL 2003*, 205–216. Association for Computational Linguistics. https://www.aclweb.org/anthology/W03-2404.]

#refitem[Forst, Martin. 2007. Disambiguation for a linguistically precise German parser. *Arbeitspapiere des Instituts für Maschinelle Sprachverarbeitung (AIMS)* 13(3).]

#refitem[Forst, Martin, Tracy Holloway King & Tibor Laczkó. 2010. Particle verbs in computational LFGs: Issues from English, German, and Hungarian. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’10 conference*, 228–248. Stanford: CSLI Publications.]

#refitem[Fortmann, Christian & Martin Forst. 2004. An LFG grammar checker for CALL. In *Proceedings of the InSTIL/ICALL symposium: NLP and Speech Technologies in Advanced Language Learning Systems*.]

#refitem[Frank, Anette. 1996. A note on complex predicate formation: Evidence from auxiliary selection, reflexivization, passivization and past participle agreement in French and Italian. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’96 conference*. Stanford: CSLI Publications.]

#refitem[Frank, Anette, Tracy Holloway King, Jonas Kuhn & John T. III Maxwell. 1998. Optimality Theory style constraint ranking in large-scale LFG grammars. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’98 conference*, 1–16. Stanford: CSLI Publications.]

#refitem[Frank, Anette, Tracy Holloway King, Jonas Kuhn & John T. III Maxwell. 2001. Optimality Theory style constraint ranking in large-scale LFG grammars. In Peter Sells (ed.), *Formal and empirical issues in Optimality Theoretic syntax*, 367–397. Stanford: CSLI Publications.]

#refitem[Graham, Yvette. 2012. Deep syntax in statistical machine translation. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’12 conference*, 240–253. Stanford: CSLI Publications.]

#refitem[Graham, Yvette, Anton Bryl & Josef van Genabith. 2009. F-structure transfer-based statistical machine translation. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’09 conference*, 317–337. Stanford: CSLI Publications.]

#refitem[Graham, Yvette & Josef van Genabith. 2012. Exploring the parameter space in statistical machine translation via f-structure transfer. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’12 conference*, 254–270. Stanford: CSLI Publications.]

#refitem[Graver, Jenny. 2023. LFG and Celtic languages. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 1369–1406. Berlin: Language Science Press. DOI: 10.5281/zenodo.10186004.]

#refitem[Halvorsen, Per-Kristian. 1983. Semantics for Lexical-Functional Grammar. *Linguistic Inquiry* 14. 567–615.]

#refitem[Halvorsen, Per-Kristian & Ronald M. Kaplan. 1995. Projections and semantic description in Lexical-Functional Grammar. In Mary Dalrymple, Ronald M. Kaplan, John T. III Maxwell & Annie Zaenen (eds.), *Formal issues in Lexical-Functional Grammar*, 279–292. Stanford: CSLI Publications.]

#refitem[Haug, Dag. 2023. LFG and Dependency Grammar. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 1829–1859. Berlin: Language Science Press. DOI: 10.5281/zenodo.10186040.]

#refitem[Homola, Petr & Matt Coler. 2012. Machine translation using dependency representation. Presented at the LFG ’12 Conference.]

#refitem[Ivanova, Angelina, Stephan Oepen, Rebecca Dridan, Dan Flickinger, Lilja Øvrelid & Emanuele Lapponi. 2016. On different approaches to syntactic analysis into bi-lexical dependencies: An empirical comparison of direct, PCFG-based, and HPSG-based parsers. *Journal of Language Modelling* 4(1). 113–144. DOI: 10.15398/jlm.v4i1.101.]

#refitem[Jing, Hongyan. 2000. Sentence reduction for automatic text summarization. In *Proceedings of the 6th Applied Natural Language Processing Conference (ANLP’00)*. DOI: 10.3115/974147.974190.]

#refitem[Kaplan, Ronald M. 1987. Three seductions of computational psycholinguistics. In Peter Whitelock, Mary McGee Wood, Harold L. Somers, Rod Johnson & Paul Bennett (eds.), *Linguistic theory and computer applications*, 149–188. London: Academic Press. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 339–367).]

#refitem[Kaplan, Ronald M. 2009. Deep natural language processing for web-scale search. Presented at the LFG ’09 Conference.]

#refitem[Kaplan, Ronald M. & Joan Bresnan. 1982. Lexical-Functional Grammar: A formal system for grammatical representation. In Joan Bresnan (ed.), *The mental representation of grammatical relations*, 173–281. Cambridge, MA: The MIT Press. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 29–130).]

#refitem[Kaplan, Ronald M., Richard Crouch, Tracy Holloway King, Michael Tepper & Danny Bobrow. 2005. A note-taking appliance for intelligence analysts. In *Proceedings of the International Conference on Intelligence Analysis*.]

#refitem[Kaplan, Ronald M. & Tracy Holloway King. 2003. Low-level markup and large-scale LFG grammar processing. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’03 conference*, 238–249. Stanford: CSLI Publications.]

#refitem[Kaplan, Ronald M. & John T. III Maxwell. 1996. *LFG Grammar Writer’s Workbench*. Xerox Palo Alto Research Center. Palo Alto, CA. https://www.researchgate.net/profile/John_Maxwell5/publication/2760068_Grammar_Writer’s_Workbench/links/0c96052405e97928e9000000.pdf.]

#refitem[Kaplan, Ronald M., John T. III Maxwell, Tracy Holloway King & Richard Crouch. 2004. Integrating finite-state technology with deep LFG grammars. In *Proceedings of the Workshop on Combining Shallow and Deep Processing for NLP at the European Summer School on Logic, Language, and Information (ESSLLI)*.]

#refitem[Kaplan, Ronald M., Klaus Netter, Jürgen Wedekind & Annie Zaenen. 1989. Translation by structural correspondences. In *Proceedings of the 4th conference of the European chapter of the ACL (EACL 1989)*, 272–281. Association for Computational Linguistics. DOI: 10.3115/976815.976852. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 311–330).]

#refitem[Kaplan, Ronald M. & Paula S. Newman. 1997. Lexical resource reconciliation in the Xerox Linguistic Environment. In *Proceedings of the ACL workshop on Computational Environments for Grammar Development and Engineering*. Association for Computational Linguistics.]

#refitem[Kaplan, Ronald M. & Jürgen Wedekind. 1993. Restriction and correspondence-based translation. In *Proceedings of the 6th conference of the European chapter of the ACL (EACL 1993)*, 193–202. Association for Computational Linguistics. DOI: 10.3115/976744.976768.]

#refitem[Kaplan, Ronald M. & Jürgen Wedekind. 2023. Formal and computational properties of LFG. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 1035–1082. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185982.]

#refitem[Khader, I. R. M. A. K. 2003. *Evaluation of an English LFG-based grammar as error checker*. Manchester: University of Manchester. (M.Sc. thesis).]

#refitem[Kifle, Nazareth Amlesom. 2011. *Tigrinya applicatives in Lexical-Functional Grammar*. Bergen: University of Bergen. (Doctoral dissertation).]

#refitem[Kim, Roger, Mary Dalrymple, Ron Kaplan & Tracy Holloway King. 2003. Multilingual grammar development via grammar porting. In *Proceedings of the 17th Pacific Asia Conference on Language, Information and Computation*, 98–105.]

#refitem[King, Tracy Holloway. 2011. (Xx∗-)linguistics: Because we love language. *Linguistic Issues in Language Technology: Interaction of Linguistics and Computational Linguistics* 6. DOI: 10.33011/lilt.v6i.1253.]

#refitem[King, Tracy Holloway. 2016. Theoretical linguistics and grammar engineering as mutually constraining disciplines. In Doug Arnold, Miriam Butt, Berthold Crysmann, Tracy Holloway King & Stefan Müller (eds.), *Proceedings of the joint 2016 conference on Head-Driven Phrase Structure Grammar and Lexical Functional Grammar*, 339–359. Stanford: CSLI Publications.]

#refitem[King, Tracy Holloway & Mary Dalrymple. 2004. Determiner agreement and noun conjunction. *Journal of Linguistics* 4(1). 69–104. DOI: 10.1017/s0022226703002330.]

#refitem[King, Tracy Holloway, Stefanie Dipper, Anette Frank, Jonas Kuhn & John T. III Maxwell. 2000. Ambiguity management in grammar writing. In *Proceedings of the Linguistic Theory and Grammar Implementation workshop at European Summer School in Logic, Language, and Information (ESSLLI-2000)*.]

#refitem[King, Tracy Holloway, Stefanie Dipper, Anette Frank, Jonas Kuhn & John T. III Maxwell. 2004. Ambiguity management in grammar writing. *Research on Language and Computation* 2. 259–280. DOI: 10.1023/b:rolc.0000016784.26446.98.]

#refitem[King, Tracy Holloway, Martin Forst, Jonas Kuhn & Miriam Butt. 2005. The feature space in parallel grammar writing. *Research on Language and Computation* 3(2). 139–163. DOI: 10.1007/s11168-005-1295-z.]

#refitem[King, Tracy Holloway & John T. III Maxwell. 2007. Overlay mechanisms for multi-level deep processing applications. In Tracy Holloway King & Emily M. Bender (eds.), *Proceedings of the GEAF07 workshop*, 182–2002. Stanford: CSLI Publications. http://csli-publications.stanford.edu/GEAF/2007/geaf07-toc.html.]

#refitem[Kipper, Karin, Hoa Trang Dang & Martha Palmer. 2000. Class-based construction of a verb lexicon. In *Proceedings of the 17th National Conference on Artificial Intelligence (AAAI-2000)*.]

#refitem[Knight, Kevin & Daniel Marcu. 2000. Statistics-based summarization – step one: Sentence compression. In *Proceedings of the 17th National Conference on Artificial Intelligence (AAAI-2000)*.]

#refitem[Korsak, Katarzyna Magdalena. 2018. *LFG-based universal dependencies for Norwegian*. Oslo: University of Oslo. (MA thesis).]

#refitem[Krasnowska-Kieraś, Katarzyna & Agnieszka Patejuk. 2015. Integrating Polish LFG with external morphology. In Markus Dickinson, Erhard Hinrichs, Agnieszka Patejuk & Adam Przepiórkowski (eds.), *Proceedings of the 14th international workshop on Treebanks and Linguistic Theories (TLT14)*, 134–147.]

#refitem[Kuhn, Jonas. 2023. LFG, Optimality Theory and learnability of languages. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 961–1032. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185980.]

#refitem[Laczkó, Tibor & György Rákosi. 2008–2019. *HunGram: An XLE implementation*. Tech. rep. Debrecen: University of Debrecen.]

#refitem[Lenat, Doug. 1995. CYC: A large-scale investment in knowledge infrastructure. *Communications of the ACM* 38(11). DOI: 10.1145/219717.219745.]

#refitem[Levin, Beth. 1993. *English verb classes and alternations*. Chicago: University of Chicago Press.]

#refitem[Masuichi, Hiroshi, Tomoko Ohkuma, Hiroki Yoshimura & Yasunari Harada. 2003. Japanese parser on the basis of the Lexical-Functional Grammar formalism and its evaluation. In *Proceedings of the 17th Pacific Asia Conference on Language, Information and Computation*.]

#refitem[Maxwell, John T. III. 2006. Efficient generation from packed input. In Miriam Butt, Mary Dalrymple & Tracy Holloway King (eds.), *Intelligent linguistic architectures: Variations on themes by Ronald M. Kaplan*, 19–34. Stanford: CSLI Publications.]

#refitem[Maxwell, John T. III & Ronald M. Kaplan. 1989. An overview of disjunctive constraint satisfaction. In *Proceedings of the 4th International Workshop on Parsing Technologies (IWPT 1995)*, 18–27. Also published in Tomita (1991) as ‘A Method for Disjunctive Constraint Satisfaction’, and reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 381–402).]

#refitem[Maxwell, John T. III & Ronald M. Kaplan. 1993. The interface between phrasal and functional constraints. *Computational Linguistics* 19. 571–590.]

#refitem[McDonald, Ryan, Joakim Nivre, Yvonne Quirmbach-Brundage, Yoav Goldberg, Dipanjan Das, Kuzman Ganchev, Keith Hall, Slav Petrov, Hao Zhang, Oscar Täckström, Claudia Bedini, Núria Bertomeu Castelló & Jungmee Lee. 2013. Universal dependency annotation for multilingual parsing. In *Proceedings of the 51st annual meeting of the Association for Computational Linguistics*, 92–97. Association for Computational Linguistics.]

#refitem[Meßmer, Moritz & Mark-Matthias Zymla. 2018. The glue semantics workbench: A modular toolkit for exploring linear logic and glue semantics. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’18 conference*, 268–282. Stanford: CSLI Publications.]

#refitem[Meurer, Paul. 2009. A computational grammar for Georgian. In Peter Bosch, David Gabelaia & Jérôme Lang (eds.), *Logic, language, and computation: 7th International Tbilisi Symposium on Logic, Language, and Computation, TbiLLC 2007, Revised selected papers* (Springer Lecture Notes in Artificial Intelligence 5422), 1–15. Berlin: Springer. DOI: 10.1007/978-3-642-00665-4_1.]

#refitem[Minos, Panagiotis. 2014. *Development of a natural language parser for the LFG formalism*. Athens: National & Kapodistrian University of Athens. (MA thesis).]

#refitem[Mittendorf, Ingo & Louisa Sadler. 2006. A treatment of Welsh initial mutation. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’06 conference*, 343–364. Stanford: CSLI Publications.]

#refitem[Müller, Stefan. 1999. *Deutsche Syntax deklarativ: Head-Driven Phrase Structure Grammar für das Deutsche*. Tübingen: Max Niemeyer Verlag. DOI: 10.1515/9783110915990.]

#refitem[Müller, Stefan. 2015. The CoreGram project: Theoretical linguistics, theory development and verification. *Journal of Language Modelling* 3(1). 21–86. DOI: 10.15398/jlm.v3i1.91.]

#refitem[Oepen, Stephan, Helge Dyvik, Jan Tore Lønning, Erik Velldal, Dorothee Beermann, John Carroll, Dan Flickinger, Lars Hellan, Janne Bondi Johannessen, Paul Meurer, Torbjørn Nordgård & Victoria Rosén. 2004. Som å kapp-ete med trollet? Towards MRS-based Norwegian-English Machine Translation. In *Proceedings of the 10th International Conference on Theoretical and Methodological Issues in Machine Translation*.]

#refitem[Ørsnes, Bjarne. 2006. Creating raising verbs: An LFG-analysis of the complex passive in Danish. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’06 conference*, 386–405. Stanford: CSLI Publications.]

#refitem[Patejuk, Agnieszka & Adam Przepiórkowski. 2012. Towards an LFG parser for Polish: An exercise in parasitic grammar development. In Nicoletta Calzolari, Khalid Choukri, Thierry Declerck, Mehmet Uğur Doğan, Bente Maegaard, Joseph Mariani, Asunción Moreno, Jan Odijk & Stelios Piperidis (eds.), *Proceedings of the 8th International Conference on Language Resources and Evaluation (LREC’12)*, 3849–3852. European Language Resources Association (ELRA).]

#refitem[Patejuk, Agnieszka & Adam Przepiórkowski. 2014. Synergistic development of grammatical resources: A valence dictionary, an LFG grammar, and an LFG structure bank for Polish. In *Proceedings of the 13th International Workshop on Treebanks and Linguistic Theories (TLT13)*, 113–126. Department of Linguistics (SfS), University of Tübingen.]

#refitem[Pollard, Carl & Ivan A. Sag. 1994. *Head-Driven Phrase Structure Grammar*. Chicago: University of Chicago Press & CSLI Publications.]

#refitem[Przepiórkowski, Adam, Elżbieta Hajnicz, Agnieszka Patejuk, Marcin Woliński, Filip Skwarski & Marek Świdziński. 2014. Walenty: Towards a comprehensive valence dictionary of Polish. In *Proceedings of the 9th International Conference on Language Resources and Evaluation (LREC’14)*, 2785–2792.]

#refitem[Przepiórkowski, Adam & Agnieszka Patejuk. 2020. From Lexical Functional Grammar to Enhanced Universal Dependencies: The UD-LFG treebank of Polish. *Language Resources and Evaluation* 54. 185–221. DOI: 10.1007/s10579-018-9433-z.]

#refitem[Rädle, Roman, Michael Zöllner & Sebastian Sulger. 2011. eXLEpse: An Eclipse-based, easy-to-use editor for computational LFG grammars. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’11 conference*, 422–439. Stanford: CSLI Publications.]

#refitem[Reuer, Veit. 2003. Error recognition and feedback with Lexical Functional Grammar. *CALICO Journal* 20. 497–512. DOI: 10.1558/cj.v20i3.497-512.]

#refitem[Riezler, Stefan, Tracy Holloway King, Richard Crouch & Annie Zaenen. 2003. Statistical sentence condensation using ambiguity packing and stochastic disambiguation methods for Lexical-Functional Grammar. In *Proceedings of the 2003 Human Language Technology Conference of the North American chapter of the Association for Computational Linguistics*, 197–204. DOI: 10.3115/1073445.1073471.]

#refitem[Riezler, Stefan, Tracy Holloway King, Ronald M. Kaplan, Richard Crouch, John T. III Maxwell & Mark Johnson. 2002. Parsing the Wall Street Journal using a Lexical-Functional Grammar and discriminative estimation techniques. In *Proceedings of the 40th annual meeting of the Association for Computational Linguistics*. Philadelphia: Association for Computational Linguistics.]

#refitem[Riezler, Stefan & John T. III Maxwell. 2006. Grammatical machine translation. In *Proceedings of the Human Language Technology Conference of the NAACL, main conference*, 248–255. New York: Association for Computational Linguistics. DOI: 10.3115/1220835.1220867.]

#refitem[Rohrer, Christian & Martin Forst. 2006. Improving coverage and parsing quality of a large-scale LFG for German. In Miriam Butt, Mary Dalrymple & Tracy Holloway King (eds.), *Intelligent linguistic architectures: Variations on themes by Ronald M. Kaplan*. Stanford: CSLI Publications.]

#refitem[Rosén, Victoria. 2023. LFG treebanks. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 1169–1206. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185992.]

#refitem[Rosén, Victoria, Koenraad De Smedt, Paul Meurer & Helge Dyvik. 2012. An open infrastructure for advanced treebanking. In Jan Hajič, Koenraad De Smedt, Marko Tadić & António Branco (eds.), *Proceedings of the META-RESEARCH workshop on Advanced Treebanking at LREC’12*, 22–29. Istanbul: European Language Resources Association (ELRA).]

#refitem[Rosén, Victoria, Paul Meurer & Koenraad De Smedt. 2007. Designing and implementing discriminants for LFG grammars. In Miriam Butt & Tracy Holloway King (eds.), *Proceedings of the LFG ’07 conference*, 397–417. Stanford: CSLI Publications.]

#refitem[Rosén, Victoria, Paul Meurer & Koenraad De Smedt. 2009. LFG Parsebanker: A toolkit for building and searching a treebank as a parsed corpus. In Frank Van Eynde, Anette Frank, Gertjan van Noord & Koenraad De Smedt (eds.), *Proceedings of the 7th International Workshop on Treebanks and Linguistic Theories (TLT7)*, 127–133. Utrecht: LOT.]

#refitem[Rypa, Marikka & Ken Feuerman. 1995. CALLE: An exploratory environment for foreign language learning. In V. Holland, J. Kaplan & M. Sams (eds.), *Intelligent language tutors: Theory shaping technology*, 55–76. Lawrence Erlbaum Associates.]

#refitem[Sagot, Benoît & Pierre Boullier. 2006. Deep non-probabilistic parsing of large corpora. In *Proceedings of the 5th International Conference on Language Resources and Evaluation (LREC’06)*. Genoa: European Language Resources Association (ELRA). http://www.lrec-conf.org/proceedings/lrec2006/pdf/806_pdf.pdf.]

#refitem[Sagot, Benoît, Lionel Clément, Éric De La Clergerie & Pierre Boullier. 2006. The Lefff 2 syntactic lexicon for French: Architecture, acquisition, use. In *Proceedings of the 5th International Conference on Language Resources and Evaluation (LREC’06)*.]

#refitem[Sarveswaran, Kengatharaiyer & Miriam Butt. 2019. Computational challenges with Tamil complex predicates. In Miriam Butt, Tracy Holloway King & Ida Toivonen (eds.), *Proceedings of the LFG ’19 conference*, 272–292. Stanford: CSLI Publications.]

#refitem[Schneider, David & Kathleen F. McCoy. 1998. Recognizing syntactic errors in the writing of second language learners. In *ACL ’98/COLING ’98: Proceedings of the 36th annual meeting of the Association for Computational Linguistics and 17th International Conference on Computational Linguistics*, 1198–1204. Montréal: Association for Computational Linguistics. DOI: 10.3115/980691.980765.]

#refitem[Sells, Peter (ed.). 2001. *Formal and empirical issues in Optimality Theoretic syntax*. Stanford: CSLI Publications.]

#refitem[Sheil, Beau & Bjarne Ørsnes. 2006. Using a large external dictionary in an LFG grammar: The STO experiments. In Miriam Butt, Mary Dalrymple & Tracy Holloway King (eds.), *Intelligent linguistic architectures: Variations on themes by Ronald M. Kaplan*, 167–198. Stanford: CSLI Publications.]

#refitem[Shemtov, Hadar. 1997. *Ambiguity management in natural language generation*. Stanford: Stanford University. (Doctoral dissertation).]

#refitem[Szűcs, Péter. 2019. Left dislocation in Hungarian. In Miriam Butt, Tracy Holloway King & Ida Toivonen (eds.), *Proceedings of the LFG ’19 conference*, 293–313. Stanford: CSLI Publications.]

#refitem[Tomita, Masaru (ed.). 1991. *Current issues in parsing technology*. Dordrecht: Kluwer Academic Publishers. DOI: 10.1007/978-1-4615-3986-5.]

#refitem[Zaenen, Annie. 2023. Information structure. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 823–853. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185972.]

#refitem[Zweigenbaum, Pierre. 1991. Un analyseur pour grammaires lexicales-fonctionnelles. *TA Informations* 32. 19–34.]
