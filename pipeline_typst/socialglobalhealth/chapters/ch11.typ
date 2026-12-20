#import "../template.typ": *

// 图 11.1 CeTZ 重绘：零碳卫生系统的组成部分（中文标注）
#let fig111() = canvas({
  import draw: *
  let ink = rgb("#1b3d45")
  let gray = rgb("#d9dddc")
  let fs = 7.8pt
  let box(x1, y1, x2, y2, body, fill) = {
    draw.rect((x1, y1), (x2, y2), fill: fill, stroke: 0.8pt + ink, radius: 0.08)
    draw.content(((x1 + x2) / 2, (y1 + y2) / 2), block(width: (x2 - x1 - 0.3) * 1cm, {
      set par(first-line-indent: 0pt, leading: 0.65em, justify: false)
      set text(size: fs, weight: "bold", fill: ink)
      body
    }), anchor: "center")
  }
  // 左侧四项干预
  box(0.3, 7.3, 4.5, 8.5, [绿色医疗基础设施], gray)
  box(0.3, 5.45, 4.5, 6.65, [低碳医疗实践], gray)
  box(0.3, 3.6, 4.5, 4.8, [患者赋权], gray)
  box(0.3, 1.75, 4.5, 2.95, [疾病预防], gray)
  // 中间两项机制
  box(6.1, 6.5, 9.7, 7.95, [降低医疗碳强度], white)
  box(6.1, 2.9, 9.7, 4.35, [减少医疗使用], white)
  // 右侧目标
  box(11.4, 4.55, 14.9, 6.35, [在不损害健康的前提下减碳], gray)

  // 实线箭头：左侧 → 中间
  draw.line((4.5, 7.9), (6.1, 7.25), stroke: 1.5pt + ink, mark: (end: "stealth"))
  draw.line((4.5, 6.05), (6.1, 7.0), stroke: 1.5pt + ink, mark: (end: "stealth"))
  draw.line((4.5, 4.2), (6.1, 3.65), stroke: 1.5pt + ink, mark: (end: "stealth"))
  draw.line((4.5, 2.35), (6.1, 3.4), stroke: 1.5pt + ink, mark: (end: "stealth"))
  // 虚线箭头：中间 → 右侧
  draw.line((9.7, 7.2), (11.4, 5.95), stroke: (paint: ink, thickness: 1.5pt, dash: (2pt, 2.2pt)), mark: (end: "stealth"))
  draw.line((9.7, 3.6), (11.4, 5.0), stroke: (paint: ink, thickness: 1.5pt, dash: (2pt, 2.2pt)), mark: (end: "stealth"))
})

#chaphead(11, [气候紧急状态与零碳医疗], authors: ("瓦妮塔·甘地", "斯特菲·巴尔纳"), en: "The Climate Emergency and Zero-Carbon Healthcare")

=== 引言

气候变化被认为是 21 世纪对人口健康和健康公平的最大威胁之一，同时也提供了进行系统性变革以改善公众健康的机会。本章探讨医疗部门如何促成气候紧急状态，以及它如何转而为一个可持续世界作出贡献。我们将讨论健康社会决定因素、健康不公与气候变暖影响之间的交叉。将考察一个构建零碳医疗系统的框架。最后，我们将思考一项改善人类与地球健康的公共卫生干预。

=== 不可持续的卫生系统

1987 年，联合国布伦特兰委员会将可持续性定义为“在不损害后代满足自身需求能力的情况下满足当代需求”（UN, 1987）。在医疗保健中，可持续性一词传统上指财务挑战，即如何为人口老龄化、慢性病发病率加速和技术成本上升所带来的医疗成本上涨提供资金。它通常不考虑供应医疗保健的自然资源，也不考虑医疗保健产生的污染量。为了理解医疗保健在这一意义上是如何不可持续的，以及可能的缓解方式，我们将考察气候紧急状态的例子。气候变化由排放二氧化碳和甲烷等温室气体的人类活动造成，这些温室气体在大气中捕获热量，使地球温度上升。所有国家都将经历气候变化带来的显著且不断增长的健康影响。然而具有讽刺意味的是，卫生部门对气候危机乃至不断演变的全球卫生紧急状态作出了重大贡献。医疗保健产生全球 4.4% 的温室气体；如果它是一个国家，将是地球第五大排放国（Healthcare Without Harm, 2019）。前三大排放体——美国、中国以及欧盟国家（包括英国）合计——占全球医疗气候足迹的 56%。来自医疗设施和车辆的直接排放占该部门足迹的 17%，来自电力等外购能源的间接排放占 12%，其余 71% 主要来自供应链，即药品和设备等商品与服务在生产、运输和处置过程中的排放（Healthcare Without Harm, 2019）。

卫生系统将承担极端气候事件造成的高昂成本，并且必须对气候影响具有韧性。在 2015 年《巴黎协定》中，所有国家同意减少排放，将全球变暖控制在 2 摄氏度以下（UN Framework Convention on Climate Change, 2015）。建立卫生部门理解、测量和追踪其气候足迹的能力，是与《巴黎协定》雄心保持一致的根本步骤。医疗保健对气候变化紧急状态的贡献，对批判公共卫生理论家也越来越重要，因为他们需要理解医疗保健的设计与功能如何产生并延续健康不平等，以及气候变化尤其对较贫困和边缘化社区的不同影响（La Placa et al., 2013）。

英国正在全国范围内开展此类尝试。作为最大的公共部门碳排放者，英格兰国家医疗服务体系（NHS）承诺到 2040 年将其直接控制的排放降至净零，并在 2045 年前将其可影响排放（如通过供应链）降至净零（England NHS and Improvement NHS, 2020）。由此，它成为首个承诺向低碳经济转型的主要国家卫生系统。

在 2021 年联合国气候变化大会（COP26）上，52 个国家（包括印度尼西亚、马拉维、摩洛哥、西班牙和美国）承诺建设低碳、可持续且能够承受气候变化影响的卫生系统（COP26 Health Team, 2021）。其中包括 47 个国家，代表全球医疗排放的三分之一以上，已承诺发展可持续、低碳的卫生系统。这 47 个国家中有 14 个设定了到 2050 年实现净零的最后期限（WHO, 2021）。例如，斐济政府通过建设更具气候韧性的卫生基础设施，并为医疗设施提供可持续能源服务，来应对气旋增加和海平面上升。

=== 零碳卫生系统

可持续卫生系统将利用可用的财政、社会和环境资源，保护当代及后代所有人的健康。这三个要素合在一起常被称为“三重底线”（Elkington, 1997）。零碳卫生系统必须建立在低碳基础设施、资源密集度较低的医疗实践、赋权患者管理自身照护，以及尽可能通过预防疾病让人们不进入医院的基础上（Mortimer, 2010）。图 11.1 阐明零碳卫生系统的组成部分，它既减少浪费性活动，也减少必要活动的环境影响，同时保持高照护标准。

#figcetz([11.1], [零碳卫生系统的组成部分。经可持续医疗中心“可持续临床实践原则”许可改编（Mortimer et al., 2018; Gandhi et al., 2020）。], fig111(), width: 94%)

=== 绿色医疗基础设施

当我们思考减少碳排放时，通常首先想到医院和诊所的基础设施、建筑、能源和电器。为脱碳，卫生系统与其他部门一样，必须停止燃烧化石燃料，并通过建筑隔热和使用节能电器来充分利用现有可再生能源（Rasheed et al., 2021）。联合国开发计划署“健康太阳能”项目（2018）在津巴布韦 400 多个卫生中心安装太阳能电池板，促进优质照护、降低成本，并以零排放建设韧性。2019 年，巴西圣伊莎贝尔医院实施了高效照明、太阳能热水以及供暖和通风改进，使其温室气体排放减少 2%（Healthcare Without Harm, 2019）。

=== 低碳医疗实践

医疗活动产生大量废物和污染。减少环境足迹的一种方式是转向低碳治疗。例如在肯尼亚，麻醉师和药剂师与政府和制药公司合作，谈判以低碳麻醉气体替代，并使无推进剂吸入器更便宜，同时鼓励在全国使用（Aga Khan Development Network, 2020）。减少碳强度的另一种方式是创建“更精简”的医疗路径。精益医疗已成为减少浪费和不增加医疗过程价值的活动的策略。患者流转不畅和资源利用不足导致延误和过度拥挤，影响患者安全、患者和员工满意度以及总体照护质量（Tlapa et al., 2020）。一个极佳例子是印度的“阿拉文德眼科诊所”，它通过使用国内供应商、专业化劳动力和标准化方案驱动路径，开发出高度碳效率的白内障手术路径。这在保持安全和质量的同时，将每位患者白内障碳足迹大幅降至英国白内障足迹的约 5%（Thiel et al., 2017）。

其他例子包括减少医疗采购的耗材数量，尽可能摆脱一次性产品，通过提供电话预约和慢性病家庭治疗来减少出行，以及鼓励积极出行和其他低碳交通选择。这些干预通过省钱、减碳并进而改善患者和员工体验来回应三重底线。Waldhausen 等人（2010）在重新设计和实施流程变革以优化儿科日间手术门诊时展示了后者的一个例子。这增加了面对面医患时间以及四小时门诊接诊患者的中位数量，并通过更多共同决策时间和对其照护计划的更深入理解，改善了员工团队合作和患者满意度。

新冠应对凸显了使用电信而非传统面对面门诊的机会，这减少了员工和患者出行以及门诊等待时间（Kichloo et al., 2020）。这在资源有限、卫生系统脆弱、传染病发生率高且死亡率高的发展中国家卫生服务提供中尤其具有变革性（Osei and Mashamba-Thompson, 2021）。移动技术的进步推动了移动医疗（mHealth）融入中低收入国家现有电子卫生服务，通过语音通话、短消息服务（SMS）、数据传输和手机应用支持医疗保健提供（Sondaal et al., 2016）。

移动医疗技术和应用已被认为是支持 COVID-19、埃博拉和 HIV 等传染病筛查的途径。在巴西，卫生当局鼓励使用移动医疗进行 COVID-19 远程筛查和检测（Caetano et al., 2020）。西非（Danquah et al., 2019）和南美（Ahmadi et al., 2018）的埃博拉和寨卡病毒疫情已受益于移动医疗应用在促进早期筛查和检测方面的使用。移动医疗应用也被用于支持高血压、糖尿病和癌症等非传染性疾病的筛查（Zhang et al., 2020）。在若干案例中，移动医疗增强了中低收入国家的用药依从性。例如，在越南和南非等多个国家，移动医疗提醒已被证明能改善 HIV 感染患者的抗逆转录病毒治疗依从性（Georgette et al., 2017; DeSilva et al., 2019）。巴基斯坦一项类似研究表明，移动医疗应用鼓励了卒中患者的用药依从性（Kamal et al., 2015）。

尽管移动医疗有潜力通过精简疾病筛查和治疗支持等昂贵医疗实践来减少总体医疗碳足迹，但仍存在阻碍其实施的障碍，包括地理可及性和互联网连接困难、政策/监管障碍、对移动医疗应用认识有限、卫生工作者移动医疗能力有限以及缺乏资金（Osei and Mashamba-Thompson, 2021）。

=== 患者赋权

传统上，临床医学以家长主义方式实践，决策取决于临床医生的专长（Gallagher, 1998）。然而，随着互联网获取医学信息，许多患者已成为自身疾病的专家。告知患者其病情、支持他们识别恶化、管理自限性发作并尽早寻求帮助，可改善结果并减少医疗需求。

卫生系统本身可以促进患者赋权和自我照护实践。一个例子是让患者访问自己的健康记录，以增加对自身健康状况的了解，并便捷地获取诊断和治疗计划详情，有效地将控制权从医疗机构转移到家庭。患者可以监测自己的健康，并与家庭成员以及药剂师或社区临床医生等提供者分享相关信息。Dijkstra 等人（2005）报告称，丹麦糖尿病患者通过“糖尿病护照”方式访问健康记录后，长期血糖控制更好。

在国家层面，患者赋权包括确保健康素养。在中低收入国家，部署了解当地需求的社区卫生工作者可以促进服务不足人群的自我照护，并补充大规模健康运动。例如，孟加拉国政府的“扩大免疫规划”使用社区卫生工作者，成功降低了脊髓灰质炎、麻疹和白喉等疫苗可预防疾病的死亡率和发病率（Jamil et al., 1999）。类似地，确保学校开展健康、卫生和急救教育，使年轻人在需要医疗保健之前就能保护健康。例如，在巴基斯坦卡拉奇，图画故事书帮助小学生了解如何避免道路交通事件（Ahmad et al., 2018）。

=== 疾病预防

预防疾病是减少住院和就诊频率的有力方式，临床医生可以成为其有力倡导者。在北美进行的肺部健康研究将参与者随机分配到为期 10 周的专业戒烟项目或常规照护，证明接受戒烟项目者 14 年心血管疾病（包括冠心病和肺癌）全因死亡率显著更低（Anthonisen et al., 2005）。美国疾病控制与预防中心估计，五大主要死因（心脏病、卒中、癌症、下呼吸道疾病和意外伤害）中多达 40% 是可预防的（Garcia et al., 2014）。中低收入国家的数字更高，尽管难以量化。

=== 卫生系统之外的预防

公共卫生在卫生系统脱碳之外也发挥着关键作用。每项减碳干预都有潜在的健康协同效益或协同危害（Rudolph et al., 2015）。公共卫生必须传播不应对气候变化的健康影响，帮助社会各部门适应气候变化影响，培育气候韧性社区，并确保应对气候变化的策略同时保护健康、减少健康不平等并最大化健康协同效益。

此类干预的一个例子是“城市绿化”或“绿色基础设施”：在城市增加树木覆盖和其他绿地（森林、公园、花园和农场）的策略，具有健康和环境双重效益。绿地通过降低地表和空气温度来减少城市热岛，降低热病风险（Wong and Lau, 2013）。树木和植物清除空气中臭氧、二氧化氮和颗粒物等污染物（Royal Society of Chemistry, 2020），降低哮喘发病率。它们为身体活动、放松、社交互动提供机会，并改善生活质量，尤其在低收入社区（Cohen et al., 2007）。获得绿地降低压力，甚至加速住院患者康复时间（Lottrup et al., 2013）。树木和绿植与犯罪减少和房产价值上升相关，但若不关注公平，这些积极改善会导致绅士化和低收入居民流离失所（Kuo and Sullivan, 2001）。

城市绿化和绿色基础设施还具有环境效益。植物改善空气流通和遮阴，进而提供降温效果并帮助降低空气温度。Sorensen 等人（1997）证明，芝加哥树木覆盖增加 10% 使供暖和制冷总能源减少 5%—10%。相反，一些减碳策略对健康有负面影响，或可能加剧健康不平等。例如，一个国家可能选择建造数百座核电站以获得无化石燃料电力，并激励驾驶者转向电动汽车。这将大幅减少车辆出行产生的温室气体排放，但对与久坐相关的疾病问题毫无帮助。

类似地，生物燃料倡议已从植物物质生产柴油。燃烧时，生物燃料只是向大气增加植物早先吸收的碳，形成净零排放等式。然而，生产生物燃料需要大量土地，这要么通过将农业用地转为生物燃料作物导致粮食产量下降，要么通过为生物燃料种植园皆伐森林导致生物多样性下降和森林居民流离失所（Jeswani et al., 2020）。此类意外结果可通过使用环境影响评估和健康影响评估来计算脆弱社区面临的风险分配来避免。

=== 结论

本章探讨了卫生部门通过使其行动和发展轨迹与《巴黎协定》一致来减少气候变化影响的责任。我们强调，增强气候变化韧性需要采用持续改进卫生服务所提供价值的文化，以最大化健康结果，同时降低环境、社会和财务成本（可持续性的“三重底线”）。在医疗需求上升和压力增加的背景下实现这一点，精益方法、低碳医疗实践以及转向单一支付者体系可能降低行政成本、与治理相关的浪费，并帮助医疗保健向净零排放转型。国家、区域和地方层面的公共卫生规划者和政策制定者需要考虑健康——气候变化减缓活动的核心维度。

=== 研究要点与反思练习

请结合本章讨论，开始反思以下问题：

#glist(
  [气候变化以哪些方式成为健康的决定因素？],
  [气候与生态危机如何与卫生部门相关？],
  [可持续卫生系统由哪些组成部分构成？],
  [可以采取哪些行动来确保你所在国家的医疗系统可持续？],
)

#reslist((
  [NHS England and Improvement. (2020). _Delivering a ‘Net Zero’ National Health Service_. London: NHS England and NHS Improvement.],
  [Githeko, A. K. and Woodward, A. (2003). “International Consensus on the Science of Climate and Health: The IPCC (Intergovernmental Panel on Climate Change) Third Assessment Report”. In A. J. McMichael, D. H. Campbell-Lendrum, C. F. Corvalan, K. L. Ebi, A. Githeko et al. (eds.) _Climate Change and Human Health: Risks and Responses_. Geneva: World Health Organization.],
), title: [拓展资源与阅读])

#reflist((
  [Aga Khan Development Network Publications. (2020). “Inhalers and Anaesthetics Special Initiatives”. Available at: https://www.akdn.org/our-agencies/aga-khanhealth-services/climate-smart-health-care/specialenvironmentclimate (Accessed: 21 December 2021).],
  [Ahmad, H., Naeem, R., Feroze, A., Zia, N., Shakoor, A., Khan, U. R. et al. (2018). “Teaching Children Road Safety through Storybooks: An Approach to Child Health Literacy in Pakistan”. _BMC Pediatrics_, 18 (1): 1–8. https://doi.org/10.1186/s12887-018-0982-5],
  [Ahmadi, S., Bempong, N. E., De Santis, O., Sheath, D. and Flahault, A. (2018). “The Role of Digital Technologies in Tackling the Zika Outbreak: A Scoping Review”. _Journal of Public Health and Emergency_, 2 (20): 1–15. https://doi.org/10.21037/jphe.2018.05.02],
  [Anthonisen, N. R., Skeans, M. A., Wise, R. A., Manfreda, J., Kanner, R. E. et al. (2005). “For the Lung Health Study Research Group. The Effects of a Smoking Cessation Intervention on 14.5-Year Mortality”. _Annals of Internal Medicine_, 142 (4): 233–239. https://doi.org/10.7326/0003-4819-142-4-200502150-00005],
  [Caetano, R., Silva, A. B., Guedes, A. C. C. M., Paiva, C. C. N. D., Ribeiro, G. D. R. et al. (2020). “Challenges and Opportunities for Telehealth During the COVID-19 Pandemic: Ideas on Spaces and Initiatives in the Brazilian Context”. _Cadernos de Saúde Pública_, 36. https://doi.org/10.1590/0102-311X00088920],
  [Cohen, D. A., McKenzie, T. L., Sehgal, A., Williamson, S., Golinelli, D. et al. (2007). “Contribution of Public Parks to Physical Activity”. _American Journal of Public Health_, 97 (3): 509–514. https://doi.org/10.2105/AJPH.2005.072447],
  [COP26 Health Team. (2021). “COP26 Health Programme: Country Commitments to Build Climate Resilient and Sustainable Health Systems”. Available at: https://cdn.who.int/media/docs/default-source/climate-change/cop26-health-programme.pdf?sfvrsn=cde1b578_5 (Accessed: 2 January 2022).],
  [Danquah, L. O., Hasham, N., MacFarlane, M., Conteh, F. E., Momoh, F. et al. (2019). “Use of a Mobile Application for Ebola Contact Tracing and Monitoring in Northern Sierra Leone: A Proof-Of-Concept Study”. _BMC Infectious Diseases_, 19 (1): 1–12. https://doi.org/10.1186/s12879-019-4354-z],
  [DeSilva, M., Vu, C. N., Bonawitz, R., Van Lam, N., Gifford, A. L. et al. (2019). “The Supporting Adolescent Adherence in Vietnam (SAAV) Study: Study Protocol for a Randomized Controlled Trial Assessing an mHealth Approach to Improving Adherence for Adolescents Living With HIV in Vietnam”. _Trials_, 20 (1): 1–13. https://doi.org/10.1186/s13063-019-3239-1],
  [Dijkstra, R. F., Braspenning, J. C. C., Huijsmans, Z., Akkermans, R. P., Van Ballegooie, E. (2005). “Introduction of Diabetes Passports Involving Both Patients and Professionals to Improve Hospital Outpatient Diabetes Care”. _Diabetes Research and Clinical Practice_, 68 (2): 126–134. https://doi.org/10.1016/j.diabres.2004.09.020],
  [Elkington, J. (1997). “The Triple Bottom Line”. In _Environmental Management: Readings and Cases_, 2. Thousand Oaks, CA: Sage.],
  [England NHS and Improvement. (2020). _Delivering a ‘Net Zero’ National Health Service_. London: NHS England and NHS Improvement.],
  [Gallagher, S. M. (1998). “Paternalism in Healthcare Decision Making”. _Ostomy/Wound Management_, 44 (4): 22–24.],
  [Gandhi, V., Al-Hadithy, N., Göpfert, A., Knight, K., van Hove, M. et al. (2020). “Integrating Sustainability into Postgraduate Medical Education”. _Future Healthcare Journal_, 7 (2): 102. https://doi.org/10.7861/fhj.2020-0042],
  [Garcia, M. C., Macarena, C., Bastian, B., Rossen, L. M., Anderson, R. et al. (2014). “Potentially Preventable Deaths Among the Five Leading Causes of Death — United States, 2010 and 2014”. _MMWR Morbidity and Mortality Weekly Report_, 65: 1245–1255. https://doi.org/10.15585/mmwr.mm6545a1external icon.],
  [Georgette, N., Siedner, M. J., Petty, C. R., Zanoni, B. C., Carpenter, S. et al. (2017). “Impact of a Clinical Program Using Weekly Short Message Service (SMS) on Antiretroviral Therapy Adherence Support in South Africa: A Retrospective Cohort Study”. _BMC Medical Informatics and Decision Making_, 17 (1): 1–9. https://doi.org/10.1186/s12911-017-0413-9],
  [Health Care Without Harm. (2019). “Healthcare Climate Footprint Report”. Available at: https://noharm-global.org/documents/health-care-climate-footprint-report (Accessed: 14 March 2021).],
  [Jamil, K., Bhuiya, A., Streatfield, K. and Chakrabarty, N. (1999). “The Immunization Programme in Bangladesh: Impressive Gains in Coverage, but Gaps Remain”. _Health Policy and Planning_, 14 (1): 49–58. https://doi.org/10.1093/heapol/14.1.49],
  [Jeswani, H. K., Chilvers, A. and Azapagic, A. (2020). “Environmental Sustainability of Biofuels: A Review”. _Proceedings of The Royal Society A_, 476: 20200351. https://doi.org/10.1098/rspa.2020.0351],
  [Kamal, A. K., Shaikh, Q., Pasha, O., Azam, I., Islam, M. et al. (2015). “A Randomized Controlled Behavioral Intervention Trial to Improve Medication Adherence in Adult Stroke Patients with Prescription Tailored Short Messaging Service (SMS)-SMS4Stroke Study”. _BMC Neurology_, 15 (1): 1–11. https://doi.org/10.1186/s12883-0150471-5],
  [Kichloo, A., Albosta, M., Dettloff, K., Wani, F., El-Amir, Z. et al. (2020). “Telemedicine, The Current COVID-19 Pandemic and the Future: A Narrative Review and Perspectives Moving Forward in the USA”. _Family Medicine and Community Health_, 8 (3): e000530. https://doi.org/10.1136/fmch-2020-000530],
  [Kuo, F. E. and Sullivan, W. C. (2001). “Environment and Crime in the Inner City: Does Vegetation Reduce Crime?”. _Environment and Behaviour_, 33 (3): 343–367. https://doi.org/10.1177/0013916501333002],
  [La Placa, V., McVey, D., MacGregor, E., Smith, A. and Scott, M. (2013). “The Contribution of Qualitative Research to the Healthy Foundations Life-stage Segmentation”. _Critical Public Health_, 24 (3): 266–282. https://doi.org/10.1080/09581596.2013.797068],
  [Lottrup, L., Grahn, P. and Stigsdotter, U. K. (2013). “Workplace Greenery and Perceived Level of Stress: Benefits of Access to a Green Outdoor Environment at the Workplace”. _Landscape and Urban Planning_, 110: 5–11. https://doi.org/10.1016/j.landurbplan.2012.09.002],
  [Mortimer, F. (2010). “The Sustainable Physician”. _Clinical Medicine_, 10 (2): 110. https://doi.org/10.7861/clinmedicine.10-2-110],
  [Mortimer, F., Isherwood, J., Wilkinson, A. and Vaux, E. (2018). “Sustainability in Quality Improvement: Redefining Value”. _Future Healthcare Journal_, 5 (2): 88. https://doi.org/10.7861/futurehosp.5-2-88],
  [Osei, E. and Mashamba-Thompson, T. P. (2021). “Mobile Health Applications for Disease Screening and Treatment Support in Low- and Middle-Income Countries: A Narrative Review”. _Heliyon_, 7 (3): e06639. https://doi.org/10.1016/j.heliyon.2021.e06639],
  [Rasheed, F. N., Baddley, J., Prabhakaran, P., De Barros, E. F., Reddy, K. S. et al. (2021). “Decarbonising Healthcare in Low and Middle Income Countries: Potential Pathways to Net Zero Emissions”. _BMJ_, 375: n1284. https://doi.org/10.1136/bmj.n1284],
  [Royal Society of Chemistry. (2020). “How Do Trees Clean Our Air?” Available at: https://edu.rsc.org/feature/how-do-trees-clean-our-air/4010864.article (Accessed: 25 March 2020).],
  [Rudolph, L., Gould, S. and Berko, J. (2015). _Climate Change, Health, and Equity: Opportunities for Action_. Oakland, CA: Public Health Institute.],
  [Sondaal, S. F. V., Browne, J. L., Amoakoh-Coleman, M., Borgstein, A., Miltenburg, A. S. et al. (2016). “Assessing the Effect of mHealth Interventions in Improving Maternal and Neonatal Care in Low- and Middle-Income Countries: A Systematic Review”. _PLoS One_, 11 (5): e0154664. https://doi.org/10.1371/journal.pone.0154664],
  [Sorensen, M., Smit, J., Barzetti, V. and Williams, J. (1997). “Good Practices for Urban Greening”, _Inter-American Development Bank_. Available at: http://www.iadb.org/sds/doc/ENV109KKeipiE.pdf (Accessed: 22 December 2021).],
  [Thiel, C. L., Schehlein, E., Ravilla, T., Ravindran, R. D., Robin, A. L. (2017). “Cataract Surgery and Environmental Sustainability: Waste and Lifecycle Assessment of Phacoemulsification at a Private Healthcare Facility”. _Journal of Cataract and Refractive Surgery_, 43 (11): 1391–1398. https://doi.org/10.1016/j.jcrs.2017.08.017],
  [Tlapa, D., Zepeda-Lugo, C. A., Tortorella, G. L., Baez-Lopez, Y. A., Limon-Romero, J. et al. (2020). “Effects of Lean Healthcare on Patient Flow: A Systematic Review”. _Value In Health_, 23 (2): 260–273. https://doi.org/10.1016/j.jval.2019.11.002],
  [United Nations. (1987). “Report of the World Commission on Environment and Development: Our Common Future”. Available at: https://sustainabledevelopment.un.org/content/documents/5987our-common-future.pdf (Accessed: 1 November 2021).],
  [United Nations Development Programme. (2018). “Solar for Health”. Available at: https://www.undp-capacitydevelopment-health.org/en/capacities/focus/solar-for-health/ (Accessed: 22 December 2021).],
  [United Nations Framework Convention on Climate Change. (2015). “Report of the Structured Expert Dialogue on the 2013–2015 Review”. Available at: https://unfccc.int/resource/docs/2015/sb/eng/inf01.pdf (Accessed: 26 December 2021).],
  [Waldhausen, J. H., Avansino, J. R., Libby, A. and Sawin, R. S. (2010). “Application of Lean Methods Improves Surgical Clinic Experience”. _Journal of Paediatric Surgery_, 45 (7): 1420–1425. https://doi.org/10.1016/j.jpedsurg.2009.10.049],
  [Wong, J. K. W. and Lau, L. S. K. (2013). “From the ‘Urban Heat Island’ to the ‘Green Island’? A Preliminary Investigation into the Potential of Retrofitting Green Roofs in Mongkok District of Hong Kong”. _Habitat International_, 39: 25–35. https://doi.org/10.1016/j.habitatint.2012.10.005],
  [World Health Organization News. (2021). “Countries Commit to Develop Climate-Smart Health Care at COP26 UN Climate Conference”, 9 November. Available at: https://www.who.int/news/item/09-11-2021-countries-commit-to-develop-climatesmart-health-care-at-cop26-un-climate-conference (Accessed: 26 December 2021).],
  [Zhang, D., Advani, S., Waller, J., Cupertino, A. P., Hurtado-de-Mendoza, A. (2020). “Mobile Technologies and Cervical Cancer Screening in Low- and Middle-Income Countries: A Systematic Review”. _JCO Global Oncology_, 6: 617–627. https://doi.org/10.1200/JGO.19.00201],
))
