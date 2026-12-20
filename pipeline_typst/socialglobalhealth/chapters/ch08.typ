#import "../template.typ": *

// 图 8.1 CeTZ 重绘：TyDI 概念与参数示意图（中文标注）
#let fig81() = canvas({
  import draw: *
  let ink = rgb("#1a3d45")
  let linec = rgb("#264f58")
  let hexfill = rgb("#d9dedc")
  let diafill = rgb("#5f6766")
  let fs = 7.2pt

  // 外圆：理论成分
  draw.circle((8.4, 5.4), radius: 4.25, fill: none, stroke: 0.85pt + ink)

  // 六边形：干预设计
  let hex = ((8.4, 9.55), (12.2, 7.55), (12.2, 3.35), (8.4, 1.3), (4.6, 3.35), (4.6, 7.55))
  draw.line(..hex, close: true, fill: hexfill, stroke: 0.85pt + ink)

  // 菱形：现实世界实施
  let dia = ((8.4, 9.15), (10.75, 5.35), (8.4, 1.55), (6.05, 5.35))
  draw.line(..dia, close: true, fill: diafill, stroke: 0.85pt + ink)

  // 零实施中心点
  draw.circle((8.4, 5.35), radius: 0.13, fill: black, stroke: none)

  // 设计缺陷：顶端尺寸箭头
  draw.line((8.4, 9.55), (8.4, 9.68), stroke: 0.7pt + ink, mark: (end: "stealth"))
  draw.line((8.4, 9.68), (8.4, 9.55), stroke: 0.7pt + ink, mark: (end: "stealth"))
  draw.line((8.4, 9.68), (8.4, 9.55), stroke: 0.7pt + ink)
  draw.line((8.4, 9.68), (8.4, 9.55), stroke: 0.7pt + ink, mark: (end: "stealth"))
  draw.line((8.4, 9.55), (8.62, 9.55), stroke: 0.6pt + ink)
  draw.line((8.62, 9.55), (8.62, 9.68), stroke: 0.6pt + ink, mark: (start: "stealth"))
  draw.line((8.62, 9.68), (8.62, 9.55), stroke: 0.6pt + ink, mark: (start: "stealth"))
  draw.line((8.4, 9.68), (8.4, 9.68), stroke: 0.6pt + ink)
  draw.line((8.4, 9.55), (8.4, 9.68), stroke: 0.6pt + ink, mark: (end: "stealth"))
  draw.content((8.75, 9.62), text(size: fs, fill: ink)[设计缺陷], anchor: "west")

  // 实施指数：中心点 → 菱形右顶点（原图向右）
  draw.line((8.4, 5.35), (10.75, 5.35), stroke: 0.7pt + white, mark: (end: "stealth"))
  draw.content((9.25, 5.58), block(width: 1.9 * 1cm, {
    set par(first-line-indent: 0pt, leading: 0.55em, justify: false)
    set text(size: fs, fill: white)
    [实施指数]
  }), anchor: "center")

  // 适应指数：中心点 ↔ 六边形左下顶点
  draw.line((8.4, 5.35), (4.6, 3.35), stroke: 0.7pt + ink, mark: (both: "stealth"))
  draw.content((6.15, 4.18), text(size: fs, fill: ink)[适应指数], anchor: "center")

  // 实施缺陷：六边形左下边旁的尺寸线
  draw.line((5.75, 5.05), (4.2, 3.95), stroke: 0.7pt + ink, mark: (both: "stealth"))
  draw.content((4.65, 5.05), text(size: fs, fill: ink)[实施缺陷], anchor: "center")

  // 图例
  draw.content((0.35, 4.45), text(size: fs + 0.5pt, weight: "bold", fill: ink)[图例], anchor: "west")
  // 圆形
  draw.circle((0.65, 3.75), radius: 0.2, fill: none, stroke: 0.8pt + ink)
  draw.content((1.05, 3.75), text(size: fs, fill: ink)[理论成分], anchor: "west")
  // 六边形（小）
  let hx = ((0.65, 3.25), (0.88, 3.12), (0.88, 2.88), (0.65, 2.75), (0.42, 2.88), (0.42, 3.12))
  draw.line(..hx, close: true, fill: hexfill, stroke: 0.7pt + ink)
  draw.content((1.05, 3.0), text(size: fs, fill: ink)[干预设计], anchor: "west")
  // 菱形（小）
  let dx = ((0.65, 2.45), (0.9, 2.12), (0.65, 1.79), (0.4, 2.12))
  draw.line(..dx, close: true, fill: diafill, stroke: 0.7pt + ink)
  draw.content((1.05, 2.12), text(size: fs, fill: ink)[现实世界实施], anchor: "west")
  // 实心点
  draw.circle((0.65, 1.45), radius: 0.13, fill: black, stroke: none)
  draw.content((1.05, 1.45), text(size: fs, fill: ink)[零实施], anchor: "west")
})

#chaphead(8, [中低收入国家孕产妇健康干预的设计、实施与评估], authors: ("阿杜拉格贝米·班克-托马斯", "埃杰迈·埃博雷梅"), en: "Issues in Design, Implementation, and Evaluation of Maternal Health Interventions in Low- and Middle-Income Countries")

=== 引言

尽管为加强卫生系统和改善健康结果投入了多种努力，许多全球公共卫生挑战仍未解决，同时新挑战不断出现。许多孕产妇健康干预已得到实施，其中若干未能达到预期结果。已有研究确认，未能实现期望结果可能与干预的设计方式（设计失败）或实施方式（实施失败）有关（Allen and Gunderson, 2011）。在全球公共卫生中，没有哪个领域比孕产妇健康更能凸显这些失败。在孕产妇健康领域，尽管自 2000 年以来全球孕产妇死亡减少了 38%，每年仍有 29.5 万名女性死于妊娠和分娩并发症。几乎所有孕产妇死亡都发生在低收入和中等收入国家（LMICs），其中尼日利亚占全球负担的五分之二以上。“可持续发展目标”的一个关键指标是到 2030 年将全球孕产妇死亡率降至每 10 万活产 70 例以下（United Nations, 2016）。本章将运用在尼日利亚实施的两项孕产妇健康干预案例研究，凸显并讨论中低收入国家孕产妇健康干预与政策的设计、实施和评估问题。

=== 孕产妇健康干预

Nyamtema 等人（2011）发现，已实施多种旨在改善孕产妇结果的供给侧和需求侧循证干预。总体而言，供给侧干预实施得更多，因为有证据表明，约三分之二的孕产妇死亡可通过优质产科照护预防。这些干预包括培训卫生工作者、改善药品供应、建立并加强血库、强化转诊系统、建设综合急诊产科照护设施、建立孕产妇待产之家以及流动孕产妇健康服务。相反，已实施的需求侧干预包括社区健康教育、代金券计划、资助救护车或产科并发症贷款的社区基金、培训传统接生员和/或将其与卫生系统相连接（Nyamtema et al., 2011）。除了确定要实施哪些孕产妇健康干预外，另一个关键考虑是确定这些干预在特定语境中是否有效以及如何有效。

下文描述在尼日利亚实施的两项大规模孕产妇健康干预——“助产士服务计划”（MSS）和“Àbíyè（安全孕产）项目”，并将其作为案例研究，讨论中低收入国家孕产妇健康干预与政策的设计、实施和评估问题。

=== 助产士服务计划（MSS）

认识到不同地缘政治区之间以及城乡之间在孕产妇健康可及性和结果上的显著差异，联邦卫生部（FMOH）持续部署干预以促进公平。2009 年 12 月，尼日利亚启动 MSS，以应对农村地区熟练卫生人员短缺问题——这被视为重要的供给侧约束，与这些地区卫生服务利用率低和健康结果差有关（Abimbola et al., 2012）。该计划主要由 2005 年授予尼日利亚的巴黎俱乐部债务减免协议资助。MSS 被设计为三级政府（地方、州和联邦）之间的协作干预，并通过谅解备忘录正式确定。预期的变革理论是：增加助产士供给将转化为可及性改善、服务利用的质量感知提高、照护满意度提升，并最终降低孕产妇死亡率（Abimbola et al., 2012; Okeke et al., 2015）。

助产士从联邦层面招募并部署到选定的初级卫生中心（PHCs），在那里工作一年。她们获得基本医疗保险，以及来自联邦政府（3 万奈拉，约 200 美元）和州政府（2 万奈拉，约 133 美元）的月度津贴，同时地方政府为助产士提供免费住宿和额外津贴（1 万奈拉，约 66 美元）。通过 MSS，FMOH 聘用新毕业生、失业和退休助产士，以填补农村地区人力资源缺口。计划采用集群模式，选出四个具备基本基础设施和最低设备、且邻近可提供综合急诊产科照护的选定综合医院的合格农村 PHC 设施。MSS 设施的分配主要依据该国不同地缘政治区的估计孕产妇死亡率确定。被视为死亡率极高的东北部和西北部各州各分配 24 个设施；被认为死亡率较高的中北部和南南部各州各分配 16 个设施；而被归为中等死亡率区域的西南部和东南部各州各分配 12 个设施（Okeke et al., 2015）。

采用双重差分方法，结果显示第一年之后产前保健（ANC）利用率提高约 7%，此后未见项目效应。此外，据记录，达到世界卫生组织建议的四次或以上 ANC 就诊次数的证据极少。该计划对熟练接生率的影响也微乎其微（Okeke et al., 2015）。在另一项研究中，总体机构孕产妇死亡率（MMR）从 2009 年 7—12 月的每 10 万活产 789 例降至 2010 年同期的每 10 万活产 572 例。按区域细分，中北部区域机构 MMR 降幅最大，而同期东北部和东南部区域的比率约翻了一番（Abimbola et al., 2012）。根据现有证据，显然扩大助产士供给是必要的，但绝非改善尼日利亚孕产妇健康结果的“灵丹妙药”。

=== Àbíyè（安全孕产）项目

2009 年 10 月，尼日利亚西南部翁多州政府在新当选州长领导下启动了 Àbíyè（安全孕产）项目。该项目是为回应 2008 年尼日利亚人口与健康调查（NDHS）证据而设计：该调查显示翁多州在尼日利亚西南部孕产妇结果最差，MMR 为每 10 万活产 765 例（Ajayi and Akpan, 2020）。项目旨在确保每位孕妇获得优质医疗保健，通过可持续方式消除照护障碍来扩大优质孕产保健的普遍可及性，并根据确定的需求和绩效驱动原则，对该州有限资源进行公平分配。

作为设计的一部分，该州开展了需求评估，以识别州内健康结果差的技术和社会文化驱动因素。评估发现了四个照护阶段中的就医延迟——这些延迟使女性易发生孕产妇死亡——并为每个阶段寻求本土解决方案（Mimiko et al., 2013）。项目中识别出的延迟和部署的策略如下：

#glist(
  [就医延迟：州政府动员“健康巡护员”——受过培训的社区卫生工作者，每人负责社区中 25 名孕妇，在孕期对其进行监测和咨询。孕妇还获得手机，用于与指定的健康巡护员联系；],
  [到达延迟：为健康巡护员提供交通工具（包括摩托车、三轮救护车和四轮救护车），帮助将所负责的孕妇运送到卫生设施；],
  [获得照护延迟：州政府聘用并培训卫生工作者，翻新 5 所 PHC 并新建 11 所。州政府还根据需求评估结果部署策略，确保基本药品和耗材供应；],
  [转诊延迟：强化现有双向转诊系统并建设一个顶点转诊中心。],
)

这些干预最初在该州 18 个地方政府区（LGA）之一试点。试点期间汲取的经验教训帮助识别哪些有效、哪些无效。例如，它帮助政策制定者认识到，采购三轮车作为救护车在紧急情况下运送孕妇并非有效利用资源，因为地形和道路网络差削弱了其效率和效果。试点还导致在全面推广中放弃了向所有孕妇发放手机的计划（Ajayi and Akpan, 2020）。

在一项利用 2013 年和 2018 年 NDHS 比较项目实施前后孕产妇健康指标的研究中，作者报告 ANC 利用率从 2013 年 NDHS 的 80% 提高到 2016 年调查的 98%。作者还报告，在卫生设施分娩的比例从 2013 年 NDHS 的 56.5% 提高到 2016 年调查的 85.6%，增幅为 29.1%（Ajayi and Akpan, 2020）。在一项比较试点 LGA 与对照 LGA 的病例对照研究中，向孕妇提供手机以及改善孕产妇健康服务被认为显著提高了服务利用率，但未观察到对妊娠结果的影响（Oyeyemi and Wynn, 2014）。

=== 审视孕产妇健康干预的设计与实施

每项公共卫生干预都由核心要素和可适应要素组成。两个要素都可被视为回答两个关键问题。核心要素回应“为促成变化而交付了什么？”，可适应要素回应“干预如何在语境中以何种方式交付以促成变化？”核心要素决定干预的影响（Fixsen et al., 2009），而可适应要素使干预适合当地文化、语言或社会政治考量等语境。因此，可适应要素可以修改以贴合语境细微差别，优化有效性。然而，在设计或实施阶段损害核心要素可能导致失败。实施科学领域已发展出旨在提高实施质量和干预有效性的理论、模型与方法（Nilsen, 2015）。具体而言，对全球健康来说，“理论—设计—实施”（TyDI）框架是有用的工具，可支持项目管理者与政策制定者成功设计和实施干预（Eboreime et al., 2020）。

TyDI 框架包含三个主要元素：菱形（代表“现实世界”项目实施）、六边形（代表干预设计）和圆形（代表干预的基础理论）（图 8.1）。这些元素之间的互动可通过两个指数（实施指数和适应指数）和两个缺陷（设计缺陷和实施缺陷）来评估。实施指数衡量干预在现实世界中实施的程度。相反，适应指数衡量所调整项目与干预核心要素的一致程度。理想情况下，干预应在设计和实施中都与核心要素实现最佳契合。但在现实世界中，设计和实施缺陷会发生。实施缺陷是设计中未被实施的组成部分，反映“实际交付的干预”与“设计或计划的干预”之间的差距。所描述的两个案例研究刻画了干预通常如何在设计、实施或两者中受到挑战。

#figcetz([8.1], [TyDI 概念与参数示意图（据原图重绘，中文标注）。], fig81(), width: 78%)

运用 TyDI 框架，MSS 存在一个关键设计缺陷。尽管干预理论考虑了尼日利亚分权（联邦）治理体系，但启动时的调整设计假定了一种强中央集权路径。项目资金、人员（助产士）招募与部署、监测评估系统均由（联邦政府准部级机构）国家初级卫生保健发展署而非州（次国家）政府管理（Okpani and Abimbola, 2016; Eboreime et al., 2017）。在 MSS 评估期间，项目利益相关者认为，这一设计缺陷的后果是：MSS 的同质化设计（以及随之而来的自上而下管理方式）在次国家层面实施中造成了关键挑战。利益相关者认为，项目设计时未考虑语境问题；相反，有缺陷的调整随后被“强加”给他们实施（Okeke et al., 2015）。设计上还有其他问题：像 MSS 那样按疾病负担分配设施是否足够？为了到达卫生设施而需要克服的可及性、出行时间和地理障碍又如何？证据表明，即使在理应拥有所谓“城市优势”的城市环境中，女性在获取设施方面也面临重大挑战，包括交通拥堵、道路状况差和安全部队干扰（Banke-Thomas et al., 2020）。此外，已知女性会因各种原因绕过附近的设施（Kruk et al., 2009; Banke-Thomas et al., 2020）。在许多语境中，这些设计效应具有语境特定性。

MSS 的另一个关键设计考虑是给予熟练卫生人员（如上所述）的激励方案。按照世卫组织指南，有效的卫生工作者激励计划应具有清晰目标、现实可行、能够交付，并反映卫生工作者的需求与偏好。它还应设计有效、具有战略性、切合目的、符合语境、公平、公正透明、可衡量，并纳入财务和非财务要素。MSS 激励方案虽具备其中一些特征，但也有一些未得到处理。该方案是否足以满足卫生工作者的需求仍存疑问，许多人仍需要向亲戚借钱才能维持生计（Ibeh, 2015）。另一个关键设计问题涉及可否根据绩效续签的一年期初始合同是否充足。对于不得不搬迁到农村环境开始工作的卫生工作者来说，一年合同是否足够？我们认为，这种短期合同没有为卫生工作者提供重大职业转变所需的稳定性。

另一个关键问题涉及加入卫生人力队伍的额外助产士是否充足。总共部署了 2,488 名助产士，每个诊所接收 4 名助产士，以便轮班提供 24 小时覆盖（Okeke et al., 2015）。基线时，尽管尼日利亚孕产妇死亡人数居世界前列，但每 1 万人口仅有 12 名护士和助产士，是全球护士和助产士与人口密度比最低的国家之一。每 1 万人口中医师、护士和助产士少于 23 名的国家，通常无法实现选定初级卫生保健干预的充分覆盖率。现有数据显示，尽管非洲承担全球 25% 的疾病负担，却只有全球 3% 的卫生工作者（World Health Organization, 2006）。另一个考虑是，某些轮班可能比其他轮班更繁忙，某些农村地区和卫生设施也是如此。这些是向设施分配助产士的关键因素，尤其考虑到尼日利亚参与类似激励计划的卫生工作者导致临床工作量和记录保存相应增加（Bhatnagar and George, 2016）。即便对于参与该计划的卫生工作者，许多人也有长达九个月未领到工资，政府将之归咎于预算延误（Ibeh, 2015）。

此外，MSS 利益相关者还提出，各州就医的财务障碍不同，是项目结果取得差异的原因（Okpani and Abimbola, 2016）。关键的是，还有其他影响项目有效性的问题并非项目焦点；例如，社会文化因素鼓励女性选择在家分娩，尽管该国部分地区距 MSS 设施很近（Abimbola et al., 2012; Okeke et al., 2015）。

Abiye 项目的成功归因于强有力的政治承诺、利益相关者善意、循证且在技术上合理的项目设计与实施保真度和动态、显著的基层动员与监测，以及取消使用者付费（Mimiko et al., 2013）。随着发起该项目的州长任期结束，人们对 2017 年权力移交给新州长后的项目连续性感到担忧。新州长承诺维持并改进前任政府的成就，并已从世界银行和美国非营利组织 MedShare 吸引超过 650 万美元的额外投资（Johnson, 2020）。新州长为回应资金缺口并推动确保可持续性，启动了 Abiyamo 母婴健康保险计划（ODCHC, 2019）。一个关键点是，项目设计基于稳健的需求评估，该评估识别出女性在获取照护时经历的多重延迟点，并生成了解决这些问题的“本土”策略。

这两个案例研究强调了适当干预设计的重要性。它们还表明，设计不良的干预无论实施得多好，都会导致不良结果。同样重要的是，解决实施挑战无法纠正设计缺陷。设计失败只能通过去实施和重新设计有缺陷的干预来解决（Eboreime et al., 2020）。

=== 审视孕产妇健康干预的评估

在评估方面，有两个问题对项目实施者和研究者很重要，分别涉及效率和效果。效率关乎产出，如果稳健的数据系统作为项目设计的一部分被纳入，就可以报告。效果关乎结果，在很大程度上不受实施者控制，但仍是重要问题。评估干预是否有效，应基于证明干预本身可归因收益的数据。这通常需要在评估过程中进行特定数据收集，或使用来自现有调查或健康信息管理系统的二手数据。

对于 Àbíyè 项目，虽然根据项目实施前后开展的 NDHS 数据注意到了改善（Ajayi and Akpan, 2020），但尚不清楚这些改善中有多少可具体归因于干预。对于具有特定数据收集流程的项目，随机对照试验（RCT）和准实验研究等研究设计最为理想。然而，出于伦理原因，很难就降低孕产妇死亡率的干预开展 RCT。在中低收入国家证明项目影响所面临的挑战早已被认识到，包括事件罕见、卫生管理信息系统不足以及现有数据质量等问题（Graham et al., 1996）。Okeke 等人（2015）在 MSS 评估中使用的双重差分方法正日益流行。然而，特定数据收集过程会带来额外成本。近年来，随着孕产妇健康干预的捐赠资金增加，人们要求证明成本效益，更广泛地说是资金性价比（Banke-Thomas et al., 2017）。这要求将成本清晰归因于干预所取得的结果。在实施干预所支出的成本方面，也需要更高的透明度和问责制。

=== 结论

孕妇在获取和利用孕产妇健康服务方面面临的挑战是多方面、多层次的。因此，需要包含多种干预的综合项目，且已证明这类项目对母亲妊娠结果具有更显著影响（Nyamtema et al., 2011）。在调整和实施存在差距之处，这些差距对孕产妇健康具有重要影响，在中低收入国家尤其如此。通过整合若干供给侧和需求侧干预与创新，可以在孕产妇健康方面取得可观进展，Abiye 项目即是一例。TyDI 框架有助于识别和评估卫生项目设计与实施中核心要素和可适应要素的差距或缺陷。在评估方面，需要更稳健、综合且敏捷的数据系统。最终，我们想要回答：什么有效？效果有多好？为什么有效？全面的答案将有助于改善孕产妇健康干预的结果。

=== 研究要点与反思练习

请结合本章讨论，开始反思以下问题：

#glist(
  [反思一项将在你所在环境或国家实施的特定孕产妇健康干预，有哪些关键可适应要素需要考虑？],
  [在孕产妇健康干预的设计和实施过程中，你将如何让最终使用者参与？],
  [为什么证明孕产妇健康干预的资金性价比具有挑战性？],
)

#reslist((
  [Banke-Thomas, A., Nieuwenhuis, S., Ologun, A., Mortimore, G. and Mpakateni, M. (2019). “Embedding Value-for-Money in Practice: A Case Study of a Health Pooled Fund Programme Implemented in Conflict-Affected South Sudan”. _Evaluation and Program Planning_, 77: 101725. https://doi.org/10.1016/J.EVALPROGPLAN.2019.101725],
  [Eboreime, E. A., Eyles, J., Nxumalo, N., Eboreime, O. L. and Ramaswamy, R. (2019). “Implementation Process and Quality of a Primary Health Care System Improvement Initiative in a Decentralized Context: A Retrospective Appraisal Using the Quality Implementation Framework”. _The International Journal of Health Planning and Management_, 34 (1): e369–e386. https://doi.org/10.1002/HPM.2655],
), title: [拓展资源与阅读])

#reflist((
  [Abimbola, S., Okoli, U., Olubajo, O., Abdullahi, J. and Pate, M. A. (2012). “The Midwives Service Scheme in Nigeria”. _PLOS (Public Library of Science) Medicine_, 9 (5): e1001211. https://doi.org/10.1371/journal.pmed.1001211],
  [Ajayi, A. I. and Akpan, W. (2020). “Maternal Health Care Services Utilisation in the Context of ‘Abiye’ (Safe Motherhood) Programme in Ondo State, Nigeria”. _BMC Public Health_, 20: 362. https://doi.org/10.1186/s12889-020-08512-z],
  [Allen, C. R. and Gunderson, L. H. (2011). “Pathology and Failure in the Design and Implementation of Adaptive Management”. _Journal of Environmental Management_, 92 (5): 1379–1384. https://doi.org/10.1016/j.jenvman.2010.10.063],
  [Banke-Thomas, A., Balogun, M., Wright, O., Ajayi, B., Abejirinde, I. O. O. et al. (2020). “Reaching Health Facilities in Situations of Emergency: Qualitative Study Capturing Experiences of Pregnant Women in Africa’s Largest Megacity”. _Reproductive Health_, 17 (1): 145. https://doi.org/10.1186/s12978-020-00996-7],
  [Banke-Thomas, A., Madaj, B., Kumar, S., Ameh, C. and van den Broek, N. (2017). “Assessing Value-for-Money in Maternal and Newborn Health”. _BMJ Global Health_, 2: e000310. https://doi.org/10.1136/bmjgh-2017-000310],
  [Bhatnagar, A. and George, A. S. (2016). “Motivating Health Workers Up to a Limit: Partial Effects of Performance-Based Financing on Working Environments in Nigeria”. _Health Policy and Planning_, 31 (7): 868–877. https://doi.org/10.1093/HEAPOL/CZW002],
  [Eboreime, E. A., Abimbola, S., Obi, F. A., Ebirim, O., Olubajo, O. et al. (2017). “Evaluating the Sub-National Fidelity of National Initiatives in Decentralized Health Systems: Integrated Primary Health Care Governance in Nigeria”. _BMC Health Services Research_, 17 (1): 227. https://doi.org/10.1186/s12913-017-2179-2],
  [Eboreime, E. A., Olawepo, J. O., Banke-Thomas, A., Abejirinde, I.-O. O. and Abimbola, S. (2020). “Appraising and Addressing Design and Implementation Failure in Global Health: A Pragmatic Framework”. _Global Public Health_, 16 (7): 1122–1130. https://doi.org/10.1080/17441692.2020.1814379],
  [Fixsen, D. L., Blase, K. A., Naoom, S. F. and Wallace, F. (2009). “Core Implementation Components”. _Research on Social Work Practice_, 19 (5): 531–540. https://doi.org/10.1177/1049731509335549],
  [Graham, W. J., Filippi, V. G. A. and Ronsmans, C. (1996). “Demonstrating Programme Impact on Maternal Mortality”. _Health Policy and Planning_, 11 (1): 16–20. https://doi.org/10.1093/HEAPOL/11.1.16],
  [Ibeh, N. (2015). “How Nigerian Govt Ruins Midwives Scheme, Fails to Fight Maternal Deaths”, _Premium Times_, 27 April. Available at: https://www.premiumtimesng.com/news/headlines/182131-how-nigerian-govt-ruins-midwives-scheme-fails-tofight-maternal-deaths.html (Accessed: 1 November 2020).],
  [Johnson, D. (2020). “Healthcare: The Slow Start in Ondo”, _Vanguard Newspaper_, 31 May. Available at: https://www.vanguardngr.com/2020/05/healthcare-the-slow-start-inondo (Accessed: 1 November 2020).],
  [Kruk, M. E., Mbaruku, G., McCord, C. W., Moran, M., Rockers, P. C. and Galea, S. (2009). “Bypassing Primary Care Facilities for Childbirth: A Population-Based Study in Rural Tanzania”. _Health Policy and Planning_, 24 (4): 279–288. https://doi.org/10.1093/heapol/czp011],
  [Mimiko, O., Nair, D., Mai, M. M. and Cooke, J. (2013). “Maternal Health in Nigeria: Progress is Possible”. Available at: https://s3-eu-west-1.amazonaws.com/s3.sourceafrica.net/documents/120327/Expanding-the-Abiye-Model.pdf (Accessed: 1 November 2021).],
  [Nilsen, P. (2015). “Making Sense of Implementation Theories, Models and Frameworks”. _Implementation Science_, 10: 53. https://doi.org/10.1186/S13012-015-0242-0],
  [Nyamtema, A. S., Urassa, D. P. and Roosmalen, J. van. (2011). “Maternal Health Interventions in Resource Limited Countries: A Systematic Review of Packages, Impacts and Factors for Change”. _BMC Pregnancy and Childbirth_, 11: 30. https://doi.org/10.1186/1471-2393-11-30],
  [ODCHC. (2019). “Akeredolu Flags-off Abiyamo Maternal and Child Health Insurance Scheme”, _Health Insurance Scheme_. Available at: https://odchc.on.gov.ng/akeredoluflags-off-abiyamo-maternal-and-child-health-insurance-scheme/ (Accessed: 1 November 2020).],
  [Okeke, E. N., Glick, P., Abubakar, I., Chari, A., Pitchforth, E. et al. (2015). _The Better Obstetrics in Rural Nigeria (BORN) Study: An Impact Evaluation of the Nigerian Midwives Service Scheme_. Santa Monica, Calif.: RAND Corporation, RR1215-3ie, 2015. https://www.rand.org/pubs/research_reports/RR1215.html],
  [Okpani, A. I. and Abimbola, S. (2016). “The Midwives Service Scheme: A Qualitative Comparison of Contextual Determinants of the Performance of Two States in Central Nigeria”. _Global Health Research and Policy_, 1: 16. https://doi.org/10.1186/s41256-016-0017-4],
  [Oyeyemi, S. O. and Wynn, R. (2014). “Giving Cell Phones to Pregnant Women and Improving Services May Increase Primary Health Facility Utilization: A Case–Control Study of a Nigerian Project”. _Reproductive Health_, 11 (1): 1–8. https://doi.org/10.1186/1742-4755-11-8],
  [United Nations. (2016). “Sustainable Development Goals: 17 Goals to Transform Our World”. Available at: http://www.un.org/sustainabledevelopment/sustainable-developmentgoals/ (Accessed: 1 December 2022).],
  [World Health Organization. (2006). “Working Together for Health: The 2006 World Health Report”. Available at: https://www.who.int/whr/2006/whr06_en.pdf (Accessed: 1 November 2022).],
))
