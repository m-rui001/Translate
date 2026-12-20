#import "../template.typ": *
#import "../figures.typ": *

#chapter("2.7", [自然选择 III：选择在全基因组范围的程度], en: "Natural Selection III. Genome-wide extent of selection")
#lead[我们已经触及自然选择的主要类型，我也已经暗示一个关键问题：每一种在实践中究竟有多重要？这里我们处理这个关键问题。]

首先提供一些历史背景会有帮助#footnote[关于群体遗传学简史，见 Charlesworth B, Charlesworth D. Population genetics from 1966 to 2016. *Heredity*. 2017;118(1):2-9。]。

到 1960 年代，群体遗传学大部分基本理论已经发展，但测量遗传变异的分子技术极其有限。因此群体遗传学很大程度上是一个理论领域#footnote[1963 年 Dick Lewontin 哀叹缺乏数据时群体遗传学的处境：“1963 年的理论群体遗传学家的命运在许多方面是最不幸的。因为他受雇，而且过去三十年一直受雇，用越来越细的珠宝匠红粉打磨数学生物学的这三座巨大纪念碑……到 1932 年底，Haldane、Fisher 和 Wright 已经说过关于群体遗传变化理论的一切真正根本重要的东西；主要是由于人类无限制造出越来越少东西的能力，我们其余的人才没有失业。”]。对于突变、重组、迁徙和漂变；负选择、正选择和平衡选择的相对重要性知之甚少。

#fig("2.114", image("../figures/fig2.114.png", width: 66%), [人类中的酶多态性（1966）。如图所示的凝胶电泳首次使调查遗传变异成为可能。竖直泳道显示磷酸葡萄糖变位酶两个等位基因的条带模式：泳道 1、2 为纯合子；杂合子是两个模式的混合：2-1。左侧为实验数据，右侧为条带模式示意。等位基因在人类群体中报告频率分别为 0.75 和 0.25。], source: "Harry Harris（1966）图 68，经许可使用")

凝胶电泳的发明开始改变这一点，该技术使在凝胶上测量蛋白质变异成为可能#footnote[电泳简史：Charlesworth B, Charlesworth D, Coyne JA, Langley CH. Hubby and Lewontin on protein variation in natural populations: when molecular genetics came to the rescue of population genetics. *Genetics*. 2016;203(4):1497-503。]。第一批例子来自 1966 年的人类和果蝇#footnote[Harris H. *Proceedings of the Royal Society B*. 1966;164(995):298-310；Hubby JL, Lewontin RC. *Genetics*. 1966;54(2):577；Lewontin RC, Hubby JL. *Genetics*. 1966;54(2):595。]。这些最早研究之后是一阵广泛生物的凝胶电泳研究——多到被戏称为“找到并磨碎”（find 'em and grind 'em）方法#footnote[Charlesworth 等（2016）。]。

在凝胶电泳时代之前，人们预期大多数蛋白质变异会受强选择。因此默认状态将是一个野生型等位基因和可能一些稀有有害变异；同时偶尔有快速清除，也许某些基因有平衡选择#footnote[由 Dobzhansky 对 *Drosophila pseudoobscura* 平衡倒位多态性观察所激励的一种观点强调平衡选择的重要性。]。

鉴于这些预期，发现蛋白质变异在大多数物种中广泛存在令人惊讶。例如 1966 年 Lewontin 和 Hubby 估计果蝇 *Drosophila pseudoobscura* 群体内约 1/4 到 1/3 的基因是多态的#footnote[Lewontin 和 Hubby（1966）。]。一个可能是这可能表明大量平衡选择，但这个结论有争议。

一个互补洞见来自物种间蛋白质差异的新数据。到 1960 年代中期越来越清楚，蛋白质倾向在进化时间中稳定积累氨基酸替换。Zuckerkandl 和 Pauling 在 1965 年称之为*分子钟*#footnote[Zuckerkandl E, Pauling L. Molecules as documents of evolutionary history. *Journal of Theoretical Biology*. 1965;8(2):357-66；Kumar S. Molecular clocks: four decades of evolution. *Nature Reviews Genetics*. 2005;6(8):654-62。]。Richard Dickerson 1971 年发表了一个生动说明#footnote[Dickerson RE. The structure of cytochrome c and the rates of molecular evolution. *Journal of Molecular Evolution*. 1971;1:26-45。]：

#fig("2.115", image("../figures/fig2.115.png", width: 72%), [分子钟的最早证明之一（1971）。x 轴显示根据化石记录估计的物种对分化时间；y 轴显示三种蛋白质中氨基酸差异比例。分析重要在于显示蛋白质差异随进化时间大致线性积累，但不同蛋白质速率不同。], source: "Graham Coop《Population and Quantitative Genetics》图 5.3，CC BY 3.0；基于 Dickerson（1971）")

当然这些蛋白质变化可能全是适应性的，但即使在 1960 年代也有理由怀疑。上面显示的细胞色素 C 基因广泛存在于真核生物中，在线粒体电子传递系统中发挥保守作用。King 和 Jukes（1968）指出比较不同物种细胞色素 C 蛋白的实验检测不到功能差异。他们假设观察到的替换主要位于无功能影响的位置，并通过中性漂变固定#footnote[King JL, Jukes TH. Non-Darwinian Evolution: Most evolutionary change in proteins may be due to neutral mutations and genetic drift. *Science*. 1969;164(3881):788-98。]。他们的提议与蛋白质进化的适应模型形成鲜明对比，后者可能预期大多数替换有功能。

#sec([分子进化的中性理论])

这些观察共同刺激了 1970 年代末人们思考作用于遗传变异的主要力量——尤其是遗传漂变作用——的范式转变。这些新思想特别由日本科学家木村资生阐述，他称之为*分子进化的中性理论*（Neutral Theory of Molecular Evolution）#footnote[1968 年两篇关键论文帮助概述这一点：Kimura M. *Nature*. 1968;217(5129):624-6；King 和 Jukes（1969）。长期来看木村因持续工作最有影响，包括 1983 年著作。]。简言之，他提出大多数新突变要么近似中性，要么有害；有利突变非常稀有，只贡献多态性和物种间差异的极小部分。

正如木村（1983）所述#footnote[引语来自木村（1983）导论：Kimura M. *The Neutral Theory of Molecular Evolution*. Cambridge University Press；1983。]：“中性理论断言，分子水平上绝大多数进化变化……不是由达尔文选择引起，而是由选择中性或近中性突变体的随机漂变引起……（多态性）主要由于突变足够接近中性……以至于其行为和命运主要由突变和随机漂变决定……”

关于选择他澄清：“该理论并不……假设选择不起作用；然而，它确实否认任何可观比例的分子变化由正选择引起，或分子多态性由平衡选择力决定……负选择施加的选择约束是中性解释的重要组成部分……”

很难夸大这个模型对我们思考遗传变异的影响。中性理论提供了思考建模的智力框架，以及数据分析的零假设。大多数新突变中性，而在非中性者中大多数受选择反对，这已不再有争议。正如我们将在本书第 3 部分讨论的，这些性质使我们能把遗传变异作为研究群体结构和历史的工具，而在很大程度上忽略选择作用。

话虽如此，值得注意早期中性理论概念低估了一些过程在塑造变异模式中的重要性#footnote[一篇近期综述强烈批评中性理论，部分因为低估连锁选择作用：Kern AD, Hahn MW. The neutral theory in light of natural selection. *Molecular Biology and Evolution*. 2018;35(6):1366-71；不过只要连锁选择信号由于背景选择，它实际上可视为中性理论的自然延伸：Jensen JD, et al. *Evolution*. 2019;73(1):111-4。]。一个重要早期补充来自太田朋子强调近中性突变的重要性。从 1973 年开始，太田论证许多突变的选择系数可能接近但不恰好为 0。这些可有重要后果：例如回忆当 $|4 N s|$ 小于约 1 时选择无效，我们看到弱有害变异在 $N$ 小的物种中固定率高于 $N$ 大的物种，这可影响不同谱系替换率（第 2.5 章）#footnote[近中性突变：Ohta T. *Nature*. 1973;246(5428):96-8；以及后续综述。]。另一个被低估领域是连锁选择的作用（本章将涵盖），第三是多基因稳定选择和适应的作用。

原始理论也早于现代对基因组结构的理解，以及基因调控在表型变异和进化中的核心重要性。

#fig("2.116", image("../figures/fig2.116.png", width: 50%), [树上伪装的蝉。虽然中性理论为建模分子进化提供强大框架，它不否认达尔文适应的核心重要性——本例驱动蝉适应到在自然栖息地几乎完美伪装。], source: "Henk Monster，CC BY 3.0")

尽管中性理论作为零假设很重要，过去 50 年大量努力致力于理解其局限。大量工作既旨在测量正选择总体速率，也旨在阐明适应背后的具体遗传变化#footnote[Sackton TB. Studying natural selection in the era of ubiquitous genomes. *Trends in Genetics*. 2020;36(10):792-803。]。即使只有一小部分多态性和替换受正选择，最有趣的生物学就在那些例外中：对许多进化生物学家，对达尔文适应力量的敬畏正是最初让我们对生物学兴奋的原因！

#sec([替换率与分子钟])

如上所示，蛋白质（和 DNA 序列）倾向随时间大致线性积累变化，尽管蛋白质间速率不同。如果大多数替换是适应性的，这个观察会令人困惑：为什么适应会在数亿年间以大致恒定速率发生，而生物体本身、生态系统和有效群体大小等参数随时间巨大变化？中性理论为此提供简单模型。

首先，我们需要推导纯中性序列的替换率。假设我们在两个分化了 $T$ 代的物种中测序基因组一个中性区域。我们预期两个物种间看到多少差异？

突变以每碱基对每代 $mu$ 的速率产生。先看物种 1 中的固定事件。假设物种 1 群体大小为 $2N$；那么物种 1 整个群体每个位点每代产生 $2N mu$ 个新突变。回忆第 2.1 章新突变最终以等于其起始频率的概率固定：即 $1\/(2N)$。因此突变固定率为

$ "固定率" = ["新突变总速率"] times ["突变固定概率"] = (2N mu) times 1/(2N) = mu. quad (2.93, 2.94, 2.95) $

群体大小 $N$ 在此约掉，导致关键结果：中性突变每代每位点以速率 $mu$ 固定，与群体大小无关。

类似地，如果我们比较分化了 $T$ 代的两个物种，那么在中性位点期望差异频率为 $2mu T$#footnote[严格说这里 $T$ 是两个物种谱系的平均合并时间，而不是物种分歧时间。]。因子 2 反映固定事件在两个谱系中各发生 $T$ 代#footnote[注意数据分析中物种间序列差异数实际上是替换数的下界，因为可能有“多次命中”，即多次替换的位点；有许多统计方法处理。]。

现在具体关注非同义变化#footnote[回忆非同义（=错义）替换改变位置编码的氨基酸，同义替换不改变。例如 CCC→GCC 把脯氨酸变成丙氨酸（非同义）；但 CCC→CCG 维持脯氨酸（同义）。]。想一下如果一个基因包含一些突变中性的位点和另一些突变有害的位点会发生什么：例如酶功能结合口袋中的突变可能严重破坏功能，而未结构化区域中相似电荷氨基酸之间变化可能中性。假设所有变化中有比例 $lambda$ 中性，$1 - lambda$ 足够有害以至于基本没有固定机会#footnote[当 $s << -1\/N$ 时变异足够有害基本无固定机会。]。我们发现突变固定率为

$ "固定率" = lambda mu quad (2.96) $

每代，物种间每位点期望替换数为

$ 2 lambda mu T. quad (2.97) $

如果我们把 $mu$ 从每代速率转换为每年速率，并假设这在整个系统发育和基因间大致恒定，那么这预测替换随时间线性积累，速率与中性位点比例成正比。这产生分子钟，斜率与 $lambda$ 成正比#footnote[人们早已观察到分子钟并非精确像钟。分子钟模型最强版本会表明替换以恒定速率均匀发生（技术上为固定速率泊松过程）。实践中替换在系统发育中比理想钟模型预期更聚集，称为过离散分子钟。早期工作认为过离散钟是反对中性模型、支持适应进化爆发的证据（Gillespie 1989）；但后来工作认为大部分可由基因和谱系特异突变率变化以及近中性突变替换解释。近期工作见 Bedford T, et al. Overdispersion of the molecular clock varies between yeast, Drosophila and mammals. *Genetics*. 2008;179(2):977-84；Bedford T, Hartl DL. *Molecular Biology and Evolution*. 2008;25(8):1631-8。]。

#subsec([用 $d_n\/d_s$ 估计氨基酸约束])

如果想用式 2.97 估计 $lambda$，我们需要知道分歧时间 $T$ 和基因特异突变率 $mu$。不幸的是我们并不总有这些的好估计。

但我们可以通过简单比较同一基因内同义和非同义位点替换率获得 $lambda$ 更好估计量。这由称为 $d_n\/d_s$（也称 $K_a\/K_s$#footnote[传统记号 $d N\/d S$ 引入多重记号冲突：$d$ 是距离不是导数；$N$ 和 $S$ 指非同义和同义位点，不是群体大小或选择。因此这里用小写下标 $n$ 和 $s$。]）的度量捕捉。这里 $d_n$ 是每位点非同义替换期望数，$d_s$ 是同义替换对应数。那么 $d_n\/d_s$ 给出两个速率之比#footnote[注意 $d_n$ 和 $d_s$ 根据可能改变或不改变编码蛋白的突变数，对非同义和同义位点有效数做了调整。因此无选择时 $d_n\/d_s$ 应为 1。]。

为解释 $d_n\/d_s$，先简化假设所有同义突变中性#footnote[你可能合理担心同义位点非中性效应，包括密码子偏置或与同义位点重叠的外显子剪接增强子；但总体这些一般比氨基酸序列选择约束弱，因此用同义位点作基线通常是有用近似。]。那么两物种间期望同义分歧为 $EE[d_s] = 2mu T$，如上。

对同一基因非同义位点，期望非同义分歧为 $EE[d_n] = 2lambda mu T$。所以期望值之比告诉我们：

$ d_n / d_s = lambda. quad (2.98) $

注意由于 $lambda$ 代表中性位点比例，该模型下 $d_n\/d_s$ 必须在 0 到 1 之间。

确实大多数基因如此，如这张显示哺乳动物 $d_n\/d_s$ 值分布的图所示#footnote[该估计方法受比对质量、碱基组成、突变率变异等影响；现代估计常用 PAML、HyPhy 等软件。]：

#fig("2.117", image("../figures/fig2.117.png", width: 66%), [$d_n\/d_s$ 在人类基因中的分布。图中显示人类谱系中测量的基因估计 $d_n\/d_s$ 直方图。竖线表示均值。$d_n\/d_s$ 在人类–小鼠–猪共同祖先以来的人类谱系上测量。], source: "Frank Jørgenson 等（2005）图 5，CC BY 2.0")

该研究报告全基因组平均约 $d_n\/d_s = 0.14$，我们可以解释为约 14% 氨基酸替换有效中性。

#sec([正选择、$d_n\/d_s$ 与 MK 检验])

无正选择时 $d_n\/d_s$ 总 $<= 1$。但如果一些非同义突变实际上受选择青睐呢？直观上你可能预期选择应增加非同义位点分歧，并可能把 $d_n\/d_s$ 推到 > 1。这提示检验蛋白质序列适应进化：我们能找到 $d_n\/d_s$ 显著 > 1 的基因吗？

为理解，考虑模型简单扩展到三类位点：

#blist([
  比例 $lambda_0$ 中性；
], [
  比例 $lambda_a$ 有利，选择系数 $s$；
], [
  比例 $1 - lambda_0 - lambda_a$ 强有害。
])

回忆受青睐突变以概率 $s$ 固定#footnote[对小的 $s$ 和 $2 N s >> 1$，固定概率约 $2 h s$；这里取加性 $h=0.5$，即 $s$。]。因此受青睐突变以每代 $2N lambda_a mu$ 速率产生，以速率 $2N lambda_a mu dot s$ 固定。

所以时间 $2T$ 内非同义位点期望分歧为 $lambda_0 dot 2mu T + 2N lambda_a s dot 2mu T$，相比同义位点 $2mu T$，并且

$ d_n / d_s = lambda_0 + 2N s lambda_a. quad (2.99) $

具体地，假设 $lambda_0 = 0.2$；进一步假设基因中 1% 非同义突变在 $10^4$ 群体中有选择优势 $s = 0.1%$。那么 $2 N s lambda_a = 0.2$，$d_n\/d_s$ 为 0.4。本例中即使许多位点由正选择固定，$d_n\/d_s$ 仍远小于 1。

事实上我们需要很多选择才能用 $d_n\/d_s$ 检测到。例如假设 1% 非同义突变有优势 $s = 1%$。我们预测 $2 N s lambda_a = 2.0$，$d_n\/d_s$ 为 2.2，拒绝中性。

#subsec([MHC 基因中高 $d_n\/d_s$])

在哺乳动物中选择强到足以把 $d_n\/d_s$ 推到 1 以上相当不寻常，但一个著名例子发生在主要组织相容性复合体（MHC）基因#footnote[关于 MHC 多态性与选择，见 Hughes AL, Nei M. Pattern of nucleotide substitution at major histocompatibility complex class I loci reveals overdominant selection. *Nature*. 1988;335(6186):167-70；以及后续研究。]。MHC 基因在抗感染防御中起关键作用，呈递称为肽的蛋白质片段供 T 细胞监视。T 细胞被训练忽略自身蛋白质组的肽；但当它们检测到外源肽时启动免疫反应。

#fig("2.118", image("../figures/fig2.118.png", width: 56%), [MHC 呈递肽。MHC 蛋白（灰色）在免疫系统中通过呈递短肽（红/蓝）供 T 细胞检查发挥关键作用。MHC 蛋白必须能成功结合高度多样且快速进化的外源肽阵列。], source: "Meriem Attaf 等（2015）图 3e，CC BY 4.0")

关键是不同 MHC 等位基因有不同潜在结合谱。因此你能呈递给 T 细胞的肽宇宙取决于你在六个参与抗原呈递的 MHC 基因上的基因型。每个 MHC 基因有不同等位基因总体有优势，因为它扩展你能呈递的潜在抗原空间，特定 MHC 等位基因可能对特定病原体特别有效。所有这些因素导致 MHC 等位基因多样性的巨大选择压力，驱动古老平衡选择，类似上一章 ABO 故事#footnote[关于 MHC 平衡选择，见 Hughes 和 Nei（1988）；以及 Hedrick PW. *Evolution*. 1998。]。

鉴于有利于功能多样性的强选择压力，MHC 基因功能位点存在巨大非同义多样性不足为奇。1988 年 Austin Hughes 和 Masatoshi Nei 的经典论文检查了三个 MHC 基因高度分化人类等位基因间的 $d_n$ 和 $d_s$。他们预测肽结合区（PBR）内 $d_n$ 高，但蛋白质其余功能更保守区域不高#footnote[Hughes AL, Nei M. *Nature*. 1988;335(6186):167-70。]。

#tab("2.7", {
  set text(size: 8.8pt)
  table(
    columns: (auto, auto, auto, auto, auto, auto, auto),
    column-gutter: 0.55em,
    row-gutter: 0.3em,
    align: (left + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
    stroke: (x, y) => if y > 0 { (top: 0.3pt + luma(205)) },
    table.header([], table.cell(colspan: 2)[*肽结合（L=57）*], table.cell(colspan: 2)[*非 PBR（L=125）*], table.cell(colspan: 2)[*外显子 4（L=92）*]),
    table.header([*基因*], [*$d_n$*], [*$d_s$*], [*$d_n$*], [*$d_s$*], [*$d_n$*], [*$d_s$*]),
    [MHC-A], [13.3], [3.5], [1.6], [2.5], [1.6], [9.5],
    [MHC-B], [18.1], [7.1], [2.4], [6.9], [0.5], [1.5],
    [MHC-C], [8.8], [3.8], [4.8], [10.5], [1.0], [2.1],
  )
}, [MHC 基因中的高 $d_n\/d_s$。三个 MHC 基因不同人类等位基因间平均 $d_n$ 和 $d_s$。“肽结合”指 PBR 内位点；“非 PBR”对应外显子 2、3 中不接触肽的其他位点；外显子 4 位点也不接触肽。L 表示位点数。大多数比较标准误约 2。], source: "修改自 Hughes 和 Nei（1988）")

与这一逻辑一致，你可以看到上面肽结合区内 $d_n$ 大于 $d_s$，其他地方较低。这表明肽结合区内有频繁适应进化，而这些基因结构区域有主要选择约束。

然而更一般地，检验 $d_n\/d_s > 1$ 不是很有力的检验，因为在一个小区域内看到如此多适应变化非常不寻常；其次，我们可能不预先知道哪些位点可能适应进化，如上面例子那样（但见#footnote[关于位点特异选择检验，见 Suzuki Y, Gojobori T. *Molecular Biology and Evolution*. 1999；以及 Yang Z. *Molecular Biology and Evolution*. 2007。]，#footnote[使用分支-位点模型可检测特定谱系和位点上的正选择。]）。

#subsec([对比多态性与分歧的检验])

John McDonald 和 Martin Kreitman 1991 年论文提出通过对比物种内变异和物种间差异进行更有力选择检验，现称 McDonald–Kreitman 或 MK 检验#footnote[McDonald JH, Kreitman M. Adaptive protein evolution at the Adh locus in Drosophila. *Nature*. 1991;351(6328):652-4。]。关键概念是选择性清除相比漂变发生很快，因此更可能在数据集中被观察为物种间差异而非种内多态位点。

在一个版本中，MK 检验考虑两个物种各多个个体的基因序列。变异可分为物种间固定差异或某一物种内多态#footnote[固定差异指一个物种所有个体有一个变异而另一个物种所有个体有不同变异。多态指一个或另一个物种样本内可变。]。类似我们之前用的模型，零假设是新非同义突变中比例 $lambda$ 中性，$1 - lambda$ 强有害。

假设针对有害变异的选择足够强，我们不预期看到有害变异作为多态，当然也不会作为固定差异。在此场景中，我们预期非同义与同义之比在多态和固定差异中相同（即 $lambda$）（面板 A）：

#fig("2.119", image("../figures/fig2.119.png", width: 74%), [MK 检验概览。A. 基线模型（中性 + 强有害）中非同义:同义变异期望比在固定和多态类别相同。B. 带正选择模型中，固定差异中非同义位点比例更大。])

但如果一些非同义位点受正选择，那么它们倾向非常快地在群体中清除（面板 B）。因为它们清除很快，很少正好现在处于清除中，更可能是固定差异#footnote[你可以看 Figure 2.95 看到受选择变异固定比中性变异快得多。]。因此我们预期正选择变异增加固定差异中非同义变异比例。

与正选择模型一致，MK 方法首次应用发现果蝇物种间非同义替换比例（41% 替换）远高于种内非同义多态（仅 5% 变异）：

#tab("2.8", {
  set text(size: 9.2pt)
  table(
    columns: (auto, auto, auto),
    column-gutter: 1.2em,
    row-gutter: 0.32em,
    align: (left + horizon, center + horizon, center + horizon),
    stroke: (x, y) => if y > 0 { (top: 0.3pt + luma(205)) },
    table.header([], [*固定*], [*多态*]),
    [非同义], [7], [2],
    [同义], [17], [42],
    [非同义 %], [41.2%], [4.7%],
  )
}, [果蝇 ADH 基因中非同义替换过剩。表中显示种内多态或种间固定的非同义与同义变异数（独立性检验 P 值 0.006）。], source: "修改自 McDonald 和 Kreitman（1991）")

作者将此解释为 ADH 正选择驱动非同义固定积累为物种间差异过剩的证据#footnote[McDonald 和 Kreitman（1991）。]，#footnote[该检验假设有害变异对多态和固定的贡献可忽略；若有害变异以低频率分离，MK 检验可能有偏。]。

从那时起，全基因组时代的 MK 分析揭示了果蝇中猖獗的正选择：物种间非同义差异可能多达 50% 由正选择固定#footnote[关于果蝇适应进化，见 Andolfatto P. *Nature*. 2005；以及 Macpherson JM, et al. *Genome Research*. 2007。]。相反对人类而言，人类与其他灵长类间非同义差异只有小得多的比例由正选择固定：可能在 0–10% 范围，尽管精确比例仍有争议#footnote[人类与黑猩猩比较估计适应替换比例常为 0–10%；见 Chimpanzee Sequencing and Analysis Consortium；以及 Enard W, et al. *Molecular Biology and Evolution*. 2014。]。这项工作表明灵长类中绝大多数非同义替换有效中性。

#sec([连锁选择：背景选择与搭便车])

这带我们到最后一个主要选择主题：*连锁选择*（linked selection），处理选择——正和负——在附近位点的效应。这里我们问：选择如何影响附近中性位点遗传多样性模式#footnote[关于连锁选择的综述，见 Cutter AD, Payseur BA. Genomic signatures of selection at linked sites: unifying the disparity among species. *Nature Reviews Genetics*. 2013;14(4):262-74。]？

我们的故事开始于 McDonald–Kreitman 检验发展差不多同时，当时来自果蝇的一个观察对中性理论提出重要新挑战。David Begun 和 Chip Aquadro 1992 年论文显示果蝇基因组重组率低的区域倾向低遗传多样性#footnote[Begun DJ, Aquadro CF. Levels of naturally occurring DNA polymorphism correlate with recombination rates in D. melanogaster. *Nature*. 1992;356(6369):519-20。]。

#fig("2.120", image("../figures/fig2.120.png", width: 62%), [果蝇中重组率与遗传多样性关系经典图（1992）。x 轴显示局部重组率度量；y 轴是成对平均杂合度 $pi$；每个数据点不同测序位点。零假设斜率 0 被拒绝，p = 0.0007。], source: "David Begun 和 Charles Aquadro（1992）图 1，经许可使用")

类似模式也在人类中看到（侧面板）#footnote[人类中 LD 和重组率与多样性的关系见 Cai JJ, et al. *Genome Research*. 2009；以及 Hellmann I, et al. *Genome Research*. 2005。]。

Begun 和 Aquadro 提出这个观察是广泛遗传搭便车伴随选择性清除的证据。回忆第 2.6 章当一个受青睐突变迅速在群体中清除时，携带周围单倍型一起到高频率，即搭便车过程。当清除接近完成时，它消除受选择位点周围窗口内的遗传变异（Figure 2.96）。

窗口大小与 $r times 2 log(2N)\/s$ 成反比，其中 $r$ 局部重组率，$N$ 群体大小，$s$ 选择系数。这很直观：当 $r$ 高时，重组比 $r$ 低时更有效拆散清除单倍型。

#fig("2.121", image("../figures/fig2.121.png", width: 62%), [人类遗传多样性在低重组区域也降低。黑点为遗传多样性（$theta times 10^(-3)$）分箱平均随局部重组率变化。橙点为全基因组滑动窗口原始数据。], source: "James Cai 等（2009）图 1B，CC BY 4")

Begun 和 Aquadro 假设清除随机散布在基因组。当他们测序低重组率位点时，它更可能落在近期清除窗口内（因而低多样性），而不是高重组率位点。他们结论：“搭便车似乎发生在果蝇基因组很大比例中，可能构成遗传变异水平的主要约束。”

#subsec([背景选择])

但次年 Brian Charlesworth 及同事提出一个替代解释，称为*背景选择*（background selection）#footnote[Charlesworth B, Morgan MT, Charlesworth D. The effect of deleterious mutations on neutral molecular variation. *Genetics*. 1993;134(4):1289-303。]。背景选择的核心概念是当有害突变产生时，它们可能短暂漂变但不太可能长期贡献群体。随着这些变异最终被清除，任何连锁中性变异也丢失。

一种有帮助的思考方式是：在任意给定位点，今天群体中存在的该位点拷贝主要来自过去不携带有害变异的拷贝。因此有害突变可被认为降低了连锁区域内有效群体大小。

#fig("2.122", image("../figures/fig2.122.png", width: 66%), [背景选择。任意时间一部分染色体携带有害变异（红突变）。这些染色体适合度低，长期对未来群体贡献不大。与有害变异连锁的中性变异最终会被选择移除。同时新有害变异不断由突变产生。])

为建模，先看无重组区域背景选择#footnote[无重组情形下公式由 Charlesworth 等（1993）推导。]。定义 $f$ 为携带有害变异的染色体总比例。简单模型#footnote[该模型假设选择系数大，$h s >> 1\/N$，且每个有害突变在选择清除前平均存在 $1\/(h s)$ 代；推导见 Charlesworth 等（1993）。]提示平衡时

$ f approx (L mu) / (h s), quad (2.100) $

其中 $L$ 是能产生有害突变的碱基对数，$mu$ 是每碱基对突变率，$h s$ 是杂合子选择劣势#footnote[本小节稍滥用记号，用 $h s > 0$ 表示选择劣势。推导要求选择远强于漂变，即 $h s >> 1\/N$。]。

只要选择足够强使单个有害突变不在群体中长期存在（$h s >> 1$），你可以把这看作局部降低有效群体大小因子 $1 - f$。那么我们可以近似该区域成对遗传多样性期望 $EE[pi]$ 为

$ EE[pi] = pi_0 (1 - (L mu)/(h s)), quad (2.101) $

其中 $EE[pi_0]$ 是没有背景选择时的期望遗传多样性。

有重组时会怎样？假设我们测序一个距保守功能元件重组分数 $r$ 的区域。现在更复杂，因为测序区域中性变异可通过重组远离连锁有害突变而被挽救。经过一阵数学#footnote[带重组的背景选择推导见 Charlesworth 等（1993）；McVicker G, Gordon D, Davis C, Green P. Widespread genomic signatures of natural selection in hominid evolution. *PLoS Genetics*. 2009;5(5):e1000471。]，期望多样性为

$ EE[pi] = pi_0 (1 - (L mu) / (h s (1 + r/(h s))^2)). quad (2.102) $

最后部分 $(L mu)\/(h s (1 + r\/(h s))^2)$ 表示背景选择导致的变异比例降低。其形式直观：背景选择影响随有害突变率 $L mu$ 增加，随重组距离 $r$ 减小。与选择强度关系更复杂#footnote[函数 $1\/(1+r\/(h s))^2$ 对 $h s$ 非单调；$h s$ 极小时分母变大？实际推导在 $h s >> 1\/N$ 范围。]。

#fig("2.123", image("../figures/fig2.123.png", width: 60%), [中性位点遗传多样性被连锁功能元件的背景选择降低。每个功能元件以因子 $(1 - L_i mu\/(h s (1 + r_i\/(h s))^2))$ 降低期望多样性。])

接下来，一个位点经历的背景选择总强度取决于所有连锁功能基因座（例如所有编码外显子、保守基因调控元件等）的累积贡献。$pi$ 的总降低是每个功能元件贡献的乘积：

$ EE[pi] approx pi_0 product_(i=1)^M (1 - (L_i mu) / (h s (1 + r_i/(h s))^2)), quad (2.103) $

其中 $i$ 索引 $M$ 个连锁功能元件#footnote[McVicker 等（2009）使用了类似模型，参数 $h s$ 等由数据估计。]。

#subsec([这个模型拟合真实数据吗？])

在 2009 年论文中，Graham McVicker 及同事用这种方法预测人类基因组约束区域背景选择效应#footnote[McVicker G, et al. Widespread genomic signatures of natural selection in hominid evolution. *PLoS Genetics*. 2009;5(5):e1000471。]。从式 2.103 可看出，任意特定位置背景选择强度取决于连锁功能元件的局部景观。这可用来预测全基因组中性位点遗传多样性，取决于基因组序列中附近功能元件的数量、大小和遗传距离。这种多样性降低通常写作 $B$#footnote[背景选择下期望多样性相对中性期望的比例 $B = EE[pi]\/pi_0$ 通常称为背景选择 $B$ 值；$B$ 越小背景选择越强。]：

$ B = (EE[pi]) / pi_0. quad (2.104) $

下图显示 McVicker 分析的更新版#footnote[David Murphy 等（2021）更新了分析，使用更多样个人类数据和改进重组图。]。如你所见，背景选择模型对人类遗传多样性景观提供了惊人好的预测：

#fig("2.124", image("../figures/fig2.124.png", width: 84%), [从背景选择模型预测的人类遗传多样性。1 号染色体遗传多样性以青绿绘制；背景选择模型预测为橙色。数据为约鲁巴人（来自尼日利亚）。y 轴为遗传多样性 $pi$ 除以全基因组平均。数据以兆碱基窗口绘制。图中心缺口是由于着丝粒附近重复区域。], source: "David Murphy 等（2021）图 2，CC BY 4")

这实际上相当显著，模型解释了全基因组（兆碱基尺度）遗传多样性的大部分变异，强调连锁选择在塑造遗传变异中的重要性。

#subsec([背景选择还是搭便车？])

因此在人类和果蝇（以及其他物种）中我们都看到中性序列多样性与局部重组率和附近功能序列密度之间的强关系。这是连锁选择在塑造全基因组遗传多样性中起主要作用的有力证据。但它让我们疑惑连锁选择效应中有多少由于背景选择，有多少由于硬清除#footnote[区分背景选择和硬清除是连锁选择研究的重要问题；见 Coop G. *Population and Quantitative Genetics*（2020）。]。

区分它们的一种方式是注意如果硬清除重要，那么在已完成清除位点附近应特别有多样性下降。这不同于背景选择导致的普遍变异耗竭。我们不知道哪些位点最近完成了清除，但可以假设这些会在近期非同义替换中富集。在该假设下，非同义替换附近多样性会反映中性和选择信号的混合。总结：如果人类谱系上非同义替换中相当比例是最近完成的硬清除，那么我们应看到那些位点附近多样性低于仅背景选择模型的预测#footnote[因为硬清除在替换位点周围额外抹去多样性，而背景选择只由周围功能元件的连锁效应造成。]。

但相反，非同义替换周围遗传多样性完全可以由背景选择模型预测。下图显示所有非同义替换周围平均遗传多样性以及背景选择预测。图中心有下降，但这只是因为非同义位点一般位于有许多功能序列的区域——如你所见数据与背景选择模型极其相似：

#fig("2.125", image("../figures/fig2.125.png", width: 80%), [非同义替换处平均遗传多样性水平及与背景选择预测比较。非同义替换处遗传多样性（青绿）被背景选择模型（橙）准确预测。非同义位点处紧密拟合反对频繁硬清除驱动非同义替换。], source: "David Murphy 等（2021）图 3，CC BY 4")

该分析若有高达 10% 非同义变异以强选择（$s = 1%$）清除，本应有能力检测信号#footnote[Murphy 等（2021）模拟评估了统计功效。]，尽管对软清除检测力较弱。相反这种分析在果蝇中确实显示清晰信号，那里选择性清除似乎常见得多#footnote[果蝇中硬清除更常见，与更大的有效群体大小和更强选择一致。]。

总之，该分析和 MK 结果论证人类中最多一小部分（\<10%）非同义变异由强正选择固定。类似地，全基因组选择扫描揭示非编码区近期清除的明确例子相对较少。这留下了通过软清除、弱得多的硬清除和多基因适应进行正选择的可能性，我们接下来讨论。

#sec([结语])

在本书这一部分我们涵盖了理解遗传变异的一些核心原理。群体遗传学一个引人注目的方面是许多基本概念可从基本遗传和群体过程逻辑推出：突变；孟德尔分离；连锁；随机交配与群体结构；以及不同形式选择。

话虽如此，虽然许多关键概念 50 年前就已理解，确定不同过程相对重要性——特别是遗传漂变、连锁和不同类型选择在塑造变异模式和进化中的影响——花了更长时间；其中许多方面现在是重要研究领域，因为我们有丰富得多的基因组数据和功能基因组学现代工具。

我认为公平地说，中性理论的版本现在为大多数遗传变异模型提供了中心结构：至少 90% 新单核苷酸突变基本中性，非中性中大多数有害。然而我们现在也知道基因组中连锁选择（主要来自背景选择）普遍存在，使基因组大部分多样性相对于完全中性模型下最大可能降低。

那么正选择的作用是什么？即使只有极小部分变异受正选择，我们确实知道自然世界包括人类显示出惊人多样的形式。生物体是了不起的分子机器，精细适应其环境。这必定通过某种适应形式发生。如我详细讨论的，我们现在确实有令人信服的例子说明各种形式正选择作用于人类：包括硬清除和软清除，以及古老平衡选择。

#fig("2.126", image("../figures/fig2.126.png", width: 50%), [香料燕尾蝶毛毛虫的精妙适应。这只毛毛虫用模仿蛇眼的色素斑点吓退潜在捕食者。], source: "Michael Hodge，CC BY 2")

然而我个人对数据的解读是，过去约 20 万年（我们最能检测时）强硬选择作用于单个基因座在人类基因组中一直稀有。我们确实看到清除信号的许多例外是在单个蛋白质在某过程中起特殊作用的基因——例如 Duffy，作为 vivax 疟疾特异受体；或乳糖酶，在消化乳糖中起关键作用。不同选择模式的相对重要性似乎物种间差异很大，硬清除在人类中可能不如一些已研究其他物种重要，包括果蝇和刺鱼。

可能作用于人类群体的环境压力在空间和时间上常多变且不一致，因此在长世代时间的物种中强且一致持续数千年（硬清除所需）的情形稀有。该假设可能与古 DNA 近期工作一致，后者识别许多短期选择频率偏移#footnote[古 DNA 时间序列研究显示许多等位基因频率近期快速变化，可能反映短暂选择或混合；见第 3.4 章。]。这项工作提示也许许多近期选择是部分软清除形式——在大多数分析中不会清晰显示#footnote[软清除和部分清除较难检测，需要单倍型或时间序列方法。]。

最后，很可能大多数人类适应通过复杂性状多基因偏移发生。我们确实知道除单基因遗传病外大多数表型遗传变异高度多基因。环境压力必定不断在某个高维表型空间中推动最适表型移动。但多基因适应在数据中留下很少痕迹，写作时检测仍困难#footnote[多基因适应检测仍是活跃研究领域；见第 4.9 章。]。我们将在本书后面详细考虑多基因性状群体遗传学。

做得好！你现在完成了本书的群体遗传学部分！这些主要原理对理解人类遗传变异所有方面有用。下一部分我们将聚焦这些原理应用于理解人类群体遗传结构和历史。

#heading(level: 2)[注释与参考文献]

#refs(
  [310], [Charlesworth B, Charlesworth D. Population genetics from 1966 to 2016. *Heredity*. 2017;118(1):2-9。],
  [311], [Lewontin 1963 年对理论群体遗传学缺乏数据的感叹，引自 Singh 和 Krimbas *Evolutionary Genetics* 第 11 章。],
  [312], [Charlesworth B, et al. Hubby and Lewontin on protein variation in natural populations. *Genetics*. 2016;203(4):1497-503。],
  [313], [Harris H. *Proceedings of the Royal Society B*. 1966;164(995):298-310；Hubby JL, Lewontin RC. *Genetics*. 1966;54(2):577；Lewontin RC, Hubby JL. *Genetics*. 1966;54(2):595。],
  [314], [Charlesworth 等（2016）。],
  [315], [Dobzhansky 对 *Drosophila pseudoobscura* 平衡倒位多态性的观察强调平衡选择重要性。],
  [316], [Lewontin 和 Hubby（1966）。],
  [317], [Zuckerkandl E, Pauling L. *Journal of Theoretical Biology*. 1965;8(2):357-66；Kumar S. *Nature Reviews Genetics*. 2005;6(8):654-62。],
  [318], [Dickerson RE. *Journal of Molecular Evolution*. 1971;1:26-45。],
  [319], [King JL, Jukes TH. *Science*. 1969;164(3881):788-98。],
  [320], [Kimura M. *Nature*. 1968;217(5129):624-6；Kimura M. *The Neutral Theory of Molecular Evolution*. Cambridge University Press；1983。],
  [321], [引语来自木村（1983）导论。],
  [322], [Kern AD, Hahn MW. *Molecular Biology and Evolution*. 2018;35(6):1366-71；Jensen JD, et al. *Evolution*. 2019;73(1):111-4。],
  [323], [Ohta T. *Nature*. 1973;246(5428):96-8。],
  [324], [Sackton TB. *Trends in Genetics*. 2020;36(10):792-803。],
  [325], [技术上这里 $T$ 是两个物种谱系的平均合并时间，而非物种分歧时间。],
  [326], [物种间序列差异数是替换数下界，因为可能有多次命中；有许多统计方法处理。],
  [327], [当 $s << -1\/N$ 时变异足够有害，基本无固定机会。],
  [328], [分子钟并非精确像钟；过离散分子钟讨论见 Gillespie JH. *Molecular Biology and Evolution*. 1989;6(6):636-47；Bedford T, et al. *Genetics*. 2008;179(2):977-84；Bedford T, Hartl DL. *Molecular Biology and Evolution*. 2008;25(8):1631-8。],
  [329], [传统 $d N\/d S$ 记号有冲突；这里用小写 $d_n$、$d_s$。],
  [330], [$d_n$、$d_s$ 根据可能改变或不改变编码蛋白的突变数调整；无选择时 $d_n\/d_s = 1$。],
  [331], [同义位点可能受密码子偏置或剪接增强子影响，但总体约束弱于氨基酸序列，故可作基线。],
  [332], [严格地，$d_n\/d_s = lambda$ 仅当同义全中性且所有 $1-lambda$ 非同义突变无固定机会。],
  [333], [Jørgenson FG, et al. *PLoS Genetics*. 2005；估计全基因组 $d_n\/d_s$ 约 0.14。],
  [334], [小 $s$ 时固定概率约 $2 h s$；加性 $h=0.5$ 即 $s$。],
  [335], [MHC 中 $d_n\/d_s > 1$ 由 Hughes 和 Nei（1988）首次报告。],
  [336], [关于 MHC 平衡选择，Hedrick PW. *Evolution*. 1998。],
  [337], [Hughes AL, Nei M. *Nature*. 1988;335(6186):167-70。],
  [338], [位点特异选择检验：Suzuki Y, Gojobori T. *Molecular Biology and Evolution*. 1999。],
  [339], [分支-位点模型可检测特定谱系和位点的正选择：Yang Z. *Molecular Biology and Evolution*. 2007。],
  [340], [McDonald JH, Kreitman M. Adaptive protein evolution at the Adh locus in Drosophila. *Nature*. 1991;351(6328):652-4。],
  [341], [McDonald 和 Kreitman（1991）。],
  [342], [MK 检验假设有害变异对多态和固定贡献可忽略；若有低频率有害变异分离，检验可能有偏。],
  [343], [果蝇适应进化：Andolfatto P. *Nature*. 2005；Macpherson JM, et al. *Genome Research*. 2007。],
  [344], [人类与黑猩猩比较估计适应替换比例常为 0–10%：Chimpanzee Sequencing and Analysis Consortium；Enard W, et al. *Molecular Biology and Evolution*. 2014。],
  [345], [连锁选择综述：Cutter AD, Payseur BA. *Nature Reviews Genetics*. 2013;14(4):262-74。],
  [346], [Begun DJ, Aquadro CF. *Nature*. 1992;356(6369):519-20。],
  [347], [Cai JJ, et al. *Genome Research*. 2009；Hellmann I, et al. *Genome Research*. 2005。],
  [348], [Charlesworth B, Morgan MT, Charlesworth D. *Genetics*. 1993;134(4):1289-303。],
  [349], [无重组情形下公式由 Charlesworth 等（1993）推导。],
  [350], [假设 $h s >> 1\/N$ 且有害突变平均存在 $1\/(h s)$ 代。],
  [351], [带重组背景选择推导见 Charlesworth 等（1993）；McVicker G, et al. *PLoS Genetics*. 2009;5(5):e1000471。],
  [352], [函数 $1\/(1+r\/(h s))^2$ 对 $h s$ 非单调。],
  [353], [McVicker 等（2009）使用类似模型。],
  [354], [McVicker G, Gordon D, Davis C, Green P. *PLoS Genetics*. 2009;5(5):e1000471。],
  [355], [背景选择 $B$ 值通常定义为 $B = EE[pi]\/pi_0$。],
  [356], [Murphy DA, et al. *PLoS Genetics*. 2021；更新分析使用更多样个人类数据和改进重组图。],
  [357], [区分背景选择和硬清除是重要问题；见 Coop G.（2020）。],
  [358], [硬清除在替换位点周围额外抹去多样性，而背景选择仅由周围功能元件连锁造成。],
  [359], [Murphy 等（2021）模拟评估统计功效。],
  [360], [果蝇中硬清除更常见，与更大的有效群体大小一致。],
  [361], [古 DNA 时间序列研究显示许多等位基因频率快速变化：见第 3.4 章。],
  [362], [软清除和部分清除较难检测，需单倍型或时间序列方法。],
  [363], [多基因适应检测仍是活跃研究领域：见第 4.9 章。],
)
