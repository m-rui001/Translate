#import "../template.typ": *

#h1[附录 A　术语表]
#byline[玛丽·达尔林普尔（Mary Dalrymple）]
#affil[牛津大学]

#block(width: 100%, above: 0em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em)
  #set text(size: 8.4pt, fill: luma(85))
  Mary Dalrymple. 2023. Glossary. In Mary Dalrymple (ed.), _Handbook of Lexical Functional Grammar_, 2127–2149. Berlin: Language Science Press. DOI: 10.5281/zenodo.10186056.
]

// ---------------- 术语条目辅助 ----------------
// 每行一条：左列粗体术语，右列释义（含英文原术语括注）。
#let ent(cn, en, body) = (
  block(width: 100%)[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0pt)
    #text(size: 9.2pt, weight: "bold", fill: c-main-d, cn)
  ],
  block(width: 100%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.76em, spacing: 0.35em)
    #text(size: 9.2pt)[
      #if en != none [
        #text(size: 7.8pt, fill: luma(115), "（" + en + "）")
        #if en.len() > 20 { linebreak() } else { h(1em) }
      ]
      #body
    ]
  ],
)

#let gl = (
  // ---------- 符号 ----------
  ent("↑", "‘up’", "在短语结构规则中女儿范畴的标注里，指与母节点对应的 f-结构。见 Belyaev 2023c：4.2［本卷］。"),
  ent("↓", "‘down’", "在短语结构规则中女儿范畴的标注里，指出现在该标注所在女儿节点上、与该女儿节点对应的 f-结构。见 Belyaev 2023c：4.2［本卷］。"),
  ent("ˆ∗", none, "在短语结构规则中女儿节点的标注里，指成分结构树中的母节点。见 Belyaev 2023c：4.2［本卷］。"),
  ent("∗", none, "在短语结构规则中女儿节点的标注里，指出现该 ∗ 标注的女儿节点。见 Belyaev 2023c：4.2［本卷］。"),
  ent("<∗", none, "在短语结构规则中女儿节点的标注里，指出现该标注的女儿节点的直接左姐妹。见 Belyaev 2023a：4.2.1［本卷］。"),
  ent("∗>", none, "在短语结构规则中女儿节点的标注里，指出现该标注的女儿节点的直接右姐妹。见 Belyaev 2023a：4.2.1［本卷］。"),
  ent("←", none, "在离路径约束中，指紧包含出现该标注的特征的 f-结构。见 Belyaev 2023a：3.2.2［本卷］。"),
  ent("→", none, "在离路径约束中，指出现该标注的特征的 f-结构值。见 Belyaev 2023a：3.2.2［本卷］。"),
  ent(">f", none, "见 Functional precedence（功能先序）。"),
  ent("=c", none, "见 Constraining equation（约束等式）。"),
  ent("⊸", none, "见 Linear implication（线性蕴涵）。"),
  ent("∧", none, "见 Conjunction（合取）。"),
  ent("∣", none, "见 Disjunction（析取）。"),
  ent("∨", none, "见 Disjunction（析取）。"),
  ent("/", none, "位于短语结构规则中女儿列表的末尾：见“忽略”算子（‘Ignore’ operator）。"),
  ent("\\", none, "跟在 f-结构指称之后：见 Restriction（限制）。"),
  ent("_", none, "位于符号之后：见 Instantiated symbol（实例化符号）。"),
  ent(",（逗号）", none, "在短语结构规则中位于女儿范畴之间：见 ID/LP rule（ID/LP 规则）。在短语结构规则中位于由方括号括起的范畴序列之间：见“洗牌”算子（‘Shuffle’ operator）。"),
  ent("φ projection", "φ 投射", "φ 投射是从成分结构节点到其对应功能结构的投射函数。"),
  ent("−1", none, "见 Inverse correspondence function（逆对应函数）。"),
  ent("ϵ", none, "空串。"),
  ent("X⁰", "X0", "在 X 阶理论中，零层或词汇范畴，通常为单个词。例如名词 horse 属于范畴 N⁰，可以作为范畴为 NP 的短语的中心词。"),
  ent("X′", none, "在 X 阶理论中，由 X 中心词投射出的单杠层范畴。"),
  ent("X̂", none, "见 Non-projecting word（非投射词）。"),
  ent("A-结构", "A-structure", "论元结构中所含信息的语言表征。"),

  // ---------- A–B ----------
  ent("adj", none, "附加语语法功能。在功能结构中，它是其值为一组 f-结构的特征。"),
  ent("附加语控制", "Adjunct control", "一种控制结构，其中主句的一个论元与状语从句中未显式表达的论元之间成立控制关系。见 Vincent 2023［本卷］。"),
  ent("照应控制", "Anaphoric control", "一种控制结构，其中主句的论元被要求与封闭小句（如 comp）的主语同指。见 Vincent 2023［本卷］。"),
  ent("带标注的短语结构规则", "Annotated phrase structure rule", "女儿范畴带有标注的短语结构规则，标注是对其所对应的功能结构及其他表征层级的约束。见 Belyaev 2023c：4.2［本卷］。"),
  ent("论元结构", "Argument structure", "语言结构的一个层级，表征与确定谓词论元的句法角色相关的意义方面。其表征称为 A-结构。见 Findlay et al. 2023［本卷］；历史视角见 Booth & Butt 2023：3.2［本卷］。"),
  ent("原子值", "Atomic values", "没有内部结构的特征值，与功能结构或语义形式等复杂值相对。"),
  ent("属性", "Attribute", "见 Feature（特征）。"),
  ent("属性—值矩阵", "Attribute-value matrix", "见 Attribute-value structure（属性—值结构）。"),
  ent("属性—值结构", "Attribute-value structure", "包含属性（特征）和值的结构，通常以列表形式图示：每行含一个属性及其值，整个列表括在方括号中。功能结构通常表示为属性—值结构。"),
  ent("逆向控制", "Backward control", "一种控制结构，其中控制者显式出现在嵌入小句中，而被控制的论元位于主句中。见 Vincent 2023［本卷］。"),
  ent("逆向提升", "Backward raising", "一种具有提升结构全部分布性质的结构，只是嵌入主语出现在嵌入小句中而不在主句中。见 Vincent 2023［本卷］。"),

  // ---------- C ----------
  ent("C", none, "见 CP。"),
  ent("c-统制", "C-command", "成分结构树节点之间的一种关系。人们提出了若干略有不同的 c-统制定义，但一种常见的定义是：节点 n1 c-统制节点 n2，当且仅当支配 n1 的所有节点也都支配 n2。"),
  ent("c-先序", "C-precedence", "成分结构树节点之间成立的从左到右的先序关系。见 Belyaev 2023a：3.2.6［本卷］及 Rákosi 2023：2.3［本卷］。"),
  ent("c-结构", "C-structure", "见 Constituent structure（成分结构）。"),
  ent("CAT 谓词", "CAT predicate", "一种把功能结构与通过 φ 投射的逆对应到它的成分结构节点范畴标签联系起来的谓词。CAT 取两个论元：一个 f-结构，以及一个成分结构范畴标签集合。CAT 规定要求至少有一个与指定 f-结构对应的 c-结构节点具有该集合中的某个标签。例如，假设 f-结构 f 通过逆 φ 对应与标为 NP、N′、N 的 c-结构节点相关；此时下列谓词全部成立：CAT(f, {NP, N′, N})；CAT(f, {NP})；CAT(f, {NP, AP})。CAT 谓词按分配方式解释，因而有助于描写异类范畴并列：若 f 是表示一个并列结构的一组 f-结构，则 f 中每个 f-结构都必须对应至少一个标签属于该集合的节点。例如，规定 CAT(f, {AP, PP}) 允许 f 对应 AP 的并列、PP 的并列，或由 AP 与 PP 组成的异类范畴并列。见 Patejuk 2023［本卷］。有时还采用一个相关定义：在 Belyaev 2023c［本卷］、Bond 2023［本卷］和 Sadler 2023［本卷］中，CAT 是作用于 f-结构的函数，返回该 f-结构所对应的 c-结构节点的标签集合。按此定义，若 f 与范畴为 NP、N′、N 的 c-结构节点相关，则 CAT(f) = {NP, N′, N}。"),
  ent("clause-type", "小句类型", "其值为小句类型的特征。典型值有 decl（陈述）、imp（祈使）和 int（疑问）。有时写作 cltype。"),
  ent("cltype", none, "见 clause-type（小句类型）。"),
  ent("共描写", "Codescription", "同时对多个语言结构层级进行描写，与“通过分析来描写”相对。见 Belyaev 2023c：5［本卷］。"),
  ent("（f-结构）共同中心词", "(F-structure) Co-head", "在成分结构中，若两个 X⁰ 节点对应同一功能结构，则它们互为 f-结构共同中心词。"),
  ent("连贯性", "Coherence", "要求 f-结构不得包含谓词（即 pred 特征的语义形式值）未选定的可支配语法功能。见 Belyaev 2023a：3.4.3［本卷］。"),
  ent("comp", none, "通常与小句补足语相联系的语法功能。"),
  ent("Comp,X", none, "在成分结构中，X 的补足语；即与中心词 X⁰ 互为姐妹的 X′ 的非中心词女儿。见 X-bar theory（X 阶理论）。"),
  ent("compform", none, "其值为补足化词形式的特征，例如英语中的 that 或 whether。有时写作 comp-form，尤其在 ParGram 语法中。"),
  ent("完整性", "Completeness", "要求谓词（即 pred 特征的语义形式值）所要求的所有可支配语法功能都必须出现。见 Belyaev 2023a：3.4.2［本卷］。"),
  ent("复合范畴", "Complex category", "由范畴标签（如 I、NP 或 V′）和一组特征或参数组成的成分结构范畴。例如 VP[fin] 是复合范畴，其范畴为 VP，参数为表示限定的 ‘fin’。见 Booth & Butt 2023：4.2［本卷］；从实现视角的讨论见 Forst & King 2023：2.2［本卷］。"),
  ent("复合谓词", "Complex predicate", "一种结构，其中功能结构中的谓词数量与成分结构中表达这些谓词的词形数量之间不匹配。见 Andrews 2023b［本卷］。"),
  ent("concat", none, "XLE 中的内置模板，接受两个或更多论元。除最后一个论元外，所有论元都被连接起来，结果就是最后一个论元。例如在 @(CONCAT look ‘- up %FN) 中，第一论元是 ‘look’，第二论元是 ‘-’（在 XLE 中必须用反引号显式加引号），第三论元是 ‘up’，而 %FN 将是 ‘look-up’。"),
  ent("concord", none, "其值为包含某些一致特征（通常包括 gend、num 和 case 及其值）的 f-结构的特征。见 Haug 2023a：3［本卷］。"),
  ent("配置性语言", "Configurational language", "见 Configurationality（配置性）。"),
  ent("配置性", "Configurationality", "一种语言类型，其中语法功能通常或总是与特定的成分结构位置相联系。另见 Non-configurationality（非配置性）。"),
  ent("conj", none, "其值为并列短语中连词形式的特征，例如英语中的 and 或 or。有时表示为 conjform 或 conjtype。"),
  ent("conjform", none, "见 conj。"),
  ent("conjtype", none, "见 conj。"),
  ent("功能描写的合取", "Conjunction of functional descriptions", "功能描写的合取通常是隐含的，但有时表示为 ∧。"),
  ent("（守恒）原则", "(Principle of) Conservation", "对语言推导的一般约束，要求每一对对应结构之间的信息量（大小）保持有界关系。这是许多重要计算问题可判定性的一个充分条件。见 Kaplan & Wedekind 2023［本卷］。"),
  ent("一致性", "Consistency", "要求一个特征恰好只有一个值，而不多于一个值。见 Belyaev 2023a：3.4.1［本卷］。"),
  ent("成分结构", "Constituent structure", "表示词序和短语成分结构的语言层级，表示为短语结构树。见 Belyaev 2023c：3［本卷］及 Andrews 2023a［本卷］；历史视角见 Booth & Butt 2023：4［本卷］。"),
  ent("受限词汇共享", "Constrained lexical sharing", "一种受限制的词汇共享理论。见 Booth & Butt 2023：4.4［本卷］。"),
  ent("约束等式", "Constraining equation", "一种必须对功能描写中所有定义等式的最小 f-结构解成立的等式。约束等式与定义等式的区别在于等号上出现下标 c：=c。见 Belyaev 2023a：3.2.2［本卷］。"),
  ent("建构性格", "Constructive case", "一种观点，认为论元上的格规定决定其语法角色。在形式上，建构性格规定通过由内而外功能不确定性来编码。见 Butt 2023［本卷］。"),
  ent("控制", "Control", "a) 一种结构，其中一个从句中的显式论元与另一个从句（最常见但不必然是更高从句）中的显式论元部分或完全同指，并受其决定。有若干子类型：附加语控制、逆向控制、穷尽控制、隐含控制、部分控制、分裂控制。b) 分析此类结构的机制，即功能控制、照应控制、准照应控制。见 Vincent 2023［本卷］。"),
  ent("复制提升", "Copy raising", "一种结构，其中嵌入谓词的主语论元实现为主句动词的语法主语，其在嵌入小句中的位置由代词复制品占据，如英语 Sarah_i seems like she_i is asleep。见 Vincent 2023［本卷］。"),
  ent("对应函数", "Correspondence function", "将一个语言结构层级的成分与另一个层级的成分联系起来的函数。例如 φ 投射是联系成分结构节点与功能结构的对应函数。"),
  ent("CP", "complementizer phrase", "原为“补足化词短语”，一种成分结构范畴。现用于指由完整小句以及可能的附加成分（如补足化词或移位短语）组成的短语。"),
  ent("D", none, "限定词（Determiner）。见 DP。"),
  ent("LFG 的可判定性定理", "Decidability theorems for LFG", "可判定性可与分析、生成或语言系统的其他性质相关。例如，若一个语言系统的分析问题可判定，则对任意给定句子，都能在有限计算步内确定它是否被该系统某个特定语法所许可（接纳）。若并非总能作出这一判定，则该系统的分析问题不可判定。LFG 的分析问题已被证明在某些约束下可判定：早期表述中的非分支支配约束现已由语言学上更适当的适当锚定条件取代。见 Kaplan & Wedekind 2023［本卷］。"),

  // ---------- D–E ----------
  ent("定义等式", "Defining equation", "一种要求 f-结构包含具有特定值的特征的等式。见 Belyaev 2023c：4.1［本卷］及 Belyaev 2023a：3.2.1［本卷］。另见 Constraining equation（约束等式）。"),
  ent("通过分析来描写", "Description by analysis", "根据另一个层级的性质描写某一语言结构层级，与共描写相对。见 Belyaev 2023c：5［本卷］。"),
  ent("差别性宾语标记", "Differential object marking", "宾语的非一致语法标记。见 Zaenen (2023) 和 Laczkó (2023)。"),
  ent("直接句法编码原则", "Direct Syntactic Encoding, Principle of", "一条规定句法规则不得改变语法功能的原则，最初由 Kaplan & Bresnan (1982) 提出。例如，根据直接句法编码原则，被动化不能被当作一种句法操作——通过把宾语变为主语而将主动小句转换为被动小句。"),
  ent("dis", none, "用于移位短语的语法功能，例如 Who did you meet？这一类例子中移位或前置的宾语。有时写作 op 或 udf。另见 Overlay function（叠加功能），以及 Kaplan 2023［本卷］中关于以信息结构为基础的另一分析的讨论。"),
  ent("话语配置性", "Discourse configurationality", "一种语言类型，其中话语功能通常或总是与特定的成分结构位置相联系。见 Zaenen (2023)、Booth & Butt (2023) 和 Laczkó (2023)。"),
  ent("析取", "Disjunction", "对功能描写的析取，或对短语结构规则右侧范畴序列的析取，通常括在花括号中，选项用竖线分隔：“A 或 B 或 C”表示为 {A∣B∣C}。有时用 ∨ 代替竖线：{A∨B∨C}。若析取的范围清楚，花括号有时省略。"),
  ent("分配/非分配特征", "Distributive/nondistributive feature", "若分配特征的值被指定给一组属性—值结构，则该集合中的每个结构都被要求具有该特征的指定值。若非分配特征的值被指定给一组属性—值结构，则该组 f-结构作为一个整体具有该特征的指定值。分配/非分配区分仅在为属性—值结构集合指定特征值时相关。见 Haug 2023a［本卷］。"),
  ent("DP", "determiner phrase", "限定词短语（一种成分结构范畴）。"),
  ent("表达经济性", "Economy of Expression", "句子不同潜在成分结构分析之间竞争的一条原则，只允许最小的成分结构分析，并排除更大的结构。"),
  ent("向心性", "Endocentricity", "关于短语组织的一条原则，要求特定短语范畴的短语包含同范畴的中心词。它是 X 阶理论的核心原则。关于历史演变中向心结构的增长，见 Booth & Butt 2023：4.3［本卷］。"),
  ent("等同控制", "Equi", "一类控制动词的标签，其中控制论元相对于主句谓词和嵌入谓词都具有语义角色。该类传统上与提升动词相对，提升动词中共享论元仅在嵌入小句中具有语义角色。见 Vincent 2023［本卷］。"),
  ent("言据性", "Evidentiality", "对某一陈述的证据性质的语言标记。见 Laczkó (2023)。"),
  ent("穷尽控制", "Exhaustive control", "嵌入论元与控制论元同指的控制结构。见 Vincent 2023［本卷］。另见 Partial control（部分控制）。"),
  ent("存在约束", "Existential constraint", "要求某一特征出现在功能描写中所有定义等式的最小 f-结构解中，但不对该特征的值作任何约束。例如，要求小句带有时态可以通过存在约束 (f tense) 来强制，它要求该小句的 f-结构 f 包含 tense 特征，而不指定 tense 的特定值。"),
  ent("离心范畴", "Exocentric category", "在 X 阶理论意义上不包含中心词的短语范畴，但在从成分结构到功能结构的映射意义上，可以由任何带有 ↑=↓ 标注的范畴节点充当中心。LFG 至少假设一个离心范畴，即小句范畴 S。见 Belyaev 2023a：2.1［本卷］。"),
  ent("扩展连贯条件", "Extended Coherence Condition", "连贯条件的扩展，要求带有 dis、focus 或 topic 等非论元角色的 f-结构通过功能绑定或照应绑定一个论元而整合进 f-结构。见 Kaplan 2023［本卷］。"),
  ent("扩展中心词", "Extended Head", "见 (F-structure) co-head（（f-结构）共同中心词）。"),

  // ---------- F–G ----------
  ent("f-统制", "F-command", "f-统制有若干种定义。按一种常见定义，f-结构 f1 f-统制 f-结构 f2，若 f1 不包含 f2，且存在某个 f-结构 g，它紧包含 f1 并且也包含 f2。f-统制类比于成分结构节点上的 c-统制关系。"),
  ent("f-描写", "F-description", "见 Functional description（功能描写）。"),
  ent("f-先序", "F-precedence", "见 Functional precedence（功能先序）。"),
  ent("f-结构", "F-structure", "见 Functional structure（功能结构）。"),
  ent("特征", "Feature", "在属性—值结构中具有值的属性。例如 f-结构 [tense pst] 具有特征/属性 tense，其值为 pst。"),
  ent("focus", none, "句子所贡献的新信息，或句子中贡献新信息的部分。在功能结构或信息结构中，focus 特征的值是与焦点角色相关联的语言材料。见 Zaenen 2023［本卷］。"),
  ent("form", none, "其值为特定词形的特征。例如英语中的天气动词（如 rain 或 snow）要求其主语具有形式 it。为使这一要求得到强制，it 的一个词汇条目带有特征 form，值为 it；相应地，动词 rain 要求其主语包含特征 form，值为 it。"),
  ent("语言的片段性", "Fragmentability of language", "一条原则，规定不完整的话语片段能够根据其词汇和短语性质被赋予部分的句法和语义分析。"),
  ent("功能—论元双射性", "Function-Argument Biuniqueness", "谓词语义角色与语法功能之间配对的一条原则，规定任何语法功能都不能与多于一个语义角色相联系，任何语义角色也不能与多于一个语法功能相联系。"),
  ent("功能范畴", "Functional category", "通常与封闭类功能词相联系的短语结构范畴。通常假设的功能范畴有 D/DP、C/CP 和 I/IP。关于历史演变中功能范畴的出现，见 Booth & Butt 2023：4.3［本卷］。"),
  ent("功能控制", "Functional control", "一种控制结构，其中主句的论元同时是某个开放语法功能（如 xcomp 或 xadj）的主语。见 Vincent 2023［本卷］。"),
  ent("功能描写", "Functional description", "一组定义等式和约束等式，描写一组语言结构及其间的关系。见 Belyaev 2023c：4.1［本卷］及 Belyaev 2023a：3.2.1［本卷］。"),
  ent("功能先序", "Functional precedence", "f-结构之间成立的一种先序关系，根据成分结构上的 c-先序关系来定义。见 Belyaev 2023a：3.2.6［本卷］。"),
  ent("功能结构", "Functional structure", "表示主语、宾语等语法功能以及语态、人称、数、格等语法特征的语言层级。见 Belyaev 2023c：4［本卷］。"),
  ent("功能不确定性", "Functional uncertainty", "对两个属性—值结构之间关系的一类约束，以特征序列上的正则表达式来表述。见 Belyaev 2023a：3.2.3［本卷］及 Kaplan 2023［本卷］。另见 Inside-Out Functional Uncertainty（由内而外功能不确定性）。"),
  ent("生成", "Generation", "在 LFG 中，若 f-结构可由语法实现，找出语法指派给该特定 f-结构的句子集合的问题。另见 Realization（实现）。"),
  ent("gf", none, "表示任意语法功能的元变量。"),
  ent("gf̂", none, "承载题元上最显著论元的语法功能。见 Belyaev 2023b［本卷］。"),
  ent("ggf", none, "表示任意可支配语法功能的元变量。"),
  ent("黏合", "Glue", "一种句法—语义接口理论，通过资源逻辑——线性逻辑——中的陈述来表述意义组合的约束。见 Asudeh 2023［本卷］。"),
  ent("可支配语法功能", "Governable grammatical functions", "可由谓词次范畴化（即要求）的语法功能。通常假设的可支配语法功能有 subj、obj、objθ、comp、xcomp 和 oblθ。"),
  ent("语法编写者工作台", "Grammar Writer’s Workbench", "LFG 的一个计算语法开发平台，20 世纪 80、90 年代在施乐帕洛阿尔托研究中心开发。见 Forst & King 2023：1.1.3［本卷］。"),
  ent("语法功能层级", "Grammatical Function Hierarchy", "语法功能的一种排序，subj 位于层级顶端，其后是 obj 和 oblθ。见 Belyaev 2023b［本卷］。"),
  ent("GWW", none, "见 Grammar Writer’s Workbench（语法编写者工作台）。"),

  // ---------- H–L ----------
  ent("I", none, "见 IP。"),
  ent("ID/LP 规则", "ID/LP rule", "将先序关系与母—女关系分开指定的短语结构规则：ID（直接支配）规则指定母节点允许的女儿，LP（线性先序）规则指定女儿之间允许的顺序。在 ID 规则中，女儿之间用逗号分隔。"),
  ent("“忽略”算子（/）", "‘Ignore’ operator (/)", "在短语结构规则中，忽略算子写作规则末尾的一个斜杠，后接被忽略的范畴序列。这样的规则许可任意数量的被忽略范畴序列实例，穿插在指定女儿节点之间的任意位置。例如规则 ‘VP⟶[V NP]/AdvP’（VP 支配 V 和 NP，忽略 AdvP）是 ‘VP⟶AdvP* V AdvP* NP AdvP*’（使用 Kleene 星号 ‘*’）的简写，允许 VP 支配任何包含 V 和 NP 的范畴序列，以及任意位置任意数量的 AdvP。"),
  ent("隐含控制", "Implicit control", "一种结构，其中缺失的论元由句外语境推断，而不是由小句内某个控制论元决定。见 Vincent 2023［本卷］。"),
  ent("index", none, "其值为包含 index 特征束（通常包括 pers、num 和 gend 特征及其值）的 f-结构的特征。见 Haug 2023a：3［本卷］。"),
  ent("信息结构", "Information structure", "表示语言信息如何为在特定语境中的呈现而组织起来的语言层级，区分旧信息与新信息、焦点信息与背景信息以及其他区分。见 Zaenen 2023［本卷］；历史演变见 Booth & Butt 2023：4.5.2［本卷］。"),
  ent("由内而外功能不确定性", "Inside-out functional uncertainty", "对两个属性—值结构之间关系的一类约束，以正则表达式表述，并从两个属性—值结构中嵌入更深者的位置来指定。见 Belyaev 2023a：3.2.3［本卷］。"),
  ent("实例化符号", "Instantiated symbol", "只能被实例化一次的特征值。良构的功能描写不得包含多于一个指定实例化值的等式。在记法上，实例化符号以下划线结尾：X_。"),
  ent("int", none, "疑问（Interrogative）。有时写作 inter。"),
  ent("逆对应函数", "Inverse correspondence function", "函数 α 的逆，写作 α−1，它交换 α 的论元与结果。例如，φ 投射是从 c-结构节点到 f-结构的函数，而逆 φ−1 投射是 f-结构与它们所对应的 c-结构节点之间的关系。"),
  ent("IP", "inflection(al) phrase", "原为“屈折（短语）”，一种成分结构范畴。现用于指小句成分。另见 CP。"),
  ent("Kleene 星号（∗）", "Kleene star (*)", "正则表达式中的一种算子，允许字符串重复零次或多次。"),
  ent("KP", "case phrase", "“格短语”，由带格附着词的名词短语组成（一种成分结构范畴）。见 Belyaev 2023a：2.1［本卷］。"),
  ent("LDD", none, "见 Unbounded dependency（无界依存）。"),
  ent("词位索引（LI）", "Lexemic Index (LI)", "与词典中某个形态词根相联系的唯一标识符。见 Asudeh & Siddiqi 2023［本卷］。"),
  ent("词位条目", "Lexemic entry", "词典中的一个条目，指定词根的词形、任何不可预测的形态交替、与该词根相联系的句法、语义及其他信息，以及该词根的词位索引。见 Asudeh & Siddiqi 2023［本卷］。"),
  ent("词汇（冗余）规则", "Lexical (redundancy) rules", "陈述词汇项类别上概括的规则。"),
  ent("词汇完整性原则", "Lexical Integrity Principle", "词的属性在词典中确立、不能在句法推导过程中被修改的原则。见 Belyaev 2023a：2.2［本卷］及 Asudeh & Siddiqi 2023［本卷］。"),
  ent("词汇映射理论", "Lexical Mapping Theory", "映射理论的一个版本，假设论元角色与语法功能之间的关系在词典中确立。见 Findlay et al. 2023［本卷］。"),
  ent("词汇共享", "Lexical Sharing", "单个词在成分结构树中可被多于一个节点支配的观点。见 Belyaev 2023a：5.2.2［本卷］；历史视角见 Booth & Butt 2023：4.4［本卷］。"),
  ent("词汇主义假设", "Lexicalist Hypothesis", "见 Lexical Integrity Principle（词汇完整性原则）。"),
  ent("LFG-DOP", none, "结合 LFG 与数据驱动分析（Data-Oriented Parsing）的混合语法模型。见 Cahill & Way 2023［本卷］。"),
  ent("线性蕴涵", "Linear implication", "一种类似蕴涵的线性逻辑联结词，写作 ⊸。见 Asudeh 2023［本卷］。"),
  ent("线性逻辑", "Linear logic", "一种资源逻辑，其中每个前提都是只能使用一次的资源。见 Asudeh 2023［本卷］。"),
  ent("连接规则", "Linking rules", "见 Lexical Mapping Theory（词汇映射理论）。"),
  ent("LMT", none, "见 Lexical Mapping Theory（词汇映射理论）。"),
  ent("局部名称", "Local name", "在功能描写中用于指称某个特定 f-结构的名称。局部名称的指称范围限于其出现的功能描写。局部名称以百分号 % 开头。见 Belyaev 2023a：3.2.5［本卷］。"),
  ent("逻辑主语", "Logical subject", "谓词在论元结构上最显著的论元。"),
  ent("长距离依存", "Long-distance dependency", "见 Unbounded dependency（无界依存）。"),
  ent("宏", "Macro", "宏用于捕捉短语结构规则之间的概括。它把一个名称与一个带标注的成分结构范畴序列联系起来。与模板一样，调用宏时前面加 “at” 符号 @。"),
  ent("映射理论", "Mapping Theory", "关于论元结构与功能结构角色之间关系的理论。见 Findlay et al. 2023［本卷］；历史视角见 Booth & Butt 2023：3.2［本卷］。"),

  // ---------- M–N ----------
  ent("最大投射", "Maximal projection", "在 X 阶理论中，即 XP 层。LFG 常假设两级版本的 X 阶理论，其中 XP = X″。"),
  ent("意义构造子", "Meaning constructor", "在句法—语义接口的黏合理论中，一种具有两部分的复合表达式：一部分表达语言意义，另一部分是线性逻辑表达式，表达该意义在语义组合中如何与其他意义组合。见 Asudeh 2023［本卷］。"),
  ent("最小完整核心", "Minimal Complete Nucleus", "相对于指定的 f-结构 f，是真包含 f 与一个 pred 特征的最小 f-结构。最小完整核心通常被认为与照应绑定约束的指定相关：见 Rákosi 2023［本卷］。"),
  ent("最小有限域", "Minimal Finite Domain", "相对于指定的 f-结构 f，是真包含 f 与一个为 tense 特征指定值的特征的最小 f-结构。最小有限域通常被认为与照应绑定约束的指定相关：见 Rákosi 2023［本卷］。"),
  ent("形态阻断原则", "Morphological Blocking Principle", "一条原则，规定更具体的词形的存在阻断较不具体词形的使用。见 Asudeh & Siddiqi 2023［本卷］及 Kuhn 2023［本卷］。"),
  ent("N", none, "名词（Noun）。见 NP。"),
  ent("否定存在约束", "Negative existential constraint", "禁止某个特征出现在属性—值结构中的约束。例如，约束 ¬(f tense) 阻止 f-结构 f 具有任何值的属性 tense。"),
  ent("非分支支配约束", "Nonbranching Dominance Constraint", [#text("不允许同一范畴的两个节点支配同一终端子串的成分结构树，如图所示。该约束足以确保 LFG 分析的可判定性，但不足以确保 LFG 生成的可判定性。更强的守恒原则和适当锚定原则保证这两个计算问题都可判定。见 Kaplan & Wedekind 2023［本卷］。")
    #v(0.25em)
    #block(width: 100%, align(center)[
      #set text(size: 8.2pt)
      #set par(first-line-indent: 0pt, leading: 0.55em)
      不允许：#v(0.15em)
      #grid(columns: (auto,), row-gutter: 0.1em, align: center,
        [CP],
        text(fill: luma(120))[│],
        text(fill: luma(120))[⋮],
        text(fill: luma(120))[│],
        [CP],
        text(fill: luma(120))[│],
        text(fill: luma(120))[⋮],
      )
    ])
  ]),
  ent("非配置性", "Non-configurationality", "指一种语言类型，其中语法功能不与特定成分结构位置相联系，但通常可以通过一致和/或格标记来识别。另见 Configurationality（配置性）。"),
  ent("非分配特征", "Nondistributive feature", "见 Distributive/nondistributive feature（分配/非分配特征）。"),
  ent("非投射词", "Non-projecting word", "不投射更大短语、因而不具有短语结构补足语或标示语的词。范畴为 X 的非投射词用抑扬符标注，如 X̂。见 Belyaev 2023a：2.1［本卷］。"),
  ent("非题元论元", "Nonthematic argument", "未被指派语义角色的论元。在英语中，天气动词（如 snow）的赘余/“虚位”主语 it 是非题元论元，提升动词（如 seem）的提升论元也是如此。"),
  ent("NP", "noun phrase", "名词短语（一种成分结构范畴）。"),
  ent("nsem", none, "其值为名词和名词短语句法相关语义特征束的特征。用于 ParGram 语法。该特征的值是一个 f-结构，包含特征 common、number-type、proper、time。"),
  ent("nsyn", none, "其值为名词和名词短语句法特征束的特征。用于 ParGram 语法。该特征的值是一个 f-结构，包含特征 common、pronoun、proper。"),
  ent("ntype", none, "其值为包含名词和名词短语的句法及语义特征集合的 f-结构的特征。用于 ParGram 语法。该特征的值是一个 f-结构，包含 nsyn 和 nsem 两个特征。"),
  ent("±o", none, "“客体”（类宾语）特征，对语法功能进行交叉分类。客体语法功能 obj、obj2、objθ 为 +o，非客体语法功能 subj、oblθ 为 −o。用于映射理论（见 Findlay et al. 2023［本卷］）。"),
  ent("obj", none, "（主要）宾语承载的语法功能。"),
  ent("objθ", none, "受题元限制的宾语承载的语法功能。"),
  ent("obj2", none, "次宾语承载的语法功能。"),

  // ---------- O–P ----------
  ent("oblagent", none, "旁格施事短语承载的语法功能。"),
  ent("旁格论元", "Oblique argument", "由介词或标记特定语义角色的格标记所标记的谓词论元。见 Belyaev 2023b：3.5.2［本卷］。"),
  ent("oblθ", none, "与特定语义角色相联系的一族旁格语法功能：例如 oblagent。"),
  ent("OCR", "optical character recognition", "光学字符识别：将文本图像转换为对应的文本。"),
  ent("离路径约束", "Off-path constraint", "对某个特征的约束，规定包含该特征的 f-结构或该特征的 f-结构值所要求的性质。见 Belyaev 2023a：3.2.2［本卷］及 Kaplan 2023［本卷］。"),
  ent("op", none, "见 dis。"),
  ent("开放语法功能", "Open grammatical function", "对应不含内部 subj 的短语、且其主语由外部论元功能控制的语法功能。通常假设的开放语法功能有 xcomp 和 xadj。见 Vincent 2023［本卷］。"),
  ent("OT-LFG", "Optimality Theoretic LFG", "最优化论 LFG，一种结合 LFG 与最优化理论（Optimality Theory）的混合语法模型。见 Kuhn 2023［本卷］；历史演变视角见 Booth & Butt 2023：5［本卷］。"),
  ent("叠加功能", "Overlay function", "可由论元承载的一种次要语法功能。叠加语法功能有时与 focus 或 topic 等话语功能相联系。"),
  ent("P", none, "介词或后置词（Preposition or postposition）。见 PP。"),
  ent("ParGram", none, "由企业和学术机构组成的语法开发联盟，旨在为类型学上多样的语言生成计算 LFG 语法，这些语法在共同商定的一套语言学假设下编写。ParGram 语法使用 XLE 语法开发平台编写。见 Forst & King 2023：3［本卷］。"),
  ent("分析", "Parsing", "在 LFG 中，若句子被语法识别，找出语法指派给该特定句子的功能结构集合的问题。另见 Generation（生成）。"),
  ent("部分控制", "Partial control", "一种控制结构，其中被控制论元的指称包含但不限于控制论元。见 Vincent 2023［本卷］。另见 Exhaustive control（穷尽控制）。"),
  ent("passive", none, "编码语态的特征。该特征出现时，若其小句为被动，值为 +；若其小句非被动，值为 − 或缺省。一种常见的替代做法是通过取值为 active 或 passive 等的 voice 特征来编码语态。"),
  ent("pcase", none, "编码介词短语所承载的语法功能的特征，由介词要求。例如英语介词 to 与旁格目标功能相联系，因此它会贡献一个值为 oblgoal 的 pcase 特征。"),
  ent("短语结构规则", "Phrase structure rule", "指定涉及母节点及其女儿的良构短语结构构型的规则。在 LFG 中，短语结构规则的右侧是一个正则表达式。见 Belyaev 2023c：3［本卷］。"),
  ent("pivot（语法功能）", "pivot (grammatical function)", "在其小句与其他小句的连接中发挥作用的语法功能。pivot 通常被假设为叠加功能。"),
  ent("poss（语法功能）", "poss (grammatical function)", "名词短语中领属者所承载的语法功能。"),
  ent("PP", "prepositional or postpositional phrase", "介词短语或后置词短语（一种成分结构范畴）。"),
  ent("pred", none, "其值为语义形式的 f-结构特征。见 Belyaev 2023a：3.3.4［本卷］。"),
  ent("predlink（语法功能）", "predlink (grammatical function)", "谓语性补足语的语法功能。英语动词 be 有时被分析为其论元为 subj 和 predlink。"),
  ent("优先并（/）", "Priority union (/)", "结合两个属性—值结构的操作，其中一个结构具有特殊地位：f 与 g 的优先并（其中 f 为特殊结构）写作 f/g。结果结构的特征是 f 和 g 中特征的并，结果结构中每个特征 a 的值是 f 中 a 的值（若存在），否则是 g 中 a 的值（冲突时特殊结构“获胜”）。与合一不同，优先并永不失败。"),

  // ---------- P–R ----------
  ent("投射架构", "Projection architecture", "语言表征层级及其间的关系。见 Belyaev 2023c：5［本卷］。"),
  ent("投射函数", "Projection function", "将某一结构层级的成分与另一个层级的成分联系起来的投射函数。例如，φ 投射是联系 c-结构节点与其对应 f-结构的函数。"),
  ent("适当锚定条件", "Proper Anchoring Condition", "关于字符串、成分结构和功能结构的一个具体且易于计算的条件，保证它们满足守恒的有界性要求。见 Kaplan & Wedekind 2023［本卷］。"),
  ent("原型角色论元分类", "Proto-Role argument classification", "论元结构上的一种角色分类，根据角色类施事或类受事的性质区分角色。见 Findlay et al. 2023［本卷］。"),
  ent("准照应控制", "Quasi-anaphoric control", "一种控制结构，其中主句的论元与嵌入小句的主语同指，但其联系以语义而非句法术语来定义。见 Vincent 2023［本卷］。另见 Anaphoric control（照应控制）。"),
  ent("±r", none, "（映射特征）“受限”特征，对语法功能进行交叉分类。（题元上）不受限的语法功能 subj、obj 为 −r，受限语法功能 objθ、oblθ 为 +r。用于某些版本的映射理论（见 Findlay et al. 2023［本卷］）。"),
  ent("提升", "Raising", "一种结构，其中嵌入谓词的主语论元实现为主句谓词的语法主语或宾语，但不从更高谓词获得语义角色。即使（如在 LFG 中）该论元不被认为经历了句法移位过程，该术语仍被广泛用作描写性标签。见 Vincent 2023［本卷］。"),
  ent("实现", "Realization", "在 LFG 中，确定是否存在至少一个句子被给定 LFG 语法指派给给定 f-结构的问题。另见 Generation（生成）。"),
  ent("识别", "Recognition", "确定给定句子是否属于某语法的语言的问题。另见 Parsing（分析）。"),
  ent("重入", "Re-entrancy", "见 Structure sharing（结构共享）。"),
  ent("正则表达式", "Regular expression", "允许通过析取、合取或否定组合正则谓词的表达式。正则表达式描写正则语言。LFG 中短语结构规则的右侧是一个正则表达式；见 Belyaev 2023c：3［本卷］。正则表达式也用于编码功能不确定性。"),
  ent("正则谓词", "Regular predicate", "可以包含析取、可选性（通过圆括号）和无界重复（通过 Kleene 星号）的表达式。在 LFG 中，正则谓词还可以包含“忽略”算子和“洗牌”算子等算子。"),
  ent("受限语法功能（objθ, oblθ）", "Restricted grammatical functions (objθ, oblθ)", "见 +r。"),
  ent("限制（\\）", "Restriction (\\)", "在功能描写中，限制算子写作 f-结构指称、后接反斜杠、再接一个或多个特征：例如 f ∖ subj 指 f-结构 f 排除属性 subj 及其值。f-结构 f ∖ subj 具有 f-结构 f 的所有特征和值，只有特征 subj 及其值除外，该特征的值随后可与 f 中 subj 的值不同地指定。"),
  ent("复指", "Resumption", "包含复指代词的无界依存结构。"),
  ent("复指代词", "Resumptive pronoun", "参与无界依存并由叠加功能绑定的代词。见 Sadler 2023［本卷］。"),

  // ---------- S–T ----------
  ent("S", none, "小句范畴 S 是离心的，即没有中心词。见 Belyaev 2023a：4.3.5［本卷］。"),
  ent("语义形式", "Semantic form", "功能结构中 pred 特征的值，编码句法谓词—论元结构。语义形式由谓词名称及其论元组成，题元论元括在尖括号中，非题元论元在尖括号外。语义形式在贡献它的词或构式的每次使用中实例化为一个唯一的值。见 Belyaev 2023a：3.3.4［本卷］。"),
  ent("“洗牌”算子（,）", "‘Shuffle’ operator (,)", "在短语结构规则中，“洗牌”算子表示两个女儿序列可以交错。每个序列括在方括号中，两个序列用逗号分隔。例如规则 ‘S ⟶[XP1 XP2], [XP3 XP4]’ 许可四个女儿 XP1、XP2、XP3、XP4 的任意顺序，只要 XP1 在 XP2 之前，且 XP3 在 XP4 之前。见 ID/LP rule（ID/LP 规则）。"),
  ent("Spec,XP", none, "在成分结构中，XP 的标示语；即与中心词 X′ 互为姐妹的 XP 的非中心词女儿。另见 X-bar theory（X 阶理论）。"),
  ent("分裂控制", "Split control", "一种控制结构，其中两个不同的主句论元合起来为嵌入小句中未表达的主语论元提供先行语。见 Vincent 2023［本卷］。"),
  ent("结构共享", "Structure sharing", "属性—值结构中两个特征共享同一个值的情形。见 Belyaev 2023c：4.4［本卷］。"),
  ent("结构—功能映射", "Structure-Function Mapping", "结构（在 LFG 中通常为成分结构）与句法功能（在 LFG 中通常为功能结构）之间映射的一般术语。"),
  ent("subj", none, "主语承载的语法功能。"),
  ent("主语条件", "Subject Condition", "要求小句功能结构包含 subj。见 Belyaev 2023b：4.2［本卷］。"),
  ent("主语，逻辑的", "Subject, logical", "见 Logical subject（逻辑主语）。"),
  ent("涵盖", "Subsumption", "若 f 的所有特征和值也都存在于 g 中，则 f-结构 f 涵盖 f-结构 g（f ⊑ g）。注意 g 可以包含 f 中不存在的额外特征。例如，若 f 是结构 [a b c d]（即 a 的值为 b、c 的值为 d）且 f 涵盖 g，则 g 包含特征 a（值为 b）和特征 c（值为 d），并且还可以包含额外的特征和值。"),
  ent("模板", "Template", "模板把一个名称与一组约束联系起来，并允许用该名称表示这些约束。见 Belyaev 2023a：5.1［本卷］。"),
  ent("题元论元", "Thematic argument", "与语义角色相联系的谓词论元。"),
  ent("topic（语法功能）", "topic (grammatical function)", "与信息结构中的 topic（话题）角色相联系的语法功能。采用时，topic 通常被分析为叠加功能。"),

  // ---------- U–Z ----------
  ent("UD（通用依存关系）", "Universal Dependencies", "一种标注语法功能依存的系统。见 Haug 2023b［本卷］。"),
  ent("udf", none, "见 dis。"),
  ent("无界依存", "Unbounded dependency", "移位成分与其句法角色通常所在位置之间一种潜在无界的关系。见 Kaplan 2023［本卷］。"),
  ent("合一（⊔）", "Unification (⊔)", "结合两个属性—值结构的操作。若两个结构相容，结果结构包含两个输入属性—值结构中的全部结构。若结构不相容，合一失败。合一与描写的合取之间有直接关系：若 f-结构 f1 满足描写 d1，f2 满足描写 d2，那么若 d1 与 d2 一致，f1 ⊔ f2 满足 d1 ∪ d2。"),
  ent("唯一性", "Uniqueness", "见 Consistency（一致性）。"),
  ent("V", none, "动词（Verb）。见 VP。"),
  ent("动词修饰语（VMS）", "Verbal modifiers (VMS)", "在若干芬兰—乌戈尔语的中性句中必须占据紧邻动词前位置的一类范畴异质成分。见 Laczkó (2023)。"),
  ent("vform", none, "其值指定动词形式的特征，例如 ppart 表示过去分词。另见 vtype。"),
  ent("VP", "verb phrase", "动词短语（一种成分结构范畴）。"),
  ent("vtype", none, "其值指定动词类型的特征。典型值有 fin（限定）、inf（不定式）和 pst.ptcp（过去分词）。"),
  ent("X 阶理论", "X-bar theory", [#text("关于成分结构组织的一种理论。许多 LFG 分析采用图中所示的 X 阶理论版本，忽略线性顺序（即标示语可位于 X′ 中心词之前或之后，补足语可位于 X 中心词之前或之后）。见 Belyaev 2023a：2.1［本卷］。")
    #v(0.25em)
    #ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 1.0, (
      [XP],
      ([YP #linebreak() #text(size: 7.2pt)[（XP 的标示语）]]),
      ([X′],
        ([X⁰]),
        ([ZP #linebreak() #text(size: 7.2pt)[（XP 的补足语）]])
      )
    )))
  ]),
  ent("xadj", none, "附加语短语承载的开放语法功能。"),
  ent("xcomp", none, "补足语短语承载的开放语法功能。"),
  ent("xcomp-pred（语法功能）", "xcomp-pred (grammatical function)", "用于非动词性开放语法功能的一种语法功能。用于 ParGram。"),
  ent("XLE", none, "LFG 的一个计算语法开发平台，在施乐帕洛阿尔托研究中心开发。见 Forst & King 2023：1.1.3［本卷］。"),
)

#grid(columns: (10.6em, 1fr), column-gutter: 1em, row-gutter: 0.62em,
  align: (left + top, left + top),
  ..gl.flatten())
