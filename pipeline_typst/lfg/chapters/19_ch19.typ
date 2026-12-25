#import "../template.typ": *

// 与 template.typ 中的 refitem 版式一致（兼容当前 Typst 对长度参数的要求）
#let refitem(body) = block(width: 100%, above: 0pt, below: 0.42em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.3em, justify: false, leading: 0.72em)
  #set text(size: 8.9pt)
  #body
]

// 局部辅助：带方括号/花括号的 AVM 矩阵、方框数字
#let lmat(..rows) = math.mat(delim: "[", ..rows.pos())
#let lset(..rows) = math.mat(delim: "{", ..rows.pos())
#let numbox(n) = box(stroke: 0.35pt + luma(55), inset: (x: 1.7pt, y: 0.25pt), text(size: 7.0pt, n))

#chap(19, [LFG 中的形态学])
#byline[阿什·阿苏德（Ash Asudeh）、丹尼尔·西迪奇（Daniel Siddiqi）]
#affil[罗切斯特大学；卡尔顿大学]

#abstract[
在过去的四十多年里，词汇功能语法（Lexical-Functional Grammar, LFG）对其句法结构的概念以及许可这些结构的规则类型始终保持一致。然而，尽管 LFG 是一种高度词汇主义的语法模型，它却并未发展出同样一致的形态学模型。事实上，在此期间，LFG 假定了多种不同的形态学模型，并与不同的“形态”模块和理论相接口。这或许是因为 LFG 很早就解决了形态学与句法如何用一种共同的形式语言——功能描写的语言——进行交流的问题，而这种语言既可以与词及其组成部分相关联，也可以与句法元素相关联。我们首先介绍形态学理论中的一些重要概念。然后考察一些早期将形态学视为增量过程的 LFG 分析。随后，我们回顾 LFG 中关于句法—形态接口的研究。最后讨论 LFG 中实现性形态学（realizational approaches to morphology）的各种路径。
]

#block(width: 100%, above: 0em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #set text(size: 8.4pt, fill: luma(85))
  Ash Asudeh & Daniel Siddiqi. 2023. Morphology in LFG. In Mary Dalrymple (ed.), *Handbook of Lexical Functional Grammar*, 855–901. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185976.
]

#sec[引言]

在过去四十多年里，词汇功能语法对其句法结构的概念以及许可这些结构的规则类型始终保持一致。然而，尽管 LFG 是一种高度词汇主义的语法模型，它却并未发展出同样一致的构词（word-formation）模型。事实上，在此期间，LFG 假定了多种不同的构词模型，并与不同的“形态”模块和理论相接口。这或许是因为 LFG 很早就解决了形态学与句法如何用一种共同的形式语言——功能描写的语言——进行交流的问题，而这种语言既可以与词及其组成部分相关联，也可以与句法元素相关联。再加上词汇主义假设（Lexicalist Hypothesis；Lapointe 1980, Chomsky 1970, Bresnan et al. 2016: 92），这就意味着句法终端是形态上完整的词，带有可能复杂的相关 f-描写，但该理论不必真正说明词形成的具体机制，也不必说明词的特定部分如何对复杂 f-描写作出贡献。此外，LFG 还把可视为构词某些方面的内容分配到了词库之外的各种组件中，例如韵律或音系结构（Dalrymple & Mycock 2011, Bögel 2015）。

在这种背景下，本章或许最好先简要概述形态学理论中的一些变异范围，以便更好地确定 LFG 在形态学可能性图景中的位置（第 2 节）。然后考察早期将形态学视为增量过程的 LFG 分析（第 3 节）。接着回顾 LFG 中关于句法—形态接口的研究（第 4 节）。这为考察当前 LFG 中的形态学路径做好了铺垫，这些路径都是实现性的（第 5 节）。关于 LFG 中形态学、句法与韵律的互动，我们不再赘述，因为本卷另一章（Bögel 2023 [本卷]）已经讨论了这一问题。

#sec[形态学理论与术语]

形态学理论的图景由许多关键的“决策点”界定，我们在此对它们加以概括，以备后用。这些决策点在理论之前（pretheoretically）彼此不同，但它们往往会以某种方式聚集在一起，而这种方式会反映在与 LFG 相接口的形态学理论中。我们试图对每个决策点保持中立，并尽可能简短。关于这些区分的详细描述，我们留给 Hockett (1954)、Beard (1995)、Stump (2001) 等文献，以及 Haspelmath & Sims (2010) 等教科书，后者在描述这些决策方面做得尤其出色。

#subsec[语素 vs. 词]

第一个决策点也是最基本的一个。形态学理论的“原子”是什么？形态规则的输入是什么？形态学所操作的元素是什么？形态学理论分为两个基本类别：赞同语素假设（morpheme hypothesis）的理论与不赞同该假设的理论。前者通常称为基于语素的（morpheme-based）理论（或语素理论）；后者通常称为基于词的（word-based）理论（或词位理论）。

在基于语素的模型中，形态操作的输入被理想化为声音与意义的一对一配对，称为语素。后来的基于语素的模型，如分布形态学（Distributed Morphology；Halle & Marantz 1993），将“语素”重新定义为“抽象形态特征”。在这些模型中，声音—意义配对更好地被视为一个词项（listeme；Di Sciullo & Williams 1987），但通常称为词汇项（vocabulary item）。从历史上看，“词”是语素之上的形态领域。在这类的大多数当代模型中，“词”多半是附带现象，或者指一个形态之外的领域（通常是韵律/音系领域）。在这种背景下，所谓的“单纯词”（simplex word）不过是一个只包含单个语素的领域，而所谓的“复杂词”（complex word）则是一个包含多个语素的领域。

在基于词的模型（Aronoff 1976）中，词是语法的原子。形态操作的输入是词，输出也是词。在基于词模型的当代实例中，输入和输出并不是真正恰当的术语。相反，“词”既有抽象表征，也有音系表征。词的抽象形式称为词位（lexeme）。#footnote[基于词与基于词位的模型并不严格相同（Aronoff 1994: 7）。例如，并非所有基于词的模型都假定词位，而一些基于词位的模型在严格意义上其实并非基于词（词位被视为形态描写的原子，但词不是）。就本概述而言，这种简化已经足够。我们感谢一位匿名审稿人帮助我们厘清这一点。] 词位是词的基本表征（常被类比为词典条目）。一个词位可以通过派生形态学或复合从另一个词位派生而来（因而可以是复杂的），但它永远不是屈折形式。词的音系形式是完全屈折的，称为词形（word-form），可将其设想为词的某个特定的、（在语法上）语境敏感的实例。一个词位的各种词形通常组织成范式（paradigm）。

理论选择假定词还是语素，有许多理由——多得我们在此无法尽数概括。我们提出以下过分简化的概括。跨语言状况中观察到的基本倾向是：形态学是词缀性的，语素边界清晰可辨。这在孤立语和黏着语中是同义反复地为真，但即使是几乎总有兼义（多对一）语素的融合语，也往往具有清晰的语素边界。另一方面，偏离这一倾向的情况数不胜数，而且很可能存在于每一种语言中。模板（或词根—模式）形态学，如闪米特语族中所见，不容易被解释为词缀添加。词干异形和异干互补，尤其是在高频词中，往往涉及没有清晰语素边界的形态交替。此外，复杂词常常具有词汇化意义，即非组合性的、多于所含意义之和的意义。这些例外数据通常得到例外的解释，例如历时解释。简单地说：语素假设捕捉了形态学基本的跨语言连接倾向，但缺乏对看似例外数据的共时经验覆盖。词假设则相反，能捕捉所有数据，但需要把基本的连接倾向归因于其他东西，例如语法化之类的历时压力。

#subsec[排列 vs. 过程 vs. 范式]

第二个决策点是作用于原子的规则类型。这一区分最初由 Hockett (1954) 描述为项目与排列（item-and-arrangement, IA）、项目与过程（item-and-process, IP）以及词与范式（word-and-paradigm, WP）模型之间的对比。这些模型的名称反映了其运作方式。在 IA 模型中，形态学就是词中语素的集合以及这些语素的排列。因此，排列本身（本质上是简单的连接）是唯一的“形态过程”。在 IP 模型中，规则（如词缀添加、重叠、并置、异干互补等）应用于一个基础（或词干），该基础可以是复杂的或单纯的，从而生成一个新的复杂形式。IP 模型既兼容以语素为基础，也兼容以词为基础。最后，WP 模型假定形态学是通过某种生成范式的机制，使一个词范式中的所有词形可以相互推知的过程。

采用这三者中任何一种的理由与第 2.1 节中的理由相似。IA 模型有两个优点。首先，它们捕捉了基本的跨语言概括：绝大多数形态学都可以用简单连接来解释。其次，许多 IA 模型的实践者认为，这种简单的操作具有优雅性和限制性，是值得称道的元理论目标。因此，对于将理论优雅性视为高优先级考量的理论家来说，IA 会更受青睐。同样，我们发现这类实践者满足于认为，假定的非连接过程具有潜在的历时解释。

假定 IP 模型的理由也很熟悉，而正如第 2.1 节，这些理由似乎与上述理由相反。其中最主要的理由是 IA 模型对数据描写不足。IA 模型最终用词缀添加来解释一切，包括表面上非词缀的形态学，如功能转换、逆构词、词干异形、异干互补、重音转移、截断和重叠。对这些现象的词缀解释往往相当特设，并导致大量条件这些变化的零语素增殖（这本身违反了理论简约性，尽管这一顾虑正是此类方法的主要动机）。IP 实践者指出，对于连接现象的普遍性，还有一种现成的历时反解释：形态学的主要来源是语法化，而语法化（最终）导致词缀。此外，尽管基于规则的形态模型无疑比 IA 模型强大得多，但这种能力伴随着显著的经验覆盖，可以说值得这一权衡。在许多 WP 和 IP 模型的变体中，在理想情况下，任意两个词形都可以相互预测。这允许规则“逆向”应用，从而捕捉逆构词或交叉构词等现象（参见，例如 Becker 1993）。这些类型的形态交替在 IA 模型中难以捕捉。

WP 模型相对于其他两者的吸引力在于能够把范式作为一个抽象实体来指称。在屈折领域，许多概括，尤其是形态组的概括，可以通过指称范式本身来捕捉。形态组（morphome），如 Aronoff (1994) 和 Luís & Bermúdez-Otero (2016) 等所描述的，是一种纯粹的形态模式。形态组的存在是有争议的（这一争论在 Luís & Bermúdez-Otero 2016 中得到了很好的呈现）。这场争论中提出的最显著的形态组是词根异形模式，如“L 模式”和“N 模式”（见 Maiden 2018），它们字面上被描述为范式中的模式（例如，排列成 L 形或 N 形的单元格）。因此，WP 模型在解释这些现象方面具有独特的优势。另一方面，排列解释通常否认形态组作为范式效应的存在，而是通过其他某种机制来解释它们（见 Trommer 2016）。

同样，同形合并（syncretism）的模式也适合范式解释。范式解释特别适合印欧语中常见的高度融合语言。它们也容易处理跨语言普遍存在的复杂一致模式。此外，由于一个范式单元格可以包含多个形式甚至没有形式，WP 模型可以解释可选性和缺陷性/不可言说性。这里的权衡是悖论式的：一方面，范式模型往往对派生#footnote[不过有一些值得注意的例外，例如 Booij (2010) 和 Spencer (2013)。]和复合谈论很少，因此对数据描写不足；另一方面，范式比世界上大多数语言所需要的强大得多，因此在另一个意义上，它们对数据描写过度。#footnote[词与范式模型所涵盖的不只是这里所描述的内容，还包括诸如 Blevins et al. (2016) 的适应性判别模型，但这些模型尚未与 LFG 进行有意义的接口，因此我们在此将它们搁置一旁。]

#subsec[什么是词库？]

第三个决策点是语法中词存储组件的性质。例如：词库是语法中一个能产的组件，还是仅仅是一个被动的、由记忆形式组成的列表？虽然这里的术语在文献中远不一致，但就本章而言，我们将用词库（lexicon）指语法中负责构词的生成性/能产组件。我们将用词汇表（vocabulary）指被动的、仅仅是记忆项目列表的组件。一个模型同时拥有词库和词汇表并无内在矛盾。只是大多数具有能产组件的模型通常假定该组件也负责词存储。事实上，这种双重角色是许多阻断（blocking）模型的核心，例如 Aronoff (1976) 发展的原始模型。另一方面，Di Sciullo & Williams (1987) 论证同时需要词库和词汇表（但没有使用这些术语）。

决定设立一个专门负责构词的组件会产生一些下游效应。如果假定词库是能产的，就必须决定它负责多少内容。单组件假设（Single Component Hypothesis）主张所有三种不同的形态学类型（派生、屈折和复合）都由同一个生成组件处理。另一方面，分裂形态假设（Split Morphology Hypothesis）主张派生和屈折由不同组件处理。因此，根据特定模型对词位的定义，拥有两个不同的构词组件——一个用于派生，一个用于屈折——并不罕见。这在 Anderson (1982, 1992) 的 WP 模型中得到了明确体现，其中范式只负责屈折。#footnote[分裂形态理论对复合的地位实际上态度暧昧；本章不讨论复合。]

只要你假定形态学不是自己的领域，似乎就有两个明显的非形态组件参与形态元素的排序。其中之一是韵律/音系，如优选论（Optimality Theory；Prince & Smolensky 2004）等模型所见。另一个更常见的、在词库之外对形态元素排序的解释是句法组件。形态句法假设（Morphosyntax Hypothesis）——这不是它的常用名称，但适合我们的目的——假定所有形态学和句法都由语法的同一个组件处理。这蕴含着强主张：不存在自主的形态现象，相反，它们应归因于形态学与音系学和句法的接口。弱词汇主义假设（Weak Lexicalist Hypothesis）将派生与屈折分开：派生由词库处理，而屈折是句法结构的一部分。相比之下，强词汇主义假设（Strong Lexicalist Hypothesis）假定所有构词都是词汇性的/非句法的。

我们不打算深入探讨句法模型为何可能采用词汇主义假设的各种变体。我们把它留给本手册的其他地方。从形态学理论的角度看，有明确的理由考虑把所谓的“构词”类别拆分为不同的组件。关于形态结构的数据表明，复合和派生属于一种与屈折不同的类型。在派生和复合领域，完全能产的语素排序绝大多数概括为中心词层级结构（句法理论中通常用树表示的那种结构）。另一方面，在屈折中，即使语素边界可以辨认，它们也往往排列成有序的扁平结构（即一个列表）。显示层级结构的成分测试往往失败，尽管排序严格。或者，当边界不太容易辨认时，形态学似乎以范式方式排列。这一差异大多被黏着屈折系统与融合屈折系统之间的区分所捕捉。

把屈折视为不同于其他形态学的关键理由，正是因为线性结构（屈折）与层级结构（派生）之间表面上的结构差异。相反，虽然屈折绝大多数是能产的并表达组合意义，派生和复合具有非组合意义、且不完全能产的可能性要大得多（但仍然很小）。这是把形态学划分为不同类别的又一个理由。

最后，也许最重要的是，就我们今天能够证成派生是与屈折不同的经验范畴而言，按照 Anderson (1982)，除了上述层级/线性/范式区分之外，普遍观察到的主要区分是：屈折与句法相关。屈折有两种类型。第一个经验范畴是表达语法构型的屈折（语境屈折，contextual inflection；Booij 1996）。例如，格以及动词上的主语/宾语一致表达动词与其依存成分之间的关系。类似地，名词一致（nominal concord）表达名词与其依存成分之间的关系。重要的是，语言似乎可以选择通过形态学或通过固定词序（或两者）来表达这些关系。屈折的另一个经验范畴是所谓“形态句法”或“形态语义”范畴的形态反映（固有屈折，inherent inflection；Booij 1996）。这些属性如时、体、态、语气、数、限定性等。同样，语言似乎可以选择用形态学或句法（通过助动词、附着词、介词等独立范畴）来表达这些属性。

鉴于这些差异，将词库拆分成两部分是有道理的：一部分处理所谓的词位形成，另一部分处理屈折（但反论点见 Booij 1996）。然后，这两个组件可以具有根本不同的过程类型，并可以与句法组件具有不同的关系。实际上，这种分工在今天的词与范式模型中很常见。关于 WP 模型的历史和最新进展的综述，见 Blevins (2018)。

由于句法至少部分地也自然由中心词层级结构表示，语法的简约方法是确定所有此类结构可以在多大程度上由同一个组件完成——换句话说，假定一个单一组件生成中心词层级结构，无论该结构表示的是“句法”还是“形态学”。复合和派生同样可以很容易地容纳进生成中心词层级结构的组件，尤其是如果我们把模型限制在最具能产性的过程，并且愿意假定非组合的形态意义从根本上与非组合的习语句法构式相同。然后我们将不得不愿意在屈折中设定空洞的层级结构，但可以说这一设定值得为了整体简约性而作出权衡。句法与屈折在定义上的相互依赖更加强了简约性的要求。事实上，项目与排列模型已经为简约性和限制性目标作出了某些经验牺牲。似乎不需要进一步的牺牲就可以假定一个单一的形态句法组件。从这个角度看，简约性的收益是对项目与排列的进一步支持，因此，今天大多数假定项目与排列模型的模型都拒绝词汇主义假设并采用被动的词汇表，这并不奇怪。但是，决定通过将形态学还原为句法（和/或音系）操作来处理形态学，并不限于项目与排列方法。类似地，基于构式的形态学方法（Booij 2010, Masini & Audring 2018）通常假定构式既是形态机制也是句法机制。这种共享机制的性质常被概括为“X 一路到底”（X all the way down），其中 X 在基于构式的方法中是构式，在标准分布形态学中是句法，在词汇—实现功能语法中是约束。

通过单一形态句法组件来处理形态学也有重要的经验依据。有若干常见现象模糊了词与短语之间的界线，表明这一区分更多是为了方便，而非可证成的范畴对比。此类现象包括：附着词、短语词缀、短语复合词、改变价态的手段、可分离前缀（日耳曼语族类型；例如 Booij 2002）、宾语并入（莫霍克语类型；例如 Baker 1988）。由于这些现象似乎同时是句法的和形态的，这些实践者很自然地希望找到统一的解释，而这些解释最终建立在取消句法/形态区分之上。

#subsec[词汇型 vs. 推演型]

虽然这一区分与我们上面的分类并非严格不同，但值得花点时间描述文献中常见的一个区分，尤其是在与 LFG 相接口的模型内部。Stump (2001) 对屈折形态学理论的类型学包括两类理论的区分：词汇型（Lexical）与推演型（Inferential）。在词汇型模型中，词库（或词汇表）存储屈折属性与音系属性的关联。复杂词是这些关联的有序集合。相反，在推演型模型中，系统的关联存在于词位与其词形之间。词形通过规则（不限于连接）从词干推演而来，这些规则把形式的各个方面与语法内容的各个方面关联起来。总之，词汇型模型关注被列出的词汇对象（词或语素），而推演型模型关注规则。

在我们这里描述的类型学中，这些区分不是基本的。相反，它们是上述区分的复合体。虽然 Stump (2001) 未必打算让“词汇型”包含这四个属性，但 Stump (2001) 所列的词汇型模型例子都有一个共同点：它们是基于语素的、项目与排列的、形态句法的，并且具有被动的词汇表。相反，推演型模型是基于词的，并假定强词汇主义（至少就屈折而言，而 Stump 2001 关注的正是屈折）。

#subsec[增量型 vs. 实现型]

我们在这里描述的最后一个区分涉及信息与形态学之间的关系。在增量型（incremental）模型中，形态学是增加信息的。也就是说，一个词在获得复杂形态的同时，或作为获得复杂形态的函数，获得语法复杂性（即形态句法属性）。例如，在这种观念下，给词加上复数语素正是使它成为复数的原因。与此相对的是实现型（realizational）模型。在实现型模型中，形态学是表达信息的。语法中某个外在于形态学的方面提供一组形态句法属性（其中可能包含也可能不包含词根）。然后，我们概念化为形态学的东西表达这组形态句法特征。取决于所作的其他选择，这种表达可能是到音系学的被动映射，也可能是实现规则的应用。在这些模型中，形态学提供形态属性的表达（exponence，即被表达项 exponenda）。

今天这一区分与其说是一个活跃的区分，不如说大多数当代形态学家都假定某种实现性形态学。这可以通过范式（范式功能形态学；Stump 2001, 2016, Spencer 2013）、语素插入（分布形态学；Halle & Marantz 1993）或构式（构式形态学；Booij 2010, Masini & Audring 2018；优选构式形态学；Inkelas et al. 2006, Caballero & Inkelas 2013, Inkelas 2016）来实现。简单的理由是，形态学，尤其是屈折，对其特征内容既欠决定又过决定。

欠决定的部分一直广为人知。例如，屈折的一个基本属性，也是形态学理论的首要解释对象，是：一个屈折形式公开表达的形态句法特征往往是与该词相关联的那些属性的一个子集。例如，性通常不与参与者人称（第一和第二人称）同时表达。类似地，人称特征也通常不与过去时或复数同时表达（参见，例如 Bjorkman et al. 2021）。

有趣的是，反过来也成立，这展示了过决定的情况。形态句法属性常常被多重表达而没有附加意义；这通常称为多重表达（multiple exponence）。例如，children 并不是“多重复数”，尽管它有三种不同的复数反映（元音变化、历史上的 -r 复数、历史上的 -en 复数）。值得注意的是，复数的多重表达是合乎语法的。人们不会期待重复的复数函数如此，而复数语素的多重应用可能会让人期待这种重复（参见，例如 Harris 2016）。

#sec[增量形态学与 LFG]

#subsec[短语结构规则作为构词规则]

处理连接形态学的一个显而易见的方法是，使用与许可 c-结构的规则相似的（带标注的）短语结构规则来捕捉形态合格性（Selkirk 1982）。区别在于形态规则使用形态范畴。然而，标准 LFG 假定强词汇主义，所以重要的是要注意，这发生在语法中不同的组合组件中——形态学对句法。教学性质的介绍，如 Bresnan et al. (2016)，出于必要简化了表征，从而掩盖了这一重要区分。在西格陵兰语的问题集（Bresnan et al. 2016: 364–369）中，我们看到下面的例 (1)，它在形态规则 (2) 的帮助下得到分析，而 (3) 是 (1) 的分析草图。#footnote[我们在 (3) 的自由英文翻译中省略了形态标注，这在 Bresnan et al. (2016: 446) 中并未出现；这只是对 (1) 中标注的粗略近似。我们还省略了原文中的一些标注。]

#ex(1)[
#grid(columns: (auto, auto), column-gutter: 0.8em, row-gutter: 0.25em,
  [西格陵兰语], [],
  [Angisuu-mik], [qimmeq-arpoq.],
  [big-ins], [dog-have.ind.3.sg],
  [\“他有一条大狗。”], []
)
]

#ex(2)[
#grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.45em, row-gutter: 0.22em, align: horizon,
  [V], [$arrow.r$], [$N_"stem"$], [], [$V_"suff"$],
  [], [], [$(arrow.t "obl") = arrow.b$], [], [$arrow.t = arrow.b$]
)
]

注意，这条规则看起来就像一条 c-结构规则，只是规则左侧是 c-结构范畴，右侧是形态范畴。换句话说，正是这些形态规则的输出构成了 c-结构规则的输入。

#ex(3)[
#block(width: 100%, breakable: false)[
#set par(first-line-indent: 0pt, justify: false)
#set text(size: 8.8pt)
#align(center)[
#canvas(length: 1cm, {
  draw.content((5.5, 0.0), [S])
  draw.content((2.8, -1.0), [NP])
  draw.content((6.3, -1.0), [V])
  draw.content((2.8, -2.05), [N])
  draw.content((5.0, -2.5), [$N_"stem"$])
  draw.content((7.4, -2.5), [$V_"suff"$])
  draw.content((2.8, -2.95), [angisuumik])
  draw.content((2.8, -3.4), [“大”])
  draw.content((5.0, -3.1), [qimmeq])
  draw.content((5.0, -3.55), [“狗”])
  draw.content((7.4, -3.1), [arpoq])
  draw.content((7.4, -3.55), [“有”])
  draw.line((5.0, -0.25), (3.1, -0.82), stroke: 0.55pt)
  draw.line((5.9, -0.25), (6.2, -0.82), stroke: 0.55pt)
  draw.line((2.8, -1.22), (2.8, -1.85), stroke: 0.55pt)
  draw.line((6.0, -1.22), (5.2, -2.28), stroke: 0.55pt)
  draw.line((6.6, -1.22), (7.2, -2.28), stroke: 0.55pt)
  draw.content((3.95, -0.48), box(fill: white, inset: 1pt)[$(arrow.t "obl") = arrow.b$])
  draw.content((3.45, -1.58), box(fill: white, inset: 1pt)[$(arrow.t "adj") = arrow.b$])
  draw.content((4.70, -2.06), box(fill: white, inset: 1pt)[$(arrow.t "obl") = arrow.b$])
  draw.content((7.25, -1.72), box(fill: white, inset: 1pt)[$arrow.t = arrow.b$])
  draw.content((2.35, -1.58), [⋮])
})
]
]
]

不过，请注意，这棵树中标记为 V 的节点实际上是由 (2) 中的形态规则许可的。从另一个意义上说，同一个 V 也是由 S 的 c-结构规则许可的，而这条规则可以很容易地从 (3) 推断出来。

然而，如果按照强词汇主义，形态学和句法是不同的语法模块，那么在这种 LFG 形态学的增量方法中，即便所涉及的机制对句法和形态学完全相同（都是带标注的短语结构规则），也不可能真正由同一个规则集来捕捉 V 的这两个方面，如 (3) 所暗示的那样。因此，表示 (3) 的一种更透明的方式可能如下所示（基于 Ishikawa 1985: 285）：

#ex(4)[
#block(width: 100%, breakable: false)[
#set par(first-line-indent: 0pt, justify: false)
#set text(size: 8.8pt)
#align(center)[
#canvas(length: 1cm, {
  draw.content((5.5, 0.0), [S])
  draw.content((2.8, -1.0), [NP])
  draw.content((6.3, -1.0), [V])
  draw.content((6.3, -2.0), [V])
  draw.content((2.8, -2.0), [N])
  draw.content((5.0, -2.85), [$N_"stem"$])
  draw.content((7.4, -2.85), [$V_"suff"$])
  draw.content((2.8, -3.25), [angisuumik])
  draw.content((2.8, -3.7), [“大”])
  draw.content((5.0, -3.45), [qimmeq])
  draw.content((5.0, -3.9), [“狗”])
  draw.content((7.4, -3.45), [arpoq])
  draw.content((7.4, -3.9), [“有”])
  draw.content((5.55, -1.30), box(fill: white, inset: 1pt)[$arrow.t = arrow.b$])
  draw.line((4.4, -1.55), (8.2, -1.55), stroke: 0.75pt)
  draw.content((8.45, -1.55), [‖])
  draw.line((5.0, -0.25), (3.1, -0.82), stroke: 0.55pt)
  draw.line((5.9, -0.25), (6.3, -0.82), stroke: 0.55pt)
  draw.line((2.8, -1.22), (2.8, -1.8), stroke: 0.55pt)
  draw.line((6.0, -2.22), (5.2, -2.65), stroke: 0.55pt)
  draw.line((6.6, -2.22), (7.2, -2.65), stroke: 0.55pt)
  draw.content((3.95, -0.48), box(fill: white, inset: 1pt)[$(arrow.t "obl") = arrow.b$])
  draw.content((3.45, -1.58), box(fill: white, inset: 1pt)[$(arrow.t "adj") = arrow.b$])
  draw.content((4.70, -2.58), box(fill: white, inset: 1pt)[$(arrow.t "obl") = arrow.b$])
  draw.content((7.25, -2.48), box(fill: white, inset: 1pt)[$arrow.t = arrow.b$])
  draw.content((2.35, -1.58), [⋮])
})
]
]
]

水平线代表句法/形态学的“边界”，我们看到 V 在两侧各有一只脚。可以说，这种表示对 (3) 背后的全部理论主张更加透明。但它也凸显出，在 LFG 的这种增量形态学中，c-结构与形态学的许可机制是冗余的。

不过，重要的是要认识到，在早期 LFG 中，通过短语结构规则进行的增量形态学并不仅仅是一种教学上的简化。早期 LFG 对形态丰富语言的研究中曾提出过涉及短语结构增量形态学的方案，例如 Baker (2006 [1983])、Ishikawa (1985: 第 3 章) 以及 Nordlinger (1997, 1998)。#footnote[关于 Ishikawa 某些提议的简化呈现，见 Bresnan et al. (2016: 396)。]例如，Nordlinger (1997: 107) 为澳大利亚若干依附标记语言（包括例如 Kayardild、Martuthunira、Thalanyji、Wambaya）的格词缀添加提出了如下形态规则：

#ex(5)[
#grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.45em, row-gutter: 0.22em, align: horizon,
  [N], [$arrow.r$], [N], [], [Aff],
  [], [], [$(arrow.t = arrow.b)$], [], [$(arrow.t = arrow.b)$]
)
]

Nordlinger 后来修改了这一增量分析，转而采用实现性方法（Sadler & Nordlinger 2004, 2006），我们将在第 5.1 节进一步讨论。

总之，LFG 早期通常假定的增量形态学方法是一种直截了当、甚至传统的、基于语素的项目与排列方法。

#subsec[有限状态形态学]

增量短语结构形态学还引出了另一个问题：计算复杂性/能力的问题。表达“形态学通常是连接的”这一直觉的一种方式是注意到，正则语言/有限状态自动机——即乔姆斯基层级中的 3 型文法（Chomsky 1957, 1965, Partee et al. 1990: E 部分）——在计算上足以生成连接形态学。人们甚至可以提出更强的断言：除了完全重叠（total reduplication）之外，几乎所有形态学都不需要超过有限状态的能力（Beesley & Karttunen 2003, Roark & Sproat 2007: 25, 53–60），而完全重叠超出了有限状态能力，因为它需要精确匹配一个长度可能无限的先行字符串。#footnote[请注意，Beesley & Karttunen (2003) 围绕连接操作构建其系统，而 Roark & Sproat (2007) 则论证组合（composition）操作更一般、更可取。除其他考虑外，组合为模板（词根—模式）形态学提供了更自然的有限状态解决方案（Kiraz 2001, Roark & Sproat 2007: 41–44）。]

现在让我们回到第 3.1 节中所见的短语结构形态学的特定提议类型。短语结构形态学的计算能力至少是上下文无关的，这比所需的更强大，对应层级中更高的级别。换句话说，用短语结构格式表示连接形态学，使形态组件拥有比语言数据所证成的更大的潜在能力。此外，一旦我们为形态短语结构规则添加 f-结构标注，我们就有可能进入更强大的轻度上下文敏感语言类（Joshi et al. 1991），因为我们将拥有 LFG 的全部能力。这似乎太强大了。

例如，如果形态学是轻度上下文敏感的，我们可能期待看到形态学的长距离依存或交叉序列依存，但我们并不知道有任何形态现象直接要求这样的分析。似乎环缀（circumfixion）或元音和谐等现象是形态学长距离依存的候选，但它们实际上可以通过有限状态手段处理（Beesley & Karttunen 2003）。一些一致现象，如下文例 (35) 中的奥吉布瓦语人称不连续，似乎也是长距离的，但实际上是子句有界的，因此我们期待有限状态形态学（FSM）能够处理它们。我们知道所谓的“长距离一致”（Butt 1993, Bhatt 2005），但我们不知道有任何这样的情况没有可行的非长距离解决方案。最后，似乎模板形态学显示出形态学对索引语言（轻度上下文敏感）的需求，以便正确排列辅音和元音。然而，已经表明基于组合的有限状态方法确实可以处理模板形态学（Kiraz 2001, Roark & Sproat 2007）。

应当指出，LFG 的实际计算工作，在并行语法（Parallel Grammars, ParGram）项目的背景下（Butt et al. 1999；Forst & King 2023 [本卷]），使用的是有限状态形态学，而不是增量短语结构形态学。印度尼西亚语是 ParGram 项目中的语言之一，并且确实有能产的完全重叠。ParGram 印度尼西亚语语法只允许对已经在词典/词库中的词进行重叠。这意味着 FSM 可以提取由重叠编码的形态特征（因为词汇表是有限的）。然而，在第一次遇到一个词时，这样的系统无法识别重叠，因此无法提取所编码的形态特征。#footnote[我们感谢 Ron Kaplan（私人通信）对这一点所作的讨论。任何剩余的错误由我们自己负责。] 因此，印度尼西亚语重叠的完全能产性在 ParGram 语法中并未建模。

总之，FSM 方法是一种限制性强的方法，同时也获得了广泛的形态现象覆盖；例如，参见 Roark & Sproat (2007) 中的许多案例研究。FSM 方法的限制性使其非常有吸引力，尤其是考虑到 FSM 方法已经彻底改变了需要形态分析的应用，如拼写检查器、词性标注器以及语音识别与生成系统（Kaplan & Kay 1994, Beesley & Karttunen 2003, Roark & Sproat 2007）。然而，这并不意味着我们应该把理论与它们的形式或计算基础混为一谈。借用句法的类比，词汇化树邻接语法、范畴语法和 LFG 这些轻度上下文敏感的形式系统构成一个计算等价类，但它们仍然支持不同的理论。正如 Roark & Sproat (2007) 自己强调的那样，即使选项在计算上等价，理论区分也可能很重要。例如，他们考虑他加禄语的 -um- 中缀，如 tawag（“叫”）对 tumawag（“叫（完成体）”）。他们指出，从 FSM 的视角看，把中缀设想为附接到 t- 还是附接到 -awag，在计算上是“无关紧要的”（Roark & Sproat 2007: 30–31）。然而，从理论视角看，这两种解决方案显然不等价。特别是，他加禄语 um 在辅音开头的词中是中缀（有一些例外，在那些词中它根本不能出现），但在元音开头的词如 abot 中是前缀，abot 变成 umabot（“伸手够（完成体）”）（Orgun & Sprouse 1999: 204）。因此，基于理论理由，把 um 视为附接到它右边的元素似乎更可取，正如 McCarthy & Prince (1993) 和 Orgun & Sprouse (1999) 所结论的那样；但对 FSM 而言，两种选项（依赖前一个或后一个元素）是等价的，这一区分无关紧要。

#subsec[词汇规则]

在 LFG 的整个早期历史中，理论家们关键性地使用了词汇规则，如 Bresnan (1982) 中所见。这些词汇规则几乎总是用来捕捉论元结构交替，如被动化。思考词汇规则效果的另一种方式是，它们关涉语法功能的重映射。这些规则除了改变论元结构的属性外，常常还有形态反映，但也常常没有（参见 Bresnan et al. 2016: 316–317 中关于动名词的词汇规则例子）。公平地说，这些规则通常不是从形态学理论的角度提出的，因此重点并不在于它们的形态反映，也不在于如何用它们来捕捉形态概括。此外，词汇规则并未被系统地编纂成我们在这里可以明确讨论的模型。

然而，这些规则显然是明确非句法的。例如，在 Falk 的教科书中，它们被这样描述（Falk 2001: 93）：

#block(width: 92%, inset: (left: 0.8em), stroke: (left: 1.2pt + luma(120)))[
#set par(first-line-indent: 0pt, justify: true, leading: 0.75em)
#text(size: 9.4pt)[此种词汇规则不是单调的：它取已有信息并改变之。在句法中，出于处理的理由，这一点原则上被排除：句法信息不能被改变。但词汇规则不是句法规则。词汇规则不表示在线处理，而是表示连接存储的词汇项的规律性。当一个词汇规则被能产地应用时，结果被存储为一个新的词汇项。因此，通常 LFG 中反对改变信息的约束在这里不适用。]
]

Falk 的教学要点揭示了 LFG 的一个重要基础信条：句法是单调的，因此任何非单调性都不可能是句法的。由此可知，论元交替是非句法的，因为它们是单调的。换句话说，允许词汇规则以非单调方式运作，从而保护了句法。

另一方面，Baker (1985) 明确从形态学理论的角度考虑词汇规则，正是论证：由于 GF 规则（论元结构规则）和构词规则在 LFG 中对准同一个元素（即 Bresnan 1982 中发展的词汇规则），LFG 特别有能力捕捉对镜原则（Mirror Principle）的“词汇主义方法”（Baker 1985: 409）。就这些词汇规则可以在我们所列的范畴中编码而言，这些规则常常生成如 Baker (1985) 所描述类型那样的词缀添加，但最常需要项目与过程形态学方法的能力和机制，尤其是因为它们常常用非连接（通常是零形式）形态来表达，并且明确地既是信息增加的又是信息删除的，而后者单靠连接无法完成。

#sec[句法—形态接口]

关于形态条件化的句法顺序（例如对动词序列的限制，如英语中的“词缀跳跃”；Chomsky 1957）的一些研究，提出了一个称为 m(形态)-结构（m(orphological)-structure）的结构，以保护 f-结构不受本质上属于形态的特征的影响（Butt et al. 1996, Frank & Zaenen 2002）。遗憾的是，这给人一种印象，仿佛 m-结构是 LFG 的形态组件，但事实并非如此，正如我们将在第 4.2 节看到的那样。不过，首先让我们转向一个关于 LFG 句法与实现性形态学之间接口的一般框架（Dalrymple 2015）。这能更好地为讨论 m-结构设定背景。

#subsec[一个一般框架]

Dalrymple (2015) 提出了一个面向 LFG 实现性形态学的新的、系统的方法（另见 Dalrymple et al. 2019: 第 12 章）。不过，很明显，其形态输出意在成为与范式功能形态学（Stump 2001, 2016）相似或相同的东西。我们将在第 5.1 节回到 Dalrymple 分析的这一方面，在那里我们将它与其他 PFM 与 LFG 接口的方法一起讨论（Ackerman & Stump 2004, Sadler & Nordlinger 2004, Spencer 2013, Thomas 2021）。

Dalrymple (2015) 遵循 Dalrymple & Mycock (2011)、Mycock & Lowe (2013)，假定传统的词汇音系字符串由两个方面组成：s-串（s-string）通过 π 对应函数与 c-结构相接口，p-串（p-string）通过 β 对应函数与韵律结构相接口（Dalrymple et al. 2019: 409）。这在图 1 中得到了明确图示。

#figblock(1, [所提出的 LFG 对应架构。取自 Dalrymple & Mycock (2011: 178, (5)；另见 Dalrymple et al. 2019: 409)；经许可使用。], [
#set par(first-line-indent: 0pt, justify: false)
#set text(size: 8.4pt)
#align(center)[
#canvas(length: 1cm, {
  draw.content((2.8, 0.0), [c-结构])
  draw.content((6.9, 0.0), [f-结构])
  draw.content((11.0, 0.0), [语义结构])
  draw.content((15.1, 0.0), [信息结构])
  draw.line((3.45, 0.0), (5.9, 0.0), mark: (end: "stealth"), stroke: 0.55pt)
  draw.content((4.65, -0.32), [$phi$])
  draw.line((7.7, 0.0), (10.1, 0.0), mark: (end: "stealth"), stroke: 0.55pt)
  draw.content((8.9, -0.32), [$sigma$])
  draw.line((11.8, 0.0), (14.2, 0.0), mark: (end: "stealth"), stroke: 0.55pt)
  draw.content((13.0, -0.32), [$iota$])
  draw.content((2.8, -1.35), [s-串])
  draw.line((2.8, -1.05), (2.8, -0.28), mark: (end: "stealth"), stroke: 0.55pt)
  draw.content((2.45, -0.68), [$pi$])
  draw.rect((0.95, -2.2), (4.65, -4.0), stroke: 0.55pt)
  draw.content((0.78, -3.05), align(right)[词库：])
  draw.content((2.8, -2.65), [S-形式])
  draw.content((2.8, -3.47), [P-形式])
  draw.line((1.05, -3.05), (4.55, -3.05), stroke: (paint: black, thickness: 0.55pt, dash: "dashed"))
  for x in (1.8, 2.8, 3.8) {
    draw.line((x, -1.6), (x, -2.18), stroke: 0.55pt)
    draw.line((x, -4.02), (x, -4.55), stroke: (paint: black, thickness: 0.55pt, dash: "dashed"))
  }
  draw.content((2.8, -4.88), [p-串])
  draw.line((2.8, -5.15), (2.8, -5.85), mark: (end: "stealth"), stroke: 0.55pt)
  draw.content((2.45, -5.5), [$beta$])
  draw.content((2.8, -6.18), [韵律结构])
})
]
])

这里显示了 Dalrymple (2015: 67, (3)) 中 dogs 的一个示例词汇条目：#footnote[这一简化的词汇条目把信息结构搁置一旁；见 Dalrymple (2015: 66)。]

#ex(6)[
#grid(columns: (auto, auto), column-gutter: 0.6em, row-gutter: 0.28em,
  [s-形式], [$(bullet " fm") = "dogs"$],
  [c-结构范畴], [$(lambda(pi(bullet))) = "N"$],
  [f-描写], [$(arrow.t "pred") = "dog"$], [],
  [$(arrow.t "num") = "pl"$],
  [p-形式], [[#raw("/dɔgz/")]]
)
]

将词汇条目中的信息表示为一个关系是很方便的（Dalrymple 2015: 67 (4)）：

#ex(7)[
#align(center)[$cal(L) chevron.l "s-form", "p-form", "category", "f-description" chevron.r$]
]

因此，(6) 中的具体信息可以紧凑地表示为 (8)（Dalrymple 2015: 67 (5)）：

#ex(8)[
#align(center)[$cal(L) chevron.l "dogs", "/dɔgz/", "N", {(arrow.t "pred") = "dog", (arrow.t "num") = "pl"} chevron.r$]
]

这一词汇条目生成图 2 中的结构与对应关系。

#figblock(2, [Dogs 对 s-串、c-结构和 f-结构的贡献。改编自 Dalrymple (2015: 66, (2))；经许可使用。], [
#set par(first-line-indent: 0pt, justify: false)
#set text(size: 8.4pt)
#align(center)[
#canvas(length: 1cm, {
  draw.content((2.6, 0.0), [⋮])
  draw.line((2.6, -0.25), (2.6, -0.75), stroke: (paint: black, thickness: 0.55pt, dash: "dashed"))
  draw.content((2.6, -1.08), [N])
  draw.line((3.15, -1.25), (5.2, -0.88), mark: (end: "stealth"), stroke: (paint: black, thickness: 0.55pt, dash: "dashed"))
  draw.content((4.15, -1.42), [$phi$])
  draw.content((7.6, -0.8), [#fs(("pred", "‘DOG’"), ("num", "pl"))])
  draw.line((2.6, -2.38), (2.6, -1.28), mark: (end: "stealth"), stroke: (paint: black, thickness: 0.55pt, dash: "dashed"))
  draw.content((2.95, -1.82), [$pi$])
  draw.rect((2.1, -2.58), (3.1, -3.55), stroke: 0.5pt)
  draw.content((2.6, -2.78), [FM])
  draw.line((2.2, -3.02), (3.0, -3.02), stroke: 0.45pt)
  draw.content((2.6, -3.3), [dogs])
})
]
])

Dalrymple (2015: 68) 遵循 Spencer (2013)，假定一个词位条目由以下信息组成：词根形式（以及任何不可预测的交替）的信息、任何句法信息和要求、词位语义的表征，以及一个任意的唯一词位索引。因此，Dalrymple (2015: 68, (7)) 将词位条目定义如下：

#ex(9)[
#grid(columns: (auto, 1fr), column-gutter: 0.7em,
  [词位条目], [$chevron.l "root & idiosyncratic stem forms", "f-description", "lexemic index" chevron.r$]
)
]

她给出了以下具体例子（Dalrymple 2015: 68 (8–9)）：

#ex(10)[
#grid(columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.3em,
  [a.], [$chevron.l {"root: dog"}, {(arrow.t "pred") = "dog"}, "dog"_1 chevron.r$],
  [b.], [$chevron.l {"root: child; stem1: children"}, {(arrow.t "pred") = "child"}, "child"_1 chevron.r$]
)
]

问题在于这些词位条目如何与形态组件互动以产生完整的词汇条目。例如，dog₁ 的词位条目如何产生词汇条目 (8)？

答案如图 3 所示。s-串形式（s-form）和 p-串形式（p-form）的实现由形态实现函数 R 处理，它还会根据词位条目的 ID（LI）贡献形态特征（m-features）。形态句法描写函数 D 使用这些 m-features 来表示句法范畴和形态贡献的 f-描写。最终的词汇条目具有由实现函数 R 计算的 s-形式和 p-形式（基于 m-features）、由描写函数 D 计算的句法范畴（同样基于 m-features），以及由来自 LE 的词汇贡献 f-描写与来自 D 的形态贡献 f-描写的并集构成的 f-描写。

不同元素之间的关系可以用逻辑程序设计风格的表示来说明，如图 4 所示。这种表示揭示了一些冗余。特别是，目前不清楚为什么 R 和 D 都需要访问词位索引（LI）和 m-features 集合（M），尤其是考虑到 M 必须基于 LI 计算。更简洁的表示会从 D 中消除 LI。如果 m-features 集合足以确定范畴 C 和形态贡献的 f-描写 G，那理论上当然会很优雅。然而，有经验案例表明 D 必须直接以 LI 为条件，例如句法上为单数但形态上为复数的 measles（Dalrymple 2015: 75）。

正如我们上面提到的，Dalrymple (2015) 的模型不是一种形态学理论，而是句法与形态学之间接口的理论。尽管如此，它与一种基于词位的、词与范式的、并假定强词汇主义的形态学理论最为兼容。

#subsec[M-结构]

如上所述，Dalrymple (2015) 将她的框架视为实现性形态学的一般框架，该方法的一个特点是它与现有的关于形态条件化句法的 LFG 提议非常向后兼容，例如 Butt et al. (1996) 和 Frank & Zaenen (2002) 提出的在对应架构中增加 m(形态)-结构的提议，这两者都是关于词缀排序限制（例如英语“词缀跳跃”）的 LFG 说明。两种提议之间的主要区别在于，第一种主张 m-结构从 c-结构投射而来（Butt et al. 1996），而第二种主张 m-结构从 f-结构投射而来（Frank & Zaenen 2002）。

#figblock(3, [如何利用形态实现函数 R 和描写函数 D 从词位条目集合 LE 计算词汇条目集合 L（Dalrymple 2015: 70 (15)；经许可使用）。], [
#set par(first-line-indent: 0pt, justify: false)
#set text(size: 7.8pt)
#align(center)[
#canvas(length: 1cm, {
  draw.content((8.2, 0.0), box(stroke: 0.5pt, inset: 5pt)[词位条目 LE $chevron.l "root & stems", "f-description"_L, "LI" chevron.r$])
  draw.content((3.6, -2.2), box(stroke: 0.5pt, inset: 5pt)[形态实现 R $chevron.l "LI", "s-form", "p-form", "m-feats" chevron.r$])
  draw.content((12.6, -2.2), box(stroke: 0.5pt, inset: 5pt)[描写函数 D $chevron.l "LI", "m-feats", "category", "f-description"_M chevron.r$])
  draw.content((8.2, -4.5), box(stroke: 0.5pt, inset: 5pt)[词汇条目 L $chevron.l "s-form", "p-form", "category", "f-description"_L union "f-description"_M chevron.r$])
  let dash = (paint: black, thickness: 0.55pt, dash: "dashed")
  draw.line((6.4, -0.55), (4.3, -1.75), stroke: dash, mark: (end: "stealth"))
  draw.line((9.8, -0.55), (11.8, -1.75), stroke: dash, mark: (end: "stealth"))
  draw.line((8.2, -0.75), (8.2, -4.05), stroke: dash, mark: (end: "stealth"))
  draw.line((6.1, -2.35), (9.9, -2.35), stroke: dash, mark: (end: "stealth"))
  draw.line((4.0, -2.8), (6.4, -4.1), stroke: dash, mark: (end: "stealth"))
  draw.line((12.0, -2.8), (9.8, -4.1), stroke: dash, mark: (end: "stealth"))
})
]
])

#figblock(4, [L、LE、R 和 D 之间关系的逻辑程序设计风格表示。], [
#set par(first-line-indent: 0pt, justify: false)
#set text(size: 7.8pt)
#align(center)[
#canvas(length: 1cm, {
  draw.content((8.2, 0.0), box(stroke: 0.5pt, inset: 5pt, align(center)[词位条目 LE \ $chevron.l "Root", F, "LI" chevron.r$]))
  draw.content((3.6, -2.2), box(stroke: 0.5pt, inset: 5pt, align(center)[形态实现 R \ $chevron.l "LI", S, P, M chevron.r$]))
  draw.content((12.6, -2.2), box(stroke: 0.5pt, inset: 5pt, align(center)[描写函数 D \ $chevron.l "LI", M, C, G chevron.r$]))
  draw.content((8.2, -4.5), box(stroke: 0.5pt, inset: 5pt, align(center)[词汇条目 L \ $cal(L) chevron.l S, P, C, F union G chevron.r$]))
  let dash = (paint: black, thickness: 0.55pt, dash: "dashed")
  draw.line((6.4, -0.55), (4.3, -1.75), stroke: dash, mark: (end: "stealth"))
  draw.line((9.8, -0.55), (11.8, -1.75), stroke: dash, mark: (end: "stealth"))
  draw.line((8.2, -0.75), (8.2, -4.05), stroke: dash, mark: (end: "stealth"))
  draw.line((6.1, -2.35), (9.9, -2.35), stroke: dash, mark: (end: "stealth"))
  draw.line((4.0, -2.8), (6.4, -4.1), stroke: dash, mark: (end: "stealth"))
  draw.line((12.0, -2.8), (9.8, -4.1), stroke: dash, mark: (end: "stealth"))
})
]
])


基于 Butt et al. 的游泳的形态条目（m-entry），即 R 的实例，如下所示：

#ex(11)[
#align(center)[$R chevron.l "swim"_1, "swimming", "/swɪmɪŋ/", {"m-cat: verb", "m-vform: prespart"} chevron.r$]
]

相关的 D 映射则为：

#ex(12)[
#align(center)[$"m-vform: prespart" quad D arrow.r {(hat(∗) mu "vform") = "prespart", (arrow.t "aspect") = "prog"}$]
]

给定 (11) 中相同的 m-entry，基于 Frank & Zaenen 的相关 D 映射则会是：

#ex(13)[
#align(center)[$"m-vform: prespart" quad D arrow.r {(phi(hat(∗)) mu "vform") = "prespart", (arrow.t "aspect") = "prog"}$]
]

我们这样表示是为了与 (12) 最大程度可比，但 #box[$phi(hat(∗))$] 就是 #box[$arrow.t$]，所以我们也可以写成 #box[$arrow.t mu$]：

#ex(14)[
#align(center)[$"m-vform: prespart" quad D arrow.r {(arrow.t mu "vform") = "prespart", (arrow.t "aspect") = "prog"}$]
]

请注意，Butt et al. 的理论与 Frank & Zaenen 的理论之间还有其他差异，但为了直接比较，我们尽量保持简单。关于这两种 m-结构方法的更多细节，见 Dalrymple (2015)。不过，重要的是要认识到，m-结构关注的是对句法顺序的形态条件化，本身并不是一种形态学理论。然而，我们已经看到，Dalrymple (2015) 的框架——可以为形态学理论提供基础——容纳了这两种方法。这显示了 Dalrymple 框架的一般性。m-结构与一种基于词位的、词与范式的、并假定强词汇主义的形态学理论最为兼容。

#sec[实现性形态学与 LFG]

如第 2.5 节所述，实现性形态学今天主要有三种做法：

#glist-enum(
  [基于词的方法，如范式功能形态学（Stump 2001, 2016, Spencer 2013）。],
  [基于语素的方法，如分布形态学（Halle & Marantz 1993）和纳米句法（Starke 2009, Caha 2009）。],
  [基于构式的方法，如构式形态学（Booij 2010）或优选构式形态学（Caballero 2008）。]
)

据我们所知，构式形态学和优选构式形态学都尚未与 LFG 相接口，因此我们在此将它们搁置一旁。我们特别关注 PFM 和 DM 与 LFG 的接口。PFM 与 LFG 的历史至少可以追溯到 Sadler & Spencer (2004)。此外，PFM+LFG 也有新的兴趣（Dalrymple 2015, Dalrymple et al. 2019），以及对 DM+LFG 的近期兴趣（Melchin et al. 2020, Asudeh et al. 2021, Everdell et al. 2021, Asudeh & Siddiqi 2022）。

#subsec[LFG 与 PFM 的接口]

最早将 LFG 与范式功能形态学（Stump 2001, 2016, Spencer 2013）相接口的尝试，是由 Sadler & Nordlinger (2004, 2006) 为解释某些澳大利亚语言中高度复杂的格叠加而进行的，以及由 Ackerman & Stump (2004) 为处理迂说的一般问题而进行的。然而，所涉及数据和现象的复杂性，使得这两项合作都无法同时为 LFG 提供一个一般的实现性形态学理论。正如我们所见，Dalrymple (2015) 和 Dalrymple et al. (2019) 朝着这一方向迈出了步伐。尽管 Dalrymple 框架是一般的，并非专门针对 PFM，但 LFG 版本的强词汇主义、词汇完整原则（见下文 (38)）与 PFM 之间有着深层的兼容性。由于 Dalrymple (2015) 想必希望保留词汇完整性/强词汇主义——LFG 理论中传统/默认的立场——那么她设想一种基于词的形态学是很自然的。Thomas (2021: 22) 恰当地总结了这种潜在的兼容性：

#block(width: 92%, inset: (left: 0.8em), stroke: (left: 1.2pt + luma(120)))[
#set par(first-line-indent: 0pt, justify: true, leading: 0.75em)
#text(size: 9.4pt)[与许多其他形态学理论不同，“语素”的概念对 PFM 来说无关紧要：在词这一层级以下不存在形式—意义配对的概念，因为只有完全屈折的形式才与形态句法属性集相关联。这与 LFG 的词汇完整原则相一致，根据该原则，终端节点必须对应于完全屈折的词，而不是语素或其他词内元素。]
]

如果希望保留 LFG 的强词汇主义，使句法的基本构建块是词，那么将句法与一种基于词的形态学理论相接口就是有道理的。而 PFM 可以说是形式上发展最完善的实现性、基于词的形态学理论，因此是自然的选择。事实上，Thomas (2021: 23) 顺便指出，PFM 严格的形式化为 PFM 与 LFG 之间提供了另一个自然的兼容点：“PFM 与 LFG 一样，致力于形式上的明确性和严格的可检验性，以及计算上的可实现性。”

PFM 的基本主张是：词位被表示为形式与一组形态属性（以特征捕捉）的配对。因此，在 #box[$chevron.l X, sigma chevron.r$] 中，X 是形式，σ 是属性集合。范式函数通过将输入形式映射到输出形式（给定形态属性）来将词位与其屈折实现关联起来：

#ex(15)[
#align(center)[$chevron.l X, sigma chevron.r arrow.r.long^f chevron.l Y, sigma chevron.r$]
]

这些范式函数是用实现规则定义的，实现规则由表达规则（rules of exponence）和转指规则（rules of referral）组成。表达规则直接实现属性集。转指规则则将其属性集的实现转指给一个或多个其他实现规则。还有有限数量的其他规则类型；此外，Stump (2001) 的范式概念在 Stump (2016) 中得到了改进，后者通常称为 PFM2。不过，这一简单的说明对我们的目的已经足够。

PFM 中的实现规则被安排进有序的规则块中；但块内没有排序。给定 Panini 原则，块排序的效果模拟了连接，但允许一个形态综合形式（兼义形式）#footnote[请注意，在这一文献中，术语 portmanteau 的用法比我们这里更受限制。我们称之为兼义形式的，会被称为累积表达（cumulative exponence）。]阻断一个形态分析形式。在任意给定块中选择正确规则由 Paninian 阻断支配：在任意给定规则块中，能应用的最具体的规则必须应用。PFM 还假定一个称为恒等函数默认（Identity Function Default, IFD）的原则，它规定恒等函数是每个规则块的成员：如果没有其他规则适用，输出与输入相同。

以下斯瓦希里语将来时和过去时的规则（Stewart & Stump 2007: 402–403）说明了这一点，Thomas (2021: 22) 以简化形式呈现了这些规则。#footnote[这一简化没有涵盖 Stewart & Stump (2007) 的规则所捕捉的范式的所有细微差别。] 我们调整了表示方式，以与上面的 (15) 最大程度一致。

#ex(16)[
#grid(columns: (auto, 1fr), column-gutter: 0.7em, row-gutter: 0.3em,
  [Block A], [
    #set par(first-line-indent: 0pt, leading: 0.72em, spacing: 0.35em)
    $chevron.l X, sigma : {"cat: verb", "tns: fut"} chevron.r arrow.r chevron.l "ta" X, sigma chevron.r$ \
    $chevron.l X, sigma : {"cat: verb", "tns: past"} chevron.r arrow.r chevron.l "li" X, sigma chevron.r$ \
    $chevron.l X, sigma : {"cat: verb", "pol: neg", "tns: past"} chevron.r arrow.r chevron.l "ku" X, sigma chevron.r$
  ],
  [Block B], [
    #set par(first-line-indent: 0pt, leading: 0.72em, spacing: 0.35em)
    $chevron.l X, sigma : {"cat: verb", "agr(su):" {"pers": 1, "num": "sg"}} chevron.r arrow.r chevron.l "ni" X, sigma chevron.r$ \
    $chevron.l X, sigma : {"cat: verb", "agr(su):" {"pers": 2, "num": "sg"}} chevron.r arrow.r chevron.l "u" X, sigma chevron.r$ \
    $chevron.l X, sigma : {"cat: verb", "agr(su):" {"pers": 3, "num": "sg"}, "gen": {1, 2}} chevron.r arrow.r chevron.l "a" X, sigma chevron.r$ \
    $chevron.l X, sigma : {"cat: verb", "agr(su):" {"pers": 1, "num": "pl"}} chevron.r arrow.r chevron.l "tu" X, sigma chevron.r$ \
    $chevron.l X, sigma : {"cat: verb", "agr(su):" {"pers": 2, "num": "pl"}} chevron.r arrow.r chevron.l "m" X, sigma chevron.r$ \
    $chevron.l X, sigma : {"cat: verb", "agr(su):" {"pers": 3, "num": "pl"}, "gen": {1, 2}} chevron.r arrow.r chevron.l "wa" X, sigma chevron.r$
  ],
  [Block C], [
    $chevron.l X, {"cat: verb", "pol: neg"} chevron.r arrow.r chevron.l "ha" X, sigma chevron.r$
  ]
)
]

回想一下，根据 IFD，恒等函数 #box[$chevron.l X, sigma chevron.r arrow.r chevron.l X, sigma chevron.r$] 是每个规则块的成员。因此，例如我们看到，否定的第三人称单数过去时形式被正确地预测为 ha-a-ku-root，而不是 #raw("*ha-a-li-root")，因为兼义形式 ku 同时表达了过去时和否定。于是，从 Block A 中必须选择第三条规则。从 Block B 中，第三条规则最好地表达了这些特征。最后，给定输入特征，Block C 中的规则可以适用。结果就是合乎语法的 ha-a-ku-root，它经过音系缩短变成 ha-ku-root。

Sadler & Nordlinger (2004) 提出了一个 LFG 与 PFM 的接口，用于处理表现出该现象的澳大利亚语言（如 Kayardild、Martuthunira、Thalanyji、Wambaya）中的格叠加。Sadler & Nordlinger (2006) 随后呈现了实际的 PFM 形态学，即格叠加形态的实现。这两篇论文共同构成了 LFG 与 PFM 相接口的一个实例。Sadler & Nordlinger (2004: 172–180) 对以下来自 Martuthunira 的例子进行了详细分析（Dench 1995: 60, (3.15)）：

#ex(17)[
#grid(columns: (auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.22em,
  [], [Martuthunira], [],
  [Ngayu], [nhawu-lha], [ngurnu],
  [I], [saw-pst], [that.acc],
  [tharnta-a], [mirtily-marta-a], [thara-ngka-marta-a.],
  [euro-acc], [joey-prop-acc], [pouch-loc-prop-acc],
  [], [\“我看见那只袋鼠，它的育儿袋里有一只幼崽。”], []
)
]

Sadler & Nordlinger (2004: 174, (28)) 为 (17) 中的词 tharangkamartaa 提供了以下词位条目：#footnote[我们使用 Dalrymple 2015 的术语；见上文第 4 节。]

#ex(18)[
#align(center)[$chevron.l "thara", {"Case"_C : "loc", {"Case"_C : "prop", {"Case"_C : "acc"}}} chevron.r$]
]

Sadler & Nordlinger (2004: 174, (25)) 提供了这些格特征的以下解释：#footnote[他们的表格没有包括 acc，但其条目应当是什么从他们的 (30)（Sadler & Nordlinger 2004: 175）中很清楚。此外，我们调整了特征 adj 为集合值这一点，使用了符号 ∈。]

#ex(19)[
#table(columns: 2, align: (left, left), stroke: none,
  table.header([M-特征], [F-描写]),
  [$"Case"_C : "loc"$], [$(arrow.t "case") = "loc"$ \ $(arrow.t "adjloc") in arrow.t$],
  [$"Case"_C : "prop"$], [$(arrow.t "case") = "prop"$ \ $(arrow.t "adjprop") in arrow.t$],
  [$"Case"_C : "acc"$], [$(arrow.t "case") = "acc"$ \ $(arrow.t "obj")$]
)
]

在 Dalrymple (2015) 的记法中，这将是：#footnote[根据 Dalrymple (2015: 76) 的假定，单数是名词的默认数（即在没有 m-num 时，m-cat: n 引入 f-描写 {(↑num) = sg}），f-描写中的 (↑num) = sg 部分默认出现。]

#ex(20)[
#block(width: 100%)[
#set par(first-line-indent: 0pt, justify: false, leading: 0.72em, spacing: 0.38em)
#scale(78%, reflow: true)[
$cal(L) E chevron.l {"root: pouch"}, {(arrow.t "pred") = "pouch"}, "pouch"_1 chevron.r$ \
$R chevron.l "pouch"_1, "tharangkamartaa", "/t̪araŋkamaʈaa/", "m-features:" {"m-cat: n", "m-case: loc", {"m-case: prop", {"m-case: acc"}}} chevron.r$ \
$D chevron.l "pouch"_1, "m-features", "N", mat(delim: "[", (arrow.t "num") = "sg"; (arrow.t "case") = "loc"; ((arrow.t "adjloc") in arrow.t); ((arrow.t "adjloc") in arrow.t) "case" = "prop"; (arrow.t "adjprop") in arrow.t; ((arrow.t "adjprop") in arrow.t) "case" = "acc"; (arrow.t "obj") "adjprop" in arrow.t) chevron.r$ \
$cal(L) chevron.l "tharangkamartaa", "/t̪araŋkamaʈaa/", "N", mat(delim: "{", (arrow.t "pred") = "pouch"; (arrow.t "num") = "sg"; (arrow.t "case") = "loc"; (arrow.t "adjloc") in arrow.t; ((arrow.t "adjloc") in arrow.t) "case" = "prop"; (arrow.t "adjprop") in arrow.t; ((arrow.t "adjprop") in arrow.t) "case" = "acc"; (arrow.t "obj") "adjprop" in arrow.t) chevron.r$
]
]
]

这一复杂的词汇条目 ℒ_tharangkamartaa 许可以下 f-结构：

#ex(21)[
#align(center)[
#block(inset: (left: 0.2em, right: 0.2em))[
#set par(first-line-indent: 0pt, justify: false)
#lmat(
  ([$"obj"$], lmat(
    ([$"case"$], [$"acc"$]),
    ([$"adjprop"$], lset(
      (lmat(
        ([$"case"$], [$"prop"$]),
        ([$"adjloc"$], lset(
          (lmat(
            ([$"pred"$], [$"pouch"$]),
            ([$"num"$], [$"sg"$]),
            ([$"case"$], [$"loc"$])
          ),)
        ))
      ),)
    ))
  ))
)
]
]
]

因此，我们可以观察到，Dalrymple (2015) 的记法准确地从 Sadler & Nordlinger (2004: 178, (36)) 重建了预期的 f-结构。#footnote[忽略我们对 ∈ 的使用（他们将其简化掉了），以及 [num sg]，它来自 Dalrymple 的默认值；见上文脚注 14。]

然而，还有一些工作有待完成。tharangkamartaa 的实现如何根据词根、词位 ID 和 m-features 来确定？Dalrymple (2015) 的框架对此问题保持沉默，因为它意在作为 LFG 句法与实现性形态学之间的一般接口。为了保持一般性，该框架对表达问题保持沉默。如上所述，Sadler & Nordlinger (2006) 提供了一个 PFM 说明，我们可以将其插入 Dalrymple 框架。采用他们的提议（Sadler & Nordlinger 2004: 471, 23）——不过无论如何那是针对 Kayardild 而非 Martuthunira 的——我们得到以下格规则块，使用 Dalrymple (2015) 的 R 函数：

#ex(22)[
#grid(columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.35em,
  [a.], [$R chevron.l "pouch"_1, "tharangka", "/t̪araŋka/", {"m-cat: n", "m-case: loc"} chevron.r$],
  [b.], [$R chevron.l "pouch"_1, "tharangkamarta", "/t̪araŋkamaʈa/", {"m-cat: n", "m-case: prop"} chevron.r$],
  [c.], [$R chevron.l "pouch"_1, "tharangkamartaa", "/t̪araŋkamaʈaa/", {"m-cat: n", "m-case: acc"} chevron.r$]
)
]

这些函数对 s-形式的效果可以用以下简化的 PFM 表示来捕捉，它基于 (15)。#footnote[请注意，(23) 中的简化形式化没有考虑上文 (17) 中基于集合的嵌入。但应该很容易把他们函数输入的第二坐标替换为 contains(𝑓)，其中 contains 是一个递归搜索 𝜎 以寻找其参数 𝑓（一个特征，例如 m-case: loc）的函数。]

#ex(23)[
#block(width: 100%)[
#set par(first-line-indent: 0pt, justify: false, leading: 0.72em, spacing: 0.38em)
$chevron.l X, sigma : {"m-cat: n", "m-case: loc"} chevron.r arrow.r chevron.l X "ngka", sigma chevron.r$ \
$chevron.l X, sigma : {"m-cat: n", "m-case: prop"} chevron.r arrow.r chevron.l X "marta", sigma chevron.r$ \
$chevron.l X, sigma : {"m-cat: n", "m-case: acc"} chevron.r arrow.r chevron.l X "a", sigma chevron.r$
]
]

换句话说，在特征 m-cat: n 和 m-case: loc 的语境中，输入表达项随着额外的形态信息后缀 ngka 而扩展。在特征 m-cat: n 和 m-case: prop 的语境中，输入表达项随着额外的形态信息后缀 marta 而扩展。而在特征 m-cat: n 和 m-case: acc 的语境中，输入表达项随着额外的形态信息后缀 a 而扩展。

总之，LFG 中的许多工作都把范式功能形态学作为其形态学理论。PFM 是一种推演—实现性（inferential-realizational）形态学理论。它是基于词位的，是词与范式，并且假定强词汇主义。

#subsec[表达的目标]

实现性理论的共同点是形态学实现某些东西；它们不共同的是这些东西是什么。在像 PFM 这样的范式模型中，形态学实现一个词位以及一组固定属性的赋值。根据范式的定义，它必须是一组固定的属性。正如 Spencer (2013) 所指出的：

#block(width: 92%, inset: (left: 0.8em), stroke: (left: 1.2pt + luma(120)))[
#set par(first-line-indent: 0pt, justify: true, leading: 0.75em)
#text(size: 9.4pt)[在这种观念下，我们抽离于实际的词形，只考虑一个词位原则上可用的对立或对比集合。（Spencer 2013: 9）]
]

“体现一个词位所开放的对立集合的单元格集合”就是 Spencer (2013: 9) 所称的属性范式（property paradigm）。正是这个抽象，即属性范式，在 Spencer 所称的形式—属性范式（form-property paradigm；Spencer 2013: 9）中由词形（形式范式）来实现。在这种观念中，为了保持强词汇主义，只需有一个居间函数，将词位映射到句法词：

#ex(24)[
#align(center)[$"form-property paradigm" arrow.r.long^f "set of instantiated lexical entries for syntax"$]
]

如果映射本身有语法需要指称的特征，映射 f 可以是一个结构化映射。这可以表示为一个属性—值矩阵。换句话说，m-结构（见上文）是结构化映射 f 的一种可能刻画。而 AVM 也确实正是 Spencer (2013) 为结构化映射 f 建模的方式；见图 5。这个范式展示了俄语词位 delat′（“做”）的范式，它在现在时（delaj-）、不定式（dela-）和谓词形容词（delal-）中具有词干变体。

Ackerman & Stump (2004) 提出了一个先于 Spencer (2013) 且非常相似的提议，尽管发展得不如后者充分（因为前者是论文，后者是专著）。然而，值得阅读 Ackerman & Stump (2004) 的以下段落，以获得对 Spencer (2013) 形式—属性范式的不同视角，尤其是因为它更直接地涉及 LFG 结构：

#block(width: 92%, inset: (left: 0.8em), stroke: (left: 1.2pt + luma(120)))[
#set par(first-line-indent: 0pt, justify: true, leading: 0.75em)
#text(size: 9.4pt)[在区分词位的内容理论方面与形式理论方面时，我们将采用一种关于词库及其与 c-结构、f-结构和形态实现之关系的创新观念。在这种观念下，一种语言的词库在内容和形式方面是二分的：词库的一部分是其特征词库（lexemicon），其各个条目是承载词汇意义的词位；互补的部分是其特征词根库（radicon），其各个条目是词根，即形式的元素。一种语言特征词库的每个成员 L 都有一个相关联的内容范式 C-P(L)，使得 C-P(L) 中的每个单元格由 L 与一组完整形态句法属性的配对组成；我们把任何这样的配对称为内容单元格。关键的是，内容单元格表示语义上可解释的信息集合。相反，一种语言特征词根库的每个成员 r 都有一个相关联的形式范式 F-P(r)，使得 F-P(r) 中的每个单元格由 r 与一组区分性形态句法属性标签的配对组成；我们把任何这样的配对称为形式单元格。一种语言的形式单元格范式包含推演该语言内容范式单元格之形态实现所需的信息。（Ackerman & Stump 2004: 117–118）]
]

尽管他们的术语不同，但与 Spencer (2013) 有明显的对应关系。Ackerman & Stump (2004) 假定词库由两部分组成。第一部分是特征词库（lexemicon），它“有一个相关联的内容范式”。他们的内容范式对应于 Spencer 的属性范式。Ackerman & Stump (2004) 的词库的第二部分是特征词根库（radicon），它“有一个相关联的形式范式”。他们的形式范式对应于 Spencer 的形式范式。因此，合起来看，Ackerman & Stump (2004) 的词库等价于一组 Spencer (2013) 的形式—属性范式。因此，上面的 (24) 中的映射也准确地刻画了 Ackerman & Stump (2004) 的提议，该提议关于迂说——当一个范式单元格由多个词填充时。这一脉络的进一步工作可见于 Ackerman et al. (2011) 和 Spencer (2015) 等。我们选择描述 Spencer (2013) 和 Ackerman & Stump (2004) 的工作，是因为它们与 LFG 的紧密联系，但 PFM2（Stump 2016）也纳入了类似的原则。

这里的重要启示是：在基于词位的形态学中，存在一个从抽象属性范式——其特征是纯粹形态的——到句法的映射（结构化的或非结构化的）。人们可以设想让形态学直接实现句法表征，这是分布形态学（DM；Halle & Marantz 1993）及类似理论（如纳米句法；Starke 2009, Caha 2009）所采用的方法。这在（至少部分）强词汇主义上付出代价（如下文关于 (38) 的讨论），但它消除了属性范式的抽象。在像 DM 这样的语素模型中，形态学实现某种句法表征中终端的信息。必然会有关于句法的信息，但也可能有关于语义和语法其他方面的信息（如果它们被单独建模）。

#figblock(5, [俄语 DELAT′（“做”）的形式—属性范式。取自 Spencer (2013: 263, (56))；经许可使用。], [
#set par(first-line-indent: 0pt, justify: false)
#align(center)[
#lmat(
  ( [FORM], lmat(
    ([LI], [DELAT #h(0.25em) #numbox("1")]),
    ([MORSIG #numbox("3")], lmat(
      ([INFL], [AGR:[PERSON/NUMBER] #h(0.2em)]),
      ([MORCLASS #numbox("2")], lmat(
        ([MCAT], [V]),
        ([INFLCLASS], [#h(0.2em) Conj:1 aj])
      ))
    )),
    ([STEM], lmat(
      ([LI], [#numbox("1")]),
      ([MORSIG], [#numbox("3")]),
      ([INDEX], [0]),
      ([MORCLASS], [#numbox("2")]),
      ([PHON], [|del|])
    )),
    ([STEM], lmat(
      ([LI], [#numbox("1")]),
      ([MORSIG], [#numbox("3")]),
      ([INDEX], [StemPres]),
      ([MORCLASS], [#numbox("2")]),
      ([PHON], [|delaj|])
    )),
    ([STEM], lmat(
      ([LI], [#numbox("1")]),
      ([MORSIG], [#numbox("3")]),
      ([INDEX], [StemInf]),
      ([MORCLASS], [#numbox("2")]),
      ([PHON], [|dela|])
    )),
    ([STEM], lmat(
      ([LI], [#numbox("1")]),
      ([MORSIG], lmat(
        ([INFL], [AGR:[GENDER/NUMBER]]),
        ([INDEX], [StemL]),
        ([MORCLASS], lmat(
          ([MCAT], [PredA]),
          ([INFLCLASS], [VerbPast])
        )),
        ([PHON], [|delal|])
      ))
    ))
  ))
)
]
])

#subsec[LFG 与 DM 的接口]

在第 5.1 节中，我们探讨了 LFG 与 PFM 的配对，PFM 是一种推演—实现性形态学框架。在本节中，我们看到 LFG 与分布形态学（DM）的配对，后者是一种词汇—实现性（lexical-realizational）框架。这种组合称为词汇—实现功能语法（Lexical-Realizational Functional Grammar, LRFG；Asudeh & Siddiqi 2016, Melchin et al. 2020, Everdell et al. 2021, Asudeh & Siddiqi forthcoming）。LRFG 通过把信息从 c-结构映射到一种称为词汇结构（vocabulary structure）的实现（或表达形式，exponent）来完成这种 LFG 与 DM 的综合。

重要的是，LRFG 假定 c-结构终端不是词，而只是语法和语义信息，c-结构中没有包含关于形式的信息（例如 s-形式；见第 4.1 节）。这一事实，加上 LRFG 像 DM 一样假定高度精细的形态结构这一事实，使 LRFG 的 c-结构与 LFG 的 c-结构区分开来。然而，LRFG 使用 LFG 的形式机制，并假定相同类型的带标注 c-结构规则。在 LRFG 中，c-结构预终端中的范畴信息和 c-结构终端中的其他信息由 LRFG 的 ν 对应函数实现为词汇结构（v(ocabulary)-structures）。由于 LRFG 假定 LFG 对应架构的一个版本（Kaplan 1989, 1995），v-结构所表达的信息并非纯粹句法的。v-结构也表达关于语义的信息（编码在 Glue 语义学的意义构造子中；见 Asudeh 2023 [本卷]），并且确实可以表达信息结构或任何其他在对应架构的不同模块中编码的语法方面。

LRFG 力求在 LFG 解释非构型性优势的基础上，增加 DM 解释多式综合（polysynthesis）的优势。这两种属性在非欧洲语言中经常共同出现。LRFG 还力求解释芬兰语和土耳其语这样的高度黏着语言。此外，由于实现模块 v-结构 与韵律结构相接口，LRFG 借鉴了现有的 LFG 工作，特别是 Bögel (2015) 关于附着词排序的工作，并将其扩展到词缀添加。Asudeh et al. (2022) 发展了 v-结构与 p(韵律)-结构之间（通过 ρ 对应函数）以及 p-结构到 p(音系)-串（通过 o 对应函数）的映射。

#figblock(6, [LRFG 版本的 LFG 对应架构。取自 Melchin et al. (2020: 271)；经许可使用。], [
#set par(first-line-indent: 0pt, justify: false)
#set text(size: 8.2pt)
#align(center)[
#canvas(length: 1cm, {
  draw.content((8.4, 0.0), text(weight: "bold")[形式])
  draw.content((8.4, -6.4), text(weight: "bold")[意义])
  draw.content((2.3, -1.55), align(center)[词汇\ 结构])
  draw.content((5.6, -1.55), align(center)[韵律\ 结构])
  draw.content((9.4, -1.55), align(center)[音系\ 串])
  draw.content((2.3, -4.35), align(center)[功能\ 结构])
  draw.content((5.6, -4.35), align(center)[语义\ 结构])
  draw.content((9.4, -4.35), align(center)[信息\ 结构])
  draw.content((0.65, -2.95), align(center)[成分\ 结构])
  draw.content((13.35, -2.95), [⟨形式，意义⟩])
  for (x, y) in ((1.0, -2.95), (2.3, -1.95), (5.6, -1.95), (9.4, -1.95), (2.3, -3.95), (5.6, -3.95), (9.4, -3.95), (12.7, -2.95)) {
    draw.circle((x, y), radius: 0.07, fill: black, stroke: none)
  }
  draw.line((1.3, -2.72), (1.98, -2.18), mark: (end: "stealth"), stroke: 0.55pt)
  draw.content((1.42, -2.32), [$nu$])
  draw.line((2.58, -1.95), (5.3, -1.95), mark: (end: "stealth"), stroke: 0.55pt)
  draw.content((3.9, -2.22), [$rho$])
  draw.line((5.88, -1.95), (9.1, -1.95), mark: (end: "stealth"), stroke: 0.55pt)
  draw.content((7.45, -2.22), [$o$])
  draw.line((1.3, -3.18), (1.98, -3.72), mark: (end: "stealth"), stroke: 0.55pt)
  draw.content((1.42, -3.58), [$phi$])
  draw.line((2.58, -3.95), (5.3, -3.95), mark: (end: "stealth"), stroke: 0.55pt)
  draw.content((3.9, -4.22), [$sigma$])
  draw.line((5.88, -3.95), (9.1, -3.95), mark: (end: "stealth"), stroke: 0.55pt)
  draw.content((7.45, -4.22), [$iota$])
  draw.line((2.3, -2.12), (2.3, -3.78), stroke: (paint: black, thickness: 0.55pt, dash: "dashed"))
  draw.content((2.0, -2.95), [$Phi$])
  draw.line((9.68, -2.1), (12.45, -2.78), mark: (end: "stealth"), stroke: 0.55pt)
  draw.content((10.75, -2.2), [$Gamma_1$])
  draw.line((9.68, -3.8), (12.45, -3.12), mark: (end: "stealth"), stroke: 0.55pt)
  draw.content((10.75, -3.85), [$Gamma_2$])
})
]
])

图 6 展示了 LRFG 版本的 LFG 对应架构，它表明 LRFG 与 LFG 之间有许多共享之处。然而，在 LRFG 中没有一个词库馈入 c-结构。相反，LRFG 中有一个词汇库（Vocabulary），它由一组映射组成，这些映射从包含范畴信息和 f-描写的 n 元组映射到实现输入内容的词汇结构。在最近关于形态语义学的 LRFG 工作中（Asudeh & Siddiqi 2022），我们建议，为了 ν 映射的目的，可以把 f-描写有益地划分为一个由关于语法中非 f-结构方面的信息（特别是用于组合语义学的 Glue 意义构造子）组成的集合，以及由 f-描写其余部分组成的集合，后者是关于 f-结构的信息。#footnote[新的第三坐标也可能潜在地包括 i-结构信息；或者，将其放在单独的第四坐标中可能更好。我们计划在未来的工作中探讨这一点。] 以下例子展示了奥吉布瓦语和英语中 see 的词根的词汇项（Vocabulary Items, VIs）（Asudeh & Siddiqi 2022）：#footnote[我们将很快介绍桥接函数 Φ。]

#ex(25)[
#grid(columns: (auto, auto), column-gutter: 0.8em, row-gutter: 0.25em,
  [奥吉布瓦语], [$chevron.l "√", Phi {(arrow.t "pred") = "see"}, {"see" : (arrow.t "obj")_sigma ⊸ (arrow.t "subj")_sigma ⊸ arrow.t_sigma} chevron.r arrow.r.long^nu "waab"$]
)
]

#ex(26)[
#grid(columns: (auto, auto), column-gutter: 0.8em, row-gutter: 0.25em,
  [英语], [$chevron.l "√", Phi {(arrow.t "pred") = "see"}, {"see" : (arrow.t "obj")_sigma ⊸ (arrow.t "subj")_sigma ⊸ arrow.t_sigma} chevron.r arrow.r.long^nu "see"$]
)
]

输入的第一坐标是 c-结构范畴的列表，通常长度为 1。然而，它实际上是 c-结构中预终端的有序列表，在跨越（spanning）的情况下列表可以更长（Ramchand 2008, Haugen & Siddiqi 2016, Svenonius 2016, Merchant 2015），这在 DM 的某些版本中用于兼义现象。其结果类似于 Wescoat (2002, 2005, 2007) 为 LFG 提出的词汇共享（Lexical Sharing）模型，但像 DM 一样，它坚持认为词的复杂内部结构是句法的一部分。

在上面的情况中，列表长度为 1，且唯一的范畴是 √，即所有词根的范畴。第二坐标使用桥接函数 Φ，将 f-描写映射到它所描写的 f-结构集合。第三坐标不受 Φ 约束，包含在 Glue 意义构造子中建模的语义信息。

意义构造子是两个逻辑中的项的配对（冒号是一个未解释的配对符号）：

#ex(27)[
#align(center)[$cal(M) : G$]
]

ℳ 是意义语言的一个表达式——任何支持 lambda 演算的东西。G 是线性逻辑（Girard 1987）的一个表达式，它基于一个句法分析来指定语义组合，该分析把 G 中的一般项实例化到一个特定的句法结构。

意义构造子在组合语义学的线性逻辑证明中充当前提。考虑例 (28)。

#ex(28)[
#align(center)[Alex likes Blake.]
]

我们从相关的 VIs 得到以下意义构造子。

#ex(29)[
#align(center)[
#set par(first-line-indent: 0pt, leading: 0.72em)
#grid(columns: (auto, auto), column-gutter: 0.8em, row-gutter: 0.25em,
  [意义构造子：], [$"alex" : a$],
  [], [$"blake" : b$],
  [], [$lambda y. lambda x. "like"(y)(x) : b ⊸ a ⊸ l$]
)
]
]

请注意，#box[$lambda y. lambda x. "like"(y)(x)$] 与 just #raw("like") 是 η 等价的，但使用展开形式有助于使以下证明的结构更明显。

#ex(30)[
#align(center)[
#set par(first-line-indent: 0pt, leading: 0.78em, spacing: 0.4em)
#grid(columns: 1, row-gutter: 0.32em, align: center,
  [#box(stroke: 0.4pt, inset: 3pt)[$"alex" : a$] \ #box(stroke: 0.4pt, inset: 3pt)[$lambda y. lambda x. "like"(y)(x) : b ⊸ a ⊸ l$] \ #box(stroke: 0.4pt, inset: 3pt)[$"blake" : b$]],
  [#box(stroke: 0.4pt, inset: 3pt)[$lambda x. "like"("blake")(x) : a ⊸ l$]],
  [$"like"("blake")("alex") : l$]
)
]
]

在证明中，(29) 中的意义构造子用方框显示，以帮助不熟悉 Glue 的读者；这本身并不是证明的一部分。它突出了意义构造子与组合推导出的意义之间的区别。关于 Glue 语义学的简要概述，见 Asudeh (2022)；Asudeh 2023 [本卷]。

回想 (25) 中奥吉布瓦语 waab 的词汇项：

#ex(31)[
#align(center)[$chevron.l "√", Phi {(arrow.t "pred") = "see"}, {"see" : (arrow.t "obj")_sigma ⊸ (arrow.t "subj")_sigma ⊸ arrow.t_sigma} chevron.r arrow.r.long^nu "waab"$]
]

这一信息在 c-结构中可以表示如下：

#ex(32)[
#align(center)[
#set text(size: 9pt)
#canvas(length: 1cm, {
  draw.content((0, 0), [$"√"$])
  draw.line((0, -0.18), (0, -0.55), stroke: 0.55pt)
  draw.content((0, -0.85), [$(arrow.t "PRED") = "‘see’"$])
  draw.content((0, -1.38), [$"see" : (arrow.t "OBJ")_sigma ⊸ (arrow.t "SUBJ")_sigma ⊸ arrow.t_sigma$])
})
]
]

该 c-结构由通常类型的 c-结构规则许可，但包含像 √ 这样在 LFG 中不太熟悉的范畴。因此，许可 (32) 中 c-结构的带标注 c-结构规则如下，将母范畴和 √ 的姐妹范畴都留作未指定：

#ex(33)[
#block(breakable: false)[
#grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.22em, align: horizon,
  [$X^n$], [$arrow.r$], [$"√"$], [], [$X^m, m <= n$],
  [], [], [$arrow.t = arrow.b$], [], [$arrow.t = arrow.b$]
)]
]

请注意，是 Xₘ 在与 √ 构成的共中心结构（co-head structure）中投射出 c-结构母节点 Xₙ。因此，X 必然是一个功能范畴（Bresnan et al. 2016: 第 6 章）。

简言之，我们可以把词汇项的左侧看作一个树可容纳条件（tree admissibility condition；McCawley 1968），施加在一个子树上，该子树的预终端产出是 ν 函数第一坐标中的范畴列表，使得第二坐标中的 f-描写和第三坐标中的意义构造子是其中终端产出的并集。或者，我们可以用终端扩展来思考，例如：

#ex(34)[
#align(center)[$"√" arrow.r {{(arrow.t "pred") = "see", "see" : (arrow.t "obj")_sigma ⊸ (arrow.t "subj")_sigma ⊸ arrow.t_sigma}, ⋮}$]
]

我们更倾向于树可容纳的路径，但请注意，无论我们走这条路径还是终端扩展路径，词汇项的输入侧都没有关于形式的信息。那是 ν 对应函数的任务。回想一下，ν 把 c-结构终端和 c-结构范畴信息映射到 v-结构，如 (25–26) 所示。

以下是来自奥吉布瓦语（Anishinaabemowin，阿尔冈昆语族；Melchin et al. 2020: 288）的一个例子：

#ex(35)[
#block(breakable: false)[
#set par(first-line-indent: 0pt, leading: 0.72em, spacing: 0.38em)
奥吉布瓦语 \
#grid(columns: 7, column-gutter: 0.55em, row-gutter: 0.3em, align: center,
  [gi-], [gii-], [waab], [-am], [-igw], [-naan], [-ag],
  [2], [pst], [see], [vta], [inv], [1pl], [3pl]
)
#v(0.18em)
“他们看见了我们（包含式）。”
]
]

LRFG 的 c-结构、f-结构以及从 c-结构到 v-结构的 ν 对应如图 7 所示（Melchin et al. 2020: 288）。注意，我们只展示了每个 v-结构的形式部分，并且只使用了正字法而非音位表征。v-结构还最低限度地包含韵律信息——例如关于音系依存（如附着化）以及宿主身份（如词缀添加）的信息——以及任何纯粹的形态信息（如屈折类）。Asudeh et al. (2022) 提出了 (36) 中示意化的 v-结构表示。

#ex(36)[
#block(breakable: false)[
#align(center)[
#set text(size: 8.4pt)
#lmat(
  ([phon(ological) rep(resentation)], [音系实现与条件]),
  ([p(rosodic) frame], [韵律单位]),
  ([p(rosodic) level], [1 | 2]),
  ([dep(endence)], [{左, 右}]),
  ([class], [{屈折类}]),
  ([type], [动词性 | 名词性 | 形容词性]),
  ([host], lmat(
    ([identity], [姑母 | 侄女]),
    (lset(
      (lmat(
        ([phon.rep], […]),
        ([pframe], […]),
        ([plevel], […]),
        ([class], […]),
        ([type], […])
      ),)
    ),)
  ))
)
]
]
]

#figblock(7, [奥吉布瓦语 gigiiwaabamigwnaanag（“他们看见了我们（包含式）”）的 LRFG c-结构、f-结构和（简化的）v-结构。], [
#set par(first-line-indent: 0pt, justify: false)
#set text(size: 7.3pt)
#align(center)[
#canvas(length: 1cm, {
  let ln = (paint: black, thickness: 0.5pt)
  let dash = (paint: black, thickness: 0.5pt, dash: "dashed")
  let node(x, y, body) = draw.content((x, y), body)
  let edge(x1, y1, x2, y2) = draw.line((x1, y1), (x2, y2), stroke: ln)
  let ann(x, y, body) = draw.content((x, y), box(fill: white, inset: 1.2pt, text(size: 6.6pt, body)))
  // 树节点
  node(4.5, 0.0, [S])
  node(4.5, -0.9, [TP])
  node(1.5, -1.8, [Pers])
  node(6.5, -1.8, [T′])
  node(1.5, -2.65, [#raw("@INCLUSIVE(↑)")])
  node(5.2, -2.95, [T])
  node(9.8, -2.95, [AgrP])
  node(5.2, -3.75, [$(arrow.t "TENSE") = "PST"$])
  node(8.0, -3.75, [Agr′])
  node(11.3, -3.75, [Num])
  node(6.6, -4.55, [VoiceP])
  node(9.2, -4.55, [Agr])
  node(5.3, -5.35, [vP])
  node(7.8, -5.35, [Voice])
  node(4.0, -6.15, [$"√"$])
  node(6.0, -6.15, [v])
  node(4.0, -6.85, [$(arrow.t "PRED") = "‘see’"$])
  node(6.0, -6.85, [#raw("@VTA")])
  node(7.8, -5.9, [#raw("@INVERSE")])
  node(9.55, -6.0, align(center)[
    #text(size: 6.0pt)[
      $(arrow.t "SUBJ PRED") = "‘pro’"$ \
      #raw("@INCLUSIVE")#box[$(arrow.t "SUBJ")$] \
      #raw("@PLURAL")#box[$(arrow.t "SUBJ")$] \
      $(arrow.t "OBJ PRED") = "‘pro’"$ \
      #raw("@PROXIMATE")#box[$(arrow.t "OBJ")$] \
      #raw("@PLURAL")#box[$(arrow.t "OBJ")$]
    ]
  ])
  node(11.85, -4.35, [#raw("@NUMSUFF(AN-PLURAL)")])
  // 树边
  edge(4.5, -0.2, 4.5, -0.7)
  ann(4.95, -0.45, [$arrow.t = arrow.b$])
  ann(5.55, -0.45, [#raw("@ROOT")])
  edge(4.2, -1.08, 1.8, -1.62)
  ann(2.85, -1.38, [$(arrow.t "MINUSR") = arrow.b$])
  edge(4.8, -1.08, 6.25, -1.62)
  ann(6.9, -1.42, [${(arrow.t "TENSE") | (arrow.t "TENSE") = "PRS"}$])
  edge(1.5, -2.0, 1.5, -2.48)
  edge(6.25, -2.0, 5.35, -2.78)
  ann(5.85, -2.38, [$arrow.t = arrow.b$])
  edge(6.75, -2.0, 9.55, -2.78)
  ann(8.15, -2.38, [$arrow.t = arrow.b$])
  edge(5.2, -3.15, 5.2, -3.55)
  edge(9.6, -3.15, 8.15, -3.58)
  ann(8.95, -3.35, [$arrow.t = arrow.b$])
  edge(10.0, -3.15, 11.15, -3.58)
  ann(10.65, -3.35, [$arrow.t = arrow.b$])
  edge(7.8, -3.95, 6.75, -4.38)
  ann(7.35, -4.15, [$arrow.t = arrow.b$])
  edge(8.2, -3.95, 9.05, -4.38)
  ann(8.7, -4.15, [$arrow.t = arrow.b$])
  edge(6.4, -4.75, 5.4, -5.18)
  ann(5.95, -4.95, [$arrow.t = arrow.b$])
  edge(6.8, -4.75, 7.75, -5.18)
  ann(7.35, -4.95, [$arrow.t = arrow.b$])
  edge(5.15, -5.55, 4.1, -5.98)
  ann(4.65, -5.75, [$arrow.t = arrow.b$])
  edge(5.45, -5.55, 5.95, -5.98)
  ann(5.75, -5.75, [$arrow.t = arrow.b$])
  edge(4.0, -6.4, 4.0, -6.62)
  edge(6.0, -6.4, 6.0, -6.62)
  edge(7.8, -5.55, 7.8, -5.72)
  edge(9.2, -4.75, 9.2, -5.05)
  edge(11.3, -3.95, 11.3, -4.25)
  // 终端词串
  for (x, t) in ((2.0, [gi-]), (3.2, [gii-]), (4.4, [waab]), (5.6, [-am]), (6.8, [-igw]), (8.0, [-naan]), (9.2, [-ag])) {
    draw.content((x, -7.75), t)
  }
  // ν 映射（折线）
  let nu(a, b, c, d, e, f, lx, ly) = {
    draw.line((a, b), (c, d), (e, f), mark: (end: "stealth"), stroke: ln)
    draw.content((lx, ly), [$nu$])
  }
  nu(1.5, -2.85, 1.25, -5.0, 2.0, -7.58, 1.15, -4.55)
  nu(5.2, -4.1, 3.0, -5.2, 3.2, -7.58, 3.0, -4.75)
  nu(4.0, -7.15, 4.15, -7.35, 4.4, -7.58, 4.55, -7.25)
  nu(6.0, -7.15, 5.85, -7.35, 5.6, -7.58, 6.1, -7.25)
  nu(7.8, -6.25, 7.3, -6.75, 6.8, -7.58, 7.3, -6.65)
  nu(9.35, -6.75, 8.7, -7.12, 8.0, -7.58, 8.65, -7.3)
  nu(11.85, -4.65, 11.95, -7.05, 9.2, -7.58, 11.7, -6.0)
  // f-结构
  draw.content((12.55, -0.5), [
    #fs(
      ("pred", "‘see’"),
      ("tense", "pst"),
      ("subj", fs(("pred", "‘pro’"), ("num", "pl"), ("pers", fs(("speak", "+"), ("hear", "+"), ("part", "+"), ("prox", "+"), ("anim", "+"), ("ent", "+"))))),
      ("obj", fs(("pred", "‘pro’"), ("num", "pl"), ("pers", fs(("prox", "+"), ("anim", "+"), ("ent", "+")))))
    )
  ])
  // φ 虚线
  draw.line((4.75, -0.25), (12.1, -0.45), mark: (end: "stealth"), stroke: dash)
  draw.content((8.3, 0.05), [$phi$])
  draw.line((6.85, -2.05), (12.1, -1.6), mark: (end: "stealth"), stroke: dash)
  draw.content((9.45, -1.62), [$phi$])
  draw.line((11.55, -3.85), (12.1, -3.2), mark: (end: "stealth"), stroke: dash)
  draw.content((11.75, -3.35), [$phi$])
})
]
])

一个 v-结构因此是一个特征结构，它最少包含关于形式和形态音系的信息（phon.rep、pframe、plevel 和 dep）、真正的形态信息（class、type），以及（在相关时）关于其宿主的形态句法信息。所有特征都可以保持未指定（即，当它们在定义该 v-结构的描写中没有被提及时）。

LRFG 与 LFG 之间明显的对比点涉及词汇主义假设（Chomsky 1970, Lapointe 1980）：

#ex(37)[
#grid(columns: (auto, 1fr), column-gutter: 0.7em,
  [词汇主义假设], [没有句法规则可以指称形态结构的元素。（Lapointe 1980: 8）]
)
]

在 LFG 中，这通过词汇完整原则来捕捉，采用如下表述：

#ex(38)[
#grid(columns: (auto, 1fr), column-gutter: 0.7em,
  [词汇完整性], [形态上完整的词是 c-结构树的叶子，并且每个叶子对应一个且仅一个 c-结构节点。（Bresnan et al. 2016: 92）]
)
]

这一陈述包含两部分：

#glist-enum(
  [LRFG 支持“每个叶子对应一个且仅一个 c-结构节点”这一部分。],
  [LRFG 拒绝“形态上完整的词是 c-结构树的叶子”这一部分。]
)

显然，LRFG 中的 c-结构叶子/终端不是“形态上完整的词”。c-结构叶子/终端是映射到形式的特征束，但形式本身不是终端节点的一部分；因此为第 2 点。然而，LRFG 的 c-结构中从未出现多重支配（multidominance）；因此为第 1 点。

然而，请注意，(38) 的定义中“形态上完整的词”这一概念未被分析。事实上，“形态上完整的词”是否是一个融贯的概念还远不清楚（讨论见，例如 Anderson 1982）。根本问题在于，有多个相关的词性（wordhood）概念，它们并不对齐于单一类型的对象，使我们能够指着它明确而自信地称之为词（Di Sciullo & Williams 1987）。#footnote[这是一个漫长而广泛的讨论，我们在这里无法充分处理。] 事实上，词的音系、句法和语义方面之间可能存在不匹配（Marantz 1997）。当然，LFG 对应架构正是围绕模块之间不匹配的概念设计的，这延续到了 LRFG 中。

#subsubsec[表达的条件]

回想一下，表达函数（#box[$arrow.r.long^nu$]）把三元组映射到一个 v-结构。三元组的第一个参数是一个预终端范畴列表，通常长度为 1，它们按照在树中出现的线性顺序排列。第二个参数本身是一个函数 Φ，它把一个 f-描写映射到满足该描写的 f-结构集合；即 #box[$Phi(d in D) = {f in F | f models d}$]，其中 D 是有效 f-描写的集合，F 是 f-结构的集合。#footnote[我们感谢 Ron Kaplan（私人通信）对这一点所作的讨论。任何剩余的错误由我们自己负责。] 第三个参数是一个包含 Glue 语义学（Glue；Dalrymple 1999, 2001, Dalrymple et al. 2019, Asudeh 2012, 2022）意义构造子的集合。

设 #box[$V_i$] 是某种语言 L 中表达函数 ν 的定义域，即 L 中词汇项输入的集合。我们写 #box[$V_i(alpha)$] 表示某个特定词汇项 α 的定义域。我们写 #box[$pi_n(V_i(alpha))$] 表示 #box[$V_i(alpha)$] 的第 n 个投影。#footnote[这个 π 只是检索函数参数的标准记号，不应被误认为对应函数。] 例如，#box[$pi_1(V_i(alpha))$] 返回词汇项 α 输入的第一投影中的 c-结构列表。以下关于表达的条件基于 ν 对应函数的输入侧（Asudeh & Siddiqi 2022）。#footnote[请注意，所有这些条件都是 Paninian 式的，这在形态分析中很典型。PFM 中的类似物实际上称为 Panini 原则（Stump 2001），而在 DM 中称为子集原则（Subset Principle；Halle & Marantz 1993）。]

#ex(39)[
#block(width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.74em, spacing: 0.4em)
#box[$"MostInformative"_c (alpha, beta)$] 返回 α、β 中具有最长重叠 c-结构范畴列表的那一个。

*直觉。* 尽可能基于 c-结构理由偏向兼义形式。选择实现更多范畴列表的 VI。

*形式化。* 我们定义一个函数 span，用于比较两个列表是否重叠。#footnote[Asudeh & Siddiqi (2022) 将 span 定义如下：#box[$"span"("list"_1, "list"_2) = cases("first"("list"_1) = "first"("list"_2) and "span"("rest"("list"_1), "rest"("list"_2)), "list"_1 != "elist" and "list"_2 = "elist")$]]

给定两个词汇项 α 和 β，
$"MostInformative"_c (alpha, beta) = cases(
  alpha & "若" pi_1(V_i(alpha)) = f and pi_1(V_i(beta)) = g and "span"(f, g),
  beta & "若" pi_1(V_i(alpha)) = f and pi_1(V_i(beta)) = g and "span"(g, f),
  bot & "否则"
)$
]
]

#ex(40)[
#block(width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.74em, spacing: 0.4em)
#box[$"MostInformative"_f (alpha, beta)$] 返回 α、β 中在把 Φ 应用于 α/β 所收集的 f-描写后返回的 f-结构集合中具有最具体 f-结构的那一个。

*直觉。* 尽可能基于 f-结构理由偏向兼义形式。选择定义了包含更多特征集合的 f-结构的 VI。

*形式化。* 使用 f-结构上的真包含（proper subsumption）关系（Bresnan et al. 2016: 第 5 章）来捕捉这一直觉。

给定两个 VI，α 和 β，
$"MostInformative"_f (alpha, beta) = cases(
  alpha & "若" exists f forall g. f in pi_2(V_i(alpha)) and g in pi_2(V_i(beta)) and g ⊏ f,
  beta & "若" exists f forall g. f in pi_2(V_i(beta)) and g in pi_2(V_i(alpha)) and g ⊏ f,
  bot & "否则"
)$
]
]

#ex(41)[
#block(width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.74em, spacing: 0.4em)
#box[$"MostInformative"_s (alpha, beta)$] 返回具有更具体意义的那个词汇项。

*直觉。* 尽可能基于语义理由偏向兼义形式。选择外延在语义上更充实的 VI。

*形式化。* 使用集合指称表达式上的真子集关系来捕捉这一直觉。

给定两个词汇项 α 和 β，
$"MostInformative"_s (alpha, beta) = cases(
  alpha & "若" f = pi_3(V_i(alpha)) and g = pi_3(V_i(beta)) and ⟦ f ⟧ subset ⟦ g ⟧,
  beta & "若" f = pi_3(V_i(alpha)) and g = pi_3(V_i(beta)) and ⟦ g ⟧ subset ⟦ f ⟧,
  bot & "否则"
)$
]
]

此外，还有一个关于表达的约束，涉及 ν 对应函数的输出（Asudeh & Siddiqi 2022），即韵律和音系信息的表达。设 #box[$V_o$] 是某种语言 L 中表达函数 ν 的余定义域，即 L 中词汇项输出的集合。我们写 #box[$V_o(alpha)$] 表示某个特定词汇项 α 的余定义域（即输出词汇结构）。

#ex(42)[
#block(width: 100%)[
#set par(first-line-indent: 0pt, leading: 0.74em, spacing: 0.4em)
#box[$"MostSpecific"(alpha, beta)$] 返回在其音系语境上具有最多限制的那个词汇项。

*直觉。* 尽可能偏向词缀。

*形式化。* 使用特征结构——即 v-结构——上的真包含关系来捕捉这一直觉。

给定两个词汇项 α 和 β，
$"MostSpecific"(alpha, beta) = cases(
  alpha & "若" (V_o(beta) "host") ⊏ (V_o(alpha) "host"),
  beta & "若" (V_o(alpha) "host") ⊏ (V_o(beta) "host"),
  bot & "否则"
)$
]
]

结果是，MostSpecific 选择其输出 v-结构在 host 特征上具有更具体内容的 VI。#footnote[请注意，如果 (𝑓 feat) 不存在，(𝑓 feat) 解析为空特征结构，记作 ⊥（不要与上述约束中明确提到的 ⊥ 混淆），因为它是 f-结构格的下确界。空 f-结构包含所有 f-结构。因此，如果 (𝑣 host) 不存在，但 (𝑣′ host) 存在，那么 (𝑣 host) ⊏ (𝑣′ host) 返回真。如果 (𝑣′ host) 也不存在，那么 (𝑣 host) ⊏ (𝑣′ host) 返回假，因为 ⊥ 真包含 ⊥ 是假的。]

请注意，#box[$"MostInformative"_c$] 和 #box[$"MostInformative"_f$] 是形态句法约束，#box[$"MostInformative"_s$] 是形态语义约束，而 MostSpecific 是形态音系约束。还请注意，每个约束都可能导致平局，用 ⊥ 表示。然而，结构之间的映射/接口存在规律性，因此所有四个约束都产生 ⊥ 是不太可能的。我们目前不知道有任何经验案例值得这样的分析。最后，重要的是要注意，这些约束同时且普遍地适用（只要它们能够适用），很像 LFG 中的标准约束和等式。没有约束排序，约束也不是软约束。#footnote[一位匿名审稿人想知道，如果一个约束选择 α 而另一个选择 β，系统会怎么做。这是一个有趣的问题，值得进一步研究，我们感谢审稿人强调了这一点。]

总之，LRFG 是 LFG 的一个子框架，它以保守的方式使用 LFG 形式机制。然而，LRFG 理论对传统 LFG 理论作出了一些不同的假定。也就是说，它重新排列了对应架构，添加了一个具有新属性的新结构（v-结构），只支持词汇完整原则的一部分，并且拥有比标准 LFG 更精细的 c-结构，以提供一种基于语素的形态学理论。这些理论区分归因于 DM 的影响，因为 LRFG 也是 DM 的一个子框架。

正如其名称所示，词汇—实现功能语法是一种词汇—实现性的形态学理论。它是基于语素的、项目与排列的、形态句法的。

#sec[结语]

LFG 的一个特点是它的 f-描写，它们既可以出现在词汇条目中，也可以出现在 c-结构节点上。结果是，形态学和句法都可以对 f-结构作出贡献。这种形态学与句法之间的“共同语言”使 LFG 得以对形态学的确切性质保持不可知。在其最初仅作为基于 c-结构和 f-结构的句法理论的解释中，这相当无害。但一旦提出一个一般的语法架构——对应架构（Kaplan 1989, 1995），LFG 就开始需要对它如何与形态学相接口提供更好的说明。

在早期 LFG 中，形态学通常以增量方式处理，使用与许可 c-结构相同类型的带标注短语结构规则，但其范畴是形态的而非句法的。然而，形态学理论总体上一直在趋同于这样一个观念：形态学是实现性的，而不是增量性的。因此，更近的工作集中在根据与实现性形态学的接口来探索句法—形态接口（Dalrymple 2015, Dalrymple et al. 2019: 第 12 章）。这项工作可以被视为提供了 LFG 句法与某种实现性形态学之间的通用适配器。过去几十年来，LFG 形态学的大部分理论工作都集中在使 LFG 与范式功能形态学相接口。其他近期工作则以 LRFG 的形式提出了另一种选择，该框架使 LFG 与分布形态学相接口。

LFG 中存在两种不同的形态实现方法，即 PFM 和 LRFG，这反映了对“形态复杂性”作为一组需要解释的现象的两种不同解释。范式形态复杂性（参见，例如 Baerman et al. 2017）涉及同形合并、词根异形和模板形态学的复杂模式。组合形态复杂性涉及连接形态学，其结构似乎编码了句法结构，换句话说，是我们前理论地称为词的东西内部的结构。PFM 处理前一种形态复杂性，而 LRFG 处理后一种。

#sec[致谢]

我们感谢 Farrell Ackerman、Jim Blevins、Greg Stump 和 Andy Spencer 在过去几年中就不言及的一些问题所作的富有成果的讨论。特别要感谢 Greg 阅读了本材料的一些前身，尤其是第 2 节。我们还感谢我们在 LRFG 项目中的学生†和合作者‡：Oleg Belyaev‡、Bronwyn Bjorkman‡、Tina Bögel‡、Veronica Burrage†、Michael Everdell‡、Paul B. Melchin‡、Will Oxford‡ 和 Sam Turnbull†。感谢本论文的匿名审稿人帮助我们改进论文，包括指出一些严重错误。最后但绝对并非最不重要的是，我们感谢 Mary Dalrymple 承担了编辑本卷这一艰巨任务，感谢她对本论文的耐心和帮助，以及她自己关于 LFG 形态学的工作所给予我们的启发。所有剩余的錯誤和误解都由我们自己负责。

#sec[缩略语]

除了来自莱比锡标注惯例（Leipzig Glossing Conventions）的缩略语外，本章还使用以下缩略语。

#grid(columns: (auto, 1fr), column-gutter: 1.2em, row-gutter: 0.25em,
  [inv], [inverse voice（逆态）],
  [prop], [proprietive case（所有格/具有格）],
  [vta], [verb transitive animate object（及物有生动宾动词）]
)

#refhead()

#refitem[Ackerman, Farrell & Gregory T. Stump. 2004. Paradigms and periphrastic expression: A study in realization-based lexicalism. In Louisa Sadler & Andrew Spencer (eds.), Projecting morphology, 111–157. Stanford: CSLI Publications.]

#refitem[Ackerman, Farrell, Gregory T. Stump & Gert Webelhuth. 2011. Lexicalism, periphrasis, and implicative morphology. In Robert D. Borsley & Kersti Börjars (eds.), Non-transformational syntax: Formal and explicit models of grammar, 325–358. Oxford: Wiley-Blackwell. DOI: 10.1002/9781444395037.ch9.]

#refitem[Anderson, Stephen R. 1982. Where’s morphology? Linguistic Inquiry 13(4). 571–612.]

#refitem[Anderson, Stephen R. 1992. A-morphous morphology. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511586262.]

#refitem[Aronoff, Mark. 1976. Word formation in generative grammar. Cambridge, MA: The MIT Press.]

#refitem[Aronoff, Mark. 1994. Morphology by itself: Stems and inflectional classes. Cambridge, MA: The MIT Press.]

#refitem[Asudeh, Ash. 2012. The logic of pronominal resumption (Oxford Studies in Theoretical Linguistics). Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780199206421.001.0001.]

#refitem[Asudeh, Ash. 2022. Glue semantics. Annual Review of Linguistics 8. 321–341. DOI: 10.1146/annurev-linguistics-032521-053835.]

#refitem[Asudeh, Ash. 2023. Glue semantics. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 651–697. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185964.]

#refitem[Asudeh, Ash, Tina Bögel & Daniel Siddiqi. 2022. Modelling exponents. Presented at MoMOT 2022, UQAM.]

#refitem[Asudeh, Ash, Paul B. Melchin & Daniel Siddiqi. 2021. Constraints all the way down: DM in a representational model of grammar. In Proceedings of the 39th West Coast Conference on Formal Linguistics. To appear. Somerville, MA: Cascadilla Press.]

#refitem[Asudeh, Ash & Daniel Siddiqi. 2016. Realizational-Lexical Morphology for LFG. Presented at the Analyzing Morphological Systems Conference, Lyon, France, 20 June, 2016.]

#refitem[Asudeh, Ash & Daniel Siddiqi. 2022. Realizational morphosemantics in LRFG. In Miriam Butt, Jamie Y. Findlay & Ida Toivonen (eds.), Proceedings of the LFG ’22 conference, 20–40. Stanford: CSLI Publications. https://ojs.ub.uni-konstanz.de/lfg/index.php/main/article/view/20/20.]

#refitem[Asudeh, Ash & Daniel Siddiqi. Forthcoming. Constraint-based morphosyntax. Cambridge, UK: Cambridge University Press. With Oleg Belyaev, Bronwyn M. Bjorkman, Tina Bögel, Michael Everdell, Paul B. Melchin, and Will Oxford.]

#refitem[Baerman, Matthew, Dunstan Brown & Greville G. Corbett. 2017. Morphological complexity. Cambridge, UK: Cambridge University Press. DOI: 10.1017/9781316343074.]

#refitem[Baker, Mark C. 1985. The Mirror Principle and morphosyntactic explanation. Linguistic Inquiry 16. 373–415.]

#refitem[Baker, Mark C. 1988. Incorporation: A theory of grammatical function changing. Chicago: University of Chicago Press.]

#refitem[Baker, Mark C. 2006 [1983]. Objects, themes and lexical rules in Italian. In Miriam Butt & Tracy Holloway King (eds.), Lexical semantics in LFG, 11–57. Stanford: CSLI Publications. Originally published as Levin, Rappaport & Zaenen (1983: 1–45).]

#refitem[Beard, Robert. 1995. Lexeme-morpheme base morphology. Albany, NY: State University of New York Press.]

#refitem[Becker, Thomas. 1993. Back-formation, cross-formation, and ‘bracketing paradoxes’ in paradigmatic morphology. In Geert Booij & Jaap Van Marle (eds.), Yearbook of morphology 1993, 1–25. Dordrecht: Springer Netherlands. DOI: 10.1007/978-94-017-3712-8_1.]

#refitem[Beesley, Kenneth R. & Lauri Karttunen. 2003. Finite state morphology. Stanford: CSLI Publications.]

#refitem[Bhatt, Rajesh. 2005. Long distance agreement in Hindi-Urdu. Natural Language & Linguistic Theory 23. 757–807. DOI: 10.1007/s11049-004-4136-0.]

#refitem[Bjorkman, Bronwyn M., Elizabeth Cowper, Daniel Curry Hall, Jennice Hinds, Louise Koren & Dan Siddiqi. 2021. Morphological upstaging and ‘markedness’. In Angelica Hernández & Chris Plyley (eds.), Proceedings of the Canadian Linguistic Association ’21.]

#refitem[Blevins, James P. 2018. Word and paradigm morphology. Oxford: Oxford University Press.]

#refitem[Blevins, James P., Farrell Ackerman, Robert Malouf & Michael Ramscar. 2016. Morphology as an adaptive discriminative system. In Daniel Siddiqi & Heidi Harley (eds.), Morphological metatheory, 59–94. Amsterdam: John Benjamins. DOI: 10.1075/la.229.10ble.]

#refitem[Bögel, Tina. 2015. The syntax-prosody interface in Lexical Functional Grammar. Konstanz: University of Konstanz. (Doctoral dissertation).]

#refitem[Bögel, Tina. 2023. Prosody and its interfaces. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 779–821. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185970.]

#refitem[Booij, Geert. 1996. Inherent versus contextual inflection and the split morphology hypothesis. In Geert Booij & Jaap van Marle (eds.), Yearbook of morphology 1995. Dordrecht: Kluwer. DOI: 10.1007/978-94-017-3716-6_1.]

#refitem[Booij, Geert. 2002. The morphology of Dutch. Oxford: Oxford University Press. DOI: 10.1093/oso/9780198838852.001.0001.]

#refitem[Booij, Geert. 2010. Construction morphology. Oxford: Oxford University Press.]

#refitem[Bresnan, Joan. 1982. The passive in lexical theory. In Joan Bresnan (ed.), The mental representation of grammatical relations, 3–86. Cambridge, MA: The MIT Press.]

#refitem[Bresnan, Joan, Ash Asudeh, Ida Toivonen & Stephen Wechsler. 2016. Lexical-Functional Syntax. 2nd edn. (Blackwell Textbooks in Linguistics 16). Malden, MA: Wiley-Blackwell.]

#refitem[Butt, Miriam. 1993. A reanalysis of long distance agreement in Urdu. In Joshua S. Guenter, Barbara A. Kaiser & Cheryl C. Zoll (eds.), Proceedings of the 19th annual meeting of the Berkeley Linguistics Society, vol. 19, 52–63. DOI: 10.3765/bls.v19i1.1495.]

#refitem[Butt, Miriam, Tracy Holloway King, María-Eugenia Niño & Frédérique Segond. 1999. A grammar writer’s cookbook. Stanford: CSLI Publications.]

#refitem[Butt, Miriam, María-Eugenia Niño & Frederique Segond. 1996. Multilingual processing of auxiliaries in LFG. In D. Gibbon (ed.), Natural language processing and speech technology: Results of the 3rd KONVENS conference, 111–122. Berlin: Mouton de Gruyter.]

#refitem[Caballero, Gabriela. 2008. Choguita Rarámuri (Tarahumara) phonology and morphology. University of California, Berkeley. (Doctoral dissertation).]

#refitem[Caballero, Gabriela & Sharon Inkelas. 2013. Word construction: Tracing an optimal path through the lexicon. Morphology. DOI: 10.1007/s11525-013-9220-x.]

#refitem[Caha, Pavel. 2009. The nanosyntax of case. University of Tromsø. (Doctoral dissertation).]

#refitem[Chomsky, Noam. 1957. Syntactic structures. The Hague: Mouton. DOI: 10.1515/9783110218329.]

#refitem[Chomsky, Noam. 1965. Formal properties of grammars. In Duncan Luce, Robert Bush & Eugene Galanter (eds.), Handbook of mathematical psychology, vol. 2, 323–418. New York: Wiley & Sons.]

#refitem[Chomsky, Noam. 1970. Remarks on nominalization. In Roderick A. Jacobs & Peter S. Rosenbaum (eds.), Readings in English transformational grammar, 184–221. Waltham, MA: Ginn.]

#refitem[Dalrymple, Mary (ed.). 1999. Semantics and syntax in Lexical Functional Grammar: The resource logic approach (Language, Speech, and Communication). Cambridge, MA: The MIT Press. DOI: 10.7551/mitpress/6169.001.0001.]

#refitem[Dalrymple, Mary. 2001. Lexical Functional Grammar (Syntax and Semantics 34). New York: Academic Press. DOI: 10.1163/9781849500104.]

#refitem[Dalrymple, Mary. 2015. Morphology in the LFG architecture. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’15 conference, 64–83. Stanford: CSLI Publications.]

#refitem[Dalrymple, Mary, John J. Lowe & Louise Mycock. 2019. The Oxford reference guide to Lexical Functional Grammar. Oxford: Oxford University Press. DOI: 10.1093/oso/9780198733300.001.0001.]

#refitem[Dalrymple, Mary & Louise Mycock. 2011. The prosody-semantics interface. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’11 conference, 173–193. Stanford: CSLI Publications.]

#refitem[Dench, Alan. 1995. Martuthunira: A language of the Pilbara Region of Western Australia. Canberra: Pacific Linguistics.]

#refitem[Di Sciullo, Anna Maria & Edwin Williams. 1987. On the definition of word (Linguistic Inquiry Monographs 14). Cambridge, MA: The MIT Press.]

#refitem[Everdell, Michael, Paul B. Melchin, Ash Asudeh & Daniel Siddiqi. 2021. Beyond c-structure and f-structure: On the argument-adjunct distinction in O’dam. In Miriam Butt, Jamie Y. Findlay & Ida Toivonen (eds.), Proceedings of the LFG ’21 conference, 125–145. Stanford: CSLI Publications. https://csli-publications.stanford.edu/LFG/LFG-2021/lfg2021-emas.pdf.]

#refitem[Falk, Yehuda N. 2001. Lexical-Functional Grammar: An introduction to parallel constraint-based syntax. Stanford: CSLI Publications.]

#refitem[Forst, Martin & Tracy Holloway King. 2023. Computational implementations and applications. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 1083–1123. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185986.]

#refitem[Frank, Anette & Annie Zaenen. 2002. Tense in LFG: Syntax and morphology. In Hans Kamp & Uwe Reyle (eds.), How we say WHEN it happens: Contributions to the theory of temporal reference in natural language. Reprinted in Sadler & Spencer (2004: 23-66). Tübingen: Niemeyer. DOI: 10.1515/9783110923537.]

#refitem[Girard, Jean-Yves. 1987. Linear logic. Theoretical Computer Science 50. 1–102. DOI: 10.1016/0304-3975(87)90045-4.]

#refitem[Halle, Morris & Alec Marantz. 1993. Distributed morphology and the pieces of inflection. In Kenneth Hale & Samuel Jay Keyser (eds.), The view from Building 20: Essays in linguistics in honor of Sylvain Bromberger, 111–176. Cambridge, MA: The MIT Press.]

#refitem[Harris, Alice C. 2016. Multiple exponence. Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780190464356.001.0001.]

#refitem[Haspelmath, Martin & Andrea Sims. 2010. Understanding morphology. 2nd edn. New York: Routledge. DOI: 10.4324/9780203776506.]

#refitem[Haugen, Jason D. & Daniel Siddiqi. 2016. Towards a restricted realizational theory: Multimorphemic monolistemicity, portmanteaux, and post-linearization spanning. In Daniel Siddiqi & Heidi Harley (eds.), Morphological metatheory, 343–386. Amsterdam: John Benjamins. DOI: 10.1075/la.229.12hau.]

#refitem[Hockett, Charles. 1954. Two models of grammatical description. Word 10(2–3). 210–234. DOI: 10.1080/00437956.1954.11659524.]

#refitem[Inkelas, Sharon. 2016. Affix ordering in Optimal Construction Morphology. In Daniel Siddiqi & Heidi Harley (eds.), Morphological metatheory, 479–511. Amsterdam: John Benjamins. DOI: 10.1075/la.229.16ink.]

#refitem[Inkelas, Sharon, Teresa McFarland & Anne Pycha. 2006. The flip side of blocking: Multiple exponence in an optimization framework. Unpublished manuscript, University of California, Berkeley.]

#refitem[Ishikawa, Akira. 1985. Complex predicates and lexical operations in Japanese. Stanford: Stanford University. (Doctoral dissertation).]

#refitem[Joshi, Aravind K., K. Vijay-Shanker & David Weir. 1991. The convergence of mildly context-sensitive formalisms. In Peter Sells, Stuart M. Shieber & Thomas Wasow (eds.), Foundational issues in natural language processing. Cambridge, MA: The MIT Press.]

#refitem[Kaplan, Ronald M. 1989. The formal architecture of Lexical-Functional Grammar. Journal of Information Science and Engineering 5. 305–322. Revised version published as Kaplan (1995).]

#refitem[Kaplan, Ronald M. 1995. The formal architecture of Lexical-Functional Grammar. In Mary Dalrymple, Ronald M. Kaplan, John T. III Maxwell & Annie Zaenen (eds.), Formal issues in Lexical-Functional Grammar, 7–27. Stanford: CSLI Publications. Earlier version published as Kaplan (1989).]

#refitem[Kaplan, Ronald M. & Martin Kay. 1994. Regular models of phonological rule systems. Computational Linguistics 20. 331–478.]

#refitem[Kiraz, George Anton. 2001. Computational nonlinear morphology: With emphasis on Semitic languages. Cambridge, UK: Cambridge University Press.]

#refitem[Lapointe, Steven. 1980. A theory of grammatical agreement. University of Massachusetts, Amherst. (Doctoral dissertation).]

#refitem[Levin, Lori S., Malka Rappaport & Annie Zaenen (eds.). 1983. Papers in Lexical-Functional Grammar. Bloomington, IN: Indiana University Linguistics Club.]

#refitem[Luís, Ana & Ricardo Bermúdez-Otero (eds.). 2016. The morphome debate. Oxford: Oxford University Press. DOI: 10.1093/acprof:oso/9780198702108.001.0001.]

#refitem[Maiden, Martin. 2018. The Romance verb: Morphomic structure and diachrony. Oxford: Oxford University Press.]

#refitem[Marantz, Alec. 1997. No escape from syntax: Don’t try morphological analysis in the privacy of your own lexicon. University of Pennsylvania Working Papers in Linguistics 4(2).]

#refitem[Masini, Francesca & Jenny Audring. 2018. Construction morphology. In The Oxford handbook of morphological theory, 365–389. Oxford: Oxford University Press. DOI: 10.1093/oxfordhb/9780199668984.013.25.]

#refitem[McCarthy, John J. & Alan Prince. 1993. Generalized alignment. In Geert Booij & Jaap van Marle (eds.), Yearbook of morphology, 79–153. Dordrecht: Kluwer Academic Publishers. DOI: 10.1007/978-94-017-3712-8_4.]

#refitem[McCawley, James D. 1968. Concerning the base component of a transformational grammar. Foundations of Language 4(3). 243–269.]

#refitem[Melchin, Paul B., Ash Asudeh & Daniel Siddiqi. 2020. Ojibwe agreement in Lexical-Realizational Functional Grammar. In Miriam Butt & Ida Toivonen (eds.), Proceedings of the LFG ’20 conference, 268–288. Stanford: CSLI Publications. https://csli-publications.stanford.edu/LFG/LFG-2020/lfg2020-mas.pdf.]

#refitem[Merchant, Jason. 2015. How much context is enough? Two cases of span-conditioned stem allomorphy. Linguistic Inquiry 46(2). 273–303. DOI: 10.1162/ling_a_00182.]

#refitem[Mycock, Louise & John J. Lowe. 2013. The prosodic marking of discourse functions. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’13 conference, 440–460. Stanford: CSLI Publications.]

#refitem[Nordlinger, Rachel. 1997. Constructive case: Dependent-marking nonconfigurationality in Australia. Stanford: Stanford University. (Doctoral dissertation).]

#refitem[Nordlinger, Rachel. 1998. Constructive case: Evidence from Australian languages. Stanford: CSLI Publications.]

#refitem[Orgun, Cemil Orhan & Ronald L. Sprouse. 1999. From “MParse” to “Control”: Deriving ungrammaticality. Phonology 16(2). 191–224. DOI: 10.1017/s0952675799003747.]

#refitem[Partee, Barbara H., Alice ter Meulen & Robert E. Wall. 1990. Mathematical methods in linguistics. Dordrecht: Kluwer Academic Publishers. DOI: 10.1007/978-94-009-2213-6.]

#refitem[Prince, Alan & Paul Smolensky. 2004. Optimality theory: Constraint interaction in Generative Grammar. Oxford/Malden: Blackwell. DOI: 10.1002/9780470759400.]

#refitem[Ramchand, Gillian. 2008. Verb meaning and the lexicon: A first phase syntax. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511486319.]

#refitem[Roark, Brian & Richard Sproat. 2007. Computational approaches to morphology and syntax. Oxford: Oxford University Press.]

#refitem[Sadler, Louisa & Rachel Nordlinger. 2004. Relating morphology to syntax. In Louisa Sadler & Andrew Spencer (eds.), Projecting morphology, 159–186. Stanford: CSLI Publications.]

#refitem[Sadler, Louisa & Rachel Nordlinger. 2006. Case stacking in realizational morphology. Linguistics 44(3). 459–487. DOI: 10.1515/ling.2006.016.]

#refitem[Sadler, Louisa & Andrew Spencer (eds.). 2004. Projecting morphology. Stanford: CSLI Publications.]

#refitem[Selkirk, Elisabeth O. 1982. English word structure. Cambridge, MA: The MIT Press.]

#refitem[Spencer, Andrew. 2013. Lexical relatedness: A paradigm-based model. Oxford: Oxford University Press.]

#refitem[Spencer, Andrew. 2015. Participial relatives in LFG. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’15 conference, 378–398. Stanford: CSLI Publications.]

#refitem[Starke, Michal. 2009. Nanosyntax: A short primer to a new approach to language. Nordlyd 36(1). 1–6.]

#refitem[Stewart, Thomas & Gregory T. Stump. 2007. Paradigm Function Morphology and the morphology–syntax interface. In Gillian Ramchand & Charles Reiss (eds.), The Oxford handbook of linguistic interfaces, 383–421. Oxford: Oxford University Press. DOI: 10.1093/oxfordhb/9780199247455.013.0013.]

#refitem[Stump, Gregory T. 2001. Inflectional morphology: A theory of paradigm structure. Cambridge, UK: Cambridge University Press. DOI: 10.1017/cbo9780511486333.]

#refitem[Stump, Gregory T. 2016. Inflectional paradigms: Content and form at the syntax-morphology interface. Cambridge, UK: Cambridge University Press.]

#refitem[Svenonius, Peter. 2016. Spans and words. In Daniel Siddiqi & Heidi Harley (eds.), Morphological metatheory, 201–222. Amsterdam: John Benjamins. DOI: 10.1075/la.229.07sve.]

#refitem[Thomas, Amanda. 2021. Divergence and mismatches in Portuguese morphology and syntax. University of Oxford. (D.Phil. Thesis).]

#refitem[Trommer, Jochen. 2016. A postsyntactic morphome cookbook. In Daniel Siddiqi & Heidi Harley (eds.), Morphological metatheory, 59–94. Amsterdam: John Benjamins. DOI: 10.1075/la.229.03tro.]

#refitem[Wescoat, Michael T. 2002. On lexical sharing. Stanford: Stanford University. (Doctoral dissertation).]

#refitem[Wescoat, Michael T. 2005. English nonsyllabic auxiliary contractions: An analysis in LFG with lexical sharing. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’05 conference, 468–486. Stanford: CSLI Publications.]

#refitem[Wescoat, Michael T. 2007. Preposition-determiner contractions: An analysis in Optimality-Theoretic Lexical-Functional Grammar with lexical sharing. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’07 conference, 439–459. Stanford: CSLI Publications.]
