#import "../template.typ": *
#import "../figures.typ": *

#chap(1, [非 GxP 研究环境中的质量])

#byline([Sandrine Bongiovanni, Robert Purdue, Oleg Kornienko, and René Bernard])

#affil-note(([S. Bongiovanni (\*)], [Quality Assurance, Novartis Institutes for BioMedical Research (NIBR), Novartis Pharma AG,], [Basel, Switzerland], [e-mail: sandrine.bongiovanni\@novartis.com], [R. Purdue], [Information and Compliance Management, Novartis Institutes for BioMedical Research Inc.,], [Cambridge, MA, USA], [e-mail: robert.purdue\@novartis.com], [O. Kornienko], [External Services Quality Assurance, Novartis Institutes for Biomedical Research, Cambridge, MA,], [USA], [e-mail: oleg.kornienko\@novartis.com], [R. Bernard], [Department of Experimental Neurology, Clinic of Neurology, Charité Universitätsmedizin, Berlin,], [Germany], [e-mail: rene.bernard\@charite.de],))

#chap-outline((([1], [为什么研究需要质量标准？]), ([2], [在研究领域实施质量标准前需考虑的关键要点]), ([2.1], [在研究领域实施 GxP 标准还是非 GxP 标准？]), ([2.1.1], [多样化的质量思维]), ([2.2], [资源约束]), ([3], [非 GxP 研究标准基础]), ([3.1], [数据完整性原则：ALCOA+]), ([3.2], [研究质量体系核心要素]), ([3.2.1], [管理与治理]), ([3.2.2], [安全的研究记录与数据管理]), ([3.2.3], [方法与分析方法的确认]), ([3.2.4], [材料、试剂与样本管理]), ([3.2.5], [设施、设备与计算机化系统管理]), ([3.2.6], [人员与培训记录管理]), ([3.2.7], [外包/外部合作]), ([3.3], [基于风险与基于原则的质量体系评估方法]), ([4], [业界如何向前推进？]), ([4.1], [促进质量文化]), ([4.1.1], [提高科学家的意识、培训与指导]), ([4.1.2], [为员工赋能]), ([4.1.3], [对支持研究质量的行为给予激励]), ([4.1.4], [促进积极的错误文化]), ([4.2], [建立公认的研究质量标准：IMI 计划——EQIPD]), ([4.3], [资助方计划提升可重复性与透明度]), ([5], [结论]),))

#abstract-box[
近年来，越来越多的证据表明，生命科学研究在可重复性和数据质量方面存在不足。这就需要在不断演变的非 GxP 研究环境中建立有效的体系来提升数据完整性。本章阐述了在产业界和学术界成功实施研究质量标准所需考虑的关键要素。所提出的质量标准以数据完整性原则和良好研究实践为基础，并包含大多数实验室共有的基本质量体系要素。在此，我们提出一种务实且基于风险的质量体系及相应的评估流程，以便在充分利用资源的同时，确保实验结果的可重复性和数据质量。
]

#kw-line[ALCOA+ 原则 · 数据完整性 · 数据质量 · EQIPD · 欧洲临床前数据质量计划 · 欧盟创新药物计划 · 实验结果 · 良好研究实践 · IMI · 非 GxP 研究环境 · 质量文化 · 可重复性 · 研究质量标准 · 研究质量体系 · 基于风险的质量体系评估 · 透明度]

#sec("1", [为什么研究需要质量标准？])

过去几十年间，众多新技术与科学创新引发了药物发现与开发模式的转变。基因组学和遗传学技术的进步为个体化医疗打开了大门。基因疗法和靶向疗法可能使遗传病患者有机会过上正常生活。例如，腺相关病毒（如 AAV9）目前正被用于开发针对确诊为脊髓性肌萎缩症（SMA）新生儿的新疗法（Mendell et al. 2017; Al-Zaidy et al. 2019）。同样，成簇规律间隔短回文重复序列（CRISPR）（Liu et al. 2019）或蛋白降解靶向嵌合体（PROTACs）（Caruso 2018）的应用正在推动新型癌症疗法的开发。数字化、机器学习和人工智能（AI）（Hassanzadeh et al. 2019）的更广泛应用与这些技术相结合，将彻底改变药物发现和临床研究设计，并加速药物开发（Pangalos et al. 2019）。

世界各地的监管机构正密切关注这些突破性的科学进展和药物开发变革。他们在评估创新药物的巨大前景的同时，也对潜在的安全风险、伦理和环境问题提出了疑问。因此，新的伦理法律和法规不断出台，以期在不减缓创新步伐的前提下降低风险。例如，英国《人体组织法》于 2006 年生效，随后瑞士《人类研究法》于 2014 年 1 月生效（Swiss-Federal-Government, Effective 1 January 2014）；欧盟《通用数据保护条例》（No.679/2016，GDPR）于 2018 年 5 月 25 日生效（EMA 2018a）；药物基因组学良好实践指南自 2018 年 9 月起生效（EMA 2018b）。

EMA《面向 2020 年的网络战略》（EMA 2015）即体现了这一点，该战略旨在既促进创新，又更好地理解相关风险，从而更快地为患者提供安全、新颖的上市药物或治疗手段。

这种不断演变的研究与监管环境，再加上许多其他新挑战，例如激进的专利诉讼案件、新分子实体（NME）获批与报销的负担日益加重、充满挑战的市场动态以及巨大的社会压力，迫使制药业对其研发模式进行根本性变革（Gautam and Pan 2016）。作为回应，大多数制药公司重新聚焦于产品组合管理，收购有前景的生物技术公司，并与学术界建立研究合作（Palmer and Chaguturu 2017）。其目标是加快药物开发，从而为患者和客户提供新药和新疗法。因此，从研究向药物开发的转化应当更加高效。为此，稳健的数据质量、数据完整性和可重复性变得至关重要，而在整个价值链中培育质量文化也成为关键所在。事实上，尽管许多药物开发领域早已采用各种良好实践（GxP）标准和指南，但发现与早期开发却尚无公认的质量标准予以规范。反过来说，发现活动必须遵守诸多法规，例如生物安全、受控物质和数据隐私方面的规定；因此，非 GxP 研究确实存在风险暴露的可能。

为了降低这些新出现的风险并加快药物开发，一些制药公司决定基于良好科学实践和数据完整性，制定自己的内部研究质量标准（RQS），以促进稳健的科学研究和数据质量。RQS 的基础是 WHO 的《基础生物医学研究中的质量实践》（WHO 2005，于 2001 年首次发布），以及英国研究质量协会 RQA 于 2006 年发布、并于 2008 年和 2014 年修订的《非监管研究质量研究指南》（RQA-Working-Party-on-Quality-in-Non-Regulated-Research 2014）。

学术研究机构和实验室与其制药业同行一样致力于良好科学实践，但大多在没有明确标准的情况下运作。许多大学要求其科学家对良好科学实践负责，而这些实践主要侧重于防范不端行为和营造协作环境。学术产出以发表数量来衡量，且常常发表在知名期刊上。学术界将稿件同行评审视为主要的质量控制要素。在过去十年中，生物医学领域的重复与可重复性危机暴露了学术界和制药业在研究规划与实施方面存在的严重质量问题。学术界应对危机的措施包括公开透明度措施，如预注册、开放获取发表和开放数据（Kupferschmidt 2018; Levin et al. 2016）。

可重复性危机取决于实验设计质量及其所产生数据的质量欠佳；作为其结果，质量管理如今迎来了被引入学术生物医学界的历史性契机。这一体系将公开性和透明度作为质量保证的关键要素（Dirnagl et al. 2018）。

#sec("2", [在研究领域实施质量标准前需考虑的关键要点])

#subsec("2.1", [在研究领域实施 GxP 标准还是非 GxP 标准？])

在发现阶段和早期开发阶段开展的许多活动并非按照 GxP 标准进行，但需要符合多项法规要求。因此，实施早期阶段质量标准有助于弥合这一差距并降低风险敞口。一个简单的解决方案是对所有研究活动应用良好实验室规范（GLP）标准，以弥合质量标准方面的差距。

经典的 GxP 标准往往是被动产生的，源于损害人类健康的灾难性事件和严重的不当行为。例如，GLP 起源于 20 世纪 70 年代初，当时美国食品药品监督管理局（FDA）指出了美国临床前研究中的若干合规性问题，如对照动物与受试动物的错误识别、隐瞒科学发现、数据捏造、死亡动物替换以及受试动物给药错误。这些案例凸显了在研究规划和实施中更好地控制安全性数据以降低风险的必要性，从而既提高数据可靠性，又保护研究参与者的生命。因此，FDA 制定了 GLP 法规，该法规于 1979 年 6 月 20 日生效。FDA 还启动了生物研究监测计划（BIMO），旨在对非临床实验室进行常规检查和数据审查，以评估其是否符合 FDA GLP 法规要求（FDA 1979）。此后，经济合作与发展组织（OECD）在欧洲推出了其 GLP 法规。每个将 GLP 纳入本国法律的国家，往往会在其 GLP 实施中增加一些特殊规定。

受监管的研究直接提供支持患者安全的数据，是 GLP 得到最成功实施以确保监管批准所需数据完整性和可靠性的研究领域之一。经认可的监管研究实验室雇用持续接受培训的人员，按照规定的标准操作规程（SOP）主要执行常规分析。监管活动由质量保证小组进行系统性审查/审核，并由监管机构进行检查。因此，制定和维护 GLP 标准需要研究实验室和监管机构双方的资源投入。

相比之下，早期发现研究很少产生直接影响人类健康的结果。因此，发现活动的范围可能并不要求实施 GxP 标准（Hickman et al. 2018）。然而，发现科学将受益于最佳科学实践和质量标准的使用，以增强研究的稳健性和有效性，并主动达到合规要求。许多发现实验室（无论设在学术界、小型生物技术公司还是企业中）使用前沿技术，不断开发新方法，并需要 GxP 标准所不能提供的灵活性。此外，当资源有限时（学术界往往如此），实施 GxP 标准常常难以承受。另外，政府监督还会增加监管机构一方的负担，

the part of the regulatory agencies to come up with specific regulations, check documentation and perform additional inspections.

因此，不将 GxP 法规扩展至非 GxP 研究的主要论据是：这会扼杀研究人员的创造力、减缓创新，并严重限制早期发现研究。务实、基于风险且以科学为驱动的质量标准可以契合发现活动的范围及这一研究活动的要求，在节省资源的同时确保数据完整性。

#subsubsec("2.1.1", [多样化的质量思维])

研究质量标准的制定与实施能否成功，首先取决于对 GxP 组员工和非 GxP 研究人员心态的理解。

在常规科研中开展成熟且经过验证的常规检测方法的有经验的 GxP 科学家，通常能够一贯而直接地应用标准。此类 GxP 领域的风险已得到相当充分的理解，且须遵循的法规规则（predicate rules）适用。GxP 研究人员习惯于接受审核和监管检查。质量保证部门通常对这类活动进行严格审查，并帮助确保研究文档可供检查。

在早期发现阶段，质量专业人员的监督可能较为宽松。科学家可能对审核或检查不太熟悉。因此，许多制药公司已实施了明确的内部研究指南，一些大学也设立了专门团队，既确保数据完整性，又开展科学家培训。

学术研究人员在类似于工业界非 GxP 研究的实验室条件下开展工作，并一致致力于产出高质量数据。学术机构和资助方均要求在研究项目结束后将研究数据保存至少 10 年，其中许多要求旨在支持科学发表。然而，除实验室记录本之外，对文档记录的要求各不相同；尽管如今大多数数据以数字格式创建和保存，但大多数大学的实验室记录本仍为纸质格式。不过，学术研究实验室的文档记录实践正在缓慢调整：电子实验记录本日益普及（Dirnagl and Przesdzing 2016），越来越多的机构愿意为其研究人员承担许可费用（Kwok 2018）。学术界的另一类利益相关方是资助方，他们已收紧申请阶段的要求。资助申请应包含数据管理计划，说明收集、保存数据并确保其公开获取的流程。这些令人鼓舞的进展可能标志着学术生物医学研究中文档记录质量标准开始出现。

#subsec("2.2", [资源约束])

制定与阶段相适应的标准既复杂又耗时耗力，这类标准在运用确保文档记录质量和数据完整性的最佳实践的同时，为创新与创造力留出足够灵活性。因此，要成功实施并维持研究质量标准，持续的高层管理支持以及质量专业人员与研究团队之间的紧密合作都必不可少。

具备正确质量文化/心态的研究团队，可能对质量组织的投入需求较少。

虽然这些要求在制药环境中相对容易实施，但当前的学术研究环境存在诸多障碍：学术机构通常将数据完整性的责任移交给主要研究者。虽然许多大学设有质量保证办公室，但其职责范围可能仅限于教学质量而非学术研究。内部和外部资金来源并不总能支持维持一个可持续的质量保证架构，而这一架构对于实现包括稳健性、可重复性和数据完整性在内的研究质量特征而言是必需的（Begley et al. 2015）。不过，越来越多的学术界正加大力度解决研究质量问题。

#sec("3", [非 GxP 研究标准基础])

无论在受监管还是非受监管环境中，任何质量标准的基础都是基于数据完整性原则的良好记录规范，即 ALCOA+。因此，非 GxP 研究标准应侧重于数据完整性和研究可重复性。其应用的严谨程度和频率需要根据所适用的研究阶段进行调整：在早期发现阶段，重点在于创新、知识产权保护和数据完整性。相比之下，许多其他要素必须始终如一地实施，例如在非临床验证性活动中的稳健方法验证、设备确认，或在临床方案探索性目标和早期开发中的临床样本分析。

#figcetz("1.1", [ALCOA+ 数据完整性原则及其与质量体系核心要素的关系。], cetz-figs.a1, width: 82%)

#subsec("3.1", [数据完整性原则：ALCOA+])

确保整个生命周期内数据完整性的基本原则通常以首字母缩略词“ALCOA”而闻名。Stan Woollen 于 20 世纪 90 年代初在美国执法办公室工作时首次引入了这一首字母缩略词。他在介绍 GLP 和 FDA 的整体 BIMO 计划时，用它来记忆数据质量的五个关键要素（Woollen 2010）。此后，QA 专业人员通常使用首字母缩略词 ALCOA 来讨论数据完整性。后来，从良好自动化生产实践（GAMP）指南“A Risk-Based Approach to GxP Complaint Laboratory Computerized Systems”（良好自动化生产实践论坛 2012）中提取的另外四个要素补充完整了这套完整性原则（ALCOA+）。ALCOA+ 由一组原则组成，这些原则是任何质量标准的基础：

#tableblock("1.1", [ALCOA 原则（ALCOA+ 的第一部分）], table(columns: (0.2700fr, 0.7300fr), stroke: none, align: (left + top,),
  table.hline(stroke: 0.9pt),
      table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[原则]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[含义]],
table.hline(stroke: 0.5pt),
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[可归属]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[数据的来源可被识别：记录由谁/何时创建，以及由谁/何时/为何更改]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[清晰可读]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[信息清楚可读。换言之，记录内容全面且易于理解，无需特定的软件或知识]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[同步记录]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[信息在数据产生和/或事件观察到时即被记录下来]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[原始]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[源信息可获得，并以其原始形式保存]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[准确]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[无差错，且任何编辑均须有记录的修订]],
  table.hline(stroke: 0.9pt),
), note: none)


补充要素：以下是 ALCOA+ 原则的补充要素。


#tableblock("1.2", [ALCOA+ 原则的附加要素], table(columns: (0.2700fr, 0.7300fr), stroke: none, align: (left + top,),
  table.hline(stroke: 0.9pt),
      table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[原则]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[含义]],
table.hline(stroke: 0.5pt),
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[完整（Complete）]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[所有数据均被记录，包括所进行的重复或再分析]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[可获取（Available）]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[数据在记录整个生命周期内的任何时间均可供审阅或审计，并可被访问]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[一致（Consistent）]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[持续采用统一的记录流程]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[持久（Enduring）]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[数据在其整个生命周期内均得以保存并可检索]],
  table.hline(stroke: 0.9pt),
), note: none)

为确保数据完整性并符合 ALCOA+ 原则，所有科学实践与管理实践都应支撑 RQS。该标准需要包含一组可适用于各类研究的基本质量体系要素，并以基于风险和灵活的方式加以应用。至少应包含以下要素。

#subsec("3.2", [研究质量体系核心要素])

#subsubsec("3.2.1", [管理与治理])

管理层的支持对于确保资源分配至关重要，以实施、维护并持续改进流程，从而确保持续符合 RQS。应明确界定角色与职责，并对科学家进行相应培训。还应实施由质量保证（QA）和/或科学家本人开展的常规质量体系评估。

#subsubsec("3.2.2", [安全的研究记录与数据管理])

科学家应遵循 ALCOA+ 原则记录其研究活动，其方式应能够实现可重复性，并便于对所有活动进行直接的数据重建。数据管理流程应确保数据的长期安全性和便捷的数据检索。

#subsubsec("3.2.3", [方法与分析方法的确认])

方法和关键研究流程应得到一致的记录，并可供开展该活动的研究人员使用。应预先定义分析方法的接受/拒绝标准。研究应设计良好，以具备统计学意义。应开展常规质量控制（QC）以及有记录的研究活动与结果同行评议，以确保良好的科学质量与可靠性。方法的任何变更均应予以记录。

#subsubsec("3.2.4", [材料、试剂与样本管理])

研究材料、试剂和样本应适合其预期用途，并应以一种能够使用具有相同特性的等效物品实现研究可重复性的方式加以记录。其完整性应在其整个生命周期内直至处置时均得到保持，处置应符合既定的法规或指南。研究样本应加贴标签，以便于追溯并标示储存条件。

#subsubsec("3.2.5", [设施、设备与计算机化系统管理])

研究设施应适合其研究活动的目的，并提供安全可靠的工作环境。实验室中使用的研究设备和计算机化系统应适合所承担的任务并正常运行。理想情况下，其访问应仅限于受过培训的用户，并应维护活动日志以提高数据可追溯性。

#subsubsec("3.2.6", [人员与培训记录管理])

研究人员应具备相应能力，并接受培训以有效且安全地履行其研究职能。理想情况下，在工业环境中，应维护人员和培训记录并可供审查。

#subsubsec("3.2.7", [外包/外部合作])

RQS 应适用于内部和外部活动（由其他内部团队、外部研究中心、学术实验室或服务提供商开展的活动）。在与组织外部的研究团队开始任何研究工作之前，应签署同意遵守 RQS 要求的协议。建议对外部合作伙伴的质量体系进行评估和确认，并应以基于风险的方式开展（Volsen et al. 2014）。

#subsec("3.3", [基于风险与基于原则的质量体系评估方法])

基于风险和基于原则的方法是生物制药行业的标准质量实践，旨在平衡资源、业务需求与流程负担，从而最大化评估的影响。基于风险的方法本质上是一种在大量服务提供商中对评估频率和评估类型（远程、现场）进行优先排序的明智之举。

基于原则的趋势反映了一个事实：在一个快速发展的领域中，可能无法预见并以规定性方式应对层出不穷的新兴细微问题和挑战。细胞与基因治疗（如 CAR-NK 和 CAR-T）、数字医学、复杂的药物/器械接口以及新型生物标志物类别，只是近期要求具备灵活且创新质量思维的一些例子：

#glist([CAR-NK 与 CAR-T 免疫肿瘤治疗就是一个例子，患者接受自身或供者经改造的细胞进行治疗。多种标准和法规适用。研究人员在医院环境中，结合良好临床实践（GCP）与良好组织实践（GTP）的若干章节开展实验（Tang et al. 2018a, b）。], [数字疗法是另一类新兴生物制药（Pharmaceuticalcommerce.com 2019）。开发者利用可穿戴医疗设备、人工智能和云计算方面的知识，来提升传统化学药或生物药的有效性，或创造独立的疗法。随着软件成为治疗的一部分，它带来了一系列非传统的质量挑战，例如卫生监管机构的预认证、软件更新的管理，以及患者使用自身设备时的隐私问题。])

对于上述例子，重要的是遵循 ALCOA+ 原则，因为没有单一的质量标准能够涵盖所有需求。

由于质量在本质上是一项服务于研究人员和业务需求的支撑职能，因此在计算总体评分时，需要将传统质量风险因素一并纳入考虑。

可利用以下示例构建一个简单的 3 × 4 失效模式与效应分析（FMEA）式风险矩阵：

假设：

#tableblock("1.3", [3 × 3 风险评分矩阵示例（风险评分 = 严重性 × 可能性）], table(columns: (0.3400fr, 0.2200fr, 0.2200fr, 0.2200fr), stroke: none, align: (left + top,),
  table.hline(stroke: 0.9pt),
      table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[风险因素]], table.cell(colspan: 3, fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[严重性]],
      table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[低]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[中]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[高]],
table.hline(stroke: 0.5pt),
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[质量 1]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[1]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[3]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[9]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[质量 2]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[1]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[3]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[9]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[业务 1]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[1]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[3]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[9]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[业务 2]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[1]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[3]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[9]],
  table.hline(stroke: 0.9pt),
), note: none)

#glist([一家制药公司希望使用外部服务提供商，并处理编码的人体组织，这在瑞士和英国等多个国家属于法律监管的活动：], [质量风险因素 1。严重程度为中等。], [该实验室此前已接受该制药公司的质量保证部门审核，并在数据安全性和完整性方面发现了差距。该实验室已采取整改措施来弥补这些差距：], [质量风险因素 2。严重程度为高。], [计划开展的活动将使用一种成熟的方法，该制药公司需要将该方法转移至瑞士实验室。由于该方法需要交接，风险为中等：], [业务风险因素 1。严重程度为中等。], [实验室生成的数据日后可能用于新药临床试验申请（Investigational New Drug，IND）。这属于申报关键项，并将提交至监管机构。], [业务风险因素 2。严重程度为高。])

该风险矩阵在质量与业务两个维度之间保持平衡。最终业务风险按两个业务构成项的严重程度评分之积计算，例如中 × 高 = 3 × 9 = 27。质量风险以同样方式计算。

#figcetz("1.2", [质量风险矩阵示意：纵轴为质量风险，横轴为业务风险，用于权衡质量与业务双重风险并确定风险等级。], cetz-figs.a2, width: 78%)

#sec("4", [业界如何向前推进？])

研究可重复性的改善不仅关乎流程实施，也关乎促进质量文化。研究界需要齐心协力，构建统一且被认可的研究质量文化，提供工具、指南和政策，以确保数据质量和研究可重复性。

#subsec("4.1", [促进质量文化])

与建立质量文化相比，通过流程来构建体系可能要容易得多。目标往往围绕成本、速度和生产效率来设定。但是，在不良流程和低质量条件下工作的代价又是什么呢？

《牛津词典》将文化定义为“某一特定民族或社会的思想、习俗和社会行为”，将质量定义为“某事物相对于同类其他事物所衡量的标准；某事物卓越的程度”（Oxford-Dictionary 2019）。那么，有哪些构成要素可以

使研究界建立起强大的质量文化，又有哪些要素能够影响科学家的行为，使其致力于追求卓越的研究？

#subsubsec("4.1.1", [提高科学家的意识、培训与指导])

为了踏上质量之旅，研究人员应当理解拥抱稳健质量所带来的益处：

第一项益处：帮助确保其持续成功 卓越的科学可以带来专利、发表论文、关键的产品组合管理决策、科学进展和药物申报。稳健的流程使研究人员处于持续成功的位置，维护其科学信誉，并使其能够例如在诉讼中为自己的专利辩护、做出正确决策、回答监管机构的问题。

第二项益处：服务患者并推进科学知识 研究人员的主要关注点——也是激发其创新和前进的动力——是推进科学知识并发现新通路、新药物和新疗法。高效的流程可提高研究有效性并带来科学发现。数据完整性为良好的科学、药物安全性以及面向患者和客户的产品与疗法开发提供支持。

一旦意识得到提高，研究人员就需要接受关于基本记录流程和良好科学实践的培训，以确保数据完整性和质量。还应针对适用于其特定活动（如人体组织使用、天然产物、药物基因组学活动）的新指南、新流程和新法规开展有针对性的培训。

#subsubsec("4.1.2", [为员工赋能])

让研究人员参与进来的最佳方式是赋予他们权力，使其能够进行一些改进流程和体系的变革。这些变革需要被记录下来、切合目的，并在由高级管理层管理和治理的质量框架内加以组织。管理者应当以身作则，拥抱质量文化的变革，并在研究规划或实验室会议期间与员工更多互动。他们还应当鼓励人们在发现结果不准确或潜在造假时敢于发声。

#subsubsec("4.1.3", [对支持研究质量的行为给予激励])

可以通过为与质量目标相一致的某些行为提供适当激励，来培育一种强调研究质量的文化。此类激励可以采取晋升、金钱奖励或公开表彰的形式。设立确保数据完整性的最佳实践奖可以作为一个起点。并非所有激励都必须长期维持。有些激励仅需用于引入或改变某种做法。激励使采纳情况得以衡量，而机构内部越显而易见的激励，其覆盖面越广。某种激励的有效性存在很大差异。问卷是查明哪些激励

对特定目标研究人群有效的一种有用工具。任何不能促进质量的激励都需要由管理层进行严格评估 (Lesmeister 2018; Finkel 2019)。

#subsubsec("4.1.4", [促进积极的错误文化])

“人非圣贤，孰能无过”，无论采取何种预防措施，任何研究实验室环境中都会发生错误。然而，可以防止错误再次发生，并将其作为质量保证和风险管理的教学范例。为此，领导者需要营造一种积极的错误文化，崇尚学习而不惩罚已报告的错误。匿名报告的可能性是建立群体信任的关键要素，从而使错误报告不用于指责和羞辱。接下来，需要与实验室人员一起对所报告的错误进行有引导的讨论，并对可能的后果展开探讨。这种群体努力赋予实验室工作人员以能力，并使他们成为解决方案的一部分。

一个管理错误的系统示例是免费的“实验室严重事件与错误报告系统”（Laboratory Critical Incident and Error Reporting System，LabCIRS）软件，它能够匿名记录所有事件并对其进行分析、讨论和沟通 (Dirnagl and Bernard 2018)。

#subsec("4.2", [建立公认的研究质量标准：IMI 计划——EQIPD])

大型制药公司、服务提供商和学术界面临着相同的挑战。他们需要管理预算和产品组合，保持公信力，并为客户和患者服务。研究可重复性、准确性和完整性对所有人都有益。2017 年 10 月，首个关于质量的创新药物计划（Innovative Medicines Initiative，IMI 2008）项目启动，名为欧洲临床前数据质量计划（European Quality In Preclinical Data，EQIPD 2017）。EQIPD 是一个为期 3 年的项目，由欧盟创新药物计划（IMI 2008）和欧洲制药工业协会联合会（EFPIA）共同资助。

制药公司和学术界携手促进质量文化，并制定一项“统一的非 GxP 研究质量标准”，预计将于 2020 年发布 (Steckler et al. 2018; Macleod and Steckler 2019)。

该项目的目标是建立最佳实践，主要针对临床前神经科学领域，但也适用于整个非 GxP 研究，并在制药行业内部加以协调统一，以提高发现性研究和探索性研究中的数据质量与可重复性。EQIPD 成员正在共同努力，开发简单且可持续的解决方案，以促进稳健的研究质量体系的实施，并扩展关于解决稳健性和质量所必需原则的知识。

#subsec("4.3", [资助方计划提升可重复性与透明度])

NIH 首先提议就结果可重复性与透明度以及良好的实验设计实施强制性培训。自 2019 年起，NIH 的研究资助申请必须包含涉及可重复性、严谨性和透明度的内容。申请必须包含确保稳健且无偏倚的实验设计、方法学、分析、结果解读和报告的措施。应考虑更相关的生物学模型，并应审查申请所依据的既往研究的严谨性。NIH 要求出版商更多地参与其中，促进同行评议和数据披露。此外，鼓励整个研究界携手合作，以提高研究的可重复性（National-Institutes-of-Health-NIH 2019）。

欧洲资助方也旨在提高可重复性，主要途径是提高透明度并公开研究结果数据。以实现该目标最著名的欧盟项目是欧洲开放科学云（European Open Science Cloud，EOSC 2018）。EOSC 的一个关键特征是所共享数据符合 FAIR 原则：可发现、可访问、可互操作和可重复使用（Wilkinson et al. 2016, 2019）。在国家资助方层面，也出现了更多专门针对非 GLP 研究中科学严谨性和稳健性的资助申请征集（German-Federal-Ministry-of-Education-and-Research 2018）。

#sec("5", [结论])

总之，制药公司、服务提供商与学术界之间的战略合作对于帮助建立研究中的质量文化和质量标准至关重要，这有助于提高研究可重复性和数据完整性。由于资源往往有限，结合基于风险方法的务实质量体系可弥补差距，并主动应对不断变化、持续扩展质量预期的监管环境。

#sec-plain([参考文献])

#refs-list(([Al-Zaidy S, Pickard AS, Kotha K, Alfano LN, Lowes L, Paul G, Church K, Lehman K, Sproule DM, Dabbous O, Maru B, Berry K, Arnold WD, Kissel JT, Mendell JR, Shell R (2019) Health outcomes in spinal muscular atrophy type 1 following AVXS-101 gene replacement therapy. Pediatr Pulmonol 54(2):179–185], [Begley CG, Buchan AM, Dirnagl U (2015) Robust research: institutions must do their part for reproducibility. Nature 525(7567):25–27], [Caruso C (2018) Arvinas, pfizer team up on PROTACs. Cancer Discov 8(4):377–378], [Dirnagl U, Bernard R (2018) Errors and error management in biomedical research. In: Hagen JU (ed) How could this happen? Managing errors in organizations. Springer, Cham, pp 149–160], [Dirnagl U, Przesdzing I (2016) A pocket guide to electronic laboratory notebooks in the academic life sciences. F1000Res 5:2], [Dirnagl U, Kurreck C, Castanos-Velez E, Bernard R (2018) Quality management for academic laboratories: burden or boon? Professional quality management could be very beneficial for academic research but needs to overcome specific caveats. EMBO Rep 19(11):e47143], [EMA (2015) Eu-medicines-agencies-network-strategy-2020-working-together-improvehealth. https://www.ema.europa.eu/documents/other/eu-medicines-agencies-network-strategy-2020-working-together-improve-health\_en.pdf. Accessed 24 May 2019], [EMA (2018a) General data protection regulation. Directive 95/46/EC. https://eur-lex.europa.eu/legal-content/EN/TXT/PDF/?uri=CELEX:32016R0679. Accessed 24 May 2019], [EMA (2018b) Guideline on good pharmacogenomic practice (EMA/CHMP/718998/2016). http://www.ema.europa.eu/docs/en\_GB/document\_library/Scientific\_guideline/2018/03/WC500245944.pdf. Accessed 24 May 2019], [EOSC (2018) European Open Science Cloud (EOSC). https://www.eosc-portal.eu/. Accessed 24 May 2019], [EQIPD (2017) European quality in preclinical data. https://quality-preclinical-data.eu/. Accessed 24 May 2019], [FDA (1979) FDA issues good laboratory practice (GLP) regulations. https://www.fda.gov/inspections-compliance-enforcement-and-criminal-investigations/compliance-program-guidancemanual-cpgm/bioresearch-monitoring-program-bimo-compliance-programs. Accessed 24 May 2019], [Finkel A (2019) To move research from quantity to quality, go beyond good intentions. Nature 566(7744):297], [Gautam A, Pan X (2016) The changing model of big pharma: impact of key trends. Drug Discov Today 21(3):379–384], [German-Federal-Ministry-of-Education-and-Research (2018) Richtlinie zur Förderung von konfirmatorischen präklinischen Studien. https://www.gesundheitsforschung-bmbf.de/de/8344.php. Accessed 24 May 2019], [Good Automated Manufacturing Practice Forum I. S. f. P. E.-I (2012) ISPE GAMP® good practice], [guide: a risk-based approach to GxP compliant laboratory computerized systems, 2nd ed.], [Hassanzadeh P, Atyabi F, Dinarvand R (2019) The significance of artificial intelligence in drug delivery system design. Adv Drug Deliv Rev. https://doi.org/10.1016/j.addr.2019.05.001], [Hickman S, Ogilvie B, Patterson T (2018) Good laboratory practice – to GLP or not to GLP? Drug Discov World 19:61–66], [IMI (2008) Innovative medicines initiative. http://www.imi.europa.eu/content/mission. Accessed 24 May 2019], [Kupferschmidt K (2018) More and more scientists are preregistering their studies. Should you? https://www.sciencemag.org/news/2018/09/more-and-more-scientists-are-preregisteringtheir-studies-should-you. Accessed 24 May 2019], [Kwok R (2018) How to pick an electronic laboratory notebook. Nature 560:269–270], [Lesmeister F (2018) How to create a culture of quality improvement. https://www.bcg.com/en-ch/publications/2018/how-to-create-culture-quality-improvement.aspx. Accessed 24 May 2019], [Levin N, Leonelli S, Weckowska D, Castle D, Dupre J (2016) How do scientists define openness? Exploring the relationship between open science policies and research practice. Bull Sci Technol Soc 36(2):128–141], [Liu B, Saber A, Haisma HJ (2019) CRISPR/Cas9: a powerful tool for identification of new targets for cancer treatment. Drug Discov Today 24(4):955–970], [Macleod M, Steckler T (2019) A European initiative to unclog pipeline for new medicines. Nature 568(7753):458], [Mendell JR, Al-Zaidy S, Shell R, Arnold WD, Rodino-Klapac LR, Prior TW, Lowes L, Alfano L, Berry K, Church K, Kissel JT, Nagendran S, L’Italien J, Sproule DM, Wells C, Cardenas JA, Heitzer MD, Kaspar A, Corcoran S, Braun L, Likhite S, Miranda C, Meyer K, Foust KD, Burghes AHM, Kaspar BK (2017) Single-dose gene-replacement therapy for spinal muscular atrophy. N Engl J Med 377(18):1713–1722], [National-Institutes-of-Health-NIH (2019) Guidance: rigor and reproducibility in grant applications. https://grants.nih.gov/policy/reproducibility/guidance.htm. Accessed 24 May 2019], [Oxford-Dictionary (2019) LEXICO dictionary powered by Oxford. https://www.lexico.com/en.], [Palmer M, Chaguturu R (2017) Academia–pharma partnerships for novel drug discovery: essential or nice to have? https://doi.org/10.1080/17460441.2017.1318124], [Pangalos M, Rees S et al (2019) From genotype to phenotype: leveraging functional genomics in oncology. Drug Discov World Spring 2019], [Pharmaceuticalcommerce.com (2019) Prescription digital therapeutics are entering the healthcare mainstream. https://pharmaceuticalcommerce.com/brand-marketing-communications/prescrip tion-digital-therapeutics-are-entering-the-healthcare-mainstream/. Accessed 07 June 2019], [RQA-Working-Party-on-Quality-in-Non-Regulated-Research (2014) Guidelines for quality in non-regulated research. https://www.therqa.com/resources/publications/booklets/guidelinesfor-quality-in-non-regulated-scientific-research-booklet/. Accessed 24 May 2019], [Steckler T, Macleod M, Kas MJH, Gilis A, Wever KE (2018) European quality in preclinical data (EQIPD): een breed consortium voor het verbeteren van de kwaliteit van proefdieronderzoek. Biotech 57(2):18–23], [Swiss-Federal-Government (Effective 1 January 2014) Human Research Act HRA. https://www.admin.ch/opc/en/classified-compilation/20061313/201401010000/810.30.pdf. Accessed 24 May 2019], [Tang X, Yang L, Li Z, Nalin AP, Dai H, Xu T, Yin J, You F, Zhu M, Shen W, Chen G, Zhu X, Wu D, Yu J (2018a) Erratum: first-in-man clinical trial of CAR NK-92 cells: safety test of CD33-CAR NK-92 cells in patients with relapsed and refractory acute myeloid leukemia. Am J Cancer Res 8(9):1899], [Tang X, Yang L, Li Z, Nalin AP, Dai H, Xu T, Yin J, You F, Zhu M, Shen W, Chen G, Zhu X, Wu D, Yu J (2018b) First-in-man clinical trial of CAR NK-92 cells: safety test of CD33-CAR NK-92 cells in patients with relapsed and refractory acute myeloid leukemia. Am J Cancer Res 8(6):1083–1089], [Volsen SG, Masson MM, Bongiovanni S (2014) A diligent process to evaluate the quality of outsourced, non GxP. Quasar 128:16–20], [WHO (2005) Quality practices in basic biomedical research (QPBR). https://www.who.int/tdr/publications/training-guideline-publications/handbook-quality-practices-biomedical-research/en/. Accessed 24 May 2019], [Wilkinson MD, Dumontier M, Aalbersberg IJ, Appleton G, Axton M, Baak A, Blomberg N, Boiten JW, da Silva Santos LB, Bourne PE, Bouwman J, Brookes AJ, Clark T, Crosas M, Dillo I, Dumon O, Edmunds S, Evelo CT, Finkers R, Gonzalez-Beltran A, Gray AJ, Groth P, Goble C, Grethe JS, Heringa J, Hoen PA, Hooft R, Kuhn T, Kok R, Kok J, Lusher SJ, Martone ME, Mons A, Packer AL, Persson B, Rocca-Serra P, Roos M, van Schaik R, Sansone SA, Schultes E, Sengstag T, Slater T, Strawn G, Swertz MA, Thompson M, van der Lei J, van Mulligen E, Velterop J, Waagmeester A, Wittenburg P, Wolstencroft K, Zhao J, Mons B (2016) The FAIR guiding principles for scientific data management and stewardship. Sci Data 3:160018], [Wilkinson MD, Dumontier M, Jan Aalbersberg I, Appleton G, Axton M, Baak A, Blomberg N, Boiten JW, da Silva Santos LB, Bourne PE, Bouwman J, Brookes AJ, Clark T, Crosas M, Dillo I, Dumon O, Edmunds S, Evelo CT, Finkers R, Gonzalez-Beltran A, Gray AJG, Groth P, Goble C, Grethe JS, Heringa J, Hoen PAC, Hooft R, Kuhn T, Kok R, Kok J, Lusher SJ, Martone ME, Mons A, Packer AL, Persson B, Rocca-Serra P, Roos M, van Schaik R, Sansone SA, Schultes E, Sengstag T, Slater T, Strawn G, Swertz MA, Thompson M, van der Lei J, van Mulligen E, Jan V, Waagmeester A, Wittenburg P, Wolstencroft K, Zhao J, Mons B (2019) Addendum: the FAIR Guiding Principles for scientific data management and stewardship. Sci Data 6(1):6], [Woollen SW (2010) Data quality and the origin of ALCOA. http://www.southernsqa.org/newsletters/Summer10.DataQuality.pdf. Accessed 24 May 2019],))

#oa-note()
