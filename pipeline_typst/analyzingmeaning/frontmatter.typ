#import "_b1_cover.typ": b1-cover
#import "template.typ": *
#import "refs.typ": *
// 前言与前置部分

// 封面
#b1-cover(
  layout: "light",
  motif: "bubbles",
  bg: rgb("#4a1c24"),
  bg2: rgb("#6b2a35"),
  accent: rgb("#e0b06a"),
  paper: rgb("#f7f1e9"),
  ink: rgb("#241417"),
  light-ink: rgb("#e9e2d8"),
  serif: true,
  tag: "SEMANTICS & PRAGMATICS · 语言学",
  title: "分析意义",
  subtitle: "语义学与语用学导论",
  orig: "Analyzing Meaning: An Introduction to Semantics and Pragmatics",
  edition-label: "第三版",
  authors: "Paul R. Kroeger　著",
  translator: "坟头草　译",
  source: "原著：Language Science Press，2022 · CC BY-SA 4.0",
  foot-right: "中文全译本 · 坟头草译",
  title-size: 44pt,
  sub-size: 24pt,
  auth-size: 12.5pt,
  en-size: 9pt,
  motif-x: 108mm,
  motif-y: 154mm,
  motif-scale: 0.86,
)

// 版权页
#page(numbering: none)[
  #set par(first-line-indent: 0pt)
  #v(10.5cm)
  #text(size: 9pt, fill: rgb("#555555"))[
    原书：Paul R. Kroeger. 2022. *Analyzing meaning: An introduction to semantics and pragmatics*. 3rd edn. (Textbooks in Language Sciences 5). Berlin: Language Science Press. 496 pp.\
    原书页面：#link("https://langsci-press.org/catalog/book/359")[langsci-press.org/catalog/book/359]\
    DOI：#link("https://doi.org/10.5281/zenodo.6855854")[10.5281/zenodo.6855854]\
    ISBN（电子版）：978-3-96110-390-4；ISBN（平装）：978-3-98554-048-8\
    原书版权：© 2022 Paul R. Kroeger，依 Creative Commons Attribution-ShareAlike 4.0 International（CC BY-SA 4.0）许可发布。\
    中文译本由坟头草翻译，依同一许可（CC BY-SA 4.0）发布；译文仅供学习与研究参考，如有疏漏，敬请指正。
  ]
]

// 目录
#page(numbering: none)[
  #set par(first-line-indent: 0pt)
  #show heading.where(level: 1): it => block(above: 0pt, below: 1.4em, width: 100%)[
    #align(center)[#text(size: 20pt, weight: "bold", fill: rgb("#1a3c6e"))[#it.body]]
  ]
  #show outline.entry.where(level: 1): it => {
    v(0.55em)
    strong(it)
  }
  #outline(title: [目录], depth: 4, indent: auto)
]

#set page(numbering: "1")
#counter(page).update(1)

// 前言（无编号标题）
#heading(level: 1, numbering: none, outlined: true, bookmarked: true)[前言]

本书从语言学的视角介绍人类语言中的意义研究。内容涵盖的主题相当广泛，包括词汇语义学、组合语义学和语用学。全书的研究路径以描写性和非形式化为主，但也引入了一些基本的逻辑记号。

本书的难度大体适合高年级本科生或刚入学的研究生。阅读前应已修过至少一学期的形态—句法课程，并熟悉一些音系学概念和术语；不要求事先具备形式逻辑或集合论基础。

语义学和语用学都是极其庞大的领域，其中任何一门的入门课程都足以（而且通常也确实）占满整个学期。因此，要用一门课对两个领域都作出合理的介绍绝非易事。不过，我相信把二者放在一起讲授是有充分理由的。

为了在相对有限的篇幅内覆盖如此广泛的主题，我对其中任何一个主题都未能展开到理想中的深度。正如书名所示，本书是一部真正的#sc[导论]：它力求为学生打下扎实的基础，为将来学习语义学和（或）语用学方面更高级、更专门的课程作准备。本书也可供从事罕见语言原始田野调查的学者参考，帮助他们撰写语法描写时细心而清楚地处理语义问题（这历来是许多描写语法的薄弱环节）。书中若干处还指出了所讨论材料与实际应用（例如词典编纂、翻译、语言教学以及自然语言处理）的关联。

全书分为六编：第一编 基础概念；第二编 词义；第三编 含义（包括间接言语行为）；第四编 组合语义学；第五编 情态、条件句与因果关系；第六编 时态与体。章节顺序十分重要：一般来说，每一章都相当倚重前面的章节。本书按一般的单学期课程模块设计。不过，如果授课教师需要减少讲授内容，可以跳过第 6 章（词汇义位关系）、第 15 章（内涵语境）、第 17 章（传信范畴）和（或）第 22 章（完成体的各种变体），而不至于破坏后续章节的连贯性。

除第一章外，大多数章都附有练习，并根据我在自己教学中的用法标为“讨论练习”或“家庭作业”。（其他教师当然可以按自己认为最合适的方式使用。）少数章只有“讨论练习”，另有两章（第 15 章和第 17 章）在本版中没有练习。许多主题的补充练习可参见 @Saeed2009 和 @Kearns2000。

#para[第三版前言]

第三版对某些章节作了较大幅度的修订。第 11 章的前半部分和第 18 章的后半部分已完全重写。修订第 11 章的目标之一，是尽量减少“规约隐涵”这一术语的使用，因为它一直是学生混淆的源头。第 14、15、16、19 章等内容也作了程度较轻的修订，几乎每一章都有小幅修改和订正。*Soli Deo Gloria*。

// 缩略语
#heading(level: 1, numbering: none, outlined: true, bookmarked: true)[缩略语]

#block[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #set text(size: 9.4pt)
  #columns(2, gutter: 1.6em)[
    #grid(columns: (auto, 1fr), column-gutter: 0.7em, row-gutter: 0.28em,
      text(weight: "bold")[acc], [宾格（accusative）],
      text(weight: "bold")[aux], [助动词（auxiliary）],
      text(weight: "bold")[cl], [量词（classifier）],
      text(weight: "bold")[comp], [补足语引导词（complementizer）],
      text(weight: "bold")[cond], [条件（conditional）],
      text(weight: "bold")[conject], [推测（conjecture）],
      text(weight: "bold")[cont], [进行（continuous）],
      text(weight: "bold")[contr], [对比（contrast）],
      text(weight: "bold")[cop], [系词（copula）],
      text(weight: "bold")[cos], [状态变化（Change of State）],
      text(weight: "bold")[dat], [与格（dative）],
      text(weight: "bold")[decl], [陈述（declarative）],
      text(weight: "bold")[deic], [指示（deictic）],
      text(weight: "bold")[dem], [指示词（demonstrative）],
      text(weight: "bold")[deon], [道义（deontic）],
      text(weight: "bold")[det], [限定词（determiner）],
      text(weight: "bold")[dim], [指小（diminutive）],
      text(weight: "bold")[dir], [直接证据（direct evidence）],
      text(weight: "bold")[emph], [强调（emphatic）],
      text(weight: "bold")[epis], [认识（epistemic）],
      text(weight: "bold")[erg], [作格（ergative）],
      text(weight: "bold")[excl], [排除式（exclusive）],
      text(weight: "bold")[exclam], [感叹（exclamation）],
      text(weight: "bold")[exis], [存在（existential）],
      text(weight: "bold")[exper], [经历体（experiential aspect）],
      text(weight: "bold")[f], [阴性（feminine）],
      text(weight: "bold")[frus], [挫折（frustrative）],
      text(weight: "bold")[fut], [将来（future）],
      text(weight: "bold")[gen], [属格（genitive）],
      text(weight: "bold")[hon], [敬语（honorific）],
      text(weight: "bold")[imp], [祈使（imperative）],
      text(weight: "bold")[impf], [未完成过去时（法语 imparfait）],
      text(weight: "bold")[int], [亲密语体（intimate speech）],
      text(weight: "bold")[intr], [不及物（intransitive）],
      text(weight: "bold")[inan], [无生（inanimate）],
      text(weight: "bold")[ind], [陈述式（indicative）],
      text(weight: "bold")[ipfv], [未完成体（imperfective）],
      text(weight: "bold")[lnk], [连接词（linker）],
      text(weight: "bold")[loc], [处所（locative）],
      text(weight: "bold")[m], [阳性（masculine）],
      text(weight: "bold")[nec], [必然（necessity）],
      text(weight: "bold")[neg], [否定（negative）],
      text(weight: "bold")[nom], [主格（nominative）],
      text(weight: "bold")[npst], [非过去（non-past）],
      text(weight: "bold")[obj], [宾语（object）],
      text(weight: "bold")[pejor], [贬义（pejorative）],
      text(weight: "bold")[pfv], [完成体（perfective）],
      text(weight: "bold")[pl], [复数（plural）],
      text(weight: "bold")[pol], [礼貌（polite）],
      text(weight: "bold")[poss], [领属（possessive）],
      text(weight: "bold")[potent], [潜能（potentive）],
      text(weight: "bold")[pred], [谓语性（predicative）],
      text(weight: "bold")[prf], [完成（perfect）],
      text(weight: "bold")[prob], [概率（probability）],
      text(weight: "bold")[prog], [进行体（progressive）],
      text(weight: "bold")[prtcl], [小品词（particle）],
      text(weight: "bold")[ps], [简单过去时（法语 passé simple）],
      text(weight: "bold")[pst], [过去（past）],
      text(weight: "bold")[ptcp], [分词（participle）],
      text(weight: "bold")[q], [疑问（question）],
      text(weight: "bold")[rel], [关系化标记（relativizer）],
      text(weight: "bold")[sbjv], [虚拟式（subjunctive）],
      text(weight: "bold")[sg], [单数（singular）],
      text(weight: "bold")[stat], [状态（stative）],
      text(weight: "bold")[subj], [主语（subject）],
      text(weight: "bold")[tr], [及物（transitive）],
    )
  ]
]

// 重置标题计数器，使正文第一编从 1 开始
#counter(heading).update((0,))
