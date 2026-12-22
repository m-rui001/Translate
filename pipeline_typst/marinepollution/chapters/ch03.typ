#import "../template.typ": *

= 第 3 章　生物体与群落响应的评估
#author-line[阿曼达·赖切尔特-布鲁塞特、佩里·L·豪、安东尼·A·查里顿和迈克尔·圣·J·沃恩]

== 缩略语与缩写

ANOVA 方差分析 AF 评估因子 EC50 对 50% 的测试群体造成测量到的负面影响的毒物浓度 EC10 对 10% 的测试群体造成测量到的负面影响的毒物浓度 EDA 效果导向分析 HC1 对 1% 的物种有害浓度。相当于 5% 物种的 PC99 HC5 有害浓度。相当于 PC95 LC50 导致测试群体 50% 死亡率的毒物浓度 LOE 证据线 NOEC 无观察到效应浓度 PC99 99% 物种的保护浓度 PC95 95% 物种的保护浓度 POPs 持久性有机污染物 QSAR 定量构效关系 SF 安全系数 SSD 物种敏感性分布 TIE 毒性鉴定评估 US EPA 美国环境保护局 WET 整体废水毒性测试 WOE 证据权重

== 3.1 引言

环境中的许多化学物质天然源自植物、石油或岩石中的矿物质中的化合物。然而，它们的化学成分、浓度和在环境中的分布已被人类改变，这通常是经济激励（例如采矿）的结果。其他化学品是合成的，在实验室生产，并为特定用途而制造。这些人造化学品被称为异生物质，包括一些肥料、农药、染料、人造石油产品、个人护理产品和药品。所有天然和合成化学品的共同点是它们具有潜在毒性，并且可能来自较小的地理区域或数量有限的来源。然后，这些化学物质通过自然和人为活动在环境中重新分布，生物体可能有意或无意地接触到它们。一些暴露的物种，实际上是一些个体，会比其他物种更敏感，这可能会导致种群水平的不利影响。当敏感物种是特定生态系统的关键或基础物种，或者足够多的物种受到影响时，这可能会改变暴露群落的结构和功能，从而在生态系统层面产生连锁效应（图3.1）。

== 3.2 生态毒理学

由于需要了解化学品对生物体的影响，生物体毒性测试自 20 世纪 40 年代以来一直在发展（Cairns Jr 和 Niederlehner 1994）。其在环境监测中的应用增长迅速（例如Auffan et al. 2014）。事实上，生态毒理学这一术语（该研究领域现在称为生态毒理学）是由 René Truhaut 于 1969 年首次使用，并对其进行了定义。

» “作为一门描述各种毒性作用的科学

对生物体，特别是对生态系统内的人口和社区的影响”

生态毒理学是一门多学科科学，结合了化学、生物学、生态学、药理学、流行病学，当然还有毒理学。它旨在了解和预测化学品对生物体和生态系统的影响，并作为一个学科领域不断发展（Sánchez-Bayo 等，2011）。污染研究使用生态毒理学作为工具来记录已知浓度的污染物对生物体的影响（Phillips 1977；Chapman 和 Long 1983）并补充传统的污染物浓度数据。

生态毒理学用于风险评估的多线证据 (LOE) 方法。这意味着您使用多个信息源来支持和了解风险。生态毒理学实验通常在受控条件下的实验室中进行，本章提供了指导

#fig("3.1", image("../figures/fig3.1.jpg"), [化学品进入生物系统的运输。化学品来自某个来源，并通过空气、水和土壤/沉积物运动在非生物环境中分布。通过这个过程，生物体暴露于化学品，并且它们也成为分配过程的一部分。科学家利用生态毒理学实验（另请参见图 3.3）通过中生态系统和其他多物种评估来测试生物体水平和生态系统水平的暴露影响。图片来源：A. Reichelt-Brushett 与 Biorender.com])

这些实验是如何进行的。虽然所得信息因与环境条件缺乏相关性而受到限制，但它为比较评估提供了重要的标准方法，以帮助了解不同物种的相对敏感性和化学品的相对毒性。毒性测试的标准方法在 第 3.2.3 节中进行了解释。在更相关的环境条件下进行评估的非实验室方法将在 第 3.6.1 节中讨论。

生态毒理学的扩展，利用毒性数据开发物种敏感性分布（SSD）

一系列物种和分类群（详细信息请参见 第 3.4 节）增加了实验室毒性结果的生态相关性。 SSD 中使用的物种数量和多样性越多，预测保护任何选定物种百分比的浓度的信心就越大（参见 第 3.4 节）。通过生态毒理学评估更好地了解生态相互作用的另一种方法是在现场或实验室进行微观或中观层面的研究（专栏 3.1）。

#boxhead[专栏 3.1　。生态毒理学中的微观世界和中观世界研究]

使用高度受控的单一物种实验室毒性测试评估毒性有很多好处。严格控制的测试条件（例如温度、光周期、污染物分散、浓度等）可隔离选定的污染物（或多种污染物）作为任何毒性作用的原因。然而，使用封闭实验生态系统（微观世界和中观世界）的生态毒理学实验为环境中污染物的影响提供了更加生态相关的理解。它们还可以与单物种测试一起用作证据。

微观世界与标准毒性测试类似，通常在实验室的小型实验容器中进行。主要区别在于微观世界研究涉及将众多相互作用的物种暴露于污染物，而不是单一物种。这可以深入了解具有更高（且更现实）水平的生物组织和相互作用的环境中的污染物影响。例如，一个物种可能不会直接受到污染物的影响，但会因摄入吸收了污染物的生物体而受到影响。或者，一个物种可能不会直接受到影响，但其种群可能会因失去另一种食物供应的捕食者而大量减少（即另一个猎物物种的种群已受到污染物的影响）。

中宇宙与微观宇宙相似，但通常（尽管并非总是）在现场进行，并且规模要大得多。中生态实验结合了对污染物毒性的自然非生物效应（即污染物暴露于自然环境中）。中宇宙是科学家在自然生态系统中“复制”污染物影响的最接近的方法，而无需故意将污染物分布到环境中。然而，它们通常受到成本和物流的限制，限制了重复和交互的数量，从而限制了统计置信度。

=== 3.2.1 生态毒理学一般原理

生态毒理学家遵循四个一般原则，包括以下内容： 5 你只能找到你想要的东西——毒性测试只能提供有针对性的具体信息。例如，仅测量感兴趣的污染物和响应，尽管可能存在其他污染物并且可能发生其他响应。这在新出现的污染物激增以及需要开发更灵敏和与生态相关的测试方法的背景下尤其重要。 5 剂量决定毒物——沉积物和水生毒性试验只能得出有效浓度，而不能得出剂量。由于多种暴露途径，包括摄入（在食物、水、颗粒物和沉积物中）以及从水或沉积物中直接吸收，污染物的消耗（剂量）通常无法量化。不同类型暴露的影响因生物体（例如行为、生理、生命阶段等）、污染物（例如不同物质可能溶解、与沉积物或悬浮颗粒结合等）以及环境条件（例如物理化学、水文过程等）而异。例如，在给定的环境中，不同物种（或同一物种的生命阶段）由于其不同的摄食行为、偏好的食物来源以及解毒和净化能力，可能会接触到截然不同浓度和类型的污染物。此处考虑生物有效性非常重要，因为如果物质不具有生物有效性，则高浓度的水溶液并不能确定毒性。 5 毒性只能通过活体材料（例如生物体、细胞系或酶）来测量。然而，定量结构-活性关系（QSAR）和定量活性-活性关系（QAAR）等模型可用于预测潜在的毒理学效应。在 QSAR 中，化学品的结构特征用于预测化学品的毒性（活性），而无需毒性数据。

相反，在 QAAR 中，化学品对一种生物体的毒性（活性）用于预测对另一种物种的毒性。

证据权重 包含 LOE 的证据权重 (WOE) 方法长期以来一直在法律体系中使用。这是一个广义的术语，仅仅意味着将多个证据一起考虑，而不是根据单个证据做出决定（Chapman 等，2002）。法院判决应使用 WOE 方法，而不是依赖单一 LOE，以提供排除合理怀疑的证据。根据美国联邦证据规则（Annas 1994、1999），法院法官必须考虑以下因素： 5 实验研究中使用的假设是否可检验或可证伪； 5 相关技术/理论是否经过同行评审并发表； 5 方法中的潜在错误率； 5 如果该理论或方法被普遍接受（与上面的点类似）。

最近，WOE 方法已用于生态毒理学风险评估，并由多个 LOE 确定。 LOE可能包括实验（例如毒性测试、污染物特征）和观察（例如现场评估、生理生物标志物）数据，每个数据都有其质量（例如是否使用了适当的方法和分析）和程度（例如短期/长期、局部/区域/全球规模）评估。定性 LOE 也可以在 WOE 中考虑（例如最佳专业判断），以帮助根据各种 LOE 预测生态风险（例如 Suter II 2016）。

=== 3.2.2 毒性影响因素

化学物质的浓度是影响其毒性的最明显因素之一。您可能听过帕拉塞尔苏斯（Paracelsus，1493-1541）的历史名言，他表示：

» 所有物质都是毒药；没有一个不是

毒。正确的剂量可以区分毒药和药物。

然而，许多其他环境、生理、生物和化学因素也会影响化学品的毒性（例如 Charition 等，2010a；de Almeida Rodrigues 等，2022）。更具体地说： 5 温度——许多物质的毒性随温度的不同而不同，但是，对于较高或较低的温度是否会引起较高的毒性，并没有一般规则。例如，某些金属在热带海洋生态系统中的毒性比在温带或极地地区的毒性更大，而对于其他金属来说，情况正好相反（Chapman 等，2006）。这使得从不同气候区域推断毒性数据变得不可靠。这是加拿大和美国等一些国家要求使用特有物种毒性数据的原因之一。这种方法对于北美和欧洲国家是可行的，因为毒性测试中使用的大多数测试生物体都来自这些地区。然而，在人口较少、气候不同和/或生态系统和物种不同的其他国家，这种方法在逻辑上是不可能的，而必须依赖使用非特有物种生成的毒性数据。 5 pH——影响金属等污染物的溶解度，从而影响其生物有效性。一般来说，pH值降低会增加金属的毒性，因为它们的生物有效性更高。由于海水经过缓冲，因此能够抵抗 pH 值的变化（在一定程度上）。 5 盐度——可以通过降低化学品的水溶性或改变其化学形式来降低化学品的毒性，尽管这取决于其他竞争物质（例如溶解的有机化合物）的类型和浓度（例如 Hall 和 Anderson 2008）。 5 悬浮沉积物——可能会增加毒性（例如，通过为污染物提供结合表面，允许某些生物体吸收污染物），但也可以降低毒性（例如，通过降低疏水性化学品对水生生物的生物有效性）。这很大程度上取决于污染物的类型和沉积物的类型。悬浮沉积物本身也可能成为压力源。 5 溶解有机碳——可以通过降低化学品的水溶性及其穿过膜的能力或生物有效性来降低毒性。 5 先前的暴露/耐药性——物种的种群或品系可能会对毒物产生耐药性，因此一个物种内可能存在相当大的敏感性差异。例如，金属浓度自然升高的地区的物种可能对这些金属更加耐受。

5 生物体生命阶段——通常，早期和最古老的生命阶段对化学品的有害影响最敏感。 5 暴露持续时间——一般来说，与短时间暴露后测得的相同效果相比，较长时间的暴露在较低浓度的毒物下会产生不利影响。

=== 3.2.3 规划生态毒理学实验的考虑因素

实验程序 与所有科学实验一样，生态毒理学需要严格遵守实验方案，包括重复、质量控制、统计分析和结果解释。化学品毒性的评估通常从测距仪测试开始。这些测试的目的是确定化学品的广泛浓度范围，包括无影响到 100% 影响。例如，测距仪测试可能包括测试化学品的浓度，包括 0（对照）、0.001、0.01、0.1 和 1.0 mg/L。使用适当的分析设备测量化学品的数量或浓度非常重要。如果未测量，则将其定义为标称浓度。一般来说，只有测量浓度的研究才能在科学文献中发表。一旦通过测距仪测试确定了相关的 EC50（对 50% 测试人群造成测量到的负面影响的毒物浓度）或 LC50（对测试人群造成 50% 死亡率的毒物浓度），则使用诱导预定毒理学反应（终点）的浓度附近更严格范围内的浓度完成最终测试。图 3.2 显示了静态系统中复制的基本方法，并强调每个复制完全独立于其他复制，目的是避免伪复制（例如，每个测试浓度的单个容器中存在许多生物体）。在整个测试过程中记录毒性测试中所用介质的关键物理化学参数（例如溶解氧含量、温度、pH 值和水硬度）非常重要。该信息很重要，因为这些参数可能会影响相关化学品的形态或行为以及随后的毒性，或者本身会产生毒性作用。不希望将水质下降的额外压力源与感兴趣的化学压力源结合使用，除非实验是专门设计来测试多个压力源的影响的。

实验室毒性试验可以是静态的（不更新测试溶液）、半静态或静态更新（在设定的时间更新测试溶液，例如测试期间每 24 或 48 小时更新）或流动（在测试期间不断更新测试溶液）。

#fig("3.2", image("../figures/fig3.2.jpg"), [重复的最终生态毒理学测试的典型实验设计。有六种处理，包括一个对照（浓度，μg/L，是测试容器中的数字），每个处理有五个重复。每个测试室中放置固定数量的测试生物体。每个浓度的重复品随机放置在测试室或培养箱中。生物效应将在设定的时间间隔（例如0、2、24、48、72和96小时）测定。然后对这些数据进行统计分析，并确定引起一定程度的生物效应的浓度。图片：A. Reichelt-Brushett 使用 Biorender.com])

测试）。静态系统需要简单的设备并且具有成本效益，但是，由于测试期间污染物浓度的变化，它们有可能提供不准确的结果，污染物可能被测试生物体吸收和代谢，或者挥发、降解和/或吸附到测试容器上。半静态和流通式测试系统的优点在于，它们可以保持更一致的化学浓度，并最大限度地减少测试容器中食物、粪便、废物（例如氨）、藻类等的积累，这些积累可能会影响结果。如果维护得当，流通测试可以提供最一致的化学浓度。另一种类型的毒性测试称为脉冲暴露，顾名思义，将生物体暴露于污染物负荷的脉冲中。这种方法模仿了您可能期望从降雨和径流事件中看到的暴露状况。

测试终点 理想情况下，标准化毒性测试应具有明确定义、易于量化的终点（生物效应），不需要特别高水平的专业知识来测量和解释。重要的是，需要考虑暴露的持续时间，有两个主要术语来描述这一点。急性毒性

测试是短期测试，用于测量暴露于相对高浓度化学品的致死或亚致死影响。被视为短期的持续时间取决于测试生物体的寿命。例如，持续时间长达 96 小时的测试通常被认为是急性的；然而，许多微生物（例如藻类）的细胞数量在这段时间内翻倍数倍，因此 96 小时对于这些物种来说是一个长期或更长时间的暴露期。慢性毒性测试是长期的，通常涵盖测试生物体生命周期的很长一段时间——通常超过生物体寿命的 10% (Newman 2010)。终点包括亚致死效应（例如繁殖、生长、种群增长率和固定）和致死效应。

致死性是最基本的测试终点，在给定的暴露时间后确定测试生物体是死亡还是存活，并根据测试数据计算中位致死浓度（即 LC50）。虽然致死终点与鱼类死亡或暴露于高化学浓度有关，但它们对于得出旨在保护生态系统的形式和功能的毒物限量并不理想（请参阅第3.4节）。

亚致死毒性终点评估污染物对特定生命阶段的影响，可能更短（例如海胆受精 1 小时）或更长（例如 1 小时海胆受精）。

7 天的鱼生长）比急性致死测试。使用这些终点的测试可以估计效应浓度（EC 值，例如 EC50）而不是致死浓度（LC 值）。用于海洋物种的传统亚致死终点包括以下内容： 5 生长（例如藻类、幼鱼和成鱼）； 5 发芽（例如藻类）； 5 施肥（如海胆）； 5 早期生命阶段发育（例如牡蛎、贻贝、扇贝的幼虫发育）；和 5 种行为（例如鱼类不平衡）。

大量的研究工作已经（并将继续）致力于开发和标准化具有生态相关亚致死终点的新毒性测试。完善的新测试终点示例包括以下内容： 5 种行为（例如珊瑚幼虫的运动性 \[Reichelt-Brushett 和 Harrison，2004 年\] 和鱼类的运动行为 \[Harayashiki 等，2019 年\]）； 5 生理学（例如心率、神经毒性和活性化学物质的产生）； 5 发育（例如物种特异性幼虫/幼虫发育、幼虫畸形率、心率、自发运动、尾长、酶活性、生物标记基因和植物根伸长\[Howe et al. 2014, Zhu et al. 2014, Rodriguez-Ruiz et al. 2014, van Dam et al. 2016\]） 5 繁殖种群增长（例如无性繁殖率和藻类生物量变化）； 5 光合作用（例如藻类、植物和珊瑚等共生生物）。

沉积物毒性 沉积物是许多污染物的储存库，对于某些污染物，特别是疏水性污染物，沉积物中的浓度可能比上覆水域中的浓度高几个数量级。生态毒理学家最感兴趣的沉积物中的金属和有机污染物是那些可被暴露于沉积物和/或沉积物孔隙水的生物体吸收（即它们是生物可利用的）的污染物。水生沉积物中污染物的存在可能会引起底栖（沉积物栖息）生物和底栖动物（例如虾、某些鱼类）的毒性反应，并且悬浮沉积物会干扰滤食性物种，例如双壳类软体动物。大多数毒性作用是由溶解在沉积物间隙水中的有毒物质引起的，因为动物鳃是毒性作用的主要部位，尽管有毒物质可以通过摄入食物和沉积物进行生物累积。此外，生物体通过取食沉积物、挖洞和生物扰动与沉积物的相互作用也可能改变当地的物理化学条件并改变污染物的可用性和/或毒性（例如通过消化酸改变pH值和通过粘液分泌进行有机络合）（McConchie和Lawrence 1991；Han等1996；Luoma 1996；Reichelt-Brushett和McOrist 2003）。沉积物毒性评估具有挑战性，因为很难定义暴露/剂量，并且不同的沉积物类型影响污染物的生物有效性，并且这种利用度在所测试的各种化合物或复合物之间会有所不同（Chariton 等，2010a）。一些研究通过测试调查了热带和温带沉积物毒性的状况（例如 Adams 和 Stauber 2008），并得出结论认为需要对生态相关物种进行进一步的测试。尽管美国环境保护署 (US EPA) 和经济合作与发展组织 (OECD) 制定了一些标准沉积物毒性测试程序（表 3.1），但这是一个持续的研究领域。

=== 3.2.4 选择毒性测试的物种

传统物种 大多数可用的标准毒性测试物种是淡水温带物种。这是因为生态毒理学工作传统上是在北半球温带地区进行的，而且人们认识到淡水生态系统污染的时间比认识海洋污染的时间要长。确定许多不同分类群的毒性非常有价值，有助于代表生态系统的组成以及水和沉积物的暴露。图 3.3 显示了毒性测试中常用的一系列分类群。世界各地已经针对代表这些分类群的不同物种制定了标准测试方法。

新的毒性测试物种 大量的研究工作致力于开发新物种的毒性测试方法，特别是特定生态系统的关键或基础物种，以提高结果的生态相关性。这对于热带海洋物种尤其重要，因为热带海洋物种在标准毒理学测试中代表性不足（例如 van Dam 等，2008）。在物种选择中通常考虑以下标准： 5 是否适合在实验室条件下培养（例如，能够耐受处理和实验室培养条件，但不是特别大）； 5 繁殖率高，易诱导繁殖； 5 生态相关性（例如范围广泛、生态相关、代表性物种）；和 5 个可量化的毒理学反应。

有时，一个物种或分类群无法满足所有这些要求，并且在涉及生态系统的关键或基础物种时，应考虑

#tbl("3.1", [海洋和河口物种的全沉积物毒性试验示例], block[
  #set par(first-line-indent: 0pt, leading: 0.68em, spacing: 0.3em)
  #set text(size: 8.3pt, hyphenate: true)
  #align(center, table(
    columns: 5,
    stroke: 0.45pt + luma(150),
    inset: (x: 2.8pt, y: 2.6pt),
    align: (x, y) => left + top,
    table.header([生物体类型], [物种], [温带/热带], [测试终点], [急性/慢性]),
    [细菌], [费氏弧菌], [温带], [15 分钟发光], [急性],
    [微藻], [点状昆虫], [温带], [72小时生长], [慢性的],
    [端足类], [木蜂], [温带], [10天生存率], [急性],
    [], [], [], [28-42天繁殖], [慢性的],
    [], [日本大叶藻], [温带], [10 天生存 28 天生长], [慢性的],
    [], [可乐蜈蚣], [温带], [10天生存和出现], [急性],
    [], [], [], [14天生长], [慢性的],
    [], [内纹蜉蝣], [温带], [10天生存率], [急性],
    [螃蟹], [第欧根尼 sp。], [热带], [10天生存率], [急性],
    [双壳类], [三角藻], [温带], [10天生存率], [急性],
    [], [帕菲斯伸长], [温带], [10天生存率], [急性],
    [], [], [], [28天生长], [慢性的],
    [], [Donax cuneate/Donax columbellia], [温带/热带], [10天生存率], [急性],
    [多毛类蠕虫], [南沙沙蚕], [温带], [10天生存率], [急性],
    [], [马贼角蜂], [温带], [10天生存率], [急性],
  ))
])

#fig("3.3", image("../figures/fig3.3.jpg"), [海洋毒性测试物种中使用的一些标准分类群的示例。图片：A. Reichelt-Brushett 使用 Biorender.com])

可能需要开发实验室基础设施和实验设计。造礁石珊瑚是基础物种的一个例子，需要集约化畜牧业来维持水族箱条件以进行生态毒理学测试。由于大多数

石珊瑚在水中散布产卵并受精，然后进行变态（图3.4），繁殖被认为是对化学暴露特别敏感的发育阶段（例如Reichelt-Brushett和Harrison 2004；

#fig("3.4", image("../figures/fig3.4.jpg"), [在暴露于总芳香烃 (TAH) 的鹿角珊瑚幼虫测定中观察到的正常和异常幼虫和新幼虫的示例。观察到的形态包括：a 正常大小的浮浪幼虫（0-100 μg/L TAH），b 完全变态的幼虫（0-100 μg/L TAH），c 早期变态的幼虫（10-500 μg/L TAH），d 正在破碎的严重变形幼虫（10-500 μg/L TAH），e 游动幼虫碎片和正在破碎的变形幼虫 (10–500 μg/L TAH)，以及黄幼虫状死细胞团 (\>350 μg/L TAH)。示例是从使用 Leica MS5 解剖显微镜获得的照片中提取的，并使用 ToupView 软件校准了 5.1 MP 相机。资料来源：Nordborg 等。 2021 年经许可])

Reichelt-Brushett 和 Hudspith 2016；诺德伯格等。 2021）。体外受精在海洋无脊椎动物中相当常见，这导致配子直接暴露于水中的化学物质。

动物伦理考量 1959年，Russell和Burch出版了影响深远的著作《人道实验技术原理》，鼓励使用动物的科学研究人员通过考虑三个R来“消除动物研究中的不人道性”——减少（通过控制变异性和优化设计和分析来减少获得给定数据集所需的动物数量，以避免重复测试）、细化

（减少痛苦的技术），以及替代动物使用（尽可能使用非动物替代品）（Russell 和 Burch 1959）。这些概念旨在尽量减少动物不必要的痛苦。在许多国家，使用动物进行研究必须获得动物伦理批准，尽管动物的定义可能因司法管辖区而异。例如，在《澳大利亚科学目的动物护理和使用守则》(NHMRC 2013) 中，动物被定义为“任何活的非人类脊椎动物（即鱼类、两栖动物、

爬行动物、鸟类和哺乳动物，包括家畜、专门饲养的动物、牲畜、野生动物）和头足类动物”\[专栏 3.2\]）。

#boxhead[专栏 3.2　全球地平线扫描项目]

全球地平线扫描研究优先项目由环境毒理学和化学学会 (SETAC) 世界理事会发起。该项目的目的是确定特定地理区域的研究需求，并提高我们对不同类型压力源对环境可持续性影响的理解（参见 https:/​/globe.setac.org/ghsp-2017-recap/）。参与全球研究的参与者在提出优先研究需求时需要考虑以下方面： 5 研究是否解决了重要的知识差距？ 5 研究问题能否通过实施现实的研究设计来回答，从而得出不依赖于价值判断的事实答案？ 5 它是否涵盖了研究团队可以实际解决的时间和空间尺度？ 5 对于有关影响和干预措施的研究问题，它是否包含主题、干预措施和可量化的结果？澳大利亚地区拟议的优先研究需求的例子包括：“我们如何识别和检查商业配方和化学混合物中除了规定的‘活性’成分之外的成分的环境归趋和毒性？” （Gaw 等，2019 年，第 74 页）。 “我们如何推进生态毒理学测试，使其与生态系统更加相关？” （Gaw 等，2019 年，第 76 页）。澳大利亚提出的其他优先事项包括： 5 改进与环境暴露和毒理学相关的预测风险评估工具； 5 减少和替代动物试验；

5 开发非目标分析筛选方法，以确定暴露于复杂混合物的生态系统中的优先污染物； 5 多重压力源的影响； 5 区域动植物群的脆弱性； 5 改进独特的生态系统管理； 5 全球趋势带来的压力（例如城市化、森林砍伐）； 5 与气候变化相关的压力。

欧洲（van den Brink 等，2018）、拉丁美洲（Furley 等，2018）和北美（Fairbrother 等，2019）也确定了优先研究领域。

毒性识别评估分析 沉积物、水或污水样品中毒性来源的识别提供了信息，可用于开发处理和降低其毒性的方法，表征受污染场地中的优先物质以指导修复，识别环境样品中的活跃压力源以促进相关的生态风险评估，诊断损害流域生态系统功能的压力源并制定管理策略和政策以降低压力源的浓度，并识别新出现的污染物（伯吉斯等，2013）。

毒性识别评估（TIE）框架由美国环境保护局（US EPA）开发。该框架结合了毒性测试、物理和化学分离程序以及化学分析，以在样品有毒且毒性原因未知时（例如在废水或环境样品等复杂混合物中）识别和量化样品中的有毒物质（图3.5）。由此产生的知识可能有助于减轻有毒成分，例如通过有针对性的治疗（即去除或减少毒性源）。

在 TIE 中，通过处理样品系统地去除潜在的毒性源，并对剩余样品进行重新测试，以确定其毒性是否已降低或保持不变。毒性的降低表明通过处理去除的化学物质类型是原始样品毒性的原因或促成因素。通过物理或化学处理去除潜在的毒性源（例如调节pH值以去除酸或碱、曝气以去除挥发性化学物质、过滤以去除颗粒、通过阳离子交换柱以去除阳离子、通过C18柱以去除疏水性有机化学物质）。然后，根据早期结果，使用化学分离和识别技术来识别导致毒性的化学物质。然后创建原始样品中所识别化学物质浓度的溶液并测定其毒性。如果它们产生与原始样品相同的毒性，则已确定引起毒性的化学物质。如果溶液的毒性不如原始样品那么大，则需要进一步的 TIE 工作来识别其他有毒物质。需要为个人开发 TIE 的专门技术

#fig("3.5", image("../figures/fig3.5.jpg"), [沉积物、污水和受纳水体的毒性识别、评估 (TIE) 过程摘要。图片：A. Reichelt-Brushett 和 M St. J. Warne])

#tbl("3.2", [毒性识别评估 (TIE) 和效果导向评估 (EDA) 之间的主要差异。改编自伯吉斯等。 2013年], block[
  #set par(first-line-indent: 0pt, leading: 0.68em, spacing: 0.3em)
  #set text(size: 8.3pt, hyphenate: true)
  #align(center, table(
    columns: 3,
    stroke: 0.45pt + luma(150),
    inset: (x: 2.8pt, y: 2.6pt),
    align: (x, y) => left + top,
    table.header([范围], [TIE（体内）], [EDA（体外）]),
    [毒理学终点], [整个有机体：例如生存、繁殖等], [遗传毒性、内分泌干扰和致突变性],
    [目标毒物], [所有有毒物质], [有机毒物],
    [生物有效性], [被认为], [未考虑，可能是由于化合物如何从样品中提取而导致不准确的原因],
    [样品形式], [全水、间隙水和沉积物样品], [沉积物、水、间隙水、生物群、技术混合物和消费品的有机溶剂提取物],
    [化学分析], [通常针对可疑毒物进行针对性分析], [通常的非针对性分析和结构阐明],
    [毒物鉴定的特异性], [对于污染物组为高，对于单个毒物为中等], [个别毒物含量高],
    [与自然暴露条件的相关性], [TIE 的主要目标], [EDA 的次要目标],
  ))
])

污染物及其降解/转化产物，因此需要开展大量研究工作来开发隔离新污染物和新兴污染物影响的技术（例如 Dévier 等，2011）。尽管最近取得了进展，但并不总是能够确定复杂样品中毒性的所有原因。

效应导向分析 用于识别在环境中引起毒理学效应的化学品的第二个工具是效应导向分析 (EDA)。 EDA 是一种用于降低可能或实际毒性的复杂性，同时限制忽视导致风险和影响的重要化学品的机会的方法（Brack 等，2016）。一般方法是利用亚细胞系统或整个生物体的反应来测试样品的生物活性；然后对样品进行分级（分离）和分析，以量化和表征有毒成分。可以重复这种分馏和效果评估，以消除不具有生物活性的馏分，从而能够分离和鉴定有毒成分（Brack 等，2016）。该方法与 TIE 有一些根本区别，应被视为补充，而不是与 TIE 互换（表 3.2）。尽管 EDA 相对于 TIE 有许多优点，但 EDA 也有一些重要的局限性（例如，只能评估有机化学品，而不考虑其生物有效性）。此外，在解释 EDA 时必须小心，因为与自然条件相比，用于提取毒物的技术可能会改变其生物有效性，从而高估其毒性（Burgess 等，2013）。

== 3.3 海洋生态毒理学现状

绝大多数水生生态毒理学数据都是针对淡水物种的，因为人类很早就意识到淡水污染。我们对淡水的投资要大得多，因此淡水生态系统的污染历来与我们更相关，也更引人注目。正如第一章所讨论的，人类历史上直到最近我们才意识到污染对海洋生态系统的影响，绝大多数海洋数据都是针对温带、北半球物种的，因为大多数生态毒理学都是在这些地方进行的（Lacher和Goldstein 1997）。

=== 3.3.1 温带海洋生态毒理学

正如您可以看到的那样表 3.1，沉积物毒性测试中使用的大多数物种都是温带物种，水生毒性测试也是如此。由于温带海洋物种存在大量毒性数据，并且当数据量较大时，生态毒理学风险评估更加相关，因此人们付出了大量努力来了解温带数据是否可以应用于其他气候区域的生态系统保护。研究表明，温带和热带、温带和极地物种之间的毒性没有可预测的模式（Chapman 等，2006 年；Wang 等，2014）。相反，很明显，相对毒性取决于污染物（即某些金属对热带物种的毒性比对温带物种的毒性更大，反之亦然）（Kwok 等，2007）。

=== 3.3.2 极地海洋生态毒理学

尽管极地地区距离人类活动中心较远且隔离，但这些地区越来越多地发现了污染，包括深海沉积物（例如 Isla 等，2018）、底栖生物以及食物链高端生物组织（例如北极熊和其他哺乳动物、大型海鸟 \[例如 Eckbo 等，2019 年\] 和鲨鱼 \[Ade-莫洛等，2018\]）。虽然存在一些孤立的污染物点源（例如来自研究站、燃料和石油的污水和其他废物），但主要的担忧和挑战是污染物通过洋流、大气（更多详细信息请参阅相关章节）以及通过营养转移被输送到极地地区。这些分散的污染物包括多种持久性有机污染物 (POP)（参见相关章节和第 8 章）、塑料（包括微米和纳米塑料、微纤维及其降解产物）（例如 Mishra 等，2021）（参见第 9 章）和杀虫剂（参见相关章节）。

不幸的是，迄今为止，极地环境的生态毒理学风险评估受到非常有限的区域相关毒性数据的限制。因此，它们大多来自温带和热带毒性数据的推断。有一个有效的论点认为，从其他地区推断数据比没有数据要好；然而，在极地地区经历的持续低温下，分类组成、化学毒性和生物体生理学却截然不同（例如Kefford等，2019）。获取必要的毒理学数据，以便为这些生态系统制定相关的水质指南，是目前专门研究工作的主题（例如King等，2006年；Gissi等，2015年；Alexander等，2017年；Koppel等，2017年；Kefford等，2019年；van Dorst等，2020）。一般来说，极地物种比热带或温带物种对长期接触污染物更敏感。 Chapman 和 Riddle (2005) 提出了以下可能的原因： 5 许多物种的寿命和发育时间相对较长（因此积累污染物的时间也较长）； 5 许多物种相对较大，表现出巨大性，这可能会影响响应时间（因此，由于表面积与体积之比较低，污染物的吸收速度较慢）； 5 较慢的代谢率和较慢的吸收动力学（导致污染物积累较慢，但解毒/净化也较慢）； 5 消耗的能量更少（因此可用于解毒/净化的能量更少）；和/或 5 高脂质含量（因此积累更高浓度的亲脂性污染物）。

其中一些因素也会影响毒性测试的进行方式。例如，毒性测试可能需要持续更长的时间，以解释不同生命阶段较慢的新陈代谢和较慢的过渡，并且亲脂性物质可能需要不同的终点或评估（Chapman 和 Riddle 2005）。

=== 3.3.3 热带海洋生态毒理学

与温带海洋生态系统相比，热带海洋生态系统具有非常不同的分类组成、生物多样性和生物生理学。一些热带海洋生态系统具有极高水平的生物复杂性、组织性和多样性。例如，被称为珊瑚三角区的热带地区（横跨印度尼西亚、马来西亚、巴布亚新几内亚、菲律宾、所罗门群岛和东帝汶部分地区的海洋区域）被认为是全球珊瑚和珊瑚礁鱼类生物多样性热点地区（Allen 2007）。因此，有更多的物种容易受到污染物的影响，以及更复杂的生态相互作用，这进一步使风险评估变得更加复杂。许多热带海水是寡营养的（见第 4 章），这为污染物形成复合物提供了较少的机会，因此可以导致更高的生物有效性。从生理学角度来看，生物体在较高温度下通常具有较高的新陈代谢，这可以增加污染物的吸收和解毒。与温带和极地海洋系统相比，热带海洋系统的退化（生物和非生物）预计会加剧；然而，Mercurio 等的研究。 （2015）发现五种除草剂在热带海水中的半衰期超过 1 年，而早期温带实验室的研究报告半衰期为数月。

热带海洋环境中的生态毒理学有限，并且缺乏污染物剂量反应特征的数据，特别是生命早期阶段的数据。 Lacher 和 Goldstein (1997) 讨论了热带地区农业、城市和工业发展的快速增长。彼得斯等。 （1997）强调，热带海洋生态系统的管理者几乎没有工具来帮助决策和政策实施，并提出概念模型作为生态风险评估问题制定阶段的未来工具。这些模型中使用了对压力源的可测量反应，例如化学物质的浓度（即生态毒理学研究），并且与可能做出的保护环境的决策相关（Peters et al. 1997）。自从彼得斯等的研究以来。 （1997），在了解微量金属对热带物种的影响方面已经取得了一些进展（Chapman 等，2006）。然而，热带海洋系统缺乏完全开发的区域相关海洋毒性测试方法（例如 van Dam 等，2008）。幸运的是，热带海洋生态毒理学的研究工作正在不断增长。

== 3.4 使用生态毒理学数据设定指导值

正如前文所示，化学物质如果浓度足够高，可能会造成多种有害影响。很大程度上由于美国发生了一些特别令人不安的污染事件，美国环境保护署（US EPA）开始制定水中化学物质的最大浓度，以确保安全或为水生生态系统提供高度保护。随后，许多国家、州和省对水、土壤、沉积物和动物组织中的化学物质制定了类似的限制，以保护生态系统。这些限制称为指南、标准、标准或目标，具体取决于制定限制的司法管辖区的法律框架。尽管这些术语经常互换使用，但它们具有不同的含义。标准和标准通常具有一定的法律地位，如果超出这些标准和标准，可能会导致法庭起诉。指南没有任何法律地位，但提供了安全浓度的指导。通常，如果环境浓度高于指导浓度，则需要进行进一步的工作。这项工作可以采取多种形式，例如制定管理措施以降低化学物质释放的浓度、数量或类型，或进行调查以确定指南是否合适，或者现场是否存在可能增加或减少所提供保护程度的特殊条件。标准、标准和指南均基于现有的科学信息，但科学信息只是制定目标时可能考虑的多种因素之一。其他潜在的相关因素包括成本和收益、商业考虑以及宗教和文化价值观。目标、准则、标准和指南

是反映生态系统特定部分的管理目标的限制。在本节的其余部分中，术语限制将一般用于指指导方针、目标、准则和标准。

=== 3.4.1 导出极限

得出限值的主要方法有三种：背景浓度、评估或安全系数（AF 或 SF）以及 SSD。

背景浓度方法 该方法确定化学品背景浓度的固定百分位数（例如中值或第 90 个百分位数），并采用该值作为限值。虽然这在概念上很简单，但获得背景浓度通常相当复杂，特别是在人类活动历史悠久的地区（例如主要城市开发区附近的沿海地区）。然而，虽然它们可能与特定地点无关，但通常可以获得背景浓度的出版物或数据库。

评估因子方法 评估因子（AF）方法需要文献检索有关海洋生物对毒物反应的可用数据。然后对数据进行筛选和质量评估，并删除不适当和/或低质量的数据。然后确定最低毒性值并除以 AF 得出限值。 AF 的程度取决于可用的毒性数据的数量和类型（表 3.3）。基本上，采用 AF 为 10 是为了考虑以下因素：缺乏数据、急性（短期）和慢性（长期）暴露的毒性值之间的差异，以及实验室和现场实验的毒性数据的差异（表 3.3）。这种方法很容易理解，并且由此产生的限制将防止文献中报告的任何毒性作用，但它可能会导致非常低的限制。

对 AF 方法的一个主要批评是，对于 AF 的大小几乎没有科学依据。暴击-

#tbl("3.3", [适用于最小毒性值的评估因子取决于可用毒性数据的类型和数量], block[
  #set par(first-line-indent: 0pt, leading: 0.68em, spacing: 0.3em)
  #set text(size: 8.3pt, hyphenate: true)
  #align(center, table(
    columns: 3,
    stroke: 0.45pt + luma(150),
    inset: (x: 2.8pt, y: 2.6pt),
    align: (x, y) => left + top,
    table.header([毒性数据类型], [评估因素], [外推法类型]),
    [慢性 NOECa,b], [10], [现场到实验室],
    [急性 EC50 或 LC50a], [100 (10 × 10)], [现场到实验室，急性到慢性],
    [1 或 2 个物种的急性 EC50 或 LC50], [1000 (10 × 10 × 10)], [从现场到实验室，从急性到慢性，从少到多],
    [a 至少有一种藻类、一种甲壳类动物和一种鱼的数据可供使用（OECD 1992）。 b 无观察到效应浓度是毒性试验中使用的最高浓度，与对照相比不会产生统计上显着的效应], [], [],
  ))
])

Warne (1998) 对 AF 方法的优点和缺点进行了系统评估。通过实验确定的 AF，称为急性与慢性比率 (ACR)，已被开发用于将急性毒性数据转换为慢性数据。然而，虽然这些比上面默认的 10 AF 更好，但它们也有局限性（Warne 1998）。

物种敏感性分布方法 SSD 方法是当前推导限值的较新且首选的方法。这种方法由 Stephan 及其同事于 1985 年开发（Stephan et al. 1985），随后得到了广泛的改进。所有这些 SSD 方法都需要彻底检索文献，然后筛选和评估毒性数据的质量。然后，对通过筛选和质量保证流程的数据进行操作，以获得单个值来代表可用数据的每个物种（例如 Saili 等，2021）。数据按毒性从最高到最低的顺序排列（即发生毒性作用的最低浓度到最高浓度），然后给出从 1 开始递增的排名。然后计算每个物种的累积频率（百分比值）：

累积频率 = 排名/(n + 1) × 100。

其中 n 是可获得毒性数据的物种数量（即最高等级数）。因此，如果有 10 个物种的毒性数据，则前 3 个物种的累积频率值为 9.09%（1/11×100）、18.18%（2/11×100）和

27.27%（3/11×100）。然后根据代表该物种的毒性值绘制每个物种的累积频率值，并对数据拟合统计分布。一旦确定了最适合数据的统计分布，该分布就用于计算与保护任何选定百分比的物种相对应的浓度（相反，将允许一定百分比的物种遭受不利影响的浓度）。假设对海洋物种产生毒物的 SSD 示例如图所示图 3.6。

通常选择受毒物限制保护的物种百分比为 99% 和 95%，通常允许受到伤害的物种限制为 1% 和 5%。与这些保护水平相对应的浓度称为 99% 和 95% 物种的保护浓度（分别为 PC99 和 PC95）或 1% 和 5% 物种的有害浓度（分别为 HC1 和 HC5）。虽然这些是最常用的保护水平，但可以计算出与想要保护或伤害的物种的任何百分比相对应的浓度。导出限制的协议示例包括加拿大 (CCME 2007) 以及澳大利亚和新西兰 (Warne et al. 2018) 使用的协议，用于生成 SSD 的软件包包括 ssdtools (Thorley and Schwarz (2018) 和 Burrlioz (CSIRO 2016)。Warne 中提出了对 SSD 方法的优缺点及其假设有效性的严格评估。 （1998）。

#fig("3.6", image("../figures/fig3.6.jpg"), [海洋物种对假设毒物的敏感性累积频率图（物种敏感性分布 \[SSD\]）。每个黑色三角形代表对一个物种开始产生毒性作用的毒物浓度。图片：M St. J. Warne，Burrlioz V2 生成的输出])

== 3.5 物种毒性研究的局限性

毒性研究存在许多局限性，这些局限性主要与它们是在实验室中进行的这一事实有关。一些限制如下： 5 实验条件高度标准化并受到控制，以最大限度地减少变化（即与现实世界不同）。例如，毒性测试试图在测试期间维持测试化学品的浓度。这使得毒性的计算变得更加简单，但环境中的生物体所暴露的浓度会随着时间的推移而变化。 5 实验条件通常对于该物种来说是最佳的，但环境中的情况通常并非如此，并且可能导致毒性的低估。 5 选择用于毒性测试的物种通常是因为它们易于在实验室培养或其他实用考虑。此类生物体可能对化学品不是最敏感的。稀有和濒临灭绝的物种很少用于毒性测试，但这些可能是需要保护的重要生物体。 5 毒性测试方法仅针对某些物种而开发，因此存在偏差，许多重要的生物类型未包括在内，或者具有毒性数据的生物类型的比例存在明显偏差。 5 短期（急性）测试的持续时间是基于实用考虑，而不是生物学原因。例如，许多急性测试持续时间为 96 小时，以便在一周内建立并完成毒性测试。 5 大多数毒性测试仅暴露单一物种的个体，因此只能测量化学品对测试生物体的直接影响。然而，在现实世界中，多个物种将同时暴露，化学物质对测试生物体可能会产生直接和间接的影响。 5 大多数毒性测试仅将测试生物体暴露于单一化学品，而实际上，生物体通常暴露于化学品混合物（例如 Warne 等，2020）。这可能导致低估或高估化学品造成的有害影响。

== 3.6 评估社区层面生物体的反应

到目前为止，在本章中，我们重点关注单一物种的生态毒理学测定，这些测定通常基于对一种或少量有毒物质的暴露

在稳定的实验室条件下。理想情况下，这些设计旨在提供有关毒性开始时污染物的暴露和浓度的指导，然后可用于得出化学限值并保护海洋环境。然而，正如上面所讨论的（第 3.5 节），这些方法并非没有局限性，并且通过实验室推断特定浓度污染物的不利影响充满了模糊性。这不仅是因为生物体在野外通常会面临多种压力（见第14章），而且还因为环境保护关注的是群落而不是个体物种。

即使没有污染物，海洋群落也是复杂且动态的系统。物种迁徙和迁徙，并彼此相互作用，有时是有利的（例如共生或互利关系），有时则不太有利（例如捕食、寄生、疾病和竞争性流离失所）。覆盖这些复杂相互作用的是无数的非生物条件（例如季节性、基质差异、温度、深度、盐度等）。在许多情况下，这些变量也可能是压力源，尽管是自然压力源。例如，虽然许多生物习惯于生活在相对稳定的海水中，但生活在河口却更具挑战性，盐度、温度、pH等潮汐变化显着，只有相对少数的物种在生理上具备应对这种条件的能力。海洋群落随空间和时间而变化，科学家面临的挑战是能够区分任何污染物对自然变化的影响。这将有助于确定污染物的生态影响是否显着，从而确定该污染是否被视为污染。理想情况下，评估将确定哪些污染物正在驱动观察到的变化。在这里，我们将讨论三种检查污染物对海洋群落影响的方法：原位（现场）调查；现场实验研究；和社区级实验室研究。

=== 3.6.1 现场研究

从逻辑上讲，检查污染物对海洋群落潜在影响的最常见方法是现场调查，也称为实地研究。鉴于海洋生态系统可以涵盖许多不同类型的环境（例如海堤、中上层、珊瑚、软基质、潮间带、深海等），每种环境都有自己的群落范围，因此必须首先确定应针对哪些群落或组合（分类学上相关的物种组，例如鱼类）。这一决定应由多种因素驱动，包括以下因素：

5 特定群落或组合是否具有高度保护、社会经济或其他价值（例如当地人的主要饮食物种）； 5 污染物的类型及其主要暴露途径； 5 收集和处理样品的可及性、时间和成本； 5相关的分类学和生态学专业知识； 5是否能够获得足够且具有代表性的社区层面样本。

因此，目标群落与潜在污染物具有生态和生态毒理学相关性至关重要。

虽然生态毒理学研究中捕获的海洋群落类型多种多样，可能包括岩石潮汐平台群落、鱼类，甚至与特定宿主物种相关的微生物组（例如海绵\[Glasl等，2017\]），但最常见的方法是检查与软底沉积物相关的大型底栖动物群落。这包括多毛类、片足类、双壳类和腹足类等类群。这是因为，首先，沉积物中污染物的浓度通常远高于水柱，因此可能对整个生态系统构成重大风险。其次，大型底栖动物通过消耗或居住在沉积物中与沉积物相互作用，因此可能经历多种暴露途径。第三，大型底栖动物数量众多且多样化，因此不仅具有广泛的生活策略和敏感性，而且其数量通常足以进行可靠的统计分析。第四，由于它们的大小和历史用途，它们往往在分类等级及更高的科水平上相对容易识别。第五，大型底栖无脊椎动物通常也相对固着，因此，它们的组成反映了它们被采样的环境条件。最后，也是重要的是，底栖群落是近岸食物网的重要组成部分，因此，其组成的变化可能会对系统的其他组成部分（例如鱼类）产生连锁效应（Antrill和Deproth，1997年；Fleeger等，2003）。

虽然大型底栖生物群落通常是原位实地研究的焦点，但重要的是要重申，任何原位研究中目标群落的选择都取决于几个因素，并且绝不限于大型底栖无脊椎动物。事实上，越来越多的趋势是使用基于 DNA 的方法（例如元条形码）来捕获比使用传统方法更广泛的分类单元（Chariton 等，2010b；Cordier 等，2020；DiBattista 等，2020）。

一般来说，原位群落调查中最常使用两种不同的方法：参考/条件和梯度（Quinn 和 Keough）

2002年；查里顿等。 2016）。第一种方法是比较参考位点和条件位点。例如，将几个相对未修改的参考地点的目标群落组成与暴露于目标污染物的几个地点（例如，来自尾矿的铜含量升高的地点）的目标群落组成进行比较。需要强调的是，每次处理都需要多个位点，这种方法建立在因子设计的基础上，就像可以应用方差分析 (ANOVA) 的方法一样。这种方法的最大挑战之一是寻找重复的参考位置，随着自然海洋栖息地的日益丧失，这变得越来越困难。选择参考地点时需要仔细考虑，因为其他变量（例如颗粒大小、海草覆盖和未测量的污染物），而不是感兴趣的压力源，可能会驱动参考地点和受影响地点之间的任何潜在差异。这个问题在北卡罗来纳州河口的一项综合调查中得到了强调（Hyland 等，2000），作者发现，尽管没有观察到明显浓度的污染物，但大约四分之一的地点（27%）的底栖生物群落受到了损害。这表明在这些情况下，群落要么被自然变量、未测量的污染物或两者的组合所改变。

与支撑参考/条件位点方法的因子设计相反，梯度研究旨在检测沿主要污染梯度的变异性。例如，在距离深海尾矿沉积点越来越远的地方进行采样。事实上，随着越来越多的统计工具可用，该方法可用于捕获自然和人为的多个梯度，使科学家能够确定群落数据中变化的比例，而这些变化可以通过测量的污染物和其他环境变量来解释（Chariton等，2010b）。梯度研究可能既昂贵又耗时，需要足够的环境数据（例如金属、农药和自然压力源）和社区数据来捕获支撑梯度的相关模式。然而，如果设计和实施得当，它们可以提供关于自然和人为变量如何塑造社区及其相互作用的关键见解。对可能起作用的因素提供合理理解的初步或调查研究将有助于设计梯度研究。

乍一看，可以合理地假设，任何一种原位方法都可以确定污染物是否对海洋群落造成观察到的负面损害。然而，事实并非如此，因为现场研究是相关的，因此不能用于陈述因果关系。例如，即使沉积物铜浓度与底栖硅藻群落之间存在非常强的相关性，观察到的趋势也可能有其他原因，例如另一种未测量的污染物或自然变化。现场研究可以告诉我们的是，有证据表明污染物正在造成不利影响并且正在发挥污染物的作用。与法庭案件非常相似，无法使用单个 LOE 做出裁决，需要额外的 LOE 来高度确定污染物正在造成影响。该证据可以从生态毒理学数据（例如本章前面描述的）、生物累积性和生物标志物研究中获得，或者通过使用操作性实验获得。

重申一下，原位研究是帮助确定污染物是否可能对海洋群落产生负面影响并因此造成污染的重要工具。然而，他们无法确定因果关系，因此他们的发现必须在它们是相关 LOE 的背景下使用。有关与原位研究相关的基本设计和分析的更多信息，请参阅 Underwood (1994)、Quinn 和 Keough (2002) 以及 Chariton 等。 （2016）。

=== 3.6.2 实验原位研究

为了验证相关研究并加深我们对污染物如何影响海洋群落的了解，对基于因果关系的模型进行测试至关重要。做到这一点的一种方法是通过原位实验。在海洋群落生态毒理学研究中，两种最常见的方法是尖峰研究和易位研究。加标研究主要是基于沉积物的实验，涉及向沉积物中添加感兴趣的污染物。然后，将未剂量（对照）和剂量的沉积物转移到容器中，并放入未受影响的基质位点（例如 Lu 和 Wu 2006；Birrer 等 2018）。然后，容器在沉积物中保留足够的时间，以便它们被本地生物群重新定植，并且重新定殖群落的组成之间的比较用于确定加标沉积物是否改变了物种组成，如果是，则在什么浓度下观察到影响。

加标研究的挑战之一是确保污染物仍然与沉积物结合，并且不会改变沉积物的物理化学性质，从而最大限度地减少对照和加标沉积物之间的任何差异（除了感兴趣的毒物之外）。与此方法相关的其他额外限制是，终点基于重新殖民的群落，并且这些群落的行为可能与已建立的动物群不同；这种方法也仅限于与沉积物结合的污染物，因为亲水性污染物将被释放到水体中并且不再存在于沉积物中。

重要的是，进行此类研究需要大量资源，特别是当您考虑填充（例如 50 × 5-L 容器）可能需要的沉积物量时。此外，扩大捕获多种浓度的多种污染物的方法具有挑战性。想象一下，如果每种处理需要五个容器（重复）。如果只有一种对照和一种浓度的污染物，则需要 10 个容器。如果您有一种对照和四种浓度（污染物 A，例如铜），则需要 25 个容器（图 3.7a）。如果您添加另一种压力源（污染物 B，例如硫丹），即使在一个浓度下，您也需要 5 个对照容器、20 个污染物 A 容器、5 个污染物 B 容器，以及 20 个容器来捕获污染物 A 和污染物 B 的每个浓度。即 50 × 5 L 容器（图 3.7b），并且由于沉积物的重量通常约为 2 kg/L，因此大约有 500 公斤的沉积物需要处理。正如您所看到的，如果您想要多种浓度的污染物 B，实验将变得相当庞大和复杂，不仅需要添加大量沉积物，而且还需要花费大量精力来安装、回收和处理样品。因此，加标研究通常仅限于有限数量的治疗。

易位研究与尖峰研究相似，都涉及将沉积物容器放入参考地点；然而，在这种情况下，沉积物来自实地研究中采样的地点。其目的并不是专门确定特定污染物是否造成影响，而是测试沉积物本身是否存在造成影响的因素。也就是说，易位研究旨在通过将所有沉积物易位到一个位置来消除位置的影响，从而能够直接比较从多个位置获得的沉积物。这一过程的挑战之一是保持沉积物完整，包括其污染物，同时去除生物群。这可以通过冷冻或缺氧来完成（Chariton et al. 2011；O’Brien and Keough 2013），而且这一点至关重要，因为重新定殖是终点，并且所有沉积物必须从相同的动物区系消失状态（即没有生物体）开始。

尽管绝不是常规研究，但尖峰和易位研究都可以提供额外的社区层面信息，以补充原位实地研究和基于实验室的毒性测试。加标实验旨在提供实验证据，证明特定污染物是否有能力改变群落组成，以及了解这种情况在什么浓度下可能发生。翻译-

#fig("3.7", image("../figures/fig3.7.jpg"), [原位加标沉积物测试的代表性实验设计 a 针对单一污染物铜 (Cu)，b 针对两种污染物（四种浓度的铜和一种浓度的硫丹 (Endo)）。图片：A. Reichelt-Brushett])

另一方面，阳离子研究消除了位置的潜在混杂影响。这两种方法都是资源密集型的，因此对实验设计施加了限制，通常限制了它们的统计能力（Chariton 等，2011）。

=== 3.6.3 实验室研究

虽然原位实验可以在环境相关条件下提供社区层面的反应，但它们并非没有局限性。最值得注意的是，它们主要针对沉积物，不易适应亲水化学品、半衰期短的化学品（例如某些除草剂），或用于探索水柱内污染物的毒性。在这种情况下，在实验室条件下（例如在复制的水族箱中）将整个群落暴露于感兴趣的污染物可能更合适。在这种条件下，水柱的物理化学性质以及应激源的浓度是可以控制的。此外，上覆水域可以不断更新，确保氨等代谢废物被清除，并且不会损害暴露社区的健康。

Gissi 等证明了实验室社区检测的力量。 （2019）谁将珊瑚鹿角珊瑚暴露于一系列溶解的镍中

和铜剂量。虽然珊瑚本身是一个物种，但每个碎片都包含自己的微生物组合。因此，在这项研究中，作者能够通过检查宿主的外部微生物组来获得来自宿主（A. muricata）的实验实验室物种级数据以及群落级信息。以吉西等为例。 （2019），珊瑚是在野外捕获的，在接触铜和镍之前需要适应数周。虽然这有助于确保所有个体的微生物群落相似，但并不能推断微生物群落与采集地珊瑚上天然存在的微生物群落相同，其他研究表明，当将微生物群落从野外转移到实验室时，群落结构可能会出现显着差异（Ho等，2013年；Chariton等，2014）。

在 Ho 等的一项新颖研究中。 (2013)，作者研究了抗菌剂三氯生对海洋小型底栖动物和大型底栖动物群落的影响。他们的方法是收集整个群落，包括它们居住的沉积物，并让整个沉积物群落在一个连续流动系统下的设施内适应环境，该系统也提供食物。作者没有在沉积物中添加剂量，而是在群落顶部的泥浆中放置了一层有毒物质，然后两周后在其上覆盖了一层干净的沉积物。作者假设那些活着的动物会通过干净的沉积物迁移，从而能够对它们进行采样，从而为在原位加标和易位实验中获得的重新定植的动物群提供不同的群落水平终点。

与现场实地实验一样，基于实验室的社区实验在后勤上可能具有挑战性，并且需要大量的资源和专业知识。根据经验，复制通常保持在最低限度，并且通常避免包含多个压力源之间相互作用的设计。

现场现场和实验室社区实验生成的数据可用于 SSD 来得出限制。这些数据可以单独使用，也可以与更传统的单物种实验室数据结合使用（例如 Leung 等，2005）。

== 3.7 小结

要全面了解污染物对海洋生物和群落的影响，需要结合实验室和现场研究。生态毒理学是可用于风险评估的 LOE 之一。实验通常在受控条件下的实验室中进行。与所有研究一样，生态毒理学需要严格遵守实验方案，包括重复、质量控制、统计分析和结果解释。整个实验过程中的物理化学条件需要标准化并进行测量，以确保实验条件适合生物体的生存。虽然这些信息因与环境变化条件缺乏相关性而受到限制，但它为比较评估提供了一些重要标准，并用于多种LOE方法中，以制定水和沉积物质量的指导值。关于污染物对群落结构和功能的影响的研究通常是基于现场的。由于海洋群落的复杂性和动态性，必须考虑影响毒性的许多变量。

== 3.8 学习问题与活动

1. 与致死终点相比，使用亚致死终点来评估毒性有哪些好处？ 2. 慢性毒性试验程序必须考虑哪些因素？ 3. 描述什么是物种敏感性分布曲线以及如何使用它。 4. 解释为什么测距仪实验用于生态毒理学。-

5. 设计实验室毒性测试来评估农药吡虫啉对海洋物种的影响。考虑您感兴趣的物种、实验设计、暴露持续时间、您将使用的终点、您将使用的浓度范围、您将如何以及何时测量测试条件（包括吡虫啉浓度）以及您将如何解释结果。 6. 原位实验的优点和缺点是什么？

== 参考文献

#ref-entry[Adams MS, Stauber JL (2008) Marine whole sediment toxicity tests for use in temperate and tropical Australian environments: cur- rent status. Australasian J Ecotoxicol 14(2/3):155–167]
#ref-entry[Ademollo N, Patrolecco L, Rauseo J, Nielsen J, Corsolini S (2018) Bioaccumulation of nonylphenols and bisphenol A in the Green- land shark Somniosus microcephalus from the Greenland seawa- ters.]
#ref-entry[Microchem J 136:106–112]
#ref-entry[Alexander F, King CK, Reichelt-Brushett AJ, Harrison PL (2017) Fuel oil and dispersant toxicity to the Antarctic sea urchin (Ste- rechinus neumayeri). Environ Toxicol Chem 36(6):1563–1571]
#ref-entry[Allen GR (2007) Conservation hotspots of biodiversity and endemism for Indo-Pacific coral reef fishes. Aquat Conserv Mar Freshwat Ecosyst 18(5):541–556]
#ref-entry[Annas GJ (1994) Scientific evidence in the courtroom—the death of the Frye rule. N Engl J Med 330(14):1018–1021]
#ref-entry[Annas GJ (1999) Burden of proof: judging science and protecting public health in (and out of) the courtroom. Am J Public Health 89(4):490–493]
#ref-entry[Antrill MJ, Depledge MH (1997) Community and population indicators of ecosystem health: targeting links between levels of biolog- ical organisation.]
#ref-entry[Aquat Toxicol 38:183–197]
#ref-entry[Auffan M, Tella M, Santaella C, Brousset L, Paillès C, Barakat M, Espinasse B, Artells E, Issartel J, Masion A, Rose J (2014) An adaptable mesocosm platform for performing integrated assess- ments of nanomaterial risk in complex environmental systems.]
#ref-entry[Sci Rep 4:5608]
#ref-entry[Birrer S, Dafforn K, Simpson SL, Kelaher BP, Potts J, Scanes P, Johnston E (2018) Interactive effects of multiple stressors re- vealed by sequencing total (DNA) and active (RNA) compo- nents of experimental sediment microbial communities. Sci Total Environ 637–638:1383–1394 Brack W, Ait-Aissa S, Burgess RM, Busch W, Creusot N, Di Paolo C, Escher BI, Hewitt LM, Hilscherova K, Hollender J, Holl- ert H, Jonker W, Kool J, Lamoree M, Muschket M, Neumann S, Rostkowski P, Ruttkies C, Schollee J, Schymanski EL, Schulze T, Seiler TB, Tindall AJ, De Aragão Umbuzeiro G, Vrana B, Krauss M (2016) Effect-directed analysis supporting monitoring of aquatic environments—an in-depth overview.]
#ref-entry[Sci Total Envi- ron 544:1073–1118]
#ref-entry[Burgess RM, Ho KT, Brack W, Lamoree M (2013) Effects-directed analysis (EDA) and toxicity identification evaluation (TIE): com- plementary but different approaches for diagnosing causes of en- vironmental toxicity. Environ Toxicol Chem 32(9):1935–1945]
#ref-entry[Cairns J Jr, Niederlehner BR (1994) Estimating the effects of toxicants on ecosystem services. Environ Health Perspect 102(11):936–939 CCME (Canadian Council of Ministers of the Environment) (2007) A protocol for the derivation of water quality guidelines for the protection of aquatic life 2007. Available at: https:/​/www.ccme. ca/files/Resources/supporting\_scientific\_documents/protocol\_ aql\_2007e.pdf \[Accessed: 20 Oct 2020\] Chapman PM, Long ER (1983) The use of bioassays as part of a comprehensive approach to marine pollution assessment. Mar Pollut Bull 14(3):81–84]
#ref-entry[Chapman PM, Riddle MJ (2005) Toxic effects of contaminants in polar marine environments. Environ Sci Technol 39(9):200A-207A Chapman PM, McDonald BG, Lawrence GS (2002) Weight of-evidence issues and frameworks for sediment quality (and other) as- sessments. Hum Ecol Risk Assess 8(7):1489–1515]
#ref-entry[Chapman PM, McDonald BG, Kickham PE, McKinnon S (2006) Global geographic differences in marine metals toxicity. Mar Pol- lut Bull 52(9):1081–1084]
#ref-entry[Chariton AA, Roach AC, Simpson SL, Batley GE (2010a) Influence of the choice of physical and chemistry variables on interpreting patterns of sediment contaminants and their relationships with estuarine macrobenthic communities.]
#ref-entry[Mar Freshw Res 61:1109– 1122]
#ref-entry[Chariton AA, Court LN, Hartley DM, Colloff MJ, Hardy CM (2010b) Ecological assessment of estuarine sediments by pyrose- quencing eukaryotic ribosomal DNA.]
#ref-entry[Front Ecol Environ 8:233– 238]
#ref-entry[Chariton AA, Maher WA, Roach AC (2011) Recolonisation of translocated metal-contaminated sediments by estuarine macroben- thic assemblages. Ecotoxicology 20:706–718]
#ref-entry[Chariton AA, Ho KT, Proestou D, Bik H, Simpson SL, Portis LM, Cantwell MG, Baguley JG, Burgess RM, Pelletier MM, Per- ron M, Gunsch C, Matthews RA (2014) A molecular-based ap- proach for examining responses of eukaryotes in microcosms to contaminant-spiked estuarine sediments. Environ Toxicol Chem 33(2):359–369]
#ref-entry[Chariton A, Baird DJ, Pettigrove V (2016) Ecological assessment. In: Simpson S, Batley G (eds) Handbook for sediment quality as- sessment, 2nd edn. CSIRO, Clayton South, pp 151–189]
#ref-entry[Connell D, Lam P, Richardson B, Wu R (1999) Introduction to ecotoxicology. Cornwell, Blackwell Science Ltd., p 170 Cordier T, Alonso-Sáez L, Apothéloz-Perret-Gentil L, Aylagas E, Bohan DA, Bouchez A, Chariton A, Creer S, Frühe L, Keck F, Keeley N, Laroche O, Leese F, Pochon X, Stoeck T, Pawlowski J, Lanzén A (2020) Ecosystems monitoring powered by environ- mental genomics: a review of current strategies with an imple- mentation roadmap. Mol Ecol 30:2937–2958 CSIRO (Commonwealth Scientific and Industrial Research Organisation) (2016) Burrlioz 2.0 Statistical software package to gen- erate trigger values for local conditions within Australia. CSIRO (http:/​/www.csiro.au). Available at: https:/​/research.csiro.au/ software/burrlioz/ \[Accessed 27 Sept 2020\] de Almeida Rodrigues P, Ferrari RG, Kato LS, Hauser-Davis RA, Conte-Junior CA (2022) A systematic review on metal dynamics and marine toxicity risk assessment using crustaceans as bioindi- cators.]
#ref-entry[Biol Trace Elem Res 200:881–903 Dévier MH, Mazellier P, Ait-Aissa S, Budzinski H (2011) New challenges in environmental analytical chemistry: identification of toxic compounds in complex mixtures. C R Chim 14(7–8):766– 779]
#ref-entry[DiBattista JD, Reimer JD, Stat M, Masucci GD, Biondi P, De Brauwer M, Wilkinson SP, Chariton A, Bunce M (2020) Environmen- tal DNA can act as a biodiversity barometer of anthropogenic pressures in coastal ecosystems.]
#ref-entry[Sci Rep 10:8365]
#ref-entry[Eckbo N, Le Bohec C, Planas-Bielsa V, Warner NA, Schull Q, Herzke D, Zahn S, Haarr A, Gabrielsen GW, Borgå K (2019) Indi- vidual variability in contaminants and physiological status in a resident Arctic seabird species. Environ Pollut 249:191–199 Fairbrother A, Muir D, Solomon KR, Ankley GT, Rudd MA, Boxall ABA, Apell JN, Armbrust KL, Blalock BJ, Bowman SR, Campbell LM, Cobb GP, Connors KA, Dreier DA, Evans MS, Henry CJ, Hoke RA, Houde M, Klaine SJ, Klaper RD, Kullik SA, Lanno RP, Meyer C, Ottinger MA, Oziolor E, Petersen EJ, Poynton HC, Rice PJ, Rodriguez-Fuentes G, Samel A, Shaw JR, Steevens JA, Verslycke TA, Vidal-Dorsch DE, Weir SM, Wilson P, Brooks BW (2019) Towards sustainable environmental quality: priority research questions for North America. Environ Toxicol Chem 38(8):1606–1624]
#ref-entry[Fleeger JW, Carman KR, Nisbel RM (2003) Indirect effects of contaminants in aquatic ecosystems. Sci Total Environ 317:207–233]
#ref-entry[Furley TH, Brodeur J, Silva de Assis HC, Carriquiriborde P, Chagas KR, Corrales J, Denadai M, Fuchs J, Mascarenhas R, Miglio- ranza KS, Miguez Carames DM (2018) Toward sustainable en- vironmental quality: identifying priority research questions for Latin America. Integr Environ Assess Manag 14(3):344–357]
#ref-entry[Gaw S, Harford A, Pettigrove V, Sevicke-Jones G, Manning T, Ataria J, Dafforn KA, Leusch F, Moggridge B, Cameron M, Chapman J (2019) Towards sustainable environmental quality: priority re- search questions for the Australasian region of Oceania. Integr Environ Assess Manag 15(6):917–935]
#ref-entry[Gissi F, Adams MS, King CK, Jolley DF (2015) A robust bioassay to assess the toxicity of metals to the Antarctic marine microalga Phaeocystis antarctica. Environ Toxicol Chem 34(7):1578–1587]
#ref-entry[Gissi F, Reichelt-Brushett AJ, Chariton AA, Stauber JL, Greenfield P, Humphrey C, Salmon M, Stephenson SA, Cresswell T, Jol- ley DF (2019) The effect of dissolved nickel and copper on the adult coral Acropora muricata and its microbiome.]
#ref-entry[Environ Pol- lut 250:792–806]
#ref-entry[Glasl B, Webster NS, Bourne DG (2017) Microbial indicators as a diagnostic tool for assessing water quality and climate stress in coral reef ecosystems.]
#ref-entry[Mar Biol 164:91]
#ref-entry[Hall L, Anderson D (2008) The influence of salinity on the toxicity of various classes of chemicals to aquatic biota. Crit Rev Toxi- col 25(4):281–346]
#ref-entry[Han B-C, Jeng W-L, Hung T-C, Wen M-Y (1996) Relationship between copper speciation in sediments and bioaccumulation by marine bivalves of Taiwan.]
#ref-entry[Environ Pollut 91:35–39]
#ref-entry[Harayashiki CAY, Reichelt-Brushett A, Benkendorff K (2019) Behavioural and brain biomarker responses in yellowfin bream (Acanthopagrus australis) after inorganic mercury ingestion. Mar Environ Res 144:62–71]
#ref-entry[Ho KT, Chariton AA, Portis LM, Proestou D, Cantwell MG, Baguley JG, Burgess RM, Simpson S, Pelletier MC, Perron MM, Gunsch CK, Bik HM, Katz D, Kamikawa A (2013) Use of a novel sediment exposure to determine the effects of triclosan on estuarine benthic communities.]
#ref-entry[Environ Toxicol Chem 32:384– 392]
#ref-entry[Howe P, Reichelt-Brushett AJ, Clark MW (2014) Effects of Cd Co, Cu, Ni, and Zn on the asexual reproduction and early develop- ment of the tropical sea anemone Aiptasia pulchella. Ecotoxicol- ogy 23:1593–1606]
#ref-entry[Hyland JL, Balthis WL, Hackney CT, Posey M (2000) Sediment quality of North Carolina estuaries: an integrative assessment of sediment contamination, toxicity, and condition of benthic fauna. J Aquat Ecosyst Stress Recover 8:107–124]
#ref-entry[Isla E, Pérez-Albaladejo E, Porte C (2018) Toxic anthropogenic signature in Antarctic continental shelf and deep sea sediments. Sci Rep 8(1):9154]
#ref-entry[Kefford B, King CK, Wasley J, Riddle MJ, Nugegoda D (2019) Sensitivity of a large and representative sample of Antarctic marine invertebrates to metals. Environ Toxicol Chem 38(7):1560–1568]
#ref-entry[King CK, Gale SA, Stauber JL (2006) Acute toxicity and bioaccumulation of aqueous and sediment-bound metals in the estuarine amphipod Melita plumulosa. Environ Toxicol 21(5):489–504]
#ref-entry[Koppel DJ, Gissi F, Adams MS, King CK, Jolley DF (2017) Chronic toxicity of five metals to the polar marine microalga Cryotheco- monas armigera –application of a new bioassay.]
#ref-entry[Environ Pollut 228:211–221]
#ref-entry[Kwok KWH, Leung KMY, Chu VKH, Lam PKS, Morritt D, Maltby L, Brock TCM, van den Brink PJ, Warne MStJ, Crane M (2007) Comparison of tropical and temperate freshwater species sensi- tivities to chemicals: implications for deriving safe extrapolation factors. Integr Environ Assess Manag 3(1):49–67]
#ref-entry[Lacher TE Jr, Goldstein MI (1997) Tropical ecotoxicology: status and needs. Environ Toxicol Chem: Int J 16(1):100–111]
#ref-entry[Leung KMY, Gray JS, Li WK, Lui GCS, Wang Y, Lam PKS (2005) Deriving sediment quality guidelines from field-based species sensitivity distributions.]
#ref-entry[Environ Sci Technol 39:5148–5156]
#ref-entry[Lu L, Wu RSS (2006) A field experimental study on recolonization and succession of macrobenthic infauna in defaunated sediment contaminated with petroleum hydrocarbons.]
#ref-entry[Estuar Coast Shelf Sci 68:627–634]
#ref-entry[Luoma SN (1996) The developing framework of marine ecotoxicology: pollutants as a variable in marine ecosystems. J Exp Mar Biol Ecol 200:29–55]
#ref-entry[McConchie DM, Lawrence IM (1991) The origin of high cadmium loads to some bivalve molluscs from Shark Bay, Western Aus- tralia: a new mechanism for cadmium uptake by filter feeding or- ganisms.]
#ref-entry[Arch Environ Contam Toxicol 21:1–8]
#ref-entry[Mercurio P, Mueller JF, Eagleshan G, Negri AP (2015) Herbicide persistence in seawater simulation experiments. PLoS ONE 10(8):e0136391]
#ref-entry[Mishra AK, Singh J, Mishra PP (2021) Microplastics in polar regions: an early warning to the world’s pristine ecosystem.]
#ref-entry[Sci To- tal Environ 784:147149]
#ref-entry[Newman MC (2010) Fundamentals of ecotoxicology. CRC Press, Boca Raton, pp 247–272 NHMRC (National Health and Medical Research Council) (2013) Australian Code for the Care and Use of Animals for Scientific Purposes, 8th Edition. Canberra, National Health and Medical Research Council, p 99]
#ref-entry[Nordborg FM, Brinkman DL, Ricardo GF, Augustí S, Negri AP (2021) Comparative sensitivity of the early life stages of a coral to heavy fuel oil and UV radiation.]
#ref-entry[Sci Total Environ 781:146676]
#ref-entry[O’Brien AL, Keough MJ (2013) Detecting benthic community responses to pollution in estuaries: a field mesocosm approach. En- viron Pollut 175:45–55 OECD (Organisation for Economic Co-operation and Development) (1992) Report of the OECD workshop on extrapolation of lab- oratory aquatic toxicity data to the real environment. OECD Environment Monographs 59, Paris, OECD, p 43. Available at: https:/​/www.oecd.org/chemicalsafety/testing/34528236.pdf \[Accessed 24 February 2022\] Peters EC, Gassman NJ, Firman JC, Richmond RH, Power EA (1997) Ecotoxicology of tropical marine ecosystems. Environ Toxicol Chem 16(1):12–40]
#ref-entry[Phillips DJH (1977) The use of biological indicator organisms to monitor trace metal pollution in marine and estuarine environ- ments -a review.]
#ref-entry[Environ Pollut 13:281–317]
#ref-entry[Quinn GP, Keough MJ (2002) Experimental design and data analysis for biologists. Cambridge, Cambridge University Press, p 537]
#ref-entry[Reichelt-Brushett A, Harrison P (2004) Development of a sub-lethal test to determine the effects of copper and lead on scleractinian coral larvae. Arch Environ Contam Toxicol 47(1):40–55]
#ref-entry[Reichelt-Brushett A, Hudspith M (2016) The effects of metals of emerging concern on the fertilization success of gametes of the tropical scleractinian coral Platygyra daedalea. Chemosphere 150:398–406]
#ref-entry[Reichelt-Brushett AJ, McOrist G (2003) Trace metals in the living and nonliving components of scleractinian corals. Mar Pollut Bull 46(12):1573–1582]
#ref-entry[Rodriguez-Ruiz A, Asensio V, Zaldibar B, Soto M, Marigómez I (2014) Toxicity assessment through multiple endpoint bioassays in soils posing environmental risk according to regulatory screen- ing values. Environ Sci Pollut Res 21(16):9689–9708]
#ref-entry[Russell WMS, Burch RL (1959) The principles of Humane experimental technique. London, Methuen, p 238]
#ref-entry[Saili KS, Cardwell AS, Stubblefield WA (2021) Chronic toxicity of cobalt to marine organisms: application of a species sensitiv- ity distribution approach to develop international water quality standards. Environ Toxicol Chem 40(5):1405–1418 Sánchez-Bayo F, van den Brink P, Mann R (eds) (2011) Ecological impacts of toxic chemicals.]
#ref-entry[Bentham Books, p 288.]
#ref-entry[Stephan CE, Mount DI, Hansen DJ, Gentile JH, Chapman GA, Brungs WA (1985) Guidelines for deriving numerical national water quality criteria for the protection of aquatic organisms and their uses. US EPA Report No. PB-85–227049. Washington DC, US EPA, P 54. Available at: https:/​/www.epa.gov/sites/default/ files/2016-02/documents/guidelines-water-quality-criteria.pdf \[Accessed 24 Feb 2022\] Suter II GW (2016) Ecological risk assessment.]
#ref-entry[Boca Raton, CRC Press, p 680]
#ref-entry[Thorley J, Schwarz C (2018) ssdtools: species sensitivity distributions. R package version 0.0.1. Available at: https:/​/github.com/bc- gov/ssdtools \[Accessed 10 Oct 2021\] Underwood AJ (1994) Things environmental scientists (and statisticians) need to know to receive (and give) better statistical advice. In: Fletcher D, Manly B (eds) Statistics in ecology and environ- mental monitoring. University of Otago Press, Dunedin, pp 33–61 van Dam RA, Harford AJ, Houston MA, Hogan AC, Negri AP (2008) Tropical marine toxicity testing in Australia: a review and recommendations. Australasian J Ecotoxicol 14(2/3):55–88 van Dam JW, Trenfield MA, Harries SJ, Streten C, Harford AJ, Parry D, van Dam RA (2016) A novel bioassay using the barnacle Am- phibalanus amphitrite to evaluate chronic effects of aluminium, gallium and molybdenum in tropical marine receiving environ- ments. Mar Pollut Bull 112(1–2):427–435 van den Brink PJ, Boxall AB, Maltby L, Brooks BW, Rudd MA, Backhaus T, Spurgeon D, Verougstraete V, Ajao C, Ankley GT, Apitz SE (2018) Toward sustainable environmental quality: priority research questions for Europe. Environ Toxicol Chem 37(9):2281–2295]
#ref-entry[Van Dorst J, Wilkinson D, King CK, Spedding T, Hince G, Zhang E, Crane S, Ferrari B (2020) Applying microbial indicators of hydrocarbon toxicity to contaminated sites undergoing biore- mediation on subantarctic Macquarie Island.]
#ref-entry[Environ Pollut 259:113780]
#ref-entry[Wang Z, Kwok KWH, Lui GCS, Zhou GJ, Lee JS, Lam MHW, Leung KMY (2014) The difference between temperate and tropical saltwater species’ acute sensitivity to chemicals is relatively small. Chemosphere 105:31–43]
#ref-entry[Warne MStJ (1998) Critical review of methods to derive water quality guidelines for toxicants and a proposal for a new framework. Supervising Scientist Report 135. Supervising Scientist, Canberra, Australia. ISBN 0 642 24338 7, p 92. Available at: https:/​/www. environment.gov.au/system/files/resources/aed1c9d2-7115-44e1- a9e5-495e7da24eb5/files/ssr135.pdf \[Accessed 15 Oct 2021\] Warne MStJ, Batley GE, van Dam RA, Chapman JC, Fox DR, Hickey CW, Stauber JL (2018) Revised method for deriving Aus- tralian and New Zealand water quality guideline values for tox- icants—update of 2015 version. Prepared for the revision of the Australian and New Zealand Guidelines for Fresh and Ma- rine Water Quality. Canberra: Australian and New Zealand Gov- ernments and Australian state and territory governments, p 48. Available at: https:/​/www.waterquality.gov.au/sites/default/fi- les/documents/warne-wqg-derivation2018.pdf \[Accessed 24 Oct 2021\] Warne MStJ, Smith RA, Turner RDR (2020) Analysis of mixtures of pesticides discharged to the Great Barrier Reef, Australia. Envi- ron Pollut 265]
#ref-entry[Part A:114088]
#ref-entry[Zhu B, Liu L, Li DL, Ling F, Wang GX (2014) Developmental toxicity in rare minnow (Gobiocypris rarus) embryos exposed to Cu, Zn and Cd. Ecotoxicol Environ Saf 104:269–277 Open Access This chapter is licensed under the terms of the Creative Commons Attribution 4.0 International License (http:/​/creativecom- mons.org/licenses/by/4.0/), which permits use, sharing, adaptation, distribution and reproduction in any medium or format, as long as you give appropriate credit to the original author(s) and the source, provide a link to the Creative Commons license and indicate if changes were made. The images or other third party material in this chapter are included in the chapter’s Creative Commons license, unless indicated other- wise in a credit line to the material. If material is not included in the chapter’s Creative Commons license and your intended use is not permit- ted by statutory regulation or exceeds the permitted use, you will need to obtain permission directly from the copyright holder.]

