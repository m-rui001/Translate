#import "../template.typ": *
#import "../figures.typ": *

#chap(3, [借鉴循证医学原理优化非临床研究实践])

#byline([Isabel A. Lefevre and Rita J. Balice-Gordon])

#affil-note(([Abstract], [I. A. Lefevre (\*)], [Rare and Neurologic Diseases Research, Sanofi, Chilly-Mazarin, France], [e-mail: Isabel.Lefevre\@sanofi.com], [R. J. Balice-Gordon], [Rare and Neurologic Diseases Research, Sanofi, Framingham, MA, USA],))

#chap-outline((([1], [引言]), ([2], [非临床、非监管实验药理学研究实施的当前背景：目的]), ([2.1], [工业界和学术界非临床药理学研究的结果与成果]), ([2.2], [科学诚信：负责任的研究行为与认知偏倚意识]), ([2.3], [启动研究项目并记录既往证据]), ([2.4], [指南的存在与使用]), ([2.5], [研究设计与实施中减少实验偏倚措施的使用]), ([2.6], [生物统计学：获取与使用以支持非临床药理学研究的合理设计]), ([2.7], [数据完整性、报告与共享]), ([3], [克服障碍并进一步借鉴循证医学原理]), ([3.1], [携手提高非临床数据可靠性]), ([3.2], [提升能力：从培训到数据开放获取]), ([4], [结论与展望]),))

每天都有成千上万的药理学实验在进行，由此产生

数百个药物发现项目、科学出版物、基金申请

以及其他工作。关于其中部分研究的

可重复性和稳健性较低的讨论，已促使人们付出种种努力来提高数据质量，进而提高

可靠性。在整个科学生态系统中，无论关注程度如何、

对解决方案的争论如何、目标与实践之间的差异如何，科学家

都努力提供可靠的数据以推动知识前沿。在此，我们分享

我们对当前生物制药和学术界非临床神经科学研究实践的经验，考察与情境相关的因素和行为，它们

影响工作方式和决策。借鉴

循证医学的原则，我们讨论提高透明度的

途径，并考虑如何更好地实施最佳研究实践。我们预期

一个以科学严谨性为核心的共同框架，在培训、赋能工具

和增强的数据共享的推动下，将使讨论不再聚焦于数据不可靠

以及加强的数据共享，将使讨论不再局限于数据不可靠性——

从可重复性或缺乏可重复性的问题，转向如何就

生成能够推动知识进步、促进创新的数据展开更重要的讨论。

#kw-line[数据可靠性 · 决策 · 循证医学 · 非临床药理学 · 研究方法学]

#sec("1", [引言])

过去 10 年间，关于科学证据质量的争论愈演愈烈，从专家之间的讨论，经同行评议期刊上发表的系统综述和荟萃分析的放大，逐渐演变为席卷主流媒体与社交媒体的激烈辩论。被广泛认为存在的“可重复性危机”已成为无数论述的主题——这些论述有时并不准确——涉及数据的“可重复性”“可复核性”（replicability）之不足，以及“严谨性”“稳健性”或“有效性”之欠缺。在非临床药理学数据的背景下，这些缺陷被认为是后续临床试验失败的根基。将化合物推进至人体试验的决策，建立在大量支持某一治疗概念有效性与安全性的证据之上。支持诸如新药临床研究申请（IND）或临床试验申请（CTA）——它们是开展人体研究的门槛——的非临床研究，是在质量控制程序下接受审评的；大多数安全性研究必须符合卫生监管部门制定的法规，而非临床疗效研究通常在非监管环境下开展（参见“非 GxP 研究环境中的质量”一章）。如果临床试验结果支持该干预措施的有效性与安全性，卫生监管部门将审评所有证据，以决定是否批准一种新疗法。

一旦新疗法可供患者及其医生使用，临床试验结果和真实世界观察便共同构成更大范围的证据体，供医生在考虑哪种治疗方案对患者最有利时用于决策。在许多国家，医学院学生被教导批判性地评价所有可获取的信息，以便基于“尽可能最佳的证据”选择“尽可能最佳的方案”；这一过程是循证医学（EBM）的一部分，后者也被称为“建立在证据之上的医学”。在 EBM 中，临床证据根据潜在偏倚的风险进行分级，所利用的证据来源涵盖从病例研究、随机对照临床试验（RCT）到临床试验荟萃分析。设计良好的随机试验

结果通常被认为比观察性研究或病例报告具有更高的可靠性，或至少受内部偏倚的影响更小。由于荟萃分析旨在提供对其效应及其大小（效应量）更可信的估计，RCT 的荟萃分析被视为推荐某种治疗时最可靠的来源，但若各单项 RCT 本身质量低下，这一结论也可能受到混杂影响。

一个成熟的证据质量评级框架是推荐分级评估、制定与评价（GRADE）系统（http://www.gradeworkinggroup.org）。GRADE 将循证医学（EBM）流程推进了一步，它对一组证据进行评级，将各单项研究的内在偏倚风险、不精确性、不一致性、间接性和发表偏倚视为降低证据质量评级的理由，而较大的效应或剂量-反应关系则可作为提高评级的依据（Balshem et al. 2011）。生产健康干预措施系统综述的 Cochrane 协作网现在要求作者使用 GRADE（https://training.cochrane.org/grade-approach）。《英国医学杂志》（British Medical Journal）开发了一套在线工具（https://bestpractice.bmj.com/info/us/toolkit），其中设有介绍如何使用 GRADE 的章节；此外还有多种汇总证据的电子数据库和期刊可供临床医生使用。在最近的一项进展中，GRADE 工作组已开始探索如何对非临床动物研究的证据进行评级，首次在非临床领域实施 GRADE 的尝试已在一组系统综述和实例中成功完成，并计划开展进一步的工作（Hooijmans et al. 2018）。相比之下，除了那些同时受过医学训练或具有临床研究经验的人之外，大多数科学家并不了解 EBM 的指导原则，也不熟悉用于正式辅助决策的算法。至少部分由于非临床实验的多样性，系统综述和荟萃分析在非临床阶段远比在临床阶段少见，而且几乎没有被广泛接受的工具可用于评估非临床数据质量（Hooijmans et al. 2018; Sena et al. 2014）。这一领域的开创性工作来自卒中领域，由卒中治疗学术产业圆桌会议（STAIR）制定了非临床研究指南和评估工具（Hooijmans et al. 2014）（https://www.thestair.org）。CAMARADES 协作组织（最初为“实验性卒中动物数据荟萃分析与综述协作方法”，Collaborative Approach to Meta-Analysis and Review of Animal Data from Experimental Stroke）现已将其范围扩展到支持那些希望针对神经系统疾病研究中的动物研究开展系统综述和荟萃分析的团队（http://www.dcn.ed.ac.uk/camarades）。实验动物实验系统综述中心（SYRCLE）基于 Cochrane 偏倚风险工具，设计了一套全面系统综述动物研究证据的方法（Hooijmans et al. 2014）。SYRCLE 的工具涵盖了不同形式的偏倚和若干研究设计领域，其中许多在临床研究和非临床研究中是共通的（Hooijmans et al. 2014 的表 2）。因此，已知可在临床环境中减少偏倚的措施，如随机化和盲法，被推荐在非临床研究中实施。尽管该工具最初是为指导系统综述作者而开发的，但它也可

用于评估任何体内实验药理学研究的质量。然而，这些结构化方法在其他领域的采用程度有限。

关注可能影响研究实施、结果和解释的偏倚来源是循证医学（EBM）的基本要素。目前正在协作构建偏倚目录，以梳理影响健康证据的所有偏倚（https://catalogofbias.org）。在非临床领域，尽管已有大量出版物以及来自培训课程和网络研讨会的材料（例如 http://neuronline.sfn.org/Collections/Promoting-Awareness-and-Knowledge-to-Enhance-Scientific-Rigor-in-Neuroscience），但仍缺乏一个等效、可推广的框架，或用于评定证据质量的共同标准，也缺乏关于什么构成最佳决策材料的统一概念。尽管已有一些尝试来澄清和协调术语及定义（Goodman et al. 2016），但讨论仍受限于混淆且各异的术语。在此，我们将使用“可靠性”一词，取其普遍接受的含义，即准确性和可信赖性，指人们预期能够依靠其做出决策的事物的属性。因此，可靠性也反映某事物能够被一致重复的程度。这两种含义均适用于生物医学生态系统中各部分的实验药理学研究。

EBM 框架用于为医学问题寻找可靠的答案。在此，我们将描述解决科学问题的目的、当前实践以及导致偏倚的因素。我们将考虑哪些 EBM 原则可应用于非临床药理学工作，以及如何增强我们实施最佳研究实践的能力，同时不限制亟需的创新。

#sec("2", [非临床、非监管实验药理学研究实施的当前背景：目的])

与跨部门流程

#subsec("2.1", [工业界和学术界非临床药理学研究的结果与成果])

生物制药公司和非临床合同研究组织（CRO）中的实验药理学研究可具有多种目的，例如增进对疾病机制的理解、开发模型或检测方法，或表征新型化合物的效应。此类研究还可用于记录专利申请和/或生成拟进入临床开发的化合物的有效性或安全性数据，在此情况下，研究报告最终可能成为提交给卫生监管机构的监管申报材料的一部分。在学术界，主要目标是提供实验证据以回答科学问题，并通过发表研究发现来传播新知识；学术科学家偶尔也会申请专利，并与生物制药公司合作开展研究，这些研究可能进而成为监管申报档案的一部分。近年来兴起的学术药物发现平台主要旨在提供非临床

数据，这些数据将在生物制药药物发现项目中得到进一步利用，尽管这些数据也越来越多地被用于推进临床研究。

学术界和工业界不同的商业模式和最终目标，以及非临床研究的不同结果，意味着不同的流程和成果，这些可与 EBM 中的某个步骤或特征相关联，如表 1 所述。

检验科学假设通常以循序渐进的方式进行；从最初的构想出发，可以并行提出若干问题，并通过开展额外实验和重复循环，以递进和迭代的方式产生答案。每一步都会基于数据做出选择和决策；如果这些数据被低估或高估，其解读就会产生偏倚，从而影响后续步骤。例如，在一个药物发现项目中，对体外效价或体内疗效的不准确估计可能使非临床安全性实验中所测试的剂量发生偏离，使对非临床种属中仅观察到期望反应的剂量范围的估计产生偏倚，而最重要的是影响随后对人体中待测试的相应剂量范围的确定。作为临床试验的申办方，生物制药公司除其他职责外，还负有一项伦理义务：只有在潜在临床获益具有坚实基础且安全性风险有限的情况下，才开展人体试验。在学术研究中，个人和机构对资助方和学界负有责任，需要为科学知识体系做出贡献。在所有领域和部门中，对实验数据的有偏倚解读都可能导致实验的浪费；因此，科学家要对所产生证据的质量负责。

#subsec("2.2", [科学诚信：负责任的研究行为与认知偏倚意识])

过去二十年间，许多参与资助和开展研究的政府与机构对科学诚信采取了坚定立场，在国际、国家和机构层面发布了政策与章程。雇员以及申请资助的科学家必须遵守这些政策（示例：MRC，https://mrc.ukri.org/publications/browse/good-research-practiceprinciples-and-guidelines；NIH，https://grants.nih.gov/policy/research\_integrity/what-is.htm；CNRS，http://www.cnrs.fr/comets/IMG/pdf/guide\_2017-en.pdf）。科学诚信意味着在研究实施与报告中做到绝对诚实、透明和负责。负责任的研究实践包括遵守这些原则，以及系统性地采用旨在减少认知偏倚和实验偏倚的措施。

如今，许多大学已将负责任科学行为的培训列为硕士或博士阶段的必修内容；科学家在职业生涯的任何阶段都可以获取有关科学诚信和负责任研究实践的培训资源（参见 EMBO 编制的清单，http://www.embo.org/science-policy/research-integrity/resources-on-research-integ rity；NIH 负责任研究行为培训，https://oir.nih.gov/sourcebook/ethical-conduct/responsible-conduct-research-training；Mooc，https://www.fun-mooc. fr/courses/course-v1:Ubordeaux+28007EN+session01/about\#）。美国

#tableblock("3.1", [EBM 与非临床研究在各组织机构中的目的与过程的对照], table(columns: (0.1900fr, 0.3000fr, 0.2800fr, 0.2300fr), stroke: none, align: (left + top,),
  table.hline(stroke: 0.9pt),
      table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[私营部门的非临床研究]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[学术界的非临床研究]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[EBM 中]],
table.hline(stroke: 0.5pt),
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[产出与交付物]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[专利（知识产权） · 将化合物推进至临床开发的决策 · 非监管研究报告 · CRO 研究报告、交付客户的数据 · 产品目录的扩充]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[发表论文 · 专利（知识产权） · 提供给公共或私人资助方的研究报告与数据]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[推荐意见 · 指南 · 治疗决策]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[过程]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[生物制药公司与 CRO 中的目的]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[学术界的目的]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[相关的 EBM 特征]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[启动研究项目]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[由公司战略驱动 · 由既往数据、探索性研究、文献触发 · CRO：主要由客户需求和市场机会触发]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[由科学和资助机会驱动 · 由既往数据、探索性研究、文献、偶然发现触发]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[构建问题、收集所有可得数据并对证据质量进行分级]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[指南的存在与使用]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[公司非临床质量与合规规则、最佳研究实践指南、专利部门规则]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[不固定；机构、资助机构、基金申请、期刊的规则，并融入合作之中]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[关于 EBM 使用的指南和 EBM 指南]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[在研究设计与实施中使用减少实验偏倚的措施]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[不固定；取决于领域 · 对于被选入进入临床开发的化合物，详细的研究计划通常是强制性的（对于早期测试化合物则要求较少），且 CRO 会系统地使用]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[不固定；取决于领域；取决于资助或基金；由于资助方、期刊、同行的压力而日益增加；人们意识到可信度正在受损]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[EBM 的核心特征：假定偏倚风险最低的研究最为可靠]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[生物统计学：获取与使用]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[公司生物统计学家与软件（多为专有软件）；进入临床开发的化合物须对统计分析进行强制审查 · CRO：水平参差不齐]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[参差不齐，带有一定的“自行处理”色彩：取决于统计学素养或能否获得相关专业知识；广泛使用市售软件套件和免费在线工具]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[充分的研究功效 · 荟萃分析]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[数据：完整性、获取与共享]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[电子实验记录本、电子数据存储、专项预算 · 临床阶段化合物的全部数据与元数据强制归档 · 仅限公司内部访问]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[参差不齐，取决于机构和资源，尤其是为数据的长期安全保管提供资金的能力 · 数据获取能力差异极大]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[实时获取全部数据]],
  table.hline(stroke: 0.9pt),
), note: [EBM：循证医学；CRO：合同研究组织。])

美国卫生与公众服务部研究诚信办公室已开发了负责任的研究行为培训课程，其中纳入了来自学术研究背景的案例研究（https://ori.hhs.gov/rcr-casebook-stories-about-researchers-worthdiscussing）。若干公司已采用了类似基于案例的方法，但来自生物制药背景。

不准确和有偏倚的解读未必源于蓄意的科学不端行为；事实上，大多数时候它们是无意的，是决策不当、培训不足或其他情况的结果。错误可能发生，并且在执行前没有正式流程对研究设计进行严格审查时可能不被发现，而当研究结果左右着具有长期后果的决策（尤其是涉及人类受试者和患者时），这一审查是必不可少的步骤。审查的一个方面是考察损害数据可靠性、混淆证据及其分析与解读的多种形式的偏倚。实验方案可能有偏倚，实验者也可能基于个人的认知和行为而有偏倚：这被称为认知偏倚，即人类倾向于犯系统性错误，有时甚至不自知。尤其成问题的是确认偏倚，即倾向于为自己所持的信念寻求并找到确证性证据，而忽视相矛盾的结果。科学家可能致力于构建支持某一假设的证据，而不是反驳某一假设的证据。除了设计和实施实验来支持某一假设之外，确认偏倚还可能延伸到只报告那些支持特定预期或结论的实验。虽然确认偏倚通常是无意识的，但竞争——对资源、出版物和其他认可的竞争——可能使良好的科学实践变得模糊。确认偏倚既可能是发表偏倚或报告偏倚的原因，也可能是其结果，后两者指文献或报告中描述结果方式的遗漏与错误；它包括“阳性”结果偏倚、选择性结果报告偏倚、“热点”偏倚、“一切良好文献”偏倚和片面引用偏倚（定义见 https://catalogofbias.org）。

在工业界和学术界，均存在助长认知偏倚的共同和特定风险因素，并且可以通过多种对策提高对此类偏倚的认识，包括表 2 所列的那些对策。

#subsec("2.3", [启动研究项目并记录既往证据])

开展非临床药理学研究的科学家可能因工作场所不同而有不同的目标，但启动研究项目或研究，都是由生物医学生态系统各领域中既往发现所产生的问题所驱动。在决定检验来自新兴科学的某一新假设时，或在建立新的实验模型或检测方法时，科学家通常阅读少量文章或综述，重点关注最新的发现。许多科学家会有条不紊地提出一个可回答的问题，将现有证据的强度和可行性权衡为主要驱动因素。已发表的研究结果可能根据个人的科学判断以及许多其他因素而被高度重视为“真理”，也可能被忽视。当主观因素，如期刊影响因子、作者知名度或

#tableblock("3.2", [导致偏倚表现的因素及潜在应对措施], table(columns: (0.2400fr, 0.3800fr, 0.3800fr), stroke: none, align: (left + top,),
  table.hline(stroke: 0.9pt),
      table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[促成因素]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[在生物制药公司和 CRO 中]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[学术界]],
table.hline(stroke: 0.5pt),
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[对偏倚或学术不端风险的意识与知识]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[多层次的审查与质量控制可凸显无意识偏倚 · 关于负责任研究行为的内部培训项目日益普遍]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[在线资料与培训项目数量不断增加（示例见第 2.2 节）]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[助长偏倚或不端的风险因素]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[“业务节奏”：薪酬与绩效/时间节点挂钩、竞争格局、职业抱负、客户截止期限]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[“发表或消亡”：因学术竞争、职业抱负、资助机制及时限，新发现被赋予优先地位]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[促进负责任行为的措施与激励]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[偶见的个人绩效指标 · CRO：负责任行为与公信力挂钩，而公信力是公司成功的关键因素]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[在遵循严格报告指南的顶尖期刊上获得认可、发表与引用；对可重复性尝试给予奖励（如 https://www.ecnp.eu/researchinnovation/ECNP-Preclinical-Network-Data-Prize.aspx）]],
  table.hline(stroke: 0.9pt),
), note: none)

其他主观理由，被认为比证据的强度更重要，于是从研究项目构想之初就嵌入了一种偏倚。与循证医学（EBM）中所采用的流程图方法类似——其第一步是界定临床问题并检索所有相关证据——明确界定问题并系统综述文献，应当成为非临床药理学中的常规做法。在决定研究某一靶点时，生物制药科学家还必须考虑调节该靶点是否可能产生不良反应，因此需要权衡的背景证据所涉及的方面可能不同于学术研究项目。全面评估既往数据的一个障碍在于，数据可能已发表、未发表、未披露，或者被付费墙或另一家公司的防火墙阻挡而无法获取，或者仅仅由于以往的存档惯例而无法获取（见 2.7 节）。因此，在大多数回顾和权衡既往证据的尝试中都会存在发表偏倚和选择性结局报告偏倚。这样，在实践中，科学家在研究项目开始时评估的数据往往是不完整的，从而增加了实验设计、实施和解释出现缺陷的可能性，以及确认偏倚和相关偏倚的风险。

#subsec("2.4", [指南的存在与使用])

关于如何设计和实施非临床、非法规监管研究，可以在科学出版物、科学学会或机构指南以及基金申请指南中找到建议。尽管推荐的“最佳研究实践”已存在至少十年，但目前尚无统一的、普遍适用的非临床药理学质量指南，取而代之的是一系列不断演变、针对具体情境和具体实验类型的建议。

生物制药公司和非临床 CRO 通常都有内部指南。科学家被要求实时在实验记录本中记录结果，以备组织或个人需要记录数据和时间线以确立发明人身份。因此，研究质量部门制定的指南更多地关注科学家应如何记录研究结果以及对标准操作规程的偏离，以满足法律和法规要求，而非关注研究设计或减少实验偏倚措施的使用。在私营部门，研究质量指南和最佳实践建议通常是保密文件。在出版物中，研究质量指南及其实施很少被提及。尽管是间接的，研究性报告指南（见 2.7 节）被引用得稍多一些，但要确定其被遵守的程度绝非易事。

#subsec("2.5", [研究设计与实施中减少实验偏倚措施的使用])

循证医学的核心原则是，最可靠的证据来自偏倚风险最低的临床研究，这类研究通常具备足够的统计功效、随机化、盲法以及预先设定的终点，并在一组具有临床相关性的患者人群中开展。有许多资源可帮助研究者规划人体研究，例如 SPIRIT 声明（http://www.spirit-statement.org），这是一份用于设计临床试验方案的循证指南，目前正被开发为基于网络的方案构建工具。帮助科学家设计非临床研究的资源则较少；一个例子是 NC3Rs 的实验设计助手（EDA，https://www.nc3rs.org.uk/experimental-design-assistant-eda），用于体内动物研究。实验方案可在出版物或网上找到，但它们主要旨在提供技术方面的细节，并不总是明确涉及实验偏倚的各种来源。

在生物制药研究中，对于对决策至关重要的研究，通常必须制定研究计划，在其中完整详细地描述研究设计和实验方法，包括计划采用的统计方法和分析，以及研究进程中对这些计划的任何偏离。而探索性、试点研究则较少编写研究计划。非临床 CRO 使用的研究计划模板中包含统计分析方法，这些模板通常与客户共享。根据我们的经验，CRO 和学术药物发现中心非常愿意讨论

并调整研究设计以适应用户需求。协作制定研究计划是共享知识、确保研究按照预期开展和报告，并努力识别和减少有意与无意偏倚的良好机会。在所有领域，由于动物伦理要求以及动物护理与福利的物流安排，体内药理学研究的前期规划都比体外实验更为精细。然而，非临床研究计划通常不会发表，而临床试验方案则可在 EU（https://www.clinicaltrialsregister.eu）和 US（https://clinicaltrials.gov/）等在线注册库中获取。一些倡议，例如 OSF 的“预注册挑战”（Open Science Foundation, Preregistration Challenge, Plan, Test, Discover, https://osf.io/x5w7h），已开始推动对非临床研究方案进行正式的预注册，以此作为提高研究质量的手段（Nosek et al. 2018）。然而，将每一项非临床药理学研究方案都在公共注册库中预注册，在实践中会很困难，这既是出于保密考虑，也是因为人们认为它与所有领域的研究节奏不相适应。

总体而言，我们在神经科学领域的经验是，减少实验偏倚措施的实施情况在各领域内部和各领域之间差异很大，而对科学出版物的荟萃分析表明，至少在这些措施的报告方面，显然还有改进的空间（van der Worp et al. 2010; Egan et al. 2016）。

可以预期，不同领域和部门在减少偏倚的措施（如盲法和随机化；见“盲法与随机化”一章）上会有不同的实践和权重。在临床环境中，盲法是减少观察者偏倚的一种手段，它与减少选择偏倚的随机化一道，构成了随机对照试验（RCT）排名高于例如开放标签试验的基础。盲法和随机化同样与非临床研究相关，因为知晓治疗或条件分配情况会在研究实施和数据分析中产生观察者偏倚。神经行为学指标是最常被指为易受观察者偏倚影响的指标之一。但如果没有关于阈值和截断值的标准，即使是自动化数据采集也可能存在偏倚。观察者偏倚同样是一种风险，例如在人工计数免疫标记细胞、在脑成像数据中选择分析区域，以及在人工电生理实验中选择记录位点或细胞时。盲法有其局限性；盲法的完整性可能会丧失，例如在使用转基因小鼠时（其外观或行为往往与野生型同窝小鼠有明显差异），或在引起可见躯体变化的病理情况下；而且，实验者不知晓分组分配并不足以限制观察动物对其行为可能产生的影响（类似于社会科学中的霍桑效应，见 https://catalogofbias.org/biases/hawthorne-effect/）。

资源可用性的差异会影响实践，因为培训实验人员、规范动物操作与饲养，以及预留合适的实验室空间和设备等考虑因素，均取决于经费。非临床 CRO 最有可能拥有强有力的指南，或至少是基于证据的标准操作规程，并遵循这些指南和规程，因为可信度、透明度和客户满意度对业务至关重要。系统性地使用

纳入/排除标准和盲法，应作为标准实践在生物医学生态系统的所有部门中实施。然而，尽管工业界倾向于通过标准化来优化工作流程，学术界同样有其牢固的实验室“传统”，但一种模式未必普遍适用。可能存在特定的技术限制，尤其是在随机化方面。例如，在某些体外实验中，“边缘效应”或“板效应”等特征需要纳入随机化程序考虑（https://paasp.net/simple-randomisation）；液相色谱-质谱联用实验需要额外谨慎，因为如果潜在的交叉污染风险未得到处理，将不同组或条件下样品的检测顺序随机化可能适得其反。将操作顺序随机化虽然通常是防止操作偏倚的合理措施，但如果动物的行为会因先前操作或范式而有所不同，它实际上可能增加偏倚风险。尽管随机化和盲法通常能有效降低选择偏倚和观察者偏倚的风险，但它们对非同期偏倚毫无作用，即对照组或对照样本与处理组在不同时间进行检测或分析的情况。

因此，无论是在循证医学（EBM）还是在非临床研究中，高质量的研究设计都旨在考虑所有已知的偏倚来源，并采用最佳可用对策。其中有两项普遍关键的内容：预先指定的终点及对预测效应量的估计，以及在给定样本量下检测预测效应所需的相应充足统计功效，所有这些都需要事先制定统计计划。

#subsec("2.6", [生物统计学：获取与使用以支持非临床药理学研究的合理设计])

在非临床药理学中，作为研究设计的一部分而事先建立统计分析计划，仍然远未成为惯例，主要原因是科学家可能缺乏足够的意识和知识来这样做。英国科学与技术委员会最新的科研诚信报告（https://publications.parlia ment.uk/pa/cm201719/cmselect/cmsctech/350/350.pdf）强调，科学家需要学习和理解统计学原理，而不只是被告知一列统计检验方法和执行分析的软件。根据我们的经验，生物学家的统计熟练程度似乎主要基于当地的惯例，即使在同一个生物学领域内也差异很大。出版物方法部分中具有误导性的表述就说明了这一点，例如“所用动物数量为统计分析所需的最低数量”，或“酌情在均值之间进行了事后比较”，或“动物被随机分配到 4 组”，或“实验进行了适当的随机化”（原文如此）。这一现象的一个副作用是它会妨碍对已发表论文进行批判性评估；面对不熟悉的术语，生物学家可能难以弄清实际进行的是哪些研究设计和分析。

在实践中，数据生成之后人们才会更加关注统计学。在非临床 CRO 中，统计分析结果会以完整的形式提供给客户

研究报告。在生物制药公司中，对于临床开发候选化合物，通常必须由统计学家制定和/或验证拟采用的统计分析。许多公司已开发出稳健的专有统计软件，其中包含特定的术语表述以及一系列经内部批准的检验方法和分析工具。尽管内部应用程序经过验证并持续更新，但它们并不适合用于与外部合作伙伴共享结果和分析。总体而言，尽管已有呼吁在科学家与非临床统计学家之间的互动中实现文化变革（Peers et al. 2012），但非临床药理学领域在这方面似乎仍资源不足。来自若干欧洲计划合作伙伴关于数据质量的讨论所获得的见解表明，在所有生物医学领域，研究型生物统计学家的数量都过少。

当事先建立起周密的流程时，选择一个预先指定的终点来检验假设，并估计该终点的效应量，是至关重要的。尽管这两者在循证医学（EBM）中都是必需的，但在非临床研究中却不太常见。临床研究旨在根据先验知识检测预定的效应量，或临床相关的方向和效应大小。相比之下，科学家通常大致知道由于生物学变异、不准确或不精确而会显得可忽略的数值，但考虑哪些数值具有生物学意义往往是在开展实验之后、而非之前进行的。当提出假设时，即在探索性或先导性研究中，可能可以选定一个感兴趣的终点，而不必定义其方向和幅度。相比之下，当目的是在验证性研究中证明药理学效应、并据此作出下一步决策时，事先的效应量估计至关重要。探索性研究与验证性研究之间的这一区别（Kimmelman et al. 2014 以及章节“Resolving the Tension Between Exploration and Confirmation in Preclinical Biomedical Research”）是研究设计中的一个决定性因素，但在非临床工作中仍是一个未被充分利用的概念。

可以说，规划不足最严重的后果是，非临床研究往往统计功效不足（Button et al. 2013 中的表 2），或者当出版物未能揭示样本量是如何选定时，其统计功效未知（Carter et al. 2017）。尽管统计功效在原假设显著性检验框架中居于核心地位——该框架在非临床药理学中仍是使用最广泛的方法——但对许多科学家而言，统计功效是统计学中理解最少的方面之一。这可能是因为人们通常用抽象的数学术语来解释它，而且其作用在临床研究或心理学中比在生物学中讨论得更广泛。然而，认识到功效不足的研究可能导致对整个人群样本中效应的方向和大小得出不可靠的结论，在非临床药理学中与在循证医学（EBM）中同样重要。分析方法开发按其定义在最初尝试阶段属于探索性的；但当该方法将被常规使用时，就需要确定达到所需统计功效的样本量。遗憾的是，这在非临床药理学中尚未成为常规，决策往往基于来自若干功效不足、终点不同的研究或某一项功效未知的已发表研究所提供的所谓汇聚性证据，这几乎无法保证从样本所取自的整个人群中会观察到相同的效应。

如上文所讨论的（见第 2.5 节），随机化对于防止研究各领域中的选择偏倚至关重要。即使在资源有限的情况下也能实现随机化，并且可应用于许多非临床药理学研究中，无论其目的和类型如何，而不必涉及统计学专业知识。然而，随机化程序必须是研究设计的一部分，在研究开展之前进行统计学评估有助于确定最适合的程序。

#subsec("2.7", [数据完整性、报告与共享])

尽管存在海量的电子存储空间和复杂的软件来确保文件完整性，但保留并可能共享原始数据集和方案仍非易事。数据广泛共享的障碍正在被缓慢克服，但仍需要长期资助，以及在用于生成或存储数据的软件早已过时之后仍能浏览数据的能力。

在生物制药公司和 CRO 中，惯常做法是将所有原始个体数据和转换后数据，连同研究如何实施的相关信息，保存在实验室记录本及附件中。在业界工作的科学家都清楚数据归公司所有；人们不会遗失、不经意错放或销毁公司的财产，而且在审核、质量控制程序、监管申报材料准备或专利诉讼案件（仅举几例）中，经常必须出示原始数据。这同样适用于由外部合作方开展的研究。对于在人体试验中测试的化合物（包括最终上市的化合物），所有数据和元数据都必须妥善保存，并能在最后一次人体给药后 30 年内检索到。因此，在数据生成数十年后仍保留记录是常见做法（参见 https://india-pharma.gsk. com/media/733695/records-retention-policy-and-schedule.pdf 中的 GRS023 项）。这样的保存期限远远超过用于生成或存储数据的软件的寿命，因而要求采用机器可读格式。纸质实验室记录本也会保存相同期限；随着时间推移以及团队或公司的分散，其内容众所周知极难检索。受 FDA 监管的临床研究中的电子源数据应当具备可归属性、清晰可读性、同步性、原始性和准确性（ALCOA）。在许多生物制药公司以及非临床 CRO 中，这一要求也适用于非监管性非临床数据。近期发布的面向科学数据管理与管护的 FAIR（可查找、可访问、可互操作、可重用）指导原则（Wilkinson et al. 2016）旨在促进数据访问与共享，同时在需要时保持保密性。迄今为止，广泛共享生物制药研究的原始数据和方案仍属罕见（但见第 3.1 节）。

一般而言，学术界为发表而生成的数据管理不那么严格。机构政策（数据保留政策示例见哈佛大学，https://vpr.harvard.edu/files/ovpr-test/files/research\_records\_and\_data\_ retention\_and\_maintenance\_guidance\_rev\_2017.pdf；MRC，https://mrc.ukri.org/documents/pdf/retention-framework-for-research-data-and-records/）可能规定，数据应在研究

项目结束后至少保留 3 年、7–10 年或更长时间，或按研究资助方、专利法、立法及其他监管要求所规定的期限保留。有效的记录保存与保留受到经费以及执行大多数实验的科学家频繁更替的限制；一个典型问题是，如今要想找到早已离开的博士后研究员所生成的数据十分困难。其他科学家可以请求访问原始个体数据，期刊和资助机构也可能要求提供，或在少数情况下用于科研不端行为的调查。尽管学术数据和元数据的共享正在改善（Wallach et al. 2018），并辅以扩展的补充材料和清单、预印本服务器、数据存储库（Figshare，https://figshare.com；OSF，https://osf.io；PRIDE，https://www.ebi.ac.uk/pride/archive）以及方案共享平台（https://experiments. springernature.com；https://www.protocols.io），但数据的普遍开放获取仍有待实现。

在生物制药公司中，存在大量的早期发现研究，包括但不限于检测方法开发和高通量筛选活动，其中既有“阳性”数据也有“阴性”数据，这些研究本身并不以发表为目的，尽管其中许多可被视为竞争前研究。所开展的研究中只有相对较小的一部分最终得以发表。然而，对于每一个进入临床开发的化合物，所有被认为相关的结果都会记录在支持 IND 和 CTA 申报的非临床药理学研究报告中。数据的摘要则包含在申报资料的模块 2.4 非临床概述以及研究者手册中。从这些文件中往往难以评估证据的质量，因为它们所包含的实验或研究信息相对较少（Wieschowski et al. 2018）；研究设计特征更有可能出现在研究报告里，尽管对这些报告并无明确的指南（Langhof et al. 2018）。研究报告本身是保密文件，通常只向卫生监管机构披露；其宗旨是如实反映事实，并包含研究计划与结果、统计计划与分析以及个体数据。

在学术界，发表是首要目标；发表标准和内容由资助方、机构、合作伙伴、同行评审专家制定的指南所决定，而最重要的决定者则是期刊及其编辑政策。近年来，期刊给作者的投稿指南越来越关注良好的报告实践，落实来自具有里程碑意义的出版物以及由 NC3Rs 等机构推动的 ARRIVE 指南（Kilkenny et al. 2010）和 NIH 的建议（Landis et al. 2012），这与改进临床试验报告指南的协同举措相呼应，例如 EQUATOR 网络（https://www.equator-net work.org）。然而，尽管正式认可 ARRIVE 指南的期刊和机构数量可观，元研究表明，在依从性方面仍有很大改进空间（Jin et al. 2018; Hair et al. 2019）。此外，并没有义务将所开展的每一项研究都发表，也没有义务在同行评审期刊中报告一项研究的所有实验；有相当大一部分研究，可能多达 50%，仍未发表（ter Riet et al. 2012）。

#sec("3", [克服障碍并进一步借鉴循证医学原理])

#subsec("3.1", [携手提高非临床数据可靠性])

基础研究者与临床研究者之间的许多对话，都与 Benchie 教授和 Athena 博士之间的那次对话（Macleod 2015）相似；在那次对话中，Athena 得出结论认为，通过借鉴各自背景的长处与不足，他们应该能够至少小幅度地提高研究的可靠性和可转化性。

严格遵循 EBM 与 GRADE 规则，将要求科学家评估与所提问题相关的全部现有非临床证据。在决定是否将某一化合物推进至临床时应当如此，但用于其他目的时则不太可能这样做。尽管如此，科学家仍将受益于对系统综述和荟萃分析的方法学、优势与局限的基本理解。荟萃分析通常以合作方式开展，而近期一项利用众包进行临床研究质量评估的可行性研究表明，这可能是一条可行之路，因为专家与新手得到了相同的结果（Pianta et al. 2018）。结合近期开发的极具前景的机器学习算法（Bannach-Brown et al. 2019），协作努力可以加快系统综述和荟萃分析的进程并减少人为错误。

近年来，私营部门组织、学术机构、疾病基金会、患者协会和政府机构组成了多个联盟，以竞争前合作的方式应对各种复杂问题。其中许多伙伴关系汇集了基础研究者和临床研究者，并致力于共享实验程序和未发表的研究结果。集体努力产生了基于对已发表和未发表数据进行严格评价的共识性建议，涵盖卒中（Macleod et al. 2009）和疼痛（Knopp et al. 2015; Andrews et al. 2016）等领域。在 IMI Europain（主页：www.imieuropain.org）中，致力于改进和完善慢性疼痛动物模型、解决动物模型所用终点的临床相关性问题以及减少实验偏倚的方法学的科学家与临床医生群体，在 5 年间每年举行约 10 次电话会议，这代表了大量共享的数据和专业知识。为利用这一综合专长并着眼于开发一种新的、非诱发性的啮齿动物疼痛相关行为结局指标，来自学术界和工业界的 IMI Europain 合作伙伴完成了一项多中心非临床研究（Wodarski et al. 2016），其精神仿照 3 期多中心临床试验。该研究汲取的重要经验之一是，绝对标准化不应当成为目标，因为诸如中心所在地等环境差异无法消除，从而需要对实验室实践和程序中的局部差异作出务实的调适。在 IMI EQIPD（主页：https://quality-preclinical-data.eu）中，正在努力揭示神经科学其他子领域中可靠性的循证驱动因素，其总体目标是构建可广泛用于管理非临床数据质量的工具。在 IMI 神经退行性疾病战略

治理小组内关于神经退行性疾病新兴通路的讨论，催生了一篇由集体撰写的单一文章，描述了未能重复或扩展一项重要出版物研究结果的独立尝试（Latta-Mahieu et al. 2018）。因此，合作文化正在不断成长，而且不仅限于大型联盟。如今，在双边伙伴关系中，或当生物制药公司将研究外包给非临床 CRO 或学术药物发现中心时，共同设计非临床研究已成为首选做法。

#subsec("3.2", [提升能力：从培训到数据开放获取])

研究质量培训应旨在培养识别不同形式偏倚及如何将风险降至最低的能力，涵盖数据可靠性的全部范围，而不仅仅是关注合规性或科学诚信。在私营部门，实验室记录本合规性审核是常规开展的；使用检查表来评估科学家是否已正确地在实验室记录本中录入信息。在向科学家反馈个别审核结果时，这些合规性检查表，或对所有部门而言的 Nature Reporting Summary（https://www.nature.com/documents/nr-reporting-summary.pdf）检查表，也可用作继续培训的工具。

统计学方面的初始培训和继续培训应成为所有生物学家的绝对优先事项。有幸与生物统计学家密切合作的人应致力于建立共同语言，并使双方从一开始就进行有意义的参与，从而能够将科学问题转化为统计学问题，并共同构建研究设计，对验证性研究采用最严格的标准。

学会阅读论文并批判性地评价证据，同时牢记低质量的报告会干扰评价、即使是高影响力的出版物也可能存在缺陷，这也应成为培训的一部分，在期刊俱乐部中持续进行，并延伸至发表后同行评审（如 PubPeer，https://pubpeer.com）。在解读图中呈现的数据之前，特别关注方法部分及任何补充方法信息，查找样本量考量、随机化和盲法，是牢记对数据进行独立评价并明确其优势与局限性是所有研究工作中科学家的核心责任的有效方式。

许多临床试验结果仍未发表，这仍是循证医学（EBM）的一大障碍，近年来各组织一直在努力解决这一问题（见 https://www.eupati.eu/clinical-development-and-trials/clinical-study-results-publication-and-application 中的链接）。在生物制药公司中，专有的非临床数据包含相当数量的研究重复，有时跨越数年。人们也进行了许多尝试来再现文献中报告的数据（Begley and Ellis 2012; Prinz et al. 2011; Djulbegovic and Guyatt 2017），但其中大部分仍未公开。近年来，若干独立团体在协调和发表可重复性研究方面发挥了重要作用，例如 Science Exchange、PLOS、figshare 和 Mendeley 之间的 Reproducibility Initiative 合作项目（http://validation.scienceexchange.com/\#/reproducibility-initiative）、开放科学中心（The Reproducibility Project，一项由开放科学中心开展的合作

努力：https://cos.io），以及一项针对肌萎缩侧索硬化、由非营利组织推动的独特倡议（Scott et al. 2008）。在生物医学生态系统中，有些领域更侧重于探索新想法、提出并检验假设，或确认和扩展本团队自身的工作，而非重复他人的工作，在这些领域中，相当多的工作——可能多达 50%（ter Riet et al. 2012）——仍未发表。因此，在非临床领域，实现数据广泛开放获取的障碍尚待克服。

#sec("4", [结论与展望])

尽管“循证医学”一词首次提出至今已近 30 年，其基础是数十年来为加强数据驱动的医学实践所做的努力，但人们对这一方法仍存在误解和抵触，其实际实施也面临诸多挑战，尽管已有不少引人注目的例子显示了它的影响（Djulbegovic and Guyatt 2017）。移植 EBM 的概念工具箱，并用其优化非临床研究实践和决策，很可能同样需要时间，而最重要的是需要所有利益相关方的坚定承诺以及有的放矢、高度聚焦的倡导。EBM 的若干经验尤其值得非临床科学家关注，例如：界定问题的重要性、批判性地评价既往证据、精心设计一项针对该问题的研究，以及在进入下一步之前评估数据质量（图 1）。

在医学中，审查证据旨在为如何治疗患者的决策提供信息；在科学中，这一决策可以关乎是否推进某个项目、接下来做哪项实验、开发哪种检测方法、工作是否足以发表，或者汇总的证据是否支持在人体中试验某个化合物。在所有领域中，一个通用的框架配以可定制的工具（如临床环境中所用的那些工具）、更高标准的数据与元数据管理实践以及数据共享，将有助于科学家评估并生成更可靠的数据。

将 EBM 原则移植到非临床研究，未必会削弱探索的自由。评估既往工作的质量不应使科学家陷入瘫痪，也不应妨碍他们进行跳出常规的思考；有效实施盲法和随机化等减少偏倚的措施，也不应造成对新颖性的偏倚。旨在产生新假设的探索性研究可以采用不那么严格的设计和统计方法，但当其之后继以验证性研究时，就会形成新的证据体系和知识，从而通过显著性和影响力推动创新。事实上，“创新性研究项目预期应产生可重复并为未来研究奠定基础的数据”（http://grants.nih.gov/reproducibility/faqs.htm\#4831）。换言之，要做到真正的创新，新发现应当超越其最初引发的兴奋而持久存续。如果对出版物采用改编的 GRADE 评级进行协作评价，期刊就可以开发出新的影响力指标，以反映这些评级以及研究发现的持久性。

#figcetz("3.1", [将循证医学的五个步骤用于非临床药理学研究的示意。], cetz-figs.b1, width: 88%)

在药物发现与开发中，实验数据是否具有显著性、是否可靠会带来直接的后果。生物制药公司需要能够依靠这些数据来确定研究项目的行动方针、塑造药物发现项目的未来，并外推将给予人体的剂量。因此，基于可靠数据作出在人体中试验某化合物的决定，既关乎经济利益，也是伦理上的必然要求，而从患者的角度看更是一项绝对必要。当非临床药理学研究的首要目标是将化合物推向临床时，转向循证模型——即利用并生成金字塔上层评级的证据来为决策提供信息——将有益于药物发现，并至少能减少白费的实验数量。

即使证据质量很高、决策更加知情，本文所讨论的方法能否有效降低候选药物的淘汰率，并让非临床研究结果向临床研究转化取得更多成功，仍有待观察。“失败”的原因有很多，其中只有一部分与科学严谨性、可重复性和稳健性有关。然而，对疾病机制和靶点可成药性（target tractability，https://docs.targetvalidation.org/faq/what-is-target-tractability）理解的进展，关系到能否设计出可提供可靠信息的实验和临床试验。在不久的将来，随着增强数据获取的解决方案不断涌现、严格的报告标准成为强制性要求，应鼓励各领域的科学家调整并采纳循证医学（EBM）原则，以更好地实现基于可靠数据的决策。

致谢 作者感谢 IMI EQIPD 联盟成员富有启发且卓有成效的讨论，感谢 Catherine Deon 提供关于液相色谱-质谱联用实验的见解，感谢 Stéphanie Eyquem 对本文手稿的审阅与批评。

#sec-plain([参考文献])

#refs-list(([Andrews NA, Latremoliere A, Basbaum AI et al (2016) Ensuring transparency and minimization of methodologic bias in preclinical pain research: PPRECISE considerations. Pain 157:901–909], [Balshem H, Helfand M, Schünemann HJ et al (2011) GRADE guidelines: 3. Rating the quality of evidence. J Clin Epidemiol 64(4):401–406], [Bannach-Brown A, Przybyła P, Thomas J et al (2019) Machine learning algorithms for systematic review: reducing workload in a preclinical review of animal studies and reducing human screening error. Syst Rev 8(1):23], [Begley CG, Ellis LM (2012) Drug development: raise standards for preclinical cancer research. Nature 483(7391):531–533], [Button KS, Ioannidis JP, Mokrysz C et al (2013) Power failure: why small sample size undermines the reliability of neuroscience. Nat Rev Neurosci 14:365–376], [Carter A, Tilling K, Munafò MR (2017) A systematic review of sample size and power in leading neuroscience journals. https://www.biorxiv.org/content/early/2017/11/23/217596], [Djulbegovic B, Guyatt GH (2017) Progress in evidence-based medicine: a quarter century on. Lancet 390(10092):415–423], [Egan KJ, Vesterinen HM, Beglopoulos V, Sena ES, Macleod MR (2016) From a mouse: systematic analysis reveals limitations of experiments testing interventions in Alzheimer’s disease mouse models. Evid Based Preclin Med 3(1):e00015], [Goodman SN, Fanelli D, Ioannidis JP (2016) What does research reproducibility mean? Sci Transl Med 8(341):341ps12], [Hair K, Macleod MR, Sena ES, IICARus Collaboration (2019) A randomised controlled trial of an Intervention to Improve Compliance with the ARRIVE guidelines (IICARus). Res Integr Peer Rev 4:12], [Hooijmans CR, Rovers MM, de Vries RBM et al (2014) SYRCLE’s risk of bias tool for animal studies. BMC Med Res Methodol 14:43], [Hooijmans CR, de Vries RBM, Ritskes-Hoitinga M et al (2018) GRADE Working Group. Facilitating healthcare decisions by assessing the certainty in the evidence from preclinical animal studies. PLoS One 13(1):e0187271], [Jin Y, Sanger N, Shams I et al (2018) Does the medical literature remain inadequately described despite having reporting guidelines for 21 years? – A systematic review of reviews: an update. J Multidiscip Healthc 11:495–510], [Kilkenny C, Browne WJ, Cuthill C et al (2010) Improving bioscience research reporting: the ARRIVE guidelines for reporting animal research. PLoS Biol 8:e1000412; ARRIVE: https://www.nc3rs.org.uk/arrive-guidelines], [Kimmelman J, Mogil JS, Dirnagl U (2014) Distinguishing between exploratory and confirmatory preclinical research will improve translation. PLoS Biol 12(5):e1001863], [Knopp KL, Stenfors C, Baastrup C et al (2015) Experimental design and reporting standards for improving the internal validity of pre-clinical studies in the field of pain: consensus of the IMI-Europain consortium. Scand J Pain 7(1):58–70], [Landis SC, Amara SG, Asadullah K et al (2012) A call for transparent reporting to optimize the predictive value of preclinical research. Nature 490:187–191; and https://www.nih.gov/research-training/rigor-reproducibility/principles-guidelines-reporting-preclinical-research], [Langhof H, Chin WWL, Wieschowski S et al (2018) Preclinical efficacy in therapeutic area guidelines from the U.S. Food and Drug Administration and the European Medicines Agency: a cross-sectional study. Br J Pharmacol 175(22):4229–4238], [Latta-Mahieu M, Elmer B, Bretteville A et al (2018) Systemic immune-checkpoint blockade with anti-PD1 antibodies does not alter cerebral amyloid-β burden in several amyloid transgenic mouse models. Glia 66(3):492–504], [Macleod MR (2015) Prof Benchie and Dr Athena-a modern tragedy. Evid Based Preclin Med 2 (1):16–19], [Macleod MR, Fisher M, O’Collins V et al (2009) Good laboratory practice: preventing introduction of bias at the bench. Stroke 40(3):e50–e52], [Nosek BA, Ebersole CR, DeHaven AC et al (2018) The preregistration revolution. Proc Natl Acad Sci U S A 115(11):2600–2606], [Peers IS, Ceuppens PR, Harbron C (2012) In search of preclinical robustness. Nat Rev Drug Discov 11(10):733–734], [Pianta MJ, Makrai E, Verspoor KM et al (2018) Crowdsourcing critical appraisal of research evidence (CrowdCARE) was found to be a valid approach to assessing clinical research quality. J Clin Epidemiol 104:8–14], [Prinz F, Schlange T, Asadullah K (2011) Believe it or not: how much can we rely on published data on potential drug targets? Nat Rev Drug Discov 10(9):712], [Scott S, Kranz JE, Cole J et al (2008) Design, power, and interpretation of studies in the standard murine model of ALS. Amyotroph Lateral Scler 9(1):4–15], [Sena ES, Currie GL, McCann SK et al (2014) Systematic reviews and meta-analysis of preclinical studies: why perform them and how to appraise them critically. J Cereb Blood Flow Metab 34 (5):737–742], [ter Riet G, Korevaar DA, Leenaars M et al (2012) Publication bias in laboratory animal research: a survey on magnitude, drivers, consequences and potential solutions. PLoS One 7:e43404], [van der Worp HB, Howells DW, Sena ES et al (2010) Can animal models of disease reliably inform human studies? PLoS Med 7(3):e1000245], [Wallach JD, Boyack KW, Ioannidis JPA (2018) Reproducible research practices, transparency, and open access data in the biomedical literature, 2015–2017. PLoS Biol 11:e2006930], [Wieschowski S, Chin WWL, Federico C et al (2018) Preclinical efficacy studies in investigator brochures: do they enable risk-benefit assessment? PLoS Biol 16(4):e2004879], [Wilkinson MD, Dumontier M, Aalbersberg IJ et al (2016) The FAIR guiding principles for scientific data management and stewardship. Sci Data 3:160018], [Wodarski R, Delaney A, Ultenius C et al (2016) Cross-centre replication of suppressed burrowing behaviour as an ethologically relevant pain outcome measure in the rat: a prospective multicentre study. Pain 157(10):2350–2365],))

#oa-note()
