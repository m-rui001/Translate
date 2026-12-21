#import "../template.typ": *

#let th(body) = table.cell(fill: rgb("#f3e6d4"), inset: 4pt)[#text(weight: "bold")[#body]]
#let td(body) = table.cell(inset: 4pt)[#body]

#heading(level: 1, outlined: true, bookmarked: true)[第 3 章　甘薯三国研究协会（TRAS）的 _Ipomoea trifida_ 与 _I. batatas_ 测序及作物改良工作]

#block(width: 100%, above: 0.4em, below: 1.0em)[
  #set par(first-line-indent: 0pt, leading: 0.78em, spacing: 0.5em)
  #text(size: 9.4pt, fill: luma(45))[原著者：磯部祥子（Sachiko Isobe）、尹雄汉（Ung-Han Yoon）、曹清河（Qinghe Cao）、郭相洙（Sang-Soo Kwak）、田中胜（Masaru Tanaka）、马代夫（Daifu Ma）、刘庆昌（Qingchang Liu）\ 单位：日本千叶县 Kazusa DNA 研究所；韩国农村振兴厅国立农业科学院基因组部；中国农业科学院甘薯研究所／江苏徐淮地区徐州农业科学研究所；韩国生命工学研究院植物系统工程研究中心；日本国立农业与食品产业技术综合研究机构九州冲绳农业研究中心；中国农业大学农学与生物技术学院甘薯生物学与生物技术重点实验室；东京大学农学生命科学研究科]
]

*摘要*　东亚是甘薯生产与消费的重要地区。为促进东亚甘薯研究者之间的交流，来自中国、韩国和日本的甘薯科学家于 2004 年成立了甘薯三国研究协会（TRAS）。TRAS 基因组测序联盟于 2014 年正式启动，并建立了同源六倍体甘薯基因组的单倍型解析、染色体尺度从头组装。在构建该基因组之前，我们利用高度纯合的 _Ipomoea trifida_ 种质“Mx23Hm”的 PacBio RSII 和 Hi-C 读长，构建了染色体尺度的基因组序列。对甘薯（_I. batatas_）品种“徐薯 18”则采用 Illumina 双端（PE）和配对末端（MP）读长、10X Genomics 读长以及 PacBio RSII 读长进行混合组装，获得单倍型解析的基因组组装。随后，将支架比对到甘薯连锁图谱上，生成了 90 条染色体尺度的假分子。在 _I. trifida_ 和甘薯已组装的核酸基因组上分别鉴定出 34,386 个和 175,633 个基因。所组装的基因组序列已被用于重要农艺性状的遗传分析和 RNA-Seq 分析。预计这些基因组序列将继续为遗传与基因组分析作出贡献，并推动甘薯育种。

*关键词*　甘薯 · _I. trifida_ · 基因组 · 组装 · TRAS

== 引言

甘薯（_Ipomoea batatas_ (L.) Lam）在全球广泛栽培和消费，2022 年全球产量为 8640 万吨（FAOSTAT）。中国是最大的生产国，占世界总产量的 54%。甘薯在日本和韩国等邻国也是广受欢迎的作物，该地区的甘薯育种与栽培研究十分活跃。为促进东亚甘薯研究者之间的交流，来自中国、韩国和日本的甘薯科学家于 2004 年成立了甘薯三国研究协会（TRAS）。首届研讨会于韩国木浦举行，此后大致每两年举行一次，在三国轮流召开。迄今已举办九届国际研讨会，最近一届于 2022 年 9 月在中国徐州举行。

2012 年在韩国济州岛举行的第五届国际甘薯研讨会上，三国就开展甘薯参考基因组构建达成一致。经过 2013 年在东京和济州的分委员会会议，TRAS 基因组测序联盟于 2014 年在北京正式启动。该联盟由六个机构组成：中国江苏省徐州市甘薯研究中心、中国农业科学院（中国）、中国农业大学（中国）、韩国农村振兴厅（韩国）、韩国生命工学研究院（韩国）、日本国立农业与食品产业技术综合研究机构甘薯研究中心，以及日本 Kazusa DNA 研究所。联盟的构成与分工见表 3.1。

#table-block("3.1", [TRAS 基因组测序联盟的组织概况与分工], table(
  columns: (auto, auto, 1fr),
  stroke: 0.5pt + luma(150),
  align: (left + horizon, left + horizon, left + horizon),
  th[机构], th[国家], th[分工],
  td[中国农科院江苏徐州甘薯研究中心], td[中国], td[构建“徐薯 18”S1 作图群体；Illumina 基因组测序；DenovoMAGIC 组装],
  td[中国农业大学农学与生物技术学院], td[中国], td[“徐薯 18”材料制备；Illumina 基因组测序；DenovoMAGIC 组装],
  td[韩国农村振兴厅国立农业科学院], td[韩国], td[PacBio 与 Illumina 测序；基于 PacBio 与 Illumina 读长的从头组装；基因预测与注释；细胞器基因组组装],
  td[韩国生命工学研究院生物资源中心], td[韩国], td[Illumina 基因组测序；DenovoMAGIC 组装],
  td[日本农研机构九州冲绳农业研究中心], td[日本], td[构建“徐薯 18”S1 作图群体；_I. trifida_ 材料制备],
  td[日本 Kazusa DNA 研究所], td[日本], td[Illumina 基因组测序；_I. trifida_ 基因组组装；“徐薯 18”S1 作图群体制备；DenovoMAGIC 组装；比较分析],
))

甘薯是六倍体物种，有 90 条染色体（2n = 6X = 90），基因组较大，为 4.8–5.3 pg/2C 细胞核（Ozias-Akins and Jarret 1994）。对多倍体物种进行从头组装时，通常的做法是参考近缘二倍体物种的基因组来推进分析（Kyriakidou et al. 2018）。甘薯是番薯属中唯一作为作物栽培的物种；在该属的野生种中，有 13 个被认为与甘薯亲缘关系密切（Austin 1988）。尽管对于甘薯的演化起源和基因组结构尚未得出定论，但 _I. trifida_ (H.B.K.) Don. 一直被认为是甘薯可能的二倍体祖先（Nishiyama 1971）。

2012 年基因组序列分析首次被提议作为 TRAS 的合适项目时，番薯属二倍体物种的基因组序列尚未发表。因此，联盟决定不仅对六倍体甘薯、也对相关二倍体物种开展基因组分析。在 _I. batatas_ 的基因组组装和转录组分析中，我们选用了中国主导品种“徐薯 18”，该品种由江苏徐淮地区徐州农业科学研究所选育，于 1977 年推广。

== _I. trifida_ “Mx23Hm”的基因组组装

研究首先对两个 _I. trifida_ 品系——自交系“Mx23Hm”和杂合品系“0431–1”进行了全基因组测序与组装（Hirakawa et al. 2015）。全基因组从头组装利用 Illumina 双端（PE）和配对末端（MP）文库完成。所组装的基因组最初用于 SNP 检测等遗传分析，是 _I. trifida_ 的第一个参考基因组。然而，由于组装仅基于短读长，支架呈现碎片化，缺乏染色体尺度的连通性。

为获得染色体尺度的支架序列，韩国农村振兴厅课题组从“Mx23Hm”中获得了总长 64.26 Gb 的 PacBio subreads，并进行了全基因组从头组装。利用 SMRTMAKE 组装流程（Chin et al. 2013）对 subreads 进行从头组装，共生成 2881 条重叠群，总长 495.7 Mb。这 2881 条重叠群经 Illumina 读长校正后，利用 HiRise（Putnam et al. 2016）结合 471 M Hi-C 读长进行了染色体尺度支架搭建。15 条染色体尺度支架和 chr0 序列被命名为 Itr_r2.2（表 3.2）。Itr_r2.2 总长 502.2 Mb，其中 15 条假分子总长 460.77 Mb，chr0 支架 41.47 Mb。若按“Mx23Hm”基因组大小为 515.8 Mb 计算（Hirakawa et al. 2015），Itr_r2.2 覆盖了其基因组的 97.4%，而 15 条染色体尺度支架的覆盖率为 89.3%。完整 BUSCO 的比例为 98.5%，包括 93.4% 的单拷贝基因和 5.1% 的重复基因（Simão et al. 2015）；碎片化和缺失 BUSCO 的比例分别为 0.8% 和 0.7%。基于从头预测和证据支持的基因模型，在 Itr_r2.2 基因组上共预测出 34,386 个基因序列。

#table-block("3.2", [组装 _I. trifida_ “Mx23Hm”（Itr_r2.2）的统计], table(
  columns: (auto, 1fr, 1fr, 1fr),
  stroke: 0.5pt + luma(150),
  align: (left + horizon, right + horizon, right + horizon, right + horizon),
  th[], th[Chr01–15 + Chr0], th[Chr01–15], th[基因],
  td[序列数目], td[16], td[15], td[34,386],
  td[序列总长（bp）], td[502,237,654], td[460,770,816], td[36,202,112],
  td[N50 长度（bp）], td[31,779,616], td[31,779,616], td[1455],
  td[GC%], td[37.2], td[36.5], td[46.4],
  td[N%], td[1.3], td[0.18], td[0.00],
  table.cell(colspan: 4, fill: rgb("#faf3ea"), inset: 4pt)[BUSCO v5.2.2，embryophyta_odb10，BUSCO 总数 = 1614],
  td[完整（Complete）], td[98.5], td[98.5], td[82.6],
  td[完整单拷贝], td[93.4], td[93.5], td[78.5],
  td[完整重复], td[5.1], td[5], td[4.1],
  td[碎片化（Fragmented）], td[0.8], td[0.8], td[5.1],
  td[缺失（Missing）], td[0.7], td[0.7], td[12.3],
))

== _I. batatas_ “徐薯 18”的基因组组装

2012 年 TRAS 基因组测序联盟启动 _I. batatas_ “徐薯 18”全基因组从头组装时，长读长测序成本高昂，用于基因组组装尚不现实。因此，我们的方法采用 Illumina 短读长测序，获得了表 3.3 所示的 PE 和 MP 序列。

根据 jellyfish（Marçais and Kingsford 2011）基于 215.7 Gb PE 读长中独特 k-mer（K = 17）分布所做的估计，“徐薯 18”的基因组大小约为 2.6 Gb。不同研究对基因组大小的估计不尽相同：例如，Ozias-Akins 和 Jarret（1994）报道甘薯细胞核的 2C 含量为 4.8–5.3 pg/2C，而 Srisuwan et al.（2019）报道为 3.1–3.3 pg/2C。鉴于二倍体 _I. trifida_ 单倍体基因组大小约为 500 Mb，可以合理假设甘薯基因组大小约为 3 Gb/2C。因此认为，jellyfish 所得 2.6 Gb 的低估是受同源染色体间同源序列影响所致。

#table-block("3.3", [“徐薯 18”的 Illumina 短读长测序数据], table(
  columns: (auto, auto, auto, auto, auto),
  stroke: 0.5pt + luma(150),
  align: (left + horizon, left + horizon, right + horizon, right + horizon, right + horizon),
  th[文库类型], th[测序平台], th[插入片段大小（碱基）], th[总长度（Gb）], th[覆盖度（X）]
  ,
  td[双端（Paired-end）], td[MiSeq, HiSeq], td[500], td[615.6], td[205],
  td[配对末端（Mate-Pair）], td[MiSeq, HiSeq], td[2000], td[23.3], td[8],
  td[配对末端], td[MiSeq], td[5000], td[25.6], td[9],
  td[配对末端], td[HiSeq], td[8000], td[141.9], td[47],
  td[配对末端], td[MiSeq], td[10,000], td[22], td[7],
  td[配对末端], td[HiSeq], td[15,000], td[135.3], td[45],
  td[配对末端], td[HiSeq], td[20,000], td[145], td[48],
))
#block(width: 88%, above: -0.4em, below: 0.9em)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #text(size: 8.4pt, fill: luma(70))[注：覆盖度按基因组大小 3 Gb 与所得读长总长计算。]
]

#table-block("3.4", [基于 Illumina 短读长的“徐薯 18”从头组装结果], table(
  columns: (auto, 1fr, 1fr, 1fr),
  stroke: 0.5pt + luma(150),
  align: (left + horizon, right + horizon, right + horizon, right + horizon),
  th[组装工具], th[Newbler 3.0], th[SOAP de novo 2], th[Platanus],
  td[序列数目], td[1,443,167], td[8,491,291], td[3,112,396],
  td[总长度（bp）], td[985,580,805], td[2,662,222,474], td[1,213,108,214],
  td[最大长度（bp）], td[4312], td[88,150], td[1,009,350],
  td[N50 长度（bp）], td[1598], td[347], td[911],
  td[GC%], td[35.2], td[36.1], td[37.0],
))

随后使用 Illumina 短读长，借助三种组装工具进行了全基因组从头组装。然而，N50 长度仅在 347 至 1598 bp 之间，表明片段化严重（表 3.4）。

接着采用两种方法进行单倍型解析的基因组序列组装：针对 Illumina 和 10X Genomics 读长使用 DenovoMAGIC（NRGene，以色列），针对 PacBio 读长使用 Falcon-unzip（Yoon et al. 2022）。初级重叠群和单倍型重叠群（haplotigs）的总长分别为 1.8 Gb（N50 = 325.5 Kb）和 336 Mb（N50 = 44.9 Kb）（表 3.5），而 DenovoMAGIC 组装的总长和 N50 长度分别为 2.4 Gb 和 2150 Kb。PacBio 和 DenovoMAGIC 组装的总长较短，被认为是因为同源染色体之间的序列被整合到了一起。因此，随后由 NRGene 将 Illumina 支架与 PacBio 读长进行混合组装，共产生 110,708 条序列，总长 2.91 Gb。该总长接近甘薯估计的基因组大小，结果表明利用 Illumina DenovoMAGIC 支架和 PacBio 读长的混合组装对于同源多倍体物种的单倍型解析组装是有效的。

#table-block("3.5", [甘薯“徐薯 18”全基因组组装状态], table(
  columns: (auto, 1fr, 1fr, 1fr),
  stroke: 0.5pt + luma(150),
  align: (left + horizon, center + horizon, center + horizon, center + horizon),
  th[组装方案], th[DenovoMAGIC + PacBio], th[DenovoMAGIC], th[Falcon unzip + 混合],
  td[读长类型], td[Illumina + 10X + PacBio], td[Illumina + 10X], td[PacBio + Illumina],
  td[序列数目], td[110,708], td[163,164], td[6,026],
  td[总长度（bp）], td[2,907,440,085], td[2,374,736,154], td[1,839,235,287],
  td[N50 长度（bp）], td[3,144,671], td[2,150,559], td[510,412],
))

为构建染色体尺度的支架，利用在 _I. trifida_ 基因组上鉴定的变异构建了 S1 连锁图谱。437 个 S1 单株的 dd-RAD-Seq 序列被比对到构成“Mx23Hm”Hi-C 支架的 520 个支架上。共有 534 个支架在连锁图谱上排定为 90 条染色体水平支架。加上 109,896 个未定位支架，这 90 条染色体水平支架被命名为 IBA_r1.0。IBA_r1.0 总长 2907.4 Mb，由染色体水平的 2168.4 Mb 和未定位支架 738.9 Mb 组成（表 3.6）。IBA_r1.0 组装上完整 BUSCO 的比例为 99.5%，包括 1.7% 的单拷贝基因和 97.8% 的重复基因。基于从头预测和证据支持的基因模型，共预测出 175,633 个基因序列（原文此处误写为 Itr_r2.2 基因组）。

90 条染色体水平支架的基因组序列随后与 _I. trifida_ 基因组序列（Itr_r2.2）进行了比较。_I. batatas_ 与该二倍体物种之间存在清晰的宏观共线性（图 3.1）。

#table-block("3.6", [组装甘薯“徐薯 18”（IBA_r1.0）基因组序列与基因的统计], table(
  columns: (auto, 1fr, 1fr, 1fr, 1fr),
  stroke: 0.5pt + luma(150),
  align: (left + horizon, right + horizon, right + horizon, right + horizon, right + horizon),
  th[], th[全部], th[染色体尺度], th[未定位], th[基因],
  td[序列数目], td[109,986], td[90], td[109,896], td[175,633],
  td[序列总长（bp）], td[2,907,375,442], td[2,168,449,239], td[738,926,203], td[181,148,040],
  td[N50 长度（bp）], td[23,279,505], td[26,187,252], td[17,387], td[1,380.00],
  td[GC%], td[36.1], td[35.7], td[37.2], td[46.2],
  td[N%], td[0.07], td[0.14], td[0.34], td[0],
  table.cell(colspan: 5, fill: rgb("#faf3ea"), inset: 4pt)[BUSCO v5.2.2，embryophyta_odb10，BUSCO 总数 = 1614],
  td[完整（Complete）], td[99.5], td[99.4], td[56.1], td[97.2],
  td[完整单拷贝], td[1.7], td[2.5], td[35.5], td[9.5],
  td[完整重复], td[97.8], td[96.9], td[20.6], td[87.7],
  td[碎片化（Fragmented）], td[0.2], td[0.2], td[6.8], td[1.7],
  td[缺失（Missing）], td[0.3], td[0.4], td[37.1], td[1.1],
))

#fig-block("3.1", "figures/fig3-1.png", [_I. batatas_ “徐薯 18”基因组（IBA_r1.0）与 _I. trifida_ “Mx23Hm”基因组（Itr_r2.2）序列的比较], width: 92%)

== 已组装基因组序列在作物改良中的应用与未来展望

Itr_r2.2 和 IBA_r1.0 基因组序列可在 Plant GARDEN 网站获取（Itr_r2.2：https://plantgarden.jp/ja/list/t35884/genome/t35884.G002；IBA_r1.0：https://plantgarden.jp/ja/list/t4120/genome/t4120.G001），并已用于基因组与遗传分析。例如，Suematsu et al.（2022）报道利用 QTL-Seq 方法在 _I. trifida_ 中鉴定到一个控制根粗度的主效 QTL。分析使用了由“Mx23Hm”与“0431–1”杂交衍生的 BC1F1 群体，在 Itr_r2.2 基因组的 chr06 上鉴定到一个根粗度主效 QTL（qRT1）。Haque et al.（2023）报道了利用 _I. batatas_ 品种“Konaishin”与“Akemurasaki”双亲杂交衍生的 204 个 F1 后代对淀粉含量（SC）进行的遗传分析。他们在 Itr_r2.2 基因组上鉴定碱基变异，并在 Chr15 上发现了显著的 SC QTL。根据 qRT-PCR 分析结果，位于 QTL 区域内的候选基因之一 _IbGBSSI_ 被认为参与了甘薯根中的淀粉积累。

为分析 _I. batatas_ 组织中淀粉、花青素和类胡萝卜素相关基因的表达，研究者对移栽后 42 天（DAT）的叶片、42 DAT 的茎和 90 DAT 的根中提取的 RNA 进行了 RNA-Seq 分析（Yoon et al. 2022）。每千碱基转录本每百万比对读长片段数（FPKM）值是在 _I. batatas_ 基因组 IBA_r1.0 上预测的基因上计算的。淀粉途径基因在根中表达显著较高；相反，在叶片中观察到花青素相关基因的强烈表达。

甘薯用途广泛，包括食品以及淀粉、蒸馏酒和天然色素等加工产品。鉴于其多种应用，甘薯的育种目标多种多样，需要对大量性状进行遗传分析。根据 Yan et al.（2022）的综述，以往的遗传分析主要集中在产量、根系发育、品质和生物抗性方面。直到最近，遗传分析主要还是利用 _I. trifida_ 等二倍体物种的基因组序列进行的。而近来六倍体基因组序列的完成，为更深入的分析铺平了道路。尽管甘薯基因组结构被推测为完全同源六倍体或同源—异源六倍体，但阐明同源染色体之间基因组序列变异的程度以及这些染色体上基因序列的保守性，仍是今后的任务。这一进展有望加深我们对控制目标性状的基因如何在同源染色体间受调控的理解，从而实现更精准的育种策略。

在气候变化时代，粮食生产面临日益严峻的挑战，而甘薯即使在贫瘠土地上产量也相对稳定，预计将作为营养来源受到更多关注。包括 TRAS 联盟所构建的基因组在内的甘薯基因组，将成为加速全球甘薯育种的重要信息资源。鉴于气候变化下粮食生产可能面临的困难，利用甘薯的基因组信息对于培育抗逆作物和保障全球粮食安全将变得至关重要。

*致谢*　TRAS 基因组测序工作由以下人员完成：韩国农村振兴厅国立农业科学院的尹雄汉博士、Tae-Ho Lee 博士、Tae-Ho Kim 博士、Jang-Ho Hahn 博士和 Byoung Ohg Ahn 博士；中国农业科学院甘薯研究所的曹清河博士、张安博士、肖世卓博士和马代夫博士；中国农业大学农学与生物技术学院的翟红博士、王向峰博士和刘庆昌博士；韩国生命工学研究院植物系统工程研究中心的 Ho Soo Kim 博士、Sul-U Park 博士和郭相洙博士；日本农研机构九州冲绳农业研究中心的田中胜博士、Hiroaki Tabuchi 博士、Yoshihiro Okada 博士和 Yasuhiro Takahata 博士；韩国生命工学研究院生物资源中心的 Jae Cheol Jeong 博士；日本森林综合研究所林木育种中心的 Soichiro Nagano 博士；Insilicogen 公司的 Younhee Shin 博士；韩国农村振兴厅国立作物科学研究所生物能源作物研究中心的 Hyeong-Un Lee 博士；DNA Link 公司及高丽大学生命科学与生物技术学院的 Seung Jae Lee 博士；韩国农村振兴厅技术合作局的 Keunpyo Lee 博士；韩国农村振兴厅国立作物科学研究所的 Jung-Wook Yang 博士；以及 Kazusa DNA 研究所的 Kenta Shirasawa 博士、Hideki Hirakawa 博士、Hideki Nagasaki 博士和磯部祥子博士。

#heading(level: 2, outlined: false, bookmarked: false)[参考文献]
#refs-wrap[
Austin DF (1988) The taxonomy, evolution and genetic diversity of sweet potatoes and related wild species. In: Exploration, maintenance, and utilization of sweet potato genetic resources: report of the first sweet potato planning conference 1987. International Potato Center, Lima, pp 27–59

Chin C-S, Alexander DH, Marks P et al (2013) Nonhybrid, finished microbial genome assemblies from long-read SMRT sequencing data. Nat Methods 10:563–569

FAOSTAT. https://www.fao.org/faostat/. Accessed Jan 2024

Haque E, Shirasawa K, Suematsu K et al (2023) Polyploid GWAS reveals the basis of molecular marker development for complex breeding traits including starch content in the storage roots of sweet potato. Front Plant Sci 14:1181909

Hirakawa H, Okada Y, Tabuchi H et al (2015) Survey of genome sequences in a wild sweet potato, Ipomoea trifida (H. B. K.) G. Don. DNA Res 22:171–179

Kyriakidou M, Tai HH, Anglin NL et al (2018) Current strategies of polyploid plant genome sequence assembly. Front Plant Sci 9:1660

Marçais G, Kingsford C (2011) A fast, lock-free approach for efficient parallel counting of occurrences of k-mers. Bioinformatics 27:764–770

Nishiyama I (1971) Evolution and domestication of the sweet potato. 植物学雑誌 84:377–387

Ozias-Akins P, Jarret RL (1994) Nuclear DNA content and ploidy levels in the genus ipomoea. J Am Soc Hortic Sci 119:110–115

Putnam NH, O’Connell BL, Stites JC et al (2016) Chromosome-scale shotgun assembly using an in vitro method for long-range linkage. Genome Res 26:342–350

Simão FA, Waterhouse RM, Ioannidis P et al (2015) BUSCO: assessing genome assembly and annotation completeness with single-copy orthologs. Bioinformatics 31:3210–3212

Srisuwan S, Sihachakr D, Martín J et al (2019) Change in nuclear DNA content and pollen size with polyploidisation in the sweet potato (Ipomoea batatas, Convolvulaceae) complex. Plant Biol 21:237–247

Suematsu K, Tanaka M, Isobe S (2022) Identification of a major QTL for root thickness in diploid wild sweetpotato (Ipomoea trifida) using QTL-seq. Plant Prod Sci 25:120–129

Yan M, Nie H, Wang Y et al (2022) Exploring and exploiting genetics and genomics for sweetpotato improvement: Status and perspectives. Plant Commun 3:100332

Yoon U-H, Cao Q, Shirasawa K et al (2022) Haploid-resolved and chromosome-scale genome assembly in hexa-autoploid sweetpotato (Ipomoea batatas (L.) Lam). bioRxiv 2022.12.25.521700
]
