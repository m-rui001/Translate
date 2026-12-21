#import "../template.typ": *
#import "../figures.typ": *

#h1[第 4 章　从计算支序学中能学到（与学不到）什么]
#set par(first-line-indent: 0pt)
#text(size: 11pt, fill: luma(70))[唐·林奇（Don Ringe）]
#set par(first-line-indent: (amount: 2em, all: true))

二十多年来，多个同行团队一直在从事印欧语系支序学的计算研究。我本人应负部分责任，因为我与坦迪·沃诺（Tandy Warnow）的合作使这类研究变得引人注目且颇具吸引力。至少对某些观察者而言，从计算支序学中能学到的东西是有限的，这一点并不总是很清楚。本章试图探讨这些局限。

#h2[4.1　外群分析]

我首先讨论传统支序学的一条著名原则——外群分析（outgroup analysis），在考察计算方法时应牢记它作为背景。图 4.1 给出了一个简单的例子。

#fig("4.1", [原始日耳曼语 \*tūna- 与原始凯尔特语 \*dūn… 的外群分析], fig-4-1())

原始日耳曼语 \*tūna-“围场”的反映形式总是 a-词干，反映前原始日耳曼语的 o-词干；但它们在北欧语中是中性，在西日耳曼语中是阳性，因此仅凭日耳曼语内部证据无法恢复原始形式的性。凯尔特语中对应词的反映形式总是中性，但古爱尔兰语词是 s-词干，而高卢语词是 o-词干——至少从地名中记录的拉丁化形式来看如此。暂且撇开最后这个问题（因为这只是在演示方法），我们必须说，原始凯尔特语形式的性可以凭内部证据恢复，但词干类别则不能。然而，如果把两个问题放在一起考虑，最简单的解决方案是该词最早可恢复的形式为 \*dūnom，即中性 o-词干，因为这一假说只需要两项变化：西日耳曼语中的性转变，以及古爱尔兰语中的词干类别转变。#footnote[注意，无论凯尔特语与日耳曼语词反映的是共同继承还是早期凯尔特语词借入原始日耳曼语，这一结论都成立。我强调这一点，因为它说明了重要的一点：分组与首先确定（词或语言的）发生学关系是两个不同的问题，不能用相同的方法解决。]

#h2[4.2　计算支序学]

在这个教科书的例证中，我们理所当然地接受了支序树的形状，把它作为研究另一类问题的基础。支序学则反其道而行之，利用语言数据的细节来找出真实的树。#footnote[关于计算支序学及计算支序学家所用术语的入门介绍，见 Nichols & Warnow 2008。] 不过，在很大程度上（尽管不是完全），计算支序学中的问题使用的是与外群分析相同的数学原理。最广泛采用的树优化标准——即从软件返回的树中选出最优者——是最大简约法（maximum parsimony）：最优树是解释所观察数据所需的个别变化数量最少的树。这基本上就是上例所采用的推理路线。替代标准可以（也确实）被采用。例如，最大相容性标准寻找的是在其上最大数量的特征（即词或特征项）“相容”的树，也就是能够在没有平行发展和没有回复突变的情况下适合该树的最大数量。原则上两种标准大不相同。最大相容性标准可能产生一棵最优树，其中即使有大量回复突变和平行发展也无妨——只要它们局限于比较词表中比如说 1% 的词；它们可以乱成一团，只要数量很少就行。最大简约法则得出总体混乱程度最小的树，而不管混乱如何分布。但在实践中，两种标准通常给出相似结果；如果数据集中平行发展和回复突变的量非常小，两种方法的结果会趋于一致。

然而，支序学不仅仅是外群分析的反向操作。一方面，由于问题规模庞大，自动化是必要的。随着被比较语言数量——用支序学术语说，即分类单元（taxa）数量——的增加，必须考虑的可能二叉树数量呈指数增长。若 n 为分类单元数，则可能的有根与无根二叉树数量由表 4.1 中的公式给出（Dobson［无日期］；Embleton 1986: 28–9 及其参考文献）。

#tab("4.1", [有根与无根二叉树的数量（n = 分类单元数）], {
  set text(size: 9.2pt)
  grid(
    columns: (auto, 1fr),
    column-gutter: 1.2em,
    row-gutter: 0.5em,
    align: (left + top, left + top),
    [不同有根二叉树的数量：], $ (2n - 3)(2n - 5) dots.c 5 dot.c 3 dot.c 1 $,
    [不同无根二叉树的数量：], $ (2n - 5) dots.c 5 dot.c 3 dot.c 1 $,
  )
})

如果所研究的问题大到值得研究，那么不仅一个人的寿命太短，无法手工完成计算（尽管这可能是真的），而且人的头脑也无法跟踪所有可能性。计算机当然可以。

#h2[4.3　特征证据的问题]

传统支序学还受到另一个问题的困扰，而计算机恰好非常适合解决它。考虑语言支序学中所用的特征类型。词汇特征（词汇）实际上最不可靠，因为平行的语义发展十分猖獗——例如表示“人”的词常常变为表示“男人”，继而表示“丈夫”——而关系密切语言之间无法检测的借用也是一个真实问题。此外，我们期待音系与形态特征能更好地反映语言谱系，因为它们与语法有关，而语法在母语习得的头几年就被掌握，并在后来抵制修改。但音系与形态特征既有长处也有其自身弱点。即使它们基于合并（而不仅仅是语音变化），音系特征通常也是“自然的”、容易重复出现的，使平行发展成为显著问题（Ringe, Warnow & Taylor 2002: 66–7; Ringe & Eska 2013: 257–9）；其长处在于合并不可逆，这意味着树边在时间中的方向可以确定。相比之下，屈折形态的变化在细节上几乎从不可重复（除了形态范畴或标记的丧失，这经常发生）；但往往难以弄清一个形态特征的哪一状态是最初的、哪些状态是创新的。

当然，有传统办法绕过这些问题。虽然任何单项音变独立重现的概率通常相当高，但整套音变——尤其是一个有序集合——独立重现的概率要低得多。界定日耳曼语子群的最具特色的音变便是一例。以下七项相互关联的音变发生在每一种文献记载充分的日耳曼语的史前史中（Ringe 2017: 113–27, 147–50）：

#exblock[
  a. 原始印欧语 \*p t k kʷ > 擦音 \*f θ x xʷ，除非紧前有阻塞音；\
  b. 原始印欧语 \*b d g gʷ > \*p t k kʷ，与（a）同时或在其后发生；\
  c. 原始印欧语送气浊音 \*bʰ dʰ gʰ gʷʰ > 擦音 \*β ð ɣ ɣʷ；\
  d. \*f θ s x xʷ > \*β ð z ɣ ɣʷ，若不在词首、不与清音相邻，且紧前的最后一个音节核不重读（“维尔纳定律”）；必定发生在（a）之后，因为（a）为它提供了条件；\
  e. \*β ð ɣ ɣʷ > \*b d g gʷ，在同部位鼻音之后；\*ð > \*d 也（至少）在 \*l 和 \*z 之后；必定发生在（c）和（d）之后（二者为它提供条件），也发生在（b）之后（它使（b）的输入消失）；此外，\*β ð > \*b d 在词首，这同样必定发生在（b）之后，原因相同；\
  f. 重音移至词的第一音节；这必定发生在（d）之后，因为它既为（d）创造又破坏了触发环境；\
  g. 非重读 \*e > \*i，除非紧后有 \*r；必定发生在（f）之后，因为（f）既为它提供条件又使它失去部分输入。
]

我们没有依据来计算每一项音变在给定时段内沿给定谱系发生的概率，但事实证明这无关紧要，因为贝叶斯概率方法会给出大体正确的总体结果。让我们估计每项音变的概率，进行相关计算，并尝试评价结果（见 Ringe & Eska 2013: 259–61）。

（a）或与其非常相似的变化也发生在亚美尼亚语中，因而发生在印欧语十个文献充分的子群中的两个；所以我们不妨赋予它 0.2（十分之二）的概率。（b）也发生在亚美尼亚语和吐火罗语中，因此赋予它 0.3 的概率。（c）也可能发生在原始意大利语中（Meiser 1986: 38），所以赋予它 0.2 的概率。（d）或一项非常相似的变化发生在十五世纪英语中（Jespersen 1909: 199–208）；考虑到它的复杂性，我们不妨赋予它 0.1 的概率。（e）司空见惯（比较现代西班牙语中浊阻塞音的音位变体），因此应赋予高概率，比如 0.5。（f）也发生在原始意大利语和原始凯尔特语中，所以赋予它 0.3 的概率。（g）是一种常见且可重复的合并，因此 0.5 的概率同样是合理的。利用这些粗略估计，我们可以算出这七项音变纯属偶然地在一条谱系中全部发生的概率为

#eqc[$ 0.2 times 0.3 times 0.2 times 0.1 times 0.5 times 0.3 times 0.5 = 0.00009, $]

即约 11111 分之一。

当然，我们对各项概率的估计可能不准确。但由于它们都在 0.1 与 1 之间，估计的累积概率至多不会小一个数量级以上；它很容易偏大，若如此，我们就是在构造一个 _a fortiori_（更不用说）的论证。然而，我们的计算还没完。我们可以确定这七项变化之间的若干相对年代：

#eqc[$ (a) arrow.r (d) arrow.r (f) arrow.r (g) $]
#eqc[$ (a) arrow.r (b) arrow.r (e) $]
#eqc[$ (c) arrow.r (e) $]
#eqc[$ (d) arrow.r (e) $]

只看其中第一个、也是最长的年代序列。所涉音变本可以任何顺序发生，然而它们确实按这一顺序发生了。四个事件可能的发生顺序数为 $4 times 3 times 2 times 1 = 24$。为了计入这些变化只以可能顺序之一发生这一事实，我们需要把上述结果除以 24，得到 0.00000375，约为 266667 分之一。既然有文献记载的人类语言只有约 7000 种，那么所有这些音变以可构拟的年代顺序发生在每一种日耳曼语的史前史中，只能意味着它们曾在其共同祖先中发生一次。这仅凭音变就压倒性地验证了日耳曼语子群。

因此，要验证日耳曼语支，我们并不需要计算方法。不幸的是，并非每个潜在的分支都能为我们提供如此清晰的音系证据；实际上，我们在日耳曼语上是走了运。使用基于屈折形态的特征需要更大的运气：我们需要找到一个共享的形态特征状态，由于其细节，极有可能是一项创新。日耳曼语再次是个例证。“弱”过去时表面上类似于：（1）高卢语的 t-过去时；（2）奥斯坎语的 -tt- 完成时；（3）立陶宛语以 -davo- 构成的未完成过去时。但这四种构形的细节差异如此之大，必定是独立产生的。由此可知，弱过去时必定是日耳曼语的创新，这同样验证了该分支。有些分支能提供这种质量的形态证据；不幸的是，许多其他分支不能。

不过，计算支序学可以通过把音系与形态特征结合起来，从中提取最大量的信息。我们用两组特征来寻找最优的无根树；由于在研究的这一初始阶段树是无根的，我们可能不确定形态特征的哪些状态是创新，这并不构成问题。然后，我们利用通常为数不多的具证明力的音系特征来给树定根，依据的是合并不逆这一事实。

因此，原则上，只要数据中有足够清晰的证据，计算支序学应当能够解决任何分组问题。不幸的是，这一条件常常得不到满足。更糟的是，许多数据集向研究者呈现相互冲突的证据。这至少有两个颇为不同的原因，它们在概念上不同，尽管在实践中彼此交融。

#h2[4.4　与支序树不相容的现象]

一方面，一个语系的分化可能根本不是树状的。那样，适当的算法会找到若干可能的树，但没有一棵按任何优化标准来看都很好，而且每棵都以不同方式糟糕。在导致 Ringe, Warnow & Taylor 2002 的研究路线早期，我们决定弄清这种情况具体是什么样子。为此，我们对一些现代西日耳曼语做了支序分析，以丹麦语和瑞典语为外群，使用旨在寻找最简约树的程序 PAUP\*（见上文）。我们其实预料分析会失败，因为显然大多数西日耳曼语彼此接触已有史以来那么久，交换材料、相互影响；事实上，肉眼检查数据就显示同源模式重叠如此之多，以致该数据集不可能存在完美系统发育（PP，即没有任何特征表现出平行发展或回复突变的树）。计算分析确实一败涂地（而且还不只是以我们预见的方式失败，因为我们没有足够注意斯堪的纳维亚语对英语的影响以及丹麦语对北弗里斯兰语的影响）。我们的结果见表 4.2。

#tab("4.2", [西日耳曼语可能的最佳简约得分], {
  set text(size: 9.2pt)
  grid(
    columns: (auto, 1fr),
    column-gutter: 1.2em,
    row-gutter: 0.45em,
    align: (left + top, left + top),
    [数据可能的最佳简约得分：], [262],
    [实际得分], [每棵树的得分（树结构）],
    [309], [(Eng (WFris NFris)) (Neth HG)],
    [313], [((WFris NFris) (Neth HG)) Eng],
    [315], [((Eng (WFris NFris)) Neth) HG],
    [319], [((NFris HG) (WFris Neth)) Eng],
    [329], [(NFris HG) (Eng (WFris Neth))],
    [335], [(((WFris HG) Neth) Eng) NFris],
  )
})

最佳可能简约得分就是各特征内部状态间转换的数量；如果存在完美系统发育，那本来就会是它的简约得分。我们所能找到的最好的树全都多出四十次以上的状态转换，反映了平行发展或回复突变。出于技术原因，我们无法保证算法找到了最优可用树，因此原则上不能排除为该数据集找到更接近完美系统发育之树的可能性，但在实践中这极不可能。可以看到，三棵最好的树看似合理：用部分时代错置的术语说，第一棵把盎格鲁—弗里斯兰语与法兰克语归为一组，第二棵把英语与大陆西日耳曼语归为一组，第三棵把因格沃内语与高地德语归为一组。但它们的简约得分全都平平，且有许多特征与每棵树不相容。更糟的是，接下来三棵树的得分只是稍差，却都不合理，因为这三棵都把弗里斯兰诸语言拆开了。这就是因语系分化并非树状而出现的彻底失败的样子。#footnote[关于语系分化方式的良好探讨，见 Ross 1997，Ross 1998 中有示例。]

另一种可能是数据中存在树状信号，但被语言之间无法检测的借用所掩盖。处理该问题也许不止一种方法，但最直接的是取若干最优树，看去掉多少条“接触边”才能使所有数据与树相容。由于每条接触边必须代表一次历史性的语言接触事件，在设立它们时必须与所涉语言地理的已知情况以及该语系分化事件的相对年代相容。据我所知，Nakhleh, Ringe & Warnow 2005 是唯一一次这样的尝试；感兴趣的读者应查阅该文作进一步讨论。

当然，这样的树网络在现实世界中可以以不止一种方式产生。一种是“干净的物种形成”，随后是重新接触和无法检测的语言借用（因为没有涉及关键音变）。另一种可能是该语系的分化实际上是网络状的，但方言网络中只有不相邻的成员留存下来；那样，横向边可以代表在方言网络分化过程中传播开来的创新，而它们的稀疏只是留存者原本不相邻这一事实的产物。一般而言，支序学无法区分这两种情形。

#h2[4.5　语言支序学中的年代深度]

至此我讨论的是严格意义上的支序学，即恢复正确反映一个语系分化的分支树。许多研究者声称，还可以恢复树中每一次分化在史前发生的近似时间。#footnote[关于语系分化方式的良好探讨，见 Ross 1997，Ross 1998 中有示例。]

#footnote[关于语系分化方式的良好探讨，见 Ross 1997，Ross 1998 中有示例。] 最近一项此类主张由拉塞尔·格雷及其合作者提出（首见于 Gray & Atkinson 2003）——并被安德鲁·加勒特在伯克利的团队所推翻（Chang et al. 2015）。讨论语言分化断代所涉问题的最容易方式，是讨论格雷的工作。

格雷声称，新的、更强大的贝叶斯支序方法产生了大大改进的树，而且——更重要的是——使研究者能够更精确地恢复语系史前史中特定“物种形成事件”的年代深度。他把方法应用于印欧语系（起初用于糟糕的数据，后来日渐用于经过严格核查的词表），得出的原始印欧语年代与科林·伦福儒的“走出安纳托利亚”情景（Renfrew 1987）相容，却与大多数印欧语言学家长期认为最可能的“草原假说”（Anthony 2007, Anthony & Ringe 2014）不相容。印欧语言学家和计算机科学家从一开始就倾向于轻视格雷的工作。一方面，贝叶斯支序学在数学上绝不优于已有方法，它只是时髦而已。另一方面，说格雷拿已有数据在预制软件中跑了一遍，并不为过。但如果工作确凿有力，没人会在意这一点。不幸的是，总有多种理由怀疑它不可能确凿有力，如下所述（另见 Pereltsvaig & Lewis 2015 更广泛的讨论）。

首先，格雷只使用词汇数据，而词汇数据对支序学来说最不可靠（Ringe, Warnow & Taylor 2002: 65 及其参考文献；Nakhleh et al. 2005）。

其次，不存在词汇“时钟”——即词汇项的替换并不以大致恒定的速率进行（Bergsland & Vogt 1962）。而且，关于词汇替换速率的其他简化假设没有一个能经得起经验检验。例如，生物支序学中有时遇到的“位点间速率”假设——即若某一特征在谱系 A 中的演化速度比在谱系 B 中快一半，那么可以指望其他特征也如此——在语言发展中显然不成立。格雷（以及其他从事语言支序学的人，如已故的伊西多尔·戴恩；见 Dyen, Kruskal & Black 1992）曾提出这无关紧要：如果让假定的变化速率在某均值附近随机变化，结果就会是现实的。但尚不清楚这是否足够宽松；当然，变化速率变异越宽，假想的原始语年代就越不确定。

第三，还有一些严重的证据问题，影响到试图向史前逆向推算的数学。史蒂夫·埃文斯及其合著者在 2006 年的文章中正式阐述了该问题，但也可以用非正式方式表述（Bob Berwick, 私人通信）。套用 Berwick 的话说，我们需要一种理论，能够从当前观察到的状态向时间深处反推，从而恢复导致该状态的动态过程。为了准确描述所发生的事，我们需要知道：（a）所起作用的力量性质；（b）这些力量的大小；（c）它们起作用的时间长度；（d）初始状态。在此我们试图推导（c），因此需要把其他所有变量都固定。我们语言学家相信对（a）了解得足够清楚；但（d）总是充满空缺——原始语的某些方面我们根本无法构拟，因为任何地方都没有足够证据留存下来——而经验观察表明，（b）的变异在已知不完全但显然很宽的界限内。至少还有一个进一步的问题是永远无法恢复的数据丢失，如下所述。如果某个具有特定意义的词 x 能可靠地构拟到原始语，而在某一女儿语言的最早记录中它已被 y 取代，我们知道在该女儿语言不可观察的史前史中至少发生了一次替换事件；我们不知道究竟发生了一次还是多次。因此，即使词汇替换速率更接近恒定，我们也不能有把握地用它向史前外推。

第四，关于树中特定语言的谱系关系的错误假设，可能在计算年代深度时导致无法预见的问题。Chang et al. 2015 精彩地展示了这一点。他们注意到，虽然拉丁语和各种罗曼语都在格雷项目的数据库中，算法却未被告知拉丁语是罗曼诸语言的祖先——梵语与现代印度语以及少数其他不那么重要的情况也同样如此。于是程序返回的树中，拉丁语是罗曼语群的姐妹，梵语是现代印度语的姐妹，等等。结果是从词表计算出的年代深度被拉长。Chang 等人引入了约束，迫使程序把拉丁语视为罗曼语的祖先等等——年代深度便急剧缩短，得出的原始印欧语年代与 Anthony 等人的草原假说相容，而与伦福儒的“走出安纳托利亚”假说不相容。格雷辩称古典拉丁语并非罗曼语的精确祖先，但 Chang 等人（正确地）回应说，如果你所用的只是基本词表，那么正确的问题就是拉丁语词表是否是罗曼语词表的祖先（就我们所能判断而言），答案显然是肯定的（见 Chang et al. 2015: 205–8 的详细讨论）。当然，这一切都说明：如果你想从事语言支序学，团队中既需要一位世界级语言学家，也需要一位称职的计算机科学家；但它还说明了另一点：贝叶斯支序学的结果并不稳健；你只需微调一个细节，就会得到截然不同的结果。

最后，贝叶斯分析还有一个进一步的问题，由鲍勃·伯威克在一篇毁灭性的论文中指出（Berwick 2015，遗憾的是至今未刊）。伯威克注意到，格雷最优树中的“较高”节点自举值（bootstrap values）很低，往往不超过 20–30%。当然，所有替代树的自举值更低，因此所呈现的树可以称为“最或然”共识树；但 30% 的概率就是不够或然——对真正的计算支序学家来说，如此低的自举值是不可接受的。伯威克在格雷的数据上运行适当软件数千次，把所有返回的树叠加起来，以直观呈现该问题；树的顶部一团模糊，毫无分辨率——即使运行一百万次迭代仍然如此。但如果你不能确定得到了正确的树，估计分化时间就不可行。遗憾的是，这同样适用于加勒特的结果，因为加勒特的团队是在重复格雷的实验。

事实上，伦福儒与我们多数人的共同体之间的争论已在草原假说一方得到解决，但解决者既不是考古学家，也不是语言学家：关键证据是古 DNA 证据。Haak et al. 2015 证明，公元前第三千年中期有一支来自草原的大规模人口侵入欧洲——与草原假说所假定的差不多完全一致——而且草原 DNA 的分布与已知说印欧语言的后来人群吻合得很好（尤见 Mallory 1989）。这些发现与伦福儒的情景不可调和地不一致：按伦福儒的情景，印欧诸语言应先从安纳托利亚传播到地中海地区，再从那里传到北欧。这说明了本章最重要的论点：必须利用所有学科的信息，因为任何单一来源的信息都不足以定论。

#h2[4.6　结论]

本章的一般结论既不惊人也不广泛。我们应当利用计算支序学的价值，但需要意识到其价值是有限的。关于向未观察到的过去外推的一般规则仍然适用：当不同证据路线汇聚到同一结果时，结论相对可靠。计算支序学只提供一条证据路线；因此，必须把它与传统方法、考古学、古 DNA 证据以及其他一切可能相关的东西结合使用。

#refhead()
#set text(size: 9.4pt)
#set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
#ref-entry[Anthony, David W. 2007. _The Horse, the Wheel, and Language_. Princeton, NJ: Princeton University Press.]
#ref-entry[Anthony, David W. & Don Ringe. 2014. The Indo-European homeland from linguistic and archaeological perspectives. _Annual Review of Linguistics_ 1. 199–219.]
#ref-entry[Bergsland, Knut & Hans Vogt. 1962. On the validity of glottochronology. _Current Anthropology_ 3. 115–53.]
#ref-entry[Berwick, Robert. 2015. Darwin’s dream. Paper read at the Workshop on Language Variation and Change and Cultural Evolution, University of York, 12 February 2015.]
#ref-entry[Chang, Will, Chundra Cathcart, David Hall & Andrew Garrett. 2015. Ancestry-constrained phylogenetic analysis supports the Indo-European steppe hypothesis. _Language_ 91. 194–244.]
#ref-entry[Dobson, Annette J. No date [1970s]. Unrooted trees for numerical taxonomy.]
#ref-entry[Dyen, Isidore, Joseph B. Kruskal & Paul Black. 1992. _An Indoeuropean Classification: A Lexicostatistical Experiment_. Philadelphia, PA: American Philosophical Society.]
#ref-entry[Embleton, Sheila M. 1986. _Statistics in Historical Linguistics_. Bochum: Brockmeyer.]
#ref-entry[Evans, Steven N., Don Ringe & Tandy Warnow. 2006. Inference of divergence times as a statistical inverse problem. In Peter Forster & Colin Renfrew (eds.), _Phylogenetic Methods and the Prehistory of Languages_, 119–29. Cambridge: McDonald Institute for Archaeological Research.]
#ref-entry[Gray, Russell D. & Quentin D. Atkinson. 2003. Language-tree divergence times support the Anatolian theory of Indo-European origin. _Nature_ 426. 435–9.]
#ref-entry[Haak, Wolfgang, et al. 2015. Massive migration from the steppe was a source for Indo-European languages in Europe. _Nature_ 522. 207–11.]
#ref-entry[Jespersen, Otto. 1909. _A Modern English Grammar on Historical Principles_. Vol. 1. Copenhagen: Munksgaard.]
#ref-entry[Mallory, James P. 1989. _In Search of the Indo-Europeans_. London: Thames and Hudson.]
#ref-entry[Meiser, Gerhard. 1986. _Lautgeschichte der umbrischen Sprache_. Innsbruck: Institut für Sprachwissenschaft der Universität Innsbruck.]
#ref-entry[Nakhleh, Luay, Don Ringe & Tandy Warnow. 2005. Perfect phylogenetic networks: A new methodology for reconstructing the evolutionary history of natural languages. _Language_ 81. 382–420.]
#ref-entry[Nichols, Johanna & Tandy Warnow. 2008. Tutorial on computational linguistic phylogeny. _Language and Linguistics Compass_ 2. 760–820.]
#ref-entry[Pereltsvaig, Asya & Martin W. Lewis. 2015. _The Indo-European Controversy_. Cambridge: Cambridge University Press.]
#ref-entry[Renfrew, Colin. 1987. _Archaeology and Language: The Puzzle of Indo-European Origins_. Cambridge: Cambridge University Press.]
#ref-entry[Ringe, Don. 2017. _From Proto-Indo-European to Proto-Germanic_. Oxford: Oxford University Press.]
#ref-entry[Ringe, Don & Joseph F. Eska. 2013. _Historical Linguistics: Toward a Twenty-First Century Reintegration_. Cambridge: Cambridge University Press.]
#ref-entry[Ringe, Don, Tandy Warnow & Ann Taylor. 2002. Indo-European and computational cladistics. _Transactions of the Philological Society_ 100. 59–129.]
#ref-entry[Ross, Malcolm. 1997. Social networks and kinds of speech-community event. In Roger Blench & Matthew Spriggs (eds.), _Archaeology and Language_. Vol. 1. _Theoretical and Methodological Orientations_, 209–61. London: Routledge.]
#ref-entry[Ross, Malcolm. 1998. Sequencing and dating linguistic events in Oceania: The linguistics/archaeology interface. In Roger Blench & Matthew Spriggs (eds.), _Archaeology and Language_. Vol. 2. _Correlating Archaeological and Linguistic Hypotheses_, 141–73. London: Routledge.]
