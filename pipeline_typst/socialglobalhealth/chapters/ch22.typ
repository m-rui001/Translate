#import "../template.typ": *

// 图 22.1 CeTZ 重绘：与被忽视疾病发生相关的因素及其关系
#let fig221() = canvas({
  import draw: *
  let ink = rgb("#1b3d45")
  let fs = 7.6pt
  let box(x, y, w, h, body) = {
    draw.rect((x - w / 2, y - h / 2), (x + w / 2, y + h / 2), fill: white, stroke: 0.9pt + ink)
    draw.content((x, y), block(width: (w - 0.25) * 1cm, {
      set par(first-line-indent: 0pt, justify: false, leading: 0.62em)
      set text(size: fs, fill: ink)
      body
    }), anchor: "center")
  }
  box(7.2, 8.6, 4.0, 1.55, [经济、社会与健康不平等])
  box(2.3, 5.3, 4.0, 1.55, [不安全的人为—环境互动])
  box(7.2, 5.3, 3.6, 1.05, [被忽视疾病])
  box(12.1, 5.3, 4.0, 1.45, [食物与营养不安全])
  box(7.2, 1.7, 4.8, 1.65, [生活质量或构成其适足性的要素受损])
  // 箭头指向中心
  draw.line((7.2, 7.82), (7.2, 5.85), stroke: 1.0pt + ink, mark: (end: "stealth"))
  draw.line((4.3, 5.3), (5.4, 5.3), stroke: 1.0pt + ink, mark: (end: "stealth"))
  draw.line((10.1, 5.3), (8.98, 5.3), stroke: 1.0pt + ink, mark: (end: "stealth"))
  draw.line((7.2, 2.52), (7.2, 4.78), stroke: 1.0pt + ink, mark: (end: "stealth"))
  // 外围菱形连接线
  draw.line((5.5, 7.72), (1.6, 6.15), stroke: 0.8pt + ink)
  draw.line((8.9, 7.72), (12.8, 6.15), stroke: 0.8pt + ink)
  draw.line((1.7, 4.35), (4.9, 2.55), stroke: 0.8pt + ink)
  draw.line((12.7, 4.35), (9.5, 2.55), stroke: 0.8pt + ink)
})

// 图 22.2 CeTZ 重绘：营养不良与感染的螺旋
#let fig222() = canvas({
  import draw: *
  let ink = rgb("#1b3d45")
  let fs = 7.3pt
  let label(x, y, w, body, fill: white) = {
    draw.rect((x - w / 2, y - 0.35), (x + w / 2, y + 0.35), fill: fill, stroke: 0.45pt + rgb("#9fb0b2"))
    draw.content((x, y), block(width: (w - 0.2) * 1cm, {
      set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
      set text(size: fs, fill: ink)
      body
    }), anchor: "center")
  }
  // 螺旋线（用分段折线近似）
  let n = 160
  let pts = ()
  for i in range(n + 1) {
    let t = i / n * 3.4 * 2 * calc.pi
    let x = 7.1 + 1.35 * calc.sin(t)
    let y = 8.0 - (i / n) * 6.2 + 0.28 * calc.cos(t)
    pts.push((x, y))
  }
  draw.line(..pts, stroke: 3.8pt + rgb("#8f9695"))
  // 标签
  label(7.2, 8.35, 5.0, [营养吸收不良\ 抵抗感染的能量需求增加\ 分解代谢])
  label(3.4, 7.35, 2.9, [食欲丧失])
  label(10.9, 6.25, 2.0, [感染])
  label(7.2, 5.25, 2.3, [高疾病风险])
  label(3.2, 3.3, 4.1, [体重下降\ 营养不足\ 生长与发育受损（儿童）])
  label(11.0, 3.05, 2.4, [免疫力低下])
  label(7.2, 1.35, 5.2, [*营养素摄入不足*])
})

// 图 22.3 CeTZ 重绘：结核病的流行病学三角
#let fig223() = canvas({
  import draw: *
  let ink = rgb("#1b3d45")
  let fillc = rgb("#e9ebeb")
  draw.circle((7.0, 6.4), radius: 2.5, fill: fillc, stroke: 0.9pt + ink)
  draw.circle((5.2, 3.4), radius: 2.5, fill: fillc, stroke: 0.9pt + ink)
  draw.circle((8.8, 3.4), radius: 2.5, fill: fillc, stroke: 0.9pt + ink)
  draw.content((7.0, 6.9), text(size: 8.2pt, fill: ink)[环境], anchor: "center")
  draw.content((4.35, 3.0), text(size: 8.2pt, fill: ink)[人类宿主], anchor: "center")
  draw.content((9.65, 2.7), text(size: 8.2pt, fill: ink)[致病因子], anchor: "center")
})

#chaphead(22, [健康保护与被忽视传染病的全球应对], authors: ("玛丽亚·贾西雷马·费雷拉·贡萨尔维斯", "安妮·贝阿特里斯·科斯塔·安东尼·德安德拉德", "阿曼达·罗德里格斯·阿莫林·阿德博耶"), en: "Health Protection and Global Approach to Neglected Communicable Diseases")

=== 引言

被忽视传染病（neglected communicable diseases，NCDs）在热带和亚热带地区流行，由病毒、细菌、原虫和寄生蠕虫（蠕虫）等各种病原体引起，影响全球超过 10 亿人。本章旨在全球语境下讨论被忽视疾病（如恰加斯病、登革热和利什曼病），包括健康不平等、公共卫生监测和研究。焦点是一组多样的传染病，它们在热带和亚热带国家更流行，但并非仅限于这些地区。这些疾病继续严重阻碍减贫和社会经济发展，尤其是在低收入和中等收入国家。

=== NCDs 的定义

NCDs 在热带和亚热带地区流行，由病毒、细菌、原虫和寄生蠕虫等各种病原体引起。它们在温带气候中较少流行，那里的寒冷季节通过迫使媒介冬眠来控制媒介种群（Farrar et al., 2014）。NCDs 包括一组多样的疾病，其唯一共同点是影响贫困社区。它们合计影响超过 10 亿人，造成毁灭性健康、社会和经济后果（WHO, 2020a）。被忽视疾病概念涵盖社会、政治、经济和文化维度。

NCDs 没有国际共识定义。总体而言，NCDs 是一组传染病，包括 17 种主要影响最贫困和最脆弱人口的寄生、细菌和病毒感染，助长贫困循环、社会排斥和不平等。这是因为该组疾病对妇幼健康、生产力有重大影响并产生污名（WHO, 2009）。世界卫生组织将以下疾病和疾病组归类为 NCDs：布鲁里溃疡；恰加斯病（美洲锥虫病）；登革热和重症登革热；麦地那龙线虫病（几内亚线虫病）；棘球蚴病；食源性吸虫病；非洲人类锥虫病（睡眠病）；利什曼病；麻风病；淋巴丝虫病；足菌肿、着色芽生菌病和其他深部真菌病；盘尾丝虫病（河盲症）；狂犬病；疥疮和其他体外寄生虫病；血吸虫病；土源性蠕虫感染；蛇咬伤中毒；绦虫病/囊尾蚴病；沙眼；媒介传播疾病、雅司病和地方性密螺旋体病（WHO, 2020b）。除这些 NCDs 外，《PLoS 被忽视热带病》还考虑 NCDs 与 HIV/AIDS、疟疾和结核病（TB）合并感染的相关性，以及被忽视疾病背后的营养联系（Hotez, 2017）。七种最常见 NCDs 包括三种蠕虫感染：蛔虫病、钩虫病、鞭虫病、血吸虫病、淋巴丝虫病、盘尾丝虫病和沙眼。这些疾病死亡率相对较低，但发病率极高。

=== 为什么它们被忽视？

NCDs 的存在是健康权和社区与国家发展的障碍（WHO, 2017a）。据观察，NCDs 的地理分布与贫困、排斥和不平等相关，主要在社会和健康指标较不利地区（WHO, 2009）。它们的共同特征是在低收入国家农村地区或非规划城市地区高度地方性流行，此外研究和开发创新技术与药物治疗稀缺（Fonseca et al., 2020）。这些疾病可损害儿童生长、智力发展和人口劳动生产率。尽管有社会影响，NCDs 并未吸引治疗和预防创新的资金激励，尤其是新药开发。投资缺乏是由于患病率低且影响较不富裕人群（通常在低收入地区）（WHO, 2017b）。由于 NCDs 更常发生在贫困地区，它们显著促成贫困与健康不平等循环（Hotez, 2017）。

“被忽视疾病”一词的适切性值得质疑。也许最适当的术语是“被忽视状况”，前提是“状况”一词能够涵盖不仅疾病在疾病分类学方面，而且导致或参与疾病过程的各种情境，包括健康事件发生的语境（Gondim de Oliveira, 2018）。历史上，NCDs 常被称为“热带病”。然而，该术语强化了这些状况的地理决定论。尽管“热带病”局限于回归线之间（在热带和亚热带地区更流行），被忽视状况体现社会、政治和经济维度（Morel, 2006），超越地理边界。此外，“传染性”一词的使用可能不适合某些被忽视状况。例如，蛇咬伤中毒是一种非传染性危及生命的疾病。然而，它是一种被忽视状况，因为大多数受害者生活在世界最贫困社区。农业工人、童工、农村居民、牧民、渔民、猎人和居住在建造不良房屋中的人构成高风险群体。还观察到缺乏投资生产抗蛇毒药物和其他治疗药物治疗受此状况影响者（WHO, 2021）。许多受害者教育和医疗可及性有限，依赖传统治疗（Williams et al., 2019）。

=== 公共卫生监测

NCDs 的患病率与人口生活环境特征密切相关。全球对 NCDs 的应对不均衡。存在保障服务可及性的公共卫生监测和政策对应对 NCDs 至关重要（Gondim de Oliveira, 2018; Fonseca et al., 2020）。公共卫生监测包括对健康相关数据进行持续、系统收集、分析和解释，对公共卫生实践的规划、实施和评估必不可少，并与向负责预防和控制者及时传播数据紧密结合（Thacker and Birkhead, 2008）。

监测被认为是卫生服务预防感染发生或避免传播、报告和监测 NCDs 病例及接触者的主要行动之一。监测活动还应涉及环境和社会因素，此外包括媒介控制和其他生物因素以及食品安全（Morse, 2012; Dubeux, 2019）。对已实施监测措施的充分评估可协助决策采用低成本、广覆盖的干预，如阻断传播链和监测 NCDs（Liang et al., 2014）。

监测应为成功控制 NCDs 的多种策略提供信息。例如，就人类恰加斯病而言，监测应考虑：（1）社区参与控制媒介繁殖；（2）绘制繁殖区地图；（3）血清流行病学调查；（4）献血者血清学；（5）产前保健期间孕妇及时诊断和新生儿筛查；（6）一般人群早期诊断；（7）该地区病例及时特异治疗和流行病学调查。

=== NCDs 的社会与经济负担

NCDs 损害受影响者从事工作与教育活动的能力，并对流行地区发展和经济增长产生重大影响。与孕产妇因出血死亡或年轻成人因车祸死亡相比，NCDs 所致死亡不会立即被感知。然而，NCDs 可显著促成健康与社会不平等。这些疾病负担因各国政治、经济、社会和文化系统影响其健康与福祉而异（Kirigia and Mburugu, 2017）。NCDs 造成的影响不应仅按死亡人数评估，还应按感染严重程度、发病率和患病率及相关发病率评估，因为其中一些状况可导致残疾并减少地区经济活动人口（Lenk et al., 2016）。NCDs 占全球超过 5,700 万残疾调整生命年（DALYs）（Ochola et al., 2021）。

NCDs 因其对农业和工业生产力的影响造成收入损失，每年给低收入经济体造成数十亿美元损失，并影响贫困个体的工资潜力（Ochola et al., 2021）。2015 年，非洲大陆记录约 67,860 例 NCDs 死亡，造成 5,112,472,607 国际元损失（Kirigia and Mburugu, 2017）。例如，马达加斯加因 NCDs 每年估计损失 900 万美元经济生产力，相当于其年度国内生产总值（GDP）的 0.29%。喀麦隆（3,300 万美元）、中非共和国（1,600 万美元）、乍得（1,300 万美元）、塞内加尔（800 万美元）和布隆迪（300 万美元）也观察到类似影响。NCDs 的影响对人力资本发展、经济增长和可持续发展目标（SDGs）实现具有后果（Sorgho et al., 2018）。

同样重要的是考虑与某些 NCDs 相关的社会污名，尤其是造成可见毁损性溃疡或肿胀者，如布鲁里溃疡、麻风病和淋巴丝虫病。污名导致社会排斥、生活质量和福祉下降以及心理健康困难。在 SDGs 时代，解决 NCDs 的社会基础并消除造成健康不平等的系统性和结构性障碍，对实现“不让任何人掉队”目标至关重要（WHO, 2015）。世界卫生组织数据表明，目前五分之一的人受 NCDs 影响，全球总计超过 17 亿人。NCDs 每年造成约 18.5 万人死亡，此外还有严重残疾、毁容、失明和营养不良。尽管 NCDs 在 149 个国家地方性流行，1975—2011 年间批准的新药中只有不到 1% 用于 NCDs（WHO, 2015）。

=== NCDs 的社会与环境决定因素

NCDs 的发生是内在与外在因素复杂关系的结果，这些因素细分为社会经济和环境特征（Mackey et al., 2014）。它并非低收入和中等收入国家的独有状况，因为一些高收入国家也可能有社会脆弱地区和难以获得卫生服务的地区，导致不同应对疾病方式（Barata, 2012）。这些疾病持续存在的语境充满有利于或忽视其存在的情境。这些情境列于下文（图 22.1），如果得到适当处理，可限制 NCDs 的进展，甚至扭转局面，使其从 NCDs 名单中排除。

对社会和经济不平等等结构性问题投资不足，使有利于 NCDs（尤其是传染性和接触性 NCDs）发展的环境持续存在。必须考虑不仅发展与疾病直接相关的行动，还要考虑人口居住的整个语境的重要性。提供基本环境卫生、获得教育和医疗服务以及减少贫困和社会不平等的社会政策，必须被承认为 NCDs 发生的重要预防行动（Bertolozzi et al., 2020）。

#figcetz([22.1], [与被忽视疾病发生相关的因素及其关系（据原图重绘，中文标注）。], fig221(), width: 82%)

=== NCDs 与营养的相互作用

如前所述，NCDs 的决定过程复杂，涉及多层次因素，从远端（如社会环境、经济因素、政策、生活条件和环境卫生）到近端（如遗传、生理和营养因素）（Ehrenberg and Ault, 2005）。要全面理解 NCDs 发生的不同模式，必须考虑包括个体属性在内的所有因素。营养状况等个体因素对免疫反应有直接影响。

NCDs 与营养之间的相互作用基于营养素竞争。感染性生物（如寄生虫、病毒或细菌）利用宿主（此处为人体）作为其生存、生长、繁殖和传播所需所有营养素的来源（Hall et al., 2012）。然而，感染性生物的影响超出营养需求。影响涉及宿主对病原生物的反应，导致代谢率增加、食欲丧失、免疫反应级联和病理组织变化（Farhadi and Ovchinnikov, 2018）。此外，发热导致能量和微量营养素需求增加。这些反应是宿主针对急性感染的保护机制。然而，当宿主面临慢性或反复感染时，这些反应可导致营养不足，尤其当宿主营养状况已受损时（Solomons, 2007）。另一方面，营养不足增加感染易感性、疾病严重程度和恢复能力（Katona and Katona-Apte, 2008; Hall et al., 2012），形成恶性循环。因此，NCDs 与营养不良之间的时间关系（何者先发生）尚未完全确定（图 22.2）。

由于缺乏清洁水、卫生食品处理和有效个人卫生，肠道寄生虫可导致食物摄入减少、吸收不良和内源性营养素损失（Katona and Katona-Apte, 2008）。NCDs 不仅加剧营养不良风险，还可影响生长和认知发展。肠道蠕虫感染与低智商、贫血、营养不足和生长迟缓（年龄别身高低）相关（Guan and Han, 2019）。虽然已知寄生虫可导致营养不良，但营养不良本身在多大程度上导致寄生虫感染增加尚不清楚。然而，这些状况常共存，因此应一起考虑。

#figcetz([22.2], [营养不良与感染的螺旋（据原图重绘，中文标注）。], fig222(), width: 76%)

=== 针对性干预

在全球范围内，卫生政策需要优先管理 NCDs，以遏制其社会有害影响，例如：

#glist(
  [全球健康倡议：涉及国家间合作，尤其是低人类发展指数国家与中高收入国家之间的合作（Banati and Moatti, 2008）；],
  [研究与创新：促进聚焦 NCDs 控制、消除或根除的研究与创新；媒介控制策略的开发、规划和绩效；扩大旨在生产和获取药物的倡议（Yamey et al., 2018），例如被忽视疾病药物倡议（DNDi）、结核病药物开发全球联盟和 UNITAID——创新发展融资实验室；],
  [基本需求：提供安全水、环境卫生和个人卫生，重点是克服社会差距和不平等（Ault, 2007）。],
)

#casebox([案例研究：结核病], [
  尽管结核病已不再列入世界卫生组织 NCDs 名单，但 1993 年世卫组织宣布结核病为全球公共卫生紧急事件，结束了长期全球忽视期。然而，它仍是与 NCDs 相关的重大复杂公共卫生问题和全球关切。结核病影响穷人，目前被称为被忽视人群（de Araújo et al., 2020）。此外，结核病负担受被忽视风险因素影响（Abdoli et al., 2019）。世界卫生组织要求通过“终止结核病战略”控制疾病，包括 2020 和 2025 年全球里程碑的三项目标（WHO, 2020c）。请见表 22.1。

  #tab([22.1], [结核病事实与数据], 2, (
    [序号], [目标],
    [1], [到 2030 年与 2015 年相比，结核病发病率（每 10 万人口每年新发和复发结核病例）降低 80%。2020 年里程碑：降低 20%；2025 年里程碑：降低 50%。],
    [2], [到 2030 年与 2015 年相比，年度结核病死亡人数降低 90%。2020 年里程碑：降低 35%；2025 年里程碑：降低 75%。],
    [3], [受结核病影响的家庭不面临灾难性成本（到 2020 年），以及联合国可持续发展目标（到 2030 年）：终止结核病流行。],
  ), widths: (0.55fr, 4.2fr), size: 8.5pt)

  据认为，全球化往往促成人员流动，政治不稳定和战争可造成流离失所，二者都助长疾病传播。因此，全球结核病控制要求跨学科和跨地理边界协调应对。国家结核病控制规划的主要挑战是：

  #glist(
    [充分而主动的监测以进行病例发现和随访；],
    [保证成功结果，优先高治愈率和低默认治疗率；],
    [坚持治疗方案以避免抗生素耐药。],
  )

  结核病可由流行病学三角（图 22.3）解释，也称为传染病传统模型，由三个要素组成：外因、易感宿主以及使宿主与因子结合的环境。

  #figcetz([22.3], [结核病的流行病学三角（据原图重绘，中文标注）。], fig223(), width: 62%)

  环境是全球结核病负担中最复杂的因素，因为它代表人类生活的语境，包括物理、社会、经济和文化条件。这些条件——包括拥挤居住、恶劣住房条件、低收入与贫困、缺乏医疗服务、粮食不安全和低教育——为结核病地方性流行创造了理想环境，使其成为被忽视状况（Orcau et al., 2011）。与 NCDs 一样，结核病也有对新药开发投资不足的历史。
])

=== 结论

总之，NCDs 在很大程度上是可预防的。然而，这些状况并未吸引重要的全球公共卫生政策纳入和投资，以推动减少其医学和社会负担的可持续努力。这主要归因于受影响人口的人口特征及其缺乏政治声音。应对 NCDs 的倡议必须纳入国家和区域卫生规划，并与实现全民健康覆盖和 SDGs 的全球承诺保持一致。这些倡议应基于四个支柱：（1）确保所有人都能获得和负担安全有效的治疗；（2）赋权区域、国家和地方社区采取积极主动行动；（3）加强卫生系统以交付更好结果；（4）建立强大全球伙伴联盟以建设倡导、动员资源、协调行动并确保路线图成功实施（Williams et al., 2019）。最后，在抗击 NCDs 时，必须考虑投资预防措施可能比仅为患病人口和 NCDs 所致慢性病人群提供治疗性照护更具成本效益（Fitzpatrick et al., 2017）。

=== 研究要点与反思练习

请结合本章讨论，开始反思以下问题：

#glistx((
  [为什么有些疾病被称为被忽视的？],
  [NCDs 和状况如何影响减贫战略和经济发展？],
  [结构性暴力概念（第 12 章）在多大程度上有助于理解 NCDs 和状况？],
  [反思还需要做些什么来减少 NCDs 和状况。],
))

#reslist((
  [Houweling, T. A. J., Karim-Kos, H. E., Kulik, M. C., Stolk, W. A., Haagsma, J. A. et al. (2016). “Socioeconomic Inequalities in Neglected Tropical Diseases: A Systematic Review”. _PLOS (Public Library of Science) Neglected Tropical Diseases_, 10 (5): e0004546. https://doi.org/10.1371/journal.pntd.0004546],
  [World Health Organization. (2013). _Sustaining the Drive to Overcome the Global Impact of Neglected Tropical Diseases: Second WHO Report on Neglected Diseases_. Geneva: World Health Organization.],
), title: [拓展资源与阅读])

#reflist((
  [Abdoli, A. and Mofazzal Jahromi, M. A. (2019). “Neglected Factors Affecting the Burden of Tuberculosis”. _Archives of Medical Research_, 50 (1): 19–20. https://doi.org/10.1016/j.arcmed.2019.03.007],
  [de Araújo, R. V., Santos, S. S., Sanches, L. M., Giarolla, J., El Seoud, O. et al. (2020). “Malaria and Tuberculosis as Diseases of Neglected Populations: State of the Art in Chemotherapy and Advances in the Search for New Drugs”. _Memórias do Instituto Oswaldo Cruz_, 115: e200229. https://doi.org/10.1590/0074-02760200229],
  [Ault, S. K. (2007). “Pan American Health Organization’s Regional Strategic Framework for Addressing Neglected Diseases in Neglected Populations in Latin America and the Caribbean”. _Memórias do Instituto Oswaldo Cruz_, 102 (1): 99–107. https://doi.org/10.1590/S0074-02762007005000094],
  [Banati, P. and Moatti, J.-P. (2008). “The Positive Contributions of Global Health Initiatives”. _Bulletin of The World Health Organization_, 86 (11): 820. https://doi.org/10.2471/BLT.07.049361],
  [Barata, R. B. (2012). _Como e Por Que as Desigualdades Sociais Fazem mal à Saúde?_ 21st edn. Rio de Janeiro: Fiocruz.],
  [Bertolozzi, M. R., Takahashi, R. F., França, F. O. de S. and Hino, P. (2020). “The Incidence of Tuberculosis and its Relation to Social Inequalities: Integrative Review Study on PubMed Base”. _Escola Anna Nery_, 24 (1): e20180367. https://doi.org/10.1590/2177-9465-EAN-2018-0367],
  [Dubeux, L. S. (2019). “Evaluation of the Program to Combat Neglected Diseases in Controlling Schistosomiasis Mansoni in Three Hyperendemic Municipalities, Pernambuco, Brazil, 2014”. _Epidemiologia e Servicos de Saude_, 28 (2): e2018085. https://doi.org/10.5123/S1679-49742019000200008],
  [Ehrenberg, J. P. and Ault, S. K. (2005). “Neglected Diseases of Neglected Populations: Thinking to Reshape the Determinants of Health in Latin America and the Caribbean”. _BMC Public Health_, 5 (1): 119. https://doi.org/10.1186/1471-2458-5-119],
  [Farhadi, S. and Ovchinnikov, R. (2018). “The Relationship Between Nutrition and Infectious Diseases: A Review”. _Biomedical and Biotechnology Research Journal (BBRJ)_, 2 (3): 168. https://doi.org/10.4103/bbrj.bbrj_69_18],
  [Farrar, J., Hotez, P. J., Junghanss, T., Kang, G., Lalloo, D. et al. (2014). _Manson’s Tropical Infectious Diseases_, 23rd edn. Philadelphia: Elsevier Saunders.],
  [Fitzpatrick, C., Nwankwo, U., Lenk, E., de Vlas, S. J. and Bundy, D. A. P. (2017). “An Investment Case for Ending Neglected Tropical Diseases”. In K. K. Holmes, S. Bertozzi, B. R. Bloom and P. Jha (eds.) _Major Infectious Diseases_. Washington, DC: The International Bank for Reconstruction and Development / The World Bank.],
  [Fonseca, B. P., Albuquerque, P. C. and Zicker, F. (2020). “Neglected Tropical Diseases in Brazil: Lack of Correlation Between Disease Burden, Research Funding and Output”. _Tropical Medicine and International Health_, 25 (11): 1373–1384. https://doi.org/10.1111/tmi.13478],
  [Gondim de Oliveira, R. (2018). “Sentidos das Doenças Negligenciadas na Agenda da Saúde Global: O Lugar de Populações e Territórios”. _Ciência and Saúde Coletiva_, 23 (7): 2291–2302. https://doi.org/10.1590/1413-81232018237.09042018],
  [Guan, M. and Han, B. (2019). “Association Between Intestinal Worm Infection and Malnutrition Among Rural Children Aged 9–11 Years Old in Guizhou Province, China”. _BMC Public Health_, 19 (1): 1204. https://doi.org/10.1186/s12889-019-7538-y],
  [Hall, A., Zhang, Y., MacArthur, C. and Baker, S. (2012). “The Role of Nutrition in Integrated Programs to Control Neglected Tropical Diseases”. _BMC Med_, 10: 41. https://doi.org/10.1186/1741-7015-10-41],
  [Hotez, P. J. (2017). “The Poverty-Related Neglected Diseases: Why Basic Research Matters”. _PLOS Biology_, 15 (11): e2004186. https://doi.org/10.1371/journal.pbio.2004186],
  [Katona, P. and Katona-Apte, J. (2008). “The Interaction Between Nutrition and Infection”. _Clinical Infectious Diseases_, 46 (10): 1582–1588. https://doi.org/10.1086/587658],
  [Kirigia, J. M. and Mburugu, G. N. (2017). “The Monetary Value of Human Lives Lost Due to Neglected Tropical Diseases in Africa”. _Infectious Diseases of Poverty_, 6: 165. https://doi.org/10.1186/s40249-017-0379-y],
  [Lenk, E. J., Redekop, W. K., Luyendijk, M., Rijnsburger, A. J. and Severens, J. L. (2016). “Productivity Loss Related to Neglected Tropical Diseases Eligible for Preventive Chemotherapy: A Systematic Literature Review”. _PLOS Neglected Tropical Diseases_, 19. https://doi.org/10.1371/journal.pntd.0004397],
  [Liang, S., Yang, C., Zhong, B., Guo, J., Li, H. et al. (2014). “Surveillance Systems for Neglected Tropical Diseases: Global Lessons from China’s Evolving Schistosomiasis Reporting Systems, 1949–2014”. _Emerging Themes in Epidemiology_, 11 (1): 19. https://doi.org/10.1186/1742-7622-11-19],
  [Mackey, T. K., Liang, B. A., Cuomo, R., Hafen, R., Brouwer, K. C. et al. (2014). “Emerging and Reemerging Neglected Tropical Diseases: A Review of Key Characteristics, Risk Factors, and the Policy and Innovation Environment”. _Clinical Microbiology Reviews_, 27 (4): 949–979. https://doi.org/10.1128/CMR.00045-14],
  [Morel, C. (2006). “Innovation in Health and Neglected Diseases”. _Cadernos de Saúde Pública_, 22 (8): 1522–1523. https://doi.org/10.1590/S0102-311X2006000800001],
  [Morse, S. S. (2012). “Public Health Surveillance and Infectious Disease Detection”. _Biosecurity and Bioterrorism: Biodefense Strategy, Practice, and Science_, 10 (1): 6–16. https://doi.org/10.1089/bsp.2011.0088],
  [Ochola, E. A., Karanja, D. M. S. and Elliott, S. J. (2021). “The Impact of Neglected Tropical Diseases (NTDs) on Health and Wellbeing in Sub-Saharan Africa (SSA): A Case Study of Kenya”. _PLOS Neglected Tropical Diseases_, 15 (2): e0009131. https://doi.org/10.1371/journal.pntd.0009131],
  [Orcau, À., Caylà, J. A. and Martínez, J. A. (2011). “Present Epidemiology of Tuberculosis: Prevention and Control Programs”. _Enfermedades Infecciosas y Microbiología Clínica_, 29: 2–7. https://doi.org/10.1016/S0213-005X(11)70011-8],
  [Solomons, N. W. (2007). “Malnutrition and Infection: An Update”. _British Journal of Nutrition_, 98 (S1): S5–S10. https://doi.org/10.1017/S0007114507832879],
  [Sorgho, G., Lavadenz, F. and Matala, O. O. T. (2018). “A Call to Support Francophone African Countries to End the Tremendous Suffering from NTDs”. World Bank, Health, Nutrition and Population Global Practice. Available at: https://pdfs.semanticscholar.org/4bf6/605eaaafa490e9f547318bfe66e5322ab450.pdf (Accessed: 1 November 2020).],
  [Thacker, S. B. and Birkhead, G. S. (2008). “Surveillance”. In M. B. Gregg (ed.) _Field Epidemiology_. Oxford: Oxford University Press.],
  [World Health Organization. (2009). _Neglected Tropical Diseases, Hidden Successes, Emerging Opportunities_. Geneva: World Health Organization.],
  [World Health Organization. (2015). _Investing to Overcome the Global Impact of Neglected Tropical Diseases: Third WHO Report on Neglected Tropical Diseases 2015_. Geneva: World Health Organization.],
  [World Health Organization. (2017a). _Integrating Neglected Tropical Diseases into Global Health and Development: Fourth WHO Report on Neglected Tropical Diseases_. Geneva: World Health Organization.],
  [World Health Organization. (2017b). _Ten Years In Public Health, 2007–2017_. Geneva: World Health Organization.],
  [World Health Organization. (2020a). _Ending the Neglect to Attain the Sustainable Development Goals: A Road Map for Neglected Tropical Diseases 2021–2030_. Geneva: World Health Organization.],
  [World Health Organization. (2020b). “Control of Neglected Tropical Diseases”. Available at: https://www.who.int/teams/maternal-newborn-child-adolescent-health-and-ageing/maternal-health/about/control-of-neglected-tropical-diseases (Accessed: 30 November 2020).],
  [World Health Organization. (2020c). _Global Tuberculosis Report_, 1st edn. Geneva: World Health Organization.],
  [World Health Organization. (2021). “Snakebite”. Available at: https://www.who.int/health-topics/snakebite#tab=tab_1 (Accessed: 20 August 2021).],
  [Williams, D. J., Faiz, M. A., Abela-Ridder, B., Ainsworth, S., Bulfone, T. C. et al. (2019). “Strategy For A Globally Coordinated Response To a Priority Neglected Tropical Disease: Snakebite Envenoming”. _PLOS Neglected Tropical Diseases_, 13 (2): e0007059. https://doi.org/10.1371/journal.pntd.0007059],
  [Yamey, G., Batson, A., Kilmarx, P. H. and Yotebieng, M. (2018). “Funding Innovation In Neglected Diseases”. _BMJ_, k1182. https://doi.org/10.1136/bmj.k1182],
))
