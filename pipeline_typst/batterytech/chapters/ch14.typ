#import "../template.typ": *

= 第 14 章　钠离子电池技术经济分析：概述与展望
#chapmeta([Marco Ferraro, Giovanni Tumminia], [意大利巴勒莫，CNR—先进能源技术研究所“Nicola Giordano”（ITAE）], [钠离子；锂离子；技术经济分析])


== 14.1 钠离子电池基础原材料

预计到 2025 年全球电池总需求将达到近 1000 GWh/年，到 2030 年将超过 2600 GWh \[1\]。锂离子电池（LIB）的可扩展性是选项之一；然而，随着锂矿物日益短缺及其在全球分布不均 \[2\]，LIB 的长期发展可能受到制约。事实上，由电池应用驱动的原材料需求预计在未来几年将出现前所未有的增长。具体而言，到 2030 年，四种电池金属受这一增长的影响最大：锂增长至 6 倍，钴增长至 2 倍，1 类镍增长至 24 倍，锰增长至 1.2 倍 \[1\]。

在此背景下，钠离子电池（SIB）因其资源丰富、成本效益高和安全性高，可能成为一个重要替代方案。

早期的 SIB 开发与 LIB 开发在 20 世纪 70/80 年代并行进行。随后，由于 20 世纪 90/2000 年代锂离子化学体系具有更高的能量密度，其发展显著放缓 \[3\]。

另一方面，由于出行、移动电子产品和固定式应用的需求快速增长，而供应端可用性有限 \[4, 5\]，锂离子基础原材料存在可得性和价格问题，近期钠离子电池研究迅速成为高度热点，研究论文数量急剧增加即为明证。

SIB 在工作原理、典型电极材料和电解质配方方面与 LIB 最为相似。此外，SIB 原则上可以使用与 LIB 生产线相同的技术，从而降低开发成本并缩短开发周期 \[6\]。SIB 与 LIB 的工作原理相同，区别在于电荷转移依赖钠离子而非锂离子，电极氧化还原反应涉及 Na 而非 Li。两个电极均沉积在金属集流体上，浸入允许离子在电极之间迁移的液体电解质中，并由一层电绝缘、多孔（以允许离子迁移）且防止内部短路的隔膜层隔开 \[3\]。

此外，钠离子化学体系允许将不与钠反应的铝用于负极和正极集流体，从而替代 LIB 中原本用作负极集流体的铜 \[2\]。因此，将集流体从铜改为铝不仅可以大幅降低电芯成本，还能解决过放电问题（尤其是在有机溶液中），并降低电池重量。根据 \[7\]，就锂离子电芯总成本而言，集流体箔的成本占比为铜 11.6%、铝 2.7%。在 SIB 中用铝箔替代铜箔可使电芯材料成本降低约 9%，相应的电池成本降低约 3%。因此，这一替换将带来 55% 的质量降低，但相对于被替换的箔材，体积增加 50%。

另一方面，由于插层问题和缺乏稳定的 Na–C 化合物，商业石墨不能直接用作 SIB 负极 \[8\]，SIB 中负极对总价格的贡献可能显著增加。SIB 常用的一种替代负极是硬碳，尽管按单位质量和体积计，它与钠的反应性低于石墨中的锂。事实上，硬碳的密度低于石墨，因此需要更厚的层压结构；同时由于不可逆容量也更大，需要更多活性材料，这可能增加成本 \[9\]。

尽管不同研究考察了硬碳作为 SIB 负极以使其更实用 \[10–12\]，但商业硬碳的 kg⁻¹ 价格尚不可得。但已有报道称，较高价格来自高成本前驱体 \[10, 11\]。然而，为降低 SIB 成本并提高其性能，已有不同研究关注使用更便宜前驱体（如纤维素、玉米秸秆、酚醛树脂）低成本/高收率合成硬碳 \[10, 12\]。Vaalma 等将 \$15 kg⁻¹ 作为硬碳价格；不过，考虑到目前为提升硬碳性能所做的努力，该价格可降至 \$8 kg⁻¹ \[7, 10\]。

对于电解质，差异相对较小：电解质中的锂含量非常低（1 M LiPF6 有机溶剂溶液为 0.5%），因此用较便宜钠盐的电解质替代它所带来的成本降低潜力也相应较低 \[13\]。

然而，与 LIB 相比，SIB 存在一些缺点，这减缓了其广泛推广，包括更高的氧化还原电位（钠为 −2.71 V，锂为 −3.04 V，均相对于标准氢电极）、更高的原子质量（钠和锂分别为 23 g mol⁻¹ 和 7 g mol⁻¹）以及更大的尺寸（香农离子半径中钠和锂分别为 1.02 Å 和 0.76 Å），这些都会导致理论能量密度降低 \[5, 7\]。在电芯层面，这些因素导致性能下降。

== 14.2 钠离子电池成本分析

虽然文献中已有若干关于锂离子电池材料 \[14\]、电芯和电池包成本的研究，但针对钠离子电池的相关分析相对较少 \[15\]。此外，大多数工作仅孤立地关注材料制备以及电极/电解质的成本，而未考虑整个电芯或电池系统的成本 \[16\]。然而，电芯中活性组分（正极、负极和电解质）的成本占比通常低于 50% \[7\]，而非活性组分（集流体、粘结剂、隔膜等）的成本甚至高于那些电极材料。因此，缺乏成本分析使得难以评估该储能技术的长期可行性。

为获得现实的成本预测，必须针对具有明确 kWh 容量的电池单体进行计算。由于钠的分子量高于锂且尺寸更大，其理论能量密度可能降低，电芯层面的成本可能增加 \[5, 10\]。

Faradion 采用阿贡国家实验室的 BatPaC 模型（一种常用的电池成本模型，涵盖包括 SIB 技术在内的多种常见正极化学体系）开展了详细的成本分析，结果表明制造规模下的材料成本将低于 150 美元 kWh⁻¹ \[17\]。这使钠技术在与最便宜的锂技术相比时具有成本竞争力。Faradion 12 Ah 软包电芯的组件成本构成如下：负极活性材料 = 26%，正极活性材料 = 28%，电解质 = 12%，隔膜 = 3%，集流体 = 13%，制备软包电芯型电池的其他杂项组件 = 18%。

Hirsh 等人 \[18\] 研究了钠离子电池用于电网储能的情形，对多种钠正极化学体系的钠离子电芯进行了成本分析，并与 LiCoO₂ 的成本（每 kWh 美元）进行了比较。计算值与 Faradion 的结果相比非常有利，表明无钴钠离子电池的每 kWh 成本比 LiCoO₂/石墨（他们计算为每 kWh 99 美元）低 40% 至 60%。作者将这一显著成本下降归因于过渡金属元素，特别是 Co 和 Ni：在钠离子正极中可以不使用或尽量减少这些元素，而不会出现相同 B 位组成的锂离子正极中所观察到的性能损害。

Schneider 等人 \[19\] 比较了 LIB 和 SIB 的成本与温室气体排放，报告称当前基于 NMC111|C 的车载 LIB 电芯成本（186 美元 (kWh)）显著低于所评估的钠离子电池替代方案。据作者所述，这一发现主要归因于钠离子电池活性材料较低的比容量和电压，导致每 kWh 容量需要更多材料以及更长加工时间。他们进一步指出，当前 LIB 在温室气体排放方面也更优，并将此事实归因于相同机制。因此，作者指出，钠离子电池只有在达到与 LIB 相当的性能时才具备竞争力。

Vaalma 等人 \[7\] 比较了 SIB 与 LIB 的成本，以 11.5 kWh、7 kW 电池为模型系统，并固定电芯数量。具体而言，作者比较了三种不同化学体系 LIB（LMO–sG（LiMn₂O₄ 与人造石墨）、NCM(622)–nG（Li#sub[1.05]#("(")Ni#sub[0.6]Co#sub[0.2]Mn#sub[0.2])#sub[0.95]O₂ 与天然石墨）和 NCM(622)–SiC（Li#sub[1.05]#("(")Ni#sub[0.6]Co#sub[0.2]Mn#sub[0.2])#sub[0.95]O₂ 与硅/碳复合材料））与三种不同化学体系 SIB（NMO–sHC（β-NaMnO₂ 与标准硬碳）、ASC–PHC（先进钠离子正极材料与磷–硬碳复合材料）和 FSC–aPHC（未来钠离子正极（工作电位相对于 ASC 提高 0.2 V）与先进 PHC））的电芯材料和电池成本。LIB 化学体系的选择旨在说明 LIB 向更高能量密度和更低成本的发展，而 SIB 化学体系则代表当前（NMO–sHC）、先进（ASC–PHC）和未来（FSC–aPHC）SIB 的典型示例。

该研究结果见表 14.1。比较各 LIB 可见，将正极材料从 LMO 换成 NCM(622) 可使电芯材料总成本大幅降低。对于当前 SIB 的示例 NMO–sHC，其电芯材料成本相对于所研究的三种 LIB 显著增加。更具体地说，与天然或人造石墨相比，使用 sHC 时负极成本增加，这是因为其密度较低（sHC 为 1.50 g cm⁻³，石墨为 2.24 g cm⁻³），从而导致电解质成本增加。此外，由于 sHC 的能量密度较低（sHC 和石墨分别为 300 mAh g⁻¹ 和 360 mAh g⁻¹），需要更多活性材料才能达到电池的目标能量，因此负极成本也会增加。最后，sHC 的活性材料价格（15 美元 kg⁻¹）高于天然石墨（10 美元 kg⁻¹）。另一方面，对于更先进的 SIB，计算表明 ASC–PHC 和 FSC–aPHC 的成本大幅下降，原因是其所用负极材料具有更高容量（sHC 为 300 mAh g⁻¹，PHC 为 700 mAh g⁻¹，aPHC 为 900 mAh g⁻¹），尤其是尽管平均工作电位相对于硬碳提高了约 0.2 V，仍具有更高的体积能量密度。同样，所需电解质用量减少也带来了成本的大幅下降。因此，开发具有更高体积能量密度的正、负极材料非常重要，因为这同时会显著降低导电碳、粘结剂的成本，尤其是电解质的成本。

#tabcap("14.1")[模型钠离子电池与锂离子电池的成本比较，假设条件为 11.5 kWh、7 kW 电池 \[7\]]
#block(width: 100%, breakable: false, above: 0.15em, below: 0.35em)[
  #set text(size: 7.6pt)
  #set par(first-line-indent: 0em, justify: false, leading: 0.56em, spacing: 0.4em)
#table(
  columns: (8.13fr, 6.0fr, 8.0fr, 8.0fr, 6.0fr, 6.0fr, 6.0fr),
  stroke: 0.45pt + luma(170),
  inset: (x: 2.7pt, y: 2.1pt),
  align: left + top,
  table.header([], table.cell(fill: luma(236))[#align(center)[#strong[LMO–sG]]], table.cell(fill: luma(236))[#align(center)[#strong[NCM622–nG]]], table.cell(fill: luma(236))[#align(center)[#strong[NCM622–SiC]]], table.cell(fill: luma(236))[#align(center)[#strong[NMO–sHC]]], table.cell(fill: luma(236))[#align(center)[#strong[ASC–PHC]]], table.cell(fill: luma(236))[#align(center)[#strong[FSC–aPHC]]]),
  table.cell(fill: luma(236))[#align(center)[#strong[电芯材料成本（美元）]]],
  [1022],
  [878],
  [841],
  [1164],
  [943],
  [781],
  table.cell(fill: luma(236))[#align(center)[#strong[正极活性材料（%）]]],
  [31],
  [40],
  [43],
  [20],
  [37],
  [37],
  table.cell(fill: luma(236))[#align(center)[#strong[负极活性材料（%）]]],
  [16],
  [13],
  [10],
  [24],
  [12],
  [9],
  table.cell(fill: luma(236))[#align(center)[#strong[碳与粘结剂（%）]]],
  [4],
  [3],
  [3],
  [5],
  [4],
  [4],
  table.cell(fill: luma(236))[#align(center)[#strong[正极集流体（%）]]],
  [3],
  [2],
  [3],
  [3],
  [3],
  [4],
  table.cell(fill: luma(236))[#align(center)[#strong[负极集流体（%）]]],
  [12],
  [10],
  [11],
  [3],
  [4],
  [4],
  table.cell(fill: luma(236))[#align(center)[#strong[隔膜（%）]]],
  [20],
  [18],
  [19],
  [23],
  [25],
  [27],
  table.cell(fill: luma(236))[#align(center)[#strong[电解质（%）]]],
  [15],
  [13],
  [11],
  [22],
  [15],
  [16],
  table.cell(fill: luma(236))[#align(center)[#strong[电池包（美元）]]],
  [2981],
  [2760],
  [2689],
  [3300],
  [2920],
  [2704],
  table.cell(fill: luma(236))[#align(center)[#strong[质量（kg）]]],
  [89.5],
  [68.1],
  [57.9],
  [111.6],
  [78.4],
  [69.4],
  table.cell(fill: luma(236))[#align(center)[#strong[体积（L）]]],
  [51.3],
  [41.3],
  [34.9],
  [73.9],
  [49.3],
  [43.9],
  table.cell(fill: luma(236))[#align(center)[#strong[比能量密度（Wh/kg）]]],
  [128.5],
  [169.0],
  [198.5],
  [103.1],
  [146.8],
  [165.8],
  table.cell(fill: luma(236))[#align(center)[#strong[每单位能量价格（美元/Wh）]]],
  [1022],
  [878],
  [841],
  [1164],
  [943],
  [781]
)
]

就整个电池包而言，NMO–sHC 电池相对于 LIB 显示出不同劣势，如体积、质量和成本增加。另一方面，FSC–aPHC 电芯化学体系在成本方面将与 NCM(622)–SiC 具有竞争力，尽管其质量和体积更高，但这些参数对固定式应用而言可能并不那么关键。

然而，正如作者所述，分析中未考虑寿命、能量效率和安全性对最终电池成本的影响。这些参数对储能系统成本影响很大。例如，成本约 3,000 美元、循环寿命约 5,000 次的 NCM–石墨电池，其每千瓦时成本（0.060 美元 kWh⁻¹）将是成本约 5,000 美元、循环寿命 20,000 次的 LFP–LTO 电池（0.025 美元 kWh⁻¹）的两倍以上。

另一项类似研究由 \[13\] 完成，他们将 BatPaC 从方形电芯模型改为圆柱形 18,650 电芯模型。具体而言，作者将层状氧化物 SIB 电芯与两种不同 LIB 电芯化学体系（镍锰钴酸锂正极和磷酸铁锂正极）进行了比较。研究结果表明，磷酸铁锂电池的每 kWh 储存容量价格最高（229 欧元/kWh），其次是 SIB（223.4 欧元/kWh）。另一方面，镍锰钴酸锂电池因能量密度高而最便宜（168.5 欧元/kWh）。考察电池材料对最终电芯成本（单个 18,650 电芯）的贡献时，SIB 在材料层面的优势更加明显。其中，SIB 的单个电芯成本最低（0.50 欧元/电芯），而 NMC 型电芯的材料最贵（0.72 欧元/电芯）。不过，这些是单个电芯成本，未考虑储存容量。

此外，由于原材料价格波动是电池制造商关注的主要因素 \[20\]，作者对原材料价格变化进行了敏感性分析。结果显示，其对石墨/硬碳价格波动高度敏感，对于负极活性材料占比较高的 SIB 更为严重。在正极材料方面，钴和镍的波动最大。锂和铜尽管价格存在变化且对最终电芯价格影响更强，但属于相对稳定的金属，过去 10 年波动并不剧烈。然而，近期锂价显著上涨，可能由电池需求增长推动，对 LIB 价格的影响可能比先前所指出的更强。因此，实际 NMC 价格高度依赖当前镍市场价，并在很大程度上依赖钴市场价，给未来价格预测带来显著不确定性。由于正极中镍含量高，这种情况也影响 SIB，因此无镍替代 SIB 正极化学体系在这方面可能是有意义的选择。

目前还无法直接比较 LIB 与 SIB 的成本效益，因为 SIB 尚未达到与 LIB 可比的生产规模。事实上，尽管这些系统的商业化和生产相对于 LIB 仍处于非常初期阶段，目前全球仍只有少数公司在为某些细分应用开发商用钠离子电池：

== 参考文献

#refitem(1, [WEF (2019) A vision for a sustainable battery value chain in 2030 unlocking the full potential to power sustainable development and climate change mitigation])
#refitem(2, [Zhang W, Lu J, Guo Z (2021) Challenges and future perspectives on sodium and potassium ion batteries for grid-scale energy storage. Mater Today 50:400–417 https://doi.org/10.1016/j.mattod.2021.03.015])
#refitem(3, [Lebedeva N, Ruiz Ruiz V, Bielewski M, Blagoeva D, Pilenga A (2020) Batteries Technology Development Report 2020])
#refitem(4, [Hwang J-Y, Myung S-T, Sun Y-K (2017) Sodium-ion batteries: present and future. Chem Soc Rev 46:3529–3614 https://doi.org/10.1039/C6CS00776G PubMed])
#refitem(5, [Yabuuchi N, Kubota K, Dahbi M, Komaba S (2014) Research development on sodium-ion batteries. Chem Rev 114:11636–11682 https://doi.org/10.1021/cr500192f PubMed])
#refitem(6, [Tapia-Ruiz N, Armstrong AR, Alptekin H, Amores MA, Au H, Barker J, Boston R, Brant WR, Brittain JM, Chen Y (2021) 2021 roadmap for sodium-ion batteries. J Phys Energy 3:31503 https://doi.org/10.1088/2515-7655/ac01ef])
#refitem(7, [Vaalma C, Buchholz D, Weil M, Passerini S (2018) A cost and resource analysis of sodium-ion batteries. Nat Rev Mater 3:1–11 https://doi.org/10.1038/natrevmats.2018.13])
#refitem(8, [Wen Y, He K, Zhu Y, Han F, Xu Y, Matsuda I, Ishii Y, Cumings J, Wang C (2014) Expanded graphite as superior anode for sodium-ion batteries. Nat Commun 5:1–10 https://doi.org/10.1038/ncomms5033])
#refitem(9, [Goikolea E, Palomares V, Wang S, de Larramendi IR, Guo X, Wang G, Rojo T (2020) Na-ion batteries—approaching old and new challenges. Adv Energy Mater 10:2002055 https://doi.org/10.1002/aenm.202002055])
#refitem(10, [Karabelli D, Singh S, Kiemel S, Koller J, Konarov A, Stubhan F, Miehe R, Weeber M, Bakenov Z, Birke KP (2020) Sodium-based batteries: in search of the best compromise between sustainability and maximization of electric performance. Front Energy Res 8:605129 https://doi.org/10.3389/fenrg.2020.605129])
#refitem(11, [Kim Y, Kim J-K, Vaalma C, Bae GH, Kim G-T, Passerini S, Kim Y (2018) Optimized hard carbon derived from starch for rechargeable seawater batteries. Carbon 129:564–571 https://doi.org/10.1016/j.carbon.2017.12.059])
#refitem(12, [Irisarri E, Amini N, Tennison S, Ghimbeu CM, Gorka J, Vix-Guterl C, Ponrouch A, Palacín MR (2018) Optimization of large scale produced hard carbon performance in Na-ion batteries: effect of precursor, temperature and processing conditions. J Electrochem Soc 165:A4058 https://doi.org/10.1149/2.1171816jes])
#refitem(13, [Peters JF, Peña Cruz A, Weil M (2019) Exploring the economic potential of sodium-ion batteries. Batteries 5:10 https://doi.org/10.3390/batteries5010010])
#refitem(14, [Wentker M, Greenwood M, Leker J (2019) A bottom-up approach to lithium-ion battery cost modeling with a focus on cathode active materials. Energies 12:504 https://doi.org/10.3390/en12030504])
#refitem(15, [Rudola A, Rennie AJR, Heap R, Meysami SS, Lowbridge A, Mazzali F, Sayers R, Wright CJ, Barker J (2021) Commercialisation of high energy density sodium-ion batteries: Faradion’s journey and outlook. J Mater Chem A 9:8279–8302 https://doi.org/10.1039/D1TA00376C])
#refitem(16, [Cao Y, Li M, Lu J, Liu J, Amine K (2019) Bridging the academic and industrial metrics for next-generation practical batteries. Nat Nanotechnol 14:200–207 https://doi.org/10.1038/s41565-019-0371-8 PubMed])
#refitem(17, [Bauer A, Song J, Vail S, Pan W, Barker J, Lu Y (2018) The scale-up and commercialization of nonaqueous Na-ion battery technologies. Adv Energy Mater 8:1702869 https://doi.org/10.1002/aenm.201702869])
#refitem(18, [Hirsh HS, Li Y, Tan DHS, Zhang M, Zhao E, Meng YS (2020) Sodium-ion batteries paving the way for grid energy storage. Adv Energy Mater 10:2001274 https://doi.org/10.1002/aenm.202001274])
#refitem(19, [Schneider SF, Bauer C, Novák P, Berg EJ (2019) A modeling framework to assess specific energy, costs and environmental impacts of Li-ion and Na-ion batteries. Sustain Energy Fuels 3:3061–3070 https://doi.org/10.1039/C9SE00427K])
#refitem(20, [Renard F (2014) Cathode materials cost competition for large scale applications and promising LFP best-in-class performer in term of price per kWh. In: Proceedings of the international conference on olivines for rechargeable batteries, Montreal, QC, Canada, pp 25–28])
#refitem(21, [Broux T, Fauth F, Hall N, Chatillon Y, Bianchini M, Bamine T, Leriche J, Suard E, Carlier D, Reynier Y (2019) High rate performance for carbon-coated Na3V2 (PO4) 2F3 in Na-Ion batteries. Small Methods 3:1800215 https://doi.org/10.1002/smtd.201800215])
