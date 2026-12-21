#import "../template.typ": *

#heading(level: 1, outlined: true, bookmarked: true)[第 2 章　美国甘薯基因组测序工作：作为关键粮食安全作物的参考基因组开发进展]

#block(width: 100%, above: 0.4em, below: 1.0em)[
  #set par(first-line-indent: 0pt, leading: 0.78em, spacing: 0.5em)
  #text(size: 9.4pt, fill: luma(45))[原著者：吴山（Shan Wu）、Mercy Kitavi、John P. Hamilton、C. Robin Buell、费章君（Zhangjun Fei）\ 单位：博伊斯·汤普森研究所（伊萨卡）；佐治亚大学应用遗传技术中心、作物与土壤科学系、植物育种遗传与基因组研究所（雅典）；美国农业部农业研究服务局 Robert W. Holley 农业与健康中心（伊萨卡）]
]

*摘要*　基因组信息为现代作物育种提供了基础工具。甘薯［_Ipomoea batatas_ (L.) Lam.］是一种全球重要的作物，然而由于具有高度杂合六倍体特性，甘薯基因组研究相对滞后，难以直接了解其基因组全貌。本文总结了美国既往及正在开展的甘薯参考基因组开发工作。首先构建了二倍体野生近缘种 _I. trifida_ 和 _I. triloba_ 的基因组组装，作为六倍体栽培甘薯的可靠参照。借助近来测序技术和组装算法的进步，我们正在构建六倍体甘薯的分相位基因组组装。染色体尺度的单倍型解析六倍体甘薯基因组组装及高质量基因组注释已向科研和育种界开放。多个参考级别的分相位六倍体甘薯基因组为构建涵盖基因组内与基因组间变异的泛基因组奠定了基础，将促进甘薯的生物学发现与育种。

*关键词*　甘薯 · _Ipomoea batatas_ · 六倍体 · 参考基因组 · 单倍型解析组装

== 引言

甘薯，_Ipomoea batatas_ (L.) Lam.（2n = 6x = 90），是一种全球重要作物，过去十年间世界年产量超过 9000 万吨（https://www.fao.org/faostat）。它起源于南美洲（Roullier et al. 2013a；Muñoz-Rodríguez et al. 2018），已被驯化超过 5000 年（Austin 1988）。甘薯富含碳水化合物和多种其他必需营养素。由于其耐逆性强、产量高，甘薯在缓解饥荒、保障粮食安全方面发挥着重要作用，尤其是在非洲和东南亚（Loebenstein 2009）。此外，在撒哈拉以南非洲推广富含维生素 A 原的橙肉甘薯进行生物强化，大大减少了五岁以下儿童因维生素 A 缺乏引起的疾病。2016 年世界粮食奖授予了这一工作的先驱科学家，凸显了甘薯在改善人类健康结局方面的重要意义。

尽管甘薯十分重要，但由于其遗传上复杂的多倍体性质，加之长期缺乏稳健的参考基因组序列，其改良一直受到制约（Wu et al. 2018）。21 世纪初主要作物和模式物种参考基因组序列的问世，彻底改变了植物生物学研究与育种（The Arabidopsis Genome Initiative 2000；International Rice Genome Sequencing Project；Matsumoto et al. 2005；Schnable et al. 2009）。植物基因组测序的激增使得研究者能够以单一参考基因组结合大量个体序列开展基因组研究，从而更深入地了解作物物种中主要位于单核苷酸多态性（SNP）水平的遗传多样性（Wang et al. 2018；Zhao et al. 2019）。代表整个物种遗传多样性的泛基因组极大地推动了植物育种与进化研究（Bayer et al. 2020；Della Coletta et al. 2021）。最近，测序技术的快速发展使人们能够获得多个参考级基因组组装，以理解对基因组和表型多样性有重大贡献的结构变异（SV）（Alonge et al. 2020）；涵盖物种全部基因组内容（包括 SV）的基于图的泛基因组已被用于促进性状因果遗传变异的发现以及作物进化和驯化研究（Zhou et al. 2022；Tang et al. 2022；Li et al. 2023）。高质量的参考基因组和六倍体甘薯泛基因组将为这一重要作物的基因组学辅助育种提供宝贵资源。

== 六倍体甘薯基因组的复杂性

若干因素使甘薯基因组的从头组装充满挑战。栽培甘薯是六倍体，估计基因组大小约 3.0 Gb（3.05 pg/2C 细胞核），有 90 条染色体（15 条染色体的六套）。甘薯中观察到的多体遗传（polysomic inheritance，Mollinari et al. 2020）否定了涉及三个分化供体的异源六倍体起源——如异源六倍体（AABBDD）面包小麦 _Triticum aestivum_（International Wheat Genome Sequencing Consortium 2018）。迄今为止，六倍体甘薯的起源仍存在争议，学者们提出了若干假说。最初的假说认为涉及两个二倍体近缘种 _I. trifida_（2n = 2x = 30）和 _I. triloba_（2n = 2x = 30）（Austin 1988）。另一种假说则认为是在 _I. trifida_ 内部发生的同源多倍化（Roullier et al. 2013b；Muñoz-Rodríguez et al. 2018）。形态学（Austin 1988）、细胞遗传学（Srisuwan et al. 2006）和分子证据（Roullier et al. 2013b）都表明 _I. trifida_ 与 _I. batatas_ 亲缘关系密切。第三种假说认为 _I. batatas_ 起源于 _I. trifida_ 与最近鉴定出的近缘野生同源四倍体物种 _I. aequatoriensis_（2n = 4x = 60）之间的异源多倍化（Muñoz-Rodríguez et al. 2022）。最新的第四种假说则认为 _I. aequatoriensis_ 和野生四倍体 _I. batatas_（2n = 4x = 60）都对六倍体甘薯基因组有贡献（Yan et al. 2024）。这些假说尚待利用分相位、单倍型解析的染色体尺度六倍体甘薯基因组加以检验。

除高倍性外，自交不亲和与无性繁殖还导致六倍体甘薯基因组高度杂合。基因组高度杂合通常会导致基因组组装碎片化——即使对二倍体物种也是如此，对短读长组装而言尤为突出（Pryszcz and Gabaldón 2016）。此前有工作尝试利用六倍体甘薯基因组高度杂合的特点，以短读长构建单倍型解析的甘薯基因组（Yang et al. 2017）。然而受短读长的限制，所得的 836 Mb 一致性基因组组装（由于冗余，大于估计的 500 Mb 单倍体基因组大小）并不完整，且包含许多错误组装（Wu et al. 2018），限制了其作为甘薯参考基因组的使用。

== 二倍体近缘种 _I. trifida_ 和 _I. triloba_ 的基因组测序工作

多倍体作物二倍体近缘种较小的基因组和较简单的染色体组成，为基因组研究和育种提供了诸多优势。自交亲和的二倍体物种，如野草莓（_Fragaria vesca_）（Shulaev et al. 2011）和二倍体棉花 _Gossypium raimondii_（Wang et al. 2012），以及六倍体小麦 A 和 D 亚基因组的二倍体祖先 _Triticum urartu_（Ling et al. 2018）和 _Aegilops tauschii_（Luo et al. 2017），都是首先被测定基因组以作为多倍体作物参考基因组的。在更复杂的情况下，对于自交不亲和的二倍体祖先，研究者先培育纯合双单倍体（doubled monoploid）系，再构建马铃薯（The Potato Genome Sequencing Consortium 2011）和现代月季（Saint-Oyant et al. 2018）等多倍体作物的高质量参考基因组。

_I. trifida_ 品系的基因组序列虽早在 2015 年就已发布，但较为零碎和不完整（Hirakawa et al. 2015）。Wu et al.（2018）首次报道了栽培六倍体甘薯二倍体野生近缘种的参考级基因组序列，可在甘薯基因组学资源网站（http://sweetpotato.uga.edu）获取。研究选取 _I. trifida_ NCNSP0306 和 _I. triloba_ NCNSP0323 进行了参考基因组测序。_I. triloba_ NCNSP0323 是一个高度纯合的自交系，源自最初采集于墨西哥米却肯州（Michoacan）的 PI 618966。_I. trifida_ NCNSP0306 是一个自交亲和的近交系，杂合度较低（0.24%），源自最初采集于哥伦比亚马格达莱纳（Magdalena）的 PI 540724。基因组测序主要采用 Illumina 短读长技术。研究产生了来自双端基因组文库和插入片段长度在 2 至 40 kb 不等的配对末端（mate-pair）文库的 Illumina 短读长，用于基因组组装，所得支架的 N50 长度在 _I. trifida_ 和 _I. triloba_ 中分别为 1.2 Mb 和 6.9 Mb。同时还产生了 PacBio 长读长用于补洞，并利用从头组装的 BioNano 图谱对组装进行了改进。最终组装大小分别为 _I. trifida_ 462.0 Mb 和 _I. triloba_ 457.8 Mb，并利用高密度遗传图谱将各自定位并定向到 15 条染色体上。在 _I. trifida_ 和 _I. triloba_ 基因组中分别预测出 32,301 和 31,423 个蛋白编码基因。通过将基因的蛋白序列与多个公共蛋白和结构域数据库比对，超过 88% 的基因被赋予了推测的功能。

高质量的 _I. trifida_ 和 _I. triloba_ 参考基因组使比较基因组分析得以揭示番薯属（_Ipomoea_）谱系特异扩张的基因家族，这些基因家族在贮藏根发育和防御中发挥作用（Wu et al. 2018）。_I. trifida_ 或 _I. triloba_ 基因组内的共线性区段揭示了一个番薯属谱系特有的全基因组三倍化（WGT）事件，发生在大约 4600 万年前（Wu et al. 2018）。对逆境处理诱导基因的功能富集分析表明，该 WGT 事件在适应性中发挥了关键作用。与贮藏根发育相关的关键基因也被发现源于这一 WGT 事件。_I. trifida_ 参考基因组被用于研究六倍体甘薯中参与非生物逆境耐受（Lau et al. 2018；Kitavi et al. 2023）和抗病性（Bednarek et al. 2021）的直系同源基因的表达，为育种和研究提供了候选基因。此外，这些二倍体参考基因组有助于鉴定与栽培六倍体甘薯高 β-胡萝卜素含量相关的基因和等位基因（Wu et al. 2018），以及由物理连锁导致的 β-胡萝卜素与淀粉含量的负相关（Gemenet et al. 2020）。这些发现证明了二倍体 _I. trifida_ 和 _I. triloba_ 参考基因组在支持甘薯农艺性状遗传与分子基础研究方面的稳健性。

六倍体甘薯产生的基因组读长中超过 92% 可比对到二倍体参考基因组上（Wu et al. 2018），从而能够构建超高密度的分相位遗传图谱，以刻画六倍体甘薯的遗传体系（Mollinari et al. 2020）。来自 Mwanga 多样性面板（MDP）的甘薯种质已被广泛用作非洲甘薯育种计划的亲本（David et al. 2018）。MDP 共包含 16 份种质，包括来自乌干达不同地区的育种品系、品种和地方品种，以及少数精选引进品系。以 _I. trifida_ 和 _I. triloba_ 基因组为参考，从这 16 个 MDP 甘薯品系的基因组重测序数据中检出 SNP。所得高密度、稳健的多态标记集证实了六倍体甘薯高度杂合的特性，揭示了这些关键育种品系的群体结构，并改进了对其系统发育关系的界定。六倍体甘薯重测序读长比对到二倍体基因组的深度还揭示了六倍体品系中的染色体畸变。MDP 成员 NASPOT 5 被鉴定为一个双单体型（double monosomic）品系，只有 88 条而非 90 条染色体，并已通过细胞遗传学证实（Wu et al. 2018）。这些结果展示了二倍体参考基因组在刻画六倍体甘薯遗传与基因组特征方面的有用性。

== 染色体尺度单倍型解析六倍体甘薯参考基因组的开发

二倍体参考基因组可以作为多倍体作物现代育种的基础工具。然而，纯合二倍体基因组无法完全代表多倍体基因组中的基因和等位基因多样性，要检测和研究控制重要农艺性状的多倍体特异位点和基因，仍需多倍体参考基因组。基因组组装算法的持续改进，以及能够产生更长、更准确读长的测序技术，结合来自遗传图谱的分相信息，已使对苹果和马铃薯等分相位杂合二倍体基因组进行从头组装成为可能（Sun et al. 2020；Zhou et al. 2020）。然而，由于存在两个以上序列高度相似的单倍型，高度杂合同源多倍体基因组的单倍型分相和染色体水平组装仍具挑战性。染色质构象捕获（Hi-C）测序数据已被用于解析单倍型并实现染色体尺度的同源多倍体组装（Zhang et al. 2018, 2019；Healey et al. 2024）。然而，目前尚无简单直接的标准方法来组装复杂的同源多倍体基因组。例如，在四倍体马铃薯基因组组装中，除了 PacBio 高精度长读长（HiFi）和 Hi-C 数据外，研究者还利用二倍体配子的单细胞测序分离来自不同单倍型的读长，以解决塌缩重叠群并重建全部四个单倍型的序列（Sun et al. 2022）。

为促进甘薯育种与研究，研究选取了包括 Beauregard、Tanzania 和 New Kawogo 在内的六倍体栽培甘薯种质进行基因组测序。利用基于单倍型解析的组装软件 hifiasm（Cheng et al. 2021）和 PacBio HiFi 读长，对这些六倍体基因组进行了从头组装。随后，利用来自 Tanzania 与 Beauregard 杂交（Mollinari et al. 2020）和 Beauregard 与 New Kawogo 杂交（未发表）的全同胞群体构建的分相位遗传图谱以及 Hi-C 数据，进行单倍型分相和假染色体构建。所得的 Beauregard 组装总大小为 2.70 Gb，其中 2.54 Gb 序列（占总组装的 94.1%）锚定到单倍型解析的 90 条染色体上。对 Tanzania 和 New Kawogo，分别组装出 2.78 Gb 和 2.77 Gb，其中 2.53 Gb 和 2.49 Gb 锚定到 90 条染色体上。随后，利用遗传图谱、假染色体上的 Hi-C 接触信号以及 HiFi 读长比对，对错误组装进行了人工校正。对 Beauregard、Tanzania 和 New Kawogo 基因组组装的评估——包括总体通用单拷贝直系同源基因（BUSCO）分析（Simão et al. 2015）、基于 k-mer 的完整性评估，以及基于读长覆盖度推断组装中的塌缩序列——表明这些分相位组装高度完整。

利用自建的甘薯注释流程对 Beauregard、Tanzania 和 New Kawogo 组装进行了基因组注释，在这三个组装中分别预测出 225,111、234,617 和 230,838 个高置信度基因模型，每个单倍型组（一套染色体）中的基因数目为 34,682 至 38,505 个。在预测基因中，超过 99% 的保守植物基因被发现是完整的，表明基因组注释具有高完整性和高质量。这三个基因组组装及预测基因已通过甘薯基因组学资源网站（http://sweetpotato.uga.edu/）向公共和私人研究界开放，作为促进甘薯生物学发现与育种的资源。与二倍体参考基因组相比，这些六倍体甘薯参考基因组为基因组编辑提供了更精确的序列。代表栽培甘薯全部六个单倍型的分相位基因组组装，对于研究剂量效应和等位基因特异表达在赋予目标性状中的作用至关重要。此外，通过比较基因组分析，染色体尺度单倍型解析的组装对于揭示六倍体甘薯的起源也将起到核心作用。

== 迈向甘薯泛基因组

在四倍体马铃薯基因组内部及基因组之间已发现广泛的结构变异（Hoopes et al. 2022）。六倍体甘薯基因组预计也是如此。事实上，甘薯同时表现出基因组内和基因组间的结构变异。例如，我们的比较分析已在同一甘薯基因组的不同单倍型之间检测到大型倒位。此外，在栽培甘薯中还发现了非整倍性，证明了种质之间存在一种极端的“存在/缺失变异”（PAV）（Wu et al. 2018）。

为辅助甘薯复杂生物学性状的遗传分析并捕获因果遗传变异，将构建一个泛基因组，涵盖表现出对比性状、覆盖多种育种兴趣的不同六倍体甘薯种质的变异。最近报道的四倍体马铃薯泛基因组聚焦于基因部分，描述了单倍型组之间以及种质之间的基因含量变异，这些变异导致四倍体马铃薯转录组高度复杂（Hoopes et al. 2022）。我们还假设，与马铃薯类似（Hoopes et al. 2022），无性繁殖的六倍体甘薯将遍布功能失调和有害的等位基因，因为其无法通过减数分裂清除无功能等位基因。除基因 PAV 外，还发现基因之外的基因组变异可以解释相当比例的表型变异，并且若干重要农艺性状被发现受基因调控控制（Rodgers-Melnick et al. 2016；Alonge et al. 2020）。获得多个参考级分相位六倍体甘薯基因组，将为构建基于图的泛基因组提供机会，在单一基因组坐标体系下整合来自多个多样性种质的基因组内和基因组间变异。这一甘薯泛基因组图将捕获基因区和基因间区的大小基因组变异，并能确定它们对表型变异的贡献。它还将为甘薯育种的生物学发现与改良奠定基础。

== 小结

总之，我们开发的二倍体野生近缘种 _I. trifida_ 和 _I. triloba_ 基因组序列有助于加深对六倍体甘薯遗传方式以及重要农艺性状遗传基础的认识。测序技术与计算算法的最新进展使我们能够组装六倍体甘薯的复杂基因组。染色体尺度单倍型解析的六倍体基因组为促进甘薯育种、深入理解复杂性状背后的遗传与分子机制提供了充分机会。未来将开发一个将所有基因组变异整合到单一图中的泛基因组。能够有效利用泛基因组将变异与表型关联起来的生物信息学工具，将有助于实现这些基因组资源在甘薯育种中的潜力。

#heading(level: 2, outlined: false, bookmarked: false)[参考文献]
#refs-wrap[
Alonge M et al (2020) Major impacts of widespread structural variation on gene expression and crop improvement in tomato. Cell 182:145–161.e23

Austin DF (1988) The taxonomy, evolution and genetic diversity of sweet potatoes and related wild species. In: Exploration, maintenance and utilization of sweet potato genetic resources. Report of the first sweet potato planning conference 1987, Lima, Peru. International Potato Centre (CIP), Lima, Peru, pp 27–59

Bayer PE, Golicz AA, Scheben A, Batley J, Edwards D (2020) Plant pan-genomes are the new reference. Nat Plants 6:914–920

Bednarek R, David M, Fuentes S, Kreuze J, Fei Z (2021) Transcriptome analysis provides insights into the responses of sweet potato to sweet potato virus disease (SPVD). Virus Res 295:198293

Cheng H, Concepcion GT, Feng X, Zhang H, Li H (2021) Haplotype-resolved de novo assembly using phased assembly graphs with hifiasm. Nat Methods 18:170–175

David MC et al (2018) Gene pool subdivision of East African sweetpotato parental material. Crop Sci 58:2302–2314

Della Coletta R, Qiu Y, Ou S, Hufford MB, Hirsch CN (2021) How the pan-genome is changing crop genomics and improvement. Genome Biol 22:3

Gemenet DC et al (2020) Quantitative trait loci and differential gene expression analyses reveal the genetic basis for negatively associated β-carotene and starch content in hexaploid sweetpotato [Ipomoea batatas (L.) Lam.]. Theor Appl Genet 133:23–36

Healey AL et al (2024) The complex polyploid genome architecture of sugarcane. Nature 628:804–810

Hirakawa H et al (2015) Survey of genome sequences in a wild sweet potato, Ipomoea trifida (H. B. K.) G. Don. DNA Res 22:171–179

Hoopes G et al (2022) Phased, chromosome-scale genome assemblies of tetraploid potato reveal a complex genome, transcriptome, and predicted proteome landscape underpinning genetic diversity. Mol Plant 15:520–536

International Wheat Genome Sequencing Consortium (2018) Shifting the limits in wheat research and breeding using a fully annotated reference genome. Science 361:eaar7191

Kitavi M et al (2023) Identification of genes associated with abiotic stress tolerance in sweetpotato using weighted gene co-expression network analysis. Plant Direct 7:e532

Lau KH et al (2018) Transcriptomic analysis of sweet potato under dehydration stress identifies candidate genes for drought tolerance. Plant Direct 2:e00092

Li N et al (2023) Super-pangenome analyses highlight genomic diversity and structural variation across wild and cultivated tomato species. Nat Genet 55:852–860

Ling HQ et al (2018) Genome sequence of the progenitor of wheat A subgenome Triticum urartu. Nature 557:424–428

Loebenstein G (2009) Origin, distribution and economic importance. In: The sweetpotato. Springer: Dordrecht, The Netherlands, pp 9–12

Luo MC et al (2017) Genome sequence of the progenitor of the wheat D genome Aegilops tauschii. Nature 551:498–502

Matsumoto T et al (2005) The map-based sequence of the rice genome. Nature 436:793–800

Mollinari M et al (2020) Unraveling the hexaploid sweetpotato inheritance using ultra-dense multilocus mapping. G3 10:281–292

Muñoz-Rodríguez P et al (2018) Reconciling conflicting phylogenies in the origin of sweet potato and dispersal to Polynesia. Curr Biol 28:1246–1256.e12

Muñoz-Rodríguez P et al (2022) Discovery and characterization of sweetpotato’s closest tetraploid relative. New Phytol 234:1185–1194

Pryszcz LP, Gabaldón T (2016) Redundans: an assembly pipeline for highly heterozygous genomes. Nucleic Acids Res 44:e113

Rodgers-Melnick E, Vera DL, Bass HW, Buckler ES (2016) Open chromatin reveals the functional maize genome. Proc Natl Acad Sci USA 113:3177–3184

Roullier C, Benoit L, McKey DB, Lebot V (2013a) Historical collections reveal patterns of diffusion of sweet potato in Oceania obscured by modern plant movements and recombination. Proc Natl Acad Sci USA 110:2205–2210

Roullier C et al (2013b) Disentangling the origins of cultivated sweet potato (Ipomoea batatas (L.) Lam.). PLoS One 8:e62707

Saint-Oyant LH et al (2018) A high-quality genome sequence of Rosa chinensis to elucidate ornamental traits. Nat Plants 4:473–484

Schnable PS et al (2009) The B73 maize genome: complexity, diversity, and dynamics. Science 326:1112–1115

Shulaev V et al (2011) The genome of woodland strawberry (Fragaria vesca). Nat Genet 43:109–116

Simão FA, Waterhouse RM, Ioannidis P, Kriventseva EV, Zdobnov EM (2015) BUSCO: assessing genome assembly and annotation completeness with single-copy orthologs. Bioinformatics 31:3210–3212

Srisuwan S, Sihachakr D, Siljak-Yakovlev S (2006) The origin and evolution of sweet potato (Ipomoea batatas Lam.) and its wild relatives through the cytogenetic approaches. Plant Sci 171:424–433

Sun H et al (2022) Chromosome-scale and haplotype-resolved genome assembly of a tetraploid potato cultivar. Nat Genet 54:342–348

Sun X et al (2020) Phased diploid genome assemblies and pan-genomes provide insights into the genetic history of apple domestication. Nat Genet 52:1423–1432

Tang D et al (2022) Genome evolution and diversity of wild and cultivated potatoes. Nature 606:535–541

The Arabidopsis Genome Initiative (2000) Analysis of the genome sequence of the flowering plant Arabidopsis thaliana. Nature 408:796–815

The Potato Genome Sequencing Consortium (2011) Genome sequence and analysis of the tuber crop potato. Nature 475:189–195

Wang K et al (2012) The draft genome of a diploid cotton Gossypium raimondii. Nat Genet 44:1098–1103

Wang W et al (2018) Genomic variation in 3,010 diverse accessions of Asian cultivated rice. Nature 557:43–49

Wu S et al (2018) Genome sequences of two diploid wild relatives of cultivated sweetpotato reveal targets for genetic improvement. Nat Commun 9:4580

Yan M et al (2024) Haplotype-based phylogenetic analysis and population genomics uncover the origin and domestication of sweetpotato. Mol Plant 17:277–296

Yang J et al (2017) Haplotype-resolved sweet potato genome traces back its hexaploidization history. Nat Plants 3:696–703

Zhang J et al (2018) Allele-defined genome of the autopolyploid sugarcane Saccharum spontaneum L. Nat Genet 50:1565–1573

Zhang X, Zhang S, Zhao Q, Ming R, Tang H (2019) Assembly of allele-aware, chromosomal-scale autopolyploid genomes based on Hi-C data. Nat Plants 5:833–845

Zhao G et al (2019) A comprehensive genome variation map of melon identifies multiple domestication events and loci influencing agronomic traits. Nat Genet 51:1607–1615

Zhou Q et al (2020) Haplotype-resolved genome analyses of a heterozygous diploid potato. Nat Genet 52:1018–1023

Zhou Y et al (2022) Graph pangenome captures missing heritability and empowers tomato breeding. Nature 606:527–534
]
