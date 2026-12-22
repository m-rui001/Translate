#import "../template.typ": *

// 与 template.typ 中的 refitem 版式一致
#let refitem(body) = block(width: 100%, above: 0pt, below: 0.42em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.3em, justify: false, leading: 0.72em)
  #set text(size: 8.9pt)
  #body
]

// 左侧竖线表示的 f-结构
#let fst(..rows) = block(above: 0.25em, below: 0.25em, stroke: (left: 0.7pt + luma(45)), inset: (left: 0.45em, y: 0.1em), {
  grid(columns: (auto, 1fr), column-gutter: 0.42em, row-gutter: 0.12em,
    align: (left + top, left + top),
    ..rows.pos().map(r => {
      if type(r) == array and r.len() == 2 {
        (text(weight: "bold", size: 8.7pt, r.at(0)), text(size: 8.7pt, r.at(1)))
      } else {
        grid.cell(colspan: 2, text(size: 8.7pt, r))
      }
    }).flatten())
})

// 双行逐词对照
#let inter(..pairs) = grid(
  columns: pairs.pos().len(), column-gutter: 0.42em, row-gutter: 0.1em, align: center,
  ..pairs.pos().map(p => p.at(0)).flatten(),
  ..pairs.pos().map(p => text(size: 8.0pt, fill: luma(75), p.at(1))).flatten()
)

#chap(28, [LFG 与南岛语])
#byline[I 瓦扬·阿尔卡（I Wayan Arka）、叶立真（Li-Chen Yeh）]
#affil[澳大利亚国立大学（The Australian National University）]

#abstract[
南岛语（Austronesian，AN）语言以其多样的语法特征著称于众多类型学与描写性研究。它们的特性为检验句法理论中的各种假设提供了肥沃的土壤。在本章中，我们表明，LFG 的并行对应架构可以作为一种有力的工具，用于针对具体语言的语言学分析，同时精确刻画西岛语与东岛语内部及彼此之间的跨语言差异。LFG 能够灵活地纳入各种分析测试，例如用副词插入和附着词位置检验成分结构，用反身回指约束、名词标示和代词索引检验论元的句法地位。尽管南岛语对传统的主语句法概念以及语法关系与语法功能之间的映射提出了挑战，我们表明，这种多维度的语法观和投射设计能够有效地处理这些挑战，并产生一种连贯的南岛语比较表征，以便按其各自的类型学类别追踪形态句法阶段。
]

#block(width: 100%, above: 0em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #set text(size: 8.4pt, fill: luma(85))
  I Wayan Arka & Li-Chen Yeh. 2023. LFG and Austronesian languages. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 1289–1367. Berlin: Language Science Press. DOI: 10.5281/zenodo.10186000.
]

#sec[引言]

南岛语（AN）世界包含一个庞大而多样的语系，其地理分布横跨从太平洋西北部的台湾南岛语，到最西端的马达加斯加语，南大洋洲的毛利语，东北部的夏威夷语，以及最东端的拉帕努伊语。事实上，这种地理分布是史前时期说南岛语的社群定居的历史结果（Pawley & Pawley 1998; Bellwood 2007: 242）。广泛分布于亚太地区的人们的历史，见证了南岛语构成单一语系的谱系连续性。

最初，南岛语的扩散始于太平洋岛链北部的台湾岛，位于东亚大陆本土之外（Pawley 2002, Bellwood 2007, Skoglund et al. 2016, Blust 2019）。台湾岛上母语使用的语言是原始南岛语（Proto-AN）的直接后裔（Blust 1999）。这些语言统称为台湾南岛语（Formosan languages），它们与其余南岛语的共同祖先——原始马六甲-波利尼西亚语（Proto-Malayo-Polynesian，PMP）——是姐妹关系。

南岛语的扩张分波次发生，按时间顺序排列如下（Adelaar 1989, Bellwood 2007: 201–254）。PMP 分支在从台湾向菲律宾扩散时开始分裂（约公元前 2200 年），同时有早期移民定居密克罗尼西亚。此外还有从菲律宾向印度-马来西亚的扩散，以及向东进入新几内亚和俾斯麦群岛的扩散。俾斯麦群岛的定居时间约为公元前 1350 年。后来，扩散在公元前 1200 年至 900 年间进一步向东进入太平洋（例如所罗门群岛、瓦努阿图、新喀里多尼亚、斐济、汤加和萨摩亚）。公元 600 年之后，南岛语人群定居东波利尼西亚，而来自婆罗洲的移民约在公元 500 年抵达马达加斯加。

上述南岛语迁徙史展示了南岛语的地理分布。同时，它也显示了南岛语形态句法各种原型特征历时演变的进程，并为南岛语类型学提供了一般性指南。一个主要的类型学区分可以划在西岛语（Western AN）和东岛语（Eastern AN）之间。

西岛语群#sym.wj;#footnote[在本章中，西岛语（Western AN）用作对称语态语言的统称。它不同于 Himmelmann（2005）的地理标签“Western Austronesian”，后者涵盖所有非大洋洲语言。]#sym.wj;包括台湾、菲律宾、印度尼西亚西部、马来西亚和马达加斯加的语言。这些语言通常以强健的“交替”和“对称语态”系统为特征，它们使用动词形态标记将一个非施事论元标为语法主语（subj）或枢纽（pivot），而不将施事论元降级为旁格（oblique）（第 4 节讨论）。西岛语语态系统的这种非降级特性，不同于印欧语如英语中常见的主动—被动语态交替系统。

西岛语的对称语态系统对许多语法框架提出了挑战，包括 LFG 中标准词汇映射理论的某些版本。对称语态系统的非降级特性允许一种类被动结构，其中选择一个非施事题元角色作为主语，称为受事（或经历者）语态；但与被动不同，非主语施事角色具有最显著的核心地位。这导致其语义显著性与句法显著性之间的错配：语义上最显著的（施事）论元并不是最优先的（subj）论元。识别这种错配的诊断工具涉及反身回指约束（见第 2 节）。反身回指约束的表层实现允许反身代词被同时具有最低和最高显著语法功能的先行词约束。尽管这对许多语法框架构成挑战，这种不寻常而精细的语态交替变异，最好由 LFG 架构的多层论元结构来解释，它处理语法功能与语法关系之间的关联。

东岛语群#sym.wj;#footnote[东岛语语言在文献中通常被称为前置领属语（preposed-possessor）语言、大洋洲语言或印度尼西亚东部的孤立语。]#sym.wj;包括东帝汶、新几内亚和大洋洲的语言。与对称语态语言相反，东岛语不再在语义—形态—句法接口保持分层区分。我们称这些语言为非交替型，因为在西岛语中看到的典型的语义角色作为语法主语的交替选择，在这些语言中不再出现。相反，东岛语以其他特性为特征，例如系统性的代词索引的出现，以及其语法其他部分复杂性的增加，如其丰富的连动结构（SVC）和小句补足语化（见第 5 节）。代词索引范式是东岛语独有的一项特征，就此而言，它们可称为索引型语言。

索引型语言在复杂结构中表现出独特的特性，这些特性对于类型学比较颇有吸引力，对于理论检验也很重要。这些语言在区分 (x)comp（即具有/不具有共享缺失主语的从句补足语化：见 Vincent 2023 [本卷] 及本章第 5 节）方面显示出惊人的一致性，同时在常规补足语化与复杂谓语之间的结构紧密性方面也显示出显著差异。后者通常被归入 SVC 的一般标题之下。在许多句法理论中，要把握不同种类 (x)comp（例如控制、SVC 以及并列和从属中的多动词结构）之间的区别并不总是直截了当的。尽管如此，从 LFG 视角可以有效证明几种关于论元空缺策略区别的清晰案例；关键在于，这里不需要移位（参见 Sells 2023 [本卷] 对 LFG 与转换语法中控制/提升补足语传统分析的比较）。相反，LFG 视角能够清楚地说明，带/不带显性语态标记的动词形式如何作为检验 (x)comp 核心地位的诊断工具，以及语态形态（以及否定）如何构成区分补足语化与 SVC 的标准。甚至 SVC 中复杂事件构成的类复合结构，也可以通过不同语言维度上相互关联的指定来把握（见第 5.2 节）。

尽管上述描写已经对西岛语与东岛语之间的主要类型学差异提供了一般性指示，但关于南岛语形态句法的类型学多样性，还应指出两个要点。

第一，并非所有西岛语都表现相同。对称语态语言通常进一步分为“菲律宾型”和“印度尼西亚型”，因为它们在语序（参见第 3 节）、允许作为优先论元的语义角色数量（参见第 4.2 节）以及格标记标示和应用构式（参见第 4.3 节）方面具有不同特征。尽管大多数西岛语可以进一步分类，一些过渡性语言并不遵循任一类型的类型学轮廓（Kroeger 2023）。台湾的某些西岛语甚至在句法上表现出可争议的不对称特征（参见第 4.4 节）。

此外，地理与类型学并不总是整齐对应。例如，苏门答腊南海岸外某些屏障岛语言，如明打威语（Mentawai）（Lenggang et al. 1978, Arka 2006）、恩加诺语（Enggano）（Crowley n.d., Hemmings in preparation）和尼亚斯语（Nias）（Brown 2001），并不表现出西岛语群所见的那种对称语态特性，而是在动词上发展出了编码主语的人称标记前缀，类似于印度尼西亚南部/东部某些离群南岛语中的主格（nom）主语前缀，如松巴岛的坎贝拉语（Kambera）（Klamer 1998）和西巴布亚的沃伊语（Wooi）（Sawaki 2016）。苏拉威西岛使用的望加锡语（Makassarese）具有像菲律宾型那样无标记的语序，但在动词谓语上也表现出系统性的代词索引。在望加锡语中，通过分裂句表达对比焦点时，可以观察到语序变化的过渡状态（参见第 6 节）。

从类型学上看，南岛语系高度多样，包含各种过渡性语言，构成两个异质的宏观语群。这种多样性给描写和比较分析带来了困难，尤其是对于长期存在且常有争议的、具有类型学和理论意义的话题，例如作格性，或表层语法关系与深层语义—句法论元结构之间复杂的相互关联。尽管如此，LFG 的并行对应架构为在这些话题上对南岛语语法作连贯且可比较的描写表征提供了必要的灵活性。

在本章中，我们展示 LFG 如何作为一种描写和分析工具，用于捕捉这些选定话题上南岛语语言多样性的类型学范围。我们首先强调 LFG 的模块化设计及其在模拟南岛语语态系统的形态句法运作中的应用（第 2 节），然后说明 LFG 框架如何捕捉语序变异（第 3 节）、语法功能与配列（第 4 节）、复杂论元共享构式（第 5 节）以及信息结构（第 6 节）。

#sec[LFG 的模块化设计与南岛语语言学]

LFG 在设计上是模块化的。从 LFG 视角看，语言被理解为多个维度的语言信息，每个维度构成一个单独的模块或结构，各有其自身的形式属性。不同结构彼此并行，但由对应原则连接，如 Belyaev 2023b [本卷] 所介绍。

在标准 LFG 框架中，传统句法结构主要在兩個结构层级上表征：成分结构（c-结构）和功能结构（f-结构）。成分的排列和句法范畴在 c-结构中分析，而论元的语法功能（gfs）和语法特征则在 f-结构中处理，详见 Belyaev 2023a [本卷]。在后来的发展中，词汇映射理论（LMT）提出了语义论元结构（a-结构），以捕捉跨语言的语法功能交替（Bresnan & Kanerva 1989）；另见 Findlay et al. 2023 [本卷]。Bresnan & Kanerva（1989）提出，a-结构被表征为一个语义角色列表，这些角色直接映射到语法功能上。Bresnan & Kanerva（1989）的 LMT 很好地解释了像英语这样的语言中的语态和替代论元实现，例如被动化中施事的 subj（主语）—obl（旁格）交替。

然而，西岛语丰富的语态系统给这一版本的 LMT 带来了问题，以致语义 a-结构和传统的语法功能分析无法维持。基于西岛语的数据（本章将详细讨论），我们反对 Bresnan & Kanerva（1989）版本的映射理论；关于证据和论证的全面考察，见 Arka（2003a: 119–124）。考虑以下巴厘语（1）和普尤马语（2）的例子：

#ex(1)[
  #set text(size: 9.0pt)
  #grid(columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.2em,
    [巴厘语（WMP，印度尼西亚）（Arka，本人知识）#sym.wj;#footnote[本章中，语言首次出现时根据 Glottolog 的信息给出其语言学和地理分类，以便定位语言之间的谱系和类型学关系。WMP 和 CEMP 分别代表西部马六甲-波利尼西亚语和中东部马六甲-波利尼西亚语。]#sym.wj;],
    [],
  )
  #grid(columns: (2.2em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 7, column-gutter: 0.42em, row-gutter: 0.1em, align: center,
        [[Tiang]#sub[subj]], [1sg], [ng-ejang], [av-put], [[nasi]#sub[obj]], [rice], [[\*(di) bodag-e]#sub[obl loc]],
        [], [‘我’], [], [], [], [], [—],
      )
      ‘我把米饭放进篮子里。’
    ],
    [b.], [
      #grid(columns: 7, column-gutter: 0.42em, row-gutter: 0.1em, align: center,
        [[Nasi-ne]#sub[subj]], [rice-def], [∅-ejang], [uv-put.rice], [[tiang]#sub[obj]], [1sg], [[\*(di) bodag-e]#sub[obl loc]],
        [], [], [], [], [‘我’], [], [—],
      )
      ‘我把米饭放进篮子里。’
    ],
  )
]

#ex(2)[
  #set text(size: 9.0pt)
  普尤马语（台湾南岛语）（Teng 2008: 47–48）
  #grid(columns: (2.2em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 5, column-gutter: 0.45em, row-gutter: 0.1em, align: center,
        [Tr#text(size: 7.5pt)[⟨em⟩]akaw], [〈av〉steal], [[dra paisu]#sub[obl]], [indf.obl money], [[i isaw]#sub[subj.]],
        [], [], [], [], [sg.nom Isaw],
      )
      ‘Isaw 偷了钱。’
    ],
    [b.], [
      #grid(columns: 6, column-gutter: 0.42em, row-gutter: 0.1em, align: center,
        [[Tu=]#sub[obj]], [3gen=], [trakaw-anay], [steal-cv], [[i tinataw]#sub[subj]], [his.mother],
        [], [], [], [], [sg.nom], [],
        [], [‘他’], [], [], [], [],
      )
      #grid(columns: 2, column-gutter: 0.45em, row-gutter: 0.05em, align: center,
        [[dra paisu]#sub[obl]], [indf.obl money],
        [—], [—],
      )
      ‘他偷了钱给他母亲。’
    ],
  )
]

上述例子代表了南岛语语态系统及其相关论元实现的两个显著特征。第一，动词语态形态标记 subj 选择（参见第 4 节）。施事语态（av），在巴厘语（1a）中由 ng- 表示，在普尤马语（2a）中由 ⟨em⟩ 表示，选择最像施事的角色，即 A（分别为 tiang 和 Isaw）作为 subj。#sym.wj;#footnote[遵循语言类型学的标准惯例（Comrie 1978, Dixon 1979, Croft 2003, Haspelmath 2007 等），我们采用以下缩略语表示概括的语义角色：A 代表最像施事的论元，P 代表及物谓语中最像受事的论元。值得注意的是，P 大致等同于角色与指称语法（Role and Reference Grammar）中的经历者（U）宏观角色（Foley & Van Valin 1984）。]#sym.wj;巴厘语中的受事语态（uv）由零前缀表示，选择类似受事（P）的角色作为 subj，如（1b）；而普尤马语中的传递语态（cv）选择边缘角色，如（2b）中的受益者“母亲”#sym.wj;#footnote[在南岛语语言学中，非 av 或 uv 也常称为宾语语态（Objective Voice）（Kroeger 1993）。它是选择施事以外的某些语义角色作为 subj/pivot 的语态类型。在菲律宾和台湾的南岛语中，通常有不同类型的 uv，以其 subj 相关的语义角色命名，各有自己的动词形态，例如（2）中普尤马语传递语态（cv）的 -anay。]#sym.wj;（关于 subj/pivot 的属性及南岛语语态系统的类型学，见第 4.2 节）。这些南岛语中的语态称为对称语态。其对称性的证据来自这样的事实：施事和非施事角色同样可以由语态形态选择为“优先论元”，在 LFG 中分析为 subj/pivot（Kroeger 1993, Manning 1994, Arka 2003a, Falk 2006）。此外，对称性还见于动词标记，尤其在普尤马语中，不同语态类型（如 av 和 cv）同样有标记。#sym.wj;#footnote[巴厘语和普尤马语属于西岛语的两个不同次类：印度尼西亚型和菲律宾型。它们在语态区分的数量和类型以及非主语论元的句法属性（例如 av 中 P 的旁格性）上有所不同（参见第 4 节）。注意，巴厘语的 uv 动词也被分析为“有标记的”；基于其与 av 动词的对比形式，它被实现为零 uv 前缀。]#sym.wj;

第二，（1b）和（2b）中的非 av 交替不是被动化。也就是说，在巴厘语 uv 和普尤马语 cv 中，将一个非 A 角色提升或选择为 subj，并不伴随 A 降级为 obl 这一较低等级的功能。在功能上，A 论元是 obj（宾语）；它在结构中保留其核心地位。这在巴厘语中清楚可见，其中（1b）的 uv 结构中的 A 紧跟在动词之后，作为一个光杆名词短语（NP），就像（1a）中 av 动词的 obj 一样。注意，巴厘语中的 obl 由介词标示。此外，巴厘语确实有被动语态，在这种情况下施事作为 obl 出现（见 Arka 2003a）。同样，普尤马语中 cv 动词的 A 实现为光杆属格（gen）附着词。普尤马语中的自由 obl 名词也带介词标示，如果它是代词，则有不同于 gen 或 nom（主格）#sym.wj;#footnote[注意，普尤马语是作格语言。在 Teng（2008）中，nom 指指派给 subj 的格。它不应与主格—宾格语言中的主格格混淆。见第 4.4 节的讨论。]#sym.wj;形式的特殊 obl 形式（见 Teng 2008: 63）。Bresnan & Kanerva（1989）的经典 LMT 方法无法解释 uv 中施事作为 obj 的替代实现，如巴厘语（1b）和普尤马语（2b）的 cv，因为施事固有地被归类为 [−o]（即不像宾语），因而只允许被动语态中所见的 subj—obl 交替。

为了在 LFG 中捕捉 uv 中 A 的非降级以及南岛语语态交替的其他显著类型学和形态句法特性，我们区分 gfs 与 grs（语法关系，Grammatical Relations）。grs 是小句内部关系，反映谓语与其依存成分之间的语义—句法依存。它们构成 Manning（1994）、Arka（2003a）和 Arka & Manning（2008）中所谓的句法化 a-结构。这种句法化 a-结构不同于 Bresnan & Kanerva（1989）经典 LMT 中的语义 a-结构，它除了包含结构显著性（其中包括题元排序）之外，还纳入关于核心性/旁格性的句法信息。尽管 grs 和 gfs 属于不同的结构层次，但二者相互关联，并通过连接原则一起映射。在南岛语中，映射由动词语态标记和/或索引标示，取决于可用的编码资源。尽管并非所有 LFG 分析都假定并接受 gf—gr 区分，我们主张，要一致地解释既表现出宾格特性又表现出作格特性的语言（如巴厘语和印度尼西亚语等西岛语）中的语态交替及相关替代论元实现，这一区分是必不可少的。

我们使用不同的约定标签来避免 grs 与 gfs 混淆：gfs 用小型大写（如 SUBJ、OBJ），grs 用小写（如 subject、object）。我们通过考虑南岛语语言学描写和类型学研究中近期的发现（例如反身回指约束），来阐明 gf—gr 区分的重要性。巴厘语动词 jang“放置”的非正式 gr 或 a-结构表征见（3a），其简化表征见（3b）。（3）中的 a-结构勾勒出 jang 是一个三位谓语，具有核心论元（即施事和受事）以及第三个非核心旁格方位（loc）（即位置）。在我们的分析中，我们采用竖线（|）来明确划分论元类别，在论元结构列表中区分核心论元与旁格或非核心论元。这一约定补充了词典中 a-结构表征所指定的配价信息。#sym.wj;#footnote[句法核心性/旁格性与配价是不同的句法属性，分别关涉一个论元是否为核心以及谓语带多少个论元。这些属性并不总是能从谓语的语义预测，正如不同语言在表达同一事件时使用等价动词而具有不同句法论元结构所显示的变异。例如，动词 give 在语义上是三位谓语，涉及给予者、接受者和礼物。然而，语言在如何句法实现这些论元上各不相同。巴厘语 baang“给”只允许双及物构式，没有与格交替（Arka 2003b: 63–63），而英语允许动词 give 根据语境要么像巴厘语那样作双及物，要么作带旁格第三论元的单及物。此外，像印度尼西亚语这样的语言表现出由应用形态促成的双及物/及物交替。因此，这种词汇特定的句法信息必须编码在句法化 a-结构中，而不是词典中的语义结构中。Arka（2003a）的工作提供了来自巴厘语的详细证据支持这一观点。]#sym.wj;

#ex(3)[
  #set text(size: 9.0pt)
  jang 的句法化论元结构（巴厘语）：\
  a. ‘put〈arg1:agent#sub[(subject)], arg2:patient#sub[(object)] | arg3:location#sub[(oblique)]〉’\
  b. ‘put〈1:agt, 2:pt | 3:loc〉’
]

关于（3）中 grs 的表征，应注意以下几点。第一，grs 在概念上反映事件识解和参与者角色，表示“谁对谁做了什么”。这是句法化 a-结构中配价和及物性信息的语义—概念基础。配价信息指定论元的数量（例如一个、两个或三个论元），而句法/语义及物性指定论元类型（即核心或旁格，以及相关的语义角色）。（3）中的巴厘语动词 jang 是一个三位及物谓语，有两个核心论元，1:agent 和 2:patient，以及一个非核心论元，3:location。为了比较类型学的目的，1:agent 和 2:patient 将分别称为 subject 和 object（注意小写）。它们大致对应于类型学家的标签 A 和 P/O，与表层 gfs（subj 和 obj）相区别。

动词上的语态形态调节 gr—gf 映射。例如，（1b）中的巴厘语 uv 和（2b）中的普尤马语 cv 分别选择 2:patient 和 2:beneficiary 作为 subj/pivot。这些 uv 结构导致 gf 与 gr 显著性的错配，非正式地以交叉线表示。

#ex(4)[
  #set text(size: 9.0pt)
  #grid(columns: (1fr, 1fr), column-gutter: 1.2em, align: top,
    [
      a. （1b）中的巴厘语 uv\
      #grid(columns: 3, column-gutter: 0.8em, align: center,
        [subj], [obj], [obl],
        [↘], [↙], [—],
      )\
      ‘uv.put〈1:agt, 2:pt | 3:loc〉’
    ],
    [
      b. （2b）中的普尤马语 cv\
      #grid(columns: 3, column-gutter: 0.8em, align: center,
        [subj], [obj], [obl],
        [↘], [↙], [—],
      )\
      ‘steal.cv〈1:agt, 2:ben | 3:pt〉’
    ],
  )
]

通过区分 grs 和 gfs，我们能够反映上述（4）中非 av 结构中的显著性错配。这一点从南岛语中反身回指约束与语态交替的互动可以清楚看出。例如，av—uv 语态交替不影响反身回指约束的可接受性，如巴厘语（5）中的 awakne 和噶玛兰语（6）中的 izipna 所示。为简便起见，下面只给出表示反身回指约束的 f-结构。

#ex(5)[
  #set text(size: 9.0pt)
  巴厘语（Arka 2003a: 178）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 5, column-gutter: 0.45em, row-gutter: 0.1em, align: center,
        [[Ia]#sub[subj]], [3], [ngenehang], [av.think], [[awakne]#sub[obj.]],
        [], [‘他/她’], [], [], [self.3],
      )
      ‘他/她想到了自己。’\
      #box(inset: (left: 0.4em), stroke: (left: 0.6pt + luma(60)))[
        #set text(size: 8.4pt)
        subj   obj\
        ‘av.think〈1:agt.‘3’#sub[i], 2:th.‘self.3’#sub[i]〉’
      ]
    ],
    [b.], [
      #grid(columns: 4, column-gutter: 0.45em, row-gutter: 0.1em, align: center,
        [[Awakne]#sub[subj]], [self.3], [#text("kenehang[=a]")#sub[obj.]], [uv.think=3],
        [], [], [—], [],
      )
      ‘他/她想到了自己。’\
      #box(inset: (left: 0.4em), stroke: (left: 0.6pt + luma(60)))[
        #set text(size: 8.4pt)
        subj   obj\
        ‘uv.think〈1:agt.‘3’#sub[i], 2:th.‘self.3’#sub[i]〉’
      ]
    ],
  )
]

#ex(6)[
  #set text(size: 9.0pt)
  噶玛兰语（台湾南岛语）（Shen 2005: 57）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 6, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
        [K#text(size: 7.5pt)[⟨em⟩]nit], [〈av〉pinch], [[ci Utay]#sub[subj]], [pn Utay], [[tu izipna]#sub[obl.]], [obl body:3gen],
        [], [], [], [], [], [],
      )
      ‘Utay 捏自己。’\
      #box(inset: (left: 0.4em), stroke: (left: 0.6pt + luma(60)))[
        #set text(size: 8.4pt)
        subj   obl\
        ‘av.pinch〈1:agt:‘Utay’#sub[i], | 2:pt: ‘self.3’#sub[i]〉’
      ]
    ],
    [b.], [
      #grid(columns: 6, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
        [Kenit-an=na], [pinch-pv=3erg], [[ni Utay]#sub[obj]], [erg Utay], [[ya izipna]#sub[subj.]], [abs body:3gen],
        [], [], [], [], [], [],
      )
      ‘Utay 捏自己。’\
      #box(inset: (left: 0.4em), stroke: (left: 0.6pt + luma(60)))[
        #set text(size: 8.4pt)
        subj   obj\
        ‘pv.pinch〈1.agt:‘Utay’#sub[i], 2:pt: ‘self.3’#sub[i]〉’
      ]
    ],
  )
  #v(0.25em)
  c. （6a）句的 f-结构：#align(center)[
    #fst(
      ("pred", [‘pinch〈subj obl〉’]),
      ("subj", fst(("pred", "‘utay’"), ("ntype", "proper"), ("index", [#fst(("pers", "‘3’"), ("num", "sg"))#sub[i]]))),
      ("obl", fst(("pred", "‘pro’"), ("prontype", "reflexive"), ("index", [#sub[i]]))),
      ("voice-type", "av"),
    )
  ]
  #v(0.15em)
  d. （6b）句的 f-结构：#align(center)[
    #fst(
      ("pred", [‘pinch〈subj obj〉’]),
      ("subj", fst(("pred", "‘pro’"), ("prontype", "reflexive"), ("index", [#sub[i]]))),
      ("obj", fst(("pred", "‘utay’"), ("ntype", "proper"), ("index", [#fst(("pers", "‘3’"), ("num", "sg"))#sub[i]]))),
      ("voice-type", "pv"),
    )
  ]
]

上述数据表明，巴厘语和噶玛兰语中的反身回指约束发生在 a-结构层面，如右侧的 a-结构表征所示。例如，在巴厘语中，（5a）和（5b）共享相同的 a-结构，但在它们各自映射到 gfs 时有所不同：注意（5b）uv 结构中的交叉线。在噶玛兰语中，（6a）和（6b）的 a-结构表征相似，只是（6a）中的非施事论元是非核心的，由竖线（|）表示。两种语言都表明反身代词受主语约束，如下标 i 所示。然而，语态交替导致反身代词最终 gfs 的差异。在巴厘语中，它在（5a）的 av 中实现为 obj，在（5b）的 uv 中实现为 subj。另一方面，在噶玛兰语中，受事在（6a）的 av 动词中实现为由 obl 标记 tu 标示的 obl（由于该语言的作格系统），在（6b）的受事语态（pv）中则实现为 subj，并由标记 ya 标示。在这两种情况下，反身代词（izipna“body.3gen”）与其约束者（即预期的先行词）之间的关系通过 f-结构中的同标表示，用下标 i 指示。被约束者（izipna）的 index 属性的 pers 和 num 值（即 3sg）与约束者（Utay）的 index 值相联系或受其约束。约束者（Utay）与反身代词（izipna）之间 index 值的这种约束是允许的，因为与反身代词相关的约束要求（参见 Rákosi 2023 [本卷]）。关键在于，作为第一个核心施事（即 〈1:agent〉）论元，Utay 在 a-结构中优先于反身代词（izipna）。

如果在表层语法功能层面发生约束，那么（5b）和（6b）中 obj 对 subj（即最优先论元）的可接受反身约束就会出乎意料，因为先行词（obj）具有较低的句法显著性。非 AV 结构中反身回指约束的出现，证实了 a-结构中的显著优先排序（即 A > P）。这一发现强调了需要一个单独的句法化 a-结构，以便准确分析南岛语（包括巴厘语和噶玛兰语）中的反身回指约束现象。

在 LFG 中，南岛语语态系统的重要特征可以用分层 a-结构来捕捉，而语态系统中的跨语言变异则通过映射透明度的变化有效说明。西岛语保持 gfs（f-结构的基元）与 grs（a-结构的基元）之间的区分，但在像英语这样的宾格语言以及缺乏对称语态系统的东岛语中，这一区分坍缩（见第 4 节）。没有这种分层结构的概念，反身回指约束表层实现中不寻常的变异在其他理论中就不易把握。#sym.wj;#footnote[为简洁起见，此处省略与其他理论的详细比较。我们将说明限制在运用 LFG 分析南岛语。LFG 与其他框架的深入比较讨论见第七部分。]#sym.wj;

在从 LFG 视角说明南岛语语态系统的基本运作之后，我们现在转向后续各节，概述南岛语中一些在类型学上颇有趣味的现象。

#sec[小句语序]

在西岛语中，有两种宽泛的小句语序模式，呈地理分布（Blust 2013: 461–461）。动词居首的语序见于台湾、菲律宾、苏拉威西中部和北部以及马达加斯加的南岛语。菲律宾型语言倾向于动词居首，而印度尼西亚型语言（包括巴厘语、马都拉语和印度尼西亚语）则动词居中。从历时角度看，这两种语序类型的发展似乎主要由信息结构驱动——例如用分裂句表达对比焦点（见第 6 节）——从而导致共时语序变异。西岛语的宽泛分类将在后续关于语序类型学的讨论中使用。然而，应当注意，菲律宾型和印度尼西亚型语言之间也存在大量变异，因为施事和非施事论元相对于中心动词的语序具有灵活性，从而产生有或无 VP 的语言，以及主语位置固定或灵活的语言（详见 Riesberg et al. 2019）。此外，语言内部也存在变异，有人声称某些南岛语没有固定的基本语序，或者语序选择可能因语态构式等因素而异（参见 Riesberg et al. 2019）。

与大多数西岛语不同，东岛语的语序各不相同。印度尼西亚东部和许多大洋洲语言的南岛语通常发展出了系统性的代词索引系统，#sym.wj;#footnote[某些台湾南岛语（如普尤马语和噶玛兰语）在动词上有代词索引。虽然它们与强健的语态动词形态密切互动，但通常不包含能展示完整格/角色交替范围的全套形式。因此，我们提出东岛语中的系统性代词索引系统不同于台湾南岛语中的代词索引。]#sym.wj;因而在交叉指称 NP 的排序上表现出更大程度的自由和变异。因此，有表现出 SVO 小句语序且被索引的 NP 灵活排序的东岛语（如坎贝拉语），也有动词居首的语言（如斐济语），还有因与巴布亚语接触而动词居末的其他语言（如托巴蒂语，一种在西巴布亚查亚普拉湾使用的南岛语，以及托劳语，一种在布干维尔使用的大洋洲语言；参见 Lynch et al. 2002）。

在 LFG 中，语序变异反映“默认”（或无标记）小句语序与语用上标记语序之间的表层差异。这些通过 c-结构层面的变异来处理（参见 Andrews 2023 [本卷]）。#sym.wj;#footnote[虽然 LFG 中的 c-结构用短语结构树建模，其属性可能遵循 X 阶图式，但它并不表征一种更深层的“普遍”句法关系，例如像乔姆斯基生成模型通常刻画的那样，宾语或受事论元统一表征在 VP 的补足语位置。此外，LFG 中没有成分移位，尽管我们可能非正式地提到“前置”；见 Bresnan & Kaplan（1982）、Bresnan et al.（2016: 第 6 章）、Dalrymple et al.（2019: 第 3 章）、Andrews 2023 [本卷]。]#sym.wj;下面我们从 LFG 视角说明菲律宾型、印度尼西亚型和索引型语言中的语序变异。

菲律宾型语言中的动词居首句子是限定小句结构，其（屈折动词）谓语或助动词占据左向中心语的屈折（I）节点。因此，句子以中心语（或谓语）开头。然而，动词后成分的确切结构各不相同：某些语言如 Squliq Atayal（台湾南岛语）显示出严格的层级动词短语（VP）结构，而其他语言如他加禄语则具有非构型结构。Atayal 中存在 VP 的证据来自副词插入测试。如（7a）所示，hira’“昨天”不能插入及物动词与其宾语之间。（7a）的 c-结构在（7b）中表示。注意，LFG 采用一种允许非二元分支的 X 阶句法版本，如（7b）中 IP 的顶层/根节点所示。

#ex(7)[
  #set text(size: 9.0pt)
  Squliq Atayal（台湾南岛语）（Liu 2017: 41）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 7, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
        [M#text(size: 7.5pt)[⟨n⟩]ihiy], [av#text(size: 7.5pt)[⟨pfv⟩]hit], [(\*hira’)], [yesterday], [Watan], [(hira’)], [qu’ Tali’.],
        [], [], [], [], [], [], [nom Tali],
      )
      ‘Tali 昨天打了 Watan。’
    ],
  )
  #v(0.2em)
  b. #align(center)[
    #ctreebox(above: 0.1em, below: 0.1em, ctree((
      [IP],
      ([I′], (
        [VP], (
          [V′],
          ([V #linebreak()  #text(size: 7.6pt)[M#text(size: 6.5pt)[⟨n⟩]ihiy   av#text(size: 6.5pt)[⟨pfv⟩]hit   (\*hira’)#linebreak() yesterday]]),
          ([NP #linebreak()  #text(size: 7.6pt)[Watan]],
           ([NP #linebreak()  #text(size: 7.6pt)[(hira’) · yesterday]]))
        )
      )),
      ([NP #linebreak()  #text(size: 7.6pt)[qu’ Tali’ · nom Tali]])
    )))
  ]
]

转向他加禄语，我们可以设定该语言中的限定句子（IP）包含一个非构型（即外心、扁平）句子（S），如（8a）例子在（8b）中所示；关于外心性和范畴 S 的进一步讨论，见 Andrews 2023 [本卷]。这方面的证据来自这样的事实：非动词谓语的动词后论元（例如 subj 和 obl）可以自由排序（Kroeger 1993: 133）。他加禄语中没有表层 VP，因为第二位（2P）附着词——为了遵守句法—语音制约，必须出现在小句的第二个句法位置——当小句动词居首时（此处未例示），仅由限定动词而非动词补足语宿主；或者由第一个/前置的 X(P) 宿主，如（8）所示。任何让 VP（即 V 及其论元）宿主 2P 附着词的尝试都是不合语法的（Kroeger 1993: 136）。

#ex(8)[
  #set text(size: 9.0pt)
  他加禄语（WMP，菲律宾）（Kroeger 1993: 129）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 6, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
        [[Para kay=Pedro]=ko], [for dat=Pedro=1sg.gen], [binili], [pfv-buy-pv], [ang=laruan.], [nom=toy],
        [], [], [], [], [], [],
      )
      ‘我为 Pedro 买了那个玩具。’
    ],
  )
  #v(0.2em)
  b. #align(center)[
    #ctreebox(above: 0.1em, below: 0.1em, ctree((
      [IP],
      ([PP #linebreak()  #text(size: 7.6pt)[Para kay Pedro#linebreak() for dat=Pedro]]),
      ([I′],
        ([INFL #linebreak()  #text(size: 7.6pt)[binili#linebreak() pfv.buy.uv]]),
        ([S],
          ([NP #linebreak()  #text(size: 7.6pt)[ko]]),
          ([NP #linebreak()  #text(size: 7.6pt)[ang laruan#linebreak() nom=toy]]))
      )
    )))
  ]
]

谓语居首语序的变异由语用驱动，允许一个单位“前置”到动词之前的句首位置。这一位置携带话语功能（df），并不唯一地与某个特定语法功能相关联。在他加禄语例子（8a）中，前置的 df（obl“为 Pedro”）在结构上占据限定句子的指示语位置 [Spec,IP]，如（8b）的 c-结构所示。虽然它由短语结构规则在 S 节点下生成，但由于 =ko 是 2P 附着词，它由介词短语（PP）——第一个句法单位——宿主，位于短语最后一个词 Pedro 之后。#sym.wj;#footnote[Kroeger 对附着词位置的分析遵循 LFG 中的标准方法（参见 Bresnan et al. 2016: 155），即将附着词视为像任何其他词一样的句法独立单位。它占据一个终端 c-结构节点，但由于语法中句法—音系接口的韵律要求，在词汇后由另一个 X(P) 节点宿主。另一种方法是将附着词视为短语词缀，它本身不占据终端句法节点（参见 O’Connor 2002）。关于（2P）附着词位置的进一步讨论，见 Halpern（1995）、Halpern & Zwicky（1996）、King（2005）和 Bögel et al.（2010）等。]#sym.wj;此外，如 Squliq Atayal 的例子（9）所示，句首位置可以由一个与 subj 同指的成分化话题占据。这导致伪 SV(O) 的语用标记语序，即 subj-动词-(obj/obl)。在附加的话题与 IP 之间观察到停顿，在（9）中用逗号表示。

#ex(9)[
  #set text(size: 9.0pt)
  Squliq Atayal（Liu 2017: 202）
  #grid(columns: 6, column-gutter: 0.42em, row-gutter: 0.1em, align: center,
    [Pagay], [qani], [(ga),], [kguh-an], [na’], [ngta’.],
    [rice], [this], [topic], [scatter-lv], [obl], [chicken],
  )
  ‘（说到）米饭，（它）被鸡弄撒了。’
]

像 2P 附着词这样的代词特殊附着词的分布，也可能由句法—语用条件决定，从而引起小句排序的变异。这在 Pazeh-Kaxabu（台湾南岛语）中可以观察到。Pazeh-Kaxabu 有两种类型的黏着代词：一整套 2P 附着词，以及一种“边缘”小句末附着词。关键在于，2P 代词严格用作一种操作手段，使说话者能够将听话者的注意力引向句法上不及物的谓语成分，如例子（10a–b）所示。

#ex(10)[
  #set text(size: 9.0pt)
  Pazeh-Kaxabu（台湾南岛语）（Li & Tsuchida 2001: 106, 140）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 2, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
        [#text("[Ma-desek]")#sub[v:focus-c]], [#text("[=siw]")#sub[subj]#sub[ip].],
        [stat-belch], [=2sg.abs],
      )
      ‘你打嗝！’（强调为译中所加）
    ],
    [b.], [
      #grid(columns: 3, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
        [\[M#text(size: 7pt)[⟨in⟩]e-ken\]#sub[v:focus-c]], [\[=siw\]#sub[subj]], [sumay=lia#sub[ip]?],
        [av 〈pfv〉eat], [=2sg.abs], [rice(meal)=modal],
      )
      ‘你吃过饭了吗？’（强调为译中所加）
    ],
    [c.], [
      #grid(columns: 4, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
        [M#text(size: 7pt)[⟨in⟩]e-ken], [asai], [paj=], [#text("[isiw]")#sub[subj]#sub[ip]],
        [av 〈pfv〉eat], [what], [modal=], [2sg],
      )
      ‘你吃了什么？’（强调为译中所加）
    ],
  )
]

在（10a–b）中，2P 附着词代词 =siw 作为简单状态不及物动词（10a 中的 madesek“打嗝”）和不及物小句#sym.wj;#footnote[某些南岛语中施事语态小句的语义及物性与句法及物性问题在第 4.4 节讨论。]#sym.wj;（10b 中施事语态的 meken“吃”）的唯一论元出现。这些句子对谓语带有强调焦点#sym.wj;#footnote[本章中“焦点”（focus）一词指信息结构中的概念（Zaenen 2023 [本卷]），不同于主要由台湾南岛语语言学家使用的“焦点系统”一词。后者将在第 4 节作为“语态交替”讨论。]#sym.wj;（在自由翻译中用斜体表示；参见 10b 和 10c）。（10c）句子中编码疑问句 subj 的自由代词 isiw 在语用功能上不同于 2P 附着词代词。与（10b）中的谓语宿主不同，（10c）中的动词没有强调焦点；同时，两个句子中的代词主语在小句位置上不同——自由代词出现在小句末，而 2P 附着词出现在紧接动词后的位置。

与 2P 附着词和自由代词不同，Pazeh-Kaxabu 中边缘代词的宿主是小句的最后一个词。边缘代词附着词在格上是中性的，但带有 df 以表示对比意义，编码一个高度话题化的实体。#sym.wj;#footnote[Pazeh-Kaxabu 中的第一人称单数代词形式为台湾南岛语中分裂主语性的出现和发展提供了经验支持：在话语中具有高度话题性的非主语施事发展出句法和形态的主语属性。关于分裂主语性的讨论，读者可参 Liu（2017）。]#sym.wj;边缘代词的使用意味着动词后的核心论元按其 df 角色作语用排序，从而产生（11a）中带焦点 subj 的 VOS 语序和（11b）中宾语为显著指称的 VSO 语序之间的变异。

#ex(11)[
  #set text(size: 9.0pt)
  Pazeh-Kaxabu（Li & Tsuchida 2002: 96）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 5, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
        [Ka-kan-en], [dur-eat-pv], [#text("[nimisiw]")#sub[obj]], [3erg], [=lia =modal],
      )
      #grid(columns: 2, column-gutter: 0.4em, align: center,
        [#text("[=aku]")#sub[subj:focus-c]#sub[ip.]], [=1sg.neutral],
      )
      ‘她（那只豹子）肯定会吃我。’（强调为译中所加）
    ],
    [b.], [
      #grid(columns: 5, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
        [Ta-padudu-i], [hortative-consult-pv], [#text("[isiw]")#sub[subj:focus-c]], [2sg], [=na =modal],
      )
      #grid(columns: 2, column-gutter: 0.4em, align: center,
        [#text("[=aku]")#sub[obj:topic]#sub[ip.]], [=1sg.neutral],
      )
      ‘也许，让我问问你。’（强调为译中所加）
    ],
  )
]

非谓语居首的印度尼西亚型语言，如巴厘语（Arka 2003a）、巴塔克语（Batak）（Erlewine 2018）、马都拉语（Davies 2010: 249）和萨萨克语（Sasak）（Wouk 2002），具有略微不同的结构属性。第一，[Spec,IP] 位置由语法主语占据，这解释了这些语言中动词居中（SVO）的结构。巴厘语（12）和马都拉语（13）即为例证。

#ex(12)[
  #set text(size: 9.0pt)
  巴厘语（Arka 2003b: 78）
  #grid(columns: 5, column-gutter: 0.42em, row-gutter: 0.1em, align: center,
    [#text("[Tiang]")#sub[subj]], [1], [nunas], [kopi-ne], [niki],
    [], [1], [av.take], [coffee-def], [this],
  )
  ‘我拿走了这杯咖啡。’
]

#ex(13)[
  #set text(size: 9.0pt)
  马都拉语（WMP，印度尼西亚）（Davies 2010: 149）
  #grid(columns: 4, column-gutter: 0.45em, row-gutter: 0.1em, align: center,
    [Sengko’], [ng-enom], [kopi.], [],
    [1], [av-drink], [coffee], [],
  )
  ‘我喝咖啡。’
]

与他加禄语不同，印度尼西亚型语言，如多巴巴塔克语（Toba Batak）（Erlewine 2018）、印度尼西亚语（Arka & Manning 2008）和巴厘语（Arka 2003a），似乎有 VP。证据来自成分测试，如材料插入和共同前置。当受事/施事论元是不定指时，这一点尤其明显。材料插入测试在（14）中对多巴巴塔克语给出，其中小句附加语不能插入动词与其论元之间。

#ex(14)[
  #set text(size: 9.0pt)
  多巴巴塔克语（WMP，菲律宾）（Erlewine 2018）
  #grid(columns: 6, column-gutter: 0.42em, row-gutter: 0.1em, align: center,
    [Man-jaha], [(\*nantoari)], [buku], [(nantoari)], [si Poltak], [(nantoari).],
    [av-read], [yesterday], [book], [yesterday], [pn Poltak], [yesterday],
  )
  ‘Poltak 昨天读了一本书。’
]

共同前置测试在动词获得对比焦点（focus-c）且被要求出现在句首时很明显。整个 V+NP 字符串应被包含，否则结构不合语法。例如，与（12）中巴厘语默认 SVO 语序相反，句子（15a）是一个语用标记的 VOS 句子（从其翻译可见）。#sym.wj;#footnote[VOS 语序在主语为事后话题时也是可能的。这是一种不同的结构，其语用及相关韵律也不同。]#sym.wj;动词后主语不可接受，如（15b）所示。

#ex(15)[
  #set text(size: 9.0pt)
  巴厘语（Arka，本人知识）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 5, column-gutter: 0.35em, row-gutter: 0.1em, align: center,
        [Nunas], [kopi-ne], [niki#sub[vp]], [(pause)], [#text("[tiang]")#sub[subj]],
        [av.take], [coffee-def], [this], [], [1],
      )
      ‘拿走这杯咖啡是我做的事。’
    ],
    [b.], [
      #grid(columns: 3, column-gutter: 0.35em, align: center,
        [\*Nunas#sub[v:focus-c]], [#text("[tiang]")#sub[subj]], [#text("[kopi-ne niki]")#sub[vp]],
      )
    ],
  )
]

印度尼西亚型语言中的小句结构变异通常由语用考虑驱动，主要为了表达不同层次的信息显著性/注意，例如强调焦点或对比焦点，以及框架设定或话题（Arka 2003a: 257–260, Arka & Sedeng 2018, Davies 2010: 175–176, Norwood 2002: 104–107）。在功能上携带对比话语功能的单位被前置到句首。遵循 Arka（2021），我们在必要时明确将对比焦点和话题分别表示为 focus-c 和 topic-c。

为了整合南岛语内部（Riesberg et al. 2018）及其他地区（Dalrymple & Nikolaeva 2011, Zaenen 2023 [本卷] 等）信息结构研究的最新进展，我们略微偏离例如 Bresnan & Mchombo（1987）提出的 LFG 话题和焦点表征。我们的方法引入了不同类型的话语功能，包括 focus-c，超越了 1980 年代和 1990 年代初 LFG 中假定的传统分析。除了对比话题和对比焦点之外，细粒度的話題与焦点领域还包括“新话题、首次提及话题”“默认话题”“次话题”以及“新/完备焦点”等类型。Arka & Sedeng（2018）提供了 Sembiran 巴厘语中这些类别的例子。所建议的对比 df 理想地置于独立的 i-结构之中（King 1997, Andréasson 2007, Butt 2014 等），不过为简便起见，也可以整合进 LFG 传统的统一 f-结构表征（参见下文（16c））。focus-c 的情况由上面巴厘语（15）和下面印度尼西亚语（16）例示。

然而，对比 dfs 的确切结构位置可能因语言是否有功能性补足语标记词（C）而异。对于像印度尼西亚语这样有 C（bahwa“that”）的语言，对比 df 位于 [Spec,CP]。也就是说，限定小句是 CP，即 C 的最大投射。印度尼西亚语中的限定 CP 在带有 focus-c 的 yang 关系从句（RC）中很明显，如（16a）例示（详见 Arka 2011: 78–80 和 Arka 2021）。c-结构树在（16b）中给出，显示代词关系化标记 yang 在语法上是 obj，而 RC 在结构上是 OSV。f-结构在（16c）中给出。#sym.wj;#footnote[注意，印度尼西亚语系词 adalah 被分析为要求 predlink，这是在 LFG 中分析名词性谓语的一种方式。关于非动词谓语的单层/双层分析的讨论，见 Andrews（1982）、Butt et al.（1999）、Dalrymple et al.（2004）等。]#sym.wj;

#ex(16)[
  #set text(size: 9.0pt)
  口语印度尼西亚语#sym.wj;#footnote[标准印度尼西亚语和口语印度尼西亚语在动词形态属性和关系化形成上有所不同。更多例示见 Arka（2021）。]#sym.wj;（WMP，印度尼西亚）（Arka，本人知识）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 6, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
        [Yang#sub[cp]], [mereka], [akan], [curi], [adalah], [mobil.],
        [rel], [3pl], [fut], [av.steal], [be], [car],
      )
      ‘他们打算偷的东西是一辆车。’
    ],
  )
  #v(0.2em)
  b. #align(center)[
    #scale(82%, ctreebox(above: 0.1em, below: 0.1em, ctree((
      [IP],
      (
        [CP],
        (
          [REL #linebreak()  #text(size: 7.2pt)[(↑focus-c)=↓#linebreak() (↑obj)=↓]],
          ([Yang #linebreak()  #text(size: 7.2pt)[rel]]),
          (
            [C′],
            (
              [IP],
              ([NP #linebreak()  #text(size: 7.2pt)[(↑subj)=↓#linebreak() mereka#linebreak() 3pl]]),
              ([I′],
                ([I #linebreak()  #text(size: 7.2pt)[akan#linebreak() fut]]),
                ([VP], ([V #linebreak()  #text(size: 7.2pt)[curi#linebreak() av.steal]]))
              )
            )
          )
        )
      ),
      (
        [I′],
        ([VP],
          ([V #linebreak()  #text(size: 7.2pt)[adalah#linebreak() be]]),
          ([NP], ([N #linebreak()  #text(size: 7.2pt)[mobil#linebreak() car]]))
        )
      )
    ))))
  ]
  #v(0.2em)
  c. #align(center)[
    #scale(90%, fst(
      ("pred", [‘be〈subj, predlink〉’]),
      ("subj", fst(
        ("pred", "‘pro’"),
        ("index", [#sub[i]]),
        ("adjunct", [#text("{") #fst(
          ("focus-c", fst(("pred", "‘pro’"), ("index", [#sub[i]]))),
          ("pred", [‘steal〈subj, obj〉’]),
          ("subj", fst(("pred", "‘pro’"), ("pers", "3"), ("num", "pl"))),
          ("obj", []),
          ("cl-type", "rel")
        ) #text("}")])
      )),
      ("predlink", fst(("pred", "‘car’")))
    ))
  ]
]

与印度尼西亚语不同，巴厘语没有与英语 that 等价的补足语标记 C（Arka 2003a）。#sym.wj;#footnote[然而，某些介词（如 unduk“关于”）和连词（如 apang“以便”）在特定语境中可能起类似补足语标记的作用（Natarina 2018: 54）。]#sym.wj;携带对比 df 的前置成分可以分析为左向附加到 IP。这一结构由例子（15a）中的 IP 下标所示。注意，携带标记性 focus-c 的前置成分通常带重音，其后有明显的停顿（如上文逗号所示），从而形成 VOS 结构。

与他加禄语一样，如果 subj 是 2P 附着词，印度尼西亚型语言的小句线性顺序也可能变化。这种变化可能涉及对比 dfs。例如，萨萨克语有一个 2P 附着词 subj（Austin 2004），出于独立的句法—音系原因出现在第一个成分之后，从而引起小句语序变异。因此，虽然 S-(助动词)-V-O 是萨萨克语的无标记语序，但如果主语是句子中的第一个词，它也可能附着到助动词上；这导致 Aux-S-V 语序，如（17a）所示。然而，在（17b）中，动词因携带 focus-c 而前置到句首。因此，它宿主主语附着词，导致 VSO 语序。

#ex(17)[
  #set text(size: 9.0pt)
  Ngenó-ngené 萨萨克语（WMP，印度尼西亚）（Asikin-Garmager 2017: 29, 32）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 3, column-gutter: 0.45em, row-gutter: 0.1em, align: center,
        [Kenyengken=ne], [tokol.], [],
        [prog=3], [sit], [],
      )
      ‘她们（那些女人）坐着。’
    ],
    [b.], [
      #grid(columns: 6, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
        [M-pantòk=ne#sub[i]], [begang], [inó], [(isiq], [lóq], [Mus#sub[i]).],
        [predfoc-hit=3], [rat], [that], [by], [art.m], [Mus],
      )
      ‘Mus 打了那只老鼠。（他终于打到了！）’（强调为译中所加）
    ],
  )
]

相反，当论元是泛指或不定指时，小句语序通常固定（关于定指性的进一步讨论见第 4.4 节）。例如，（18a）中关于牛的巴厘语泛指陈述必须是 SVO；VOS 变体不可接受，如（18b）。

#ex(18)[
  #set text(size: 9.0pt)
  巴厘语（Arka 2019: 261）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 3, column-gutter: 0.45em, row-gutter: 0.1em, align: center,
        [Sampi], [ngamah], [padang.], [cow], [av.eat], [grass],
      )
    ],
    [b.], [
      #grid(columns: 3, column-gutter: 0.45em, row-gutter: 0.1em, align: center,
        [\*Ngamah], [padang], [sampi.], [av.eat], [grass], [cow],
      )
    ],
  )
  ‘牛吃草。’
]

边缘地区的一些南岛语，地理上远离其原乡台湾，形态上是孤立型，通常表现出严格的 SVO 小句语序。这些语言见于印度尼西亚的弗洛勒斯岛以及其他边缘地区，如东南亚和太平洋。在结构上，它们的小句像印度尼西亚型语言，有充分的表层 VP 证据。考虑以下龙牙语（Rongga，弗洛勒斯中部）的插入测试，这是一种高度孤立型语言，其中动词和宾语构成 VP：

#ex(19)[
  #set text(size: 9.0pt)
  龙牙语（CEMP，印度尼西亚）（Arka 2016: 192）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 4, column-gutter: 0.45em, row-gutter: 0.1em, align: center,
        [Ardi], [[ngedho wolo]#sub[vp]], [nembumai.], [],
        [Ardi], [see mountain], [yesterday], [],
      )
      ‘Ardi 昨天看见了一座山。’
    ],
    [b.], [#text(weight: "regular")[Ardi ngedho nembumai wolo.]],
  )
]

龙牙语从表示“人”的名词 ata 发展出了一个关系化标记（rel），如（20a）例示。与印度尼西亚语一样，它也可以在结构上分析为出现在 [Spec,CP]，携带对比 df（Arka 2016）。c-结构在（20b）中给出，显示句子（20a）是一个高度标记的结构。话题和焦点都存在，话题位于左缘的焦点之前。注意，此例中的 focus-c 与两个具有相同指称的成分相关联（由下标 i 表示）。因此，它被双重标记：首先由关系化标记 ata，其次由前置的疑问词（q）sei“谁”。该句子是一个分裂结构，其中 q（sei）是（前置的）谓语，关系从句是 subj（如字面翻译所示）。考虑到关系化通过聚焦或限定正在讨论或提问的特定指称而引入对比强调，我们将关系化标记分析为携带 focus-c。例如，在（20a）中，有多个个体在场，关系从句通过“拿（我的）水”这一事件挑出其中一人。#sym.wj;#footnote[应当注意，从母体名词短语的更广阔视角看，关系化标记与正在谈论的特定指称相关联，关系从句对其增添语义限制。因此，关系化标记也可以分析为话题（参见 Bresnan & Mchombo 1987）。]#sym.wj;

#ex(20)[
  #set text(size: 9.0pt)
  龙牙语（Arka 2016: 212）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 7, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
        [Wae ja’o,], [sei], [ata], [neku], [ndia?], [], [],
        [water 1sg], [who], [rel], [take], [just.now], [], [],
      )
      ‘至于我的水，现在拿走它的是谁？’\
      （字面：‘至于我的水，现在拿走它的是谁？’）
    ],
  )
  #v(0.2em)
  b. #align(center)[
    #scale(86%, ctreebox(above: 0.1em, below: 0.1em, ctree((
      [CP],
      ([NP #linebreak()  #text(size: 7.2pt)[(↑topic)=↓#linebreak() Wae ja’o#linebreak() water 1sg]]),
      ([CP],
        ([NP#sub[i] #linebreak()  #text(size: 7.2pt)[(↑focus-c)=↓#linebreak() sei#linebreak() who]]),
        ([CP],
          ([REL#sub[i] #linebreak()  #text(size: 7.2pt)[(↑focus-c)=↓#linebreak() ata#linebreak() REL]]),
          ([C′],
            ([IP],
              ([VP],
                ([neku ndia? #linebreak()  #text(size: 7.2pt)[take just.now]]))
            )
          )
        )
      )
    ))))
  ]
]

与菲律宾型和印度尼西亚型语言不同，印度尼西亚东部和大洋洲的索引型南岛语发展出了系统性的代词索引系统。南岛语（对称）语态的显著语法特征在这些语言中要么正在消失，要么已经丧失。因此，这些语言具有相对自由的语序，主要由话语语用决定。

例如，印度尼西亚东部的松巴岛坎贝拉语发展出了不同的黏着代词索引集合（nom、acc、gen 和 dat），它们在谓语上以固定顺序出现（Klamer 1998: 79）。在下面（21）的例子中，na- 和 -nya 分别是主语和宾语论元。它们与自由的交叉指称 NP 一起出现。这些自由 NP 是可选的且可自由排序，从而允许 NP#sub[i]-[subj#sub[i]-V-obj#sub[j]]=NP#sub[j]（或 SVO：（a））和 NP#sub[j]-[subj#sub[i]-V-obj#sub[j]]=NP#sub[i]（或 OVS：（b））语序。OSV 虽然此处未显示，但也是可能的。（21a）中的 SVO 结构是及物小句的默认/无标记语序，而 OVS 是当 obj 为对比话题时的标记语序（Klamer 1996: 22）。然而，不及物句子的基本语序是 VS（Klamer 1998: 85）。坎贝拉语句法在类型学上像奇切瓦语（Chicheŵa）（尽管在动词主语标记的“一致”地位上存在差异），#sym.wj;#footnote[奇切瓦语中的动词 subj/obj 标记在以下方面不同于坎贝拉语中的标记。与坎贝拉语一样，奇切瓦语的 subj 标记在动词模板中是强制性的。然而，奇切瓦语的 subj 标记只是可选地具有代词性。当没有自由 subj NP 时，它充当实际论元。因此，与坎贝拉语不同，当存在自由 subj NP 时，它也可以充当“句法”一致标记。坎贝拉语中的 subj/obj 标记在动词模板中占据强制位置，并且始终是代词性的，这意味着即使没有相应的自由 NP，它们也指称实体。因此，这些标记不作为句法一致标记。就此而言，这些词缀与巴布亚语（Arka et al. forthcoming）以及某些澳大利亚原住民语言如万巴亚语（Wambaya）和瓦尔皮里语（Warlpiri）中发现的动词词缀有相似之处。在这些语言中，词缀表现出歧义，因为它们既可以充当（回指）一致标记，也可以充当并入代词（见 Austin & Bresnan 1996 及其中参考文献）。]#sym.wj;它可以像 Bresnan & Mchombo（1987）所概述的那样在 LFG 中分析：黏着代词索引是实际的句法论元，而自由 NP 携带 dfs，并在语用上与论元相联系，从而产生某种回指一致。

#ex(21)[
  #set text(size: 9.0pt)
  坎贝拉语（CEMP，印度尼西亚）（Klamer 1996: 13）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 7, column-gutter: 0.42em, row-gutter: 0.1em, align: center,
        [Ka], [nyuna#sub[j]], [na#sub[j]-tinu-nya#sub[k]], [na], [lau#sub[k].], [], [],
        [cnj], [she], [3sg.nom-weave-3sg.dat], [art], [sarong], [], [],
      )
      ‘于是她编织那件纱笼。’（字面：‘于是她她-编织-它 那件纱笼。’）
    ],
    [b.], [
      #grid(columns: 7, column-gutter: 0.42em, row-gutter: 0.1em, align: center,
        [Ka], [na], [lau#sub[k]], [na#sub[j]-tinu-nya#sub[k]], [nyuna#sub[j].], [], [],
        [cnj], [art], [sarong], [3sg.nom-weave-3sg.dat], [she], [], [],
      )
      ‘于是那件纱笼（由她）编织了。’（字面：‘那件纱笼 她-编织-它 她。’）
    ],
  )
]

总结本节，LFG 非常适合基于少数经验驱动的参数来分析不同类型南岛语的语序变异（例如 VP 对非构型结构、中心语居首对中心语居末、对比 df 位于 [Spec,CP]、[Spec,IP] 或左向附加到 IP）。这之所以可能，是因为 LFG 的 c-结构表征遵循灵活的 X 阶理论版本，不仅捕捉跨语言的结构相似性（例如词汇范畴和功能范畴的中心语性），也捕捉不同的语言特定属性（例如内生短语与非 X′-理论的离心 S 之间的区别，以及它们的多分支单位）。

#sec[语法功能与论元的替代实现]

#subsec[引言]

在 LFG 中，语法功能独立于 a-结构处理。回顾第 2 节，我们简要介绍了西岛语语态系统的基本原理，以及在 LFG 中采用句法化 a-结构的理由（遵循 Manning 1994, Arka 2003a, Arka & Manning 2008）。我们架构的某些方面以及相关表征/机制与 LFG 中通常假定的略有不同。一个例子是论元连接/映射机制（参见 Findlay et al. 2023 [本卷]）。本章的表述旨在解释显著的对称南岛语语态系统，其中在同一语法系统内同时观察到宾格和作格属性，如巴厘语（Arka 2003a），它允许底层论元有替代的 gf 实现，例如（5）巴厘语和（6）噶玛兰语中所见的 a-主语/宾语在表层成为 obj/subj。这些语言在我们此处的讨论中归类为交替型语言。

另一方面，索引型南岛语，如坎贝拉语、沃伊语和塔巴语（Taba），缺乏对称语态及相关的 subj/pivot 区分，因此倾向于非交替型语言（Klamer 1996, Bowden 2001, Sawaki 2016）。通常，它们的南岛语语态形态及相关语态系统已经消失。因此，核心论元（主语/宾语）没有交替型语言中所见的那种表层 gf 交替。及物主语和宾语始终分别为表层 subj 和 obj。

换言之，非交替型语言倾向于固定的论元连接。在真正的非交替系统中，gfs 与 grs 之间通常没有区分。这产生了非交替系统的一个显著类型学属性：gfs 通常在语义上是透明的。因此，对于及物谓语，subj 始终是最像施事的论元，例如上面（21）中坎贝拉语的例子所示。在该语言中，黏着（nom）前附着词 na= 始终是及物动词的 arg1:agent/subj 论元，即使它由后置的自由 NP 交叉指称，如（21b）。也就是说，句子（21b）在语法上不是被动的，尽管给出被动翻译；施事既不是 obl 也不是附加语（参见 Klamer 1996 中动词簇中的代词标记）。鉴于 gfs 的语义透明性，非交替型南岛语的不及物谓语表现出分裂 S 属性就不足为奇了。例如，下面（45）–（46）中的亚齐语（Acehnese）即显示了这一点。

在接下来的各小节中，我们从 LFG 视角说明 gfs（例如 subj、obj、obl）在具有强健语态系统的语言（即交替型语言）和缺乏语态系统的语言（即非交替型语言）中如何以不同方式实现。识别 subj、obj 和 obl，或将它们分组为核心与非核心论元的具体诊断，因语言类型和给定语言中可用的形态句法资源（如动词形态、代词标记、短语/格标记）而异。这些属性的复杂性导致了各种相互竞争的分析，例如在将要讨论的语法配列系统语境中（第 4.4 节）。我们首先澄清 subj 与 pivot 之间微妙而关键的区别。

#subsec[SUBJECT 与 PIVOT]

LFG 内部对于如何分析和表征谓语最显著论元（传统上称为“主语”，参见 Falk 2006 中的主语性、Belyaev 2023a [本卷]）存在相互竞争的提议。在本章中，我们保留标准 LFG 的 subj（主语）概念（即大写）：它是表层语法主语，是关系性 gf 层级上最显著的 gf。它属于 f-结构，不同于题元主语（或 θ̂），后者是题元层级上最显著的角色，属于语义论元结构（Bresnan & Kanerva 1989, 1992）。#sym.wj;#footnote[题元主语大致对应于所谓的“逻辑主语”，或语言类型学中最显著的基于角色的 A/S（即及物动词的施事论元，或不及物动词的唯一论元；见 Jespersen 1924 和 Manning 1994: 7）。]#sym.wj;它也不同于 a-主语，即句法化 a-结构的主语（Manning 1994）。将 subj 与 a-主语分开，对于解释南岛语的对称语态交替及相关属性是必要的（参见第 2 节中 gf—gr 的分离），否则某些不寻常现象，例如 obj 对 subj 的约束（如巴厘语例子 [5]），就无法解释。

此外，为了解释复杂的形态句法/语用接口，必须将 subj 与 pivot 区分开来；该接口在某些构式中限制语态交替，如巴厘语和阿美语（Amis）中的前置疑问句（将在第 4.2.2 节讨论）。我们还希望强调我们对 pivot 的构想，如（22a）所示意：pivot 处于句法与语用的接口；也就是说，它显示语法属性（即与 GF 相关，通常与 subj 相交，尽管并非总是如此）以及话语语用（df）属性（例如 focus-c）。在这个意义上，pivot 是 gfs 和 dfs 的“叠加”或“交集”（Arka 2021）。pivot 在双小句结构（如关系化和并列）以及其他涉及标记 dfs 的语法单小句结构（如巴厘语前置疑问句中的 focus-c）的形成中很明显。非正式地，允许 subj 作为 pivot 携带 focus-c 可以表示为（22b），因此对于 subj pivot 而言是 [df-c=subj] pivot。

#ex(22)[
  #set text(size: 9.0pt)
  #grid(columns: (1fr, 1fr), column-gutter: 1.5em, align: center,
    [
      focus-c/topic-c\
      ↓\
      subj/obj\
      pivot\
      (话语功能)\
      (语法功能)
    ],
    [b. #text("[focus-c=subj]pivot")],
  )
]

“pivot”这一概念在以前的类型学研究中已有讨论和使用。下面我们简要提供本章所采用的 pivot 构想的一些背景。其在这里的用法广泛对应于描写功能语言学和类型学语言学中的“Subject”和“Topic”，用于分析作格性（Chao 1968, Heath 1975, Dixon 1979, Foley & Van Valin 1984, Van Valin & LaPolla 1997）。将 pivot 明确纳入 LFG 是由 Manning（1994）提出的，用以替代 f-结构（或 Manning 的 gr-结构）中的 gf 属性标签 subj，并解释作格语言中的“逆向”映射，同时保持 LFG 解释熟悉的宾格语言中“直通”映射的能力。简言之，Manning 的 pivot 可与标准 LFG 的 subj 互换，以捕捉作格系统和宾格系统的跨语言变异与相似性。与 subj 一样，Manning 提议中的 pivot 是由中心语 pred 许可的次范畴化 gf。这一点很重要，使 Manning 的 pivot 不同于 Falk 的提议，我们现在转向后者。

Falk（2000, 2006）也将 pivot 纳入 LFG。虽然他对 pivot 的构想与类型学/功能语言学中的 pivot（Dixon 1979, Foley & Van Valin 1984, Dixon 1994）以及 Manning 提议中的 pivot 大体一致，但 Falk 在 LFG 中的 pivot 在以下方面有所不同。第一，Falk 的 pivot 是一个比语言类型学中通常理解的 pivot 以及 Manning 的解释略窄的概念。它只与 Schachter（1977）所称的主语“指称相关属性”有关，而不涉及“角色相关属性”。也就是说，在 Falk 的构想中，pivot 主要是一个用于跨小句、组合目的的句法功能（Falk 2006: 76）。#sym.wj;#footnote[Falk（2006）将 pivot 构想为句法功能，这在 Falk（2007）中得到扩展，以解释 NP 句法中的语用—语义信息（即希伯来语中的构造状态名词（CSN）：参见 Sadler 2023 [本卷]。南岛语中 pivot 的功能不同于希伯来语的 CSN，因为它应用于小句层面，仅作用于对称语态系统，并在小句组合中最明显。]#sym.wj;

第二，鉴于它像在 Manning 的构想中一样是一个句法功能，Falk 的 pivot 是 f-结构中的一个属性。然而，应当注意，在小句组合过程中存在话题性的语法化因素。例如，控制结构中的零形式或未表达论元强烈受到话题性和认知加工中语用效率的驱动（Givón 2001: 219; Hawkins 2004: 163–165）。因此，我们在（22）中所示意的 pivot 构想与 Falk 的略有不同，因为它并非纯粹句法的。pivot 还应被理解为在与句法的接口中携带着（语法化的）话语语用因素。

第三，Falk 与 Manning 提议之间的关键区别在于 pivot 相对于更深层论元结构概念的地位。Falk 的 pivot 更像 dfs 或附加语，因为它不属于 pred 的论元结构。相比之下，Manning 的 pivot 像 subj，因为它由谓语论元结构许可。有充分证据表明，由于 pivot 与 pred 的论元结构紧密相连，它受到语法制约。例如，巴厘语中关系化和前置疑问词的 pivot 选择强加了一种动词语态制约。如果按照 Falk 将 pivot 构想为非次范畴化或类附加语的 gf，这种制约就出乎意料。因此，我们的 pivot 构想与 Manning 的解释一致，而非 Falk 的。我们的 pivot 也与类型学语言学中广泛使用的 pivot 概念一致。

最后，值得简要评论 Falk 的 pivot 与 gf̂ 概念及其相关映射。符号 gf̂（平行于题元结构中的 θ̂）指中心语 pred 次范畴化框架中最高的 gf。由于 Falk 的框架中没有（不同于 f-结构的）句法化 a-结构，他的 gf̂ 等同于传统 LFG 语法功能分析中的合并 subj（参见 Bresnan & Kanerva 1989），以及 Manning 的句法化 a-结构。关键在于，Falk 分析中的 gf—pivot 映射不导致 gf 交替。例如，在我们的分析中，av—uv 交替改变施事和受事的映射，导致受事在 uv 中映射到 subj；而 Falk 分析中的 uv 结构则保持受事为句法 obj，施事为 gf̂（即他的 subj）。这令人惊讶且缺乏经验支持：巴厘语 uv 的受事在表层句法中表现为语法 subj，而非 obj。证据来自受事在结构上处于动词前主语位置这一事实。相比之下，施事（在 av 中会是 subj）在 uv 中作为 obj 出现，处于动词后位置（参见例子 1a–b）。

总之，我们的 pivot 构想更接近 Manning 的解释而非 Falk 的解释。然而，与 Manning 的提议不同，我们在 f-结构中保留标准 LFG 的 subj 概念，因为我们要保持 subj 作为小句内部最显著的 gf，由中心语 pred 许可。这是 subj 在与 pred 联系的、角色相关的维度上的含义，不同于 pivot（它概括了其另一小句外指称相关维度；Schachter 1977）。此外，与 Falk 和 Manning 的提议不同，我们不把 pivot 表征为 f-结构中的单独属性，鉴于 pivot 具有如（22a）所示的重叠 gf—df 属性。它的存在可以作为一个构式类型（或语言特定）的制约来捕捉：见第 6.3 节。

下面我们进一步讨论和例示南岛语的 subj 和 pivot。我们首先说明南岛语在小句内 subj 的形态句法属性和行为属性方面的主要差异，然后转向也存在 pivot 的情况。虽然 subj 和 pivot 常常是同一论元，但它们也可能分歧（Arka 2021）。

#subsec[SUBJECT：语态标记与论元标示]

语态标记编码 subj 选择。南岛语中至少有三类语态标记：（i）没有独立被动/应用形态的多向语态系统；（ii）双向（av 对 uv）语态系统，通常有独立的被动/应用形态；以及（iii）受限且混合的语态—索引系统。下面从 LFG 视角逐一讨论，包括其相关的论元标示。

subj 选择在多向语态系统中见于台湾/菲律宾型语言，如普尤马语（Teng 2008）、他加禄语、克拉比特语（Kelabit，婆罗洲）、塔劳德语（Talaud，北苏拉威西；见 Utsumi 2013）和马达加斯加语。这些语言的系统表现出几个显著属性。第一，动词形态选择一个具有特定语义角色而非概括角色的 subj。这种 subj 的角色特定连接在非施事语态类型中尤为清楚。例如，他加禄语除了施事语态（av：Foley & Van Valin 1984: 135; Arka 2003b）之外，还显示受事语态（pv）、方位语态（lv）、工具语态（iv）和与格语态（dv，包括与格/目标/受益）。另一方面，克拉比特语显示一个较简单的系统，在 av、uv 和 iv 之间有三分对立。为简便起见，下面只给出像他加禄语那样的 av—pv—lv 交替和像克拉比特语那样的 av—pv 交替。

#ex(23)[
  #set text(size: 9.0pt)
  他加禄语（Kroeger 1993: 14）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 6, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
        [M#text(size: 7pt)[⟨um⟩]ili], [⟨pfv.av⟩buy], [ang=lalake], [subj=man], [ng=isda], [sa=tindahan.],
        [subj], [obj#sub[patient]], [], [], [], [noncore=store],
      )
      ‘那个男人在店里买了鱼。’\
      ‘av.buy〈1:agt, 2:pt〉’
    ],
    [b.], [
      #grid(columns: 6, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
        [B#text(size: 7pt)[⟨in⟩]ili-∅], [⟨pfv⟩buy-pv], [ng=lalake], [core=man], [ang=isda], [sa=tindahan.],
        [obj#sub[agent]], [subj], [], [], [], [noncore=store],
      )
      ‘那个男人在店里买了那条鱼。’\
      ‘pv.buy〈1:agt, 2:pt〉’
    ],
    [c.], [
      #grid(columns: 6, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
        [B#text(size: 7pt)[⟨in⟩]ili-an], [⟨pfv⟩buy-lv], [ng=lalake], [core=man], [ng=isda], [ang=tindahan.],
        [obj#sub[agent]], [obj#sub[patient]], [], [], [], [subj=store],
      )
      ‘那个男人在店里买了鱼。’\
      ‘lv.buy〈1:agt, 2:pt, 3:loc〉’
    ],
  )
]

#ex(24)[
  #set text(size: 9.0pt)
  克拉比特语（WMP，印度尼西亚）（Hemmings 2021: 161）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 7, column-gutter: 0.38em, row-gutter: 0.1em, align: center,
        [La’ih], [sineh], [nenekul], [nuba’], [ngen], [seduk.], [],
        [man], [dem], [av.pfv.spoon.up], [rice], [with], [spoon], [],
        [subj], [obj], [], [], [], [], [],
      )
      ‘那个男人用勺子舀起了他的米饭。’\
      ‘av.spooned.up〈1:agt, 2:pt〉’
    ],
    [b.], [
      #grid(columns: 7, column-gutter: 0.38em, row-gutter: 0.1em, align: center,
        [Nuba’], [sikul], [la’ih], [sineh], [ngen], [seduk.], [],
        [rice], [pv.pfv.spoon.up], [man], [dem], [with], [spoon], [],
        [obj], [subj], [], [], [], [], [],
      )
      ‘那个男人用勺子舀起了米饭。’\
      ‘pv.spooned.up〈1:agt, 2:pt〉’
    ],
  )
]

subj 选择也由结构属性指示，如句法位置和标示。在他加禄语中，subj 在（23）中由 ang= 标示。#sym.wj;#footnote[他加禄语中的不及物 〈1:agt〉（或 S）论元也由 ang= 标示，为小句内主语性提供了有力证据（即唯一的核心不及物论元是 subj）：#ex(0)[Nagsalita ang=babae. #h(0.5em) ‘那个女人说话了。’（De Guzman 1988: 323–324）]]#sym.wj;在克拉比特语中，subj 是出现在动词前的光杆 NP，没有介词标示来将其与 obl 区分。

第二，上述数据从两方面例示了南岛语对称语态系统的标志：形态上和句法上（Foley 1998, Arka 2003b, Himmelmann 2005, Riesberg 2014）。在形态标记方面，所有语态类型都同样有标记，这在他加禄语和台湾南岛语如普尤马语（Teng 2008）和 Pazeh-Kaxabu（Yeh 2019）中清楚可见。它们的语态标记在形态上都不是“默认”的。至于克拉比特语，pv 动词的词根是 sikul，pv 标记涉及 i-元音交替和 /t/ 到 /s/ 的咝音化，可以分析为他加禄语中所见的 infix in- 的变体。#sym.wj;#footnote[我们感谢一位匿名审稿人指出这一点。]#sym.wj;在 LFG 中，语义上及物的谓语，如（23）中的“买”和（24）中的“舀起”，在其词汇条目中列为带有包含 〈1:agt, 2:pt〉 的 a-结构的动词词根（即最像施事和最像受事的论元是最先排序的两个核心论元）。语态形态是 subj 连接的标记，遵循词汇映射理论（LMT）的一般原则，将在第 4.3 节进一步讨论。

南岛语对称语态系统的另一个句法标志是，核心论元同样可以被选择为 subj，而不会强制降级论元结构中的任何其他核心论元。这导致非 av 交替带有如（4）所描绘的交叉连接，其中 〈1:agt〉 仍是最显著的论元。〈1:agt〉 非降级的证据来自反身回指约束，如巴厘语（5）和噶玛兰语（6）所示。其他证据来自论元标记/标示。他加禄语（23a–b）中的 av—pv 交替清楚显示了这一点。〈1:agt〉 和 〈2:pt〉 到 subj 和 obj 的替代连接，与 ang= 和 ng= 的替代标示相关。他加禄语中的短语标记 ang= 和 ng= 分别标示 subj 和 obj。因此，在（23b）的 pv 中，〈1:agt〉 仍为核心，因为它由 ng= 标示。这种非降级属性正是南岛语对称语态系统在类型学上区别于印欧语如英语之处。

接下来，具有双向语态系统的南岛语中的 subj 选择通常见于印度尼西亚型。它显示出与前述他加禄语相似的对称语态属性，不同之处在于选择一个边缘语义角色作为 subj 需要特定的应用标记。考虑下面（25b）–（25c）的巴厘语例子，它近似于前面（23c）中所见的他加禄语 LV：

#ex(25)[
  #set text(size: 9.0pt)
  巴厘语（Arka 2014b: 60, 75）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 8, column-gutter: 0.36em, row-gutter: 0.1em, align: center,
        [Ia], [meli], [baas], [(sig], [dagang-e], [ento).], [], [],
        [3], [av.buy], [rice], [at], [trader-def], [that], [], [],
        [subj], [obj], [], [obl], [], [], [], [],
      )
      ‘他/她从那个商人那里买了米。’\
      ‘av.buy〈1:agt, 2:th | 3:loc/source〉’
    ],
    [b.], [
      #grid(columns: 7, column-gutter: 0.36em, row-gutter: 0.1em, align: center,
        [Ia], [meli-nin], [dagang-e], [ento], [baas.], [], [],
        [3], [av.buy-appl], [trader-def], [that], [rice], [], [],
        [subj], [obj], [], [obj#sub[theme]], [], [], [],
      )
      ‘他/她从那个商人那里买了米。’\
      ‘av.buy〈1:agt, 2:loc/source, 3:th〉’
    ],
    [c.], [
      #grid(columns: 6, column-gutter: 0.36em, row-gutter: 0.1em, align: center,
        [Anak-e], [nto], [belin-in], [tiang], [potlot.], [],
        [person-def], [that], [uv.buy-appl], [1], [pencil], [],
        [obj], [subj], [], [obj#sub[theme]], [], [],
      )
      ‘我从那个人那里买了一支铅笔。’\
      ‘uv.buy〈1:agt, 2:loc/source, 3:th〉’
    ],
  )
]

在巴厘语中，二位及物动词 beli“买”强制要求应用标记 -(n)in，以便将方位/来源作为核心论元加入基础结构。比较（25a）中由 sig 标示的方位/来源角色#sym.wj;#footnote[（25a）中由 sig 标示的名词短语在题元生命性方面不同于 obl 附加语的其他非题元方位（相对于由 ka 标示的无生命位置）。关于区分论元与附加语的其他句法属性，见 Arka（2014b）。]#sym.wj;与（25b）中未标示的方位/来源论元。后者由包含应用语素 -in 的动词许可，获得类似 P（受事）的核心地位，从而形成双及物构式。关键在于，使用应用动词（25b–c）时，方位/来源论元被提升到核心论元中第二显著的位置（即 〈2:loc/source〉），这对于其被选择为 subj 至关重要；因此，它可以像（25c）所示那样无标示地出现在句首。

与台湾/菲律宾型语言相似，在双向语态系统中核心论元同样可以被选择为 subj（即证明句法的对称性），只是后者需要不同的应用标记，而前者有更丰富的动词语态形态。

此外，印度尼西亚型南岛语通常有真正的被动语态。例如巽他语（Sundanese）有由 di- 标记的被动语态。在被动语态中，〈1:agt〉 降级为非核心地位，导致受事提升为第一论元并与 subj 连接，如（26b）所示。

#ex(26)[
  #set text(size: 9.0pt)
  巽他语（WMP，印度尼西亚）（Davies & Kurniawan 2013: 123）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 7, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
        [Asép], [ngirim], [buku], [ka], [Enéng.], [], [],
        [Asep], [av.send], [book], [to], [Eneng], [], [],
        [subj], [obj], [], [obl], [], [], [],
      )
      ‘Asep 寄了一本书给 Eneng。’\
      ‘av.send〈1:agt, 2:pt | 3:go〉’
    ],
    [b.], [
      #grid(columns: 8, column-gutter: 0.36em, row-gutter: 0.1em, align: center,
        [Buku], [éta], [di-kirim], [ka], [Enéng], [ku], [Asép.], [],
        [book], [that], [pass-send], [to], [Eneng], [by], [Asep], [],
        [subj], [], [], [obl], [], [obl], [], [],
      )
      ‘那本书被 Asep 寄给了 Eneng。’\
      'passv.send〈1:pt | 2:agt, 3:go〉'
    ],
  )
]

索引型南岛语，如坎贝拉语、科迪语（Kodi）和沃伊语，即使没有典型语态系统，也显示出小句内 subj 的证据。在这些语言中，subj 由代词索引（附着词/词缀）表达，通常表现出 nom 模式。例如在沃伊语中，动词前缀 he- 索引（27a）中的不及物 subj 和（27b）中的及物 subj。顺带一提，自由 NP 可出于语用原因（例如表达对比焦点）或语义原因（例如表达（27b）中所见的联想复数）可选地交叉指称 subj 索引。在我们的 LFG 分析中，索引 he- 填充动词模板中的 subj 槽位。由于 he- 是指称性的，它向 subj 值贡献 [pred=‘pro’]、[num=pl] 和 [pers=3]。

#ex(27)[
  #set text(size: 9.0pt)
  沃伊语（CEMP，印度尼西亚东部）（Sawaki 2016: 203, 206）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 2, column-gutter: 0.5em, row-gutter: 0.1em, align: center,
        [Henda.], [he-t-ra],
        [], [3pl-pl-go],
      )
      ‘他们走了。’
    ],
    [b.], [
      #grid(columns: 8, column-gutter: 0.36em, row-gutter: 0.1em, align: center,
        [Jon], [hendora], [Agus], [hia], [na], [ramdempe.], [], [],
        [Jon], [he-t-rora], [Agus], [3pl], [na], [ramdempe], [], [],
        [John], [3pl-pl-hit], [Agus], [], [loc], [yesterday], [], [],
      )
      ‘John 及其同伴昨天打了 Agus 及其同伴。’
    ],
  )
]

#subsec[SUBJECT/PIVOT 的行为属性]

在第 4 节引言中，我们澄清了此处用于表示 subj 和 pivot 不同概念的术语的理论取向。在本小节中，我们特别关注 pivot 是如何被激发的，并例示南岛语中 pivot 必须严格等同于 subj 的情况（以下称 subj/pivot），以及 pivot 不一定是 subj 的其他情况。我们从 subj/pivot 情况开始。

subj/pivot 制约的证据见于巴厘语和阿美语的前置疑问词。考虑下面巴厘语（28a）中的疑问词 apa“什么”和阿美语（29）中的 cima。它们出现在原位，因为它们只是“弱”焦点。相比之下，当疑问词被置于句首（即前置）时，如（28b）和（30），它们必须被理解为 subj。这种 focus-c 的话语显著属性使 subj 变成前置疑问词所承载的 subj/pivot 的高度优先地位。现在考虑不涉及 pivot 叠加功能的论元的对比地位。在巴厘语例子（28a）中，疑问词没有前置。即使对于例子（28b）中的前置疑问词，句子也只有在读作（i）（由实线表示）时才可接受。虽然 NP ci 更靠近主语位置，它只能被理解为 obj。

#ex(28)[
  #set text(size: 9.0pt)
  巴厘语（Arka 2003a: 27）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 5, column-gutter: 0.36em, row-gutter: 0.1em, align: center,
        [#text("[Ci ngalih apa ditu ibi]")#sub[ip]?], [], [], [], [],
        [Ci], [2], [ngalih], [apa], [ditu ibi],
        [], [2], [av.search], [obj], [there yesterday],
      )
      ‘你昨天在那里找什么？’（原位疑问词 = obj#sub[th]）
    ],
    [b.], [
      #grid(columns: 4, column-gutter: 0.36em, row-gutter: 0.1em, align: center,
        [Apa#sub[focus-c (pivot)]], [ci], [ngalih], [#text("[ditu ibi]")#sub[ip]?],
        [what], [2], [av.search], [ditu there ibi yesterday],
        [], [subj], [], [],
      )
      i) ‘昨天在那里找你的是什么？’（前置疑问词 = subj/pivot.agt）\
      （例如，一个鬼可能打扰了听话者）\
      ii) 不表示‘你昨天在那里找什么？’
    ],
  )
]

#ex(29)[
  #set text(size: 9.0pt)
  原位疑问词（中部阿美语—台湾南岛语）（Yeh，田野调查数据）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 4, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
        [Mi-palo’-ay], [#text("[cima]")#sub[subj/foc]], [ci], [Mayaw-an],
        [av-whip-real], [who], [pn], [Mayaw-loc],
      )
      ‘谁打了 Mayaw？’（原位疑问词 = subj.agt）
    ],
    [b.], [
      #grid(columns: 4, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
        [Mi-palo’-ay], [ci], [Panay], [#text("[cima-an]")#sub[obl/foc]],
        [av-whip-real], [pn], [Panay], [who-loc],
      )
      ‘Panay 打了谁？’（原位疑问词 = obl.pt）
    ],
  )
]

#ex(30)[
  #set text(size: 9.0pt)
  前置疑问词（中部阿美语—台湾南岛语）（Yeh，田野调查数据）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 6, column-gutter: 0.35em, row-gutter: 0.1em, align: center,
        [U], [#text("[cima]")#sub[focus-c]], [ku], [mi-palo’-ay], [ci], [Mayaw-an],
        [prt], [who], [cn.abs], [av-whip-real], [subj], [pn Mayaw-loc],
      )
      ‘谁是打了 Mayaw 的人？’（前置疑问词 = subj/pivot.agt）
    ],
    [b.], [
      #grid(columns: 6, column-gutter: 0.35em, row-gutter: 0.1em, align: center,
        [U], [#text("[cima]")#sub[focus-c]], [ku], [ma-palo’-ay], [ni], [Panay],
        [prt], [who], [cn.abs], [pv-whip-real], [pn.gen], [subj],
      )
      ‘谁是 Panay 打的人？’（前置疑问词 = subj/pivot.pt）
    ],
    [c.], [\*U cima ku mi-palo’-ay ci Panay?],
    [d.], [\*Cima-an ku mi-palo’-ay ci Panay?],
  )
]

同样，subj 与 pivot 的区别由（30）中 subj pivot 与（29）中 subj 的不同地位所证明。在后者中，不涉及 focus-c，因此 subj 保持原位。相比之下，（30）中的前置疑问词特别赋予 subj pivot 以优先地位，这从动词语态形态可见（例如 30c 相对于 30b 不可接受），并且它们在话语中与 extra-syntactic 功能 focus-c 相关联。在语用上，前置疑问词与原位疑问词之间存在差异。（29a）中的原位疑问词形成一个开放问题，没有预设给定语境中存在对比实体（Wei 2009: 348）。相比之下，（30a）中的前置疑问词用于所问的 subj 施事是给定情境中在场的一群人之一时。这表明前置疑问词带有原位疑问词所没有的对比语用意义。

注意，阿美语不同于巴厘语之处在于，巴厘语中的原位疑问词是 obj，而阿美语中的原位疑问词可以是 subj 或非 subj。这是因为两种语言的语序不同。subj 在巴厘语中位于动词前，而阿美语像 Squliq 和他加禄语一样动词居首（参见第 3 节），因此在语用标记构式中 subj 在动词前实现。

特别是，pivot 作为小句组合叠加功能的本质，由阿美语前置疑问词的结构所证明。在结构上，（30a–b）中带前置疑问词的句子是双小句结构中的伪分裂句。疑问词是处于焦点的前置名词性谓语，后面跟着一个由 ku（即 abs 格名词标记）标示的无中心语关系从句，其中 subj 被强制关系化。subj 标记提供与前置疑问词同指的代词值（关于带名词性谓语的双小句结构的 LFG 表征，见第 6.3 节）。

然而，（28b）中的巴厘语数据也表明，subj/pivot 制约不一定与小句组合相关。这是可以预期的，因为 focus-c（pivot 的关键要素）出于交际目的由语用驱动，适用于单小句句子。

疑问词前置与动词语态形态互动。在阿美语中，只有最显著的论元（即 subj）参与前置疑问词的 pivot 功能。例如，当被理解为 A 时，其被选择为 subj 由与原位 subj（29a）和前置 subj（30a）（即 subj/pivot）相同的 av 形态表示。然而，当疑问词 cima 承担受事角色时，它的前置（即在 focus-c 中将受事连接为 subj）需要 pv 形态，如（30b）所示。在动词上保留 av 形态会使带前置疑问词的结构不合语法，如（30c）。同样，与（29b）相反，当前置疑问词 cima 由 -an 标为 obl 时，结构不合语法，如（30d）。

简言之，我们已经看到 pivot 作为句法—语用功能如何结合 subj 的句法属性和 focus-c 功能，产生巴厘语和阿美语中与疑问词前置相关的 subj/pivot 制约。菲律宾型和印度尼西亚型南岛语中针对 subj 作为 pivot 的其他行为属性通常包括控制/提升和关系化（见 Arka 2003a: 11–26）。

印度尼西亚语关系化的近期研究提供了强有力的证据，表明 pivot 并不总是 subj。#sym.wj;#footnote[这在像英语这样熟悉的语言的关系化中很明显，其中非 subj 可以是 pivot（即关系化中的空缺）。]#sym.wj;印度尼西亚语中 subj 与 pivot 的区分得到进一步经验支持，因为 obj 也可以成为 pivot，如（31）中的关系化所示。然而，这种通过空缺的 obj 关系化（即 obj pivot）受到高度制约。它只在特定构式中可能，当 subj 和 obj 都高度显著且存在某些对比副詞（如 hanya“只”）时，此时标准印度尼西亚语复杂小句形成中通常施加的“仅限 subj”制约不再维持。因此，虽然施事 kamu“2sg”在（31）中是 subj（从动词 av 形态可见），但它不是关系化的 pivot。读者可参阅 Arka（2021）了解印度尼西亚语这些关系化事实及其对分析构成的难题的详细讨论。

#ex(31)[
  #set text(size: 9.0pt)
  标准印度尼西亚语（Arka 2021: 196）
  #grid(columns: 7, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
    [Gadis], [yang], [(barangkali)], [hanya], [kamu], [bisa], [menaklukkan],
    [girl], [rel], [perhaps], [only], [2sg], [can], [av.conquer],
  )
  ‘那个也许只有你能征服的女孩’
]

#subsec[非主语功能：obj 与 obl]

在 LFG 中，有三种非主语功能：obj、obj#sub[θ] 和 obl。在本小节中，我们探讨它们在南岛语中的实现，并表明区分这三种非主语功能有助于分析 av 受事的及物性，以及印度尼西亚型应用构式。这是因为 LFG 的模块化设计以及将 gfs 视为“自然”类别的构想，使我们不仅能够在句法 f-/a-结构层面区分 obj 与 obl，还能捕捉原型理论（参见 Taylor 2003）和核心指数分析（Arka 2017）中 obj—obl 区分的渐变性质。我们首先刻画 objs。

基于跨语言 gf 分类以及关于句法显著性和语义角色关联的研究（Comrie 1989, Bresnan 2001），我们在句法上将 obj 定义为一类核心补足语，典型地且在题元上不受限制。补足语的句法属性将 obj 与 subj 区分开来，因为 subj 不是补足语；核心性属性将其与 obl 区分开来，因为 obl 不是核心论元。以这种方式将 obj 定义为一类 gf，使我们能够捕捉 obj 在跨语言以及同一语言内部的多样特征（参见 Dalrymple & Nikolaeva 2011）。它还使我们能够识别语言特定的类宾语模式，为识别不同种类的 obj 提供经验基础：原型或主要 obj（题元上不受限制的 obj）以及次要非原型 obj（同样在题元上受限，在 LFG 中又称 obj#sub[θ]）（Bresnan & Kanerva 1989, Haspelmath 2007）。下面我们展示南岛语中不同类型 obj 实际形态句法实现的变异，从原型 obj 开始。

描写/类型学语言学中的原型 obj 在语义角色上类似受事。在我们的 LFG 分析中，这个 obj 连接到 a-结构表征中的 a-宾语（即 〈2:pt〉）。在具有语态系统的南岛语中，它是 av 结构中动词的核心论元，通常出现在动词后，如（7）（Squliq Atayal）中的 NP Watan 和（28）（巴厘语）中的 apa“什么”。Squliq Atayal 和巴厘语代表自由 obj 论元没有特定 obj 标示的语言。obj NP 是光杆形式，与带介词标示的 obl 相对。

然而，也有些南岛语专门标示具有非主语核心地位的论元，如上面（23）他加禄语中的 ng= 和下面（32）图康贝西语（Tukang Besi）中的 te。在图康贝西语中，嵌入小句主要（限定）动词上的代词索引系统显示出减弱的语态形态（Donohue 2008: 8）。底层 〈2:pt〉“你”在（32a）中表现为 obj，由 te 标示，并且不在动词上索引。它在（32b）中表现为 subj，由附着词 =ko 索引，并可选地由 na 标示的 nom NP 交叉指称。

#ex(32)[
  #set text(size: 9.0pt)
  图康贝西语（WMP，印度尼西亚）（Donohue 2002: 85）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 6, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
        [No-kiki’i], [[te iko’o]#sub[obj]], [[na beka]#sub[subj].], [], [], [],
        [3real-bite], [core you], [nom cat], [], [], [],
        [subj], [obj], [], [], [], [],
      )
      ‘猫咬了你。’\
      ‘bite〈1:agt:‘cat’, 2:pt:‘you’〉’
    ],
    [b.], [
      #grid(columns: 7, column-gutter: 0.38em, row-gutter: 0.1em, align: center,
        [#text("No-kiki’i[=ko]")#sub[subj]], [#text("([na iko’o]")#sub[subj]], [#text("[te beka].")], [], [], [], [],
        [3real-bite=2sg.obj], [nom you], [core cat], [], [], [], [],
        [obj], [subj], [], [], [], [], [],
      )
      ‘猫咬了你。’或‘你，猫咬了。’\
      ‘bite〈1:agt:‘cat’, 2:pt:‘you’〉’
    ],
  )
]

注意，图康贝西语（32）中的 gf 交替相当于印度尼西亚型语言中的 av—uv 交替，如（5）中的巴厘语例子。关键差异与动词语态标记和论元标示有关。与巴厘语不同，图康贝西语（32a）中的 av 结构没有动词 av 形态，其 obj 被显性标示。

obj 的题元不受限制属性由 LMT 中的 [−r] 特征捕捉（Bresnan & Kanerva 1989; Dalrymple 2001: 21）。也就是说，它可以连接到除受事以外的一系列角色。在我们本章的定义中，它确实是·非主语核心论元，如图康贝西语（32b）所示，其中由 te 标示的 obj 连接到施事。此外，与 obj 相关的其他角色包括工具、受益/接受者、目标和方位，如显示出应用形态的印度尼西亚型语言（例如印度尼西亚语、巴厘语、马都拉语等）所示。马都拉语有两个应用后缀，即 -e（方位/目标应用）和 -agi（受益/工具），二者分别相当于印度尼西亚语中的 -i/-kan（Arka et al. 2009）和巴厘语中的 -in/-ang（Arka 2003a）。马都拉语（33）的例子表明，动词后的 obj 是题元不受限制的 obj，它在（33a）中连接到受事/客体，在（33b）中连接到方位/目标（动词含方位应用标记 -e），在（33c）中连接到接受者/受益者（动词含接受者应用标记 -agi）。

#ex(33)[
  #set text(size: 9.0pt)
  马都拉语（Davies 2010: 283, 299）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 6, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
        [Embuk], [ngerem], [[paket]#sub[obj]], [[ka Ebu’]#sub[obl].], [], [],
        [elder.sister], [av.send], [package], [to mother], [], [],
        [subj], [obj], [], [obl], [], [],
      )
      ‘姐姐寄了一个包裹给母亲。’\
      ‘av.send〈1:agt, 2:pt | 3:goal〉’
    ],
    [b.], [
      #grid(columns: 5, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
        [Embuk], [ngerem-e], [[Ebu’]#sub[obj]], [[paket]#sub[obj#sub[θ]].], [],
        [elder.sister], [av.send-appl], [mother], [package], [],
        [subj], [obj], [obj#sub[theme]], [], [],
      )
      ‘姐姐寄给母亲一个包裹。’\
      ‘av.send.for〈1:agt, 2:goal, 3:th〉’
    ],
    [c.], [
      #grid(columns: 5, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
        [Sa’diyah], [melle-yagi], [[na’-kana’]#sub[obj]], [[permen]#sub[obj#sub[θ]].], [],
        [Sa’diyah], [av.buy-appl], [redup-child], [candy], [],
        [subj], [obj], [obj#sub[theme]], [], [],
      )
      ‘Sa’diyah 给孩子们买了糖果。’\
      ‘av.send.for〈1:agt, 2:goal, 3:th〉’
    ],
  )
]

虽然主要 obj 在题元上不受限制，次要非原型 obj 通常在题元上受限。这一点由应用化的重要效果所证明，即 a-结构重组，obj 和 obj#sub[θ] 以不同方式出现。首先考虑（33a）中的 PP ka Ebu’“母亲”，它带介词标示为 obl（即非核心）。然而，该论元在（33b）的应用结构中被提升到第二显著槽位。它作为光杆 NP 的实现以及紧接动词后的结构位置表明它是 obj，而底层被挤出的客体 paket 降级到第三个核心位置，表现为 obj#sub[θ]。这导致 SVOO 的双及物结构。同样，在（33c）的受益应用中也发生相同的 a-结构重组。

在 LFG 中，（33b）中的 NP paket 是马都拉语中 obj#sub[theme] 的一个实例。在语义上，它只限于被挤出的客体。关键在于，与 obj（Ebu’）不同，它受到限制，因为它在 uv 语态中不表现为 subj，如（34b）相对于（34a）不合语法所示。这清楚地证明，应用论元占据重组后的及物 a-结构中的第二个论元。因此，它在（33b）的 av 中可“映射”到 obj，或在（34a）的 uv 中可映射到 subj。#sym.wj;#footnote[介词 bi’“由”在马都拉语中是可选的。带/不带 bi 的对子之间没有可识别的语法差异；因此该结构中的动词分析为 uv，而非被动（Davies 2010: 256–258）。]#sym.wj;

#ex(34)[
  #set text(size: 9.0pt)
  马都拉语（Davies 2010: 284）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 6, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
        [Ebu’], [e-kerem-e], [[paket]#sub[obj]], [bi’], [Embuk.], [],
        [mother], [uv-send-appl], [package], [by], [elder.sister], [],
        [obj], [subj], [obj#sub[theme]], [], [], [],
      )
      ‘母亲被姐姐寄了一个包裹。’\
      ‘uv.send〈1:agt, 2:goal, 3:th〉’
    ],
    [b.], [
      #grid(columns: 7, column-gutter: 0.38em, row-gutter: 0.1em, align: center,
        [\*[Paket rowa]#sub[subj]], [e-kerem-e], [(ka)], [Ebu’], [bi’], [Embuk.], [],
        [package that], [uv-send-appl], [to], [mother], [by], [elder.sister], [],
      )
      （‘那个包裹被姐姐寄给了母亲。’）
    ],
  )
]

在具有系统性论元索引系统的南岛语中，obj 通常从其格形式看语义上是透明的。也就是说，obj 索引是动词复杂结构的一部分，要么是代词词缀，要么是附着词，并随语义角色不同而以不同形式出现。例如，在坎贝拉语中，原型的类受事 obj 由紧接动词后的 acc 附着词表达，而受益 obj 则以不同方式由 dat 标记。因此，第一人称受事 obj 在（35a）中是 ka“1sg.acc”，而在（35b）中是 ngga，因为其在题元上是受益者。注意（35b）中被挤出的客体 obj#sub[theme] 是 dat。在 LFG 中，坎贝拉语（35b）的双及物句子与马都拉语（33b–c）的例子具有相同的 a-/f-结构，关键差异在于表层 gfs 的编码和特征值。为了选择正确的 obj 附着词形式，词汇条目必须由相关约束指定，如（35c）中 =ngga 所示。简写 (↑obj)#sub[σ]=(↑σ 2:ben) 约束依赖于将 f-结构关联到 a-结构的 sigma 投射，这里在 f-结构中的 obj 与 a-结构中的第二个受益论元之间建立对应（关于 LFG 投射架构的讨论，见 Belyaev 2023b [本卷]）。

#ex(35)[
  #set text(size: 9.0pt)
  坎贝拉语（Klamer 1998: 63）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 3, column-gutter: 0.45em, row-gutter: 0.1em, align: center,
        [(Na tau wútu)], [na=palu=ka], [(nyungga).],
        [art person be.fat], [3sg.nom=hit=1sg.acc], [I],
      )
      ‘那个大个子打了我。’\
      ‘hit〈1:agt, 2:pt〉’ #h(0.6em) subj:nom   obj:acc
    ],
    [b.], [
      #grid(columns: 3, column-gutter: 0.45em, row-gutter: 0.1em, align: center,
        [(I Ama)], [na=kei=ngga=nya.], [],
        [art father], [3sg.nom=buy=1sg.dat=3sg.dat], [],
      )
      ‘父亲为我买它。’\
      ‘buy〈1:agt, 2:pt, 3:th〉’ #h(0.6em) subj:nom   obj:dat   obj#sub[theme]:dat
    ],
    [c.], [
      #fst(
        ("ngga / CLITIC", [(↑obj pred)=‘pro’   (↑obj pers)=1   (↑obj num)=sg   (↑obj case)=dat   (↑obj)#sub[σ]=(↑σ 2:ben)])
      )
    ],
  )
]

坎贝拉语中所见的 obj 不同编码在类型学上并不罕见。这被称为差分宾语标记（DOM）（Dalrymple & Nikolaeva 2011）。例如，帕劳语（Palauan）有主要由语义特征调节的 DOM。然而，与坎贝拉语不同，帕劳语显示的 DOM 由定指性决定，而非语义角色。定指 obj 在动词上接受代词索引，如（36a），而不定 obj 不接受，如（36b）。在 LFG 分析中，帕劳语 DOM 可以通过在动词形成规则的后缀槽位上标注约束等式来捕捉：(↑obj def)=#sub[c]+。后缀 -ii 在其词汇条目中还携带定指特征 (↑def)=+，以及人称和数特征。

#ex(36)[
  #set text(size: 9.0pt)
  帕劳语（WMP，帕劳）（Georgopoulos 1991: 45）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 4, column-gutter: 0.45em, row-gutter: 0.1em, align: center,
        [Te-’illebed-ii], [a bilis], [a rengalek.], [],
        [3pl-pfv.hit-3sg], [dog], [children], [],
      )
      ‘孩子们打了那只狗。’
    ],
    [b.], [
      #grid(columns: 4, column-gutter: 0.45em, row-gutter: 0.1em, align: center,
        [Te-’illebed], [a bilis], [a rengalek.], [],
        [3pl-pfv.hit], [dog], [children], [],
      )
      ‘孩子们打了一只狗/那些狗/一些狗。’
    ],
  )
]

南岛语中的旁格通常由短语标示。常见模式是 obl 由 adposition 标示，如马都拉语（33a）中方位/目标 obl 的 ka“到”，以及巴厘语中施事 obl 的 teken“由”（Arka 2019: 262）。然而，菲律宾型南岛语有专门标示 obl 地位、与 subj 核心地位相对的短语标记。普尤马语就是如此，其中 obl 和 subj 同样被标示。然而，普尤马语根据名词类型（如普通名词与专有名词）和定指性（如 DOM 中所见）的差异显示差别的 obl 标记，而非语义角色的差异。考虑下面（37）的例子，其中 kana 用作定指普通名词的短语 obl 标记，如（37a），而 dra 用于不定普通名词，如（37b–d）。同一短语标记 dra 用于不定旁格，无论其角色是受事、工具、位置等。

#ex(37)[
  #set text(size: 9.0pt)
  普尤马语
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 6, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
        [Ku=tuLud-anay], [na], [sarekuDan], [kana], [temumuwan.], [],
        [1sg.gen-pass-iv], [def.nom], [stick], [def.obl], [offspring], [],
      )
      ‘我把棍子递给了后代。’（Teng 2005: 23）
    ],
    [b.], [
      #grid(columns: 4, column-gutter: 0.45em, row-gutter: 0.1em, align: center,
        [Tr#text(size: 7pt)[⟨em⟩]aka-trakaw=ku], [dra], [akan-an.], [],
        [〈av〉redup-steal=1sg.nom], [indf.obl], [eat-nmlz], [],
      )
      ‘我反复偷食物。’（Teng 2008: 146）
    ],
    [c.], [
      #grid(columns: 6, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
        [Tu=pa-ladram-aw], [dra], [lrangetri], [pa-karun.], [], [],
        [3gen=caus-know-pv], [indf.obl], [stick], [caus-work], [], [],
      )
      ‘他们用棍子教他们干活。’（Teng 2008: 245）（翻译有调整）
    ],
    [d.], [
      #grid(columns: 4, column-gutter: 0.45em, row-gutter: 0.1em, align: center,
        [Ka-sa-sanan], [dra], [dalran.], [],
        [ka-redup-stray], [indf.obl], [road], [],
      )
      ‘他会迷路。’（Teng 2008: 168）
    ],
  )
]

#subsec[配列系统及相关现象]

非主语论元的句法地位与配列问题相关。南岛语语言学中关于句法配列具有作格性、宾格性还是分裂作格性，存在长期争论。文献中有相互竞争的提议，也有声称西岛语在配列上各不相同；进一步讨论见 Aldridge（2004）、Katagiri（2005）及其中参考文献。在下一节中，我们首先呈现确实观察到形态句法作格性的情况，如普尤马语，然后转向边缘案例。

普尤马语表现出作格系统典型的句法属性。然而，与著名的作格语言如迪尔巴尔语（Dyirbal）（Dixon 1972）不同，普尤马语中没有形态上“基本”或无标记的及物动词，因为它们都为其特定的非施事语态而标记；例如（37a）中标示 cv（传递语态）的 -anay，以及（37c）中标示 pv（受事语态）的 -aw。av 动词也由 -em- 形态标记，如（37b）。#sym.wj;#footnote[注意，在 Teng（2005, 2008）的描写中，av 词缀 -em- 被标注为不及物（intr），因为 av 结构在句法上是不及物的。]#sym.wj;av 结构可以分析为反被动，因为及物动词的受事论元降级为非核心地位，由 obl 标记标示，如（38）所示。因此，普尤马语在其语态交替中表现出明显的句法不对称，这是真正作格系统的标志。在及物结构 〈1:agent, 2:patient/theme〉 中，两个核心论元并非同样可以被选择为句法 subj/pivot。也就是说，subj/pivot 选择不对称地偏向第二个受事核心槽位。因此，当施事必须连接到 subj/pivot 时，受事必须被移除并降级为非核心地位，以便允许施事连接到 subj/pivot。从 a-结构中移除受事的核心地位导致不及物结构 〈1:agent | 2:patient/theme〉。

#ex(38)[
  #set text(size: 9.0pt)
  普尤马语（Teng 2008: 72, 187）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 6, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
        [T#text(size: 7pt)[⟨em⟩]engedr=ta], [dra], [unan], [i,], [topic,], [...],
        [〈av〉kill=1pl.nom], [indf.obl], [snake], [topic], [], [],
      )
      ‘我们杀了一条蛇，……’
    ],
    [b.], [
      #grid(columns: 6, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
        [K#text(size: 7pt)[⟨em⟩]asu=ta], [dra], [eraw,], [dra], [irupan.], [],
        [〈av〉bring=1pl.nom], [indf.obl], [wine], [indf.obl], [dishes], [],
      )
      ‘我们带了一些酒和一些菜。’
    ],
  )
]

然而，在许多其他具有强健语态形态的南岛语中，av 的反被动分析存在争议，因为底层受事降级为 obl 的证据往往不清楚且有争议。例如，在他加禄语中，av 句子的受事论元由核心短语标记 ng 标示，如（23a）。因此，他加禄语的 av 句子不同于普尤马语，因为它在句法上是及物的。相反，在作格分析下，av 被分析为反被动，理由是 P 被理解为不定指，这是反被动受事的典型语义属性（Hopper & Thompson 1980）。然而，这种以语义标准判断 av 受事核心地位的做法有争议，如下面（39）中的排湾语（Paiwan，台湾南岛语）例子所示。虽然 obl 受事可以是不定指的，如（39a），但反过来不成立，因为带旁格标记的受事可以有定指解读，如（39b）所示（参见第 4.3 节普尤马语的 DOM）。这表明，在许多菲律宾型语言中，av 中非主语论元的核心性地位不能轻易且仅由其语义属性指定，因为语义及物性、句法及物性和语态交替之间存在错配。#sym.wj;#footnote[因此，核心性地位必须通过考虑所有相关的语言特定形态句法属性来确定。例如，可以通过核心指数分析（Arka 2017）做到这一点。应用于普尤马语 av 结构中 P 的核心指数分析显示核心指数为 0.44，被归类为 obl，尽管是典型的 obl。普尤马语中的原型 obl（例如 av 动词的方位 obl）核心指数为 0.11，符合跨语言倾向中原型 obl 核心指数低于 0.20 的趋势。其他菲律宾型语言 av 结构中 P 的核心性/旁格性程度是未来研究的问题。]#sym.wj;

#ex(39)[
  #set text(size: 9.0pt)
  北排湾语（台湾南岛语）（Chang 2006: 114, 412）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 8, column-gutter: 0.35em, row-gutter: 0.1em, align: center,
        [Ki-lakarav], [tua], [sipangetjez], [tua], [zua], [marekaka.], [], [],
        [obtain.av-flower], [obl.cn], [gift], [obl.cn], [that], [both.sibling], [], [],
      )
      ‘（他）会摘花作为给两姐妹的礼物。’
    ],
    [b.], [
      #grid(columns: 7, column-gutter: 0.38em, row-gutter: 0.1em, align: center,
        [Na=t#text(size: 7pt)[⟨em⟩]ekeL=anga], [timadju], [tua], [ʔucia.], [], [], [],
        [pfv=drink〈av〉=compl], [3sg.nom], [obl.cn], [tea], [], [], [],
      )
      ‘他喝了那杯茶。’
    ],
  )
]

同样，对于苏拉威西地区被分析为表现出作格属性的南岛语，av 受事的地位也不十分直截了当。考虑（40）中来自莫罗内内语（Moronene，东南苏拉威西）的例子。莫罗内内语显示 DOM，其中定指 obj NP 接受宾语索引。相反，不定或非特定 obj NP 不接受这种索引。带 av 形态（moN-）的 av 句子被分析为反被动（Andersen & Andersen 2005），基于受事 NP 是不定或非特定的。

#ex(40)[
  #set text(size: 9.0pt)
  莫罗内内语（WMP，印度尼西亚）（Andersen & Andersen 2005: 246, 252）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 6, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
        [Yo], [laku], [ari], [kea’-o], [manu.], [],
        [art], [civet], [already], [bite-3sg.abs], [chicken], [],
      )
      ‘那只果子狸咬了那些鸡。’ [laku11]
    ],
    [b.], [
      #grid(columns: 6, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
        [Da-hoo], [nta], [mong-kea], [miano.], [], [],
        [be-3sg.abs], [fut], [av.nf-bite], [person], [], [],
      )
      ‘它会咬人。’ [col85] [AuAbmV]
    ],
  )
]

虽然 av 结构在 Hopper & Thompson（1980）所描述的参数方面确实显示出较低程度的及物性，但在 a-结构由两个核心论元组成的分析中，它在句法上不是反被动；也就是说，（40）中的受事 NP 是 obj，不是 obl。进一步的证据来自其以光杆 NP 表达，以及莫罗内内语中 obl 带介词标示这一事实。

除了语义属性之外，复杂结构中的其他句法证据（如控制属性）也被用来论证宾格和/或分裂作格分析（即 av 受事的 acc 格）。例如，主张将 av 受事视为核心论元的人（Hsin 1996, Chang 2000）会将噶玛兰语（41）中的短语标记 tu 分析为宾格标记，因为它在短语上标记 pumupup 的 a-宾语，而该论元在功能上控制第二个动词 matiw“去”的主语。其论证是只有核心地位才允许论元成为控制者。

#ex(41)[
  #set text(size: 9.0pt)
  噶玛兰语（Chang 1997: 198）
  #grid(columns: 8, column-gutter: 0.35em, row-gutter: 0.1em, align: center,
    [P#text(size: 7pt)[⟨um⟩]upup], [tina-na], [tu], [sunis], [’nay], [m-atiw], [sa], [Bakung.],
    [〈av〉persuade], [mother-3sg.gen], [obl], [child], [that], [av-go], [prep], [Bakung],
  )
  ‘那个孩子的母亲说服那个孩子去 Bakung。’
]

然而，母句中的控制者地位可能不能纯根据句法理由决定，因为它还取决于母句动词的语义属性。（41）中的控制构式被分析为“影响”类控制，由词汇语义属性定义（Sag & Pollard 1991），其中控制者是被影响的论元（即被说服者），无论其 gf 是什么。换言之，控制者的选择基于控制动词的词汇语义，该动词要求开放小句补足语（xcomp）中有一个有意愿的施事。然而，控制动词并未指定被影响论元的句法属性是核心还是旁格。

相反，嵌入小句中受控者的地位为术语性（termhood）提供了诊断（Kroeger 1993: 40）。只有核心论元可以成为受控者，而 obl 论元不能。在噶玛兰语例子（41）中，受控者是非限定 av 动词 matiw 的 subj，因此嵌入小句中的施事论元满足“影响”类控制所要求的句法和语义属性。同样，在海安阿美语（Haian Amis）中，av 施事的核心地位由其作为受控者（即 av-subj）的属性所证明，如（42a–b），无论它在母句中是控制者（即 pv-subj 或 av-obl）的地位如何。相反，如（42c）所示，嵌入小句中的 av 受事（即 42c 中的 ci Akian）作为预期受控者不可接受。#sym.wj;#footnote[然而，海安阿美语不同于他加禄语（Kroeger 1993）和 Pazeh-Kaxabu（Yeh in preparation），因为 pv 施事的核心地位不能通过受控者属性观察。]#sym.wj;

#ex(42)[
  #set text(size: 9.0pt)
  海安阿美语（台湾南岛语）（Wu 2006: 378–379）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 7, column-gutter: 0.36em, row-gutter: 0.1em, align: center,
        [Ma-ucur], [aku], [ci Aki], [mi-to’or], [ci Panay-an.], [], [],
        [pv-assign], [1sg.gen], [pn.abs Aki], [av-follow], [pn Panay-loc], [], [],
      )
      ‘我指派 Aki 跟着 Panay。’
    ],
    [b.], [
      #grid(columns: 7, column-gutter: 0.36em, row-gutter: 0.1em, align: center,
        [Mi-ucur], [kaku], [ci Aki-an], [mi-to’or], [ci Panay-an.], [], [],
        [av-assign], [1sg.abs], [pn Aki-loc], [av-follow], [pn Panay-loc], [], [],
      )
      ‘我打算指派 Aki 跟着 Panay。’
    ],
    [c.], [
      #grid(columns: 7, column-gutter: 0.36em, row-gutter: 0.1em, align: center,
        [\*Mi-ucur], [kaku], [ci Aki-an], [mi-to’or], [ci Panay.], [], [],
        [av-assign], [1sg.abs], [pn Aki-loc], [av-follow], [pn.abs Panay], [], [],
      )
      ‘我打算指派 Aki 被 Panay 跟着。’
    ],
  )
]

与其他语法测试（如 2P 附着词位置、代词黏着形式和 DOM）相比，复杂结构中用于检验非主语论元地位的控制证据应仔细审查。也就是说，使用控制动词作为 av 构式宾格分析的证据，需要细致评估和区分具有语义根源的控制属性与纯粹句法性的控制属性。

在形态层面，南岛语中的代词形式（词缀/附着词）显示出主格和作格配列。在具有强健语态系统的南岛语中，黏着代词通常由两组组成。第一组常标为 gen，或在作格分析下为 erg。这种代词形式连接到非 av 结构中的及物施事论元，如普尤马语（37）中的 ku= 和 tu=、噶玛兰语（6）中的 =na，以及图康贝西语（32）中的 no-。第二组是 subj/pivot 形式，在南岛语文献中通常标为 nom。这是题元上不受限制的形式，可连接到核心论元的任何语义角色，包括及物动词的受事核心论元和不及物主语。这证明了在作格分析下将这一组标为 abs（通格）形式是合理的，如上面例子（40）中莫罗内内语的 -(ho)o 所例示。注意，在描写性著作中，如 Teng（2008）对普尤马语的描写，第二组也（令人困惑地）称为 nom（主格）组，尽管该语言显示出作格配列属性。在 LFG 中，形态和句法是语法中独立的模块，格（标记）在形态—句法接口处理（见 Bresnan & Mchombo 1987）。它通过格特征约束捕捉，该约束与 gf 连接相关联。因此，在像普尤马语和 Pazeh-Kaxabu 这样有经验证据支持作格配列（形态和句法上）的语言中，代词词缀/附着词可以在其条目中指定格特征：(↑case)=abs。该语言的语法可以全局指定一个条件 if-then 约束：(↑subj) ⇒ (↑subj case)=abs。由于这一约束广泛适用于动词，处理它的一种方式是将其纳入引入带 subj 标注的小句 c-结构的规则中。这一约束意味着，如果论元被选择为 subj，那么它必须具有 abs 格。对于像普尤马语这样的语言，其他代词附着词可以在其条目中指定 (↑case)=erg，特别是对于及物谓语的施事 a-主语论元。然而，对于其他表现出 subj 与 nom—acc 配列固定连接的语言，如坎贝拉语（Klamer 1998: 73），必须为连接到及物施事论元的代词附着词给出不同的指定，即 (↑case)=nom。

对于非代词形式，整个系统中的语义和句法信息可以在短语标记的条目中指定。#sym.wj;#footnote[“短语标记”（phrasal markers）一词在南岛语语言学中经常使用，尤其是在刻画菲律宾型南岛语时。这些标记，如普尤马语中标记 subj 和定指 obl 关系的 na 和 kana（如例子（37a）所示），在不同南岛语中往往表现为多样形式。根据分析的不同，不同作者常给它们不同标签，如附着词、格标记、非人称/人称标记或介词（Himmelmann 2005: 144–149）。]#sym.wj;这适用于差别的 obj 和 obl 标记，注意我们将 DOM 扩展为也包括 obl 标记。为简便起见，下面（43）只例示一种 DOM 标记。跨语言的 DOM 通常利用不同的语义属性。在 LFG 中，这些语义特征可以与语义格值一起指定，而不影响论元的句法地位（Butt & King 1991, 2003, Dalrymple & Nikolaeva 2011）。

在 Pazeh-Kaxabu 中，DOM 编码与 P 的话题性和特定性/定指性相关的差别信息（Yeh in preparation）。例如，在（43a）的 av 结构中，由于作格系统，P 实现为 obl，并由 u 标示，因为指称是定指且话题性的（解读 [i]）或特定不定的（解读 [ii]）。非特定不定的 P（参见例子 10b）由无标记光杆 NP 实现。

从经典的整合 i-结构和 f-结构（参见 Bresnan & Mchombo 1987）扩展，我们表示（43b）中短语标记 u 的简化词汇条目。它指定一个约束：由 u 标示的名词短语必须是 case 为 loc 的 obl。此外，它强加一个析取指定，包含两个选项，捕捉（43a）中的两种解读。解读（i）中的第一个选项反映 obl 论元与话题共享值。这在部分 f-结构（44a）中显示，其中指称是定指且特定的（参见 Enç 1991；关于定指性和特定性的区别与互动，另见 von Heusinger 2002）。解读（ii）的（部分）f-结构在（44）中给出。它捕捉关键差异：obl 是不定指且不是话题，因此没有共享。关于 obl 论元具有定指/不定指解读的经验事实（亦参见上面（39）排湾语例子）得到优雅展示，而无需假定句法地位由语义属性决定。

#ex(43)[
  #set text(size: 9.0pt)
  Pazeh-Kaxabu（Li & Tsuchida 2002: 169）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 7, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
        [...], [babaxa], [u], [kia’aren], [a], [arim.], [],
        [], [av.give], [loc], [pretty], [lnk], [peach], [],
      )
      (i) ‘……给了那些漂亮的桃子。’或\
      (ii) ‘……给了某些漂亮的桃子。’
    ],
    [b.], [
      #grid(columns: 4, column-gutter: 0.5em, row-gutter: 0.12em, align: left,
        [u], [],
        [(obl ↑)], [(↑case)=loc],
        [{(topic ↑) (↑def)=+ (↑spec)=+], [| (↑def)=− (↑spec)=+}],
      )
    ],
  )
]

#ex(44)[
  #set text(size: 9.0pt)
  #grid(columns: (1fr, 1fr), column-gutter: 1em, align: top,
    [
      a. #fst(
        ("pred", [‘give〈… obl〉’]),
        ("topic", []),
        ("obl", fst(("pred", "‘peach’"), ("adjunct", "{[pred ‘pretty’]}"), ("def", "+"), ("spec", "+")))
      )
    ],
    [
      b. #fst(
        ("pred", [‘give〈… obl〉’]),
        ("obl", fst(("pred", "‘peach’"), ("adjunct", "{[pred ‘pretty’]}"), ("def", "−"), ("spec", "+")))
      )
    ],
  )
]

有些南岛语显示出分裂不及物性或分裂 S 属性。这种分裂可以反映在论元代词标记上，如亚齐语（Durie 1987），或者反映在动词形态标记上，后者与语义角色属性以及词汇—体属性相关。例如，亚齐语是一种具有系统附着词集合的南岛语，交叉指称 A（施事）与 U（经历者）角色（Durie 1987）。它具有分裂/流变 S 或主动系统，如下面（45）–（46）的例子所示。因此，亚齐语中的 subj 在语义上非常透明，不是菲律宾/印度尼西亚型中所见的中和化或句法性 subj/pivot。它并不唯一地由一组形态句法行为属性（如“控制”）识别（见第 5.1 节）。LFG 完全有能力处理这类分裂及物性（参见 Zaenen 1993; Arka 2003a）。例如，A 和 U 附着词必须在其词汇条目中指定连接约束，如（45c）和（46c）分别所示。条目中的 sigma 元变量 (↑σ) 确保语义 a-结构与 f-结构之间正确的映射或对应，因此（45c）中表示为 (↑σa) 的约束说明 geu 在语义上必须是 Actor。此外，geu 的 (↑subj) 指定也确保它与 subj 相关联。然而，经历者或 P 附着词 geuh 必须有一个析取指定，以捕捉这样一个事实：不及物动词的唯一论元（S，或 subj）与及物小句中的经历者（P，或 obj）具有相同形式（即分裂的 Sp/P 模式）。

#ex(45)[
  #set text(size: 9.0pt)
  交叉指称 Actor（亚齐语，WMP，印度尼西亚）（Durie 1987: 366）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 3, column-gutter: 0.45em, row-gutter: 0.1em, align: center,
        [Gopnyan], [geu=mat], [lôn.], [3], [3a=hold], [1sg],
      )
      ‘他/她抓着我。’
    ],
    [b.], [
      #grid(columns: 3, column-gutter: 0.45em, row-gutter: 0.1em, align: center,
        [Geu=jak], [gopnyan.], [], [3a=go], [3], [],
      )
      ‘他/她走了。’
    ],
    [c.], [#fst(("geu / CL", ["(↑pred)=‘pro’   (↑pers)=3   (↑num)=sg"]), ("", [(↑subj)#sub[σ] = (↑σa)]))],
  )
]

#ex(46)[
  #set text(size: 9.0pt)
  交叉指称 Undergoer（亚齐语）（Durie 1987: 369）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 4, column-gutter: 0.45em, row-gutter: 0.1em, align: center,
        [Gopnyan], [ka], [lôn=ngieng=(geuh).], [], [3], [in], [1sg.a=see(=3p)], [],
      )
      ‘我看见了他/她。’
    ],
    [b.], [
      #grid(columns: 2, column-gutter: 0.45em, row-gutter: 0.1em, align: center,
        [Gopnyan], [rhët(=geuh).], [3], [fall(=3)],
      )
      ‘他/她跌倒了。’
    ],
    [c.], [#fst(("geuh / CL", ["(↑pred)=‘pro’   (↑pers)=3   (↑num)=sg"]), ("", [(↑{subj|obj})#sub[σ] = (↑σp)]))],
  )
]

本节展示了南岛语在语态系统发展上的差异，以及它们在语法功能实现和 DOM 模式上的变异。LFG 研究的理论进展——如 gfs 清单、句法化 a-结构、叠加功能 pivot，以及格、信息状态和指称语义的指定——在捕捉南岛语中长期有争议的某些模式方面显示出优势。

#sec[复杂结构]

在讨论了语序以及南岛语形态句法如何在 LFG 中表征的基本概念之后，我们现在转向一些复杂构式。在本节中，我们强调南岛语复杂结构中两个长期具有理论研究和类型学意义的显著特征：涉及嵌入小句中论元空缺或控制的补足语化，以及尤其聚焦于 SVC 的复杂谓语化。

#subsec[补足语化与控制]

补足语句是类宾语的小句论元，对于某些母句动词，可能在句法上处于边缘或类旁格。在形式上，用 LFG 术语说，它们实现为 comps（限定小句）和 xcomps（带句法 subj 控制的非限定小句）。comp 与 xcomp 之间的区别及其核心地位可能并不总是容易识别。下面我们概述 (x)comp 的清晰案例及其句法地位。

具有强健语态形态的语言为确定 (x)comp 的核心地位提供了诊断工具。例如，在印度尼西亚型语言中，只有核心论元可以被选择为 subj/pivot，而边缘的旁格/类附加语论元必须被提升为核心论元才能实现为 subj。巴厘语动词 edot“想要”就是这种情况。它是一个二位不及物动词，第二个论元要么是作为 PP 出现的简单旁格论元，如（47a），要么是（不带 P-标示的）xcomp，如（47b）。在两种情况下，都不能使用应用标记 -ang。然而，当嵌入小句被前置并赋予话语功能 focus-c（即成为 pivot/subj）时，如（47c），应用标记 -ang 是强制性的；动词 edot=a 不可接受。然而注意，母句动词必须处于 uv，因为 av 形式 ng-edot-ang“av-want-appl”不可接受。也就是说，小句论元被视为非施事核心论元。强制应用化证明，edot 的第二个小句（comp）论元在（47b）中在句法上类旁格，而在（47c）中是核心论元。

#ex(47)[
  #set text(size: 9.0pt)
  巴厘语（Arka 2003b: 135）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 4, column-gutter: 0.45em, row-gutter: 0.1em, align: center,
        [Ia], [edot / \*edot-ang], [[teken poh]#sub[obl].], [],
        [3], [want / want-appl], [to mango], [],
      )
      ‘他/她想要一个芒果。’
    ],
    [b.], [
      #grid(columns: 4, column-gutter: 0.45em, row-gutter: 0.1em, align: center,
        [Ia], [edot / ?\*edot-ang], [[ngae umah luung]#sub[xcomp].], [],
        [3], [want / want-appl], [av.build house good], [],
      )
      ‘他/她想要建一座好房子。’
    ],
    [c.], [
      #grid(columns: 2, column-gutter: 0.45em, row-gutter: 0.1em, align: center,
        [#text("[Ngae umah luung]")#sub[pivot] (ane)], [edot-ang=a/\*edot=a/\*ng-edot-ang.],
        [av.build house good foc], [uv.want-appl=3],
      )
      ‘建一座好房子是他/她想要的。’
    ],
  )
]

然而，xcomp 也可以是核心论元。印度尼西亚语（48a）中动词 coba“尝试”的 xcomp 就是这种情况。在印度尼西亚语中，像巴厘语一样，obl 不能不经过应用化就与 subj/pivot 交替。然而，coba 的 xcomp 可以不经过应用化就交替成为 subj/pivot，如（48b）所示。注意 coba“尝试”允许不同的控制模式，包括（48c）中所谓的双重（后向/前向）控制。这种双重控制结构显示两个空缺——左向和右向箭头分别表示后向和前向控制类型（详见 Arka 2000 和 Arka 2014a）。

#ex(48)[
  #set text(size: 9.0pt)
  印度尼西亚语（Arka 2014a: 31 及本人知识）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 4, column-gutter: 0.36em, row-gutter: 0.1em, align: center,
        [Aku], [sudah], [mencoba], [#text("[menjual mobil itu]")#sub[xcomp].],
        [1sg], [pfv], [av.try], [av.sell car that],
      )
      ‘我已经试着卖那辆车了。’
    ],
    [b.], [
      #grid(columns: 4, column-gutter: 0.36em, row-gutter: 0.1em, align: center,
        [#text("[Menjual mobil itu]")#sub[pivot]], [yang], [sudah], [ku=coba.],
        [av.sell car that], [foc], [pfv], [1sg=uv.try],
      )
      ‘卖那辆车是我已经尝试（做）的事。’
    ],
    [c.], [
      #grid(columns: 6, column-gutter: 0.35em, row-gutter: 0.1em, align: center,
        [#text("[Mobil itu]")#sub[pivot]], [(yang)], [sudah], [(A)], [coba], [#text("[(P) ku=jual]")#sub[xcomp].],
        [car that], [foc], [pfv], [], [uv.try], [1sg=uv.sell],
      )
      ‘那辆车（是）我已经尝试卖掉的。’
    ],
  )
]

提升动词的小句论元也可以具有 xcomp，其中被提升的论元强制为 subj。下面展示普尤马语中（不寻常的）subj 提升到母句 obl 的情况。在（49a）中，动词“知道”的小句补足语是 comp。它在句法上非核心，因为它由 dra 标示（即不定 obl 短语标记；为清楚起见此处标注为补足语标记）。受事 NP“鱼”（用粗体表示）由动词上的 pv -aw 选择为 subj，并出现在嵌入小句中。然而，在（49b）中，subj 被提升，并作为母句 obl 出现，由 kana 标示。注意（49b）中的提升不可能使用包含语态后缀 -anay 的嵌入动词，因为它选择工具论元。

#ex(49)[
  #set text(size: 9.0pt)
  普尤马语（Teng 2008: 153–154）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 7, column-gutter: 0.38em, row-gutter: 0.1em, align: center,
        [Ma-ladram=ku], [dra], [tu=lriputr-aw], [na], [kuraw], [dra], [bira’#sub[comp].],
        [intr-know=1sg.nom], [comp], [3gen=wrap-pv], [def.nom], [fish], [indf.obl], [leaf],
      )
      ‘我知道那条鱼被叶子包着。’
    ],
    [b.], [
      #grid(columns: 6, column-gutter: 0.38em, row-gutter: 0.1em, align: center,
        [Ma-ladram=ku], [kana], [kuraw], [[dra tu=lriputr-aw / \*tu=lriputr-anay dra bira’]#sub[xcomp]],
        [intr-know=1sg.nom], [def.obl], [fish], [comp 3gen=wrap-pv / 3gen=wrap-iv indf.obl leaf],
      )
      ‘我知道那条鱼被叶子包着。’
    ],
  )
]

在东印度尼西亚和大洋洲的索引型南岛语中，subj（黏着）代词通常是动词形态的一部分，不能空缺。在这些语言中，subj 不是用于小句组合的句法 pivot。因此，没有句法控制或提升。小句论元始终是 comps，没有 xcomp 替代。塔巴语（50）和 Mangap-Mbula 语（51）就是这种情况：

#ex(50)[
  #set text(size: 9.0pt)
  塔巴语（CEMP，印度尼西亚东部）（Bowden 2001: 391）
  #grid(columns: 6, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
    [Nculak], [n=sul-ak], [wangsi], [de], [lmul], [akle.],
    [3sg=order-appl], [wang=si], [de], [res(so.that)], [l=mul], [ak-le all-land],
  )
  ‘他告诉孩子们回家。’
]

#ex(51)[
  #set text(size: 9.0pt)
  Mangap-Mbula 语（大洋洲）（Bugenhagen 1995: 272）
  #grid(columns: 5, column-gutter: 0.42em, row-gutter: 0.1em, align: center,
    [Ti-maŋmaŋ], [yo], [[be aŋ-kam pizin]#sub[comp]], [], [],
    [subj:3pl-urge], [obj:1sg], [comp subj:1sg-do dat.3pl], [], [],
  )
  ‘他们催促我把它给他们。’
]

尽管少见，但一些具有索引系统的大洋洲语言，如霍阿瓦语（Hoava）（Davis 2003）、隆古语（Longgu）（Hill 2002）和科科塔语（Kokota）（Palmer 1999），有句法 subj/pivot。在霍阿瓦语中，动词上的索引只用于 obj。该语言显示 comp，如（52a），以及 xcomp，如（52b）。霍阿瓦语中带补足语的谓语带有一个不变的 obj 索引 -a，表明结构中存在嵌入补足语小句。

#ex(52)[
  #set text(size: 9.0pt)
  霍阿瓦语（大洋洲）（Davis 2003: 288）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 7, column-gutter: 0.38em, row-gutter: 0.1em, align: center,
        [Hiva-ni-a], [ria], [[de pule mae sa qeto]#sub[comp].], [], [], [], [],
        [want-appl-obj:3sg], [3pl], [comp return come art:sg war.party], [], [], [], [],
      )
      ‘他们想让战团回来。’
    ],
    [b.], [
      #grid(columns: 6, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
        [Haku=haku-ni-a], [ria], [[de naqali-a]#sub[xcomp].], [], [], [],
        [redup=be.tired.of-appl-obj:3sg], [3pl], [comp carry.tr-obj:3sg], [], [], [],
      )
      ‘他们厌倦了搬它。’
    ],
  )
]

#subsec[连动结构]

SVC 是孤立型南岛语的标志，见于印度尼西亚东部的语言，如龙牙语（Arka 2016），也见于下面讨论的大洋洲语言。一些 SVC 也见于黏着型的菲律宾/印度尼西亚型语言，包括巴厘语（Indrawati 2014）和普尤马语（Teng 2008）。

与补足语化不同，SVC 在单小句结构中句法地表达复杂（子）事件（Crowley 2002, Haspelmath 2016）。在语义上，子事件之间的关系通常传达状语修饰意义，如伴随、受益和工具。然而，它们也可以表达其他紧密整合的意义，常在复杂谓语的标题下讨论（见 Arka & Simpson 2008）。例如，SVC 在 Ambae 语（53）中表达愿望“想要”（即“感觉—说”），在龙牙语（54）和 Mwotlap 语（55）中表达使役和结果意义。

#ex(53)[
  #set text(size: 9.0pt)
  Ambae 语（大洋洲）（Hyslop 2001: 387）
  #grid(columns: 5, column-gutter: 0.42em, row-gutter: 0.1em, align: center,
    [No=mo], [rongo], [vo], [na=ni], [qalo.],
    [subj:1sg=real], [feel], [say], [subj:1sg=irr], [fight],
  )
  ‘我想打架。’
]

#ex(54)[
  #set text(size: 9.0pt)
  龙牙语（Arka 2016: 227）
  #grid(columns: 5, column-gutter: 0.42em, row-gutter: 0.1em, align: center,
    [Selu], [tau], [mata], [manu], [ndau.],
    [Selu], [make], [die], [chicken], [that],
  )
  ‘Selus 弄死了那只鸡。’
]

#ex(55)[
  #set text(size: 9.0pt)
  Mwotlap 语（大洋洲）（François 2006: 232）
  #grid(columns: 6, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
    [Ne-lēn], [mi-yip], [hal-yak], [na-kat.], [], [],
    [art-wind], [prf-blow], [fly-away], [art-cards], [], [],
  )
  ‘风吹散了那些卡片。’
]

SVC 可以在 LFG 中通过与复杂谓语相同的方式，即通过谓语复合来分析（Andrews & Manning 1999）。确切的 c-结构因所考虑的语言而异，但通常是类复合的嵌套结构：[V(P)#sub[1] V(P)#sub[2]]#sub[V(P)]。也就是说，在 c-结构中有一个较高的 VP，由较低的 VP 组成。该分析的关键思想是捕捉 SVC 为单小句这一经验事实；也就是说，V(P) 成分共享相同的 subj，并且根据 V1 和 V2 动词成分的及物性，可能还共享另一个论元。

SVC 还揭示了该构式一个有趣而重要的属性，（55）中 Mwotlap 例子即为例证。使役—结果意义是在 SVC 层面构建的，因为 V1 和 V2 在词汇上都不带使役—结果意义。也就是说，句法及物性是构式性的，因为 V1 和 V2 都不是及物的。在 LFG 中，这种结果构式（如（55））可以通过词汇—构式 a-结构来捕捉，由 SVC 模板 \@SVC 表示，标注在（56b）中 VP 的 V′ 上。该模板由方框中给出的复杂等式组成，显示构式谓语 ‘cause.result〈arg1, arg2〉’（其中 arg1 是致使事件，arg2 是结果事件）。由 ↑\pred\gf=↓\pred\gf 表达的限定算子（Kaplan & Wedekind 1993）调节 SVC 中涉及的谓语复合；关于限定算子在乌尔都语/印地语及其他语言中的应用，见 Butt et al.（2003）。这个限定算子以及与 \@SVC 相关的其他约束产生具有（56a）所示次范畴化框架的 f-结构。

注意，在（56b）的结果 SVC 中，obj 标注指定在 c-结构中较高 VP 的 NP（V′ 的姐妹节点）上，因为它是所构建的使役—结果谓语的 obj 论元；V1 和 V2 都没有 obj。\@SVC 模板（详细指定见方框）规定 SVC 的 obj 与较低 V2 的 subj 具有相同值，而 SVC 的 subj 与 V1 的 subj 具有相同值。subj 和 obj 的这种值共享通过（56a）中的标签 [1] 和 [2] 表示。

#ex(56)[
  #set text(size: 9.0pt)
  a. （55）句的 f-结构：#align(center)[
    #fst(
      ("pred", [‘cause.result〈subj#sub[[1]]: ‘blow〈[1]〉’, obj#sub[[2]]: ‘fly.away〈[2]〉’〉’]),
      ("subj", fst(("pred", "‘wind’"), ("def", "+"))),
      ("obj", fst(("pred", "‘cards’"), ("def", "+"))),
    )
  ]
  #v(0.2em)
  b. （55）句的 c-结构：#align(center)[
    #scale(88%, block[
      #set text(size: 7.8pt)
      #fst(
        ("", [（↑pred）=‘cause.result〈arg1, arg2〉’#linebreak() （↑\pred\gf=↓\pred\gf）#linebreak() （↑pred arg1）=（↓pred）#linebreak() （↑pred arg2）=（↓xcomp pred）#linebreak() （↑subj）=（↓subj）#linebreak() （↑obj）=（↓xcomp subj）])
      )
      #v(0.1em)
      #ctreebox(above: 0.1em, below: 0.1em, ctree((
        [S #linebreak()  #text(size: 6.8pt)[↑=↓]],
        (
          [NP #linebreak()  #text(size: 6.8pt)[(↑subj)=↓#linebreak() ne-lēn#linebreak() (↑pred)=‘wind’#linebreak() (↑def)=+]],
          [VP #linebreak()  #text(size: 6.8pt)[↑=↓]],
        ),
        (
          [V′ \@SVC],
          ([V #linebreak()  #text(size: 6.8pt)[↑=↓#linebreak() mi-yip#linebreak() (↑pred)=‘blow〈subj〉’]], [V #linebreak()  #text(size: 6.8pt)[(↑xcomp)=↓#linebreak() hal-yak#linebreak() (↑pred)=‘fly.away〈subj〉’]]),
          ([NP #linebreak()  #text(size: 6.8pt)[(↑obj)=↓#linebreak() na-kat#linebreak() (↑pred)=‘cards’#linebreak() (↑def)=+]])
        )
      )))
    ])
  ]
]

然而，单小句 SVC 与双小句从属之间的区分并不总是清楚。SVC 的典型诊断测试是否定：由于 SVC 是单小句的，单否定标准适用（Durie 1997）。还有其他语言特定的标准区分为 SVC 与并列和从属小句中的多动词构式。例如，在巴厘语中，语态形态的有无作为诊断标准。SVC 中的第二个动词可以选择性地包含 av 前缀，在（57a）中通过在括号中放置 av 前缀表示：(ng)ajak。缺乏 av 前缀（即 ajak）只产生伴随解读，如（57a）中的解读（i）；这是巴厘语中的伴随 SVC。相反，出现 av 前缀 ngajak 导致普通并列，需要句法 pivot，如（57a）中的解读（ii）。小句否定词 tan“不”的出现（57b）强制并列结构，这需要 subj pivot 标记。因此，第二个小句中动词上 av 前缀的出现是强制性的，如（57b）所示。

#ex(57)[
  #set text(size: 9.0pt)
  巴厘语（Shiohara & Arka 2023）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 6, column-gutter: 0.38em, row-gutter: 0.1em, align: center,
        [Tiang], [[mlajah kelompok (ng-)ajak timpal-timpal-e]#sub[svc].], [], [], [], [],
        [1sg], [mid.study group (av-)invite friend.redup-def], [], [], [], [],
      )
      (i) ‘我和朋友们一起在一个小组里学习。’（用 ajak）\
      (ii) ‘我在一个小组里学习，并邀请朋友们加入。’（用 ngajak）
    ],
    [b.], [
      #grid(columns: 5, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
        [Tiang], [[mlajah kelompok],], [[tan ngajak/\*ajak Ketut].], [], [],
        [1sg], [mid.study group], [neg av.invite/invite Ketut], [], [],
      )
      ‘我在一个小组里学习，（但）我没有邀请 Ketut（加入）。’
    ],
  )
]

此外，韵律也不同：（57a）中带光杆动词 ajak 的 SVC 有一个语调轮廓（即没有停顿），而（57b）中的并列在第一个 VP 后有逗号表示的停顿（参见 Aikhenvald 2006: 7, Dixon 2006: 339, Haspelmath 2016: 308 中关于单/双小句性的韵律属性）。同样，（57a）句子在其非 SVC 或双小句解读（ii）中，在 av 动词前也伴随韵律停顿。

#sec[话语信息结构：对比焦点与名词化]

在这最后一节中，我们考虑南岛语中信息结构与形态句法之间的接口。回顾第 3 节，对比话语功能是激发前置句法变异的关键因素。前置尤其令人感兴趣，因为它涉及分裂句，而在许多具有强健语态系统的南岛语中，分裂句与提取的“仅限 subj”限制紧密绑定（参见第 4.2.2 节）。

本节从比较视角全面考察对比 dfs 与分裂句句法结构之间的联系，并展示如何在 LFG 中捕捉跨语言变异。我们首先介绍信息结构中话语特征的基本概念（Zaenen 2023 [本卷]），主要聚焦于 focus-c，因为在许多南岛语中，focus-c 是与分裂句相关的最常见话语功能。然后，我们展示通过分裂句表达的 focus-c 在不同语言中如何以不同方式结构化。

通过分裂句表达对比焦点（focus-c）的语用用途，作为跨南岛语扩展双小句结构的激励因素出现，如下文所讨论。在对称语态语言中，双小句分裂句用于组合名词性谓语和无中心语关系从句，而索引型语言使用没有关系构式的单小句分裂句。主要差异在于小句名词化的逐渐侵蚀。我们将看到，表达 focus-c 的两种分裂结构（带/不帶名词化）都可以在 LFG 分析中优雅地捕捉，以反映语言特定的变异。

#subsec[信息结构：focus-c、前置与分裂句]

话题和焦点长期以来被认为是信息结构中的话语功能。然而，这种传统二分法观点不足以涵盖所有信息结构的细微差别（Zaenen 2023 [本卷]）。分解 i-结构特征在 LFG 研究中被普遍采用。在我们的分析中，标记 dfs（focus-c/topic-c）由三个不同的分解特征表示，如 Arka & Sedeng（2018）及其中参考文献所示：对比、显著性和已知性。[+contrast] 特征对焦点至关重要，下面（58）即为例示。[+salient] 和 [+given] 特征通常与话题相关，涵盖交际上重要的属性，例如理解新信息所依据的特定框架/实体（即话题的“关于性”），以及一条信息相对于给定语境中其他信息的 importance/显著性程度。[+salient] 特征反映说话者主观选择突出一个元素并使其为交际目的而突显。虽然常紧密关联，显著性和已知性是不同的：例如，新信息 [−given] 可以是 [+salient]（关于南岛语信息结构，见 Riesberg et al. 2018）。

focus-c 是标记焦点，通常以对其相关对比集合中备选概念的显性标记为特征（参见 Krifka 2008）。分裂句是表达 focus-c 的典型“标记”策略，如（58a）英语例子所示：John 是与 subj 相关联的指称集合中的一个人（即 John，而非别人）。印度尼西亚语中的对应结构在下面（58b）给出：

#ex(58)[
  #set text(size: 9.0pt)
  印度尼西亚语（Arka，本人知识）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [It is #text("[John]")#sub[focus-c] #text("[who killed the robber]")#sub[vp:comment|given].],
    [b.], [
      #grid(columns: 5, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
        [#text("[(Adalah) John]")#sub[pred/focus-c]], [yang], [membunuh], [perampok], [#text("[itu]")#sub[subj].],
        [be John], [rel], [av-kill], [robber], [that],
      )
      ‘是 John 杀了那个强盗。’
    ],
  )
]

注意，英语和印度尼西亚语在分裂结构第二部分的关系化以及对比焦点前置方面表现出结构平行性。此外，它们都显示双小句结构的明确证据，每一部分都有自己的谓语。然而，印度尼西亚语 adalah“是”是可选的。英语要求空 subj it，而印度尼西亚语没有这样的 subj。前置的 NP（John）是谓语，带 yang 的（无中心语）关系从句实际上是（小句）subj。

#subsec[前置 focus-c 的跨语言变异]

印度尼西亚其他南岛语中的前置内容疑问句通常也采用涉及关系化的相同分裂策略，包括印度尼西亚语、巽他语和萨萨克语，如下面（59）–（61）的例子所示。这些句子是双小句的。注意，这些语言也允许原位单小句内容疑问句，不需要关系化（参见（59）和（62a），其中 subj 被提问）。

#ex(59)[
  #set text(size: 9.0pt)
  印度尼西亚语（Arka，本人知识）
  #grid(columns: 5, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
    [#text("[Siapa]")#sub[pred/focus-c]], [yang], [membunuh], [perampok], [#text("[itu]")#sub[subj]?],
    [who], [rel], [av-kill], [robber], [that],
  )
  ‘谁杀了那个强盗？’（字面：‘谁是杀了那个强盗的人？’）
]

#ex(60)[
  #set text(size: 9.0pt)
  巽他语（Hanafi 1997: 3）
  #grid(columns: 4, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
    [#text("[Sahaʔ]")#sub[pred/focus-c]], [nu], [meuliʔ], [#text("[mobil]")#sub[subj]?],
    [who], [rel], [av.buy], [car],
  )
  ‘谁买了一辆车？’
]

#ex(61)[
  #set text(size: 9.0pt)
  Menó-Mené 萨萨克语（Arka，田野调查数据）
  #grid(columns: 5, column-gutter: 0.38em, row-gutter: 0.1em, align: center,
    [#text("[Ape]")#sub[pred/focus-c]], [\*(saq)], [Amir], [paling], [#text("[wiq]")#sub[subj]?],
    [what], [rel], [Amir], [steal], [yesterday],
  )
  ‘Amir 昨天偷了什么？’
]

#ex(62)[
  #set text(size: 9.0pt)
  印度尼西亚语（Arka，本人知识）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 6, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
        [[Siapa]#sub[subj]], [mem-bunuh], [perampok], [itu?], [], [],
        [who], [av-kill], [robber], [that], [], [],
      )
      ‘谁杀了那个强盗？’
    ],
    [b.], [
      #grid(columns: 5, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
        [Orang itu], [membunuh], [[siapa]#sub[obj]?], [], [],
        [person that], [av-kill], [who], [], [],
      )
      ‘那个人杀了谁？’
    ],
    [c.], [\*Siapa orang itu membunuh?],
  )
]

上述分裂策略的变异揭示了 subj-only 制约对 focus-c 提取的影响，以及某些语言中该制约的变化。具有强健语法语态的菲律宾/印度尼西亚型语言不能在 av（单）小句中前置 obj 疑问词 NP（Arka 2003a: 27, Kroeger 1993: 50, 208）。上面（62c）的不合语法相对于可接受的原位疑问句（62b）即为例证。为了使 obj 疑问词 NP 前置可接受，语态交替是强制性的，因为它将受事映射到 subj，并允许（59）中所见类型的分裂。

然而，在语法语态正在衰退或已经消失的语言中（如 av 动词形态的侵蚀所常见），对 subj-only 制约的严格遵守可能会放松。这种放松可能允许 obj 疑问词 NP 的前置。然而，这只能在以下条件下发生：前置的 obj 疑问词 NP 需要在双小句结构内关系化。这种现象在萨萨克语中很明显，如（61）所示。值得注意的是，当 obj 疑问词前置时，关系化标记 saq 不能省略。

应当注意，即使南岛语动词语态完全丧失，句法语态也并不总是同时丧失。弗洛勒斯西部和中部的语言，如高度孤立型的 Manggarai 语和龙牙语，表现出没有动语态形态的句法被动或经历者语态（详见 Arka & Kosmas 2005）。这些语言的典型小句语序是 SVO，前置疑问词 NP 也利用通过关系化的分裂，如下面（63a）中 Manggarai 语所示。在此例中，前置疑问词 NP 是施事 subj。尽管没有 av 动词形态，句法结构遵循施事语态（av）模式。相反，当前置疑问词 NP 承担经历者角色时，如（63b）所示，结构发生改变，成为经历者语态（uv）。这里，"actor" 以属格形式表达，这是南岛语中 uv 语态施事实现的典型特征。注意（63a）中的动词形式与（63b）相同。然而，为表明它们属于不同语态构式，它们被赋予不同的语态标注（av/uv）。

#ex(63)[
  #set text(size: 9.0pt)
  Kempo Manggarai 语（CEMP，印度尼西亚）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 4, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
        [#text("[Cai]")#sub[pred/focus-c]], [ata], [tengo], [#text("[hau]")#sub[subj]?],
        [who], [rel], [av.hit], [you],
      )
      ‘谁打了你？’（字面：‘谁是正在打你的人？’）（Semiun 1993: 63）
    ],
    [b.], [
      #grid(columns: 4, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
        [#text("[Cai]")#sub[pred/focus-c]], [ata], [tengo], [#text("[gau]")#sub[2gen]?],
        [who], [rel], [uv.hit], [2gen],
      )
      ‘你打了谁？’（Semiun 1993: 64）
    ],
  )
]

以上讨论表明，南岛语中不同的形态—句法系统如何在带关系化的双小句结构中结构相连。与菲律宾/印度尼西亚型语言不同，在像弗洛勒斯岛 Manggarai 语这样语态形态丧失的语言中，观察到提取约束的放松。在后者中，非主语论元的前置可能无需语态交替。

迄今为止讨论的前置疑问词 NP 中的强制关系化，将我们引向 focus-c、关系化、语态和名词化之间的重要相互联系。这种相互联系很明显，因为用于前置 focus-c 的南岛语关系从句在结构上透明地是名词性的。典型地且在形式上，关系化标记是名词性短语标记，因此该标记是多功能的。例如，在他加禄语中，关系化标记是普通 NP 的名词标记（见（23）），但也是内容疑问句中其 subj 处于 focus-c 时的动词标记（见（64））。同样，陈述句中的标记 focus-c——如古爪哇语（Old Javanese）（65）等印度尼西亚型语言所见——也使用通过关系化的相同名词化策略。古爪哇语（65）中的同一形式 ikang 也用作定指限定词。他加禄语中由 ang 标示的 NP 也获得定指解读。基于这些功能对应关系，我们主张他加禄语 ang、古爪哇语 ikang 和印度尼西亚语代词关系化标记 yang 明显是同源词（Kähler 1974: 266–267; Blust 2015: 465; Kaufman 2018: 228–229）。

#ex(64)[
  #set text(size: 9.0pt)
  他加禄语（Kaufman 2018: 219）
  #grid(columns: 2, column-gutter: 0.5em, row-gutter: 0.1em, align: center,
    [#text("[Sino]")#sub[pred]], [#text("[ang d⟨um⟩ating]")#sub[subj]?],
    [who], [nom 〈av〉arrive],
  )
  ‘谁到了？’（字面：‘来的那个人是谁？’）
]

#ex(65)[
  #set text(size: 9.0pt)
  古爪哇语（WMP，印度尼西亚）（Erawati 2014: 150）
  #grid(columns: 3, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
    [Ikang], [naga Taksaka], [#text("[ikang s-um-ahut wwang atuha-nira].")],
    [def], [dragon Taksaka], [rel 〈av〉bite person old-3sg.poss],
  )
  ‘Taksaka 龙是咬了他双亲的那一位。’
]

涉及前置 focus-c 的相同名词化模式在菲律宾型语言中也可以观察到，如表 1 所示。这些语言也使用通过关系化的相同名词化策略。关键在于，有两个形态句法属性值得注意。第一，只有 subj 可以作为 focus-c 前置。因此，当及物受事处于 focus-c 时，必须使用 pv，如表 1 所示。第二，pv 动词的施事论元以属格表达，这是名词结构中领属者的实现方式。


#tableblock(1, [菲律宾型语言中 subj 的对比焦点（focus-c）（Kaufman 2018: 220）], [
  #set text(size: 8.2pt)
  #table(
    columns: (auto, auto, auto, auto, auto, auto),
    column-gutter: 0.7em,
    align: left,
    stroke: (x, y) => if y == 9 { (top: 0.5pt + luma(100)) } else { none },
    [*语言*], [*主语*], [*名词标记*], [*动词*], [*属格/施事*], [*受事/孩子*],
    [Tagalog], [manga], [aŋ], [kinaːʔin], [naŋ], [baːtaʔ],
    [Bikolano], [manga], [aŋ], [kinakan], [kan], [aːkiʔ],
    [Cebuano], [manga], [aŋ], [ginkaːʔun], [han], [bataʔ],
    [Hiligaynon], [pahuʔ], [aŋ], [kinaʔun], [saŋ], [baːta],
    [Tausug], [mampallam], [in], [kyaʔun], [sin], [bataʔ],
    [Ilokano], [manga], [ti], [kinnan], [dyay], [ubiŋ],
    [Ibanag], [manga], [ik], [kinan], [na], [abbiŋ],
    [Pangasinan], [manga], [su], [kina], [=y], [ugaw],
    [Kapampangan], [manga], [iŋ], [peːŋa=na], [niŋ], [anak],
    table.cell(colspan: 6, align: center)[#text(size: 8.0pt)[[mango]#sub[focus-c]   [NOM eat.pv.pfv GEN child]#sub[subj]]],
    table.cell(colspan: 6, align: center)[#text(size: 8.0pt)[‘孩子吃掉的是那个芒果。’]],
    table.cell(colspan: 6, align: center)[#text(size: 8.0pt)[（字面：‘那个芒果是孩子吃掉的那一个。’）]],
  )
])

展示前置 focus-c 中属格施事的关系化模式也见于弗洛勒斯西部语言，如 Manggarai 语（Semiun 1993）。回顾 Manggarai 语高度孤立，但它有一套可用于前置 focus-c 疑问句的属格附着词。注意下面（66）中的疑问词 cai 与及物受事相关；对施事 subj 提问不需要属格附着词（比较上面坎贝拉语例子（21）与下面（67a））。

#ex(66)[
  #set text(size: 9.0pt)
  Kempo Manggarai 语（Semiun 1993）
  #grid(columns: 5, column-gutter: 0.42em, row-gutter: 0.1em, align: center,
    [Cai], [(ata)], [tengo], [gau?], [],
    [who], [rel], [hit], [2SG.gen], [],
  )
  ‘你打了谁？’（字面：‘谁是你的打？’）
]

在索引型南岛语中，focus-c 的资源也可能寄生于名词化/关系化编码，从而焦点论元最终被前置到句首。例如，坎贝拉语（67a）是一个具有等式结构的内容疑问句（focus-c）：动词附加主语关系化标记 ma-，动词出现在名词性（无中心语）关系从句结构内。名词冠词 na 将该结构标示为 NP。（67b）中观察到相同的模式，其中受事论元是 focus-c。像 Manggarai 语和菲律宾型语言一样，坎贝拉语（67b）中的施事也表现为属格，这与 NP 领属者所用的格相同。

#ex(67)[
  #set text(size: 9.0pt)
  坎贝拉语（Klamer 1998: 132, 318）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 8, column-gutter: 0.35em, row-gutter: 0.1em, align: center,
        [Ngga], [[na ma-palewa-kai]], [hi], [mài], [lai], [nai?], [], [],
        [who], [art relS-send-2pl.acc], [cnj], [come], [loc], [dem], [], [],
      )
      ‘谁是在派你来这里的人？’
    ],
    [b.], [
      #grid(columns: 2, column-gutter: 0.38em, row-gutter: 0.1em, align: center,
        [#text("[Da kalembi-da]")#sub[k]], [#text("[na pa-pa.marihak-na")#sub[j] nyuna#sub[j]#sub[subj]#sub[k]],
        [art shirt-3pl.poss], [art relO-caus.be.dirty-3sg he],
      )
      ‘他们的衬衫#sub[k] 是被他#sub[j] 弄脏的（那些）。’
    ],
  )
]

在苏拉威西语言中，如望加锡语，其无标记结构是谓语居首（如菲律宾型语言），focus-c 形成也需要前置（Jukes 2006: 341–345）。然而，虽然关系化通过定指附着词 =a 使用名词化策略，如（68a），但 focus-c 形成不需要名词化，如（68b–c）。望加锡语表现出系统性的代词索引，但仍然显示南岛语语态系统。因此，当施事 subj 处于 focus-c 时，它需要动词上的同部位鼻音替换 av 前缀（aN- 实现为 am-），如（68d）。关键在于，（68b–d）中带前置 focus-c NP 的句子是单小句的。

#ex(68)[
  #set text(size: 9.0pt)
  望加锡语（WMP，印度尼西亚）（Jukes 2006: 238, 343, 353）
  #grid(columns: (2.0em, 1fr), column-gutter: 0.4em, align: (left + top, left + top),
    [a.], [
      #grid(columns: 2, column-gutter: 0.42em, row-gutter: 0.1em, align: center,
        [#text("[tau [na=buno=a sorodadu]rc]np")], [],
        [person 3=kill=def soldier], [],
      )
      ‘被士兵杀死的人’
    ],
    [b.], [
      #grid(columns: 4, column-gutter: 0.42em, row-gutter: 0.1em, align: center,
        [Miong=a], [na=buno], [kongkong=a.], [],
        [cat=def], [3=kill], [dog=def], [],
      )
      ‘那只狗杀了那只猫（而不是别的）。’/‘是那只猫被狗杀了。’
    ],
    [c.], [
      #grid(columns: 5, column-gutter: 0.42em, row-gutter: 0.1em, align: center,
        [Inai], [na#sub[i]=ba’ji], [[i Ali]#sub[i]?], [], [],
        [who], [3=hit], [pn Ali], [], [],
      )
      ‘Ali 打了谁？’
    ],
    [d.], [
      #grid(columns: 5, column-gutter: 0.42em, row-gutter: 0.1em, align: center,
        [Inai], [am-ba’ji=i], [i Udin?], [], [],
        [who], [av-hit=3], [pn Udin], [], [],
      )
      ‘谁打了 Udin？’
    ],
  )
]

#subsec[在 LFG 中表征信息结构]

LFG 完全有能力捕捉此处讨论的前置 focus-c 的语言特定变异。有两种分析：较早的整合 f-结构分析（Bresnan & Mchombo 1987, King 1995 等）和较新的独立 i-结构分析（Butt & King 1996, Dalrymple & Nikolaeva 2011 等）。在第一种分析中，dfs 是 f-结构的一部分，并且由于扩展连贯条件（Zaenen 1980）或其回指关系，与 f-结构中的论元 gfs 共享其值（全部或部分）。这种分析对于不要求名词化的 focus-c 情况很直接，如望加锡语（68b–d）的例子。这里，句子是单小句的，前置论元在功能上不是中心语 pred。为使分析成立，句首 XP 被识别为 focus-c，并由下面（69a）所示的短语结构规则许可：

#ex(69)[
  #set text(size: 9.0pt)
  a. #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.6em, align: horizon,
    [CP], [⟶], [XP], [C′], [],
    [], [], [(↑focus-c)=↓ #linebreak()  (↑focus-c)=(↑gf)], [], [],
  )
  #v(0.2em)
  b. 望加锡语语态标记：\
  #grid(columns: (auto, 1fr), column-gutter: 0.6em, row-gutter: 0.1em,
    [i)], [av, aN-: (↑focus-c) = (↑subj)#sub[σ] = (↑σ 1:agent)],
    [ii)], [pv, CliticA=: (↑focus-c) = (↑obj)#sub[σ] = (↑σ 2:patient)],
  )
]

（69a）中的两行标注强加 focus-c 与任何 gf（包括附加语）之间的共享。然而，（69b）中还给出了其他独立的语言特定语态选择约束，以调节望加锡语中核心论元如何被选择为 subj/obj，特别是当该核心论元也被赋予 focus-c 时。因此，根据（69b.ii）给出的规则，例子（68c）（参见下面（70）中的同一例子）将使 focus-c 被选择为 obj。f-结构在下面（71）中显示。我们将交叉指称施事前附着词的自由 NP 分析为提供施事具体信息的附加语。

#ex(70)[
  #set text(size: 9.0pt)
  望加锡语（Jukes 2006: 353）
  #grid(columns: 4, column-gutter: 0.45em, row-gutter: 0.1em, align: center,
    [inai#sub[j]], [na#sub[i]=ba’ji], [[i Ali]#sub[i]?], [],
    [who], [3=hit], [pn Ali], [],
  )
  ‘Ali 打了谁？’
]

#block(breakable: false)[
#ex(71)[
  #set text(size: 9.0pt)
  （70）句的 f-结构：#align(center)[
    #fst(
      ("focus-c", fst(("pred", "‘pro’"), ("index", "j"), ("pro-type", "wh"))),
      ("q", []),
      ("pred", [‘hit〈subj, obj〉’]),
      ("obj", []),
      ("subj", fst(
        ("pred", "‘pro’"),
        ("pro-type", "cl"),
        ("case", "erg"),
        ("index", [#fst(("pers", "3"), ("num", "sg"))#sub[i]]),
      )),
      ("adjunct", [{[pred ‘ali’  index i  n-type proper]}])
    )
  ]
]
]

刚刚为望加锡语概述的整合 f-结构分析，在应用于涉及双小句或关系从句名词化的前置 focus-c（如印度尼西亚语，见（58b），重录为下面（72））时面临一个问题。这是因为 focus-c 单位是谓语（参见 King 1997 讨论的俄语例子）。解决这个问题的一种方法是将 f-结构与 i-结构分开，以便只关注 pred 值而不关注其 gfs。#sym.wj;#footnote[带集合 df 值的独立 i-结构还允许焦点中有多个元素。这种分析需要在 PS 规则中使用不同的 df 标注。独立 i-结构分析还采用更精细的 i-结构概念（例如对内部单位作细粒度区分，如话题/焦点类型和背景/已知。见 King 1997、Dalrymple & Nikolaeva 2011、Butt 2014）。]#sym.wj;由于篇幅限制无法在本章完整讨论独立 i-结构分析，我们改为通过双层 predlink 分析，展示下面（72）中印度尼西亚语前置疑问词的整合 f-结构分析。这种分析通常用于带系词“be”的非动词谓语（Butt et al. 1999, Dalrymple et al. 2004）。（58）例子（在（72）中重复）的（简化）f-结构在（73）中显示，表明前置疑问词是 focus-c predlink。

#ex(72)[
  #set text(size: 9.0pt)
  印度尼西亚语
  #grid(columns: 5, column-gutter: 0.4em, row-gutter: 0.1em, align: center,
    [#text("[(Adalah) John]")#sub[pred/focus-c]], [yang], [membunuh], [perampok], [#text("[itu]")#sub[subj].],
    [be John], [rel], [av-kill], [robber], [that],
  )
  ‘是 John 杀了那个强盗。’
]

#ex(73)[
  #set text(size: 9.0pt)
  （72）句的 f-结构。#align(center)[
    #scale(90%, fst(
      ("pred", [‘be〈subj, predlink〉’]),
      ("subj", fst(
        ("pred", "‘pro’"),
        ("index", [#sub[i]]),
        ("adjunct", [#text("{") #fst(
          ("pivot", fst(("pred", "[1]‘pro’"), ("index", [#sub[i]]))),
          ("pred", [‘kill〈subj obj〉’]),
          ("subj", []),
          ("obj", "[pred ‘the robber’]"),
          ("cl-type", "rel")
        ) ⎫ ⎬ ⎭])
      )),
      ("predlink", fst(("pred", "‘john’"), ("index", [#sub[i]]))),
      ("focus-c", [])
    ))
  ]
]

在这种分析中，（72）中的 John 是（前置的）predlink 的一部分（Butt et al. 1999），由系词 adalah 引入。#sym.wj;#footnote[在 LFG 中，分析非动词谓语（例如名词性谓语）的方式不止一种，取决于语言特定属性：单层或双层分析。进一步讨论见 Andrews（1982）、Butt et al.（1999）和 Dalrymple et al.（2004）。]#sym.wj;在缺乏 adalah 时，分析指定 c-结构中存在一个未发音的系词。c-结构中的 focus-c 由前置 predlink 占据，因此 predlink 和 focus-c 共享相同值。这种联系由（73）中的曲线表示。注意主语是由 yang 标记的无中心语 RC。无中心语 RC 包含由代词关系化标记 yang 提供的 [pred ‘pro’]（标签 [1]）。#sym.wj;#footnote[[pred ‘pro’] 应在 yang 的词汇条目中可选地指定。它出现在无中心语 RC 中，但在有中心语 RC 中不需要，因为 RC 的中心名词提供 pred 值。]#sym.wj;它与 RC 的 subj/focus-c（即 pivot）以及前置补足语谓语 John（索引为 i）同指。

索引型和对称语态型语言中两种 focus-c 前置的差异，在 LFG 中由（71）和（73）中不同的 f-结构捕捉。索引型（如望加锡语）在（71）中的 f-结构显示单一功能小句 pred 中心语（即句法上单小句）。疑问词 inai“谁”充当疑问（q）算子，同时也被识别为 focus-c 和 obj（即共享相同值）。相比之下，（73）中印度尼西亚语分裂句的 f-结构代表对称语态型，显示双小句结构，其中母句 pred 是系词“be”，而嵌入关系从句的功能中心语是‘kill〈subj, obj〉’。其 subj 通过回指关系（由索引 i 表示）被识别为 focus-c。

总之，南岛语中 focus-c 前置的语法变异可以因 LFG 的模块化设计而直接捕捉。在这种设计中，语言信息的不同维度在分开的结构层中建模。我们已经表明，线性顺序的句法表征（c-结构）、关于语法功能的关系信息（gfs，或 f-结构）以及语境相关的话语功能（df）信息（i-结构）的分离，如何使 LFG 非常适合进行明确的语言学分析，以解释形态句法与语用接口中的复杂制约。

#sec[结语]

在本章中，我们回顾了南岛语中广泛的经验证实的形态句法属性。我们展示了 LFG 的并行对应架构如何用于在语法的不同层面捕捉南岛语的类型学多样性。其中一些特征对传统语法概念构成了描写和分析挑战。尽管有这些挑战，LFG 仍然是一个强健而灵活的框架，用于捕捉南岛语内部语法系统的动态及其间的变异。这使我们能够以整体而连贯的方式解释南岛语语态系统及相关语法特征。此外，LFG 在南岛语中的应用对于提升该框架作为类型学和理论讨论中全面描写与分析工具的潜力起着关键作用。因此，对南岛语的进一步记录有望揭示更丰富的数据集和语言多样性，这将为 LFG 的语法表征架构提供理想的试验场。

#sec[致谢]

我们感谢匿名审稿人细致而彻底的审阅，并感谢 Malcolm Ross、Mary Dalrymple 和 Larry Lovell 对修正早期草稿中的信息提出的宝贵反馈。我们深深感谢 Mary Dalrymple 帮助准备本章的 LaTeX 最终版本。

第一作者感谢以下资助的支持：NSF（BCS-0617198）、ARC（DP110100307）和 ELDP（IPF0011）。第二作者感谢澳大利亚政府研究培训计划（RTP）以及福光堂协会创始人王先生对其研究的支持。

#sec[缩略语]

除《莱比锡标注惯例》中的缩略语外，本章使用以下缩略语。

#grid(columns: (auto, auto, auto, auto), column-gutter: 1.6em, row-gutter: 0.25em, align: left,
  [2P], [第二位置], [AN], [南岛语],
  [av], [施事语态], [CEMP], [中东部马六甲-波利尼西亚语],
  [cn], [普通名词], [cnj], [连词],
  [cv], [传递语态], [df], [话语功能],
  [DOM], [差分宾语标记], [dv], [与格语态],
  [focus-c], [对比焦点], [gen], [属格],
  [gr], [语法关系], [in], [起始体],
  [iv], [工具语态], [lnk], [连接词],
  [lv], [方位语态], [mid], [中间语态],
  [nf], [非限定], [PMP], [原始马六甲-波利尼西亚语],
  [pn], [专有名词], [predfoc], [谓语焦点],
  [prep], [介词], [prt], [小品词],
  [pv], [受事语态], [RC], [关系从句],
  [real], [现实体], [redup], [重叠],
  [relO], [宾语关系化标记], [relS], [主语关系化标记],
  [svc], [连动结构], [uv], [经历者语态],
  [WMP], [西部马六甲-波利尼西亚语], [], [],
)

#refhead()

#refitem[Adelaar, Alexander. 1989. Malay influence on Malagasy: Linguistic and culture-historical implications. Oceanic Linguistics (Special issue on Western Austronesian Languages) 28(1). 1–46. DOI: 10.2307/3622973.]

#refitem[Aikhenvald, Alexandra Y. 2006. Serial verb constructions in typological perspective. In Alexandra Y. Aikhenvald & R. M. W. Dixon (eds.), Serial verb constructions, 1–62. Oxford: Oxford University Press.]

#refitem[Aldridge, Edith Catherine. 2004. Ergativity and word order in Austronesian languages. Ithaca: Cornell University. (Doctoral dissertation).]

#refitem[Andersen, Suree & T. David Andersen. 2005. Semantic analysis of the Moronene verbal prefix moN. In I Wayan Arka & Malcolm Ross (eds.), The many faces of Austronesian voice systems: Some new empirical studies, 243–278. Canberra: Pacific Linguistics. http://hdl.handle.net/1885/146273.]

#refitem[Andréasson, Maia. 2007. The architecture of i-structure. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’07 conference, 26–43. Stanford: CSLI Publications. http://csli-publications.stanford.edu/LFG/12/papers/lfg07andreasson.pdf.]

#refitem[Andrews, Avery D. 1982. The representation of case in Modern Icelandic. In Joan Bresnan (ed.), The mental representation of grammatical relations, 427–503. Cambridge, MA: The MIT Press.]

#refitem[Andrews, Avery D. 2023. Clause structure and configurationality. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 375–424. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185952.]

#refitem[Andrews, Avery D. & Christopher D. Manning. 1999. Complex predicates and information spreading in LFG. Stanford: CSLI Publications.]

#refitem[Arka, I Wayan. 2000. Control and argument structure: Explaining control into subject in Indonesian. Presented at the 4th International Symposium on Malay/ Indonesian Linguistics (ISMIL). Jakarta. http://hdl.handle.net/1885/41056.]

#refitem[Arka, I Wayan. 2003a. Balinese morphosyntax: A lexical-functional approach. Canberra: Pacific Linguistics. DOI: 10.15144/PL-547.]

#refitem[Arka, I Wayan. 2003b. Voice systems in the Austronesian languages of Nusantara: Typology, symmetricality and Undergoer orientation. Linguistik Indonesia 21(1). 113–139.]

#refitem[Arka, I Wayan. 2006. Voice in Mentawai: A note on its typological position in the Austronesian languages of Indonesia. Presented at the 16th Annual Meeting of the Southeast Asian Linguistics Society at Atma Jaya University, Jakarta, Indonesia.]

#refitem[Arka, I Wayan. 2011. On modality and finiteness in Indonesian: Complexities of =nya nominalisation. In Proceedings of the International Workshop on TAM and Evidentiality in Indonesian Languages, 73–89. Tokyo: Tokyo University of Foreign Studies.]

#refitem[Arka, I Wayan. 2014a. Double and backward control in Indonesian: An LFG analysis. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’14 conference, 26–46. Stanford: CSLI Publications. http://hdl.handle.net/1885/29065.]

#refitem[Arka, I Wayan. 2014b. Locatives and the argument-adjunct distinction in Balinese. Linguistic Discovery 12(2). 56–84.]

#refitem[Arka, I Wayan. 2016. Bahasa Rongga: Deskripsi, tipologi dan teori [Rongga: Description, typology and theory]. Jakarta: Penerbit Universitas Katolik Indonesia Atma Jaya.]

#refitem[Arka, I Wayan. 2017. The core-oblique distinction in some Austronesian languages of Indonesia and beyond. Linguistik Indonesia 35(2). 100–142. DOI: 10.26499/li.v35i2.66.]

#refitem[Arka, I Wayan. 2019. Grammatical relations in Balinese. In Alena Witzlack-Makarevich & Balthasar Bickel (eds.), Argument selectors: A new perspective on grammatical relations, 257–299. Amsterdam: John Benjamins. DOI: 10.1075/tsl.123.08ark.]

#refitem[Arka, I Wayan. 2021. Pivot selection and puzzling relativisation in Indonesian. In I Wayan Arka, Ash Asudeh & Tracy Holloway King (eds.), Modular design of grammar: Linguistics on the edge, 181–202. Oxford: Oxford University Press. DOI: 10.1093/oso/9780192844842.003.0012.]

#refitem[Arka, I Wayan, Avery D. Andrews, Mary Dalrymple, Meladel Mistica & Jane Simpson. 2009. A linguistic and computational morphosyntactic analysis for the applicative -i in Indonesian. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’09 conference, 85–105. Stanford: CSLI Publications. http://csli-publications.stanford.edu/LFG/14/papers/lfg09arkaetal.pdf.]

#refitem[Arka, I Wayan, Mary Dalrymple & Keira Mullan. Forthcoming. Grammatical number in Papuan languages. In Nick Evans & Sebastian Fedden (eds.), Oxford guide to the Papuan languages. Oxford: Oxford University Press.]

#refitem[Arka, I Wayan & Jaladu Kosmas. 2005. Passive without passive morphology? Evidence from Manggarai. In I Wayan Arka & Malcolm Ross (eds.), The many faces of Austronesian voice systems: Some new empirical studies, 87–117. Canberra: Pacific Linguistics. http://hdl.handle.net/1885/146273.]

#refitem[Arka, I Wayan & Christopher D. Manning. 2008. Voice and grammatical relations in Indonesian: A new perspective. In Peter K. Austin & Simon Musgrave (eds.), Voice and grammatical relations in Austronesian languages, 45–69. Stanford: CSLI Publications. http://hdl.handle.net/1885/26154.]

#refitem[Arka, I Wayan & I Nyoman Sedeng. 2018. Information structure in Sembiran Balinese. In Sonja Riesberg, Asako Shiohara & Atsuko Utsumi (eds.), Perspectives on information structure in Austronesian languages, 139–175. Berlin: Language Science Press. DOI: 10.5281/zenodo.1402543.]

#refitem[Arka, I Wayan & Jane Simpson. 2008. Objective voice and control into subject clauses in Balinese. In Peter Austin & Simon Musgrave (eds.), Voice and grammatical relations in Austronesian languages, 70–127. Stanford: CSLI Publications. http://hdl.handle.net/1885/26472.]

#refitem[Asikin-Garmager, Eli Scott. 2017. Sasak voice. Cedar Rapids: University of Iowa. (Doctoral dissertation). DOI: 10.17077/etd.dfu5gcvv.]

#refitem[Austin, Peter K. 2004. Clitics in Sasak, eastern Indonesia. Unpublished manuscript, SOAS. https://www.academia.edu/2993630.]

#refitem[Austin, Peter K. & Joan Bresnan. 1996. Non-configurationality in Australian aboriginal languages. Natural Language & Linguistic Theory 14(2). 215–268. DOI: 10.1007/bf00133684.]

#refitem[Bellwood, Peter. 2007. Prehistory of the Indo-Malaysian archipelago. Canberra: ANU E-Press. DOI: 10.22459/pima.03.2007. Revised version.]

#refitem[Belyaev, Oleg. 2023a. Grammatical functions in LFG. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 97–161. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185938.]

#refitem[Belyaev, Oleg. 2023b. Introduction to LFG. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 3–22. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185934.]

#refitem[Blust, Robert. 1999. Subgrouping, circularity and extinction: Some issues in Austronesian comparative linguistics. In Elizabeth Zeitoun & Paul Jen-kuei Li (eds.), Selected papers from the Eighth International Conference on Austronesian Linguistics (Volume 1), 31–94. Taipei: Academia Sinica.]

#refitem[Blust, Robert. 2013. The Austronesian languages. Revised. Canberra: Asia-Pacific Linguistics. http://hdl.handle.net/1885/10191.]

#refitem[Blust, Robert. 2015. Case-markers of Proto-Austronesian. Oceanic Linguistics 54(2). 436–491. DOI: 10.1353/ol.2015.0024.]

#refitem[Blust, Robert. 2019. The Austronesian homeland and dispersal. Annual Review of Linguistics 5(1). 417–434. DOI: 10.1146/annurev-linguistics-011718-012440.]

#refitem[Bögel, Tina, Miriam Butt, Ronald M. Kaplan, Tracy Holloway King & John T. III Maxwell. 2010. Second position and the prosody-syntax interface. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’10 conference, 106–126. Stanford: CSLI Publications. http://csli-publications.stanford.edu/LFG/15/papers/lfg10boegeletal.pdf.]

#refitem[Bowden, John. 2001. Taba: Description of a south Halmahera language. Canberra: Pacific Linguistics. DOI: 10.15144/PL-521.]

#refitem[Bresnan, Joan. 2001. Lexical-Functional Syntax. Oxford: Blackwell.]

#refitem[Bresnan, Joan, Ash Asudeh, Ida Toivonen & Stephen Wechsler. 2016. Lexical-Functional Syntax. 2nd edn. (Blackwell Textbooks in Linguistics 16). Malden, MA: Wiley-Blackwell.]

#refitem[Bresnan, Joan & Jonni M. Kanerva. 1989. Locative inversion in Chicheŵa: A case study of factorization in grammar. Linguistic Inquiry 20(1). 1–50.]

#refitem[Bresnan, Joan & Jonni M. Kanerva. 1992. The thematic hierarchy and locative inversion in UG: A reply to Paul Schachter’s comments. In Timothy Stowell & Eric Wehrli (eds.), Syntax and the lexicon, vol. 26 (Syntax and Semantics), 111–125. San Diego, CA: Academic Press.]

#refitem[Bresnan, Joan & Ronald M. Kaplan. 1982. Introduction: Grammars as mental representations of language. In Joan Bresnan (ed.), The mental representation of grammatical relations, xvii–lii. Cambridge, MA: The MIT Press.]

#refitem[Bresnan, Joan & Sam A. Mchombo. 1987. Topic, pronoun, and agreement in Chicheŵa. Language 63(4). 741–782. DOI: 10.2307/415717.]

#refitem[Brown, Lea. 2001. A grammar of Nias Selatan. Sydney: University of Sydney. (Doctoral dissertation). http://hdl.handle.net/2123/12669.]

#refitem[Bugenhagen, Robert D. 1995. A grammar of Mangap-Mbula: An Austronesian language of Papua New Guinea. Canberra: Australian National University. (Doctoral dissertation). DOI: 10.15144/PL-C101.]

#refitem[Butt, Miriam. 2014. Questions and information structure in Urdu/Hindi. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’14 conference, 158–178. Stanford: CSLI Publications. http://csli-publications.stanford.edu/LFG/19/papers/lfg14butt.pdf.]

#refitem[Butt, Miriam & Tracy Holloway King. 1991. Semantic case in Urdu. In Lise M. Dobrin, Lynn Nichols & Rosa M. Rodriguez (eds.), Papers from the 27th regional meeting of the Chicago Linguistic Society, 31–45.]

#refitem[Butt, Miriam & Tracy Holloway King. 1996. Structural topic and focus without movement. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’96 conference. Stanford: CSLI Publications. http://csli-publications.stanford.edu/LFG/LFG1-1996/lfg96butt.pdf.]

#refitem[Butt, Miriam & Tracy Holloway King. 2003. Case systems: Beyond structural distinctions. In Ellen Brandner & Heike Zinsmeister (eds.), New perspectives on case theory, 53–87. Stanford: CSLI Publications.]

#refitem[Butt, Miriam, Tracy Holloway King & John T. III Maxwell. 2003. Complex predication via restriction. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’03 conference, 92–104. Stanford: CSLI Publications. http://csli-publications.stanford.edu/LFG/8/pdfs/lfg03buttetal.pdf.]

#refitem[Butt, Miriam, Tracy Holloway King, María-Eugenia Niño & Frédérique Segond. 1999. A grammar writer’s cookbook. Stanford: CSLI Publications.]

#refitem[Chang, Anna Hsiou-chuan. 2006. A reference grammar of Paiwan. Canberra: Australian National University. (Doctoral dissertation). DOI: 10.25911/5d778712291bf.]

#refitem[Chang, Yung-Li. 1997. Voice, case, and agreement in Seediq and Kavalan. Hsinchu: National Tsing Hua University. (Doctoral dissertation).]

#refitem[Chang, Yung-Li. 2000. 噶瑪蘭語參考語法[A reference grammar of Kavalan] (Formosan Language Series). Taipei: 遠流[Yuanliu].]

#refitem[Chao, Yuen-Ren. 1968. A grammar of spoken Chinese. Berkeley/Los Angeles: University of California Press.]

#refitem[Comrie, Bernard. 1978. Ergativity. In Winfred P. Lehmann (ed.), Syntactic typology: Studies in the phenomenology of language, 329–394. Austin: University of Texas Press.]

#refitem[Comrie, Bernard. 1989. Language universals and linguistic typology: Syntax and morphology. 2nd edn. Chicago: University of Chicago Press.]

#refitem[Croft, William. 2003. Typology. In Mark Aronoff & Janie Rees-Miller (eds.), The handbook of linguistics, 337–368. Malden, MA: Blackwell.]

#refitem[Crowley, Terry. 2002. Serial verbs in Oceanic: A descriptive typology. Oxford: Oxford University Press.]

#refitem[Crowley, Terry. n.d. Grammatical sketch of Enggano. Unpublished manuscript. https://enggano.ling-phil.ox.ac.uk/static/Crowley/Crowley_Grammatical_Sketch_of_Enggano_transcribed.pdf.]

#refitem[Dalrymple, Mary. 2001. Lexical Functional Grammar (Syntax and Semantics 34). New York: Academic Press. DOI: 10.1163/9781849500104.]

#refitem[Dalrymple, Mary, Helge Dyvik & Tracy Holloway King. 2004. Copular complements: Closed or open? In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’04 conference, 188–198. Stanford: CSLI Publications. http://csli-publications.stanford.edu/LFG/9/pdfs/lfg04ddk.pdf.]

#refitem[Dalrymple, Mary, John J. Lowe & Louise Mycock. 2019. The Oxford reference guide to Lexical Functional Grammar. Oxford: Oxford University Press. DOI: 10.1093/oso/9780198733300.001.0001.]

#refitem[Dalrymple, Mary & Irina Nikolaeva. 2011. Objects and information structure (Cambridge Studies in Linguistics). Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511993473.]

#refitem[Davies, William D. 2010. A grammar of Madurese. Berlin: Mouton de Gruyter. DOI: 10.1515/9783110224443.]

#refitem[Davies, William D. & Eri Kurniawan. 2013. Movement and locality in Sundanese wh-questions. Syntax 16(2). 111–147. DOI: 10.1111/j.1467-9612.2012.00174.x.]

#refitem[Davis, Karen. 2003. A grammar of the Hoava language, Western Solomons. Canberra: Pacific Linguistics. DOI: 10.15144/PL-535.]

#refitem[De Guzman, Videa P. 1988. Ergative analysis for Philippine languages: An analysis. In Richard McGinn (ed.), Studies in Austronesian linguistics, 323–345. Athens, OH: Ohio University Center for International Studies.]

#refitem[Dixon, R. M. W. 1972. The Dyirbal language of North Queensland. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9781139084987.]

#refitem[Dixon, R. M. W. 1979. Ergativity. Language 55(1). 59–138. DOI: 10.2307/412519.]

#refitem[Dixon, R. M. W. 1994. Ergativity. Cambridge/New York: Cambridge University Press. DOI: 10.1017/cbo9780511611896.]

#refitem[Dixon, R. M. W. 2006. Serial verb constructions: Conspectus and coda. In Alexandra Y. Aikhenvald & R. M. W. Dixon (eds.), Serial verb constructions: A cross-linguistic typology, 338–350. Oxford: Oxford University Press.]

#refitem[Donohue, Mark. 2002. Voice in Tukang Besi and the Austronesian focus system. In Fay Wouk & Malcolm Ross (eds.), The history and typology of western Austronesian voice systems, 81–99. Canberra: Pacific Linguistics. DOI: 10.15144/PL-518.81.]

#refitem[Donohue, Mark. 2008. Pronouns, clitics, orders, and grammaticalization in Tukang Besi. Studies in Philippine Languages and Cultures 17. 1–12.]

#refitem[Durie, Mark. 1987. Grammatical relations in Acehnese. Studies in Language 11(2). 365–399. DOI: 10.1075/sl.11.2.05dur.]

#refitem[Durie, Mark. 1997. Grammatical structures in verb serialisation. In Alex Alsina, Joan Bresnan & Peter Sells (eds.), Complex predicates. Stanford: CSLI Publications.]

#refitem[Enç, Mürvet. 1991. The semantics of specificity. Linguistic Inquiry 22(1). 1–25.]

#refitem[Erawati, Ratna. 2014. Valensi dalam bahasa Jawa Kuna: Suatu kajian morfosintaksis [Valence in Old Javanese: A study of morphosyntax]. Denpasar: Universitas Udayana. (Doctoral dissertation).]

#refitem[Erlewine, Michael Yoshitaka. 2018. Extraction and licensing in Toba Batak. Language 94(3). 662–697. DOI: 10.1353/lan.2018.0039.]

#refitem[Falk, Yehuda N. 2000. Pivots and the theory of grammatical functions. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’00 conference, 122–138. Stanford: CSLI Publications. http://csli-publications.stanford.edu/LFG/LFG5-2000/pdfs/lfg00falk.pdf.]

#refitem[Falk, Yehuda N. 2006. Subjects and universal grammar: An explanatory theory. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511486265.]

#refitem[Falk, Yehuda N. 2007. Constituent structure and gfs in the Hebrew nominal phrase. In Annie Zaenen, Jane Simpson, Tracy Holloway King, Jane Grimshaw, Joan Maling & Chris Manning (eds.), Architectures, rules, and preferences: Variations on themes by Joan W. Bresnan, 103–126. Stanford: CSLI Publications.]

#refitem[Findlay, Jamie Y., Roxanne Taylor & Anna Kibort. 2023. Argument structure and mapping theory. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 699–778. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185966.]

#refitem[Foley, William A. 1998. Symmetrical voice systems and precategoriality in Philippine languages. Paper presented at the LFG ’98 Conference, University of Queensland. Brisbane, Australia.]

#refitem[Foley, William A. & Robert Van Valin Jr. 1984. Functional syntax and universal grammar. Cambridge, UK: Cambridge University Press.]

#refitem[François, Alexandre. 2006. Serial verb constructions in Mwotlap. In Alexandra Y. Aikhenvald & R. M. W. Dixon (eds.), Serial verb constructions, 223–238. Oxford: Oxford University Press.]

#refitem[Georgopoulos, Carol. 1991. Syntactic variables: Resumptive pronouns and A′ binding in Palauan. Dordrecht: Kluwer Academic Publishers.]

#refitem[Givón, Talmy. 2001. Syntax: An introduction, vol. I. Amsterdam & Philadelphia: John Benjamins.]

#refitem[Halpern, Aaron. 1995. On the placement and morphology of clitics. Stanford: CSLI Publications.]

#refitem[Halpern, Aaron & Arnold M. Zwicky (eds.). 1996. Approaching second: Second position clitics and related phenomena. Stanford: CSLI Publications.]

#refitem[Hanafi, Nurachman. 1997. A typological study of Sundanese. Melbourne: La Trobe University. (Doctoral dissertation).]

#refitem[Haspelmath, Martin. 2007. Ditransitive alignment splits and inverse alignment. Functions of Language 14(1). 79–102. DOI: 10.1075/fol.14.1.06has.]

#refitem[Haspelmath, Martin. 2016. The serial verb construction: Comparative concept and cross-linguistic generalizations. Language and Linguistics 17(3). 291–319. DOI: 10.1177/2397002215626895.]

#refitem[Hawkins, John A. 2004. Efficiency and complexity in grammars. New York: Oxford University Press. DOI: 10.1093/acprof:oso/9780199252695.001.0001.]

#refitem[Heath, Jeffrey. 1975. Some functional relationships in grammar. Language 51(1). 89–104. DOI: 10.2307/413151.]

#refitem[Hemmings, Charlotte. 2021. Subjects in Austronesian: Evidence from Kelabit. In I Wayan Arka, Ash Asudeh & Tracy Holloway King (eds.), Modular design of grammar: Linguistics on the edge, 160–180. Oxford: Oxford University Press. DOI: 10.1093/oso/9780192844842.003.0011.]

#refitem[Hemmings, Charlotte. In preparation. Verbs in contemporary Enggano. In Mary Dalrymple, I Wayan Arka & Charlotte Hemmings (eds.), Enggano: Historical and contemporary perspectives. https://enggano.ling-phil.ox.ac.uk/static/papers.html.]

#refitem[Hill, Deborah. 2002. Longgu. In John Lynch, Malcolm Ross & Terry Crowley (eds.), The Oceanic languages, 538–561. Richmond, Surrey: Curzon Press.]

#refitem[Himmelmann, Nikolaus P. 2005. The Austronesian languages of Asia and Madagascar: Typological characteristics. In Alexander Adelaar & Nikolaus P. Himmelmann (eds.), The Austronesian languages of Asia and Madagascar, 110–181. New York: Routledge.]

#refitem[Hopper, Paul J. & Sandra A. Thompson. 1980. Transitivity in grammar and discourse. Language 56(2). 251–299. DOI: 10.2307/413757.]

#refitem[Hsin, Aili. 1996. Noun phrase structure and focus marking in Kavalan. Tsing Hua Journal of Chinese Studies (New Series) 26(3). 323–364.]

#refitem[Hyslop, Catriona. 2001. The Lolovoli dialect of the North-East Ambae language, Vanuatu. Canberra: Australian National University. (Doctoral dissertation). DOI: 10.15144/PL-515.]

#refitem[Indrawati, Ni Luh Ketut Mas. 2014. The typological perspective of the Balinese serial verb constructions. In I Wayan Arka & Ni Luh Ketut Mas Indrawati (eds.), Argument realisations and related constructions in Austronesian languages: Papers from 12-ICAL, vol. 2, 353–368. Canberra: Asia-Pacific Linguistics. http://hdl.handle.net/1885/12059.]

#refitem[Jespersen, Otto. 1924. The philosophy of grammar. London: Allen & Unwin. DOI: 10.4324/9780203716045.]

#refitem[Jukes, Anthony. 2006. Makassarese (basa Mangkasara’): A description of an Austronesian language of South Sulawesi. Melbourne: University of Melbourne. (Doctoral dissertation). https://www.oxis.org/theses/jukes-2006.pdf.]

#refitem[Kähler, Hans. 1974. Relative clause formation in some Austronesian languages. Oceanic Linguistics 13(1/2). 257–277. DOI: 10.2307/3622746.]

#refitem[Kaplan, Ronald M. & Jürgen Wedekind. 1993. Restriction and correspondence-based translation. In Proceedings of the 6th conference of the European chapter of the ACL (EACL 1993), 193–202. Association for Computational Linguistics. DOI: 10.3115/976744.976768.]

#refitem[Katagiri, Masumi. 2005. Voice, ergativity and transitivity in Tagalog and other Philippine languages: A typological perspective. In I Wayan Arka & Malcolm Ross (eds.), The many faces of Austronesian voice systems: Some new empirical studies. Canberra: Pacific Linguistics. http://hdl.handle.net/1885/146273.]

#refitem[Kaufman, Daniel. 2018. Austronesian predication and the emergence of biclausal clefts in Indonesian languages. In Sonja Riesberg, Asako Shiohara & Atsuko Utsumi (eds.), Perspectives on information structure in Austronesian languages, 207–246. Berlin: Language Science Press. DOI: 10.5281/zenodo.1402547.]

#refitem[King, Tracy Holloway. 1995. Configuring topic and focus in Russian. Stanford: CSLI Publications.]

#refitem[King, Tracy Holloway. 1997. Focus domains and information structure. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’97 conference, 2–13. Stanford: CSLI Publications. http://csli-publications.stanford.edu/LFG/LFG2-1997/lfg97king.pdf.]

#refitem[King, Tracy Holloway. 2005. Cliticizing LFG. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’05 conference. Stanford: CSLI Publications. http://csli-publications.stanford.edu/LFG/10/pdfs/lfg05king.pdf.]

#refitem[Klamer, Marian. 1996. Kambera has no passive. In Marian Klamer (ed.), Voice in Austronesian, vol. 39 (NUSA-linguistic Studies of Indonesian and Other Languages in Indonesia), 12–30. Jakarta: Universitas Atma Jaya.]

#refitem[Klamer, Marian. 1998. A grammar of Kambera (Mouton Grammar Library). Berlin: Mouton de Gruyter. DOI: 10.1515/9783110805536.]

#refitem[Krifka, Manfred. 2008. Basic notions of information structure. Acta Linguistica Hungarica 55(3–4). 243–276. DOI: 10.1556/aling.55.2008.3-4.2.]

#refitem[Kroeger, Paul R. 1993. Phrase structure and grammatical relations in Tagalog. Stanford: CSLI Publications.]

#refitem[Kroeger, Paul R. 2023. The non-Malayic languages of Borneo. In Alexander Adelaar & Antoinette Schapper (eds.), The Oxford guide to the Malayo-Polynesian languages of Southeast Asia. Oxford: Oxford University Press.]

#refitem[Lenggang, Zainuddin H. R., Be Kim Hoa Nio, Mohd. Ansyar Zainil & Syofyan Adam. 1978. Bahasa mentawai. Jakarta: Pusat Pembinaan dan Pengembangan Bahasa Departemen Pendidikan dan Kebudayaan.]

#refitem[Li, Paul Jen-kuei & Shigeru Tsuchida. 2001. Pazih dictionary (Language and Linguistics Monograph Series A2). Taipei: Academia Sinica.]

#refitem[Li, Paul Jen-kuei & Shigeru Tsuchida. 2002. Pazih texts and songs. Taipei: Academia Sinica.]

#refitem[Liu, (Adlay) Kun-Long. 2017. Syntactic interactions with information structure in Squliq Atayal. Canberra: Australian National University. (Doctoral dissertation). DOI: 10.25911/5d7632016f800.]

#refitem[Lynch, John, Malcolm Ross & Terry Crowley (eds.). 2002. The Oceanic languages. Richmond, Surrey: Curzon Press.]

#refitem[Manning, Christopher D. 1994. Ergativity: Argument structure and grammatical relations. Stanford: Stanford University. (Doctoral dissertation). https://nlp.stanford.edu/~manning/dissertations/Manning-Christopher-ergativity-1994.pdf.]

#refitem[Natarina, Ari. 2018. Complementation in Balinese: Typological, syntactic and cognitive perspectives. Cedar Rapids: University of Iowa. (Doctoral dissertation). DOI: 10.17077/etd.1h90npxe.]

#refitem[Norwood, Clodagh Margaret. 2002. Voice and valency in Karo Batak. Melbourne: La Trobe University. (Doctoral dissertation).]

#refitem[O’Connor, Robert. 2002. Clitics and phrasal affixation in constructive morphology. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’02 conference, 315–332. Stanford: CSLI Publications. http://csli-publications.stanford.edu/LFG/7/pdfs/lfg02oconnor.pdf.]

#refitem[Palmer, Bill. 1999. A grammar of the Kokota language, Santa Isabel, Solomon Islands. Sydney: University of Sydney. (Doctoral dissertation). https://www.smg.surrey.ac.uk/media/1128/prel.pdf.]

#refitem[Pawley, Andrew. 2002. The Austronesian dispersal: Languages, technologies, people. In Peter Bellwood & Colin Renfrew (eds.), Examining the farming/language dispersal hypothesis, 251–273. Cambridge, UK: McDonald Institute for Archaeological Research.]

#refitem[Pawley, Andrew & Medina Pawley. 1998. Canoes and seafaring. In Malcolm Ross, Andrew Pawley & Meredith Osmond (eds.), The lexicon of Proto Oceanic: The culture and environment of ancestral Oceanic society society (Volume 1: Material Culture), 173–209. Canberra: Pacific Linguistics. DOI: 10.15144/PL-C152.173.]

#refitem[Rákosi, György. 2023. Anaphora. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 165–192. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185940.]

#refitem[Riesberg, Sonja. 2014. Symmetrical voice and linking in Western Austronesian. Berlin: Mouton de Gruyter.]

#refitem[Riesberg, Sonja, Kurt Malcher & Nikolaus P. Himmelmann. 2019. How universal is agent-first? Evidence from symmetrical voice languages. Language 95(3). 523–561. DOI: 10.1353/lan.2019.0055.]

#refitem[Riesberg, Sonja, Asako Shiohara & Atsuko Utsumi (eds.). 2018. Perspectives on information structure in Austronesian languages (Studies in Diversity Linguistics). Berlin: Language Science Press. DOI: 10.5281/zenodo.1402571.]

#refitem[Sadler, Louisa. 2023. LFG and Semitic languages. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 1651–1702. Berlin: Language Science Press. DOI: 10.5281/zenodo.10186020.]

#refitem[Sag, Ivan A. & Carl Pollard. 1991. An integrated theory of complement control. Language 67. 63–113. DOI: 10.2307/415539.]

#refitem[Sawaki, Yusuf. 2016. A grammar of Wooi: An Austronesian language of Yapen Island, Western New Guinea. Canberra: Australian National University. (Doctoral dissertation). DOI: 10.25911/5d6c3fd1c9f50.]

#refitem[Schachter, Paul. 1977. Reference-related and role-related properties of subjects. In Peter Cole & Jerrold M. Sadock (eds.), Grammatical relations (Syntax and Semantics 8), 279–306. New York: Academic Press.]

#refitem[Sells, Peter. 2023. LFG and Minimalism. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 1919–1965. Berlin: Language Science Press. DOI: 10.5281/zenodo.10186044.]

#refitem[Semiun, Agustinus. 1993. The basic grammar of Manggarai: Kempo subdialect. Melbourne: La Trobe University. (MA thesis).]

#refitem[Shen, Chia-chi. 2005. Reflexives and reciprocals in Kavalan. Taipei: National Taiwan University. (MA thesis). DOI: 10.6342/NTU.2005.00362.]

#refitem[Shiohara, Asako & I Wayan Arka. 2023. Balinese, Sasak, and Sumbawa. In Alexander Adelaar & Antoinette Schapper (eds.), Oxford guide to the Malayo-Polynesian languages of south east Asia. Oxford: Oxford University Press.]

#refitem[Skoglund, Pontus, Cosimo Posth, Kendra Sirak, Matthew Spriggs, Frederique Valentin, Stuart Bedford, Geoffrey R. Clark, et al. 2016. Genomic insights into the peopling of the Southwest Pacific. Nature 538(7626). 510–513. DOI: 10.1038/nature19844.]

#refitem[Taylor, John. 2003. Linguistic categorization. 3rd edn. Oxford: Oxford University Press.]

#refitem[Teng, Stacy Fang-Ching. 2005. Grammatical relations in Puyuma. In I Wayan Arka & Malcolm Ross (eds.), The many faces of Austronesian voice systems: Some new empirical studies, 1st edn., 137–152. Canberra: Pacific Linguistics. http://ir.sinica.edu.tw/handle/201000000A/57193.]

#refitem[Teng, Stacy Fang-Ching. 2008. A reference grammar of Puyuma. Canberra: Pacific Linguistics. http://ir.sinica.edu.tw/handle/201000000A/57143.]

#refitem[Utsumi, Atsuko. 2013. Talaud verbs: Paradigm of basic verbs. Tokyo University Linguistic Papers 33. 319–361.]

#refitem[Van Valin, Robert, Jr. & Randy J. LaPolla. 1997. Syntax: Structure, meaning, and function. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9781139166799.]

#refitem[Vincent, Nigel. 2023. Raising and control. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 603–647. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185962.]

#refitem[von Heusinger, Klaus. 2002. Specificity and definiteness in sentence and discourse structure. Journal of Semantics 19. 245–274. DOI: 10.1093/jos/19.3.245.]

#refitem[Wei, Ting-Chi. 2009. 阿美語疑問詞研究[Wh-interrogatives in Amis]. Language and Linguistics 10(2). 315–374.]

#refitem[Wouk, Fay. 2002. Voice in the languages of Nusa Tenggara Barat. In Fay Wouk & Malcolm Ross (eds.), The history and typology of western Austronesian voice systems, 285–309. Canberra: Pacific Linguistics. DOI: 10.15144/PL-518.285.]

#refitem[Wu, Jing-lan Joy. 2006. Verb classification, case marking, and grammatical relations in Amis. State University of New York at Buffalo. (Doctoral dissertation).]

#refitem[Yeh, Li-Chen. 2019. The mismatch between morphological symmetricality and syntactic ergativity in Pazeh. In Miriam Butt, Tracy Holloway King & Ida Toivonen (eds.), Proceedings of the LFG ’19 conference, 415–430. Stanford: CSLI Publications. http://csli-publications.stanford.edu/LFG/LFG-2019/lfg2019-yeh.pdf.]

#refitem[Yeh, Li-Chen. In preparation. Social-historical dynamics of contact and grammatical changes in Pazeh-Kaxabu. Australian National University. (Doctoral dissertation).]

#refitem[Zaenen, Annie. 1980. Extraction rules in Icelandic. Reprinted by Garland Press, New York, 1985. Harvard University. (Doctoral dissertation).]

#refitem[Zaenen, Annie. 1993. Unaccusativity in Dutch: Integrating syntax and lexical semantics. In James Pustejovsky (ed.), Semantics and the lexicon, 129–161. Dordrecht: Kluwer Academic Publishers. DOI: 10.1007/978-94-011-1972-6_9.]

#refitem[Zaenen, Annie. 2023. Information structure. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 823–853. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185972.]
