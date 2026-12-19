#import "../template.typ": *
#import "../cetz_dags.typ": *
#pagebreak(weak: true)
#heading(level: 1, numbering: none, outlined: true, bookmarked: true)[引言：走向不那么随意的因果推断]
#block(below: 1.0em)[#text(font: "Times New Roman", size: 10pt, fill: luma(110))[Introduction: Towards less casual causal inferences]]

用《因果推断》作为书名，难免显得有些狂妄。因果推断是一项复杂的科学任务，它依赖于对来自多个来源的证据进行三角互证，并应用多种方法学路径。没有任何一本书能够全面描述科学领域中所有用于因果推断的方法。任何《因果推断》一书的作者都必须选择自己想要强调的因果推断方法学的哪些方面。

本导论的书名反映了我们自己的选择：一本帮助科学家——尤其是健康科学和社会科学家——生成并分析数据的书，以便做出既明确因果问题、又明确数据分析背后假设的因果推断。遗憾的是，科学文献中充斥着这样的研究：因果问题未被明确陈述，研究者那些无法验证的假设也未被声明。这种对因果推断的随意态度造成了大量混淆。例如，我们常常发现一些研究，其效应估计值难以解释，因为在研究者的假设之下（假设这些假设被声明了），其数据分析方法无法恰当地回答因果问题（假设这个问题被明确陈述了）。

在本书中，我们强调必须认真对待因果问题，将其清晰地表述出来，并厘清数据与假设在因果推断中各自的作用。一旦这些基础得以确立，因果推断就必然不再随意，这有助于防止混淆。本书描述了当收集到总体中每个个体的数据时，在特定的一组假设下估计感兴趣的因果效应的各种数据分析方法。本书的一个核心信息是：因果推断不能被简化为一堆数据分析的“菜谱”。

这不是一本哲学书。我们对“因果性”和“原因”这类形而上学概念基本持不可知态度。相反，我们关注的是人群中因果效应的识别与估计，即在不同干预下衡量结局分布变化的数值量。例如，我们讨论如何估计严重心力衰竭患者接受心脏移植与不接受心脏移植时的死亡风险。我们希望通过可操作的因果推断，帮助决策者做出更好的决策。

本书分为难度递增的三个部分：第一部分讲不依赖模型的因果推断（即因果效应的非参数识别），第二部分讲借助模型的因果推断（即用参数模型估计因果效应），第三部分讲基于复杂纵向数据的因果推断（即时变处理因果效应的估计）。全书穿插了“要点”与“技术要点”，用以详细阐述正文中提及的某些主题。“要点”面向所有读者，而“技术要点”则面向受过中级统计学训练的读者。本书对目前散见于多个学科期刊中的因果推断概念与方法进行了连贯统一的呈现。我们期望所有从事因果推断的专业人士都会对本书感兴趣，包括流行病学家、统计学家、心理学家、经济学家、社会学家、政治学家、计算机科学家……

本书源于我们的教学与科研活动。几代好学善问的哈佛学生帮助我们打磨了本书的内容。数十年来在健康应用领域量化因果效应的方法学工作，帮助我们认清了实践中真正重要的东西，并在研究中区分本质与枝节。因此，本书应被视为我们教学与科研经验的一次（希望是有益的）综合，而非对所有既往工作的系统综述。书中包含数百条引文——其中约三分之一是我们自己的工作——但我们当然未能引用因果推断方法学领域每一项重要贡献。此外，由于该领域庞大且不断扩展，任何教科书都无法完全跟上最新进展。我们在此预先向那些可能未在本书中被引用的同行致歉，并欢迎他们与我们联系。（在本书出版前于网上发布的约二十年间，许多同行确实这样做了，本书也因此得以改进。）对某一方法学发展历史感兴趣的读者，建议阅读书中各处引用的学术论文。

我们感谢许多使本书得以问世的人。Stephen Cole、Issa Dahabreh、Sander Greenland、Jay Kaufman、Eleanor Murray、Thomas Richardson、Sonja Swanson、Tyler VanderWeele 和 Jan Vandenbroucke 提供了详细的意见。Goodarz Danaei、Kosuke Kawai、Martin Lajous 和 Kathleen Wirth 帮助创建了 NHEFS 数据集。第二部分中的示例代码由 Roger Logan 用 SAS 编写，Eleanor Murray 和 Roger Logan 用 Stata 编写，Joy Shi 和 Sean McGrath 用 R 编写，James Fiedler 用 Python 编写。Roger Logan 还一直是我们的 LaTeX 高手。Randall Chaput 帮助制作了第 1 章和第 2 章的插图。Josh McKible 设计了本书封面。我们耐心的出版人 Rob Calver 鼓励我们撰写本书，并支持我们将其在网上免费公开的决定。

此外，多位同行通过发现错别字和指出表述不清之处，帮助我们改进了本书。我们特别感谢 Kafui Adjaye-Gbewonyo、Alvaro Alonso、Katherine Almendinger、Ingelise Andersen、Juan José Beunza、Karen Biala、Joanne Brady、Alex Breskin、Shan Cai、Yu-Han Chiu、Alexis Dinno、John Ferguson、James Fiedler、Birgitte Frederiksen、Tadayoshi Fushiki、Leticia Grize、Dominik Hangartner、Niels Hagenbuch、Michael Hudgens、John Jackson、Marshall Joffe、Luke Keele、Laura Khan、Dae Hyun Kim、Lauren Kunz、Martín Lajous、Angeliki Lambrou、Wen Wei Loh、Haidong Lu、Mohammad Ali Mansournia、Giovanni Marchetti、Lauren McCarl、Shira Mitchell、Louis Mittel、Hannah Oh、Ibironke Olofin、Robert Paige、Jeremy Pertman、Melinda Power、Bruce Psaty、Brian Sauer、Tomohiro Shinozaki、Ian Shrier、Yan Song、Øystein Sørensen、Etsuji Suzuki、Denis Talbot、Mohammad Tavakkoli、Sarah Taubman、Evan Thacker、Kun-Hsing Yu、Vera Zietemann、Helmut Wasserbacher、Jessica Young 和 Dorith Zimmermann。
