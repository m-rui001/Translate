#import "/template.typ": note

= 前言

本书的故事始于 2016 年 11 月的一个夜晚。那天的研究格外没有成果，Will 和 Marc 于是决定尝试一种不同的强化学习方法。这个想法受到早期“压缩与控制”算法（Veness 等，2015）的启发，也借鉴了近期利用分类算法进行回归所取得的成功（van den Oord 等，2016），但它仍然陌生、令人困惑，却又令人振奋。我们在位于 King’s Cross 的 DeepMind 办公室里，借助众多白板中的一块开展工作；期间经历了许多次失败的尝试，也做了不少重复造轮子的事。但最终，C51——一种分布强化学习算法——诞生了。对分布 Bellman 算子的分析与算法开发同步推进。到 2017 年 ICML 的截稿日期时，我们已经证明了该算子在 Wasserstein 距离下的压缩性，C51 在 Atari 2600 电子游戏上的表现也达到了当时的最先进水平。随后，我们很快又发表了第二篇论文，试图解释压缩性结论与 C51 实际算法之间相当大的差距。Mark 在夏季实习期间加入后，这三项工作终于汇成一体；此时，我们也首次得到了有关分布强化学习算法的真正理论结果。此后，QR-DQN、隐式分位数网络（IQN）和期望差分学习算法相继问世。与此同时，我们也开始研究一个理论问题：分布强化学习为何能在大规模场景中带来更好的表现？最初的结果却表明，它本不应如此，这只会让谜团更深；直到今天，我们仍在努力解开它。

合著本书的一大乐事，是终于有时间更完整地梳理分布强化学习的学术渊源。Bellman（1957b）曾在论述中顺带指出，期望回报之外的其他量也值得关注；Howard 和 Matheson（1972）则明确讨论了这个问题。早期研究聚焦于回报分布的某个单一特征，往往是一个需要优化的准则，例如回报的方差（Sobel，1982）。同样，风险敏感强化学习的许多研究也着眼于优化某种特定的风险度量，例如带方差惩罚的期望（Mannor 和 Tsitsiklis，2011），或条件风险价值（Chow 和 Ghavamzadeh，2014）。我们对这片广阔研究领域的贡献，或许在于以更统一的方式看待这些准则与特征：将回报分布本身作为关注的核心对象，并从中推导出其他一切。我们已经看到，这种统一的处理方式有助于回答相关问题（Chandak 等，2021）。当然，若非概率度量研究中的一些较新进展（Székely，2002；Rachev 等，2013）、用于研究递归分布关系的更完善工具（Rösler，1992；Rachev 和 Rüschendorf，1995），以及随机逼近理论中的关键结果，我们也无法走到今天这一步。

我们希望，通过对分布强化学习作更全面的阐述，能够为序贯决策和强化学习领域的进一步发展铺平道路。最直接的影响应该会体现在深度强化学习上：自第一篇 ICML 论文发表以来，分布预测已被用于提升多种真实及模拟问题上的表现。我们尤其期待看到，风险敏感强化学习能否提高强化学习应用于机器人领域时的可靠性与有效性（Vecerik 等，2019；Bodnar 等，2020；Cabi 等，2020）。计算神经科学研究已经证明，采用分布视角大有裨益，甚至有助于解释生物学现象（Dabney 等，2020b）。长远而言，我们希望这项工作能帮助我们更深入地理解智能体与环境交互究竟意味着什么。

编写本书内容时，我们非常幸运，得到几位杰出的导师、合作者和学生相助；他们愿意陪我们迈出这段旅程的第一步。Rémi Munos 对这个初始项目的塑造起到了关键作用，也帮助我们向 DeepMind 和科学界阐明了它的价值。Yee Whye Teh 提供了不可或缺的建议、统计学文献线索和住宿安排，后来还促成了我们三人的相识。Pablo Samuel Castro 和 Georg Ostrovski 参与构建与提炼工作，扫清技术障碍，并始终担当理性而审慎的声音。Clare Lyle、Philip Amortila、Robert Dadashi、Saurabh Kumar、Nicolas Le Roux、John Martin 和 Rosie Zhao 帮助我们回答了一系列新问题；此前，我们甚至还缺乏描述这些问题的正式语言。最终，这些问题带来的新问题反而多于答案——科学研究向来如此。Yunhao Tang 和 Harley Wiltzer 慨然接受了成为本书首批读者的邀请；他们对全书符号、思想和手稿各个方面提出的反馈，弥足珍贵。

我们非常感谢 Adam White 和匿名评审人提供的宝贵意见——无论是叙述方面还是技术方面——这些意见使我们得以对初稿进行大幅改进。感谢 Rich
Sutton、Andy Barto、Csaba Szepesvári、Kevin Murphy、Aaron Courville、Doina
Precup、Prakash Panangaden、David Silver、Joelle Pineau 和 Dale Schuurmans，与我们讨论撰写图书的经验，并以亲身示范鼓舞我们承担这项规模远超以往任何工作的挑战。我们也感谢 Google、DeepMind、Mila 及其他机构的许多同事提供的技术与理念方面的意见：Bernardo Avila Pires、Jason Baldridge、Pierre-Luc Bacon、Yoshua Bengio、Michael Bowling、Sal Candido、Peter Dayan、Thomas Degris、Audrunas Gruslys、Hado van Hasselt、Shie Mannor、Volodymyr Mnih、Derek Nowrouzezahrai、Adam Oberman、Bilal Piot、Tom Schaul、Danny Tarlow 和 Olivier Pietquin。此外，我们还要感谢许多审阅本书部分内容、帮助弥补我们知识缺漏的人：Yinlam Chow、Erick Delage、Pierluca D’Oro、Doug Eck、Amir-massoud Farahmand、Jesse
Farebrother、Chris Finlay、Tadashi Kozuno、Hugo Larochelle、Elliot Ludvig、Andrea Michi、Blake Richards、Daniel Slater 和 Simone Totaro。我们还要感谢 Vektor Dewanto、Tyler Kastner、Karolis Ramanauskas、Rylan Schaeffer、Eugene Tarassov 和 Jun Tian 对在线稿提出的意见，并感谢麦吉尔大学 COMP-579 课程的学生参与测试，帮助我们完善材料的呈现方式。我们有幸在 DeepMind 和 Google Brain 开展这项研究；两家机构不仅在精神和物质上给予支持，也激励我们迎接更大的挑战。最后，感谢 Francis Bach、Elizabeth Swayze、Matt Valades 以及 MIT Press 团队支持这项工作，使其得以实现。

Marc 还要感谢 Judy Loewen、Frédéric Lavoie、Jacqueline Smith、Madeleine Fugère、Samantha Work、Damon MacLeod 和 Andreas Fidjeland，在他的科研道路上给予支持；并感谢 Lauren Busheikin 成为一位无比支持他的伴侣。此外，还要感谢 CIFAR 和 Mila 学术社群，为本书写作的起步提供了丰沃的学术土壤。

Will 还要感谢 Zeb Kurth-Nelson 和 Matt Botvinick，在我们探索神经科学中的分布强化学习时给予耐心指导，并坚持严谨的科学态度；感谢 Koray Kavukcuoglu 和 Demis Hassabis 对这一项目的热情与鼓励；感谢 Rémi Munos 支持我们探索随机而有风险的研究构想；也感谢 Blair Lyonev 成为一位支持他的伴侣，在撰写本书面临挑战时给予鼓励与建议。

Mark 感谢 Maciej Dunajski、Andrew Thomason、Adrian
Weller、Krzysztof Choromanski、Rich Turner 和 John Aston 的指导与培养，也感谢他的家人和 Kristin Goffe 一直以来给予的支持。
