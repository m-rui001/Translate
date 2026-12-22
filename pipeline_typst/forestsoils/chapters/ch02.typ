#import "../template.typ": *

#chapter-title[第 2 章　土壤碳]

#author-line[Erin Berryman, Jeffrey Hatten, Deborah S. Page-Dumroese, Katherine A. Heckman, David V. D’Amore, Jennifer Puttere, Michael SanClements, Stephanie J. Connolly, Charles H. (Hobie) Perry, and Grant M. Domke]

#affil-block(("E. Berryman (*) USDA林务局州与私人林业部森林健康保护处，Fort Collins，CO，USA", "美国农业部林务局森林健康评估与应用科学团队，Fort Collins，CO，USA 电子邮箱：Erin.berryman@usda.gov", "J. Hatten 俄勒冈州立大学林学院森林工程、资源与管理系，Corvallis，OR，USA", "D. S. Page-Dumroese USDA林务局落基山研究站，Moscow，ID，USA", "K. A. Heckman 美国农业部林务局北方研究站，Houghton，MI，USA", "D. V. D’Amore 美国农业部林务局太平洋西北研究站，Juneau，AK，USA", "J. Puttere 美国内政部土地管理局，Springfield，OR，USA", "M. SanClements 国家生态观测网络，Boulder，CO，USA", "S. J. Connolly 美国农业部林务局北方研究站，美国宾夕法尼亚州纽敦斯奎尔", "C. H. (Hobie) Perry · G. M. Domke 美国农业部林务局北方研究站，美国明尼苏达州圣保罗",))

== 引言

土壤有机质（OM）是一种由碳（C）和其他元素组成的广泛分布的物质。它包括 O 层（如凋落物和半腐层）、矿质土壤基质中衰老的植物材料、死亡生物体（包括大型生物和微生物）、微生物和根系分泌物，以及附着在矿物表面的有机物质。土壤有机碳（SOC）是土壤中非常活跃的组分；每年，土壤中微生物处理的 SOC 量大致等于植物残体输入的量。SOC 广泛存在的动态特性是 SOC 所提供的生态系统服务，即“人们从生态系统中获得的惠益”（Millennium Ecosystem Assessment 2003）的关键。

#boxhead[专栏 2.1 与土壤有机碳有关的工具和研究需求]

#li[一种将关于新 SOC 范式的知识传递给森林和牧场管理者的机制，并利用该知识制定积累 SOC 的最佳管理实践]

#li[面向管理应用设计的 SOC 稳定性和脆弱性定量模型（如带有 SOC 模块的 Forest Vegetation Simulator）]

#li[改进生态立地描述与影响 SOC 的管理措施之间的关联]

#li[多个机构和采样计划之间 SOC 数据的同步]

#li[将森林健康和抗旱性与 SOC 变化联系起来的模型]

土壤有机碳是土壤健康的重要指标。土壤健康是指“土壤作为健康生态系统组成部分有效发挥功能的能力”（Schoenholtz et al. 2000, p. 335）。SOC 的数量和质量与重要的土壤功能相联系，包括养分矿化、团聚体稳定性、通行性、透气性、水分保持、入渗和防洪（专栏 2.1）。反过来，这些土壤功能又与广泛的生态系统属性相关。例如，矿质土壤中高 SOC 通常与高植物生产力相关联（Oldfield et al. 2017），并随之对野生生物栖息地、分布和丰度产生积极影响。因此，当森林或草地样地的 SOC 被改变或损失时，生态系统服务可能退化。测量和监测 SOC 水平可以更全面地了解特定样地的生态系统与土壤健康；土壤健康指数纳入了 SOC 的测量指标，可用于追踪土壤健康随时间的变化以及对管理活动的响应（Amacher et al. 2007; Chaer et al. 2009）。促进养分储存——土壤 C 含量高的土壤往往养分含量高，促进树木和饲草的生长。约 99% 的土壤氮（N）存在于 SOM 中。此外，SOM 提供了大部分阳离子交换量，这对于使养分可供植物根系利用至关重要。改善土壤结构——SOM 通过黏附和缠绕将土壤颗粒结合在一起，减少侵蚀，并允许根系移动以及获取养分和水分。作为巨大的生物碳库——通过稳定机制（见正文），土壤 C 的形成补给全球 C 的主要储库。在适当管理下，土壤 C 储存的增加量可以大到足以抵消一部分人为温室气体排放。增强植物碳固存——通过增加养分和水分有效性，土壤 C 和有机质含量高的土壤支持森林、牧场和荒地的生长增加，从而导致对大气 CO₂ 的吸收增加。增加生态系统水分储存——通过改善土壤结构并增加土壤的有效表面积，SOM 增加了可保留在土壤中供植物和下游使用的水量，减少了蒸发和径流损失。净化饮用水——SOM 对持水能力和土壤结构的影响有助于增强土壤对侵蚀的抵抗力。土壤有机质还在降低污染物的生物有效性方面发挥作用。这些功能促成了 SOM 在净化人类用水方面的强大作用。解毒土壤——通过影响养分有效性和土壤结构，以及作为微生物的能量来源，SOM 在维持土壤健康方面发挥重要作用。通过降低化合物的含量、生物有效性和迁移性，SOM 支持土壤对因化学品泄漏或污染而产生的污染物进行解毒的能力。

#boxhead[框 2.1 土壤有机质与土壤碳的益处 土壤碳（C）是土壤有机质（SOM）的主要组分，为森林、牧场和其他荒地的功能提供多种益处。此外，土壤碳还与许多增强生态系统服务的其他性质相关，因此是土壤健康的有力指标。这些生态系统服务中有许多是相互依存的：促进土壤碳积累会引发连锁反应，最终改善生态系统健康的诸多方面。土壤碳和土壤有机质的益处包括：]

土壤构成全球陆地有机碳最大的碳库，据估计，在土壤表层 2–3 m 中约有 2.27–2.77 × 10¹⁵ kg 或 2270–2770 拍克（Pg）的碳（Jackson et al. 2017）。这一碳库是大气碳库和生物碳库的两到三倍。北美和美国的土壤（所有土纲）在表层 1 m 中分别储存约 366 Pg C 和 73.4 Pg C（Liu et al. 2013; Sundquist et al. 2009; USGCRP 2018）。美国的大部分土壤有机碳（SOC）储量位于森林（图 2.1）、湿地和牧场等非集约经营的土地上（Liu et al. 2012, 2014）。在各种土地利用类型中，大部分 SOC 集中在近地表，在那里可能容易损失；北美 74.5% 的 SOC 存在于矿质土壤表层 30 cm 内（Batjes 2016; Scharlemann et al. 2014）。大多数 SOC 库的评估仅代表矿质土壤 SOC，而忽略了位于矿质土壤之上的有机土壤层位，尽管 O 层作为构建 SOC 的有机质来源十分重要。在本章中，当我们谈论矿质土壤之上的有机土壤层位时，将使用“O 层”和“森林地被物”；讨论以矿质为主的土壤层位时使用“矿质土壤”；SOC 指矿质土壤有机碳；“土壤”指从 O 层及其以下的所有部分。如果将 O 层纳入上述估算，全球 SOC 库估算值将增加约 43 Pg（Pan et al. 2011），约占 SOC 总库的 2%。然而，O 层在森林中比在牧场中更为重要。Domke 等人（2016, 2017）发现，森林地被物 O 层约占 SOC 库的 12%；在所有美国农业部林务局（以下简称林务局）森林资源清查与分析（FIA）样地中，森林 SOC 密度约为 63 Mg ha−1，凋落物约为 8 Mg ha−1（图 2.2；框 2.2）。

准确评估并持续监测国家 SOC 储量是理解管理活动如何影响这一国家资源的关键第一步。由于 SOC 库相对于其他碳库（尤其是大气）而言十分庞大，SOC 的微小变化即可引起大气二氧化碳（CO₂）浓度的巨大变化。例如，全球上层 3 m 的 SOC 减少 5%，将导致 117 Pg 的碳释放到大气中，使大气碳库（2013 年为 829 Pg）增加 14%，即 CO₂ 从 400 ppm 升至 456 ppm。反之，在这一巨大碳库中固存一小部分，就会转化为具有全球意义的可观增量。样地水平的研究表明，重新造林以及其他土地利用和管理变化可使 SOC 增加 0.1–0.4 Mg C ha−1 year−1，而一项全国尺度（美国本土）的分析表明，重新造林后的表土每年累积 13–21 × 10⁹ kg 或 13–21 太克（Tg）碳，并有可能在一个世纪内额外固存数百太克碳（Nave et al. 2018）。

#fig("2.1", "/figures/fig_2_1.png", [图 2.1(a) 在林务局森林清查与分析样地上预测的土壤碳储量分布图。(b) 这些样地上土壤碳储量预测的不确定性分布图。（来源：Domke et al. 2017）], width: 11.82cm)

在过去几十年中，已有若干协调一致的工作以统计学上稳健的方式评估国家级土壤有机碳（SOC）储量（专栏 2.2）。此类评估为检测美国 SOC 的未来变化提供了基线。然而，国家尺度的评估存在一些局限性。其中之一是全国各地土壤深度乃至 SOC 储量的差异。大多数评估不考虑 1 m 以下的土壤，尽管更深的土壤可能是重要的 SOC 库（Harrison et al. 2011）。

#fig("2.2", "/figures/fig_2_2.png", [图 2.2(a) 在林务局森林清查与分析样地上预测的凋落物（森林地表）碳储量分布图。(b) 这些样地上凋落物碳储量预测的不确定性分布图。（来源：Domke et al. 2016）], width: 12.43cm)

此外，在任何针对特定样地的 SOC 研究中，由于土壤异质性（图 2.1b）以及采样和测量误差，难以检测到小于约 25% 的 SOC 变化（例如 Homann et al. 2001）。尽管控制实验（如实验室培养）表明某些 美国农业部林务局的森林清查与分析（FIA）计划（https://www.fia.fs.fed.us/ library/brochures/docs/Forest\_Health\_Indicators.pdf）报告全国森林资源的状况与趋势，涵盖所有所有权类型。FIA 的野外调查收集以下信息：林地面积及其位置；树木的树种、大小和健康状况；以及树木总生长量、死亡量和因采伐与土地利用变化而移除的量。2000 年，林务局在若干方面大大增强了 FIA 计划。它从周期性调查转变为年度调查（野外调查组每 5 年或 10 年返回每个样地一次），并将数据收集范围扩大到在部分样地子样本上包括土壤、林下植被、树冠状况、粗木质残体和地衣群落组成。它还提高了我们分析和发布基础数据以及由此衍生的信息和知识产品的能力。为便于森林 SOC 估算，FIA 在可重复的深度区间（0–10 cm、10–20 cm）收集凋落物厚度与质量、碳含量、矿质土壤容重和岩石体积分数等数据（O’Neill et al. 2005）。这些测量可与其他样地属性和辅助信息结合，用于在国家尺度上生成稳健且统计学上可靠的森林地表与凋落物碳（Domke et al. 2016）以及 SOC（Domke et al. 2017）估算。FIA 相对于其他评估工作的一大优势在于调查的重复性；最终或许能够检测到土壤性质随时间的变化。然而，采集土壤数据的 FIA 样地子样本的空间密度非常低（每 103,000 ha 1 个样地），因此次国家尺度的评估应考虑额外的土壤数据，例如由国家森林或自然资源保护局（NRCS）收集的数据。

#boxhead[专栏 2.2 评估国家土壤有机碳储量 已有许多工作致力于在国家尺度上表征土壤有机碳（SOC）。准确核算 SOC 的一个主要挑战是 SOC 含量的高度空间变异性，这导致很大的不确定性，并可能妨碍检测随时间的变化。每项工作的目标和目的略有不同，但都强调数据的免费与开放获取。]

快速碳评估（RaCA；https://www.nrcs.usda.gov/wps/portal/nrcs/detail/soils/survey/?cid=nrcs142p2\_054164）于2010年启动，是由NRCS牵头的一项有组织、协调一致的行动，旨在采用一致且可重复的方法在美国全国范围内系统采样并测定土壤有机碳（SOC）。数据旨在反映不同土地覆盖和不同农业管理方式下全国SOC清单的时间断面状况。该评估在全国采样了6017个样地，并强调采用统计上可靠且可辩护的方法。RaCA数据即将开展的分析将全面核算美国各主要土地利用类别下的SOC储量，而不论生态系统类型或土地所有权状况如何。

国家合作土壤调查（NCSS；https://www.nrcs.usda.gov/wps/portal/nrcs/main/soils/survey/partnership/ncss）是由联邦、区域、州和地方机构以及私营实体和机构组成的全国性合作伙伴关系，其建立目的是采用一致的方法记录土壤分类。参与方相互合作，采用共同或共享的程序收集土壤信息。自然资源保护局在县一级开展土壤调查。林务局在其许多国家森林中开展土壤调查，内政部的国家公园管理局也在一些国家公园中开展土壤调查。NCSS的一项重要成果是网格化土壤调查地理（gSSURGO）数据库，这是一个空间数据图层（10 m分辨率），包含由已制图并划定为“制图单元”的土壤系列所衍生的各种土壤属性。每个制图单元都与一个综合数据库中的特定土壤属性相关联，该数据库包括SOC。然而，gSSURGO并非旨在成为统计上稳健的SOC图。特定土壤属性的空间精度未予界定，且在美国各地可能差异很大。此外，gSSURGO在缺乏土壤调查数据的区域存在空白，例如尚未制图的地区或县。

国际土壤碳网络（ISCN；https://iscn.fluxdata.org）是一个特设研究协调网络，它“促进数据共享、汇集数据库、识别数据覆盖空白，并支持在景观、气候、土地利用和生物变量背景下对土壤碳进行空间显式评估”（ISCN n.d.）。数据源自独立研究项目，因此代表了广泛的地理覆盖范围、时间分辨率和研究方法。扰动会引起变化（如土壤增温），但在野外可能难以检测到这种变化。样品中包含大于2 mm的石砾、质地的变化以及SOC储量对容重的敏感性，都会导致SOC评估的误差（Jurgensen et al. 2017; Page-Dumroese et al. 1999）。改进的测量技术和考虑不同不确定性来源的统计方法可能有助于克服这些挑战，并能够检测到SOC更细微的变化。

尽管对于国家土壤碳核算目的而言必不可少，但像 FIA 这样的全国性评估由于空间分辨率较粗，可能无助于应对区域或地方的管理挑战。1976年，《国家森林管理法》颁布，提出了三点要求，这些要求使得有必要在国家森林开展土壤监测与分析，以为规划提供依据。第一点是土地管理不得对立地生产力造成实质性或永久性损害。第二，只有在土壤、坡度或流域状况不会遭到不可逆破坏的地方才能采伐树木。最后，采伐必须保护土壤、流域、鱼类、野生动物、游憩和美学资源。为支持国家森林管理者的决策，全国范围内制定了土壤监测标准与指南，用以确定基线土壤性质并识别与采伐相关的变化（Neary et al. 2010）。此外，许多国家森林已制定并维持了适合自身需求的独特土壤监测方案。例如，西弗吉尼亚州的莫农加希拉国家森林（Monongahela National Forest）拥有一项长期运行的土壤监测计划（\>20年），其源于了解酸沉降对土壤和水体健康影响的需求。需要认识到的是，国家森林系统数据可能不包含土壤有机碳（SOC），也未纳入国家尺度的评估。许多国家森林缺乏采样和分析采伐单元土壤与植被变化的资金和人员，这阻碍了地方管理者在制定管理计划时考虑 SOC 的效益与影响。利用激光雷达（LiDAR）或高分辨率卫星影像的遥感技术有助于量化地上森林碳（如 Gonzalez et al. 2010）；在数据可获取的情况下，还可通过将近红外反射高光谱近地数据与遥感数据相结合来预测 SOC（Gomez et al. 2008）。然而在大多数情况下，量化 SOC 变化的努力必须依靠归档土壤样品结合新的采样与分析，以确定表层和亚表层碳库大小的变化。

== 矿质土壤有机碳稳定性与脆弱性的机制：一种新兴范式

长期以来，我们对 SOC 分布与脆弱性的理解受制于沿用数十年的传统 SOC 概念模型。技术进步使得能够在精细尺度上对 SOC 与矿质土壤的相互作用开展分子和微生物研究，由此正在形成一个新的 SOC 稳定化与去稳定化概念框架，从而提高了我们预测 SOC 行为的能力。在矿质结合态 SOC 的来源与稳定机制方面，我们的认识已取得重要进展。

有机质质量被用作一个概括性描述符，指有机质（OM）化学结构与元素组成的综合特征，这些特征影响分解过程。历史上曾认为，生物体有效分解 OM 的能力与该物质的分子组成（如木质素含量）和养分浓度（如氮（N））直接相关。这些概念在描述有机土壤或有机土壤层的分解动态时仍然有用，但 OM 质量的度量一直难以确定。此外，当试图描述以矿质材料为主的土层中 SOC 的动态时，这些概念便不再适用。

地上来源（如凋落物）与地下来源（如细根）对土壤有机碳（SOC）的相对重要性，是理解干扰和管理对 SOC 影响的关键。现已认识到，在许多生态系统中，大部分 SOC 来源于根系输入而非地上输入。事实上，根系输入对 SOC 的贡献可能是地上来源的五倍（Jackson et al. 2017）。矿质土壤与根系的紧密结合，可能是根系对 SOC 具有不成比例重要性的首要原因。历史上，人们关注的重点一直是森林地表物质质量或凋落物层深度；然而，人们日益认识到细根生产和周转作为有机质（OM）输入的作用。这一认识将对我们预测 SOC 对影响地上和地下 OM 来源的干扰的响应能力产生重要影响。

旧范式认为，进入土壤的 OM 有三种可能的归宿：(1) 以 CO₂ 形式损失到大气中，(2) 结合进入微生物生物量，或 (3) 作为腐殖物质被稳定化（Schnitzer and Kodama 1977; Tate 1987）。腐殖物质被描述为难降解的、深色的、异质性的高分子量有机化合物，可根据其在酸性或碱性溶液中的溶解度分离为若干组分（Sutton and Sposito 2005）。分析技术的进步已揭示，SOC 主要由可鉴定的生物聚合物组成，而人们所认为的腐殖物质的存在，实际上是用于提取该物质的程序所造成的人为产物（Kelleher et al. 2006; Kleber and Johnson 2010; Lehman and Kleber 2015; Marschner et al. 2008）。

使用旧范式时，难以预测 SOC 库的长期行为。被认为化学上难降解且抗分解的化合物（如木质素）有时周转迅速，而被认为易变的化合物（如糖类）却被证明可持续存在数十年（Grandy et al. 2007; Kleber and Johnson 2010; Schmidt et al. 2011）。这些不一致揭示了旧范式的关键误解，使其无法对 SOC 对变化的脆弱性作出可预测的理解。由于这些缺陷，土壤科学家用于描述 SOC 及其稳定化的概念模型正在经历范式转变，转向强调土壤中微生物与矿物之间复杂相互作用的模型。

这一理解 SOC 稳定性的新范式假定，SOC 存在于一个微生物可及性的连续体上，从游离的、未受保护的颗粒物质和溶解态 OM，到通过与矿物表面结合或被包蔽于土壤团聚体内（或两者兼有）而免受生物降解的稳定化有机物质（图 2.3）（Lehman and Kleber 2015）。在这一范式下，微生物群落与土壤矿物的相互作用，而非 SOC 本身固有的特性，是 OM 稳定化和生物降解途径的主要调控因素。这些因素可能更准确地预测 SOC 库的行为，也比 SOC 的分子特性更易于测定，从而为管理带来了新的可能性。

#fig("2.3", "/figures/fig_2_3.png", [图 2.3(a) 土壤有机碳（SOC）稳定性新范式的概念模型。(1) SOC 最初以凋落物形式进入土壤，即沉积于土壤表面或地下的衰老凋落物、根系及其他形式的有机质（OM）。(2) 微生物底物利用效率（SUE）决定凋落物的分解产物是保留为颗粒有机质（POM），还是用于构建微生物细胞并最终成为溶解性有机质（DOM）。(3) POM 在团聚体（Ag.）内得到稳定，而 DOM 则在矿物表面得到稳定。(b) 按土壤组分划分的放射性碳丰度。这些不同的稳定途径导致不同的稳定性，如 14C 丰度所示。游离/轻组分未得到稳定，年龄最年轻，表明其周转迅速。闭蓄组分和重组分得到稳定，周转较慢，因此 14C 年龄较老。(c) 按土壤组分划分的碳分布。矿质土壤中的大部分土壤碳存在于与矿物表面结合的重组分中], width: 15.80cm)

在新范式下，吸附于矿物表面和闭蓄于团聚体内部是 SOC 稳定的基本机制。OM 是吸附于矿质土壤颗粒表面还是被闭蓄，部分取决于 SOC 的化学特征，以及微生物是同化 SOC 还是将其用作能源。底物利用效率（SUE；即底物被同化与被矿化或呼吸的比例）概念的发展发现，生物体有效分解 OM 的结构组分并将其转化为稳定 SOC 的能力，不仅与 SOC 的化学特征有关，还与土壤微生物群落的组成有关（Cotrufo et al. 2013）。当微生物将凋落物的分解产物用作能源时（低 SUE），该组分保留为稳定在团聚体内的颗粒态 OM。用于构建微生物细胞的凋落物（高 SUE）则在矿物表面得到稳定，并最终因微生物分泌和解体或裂解而成为溶解态 OM。团聚体稳定和矿物稳定的碳库容量有限，据称会在某一水平上达到饱和。相比之下，游离颗粒态物质被认为没有上限阈值，或阈值非常高。

无论 OM 是在团聚体内稳定、通过吸附于矿物表面稳定、在深层稳定，还是在炭等难分解物质中稳定，稳定 SOC 的存在都被认为是一种生态系统属性：即由不同碳库及其物理环境之间物质或能量交换而产生的属性。因此，理解对 SOC 总体驻留时间及其对变化环境的响应十分重要的机制（Schmidt et al. 2011），对于监测和管理 SOC 将具有重要价值。对这一范式的进一步发展和研究，可能会发现若干相互作用的土壤碳稳定途径，其中涉及微生物可及性和化学难降解性。

== 新范式在评估土壤碳脆弱性中的应用

土壤有机碳（矿质土壤和O层）对变化的脆弱性是指土壤有机碳在面对扰动时发生变化的易感性。变化既可以指增加也可以指减少，但通常关注的是土壤有机碳的损失。土壤有机碳的脆弱性可以用抗性和恢复力（定义见下文）来描述。土壤碳库可以抵抗扰动造成的损失，也可以具有恢复力并在扰动后恢复损失的土壤有机碳。不受扰动影响的系统（图2.4中的情景1）被认为对变化具有抗性。然而，因扰动而损失土壤有机碳、并在扰动后重新获得损失土壤有机碳的系统具有恢复力但不具有抗性（图2.4中的情景2）。在情景3（图2.4）中，系统既未抵抗扰动也未恢复，因此既无抗性也无恢复力。

#fig("2.4", cetz-fig("2.4"), [图2.4 土壤有机碳（SOC）对扰动响应的示意图。(a) 土壤有机碳对变化的脆弱性取决于变化的时间尺度、频率和幅度以及恢复情况。在情景1中，土壤碳随时间保持稳定，而在情景2和3中，扰动导致土壤有机碳减少。在情景2中，土壤有机碳恢复到扰动前水平；在情景3中则没有恢复。(b) 随时间变化的平均土壤有机碳含量在从未损失土壤有机碳的情景1中最高，其次是情景2和情景3], width: auto)

这些概念之所以重要，是因为土壤有机碳的损失和恢复可以在长时间尺度上影响景观的碳储存。因此，需要在更大的地理范围和时间尺度上考虑土壤有机碳管理及其对变化的响应的意义。由于景观上和时间上扰动及其发生后时间的异质性，抵抗变化的系统（情景1）随时间将在景观中储存最多的土壤有机碳，其次是情景2，然后是情景3。因此，这些系统中土壤有机碳的相对脆弱性从情景3到情景1递增，其中情景3最容易发生损失。

土壤有机碳对变化的脆弱性取决于特定的驱动力（如气候变化、火 regime 转变、入侵物种、扰动）。此外，驱动变量之间通常存在相互作用。例如，野火发生的增加很可能先于气候变化引起的生态系统转变。这种情况可能导致情景3，即土壤有机碳损失且未恢复。人类可以通过某些管理决策加速此类土壤有机碳含量的转变，例如集约化森林采伐或可能易受气候变化引起的物种转变影响的放牧区（Noss 2001; McSherry and Ritchie 2013）。随着这一新的土壤有机碳范式，出现了一种研究和预测土壤有机碳对扰动、气候、环境变化或管理响应的新方法。任何碳库的稳定性取决于其通量（输入和输出）的大小及其控制因素（图2.5）。输入是初级生产者固定并经非生物过程（如火灾）改变的碳的数量和质量；输出受微生物可及性和微生物活动的调控。任何改变(1) 有机质输入数量、(2) 有机质输入质量、(3) 微生物可及性或(4) 微生物活动的因素都将影响土壤有机碳库的大小和稳定性。可能影响这些输入和输出的因素示例列于下文，并将在后续段落中结合具体扰动加以引用。

#fig("2.5", cetz-fig("2.5"), [图 2.5 示意图，展示土壤有机碳（SOC）库与其输入和输出保持平衡，而这些输入和输出受初级生产、输入物质量、对 SOC 微生物可及性的调控因素以及微生物活性所调控], width: auto)

影响有机质输入数量的变化——生产力的转变；因火烧、采伐或覆盖而移除或添加生物量 影响有机质输入质量的变化——物种变化；生产分配的变化（尤其是地下与地上生产的对比）；生物质经热解转化 影响微生物可及性的变化——团聚体破坏；氧化还原活性矿物的失稳；活性矿物的输入（如灰分沉降）；有机碳饱和状态的变化；SOC 输入质量和数量的变化，可能影响激发效应（激发稳定化 SOC 的分解）；通过侵蚀与沉积、淋溶、生物扰动及其他影响使 SOC 随深度的分布发生变化 影响微生物活性的变化——土壤温度和水分、养分有效性、冻融格局、氧气有效性（即氧化还原）、pH 或盐度的变化；由除草剂等物质添加或酸沉降带来的氮和硫添加所引起的养分状况变化

== 关键干扰下的土壤碳脆弱性

=== 气候变化与二氧化碳浓度升高

作为土壤形成的一个主要因素，气候对 SOC 循环具有深远影响（Jenny 1941）。随着温度升高和降水格局变化导致森林与牧场植物群落发生转变，有机质输入的数量和质量将受到影响（Clark et al. 2016）。温度和水分变化改变矿物络合与淋溶速率，可能影响微生物可及性。最后，微生物活性本身对温度和水分有效性的变化十分敏感。除与气候直接相关的变化外，CO₂ 浓度升高将改变植物生产力，影响输入土壤的碳数量，以及根系和地上部分对 SOC 的相对贡献，可能增加源自根系的有机质输入（Phillips et al. 2012）。一些研究还表明，凋落物质量将发生变化，或可能发生物种更替，从而改变输入土壤的碳质量（MacKenzie et al. 2004）。

气候变化对 SOC 的影响已通过操控实验、生态系统建模以及沿气候梯度（气候序列）的野外采样进行评估。在全球范围内，土壤培养研究报告称，在较高温度下， bulk soil 中 SOC 的损失增加（如 Sierra et al. 2015）。随着永久冻土融化且分解作用增强，北纬地区预计将承受这种损失的主要冲击，土壤增温实验已证明了这一点（Schuur et al. 2015）。尽管有迹象表明 SOC 矿化增加，但耦合的地球系统-气候模型表明全球 SOC 库变化为 −72 至 +253 Pg（USGCRP 2018）。增温下 SOC 增加的预测主要是模型模拟的北纬地区土壤 SOC 增加的结果，其驱动因素是植物生产力提高对土壤碳输入的影响（Genet et al. 2018）。近期野外实验表明，苔原灌木扩张这一与气候变化相关的现象也可能促进 SOC 的稳定（Lynch et al. 2018）。土壤-植物系统对增温的这种复杂响应凸显了采用多层面方法理解气候变化对 SOC 储量影响的重要性。

气候序列法是一种可能比短期培养更好地近似土壤有机碳（SOC）对气候变化的整个生态系统、较长期响应的方法。有一些迹象表明，与较冷地区相比，较暖地区的SOC有所减少（Lybrand et al. 2017; Wagai et al. 2008）。沿着一条热带森林时间序列，尽管植物驱动的输入大幅增加，SOC储量或稳定性在变暖温度梯度上并未呈现趋势（Giardina et al. 2014）。这些结果表明，温度驱动的稳定SOC减少可能抵消气候变化下预计的SOC输入增加。此类预测强调了在变暖气候下维持容重、通气性以及其他促进团聚体和矿物结合稳定的土壤性质的必要性。

二氧化碳施肥对植物生长的效应可能导致某些生态系统中植物生产力的增加（Hickler et al. 2008）或凋落物质量的变化（如 Henry et al. 2005）。历史上，较高的生产力被认为会增加SOC储量（Harrison et al. 1993）。然而，大规模CO₂富集实验的结果并未显示CO₂施肥导致SOC的显著增加（Hungate et al. 1997; Schlesinger and Lichter 2001）。这些实验中增加的碳输入被发现不成比例地分配到了快速循环的、非稳定的SOC库中。此外，根系分泌物的增加已被证明在许多土壤中具有激发效应，刺激了先前通过矿物结合稳定的SOC的分解（Sulman et al. 2014）。

降水变化可能以独立于单纯增加或减少平均土壤水分的方式影响SOC循环，其效应在草地和荒漠等干旱与半干旱生态系统中尤为显著。降雨时间的改变，而非仅仅是降雨量的改变，已被证明可通过酶和养分动态改变微生物活动（Ladwig et al. 2015）。降水事件的大小和时间影响事件之间的土壤水分水平，对干旱系统中碳的微生物矿化具有强烈的控制作用（Cable et al. 2008）。此外，从较小、较频繁的降雨事件转向较少、较大的降雨事件可以提高干旱草地的生产力，从而增加土壤有机质的输入（Thomey et al. 2011）。尽管该主题仍需更多研究，尤其是在半干旱林地中，但降雨格局变化引起的微生物活动和植物生产的改变很可能影响水分受限生态系统中的SOC储存。然而，对降水影响SOC的认识进展仍被降水变化预测中的巨大不确定性所掩盖（IPCC 2014）。

=== 火

火可通过改变输入土壤（如森林地表）的碳的数量和质量，以及影响控制微生物活性和土壤有机碳可获取性的条件，对土壤有机碳产生诸多影响。火，无论是计划烧除还是野火，都对土壤有机碳具有重要的一阶效应，这些效应与火的强度和加热持续时间相关（Neary et al. 1999）。使表层有机质矿化的火会减少总碳库（土壤有机碳加森林地表）以及输入土壤有机碳的有机质。有机土壤（如泥炭地）中的火难以控制，可持续很长时间，并燃烧大量土壤有机碳（Reddy et al. 2015）。在矿质土壤中，野火中至少部分消耗 O 层是常见的，尤其是在表层附近可燃物载量高的灌木或森林立地（Neary et al. 1999）。即使是受控的计划烧除也能产生足够的热量来消耗森林地表并减少 O 层和土壤有机碳储量（Boerner et al. 2008; Sackett and Haase 1992; Sánchez Meador et al. 2017）。

取决于土壤容重和母质，土壤加热通常在矿质土壤剖面中随深度强烈衰减，浅至 2.5 cm 的深度在轻度地表火期间可能对土壤有机碳燃烧有良好的缓冲（DeBano et al. 1977）。尽管如此，鉴于表层土壤有机碳浓度高，火期间通过燃烧造成土壤有机碳大量损失的可能性仍然存在。当土壤温度超过约 150 °C 时，土壤开始损失大量土壤有机碳，这一温度在许多火烧期间的表层土壤中以及在中等或高强度火烧期间大于 2.5 cm 的深度均可达到（Araya et al. 2017; Neary et al. 1999）。先前的研究已量化了土壤有机碳不同化学组分损失时的土壤加热阈值（González-Pérez et al. 2004）；然而，鉴于新的土壤有机碳范式，团聚体的损失可能是火后土壤有机碳总体储量更有价值的指标。在一项土壤加热实验室实验中，暴露于高强度、高烈度火预期温度下的土壤，其储存在大团聚体中的土壤有机碳比例低于暴露于低温下的土壤（Araya et al. 2017）。即使是低烈度和中等烈度火烧中出现的温度，如果持续时间足够长，也能使土壤团聚体退化（Albalasmeh et al. 2013）。该领域的进展仍受限于对常用的火烧烈度指标（如树冠或枯枝落叶层消耗）与可测量的土壤效应之间关系缺乏理解（Kolka et al. 2014）。

通过燃烧造成的一阶土壤有机碳损失可能被热改性的碳（如烟炱、木炭或生物炭，统称为热解碳（pyC））的生成部分抵消。然而，仅凭一次火可能难以检测到热解碳的显著增加。控制热解碳形成和积累的因素很复杂，且可能因土壤类型、气候和生态系统而异（Czimczik and Masiello 2007）。在科罗拉多州一个易发火的西黄松（Pinus ponderosa）林中，近期火烧区与未火烧区之间的土壤热解碳含量没有差异，这意味着侵蚀或以往火烧的遗留效应（或两者兼有）对现今热解碳含量起作用（Boot et al. 2015）。在同一场野火中，发现火后侵蚀和沉积是热解碳空间分布的重要控制因素（Cotrufo et al. 2016）。DeLuca and Aplet（2008）估计，木炭可能占温带针叶林矿质土壤总碳的 15–20%，且某些森林管理活动（如 Salvage logging、间伐）可能减少土壤热解碳含量和长期储存。

火对 O 层和土壤有机碳（SOC）的二级影响可能需要更长时间才能显现。这些效应源于火对土壤微生物生物量、土壤化学特征和植物生产力的直接影响。在高强度野火之后，土壤微生物群落的组成和规模可能发生变化，进而影响微生物对 SOC 的转化（Knelman et al. 2017; Prieto-Fernández et al. 1998）。火引起的土壤 pH 升高以及氮有效性的初期增加，也可能影响微生物活性以及 O 层和 SOC 的矿化（González-Pérez et al. 2004; Hanan et al. 2016; Kurth et al. 2014; Raison 1979）。地表变暗和地表反照率降低可提高土壤温度，从而加快 SOC 矿化速率。植被丧失可减少林地地表覆盖。裸露的土壤表面易受侵蚀，使更深的 SOC 暴露于分解并以 CO₂ 形式损失。然而，火后侵蚀能否使 SOC 沉积增加到足以抵消 CO₂ 损失，尚不清楚（Cotrufo et al. 2016; Doetterl et al. 2016）。一项荟萃分析发现，火后 10 年，多个林地样点的 SOC 增加，这可归因于二级效应与热解碳（pyC）生成的共同作用（Johnson and Curtis 2001）。在反复燃烧的地区，这些火的二级效应会累积数十年，其对 SOC 的净效应可能因生态系统类型而异。最近一项荟萃分析发现，频繁燃烧的森林中 SOC 总体增加，而频繁燃烧的草地中 SOC 减少（Pellegrini et al. 2017）。这些变化被认为在很大程度上与火对养分有效性和植物生产力的影响有关。有机土壤可能因野火的间接效应而损失异常大量的碳。在多年冻土土壤中，野火增加了活动层深度，最终导致长期内以 CO₂ 形式损失的碳增加（Zhang et al. 2015a, b）。

为理解管理在火—SOC 动态中所能发挥的作用，我们可以考虑所报道的效应如何与火行为相联系，而火行为取决于可燃物载量、天气和地形。例如，采伐剩余物堆在燃烧时可产生极高的土壤温度。这些温度高于典型的全面火烧，会导致化学和微生物群落的转变，并对 SOC 的加工过程产生潜在反馈（Esquilín et al. 2007; Massman and Frank 2005）。研究发现，亚利桑那州黄松林中采伐剩余物堆在燃烧 7 个月后，矿质土壤表层 15 cm 内的 SOC 较低（Korb et al. 2004）。然而，较高的土壤湿度和近地表降低的容重可减少地表受热（Frandsen and Ryan 1986）。

#boxhead[专栏 2.2 热解碳对土壤的正效应与负效应]

热成因碳（即焦炭、生物炭、黑碳）可能并不完全遵循新兴的土壤有机碳（SOC）稳定化范式。热成因碳是有机质（OM）和化石燃料不完全燃烧的产物（见第 7 章），从焦炭到烟炱，相对于其原始有机质而言，其蚀变程度不断增加，构成一个连续谱系。研究发现，热成因碳可在土壤和沉积物中存留数百年至数千年，因此被认为抗降解。此外，热成因碳影响许多对 SOC 稳定化重要的因素。它提高阳离子交换量（Liang et al. 2006），促进水分和养分保持，并降低土壤容重，从而促进微生物活动。热成因碳还被外生菌根真菌高度利用（Harvey et al. 1976）。热成因碳抗降解的机制被认为源于其由稠合芳香环构成的复杂分子结构。然而，热成因碳常与矿物表面伴生并存在于土壤团聚体内（Brodowski et al. 2006; Wagai et al. 2009），表明它可能促进这些稳定化过程，而这些过程反过来又使其能够抵抗分解。我们目前缺乏全国尺度的土壤热成因碳估算，尽管最近一项全球分析估计热成因碳约占 SOC 总量的 14%（Reisser et al. 2016）。

通过燃烧造成的一级 SOC 损失，可能被热蚀变碳（如烟炱、木炭或生物炭，统称为热成因碳，pyC）的生成部分抵消。然而，仅凭一次火灾可能难以检测到 pyC 的显著增加。控制 pyC 形成与积累的因素十分复杂，且可能因土壤类型、气候和生态系统而异（Czimczik and Masiello 2007）。在科罗拉多州一处易发生火灾的黄松（Pinus ponderosa）林中，近期过火区与未过火区之间的土壤 pyC 含量没有差异，这意味着侵蚀或以往火烧的遗留效应（或二者兼有）对现今 pyC 含量具有作用（Boot et al. 2015）。在同一场野火中，发现火后侵蚀与沉积是控制 pyC 空间分布的重要因素（Cotrufo et al. 2016）。DeLuca and Aplet（2008）估计，木炭可能占温带针叶林矿质土壤总碳的 15–20%，且某些森林经营活动（如采伐剩余物清理、间伐）可能降低土壤 pyC 含量及其长期储存。

=== 采伐与间伐

森林经营活动（如采伐和间伐）通过在林分更新过程中减少来自林地表和根系有机质的碳输入量，从而改变 SOC。此外，对土壤表面的扰动改变了温度和水分状况，进而改变了微生物的可及性和活性。

由于土壤有机碳（SOC）的高度异质性，在任何特定研究中都极难检测到森林采伐所导致的变化。许多独立实验的结果通过荟萃分析加以综合，可用于检测在各项研究中广泛一致的变化，即便异质性掩盖了单一研究内的处理效应。少数荟萃分析和综述文章得出结论：采伐的净效应是SOC减少，而森林类型和土壤类型决定碳损失的程度（Jandl et al. 2007; Johnson and Curtis 2001; Nave et al. 2010）。Nave等人（2010）报告，在所研究的所有森林和土壤类型中，采伐后SOC储量平均减少8%。即使是为生产生物质而进行全树采伐（但将根系留在土壤中），如果O层不受扰动，对矿质土壤SOC储量的长期影响也可能很小（Jang et al. 2016; Powers et al. 2005）。总体而言，已有研究表明，采伐后SOC的减少源于采伐和整地过程中的土壤扰动（Achat et al. 2015a, b; James and Harrison 2016）。然而，由于大多数研究仅关注土壤剖面的前30 cm，甚至仅关注森林地表，因此难以推进对采伐如何影响地下过程的认识。Harrison等人（2011）报告，对于多种生态系统和处理，若不采样20 cm以下的土壤，甚至无法有效估算生态系统碳的变化。因此，这些损失主要源于凋落物层质量和生长中树木的有机质输入的减少；它们也可能反映了随时间准确追踪森林地表碳所面临的采样挑战（Federer 1993; Yanai et al. 2000）。

与以木材生产为目的的采伐不同，林分疏伐是实现多种营林目标的常见措施。疏伐对SOC输入的影响因采伐剩余物管理方式而异。疏伐过程的剩余物包括被伐树木的主要部分：树干、枝条、叶片以及被切断的相关根系。所有这些组分都趋向于分解，而分解通常因物理扰动而加速。改变疏伐的时间（Schaedel et al. 2017）或强度（D’Amore et al. 2015）可能减轻碳损失。森林疏伐和竞争控制对土壤特征的影响要小得多，因此对SOC储量的影响小于森林生物质采伐作业。通过利用集约经营森林来保护天然林，也可能带来碳固存的效益（Ouimet et al. 2007），或导致碳释放到大气中（Harmon et al. 1990）。此外，已表明施用除草剂以促进幼苗生长对地上碳储存有正面影响，但对地下碳有负面影响（Markewitz 2006）。

生物质采伐以及通过焚烧或用于生物能源而移除木质残留物，在许多森林生态系统中都令人担忧，因为其对生产力（Janowiak and Webster 2010）、外生菌根（Harvey et al. 1976）、长期养分循环（Harmon et al. 1994）、土壤含水量（Maser et al. 1988）、N2 固定（Jurgensen et al. 1987）以及更新成功（Schreiner et al. 1996）可能存在不利影响。Harvey 等人（1981）指出，采伐有可能扰动土壤并减少木质残留物的数量，在干旱森林类型中尤其如此。然而，若干研究表明，粗木质残留物的保留对 SOC 或养分的影响很小（Busse 1994），这或许是因为所有土壤在某个时期都曾受到粗木质残留物的影响（Spears et al. 2003）。然而，粗木质残留物具有碳储存库的功能，可形成野生动物觅食区、增强真菌多样性、提供侵蚀控制并提高水分保持能力。此外，如果由于土壤母质化学性质以及大气沉降的历史影响而使土壤缓冲能力很低，那么生物质采伐会减少留在现场的养分总量。在因长期人为酸化、过度放牧、野火或过量有机质堆积与焚烧而导致养分极为有限的立地上，养分移除尤为显著。要评估长期可持续性，就必须了解土壤固有的化学性质与组成、对养分损失的恢复力，以及在轮伐期内或更长时间尺度上依赖于养分循环的生态系统动态（Jang et al. 2015）。

=== 牲畜放牧

草地尽管缺乏森林地被层，但可以含有大量 SOC，因为草本植物将很高比例的生物量分配给根系。草地 SOC 储量与植物生产力相关，但管理活动可对 SOC 储量产生重要影响（Silver et al. 2010）。牲畜放牧可影响众多控制 SOC 含量的因素，其相互作用复杂，因而难以预测对 SOC 的净效应。直接而言，放牧影响返回土壤的有机质数量。间接而言，放牧通过改变植物生理和生态过程而影响有机质质量。如果放牧导致的养分移除降低了草地生产力，则可能发生次级反馈。

研究表明，放牧速率、持续时间和强度可与风蚀、立地特性及恢复活动相互作用，导致 SOC 既有增加也有减少（Piñeiro et al. 2010）。食草动物通过降低植物地上部和根系的 C/N 比来改变有机质输入的质量。植物凋落物中较低的 C/N 比通过降低微生物对 N 的需求而提高分解速率和净 N 矿化；也就是说，N 储量足够高，尽管微生物同化作用会造成固持，仍能促进矿化（Frank and Groffman 1998）。分解速率的这些变化表明，微生物活性和底物利用效率发生了改变，并且尽管分解速率加快可能使更多 CO₂ 返回大气，但一部分 C 将以溶解态形式返回土壤，并可能在矿物表面被稳定化。

旨在提高饲草产量的放牧管理技术也可能增加土壤有机碳（SOC）的输入量，从而将大气中的碳积累为碳汇（Conant et al. 2001）。氮通常是限制草地初级生产力进而限制SOC含量的养分（Piñeiro et al. 2010）。通过维持氮含量和草地生产力的放牧管理系统，可以维持SOC。高载畜率往往导致产量下降（Conant et al. 2001），因此，诸如中等载畜水平下的慢速轮牧等系统将增加植被异质性并提高土壤团聚体稳定性（Conant and Paustian 2002; Fuhlendorf and Engle 2001）。

土壤稳定性对于团聚作用以及SOC的微生物可及性十分重要。放牧会加快侵蚀速率，从而使SOC从样地输出。事实上，干旱和半干旱系统中的放牧可导致土壤表层失稳，进而导致土壤养分通过风蚀和水蚀而损失（Neff et al. 2005）。土壤养分的损失会降低肥力，进而可能降低植物生产力。然而，与火烧后侵蚀一样，尚不清楚这一过程增加的沉积速率是否超过其他损失。

已有研究表明，放牧系统的当地适应性可提高净初级生产力、氮储存，并经由这些途径提高SOC储存（Piñeiro et al. 2010）。放牧系统强度的突变最终会通过放牧的直接作用改变植物群落，从而减少土壤中的净碳储存。当适应低干扰的慢生本土植物被集约放牧时，SOC会因植物根系改变、氮有效性变化、植物凋落物分解以及土壤微生物群落受调控而损失（Klumpp et al. 2009）。

SOC对放牧的响应取决于多种因素：气候、土壤性质、景观位置、植物群落组成以及放牧管理措施（Piñeiro et al. 2010; Reeder and Schuman 2002）。例如，考虑牧场对季节性干旱的敏感性有助于预测放牧对SOC储量的影响。西南部牧场对干旱尤为敏感；由于干旱年份草地生产力低下，年净碳损失十分常见（Svejcar et al. 2008）。在这些情况下，管理者可在干旱期降低放牧强度，以确保次年草地生产力的恢复。然而，降低载畜率对牧场SOC的影响仍高度不确定，且干旱的西南部系统缺乏数据（Brown et al. 2010）。

=== 养分添加

通过养分管理或氮沉降（酸雨）向矿质土壤添加施肥养分，可导致SOC储量增加、减少或不变；其结果取决于大量因素，且并非所有因素都已知（Blagodatskaya and Kuzyakov 2008; Jandl et al.

2007; Janssens et al. 2010）。研究表明，森林施肥可通过提高生产力、使生产向地上植被组分转移、加快SOC矿化速率以及抑制某些酶活性来增加或减少SOC（Jandl et al. 2007; Van Miegroet and Jandl 2007）。已发现森林施肥对SOC的影响具有地点特异性，但大多数研究显示SOC储量增加（Johnson and Curtis 2001）。

农林复合经营还可能受益于种植固氮灌木和乔木，作为作物的一种经济氮源（Danso et al. 1992）。固氮树种与更高的森林土壤有机碳（SOC）相关联；据报道，每固定 1 克氮，SOC 的积累量约为 12–15 克碳（Binkley 2005）。导致这一 SOC 增加的机制尚未被完全理解，但被认为不同于氮肥施用的直接效应（Binkley et al. 2004; Forrester et al. 2013）。研究表明，源自固氮金合欢属（Acacia）物种的有机质（OM）比混交林中其他树木的凋落物更能免受分解（Forrester et al. 2013）。关于该主题的大多数研究是在美国以外进行的；需要开展更多针对固氮树种（如桤木属 Alnus 物种）以及美国特有森林经营实践的研究。

在全球尺度上，森林土壤养分添加的最大来源是源自自然和人为来源的大气氮沉降。来自化石燃料燃烧和再循环农田肥料的约 60% 的人为氮，占全球每年沉降的约 130 Tg 氮（Kanakidou et al. 2016）。长期施氮实验一致表明，在较高的氮有效性下 SOC 会增加（Frey et al. 2014）。这一结果被归因于施肥效应带来的更高生产力，以及有机质分解的减少。Frey 等人（2014）发现，除了树木生物量中储存了更多碳之外，由于微生物群落的变化（真菌减少），SOC 化学性质也发生了显著转变。SOC 的增加被归因于土壤中真菌丰度降低所导致的分解速率下降。

=== 树木死亡

当树木死亡率很高（冠层损失 \>50%）时，森林地表和土壤中的碳储量可能受到影响，例如美国西部松树和云杉（Abies spp.）林中由干旱和树皮甲虫（小蠹亚科 Scolytinae）引起的死亡，以及由入侵性害虫引起的死亡（详见下一节）。大规模树木死亡对 SOC 的影响与采伐的影响相似，但有以下重要差异：（1）死亡发生得比大多数采伐作业更缓慢；（2）死亡事件通常杀死的树木数量不如典型采伐作业采伐的多；（3）在整个死亡事件期间，枯死树木通常留在原地，尽管在高使用强度区域（如国家森林露营地）会进行一些有限的死后采伐。

死亡事件导致碎屑在多年间发生重组，影响有机质（OM）向土壤有机碳（SOC）形成的输入（Edburg et al. 2012）。树木死亡后，根系有机质向土壤的输入可能增加，但随后可能因活树密度降低而下降；因此，树木死亡后根际微生物活性发生改变（Warnock et al. 2016）。预计死亡后的最初几年凋落物量会增加，因为死亡树木会掉落针叶和细枝；此后凋落物量将下降，长期来看会减少森林地表物质储量（Zhang et al. 2015b）。向土壤的较长期输入是较大的枝条和树干，因为在未来十年及以后，风会吹倒立枯木。因此，死亡将改变有机质输入土壤的速率和类型。养分动态的变化可能改变SOC矿化速率，因为土壤可提取氮水平升高而SOC/N比降低（Clow et al. 2011; Morehouse et al. 2008; Trahan et al. 2015）。最后，死亡后由冠层损失和蒸腾减少引起的微气候变化，可能影响碎屑碳的加工过程（Berryman et al. 2013）。这些效应的持续时间取决于剩余活树扩展其冠层以补偿上层林木损失的速度。

由于碎屑的这种重组，在死亡事件后已检测到SOC循环的一些变化。稳定同位素证据表明，从树木死亡后的第一年开始，用于根系呼吸和异养呼吸的碳底物类型发生了转变（Maurer et al. 2016）。一些研究报告微生物生物量碳（MBC）下降以及土壤中溶解性有机碳（DOC）芳香性增加，这可能影响SOC的稳定性（Brouillard et al. 2017; Kaňa et al. 2015; Trahan et al. 2015）。尽管SOC底物和循环速率发生了这些变化，但树木死亡事件后SOC储量的变化往往无法检测到，并且平均而言，与对土壤呼吸、DOC和MBC的影响相比是微小的（Morehouse et al. 2008; Zhang et al. 2015b）。这表明，尽管各个过程速率可能受到树木死亡的影响，但SOC库输入与输出之间的平衡可能足够恒定，以致SOC变化无法检测到。

SOC的变化可能难以检测，因为它们可能高度依赖于树木死亡的数量。在科罗拉多州受树皮甲虫影响的黑松（Pinus contorta）林中，死亡8年后的土壤呼吸取决于活树与死树的相对数量（Brouillard et al. 2017）。然而，生物干扰在样地尺度上的影响可能无法可预测地扩展到森林或流域尺度。例如，在科罗拉多州落基山脉，树皮甲虫暴发后测得的样地尺度可提取氮和DOC增加在流域尺度上并未检测到（Clow et al. 2011; Rhoades et al. 2017）。这一结果表明，暴发在景观尺度上的斑块性可能对缓冲死亡对SOC的负面影响很重要。

=== 入侵物种

入侵物种可以改变养分和碳循环以及土壤物理性质，所有这些都可能影响SOC储量。外来入侵影响对有机质数量和质量以及微生物活性重要的因素，如养分矿化、土壤细菌固氮、菌根接种、蚯蚓（Lubricina亚目）对土壤的分解和通气，以及真菌对土壤的团聚作用（Wolfe and Klironomos 2005）。

许多生态系统的功能依赖于规律性干扰，例如促进植物的更新与再生，但干扰也可能产生不利影响，促进非本地植物和杂草植物的入侵（Hobbs and Huenneke 1992）。最初的入侵性是由长期干扰引起的，这种干扰破坏了本地养分和有机质循环，从而增加了植物养分的有效性（Norton et al. 2007）。在草地中，干扰及随后的杂草入侵可能由养分的暂时增加或植物冠层和根系竞争的减弱所引起（Hobbs and Huenneke 1992），尽管关于这些过程的相对重要性，研究仍不明确。

已有若干假说被提出以解释为何外来植物在受干扰的生态系统中如此成功：（1）入侵植物自身的固有特性（如比本地植被更早定殖）；（2）植被因素（如物种组成、丰富度和异质性）；（3）土壤微生物动态；（4）气候因素，如降雨量和降雨时间、干旱度和湿度（Blank and Sforza 2007）。在没有干扰的情况下，还有其他因素，如植物—真菌相互作用，可能改变土壤养分动态（Brundrett 2009）并促成林下植物入侵（Jo et al. 2018）。以丛枝菌根为主的森林，其特征是凋落物层薄、土壤 C/N 比相对于以外生菌根为主的森林较低，这类森林被外来植物入侵的程度更大（Jo et al. 2018）。其他可能影响外来植物入侵的因素可能更为间接，例如鹿（Odocoileus spp.）啃食或蚯蚓入侵等外部因素（Nuzzo et al. 2009）。

植物入侵导致植物物种组成发生变化，进而可影响生态系统特性，如氮积累与循环、SOC 储存、水分有效性与径流以及干扰状况（Mack et al. 2001）。氮循环可能是物种组成变化尤为敏感的指示指标，且氮循环的变化在生物物种入侵过程中普遍存在（Ehrenfeld 2003; Mack et al. 2001）。非本地植物物种对 SOC 的影响在很大程度上取决于系统和植物。Scott 等人（2001）和 Ehrenfeld 等人（2001）分别发现，在草地和落叶林中，入侵禾草和灌木下的 SOC 有所增加。这些 SOC 变化归因于入侵物种相对于本地植被具有更高的固有生产力。另一方面，Bradley 等人（2006）发现，美国西部灌木林中旱雀麦（Bromus tectorum）入侵并未导致 SOC 库发生变化。美国东南部的入侵性白茅（Imperata cylindrica）凋落物分解速率高于本地植被，这对 SOC 的产生和周转具有影响（Holly et al. 2009）。

蚯蚓促进凋落物的破碎与分解，并有助于形成软腐殖质类型，在此类腐殖质中有机表层与矿质土壤混合。因此，它们在森林土壤的碳、氮循环中发挥重要作用。然而，来自欧洲和亚洲的外来蚯蚓已入侵北美温带森林中近期冰川作用过的土壤（Alban and Berry 1994; Dymond et al. 1997; Scheu and Parkinson 1994）。这些新型土壤工程师正在影响土壤有机碳（SOC）和养分动态（Burtelow et al. 1998; Groffman and Bohlen 1999），包括土壤剖面中碳的损失（Alban and Berry 1994; Langmaid 1964）。入侵蚯蚓可消除森林地表层、减少上部土壤矿质层中的碳储量，并降低土壤碳氮比（Bohlen et al. 2004）。

入侵性森林有害生物和病害会改变森林的生态系统功能，进而可能对土壤有机碳产生影响。一些外来有害生物最终会导致森林死亡（见前一节），但许多有害生物仅影响少数树木或造成落叶而不致死树木，因而其干扰程度低于死亡事件。近年来，昆虫已扩展到此前受气候限制的地理区域，其活动引起了碳固存的变化（Kretchun et al. 2014）。

尽管入侵性有害生物在温带森林中相对常见，但其对碳库的影响尚知之甚少。关于野火或皆伐造成的灾难性干扰的研究表明，地上和地下碳均大量损失（Amiro et al. 2006; Humphreys et al. 2006; Thornton et al. 2002）。这些结果与新泽西州松林荒地（Pine Barrens）开展的一项研究相似，该研究中舞毒蛾（Lymantria dispar）造成的落叶在景观尺度上减少了碳储量（Clark et al. 2010）。对铁杉球蚜（Adelges tsugae）侵染的模拟表明，随着枯木和根系输入，矿质土壤和森林地表层的碳库在长期内可能保持稳定或增加（Krebs et al. 2017）。此外，对入侵性舞毒蛾落叶事件的模拟表明，上层林冠物种发生转变，但短期内土壤有机碳并未减少（Kretchun et al. 2014）。同样，在新罕布什尔州，白蜡窄吉丁（Agrilus planipennis）侵袭了一片阔叶混交林，但树下土壤微气候、呼吸或甲烷氧化在短期内均无变化；这些结果归因于沙质土壤，它缓冲了土壤响应（Matthes et al. 2018）。关于许多植物、动物、昆虫和病原体入侵物种、它们对土壤有机碳的影响，以及管理者如何有效改变土地管理以调控入侵物种对生态系统服务的影响，现有数据都很匮乏。入侵性有害生物对土壤有机碳的影响很可能具有地点和物种特异性。土壤科学家将通过测定土地管理期间或昆虫暴发后土壤有机碳的变化，在量化这些影响方面发挥关键作用。

== 森林与草地的土壤有机碳管理

如前所述，土壤有机碳（SOC）对维持众多生态系统服务至关重要。它容易因自然或人为事件而损失，这些事件会带走大量土壤或输入土壤的有机质（OM），例如森林地表或植物生物量（表 2.1）。扰动后的某些管理措施可以抵消此类损失。施用生物炭等有机改良剂，或仅仅将采伐残余物留原地，可使现有 SOC 几乎翻倍（Achat et al. 2015a, b; Liu et al. 2016; Page-Dumroese et al. 2018）。将土地管理重点转向更重视碳管理实践，可能有助于鼓励在森林和牧草地地点增积 SOC 库的最佳实践。

#tbl("t2_1", "表2.1 关键干扰导致的土壤有机碳（SOC）损失或增加", block(width: 100%)[
#table(
  columns: (1.5fr, 0.75fr, 0.75fr, 1.6fr),
  stroke: (x: 0.45pt + luma(120), y: 0.45pt + luma(120)),
  inset: 3pt,
  table.hline(stroke: 0.8pt + luma(70)),
  table.header(
    [#text(weight: "bold", size: 8.0pt, "干扰类型")], [#text(weight: "bold", size: 8.0pt, "SOC效应的方向")], [#text(weight: "bold", size: 8.0pt, "SOC效应的幅度")], [#text(weight: "bold", size: 8.0pt, "参考文献")],
  ),
  table.hline(stroke: 0.6pt + luma(70)),
  [#text(size: 8.0pt, "生物干扰（昆虫、病害）")], [#text(size: 8.0pt, "损失")], [#text(size: 8.0pt, "2% (+/−1%)")], [#text(size: 8.0pt, "Zhang et al. (2015a, b)")],
  [#text(size: 8.0pt, "野火")], [#text(size: 8.0pt, "损失（<10年） 增加（>10年）")], [#text(size: 8.0pt, "0–4% 长期增加8%")], [#text(size: 8.0pt, "Johnson and Curtis (2001) 和 Page-Dumroese and Jurgensen (2006)")],
  [#text(size: 8.0pt, "风倒")], [#text(size: 8.0pt, "坑穴或土丘区域增加")], [#text(size: 8.0pt, "28%")], [#text(size: 8.0pt, "Bormann et al. (1995)")],
  [#text(size: 8.0pt, "飓风")], [#text(size: 8.0pt, "增加")], [#text(size: 8.0pt, "9%")], [#text(size: 8.0pt, "Sanford et al. (1991)")],
  [#text(size: 8.0pt, "计划烧除")], [#text(size: 8.0pt, "损失")], [#text(size: 8.0pt, "0–1%")], [#text(size: 8.0pt, "Boerner et al. (2008) 和 Sánchez Meador et al. (2017)")],
  [#text(size: 8.0pt, "疏伐与烧除")], [#text(size: 8.0pt, "增加")], [#text(size: 8.0pt, "2%")], [#text(size: 8.0pt, "Sánchez Meador et al. (2017)")],
  [#text(size: 8.0pt, "增温")], [#text(size: 8.0pt, "损失")], [#text(size: 8.0pt, "1–8%")], [#text(size: 8.0pt, "Dieleman et al. (2012) 和 Lu et al. (2013)")],
  [#text(size: 8.0pt, "采伐")], [#text(size: 8.0pt, "损失 增加")], [#text(size: 8.0pt, "8% (+/−3%) 8% (+/− 8%)")], [#text(size: 8.0pt, "Johnson and Curtis (2001) 和 Nave et al. (2010)")],
  [#text(size: 8.0pt, "放牧（转为改良草地）")], [#text(size: 8.0pt, "增加")], [#text(size: 8.0pt, "每年1–7%")], [#text(size: 8.0pt, "Chaplot et al. (2016) 和 Minasny et al. (2017)")],
  [#text(size: 8.0pt, "木本植物侵入草地")], [#text(size: 8.0pt, "增加")], [#text(size: 8.0pt, "每年1%")], [#text(size: 8.0pt, "Neff 等（2009）")],
  table.hline(stroke: 0.8pt + luma(70)),
)
], extra: none, notes: (), breakable: true)

旨在降低高严重度野火风险的燃料管理有助于缓解 SOC 损失（Page-Dumroese and Jurgensen 2006; Neary et al. 1999）。计划烧除是许多联邦土地上常见的燃料减量处理措施。在计划烧除期间，管理者可以控制火强度和严重度，以减少将以 CO₂ 形式释放到大气中的碳量，并提高木材向热解碳（pyC）的转化。控制燃烧强度的一种方法是在计划烧除前降低土壤表面的燃料载量。采伐剩余物堆的大小、燃烧季节以及土壤质地和水分都将决定计划烧除后土壤中残留的 SOC 量（Busse et al. 2014）。

在野火期间，土地管理者在固存土壤有机碳（SOC）方面可能选择有限，但对林地进行积极管理可以降低火灾的强度和严重程度。通过采用间伐、粉碎、削片和刈割等机械措施来降低野火风险，管理者可以恢复健康的森林、减轻野火造成的损害并改变碳储存。然而，如果该地块本来就不太可能燃烧，那么燃料处理过程中场地总碳的损失将抵消任何防火效益。因此，如果目标是在景观尺度上长期维持生态系统碳，就应当在高severity火灾风险与碳移除效益之间进行权衡（Boerner et al. 2008; Krofcheck et al. 2017）。高severity火灾对SOC的二级负面影响可以通过采取措施减少火后侵蚀并加快火后植被再生来缓解。覆盖处理可减缓土壤侵蚀，并具有向矿质土壤添加碳的额外效益（Berryman et al. 2014; Robichaud et al. 2013）。短期内，林分间伐减少了有机质输入量，从而减少了SOC储存（Jandl et al. 2007）；它还会改变微气候，进而影响有机质输入的分解。由于土壤条件更温暖、更湿润，森林地表分解会被暂时促进，SOC可能下降（Piene and Van Cleve 1978）。尽管森林间伐可以减少森林地表和矿质土壤中的碳库（Vesterdal et al. 1995），但对SOC的总体影响可能相当小（Johnson and Curtis 2001）。全树采伐对碳储量的影响可能大于间伐或定长采伐。然而，在长期土壤生产力研究样地上，皆伐和有机质移除5年后，SOC没有变化（Sanchez et al. 2006）。这些结果凸显了某些土壤对采伐引起的碳损失的恢复力，以及采伐后保留根系和伐桩在场地内有助于维持SOC的重要性（Powers et al. 2005）。这意味着采伐的最佳管理实践应当考虑土壤质地、气候状况和固有有机质水平。除了选择最合适的采伐方法外，整地方法的选择也有助于改善SOC。提高整地强度（如土壤混合、拔桩）会增加SOC损失（Johannsson 1994; Nave et al. 2010; Post and Kwon 2000）。减少草地碳通量的管理很重要，因为草地被认为拥有全球陆地碳储量的30%（Schuman et al. 2002）。许多草地样地以近地表碳为主，因此减少损失的一种方法是通过增加植物覆盖来保护表层矿质土壤，从而减轻风蚀和水蚀（Booker et al. 2013）。放牧管理还可以防止植被状态转变（如木本植物的增加或减少）、减少土壤扰动并限制裸土暴露。例如，重度放牧可能导致从禾草和杂类草向木本灌木入侵的转变，灌木会抑制禾草生长（Russell and McBride 2003）或为野生动物提供覆盖（Laycock 1991）。草地样地上的不同结果源于土壤水分状况的差异（Booker et al. 2013）；因此，最佳管理实践必须根据土壤质地和气候状况量身定制。

与野火和采伐等其他干扰相比，生物干扰对土壤有机碳（SOC）储量的影响似乎较小。立地管理对SOC储量的影响可能大于干扰事件本身。在已经受到干扰的系统中，清除危险树木或采伐被甲虫杀死的木材用于木制品或生物能源，可能会对SOC储量产生不利后果。避免土壤压实可促进有利于SOC团聚和稳定的条件。

入侵物种对SOC储量和固碳能力的影响与本地物种不同。例如，在原蒿属（Artemisia spp.）生态系统中占优势的非本地一年生禾草导致了SOC损失（Prater et al. 2006），但当木本物种取代禾草时，SOC增加（Hughes et al. 2006）。这些SOC固存差异与当地土壤水分状况密切相关。所有入侵物种都难以管理，因为入侵者往往不止一种，而且不同物种对SOC库的影响不同。因此，管理很可能需要先鉴定物种，然后决定是否需要采取行动来控制种群扩散（Hulme et al. 2008; Peltzer et al. 2010）。

土地管理期间增加SOC的其他机会可通过使用土壤改良剂来实现。将无商品价值的木材削片或粉碎并用作覆盖物（而非焚烧）可以维持表层SOC。此外，由采伐剩余物制成的生物炭可用于增加森林、牧场或矿区场地的SOC（Page-Dumroese et al. 2017）。向土壤添加生物炭还有增加阳离子交换量和土壤水分的益处，进一步促进SOC的形成和稳定。生物炭也可能对土壤微生物种群产生积极影响（Steinbeiss et al. 2009）。土壤改良剂还可增加牧场SOC。研究发现，长期施用粪肥使加利福尼亚牧场的SOC储量增加了约18 Mg ha−1（Owen et al. 2015）。

== 与机构倡议的联系

人们日益认识到土壤是全球碳循环的关键减缓影响因素。土壤正逐渐成为最大化可利用自然碳汇以抵消大气温室气体浓度上升的重点。精心制定管理计划，在本章所述每种干扰情景中考虑SOC目标，可能对全球碳储存产生巨大的倍增效应。认识到大面积范围内微小SOC增益的影响，是影响全球碳收支总体格局的第一步。

提升土壤健康的互补性举措为同时提高产量和维持土壤有机碳（SOC）增益、或至少限制或消除SOC损失提供了一个重点领域。正如引言中所述，SOC是用于表征土壤健康的各项指标的重要组成部分。此类指标的广泛采用将增强我们在全国土地上追踪、维持和改善土壤健康的能力。的确，SOC周转对于高产且健康的土壤至关重要，本章开头提出的新SOC范式也可作为一个丰富的框架，用于理解健康土壤的组成要素并重视SOC的维持。土壤储存碳和减缓气候变化的潜力近来受到政府机构和公众的显著关注（Barker and Polan 2015; Leslie 2017）。因此，已启动了若干举措（下文各段将简要描述），以期在粮食安全和气候变化的背景下增进我们对土壤的认识和利用。

“千分之四”（4 per 1000）倡议（https://www.4p1000.org/）旨在通过实施可持续农业实践来提高SOC含量，从而降低大气CO₂浓度。该计划由法国于2015年在COP 21（联合国气候变化框架公约第21次缔约方会议）上发起。《国家土壤健康行动计划》（https://soilhealthinstitute.org/）制定了保护和增强土壤活力与生产力的战略和最佳实践。该计划由土壤健康研究所（Soil Health Institute，一个独立的、多伙伴组织）为美国制定。该计划历时4年完成，吸收了农学家、政府机构负责人、科学家和非政府组织的意见。Soil2026倡议1旨在改善土壤调查与土壤实验室数据流的整合，同时纳入数字土壤制图。由美国农业部国家合作土壤调查（USDA National Cooperative Soil Survey）发起的Soil2026运动将于2026年前完成美国土壤的全面清查，并建立数字土壤制图方法的标准。

== 主要发现

#li[在全球范围内，SOC是最大的陆地碳库。在美国，这一碳库的大部分存在于森林和牧场中。它是养分与水分循环、碳固存等重要生态系统服务的重要提供者和指示因子。]

#li[过去十年中取得了许多科学进展，使人们对SOC稳定化的控制因素有了更好的理解。研究表明，考虑与有机质输入的数量和质量以及土壤微生物可及性和活性相关的因素，有助于预测扰动条件下SOC的脆弱性。]

#li[自然扰动和人为扰动均已使美国各地的SOC储量退化。气候变化、过度放牧、过度采伐和灾难性野火已成为最受关注的问题。当其中两种或多种扰动相互作用时，对SOC退化的影响预计将更为严重。]

#li[精心管理可部分缓解SOC退化，并促进扰动后SOC的重建。总体而言，促进原生植被保持和生长的措施（可燃物管理、重新造林和入侵杂草控制）以及就地保留或添加有机残留物的措施将增加SOC储量。]

== 关键信息需求

#li[气候变化对土壤有机碳（SOC）的影响仍具有高度不确定性。具体而言，需要开展研究以更好地理解降水和温度变异性（而非均值变化）的预期增加如何影响 SOC 的脆弱性。]

#small-note[1 Lindbo, D.L.; Thomas, P. 2016. 转变范式——土壤调查 2026。\[报告与海报\]。从稀缺与丰裕中涌现的韧性；美国农学会—美国作物科学学会—美国土壤科学学会联合会议；2016年11月6—9日；亚利桑那州凤凰城。]

#li[未来关于 SOC 的研究需要同时测定表层土壤（0–30 cm）和 30 cm 以下的土壤，最好至少达到 1 m 深度，包括了解深层根系对 SOC 有机质输入的贡献。]

#li[关于许多植物、动物、昆虫和病原体入侵物种及其对 SOC 的影响，以及管理者如何有效改变土地管理以改变入侵物种对生态系统服务的影响，现有数据有限。]

#li[由于土壤异质性和岩石含量，对 SOC 随时间变化的估算具有高度不确定性。集中力量使处理不确定性的技术和统计解决方案标准化，有助于更好地约束未来的 SOC 预测。]

#li[目前缺乏研究考察森林和牧场管理措施如何与全球变化现象（如植物群落转变、火 regime 改变）相互作用以影响 SOC 脆弱性。]

#li[我们对森林和牧场 SOC 的大部分认识仅涉及某一时间点的快照或非常短期（2–4 年）的研究，使管理者无法预测决策对 SOC 的较长期影响。需要开展关于森林管理影响的较长期研究（长于一个轮伐期），例如气候变化适应性营林（Nagel et al. 2017）。]

#li[需要为管理者提供所需的科学依据，以便在《林务局 2012 年规划规则》（USDA FS 2012）的范围内制定增强 SOC 的最佳管理实践。]

== 参考文献

== 参考文献

#refs-wrap[
#ref-entry[#text("Achat DL, Fortin M, Landmann G et al (2015a) Forest soil carbon is threatened by intensive biomass harvesting. Sci Rep 5(1):15991")]
#ref-entry[#text("Achat DL, Deleuze C, Landmann G et al (2015b) Quantifying consequences of removing harvesting residues on forest soils and tree growth—a meta-analysis. For Ecol Manag 348:124–141")]
#ref-entry[#text("Albalasmeh AA, Berli M, Shafer DS, Ghezzehei TA (2013) Degradation of moist soil aggregates by rapid temperature rise under low intensity fire. Plant Soil 362(1–2):335–344")]
#ref-entry[#text("Alban DH, Berry EC (1994) Effects of earthworm invasion on morphology, carbon, and nitrogen of a forest soil. Appl Soil Ecol 1(3):243–249")]
#ref-entry[#text("Amacher MC, O’Neill KP, Perry CH (2007) Soil vital signs: a new soil quality index (SQI) for assessing forest soil health. Research Paper RMRS-RP-65. U.S. Department of Agriculture, Forest Service, Rocky Mountain Research Station, Fort Collins, 12 p")]
#ref-entry[#text("Amiro BD, Barr AG, Black TA et al (2006) Carbon, energy and water fluxes at mature and disturbed forest sites, Saskatchewan, Canada. Agric For Meteorol 136:237–251")]
#ref-entry[#text("Araya SN, Fogel ML, Berhe AA (2017) Thermal alteration of soil organic matter properties: a systematic study to infer response of Sierra Nevada climosequence soils to forest fires. Soil 3:31–44")]
#ref-entry[#text("Barker, D.; Polan, M. 2015. A secret weapon to fight climate change: dirt. Wash Post, December 5")]
#ref-entry[#text("Batjes NH (2016) Harmonized soil property values for broad-scale modelling (WISE30sec) with estimates of global soil carbon stocks. Geoderma 269:61–68")]
#ref-entry[#text("Berryman E, Marshall JD, Rahn T et al (2013) Decreased carbon limitation of litter respiration in a mortality-affected piñon–juniper woodland. Biogeosciences 10:1625–1634")]
#ref-entry[#text("Berryman EM, Morgan P, Robichaud PR, Page-Dumroese D (2014) Post-fire erosion control mulches alter belowground processes and nitrate reductase activity of a perennial forb, heartleaf arnica (Arnica cordifolia). Research Note RMRS-RN-69. U.S. Department of Agriculture, Forest Service, Rocky Mountain Research Station, Fort Collins, 10 p")]
#ref-entry[#text("Binkley D (2005) How nitrogen-fixing trees change soil carbon. In: Binkley D, Menyailo O (eds) Tree species effects on soils: implications for global change. NATO Science Series IV: Earth and Environmental Sciences (NAIV, vol. 55). Springer, Dordrecht, pp 155–164")]
#ref-entry[#text("Binkley D, Kaye J, Barry M, Ryan MG (2004) First-rotation changes in soil carbon and nitrogen in a eucalyptus plantation in Hawaii. Soil Sci Soc Am J 68:1713–1719")]
#ref-entry[#text("Blagodatskaya E, Kuzyakov Y (2008) Mechanisms of real and apparent priming effects and their dependence on soil microbial biomass and community structure: critical review. Biol Fertil Soils 45(2):115–131")]
#ref-entry[#text("Blank RR, Sforza R (2007) Plant–soil relationships of the invasive annual grass Taeniatherum caput-medusae: a reciprocal transplant experiment. Plant Soil 298(1–2):7–19")]
#ref-entry[#text("Boerner REJ, Huang J, Hart SC (2008) Fire, thinning, and the carbon economy: effects of fire and fire surrogate treatments on estimated carbon storage and sequestration rate. For Ecol Manag 255:3081–3097")]
#ref-entry[#text("Bohlen PJ, Pelletier DM, Groffman PM et al (2004) Influence of earthworm invasion on redistribution and retention of soil carbon and nitrogen in northern temperate forests. Ecosystems 7(1):13–27")]
#ref-entry[#text("Booker K, Huntsinger L, Bartolome JW et al (2013) What can ecological science tell us about opportunities for carbon sequestration on arid rangelands in the United States? Glob Environ Chang 23(1):240–251")]
#ref-entry[#text("Boot CM, Haddix M, Paustian K, Cotrufo MF (2015) Distribution of black carbon in ponderosa pine forest floor and soils following the High Park wildfire. Biogeosciences 12(10):3029–3039")]
#ref-entry[#text("Bormann BT, Spaltenstein H, McClellan MH et al (1995) Rapid soil development after windthrow disturbance in pristine forests. J Ecol 83(5):747–757")]
#ref-entry[#text("Bradley BA, Houghton RA, Mustard JF, Hamburg SP (2006) Invasive grass reduces aboveground carbon stocks in shrublands of the western US. Glob Chang Biol 12(10):1815–1822")]
#ref-entry[#text("Brodowski S, John B, Flessa H, Amelung W (2006) Aggregate-occluded black carbon in soil. Eur J Soil Sci 57:539–546")]
#ref-entry[#text("Brouillard BM, Mikkelson KM, Bokman CM et al (2017) Extent of localized tree mortality influences soil biogeochemical response in a beetle-infested coniferous forest. Soil Biol Biochem 114:309–318")]
#ref-entry[#text("Brown J, Angerer J, Salley SW et al (2010) Improving estimates of rangeland carbon sequestration potential in the US Southwest. Rangel Ecol Manag 63(1):147–154")]
#ref-entry[#text("Brundrett MC (2009) Mycorrhizal associations and other means of nutrition of vascular plants: understanding the global diversity of host plants by resolving conflicting information and developing reliable means of diagnosis. Plant Soil 320:37–77")]
#ref-entry[#text("Burtelow AE, Bohlen PJ, Groffman PM (1998) Influence of exotic earthworm invasion on soil organic matter, microbial biomass and denitrification potential in forest soils of the northeastern United States. Appl Soil Ecol 9(1):197–202")]
#ref-entry[#text("Busse MD (1994) Downed bole-wood decomposition in lodgepole pine forests of Central Oregon. Soil Sci Soc Am J 58(1):221–227")]
#ref-entry[#text("Busse MD, Hubbert KR, Moghaddas EEY (2014) Fuel reduction practices and their effects on soil quality. General Technical Report PSW-GTR-241. U.S. Department of Agriculture, Forest Service, Pacific Southwest Research Station, Albany, 161 p")]
#ref-entry[#text("Cable JM, Ogle K, Williams DG et al (2008) Soil texture drives responses of soil respiration to precipitation pulses in the Sonoran Desert: implications for climate change. Ecosystems 11:961–979")]
#ref-entry[#text("Chaer GM, Myrold DD, Bottomley PJ (2009) A soil quality index based on the equilibrium between soil organic matter and biochemical properties of undisturbed coniferous forest soils of the Pacific Northwest. Soil Biol Biochem 41(4):822–830")]
#ref-entry[#text("Chaplot V, Dlamini P, Chivenge P (2016) Potential of grassland rehabilitation through high density-short duration grazing to sequester atmospheric carbon. Geoderma 271:10–17")]
#ref-entry[#text("Clark KL, Skowronski N, Hom J (2010) Invasive insects impact forest carbon dynamics. Glob Chang Biol 16:88–101")]
#ref-entry[#text("Clark JS, Iverson L, Woodall CW et al (2016) The impacts of increasing drought on forest dynamics, structure, and biodiversity in the United States. Glob Chang Biol 22(7):2329–2352")]
#ref-entry[#text("Clow DW, Rhoades C, Briggs J et al (2011) Responses of soil and water chemistry to mountain pine beetle induced tree mortality in Grand County, Colorado, USA. Appl Geochem J Int Assoc Geochem Cosmochem 26:S174–S178")]
#ref-entry[#text("Conant RT, Paustian K (2002) Spatial variability of soil organic carbon in grasslands: implications for detecting change at different scales. Environ Pollut 116(supplement 1):S127–S135")]
#ref-entry[#text("Conant RT, Paustian K, Elliott ET (2001) Grassland management and conversion into grassland: effects on soil carbon. Ecol Appl 11(2):343–355")]
#ref-entry[#text("Cotrufo MF, Wallenstein MD, Boot CM et al (2013) The Microbial Efficiency-Matrix Stabilization (MEMS) framework integrates plant litter decomposition with soil organic matter stabilization: do labile plant inputs form stable soil organic matter? Glob Chang Biol 19(4):988–995")]
#ref-entry[#text("Cotrufo MF, Boot CM, Kampf S et al (2016) Redistribution of pyrogenic carbon from hillslopes to stream corridors following a large montane wildfire. Glob Biogeochem Cycles 30(9):2016GB005467")]
#ref-entry[#text("Czimczik CI, Masiello CA (2007) Controls on black carbon storage in soils. Glob Biogeochem Cycles 21(3):GB3005")]
#ref-entry[#text("D’Amore DV, Oken KL, Herendeen PA et al (2015) Carbon accretion in unthinned and thinned young-growth forest stands of the Alaskan perhumid coastal temperate rainforest. Carbon Balance Manag 10(1):25")]
#ref-entry[#text("Danso SKA, Bowen GD, Sanginga N (1992) Biological nitrogen fixation in trees in agro-ecosystems. Plant Soil 141(1–2):177–196")]
#ref-entry[#text("DeBano LF, Dunn PH, Conrad CE (1977) Fire’s effect on physical and chemical properties of chaparral soils. Research Paper PSW-RP-145. U.S. Department of Agriculture, Forest Service, Pacific Southwest Forest and Range Experiment Station, Berkeley, 21 p")]
#ref-entry[#text("DeLuca TH, Aplet GH (2008) Charcoal and carbon storage in forest soils of the Rocky Mountain west. Front Ecol Environ 6:18–24")]
#ref-entry[#text("Dieleman WIJ, Vicca S, Dijkstra FA et al (2012) Simple additive effects are rare: a quantitative review of plant biomass and soil process responses to combined manipulations of CO2 and temperature. Glob Chang Biol 18(9):2681–2693")]
#ref-entry[#text("Doetterl S, Berhe AA, Nadeu E et al (2016) Erosion, deposition and soil carbon: a review of process-level controls, experimental tools and models to address C cycling in dynamic landscapes. Earth Sci Rev 154:102–122")]
#ref-entry[#text("Domke GM, Perry CH, Walters BF et al (2016) Estimating litter carbon stocks on forest land in the United States. Sci Total Environ 557–558:469–478")]
#ref-entry[#text("Domke GM, Perry CH, Walters BF et al (2017) Toward inventory-based estimates of soil organic carbon in forests of the United States. Ecol Appl 27:1223–1235")]
#ref-entry[#text("Dymond P, Scheu S, Parkinson D (1997) Density and distribution of Dendrobaena octaedra (Lumbricidae) in aspen and pine forests in the Canadian Rocky Mountains (Alberta). Soil Biol Biochem 29(3-4):265–273")]
#ref-entry[#text("Edburg SL, Hicke JA, Brooks PD et al (2012) Cascading impacts of bark beetle-caused tree mortality on coupled biogeophysical and biogeochemical processes. Front Ecol Environ 10(8):416–424")]
#ref-entry[#text("Ehrenfeld JG (2003) Effects of exotic plant invasions on soil nutrient cycling processes. Ecosystems 6(6):503–523")]
#ref-entry[#text("Ehrenfeld JG, Kourtev P, Huang W (2001) Changes in soil functions following invasions of exotic understory plants in deciduous forests. Ecol Appl 11(5):1287–1300")]
#ref-entry[#text("Esquilín AEJ, Stromberger ME, Massman WJ et al (2007) Microbial community structure and activity in a Colorado Rocky Mountain forest soil scarred by slash pile burning. Soil Biol Biochem 39:1111–1120")]
#ref-entry[#text("Federer CA (1993) The organic fraction-bulk density relationship and the expression of nutrient content in forest soils. Can J For Res 23:1026–1032")]
#ref-entry[#text("Forrester DI, Pares A, O’Hara C et al (2013) Soil organic carbon is increased in mixed-species plantations of Eucalyptus and nitrogen-fixing Acacia. Ecosystems 16(1):123–132")]
#ref-entry[#text("Frandsen W, Ryan K (1986) Soil moisture reduces belowground heat flux and soil temperatures under a burning fuel pile. Can J For Res 16:244–248")]
#ref-entry[#text("Frank DA, Groffman PM (1998) Ungulate vs. landscape control of soil C and N processes in grasslands of Yellowstone National Park. Ecology 79(7):2229–2241")]
#ref-entry[#text("Frey SD, Ollinger S, Nadelhoffer K et al (2014) Chronic nitrogen additions suppress decomposition and sequester soil carbon in temperate forests. Biogeochemistry 121(2):305–316")]
#ref-entry[#text("Fuhlendorf SD, Engle DM (2001) Restoring heterogeneity on rangelands: ecosystem management based on evolutionary grazing patterns. Bioscience 51(8):625–632")]
#ref-entry[#text("Genet H, He Y, Lyu Z et al (2018) The role of driving factors in historical and projected carbon dynamics of upland ecosystems in Alaska. Ecol Appl 28(1):5–27")]
#ref-entry[#text("Giardina CP, Litton CM, Crow SE, Asner GP (2014) Warming-related increases in soil CO2 efflux are explained by increased below-ground carbon flux. Nat Clim Chang 4:822–827")]
#ref-entry[#text("Gomez C, Rossel RAV, McBratney AB (2008) Soil organic carbon prediction by hyperspectral remote sensing and field Vis-NIR spectroscopy: an Australian case study. Geoderma 146(3-4):403–411")]
#ref-entry[#text("Gonzalez P, Asner GP, Battles JJ et al (2010) Forest carbon densities and uncertainties from Lidar, QuickBird, and field measurements in California. Remote Sens Environ 114(7):1561–1575")]
#ref-entry[#text("González-Pérez JA, González-Vila FJ, Almendros G, Knicker H (2004) The effect of fire on soil organic matter—a review. Environ Int 30(6):855–870")]
#ref-entry[#text("Grandy AS, Neff JC, Weintraub MN (2007) Carbon structure and enzyme activities in alpine and forest ecosystems. Soil Biol Biochem 39(11):2701–2711")]
#ref-entry[#text("Groffman PM, Bohlen PJ (1999) Soil and sediment biodiversity: cross-system comparisons and large-scale effects. Bioscience 49(2):139–148")]
#ref-entry[#text("Hanan EJ, Schimel JP, Dowdy K, D’Antonio CM (2016) Effects of substrate supply, pH, and char on net nitrogen mineralization and nitrification along a wildfire-structured age gradient in chaparral. Soil Biol Biochem 95:87–99")]
#ref-entry[#text("Harmon ME, Ferrell WK, Franklin JF (1990) Effects of carbon storage on conversion of old-growth forests to young forests. Science 247:699–702")]
#ref-entry[#text("Harmon ME, Sexton J, Caldwell BA, Carpenter SE (1994) Fungal sporocarp mediated losses of Ca, Fe, K, Mg, Mn, N, P, and Zn from conifer logs in the early stages of decomposition. Can J For Res 24(9):1883–1893")]
#ref-entry[#text("Harrison K, Broecker W, Bonani G (1993) A strategy for estimating the impact of CO2 fertilization on soil carbon storage. Glob Biogeochem Cycles 7(1):69–80")]
#ref-entry[#text("Harrison RB, Footen PW, Strahm BD (2011) Deep soil horizons: contribution and importance to soil carbon pools and in assessing whole-ecosystem response to management and global change. For Sci 57(1):67–76")]
#ref-entry[#text("Harvey AE, Larsen MJ, Jurgensen MF (1976) Distribution of ectomycorrhizae in a mature Douglas-fir/larch forest soil in western Montana. For Sci 22(4):393–398")]
#ref-entry[#text("Harvey AE, Larsen MJ, Jurgensen MF (1981) Rate of woody residue incorporation into northern Rocky Mountain forest soils. Research Paper INT-RP-282. U.S. Department of Agriculture, Forest Service, Intermountain Forest and Range Experiment Station, Ogden, 5 p")]
#ref-entry[#text("Henry HA, Cleland EE, Field CB, Vitousek PM (2005) Interactive effects of elevated CO2, N deposition and climate change on plant litter quality in a California annual grassland. Oecologia 142(3):465–473")]
#ref-entry[#text("Hickler T, Smith B, Prentice IC et al (2008) CO2 fertilization in temperate FACE experiments not representative of boreal and tropical forests. Glob Chang Biol 14(7):1531–1542")]
#ref-entry[#text("Hobbs RJ, Huenneke LF (1992) Disturbance, diversity, and invasion: implications for conservation. Conserv Biol 6(3):324–337")]
#ref-entry[#text("Holly DC, Ervin GN, Jackson CR et al (2009) Effect of an invasive grass on ambient rates of decomposition and microbial community structure: a search for causality. Biol Invasions 11(8):1855–1868")]
#ref-entry[#text("Homann PS, Bormann BT, Boyle JR (2001) Detecting treatment differences in soil carbon and nitrogen resulting from forest manipulations. Soil Sci Soc Am J 65(2):463–469")]
#ref-entry[#text("Hughes RF, Archer SR, Asner GP et al (2006) Changes in aboveground primary production and carbon and nitrogen pools accompanying woody plant encroachment in a temperate savanna. Glob Chang Biol 12(9):1733–1747")]
#ref-entry[#text("Hulme PE, Bacher S, Kenis M et al (2008) Grasping at the routes of biological invasions: a framework for integrating pathways into policy. J Appl Ecol 45(2):403–414")]
#ref-entry[#text("Humphreys ER, Black TA, Morgenstern K et al (2006) Carbon dioxide fluxes in coastal Douglas-fir stands at different stages of development after clearcut harvesting. Agric For Meteorol 140:6–22")]
#ref-entry[#text("Hungate BA, Holland EA, Jackson RB et al (1997) The fate of carbon in grasslands under carbon dioxide enrichment. Nature 388(6642):576–579")]
#ref-entry[#text("Intergovernmental Panel on Climate Change [IPCC] (2014) Climate Change 2014: synthesis report. Contribution of Working Groups I, II and III to the Fifth Assessment Report of the Intergovernmental Panel on Climate Change (Core Writing Team, Pachauri RK, Meyer LA (eds)). Geneva, Switzerland, 151 p")]
#ref-entry[#text("International Soil Carbon Network (n.d.) Homepage https://iscn.fluxdata.org. Accessed March 27, 2019")]
#ref-entry[#text("Jackson RB, Lajtha K, Crow SE et al (2017) The ecology of soil carbon: pools, vulnerabilities, and biotic and abiotic controls. Annu Rev Ecol Evol Syst 48(1):419–445")]
#ref-entry[#text("James J, Harrison R (2016) The effect of harvest on forest soil carbon: a meta-analysis. Forests 7(12):308")]
#ref-entry[#text("Jandl R, Lindner M, Vesterdal L et al (2007) How strongly can forest management influence soil carbon sequestration? Geoderma 137(3):253–268")]
#ref-entry[#text("Jang W, Keyes CR, Page-Dumroese DS (2015) Long-term effects on distribution of forest biomass following different harvesting levels in the northern Rocky Mountains. For Ecol Manag 358:281–290")]
#ref-entry[#text("Jang W, Page-Dumroese DS, Keyes CR (2016) Long-term changes from forest harvesting and residue management in the northern Rocky Mountains. Soil Sci Soc Am J 80(3):727–741")]
#ref-entry[#text("Janowiak MK, Webster CR (2010) Promoting ecological sustainability in woody biomass harvesting. J For 108(1):16–23")]
#ref-entry[#text("Janssens IA, Dieleman W, Luyssaert S et al (2010) Reduction of forest soil respiration in response to nitrogen deposition. Nat Geosci 3(5):315–322")]
#ref-entry[#text("Jenny H (1941) Factors of soil formation: a system of quantitative pedology. McGraw-Hill, New York, 281 p")]
#ref-entry[#text("Jo I, Potter KM, Domke GM, Fei S (2018) Dominant forest tree mycorrhizal type mediates understory plant invasions. Ecol Lett 21:217–224")]
#ref-entry[#text("Johansson MB (1994) The influence of soil scarification on the turn-over rate of slash needles and nutrient release. Scand J For Res 9(1-4):170–179")]
#ref-entry[#text("Johnson DW, Curtis PS (2001) Effects of forest management on soil C and N storage: meta analysis. For Ecol Manag 140(2-3):227–238")]
#ref-entry[#text("Jurgensen MF, Larsen MJ, Graham RT, Harvey AE (1987) Nitrogen fixation in woody residue of northern Rocky Mountain conifer forests. Can J For Res 17(10):1283–1288")]
#ref-entry[#text("Jurgensen MF, Page-Dumroese DS, Brown RE et al (2017) Estimating carbon and nitrogen pools in a forest soil: influence of soil bulk density methods and rock content. Soil Sci Soc Am J 81:1689–1696")]
#ref-entry[#text("Kanakidou M, Myriokefalitakis S, Daskalakis N et al (2016) Past, present, and future atmospheric nitrogen deposition. J Atmos Sci 73:2039–2047")]
#ref-entry[#text("Kaňa J, Tahovská K, Kopáček J, Šantrůčková H (2015) Excess of organic carbon in mountain spruce forest soils after bark beetle outbreak altered microbial N transformations and mitigated N-saturation. PLoS One 10(7):e0134165")]
#ref-entry[#text("Kelleher BP, Simpson MJ, Simpson AJ (2006) Assessing the fate and transformation of plant residues in the terrestrial environment using HR-MAS NMR spectroscopy. Geochim Cosmochim Acta 70(16):4080–4094")]
#ref-entry[#text("Kleber M, Johnson MG (2010) Advances in understanding the molecular structure of soil organic matter: implications for interactions in the environment. Adv Agron 106:77–142")]
#ref-entry[#text("Klumpp K, Fontaine S, Attard E et al (2009) Grazing triggers soil carbon loss by altering plant roots and their control on soil microbial community. J Ecol 97(5):876–885")]
#ref-entry[#text("Knelman JE, Graham EB, Ferrenberg S et al (2017) Rapid shifts in soil nutrients and decomposition enzyme activity in early succession following forest fire. Forests 8(9):347")]
#ref-entry[#text("Kolka R, Sturtevant B, Townsend P et al (2014) Post-fire comparisons of forest floor and soil carbon, nitrogen, and mercury pools with fire severity indices. Soil Sci Soc Am J 78:S58–S65")]
#ref-entry[#text("Korb JE, Johnson NC, Covington WW (2004) Slash pile burning effects on soil biotic and chemical properties and plant establishment: recommendations for amelioration. Restor Ecol 12(1):52–62")]
#ref-entry[#text("Krebs J, Pontius J, Schaberg PG (2017) Modeling the impacts of hemlock woolly adelgid infestation and presalvage harvesting on carbon stocks in northern hemlock forests. Can J For Res 47:727–734")]
#ref-entry[#text("Kretchun AC, Scheller RM, Lucash MS et al (2014) Predicted effects of gypsy moth defoliation and climate change on forest carbon dynamics in the New Jersey Pine Barrens. PLoS One 9(8):e102531")]
#ref-entry[#text("Krofcheck DJ, Hurteau MD, Scheller RM, Loudermilk EL (2017) Prioritizing forest fuels treatments based on the probability of high-severity fire restores adaptive capacity in Sierran forests. Glob Chang Biol 24(2):729–737")]
#ref-entry[#text("Kurth VJ, Hart SC, Ross CS et al (2014) Stand-replacing wildfires increase nitrification for decades in southwestern ponderosa pine forests. Oecologia 175:395–407")]
#ref-entry[#text("Ladwig LM, Sinsabaugh RL, Collins SL, Thomey ML (2015) Soil enzyme responses to varying rainfall regimes in Chihuahuan Desert soils. Ecosphere 6(3):1–10")]
#ref-entry[#text("Langmaid KK (1964) Some effects of earthworm invasion in virgin podzols. Can J Soil Sci 44(1):34–37")]
#ref-entry[#text("Laycock WA (1991) Stable states and thresholds of range condition on North American rangelands: a viewpoint. J Range Manag 44(5):427–433")]
#ref-entry[#text("Lehmann J, Kleber M (2015) The contentious nature of soil organic matter. Nature 528(7580):60–68")]
#ref-entry[#text("Leslie J (2017) Soil power! The dirty way to a green planet The New York Times, Opinion. December 2. https://www.nytimes. com/2017/12/02/opinion/sunday/soil-power-the-dirty-way-to-agreen-planet.html. Accessed June 21, 2018)")]
#ref-entry[#text("Liang B, Lehmann J, Solomon D et al (2006) Black carbon increases cation exchange capacity in soils. Soil Sci Soc Am J 70:1719–1730")]
#ref-entry[#text("Liu S, Liu J, Young CJ et al (2012) Chapter 5: Baseline carbon storage, carbon sequestration, and greenhouse-gas fluxes in terrestrial ecosystems of the western United States. In: Zhu Z, Reed BC (eds) Baseline and projected future carbon storage and greenhouse-gas fluxes in ecosystems of the western United States. Professional paper 1797. U.S. Department of the Interior, Geological Survey, Reston. Available at https://pubs.usgs.gov/pp/1797. Accessed March 21, 2019")]
#ref-entry[#text("Liu S, Wei Y, Post WM et al (2013) The Unified North American Soil Map and its implication on the soil organic carbon stock in North America. Biogeosciences 10:2915")]
#ref-entry[#text("Liu S, Liu J, Wu Y et al (2014) Chapter 7: Baseline and projected future carbon storage, carbon sequestration, and greenhouse-gas fluxes in terrestrial ecosystems of the eastern United States. In: Zhu Z, Reed BC (eds) Baseline and projected future carbon storage and greenhouse gas fluxes in ecosystems of the eastern United States, Professional paper 1804. U.S. Department of the Interior, Geological Survey, Reston, pp 115–156. Available at https://pubs. usgs.gov/pp/1804. Accessed March 21, 201")]
#ref-entry[#text("Liu S, Zhang Y, Zong Y et al (2016) Response of soil carbon dioxide fluxes, soil organic carbon and microbial biomass carbon to biochar amendment: a meta-analysis. GCB Bioenergy 8(2):392–406")]
#ref-entry[#text("Lu M, Zhou X, Yang Q et al (2013) Responses of ecosystem carbon cycle to experimental warming: a meta-analysis. Ecology 94(3):726–738")]
#ref-entry[#text("Lybrand RA, Heckman K, Rasmussen C (2017) Soil organic carbon partitioning and Δ14C variation in desert and conifer ecosystems of southern Arizona. Biogeochemistry 134(3):261–277")]
#ref-entry[#text("Lynch LM, Machmuller MB, Cotrufo MF et al (2018) Tracking the fate of fresh carbon in the Arctic tundra: will shrub expansion alter responses of soil organic matter to warming? Soil Biol Biochem 120:134–144")]
#ref-entry[#text("Mack MC, D’Antonio CM, Ley RE (2001) Alteration of ecosystem nitrogen dynamics by exotic plants: a case study of C4 grasses in Hawaii. Ecol Appl 11(5):1323–1335")]
#ref-entry[#text("MacKenzie MD, DeLuca TH, Sala A (2004) Forest structure and organic horizon analysis along a fire chronosequence in the low elevation forests of western Montana. For Ecol Manag 203:331–343")]
#ref-entry[#text("Markewitz D (2006) Fossil fuel carbon emissions from silviculture: impacts on net carbon sequestration in forests. For Ecol Manag 236:153–161")]
#ref-entry[#text("Marschner B, Brodowski S, Dreves A et al (2008) How relevant is recalcitrance for the stabilization of organic matter in soils? J Plant Nutr Soil Sci 171(1):91–110")]
#ref-entry[#text("Maser C, Cline SP, Cromack K Jr et al (1988) What we know about large trees that fall to the forest floor. In: Maser C, Tarrant RF, Trappe JM, Franklin JF (eds) From the forest to the sea: a story of fallen trees. General Technical Report PNW-GTR-229. U.S. Department of Agriculture, Forest Service, Pacific Northwest Research Station; Portland, pp 25–46")]
#ref-entry[#text("Massman WJ, Frank JM (2005) Effect of a controlled burn on the thermophysical properties of a dry soil using a new model of soil heat flow and a new high temperature heat flux sensor. Int J Wildland Fire 13(4):427–442")]
#ref-entry[#text("Matthes JH, Lang AK, Jevon FV, Russell SJ (2018) Tree stress and mortality from emerald ash borer does not systematically alter short-term soil carbon flux in a mixed northeastern U.S. forest. Forests 9:37")]
#ref-entry[#text("Maurer GE, Chan AM, Trahan NA et al (2016) Carbon isotopic composition of forest soil respiration in the decade following bark beetle and stem girdling disturbances in the Rocky Mountains. Plant Cell Environ 39:1513–1523")]
#ref-entry[#text("McSherry ME, Ritchie ME (2013) Effects of grazing on grassland soil carbon: a global review. Glob Chang Biol 19(5):1347–1357")]
#ref-entry[#text("Millennium Ecosystem Assessment (2003) Ecosystem and human well-being: a framework for assessment. Island Press, Washington, DC")]
#ref-entry[#text("Minasny B, Malone BP, McBratney AB et al (2017) Soil carbon 4 per mille. Geoderma 292:59–86")]
#ref-entry[#text("Morehouse K, Johns T, Kaye J, Kaye M (2008) Carbon and nitrogen cycling immediately following bark beetle outbreaks in southwestern ponderosa pine forests. For Ecol Manag 255:2698–2708")]
#ref-entry[#text("Nagel LM, Palik BJ, Battaglia MA et al (2017) Adaptive silviculture for climate change: a national experiment in manager-scientist partnerships to apply an adaptation framework. J For 115(3):167–178")]
#ref-entry[#text("National Forest Management Act of 1976; Act of October 22, 1976; 16 U.S.C. 1600")]
#ref-entry[#text("Nave LE, Vance ED, Swanston CW, Curtis PS (2010) Harvest impacts on soil carbon storage in temperate forests. For Ecol Manag 259:857–866")]
#ref-entry[#text("Nave LE, Domke GM, Hofmeister KL et al (2018) Reforestation can sequester two petagrams of carbon in U.S. topsoils in a century. Proc Natl Acad Sci 115(11):2776–2781")]
#ref-entry[#text("Neary DG, Klopatek CC, DeBano LF, Ffolliott PF (1999) Fire effects on belowground sustainability: a review and synthesis. For Ecol Manag 122:51–71")]
#ref-entry[#text("Neary DG, Trettin CC, Page-Dumroese D (2010) Soil quality monitoring: examples of existing protocols. In: Page-Dumroese D, Neary D, Trettin C (eds) Scientific background for soil monitoring on national forests and rangelands: workshop proceedings. Proceedings RMRS-P-59. U.S. Department of Agriculture, Forest Service, Rocky Mountain Research Station, Fort Collins, pp 61–77")]
#ref-entry[#text("Neff JC, Reynolds RL, Belnap J, Lamothe P (2005) Multi-decadal impacts of grazing on soil physical and biogeochemical properties in southeast Utah. Ecol Appl 15(1):87–95")]
#ref-entry[#text("Neff JC, Barger NN, Baisden WT et al (2009) Soil carbon storage responses to expanding pinyon-juniper populations in southern Utah. Ecol Appl 19:1405–1416")]
#ref-entry[#text("Norton JB, Monaco TA, Norton U (2007) Mediterranean annual grasses in western North America: kids in a candy store. Plant Soil 298(1–2):1–5")]
#ref-entry[#text("Noss RF (2001) Beyond Kyoto: forest management in a time of rapid climate change. Conserv Biol 15(3):578–590")]
#ref-entry[#text("Nuzzo VA, Maerz JC, Blossey B (2009) Earthworm invasion as the driving force behind plant invasion and community change in northeastern North American forests. Conserv Biol 23(4):966–974")]
#ref-entry[#text("O’Neill KP, Amacher MC, Perry CH (2005) Soils as an indicator of forest health: a guide to the collection, analysis, and interpretation of soil indicator data in the Forest Inventory and Analysis program. General Technical Report NC-GTR-258. U.S. Department of Agriculture, Forest Service, North Central Research Station, St. Paul, 53 p")]
#ref-entry[#text("Oldfield EE, Wood SA, Bradford MA (2017) Direct effects of soil organic matter on productivity mirror those observed with organic amendments. Plant Soil 423(1–2):363–373")]
#ref-entry[#text("Ouimet R, Tremblay S, Périé C, Prégent G (2007) Ecosystem carbon accumulation following fallow farmland afforestation with red pine in southern Québec. Can J For Res 37(6):1118–1133")]
#ref-entry[#text("Owen JJ, Parton WJ, Silver WL (2015) Long-term impacts of manure amendments on carbon and greenhouse gas dynamics of rangelands. Glob Chang Biol 21(12):4533–4547")]
#ref-entry[#text("Page-Dumroese DS, Jurgensen MF (2006) Soil carbon and nitrogen pools in mid- to late-successional forest stands of the northwestern United States: potential impact of fire. Can J For Res 36:2270–2284")]
#ref-entry[#text("Page-Dumroese DS, Brown RE, Jurgensen MF, Mroz GD (1999) Comparison of methods for determining bulk densities of rocky forest soils. Soil Sci Soc Am J 63(2):379–383")]
#ref-entry[#text("Page-Dumroese DS, Coleman MD, Thomas SC (2017) Chapter 15: Opportunities and uses of biochar on forest sites in North America. In: Bruckman V, Varol A, Uzun BB, Liu J (eds) Biochar: a regional supply chain approach in view of mitigating climate change. Cambridge University Press, Cambridge, UK, pp 315–336")]
#ref-entry[#text("Page-Dumroese DS, Ott MR, Strawn DG, Tirocke JM (2018) Using organic amendments to restore soil physical and chemical properties of a mine site in northeastern Oregon, USA. Appl Eng Agric 34(1):43–55")]
#ref-entry[#text("Pan Y, Birdsey RA, Fang J et al (2011) A large and persistent carbon sink in the world’s forests. Science 333(6045):988–993")]
#ref-entry[#text("Pellegrini AFA, Ahlström A, Hobbie SE et al (2017) Fire frequency drives decadal changes in soil carbon and nitrogen and ecosystem productivity. Nature 553:194–198")]
#ref-entry[#text("Peltzer DA, Allen RB, Lovett GM et al (2010) Effects of biological invasions on forest carbon sequestration. Glob Chang Biol 16(2):732–746")]
#ref-entry[#text("Phillips RP, Meier IC, Bernhardt ES et al (2012) Roots and fungi accelerate carbon and nitrogen cycling in forests exposed to elevated CO2. Ecol Lett 15(9):1042–1049")]
#ref-entry[#text("Piene H, Van Cleve K (1978) Weight loss of litter and cellulose bags in a thinned white spruce forest in interior Alaska. Can J For Res 8(1):42–46")]
#ref-entry[#text("Piñeiro G, Paruelo JM, Oesterheld M, Jobbágy EG (2010) Pathways of grazing effects on soil organic carbon and nitrogen. Rangel Ecol Manag 63(1):109–119")]
#ref-entry[#text("Post WM, Kwon KC (2000) Soil carbon sequestration and land-use change: processes and potential. Glob Chang Biol 6(3):317–327")]
#ref-entry[#text("Powers RF, Scott DA, Sanchez FG (2005) The North American long-term soil productivity experiment: findings from the first decade of research. For Ecol Manag 220(1):31–50")]
#ref-entry[#text("Prater MR, Obrist D, Arnone JA III, DeLucia EH (2006) Net carbon exchange and evapotranspiration in postfire and intact sagebrush communities in the Great Basin. Oecologia 146(4):595–607")]
#ref-entry[#text("Prieto-Fernández A, Acea MJ, Carballas T (1998) Soil microbial and extractable C and N after wildfire. Biol Fertil Soils 27(2):132–142")]
#ref-entry[#text("Raison RJ (1979) Modification of the soil environment by vegetation fires, with particular reference to nitrogen transformations: a review. Plant Soil 51:73–108")]
#ref-entry[#text("Reddy AD, Hawbaker TJ, Wurster F et al (2015) Quantifying soil carbon loss and uncertainty from a peatland wildfire using multi-temporal LiDAR. Remote Sens Environ 170:306–316")]
#ref-entry[#text("Reeder JD, Schuman GE (2002) Influence of livestock grazing on C sequestration in semi-arid mixed-grass and short-grass rangelands. Environ Pollut 116(3):457–463")]
#ref-entry[#text("Reisser M, Purves RS, Schmidt MWI, Abiven S (2016) Pyrogenic carbon in soils: a literature-based inventory and a global estimation of its content in soil organic carbon and stocks. Front Earth Sci 4:80")]
#ref-entry[#text("Rhoades CC, Hubbard RM, Elder K (2017) A decade of streamwater nitrogen and forest dynamics after a mountain pine beetle outbreak at the Fraser experimental Forest, Colorado. Ecosystems 20(2):380–392")]
#ref-entry[#text("Robichaud PR, Lewis SA, Wagenbrenner JW et al (2013) Post-fire mulching for runoff and erosion mitigation: part I: effectiveness at reducing hillslope erosion rates. Catena 105:75–92")]
#ref-entry[#text("Russell WH, McBride JR (2003) Landscape scale vegetation-type conversion and fire hazard in the San Francisco bay area open spaces. Landsc Urban Plan 64(4):201–208")]
#ref-entry[#text("Sackett SS, Haase SM (1992) Measuring soil and tree temperatures during prescribed fires with thermocouple probes. General Technical Report PSW-GTR-131. U.S. Department of Agriculture, Forest Service, Pacific Southwest Research Station, Berkeley, 15 p")]
#ref-entry[#text("Sánchez Meador A, Springer JD, Huffman DW et al (2017) Soil functional responses to ecological restoration treatments in frequent-fire forests of the western United States: a systematic review. Restor Ecol 25(4):497–508")]
#ref-entry[#text("Sanchez FG, Tiarks AE, Kranabetter JM et al (2006) Effects of organic matter removal and soil compaction on fifth-year mineral soil carbon and nitrogen contents for sites across the United States and Canada. Can J For Res 36(3):565–576")]
#ref-entry[#text("Sanford RL Jr, Parton WJ, Ojima DS, Lodge DJ (1991) Hurricane effects on SOC dynamics and forest production in the Luquillo Experimental Forests, Puerto Rico: results of simulation modeling. Biotropica 24:364–372")]
#ref-entry[#text("Schaedel MS, Larson AJ, Affleck DLR et al (2017) Early forest thinning changes aboveground carbon distribution among pools, but not total amount. For Ecol Manag 389:187–198")]
#ref-entry[#text("Scharlemann JPW, Tanner EVJ, Hiederer R, Kapos V (2014) Global soil carbon: understanding and managing the largest terrestrial carbon pool. Carbon Manage 5:81–91")]
#ref-entry[#text("Scheu S, Parkinson D (1994) Effects of earthworms on nutrient dynamics, carbon turnover and microorganisms in soils from cool temperate forests of the Canadian Rocky Mountains—laboratory studies. Appl Soil Ecol 1(2):113–125")]
#ref-entry[#text("Schlesinger WH, Lichter J (2001) Limited carbon storage in soil and litter of experimental forest plots under increased atmospheric CO2. Nature 411(6836):466–469")]
#ref-entry[#text("Schmidt MWI, Torn MS, Abiven S et al (2011) Persistence of soil organic matter as an ecosystem property. Nature 478:49–56")]
#ref-entry[#text("Schnitzer M, Kodama H (1977) Reactions of minerals with soil humic substances. In: Dixon JB, Weed SB (eds) Minerals and their roles in the soil environment. Soil Science Society of America, Madison, pp 741–770")]
#ref-entry[#text("Schoenholtz SH, Miegroet HV, Burger JA (2000) A review of chemical and physical properties as indicators of forest soil quality: challenges and opportunities. For Ecol Manag 138(1):335–356")]
#ref-entry[#text("Schreiner EG, Krueger KA, Houston DB, Happe PJ (1996) Understory patch dynamics and ungulate herbivory in old-growth forests of Olympic National Park, Washington. Can J For Res 26(2):255–265")]
#ref-entry[#text("Schuman GE, Janzen HH, Herrick JE (2002) Soil carbon dynamics and potential carbon sequestration by rangelands. Environ Pollut 116(3):391–396")]
#ref-entry[#text("Schuur EAG, McGuire AD, Schädel C et al (2015) Climate change and the permafrost carbon feedback. Nature 520(7546):171–179")]
#ref-entry[#text("Scott NA, Saggar S, McIntosh PD (2001) Biogeochemical impact of Hieracium invasion in New Zealand’s grazed tussock grasslands: sustainability implications. Ecol Appl 11(5):1311–1322")]
#ref-entry[#text("Sierra CA, Trumbore SE, Davidson EA et al (2015) Sensitivity of decomposition rates of soil organic matter with respect to simultaneous changes in temperature and moisture. J Adv Model Earth Syst 7:335–356")]
#ref-entry[#text("Silver WL, Ryals R, Eviner V (2010) Soil carbon pools in California’s annual grassland ecosystems. Rangel Ecol Manag 63(1):128–136")]
#ref-entry[#text("Spears JDH, Holub SM, Harmon ME, Lajtha K (2003) The influence of decomposing logs on soil biology and nutrient cycling in an old-growth mixed coniferous forest in Oregon, USA. Can J For Res 33(11):2193–2201")]
#ref-entry[#text("Steinbeiss S, Gleixner G, Antonietti M (2009) Effect of biochar amendment on soil carbon balance and soil microbial activity. Soil Biol Biochem 41(6):1301–1310")]
#ref-entry[#text("Sulman BN, Phillips RP, Oishi AC et al (2014) Microbe-driven turnover offsets mineral-mediated storage of soil carbon under elevated CO2. Nat Clim Chang 4(12):1099–1102")]
#ref-entry[#text("Sundquist ET, Ackerman KV, Bliss NB et al (2009) Rapid assessment of U.S. forest and soil organic carbon storage and forest biomass carbon-sequestration capacity. Open-File Report 2009–1283. U.S. Department of the Interior, Geological Survey, Reston, 15 p. https://pubs.er.usgs.gov/publication/ofr20091283")]
#ref-entry[#text("Sutton R, Sposito G (2005) Molecular structure in soil humic substances: the new view. Environ Sci Technol 39(23):9009–9015")]
#ref-entry[#text("Svejcar T, Angell R, Bradford JA et al (2008) Carbon fluxes on North American rangelands. Rangel Ecol Manag 61:465–474")]
#ref-entry[#text("Tate RL III (1987) Soil organic matter: biological and ecological effects. Wiley Interscience, New York, 291 p")]
#ref-entry[#text("Thomey ML, Collins SL, Vargas R et al (2011) Effect of precipitation variability on net primary production and soil respiration in a Chihuahuan Desert grassland. Glob Chang Biol 17:1505–1515")]
#ref-entry[#text("Thornton PE, Law BE, Gholz HL et al (2002) Modeling and measuring the effects of disturbance history and climate on carbon and water budgets in evergreen needleleaf forests. Agric For Meteorol 113:185–222")]
#ref-entry[#text("Trahan NA, Dynes EL, Pugh E et al (2015) Changes in soil biogeochemistry following disturbance by girdling and mountain pine beetles in subalpine forests. Oecologia 177(4):981–995")]
#ref-entry[#text("U.S. Global Change Research Program [USGCRP] (2018) Second State of the Carbon Cycle Report (SOCCR2): a sustained assessment report (Cavallaro N, Shrestha G, Birdsey R et al (eds)). Washington, DC. 878 p")]
#ref-entry[#text("USDA Forest Service [USDA FS] (2012) National Forest System land management planning rule. 36 CFR part 219 RIN0596-AD2. Fed Regist Rules Regul 77(68):21162–21276")]
#ref-entry[#text("Van Miegroet H, Jandl R (2007) Are nitrogen-fertilized forest soils sinks or sources of carbon? Environ Monit Assess 128(1–3):121–131")]
#ref-entry[#text("Vesterdal L, Dalsgaard M, Felby C et al (1995) Effects of thinning and soil properties on accumulation of carbon, nitrogen and phosphorus in the forest floor of Norway spruce stands. For Ecol Manag 77(1–3):1–10")]
#ref-entry[#text("Wagai R, Mayer LM, Kitayama K, Knicker H (2008) Climate and parent material controls on organic matter storage in surface soils: a three-pool, density-separation approach. Geoderma 147(1–2):23–33")]
#ref-entry[#text("Wagai R, Mayer LM, Kitayama K (2009) Nature of the “occluded” low-density fraction in soil organic matter studies: a critical review. Soil Sci Plant Nutr 55(1):13–25")]
#ref-entry[#text("Warnock DD, Litvak ME, Morillas L, Sinsabaugh RL (2016) Drought-induced piñon mortality alters the seasonal dynamics of microbial activity in piñon–juniper woodland. Soil Biol Biochem 92:91–101")]
#ref-entry[#text("Wolfe BE, Klironomos JN (2005) Breaking new ground: soil communities and exotic plant invasion. Bioscience 55(6):477–487")]
#ref-entry[#text("Yanai RD, Arthur MA, Siccama TG, Federer CA (2000) Challenges of measuring forest floor organic matter dynamics. For Ecol Manag 138(90):273–283")]
#ref-entry[#text("Zhang Y, Wolfe SA, Morse PD et al (2015a) Spatiotemporal impacts of wildfire and climate warming on permafrost across a subarctic region, Canada: impacts of fire on permafrost. J Geophys Res Earth 120(11):2338–2356")]
#ref-entry[#text("Zhang B, Zhou X, Zhou L, Ju R (2015b) A global synthesis of below-ground carbon responses to biotic disturbance: a meta-analysis. Glob Ecol Biogeogr 24(2):126–138")]
]

#license-note[本章依据 Creative Commons Attribution 4.0 International（CC BY 4.0）许可协议开放获取。本章中的图像及其他第三方材料均包含在本章的 CC BY 4.0 许可范围内，除非材料署名处另有说明；若拟按其他方式使用本章内容，请直接联系版权持有人。]
