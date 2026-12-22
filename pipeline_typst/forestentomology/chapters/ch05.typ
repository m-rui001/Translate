#import "../style.typ": *

#chapter(5)[森林昆虫种群动态]

#author-line[Jeff R. Garnas, Matthew P. Ayres,、Maria J. Lombardero]

#affil-block(([林业与农业生物技术研究所（FABI），比勒陀利亚大学，南非比勒陀利亚], [M. P. Ayres 生物科学系，达特茅斯学院，美国新罕布什尔州汉诺威], [M. J. Lombardero 环境与可持续林业管理部门，圣地亚哥-德孔波斯特拉大学，西班牙卢戈],))

#h2([5.1 引言])

对于普通观察者而言，温带森林的节肢动物区系似乎以蚊子或其他叮咬性昆虫为主。仔细观察枯枝落叶层、树基部的苔藓或叶片表面（或者阅读本书，特别是本章），很快就会发现许多森林景观中的昆虫多样性相当可观。尽管如此，若不进行深入研究，昆虫与树木、林分和景观相互作用以驱动森林群落和生态系统动态的程度往往并不显而易见。事实上，大多数昆虫物种在大多数时间里都是稀有的。

偶尔，昆虫种群数量会增加到难以忽视甚至无法忽视的水平。此类事件通常被称为“暴发”，其特征是种群数量的爆发式增长（Berryman 1987），这种增长往往是间歇性的（Myers 1988; Williams et al. 2000），且种群增长在很大程度上不受那些在低密度下对其进行抑制的生态力量的约束。凭借其庞大的个体数量，暴发种群会对森林、农作物和其他生态系统造成严重破坏，并可能扰乱生态系统服务。在最极端的例子中，暴发种群的数量可以达到 J. R. Garnas ✉ 自然资源与环境系，新罕布什尔大学，美国新罕布什尔州达勒姆，电子邮箱：Jeff.Garnas（at）unh.edu 动物学与昆虫学系，比勒陀利亚大学，南非比勒陀利亚

数百亿，其改变整个景观的方式甚至可以从太空中观测到，或者像臭名昭著的沙漠蝗虫灾害那样在《圣经》中被多次提及，这种灾害至今仍在持续（Behmer 2009）。

暴发在森林系统中也很常见。最近，美国西部和加拿大发生的山松大小蠹（_Dendroctonus ponderosae_）前所未有的暴发，在 2000–2020 年间导致超过 374,000 km² 的树木死亡；随之而来的火灾、腐烂和生长损失估计释放了 270 兆吨（Mt）碳，对全球二氧化碳库产生了可测量的影响（Aukema et al. 2006; Kurz et al. 2008; Reed et al. 2014）。一些物种经历着周期性的动态变化，其种群数量的峰值和谷值以惊人的规律间隔出现，范围从几年到几十年不等（Baltensweiler and Fischlin 1988; Tenow et al. 2013; Pureswaran et al. 2016）。其他物种则经历着看似随机或混乱的年度波动，且更难预测。在本章中，我们将探讨影响种群周期并导致暴发的因素，以及对这些动态进行建模的一些主要方法。

种群动态领域在昆虫学中有着深厚的根基。对昆虫数量波动的研究——特别是森林昆虫——代表了该学科的一些核心实证工作，并为该领域的关键理论提供了依据（Royama 1977, 1992; Speight et al. 1999; Liebhold and Kamata 2000; Abbott and Dwyer 2008; Price 2011; Isaev et al. 2017）。这在一定程度上是因为昆虫监测相对容易（例如，通过诱捕直接监测或通过测量落叶量）。要有效检验有关随时间变化的数量格局的假设，需要跨越至少几十年且/或包含详细生命表（各发育阶段的数量统计）的长期种群数量时间序列。对于许多昆虫物种，特别是具有经济重要性的害虫，目前存在足够长度的当代数量估计（Turchin 2003）。树木年代学（树轮）研究通过交叉参考活树和死树（包括自然保存的木材或结构用材）的生长模式或木质部损伤模式，使研究人员能够重建跨越几个世纪的数量时间序列（Esper et al. 2007），尽管对这些数据的解读可能具有挑战性（Trotter et al. 2002）。最后，昆虫数量的古生态重建（例如，利用保存在泥炭沼泽或沉积物中的昆虫头壳、翅鳞、虫粪或受损植物）甚至可以跨越数千年（Sonia et al. 2011; Montoro Girona et al. 2018; Navarro et al. 2018）。

#h3([5.1.1 人工林树木和进化上未受保护的寄主上的森林昆虫])

植食性森林昆虫可能成为严重的经济和/或生态威胁，这种情况日益普遍，主要对应于一小部分能够对超丰富且通常防御力极低的资源做出反应的物种。这种情况主要发生在：（a）人工林林业中，树木通常以高密度、低多样性的单一种植方式生长；（b）天然林中生物入侵的结果，即本地寄主树木暴露于与其没有进化历史且几乎没有防御能力的昆虫面前。在第一种情况下，任何定殖于松树或桉树人工林的全球分布昆虫 [例如，长尾树蜂（_Sirex noctilio_）或赤桉木虱（_Glycaspis brimblecombei_）] 显然都可以被称为害虫，因为它们会降低产量并对人工林的盈利能力产生负面影响（Garnas et al. 2012; Hurley et al. 2016）。在这里，由于不断种植新的同龄林分，寄主树木几乎总是可用的。因此，人工林环境由不同林龄的镶嵌体组成。从昆虫的角度来看，这形成了一种相对稳定且可再生的资源（详见 Box 5.1 的详细示例）。值得注意的是，当树木和昆虫均为本地物种时，也可能出现这种持续且升高的害虫密度，例如北美松树人工林中的根象甲（Rieske and Raffa 1990）、澳大利亚桉树上的叶甲（Strauss 2001）或欧洲的松梢小蠹（Schroeder 1987）等。

第二种情况在很大程度上是全球贸易的非预期后果，外来生物因此在世界各地的森林或人工林中定殖。在受影响的树木与新到达的昆虫缺乏共同进化历史的地方，对植食性昆虫的抗性可能很低甚至不存在。美国白蜡树（_Fraxinus_ spp.）对美国和欧洲的白蜡窄吉丁（_Agrilus planipennis_）缺乏抗性，或者中国松树（_Pinus_ spp.）对红脂大小蠹（_Dendroctonus valens_）缺乏抗性，大体上就是这种情况（Herms and McCullough 2014; Wingfield et al. 2016）。在这些例子中，昆虫种群可以达到极高的数量，往往导致寄主树木大面积死亡。因此，新型害虫往往会摧毁当地的树木资源，随后由于缺乏可用的寄主材料，其自身种群也会崩溃。虽然人们很容易想象害虫种群在吃光所有可用树木后可能会灭绝，但在实践中，种群往往会持续存在于低密度的“逃逸”树木上（那些在最初攻击浪潮中未被发现的树木），或者存在于作为种子或幼苗存活下来但随着年龄增长而变得易感的幼树群体中。在这种情况下，“暴发”虽然剧烈且具有破坏性，但随着其向景观中的某种新的平衡密度移动，很可能是短暂的。

#h3([5.1.2 作为昆虫-寄主-天敌相互作用涌现特性的暴发动态])

虽然一些昆虫主要由于特定的生态条件（例如，如前一节所述，高寄主密度/低寄主多样性和/或缺乏共同进化的反应）而成为害虫，但一个重要的破坏性昆虫子集包括一系列天生容易出现不稳定种群动态的物种。这种不稳定性以数量上广泛但往往非常规律的波动为特征，是其生物学、生态学或群落相互作用的特定方面所导致的。这些所谓的“暴发物种”是昆虫中一个相对较小、高度非随机的子集，可能是本地物种，也可能是引入物种。以暴发动态为特征的物种占用了不成比例的管理预算，并且相对于非暴发物种而言，它们一直是深入研究的重点。研究导致暴发动态（或缺乏暴发动态）的环境条件、生活史特征和群落相互作用的组合，对于管理具有实际价值，并有助于对生物种群的基本理解。了解促进暴发行为的种群特征，也有助于我们理解为什么大多数种群不表现出暴发动态，而是相对稀有且稳定。关于这一主题已经有大量的书籍和期刊文章，我们在本章中对其进行了广泛的综合。这些理论大部分植根于经典的种群动态。

#h3([5.1.3 种群动态导论])

许多教科书从许多不同的角度深入探讨了种群动态。该领域活跃，持续有新的发现和理论发展（Nicholson 1954; Royama 1992; Berryman 1999; Turchin 2003; Gotelli 2008; Vandermeer and Goldberg 2013; Isaev et al. 2017）。我们目前对（自我调节的）种群行为方式的理解，其概念基础很大程度上植根于一个简单的方程：Nt = N0 eRt，其中 t 是离散的世代数，Nt 是从任意起点（t = 0）开始 t 个世代后的种群数量。遵循这一逻辑，N0 是时间零点的“起始”数量。在最后一项 eRt 中，e 是欧拉数（约 2.178），Rt 定义为人均种群增长率，衡量的是当前世代中每个个体在下一世代产生的个体数量。N 和 R 之间的关系是为什么这样一个看似简单的模型只需对其参数进行微小修改就能产生广泛的生态学上合理的动态的核心原因。这两个项都带有下标 t，这意味着它们随时间变化，事实证明，它们也互为函数。对于 N，这种关系是透明的：数量显然是种群增长率的函数（式 5.1；图 5.1 中的左侧 [蓝色] 箭头）。有趣的是（对于种群动态至关重要的是），R 也是 N 的函数（图 5.1）。换句话说，人均增长率（单位时间内每个个体的个体数）取决于该种群中的个体数量（或密度）。这种密度与增长率之间的反馈是我们理解种群动态的核心。该反馈系统中的特殊情况导致了部分森林昆虫的暴发动态。

为什么 R 会随种群密度而变化？一个主要原因仅仅是资源竞争。当种群个体较少时，资源（即食物、

#fig("5.1", [显示种群丰度 (N) 与人均种群增长率 (R) 之间反馈的概念图。左下角的模拟时间序列描述了在包含随机分量 (ε) 的简单密度制约下的种群波动，该随机分量近似于对丰度年际波动的外部（例如气候或其他非生物影响、广食性捕食者的影响）贡献。右下角的图显示了负密度制约，同时通过公式 Rt = F(Nt, Nt-1,…,Nt-x) + ε 容纳了时间延迟反馈（滞后）的可能性], [#figph("5.1")])

产卵位点、养分等）是充足的。因此，每个个体更有可能对种群增长做出最大贡献，无论是通过提高出生率、降低死亡率还是两者兼有。在另一个极端，当 N 很高时，资源变得有限，每个个体对下一代的平均贡献就会减少。通过资源竞争进行的种群调节被称为“自下而上”，因为在营养（食物）金字塔、食物网或食物链的可视化中，资源库（通常是植物，如植食性昆虫的情况）通常被描绘在消费者库的下方。也可能存在来自“上方”消费者库的天敌（即捕食者、拟寄生物或病原体）的“自上而下”的压力，它们会对猎物密度做出反应，有时还会抑制猎物密度。自下而上的效应也可能通过诱导植物防御来产生，这些防御限制了植食性昆虫的资源质量或植物组织的可用性。这些防御使植物变得更难取食或取食收益更低。天敌的自上而下控制以及通过诱导防御的自下而上控制可能会引入时间滞后（即捕食者种群对猎物密度变化的反应，或植物对食叶昆虫攻击的反应）。事实证明，这种时间滞后非常重要，因为它们可能导致可预测的、周期性的数量波动，下文将对此进行更详细的讨论。

在许多种群中，N 和 R 之间的关系大致呈线性的负相关（图 5.1，右下）。在这种情况下，它被称为简单的密度制约。关于简单的密度制约关系，有几个重要的事情需要认识，其中一些需要我们定义几个新术语。首先，请注意 Rt 可以是正数、负数或零（图 5.1）。直观上，在高密度下，种群增长会变成负数。否则，种群将倾向于无限增长并达到无限丰度。在低密度或中度密度下，种群增长率也必须是正数——如果不属于这种情况的种群早已灭绝。密度制约线与 R = 0 线（图 5.1 右侧的虚线）相交的地方是一个稳定的平衡点；在简单密度制约的情况下，这个点有一个特殊的名称：平衡丰度，即 K。当“稳定”一词应用于平衡点时，是将其称为吸引子的另一种说法。在这种情况下，吸引子正如该术语所暗示的那样，是种群倾向于朝向的丰度。再次观察图 5.1，这很容易直观地理解——当密度低于 K（N \< K）时，R 为正且种群增长；当 N > K 时，R 为负且种群缩减。在没有任何随机变异的情况下，恰好处于 K 的种群（N = K）既不增长也不缩减，尽管这在自然界中连续几代之间很少甚至从未发生过。事实上，R 函数与 R = 0 线相交的任何地方都是一个平衡点。

在简单（负）密度制约下，R 函数会产生一个额外的参数。尽管可能会引起混淆，但该参数使用的是与人均种群增长率相同的字母，但采用小写形式：r。“小 r”，正如有时所称的那样，是种群的内禀增长率。小 r 可以被认为是当增长率不受密度施加的任何限制影响时的最大人均增长率。换句话说，r 是 N = 0 这一特殊情况下 R 的值（不用管个体数为零的种群在技术上已经灭绝）。因此，r 可以很容易地被读作 R 与 N 函数的 Y 轴截距。

图 5.2 显示了 r 和 K 之间的一些可能关系。其中许多概念在后续章节中将具有相关性，因此在这里值得探讨。在所有情况下，我们关注的三个主要方面是：(1) 内禀增长率（r）；(2) 种群的平衡丰度（K）；以及 (3) 密度制约关系的强度，它可以被理解为直线的斜率，计算公式为 –r / K。在图 5.2a 中，在保持斜率恒定的同时将 r 从 3.0 减半至 1.5，其效果是将 K 向左平移，从 100 降至 50。在图 5.2b 中，在保持 K 恒定的同时对 r 进行类似的更改，会导致显著更平缓的斜率（更弱的密度制约）。最后，在保持 r 为 3.0 的同时将 K 从 100 更改为 50，会导致斜率和密度制约强度加倍（图 5.2c）。当然，有许多例子表明 r 和 K 并没有紧密耦合，但理解每个参数如何独立影响模型预测是很有用的。

#fig("5.2", [三个图形示例，描述了在简单（负）密度制约下，人均种群增长率（R）与种群丰度（N）之间的关系，所用模型为 Ricker 模型 Nt+1 = Nt·e^[r(1 − Nt/K)]。在子图 a 中，在保持密度制约关系的斜率（即“强度”）不变的情况下从 K1 移至 K2，其结果是降低了内禀增长率（r）。在 b 和 c 中，在保持另一个参数不变的情况下改变 r 或 K，都会导致密度制约斜率发生变化，从而影响种群行为或波动性。], [#figph("5.2")])

#h2([5.2 种群波动驱动因素])

上述讨论的模型如何帮助我们理解或预测真实种群的行为？在很大程度上，森林昆虫（及其他生物）的种群动态可以通过对式 5.1 的参数进行三个相对简单的修改，或者通过改变定义 N 和 R 之间关系的内源反馈的性质或形状来理解。综合纳入以下因素：(1) 内禀增长率的变异；(2) 时间滞后的内源反馈（在 N 和 R 之间）；以及 (3) 争夺型竞争（由全或无的生存或繁殖决定的种内竞争，导致 R \~ N 函数中出现减速的非线性），可以产生近似于森林昆虫中所见动态的动态。

#h3([5.2.1 种群内禀增长率的变异])

到目前为止，我们只处理了简单（即线性）负密度制约，这是一个有用的起点，但并不总是与自然种群很好地契合（Turchin 2003）。通过改变密度制约的强度（密度线的斜率，如图 5.2 所示），我们可以产生一系列近似于自然界中观察到的动态范围的动态（May 1976）。具体而言，增加内禀增长率（正如我们所看到的，这会增加负密度制约函数的陡度）会使动态反馈系统朝着波动更大、更复杂的动态方向发展。从管理的角度来看，这种转变很重要，因为波动性/复杂性的增加不可避免地会导致种群可预测性的降低（Berryman 1987）。

在这里，我们将使用被称为“Ricker 模型”的密度制约种群增长的数学形式化方法，该模型最初是为预测渔业种群而开发的（Ricker 1954）：Nt+1 = Nt·e^[r(1 − Nt/K)]其中 Nt+1 是下一个时间步的丰度，Nt 是当前的丰度，K 是平衡丰度（或环境容纳量），r 是种群的内禀增长率。任何以固定时间间隔（即 t, t + 1）考虑种群丰度变化的模型（如本模型）都被称为离散时间模型。时间间隔是任意的，但通常取对所讨论种群具有某种生物学意义的值，对于每年繁殖一次的昆虫通常为一年。半化性（需要 2 年发育的物种）或多化性物种（每年有多代物种）可以每年追踪，或者根据需要使用更长或更短的时间步长。唯一的契合要求是追踪间隔本身不随时间改变。大多数离散时间模型都有连续时间等效模型，它们采用微积分来有效地“连续”地对种群丰度进行建模，也就是说在无限小的时间步长上进行建模。离散时间模型通常大致（或精确地）与其连续时间对应模型等效，为了简单起见，本章仅呈现离散时间模型。

图 5.3 显示了单纯作为改变 r 结果而产生的五种不同结果，从简单的收敛（至平衡丰度或 K）通过阻尼振荡、简单和复杂循环，直到混沌。在这种情况下，简单循环是指种群在两个丰度之间循环的情况，K 的两侧各一个，而在复杂循环中，只要模型在运行，就会重复四个或更多的丰度值（例如，两个高值和两个低值）。最大波动的特征是混沌动态。所讨论的所有模型完全是确定性的，没有随机元素。这里的混沌并不指随机性。相反，它指的是丰度的波动高度依赖于初始条件这一事实，即使是微小的差异（即几个个体），在未来的几个时间步长中也会预测出截然不同的丰度。因此，对于混沌系统，准确预测几乎是不可能的（Hastings 1993）。

尽管内禀增长率对种群动态显然很重要，并且具有更高内禀 r 值的物种具有更大倾向于快速且急剧变化的丰度，但几乎没有支持“种群循环主要高 r 的产物”这一观点的证据。为了产生种群循环，需要其他机制——特别是营养动态。

#fig("5.3", [五种不同模型行为的图示（左），范围从低波动到高波动（或高可预测性到低可预测性），所用模型为 Ricker 模型 Nt+1 = Nt·e^[r(1 − Nt/K)]。最右侧子图显示了相应的密度制约关系。请注意，各模型之间唯一的区别是 r 值的大小（在 K 恒定时，r 决定密度制约的强度［负斜率］，如图 5.2 所示）。延迟反馈和争夺型竞争同样是种群波动的主要成因——见正文。], [#figph("5.3")])

#h3([5.2.2 滞后内源反馈])

N 和 R 之间的反馈被称为“内源性的”，因为不仅人均种群增长率（R）在很大程度上驱动了下一代的种群数量（N）（一个直观的陈述），而且 N 也强烈影响 R（Royama 1992）。这种反馈是内源性种群动态的决定性特征。种群丰度对出生率和死亡率的影响并不总是即时的，特别是当驱动此类反馈的生态机制涉及其他物种或营养级时（Hunter and Price 1998）。例如，一些天敌种群（特别是对目标猎物物种相对专一的天敌）对猎物的高丰度反应为丰度的增加（从而降低了猎物的 R）。捕食者密度随猎物可用性而发生的变化（被称为数值反应）通常具有延迟特征，这表现在由于猎物过剩和稀缺分别导致种群增长和下降的启动上。捕食者也可能做出功能性反应，即每个捕食者个体的猎物消耗率（但不一定指捕食者丰度）随猎物丰度的变化而改变。这可以通过猎物转换或处理效率的变化来发生，并且也涉及延迟或滞后的反应。自下而上的效应也可以是滞后的，例如在需要时间和积累才能产生的植物诱导防御的情况下。这种延迟可以通过纳入滞后项来通用化，如下所示：Rt = F(Nt−x) + ε其中 R 是密度的函数（同前），但现在重要的丰度不是当前的丰度，而是 x 个时间步（或世代）前的丰度。原则上，滞后可以取任何整数值，但在实践中，自然界中过去超过 2-3 个时间步的滞后似乎很少见（Turchin and Taylor 1992; Hunter and Price 1998）。动态反馈中的滞后会产生提升种群波动性的后果，并能导致种群发生循环。事实上，专性天敌和植物防御的延迟影响一直被认为是森林昆虫（特别是食叶害虫）种群循环的驱动因素（Liebhold and Kamata 2000）。如图 5.3 所示，随着 r 值的增加，日益波动的动态会导致简单甚至复杂的循环。然而，这些“一阶”循环（源自瞬时反馈的循环）的周期（丰度峰值之间的距离）太短，无法准确描述自然种群中观察到的丰度振荡，后者通常在 8-12 年的数量级上发生（Liebhold and Kamata 2000）。相比之下，二阶反馈（源自 N 和 R 关系中时间延迟的反馈）可以轻松产生更长、生物学上更现实的时间尺度的周期性动态。

#h3([5.2.3 争夺型竞争])

到目前为止，为简单起见，我们一直假设 _R_ 和 _N_ 之间的关系是线性的。事实并非必须如此。资源种内竞争是内源性种群调节的一个重要形式，在某些情况下，可以使用上面介绍的简单的、一阶（无滞后）模型对其进行有效模拟。线性 _R_ 与 _N_ 函数假设有机体甚至在密度非常低时就开始竞争，并且密度的小幅增加在高密度和低密度时产生的影响是相同的。作为一种普遍规律，这两种假设并非都不合理，但我们知道线性密度制约并非普遍存在。相反，一些种群表现出竞争（Royama 1992；Brännström and Sumpter 2005）。竞争是指这样一种现象：在低至中等种群密度下，可用的食物资源对所有个体来说都充足，因此在低丰度值下应对应一个微弱负相关的密度制约斜率。在高密度下，食物迅速变得同时不足以供所有个体食用，从而显著降低个体的存活率和繁殖力。这不同于竞争，后者的最强竞争者，或最先到达并开始取食的个体获得了充足的资源，而较弱或较晚到达的个体则遭受损失。尼科尔森（Nicholson 1954）在对羊绿蝇（_Lucilia cuprina_）的研究中对竞争进行了著名的描述。尼科尔森发现，当以恒定速率供应食物（羊脑）时，会出现稳定的种群周期。他确定，在从接近 0 到接近 _K_ 的广泛丰度范围内，绿蝇拥有充足的食物资源，并表现出高存活率和高繁殖力。然而，随着密度接近并超过 _K_，突然间很少有蝇幼虫有足够的食物来完成发育，因此许多幼虫死亡，下一代产生的卵也很少。简而言之，高密度种群的丰度往往会急剧下降，即发生崩溃。这导致 _R_ 与 _N_ 在 _K_ 附近区域呈现出强烈减速的关系。式 5.4 允许存在强度可变的竞争。图 5.4 利用该方程式展示了改变 _R_ 与 _N_ 中非线性强度所产生的影响。Nt+1 = Nt·e^[r(1 − (Nt/K)^b)]。当 _b_ = 1 时，该方程式等同于里克尔模型。随着 _b_ 增加，_R_ 与 _N_ 函数变得越来越非线性（图 5.4a），并且随着非线性反馈的增强，种群波动也会加大（图 5.4b）。

#fig("5.4", [捕捉争夺型竞争现象的非线性负密度制约示例（Nicholson 1954; May 和 McLean 2007）。密度制约关系（R 与 N 之间）(a) 及其产生的时间序列 (b) 均采用式 5.4 建模：Nt+1 = Nt·e^[r(1 − (Nt/K)^b)]，参数为 r = 1、K = 150、N1 = 1，且 b = 1［黑色］、b = 2［红色］或 b = 3［蓝色线条］。b 值越高，对应越强的争夺型竞争（[a] 中 R–N 函数的非线性越陡峭）。], [#figph("5.4")])

#h2([5.3 广泛格局与现实世界的例子])

#h3([5.3.1 周期性动态])

来自不同动物类群的许多种群都表现出周期性趋势，包括一些小型哺乳动物和许多森林昆虫。通常，这一现象归因于捕食者与猎物之间的动态关系，例如北极地区的猞猁和野兔（Stenseth et al. 1999，但参见 Bryant et al. 1983；Elton and Nicholson 2007）、罗亚尔岛的驼鹿（Post et al. 2002）以及斯堪的纳维亚半岛的旅鼠（Stenseth 1999；Forchhammer et al. 2008）。由来自专性（有时包括广性）天敌的自上而下的压力所产生的延迟密度制约，至少部分解释了许多森林昆虫的这一现象。

在森林昆虫中，周期性或暴发性动态在食叶昆虫中尤为常见，特别是鳞翅目（蛾类和蝶类），尽管叶蜂以及一些蚜虫/球蚜也表现出相似的密度和周期性（Liebhold and Kamata 2000）。本地鳞翅目昆虫，如欧洲的落叶松色卷蛾（_Zeiraphera diniana_）、秋尺蛾（_Epirrita autumnata_）、冬尺蛾（_Operophtera brumata_），以及北欧和北美地区的云杉色卷蛾（_Choristoneura fumiferana_）和森林天幕毛虫（_Malacosoma disstria_），因其周期性动态以及在暴发年份引起大面积落叶的倾向而得到了广泛研究（Varley et al. 1974；Ginzburg and Taneyhill 1994；Myers and Cory 2013；Pureswaran et al. 2016）。外来物种，如北美（两者均已引入）的舞毒蛾（_Lymantria dispar_）或冬尺蛾，也受到了种群生态学家的广泛关注（Liebhold and Kamata 2000；Roland 2007）。至少对于舞毒蛾而言，周期性暴发在某些年份（即 1943–1965 年和大约 1978–1996 年）很明显，其间穿插着非周期性动态时期（Allstadt et al. 2013）。必须认识到，由于种群周期的理论兴趣和实际重要性，它们在种群动态文献中的普遍性很可能高于在自然界中的普遍性。只有少数食叶昆虫能够达到足以使树木完全落叶的密度，但在最近的一项分析中，纳入的食叶森林昆虫中近一半（11 种中的 5 种，或约 45%）表现出周期性动态（Kendall et al. 1998；Liebhold and Kamata 2000）。周期性动态在鳞翅目食叶昆虫中尤为普遍。当考虑所有取食生态群时，具有周期性动态的食树害虫的比例降至 17%（Kendall et al. 1998）。许多经过深入研究的种群动态周期性实例（包括秋尺蛾、落叶松色卷蛾和云杉色卷蛾）在其北半球分布区的北部（向极地）地区呈现周期性，但在南部地区则不然（Ruohomäki et al. 2000）。同样，历史格局可能会因气候变化、寄主树木丰度或人类活动或干预而遭到破坏。事实上，落叶松色卷蛾在其分布区部分地区（特别是波兰南部的塔特拉山脉）的周期在 1981 年停止了，尽管树轮记录显示过去 12 个世纪中每 8、9 或 10 年就会发生一次规律性的暴发——这一现象似乎反映了由气温升高驱动的相变（Iyengar et al. 2016）。理解周期性的环境依赖性以及周期性动态与特定生活史性状之间的关系，仍然是森林昆虫学家和种群生态学家共同面临的核心挑战。

#h3([5.3.2 欧洲阿尔卑斯山的落叶松色卷蛾])

落叶松色卷蛾（_Zeiraphera diniana_）（以下简称 LBM）在瑞士阿尔卑斯山表现出高度规律的 8–10 年周期（图 5.5），并一直是持续研究的主题。瑞士研究人员几十年来进行了细致的记录（Baltensweiler et al. 1977; Baltensweiler and Fischlin 1988），不仅记录了毛虫种群密度，还记录了树木对落叶的反应，以及由 100 多种拟寄生蜂组成的类群的寄生情况。最初的假说强调拟寄生物（尤其是整套跳小蜂科和姬蜂科黄蜂）以及颗粒体病毒感染是观察到的种群周期的机制，但后来的分析表明，寄生率或感染率的波动更有可能是蛾密度波动的结果，而不是原因（Baltensweiler and Fischlin 1988）。现在看来，这些周期是由涉及寄主植物质量和拟寄生物的密度制约反馈引起的。

#fig("5.5", [1951–1992 年落叶松卷叶蛾种群密度的波动，以每千克落叶松枝条上的毛虫数量衡量。数据基于 Baltensweiler 和 Fischlin (1988)，由 Turchin (2003) 报告和分析], [#figph("5.5")])

专栏 5.1 当 _K_ 值较高时。南半球纸浆林中的黑异爪小蠹（_Sirex noctilio_）以及北美和欧洲原生白蜡树上的花曲柳窄吉丁（EAB）案例研究。“暴发”一词对种群生态学家和许多森林昆虫学家（特别是那些研究表现出周期性或混沌动态的物种的昆虫学家，例如一些树皮小蠹和食叶昆虫）来说具有特定的含义。然而，该术语的应用存在一定模糊性。有许多森林昆虫的例子，它们在原产地显然是良性的（甚至很难或不可能找到），但在引入非本土的管理或未管理景观后，却成为了主要害虫。然而，与高波动性使管理变得复杂的南德小蠹（SPB）不同，外来害虫种群在不同年份之间通常相对稳定。这种稳定性简化了管理决策，尽管稳定的种群仍可能造成相当大的损害。

虽然人们很容易看到大量昆虫就将其称为暴发，但害虫昆虫的高种群密度通常可能是易感寄主材料丰富的一个可预测后果（Örlander et al. 1997; Stenberg et al. 2010; Wainhouse et al. 2014; Krivak-Tetley et al. 2021）。当伴随着天敌的丧失（许多引入物种就是这种情况）时，具有大量资源基础的种群可能会变得庞大，这通常是在有利于森林昆虫生长和存活的条件下（即历史上为生长和产量而选择的低多样性、高密度的寄主，通常以牺牲防御为代价）种植易感物种或基因型的可预测后果。辨别由栖息地或食物供应的大幅增加引起的 _K_ 增加的影响，与由高 _r_、滞后动态或竞争（可导致暴发动态；见上文“种群波动驱动因素”一节）引起的丰度波动的影响，对于预测种群对管理的响应（包括生物防治）至关重要。

对于在其生活史中专门利用受胁迫或濒死树木的昆虫而言，在人工林或景观尺度上，环境容纳量 K 的升高通常是种植实践的直接后果。例如，在南半球，北美松树被广泛种植，其初始种植密度通常极高，每公顷可达 1,600 株。林冠郁闭几年后，这些树木开始争夺光照和地下资源，许多树木承受的胁迫水平不断上升。在没有 _Sirex noctilio_ 的情况下，大多数树木能够存活足够长的时间以供采伐和加工。然而，一旦 _Sirex noctilio_ 建立种群（几乎在南半球所有商业种植松树的地方都已发生），黄蜂种群就会在高密度纸浆林中急剧增长，因为林内有许多容易遭受黄蜂攻击的树木。此外，由于林分以相同的密度不断进行更新种植，新的林分会定期处于胁迫状态并容易遭到攻击。因此，即使树木被杀死，也没有负反馈来降低种群数量。在一个竞争更激烈、更复杂的模型中，可能存在一个逃逸阈值，正如南方松甲虫（SPB）的情况一样，超过该阈值，_Sirex noctilio_ 就能攻击并杀死更大、更健康的树木（Slippers et al. 2014）。在美国东部，_Sirex noctilio_ 于 2005 年被发现，随着黄蜂有效地攻击了过密的欧洲赤松林，其种群数量迅速增长（Ayres et al. 2014）。现在，这一资源已基本耗尽，黄蜂变得稀少且很难找到（Krivak-Tetley et al. 2021），尽管本土天敌和/或竞争者的抑制作用也可能发挥了一定作用。同样，在定期进行间伐以减少树木竞争的南半球用材林中，黄蜂也很少成为问题。环境容纳量的提高对种群动态的类似影响在众多经营管理的森林景观中显而易见（Örlander et al. 1997; Stenberg et al. 2010; Wainhouse et al. 2014）。类似于 _Sirex noctilio_ 在美国东部的兴衰似乎与过密松树的丰富度相吻合，其他入侵害虫也表现出典型的繁盛与萧条动态，这在很大程度上取决于资源的可用性。翡翠栗斑螟（即光肩星天牛/窄颊吉丁，此处指绿灰蝶或EAB）于 2002 年首次在北美密歇根州被发现（Herms and McCullough 2014）。尽管做出了大规模的检疫努力，该昆虫现在已经蔓延到至少 35 个州（截至 2021 年），据估计已经杀死了超过 10 亿株梣树（_Fraxinus_ spp.）。在这种情况下，北美本土的梣树对 EAB 似乎几乎没有自然抵抗力（Cipollini et al. 2011）。到达某地后，EAB 会侵染几乎所有可用的梣树，那些树干极细、没有足够的韧皮部面积来支持坑道形成的树木除外。因此，EAB 种群密度达到极其惊人的水平，而在杀死了所有可用的树木后随即崩溃。目前尚不清楚，随着少数逃过一劫的树木以及较细的树干生长并可供攻击时，这些种群是否会继续存在，还是在大多数梣树被杀死后 EAB 会在当地灭绝。在很大程度上，该大陆上梣树的命运取决于入侵扩散之后建立的长期、地方性平衡，并且也可能受到已经建立的一系列本土和引入天敌的影响。许多入侵昆虫也是如此，它们在到达后的高丰度更多地反映了瞬态动态，即在通往较低、稳定、长期平衡的道路上，对高度易感的树木或基因型进行“疯狂取食”。

在落叶松松毛虫（LBM）系统中，寄主植物的品质似乎会随着先前毛虫密度的变化而改变，这使其成为一种延迟反馈。落叶松是落叶针叶树。在给定年份遭受落叶危害的树木在随后几年中产生的叶片更短、更不易消化且蛋白质含量更低。在落叶后的 1 到 4 年内，落叶松叶片对 LBM 种群的营养价值降低。这对幼虫存活率和成虫繁殖力产生影响，进而决定了落叶后几年中的 R。这种反馈对该蛾类的生态学至关重要，因为它引入了二阶（滞后）动态，这在很大程度上可以解释种群波动。在这种情况下，与每种反馈机制相关的滞后时间长度也对 LBM 的动态行为至关重要；对食物品质的诱导效应可持续长达四年，而寄生率主要滞后 LBM 密度两年。

有趣的是，尽管 LBM 是常规暴发周期的经典例子，但其种群行为在 20世纪 80 年代左右发生了突然且莫名的改变，以至于这些暴发周期在近年来已经消失。利用过去 1,200 年的种群估计值进行的模拟研究清楚地表明了暴发中心如何随着温度的变化而定期上下山坡移动（Esper et al. 2007; Johnson et al. 2010）。最近的变暖将 LBM 种群增长的最适条件推到了寄主树木分布范围的边缘，从而缓和了丰度波动并扰乱了生态相互作用（即与天敌和竞争者的相互作用）。事实上，这是气候变化驱动的种群行为崩溃已知最强有力的例子之一（Esper et al. 2007; Johnson et al. 2010）。

#h3([5.3.3 杀树树皮小蠹])

众多杀树树皮小蠹物种也表现出暴发动态，但其机制似乎与周期性鳞翅目昆虫不同（Kausrud et al. 2011; Koricheva et al. 2012; Weed et al. 2015）。南方松甲虫（_Dendroctonus frontalis_；下文简称 SPB）是丰度大幅波动的昆虫的经典例子（图 5.6a）。深入研究 SPB 非常有价值，因为该昆虫的生物学和生态学许多方面都得到了非常详细的研究，这在很大程度上是因为它是美国东南部高产松林的主要害虫（Coulson and Klepzig 2011）。事实上，在全球不同地区有许多种树皮小蠹（象虫科 Curculionidae 下的小蠹亚科 Scolytinae）非常重要，尽管暴发物种只占全部小蠹虫区系的一小部分（参见第 10 章和第 11 章）。我们注意到，我们对“重要性”的感知（无论是生态学上的还是经济学上的）与物种暴发的倾向密切相关。种群数量增长至暴发状态的昆虫与森林经营高度相关，因为它们的影响在空间和时间上通常都很难预测，并且可能对某一资源造成局部或区域性的毁灭性破坏。图 5.6a 展示了 1958 年至 2015 年 SPB 虫害的丰度。尽管这种行为在树皮小蠹中并非独一无二，但 SPB 以其能够在松树上迅速大量聚集而闻名，这使它们能够耗尽树木的树脂防御并杀死健康、生长旺盛的树木。

#fig("5.6", [南方松大小蠹是世界上最具破坏性的森林害虫之一。这在很大程度上归因于其暴发的潜力，即大量甲虫群体攻击原本健康的树木，克服树脂防御并将其杀死，通常在几周内完成。子图描述了：1958–2016 年德克萨斯州南方松大小蠹“斑点”（甲虫致死树木的聚集区）丰度的年际波动 (a)；南方松大小蠹成虫（实际长度 = 2–4 mm；b）；“树脂管”，即树木为应对攻击而产生的树脂防御 (c)；活跃的南方松大小蠹斑点的航拍照片 (d)；如果不加管理，暴发可能导致的广泛南方松大小蠹损害 (e)。图片来源（由 forestry-images.com 提供）：(5.6b) UGA0013093：美国农业部林务局，Bugwood.org；(5.6c) UGA1929027：Tim Tigner，弗吉尼亚州林业部，Bugwood.org；(5.6d) UGA1510001：美国农业部林务局 - 第 8 区 - 南部，Bugwood.org；(5.6e) UGA0007064：Richard Spriggs，美国农业部林务局，Bugwood.org], [#figph("5.6")])

从空中可以观察到 SPB 的局部暴发，其特征是形成了甲虫“斑块”（spots），即数十至数百株死树或濒死松树的局部聚集，在绿色的树木/针叶海洋中呈现红色（Billings and Ward 1984）。为什么有些森林在某些年份有数千个 SPB 斑块，而在大多数森林的大多数年份里却为零？答案似乎在于一些有趣的种群动态行为，即 SPB 种群可以在两个不同的平衡点周围受到调控，并在不可预测的时间间隔内在它们之间切换（Martinson et al. 2012）。更具体地说，种群可以被调控在较低的“地方性”水平，在此水平下，它们不会攻击和杀死健康的树木，而是主要利用景观中密度较低的遭受雷击或其他胁迫的树木。最终，通过偶然的外源效应，它们超过了数值逃逸阈值（一个不稳定的平衡点），在此阈值之外，其确定性趋势是上升到较高的“流行”平衡点。图 5.7a 描绘了 SPB 所展现的这种替代稳定状态模型（Martinson et al. 2012; Weed et al. 2017）。该图解模型将两个稳定平衡点表示为实心黑点，将唯一的不稳定平衡点表示为空心圆（图 5.7a）。在逃逸阈值以下，种群往往保持在较低的地方性平衡附近；而在其以上，种群往往会“逃脱”较低的吸引子并上升到流行平衡。这两个吸引子的作用导致了丰度的双峰分布，其中低密度和高密度比作为过渡且罕见的中间密度更为常见（图 5.7b）。

这种动态行为令人满意，因为它近似于观察到的丰度分布。但是，是什么力量产生了这两个平衡点，又是什么解释了它们之间的切换？第一个问题相当于询问是什么驱动了较低丰度值、进而又驱动较高丰度值下的负密度制约。就 SPB 而言，较低的平衡似乎是由郭公虫 _Thanasimus dubius_ 的捕食以及来自其他树皮小蠹物种的竞争产生的（Martinson et al. 2012）。正反馈区域（对应于 R 对 N 的正斜率）产生了一个不稳定的平衡。该平衡被称为不稳定平衡，因为种群不会将其自身作为吸引子，低于此密度的种群往往会被拉向较低的吸引子，高于此密度的种群则会被拉向较高的吸引子。这个丰度值也可以被认为是一个“escape threshold”（逃逸阈值）。在该值之上，存在一系列丰度范围，在此范围内，随着有越来越多的个体加入对寄主树木的集群攻击，SPB 的繁殖成功率不断提高。在替代稳定状态之间进行切换，还要求对丰度产生重要的外源（与密度无关）影响。以 SPB 为例，这可能来自蓝变真菌（_Ophiostoma minus_）丰度的变化，该真菌是 SPB 的强力拮抗剂，其在树木内的丰度似乎很大程度上与 SPB 丰度无关（Hofstetter et al. 2006; Weed et al. 2017）。

#fig("5.7", [Martinson 等人 (2012) 为南方松大小蠹提出的假设性双重平衡或“交替吸引子”模型。子图 (a) 显示了 r 与 N 的函数，其中两个稳定平衡点（实心点）代表吸引子，并预测了种群将在其周围波动的两个不同丰度水平。它们之间存在一个不稳定平衡点（空心圆），起排斥子的作用。频率直方图 (b) 显示了预期丰度的两个不同峰值，这在概念上对应于观察到的甲虫种群行为，即倾向于在低（地方性）或高（流行性）丰度之间波动], [#figph("5.7")])

#h3([5.3.4 经营管理系统中的昆虫种群动态])

在一个日益全球化的世界中：（a）依赖使用少数几种树木的高密度、高产生产系统来满足日益增长的对纤维和燃料的本地、区域和全球需求；（b）非本土害虫正在自然林和人工林中积聚；（c）气候正在发生变化，导致地理分布范围发生位移和动态改变，可以高度预见的是，在未来几年里，治理有害昆虫（及病原体）将变得越来越重要。虽然上述 b 和 c 的结果通常很难预测，但向单作人工林的转变对昆虫种群的短期和长期影响产生了一般性的预测。也许最显著的事实是，将生态系统转变为单一树种的生产林往往会提高正在培育的树种潜在害虫的 K（专栏 5.1）。如果某种昆虫的 K 超过了经济损害阈值（害虫物种的定义之一），那么可能就需要进行主动防治。由于种群低于 K 时其自然趋势是向 K 增长，因此可以预期控制工作需要无限期地持续下去。与此同时，在这样高度经营的森林中，植物物种和景观的同质化往往也会降低传粉媒介、濒危物种、广食性天敌以及生物多样性其他组分的 K。这可能会导致灭绝风险升高，当种群丰度低于最低阈值时，种群往往会趋向灭绝，这种现象尤为明显。这种灭绝阈值的存在，或者更具体地说小种群倾向于归零的行为，被称为“Allee”效应（阿lee效应）。

阿利效应（Allee effects）是指某些种群在低种群密度下，其丰度（_N_）与人均增长率之间表现出正相关趋势的现象（Allee 1932）。这种正密度制约区域（在 R ∼ N 函数中斜率为正；图 5.8）可以通过一系列生态机制产生，包括合作行为（例如警戒哨兵、合作狩猎或对寄主树木的集群攻击）、寻找配偶，或逃避近交带来的负面影响，当种群规模较小时，所有这些机制都尤为重要（Liebhold and Tobin 2008）。在每种情况下，更高的种群密度都会导致对下一代的人均贡献增加。对于昆虫而言，当个体数量足以让捕食者有效地学习警戒信号时，具有警戒色的个体（有明亮或显眼的标记）会经历较低的捕食率（Sword 1999）。寻找配偶同样非常重要，这或许能在一定程度上解释孤雌生殖的、仅有雌性的物种或种系在入侵种群中过度代表的现象（Kanarek et al. 2015），这类入侵种群在引入时或引入后不久，往往经历极小的种群规模。事实上，针对_Lymantria dispar_的成功“减缓蔓延”（Slow the Spread）计划正是利用了阿利效应，利用了区域侵染前沿小而分散的种群中个体难以寻找配偶的困难。这些区域内密集的性信息素诱捕监测可以探测到初期的种群；随后可利用航空或地面喷洒将种群规模降低到接近或低于阿利阈值（空心圆；图 5.8），在此阈值以下，每个地方种群的自然趋势是走向灭绝（Liebhold and Tobin 2008, 2010）。

除了平衡丰度的变化外，预计种群行为还会对生境或群落的变化做出反应。例如，广谱天敌丰度的下降有时会加剧害虫问题，这不仅是因为失去了它们的抑制作用，还通过改变反馈系统产生种群周期。来自广谱天敌的直接负反馈的减弱，可能会增加来自专性天敌的延迟负反馈的相对重要性，从而可能导致种群波动加剧并

#fig("5.8", [密度制约种群增长函数，显示了低密度下的正密度制约区域，即 Allee 效应。较低的不稳定平衡点（空心圆）代表 Allee 阈值或灭绝阈值。低于此阈值的种群趋向于零丰度。超过 Allee 阈值的种群在此情况下由环境容纳量 (K；实心圆) 处的简单（负）密度制约进行调节], [#figph("5.8")])

可能诱发周期性或暴发性动态（Ruohomäki et al. 2000; Klemola et al. 2009）。有趣的是，为了生物防治而有意引入专性天敌原则上也可能会产生类似的效果，即加剧种群波动。然而，目前缺乏该现象的明确经验证据或实验证明（Myers 2018）。

最后，当害虫种群具有替代稳定状态（由不稳定平衡分隔的低丰度和高丰度状态，如上文针对南方松小蠹所解释的那样）时，有一个异常强有力的论据支持考虑主动抑制。在这种情况下，将丰度监测与当种群首次接近逃逸阈值时采取的偶尔抑制相结合，可以将潜在害虫维持在地方性流行水平（在此水平上它们受自然力调节）相当长的一段时间（Billings 2011）。相比之下，对具有自然周期性动态的种群进行主动抑制，从理论上讲会产生不良影响，即通过干预本会促使种群在没有人类干预的情况下下降的自然过程（即来自天敌的自上而下的压力），从而延长暴发阶段。

#h2([5.4 结论])

森林昆虫代表了种群生态学领域中研究最深入的一些生物，这至少部分归因于它们的经济和生态重要性，以及它们易于监测和/或易于进行丰度历史重建的特点。跨越数十年甚至数千年的时间序列的可用性，连同全面的机制研究（特别是在暴发性鳞翅目物种中），为预测奠定了坚实的基础，并由此衍生和检验了关键原则。在本章中，我们回顾了简单密度制约调节的一些基本模型，通过纳入滞后和非线性反馈，将这些思想扩展到包含更高的生态复杂性。我们展示了如何将随机变异概念化并整合到这些模型中，并讨论了一系列近似于现实世界丰度波动的合理模型行为。通过案例研究和实例，我们探讨了森林昆虫种群动态的主导生态驱动因素，包括与寄主植物的相互作用，尤其是很大程度上驱动许多森林鳞翅目物种周期性动态的专性天敌。我们考虑了多重平衡模型或“替代状态”模型，这些模型有效地近似了南方松小蠹的动态，并探讨了当种群较小时正密度制约（阿利效应）的作用和功能形式。最后，我们探讨了如何在高度管理的系统（如高产、高密度的单作人工林环境）以及“天真”的生态系统中将种群调节概念化，在这些生态系统中，昆虫和树木在具有很少协同进化历史的新颖条件下相互作用，这通常是生物入侵的结果。尽管这一概述反映了该领域已经相当成熟的许多基本信条，但鉴于复杂、多变且不断变化的环境，跨时间和空间对昆虫进行准确预测对于森林管理者和种群生态学家来说仍然是一个重大挑战。

#refs-heading()

#refs-list((
  [Abbott KC, Dwyer G (2008) Using mechanistic models to understand synchrony in forest insect populations: the North American gypsy moth as a case study. Am Nat 172(5):613–624. https:// doi.org/10.1086/591679],
  [Allee W (1932) Animal aggregations: a study in general sociology. University of Chicago Press, Chicago],
  [Allstadt AJ, Haynes KJ, Liebhold AM, Johnson DM (2013) Long-term shifts in the cyclicity of outbreaks of a forest-defoliating insect. Oecologia 172(1):141–151. https://doi.org/10.1007/s00 442-012-2474-x],
  [Aukema B, Carroll A, Zhu J, Raffa K, Sickley T, Taylor S (2006) Landscape level analysis of mountain pine beetle in British Columbia, Canada: spatiotemporal development and spatial synchrony within the present outbreak. Ecography 29(3):427–441],
  [Ayres MP, Pena R, Lombardo JA, Lombardero MJ (2014) Host use patterns by the European woodwasp, Sirex noctilio, in its native and invaded range. PLoS One 9(3):e90321. https://doi.org/ 10.1371/journal.pone.0090321],
  [Baltensweiler W, Benz G, Bovey P, Delucchi V (1977) Dynamics of larch bud moth populations. Annu Rev Entomol 22:79–100. https://doi.org/10.1146/annurev.en.22.010177.000455],
  [Baltensweiler W, Fischlin A (1988) The larch budmoth in the Alps. In: Berryman AA (ed) Dynamics of forest insect populations: patterns, causes, implications. Plenum Press, New York, pp 331–351],
  [Behmer ST (2009) Insect herbivore nutrient regulation. Annu Rev Entomol 54:165–187. https:// doi.org/10.1146/annurev.ento.54.110807.090537],
  [Berryman A (1987) The theory and classification of outbreaks. In: Barbosa P, Schultz JC (eds.), Insect outbreaks. Academic Press, San Diego, California, USA],
  [Berryman AA (1999). Principles of population dynamics and their application. Stanley Thornes, Cheltenham, U.K],
  [Billings RF (2011). Mechanical control of Southern pine beetle infestations. In: Coulson R, Klepzig KD (eds.), Southern Pine Beetle II, General Technical Report SRS-140 pp 399–413, Asheville, NC: U.S. Forest Service Southern Research Station],
  [Billings RF, Ward JD, (1984) How to conduct a southern pine beetle aerial detection survey. Circular 267, Texas Forest Service (USA).],
  [Brännström Å, Sumpter DJ (2005) The role of competition and clustering in population dynamics. Proc Biol Sci 272(1576):2065–2072. https://doi.org/10.1098/rspb.2005.3185],
  [Bryant J, Chapin F, Klein D (1983) Carbon nutrient balance of boreal plants in relation to vertebrate herbivory. Oikos 40(3):357–368],
  [Cipollini D, Wang Q, Whitehill JGA, Powell JR, Bonello P, Herms DA (2011) Distinguishing defensive characteristics in the phloem of ash species resistant and susceptible to Emerald ash borer. J Chem Ecol 37(5):450–459. https://doi.org/10.1007/s10886-011-9954-z],
  [Coulson RN, Klepzig K (2011) Southern Pine Beetle II, General Technical Report SRS-140. Asheville, NC: U.S. Department of Agriculture Forest Service, Southern Research Station, p. 512 Retrieved from https://www.fs.usda.gov/treesearch/pubs/39017],
  [Elton, C., & Nicholson, M. (2007). The ten-year cycle in numbers of the lynx in Canada. 1–30.],
  [Esper J, Büntgen U, Frank D, Nievergelt D, Liebhold A (2007) 1200 years of regular outbreaks in alpine insects. Proceedings of the Royal Society B: Biol Sci 274(1610):671],
  [Forchhammer MC, Schmidt NM, Hoye TT, Berg TB, Hendrichsen DK, Post E (2008) Population dynamical responses to climate change. In: Advances in ecological research, Vol 40. Elsevier, pp 391–419],
  [Garnas JR, Hurley BP, Slippers B, Wingfield MJ (2012) Biological control of forest plantation pests in an interconnected world requires greater international focus. Int J Pest Manag 58(3):211–223. https://doi.org/10.1080/09670874.2012.698764],
  [Ginzburg L, Taneyhill D (1994) Population cycles of forest Lepidoptera—a maternal effect hypothesis. J Anim Ecol 63(1):79–92],
  [Gotelli NJ (2008) A primer of ecology (4th ed.). Sinauer Associates, Sunderland, Mass],
  [Hastings A, Hom CL, Ellner S, Turchin P, Godfray HCJ (1993) Chaos in ecology—is mother-nature a strange attractor. Annu Rev Ecol Syst 24:1–33. https://doi.org/10.1146/annurev.es.24.110193. 000245],
  [Herms DA, McCullough DG (2014) Emerald ash borer invasion of North America: History, biology, ecology, impacts, and management. Annu Rev Entomol 59:13–30. https://doi.org/10.1146/ann urev-ento-011613-162051],
  [Hofstetter RW, Cronin JT, Klepzig KD, Moser JC, Ayres MP (2006) Antagonisms, mutualisms and commensalisms affect outbreak dynamics of the Southern pine beetle. Oecologia 147(4):679–691. https://doi.org/10.1007/s00442-005-0312-0],
  [Hunter MD, Price PW (1998) Cycles in insect populations: Delayed density dependence or exogenous driving variables? Ecol Entomol 23:216–222],
  [Hurley BP, Garnas J, Wingfield MJ, Branco M, Richardson DM, Slippers B (2016) Increasing numbers and intercontinental spread of invasive insects on eucalypts. Biol Invasions 18(4):921–933. https://doi.org/10.1007/s10530-016-1081-x],
  [Isaev AS, Soukhovolsky VG, Tarasova OV, Palnikova EN, Kovalev AV (2017) Forest insect population dynamics, outbreaks, and global warming effects. Scrivener Publishing, Beverly, MA],
  [Iyengar SV, Balakrishnan J, Kurths J (2016) Impact of climate change on larch budmoth cyclic outbreaks. Sci Rep 6:1–8. https://doi.org/10.1038/srep27845],
  [Johnson DM, Büntgen U, Frank DC, Kausrud K, Haynes KJ, Liebhold AM, Esper J, Stenseth NC (2010) Climatic warming disrupts recurrent alpine insect outbreaks. Proceedings of the national academy of sciences USA 107(47):20576–20581. https://doi.org/10.1073/pnas.1010270107],
  [Kanarek AR, Webb CT, Barfield M, Holt RD (2015) Overcoming Allee effects through evolutionary, genetic, and demographic rescue. J Biol Dyn 9:15–33. https://doi.org/10.1080/17513758.2014. 978399],
  [Kausrud KL, Grégoire JC, Skarpaas O, Erbilgin N, Gilbert M, Økland B, Stenseth NC (2011) Trees wanted—dead or alive! Host selection and population dynamics in tree-killing bark beetles. PLoS One 6(5):e18274. https://doi.org/10.1371/journal.pone.0018274.t001],
  [Kendall B, Prendergast J, Bjornstad ON (1998) The macroecology of population dynamics: taxonomic and biogeographic patterns in population cycles. Ecol Lett 1(3):160–164],
  [Klemola N, Heisswolf A, Ammunet T, Ruohomaki K, Klemola T (2009) Reversed impacts by specialist parasitoids and generalist predators may explain a phase lag in moth cycles: a novel hypothesis and preliminary field tests. Ann Zool Fenn 46(5):380–393],
  [Koricheva, J., Klapwijk, M. J., & Björkman, C. (2012). Life history traits and host plant use in defoliators and bark beetles: implications for population dynamics. In insect outbreaks revisited, pp 175–196 John Wiley & Sons, Ltd],
  [Krivak-Tetley FE, Lantschner MV, Lombardero GJR, Hurley BP, Villacide JM, Slippers B, Corley JC, Liebhold AM, Ayres MP (2021) Aggressive tree killer or natural thinning agent? Assessing the impacts of a globally important forest insect. For Ecol Manage 483:118728],
  [Kurz W, Dymond C, Stinson G, Rampley G, Neilson E, Carroll A, Ebata T, Safranyik L (2008) Mountain pine beetle and forest carbon feedback to climate change. Nature 452(7190):987–990],
  [Liebhold A, Kamata N (2000) Are population cycles and spatial synchrony a universal characteristic of forest insect populations? Popul Ecol 42(3):205–209],
  [Liebhold A, Tobin P (2008) Population ecology of insect invasions and their management. Annu Rev Entomol 53:387–408],
  [Liebhold A, Tobin P (2010) Exploiting the achilles heels of pest invasions: Allee effects, stratified dispersal and management of forest insect establishment and spread. NZ J Forest Sci 40:S25–S33],
  [Martinson SJ, Ylioja T, Sullivan BT, Billings RF, Ayres MP (2012) Alternate attractors in the population dynamics of a tree-killing bark beetle. Popul Ecol 55(1):95–106. https://doi.org/10. 1007/s10144-012-0357-y],
  [May R (1976) Simple mathematical models with very complicated dynamics. Nature 261(5560):459–467],
  [May R, McLean AR (2007) Theoretical ecology: principles and applications. OUP Oxford, Oxford, UK],
  [Montoro Girona M, Navarro L, Morin H (2018) A secret hidden in the sediments: Lepidoptera scales. Front Ecol Evol 6. https://doi.org/10.3389/fevo.2018.00002],
  [Myers JH (1988) Can a general hypothesis explain population cycles of forest Lepidoptera? Adv Ecol Res 18:179–242. https://doi.org/10.1016/s0065-2504(08)60181-6],
  [Myers JH (2018) Population cycles: Generalities, exceptions and remaining mysteries. Proc Biol Sci, 285(1875). https://doi.org/10.1098/rspb.2017.2841],
  [Myers JH, Cory JS (2013) Population cycles in forest Lepidoptera revisited. Annu Rev Ecol Evol Syst 44:565–592. https://doi.org/10.1146/annurev-ecolsys-110512-135858],
  [Navarro L, Harvey AE, Ali A, Bergeron Y, Morin H (2018) A Holocene landscape dynamic multiproxy reconstruction: how do interactions between fire and insect outbreaks shape an ecosystem over long time scales? PLoS One 13(10):e0204316. https://doi.org/10.1371/journal.pone.020 4316],
  [Nicholson AJ (1954) An outline of the dynamics of animal populations. Aust J Zool 2(1):9–65. https://doi.org/10.1071/Zo9540009],
  [Örlander G, Nilsson U, Nordlander G (1997) Pine weevil abundance on clear-cuttings of different ages: A 6-year study using pitfall traps. Scand J for Res 12(3):225–240. https://doi.org/10.1080/ 02827589709355405],
  [Post E, Stenseth NC, Peterson RO, Vucetich JA, Ellis AM (2002) Phase dependence and population cycles in a large-mammal predator-prey system. Ecology 83(11):2997–3002],
  [Price PW (2011) Insect ecology: Behavior, populations and communities. Cambridge University Press, Cambridge],
  [Pureswaran DS, Johns R, Heard SB, Quiring D (2016) Paradigms in Eastern spruce budworm (Lepidoptera: Tortricidae) population ecology: a century of debate. Environ Entomol 45(6):1–10. https://doi.org/10.1093/ee/nvw103],
  [Reed DE, Ewers BE, Pendall E (2014) Impact of mountain pine beetle induced mortality on forest carbon and water fluxes. Environ Res Lett, 9(10). doi:https://doi.org/10.1088/1748-9326/9/10/ 105004],
  [Ricker WE (1954) Stock and recruitment. J Fish Res Board Can 11(5):559–623. https://doi.org/10. 1139/f54-039],
  [Rieske LK, Raffa KF (1990) Dispersal patterns and mark-and-recapture estimates of two pine root weevil species, Hylobius pales and Pachylobius picivorus (Coleoptera: Curculionidae). Christmas Tree Plantations. Environ Entomol 19(6):1829–1836. https://doi.org/10.1093/ee/19.6.1829],
  [Roland J (2007) After the decline: what maintains low winter moth density after successful biological control? J Anim Ecol 63:392–398],
  [Royama T (1977) Population persistence and density dependence. Ecol Monogr 47(1):1–35],
  [Royama T (1992) Analytical population dynamics (1st. ed.). Chapman & Hall, London, New York],
  [Ruohomäki K, Tanhuanpää M, Ayres MP, Kaitaniemi P, Tammaru T, Haukioja E (2000) Causes of cyclicity of Epirrita autumnata (Lepidoptera, Geometridae): grandiose theory and tedious practice. Popul Ecol 42:211–223],
  [Schroeder LM (1987) Attraction of the bark beetle Tomicus piniperda to Scots pine trees in relation to tree vigor and attack density. Entomology Experimentalis Et Applicata. 44:53–58],
  [Slippers B, Hurley BP, Wingfield MJ (2014) Sirex woodwasp: a model for evolving management paradigms of invasive forest pests. Annu Rev Entomol. https://doi.org/10.1146/annurev-ento-010 814-021118],
  [Sonia S, Morin H, Krause C (2011) Long-term spruce budworm outbreak dynamics reconstructed from subfossil trees. J Quat Sci 26(7):734–738. https://doi.org/10.1002/jqs.1492],
  [Speight MR, Hunter MD, Watt AD, Southwood SR (1999) Ecology of insects: concepts and applications: Wiley-Blackwell.],
  [Stenberg JA, Lehrman A, Björkman C (2010) Uncoupling direct and indirect plant defences: novel opportunities for improving crop security in willow plantations. Agr Ecosyst Environ 139(4):528–533. https://doi.org/10.1016/j.agee.2010.09.013],
  [Stenseth NC (1999) Population cycles in voles and lemmings: density dependence and phase dependence in a stochastic world. Oikos 87(3):427–461],
  [Stenseth NC, Chan KS, Tong H, Boonstra R, Boutin S, Krebs CJ, Post E, O’Donoghue M, Yoccoz NG, Forchhammer MC, Hurrell JW (1999) Common dynamic structure of Canada lynx populations within three climatic regions. Science 285(5430):1071–1073],
  [Strauss S (2001) Benefits and risks of biotic exchange between Eucalyptus plantations and native Australian forests. Austral Ecol 26(5):447–457],
  [Sword GA (1999) Density-dependent warning coloration. Nature 397(6716):217–217. https://doi. org/10.1038/16609],
  [Tenow O, Nilssen AC, Bylund H, Pettersson R, Battisti A, Bohn U, Caroulle F, Ciornei C, Csoka G, Delb H, De Prins W, Glavendekic M, Gninenko YI, Hrasovec B, Matosevic D, Meshkova V, Moraal L, Netoiu C, Pajares J, Rubtsov V, Tomescu R, Utkina I (2013) Geometrid outbreak waves travel across Europe. J Anim Ecol 82(1):84–95. https://doi.org/10.1111/j.1365-2656.2012. 02023.x],
  [Trotter RT, Cobb NS, Whitham TG (2002) Herbivory, plant resistance, and climate in the tree ring record: interactions distort climatic reconstructions. Proc Natl Acad Sci 99(15):10197–10202. https://doi.org/10.1073/pnas.152030399],
  [Turchin P (2003) Complex population dynamics: a theoretical/empirical synthesis. Princeton University Press, Princeton, N.J],
  [Turchin P, Taylor A (1992) Complex dynamics in ecological time-series. Ecology 73(1):289–305],
  [Vandermeer JH, Goldberg DE (2013) Population ecology: first principles (Second, edition. Princeton University Press, Princeton],
  [Varley G, Gradwell G, Hassell M (1974) Insect population ecology: an analytical approach],
  [Wainhouse D, Inward DJG, Morgan G (2014) Modelling geographical variation in voltinism of Hylobius abietis under climate change and implications for management. Agric for Entomol 16(2):136–146. https://doi.org/10.1111/afe.12043],
  [Weed AS, Ayres MP, Bentz BJ (2015) Chapter 4 - Population dynamics of bark beetles. In: Hofstetter FEVW (ed) Bark Beetles. Academic Press, San Diego, pp 157–176],
  [Weed AS, Ayres MP, Liebhold AM, Billings RF (2017) Spatio-temporal dynamics of a tree-killing beetle and its predator. Ecography 40(1):221–234. https://doi.org/10.1111/ecog.02046],
  [Williams DW, Long RP, Wargo PM, Liebhold A (2000) Effects of climate change on forest insect and disease outbreaks. Responses of Northern U.S. Forests to Environmental Change. Ecol Stud 139:455–494],
  [Wingfield MJ, Garnas JR, Hajek A, Hurley BP, De Beer ZW, Taerum SJ (2016) Novel and coevolved associations between insects and microorganisms as drivers of forest pestilence. Biol Invasions 18(4):1045–1056. https://doi.org/10.1007/s10530-016-1084-7],
))

#oa-box()
