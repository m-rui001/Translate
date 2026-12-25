#import "../template.typ": *
#import "../cetzfigs.typ": *

#let th(body) = table.cell(fill: rgb("#f3e6d4"), inset: 4pt)[#text(weight: "bold")[#body]]
#let td(body) = table.cell(inset: 4pt)[#body]

#heading(level: 1, outlined: true, bookmarked: true)[第 4 章　栽培甘薯中分子标记使用的演变]

#block(width: 100%, above: 0.4em, below: 1.0em)[
  #set par(first-line-indent: 0pt, leading: 0.78em, spacing: 0.5em)
  #text(size: 9.4pt, fill: luma(45))[原著者：博德·A. 奥卢科卢（Bode A. Olukolu）、G. 克雷格·延乔（G. Craig Yencho）\ 单位：美国田纳西大学昆虫学与植物病理学系，诺克斯维尔，TN 37996-4560；美国北卡罗来纳州立大学园艺科学系，罗利，NC 27695-7609]
]

*摘要*　甘薯中分子标记的使用横跨第一代、第二代以及较近的基于下一代测序（NGS）的第三代平台。这印证了甘薯作为一种经济重要作物长期受到关注。甘薯的六条同源染色体导致复杂的遗传模式，需要精确估计等位基因剂量。利用 NGS 进行基于剂量的基因分型标志着甘薯研究的重大进步。已有多种分析流程问世，用于处理基于剂量的基因型数据集，并考虑多倍体模型的复杂遗传模式。近来基于剂量的变异检测方法利用推定的祖先供体参考基因组或单倍型解析的参考基因组。尽管来自第二代平台的伪二倍体化基因型对某些应用仍有价值（尤其是在仅需粗略遗传分化时），但基于 NGS 的基因分型提供了一种经济高效、高通量且前沿的替代方案。研究表明，准确的基于剂量的基因型数据集能显著增强连锁分析、全基因组关联分析和基因组预测的应用。NGS 成本的下降推动了高密度、剂量敏感分子标记的采用。值得注意的是，在甘薯分子标记应用的三十年间，约一半的同行评议论文是在近四年内发表的，且主要基于第三代标记平台。

*关键词*　下一代测序（NGS） · 定量基因分型 · 变异检测 · 异源—同源多倍体

== 引言

分子标记的使用深刻影响了我们对表型表达遗传基础的理解，从而推动了性状发现（即标记—性状关联的鉴定与功能验证）和作物改良中的应用。过去半个世纪里，分子标记应用取得了一系列里程碑，并持续演进（Schlotterer 2004）。甘薯中受益于分子标记的应用包括遗传多样性、DNA 指纹、基因组预测、遗传与物理作图、QTL 作图和关联作图。与大多数作物一样，最早的分子标记技术部署时成功率和分辨率均有限。尽管如此，初步工作得出的一些推论在采用更好的技术后依然成立。本章重点回顾分子标记逐步改进及其在甘薯中应用的历史脉络。除特定分子标记平台固有的局限外，我们还综述六倍体甘薯的生物学与基因组特征如何影响每种分子标记系统的准确性和实用性。

自最早的分子标记——基于蛋白质的同工酶（Isozyme）和基于 DNA 的限制性片段长度多态性（RFLP）标记——问世以来，甘薯就一直受益于分子标记技术。与使用这些第一代分子标记的其他物种一样，基于 DNA 的标记多态性的使用很快胜过基于蛋白质的同工酶标记系统。对 DNA 标记的偏好主要源于其全基因组标记密度以及开发和生产这些标记的技术便利性。此外，DNA 分子标记相对容易定位到物理基因组位置，使其可用于功能分析和标记—性状验证。例如，紧密连锁或功能性标记可直接用于标记辅助选择和/或候选基因鉴定，而这是培育转基因生物的必要条件。同样，关于等位基因、等位基因效应估计以及等位基因剂量效应的知识——特别是在多倍体中——信息量很大，有助于在着手开展耗时的选择育种或培育转基因品系之前，评估在受控实验中能解释多少表型变异。

DNA 分子标记的演进及其按第一、二、三代平台的划分，基于标记密度（分别为低、中、高密度标记）与用于鉴定多态性的策略（即检测方法）的组合，即分别为 DNA–DNA 杂交、PCR 和基于序列的方法。因此，尽管这些方法的性质常被用作将其划分为第一、二、三代平台的依据，但也有例外：更先进的方法会纳入较老技术中的方法。

第一代分子标记利用生化反应（同工酶）、抗体杂交（同工酶）和 DNA 探针（RFLP）来检测在凝胶基质上分离的分子变体。第二代平台基于使用随机引物的 PCR 扩增（如 RAPD：随机扩增多态性 DNA）或序列特异引物（如 SSR：简单序列重复；SCAR：序列特征扩增区域；STS：序列标记位点）；PCR 扩增与限制性内切酶消化的组合（如 AFLP：扩增片段长度多态性；CAPS：切割扩增多态性序列）；以及基于扩增片段 DNA 构象物理变化检测等位基因差异（SSCP：单链构象多态性）。以基因组时代为标志的第三代分子标记平台，通常针对单核苷酸多态性（SNP），采用等位基因特异杂交检测（SNP 芯片/阵列和 DArT：多样性阵列技术）以及全基因组测序。基于 NGS 的基因分型可以是非靶向的（如 GBS：简化基因组测序；ddRADseq：双酶切限制性位点关联 DNA 测序）或靶向的（如多重 PCR 或基于杂交的序列捕获后测序）。

尽管第三代平台设计上通常针对 SNP，但最先进的测序方法也能鉴定其他类型多态性，如插入—缺失多态性（Indel）和短序列重复。

#fig-cetz("4.1", cetz-fig4-1(), [分子标记技术的发明时间线（Lewontin and Hubby 1966；John et al. 1969；Pardue and Gall 1969；Grodzicker et al. 1974；Williams et al. 1990；Zietkiewicz et al. 1994；Vos et al. 1995；Pinkel et al. 1998；Baird et al. 2008；Elshire et al. 2011；Peterson et al. 2012；Sun et al. 2013；Wadl et al. 2018）以及第一、二、三代分子标记技术在甘薯中的应用], width: 15.0cm)

尽管甘薯研究由一个规模较小的研究者群体支撑，但所使用的分子标记的多样性涵盖了第一、二、三代标记平台内的多种方法（图 4.1 和图 4.2）。这凸显了甘薯作为全球性和经济上重要作物的重要性，以及人们对其多倍体演化、驯化及其与其他野生二倍体番薯属物种（即牵牛花类）关系的兴趣。这些研究兴趣跨越数十年，并早于分子标记技术的出现。

#fig-block("4.2", "figures/fig4-2.svg", [1992 至 2024 年使用各种分子标记类型对 _Ipomoea_ spp. 及其作物野生近缘种发表研究的频次（Jarret et al. 1992；Reyes and Collins 1992；Connolly et al. 1994；Zhang et al. 2000；Veasey et al. 2008；Li et al. 2010；Shirasawa et al. 2017；Wadl et al. 2018；Bararyenya et al. 2020；Yamakawa et al. 2021；Yan et al. 2022）以及标记平台所依赖的里程碑技术（Tiselius 1937；Southern 1975；Saiki et al. 1985；Ronaghi et al. 1996）], width: 93%)

== 甘薯中部署的第一代分子标记平台

在无法利用形态学和细胞遗传学标记建立栽培甘薯与其作物野生近缘种（CWR）之间系统发育关系之后，分子标记在甘薯中的最早应用分别于 1992 年报道于美国农业部农业研究站（佐治亚州格里芬，Jarret et al. 1992）和北卡罗来纳州立大学（北卡罗来纳州罗利，Reyes and Collins 1992）。这两项研究分别使用 RFLP 和同工酶标记来了解栽培甘薯与作物野生近缘种——特别是 batatas 复合群物种——之间的系统发育关系。研究发现，所有多倍体群体与二倍体 _I. trifida_（栽培甘薯的推定祖先之一）共享几乎相同数量的同工酶。RFLP 标记揭示，二倍体 _I. trifida_ 和两个墨西哥四倍体——濒危的 _I. tabascana_（Austin 1988；Austin and De La Puente 1991；McDonald and Austin 1990）以及一份 K233 种质——与栽培甘薯亲缘关系密切，且有很强的自展支持。这一发现与以下事实相符：已观察到 _I. trifida_ 具备商业/栽培甘薯所需的性状，即某些品系能形成类似甘薯的粗根（尽管罕见），且某些品系与甘薯杂交亲合（Iwanaga 1988；Orjeda et al. 1990）。这一结论是在国际马铃薯中心（秘鲁利马）举行的第一届甘薯遗传资源考察、保存与利用规划会上报告的（Austin 1988）。RFLP 标记数据提示可能发生了两轮多倍化事件。利用这些分子标记的研究为六倍体甘薯的异源—同源多倍体性质提供了首个证据。

除这两项在甘薯中使用同工酶和 RFLP 标记的研究（Jarret et al. 1992；Reyes and Collins 1992）外，还有一项研究在新大陆 _Ipomoea_ spp. 中使用了叶绿体来源的 RFLP 标记（McDonald and Austin 1990）。由于第二代标记易于使用且成本相对较低，向第二代标记的过渡十分迅速。同工酶标记系统提供了一种通用方案，所产生的标记在不同遗传背景（种内和种间）中保守。同工酶蛋白的进化约束以及不使酶活性失活的多态性，使其可用于种内和种间研究。基于 DNA 的 RFLP 标记以及纳入更多样化的新旧大陆 _Ipomoea_ 物种，为甘薯起源及其与 CWR 的关系提供了初步认识。然而，第一代分子标记相关的技术问题和低通量检测限制了其常规应用。对于同工酶标记，需要新鲜样品（或冷冻新鲜材料）、某些蛋白不稳定以及全基因组标记数量有限都会限制其应用；它们还可能存在偏差，因为这些蛋白可能是与目标性状无关的直接选择的产物，或受物种树系统发育模型影响（Schlotterer 2004）。虽然 RFLP 可在全基因组产生更多数量的标记（即限制性位点丰度高），但实际操作中繁琐的检测限制了可开发的标记数量。此外，RFLP 和同工酶分别需要开发 DNA 探针和生化测定，且需要大量起始材料。因此，其应用仅限于多样性、系统发育和低分辨率连锁作图研究。由于它们是显性标记（2 个等位基因以条带的有无表示），无法识别杂合子（共显性标记可以做到）是估计等位基因效应的主要缺点。虽然用同工酶标记无法确定等位基因剂量，但理论上可用 RFLP 标记从条带强度推断等位基因剂量；然而，由于这种推断置信度低，通常并不可行。

== 栽培甘薯中部署的第二代平台

在作为最先进第三代标记平台核心的 SNP 阵列和基于 NGS 的基因分型出现之前，第二代分子标记自 1990 年代初以来一直是首选标记，并仍在使用。与其他物种的观察类似，甘薯中只有少数几种第二代标记被持续使用（即 RAPD、AFLP 和 SSR；图 4.2）。其他偶尔用于甘薯的第二代标记包括 ITS、RIP、SRAP、cpSSR、ISSR、EST-SSR 和竞争性等位基因特异 PCR 标记（如 KASP）。过去 KASP 标记使用较少，但对于只需少量标记的应用，人们仍有持续使用该平台的兴趣。由于低通量 KASP 标记平台的使用和结果尚未在同行评议论文中报道，其在甘薯中的使用频率仅有传闻性描述。其中一些第二代标记（如 AFLP 和 SSR）可产生中等密度标记（即数千个），可用于需要全基因组标记数据的遗传分析。除用于多样性、指纹和系统发育分析外，它们还被用于构建首批甘薯连锁图谱和 QTL 分析（Kriegner et al. 2003）。在甘薯约 3 Gb 这样的大基因组中，有限的分辨率导致连锁群出现重大缺口、出现多个本应全部定位到同一条染色体的非连续连锁群，且标记的序列上下文未知，很少能锚定到物理参考基因组组装中的位置。因此，它们在功能验证方面的实用性往往有限。第二代标记受此限制，因为一对引物可能从多个位点产生扩增产物。因此，由于扩增子未经测序，等位基因的序列上下文无法验证，也无法可靠地分配到物理基因组位置。例如，SSR 引物对往往会根据 PCR 条件产生多个等位基因/条带（即可变大小的片段），即使在每个样品应只产生 2 个等位基因的二倍体基因组中也是如此。

随着六倍体甘薯参考基因组的获得，其中一些第二代标记的序列上下文和物理位置可以被确定。尽管并不局限于第二代标记，但每个位点、每个个体具有多个等位基因的基因型（即使在二倍体中）提示这些等位基因来自多个位点。不要与多倍体中的多等位标记（即在六倍体中每个位点可能多达 6 个等位基因）混淆：源自旁系同源序列的多位点标记会在某些遗传分析中导致错误解释，并违背“标记来自单一基因座”的假设。例如，这是遗传连锁图谱出现分离偏分离的原因之一，也可能是标记—性状关联中出现假阴性和假阳性的原因。对于后者，在单标记—性状全基因组关联分析中问题更大，而对基于经检验呈孟德尔分离（即无分离偏分离）标记的区间作图方法则影响较小（表 4.1）。

RAPD 标记在 1994 至 2020 年主要用于多样性研究，而 AFLP 标记在 2000 至 2014 年用于遗传多样性和连锁分析（遗传图谱构建和 QTL 分析）。因此，RAPD 和 AFLP 标记现已不再报道用于甘薯研究。另一方面，SSR 标记自 2008 年首次使用以来一直沿用至今。SSR 在遗传分析中的应用包括遗传多样性分析、系统发育分析、遗传连锁分析、标记—性状关联和基因组预测。首次鉴定和开发 SSR 位点的工作基于 EST 来源的 SSR 标记。一项旨在开发全基因组 SSR 标记的研究显示，在 181,615 条 EST 中共从 7163 条独特 EST 中鉴定出 8294 个 SSR，即占所评估 EST 的 3.9%（Wang et al. 2011）。二核苷酸重复是最主要的重复类型（41.2%），其中 AG/CT 占重复的 26.9%。其他高频重复包括 AAG/CTT、AT/TA、CCG/CGG 和 AAT/ATT，分别占 SSR 重复的 13.5%、10.6%、5.8% 和 4.5%。据此只设计了 1060 对高质量 SSR 引物。验证后，816 对引物产生可重复且强的扩增产物，分别有 195 个和 342 个 SSR 标记在 2 个和 8 个栽培甘薯无性系之间表现出多态性。来自 SSR 的中等密度标记数据限制了其在需要全基因组数据的分析中的应用。SSR 的共显性以及易用性（即简单的 PCR 检测并能在琼脂糖凝胶上分辨部分多态性）使其成为热门选择。

#block(breakable: false)[
#table-block("4.1", [使用第二代分子标记进行甘薯各种遗传分析的代表性文献], table(
  columns: (auto, 1.1fr, 1.25fr, 1.5fr),
  stroke: 0.5pt + luma(150),
  align: (left + horizon, left + horizon, left + horizon, left + horizon),
  th[分子标记], th[应用], th[性能指标：遗传方式、位点特异性、多态性水平与可重复性\*], th[参考文献],
  td[RAPD], td[遗传多样性、系统发育关系、遗传连锁分析], td[显性，低，中—高，低], td[Jarret et al. (1992), Connolly et al. (1994), Thompson et al. (1997), Sagredo et al. (1998), Zhang et al. (1998), Gichuki et al. (2003), Soegiant et al. (2011), Maquia et al. (2013), Yu et al. (2014), Samiyarsih et al. (2020)],
  td[AFLP], td[遗传多样性、系统发育关系、遗传连锁分析], td[显性，低，高，高], td[Zhang et al. (2000), Fajardo et al. (2002), Huang et al. (2002), Kriegner et al. (2003), Zhang et al. (2004), Cervantes-Flores et al. (2008), Elameen et al. (2011), Zhao et al. (2013a), Yu et al. (2014)],
  td[ITS], td[遗传多样性、系统发育关系], td[显性，中，中等，中等], td[Huang et al. (2002), Huang and Sun (2000)],
  td[SSR], td[遗传多样性、系统发育关系、遗传连锁分析、亲本选择], td[共显性], td[Veasey et al. (2008), Chang et al. (2009), Wang et al. (2010), Yada et al. (2010), Wang et al. (2011), Roullier et al. (2013), Zhao et al. (2013a), Yu et al. (2014), Zhang et al. (2016), Kim et al. (2017), Meng et al. (2018), Lee et al. (2019), Ma et al. (2020), Meng et al. (2021), Naidoo et al. (2022), Zheng et al. (2023)],
  td[SRAP], td[遗传连锁分析], td[显性，中，低，中等], td[Li et al. (2010), Zhao et al. (2013b)],
))
#block(width: 92%, above: -0.4em, below: 0.9em)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #text(size: 8.4pt, fill: luma(70))[注：标记平台的性能基于其在甘薯及其野生近缘种中的使用情况；每种标记类型的性能按性能指标顺序列出。]
]
]

=== 第二代标记在甘薯与作物野生近缘种关系及遗传多样性研究中的应用

最初使用源自内部转录间隔区（ITS，即位于核糖体 RNA 基因亚基之间的间隔 DNA）的 ITS 标记发现，ITS 标记难以解析 13 个 _Ipomoea_ spp. 之间的关系（Huang and Sun 2000）。相比之下，在代表 10 个 _Ipomoea_ spp. 的 36 份种质中，AFLP 和 SSR 标记在刻画种内和种间水平的遗传多样性和系统发育关系方面更为有效（Huang et al. 2002）。该研究共鉴定出 1182 条 AFLP 带（位点），其中 891 条在所有评估种质中具有多态性。AFLP 标记由六种引物组合产生。与使用第一代标记研究甘薯与其作物野生近缘种关系的结果一致，_I. trifida_ 被发现与六倍体甘薯（_I. batatas_）亲缘关系最近，而 _I. ramosissima_ 和 _I. umbraticola_ 与 _I. batatas_ 关系最远（Huang et al. 2002）。在一项使用 ITS 序列的研究中，核 ITS 提示甘薯为同源多倍体起源，同时鉴定出两个 _I. batatas_ 叶绿体谱系（Roullier et al. 2013）。两个 _I. batatas_ 叶绿体谱系之间的分歧甚至大于它们与最近的推定祖先 _I. trifida_ 之间的分歧。虽然这表明异源多倍体或异源—同源多倍体起源，但该研究还提出涉及单一祖先物种多态性野生群体的两次独立同源多倍化事件。后续利用高密度第三代分子标记的研究均支持以往的异源—同源多倍体起源发现。

用于遗传多样性研究的第二代标记包括能够产生至少中等密度标记数据（即数百至数千个标记）的平台（Fajardo et al. 2002；Zhang et al. 2000, 2004）。210 条多态性 AFLP 片段显示，遗传多样性最高的是中美洲，最低的是秘鲁—厄瓜多尔。这些结果支持中美洲是主要多样性中心、并很可能是甘薯起源中心的假说。此外，尽管甘薯在哥伦布之后向亚洲和太平洋地区的传播已有充分记载，但关于史前秘鲁或波利尼西亚航海者将甘薯从秘鲁带到大洋洲的假说长期存在争议。一组 210 个 AFLP 标记显示，墨西哥和大洋洲品种聚在一起，而秘鲁—厄瓜多尔种质与大洋洲种质遗传距离较远（Zhang et al. 2004）。因此，该研究提示秘鲁—厄瓜多尔可能不是大洋洲种质的来源。

=== 第二代标记在遗传连锁分析中的应用

来自 AFLP 和 SSR 标记的中等密度标记数据已被应用于遗传连锁图谱构建和 QTL 分析。虽然这些分子标记平台无法直接判定剂量，但研究者已对伪二倍体化的共显性 SSR 和显性 AFLP 基因型类别进行分类，依据孟德尔分离比推断剂量。这些研究中的连锁模型通常在无直接剂量信息的情况下检验同源多倍性（六体遗传）和异源—同源多倍性（四体遗传）。在第二代标记时代，双还原事件（姐妹等位基因在减数分裂期间移向同一配子）和多价体形成未被建模。在六体遗传（同源多倍体）中，所有同源染色体对之间随机配对。假设甘薯是异源—同源多倍体且发生优先配对，我们预期会出现六体遗传（若存在部分优先配对）、四体遗传（与 6 条同源染色体中的 4 条随机配对）和二体遗传（与 6 条中的 2 条随机配对）。

基于 Jones 关于甘薯的细胞学假说（Jones 1967），当另一亲本基因型为无效体（nulliplex）时，根据分离比可将标记分为四类：（1）单剂量/单拷贝标记，以一个拷贝存在于一个亲本中，分离比为 1:1（有:无）；（2）双剂量标记，以两个拷贝存在于一个亲本中，具有六体（4:1）、四体（5:1）或二体/四体—二体（3:1）分离比；（3）三剂量标记，以三个拷贝存在于一个亲本中，具有六体（19:1）、四体—二体（11:1）或二体（7:1）分离比；以及（4）双单剂量标记，在两个亲本中各以一个拷贝存在，分离比为 3:1（Cervantes-Flores et al. 2008；Kriegner et al. 2003）。以这种方式推断剂量或遗传方式仅限于另一亲本为无效体（或双亲均为单剂量）的情形，即不能应用于双亲均为多剂量标记基因型的情况。此外，尽管第二代遗传标记可以产生桥接标记（等位基因在两个亲本中均分离；单剂量×单剂量标记构型），但早期使用这些标记的遗传连锁图谱并不总是利用桥接标记信息来确定对应于 6 套同源染色体的 6 套连锁群。唯一的例外是一项部分鉴定出一些同源连锁群的研究（Ma et al. 2020）。此外，利用这些标记尚无尝试从两个亲本图谱构建一致性图谱。这些凸显了第二代分子标记在遗传连锁分析应用中的主要局限，其原因可能在于无法直接判定基于剂量的基因型，以及此类全基因组分析所需的高标记密度。

首次尝试构建甘薯遗传连锁图谱的研究使用了 134 个多态标记和 76 个 F1 后代（Thompson et al. 1997）。虽然并未构建出连锁图谱，但 74 个多态标记（Vardaman 和 Regal 亲本中条带的有无）的 1:1 分离比表明，只要有足够的标记和后代，构建连锁图谱是可行的。第一张遗传连锁图谱由 Kriegner et al.（2003）构建，使用了共 632 个（Tanzania）和 435 个（Bikilamaliya）AFLP 标记，分别定位并排序到 90 和 80 个连锁群上。图谱长度分别为 3655.6 cM 和 3011.5 cM，平均标记间隔为 5.8 cM。在这项研究中，为确定甘薯是同源多倍体还是异源多倍体，检验了偶联相与互斥相连锁的比率以及非单剂量与单剂量标记的比率。结果支持以多体遗传为主并伴有一定程度优先配对，提示为异源—同源多倍体基因组。随后，Cervantes-Flores et al.（2008）在 Tanzania 和 Beauregard 中分别产生 1944 和 1751 条 AFLP 带，其中单剂量标记分别为 1511 和 1303 个（Cervantes-Flores et al. 2008）。Tanzania 和 Beauregard 的框架图谱分别包含 86 和 90 个连锁群。第一张使用 SSR 标记的甘薯图谱基于 ISSR（简单序列间重复）标记，产生的图谱分辨率较低，连锁群长度为 10.7 至 149.1 cM（Chang et al. 2009），亲本图谱仅分别定位了 37 和 47 个标记，跨度为 479.8 和 853.5 cM。另一项研究仅使用 130 个 EST-SSR 标记，并将其与 1824 个 AFLP 结合，构建了甘薯全基因组遗传连锁图谱（Yu et al. 2014）。在甘薯中部署 SRAP（序列相关扩增多态性）标记的唯一案例用于连锁分析（Li et al. 2010）。该研究使用共 800 个 SRAP 标记构建了两个亲本连锁图谱（洛徐薯 8 × 郑薯 20），分别含 473 个（81 个连锁群）和 328 个（66 个连锁群）标记，跨度分别为 5802.5 和 38967.9 cM，平均标记间隔分别为 10.2 和 12.0 cM。

Zhang et al.（2016）利用甘薯公共 EST 和 mRNA 的从头组装，构建了仅含 SSR 的高分辨率 SSR 遗传连锁图谱。共从 1476 对引物中获得 1824 个 SSR 标记；其中，鉴定出多态位点的 214 对引物产生 1278 个等位基因，平均每个位点 5.97 个，主等位基因频率为 0.77。另一项仅定位 210 个 SSR 标记的研究产生的遗传连锁图谱分辨率较低，仅形成小的连锁群，对甘薯基因组的代表性有限（Kim et al. 2017）。类似地，Ma et al.（2020）使用较高标记密度（吉紫薯 1 号和龙薯 9 号分别有 484 和 573 个多态 SSR 标记）构建的图谱中，大部分连锁群较小且分辨率低（Ma et al. 2020）。这些使用数百个 SSR 标记进行连锁分析的工作大多揭示了初始 SSR 标记密度的局限——与表明至少需要数千个标记才能获得良好基因组覆盖的研究相比。

Meng et al.（2021）从 571 对多态基因组 SSR 引物和 35 对 EST 来源的 SSR 引物中产生了 5057 个多态 SSR 标记，构建了 90 个连锁群，覆盖 13,299.9 cM，标记密度为 2.6 cM。使用 3009 个 SSR 标记，郑薯 20 亲本图谱跨度为 11,122.9 cM，包含 90 个连锁群，标记密度为 3.7 cM。这些 SSR 引物对源自最初的 2545 对引物，包括 1215 对基因组 SSR（gSSR）引物和 1330 对根据 BAC 末端序列设计的 BES-SSR（bSSR）引物。利用徐薯 18 与徐 781 甘薯品种的杂交和 601 对 SSR 引物，Zheng et al.（2023）分别产生 5547 个和 4599 个 SSR 标记，构建的亲本图谱跨度分别为 18,263.5 cM 和 18,043.7 cM。

以每对 SSR 引物平均 8.86–9.23 个标记计算，预计相当多的引物对是来自多个位点（旁系同源序列）的非特异扩增产物。六倍体甘薯每个个体可能的等位基因数最多不超过 6 个。为解决这一歧义，独特 SSR 条带（即在琼脂糖凝胶低分辨率下相同或相近长度的片段）通常被作为源自单位点的显性标记来记录。然而，一些旁系同源基因也可能产生相同片段长度的扩增子。准确记录基因型的能力对多倍体至关重要，因为标记很有可能在六体、四体和二体遗传下错误地符合多个分离比（即 1:1、4:1、5:1、3:1、19:1、11:1、7:1、3:1）。

=== 第二代标记在亲本基因型选择中的应用

虽然第二代标记尚未用于甘薯基因组选择，但为防止育种过程中遗传基础变窄，了解遗传关系和多样性十分重要。Naidoo et al.（2022）利用 SSR 标记选择亲本品种，以在育种过程中保持遗传多样性（Naidoo et al. 2022）。该研究使用来自非洲和美洲大陆的 31 个基因型以及 8 对高度多态、产生 83 个等位基因的 SSR 引物，发现尽管基因型之间多样性很高，但遗传距离相对较低。聚类分析在一定程度上识别出三个反映地理来源和系谱的类群。研究提出了非洲来源和美洲来源两个杂种优势群。

== 栽培甘薯中部署的第三代平台

第三代分子标记（又称下一代或先进分子标记）是当前最先进的技术，标志着以远低于其他任何标记平台成本的基因分型为特征的重大进步。这些分子标记平台采用的技术包括 DNA 阵列（载玻片或塑料/玻璃微球）或 NGS。它们为需要高密度全基因组标记数据和等位基因剂量信息的应用，以及研究复杂性状和复杂基因组特征提供了更强的能力。

二倍体和少数多倍体生物率先受益于早期第三代标记平台，包括 1998 年开发的 SNP 阵列（Whitehead 研究所与 Affymetrix SNP 阵列/芯片；Pinkel et al. 1998）和基于 NGS 的基因分型（Baird et al. 2008；Balagué-Dobón et al. 2022；Elshire et al. 2011；Peterson et al. 2012）。然而，与其他大多数复杂多倍体一样，甘薯由于为小规模用户群体开发 SNP 阵列成本高昂，以及早期基于 NGS 的基因分型平台无法准确捕获等位基因剂量而滞后。起初，SNP 阵列判定等位基因剂量的能力有限，在多倍体中使用时，基因型判定通常仅限于同源多倍体（如马铃薯）的 2× 伪二倍体化基因型或异源多倍体（如小麦）的亚基因组特异二倍体基因型判定（Sun et al. 2020）。此后，FitTetra（Zych et al. 2019）和 ClusterCall（Schmitz Carley et al. 2017）等工具的开发使剂量判定成为可能，尽管其应用仅限于同源四倍体。

对于同源多倍体更高的倍性水平，superMASSA 的开发使得利用图形化贝叶斯模型进行 SNP 基因分型的剂量判定成为可能。然而，其应用仅限于双亲群体，因为需要孟德尔分离信息才能将基因型重新分类到适当的剂量类别（Serang et al. 2012）。虽然它能模拟所有剂量构型，但与第二代标记的早期方法类似：剂量判定是根据预期孟德尔分离进行插补或重新分配，而不是严格利用等位基因读长深度信息。由于早期第三代标记平台本身在准确定量等位基因剂量方面存在局限，这种做法是必要的。polyrad（Clark et al. 2019）和 updog（Gerard et al. 2018）软件提供了与 superMASSA 类似的功能，但通过利用多种特征更新先验，将剂量判定扩展到多样性面板和自然群体。polyrad 的功能包括群体结构、等位基因频率梯度建模、自交率（0 到 1）以及在参考基因组中具有已知物理图谱位置的标记的连锁不平衡；updog 的功能包括等位基因偏差、过度离散和测序错误。

虽然简化代表性测序（RRS）的出现使模式、非模式和欠研究作物的高通量基因分型大众化，但在第一代 RRS 方案（如 RADseq、GBS 和 ddRADseq）中，用其进行剂量判定的能力有限。这是因为等位基因读长深度比通常严重偏斜，且全基因组读长深度缺乏均匀性，导致大量位点读长深度低，不足以进行剂量判定。这些局限使得 superMASSA、polyrad 和 updog 等工具成为必需。在使用第一轮 RRS 方法的研究中，甘薯基因型判定通常基于 2× 伪二倍体化基因型判定而非 6× 剂量判定。使用 RRS 数据伪二倍体基因型的甘薯研究实例包括：利用 DArTseq 进行 GWAS、质量保证与控制以及基因组预测研究（Bararyenya et al. 2020；Gemenet et al. 2020a, 2020b）；以及利用 SLAF-seq 进行连锁/QTL 分析（Yan et al. 2022）。尽管用伪二倍体化基因型分析产生了有意义的结果，但这些研究中与 6× 剂量基因型判定的比较表明，使用剂量判定往往产生更优结果（Gemenet et al. 2020b）。其他研究也尝试使用这种第一轮 RRS 方法，取得了一定成效（表 4.2）。

剂量敏感的简化基因组测序（基于 qRRS 的基因分型）因其低成本且能定量测序等位基因以估计剂量，已成为多倍体中一种适用且稳健的策略。虽然实施定量简化代表性测序的 GBSpoly 和 OmeSeq-qRRS 方法已在甘薯中使用（da Silva et al. 2020；Gemenet et al. 2020b；Mollinari et al. 2020；Oloka et al. 2021；Wadl et al. 2018；Wu et al. 2018），基于多重 PCR 的方法也正在甘薯和其他多倍体作物中接受检验。GBSpoly 方案是对基于连接的 GBS 方案的改进，使用甲基化敏感（TseI；稀有切割）和甲基化不敏感（CviAII，频繁切割）限制性内切酶进行双酶切。为提高定量测序检测能力，OmeSeq-qRRS 文库构建方法采用等温扩增（而非连接方法），在用甲基化不敏感限制性内切酶（NsiI 和 NlaII）对基因组双酶切后将带条形码的接头掺入基因组片段。甲基化不敏感限制性内切酶消除了低甲基化和高甲基化序列的变异性，这些序列在不同组织类型间也有变化。与 GBSpoly-qRRS 相比，OmeSeq-qRRS 只需较少的 NGS 总读长即可达到相近的标记密度。此外，等温扩增分别减轻并消除了小基因组片段的连接偏差和嵌合连接。

基于 RRS/NGS 的基因分型比 SNP 阵列更适合多倍体，后者需要大量检测开发成本和准确的基因组序列数据与组装。较新的基于 NGS 的基因分型平台旨在定量测序位点同时保持等位基因比例，以更准确地估计剂量。因此，GATK、Freebayes 等工具利用基于单倍型的判定直接利用定量测序信息（即等位基因读长深度）进行基于剂量的变异检测。由于每个位点存在由独特等位基因各种组合产生的许多潜在基因型，基于剂量的变异检测在多倍体中面临更大挑战。测序读长无法区分相同的等位基因拷贝，尤其是在未与其他异质等位基因物理连锁时。此外，随着倍性增加，在特定读长深度下通过剂量判定确定等位基因拷贝数变得日益复杂。采用基于单倍型的策略，通过联合评估多个邻近等位基因（即单倍型）的组合，可提高基因分型准确性（Cooke et al. 2021）。

尽管多倍体变异检测工具假设基因组为同源多倍体，但甘薯研究常表明其为异源—同源多倍体，且甘薯种质之间可能存在大的结构变异（Wu et al. 2018）。为应对异源—同源多倍体性质，多倍体中的准确变异检测可受益于使用推定祖先供体的多个参考基因组以及单倍型解析的基因组组装（6 个甘薯单倍型组）。除对 _I. batatas_ 复合群中推定祖先（_I. trifida_、_I. triloba_ 和 _I. tabascana_）进行测序外，基于多个甘薯品种的单倍型解析基因组组装也可获取（http://sweetpotato.uga.edu）。变异检测流程 GBSapp（Bararyenya et al. 2020；Gemenet et al. 2020b；Wadl et al. 2018）旨在通过解决唯一比对到单倍型组或亚基因组、且在全部 6 个甘薯单倍型组或亚基因组中保守（利用推定祖先供体）的测序读长，来应对甘薯基因组的异源—同源多倍体性质。基于含有特定序列的同源基因数目对剂量建模，对异源—同源多倍体尤为重要，因为当前变异检测工具（包括基于单倍型的变异检测工具）会假设并错误地将基因型粗化为用户指定的剂量（即假设严格的同源多倍体）。在缺乏变异检测首选的高质量完整单倍型解析参考基因组组装时，GBSapp 流程可以使用已知的祖先。由于另一祖先供体的身份尚不确定，GBSapp 使用最近缘的二倍体祖先（_I. trifida_）和关系较远的二倍体（_I. triloba_）作为参考亚基因组。这确保了尽管后者存在演化分歧，在两个基因组中保守的序列很可能存在于六倍体甘薯及 batatas 物种复合群的其他物种中，因此剂量最可能为 6× 剂量。

#table-block("4.2", [使用第三代分子标记进行甘薯各种遗传分析的代表性文献], table(
  columns: (auto, 1.15fr, 1.85fr),
  stroke: 0.5pt + luma(150),
  align: (left + horizon, left + horizon, left + horizon),
  th[分子标记], th[应用], th[参考文献],
  td[ddRADseq], td[遗传连锁分析、GWAS], td[Shirasawa et al. (2017), Okada et al. (2019), Haque et al. (2020a), Haque et al. (2020b), Yamakawa et al. (2021), Obata et al. (2022)],
  td[DArTseq], td[GWAS、基因组预测、质量保证与控制], td[Bararyenya et al. (2020), Gemenet et al. (2020a, b)],
  td[WGS], td[遗传多样性、QTL-seq、GWAS、系统发育关系], td[Yamakawa et al. (2021), Munoz-Rodriguez et al. (2022), Wu et al. (2018), Xiao et al. (2023), Yan et al. (2024)],
  td[qRRS], td[遗传多样性、遗传连锁分析、基因组预测], td[Wadl et al. (2018), Wu et al. (2018), da Silva et al. (2020), Gemenet et al. (2020b), Mollinari et al. (2020), Oloka et al. (2021), Batista et al. (2022), Slonecki et al. (2023)],
  td[SLAF-seq], td[遗传连锁分析], td[Yan et al. (2022)],
))
#block(width: 92%, above: -0.4em, below: 0.9em)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #text(size: 8.4pt, fill: luma(70))[注：标记平台的性能基于其在甘薯及其野生近缘种中的使用情况；每种标记类型的性能按性能指标顺序列出。]
]

=== 第三代标记在甘薯与作物野生近缘种关系及遗传多样性研究中的应用

两项旨在了解甘薯起源与驯化的研究基于鸟枪法全基因组测序（Munoz-Rodriguez et al. 2022；Yan et al. 2024）。两项研究均证实 _I. trifida_ 是推定的祖先供体，六倍体甘薯是异源—同源多倍体，并试图鉴定推定的四倍体祖先供体。这些发现大大推进了对甘薯驯化的理解，并说明了变异检测及其他遗传分析应将甘薯建模为同源多倍体还是异源—同源多倍体。Munoz-Rodriguez et al.（2022）提出，原产于墨西哥的物种 _I. aequatoriensis_ 在六倍体甘薯的起源中发挥了直接作用，这也强调中美洲是甘薯的起源地。同样，Yan et al.（2024）也使用基于单倍型的系统发育分析（HPA）证实甘薯起源于二倍体和四倍体祖先之间的互交。

对两组美国农业部多样性面板（417 份和 604 份种质）使用 GBSpoly-qRRS 标记平台进行的遗传多样性分析得出相似结果（Slonecki et al. 2023；Wadl et al. 2018）。通过 STRUCTURE 和系统发育分析鉴定的类群与种质采集的地理位置相对应。来自太平洋岛屿和加勒比/中美洲的种质聚类紧密相邻，支持了关于太平洋岛屿种质起源于中美洲的早期研究。由北美种质组成的独特类群也聚类紧密相邻。

=== 第三代标记在遗传连锁分析中的应用

利用第三代标记构建的遗传连锁图谱通常以高密度标记数据集（即约 30,000 个标记）为特征。早期基于 NGS 的基因分型平台（ddRADseq 和 SLAF-seq）在连锁分析中仅限于使用单剂量和无效体标记（Shirasawa et al. 2017），而近期使用所有标记构型（包括低剂量和高剂量标记）的定量 NGS 基因分型标记（qRRS）则不然（Mollinari et al. 2020）。若干文献已将第三代标记用于 QTL 和全基因组分析（Bararyenya et al. 2020；da Silva et al. 2020；Gemenet et al. 2020c；Haque et al. 2020a；Haque et al. 2020b；Oloka et al. 2021）。

=== 第三代标记在基因组预测中的应用

用于甘薯基因组预测的第三代标记来自 DArTSeq 和 GBSpoly-qRRS 平台（Batista et al. 2022；Gemenet et al. 2020b）。在双亲群体（Beauregard × Tanzania，BT）中，使用 DArTSeq（伪二倍体化标记）和 GBSpoly-qRRS 对块根品质及产量相关性状进行基因组预测能力（PA）评估，结果显示利用等位基因剂量信息和基于 G 矩阵的加性效应的模型对大多数性状具有最佳 PA（Gemenet et al. 2020b）。

== 结论

直到 2018 年，甘薯在高通量第三代分子标记的使用上一直落后，因为 2018 年之前的方法在估计等位基因剂量方面能力有限。因此，甘薯对高通量且廉价的基因分型的需求推动了定量简化基因组测序（或 qRRS）的创新。甘薯中基于 NGS 的 RRS 和鸟枪法全基因组测序（WGS）数据的获得，促使人们为多倍体遗传学开发前沿的生物信息学和分析工具/流程，这些工具也正被应用于其他简单和复杂的多倍体。这些工具包括 GBSapp（Wadl et al. 2018）、MAPpoly（Mollinari et al. 2020）、QTLpoly（da Silva et al. 2020）、VIEWpoly（Taniguti et al. 2022）、基于单倍型的系统发育分析（Yan et al. 2024）、Ranbow（Moeinzadeh et al. 2020）和 ngsAssocPoly（Yamamoto et al. 2020）。足够灵敏、可定量等位基因剂量的分子标记平台的出现，正在为甘薯及其野生近缘种的各个研究领域注入新的活力。

*致谢*　本研究经费由比尔及梅琳达·盖茨基金会（OPP1052983 和 OPP1213329）通过甘薯改良基因组工具项目（GT4SP）和甘薯遗传进展与创新种苗系统项目（SweetGAINS）提供，并得到美国农业部国家食品与农业研究所特色作物研究计划（项目号 2021-51181-35865）的资助。作者声明无利益冲突。

#heading(level: 2, outlined: false, bookmarked: false)[参考文献]
#refs-wrap[
Austin DF (1988) The taxonomy, evolution and genetic diversity of sweet potatoes and related wild species. In: Gregory P (ed) Exploration, maintenance and utilization of sweet potato genetic resources. Report of the 1st sweet potato planning conference 1987, International Potato Center, Lima, Peru

Austin DF, De La Puente F (1991) Ipomoea tabascana, an endangered tropical species. Econ Bot 45:435. https://doi.org/10.1007/BF02887086

Baird NA, Etter PD, Atwood TS, Currey MC, Shiver AL, Lewis ZA, Selker EU, Cresko WA, Johnson EA (2008) Rapid SNP discovery and genetic mapping using sequenced RAD markers. PLoS ONE 3(10):e3376. https://doi.org/10.1371/journal.pone.0003376

Balagué-Dobón L, Cáceres A, González JR (2022) Fully exploiting SNP arrays: a systematic review on the tools to extract underlying genomic structure. Brief Bioinform 23(2). https://doi.org/10.1093/bib/bbac043

Bararyenya A, Olukolu BA, Tukamuhabwa P, Grüneberg WJ, Ekaya W, Low J, Ochwo-Ssemakula M, Odong TL, Talwana H, Badji A, Kyalo M, Nasser Y, Gemenet D, Kitavi M, Mwanga ROM (2020) Genome-wide association study identified candidate genes controlling continuous storage root formation and bulking in hexaploid sweetpotato. BMC Plant Biol 20(1). https://doi.org/10.1186/s12870-019-2217-9

Batista LG, Mello VH, Souza AP, Margarido GRA (2022) Genomic prediction with allele dosage information in highly polyploid species. Theor Appl Genet 135(2):723–739. https://doi.org/10.1007/s00122-021-03994-w

Cervantes-Flores JC, Yencho GC, Kriegner A, Pecota KV, Faulk MA, Mwanga ROM, Sosinski BR (2008) Development of a genetic linkage map and identification of homologous linkage groups in sweetpotato using multiple-dose AFLP markers. Mol Breeding 21(4):511–532. https://doi.org/10.1007/s11032-007-9150-6

Chang KY, Lo HF, Lai YC, Yao PJ, Lin KH, Hwang SY (2009) Identification of quantitative trait loci associated with yield-related traits in sweet potato (Ipomoea batatas). Bot Stud 50:43–55

Clark LV, Lipka AE, Sacks EJ (2019) polyRAD: genotype calling with uncertainty from sequencing data in polyploids and diploids. G3 (Bethesda) 9(3):663–673. https://doi.org/10.1534/g3.118.200913

Connolly AG, Godwin ID, Cooper M, DeLacy IH (1994) Interpretation of randomly amplified polymorphic DNA marker data for fingerprinting sweetpotato (Ipomoea batatas L.) genotypes. Theor Appl Genet 88:332–336. https://doi.org/10.1007/BF00223641

Cooke DP, Wedge DC, Lunter G (2021) A unified haplotype-based method for accurate and comprehensive variant calling. Nat Biotechnol 39(7):885–892. https://doi.org/10.1038/s41587-021-00861-3

da Silva PG, Gemenet DC, Mollinari M, Olukolu BA, Wood JC, Diaz F, Mosquera V, Gruneberg WJ, Khan A, Buell CR, Yencho GC, Zeng ZB (2020) Multiple QTL mapping in autopolyploids: a random-effect model approach with application in a hexaploid sweetpotato full-sib population. Genetics 215(3):579–595. https://doi.org/10.1534/genetics.120.303080

Elameen A, Larsen A, Fjellheim SS, Sundheim L, Msolla S, Masumba E, Rognli OA (2011) Phenotypic diversity of plant morphological and root descriptor traits within a sweet potato, Ipomoea batatas (L.) Lam., germplasm collection from Tanzania. Genet Resour Crop Evol 58:397–407. https://doi.org/10.1007/s10722-010-9585-1

Elshire RJ, Glaubitz JC, Sun Q, Poland JA, Kawamoto K, Buckler ES, Mitchell SE (2011) A robust, simple genotyping-by-sequencing (GBS) approach for high diversity species. PLoS ONE 6(5):e19379. https://doi.org/10.1371/journal.pone.0019379

Fajardo S, La Bonte DR, Jarret RL (2002) Identifying and selecting for genetic diversity in Papua New Guinea sweetpotato (L.) Lam. germplasm collected as botanical seed. Genet Resour Crop Evol 49(5):463–470. https://doi.org/10.1023/A:1020955911675

Gemenet DC, Lindqvist-Kreuze H, De Boeck B, Pereira GD, Mollinari M, Zeng ZB, Yencho GC, Campos H (2020b) Sequencing depth and genotype quality: accuracy and breeding operation considerations for genomic selection applications in autopolyploid crops. Theor Appl Genet 133(12):3345–3363. https://doi.org/10.1007/s00122-020-03673-2

Gemenet DC, Kitavi MN, David M, Ndege D, Ssali RT, Swanckaert J (2020a) Development of diagnostic SNP markers for quality assurance and control in sweetpotato [Ipomoea batatas (L.) Lam.] breeding programs. PLoS One 15(5):e0233828. https://doi.org/10.1371/journal.pone.0232173

Gemenet DC, Pereira GD, De Boeck B, Wood JC, Mollinari M, Olukolu BA, Diaz F, Mosquera V, Ssali RT, David M, Kitavi MN, Burgos G, Zum Felde T, Ghislain M, Carey E, Swanckaert J, Coin LJM, Fei Z, Hamilton JP, Yada B, Yencho GC, Zeng ZB, Mwanga ROM, Khan A, Gruneberg WJ, Buell CR (2020c) Quantitative trait loci and differential gene expression analyses reveal the genetic basis for negatively associated β-carotene and starch content in hexaploid sweetpotato [Ipomoea batatas (L.) Lam.]. Theoret Appl Genet 133(1):23–36. https://doi.org/10.1007/s00122-019-03437-7

Gerard D, Ferrao LFV, Garcia AAF, Stephens M (2018) Genotyping polyploids from messy sequencing data. Genetics 210(3):789–807. https://doi.org/10.1534/genetics.118.301468

Gichuki ST, Berenyi M, Zhang DP, Hermann M, Schmidt J, Glössl J, Burg K (2003) Genetic diversity in sweetpotato [Ipomoea batatas (L.) Lam.] in relationship to geographic sources as assessed with RAPD markers. Genet Resour Crop Evol 50(4):429–437. https://doi.org/10.1023/A:1023998522845

Grodzicker T, Williams J, Sharp P (1974) Physical mapping of temperature-sensitive mutations of adenovirus. Cold Spring Harbor Symp Quant Biol 34:439–446. https://doi.org/10.1101/sqb.1974.039.01.056

Haque E, Yamamoto E, Shirasawa K, Tabuchi H, Yoon UH, Isobe S, Tanaka M (2020b) Genetic analyses of anthocyanin content using polyploid GWAS followed by QTL detection in the sweetpotato (Ipomoea batatas L.) storage root. Plant Root 14:11–21. https://doi.org/10.3117/plantroot.14.11

Haque E, Tabuchi H, Monden Y, Suematsu K, Shirasawa K, Isobe S, Tanaka M (2020a) QTL analysis and GWAS of agronomic traits in sweetpotato (Ipomoea batatas L.) using genome wide SNPs. Breed Sci 70(3):283–291. https://doi.org/10.1270/jsbbs.19099

Huang JC, Sun M (2000) Genetic diversity and relationships of sweetpotato and its wild relatives in Ipomoea series Batatas (Convolvulaceae) as revealed by inter-simple sequence repeat (ISSR) and restriction analysis of chloroplast DNA. Theor Appl Genet 100:1050–1060. https://doi.org/10.1007/s001220051386

Huang J, Corke H, Sun M (2002) Highly polymorphic AFLP markers as a complementary tool to ITS sequences in assessing genetic diversity and phylogenetic relationships of sweetpotato (Ipomoea batatas (L.) Lam.) and its wild relatives. Genet Resour Crop Evol 49:541–550. https://doi.org/10.1023/A:1021290927362

Iwanaga M (1988) Use of wild germplasm for sweet potato breeding. In: Gregory P (ed) Exploration, maintenance, and utilization of sweet potato genetic resources. Report of the 1st sweet potato planning conference 1987, International Potato Center (CIP), Lima, Peru

Jarret RL, Gawe N, Whittemore A (1992) Phylogenetic relationships of the sweetpotato [Ipomoea batatas (L.) Lam.]. J Am Soc Hort Sci 117(4):633–637. https://doi.org/10.21273/JASHS.117.4.633

John H, Birnstiel M, Jones K (1969) RNA-DNA hybrids at the cytological level. Nature 223:582–587. https://doi.org/10.1038/223582a0

Jones A (1967) Should Nishiyama’s K123 (Ipomoea trifida) be designated I. batatas? Econ Bot 21:163–166. http://www.jstor.org/stable/4252862

Kim JH, Chung IK, Kim KM (2017) Construction of a genetic map using EST-SSR markers and QTL analysis of major agronomic characters in hexaploid sweet potato (Ipomoea batatas (L.) Lam). PLoS One 12:e0185073–9. https://doi.org/10.1371/journal.pone.0185073

Kriegner A, Cervantes JC, Burg K, Mwanga ROM, Zhang D (2003) A genetic linkage map of sweetpotato [Ipomoea batatas (L.) Lam.] based on AFLP markers. Mol Breed 11:169–185. https://doi.org/10.1023/A:1022870917230

Lee KJ, Lee GA, Lee JR, Sebastin R, Shin MJ, Cho GT, Hyun D (2019) Genetic diversity of sweet potato (L. Lam) germplasms collected worldwide using chloroplast SSR markers. Agron-Basel 9(11). https://doi.org/10.3390/agronomy9110752

Lewontin RC, Hubby JL (1966) A molecular approach to the study of genic heterozygosity in natural populations. II. Amount of variation and degree of heterozygosity in natural populations of Drosophila pseudoobscura. Genetics 54:595–609. https://doi.org/10.1093/genetics/54.2.595

Li AX, Liu Q, Wang Q, Zhang L, Zhai H, Liu S (2010) Construction of molecular linkage maps using SRAP markers in sweetpotato. Acta Agron Sin 36:1286–1295. https://doi.org/10.1016/S1875-2780(09)60065-1

Ma ZM, Gao WC, Liu LF, Liu MH, Zhao N, Han MK, Wang Z, Jiao WJ, Gao ZY, Hu YY, Liu QC (2020) Identification of QTL for resistance to root rot in sweetpotato ((L.) Lam) with SSR linkage maps. BMC Genom 21(1). https://doi.org/10.1186/s12864-020-06775-9

Maquia I, Muocha I, Naico A, Martins N, Gouveia M, Andrade I, Goulao LF, Ribeiro AI (2013) Molecular, morphological and agronomic characterization of the sweetpotato (Ipomoea batatas L.) germplasm collection from Mozambique: genotype selection for drought prone regions. South Afr J Bot 88:142–151. https://doi.org/10.1016/j.sajb.2013.07.008

McDonald JA, Austin DF (1990) Changes and additions in Ipomoea section Batatas (Convolvulaceae). Brittonia 42:116–120. https://doi.org/10.2307/2807625

Meng YS, Zheng CX, Li H, Li AX, Zhai H, Wang QM, He SZ, Zhao N, Zhang H, Gao SP, Liu QC (2021) Development of a high-density SSR genetic linkage map in sweet potato. Crop J 9(6):1367–1374. https://doi.org/10.1016/j.cj.2021.01.003

Meng YS, Zhao N, Li H, Zhai H, He SZ, Liu QC (2018) SSR fingerprinting of 203 sweetpotato (Ipomoea batatas (L.) Lam.) varieties. J Integr Agric 17(1):86–93. https://doi.org/10.1016/S2095-3119(17)61687-3

Moeinzadeh MH, Yang J, Muzychenko E, Gallone G, Heller D, Reinert K, Haas S, Vingron M (2020) Ranbow: a fast and accurate method for polyploid haplotype reconstruction. PLoS Comput Biol 16(5):e10078430. https://doi.org/10.1371/journal.pcbi.1007843

Mollinari M, Olukolu BA, Pereira GDS, Khan A, Gemenet D, Yencho GC, Zeng ZB (2020) Unraveling the hexaploid sweetpotato inheritance using ultra-dense multilocus mapping. G3 (Bethesda) 10(1):281–292. https://doi.org/10.1534/g3.119.400620

Munoz-Rodriguez P, Wells T, Wood JRI, Carruthers T, Anglin NL, Jarret RL, Scotland RW (2022) Discovery and characterization of sweetpotato’s closest tetraploid relative. New Phytol 234(4):1185–1194. https://doi.org/10.1111/nph.17991

Naidoo SIM, Laurie SM, Amelework AB, Shimelis H, Laing M (2022) Selection of sweetpotato parental genotypes using simple sequence repeat markers. Plants-Basel 11(14). https://doi.org/10.3390/plants11141802

Obata N, Tabuchi HT, Kurihara MK, Yamamoto EY, Shirasawa KS, Monden YM (2022) Mapping of nematode resistance in hexaploid sweetpotato using a next-generation sequencing-based association study. Front Plant Sci 13. https://doi.org/10.3389/fpls.2022.858747

Okada Y, Monden Y, Nokihara K, Shirasawa K, Isobe S, Tahara M (2019) Genome-wide association studies (GWAS) for yield and weevil resistance in sweet potato (Ipomoea batatas (L.) Lam). Plant Cell Rep 38(11):1383–1392. https://doi.org/10.1007/s00299-019-02445-7

Oloka BM, da Silva PG, Amankwaah VA, Mollinari M, Pecota KV, Yada B, Olukolu BA, Zeng ZB, Yencho GC (2021) Discovery of a major QTL for root-knot nematode (Meloidogyne incognita) resistance in cultivated sweetpotato (Ipomoea batatas). Theor Appl Genet 134(7):1945–1955. https://doi.org/10.1007/s00122-021-03797-z

Orjeda G, Freyre R, Iwanaga M (1990) Production of 2n pollen in diploid Ipomoea trifida, a putative wild ancestor of sweet potato. J Hered 81:462–467. https://doi.org/10.1093/oxfordjournals.jhered.a111026

Pardue ML, Gall JG (1969) Molecular hybridization of radioactive RNA to the DNA of cytological preparations. Proc Natl Acad Sci U S A 64:600–604. https://doi.org/10.1073/pnas.64.2.600

Peterson BK, Weber JN, Kay EH, Fisher HS, Hoekstra HE (2012) Double digest RADseq: an inexpensive method for de novo SNP discovery and genotyping in model and non-model species. PLoS ONE 7(5):e37135. https://doi.org/10.1371/journal.pone.0037135

Pinkel D, Segraves R, Sudar D, Clark S, Poole I, Kowbel D, Collins C, Kuo WL, Chen C, Zhai Y, Dairkee SH, Ljung BM, Gray JW, Albertson DG (1998) High resolution analysis of DNA copy number variation using comparative genomic hybridization to microarrays. Nat Genet 20:207–211

Reyes LM, Collins WW (1992) Genetic control of seven enzyme systems in Ipomoea species. J Am Soc Hort Sci 117(6):1000–1005. https://doi.org/10.21273/JASHS.117.6.1000

Ronaghi M, Karamohamed S, Pettersson B, Uhlén M, Nyrén P (1996) Real-time DNA sequencing using detection of pyrophosphate release. Anal Biochem 242(1):84–89. https://doi.org/10.1006/abio.1996.0432

Roullier C, Duputié A, Wennekes P, Benoit L, Bringas VMF, Rossel G, Tay D, McKey D, Lebot V (2013) Disentangling the origins of cultivated sweet potato ((L.) Lam.). PLoS One 8(5). https://doi.org/10.1371/journal.pone.0062707

Sagredo B, Hinrichsen P, López H, Cubillos A, Muñoz C (1998) Genetic variation of sweet potatoes (Ipomoea batatas L) cultivated in Chile determined by RAPDs. Euphytica 101(2):193–198. https://doi.org/10.1023/A:1018301009296

Saiki RK, Scharf S, Faloona F, Mullis KB, Horn GT, Erlich HA, Arnheim N (1985) Enzymatic amplification of beta-globin genomic sequences and restriction site analysis for diagnosis of sickle cell anemia. Science 230(4732):1350–1354. https://doi.org/10.1126/science.2999980

Samiyarsih S, Fitrianto N, Azizah E, Herawati W, Rochmatino (2020) Anatomical profile and genetic variability of sweet potato (Ipomoea batatas) cultivars in Banyumas, Central Java, based on RAPD markers. Biodiversitas 21(4):1755–1766. https://doi.org/10.13057/biodiv/d210460

Schlotterer C (2004) The evolution of molecular markers—just a matter of fashion? Nat Rev Genet 5(1):63–69. https://doi.org/10.1038/nrg1249

Schmitz Carley CA, Coombs JJ, Douches DS, Bethke PC, Palta JP, Novy RG, Endelman JB (2017) Automated tetraploid genotype calling by hierarchical clustering. Theor Appl Genet 130(4):717–726. https://doi.org/10.1007/s00122-016-2845-5

Serang O, Mollinari M, Garcia AA (2012) Efficient exact maximum a posteriori computation for bayesian SNP genotyping in polyploids. PLoS ONE 7(2):e30906. https://doi.org/10.1371/journal.pone.0030906

Shirasawa K, Tanaka M, Takahata Y, Ma DF, Cao QH, Liu QC, Zhai H, Kwak SS, Jeong JC, Yoon UH, Lee HU, Hirakawa H, Isobe S (2017) A high-density SNP genetic map consisting of a complete set of homologous groups in autohexaploid sweetpotato. Sci Rep 7:44207. https://doi.org/10.1038/srep44207

Slonecki TJ, Rutter WB, Olukolu BA, Yencho GC, Jackson DM, Wadl PA (2023) Genetic diversity, population structure, and selection of breeder germplasm subsets from the USDA sweetpotato collection. Front Plant Sci 13:1022555. https://doi.org/10.3389/fpls.2022.1022555

Soegiant A, Ardiarini NR, Sugiharto AN (2011) Genetic diversity of sweet potato (Ipomoea batatas L.) in East Java, Indonesia. J Agric Food Tech 1(9):179–183

Southern EM (1975) Detection of specific sequences among DNA fragments separated by gel electrophoresis. J Mol Biol 98(3):503–517. https://doi.org/10.1016/S0022-2836(75)80083-0

Sun X, Liu D, Zhang X, Li W, Liu H, Hong W, Jiang C, Guan N, Ma C, Zeng H, Xu C, Song J, Huang L, Wang C, Shi J, Wang R, Zheng X, Lu C, Wang X, Zheng H (2013) SLAF-seq: an efficient method of large-scale de novo SNP discovery and genotyping using high-throughput sequencing. PLoS ONE 8(3):e58700. https://doi.org/10.1371/journal.pone.0058700

Sun C, Dong Z, Zhao L, Ren Y, Zhang N, Chen F (2020) The Wheat 660K SNP array demonstrates great potential for marker-assisted selection in polyploid wheat. Plant Biotechnol J 18(6):1354–1360. https://doi.org/10.1111/pbi.13361

Taniguti CH, Gesteira GS, Lau J, Pereira GS, Zeng ZB, Byrne D, Riera-Lizarazu O, Mollinari M (2022) VIEWpoly: a visualization tool to integrate and explore results of polyploid genetic analysis. J Open Sour Softw 7(74):4242. https://doi.org/10.21105/joss.04242

Thompson PG, Hong LL, Ukoskit K, Zhu Z (1997) Genetic linkage of randomly amplified polymorphic DNA (RAPD) markers in sweetpotato. J Am Soc Hort Sci 122:79–82. https://doi.org/10.21273/JASHS.122.1.79

Tiselius AA (1937) New apparatus for electrophoretic analysis of colloidal mixtures. Trans Faraday Soc 33:524–531. https://doi.org/10.1039/tf9373300524

Veasey EA, Borges A, Rosa MS, Queiroz-Silva JR, Bressan EDA, Peroni N (2008) Genetic diversity in Brazilian sweet potato (Ipomoea batatas (L.) Lam., Solanales, Convolvulaceae) landraces assessed with microsatellite markers. Genet Molecul Biol 31(3):725–733. https://doi.org/10.1590/S1415-47572008000400020

Vos P, Hogers R, Bleeker M, Reijans M, van de Lee T, Hornes M, Frijters A, Pot J, Peleman J, Kuiper M et al (1995) AFLP: a new technique for DNA fingerprinting. Nucleic Acids Res 23(21):4407–4414. https://doi.org/10.1093/nar/23.21.4407

Wadl PA, Olukolu BA, Branham SE, Jarret RL, Yencho GC, Jackson DM (2018) Genetic diversity and population structure of the USDA sweetpotato germplasm collections using GBSpoly. Front Plant Sci 9:1166. https://doi.org/10.3389/fpls.2018.01166

Wang ZY, Fang BP, Chen JY, Zhang XJ, Luo ZX, Huang LF, Chen XL, Li YJ (2010) Assembly and characterization of root transcriptome using Illumina paired-end sequencing and development of cSSR markers in sweetpotato. BMC Genomics 11:1–14. https://doi.org/10.1186/1471-2164-11-726

Wang ZY, Li J, Luo ZX, Huang LF, Chen XL, Fang BP, Li YJ, Chen JY, Zhang XJ (2011) Characterization and development of EST-derived SSR markers in cultivated sweetpotato. BMC Plant Biol 11:1–9. https://doi.org/10.1186/1471-2229-11-139

Williams JG, Kubelik AR, Livak KJ, Rafalski JA, Tingey SV (1990) DNA polymorphisms amplified by arbitrary primers are useful as genetic markers. Nucleic Acids Res 18(22):6531–6535. https://doi.org/10.1093/nar/18.22.6531

Wu S, Lau KH, Cao Q, Hamilton JP, Sun H, Zhou C, Eserman L, Gemenet DC, Olukolu BA, Wang H, Crisovan E, Godden GT, Jiao C, Wang X, Kitavi M, Manrique-Carpintero N, Vaillancourt B, Wiegert-Rininger K, Yang X, Bao K, Schaff J, Kreuze J, Gruneberg W, Khan A, Ghislain M, Ma D, Jiang J, Mwanga ROM, Leebens-Mack J, Coin LJM, Yencho GC, Buell CR, Fei Z (2018) Genome sequences of two diploid wild relatives of cultivated sweetpotato reveal targets for genetic improvement. Nat Commun 9(1):4580. https://doi.org/10.1038/s41467-018-06983-8

Xiao S, Dai X, Zhao L, Zhou Z, Zhao L, Xu P, Gao B, Zhang A, Zhao D, Yuan R, Wang Y, Wang J, Li Q, Cao Q (2023) Resequencing of sweetpotato germplasm resources reveals key loci associated with multiple agronomic traits. Hortic Res 10(1):uhac234. https://doi.org/10.1093/hr/uhac234

Yada B, Tukamuhabwa P, Wajala B, Kim DJ, Skiton RA, Alajo BA, Mwanga ROM (2010) Characterization of Uganda sweet potato germplasm using fluorescence repeat markers. Horticult Sci 45(2):225–230. https://doi.org/10.21273/HORTSCI.45.2.225

Yamakawa H, Haque E, Tanaka M, Takagi H, Asano K, Shimosaka E, Akai K, Okamoto S, Katayama K, Tamiya S (2021) Polyploid QTL-seq towards rapid development of tightly linked DNA markers for potato and sweetpotato breeding through whole-genome resequencing. Plant Biotechnol J 19(10):2040–2051. https://doi.org/10.1111/pbi.13633

Yamamoto E, Shirasawa K, Kimura T, Monden Y, Tanaka M, Isobe S (2020) Genetic mapping in autohexaploid sweet potato with low-coverage NGS-based genotyping data. G3 10:2661–2670

Yan M, Li M, Wang Y, Wang X, Moeinzadeh MH, Quispe-Huamanquispe DG, Fan W, Fang Y, Wang Y, Nie H, Wang Z, Tanaka A, Heider B, Kreuze JF, Gheysen G, Wang H, Vingron M, Bock R, Yang J (2024) Haplotype-based phylogenetic analysis and population genomics uncover the origin and domestication of sweetpotato. Mol Plant 17(2):277–296. https://doi.org/10.1016/j.molp.2023.12.019

Yan H, Ma M, Ahmad MQ, Arisha MH, Tang W, Li C, Zhang Y, Kou M, Wang X, Gao R, Song W, Li Z, Li Q (2022) High-density single nucleotide polymorphisms genetic map construction and quantitative trait locus mapping of color-related traits of purple sweet potato [Ipomoea batatas (L.) Lam.]. Front Plant Sci 12:797041. https://doi.org/10.3389/fpls.2021.797041

Yu XX, Zhao N, Li H, Jie Q, Zhai H, He SZ, Li Q, Liu QC (2014) Identification of QTLs for starch content in sweetpotato (Ipomoea batatas (L.) Lam.). J Integr Agric 13(2):310–315. https://doi.org/10.1016/S2095-3119(13)60357-3

Zhang D, Ghislain M, Huamán Z, Golmirzaie A, Hijmans R (1998) RAPD variation in sweetpotato (Ipomoea batatas (L.) Lam) cultivars from South America and Papua New Guinea. Genet Resour Crop Evol 45:271–277. https://doi.org/10.1023/A:1008642707580

Zhang K, Wu Z, Tang D, Lv C, Luo K, Zhao Y, Liu X, Huang Y, Wang J (2016) Development and identification of SSR markers associated with starch properties and β-carotene content in the storage root of sweet potato (Ipomoea batatas L.). Front Plant Sci 7:1–21. https://doi.org/10.3389/fpls.2016.00223

Zhang DP, Cervantes J, Huamán Z, Carey E, Ghislain M (2000) Assessing genetic diversity of sweet potato (Ipomoea batatas (L.) Lam.) cultivars from tropical America using AFLP. Genet Resour Crop Evol 47(6):659–665. https://doi.org/10.1023/A:1026520507223

Zhang DP, Rossel G, Kriegner A, Hijmans R (2004) AFLP assessment of diversity in sweetpotato from Latin America and the Pacific region: Its implications on the dispersal of the crop. Genet Resour Crop Evol 51(2):115–120. https://doi.org/10.1023/B:GRES.0000020853.04508.a0

Zhao N, Yu XX, Jie Q, Li H, Li H, Hu J, Zhai H, He SZ, Liu QC (2013a) A genetic linkage map based on AFLP and SSR markers and mapping of QTL for dry-matter content in sweetpotato. Mol Breeding 32(4):807–820. https://doi.org/10.1007/s11032-013-9908-y

Zhao N, Zhai H, Yu XX, Liu ZS, He SZ, Li Q, Ma DF, Liu QC (2013b) Development of SRAP markers linked to a gene for stem nematode resistance in sweetpotato, (L.) Lam. J Integr Agric 12(3):414–419. https://doi.org/10.1016/S2095-3119(13)60241-5

Zheng CX, Jiang ZC, Meng YS, Yu J, Yang XS, Zhang H, Zhao N, He SZ, Gao SP, Zhai H, Liu QC (2023) Construction of a high-density SSR genetic linkage map and identification of QTL for storage-root yield and dry-matter content in sweetpotato. Crop J 11(3):963–967. https://doi.org/10.1016/j.cj.2022.11.003

Zietkiewicz E, Rafalski A, Labuda D (1994) Genome fingerprinting by simple sequence repeat (SSR)-anchored polymerase chain reaction amplification. Genomics 20(2):176–183. https://doi.org/10.1006/geno.1994.1151

Zych K, Gort G, Maliepaard CA, Jansen RC, Voorrips RE (2019) FitTetra 2.0—improved genotype calling for tetraploids with multiple populations and parental data support. BMC Bioinformatics 20(1):148. https://doi.org/10.1186/s12859-019-2703-y
]
