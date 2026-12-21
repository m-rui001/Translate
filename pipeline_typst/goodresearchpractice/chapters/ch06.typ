#import "../template.typ": *
#import "../figures.typ": *

#chap(6, [盲法与随机化])

#byline([Anton Bespalov, Karsten Wicke, and Vincent Castagné])

#affil-note(([A. Bespalov (\*)], [Partnership for Assessment and Accreditation of Scientific Practice, Heidelberg, Germany], [Pavlov Medical University, St. Petersburg, Russia], [e-mail: anton.bespalov\@paasp.net], [K. Wicke], [AbbVie, Ludwigshafen, Germany], [V. Castagné], [Porsolt, Le Genest-Saint-Isle, France],))

#chap-outline((([1], [随机化与盲法：需要加以区分]), ([2], [随机化]), ([2.1], [随机化的类型]), ([2.1.1], [简单随机化]), ([2.1.2], [区组随机化]), ([2.1.3], [分层随机化]), ([2.1.4], [受试者内研究设计的情形]), ([2.2], [实施随机化的工具]), ([2.3], [随机化：例外与特殊情况]), ([3], [盲法]), ([3.1], [适宜用途的盲法]), ([3.1.1], [假定盲法]), ([3.1.2], [部分盲法]), ([3.1.3], [完全盲法]), ([3.2], [盲法的实施]), ([4], [总结性建议]),))

大多数（即使不是全部）关于良好研究

实践的指南、建议及其他文本都强调盲法和随机化的重要性。然而，

关于何时以及如何应用盲法和随机化，具体的指导却非常有限。

本章旨在阐明这两个术语的含义，讨论

它们的所指、为何要采用它们，以及如何实施随机化与盲法。

我们将盲法和随机化的使用讨论为

应对现有和潜在偏倚风险的手段，而非在所有情况下、不计代价都必须遵循的强制性

在任何情况下、不惜任何代价都必须遵循的实践。我们认为

一般而言，如果 (a) 这是一项对决策有重大影响、且无法

（出于伦理或资源方面的原因）轻易重复的验证性研究，和/或 (b) 没有其他

措施可用于防范现有和潜在的偏倚风险，则实验

应当采用盲法并进行随机化。

#kw-line[良好研究实践 · 研究严谨性 · 偏倚风险 “当我使用一个词时，”矮胖子以相当轻蔑的语气说道，“它的意思就是我选择让它所表达的意思——不多也不少。”Lewis Carroll（1871）《爱丽丝镜中奇遇记》]

#sec("1", [随机化与盲法：需要加以区分])

在科学的各个领域中，如果潜在的偏倚来源未被适当控制，实验结果就可能被有意或无意地扭曲。已有一系列公认的偏倚风险，如选择偏倚、实施偏倚、检测偏倚、失访偏倚等（Hooijmans et al. 2014）。某些偏倚来源可以通过随机化和盲法等研究严谨性措施得到有效控制。

现有的指南和建议高度重视对可能使科学实验结果产生偏倚的各种因素进行充分控制（见“良好研究实践指南与倡议”一章）。在内部真实性标准中，随机化和盲法是两种公认的减少偏倚的手段，在规划研究时需要考虑，并在科学出版物中披露研究结果时予以报告。

例如，Nature 系列期刊的编辑政策要求生命科学领域的作者在提交待审稿件时一并提交一份检查清单。该清单列有一系列条目，其中包括关于随机化和盲法的问题。更具体地说，就随机化而言，清单要求提供以下信息：“如果采用了某种随机化方法来确定样本/动物如何分配至各实验组并接受处理，请加以描述。”NPQIP 协作组近期的分析表明，在受分析的出版物中，仅有 11.2% 披露了采用何种随机化方法来确定样本或动物如何分配至各实验组（Macleod, The NPQIP Collaborative Group 2017）。与此同时，提及随机化的研究比例则高得多——为 64.2%。这些数字是否表明，那些极有望在声名卓著的科学期刊上发表论文的作者忽视了上述要求？更可能的情况是，对于许多科学家（作者、编辑、审稿人）而言，“受试对象被随机分配至 N 个处理条件之一”这样的陈述就被认为足以描述随机化程序了。

#tableblock("6.1", [属于伪随机化的分配表示例], table(columns: (0.2500fr, 0.2500fr, 0.2500fr, 0.2500fr), stroke: none, align: (left + top,),
  table.hline(stroke: 0.9pt),
      table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[A 组]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[B 组]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[C 组]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[D 组]],
table.hline(stroke: 0.5pt),
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[小鼠 1]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[小鼠 2]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[小鼠 3]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[小鼠 4]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[小鼠 5]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[小鼠 6]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[小鼠 7]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[小鼠 8]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[小鼠 9]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[小鼠 10]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[小鼠 11]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[小鼠 12]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[小鼠 13]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[小鼠 14]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[小鼠 15]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[小鼠 16]],
  table.hline(stroke: 0.9pt),
), note: none)

对于生命科学领域，尤其是药物发现领域，关于偏倚来源、其影响及防护措施的讨论在很大程度上沿用了临床研究的范例（见“借鉴循证医学原则以优化非临床研究实践”一章）。然而，临床研究通常由比基础和应用临床前研究规模更大的研究团队来开展。在临床研究团队中，有受过实验设计培训的专业人员（包括统计学家），他们能够实施随机化和盲法等减少偏倚的措施。相比之下，临床前实验往往由缺乏培训、或无法获取相关信息及专门资源的科学家来设计、实施、分析和报告，而这些信息和资源对于正确实施减少偏倚的措施是必需的。

因此，研究人员所设计和应用的流程可能反映的是他们自己对随机化和盲法含义的理解。这些流程可能正确，也可能不正确。例如，一位科学家怀着将 4 种不同处理条件（A、B、C 和 D）随机分配给一组 16 只小鼠的良好意图，可能会按如下方式设计实验（表 1）。

上述示例是进行“随机化”时一种相当常见的做法，简便而省事。另一种常见做法是，在动物运抵后，将其从供应商的运输箱中随意取出，放入两个（或更多）笼中，这些笼子随后即构成对照组和实验组。然而，这两种将受试对象分配到实验处理条件的方法都违背了随机性原则（见下文），因此不应作为随机化来报告。

同样，在实验工作中使用盲法时，仅陈述“实验人员对处理条件设盲”通常是不够的。对于随机化和盲法，都必须详细说明具体实施了什么以及如何实施。

本章的目的是通过讨论这两个术语的含义、采用它们的原因以及如何实施随机化和盲法，来厘清这两个术语之间的区别。我们讨论盲法和随机化的使用是作为防范现存和潜在偏倚风险的手段，而不是在任何情况下都不计代价必须遵循的强制性做法。

#sec("2", [随机化])

随机化可以有多种用途，需要分别加以认识，因为当考虑研究设计以及不推荐使用随机化的条件时，其中一项或多项用途可能变得至关重要。

第一，随机化使得可以运用概率论来表达机遇作为结果差异来源的可能性。换言之，随机化使生物学和药理学研究中常用的统计检验得以应用。例如，中心极限定理指出，如果样本量足够大，任何独立随机变量的均值的抽样分布将是正态或接近正态的。中心极限定理假设数据是随机抽样的，并且样本值彼此独立（即一个事件的发生对下一个事件没有影响）。通常，如果我们知道受试者或项目是随机选取的，就可以假定独立性假设得到了满足。如果研究结果要接受依赖于此类假设的常规统计分析，那么充分的随机化方法就成为必需。

第二，随机化有助于防止因受试者基线或混杂特征不同而导致的潜在选择偏倚影响。换言之，随机化有望将任何未受控因素的系统性效应转化为随机的实验噪声。随机样本是不带偏倚选出的样本：因此，样本的特征不应以任何系统性或一致的方式与其所抽取的总体存在差异。但随机抽样并不保证某个特定样本会恰好代表总体。有些随机样本比其他随机样本更能代表总体。然而，随机抽样确实确保了在受试者数量足够大时，样本会更能代表总体。

有些受试者特征可以较容易地加以评估和控制（例如采用分层随机化，见下文）。但确实存在一些未知的特征，对于这些特征，随机化是控制其潜在混杂影响的唯一方法。然而应当注意，当样本量较小时，随机化的作用可能有限。#footnote[https://stats.stackexchange.com/questions/74350/is-randomization-reliable-with-small-samples.] 这一点需要

牢记，因为大多数非临床研究都是采用小样本量进行的。因此，在设计非临床研究时，应当投入额外的精力分析可能的混杂因素或特征，以便判断实验组和对照组在实验开始之前是否相似。

第三，随机化与其他减少偏倚风险的手段相互作用。最重要的是，随机化与盲法结合使用以隐藏分配序列。如果没有充分的随机化程序，引入和维持盲法的努力可能并不总能完全成功。

#subsec("2.1", [随机化的类型])

有多种随机化方法可应用于复杂程度各异的研究设计。用于实施这些方法的工具从随机数表到专业软件不等。

将表格编号到专用软件。无论使用何种工具，对所应用的随机化方案的报告还应回答以下两个问题：

#glist([随机化安排是否基于某种可写下的算法或原则，且任何人在之后的时间点依据该描述重新执行都能得到相同的分组构成？如果是，我们很可能面对的是“伪随机化”（例如参见下文关于所谓拉丁方设计的评述）。], [随机化安排是否排除了属于该实验的任何受试者或组别？如果是，则应意识到排除某些组别或受试者（如阳性对照组）所带来的风险（参见“失控？实验研究中与对照组相关的基线变异管理”一章）。])

对上述任一问题回答“是”并不自动意味着有不当或错误之处。事实上，科学家可能会基于自身经验以及对特定实验情境的需要，作出充分合理的决定。但无论如何，对上述一个或两个问题回答“是”，都要求完整而透明地描述研究设计及受试者分配安排。

#subsubsec("2.1.1", [简单随机化])

用于组间研究设计的常见随机化策略之一称为简单（或无限制）随机化。简单随机抽样定义为从总体中抽取受试者的过程，且仅需满足以下两条标准：

#glist([每名受试者被分配到任一实验组的概率相等。], [一名受试者被分配到某组不影响任何其他受试者被分配到同一组。])

在简单随机化中，使用单一的随机数值序列来指导受试者分组。简单随机化易于实施，任何人无需专业统计人员协助即可完成。然而，对于样本量较小的研究，简单随机化可能存在问题。在下例中，须将 16 名受试者分配到 4 种处理条件下。使用 Microsoft Excel 的函数 RANDBETWEEN(0.5;4.5)，生成了 16 个 1 至 4 之间的随机整数。显然，该方法导致各组受试者数量不等（例如，仅有一名受试者被分配到第 2 组）。无论使用机器生成的随机数还是简单抛硬币，这一问题都可能出现。

#tableblock("6.2", [随机分配列表示例：受试对象 ID 与组 ID], table(columns: (0.1300fr, 0.0544fr, 0.0544fr, 0.0544fr, 0.0544fr, 0.0544fr, 0.0544fr, 0.0544fr, 0.0544fr, 0.0544fr, 0.0544fr, 0.0544fr, 0.0544fr, 0.0544fr, 0.0544fr, 0.0544fr, 0.0544fr), stroke: none, align: (left + top,),
  table.hline(stroke: 0.9pt),
table.hline(stroke: 0.5pt),
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[受试对象 ID]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[1]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[2]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[3]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[4]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[5]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[6]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[7]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[8]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[9]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[10]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[11]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[12]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[13]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[14]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[15]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[16]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[组 ID]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[4]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[1]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[1]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[3]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[3]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[1]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[4]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[4]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[3]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[4]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[3]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[3]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[4]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[2]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[3]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[1]],
  table.hline(stroke: 0.9pt),
), note: none)


另一种做法是：生成一份所有待给药处理的清单（下表的首行），并用 Microsoft Excel 的 RAND() 函数生成一列随机数（数量等于研究中的受试者总数）；该函数返回大于或等于 0 且小于 1 的随机实数，且不需要参数：


#tableblock("6.3", [所有处理及其生成的随机数列表], table(columns: (0.1300fr, 0.0544fr, 0.0544fr, 0.0544fr, 0.0544fr, 0.0544fr, 0.0544fr, 0.0544fr, 0.0544fr, 0.0544fr, 0.0544fr, 0.0544fr, 0.0544fr, 0.0544fr, 0.0544fr, 0.0544fr, 0.0544fr), stroke: none, align: (left + top,),
  table.hline(stroke: 0.9pt),
table.hline(stroke: 0.5pt),
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[处理]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[1]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[1]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[1]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[1]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[2]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[2]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[2]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[2]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[3]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[3]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[3]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[3]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[4]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[4]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[4]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[4]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[随机数]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.76]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.59]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.51]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.90]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.64]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.10]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.50]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.48]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.22]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.37]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.05]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.09]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.73]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.83]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.50]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.43]],
  table.hline(stroke: 0.9pt),
), note: none)


下一步是根据随机数行中的数值，对处理行进行排序（按升序或降序），再加上一行受试者编号：


#tableblock("6.4", [按随机数排序后的分配列表], table(columns: (0.1300fr, 0.0544fr, 0.0544fr, 0.0544fr, 0.0544fr, 0.0544fr, 0.0544fr, 0.0544fr, 0.0544fr, 0.0544fr, 0.0544fr, 0.0544fr, 0.0544fr, 0.0544fr, 0.0544fr, 0.0544fr, 0.0544fr), stroke: none, align: (left + top,),
  table.hline(stroke: 0.9pt),
table.hline(stroke: 0.5pt),
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[受试者 ID]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[1]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[2]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[3]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[4]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[5]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[6]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[7]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[8]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[9]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[10]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[11]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[12]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[13]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[14]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[15]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[16]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[处理]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[3]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[3]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[2]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[3]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[3]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[4]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[2]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[2]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[4]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[1]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[1]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[2]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[4]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[1]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[4]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[1]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[随机数]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.05]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.09]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.10]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.22]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.37]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.43]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.48]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.50]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.50]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.51]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.59]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.64]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.73]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.76]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.83]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.90]],
  table.hline(stroke: 0.9pt),
), note: none)

四种处理条件中每种均分配了数量相等的受试者（各四名），且分配是随机的。当各组样本量不相等时（例如，研究中使用数量不同的基因修饰动物和野生型动物时），也可使用该方法。

然而，对于某些类型的实验，这种随机化进度表仍可能存在问题。例如，如果受试者在一天内逐个接受测试，那么前几名受试者可能在上午接受测试，而后几名受试者则在下午接受测试。在上述示例中，前八名受试者均未被分配到第 1 组，而后一半受试者中则没有任何来自第 3 组的受试者。为避免此类问题，可应用区组随机化。

#subsubsec("2.1.2", [区组随机化])

在上述情形下——即实验进行期间一个或多个外部因素发生变化或可能发生变化时——使用区组划分来补充随机化。区组通过预先确定的组别分配实现平衡，从而使各组的受试者数量在任何时候都保持相近。一个实验的所有区组大小相等，且每个区组都代表实验中正在研究的所有自变量。

区组随机化的第一步是确定区组大小。最小区组大小是将所有自变量的水平数相乘所得的数值。例如，一项实验可能比较溶媒和三个剂量水平的药物在雄性和雌性大鼠中的效应。此种情况下，最小区组大小为每区组八只大鼠（即 4 个药物剂量水平 × 2 种性别）。所有受试者可

划分为 N 个大小为 XY 的区组，其中 X 为组别或处理条件的数量（即上述示例中为 8），Y 为每个区组中每种处理条件的受试者数量。换言之，每个区组中每种处理条件可包含一名或多名受试者，因此实际区组大小是最小区组大小的整数倍（即上述示例中为 8、16、24 等）。

第二步是在确定区组大小后，确定区组内所有可能的分配组合。例如，如果研究评估药物（A 组）或其溶媒（B 组）的效应，则最小区组大小等于 2。因此，一个区组内仅存在两种可能的处理分配：(1) AB 和 (2) BA。如果区组大小等于 4，则可能的处理分配数量更多：(1) AABB、(2) BBAA、(3) ABAB、(4) BABA、(5) ABBA 和 (6) BAAB。

第三步是对具有不同处理分配的这些区组进行随机化：

#tableblock("6.5", [随机区组及其随机数], table(columns: (0.2200fr, 0.1300fr, 0.1300fr, 0.1300fr, 0.1300fr, 0.1300fr, 0.1300fr), stroke: none, align: (left + top,),
  table.hline(stroke: 0.9pt),
table.hline(stroke: 0.5pt),
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.0pt)[区组编号]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.0pt)[4]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.0pt)[3]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.0pt)[1]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.0pt)[6]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.0pt)[5]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.0pt)[2]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.0pt)[随机数]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.0pt)[0.015]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.0pt)[0.379]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.0pt)[0.392]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.0pt)[0.444]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.0pt)[0.720]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.0pt)[0.901]],
  table.hline(stroke: 0.9pt),
), note: none)

最后，随机区组可用于确定受试者分配到各组的情况。在上例中，共有 6 个区组，每个区组包含 4 种处理条件，但这并不意味着实验必须包含 24 名受试者。这一随机区组序列可应用于受试者总数小于或大于 24 的实验。此外，受试者总数也不必是 4（区组大小）的倍数，如下例中受试者总数为 15：

#tableblock("6.6", [将随机区组序列应用于一项含 15 名受试者的实验], table(columns: (0.1800fr, 0.0512fr, 0.0512fr, 0.0512fr, 0.0512fr, 0.0512fr, 0.0512fr, 0.0512fr, 0.0512fr, 0.0512fr, 0.0512fr, 0.0512fr, 0.0512fr, 0.0512fr, 0.0512fr, 0.0512fr, 0.0512fr), stroke: none, align: (left + top,),
  table.hline(stroke: 0.9pt),
table.hline(stroke: 0.5pt),
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[区组编号]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[4]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[4]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[4]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[4]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[3]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[3]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[3]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[3]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[1]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[1]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[1]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[1]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[6]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[6]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[6]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[6]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[随机数]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.015]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.015]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.015]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.015]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.379]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.379]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.379]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.379]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.392]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.392]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.392]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.392]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.444]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.444]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.444]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[0.444]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[受试者 ID]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[1]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[2]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[3]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[4]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[5]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[6]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[7]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[8]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[9]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[10]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[11]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[12]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[13]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[14]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[15]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[–]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[处理]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[B]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[A]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[B]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[A]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[A]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[B]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[A]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[B]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[A]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[A]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[B]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[B]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[B]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[A]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[A]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 7.6pt)[–]],
  table.hline(stroke: 0.9pt),
), note: none)

通常建议对区组大小实施盲法，以避免任何潜在的选择偏倚。鉴于临床前研究通常样本量较小，这一建议至少对于验证性实验已成为强制要求（见“化解临床前生物医学研究中探索与验证之间的张力”一章）。

#subsubsec("2.1.3", [分层随机化])

当主要目标是使受试者在各处理组之间的分配达到平衡，而这些处理组由实验中拟研究的独立变量所定义时，简单随机化和区组随机化非常适用。在样本量足够大的情况下，简单随机化和区组随机化也可能在受试者未知特征方面使各处理组达到平衡。然而，在许多实验中，受试者的一些基线特征确实会被测量，并且可能对因变量（测量变量）产生影响（例如，受试者的

体重）。此类特征的潜在影响可通过规定纳入/排除标准、将其作为协变量纳入统计分析，以及（或）通过应用分层随机化方案来加以最小化。

是否存在需要控制的此类具有潜在影响的协变量，以及处理它们的最佳方式是什么，始终由研究者来决定。存有疑问时，经验法则是避免任何风险，应用分层随机化，并声明打算进行一项将分离出协变量潜在贡献的统计分析。

必须认识到，在许多情况下，在研究构思和设计时，关于此类协变量的信息可能尚不可获得。因此，决定将协变量纳入考虑往往会影响实施随机化的时机。此类协变量的一个常见例子是体重。研究在订购或繁育动物之前就已完成规划并估算样本量，但体重要到动物准备就绪时才能得知。另一个例子是接种的肿瘤的大小，这些肿瘤在受试者开始接受实验性处理之前会以不同速率生长一段预先规定的时间。

在临床前研究的大多数情况下，进行分层随机化的一种有效方法是多次运行简单（或区组）随机化（例如 100 次），并在每次迭代中计算各组的协变量均值（例如前文示例中 A 组与 B 组的体重）。随后，选择使协变量组间差异最小的随机化方案用于实验。运行大量迭代并不意味着需要保存过多的数据量。事实上，许多支持随机化的工具都允许保存随机数生成器的种子，之后可用该种子值重新生成随机化方案。

分层随机化虽然是一种相对简单且大有裨益的技术，但仍有一些局限性需要予以承认。首先，分层随机化可以扩展到两个或更多分层变量。然而，鉴于临床前研究的样本量通常较小，如果需要控制的协变量很多，实施起来可能会变得复杂。其次，分层随机化只有在所有受试者都在分组之前确定的情况下才可行。这在临床前研究中通常不是问题，但在某些情况下，大样本研究会分成若干小批次、按顺序纳入研究。此时，可能需要采用更为复杂的方法，如协变量适应性随机化，类似于临床研究中的做法（Kalish and Begg 1985）。该方法在将受试者分配到治疗组时，会考虑具体的协变量以及已被分配到各治疗组的受试者的分配情况。对于这类高级随机化方法，我们有意识地不再提供更多示例或指导，因为此类方法最好在与生物统计学家协商后由其开发和应用。

#tableblock("6.7", [拉丁方设计作为伪随机化的常见示例 \\\#1 A B C D], table(columns: (0.2400fr, 0.1900fr, 0.1900fr, 0.1900fr, 0.1900fr), stroke: none, align: (left + top,),
  table.hline(stroke: 0.9pt),
      table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[]], table.cell(colspan: 4, fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[连续测试（或研究阶段）]],
      table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[受试者]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[1]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[2]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[3]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[4]],
table.hline(stroke: 0.5pt),
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[\\\#1]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[A]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[B]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[C]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[D]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[\\\#2]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[B]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[C]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[D]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[A]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[\\\#3]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[C]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[D]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[A]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[B]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[\\\#4]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[D]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[A]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[B]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[C]],
  table.hline(stroke: 0.9pt),
), note: none)

#subsubsec("2.1.4", [受试者内研究设计的情形])

上述关于随机化方案的讨论针对的是称为受试者间的研究设计。如果研究设计为受试者内设计，则需要采用不同的方法。在此类研究中（又称交叉设计），受试者可能按序列接受不同处理，以研究各处理所产生的效应之间的差异。应当牢记，这种按序列进行试验的方式始终存在这样一种风险：第一次试验可能影响后续试验。如果有理由预期存在这种相互干扰，则应避免采用受试者内设计。

在交叉设计的最简单情形中，仅有两种处理，且仅有两种可能的处理给药序列（例如 A-B 和 B-A）。在非临床研究中，尤其是药理学研究中，有强烈的倾向至少纳入受试药物的三个剂量及其溶媒。拉丁方设计常用于将受试者分配至各处理条件。拉丁方是一种非常简单的技术，但其应用方式常常不能实现真正的随机化（表 2）。

在这个例子中，每名受试者在连续四个研究阶段中接受四种处理，并且在任一给定研究阶段内，每种处理出现的比例相同。如果参与研究的受试者超过四名，则将上述安排重复复制所需次数，以覆盖所有研究受试者。

尽管这种做法表面上很方便（无需任何工具即可生成此类安排），但由此得到的分配安排是可预测的，而且更糟糕的是，在一阶残留效应方面并不平衡（例如，除第一个试验阶段外，D 总是出现在 C 之后）。因此，此类拉丁方设计并不是随机化实施得当的范例。

一种解决方案是创建一套完整的正交拉丁方。例如，当处理数为 3 时，共有 6 种（即 3!）可能的序列——ABC、ACB、BAC、BCA、CAB 和 CBA。如果样本量是 6 的倍数，则会应用全部 6 种序列。由于非临床研究通常样本量较小，当处理数较多时（例如 4，此时已有 24 种，即 4! 种可能序列），这种方法就成问题了。

Williams 设计是拉丁方的一种特殊情况，其中每种处理紧接在其他每种处理之后出现的次数相同（表 3）。

Williams 设计保留了拉丁方的全部优点，但它是平衡的（关于 Williams 方及其生成算法的详细讨论，参见 Jones and Kenward 2003）。共有六个 Williams 方

#tableblock("6.8", [Williams 设计示例], table(columns: (0.2400fr, 0.1900fr, 0.1900fr, 0.1900fr, 0.1900fr), stroke: none, align: (left + top,),
  table.hline(stroke: 0.9pt),
      table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[]], table.cell(colspan: 4, fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[连续测试（或研究阶段）]],
      table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[受试者]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[1]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[2]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[3]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[4]],
table.hline(stroke: 0.5pt),
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[\\\#1]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[A]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[B]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[C]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[D]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[\\\#2]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[B]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[D]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[A]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[C]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[\\\#3]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[C]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[A]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[D]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[B]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[\\\#4]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[D]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[C]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[B]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[A]],
  table.hline(stroke: 0.9pt),
), note: none)

可用于四种处理的情形。因此，如果受试者超过四名，就要应用不止一个 Williams 方（例如，8 名受试者使用两个方）。

构建 Williams 方本身还不是随机化。在基于受试者内设计的研究中，受试者并不像在受试者间设计中那样被随机分配至处理。对于受试者内设计，随机化的是处理序列。换言之，在构建并选取 Williams 方之后，再将其中的各个序列随机分配给受试者。

#subsec("2.2", [实施随机化的工具])

简单随机化最常用、最基本的方法是掷硬币。例如，对于两个处理组（对照与处理），硬币的某一面（即正面为对照，反面为处理）决定每名受试者的分配。其他类似方法包括使用一副洗过的牌（例如，偶数为对照，奇数为处理）、掷骰子（例如，小于等于 3 为对照，大于 3 为处理），或者把写有号码的纸片折叠、混合，然后逐一抽取。统计学书籍中的随机数字表、在线随机数生成器（random.org 或 randomizer.org），或计算机生成的随机数（例如使用 Microsoft Excel），也可用于受试者的简单随机化。如上所述，简单随机化可能导致设计不平衡，因此应当注意分配到各处理组的受试者数量。但更先进的随机化技术可能需要专门的工具，并且只要有可能，就应由专业的生物统计学家提供支持。

随机化工具通常包含在研究设计软件中，对于体内研究而言，最值得注意的例子是 NC3Rs 的实验设计助手（Experimental Design Assistant，www.eda.nc3rs.org.uk）。这一免费在线资源允许在研究设计完成（即变量已定义、样本量已估计等）后生成并共享带有随机化分配报告的电子表格。整合了研究设计支持功能的电子实验记录本也可能提供类似功能（见“电子实验记录本与实验设计助手”一章）。

研究中常用的许多数据分析软件包当然也支持随机化。在某些情况下，甚至有免费工具可以在线进行某些类型的随机化（例如 www.graphpad.com/quickcalcs/randMenu/ 上的 QuickCalcs）。

若希望在设计和执行不同类型随机化方面获得几乎不受限的自由度，R 社区生成的资源将大有裨益（见 https://paasp.net/resource-center/r-scripts/）。R 不仅免费并有庞大的专家社区支持，还允许保存用于获得随机化分配表的脚本（连同种子数），从而使整个过程不仅可重复、可验证，而且具有最大程度的透明度。

#subsec("2.3", [随机化：例外与特殊情况])

随机化本身并不是、也绝不应被视为目的。其目的是尽量降低可能影响研究设计、实施和分析的偏倚风险，并使其他研究方法（例如某些统计检验）得以应用。随机化只是实现这一目标的工具。

如果不是由数据分析的需求或实施盲法的意图所决定，在某些情况下，伪随机化（如第 1 和第 2 表所述的分配表）可能就足够了。例如，由合格动物供应商交付的动物来自大批次，其繁育方案本身就有助于降低基线特征出现系统性差异的风险。这与临床研究不同，临床研究中的人群通常比研究中常用的动物群体异质性强得多。

如果动物并非来自主要供应商、为内部繁育、并非标准动物（即转基因动物），或者在开始处理前接受了某种干预，则随机化成为必需。干预的例子包括手术、给予可产生长期效应的试剂物质、移植或感染。在这些情况下，动物当然应在干预后进行随机化。

在规划研究时，还应考虑受试对象间交叉污染的风险，如果接受不同处理的动物饲养在同一笼内，这种污染可能影响研究结果。在这种情况下，最佳方法是将在动物护理与使用角度可接受的每笼受试动物数量降至最低，并相应调整随机化分配表（即使同一笼内的所有动物接受相同处理）。

在某些情况下，随机化变得不切实际，或者会带来其他超过其益处的重大风险。此时，必须认清采用随机化的原因（例如，能够应用某些统计检验、防止选择偏倚以及支持盲法）。例如，对于使用多孔板的体外研究，随机化通常在技术上是可行的，但必须认识到在向 96 孔板或 384 孔板手工加样过程中引入误差的风险。在有适当对照并采用仪器读取实验读出的情况下，此类情形中偏倚的风险可能并不足以大到值得去承担人为差错的风险。

另一个常见例子见于这样的研究：在仅涉及一个受试对象的单次实验过程中，递增给予药物剂量或浓度。在心血管安全性研究中，动物首先接受溶媒输注（例如持续 30 min），随后接受两到三种浓度的

受试药物，同时在采血过程中评估血流动力学。由于此类研究的目的是建立浓度-效应关系，研究者别无选择，只能接受缺乏随机化这一事实。唯一的替代方案要么是放弃受试者内设计，要么是将研究持续多日，以便在测试日之间有足够的时间将药物洗脱。毋庸置疑，对于基线特征是使样本量保持较低水平的关键因素的研究而言，这两种选择都并不完美。在此例中，进行规范随机化研究的愿望与伦理考量发生了冲突。

类似的设计常用于电生理实验（体外或离体），其中测试系统需要长时间（有时数小时）平衡并建立基线，以便随后给予受试药物（按递增浓度）。由于洗脱难以控制，此类研究同样不遵循测试不同药物剂量的随机化排序。

诸如电生理学之类的低通量研究通常持续多日，每天都会加入少量受试对象或数据点。尽管在某些情况下可以接受研究未做随机化，但必须强调，应当有其他措施来控制潜在的偏倚来源。一种常见但通常不可接受的做法是：每当加入一个新数据点时就分析结果，以判断某个神奇的 P 值是否跌破 0.05、实验是否可以停止。例如，最近一篇文献中写道：“对于光遗传学激活实验、细胞类型特异性消融实验以及体内记录（光极记录和钙成像），我们不断增加动物数量，直至达到统计学显著性以支持我们的结论。”此类做法应通过清晰的实验计划和研究终点的界定来加以避免。

上述例子仅用于说明可能存在无需进行随机化的特殊情况。这通常是一个不易作出的决定，日后为其辩护则更难。因此，始终应建议寻求专业意见（即与生物统计学家或专长于风险评估和研究设计问题的同事交流）。毋庸置疑，这种意见应当在研究开展之前获取。

在理想情况下，一旦应用随机化将受试对象分配至各处理条件，随机化应在整个研究实施和分析过程中得以保持，以分别控制潜在的实施偏倚和结局检测偏倚。换言之，先将受试对象分配至例如 A 组和 B 组，然后先对 A 组完成全部实验操作、再对 B 组进行实验操作，这种做法是不恰当的。

#sec("3", [盲法])

在临床研究中，盲法和随机化被公认为避免偏倚最重要的设计技术（ICH Harmonised Tripartite Guideline 1998；另见“Learning from Principles of Evidence-Based Medicine to Optimize

Nonclinical Research Practices”一章）。在临床前领域，有多种评估偏倚风险的工具，其中最常纳入的标准是随机化和盲法（在分析的 30 种工具中分别占 83% 和 77%，Krauth et al. 2013）。

尽管随机化和盲法往往被一并讨论且目标高度重叠，但人们对这两项研究严谨性措施的态度却截然不同。随机化比盲法更易被接受的原因显而易见——随机化基本上可以零成本实施，而盲法至少需要投入一定的资源，因而可能对研究单位表面上展现的能力（以完成的研究数量衡量，而不论质量）产生负面影响。

由于成本和资源在研究伦理实施的讨论中并非可被接受的理由，我们常常会启动一种称为“合理化”的防御机制，以看似理性或合乎逻辑的方式为为何不应采用盲法进行辩护和解释，从而回避真正的解释。反对使用盲法的论点可分为两类。

一类包含一系列本质上属于心理障碍的因素，这些因素可以有效加以解决。例如，有人可能认为其研究领域或某种特定研究方法天生对任何偏倚风险具有免疫力。或者，有人可能认为其科学卓越性以及监督实验室活动的能力使盲法变得不必要。有一个很好的例子可以说明信念没有立足之地，人们应当依赖实证证据。几十年来，与男性音乐家相比，女性在大型交响乐团中的代表性一直不足，尽管她们享有同等的高质量教育机会。这一状况在 20 世纪 70 年代中期开始改变，当时引入了盲式试奏，女性乐团成员的比例随之上升（Goldin and Rouse 2000）。在临床前研究中，也有盲法（或缺乏盲法）产生影响的例子。具体而言，有研究揭示，在未进行随机化或盲法的实验中报告了显著更高的效应量（Macleod et al. 2008）。

另一个潜在障碍与实验室内部的“信任”有关。需要向一线科研人员解释盲法的目的，并且在理想情况下，让他们积极参与盲法及其他研究严谨性措施的制定与实施。通过适当的解释和参与，盲法就不会被视为 PI 或实验室负责人传达缺乏信任的不友好之举。

反对使用盲法的第二组论据实际上由一些合理的问题组成，这些问题在设计实验时需要加以解决。如上文随机化一节所述，是否采用盲法的决定应当由具体实验的需求来证明其合理性，并与现有及潜在的风险进行恰当权衡。

#subsec("3.1", [适宜用途的盲法])

无需解释，在临床前研究中，并不存在临床意义上所说的双盲研究。然而，与临床研究类似，临床前实验中的盲法有助于防范两类潜在的偏倚来源：与研究实施人员（包括给予处理）设盲相关的偏倚（实施偏倚），以及与结局评估人员设盲相关的偏倚（检测偏倚）。

对特定研究环境或具体实验中的偏倚风险进行分析，可以决定应采用何种类型的盲法，以及盲法是否是应对这些风险的适当措施。

盲法有三种类型或水平，每一种都有其用途：假定盲法、部分盲法和完全盲法。无论采用哪种盲法，实验者都将受试对象分配到各组，用盲码替换组名，将编码信息保存在安全的地方，并且在某一预先设定的时间点之前（例如在数据收集完毕之前，或在研究完成并分析之前）不接触这些信息。

#subsubsec("3.1.1", [假定盲法])

在假定盲法中，实验者始终可以获取分组或处理编码，但在研究结束之前不知道分组与处理之间的对应关系。在部分盲法或完全盲法中，实验者在某一预先设定的时间点之前无法获取编码信息。

假定盲法的主要优点在于，实验可以由一人完成，由其规划、实施并分析研究。如果实验属于常规性工作——例如药物发现中的先导化合物优化研究，或采用成熟标准化方法开展的有偿服务研究——偏倚风险可能相对较低。

如果给予处理与记录/评估结局之间存在足够的时间间隔，假定盲法的效率会得到提升。此外，若有意使获取盲码更加困难（例如将盲码保存在研究设计辅助工具中，或保存在一台办公电脑的文件里，而该电脑距离记录结局的实验室不太近），通常也会有所帮助。

如果引入得当，假定盲法可以防范某些不良做法，例如对单个观察值或数据点进行重新测量、剔除和重新分类（Shun-Shin 和 Francis 2013 所称的三个“邪恶的 R”）。在样本量较小的临床前研究中，此类做法尤其会产生有害后果。在某些情况下，即使仅对单个受试对象重新测量，也可能使结果朝分组信息所暗示的方向偏移。应当强调，盲法未必是防止重新测量的手段（重新测量往往是需要或不可避免的），而是有助于避免与之相关的风险。

#subsubsec("3.1.2", [部分盲法])

在多种情况下，盲法（无权获取盲码）并非在整个实验中实施，而仅在实验的某个部分实施，例如：

#glist([给予实验处理（如注射受试药物）时不设盲，但在数据收集和分析时实施适当盲法], [实施实验时不设盲，但在分析时实施适当盲法])

例如，在行为药理学中，有些实验是在给予受试药物后对受试对象的行为进行视频记录。此类情况下，盲法应用于视频记录的分析，而不应用于药物给予阶段。不言而喻，盲法分析通常必须由未参与药物给予阶段的人员来执行。

是否采用部分盲法的决定基于：(a) 对实验的非设盲部分中偏倚风险得到恰当控制的信心，和/或 (b) 对在整个实验过程中维持盲法相关风险的合理评估。作为此类决策过程的一个示例，可以设想一项研究：实验由经过充分培训的人员在一家小型实验室（两三人）中实施，这些人员并无压力去得出某种特定模式的结果，数据收集是自动化的，且每一步都保持了数据完整性。在多种风险降低措施的支持下，即使未完全设盲，这样的实验也可能产生稳健可靠的数据。

重要的是，尽管部分盲法能够充分限制某些形式的偏倚风险，但对实施偏倚（performance bias）可能效果较差。

#subsubsec("3.1.3", [完全盲法])

对于重要的决策支持性研究（包括验证性研究，见“Resolving the Tension Between Exploration and Confirmation in Preclinical Biomedical Research”一章），通常更宜实施完全盲法，而不是去解释为何未设盲并论证所有风险均已得到恰当控制。

对于因某些原因难以重复的实验，尤其建议遵循完全盲法。例如，这些可能是持续相当长时间（如数月）的研究，或使用独特资源的研究，或因伦理原因可能无法重复的研究。此类情况下，实施完全盲法更为合理，可避免使结果因缺乏研究严谨性而受到质疑。

顾名思义，完全盲法要求从实验开始直至结束全程实现分配隐藏。这一要求可能意味着大量的资源成本。在理想情况下，每项研究应至少有三名独立人员提供支持，分别负责：

#glist([（解）编码、随机化], [实施实验，如受试对象的处置和受试药物的给予（结果记录与评估）], [（结果记录与评估）、最终分析])

将实验实施与最终分析分开的主要原因是防止潜在的非预期盲态破坏（见下文）。如果不存在以下风险：

若无法揭盲，或无法安排三个独立人员来支持实验的盲法，则可考虑由一人负责从实验实施到最终分析的全部步骤。换言之，该研究将由两名独立人员支持，分别负责：

#subsec("3.2", [盲法的实施])

#glist([（解）编码、随机化], [实验的实施，例如受试对象的处理与受试药物的给药、结果的记录与评估，以及最终分析])

盲法的成功与充分的随机化有关。但这并不意味着二者必须始终按以下顺序进行：先随机化，后设盲。事实上，顺序可以颠倒。例如，可以研究妊娠期间接受实验性和对照处理的雌性大鼠所产下的子代。由于不同母鼠的窝仔数可能差异很大，因此可在幼鼠出生后再进行随机化，而这并不需要破坏分配隐藏。

盲法程序必须经过仔细斟酌。下文列出了若干因素，它们可能使一个初衷良好的设想沦为资源浪费。

第一，盲法应尽可能覆盖整个实验设置——即所有组别和受试对象。有一种不可接受的做法是将阳性对照组排除在盲法之外，其理由往往无非是意图引入检测偏倚，以降低开展无效实验（即阳性对照失败的实验）的风险。

在某些情况下，阳性对照无法采用与其他组相同的给药途径或相同的预处理时间进行给药。通常，这种情况需要另设一个阴性（溶媒）对照组，其处理方式与阳性对照组相同。因此，该研究仅实现了部分盲法，因为实验者能够识别出用于“验证”研究所需的组别（阴性对照组和阳性对照组），但对这两个组各自接受的确切处理性质仍保持盲态。为了更好地控制揭盲风险，可以采用“双模拟”方法，即所有动物通过相同途径、在相同预处理时间接受相同次数的给药。

第二，实验可能会在无意中被揭盲。例如，药物可能具有特定的、易于观察的理化特征，或者药物处理可能改变受试对象的外观或产生明显的不良反应。也许更为常见的是，由于药液或混悬液的外观随浓度不同而存在差异所导致的揭盲。在这类情况下，能做的并不多，但至关重要的是做好相应记录，并在研究报告或发表文章时予以说明。有趣的是，揭盲常被援引为反对使用盲法的论据（Fitzpatrick et al. 2018）；然而，这一论据揭示了另一个问题——部分盲法

方案往往被作为一种规范化的应对措施加以采用，而并未进行任何适当的偏倚风险评估。

第三，盲法编码应保存在安全的地方，避免编码丢失的任何风险。对于体内实验而言，这是一项伦理要求，因为如果研究在结束时无法揭盲，整个研究就会被浪费。

第四，盲法会显著增加出错的风险。一种应当有备无患的特殊情形是，紧急情况下无法获取盲法代码。可能出现这样的情况：开展研究的科学家生病，治疗日程或结局评估方案无从获得，或者药物治疗引起了令人担忧的不良反应，而主治兽医或饲养人员需要在负责该研究的科学家缺席时作出决定。如果已知不良反应出现在一个可预期该反应的治疗组中，通常有助于作出正确决定。此类情形应当预先考虑到，并向直接或间接参与实验的任何人员提供适当的指导。恰当的研究设计应指定一名可获取盲法代码的备份人员，并纳入终点的明确定义。

若干实用建议有助于降低人为失误的风险。例如，如果为每个治疗组指定一种专属颜色，研究的实施便可大为便利。随后，这种颜色编码将应用于装有受试药物的西林瓶、用于给药的注射器以及受试对象（例如，用绿色标记的注射器从绿色标记的西林瓶中抽取溶液，给予绿色标记笼中的动物或尾部带有绿色标记的动物）。在遵循这种做法时，不应忘记将颜色代码随机分配至各治疗条件。否则，例如黄色总是用于溶媒对照，绿色用于最低剂量，依此类推。

总之，完全盲法无法实施并不总是因为缺乏资源。此外，与上文所述的随机化类似，在某些明确的例外情形中，盲法的应用因实验本身的性质而变得困难。

#sec("4", [总结性建议])

大多数（即便不是全部）关于良好研究实践的指南、建议和其他文献都强调盲法和随机化的重要性（见“良好研究实践的指南与倡议”和“临床前研究设计的一般原则”两章）。然而，关于何时以及如何应用盲法和随机化的具体指导却非常有限。本章旨在填补这一空白。

一般而言，如果满足以下条件，实验应当采用盲法并进行随机化：

#glist([这是一项验证性研究（见“化解临床前生物医学研究中探索与验证之间的张力”一章），且对决策具有])

重大影响，并且无法轻易重复（出于伦理

或资源方面的原因）。

#glist([无法采取其他措施来防范现有和潜在的偏倚风险。])

影响实验研究结果的偏倚有多种来源，而这些来源对每个研究单元而言都是独特且特定的。通常没有人比在该研究单元工作的科学家更了解这些风险，是否、何时以及如何实施盲法和随机化始终由科学家来决定。不过，有几项建议有助于以最有效的方式作出决策并付诸行动：

#glist([对你的研究环境开展风险评估；如果你不知道如何进行，请寻求专业支持或建议。], [让团队成员参与制定和实施盲法/随机化方案，并就这些方案的实施情况征求团队成员的反馈（并视需要修订方案）。], [不仅培训如何进行盲法和随机化，还要预先解答与这些措施背后的理由相关的任何疑问（即，实验采用盲法并非因为怀疑存在不当行为或缺乏信任）。], [在专门的方案中尽可能详细地描述盲法和随机化程序（包括上文讨论的应急计划和事故报告）。], [在报告盲法和随机化时（例如在发表论文中）确保最大程度的透明度。决定采用盲法和随机化时，要尽可能清楚地说明细节（表 4）。决定不采用时，也要坦诚说明作出该决定的理由。在开展多实验室合作项目或将研究外包给其他实验室时，透明度也至关重要。为避免任何误解，合作方应在实验前明确各自期望、就研究设计达成一致，并在研究报告中对所有重要细节进行沟通。])

盲法和随机化应始终是引入和维持研究严谨性这一更广泛努力的一部分。正如随机化能提高盲法不被遗漏的可能性（van der Worp et al. 2010）一样，规范记录等其他良好研究实践对于使盲法和随机化切实有效也大有助益。

总之，盲法和随机化可能会带来一些额外的工作量和成本，但在任何情况下，决定是否采用这些研究严谨性技术时，都不应基于那些不愿离开舒适区的人所作的一般性陈述和论调。相反，该决定应基于适用的风险评估以及对潜在实施负担的仔细审查。在许多情况下，这会让人们欣慰地发现，事情并没有想象中那么糟。

#tableblock("6.9", [盲法与随机化程序的最低报告信息], table(columns: (0.1600fr, 0.4400fr, 0.4000fr), stroke: none, align: (left + top,),
  table.hline(stroke: 0.9pt),
      table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[程序]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[技术报告/实验记录本记录]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[科学出版物]],
table.hline(stroke: 0.5pt),
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[随机化]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[随机化类型 · 区组大小（如适用） · 分层变量（如适用） · 用于随机化的工具 · 所遵循方案的引用 · 对方案的偏离（如有）]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[随机化类型 · 用于随机化的工具 · 分层变量（如适用）]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[盲法]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[盲法类型 · 揭盲记录（如适用） · 所遵循方案的引用 · 对方案的偏离（如有） · 提供盲法的同事]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[盲法类型 · 说明盲法完整性是否得到维持 · 说明盲法是否由共同作者之一提供]],
  table.hline(stroke: 0.9pt),
), note: none)

致谢 作者感谢 Thomas Steckler 博士（Janssen）、Kim Wever 博士（Radboud University）和 Jan Vollert 博士（Imperial College London）阅读本手稿的早期版本并提出意见和建议。

#sec-plain([参考文献])

#refs-list(([Carroll L (1871) Through the looking-glass, and what Alice found there. ICU Publishing], [Fitzpatrick BG, Koustova E, Wang Y (2018) Getting personal with the “reproducibility crisis”: interviews in the animal research community. Lab Anim 47:175–177], [Goldin C, Rouse C (2000) Orchestrating impartiality: the impact of “blind” auditions on female musicians. Am Econ Rev 90:715–741], [Hooijmans CR, Rovers MM, de Vries RB, Leenaars M, Ritskes-Hoitinga M, Langendam MW (2014) SYRCLE’s risk of bias tool for animal studies. BMC Med Res Methodol 14:43], [ICH Harmonised Tripartite Guideline (1998) Statistical principles for clinical trials (E9). CPMP/ICH/363/96, March 1998], [Jones B, Kenward MG (2003) Design and analysis of cross-over designs, 2nd edn. Chapman and Hall, London], [Kalish LA, Begg GB (1985) Treatment allocation methods in clinical trials a review. Stat Med 4:129–144], [Krauth D, Woodruff TJ, Bero L (2013) Instruments for assessing risk of bias and other methodological criteria of published animal studies: a systematic review. Environ Health Perspect 121:985–992], [Macleod MR, The NPQIP Collaborative Group (2017) Findings of a retrospective, controlled cohort study of the impact of a change in Nature journals’ editorial policy for life sciences research on the completeness of reporting study design and execution. bioRxiv:187245. https://doi.org/10.1101/187245], [Macleod MR, van der Worp HB, Sena ES, Howells DW, Dirnagl U, Donnan GA (2008) Evidence for the efficacy of NXY-059 in experimental focal cerebral ischaemia is confounded by study quality. Stroke 39:2824–2829], [Shun-Shin MJ, Francis DP (2013) Why even more clinical research studies may be false: effect of asymmetrical handling of clinically unexpected values. PLoS One 8(6):e65323], [van der Worp HB, Howells DW, Sena ES, Porritt MJ, Rewell S, O’Collins V, Macleod MR (2010) Can animal models of disease reliably inform human studies? PLoS Med 7(3):e1000245],))

#oa-note()
