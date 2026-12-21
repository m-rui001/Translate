#import "../template.typ": *
#import "../figures.typ": *

#chap(2, [良好研究实践的指南与倡议])

#byline([Patricia Kabitzke, Kristin M. Cheng, and Bruce Altevogt])

#affil-note(([P. Kabitzke (\*)], [Cohen Veterans Bioscience, Cambridge, MA, USA], [The Stanley Center for Psychiatric Research, Broad Institute of MIT & Harvard, Cambridge, MA,], [USA], [e-mail: pkabitzk\@broadinstitute.org], [K. M. Cheng], [Pfizer Inc., New York, NY, USA], [e-mail: Kristin.Cheng\@Pfizer.com], [B. Altevogt], [Pfizer Inc., Silver Spring, MD, USA], [e-mail: Bruce.Altevogt\@Pfizer.com],))

#chap-outline((([1], [引言]), ([2], [旨在提高临床前数据可重复性与稳健性的指南和资源]), ([2.1], [资助机构/拨款机构/政策制定者]), ([2.2], [出版商/期刊集团]), ([2.3], [总体主题概述]), ([3], [差距与展望]),))

本章考察现有的数据可重复性与稳健性举措，这些举措来自

具有代表性的一组大型资助机构、拨款机构、政策制定者、

期刊和出版商，目的是了解各项建议与要求之间的重叠领域和

潜在空白。事实上，利益相关方为识别和解决不可重复性问题所做的积极努力，

已经促成了大量

指南的制定，但彼此之间很少协调一致。

这很可能给科学界带来困惑，并可能成为

加强质量标准的障碍，而不是被用作能够切实实施的资源。

此外，资助机构和出版商往往将指南表述为

建议而非要求，以便

兼顾科学自由、创造力和创新。然而，若

缺乏强制执行，这可能导致实施不均衡。本章结尾

通过分析提出对未来指南和政策的建议，以

提升可重复性，并在今后的工作中统一到一致的策略上。

#kw-line[数据质量 · 良好研究实践 · 指南 · 临床前 · 可重复性]

#sec("1", [引言])

许多医疗保健创新的基础是临床前生物医学研究，这一阶段的研究先于人体试验，用以评估可行性与安全性，并依赖已发表发现的可重复性，将研究结果转化为治疗应用。

然而，研究人员在尝试使用或验证临床前研究生成的数据时面临诸多挑战。针对药物研发相关研究的独立重复尝试已发现，已发表数据与验证研究之间存在不一致。例如，2011 年 Bayer HealthCare 无法验证 67 项研究中的 43 项结果（Prinz et al. 2011），而 Amgen 报告其无法验证 53 篇声称肿瘤学领域新药发现的奠基性论文中的 47 篇（Begley and Ellis 2012）。

研究人员将这种无法验证研究结果的情况归因于稳健性与可重复性问题。尽管各研究团体在定义上存在细微差异，可重复性是指在相似条件下重复时获得相似结果，而研究的稳健性则确保即使试验条件或试剂存在轻微变化，实验仍能获得相似结果（CURE Consortium 2017）。

若干关键因素可解释可重复性与稳健性的缺乏，例如实验设计基本要素报告不完整，包括盲法、随机化、重复、样本量计算以及性别差异的影响。报告不充分可能是由于研究人员在突出和呈现技术细节方面训练不足、报告要求不充分，或出版物/期刊施加的篇幅限制。这导致无法重复或进一步使用研究结果，因为缺乏必要的信息。

可供反驳先前发表工作的机会和平台有限，也是一个促发因素。仅有数量有限的平台允许研究人员发表科学论文，指出先前发表工作的任何不足之处，或强调在研究

过程中发现的任一组成部分的负面影响。此类数据与研究中的任何阳性数据/发现同样必要且富有信息价值，而此类数据的可获得性有限可能导致不可重复性。

获取未发表数据的困难也是一个促发因素。阴性数据或验证数据很少受到高影响力期刊的青睐，而与已发表结果相关的未发表“暗数据”（例如健康记录或未产生显著结果的任务表现）可能包含关键细节，有助于重复该研究的结果或在其结果基础上进一步开展研究。

过去十年间，研究人员、期刊、资助方和行业领袖等利益相关方一直积极致力于识别并采取措施解决临床前研究结果的可重复性与稳健性问题。这些努力包括维持并在某些情况下加强科学质量标准（包括审查和制定指导研究的政策）、提高对试剂与数据共享的要求，以及发布新的发表指南。

科学界利益相关方已经采取的一项重要举措是支持指南的制定与实施。然而，某一类利益相关方的影响力范围是有限的。例如，期刊通常发布与方法和数据报告相关的指南，而资助机构发布的指南则主要涉及研究设计，并且越来越多地涉及数据管理与数据可用性。此外，利益相关方在努力应对“可重复性危机”时所表现出的热情催生了数量繁多的指南。这导致领域内呈现出杂乱无章的景象：存在重叠却缺乏协调统一，有助于提高可重复性的建议或要求存在空白，而且指南更新缓慢，难以满足极具前景且快速发展的计算方法的需求。更糟糕的是，满足各项要求所带来的负担感增加，以及应遵循哪些指南缺乏明确性，降低了依从性，因为这可能使研究人员、出版商和资助机构感到困惑和不堪重负。本章的目标是汇编并综述现有指南的现状，以了解其重叠之处，对可能仍然缺失的内容进行差距分析，并就指南的未来提出建议，以增强临床前研究的可重复性。

#sec("2", [旨在提高临床前数据可重复性与稳健性的指南和资源])

#subsec("2.1", [资助机构/拨款机构/政策制定者])

许多资助机构和政策制定者已经认识到不可重复性问题，正在制定新的指南和倡议，以支持产生稳健且可重复的数据。本节重点介绍主要国际资助机构直接针对临床前研究中这一问题所制定的指南、政策和资源，并非旨在对所有可用的指南、政策和资源进行详尽综述。相反，所综述的组织

代表了众多在资助规模和可见度方面名列前茅的资助组织和出版商中的一部分。此外还包括一个专门关注临床前数据稳健性、可重复性、可转化性和报告透明度的网络，其成员涵盖学术界、产业界和出版界。当指南文件同样适用于临床前研究时，也纳入了与临床研究相关的要求。所调查的资助机构、拨款机构和政策制定者包括：

#subsec("2.2", [出版商/期刊集团])

#glist([美国国立卫生研究院 (NIH) (Collins and Tabak 2014; LI-COR 2018; Krester et al. 2017; NIH 2015, 2018a, b)], [英国医学研究委员会 (MRC) (Medical Research Council 2012a, b, 2016a, b, 2019a, b, c)], [世界卫生组织 (WHO) (World Health Organization 2006, 2010a, b, 2019)], [威康信托基金会 (Wellcome Trust) (Wellcome Trust 2015, 2016a, b, 2018a, b, 2019a, b; The Academy of Medical Sciences 2015, 2016a, b; Universities UK 2012)], [加拿大卫生研究院 (CIHR) (Canadian Institutes of Health Research 2017a, b)], [德国研究联合会 (DFG)/德国科学基金会 (Deutsche Forschungsgemeinschaft 2015, 2017a, b)], [欧盟委员会 (EC) (European Commission 2018a, b; Orion Open Science 2019)], [法国国家健康与医学研究院 (INSERM) (French Institute of Health and Medical Research 2017; Brizzi and Dupre 2017)], [美国国防部（DoD）（Department of Defense 2017a, b; National Institutes of Health Center for Information Technology 2019）], [英国癌症研究中心（CRUK）（Cancer Research UK 2018a, b, c）], [澳大利亚国家健康与医学研究理事会（NHMRC）（National Health and Medical Research Council 2018a, b, 2019; Boon and Leves 2015）], [开放科学中心（COS）（Open Science Foundation 2019a, b, c, d; Aalbersberg 2017）], [霍华德·休斯医学研究所（HHMI）（ASAPbio 2018）], [比尔及梅琳达·盖茨基金会（Gates Open Research 2019a, b, c, d, e）], [创新药物倡议（IMI）（Innovative Medicines Initiative 2017, 2018; Community Research and Development Information Service 2017; European Commission 2017）], [临床前数据论坛网络（European College of Neuropsychopharmacology 2019a, b, c, d）])

期刊出版商与期刊集团一直在修订作者须知以及发表政策和指南，重点强调对研究设计、重复、统计分析、试剂标识和验证的详细报告。此类修订有望鼓励研究人员发表稳健且可重复的数据（National Institutes of Health 2017）。本分析中考虑的出版商与期刊集团如下：

#subsec("2.3", [总体主题概述])

#glist([获期刊集团认可的 NIH 发表指南（Open Science Foundation 2019d）], [期刊透明度与开放性促进（TOP）指南（Open Science Foundation 2019d; Nature 2013）], [《自然》期刊（Nature 2017, 2019; Pattinson 2012）], [PLOS ONE 期刊（The Science Exchange Network 2019a, b; Fulmer 2012; Baker 2012; Powers 2019; PLOS ONE 2017a, b, 2019a, b, c; Bloom et al. 2014; Denker et al. 2017; Denker 2016）], [《细胞生物学杂志》（Journal of Cell Biology, JCB）（Yamada and Hall 2015）], [Elsevier（Cousijn 与 Fennell 2017；Elsevier 2018, 2019a, b, c, d, e, f, g；Scholarly Link eXchange 2019；Australian National Data Service 2018）])

资助机构和出版商/期刊为达到数据可重复性而实施的指南可以有多种形式。许多机构倾向于将其指南表述为建议，以便兼顾科学自由、创造力和创新。因此，支持良好研究实践的典型指南有别于良好实验室规范所提出的原则，后者基于更为正式的框架，往往更具规定性。

在梳理围绕可重复性与稳健性的现行指南和倡议时，可以看到若干关键领域能够促成稳健且可重复的研究，下文将对此进行讨论。

研究设计与分析 在研究开始前提供明确界定的研究框架和统计计划可减少偏倚，从而有助于提高研究的稳健性和可重复性。

资助机构已采取多种举措来支持稳健的研究设计与分析，包括制定资助申请方面的指导。这些要求研究人员在资助申请中回应一系列目标，包括研究的优势与劣势、实验设计与方法的细节、

研究计划中的统计分析以及样本量。此外，研究人员通常还被要求遵循现有的报告指南（如 ARRIVE），并提供相关的元数据。

一些资助机构，包括 NIH、DFG、NHMRC 和 HHMI，已为申请人制定了明确界定的指导文件，重点关注稳健性与可重复性；而另一些机构，包括 Wellcome Trust 和 USDA，则开始采取其他方法实施此类指南。例如，Wellcome Trust 举办了一场研讨会，而 USDA 则召开了内部会议，以确定方法并讨论纳入稳健研究设计、制定严谨研究计划的解决方案。

另一个例子是，MRC 资助的研究项目要求研究人员提供一份专门的附件——“可重复性与统计设计附件”，以提供有关方法学和实验设计的信息。

除资助机构外，期刊也在努力提高研究设计质量和报告质量，例如要求作者在投稿前完成一份编辑清单，以增强报告的透明度，进而提高已发表结果的可重复性。几乎所有期刊，包括 Nature、Journal of Cell Biology、PLOS ONE 以及主要期刊出版商 Elsevier，都已引入这一要求。

部分期刊还在尝试其他评审模式，例如提前发表，以帮助核实研究设计。例如，在 Elsevier 的注册报告（Registered Reports）计划中，实验方法和拟采用的分析方案会在收集研究数据之前进行预注册并经过评审。文章依据其研究方案即可发表，从而避免作者为了让文章得以发表而修改实验或隐瞒原假设或阴性结果等关键信息。不过，这一做法仅在 Elsevier 旗下有限数量的期刊中实施。PLOS ONE 允许研究人员在同行评审程序开展之前提交文章。这使研究人员/作者能够在正式评审或向期刊投稿之前或与之并行地就稿件草稿征求意见。

培训与支持 就稳健的研究设计和实验方法的重要性对研究者开展充分培训，有助于捕获对实现可重复性至关重要的相关信息。

MRC 等资助方已开展培训计划，对研究者和新的评审组成员进行培训，使其了解实验设计与统计学的重要性，以及获得稳健、可重复的研究结果的重要性。

除一本面向生物医学研究的详细指导手册外，WHO 还为培训师和受训者分别编写了内容全面的培训手册，以学习如何实施其指南。此外值得一提的是，由欧洲神经精神药理学学会（European College of Neuropsychopharmacology 2019e）（欧洲）和 Cohen Veterans Bioscience（Cohen Veterans Bioscience 2019）（美国）资助的临床前数据论坛网络（Preclinical Data Forum Network）每年组织培训工作坊，以提高意识并帮助青年科学家进一步培养实验技能，重点聚焦于实验设计，以产生高质量、稳健、可重复且具有相关性的数据。

试剂与参考物质 制定实验室试剂标准对于维持可重复性至关重要。

HHMI 等资助方要求研究者通过存储库或直接将所有对发表不可或缺的有形研究材料（包括生物体、细胞系、质粒或类似材料）提供给索取者。

实验室方案 提供详细的实验室方案是重复一项研究所必需的。否则，研究者在自己实验室中尝试复现该方案时可能引入过程变异性。这些方案还可在同行评审过程中供评审人和编辑使用，或供研究者比较采用相似方法的不同实验室之间的方法学细节。

INSERM 等资助方率先引入了电子实验记录本。该平台通过将实验工作数字化，提供更好的研究服务。这使研究者能够更好地追溯和追踪实验中所用的数据与程序。

PLOS ONE 等期刊已采取一项举措，作者可将其实验室方案存放在 protocols.io 等存储库中。每项研究都会被分配一个唯一的数字对象标识符（DOI）并链接至原文章的方法部分，使研究者能够获取这些作者已发表的工作以及获得结果所用的详细方案。

报告与评审 公开、透明地获取研究结果和研究方法，以及发表与某项研究相关的零结果或阴性结果，有助于促进数据的可重复性。

资助机构要求作者完整地报告、引用和存储研究数据，并已制定了多项举措以促进数据共享。例如，CIHR 和 NHMRC 实施了开放获取政策，要求研究人员将数据存储于特定存储库，以改善发现并促进研究人员之间的互动；为其研究获取知识共享署名许可（Creative Commons Attribution license，CC BY），以允许其他研究人员部分或整体地访问和使用数据；并通过数字对象标识符（digital object identifiers，DOIs）和 ORCID 等标识符关联其研究活动，以便对数据集进行适当引用，并使数据生成者和共享者获得认可。

Wellcome Trust 和 Bill & Melinda Gates Foundation 分别推出了自己的出版平台——Wellcome Open Research 和 Gates Open Research——使研究人员能够迅速发表和共享其结果。

其他聚焦数据的工作包括欧盟委员会，其旨在建立一个开放研究平台——“欧洲开放科学云”（European Open Science Cloud），该平台可作为公共资助研究的研究数据的虚拟存储库，并允许欧洲研究人员存储、处理和访问研究数据。

此外，Preclinical Data Forum Network 一直致力于建立一个数据交换与信息存储库，并通过颁发全球首个针对已发表的“阴性”科学结果的奖项，激励阴性数据的发表。

期刊也采取了多种举措以允许其出版物开放获取。一些期刊（如 Nature 和 PLOS ONE）要求研究人员提交数据可用性声明，通过提供存储库详情以及数字对象标识符或登录号，帮助定位数据并获取主要大规模数据的详细信息。

期刊还建议作者将其原始数据和元数据上传至适当的存储库。除公开可用的存储库外，一些期刊还创建了各自独立的基于云的存储库。例如，Elsevier 创建了 Mendeley Data，帮助研究人员管理、共享和展示其研究数据；JCB 则为其已发表的手稿建立了 JCB DataViewer，这是一个用于存储大量原始成像和凝胶数据的跨平台存储库。Elsevier 还与 Scholix 和 FORCE11 等平台合作，这些平台支持数据引用，鼓励研究数据的再利用，并使已发表研究的可重复性成为可能。

#sec("3", [差距与展望])

对现有指南和资源进行了差距分析，涉及研究设计、透明度、数据管理、资源和信息的可获得性、关联相关研究、发表机会、对反驳的考量以及旨在促进发展的各项举措等关键因素。应当指出，这些类别并非从零开始定义，而是基于对所考察的高影响力组织的全面评审。

我们考察了每个类别中观察到的以下因素，以了解各组织在哪些方面通过明确的指南和/或举措支持良好研究实践，并识别潜在的差距：

#glist([研究设计], [拟开展研究的科学前提：用于支持当前或拟开展研究的指南，这些研究建立在先前工作的坚实基础之上。], [解决假设的稳健方法学：用于设计解决科学问题的稳健研究的指南。包括实验技术、统计分析和动物模型的论证与报告。], [动物使用指南与法律许可：关于动物使用、临床试验报告或法律许可的指南。], [材料的验证：用于确保实验方案、试剂或设备有效性的指南。], [透明度], [对方法学的全面描述：用于确保全面报告方法和分析、从而确保其他研究者可重复性的指南。例如，出版商可能为])

研究者详细描述其方法学提供额外篇幅。与“解决假设的稳健方法学”类似，但更侧重于数据收集后的报告而非最初的设计。

– 适当的致谢：指导作者适当致谢贡献者（如共同作者或参考文献）的指南。

– 阳性数据与阴性数据的报告：用于促进阴性数据发布的指南，这有助于强化无偏倚的报告。

#glist([数据管理], [数据管理的早期设计：用于促进数据管理早期设计的指南。], [数据的存储与保存：用于确保数据安全、长期存储与保存的指南。], [数据收集与管理的附加工具：已开发的各种数据管理工具（例如电子实验记录本）。], [资源与信息的可及性], [数据可用性声明：一份承诺研究者共享数据的声明（通常在向期刊或资助机构投稿时提交）。], [获取原始数据或结构化数据：指导将数据共享至公开可用或机构性存储库的指南，以便外部研究者重新分析或重复使用数据。], [开放获取或公共获取出版物：鼓励发表开放获取或公共获取出版物的指南，从而允许不受限制地使用研究成果。], [资源、试剂和方案的共享获取：鼓励共享获取资源、试剂和方案的指南。其中可能包括要求研究者独立共享并寄送资源，或使用非营利性试剂库。], [关联相关研究], [为数据、试剂和方案编制索引：为研究组成部分（如数据、试剂或方案）编制索引的指南。使用数字对象标识符（DOI）编制索引，可使研究者以数字化方式追踪研究组成部分的使用情况。], [相关数据集与出版物的双向关联：鼓励出版物之间建立关联的指南。这在临床研究中尤为重要，因为此时会汇总多个数据集以增强分析功效。], [出版机会], [高效审稿：加快或强化审稿流程的指南，例如供作者或审稿人填写的检查表，或赋予审稿人的附加职责。], [附加同行评议与公开发布流程：独立于常规期刊流程发布研究结论的机会。], [预注册：鼓励预注册的指南。预注册是指研究者在收集数据之前承诺其研究设计的过程。这可减少偏倚并提高结果的清晰度。], [对反驳意见的考虑])

– 解决重复失败问题的尝试：供作者和机构处理结果或结论中任何差异的指南

#glist([有待发展的举措], [开发资源：为提升研究的可重复性与严谨性而开发的额外资源。其中包括培训研讨会。], [致力于制定负责任的标准：组织为提高研究的可重复性与严谨性所作出的承诺与总体目标。])

作为研究设计的一部分，似乎缺乏用于确保实验方案、试剂或仪器有效性的指南。所用试剂的变异性和报告不完整是已知且常被提及的不可重复性来源。

在透明度方面最显著的遗漏是用于促进发布阴性数据以强化无偏倚报告的指南。这也会导致研究可重复性差，因为在临床前研究中，绝大多数情况下仅报告阳性数据。

大多数资助机构已认真启动旨在解决数据管理的举措，以确保数据的安全与长期存储和保存，并正在开发、提供或推广数据管理工具（如电子实验记录本）。然而，这些正在开展的活动往往不包括促进数据管理早期设计的指南，而此类指南可通过优化和精简从研究设计到数据上传的流程来减少错误并减轻研究人员的负担。

就此而言，随着资助方和出版商都深度参与有关资源和信息可获取性的指南，可以看到一次巨大的转变。这些努力大多集中于持续制定指南，以在公共或机构存储库中共享数据，使外部研究人员能够重新分析或再利用数据。这是为了建立一个长期框架，以支持新的研究策略，从而实现跨物种和跨测量指标的“大数据”计算建模、深度学习人工智能以及大规模整合分析。然而，几乎没有发现鼓励共享获取资源、试剂和方案的指南。这可能包括要求研究人员独立共享和寄送资源，或建立非营利性试剂存储库。

与此相关的是关联相关研究的指南。这包括为研究组成部分（如数据、试剂或方案）编制索引并赋予数字对象标识符（DOI）的指南，使研究人员能够以数字化方式追踪研究组成部分的使用；以及鼓励将相关数据集和出版物进行双向关联的指南。这在历史上是临床研究的常见要求，目前正在为临床前研究进行制定，但在所调查的组织中并未一致地落实。

在报告方面，发表机会指南中最显著的遗漏是鼓励预注册的指南，预注册是一个研究人员在收集数据之前确定其研究设计、出版商同意无论结果为阳性还是阴性都予以发表的过程。这将有助于减少实验偏倚和发表偏倚，并提高结果的清晰度。

在“反驳”考量这一类别中——广义上即解决研究重复失败问题的尝试——现有指南很少。不过，目前正在开展工作，为作者和组织制定指南以处理结果或结论上的差异，且出版商承诺将在其期刊上考虑发表未能证实此前已发表研究结果的论文。

最后，尽管许多组织提到了多项旨在促进发展的举措，但在开发更多资源和制定负责任的标准方面似乎仍存在明显空白。EQIPD（European Quality in Preclinical Data，欧洲临床前数据质量）项目就是一项旨在开发解决方案以应对临床前神经科学研究中数据可重复性问题的举措，该项目于 2017 年 10 月在创新药物计划（IMI）的支持下启动。该项目将数据质量差视为导致研究/实验无法重复的主要问题，并致力于寻找简单、可持续的解决方案，在不影响创新的前提下提高数据质量。预计该举措将促使医学研究和药物开发领域在数据质量方法上发生文化转变，其最终目的是建立指导原则，以增强研究数据的稳健性、严谨性和有效性，从而使神经科学领域从临床前向临床测试及药物审批的过渡更加顺畅和安全（National Institutes of Health 2017; Nature 2013, 2017; Vollert et al. 2018）。

在提供更多资源方面，尽管一些组织强调通过培训和研讨会来提高研究人员的严谨性和可重复性，但各组织本身是否以及如何评估其指导原则和政策的有效性及实际落实情况，目前尚不清楚。WHO 的培训项目可能是个例外，该项目为培训者和受训者分别提供手册，以支持其指导原则的落实。

还必须开展更多工作，以加快制定共识性、负责任的标准。随着资助方、出版方和临床前研究人员都开始认识到计算方法的潜力，并试图满足此类分析的需求，必须为所需的基础标准和工具投入同等的资源和精力。为了能够跨实验室和跨物种协调数据，必须开发本体和 CDE（common data element，通用数据元素），并且必须对研究人员进行培训并给予激励，使其使用这些本体和 CDE。已生成的数据不仅可能提供深度验证的机会，而且还能基于无偏倚的数据基础，以不预设先验假设的方式开拓新的研究路线。在获取新数据时，指导原则若敦促临床前科学家以可用的格式收集并上传所有实验因素（包括相关的暗数据），则可能使该领域更接近于弄清是否存在预测性多变量特征，接纳研究设计中的偏差，并可能更接近反映临床试验的实际情况。

总体而言，最佳的前进路径可能是由有影响力的组织制定一份提高可重复性的全面计划，并就一套标准政策达成一致。一份连贯的路线图或战略将确保与该问题相关的所有已知因素都得到处理，并减少研究人员面临的复杂情况。

#sec-plain([参考文献])

#refs-list(([Aalbersberg IJ (2017) Elsevier supports TOP guidelines in ongoing efforts to ensure research quality and transparency. https://www.elsevier.com/connect/elsevier-supports-top-guidelinesin-ongoing-efforts-to-ensure-research-quality-and-transparency. Accessed 1 May 2018], [ASAPbio (2018) Peer review meeting summary. https://asapbio.org/peer-review/summary. Accessed 1 May 2018], [Australian National Data Service (2018) Linking data with Scholix. https://www.ands.org.au/working-with-data/publishing-and-reusing-data/linking-data-with-scholix. Accessed 1 May 2018], [Baker M (2012) Independent labs to verify high-profile papers. https://www.nature.com/news/independent-labs-to-verify-high-profile-papers-1.11176. Accessed 1 May 2018], [Begley CG, Ellis LM (2012) Raise standards for preclinical cancer research. Nature 483(7391):531], [Bloom T, Ganley E, Winker M (2014) Data access for the open access literature: PLOS’s data policy. https://journals.plos.org/plosbiology/article?id=10.1371/journal.pbio.1001797. Accessed 1 May 2018], [Boon W-E, Leves F (2015) NHMRC initiatives to improve access to research outputs and findings. Med J Aust 202(11):558], [Brizzi F, Dupre P-G (2017) Inserm Labguru Pilot Program digitizes experimental data across institute. https://www.labguru.com/case-study/Inserm\_labguru-F.pdf. Accessed 1 May 2018], [Canadian Institutes of Health Research (2017a) Reproducibility in pre-clinical health research. Connections 17(9)], [Canadian Institutes of Health Research (2017b) Tri-agency open access policy on publications. http://www.cihr-irsc.gc.ca/e/32005.html. Accessed 1 May 2018], [Cancer Research UK (2018a) Develop the cancer leaders of tomorrow: our research strategy. https://www.cancerresearchuk.org/funding-for-researchers/our-research-strategy/develop-thecancer-leaders-of-tomorrow. Accessed 1 May 2018], [Cancer Research UK (2018b) Data sharing guidelines. https://www.cancerresearchuk.org/fundingfor-researchers/applying-for-funding/policies-that-affect-your-grant/submission-of-a-data-shar ing-and-preservation-strategy/data-sharing-guidelines. Accessed 1 May 2018], [Cancer Research UK (2018c) Policy on the use of animals in research. https://www. cancerresearchuk.org/funding-for-researchers/applying-for-funding/policies-that-affect-yourgrant/policy-on-the-use-of-animals-in-research\#detail1. Accessed 1 May 2018], [Cohen Veterans Bioscience (2019) Homepage. https://www.cohenveteransbioscience.org. Accessed 15 Apr 2019], [Collins FS, Tabak LA (2014) NIH plans to enhance reproducibility. Nature 505(7485):612–613], [Community Research and Development Information Service (2017) European quality in preclinical data. https://cordis.europa.eu/project/rcn/211612\_en.html. Accessed 1 May 2018], [Cousijn H, Fennell C (2017) Supporting data openness, transparency & sharing. https://www. elsevier.com/connect/editors-update/supporting-openness,-transparency-and-sharing. Accessed 1 May 2018], [CURE Consortium (2017) Curating for reproducibility defining “reproducibility.” http://cure.web. unc.edu/defining-reproducibility/. Accessed 1 May 2018], [Denker SP (2016) The best of both worlds: preprints and journals. https://blogs.plos.org/plos/2016/10/the-best-of-both-worlds-preprints-and-journals/?utm\_source=plos&utm\_medium=web& utm\_campaign=plos-1702-annualupdate. Accessed 1 May 2018], [Denker SP, Byrne M, Heber J (2017) Open access, data and methods considerations for publishing in https://www.plos.org/files/PLOS\_Biobanking%20and%20Open% precision medicine.20Data%20Poster\_2017.pdf. Accessed 1 May 2018], [Department of Defense (2017a) Guide to FY2018 research funding at the Department of Defense (DOD). August 2017. https://research.usc.edu/files/2011/05/Guide-to-FY2018-DOD-Research-Funding.pdf. Accessed 1 May 2018], [Department of Defense (2017b) Instruction for the use of animals in DoD programs. https://www. esd.whs.mil/Portals/54/Documents/DD/issuances/dodi/321601p.pdf. Accessed 1 May 2018], [Deutsche Forschungsgemeinschaft (2015) DFG guidelines on the handling of research data. https://www.dfg.de/download/pdf/foerderung/antragstellung/forschungsdaten/guidelines\_research\_ data.pdf. Accessed 1 May 2018], [Deutsche Forschungsgemeinschaft (2017a) DFG statement on the replicability of research results. https://www.dfg.de/en/research\_funding/announcements\_proposals/2017/info\_wissenschaft\_ 17\_18/index.html. Accessed 1 May 2018], [Deutsche Forschungsgemeinschaft (2017b) Replicability of research results. A statement by the German https://www.dfg.de/download/pdf/dfg\_im\_profil/reden\_ Research Foundation. stellungnahmen/2017/170425\_stellungnahme\_replizierbarkeit\_forschungsergebnisse\_en.pdf. Accessed 1 May 2018], [Elsevier (2018) Elsevier launches Mendeley Data to manage entire lifecycle of research data. https://www.elsevier.com/about/press-releases/science-and-technology/elsevier-launchesmendeley-data-to-manage-entire-lifecycle-of-research-data. Accessed 15 Apr 2019], [Elsevier (2019a) Research data. https://www.elsevier.com/about/policies/research-data\#Principles. Accessed 15 Apr 2019], [Elsevier (2019b) Research data guidelines. https://www.elsevier.com/authors/author-resources/research-data/data-guidelines. Accessed 15 Apr 2019], [Elsevier (2019c) STAR methods. https://www.elsevier.com/authors/author-resources/researchdata/data-guidelines. Accessed 15 Apr 2019], [Elsevier (2019d) Research elements. https://www.elsevier.com/authors/author-resources/researchelements. Accessed 15 Apr 2019], [Elsevier (2019e) Research integrity. https://www.elsevier.com/about/open-science/science-andsociety/research-integrity. Accessed 15 Apr 2019], [Elsevier (2019f) Open data. https://www.elsevier.com/authors/author-resources/research-data/open-data. Accessed 15 Apr 2019], [Elsevier (2019g) Mendeley data for journals. https://www.elsevier.com/authors/author-resources/research-data/mendeley-data-for-journals. Accessed 15 Apr 2019], [European College of Neuropsychopharmacology (2019a) Preclinical Data Forum Network. https://www.ecnp.eu/research-innovation/ECNP-networks/List-ECNP-Networks/Preclinical-Data-Forum.aspx. Accessed 15 Apr 2019], [European College of Neuropsychopharmacology (2019b) Output. https://www.ecnp.eu/researchinnovation/ECNP-networks/List-ECNP-Networks/Preclinical-Data-Forum/Output.aspx. Accessed 15 Apr 2019], [European College of Neuropsychopharmacology (2019c) Members. https://www.ecnp.eu/researchinnovation/ECNP-networks/List-ECNP-Networks/Preclinical-Data-Forum/Members. Accessed 15 Apr 2019], [European College of Neuropsychopharmacology (2019d) ECNP Preclinical Network Data Prize. https://www.ecnp.eu/research-innovation/ECNP-Preclinical-Network-Data-Prize.aspx. Accessed 15 Apr 2019], [European College of Neuropsychopharmacology (2019e) Homepage. https://www.ecnp.eu. Accessed 15 Apr 2019], [European Commission (2017) European quality in preclinical data. https://quality-preclinical-data. eu/wp-content/uploads/2018/01/20180306\_EQIPD\_Folder\_Web.pdf. Accessed 1 May 2018], [European Commission (2018a) The European cloud initiative. https://ec.europa.eu/digital-singlemarket/en/european-cloud-initiative. Accessed 1 May 2018], [European Commission (2018b) European Open Science cloud. https://ec.europa.eu/digital-singlemarket/en/european-open-science-cloud. Accessed 1 May 2018], [French Institute of Health and Medical Research (2017) INSERM 2020 strategic plan. https://www. inserm.fr/sites/default/files/2017-11/Inserm\_PlanStrategique\_2016-2020\_EN.pdf. Accessed 1 May 2018], [Fulmer T (2012) The cost of reproducibility. SciBX 5:34], [Gates Open Research (2019a) Introduction. https://gatesopenresearch.org/about. Accessed 15 Apr 2019], [Gates Open Research (2019b) Open access policy frequently asked questions. https://www. gatesfoundation.org/How-We-Work/General-Information/Open-Access-Policy/Page-2. Accessed 15 Apr 2019], [Gates Open Research (2019c) How to publish. https://gatesopenresearch.org/for-authors/articleguidelines/research-articles. Accessed 15 Apr 2019], [Gates Open Research (2019d) Data guidelines. https://gatesopenresearch.org/for-authors/dataguidelines. Accessed 15 Apr 2019], [Gates Open Research (2019e) Policies. https://gatesopenresearch.org/about/policies. Accessed 15 Apr 2019], [Innovative Medicines Initiative (2017) European quality in preclinical data. https://www.imi. europa.eu/projects-results/project-factsheets/eqipd. Accessed 1 May 2018], [Innovative Medicines Initiative (2018) 78th edition. https://www.imi.europa.eu/news-events/news letter/78th-edition-april-2018. Accessed 1 May 2018], [Krester A, Murphy D, Dwyer J (2017) Scientific integrity resource guide: efforts by federal agencies, foundations, nonprofit organizations, professional societies, and academia in the United States. Crit Rev Food Sci Nutr 57(1):163–180], [LI-COR (2018) Tracing the footsteps of the data reproducibility crisis. http://www.licor.com/bio/blog/reproducibility/tracing-the-footsteps-of-the-data-reproducibility-crisis/. Accessed 1 May 2018], [Medical Research Council (2012a) MRC ethics series. Good research practice: principles and guidelines. https://mrc.ukri.org/publications/browse/good-research-practice-principles-andguidelines/. Accessed 1 May 2018], [Medical Research Council (2012b) UK Research and Innovation. Methodology and experimental design in applications: guidance for reviewers and applicants. https://mrc.ukri.org/documents/pdf/methodology-and-experimental-design-in-applications-guidance-for-reviewers-andapplicants/. Accessed 1 May 2018], [Medical Research Council (2016a) Improving research reproducibility and reliability: progress update from symposium sponsors. https://mrc.ukri.org/documents/pdf/reproducibility-updatefrom-sponsors/. Accessed 1 May 2018], [Medical Research Council (2016b) Funding reproducible, robust research. https://mrc.ukri.org/news/browse/funding-reproducible-robust-research/. Accessed 1 May 2018], [Medical Research Council (2019a) Proposals involving animal use. https://mrc.ukri.org/funding/guidance-for-applicants/4-proposals-involving-animal-use/. Accessed 15 Apr 2019], [Medical Research Council (2019b) Grant application. https://mrc.ukri.org/funding/guidance-forapplicants/2-the-application/\#2.2.3. Accessed 15 Apr 2019], [Medical Research Council (2019c) Open research data: clinical trials and public health interventions. https://mrc.ukri.org/research/policies-and-guidance-for-researchers/openresearch-data-clinical-trials-and-public-health-interventions/. Accessed 15 Apr 2019], [National Health and Medical Research Council (2018a) National Health and Medical Research Council open access policy. https://www.nhmrc.gov.au/about-us/resources/open-access-policy. Accessed 15 Apr 2019], [National Health and Medical Research Council (2018b) 2018 NHMRC symposium on research translation. https://www.nhmrc.gov.au/event/2018-nhmrc-symposium-research-translation. Accessed 15 Apr 2019], [National Health and Medical Research Council (2019) Funding. https://www.nhmrc.gov.au/funding. Accessed 15 Apr 2019], [National Institutes of Health (2017) Principles and guidelines for reporting preclinical research. https://www.nih.gov/research-training/rigor-reproducibility/principles-guidelines-reporting-pre clinical-research. Accessed 1 May 2018], [National Institutes of Health Center for Information Technology (2019) Federal Interagency Traumatic Brain Injury Research Informatics System. https://fitbir.nih.gov/. Accessed 1 May 2018], [Nature (2013) Enhancing reproducibility. Nat Methods 10:367], [Nature (2017) On data availability, reproducibility and reuse. 19:259], [Nature (2019) Availability of data, material and methods. http://www.nature.com/authors/policies/availability.html. Accessed 15 Apr 2019], [NIH (2015) Enhancing reproducibility through rigor and transparency. https://grants.nih.gov/grants/guide/notice-files/NOT-OD-15-103.html. Accessed 1 May 2018], [NIH (2018a) Reproducibility grant guidelines. https://grants.nih.gov/reproducibility/documents/grant-guideline.pdf. Accessed 1 May 2018], [NIH (2018b) Rigor and reproducibility in NIH applications: resource chart. https://grants.nih.gov/grants/RigorandReproducibilityChart508.pdf. Accessed 1 May 2018], [Open Science Foundation (2019a) Transparency and openness guidelines. Table summary funders. https://osf.io/kzxby/. Accessed 15 Apr 2019], [Open Science Foundation (2019b) Transparency and openness guidelines. https://osf.io/4kdbm/. Accessed 15 Apr 2019], [Open Science Foundation (2019c) Transparency and openness guidelines for funders. https://osf.io/bcj53/. Accessed 15 Apr 2019], [Open Science Foundation (2019d) Open Science Framework, guidelines for Transparency and Openness Promotion (TOP) in journal policies and practices. https://osf.io/9f6gx/wiki/Guidelines/?\_ga=2.194585006.2089478002.1527591680-566095882.1527591680. Accessed 15 Apr 2019], [Orion Open Science (2019) What is Open Science? https://www.orion-openscience.eu/resources/open-science. Accessed 15 Apr 2019], [Pattinson D (2012) PLOS ONE launches reproducibility initiative. https://blogs.plos.org/everyone/2012/08/14/plos-one-launches-reproducibility-initiative/. Accessed 1 May 2018], [PLOS ONE (2017a) Making progress toward open data: reflections on data sharing at PLOS ONE. https://blogs.plos.org/everyone/2017/05/08/making-progress-toward-open-data/. Accessed 1 May 2018], [PLOS ONE (2017b) Protocols.io tools for PLOS authors: reproducibility and recognition. https://blogs.plos.org/plos/2017/04/protocols-io-tools-for-reproducibility/. Accessed 1 May 2018], [PLOS ONE (2019a) Data availability. https://journals.plos.org/plosone/s/data-availability. Accessed 15 Apr 2019], [PLOS ONE (2019b) Submission guidelines. https://journals.plos.org/plosone/s/submissionguidelines. Accessed 15 Apr 2019], [PLOS ONE (2019c) Criteria for publication. https://journals.plos.org/plosone/s/criteria-for-publica tion. Accessed 15 Apr 2019], [Powers M (2019) New initiative aims to improve translational medicine hit rate. http://www. bioworld.com/content/new-initiative-aims-improve-translational-medicine-hit-rate-0. Accessed 15 Apr 2019], [Prinz F, Schlange T, Asadullah K (2011) Believe it or not: how much can we rely on published data on potential drug targets? Nat Rev Drug Discov 10(9):712], [Scholarly Link eXchange (2019) Scholix: a framework for scholarly link eXchange. http://www. scholix.org/home. Accessed 15 Apr 2019], [The Academy of Medical Sciences (2015) Reproducibility and reliability of biomedical research: improving research practice. In: Symposium report, United Kingdom, 1–2 April 2015], [The Academy of Medical Sciences (2016a) Improving research reproducibility and reliability: progress update from symposium sponsors. https://acmedsci.ac.uk/reproducibility-update/. Accessed 1 May 2018], [The Academy of Medical Sciences (2016b) Improving research reproducibility and reliability: progress update from symposium sponsors. https://acmedsci.ac.uk/file-download/38208- 5631f0052511d.pdf. Accessed 1 May 2018], [The Science Exchange Network (2019a) Validating key experimental results via independent replication. http://validation.scienceexchange.com/. Accessed 15 Apr 2019], [The Science Exchange Network (2019b) Reproducibility initiative. http://validation. scienceexchange.com/\#/reproducibility-initiative. Accessed 15 Apr 2019], [Universities UK (2012) The concordat to support research integrity. https://www.universitiesuk.ac. uk/policy-and-analysis/reports/Pages/research-concordat.aspx. Accessed 1 May 2018], [Vollert J, Schenker E, Macleod M et al (2018) A systematic review of guidelines for rigour in the design, conduct and analysis of biomedical experiments involving laboratory animals. Br Med J Open Sci 2:e000004], [Wellcome Trust (2015) Research practice. https://wellcome.ac.uk/what-we-do/our-work/researchpractice. Accessed 1 May 2018], [Wellcome Trust (2016a) Why publish on Wellcome Open Research? https://wellcome.ac.uk/news/why-publish-wellcome-open-research. Accessed 1 May 2018], [Wellcome Trust (2016b) Wellcome to launch bold publishing initiative. https://wellcome.ac.uk/press-release/wellcome-launch-bold-publishing-initiative. Accessed 1 May 2018], [Wellcome https://wellcome.ac.uk/sites/default/files/grant-Trust (2018a) Grant conditions. conditions-2018-may.pdf. Accessed 1 May 2018], [Wellcome Trust (2018b) Guidelines on good research practice. https://wellcome.ac.uk/funding/guidance/guidelines-good-research-practice. Accessed 1 May 2018], [Wellcome Trust (2019a) Wellcome Open Research. https://wellcomeopenresearch.org/. Accessed 15 Apr 2019], [Wellcome Trust (2019b) Wellcome Open Research. How it works. https://wellcomeopenresearch. org/about. Accessed 15 Apr 2019], [World Health Organization (2006) Handbook: quality practices in basic biomedical research. https://www.who.int/tdr/publications/training-guideline-publications/handbook-qualitypractices-biomedical-research/en/. Accessed 1 May 2018], [World Health Organization (2010a) Quality Practices in Basic Biomedical Research (QPBR) training manual: trainee. https://www.who.int/tdr/publications/training-guideline-publications/qpbr-trainee-manual-2010/en/. Accessed 1 May 2018], [World Health Organization (2010b) Quality Practices in Basic Biomedical Research (QPBR) training manual: trainer. https://www.who.int/tdr/publications/training-guideline-publications/qpbr-trainer-manual-2010/en/. Accessed 1 May 2018], [World Health Organization (2019) Quality practices in basic biomedical research. https://www. who.int/tdr/publications/quality\_practice/en/. Accessed 15 Apr 2019], [Yamada KM, Hall A (2015) Reproducibility and cell biology. J Cell Biol 209(2):191],))

#oa-note()
