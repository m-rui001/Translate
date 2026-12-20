#import "../template.typ": *
#import "../figures.typ": *

#chapter("3.4", [古 DNA：遗传时间胶囊], en: "Ancient DNA: a genetic time capsule")
#lead[本章讨论古 DNA，以及古代基因组测序如何重塑我们对人类史前史的理解#footnote[古 DNA（aDNA）指从死后生物样本（通常是骨骼遗骸）中回收的 DNA 序列，可来自人类或其他物种。]。我们将描述古 DNA 如何推动研究人类史前史的范式转变，包括人类与尼安德特人关系、新古老型物种 Denisovans 的发现，以及研究世界各区域人类迁徙。虽然人类古 DNA 工作已多到无法全部覆盖，我们以欧洲史前史迷人复杂性作为案例研究收尾。]

#sec([人类古 DNA 简史])

回忆 1856 年德国尼安德谷采石场工人偶然发现一批骨头。这些尼安德特人遗骸约 4 万年前，是第一个被承认的古老型古人类。135 年后 1991 年，德国由遗传学家 Svante Pääbo 领导的研究团队开始检验其中一块骨碎片是否含有完整生物分子包括 DNA#footnote[关于 Pääbo 实验室古 DNA 工作综述，见 Pääbo S. *Neanderthal Man: In Search of Lost Genomes*；以及 Green RE, et al. *Science*. 2010。]。

当时从古代材料测序 DNA 已有一些早期成功。1984 年 Allan Wilson 实验室从博物馆斑驴（quagga，一种 1883 年灭绝的斑马样物种）标本获得 DNA。也有从其他相对近期博物馆标本如袋狼和新西兰恐鸟成功提取 DNA#footnote[关于早期古 DNA，见 Higuchi R, et al. *Nature*. 1984;312(5991):282-4；以及 Pääbo S. *Nature*. 1985;314(6008):369。]。

然而也越来越清楚古 DNA 研究需要极其谨慎。DNA 随时间降解，古代样本常含很少或没有剩余古 DNA。但除非极其小心，很容易用现代 DNA 污染样本。事实上这个发展中领域在 1990 年代初因高调但错误的报道而有些丢脸：声称从琥珀中困住数千万年的昆虫和植物甚至白垩纪恐龙骨头提取了 DNA#footnote[例如 Cano RJ, et al. *Science*. 1993；以及 Woodward SR, et al. *Science*. 1994。]。我们现在知道 DNA 极罕能存活超过数万年。

#fig("3.72", image("../figures/fig3.72.png", width: 52%), [已灭绝斑驴是 1984 年古 DNA 测序首次应用。这张 1870 年颇为凄婉的照片显示最后几只斑驴之一。], source: "Frederick York，公有领域")

但本案尼安德特标本初步检验很有希望，团队随后尝试 PCR 扩增线粒体 DNA 短片段。他们关注 mtDNA 原因与几年前走出非洲研究使用 mtDNA 相同：每个细胞拷贝数很高，且比基因组大多数核区域变异大得多。

经过六年工作，在一篇被国际媒体广泛报道的论文中，Pääbo 团队报告成功从这块骨头测序 mtDNA#footnote[Krings M, et al. Neandertal DNA sequences and the origin of modern humans. *Cell*. 1997;90(1):19-30。]。实验策略用 PCR 扩增 13 个重叠短 DNA 片段共 379 bp；扩增子克隆到质粒载体，用传统 Sanger 测序。

#fig("3.73", image("../figures/fig3.75.png", width: 60%), [首次尼安德特人测序（1997）。A. 从肱骨小片段获得 DNA。B. 简化系统发育树比较尼安德特人 mtDNA 与 986 条现代人类序列，显示尼安德特人 mtDNA 位于所有人类序列树之外。数字表示基于自举的分支顺序统计支持。], source: "修改自 Matthias Krings 等（1997）图 1、7a，经许可使用")

由于这些样本被研究者和博物馆工作人员处理超过 130 年，有人担心 PCR 可能扩增污染骨头的现代 DNA。为帮助解决，团队把另一块骨样本送到美国宾州州立大学合作者，他们能确认两个扩增子序列。以下是最初结果：

一个公众感兴趣的问题是尼安德特人是否可能与现代人类杂交，因为他们在欧洲和中东可能有接触。如果发生过，我们可用现代人类中与尼安德特人密切相关的单倍型检测#footnote[术语注：物种间基因流称渐渗（introgression），群体间基因流称混合（admixture）。人类和尼安德特人可视为分化群体或近缘物种，因此两术语依语境有些互换使用。]。#footnote[该序列与现代所有人类不同也是它不只是污染假象的关键证据。]

值得注意的是，尼安德特人序列与现代 mtDNA 比较显示它完全位于现代人类变异分布之外。这表明这个尼安德特个体 mtDNA 与对现代人类有贡献的任何谱系都不密切。这也与几年前观察人类 mtDNA 近期 MRCA#footnote[关于 mtDNA 近期共同祖先，见 Cann 等（1987）；Vigilant 等（1991）。]以及现代人类近期非洲起源新兴共识一致。

接下来十年从约十几个尼安德特人获得线粒体序列。结果支持第一篇论文主要结果：尼安德特人线粒体序列形成自己的支系，完全在人类线粒体树之外。基于此，领域许多人怀疑早期人类完全取代尼安德特人（约 3.5 万年前），完全没有从尼安德特人到人类的基因流。但也清楚仅凭基因组单个区域不能确定排除渐渗：如果 mtDNA 变异因某种原因不典型呢#footnote[如果渐渗仅涉及雄性尼安德特人，mtDNA 不会显示；或 mtDNA 选择清除也可能掩盖。]？最后现代人类中有深度分化序列例子暗示尼安德特人混合#footnote[例如 Zietkiewicz E, et al. *PNAS*. 2003；以及 Evans PD, et al. *PNAS*. 2006。]。

故事下一阶段由 2000 年代初出现的大规模并行测序巨大技术进步推动。第一代尼安德特人测序依赖目标区域 PCR 扩增和 Sanger 测序。但用新测序方法，可从单个 DNA 分子随机混合物开始，每个分子是测序起始模板——无需扩增特定序列。这开启基因组测序可能。

#fig("3.74", image("../figures/fig3.74.png", width: 54%), [克罗地亚 Vindija 洞穴。2010 年尼安德特人草图基因组来源。], source: "Tomislav Kranjcic，CC BY-SA 2.0")

与此同时 Pääbo 实验室一直在筛查尼安德特人骨头寻找合适样本。他们从克罗地亚 Vindija 洞穴一块骨头发现 DNA 保存异常好。2006 年第一项研究用新兴测序技术 454 Sequencing（现已停用）对散布核基因组共 1 MB DNA 鸟枪测序#footnote[Green RE, et al. Analysis of one million base pairs of Neanderthal DNA. *Nature*. 2006;444(7117):330-6。]。他们与加州联合基因组研究所测序专家 Eddy Rubin 实验室共享小片段。Rubin 实验室收集 65 kb 尼安德特序列数据（我的实验室分析了 Rubin 论文数据）#footnote[Noonan JP, et al. Sequencing and analysis of Neanderthal genomic DNA. *Science*. 2006;314(5802):1113-8。]。

起初这似乎是领域巨大进步，但很快清楚 Pääbo 数据集被现代 DNA 严重污染。相比 Rubin 数据，Pääbo 数据有更高比例长读段，长读段与现代人类分歧很低#footnote[长读段更可能是未降解现代污染 DNA，而不是古 DNA。]。这正是 DNA 污染预期模式：现代污染 DNA 降解较少，因而倾向富集在较长 DNA 片段中。

这次重大失误之后，人们重新强调实验室技术尽量减少污染，为首次成功古人类基因组测序奠基。

#fig("3.75", image("../figures/fig3.75.png", width: 50%), [Vindija 尼安德特人。不同个体骨碎片。从三块都回收了 DNA。], source: "Richard Green 等（2010）图 1a，经许可使用")

最终这项工作得到两项里程碑研究回报：2010 年论文报告 Vindija 低覆盖尼安德特人“草图”基因组，2014 年论文报告西伯利亚阿尔泰山高覆盖尼安德特人基因组#footnote[Green RE, et al. A draft sequence of the Neandertal genome. *Science*. 2010;328(5979):710-22；Prüfer K, et al. The complete genome sequence of a Neanderthal from the Altai Mountains. *Nature*. 2014;505(7481):43-9。]。2010 论文主要重磅结果是首次提供尼安德特人向现代人类基因流直接证据。我们现在知道所有非非洲人携带约 1.5%–2.0% 尼安德特人祖源。

同时这项工作带来惊人发现新古人类 Denisovans，是尼安德特人姐妹群。下面更详细涵盖这些主题。

#sec([古 DNA 作为研究人类史前史的工​​具])

从 2010 年代初开始也平行研究解剖学现代人类古 DNA——从目前最老人类数据约 4 万年#footnote[Nadin B, et al. Ancient DNA from a 40,000-year-old modern human. 见原书；以及 Fu Q, et al. *Nature*. 2014。]到过去几千年数千古代基因组。古 DNA 测序尤其高质量样本现已常规和高通量#footnote[David Reich 实验室整理数据库报告截至 2023 年 3 月超过 10 000 个古人类基因组数据：见原书链接。]。

这项工作带来对人类史前史的重大洞见。古 DNA 一个一贯主题是群体移动、混合和替换无处不在。古 DNA 数据兴起前，群体遗传学家假设近期群体历史相对简单模型：例如有稳定迁徙水平的不同群体。古 DNA 告诉我们现实几乎总是复杂得多。本章末尾讨论早期欧洲人古 DNA 作为例子。

下一节古 DNA 技术之后，我们更详细回到古 DNA 群体遗传学。

#sec([古 DNA 技术])

古 DNA 工作根本技术挑战是 DNA 随时间降解，因此感兴趣目标 DNA 越来越少，来自其他来源污染 DNA 越来越成问题。

#fig("3.76", image("../figures/fig3.76.png", width: 58%), [长毛猛犸象牙齿。基因组 DNA 从这些 130 万年前牙齿提取，采集于西伯利亚东北部。], source: "Tom van der Valk 等（2021）扩展图 1，经许可使用")

#subsec([DNA 降解])

随时间 DNA 经历片段化，断成越来越短片段直到太短无法测序或唯一比对到正确基因组位置。DNA 分子也积累单核苷酸错误，虽然数据分析通常可处理#footnote[古 DNA 损伤特征包括脱氨基导致 C→T/G→A 转换，尤其片段末端；现代方法用损伤模式区分古 DNA 和现代污染。]。

DNA 衰减速率使得从几千年内骨头获得 DNA 通常直接，但数万年样本越来越难。超过 10 万年保存极其罕见。

DNA 衰减速率也极大取决于气候：冷冻样本理想（但冷冻人类遗骸稀有）；否则寒冷干燥最好。不幸这意味着在世界上一些最有趣地区——尤其非洲和东南亚——约 1 万年以上 DNA 回收极其困难。

写作时最老古人类数据来自西班牙 Sima de los Huesos 43 万年前早期尼安德特人 DNA 有限回收#footnote[Meyer M, et al. *Nature*. 2016;531(7595):504-7。]。超出古人类，最老可信骨头 DNA 数据来自永冻土保存多种样本，当前记录是约 130 万年前猛犸象 DNA 和格陵兰约 200 万年前土壤提取物#footnote[van der Valk T, et al. Million-year-old DNA sheds light on the genomic history of mammoths. *Nature*. 2021；Kjær KH, et al. *Nature*. 2022。]。

#subsec([微生物 DNA])

下一主要挑战是大多数古代样本大量渗入微生物 DNA——尤其生活在骨头中或从相邻有机物渗入的细菌和真菌。保存良好样本可能超过 50% 内源（即人类）DNA，但保存差样本可能少于 1% 存活古人类 DNA。

微生物 DNA 不太可能混淆分析，因为序列读段应不会比对到人类基因组，但如果 99% 读段无用测序会非常昂贵#footnote[对稀有珍贵样本仍可能值得。]。

#fig("3.77", image("../figures/fig3.77.png", width: 56%), [古 DNA 洁净室工作。], source: "图由 Ron Pinhasi 善意提供，CC BY 4")

#subsec([现代人类 DNA 污染])

古 DNA 研究另一严重挑战是来自其他来源人类 DNA 污染可能——例如任何处理骨头的人，或同一实验室处理其他样本交叉污染。虽然容易排除微生物 DNA 读段（不匹配人类基因组），排除人类污染难得多。

因此古 DNA 领域发展严格减少污染规程。研究者处理古代材料时戴手套口罩，样本处理在专门古 DNA 洁净室进行。骨头本身先用紫外线或化学处理去表面 DNA，然后钻孔从内部提取 DNA。作为提取古 DNA 和准备测序规程一部分，每个 DNA 片段附上样本特异 DNA 条形码。这意味着任何后续污染——例如测序中心——可从数据分析排除。

#subsec([古 DNA 工作流程])

尽管有挑战，实验室规程已改进到古 DNA 工作日益常规（除最降解样本）。污染通过洁净技术和上述数据分析检查组合控制。因此污染现在是可管理陷阱，而非早期领域生存威胁。

典型鸟枪测序流程：在洁净室提取 DNA 建立 DNA 片段文库（红线表示附加每个 DNA 片段的短 DNA 条形码标识样本；加条形码后工作流可离开洁净室），然后建库、测序、去条形码、比对到参考基因组并进行古 DNA 特征损伤分析。

#fig("3.78", image("../figures/fig3.78.png", width: 86%), [简化古 DNA 工作流程。顶行显示洁净室 DNA 提取创建 DNA 片段文库。红线表示附加每个 DNA 片段的短 DNA 条形码标识样本。一旦就位工作流可移出洁净室。])

#sec([古老型渐渗])

首次古 DNA 研究之前，几十年来已知尼安德特人可能与解剖学现代人类在欧洲和中东重叠。这提出他们是否杂交问题，若杂交我们基因组是否仍携带尼安德特 DNA？

如上讨论尼安德特 mtDNA 完全位于人类线粒体变异分布之外；似乎反对渐渗可能。但无法知道基因组其余部分是否如此。所以 2010 年获得首个尼安德特基因组草图后，Pääbo 团队重新审视尼安德特–人类渐渗问题。

#keybox([可选方框：检验渐渗的 D 统计量])[
  首个尼安德特草图基因组提出分析挑战：假设有来自特定群体单基因组序列，如何判断该群体是否向其他相关群体贡献遗传物质？一个挑战是希望检验对人口历史复杂性鲁棒——例如群体间关系、瓶颈、扩张等。

  2010 年 Nick Patterson、David Reich、Monty Slatkin 及同事发展优雅检验，对大多数人口复杂性鲁棒#footnote[Patterson N, et al. Ancient admixture in human history. *Genetics*. 2012;192(3):1065-93；以及 Green RE, et al. *Science*. 2010;328(5979):710-22 补充。]。该检验产生称为 *D 统计量*或 ABBA-BABA 统计量；也可看作第 3.2 章 F 检验类型，但用每群体单个单倍体样本且动机不同。

  设置：从现代非洲人和现代欧洲人各选一个基因组（实践中多数基因组数据二倍体，杂合位点随机选一个等位基因#footnote[实践中常随机抽一条单倍型或用伪单倍体。]）。还包括尼安德特人和黑猩猩基因组。选满足以下条件位点：
  #blist([
    非洲基因组等位基因不同于欧洲基因组对应位点；
  ], [
    这两个等位基因中一个匹配黑猩猩（标 A），另一个匹配尼安德特人（标 B）。给出两种可能配置 ABBA 或 BABA。
  ])

  然后全基因组计数落入 ABBA 或 BABA 的位点数，记 \#ABBA、\#BABA，定义 D 统计量：

  $ D = ("#ABBA" - "#BABA") / ("#ABBA" + "#BABA"). quad (3.1) $

  在无渐渗零假设下，非洲人与欧洲人相对于尼安德特人对称，应等速率匹配尼安德特人（$D approx 0$）。该预测不依赖每群体内人口历史细节#footnote[该性质类似 $F_4$ 检验对称性；人口统计细节在零假设下约掉。]。但若有向欧洲人渐渗，欧洲人应更高比例匹配尼安德特人（$D > 0$）。

  为理解为何有效且不依赖人口统计，画产生数据的合并家系图有帮助。仅某些合并拓扑在无渐渗时产生 ABBA/BABA；对称性使两者等速率，无论细节#footnote[拓扑 D 和 E 产生 ABBA/BABA；对称性保证期望相等。]。渐渗事件可产生额外 BABA 位点。

  总结：无尼安德特人与欧洲人基因流零假设下预期 $D=0$；有基因流预期 $D>0$。

  最后技术问题显著性检验。不能把所有 SNP 独立，因为附近 SNP 因 LD 相关。标准方案用块 jackknife 技术计算标准误，把基因组兆碱基块作为独立 $D$ 估计#footnote[块 jackknife 处理 LD：Patterson 等（2012）。]。
]

2010 年这个检验产生惊人结果：尼安德特人向现代人类贡献遗传物质！下表是第一篇论文 D 统计量：

#tab("3.1", {
  set text(size: 9.2pt)
  table(
    columns: (auto, auto, auto),
    column-gutter: 1.2em,
    row-gutter: 0.32em,
    align: (left + horizon, left + horizon, right + horizon),
    stroke: (x, y) => if y > 0 { (top: 0.3pt + luma(205)) },
    table.header([*群体 1*], [*群体 2*], [*$D times 100$*]),
    [Yoruba], [French], [4.6],
    [Yoruba], [Han], [5.3],
    [Yoruba], [Papuan], [4.2],
    [Yoruba], [San], [$-0.1$],
    [French], [Han], [0.9],
    [French], [Papuan], [0.0],
  )
}, [不同群体对与尼安德特人的 D 统计量。非洲人与非非洲人比较高显著（所有检验标准误约 0.5）。其他比较（非洲人之间或非非洲人之间）统计不显著。], source: "Green 等（2010）表 S48")

如你所见，检验显示几个非非洲群体 $D$ 正值（都高度显著 > 0）#footnote[现在古老型渐渗事实众所周知，可能很难体会 2010 年这个结果多么有影响——真正重塑人们对人类遗传变异理解。]。

许多团队后续工作估计所有非非洲群体约 1.5–2% 尼安德特人祖源#footnote[关于非非洲人尼安德特人祖源比例估计，见 Prüfer 等（2014）；Sankararaman 等（2014）。]。相反撒哈拉以南非洲群体尼安德特人祖源很低，可能因过去几千年从欧亚回迁非洲#footnote[非洲人少量尼安德特人祖源可能来自欧亚回迁；见 Pickrell 等（2014）。]。

主要渐渗发生在哪里？这些分析立即跳出一个令人惊讶特征：2010 论文之前，我们预期若尼安德特人渐渗发生，主要进入欧洲人和其他西欧亚人。如果尼安德特人主要在西北欧亚，为什么向所有非非洲人贡献非常相似量？

如果尼安德特人在产生所有非非洲人的奠基群体开始全球扩散前向其贡献遗传物质，就可解释。写作时从现有遗传数据无法告诉这发生在哪里：遗传学可对群体关系非常有信息，但鉴于早期人类移动性，遗传数据不太能告诉我们祖先住在哪里。然而最自然假说混合发生在中东。我们知道尼安德特人和早期现代人类约在正确时间框架出现在该区域#footnote[关于中东早期现代人类和尼安德特人共存，见 Green 等（2010）；以及 Harvati K. 等。]，作为所有非非洲人源地点地理上合理#footnote[可能发生地地图见 Figure 3.59。]。希望未来正确时间地点古 DNA 解决。

#subsec([给尼安德特人与人类混合定年])

回忆第 3.2 章两群体混合后产生长程 LD（混合 LD）。随时间重组把混合染色体打碎成越来越小片段。可预测混合后 $t$ 代渗入块平均大小 $100\/t$ cM#footnote[记住渗入块随时间被重组削减；用此逻辑给混合事件定年见 Figure 3.25、3.27。]。

2016 年 Priya Moorjani 及同事实现类似方法（修改用于古基因组）估计人类–尼安德特人混合时间#footnote[Moorjani P, et al. A genetic method for dating ancient genomes provides a direct estimate of human generation interval in the last 45,000 years. *PNAS*. 2016;113(20):5652-7。]。他们测量现代人类及不同日期古人类样本混合 LD 衰减。

现代人（CEU）衰减曲线指示混合时间约 4.7 万年前。2.4 万年前西伯利亚标本（Mal'ta）衰减曲线平得多——预期因为它更接近原始混合事件。把 Mal'ta 年龄与推断 Mal'ta 与尼安德特人混合间时间（2.2 万年）相加，得到非常接近 CEU 日期的估计。

#fig("3.83", image("../figures/fig3.83.png", width: 78%), [尼安德特人混合 LD 衰减。图中显示现代欧洲人（CEU）和南西伯利亚早期人类标本 Mal'ta（碳定年 2.4 万年前）混合 LD 衰减。作者用现代 CEU 基因组估计混合时间 4.7 万年前，Mal'ta 基因组 2.2 万年前（结合 Mal'ta 年龄与 CEU 一致）。], source: "修改自 Priya Moorjani 等（2016）图 1b")

本文分析一起表明尼安德特人渐渗入解剖学现代人类约 4.5–5 万年前。这个日期非常重要含义：鉴于所有现今非非洲群体从这个渐渗事件继承尼安德特人祖源，这意味着主要走出非洲大迁徙不可能在此日期前开始全球扩散。化石证据知人类远早于此到达欧亚#footnote[早期现代人类化石在欧亚约 10 万年前；见 Harvati 等（2019）。]，但混合数据意味着早期人类扩张必须被 5 万年后这次扩张很大程度上或完全取代。

#subsec([直接观察尼安德特人混血！])

我们对古代混合所知大多来自数万年前事件统计信号。但两件非凡化石提供混合直接证据。

第一件是罗马尼亚人类下颌骨称 Oase 1，约 4 万年前。该个体约 6–9% 尼安德特人祖源——远高于现代人类。最引人注目的是大部分尼安德特人祖源包含在 3 个各超过 50 cM 的块中。这意味着近期尼安德特人祖先，在过去 4–6 代内#footnote[Fu Q, et al. An early modern human from Romania with a recent Neanderthal ancestor. *Nature*. 2015;524(7564):216-9。]。

#fig("3.84", image("../figures/fig3.84.png", width: 46%), [罗马尼亚约 4 万年前 Oase 1 人类下颌骨，有近期尼安德特人祖先。], source: "Eric Trinkaus 等（2003），经许可使用")

更惊人者是 Denisova 洞穴非凡骨碎片。Denisova 洞穴在尼安德特人分布范围东缘、Denisovans 分布范围西缘，洞中发现两物种遗骸跨越数万年。但长期不清楚两古人类是否实际同时在那里。

这个问题 2018 年幸运发现 Denisova 洞穴约 9 万年前女性骨碎片解决#footnote[Slon V, et al. The genome of the offspring of a Neanderthal mother and a Denisovan father. *Nature*. 2018;561(7721):113-6。]。值得注意的是这个女孩昵称“Denny”，母亲是尼安德特人父亲是 Denisovan。我们通常预期分化群体间 F1 杂种稀有，但这个杂种在最早测序的少数 Denisovan 基因组内发现。不清楚只是极其幸运发现还是杂种比预期常见。物种杂种常有生育力降低，但此例无法知道她是否完全可育。

#subsec([Denisovan 渐渗])

鉴于尼安德特人向现代人类基因流证据，立即有趣地问 Denisovans 是否也向人类贡献基因。

对尼安德特人渐渗，主要惊喜是它在所有非非洲人中相当均匀#footnote[尼安德特人祖源在所有非非洲人中约 2%，反映 5 万年前出非洲前单次混合。]。相反 Denisovan 渐渗地理集中，但起初在世界一个看似无意义地区#footnote[Denisovan 渐渗分布见 Reich D, et al. *Nature*. 2010;468(7327):1053-60；以及 Mallick 等（2016）。]：

#tab("3.2", {
  set text(size: 9.0pt)
  table(
    columns: (1fr, auto, auto),
    column-gutter: 1.0em,
    row-gutter: 0.28em,
    align: (left + horizon, right + horizon, right + horizon),
    stroke: (x, y) => if y > 0 { (top: 0.3pt + luma(205)) },
    table.header([*群体*], [*尼安德特人（%）*], [*Denisovan（%）*]),
    [Papuan], [2.4], [5.0],
    [Bougainvillean], [2.5], [4.3],
    [Tibetan], [1.9], [0.5],
    [Mongol], [2.4], [0.4],
    [Han], [2.5], [0.4],
    [Karitiana], [2.0], [0.4],
    [French], [1.9], [0.1],
    [Palestinian], [1.7], [0.1],
    [Tajikistan], [1.9], [0.1],
  )
}, [代表性非非洲群体古老型祖源比例，按 Denisovan 排序。尼安德特人渐渗相对均匀，Denisovan 渐渗高度集中在大洋洲，较小程度东亚。Papuan、Bougainvillean 来自巴布亚新几内亚岛屿；Tibetan、Mongol、Han 东亚；Karitiana 来自亚马逊，携带班贝林迁徙东亚祖源。French/Palestinian/Tajikistan Denisovan 估计不显著。], source: "Mallick 等（2016）补充表 1")

如上表所示，Denisovan 祖源在大洋洲（巴布亚新几内亚及附近岛屿）高水平发现，较小程度在东亚#footnote[Denisovan 祖源分布：Reich 等（2010）；Mallick 等（2016）。]。Denisovan 祖源也被这些群体带入太平洋岛民和美洲原住民。

那么为什么一个仅知于南西伯利亚阿尔泰山的古人类主要渐渗入大洋洲群体？首先提示 Denisovans 必定分布范围广，尽管直到 2010 才被发现。

但大洋洲人祖先在哪里遇到 Denisovans？在最初向东扩张期间在中亚或南亚相遇？还是 Denisovans 自己到达大洋洲？

为解决，几个团队开发方法识别现代群体中 Denisovan 祖源块#footnote[例如 Jacobs GS, et al. Multiple deeply divergent Denisovan ancestries in Papuans. *Cell*. 2019;177(4):1010-21；以及 Browning SR, et al. *PLoS Genetics*. 2018。]。下图中 Guy Jacobs 及同事在 Papuans、东亚人和西伯利亚人中识别 Denisovan 样块。他们按长度（告诉我们何时进入人类）和其与西伯利亚 Denisovan 基因组序列分歧刻画每块。

这项工作揭示 Denisovan 混合迷人复杂性：至少三次主要混合事件来自三个深度分化 Denisovan 谱系。一次混合事件在东亚人发现，与西伯利亚 Denisovan 密切相关。另两次只在 Papuans 发现，表明存在两个额外未知 Denisovan 谱系。作者估计它们与西伯利亚 Denisovans 约 30 万年前深度分化！

#fig("3.85", image("../figures/fig3.85.png", width: 82%), [渐渗片段与阿尔泰 Denisovan 的分歧。每图 x 轴显示 Denisovan 渐渗块与阿尔泰 Denisovan 分歧（x 轴按人–Denisovan 分歧缩放）。y 轴对应至少指示大小的混合片段（东亚人大块更少）。色标指示每行最常见分歧水平：红最高，白中等。小块分歧估计噪声更大，因此信号在大尺寸最清晰。], source: "Guy Jacobs 等（2019）图 3，经许可使用")

这一发现——深度分化 Denisovan 谱系与大洋洲人祖先杂交，但未与其他已知人类群体——强烈提示这些 Denisovan 谱系本身已到达大洋洲。

总之结果提示至少三个分化 Denisovan 谱系：一个在中/东亚（由西伯利亚基因组代表），两个在东南亚岛屿，与现代 Papuans 和 Melanesians 祖先混合。我们还没有东南亚 Denisovans 实物证据，但确实知道其他古人类 *floresiensis* 和 *luzonensis* 已成功到达印度尼西亚和菲律宾岛屿。

#sec([寻找 Denisovans 实物遗骸])

到故事这一点（约 2020 年），数据呈现一点难题。古代 Denisovans 仅知于西伯利亚单一洞穴，但现代人类 Denisovan 渐渗分析显示他们必定分布广泛。

#fig("3.86", image("../figures/fig3.86.png", width: 58%), [白人崖溶洞（Baishiya Karst Cave）。这座海拔 3200 米藏传佛教圣地直到约 6 万年前是 Denisovans 家园。], source: "Dongju Zhang，CC BY-SA 4.0")

但 Denisova 洞穴实物遗骸非常有限——一根手指、一些骨碎片、一些牙齿，因此对 Denisovans 长相毫无概念。留下关键问题：我们在 Denisova 洞穴之外其他地方有 Denisovans 直接实物证据吗？不知道长相如何知道？

故事下一章来自中国甘肃青藏高原边缘一个洞穴。1980 年一位藏族佛教僧侣用洞穴作圣地时发现一块形态非常不寻常的下颌骨。骨头送到兰州大学，在盒子里放了很多年。近三十年后引起兰州两位科学家 Fahu Chen 和 Dongju Zhang 注意#footnote[Chen F, et al. A late Middle Pleistocene Denisovan mandible from the Tibetan Plateau. *Nature*. 2019;569(7756):409-12。]。放射性测年表明颌骨（现称“夏河下颌骨”）约 16 万年——暗示来自古老型古人类。作者尝试 DNA 测序失败。

#fig("3.87", image("../figures/fig3.87.png", width: 54%), [青藏高原夏河下颌骨。值得注意的是蛋白质测序提示 Denisovan 起源——提供西伯利亚 Denisova 洞穴之外首个 Denisovans 实物遗骸。], source: "Dongju Zhang，CC BY-SA 4.0")

但他们确实发现降解古蛋白质证据。应用质谱，他们能从六个胶原基因获得肽序列（胶原是骨中主要结构蛋白）。该技术相比 DNA 测序极其有限，但他们鉴定出一个氨基酸变异，夏河下颌骨携带匹配 Denisovan 基因组的衍生等位基因，而可用尼安德特序列和现代基因组都携带祖先等位基因#footnote[古蛋白质组学：Welker F, et al. *PNAS*. 2020；胶原蛋白比 DNA 更持久。]。鉴于尼安德特人与 Denisovans 共享多态性可能，这不是下颌骨是 Denisovan 的确定证据——但至少有提示性#footnote[作者还分析牙釉质蛋白和形态学支持 Denisovan 归属。]。

虽然下颌骨没有存活 DNA，后续研究用洞穴层沉积物测序寻找 DNA#footnote[Zhang D, et al. Denisovan DNA in Late Pleistocene sediments from Baishiya Karst Cave on the Tibetan Plateau. *Science*. 2020;370(6516):584-7。]。中国考古团队获准在洞穴工作，但只在夜间和冬季以避免打扰僧侣。他们从八个不同深度和年龄考古层采集沉积物样本。DNA 测序揭示洞穴广泛哺乳动物多样性，包括已灭绝犀牛和鬣狗。他们也鉴定洞穴中古人类 DNA。

排除可能现代人类污染后，他们在两个不同层发现清晰 Denisovan 线粒体 DNA 信号，分别约 10 万年和 6 万年。在下图中，两个 Bai shiya 层 mtDNA 与先前 Denisovan 序列聚类：

#fig("3.88", image("../figures/fig3.88.png", width: 70%), [Baishiya mtDNA 与 Denisovans 聚类。系统发育树显示从洞穴沉积物回收 mtDNA 与 Denisova 洞穴 Denisovan mtDNA 密切关系。Sima（拥有 Denisovan 样 mtDNA 的早期尼安德特祖先）用作外群。], source: "Dongju Zhang 等（2020）图 4c，经许可使用")

蛋白质数据结合洞穴 Denisovan 存在确定证据，强烈提示夏河下颌骨是西伯利亚 Denisova 洞穴之外首个鉴定 Denisovan 化石。

接着 2021 年报道中国东北哈尔滨一个估计至少 15 万年巨大古头骨。称哈尔滨头骨，昵称“龙人”，有大颅容量和古老现代混合特征。重要的是它与其他约同期中国化石共有特征，最显著是可能匹配夏河下颌骨某些方面#footnote[Ni X, et al. Massive cranium from Harbin in northeastern China establishes a new Middle Pleistocene human lineage. *The Innovation*. 2021;2(3):100130。]。因此诱人地提示所有这些东亚遗骸是 Denisovans 实物表现#footnote[把哈尔滨头骨归入 Denisovan 谱系是暂定，需古 DNA 或蛋白质确认。]。显示推定 Denisovan 遗骸位置地图见 Figure 3.54。

总之，虽然 Denisovans 最初从西伯利亚指骨碎片检测到，这根手指代表一个多样古人类支系，分布范围巨大从西伯利亚到西藏、中国东北、南到东南亚岛屿。

#fig("3.89", image("../figures/fig3.89.png", width: 50%), [哈尔滨头骨，约 15 万年前来自中国东北，是暂定归入 Denisovan 谱系的中国化石之一。], source: "Xijun Ni 等（2020）图 2a，CC BY-NC-ND 4.0")

#sec([尼安德特人与 Denisovans 的群体遗传学])

除这些尼安德特和 Denisovan 群体及人类混合发现外，古基因组揭示另一个惊喜。

拿到首批古基因组后，很自然看遗传变异基本性质包括杂合度，即单基因组中杂合位点比例。

#fig("3.90", image("../figures/fig3.90.png", width: 44%), [回忆杂合度衡量两个单倍体基因组对应位置不同位点比例。理想模型下期望杂合度 $H = 4N_e mu$。见第 1.3 和 2.1 章。])

回忆你基因组中根据祖源大约每 1–2 kb 一个杂合位点——等价每 10 kb 约 5–10 个杂合位点。尼安德特人和 Denisovans 分析显示它们变异少得多，每 10 kb 仅 2 个杂合位点：

#tab("3.3", {
  set text(size: 9.2pt)
  table(
    columns: (1fr, auto),
    column-gutter: 1.2em,
    row-gutter: 0.3em,
    align: (left + horizon, right + horizon),
    stroke: (x, y) => if y > 0 { (top: 0.3pt + luma(205)) },
    table.header([*群体*], [*每 10 kb 杂合 SNP*]),
    [San], [10.5],
    [Yoruba], [10.1],
    [French], [7.7],
    [Han], [7.4],
    [Papuan], [6.3],
    [Karitiana], [5.8],
    [Neanderthal], [2.1],
    [Denisovan], [1.9],
  )
}, [古人类低杂合度。表中显示代表性基因组杂合位点平均密度。估计排除近交导致的纯合长片段。Karitiana 是亚马逊西部小原住民群体。], source: "Prüfer 等（2014）表 S9.1")

换言之古人类遗传多样性只有变异最少的现代人类约三分之一！事实上尽管地理范围巨大，尼安德特人和 Denisovans 遗传多样性低于几乎所有已知其他物种，类似狼獾和猞猁等极稀少哺乳动物#footnote[关于古人类低多样性，见 Prüfer 等（2014）；以及 Green 等（2010）。]。

此外 PSMC 分析#footnote[回忆 PSMC 用单基因组杂合位点分布估计过去群体大小（第 3.3 章）。]显示尼安德特人和 Denisovans 在灭绝前数十万年有效群体大小低：

#fig("3.91", image("../figures/fig3.91.png", width: 76%), [古人类与现代群体 PSMC 指示尼安德特人和 Denisovans 相比 11 个多样现代群体长期群体大小降低。尼安德特和 Denisovan 线从估计样本年龄开始。时间尺度为距今年，已修改反映现代突变率估计。], source: "修改自 Kay Prüfer 等（2014）图 4，经许可使用")

总之尼安德特人和 Denisovans 极长时间有效群体大小很小。鉴于地理范围巨大，这意味着群体密度很低——可能生活在小的分散群体中。低群体大小可能帮助解释为什么这些群体最终在与现代人类生态竞争或冲突中灭绝。

#sec([对古 DNA 的正向与负向选择])

迄今关注尼安德特人/Denisovan 渐渗现代人类全基因组平均模式。适合人口和群体历史问题。

但我们看到人类与古人类混合块功能差异吗？选择作用于古人类等位基因吗？答案是响亮的肯定#footnote[主要选择信号针对古 DNA，尽管有有限例子特定古等位基因受正选择。]！

首先关键结果来自 2014 和 2016 年 Sriram Sankararaman 及同事工作，显示引人注目结果：尼安德特人和 Denisovan 祖源在基因和其他功能元件附近系统性耗竭#footnote[Sankararaman S, et al. The genomic landscape of Neanderthal ancestry in present-day humans. *Nature*. 2014;507(7496):354-7；以及 Sankararaman S, et al. The combined landscape of Denisovan and Neanderthal ancestry in present-day humans. *Current Biology*. 2016;26(9):1241-7。]，#footnote[类似耗竭也在古人类基因组中观察到。]。

为显示这点，他们用 *B 统计量*衡量任意给定位点周围功能 DNA 元件局部密度#footnote[我们在第 2.7 章讨论背景选择时遇到 $B$；见 Figure 2.123。]，#footnote[低 $B$ 表示高功能密度；McVicker 等（2009）定义。]。下图中基因组分 5 个 $B$ 箱。如你所见平均尼安德特人祖源比例在 Bin 1（功能序列密度最高）远低于 Bin 5（密度最低）：

#fig("3.92", image("../figures/fig3.92.png", width: 70%), [尼安德特人祖源从功能区域耗竭。图中显示欧洲人（红）和东亚人（蓝）平均尼安德特人祖源随 McVicker $B$ 变化。], source: "修改自 Sriram Sankararaman 等（2014）图 2，经许可使用")

这与中性模型预测形成鲜明对比，因为中性下预期尼安德特人祖源均匀分布基因组，不管功能元件。相反若把低功能密度区域（Bin 5）近似中性基线，这意味着选择必定已从功能区域清除古人类祖源。

为什么清除？两个主要模型#footnote[两个模型都可能贡献，但还未能很好把握相对重要性。]：

*模型 1：杂种不亲和性。* 尼安德特人和 Denisovans 开始与现代人类物种形成。群体隔离长时间后开始积累遗传不亲和性。随着时间不亲和性积累稳步降低杂种适合度。最终不亲和性如此多杂种不可活或不育，此时我们认为群体形成不同物种。人类与尼安德特人/Denisovans 很可能处于这个过程早期#footnote[关于人类与尼安德特人分化与不亲和性，见 Sankararaman 等（2014）。]。

这些物种形成早期阶段杂种仍可活可育但通常适合度降低。这反过来驱动针对导致不亲和特定等位基因的选择。虽然还不知道哪些基因或调控元件演化出不亲和性，可预测平均而言它们更可能在功能元件密度更高基因组区域。因此模型预测在人类祖源占多数群体中倾向针对尼安德特 DNA 选择，且该选择平均在低 $B$ 区域最强#footnote[模型预测选择强度与功能密度和重组率有关：Sankararaman 等（2014）。]。

#fig("3.93", image("../figures/fig3.93.png", width: 54%), [杂种不亲和性驱动当代剑尾鱼选择，方式与模型 1 非常相似。在两个物种杂交群体中，选择针对对初始混合群体贡献较小的物种遗传物质。], source: "Molly Shumer 等（2014）图 1A，CC BY 3.0")

*模型 2：遗传负荷。* 尼安德特人和 Denisovans 因小 $N_e$ 有高有害等位基因负荷。第二个模型提出相反，尼安德特人和 Denisovans 可能有过多有害等位基因，混合后选择行动移除它们#footnote[遗传负荷模型：Sankararaman 等（2014）；以及 Harris K, Nielsen R. *PLoS Genetics*. 2016。]。

回忆尼安德特人和 Denisovans 长期有效群体大小极低。且回忆第 2.5 章选择效力随小 $N_e$ 大大降低。因此可预期古基因组相对人类基因组积累过多有害突变（遗传负荷）#footnote[关于遗传负荷与古人类，见 Harris 和 Nielsen（2016）。]。类似不亲和模型，该效应在高功能元件密度和/或低重组率区域最强。

目前还没有好方法在数据中区分两模型。基于建模我认为模型 2（遗传负荷）几乎肯定贡献很大部分效应；我敢说模型 1（不亲和性）可能也贡献，但写作时其幅度仍不清楚。

最后你可能疑惑相同过程是否与现代人类群体间混合事件相关。简短答案似乎是否定的。没有证据任何人类群体间存在 DMIs，可能因人类群体分离时间短得多且持续基因流#footnote[关于人类群体间无显著不亲和性，见 Sankararaman 等（2014）；以及 Harris 和 Nielsen（2016）。]。至于负荷模型：虽然非非洲群体显著瓶颈，瓶颈足够短使人类群体间负荷没有有意义差异#footnote[人类群体间负荷差异可能很小，但某些论文报告非非洲人有害变异略多；细节有争议。]。

那么我们从古人类得到好东西了吗？古人类混合只是遗传负担——还是得到有用东西？直观预期古人类可能对欧亚气候和病原体有有用适应——毕竟他们祖先在现代人类到达前已在欧亚数十万年。

#fig("3.94", image("../figures/fig3.94.png", width: 46%), [雪靴兔的适应性渐渗。图片显示雪靴兔典型白色冬毛。在冬季雪覆盖较少地区，一些雪靴兔有棕色冬毛——这由于从相关物种 jackrabbits 渐渗的等位基因。], source: "Jacob W Frank，公有领域")

其他物种有许多*适应性渐渗*（adaptive introgression）例子，有利变异或单倍型在稀有杂交事件中在近缘物种间传递，然后可在受体群体扩散到高频率，常使适应新环境#footnote[适应性渐渗综述：Suarez-Gonzalez A, et al. *Trends in Ecology & Evolution*. 2018；以及 Hedrick PW. *Current Biology*. 2013。]。

至于人类是否发生，先提醒藏族高海拔适应（第 2.4 章 Figure 2.67）。2010 年三个团队独立识别基因组 *EPAS1*（也称 HIF2α）附近区域。该区域 SNP 在藏族与其近亲汉族之间等位基因频率差异巨大（$F_("ST")$）#footnote[关于 EPAS1 与藏族高海拔适应，见 Yi X, et al. *Science*. 2010;329(5987):75-8；以及 Beall CM, et al. *PNAS*. 2010。]。EPAS1 基因编码刺激红细胞生成和调节血红蛋白水平的转录因子，藏族单倍型与血红蛋白水平变化和更高海拔表现强相关#footnote[关于 EPAS1 功能，见 Yi 等（2010）。]。

起初很自然假设 EPAS1 在经历常规选择性清除。

但 2014 年 Emilia Huerta-Sánchez 及同事论文指出那里发生更有趣不寻常事情。他们指出受选择单倍型与藏族或汉族观察到的其他单倍型异常分化，在 32.7 kb 区域有 32 个高度分化 SNP#footnote[Huerta-Sánchez E, et al. Altitude adaptation in Tibetans caused by introgression of Denisovan-like DNA. *Nature*. 2014;512(7513):194-7。]。在标准清除模型下极不可能，因为清扫单倍型与群体其他单倍型高度分化。那么受选择单倍型来自哪里？

回答关键来自与古基因组比较。虽然藏族单倍型与其他人类单倍型远缘，它与已发表 Denisovan 基因组几乎相同：

#fig("3.95", image("../figures/fig3.95.png", width: 78%), [藏族 EPAS1 单倍型匹配 Denisovan 基因组。图中显示 EPAS1 处 32.7 kb 区域单倍型变异。单倍型显示为行，SNP 为列，衍生等位基因黑色。顶部蓝箭头指示五个 SNP 块，在 Denisovans 与几乎所有藏族有利单倍型拷贝间相同。], source: "修改自 Emilia Huerta-Sánchez 等（2014）图 2，经许可使用")

有了这些观察，EPAS1 故事更有趣。藏族高海拔关键适应之一实际从 Denisovans 渐渗。2014 年这特别神秘因为当时 Denisovan 遗骸只在西伯利亚 Denisova 洞穴检测到，尽管现在我们确实知道 Denisovans 实际在西藏。所以可推测高海拔适应 EPAS1 等位基因起源于藏族 Denisovans。不过故事仍有缺口：为什么西伯利亚 Denisovans 携带高海拔等位基因？这个等位基因如何传给现代藏族人，因为这个群体在西藏大概不够久直接接收等位基因#footnote[Denisovan 渐渗 EPAS1 单倍型进入现代人类可能通过中间群体；时间仍复杂。]。

EPAS1 仍是我们从古人类适应性渐渗最强例子。其他频率增加的古老单倍型可能在免疫、病原体相互作用、色素沉着和代谢等过程中起作用#footnote[其他适应性渐渗候选：免疫基因如 TLR6/TLR1、HLA；以及缺氧适应。]。然而全基因组范围，古人类渐渗在驱动人类表型变异中总体重要性可能相当有限，尤其鉴于大多数古人类功能变异已被选择反对#footnote[大多数古人类功能变异受负选择；EPAS1 等少数例外。]。

#fig("3.96", image("../figures/fig3.96.png", width: 48%), [切达人（Cheddar Man），1.03 万年前来自英格兰切达。1996 年电视节目声称找到当地小学教师是切达人后裔（！）——虽然如此直接特定联系一直难以置信，我们现在知道实际上当时英国人口几乎完全被随后移民浪潮取代。切达人是我们将很快见到的西狩猎采集者群体一部分。], source: "user:geni，CC BY-NC-SA 4.0")

到目前为止我们关注用古 DNA 研究古人类及其与 *Homo sapiens* 关系。本章最后一节转向用古 DNA 研究我们自己史前史。

#sec([解剖学现代人类古 DNA])

古 DNA 广泛使用前，容易想象群体历史简单。例如现代人类约 5 万年前首次迁入欧洲；能假设那些人是现代欧洲人祖先吗？更一般容易假设今天住在任何地方的人主要是过去住在那里或附近的人后代。

但如简单模型诱人，我们现在从古 DNA 知道假设从过去到现在连续群体的简单模型几乎总是错的。

从约 2012 年以来，古 DNA 完全重写我们对人类史前史理解#footnote[关于古 DNA 重写人类史前史综述，见 Reich D. *Who We Are and How We Got Here*；以及 Skoglund P, Mathieson I. *Annual Review of Genomics and Human Genetics*. 2018。]。现在已测序数千古代人类基因组，来自所有有人居住大陆。

领域太大无法系统覆盖，我们用迄今在欧洲所学说明古 DNA 力量。欧洲有丰富考古遗骸，且大部分温带气候有利 DNA 保存。我们现在有稠密欧洲古 DNA 采样和主要故事线良好理解#footnote[关于欧洲古 DNA 综述，见 Mathieson I, et al. *Nature*. 2018；以及 Allentoft ME, et al. *Nature*. 2015；Haak W, et al. *Nature*. 2015。]。

#sec([案例研究：欧洲遗传历史])

第 3.1 章讨论现今欧洲群体结构。如经典图（Figure 3.17，此处页边重现）所示，遗传变异与地理显著对应。什么过程产生这种模式？

#fig("3.97", image("../figures/fig3.97.png", width: 62%), [基因映照地理：欧洲内部（2008）。现代欧洲人 PCA 投影。稍微旋转 PCA 轴后，PCA 投影显著反映国家地理位置，仅轻微扭曲。], source: "John Novembre 等（2008）图 1A，经许可使用")

#subsec([两个模型与一条线索])

古 DNA 时代前，有两个主要假说解释欧洲 PCA。

第一模型由 20 世纪遗传学家 Luca Cavalli-Sforza 发展，提出关键事件是欧洲新石器时代从狩猎采集到农业过渡。考古研究表明农业发明约 9000 年前从地中海南岸/中东开始缓慢传播欧洲，约 5500 年前到达北欧。

这提出农业如何传播欧洲问题。一种可能是人群从邻居学会农业，文化可传播而人群不移动。但 Cavalli-Sforza 改为提出称为*人口扩散*（demic diffusion）模型，农民自己缓慢扩张欧洲。据 Cavalli 模型扩散时与当地狩猎采集群体交配，从而稀释农民祖源。Cavalli 论证欧洲主 PC 从东南到西北方向反映这种农民祖源古代传播#footnote[农业传播争论是考古学中典型的“陶器与人群”之争：当新技术（常是新陶器风格）随时间传播，是文化传播还是使用技术人群传播？古DNA能回答此类问题。]。

第二模型是欧洲 PCA 可能反映带遗传漂变和局部迁徙的稳态群体。此情况下局部迁徙导致连续空间结构，可看起来非常像欧洲模式#footnote[连续空间结构产生类 PCA 模式：Novembre J, Stephens M. *Nature Genetics*. 2008；以及 Mathieson 和 Scally（2020）。]。

早期观察证明是重要线索：

#subsec([线索：冰人 Ötzi])

1991 年 9 月，意大利奥地利边界 Ötzal 阿尔卑斯山两位徒步者发现被冰雪部分覆盖的男尸。起初以为是在山中死亡的现代徒步者，但很快清楚实际是古代冷冻木乃伊——现定年约 5300 年前（农业到达后）。

#fig("3.98", image("../figures/fig3.98.png", width: 46%), [冰人 Ötzi。具 5300 年历史尸体发现于意大利和奥地利边界部分埋在冰雪中。], source: "Andreas Keller 等（2012）图 1，CC BY-NC-SA 3.0")

检查遗骸显示 Ötzi 携带铜斧、弓箭、浆果等财产在山中行走。一个肩膀被箭射中，很可能死因。最后几餐包括羱羊和鹿肉以及单粒小麦，可能在面包中。

2012 年他的基因组测序并与现代欧洲人比较#footnote[Keller A, et al. New insights into the Tyrolean Iceman's origin and phenotype as inferred by whole-genome sequencing. *Nature Communications*. 2012;3:698。]。此时研究者发现完全意外事情。

人们可能天真预期他与中欧其他人聚类。但如下所示，他实际与现代大多数欧洲人分开聚类：事实上与现代撒丁岛人最相似！为什么？#footnote[撒丁岛位于地中海中部，在 Ötzi 发现地以南约 1000 km。]

#fig("3.99", image("../figures/fig3.99.png", width: 66%), [Ötzi 基因组与现代撒丁岛人最相似。图中显示现代欧洲人和 Ötzi PCA（每点一个个体）。图左下区域包含来自两个数据集的撒丁岛个体。], source: "修改自 Andreas Keller 等（2012）图 3f，CC BY-NC-SA 3.0")

这个谜题答案指向塑造现代欧洲遗传结构最重要事件之一。我们很快讲。（现在给提示：不是因为 Ötzi 实际是撒丁岛人在阿尔卑斯滑雪度假出了可怕差错！）

#fig("3.100", image("../figures/fig3.100.png", width: 50%), [肖维洞穴马，约 3.6 万年前。法国肖维–蓬达尔克洞穴壁显示大哺乳动物画包括马、狮、鬣狗、熊、鹿和披毛犀，以及人手印，用木炭和赭石绘制。], source: "Thomas T，CC BY-SA 3.0")

这件非凡艺术定年约最早与现代欧洲人有可检测遗传联系的欧洲人时代。

#subsec([欧洲第一批人类：复杂结构、混合与灭绝])

欧洲人类居住第一个主要时期称为旧石器时代晚期，约 5.4 万年前到 1.4 万年前。该时间范围后期从约 3.3 万年前开始称末次冰期，当时北欧大部分被冰覆盖。

此时生活在欧洲的人是复杂且遗传异质的群体，统称*克罗马农人*（Cro-Magnon），包括 Figure 3.100 洞穴艺术家#footnote[关于克罗马农人，见 Stringer（2016）。]。最早克罗马农人实物遗骸基于石头和牙齿约 5.4 万年前#footnote[Hublin JJ, et al. Initial Upper Palaeolithic humans in Europe had recent Neanderthal ancestry. *Nature*. 2021;592(7853):253-7 报道保加利亚 Bacho Kiro 洞穴约 4.5 万年前；法国 Grotte Mandrin 约 5.4 万年前。]。但记住这早于所有非非洲人共享的尼安德特人渐渗关键日期（约 4.7 万年前）。应如何理解？

该时期古 DNA 采样仍相当有限，但回忆罗马尼亚 4 万年前 Oase 1 下颌骨有近期尼安德特人祖先（Figure 3.84）。非常令人惊讶，Oase 1 基因组分析显示它与现代欧洲人没有特别遗传亲和力#footnote[Fu 等（2015）。]。事实上 Oase 1 与东亚人和美洲原住民关系比与欧洲人稍近！

克罗马农早期欧洲人分析一起显示他们与现代群体几乎没有或没有遗传联系。显然这些早期 *Homo sapiens* 进入欧洲的尝试跨越超过 1.5 万年，最终不成功——可能未能存活或被后来到达群体主动取代。这种遗传连续性缺失也帮助解释为什么欧洲人没有比其他非非洲人更多尼安德特人祖源，尽管我们知道欧洲有人类–尼安德特人交配。

直到约 3.7 万年前欧洲样本才开始显示与现代欧洲人显著遗传联系。但这些与现代群体遗传联系仍高度间接，因为即使这些较晚旧石器群体最终也会被取代。

#subsec([三个分化群体碰撞形成现代欧洲人遗传])

我们从约 2 万年前末次冰期接续故事。随着欧洲大冰盖向北退去，一群中石器狩猎采集者称*西狩猎采集者*（Western Hunter Gatherers, WHG）开始从东南欧向外扩散。

到 1.4 万年前 WHG 已扩散欧洲大部分，从西部今爱尔兰到东部中亚边缘，基本上取代早期克罗马农群体。WHG 是第一个直接贡献现代欧洲人的主要祖源群体。

但 WHG 很快被一个带来人类最重要发明之一——农业——的群体竞争超过#footnote[关于农业传播与欧洲祖源，见 Lazaridis 等（2014）；Haak 等（2015）；以及 Mathieson 等（2018）。]。

约 9000 年前一群称*新石器安纳托利亚农民*开始从今土耳其向西扩散进入欧洲和北非。他们带来猪、绵羊、山羊和牛等动物，以及扁豆、大麦和单粒小麦等作物。接下来 2000 年安纳托利亚农民扫过欧洲。不是像 Cavalli-Sforza 假设与当地 WHG 群体混合，这是欧洲大部分地区的完全取代。

欧洲最后一次主要重塑来自东方。*颜那亚人*（Yamnaya）是生活在俄罗斯草原的绵羊和牛牧民。约 5000 年前他们从东方获得马匹并学会制造马车。这突然给他们放牧新机动性和长途携带补给能力。现在他们也扫入欧洲。接下来一千年他们向西向南扩散，在该地区贡献基因和文化。不同于较早农民扩张，草原扩张没有取代现存群体，而是扩散时常与他们混合。到 4000 年前草原扩张完全重塑欧洲遗传。

#fig("3.101", image("../figures/fig3.101.png", width: 44%), [绳纹器陶器（Corded Ware）。这种风格由俄罗斯草原颜那亚人发展并在草原扩张中带入欧洲。定年 4800–4300 年前，德国。], source: "Einsamer Schütze，CC BY-SA 3.0")

这些替换如下所示。Clemens Weiß 用聚类程序 ADMIXTURE 建模约 3500 个古代和现代样本中三个主要祖源成分：WHG、安纳托利亚农民、草原/颜那亚，加上在东南欧相关的第四个伊朗成分。下面地图戏剧性显示平均祖源成分如何随时空变化#footnote[关于欧洲祖源时空变化，见 Clemens Weiß 未发表分析；以及 Haak 等（2015）。]：

#fig("3.102", image("../figures/fig3.102.png", width: 86%), [过去 1 万年欧洲祖源变化。每幅地图显示特定时间切片（行）中特定祖源成分（列）的祖源分数等高线。等高线数值如右侧灰度图例。箭头指示主要人口扩张。这些地图通过运行 ADMIXTURE 并对时空比例拟合 3D 高斯过程模型估计。], source: "GP 开发、数据分析及未发表图由 Clemens Weiß 善意提供，CC BY 4")

图清晰显示关键群体移动：

#blist([
  约 9000 年前：WHG 祖源主导欧洲大部分；
], [
  约 7000 年前：安纳托利亚农民从今土耳其扫入，很大程度上取代 WHG；
], [
  约 4000 年前：俄罗斯草原扩张进入欧洲，与现存群体混合；
], [
  约 4000–0 年前：欧洲群体结构总体稳定#footnote[关于晚近欧洲群体稳定性，见 Novembre 等（2008）。]；中东祖源少量流入南欧。
])

现在可以理解为什么 Ötzi 最像现代撒丁岛人：生活在草原祖源到达前中欧，他主要有安纳托利亚农民祖源。如下面地图底行，撒丁岛是现今欧洲唯一未被草原流入到达的地区之一。因此 5000 年前中欧人与现代撒丁岛人最相似，在所有现代群体中#footnote[草原流入另一个有趣后果：第 3.2 章指出现代欧洲人与美洲原住民之间有遗传联系，因为两者都来自古北欧亚人。ANE 祖源首先由草原入侵带入欧洲。]。

#subsec([欧洲群体结构的形成])

现在准备回答什么产生经典欧洲遗传学 PCA 图的问题。

（后续分析显示：欧洲遗传结构是三个高度分化祖源群体——WHG、安纳托利亚农民和草原牧民——不同比例混合的结果；PCA 的主轴反映这些祖源的差异梯度，其中南北/东西地理模式与草原祖源比例相关，而撒丁岛人保留较多早期农民祖源。这一解释与古 DNA 时间序列一致，说明看似连续的地理梯度实际上是多次大规模迁徙和混合叠加的产物。）

#heading(level: 2)[注释与参考文献]

#refs(
  [517], [古 DNA 综述与历史：Pääbo S. *Neanderthal Man: In Search of Lost Genomes*；Green RE, et al. *Science*. 2010;328(5979):710-22；Reich D. *Who We Are and How We Got Here*。],
  [518], [Krings M, et al. Neandertal DNA sequences and the origin of modern humans. *Cell*. 1997;90(1):19-30。],
  [519], [Higuchi R, et al. *Nature*. 1984;312(5991):282-4；Pääbo S. *Nature*. 1985;314(6008):369。],
  [520], [早期恐龙/琥珀 DNA 报道：Cano RJ, et al. *Science*. 1993；Woodward SR, et al. *Science*. 1994。],
  [521], [Krings M, et al. *Cell*. 1997;90(1):19-30。],
  [522], [渐渗（introgression）与混合（admixture）术语注。],
  [523], [Cann RL, Stoneking M, Wilson AC. *Nature*. 1987;325(6099):31-6；Vigilant L, et al. *Science*. 1991;253(5027):1503-7。],
  [524], [如果渐渗仅涉及雄性尼安德特人，mtDNA 不会显示；选择清除也可能掩盖。],
  [525], [现代人类深度分化序列暗示混合：Zietkiewicz E, et al. *PNAS*. 2003；Evans PD, et al. *PNAS*. 2006。],
  [526], [Green RE, et al. Analysis of one million base pairs of Neanderthal DNA. *Nature*. 2006;444(7117):330-6。],
  [527], [Noonan JP, et al. Sequencing and analysis of Neanderthal genomic DNA. *Science*. 2006;314(5802):1113-8。],
  [528], [长读段更可能是未降解现代污染 DNA。],
  [529], [Green RE, et al. *Science*. 2010;328(5979):710-22；Prüfer K, et al. *Nature*. 2014;505(7481):43-9。],
  [530], [最老现代人类古 DNA 约 4 万年：Fu Q, et al. *Nature*. 2014。],
  [531], [古 DNA 损伤特征包括脱氨基导致 C→T/G→A 转换；现代方法用损伤模式区分古 DNA 和污染。],
  [532], [Meyer M, et al. *Nature*. 2016;531(7595):504-7。],
  [533], [van der Valk T, et al. *Nature*. 2021；Kjær KH, et al. *Nature*. 2022。],
  [534], [对稀有珍贵样本仍可能值得。],
  [547], [Patterson N, et al. Ancient admixture in human history. *Genetics*. 2012;192(3):1065-93；Green RE, et al. *Science*. 2010 补充。],
  [548], [实践中常随机抽一条单倍型或用伪单倍体。],
  [549], [该性质类似 $F_4$ 检验对称性；人口统计细节在零假设下约掉。],
  [550], [拓扑 D 和 E 产生 ABBA/BABA；对称性保证期望相等。],
  [551], [块 jackknife 处理 LD：Patterson 等（2012）。],
  [552], [Prüfer 等（2014）；Sankararaman 等（2014）。],
  [553], [非洲人少量尼安德特人祖源可能来自欧亚回迁：Pickrell 等（2014）。],
  [554], [Green 等（2010）。],
  [555], [Moorjani P, et al. A genetic method for dating ancient genomes provides a direct estimate of human generation interval in the last 45,000 years. *PNAS*. 2016;113(20):5652-7。],
  [556], [早期现代人类化石在欧亚约 10 万年前：Harvati 等（2019）。],
  [557], [Fu Q, et al. An early modern human from Romania with a recent Neanderthal ancestor. *Nature*. 2015;524(7564):216-9。],
  [558], [Slon V, et al. The genome of the offspring of a Neanderthal mother and a Denisovan father. *Nature*. 2018;561(7721):113-6。],
  [559], [尼安德特人祖源在所有非非洲人中约 2%。],
  [560], [Reich D, et al. *Nature*. 2010;468(7327):1053-60；Mallick 等（2016）。],
  [561], [Denisovan 祖源分布：Reich 等（2010）；Mallick 等（2016）。],
  [562], [Jacobs GS, et al. *Cell*. 2019;177(4):1010-21；Browning SR, et al. *PLoS Genetics*. 2018。],
  [563], [Chen F, et al. A late Middle Pleistocene Denisovan mandible from the Tibetan Plateau. *Nature*. 2019;569(7756):409-12。],
  [564], [古蛋白质组学：Welker F, et al. *PNAS*. 2020；胶原蛋白比 DNA 更持久。],
  [565], [形态学也支持 Denisovan 归属。],
  [566], [Zhang D, et al. Denisovan DNA in Late Pleistocene sediments from Baishiya Karst Cave on the Tibetan Plateau. *Science*. 2020;370(6516):584-7。],
  [567], [Ni X, et al. Massive cranium from Harbin in northeastern China establishes a new Middle Pleistocene human lineage. *The Innovation*. 2021;2(3):100130。],
  [568], [把哈尔滨头骨归入 Denisovan 谱系仍暂定。],
  [569], [关于古人类低多样性：Prüfer 等（2014）；Green 等（2010）。],
  [570], [Sankararaman S, et al. *Nature*. 2014;507(7496):354-7；Sankararaman S, et al. *Current Biology*. 2016;26(9):1241-7。],
  [571], [类似耗竭也在古人类基因组中观察到。],
  [572], [McVicker 等（2009）定义 $B$；低 $B$ 表示高功能密度。],
  [573], [关于人类与尼安德特人分化与不亲和性，Sankararaman 等（2014）。],
  [574], [模型预测选择强度与功能密度和重组率有关。],
  [575], [Sankararaman 等（2014）；Harris K, Nielsen R. *PLoS Genetics*. 2016。],
  [576], [关于遗传负荷与古人类，见 Harris 和 Nielsen（2016）。],
  [577], [基于稳定选择的替代版本见原书。],
  [578], [人类群体间无显著不亲和性证据。],
  [579], [人类群体间负荷差异可能很小。],
  [580], [适应性渐渗综述：Suarez-Gonzalez A, et al. *Trends in Ecology & Evolution*. 2018；Hedrick PW. *Current Biology*. 2013。],
  [581], [Yi X, et al. *Science*. 2010;329(5987):75-8；Beall CM, et al. *PNAS*. 2010。],
  [582], [Yi 等（2010）。],
  [583], [Huerta-Sánchez E, et al. *Nature*. 2014;512(7513):194-7。],
  [584], [Denisovan EPAS1 单倍型进入现代人类可能通过中间群体。],
  [585], [其他适应性渐渗候选：免疫基因如 TLR6/TLR1、HLA。],
  [586], [大多数古人类功能变异受负选择。],
  [587], [关于古 DNA 重写人类史前史：Reich D. *Who We Are and How We Got Here*；Skoglund P, Mathieson I. *Annual Review of Genomics and Human Genetics*. 2018。],
  [588], [关于欧洲古 DNA：Mathieson I, et al. *Nature*. 2018；Allentoft ME, et al. *Nature*. 2015；Haak W, et al. *Nature*. 2015。],
  [589], [连续空间结构产生类 PCA 模式：Novembre J, Stephens M. *Nature Genetics*. 2008。],
  [590], [Keller A, et al. New insights into the Tyrolean Iceman's origin and phenotype as inferred by whole-genome sequencing. *Nature Communications*. 2012;3:698。],
  [591], [Stringer（2016）。],
  [592], [Hublin JJ, et al. *Nature*. 2021;592(7853):253-7。],
  [593], [Fu 等（2015）。],
  [594], [Lazaridis 等（2014）；Haak 等（2015）；Mathieson 等（2018）。],
  [595], [Clemens Weiß 未发表分析；Haak 等（2015）。],
  [596], [关于晚近欧洲群体稳定性，见 Novembre 等（2008）。],
)
