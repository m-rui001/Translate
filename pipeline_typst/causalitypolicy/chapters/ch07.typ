#import "../template.typ": *

#chapter-head(7, "两次检验联合充分性：解释性定性比较分析",
  "Testing Joint Sufficiency Twice: Explanatory Qualitative Comparative Analysis",
  "Alessia Damonte")

#abstract-box[
  标准定性比较分析（QCA）运用一种消除性的跨案例算法，识别哪些因素组合在逻辑上与总体中的某一结果相关联。就这一点而言，它适合找出结果发生或失败的条件。然而，其发现只有在算法识别出理论上可解释、逻辑上有效且经验上合理的因果复合体时，才具有解释意义。

  本章为设计同时满足三项可信性要求的解释性 QCA 提供一份基本指南。7.2 节讨论如何形成与复杂因果假设相一致的起始假设，以保持理论可解释性。7.3 节介绍对假设建模并找出当前案例中哪一部分支持解释性主张所需的布尔代数。7.4 节讨论条件度量问题，以确保分析的经验合理性。最后，7.5 节总结该方案，并以在线 R 文件中的可复现示例加以说明。
]

#objective-box(items: (
  [从个体必要性与多因素联合充分性的角度理解因果关系。],
  [构建组态假设。],
  [运用布尔代数形式化组态假设并建立拟合标准。],
  [把因素度量为适合逻辑形式化的集合。],
  [识别并讨论可信的组态解。],
))

#sec[7.1　引言]

定性比较分析（QCA：Ragin, 1987/2014, 2000, 2008; Duşa, 2019; Oana et al., 2021; Mello, 2021）置身于因果技术之列，主要基于三个理由，它们同时引出三个问题。

第一，QCA 从如下默认假设出发：因果关系存在于条件的复合体或团队之中。其解蕴含：当所有“正确”的条件共同具备时，事情就会发生，如同化学反应一般（Mackie, 1965, 1974; Cartwright & Hardie, 2012）。解释性 QCA 的第一个问题是如何确保结果是关于结果的、可解释的“配方”。

第二，QCA 最初围绕一种修剪算法展开。它比较满足与结果关联之规律性要求的组态，以剔除无关条件，思路类似于最不相似案例设计（例如 De Meur & Berg-Schlosser, 1994），尽管该过程要运行两次。第二个问题问的是：尽管这种设计存在缺陷（例如 Geddes, 1990; Most & Starr, 2015; Krogslund et al., 2015），该技术如何能够被调整以精确指出有效的因果复合体。

第三，QCA 的解同时适用于总体与个体案例两个层面。这一独特性建立在保存定量与定性信息的度量操作之上。这些操作是分析不可分割的部分，并把发现与分析单元绑定起来。第三个问题问的是这些操作如何影响解的站得住脚性。

这三个问题分别在 7.2、7.3 与 7.4 节讨论。7.5 节总结由在线 R 文件说明的方案。

#sec[7.2　可解释性]

QCA 公认的标志在于其假设：因果关系是一种非对称的、合取的与殊途同归的现象（Ragin, 2008; 另见 Rosenberg et al., 2017）。非对称意味着因果关系具有方向，并且作为依赖或条件关系从“原因”走向“结果”，优先于时间考虑。合取指的是非对称的第一个理由：实际原因是一个复合体，由一组贡献因素组成的团队、组合或包。殊途同归回顾了非对称的第二个理由：不同的复合体可以产生相同的结果。这些假设与关于因果关系最终形态的机制性考虑相合（例如 Befani, 2013; Mahoney, 2021; 第 2 章）。

#subsec[7.2.1　机制与机器]

QCA 假设对一个结果负责的因素有很多，而且它们彼此关联，如同构成部分之与整体。此外，它允许因素在因果复合体中拥有替代物而不损失有效性（Mackie, 1966; Cheng, 1997; Cartwright & Hardie, 2012）。

这种部分—整体关系的教科书例证是：热、氧、燃料以及失效或缺失的喷淋装置，共同构成解释火灾的复合体。这些情况提供了燃烧过程必须启动的完整相关条件集合（Salmon, 2020）。因此，它们基于所解释的过程形成一个因果团队。

该过程也澄清了组分、团队与结果之间的一般关系。在教科书例子中，当全部情况团队在同一地点以正确状态出现——有热、燃料、氧；没有或失效的喷淋装置——燃烧就产生火灾。结果的确定原因或充分原因是正确的组合。然而，正确的情况可以采取许多实际形态。例如，闪电、短路或点燃的火柴都可以是等效的热源。因此，任何实际组合本身都是不必要的。此外，当任一情况处于错误状态时，过程就会失败——氧不足、没有燃料或没有热都会阻止燃烧，而正常工作的灭火系统则会使燃烧窒息。于是，复合体中的每个要素都是团队中反事实上有活力、因而必要的组分，尽管它单独不足以产生结果。复合体中的要素是“部分原因”或“inus 条件”——inus 是“不必要但充分团队中不充分但必要的部分”的缩略词。

inus 条件的组合很少直接捕捉一个生成过程（见第 8、9、10 章）。相反，它们可以把正确情况集合捕捉为“法则机器”——即生成过程背后触发、使能、维持与屏蔽条件的“足够稳定”的安排（Cartwright, 1999: 49, 2017）。法则机器是这样的安排：其组分共同使其他因素变得无关，从而在时间与空间中带来同一类型的结果。因此，法则机器是对独立于其余背景的规律性行为的明确解释（Craver & Kaplan, 2020）。此外，它提供了理论构造，使关于单个组分跨案例贡献的反事实证据成为可能。

#subsec[7.2.2　类型学理论的操作化]

类型学理论为发展组态解释提供了著名的起点（例如 Elman, 2005）。这类理论尤其富有成效，因为它们使得把替代性因果组合建模为同一组因素的不同设定成为可能。

有些理论是对某个驱动概念的一致“阐释”。例如，Pahl-Wostl（2008）把“体制”作为驱动概念。她把水管理体制定义为治理风格、部门整合类型、分析与运作尺度、信息管理以及财政与风险管理的对齐。Huntjens 等人（2011）把两种两极体制类型——“市场导向”与“整合适应型”——的这些结构维度设定操作化，然后运行 QCA，以确定哪些特征解释了水管理系统在面临气候变化挑战时政策学习能力的差异。类似地，Colby（1991）建立在“政策范式”概念之上。他规定环境与经济政策目标的兼容性取决于政策理念与政策工具的对齐。因此，“边疆经济学”与“深层生态学”确立了经济增长与环境保护之间的权衡，而“环境保护”“资源管理”与“生态发展”则为二者的共存与整合留出空间。Damonte（2013）把这些替代范式操作化为同一组政策工具的不同设定，并识别解释经济增长与污染“绿色脱钩”的组态。

其他组态假设把异质文献流整合为一个一致的解释整体。例如，Sabatier 与 Mazmanian（1980）认为，关于政策执行成败的众多论述可以归结为三个维度的一致相互作用：问题可处理性、行政有效性与政治支持。Hinterleintner 等人（2016）把每个维度的组分操作化，并运行 QCA，把国际货币基金组织对紧缩项目评价的差异解释为国家执行可信性的差异。理论整合也可以在研究中有意进行操作。例如，Lauri 等人（2020）把连接照护工作去家庭化与性别平等的理论，同嵌入不同福利体制类型的性别分工理论整合起来。在此基础上，他们提供了一种彻底的育儿政策操作化，把政策视为执行不同性别规范的工具组合。QCA 被用来识别哪些工具、联结到哪种福利体制的规范，会产生高性别平等，哪些反而危及目标。

#subsec[7.2.3　组装组态假设]

组态假设也可以在对统计“决定因素”进行理性选择与整合后构建。对学者实践的调查（Amenta & Poulsen, 1994; Berg Schlosser & De Meur, 2009）指出了四种选择策略。“综合路径”包括所有相关理论中的所有因素；“视角路径”选择代表主要理论的单个变量；“显著性路径”只关注统计显著的变量；“第二眼路径”把统计显著变量与理论上富有意义但未通过同样检验的因素混合起来。

然而，除非所选因素能够与生成过程的展开相关，作为行动者的约束与机会，否则这些策略中没有一种被证明会产生恰当的组态假设。以 Stiller（2017）为例，他把政府成功采纳重大福利改革解释为政策制定者策略——理念型领导、让步与避责——与使这些策略适当的关键背景特征——即选举周期阶段与政府对国家福利体制的立场——之间的相互作用。类似地，Ansell 等人（2020）把利益相关者参与协作治理解释为动机——即感知到的激励、相互依赖、信任与目标——以及治理对动机的支持——通过领导服务、建立关系的机会与汇集信息的结构——的结果。

组态假设也可以来自对相关理论的质疑。Kogut 与 Ragin（2006）聚焦于连接高经济发展、繁荣金融市场与普通法制度的理论。其组态假设发展自如下考虑：因果链条未被充分说明。他们推理，如果合法性得到保障，国家经济即便金融市场薄弱仍可能繁荣。此外，普通法制度超出其原初背景的有效性取决于它们与既有法律传统的相互作用。因此，他们运行两个 QCA，采用普通法、制度“移植”的特征与对法治的承诺，分别解释人均 GDP 的差异以及国内金融市场维度的差异，以检验两种解释是否重叠。

简言之，选择可解释的候选 inus 因素的根本标准是功能性的。它在于能否对该因素对“迫使并保护某一感兴趣因果过程”之设定的贡献形成方向性预期。该预期应支持如下主张：如果该因素以正确状态出现在正确团队中，通往结果的过程必然会随之而来。正如我们将在 7.3.2 节看到的，这些方向性预期在分析中起着关键作用，因为它们确立了反事实假设的合理性。

#sec[7.3　有效性]

关于 inus 假设的推断有效性取决于使这些假设可检验的代数。合适的代数应当允许因素：

#bullet-list((
  [具有可观察状态，例如在场与缺席；],
  [作为状态组态形成复合体；],
  [具有殊途同归的替代项；],
  [建立依赖关系。],
))

布尔代数可以轻易地表达这些状态与关系。它们最初作为分析人类关于世界的推理的主要工具被引入（De Morgan, 1847; Boole, 1853），其结构支持双重解读（Stone, 1936）——逻辑解读与集合论解读。

#subsec[7.3.1　QCA 的代数]

与任何代数一样，QCA 的代数是一种由文字与算子构成的语言，适合按照基本规则表达复杂关系。

#subsubsec[7.3.1.1　文字]

布尔代数使用“文字符号”把因素表示为观察单元的属性或状态。文字代表一个名称或形容词，表示“某物或属于它的某种性质或情况”（Boole, 1853:27）。QCA 借用这一约定，用大写字母表示一个状态。因此，$A$ 读作“$A$ 在场”或“$A$ 为阳性”或谓词“是 $A$”。文字为我们视为候选 inus 条件的任何属性提供一个空占位符——例如，材料的“易燃”、治理结构的“层级化”、社会的“富裕”、选民的“独立”。

一旦被定义，一个文字就确立了它所适用的任何观察单元 $u_i$ 的相似性。在布尔的原初提议以及 QCA 的所有基本操作中，这种识别产生一个类，即一个幂等的单元集合。幂等意味着，与概率样本不同，类满足名为 dictum de omni 的逻辑规则：凡能说整体的，也适用于其每一个部分。布尔把幂等表达为式（7.1）：

#eqn("7.1", $ A A := A $)

其中 $:= $ 表示规定，读作“按定义等于”。由于满足该规定的数值只有 1 与 0，布尔的文字只能取这两个值——QCA 中的基本操作也共享这一二值假设。

这些值传达单元与文字之间关系的两种独立解读：

#bullet-list((
  [当文字被理解为谓词时，1 与 0 是文字在实际单元 $u_i$ 中于论域 $U = {u_1, dots, u_N}$ 内可能取的真值。1 表示“此为真”，0 表示“并非如此”。],
  [当文字被理解为一个类时，1 与 0 被读作隶属值。因此，$A_i = 1$ 表示第 $i$ 个单元属于类 $A$，而 $A_i = 0$ 表示同一单元不属于它。],
))

逻辑解读把文字捕捉为单元的内涵或性质。相反，集合论解读把文字捕捉为性质在论域各单元上的外延。在操作上，内涵由度量规则决定——例如，定义哪些表现与强度使一个单元“是 $A$”为真。另一方面，外延由计数决定——例如，论域中“是 $A$”的单元数量，这对应于类 $A$ 的基数。在二值布尔代数中，两种解读重叠，使逻辑推断尤其直接。

#subsubsec[7.3.1.2　算子]

与 inus 假设相关的布尔算子对应于逻辑连接词“非”“且”“或”“只有当”“如果”以及差集、交集、并集与超集/子集的集合论关系。

*否定。*“非”连接词否定文字。布尔记号用大写文字上方的横线表示；在 QCA 中，大写文字前的波浪号或使用小写文字也常见。因此，$overline(A)$、$tilde(A)$、$a$ 都读作“不是 $A$”。

逻辑否定把单元的真值转变为相反值，按式（7.2）计算。集合论解读确立一个集合的否定是被排除在该集合之外的单元集合。因此，被否定的集合 $overline(A)$ 对应于论域 $U$ 与集合 $A$ 之间的差集（用反斜杠表示），如式（7.3）：

#eqn("7.2", $ A_i := 1 - A_i $)
#eqn("7.3", $ overline(A) := U \\ A $)

式（7.2）与（7.3）表明，按定义，一个文字与其否定互为补集。这一定义的执行取决于度量操作——这一问题在 7.4 节讨论。

*合取。*它们对应于由“且”算子连接的多个文字组合。在逻辑中，该算子是楔形（∧）；在集合论中，它是交（∩）。在 QCA 中，该算子是点（·）或星号（∗），不过连接符号也可以省略。

有两点含义值得注意。置换与分组对“且”组合无关紧要：$A B overline(C)$ 与 $A overline(C) B$ 以及 $A(B overline(C))$ 意思相同，因为所得类聚集的是同一批单元。简言之，布尔“且”支持交换律与结合律。因此，组合对序列的时间维度视而不见；相反，它们强调属性在单元中的共同出现或相互作用。

在逻辑上，“且”算子产生合取。其底层规则规定：当每个合取项都为真时，合取为真。该规则也被称为“最弱环节”：具有最低真值的合取项决定复合体的真值。

应用于单个谓词及其否定，该规则产生逻辑的矛盾律。如式（7.4）所总结，该原则指出一个谓词及其否定不能在同一意义上同时为同一单元所满足。从集合论看，当一个集合与其否定的交集为空（∅）时满足该原则，如式（7.5）。该原则提供了第一个有效性标准：它要求拒绝建立在矛盾之上或导致矛盾的推断。

#eqn("7.4", $ A_i dot overline(A)_i := 0 $)
#eqn("7.5", $ A inter overline(A) := emptyset $)

更一般地，第 $i$ 个单元的最弱环节可以计算为其在任意 $1 <= j <= K$ 个合取项中真值的最小值，如式（7.6）：

#eqn("7.6", $ A_(i 1) dot A_(i 2) dot dots dot A_(i K) := min(A_(i 1), A_(i 2), dots, A_(i K)) $)

因此，在由 $N$ 个单元构成的论域中，感兴趣的 $K$ 个文字之交的基数对应于 $1 <= i <= N$ 个单元最弱环节之和，如式（7.7）：

#eqn("7.7", $ |A_1 inter dots inter A_K| := sum_(i=1)^N min(A_(i 1), dots, A_(i K)) $)

*选言。*当文字由“或”算子连接时出现选言。在 QCA 中，该算子是加号（$+$），且从不省略。逻辑用析取符号（∨）表示；集合论用并集符号（∪）。类的幂等性也使置换与分组对选言无关。

在逻辑上，“或”算子产生析取。其底层规则规定：当至少一个析取项为真时，析取为真。该规则可称为“最强环节”：具有最高真值的析取项决定整个复合体的真值。

应用于单个谓词及其否定，该规则产生逻辑的排中律。如式（7.8）所总结，该原则指出一个谓词或其否定必有一个在单元中为真，因而二者的析取构成非信息性的重言式。从集合论看，当一个集合与其否定的并集返回论域时满足该原则，如式（7.9）。

#eqn("7.8", $ A_i + overline(A)_i := 1 $)
#eqn("7.9", $ A union overline(A) := U $)

更一般地，第 $i$ 个单元的最强环节可以计算为其在任意 $1 <= j <= K$ 个析取项中真值的最大值，如式（7.10）：

#eqn("7.10", $ A_(i 1) + A_(i 2) + dots + A_(i K) := max(A_(i 1), A_(i 2), dots, A_(i K)) $)

因此，在 $N$ 个单元的论域中，感兴趣的 $K$ 个文字之并的基数对应于 $1 <= i <= N$ 个单元最强环节之和，如式（7.11）：

#eqn("7.11", $ |A_1 union dots union A_K| := sum_(i=1)^N max(A_(i 1), dots, A_(i K)) $)

*必要性与充分性。*QCA 对 inus 因果假设的信赖，把必要性与充分性概念置于中心。

Mackie（1974）用投币自动售货机的不同行为来说明这两个概念。一台“充分性机器”每次投币总会掉出一份零食，有时也会没有明显理由地掉出一份。一台“必要性机器”从不无币掉出零食，有时投币也会失效。最后，每枚硬币恰好掉出一份零食，是完美的“必要且充分机器”的行为。这些直觉同时捕捉了观察到的输入或前件（硬币）与观察到的输出或后件（零食）之间的集合论与逻辑关系，二者由一个未观察但可能可观察的机制连接。

至于记号，QCA 用从结果指向原因的箭头表示必要性，用从原因指向结果的箭头表示充分性。因此，$A -> B$ 读作“$A$ 对 $B$ 是充分的”；$overline(A) <- overline(B)$ 读作“非 $A$ 对非 $B$ 是必要的”。

从集合论看，$A$ 对 $B$ 的必要性对应于 $A$ 是 $B$ 的超集，记为 $B subset A$。当所有 $B$ 也是 $A$ 时该关系得到满足，尽管论域中可能存在不显示 $B$ 的 $A$ 实例。这对应于如下逻辑情境：是 $B$ 蕴含是 $A$，或更紧凑地说，“$B$，仅当 $A$”。必要性的标志是在因素缺席时结果不可能发生，如式（7.12）。从集合论看，这意味着论域中 $A$ 对 $B$ 必要性的证明来自式（7.13）中的空交集。

#eqn("7.12", $ overline(A)_i B_i := 0 $)
#eqn("7.13", $ B inter overline(A) := emptyset $)

从集合论看，$A$ 对 $B$ 的充分性对应于 $A$ 是 $B$ 的子集，记为 $A subset B$。当所有 $A$ 也是 $B$ 时该关系得到满足。简言之，充分性表达了如下直觉：$A$ 是 $B$ 的恒定前件条件。从逻辑上说，它对应于：对任何 $u_i$，“若 $A$，则 $B$”而没有例外。充分性的标志与因素在场时结果不可能失败相一致，由要求（7.14）及其集合论翻译（7.15）总结：

#eqn("7.14", $ A_i overline(B)_i := 0 $)
#eqn("7.15", $ A inter overline(B) := emptyset $)

#subsubsec[7.3.1.3　真值表]

规定与规则把有效的逻辑推断建构为真值的演算，并借助真值表加以可视化。这些表澄清了所选文字在观察之前所提供的各种可能性。逻辑把它视为文字真值组合的穷尽目录（Wittgenstein, 1922）。概率论把这种结构称为“样本空间”，并把它理解为随机试验潜在事件的清单（例如 Clarke, 2020）。无论如何，这一结构报告了在给定特定文字与度量下，单元能够显示的最大多样性。

真值表蕴含一项根本的意义建构操作（Quine, 1982）；因此，其中文字真值的每种组合都可称为一个原项。原项的数量取决于所考虑的文字数量与真值数量；$K$ 个二值文字产生 $2^K$ 个独特原项。下文把真值表记为 $Omega$，其原项记为 $omega$。

真值表的形态遵循常规规则。原项按行排列：$omega_1$ 显示所有真文字；$omega_(2^K)$ 显示所有假文字（参见 Duşa, 2019）。经典真值表中其余的每一列对应一个连接词的真值函数，即当该连接词的规则应用于其文字状态时，每个原项返回的真值。

各算子真值函数中的值表示：如果该关系在参照论域中成立，哪些类型的单元将被（1）或不被（0）观察到（Sprenger, 2011）。这些预期为关于推断有效性威胁的讨论提供信息，目前这些威胁分别由设计（例如第 3 章）或模型（例如第 6 章与第 8 章，见下文 7.3.2 节）来处理。

#tab("7.1", [两个文字与五个算子的真值表], {
  set text(size: 8.6pt)
  set par(first-line-indent: 0pt, leading: 0.62em, justify: false)
  table(
    columns: (auto, auto, auto, auto, auto, auto, auto, auto),
    inset: (x: 6pt, y: 3.2pt),
    align: center + horizon,
    stroke: none,
    table.header(
      [$Omega$], [$A$], [$B$], [$A$ 且 $B$], [$A$ 或 $B$], [$B$, 仅当 $A$], [$B$, 如果 $A$], [$B$, 当且仅当 $A$],
    ),
    table.hline(stroke: 0.55pt),
    [$omega_1$], [1], [1], [1], [1], [1], [1], [1],
    [$omega_2$], [1], [0], [0], [1], [1], [0], [0],
    [$omega_3$], [0], [1], [0], [1], [0], [1#super[\*]], [0],
    [$omega_4$], [0], [0], [0], [0], [1], [1], [1],
    table.hline(stroke: 0.55pt),
  )
  v(0.15em)
  block(width: 92%, align(left)[
    #set text(size: 8pt, fill: luma(55))
    #set par(first-line-indent: 0pt, leading: 0.66em)
    注：（\*）观察到这个原项使充分性陈述变为空真。
  ])
})

关于空真观察的准确含义取决于所关注关系的可解释性，不过它仍然使问题作为一个形式有效性问题显现出来：

#bullet-list((
  [(a) 指向其无意义性。苏格拉底不是三角形却是哲学家的证据，使“如果苏格拉底是三角形，那么他是哲学家”这一主张成为空真。],
  [(b) 转移人们对所关注条件性的注意。盐未被放入水中的证据，与确立“如果盐被放入水中，那么它会溶解”这一主张无关。],
  [(c) 揭示某种虚假关系或不完整解释。晴天时气压计读数为“暴风雨”的证据，使“如果气压计读数为‘晴好’，那么就是晴天”这一主张成为空真。],
))

*当且仅当关系*来自必要性与充分性真值函数的合取。它表示两个文字的同一性以及论域中各自单元类的重叠。因此，真值函数有两个假点。在表 7.1 中，这些对应于 $omega_2$ 与 $omega_3$。简言之，两种状态共变中任何不一致的证据都会挑战同一性的有效性。

QCA 并不规范地部署逻辑、真值表与真值函数。相反，它把它们作为建模工具与分析的启发式手段。

#subsec[7.3.2　识别有效的 inus 假设]

逻辑提供脚手架与标准，先把一个 inus 假设表达出来，然后判定它是否针对所分析的论域被正确说明。

#subsubsec[7.3.2.1　表达假设]

逻辑把 inus 假设表达为：关于 $K$ 个条件之合取对结果 $Y$ 发生具有充分性的一个理论上有意义但尚未获得保证的主张，如式（7.16）：

#eqn("7.16", $ A_1 dot A_2 dot dots dot A_K -> Y $)

该公式意味着：“如果这 $K$ 个条件共同构成一台 inus 机器，那么在一个以正确状态全部显示它们的理想实例中，结果必然发生，否则就不会发生。”为使其成立，起始假设应包含对正面结果与负面结果的充分组合，二者可能具有不同说明。QCA 承认这一事实，并在单独分析中处理正面与负面结果。不过，两组发现只要都来自同一真值表——其中原项被专一地分配给某一结果且未检测到矛盾——就相互关联。

解释性 QCA 的价值在于识别所关注总体中结果成功与失败之下的合理组合，以界定起始假设及其底层理论的站得住脚性。其识别程序处理诸如起始假设说明不足或说明过度之类的有效性问题。

#subsubsec[7.3.2.2　处理说明不足]

QCA 把真值表当作检测说明不足的诊断工具。因此，QCA 的真值表与逻辑真值表部分不同。

QCA 的真值表包含与假设中 inus 条件数量相同的列，再加上一列结果，并至少再加三列拟合参数。结果的真值取决于研究者对参数的决策，是最后填写的列：

*决策 1：频数临界值。*该参数根据原项“最佳实例”的最小数量，确立一个原项在参照论域中是否被观察或实现（Ragin, 2008）。一个单元是某原项的最佳实例，如果按照最弱环节规则（7.6）它在其中获得高于 0.5 的隶属分数。

单元分类产生两类原项：被观察或已实现的，以及未被观察或未实现的。未实现的原项也称为逻辑剩余项，它们是一种常见现象。尽管单元与条件的比率不可避免地促使其出现（Marx & Duşa, 2011），其数量相对独立于假设的丰富性论域的大小。相反，逻辑剩余项暴露了所分析单元的有限多样性，并作为反事实推理的来源（Ragin, 2008；见下文）。

研究者关于频数临界值的决策也可能增加未实现原项的数量。通常，一个最佳实例就足以宣布原项已实现，尽管罕见。然而，如果总体数量与度量策略提示单元分类存在出错风险，可以提高频数临界值。

*决策 2：一致性阈值。*研究者关于 QCA 真值表的第二项决策，涉及把已实现原项分配给正面还是负面结果。在标准 QCA 中，该决策主要依据一致性考虑。

与巩固的公理化方案一致（Hájek, 2011），QCA 把每个原项对结果的充分性一致性（简称 S.cons，也称“包含”incl：Ragin, 2008; Schneider & Wagemann, 2012; Duşa, 2019）捕捉为一个外延度量，通过式（7.17）的比率检验式（7.15）中不可能性要求的经验违反：

#eqn("7.17", $ "S.cons"_(omega^* -> Y) = (|omega^* inter Y|) / (|omega^*|) $)

竖线表示划分的大小。比率的分母针对任何感兴趣的前件——否则理解为试验次数——这里对应于所关注的原项。分子是成功试验的次数，即原项与结果的交集。当所分析的 $N$ 个单元中没有单元符合不一致交集 $omega^* inter overline(Y)$ 的实例时，分子与分母重叠，S.cons 取得其最高值 1.00，支持“$omega^*$ 对 $Y$ 充分”的主张。重叠越低，S.cons 参数与充分性主张的可信性就越低。

对关键不一致的检测，为把当前形态的假设作为不完整或说明有误而摒弃提供了理由（例如 Rihoux & De Meur, 2009; Rohlfing, 2020）。教科书例证来自一个组态模型：它应用 Lipset 的民主化社会经济理论来解释两次世界大战之间欧洲民主的崩溃。该模型产生了一个直截了当的真值表，其中只有一个显著矛盾：德国案例显示了繁荣民主的所有社会经济条件，却经历了明显的政体崩溃。在模型中添加政府稳定的制度条件后，矛盾消失了。

研究者的决策涉及 S.cons 低于何值时不一致严重到足以阻止把原项分配给该结果。既定惯例建议将其设为 0.85，尽管表中 S.cons 值的范围可能支持不同选择。另一项标准考虑“自然间隙”——即原项 S.cons 值有序序列中的陡降。这些间隙可能建议把一致性阈值设在原项簇之间。

未被分配给 $Y$ 的原项不能自动分配给 $overline(Y)$。相反，每个原项的一致性必须分别与结果的两种状态检验。不过，当低于对 $Y$ 一致性临界值的已实现原项对 $overline(Y)$ 返回高 S.cons 值时，可以期待有意义的解。这表明起始假设能够一致地解释结果的发生与非发生。

*决策 3：覆盖度临界值。*研究者最不常用也是最后一项可能的决策，涉及充分性主张的经验意义——原项对感兴趣的結果实例集合有多相关。相关参数称为充分性覆盖度（简称 S.cov），按式（7.18）计算：

#eqn("7.18", $ "S.cov"_(omega^* -> Y) = (|omega^* inter Y|) / (|Y|) $)

当原项 $omega^*$ 的所有实例都显示结果时，式（7.18）中的分子等于分母，参数取得最高值 1.00，支持“该原项解释了任何具有正面结果的单元”的主张。但一个因素对结果的经验相关性是其在手头案例中必要性的外延度量。因此，$omega^*$ 对 $Y$ 的 S.cov 度量该原项对结果之必要性一致性（简称 N.cons）。对称地，$omega^*$ 对 $Y$ 的 S.cons 度量该原项作为结果之必要复合体的经验相关性——因而算作 $omega^*$ 对 $Y$ 的 N.cov。

原项的 S.cov 值随“结果可以在没有该原项时发生”的证据增加而降低。可以建立覆盖度临界值，以确保分析建立在既有充分性又具经验相关性的原项基础上。然而，由经验相关性驱动的决策可能并不明智，因为即便罕见的原项也可能有助于说明 inus 机器的构成。

#subsubsec[7.3.2.3　处理说明过度]

说明过度取决于在起始假设中包含了被证明与解释单元多样性无关的因素。

该问题源于把某些特征误认为 inus 组分，使解固化在非常具体的背景中，并不必要地降低其可移植性（例如 Craver & Kaplan, 2020; Salmon, 2020; 参见 Álamos-Concha et al., 2021; 第 10 章）。

公认的说明过度来源有两类：无关组分与琐碎因素。

*无关组分。*Quine-McCluskey 最小化为无关条件提供了标准方法（Ragin, 1987/2014, 2000, 2008）。这些最小化识别两个在其他方面相同的原项中唯一变化合取项里的无关组分。例如，如果 $A B C D$ 与 $A B C overline(D)$ 都对同一结果显示高 S.cons 值，则最小化是可能的。形式理由是二者允许因式分解 $A B C (D union overline(D))$，其中按式（7.9）$D union overline(D) := U$。该操作突出表明蕴含项 $A B C$ 对 $Y$ 是充分的，而无论 $D$ 如何，因而 $D$ 可作为非 inus 因素被剔除。

单个组分是否具有 inus 性质的裁定可能随最小化如何处理逻辑剩余项而变化。标准分析提供三种替代反事实假设，每一种都导致不同说明程度的“解”：

#bullet-list((
  [*保守解或复杂解。*这些解在如下假设下返回：未实现的逻辑剩余项如果被实现，将是模糊的。因此，最小化只对已观察原项操作。在高度有限多样性下，解可能与任何已实现原项的析取一样丰富。],
  [*简约解。*作为保守解的超集——因而范围更一般——简约解在如下假设下返回：任何逻辑剩余项如果与某个已实现原项仅相差一个文字，就可能被证明是充分的。幸存的因素是假设中对解释成功结果实例与失败结果实例之间的差异至关重要的 inus 组分。然而，简约最小化可能产生有缺口的解释。如同潜在结果框架中的处理变量（见第 3 章）或路径分析中的中介变量（见第 6 章），简约最小化的解可能捕捉一条因果渠道，但肯定丢弃了解释效应所需的协变量信息（Damonte, 2021b）。原因是简约最小化丢弃因素时不管其所采用逻辑剩余项的合理性。],
  [*中间解或合理解。*这些解在如下假设下返回：只有那些作为“容易反事实”的逻辑剩余项如果被实现才会被证明是充分的。为理解容易反事实与困难反事实的区别，设想如下。起初，我们在理论与经验理由下把条件 $A$ 纳入起始假设，假定它是一个 inus 因素。更具体地说，我们假定该条件在某一状态（比如 $A$）下使某个未知因果复合体 $Phi$ 对结果 $Y$ 充分，而在相反状态（比如 $overline(A)$）下把 $Phi$ 变成失败机器。简言之，我们在如下方向性预期下加入 $A$：（i）$A Phi subset Y$；以及（ii）$overline(A) Phi subset overline(Y)$，其中 ⊂ 表示子集。],
))

构建并填充真值表后，我们发现原项 $omega_1 = A B C D$ 被观察到对 $Y$ 的 S.cons 为 1.00，而原项 $omega_9^* = overline(A) B C D$ 未被观察到（因此加星号）。按照单差规则，$omega_1$ 与 $omega_9^*$ 可以最小化为 $B C D$。然而，该最小化蕴含 $omega_9^*$ 与 $Y$ 一致，因而 $overline(A) Phi$ 如果被观察到将产生 $Y$。这与我们的方向性预期（ii）相悖，使 $omega_9^*$ 成为困难或不可信的反事实。现在设想原项 $omega_13 = A overline(B) C D$ 被实现对 $Y$ 的 S.cons 为 1.00，而原项 $omega_5^* = A overline(B) C D$（原文如此）是逻辑剩余项。再次按照单差规则，$omega_13$ 与 $omega_5^*$ 可以最小化为 $overline(B) C D$。该最小化蕴含 $omega_5^*$ 与 $Y$ 一致，且 $A Phi$ 如果被观察到将产生结果。这与我们的方向性预期（i）一致；因此，$omega_5^*$  qualifies 为容易或可信的反事实。

中间最小化只从已观察原项与容易反事实返回解。加入简约解项的因素可能并非保持复合体无矛盾所必需。由于它们改进了蕴含项的充分性，它们提供了关于为什么结果在特定单元失败而在其他单元成功的更完整说明（Ragin, 2008; Fiss et al., 2013; Duşa, 2019; Oana & Schneider, 2018; Damonte, 2021a; 参见 Baumgartner, 2015; Baumgartner & Thiem, 2020）。

*关于解中歧义的说明。*无论逻辑剩余项如何使用，已有强调指出标准 QCA 的解可能遇到歧义问题，因为同一原项对结果可能产生不同素蕴含项。例如，原项 $A B C$、$A B overline(C)$ 与 $A overline(B) C$ 可以合法地最小化为 $A B union A overline(B) C$ 或 $A C union A B overline(C)$。这一信息展示在一张素蕴含项图中，显示哪个素蕴含项覆盖哪个原项，如表 7.2 所示。

#tab("7.2", [素蕴含项图示例], {
  set text(size: 9pt)
  set par(first-line-indent: 0pt, leading: 0.68em, justify: false)
  table(
    columns: (auto, auto, auto, auto),
    inset: (x: 12pt, y: 4pt),
    align: (left + horizon, center + horizon, center + horizon, center + horizon),
    stroke: none,
    table.header(
      [原项 / 素蕴含项], [$A B C$], [$A overline(B) C$], [$A B overline(C)$],
    ),
    table.hline(stroke: 0.55pt),
    [$A B$], [x], [], [x],
    [$A C$], [x], [x], [],
    [$A B overline(C)$], [], [], [x],
    [$A overline(B) C$], [], [x], [],
    table.hline(stroke: 0.55pt),
  )
})

素蕴含项图最初是为了让研究者根据理论意义决定保留哪些蕴含项于解中。这种做法后来被贬低，因为挑选蕴含项可能把确认偏误带入解中（例如 Baumgartner & Thiem, 2020; Baumgartner, 2015），而且当前的良好实践要求也报告替代性最小化。此外，替代性最小化可能包含值得讨论的有趣信息。例如，在上面的例子中，两个解都表明 $A$ 总是必需的——它可以是使能条件——但在手头案例中，它获得 $B$ 或 $C$ 作为团队伙伴，而后者可起触发条件的作用。更丰富的蕴含项 $A B C$、$A B overline(C)$ 补充说明一个触发条件可以弥补另一个的缺席。这两个更丰富的蕴含项目前被报告惯例隐含地保留下来，这些惯例奖励精简的解。按照这些规则，受偏爱的素蕴含项是共同最大化原项覆盖度的项——如表 7.2 中的 $A B$、$A C$。实际上，$A B union A C$ 获得结果的结论既公正对待了替代性最小化，又在逻辑上蕴含了更丰富的蕴含项。尽管如此，素蕴含项图中的信息值得关注，因为它可能提示更准确的因果解释。

*处理琐碎因素。*琐碎因素是退化的必要条件，即超集的极限情形。当参照论域中全部或几乎所有单元使该条件的同一状态为真——简言之，当其分布偏斜或恒定时——它们就出现了。

把某一条件的大小代入 N.cons 公式（如式 7.18）中原项的位置，就可以检测琐碎因素。当所检验条件的全部实例都显示结果时，分子等于分母，参数取得最高值 1.00，支持该条件对结果必要的主张。得分高于 0.95 的条件可通过另一个称为必要性相关性（RoN：Schneider & Wagemann, 2012）的参数检验偏斜，按式（7.19）计算：

#eqn("7.19", $ "RoN"_(A <- Y) = (|1 - A|) / (|1 - A inter Y|) $)

当该条件按参照结果的分布被证明为琐碎时，参数取得最低分——当 $1 - A$ 的大小明显小于 $1 - A inter Y$ 的大小，表明负面结果的实例独立于条件缺席而出现。标准建议是考虑从假设中剔除 N.cons 接近 1.00 且 RoN 低的因素。因此，这种“必要性分析”是构建真值表之前推荐的步骤（Schneider & Wagemann, 2012）。

原先预期的优势是精确指出那些恒定条件：它们使真值表中的原项数量翻倍，却让近一半原项未被观察，并降低每个解的一致性。然而，如果模型需要准恒定条件来防止矛盾原项，剔除它可能并不明智（Rohlfing, 2020）。贡献的必要性可以通过检验从假设中剔除看似琐碎的条件后原项一致性是否发生变化来轻易确定（Damonte, 2021a）。尽管如此，对单个条件计算拟合参数仍是关键信息来源，因为其值可以支持方向性预期或提示重新考虑这些预期。

#sec[7.4　可靠性]

集合、谓词与现实世界之间的实际联系，取决于真值如何被分配给文字——即取决于度量。

表征测量理论中的标准假设认为，现实世界属性取决于单元的某种深层结构，我们只能间接地把它认识为相关可观察属性中的有意义变异。该理论假设，我们可以通过数值映像表示这些属性，并通过适当的尺度捕捉其变异。尺度保证：对于属性 $P$ 在单元 $u_i$ 中的任何表现 $p_i$，存在映像 $Q$ 的一个测度 $q_i$，使得测度之间的函数关系保留属性变异中的某些基本关系。

Stevens（1946）的开创性工作指出了四种这样的基本关系：相同性、等级、距离与比例，分别由名义、序数、区间与比率尺度保留。传统教科书长期教导测量之间存在范围层级，其中比率尺度位于顶端，是最“稳健”的——即从实际实体及其背景中抽象出来。这一层级原本是作为给朴素统计学家的审慎规则（例如 Luce, 1959），却变成了教条，并因此自引入以来一直受到争议。事实上，任何测量都蕴含损失函数，而允许保留关键信息的损失是可接受的（例如 Guttman, 1977）。因此，著名比较论者主张，比率尺度在检测细粒度变化方面确实稳健，但牺牲了关于“临界点”的信息。当一个关键属性的测度达到特殊值时，单元状态中发生的质性变化，用名义尺度能更好地传达（例如 Sartori, 1984, 1991; Collier & Mahon, 1993; Ragin, 2000; Goertz, 2020）。简言之，尺度蕴含精确性与意义之间的权衡。然而，当度量变量被重新映射为模糊集时，这一权衡可以被削弱。

#subsec[7.4.1　QCA 的度量：理论方面]

#subsubsec[7.4.1.1　起点]

Zadeh（1968, 1978）引入模糊集以拓宽算法问题求解的范围。他指出机器如何能够给出精确解，但仅限于琐碎问题，而人脑则通过带有“非常”“有些”“几乎”等模糊修饰语的语言结构来处理复杂问题。

模糊分数把修饰语转化为从 0.00 到 1.00 的权重（$mu$），以传达 $u_i$ 对 $A$ 实例集合的隶属程度。它们也把一个集合及其对立面的隶属理解为互补，按式（7.20）计算：

#eqn("7.20", $ mu_(i in A) := 1.00 - mu_(i in overline(A)) $)

其中 ∈ 读作“属于”。

互补之间关系的意义由第三个相关值——交叉点——确立。交叉点按惯例取 0.50，是中立点，表示既不隶属该集合也不隶属其补集。

在逻辑上，模糊分数捕捉陈述“是 $A$”对实际单元 $u_i$ 为真的可能性：1.00 表示该陈述确定无疑地为真；0.00 表示该陈述确定不为真；0.50 表示在给定观察下 $u_i$ 的位置高度模糊。因此，原初模糊分数偏离严格的二值逻辑。其优势在于这三个点允许通过三角形、梯形或钟形函数，把语言修饰语、集合与度量变量对齐。该过滤函数把原始值 $nu_A$——例如年龄（岁）——映射为模糊分数 $mu_A$——例如对集合“年轻”的隶属——从而传达一个 16 岁者属于该集合、一个 36 岁者几乎如此的确定性。

因此，为了把意义映射到模糊分数上，研究者需要确立：

#bullet-list((
  [纳入阈值 $alpha$ 的原始值。该阈值把高于 $alpha$ 的任何变异截断为无关：对于高于 $alpha$ 的任何值，单元 $u_i$ 确实符合该集合的实例条件，并取得模糊分数 1.00。],
  [排除阈值 $beta$ 的原始值。该阈值把低于 $beta$ 的任何变异截断为无关：对于任何更低值，单元 $u_i$ 不符合该集合的实例条件，并取得模糊分数 0.00。],
  [交叉点 $gamma$ 的原始值，它使 $u_i$ 的分类不确定，并对应于模糊分数 0.50。在 Zadeh 的原初系统中，交叉点的原始值是 $alpha$ 与 $beta$ 的算术平均。],
))

#subsubsec[7.4.1.2　Ragin 的再创造]

对 QCA 而言，Zadeh 的原初提议受制于双重歧义。第一，语言修饰语很少被清晰排序，与特定模糊分数的直接对应可能带有特异性。第二，三角形、梯形或钟形关系可能使每个模糊分数 $mu_A$ 对应于 $nu_A$ 上的多个原始分数，从而难以从模糊分数反推原始值。

把原始变量重新映射为模糊分数，尤其清晰地说明了 Ragin 的转换理由。他把这描绘为一种校准操作——定义为对仪器进行微调以提高其测量有效性。尽管该概念最适用于连续变量，校准理由也指导把定性数据转换为模糊分数（例如 De Block & Vis, 2019）。事实上，要被微调的仪器是过滤函数，其形状可通过不同方法决定（Ragin, 2000, 2007, 2008:96; Duşa, 2019）。

另一方面，直接校准方法规定过滤函数是赔率的增长曲线。斜率的平滑度每次由 $alpha_A$、$gamma_A$、$beta_A$ 的适当原始值决定。这些选定的原始分数被固定在常规模糊值上，分别为 0.953、0.500、0.047。$alpha$ 的对数赔率为 $ln(0.953 / (1 - 0.953)) = 3$，而 $beta$ 的为 $ln(0.047 / (1 - 0.047)) = -3$；因此，原始值为 $nu_i$ 的第 $i$ 个单元的模糊隶属按式（7.21）计算：

#eqn("7.21", $ mu_i = cases(
  (e^((nu_i - gamma) \/ alpha)) / (1 + e^((nu_i - gamma) \/ alpha)), & nu_i > gamma,
  0.5, & nu_i = gamma,
  (e^(-3 (nu_i - gamma) \/ beta)) / (1 + e^(-3 (nu_i - gamma) \/ beta)), & nu_i < gamma
) $)

Ragin 的模糊集可以被设想为按分类误差加权的明确集合。因此，它们同时传达定性与定量信息，从而绕开尺度之间的权衡。事实上，明确分类在模糊分数下仍然成立，遵循式（7.22）的转换规则：

#eqn("7.22", $ A_i = cases(1, & mu_(i in A) > 0.50, 0, & mu_(i in A) < 0.50) $)

其中 $A_i$ 是第 $i$ 个单元在集合 $A$ 中的明确隶属，而 $mu_(i in A)$ 是同一第 $i$ 个单元在同一集合中的模糊隶属。

QCA 模糊分数对明确集合定性信息的保留，还由如下惯例进一步保证：交叉点不应分配给任何实际分析单元——或者把 0.5 实例剔除，理由是它们不能为分析带来有用信息（Ragin, 2008; Duşa, 2019）。

此外，式（7.6）与（7.10）中计算交集与并集的基本规则也适用于模糊集。然而，模糊分数不能满足强同一性公理（7.1）；相反，它们遵循式（7.23）的更常见版本，意味着具有相同分数的单元保持相同性：

#eqn("7.23", $ mu_(i in A) := mu_(i in A) $)

矛盾律与排中律在明确理解下仍对模糊分数成式，如式（7.24）与（7.25）所阐明：

#eqn("7.24", $ mu_(i in (A inter overline(A))) < 0.5 $)
#eqn("7.25", $ mu_(i in (A union overline(A))) > 0.5 $)

值得注意的是，按式（7.6）计算的模糊并集大小通常小于其明确版本，而按式（7.10）计算的模糊交集大小通常大于其明确版本，因为模糊分数在划分中留下了残差。

#subsubsec[7.4.1.3　模糊充分性与必要性]

在模糊分数下，子集关系通过隶属函数的包含来确立（Ragin, 2000; 参见 Zadeh, 1978）。因此，模糊集充分性由式（7.26）捕捉：

#eqn("7.26", $ mu_(i in omega) <= mu_(i in Y) $)

式（7.26）蕴含：如果把单元绘制在笛卡尔平面上，以 $omega$ 中的隶属分数为 $x$ 轴、以 $Y$ 中的隶属分数为 $y$ 轴，那么若 $omega$ 对 $Y$ 充分，单元会以右上三角形状分布在平分线上方。

相反，模糊集必要性对应于式（7.27）：

#eqn("7.27", $ mu_(i in omega) >= mu_(i in Y) $)

式（7.27）意味着，对 $Y$ 必要的前件 $omega$ 把单元以左下三角形状分布在平分线下方。

推而广之，当单元在一个原项（或蕴含项、条件）中的隶属分数等于其在结果中的隶属分数时，就出现必要且充分关系，把单元以线性形状分布在平分线上。

S.cons 参数在模糊分数下保持其含义，尽管它们会模糊对违反的识别，因为残差 $mu_(i in (Y inter overline(Y)))$ 抬高了其值。不一致的比例削减（PRI：Ragin, 2008; Schneider & Wagemann, 2012）被引入，以缩减并补充模糊分数下 S.cons 的信息。该参数建立在误差比例削减的理由之上，后者常用于确定关于 $A$ 的信息是否改进我们对 $Y$ 的预测（例如 Menard, 1995）。其表述如式（7.28）：

#eqn("7.28", $ "PRI" = (|omega^* inter Y| - |omega^* inter Y inter overline(Y)|) / (|omega^*| - |omega^* inter Y inter overline(Y)|) $)

其中竖线再次表示模糊划分的大小，即单元在划分中模糊隶属分数之和——例如 $|omega^*| := sum_(i=1)^N mu_(i in omega^*)$。PRI 的集合论任务是确立条件关系在扣除模糊残差后是否成立。当残差大小为零 $|Y inter overline(Y)| = 0.00$ 时，它取与 S.cons 相同的值。当单元系统性地显示比原项隶属更高的残差 $mu_(i in (Y inter overline(Y))) > mu_(i in omega^*)$ 时，它退化。最后，当单元残差非零且低于原项隶属 $0 < mu_(i in (Y inter overline(Y))) < mu_(i in omega^*)$ 时，它取值低于 S.cons。

PRI 值明显低于相应的 S.cons，指向可能为把原项排除出最小化——或重新考虑度量、条件或起始假设——提供理由的不一致。

#subsec[7.4.2　QCA 的度量：经验方面]

细粒度隶属分数是否恰当地表达一个 inus 因素，只取决于我们如何解释度量——在这里即如何设定阈值。阈值引出对如下问题的解决：使属性的外延与内涵对齐（Quine, 1982; Sartori, 1984; Goertz, 2020）。

理论驱动的方法首先澄清内涵，以防止把属性拉伸到超出其意义的范围，否则会引入比分析所希望更多的隐藏异质性（见第 10 章）。同时，当阈值强行实施没有任何单元能够达到的理想标尺时，它们可能破坏分析。简言之，当决策没有针对实际多样性微调时，理论阈值可能变得无用。

QCA 学者已经提出若干建议，以平衡这些相反风险。这些建议帮助研究者处理三个相互纠缠的问题——即单元选择、因果属性的操作化，以及使意义与经验对齐的阈值识别。在实际研究中，着手点可能变化；然而，所得的隶属分数为全部三个问题提供单一解决方案——很可能是在若干次迭代之后。

#subsubsec[7.4.2.1　确立参照论域]

与任何技术一样，观察单元为分析提供的经验基础，取决于其选择标准。这些标准应防止或尽量减少后来对可信结果的威胁（例如 Geddes, 1990; Goertz, 2020）。

在解释性 QCA 中，案例选择必须确保足够多样性以捕捉感兴趣的因果事实。因此，标准不能只聚焦于因变量或自变量。按感兴趣结果选择单元会人为地阻止不一致——从而使结果有效性无法判定。另一方面，按感兴趣因素选择单元会把它变成恒定的背景特征，使其因果贡献无法判定。因此，单元选择应满足的第一项标准是已实现状态与因素组合中的变异性。

最广泛的变异性来自开放论域，但开放论域可能危及意义的保留（即 Ragin, 2008）。地理、历史与文化边界提供了对单元异质性的封闭，这是作出可解释阈值决策所必需的。事实上，不同 $alpha$、$beta$、$gamma$ 可能需要用来确立不同世界区域与时间框架中一个国家是否算作“富裕”“民主”或“平等”。因此，单元选择的第二项相关标准在于找到有意义的情境条件，它包围参照论域并确保可解释的隶属分数。简言之，意义与数字的对应以限制分析范围——以及结果可推广性——为代价（例如 Goertz, 2017; Walker & Cohen, 1985; Verweij & Vis, 2021; Findley et al., 2021）。不过，这一限制可能不适用于起始解释假设，后者可能比其操作说明走得更远。

#subsubsec[7.4.2.2　操作化内涵]

把度量与属性有意义地连接起来，很少直截了当。它同样面临两种相反风险：对属性给出过于具体或过于一般的定义（例如 Sartori, 1984; Ragin, 2008）。

*过度具体。*当我们把每个“标记”经验表现都识别为不同属性，并构建大量外延过窄的条件时，就出现合成谬误（例如 Menzies, 2004; Craver & Kaplan, 2020; 参见第 10 章）。该问题可以通过识别功能等价、攀爬抽象阶梯，并把功能等价的表现归入单一标签来解决。

Verba（1967）通过讨论基于案例的证据如何转化为因果因素来阐述这一点。从维苏威火山喷发对庞贝政治系统稳定产生重大影响的历史记述中，我们可以把“喷发”或“灾难”识别为相关 inus 因素；然而后者包括前者，并容纳更多功能上替代的破坏来源，从而拓宽比较范围。

据 Verba，更好的操作化把注意力从背景条件转向分析单元的属性。与其度量破坏来源，操作化可以聚焦于使系统有效回应破坏的资源与安排。从这个观点看，“有韧性”比“灾难”更好地贡献于政治系统稳定的解释理论。系统属性可以适用于庞贝案例，却能跨背景走得更远。

*过度一般。*第二个相反问题出现在属性涵盖过广，以至于失去分析能力时。

当可获得的概念测度是预测因子、使能因素、代理、输出与结果的复合体时，该问题常出现。如此混杂的内容使这些复合体“适用于一切，正如任何普遍物应该的那样”，但也“适用于所有事物”。结果，我们招致“理论上‘问题的取消’，以及经验上可称为‘经验蒸发’”（Sartori, 1991; 第 9 章；参见 Collier & Mahon, 1993）。

QCA 把这些复合体检测为琐碎条件，并建议可以剔除。然而，复合体可能包含相关解释信息。所选组分的 inus 地位可通过其对结果的一致性与最小化来决定。此外或作为替代，可以设计合适的析取与合取组合规则，把子属性压缩为“超级条件”（Elman, 2005; Berg Schlosser & De Meur, 2009; Goertz, 2017; Damonte & Negri, 2019）。

*缺失值问题。*可获得的原始测度常常受缺失值困扰。QCA 的算法技术无法清晰处理它们，因为值缺失的单元会属于两个原项。这种歧义可以通过运行并行分析来检验不同分类是否导致不同解。如果不会，该单元及其部分信息就被证明无关。当不同分类影响解——例如因为它们决定一个原项是否已实现——信息就被证明相关，但如何在这两个解之间选择的问题就出现了。

缺失的原始值需要某种可信的裁定标准。另一种办法是用同一内涵的完整度量替代该测度（如果存在）。最后，可以把该单元从分析中剔除（Ragin, 2008; Basurto & Speer, 2012; Duşa, 2019）。这一举措可能增加逻辑剩余项数量，但剩余项可以在最小化中用反事实规则更恰当地处理。

#subsubsec[7.4.2.3　识别隶属阈值]

阈值阐明如下规则：给定一个单元的原始值，确立它是否为该集合的实例。默认建议是把这些决策锚定在外部理论与惯例上（Ragin, 2000, 2007, 2008）。

国家和国际政策指标的特殊值——例如家庭收入以确立贫困风险；某年龄组人口在受教育或培训中的比例以期待某种社会质量；债务占收入比例以确立借款人的可信性——可能为校准决策提供被接受的锚点。然而，传统知识可能比实际现象演化得更慢。在特定偶然情况或特殊领域内，使用它进行校准可能返回偏斜的隶属分数，无法通过 RoN 检验。此外，传统临界点可能与总体中某些单元重合，使它们无信息量。

为避免这些问题，可以根据分布考虑调整传统知识（Ragin, 2008）。尽管描述统计缺乏定性意义，关于五分位数的考虑在大型 N 研究或缺乏先前知识时似乎不可避免（例如 Ragin & Fiss, 2017）。一种补充策略——且与对无矛盾划分的关切一致——规定用聚类分析识别作为阈值的原始值。其底层理由是彼此接近的单元属于同一划分——因此阈值位于簇之间的“自然间隙”。

为控制风险，当案例数量允许时，放大观察阈值附近的单元有助于用经验知识支持决策（Ragin, 2000; De Block & Vis, 2019）。前沿文献也发展了关于解中假阴性与假阳性的研究（Braumoeller, 2015; Rohlfing, 2018）以及替代过滤函数的研究（Thiem, 2010）。另一项策略建议通过在单元与阈值的不同扰动下运行并行分析，来确定解的“稳健性”（Marx & Duşa, 2011; Maggetti & Levi-Faur, 2013; Duşa, 2019; Oana & Schneider, 2018）。

许多这些考虑在探索性 QCA 应用中比在解释性应用中更有理由。当主要关切是保留特定意义时，很少有不同度量能同样好地表达它。以 Ostrom 的腐败理论为例，它主张人们对无效监督者与制裁的感知驱动了广泛不当行为的信念，后者沿着自我实现预言的方向招致腐败。在检验该理论的站得住脚性时，行政低效指数常被用作腐败的代理，但作为所解释现象的度量，它不如感知腐败的测度合适。

然而，在解释性用法中，编码者偏误是可能的，并且可以通过模拟在分配隶属分数时严格、宽松、自信或羞怯的某些系统倾向来探索。这些倾向可以通过计算原模糊分数的集中（7.29）、膨胀（7.30）、强化（7.31）或温和化（7.32）来表达（Smithson & Verkuilen, 2006）：

#eqn("7.29", $ mu_(i in A)^"Conc" = mu_(i in A)^(2.0) $)
#eqn("7.30", $ mu_(i in A)^"Dil" = mu_(i in A)^(0.5) $)
#eqn("7.31", $ mu_(i in A)^"Int" = cases(mu_(i in A)^(0.5), & mu_(i in A) > 0.5, mu_(i in A)^(2.0), & mu_(i in A) < 0.5) $)
#eqn("7.32", $ mu_(i in A)^"mod" = cases(mu_(i in A)^(2.0), & mu_(i in A) > 0.5, mu_(i in A)^(0.5), & mu_(i in A) < 0.5) $)

这些转换揭示了编码者偏误可能给解带来的恶化或改进。它们证明真值表与解不可避免地随评分策略而变化——而强化通过使模糊真值表更接近其明确版本，不可避免地提高了已观察原项的一致性与对称性。最终，发现的相对脆弱性反映了我们操作化的特异性——但也反映了其局部价值。这与其说是技术或算法的问题，不如说是我们的知识、模型与度量策略的问题。

#sec[7.5　总结]

要运行可信的解释性 QCA，研究者可能希望：

#num-list((
  [界定感兴趣的结果、关于其生成过程的因果故事，以及使结果变得“确定”的条件。这一步意味着回顾理论与经验文献以寻找结果的可检验定义，并识别其下令人信服的（类型）数据生成机制。基于该机制，可以假设触发、使能、维持与屏蔽的 inus 条件；它们在一个理想单元中共同具备时，将迫使生成过程发生并确保其不受阻碍地展开。这一组合提供起始 inus 假设。],
  [识别参照论域以及表达该假设的原始变量，然后声明关于每个因素的方向性预期。为总体界定情境条件，以确保有意义的单元多样性。选择适当抽象层次的原始测度，尽可能忠实地表达每个因素。估计缺失值，或丢弃相应单元。然后，声明关于每个因素对结果发生与失败之贡献的方向性预期。],
  [把原始数据转换为隶属分数。探索原始测度的变异；识别阈值；用适当操作为实例分配隶属分数。不同量表可能影响集合关系的评估；考虑应用相同量表。考虑假设的说明是否可能受益于某些因素的压缩；若如此，把新超级条件加入数据集。计算稀释、集中、温和化与强化分数的不同数据集，以运行并行分析检验稳健性。],
  [评估个体一致性主张。计算单个条件对结果及其否定的必要性参数。从起始假设中识别 N.cons 高于 0.95 且 RoN 低的那些条件，并通过在有和没有它们的情况下运行后续步骤来分叉分析。如果压缩条件获得比原条件更好的 N.cons 与 N.cov 值，考虑丢弃后者。N.cons 与 N.cov 值也可用于确立方向性预期在总体中是否成立。],
  [评估充分性主张。构建正面与负面结果的真值表，把实例分配给原项，并计算已实现原项的 S.cons 与 PRI。检查组态中的不一致实例；若发现，重新运行校准。若无济于事，按照起始假设加入一个进一步条件，以提高每个原项对某一结果的一致性。],
  [最小化。确立 S.cons 的临界值，低于此值的已观察原项将不被视为与充分性主张一致——必要时借助 PRI 值——对正面与负面结果分别进行。找出保守解、简约解与合理解。考虑每个素蕴含项在简约解与合理解中的组成差异。如果后者出现新条件，检查合理解的 S.cons 值是否高于简约解。更高的一致性值表明添加可检测地有意义，合理解比简约解更可信。如果合理解中的附加条件没有改善简约解的 S.cons 值，考虑从第 5 步起不加入这些附加条件重新运行分析，以验证最小化的稳健性。],
  [绘制结果及其否定的解。检查实例对右上三角形状的拟合，假设当实例落在 $y = x + 0.1$ 线上方时满足形状（Ragin, 2000）。讨论哪些蕴含项解释结果的哪些实例。考虑未解释的实例。],
  [回到理论。考虑结果之解与其否定之解之间的逻辑关系。识别负面实例可以采取哪些策略以到达更接近的正面群体。],
  [运行重新分析与扩展以检验稳健性。用不同校准与情境条件运行分析，比较矛盾组态的出现、必要性的变化以及解的差异。],
))

你可以在此找到示例：https://doi.org/10.5281/zenodo.7117973。祝你的解释性 QCA 愉快！

#subsec[延伸阅读]

原初提议的完整版本仍是 Charles C. Ragin（2008）《重新设计社会探究：模糊集及其他》（University of Chicago Press）。更新版本且接近原初提议的是 Patrick A. Mello 的《定性比较分析：研究设计与应用导论》（Georgetown University Press, 2021）。更面向案例的版本是 Ioana-Elena Oana、Carsten Q. Schneider 与 Eva Thomann 的《使用 R 的定性比较分析：初学者指南》（Cambridge University Press, 2021）。QCA 的 R 函数详细文档见 Adrian Duşa 的《用 R 做 QCA：综合资源》（Springer, 2019）。附加函数见 Ioana-Elena Oana 与 Carsten Q. Schneider 的 SetMethods：高级 QCA 的 R 附加包（The R Journal，https://doi.org/10.32614/RJ-2018-031）。报告 QCA 的透明性标准详见 Schneider, Carsten Q., Vis, Barbara 与 Koivu, Kendra（2019）《集合分析路径，尤其是定性比较分析（QCA）》，https://doi.org/10.2139/ssrn.3333474。

#point-box("复习问题")[
  *第 7.2 节*

  (a) 什么是 inus 因果？(b) 什么是 inus 机器？(c) 这两个概念与方向性预期有何关系？

  *第 7.3 节*

  (a) 什么是文字？(b) 什么是集合？(c) 集合中的隶属与命题真值之间是什么关系？(d) 什么是真值表？(e) 七个文字的真值表有多少个原项？(f) 构建文字 $A$ 与“非”连接词的真值表。(g) 矛盾律说的是什么？(h) 最弱环节规则说的是什么？(i) 如何计算一个单元在交集中的隶属？(j) 构建文字 $A, B, C, D$ 的真值表并计算“且”连接词的真值函数。(k) 排中律说的是什么？(l) 最强环节规则说的是什么？(m) 构建文字 $A, B, C, D$ 的真值表并计算“或”算子的真值函数。(n) 什么是充分性一致性？(o) 充分性一致性如何支持对说明不足的评估？(p) 什么是必要性一致性？(q) 必要性一致性如何支持对说明过度的评估？(r) 简约解中包含什么？(s) 什么是困难反事实，什么是容易反事实？它们在最小化的哪一轮中被使用？

  *第 7.4 节*

  (a) 模糊分数如何容纳定性与定量信息？(b) Zadeh 模糊集中的过滤函数有哪些形状，它们与 Ragin 的有何不同？(c) 纳入点与排除点在相关与无关变异方面意味着什么？(d) 把模糊分数转为明确分数的规则是什么？我们能逆转这一转换吗？(e) $u_1$ 在集合 $A$ 中的隶属分数为 0.3。计算它在交集 $A inter overline(A)$ 中的隶属值。(f) 模糊分数违反矛盾律吗？(g) $u_1$ 在集合 $A$ 中的隶属分数为 0.3。计算它在并集 $A union overline(A)$ 中的隶属值。(h) 模糊分数拉伸了排中律吗？(i) PRI 是做什么用的？(j) 如何确定组态解的稳健性？(k) 计算在 $Y$ 中原始隶属为 0.9、在 $A$ 中为 0.8 的单元 $u_i$ 的集中、膨胀、强化与温和化分数。(l) 计算练习 11 中每个转换的 S.cons，并按从最强到最弱排序。哪个表现更好，哪个更差？
]

#refs-heading()

#ref-entry[Álamos-Concha, P., Pattyn, V., Rihoux, B., Schalembier, B., Beach, D., & Cambré, B. (2021). Conservative solutions for progress: On solution types when combining QCA with in-depth process-tracing. _Quality and Quantity_. https://doi.org/10.1007/s11135-021-01191-x]

#ref-entry[Amenta, E., & Poulsen, J. D. (1994). Where to begin. A survey of five approaches to selecting independent variables for qualitative comparative analysis. _Sociological Methods and Research, 23_(1), 22–53. https://doi.org/10.1177/0049124194023001002]

#ref-entry[Ansell, C., Doberstein, C., Henderson, H., Siddiki, S., & ’t Hart, P. (2020). Understanding inclusion in collaborative governance: A mixed methods approach. _Policy and Society, 39_(4), 570–591. https://doi.org/10.1080/14494035.2020.1785726]

#ref-entry[Basurto, X., & Speer, J. (2012). Structuring the calibration of qualitative data as sets for qualitative comparative analysis (QCA). _Field Methods, 24_(2), 155–174. https://doi.org/10.1177/1525822X11433998]

#ref-entry[Baumgartner, M. (2015). Parsimony and causality. _Quality & Quantity, 49_(2), 839–856. https://doi.org/10.1007/s11135-014-0026-7]

#ref-entry[Baumgartner, M., & Thiem, A. (2020). Often trusted but never (properly) tested: Evaluating qualitative comparative analysis. _Sociological Methods & Research, 49_(2), 279–311. https://doi.org/10.1177/0049124117701487]

#ref-entry[Befani, B. (2013). Between complexity and generalization: Addressing evaluation challenges with QCA. _Evaluation, 19_(3), 269–283. https://doi.org/10.1177/1474022213493839]

#ref-entry[Berg Schlosser, D., & De Meur, G. (2009). Comparative research design: Case and variable selection. In B. Rihoux & C. C. Ragin (Eds.), _Configurational comparative methods: Qualitative comparative analysis (QCA) and related techniques_ (pp. 19–32). London. https://doi.org/10.4135/9781452226569.n2]

#ref-entry[Boole, G. (1853). _An investigation of the Laws of thought on which are founded the mathematical theories of logic and probabilities_. Walton and Maberly.]

#ref-entry[Braumoeller, B. F. (2015). Guarding against false positives in qualitative comparative analysis. _Political Analysis, 23_(4), 471–487. https://doi.org/10.1093/pan/mpv017]

#ref-entry[Cartwright, N. (1999). _The dappled world: A study of the boundaries of science_. Cambridge University Press.]

#ref-entry[Cartwright, N. (2017). Causal powers. Why Humeans can’t even be instrumentalist. In J. D. Jacobs (Ed.), _Causal powers_ (pp. 9–23). Oxford University Press.]

#ref-entry[Cartwright, N., & Hardie, J. (2012). _Evidence-based policy: A practical guide to doing it better_. Oxford University Press.]

#ref-entry[Cheng, P. W. (1997). From covariation to causation: A causal power theory. _Psychological Review, 104_(2), 367–405. https://doi.org/10.1037/0033-295X.104.2.367]

#ref-entry[Clarke, K. A. (2020). Logical constraints: The limitations of QCA in social science research. _Political Analysis, 28_(4), 552–568. https://doi.org/10.1017/pan.2020.7]

#ref-entry[Colby, M. E. (1991). Environmental management in development: The evolution of paradigms. _Ecological Economics, 3_(3), 193–213. https://doi.org/10.1016/0921-8009(91)90032-A]

#ref-entry[Collier, D., & Mahon, J. E. (1993). Conceptual stretching revisited. _American Political Science Review, 87_(4), 845–855. https://doi.org/10.2307/2938818]

#ref-entry[Craver, C. F., & Kaplan, D. M. (2020). Are more details better? On the norms of completeness for mechanistic explanations. _The British Journal for the Philosophy of Science, 71_(1), 287–319. https://doi.org/10.1093/bjps/axy015]

#ref-entry[Damonte, A. (2013). Policy tools for green growth in the EU15: A qualitative comparative analysis. _Environmental Politics, 23_(1), 18–40. https://doi.org/10.1080/09644016.2013.817759]

#ref-entry[Damonte, A. (2021a). Gauging the import and essentiality of single conditions in standard configurational solutions. _Sociological Methods & Research, 50_(2), 683–707. https://doi.org/10.1177/0049124118794678]

#ref-entry[Damonte, A. (2021b). Modeling configurational explanations. _Italian Political Science Review, 51_(2), 182–197. https://doi.org/10.1017/ipo.2021.2]

#ref-entry[Damonte, A., & Negri, F. (2019). Gauging fiscal worlds: How the EU countries balanced equality and wealth between 2007 and 2016. _Quality and Quantity, 53_(4), 1675–1692. https://doi.org/10.1007/s11135-018-00833-x]

#ref-entry[De Block, D., & Vis, B. (2019). Addressing the challenges related to transforming qualitative into quantitative data in qualitative comparative analysis. _Journal of Mixed Methods Research, 13_(4), 503–535. https://doi.org/10.1177/1558689818770061]

#ref-entry[De Meur, G., & Berg-Schlosser, B. (1994). Comparing political systems: Establishing similarities and dissimilarities. _European Journal of Political Research, 26_(2), 193–219. https://doi.org/10.1111/j.1475-6765.1994.tb00440.x]

#ref-entry[De Morgan, A. (1847). _Formal logic: Or, the calculus of inference, necessary and probable_. Taylor and Walton.]

#ref-entry[Duşa, A. (2019). _QCA with R: A comprehensive resource_. Springer.]

#ref-entry[Elman, C. (2005). Explanatory typologies in qualitative studies of international politics. _International Organization, 59_(2), 293–326. https://doi.org/10.1017/S0020818305050101]

#ref-entry[Findley, M. G., Kikuta, K., & Denly, M. (2021). External Validity. _Annual Review of Political Science, 24_(1), 365–393. https://doi.org/10.1146/annurev-polisci-041719-102556]

#ref-entry[Fiss, P. C., Sharapov, D., & Cronqvist, L. (2013). Opposites attract? Opportunities and challenges for integrating large-N QCA and econometric analysis. _Political Research Quarterly, 66_(1), 191–198. jstor.org/stable/23563602]

#ref-entry[Geddes, B. (1990). How the cases you choose affect the answers you get: Selection bias in comparative politics. _Political Analysis, 2_, 131–150. https://doi.org/10.1093/pan/2.1.131]

#ref-entry[Goertz, G. (2017). _Multimethod research, causal mechanisms, and case studies: An integrated approach_. Princeton University Press.]

#ref-entry[Goertz, G. (2020). _Social science concepts and measurement: New and completely revised edition_. Princeton University Press.]

#ref-entry[Guttman, L. (1977). What is not what in statistics. _The Statistician, 26_(2), 81–107. jstor.org/stable/2987957]

#ref-entry[Hájek, A. (2011). Conditional probability. In P. S. Bandyopadhyay & M. R. Forster (Eds.), _Handbook of philosophy of science (Philosophy of statistics)_ (Vol. 7, pp. 99–135). North-Holland.]

#ref-entry[Hinterleintner, M., Sager, F., & Thomann, E. (2016). The politics of external approval: Explaining the IMFs evaluation of austerity programmes. _European Journal of Political Research, 55_(3), 549–567.]

#ref-entry[Huntjens, P., Pahl-Wostl, C., Rihoux, B., Schlüter, M., Flachner, Z., Neto, S., Koskova, R., Dickens, C., & Kiti, I. N. (2011). Adaptive water management and policy learning in a changing climate: A formal comparative analysis of eight water management regimes in Europe, Africa and Asia. _Environmental Policy and Governance, 21_(3), 145–163. https://doi.org/10.1002/eet.571]

#ref-entry[Kogut, B. K., & Ragin, C. C. (2006). Exploring complexity when diversity is limited: Institutional complementarity in theories of rule of law and national systems revisited. _European Management Review, 3_(1), 44–59. https://doi.org/10.1057/palgrave.emr.1500048]

#ref-entry[Krogslund, C., Choi, D. D., & Poertner, M. (2015). Fuzzy sets on shaky ground: Parameter sensitivity and confirmation bias in fsQCA. _Political Analysis, 23_(1), 21–41. https://doi.org/10.1093/pan/mpu016]

#ref-entry[Lauri, T., Põder, K., & Ciccia, R. (2020). Pathways to gender equality: A configurational analysis of childcare instruments and outcomes in 21 European countries. _Social Policy & Administration, 54_(5), 615–863. https://doi.org/10.1111/spol.12562]

#ref-entry[Luce, R. D. (1959). On the possible psychophysical laws. _Psychological Review, 66_(2), 81–95. https://doi.org/10.1037/h0043178]

#ref-entry[Mackie, J. L. (1965). Causes as conditions. _American Philosophical Quarterly, 2_(4), 245–264. jstor.org/stable/20009173]

#ref-entry[Mackie, J. L. (1966). The direction of causation. _The Philosophical Review, 75_(4), 441–466. jstor.org/stable/2183223]

#ref-entry[Mackie, J. L. (1974). _The cement of the universe. A study of causation_. Clarendon Press.]

#ref-entry[Maggetti, M., & Levi-Faur, D. (2013). Dealing with errors in QCA. _Political Research Quarterly, 66_(1), 198–204. jstor.org/stable/23563603]

#ref-entry[Mahoney, J. (2021). _The logic of social science_. Princeton University Press.]

#ref-entry[Marx, A., & Duşa, A. (2011). Crisp-set qualitative comparative analysis (csQCA), contradictions and consistency benchmarks for model specification. _Methodological Innovations, 6_(2), 103–148. https://doi.org/10.4256/mio.2010.0037]

#ref-entry[Mello, P. A. (2021). _Qualitative comparative analysis: An introduction to research design and application_. Georgetown University Press.]

#ref-entry[Menard, S. (1995). _Applied logistic regression analysis_. Sage.]

#ref-entry[Menzies, P. (2004). Causal models, token causation, and processes. _Philosophy of Science, 71_(5), 820–832. https://doi.org/10.1086/425057]

#ref-entry[Most, B. A., & Starr, H. (2015). _Inquiry, logic, and international politics: With a new preface by Harvey Starr_. University of South Carolina Press.]

#ref-entry[Oana, I.-E., & Schneider, C. Q. (2018). SetMethods: An add-on R package for advanced QCA. _The R Journal, 10_(1), 507–533. https://doi.org/10.32614/RJ-2018-031]

#ref-entry[Oana, I.-E., Schneider, C. Q., & Thomann, E. (2021). _Qualitative comparative analysis using R: A beginner’s guide_. Cambridge University Press.]

#ref-entry[Pahl-Wostl, C. (2008). Requirements for adaptive water management. In C. Pahl-Wostl, P. Kabat, & J. Möltgen (Eds.), _Adaptive and integrated water management_ (pp. 1–22). Springer. https://doi.org/10.1007/978-3-540-75941-6_1]

#ref-entry[Quine, W. V. O. (1982). _Methods of logic_. Harvard University Press.]

#ref-entry[Ragin, C. C. (1987/2014). _The comparative method: Moving beyond qualitative and quantitative strategies_. University of California Press.]

#ref-entry[Ragin, C. C. (2000). _Fuzzy-Set Social Science_. University of Chicago Press.]

#ref-entry[Ragin, C. C. (2007). Measurement versus calibration: A set-theoretic approach. In J. M. Box-Steffensmeier, H. E. Brady, & D. Collier (Eds.), _The Oxford handbook of political methodology_ (pp. 174–198). Oxford University Press. https://doi.org/10.1093/oxfordhb/9780199286546.003.0008]

#ref-entry[Ragin, C. C. (2008). _Redesigning social inquiry: Fuzzy sets and beyond_. University of Chicago Press.]

#ref-entry[Ragin, C. C., & Fiss, P. (2017). _Intersectional inequality: Race, class, test scores, and poverty_. University of Chicago Press.]

#ref-entry[Rihoux, B., & De Meur, G. (2009). Crisp-set qualitative comparative analysis (csQCA). In B. Rihoux & C. C. Ragin (Eds.), _Configurational comparative methods: Qualitative comparative analysis (QCA) and related techniques_ (pp. 33–68). Sage.]

#ref-entry[Rohlfing, I. (2018). Power and false negatives in qualitative comparative analysis: Foundations, simulation and estimation for empirical studies. _Political Analysis, 26_(1), 72–89. https://doi.org/10.1017/pan.2017.30]

#ref-entry[Rohlfing, I. (2020). The choice between crisp and fuzzy sets in qualitative comparative analysis and the ambiguous consequences for finding consistent set relations. _Field Methods, 32_(1), 75–88. https://doi.org/10.1177/1525822X19896258]

#ref-entry[Rosenberg, A. S., Knuppe, A. J., & Braumoeller, B. F. (2017). Unifying the study of asymmetric hypotheses. _Political Analysis, 25_(3), 381–401. https://doi.org/10.1017/pan.2017.16]

#ref-entry[Sabatier, P., & Mazmanian, D. (1980). The implementation of public policy: A framework of analysis. _Policy Studies Journal, 8_(4), 538–560. https://doi.org/10.1111/j.1541-0072.1980.tb01266.x]

#ref-entry[Salmon, W. C. (2020). _Scientific explanation and the causal structure of the world_. Princeton University Press. https://doi.org/10.1515/9780691221489]

#ref-entry[Sartori, G. (1984). _Social science concepts: A systematic analysis_. Sage.]

#ref-entry[Sartori, G. (1991). Comparing and Miscomparing. _Journal of Theoretical Politics, 3_(3), 243–257. https://doi.org/10.1177/0951692891003003001]

#ref-entry[Schneider, C. Q., & Wagemann, C. (2012). _Set-theoretic methods for the social sciences: A guide to qualitative comparative analysis_. Cambridge University Press.]

#ref-entry[Smithson, M., & Verkuilen, J. (2006). _Fuzzy set theory: Applications in the social sciences_. Sage.]

#ref-entry[Sprenger, J. (2011). Hempel and the paradoxes of confirmation. In D. M. Gabbay, S. Hartmann, & J. Woods (Eds.), _Handbook of the history of logic_ (Vol. 10, pp. 235–263). North-Holland. https://doi.org/10.1016/B978-0-444-52936-7.50007-0]

#ref-entry[Stevens, S. S. (1946). On the theory of scales of measurement. _Science, 103_(2684), 677–680. jstor.org/stable/1671815]

#ref-entry[Stiller, S. (2017). The interplay of actor-related strategies and political context: A fuzzy-set QCA analysis of structural reforms in continental welfare states. _Journal of European Public Policy, 24_, 81–99. https://doi.org/10.1080/13501763.2015.1118146]

#ref-entry[Stone, M. H. (1936). The theory of representations of Boolean algebras. _Transactions of the American Mathematical Society, 40_(1), 37–111. https://doi.org/10.1090/S0002-9947-1936-1501865-8]

#ref-entry[Thiem, A. (2010). Set-relational fit and the formulation of transformational rules. _fsQCA. COMPASSS WP Series, 2010_(61). http://www.compasss.org/wpseries/Thiem2010.pdf]

#ref-entry[Verba, S. (1967). Some dilemmas in comparative research. _World Politics, 20_(1), 111–127. jstor.org/stable/2009730]

#ref-entry[Verweij, S., & Vis, B. (2021). Three strategies to track configurations over time with Qualitative Comparative Analysis. _European Political Science Review, 13_(1), 95–111. https://doi.org/10.1017/S1755773920000375]

#ref-entry[Walker, H. A., & Cohen, B. P. (1985). Scope statement: Imperatives for evaluating theory. _American Sociological Review, 50_(3), 288–301. jstor.org/stable/2095540]

#ref-entry[Wittgenstein, L. (1922). _Tractatus Logico-Philosophicus_. London, UK.]

#ref-entry[Zadeh, L. A. (1968). Fuzzy algorithms. _Information and Control, 12_(3), 94–102. https://doi.org/10.1016/S0019-9958(68)90211-8]

#ref-entry[Zadeh, L. A. (1978). PRUF a meaning representation language for natural languages. _International Journal of Man-Machine Studies, 10_(4), 395–460. https://doi.org/10.1016/S0020-7373(78)80003-0]
