#import "../template.typ": *
#import "../figures.typ": *

#chap(4, [临床前研究设计的一般原则])

#byline([Wenlong Huang, Nathalie Percie du Sert, Jan Vollert, and Andrew S. C. Rice])

#affil-note(([W. Huang (\*)], [Institute of Medical Sciences, School of Medicine, Medical Sciences and Nutrition, University of], [Aberdeen, Aberdeen, UK], [e-mail: w.huang\@abdn.ac.uk], [N. Percie du Sert], [NC3Rs, London, UK], [J. Vollert · A. S. C. Rice], [Pain Research Group, Faculty of Medicine, Department of Surgery and Cancer, Imperial College], [London, London, UK],))

#chap-outline((([1], [概述]), ([2], [设计体内实验的一般科学方法]), ([2.1], [假设与效应量]), ([2.2], [组、实验单元与样本量]), ([2.3], [测量与结局指标]), ([2.4], [自变量与分析]), ([3], [实验偏倚：定义与减少偏倚的方法]), ([4], [实验偏倚：主要领域与一般原则]), ([5], [现有指南及其使用方法]), ([6], [探索性研究与验证性研究]),))

利用动物开展临床前研究，以考察治疗性药物或

策略的临床前研究，是转化至临床试验之前的重要步骤。然而，已有证据表明，这些研究在设计与实施方面的质量欠佳，

不仅阻碍了临床转化，还造成宝贵研究资源的重大浪费。

显然，实验偏倚与临床前研究中观察到的质量欠佳有关。

在本章中，我们将聚焦于假设检验类型的临床前研究，

阐述与体内实验设计相关的一般概念和原则，

检验临床前研究的类型，并解释以下方面的通用概念与原则：

并讨论导致实验偏倚的主要来源以及如何减轻这些来源的影响。

我们还将探讨验证性研究与探索性研究之间的差异，

并讨论现有的临床前研究指南及其使用方法。

本章结合本手册其他章节中的相关信息，

关于临床前研究的指南及其使用方法。本章连同

可在不限制创造力的前提下增强临床前研究的科学严谨性。

在不限制创造力的前提下增强临床前研究的科学严谨性。

#kw-line[实验偏倚 · 假设生成 · 假设检验 · 体内研究 · 临床前研究]

本章将概述一些与临床前研究设计相关的通用概念。重点在于体内实验的要求，即利用实验动物发现并验证新的临床治疗方法。然而，这些一般原则在很大程度上普遍适用于临床前研究的各个领域。总体要求应当是：只有在回答一个重要问题时才应开展临床前研究，并且通过对现有证据的严格审查能够证明该问题的答案尚不为人知。此外，此类实验的设计、实施、分析和报告必须达到最高水平的严谨性和透明度。对研究成果的评估应更多关注这些因素，而较少关注任何表面上的“新颖性”。

#sec("1", [概述])

总体而言，根据实验的目的和用途，临床前研究可分为两个不同的类别，即“假设生成”（探索性）研究和“假设检验”（验证性）研究（图 1）。假设生成研究通常是基于科学知识、由好奇心和直觉驱动的探索，可能产生关于疾病病理生理学和潜在药物靶点的可检验理论。研究人员自由探索此类创新想法的空间是临床前科学的命脉，不应因实验设计和实施方面的过度限制而受到扼制。然而，为了随后评估以此方式提出的假设的真实性，并确证治疗靶点临床开发的合理性，必须以尽可能高的严谨性和透明度设计、实施、分析和报告旨在在相关动物模型中显示可重复干预效应的假设检验研究。这也将有助于减少研究“浪费”（Ioannidis et al. 2014; Macleod et al. 2014）。手册中的“Resolving the Tension Between Exploration and Confirmation in Preclinical Biomedical Research”一章将详细讨论探索性研究和验证性研究。本章仅关注假设检验研究的一般设计原则。我们将

#figcetz("4.1", [探索性（假说生成）研究与验证性（假说检验）研究的比较。], cetz-figs.c1, width: 86%)

我们将在本章末尾讨论假设生成研究的设计原则问题。我们建议，研究者在设计和开展假设检验性体内研究时，应遵循本章第 4 节所述主要领域的一般原则，并将这些原则纳入一份可注册和发表的研究方案中。采用这些原则的目的是在不限制创造性的前提下增强科学严谨性。需要注意的是，有时在同一项假设检验研究中也可能包含探索性要素；因此，在研究开始之前，需要格外谨慎地应用这些原则以减少实验偏倚。本章不涉及报告问题，有关内容将在本手册的“开展、报告和组织体外研究的最低信息与质量标准”、“体内研究的最低信息”以及“生物医学研究中的质量治理”等章节中详述。

我们建议，开展假设检验性体内研究的研究者应制定清晰的研究方案，其中包含统计分析计划，详细说明在实验开始前将如何设置措施以应对实验偏倚的主要领域。理想情况下，这些方案应当预先注册和/或发表，从而以事先（a priori）的方式记录将用于减少偏倚影响的方法。在开展实验之前对研究方案进行同行评审，当然是一个完善和改进的宝贵机会。即使方案未经同行评审，注册方案也有助于提高严谨性和透明度。一些期刊接受此类方案的投稿，例如 BMJ Open Science，许多期刊还提供注册报告（Registered Reports）格式。此外，还有一些在线资源

可供研究者预先注册其实验方案，例如 preclinical.eu 和 osf.io/registries。

#sec("2", [设计体内实验的一般科学方法])

设计一项体内实验需要对实验计划的多个方面作出若干决策。通常，一项比较性实验可以分解为若干组成部分。

#subsec("2.1", [假设与效应量])

目标通常是检验一个假设。在某些情况下，可能会提出两个假设：原假设和备择假设。备择假设是指假定实验性操作对所测量的反应产生了效应；原假设则是无变化或无效应的假设。在统计检验中，P 值报告的是在原假设为真的情况下，观察到等于或大于实际观测效应的效应的概率；P 值越小，原假设为真的可能性就越低。原假设不能被接受或被证明为真。这也界定了所关注的效应，即为检验假设而将要测量的结局。最小效应量是研究者为使实验能够检出而设计的最小效应，应在方案中予以声明；它被设定为具有生物学相关性的最小差异。随后，效应量被用于样本量计算，以确保实验具备足够的统计功效只检出有意义的效应，而不会产生不具生物学相关性的统计学显著结果。在许多情况下，很难确定具有生物学相关性的最小差异，因为在早期阶段实验中它可能完全未知，或者临床相关性与实验检出阈值之间的可转化性会十分复杂。这个问题没有简单易行的答案，但一般而言，最小效应量的设定应使人们可以假定其对个体而非大规模人群具有有益效应，该差异必须可通过实验检验且合理可实现，并且从长远来看应有可转化为患者获益的依据。

#subsec("2.2", [组、实验单元与样本量])

在比较性实验中，动物被分成若干组，每组接受不同的干预，例如注射药物或溶媒，或实施外科手术。样本量是每组的实验单元数；识别实验单元是实验可靠性的基础，但常常被错误识别（Lazic et al. 2018）。实验单元是

独立于所有其他单位接受干预；必须能够将任意两个实验单位分配到不同的比较组。例如，如果处理是通过注射施予单只小鼠，则实验单位可以是该动物，此时每组实验单位数与每组动物数相同。然而，如果同一笼内的小鼠之间存在任何污染（交叉影响），对一只小鼠的处理可能影响该笼内的其他小鼠，那么更合适的做法是对同一笼内的所有小鼠施予相同处理，并将笼作为实验单位。另一个例子是，如果将处理加入鱼缸中的水，则同一缸中的两条鱼无法接受不同的处理；因此实验单位是鱼缸，样本量即为每组的鱼缸数。确定实验单位后，将其按所需样本量分配到不同的比较组；这通过适当的随机化方法完成，以防止选择偏倚（见第 3 节）。每个比较组将接受不同的干预，其中至少一组为对照组。对照组的目的是使研究者能够考察处理的效应，并将其与其他混杂的实验效应区分开来。因此，至关重要的是，任何对照组都应以与其他比较组完全相同的方式处理。应考虑的对照类型包括阴性对照、溶媒对照、阳性对照、假对照（sham 对照）、比较对照和初始（naïve）对照 (Bate and Clark 2014)。

#subsec("2.3", [测量与结局指标])

测量是为了评估结果而进行的；这些测量被记录为结局指标（也称为因变量）。一项实验中可以记录多项结局指标，例如，如果测量掘洞行为，结局指标可以是掘出的砾石重量；如果从组织学脑切片测量神经元密度，结局指标可以是神经元计数。主要结局指标应在实验规划阶段确定，并在方案中说明；它是重要性最高的结局，将回答主要实验问题。实验中的动物数量取决于检出主要结局指标差异所需的统计功效。假设检验实验还可包括额外的结局指标，即次要结局指标，可用于为后续实验生成假设。如果实验的统计功效不足以检出这些结局指标的最小差异，则不能用次要结局指标得出关于该实验的结论。

就统计分析的目的而言，结局指标分为两大类：连续型和分类。连续型测量有时被称为定量数据，在数值尺度上进行测量。连续型测量既包括真正连续的数据，也包括离散数据。真正连续数据的例子包括体重、体温、血液/脑脊液浓度或至事件发生时间，而离散数据的例子包括窝仔数、正确反应数或临床评分。分类反应在非数值尺度上进行测量；它们

可以是序数型（如严重程度评分、轻/中/重度）、名义型（如行为学反应、迷宫左/中/右臂）或二分类型（如疾病状态、有/无）。连续型反应的测量可能更耗时，但其包含的信息更多。在可能的情况下，最好测量连续型而非分类型反应，因为连续型数据可采用统计功效更高的参数分析进行分析；这能够减少所需的样本量（Bate and Clark 2014）。

#subsec("2.4", [自变量与分析])

分析体内实验数据的方法有很多；制定分析计划的第一步是识别自变量。自变量可分为两大类：研究者为检验假设而专门操纵的感兴趣自变量，例如不同剂量的药物；以及干扰变量，即其他可能影响结局指标、但研究者并不直接关注的变异来源。干扰变量的例子包括实验日期（如果在不同日期使用动物）或基线体重或自主活动。每个实验都存在干扰变量。在方案阶段识别这些变量，并在设计和分析中加以考虑（例如作为区组因素或协变量），可提高实验检测由感兴趣的独立变量所诱导变化的灵敏度。分析计划应在实验开始和采集任何数据之前确定，并且也应纳入方案中。可以对数据开展额外分析，但如果某项分析在数据采集前未预先计划，则应明确报告为事后分析或探索性分析。探索性分析产生假阳性结果的风险更大。

#sec("3", [实验偏倚：定义与减少偏倚的方法])

对于任何计划开展临床前体内研究的研究者而言，理解什么是实验偏倚都很重要。首先，我们需要了解偏倚的定义。偏倚是指实验的设计、实施、分析或报告中的不足，导致所估计的干预效应系统性地偏离“真实值”（Altman et al. 2001; van der Worp et al. 2010），它将显著干扰体内研究并降低其内部有效性。偏倚的来源多种多样，且在许多情况下取决于具体情境。在这篇概述章节中，不可能给出潜在偏倚来源的详尽清单，研究者应系统地识别正在计划的具体实验的所有潜在显著偏倚来源，并将适当的缓解策略纳入方案设计中。已知的主要偏倚类型包括选择偏倚、实施偏倚、检测偏倚和耗损偏倚。表 1 给出了每种偏倚类型的定义，并描述了减少这些偏倚的方法。

#tableblock("4.1", [偏倚定义与减少偏倚的方法（Lazic et al. 2018）], table(columns: (0.1600fr, 0.4800fr, 0.3600fr), stroke: none, align: (left + top,),
  table.hline(stroke: 0.9pt),
      table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[偏倚名称]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[偏倚定义]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[减少偏倚的方法]],
table.hline(stroke: 0.5pt),
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[选择性偏倚]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[指将动物分配至不同处理组时产生的偏倚性分配，可能发生在动物研究开始时，也可能发生在初次手术操作或处理后需要将动物重新分配至不同处理组的阶段。选择性偏倚会导致各处理组之间的基线特征出现系统性差异（Higgins et al. 2011）]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[为避免分配至不同处理组的动物之间出现系统性差异，应采用有效的随机化方法，例如随机化软件，甚至可以采用从帽子中抽号这类简单方法（Baastrup et al. 2010; Huang et al. 2013; Saghaei 2004）。随机化的详细内容见“盲法与随机化”一章。需要注意的是，还必须对将动物分配至处理组的实验人员隐藏分配序列，直至进行分配之时]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[实施偏倚]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[与不同处理组之间所提供照护的系统性差异有关，或与动物暴露于处理之外可能影响其表现的因素有关（Higgins et al. 2011; O’Connor and Sargeant 2014; van der Worp et al. 2010）。实施偏倚源于动物管理方式的差异，例如饲养条件、饮食、每笼动物数量、在动物房中的位置不同，以及为动物提供照护的实验人员对处理分组未设盲]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[可通过改进研究设计来避免实施偏倚，例如对所有动物采用相同的饲养、饮食和位置条件，并确保实验人员对处理分组实施恰当的盲法，使开展实验、收集数据及获取结局指标的实验人员不了解处理分配情况。盲法的详细内容见“盲法与随机化”一章]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[测量偏倚]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[定义为当评估行为学结局指标的实验人员知晓分组处理分配情况时，研究结果出现的系统性扭曲（van der Worp et al. 2010）。在这种情况下，测量结局指标的实验人员可能因无意识的预期而引入结局指标的差异性测量，而非处理本身所致]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[避免检测偏倚的唯一办法是对实验人员（包括分析数据的人员）实施完全盲法，使其不知道哪只（些）动物属于哪个处理组。方案中应规定在哪个阶段揭盲（最好在数据分析完成后才揭盲）。关于盲法的详细内容见“盲法与随机化”一章]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[失访偏倚]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[指各处理组之间偏离方案和失访的发生及处理不均衡（van der Worp et al. 2010）。当动物因处理的不良反应或在观察结局之前按预设的剔除标准而被移出研究时，就可能发生这种偏倚；因此，并非所有动物都能观察到结局，从而导致无意的偏倚（O’Connor and Sargeant 2014）]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[实验人员应报告每个实验组的失访信息，并纳入不会受失访影响的结局。还建议咨询统计学家，采用一些统计方法（如通过插补缺失数据实施意向性治疗分析）尽量减少失访偏倚的影响。只有在极其特殊的情况下才应从分析中剔除“离群值”，并且只能依据预先规定的标准进行。关于统计学的详细内容见“盲法与随机化”一章]],
  table.hline(stroke: 0.9pt),
), note: none)

#tableblock("4.1", [偏倚定义与减少偏倚的方法（Lazic et al. 2018）], table(columns: (0.1600fr, 0.4800fr, 0.3600fr), stroke: none, align: (left + top,),
  table.hline(stroke: 0.9pt),
      table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[偏倚名称]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[偏倚定义]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[减少偏倚的方法]],
table.hline(stroke: 0.5pt),
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[选择性偏倚]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[指将动物分配至不同处理组时产生的偏倚性分配，可能发生在动物研究开始时，也可能发生在初次手术操作或处理后需要将动物重新分配至不同处理组的阶段。选择性偏倚会导致各处理组之间的基线特征出现系统性差异（Higgins et al. 2011）]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[为避免分配至不同处理组的动物之间出现系统性差异，应采用有效的随机化方法，例如随机化软件，甚至可以采用从帽子中抽号这类简单方法（Baastrup et al. 2010; Huang et al. 2013; Saghaei 2004）。随机化的详细内容见“盲法与随机化”一章。需要注意的是，还必须对将动物分配至处理组的实验人员隐藏分配序列，直至进行分配之时]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[实施偏倚]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[与不同处理组之间所提供照护的系统性差异有关，或与动物暴露于处理之外可能影响其表现的因素有关（Higgins et al. 2011; O’Connor and Sargeant 2014; van der Worp et al. 2010）。实施偏倚源于动物管理方式的差异，例如饲养条件、饮食、每笼动物数量、在动物房中的位置不同，以及为动物提供照护的实验人员对处理分组未设盲]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[可通过改进研究设计来避免实施偏倚，例如对所有动物采用相同的饲养、饮食和位置条件，并确保实验人员对处理分组实施恰当的盲法，使开展实验、收集数据及获取结局指标的实验人员不了解处理分配情况。盲法的详细内容见“盲法与随机化”一章]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[测量偏倚]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[定义为当评估行为学结局指标的实验人员知晓分组处理分配情况时，研究结果出现的系统性扭曲（van der Worp et al. 2010）。在这种情况下，测量结局指标的实验人员可能因无意识的预期而引入结局指标的差异性测量，而非处理本身所致]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[避免检测偏倚的唯一办法是对实验人员（包括分析数据的人员）实施完全盲法，使其不知道哪只（些）动物属于哪个处理组。方案中应规定在哪个阶段揭盲（最好在数据分析完成后才揭盲）。关于盲法的详细内容见“盲法与随机化”一章]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[失访偏倚]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[指各处理组之间偏离方案和失访的发生及处理不均衡（van der Worp et al. 2010）。当动物因处理的不良反应或在观察结局之前按预设的剔除标准而被移出研究时，就可能发生这种偏倚；因此，并非所有动物都能观察到结局，从而导致无意的偏倚（O’Connor and Sargeant 2014）]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[实验人员应报告每个实验组的失访信息，并纳入不会受失访影响的结局。还建议咨询统计学家，采用一些统计方法（如通过插补缺失数据实施意向性治疗分析）尽量减少失访偏倚的影响。只有在极其特殊的情况下才应从分析中剔除“离群值”，并且只能依据预先规定的标准进行。关于统计学的详细内容见“盲法与随机化”一章]],
  table.hline(stroke: 0.9pt),
), note: none)

在体内动物实验中开展假设检验的研究人员应当理解，在体内实验的设计、实施、分析和报告中限制实验偏倚影响的重要性。实验偏倚会显著削弱体内动物研究设计、实施与分析的严谨性，从而产生误导性结果并浪费宝贵的资源。在生物医学研究中，许多干预措施的效应相当小，因此小效应很难与实验偏倚区分开来（Ioannidis et al. 2014）。证据（1960–2012 年，来自 PubMed）表明，在超过 20% 和 50% 的生物医学研究中，分别未采取减少偏倚的适当措施（例如结果的盲法评估和随机化），导致效应估计值被夸大，例如在临床前卒中、多发性硬化、帕金森病、骨癌痛和心肌梗死研究领域（Currie et al. 2013; Macleod et al. 2008; Rooke et al. 2011; Sena et al. 2007; van Hout et al.2016; Vesterinen et al. 2010），并由此造成大量研究浪费（Ioannidis et al. 2014; Macleod et al. 2014, 2015）。因此，生物医学研究人员必须努力采用本章所述方法提高研究质量，以减少实验偏倚，从而提高效应与偏倚之比。

然而，值得指出的是，实验偏倚可能显著影响体内动物研究这一观念，往往只是因为人们认为实验偏倚在临床研究中很重要而想当然地假定。因此，这种假定可能是有缺陷的，因为证明随机化、盲法等减少偏倚的方法对动物研究重要性的证据仍很有限，且大多数证据是间接的。此外，还可能存在目前未知的影响临床前研究的偏倚来源。因此，对体内研究的系统综述和荟萃分析显示，未报告减少偏倚方法的论文报告的效应量更大（Vesterinen et al. 2010）。然而，这些研究仅基于所报告的数据，因此研究人员实际所做的与其在论文中所报告的之间可能存在差异（Reichlin et al. 2016）。关于减少偏倚方法确切细节的报告往往很不充分，因此准确评估此类程序的确切方法和严谨性颇具挑战。此外，那些未报告某一种减少偏倚方法（如随机化）的论文，往往也不报告其他减少偏倚方法（如盲法和样本量计算），提示这些方法之间可能存在相互作用。

#sec("4", [实验偏倚：主要领域与一般原则])

在本节中，我们将描述主要领域，即如果未审慎考虑且未在数据采集开始前将缓解策略纳入假设检验实验的设计中，就可能造成实验偏倚的来源。这些领域包括样本量估计、随机化、分配隐藏、盲法、主要和次要结局指标以及纳入/排除标准。这些领域的一般性描述（Macleod et al. 2009; Rice et al. 2008; Rice 2010; van der Worp et al. 2010）见下文表 2。需要注意的是，如第 1 节所述，这些领域是方案中需纳入的关键内容。

#tableblock("4.2", [导致实验偏倚的主要领域的一般描述], table(columns: (0.2200fr, 0.7800fr), stroke: none, align: (left + top,),
  table.hline(stroke: 0.9pt),
      table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[主要领域]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[一般描述]],
table.hline(stroke: 0.5pt),
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[样本量估计]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[样本量是指每组实验单位（如单只动物、一笼动物）的数量。在假设检验实验中，应通过功效计算确定样本量。统计功效不恰当的研究不符合伦理，功效不足和功效过高的研究都会造成动物浪费：前者产生不可靠的结果，后者使用的动物多于所需]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[随机化]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[指减少各比较组之间系统性差异的步骤。未实施随机化会导致选择偏倚]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[分配隐藏]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[指在分配之前对实验者隐藏分组或处理分配（即分配）及其每个实验单元顺序的做法。未能隐藏分配将导致选择偏倚。不应将其与随机化相混淆]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[盲法]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[指使给予处理、照料动物、评估反应和分析数据的实验者不知道试验条件的做法。盲法不当会导致选择偏倚、实施偏倚和检测偏倚]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[主要和次要结局指标]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[主要结局指标指最受关注的结局指标，与对某一给定研究最为重要的干预有效性相关。次要结局指标指与干预有效性相关但重要性低于主要结局指标的结局指标，用于评价额外干预效应。在研究方案中明确说明干预效应非常重要]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[纳入/排除标准]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[指某一给定研究中动物纳入或排除所依据的标准，例如因基线异常，或在设计的实验性损伤后未达到要求的阈值变化]],
  table.hline(stroke: 0.9pt),
), note: none)

#tableblock("4.3", [在体研究假设检验中预防实验偏倚的一般原则], table(columns: (0.2200fr, 0.7800fr), stroke: none, align: (left + top,),
  table.hline(stroke: 0.9pt),
      table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[主要领域]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[一般原则]],
table.hline(stroke: 0.5pt),
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[样本量估算]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[在任何使用预试验数据或文献中相关数据的假设检验研究开展之前，应进行功效计算（期望功效至少为 0.8，α = 0.05）以估算实验组大小。这可使用统计软件完成。详情见“A Reckless Guide to P-Values: Local Evidence, Global Errors”一章]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[随机化]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[有多种方法可用于将动物随机分配至各实验组，例如计算机生成的随机化。应始终考虑使用最稳健、最合适且可用的随机化方法。详情参见“盲法与随机化”一章]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[分配隐藏]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[应采用相应方法在给予干预前隐藏随机分配序列的执行过程（例如编号笼具），使参与将动物分配至各处理组的实验人员无法事先知晓或预测该序列]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[盲法]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[应实施盲法程序，在处理身份被披露之前，须完成所有动物的结局评估并完成主要分析。若由一名实验人员完成整个研究，则应采取任何额外的步骤以保持盲法。详情参见“盲法与随机化”一章]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[主要和次要结局指标]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[实验人员应在任何研究开始前确定对治疗效果至关重要的结局作为主要结局指标。该指标通常也用于样本量估计。主要结局指标一旦研究开始及获知结果后便不可更改。实验人员还应纳入与治疗的其他效应相关的次要结局指标；这些指标可用于提出新的假设]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[纳入/排除标准]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[实验人员应设定确切的标准，以确定哪些动物纳入其研究、哪些动物排除在外。除符合这些标准的情况外，每只动物都应予以计入。这些标准应在研究开始前根据研究性质妥善确定。一旦确定，在研究过程中便不可更改]],
  table.hline(stroke: 0.9pt),
), note: none)

在以下表 3 中概述了在以上各领域中减少实验偏倚的一般原则（Andrews et al. 2016; Knopp et al. 2015）。

#sec("5", [现有指南及其使用方法])

有一些资源可帮助研究者设计严谨的方案并识别偏倚来源。在规划实验方案时，参考实验报告指南和核对清单（如 ARRIVE（NC3Rs 2018a）、NIH 指南（NIH 2018a）以及《自然》的动物研究报告核对清单（Nature 2013））可以提供有益且有用的信息。然而，必须牢记的是，这些指南主要针对报告目的而设计，并非专门用于辅助实验设计。还有一些更全面的规划指南专门针对实验设计的早期阶段。Henderson 等人于 2012 年确定了 26 项动物体内实验指南（Henderson et al. 2013）（此后又发表了一些指南，例如由 NORECEPA（挪威促进 3Rs 发展的国家共识平台）制定的 PREPARE（Smith et al. 2018），以及面向疼痛研究领域的 PPRECISE（Andrews et al. 2016））。其中大多数是针对特定研究领域制定的，但其所包含的理念和原则可推广至各种形式的体内实验。例如，特别值得关注的有：内容非常详尽的 Lambeth 公约（Curtis et al. 2013）（针对心律失常研究制定）、Shineman 等人针对阿尔茨海默病研究提出的建议（2011），以及 Landis 等人提出的一般性呼吁（2012）。

许多此类指南的作者都指出，其清单可能需要根据具体实验进行调整。这指出了固定条目清单的一个普遍缺陷：它几乎无法预见并涵盖任何可能的实验情形，而盲目地逐项打勾不太可能改进实验设计。此类指南更多是发挥教育作用，使研究者在开展实验之前意识到潜在的陷阱和偏倚。

应当举出两个例子，说明以更具适应性和回应性的方式服务于类似目的的做法：其一，NIH 关于严谨性与可重复性的网页（NIH 2018b）提供了深入信息，汇集了这些主题的重要出版物和研讨会最新进展，并设有专门针对严谨性与可重复性的资助计划。其二，利用英国国家 3Rs 中心（NC3Rs）开发的实验设计助手（Experimental Design Assistant, EDA）（NC3Rs 2018b; Percie du Sert et al. 2017）——一个可免费使用的在线平台，引导研究者完成实验规划——将使研究者有机会根据自身需要精准采用指南及严谨性原则。研究者将其实验设置创建为流程图，分为三个领域：实验（关于假设与目的、所用动物、动物品系等的一般性问题）、实践步骤（实验实施、评估等）和分析阶段（如结局指标、统计方法、数据处理）。与固定核对清单不同，EDA 使用逻辑算法检查实验者在工具中呈现的具体设计。随后，用户会看到 EDA 识别出的缺陷，并可据此调整其设计。这一过程可以经历多轮，从而形成一个动态反馈回路，既能教育研究者，又能提供比静态清单更细致的帮助。

然而，这一过程虽然有效，但可能耗费时间，而 EDA 的以下步骤会主动引导研究者应对以下关键而复杂的问题：

实验，具体做法是提出适合该实验的统计分析方法，并随后进行样本量计算。电子数据采集（EDA）系统随后还可以生成随机化序列，或编制一份计划实验的报告，例如该报告可作为实验方案预注册的一部分。

#sec("6", [探索性研究与验证性研究])

有必要认识到，临床前研究通常有两类，即探索性研究和验证性研究。图 1 显示，探索性研究主要旨在提出关于疾病病理生理学的理论（产生假设），而验证性研究则力求在相关动物模型中把探索性发现重现为明确定义的干预效应（检验假设）。下一章将详细讨论探索性研究和验证性研究。两类研究都宜采用相似的严谨标准；这可以通过遵循表 2 所概述的主要领域的通用原则，并将这些原则纳入可注册和发表的方案来实现。需要注意的是，探索性研究和验证性研究可以紧密相连：有时同一项研究中可能同时包含探索性成分和验证性成分。例如，用新构建的基因敲除小鼠模型来考察敲除对某一特定表型的影响（假设检验——验证性），但同时也可能描述多种其他表型特征（产生假设——探索性）。因此，在研究开始之前，需要在应用这些原则以减少实验偏倚方面格外谨慎。还值得注意的是，在探索性研究中，有些原则可能并非强制或必需使用，例如样本量估计和盲法，尽管它们在验证性研究中至关重要。

然而，有必要认识到假设验证研究与假设产生研究之间是如何相互关联的：验证性研究可以转变为探索性研究（例如，如果研究结果与假设相反，这可能引出可在单独实验中检验的新假设），但在任何情况下，都不应通过让假设去迁就你的结果，即迁就你的 P 值，而把探索性发现作为假设验证研究的结果来传播（这通常被称为 HARKing，即结果已知后再提假设，或 p-hacking，即从大量 P 值中筛选出一个小于 0.05 的值）。

总之，本章提供了对于临床前体内实验的设计与实施具有重要意义的一般概念和原则，包括实验偏倚以及如何减少这些偏倚，从而在使用动物的假设产生研究中达到最高水平的严谨性。本章应与本手册中的其他相关章节结合使用，例如“盲法与随机化”“体外研究实施、报告与组织的最低信息与质量标准”“体内研究的最低信息”“P 值漫谈指南：局部证据与全局误差”以及“生物医学研究中的质量治理”等章节。

#sec-plain([参考文献])

#refs-list(([Altman DG, Schulz KF, Moher D, Egger M, Davidoff F, Elbourne D, Gotzsche PC, Lang T, Consort G (2001) The revised CONSORT statement for reporting randomized trials: explanation and elaboration. Ann Intern Med 134:663–694], [Andrews NA, Latremoliere A, Basbaum AI, Mogil JS, Porreca F, Rice AS, Woolf CJ, Currie GL, Dworkin RH, Eisenach JC, Evans S, Gewandter JS, Gover TD, Handwerker H, Huang W, Iyengar S, Jensen MP, Kennedy JD, Lee N, Levine J, Lidster K, Machin I, McDermott MP, McMahon SB, Price TJ, Ross SE, Scherrer G, Seal RP, Sena ES, Silva E, Stone L, Svensson CI, Turk DC, Whiteside G (2016) Ensuring transparency and minimization of methodologic bias in preclinical pain research: PPRECISE considerations. Pain 157:901–909. https://doi.org/10.1097/j.pain.0000000000000458], [Baastrup C, Maersk-Moller CC, Nyengaard JR, Jensen TS, Finnerup NB (2010) Spinal-, brainstemand cerebrally mediated responses at- and below-level of a spinal cord contusion in rats: evaluation of pain-like behavior. Pain 151:670–679. https://doi.org/10.1016/j.pain.2010.08.024], [Bate ST, Clark RA (2014) The design and statistical analysis of animal experiments. Cambridge University Press, Cambridge], [Currie GL, Delaney A, Bennett MI, Dickenson AH, Egan KJ, Vesterinen HM, Sena ES, Macleod MR, Colvin LA, Fallon MT (2013) Animal models of bone cancer pain: systematic review and meta-analyses. Pain 154:917–926. https://doi.org/10.1016/j.pain.2013.02.033], [Curtis MJ, Hancox JC, Farkas A, Wainwright CL, Stables CL, Saint DA, Clements-Jewery H, Lambiase PD, Billman GE, Janse MJ, Pugsley MK, Ng GA, Roden DM, Camm AJ, Walker MJ (2013) The Lambeth Conventions (II): guidelines for the study of animal and human ventricular and supraventricular arrhythmias. Pharmacol Ther 139:213–248. https://doi.org/10.1016/j. pharmthera.2013.04.008], [Henderson VC, Kimmelman J, Fergusson D, Grimshaw JM, Hackam DG (2013) Threats to validity in the design and conduct of preclinical efficacy studies: a systematic review of guidelines for in vivo animal experiments. PLoS Med 10:e1001489. https://doi.org/10.1371/journal.pmed.1001489], [Higgins J, Altman DG, Sterne J (2011) Assessing risk of bias in included studies. In: Higgins J, Green S (eds) Cochrane handbook for systematic reviews of interventions. Wiley, Hoboken], [Huang W, Calvo M, Karu K, Olausen HR, Bathgate G, Okuse K, Bennett DL, Rice AS (2013) A clinically relevant rodent model of the HIV antiretroviral drug stavudine induced painful peripheral neuropathy. Pain 154:560–575. https://doi.org/10.1016/j.pain.2012.12.023], [Ioannidis JP, Greenland S, Hlatky MA, Khoury MJ, Macleod MR, Moher D, Schulz KF, Tibshirani R (2014) Increasing value and reducing waste in research design, conduct, and analysis. Lancet 383:166–175. https://doi.org/10.1016/S0140-6736(13)62227-8], [Knopp KL, Stenfors C, Baastrup C, Bannon AW, Calvo M, Caspani O, Currie G, Finnerup NB, Huang W, Kennedy JD, Lefevre I, Machin I, Macleod M, Rees H, Rice ASC, Rutten K, Segerdahl M, Serra J, Wodarski R, Berge OG, Treedef RD (2015) Experimental design and reporting standards for improving the internal validity of pre-clinical studies in the field of pain: consensus of the IMI-Europain Consortium. Scand J Pain 7:58–70. https://doi.org/10.1016/j. sjpain.2015.01.006], [Landis SC, Amara SG, Asadullah K, Austin CP, Blumenstein R, Bradley EW, Crystal RG, Darnell RB, Ferrante RJ, Fillit H, Finkelstein R, Fisher M, Gendelman HE, Golub RM, Goudreau JL, Gross RA, Gubitz AK, Hesterlee SE, Howells DW, Huguenard J, Kelner K, Koroshetz W, Krainc D, Lazic SE, Levine MS, Macleod MR, McCall JM, Moxley RT 3rd, Narasimhan K, Noble LJ, Perrin S, Porter JD, Steward O, Unger E, Utz U, Silberberg SD (2012) A call for transparent reporting to optimize the predictive value of preclinical research. Nature 490:187–191. https://doi.org/10.1038/nature11556], [Lazic SE, Clarke-Williams CJ, Munafo MR (2018) What exactly is ‘N’ in cell culture and animal experiments? PLoS Biol 16:e2005282. https://doi.org/10.1371/journal.pbio.2005282], [Macleod MR, van der Worp HB, Sena ES, Howells DW, Dirnagl U, Donnan GA (2008) Evidence for the efficacy of NXY-059 in experimental focal cerebral ischaemia is confounded by study quality. Stroke 39:2824–2829. https://doi.org/10.1161/STROKEAHA.108.515957], [Macleod MR, Fisher M, O’Collins V, Sena ES, Dirnagl U, Bath PM, Buchan A, van der Worp HB, Traystman R, Minematsu K, Donnan GA, Howells DW (2009) Good laboratory practice: preventing introduction of bias at the bench. Stroke 40:e50–e52. https://doi.org/10.1161/STROKEAHA.108.525386], [Macleod MR, Michie S, Roberts I, Dirnagl U, Chalmers I, Ioannidis JP, Al-Shahi Salman R, Chan AW, Glasziou P (2014) Biomedical research: increasing value, reducing waste. Lancet 383:101–104. https://doi.org/10.1016/S0140-6736(13)62329-6], [Macleod MR, Lawson McLean A, Kyriakopoulou A, Serghiou S, de Wilde A, Sherratt N, Hirst T, Hemblade R, Bahor Z, Nunes-Fonseca C, Potluru A, Thomson A, Baginskaite J, Egan K, Vesterinen H, Currie GL, Churilov L, Howells DW, Sena ES (2015) Risk of bias in reports of in vivo research: a focus for improvement. PLoS Biol 13:e1002273. https://doi.org/10.1371/journal.pbio.1002273], [Nature (2013) Enhancing reproducibility. Nat Methods 10(5):367. https://www.nature.com/articles/nmeth.2471], [NC3Rs (2018a) ARRIVE guidelines. https://www.nc3rs.org.uk/arrive-guidelines. Accessed 20 Dec 2018], [NC3Rs (2018b) The experimental design assistant. https://eda.nc3rs.org.uk. Accessed 20 Dec 2018], [NIH (2018a) Principles and guidelines for reporting preclinical research. https://www.nih. gov/research-training/rigor-reproducibility/principles-guidelines-reporting-preclinical-research. Accessed 20 Dec 2018], [NIH (2018b) Rigor and reproducibility. https://www.nih.gov/research-training/rigor-reproducibil ity. Accessed 20 Dec 2018], [O’Connor AM, Sargeant JM (2014) Critical appraisal of studies using laboratory animal models. ILAR J 55:405–417. https://doi.org/10.1093/ilar/ilu038], [Percie du Sert N, Bamsey I, Bate ST, Berdoy M, Clark RA, Cuthill I, Fry D, Karp NA, Macleod M, Moon L, Stanford SC, Lings B (2017) The experimental design assistant. PLoS Biol 15: e2003779. https://doi.org/10.1371/journal.pbio.2003779], [Reichlin TS, Vogt L, Wurbel H (2016) The researchers’ view of scientific rigor-survey on the conduct and reporting of in vivo research. PLoS One 11:e0165999. https://doi.org/10.1371/journal.pone.0165999], [Rice ASC (2010) Predicting analgesic efficacy from animal models of peripheral neuropathy and nerve injury: a critical view from the clinic. In: Mogil JS (ed) Pain 2010 – an updated review: refresher course syllabus. IASP Press, Seattle, pp 1–12], [Rice AS, Cimino-Brown D, Eisenach JC, Kontinen VK, Lacroix-Fralish ML, Machin I, Preclinical Pain C, Mogil JS, Stohr T (2008) Animal models and the prediction of efficacy in clinical trials of analgesic drugs: a critical appraisal and call for uniform reporting standards. Pain 139:243–247. https://doi.org/10.1016/j.pain.2008.08.017], [Rooke ED, Vesterinen HM, Sena ES, Egan KJ, Macleod MR (2011) Dopamine agonists in animal models of Parkinson’s disease: a systematic review and meta-analysis. Parkinsonism Relat Disord 17:313–320. https://doi.org/10.1016/j.parkreldis.2011.02.010], [Saghaei M (2004) Random allocation software for parallel group randomized trials. BMC Med Res Methodol 4:26. https://doi.org/10.1186/1471-2288-4-26], [Sena E, van der Worp HB, Howells D, Macleod M (2007) How can we improve the pre-clinical development of drugs for stroke? Trends Neurosci 30:433–439. https://doi.org/10.1016/j.tins.2007.06.009], [Shineman DW, Basi GS, Bizon JL, Colton CA, Greenberg BD, Hollister BA, Lincecum J, Leblanc GG, Lee LB, Luo F, Morgan D, Morse I, Refolo LM, Riddell DR, Scearce-Levie K, Sweeney P, Yrjanheikki J, Fillit HM (2011) Accelerating drug discovery for Alzheimer’s disease: best practices for preclinical animal studies. Alzheimers Res Ther 3:28. https://doi.org/10.1186/alzrt90], [Smith AJ, Clutton RE, Lilley E, Hansen KEA, Brattelid T (2018) PREPARE: guidelines for planning animal research and testing. Lab Anim 52:135–141. https://doi.org/10.1177/0023677217724823], [van der Worp HB, Howells DW, Sena ES, Porritt MJ, Rewell S, O’Collins V, Macleod MR (2010) Can animal models of disease reliably inform human studies? PLoS Med 7:e1000245. https://doi.org/10.1371/journal.pmed.1000245], [van Hout GP, Jansen of Lorkeers SJ, Wever KE, Sena ES, Kouwenberg LH, van Solinge WW, Macleod MR, Doevendans PA, Pasterkamp G, Chamuleau SA, Hoefer IE (2016) Translational failure of anti-inflammatory compounds for myocardial infarction: a meta-analysis of large animal models. Cardiovasc Res 109:240–248. https://doi.org/10.1093/cvr/cvv239], [Vesterinen HM, Sena ES, ffrench-Constant C, Williams A, Chandran S, Macleod MR (2010) Improving the translational hit of experimental treatments in multiple sclerosis. Mult Scler 16:1044–1055. https://doi.org/10.1177/1352458510379612],))

#oa-note()
