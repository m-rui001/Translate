#import "../template.typ": *
// ===================== 第 11 章 =====================

#import "@preview/cetz:0.3.4": canvas, draw

#h1([第 11 章　政策理论如何帮助应对预防性公共卫生与“将健康融入所有政策”中的期望落差？])

#align(center)[
  #set par(first-line-indent: 0pt)
  #text(size: 11pt, fill: luma(55))[保罗·凯尔尼（Paul Cairney）、艾米莉·圣丹尼（Emily St. Denny）、希瑟·米切尔（Heather Mitchell）]
]

#h2([1　引言：在公共卫生中寻找政治学])

本书探讨如何结合公共卫生与政治学的洞见。在第 2 章中，Fafard 等人（2022）提出了政治学在这一合作中不同角色的关键区分：工具性地帮助公共卫生倡导者改进其政治策略（为公共卫生而做的研究），或经验性地解释公共卫生政策进展的缺乏（关于公共卫生的研究）。我们的集体抱负或许是鼓励第三种更具协作性与整合性的角色（与公共卫生伴行的政治学），同时承认目前很少有公共卫生政策制定研究实现这一目标。

在此背景下，本章不仅探讨缺乏公共卫生与政治学整合的后果，也探讨合作的可能性。为此，它聚焦于一般预防性公共卫生政策，尤其是全球公共卫生战略“将健康融入所有政策”（HiAP）。第一，我们描述公共卫生政策变革进路的范例，它们并未大量借鉴政治学。此类研究识别关于健康社会决定因素的大量科学证据，并寻求与政策问题规模相称的公共政策变革。一个关键主题是需要追求某种版本的“基于证据的政策制定”（EBPM），其中公共卫生倡导者识别并力求弥合证据—政策差距（Cairney, 2016）。另一个是对健康公平政策背后高度战略承诺与“政治意愿”的需要。

第二，我们描述并解释公共卫生期望与公共政策之间的落差。政府往往使用正确的语言来表明对预防进路与公共卫生政策的真诚承诺，但政策与结果之间仍存在重大落差。公共政策理论有助于解释这一落差，其参考预防性政策举措的模糊性，并被政策制定复杂性加剧——在其中没有任何行动者或组织拥有强大的协调能力。政治学论述把重大或轻微政策变革与个体及政府的两个关键限度联系起来：有限理性在限制对政策问题的关注与理解方面的作用；以及政策制定者知之甚少、掌控更少的复杂政策制定环境（Cairney, 2020; Cairney et al., 2019）。这两个因素都解释了政策变革始终存在的限度。它们适用于政策制定者，无论其真诚或承诺如何。对政策制定者“政治意愿”的模糊关注，转移了我们对政策制定者资源相对于其政策制定环境之限度的关注。

第三，它把这些讨论与我们对 HiAP 研究的质性系统综述（Cairney et al., 2021）中出现的关键主题联系起来。我们聚焦于使用政策理论解释政策制定的一小部分 HiAP 文章。这一“最佳案例”分析凸显了与公共卫生伴行的政治学的一个持久障碍：倾向于工具性地使用理论来改进（a）作为 HiAP 手册一部分给倡导者的实用建议，或（b）服务于更好政策制定的 HiAP 项目逻辑。大多数政策理论并非为这一特定目的而设计。它们的实用经验来自于对各种政策制定语境中政治行动者能动性限度的批判性反思（Weible & Cairney, 2021）。因此，整合的公共卫生／政治学会促进对政策制定两难的审议，而不是仅仅识别需要克服的政治障碍。

#h2([2　公共卫生提供了关于政策变革的连贯叙事])

“公共卫生”是一个伞形术语，涵盖不同进路、职业背景与实践。尽管如此，仍可凸显已发表公共卫生研究中出现的少数要素，如对健康公平与应对“健康社会决定因素”的共同关注，加上对相同文本的共同引用，包括：

#blist(
  [世界卫生组织（WHO）（2019）推广的健康社会决定因素工作定义，描述“健康状况中不公平且可避免的差异”，这些差异“由金钱、权力与资源的分配”以及“人们出生、成长、生活、工作与老龄化的条件”所塑造。],
  [Whitehead 和 Dahlgren（2006, p. 4）的论证：一个国家内“不同社会经济群体之间健康的系统性差异”都是不公平且可避免的，因为“其存在没有生物学理由”，且“社会经济群体之间生活方式的系统性差异在很大程度上由结构性因素塑造”。],
  [Solar 和 Urwin（2010, p. 6）的论证：一个国家的社会经济与政治背景支撑着与阶级、性别和族裔相关的教育、职业与收入差异，这些差异影响人们的“生活与工作条件”、心理健康与行为，进而促成其健康。],
)

然后我们可以展示这些要素如何结合产生关于政策问题、如何理解它以及应对它所需过程的共同公共卫生叙事。为此，我们借鉴早先已发表和进行中的工作——支撑我们对烟草政策（Cairney et al., 2012）、预防政策（Cairney & St. Denny, 2020）与 HiAP（Cairney et al., 2021）研究的文献综述与文件分析——来识别公共卫生研究中的一组假设与期望。然后我们在两次研讨会（2019 年 6 月英格兰公共卫生局，n = 10；2019 年 6 月“为公共卫生融合科学与政治”研讨会，n = 12）中与公共卫生从业者及学者对话，对这一清单进行检验。

#h3([2.1　公共卫生提供关于政策与政策制定的一般叙事])

我们能够辨识出一种共同的公共卫生预防政策叙事，具有以下反复出现的要素（Cairney & St. Denny, 2020）。最重要的是聚焦于预防不良健康，而不是在它变得过于严重时加以治疗。例如，强调使用健康改善（或健康促进）策略预防非传染性疾病（NCDs，如心脏病、卒中、癌症与糖尿病）流行，以及使用健康保护措施预防传染病大流行。也有区分预防类型的倾向：

#blist(
  [*一级预防。*聚焦全人群，通过早期投资和／或改变社会或物质环境来阻止问题发生（通常是首选的预防形式）。],
  [*二级预防。*聚焦高风险群体，在非常早期识别问题以最小化伤害（往往是务实的政策进路）。],
  [*三级预防。*聚焦受影响群体，阻止问题恶化（最后手段的预防，可能难以与反应性卫生服务区分）。],
)

公共卫生对预防政策的叙述也力求通过聚焦健康社会决定因素与健康不平等来促进健康公平。人们持续努力推广旨在改善健康公平或全人群健康的“上游”措施，而非针对个体的“下游”措施。类似地，大量使用科学证据来识别问题性质与最有效解决方案。也有对产业导致公共卫生问题（“健康商业决定因素”）或削弱监管商业活动政治意愿之作用的坚定关注。

因此，人们有兴趣把公共卫生与预防构想为一种社会保护形式，其中存在干预的道德律令（与强调“生活方式”个体责任、反对“保姆国家”的论点形成鲜明对比）。在该语境中，“预防”概括了一个总体政策目标，而“预防性政策制定”是通向该目标的进路，包括聚焦协同政府，因为改善健康的责任远远超出卫生部门。

我们的研讨会探索了这一叙事的一些变异。第一，这一伞形下有许多进路，或多或少借鉴生物医学 vs 社会视角解释不良健康成因，并或多或少把论证与培育健康公平的高效方式之经济学构想（如通过 WHO“最佳投资”）联系起来。第二，虽然对证据有共同关注，但对什么算证据并不总有共同定义。一些人联系方法描述证据质量，作为“等级”的一部分，其中随机对照试验的系统综述常代表金标准，“系统建模”常发挥关键作用（尽管关于多种类型的“系统思维”参见 Cairney, 2021）。然而另一些人有力地挑战该等级，尤其当预防政策超出卫生领域时（Cairney, 2019a）。第三，关于“上游”与健康不公平终极原因的关系仍有一些模糊（参见 McMahon, 2021a, 2021b，并比较 Shankardass et al., 2011, p. 29; Brownson et al., 2010, p. 6）。第四，对把烟草控制作为其他具体议题（如饮酒、肥胖、盐）以及更一般预防议程之模型的支持程度不一（Studlar & Cairney, 2019）。最后，一些关键术语仍然定义不清。最重要的是，“政治意愿”一词对公共卫生叙述至关重要，但除非被操作化，否则仍是“空洞的政治修辞”（Post et al., 2010, p. 654）。它似乎描述两个不同因素：

#nlist(
  [*能动性。*足够数量强大的政策制定者，对政策问题有相同理解，承诺支持同一政策解决方案（2010, p. 671）。],
  [*语境。*政策制定语境影响其行动动机与能力，关键因素包括：现有政策与政策制定的“路径依赖”、该议题对政党选举机会的重要性（以及跨党行动的空间）、其个体主义 vs 集体主义哲学，以及政策问题的主导框定（Baum et al., 2020, p. 2）。],
)

因此，在第 3 章中，Greer（2022）凸显了“政治意愿”被有效操作化的潜力，如识别“谁的政治意愿重要以及为什么”，以及政治能动性与领导力被运用的语境。然而，Cairney 等人（2021）表明，几乎所有叙述都松散地使用“政治意愿”一词，描述关键政策制定者做正确之事的低动机或决心，而没有像 Baum 等人（2020）或 Greer（2022）所建议的那样把意志力与语境联系起来。

#h3([2.2　“将健康融入所有政策”（HiAP）更进一步])

我们对 HiAP 政策制定研究的综述（Cairney et al., 2021）发现对类似叙事更紧凑、更连贯的呈现：

#nlist(
  [政策制定者需要聚焦健康社会决定因素以促进健康公平（通过减少不公平的健康不平等）。],
  [重大政策措施——重新分配收入、改善公共服务、减少歧视、改善社会、经济与物质环境——并非卫生部门所能赐予。],
  [有效的政策制定回应需要政府所有部门之间合作，以及与政府之外的关键利益相关者和公民合作。],
  [长期成功需要高度且持久的政治意愿。],
)

这一文献还包含（我们所描述的）HiAP 手册（playbook），其中同样的建议频繁出现，包括：聚焦双赢解决方案以培育基于信任的跨部门行动；避免在追求健康公平中投射“健康帝国主义”感；识别政策领军人物与企业家（Baum et al., 2014）。相对而言，很少有文章批判性地介入这一 HiAP 故事（至少以 De Leeuw 与 Clavier [2011] 以及 De Leeuw 与 Peters [2014] 所追求的方式），也很少介入政治与政策研究以使其（达到 Carey & Friel, 2015; Carey et al., 2014; Greer & Lillvis, 2014 的层次）。相反，此类假设往往支撑对政府作用的高期望，并为评估政策的总体实质与方向提供风格化的参照框架。

#h2([3　政府采取类似论点，但承诺与结果之间总有落差])

许多政府采用类似方式讨论政策与政策制定。例如，国际上广泛承诺采纳特定项目如 HiAP（如 WHO, 2014 所追踪），同时许多国家也使用更广泛的预防语言来表明在政府各部门运用公共卫生观念。

为展示对预防的普遍关注，我们在此借鉴 Cairney 和 St Denny（2020）追踪英国与权力下放政府似乎在多大程度上拥抱了这种思维方式。许多历届英国政府都使用预防的一般语言来描述卫生以及“家庭政策”与司法等领域的政策议程。英国工党政府（1997 至 2010 年）更认真地使用这种语言，提到健康社会决定因素，并鼓励 Sure Start 等早期政策。从 2011 年起，苏格兰政府宣布全政府“决定性转向预防”（2020, pp. 116–118）。英格兰 NHS（2014, p. 3）的《前景展望》论证，“数百万儿童未来的健康、NHS 的可持续性以及英国的经济繁荣，现在都取决于预防与公共卫生的根本升级”。《预防胜于治疗》是卫生与社会照护部（2018）最近（相关）政策文件的标题。英国与苏格兰政府还把预防政策与政策制定联系起来，强调：协同且基于证据的政策制定、地方主义、服务使用者驱动的政策制定（“我们需要与你们一起制定政策，而不是对你们做政策”）、政府部门与公共部门之间的伙伴关系，以及对长期生活质量测量的支持（Cairney & St. Denny, 2020, pp. 10–12）。

然而，在每种情况下，这一描述与结果之间都存在异常大的落差。它超出了我们在任何政策中预期的通常“实施落差”：“政府有很大潜力追求相互矛盾的政策，完全牺牲其预防议程”，例如口头上支持预防，却把大部分资源投入反应性或急症服务（2020, p. 2）。Cairney 和 St Denny（2020）描述了从模糊承诺到有限进展的三个主要步骤：

#nlist(
  [政策制定者表达对预防政策的支持，然后才赋予其意义，除了“预防胜于治疗”这一模糊格言之外。通过为一个不清楚的问题选择一个模糊的解决方案，他们“直到在制定战略与详细目标时界定预防，才领会任务的规模”。然后，他们“发现证据基础有限，不能替代政治选择”，并意识到这些政治选择（如关于国家在个人与家庭生活中的角色）具有分裂性（2020, p. 221）。],
  [当他们开始对预防政策有足够理解以产生具体目标时，其高层注意力是短暂的。当他们把预防与更广泛议程联系时，它成为相对较低的优先事项，往往次于——或直接被——其他政策目标削弱。当他们“遇到长期预防目标与短期目标之间的重大权衡”时，他们偏爱后者，“把大部分资源投入反应性服务”（2020, p. 221）。],
  [政策制定者试图在他们理解有限、掌控更少的复杂政策制定环境中实施治理改革。在许多情况下，他们满足于成功的表象，基于其回应的受欢迎程度或狭隘的结果指标，而不解决他们声称正在解决的问题的“根源”：“政策制定者开始认为问题过于‘棘手’而无法解决。他们把预防当作快速修复，把责任和更少资金传给执行机构……他们专注于讲述成功故事，而不是实现成功”（2020, p. 221）。],
)

在某些情况下，政府坚持特定政策议程（如英国政府的“问题家庭”项目）或证据与治理进路（如苏格兰政府对改进方法的支持）（2020, p. 227; Cairney, 2017b, 2019c）。或者，它们设立专门机构促进预防性健康（Boswell et al., 2019）。在其他情况下，它们维持模糊承诺而不进一步推进。因此，即便对预防式政策与政策制定的高调而真诚承诺也可能毫无效果。或者，新进路背后政治意愿的投射可以替代更具实质性的行动。

#h2([4　政策理论把这一落差与有限理性及复杂性联系起来])

对这一结果最简单的解释只需极少政治学或政策理论输入：政策制定者不真诚地行动。他们故意选择模糊的政策解决方案。他们进行策略性模糊。预防与 EBPM 的语言帮助他们把问题去政治化并产生表面的跨党或公众支持。他们不打算兑现，或者不相信自己会贯彻到底。他们依据政策使他们多受欢迎或处理起来多容易（用 McConnell, 2010 的术语）来衡量成功，而不是长期健康结果。

我们反驳这一论证，主要因为不真诚的假设会分散对更重要解释的注意力，从而加剧政策问题（Cairney & St. Denny, 2020）。我们论证，即便政策制定者表现出高度真诚、能力、承诺、精力与意志，政策模糊性问题以及政策制定者知识有限、掌控更少的政策过程仍然会存在。

#h3([4.1　有限理性导致不确定性与模糊性])

政策制定者不具备收集并处理与其决策相关的所有信息、然后作出清晰、一致且排序良好的选择的认知与组织能力。相反，他们面对“有限理性”（Simon, 1976），其中他们对证据的拥有与把握、以及作出并实施一致政策选择的能力都是有限的。个体只能关注——并理解——少数问题。组织有更多能力，但依赖标准操作程序来帮助它们忽略大多数信息（Baumgartner et al., 2018; Cairney, 2020; Koski & Workman, 2018）。政策制定者优先考虑某些问题、某些将其定义为问题的方式以及关于它们的某些信息，而忽略其余。当我们生产更多信息的能力增加时，这些问题并未减少（Botterill & Hindmoor, 2012, p. 367; Cairney & Kwiatkowski, 2017）。

这种对有限理性的关注有助于识别政策不确定性（缺乏关于政策问题的信息）与模糊性（缺乏关于如何定义问题的共识）之间的重要区分（Zahariadis, 2007; 比较 Tuckett & Nicolic, 2017）。行动者生产更多信息以减少不确定性，但运用权力框定问题以减少模糊性（Cairney, 2019b）。他们（a）与某些行动者合作、与他人竞争，以（b）限制对理解公共卫生政策问题及可能解决方案之偏好方式的注意力，从而（c）为政策优先事项与政策工具选择提供信息。

模糊性至关重要，因为尽管对如何抽象地定义预防等政策议程可能存在明确共识，在实践中它变得虚幻。同时，我们发现公共卫生领域少数人有这样一种倾向：相信自己知道预防、社会决定因素与 HiAP 等术语的确切含义。然后，当事情进展不顺时，他们用新方式重新发明说法来概括同样的政策意图。如果政治目的是产生更广泛的理解与共识，这种回应会适得其反。解决模糊性是一个有争议的过程，涉及政策选择（如我们聚焦什么问题？）与政策制定权衡（如预防／反应性服务之间的资金平衡应是什么？）。这一过程是政治的而非技术的，产生模糊共识就像把罐子踢到路的前方。

#h3([4.2　复杂政策制定环境限制并促进行动])

政策理论识别出五个概念要素——图 1——来描述这一竞争发生的“环境”（Heikkila & Cairney, 2018; John, 2003; 比较复杂政策制定“系统”的要素——Cairney, 2012）：

#fig("1", [政策过程的关键要素（Cairney, 2017a）])[
  #canvas({
    import draw: *
    // 中心为“选择心理学”，外环五个要素圆
    let c = (0, 0)
    draw.circle(c, radius: 1.72, stroke: 5.5pt + rgb("#b8c6e2"), fill: none)
    draw.circle((0, 0), radius: 0.88, fill: rgb("#4a6fc0"), stroke: none)
    draw.content((0, 0), [
      #set par(first-line-indent: 0pt, leading: 0.65em, justify: false)
      #set text(size: 8.6pt, fill: white, weight: "bold", font: ("Noto Sans SC", "Times New Roman"))
      #align(center)[选择心理学]
    ], anchor: "center")
    let nodes = (
      ((-0.12, 1.72), "行动者"),
      ((1.42, 0.52), "制度"),
      ((0.86, -1.38), "网络"),
      ((-0.86, -1.38), "观念"),
      ((-1.42, 0.52), "语境与事件"),
    )
    for (pos, t) in nodes {
      draw.circle(pos, radius: 0.70, fill: rgb("#4a6fc0"), stroke: none)
      draw.content(pos, [
        #set par(first-line-indent: 0pt, leading: 0.65em, justify: false)
        #set text(size: 7.2pt, fill: white, weight: "bold", font: ("Noto Sans SC", "Times New Roman"))
        #align(center)[#t]
      ], anchor: "center")
    }
  })
]

#nlist(
  [*行动者。*大量个人与组织在众多层级与类型的政府中制定并影响政策。存在许多“中心”或政策制定“场所”（定义为权威选择的竞技场）（Cairney et al., 2019）。],
  [*制度。*行动者的激增促成了许多场所中无数的正式与非正式规则（制度）。一些规则是成文的且被广泛理解。另一些是隐含的，甚至可能不以口头传播（Ostrom, 2007）。在 EBPM 研究中，这一洞见对于试图在不同规则的不同场所推广同一证据的行动者至关重要（Cairney, 2016）。在协同政府研究中，它对以下观念构成挑战：不同行动者会在政府各部门以相似方式使用同一观念（如预防）。],
  [*网络。*每个场所都有其自身政策制定者与影响者之间的关系。对“政策共同体”的经典研究凸显一种逻辑：把政策责任委托给相对初级的公务员，他们与利益集团进行例行咨询，用信息与建议交换接触机会（Jordan & Cairney, 2013; Jordan & Maloney, 1997; Richardson & Jordan, 1979）。大多数政策在聚光灯之外、在中央政府较低层级、在具有自身逻辑的孤岛中被处理。或者，诸如地方主义等政策制定改革鼓励政策共同体完全转移到中央政府之外（Cairney & St. Denny, 2020）。],
  [*观念。*许多不同场所的存在，各有其规则与网络，促成了理解世界及其中关键政策问题的不同方式的持久性。公共卫生观念在一个场所可能被视作理所当然，在另一个场所却显得陌生或不可想象。],
  [*政策语境（或条件）与事件。*地理、人口、社会态度与经济活动等社会经济因素往往不受政策制定者控制，它们促成“危机”等非常规事件。选举等常规事件也能产生政策议程或结果的重大转变。],
)

这些因素促成了这样一种感觉：民选政策制定者或中央政府并不完全掌控政策制定。他们设定高层目标，但依赖许多其他行动者来理解和交付这些目标。政策研究内部关于中央政府能在多大程度上控制政策治理存在辩论（比较 Bevir, 2013 与 Sørensen & Torfing, 2009）。例如，对“多层级”“多中心”或“复杂治理”文献的一种解读是，民选政策制定者甚至不应当试图寻求控制（Cairney et al., 2019）。他们应当足够务实，把政策制定责任分散到政治系统中，给地方行动者灵活性以回应不断变化的情境，或者接受这种权力分散无论如何都会发生。民选政府仍可能试图投射中央控制的形象，但这是为了解决当被问责时展示治理能力的需求（尤其在威斯敏斯特体制中）。

即便在更同情中央控制观念的论述中，我们也发现一个故事：政策制定者必须优先考虑少数问题，而他们目标的交付取决于大量行动者的行为。他们可以通过识别最值得支持的目标人群并把资源导向某些问题而牺牲其他问题来设定政策议程。然而，仅聚焦这些选择忽略了他们控制少得多的更广泛政策制定语境。政府对实施特定政策的充满精力的关注有帮助，但代价是对其他政策的注意。

识别这一语境对任何对预防政策或 HiAP 等倡议的长期考量都至关重要。尽管人们容易得出结论说政策失败是因为政治家不真诚，但即便最真诚且坚定的政策制定者也会面对可能永远无法克服的重大障碍。政治热情并不是政策结果的良好预测指标。确实，政策制定者的斯多葛主义可能反映一种更实际的领悟：他们只能享有有限成功（Boswell & Corbett, 2015）。

#h2([5　这些因素有助于解释——但不能弥合——HiAP 实施落差])

这些讨论提供了一个透镜，用以观察我们对 HiAP 质性系统综述（Cairney et al., 2021）的关键发现与主题。该综述包括 113 篇期刊文章（2001—2020 年，研究与评论），它们对政策制定过程提供了非琐碎的参考。起初，我们设定低门槛以允许全面覆盖：HiAP 文章至少对一项政策理论或概念提供参考，并在其参考文献中有相应条目（比较 Embrett 和 Randall [2014] 设定的更高门槛）。在本章中，我们聚焦于有意义地使用政策理论的更小子集。虽然对政策学者而言这一初始门槛似乎太低、区分太模糊，但它在政策理论很少被使用、有意义的介入会突显出来的跨学科学术领域中已被证明有用（Munro & Cairney, 2020）。更大的问题是我们的综述偏向南澳大利亚，它占政策理论-informed HiAP 研究的四分之一以上，以及主题 2 和 3 中的大多数例子。

#h3([5.1　主题 1：HiAP 作为高度但未兑现期望的象征])

最大的一组文章讲述未兑现期望的故事。简言之，它们越少借鉴政策理论，对实质性政策变革的期望就越高。由于大多数 HiAP 文章肤浅地借鉴政策理论，它们更多聚焦于实施成功的潜力而非证据。存在一种具有以下要素的共同叙事：

#nlist(
  [*问题。*讨论健康社会决定因素与健康不平等的证据，往往附有估计的经济成本。],
  [*解决方案。*把 HiAP 描述为一个模型，代表一种解决方案（减少健康不平等的政策工具组合）与风格（协同且协作的治理），由高度政治承诺支撑。HiAP 是一种雄心勃勃、连贯且可行的进路。政府的 HiAP 战略代表重大政策变革的开端。],
  [*实施落差。*报告期望与结果之间的巨大落差，即便起初有高度政治意愿。HiAP 成为未兑现期望的象征。],
)

与我们更一般的预防性政策制定讨论相结合，这项工作提供了一个有用的警示故事：政府对 HiAP 战略的承诺并不能告诉我们它是否会实现。HiAP 被证明是一种模糊的进路，并被政策制定复杂性加剧——在其中没有任何行动者或组织拥有强大的协调能力或一致定义 HiAP 的能力。一组专家内部的共识——关于政策问题的性质以及 HiAP 作为解决方案——并不等同于更广泛的理解与所有权。相反，这些研究发现，当许多不同政策行动者试图在不同语境中理解 HiAP 时，经验是异质的混合。

然而，这些文章的结论往往削弱了故事的寓意：把 HiAP 当作一个要完整实施的统一模型，而不是由被认为对其成功至关重要的（卫生部门之外的）行动者讨论、澄清与修正，将是一个错误。我们论证，HiAP 的“政治”应描述在现实世界中理解 HiAP 的民主过程。然而，太多研究要么忽视政治的积极作用，要么暗示政治家妨碍 HiAP 倡导者的目标。

#h3([5.2　主题 2：运用政策理论洞见为项目理论提供信息，并重新框定 HiAP 评估])

一些研究运用政策理论为支撑 HiAP 战略设计、交付和／或评估的项目理论提供信息。项目理论类似于指导行动的变化理论（Baum et al., 2014: i135），而不是用于解释一般政策过程的政策理论：

#block(width: 92%, inset: (left: 0.8em, right: 0.6em))[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #set text(size: 9.4pt)
  基于理论的评估使政策干预背后的因果假设明确化，即解释一个项目或政策被认为如何以及为何运作，这构成了支撑一项倡议的逻辑。正如 Leeuw 等人所指出的，项目理论往往源自利益相关者知识，并被认为有别于实质性社会科学理论——后者仍可能为项目理论提供信息并丰富它。还可以区分项目理论与实施理论。项目理论关注导致期望变化的机制，而非活动本身。实施理论阐明特定倡议如何运作，项目理论则寻求理解项目效果如何实现。（Lawless et al., 2018, p. 512）
]

换句话说，研究者识别 HiAP 目标，并把自身经验与对利益相关者的访谈或焦点小组结合起来，以识别他们预期会奏效的做法，包括“发展关系系统”“联合问题识别与问题解决”，以及“连接 HiAP 工作与高级决策者的治理系统”（2018, pp. 513–514）。在该语境中，政策概念帮助 HiAP 倡导者认识到项目成败与项目本身之外的因素相关（2018, p. 511）。

六篇评论文章介入了 Lawless 等人（2018）的研究，其结论反映了关于政策理论如何贡献于 HiAP 项目理论的持久困惑。在某种程度上，这一困惑与如何用足够简单的模型和概念解释复杂世界的一般不确定性有关，因为要从太多理论中学习，且不清楚它们如何契合。如果如此，运用多种政策理论可能带来更多混淆而非清晰。如果如此，Lawless 等人（2018）帮助可视化复杂性，但未能足够好地驾驭复杂性以支持并评估干预（De Leeuw, 2018, pp. 763–764; Harris, 2018; Holt & Ahlmark, 2018, p. 758; Shankardass et al., 2018）。

然而，它也涉及 HiAP 作为政策议程与研究焦点的两个深刻局限。第一，支撑 HiAP 变化理论的假设与实际政治及政策制定之间存在鸿沟。前者暗示，建立在双赢策略并避免健康帝国主义基础上的跨部门行动追求，将培育更协作的政策制定、更好的政策与健康公平。然而，当前证据并不支持这些假设，以至于是时候通过更多借鉴政治经济学与权力研究来重新思考它们（De Leeuw, 2018, p. 765; Harris, 2018, p. 875）。聚焦项目逻辑、结构与系统把 HiAP 呈现为一个技术项目，转移了对权力失衡与主导意识形态的注意——后者削弱 HiAP 作为一个全球政治项目（Holt & Ahlmark, 2018, p. 758; Labonté, 2018, p. 656; Peña, 2018, p. 761; Shankardass et al., 2018, p. 757）。

#h3([5.3　主题 3：政治学作为公共卫生实用经验的来源])

第二，在运用政策理论来（1）解释政策制定与结果 vs（2）促进新形式的政策制定与结果之间存在意图鸿沟。许多研究运用政治学服务于后者：把政策理论的洞见转化为给 HiAP 倡导者的实用经验（换句话说，为公共卫生服务的政治学——参见第 2 章，Fafard et al., 2022）。例如，一些人用 Kingdon（1984）呈献政策企业家能动性的案例研究，描述他们在问题、政策与政治源流汇合时著名“机会之窗”中的角色。这样做时，他们省略了对“多源流”分析现代发展的参考，遗漏了认识到大多数企业家失败，或指出企业家成功可能主要与其政策制定环境相关（Cairney & Jones, 2016; Cairney, 2018, 2021; Herweg et al., 2018; 另见第 3 章，Greer, 2022）。

相比之下，Kickbusch 等人（2014, pp. 187–192）很好地描述了 Kickbusch 作为南澳大利亚政策企业家的影响。Kickbusch 等人能够说服政策制定者：全政府战略性地聚焦健康社会决定因素有助于减轻卫生服务不可持续的负担。这一叙述也把企业家行动置于语境中。他们不只是描述成功利用 HiAP 的“机会之窗”，而是把它的建立描述为有助于发展有利于特定解决方案的政策制定环境的初始条件。换句话说，先设法把 HiAP 确立为一种政府进路，然后共同致力于各项倡议，而不是（如健康影响评估常经历的那样）在初始决定作出后才被引入（Lawless et al., 2018, p. 513）。正如 Cairney 和 St Denny（2020）所描述，采纳特定政策工具的“窗口”（如烟草政策变革的经验）与针对不清楚问题的模糊解决方案（如预防）之间有很大差异，但很少有人探索这一差异。

此外，一些研究娴熟地借鉴政策理论来探索对 HiAP 倡导与策略的含义。很少有研究展现这种程度的政策理论介入，因此关键文章值得作为该类别中的最佳案例加以探索。例如，Harris 等人（2018, p. 1090）力求解释健康促进为何在澳大利亚新南威尔士州土地使用政策中获得立足点。他们比较与政策理论相关的解释，以识别机会之窗、倡导联盟行动的作用，以及通过场所选购挑战一个场所的议程设置权力垄断。简言之，政策企业家利用了政府突然认知所造成的机会：（a）改革的经济框定支持者比预期少、反对者比预期多；（b）聚焦健康收益提升了对政策变革的支持——“公众情绪”反对交通拥堵与污染、支持锻炼设施——同时对大多数行动者不构成威胁。他们的表 3 把这一经验转化为倡导建议：

#blist(
  [“准备好识别并利用机会之窗”，],
  [“建立广泛的感兴趣行动者联盟”，],
  [“了解主要企业家与联盟”，],
  [“尽可能不构成威胁并吸纳其支持”，],
  [“确保你的议题与目标在政策过程中突出”（或“如果不突出，设法让它潜入雷达之下”），以及],
  [“如有必要，挑战政策垄断”（2018, p. 1098）。],
)

类似地，Townsend 等人（2020, p. 981）反思了他们从对澳大利亚父母假政策变革的解释中可为 HiAP 倡导者汲取的建议：

#block(width: 92%, inset: (left: 0.8em, right: 0.6em))[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #set text(size: 9.4pt)
  我们的分析凸显了部署多种协同框定、与非传统政策盟友建立联盟以及利用多种政策场所的益处。当主导政策关切是经济的、且公共卫生行动直接面对私营部门利益集团时，这很可能尤其重要。
]

在某种程度上，他们强化了关于尊重性协作的常见 HiAP 信息，建议 HiAP 倡导者放弃健康帝国主义，转而使其目标与框架同许多潜在盟友的目标与框架对齐（2019, pp. 9–10）。然而，结论也表明他们的“改变游戏规则”策略与政策变革之间存在因果联系。因此，这些文章强化了这样一种观念：我们可以使用政策理论与经验案例研究的具体洞见来设计 HiAP 倡导。

然而，政策理论主要是产生广泛科学结论的经验工具。它们如何转化为规范指导或实用建议并不明显：

#block(width: 92%, inset: (left: 0.8em, right: 0.6em))[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #set text(size: 9.4pt)
  相对抽象的政策理论很少能就所有给定语境中如何行动、做什么提供具体建议。有太多变量在起作用，使其无法发生。政策过程的复杂性、其不断变化的性质及其跨语境的多样性，阻碍了对寻求影响或政策变革的政策行动者作出精确预测。（Weible & Cairney, 2018, p. 186）

  如果我们只是把理论中的经验连接到“该做什么”或如何影响政策决定或结果，就会使我们倾向于把结论过度延伸到它们可能不适用的语境。（Weible & Cairney, 2021, p. 202）
]

从理论到实践的建议把政策行动者的能动性放在舞台中心。一小群人汲取关于政策制定系统的经验，以影响其中的政策：界定 HiAP 政策问题、学习“游戏规则”、展示语境因素如何为你的策略影响预测提供信息，并在此基础上作出知情行动。相比之下，政策过程研究把能动性置于高度拥挤且竞争激烈的政治系统中：分析者面对高度不确定性与模糊性，许多行动者争夺政策问题的定义，游戏规则是不成文且难以理解的，受众比分析者更重要，同样的策略在一个受众那里成功、在另一个那里失败，确保政策变革的机会之窗可能相隔数十年（Cairney et al., 2022）。

在该语境中，van Eyk 等人（2019, p. 1169）通过比较“促进因素”与“障碍”， exemplify 了一种限定 HiAP 对基于能动性策略之关注的有用方式：

#nlist(
  [*建议。*利用机会之窗为 HiAP 政策进路“创造接受度”（最好由立法与“中央授权”支持）。\
  *限定。*预期“缺乏持续承诺”，尤其是在人员与部门变动以及预算削减转移优先事项期间。],
  [*建议。*使 HiAP 回应与“现有授权”对齐，以求创造“支持性的授权环境与中央行动授权”。例如，用研究展示 HiAP 倡议如何与政府部门“核心业务”对齐，合作产生对政策目标的共同所有权，并确保避免“这是卫生部门的自上而下强加（健康帝国主义）的感知”。\
  *限定。*预期现有授权优先经济而非健康框架，在有国家紧缩期间削减公共卫生预算的倾向。],
  [*建议。*鼓励关键行动者展现领导力并成为 HiAP 领军人物。\
  *限定。*预期对其信息的抵制，如果它暗示“组织文化变革并改变既定的运作方式”。],
)

此类叙述在 HiAP 研究中罕见，但它们展示了从相对聚焦关键行动者（如政策领军人物与企业家）的能动性，转向承认限制或促进（a）其行动与（b）政策变革的政策制定环境的潜力。在分析上，这一进路将有助于区分可解决的政策变革障碍与我们在结论中讨论的更持久政策制定两难。

#h2([6　结论：政策理论是为了什么？])

起初，政策理论提供了一个有用的透镜来观察公共卫生政策实施。大多数公共卫生政策制定研究仍强调 HiAP 等模型的重要作用，并表达希望看到它们在实践中实施。在该语境中，政策过程往往代表期望与结果之间的暂时且不便的障碍，政治是一个有待克服的病态过程（French, 2012 把后者与学者中对政治更一般的误解联系起来）。

相比之下，政策理论有助于识别实施落差常青的原因，聚焦于把对模糊政策议程的一般承诺转化为实际产出与积极结果的困难——在一个不受政策制定者控制的复杂政策制定环境中。因此，政策理论通过降低不切实际的期望来帮助弥合期望落差。一些政治学与公共行政研究也汲取关于政策制定特定方面（如领导力或协同政府）的关键经验（Carey & Friel, 2015; Carey et al., 2014; Greer & Lillvis, 2014）。然而，政策理论的一般作用是解释而非帮助改变政策过程：

#block(width: 92%, inset: (left: 0.8em, right: 0.6em))[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #set text(size: 9.4pt)
  政策过程内在地混乱，并带有对变化的顽固抵抗。它跨语境多样，并随时间不断变化。鉴于这种复杂性，没有简单的解决方案。寻找影响或改善政策过程之简单答案的学生与政策行动者会失望。相反，政策过程理论提供了一种思考政策制定相关现象的方式。（Weible & Cairney, 2021, p. 207）
]

在该语境中，公共卫生学者寻求工具性地使用政策理论、改进项目理论或为 HiAP 倡导者提供实用建议，或许可以理解。然而，如果理论并非为此目的而设计，我们只能从这种通过研究政策过程来追溯改造政策制定处方中期待有限。

如果如此，政策理论为公共卫生行动者提供什么价值，在我们描述的语境中“与公共卫生伴行的政治学”会是什么样子？第一，如同公共行政研究，政策理论有助于管理期望并警告不必要的或适得其反的行动。帮助政策行动者避免令人沮丧的改革项目的能力不应被低估。第二，它们有助于把注意力从把 HiAP 与 EBPM 视为技术练习，转向权力不可避免的作用与政治（往往积极的）作用。一种以理论为参考的公共卫生进路可以简单到采纳一个更适合政策制定语境的研究问题，如：政策过程是什么，证据或 HiAP 如何契合其中，而不是我们如何弥合证据—政策差距或实施落差？确实，这一进路更符合经验丰富的政策行动者的进路——他们没有时间或倾向在出问题时重新设计政策过程，而是寻求更符合其对自身权力限度之斯多葛主义的经验（Boswell & Corbett, 2015）。

最后，或许最重要的是，以理论为参考的公共卫生研究会聚焦于公共卫生政策行动者在驾驭多重（且往往相互矛盾的）目标时出现的权衡。两个关键例子展示了无法用更多证据或政治意愿解决的公共卫生议程张力。第一是对 EBPM 与协作治理形式的共同承诺。研究应提出关于谁应参与、谁的知识重要的困难问题，并摆脱仅仅宣称 HiAP 障碍与“基于政策的证据制造”有关（参见 Cairney, 2017b, 2022; Cairney & Oliver, 2017）。第二是 HiAP 对集中化（以培育高度政治意愿与战略承诺）与分权化（以培育地方自主性、协作与意义建构）的承诺。研究应提出关于集中化与分权化可能相互削弱的困难问题，并摆脱仅仅宣称任何障碍都是“实施落差”（参见 Cairney et al., 2021, pp. 25–26）。与公共卫生伴行的政治学会鼓励对政策制定两难进行批判性反思。研究者与倡导者会认识、适应并介入实际存在的政策过程，而不是幻想他们希望政治与政策制定是什么样子。

#h2([参考文献])

#set text(size: 9.3pt)
#ref-entry[Baum, F., Lawless, A., Delany, T., Macdougall, C., Williams, C., Broderick, D., Wildgoose, D., Harris, E., Mcdermott, D., Kickbusch, I., & Popay, J. (2014). Evaluation of health in all policies: Concept, theory and application. *Health Promotion International, 29*(Suppl_1), i130–i142.]
#ref-entry[Baum, F., Townsend, B., Fisher, M., Browne-Yung, K., Freeman, T., Ziersch, A., Harris, P., & Friel, S. (2020). Creating political will for action on health equity: Practical lessons for public health policy actors. *International Journal of Health Policy Management*, 1–14. https://doi.org/10.34172/ijhpm.2020.233]
#ref-entry[Baumgartner, F., Jones, B., & Mortensen, P. (2018). Punctuated equilibrium theory. In C. Weible & P. Sabatier (Eds.), *Theories of the policy process* (4th ed.). Westview.]
#ref-entry[Bevir, M. (2013). *A theory of governance*. Gaia Books.]
#ref-entry[Boswell, J., & Corbett, J. (2015). Stoic democrats? Anti-politics, élite cynicism and the policy process. *Journal of European Public Policy, 22*(10), 1388–1405.]
#ref-entry[Boswell, J., Cairney, P., & St. Denny, E. (2019). The politics of institutionalizing preventative health. *Social Science and Medicine*. https://doi.org/10.1016/j.socscimed.2019.02.051]
#ref-entry[Botterill, L., & Hindmoor, A. (2012). Turtles all the way down: Bounded rationality in an evidence-based age. *Policy Studies, 33*(5), 367–379.]
#ref-entry[Brownson, R. C., Seiler, R., & Eyler, A. A. (2010). Measuring the impact of public health policy. *Preventing Chronic Disease, 7*(4), A77, 1–7.]
#ref-entry[Cairney, P. (2012). Complexity theory in political science and public policy. *Political Studies Review, 10*(3), 346–358.]
#ref-entry[Cairney, P. (2016). *The politics of evidence based policy making*. Palgrave Springer.]
#ref-entry[Cairney, P. (2017a). 5 images of the policy process. *Paul Cairney: Politics & Public Policy*.]
#ref-entry[Cairney, P. (2017b). Evidence-based best practice is more political than it looks: A case study of the “Scottish Approach.” *Evidence and Policy, 13*(3), 499–515. https://doi.org/10.1332/174426416X14609261565901]
#ref-entry[Cairney, P. (2018). Three habits of successful policy entrepreneurs. *Policy and Politics, 46*(2), 199–217.]
#ref-entry[Cairney, P. (2019a). Evidence and policy making. In A. Boaz, H. Davies, A. Fraser, & S. Nutley (Eds.), *What works now?* Policy Press.]
#ref-entry[Cairney, P. (2019b). *Fostering evidence-informed policy making: Uncertainty versus ambiguity*. National Collaborating Centre for Healthy Public Policy.]
#ref-entry[Cairney, P. (2019c). The UK government’s imaginative use of evidence to make policy. *British Politics, 14*(1), 1–22.]
#ref-entry[Cairney, P. (2020). *Understanding public policy* (2nd ed.). Palgrave.]
#ref-entry[Cairney, P. (2021). *The politics of policy analysis*. Palgrave.]
#ref-entry[Cairney, P. (2022). The contested relationship between governance and evidence. In C. Ansell & J. Torfing (Eds.), *Handbook on theories of governance*. Edward Elgar.]
#ref-entry[Cairney, P., & Jones, M. (2016). Kingdon’s multiple streams approach: What is the empirical impact of this universal theory? *Policy Studies Journal, 44*(1), 37–58.]
#ref-entry[Cairney, P., Keating, M., St. Denny, E., & Kippin, S. (2022). *Public policy to reduce inequalities across Europe: Hope versus reality*. Oxford University Press.]
#ref-entry[Cairney, P., & Kwiatkowski, R. (2017). How to communicate effectively with policymakers: Combine insights from psychology and policy studies. *Palgrave Communications, 3*, 37.]
#ref-entry[Cairney, P., & Oliver, K. (2017). Evidence-based policymaking is not like evidence-based medicine, so how far should you go to bridge the divide between evidence and policy? *Health Research Policy and Systems, 15*, 35. https://doi.org/10.1186/s12961-017-0192-x]
#ref-entry[Cairney, P., & St. Denny, E. (2020). *Why isn’t government policy more preventive?* Oxford University Press.]
#ref-entry[Cairney, P., Heikkila, T., & Wood, M. (2019). *Making policy in a complex world*. Cambridge University Press.]
#ref-entry[Cairney, P., St. Denny, E., & Mitchell, H. (2021). The future of public health policymaking after COVID-19: A qualitative systematic review of lessons from Health in All Policies. *Open Research Europe, 1*(23). https://doi.org/10.12688/openreseurope.13178.2]
#ref-entry[Cairney, P., Studlar, D., & Mamudu, H. (2012). *Global tobacco control: Power, policy, governance and transfer*. Palgrave Macmillan.]
#ref-entry[Carey, G., & Friel, S. (2015). Understanding the role of public administration in implementing action on the social determinants of health and health inequities. *International Journal of Health Policy and Management, 4*(12), 795–798. https://doi.org/10.15171/ijhpm.2015.185]
#ref-entry[Carey, G., Crammond, B., & Keast, R. (2014). Creating change in government to address the social determinants of health: How can efforts be improved? *BMC Public Health, 14*, 1087. https://doi.org/10.1186/1471-2458-14-1087]
#ref-entry[De Leeuw, E., & Clavier, C. (2011). Healthy public in all policies. *Health Promotion International, 26*(2), ii237–ii244. https://doi.org/10.1093/heapro/dar071]
#ref-entry[De Leeuw, E., & Peters, D. (2014). Nine questions to guide development and implementation of health in all policies. *Health Promotion International, 30*(4), 987–997. https://doi.org/10.1093/heapro/dau034]
#ref-entry[De Leeuw, E. (2018). Policy, theory, and evaluation: Stop mixing the fruit salad: Comment on “Developing a framework for a program theory-based approach to evaluating policy processes and outcomes: Health in all policies in South Australia.” *International Journal of Health Policy and Management, 7*(8), 763.]
#ref-entry[Department of Health and Social Care. (2018). *Prevention is better than cure: Our vision to help you live well for longer*. Department of Health.]
#ref-entry[Embrett, M., & Randall, G. (2014). Social determinants of health and health equity policy research: Exploring the use, misuse, and nonuse of policy analysis theory. *Social Science and Medicine, 108*, 147–155.]
#ref-entry[Fafard, P., Cassola, A., & Weldon, I. (2022). Political science in, of, and with public health: Implications for the role of evidence. In P. Fafard, A. Cassola, & E. De Leeuw (Eds.), *Integrating science and politics for public health*. Palgrave Springer.]
#ref-entry[French, R. (2012). The professors on public life. *The Political Quarterly, 83*(3), 532–540. https://doi.org/10.1111/j.1467-923X.2012.02320.x]
#ref-entry[Greer, S. L., & Lillvis, D. F. (2014). Beyond leadership: Political strategies for coordination in health policies. *Health Policy, 116*, 12–17. https://doi.org/10.1016/j.healthpol.2014.01.019]
#ref-entry[Greer, S. L. (2022). Professions, data, and political will. In P. Fafard, E. De Leeuw, & A. Cassola (Eds.), *Public health political science: Integrating science and politics for public health*. Palgrave.]
#ref-entry[Harris, P. (2018). Researching healthy public policy: Navigating the ‘Black Box’ means thinking more about power: Comment on “Developing a framework for a program theory-based approach to evaluating policy processes and outcomes: Health in all policies in South Australia.” *International Journal of Health Policy and Management, 7*(9), 874.]
#ref-entry[Harris, P., Kent, J., Sainsbury, P., Marie-Thow, A., Baum, F., Friel, S., & McCue, P. (2018). Creating ‘healthy built environment’ legislation in Australia: A policy analysis. *Health Promotion International, 33*(6), 1090–1100.]
#ref-entry[Heikkila, T., & Cairney, P. (2018). Comparison of theories of the policy process. In C. Weible & P. Sabatier (Eds.), *Theories of the policy process* (4th ed.). Westview.]
#ref-entry[Herweg, N., Zahariadis, N., & Zohlnhöfer, R. (2018). The multiple streams framework: Foundations, refinements, and empirical applications. In C. Weible & P. Sabatier (Eds.), *Theories of the policy process* (4th ed.). Westview Press.]
#ref-entry[Holt, D. H., & Ahlmark, N. (2018). How do we evaluate health in all policies? Comment on “Developing a framework for a program theory-based approach to evaluating policy processes and outcomes: Health in all policies in South Australia.” *International Journal of Health Policy and Management, 7*(8), 758.]
#ref-entry[John, P. (2003). Is there life after policy streams, advocacy coalitions, and punctuations: Using evolutionary theory to explain policy change? *Policy Studies Journal, 31*(4), 481–498.]
#ref-entry[Jordan, G., & Cairney, P. (2013). What is the ‘Dominant Model’ of British policy making? Comparing majoritarian and policy community ideas. *British Politics, 8*(3), 233–259.]
#ref-entry[Jordan, G., & Maloney, W. (1997). Accounting for subgovernments: Explaining the persistence of policy communities. *Administration and Society, 29*(5), 557–583.]
#ref-entry[Kickbusch, I., Williams, C., & Lawless, A. (2014). Making the most of open windows: Establishing health in all policies in South Australia. *International Journal of Health Services, 44*(1), 185–194. https://doi.org/10.2190/HS.44.1.k]
#ref-entry[Kingdon, J. (1984). *Agendas, alternatives and public policies*. HarperCollins.]
#ref-entry[Koski, C., & Workman, S. (2018). Drawing practical lessons from punctuated equilibrium theory. *Policy and Politics, 46*(2), 293–308.]
#ref-entry[Labonté, R. (2018). From mid-level policy analysis to macro-level political economy: Comment on “Developing a framework for a program theory-based approach to evaluating policy processes and outcomes: Health in all policies in South Australia.” *International Journal of Health Policy and Management, 7*(7), 656.]
#ref-entry[Lawless, A., Baum, F., Delany-Crowe, T., MacDougall, C., Williams, C., Mcdermott, D., & van Eyk, H. (2018). Developing a framework for a program theory-based approach to evaluating policy processes and outcomes: Health in all policies in South Australia. *International Journal of Health Policy and Management, 7*(6), 510–521. https://doi.org/10.15171/ijhpm.2017.121]
#ref-entry[McMahon, N. (2021a). Framing action to reduce health inequalities: What is argued for through use of the ‘upstream–downstream’ metaphor? *Journal of Public Health*, 1–8. https://doi.org/10.1093/pubmed/fdab157]
#ref-entry[McMahon, N. (2021b). Working ‘upstream’ to reduce social inequalities in health: A qualitative study of how partners in an applied health research collaboration interpret the metaphor. *Critical Public Health*. https://doi.org/10.1080/09581596.2021.1931663]
#ref-entry[McConnell, A. (2010). *Understanding policy success: Rethinking public policy*. Palgrave Macmillan.]
#ref-entry[Munro, F., & Cairney, P. (2020). A systematic review of energy systems: The role of policymaking in sustainable transitions. *Renewable & Sustainable Energy Reviews, 119*, 109598, 1–14. https://doi.org/10.1016/j.rser.2019.109598]
#ref-entry[NHS England. (2014). *Five year forward view*. NHS England.]
#ref-entry[Ostrom, E. (2007). Institutional rational choice. In P. Sabatier (Ed.), *Theories of the policy process* (Vol. 2). Westview Press.]
#ref-entry[Peña, S. (2018). Evaluating health in all policies: Comment on “Developing a framework for a program theory-based approach to evaluating policy processes and outcomes: Health in all policies in South Australia.” *International Journal of Health Policy and Management, 7*(8), 761.]
#ref-entry[Post, L. A., Raile, A. N., & Raile, E. D. (2010). Defining political will. *Politics & Policy, 38*(4), 653–676.]
#ref-entry[Richardson, J. J., & Jordan, G. (1979). *Governing under pressure: The policy process in a post-parliamentary democracy*. Robertson.]
#ref-entry[Shankardass, K., O’Campo, P., Muntaner, C., Bayoumi, A. M., & Kokkinen, L. (2018). Ideas for extending the approach to evaluating health in all policies in South Australia: Comment on “Developing a framework for a program theory-based approach to evaluating policy processes and outcomes: Health in all policies in South Australia.” *International Journal of Health Policy and Management, 7*(8), 755.]
#ref-entry[Shankardass, K., Solar, O., Murphy, K., Freiler, A., Bobbili, S., Bayoumi, A., & O’Campo, P. (2011). *Health in all policies: A snapshot for Ontario*. Centre for Research on Inner City Health.]
#ref-entry[Solar, O., & Urwin, A. (2010). *A conceptual framework for action on the social determinants of health*. WHO.]
#ref-entry[Simon, H. (1976). *Administrative behavior* (3rd ed.). Macmillan.]
#ref-entry[Sørensen, E., & Torfing, J. (2009). Making governance networks effective and democratic through metagovernance. *Public Administration, 87*(2), 234–258.]
#ref-entry[Studlar, D., & Cairney, P. (2019). Multilevel governance, public health and the regulation of food: Is tobacco control policy a model? *Journal of Public Health Policy, 40*(2), 147–165. https://doi.org/10.1057/s41271-019-00165-6]
#ref-entry[Townsend, B., Friel, S., Baker, P., Baum, F., & Strazdins, L. (2020). How can multiple frames enable action on social determinants? Lessons from Australia’s paid parental leave. *Health Promotion International, 35*(5), 973–983. https://doi.org/10.1093/heapro/daz086]
#ref-entry[Tuckett, D., & Nicolic, M. (2017). The role of conviction and narrative in decision-making under radical uncertainty. *Theory and Psychology, 27*(4), 501–523.]
#ref-entry[van Eyk, H., Baum, F., & Delany-Crowe, T. (2019). Creating a whole-of-government approach to promoting healthy weight: What can health in all policies contribute? *International Journal of Public Health, 64*(8), 1159–1172. https://doi.org/10.1007/s00038-019-01302-4]
#ref-entry[Weible, C., & Cairney, P. (2018). Practical lessons from policy theories. *Policy and Politics, 46*(2), 183–197.]
#ref-entry[Weible, C., & Cairney, P. (2021). Reflections and resolutions in drawing practical lessons from policy theories. In C. Weible & P. Cairney (Eds.), *Practical lessons from policy theories*. Bristol University Press.]
#ref-entry[Whitehead, M., & Dahlgren, G. (2006). *Concepts and principles for tackling social inequities in health: Levelling up Part 1*. World Health Organization.]
#ref-entry[WHO. (2014). *Health in all policies: Helsinki statement. Framework for country action*. World Health Organization.]
#ref-entry[WHO. (2019). Social determinants of health. World Health Organization.]
#ref-entry[Zahariadis, N. (2007). The multiple streams framework. In P. Sabatier (Ed.), *Theories of the policy process*. Westview.]
