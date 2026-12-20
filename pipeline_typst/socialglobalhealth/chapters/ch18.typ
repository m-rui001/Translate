#import "../template.typ": *

// 图 18.1 CeTZ 重绘：影响饮食文化适应的因素（中文标注）
#let fig181() = canvas({
  import draw: *
  let ink = rgb("#1c3b43")
  let gray = rgb("#e0e3e2")
  let dark = rgb("#6b7170")
  let fs = 6.8pt
  let panel(x1, y1, x2, y2, fill: white, stroke: 0.8pt + ink, radius: 0.0) = {
    draw.rect((x1, y1), (x2, y2), fill: fill, stroke: stroke, radius: radius)
  }
  let txt(x, y, body, size: fs, weight: "regular", fill: ink, width: 4.0, align: left) = {
    draw.content((x, y), block(width: width * 1cm, {
      set par(first-line-indent: 0pt, leading: 0.55em, justify: false)
      set text(size: size, fill: fill, weight: weight)
      body
    }), anchor: "north-west")
  }
  // 顶部标签
  panel(1.4, 8.65, 3.2, 9.15, fill: dark, stroke: none)
  draw.content((2.3, 8.9), text(size: 7.4pt, weight: "bold", fill: white)[移民前], anchor: "center")
  panel(10.9, 8.65, 12.7, 9.15, fill: dark, stroke: none)
  draw.content((11.8, 8.9), text(size: 7.4pt, weight: "bold", fill: white)[移民后], anchor: "center")

  // 左侧大面板（移民前）
  panel(0.3, 0.55, 4.3, 8.45, fill: gray, stroke: none, radius: 0.35)
  // 个体层面框
  panel(0.85, 5.05, 4.0, 8.15, fill: gray, stroke: 0.7pt + rgb("#777f7e"))
  draw.content((1.55, 6.35), text(size: 6.4pt, fill: ink)[个体层面], anchor: "center")
  txt(1.65, 7.95, [*文化影响：*\ 饮食模式、烹饪传统、烹调风格。], width: 2.2)
  txt(1.65, 6.55, [*生活方式影响：*\ 工作与休闲的活动水平、压力、移民原因、城市与农村差异。], width: 2.2)
  // 环境层面框
  panel(0.85, 0.9, 4.0, 4.45, fill: gray, stroke: 0.7pt + rgb("#777f7e"))
  draw.content((1.55, 2.25), text(size: 6.4pt, fill: ink)[环境层面], anchor: "center")
  txt(1.65, 4.25, [*营养转型：*\ 快餐可得性、快餐可负担性。], width: 2.2)
  txt(1.65, 2.6, [*迁移驱动力：*\ 被迫迁移或经济选择。], width: 2.2)

  // 右侧大面板（移民后）
  panel(10.4, 0.55, 14.7, 8.45, fill: gray, stroke: none, radius: 0.35)
  panel(10.95, 4.05, 14.25, 8.15, fill: gray, stroke: 0.7pt + rgb("#777f7e"))
  txt(11.15, 7.95, [*饮食与生活方式转变：*\ 加工食品增加（糖、饱和脂肪和盐摄入增加）。\ \ 节庆食物的持续保留。\ \ 身体活动减少。], width: 2.9)
  panel(10.95, 1.15, 14.25, 3.55, fill: gray, stroke: 0.7pt + rgb("#777f7e"))
  txt(11.15, 3.35, [*健康影响：*\ 心血管疾病、高血压、肥胖、2 型糖尿病风险增加。], width: 2.9)
  draw.line((12.6, 4.05), (12.6, 3.55), stroke: 2.6pt + ink, mark: (end: "stealth"))

  // 中部：迁移箭头、东道国暴露、调节因素
  draw.line((4.35, 6.05), (10.35, 6.05), stroke: 0.8pt + ink, mark: (end: "stealth"))
  // 迁移块箭头
  draw.line((5.4, 6.9), (7.0, 6.9), stroke: 6.5pt + rgb("#5d6463"))
  draw.line((7.0, 6.9), (7.55, 6.9), stroke: 6.5pt + rgb("#5d6463"), mark: (end: "stealth"))
  draw.content((6.45, 6.9), text(size: 7.4pt, weight: "bold", fill: white)[迁移], anchor: "center")
  draw.content((7.35, 5.82), text(size: 7.0pt, fill: ink)[东道国暴露], anchor: "center")

  // 调节因素框
  panel(4.75, 1.4, 8.95, 4.95, fill: gray, stroke: none, radius: 0.3)
  txt(5.0, 4.72, [*调节因素：*\ 社会经济状况\ 家庭动态与性别\ 代际身份\ 族裔认同/文化归属\ 年龄\ 迁移史——被迫迁移？\ 公平获得文化适切照护\ 粮食安全], width: 3.7)
  draw.line((7.35, 4.95), (7.35, 5.82), stroke: 0.8pt + ink, mark: (end: "stealth"))
})

#chaphead(18, [解析 21 世纪的饮食文化适应], authors: ("阿曼达·罗德里格斯·阿莫林·阿德博耶", "阿曼达·P·摩尔", "克劳迪娅·斯图尔特", "古尔沙纳拉·贝古姆"), en: "Unravelling Dietary Acculturation in the 21st Century")

=== 引言

饮食文化适应是一个动态而复杂的过程，且尚未被充分理解（Blanchet et al., 2018）。研究表明，这些变化可对全球移民产生短期和长期健康后果。本章描述与迁移相关的饮食变化及随之而来的健康后果。本章还涵盖与全球化相关的饮食变化方面，包括加工食品消费增加，而加工食品热量、饱和脂肪、糖和盐含量高。全球加工食品消费与不良饮食和肥胖相关，对全球公共卫生产生重大影响（Pingali, 2007）。

=== 术语：移民与迁入者

“移民”（migrant）和“迁入者”（immigrant）二词常互换使用，澄清其区别很有用，因为它影响饮食变化模式。“移民”一词常用于描述自愿而临时地从原籍国境内一个地区迁往另一地区（内部迁移）或迁往另一国家（国际迁移）的人（Scagliusi et al., 2018）。这种短期人员流动可能由于需要医疗、临时或固定期限就业、教育或商务旅行。

“迁入者”一词描述自愿离开原籍国并合法迁移到另一国家永久或长期居住的个体。迁移的主要原因通常与经济繁荣、职业机会、更好教育和生活质量或家庭团聚有关。迁入者社区可能包括第一代（在国外出生）和第二代（父母在国外出生）（Anderson and Blinder, 2019）。

=== 饮食变化模式与迁移前的饮食模式

饮食文化适应被描述为饮食模式的转变，发生人群接触新文化并暴露于新食物和食物获取实践之时（Berry and Sam, 1997）。然而，文化适应一词最初被定义为双向术语，意味着东道人口或迁移群体都可能因彼此文化影响而经历变化（Redfield et al., 1936）。严格而言，“同化”一词更准确描述迁入者和移民从传统饮食模式向多数文化食物习惯转变的过程（Berry and Sam, 1997）。食物实践主要通过父母向子女传递而习得；这一学习历程既有显性方面（即关于吃什么的言语交流），也有隐性方面（即为儿童构建的日常惯例）（Savage et al., 2007）。食物风味和调味在儿童食物接受与偏好中起作用。

非西方国家的传统饮食模式常被认为比现代饮食模式更健康（Bhopal, 2014）。据报道，迁移前的西非饮食富含蔬菜、水果、块根、植物油，糖含量低。类似地，在南亚社区，传统饮食包括淀粉类主食，如米饭和 roti、paratha 等传统面包，与蔬菜、豆类和豆科植物一起食用（Leung and Stanner, 2011），这种饮食纤维相对较高、脂肪较低（Wyke and Landman, 1997）。此类全谷物饮食对减少炎症、氧化应激和感染所致死亡的保护作用已被持续报道（Jacobs and Gallaher, 2004; Jacobs et al., 2007; Aune et al., 2016）。

=== 营养转型与日益城市化

尽管许多移民群体的传统饮食模式有一些益处，营养转型是许多低收入和中等收入国家的常见现象（Popkin et al., 2012）。该模型用于描述随经济发展变化而出现的饮食、身体活动和疾病原因转变（Popkin, 1993）。在全球，快餐连锁店和大规模食品生产的新趋势被复制，以致一个人无需居住在高收入国家就能接受西方食物同化。随着人口更加城市化，这在许多国家造成负面健康后果；RODAM 研究追踪加纳城市和农村社区的饮食变化及相关健康后果，注意到城市环境中营养转型相关的肥胖、高血压和 2 型糖尿病增加（Agyemang et al., 2016）。Pingali（2007）的研究还识别出亚洲城市中产阶级饮食西方化的模式：从主食（如米饭）转向牲畜和乳制品、蔬菜、水果、脂肪和油类。

随后一项关于跨国食品饮料企业在零售、制造和餐饮服务部门推动亚洲食物系统变化的综述发现，超加工食品销售在大多数中等收入国家迅速增加。碳酸/起泡饮料是主要产品，其中可口可乐和百事可乐形成区域寡头垄断（Baker and Friel, 2016）。超加工食品设计为可随时随地食用。当时间宝贵且当地环境中新鲜食物可及性和可得性稀缺时，边走边吃的观念可能很有吸引力（Yoon et al., 2018）。然而，这种饮食西方化压力并非总是如此。在一些低收入国家，快餐连锁店价格昂贵，大多数人负担不起。即便有且可及，快餐也可能受到文化和社会控制，被视为“周末款待”而非日常放纵（Martínez, 2013）。

=== 迁移后的饮食模式

迁移后的饮食变化通常包括脂肪、糖和盐摄入增加。这种高能量密度食物消费模式加上身体活动减少，增加了移民人口相关的慢性病风险（Renzaho and Burns, 2006; Gilbert and Khokhar, 2008; Shetty, 2013; Babatunde-Sowole et al., 2018）。随着移民代际身份提高，由于文化适应和采纳“现代”生活方式，往往出现不健康食物习惯的趋势（图 18.1）。这一现象已在欧洲大陆、英国、美国、加拿大和澳大利亚观察到（Gilbert and Khokhar, 2008）。年龄和代际身份是解释饮食习惯变化的主要因素（Stirbu et al., 2006; Koya and Egede, 2007）。这在移民社区年轻一代中很突出，因为他们经历快速社会文化变化，接触全球影响和快餐连锁（Gilbert and Khokhar, 2008）。健康社会决定因素框架可为这一现象提供理论基础，强调相互关联的上游因素和社会分层，如第 13 章所讨论。分层造成对风险和健康保护因素的不同暴露。对这些因素的脆弱性在社会群体间产生不同后果，有助于理解健康不平等，并批判性地框定解决方案。

在英国，东南亚社区年轻一代改变饮食习惯，纳入该语境中可得且流行的食物（如薯片、三明治、糕点、烤土豆和披萨），因为它们被认为方便且与东道国相关（Jamal, 1998; Gilbert and Khokhar, 2008）。一项关于南亚人迁移到欧洲后饮食习惯的综述显示类似趋势，即能量和脂肪摄入大幅增加（Holmboe-Ottesen and Wandel, 2012）。对高收入国家非洲裔社区的研究尤其凸显，由于城市食物环境提供诱人且负担得起的快餐，年轻人维持或采纳健康饮食习惯面临困难（Ngongalah et al., 2018）。

#figcetz([18.1], [影响饮食文化适应的因素（据原图重绘，中文标注）。], fig181(), width: 90%)

然而，文化食物传统的吸引力很强，尤其对表现出更强族裔认同的第一代移民。年长女性尤其充当文化饮食习惯的守门人（Gerchow et al., 2014）。在不熟悉环境中迁移的个体可能感到孤立和孤独（Carballo and Nerukar, 2001）。文化食物可提供与家乡的有形联系（Gunew, 2000），帮助维持文化认同（Wright et al., 2021），并提供舒适感（Ore, 2018）。Quandt 等人（2001）凸显食物如何发挥更广泛社会作用；烹饪和分享食物可加强社会关系和文化规范。当健康饮食建议与文化传统冲突时，这会造成挑战（Osokpo et al., 2021）。采纳非传统饮食习惯可能并非移民新饮食模式的唯一解释。纳入特定族裔传统与吸收新饮食习惯（如加工食品）可相互叠加，促成健康影响。例如，大量食用族裔节庆食物（高碳水、动物蛋白、糖和脂肪）被注意到会增加非传染性疾病风险（Azar et al., 2013）。

因迫害、战争或自然灾害而被迫迁移的经历可能带来额外复杂性。生活在紧急住宿中的被迫迁移者所经历的饮食变化可显著影响传统餐食和进餐模式（Harris, 2009）。英国寻求庇护者的食物经历表明，单身男性到达时往往烹饪技能有限或没有烹饪技能，更可能依赖快餐店。生活在收容所中的单身男性和女性以及已婚夫妇的社会隔离，导致对食物路径缺乏自主性，伴随抑郁，导致体重增加和肥胖（Harris, 2009）。

一系列其他社会文化因素可塑造食物选择。在居住美国的拉丁裔移民人口中，健康食物选择背后的复杂心理受社会经济地位和家庭动态影响（Gerchow et al., 2014）。类似地，粮食不安全以及被认为文化无关的健康营养建议的感知，被注意到影响英国非洲和加勒比社区饮食选择（Ochieng, 2011; Osei-Kwasi et al., 2019）。这些发现指向潜在因素的复杂性，影响迁移后变化，包括原籍国、城市/农村居住地、社会经济和文化因素（Holmboe-Ottesen and Wandel, 2012）。

=== 饮食文化适应的健康影响

饮食和生活方式在许多慢性病病因学中的重要性已被广泛认识。加工食品消费增加与主要健康问题表现之间明显相关，如肥胖、心血管疾病（CVD）、糖尿病和高血压率上升（Gilbert and Khokhar, 2008）。一项考察移民群体肥胖风险（尤其从肥胖率较低国家迁移到较高国家）的综述确认了假设：移民到达新国家时带有健康优势，包括更健康体重（Murphy et al., 2017）。Gilbert 与 Khokhar（2008）观察到，谷物和豆类等饮食成分可能与原籍国慢性病风险降低相关。然而，这种健康优势随时间逐渐下降，移民社区健康状况变得比东道人口更差（Barozzino, 2010）。这种不健康体重增加可导致移民人口与本地人口相比相似或更高的肥胖风险，此类健康结果差异可能是饮食、其他健康行为、遗传易感性和发育编程相互作用的结果（Leung and Stanner, 2011）。类似地，尽管英国西非移民的 CVD 风险低于多数人口（Health Survey for England, 2006），但有证据表明这种保护效应在后续几代中丧失（Donin et al., 2010）。这些风险可能因贫困和歧视而加剧。

=== 支持移民与少数群体社区的健康

=== 医疗保健中的文化能力

提供对居住在高收入国家的少数群体社区具有文化显著性的饮食和生活方式建议，是关键的医疗优先事项（WHO, 2018）。然而，饮食实践深植于社区文化，提供超越单纯营养的文化认同符号，并证明难以改变（Goody and Drago, 2009）。因此，提供文化胜任照护要求实践者理解饮食规范、传统和实践，并以此作为建议基础。对健康有益或中性的饮食传统应受鼓励，需要修改的行为应在其所发展的历史和文化框架内考虑（Airhihenbuwa, 1995）；这意味着当个人认为食物与其文化认同一致时，建议避免用高脂肪烹饪传统菜肴不太可能有效。在欧洲和美国，医疗实践者指出支持移民的障碍，包括文化饮食实践的基本知识，以及语言和沟通障碍，还有缺乏时间和资源（Zeh et al., 2018; Goff et al., 2020）。

=== 文化敏感的饮食干预

文化定制的饮食干预被证明能改善移民人口的参与度和健康结果（Liu et al., 2012）。文化敏感的饮食干预不仅涉及提供与饮食习惯相关的详细饮食信息，还以文化显著的方式提供，处理特定文化群体特有的更广泛社会文化因素。这包括理解社会经济影响、迁移史、家庭结构和角色以及其他文化建构（Kreuter et al., 2003）。例如，非洲文化是集体主义的，这是一种个体把自己视为群体不可分割部分的社会模式（Osokpo and Riegel, 2021）。家庭用餐社会互动中的集体主义行为（对许多少数族裔而言是关键文化建构）可使饮食改变困难，例如确保家庭和谐优先于个体饮食需求（Osokpo and Riegel, 2021）。行为改变涉及考虑能力、动机和环境影响（Michie et al., 2014）。对移民人口，这意味着健康建议需向个体提供纳入文化食物偏好的饮食知识；处理动机问题，如建议与文化认同的兼容性以及对饮食改变健康益处的信念；并容纳环境因素——如社会影响、当地食物环境和财务约束（Moore et al., 2019）。

=== 结论

本章探讨文化适应的组成部分，并捕捉迁移前后的饮食模式。凸显了改善少数群体/移民社区健康不平等的重要性，强调设计医疗环境干预时的文化能力和敏感性。尽管该领域已开展许多研究，饮食文化适应仍是一个动态而复杂、尚未被充分理解的过程（Blanchet et al., 2018）。需要更多研究以建立全球关联，厘清饮食习惯、社会经济地位、医疗服务可及性、健康素养和遗传的作用。

=== 研究要点与反思练习

阅读本章后，请反思以下问题：

#glist(
  [为什么在与移民社区工作时澄清术语很重要？],
  [移民社区研究报告的常见饮食模式和健康后果有哪些？],
  [为移民设计有效健康支持项目时需要考虑哪些关键组成部分？],
)

#reslist((
  [Bhopal, R. S. (2014). _Migration, Ethnicity, Race and Health in Multicultural Societies_, 2nd edn. Oxford: Oxford University Press.],
  [Leung, G. and Stanner, S. (2011). “Diets of Minority Ethnic Groups in the UK: Influence on Chronic Disease Risk and Implications for Prevention”. _Nutrition Bulletin_, 36 (2): 161–198. https://doi.org/10.1111/j.1467-3010.2011.01889.x],
), title: [拓展资源与阅读])

#reflist((
  [Agyemang, C., Meeks, K., Beune, E., Owusu-Dabo, E., Mockenhaupt, F. P. et al. (2016). “Obesity and Type 2 Diabetes in Sub-Saharan Africans–Is the Burden in Today’s Africa Similar to African Migrants in Europe? The RODAM Study”. _BMC Medicine_, 14 (1): 1–12. https://doi.org/10.1186/s12916-016-0709-0],
  [Airhihenbuwa, C. O. (1995). _Health and Culture: Beyond the Western Paradigm_. London: Sage.],
  [Anderson, B. and Blinder, S. (2019). _Who Counts As A Migrant? Definitions and Their Consequences_. Migration Observatory Briefing, COMPAS. Oxford: University of Oxford.],
  [Aune, D., Keum, N., Giovannucci, E., Fadnes, L. T., Boffetta, P. et al. (2016). “Whole Grain Consumption and Risk of Cardiovascular Disease, Cancer, and All Cause and Cause Specific Mortality: Systematic Review and Dose-Response Meta-Analysis of Prospective Studies”. _BMJ_, 353: i2716. https://doi.org/10.1136/bmj.i2716],
  [Azar, K. M. J., Chen, E., Holland, A. T. and Palaniappan, L. P. (2013). “Festival Foods in the Immigrant Diet”. _Journal of Immigrant and Minority Health_, 15 (5): 953–960. https://doi.org/10.1007/s10903-012-9705-4],
  [Babatunde-Sowole, O. O., Power, T., Davidson, P., Ballard, C. and Jackson, D. (2018). “Exploring the Diet and Lifestyle Changes Contributing to Weight Gain Among Australian West African Women Following Migration: A Qualitative Study”. _Contemporary Nurse_, 54 (2): 150–159. https://doi.org/10.1080/10376178.2018.1459760],
  [Baker, P. and Friel, S. (2016). “Food Systems Transformations, Ultra-Processed Food Markets and the Nutrition Transition in Asia”. _Globalization and Health_, 12 (1): 1–15. https://doi.org/10.1186/s12992-016-0223-3],
  [Barozzino, T. (2010). “Immigrant Health and the Children and Youth of Canada: Are We Doing Enough?” _Healthcare Quarterly (Toronto, Ont.)_, 14 (1): 52–59.],
  [Berry, J. and Sam, D. (1997). _Handbook of Cross-Cultural Psychology: Social Behavior and Applications_. Boston: Allyn and Bacon.],
  [Bhopal, R. (2014). _Migration, Ethnicity, Race and Health in Multicultural Societies_. Oxford: Oxford University Press.],
  [Blanchet, R., Nana, C. P., Sanou, D., Batal, M. and Giroux, I. (2018). “Dietary Acculturation Among Black Immigrant Families Living in Ottawa—A Qualitative Study”. _Ecology of Food and Nutrition_, 57 (3): 223–245. https://doi.org/10.1080/03670244.2018.1455674],
  [Carballo, M. and Nerukar, A. (2001). “Migration, Refugees, and Health Risks”. _Emerging Infectious Diseases_, 7 (3): 556–560. https://doi.org/10.3201/eid0707.017733],
  [Donin, A. S., Nightingale, C. M., Owen, C. G., Rudnicka, A. R., McNamara, M. C. et al. (2010). “Nutritional Composition of the Diets of South Asian, Black African-Caribbean and White European Children in the United Kingdom: The Child Heart and Health Study in England (CHASE)”. _British Journal of Nutrition_, 104 (2): 276–285. https://doi.org/10.1017/s000711451000070x],
  [Gerchow, L., Tagliaferro, B., Squires, A., Nicholson, J., Savarimuthu, S. M. et al. (2014). “Latina Food Patterns in the United States: A Qualitative Metasynthesis”. _Nursing Research_, 63 (3): 182–193. https://doi.org/10.1097/NNR.0000000000000030],
  [Gilbert, P. A. and Khokhar, S. (2008). “Changing Dietary Habits of Ethnic Groups in Europe and Implications for Health”. _Nutrition Reviews_, 66 (4): 203–215. https://doi.org/10.1111/j.1753-4887.2008.00025.x],
  [Goff, L. M., Moore, A., Harding, S. and Rivas, C. (2020). “Providing Culturally Sensitive Diabetes Self-Management Education and Support for Black African and Caribbean Communities: A Qualitative Exploration of the Challenges Experienced by Healthcare Practitioners in Inner London”. _BMJ Open Diabetes Res Care_, 8 (2): e001818. https://doi.org/10.1136/bmjdrc-2020-001818],
  [Goody, C. M. and Drago, L. (2009). “Using Cultural Competence Constructs to Understand Food Practices and Provide Diabetes Care and Education”. _Diabetes Spectrum_, 22 (1): 43–47. https://doi.org/10.2337/diaspect.22.1.43],
  [Gunew, S. (2000). “Introduction: Multicultural Translations of Food, Bodies, Language”. _Journal of Intercultural Studies_, 21 (3): 227–237. https://doi.org/10.1080/713678979],
  [Harris, A. (2009). _Seminar: Food Experiences of Forced Migrants in the UK_, Food and Migration Workshop, Centre for Migration and Diaspora Studies, SOAS, London, delivered 2–3 February 2009.],
  [Health Survey for England. (2006). _The Health of Minority Ethnic Groups, Volume 1_. London: National Centre for Social Research.],
  [Holmboe-Ottesen, G. and Wandel, M. (2012). “Changes in Dietary Habits After Migration and Consequences for Health: A Focus on South Asians in Europe”. _Food & Nutrition Research_, 56 (1): 18891. https://doi.org/10.3402/fnr.v56i0.18891],
  [Jacobs, D. R., Andersen, L. F. and Blomhoff, R. (2007). “Whole-Grain Consumption Is Associated With A Reduced Risk of Noncardiovascular, Noncancer Death Attributed to Inflammatory Diseases in the Iowa Women’s Health Study”. _The American Journal of Clinical Nutrition_, 85 (6): 1606–1614. https://doi.org/10.1093/ajcn/85.6.1606],
  [Jacobs, D. R., Jr. and Gallaher, D. D. (2004). “Whole Grain Intake and Cardiovascular Disease: A Review”. _Curr Atheroscler Rep_, 6 (6): 415–423. https://doi.org/10.1007/s11883-004-0081-y],
  [Jamal, A. (1998). “Food Consumption Among Ethnic Minorities: The Case of British Pakistanis in Bradford, UK”. _British Food Journal_, 100 (5): 221–227. https://doi.org/10.1108/00070709810221436],
  [Koya, D. L. and Egede, L. E. (2007). “Association Between Length of Residence and Cardiovascular Disease Risk Factors Among An Ethnically Diverse Group of United States Immigrants”. _Journal of General Internal Medicine_, 22 (6): 841–846. https://doi.org/10.1007/s11606-007-0163-y],
  [Kreuter, M. W., Lukwago, S. N., Bucholtz, R. D., Clark, E. M. and Sanders-Thompson, V. (2003). “Achieving Cultural Appropriateness in Health Promotion Programs: Targeted and Tailored Approaches”. _Health Education & Behavior_, 30 (2): 133–146. https://doi.org/10.1177/1090198102251021],
  [Leung, G. and Stanner, S. (2011). “Diets of Minority Ethnic Groups In the UK: Influence on Chronic Disease Risk and Implications for Prevention”. _Nutrition Bulletin_, 36 (2): 161–198. https://doi.org/10.1111/j.1467-3010.2011.01889.x],
  [Liu, J., Davidson, E., Bhopal, R., White, M., Johnson, M. et al. (2012). “Adapting Health Promotion Interventions to Meet the Needs of Ethnic Minority Groups: Mixed Methods Evidence Synthesis”. _Health Technol Assess_, 16 (44): 1–469. https://doi.org/10.3310/hta16440],
  [Martínez, A. D. (2013). “Reconsidering Acculturation in Dietary Change Research Among Latino Immigrants: Challenging the Preconditions of US Migration”. _Ethnicity and Health_, 18 (2): 115–135. https://doi.org/10.1080/13557858.2012.698254],
  [Michie, S., Atkinson, L. and West, R. (2014). _The Behaviour Change Wheel: A Guide To Designing Interventions_. London: Silverback Publishing.],
  [Moore, A. P., Rivas, C. A., Stanton-Fay, S., Harding, S. and Goff, L. M. (2019). “Designing the Healthy Eating and Active Lifestyles for Diabetes (HEAL-D) Self-Management and Support Programme for UK African and Caribbean Communities: A Culturally Tailored, Complex Intervention Under-pinned By Behaviour Change Theory”. _BMC Public Health_, 19 (1): 1–14. https://doi.org/10.1186/s12889-019-7411-z],
  [Murphy, M., Robertson, W. and Oyebode, O. (2017). “Obesity in International Migrant Populations”. _Current Obesity Reports_, 6 (3): 314–323. https://doi.org/10.1007/s13679017-0274-7],
  [Ngongalah, L., Rankin, J., Rapley, T., Odeniyi, A., Akhter, Z. et al. (2018). “Dietary and Physical Activity Behaviours In African Migrant Women Living in High Income Countries: A Systematic Review and Framework Synthesis”. _Nutrients_, 10 (8): 1017. https://doi.org/10.3390/nu10081017],
  [Ochieng, B. M. N. (2011). “Factors Influencing the Diet Patterns and Uptake of Physical Activity Among Black Families.” _International Journal of Health Promotion and Education_, 49 (4): 140–145. https://doi.org/10.1080/14635240.2011.10708221],
  [Ore, H. (2018). “Ambivalent Nostalgia: Jewish-Israeli Migrant Women ‘Cooking’ Ways to Return Home.” _Food, Culture and Society_, 21 (4): 568–584. https://doi.org/10.1080/15528014.2018.1481332],
  [Osei-Kwasi, H. A., Nicolaou, M., Powell, K. and Holdsworth, M. (2019). “‘I Cannot Sit Here and Eat Alone When I Know A Fellow Ghanaian Is Suffering’: Perceptions of Food Insecurity Among Ghanaian Migrants”. _Appetite_, 140: 190–196. https://doi.org/10.1016/j.appet.2019.05.018],
  [Osokpo, O., James, R. and Riegel, B. (2021). “Maintaining Cultural Identity: A Systematic Mixed Studies Review of Cultural Influences on the Self-Care of African Immigrants Living With Non-Communicable Disease”. _Journal of Advanced Nursing_, 77 (9): 3600–3617. https://doi.org/10.1111/jan.14804],
  [Osokpo, O. and Riegel, B. (2021). “Cultural Factors Influencing Self-Care By Persons With Cardiovascular Disease: An Integrative Review”. _International Journal of Nursing Studies_, 116: 103383. doi:10.1016/j.ijnurstu.2019.06.014],
  [Pingali, P. (2007). “Westernization of Asian Diets and the Transformation of Food Systems: Implications for Research and Policy”. _Food Policy_, 32 (3): 281–298. https://doi.org/10.1016/j.foodpol.2006.08.001],
  [Popkin, B. M. (1993). “Nutritional Patterns and Transitions”. _Population and Development Review_, 19 (1): 138–157. https://doi.org/10.2307/2938388],
  [Popkin, B. M., Adair, L. S. and Ng, S. W. (2012). “Global Nutrition Transition and the Pandemic of Obesity in Developing Countries”. _Nutrition Reviews_, 70 (1): 3–21. https://doi.org/10.1111/j.1753-4887.2011.00456.x],
  [Quandt, S. A., Arcury, T. A., Bell, R. A., McDonald, J. and Vitolins, M. Z. (2001). “The Social and Nutritional Meaning of Food Sharing Among Older Rural Adults”. _Journal of Aging Studies_, 15 (2): 145–162. https://doi.org/10.1016/S0890-4065(00)00023-2],
  [Redfield, R., Linton, R. and Herskovits, M. J. (1936). “Memorandum for the Study of Acculturation”. _American Anthropologist_, 38 (1): 149–152. https://doi.org/10.1525/aa.1936.38.1.02a00330],
  [Renzaho, A. M. N. and Burns, C. (2006). “Post-Migration Food Habits of Sub-Saharan African Migrants in Victoria: A Cross-Sectional Study”. _Nutrition and Dietetics_, 63 (2): 91–102. doi:10.1111/j.1747-0080.2006.00055.x],
  [Savage, J. S., Fisher, J. O. and Birch, L. L. (2007). “Parental Influence on Eating Behavior: Conception to Adolescence”. _Journal of Law, Medicine, and Ethics_, 35 (1): 22–34. https://doi.org/10.1111/j.1748-720X.2007.00111.x],
  [Scagliusi, F. B., Porreca, F. I., Ulian, M. D., de Morais Sato, P. and Unsain, R. F. (2018). “Representations of Syrian Food by Syrian Refugees in the City of Sao Paulo, Brazil: An Ethnographic Study”. _Appetite_, 129: 236–244. https://doi.org/10.1016/j.appet.2018.07.014],
  [Shetty, P. (2013). “Nutrition Transition and Its Health Outcomes”. _The Indian Journal of Pediatrics_, 80 (Suppl 1): S21–S27. https://doi.org/10.1007/s12098-013-0971-5],
  [Stirbu, I., Kunst, A. E., Vlems, F. A., Visser, O., Bos, V. et al. (2006). “Cancer Mortality Rates Among First and Second Generation Migrants in the Netherlands: Convergence Toward the Rates of the Native Dutch Population”. _International Journal of Cancer_, 119 (11): 2665–2672. https://doi.org/10.1002/ijc.22200],
  [World Health Organization. (2018). _Report of the Health of Refugees and Migrants in the WHO European Region: No Public Health Without Refugee and Migrant Health_. WHO: Regional Office for Europe.],
  [Wright, K. E., Lucero, J. E., Ferguson, J. K., Granner, M. L., Devereux, P. G. et al. (2021). “The Influence of Cultural Food Security On Cultural Identity and Wellbeing: A Qualitative Comparison Between Second-Generation American and International Students in the United States”. _Ecology of Food and Nutrition_, 60 (6): 636–662. https://doi.org/10.1080/03670244.2021.1875455],
  [Wyke, S. and Landman, J. (1997). “Healthy Eating? Diet and Cuisine Amongst Scottish South Asian People”. _British Food Journal_, 99 (1): 27–34. https://doi.org/10.1108/00070709710158852],
  [Yoon, N.-H., Yoo, S. and Kwon, S. (2018). “Influence of Highly Accessible Urban Food Environment on Weight Management: A Qualitative Study in Seoul”. _International Journal of Environmental Research and Public Health_, 15 (4): 755. https://doi.org/10.3390/ijerph15040755],
  [Zeh, P., Cannaby, A. M., Sandhu, H. K., Warwick, J. and Sturt, J. A. (2018). “A Cross-Sectional Survey of General Practice Health Workers’ Perceptions of Their Provision of Culturally Competent Services to Ethnic Minority People With Diabetes”. _Primary Care Diabetes_, 12 (6): 501–509. https://doi.org/10.1016/j.pcd.2018.07.016],
))
