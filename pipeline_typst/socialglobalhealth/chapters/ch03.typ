#import "../template.typ": *

// 图 3.1 CeTZ 重绘：福祉界定的结构化框架（中文标注）
#let fig31() = canvas({
  import draw: *
  let ink = rgb("#163b45")
  let linec = rgb("#2b5a63")
  let soft = rgb("#f3f8f7")
  let edge = rgb("#8fb4b3")
  let fs = 7.4pt

  // 左侧：个体与结构条件清单
  draw.rect((0.25, 2.6), (2.75, 9.15), fill: white, stroke: 0.75pt + linec)
  let left-items = (
    "身份认同",
    "经济安全",
    "人身安全",
    "国家或地区的政治与地理完整",
    "自豪与自决",
    "公平、平等与社会正义",
  )
  let ys = (8.75, 8.1, 7.45, 6.65, 5.15, 4.2)
  for (i, t) in left-items.enumerate() {
    draw.content((0.42, ys.at(i)), block(width: 2.2 * 1cm, {
      set par(first-line-indent: 0pt, leading: 0.62em, justify: false)
      set text(size: fs, fill: ink)
      t
    }), anchor: "north-west")
  }

  // 右侧：个体身心社会精神维度
  draw.rect((12.35, 4.35), (14.75, 9.15), fill: white, stroke: 0.75pt + linec)
  let right-items = ("身体", "心理", "社会", "精神")
  let rys = (8.65, 7.75, 6.85, 5.95)
  for (i, t) in right-items.enumerate() {
    draw.content((12.55, rys.at(i)), text(size: fs, fill: ink)[#t], anchor: "north-west")
  }

  // 两个相交的大圆：社会与个体
  draw.circle((5.35, 6.65), radius: 2.35, stroke: 0.9pt + linec, fill: none)
  draw.circle((8.85, 6.65), radius: 2.35, stroke: 0.9pt + linec, fill: none)

  // 四个层级标签框：社会、社区、家庭、个体
  let tag(x, t) = {
    draw.rect((x - 0.72, 6.42), (x + 0.72, 6.98), fill: white, stroke: 0.7pt + linec, radius: 0.03)
    draw.content((x, 6.7), text(size: fs, fill: ink)[#t], anchor: "center")
  }
  tag(3.45, "社会")
  tag(5.65, "社区")
  tag(8.55, "家庭")
  tag(10.75, "个体")

  // 底部：共同资源与环境清单
  draw.rect((3.45, 0.55), (10.95, 2.95), fill: white, stroke: 0.75pt + linec)
  let bitems = (
    "住房",
    "家庭内外代际与人际关系",
    "获得经济与社会资源的途径",
    "生态与环境",
    "人身安全",
    "社会凝聚",
  )
  for (i, t) in bitems.enumerate() {
    let yy = 2.62 - i * 0.36
    draw.content((3.68, yy), text(size: fs - 0.3pt, fill: ink)[•], anchor: "center")
    draw.content((3.88, yy), block(width: 6.7 * 1cm, {
      set par(first-line-indent: 0pt, leading: 0.6em, justify: false)
      set text(size: fs - 0.3pt, fill: ink)
      t
    }), anchor: "west")
  }

  // 连接箭头
  // 左侧清单 → 社会
  draw.line((2.75, 6.7), (2.73, 6.7), stroke: 0.8pt + linec)
  draw.line((2.75, 8.2), (2.75, 6.7), stroke: 0.8pt + linec)
  draw.line((2.75, 6.7), (3.0, 6.7), stroke: 0.8pt + linec, mark: (end: "stealth"))
  // 右侧清单 → 个体
  draw.line((12.35, 8.0), (11.75, 8.0), stroke: 0.8pt + linec)
  draw.line((11.75, 8.0), (11.75, 6.7), stroke: 0.8pt + linec)
  draw.line((11.75, 6.7), (11.47, 6.7), stroke: 0.8pt + linec, mark: (end: "stealth"))
  // 底部清单 → 社区、家庭
  draw.line((5.65, 2.95), (5.65, 6.42), stroke: 0.8pt + linec, mark: (end: "stealth"))
  draw.line((8.55, 2.95), (8.55, 6.42), stroke: 0.8pt + linec, mark: (end: "stealth"))
  // 左侧清单与底部清单双向联系
  draw.line((2.75, 4.75), (3.45, 4.75), stroke: 0.8pt + linec)
  draw.line((3.45, 4.75), (3.45, 2.25), stroke: 0.8pt + linec)
  draw.line((3.45, 2.25), (3.45, 2.25), stroke: 0.8pt + linec)
  draw.line((3.45, 2.1), (3.45, 2.1), stroke: 0.8pt + linec)
  draw.line((2.75, 0.95), (3.45, 0.95), stroke: 0.8pt + linec, mark: (end: "stealth"))
  draw.line((3.45, 0.95), (3.45, 4.55), stroke: 0.8pt + linec, mark: (end: "stealth"))
  // 底部清单与右侧清单双向联系
  draw.line((10.95, 2.25), (12.35, 2.25), stroke: 0.8pt + linec, mark: (end: "stealth"))
  draw.line((12.35, 4.2), (10.95, 4.2), stroke: 0.8pt + linec, mark: (end: "stealth"))
  draw.line((12.35, 4.35), (12.35, 3.0), stroke: 0.8pt + linec)
  draw.line((12.35, 3.0), (12.35, 4.35), stroke: 0.8pt + linec)
})

#chaphead(3, [全球化与全球公共卫生], authors: ("文森特·拉普拉卡", "安奈斯·奈特"), en: "Globalisation and Global Public Health")

=== 引言

本章将探讨全球化概念及其对全球健康与福祉的影响，尤其是结合新冠疫情背景，同时讨论“去全球化”概念以及在这一层面构想健康与福祉的未来。本章将反对过度依赖结构理论与基础主义来定位关于全球化的讨论，主张开展丰富、细致且语境化的研究，以弥合理论与研究之间的鸿沟。这强调个体的意志、行动、能动性和立场，以建构关于健康、福祉和全球议题的更深入的语境化知识，并弥合实践、理论与研究之间的鸿沟。

=== 全球化与全球健康

过去 30 年间，涌现了大量关于全球化、健康与福祉的文献，尽管对于全球化的定义或其后果尚无共识。Tomlinson（1999）将其定义为现代生活特征——横跨政治、经济、文化、技术与医学——的相互联系与相互依赖网络迅速发展和日益深化。随着地理、社会与经济联系相互叠加，信息、人员、产品和知识更少受约束地跨越边界传播，现代生活被压缩和缩小，人与人、国与国之间的空间被最小化（Ritzer, 2003; Chirico, 2014）。例如，增强的技术与传播减少了人与人之间的地理距离。此外，国家间贸易增加使彼此在繁荣上更加相互依赖。人员流动增加意味着边界与“分隔”观念淡化，并认识到全球一地发生的事情与其余地区息息相关——新冠疫情凸显了这一点，本章稍后将予以讨论。

理论家们在全球化究竟始于何时及其原因上存在分歧，但较为一致的是，全球化与现代资本主义在 20 世纪的发展有关，尽管并非唯一相关（Giddens, 2002）。例如，自由市场、生产专业化、技术与消费主义的迅速扩散使全球经济体系同质化，并使自由市场及其全球后果（无论消极还是积极）合法化。这在生产者与消费者不受阻碍地跨越边界转移知识和产品时，围绕“新自由主义”意识形态与实践生成了全球文化。这引发了争论：这一过程是使全球文化同质化（有利于西方霸权，却在例如健康不平等方面损害其他地区），还是导致异质性？异质性是地方碎片化的结果，由社区和地方抵抗普世文化（尤其是西方殖民文化）并主张差异与独立而产生。这体现于“后殖民”视角，强调对通常来自西方的支配及由此产生的不平等的抵抗（Ashcroft et al., 2006）。

全球化在公共卫生与福祉研究中意义重大，尤其涉及医疗系统、健康不平等、社会正义与公平，以及发达国家与发展中国家之间的关系和全球福祉概念。例如，在健康、饮食和生活方式方面，有论点认为，西方消费品广告与营销所促发的认知变化，促进了所谓“生活方式”疾病（如肥胖和烟草相关疾病）在低收入和中等收入国家特定人群（类似西方人群）中的全球传播与同质化。这进而迫使低收入和中等收入国家采用类似的西方经济与医疗改革及干预方法，从而进一步强化同质性。在低收入和中等收入国家与高收入国家的关系方面，更大的人口流动性意味着高收入国家制定政策阻遏高水平移民和所谓“健康旅游”（异质化）。然而，卫生专业人员从低收入和中等收入国家迁出，虽有利于高收入国家人手不足的卫生系统，却可能以牺牲其他国家的服务能力为代价（同质化）。全球化还催生了全球福祉概念的发展（La Placa and Knight, 2014），而这一概念在全球公共卫生研究中常被忽视。

=== 全球福祉

“福祉”（wellbeing）一词在以社会和行为科学为导向的公共卫生中日益重要，这体现在世界卫生组织 1948 年章程将其与健康相联系：“健康是身体、心理和社会福祉的完全状态，而不仅仅是没有疾病或虚弱”（WHO, 2021）。此外，联合国 17 项可持续发展目标（UNSDGs）中的第三项目标专门涉及“良好健康与福祉”，确保健康生活并促进所有年龄段所有人的福祉（United Nations Department of Economic and Social Affairs, 2021）。然而，尽管福祉仍然与健康交织，它在社会科学中越来越被视为一个独立的建构，与例如晚期现代全球资本主义社会的发展与复杂性相关联，并牢固嵌入新兴的公共卫生话语之中（La Placa and Knight, 2014）。

作为一个术语，福祉并没有唯一权威、全球公认的定义；尽管从历史上看，它多从纯粹基于经济学（消费主义）、心理学（幸福与生活质量）以及生物医学科学的实证主义立场来认识，而非作为一个包罗万象的概念（La Placa and Knight, 2014; Moreno-Leguizamon, 2014）。事实上，自第二次世界大战以来，就业、收入、经济增长和国内生产总值（GDP）等物质性、可测量因素被认为本质上等同于福祉（La Placa and Knight, 2014）。然而，随着社会在个体生活方式选择、消费主义增长以及科技发展方面日益个体化，福祉已经超越了传统的还原论透镜，成为一个更加多维的概念。正如世界卫生组织（2021）所提出的，福祉存在于两个维度：主观与客观。它包含“个体对其生活的体验，以及将生活境况与社会规范和价值观所作的比较”（WHO Regional Office for Europe, 2012: 1）。

McNaught（2011）的福祉定义框架反映了这一更宽广的观点，因为它包含个体生活现实的复杂细节——无论个体身处全球何处——并提供了一种更全面的路径。他的结构化框架确定了福祉的四个领域：个体、家庭、社区与社会，其中包括从客观与主观视角看待的一系列复杂子类别，涉及过程与关系（McNaught, 2011）。作为一个包容而整体的模型，它还超越了个体与个人对福祉负责的微观概念，转向对福祉的宏观理解：福祉取决于社会、经济、地理和环境维度，因为这些维度为社会福祉提供了根本资源与条件。然而，重要的是要记住，正如 McNaught（2011）所确认的，个体并非仅基于外部因素的被动福祉接受者，他们独特的行动与选择也具有影响。各领域及其因素的相互关系在图 3.1 的框架中予以说明。

在考察福祉与全球公共卫生时，应从传统公共卫生、积极心理学和生活质量透镜之外来理解福祉的多维性质。尽管没有明确提及全球化，McNaught（2011）的领域目前提供了最具适应性的框架，它力图消除政策制定、研究与公共卫生干预中的“孤岛式”和碎片化路径，以在地方、国家和全球层面同时改善健康与福祉（全球层面需要更详细的知识与研究）。事实上，作者们此前曾提出，McNaught（2011）的多层次框架有助于“增强理论框架，并指导健康与福祉干预的设计与开发……［并］为福祉政策制定提供哲学基础”（La Placa et al., 2013: 116）。

不可否认，在 21 世纪，促进全人口全生命历程福祉的理念应当指导并嵌入长期全球政策发展与公共卫生实践。这是为了确保决策的影响不仅结合各自的文化与社会来考虑，也结合个体、其家庭和社区来考虑，并且一旦发现决策有害便可加以调整。其目标在于广泛促进反思性与自我实现，确保全球社会正义，而不是寻求一种功利主义路径——后者可能否认边缘化以及个体、家庭、社区和社会福祉所面临的潜在负面影响，从而加剧不平等。

#figcetz([3.1], [界定福祉的结构化框架。图 3.1 转载自 Knight 与 McNaught（编）（2011）_Understanding Wellbeing: An Introduction for Students and Practitioners of Health and Social Care_，经 Lantern Publishing 许可使用。], fig31(), width: 94%)

=== 新冠疫情与健康福祉

最近，始于 2019 年的全球新冠疫情持续蔓延，以及对其解决方案的寻求，主导了围绕全球化、全球健康和福祉的争论。现代交通系统与人口流动的迅速性凸显了感染如何在数小时内跨越全球（正如 2002—2003 年 SARS 疫情以及新冠疫情所展示的）。Cash 与 Patel（2020）认为，全球对新冠疫情的应对往往偏向高收入国家，并植根于西方的普世医学话语。例如，低收入国家被鼓励像高收入国家一样实施封锁，但他们质疑，考虑到这些国家人口结构更年轻、养老院中老年人数量更少，这是否是恰当的应对（Cash and Patel, 2020）。结果，与非疫情情景相比，这可能增加了非新冠疾病的死亡人数，并加重了低收入人群的负担。例如，居住在拥挤城市贫民窟中的较贫困人群面临严格封锁，尽管保持社交和身体距离对他们来说要困难得多。这给依靠非正规经济谋生的人带来了更大困难。相反，需要制定聚焦于各国独特人口结构、不同社会条件与文化、脆弱生计以及受限条件与资源（尤其是卫生资源）的政策。因此，这场大流行不仅揭示了健康不平等问题，也揭示了国际社会未能确保“全球南方”像西方一样获得充足资源与保护。

全球大流行促使理论家们讨论如下问题：全球化及其趋向强化依赖与关系的引力是否必要，或者是否已经超过其益处。例如，大流行导致国际贸易、外国直接投资（FDI）、健康与非健康产品消费以及国际旅行等国际流动显著下降。供应链政策，尤其是医疗和健康相关供应链政策，已成为全球健康争论的前沿，并可能重塑贸易与 FDI 流向。药品与药物的生产、协调和运输，乃至医护人员救生个人防护装备（PPE）的供应，都已成为微妙的健康、福祉与安全问题。各国政府和医疗系统感到易受医疗及健康相关产品意外短缺的影响，这导致了保护主义倾向。当生产过度集中于全球特定地区，且生产许多基本药物的能力已被放弃，而大多数全球活性药物成分（API）都来自全球采购时，情况尤其如此。

当卫生紧急事件需要更多元化、国家控制和自给自足时，依赖企业和其他国家生产与供应产品是否充足，也成为问题。这一点连同许多其他因素，引发了围绕“去全球化”的争论：例如，医疗与经济系统变得不那么相互联系和一体化，而更加区域化。因此，各国不仅要对药品与药物的生产和供应承担更多控制，也要对卫生紧急事件的应对及其社会和经济影响承担更多控制。唐纳德·特朗普的“美国优先”和乔·拜登的“购买美国货”不仅似乎源自不同的政治视角，而且代表了类似的去全球化趋势，或者作者更愿意称之为“通过均衡实现的全球化”。2022 年初俄罗斯入侵乌克兰后，去全球化概念更加强烈地浮现。这在西方及其盟友中引发了争论，涉及显著摆脱对俄罗斯石油和天然气供应的依赖，转而使用国内供应（Peston, 2022）。对能源安全的强化重视将加速这一进程，并可能增加化石燃料的使用，从而对全球健康和气候变化产生重大影响。它还可能意味着经济重构：制造业和粮食生产将在离本土更近的地方进行，甚至直接在国内进行。2022 年 2 月美国众议院通过一项旨在增强美国对华竞争力、提升美国半导体制造能力的数十亿美元法案，是去全球化的另一个例子。

因此，同质性概念被“竞争”“有管理的重构”和“再地方化”等概念取代，具体取决于语境以及对一个国家/区域集团利益的认知。在全球社会往往未能对全球大流行作出有效应对时，这一点或许已经显而易见，体现为退回到潜在的疫苗民族主义和保护主义，以及国家应对（例如封锁和疫苗接种进程）中的意识形态竞争。“通过均衡实现的全球化”强调全球进程的偶然性、行动者主导性和语境性。它并不假定单维度轨迹，也不假定资本主义必然发展并超出卫生专业人员、政策制定者、行动者、患者乃至理论家的控制。

=== 全球化、理论与公共卫生及福祉研究

全球化讨论与运用在全球公共卫生和福祉研究及政策中日益重要。然而，定义、原因与解决方案也日益复杂，因为讨论常常被框定在结构理论框架之内。批判公共卫生、马克思主义、女性主义、功能主义乃至后现代主义往往构成主导框架，阐述不同的结构主义路径，例如全球化在增加/减少健康不平等方面的作用、它与资本主义的独特性，以及它对大流行应对的影响（当然，后现代主义者会带着一丝怀疑来实现这一点）。这些理论往往很少关注福祉，而是强调身体健康与疾病。

全球化也常常通过结构、系统以及它如何与其他更广泛的主导结构/系统相互作用的透镜来探讨。例如，批判理论家常常与马克思主义者结合，试图框定并阐明健康不平等如何由广泛的全球化和资本主义造成，但又在与种族主义、异性恋主义和社会排斥等更广泛系统的互动中叠加，作为主导叙事（Bhattacharyya, 2018; Chitty, 2020; Sell and Williams, 2020; Harvey, 2021）。然而，尽管这些问题非常重要且不可或缺，但如果人们认为全球公共卫生关注全球公平与正义，那么正如 Stones（1996）所断言的，仍然存在如何在理论与证明其现实性所需的复杂证据之间架起桥梁的问题。还存在“基础主义”问题，即人们把抽象系统理论本身当作现实，却很少有经验数据支持。作者们认为，关于全球化的讨论常常在理论化时对基础主义抱有不止一点偏见。

全球化、资本主义和边缘化形式可能相互交织。然而，鉴于其中的复杂性，研究者不可能一劳永逸地从经验上确认，无论历史上何种形态或定义的全球资本主义，是主要原因，还是与其他压迫制度/系统相联系，抑或与所有健康和经济不平等相联系。从经验上充分解释结构系统如何跨时间和空间相互联结，也是一个雷区。鉴于其对确保卫生政策中的公平、透明和公正具有影响，任何此类尝试都不应被轻视。然而，这样的工作将需要研究由数以百万计个体在可能跨越数百年时空和各大洲所进行的数百万次市场交易。它将需要研究买方与卖方之间的互动、动机、原因、意见和态度（无论消极还是积极）（买方是否明确对卖方的某个方面抱有偏见，卖方是否将该互动体验为某种边缘化/压迫或种族主义，为什么，以及在何种意义上？），反之亦然，正如当代经济学中现代建筑开发商与房产买家之间的关系。显然，无论本体论假设如何，这在经验层面都是不可能的。也许创新技术与知识、掌握这些技术所需更高资质以及拥有这些资质所带来的更高回报，在某些语境中能更有效地解释健康与经济不平等。然而，此类分析并未考虑这一点。

中国从共产主义向资本主义的转型，是通过一系列发现过程以及个体、意识形态、历史解释和文化方面之间的互动实现的，并非全部来自西方视角（Coase and Wang, 2012）。试图一劳永逸地从经验上发现中国国家资本主义（它并非西方资本主义的镜像）与西方种族主义和殖民主义观念之间不可改变的联系，必然在某种程度上需要从经验上询问并验证：在全世界第二大经济体中，中国商人、企业家和消费者是否经历以及多大程度上经历了这场转型的种族主义、殖民性或反华性（可能是，也可能不是，或程度不同）。这可能需要覆盖过去 40 年不同地区（包括香港）的经济发展，并涵盖在当前模式内外运作的各类行动者、消费者和主体。显然，无论是在经验上还是理论上，要一劳永逸地确认这一点都极具挑战性。未能获得经验证据导致了一些概念的发展，例如围绕“后殖民”研究（Ashcroft et al., 2006; Bakshi et al., 2016）。然而，这并不是一个充分的理论框架，而更像是一种对知识解释的一刀切视角（常包含内部矛盾与争论，以及关于谁拥有和不拥有自由与能动性的片面意见）。例如，认为非西方的女同性恋者、男同性恋者、双性恋者或跨性别者被动地（有意或无意地）接受西方性取向与性实践话语，并因此需要被“去殖民化”的观念，最终可能产生某种形式的殖民主义。它在理论上和经验上都忽视了西方与非西方观念的丰富互动，以及国家内部特定群体与机构为保留或修订继承自帝国或当前/以往原住民历史、时空与具体语境的法律与实践所具有的民族和文化政治利益。它也没有充分处理非西方话语和文化实践可以独立于经济系统而使他人边缘化或受压迫的问题。

相反，我们认为系统理论化（从所有立场出发）仍有持久的位置，但其本体论现实应植根于对全球化更复杂的经验分析之中，例如在地方、语境和关系层面分析经济、健康与福祉。例如，这可能采取研究印度农村地区健康、福祉与宗教信仰之间关系的形式；或研究阿拉巴马州区域城镇之间当地全科医生在诊治患者和往返医院过程中所建构的复杂知识与关系网络；也可能聚焦于年轻人如何感知和使用社交媒体，以及当他们穿越网站、社会群体和国家之间的社交媒体回路时，社交媒体对心理健康与福祉的影响，还有事件跨越地点与时间的毗连性。

我们鼓励定性、诠释学以及韦伯式社会行动取向的方法论，也鼓励更传统的定量方法，旨在发现结构现实。例如，与撒哈拉以南非洲女性开展丰富而细致的定性访谈和/或人类学研究，探讨例如避孕药具认知与使用的社会建构、女性生殖器割礼（FGM）以及性与生殖健康福祉，可能揭示当地或以其他方式存在的针对女性的父权态度及其起源。它还可能阐明她们如何创造性地组织资源，在全女性空间中实现自我赋权，使其他研究者能够与类似研究进行比较，并从女性视角出发、植根于女性主义框架来建构全球视角。类似地，如果对越南服装/工厂女工开展语境化研究，了解她们为跨国公司工作的经历，就可以形成一系列视角，探讨她们是否以及如何从当前经济语境中受益，以及对健康与福祉的影响。焦点可能在于潜在的抵抗形式、对贯穿生命历程的工作的认知、为工人权利而进行的组织，以及将观念与经历中的任何变化传递给子女的策略。这继续建构批判性描绘，展示特定结构条件下的社会行动如何激发进一步行动的资源、语境和后果（Bauman, 1992; Stones, 1996），类似于围绕结构化理论与诠释学（如上一章所述）展开的研究策略，但并非仅限于此。

我们相信，这在理论、证据与行动之间架起了桥梁，同时也提炼并说明了当前全球公共卫生框架，并提供多层次视角以赋权于人，确保通过全球视角发出声音。鉴于福祉作为区别于其他健康定义与研究的概念复杂地浮现，这一点尤为重要。焦点在于从个体视角出发的能动性、意识与赋权，以及系统取向的解释、潜在联系、经验确认和它们之间的毗连性。例如，我们相信，这是对 Kumar（2020）那种有趣但未必可信的讨论的一种替代；后者认为全球服装工人的能动性与行动由“买方垄断”资本主义中买方与供应商链条的结构系统所决定。

=== 结论

本章概述了公共卫生与福祉中全球化的关键定义，并将其应用于全球公共卫生与社会科学中的议题。本章反对过度依赖结构理论来定位关于全球化的讨论，主张开展丰富、细致、语境化的研究，以弥合理论与研究之间的鸿沟；并强调个体、社区和毗连现实，以建构知识。

=== 研究要点与反思练习

请结合本章讨论，开始反思以下问题：

#glist(
  [你如何理解“全球化”一词，哪些因素可以解释其成因？],
  [你将如何定义全球福祉？],
  [你是否同意作者关于通过基础主义解释全球化的观点？如果不同意，为什么？],
)

#reslist((
  [McNaught, A. (2011). “Defining Wellbeing.” In A. Knight and A. McNaught (eds.) _Understanding Wellbeing: An Introduction for Students and Practitioners of Health and Social Care_. Banbury: Lantern Publishing, 7–22.],
), title: [拓展资源与阅读])

#reflist((
  [Ashcroft, B., Griffiths, G. and Tiffin, H. (2006). _The Post-Colonial Studies Reader_, 2nd edn. Abingdon: Routledge.],
  [Bakshi, S., Jivraj, S. and Posocco, S. (2016). _Decolonizing Sexualities: Transnational Perspectives, Critical Interventions_. Oxford: Counterpress.],
  [Bauman, Z. (1992). _Imitations of Postmodernity_. London: Routledge.],
  [Bhattacharyya, G. (2018). _Rethinking Racial Capitalism: Questions of Reproduction and Survival_. London: Rowman and Littlefield International.],
  [Cash, R. and Patel, V. (2020). “Has COVID-19 Subverted Global Health?” _The Lancet_, 395 (10238): 1669–1738. https://doi.org/10.1016/S0140-6736(20)31089-8],
  [Chirico, J. (2014). _Globalization: Prospects and Problems_. London: Sage.],
  [Chitty, C. (2020). _Sexual Hegemony: Statecraft, Sodomy, and Capital in the Rise of the World System_. London: Duke University Press.],
  [Coase, R. and Wang, N. (2012). _How China Became Capitalist_. Basingstoke: Palgrave MacMillan.],
  [Giddens, A. (2002). “The Globalization of Modernity”. In D. Held and A. McGrew (eds.) _The Global Transformations Reader: An Introduction to the Globalization Debate_. Cambridge: Polity, 60–66.],
  [Harvey, M. (2021). “The Political Economy of Health: Revisiting Its Marxian Origins to Address 21st-Century Health Inequalities”. _American Journal of Public Health_, 111 (2): 293–300. https://doi.org/10.2105/AJPH.2020.305996],
  [Kumar, A. (2020). _Monopsony Capitalism: Power and Production in the Twilight of the Sweatshop Age_. Cambridge: Cambridge University Press.],
  [La Placa, V., McNaught, A. and Knight, A. (2013). “Discourse on Wellbeing in Research and Practice”. _International Journal of Wellbeing_, 3 (1): 116–125. https://doi.org/10.5502/ijw.v3i1.7],
  [La Placa, V. and Knight, A. (2014). “Wellbeing: A New Policy Phenomenon?” In A. Knight, V. La Placa and A. McNaught (eds.) _Wellbeing: Policy and Practice_. Banbury: Lantern Publishing, 17–27.],
  [McNaught, A. (2011). “Defining Wellbeing”. In A. Knight and A. McNaught (eds.) _Understanding Wellbeing: An Introduction for Students and Practitioners of Health and Social Care_. Banbury: Lantern Publishing, 7–22.],
  [Moreno-Leguizamon, C. (2014). “Wellbeing in Economics, Psychology, and Health Sciences: A Contested Category”. In A. Knight, V. La Placa and A. McNaught (eds.) _Wellbeing: Policy and Practice_. Banbury: Lantern Publishing, 7–16.],
  [Peston, R. (2022). “The Invasion of Ukraine and the Death of Globalization, 3 March 2022”. Available at: https://www.spectator.co.uk/article/the-invasion-of-ukraineand-the-death-of-globalisation (Accessed: 8 March 2022).],
  [Ritzer, G. (2003). “Rethinking Globalization: Glocalization/Grobalization and Something/Nothing”. _Sociological Theory_, 21 (3): 193–209. https://doi.org/10.1111/1467-9558.00185],
  [Sell, S. K. and Williams, O. D. (2020). “Health under Capitalism: A Global Political Economy of Structural Pathogenesis”. _Review of International Political Economy_, 27 (1): 1–25. https://doi.org/10.1080/09692290.2019.1659842],
  [Stones, R. (1996). _Sociological Reasoning: Towards a Past-Modern Sociology_. Basingstoke: MacMillan Press.],
  [Tomlinson, J. (1999). _Globalization and Culture_. Chicago, IL: University of Chicago Press.],
  [United Nations Department of Economic and Social Affairs. (2021). “Sustainable Development: The 17 Goals”. Available at: https://sdgs.un.org/goals (Accessed: 2 August 2021).],
  [World Health Organization. Regional Office for Europe. (2012). “Measurement of and Target Setting for Well-Being: An Initiative by the WHO Regional Office for Europe. Second Meeting of the Expert Group Paris, France, 25–26 June 2012”. Available at: https://www.euro.who.int/__data/assets/pdf_file/0009/181449/e96732.pdf (Accessed: 2 April 2021).],
  [World Health Organization. (2021). “WHO Remains Firmly Committed to the Principles Set Out in the Preamble to the Constitution”. Available at: https://www.who.int/about/who-we-are/constitution (Accessed: 18 April 2021).],
))
