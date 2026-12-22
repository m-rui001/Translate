#import "../template.typ": *
#ch-title[第 16 章　机器人伦理：伦理设计考量]
#chapinfo([Dylan Cawthorne#super[1]], [（1）南丹麦大学（University of Southern Denmark）无人航空系统中心（Unmanned Aerial Systems Center），丹麦欧登塞 \\ Dylan Cawthorne 电子邮箱：dyca\@sdu.dk])
#sec[16.1　学习目标]
#blist([识别机器人学领域中的一些伦理设计考量。], [熟悉三种主要的规范伦理理论。], [理解为什么技术并非伦理中立的。], [认识到技术存在于特定情境之中。], [运用 PPPP 模型来识别并设计一个更可取的未来。], [识别与机器人设计相关的一些人类价值。], [应用价值敏感设计方法。], [识别受影响的利益相关者。], [运用伦理检查清单、标准、设计原则和框架。], [识别支持人类价值的设计特征的具体示例。], [了解用于负责任创新的 AIRR 框架。], [能够回答以下问题：“我应该制造这台机器人吗？如果应该，为什么？如果不应该，又为什么不应该？”], [运用本章中的理论与工具，设计你自己的、融入伦理考量的机器人。])

#sec[16.2　引言]
2019年5月，一架12千克的医疗配送无人机在瑞士坠毁，距离幼儿园儿童仅50米（Ackerman, 2019）（图16.1）。此次事故无人受伤或死亡，但无人机及其降落伞系统的故障导致瑞士邮政（Swiss Post）立即暂停由硅谷公司 Matternet 制造的大型四旋翼无人机的运营（2021）。该系统旨在在医院之间快速运送最多2千克的急需医疗样本以挽救生命，却可能无意中导致一名小孩死亡。如果无人机的收益大于风险，是否仍应使用它？让无人机飞行路线下方城市中的居民承受受伤或死亡的风险，是否公平？那些需要紧急医疗救治的病人又该如何？无人机不正在帮助他们吗？而我们作为机器人工程师和制造者，对自己的造物又肩负着怎样的责任？本章将介绍该领域的一些伦理考量，并提供用于设计融入伦理考量的机器人系统的理论与工具。

#fig("figures/472420_1_En_16_Fig1_HTML.jpg", "16.1", [在瑞士某幼儿园附近林区坠毁的 Matternet（2021）无人机。应急降落伞已展开，但连接降落伞与无人机的绳索被割断，致使这架12千克的无人机自由落体坠地。图片经许可使用，来自 SUST（2019）], w: 82%)

#subsec[行业视角]
#strong[Nolwenn Briquet，Kortex 控制团队负责人。] Kinova inc. 我在求学期间一直对机电一体化课程感兴趣。自动化、机械和电子学等学科相结合，让我觉得这些课程最接近前沿系统。在整个求学期间乃至毕业之后，我一步步做出选择，朝着这个方向努力。2014 年，我在一家机器人研究实验室担任机器人工程师，从事协作机器人应用研究，随后在人机交互领域攻读博士。这段经历让我特别铭记的是，它不仅让我发展了专业技能，也促使我思考通过机器人技术实现自动化时人的位置，以及我们作为设计这些系统的工程师在这一演进中承担的责任。我最终于 2019 年加入 Kinova，担任机器人控制开发人员，最近成为控制团队负责人。从事机器人工作时，我们的行动对社会的影响这一问题无法回避。在一些国家，机器人化被视为克服劳动力短缺的途径，而在另一些国家，它则被视为真正的威胁。当我有机会从事协作机器人工作时，吸引我的是发挥人与机器人互补性的理念，从而让人保持在回路中。常见的说法是，人负责需要决策技能、批判性思维、有时甚至需要灵巧操作的任务，而重复性、非增值任务则交给机器人。然而，在许多情况下，我们可以看到这些机器人真正的优势在于它们易于集成到工作空间，因为不需要放在安全笼中。在某些情况下，将人排除在回路之外的唯一限制是技术限制，而我在工作中致力于推动这一限制后退。因此，时至今日，我仍面临如下困境：这些究竟是协作机器人成功的真正原因，还是更多是公共话语政治化和“协作机器人漂绿”（cobot-washing）的问题？机器人伦理学领域近年来一直是热门话题。如今，责任问题体现在多个层面：在研究者层面，研究者将其成果共享到公共领域；在机器人制造商层面，制造商为将在市场上投入应用的机器人系统设计功能；在系统集成商层面，集成商负责机器人应用的安全。在研究界层面，研究者对所共享数据和结果的完整性已有认识。在工业领域，这一问题由近年来不断演进的标准涵盖，这些标准已将安全考量纳入其中。然而，还需采取进一步措施，应对与人工智能进步相关的伦理问题；人工智能的成果看似极具前景，但其可控性和可预测性也较低。

#sec[16.3　伦理学]
伦理学是哲学的一个分支，研究的是关于对与错的问题，以及如何在世界上最好地生活与行动（“Ethics,” 2021）。但伦理学与机器人设计有什么关系呢？技术哲学家 Peter-Paul Verbeek 认为，“该领域大多数学者都认同，技术会主动帮助塑造文化与社会，而非仅仅是实现人类目的的 neutral 手段”（Verbeek, 2008）。这意味着我们设计和建造的机器人不仅会执行某项任务，它们的能力还会让某些行动更容易实施、让另一些行动更难以实施——而这会带来道德上的后果。例如，医疗无人机可以让医院之间紧急医疗样本的运送更快，但也会让确保样本在运送途中的安全变得更加困难。一台用于焊接汽车车架的工业机械臂可以让装配更快，但它也可能让工厂工人更难培养自己的焊接技能。当我们考虑这些技术被大规模推广后的影响时，任务的复杂性会变得更加具有挑战性——也更加关键。医疗快递员和焊工这类工作会完全消失吗？对人们的身体、心理和物质福祉的长期影响又会是什么？技术总是存在于一定的背景之中，因此我们可能会问：这台机器人将在哪里部署？是在一个工人很有可能接受再培训、去制造机器人或与机器人协作的国家吗？还是这些人会变得多余？因此，作为负责任的技术人员，我们需要意识到该领域中相关的伦理考量、使用背景以及潜在的长期影响——并就我们的新机器人应具备哪些能力做出有理有据的选择。

#subsec[16.3.1　规范伦理学]
幸运的是，伦理学作为一门学问已有数千年的历史，我们在设计机器人时可以运用大量的理论和工具。伦理问题可以在规范伦理学的层面上加以探讨（“Ethics,” 2021）。规范伦理理论对机器人设计者很有用，因为它们提供了看待什么是道德上良好的技术——或者至少是支持道德上良好行动的技术——的指导。需要注意的是，道德上良好的后果、行动和行为如何定义，可能因背景不同、文化不同而有所差异。

#subsec[16.3.2　后果主义]
有一类规范伦理学侧重于一个人行动的结果或后果，被称为后果主义（“Consequentialism,” 2003）。其中包括功利主义，它主张我们应当以这样的方式行动：使我们行动的后果为最多的人带来最大的善（“Consequentialism,” 2003）。例如，心脏病是全球首要的死因，占 16%（World\_Health\_Organization, 2020）——如果我们能设计出一款鼓励人们锻炼的移动机器人或无人机，就有可能帮助很多人过上更长寿、更健康的生活。然而，无人机的收益必须超过负面结果，例如伤害、隐私侵犯，以及在生产过程中和无人机使用寿命结束时所造成的环境影响。背景也很重要；在一些国家，心脏病的发病率可能远低于其他国家，而隐私的践行方式也可能因文化而异。

#subsec[16.3.3　义务论]
另一种规范伦理学进路是道义论（deontology），它关注行动本身的正当或错误，而非行动的结果或后果（“Deontological Ethics,” 2020）。道义论是一种基于规则的进路：符合道德规范——“正当”（the Right）——的行动是被允许的，不符合规范的行动则不应当采取。例如，如果遵循不杀害无辜者的规则，那么我们就不应设计以无辜者为目标的武器化机器人。又如，如果人应当拯救生命，那么我们就应当设计能够鼓励人们锻炼的移动机器人或无人机。从后一个例子可以看出，不同的规范伦理理论可能建议我们在特定情境下采取相同的行动，但理由或许不同。然而，规范理论之间有时存在重要差异。在后果主义中，如果某一不当行动能为更多人带来总体积极的结果，那么采取该行动是可以接受的。从道义论的立场看，这不会被接受，因为道义论认为“正当”优先于“善”（“Deontological Ethics,” 2020）。

#subsec[16.3.4　美德伦理学]
第三种规范理论是美德伦理学；它关注人的道德品格，旨在引导人成为或努力成为何种类型的人（“Virtue Ethics,” 2016）。需要长期追求和培养的美德包括诚实、勇气、关怀和智慧（Vallor, 2016）。设计能够减少工作场所伤害的工业机械臂，是（间接）培养关怀他人之美德的一种方式。开发一种可提供快速医疗护理的无人机，并使由此提高的效率让医护人员有更多时间陪伴患者，这将是支持关怀美德培养的另一种方式。再者，不同美德的表现方式可能因情境和文化而异。三种规范理论总结于表 16.1。

#block(breakable: false, width: 100%)[
#tabcap("16.1", [三种主要规范伦理理论])
#block(breakable: true, width: 100%, above: 0.3em, below: 0.5em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.35em)
  #set text(size: 9pt)
  #show table.cell: set align(left + top)
  #table(columns: (auto, 1fr), inset: 4.5pt, stroke: 0.4pt + rgb("#8a8a8a"),
    table.header([#strong[后果主义]], [行动的结果/后果最为重要]),
    [],
    [指导行动],
    [],
    [包括功利主义——为最多的人/生命体带来最多的“善”],
    [#strong[道义论]],
    [基于规则的进路],
    [],
    [指导行动],
    [#strong[美德伦理学]],
    [关注美德/道德品格],
    [],
    [指导一个人应当成为/立志成为何种类型的人])
]

]

三种规范理论都强调人类价值——价值就是个人或群体认为在生活中重要的东西（Friedman et al., 2013）。与技术设计相关的人类价值包括人类福祉、隐私、自由、平静和环境可持续性（Friedman et al., 2013）。本章后文将说明如何在机器人设计全过程中运用人类价值，以促进人类繁荣。

#sec[16.4　技术的非中立性]
技术以复杂的方式与人和社会互动并对其产生影响——但从来不是以伦理中立的方式。设计并建造某物会改变人们可获得的能力范围和可能行动的范围（Verbeek, 2008）。有时，技术被描述为“平台”——Facebook 和 YouTube 等社交媒体应用（Gillespie, 2010）、无人机（Cawthorne & Devos, 2020）以及机器人都是如此。这些说法代表了技术哲学中一个更古老的概念，即技术中立性（Vermaas et al. 2007）。技术中立性使公司、政府和工程师得以与产品使用所导致的责任保持距离。例如，如果有人用无人机运输非法毒品，无人机制造商可以声称是用户#emph[误]用了其产品。然而，无人机显然在犯罪中起了作用，而作为优秀的机器人设计者，我们应当意识到系统存在许多不同的可能用途，并据此进行设计，使系统能够阻止——或至少增加难度——人们用系统去做不道德的事情。此后，技术中立性概念已被一种情境化、交互性的模型所取代。这意味着情境、用户和技术本身都在由此产生的中介作用以及可能引发的行动中发挥作用。如前所述，这意味着技术在人类行动中扮演着关键角色；既然人类行动具有道德相关性，那么技术设计也具有道德相关性。

#subsec[16.4.1　军民两用]
创造具有伦理意识的机器人可能并不容易，尤其是考虑到无人机和机器人系统具有军民两用技术的性质。军民两用是指系统既可在民用情境中使用，也可在军事情境中使用的能力（Novitzky et al., 2018）。许多规范性方法允许使用军事技术，特别是用于自卫，或作为“正义战争”（即“可正当化的”战争）的一部分（Lin et al., 2008）；但为帮助农民而开发测绘农田无人机的人，可能并未打算让系统用于军事侦察。同样，开发将受伤士兵运离危险区域的机器人的人，可能也不曾预料系统会被用于在拥挤城市中配送包裹。实践中，民用向军用、军用向民用都存在大量技术转移。无人机最初在大学研究实验室中开发，随后在军事领域大量扩散，如今在民用领域正快速增长（Choi-Fitzpatrick et al., 2016）。此外，一项技术究竟属于民用还是军用可能难以判定——例如执行边境巡逻的机器人和无人机，或用于私人安保的机器人和无人机。尽管如此，某些能力在一种情境中比在另一种情境中更为相关，而我们可以针对预期情境进行设计。例如，在敌人试图摧毁系统的军事情境中，无人机的生存能力将是一项高度相关的能力，而在民用情境中这一能力的重要性则低得多（Van Wynsberghe & Nagenborg, 2016）。如何针对相关能力进行设计，将在价值敏感设计一节中更详细地说明#strong[.]

#sec[16.5　技术决定论与多重未来]
有时有人声称，技术会以某些方式发展，而我们无力阻止它。例如，未来必然会出现更多的无人机和机器人。这种观念称为技术决定论（technological determinism）(Verbeek, 2008)。在技术哲学中，这一观念已大多被“多种可能未来”的理念所取代——例如图 16.2 所示的 PPPP 模型，即“或然、似真、可能、更可取”（probable, plausible, possible, preferable）模型——该理念强调人的能动性以及我们在塑造技术发展中所起的作用。显然，如果所有人出于某种原因决定停止开发无人机和机器人，公司决定停止生产它们，政府宣布它们非法，人们也不再购买它们，那么未来的无人机和机器人就不会更多了。有许多经济力量（如盈利能力）和人的力量（如好奇心），使机器人未来很可能大量涌现，但这并非不可避免。因此，作为机器人设计师，在未来技术发展的轨迹方面我们握有很大的力量，并需要在这样做时以负责任的方式行事；这一主题将在关于“责任”的一节中作更详细的探讨。

#fig("figures/472420_1_En_16_Fig2_HTML.png", "16.2", [“PPPP”——即“或然、似真、可能、更可取”（probable, plausible, possible, preferable）——模型表明未来取决于我们在当下的所作所为，并且我们可以选择面向一个更可取的未来而非最可能的（或然的）未来来设计我们的机器人系统。作者绘图，基于 Dunne 和 Raby (2013)], w: 82%)

因此，对我们设计师而言，一些关键的首要问题可能是问自己：“我们究竟该不该建造这台无人机或机器人？”“它将带来哪些可能的机遇、风险和变化？”“谁将受益最多，谁将承担最大风险？”“而如果我们应当设计这个系统，它应该具备哪些能力和特性——又不应该具备哪些？”稍后在#strong[价值敏感设计，]一节中，我们将探讨解决这些问题的具体方式。

#sec[16.6　设计中的人类价值]
许多与一般技术设计相关——对我们机器人设计而言同样相关——的人类价值已被提出，并列于表 16.2 中。这里，价值指人类认为在生活中重要且有意义的事物 (Friedman et al., 2013)。价值不同于偏好；偏好是个体所持有的看法，而价值则更为普遍，为大多数人所持有 (Van de Poel, 2009)。例如，我可能喜欢蓝色（这是我的偏好），而你可能喜欢绿色（你的偏好）。但我们都深深珍视自身的人身安全以及他人的安全。人类价值的重要性和普遍性使其对繁荣生活至关重要，这也正是它们与设计师和工程师如此相关的原因，因为我们的技术能够支持（或削弱）这些价值。

#block(breakable: false, width: 100%)[
#tabcap("16.2", [技术设计中被认为相关的十二种人类价值。基于 Friedman 等 (2013) 的表 4.1])
#block(breakable: true, width: 100%, above: 0.3em, below: 0.5em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.35em)
  #set text(size: 9pt)
  #show table.cell: set align(left + top)
  #table(columns: (auto, 1fr), inset: 4.5pt, stroke: 0.4pt + rgb("#8a8a8a"),
    table.header([#strong[人类福祉]], [包括身体、心理和物质福祉。身体福祉关乎身体健康等身体安康；心理福祉涉及压力等心理健康；物质福祉指物质环境，与经济和就业相关]),
    [#strong[所有权与财产]],
    [拥有物品的权利],
    [#strong[隐私]],
    [决定自身哪些信息可以传达给他人的能力],
    [#strong[无偏见]],
    [不对个人或群体存在系统性不公平],
    [#strong[通用可用性]],
    [能够被所有人成功使用的技术],
    [#strong[信任]],
    [期望得到他人的善意],
    [#strong[人的自主性]],
    [能够以有助于实现自身目标的方式作出决定、制定计划和采取行动的能力],
    [#strong[知情同意]],
    [取得自愿同意，例如在信息系统的使用中],
    [#strong[可问责性]],
    [确保行动能够唯一地追溯到应负责的个人、群体或机构],
    [#strong[平静]],
    [一种平和、镇定的心理状态],
    [#strong[身份认同]],
    [对自身随时间推移是谁的理解],
    [#strong[环境可持续性]],
    [维持生态系统，使其在满足当代人需求的同时不损害后代满足其需求的能力])
]

]

#sec[16.7　价值敏感设计]
价值敏感设计（Value Sensitive Design，VSD）是一种在设计过程早期系统性地纳入技术伦理与社会影响的方法（Friedman 等，2013）。该过程如图 16.3 所示，包括三个阶段：（1）概念阶段，（2）实证阶段，（3）技术阶段。

#fig("figures/472420_1_En_16_Fig3_HTML.png", "16.3", [价值敏感设计过程包括三个阶段：（1）概念阶段，（2）实证阶段和（3）技术阶段。所有阶段之间均存在相互作用，并且随着技术的发展，该过程本身会在设计过程中多次迭代。作者根据 Friedman 等（2013）绘制。], w: 82%)

#subsec[16.7.1　概念阶段]
在价值敏感设计的概念阶段，需要识别伦理考量因素以及受影响的利益相关者。以工厂中的协作机器人（cobot）为例，这包括直接利益相关者，例如与机器人协同工作的工人，也包括间接利益相关者，例如购买该工厂所生产产品的顾客。哲学家和技术伦理学家尤其适合在概念阶段开展伦理考量方面的工作，而社会科学家可以识别利益相关者并帮助理解其价值观。

#subsec[16.7.2　实证阶段]
在价值敏感设计的实证阶段，研究技术与人的交互。人机交互（Human–Robot Interaction，HRI）研究就是一个很好的例子。继续以协作机器人为例，工人期望协作机器人如何行事？他们会信任它并与它近距离协同工作，还是会害怕它而保持距离？（更多内容参见上一章关于社交机器人的讨论。）实证阶段既包括技术与个体的交互，也包括技术与更广泛社会的交互。以无人机为例，其更广泛的使用是否会导致“寒蝉效应”，使人们因为无人机摄像头的监控而认为自己无论身处何处都没有隐私？（Cawthorne 与 Cenci，2019）我们能否通过设计无人机，使其功能以及控制者更加显而易见？（Cawthorne 与 Frederiksen，2020）社会科学家和人机交互专家在实证阶段可以发挥很大作用，他们能够运用多种定量和定性方法更好地理解人与技术的交互，例如通过问卷调查、访谈和焦点小组。

#subsec[16.7.3　技术阶段]
在价值敏感设计（VSD）的技术阶段，来自概念阶段与经验阶段的这些输入被用于设计一项技术——例如协作机器人或无人机——以支持此前所确定的良性人类价值与积极社会影响。“技术阶段致力于理解人工物（即技术、机器人）在具体情境中的表现，以及它如何体现价值或未能体现价值”（Van Wynsberghe & Nagenborg，2016）。另一种做法是先选择一项技术，再评估其社会与伦理影响；也可以由某种社会现象为新技术的诞生提供灵感——VSD 过程可以从任一阶段开始（参见 Friedman 等（2013）中“使用价值敏感设计的实用建议”一节）。

#subsec[16.7.4　情境设计]
VSD 是情境化与嵌入式设计方法的一个例子——每项技术都在其最终使用场所中、并结合将受其采用影响的人员与系统加以考量。同时，VSD 本质上是一种多学科设计方法，因为技术哲学与技术伦理学等领域的专家可以为概念阶段作出贡献，社会科学家可以参与经验阶段，工程师和计算机科学家则可以参与技术阶段。因此，对于我们机器人系统设计者而言，至少了解与伦理和社会影响相关的一些问题，并在负责任地开发技术时与这些领域的专家合作，是有益的。当然，我们不可能一夜之间都成为哲学家或社会科学家，但将哲学问题和人际互动问题纳入考量，是整体性、情境意识和负责任设计实践的一部分。

#sec[16.8　伦理工具]
尽管这一领域仍在发展，但已有许多工具可用，使将伦理纳入机器人系统设计变得更容易。

#subsec[16.8.1　检查清单]
也许最容易使用的是伦理检查清单，例如欧盟“地平线2020”项目中所采用的那种（European\_Union，2019）。该清单就项目提出是或否的问题，这些问题应当识别出相关的伦理问题。例如，“你的研究是否涉及人类参与者？”以及他们是志愿者、弱势个体还是儿童？“你的研究是否涉及个人数据的处理？”以及这是否涉及特殊类别个人数据的处理，例如遗传信息、性生活、族裔、宗教等？此类清单的一个局限在于，它们通常由研究者自行填写，而伦理工作经验有限的研究者可能看不到其技术的潜在风险。此外，大多数伦理问题并不容易归结为简单的是或否问题，而需要复杂的推理与论证。而且，清单完全可能遗漏某个相关的伦理问题。

#subsec[16.8.2　标准]
伦理指南的另一个来源是行业标准。在机器人领域，电气与电子工程师协会（IEEE）是“全球最大的技术专业组织，致力于推动技术进步”（IEEE，2021）。该协会刚刚发布了 7000 系列标准，用于处理系统设计中的伦理问题。该标准运用了设计中的人类价值（参见前文关于设计中的人类价值的章节），并包含价值敏感设计的许多要素（参见前文关于 VSD 的章节）。行业标准有助于工程师按照相似的要求进行设计，并推广一种方法，使公司能够将自己的技术与他人的技术进行比较。然而，标准的购买成本可能很高，这会使个人和小型企业难以获取这些标准。

#subsec[16.8.3　设计原则]
研究人员和组织制定的设计原则与指南也可能有所帮助。例如，加拿大信息与隐私专员于 2012 年提出了针对无人机的“按设计保护隐私”（privacy by design）指南（Cavoukian, 2012）。这些指南包括主动为隐私保护进行设计（而不是在隐私侵犯发生后再作出反应）、将隐私作为默认设置，以及运行可见且透明——见表 16.3。此后，这些设计原则已被用于改进无人机的隐私保护，使其优于传统方法（Cawthorne & Devos, 2020）。

#block(breakable: false, width: 100%)[
#tabcap("16.3", [七项“按设计保护隐私”指南。任何使用摄像头感知世界的机器人系统都需要考虑隐私问题。本表引自 Cawthorne 与 Devos（2020），基于 Cavoukian（2012）])
#block(breakable: true, width: 100%, above: 0.3em, below: 0.5em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0.35em)
  #set text(size: 9pt)
  #show table.cell: set align(left + top)
  #table(columns: (1fr,), inset: 4.5pt, stroke: 0.4pt + rgb("#8a8a8a"),
    table.header([#strong[采取主动而非被动的做法]]),
    [#strong[将隐私作为默认设置]],
    [#strong[将隐私嵌入设计]],
    [#strong[在保持隐私的同时力求功能完整]],
    [#strong[确保对敏感数据进行全生命周期保护]],
    [#strong[运行可见且透明（即可解释）]],
    [#strong[采取兼顾利益相关者的方法]])
]

]

机器人系统的运行要可见且透明可能颇具挑战——机器人如何工作？它具备哪些能力？由谁控制它？这些考量被称为“可解释性”，它们描述了一个系统在运行中的透明程度，以及其行为是否可以归因于对其负责的个人或组织。人工智能（AI）和无人机设计领域都提出了面向可解释性的设计原则，因为这两者从外部看都可能像“黑箱”。人们已经提出了一系列在设计无人机时可解释性时需要考虑的问题，包括“如何设计无人机，才能传达出对其负责的组织和个人？”以及“如何让人从远处就能轻易识别无人机的用途（例如医疗保健）？”另一套旨在限制无人机误用或风险的设计指南示例是“五项能力警示原则”，它要求设计者考虑使用情境、对就业和人类技能的影响，以及对社会和环境的长期影响等方面（Cawthorne & Devos，2020）。设计原则和指南对设计者可能很有用，因为它们提出开放式问题或提供建议，从而为创造力和针对具体情境的解决方案留出空间。然而，与检查清单相比，它们可能更难应用，因为其更为抽象，并且需要基于伦理考量的批判性思维。

#subsec[16.8.4　伦理框架]
可供我们使用的最后一类工具是伦理框架。伦理框架通常处于较高层次，因而有助于评估技术应当采取的总体方向，并确定一项新技术在发展过程中可能面临哪些风险与机遇。其中一种伦理框架关注造福社会的人工智能（Floridi 等，2018）。它以生命伦理学的四项原则为基础——有利（行善）、不伤害（不作恶）、人类自主和公正——并新增一项面向人工智能的使能原则：可解释性。该框架随后被转化到无人机场景中，形成了面向公共医疗领域无人机开发的伦理框架（Cawthorne & Robbins-van Wynsberghe，2020）。该框架已被用于开发一架可快速运送血液样本的固定翼无人机原型（Cawthorne & Robbins-van Wynsberghe，2019）；下一节将考察这一案例研究。

#sec[16.9　案例研究：丹麦医疗无人机的价值敏感设计]
伦理学和价值敏感设计能否帮助我们设计出促进人类繁荣的机器人系统？能否通过设计这项技术，使我们避开本章开头提到的一些风险，例如伤及幼儿的风险？本节将考察一个丹麦医疗无人机案例研究：该无人机采用 VSD（Cawthorne & Robbins-van Wynsberghe，2019）和一种伦理框架（Cawthorne & Robbins-van Wynsberghe，2020）开发，以此作为这些方法如何用于改进真实机器人系统设计的实际范例。原型无人机如图 16.4 所示。

#fig("figures/472420_1_En_16_Fig4_HTML.jpg", "16.4", [丹麦医疗无人机原型；这是已知首例采用 VSD 方法开发的无人机。图片由作者提供，并已获图中主体许可], w: 82%)

价值敏感设计具有整体性和情境性，因此首先需要理解无人机将在何处运行，以及它可能替代哪些流程。丹麦是一个小而富裕的国家，由两个大岛、位于德国北端的一个半岛以及众多小岛组成。这些小型社区地处偏远，医疗服务可能有限；而且人口稀少，也使人们难以论证有必要配备非常昂贵的检测设备，例如用于分析某些疾病血液样本的设备。此外，丹麦卫生部一直在推进医疗服务集中化，关闭了若干地区诊所，同时将较大城市的医院升级为“超级医院”——提供 24 小时护理的医院不久将从 41 家减少到 20 家（Danish\_Municipalities，2015）。在本案例研究中，我们聚焦于小岛 Ærø，它位于丹麦中部岛屿 Fyn 以南约 25 km 处。目前，Ærø 的地区医院平均每天产生 32 份血液样本，由一名快递员在工作日每天运送两次、周末每天运送一次（Sand，2019）。快递员将样本装入保温箱，驾车送往港口。在那里，样本通过渡轮跨越 25 km 的海面送往 Fyn。随后，快递员再驾车行驶几公里，到达位于 Svendborg 的较大医院，样本在那里进行分析。运送频次低且依赖渡轮时刻表，意味着获得检测结果可能需要数小时（Health\_Drone，2021），一些患者可能因此被不必要地隔离，或在一段时间内得不到适当治疗。涉及多个利益相关方：居住在 Ærø 的居民和患者、医护人员、快递员、渡轮运营方，以及丹麦纳税人等。

为用于公共医疗的无人机，与一位机器人伦理学家合作开发了一个伦理框架，如图 16.5 所示（Cawthorne & Robbins-van Wynsberghe, 2020）。该框架旨在帮助无人机设计者将人类价值转化为设计要求（Van de Poel, 2013），并且以生命伦理学原则为基础，因为无人机可能成为医疗系统的一部分。这一价值层级包含四个层次：最顶层是行善与不伤害等伦理原则，其次是人类福祉与隐私等人类价值。再下一层（图中未示出）涉及情境规范——即与所讨论用例相关的具体考量。例如，我们可以将无人机系统的安全性与当前驾车并乘渡轮的流程的安全性进行比较。在层级的底部（图中未示出），我们需要确定能够支撑伦理原则、人类价值和规范——并促进人类繁荣——的设计要求。关于该无人机研制的详细记述，包括其规格与性能，可在参考文献中找到（Cawthorne, 2020; Cawthorne & Robbins-van Wynsberghe, 2019, 2020），其中性能是指对源自伦理框架的设计要求的满足程度。

#fig("figures/472420_1_En_16_Fig5_HTML.png", "16.5", [基于生命伦理学原则与人工智能伦理原则的公共卫生保健无人机设计伦理框架。高层次的伦理原则在框架的第二层被进一步具体化，该层突出了人类福祉、就业、安全、隐私和公平等相关人类价值（Cawthorne & Robbins-van Wynsberghe, 2020）], w: 82%)

丹麦医疗保健无人机是一种固定翼飞行器，这意味着它可以比多旋翼无人机小得多、轻得多，因为靠机翼飞行比靠动力旋翼飞行效率更高。这种无人机重量极轻，即使撞到地面人员也不会造成死亡——它在设计上就是安全的。丹麦无人机的有效载荷较小，因此适用于紧急情况，但不适用于常规运输。无人机的货舱配有安全系统，使运输未经授权的货物更加困难。无人机由飞行员使用隐私保护摄像头系统手动操控，这既能培养无人机驾驶技能，也能使责任比自动化系统更加直接。此外，无人机涂成亮黄色并带有深绿色方格，与丹麦救护车相似，使其用途以及责任人更加明确。如果我们将这种无人机与本​​章开头段落中的无人机进行比较，就会发现关键差异。它们的使用情境并不相同，因此不应直接比较；但丹麦无人机在安全性、隐私、安保、责任和可解释性方面都具有很高的水平，可在保护地面人员的同时带来健康效益。从这个例子可以看出，以整体且价值敏感的方式开发机器人是复杂的，且有许多受影响的利益相关者——有些人将从该技术中受益，有些人则可能受到伤害。在这一复杂过程中，我们作为机器人开发者的责任是什么？我们将在下一节“#strong[负责任的研究与创新]”中探讨这一主题。

#sec[16.10　负责任的研究与创新]
在前面的各节中，我们看到技术并非伦理中立（#strong[技术的非中立性）]，这意味着我们在设计机器人系统时需要考虑伦理。这是负责任研究与创新的第一步——承认我们所设计的事物具有伦理重要性。接下来，问题就转向我们如何真正将伦理作为设计输入来进行设计。在这里，我们可以利用表 16.1 中的规范伦理理论，考虑表 16.2 中列出的人类价值，并利用#strong[价值敏感设计]、#strong[检查清单、标准、设计原则和伦理框架。]这些理论和工具可以帮助我们对抗道德去技能化（moral de-skilling）——即我们越来越不善于做出有伦理依据的决策的过程（Vallor，2015）。理想情况下，我们的道德进步应当与技术进步的步伐保持一致。

#subsec[16.10.1　AIRR 框架]
负责任研究与创新中一个常被引用的框架称为 AIRR：预期、包容、反思性和响应性（Stilgoe 等，2013）。“预期促使研究者和组织提出‘如果……会怎样？’的问题，考虑未来的偶然情况、已知情况、很可能发生的情况、看似合理的情况以及可能出现的情况”（Stilgoe 等，2013）——正如我们之前在图 16.2 的 PPPP 模型中所看到的。包容意味着不仅要考虑有权势的利益相关者，还要考虑所有将受到我们机器人直接或间接影响的人（#strong[VSD 的概念阶段]）。反思性“意味着反观自己的活动、承诺和假设，意识到知识的局限，并留意到对某一问题的特定框定未必被普遍接受”……“反思性意味着重新思考科学与创新中道德劳动分工的主流观念”（Stilgoe 等，2013）——这一点在 VSD 的跨学科方法中得到了体现。响应性“要求具备一种能力，能够根据利益相关者和公众的价值观以及不断变化的情况来改变形态或方向”（Stilgoe 等，2013）。响应性可以从 VSD 过程的迭代性质中看出来（图 16.3）——随着情况变化，我们必须使机器人适应新的情况。

#sec[16.11　本章小结]
总之，跨学科协作、整体性视角以及以伦理为依据的机器人系统设计，使我们最有可能开展负责任研究与创新——并最终促进人类繁荣。

#sec[16.12　复习题]
#blist([三种规范伦理理论分别是什么？它们各自主张什么？], [列出一些与机器人设计相关的人类价值。], [什么是两用性（dual-use）？它对机器人设计有哪些影响？], [列出价值敏感设计的三个阶段；每个阶段会开展哪些活动？每个阶段最相关的研究领域有哪些？], [伦理检查清单有哪些优点和局限？伦理框架呢？], [指出与技术设计中的伦理相关的行业标准有哪些？], [哪些设计原则会对你的机器人设计有用？], [AIRR 代表什么？该框架的四个阶段可以如何应用于你的机器人？], [考虑一个现有或拟议中的机器人或无人机系统：直接和间接利益相关者分别是谁？使用情境是什么？该系统可能带来哪些社会影响？应该建造这个机器人吗？如果应该，为什么？如果不应该，为什么不应该？这个机器人将如何促进人类繁荣？])

#oanote[#strong[开放获取] 本章依据知识共享署名—非商业性使用—禁止演绎 4.0 国际许可协议（#link("http://creativecommons.org/licenses/by-nc-nd/4.0/")[http:\/\/creativecommons.org/licenses/by-nc-nd/4.0/]）的条款授权，该协议允许在任何媒介或格式中进行任何非商业性使用、共享、分发和复制，前提是您须以适当方式署名原作者与来源，提供知识共享许可协议的链接，并说明是否对许可材料进行了修改。根据本许可协议，您无权共享由本章或其部分内容演绎改编而成的材料。本章中的图片或其他第三方材料均包含在本章的知识共享许可协议范围内，除非材料署名行中另有说明。如果某项材料未包含在本章的知识共享许可协议范围内，且您的预期使用未获法定法规许可或超出许可使用范围，则您需要直接向版权持有人取得许可。]
#sec[参考文献]
#reflist([Ackerman, E. (2019). #emph[Swiss post suspends drone delivery service after second crash: An emergency parachute failure raises questions about the safety of urban delivery drones]. #link("https://spectrum.ieee.org/swiss-post-suspends-drone-delivery-service-after-second-crash")[https:\/\/spectrum.ieee.org/swiss-post-suspends-drone-delivery-service-after-second-crash]], [Cavoukian, A. (2012). #emph[Privacy and drones: Unmanned aerial vehicles]. Information and Privacy Commissioner of Ontario, Canada Ontario.], [Cawthorne, D. (2020). #emph[Value sensitive design of unmanned aerial systems.] (PhD Thesis). University of Southern Denmark.], [Cawthorne, D., & Cenci, A. (2019). #emph[Value sensitive design of a humanitarian cargo drone.] Paper presented at the 2019 International conference on unmanned aircraft systems (ICUAS).], [Cawthorne, D., & Devos, A. (2020). #emph[Capability caution in UAV design.] Paper presented at the 2020 International Conference on Unmanned Aircraft Systems (ICUAS).], [Cawthorne, D., & Frederiksen, M. H. (2020). #emph[Using the public perception of drones to design for explicability.] Paper presented at the International Conference on Robot Ethics and Standards (ICRES), Taipei, Taiwan.], [Cawthorne, D., & Robbins-van Wynsberghe, A. (2019). #emph[From HealthDrone to FrugalDrone: Value-sensitive design of a blood sample transportation drone.] Paper presented at the 2019 IEEE International Symposium on Technology and Society (ISTAS).], [Cawthorne, D., & Robbins-van Wynsberghe, A. (2020). An ethical framework for the design, development, implementation, and assessment of drones used in public healthcare. #emph[Science and Engineering Ethics,] #emph[26]#h(0em)\(5), 2867–2891.https:\/\/doi.org/10.1007/s11948-020-00233-1], [Choi-Fitzpatrick, A., Chavarria, D., Cychosz, E., Dingens, J. P., Duffey, M., Koebel, K., Siriphanh, S., Yurika Tulen, M., Watanabe, H., Holland, J., & Juskauskas, T. (2016). #emph[Up in the air: A global estimate of non-violent drone use 2009–2015].], [Consequentialism. (2003). #emph[Stanford encyclopedia of philosophy.] #link("https://plato.stanford.edu/entries/consequentialism/")[https:\/\/plato.stanford.edu/entries/consequentialism/]], [Danish\_Municipalities. (2015). #emph[Here is where your superhospital is located]. #link("http://www.danskekommuner.dk/Global/Artikelbilleder/2015/DK-3/DK-3-side-26-27.pdf")[http:\/\/www.danskekommuner.dk/Global/Artikelbilleder/2015/DK-3/DK-3-side-26-27.pdf]], [Deontological Ethics. (2020). #emph[Stanford encyclopedia of philosophy.] #link("https://plato.stanford.edu/entries/ethics-deontological/")[https:\/\/plato.stanford.edu/entries/ethics-deontological/]], [Dunne, A., & Raby, F. (2013). #emph[Speculative everything: Design, fiction, and social dreaming]. MIT press.], [Ethics. (2021). #emph[Wikipedia.] #link("https://en.wikipedia.org/wiki/Ethics")[https:\/\/en.wikipedia.org/wiki/Ethics]], [European\_Union. (2019). #emph[How to complete your ethics self-assessment]. #link("https://ec.europa.eu/research/participants/data/ref/h2020/grants_manual/hi/ethics/h2020_hi_ethics-self-assess_en.pdf")[https:\/\/ec.europa.eu/research/participants/data/ref/h2020/grants\_manual/hi/ethics/h2020\_hi\_ethics-self-assess\_en.pdf]], [Floridi, L., Cowls, J., Beltrametti, M., Chatila, R., Chazerand, P., Dignum, V., Luetge, C., Madelin, R., Pagallo, U., Rossi, F., & Schafer, B. (2018). AI4People—an ethical framework for a good AI society: Opportunities, risks, principles, and recommendations. #emph[Minds and Machines, 28]#h(0em)\(4), 689–707.], [Friedman, B., Kahn, P. H., Borning, A., & Huldtgren, A. (2013). Value sensitive design and information systems. In #emph[Early engagement and new technologies: Opening up the laboratory] (pp. 55–95). Springer.], [Gillespie, T. (2010). The politics of ‘platforms.’ #emph[New Media Society,] #emph[12]#h(0em)\(3), 347–364.https:\/\/doi.org/10.1177/1461444809342738], [Health\_Drone. (2021). Health Drone: The project. #link("https://sundhedsdroner.dk/index.php?page=the-project")[https:\/\/sundhedsdroner.dk/index.php?page=the-project]], [IEEE. (2021). #emph[7000-2021 standard addressing ethical concerns during systems design].], [Lin, P., Bekey, G., & Abney, K. (2008). #emph[Autonomous military robotics: Risk, ethics, and design]. #link("https://apps.dtic.mil/sti/pdfs/ADA534697.pdf")[https:\/\/apps.dtic.mil/sti/pdfs/ADA534697.pdf]], [Matternet. (2021). #emph[Matternet website]. #link("https://mttr.net/")[https:\/\/mttr.net/]], [Novitzky, P., Kokkeler, B., & Verbeek, P.-P. (2018). The dual-use of drones. #emph[Tijdschrift Voor Veiligheid,] #emph[17]#h(0em)\(1–2), 79–95.https:\/\/doi.org/10.5553/TvV/187279482018017102007], [Sand, P. S. (2019). Director after flight in medical drone: I felt completely safe. #emph[Fyns]. #link("https://www.fyens.dk/erhverv/Direktoer-efterflyvetur-i-laege-drone-Jeg-foelte-mig-helt-tryg/artikel/3318057")[https:\/\/www.fyens.dk/erhverv/Direktoer-efterflyvetur-i-laege-drone-Jeg-foelte-mig-helt-tryg/artikel/3318057]], [Stilgoe, J., Owen, R., & MacNaghten, P. (2013). Developing a framework for responsible innovation. #emph[Research Policy,] #emph[42]#h(0em)\(9), 1568–1580.https:\/\/doi.org/10.1016/j.respol.2013.05.008], [SUST. (2019). #emph[Interim report of the Swiss Safety investigation agency SUST about the accident involving the M2 V9 drone]. #link("https://www.sust.admin.ch/inhalte/AV-berichte/ZB_SUI-9903.pdf")[https:\/\/www.sust.admin.ch/inhalte/AV-berichte/ZB\_SUI-9903.pdf]], [Vallor, S. (2015). Moral deskilling and upskilling in a new machine age: Reflections on the ambiguous future of character. #emph[Philosophy and Technology,] #emph[28]#h(0em)\(1), 107–124.https:\/\/doi.org/10.1007/s13347-014-0156-9], [Vallor, S. (2016). #emph[Technology and the virtues: A philosophical guide to a future worth wanting]. Oxford University Press.], [Van de Poel, I. (2009). Values in engineering design. In #emph[Philosophy of technology and engineering sciences] (pp. 973–1006). Elsevier.], [Van de Poel, I. (2013). Translating values into design requirements. In #emph[Philosophy and engineering: Reflections on practice, principles and process] (pp. 253–266). Springer.], [Van Wynsberghe, A., & Nagenborg, M. (2016). Civilizing drones by design. In #emph[Drones and responsibility] (pp. 148–165). Routledge.], [Verbeek, P.-P. (2008). Morality in design: Design ethics and the morality of technological artifacts. In #emph[Philosophy and design] (pp. 91–103). Springer.], [Vermaas, P. E., Kroes, P., Light, A., & Moore, S. (2007). #emph[Philosophy and design: From engineering to architecture]. Springer.], [Virtue Ethics. (2016). #emph[Stanford encyclopedia of philosophy.] #link("https://plato.stanford.edu/entries/ethics-virtue/")[https:\/\/plato.stanford.edu/entries/ethics-virtue/]], [World\_Health\_Organization. (2020). #emph[The top 10 causes of death]. #link("https://www.who.int/news-room/fact-sheets/detail/the-top-10-causes-of-death")[https:\/\/www.who.int/news-room/fact-sheets/detail/the-top-10-causes-of-death]])
#biohead()
#authorname[Dylan Cawthorne]
Dylan Cawthorne 是南丹麦大学（University of Southern Denmark）无人航空系统中心（Unmanned Aerial Systems Center）的副教授。他的目标是通过开发融入伦理考量的技术来促进人类繁荣。他的主要研究领域是运用价值敏感设计（value sensitive design）方法和伦理原则，为人道主义、公共卫生保健以及搜救行动开发并制作原型无人机。他跨越多个学科开展工作，利用艺术、手工艺和创造力来提升工程实践。他工作的一个常见主题是采用整体性、情境化的技术开发方式。他自视为一名行动主义工程师；业余时间，他在当地非营利组织 Repair Café Odense 教学并从事维修，同时在 Engineers Without Borders Denmark 担任志愿者，为非洲开发低成本布口罩和测绘无人机。

