#import "../template.typ": *

#chapter-head(9, "用计算机内基于主体的实验探索社会结果干预",
  "Exploring Interventions on Social Outcomes with In Silico, Agent-Based Experiments",
  "Flaminio Squazzoni, Federico Bianchi")

#abstract-box[
  基于主体的建模（ABM）是一种计算方法，通过计算机模拟考察异质主体之间互动所涌现的社会结果。它可以用于理解初始条件对复杂结果的影响，方法是探索主体互动之聚合后果的细粒度（多尺度、空间/时间）观察。通过在计算机内对结果的事前预测十分困难的政策干预进行实验检验，它还可以降低成本、探索假设与边界条件，并克服行为政策中使用随机对照试验所伴随的伦理约束。这里，我们介绍 ABM 的基本要素，并呈现两个简单例子；在这些例子中，我们评估某些政策干预的假想影响，同时考虑情境中个体可能的不同反应。虽然高度抽象，这些例子表明 ABM 可以是行为政策方法的补充或替代，尤其当理解社会过程以及探索干预的直接与间接效应很重要时。随后讨论这些计算机内政策实验的前景与关键问题。
]

#objective-box(items: (
  [学习基于主体建模的基本概念与方法学原则。],
  [理解基于主体建模在考察社会动态时相比其他研究方法的优势。],
  [理解如何为计算机内实验设计基于主体建模。],
  [理解基于主体建模对政策评估的重要性。],
  [通过两个用于政策实验的基于主体建模例子进行练习。],
))

#sec[9.1　引言]

行为科学方法论——包括随机对照试验（RCT）——正越来越多地被用于公共政策，作为估计干预与结果之间因果关系的黄金标准（例如 Shafir, 2012; Straßheim & Beck, 2019）。从公共卫生到教育，行为政策的例子已经显示个体偏好与决策的可塑性，以及目标个体在回应政策干预时对认知框架的敏感性（Galizzi & Wiesen, 2018）。政策刺激与可观察、可测量的人们反应之间的深刻非线性关系，冲击了传统政策“大刺激对大数据结果”的咒语（Squazzoni, 2014），提示如果构想良好且“激励相容”，即便最小干预也可能造成大规模结果（Dolan & Galizzi, 2014）。

RCT 之所以被视为行为政策的“黄金标准”，是因为把有代表性的目标总体随机分配到控制组与处理组——两组仅在受操纵条件上不同——并通过事前设计识别任何可控的显著混杂因素，这些都有助于估计因果效应。然而，除了对研究设计中通常被忽视的隐含假设影响不可观察过程的基础性批评（例如 Imai et al., 2008），实验方法用于公共政策也有重要的实用局限。

一方面，当可行时，用于公共政策目的的 RCT 可能有负的效益—成本比。确实，伦理障碍可能阻止群体选择，或阻止探索会给某些群体带来不平等与负外部性的条件。其次，即便小规模试点，经济成本也往往很高。此外，实验政策具有侵入性的“由外而内”性质，可能影响真实生活结果与人们在其他领域的行为，超出任何预期目的。这确实是一个根本问题：不仅人们常常对干预作出不可预测且适应性的反应（注意这一直是行为政策支持者反对基于正/负激励与“理性”反应的传统政策框架的关键论据），个体还嵌入社会情境中，因此他们暴露于政策处理可能触发正负网络外部性或知识溢出，这也可能影响结果测量（Dolan & Galizzi, 2015; Squazzoni, 2017）。在此类情境中理清干预与结果之间任何已确立的因果效应都很困难。

最后，正如 Battistin 与 Bertoni 在第 3 章所建议的，对政策干预因果效应的推断需要反事实程序，以评估如果这些干预未发生，估计结果本会如何。除了在社会现实中隔离控制组以及在行为政策中引入类似安慰剂的中性信息有困难，内生的社会力量与过程也无法在政策实验期间暂停。通过随机化、工具变量与断点设计以准实验方式处理数据，可以提高估计的稳健性，从而改善因果推断的内部与外部有效性。这里，我们提出一种补充策略：使用基于主体建模（ABM）作为计算机内实验，伴随、增强、甚至在需要时替代 RCT——在实验主义政策分析师的工具箱中。

ABM 的这一政策功能尤其关键，当：（a）没有或没有足够经验数据来佐证估计的因果关系并执行事后反事实评估；（b）用于政策评估或评价的 RCT 经济、社会或政治成本几乎不可持续；（c）“社会实验者”不仅对估计结果感兴趣，也对理解生成过程感兴趣；（d）探索现实中不存在或尚未发生但原则上可能发生的极端、边界或反事实条件具有附加值。在所有这些情况下，我们主张 ABM 是除事后观察分析之外探索并量化政策干预与社会结果之间假设关系的唯一替代。在经验现实性方面失去的，在理解可能生成过程方面得到补偿。

对 ABM 近期在从公共卫生（Giabbanelli et al., 2021; Tracy et al., 2018）到农业（Kremmydas et al., 2018）与能源消费（Klein et al., 2019）等各领域应用的综述表明，ABM 特别适合提供关于因果机制的洞见，潜在地把干预与结果联系起来。通过计算机模拟生成“人工数据”，模型可以帮助：（a）探索多重可实现性案例（即同一效应由不同社会原因与路径生成）；（b）构建“如果—那么”情景分析，在不影响目标总体的情况下支持关于干预—结果的推断；（c）估计政策干预的“干扰”、网络效应与溢出（例如一个个体的暴露影响其他个体结果的情形）；（d）测量同一干预可能的多重直接与间接结果（Chalabi & Lorenc, 2013; Murray et al., 2021; Powell et al., 2017）。

虽然大多数研究概述了 ABM 与更传统政策路径和方法（如 RCT）之间的差异（例如 Gilbert et al., 2018），这里我们想讨论各种实验路径之间的互补性与潜在协同。确实，如 Bravo 等人（2012）所例示的，通过把计算机用作“人工实验环境”，模型参数可以根据现有（实验）个体数据校准，以对任何已确立的因果关系进行计算机内反事实检验，量化改变初始条件——尤其是无法经验估计的条件——的效应。如果某些假设条件 C（可观察或不可观察）不同，观察到的 A（干预）与 B（结果）之间因果关系会怎样？鉴于 C 可能包括适应性的、不可预测的个体行为，为什么 A 必然导致 B？正如 Manzo（2022）所建议的，这不只是估计关系内部与外部有效性的问题（A 对 B 的效应将取决于特定经验实例，带有所有推广问题）。它意味着不仅在数据中而且在通过形式化“生成机制”模型——考虑我们可能不掌握任何数据的调解行为与过程——来寻找感兴趣的因果或依赖关系。为什么以及如何，当个体暴露于 A 并在社会情境中通常发生的互动效应下，会以某种方式行为从而“导致”B 的涌现？

本章其余部分组织如下：9.2 节简要介绍 ABM，强调其相对于其他建模方法的特殊性。9.3 节呈现一些假想政策案例，可以据此理解 ABM 的优势。提供模型代码以帮助读者理解 ABM 在以下方面的潜力：（1）探索参数变化对社会结果涌现的效应；（2）构建替代情景以理解个体反应对社会结果的效应。9.4 节总结本章主要贡献并讨论关键点与可能发展。确实，除了（许多）积极方面，ABM 也有某些弱点，包括模型分辨率、经验验证与外部有效性问题，都需要仔细审查。

#sec[9.2　基于主体建模]

基于主体建模是“一种计算方法，使研究者能够创建、分析并实验由在环境中互动的主体所构成的模型”（Gilbert, 2008）。主体可以代表个体、家庭、组织或任何其他实体，其行动取决于条件性或随机性决策规则（Bianchi & Squazzoni, 2015; de Marchi & Page, 2014; Macy & Willer, 2002; Tesfatsion & Judd, 2006）。主体可以适应其行为，以回应自身经验（如学习）、与其他主体的互动，或回应环境变化——例如政策干预（Gilbert & Troitzsch, 2005; Squazzoni, 2012; Tracy et al., 2018）。

由于是动态且基于过程的，ABM 理想地适合通过探索社会结果的“生成解释”来研究微观与宏观层面之间复杂互动的效应（Epstein, 2006; Hedström & Bearman, 2009; Macy & Flache, 2009）。这在复杂适应社会系统中尤其重要：其随机、非线性行为很少能数学求解，并且若不通过计算机模拟探索各种初始条件与可能的输入/输出路径，就无法演绎估计（Miller & Page, 2009）。

与聚焦聚合因素之间关系的统计模型不同（Bianchi & Squazzoni, 2020），ABM 从表达个体行为开始，最终通过计算机模拟探索主体互动产生的聚合动态。社会规律与模式既不是通过估计会使模型对观察数据拟合最大化的随机参数值来推导，也不是通过不考虑个体层面差异的聚合属性假设来获得（例如 Hedström & Manzo, 2015; Hedström & Udehn, 2009）。ABM 参数不是事后估计的，而是按照实验而非观察研究设计事前操纵的（Squazzoni, 2012）。

确实，模型不是从经验数据推断（或据其检验），而是允许我们按照如下类似 Coleman 的连接探索假设的微观社会过程：（a）初始宏观参数条件 → （b）异质个体行为 → （c）互动效应 → （d）社会结果（Coleman, 1990）。与所谓“分析社会学”议程一致（Hedström & Bearman, 2009; Hedström & Manzo, 2015; Manzo, 2022），ABM 可以被视为生成模型，通过操纵（b）与（c），确保从（a）经由这些环节到（d）的“生成充分条件”具有高度内部有效性（Epstein, 2006）。与统计模型不同，通过 ABM 的生成解释不要求观察独立，因为它们旨在探索系统性的、相互依赖的社会过程，即（a）、（b）与（c）的特定组态会决定（d）。此外，ABM 允许直接在明确表示的网络结构中探索主体互动的各种模式（Macy & Flache, 2009）。

传统基于方程的模型把“代表性”集体主体或同质总体压缩为随机参数（例如想想标准经济学或人口学中的建模传统），而 ABM 明确考虑由具有不同特征与决策规则的异质、自主主体构成的总体；这些主体直接或间接互动，同时暴露于通常由模型制作者操纵的各种环境刺激（Gilbert, 2008; Macy & Flache, 2009; Macy & Willer, 2002; Squazzoni, 2012）。通过用人类受试者做实验，实验者旨在检验从理论演绎出的因果关系假设：在随机样本中操纵解释项（即处理）的出现，并研究解释项在控制组与处理组之间的差异。类似地，实验者可以用 ABM 运行模型的多个实例，方法是操纵解释项——即改变相关模型参数——然后研究模拟结果的差异。实例可以被设计为“组处理”政策相关物，人工主体（若 ABM 练习与行为实验结合，其行为可从实验数据经验推断；若无数据，则可从理论假定）将是实验受试者的相关物，其群体层面反应将是结果测量。如此，计算机被用作人工实验室，理论上推导的假设在计算机内被检验：比较基线（控制组）初始化与受操纵情景（处理），二者唯一差别是引入可能的解释项（Squazzoni, 2012）。

然而，这并不把 ABM 限制为“思想实验”（Axelrod, 1997）。与（a）、（b）和（c）相关的定量（如总体规模、资源、网络位置）与定性参数（如行为规则）可以根据经验数据校准（即经验校准），聚合人工结果（d）可以与经验时间序列或分布比较，以在（a）、（b）与（c）的潜在组态中裁定哪些具有更高解释力（即经验验证）（Boero & Squazzoni, 2005）。

#sec[9.3　探索人工政策情景]

在本节中，我们提供自己研究中的一些抽象例子，以说明 ABM 处理政策情景的路径。尽管 ABM 用于政策干预或设计有许多具体应用例子（例如 Gilbert et al., 2018），这里我们总结了两项近期贡献，它们描述了我们关于计算机内实验的想法。

#subsec[9.3.1　增加科学中的竞争或合作的干预]

今天，学术生活以“发表或灭亡”的风气以及对资金和学术职业日益增长的竞争为特征（Edwards & Siddhartha, 2017; Grimes et al., 2018）。虽然竞争预期会刺激发表质量，但科学家也必须合作，尤其是在出版前的稿件评审中，以捍卫稳健的学术知识标准。这就是“同行评议”的重要功能：由期刊编辑引导的专家自愿合作，审查作者提交给期刊发表的科学稿件。不幸的是，研究表明物质激励缺乏或象征性奖励体系薄弱会削弱同行评议，因为科学家会减少评审（通常是自愿且无报酬的）所花时间和精力，以最大化对新的可发表研究的投入，而资金、声望与职业都依赖于此。

假设你是一位政策制定者，想检验某些可能增加科学家之间合作的干预，但又想确保这不损害发表质量。以下是可能的研究政策干预的两个例子。第一个代表一位想增加发表质量信号从而诱导科学家为卓越而竞争的政策制定者，例如只晋升那些在顶级期刊发表的科学家。第二个想通过引入开放科学政策来奖励同行评议，该政策将诱导期刊从保密同行评议转向开放同行评议，使任何评审者的身份都公开，无论稿件最终决定如何。这将允许评审者把其评审作为奖励来主张。注意，即便抽象，两项政策干预都是“现实的”：在几乎所有制度情境中处于卓越与全面评价主导修辞下的科学家越来越多地暴露于竞争性奖励（例如 Forsberg et al., 2022）。在第二个例子中，科学协会与某些出版商已开始引入开放同行评议政策，作为认可与奖励评审者的手段（Bravo et al., 2019）。因此，这些例子是抽象的（即没有“真实的政策制定者”委托对此类政策进行计算机检验），但并非完全不现实（即这些干预已在更局部范围内通过试错被探索过）。

假设我们准备一个模型来检验这些可能干预。假设有 $n$ 个主体构成科学家群体。假设科学家受学术组织聘用，这些组织定期为他们提供一些最低资金 $R_i$（例如实验室设备、在线资源访问等），资金从固定总资源 $R = sum_i R_i$ 中分配。假设科学家必须发表稿件以获得更多资金、声誉、声望与职业发展，但期刊具有竞争性，因此只接受固定比例（$P$）的投稿，取决于评审者确定的质量排名。科学家随后根据其发表记录更新资源份额如下：

$ R_i = (p_i) / (sum_i p_i) R $

假设在每个时间步（$t$），科学家需要执行两项任务，即向期刊投稿和评审他人投稿的稿件（为简单起见，假设每篇稿件只由一位作者提交且只由一位评审者评审；关于我们变化评审者数量的类似模型，见 Bianchi & Squazzoni, 2016）。假设时间是稀缺资源，且两项任务都有成本，因为科学家需要决定如何在两项任务之间分配资源。

假设所提交稿件的质量（$Q_i^s$）与评审报告（$Q_i^r$）线性取决于科学家分配给这两项任务的资源量，如下：

#align(center)[
  $ Q_i^s = e_i R_i, quad Q_i^r = R_i - Q_i^s = (1 - e_i) R_i, $
]
其中 $e_i$ 决定资源如何在投稿与评审之间分配。

遵循 Squazzoni 与 Gandelli（2012, 2013），我们假设评审可能有偏，因此稿件的实际质量可能只被评审者近似，取决于科学家个人投入评审的资源水平（投入越高，对稿件质量的评价越精确），如下：

$ hat(Q)_i^s = alpha_j Q_i^s, $

其中 $alpha_j$ 从正态分布 $N(mu = 1, sigma = min(T^*, Q_j^r))$ 中抽取，$j$ 是评审者，$T^*$ 是质量阈值，估计每位 $j$ 提供公平评审所需的最低资源量。

这里为简洁起见，我们不讨论模型的所有细节，请读者参考原始出版物（包括对该模型的扩展，例如竞争程度等；见 Bianchi et al., 2018）。表 9.1 给出了模型伪代码。

#tab("9.1", [模型的伪代码（更多细节见 Bianchi et al., 2018）], {
  set text(size: 8.5pt)
  set par(first-line-indent: 0pt, leading: 0.62em, justify: false)
  block(width: 92%)[
    #set par(leading: 0.6em)
    *输入：*时间 $t$，迭代次数 $m$，$n$ 个主体集合，$R$，$e$，$tau$，$Delta e$，$p$ \ \
    *输出：*发表偏误、平均发表质量、顶级质量

    `1`　初始化 $t = 0$

    `2`　*while* $t < m$ *do*

    `3`　　*for* 所有主体 $i$：

    `4`　　　更新 $R_i$

    `5`　　　$e_i <- e_i + Delta e$

    `6`　　　计算 $Q_i^s$

    `7`　　*end for*

    `8`　　*while* 评审者数量 $< n \/ 2$ *do*：

    `9`　　　随机选择主体 $i$

    `10`　　 给 $i$ 分配“评审者”角色

    `11`　　 把 $i$ 匹配到没有“评审者”角色的随机 $j$

    `12`　　 计算 $Q_i^r$

    `13`　　 计算 $hat(Q)_i^s$

    `14`　*end while*

    `15`　按 $hat(Q)_i^s$ 对主体排名

    `16`　*for* 排名中前 $P n$ 个主体：

    `17`　　 已发表？$<-$ 真

    `18`　*end for*

    `19` *end while*
  ]
})

#subsubsec[9.3.1.1　例子 1]

现在假设我们想探索一组潜在干预，以刺激科学家提高发表质量（（2）），同时在系统层面最小化发表偏误（（1））。例如，政策制定者可以为此设立奖励或奖项，但想估计科学家可能反应的中介效应。你可以创建两个“处理情景”：一个奖励指向强竞争与卓越，例如诱导科学家比较其 $Q_i^s$（无论其投稿被发表还是被拒）与前十篇出版物（我们称之为“高竞争”）；另一个奖励指向平均质量（我们称之为“最低期望质量”），例如科学家使用低于中位数已发表文章的平均质量作为比较。在两个情景中，假设这些比较会决定个体二值满意度，使科学家修改其资源分配决策：是在自己的稿件上多投入，还是在评审他人稿件上多投入。

现在，假设科学家作出三种可能决策：（1）总是自私地投资于自己的发表而不顾同行评议；（2）当稿件此前被拒时更多投资于评审；（3）当稿件此前被发表时更多投资于评审。然后加入一个控制因素：当科学家把自己的稿件质量与他人当前出版物比较时的主观过度自信水平。这可以通过重新运行所有相同模拟情景、仅在两个进一步条件上不同来实现：所有情景以“客观”比较初始化 vs. 所有情景以“主观”质量比较初始化。这一析因设计意味着测量相同结果。然后，假设你创建一个“控制组”：去掉任何比较，科学家在没有任何关于“卓越”或“最低期望质量”信号干预的情况下遵循其分配策略。

我们在 100 次重复上计算累积移动平均值。表 9.3 显示第一个结果（（1）），即发表偏误，在不同奖励与行为条件组合下。首先注意，高竞争情景中的强竞争没有改善发表偏误。相反，它增加了偏误（例如 62.79% vs. 32.71%）。看起来尊重“最低期望质量”的信号有利于发表偏误（例如 29.47% vs. 32.71%）。注意，仅在发表后评审（例如一种互惠行为）而不考虑任何质量比较，会不利于发表偏误。此外，反直觉地，过度自信在两个情景中都有积极效应，尤其在高竞争情景（29.47%）中，发表偏误甚至降到“控制组”情景结果（32.71%）以下。因此，结果表明更强竞争下发表偏误更高，但精确效应取决于各种行为因素。

然而，如果考虑第二个感兴趣结果（2），即发表的平均质量，结果并不与第一个结果（即发表偏误）以相似方式变化。当科学家被诱导为卓越而竞争，并在此前发表时以更高评审投入作为回报时，达到最高值（见表 9.4）。在考虑不同情景下前十篇已发表文章质量时，这一结论得到确认（见表 9.5）。总之：（a）如果同行评议规范无法执行，增加科学家发表竞争精神的政策干预可能适得其反；（b）即便最低水平的过度自信，相比更客观的自我评价，也可能决定积极或消极结果（详见 Bianchi et al., 2018）。

#tab("9.2", [例子 1：模型参数], {
  set text(size: 8.5pt)
  set par(first-line-indent: 0pt, leading: 0.65em, justify: false)
  table(
    columns: (auto, 1fr, auto),
    inset: (x: 5pt, y: 3pt),
    align: (left + horizon, left + horizon, left + horizon),
    stroke: none,
    table.header([*参数*], [*描述*], [*取值*]),
    table.hline(stroke: 0.55pt),
    [$n$], [科学家数量], [500],
    [$e$], [分配给稿件生产的资源], [范围：0–100%（均匀分布）],
    [$R$], [初始资源分布], [均匀分布],
    [$T^*$], [最低质量阈值（每位科学家执行评审所需的期望资源量）], [6],
    [$Delta e$], [分配给稿件生产的资源变化], [5%],
    [$P$], [每个时间步期刊接受发表的手稿比例], [25%],
    table.hline(stroke: 0.55pt),
  )
  v(0.15em)
  block(width: 92%)[
    #set text(size: 8pt, fill: luma(55))
    改编自 Bianchi et al.（2018）。
  ]
})

#tab("9.3", [不同情景中的评价偏误（%）（100 次重复上的移动平均值）], {
  set text(size: 8pt)
  set par(first-line-indent: 0pt, leading: 0.62em, justify: false)
  table(
    columns: (1.35fr, 0.7fr, 0.85fr, 0.85fr, 0.85fr, 0.85fr, 0.85fr),
    inset: (x: 3.5pt, y: 2.4pt),
    align: (left + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
    stroke: none,
    table.header(
      [*科学家行为*], [*控制组 ↓*], table.cell(colspan: 2)[*最低期望质量*], table.cell(colspan: 2)[*高竞争*], [],
      [], [*比较偏误 →*], [*客观*], [*过度自信*], [*客观*], [*过度自信*],
    ),
    table.hline(stroke: 0.55pt),
    [仅投资于发表], [57.61], [], [], [], [], [],
    [被拒后评审], [32.71], [40.56], [29.47], [62.79], [58.01], [],
    [发表后评审], [66.91], [27.86], [28.05], [30.66], [27.04], [],
    table.hline(stroke: 0.55pt),
  )
  v(0.15em)
  block(width: 92%)[
    #set text(size: 8pt, fill: luma(55))
    改编自 Bianchi et al.（2018）。
  ]
})

#tab("9.4", [不同情景中的平均发表质量（100 次重复上的移动平均值，随后归一化到 0–1）], {
  set text(size: 8pt)
  set par(first-line-indent: 0pt, leading: 0.62em, justify: false)
  table(
    columns: (1.35fr, 0.7fr, 0.85fr, 0.85fr, 0.85fr, 0.85fr, 0.85fr),
    inset: (x: 3.5pt, y: 2.4pt),
    align: (left + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
    stroke: none,
    table.header(
      [*科学家行为*], [*控制组 ↓*], table.cell(colspan: 2)[*最低期望质量*], table.cell(colspan: 2)[*高竞争*], [],
      [], [*比较偏误 →*], [*客观*], [*过度自信*], [*客观*], [*过度自信*],
    ),
    table.hline(stroke: 0.55pt),
    [仅投资于发表], [0.60], [], [], [], [], [],
    [被拒后评审], [0.98], [0.71], [0.85], [0.44], [0.49], [],
    [发表后评审], [0.41], [0.00], [0.01], [1.00], [0.36], [],
    table.hline(stroke: 0.55pt),
  )
  v(0.15em)
  block(width: 92%)[
    #set text(size: 8pt, fill: luma(55))
    改编自 Bianchi et al.（2018）。
  ]
})

#tab("9.5", [不同制度设定与行为策略下前十篇已发表论文的平均发表质量（100 次重复上的移动平均值，随后归一化到 0–1）], {
  set text(size: 8pt)
  set par(first-line-indent: 0pt, leading: 0.62em, justify: false)
  table(
    columns: (1.35fr, 0.7fr, 0.85fr, 0.85fr, 0.85fr, 0.85fr, 0.85fr),
    inset: (x: 3.5pt, y: 2.4pt),
    align: (left + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
    stroke: none,
    table.header(
      [*科学家行为*], [*控制组 ↓*], table.cell(colspan: 2)[*最低期望质量*], table.cell(colspan: 2)[*高竞争*], [],
      [], [*比较偏误 →*], [*客观*], [*过度自信*], [*客观*], [*过度自信*],
    ),
    table.hline(stroke: 0.55pt),
    [仅投资于发表], [0.51], [], [], [], [], [],
    [被拒后评审], [0.91], [0.94], [1.00], [0.75], [0.83], [],
    [发表后评审], [0.36], [0.01], [0.00], [0.93], [0.34], [],
    table.hline(stroke: 0.55pt),
  )
  v(0.15em)
  block(width: 92%)[
    #set text(size: 8pt, fill: luma(55))
    改编自 Bianchi et al.（2018）。
  ]
})

#subsubsec[9.3.1.2　例子 2]

现在假设我们想操纵期刊采用的同行评议政策，检验从保密同行评议转向开放同行评议的效应，情境是科学家在评审他人稿件时对竞争与地位敏感。在保密同行评议下，作者与评审者不知道彼此身份，因此他们可能只对自己被拒作出反应：减少评审投入 $e_i$ 以惩罚未眷顾他们的系统。在开放同行评议下，作者与评审者身份公开，因此科学家可以在后来被期刊匹配时通过调整 $hat(Q)_i^s$ 来回报积极或消极编辑决定。注意，科学家对这种同行评议模式转变的敏感性已在一些近期“准实验”分析中被发现（例如 Bravo et al., 2019）。如果科学家能对地位与竞争作出反应，并利用同行评议来帮助或惩罚此前评审过自己稿件的作者，开放同行评议的积极收益是否以增加发表偏误为代价？我们能否在理想上量化这一代价有多大？

我们如何建模？为简单起见，假设科学家对基于自己的资源与当前未匹配评审者的资源之间的差异有一定感知。我们还假设，在开放同行评议中，作者在提交稿件时知道期刊以及可能的评审者。最后，与保密同行评议不同，我们假设在开放同行评议中，作者与评审者可以交叉角色：如果被此前评审过其稿件的作者评审，作者可以回报。简言之，在开放同行评议下，每个科学家作为作者可以观察谁评审了自己的稿件，并作为评审者可以观察自己正在评审谁的稿件。在保密同行评议下，只有第一点成立。

建构模型以考察开放式同行评议与竞争性报酬的效应。表 9.6 汇总了主要参数。

#tab("9.6", [例子 2：模型参数], {
  set text(size: 8.5pt)
  set par(first-line-indent: 0pt, leading: 0.65em, justify: false)
  table(
    columns: (auto, 1fr, auto),
    inset: (x: 5pt, y: 3pt),
    align: (left + horizon, left + horizon, left + horizon),
    stroke: none,
    table.header([*参数*], [], [*取值*]),
    table.hline(stroke: 0.55pt),
    [科学家数量], [], [240],
    [科学家初始资源], [], [0],
    [固定资源增益（每个时间步给每位科学家的初始资源禀赋）], [], [1],
    [作者偏误因子（把科学家资源转换为稿件质量时的噪声系数）], [], [0.1],
    [最佳质量逼近速度（所提交稿件质量随作者资源增加而变化的固定速率）], [], [0.1],
    [不可靠评审的资源折扣因子（科学家进行不可靠评审时的资源折扣率）], [], [0.5],
    [每个时间步结束时接受稿件的比例], [], [25%],
    table.hline(stroke: 0.55pt),
  )
  v(0.15em)
  block(width: 92%)[
    #set text(size: 8pt, fill: luma(55))
    改编自 Bianchi 与 Squazzoni（2022）。
  ]
})

在表 9.6 报告的参数设定下，我们模拟了科学家在保密与开放同行评议下作出反应的不同情景。我们考察以下作为评审者的行为策略：总是公平、总是不可靠、并对此前经历作出反应（例如此前被公平对待时公平，此前被不公平对待时不公平）。如果评审者对先前经历作出反应，偏误水平近似于随机情形，即稿件发表可能由编辑掷硬币决定。我们把这些结果作为基线，比较互惠策略在两种同行评议设定中的效应。

#fig("9.1", [评审者行为对保密同行评议中发表偏误的影响。圆圈：公平；方块：不公平；三角：反应型。数值为 200 次实现的平均。来源：Bianchi & Squazzoni（2022）], image("../figures/fig_9_1.png", width: 100%), width: 82%)

图 9.2 显示第一个感兴趣结果（（1）），即在两个同行评议设定中比较互惠策略时的发表偏误。在开放同行评议下，发表偏误增加超过 20%，并比编辑决定随机的情形额外增加约 20% 偏误。这提示只要我们假设评审者对合作信号敏感，开放同行评议就可能是有害的。进一步结果（报告于 Bianchi & Squazzoni, 2022）表明，即便评审者只对学术地位较低（即资源少于自己）的前评审者报复，而在此前不利评审者是更高地位科学家时保持公平，对结果的效应也只差一点点（发表偏误水平差异不高于 5%）。

#fig("9.2", [科学家互惠策略对保密 vs. 开放同行评议中发表偏误的影响。三角：间接互惠（保密同行评议）；圆圈：直接互惠（开放同行评议）。数值为 200 次实现的平均。来源：Bianchi & Squazzoni（2022）], image("../figures/fig_9_2.png", width: 100%), width: 82%)

图 9.3 显示第二个结果（（2）），即发表的平均质量。即便与随机编辑决定相比，开放同行评议也会导致最低的发表质量。注意，我们检验了这些结果对所有初始参数变化的敏感性，发现得到确认（见 Bianchi & Squazzoni, 2022 的补充材料）。总之，这一练习提示：如果存在使科学家把同行评议框定为信号博弈的实践与规范，那么开放同行评议政策一旦全球采用，可能相比保密同行评议增加 20% 以上的发表偏误，从而损害发表质量。显然，也可以通过考虑其他因素、更细致以及考虑经验基础行为来设计其他计算机检验。尽管如 Feliciani 等人（2019）对同行评议计算机模拟研究的综述所建议，更具现实性且经验校准的模型参数化将很重要，这里这些案例只旨在例示一种人工检验政策干预的方法。

#fig("9.3", [不同同行评议模型下评审者行为对已发表论文平均质量的影响。矩形内：保密（黑）vs. 开放同行评议（白）中互惠策略的比较。数值为 200 次实现的平均。来源：Bianchi & Squazzoni（2022）], image("../figures/fig_9_3.png", width: 100%), width: 66%)

#sec[9.4　结论]

在本章中，我们把 ABM 呈现为一种方法，对政策干预的非线性、复杂效应进行计算实验检验，因为这些效应可以决定互动效应与个体适应。这可以扩大实验政策分析师的工具箱，尤其当由于各种伦理、政治或经济约束而无法设计 RCT 时。在政策设计前也需要计算机内检验，以探索潜在意外后果，或者当理解社会过程可以提供相关洞见以增强全面政策评估时。在我们看来，ABM 可以富有成效地补充、丰富、甚至在必要时替代更传统的行为公共政策方法。

然而，使用 ABM 也有重要局限。正如 Gilbert 等人（2018）在对公共政策计算建模实践的综合综述中所讨论的，决定适当模型分辨率需要关键决策。除了这里呈现的假想练习（我们提出了抽象例子），在具体情境中，模型最优抽象水平取决于建模目的与被建模系统的性质（Edmonds et al., 2019）。例如，在 COVID-19 大流行期间，流行病学家使用 ABM 模拟各种抗传染政策以压平曲线，在某些参数（如总体规模）上达到适当分辨率。然而，他们对相关其他方面（如社会网络与外部性）遵循经验上不可信的假设，这损害了更全面地探索可能政策干预，同时低估了不确定性的根本作用（批判性概述见 Squazzoni et al., 2020；流行病学模型中网络经验校准的例子见 Manzo & van der Rijt, 2020）。

这提出了在公共政策中使用 ABM 的两个相互关联挑战：通过现有或临时数据校准模型参数的经验数据使用，以及模型发现对告知政策干预或政策评价的启发价值（Tracy et al., 2018）。在这方面，如 Murray、Marshall 与 Buchanan（2021, 1655）在其提出的“目标试验框架”中所建议，当与行为政策通常的实验框架结合时，ABM 可以纳入目标总体的经验数据（例如从可用数据源校准个体显著特征）以及对假想试验的详细明确说明，同时利用这些模型的计算机内实验性质作为“人工世界”，“没有伦理、后勤或财政约束，并且所关注的暴露可被研究调查者完美操纵，无论这在真实世界中是否实际可行或合乎伦理”。这将有助于填补经验数据与不可观察变量之间的缺口，并为研究设计提供信息。此外，遵循 Bravo 等人（2012），用小型试点、RCT 或详细观察研究的结果校准 ABM，或者在模型中重跑现有试验，同时把原始目标总体的特征缩放到具有其他特征的总体，或检验与此前研究中原先复现的网络结构不同的其他网络结构，可以帮助我们增加推广或对政策发现进行反事实检验。这将有助于评估结果对情境细节的依赖，并帮助我们理解对复杂社会行为的因果推断练习需要多仔细的审查。

#subsec[延伸阅读]

#bullet-list((
  [Epstein, J. M. (2006). _Generative Social Science: Studies in Agent-Based Computational Modeling_. Princeton, NJ: Princeton University Press.],
  [Manzo, G. (2022). _Agent-Based Models and Causal Inference_. Hoboken, NJ: Wiley & Sons.],
  [Page, S. E. (2018). _The Model Thinker_. New York, NY: Basic Books.],
))

#point-box("复习问题")[
  #num-list((
    [RCT 用于公共政策有哪些局限？],
    [什么是基于主体建模？],
    [使用 ABM 考察社会过程有哪些好处？],
    [ABM 可以由经验数据提供信息吗？],
    [ABM 作为告知政策干预的方法有哪些局限？],
  ))
]

#point-box("复现材料")[
  模型用 NetLogo 构建。代码可在以下链接获取：

  https://www.comses.net/codebases/6b77a08b-7e60-4f47-9ebb-6a8a2e87f486/releases/1.0.0/（例子 1）。

  https://www.comses.net/codebases/3d99eb9f-ae4f-42d0-8c58-9d28757161c0/releases/1.0.0/（例子 2）。
]

#refs-heading()

#ref-entry[Axelrod, R. (1997). _The complexity of cooperation. Agent-based model of competition and collaboration_. Princeton University Press.]

#ref-entry[Battistin, E., & Bertoni, M. (this volume). Counterfactuals with experimental and quasi-experimental variation. In A. Damonte & F. Negri (Eds.), _Causality in policy studies – A pluralist toolbox_. Springer.]

#ref-entry[Bianchi, F., Grimaldo, F., Bravo, G., & Squazzoni, F. (2018). The peer review game: An agent-based model of scientists facing resource constraints and institutional pressures. _Scientometrics, 116_(3), 1401–1420.]

#ref-entry[Bianchi, F., & Squazzoni, F. (2015). Agent-based models in sociology. _Wiley Interdisciplinary Reviews: Computational Statistics, 7_(4), 284–306.]

#ref-entry[Bianchi, F., & Squazzoni, F. (2016). Is three better than one? Simulating the effect of reviewer selection and behavior on the quality and efficiency of peer review. In L. Yilmaz, W. K. V. Chan, I. Moon, T. M. K. Roeder, C. Macal, & M. D. Rossetti (Eds.), _Proceedings of the 2015 winter simulation conference_ (pp. 4081–4089). IEEE Press.]

#ref-entry[Bianchi, F., & Squazzoni, F. (2020). Modelling and social science. Problems and promises. In E. A. Moallemi & F. J. de Haan (Eds.), _Modelling transitions. Virtues, vices, visions of the future_ (pp. 60–74). Routledge.]

#ref-entry[Bianchi, F., & Squazzoni, F. (2022). Can transparency undermine peer review? A simulation model of scientist behavior under open peer review. _Science and Public Policy_, scac027.]

#ref-entry[Boero, R., & Squazzoni, F. (2005). Does empirical embeddedness matter? Methodological issues on agent-based models for analytical social science. _Journal of Artificial Societies and Social Simulation, 8_(4), 6.]

#ref-entry[Bravo, G., Grimaldo, F., López-Iñesta, E., Mehmani, B., & Squazzoni, F. (2019). The effect of publishing peer review reports on referee behavior in five scholarly journals. _Nature Communications, 10_, 322.]

#ref-entry[Bravo, G., Squazzoni, F., & Boero, R. (2012). Trust and partner selection in social networks: An experimentally-grounded model. _Social Networks, 34_(4), 481–492.]

#ref-entry[Chalabi, Z., & Lorenc, T. (2013). Using agent-based models to inform evaluation of complex interventions: Examples from the built environment. _Preventive Medicine, 57_(5), 434–435.]

#ref-entry[Coleman, J. S. (1990). _Foundations of social theory_. Belknap.]

#ref-entry[Dolan, P., & Galizzi, M. M. (2014). Getting policy-makers to listen to field experiments. _Oxford Review of Economic Policy, 30_(4), 725–752.]

#ref-entry[Dolan, P., & Galizzi, M. M. (2015). Like ripples on a pond: Behavioral spillovers and their implications for research and policy. _Journal of Economic Psychology, 47_(4), 1–16.]

#ref-entry[Edmonds, B., Le Page, C., Bithell, M., Chattoe-Brown, E., Grimm, V., Meyer, R., Montañola-Sales, C., Ormerod, P., Root, H., & Squazzoni, F. (2019). Different modelling purposes. _Journal of Artificial Societies and Social Simulation, 22_(3), 6.]

#ref-entry[Edwards, M. A., & Siddhartha, R. (2017). Academic research in the 21st century: Maintaining scientific integrity in a climate of perverse incentives and hypercompetition. _Environmental Engineering Science, 34_(1), 51–61.]

#ref-entry[Epstein, J. M. (2006). _Generative social science: Studies in agent-based computational modeling_. Princeton University Press.]

#ref-entry[Feliciani, T., Luo, J., Ma, L., Lucas, P., Squazzoni, F., Marušić, A., & Shankar, K. (2019). A scoping review of simulation models of peer review. _Scientometrics, 121_(1), 555–594.]

#ref-entry[Forsberg, E., Geschwind, L., Levander, S., & Wermke, W. (Eds.). (2022). _Peer review in an era of evaluation: Understanding the practice of gatekeeping in academia_. Edward Elgar.]

#ref-entry[Galizzi, M., & Wiesen, D. (2018). Behavioral experiments in health economics. In J. H. Hamilton, A. Dixit, S. Edwards, & K. Judd (Eds.), _Oxford research encyclopedia of economics and finance_. Oxford University Press.]

#ref-entry[Giabbanelli, P. J., Tison, B., & Keith, J. (2021). The application of modeling and simulation to public health: Assessing the quality of agent-based models for obesity. _Simulation Modelling Practice and Theory, 108_, 102268.]

#ref-entry[Gilbert, N. (2008). _Agent-based models_. Sage.]

#ref-entry[Gilbert, N., Ahrweiler, P., Barbrook-Johson, P., Narasimhan, P., & Wilkinson, H. (2018). Computational modelling of public policy: Reflections on practice. _Journal of Artificial Societies and Social Simulation, 21_(1), 14.]

#ref-entry[Gilbert, N., & Troitzsch, K. G. (2005). _Simulation for the social scientist_ (2nd ed.). McGraw-Hill.]

#ref-entry[Grimes, D. R., Bauch, C. T., & Ioannidis, J. P. A. (2018). Modelling science trustworthiness under publish or perish pressure. _Royal Society Open Science, 5_(1), 171511.]

#ref-entry[Hedström, P., & Bearman, P. (2009). What is analytical sociology all about? An introductory essay. In P. Hedström & P. Bearman (Eds.), _The Oxford handbook of analytical sociology_ (pp. 3–24). Oxford University Press.]

#ref-entry[Hedström, P., & Manzo, G. (2015). Recent trends in agent-based computational research: A brief introduction. _Sociological Methods & Research, 44_(2), 179–185.]

#ref-entry[Hedström, P., & Udehn, L. (2009). Analytical sociology and theories of the middle range. In P. Hedström & P. Bearman (Eds.), _The Oxford handbook of analytical sociology_. Oxford University Press.]

#ref-entry[Imai, K., King, G., & Stuart, E. A. (2008). Misunderstandings between experimentalists and observationalists about causal inference. _Journal of the Royal Statistical Society A, 171_(2), 481–502.]

#ref-entry[Klein, M., Frey, U. J., & Reeg, M. (2019). Models within models – Agent-based modelling and simulation in energy systems analysis. _Journal of Artificial Societies and Social Simulation, 22_(4), 6.]

#ref-entry[Kremmydas, E., Athanasiadis, I. N., & Rozakis, S. (2018). A review of agent-based modelling for agricultural policy evaluation. _Agricultural Systems, 164_, 95–106.]

#ref-entry[Macy, M. W., & Willer, R. (2002). From factors to actors: Computational sociology and agent-based modeling. _Annual Review of Sociology, 28_, 143–166.]

#ref-entry[Macy, M. W., & Flache, A. (2009). Social dynamics from the bottom up: Agent-based models of social interaction. In P. Hedström & P. Bearman (Eds.), _The Oxford handbook of analytical sociology_ (pp. 245–268). Oxford University Press.]

#ref-entry[Manzo, G. (2022). _Agent-based models and causal inference_. Wiley.]

#ref-entry[Manzo, G., & van der Rijt, A. (2020). Halting SARS-CoV-2 by targeting high-contacts individuals. _Journal of Artificial Societies and Social Simulation, 23_(4), 10.]

#ref-entry[de Marchi, S., & Page, S. E. (2014). Agent-based models. _Annual Review of Political Science, 17_, 1–20.]

#ref-entry[Miller, J. H., & Page, S. (2009). _Complex adaptive systems: An introduction to computational models of social life_. Princeton University Press.]

#ref-entry[Murray, E. J., Marshall, B. D. L., & Buchanan, A. L. (2021). Emulating target trials to improve causal inference from agent-based models. _American Journal of Epidemiology, 190_(8), 1652–1658.]

#ref-entry[Powell, K. E., Kibbe, D. L., Ferencik, R., Soderquist, C., Phillips, M. A., Vall, E. A., & Minyard, K. J. (2017). System thinking and simulation modelling to inform childhood obesity policy and practice. _Public Health Reports, 132_, 33–38.]

#ref-entry[Shafir, E. (Ed.). (2012). _The behavioral foundations of public policy_. Princeton University Press.]

#ref-entry[Squazzoni, F. (2012). _Agent-based computational sociology_. Wiley.]

#ref-entry[Squazzoni, F. (2014). A social-science inspired complexity policy: Beyond the mantra of incentivization. _Complexity, 19_(6), 5–13.]

#ref-entry[Squazzoni, F. (2017). Towards a complexity-friendly policy: Breaking the vicious circle of equilibrium thinking in economics and public policy. In J. Johnson, A. Nowak, P. Ormerod, B. Rosewell, & Y.-C. Zhang (Eds.), _Non-equilibrium social science and policy_ (pp. 135–148). Springer.]

#ref-entry[Squazzoni, F., & Gandelli, C. (2012). Saint Matthew strikes again: An agent-based model of peer review and the scientific community structure. _Journal of Informetrics, 6_(2), 265–275.]

#ref-entry[Squazzoni, F., & Gandelli, C. (2013). Opening the black-box of peer review: An agent-based model of scientist behaviour. _Journal of Artificial Societies and Social Simulation, 16_(2), 3.]

#ref-entry[Squazzoni, F., Pohill, G. J., Edmonds, B., Ahrweiler, P., Antosz, P., Scholz, G., Chappin, E., Borit, M., Verhagen, H., Giardini, F., & Gilbert, N. (2020). Computational models that matter during a global pandemic outbreak: A call to action. _Journal of Artificial Societies and Social Simulation, 23_(2), 10.]

#ref-entry[Straßheim, H., & Beck, S. (Eds.). (2019). _Handbook of Behavioural change and public policy_. Edward Elgar.]

#ref-entry[Tesfatsion, L., & Judd, K. L. (Eds.). (2006). _Handbook of computational economics. Volume 2: Agent-based computational economics_. North-Holland.]

#ref-entry[Tracy, M., Cerdá, M., & Keyes, K. M. (2018). Agent-based modelling in public health: Current applications and future directions. _Annual Review of Public Health, 39_, 77–94.]
