#import "../template.typ": *
#import "../captions.typ": figc, imgfigc, tabc, figcaps, tabcaps
#import "../figures/ch03.typ": *

// ================= 第 3 章 =================
#h1[第 3 章　增材制造中的标准化]

#authors(
  [Eujin Pei、Israt Kabir],
  [伦敦布鲁内尔大学（UBRUN），英国伦敦],
)

#h2[3.1　标准简介]

标准是一种公开文件，以规则、定义、方法、术语或操作规程的形式描述技术规范或一组指南。标准为规定或表示产品提供了统一的参考来源。工业革命之前，来自不同地方的制造商通常会比较并仿制零部件的尺寸与规格，以与原型保持一致。随着大批量生产使零件在不同工厂制造，国家标准对于提供材料、尺寸和工艺方面的统一信息变得至关重要。

#h3[3.1.1　标准的意义]

标准把每个部门——包括若干行业、学术机构和整个社会——的程序、最佳实践和指南加以规范化。它体现了良好实践，建立起与客户或用户之间的信任，提高生产率与效率，降低成本并增强可持续性。标准的采用与认证对产品和服务质量有重大影响。例如：

#blist((
  [符合既定国际标准的产品更容易出口，并在竞争中占据优势。],
  [标准间接提高生产率，增强商品与服务的可靠性，强化国际竞争力，并为进入海外贸易与市场创造条件。],
  [符合标准可增强消费者对产品的信心与信任，缩短上市时间，并降低重复测试与重复认证的成本。],
))

标准的益处包括：

#blist((
  [精确，不留误解的余地；],
  [使从设计构思到制造的顺利转移过程更加顺畅；],
  [缩短开发时间，加快上市速度；],
  [改善零件的配合与功能；],
  [降低生产成本；],
  [获得更好的质量与更高的产品可靠性；],
  [减少废弃物与废品；],
  [减少关于符合性的争议。],
))

#h3[3.1.2　标准化机构]

图 3.1 给出了该体系三个层面的主要参与方及其在标准制定中的轨迹。标准化机构是经正式认可、负责制定与实施标准和认证的组织。这些组织主要以国家、区域和国际标准化机构三种不同层面的形式作为一个联合体系运作。国家标准化机构（NSB）和国家电工委员会（NC）是区域与国际体系内标准制定的国家接入点，通常每个国家一个成员。它们在适用的情况下分发并销售已实施的区域与国际标准，并撤销与之冲突的国家标准 [1]。

标准化机构的区域层面在一个由若干成员国（例如欧盟）组成的区域内运作。这些国家共享单一市场进行贸易和经营。例如，欧洲标准化组织（ESO）在欧洲单一市场和自由贸易区内制定并实施共同的标准化体系。ESO 由三个正式认可的组织组成，即欧洲标准化委员会（CEN）、欧洲电工标准化委员会（CENELEC）和欧洲电信标准协会（ETSI）。

#figc("3.1", fig-3-1())

为确保消费者保护与产品互操作性，它们促进跨境贸易并鼓励创新、技术开发、环境保护和商业增长。ESO 与欧盟委员会密切合作，确保标准与任何相关欧盟立法相符。ESO 在以下业务领域内工作，如图 3.2 所示。

#figc("3.2", fig-3-2())

标准化机构的国际层面由三个独立组织组成：国际标准化组织（ISO）、国际电工委员会（IEC）和国际电信联盟（ITU）。它们制定自愿性、基于共识、与市场相关的国际标准，以支持创新并应对全球挑战。2001 年，ISO、IEC 和 ITU 成立了世界标准合作组织（WSC），以加强三个组织的标准体系。WSC 汇集了来自世界各地若干 NSB 的专家，共享知识并在必要时实施国际标准。

#strong[《维也纳协定》]

1991 年，ISO 与 ESO 签署了《维也纳协定》，以避免支持国际贸易的各组织之间出现混乱、冲突与重叠。该协定强调，世界贸易组织（WTO）行为守则规定国际标准化优先于国家标准化。这是因为国际标准旨在帮助协调国家标准与技术法规，从而减少贸易技术壁垒。《维也纳协定》为 ISO 与 CEN 之间的合作提供了三种主要模式，即：(1) 通信/信息交换；(2) 会议上的相互代表；(3) 在国际与欧洲层面并行批准标准。当一项国际标准同时被批准为欧洲标准时，它自动成为所有 CEN 成员国的国家标准。CEN 成员国必须在国家层面承认所有欧洲标准的地位，并撤销任何已有的、与之冲突的国家标准。

#h2[3.2　AM 标准]

#h3[3.2.1　AM 标准的结构]

ASTM International 与国际标准化组织（ISO）签署了伙伴标准制定组织（PSDO）合作协议，以管理 ASTM International 增材制造技术 F42 委员会与 ISO 增材制造技术委员会 261 之间持续的合作。该协议旨在加快将 ASTM International 标准采纳为 ISO 国际标准的进程；由 ASTM International 正式采纳已发布的 ISO 标准；维护已发布的标准、出版物、版权及其他商业安排。

由此形成了图 3.3 所示的三层 AM 标准结构。通用 AM 标准分为十个类别，包括试验方法、设计指南、数据格式、术语、测试制件、合格鉴定指南、安全、系统性能与可靠性、比对试验规程以及检验方法。该层又细分为三类，分别规定原材料、工艺/设备以及成品。另一类 AM 标准则聚焦于 AM 的材料、工艺合格鉴定及其应用。

在国家、区域和国际层面从事 AM 标准化与认证工作的三个关键组织是 ASTM International、CEN 和 ISO。下文进一步简要介绍相应 AM 技术委员会的历史与范围。

#figc("3.3", fig-3-3())

#h3[3.2.2　ASTM International / ASTM F42]

#strong[历史]

#strong[ASTM International]

ASTM International 是一个标准化与测试组织，总部位于美国宾夕法尼亚州西康舍霍肯。它于 1898 年由一组铁路工程师和科学家在宾夕法尼亚州创立，由化学家 Charles Benjamin Dudley 领导，旨在解决快速发展的铁路行业中频繁发生的断轨问题。该组织最初称为“美国材料与试验协会”（American Society for Testing and Materials），2001 年更名为“ASTM International”。协会拥有 30,000 多名会员，分为用户、生产者、消费者、学者和顾问。它在比利时、加拿大、中国、墨西哥和美国哥伦比亚特区设有若干办事处。

#strong[ASTM F42]

第一个 AM 标准技术委员会 ASTM F42 于 2009 年在 ASTM International 内成立。该委员会拥有 725 名以上成员（其中 154 名来自美国以外）和九个技术分委员会。各分委员会独立编制了 40 多份文件，并与国际标准化组织（ISO）开展合作。该委员会与 NASA、NIST、FAA、FDA、DOD、CMH-17 等建立了战略关系。

#strong[ASTM F42 的范围]

AM 技术委员会 ASTM F42 致力于通过制定增材制造技术标准来推广知识、激励研究并推动技术实施。该委员会的工作是与 ASTM 其他技术委员会以及具有共同或相关利益的其他国家和国际组织协调。它设有九个分委员会，涉及与 AM 工艺链及应用相关的不同主题。ASTM F42 的每个主要分委员会由若干工作组组成，分别处理技术委员会所涵盖的一般主题领域内的特定部分，如表 3.1 所示。

#tabc("3.1", datatable(
  ([分委员会], [名称 / 工作组]),
  (
    ([F42.01], [试验方法]),
    ([F42.04], [设计]),
    ([F42.05], [材料与工艺\ \ F42.05.01 金属；F42.05.02 聚合物；F42.05.05 陶瓷]),
    ([F42.06], [环境、健康与安全]),
    ([F42.07], [应用\ \ F42.07.01 航空；F42.07.02 航天；F42.07.03 医疗/生物；F42.07.04 运输/重型机械；F42.07.05 船舶；F42.07.06 电子；F42.07.07 建筑；F42.07.08 石油/天然气；F42.07.09 消费品；F42.07.10 能源]),
    ([F42.08], [数据]),
    ([F42.90], [执行\ \ F42.90.01 战略规划；F42.90.02 奖项；F42.90.05 研究与创新]),
    ([F42.91], [术语]),
    ([F42.95], [ISO/TC 261 的美国技术咨询组（US TAG）]),
  ),
  widths: (0.7fr, 3.3fr),
  size: 8.6pt,
))

#h3[3.2.3　CEN/TC 438]

#strong[历史]

CEN 是欧洲标准与技术规范的主要提供者。根据 98/34/EC 指令，它是唯一获认可的欧洲组织，负责除电工技术（CENELEC）和电信（ETSI）之外所有经济活动领域的欧洲标准的规划、起草与采纳。34 个国家成员共同努力制定自愿性欧洲标准（EN）。成员国包括欧盟（EU）的 27 个国家、欧洲自由贸易联盟（EFTA）的 3 个国家（冰岛、挪威和瑞士）、前南斯拉夫马其顿共和国（FYROM）、土耳其和英国。克罗地亚标准协会（HZN）也是 CEN/CENELEC 网络的一部分。

#strong[CEN TC 438]

CEN/TC 438“增材制造”委员会成立于 2015 年，旨在对 AM 的工艺、其工艺链（硬件与软件）、试验程序、环境问题、质量参数、供货协议、基础原理和术语进行标准化。CEN/TC 438 与 ISO/TC 261 和 ASTM F42 合作，在欧洲制定并实施 AM 标准。该委员会还推荐与航空、医疗、三维制造和数据保护相关的新项目。它已在 AM 领域发布了 12 份文件并制定了 29 项工作计划。

#strong[CEN TC 438 的范围]

CEN/TC 438 的主要目标是尽可能基于国际标准化工作，提供一套完整的关于工艺、试验程序、质量参数、供货协议、基础原理和术语的欧洲标准。其宗旨是应用与 ISO/TC 261 增材制造委员会签订的《维也纳协定》，以确保一致性与协调统一。此外，委员会还力求加强欧洲研究计划与 AM 标准化之间的联系，并确保欧洲 AM 标准化的可见度。

#h3[3.2.4　ISO/TC 261]

#strong[历史]

#strong[ISO]

国际标准化组织（ISO）是由代表 164 个国家 NSB 的网络组成，并与联合国、世界贸易组织等国际组织合作。它于 1946 年由来自 25 个国家的代表创立，1947 年开始运作。

#strong[ISO/TC 261]

ISO 技术委员会 ISO/TC 261 专门从事增材制造标准化活动。该委员会于 2011 年成立，此前德国标准化学会（DIN）依据 VDI 指南（Verein Deutscher Ingenieure，德国工程师协会）提出倡议。委员会由 26 个参与成员和 9 个观察成员 NSB 组成（见表 3.2），参与 AM 标准的制定。

#strong[ISO/TC 261 的范围]

ISO/TC 261 委员会的范围是在 AM 领域制定标准，涉及其工艺、术语与定义、工艺链（硬件与软件）、试验程序、质量参数、供货协议以及各类基础原理。表 3.3 展示了已发布与在研标准文件的数量以及参与该过程的成员数量。

#tabc("3.2", {
  let parts = (
    ("SA", "澳大利亚"), ("NBN", "比利时"), ("ABNT", "巴西"), ("SCC", "加拿大"), ("SAC", "中国"), ("DS", "丹麦"), ("SFS", "芬兰"), ("AFNOR", "法国"), ("DIN", "德国"), ("NSAI", "爱尔兰"), ("SII", "以色列"), ("UNI", "意大利"), ("JISC", "日本"), ("KATS", "韩国"), ("NEN", "荷兰"), ("SN", "挪威"), ("BPS", "菲律宾"), ("PKN", "波兰"), ("IPQ", "葡萄牙"), ("GOST R", "俄罗斯联邦"), ("SSC", "新加坡"), ("UNE", "西班牙"), ("SIS", "瑞典"), ("SNV", "瑞士"), ("BSI", "英国"), ("ANSI", "美国"),
  )
  let obs = (
    ("ASI", "奥地利"), ("UNMZ", "捷克共和国"), ("ISIRI", "伊朗伊斯兰共和国"), ("JSMO", "约旦"), ("ILNAS", "卢森堡"), ("NZSO", "新西兰"), ("ASRO", "罗马尼亚"), ("SABS", "南非"), ("TSE", "土耳其"),
  )
  let rows = ()
  let n = calc.max(parts.len(), obs.len())
  for i in range(n) {
    let p = if i < parts.len() { parts.at(i) } else { ("", "") }
    let o = if i < obs.len() { obs.at(i) } else { ("", "") }
    rows.push((p.at(0), p.at(1), o.at(0), o.at(1)))
  }
  set text(size: 8.2pt)
  table(
    columns: (0.8fr, 1.3fr, 0.9fr, 1.9fr),
    stroke: 0.45pt + luma(185),
    inset: (x: 4pt, y: 2.6pt),
    align: (left + horizon, left + horizon, left + horizon, left + horizon),
    fill: (x, y) => if y == 0 { luma(236) } else { none },
    table.cell(colspan: 2, align: center + horizon, text(weight: "bold")[参与成员（26）]),
    table.cell(colspan: 2, align: center + horizon, text(weight: "bold")[观察成员（9）]),
    ..rows.flatten(),
  )
})

#tabc("3.3", datatable(
  ([指标], [数量]),
  (
    ([ISO/TC 261 直接负责的已发布 ISO 标准], [14]),
    ([ISO/TC 261 直接负责的在研 ISO 标准], [30]),
    ([参与成员], [26]),
    ([观察成员], [7]),
  ),
  widths: (3.2fr, 0.8fr),
  size: 8.8pt,
))

#strong[TC 261 的结构]

ISO/TC 261 技术委员会由八个工作组（WG）组成。其中五个工作组独立工作，三个工作组与另一个技术委员会联合工作。表 3.4 列出了各工作组及其在标准制定中涉及的领域。

WG 1 负责 AM 工艺链中使用的各实体的术语与定义。WG 2 处理工艺、系统和材料规范。AM 中的试验与质量控制标准化由 WG 3 开展。WG 4 制定 AM 的数据与设计标准方面的内容。WG 6 致力于与环境、健康和安全相关的问题。有两个联合工作组 JWG 10 和 JWG 11，分别与其他 ISO 技术委员会和分委员会在航空航天应用和塑料领域的 AM 方面开展合作。另有一个联合工作组（Joint ISO/TC 150 - ISO/TC 261 WG）负责外科植入物应用中的 AM，目前已并入技术委员会 TC 150。迄今为止，ISO/TC 261 已发布 19 项 AM 标准，并正在开发另外 35 个项目，详见附录 A。

#tabc("3.4", datatable(
  ([工作组], [工作组名称]),
  (
    ([ISO/TC 261/WG 1], [术语]),
    ([ISO/TC 261/WG 2], [工艺、系统和材料]),
    ([ISO/TC 261/WG 3], [试验方法与质量规范]),
    ([ISO/TC 261/WG 4], [数据与设计]),
    ([ISO/TC 261/WG 6], [环境、健康与安全]),
    ([ISO/TC 261/JWG 10], [Joint ISO/TC 261—ISO/TC 44/SC 14 WG：航空航天应用中的增材制造]),
    ([ISO/TC 261/JWG 11], [Joint ISO/TC 261—ISO/TC 61/SC 9 WG：塑料用增材制造]),
    ([ISO/TC 261/JWG 12], [Joint ISO/TC 261—ISO/TC 150 WG：外科植入物应用中的增材制造]),
  ),
  widths: (1.1fr, 2.9fr),
  size: 8.6pt,
))

#h2[3.3　标准的阅读、编写与检索]

#h3[3.3.1　阅读标准]

制定标准的规则记录在 ISO/IEC 导则中。这些文件在 ISO 网站上公开提供。ISO/IEC 导则提供了制定国际标准及其他出版物的必要程序。导则第 1 部分包含标准制定中应遵循的规定，第 2 部分说明标准草案文件的结构与编写方法。

#strong[阅读标题]

标准文件的标题最多由三个要素组成：(a) 引导要素、(b) 主体要素、(c) 补充要素。引导要素给出一般主题领域；主体要素指出文件相对于该主题领域的主要主题内容；补充要素指明文件所从属的一般主题领域中的特定类别，用以区分该文件。对于某些文件标题，引导要素和补充要素可以是可选的。例如，以下标题属于一项已发布的 AM 标准，展示了不同领域或要素：

增材制造（一般领域或引导要素）——通用原则（特定领域或主体要素）——第 2 部分：工艺类别与原料概述（细节领域或补充要素）。

#strong[阅读前言]

前言是标准文件中资料性的必备要素。前言提供有关负责发布文件的组织、编制该文件的委员会、编制文件所依据的程序与规则、投票过程、法律免责声明，以及本文件与其他文件之间关系等信息。典型的 ISO 标准文件前言是包含若干段落的一节。前言的内容分为两部分：一般部分和特定部分。一般部分是固定文本，提供有关负责组织的信息、关于文件的通用与法律文本以及内容编制所依据的程序与规则。前言的特定部分由委员会秘书处提供，给出技术委员会及其他内部组织的名称、本文件与其他文件的关系、修订说明以及使用附加语言的说明。

#strong[阅读结构]

所有文件都必须以以下固定结构开头，包括范围、规范性引用文件和术语与定义。范围清楚地界定文件的主题及涵盖的方面，从而表明文件的适用界限（或其中部分的界限）。范围为简洁起见，可作为书目用途（例如摘要）的概述。规范性引用文件条款以资料形式列出正文中引用的文件，这些文件的全部或部分内容构成本文件的要求。引用文件在正文中的引用方式决定其是否被列入规范性引用文件，例如，对要求使用的文件使用“应（Shall）”一词。例如，“试验应按照 ISO 12345 进行”。使用“应”表示必须严格遵守文件要求，不允许偏离。术语与定义提供文件中使用的某些术语的信息。表 3.5 展示了术语与定义是如何纳入标准文件的。

#tabc("3.5", {
  set text(size: 8.4pt)
  set par(first-line-indent: 0pt, leading: 0.76em)
  table(
    columns: (0.75fr, 3.25fr),
    stroke: 0.45pt + luma(185),
    inset: (x: 4.5pt, y: 3.5pt),
    align: (left + top, left + top),
    fill: (x, y) => if y == 0 { luma(236) } else { none },
    text(weight: "bold")[术语], table.cell(align: center + horizon, text(weight: "bold")[定义]),
    [2.1.2　条号\ \ 增材制造（additive manufacturing）　首选术语\ \ AM　缩写术语],
    [从三维模型数据出发，通过连接材料（2.6.1）\* 制造零件（2.6.1）\* 的过程，通常逐层（2.3.10）\* 进行，与减材制造和成形制造方法学相对照\ \ 定义　　\* 交叉引用\ \ \ 条目注 1：历史术语：additive fabrication、additive processes、additive techniques、additive layer manufacturing、layer manufacturing、solid freeform fabrication 和 freeform fabrication\ \ 注或示例\ \ 条目注 2：“增材（additive-）”“减材（subtractive-）”和“成形（formative-）”制造方法学的含义在附录 A 中进一步讨论\ \ [ISO/ASTM 52900:2015(en) Additive manufacturing—General principles—Terminology]\ \ 来源],
  )
})

规范性引用文件、术语与定义是必备要素。每一份 ISO 标准文件都应设置这一节。如果这些条款没有要求，则应留空。

#h3[3.3.2　编写标准]

标准的制定以达成共识为基础。国家标准的制定通常是为了满足纯粹的国家利益或开辟新的工作领域，但这往往会在某个阶段导致其上升为国际标准或欧洲标准。鉴于当今大多数行业和供应链的全球性质，跨国公司往往倾向于引用国际标准，以便在所有子公司和地区使用同一项标准。就欧洲工作而言，其中一些与欧洲指令相关，而欧洲指令是欧盟制定的立法框架。在某些领域，根据行业、部门或供应链的性质，欧洲标准可能更为合适。

#figc("3.4", fig-3-4())

#strong[标准制定阶段]

标准制定的项目管理包括提案、准备、委员会、征询、批准和出版阶段，如图 3.4 所示。

提案阶段（10）是第一步，确认该主题领域确实需要一项新的国际标准。使用表格 4 向委员会提交新工作项目提案（NWIP）进行表决。表决应使用电子投票门户。被提名为项目负责人的姓名填在表格上。

准备阶段（20）在上级委员会成立工作组以编写工作草案（WD）时开始。工作组由专家和召集人（通常是项目负责人）组成。在此阶段，专家们继续关注版权、专利和合格评定方面的问题。连续的工作草案不断传阅，直到专家们确信已制定出所能达到的最佳方案。随后草案转交工作组的上级委员会，由后者决定进入下一阶段。

委员会阶段（30）是可选阶段。在此阶段，工作组的草案与上级委员会成员共享。如果委员会采用此阶段，委员会草案（CD）将分发给委员会成员，成员随后使用电子投票门户发表意见并投票。可连续分发委员会草案，直至就技术内容达成共识。

征询阶段（40）是委员会秘书将国际标准草案（DIS）提交给 ISO 中央秘书处的阶段。随后草案分发给所有 ISO 成员，他们有 3 个月时间投票和发表意见。如果委员会 P 成员（积极成员）的三分之二赞成，且反对票不超过投票总数的四分之一，则 DIS 获得批准。如果 DIS 获批准，项目直接进入出版阶段。不过，委员会领导层可以在需要时决定加入 FDIS 阶段。

批准阶段（50）在 DIS 已获批准时可自动跳过。然而，如果草案在 DIS 阶段收到意见后经过重大修订（即使 DIS 已经批准），委员会也可以决定进行此阶段。如果采用此阶段，委员会秘书将最终国际标准草案（FDIS）提交给 ISO 中央秘书处（ISO/CS）。随后 FDIS 分发给所有 ISO 成员进行为期两个月的投票。如果委员会 P 成员的三分之二多数赞成，且反对票不超过投票总数的四分之一，则标准获得批准。

出版阶段（60）是秘书提交最终文件供出版的阶段。最终文本只进行编辑性更正。标准由 ISO 中央秘书处作为国际标准出版。在标准出版之前，委员会秘书和项目负责人有两周的签署确认期。

#h2[3.4　结论]

在制造语境下，标准是包含用于规定已制造零件的原理、规则和指南的文件。它们由相关领域的专家组在建立共识的基础上制定。从工业革命到大批量生产，再到信息技术的发展，标准在提高效率、增强消费者对产品的信心与信任、缩短上市时间以及降低重复测试或重复认证成本方面发挥着重要作用。这一点尤为重要，特别是在新技术、新材料、新工艺和新应用不断演进的增材制造领域。

#h2[3.5　外部资源]

以下链接提供了关于 ISO 标准及其他资源的更多详细信息：

#nlist((
  [ISO 在线：www.iso.org],
  [ISO 在线委员会列表：https://www.iso.org/technical-committees.html],
  [ISO/IEC 导则（包括第 1 部分和第 2 部分、合并的 ISO 补充文件及 JTC 1 补充文件）：www.iso.org/directives],
  [不同 ISO 交付物的说明：https://www.iso.org/deliverablesall.html],
  [ISO 成员列表：www.iso.org/isomembers],
  [ISO 交付物的开发阶段：https://www.iso.org/stages-and-resources-for-standards-development.html],
  [如何编写标准：www.iso.org/iso/how-to-write-standards.pdf],
  [ISO 行为守则：https://www.iso.org/publication/PUB100397.html],
  [利益相关方参与指南与工具：https://www.iso.org/resources.html],
))

#h2[参考文献]

#reflist((
  [CEN-CENELEC.：CEN Community—List of members（2021）。https://standards.cencenelec.eu/dyn/www/f?p=CEN:5，访问日期 2021 年 10 月 12 日。],
  [Kelly, S.：Introduction to standards—Brunel University [Power Point presentation]。Teaching Materials Brunel University London，英国，British Standards Institute（2019）。],
  [CEN-CENELEC.：CEN sectors（2021a）。https://www.cencenelec.eu/areas-of-work/cen-sectors/，访问日期 2021 年 10 月 12 日。],
  [CEN-CENELEC.：CENELEC sectors（2021b）。https://www.cencenelec.eu/areas-of-work/cenelec-sectors/，访问日期 2021 年 10 月 12 日。],
  [ETSI.：Search & browse standards（2021）。https://www.etsi.org/standards#Pre-defined%20Collections，访问日期 2021 年 10 月 12 日。],
  [ISO.：About us（2021）。https://www.iso.org/about-us.html#23，访问日期 2021 年 10 月 13 日。],
  [ISO.：Structure and governance（2021a）。https://www.iso.org/structure.html，访问日期 2021 年 10 月 13 日。],
  [CEN-CENELEC.：ISO and IEC（2021c）。https://www.cencenelec.eu/european-standardization/international-cooperation/iso-and-iec/，访问日期 2021 年 10 月 12 日。],
  [The Vienna Agreement—FAQs.（2016）。https://boss.cen.eu/media/CEN/ref/va_faq.pdf，访问日期 2021 年 10 月 12 日。],
  [ASTM F42/ISO TC 261 Develops Additive Manufacturing Standards.：ASTM International，第 2 页（2021）。https://www.astm.org/COMMIT/F42_AMStandardsStructureAndPrimer.pdf，访问日期 2021 年 10 月 13 日。],
  [Gerard, B.：What is ASTM international? [Blog] craftech blog（2015）。https://web.archive.org/web/20170425235851/http://info.craftechind.com/blog/what-is-astm-international，访问日期 2021 年 10 月 13 日。],
  [ASTM International.：Committee F42 on additive manufacturing technologies（2021）。https://www.astm.org/COMMITTEE/F42.htm，访问日期 2021 年 10 月 13 日。],
  [ASTM International.：Committee F42 On additive manufacturing technologies—scope（2021a）。https://www.astm.org/COMMIT/SCOPES/F42.htm，访问日期 2021 年 10 月 13 日。],
  [ASTM International.：Committee F42 On additive manufacturing technologies—published standards under F42 jurisdiction（2021b）。https://www.astm.org/COMMIT/SUBCOMMIT/F42.htm，访问日期 2021 年 10 月 13 日。],
  [CEN/TC 438 Business Plan.：CEN，第 3 页（2015）。https://standards.cencenelec.eu/BP/1961493.pdf，访问日期 2021 年 10 月 13 日。],
  [My ISO job: What delegates and experts need to know（2018）。https://www.iso.org/files/live/sites/isoorg/files/archive/pdf/en/my_iso_job.pdf，访问日期 2021 年 10 月 13 日。],
  [ISO.：ISO/TC 261—Additive manufacturing—About（2021b）。https://committee.iso.org/home/tc261，访问日期 2021 年 10 月 13 日。],
  [ISO.：ISO-ISO/TC 261—Participation（2021c）。https://www.iso.org/committee/629086.html?view=participation，访问日期 2021 年 10 月 13 日。],
  [ISO.：Technical Committee ISO/TC261 Additive manufacturing（2021d）。https://www.iso.org/committee/629086.html，访问日期 2021 年 10 月 13 日。],
  [ISO.：Standards by ISO/TC 261—Additive manufacturing（2021e）。https://www.iso.org/committee/629086/x/catalogue/p/1/u/0/w/0/d/0，访问日期 2021 年 10 月 13 日。],
  [ISO/IEC Directives, Part 2, Principles and rules for the structure and drafting of ISO and IEC documents（2018）。https://isotc.iso.org/livelink/livelink/fetch/2000/2122/4230450/4230456/ISO_IEC_Directives%2C_Part_2%2C_Principles_and_rules_for_the_structure_and_drafting_of_ISO_and_IEC_documents_-_2018_%288th_edition%29_-_PDF.pdf?nodeid=19685788&vernum=-2，访问日期 2021 年 10 月 13 日。],
  [International Organization for Standardization.：Additive manufacturing—general principles—terminology（ISO/ASTM 52900:2015）（2015）。https://www.iso.org/standard/69669.html?browse=tc],
))
