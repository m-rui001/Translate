#import "../template.typ": *

= 第 11 章　开放式电池体系
#chapmeta([Eduardo Sanchez Diéz, Federico Poli, Francesca Soavi], [替代能源合作研究中心（CIC EnergiGUNE），巴斯克研究与技术联盟（BRTA），阿拉瓦科技园，维多利亚-加斯泰斯，西班牙；博洛尼亚大学（Alma Mater Studiorum Universitá di Bologna）“Giacomo Ciamician”化学系，博洛尼亚，意大利；ENERCube，能源、环境与海洋研究中心（Centro Ricerche Energia, Ambiente e Mare），工业研究跨系中心——可再生能源、环境、海洋与能源（CIRI-FRAME）——博洛尼亚大学（Alma Mater Studiorum），拉文纳滨海镇（Marina di Ravenna），拉文纳省（RA），意大利；BETTERY Srl，马萨夫拉，意大利；国家电化学储能参考中心（GISEL）– INSTM，佛罗伦萨，意大利], [氧化还原液流电池；金属；O₂（空气）电池])


== 11.1 氧化还原液流电池

在氧化还原液流电池（RFB）中，电活性物种溶解于溶液（负极电解液和正极电解液）中，储存于单体电池外部的储罐内，并流经由正极和负极集流体构成的电池核心，分别与负极电解液和正极电解液的流动相接触，两者之间由隔膜分隔（图 11.1a）。

#figcetz("11.1", [开放式电池体系示意图：(#strong[a]) 氧化还原液流电池（RFB）和 (#strong[b]) 呼吸式金属空气电池（MAB）], fig111-open())

金属空气电池（MAB）通常由金属负极、浸满电解液的隔膜以及一面暴露于环境的空气（氧气）正极构成（图 11.1b）。为解决仍在制约 MAB 发展的动力学和循环性问题，人们提出了流动式金属空气电池（FMAB）。FMAB 借用 RFB 的设计，由负极电解液和/或正极电解液（仅半个电池或两个半电池）分别作为负极金属物种或氧气的载体 \[1\]。

RFB 的主要优势在于其独特的架构，可实现功率与能量的解耦，同时还便于系统的维护和规模放大。然而，由于活性材料处于溶液中，其溶解度严重限制了系统的能量密度。

在这一开放式体系概念下，人们围绕 SET 计划在成本和耐久性方面的目标提出了多种化学体系，而这些目标主要取决于活性材料的可得性和稳定性 \[1\]。在此背景下，钒基 RFB 凭借其长寿命（20 年）和高性能展现了其优势地位。原材料稀缺是钒需要被替代的主要原因。因此，诸如 H₂/Br₂ 电池这类提供高功率密度和 1.09 V 单体电压的体系也正在走向市场。

另一种方案是所谓的混合氧化还原液流电池，其中至少含有一种在电池内进行沉积/剥离的固体活性材料。Zn/Br 和 Zn/Fe 是这一概念的成功范例 \[2\]，而全铁（约 1.2 V）和全铜（约 0.6 V）RFB 由于所用材料与最常用的钒基化合物相比储量丰富且毒性低，可被视为可持续的选择 \[1\]。沉积过程固有的问题是需要解决的主要障碍。尽管使用固体金属作为负极在能量密度方面具有优势，但其直接后果是功率和能量无法独立调节。

回到传统 RFB，基于有机活性材料的液流电池已被提出作为挑战钒液流电池（VRFB）的真正候选者，并且鉴于碳基材料的普遍存在性，它们可能提供一种全球性解决方案。事实上，从事有机液流电池的初创公司正在蓬勃涌现。

=== 11.1.1 有机化学体系

有机活性材料在 RFB 中的出现打开了一个广阔的化学空间。因此，除了储量丰富和潜在的大规模低成本制造之外，这类化合物的高度可调性是水系有机氧化还原液流电池（AORFB）引起关注的主要原因 \[3\]。

对活性材料的合理设计应能调控氧化还原电位、溶解度、化学与电化学稳定性、反应动力学、重量比容量，甚至跨膜渗透速率。为此，选择活性位点的官能团、引入极性基团以及确定分子量和活性位点数目均可用于调节性能。理想的电解质尚未出现，只能接受折中方案。AORFB 中最重要的实例要么基于醌类，要么基于紫精类负极电解液（表 11.1）。

#tabcap("11.1")[各种 AORFB 参数的比较]
#block(width: 100%, breakable: false, above: 0.15em, below: 0.35em)[
  #set text(size: 8.4pt)
  #set par(first-line-indent: 0em, justify: false, leading: 0.56em, spacing: 0.4em)
#table(
  columns: (14.76fr, 10.5fr, 8.44fr, 10.06fr, 5.0fr),
  stroke: 0.45pt + luma(170),
  inset: (x: 3.4pt, y: 2.7pt),
  align: left + top,
  table.header(table.cell(fill: luma(236))[#align(center)[#strong[电解质 阳极液/阴极液]]], table.cell(fill: luma(236))[#align(center)[#strong[理论电解质容量（Ah L⁻¹）阳极液/阴极液]]], table.cell(fill: luma(236))[#align(center)[#strong[容量衰减（%）day⁻¹]]], table.cell(fill: luma(236))[#align(center)[#strong[电流密度下的 EE（%）（mA cm⁻²）]]], table.cell(fill: luma(236))[#align(center)[#strong[参考文献]]]),
  table.cell(fill: luma(236))[#align(center)[#strong[DPPEAQ/K₄\[Fe(CN)₆\] 碱性 pH]]],
  [26.8/10.7],
  [0.014 (12)],
  [65 (100)],
  [\[5\]],
  table.cell(fill: luma(236))[#align(center)[#strong[DPivOHAQ/K₄\[Fe(CN)₆ 碱性 pH]]],
  [26.8/8.0],
  [0.0018 (16)],
  [85 (100)],
  [\[4\]],
  table.cell(fill: luma(236))[#align(center)[#strong[DHPS/K₄\[Fe(CN)₆\] 碱性 pH]]],
  [37.5/8.3],
  [0.682 (14)],
  [82 (100)],
  [\[6\]],
  table.cell(fill: luma(236))[#align(center)[#strong[(SPrN)₂V/NH₄\[Fe(CN)₆\] 碱性 pH]]],
  [9.6/9.6],
  [0.018 (17)],
  [63 (40)],
  [\[7\]],
  table.cell(fill: luma(236))[#align(center)[#strong[Dex-Vi/BTMAP-Fc 中性 pH]]],
  [40.2/20.1],
  [未观察到（30）],
  [不适用（50）],
  [\[8\]],
  table.cell(fill: luma(236))[#align(center)[#strong[BTMAP-Vi/N2TEMPO 中性 pH]]],
  [13.4/13.4],
  [未观察到（9）],
  [60 (60)],
  [\[9\]],
  table.cell(fill: luma(236))[#align(center)[#strong[(ATBPy)Cl₄/ (TPABPy)Cl₃ 中性 pH]]],
  [26.8/26.8],
  [0.445 (2)],
  [86 (60)],
  [\[10\]]
)
]
#tabnote[#emph[N.O.] 未观察到]

==== 醌–铁体系

醌类分子可按式 11.1 进行快速且可逆的 2e⁻ 和 2H⁺ 转移：

#eqn("11.1")[#eq111-quinone()]

在文献中的众多实例中，蒽醌–铁电对表现出最高的稳定性。近期的研究致力于进一步提升这些化合物的稳定性，使容量衰减低至 0.0018% day⁻¹ \[4\]。这得益于在蒽醌母核结构中引入高稳定性的羧酸根（DBEAQ）、特戊酸根（DPivOHAQ）\[5\] 或膦酸根（DPPE）\[6\] 基团，它们可与亚铁氰化物偶联，实现 1.0 V 的单体电压，并在碱性介质中以高能量效率运行（100 mA cm⁻² 下 \>80%）。缺乏更具竞争力的正极电解液被认为是主要限制；此外，尽管蒽醌类溶解度较高，该体系目前仅在低能量密度电解液（0.5 M 蒽醌）中得到验证。基于类似的反应机理，吡嗪类已被用于碱性电池，与亚铁氰化物偶联时可实现高单体电压（1.2–1.4 V）和良好的电池性能 \[6\]。

==== 中性 pH 下的紫精基体系

联吡啶盐可经历 1e⁻ 或 2e⁻ 还原过程（2）；第一次还原被认为是完全可逆的，而若涉及第二次过程，容量保持率通常较低。紫精的氧化还原平衡不涉及质子，其正极电解液对应物（主要是铁配合物或 TEMPO 衍生物）也是如此。这类电池在接近中性 pH 的温和条件下运行。这可能延长电池组件的耐久性，但由于电解质介质中质子和氢氧根浓度低，也给电导率带来了挑战。因此，中性 pH 体系在 50–100 mA·cm⁻² 电流密度下的能量效率（EE）介于 40% 和 80% 之间。紫精–铁配合物体系的低单体电压（约 0.8 V）\[7, 8\] 是其主要弱点，而最稳定的紫精–TEMPO 体系则采用低能量密度电解液（0.5 M）\[9\]。分子工程工作仍在进行中，已开发出稳定的扩展 2e⁻ 储能联吡啶化合物 \[10\]，有望提升紫精体系的能量密度。

#eqn("11.2")[#eq112-viologen()]

有机材料的稳定性仍存在争议，即使将随时间的容量衰减作为更可靠的参数，不同体系之间的比较也并非易事 \[11\]。循环条件、容量利用率和活性材料浓度等因素都可能影响电解液的稳定性。

在较小范围内，聚合物氧化还原活性材料已被用作减轻跨膜渗透的措施 \[12\]，有机材料也曾与金属负极结合以提升能量密度 \[13\]。然而，在权衡利弊之后，这些趋势仍属于次要选择。

非水系有机氧化还原液流电池（NARFB）也得到了探索。这种全有机电解质理论上可以缓解 RFB 的能量密度问题，因为单体电压可提高到 3 V 以上，且活性材料在有机溶剂中的溶解度显著更高。然而，这一理想情景受到电解质电导率差、高浓度溶液黏度高以及膜与有机溶剂化学相容性低的阻碍。因此，在不牺牲扩散性能的前提下，浓度无法超过 2 M \[14\]。NARFB 通常在低电流密度（\< 40 mA·cm⁻²）\[15\] 或低浓度下运行 \[16\]。

== 11.2 金属空气电池

=== 11.2.1 固定式金属空气电池

金属–空气（氧）电池（MABs）的优势在于利用了自然界中最轻的正极材料：氧气。此外，O₂并不储存在单体电池内部，而是由电池外的空气或储罐持续供给。因此，电池容量不受正极活性物质耗尽的限制。另外，在常规（非流动型）MABs 中，负极是密度极高的薄金属箔。金属负极与 O₂正极的结合使系统的大部分体积可用于负极材料，从而造就了能量密度极高的电池。

目前已提出多种 MAB 电池化学体系，包括基于碱金属、过渡金属和多价金属的体系 \[17–19\]。表 11.2 总结了不同 MABs 的电池反应、金属与放电产物的密度、标称电池电压，以及理论比容量、比能量和能量密度。

Li、Na、K、Mg 和 Al-MABs 的电池电压高于 2 V，因此需要使用非水电解质。对于在水中不稳定的 Li 和 Na，已提出有机/无机杂化电解质。在这类体系中，金属与有机电解质接触，而正极则在水性电解质中工作。负极与正极由固体离子导体隔膜分隔。电池电压低于 2 V 的 Zn-和 Fe-MABs 可采用水性电解质工作，通常使用碱性溶液。

基于金属和氧含量共同评估的比容量取决于每摩尔反应物交换的电子数，并主要取决于金属的原子质量。其范围从 Fe–O₂电池（四电子过程）的 0.46 Ah kg⁻¹到 Li–O₂电池（两电子过程）的 1.17 Ah kg⁻¹，后者采用最轻的金属，即锂。

表 11.2 中列出的所有 MABs 都具有很高的理论比能量密度，约为当今锂离子电池的 2 至 10 倍。在非水系 MABs 中，Li–O₂电池的数值最高，理论上可高达 3.5 kW kg⁻¹。在水系 MABs 中，Zn–O₂最具前景，可达 1.1 kW kg⁻¹。

#tabcap("11.2")[不同 MABs 的电池反应、金属及放电产物密度、标称电池电压、理论比容量、理论比能量和能量密度。能量密度值分别依据金属密度（第一个值）和放电产物密度（第二个值）计算]
#block(width: 100%, breakable: false, above: 0.15em, below: 0.35em)[
  #set text(size: 7.6pt)
  #set par(first-line-indent: 0em, justify: false, leading: 0.56em, spacing: 0.4em)
#table(
  columns: (12.73fr, 7.43fr, 7.43fr, 5.65fr, 7.43fr, 7.67fr, 9.96fr),
  stroke: 0.45pt + luma(170),
  inset: (x: 2.7pt, y: 2.1pt),
  align: left + top,
  table.header(table.cell(fill: luma(236))[#align(center)[#strong[电池反应]]], table.cell(fill: luma(236))[#align(center)[#strong[金属密度（kg L⁻¹）]]], table.cell(fill: luma(236))[#align(center)[#strong[放电产物密度（kg L⁻¹）]]], table.cell(fill: luma(236))[#align(center)[#strong[电池电压（V）]]], table.cell(fill: luma(236))[#align(center)[#strong[理论比容量（Ah L⁻¹）]]], table.cell(fill: luma(236))[#align(center)[#strong[理论比能量（kWh kg⁻¹）]]], table.cell(fill: luma(236))[#align(center)[#strong[理论能量密度（kWh L⁻¹ 金属 产物）]]]),
  table.cell(fill: luma(236))[#align(center)[#strong[2Li + O₂ ⇆ Li₂O₂]]],
  [0.534],
  [2.3],
  [2.96],
  [1.17],
  [3.5],
  [1.9–8.0],
  table.cell(fill: luma(236))[#align(center)[#strong[2Na + O₂ ⇆ Na₂O₂]]],
  [0.968],
  [2.8],
  [2.33],
  [0.69],
  [1.6],
  [1.6–4.5],
  table.cell(fill: luma(236))[#align(center)[#strong[K + O₂ ⇆ KO₂]]],
  [0.890],
  [2.3],
  [2.48],
  [0.37],
  [0.9],
  [0.8–2.2],
  table.cell(fill: luma(236))[#align(center)[#strong[Mg + ¹/₂O₂ + H₂O ⇆ Mg(OH)₂]]],
  [1.738],
  [2.3],
  [3.09],
  [0.92],
  [2.8],
  [4.9–6.6],
  table.cell(fill: luma(236))[#align(center)[#strong[4Al + 3O₂ + 6H₂O ⇆ 4Al(OH)₃]]],
  [2.700],
  [2.4],
  [2.71],
  [1.03],
  [2.8],
  [7.5–6.8],
  table.cell(fill: luma(236))[#align(center)[#strong[Zn + ½ O₂ ⇆ ZnO]]],
  [7.140],
  [5.6],
  [1.65],
  [0.66],
  [1.1],
  [7.7–6.1],
  table.cell(fill: luma(236))[#align(center)[#strong[3Fe+2O₂ ⇆ Fe₃O₄]]],
  [7.874],
  [5.2],
  [1.28],
  [0.46],
  [0.6],
  [4.6–3.1]
)
]

在 MABs 中，负极发生金属的剥离/沉积。在正极，氧还原和析氧反应（ORR/OER）动力学缓慢，需要依靠负载在电极表面上的催化剂（或介质）来促进，电极表面通常为高比表面积的多孔碳。与燃料电池类似，在静态 MABs 中，优化正极三相界面（催化剂–电解质–气体）对于实现高转换效率和在大电流工况下的快速电池响应至关重要。目前，非水系 Li-MABs 的典型放电电流低于 0.5 mA·cm⁻²，水系 Zn-MABs 则低于 500 mA·cm⁻²。在呼吸空气的电池中，O₂向正极的自然扩散缓慢，是导致大电流放电时不可忽视的电池过电压的原因之一。此外，放电过程中，不溶性副产物会沉积在金属负极和空气正极表面，从而使电极钝化、堵塞正极孔隙，并进一步限制氧的扩散。这些钝化产物使 MABs 的放电容量比理论值低达 50%。它们还会导致较高的充电过电压，进而使充电能量效率通常低于 70%。

就金属负极而言，剥离/沉积过程本身会引起金属表面形貌的变化、枝晶的生长以及金属碎裂成颗粒，进而导致电接触和材料的损失。在这方面，电解质可以发挥作用，通过形成合适的固体电解质界面（膜）来保护负极并控制金属的均匀沉积。

=== 11.2.2 流动型金属–空气电池

尽管理论性能令人期待，但要让 MABs 成为成熟技术，仍有许多具有挑战性的问题需要解决。将 MAB 电池化学体系与流动电池设计相结合，形成流动型金属–空气电池（FMABs），可能是一种解决方案。FMAB 单体电池通常由金属负极（锡箔或可流动的负极液）、浸润电解质的隔膜以及可流动的空气（氧）正极组成。负极发生金属的剥离/沉积。在正极侧，富氧电解质流经多孔集流体，氧还原和析氧反应（ORR/OER）在此发生。与静态电池一样，为克服 ORR/OER 的缓慢动力学，多孔电极表面需修饰催化剂或介质。

采用可流动的正极（正极液）是克服 MABs 一些固有挑战的巧妙策略，例如正极处氧扩散缓慢以及不溶性副产物沉积导致的电极钝化 \[1\]。正极液的对流传输可以克服由氧扩散引起的传质限制 \[20, 21\]。为减少由不溶性放电产物（如金属氧化物）沉积引起的集流体钝化，一种有效的策略是采用浆料而非溶液，其中悬浮的颗粒可作为成核中心 \[1, 22\]。此外，为缓解枝晶形成并提高负极的电流密度，一种可能的解决方案是采用负极液浆料 \[23\]。主要缺点在于流场框架的设计并不简单，它在很大程度上取决于电池化学体系以及电解质的流变特性。

如今，锌、铝和锂是 MAFBs 研究活动聚焦的主要金属负极。根据金属的反应活性，水系和非水系电解质介质均已被探索 \[24, 25\]。

Zn-MAFBs 是最成熟的技术。事实上，“Zinc 8”公司目前正在制造 100 kW 系统，目标部署 1 MW，预计价格低于 100 € kW⁻¹。Li-MAFBs 因其极高的理论能量密度，在储能领域前景广阔。

利用储量丰富、易于获取的海水作为正极液，海水电池（SWB）成为低成本、大规模储能的一种有吸引力的选择 \[26–28\]。充电时，正极发生海水的电解（氧化），同时负极侧从海水中提取的 Na⁺离子被还原。海水的盐度约为 3.5%（35 g L⁻¹），其中 Na⁺和 Cl⁻离子占溶解盐的大部分。金属钠需要无水负极液，即含钠基有机盐的非质子溶剂溶液，例如四乙二醇二甲醚（TEGDME）中的 1 M 三氟甲磺酸钠（NaCF₃SO₃），或离子液体溶液中的 0.1 M 双（氟磺酰）亚胺钠（NaFSI）\[27\]。负极液腔室必须与水性正极液腔室物理隔离，同时保持离子接触。因此，采用钠离子导电的固体电解质（如 NASICON）来分隔无水负极腔室和水性正极腔室 \[26–28\]。为改善 ORR 和 OER 的动力学，可采用 Pt/C 和 Ir/Ru 基催化剂 \[29\]。然而，在 SWB 中，正极液中 Cl⁻的存在要求使用合适的集流体以控制其在充电过程中的氧化反应，这带来了额外的问题。

SWB 的理论电池电压较高，约为 3.48 V，已报道的实际电压为 2.2 V。尽管前景极为广阔，但该技术目前仍处于研发阶段，需要努力降低组件成本以实现有效放大 \[26\]。

== 11.3 结论

开放型电池可能改变储存、使用和分配能源的范式。除了固有安全性更高（尤其是与 LIBs 相比）之外，它们还具有极大的灵活性，目前多种材料和电池设计正在开发之中。RFBs 和 MABs 是颇具吸引力的开放体系，有望在固定式储能应用中发挥重要作用。在 RFBs 中，电解质被认为是这些电池最关键的组件，人们正在持续寻找最稳定、最具成本效益、安全且储量丰富的活性材料。因此，基于含有机活性材料的安全水性电解质的体系正在逐步缩小与钒体系的差距，并有潜力与锂体系竞争或共存，以满足全球需求。

即使采用储量丰富的金属，MABs 也有望实现极高的体积能量密度，因为可以利用质量轻且具有多价态的金属。然而，MABs 的循环稳定性和功率较低，仍是其主要限制因素；新兴的流动式和半固态流动式 MABs 可借助 RFB 架构克服这些问题。

== 致谢

F.P. 和 F.S. 感谢以下资助项目：HyFlow Project（欧盟 Horizon 2020 研究与创新计划，资助协议编号 963550）、CO2CARBON – Upscaling carbon nanomaterial production from CO2 emissions（KAVA Call 8，01.01.2022 – 31.12.2023）；SMART – Sustainable MAterials for Redox-flow Technology（EIT Raw Materials Booster Call，项目协议编号 15099-SCLC-2021-5，07/2021 – 12/2021）；Contest M. Startup（2019）；EIT Raw Materials Battery Challenge 2019；H2020-SMEInst-2018-2020-1（资助协议编号 837091，Nessox，01/01/2019 – 30/06/2019）；Climate-KIC；MOST – Sustainable Mobility Center，并获得欧盟 Next Generation EU 资助（PIANO NAZIONALE DI RIPRESA E RESILIENZA (PNNR) Missione 4 Componente 2, Investimento 1.4 D.D. 1033 17/06/2022, CN00000023）。E.S. 感谢欧盟（BEST 项目，资助协议编号 101069676）和巴斯克政府（GV-ELKARTEK2022 KK-2022/00043）的资金支持。

== 参考文献

#refitem(1, [Sanchez-Díez E, Ventosa E, Guarnieri M, Trovò A, Flox C, Marcilla R, Soavi F, Mazur P, Aranzabe E, Ferret R (2021) Redox flow batteries: status and perspective towards sustainable stationary energy storage. J Power Sources 481:228804. https://doi.org/10.1016/j.jpowsour.2020.228804])
#refitem(2, [Arenas LF, Loh A, Trudgeon DP, Li X, Ponce de León C, Walsh FC (2018) The characteristics and performance of hybrid redox flow batteries with zinc negative electrodes for energy storage. Renew Sust Energ Rev 90:992–1016. https://doi.org/10.1016/j.rser.2018.03.016])
#refitem(3, [(a) Chen Q, Lv Y, Yuan Z, Li X, Yu G, Yang Z, Xu T (2022) Organic electrolytes for pH-neutral aqueous organic redox flow batteries. Adv Funct Mater 32:2108777. https://doi.org/10.1002/adfm.202108777 ; (b) Liu Y, Chen Q, Sun P, Li Y, Yang Z, Xu T (2021) Organic electrolytes for aqueous organic flow batteries. Materials Today Energy 20:100634. https://doi.org/10.1016/j.mtener.2020.100634])
#refitem(4, [Wu M, Jing Y, Wong AA, Fell EM, Jin S, Tang Z, Gordon RG, Aziz MJ (2020) Extremely stable Anthraquinone Negolytes synthesized from common precursors. Chem 6:1432–1442. https://doi.org/10.1016/j.chempr.2020.03.021])
#refitem(5, [Ji Y, Goulet MA, Pollack DA, Kwabi DG, Jin S, De Porcellinis D, Ker EF, Gordon RG, Aziz MJ (2019) A phosphonate-functionalized Quinone redox flow battery at near-neutral pH with record capacity retention rate. Adv Energy Mater 9:1900039. https://doi.org/10.1002/aenm.201900039])
#refitem(6, [Hollas A, Wei X, Murugesan V, Nie Z, Li B, Reed D, Liu J, Sprenkle V, Wang W (2018) A biomimetic high-capacity phenazine-based anolyte for aqueous organic redox flow batteries. Nat Energy 3:508–514. https://doi.org/10.1038/s41560-018-0167-3])
#refitem(7, [Luo J, Hu B, Debruler C, Bi Y, Zhao Y, Yuan B, Hu M, Wu W, Liu TL (2019) Unprecedented capacity and stability of ammonium Ferrocyanide Catholyte in pH neutral aqueous redox flow batteries. Joule 3:149–163. https://doi.org/10.1016/j.joule.2018.10.010])
#refitem(8, [Lv XL, Sullivan P, Fu HC, Hu XX, Liu H, Jin S, Li W, Feng D (2022) Dextrosil-Viologen: a robust and sustainable Anolyte for aqueous organic redox flow batteries. ACS Energy Lett 7:2428–2434. https://doi.org/10.1021/acsenergylett.2c01198])
#refitem(9, [Hu B, Hu M, Luo J, Liu TL (2022) A stable, low permeable TEMPO Catholyte for aqueous Total organic redox flow batteries. Adv Energy Mater 12:2102577. https://doi.org/10.1002/aenm.202102577])
#refitem(10, [Huang M, Hu S, Yuan X, Huang J, Li W, Xiang Z, Fu Z, Liang Z (2022) Five-membered-heterocycle bridged Viologen with high voltage and superior stability for flow battery. Adv Funct Mater 32:2111744. https://doi.org/10.1002/adfm.202111744])
#refitem(11, [Brushett FR, Aziz MJ, Rodby KE (2020) On lifetime and cost of redox-active organics for aqueous flow batteries. ACS Energy Lett 5:879–884. https://doi.org/10.1021/acsenergylett.0c00140])
#refitem(12, [Fu H, Zhang C, Wang H, Du B, Nie J, Xu J, Chen L (2022) Stable aqueous redox flow battery assembled in air atmosphere employing an anionic terpolymer as active cathode material. J Power Sources 545:231905. https://doi.org/10.1016/j.jpowsour.2022.231905])
#refitem(13, [Winsberg J, Stolze C, Schwenke A, Muench S, Hager MD, Schubert US (2017) Aqueous 2,2,6,6-Tetramethylpiperidine-N-oxyl Catholytes for a high-capacity and high current density oxygen-insensitive hybrid flow battery. ACS Energy Lett 2:411–416. https://doi.org/10.1021/acsenergylett.6b00655])
#refitem(14, [Shkrob IA, Robertson LA, Yu Z, Assary RS, Cheng L, Zhang L, Sarnello E, Liu X, Li T, Kaur AP, Suduwella TM, Odom SA, Wang Y, Ewoldy RH, Farag HM, Z Y (2021) Crowded electrolytes containing redoxmers in different states of charge: solution structure, properties, and fundamental limits on energy density. J Mol Liq 334:116533. https://doi.org/10.1016/j.molliq.2021.116533])
#refitem(15, [Rhodes Z, Cabrera-Pardo JR, Li M, Minteer SD (2021) Electrochemical advances in non-aqueous redox flow batteries. Isr J Chem 61:101–112. https://doi.org/10.1002/ijch.202000049])
#refitem(16, [Xu D, Zhang C, Zhen Y, Zhao Y, Li Y (2021) A high-rate nonaqueous organic redox flow battery. J Power Sources 495:229819. https://doi.org/10.1016/j.jpowsour.2021.229819])
#refitem(17, [Zhang X, Wang XG, Xie Z, Zhou Z (2016) Recent progress in rechargeable alkali metal-air batteries. Green Energy Environ 1:4–17. https://doi.org/10.1016/j.gee.2016.04.004])
#refitem(18, [Li CS, Sun Y, Gebert F, Chou SL (2017) Current progress on rechargeable magnesium–air battery. Adv Energy Mater 7:1700869. https://doi.org/10.1002/aenm.201700869])
#refitem(19, [McKerracher RD, Ponce de Leόn C, Wills RGA, Shah AA, Walsh FC (2015) A review of the iron-air secondary battery for energy storage. ChemPlusChem 80:323–335. https://doi.org/10.1002/cplu.201402238])
#refitem(20, [Monaco S, Soavi F, Mastragostino M (2013) Role of oxygen mass transport in rechargeable Li/O 2 batteries operating with ionic liquids. J Phys Chem Lett 4:1379–1382. https://doi.org/10.1021/jz4006256 PubMed])
#refitem(21, [Poli F, Ghadikolaei LK, Soavi F (2019) Semi-empirical modeling of the power balance of flow lithium/oxygen batteries. Appl Energy 248:383–389. https://doi.org/10.1016/j.apenergy.2019.04.133])
#refitem(22, [Ruggeri I, Arbizzani C, Soavi F (2018) Carbonaceous catholyte for high energy density semi-solid Li/O 2 flow battery. Carbon 130:749–757. https://doi.org/10.1016/j.carbon.2018.01.056])
#refitem(23, [Pei P, Ma Z, Wang K, Wang X, Song M, Xu H (2014) High performance zinc air fuel cell stack. J Power Sources 249:13–20. https://doi.org/10.1016/j.jpowsour.2013.10.073])
#refitem(24, [Han X, Li X, White J, Zhong C, Deng Y, Hu W, Ma T (2018) Metal–air batteries: from static to flow system. Adv Energy Mater 8:1801396. https://doi.org/10.1002/aenm.201801396])
#refitem(25, [Yu W, Shang W, Tan P, Chen B, Wu Z, Xu H, Shao Z, Liu M, Ni M (2019) Toward a new generation of low cost, efficient, and durable metal–air flow batteries. J Mater Chem A 7:26744–26768. https://doi.org/10.1039/C9TA10658H])
#refitem(26, [Hwang SM, Park JS, Kim Y, Go W, Han J, Kim Y, Kim Y (2019) Rechargeable seawater batteries—from concept to applications. Adv Mater 31:1804936. https://doi.org/10.1002/adma.201804936])
#refitem(27, [Kim Y, Kim GT, Jeong S, Dou X, Geng C, Kim Y, Passerini S (2019) Large-scale stationary energy storage: seawater batteries with high rate and reversible performance. Energy Storage Mater 16:56–64. https://doi.org/10.1016/j.ensm.2018.04.028])
#refitem(28, [Kim Y, Künzel M, Steinle D, Dong X, Kim GT, Varzi A, Passerini S (2022) Anode-less seawater batteries with a Na-ion conducting solid-polymer electrolyte for power to metal and metal to power energy storage. Energy Environ Sci 15:2610–2618. https://doi.org/10.1039/D2EE00609J])
#refitem(29, [Debe MK (2012) Electrocatalyst approaches and challenges for automotive fuel cells. Nature 486:43–51. https://doi.org/10.1038/nature11115 PubMed])
