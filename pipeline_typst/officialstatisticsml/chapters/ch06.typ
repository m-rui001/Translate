#import "../template.typ": *

// ============================================================
//  第 6 章  国家统计组织机器学习中的公平性
// ============================================================

#chapter-head(6, [国家统计组织机器学习中的公平性], [Fairness in Machine Learning for National Statistical Organizations])

#block[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #text(size: 9.6pt, fill: luma(60))[
    *帕特里克·奥利弗·申克*（Patrick Oliver Schenk）· *克里斯托夫·克恩*（Christoph Kern）· *弗劳克·克罗伊特*（Frauke Kreuter）\
    慕尼黑大学统计系，德国慕尼黑；慕尼黑机器学习中心（MCML），德国慕尼黑；美国马里兰大学，美国马里兰州学院公园 \
    电子邮箱：p.o.s.on.stats\@gmail.com；christoph.kern\@stat.uni-muenchen.de；frauke.kreuter\@stat.uni-muenchen.de
  ]
]

== 6.1　引言

机器学习（ML）应用在国家统计组织（NSO）中被广泛使用，以提高数据生产流程的及时性与成本效益。随着 NSO 借助机器学习算法提供新产品或改进现有产品，它们需要确保维持高质量标准。此类标准可以编入诸如 Yung et al. (2022) 提出的“统计算法质量框架”（QF4SA）之类的框架，该框架包含五个维度：准确性、及时性、成本效益、可解释性与可复现性。

我们认为，公平性应当被纳入 NSO 的质量评估：既与当前质量概念相互作用，也作为其自身的质量维度。具体而言，我们假定关于算法公平性的丰富研究已经发展出各种概念与方法论，它们与 NSO 确保安全、可靠地部署机器学习这一目标相一致。同时，我们强调数据的关键作用：数据是设计决策、收集与处理步骤一系列作用的结果，而这些步骤共同影响下游的公平性误差。NSO 的经验、实践与标准能够丰富机器学习公平性文献，因为后者关注开发高质量数据产品——无论在测量还是代表性方面——以供广泛的下游任务使用。

为应对机器学习在各个关键领域的广泛应用，算法公平性研究已发展成一个多面、跨学科的研究领域，深深植根于计算机科学与机器学习共同体。公平机器学习研究关注算法可能被部署用于在社会情境中为决策提供信息或分配资源所产生的影响（Mitchell et al. 2021; Mehrabi et al. 2021; Barocas et al. 2019）。在此类情境中，当模型输出取决于个人“受保护”属性而非个人自主选择时，就会产生公平性关切。然而，由于模型从历史数据中学习，基于此类受保护属性（例如性别、年龄或族裔出身；Barocas and Selbst 2016）的社会差异可能被纳入模型结构，并通过其预测向前传递。公平机器学习文献已发展出大量公平性概念与度量来量化这种基于模型的差异，重点关注对模型输出与误差的分组评估。这催生了以算法方式评估给定预测模型公平性属性的方法论（Kim et al. 2019; von Zahn et al. 2023），以及在建模管线不同阶段对机器学习模型进行“去偏”的各种技术（即预处理、中处理与后处理方法；Carton et al. 2016）。然而，由于聚焦于预测建模与算法决策，公平性文献关注的是用于数据分析的机器学习，而不是用于数据收集、处理与生产的机器学习——而后者正是 NSO 的主要工作。

下文我们将概述公平性考量如何超越算法决策情境并与 NSO 的数据生产过程相互作用（第 6.2 节），在公平性与 QF4SA 之间建立联系（第 6.3 节），并批判性地讨论对 NSO 中影响公平性之决策的启示（第 6.4 节）。第 6.5 节总结全文。

== 6.2　公平性的角色与重要性

*数据与决策*

在我们看来，人类收集、生产与分析数据的主要原因包括描述世界、了解世界和预测世界。以这种方式获得的结果在用于为决策提供信息时，可以说最具 consequential。第一，这可能相当间接地发生，例如当这些结果进入公共与政治话语或推进科学知识时；也可能直接发生，例如当法律要求根据普查统计作出特定改变时。这显然属于官方统计的领域。第二，关于较低层面数据驱动决策的一个例子，可以考虑一家公共就业机构训练一个机器学习模型，预测其服务的每个个体长期就业的可能性（Desiere et al. 2019; Körtner and Bonoli 2023）。对于概率超过某一阈值的任何人，该机构都会提供一个职业培训项目，而低于该阈值的所有人则被排除在该培训项目之外。这是自动化决策（ADM）的一个例子。#footnote[相比之下，半自动化决策指模型预测（这里是长期失业的概率）只是人类决策者考虑的若干因素之一的设置。] 尽管 NSO 自身并不从事这种数据驱动决策，我们仍出于两个原因强调决策：（i）NSO 的数据产品可能被下游用户用于训练 ADM 模型。由于此类模型的好坏取决于其所训练的数据——以及可用于这些数据的文档——NSO 在实现公平性方面扮演着关键的上游角色。（ii）决策、特别是 ADM，是公平机器学习文献的核心，因此这一背景对于理解该文献的许多视角是必要的。

当然，公平性既不是一个新概念，也不是迄今不重要的概念。然而，在拥有基于机器学习的预测与 ADM 的世界中，两个重要方面已经改变：能动性与规模。（i）随着模型预测在决策中变得越来越重要（ADM 处于这一光谱的末端），人类主体在决策中失去其自由裁量权。这一点至关重要，因为我们作为人类期待其他人类（例如上述例子中的就业官员）即便没有被明确告知或激励，也会在决策中关心正义与公平。如果人类越来越多地被排除在回路之外，且没有仔细设计整个决策管线、特别是其所采用的训练模型，就不能指望决策是公正的。（ii）投资资源训练用于 ADM 的模型对于大规模部署尤其值得。从事高风险、大规模（自动化）决策的组织（例如一个国家的就业机构），也可能是一个国家 NSO 数据产品在此类用途上最可能的用户之一#footnote[或者它们可能扮演双重角色，既有决策分支，也有与 NSO 非常相似的数据生产分支。]，这凸显了 NSO 数据产品公平性的潜在影响。

*正义与公平*

有了这一决策背景，我们就可以澄清正义（justice）与公平（fairness）这两个术语，因为它们常常被有些随意地使用，即便在公平机器学习文献内部也是如此。我们的阐述基于 Kuppler et al. (2022) 更深入的讨论。全局正义关注整个社会的属性，而局部正义在较低层面运作：正如我们公共就业机构的例子，它通常涉及机构向个人分配稀缺资源。普遍接受的正义原则包括平等（待遇平等或结果平等）、“应得”（根据一个人的生产贡献、努力或成本而获得收益或物品的主张；Moriarty 2018）、需要（生存需要、过人类生活的需要，或在社会中履行自身角色的需要）以及效率（通过把资源分配给从中受益最多的人来最大化全社会的结果）。这些原则可能而且常常彼此冲突，也与其他目标冲突。公平性不如正义根本：从机制角度看，公平性可以视为实现正义（在社会中／在决策中）的手段。尽管哪种正义原则最合适以及正义与其他合意属性之间的权衡可能因情境而异，但若干领域早已认识到，一般而言，正义是一种有吸引力的品质。#footnote[也许“无知之幕”是最著名的论证：如果不知道自己将出生在社会中的哪个位置，人们会宁愿选择正义社会而非不义社会。] 由于正义对人类而言是合意的，而公平性是实现正义的一种或唯一工具，公平性一般也是合意的。

Kuppler et al. (2022) 与 Scantamburlo et al. (2024) 认识到，在数据驱动决策中，对预测步骤（训练并应用机器学习模型）与决策步骤加以区分是有帮助的。二者都认同上述富有启发性的公平性作为工具的定义：公平的预测机器学习模型（Kuppler et al. 2022）或公平的整个系统（即两个步骤合在一起，Scantamburlo et al. 2024）有助于公正的决策与公正的社会。

文献中常常从数据分析师的角度看待预测步骤：分析师拿到（固定的）数据，或许经过一点预处理，然后将其投入模型训练。我们建议拓宽这一视角：决策步骤之前的一切都应当被视为预测步骤的一部分。因此，不仅最终的模型训练，而且这条链上的所有步骤都对最终结果的（不）公平性有所贡献——从设计数据收集，到实施收集，再到（预）处理期间对数据所作的一切修改。特别是在 NSO 中，这是一个多步骤过程，例如总调查误差（TSE）框架（见 Groves et al. 2009, 第 2.3 章）或一些更针对机器学习数据的衍生框架（例如 Amaya et al. 2020、West et al. 2023 以及本书 Puts et al. 2025）所描述的那样。沿着这条链，公平性误差会累积，这有几层含义。第一，重要的是考虑沿链的累积公平性效应，而不仅仅是自身所在特定步骤引入的额外不公平性，以避免温水煮青蛙问题。第二，公平性误差可能不止是可加的：例如，在正在进行的研究中，我们发现当同时缺少重要特征时，训练数据中总体代表性失真的影响可能更糟。一个人在链上所处的位置越早，其影响公平性的选择所具有的杠杆作用就越大。除了刚才提到的两点理由之外：如果在某一步中某个群体（在很大程度上）被从数据中移除，那么在后续步骤中就不可能（可靠地）为该群体评估公平性，或者该群体可能被完全遗忘。

预测步骤为决策步骤提供输入。同样，创建数据产品之链上的每一步都为下一步提供输入。尽管 NSO 可能不参与一长串步骤中的最后几步（训练模型与决策），但它们提供关键输入，使其重要数据产品的公平性至关重要。#footnote[此外，NSO 的角色与许多现实情境并无根本不同，因为就业机构等决策机构（见 Allhutter et al. 2020）常常可能把某些步骤（例如模型训练）外包。]

*多重目标、量化与优化*

与旨在估计某些所关注参数的传统统计模型不同，监督机器学习模型不是为其自身而训练，而是为了（在某个目标总体上）部署。然而，只有被认为表现足够好的训练模型才是实际部署的候选。首先也是最重要的，以评估和选择机器学习模型的指标衡量的总体模型性能必须足够高。在指导 NSO 的质量维度中（见 QF4SA，Yung et al. 2022 与第 6.3 节），这对应准确性。然而，还有额外目标需要考虑：特别是模型应当可解释、公平、稳健且可复现。对于某些质量维度（如可解释性），直接量化模型在这些维度上表现如何非常困难（Molnar 2020, 第 3.4 章），因此使用模型简洁性和模型稀疏性等辅助构念（例如 Rudin 2019）。幸运的是，公平性确实存在具体的度量。这一点，连同存在改善公平性的措施（见下文），意味着公平性并非一个定性的、无形的或仅仅理论学术的概念，而是可以付诸实践的概念。

由于通常很不可能恰好处于这样一种情形：存在唯一一个在每个维度上都最优（即优于所有其他模型）的模型，同时满足多个目标是成问题的。除非愿意放弃除一个目标之外的所有目标，否则主要有三种方法。第一，可以把多个目标组合为单一目标，例如加权和。然后组织必须决定该和中每个目标的相对权重，并且如果各维度具有不同单位，还要决定如何换算单位。第二，多目标优化方法旨在找到帕累托最优模型集合，即所有这样的模型构成的集合：不存在另一个模型在至少一个维度上严格更好、而在所有其他维度上不更差。除了计算复杂之外，这会产生一个（可能非常大的）模型集合：因此，为选择部署其中哪个模型，组织仍需要找到关于多个目标之间权衡的决策规则。第三，可以只选择一个主要目标进行优化（通常是性能），并把其他目标作为数学约束施加，例如规定可容忍的最大不公平程度。由于这一程度必须精确陈述，且此类法律要求（尚）不存在，组织可能不得不对自身的数据分析与数据产品施加公平性约束。因此，三种方法都要求组织深思熟虑并作出决策，而这些决策可能取决于情境（即具体数据产品）。

*如何处理（不）公平性*

在实践中，公平性评估往往只是事后考虑，即在模型训练和选择之后进行。如果模型未通过公平性检查，有若干策略，但没有一个是理想的。第一，可以干脆不部署未通过质量要求的训练模型，并就此停止所有工作。对 NSO 而言，对于一个失败的新的、可选的数据产品或实验性程序，这可能是一个选项，但并不是可行的通用策略。没有任何切实产出，这也具有可能最差的成本效益。第二，不公平的数据产品仍可能发布。若有充分警告和恰当文档，潜在的下游数据用户便可决定是使用该数据产品还是另一个更公平的产品、它适合哪些用途，以及可用于总体中的哪些群体。对局限性进行良好记录是关键，因为：（i）下游数据用户评估公平性的能力可能不如作为产品生产者的 NSO；（ii）此类信息也可能有助于缓解在此类数据上训练的模型的不公平性。无论如何，这把责任推给了用户。除实验性的可选数据产品之外，发布不公平的数据产品可能有悖于准确性质量维度，并且从更大的图景看，也可能不是增强 NSO 可信度的最佳策略。第三，可以把项目沿管线向上推回，要么一直推回，要么在可行时推回到链上公平性问题开始的那一步。我们将在下文谈及获得更公平数据产品的途径。

最后一种有时被遗忘的策略来自模型多重性：即经常存在多个模型，它们都表现得几乎与最佳性能模型一样好——这在经验上已被观察到（Breiman 2001 可能是第一位，或至少是第一位著名的观察者），并在理论上得到讨论（Semenova et al. 2022）。从这个在预测性能上功能相同的所谓罗生门（Rashomon）模型集合中，人们选择在另一目标上最好的那个，例如可解释性（Rudin 2019）或公平性（Rodolfa et al. 2020, 第 11.4.2 章），或在这些目标中的若干上最好。通常，如果模型本来就要训练（以找出性能最高者），这种方法的资源消耗并不大，而且公平性评估的计算成本一般相对较低。然而，并不能保证模型多重性很可能产生公平的候选模型。事实上，如果模型之间的唯一区别只在于其模型类别，那么可能只能缓解这一来源的不公平性。#footnote[例如，当数据饥渴型模型类别平均表现很好，但对小型少数群体通常表现较差时。] 还有其他一些策略，例如改变特征集合（例如排除具有高测量误差、缺失或在某些受保护群体中变异性很小的特征）。然而，处于这些步骤上游的任何不公平性根本原因（纳入模型类别、特征工程与选择等）一般不会因模型多重性而得到解决。

总之，只在训练之后考虑公平性可能浪费 NSO 有限的资源以及计算复杂模型所需的精力，并可能延迟交付数据产品、带着不公平性交付，或根本无法交付。因此，在整个链上始终关注公平性是审慎的。文献中讨论的公平机器学习策略大致可分为预处理、中处理与后处理方法（Mehrabi et al. 2021, 第 5 章）。

后处理，即在训练好的模型之上加一层以改变其预测行为，在数据和模型训练是黑箱时最有意义（同上）。对 NSO 而言通常不应如此，除非链上的某些部分不是内部完成的。中处理方法涉及对优化的改变，例如把公平性直接纳入损失函数或作为一个约束。这些选项应当始终得到认真考虑。预处理“试图变换数据，从而消除潜在歧视”（Mehrabi et al. 2021, 第 5 章）。与上述预测步骤的有限视角类似，文献主要聚焦于固定或已发现的数据视角。NSO（及其他数据生产者）参与整个管线，并拥有开发良好的工具箱，包括数据收集工具（例如调查）的设计、抽样方案等等。在设计和生产公平数据，或在必要时引入新的或额外数据方面，有很大空间。同样，在开展调查等时，对数据质量进行连续、近实时的监测已经十分常见。

== 6.3　官方统计的公平性与质量维度

沿多个维度评估并记录机器学习模型的适用性，是其在 NSO 高风险情境中部署的关键前提。“统计算法质量框架”（QF4SA；Yung et al. 2022）等概念——以及考虑公平性方面的近期扩展（Saidani et al. 2023; Saidani and Dumpert 2025）——针对官方统计中机器学习的典型用途量身定制，为 NSO 继续维持高质量标准提供了宝贵指南。我们认为，把公平性考量系统地映射到 QF4SA 可以丰富和扩展当前质量维度，使现有要求更明确，并能够全面记录潜在的模型局限。通过公平性透镜重新评估质量概念，可以指出盲点并引入额外保障，重点关注 NSO 数据产品各种 consequential 的下游用途。关于公平性与 QF4SA 相互作用的详细讨论，请读者参阅 Schenk and Kern (2024)。

*多组质量*

把公平性考量纳入 QF4SA 的质量维度，首先需要认识到受保护属性在公平性文献中的核心作用。在算法公平性中，模型就其对社会群体产生差别影响的潜在可能性受到评估，社会群体最常由超出个人自主选择的个人特征（如性别、年龄或族裔出身）来界定（Mehrabi et al. 2021; Makhlouf et al. 2021; Mitchell et al. 2021）。多组公平性采取交叉视角，超越简单的基于群体的关注，考虑（受保护与非受保护）属性之间的（复杂）交互（Hebert-Johnson et al. 2018; Kim et al. 2019）。群体公平性与多组公平性都与 QF4SA 的关键质量维度相联系：例如，在监督学习语境中，预测准确性不仅可以在总体上要求，也可以对在给定应用情境中可能被视为弱势的子群要求。群体不仅可以由受保护属性来界定，还可以由为所关注用例界定有意义类别的其他度量来界定，包括空间或时间单元。其 underlying 构想是：多准确模型不仅能为目标总体的小子集提供更可靠（或更诚实）的预测，还能为下游应用中可能出现的实际问题（如分布偏移）提供一定保护（Kim et al. 2022）。稳健性维度（Saidani et al. 2023; Saidani and Dumpert 2025）同样可以通过把随时间监测模型扩展到包含群体特定性能的度量而与（多）组视角相联系，这些度量可以作为不稳定的早期预警信号。可解释性维度与公平性考量紧密相连，其中包括使用可解释机器学习技术（Molnar 2020）来评估模型运作方式在不同弱势子群之间是否存在差异。可复现性不足可能产生相当大的公平性影响，特别是因为建模管线上的多种设计决策可能对模型性能和预测产生子群特定的影响（Simson et al. 2024）。公平性关切还联系到构建数据产品时可能需要的人工监督程度，因而也应当纳入成本效益与及时性的评估。

*超越 QF4SA 的公平性*

尽管 QF4SA 的质量维度主要聚焦于 NSO 产出的（算法）生产，数据产品本身也可以通过算法公平性的透镜来讨论。NSO 生产的数据可能作为第三方（如外部机构）的训练数据或用于评估与基准测试。由于数据中的偏差是下游公平性问题的主要根源之一（Mehrabi et al. 2021），NSO 高质量、包容性数据产品的重要性得到强化。虽然 QF4SA 无疑服务于这一目标，但 NSO 的数据产出可以从公平性视角专门评估。对个体层面数据，这包括少数群体的充分代表以及测量误差的群体特定考量（Rodolfa et al. 2020）。需要注意，不仅是数据收集，数据（后）处理过程也可能导致群体特定的数据缺陷，例如当小群体受到记录链接错误不成比例的影响时。一旦数据产品准备好发布，我们进一步指出，可以在任何模型训练之前应用常见的公平性度量（例如结果变量的（条件）统计均等；Makhlouf et al. 2021），以评估社会差异反映在数据本身中的程度。

== 6.4　讨论

公平性与正义的机制性联系、预测步骤对决策步骤的供给功能，以及我们在第 6.2 节讨论的输入端思维，都意味着：链上的每一步在了解其后环节——其输出如何以及为何目的被使用、最终将追求哪些正义原则和其他目标——之后，都能产生更公平的结果。第一个推论是，寻求此类信息有助于生产更公平的产品。这在数据产品有重要、重复、已知的下游用户时最可行。同样，在 NSO 内部，沿链的利益相关者不应当孤立运作。第二，某些数据产品可能有许多或先验未知的用户，因而无法针对特定下游用途的（公平性）需求量身定制。在这种情况下，我们建议输入端思维使群体与多组性能成为机器学习模型有吸引力的公平性度量。第三，就 NSO 也从事数据分析而言，它们必须深思哪些标准相关以及这些标准的次序或彼此之间的权衡。这些决策可能因数据产品而异，应当在 NSO 内部以及与外部数据用户之间加以记录和沟通。

关于数据，不公平性的来源可能归入三类：（错误）代表性、测量误差和缺失变量。考量既可以是绝对的（例如，每个群体在数据中是否得到充分代表？分类器对每个群体的准确性是否高于可接受的最低阈值？），也可以是相对的（例如，某些群体的测量误差是否更多？分类器对某些群体的准确性是否差得多？）。检验、记录并传达与关键数据质量维度相互作用的（多）组公平性至关重要。以数据为中心的公平性方法也指出了当前公平机器学习文献中的盲点：其对数据驱动（自动化）决策与二分类的强烈关注，往往把注意力从公平性问题的上游原因、数据处理管线上误差的累积效应以及有效推断与不确定性度量的考量上转移开。

== 6.5　结论

NSO 的数据产品为公共与政治话语提供信息，帮助推进科学知识，并被各种下游数据用户使用。因此，这些数据产品的公平性对于富有成效且公正的社会很重要；随着数据驱动决策持续扩大规模，它只会变得更加重要。请注意，这一视角并不与 NSO 描述社会现实的首要角色相冲突——与 ADM 中预测步骤和决策步骤之间的区分相一致（Kuppler et al. 2022），数据产品中的公平性更像是识别差异的前提条件，以及为最终可能据此行动的下游决策提供的输入。

机器学习模型训练出来是为了部署，只有显然表现足够好的模型才会被交付。除了准确性等典型性能度量之外，这种评估还必须考虑公平性等进一步的质量维度。由于质量维度相互影响，一般不可能同时针对所有维度优化模型。因此，关于相对重要性的决策需要由 NSO 作出，要么与关键的下游数据用户共同作出，要么独自作出。

在创建数据产品的所有步骤中从一开始并自始至终考虑公平性，而不是只在模型训练之后才考虑，可以节省投入到一个最终表现平平（甚至可能因太不公平而无法部署）产品上的资源（时间、精力、金钱等）。

我们强调了数据的作用。第一，数据质量可以说是机器学习模型公平性最大的单一贡献因素。第二，尽管公平机器学习文献大多把数据视为固定不变的，但像 NSO 这样的数据生产者处于独特位置：它们在数据（收集）设计方面拥有很大裁量权，并积累了关于如何做到这一点的丰富知识和工具箱。这是迫切需要拓宽的视角。

在我们看来，To et al. (2023) 关于人机交互所写的内容也适用于公平机器学习：当前研究与设计实践的效果是把受保护或潜在弱势群体“主要从缺陷与损害的角度”来看待。试图仅把机器学习模型中对受保护群体的不公平性保持在可接受水平之内，可能使公平性看起来像一件乏味的杂务。相反，公平性也可以理解为照亮机会：NSO 可以为受影响的群体创建新的数据产品，特别针对这些群体改进现有产品，并利用公平机器学习机制来发现实际上被特定数据产品置于不利地位（超出法律保护范围）的（子）群体。公平性可以激发并引导创新。

#refs((
  [D. Allhutter, F. Cech, F. Fischer, G. Grill, A. Mager, Algorithmic profiling of job seekers in Austria: how austerity politics are made effective. Front. Big Data 3, 1–17 (2020)],
  [A. Amaya, P.P. Biemer, D. Kinyon, Total error in a big data world: adapting the TSE framework to big data. J. Survey Stat. Methodol. 8(1), 89–119 (2020)],
  [S. Barocas, A.D. Selbst, Big data's disparate impact. California Law Rev. 104(3), 671–732 (2016)],
  [S. Barocas, M. Hardt, A. Narayanan, _Fairness and Machine Learning_ (2019). https://fairmlbook.org],
  [L. Breiman, Statistical modeling: the two cultures. Stat. Sci. 16(3), 199–231 (2001)],
  [S. Carton, J. Helsby, K. Joseph, A. Mahmud, Y. Park, J. Walsh, C. Cody, C.E. Patterson, L. Haynes, R. Ghani, Identifying police officers at risk of adverse events, in _Proceedings of the 22nd ACM SIGKDD International Conference on Knowledge Discovery and Data Mining_ (Association for Computing Machinery, New York City, 2016), pp. 67–76],
  [S. Desiere, K. Langenbucher, L. Struyven, Statistical profiling in public employment services. OECD Social, Employment and Migration Working Papers, No. 224 (2019). https://doi.org/10.1787/b5e5f16e-en],
  [R.M. Groves, F.J. Fowler Jr, M.P. Couper, J.M. Lepkowski, E. Singer, R. Tourangeau, _Survey Methodology_, 2nd edn. (John Wiley & Sons, Hoboken, 2009)],
  [U. Hebert-Johnson, M. Kim, O. Reingold, G. Rothblum, Multicalibration: calibration for the (computationally-identifiable) masses, in _Proceedings of the 35th International Conference on Machine Learning_, ed. by J. Dy, A. Krause, vol. 80. Proceedings of Machine Learning Research (2018), pp. 1939–1948],
  [M.P. Kim, A. Ghorbani, J. Zou, Multiaccuracy: black-box post-processing for fairness in classification, in _Proceedings of the 2019 AAAI/ACM Conference on AI, Ethics, and Society_ (Association for Computing Machinery, New York City, 2019), pp. 247–254],
  [M.P. Kim, C. Kern, S. Goldwasser, F. Kreuter, O. Reingold, Universal adaptability: target-independent inference that competes with propensity scoring. Proc. Natl. Acad. Sci. 119(4), e2108097119 (2022)],
  [J. Körtner, G. Bonoli, Predictive algorithms in the delivery of public employment services, in _Handbook of Labour Market Policy in Advanced Democracies_, ed. by D. Clegg, N. Durazzi (Edward Elgar Publishing, Cheltenham, 2023), pp. 387–398],
  [M. Kuppler, C. Kern, R. Bach, F. Kreuter, From fair predictions to just decisions? Conceptualizing algorithmic fairness and distributive justice in the context of data-driven decision-making. Front. Sociol. 7, 1–18 (2022)],
  [K. Makhlouf, S. Zhioua, C. Palamidessi, On the applicability of machine learning fairness notions. ACM SIGKDD Explorations Newsl. 23(1), 14–23 (2021)],
  [N. Mehrabi, F. Morstatter, N. Saxena, K. Lerman, A. Galstyan, A survey on bias and fairness in machine learning. ACM Comput. Surveys 54(6), 1–38 (2021)],
  [S. Mitchell, E. Potash, S. Barocas, A. D'Amour, K. Lum, Algorithmic fairness: choices, assumptions, and definitions. Ann. Rev. Stat. Its Appl. 8(1), 141–163 (2021)],
  [C. Molnar, _Interpretable Machine Learning. A Guide for Making Black Box Models Explainable_, 2nd edn. (Leanpub, Victoria, 2020). https://christophm.github.io/interpretable-ml-book],
  [J. Moriarty, Desert-based justice, in _The Oxford Handbook of Distributive Justice_, ed. by S. Olsaretti (Oxford University Press, Oxford, 2018), pp. 152–174],
  [M. Puts, D. Salgado, P. Daas, Leveraging machine learning for official statistics, in _Foundations and Advances of Machine Learning in Official Statistics_, ed. by F. Dumpert, Chap. 2 (Springer, Cham, 2025)],
  [K.T. Rodolfa, P. Saleiro, R. Ghani, Bias and fairness, in _Big Data and Social Science_, ed. by I. Foster, R. Ghani, R.S. Jarmin, F. Kreuter, J. Lane, Chapter 11, 2nd edn. (CRC Press, Boca Raton, 2020)],
  [C. Rudin, Stop explaining black box machine learning models for high stakes decisions and use interpretable models instead. Nat. Mach. Intell. 1(5), 206–215 (2019)],
  [Y. Saidani, F. Dumpert, Quality dimensions and quality guidelines for machine learning in official statistics, in _Foundations and Advances of Machine Learning in Official Statistics_, ed. by F. Dumpert, Chap. 4 (Cham, Berlin, 2025)],
  [Y. Saidani, F. Dumpert, C. Borgs, A. Brand, A. Nickl, A. Rittmann, J. Rohde, C. Salwiczek, N. Storfinger, S. Straub, Qualitätsdimensionen maschinellen Lernens in der amtlichen Statistik. AStA Wirtschafts- und Sozialstatistisches Archiv 17(3), 253–303 (2023)],
  [T. Scantamburlo, J. Baumann, C. Heitz, On prediction-modelers and decision-makers: why fairness requires more than a fair prediction model. AI & Society (2024). https://doi.org/10.1007/s00146-024-01886-3],
  [P.O. Schenk, C. Kern, Connecting algorithmic fairness to quality dimensions in machine learning in official statistics and survey production. AStA Wirtschafts- und Sozialstatistisches Archiv 18(2), 131–184 (2024)],
  [L. Semenova, C. Rudin, R. Parr, On the existence of simpler machine learning models, in _Proceedings of the 2022 ACM Conference on Fairness, Accountability, and Transparency_ (Association for Computing Machinery, New York City, 2022), pp. 1827–1858],
  [J. Simson, F. Pfisterer, C. Kern, One model many scores: using multiverse analysis to prevent fairness hacking and evaluate the influence of model design decisions, in _Proceedings of the 2024 ACM Conference on Fairness, Accountability, and Transparency_ (Association for Computing Machinery, New York City, 2024), pp. 1305–1320],
  [A. To, A.D.R. Smith, D. Showkat, A. Adjagbodjou, C. Harrington, Flourishing in the everyday: moving beyond damage-centered design in HCI for BIPOC communities, in _Proceedings of the 2023 ACM Designing Interactive Systems Conference_ (Association for Computing Machinery, New York City, 2023), pp. 917–933],
  [M. von Zahn, O. Hinz, S. Feuerriegel, Locating disparities in machine learning, in _2023 IEEE International Conference on Big Data_ (IEEE, Piscataway, 2023), pp. 1883–1894],
  [B.T. West, J. Wagner, J. Kim, T.D. Buskirk, The Total Data Quality Framework (2023). https://www.coursera.org/specializations/total-data-quality. Online; Accessed Feb 05 2025],
  [W. Yung, S.-M. Tam, B. Buelens, H. Chipman, F. Dumpert, G. Ascari, F. Rocci, J. Burger, I. Choi, A quality framework for statistical algorithms. Stat. J. IAOS 38(1), 291–308 (2022)],
))
