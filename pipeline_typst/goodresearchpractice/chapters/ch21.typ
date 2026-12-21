#import "../template.typ": *
#import "../figures.typ": *

#chap(21, [在研究实践中实施质量的成本])

#byline([O. Meagan Littrell, Claudia Stoeger, Holger Maier, Helmut Fuchs, Martin Hrabě de Angelis, Lisa A. Cassis, Greg A. Gerhardt, Richard Grondin, and Valérie Gailus-Durner])

#affil-note(([University of Kentucky Good Research Practice Resource Center and Department of Neuroscience,], [Lexington, KY, USA], [C. Stoeger · H. Maier · H. Fuchs · V. Gailus-Durner (\*)], [German Mouse Clinic, Institute of Experimental Genetics, Helmholtz Zentrum München, German], [Research Center for Environmental Health, Neuherberg, Germany], [e-mail: gailus\@helmholtz-muenchen.de], [M. Hrabě de Angelis], [German Mouse Clinic, Institute of Experimental Genetics, Helmholtz Zentrum München, German], [Research Center for Environmental Health, Neuherberg, Germany], [Experimental Genetics, School of Life Science Weihenstephan, Technische Universität München,], [Freising, Germany], [German Center for Diabetes Research (DZD), Neuherberg, Germany], [L. A. Cassis], [University of Kentucky Office of the Vice President for Research and Department of Pharmacology], [and Nutritional Sciences, Lexington, KY, USA],))

#chap-outline((([1], [引言]), ([2], [德国小鼠诊所：ISO 9001]), ([2.1], [我们的使命]), ([2.2], [我们的团队与主要利益相关方]), ([2.3], [质量管理方面的需求以及为何选择 ISO 9001]), ([2.4], [挑战]), ([2.5], [成本]), ([2.6], [回报/收益]), ([2.7], [经验教训/展望]), ([3], [肯塔基大学良好研究实践（GRP）资源中心]), ([3.1], [我们的使命]), ([3.2], [利益相关方的兴趣与关切]), ([3.3], [如何解决数据不可重复问题]), ([3.4], [为何在学术界建立符合 GLP 的质量管理体系]), ([3.5], [挑战]), ([3.6], [成本]), ([3.7], [回报/收益]), ([3.8], [经验教训/展望]), ([4], [结论：投资于质量]),))

#abstract-box[
鉴于近期对数据报告透明度以及数据质量明显差异（其结果不可重复性即为明证）的关注，在临床前研究中使用标准化指南日益受到重视。尽管通过质量管理体系保障质量相关的成本在实验室预算中往往是显而易见的项目，但与质量失败相关的成本处理却常被忽视，且难以量化。因此，对质量成本的笼统估计可能具有误导性且不准确，实际上低估了通过减少质量缺陷所挽回的成本。在此，我们列举了临床前研究中的质量成本实例，并描述了我们将质量管理实施仅具边际效益和/或负担过重这些误解加以纠正的做法。我们提供了在临床前实验（动物）研究环境中实施质量管理体系（QMS）的两个实例——一个在欧洲，即已建立 ISO 9001 的德国小鼠诊所；另一个在美国，即已建立符合良好实验室规范（GLP）基础设施的肯塔基大学（UK）。我们总结了拥有有效 QMS 所带来的收益，这或许有助于与资助方或管理人员讨论，以提升其对 QMS 的兴趣与投入，并最终支持双方共享、互利的结果。
]

#kw-line[自动化 · 质量成本（CoQ）· 文档记录 · 德国小鼠诊所（GMC）· 良好实验室规范（GLP）· ISO 9001 · 质量管理体系（QMS）· 可重复性]

缩略语

CoQ 质量成本 GLP 良好实验室规范 GMC 德国小鼠诊所 GRP 良好研究实践 HMGU Helmholtz Zentrum München（慕尼黑亥姆霍兹中心）IMPC 国际小鼠表型分析联盟 IT 信息技术

KPIs 关键绩效指标 LIMS 实验室信息管理系统 QA 质量保证 QC 质量控制 QMS 质量管理体系 SOPs 标准操作规程 UK 肯塔基大学 USD 美元

#sec("1", [引言])

向其他科研人员提及认证或标准化实验室要求，往往会引发忧虑、怀疑的表情，以及关于要承担额外官僚程序和耗时文书工作、还要引入被视为对创造性、创新性科学自由的不必要限制的关切提问。然而，我们希望消除一种误解，即认为在研究实践中实施质量管理只有微不足道的益处，或者过于繁重、代价高昂而得不偿失。此外，如果只考虑“做某事”——在此即实施质量管理——的成本，那么对质量成本的处理是有误导性且不完整的。这种做法被称为“遗漏偏倚”，它忽略了这样一个事实：“不做某事”，即不实施质量管理，同样会产生成本，其中一些是显而易见的，而许多其他成本则是隐蔽的，或不在通常的估算范围之内。

我们将描述在临床前实验（动物）研究环境中实施质量管理体系的两个实例——一个在欧洲，即已建立 ISO 9001 体系的德国小鼠诊所（German Mouse Clinic）；另一个在美国，即已建立符合良好实验室规范（GLP）的基础设施的肯塔基大学（UK）。最后，我们希望对采取长期的质量促进方式提出令人信服的论证：其成本相对较小，而收益超过了实施所需的初始“活化能”和投入。最后，我们总结拥有有效 QMS 的收益，这些收益可用于指导与资助方或管理者的讨论，以促进对 QMS 的兴趣和投入，从而最终支持共享的、互利的结果。

#sec("2", [德国小鼠诊所：ISO 9001])

#subsec("2.1", [我们的使命])

德国小鼠诊所（GMC）是慕尼黑亥姆霍兹中心（HMGU）的一部分，位于德国慕尼黑。总体理解基因功能，进而理解遗传疾病的病因、发病机制和起病因素，是 GMC 的驱动力。GMC 成立于 2001 年，作为面向科学界的高通量表型分析平台

，我们建立了涵盖多种器官系统和疾病领域的不同表型分析流程（Gailus-Durner et al. 2005, 2009; Fuchs et al. 2017; www.mouseclinic.de）。

标准化表型分析涵盖以下领域：行为、骨与软骨发育、神经学、临床化学、眼发育、免疫学、过敏、类固醇代谢、能量代谢、肺功能、视觉与痛觉、分子表型分析、心血管分析和病理学。在全面的初筛中，我们可以对每只小鼠分析 700 多项参数并收集 400 多项额外元数据（Maier et al. 2015）。我们的合作方必须提供由两种性别、年龄匹配的突变动物及相应野生型同窝动物组成的队列。由于集体投入了大量的财力和时间资源，对高质量且科学有效的结果期望非常高。因此，研究设计、实验实施、材料与设备以及人员培训都必须得到良好协调、统一和提升。

#subsec("2.2", [我们的团队与主要利益相关方])

我们的 GMC 团队由具备特定疾病领域（如能量代谢或病理学）专业知识的科学家、执行表型分析的技术人员、动物饲养员、计算机科学家、管理团队以及主任组成。我们共有约 50 名团队成员，其中三分之一的工作人员在动物设施屏障内工作，这给维持高效沟通带来了额外的挑战，而高效沟通对于取得成功的产出和团队协作至关重要。

向我们提供小鼠模型以进行表型分析的合作方，是来自 HMGU 各课题组以及德国、欧洲和美国、澳大利亚、亚洲等其他国家和地区的众多学术机构、大学、医院或企业的科学家或临床医生。自 GMC 成立以来，我们已对来自 20 个不同国家的 170 个合作方/实验室的小鼠进行了分析。

GMC 是多个联盟的合作伙伴，例如国际小鼠表型分析联盟（International Mouse Phenotyping Consortium, IMPC，一个由世界各地所谓小鼠诊所组成的联盟，http://www.mousephenotype.org，Brown and Moore 2012; Brown et al.2018）和 INFRAFRONTIER（https://www.infrafrontier.eu; Raess et al. 2016）。GMC 与欧洲各小鼠诊所共同在欧洲 EUMODIC 计划中制定了标准化表型分析方案（标准操作规程（SOPs））（Hrabe de Angelis et al. 2015）。这些 SOPs 经进一步发展后用于 IMPC（https://www.mousephenotype.org/impress）。从欧洲层面（EUMODIC）起步并扩展到国际层面（IMPC），我们必须统一设备、动物的处置以及实验室的记录，以使全球不同设施产生的表型分析数据能够相互兼容。

#subsec("2.3", [质量管理方面的需求以及为何选择 ISO 9001])

系统性、大规模的小鼠表型分析在流程、实验和分析方面均面临挑战，唯有如此方能确保高质量的表型分析数据。我们接收用于分析的小鼠由不同技术（如基因编辑、敲除、敲入）产生，并具有不同的遗传背景。作为一项独特之处，我们从其他动物设施引入年龄匹配的小鼠队列用于表型筛查。

因此，许多不同领域的若干过程都需要进行质量控制，包括项目管理（申请流程、报告）、法律要求（合作协议、动物福利与基因技术法规）、科学过程（科学问题、研究设计、表型分析流程的选择、数据分析、可重复性）、产能管理（多个并行的项目）以及知识与信息管理（专业知识的持续积累与传递、内部与外部沟通）。为应对这一复杂的管理局面，我们决定在 GMC 内部实施质量体系（QMS）。

作为国际联盟的合作伙伴，可以借鉴处于类似环境中的中心开展对标。基于这一情况，我们选用 ISO 9001 标准的理由如下：（1）另外两家范围相似的对标机构已经采用了基于 ISO 9001 的质量体系；（2）我们的产出由研究数据、推论的得出和发表成果构成，它们不像用于向监管机构提交新药申请的安全性、毒性或药代动力学研究数据及临床试验数据那样受到监管。因此，一个基于过程的体系似乎最适合我们的需求。

基于 ISO 9001 的质量体系（QMS）具有很强的通用性，可作为在诸多方面提升质量的框架。在 GMC，我们实施的措施不仅用于改进流程，还直接用于改进仪器并提高研究结果的质量。为此，质量管理体系的实施与对信息技术（IT）基础设施和软件开发的投资齐头并进。

#subsec("2.4", [挑战])

建立质量体系并通过 ISO 9001 认证流程是一个需要大量人力和时间投入的项目（在我们这里耗时 2 年）。虽然所需投入不应被低估，但应结合其带来的益处加以看待（见第 2.6 节）。为了回答需要哪些资源以及如何着手这一问题，下文以 GMC 为例，介绍德国研究中心环境下实施 ISO 9001 质量体系的过程，其中涵盖项目管理与组织、IT 基础设施以及社会层面的内容。

项目管理与组织 在由专家顾问为全体 GMC 员工开展质量管理入门培训之后，我们组建了一个项目

管理团队，由一名质量经理（负责人）、GMC 的两位负责人、IT 组组长以及一名隶属的项目经理组成。初步的差距分析为我们提供了关于现状的有用数据（例如现有文档的清单）。起初的主要任务是：(1) 制定带有时间表和里程碑的项目计划；(2) 在生物医学研究活动中界定“质量”；(3) 确定质量体系的范围。

通过确立质量方针（尽可能高的研究质量标准）及相应的共同质量目标（具体的、可测量的、可实现的、现实的、有时限的（SMART）），对 GMC 的现行战略和未来规划进行了重新审视。ISO 9001:2015 的新版促使我们全面描述我们所处的环境。GMC 的外部环境包括政治、经济、社会和技术因素，如动物福利法规、资助、面向社会的健康与转化研究，以及使用最先进的技术开展工作。我们的内部环境体现为我们的专业技术专长（在小鼠表型分析方面拥有超过 15 年的经验）、知识与技术转移（研讨会）、3R 原则的应用与改进（https://www.nc3rs.org.uk/），以及对良好科学实践（GSP）准则和 ARRIVE 指南的遵循（Karp et al. 2015）。

过程方法的实施通过以下方式落实：在过程模型（Maier et al. 2015）中界定 GMC 的关键过程，并明确相关的关键绩效指标（KPI）（例如发表数量、培训次数、报告的差错数、内部审核的衡量指标）。建立过程描述，涵盖职责、接口、关键要素以及风险与机遇（基于风险的思维），以确保每个人员，尤其是新员工，都能清楚地理解各过程。

人们常常声称，ISO 9001 文件管理会增加官僚主义（Alič 2013）。因此，我们并非仅为 ISO 9001 而创建文件。相反，我们一方面修订了现有的表型分析方案（SOP），补充了关键主题（如数据质量控制（QC）），另一方面实施了缺失的质量相关规程说明（例如关于错误管理、数据管理、校准等）。所有文件均转换为用户友好的标准格式，并使用商业 wiki 软件实现便捷检索（关键词搜索）。通过实施这些流程，一个透明的文件管理体系得以成功投入运行。

通过运用既定的质量管理关键要素，如包含纠正与预防措施（CAPA）的错误管理、审核体系、年度管理评审，以及高度组织化的产能与资源管理结构，我们持续确保小鼠系统表型分析流程的不断改进。

IT 基础设施与软件工具 尽管我们定制的数据管理解决方案“MausDB”（Maier et al. 2008）多年来一直为科研和后勤提供支持，但实施质量管理体系（QMS）的决定促使我们对整个 IT 基础设施

进行了严格审查。因此，我们决定按照我们的广义流程模型（Maier et al. 2015）调整 IT 结构，以提供可重复性更高的数据。

为此，MausDB 已被重构为针对特定流程的模块。MausDB 2.0 是一个用于自动化数据采集与数据分析的现代化实验室信息管理系统（LIMS）（Maier et al. 2015）。为每项表型分析测试定制开发了用于数据可视化和统计分析的标准化 R 脚本，并常规应用。LIMS 中内置了大量 QC 步骤，包括数据完整性和数据范围（如最小值/最大值）的验证。其他模块涵盖产能与资源规划、动物福利监测，以及一个用于改进项目管理和项目状态跟踪的项目数据库工具。

在数据管理层面，一系列 SOP 规范了可重复的数据处理与组织。全面的数据监测可及时发现数据范围随时间发生的偏移，此类偏移最终可能由方法或仪器的变更引起。

在基础设施层面，基于 Scrum 方法构建的明确定义的软件开发流程确保了恰当的 IT 需求管理。由此，可持续改进流程得以应用于我们的 IT 工具。基于脚本的频繁任务自动化涵盖了数据每日备份以及软件构建流程。我们还制定了“IT 应急 SOP”，以确保周密的 IT 危机管理（例如服务器故障时），并提供故障排除的检查清单和操作说明。

上述 IT 相关问题带来的挑战主要分为两类：资源与变更管理。不言而喻，实施所有这些 IT 改进耗费了数年努力。然而，由此产生的整体流程效率更高且更不易出错。积极的变更管理对于说服 IT 人员和非 IT 人员相信变更是必要的至关重要，尽管这些变更会影响日常工作惯例。最终，员工们逐渐认识到，这些流程节省了时间并产生了更高的数据质量。

社会层面 在临床前研究环境中，研究组成员传统上在科学项目的工作规划和执行方面享有高度自由。通常，只有一名科学家开展一个详细的研究项目，逐日规划后续步骤，并在定期会议上向团队汇报进展。因此，研究环境鼓励形成一种自我负责、独立工作的结构，为创新性的试错留出空间，并同时支持创造性与竞争性的思维。

当你计划在临床前研究环境中实施 QMS 时，你希望保留开放思维所带来的积极方面，并将其与更加规范化的流程结合起来。作为发起者，你可能会发现自己既看到了机遇，也看到了可能的限制，例如对创新性、不受约束的科学研究所构成的局限。我们决定起初将认证范围限定在标准筛选流程上，而不是把每个研究

项目都强行纳入 ISO 框架。尽管如此，我们在实施过程中仍遇到了预料之中的阻力，因为人们担心失去对自己工作结构的自由和控制，并担心不必要的额外官僚程序带来干扰。无论如何，这都是一种复杂的心理处境。因此，实施 QMS 需要时间、理解、共情以及变革管理和期望管理的措施。相当程度的毅力、耐心和投入是必不可少的。

#subsec("2.5", [成本])

临床前动物研究的质量控制与管理是一个日益重要的议题，因为可重复性率低（Begley and Ellis 2012）已使基础研究产生的知识受到质疑。此外，可重复性率低还导致治疗性药物研发出现巨大的延误和成本增加（Freedman et al. 2015）。在临床前研究中若不实施所推荐的解决方案，如严谨的研究设计、统计学咨询、随机化与样本盲法以减少偏倚、数据共享或透明报告（Kilkenny et al. 2010; Landis et al. 2012; Freedman et al. 2015, 2017），这些成本将居高不下。一个完善的 QMS 可以支持这些标准的实际落实，提供结构框架并确保其达成。

然而，人们对于通过建立和维护 QMS 在研究实践中实施质量所需的财务支出存在诸多担忧。初期的最低财务成本包括获取有关所选标准的知识，在我们的案例中，是通过外部顾问为全体员工组织的 ISO 9001 质量管理与文件记录培训来实现的。至少指定一人负责协调 QMS 的实施是必不可少的，这就带来了薪资成本问题。我们聘用了一名质量经理，为期 2 年（1 FTE），同时培训了我们团队中的一名项目经理，使其掌握该标准并成为审核员，以便在首次认证后接手相关工作（0.5 FTE）。

此外，认证机构的费用也需要纳入成本核算。不同的认证机构开展 ISO 9001 认证的费用各不相同。首个 3 年周期包括初次认证的审核费以及两次年度监督审核。此后在第四年进行再认证。举例来说，我们的认证机构费用如下：初次认证约 6,500€，年度监督审核约 3,000€，再认证约 5,000€。

自我们实施新的 IT 解决方案以来，增加了额外的财务成本。为实现透明的文档管理，我们购置了辅助性商业 wiki 软件的许可证（约每年 2,200 €）。其他所有软件的购置均与 ISO 实施无直接关联，仅与数据分析或软件开发相关。常设统计师岗位（1 FTE）以支持研究设计与数据分析的情况亦是如此。

在研究实践中实施质量管理的成本往往令人望而却步，因为节省这笔费用的好处可能比其弊端更为显而易见。然而，在质量方面“不进行成本投入”会导致

“隐性”成本。不 conformity 管理就是一个例子：如果错误及相应措施未被妥善记录，则几乎无法通过详细分析来减少、发现并避免重复性错误，提高效率与降低失败成本所带来的积极作用也就无从体现。有效 QMS 的财务收益在研究环境中几乎无法计算；然而，经过记录、评审并持续改进的流程能够确保识别低效环节、优化资源管理、避免重复工作并改善管理信息，从而降低总体运营成本。

#subsec("2.6", [回报/收益])

一个机构为何应决定通过投资 ISO 9001 QMS 来提升研究实践的质量？我们希望列举若干基本论点并提供实例，或许能开启不同的视角。

在 GMC 构建 QMS 在认证（2014 年）前的头 2 年里需要付出极大努力。然而，随着 QMS 日趋成熟，由于质量意识的增强和整体文化的转变，流程运行更加高效，二者共同带来了产出的质量提升（通过对 KPI 的监测加以保证）。人们开始喜欢拥有 QMS 的环境，持续改进成为一种习惯。随着时间的推移，使用 QMS 所带来的收益将抵偿当初构建它所作出的努力。拥有扩展 QMS 的一些最显著的收益列举如下。

管理评审 这些是重要的控制环节，因为它们每年对流程的实际状况提供一次概览，包括所有 KPI、错误内容及相应措施、本应在年内关闭的未决事项或尚待完成的具体措施。为此，此类评审有别于通常向资助机构的报告。它们仅服务于质量状况，并强化对已被确定为优先事项的战略性质量相关目标的关注。这一点尤其有用，因为集中处理重要问题（例如特定检测中 QC 问题的增加，或采用基于风险的方法）往往被推迟，以让位于需要频繁或立即关注的其他任务。在这里，你需要处理确切的数字，并且在特定问题未得到充分解决时能够作出反应并调整里程碑。令人惊讶的是，此类评审使我们能够对新的发展迅速作出反应。由于 KPI 的数字化汇总已经到位，这些数字在年内也能轻松报告，并可作出基于事实的决策。为此，与认为 QMS 会带来官僚负担的看法相反，QMS 实际上促进了敏捷项目管理。

审核体系 内部审核是质量管理体系（QMS）中常被低估的一个要素。通过实施内部审核（例如独立的表型分析方案审查、复杂流程审核，或针对当前质量问题如减少偏倚的审核），我们确保标准化得到保障、改进措施得以明确，并解决不良效应的预防问题。内部体系审核以及第三方审核共同确保 QMS 的完整性与有效性。

框 1 首次第三方审核

之前：参与第三方审核最初在心理和情绪上要求很高：

就在首次认证审核之前，人员（害怕审核组的到访）不断打电话来报告

小问题并询问该怎么办。之后：现在，团队成员已经习惯了内部科学方法

审核，并意识到我们运行 QMS 并非仅仅是为了认证

机构，也是为了我们自身获益。如今，在第三方审核中展示系统性

表型分析方法时，人们感到有成就感、

充满热情且充满自信。

热情高涨且充满自信。

培训理念 对人员进行全面培训耗时且涉及大量文档记录。然而，培训能够确保知识的建立与保持。新员工要完成强化入职培训，内容包括良好科学实践（GSP）规则、3Rs、在动物研究环境中工作的意识、质量管理（QM）问题以及法律法规。定期的 QM 培训能够建立并保持对质量问题的意识。“未记录即未完成”原则现已被广泛接受，并有助于提高人员能力评估的透明度。此外，我们目前正在建设一套 eLearning 培训计划，以便在人员错过培训时节省后勤安排的时间。

可追溯性 所有流程都针对可追溯性进行了严格评估。在实物层面，小鼠和样本（血液、组织）的时间与空间追踪是一个问题。我们在 LIMS 中实施了条形码编码，以登记所有样本。在数据层面，我们力求保持数据与元数据的完全可追溯性。这意味着我们将基于文件的原始数据链接至 LIMS，并捕获所有可能影响实际数据的元数据，例如实验人员、设备、时间戳和设备设置。在流程层面，子流程之间的所有转换（“等待”“完成”“取消”）都会被记录。这使我们能够利用定制工具随时监控数十个进行中的项目，以识别和管理障碍。

框 2 可追溯性与个性化数据存储

之前：大约 10 年前，我们不得不向一位合作者索要

因小鼠队列内存在身份识别问题而重新进行基因分型。尾部

活检样本已送检，但将活检编号与相应小鼠 ID 关联起来的电子清单

保存在一台个人设备上，团队无法使用。

因此，结果无法匹配，数据分析被延误了 4 周以上。改进后：样本现带有标明小鼠 ID 的条形码标签，任何

延迟超过 4 周。修改后：样本现带有标明小鼠 ID 的条形码标签，以及任何

列表保存在中央项目文件夹中。

可重复性 就质量而言，结果的可重复性至关重要。除了规定表型分析程序如何实际执行的 SOP 之外，我们还投入大量精力使数据分析与可视化具有可重复性。为此，我们将 R（R Core Team 2013）——一种免费的统计计算环境与编程语言——与我们的 LIMS 系统 MausDB 无缝集成。用户在 MausDB 中发出请求后，R 脚本即可执行定制的、针对特定测试的统计分析以及数据可视化。该工具将用户交互限制为仅选择数据集及相应的 R 脚本，从而确保相同的数据始终能够重现相同的统计结果和相同的图。

框 3 在撰写发表论文中承担责任

改进前：我们总是向合作方提供原始数据，

以便他们能够进行额外的分析。过去，在起草

稿件时，我们并未详细核实我们是否能够重现他们的

统计分析与图表。改进后：随着 QMS 的实施，我们对稿件

的处理方式进行了规范化。该流程现在包含一个步骤，即由我们的

内部统计学家使用我们的数据重现所有分析与图表。

以及来自合作方的补充数据。

#subsec("2.7", [经验教训/展望])

ISO 9001 认证并非非监管类临床前生物医学研究的强制性要求，也不界定科学标准，但它是提高数据质量的一种合理策略。

GMC 的质量管理体系：一个成功案例？我们基于 ISO 9001:2015 的质量管理体系有助于在广泛的标准化的表型分析流程中生成并维护透明、可追溯的数据记录，且变异性低，并增强了合作方对研究数据分析、解释与报告的信任。这种

结构化的方法还有助于遵守多重法规，促进对机构背景的认识和基于风险的思维，并满足资助方、人员、科学界以及公众的要求。然而，为专门解决数据输出的质量问题，我们认为有必要拓宽视角，并与在临床前研究中开展质量评估的其他各方建立联系。

建立网络尽管认证在临床前研究中很少见，但加入相似科学研究领域机构组成的网络（例如，相互之间年度开展 ISO 9001 内部审核）是解决共同科学质量问题的一个契机，因而是未来的一个目标。积极范例包括奥地利生物样本库（BBMRI.at）以及一个已建立 ISO 9001 交叉审核计划的法国技术研究平台网络（IQuaRe；https://www.ibisa.net）。

自动化的局限我们认识到，超过一定复杂程度后，进一步的自动化需要越来越高且不成比例的投入，因而受到限制。在 GMC，对于遵循我们标准化工作流程的项目，数据分析与可视化的自动化效果良好。除此之外，项目的定制化会带来额外的复杂性，与完全自动化并不兼容。在这类项目中，自定义的数据分析仍须人工进行。

创新自 2001 年起，信息技术就在 GMC 支持着各项操作流程。从这个意义上说，“数字化”对我们而言并不只是一个热词，而是一个持续的过程，旨在可衡量、可持续地改进我们的工作。迄今为止实施的 IT 解决方案主要涵盖标准化流程。

“机器学习”是另一个被大量使用的时髦说法。就听性脑干反应测试而言，我们目前利用庞大的数据集来开发听觉阈值的自动检测方法，包括通过神经网络进行深度学习。我们确信，这将提供一种更具可重复性、且不受人为因素影响的方法。当然，人类专家始终会对结果进行审查和质量控制。尽管如此，借助质量管理体系（QMS）奠定基础，可为未来在现代信息技术和数字化方面的投入铺平道路。最后，我们的经验是，你需要允许一定的灵活性，并考虑不要把所有的过程和/或细节都纳入 ISO 9001 质量管理体系。事实上，ISO 9001 质量管理体系并不要求纳入每一个过程，而这也可能是许多主要研究者（PI）的一种误解，正是这种误解阻碍了其在学术环境中的引入。真正的创新是一个真正低效且无方向性的过程 (Tenner 2018)，需要存在于一个受保护的区域中。一旦创新性研究项目产生了新技术或新方法，我们就会慢慢将其纳入我们的流程，并逐步实施质量管理措施。因此，同样重要的是，不要让该体系“占据主导”，陷入微观管理，或痴迷于借助新的信息技术解决方案实现自动化。关键在于平衡质量需求与科学自由，并将

所有相关方的期望保持在合理的范围内。为此，有必要在实施过程中留出时间，并认识到效益只有在较长一段时间之后才会显现。

尽管在大学这样的学术环境中实施质量管理体系可能比在开展高度标准化检测和程序的小鼠中心更为棘手（主要研究者众多、活动高度多样、人员变动迅速），但 ISO 9001 标准为在临床前研究中引入更多与质量相关的方面提供了一个框架，并在团队思维方面大有帮助。基于 ISO 9001 的质量管理体系在多种关键过程类型中提供质量支持，并在培训、沟通、文件管理、审核和错误管理等支持、分析和改进过程中同样发挥支持作用。

尽管如此，能否产出高质量的优质数据，只能由科学同行和相应领域来评判。

#sec("3", [肯塔基大学良好研究实践（GRP）资源中心])

肯塔基大学（UK）的良好研究实践（GRP）资源中心是隶属于 UK 负责科研的副校长办公室的一个研究支持单位。在实验生命科学的背景下，尤其需要注意的是，UK 同时也是一所学术医疗中心。UK Albert B. Chandler 医学中心位于健康科学园区，由六所生物医学科学学院（牙科学院、健康科学学院、医学院、护理学院、药学院和公共卫生学院）以及与 UK HealthCare 相关的临床设施组成。这些设施包括 UK Chandler 医院、肯塔基儿童医院、UK Good Samaritan 医院、Markey 癌症中心、Gill 心脏研究所、肯塔基神经科学研究所和肯塔基诊所，它们共同支持研究、教育和医疗保健。Chandler 医学中心是美国仅有的 22 所同时拥有 3 个获联邦资助且获全国认可的中心的学术医学中心之一：一个由美国国家癌症研究所指定的癌症中心、一个由国家老龄化研究所资助的阿尔茨海默病中心，以及作为美国国立卫生研究院（NIH）临床与转化科学奖联盟一部分获得资助的肯塔基临床与转化科学中心。

UK 是一所公立赠地大学，建于 1865 年，位于肯塔基州列克星敦市，校园占地 784 英亩，地处市区。学校设有 16 个学院及多个专业学院，仅举数例，包括农学院、牙医学院、健康科学学院、医学院、药学院和公共卫生学院。提供高质量多学科研究生培养的主要研究生研究中心包括营养科学研究生中心和老年学研究生中心。UK 的研究人员已在多学科与跨学科研究中建立了跨领域的高效合作。UK 的研究与学术活动横跨全部 16 个学院、76 个多学科研究中心和 31 个核心研究设施。UK 拥有 80 余项学术与研究卓越性的全国排名，并且是全国被

卡内基教学促进基金会（Carnegie Foundation for the Advancement of Teaching）归类为“研究活动非常活跃的研究型大学”的 108 所公立与私立大学之一。

#subsec("3.1", [我们的使命])

GRP 资源中心的使命是通过提供工具来支持促进数据质量、数据完整性和可重复性的研究过程，从而协助学术科学家。本中心由兼具研究人员与监管经验的教师和工作人员组成。我们的经验包括开展：(1) 完全符合美国 FDA 良好实验室规范（GLP）的研究，涉及明确的管理层、研究负责人和质量保证（QA）等角色；以及 (2) 非 GLP 研究，此类研究不要求按照 GLP 法规开展，但采用了其中列出的许多要求（例如，保存书面方法及方法变更记录、严格的数据记录与可追溯性等），不过通常没有 QA 监督。凭借在 GLP 法规所规定的实验室与质量管理要求方面的经验和培训，本中心为寻求下述两类支持的实验室提供协助：一是满足强制性要求（即符合 GLP 的研究）；二是自愿加强现有实践以开展非受监管研究。随着近期利益相关方对提升临床前研究价值的兴趣趋于一致（下文将进一步讨论），我们也支持研究人员满足这些期望。这通过个别咨询、团体培训及其他资源共享来实现，从而提供用于构建实用而有效的质量管理体系的模板。

#subsec("3.2", [利益相关方的兴趣与关切])

最显而易见的是，研究的主要利益相关方包括那些有直接经济投资者，其投资可采取私人资金和政府资金两种形式。在许多政府体制中，投资可扩展至普通公众。公众既可直接出资资助研究，也可更间接地承担支持医疗措施的经济负担，而在有效疗法延迟出现或不存在的情况下，这些医疗措施用于支持不良健康结局。此外，许多人还有个人层面的投入，希望更好地了解疾病并开发出可能影响其本人或家庭成员的疾病的疗法。其他利益相关方包括出版机构，它们依赖于对研究过程和结果的透明、准确报告，以及在解释结果的意义时对研究结果可能的局限性进行充分讨论。

由于缺乏可重复性的证据日益增多，公众对科学研究的看法有所下降（Begley and Ioannidis 2015; Pusztai et al. 2013）。拜耳公司开展的研究对已发表结果中的新药靶点进行了审查，发现 65% 的内部实验数据与已发表结果不符

（Mullard 2011）。同样，一项针对里程碑式临床前研究的 10 年回顾性分析表明，不可重复的科学发现所占比例可能高达 89%（Begley and Ellis 2012）。此外，研究显示近年来论文撤稿数量激增。21 世纪初，每年大约出现 30 条撤稿通知，而 2011 年 Web of Science 索引的撤稿数量超过 400 篇（增长了 13 倍），尽管论文发表总数仅增长了 44%（Van Noorden 2011）。

尽管科学不端行为、尤其是造假的故事往往最令人难忘、也最受关注，但研究支持这样一种观点：与不可重复性相关的其他实验因素才是这一问题更大的成因（Gunn 2014; Freedman et al. 2015; Collins and Tabak 2014; Nath et al. 2006）。不可重复性的主要成因包括生物试剂/标准物质、研究设计、分析、报告、研究者偏见和/或发表偏倚，以及损害质量的机构激励机制与职业压力（Freedman et al. 2015; Begley and Ellis 2012; Begley et al. 2015; Ioannidis 2005; Baker 2016a, b; Ioannidis et al. 2007）。这些因素在多个层面牵动科学界，凸显出需要一次文化转变并将质量置于优先地位——这不仅涉及一线科研人员，也呼吁资助机构/研究所、出版商和机构政策制定者采取行动，他们各自都负有指导研究流程和设定成功基准的责任。在美国，研究质量的一个主要利益相关方——美国国立卫生研究院（NIH）——已经认识到导致临床前研究不可重复性的诸多因素的组合与相互作用，并承认对可重复性使命负有共同责任。NIH 的若干研究所和中心正在检验各种措施，以更好地培训研究人员并更好地评估资助申请，从而提升数据可重复性（Begley and Ellis 2012; Collins and Tabak 2014）；各大出版商也已承诺采取措施提高已发表结果的透明度（McNutt 2014; Announcement 2013）。

#subsec("3.3", [如何解决数据不可重复问题])

考虑到上述不可重复性的成因，可以梳理出若干可从实施质量管理体系中获益的研究流程。首当其冲的是标准化且全面的记录程序，使研究具有充分的可重建性。在人员流动频繁的研究环境中（学术环境尤其如此），获取可追溯的记录是进一步定位不可重复性具体来源、以及准确透明地报告实验方法和结果的基石。例如，关键试剂批号/批次信息的记录对于排查生物分析结果中的差异可能至关重要。此外，还需要一个安全的、带索引的归档系统来保护材料的完整性，以便随时间推移仍能便捷地获取研究材料。实验设计要素的标准化也是必需的，各实验室之间及实验室内部需就关键方面达成一致，这些方面包括但不限于关键化学物质/

生物资源、人员培训、设备检测、统计方法和报告标准（Nath et al. 2006; Kilkenny et al. 2010; Landis et al. 2012）。针对特定技术和研究领域的标准化与最佳实践指南仍在不断制定、争论和完善（Taussig et al. 2018; Almeida et al. 2016）；然而，临床前研究还将获益于就许多研究应用中通用的质量管理期望达成一致。

#subsec("3.4", [为何在学术界建立符合 GLP 的质量管理体系])

我们决定达到 GLP 合规，源于产业合作伙伴的请求——他们希望在从早期发现工作到符合 GLP 的安全性研究之间保持连续性。这一情形源于我们团队在大型动物模型中开展磁共振成像引导的颅内给药所独有的经验与能力。

GLP 法规描述了开展非临床研究的最低要求，这些研究用于或拟用于支持 FDA 和美国环境保护局（Environmental Protection Agency, EPA）监管产品的研发或上市许可（Pesticide Programs: Good Laboratory Practice Standards 1983; Nonclinical Laboratory Studies: Good Laboratory Practice Regulations 1978）。1978 年，在大型毒理学实验室——即 Industrial Bio-Test Laboratories 和 Searle——出现欺诈性和草率研究的证据之后，GLP 法规被正式确立为法律。在一个执行不佳的研究实例中，用于配制受试物混合物的方法未经确认，导致混合物不均匀并造成给药不受控制。在其他案例中，研究记录维护不良，报告似乎被伪造：记录为已死亡的动物后来在研究报告中又被报告为存活。调查最终得出结论：毒理学数据不能被视为可供该机构进行关键决策的有效数据，从而使公共卫生面临巨大风险（Baldeshwiler 2003; Bressler 1977）。

为确保数据质量、完整性和可重复性，GLP 法规规定了研究启动、计划、实施、监查和报告的条件。仅举几个通用示例，满足 GLP 法规要求涉及：

#glist([关键试剂（如受试物/对照物）的表征], [可溯源、准确且归档的研究记录], [确立的人员组织架构], [对所有人员进行培训], [书面研究方案，以及设施流程的其他书面方法，并记录任何变更], [独立的监查机构——质量保证部门（quality assurance unit, QAU），其执行检查和审核，以确保设施和法规要求得到满足，且报告准确反映原始数据])

这些要素虽非包罗万象，但却是解决上文所述质量管理需求的关键组成部分。由于实现数据质量也是非法规监管研究的优先事项（因为它是药物开发的基础），因此，调整 GLP 要素并将其作为自愿性质量实践加以应用，是满足质量需求的一种选择。在肯塔基大学，GRP 资源中心率先开发了一种模式，用于指导那些希望加强当前实践、但所开展研究并不要求符合 GLP 的个体研究人员和设施主任。迄今为止，我们的重点是对集中式、共享使用的研究核心设施进行初始评估和持续评估，并对研究受训人员进行培训。我们的质量咨询服务也可应研究人员请求提供，既包括自愿性质量管理咨询，也包括 GLP 需求评估，视设施需求而定。表 1 列出了适用于非法规监管临床前实验室研究和实现质量的部分 GLP 要素。

#subsec("3.5", [挑战])

我们的讨论将聚焦于 GLP 在临床前研究中实现质量的需求与实施方面的适用性和局限性。实施有效的 QMS（尤其是 GLP 法规中所述的质量管理体系）需要满足特定需求，因此应预期增加资源分配，包括时间、人员及相关财政投入。例如，很少有临床前实验室具备按 GLP 标准对受试物/对照品进行表征所需的资源。此外，在大学环境中，非法规监管的运行部门可能与 GLP 基础设施发生交互，这使得 GLP 合规面临更大挑战。而且，复杂的行政关系可能导致难以界定 GLP 组织结构。此外，人员方面的问题包括学术界培训环境固有的高流动性，以及为独立人员开展 QA 职能争取支持，尤其是在 GLP 研究可能并非持续开展的情况下。然而，当高层管理人员重视质量并能够提供支持以满足这些需求时，合规挑战便可减轻。这些独特的 GLP 挑战及支持 GLP 项目的各种选择在文献中已有进一步讨论（Hancock 2002; Adamo et al. 2012, 2014）。可以理解的是，要求符合 GLP 的研究在质量管理组成部分方面没有太大的灵活性。尽管如此，在并未强制要求 GLP 的非法规监管临床前研究中，将 GLP 要素用作模板是一种可行的选择，并且通过聚焦于导致质量不良的主要因素，可大幅降低变异性和不可重复性（Freedman et al. 2015）。需要指出的是，尽管这些自我设定的标准属于非 GLP，但它们仍然具有价值。在资源有限的环境中，从质量连续谱而非全有或全无的角度来思考，可能是解决可重复性问题的更有效模式。

#tableblock("21.1", [总质量成本，表示为失败成本 + 达标成本], table(columns: (0.3100fr, 0.3800fr, 0.3100fr), stroke: none, align: (left + top,),
  table.hline(stroke: 0.9pt),
      table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.0pt)[质量成本（CoQ）中的失败成本]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.0pt)[质量成本（CoQ）中的达标成本]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.0pt)[降低后的总质量成本]],
table.hline(stroke: 0.5pt),
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.0pt)[错误的结果！暂定决策 · 记录保存不一致 · 重复实验！资源利用不当 · 伦理受损（动物、临床标本等的使用） · 利益相关方信心不足 · 错失资助机会（政府/产业界） · 治疗延迟 · 尴尬]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.0pt)[为预防失败而投入（时间 + 资源）：记录标准化，例如制定 SOP 和合适的数据表格 技术与行政程序标准化，例如制定样品处理、记录保留/归档等的 SOP 培训 关键资源的确认——例如标准化参考物质、受试物/对照物的表征、试验系统等 设施 + 流程适用性评估 界定人员组织结构并明确质量管理职责，例如管理者、研究负责人、质量保证 仪器/设备的预防性维护 记录过程偏差 报告标准化 · 为质量评价而投入（时间 + 资源）：审核/检查机制 设备测试 能力评估 评审过程偏差]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.0pt)[可靠的数据！对决策的信心增强 · 透明的记录 + 准确高效的报告流程 · 为生物学探索和拓展研究发现提供更多资源 · 重建利益相关方信心 · 维持并扩大资助机会 · 更高效的药物开发]],
  table.hline(stroke: 0.9pt),
), note: none)

例如，在缺乏独立 QAU 支持的情况下，可在实验室人员之间实施定期同行评审流程，以核实研究记录中是否具备关键的记录保存内容，例如可读性和可追溯性 (Baker 2016b; Adamo et al. 2014)。

#subsec("3.6", [成本])

尽管定义和模型各异，质量成本（cost of quality, CoQ）被描述为与失败以及实现期望质量相关的各项成本之和 (Wood 2007)。借鉴临床实验室中 CoQ 的处理方式作为模板，有助于评估非临床实验室的质量失败成本和质量达成成本 (Berte 2012a; Wood 2007; Carlson et al. 2012; Feigenbaum 1991)。各模型对与研究实验室成本评估相关的质量成本进行了细分，包括预防成本、评价成本、内部失败成本

和外部失败成本。例如，预防质量成本包括质量管理规划、工艺验证、培训、预防性维护和工艺改进措施，而评价成本包括与核实是否达到期望质量相关的成本，如定期能力验证、仪器校准、质量控制和内部检查/审核。预防成本和评价成本均属于质量达成成本的一部分，而内部成本和外部成本则与失败相关，分别发生在产品/服务交付之前或之后。例如，取到受污染的样品而必须重新采集属于内部成本，而召回已发布的结果则属于外部成本 (Berte 2012a)。

在计算临床前研究中的质量失败成本时，以可重复性作为变异/质量的指标，并保守估计不可重复率为 50%，据此推算美国每年的此项成本超过 280 亿美元（Freedman et al. 2015）。值得注意的是，相关分析中指出可重复性的定义缺乏一致意见，它既包括结果的变异，也包括利用现有方法开展重复研究的能力，而这并不意味着不可重复的研究毫无价值（Freedman et al. 2015; Begley and Ellis 2012; Mullard 2011; Ioannidis et al. 2009）。其他失败成本还包括论文撤稿，以及为调查混杂结果和重复实验而耗费的时间和资源，这些资源因而无法用于探讨生物学问题和拓展研究发现（Baker 2016b），最终导致有效疗法的研发延迟（Freedman and Mullane 2017）。质量成本模型还可能包括与质量失败相关的“无形”成本，如错失的机会（Schiffauerova and Thomson 2006）。如前所述，其中一项成本是利益相关方对生物医学研究缺乏信心，以及因结果不可靠而可能错失的机会。质量缺陷还可能对工作场所士气造成不当损害，例如当质量管理过程缺失或过程无效才是真正原因时，缺陷却导致人员受到责备（Berte 2012a）。在实施质量达成措施时，如果质量达成过程被认为是源于对人员能力的不信任，也可能产生无形成本。

来自临床实验室的估算表明，约 35% 的总运营成本与质量成本（CoQ）相关，其中质量成本中的失败部分和达成部分分别占总成本的 25% 和 10%（Menichino 1992）。尽管缺乏针对临床前研究的专项估算，但在该实验室示例中，失败的成本超过了达成的成本。这使得对促进质量的过程（预防、评估）进行投资尤其有价值，因为这些过程通常所需的投资少于质量失败，而且如果有效实施，可通过降低总质量成本来减少失败成本。此外，随着纠正措施和预防措施的实施，与维持有效的质量管理体系相关的成本很可能会随时间推移而下降（Berte 2012a, b）。我们估计，满足 GLP 要求所需的初始实施成本总计为

623,000 美元，为期 3 年。这些与质量达成相关的成本大致可分为三类：(1) 与建立实验室及其他设施操作的书面标准化方法相关的内部员工/行政成本（占成本的 52%）；(2) 评估成本，包括差距分析/外部咨询以及对内部 QA 人员的培训（占成本的 47%）；以及 (3) 设备维护与测试（占成本的 1%）。值得注意的是，这些类别很难在评估、预防质量失败和设备之间严格划分。例如，标准化试剂在用于设备维护活动时用于预防失败，而在用于测试设备时则属于评估活动。人员投入（计入内部员工/行政成本）也跨越多个类别，因为该投入既包括用于标准化设备测试标准（以预防失败）的时间，也包括用于评估对这些标准的符合性的时间（评估）。因此，各类别对总成本的估算贡献可能存在一定弹性。

尽管实施成本较高，但这些成本也带来了新的机会。在我们建立符合 GLP 的基础设施期间及之后，来自产业合同的研究经费增长了 109%，从建立该基础设施之前 6 年的总计 350 万美元增加到随后 6 年的总计 730 万美元。虽然难以直接量化，但由于我们拥有使用制药/医疗器械行业所熟悉的 QM 框架的经验，业界认可度提高，我们的设施合作机会也随之拓宽。正如其他模型所预测的那样（Berte 2012a, b），在建立 QM 框架之后，我们的成本大幅下降。例如，我们每年的维护总成本平均仅占实施总成本的约 9%。维护成本在全部三个类别中均有所降低，但降低最显著的是与评估/外部咨询以及建立 QAU 相关的成本，后者约为初始评估成本的 1%。值得注意的是，我们的初始评估成本旨在完全符合 GLP 法规，涉及物色具有法规专业知识的专门外部顾问并与其合作。在质量需求不涉及 GLP 法规的研究环境中，还可能存在其他选择，包括利用内部人员开展评估活动。

因质量失败而产生的成本难以量化，甚至难以估计；然而，质量失败在研究过程中暴露得越靠后，成本就越高（Campanella 1999）。例如，如果质量失败（在临床前研究中表现为研究结果的变异或不可重复）在发表之后才被发现，则失败的成本最高，需要再次承担全部研究成本（Berte 2012a）。如果已发表的结果被用作其他研究的科学前提，还可能产生额外的无形成本，NIH 已对此领域作了清晰阐述（Collins and Tabak 2014）。因此，在研究过程早期投入资源以承担实现质量的成本（预防和评估），是一项值得的投资，随着时间的推移，可通过降低失败成本来降低 CoQ。用于

开展设备预防性维护/检测的服务/试剂，就是此类质量达成成本的例子。如表 1 所述，GLP 法规描述了若干有助于实现质量的要求，这些要求被纳入 CoQ 的考量之中（Nonclinical Laboratory Studies: Good Laboratory Practice Regulations 1978; Berte 2012a）。

#subsec("3.7", [回报/收益])

简言之，在研究实验室投资质量的主要收益包括挽回因变异或可重复性失败而耗费的资源，如上文所述。这些资源既包括不可重复时重复研究过程所产生的成本，也包括无形的成本：基于坚实的科学前提扩展研究发现时更有把握、重获错失的机会，以及恢复利益相关方的信心。在临床前研究中优先重视质量，有助于形成更透明的研究过程，提高开发疗法的效率，并增进对健康与疾病的理解。如上所述，遵循 GLP 法规等研究标准代价高昂，但通过更早、更便捷地促成互利共赢的产业合作，可能带来竞争优势。弥合转化研究中的这一差距，在学术医疗中心环境中尤为重要，因为这里有独特的机会在能够支持从研究者发起的非临床研究延续至临床试验的框架内，利用学术界独有的专业知识和创新技术平台（Stewart et al. 2016; Hayden 2014; Tuffery 2015; Cuatrecasas 2006）（Adamo et al. 2014; Slusher et al. 2013; Yokley et al. 2017）。

#subsec("3.8", [经验教训/展望])

将质量成本（CoQ）模型应用于当前对不可重复研究相关财务成本的估算，为重新评估现有研究实践提供了令人信服的依据。在学术研究环境中，接触监管指南以及接受更普遍的质量管理培训，作为对研究受训者课程的补充，受到了普遍欢迎，并有可能拓宽职业机会。在培训研讨会之后，我们收到了积极的反馈，特别是关于对研究受训者益处的反馈；一些教师还要求进一步进行个别咨询，以确定质量需求，并在其实验室更好地实施自愿性质量实践。研究人员还表现出不愿在可分配给此类工作的资源有限的情况下实施质量管理体系（QMS）。资深研究人员最初往往只寻求实施满足资助机构/期刊期望的最低要求，这并不少见；不过，我们乐观地认为，随着时间推移，益处将会显现。

怀着这一目标，在我们的咨询过程中，我们重视在实施质量管理流程方面取得的逐步进展，并欢迎反馈以及由研究者发起的、针对质量管理需求的定制化解决方案。这是我们与英国研究核心设施在咨询中采取的方法，目前作为一个持续进行的过程正在推进。

根据我们的经验，显然需要更高层级的行政支持来指导这些集体努力。我们中心早期获得了机构管理层（医学院院长办公室）的支持，以补充初始实施成本。此外，来自研究副校长的持续行政支持在制定质量指标、启动有意义的文化变革以及支持持续实现和评估质量所需的基础设施方面不可或缺。我们相信，我们的 GLP 经验有力地支持了主要资助机构（如 NIH）近期提出的可重复性倡议，因而契合大学领导层与研究人员的共同利益——他们都希望借助自身的研究工作为现有知识体系作出有意义的贡献。

#sec("4", [结论：投资于质量])

在本章中，我们以 ISO 9001 和 GLP 为例，介绍了我们在研究实践中实施质量体系（QMS）的经验，并说明其诸多益处如何超过最初投入的努力。现有的担忧和质量崩塌的证据表明，需要采取协作措施来提升临床前研究的价值。与质量失败相关的成本相当可观，而且往往在研究过程中层层叠加，导致研究成本反复加重，和/或传播错误信息以及基于不可靠结果开展实验。然而，对有效 QMS 的投资可带来可观收益并实现成本的多倍回报——收回失败成本并为科学界拓展机会（见表 2）。总之，尽管在科学界就质量标准达成完全一致并迅速采纳似乎难以实现，但利用已有的通用质量原则和流程不仅是一种可行选择，更是提升质量与可重复性、有效降低质量成本的基石。

#tableblock("21.2", [实施质量管理的主要益处], table(columns: (0.5000fr, 0.5000fr), stroke: none, align: (left + top,),
  table.hline(stroke: 0.9pt),
      table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[实施质量管理的主要益处]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[]],
table.hline(stroke: 0.5pt),
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[更高的效率、可重复性和质量 · 为新 IT 解决方案和敏捷项目管理奠定基础 · 更便于与关注领域相似的其他实验室、平台和基础设施进行交流、交换和比较]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[团队内的开放性、参与度和透明度（建立信任） · 为在全球化数字环境中对高质量期望的未来进行投资]],
  table.hline(stroke: 0.9pt),
), note: none)

#sec-plain([参考文献])

#refs-list(([Adamo JE, Bauer G, Berro M et al (2012) A roadmap for academic health centers to establish good laboratory practice-compliant infrastructure. Acad Med 87(3):279–284. https://doi.org/10.1097/ACM.0b013e318244838a], [Adamo JE, Hancock SK, Bens CM, Marshall M, Kleinert LB, Sarzotti-Kelsoe M (2014) Options for financially supporting GLP and GCLP quality assurance programs within an academic institution. J GXP Compliance 18(1)], [Alič M (2013) ISSUES OF ISO 9001: implementation: improper praxes leading to bureaucracy. Dyn Relatsh Manag J 2(1):55–67. https://doi.org/10.17708/DRMJ.2013.v02n01a05], [Almeida JL, Cole KD, Plant AL (2016) Standards for cell line authentication and beyond. PLoS Biol 14(6):e1002476. https://doi.org/10.1371/journal.pbio.1002476], [Announcement (2013) Reducing our irreproducibility. Nature 496(7446):398. https://doi.org/10.1038/496398a], [Baker M (2016a) 1,500 scientists lift the lid on reproducibility. Nature 533(7604):452–454. https://doi.org/10.1038/533452a], [Baker M (2016b) How quality control could save your science. Nature 529(7587):456–458. https://doi.org/10.1038/529456a], [Baldeshwiler AM (2003) History of FDA good laboratory practices. Qual Assur J 7:157–161. https://doi.org/10.1002/qaj.228], [Begley CG, Ellis LM (2012) Drug development: raise standards for preclinical cancer research. Nature 483(7391):531–533. https://doi.org/10.1038/483531a], [Begley CG, Ioannidis JP (2015) Reproducibility in science: improving the standard for basic and preclinical research. Circ Res 116(1):116–126. https://doi.org/10.1161/CIRCRESAHA.114.303819], [Begley CG, Buchan AM, Dirnagl U (2015) Robust research: institutions must do their part for reproducibility. Nature 525(7567):25–27. https://doi.org/10.1038/525025a], [Berte LM (2012a) The cost of quality. In: Harmening DM (ed) Laboratory management: principles and processes, 3rd edn. D.H. Publishing & Consulting, St. Petersburg, pp 339–359], [Berte LM (2012b) Quality management in the medical laboratory. In: Harmening DM (ed) Laboratory management: principles and processes, 3rd edn. D.H. Publishing & Consulting, St. Petersburg, pp 3–34], [Bressler J (1977) The Bressler report], [Brown SD, Moore MW (2012) Towards an encyclopaedia of mammalian gene function: the international mouse phenotyping consortium. Dis Model Mech 5(3):289–292. https://doi.org/10.1242/dmm.009878], [Brown SDM, Holmes CC, Mallon AM et al (2018) High-throughput mouse phenomics for characterizing mammalian gene function. Nat Rev Genet 19(6):357–370. https://doi.org/10.1038/s41576-018-0005-2], [Campanella J (1999) Principles of quality costs, 3rd edn. American Society for Quality Press, Milwaukee], [Carlson RO, Amirahmadi F, Hernandez JS (2012) A primer on the cost of quality for improvement of laboratory and pathology specimen processes. Am J Clin Pathol 138(3):347–354. https://doi. org/10.1309/AJCPSMQYAF6X1HUT], [Collins FS, Tabak LA (2014) Policy: NIH plans to enhance reproducibility. Nature 505 (7485):612–613], [Cuatrecasas P (2006) Drug discovery in jeopardy. J Clin Invest 116(11):2837–2842. https://doi.org/10.1172/JCI29999], [Feigenbaum AV (1991) Total quality control, 3rd edn. McGraw-Hill, New York], [Freedman S, Mullane K (2017) The academic-industrial complex: navigating the translational and cultural divide. Drug Discov Today 22(7):976–993. https://doi.org/10.1016/j.drudis.2017.03.005], [Freedman LP, Cockburn IM, Simcoe TS (2015) The economics of reproducibility in preclinical research. PLoS Biol 13(6):e1002165. https://doi.org/10.1371/journal.pbio.1002165], [Freedman LP, Venugopalan G, Wisman R (2017) Reproducibility2020: progress and priorities. F1000Res 6:604. https://doi.org/10.12688/f1000research.11334.1], [Fuchs H, Aguilar-Pimentel JA, Amarie OV et al (2017) Understanding gene functions and disease mechanisms: phenotyping pipelines in the German mouse clinic. Behav Brain Res 352:187. https://doi.org/10.1016/j.bbr.2017.09.048], [Gailus-Durner V, Fuchs H, Becker L et al (2005) Introducing the German mouse clinic: open access platform for standardized phenotyping. Nat Methods 2(6):403–404. https://doi.org/10.1038/nmeth0605-403], [Gailus-Durner V, Fuchs H, Adler T et al (2009) Systemic first-line phenotyping. Methods Mol Biol 530:463–509. https://doi.org/10.1007/978-1-59745-471-1\_25], [Gunn W (2014) Reproducibility: fraud is not the big problem. Nature 505(7484):483. https://doi. org/10.1038/505483b], [Hancock S (2002) Meeting the challenges of implementing good laboratory practices compliance in a university setting. Qual Assur J 6:15–21. https://doi.org/10.1002/qaj.165], [Hayden EC (2014) Universities seek to boost industry partnerships. Nature 509(7499):146. https://doi.org/10.1038/509146a], [Hrabe de Angelis M, Nicholson G, Selloum M et al (2015) Analysis of mammalian gene function through broad-based phenotypic screens across a consortium of mouse clinics. Nat Genet 47 (9):969–978. https://doi.org/10.1038/ng.3360], [Ioannidis JP (2005) Why most published research findings are false. PLoS Med 2(8):e124. https://doi.org/10.1371/journal.pmed.0020124], [Ioannidis JP, Polyzos NP, Trikalinos TA (2007) Selective discussion and transparency in microarray research findings for cancer outcomes. Eur J Cancer 43(13):1999–2010. https://doi.org/10.1016/j.ejca.2007.05.019], [Ioannidis JP, Allison DB, Ball CA et al (2009) Repeatability of published microarray gene expression analyses. Nat Genet 41(2):149–155. https://doi.org/10.1038/ng.295], [Karp NA, Meehan TF, Morgan H et al (2015) Applying the ARRIVE guidelines to an in vivo database. PLoS Biol 13(5):e1002151. https://doi.org/10.1371/journal.pbio.1002151], [Kilkenny C, Browne W, Cuthill IC, Group NCRRGW et al (2010) Animal research: reporting in vivo experiments: the ARRIVE guidelines. J Gene Med 12(7):561–563. https://doi.org/10.1002/jgm.1473], [Landis SC, Amara SG, Asadullah K et al (2012) A call for transparent reporting to optimize the predictive value of preclinical research. Nature 490(7419):187–191. https://doi.org/10.1038/nature11556], [Maier H, Lengger C, Simic B et al (2008) MausDB: an open source application for phenotype data and mouse colony management in large-scale mouse phenotyping projects. BMC Bioinf 9:169. https://doi.org/10.1186/1471-2105-9-169], [Maier H, Schutt C, Steinkamp R et al (2015) Principles and application of LIMS in mouse clinics. Mamm Genome 26(9–10):467–481. https://doi.org/10.1007/s00335-015-9586-7], [McNutt M (2014) Journals unite for reproducibility. Science 346(6210):679], [Menichino T (1992) A cost-of-quality model for a hospital laboratory. MLO Med Lab Obs 24 (1):47–48, 50], [Mullard A (2011) Reliability of 'new drug target' claims called into question. Nat Rev Drug Discov 10(9):643–644. https://doi.org/10.1038/nrd3545], [Nath SB, Marcus SC, Druss BG (2006) Retractions in the research literature: misconduct or mistakes? Med J Aust 185(3):152–154], [Nonclinical Laboratory Studies: Good Laboratory Practice Regulations (1978) 21CFR 58. Federal register], [Pesticide Programs: Good Laboratory Practice Standards (1983) 40 CFR 160. Federal register], [Pusztai L, Hatzis C, Andre F (2013) Reproducibility of research and preclinical validation: problems and solutions. Nat Rev Clin Oncol 10(12):720–724. https://doi.org/10.1038/nrclinonc.2013.171], [R Core Team (2013) R: a language and environment for statistical computing. R Foundation for Statistical Computing, Vienna], [Raess M, de Castro AA, Gailus-Durner V et al (2016) INFRAFRONTIER: a European resource for studying the functional basis of human disease. Mamm Genome 27(7–8):445–450. https://doi. org/10.1007/s00335-016-9642-y], [Schiffauerova A, Thomson V (2006) A review of research on cost of quality models and best practices. 23(6):647–669. Int J Qual Reliab Manag https://doi.org/10.1108/02656710610672470], [Slusher BS, Conn PJ, Frye S, Glicksman M, Arkin M (2013) Bringing together the academic drug discovery community. Nat Rev Drug Discov 12(11):811–812. https://doi.org/10.1038/nrd4155], [Stewart SR, Barone PW, Bellisario A et al (2016) Leveraging industry-academia collaborations in adaptive biomedical innovation. Clin Pharmacol Ther 100(6):647–653. https://doi.org/10.1002/cpt.504], [Taussig MJ, Fonseca C, Trimmer JS (2018) Antibody validation: a view from the mountains. New Biotechnol 45:1. https://doi.org/10.1016/j.nbt.2018.08.002], [Tenner E (2018) The efficiency paradox. Alfred a. Knopf, New York], [Tuffery P (2015) Accessing external innovation in drug discovery and development. Exp Opin Drug Discov 10(6):579–589. https://doi.org/10.1517/17460441.2015.1040759], [van Noorden R (2011) Science publishing: the trouble with retractions. Nature 478(7367):26–28. https://doi.org/10.1038/478026a], [Wood DC (2007) The executive guide to understanding and implementing quality cost programs: reduce operating expenses and increase revenue. The ASQ quality management division economics of quality book series. ASQ Quality Press, Milwaukee], [Yokley BH, Hartman M, Slusher BS (2017) Role of academic drug discovery in the quest for new CNS therapeutics. ACS Chem Neurosci 8(3):429–431. https://doi.org/10.1021/acschemneuro.7b00040],))

#oa-note()
