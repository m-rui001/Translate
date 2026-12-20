#import "../template.typ": *

// 图 10.1 CeTZ 重绘：甜甜圈模型（社会基础与生态上限，中文标注）
#let fig101() = canvas({
  import draw: *
  let ink = rgb("#173a42")
  let dark = rgb("#6b7372")
  let light = rgb("#dfe4e2")
  let pale = rgb("#eef2f1")
  let whitec = rgb("#f8faf9")
  let fs = 6.4pt
  let c = (7.0, 5.3)

  // 同心圆环：外层生态上限区、深色环、浅色环、内层社会基础区
  draw.circle(c, radius: 5.05, fill: pale, stroke: 0.8pt + ink)
  draw.circle(c, radius: 4.35, fill: dark, stroke: none)
  draw.circle(c, radius: 4.12, fill: light, stroke: none)
  draw.circle(c, radius: 3.45, fill: dark, stroke: none)
  draw.circle(c, radius: 3.2, fill: pale, stroke: none)
  draw.circle(c, radius: 2.9, fill: dark, stroke: none)
  draw.circle(c, radius: 2.55, fill: whitec, stroke: none)

  // 九条生态上限分界线（外环）
  let outer-names = (
    (90, "气候变化"),
    (50, "海洋酸化"),
    (10, "化学污染"),
    (-30, "氮磷负荷"),
    (-70, "淡水抽取"),
    (-110, "土地转换"),
    (-150, "生物多样性丧失"),
    (170, "空气污染"),
    (130, "臭氧层耗损"),
  )
  for (ang, name) in outer-names {
    let a = ang * 1deg
    let a2 = (ang + 20) * 1deg
    draw.line(
      (c.at(0) + 4.2 * calc.cos(a2), c.at(1) + 4.2 * calc.sin(a2)),
      (c.at(0) + 5.05 * calc.cos(a2), c.at(1) + 5.05 * calc.sin(a2)),
      stroke: 0.6pt + white,
    )
    let r = 4.68
    draw.content(
      (c.at(0) + r * calc.cos(a), c.at(1) + r * calc.sin(a)),
      block(width: 1.35 * 1cm, {
        set par(first-line-indent: 0pt, leading: 0.5em, justify: false)
        set text(size: fs, fill: ink)
        name
      }),
      anchor: "center",
    )
  }

  // 内圈十二条社会基础分界线
  let inner-names = (
    (105, "水"),
    (75, "食物"),
    (45, "健康"),
    (15, "教育"),
    (-15, "收入与工作"),
    (-45, "和平与正义"),
    (-75, "政治发言权"),
    (-105, "社会公平"),
    (-135, "性别平等"),
    (-165, "住房"),
    (165, "社会网络"),
    (135, "能源"),
  )
  for (ang, name) in inner-names {
    let a = ang * 1deg
    let a2 = (ang + 15) * 1deg
    draw.line(
      (c.at(0) + 0.35 * calc.cos(a2), c.at(1) + 0.35 * calc.sin(a2)),
      (c.at(0) + 2.55 * calc.cos(a2), c.at(1) + 2.55 * calc.sin(a2)),
      stroke: 0.45pt + rgb("#c7d0ce"),
    )
    let r = 1.82
    draw.content(
      (c.at(0) + r * calc.cos(a), c.at(1) + r * calc.sin(a)),
      block(width: 1.15 * 1cm, {
        set par(first-line-indent: 0pt, leading: 0.45em, justify: false)
        set text(size: fs - 0.5pt, fill: ink)
        name
      }),
      anchor: "center",
    )
  }

  // 环上文字
  draw.content((7.0, 8.08), text(size: 8.2pt, weight: "bold", fill: white)[生态上限], anchor: "center")
  draw.content((7.0, 7.4), text(size: 7.4pt, fill: ink)[人类安全与公正的空间], anchor: "center")
  draw.content((6.1, 6.25), text(size: 7.2pt, weight: "bold", fill: white)[社会基础], anchor: "center")
  draw.content((7.0, 2.72), text(size: 7.3pt, weight: "bold", fill: white)[再生型与分配型经济], anchor: "center")

  // 超越箭头（外环向右上）
  let a = 28 * 1deg
  let p0 = (c.at(0) + 4.3 * calc.cos(a), c.at(1) + 4.3 * calc.sin(a))
  let p1 = (c.at(0) + 5.75 * calc.cos(a), c.at(1) + 5.75 * calc.sin(a))
  draw.line(p0, p1, stroke: 2.6pt + dark, mark: (end: "stealth"))
  draw.content((11.45, 7.55), text(size: 7.2pt, weight: "bold", fill: dark)[超越], anchor: "center")

  // 不足箭头（从内环指向中心）
  draw.line((9.55, 6.35), (6.95, 5.25), stroke: 2.3pt + dark, mark: (end: "stealth"))
  draw.content((8.45, 6.02), text(size: 7.0pt, weight: "bold", fill: white)[不足], anchor: "center")
})

#chaphead(10, [行星健康与人类世], authors: ("斯特菲·巴尔纳", "索纳利·萨塔耶", "瓦妮塔·甘地"), en: "Planetary Health and the Anthropocene")

=== 引言

人类社会存在于一个生态语境中，依赖空气、水、食物和健康。本章描述一个识别环境退化类型（称为“行星边界”）及其对人类健康影响的框架。随后我们考察退化的原因，从欧洲殖民主义到工业革命和全球资本主义。我们还思考同时保护人类和地球健康的途径，从联合国可持续发展目标（SDGs）到把全球公共卫生重新框定为“行星”健康。最后，我们描述一个基层倡议的例子，说明如何在生态限度内确保基本需求。

=== 气候与生态紧急状态

农业人类定居点出现在约 11,700 年前最后一次冰川期之后，并因可预测的环境条件而发展（Wiedmann et al., 2020）。所谓“全新世”（或“现在”）时期稳定的气候和丰富的生物多样性，使世界各地的城市定居点得以增加。随着时间推移，关于健康与疾病的观念以及照护与疗愈实践，开始假定相对不变的气候和生态循环，并最终把个体人体视为健康与疾病的所在，而忽视健康的社会与环境决定因素的作用。过去几十年间，人们日益清楚地看到，一个工业化、技术复杂的全球社会通过过度榨取自然资源服务于少数人的利益（Weinzettel et al., 2013; Wiedmann et al., 2020）。经济发展脱离自然系统，远未能把技术和财政资源公平分配给全人类，反而损害了水、空气和食物等人类生存所必需的资源。自 1980 年以来，全球温室气体排放翻了一番，人类活动已使地球上超过一半的野生鸟类、哺乳动物、鱼类、无脊椎动物和昆虫消失（Grooten and Almond, 2018）。即便在工业生产因新冠疫情而放缓的时期，全球材料和能源消费仍急剧增加（Dhara and Singh, 2021）。为农业而砍伐、疏浚和填埋土地，向土壤施加载量化肥，作为工业实践的一部分重新利用空气、水和土地，以及杀死生物多样性的生物，已经推动了非传染性疾病、传染病和媒介传播疾病以及营养不良的指数级增长（Donohoe, 2003）。同样具有破坏性的是伤害、创伤和流离失所的心理影响——它们出现在极端天气事件、与气候相关的迁移以及争夺水、土地或石油等自然资源的冲突之后。

日益增多的科学证据——“行星边界框架”（Rockström et al., 2009）——识别并量化了人类活动对维持人类生命所必需的地球系统过程的影响。行星边界是地球系统在不进入对人类不安全的新状态情况下可被扰动的限度。保持在九个地球系统边界之内，为人类社会提供了运转的“安全空间”。

九个行星边界是：（1）气候变化，（2）海洋酸化，（3）平流层臭氧耗损，（4）氮磷循环，（5）全球淡水，（6）土地系统变化，（7）生物多样性丧失，（8）大气气溶胶负荷，（9）化学污染。令人警觉的是，其中四个边界已被突破：土地利用变化（森林、草地、湿地和其他生态系统转为农业）、生物多样性丧失（物种数量和多样性崩塌）、氮污染（来自化肥和工业废物）以及气候变化（人类活动产生的温室气体导致地球变暖）。尤其在气候变化方面，风暴、洪水、干旱和火灾等极端天气事件导致食物和水短缺以及食品价格上涨，为营养不良、无家可归以及教育、就业和卫生服务中断创造条件（Romanello et al., 2021）。极端天气事件可造成心理健康挑战，如创伤后应激障碍（PTSD）。在受卡特里娜飓风影响的地区，六分之一的人符合 PTSD 诊断标准（Lowe et al., 2013）；在受极端丛林大火影响的社区中，15.6% 的人在经历数年之后仍有 PTSD 症状（Bryant et al., 2014）。极端高温与暴力之间也有关联（Cane et al., 2014），甚至极端高温与抗生素耐药性也有关联（MacFadden et al., 2018）。

燃烧化石燃料还会增加颗粒物空气污染和地面臭氧（烟雾的关键成分），这与肺功能下降、因哮喘住院和急诊就诊增加相关，也与早亡、低出生体重或早产（Health Effects Institute, 2020）、糖尿病、痴呆和精神疾病（Padhy et al., 2015）的风险增加相关。燃煤还产生汞——一种强效神经毒素，可影响发育中胎儿的认知能力和运动功能（Wiedmann et al., 2020）。在全球范围内，登革热和疟疾等对气候敏感的感染正在上升，因为蚊虫等媒介传播到其原始栖息地之外（Thu et al., 1998）。最后，随着气候难民人数增加，大规模迁移将影响社会和人口结构以及卫生服务（Abubakar et al., 2018）。随着新联系和反馈回路被发现，这份突破气候边界的健康影响清单仍在不断增长。

=== 殖民主义、工业化与全球化

谁可以消费什么、消费多少、持续多久、代价是什么？这些是历史问题，是全球和社会等级的问题，也是决定什么才算公平的权力问题。对自然资源的过度消费，以及对财政利润的强调（不论需求或后果），因不公平的历史和技术创新推动而成为可能。16 世纪对美洲的殖民催生了种植园经济和全球贸易，其推动力来自对非洲人的奴役以及美洲殖民地农业的同质化（Tsing, 2015; Moore, 2017）。18 世纪工业革命剧烈改变了资源榨取和消费循环（McGregor et al., 2016），而亚洲的殖民为殖民者的工厂提供了新材料和劳动力。为某些人优于他人、人类优于动物辩护的信仰，为剥削地球自然系统提供正当性，并为超越限度的经济增长铺路（Lewis and Maslin, 2018）。换言之，虽然环境变化在 1850 年后加速，1945 年后更甚，但这一变化是由四个世纪前确立的权力、利润和生产模式所促成（Moore, 2017）。

全球生态危机的根源在于生态与社会不公，并使这种不公持续存在。它不成比例地影响社会中最脆弱群体（Thomas et al., 2019），因此与人权和公平斗争密不可分。如今人们理解，若不解决产生气候与生态紧急状态的潜在经济体系，就无法解决这些紧急状态（Bullard, 2001）。地质学家断言，地质记录本身已有证据显示人类活动，从核爆炸的放射性同位素到如今覆盖地球大部分地区的塑料和混凝土层，以及人类聚居地附近掩埋的大量家鸡骨头（Bennett et al., 2018）。他们提议用新术语称呼这一时代：“人类世”（Anthropocene），源自希腊词“anthropo”（人类）和“cene”（新）（Crutzen and Stoermer, 2000）。尽管“人类世”一词有助于识别发生了什么，却没有解释如何发生：换言之，这一变化并非源于某个物种的行为，而是源于一个榨取和发展的收益与危害未均衡分配的系统。在这种观点中，“资本世”（Capitalocene）比“人类世”更恰当（Moore, 2017）。

从社会科学视角看，这种对社会和经济系统作用及其生态影响的理解，与批判公共卫生视角中的“社会苦难”理论相联系。社会苦难聚焦于例如战争、贫困、不平等和疾病的人类后果如何常常是人的问题与苦难的整体集合的结果，并源于政治、经济和制度权力强加给人的东西（以及受这些权力形式影响的人对社会问题的回应）（Kleinman et al., 1997）。Renault（2010）认为，社会苦难理论对任何权力和社会不公分析都不可或缺，并挑战传统上为划分个体和社会现象而建立的学科边界。把健康与社会问题结合起来打破了它们之间的边界，并凸显健康与社会因素的相互关联。例如，“结构性暴力”是一种由种族主义、父权制和贫困等社会和制度结构造成、限制人类能动性与经验的社会苦难。读者可参阅第 12 章更详细地关注结构性暴力。本章接下来聚焦联合国可持续发展目标；与批判公共卫生视角一样，它也关注减少健康不平等和社会包容。

=== 联合国可持续发展目标

联合国《可持续发展议程》（2015）被所有联合国会员国胜利通过，其蓝图旨在消除贫困和减少不平等，同时应对气候危机并恢复退化的海洋和森林。千年发展目标（2000—2015）的八项目标仅适用于低收入和中等收入国家，而可持续发展目标的 17 项目标适用于所有联合国会员国。这承认了虽然全球北方国家可能享有更高的人均国内生产总值（GDP），但它们也体现出严重的社会和经济不平等，许多公民无法在有尊严和机会的情况下满足基本需求。可持续发展目标借鉴了联合国布伦特兰委员会（1987）提出的可持续性定义，强调可持续发展在不损害后代满足自身需求能力的前提下满足当代需求。它们旨在平衡经济增长、社会包容和环境保护。

可持续发展目标在概念和实践层面受到批评。第一，17 项目标和 169 项具体目标的广度由本质上政治性的过程产生；换言之，它们由广泛的国家、私营部门和非营利利益相关者协商而成，这使其有时相互矛盾。例如，有人认为在一个正达到资源极限的星球上，经济增长目标永远无法带来环境可持续性（Hickel, 2019）。为解决这一点，一些人主张作为问题最大贡献者的高收入国家现在应聚焦环境保护政策，而低收入和中等收入国家短期内聚焦社会经济政策（Swain, 2018）。第二，可持续发展目标难以量化，因此也难以实施和监测。第三，它们不具约束力，每个国家负责制定和批准其国家或区域计划。第四，它们不适用于财政资源和投资。最后，可持续发展目标与大多数国家和国际政策一样，假定我们的人类经验会在一个不变的生态语境中展开。新冠大流行——突破行星边界影响的一个小小例子——暴露了可持续发展目标依赖经济增长的脆弱性。

经济学家凯特·罗沃斯（Kate Raworth, 2018）提出了另一个将行星边界与可持续发展目标有益结合起来的框架。该框架被称为“甜甜圈模型”，说明需要留在地球系统边界（“上限”）之内，同时满足人类共同体所有成员的基本需求（“下限”）。这不仅界定了人类在生态限度内的“安全”运行空间，也界定了确保基本社会保障的“公正”空间（见图 10.1）。目前很少有国家能够满足其居民的基本需求；没有一个国家在不超量消耗其自然资源份额的情况下做到这一点（Fanning et al., 2022）。

#figcetz([10.1], [在社会与行星边界内实现可持续发展的甜甜圈模型（据原图重绘，中文标注；原图采用 CC BY-SA 4.0 许可）。], fig101(), width: 92%)

=== 同一健康与行星健康

原住民早已认识到所有生物之间的相互联系，包括自然世界所有要素对福祉、健康和灵性的影响，因此充当环境的守护者（Romanelli et al., 2015）。最近，卫生专业人员开始把对疾病、照护、疗愈和健康的理解扩展到这些更广泛的社会生态健康决定因素。“同一个世界，同一个健康”概念于 2004 年创立，旨在同时应对人类、动物和生态系统的健康。它汇集兽医、医生和生态学家，共同思考生态、进化和环境科学在传染病与非传染性疾病中的作用（Destoumieux-Garzón et al., 2018）。

在此基础上，“行星健康”运动进一步把社会科学、政治、伦理和法律纳入理解人类社会与动物和生态系统互动的不同方式以及风险感知之中。行星健康敦促我们：（1）认识疾病的社会生态驱动因素；（2）保护生物多样性和文化多样性；（3）通过计算对生态系统完整性的威胁来改善问责与决策；（4）重新界定增长与繁荣，摆脱 GDP，转向使所有人都能获得更好生活质量的衡量方式；（5）发展研究、治理结构和过程，以应对环境对健康和生命的威胁（Whitmee et al., 2015）。它主张，把行星健康透镜应用于政策协商，可以整合健康、环境、人权和安全这些碎片化的议程（de Paula, 2021）。全球已涌现大量政策和基层倡议，在满足基本需求的同时保护和再生自然资源。下面的案例研究是一个有效例子，展示如何以系统性方式思考，以回应支撑行星健康、甜甜圈经济学和可持续发展目标的原则。

#casebox([案例研究：应对健康的环境、社会与经济决定因素], [
  联合国享有盛誉的“赤道倡议”奖于 2020 年授予“德干发展协会”（Deccan Development Society），以表彰其至少在四个方面推进可持续发展目标的工作：消除社区中的饥饿与贫困（SDG 2）、促进性别平等并以更公平方式重构种姓关系（SDG 5）、促进可持续性（SDG 12），以及通过其低强度—高食物品质的农业实现良好健康（SDG 3）。

  饥饿和营养不良曾在不同时期笼罩印度中南部特伦甘纳干旱的半沙漠景观。这一问题因“绿色革命”而加剧。绿色革命引入了新技术，包括谷物高产矮秆品种（HYVs），尤其是矮秆小麦和水稻，并与化肥、农药、受控供水（通常涉及灌溉）以及包括机械化在内的新型耕作方法相关。它还促成向更依赖灌溉的农业实践转变，使小米等传统主粮作物被小麦和水稻等更高利润的谷物取代。然而，长期来看，这些实践过度开采淡水，通过过度使用农药和化肥使土壤贫瘠，降低作物营养品质，并最终使农民陷入贫困。全球变暖带来的降雨模式不稳定和夏季酷热，进一步加剧水资源短缺并削弱作物产量（Shiva, 1991; Behal, 2020）。

  小米是雨养作物，不需要化学干预，能够抵御灼热温度，传统上与豆类共同种植以向土壤固定有机碳。它们含有大量铁、钙以及维生素 A 和 B，还含有穷人饮食中常缺乏的钾。20 世纪 80 年代，德干发展协会与一群来自最边缘化种姓的女性合作成立合作社，借助小米的力量终结该地区的饥饿与营养不良。如今约 2,700 名女性耕种自己的田地，拥有自己的种子库，养活自己和家人，并通过公平贸易式协议和市场自行定价，从而挑战包括谁算作“农民”在内的父权制农业观念。她们的工作创造了一百万个人工日就业，用覆盖物和有机肥料恢复田地活力，并生产出她们起步时三倍的食物。该模式作用于相互交织的生态、经济、社会因而也是健康的驱动因素，展示了一种公平且可持续的解决方案。被剥夺权利且社会边缘化的低种姓达利特女性创造了具有气候韧性的生物多样性农田，同时管理着自己的市场和媒体形象。这样做，她们挑战了若干权威体系——从种姓和性别等级到国家和市场。

  该案例研究说明，在地方生态系统的需求范围内应对健康社会决定因素（食物与收入），可以推进行星健康、甜甜圈经济学和可持续发展目标的原则。
])

=== 结论

本章聚焦气候与生态危机同殖民主义、工业化和全球化的关系。在 21 世纪，健康不能主要通过科学或医学透镜来看待。相反，鉴于环境与人类健康的密切联系以及生态与经济系统的直接关系，任何有效的全球公共卫生干预都涉及紧急纠正社会经济与生态不公。作者探讨了一些理论模型和视角，它们承认社会、经济与环境之间不可分割的联系。本章以一个案例研究收尾，通过在当地生态系统需求范围内应对健康社会决定因素（食物与收入），展示了印度次大陆缓解饥饿的一个例子。

=== 研究要点与反思练习

请结合本章讨论，开始反思以下问题：

#glistx((
  [你认为你所在国家的社会等级（如阶级、性别或种姓）在环境危机中发挥了作用吗？如果有，是哪一个？],
  [你如何协调改善穷人生活水平的需要与全球减少消费的紧迫要求？],
))

#reslist((
  [Duff, H., Faerron Guzmán, C., Almada, A., Golden, C. and Myers, S. (2020). “Planetary Health Case Studies: An Anthology of Solutions”. https://doi.org/10.5822/phanth9678],
  [Kothari, A. (2014). “Radical Ecological Democracy: A Path Forward for India and Beyond”. _Development_, 57 (1): 36–45. https://doi.org/10.1057/dev.2014.43],
), title: [拓展资源与阅读])

#reflist((
  [Abubakar, I., Aldridge, R. W., Devakumar, D., Orcutt, M., Burns, R., Barreto, M. L. et al. (2018). “The UCL–Lancet Commission on Migration and Health: The Health of a World on the Move”. _The Lancet_, 392 (10164): 2606–2654. https://doi.org/10.1016/S0140-6736(18)32114-7],
  [Behal, A. (2020). “The Green Revolution and a Dark Punjab”, _Down to Earth_, 16 July. Available at: https://www.downtoearth.org.in/blog/agriculture/the-green-revolution-and-a-dark-punjab-72318 (Accessed: 11 January 2022).],
  [Bennett, C. E., Thomas, R., Williams, M., Zalasiewicz, J., Edgeworth, M., Miller, H. et al. (2018). “The Broiler Chicken as a Signal of a Human Reconfigured Biosphere”. _Royal Society Open Science_, 5 (12): 180325. https://doi.org/10.1098/rsos.180325],
  [Brundtland, G. H. (1987). _Our Common Future: Report of the World Commission on Environment and Development_. Geneva, UN-Dokument A/42/427.],
  [Bryant, R., Waters, E., Gibbs, L., Gallagher, H. C., Pattison, P., Lusher, D. et al. (2014). “Psychological Outcomes Following the Victorian Black Saturday Bushfires”. _Australian and New Zealand Journal of Psychiatry_, 48: 634–643. https://doi.org/10.1177/0004867414534476],
  [Bullard, R. D. (2001). “Environmental Justice in the 21st Century: Race Still Matters”. _Phylon_, 49 (3/4): 151–171.],
  [Cane, M. A., Miguel, E., Burke, M., Hsiang, S. M., Lobell, D. B., Meng, K. C. et al. (2014). “Temperature and Violence”. _Nature Climate Change_, 4 (4): 234–235.],
  [Crutzen, P. J. and Stoermer, E. F. (2000). “The ‘Anthropocene’”. _IGBP Newsletter_, 41: 17–18.],
  [de Paula, N. (2021). “Planetary Health Diplomacy: A Call to Action”. _The Lancet Planetary Health_, 5 (1): e8–e9. https://doi.org/10.1016/S2542-5196(20)30300-4],
  [Destoumieux-Garzon, D., Mavingui, P., Boetsch, G., Boissier, J., Darriet, F., Duboz, P. et al. (2018). “The One Health Concept: 10 Years Old and a Long Road Ahead”. _Frontiers in Veterinary Science_, 5. https://doi.org/10.3389/fvets.2018.00014],
  [Dhara, C. and Singh, V. (2021). “The Elephant in the Room: Why Transformative Education Must Address the Problem of Endless Exponential Economic Growth”. In R. Iyengar and C. T. Kwauk (eds.) _Curriculum and Learning for Climate Action Toward an SDG 4.7 Roadmap for Systems Change_ (E-Book (PDF)), 120–143.],
  [Donohoe, M. (2003). “Causes and Health Consequences of Environmental Degradation and Social Injustice”. _Social Science and Medicine_, 56 (3): 573–587. https://doi.org/10.1016/S0277-9536(02)00055-2],
  [Fanning, A. L., O’Neill, D. W., Hickel, J. and Roux, N. (2022). “The Social Shortfall and Ecological Overshoot of Nations”. _Nat Sustain_, 5: 26–36. https://doi.org/10.1038/s41893-021-00799-z],
  [Grooten, M. and Almond, R. E. (2018). _Living Planet Report-2018: Aiming Higher_.],
  [Health Effects Institute. (2020). _State of Global Air 2020. Special Report_. Boston, MA: Health Effects Institute.],
  [Hickel, J. (2019). “The Contradiction of the Sustainable Development Goals: Growth versus Ecology on a Finite Planet”. _Sustainable Development_, 27 (5): 873–884. https://doi.org/10.1002/sd.1947],
  [Kleinman, A., Das, V. and Lock, M. M. (1997). _Social Suffering_. Berkeley: University of California Press.],
  [Lewis, S. L. and Maslin, M. A. (2018). _The Human Planet: How We Created the Anthropocene_. New Haven, London: Yale University Press.],
  [Lowe, S. R., Manove, E. E. and Rhodes, J. E. (2013). “Posttraumatic Stress and Posttraumatic Growth Among Low-Income Mothers Who Survived Hurricane Katrina”. _Journal of Consulting and Clinical Psychology_, 81 (5): 877–889. https://doi.org/10.1037/a0033252],
  [MacFadden, D. R., McGough, S. F., Fisman, D., Santillana, M. and Brownstein, J. S. (2018). “Antibiotic Resistance Increases with Local Temperature”. _Nature Climate Change_, 8 (6): 510–514. https://doi.org/10.1038/s41558-018-0161-6],
  [McGregor, H., Gergis, J., Abram, N. and Phipps, S. (2016). “The Industrial Revolution Kick-Started Global Warming Much Earlier than When We Realized”. _The Conversion Blogsite_.],
  [Moore, J. W. (2017). “The Capitalocene, Part I: On the Nature and Origins of Our Ecological Crisis”. _The Journal of Peasant Studies_, 44 (3): 594–630. https://doi.org/10.1080/03066150.2016.1235036],
  [Padhy, S. K., Sarkar, S., Panigrahi, M. and Paul, S. (2015). “Mental Health Effects of Climate Change”. _Indian Journal of Occupational and Environmental Medicine_, 19 (1): 3–7. https://doi.org/10.4103/0019-5278.156997],
  [Renault, E. (2010). “A Critical Theory of Social Suffering”. _Critical Horizons_, 11 (2): 221–241. https://doi.org/10.1558/crit.v11i2.221],
  [Raworth, K. (2018). _Doughnut Economics: Seven Ways to Think Like a 21st-Century Economist_. London: Random House Business Books.],
  [Rockström, J., Steffen, W., Noone, K., Persson, Å., Chapin, S., Lambin, E. et al. (2009). “Planetary Boundaries. Exploring the Safe Operating Space for Humanity”. _Ecology and Society_, 14 (2): 32 (online). URL: http://www.ecologyandsociety.org/vol14/iss2/art32/.],
  [Romanelli, C., Cooper, D., Campbell-Lendrum, D., Maiero, M., Karesh, W. B., Hunter, D. et al. (2015). _Connecting Global Priorities: Biodiversity and Human Health: A State of Knowledge Review_. WHO/CBD 344p. ISBN 978 92 4 150853 7.],
  [Romanello, M., McGushin, A., Di Napoli, C., Drummond, P., Hughes, N., Jamart, L. et al. (2021). “The 2021 Report of the Lancet Countdown on Health and Climate Change: Code Red for a Healthy Future”. _The Lancet_, 398 (10311): 1619–1662. https://doi.org/10.1016/S0140-6736(21)01787-6],
  [Shiva, V. (1991). _The Violence of the Green Revolution_. London: Zed Books.],
  [Swain, R. B. (2018). “A Critical Analysis of the Sustainable Development Goals”. In Filho W. L. (ed.) _Handbook of Sustainability Science and Research_. Cham: Springer, 341–357.],
  [Thomas, K., Hardy, R. D., Lazrus, H., Mendez, M., Orlove, B., Rivera-Collazo, I. et al. (2019). “Explaining Differential Vulnerability to Climate Change: A Social Science Review”. _Wiley Interdisciplinary Reviews: Climate Change_, 10 (2): e565. https://doi.org/10.1002/wcc.565],
  [Thu, H. M., Aye, K. M. and Thein, S. (1998). “The Effect of Temperature and Humidity on Dengue Virus Propagation in Aedes Aegypti Mosquitos”. _The Southeast Asian Journal of Tropical Medicine and Public Health_, 29 (2): 280–284.],
  [Tsing, A. (2015). _The Mushroom at the End of the World: On the Possibility of Life in Capitalist Ruins_. Princeton: Princeton University Press.],
  [United Nations General Assembly. (2015). “Transforming Our World: The 2030 Agenda for Sustainable Development”, 21 October, A/RES/70/1. Available at: https://www.refworld.org/docid/57b6e3e44.html (Accessed: 19 February 2022).],
  [Whitmee, S., Haines, A., Beyrer, C., Boltz, F., Capon, A. G., de Souza Dias, B. F. et al. (2015). “Safeguarding Human Health in the Anthropocene Epoch: Report of The Rockefeller Foundation-Lancet Commission on Planetary Health”. _The Lancet_, 386 (10007): 1973–2028. https://doi.org/10.1016/S0140-6736(15)60901-1.],
  [Wiedmann, T., Lenzen, M., Keyßer, L. T. and Steinberger, J. K. (2020). “Scientists’ Warning on Affluence”. _Nature Communications_, 11 (1): 1–10. https://doi.org/10.1038/s41467-020-16941-y],
  [Weinzettel, J., Hertwich, E. G., Peters, G. P., Steen-Olsen, K. and Galli, A. (2013). “Affluence Drives the Global Displacement of Land Use”. _Global Environmental Change_, 23 (2): 433–438. https://doi.org/10.1016/j.gloenvcha.2012.12.010],
))
