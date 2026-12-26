#import "../template.typ": *

= 第 10 章　封闭式电池体系
#chapmeta([Akiko Tsurumaki, Sergio Brutti, Giorgia Greco, Maria Assunta Navarra], [罗马第一大学化学系，罗马，意大利], [锂金属负极；固态电解质；超越锂电池])


== 10.1 锂金属电池

在非质子电池的负极上进行锂金属的电化学沉积/剥离，与锂离子嵌入型电极相比，原则上可带来显著的功能提升，这得益于锂金属电极的卓越性能（理论容量 = 3860 mAh g⁻¹，E° = −3.04 V vs. SHE，标准氢电极；相比之下，石墨为 372 mAh g⁻¹，约 −2.9 V vs. SHE）\[1\]。当锂金属负极与嵌入型正极材料（如 LiFePO₄、LiCoO₂、镍锰钴酸锂（NMC）和镍钴铝酸锂（NCA））结合时，可实现 400–600 Wh kg⁻¹ 的高能量密度。锂金属负极也被提出用于锂硫（Li–S）电池和锂氧（Li–O₂）电池，从而进一步提升这些下一代电池化学体系的能量密度。然而，尽管过去五十年全球研究人员付出了巨大的研究努力，二次电池（即可充电电池）中的锂金属电极仍远未达到商业可行性。事实上，存在一些根本性限制，阻碍了锂金属在基于液态、聚合物或晶态组分的非质子电解质中剥离/沉积的可逆性 \[2\]。

在锂金属电池（LMB）技术中，Li 的还原电位低于常规有机电解质。因此，锂金属电极在循环中的库仑效率低于 1。这一事实使电解质成为 LMB 开发中的关键组分。此外，Li 的不均匀沉积形貌和不均匀的电化学溶解会导致枝晶和死锂的形成，降低库仑效率 \[3\]。针对这些源于锂剥离/沉积热力学与动力学的缺陷，人们已提出多种多样的方法。总体而言，锂金属电极的电化学可逆性可通过以下四种主要策略加以提升 \[4\]：

=== 10.1.1 液态电解质中电化学锂剥离/沉积的机理

锂金属是一种极为出色的还原剂，其氧化还原电位为 #emph[E°] = −3.04 V（相对于 SHE）。几乎所有含有适合配制二次电池电解液的极性基团的非质子液体溶剂，在与锂接触时在热力学上都是不稳定的。这一热力学限制使得与锂金属表面接触的溶剂分子会立即通过一种准腐蚀机制发生降解 \[5\]。该降解由一个溶剂分子的不可逆还原所引发：

#diseq[$ "solvent" + "Li" -> "solvent"^(bullet -) + "Li"^+ ("solv") $]

该反应不可避免地通过在电解质中释放溶剂化 Li⁺ 离子而在锂金属表面形成点蚀孔，同时生成处于双重态的不稳定自由基溶剂分子#super[• −]阴离子 \[6\]。这种自由基分子极易与其他溶剂分子发生进一步反应：

#diseq[$ "solvent"^(bullet -) + "solvent" -> ("solvent–solvent")^(bullet -) $]

生成短链自由基聚合物（溶剂–溶剂）#super[• −]。该自由基还可与盐的阴离子（如 LiPF₆）反应，生成不溶性锂盐，如氟化锂：

#diseq[$ "solvent"^(bullet -) + "LiPF"_6 ("solv") -> "LiF" ("solid") + ("PF"_5 "–solvent")^(bullet -) $]

反过来，会生成不稳定的烷基碳酸酯–氟磷酸酯加合物，即 (PF₅–溶剂) #super[• −]，它们极易通过不可逆的多步过程进一步降解，导致不溶性物种的沉淀和/或电解质组成的改变。溶剂分子#super[• −]自由基阴离子的另一种降解途径是在进一步还原的促进下发生分子内断裂，从而生成气态物种（即分子氢、乙烯以及其他小分子挥发性有机物，如甲醛、乙炔等）\[7\]。这些由溶剂分子不可避免的还原所引发的多种自由基链式反应，会非常迅速地导致不溶性无机和有机副产物（如 Li₂CO₃、Li₂O、烷基碳酸锂、酯类等）在锂金属表面沉淀，从而形成一层钝化膜（即天然固体电解质界面膜，n-SEI）\[8\]。这层 n-SEI 会完全钝化锂金属表面，包括点蚀孔内部以及外部区域，但在后者中准腐蚀并不显著。因此，n-SEI 在纳米尺度上不可避免地是不均匀的，其组成和形貌存在显著差异。此外，在锂电极初始的电化学沉积或氧化过程中，还会发生进一步的电解质降解，最终由一层厚厚的钝化 n-SEI 膜使表面完全钝化，这层膜与最初的天然 SEI 一脉相承 \[9\]。

n-SEI 的组成不均匀性源于所谓的“弱点”，在这些位置，有机副产物的积累使局部电阻比电极周围区域更大。这些弱点成为锂金属电化学沉积和锂离子电化学剥离最有利的成核位点。总体而言，在循环过程中，锂金属电极的表面会在 n-SEI 输运性质的局部波动驱动下发生改变，从而使原有的形貌不均匀性加剧，形成枝晶和点蚀孔 \[10\]。

枝晶一旦形成，会显著增大锂金属电极的体积，并沿电场线优先朝对电极方向生长。这种生长会导致内部短路和灾难性的电池失效。此外，枝晶的形成使额外的新鲜锂表面暴露于电解质，从而导致进一步的电解质降解和 n-SEI 的积累。这一机制尤为不利，因为它会在剥离过程中驱动“死锂”的形成。这是因为枝晶在放电过程中可能被电化学溶解，因此被不利的 n-SEI 钝化的一部分金属锂枝晶可能会失去与电极本体的电子接触。不可避免地，这些孤立的锂枝晶无法再进行进一步的电化学反应，从而导致活性物质的损失 \[11\]。

一般而言，在循环之前和循环过程中于锂金属上生长的 n-SEI 应满足若干要求，以抑制枝晶生长、提高沉积/剥离的可逆性并减少死锂的形成，如图 10.1 所示意总结。

#figimg("10.1", [金属锂表面 SEI 层的理想特性 \[12\]], "/figures/fig10.1.png", width: 14.58cm)

遗憾的是，在典型 LIB 电解质中形成的 n-SEI 层无法满足这些要求，而且如前所述，人们已经考虑了多种策略来应对这一挑战，特别是构建人工 SEI 层或改变 n-SEI 的性质。另一种彻底的方法是用固态（电解质）电池取代液体电解质电池。

=== 10.1.2 通过原位形成调控 SEI

SEI 的形成可以通过电解质添加剂来调控，这些添加剂能够改变降解机制，从而在锂金属电极表面形成更均匀、更稳定的钝化膜。这些牺牲性化学物种最初会消耗电极上的一些金属锂，但这种消耗通常是有限的，并且一旦锂电极表面被原位钝化、形成改性固体电解质界面膜（m-SEI）后即会停止。这些电解质添加剂按其主要作用可分为两大类，即还原型和反应型添加剂 \[13\]。

还原型添加剂具有相对较高的氧化还原电位，在锂沉积过程中、在电解质受到任何不利影响之前即被还原 \[14\]。其分解产物形成一层不溶性薄膜，保护电极/电解质界面，其输运性质优于不添加时自发形成的 n-SEI。还原型添加剂又分为两个子类。第一子类是含有不饱和键的活性化合物，如碳酸亚乙烯酯（VC）或氟代碳酸乙烯酯（FEC），可促进聚合有机物种在锂金属电极表面的积累。第二子类包括辅助 SEI 形成的还原剂。这类还原型添加剂在电解质分解副产物沉淀到锂表面之前即被电化学还原。这些添加剂还可以与初始溶剂还原过程中产生的自由基物种反应，从而终止导致 n-SEI 失控形成的自由基链式反应。属于这一类最常见的化学物种是含硫化合物，如环丁砜、亚硫酸乙烯酯或二烷基砜 \[15\]。它们的降解最终生成不溶性的亚硫酸锂或烷基亚硫酸锂。

反应型添加剂通常是具有清除能力的分子。这些物种可以与电解质在与锂表面接触时发生的天然降解自由基链式反应的中间体反应，通过促进具有良好输运性质的电化学惰性物种的积累来改变 SEI 的最终组成。（三甲基硅基）异硫氰酸酯凭借其强亲核特性，可以轻易清除 PF₅ 以及含亚磷酸酯的化合物 \[16\]。

除反应型和还原型添加剂外，还值得一提的是多价阳离子共盐（如 Mg²⁺、Ca²⁺、Zn²⁺、Fe²⁺、In³⁺ 和 Ga³⁺）的可能应用。其中许多阳离子在还原时会与锂形成合金，使整个电极表面的离子输运性质变差。这一效应会降低离子电导率，但可以缓解锂枝晶的失控生长 \[17\]。

=== 10.1.3 人工 SEI 的非原位沉积

提高锂剥离/沉积可逆性的第二种总体策略，是在金属电极表面非原位预形成人工 SEI 层（a-SEI）。这一策略无法完全阻止电解质与锂表面的自发反应，但可以显著减轻其发生，从而大幅降低锂电极表面的化学和形貌不均匀性。一般而言，锂金属电极上的 a-SEI 可以通过原子层沉积（ALD）、曝气处理或在液态前驱体溶液中进行化学涂覆来合成 \[18\]。

ALD 是一种先进的薄膜制备技术，能够在室温或略高于室温的条件下制备均匀的超薄膜 \[19\]。得益于该技术可对人工 SEI（a-SEI）的负载量进行精确控制，最终形成的表面膜极薄。这些超薄膜通常由 Al₂O₃ 构成，在锂的电化学沉积过程中，其首先转化为高电导率的铝酸锂 LiₓAl₂O₃，从而进一步稳定 a-SEI，并显著抑制枝晶生长 \[20\]。

通气处理是一种气相化学沉积方法，使锂金属表面与近乎永久存在的气态物种（如 N₂ 或 O₂）反应，形成均匀的氮化物或氧化物层。由于 Li₃N 是一种电化学稳定且离子传导快速的化学物种，在锂金属表面沉淀形成连续均匀的氮化锂薄膜，能够阻止锂金属与电解质之间的副反应，同时不妨碍锂离子的迁移 \[21\]。

以选定的液体前驱体溶液为起点，可通过所谓的浸渍涂覆或滴铸方法获得 a-SEI。前驱体溶液合适的化学组成可促进形成具有可控组成与表面基团的 a-SEI。事实上，前驱体溶液的组分因与金属锂发生直接化学反应而降解，形成初步的钝化膜 \[22\]。这种 a-SEI 能够缓解循环过程中金属锂表面与电解质之间不可避免的反应性。前驱体溶液的组成可以调控所得 a-SEI 的组成，从而实现对 a-SEI 传输特性与力学性能的控制。文献中已提出的前驱体溶液几乎不胜枚举，均能改善锂沉积/剥离的整体可逆性。在众多可能性中，值得一提的例子是在二甲基亚砜等有机溶剂中使用多磷酸溶液，其可促进形成富含 Li₃PO₄ 的 a-SEI，具有优异的化学稳定性、高杨氏模量（10–11 GPa）和高锂离子电导率 \[23\]。

=== 10.1.4 电极形貌的三维工程化

第三种可能的方法是通过纳米尺度的工程化设计来修饰锂沉积表面的形貌（无论是锂金属还是直接是集流体）。采用机械坚固且化学惰性的三维支架或一般性骨架结构，可促进锂金属的均匀沉积，从而间接限制电解质在新暴露锂表面上的降解 \[24\]。在锂金属电极上涂覆极薄的无定形碳基中空纳米结构，可以调控 Li⁺ 离子向金属表面的传输路径，使锂沉积物在锂或集流体上成核并生长。此外，锂金属可沉积在中空纳米结构内部，与电解质的接触降至最低，从而缓解进一步的降解。另外，使用石墨烯或六方氮化硼层等二维材料，可通过诱导特定的生长形貌和形成定制化的 a-SEI 来调控锂的剥离/沉积反应 \[25\]。

使用开孔泡沫镍作为集流体和锂沉积的支撑体，也是一种有效策略，可容纳传统无基底平面电极所经历的巨大体积变化，实现均匀的锂沉积。事实上，三维开孔泡沫可通过毛细力浸入熔融锂，形成界面电阻最小化的复合支架，并留有空隙以缓冲剥离和沉积过程中的体积变化 \[26\]。

== 10.2 全固态锂金属电池

在锂金属电池（LMB）以及锂离子电池（LIB）中使用市售有机液体电解质，由于其可燃性以及与锂之间强烈的放热反应性，不可避免地带来重大安全问题；一旦发生事故，电池极易自加热，导致灾难性的爆炸。用固体电解质（SE）替代液体电解质，可以极大地解决这一严重缺陷，即使在严重的热、机械或电滥用情况下也能降低火灾和爆炸的风险。作为另一优势，使用兼具隔膜功能的 SE 作为电解质，可提高电池的整体体积能量密度，从而改善整体性能 \[27\]。

SE 的理想性能组合为 \[28, 29\]：

采用锂金属电极的全固态电池（ASS-LMB）被欧盟委员会归类为“第 4b 代电池”。然而，尽管 SE 具有优异的功能性，若干缺陷仍阻碍其超越实验室规模的发展及最终商业化。最主要的挑战包括：与经典液体电解质相比离子电导率不够理想、电极—电解质界面阻抗大，以及 SE 组分对锂金属的电化学不稳定性。

=== 10.2.1 固体电解质的分类

固态电解质可以是无机固体电解质（ISE）、固体聚合物电解质（SPE），或两者的复合材料。前者可进一步分为氧化物型、硫化物型及其他类型（包括氢化物型、硼酸盐型和磷酸盐型）。氧化物型 ISE 具有良好的化学和电化学稳定性，可以设计出空气稳定性好且毒性低的材料。其体相离子电导率快，室温下可达 10⁻³ S cm⁻¹；然而，要达到这一离子电导率，需要在高温下（通常约 1000 °C）进行烧结，以降低电解质颗粒之间的晶界电阻。与此相反，硫化物型 ISE 氧化稳定性低，且在存在水分时反应性高，但仅需在室温下对材料加压（即所谓低温烧结）即可表现出高离子电导率。这是因为尺寸较大的 S²⁻ 拓宽了电解质结构中的离子传导通道，且 S²⁻ 较高的极化性削弱了与 Li⁺ 的相互作用。另一方面，SPE 在制造工艺上具有若干优势，例如可简便地制备大面积薄膜、易于与电极形成无缝界面，以及可在环境空气中操作。然而，除形成凝胶聚合物电解质的组合外，很难找到合适的聚合物基体与添加盐的组合，使其离子电导率超过 ISE。

=== 10.2.2 固体电解质的离子传导机制

ISE 通常由两个亚晶格组成：由不可动离子构成的晶体骨架和可动离子亚晶格 \[30\]。因此，Li⁺ 离子在基本静态的骨架中通过离子跳跃（即 Grotthuss 机制）迁移，这有利于更快的离子传导。晶体固体中的可动物种需要通过周期性的瓶颈位点，这决定了迁移能。为降低能垒并实现更快的离子传导，以下因素至关重要：(1) 可动离子及其跳跃位点的数量以及可动离子的空位，(2) 瓶颈位点的大小，(3) 可动离子亚晶格的结构有序度，(4) 亚晶格中高极化性阴离子的存在 \[31\]。在玻璃态无机材料中，离子传导机制与晶体结构中的十分相似。局域位点上的离子被激发至邻近位点后，在宏观尺度上集体扩散。与此不同，在 SPE 中，Li⁺ 离子的迁移由主体聚合物的动力学介导，即所谓载运机制，因此离子传导被限制在相对缓慢的速度。聚合物链的链段运动产生自由体积，使由聚合物极性基团配位的离子得以迁移；在链段运动的推动下，离子从一个配位位点迁移到另一个配位位点。在这种情况下，离子电导率强烈依赖于主体聚合物的结晶度。

=== 10.2.3 无机固体电解质的开发

离子在晶体固体中的扩散受迁移离子的价态和离子半径的显著影响，因为这两者会影响可动离子与构成结构骨架的阳离子之间的静电相互作用 \[31\]。除此之外，构成主体骨架的配体和金属的性质对无机固体电解质（ISE）的性能也有重大影响，因为它们决定了离子迁移通道的尺寸。就 Li⁺ 扩散而言，由于控制离子扩散的瓶颈尺寸已被证明能够有效提高 Li⁺ 电导率并降低活化能，因此在给定结构框架内通过阳离子取代进行结构调控的研究得到了广泛开展。在本节和表 10.1 中总结了其中最受关注的 Li⁺ 导体，包括钠超离子导体（NASICON）型、石榴石型和钙钛矿型等氧化物，以及硫化物超离子导体（thio-LISICON）型、Li₁₀MP₂S₁₂（LGPS）型、硫银锗矿型和 Li₇P₃S₁₁ 型等硫化物。

#tabcap("10.1")[不同类型无机固态电解质（ISE）的特性]
#block(width: 100%, breakable: false, above: 0.15em, below: 0.35em)[
  #set text(size: 8.0pt)
  #set par(first-line-indent: 0em, justify: false, leading: 0.56em, spacing: 0.4em)
#table(
  columns: (9.0fr, 9.0fr, 13.0fr, 10.68fr, 12.62fr, 5.0fr),
  stroke: 0.45pt + luma(170),
  inset: (x: 3.0pt, y: 2.3pt),
  align: left + top,
  table.header(table.cell(fill: luma(236))[#align(center)[#strong[结构类型]]], table.cell(fill: luma(236))[#align(center)[#strong[基本结构]]], table.cell(fill: luma(236))[#align(center)[#strong[具体组成]]], table.cell(fill: luma(236))[#align(center)[#strong[室温电导率/ S cm⁻¹]]], table.cell(fill: luma(236))[#align(center)[#strong[优点/缺点]]], table.cell(fill: luma(236))[#align(center)[#strong[\[文献\]]]]),
  table.cell(colspan: 6, fill: luma(236))[#align(center)[#strong[#emph[氧化物]]]],
  table.cell(rowspan: 3, fill: luma(236))[#align(center)[#strong[NASICON]]],
  table.cell(rowspan: 3)[AM₂(PO₄)₃，A 位为 Li⁺],
  [LiTi₂(PO₄)₃],
  [2 × 10⁻⁶],
  table.cell(rowspan: 3)[空气稳定性高/因 Ti⁴⁺ 耐还原性差而与锂金属负极不兼容],
  [\[32\]],
  [Li₁₊ₓAlₓTi₂₋ₓ(PO₄)₃ (LATP)],
  [\~ 3 × 10⁻³ (x = 0.3)],
  [\[31\]],
  [Li₁₊ₓAlₓGe#sub[2–x]#("(")PO₄)₃ (LAGP)],
  [1.0 × 10⁻³ (x = 0.5)],
  [\[33\]],
  table.cell(rowspan: 4, fill: luma(236))[#align(center)[#strong[石榴石型]]],
  table.cell(rowspan: 4)[A₃B₂(XO₄)₃，X 位为 Li⁺],
  [Li₇La₃Zr₂O₁₂ (LLZO)],
  [1.63 × 10⁻⁶（四方相）],
  table.cell(rowspan: 4)[对锂金属稳定/疏锂],
  [\[34\]],
  [Li₇La₃Zr₂O₁₂ (LLZO)],
  [2.44 × 10⁻⁴（立方相）],
  [\[32\]],
  [Li#sub[6.24]Al#sub[0.24]La₃Zr₂O#sub[11.98]],
  [4 × 10⁻⁴],
  [\[35\]],
  [Li#sub[6.4]Ga#sub[0.2]La₃Zr₂O₁₂],
  [1.32 × 10⁻³],
  [\[35\]],
  table.cell(fill: luma(236))[#align(center)[#strong[钙钛矿型]]],
  [ABO₃，A 位为 Li⁺],
  [Li₃ₓLa#sub[2/3–x]□#sub[1/3–2x]TiO₃ (0 \< x \< 0.167, LLTO)],
  [∼10⁻³],
  [存在晶界电阻，因 Ti⁴⁺ 而与锂金属负极不兼容],
  [\[32\]],
  table.cell(colspan: 6, fill: luma(236))[#align(center)[#strong[#emph[硫化物]]]],
  table.cell(fill: luma(236))[#align(center)[#strong[Thio-LISICON]]],
  [LiₓM#sub[1–y]M’#sub[y]S₄],
  [Li#sub[3.25]Ge#sub[0.25]P#sub[0.75]S₄],
  [2.2 × 10⁻³],
  table.cell(rowspan: 4)[离子电导率高（仅经压制后）/与水分和锂接触时稳定性有限],
  [\[36\]],
  table.cell(fill: luma(236))[#align(center)[#strong[LGPS]]],
  [Li₁₀MP₂S₁₂],
  [Li#sub[9.54]Si#sub[1.74]P#sub[1.44]S#sub[11.7]Cl#sub[0.3]],
  [2.5 × 10⁻²],
  [\[32\]],
  table.cell(fill: luma(236))[#align(center)[#strong[硫银锗矿型]]],
  [Li₆PS₅X],
  [Li₆PS₅Cl Li₆PS₅Br],
  [1.9 × 10⁻³ 6.8 × 10⁻³],
  [\[36\]],
  table.cell(fill: luma(236))[#align(center)[#strong[Li₇P₃S₁₁]]],
  [Li₂S–MSₙ],
  [Li₇P₃S₁₁],
  [1.7 × 10⁻²],
  [\[37\]]
)
]

==== NASICON 型（如 LATP/LAGP）

NASICON 型 Li⁺ 导体的通式为 AM₂(PO₄)₃，其中 A = Li，M = Ge、Ti、Zr 等，形成由 MO₆ 八面体与 PO₄ 四面体通过共享顶点交替连接而成的三维骨架 \[31\]。锂离子占据结构中的两个不同位置，即所谓的 A1 和 A2 位，其迁移通过在这两个位置之间的离子跳跃实现。离子运动的限制来自分隔 A1 和 A2 位的三角形氧窗口，即所谓的瓶颈 \[38\]。因此，优化瓶颈尺寸可有效提高离子电导率并降低其活化能。

针对这一问题的第一种策略是在 AM₂(PO₄) 结构中使用较大的 M 离子 \[33\]。例如，LiGe₂(PO₄)₃ 的离子电导率仅为 6.62 × 10⁻⁹ S cm⁻¹ \[32\]。而在 LiTi₂(PO₄)₃ 和 LiZr₂(PO₄)₃ 中，Ge⁴⁺ 被更大的离子取代，其室温离子电导率分别提高到 2 × 10⁻⁶ S cm⁻¹ 和 3.8 × 10⁻⁵ S cm⁻¹。第二种策略是异价取代，得到 A₁₊ₓM′ₓM#sub[2–x]#("(")PO₄)₃，其中 M′ = Al、Ga、La 等。这提高了 Li⁺ 的浓度及其迁移率 \[33\]。由于离子半径失配会导致二次相的生成，M³⁺ 的浓度需限制在约 15%（x = 0.3）以内 \[31\]。已知 Al 掺杂的 NASICON 型材料，如 Li₁₊ₓAlₓTi₂₋ₓ(PO₄)₃（LATP）和 Li₁₊ₓAlₓGe#sub[2–x]#("(")PO₄)（LAGP），分别表现出约 3 × 10⁻³ S cm⁻¹（x = 0.3 时）\[31\] 和 1.0 × 10⁻³ S cm⁻¹（x = 0.5 时）的离子电导率 \[33\]。LATP 和 LAGP 在较高电位下和空气中均稳定，但由于 Ti⁴⁺ 易被还原，它们在低电位下不稳定。通过构建基于聚合物、LiPON 或其他 ISE 的保护层，可以使这类材料与锂金属负极配合使用 \[39\]。

==== 石榴石型（如 LLZO）

石榴石型材料的通式为 A₃B₂(XO₄)₃，其中 A = Ca、Mg、Y、La 等，B = Al、Fe、Ga、Ge、Mn、Ni、V 等，X = Si、Ge、Al 等，分别形成以 A、B、X 阳离子为中心的八配位、六配位和四配位结构 \[32\]。具有 Li⁺ 导电性的石榴石的通式组成为 A₃B₂(LiO₄)₃。通过异价掺杂可以提高 Li⁺ 含量，已报道了多种不同化学计量的材料，如 Li3 系列 Li₃Ln₃Te₂O₁₂（Ln = Y、Pr、Nd 等）、Li5 系列 Li₅La₃M₃O₁₂（M = Nb、Ta、Sn 等）、Li6 系列 Li₆ALa₂M₂O₁₂（A = Ca、Sr、Ba 等，M = Nb、Ta 等）以及 Li7 系列 Li₇La₃M₂O₁₂（M = Zr、Sn、Hf 等）\[32\]。Li⁺ 浓度大于 3 的石榴石，例如 Li₇La₃Zr₂O₁₂（LLZO），被称为填隙型锂石榴石 \[40\]。在这些填隙型锂石榴石（即 Li5–7 系列）中，Li⁺ 同时占据四面体和高度畸变的八面体配位位置，而在常规石榴石（即 Li3 系列）中，Li⁺ 仅占据四面体配位。处于八面体位置的锂离子易于迁移，而处于四面体位置的则不然。

对于包括 LLZO 在内的 Li7 系列石榴石型材料，除具有完全有序锂占位的四方相外，材料还可呈现锂排列无序的立方相 \[32, 35\]。立方结构的形成对于实现高离子电导率至关重要。已知铝掺杂可稳定 LLZO 的立方相，并使其 Li⁺ 电导率比未掺杂的四方相 LLZO 提高一至两个数量级 \[35\]。此外，通过掺杂 Ga³⁺，离子电导率可提高至 1.32 × 10⁻³ S cm⁻¹ \[35\]。在电化学稳定性方面，石榴石型电解质对锂金属表现出稳定性，这一点十分有利。然而，LLZO 是疏锂的 \[41\]，会形成具有高电荷转移电阻的界面相。已知将锂在 170–175 °C 下软化（比锂熔点低约 5–10 °C）\[1\]，以及形成亲锂涂层（如基于离子液体或聚合物的涂层）\[42, 43\]，是解决这一问题的有效方案。与正极的界面处也报道了不稳定性。在这种情况下，形成涂层同样能有效防止电解质被氧化。

==== 钙钛矿型（如 LLTO）

钙钛矿结构可描述如下：ABO₃，其中 A 位离子（通常为二价碱土金属离子）位于立方结构的角上，B 离子（通常为过渡金属离子，如 Ti⁴⁺）位于体心，氧原子位于面心位置。基于这一骨架，A 位周围形成十二配位，B 位周围通过彼此共享顶点形成六配位（BO₆）\[31\]。用三价稀土元素（如 La³⁺）和一价 Li⁺ 取代 A 位的二价碱土金属离子，即可获得 Li⁺ 导体。与其他 ISE 一样，需要控制离子传导的瓶颈尺寸以提高离子电导率，这可以通过在 A 位引入较大的稀土或碱土金属离子来实现 \[31\]。材料中空位的存在也能提高体相电导率，例如 Li₃ₓLa#sub[2/3–x]□#sub[1/3–2x]TiO₃（LLTO，0 \< x \< 0.167，□ 表示空位），其室温体相电导率约为 10⁻³ S cm⁻¹。在这类材料中，形成富 La 层和贫 La 层（即富 Li 层）并交替堆叠。在这种结构中，Li⁺ 的传输被限制在富 Li 层内，层间的传输极少，这使 Li⁺ 的传输被限制为二维。在多晶结构中，各晶粒内的富 Li 层取向不一致，这使材料的离子电导率比体相低一至两个数量级 \[44\]。正如在其他含 Ti⁴⁺、耐还原性较差的材料中观察到的那样，LLTO 在低电位区不稳定，因此与锂金属负极不兼容。为此，已有用 Sn⁴⁺、Zr⁴⁺、Mn⁴⁺ 和 Ge⁴⁺ 对 Ti⁴⁺ 进行部分或完全取代的报道。这些改性需要在不生成二次相且不降低材料中 Li⁺ 浓度的前提下进行 \[45\]。

==== Thio-LISICON 型与 LGPS 型

Thio-LISICON 型电解质可通过在 LISICON 结构中用 S²⁻ 取代 O²⁻ 获得，具体而言是由 LiₓM#sub[1–y]M′#sub[y]O₄ 转变为 LiₓM#sub[1–y]M′#sub[y]S₄（M = Si 或 Ge；M′ = P、Al、Zn、Ga 等）\[29\]。与 LISICON 电解质相比，thio-LISICON 型电解质表现出更高的离子电导率 \[31\]。这是由于硫离子具有更大的尺寸和更高的极化率，正如前文在固体电解质分类中所讨论的那样。根据阳离子的价态，可以调控结构中的锂空位，从而显著影响 Li⁺ 的传导 \[46\]。thio-LISICON 家族的最高电导率可达 2.2 × 10⁻³ S cm⁻¹，即 Li#sub[3.25]Ge#sub[0.25]P#sub[0.75]S₄ 的情况 \[36\]。Thio-LISICON 型电解质面对锂金属时往往不稳定。然而，其高离子电导率使这类电解质成为未来全固态电池的潜在 ISE。

Li₁₀MP₂S₁₂（M = Si、Ge 或 Sn）和 Li₁₁Si₂PS₁₂ 常被视为硫代-LISICON 型电解质之一 \[31\]。然而，硫代-LISICON 型与这些电解质具有不同的晶体结构，具体而言，前者基于正交晶系，后者基于四方晶系 \[47\]，因此可视为不同类别的材料，即 LGPS 型。该电解质由 (Ge/P)S₄ 四面体与 LiS₆ 八面体交替排列构成，通过共享公共棱边沿 c 轴形成一维链。这些线性链之间通过 PS₄ 四面体与 LiS₆ 八面体共享顶点而相互连接 \[36\]，形成骨架结构。锂离子位于骨架结构的空隙中，形成 LiS₄ 四面体，并沿 c 轴构成可供 Li⁺ 传导的一维 LiS₄ 链。除该传导通道外，Li⁺ 还可通过 LiS₆ 四面体在相邻传导路径之间扩散。异价掺杂可提高离子电导率，其中 Li#sub[9.54]Si#sub[1.74]P#sub[1.44]S#sub[11.7]Cl#sub[0.3] 的离子电导率达到 2.5 × 10⁻² S cm⁻¹ \[32\]。

==== 硫银锗矿型

锂硫银锗矿 Li₆PS₅X（X = Cl、Br 或 I）也是硫化物基 Li⁺ 导体之一，具有 X⁻ 的面心立方晶格，其中 PS₄ 四面体如同被阴离子隔离般分布 \[31\]。Li⁺ 离子形成 Li₆S 八面体，并分布于其余的四面体间隙中 \[31\]。对于 Li₆PS₅Cl 和 Li₆PS₅Br，由于存在 X⁻/S²⁻ 位置无序，卤素离子可部分占据 Li₆S 八面体中 S²⁻ 的位置，从而显著促进 Li⁺ 的迁移。因此，退火后的 Li₆PS₅Cl 和 Li₆PS₅Br 分别表现出 1.9 × 10⁻³ S cm⁻¹ 和 6.8 × 10⁻³ S cm⁻¹ 的高离子电导率 \[36\]。与之相反，由于 I⁻ 尺寸较大，Li₆PS₅I 中不发生位置无序，退火后的 Li₆PS₅I 仅表现出 4.6 × 10⁻⁷ S cm⁻¹ 的低离子电导率 \[36\]。

==== Li 7 P 3 S 11 型

Li₇P₃S₁₁ 是玻璃陶瓷型硫化物基电解质，可通过 Li₂S–P₂S₅ 二元混合物形成的玻璃态电解质结晶化获得。通过机械研磨技术混合的 Li₂S–MSₙ 二元混合物，如 Li₂S–P₂S₅、Li₂S–B₂S₃ 和 Li₂S–SiS₂，呈现玻璃态相，室温电导率为 10⁻⁵–10⁻⁴ S cm⁻¹。通过热处理可将电导率提高至 10⁻³–10⁻² S cm⁻¹ 量级，因为玻璃态电解质在结晶过程中发生软化并降低了晶界电阻 \[36\]。其中，以 70% Li₂S–30% P₂S₅ 摩尔比获得的 Li₇P₃S₁₁ 表现出约 1.7 × 10⁻² S cm⁻¹ 的离子电导率 \[37\]。Li₇P₃S₁₁ 由 P₂S₇⁴⁻ 双四面体和轻微畸变的 PS₄ 四面体组成。P₂S₇⁴⁻ 多面体易于涨落的固有柔性使材料中 Li⁺ 能够快速迁移 \[48\]。Li₇P₃S₁₁ 相的离子电导率高于主要含 PS₄³⁻ 的高电导率硫代-LISICON \[45\]。

总体而言，硫化物型 ISE 具有相当高的离子电导率，但其缺点是不稳定。已知多种 Li₂S–P₂S₅ 二元体系在暴露于水分时会产生 H₂S \[45\]。此外，在与锂金属的界面处，通常会形成包括 Li₂S、Li₃P、Li₁₇Ge₄ 和多磷化物在内的多种固相，解决该问题最常用的方法是在锂金属表面形成 a-SEI \[1\]。同样，在正极侧，形成保护层（即所谓的缓冲层）也行之有效，该层通常基于金属锂氧化物（如 LiNbO₃、Li₂ZrO₃）或硼酸锂（如 Li₃B₁₁O₈）\[1\]。

=== 10.2.4 固态聚合物电解质

具有适宜物理化学与力学性能的非溶胀干态聚合物固态电解质（即所谓的 SPE）易于加工成薄型隔膜。与 ISE 相比，SPE 的优势在于制备简便、可扩展性更好、安全性高以及形状灵活。一些高极性聚合物，如聚环氧乙烷（PEO）和聚碳酸亚乙酯（PEC），可溶解多种锂盐，如三氟甲磺酸锂（LiCF₃SO₃）、双（氟磺酰）亚胺锂（LiFSI）和双（三氟甲磺酰）亚胺锂（LiTFSI）。在聚合物基体中解离的阳离子和阴离子均可迁移，因此 SPE 表现为双离子导体。由于聚合物基体中的离子迁移依赖于聚合物链的链段运动，其主要发生在玻璃化转变温度（#emph[T]#sub[g]）以上聚合物基体的非晶部分。在此温度范围内，SPE 的离子电导率约为 10⁻³–10⁻⁴ S cm⁻¹。为降低 #emph[T]#sub[g] 同时保持固态，人们采取了共聚、引入支链结构和交联等手段 \[49\]。此外，使用无机添加剂，如 Al₂O₃-、ZrO₂-、TiO₂-、SiO₂- 和 Li⁺-导电陶瓷填料（即 ISE），已被证实可提高离子电导率，并主要增强所得聚合物膜的机械强度 \[50\]。

尽管具有上述有前景的特性，但许多缺点仍阻碍着 SPE 在锂金属电池（LMB）中的应用，例如：

目前人们正致力于解决这些问题。将羧酸根、磺酸根、磺酰亚胺等阴离子结构固定在聚合物主链上，可使 SPE 的 #emph[t]#sub[Li+] 达到 1。在这种情况下，被固定的阴离子与 Li⁺ 的有效解离对离子传导至关重要。近年来，在 SPE 中固定磺酰亚胺成为材料开发的主流，因为阴离子的离域负电荷有利于离子解离 \[51\]。此外，由于阴离子结构附近扩大的共轭结构可减弱离子间相互作用，人们设计了几种在对位带有官能结构的聚苯乙烯衍生物作为 Li⁺ 导电 SPE \[51\]。

除 PEO 外，PEC 也被提出并验证为一种潜在的聚合物基体，其兼具良好的物理化学性能和令人满意的电导率，甚至在低温下也是如此。与 PEO 相比，PEC 还表现出更好的阳极稳定性，从而允许使用层状氧化物等高电压正极。另一方面，PEC 的机械性能抵消了这些优势，在锂金属一侧会发生明显的枝晶生长 \[52\]。在这种情况下，采用具有不同功能的双层或多层聚合物结构可能有助于锂金属的均匀沉积/剥离，从而抑制枝晶生长。

== 10.3 钠电池与钠离子电池

=== 10.3.1 基于钠金属的电池技术

在 LIB 的各类新兴替代电池技术中，钠基电池，特别是钠金属电池（NMB）、钠离子电池（NIB）、全固态钠金属电池（ASS-NMB）、Na–S 电池和 Na–O₂ 电池，展现出诸多诱人的优势，如前驱体可持续、原材料供应有保障，以及原则上成本低廉 \[53–56\]。

图 10.2 展示了最常见的钠电池的示意图 \[55\]。NIB 由多孔的无钠负极、液态电解质和富钠正极组成；与 LIB 一样，整个电池以放电态组装（图 10.2a）。最常见的负极是由嵌入型活性材料构成的复合薄膜，但转换型和合金化型材料也已被提出并测试。在电池的另一侧，最常见且已成功测试的正极材料是层状三元氧化物，其利用 Mn⁴⁺/Mn³⁺、Ni⁴⁺/Ni³⁺ 或 Co⁴⁺/Co³⁺ 等氧化还原反应驱动 Na⁺ 离子的可逆嵌入/脱出。至于液态电解质，基于有机碳酸酯溶液、与 LIB 配方高度相近的电解质，只需将锂盐替换为钠盐，即可用于 NIB。与 LIB 相比，NIB 的一个诱人优势是可以用 Al 代替 Cu 作为负极集流体，这得益于 Al 在高于 Na⁺/Na 沉积/剥离氧化还原电位时无法与 Na 形成合金 \[57\]。

#figimg("10.2", [最常见的钠电池概念示意图：（#strong[a]）钠离子电池，（#strong[b]）固态钠金属电池，（#strong[c]）Na/O₂，以及（#strong[d]）Na/S \[55\]（许可证号 5,396,641,494,902）], "/figures/fig10.2.png", width: 16.2cm)

ASS-NMBs 采用与 NIB 类似的正极和负极，而电解质为固体复合材料（图 10.2b）。ASS-NMBs 因其显著改善的热稳定性而被认为是一种有前景的未来电池技术，尽管其性能仍有提升空间。其他先进体系包括 Na–O₂ 和 Na–S 电池。前者利用钠金属在负极侧的沉积/剥离反应，而与 O₂ 接触的多孔导电碳基复合材料则用作正极，如图 10.2c 所示。其电解质可以是水系或非质子型。后者即 Na–S 电池，其构型与 Na–O₂ 电池非常相似，最主要的区别在于正极采用硫–碳复合材料，并且仅使用液态或固态非质子电解质。

本节概述了最先进的钠电池，它们是一种颇具吸引力的解决方案，在许多未来应用中几乎适合取代锂离子技术 \[53–56\]。

=== 10.3.2 迈向钠离子电池：正极材料

NIB 正极活性材料的研究可以借鉴此前针对 LIB 的所有类似研究。表 10.2 直观地总结了 NIB 许多最有前景的正极材料的相对优势，包括 O3-NaMO₂ 和 P3-NaₓMO₂、普鲁士蓝类似物（PBA）、钒酸钠磷酸盐（NVP）和钒酸钠氟磷酸盐（NVPF），它们分别属于层状氧化物（O3-NaMO₂ 和 P3-NaₓMO₂）、杂化材料（PBA）和多阴离子相（NVP 和 NVPF）\[55, 58–61\]。

#tabcap("10.2")[最有前景的 NIB 正极性能比较。符号的不同颜色代表性能高（绿色）、中等（橙色）和差（红色）。化合物的缩写在正文中说明 \[55\]（许可证号 5,396,641,494,902）]
#block(width: 100%, breakable: false, above: 0.15em, below: 0.9em)[
  #align(center, image("/figures/tab10.2.png", width: 16.2cm))
]

==== 层状氧化物

这类材料具有二维层状结构，Na 离子可在其中可逆地嵌入和脱出。该类别中最先进材料的通式为 NaₓMM’M”M”‘O₂，其中 M、M’、M” 和 M”’ = 过渡金属、Sn、Al、Mg 等。该材料家族分子量小，因此理论容量大；其化学计量比和氧化还原机制与在 LIB 中成功应用的类似锂材料相当 \[62\]。与锂层状氧化物不同，Na 离子在层状氧化物结构中既可以被三棱柱（P）位也可以被八面体（O）位配位，从而形成具有不同过渡金属和堆垛结构的多种物相。从性能角度看，容量可高达 200 mAh g⁻¹ \[62, 63\]。这类材料最关键的缺点是 Na 含量与循环稳定性之间的负相关。事实上，Na/M 比接近 1 的材料表现出较高的初始比容量，但容量衰减显著。另一方面，Na/M 比接近 0.7 的层状相在长期循环中表现出优异的稳定性，但以牺牲总容量为代价 \[62, 63\]。目前，研究工作集中于通过过量钠和阴离子氧化还原活性为层状相增加额外容量。然而，类似于所谓富锂层状氧化物的真正的富钠相（即 Na₁₊ₓM₁₋ₓO₂）仍然难以实现，原因在于 Na 原子尺寸比 Li 原子大。

==== 多阴离子化合物

多阴离子化合物也被研究用作 NIB 的正极。得益于不同多阴离子基团所提供的诱导效应强度的变化与不同过渡金属氧化还原活性之间的紧密关联，其工作电位可以通过改变结构中阳离子和多阴离子的组成而轻松调节 \[64, 65\]。NIB 最常见的多阴离子化合物结晶于典型的原型晶格，如 tavorite、alluaudite、橄榄石和 NASICON。与层状氧化物相比，这些材料的晶体结构更为稳定，可实现一个或两个 Na 离子的完全嵌入/脱出。在全电池中报道的最佳性能由含 V³⁺ 的化合物实现 \[65\]。特别是，类 NASICON 的 Na₃V₂(PO₄)₃（NVP）\[66\] 和 Na₃V(PO₄)₂F₃（NVPF），在与硬碳（HC）负极和液态非质子电解质组成的全电池中，在 3.4 V vs. Na⁺/Na 下可提供高达 120 mAh g⁻¹ 的比容量，并且即使在高倍率下也具有良好的容量保持率 \[65, 66\]。

==== 普鲁士蓝类似物（PBA）

PBA 是 NIB 正极非常有吸引力的材料。其通式化学计量比为 AₓM\[M’(CN)₆\]#sub[1-y]•zH₂O，其中 A 为碱金属，M 和 M’ 为过渡金属离子，y 为晶体结构中空位的分数 \[67, 68\]。与层状氧化物和多阴离子结构的情况一样，对于 PBA，特定过渡金属组合的选择也可以调节 NIB 的氧化还原电位 \[58, 69\]，使材料既可用作正极也可用作负极。美国公司 Natron 提出了 PBA 的应用方案，证明了 PBA 能够以六氰合铁酸钠的形式同时用作正极，并以六氰合锰酸盐的形式用作负极，达到了非常有前景的性能 \[70\]。

=== 10.3.3 迈向钠离子电池：负极材料

NIB 负极有前景材料的直观比较总结于表 10.3。材料可根据 Na⁺ 嵌入/脱出时的反应机制进行分组：嵌入型（HC、石墨、TiO₂、NaₓTiO₃）、合金化型（Sn/C、P/C、Sb/C）、转化型（MoS₂/C）以及混合合金转化型（Sb₂O₃/C）。

#tabcap("10.3")[最有前景的 NIB 负极性能比较。符号的不同颜色代表性能高（绿色）、中等（橙色）和差（红色）\[55\]（许可证号 5,396,641,494,902）]
#block(width: 100%, breakable: false, above: 0.15em, below: 0.9em)[
  #align(center, image("/figures/tab10.3.png", width: 16.2cm))
]

==== 嵌入材料

最有前景的嵌入型材料是所谓的硬碳（HC），其比容量在 300–350 mAh g⁻¹ 范围内，首次循环库仑效率高达 80% \[71\]，工作电位低于 1 V vs. Na⁺/Na。另一方面，软碳（SC）的容量比 HC 小得多，即 200–250 mAh g⁻¹，但工作电位更低，为 0.5–0.6 V vs. Na⁺/Na。总体而言，尽管 SC 在长期循环中的容量保持率优于 HC，但后者（即 HC）仍是最有前景的活性材料，因为与 SC 相比，无论是在首次循环还是逐次循环中，其不可逆容量的累积都要小得多，从而最大限度地减少了电荷的浪费以及全电池 NIB 构型中牺牲性正极的质量。为提高 HC 的性能，目前探索了两种主要策略 \[72\]。一是优化 HC 的微观结构和表面组成，通过赝电容和赝沉积钠嵌入机制提高比容量 \[73, 74\]；二是在 HC 基碳电极中引入额外的不同 sp² 碳结构（如 SC 或石墨烯）\[75\]。这两种策略都可以提高容量，但不幸的是都以牺牲库仑效率为代价 \[75\]。除了提升性能之外，保持这类材料的可持续性和低环境影响也很重要，因为这些是关键特性。就此而言，为这些材料选择合适的前驱体也至关重要，以保持 HC 的低成本和可持续理念 \[76\]。

==== 合金化材料

这类负极材料表现出比 HC 更高的比容量，并在低电压下工作 \[77\]。合金化材料因每个氧化还原原子能够嵌入/脱出多于一个 Na 原子而受到关注，但作为代价，它们在循环过程中会发生巨大的体积变化。为解决这一问题，已提出多种策略，例如将活性材料颗粒最小化至纳米尺度以降低单个颗粒所承受的机械应变、形成核–壳结构材料以物理限制体积变化，以及利用碳基添加剂作为缓冲空间 \[78\]。然而，与此同时，还需要从不同角度评估这些改进是否必不可少。例如，碳基添加剂作为合金化材料的稳定组分被加入，但它也会成为“死重”，影响整个电极质量的实际容量。

合金化材料可分为第 4 族元素（Si、Ge、Sn）、第 5 族元素（P、As、Sb、Bi）及其二元或三元合金。在第 4 族元素中，Si 和 Sn 因储量丰富而备受关注。尽管 Si 在锂离子电池中取得了成功，但在钠离子电池中的表现并不理想。就 Sn 而言，Sn 在钠离子电池与锂离子电池中存在许多相似之处。在第 5 族元素中，P 因形成 Na₃P 而具有最高的理论容量 2596 mAh g⁻¹ \[79\]，但由于其易燃性，实际应用受到限制 \[80\]。大多数研究集中在 P/碳复合材料上，原因在于循环过程中的体积变化大以及电子电导率低。已知 P/石墨烯复合材料表现出优异性能 \[81\]，Sb/碳复合材料同样如此，后者可逆地储存每个原子最多 3 个 Na，比容量达到 610 mAh g⁻¹，在 100 次循环中容量保持率为 95% \[82\]。然而，由于后者成本高、毒性大且可持续性低，其实际应用并不被推荐。

==== 金属氧化物

与锂离子电池类似，多种金属氧化物已被研究作为钠离子电池负极材料，并表现出各具特点的负极作用机制。其中最具代表性的是氧化钛，它通过插入机制工作，结构由晶态转变为非晶态 \[83\]。尽管工作电压高且库仑效率低，但该材料因成本低、毒性低和资源丰富而极具前景 \[83\]。由于氧化钛的电导率较低，研究者提出使用掺杂剂来提高其电子电导率。为此，已开发出 TiO₂ 纳米片/氧化石墨烯复合材料等材料，并证明其在 1C 下循环 200 次容量超过 175 mAh g⁻¹，在 20C 下循环 10,000 次容量为 90 mAh g⁻¹ \[84\]。

==== 转化型材料

已知这类材料与 Na 反应会形成一种在结构上与起始物差异很大的新相，具体为 MₐX#sub[b] + (bc)·Na ⇄ aM + bNa#sub[c]X，其中 M 为金属（Cu、Fe、Sn 等），X 为阴离子（O、S、P 等）。尽管转化型材料具有高理论容量，但它们存在若干问题，如首次循环库仑效率低、绝缘性、电压滞后，以及循环时体积膨胀大，并因深度结构转变而导致长期循环中的电极退化。电极组成设计和电解质的合理选择是改善和解决上述问题的两种研究策略。MoS₂ 是典型的转化型材料，理论容量约为 670 mAh g⁻¹ \[85\]。通过材料工程（例如形成不同的异质结构，或将 MoS₂ 层与不同含碳物种复合）可以改善其电化学性能和稳定性 \[86\]。然而，由于可控合成 MoS₂ 的放大化较为复杂，该材料的大规模应用尚未取得成功。

新兴候选材料是金属磷化物 \[87\]，因为它们能在提供电子电导的金属原子网络内维持磷的转化反应。此外，在这些材料中，体积膨胀和长期退化得到缓解 \[88\]。

=== 10.3.4 钠离子电池中的液体电解质与 SEI 形成

在锂离子电池中，已有多种标准化电解质并已实现商业化。相比之下，钠离子电池的最佳电解质仍在研发中 \[89\]。与锂离子电池电解质类似，钠离子电池电解质的性能强烈依赖于电极化学体系与电极组合，这使得电解质组成的优化十分复杂。特别是在钠离子电池中，电解质在负极侧形成 SEI 的能力至关重要，因为钠盐基 SEI 的溶解度高于锂盐基 SEI，因此 SEI 会不断生成与破坏 \[90\]。

文献中使用的主要盐类为高氯酸钠（NaClO₄）、六氟磷酸钠（NaPF₆）、三氟甲磺酸钠（NaCF₃SO₃）以及双(三氟甲磺酰)亚胺钠（NaTFSI），它们与醚类或碳酸酯类溶剂配合使用 \[89\]。NaClO₄ 在钠离子电池研究早期被选用，但因其易爆性并不理想。作为替代盐，NaPF₆ 使用最为频繁，尽管其性能受杂质影响很大 \[91\]。

与这些盐配合使用的主要溶剂与锂离子电池相同，如碳酸丙烯酯（PC）、碳酸乙烯酯（EC）、碳酸二甲酯（DMC）或其混合物，已知它们在锂离子电池中能形成稳定的 SEI \[91\]。如前所述，钠离子电池中 SEI 的稳定性存在问题，因此建议使用添加剂（如 FEC 和 VC）来形成致密、均匀且更稳定的 SEI \[92\]；这些也是锂离子电池中用于形成 m-SEI 的同类添加剂。此外，二氟草酸硼酸钠（NaDFOB）、丁二腈（SN）和 1,3-丙磺酸内酯（PS）也被报道为潜在添加剂。需要指出的是，在钠离子电池中，醚基电解质对多种活性材料也表现出非常好的性能 \[93\]，包括高表面积碳材料 \[94\]。使用醚基电解质可使溶剂化的 Na⁺ 共嵌入石墨，并形成稳定的 SEI，从而提高 Na 沉积/剥离效率。

一些离子液体和水系电解质也被提出作为更可持续、更稳定的电解质 \[89, 95\]。使用离子液体对 SEI 稳定性具有积极作用。因此，例如将离子液体与 TiO₂ 负极材料结合时已取得非常有前景的结果 \[96\]。由于这类电解质成本较高，实际应用尚未实现。相比之下，水系电解质具有成本低、可持续性好和安全性高等优点 \[60\]。然而，电极在水中的结构稳定性以及可能发生的副反应需要仔细评估 \[60\]。最近，盐包水（WiS）电解质的概念被提出。这类电解质被定义为浓盐的水溶液，其中每个离子对应的水分子数远低于溶剂化数 \[60\]。这些电解质由接触离子对（CIPs）和聚集的阳离子–阴离子对组成，从而降低水的可用性并改善其电化学稳定性。采用 WiS 电解质后，基于双功能 V³⁺/Ti⁴⁺ NASICON 结构 Na₂VTi(PO₄)₃\@C 电极的对称钠离子电池得到成功研究，在 10C 下循环 2500 次表现出稳定性能 \[97\]。该结果表明富氟 SEI 可抑制电极溶解 \[97\]。关于电解质/电极优化（特别是先进电解质体系配方）的重要进展，已在 Chen 及其同事的综述中作了充分总结 \[98\]。

=== 10.3.5 下一代钠电池

为消除液体电解质易燃性带来的严重问题，钠离子电池正朝着全固态构型迈出重要一步 \[99\]。最早的固态钠离子导体可追溯到 20 世纪 60 年代，当时在 β-氧化铝（Na₂O•11Al₂O₃）中发现了快速的二维钠离子传输现象。同一时期，研究者首次研究了 NASICON 型化合物，进而开发出 Na₁₊ₓZr₂SiₓP₃₋ₓO₁₂（0 ≤ y ≤ 3）。为阐明 Na⁺ 传输机制并实现最佳组成，已开展了大量努力。最近发现，在 NASICON 合成步骤中引入 NaF 对快速离子传输有效（电导率约为 4 × 10⁻³ S cm⁻¹）。此外，已有多种固态电解质被报道，包括基于固体聚合物电解质（SPE）以及氧化物和硫化物无机固态电解质的体系，Zhao 等人对此进行了总结 \[100\]。Na⁺ 导电固态电解质的离子电导率和电化学稳定性仍然较低，商业化应用仍需进一步发展 \[99\]。

未来钠技术的其他前沿体系是 Na–S 和 Na–O₂ 电池 \[101\]。作为闭式体系，本节仅聚焦 Na–S 电池，但两者都是有前景的体系。Na–S 电池于 20 世纪 60 年代由福特汽车公司申请专利，采用 β-氧化铝陶瓷电解质，并在约 300 °C 的高温下循环 \[102\]。在此温度下，Na 和 S 均为熔融态，需要由固态电解质隔开。实际应用必须降低 Na–S 电池的工作温度，因此室温或中温 Na–S 电池正被重新考虑 \[103\]。Li–S 与 Na–S 电池的重要差异在于碱金属多硫化物的热力学稳定物种，进一步开发时应加以考虑，这既可能有利也可能不利。

== 10.4 基于碱土金属的电池技术

=== 10.4.1 可充镁离子电池

镁离子电池（MIB）因容量高、安全性高和成本低而受到广泛关注。然而，MIB 的性能受到 Mg²⁺ 离子强极化和缓慢扩散动力学的严重制约。为解决这些问题，已有大量基于实验和理论研究的努力 \[104, 105\]。本节总结并讨论了 MIB 负极、正极材料及电解质的最新进展。

==== 10.4.1.1 MIB 的负极材料

==== 金属镁负极

镁的体积能量密度高于锂（3833 对 2046 mAh cm⁻³），这对储能体系有利 \[106\]。与锂金属不同，长期以来人们认为镁的沉积均匀且不形成任何枝晶结构 \[107, 108\]。这一点加上 Mg²⁺ 较低的还原电位（−2.37 V vs. SHE），使镁金属成为理想负极。尽管有这些优点，最近有作者指出，由于镁金属上的不均匀沉积，可能形成枝晶或针状结构，存在潜在危害 \[109–111\]。此外，已知负极侧会发生表面副反应，导致电池初始循环期间钝化膜累积。与锂金属上 SEI 的形成不同，许多报道认为镁金属上的钝化层对镁离子的离子电导率较低 \[112\]。与界面相的形成和钝化性质相关，镁剥离/沉积的库仑效率是最关键的参数，并强烈受电解质及其化学性质、纯度和盐浓度的影响。已知早期在醚类溶剂中生成的亲核电解质 \[113, 114\] 能使镁表面至少部分保持活性（未钝化）。针对金属负极本身，Liang 等人合成了直径约 2.5 nm 的超小 Mg 颗粒 \[115\]。超小纳米颗粒减小了钝化膜厚度，从而改善了 Mg 的沉积。化学改性也是控制镁金属反应活性的可行途径。Lv 等人使用 SnCl₂–二甲氧基乙烷（DME）溶液处理镁箔，获得了带有锡基人工层的改性镁负极 \[116\]。该镁负极可在 6 mA cm⁻² 的高电流密度下保持稳定的沉积/剥离超过 4000 次循环。同样，通过向 Mg(TFSI)₂–DME 电解质中添加 GeCl₄，也在镁表面形成了锗基人工层，并表现出自修复过程 \[117\]。

==== 合金化负极

第 p 区的一些元素已知能与镁离子发生电化学反应形成合金。合金化材料，如铋（Bi）、锡（Sn）和磷（P），是镁金属负极的有前景替代品 \[118\]。合金材料在 MIB 中可能具有协同效应，带来单一镁金属所不具备的新性能。Bi 负极（理论体积容量为 3783 mAh cm⁻³）\[119\] 可快速嵌入和脱出 Mg²⁺，其离子动力学与缺陷化学相关。一般来说，与电化学合金化相关的质量比容量和体积比容量非常高（理论上，形成 Mg₂Sn 时分别高达 900 mAh g⁻¹#sub[(Sn)] 和 6570 mAh cm⁻³#sub[(Sn)]）。通过组合多种元素，如 Bi–Sb（固溶体）、Bi–Sn（复合材料）或 InBi、SnSb、InSb 等金属间化合物组成，有望产生协同效应 \[120–122\]。与锂离子电池中的合金化型电极材料类似，合金化和去合金化过程引起的体积变化会妨碍电极的长期循环。然而，通过良好的电极配方，尤其是 Bi 基电极已展示出高可逆循环性能（图 10.3）\[123\]。同样重要的是，合金电极可能比镁金属电极箔更容易制备。实际上，合金可以通过球磨或高温反应以粉末形式合成，易于融入电池工业。此外，合金对表面的敏感性肯定低于镁金属，可能有助于保护 Mg 表面免受枝晶生长的影响。

#figimg("10.3", [在有机卤铝酸盐电解质中、C/2 倍率下 Bi 纳米线在 Bi|Mg 半电池中的电化学行为 \[123\]（许可证号 1,322,765）], "/figures/fig10.3.png", width: 15.33cm)

==== 嵌入型负极

Although graphite has been widely employed in conventional LIBs, it is difficult for Mg²⁺ to be inserted into graphite due to its high ionization potential (7.65 eV for Mg and 5.39 eV for Li) \[124\]. However, Kim et al. proved that the co-intercalation of Mg²⁺ and linear ether solvents is possible through the density functional theory (DFT) calculations \[125\]. The Mg²⁺ storage properties of carbon nanotubes (CNTs) have also been studied by the DFT. Aslanzadeh et al. studied the influence of CNTs’ diameter on the voltage of MIBs by calculating the adsorption energies of zigzag CNTs \[126\] and demonstrated that the cell voltage increased with the increase of CNTs’ diameter. Recently, research interest was shifted to graphene to explore its potential as the anode material for MIBs. Graphene with 25% double-vacancy defects can achieve a Mg²⁺ capacity of 1042 mAh g⁻¹ \[127\]. In addition to these, many other two-dimensional materials have been studied, such as transition metal carbides (MXene) \[128\] and borides (MBene) \[129\]. Regarding metal oxide insertion materials, TiO₂ is a very common anode for various secondary batteries. However, the limited capacity of 110 mAh g⁻¹ at 0.1 C seriously obstructs its application in MIBs \[130\]. According to the research of Luo et al., proton charge compensation in Ti-deficient TiO₂ (B) nanowires ensures more thermodynamic feasibility and sufficient intercalation sites for Mg²⁺, thereby increasing the capacity.

==== 10.4.1.2 MIB 的正极材料

正极材料是 MIB 的关键组成部分，在很大程度上决定了电池的能量密度。然而，大多数 MIB 正极材料容量小、倍率性能差，严重阻碍了电池性能。大多数镁电池研究集中在将镁金属与基于过渡金属氧化还原中心的无机正极结合。目前，无机氧化物、聚阴离子化合物和硫化物是研究界关注的重点，但它们各有优缺点。此外，镁电池无机正极的研究有时相当令人困惑，因为缺乏高氧化稳定性的镁电解质，无法评估高电压下的 Mg 嵌入反应。

==== Chevrel 相 Mo₆S₈

Aurbach 等人基于 Chevrel 相 Mo₆S₈构建原型 Mg 全电池的开创性工作 \[114\]，加速了 Mg 嵌入正极材料的研究，并开启了对硫属化物的大量研究。这些结构极具前景，因为 Mg²⁺离子与硫化物/硒化物基阴离子骨架之间的静电相互作用较弱。Mo₆S₈的工作电压较低（\~1.1 V vs. Mg²⁺/Mg），比容量也较低（\~100 mAh g⁻¹）；在室温下，部分电荷被俘获，导致 Mg 离子无法完全脱嵌，这些因素限制了该技术的商业应用。以硒取代硫可实现 100% 的容量利用率 \[131\]，但代价是比容量降低。尽管其电压和容量数值过低，难以获得可与锂离子电池相竞争的能量密度，但 Chevrel 结构仍是 Mg 电池的基准电极，因为它具有出色的嵌入/脱嵌动力学和良好的可逆性。

==== 层状正极材料

层状材料具有二维传输通道，可实现快速的 Mg²⁺ 迁移。已报道的 MIB 层状正极材料包括过渡金属氧化物和过渡金属硫化物，如 V₂O₅、MnO₂、MoS₂ 和 TiS₂ \[132\]。以 V₂O₅ 为代表，其因较高的理论容量（MgV₂O₅ 约为 295 mAh g⁻¹）和工作电压（相对于 Mg²⁺/Mg 约为 2.35 V）而备受关注。与过渡金属氧化物相比，过渡金属硫化物中 S 的电离度较低，削弱了 Mg²⁺ 与负电荷之间的静电相互作用，有利于 Mg 的迁移。Yang 等人研究了 Mg²⁺ 在 MoS₂（理论容量为 223.2 mAh g⁻¹）中的扩散动力学 \[133\]。

==== 聚阴离子正极材料

聚阴离子化合物因其种类多样、结构稳定和强诱导效应而在 MIB 中得到广泛应用 \[134\]。在 MgMSiO₄（M = Mn、Co、Fe 等）中，Mg²⁺ 从八面体（O）位扩散到四面体（T）位 \[135\]，能垒为 740÷770 meV \[136\]。尽管橄榄石型 FePO₄ 在 LIB 中表现良好，但其在 MIB 中于 20 mA cm⁻² 下的容量仅为约 13 mAh g⁻¹ \[137\]，这可归因于放电过程中材料表面生成的非晶相阻止了 Mg²⁺ 进入 FePO₄ 的体相。

==== 有机正极材料

尽管无机材料在可充电电池领域长期占据主导地位，但有机材料近来受到极大关注，因为它们具有诸多关键优势，如安全性、可持续性、绿色环保、低成本和高理论容量 \[138\]。羰基共轭物是一大类含有许多 C=O 官能团的化合物，从根本上决定了其多样性、快速反应动力学和高比体积等特性。因此，与其他类型的有机正极材料相比，羰基共轭化合物有望发展为下一代镁电池正极材料。醌类单体特别适合作为活性存储单元，近期的大多数报道 \[139\] 显示其在能量密度、功率密度和循环性能方面具有极具吸引力的特性。其他报道则表明酰亚胺类和自由基有机化合物的适用性 \[140\]，尽管从理论上讲它们在能量密度方面吸引力较低。众所周知，电化学特性还取决于电解质的类型，其中盐和溶剂都起着重要作用 \[141\]。已证明使用 Mg(TFSI)₂ 盐可以提高有机电极的容量利用率，而使用 AlCl₃ 可以提升氧化还原活性化合物的电位 \[142\]。尽管以不同聚合物形式存在的氧化还原活性有机物在循环性能和倍率性能方面表现出最佳特性，但在其潜在商业化之前仍有一些重要挑战需要解决。

==== 10.4.1.3 MIB 的电解质

要使 MIB 实现商业化，电解质化学的开发还需要进一步的突破。与其他电池技术一样，MIB 的电解质应满足多项标准，如低毒性、低成本、宽电化学稳定窗口和高离子电导率。MIB 技术中已探索的主要电解质类型包括：(i) 液态有机溶剂电解质，(ii) 固态电解质，(iii) 聚合物电解质，以及 (iv) 离子液体基电解质 \[104\]。

基于有机溶剂或离子液体的液体电解质是迄今为止在镁沉积/剥离过程中性能最好的材料。前一类电解质具有更宽的电化学稳定窗口，而后一类电解质在镁沉积过程中表现出更低的过电压、更高的热稳定性和化学稳定性以及可忽略不计的可燃性。

对于镁金属负极处的电化学反应，电解质中即使存在痕量的水或其他含氧配位配体也必须避免，以免损害负极的可逆性、循环性能和电流密度 \[143\]。实际上，含氧物种会在镁金属负极上形成致密的 MgOₓ(OH)#sub[y] 层，阻碍负极–电解质之间的电荷交换过程，并促进枝晶在其表面的生长。另一方面，正如 Novak 等人在 20 世纪 90 年代初所证明的 \[144, 145\]，在正极一侧，水对于在嵌入和脱嵌过程中在固态正极活性材料与电解质之间高效且可逆地交换镁离子是必需的。这是因为水分子可以剥离正极的层状结构，并通过溶剂化离子和促进其固态迁移现象来增强 Mg²⁺ 向正极材料体相的扩散 \[146, 147\]。综上所述，开发能够解决所谓“恶魔”（负极侧）与“神圣”（正极侧）水难题的 MIB 电解质是一个非常困难的目标。

=== 10.4.2 钙电池

由于钙储量丰富且 Ca²⁺/Ca 具有有竞争力的氧化还原电位，钙（Ca）电池正成为有前景的下一代电化学储能系统。然而，可充电钙电池和钙离子电池（CIB）的实际实现仍有赖于找到合适的电极和电解质。尽管可逆的钙沉积–剥离最近已被证明 \[148\]，但仍需努力改善动力学和效率，并允许更广泛的电解质配方。拓宽电解质的电化学稳定窗口对于推动在高电位下工作的正极的开发至关重要 \[149, 150\]。

==== 10.4.2.1 钙电池的优势

钙是一种二价碱土金属，考虑到 Ca²⁺/Ca 电对相对于 SHE 为 −2.87 V 的氧化还原电位，它具有极强的氧化能力 \[151, 152\]，可与锂金属电极相对于 SHE 为 −3.04 V 的电位相比较。与正在开发用于电池应用的其他元素相比，钙是具有最负氧化还原电位的多价金属，其离子半径为 114 pm，与 Na⁺ 非常接近，而后者是易于在多种材料中嵌入/脱嵌的阳离子 \[153\]。得益于适中的原子量与密度的有利组合，钙金属电极在重量比容量和体积比容量方面的理论性能超过了钾、钠（重量和体积两方面）和锌（重量方面），并与锂（体积方面）相当 \[149\]。此外，与铝和镁相比，钙具有更大的离子半径和更小的电负性 \[154, 155\]，这表明一方面由于电荷密度较小，其在液相中的配位结合较弱，另一方面其在固态晶格中的共价键合也较弱。而且，钙在地壳中储量丰富且工业成本低廉，远低于 Li、Na、K、Mg 和 Zn \[150, 156, 157\]。尽管钙的原子量是锂的七倍，但钙基氧化物的比容量在 100–250 mAh g⁻¹ 范围内变化，与锂嵌入型正极相当，在热力学电位方面也是如此。与 LIB 可用的负极材料类似，在 CIB 中，硅、磷和碳负极也能在相对较低的氧化还原电位下达到较大的理论容量。另一方面，由于所有 CaC₂ 多晶型物的晶体结构与石墨差异显著，碳化钙预计会受到较大的动力学限制和过电位影响 \[158\]。此外，Ca–O₂ 以及 Ca–S 电池也有望实现出色的理论性能，分别生成过氧化钙和硫化钙。

以 LiCoO₂/C 锂离子电池的理论性能为基准（360 Wh kg⁻¹，假设 ΔE° = 3.6 V 且比容量按正负极材料之和归一化计算），可以对各类钙基电池相对于锂离子电池的优劣进行初步评估 \[159\]。由 CaMn₂O₄ 和 Si 构成的钙离子电池（CIB）理论能量密度约为 520 Wh kg⁻¹，优于上述基准锂离子电池，并接近 LiMn#sub[1.5]Ni#sub[0.5]O₄/Si 和 LiFePO₄/Li 构型的理想数值 \[159\]。两种硫电池体系，即 Ca–S 和 Li–S，具有相当的理论性能（约 1800–2000 Wh kg⁻¹），而在这两种情况下，Ca–O₂ 和 Li–O₂ 体系均超过它们（分别约为 2400 和约 3500 Wh kg⁻¹）。

总体而言，钙基电池体系在理论上可以达到具有吸引力的性能，与锂基电池相距不远，但该领域的研究仍处于起步阶段。迄今为止，由于 Ponrouch 等人的开创性工作于 2016 年证明了在使用常规有机溶剂的条件下可实现钙的可逆沉积/剥离，CIB 正极材料的深入开发才刚刚开始 \[148\]。然而，由于该领域尚处早期，文献中关于正极材料的报道数量仍然有限 \[159–165\]。

==== 10.4.2.2 开发钙电池面临的挑战

典型钙电池的工作原理如图 10.4 所示，采用无机骨架材料作正极、金属钙作负极。在此过程中，会发生一系列限制性步骤 \[166\]。首先，Ca²⁺ 在正极中的缓慢扩散不可避免。尽管 Ca²⁺ 的电荷密度较小（52 C mm⁻³，与 Li⁺ 相同），但其扩散速率显著受其较大离子半径（0.99 Å，而 Li⁺ 为 0.76 Å）的影响，这是主要的限制因素。其次，Ca²⁺ 会在电解质中形成溶剂化钙。在某些情况下，形成的溶剂化基团相对较大，使其难以在电解质中迁移。此外，当溶剂化团簇移动到电极处时，需要经历去溶剂化过程。需要高于重组能的更高电压才能断开溶剂化团簇中的原子间键。该电压必须处于电解质的电化学稳定窗口之内，否则容易使电解质分解。第三，去溶剂化钙离子在 SEI 中的传输也是一个需要讨论的问题。SEI 是位于电解质与负极之间厚度仅数纳米的薄膜。该层可保护负极免受持续损伤，并防止电解质与负极发生副反应。理想情况下，SEI 膜应是良好的离子导体，但必须是电子绝缘体。对于 CIB 而言，SEI 的主要成分为 CaCl₂、Ca(OH)₂、CaCO₃、CaF₂、CaH₂ 等 \[167\]。这些物质在钙离子扩散过程中会发生结构变化。由于原子间键合较强，许多组分被认为无法传输 Ca²⁺（如 CaCl₂、Ca(OH)₂、CaCO₃ 等）。此外，Ca²⁺ 的持续嵌入/脱出会引起 SEI 的大幅体积变化，可能导致薄膜破裂。一旦 Ca²⁺ 穿过 SEI 到达负极，就会发生钙的嵌入、成核或沉积 \[168\]。由于这些复杂的步骤，钙的沉积极具挑战性。

#figimg("10.4", [Ca²⁺ 在典型钙电池中的扩散与迁移过程 \[166\]（许可证号 5,487,100,248,324）], "/figures/fig10.4.png", width: 16.01cm)

为使钙技术得以广泛应用而需认真解决的主要问题及其现状总结如下：

总体而言，尽管人们在改变电解质和修饰负极–电解质界面方面已付出巨大努力，钙金属的可逆沉积/剥离仍然是一个棘手而复杂的问题。直接使用钙金属负极的复杂性推动了对替代负极的探索，这些负极可按钙离子存储机制分为三类，包括合金化负极、嵌入型负极和有机负极 \[166, 173\]，为 CIB 的发展指明了方向。

== 10.5 结论

在新兴电池技术中，钠离子电池以及碱金属电池（很可能是固态形式）有望在近期（2–5 年）至中期（5–10 年）实现商业化。继 CATL 于 2021 年底发布公告后，多家企业已在开发钠离子电池。多价金属基电池体系似乎仍处于研发早期阶段，未来几年尚有若干障碍需要解决。

== 参考文献

#refitem(1, [Varzi A, Thanner K, Scipioni R, Di Lecce D, Hassoun J, Dörfler S, Altheus H, Kaskel S, Prehal C, Freunberger SA (2020) Current status and future perspectives of lithium metal batteries. J Power Sources 480:228803. https://doi.org/10.1016/j.jpowsour.2020.228803])
#refitem(2, [Voropaeva DY, Safronova EY, Novikova SA, Yaroslavtsev AB (2022) Recent progress in lithium-ion and lithium metal batteries. Mendeleev Commun 32:287–297. https://doi.org/10.1016/j.mencom.2022.05.001])
#refitem(3, [Wang H, Yu Z, Kong X, Kim SC, Boyle DT, Qin J, Bao Z, Cui Y (2022) Liquid electrolyte: the nexus of practical lithium metal batteries. Joule 6:588–616. https://doi.org/10.1016/j.joule.2021.12.018])
#refitem(4, [Yuan H, Ding X, Liu T, Nai J, Wang Y, Liu Y, Liu C, Tao X (2022) A review of concepts and contributions in lithium metal anode development. Mater Today 53:173–196. https://doi.org/10.1016/j.mattod.2022.01.015])
#refitem(5, [Zhang H, Qi Y (2022) Investigating lithium metal anodes with nonaqueous electrolytes for safe and high-performance batteries. Sustain Energy Fuels 6:954–970. https://doi.org/10.1039/d1se01739j])
#refitem(6, [Gao LT, Huang P, Guo Z-S (2022) Critical role of pits in suppressing Li dendrites revealed by continuum mechanics simulation and in situ experiment. J Electrochem Soc 169:060522. https://doi.org/10.1149/1945-7111/ac7668])
#refitem(7, [Venturi V, Viswanathan V (2022) Thermodynamic analysis of initial steps for void formation at lithium/solid electrolyte interphase interfaces. ACS Energy Lett 7:1953–1959. https://doi.org/10.1021/acsenergylett.2c00550])
#refitem(8, [Zhang S, Yang G, Li X, Li Y, Wang Z, Chen L (2022) Controlled lithium deposition. Front Energy Res 10:837071. https://doi.org/10.3389/fenrg.2022.837071])
#refitem(9, [Leung K, Merrill LC, Harrison KL (2022) Galvanic corrosion and electric field in lithium anode passivation films: effects on self-discharge. J Phys Chem C 126:8565–8580. https://doi.org/10.1021/acs.jpcc.1c10602])
#refitem(10, [Zhu S, Chen J (2022) Dual strategy with Li-ion solvation and solid electrolyte interphase for high coulombic efficiency of lithium metal anode. Energy Storage Mater 44:48–56. https://doi.org/10.1016/j.ensm.2021.10.007])
#refitem(11, [Tewari D, Rangarajan SP, Balbuena PB, Barsukov Y, Mukherjee PP (2020) Mesoscale anatomy of dead lithium formation. J Phys Chem C 124:6502–6511. https://doi.org/10.1021/acs.jpcc.9b11563])
#refitem(12, [He D, Lu J, He G, Chen H (2022) Recent advances in solid-electrolyte interphase for Li metal anode. Front Chem 10:916132. https://doi.org/10.3389/fchem.2022.916132 PubMed PubMedCentral])
#refitem(13, [Li S, Jiang M, Xie Y, Xu H, Jia J, Li J (2018) Developing high-performance lithium metal anode in liquid electrolytes: challenges and Progress. Adv Mater 30:1706375. https://doi.org/10.1002/adma.201706375])
#refitem(14, [Mogi R, Inaba M, Jeong S-K, Iriyama Y, Abe T, Ogumi Z (2002) Effects of some organic additives on lithium deposition in propylene carbonate. J Electrochem Soc 149:A1578. https://doi.org/10.1149/1.1516770])
#refitem(15, [Dong L, Liu Y, Chen D, Han Y, Ji Y, Liu J, Yuan B, Dong Y, Li Q, Zhou S, Zhong S, Liang Y, Yang M, Yang C, He W (2022) Stabilization of high-voltage lithium metal batteries using a sulfone-based electrolyte with bi-electrode affinity and LiSO 2 F-rich interphases. Energy Storage Mater 44:527–536. https://doi.org/10.1016/j.ensm.2021.10.045])
#refitem(16, [Wu D, He J, Liu J, Wu M, Qi S, Wang H, Huang J, Li F, Tang D, Ma J (2022) Li 2 CO 3 /LiF-rich Heterostructured solid electrolyte interphase with superior Lithiophilic and Li + -transferred characteristics via adjusting electrolyte additives. Adv Energy Mater 12:2200337. https://doi.org/10.1002/aenm.202200337])
#refitem(17, [Lu Y, Tu Z, Shu J, Archer LA (2015) Stable lithium electrodeposition in salt-reinforced electrolytes. J Power Sources 279:413–418. https://doi.org/10.1016/j.jpowsour.2015.01.030])
#refitem(18, [Li NW, Yin YX, Yang CP, Guo YG (2016) An artificial solid electrolyte interphase layer for stable lithium metal anodes. Adv Mater 28:1853–1858. https://doi.org/10.1002/adma.201504526 PubMed])
#refitem(19, [Niu J, Wang M, Cao T, Cheng X, Wu R, Liu H, Zhang Y, Liu X (2021) Li metal coated with Li3PO4 film via atomic layer deposition as battery anode. Ionics 27:2445–2454. https://doi.org/10.1007/s11581-021-04030-z])
#refitem(20, [Wang W, Yuan Y, Wang J, Zhang Y, Liao C, Mu X, Sheng H, Kan Y, Song L, Hu Y (2019) Enhanced electrochemical and safety performance of lithium metal batteries enabled by the atom layer deposition on PVDF-HFP separator. ACS Appl Energy Mater 2:4167–4174. https://doi.org/10.1021/acsaem.9b00383])
#refitem(21, [Yao Z, Kang Y, Hou M, Huang J, Zhang J, Yang B, Dai Y, Liang F (2022) Promoting homogeneous interfacial Li + migration by using a facile N2 plasma strategy for all-solid-state lithium-metal batteries. Adv Funct Mater 32:2111919. https://doi.org/10.1002/adfm.202111919])
#refitem(22, [Fan L, Zhuang HL, Gao L, Lu Y, Archer LA (2017) Regulating Li deposition at artificial solid electrolyte interphases. J Mater Chem A 5:3483–3492. https://doi.org/10.1039/c6ta10204b])
#refitem(23, [Ma L, Kim MS, Archer LA (2017) Stable artificial solid electrolyte interphases for lithium batteries. Chem Mater 29:4181–4189. https://doi.org/10.1021/acs.chemmater.6b03687])
#refitem(24, [Jin C, Sheng O, Luo J, Yuan H, Fang C, Zhang W, Huang H, Gan Y, Xia Y, Liang C, Zhang J, Tao X (2017) 3D lithium metal embedded within lithiophilic porous matrix for stable lithium metal batteries. Nano Energy 37:177–186. https://doi.org/10.1016/j.nanoen.2017.05.015])
#refitem(25, [Lu Z, Zhang Z, Chen X, Chen Q, Ren F, Wang M, Wu S, Peng Z, Wang D, Ye J (2018) Improving Li anode performance by a porous 3D carbon paper host with plasma assisted sponge carbon coating. Energy Storage Mater 11:47–56. https://doi.org/10.1016/j.ensm.2017.09.011])
#refitem(26, [Qi LY, Shang L, Chen X, Ye L, Zhang W, Feng P, Zou W, Cao N, Zhou HH, Weitz DA, Li X (2018) A versatile strategy to fabricate 3D conductive frameworks for lithium metal anodes. Adv Mater Interfaces 5:1800807. https://doi.org/10.1002/admi.201800807])
#refitem(27, [Raj V, Aetukuri NPB, Nanda J (2022) Solid state lithium metal batteries – issues and challenges at the lithium-solid electrolyte interface. Curr Opin Solid State Mater Sci 26:100999. https://doi.org/10.1016/j.cossms.2022.100999])
#refitem(28, [Fan L, Wei S, Li S, Li Q, Lu Y (2018) Recent Progress of the solid-state electrolytes for high-energy metal-based batteries. Adv Energy Mater 8:1702657. https://doi.org/10.1002/aenm.201702657])
#refitem(29, [Zhang Z, Shao Y, Lotsch B, Hu Y-S, Li H, Janek J, Nazar LF, Nan C-W, Maier J, Armand M, Chen L (2018) New horizons for inorganic solid state ion conductors. Energy Environ Sci 11:1945–1976. https://doi.org/10.1039/c8ee01053f])
#refitem(30, [Manthiram A, Yu X, Wang S (2017) Lithium battery chemistries enabled by solid-state electrolytes. Nat Rev Mater 2:16103. https://doi.org/10.1038/natrevmats.2016.103])
#refitem(31, [Bachman JC, Muy S, Grimaud A, Chang HH, Pour N, Lux SF, Paschos O, Maglia F, Lupart S, Lamp P, Giordano L, Shao-Horn Y (2016) Inorganic solid-state electrolytes for lithium batteries: mechanisms and properties governing ion conduction. Chem Rev 116:140–162. https://doi.org/10.1021/acs.chemrev.5b00563 PubMed])
#refitem(32, [Chen R, Li Q, Yu X, Chen L, Li H (2020) Approaching practically accessible solid-state batteries: stability issues related to solid electrolytes and interfaces. Chem Rev 120:6820–6877. https://doi.org/10.1021/acs.chemrev.9b00268 PubMed])
#refitem(33, [Hou M, Liang F, Chen K, Dai Y, Xue D (2020) Challenges and perspectives of NASICON-type solid electrolytes for all-solid-state lithium batteries. Nanotechnology 31:132003. https://doi.org/10.1088/1361-6528/ab5be7 PubMed])
#refitem(34, [Matsui M, Takahashi K, Sakamoto K, Hirano A, Takeda Y, Yamamoto O, Imanishi N (2014) Phase stability of a garnet-type lithium ion conductor Li 7 La 3 Zr 2 O 12 . J Chem Soc Dalton Trans 43:1019–1024. https://doi.org/10.1039/c3dt52024b])
#refitem(35, [Xu L, Li J, Deng W, Shuai H, Li S, Xu Z, Li J, Hou H, Peng H, Zou G, Ji X (2020) Garnet solid electrolyte for advanced all-solid-state Li batteries. Adv Energy Mater 11:2000648. https://doi.org/10.1002/aenm.202000648])
#refitem(36, [Lian P-J, Zhao B-S, Zhang L-Q, Xu N, Wu M-T, Gao X-P (2019) Inorganic sulfide solid electrolytes for all-solid-state lithium secondary batteries. J Mater Chem A 7:20540–20557. https://doi.org/10.1039/c9ta04555d])
#refitem(37, [Chang D, Oh K, Kim SJ, Kang K (2018) Super-ionic conduction in solid-state Li 7 P 3 S 11 -type Sulfide electrolytes. Chem Mater 30:8764–8770. https://doi.org/10.1021/acs.chemmater.8b03000])
#refitem(38, [Avdeev M (2021) Crystal chemistry of NaSICONs: ideal framework, distortion, and connection to properties. Chem Mater 33:7620–7632. https://doi.org/10.1021/acs.chemmater.1c02695])
#refitem(39, [Jin Y, Zong X, Zhang X, Liu C, Li D, Jia Z, Li G, Zhou X, Wei J, Xiong Y (2021) Interface regulation enabling three-dimensional Li 1.3 Al 0.3 Ti 1.7 (PO 4 ) 3 -reinforced composite solid electrolyte for high-performance lithium batteries. J Power Sources 501:230027. https://doi.org/10.1016/j.jpowsour.2021.230027])
#refitem(40, [Ramakumar S, Deviannapoorani C, Dhivya L, Shankar LS, Murugan R (2017) Lithium garnets: synthesis, structure, Li + conductivity, Li + dynamics and applications. Prog Mater Sci 88:325–411. https://doi.org/10.1016/j.pmatsci.2017.04.007])
#refitem(41, [Fuchs T, Mogwitz B, Otto SK, Passerini S, Richter FH, Janek J (2021) Working principle of an ionic liquid interlayer during Pressureless lithium stripping on Li 6.25 Al 0.25 La 3 Zr 2 O 12 (LLZO) garnet-type solid electrolyte. Batter Supercaps 4:1145–1155. https://doi.org/10.1002/batt.202100015])
#refitem(42, [Liu Z, Borodin A, Endres F (2021) Ionic liquid and polymer coated garnet solid electrolytes for high-energy solid-state lithium metal batteries. Energ Technol 10:2100907. https://doi.org/10.1002/ente.202100907])
#refitem(43, [Mauger A, Julien CM (2021) Remedies to avoid failure mechanisms of lithium-metal anode in Li-ion batteries. Inorganics 10:5. https://doi.org/10.3390/inorganics10010005])
#refitem(44, [Symington AR, Molinari M, Dawson JA, Statham JM, Purton J, Canepa P, Parker SC (2021) Elucidating the nature of grain boundary resistance in lithium lanthanum titanate. J Mater Chem A 9:6487–6498. https://doi.org/10.1039/d0ta11539h])
#refitem(45, [Zheng F, Kotobuki M, Song S, Lai MO, Lu L (2018) Review on solid electrolytes for all-solid-state lithium-ion batteries. J Power Sources 389:198–213. https://doi.org/10.1016/j.jpowsour.2018.04.022])
#refitem(46, [Lau J, DeBlock RH, Butts DM, Ashby DS, Choi CS, Dunn BS (2018) Sulfide solid electrolytes for lithium battery applications. Adv Energy Mater 8:1800933. https://doi.org/10.1002/aenm.201800933])
#refitem(47, [Tao B, Ren C, Li H, Liu B, Jia X, Dong X, Zhang S, Chang H (2022) Thio-/LISICON and LGPS-type solid electrolytes for all-solid-state lithium-ion batteries. Adv Funct Mater 32:2203551. https://doi.org/10.1002/adfm.202203551])
#refitem(48, [Wenzel S, Weber DA, Leichtweiss T, Busche MR, Sann J, Janek J (2016) Interphase formation and degradation of charge transfer kinetics between a lithium metal anode and highly crystalline Li 7 P 3 S 11 solid electrolyte. Solid State Ionics 286:24–33. https://doi.org/10.1016/j.ssi.2015.11.034])
#refitem(49, [Wang J, Li S, Zhao Q, Song C, Xue Z (2020) Structure code for advanced polymer electrolyte in lithium-ion batteries. Adv Funct Mater 31:2008208. https://doi.org/10.1002/adfm.202008208])
#refitem(50, [Mauger A, Julien CM (2022) Solid polymer electrolytes for lithium batteries: a tribute to Michel Armand. Inorganics 10:110. https://doi.org/10.3390/inorganics10080110])
#refitem(51, [Zhu J, Zhang Z, Zhao S, Westover AS, Belharouak I, Cao PF (2021) Single-ion conducting polymer electrolytes for solid-state lithium–metal batteries: design, performance, and challenges. Adv Energy Mater 11:2003836. https://doi.org/10.1002/aenm.202003836])
#refitem(52, [Wang Y, Chen S, Li Z, Peng C, Li Y, Feng W (2022) In-situ generation of fluorinated polycarbonate copolymer solid electrolytes for high-voltage Li-metal batteries. Energy Storage Mater 45:474–483. https://doi.org/10.1016/j.ensm.2021.12.004])
#refitem(53, [Nayak PK, Yang L, Brehm W, Adelhelm P (2018) From lithium-ion to sodium-ion batteries: advantages, challenges, and surprises. Angew Chem 57:102–120. https://doi.org/10.1002/anie.201703772])
#refitem(54, [Vaalma C, Buchholz D, Weil M, Passerini S (2018) A cost and resource analysis of sodium-ion batteries. Nat Rev Mater 3:18013. https://doi.org/10.1038/natrevmats.2018.13])
#refitem(55, [Hasa I, Mariyappan S, Saurel D, Adelhelm P, Koposov AY, Masquelier C, Croguennec L, Casas-Cabanas M (2021) Challenges of today for Na-based batteries of the future: from materials to cell metrics. J Power Sources 482:228872. https://doi.org/10.1016/j.jpowsour.2020.228872])
#refitem(56, [Mohan I, Raj A, Shubham K, Lata DB, Mandal S, Kumar S (2022) Potential of potassium and sodium-ion batteries as the future of energy storage: recent progress in anodic materials. J Energy Storage 55:105625. https://doi.org/10.1016/j.est.2022.105625])
#refitem(57, [Murray JL (1983) The Al−Na (Aluminum-sodium) system. Bull Alloy Phase Diagr 4:407–410. https://doi.org/10.1007/bf02868094])
#refitem(58, [Peng J, Zhang W, Liu Q, Wang J, Chou S, Liu H, Dou S (2022) Prussian blue analogues for sodium-ion batteries: past, present, and future. Adv Mater 34:2108384. https://doi.org/10.1002/adma.202108384])
#refitem(59, [Chang YX, Yu L, Xing X, Guo YJ, Xie ZY, Xu S (2022) Ion substitution strategy of manganese-based layered oxide cathodes for advanced and low-cost sodium ion batteries. Chem Rec 22:202200122. https://doi.org/10.1002/tcr.202200122])
#refitem(60, [Zhang H, Tan X, Li H, Passerini S, Huang W (2021) Assessment and progress of polyanionic cathodes in aqueous sodium batteries. Energy Environ Sci 14:5788–5800. https://doi.org/10.1039/d1ee01392k])
#refitem(61, [Hwang JY, Myung ST, Sun YK (2017) Sodium-ion batteries: present and future. Chem Soc Rev 46:3529–3614. https://doi.org/10.1039/c6cs00776g PubMed])
#refitem(62, [Rudola A, Rennie AJR, Heap R, Meysami SS, Lowbridge A, Mazzali F, Sayers R, Wright CJ, Barker J (2021) Commercialisation of high energy density sodium-ion batteries: Faradion’s journey and outlook. J Mater Chem A 9:8279–8302. https://doi.org/10.1039/d1ta00376c])
#refitem(63, [Yao H-R, Zheng L, Xin S, Guo Y-G (2022) Air-stability of sodium-based layered-oxide cathode materials. Sci China Chem 65:1076–1087. https://doi.org/10.1007/s11426-022-1257-8])
#refitem(64, [Jin T, Li H, Zhu K, Wang PF, Liu P, Jiao L (2020) Polyanion-type cathode materials for sodium-ion batteries. Chem Soc Rev 49:2342–2377. https://doi.org/10.1039/c9cs00846b PubMed])
#refitem(65, [Park S, Chotard J-N, Carlier D, Moog I, Duttine M, Fauth F, Iadecola A, Croguennec L, Masquelier C (2022) An asymmetric sodium extraction/insertion mechanism for the Fe/V-mixed NASICON Na 4 FeV(PO 4 ) 3 . Chem Mater 34:4142–4152. https://doi.org/10.1021/acs.chemmater.2c00501])
#refitem(66, [Jian Z, Han W, Lu X, Yang H, Hu Y-S, Zhou J, Zhou Z, Li J, Chen W, Chen D, Chen L (2013) Superior electrochemical performance and storage mechanism of Na 3 V 2 (PO 4 ) 3 cathode for room-temperature sodium-ion batteries. Adv Energy Mater 3:156–160. https://doi.org/10.1002/aenm.201200558])
#refitem(67, [Li WJ, Han C, Cheng G, Chou SL, Liu HK, Dou SX (2019) Chemical properties, structural properties, and energy storage applications of Prussian blue analogues. Small 15:e1900470. https://doi.org/10.1002/smll.201900470 PubMed])
#refitem(68, [Liu Q, Hu Z, Chen M, Zou C, Jin H, Wang S, Chou SL, Liu Y, Dou SX (2020) The cathode choice for commercialization of sodium-ion batteries: layered transition metal oxides versus Prussian blue Analogs. Adv Funct Mater 30:1909530. https://doi.org/10.1002/adfm.201909530])
#refitem(69, [Firouzi A, Qiao R, Motallebi S, Valencia CW, Israel HS, Fujimoto M, Wray LA, Chuang YD, Yang W, Wessells CD (2018) Monovalent manganese based anodes and co-solvent electrolyte for stable low-cost high-rate sodium-ion batteries. Nat Commun 9:861. https://doi.org/10.1038/s41467-018-03257-1 PubMed PubMedCentral])
#refitem(70, [Wessells CD (2019) Advances in prussian blue batteries for behind-the-meter applications. ECS meeting abstracts MA2019-03:63. https://doi.org/10.1149/MA2019-03/1/63/meta])
#refitem(71, [Kamiyama A, Kubota K, Igarashi D, Youn Y, Tateyama Y, Ando H, Gotoh K, Komaba S (2021) MgO-template synthesis of extremely high capacity hard carbon for Na-ion battery. Angew Chem 60:5114–5120. https://doi.org/10.1002/anie.202013951])
#refitem(72, [Saurel D, Orayech B, Xiao B, Carriazo D, Li X, Rojo T (2018) From charge storage mechanism to performance: a roadmap toward high specific energy sodium-ion batteries through carbon anode optimization. Adv Energy Mater 8:1703268. https://doi.org/10.1002/aenm.201703268])
#refitem(73, [Li Z, Bommier C, Chong ZS, Jian Z, Surta TW, Wang X, Xing Z, Neuefeind JC, Stickle WF, Dolgos M, Greaney PA, Ji X (2017) Mechanism of Na-Ion storage in hard carbon anodes revealed by heteroatom doping. Adv Energy Mater 7:1602894. https://doi.org/10.1002/aenm.201602894])
#refitem(74, [Qiu S, Xiao L, Sushko ML, Han KS, Shao Y, Yan M, Liang X, Mai L, Feng J, Cao Y, Ai X, Yang H, Liu J (2017) Manipulating adsorption–insertion mechanisms in nanostructured carbon materials for high-efficiency sodium ion storage. Adv Energy Mater 7:1700403. https://doi.org/10.1002/aenm.201700403])
#refitem(75, [Lin Z, Xiong X, Zheng J, Wang G, Yang C (2017) Three-dimensional N-doped graphene as anode material with superior cycle stability for sodium ion batteries. Mater Lett 202:123–126. https://doi.org/10.1016/j.matlet.2017.05.046])
#refitem(76, [Peters J, Peña Cruz A, Weil M (2019) Exploring the economic potential of sodium-ion batteries. Batteries 5:10. https://doi.org/10.3390/batteries5010010])
#refitem(77, [Fang L, Bahlawane N, Sun W, Pan H, Xu BB, Yan M, Jiang Y (2021) Conversion-alloying anode materials for sodium ion batteries. Small 17:2101137. https://doi.org/10.1002/smll.202101137])
#refitem(78, [Jing WT, Yang CC, Jiang Q (2020) Recent progress on metallic Sn- and Sb-based anodes for sodium-ion batteries. J Mater Chem A 8:2913–2933. https://doi.org/10.1039/c9ta11782b])
#refitem(79, [Li WJ, Chou SL, Wang JZ, Liu HK, Dou SX (2013) Simply mixed commercial red phosphorus and carbon nanotube composite with exceptionally reversible sodium-ion storage. Nano Lett 13:5480–5484. https://doi.org/10.1021/nl403053v PubMed])
#refitem(80, [Ni J, Li L, Lu J (2018) Phosphorus: An anode of choice for sodium-ion batteries. ACS Energy Lett 3:1137–1144. https://doi.org/10.1021/acsenergylett.8b00312])
#refitem(81, [Zhang Y, Xia X, Liu B, Deng S, Xie D, Liu Q, Wang Y, Wu J, Wang X, Tu J (2019) Multiscale graphene-based materials for applications in sodium ion batteries. Adv Energy Mater 9:1803342. https://doi.org/10.1002/aenm.201803342])
#refitem(82, [Qian J, Chen Y, Wu L, Cao Y, Ai X, Yang H (2012) High capacity Na-storage and superior cyclability of nanocomposite Sb/C anode for Na-ion batteries. Chem Commun 48:7070–7072. https://doi.org/10.1039/c2cc32730a])
#refitem(83, [Greco G, Mazzio KA, Dou X, Gericke E, Wendt R, Krumrey M, Passerini S (2019) Structural study of carbon-coated TiO2 Anatase nanoparticles as high-performance anode materials for Na-Ion batteries. ACS Appl Energy Mater 2:7142–7151. https://doi.org/10.1021/acsaem.9b01101])
#refitem(84, [Zhang R, Wang Y, Zhou H, Lang J, Xu J, Xiang Y, Ding S (2018) Mesoporous TiO 2 nanosheets anchored on graphene for ultra long life Na-ion batteries. Nanotechnology 29:225401. https://doi.org/10.1088/1361-6528/aab562 PubMed])
#refitem(85, [Wu Y, Zhang C, Zhao H, Lei Y (2021) Recent advances in ferromagnetic metal sulfides and selenides as anodes for sodium- and potassium-ion batteries. J Mater Chem A 9:9506–9534. https://doi.org/10.1039/d1ta00831e])
#refitem(86, [Li Y, Liang Y, Robles Hernandez FC, Deog Yoo H, An Q, Yao Y (2015) Enhancing sodium-ion battery performance with interlayer-expanded MoS 2 –PEO nanocomposites. Nano Energy 15:453–461. https://doi.org/10.1016/j.nanoen.2015.05.012])
#refitem(87, [Xia Q, Li W, Miao Z, Chou S, Liu H (2017) Phosphorus and phosphide nanomaterials for sodium-ion batteries. Nano Res 10:4055–4081. https://doi.org/10.1007/s12274-017-1671-7])
#refitem(88, [Li Q, Yang D, Chen H, Lv X, Jiang Y, Feng Y, Rui X, Yu Y (2021) Advances in metal phosphides for sodium-ion batteries. SusMat 1:359–392. https://doi.org/10.1002/sus2.19])
#refitem(89, [Eshetu GG, Elia GA, Armand M, Forsyth M, Komaba S, Rojo T, Passerini S (2020) Electrolytes and interphases in sodium-based rechargeable batteries: recent advances and perspectives. Adv Energy Mater 10:2000093. https://doi.org/10.1002/aenm.202000093])
#refitem(90, [Mogensen R, Brandell D, Younesi R (2016) Solubility of the solid electrolyte interphase (SEI) in sodium ion batteries. ACS Energy Lett 1:1173–1178. https://doi.org/10.1021/acsenergylett.6b00491])
#refitem(91, [Kubota K, Komaba S (2015) Review—practical issues and future perspective for Na-ion batteries. J Electrochem Soc 162:A2538–A2550. https://doi.org/10.1149/2.0151514jes])
#refitem(92, [Komaba S, Ishikawa T, Yabuuchi N, Murata W, Ito A, Ohsawa Y (2011) Fluorinated ethylene carbonate as electrolyte additive for rechargeable Na batteries. ACS Appl Mater Interfaces 3:4165–4168. https://doi.org/10.1021/am200973k PubMed])
#refitem(93, [Palaniselvam T, Goktas M, Anothumakkool B, Sun YN, Schmuch R, Zhao L, Han BH, Winter M, Adelhelm P (2019) Sodium storage and electrode dynamics of tin–carbon composite electrodes from bulk precursors for sodium-ion batteries. Adv Funct Mater 29:1900790. https://doi.org/10.1002/adfm.201900790])
#refitem(94, [Zhang J, Wang D-W, Lv W, Zhang S, Liang Q, Zheng D, Kang F, Yang Q-H (2017) Achieving superb sodium storage performance on carbon anodes through an ether-derived solid electrolyte interphase. Energy Environ Sci 10:370–376. https://doi.org/10.1039/c6ee03367a])
#refitem(95, [Giffin GA (2016) Ionic liquid-based electrolytes for “beyond lithium” battery technologies. J Mater Chem A 4:13378–13389. https://doi.org/10.1039/c6ta05260f])
#refitem(96, [Wu L, Moretti A, Buchholz D, Passerini S, Bresser D (2016) Combining ionic liquid-based electrolytes and nanostructured anatase TiO 2 anodes for intrinsically safer sodium-ion batteries. Electrochim Acta 203:109–116. https://doi.org/10.1016/j.electacta.2016.03.124])
#refitem(97, [Shen L, Yang H, Jiang Y, Ma J, Sun T, Zhang M, Zhu N (2021) NASICON-structured Na 2 VTi(PO 4 ) 3 \@C for symmetric aqueous rechargeable Na-Ion batteries with long lifespan. ACS Sustain Chem Eng 9:3490–3497. https://doi.org/10.1021/acssuschemeng.0c07755])
#refitem(98, [Huang Y, Zhao L, Li L, Xie M, Wu F, Chen R (2019) Electrolytes and electrolyte/electrode interfaces in sodium-ion batteries: from scientific research to practical application. Adv Mater 31:1808393. https://doi.org/10.1002/adma.201808393])
#refitem(99, [Wu JF, Zhang R, Fu QF, Zhang JS, Zhou XY, Gao P, Xu CH, Liu J, Guo X (2020) Inorganic solid electrolytes for all-solid-state sodium batteries: fundamentals and strategies for battery optimization. Adv Funct Mater 31:2008165. https://doi.org/10.1002/adfm.202008165])
#refitem(100, [Zhao C, Liu L, Qi X, Lu Y, Wu F, Zhao J, Yu Y, Hu Y-S, Chen L (2018) Solid-State Sodium Batteries. Adv Energy Mater 8:1703012. https://doi.org/10.1002/aenm.201703012])
#refitem(101, [Hartmann P, Bender CL, Vracar M, Durr AK, Garsuch A, Janek J, Adelhelm P (2013) A rechargeable room-temperature sodium superoxide (NaO 2 ) battery. Nat Mater 12:228–232. https://doi.org/10.1038/nmat3486 PubMed])
#refitem(102, [Kummer J, Weber N (1967) A sodium-Sulfur secondary battery. Proc Ann Power Sources Conf 19:113–115. https://doi.org/10.4271/670179])
#refitem(103, [Eng AYS, Kumar V, Zhang Y, Luo J, Wang W, Sun Y, Li W, Seh ZW (2021) Room-temperature sodium–sulfur batteries and beyond: realizing practical high energy systems through anode, cathode, and electrolyte engineering. Adv Energy Mater 11:2003493. https://doi.org/10.1002/aenm.202003493])
#refitem(104, [Dominko R, Bitenc J, Berthelot R, Gauthier M, Pagot G, Di Noto V (2020) Magnesium batteries: current picture and missing pieces of the puzzle. J Power Sources 478:229027. https://doi.org/10.1016/j.jpowsour.2020.229027])
#refitem(105, [Wu X, Dou Y, Lian R, Wang Y, Wei Y (2022) Understanding rechargeable magnesium ion batteries via first-principles computations: a comprehensive review. Energy Storage Mater 48:344–355. https://doi.org/10.1016/j.ensm.2022.03.039])
#refitem(106, [Yoo HD, Shterenberg I, Gofer Y, Gershinsky G, Pour N, Aurbach D (2013) Mg rechargeable batteries: an on-going challenge. Energy Environ Sci 6:2265–2279. https://doi.org/10.1039/c3ee40871j])
#refitem(107, [Aurbach D, Cohen Y, Moshkovich M (2001) The study of reversible magnesium deposition by in situ scanning Tunneling microscopy. Electrochem Solid-State Lett 4:A113. https://doi.org/10.1149/1.1379828])
#refitem(108, [Matsui M (2011) Study on electrochemically deposited Mg metal. J Power Sources 196:7048–7055. https://doi.org/10.1016/j.jpowsour.2010.11.141])
#refitem(109, [Ding MS, Diemant T, Behm RJ, Passerini S, Giffin GA (2018) Dendrite growth in Mg metal cells containing Mg(TFSI)2/Glyme electrolytes. J Electrochem Soc 165:A1983–A1990. https://doi.org/10.1149/2.1471809jes])
#refitem(110, [Davidson R, Verma A, Santos D, Hao F, Fincher C, Xiang S, Van Buskirk J, Xie K, Pharr M, Mukherjee PP, Banerjee S (2018) Formation of magnesium dendrites during electrodeposition. ACS Energy Lett 4:375–376. https://doi.org/10.1021/acsenergylett.8b02470])
#refitem(111, [Bitenc J, Pirnat K, Žagar E, Randon-Vitanova A, Dominko R (2019) Effect of salts on the electrochemical performance of Mg metal–organic battery. J Power Sources 430:90–94. https://doi.org/10.1016/j.jpowsour.2019.04.114])
#refitem(112, [Son SB, Gao T, Harvey SP, Steirer KX, Stokes A, Norman A, Wang C, Cresce A, Xu K, Ban C (2018) An artificial interphase enables reversible magnesium chemistry in carbonate electrolytes. Nat Chem 10:532–539. https://doi.org/10.1038/s41557-018-0019-6 PubMed])
#refitem(113, [Gregory TD, Hoffman RJ, Winterton RC (2019) Nonaqueous electrochemistry of magnesium: applications to energy storage. J Electrochem Soc 137:775–780. https://doi.org/10.1149/1.2086553])
#refitem(114, [Aurbach D, Lu Z, Schechter A, Gofer Y, Gizbar H, Turgeman R, Cohen Y, Moshkovich M, Levi E (2000) Prototype systems for rechargeable magnesium batteries. Nature 407:724–727. https://doi.org/10.1038/35037553 PubMed])
#refitem(115, [Liang Y, Feng R, Yang S, Ma H, Liang J, Chen J (2011) Rechargeable Mg batteries with graphene-like MoS 2 cathode and ultrasmall Mg nanoparticle anode. Adv Mater 23:640–643. https://doi.org/10.1002/adma.201003560 PubMed])
#refitem(116, [Lv R, Guan X, Zhang J, Xia Y, Luo J (2020) Enabling Mg metal anodes rechargeable in conventional electrolytes by fast ionic transport interphase. Natl Sci Rev 7:333–341. https://doi.org/10.1093/nsr/nwz157 PubMed])
#refitem(117, [Zhang J, Guan X, Lv R, Wang D, Liu P, Luo J (2020) Rechargeable Mg metal batteries enabled by a protection layer formed in vivo. Energy Storage Mater 26:408–413. https://doi.org/10.1016/j.ensm.2019.11.012])
#refitem(118, [Niu J, Zhang Z, Aurbach D (2020) Alloy anode materials for rechargeable Mg ion batteries. Adv Energy Mater 10:2000697. https://doi.org/10.1002/aenm.202000697])
#refitem(119, [Kravchyk KV, Piveteau L, Caputo R, He M, Stadie NP, Bodnarchuk MI, Lechner RT, Kovalenko MV (2018) Colloidal bismuth nanocrystals as a model anode material for rechargeable mg-ion batteries: atomistic and mesoscale insights. ACS Nano 12:8297–8307. https://doi.org/10.1021/acsnano.8b03572 PubMed])
#refitem(120, [Blondeau L, Foy E, Khodja H, Gauthier M (2018) Unexpected behavior of the InSb alloy in Mg-Ion batteries: unlocking the reversibility of Sb. J Phys Chem C 123:1120–1126. https://doi.org/10.1021/acs.jpcc.8b10913])
#refitem(121, [Niu J, Yin K, Gao H, Song M, Ma W, Peng Z, Zhang Z (2019) Composition- and size-modulated porous bismuth-tin biphase alloys as anodes for advanced magnesium ion batteries. Nanoscale 11:15279–15288. https://doi.org/10.1039/c9nr05399a PubMed])
#refitem(122, [Song M, Niu J, Yin K, Gao H, Zhang C, Ma W, Luo F, Peng Z, Zhang Z (2019) Self-supporting, eutectic-like, nanoporous biphase bismuth-tin film for high-performance magnesium storage. Nano Res 12:801–808. https://doi.org/10.1007/s12274-019-2291-1])
#refitem(123, [Liu Z, Lee J, Xiang G, Glass HF, Keyzer EN, Dutton SE, Grey CP (2017) Insights into the electrochemical performances of Bi anodes for Mg ion batteries using 25 Mg solid state NMR spectroscopy. Chem Commun 53:743–746. https://doi.org/10.1039/c6cc08430c])
#refitem(124, [Kawaguchi M, Kurasaki A (2012) Intercalation of magnesium into a graphite-like layered material of composition BC 2 N. Chem Commun 48:6897–6899. https://doi.org/10.1039/c2cc31435e])
#refitem(125, [Kim D-M, Jung SC, Ha S, Kim Y, Park Y, Ryu JH, Han Y-K, Lee KT (2018) Cointercalation of Mg 2+ ions into graphite for magnesium-ion batteries. Chem Mater 30:3199–3203. https://doi.org/10.1021/acs.chemmater.8b00288])
#refitem(126, [Aslanzadeh SA (2020) A computational study on the potential application of zigzag carbon nanotubes in Mg-ion batteries. Struct Chem 31:1073–1078. https://doi.org/10.1007/s11224-019-01485-9])
#refitem(127, [Er D, Detsi E, Kumar H, Shenoy VB (2016) Defective graphene and graphene allotropes as high-capacity anode materials for Mg ion batteries. ACS Energy Lett 1:638–645. https://doi.org/10.1021/acsenergylett.6b00308])
#refitem(128, [Yu Y, Guo Z, Peng Q, Zhou J, Sun Z (2019) Novel two-dimensional molybdenum carbides as high capacity anodes for lithium/sodium-ion batteries. J Mater Chem A 7:12145–12153. https://doi.org/10.1039/c9ta02650a])
#refitem(129, [Guo Z, Zhou J, Sun Z (2017) New two-dimensional transition metal borides for Li ion batteries and electrocatalysis. J Mater Chem A 5:23530–23535. https://doi.org/10.1039/c7ta08665b])
#refitem(130, [Meng Y, Wang D, Zhao Y, Lian R, Wei Y, Bian X, Gao Y, Du F, Liu B, Chen G (2017) Ultrathin TiO 2 -B nanowires as an anode material for Mg-ion batteries based on a surface Mg storage mechanism. Nanoscale 9:12934–12940. https://doi.org/10.1039/c7nr03493h PubMed])
#refitem(131, [Levi M, Lancri E, Levi E, Gizbar H, Gofer Y, Aurbach D (2005) The effect of the anionic framework of MoX Chevrel Phase (X=S, Se) on the thermodynamics and the kinetics of the electrochemical insertion of Mg ions. Solid State Ionics 176:1695–1699. https://doi.org/10.1016/j.ssi.2005.04.019])
#refitem(132, [Yoo HD, Liang Y, Dong H, Lin J, Wang H, Liu Y, Ma L, Wu T, Li Y, Ru Q, Jing Y, An Q, Zhou W, Guo J, Lu J, Pantelides ST, Qian X, Yao Y (2017) Fast kinetics of magnesium monochloride cations in interlayer-expanded titanium disulfide for magnesium rechargeable batteries. Nat Commun 8:339. https://doi.org/10.1038/s41467-017-00431-9 PubMed PubMedCentral])
#refitem(133, [Yang S, Li D, Zhang T, Tao Z, Chen J (2011) First-principles study of zigzag MoS2 nanoribbon as a promising cathode material for rechargeable Mg batteries. J Phys Chem C 116:1307–1312. https://doi.org/10.1021/jp2097026])
#refitem(134, [Liu F, Wang T, Liu X, Fan LZ (2020) Challenges and recent Progress on key materials for rechargeable magnesium batteries. Adv Energy Mater 11:2000787. https://doi.org/10.1002/aenm.202000787])
#refitem(135, [Ling C, Banerjee D, Song W, Zhang M, Matsui M (2012) First-principles study of the magnesiation of olivines: redox reaction mechanism, electrochemical and thermodynamic properties. J Mater Chem 22:13517. https://doi.org/10.1039/c2jm31122d])
#refitem(136, [Chen X, Bleken FL, Løvvik OM, Vullum-Bruer F (2016) Comparing electrochemical performance of transition metal silicate cathodes and chevrel phase Mo6S8 in the analogous rechargeable Mg-ion battery system. J Power Sources 321:76–86. https://doi.org/10.1016/j.jpowsour.2016.04.094])
#refitem(137, [Zhang R, Ling C (2016) Unveil the chemistry of olivine FePO 4 as magnesium battery cathode. ACS Appl Mater Interfaces 8:18018–18026. https://doi.org/10.1021/acsami.6b03297 PubMed])
#refitem(138, [Tran NA, Do Van Thanh N, Le MLP (2021) Organic positive materials for magnesium batteries: a review. Chemistry 27:9198–9217. https://doi.org/10.1002/chem.202100223 PubMed])
#refitem(139, [Vizintin A, Bitenc J, Kopac Lautar A, Grdadolnik J, Randon Vitanova A, Pirnat K (2020) Redox mechanisms in Li and Mg batteries containing poly(phenanthrene quinone)/graphene cathodes using operando ATR-IR spectroscopy. ChemSusChem 13:2328–2336. https://doi.org/10.1002/cssc.202000054 PubMed PubMedCentral])
#refitem(140, [Fan X, Wang F, Ji X, Wang R, Gao T, Hou S, Chen J, Deng T, Li X, Chen L, Luo C, Wang L, Wang C (2018) A universal organic cathode for ultrafast lithium and multivalent metal batteries. Angew Chem 130:7264–7268. https://doi.org/10.1002/ange.201803703])
#refitem(141, [Bančič T, Bitenc J, Pirnat K, Kopač Lautar A, Grdadolnik J, Randon Vitanova A, Dominko R (2018) Electrochemical performance and redox mechanism of naphthalene-hydrazine diimide polymer as a cathode in magnesium battery. J Power Sources 395:25–30. https://doi.org/10.1016/j.jpowsour.2018.05.051])
#refitem(142, [Bitenc J, Pavcnik T, Kosir U, Pirnat K (2020) Quinone based materials as renewable high energy density cathode materials for rechargeable magnesium batteries. Materials 13. https://doi.org/10.3390/ma13030506])
#refitem(143, [Mohtadi R, Mizuno F (2014) Magnesium batteries: current state of the art, issues and future perspectives. Beilstein J Nanotechnol 5:1291–1311. https://doi.org/10.3762/bjnano.5.143 PubMed PubMedCentral])
#refitem(144, [Novák P, Shklover V, Nesper R (1994) Magnesium insertion in vanadium oxides: a structural study. Z Phys Chem 185:51–68. https://doi.org/10.1524/zpch.1994.185.Part\_1.051])
#refitem(145, [Novák P, Desilvestro J (2019) Electrochemical insertion of magnesium in metal oxides and Sulfides from aprotic electrolytes. J Electrochem Soc 140:140–144. https://doi.org/10.1149/1.2056075])
#refitem(146, [Ji X, Chen J, Wang F, Sun W, Ruan Y, Miao L, Jiang J, Wang C (2018) Water-activated VOPO 4 for magnesium ion batteries. Nano Lett 18:6441–6448. https://doi.org/10.1021/acs.nanolett.8b02854 PubMed])
#refitem(147, [Song J, Noked M, Gillette E, Duay J, Rubloff G, Lee SB (2015) Activation of a MnO 2 cathode by water-stimulated Mg 2+ insertion for a magnesium ion battery. Phys Chem Chem Phys 17:5256–5264. https://doi.org/10.1039/c4cp05591h PubMed])
#refitem(148, [Ponrouch A, Frontera C, Barde F, Palacin MR (2016) Towards a calcium-based rechargeable battery. Nat Mater 15:169–172. https://doi.org/10.1038/nmat4462 PubMed])
#refitem(149, [Stievano L, de Meatza I, Bitenc J, Cavallo C, Brutti S, Navarra MA (2021) Emerging calcium batteries. J Power Sources 482:228875. https://doi.org/10.1016/j.jpowsour.2020.228875])
#refitem(150, [Hosein ID (2021) The promise of calcium batteries: open perspectives and fair comparisons. ACS Energy Lett 6:1560–1565. https://doi.org/10.1021/acsenergylett.1c00593])
#refitem(151, [Monti D, Ponrouch A, Araujo RB, Barde F, Johansson P, Palacin MR (2019) Multivalent batteries-prospects for high energy density: Ca batteries. Front Chem 7:79. https://doi.org/10.3389/fchem.2019.00079 PubMed PubMedCentral])
#refitem(152, [Arroyo-de Dompablo ME, Ponrouch A, Johansson P, Palacin MR (2020) Achievements, challenges, and prospects of calcium batteries. Chem Rev 120:6331–6357. https://doi.org/10.1021/acs.chemrev.9b00339 PubMed])
#refitem(153, [Ponrouch A, Bitenc J, Dominko R, Lindahl N, Johansson P, Palacin MR (2019) Multivalent rechargeable batteries. Energy Storage Mater 20:253–262. https://doi.org/10.1016/j.ensm.2019.04.012])
#refitem(154, [Shannon RD (1976) Revised effective ionic radii and systematic studies of interatomic distances in halides and chalcogenides. Acta Crystallogr A 32:751–767. https://doi.org/10.1107/s0567739476001551])
#refitem(155, [Shannon RD, Prewitt CT (1969) Effective ionic radii in oxides and fluorides. Acta Crystallogr Sect B: Struct Sci Cryst Eng Mater 25:925–946. https://doi.org/10.1107/s0567740869003220])
#refitem(156, [Hans Wedepohl K (1995) The composition of the continental crust. Geochim Cosmochim Acta 59:1217–1232. https://doi.org/10.1016/0016-7037(95)00038-2])
#refitem(157, [Jacks DS, Stuermer M (2020) What drives commodity price booms and busts? Energy Econ 85:104035. https://doi.org/10.1016/j.eneco.2018.05.023])
#refitem(158, [Atoji M (1971) Neutron structure analysis of cubic CaC2and KCN. J Chem Phys 54:3514–3516. https://doi.org/10.1063/1.1675375])
#refitem(159, [Ozawa K (ed) (2009) Lithium ion rechargeable batteries. Wiley-VCH. https://doi.org/10.1002/9783527629022])
#refitem(160, [Wang D, Gao X, Chen Y, Jin L, Kuss C, Bruce PG (2018) Plating and stripping calcium in an organic electrolyte. Nat Mater 17:16–20. https://doi.org/10.1038/nmat5036 PubMed])
#refitem(161, [Shyamsunder A, Blanc LE, Assoud A, Nazar LF (2019) Reversible calcium plating and stripping at room temperature using a borate salt. ACS Energy Lett 4:2271–2276. https://doi.org/10.1021/acsenergylett.9b01550])
#refitem(162, [Nielson KV, Luo J, Liu TL (2020) Optimizing calcium electrolytes by solvent manipulation for calcium batteries. Batter Supercaps 3:766–772. https://doi.org/10.1002/batt.202000005])
#refitem(163, [Tchitchekova DS, Monti D, Johansson P, Bardé F, Randon-Vitanova A, Palacín MR, Ponrouch A (2017) On the reliability of half-cell tests for monovalent (Li + , Na + ) and divalent (Mg2+, Ca2+) cation based batteries. J Electrochem Soc 164:A1384–A1392. https://doi.org/10.1149/2.0411707jes])
#refitem(164, [Dugas R, Forero-Saboya JD, Ponrouch A (2019) Methods and protocols for reliable electrochemical testing in post-Li batteries (Na, K, Mg, and Ca). Chem Mater 31:8613–8628. https://doi.org/10.1021/acs.chemmater.9b02776 PubMed PubMedCentral])
#refitem(165, [Xu ZL, Park J, Wang J, Moon H, Yoon G, Lim J, Ko YJ, Cho SP, Lee SY, Kang K (2021) A new high-voltage calcium intercalation host for ultra-stable and high-power calcium rechargeable batteries. Nat Commun 12:3369. https://doi.org/10.1038/s41467-021-23703-x PubMed PubMedCentral])
#refitem(166, [Deng X, Li L, Zhang G, Zhao X, Hao J, Han C, Li B (2022) Anode chemistry in calcium ion batteries: a review. Energy Storage Mater 53:467–481. https://doi.org/10.1016/j.ensm.2022.09.033])
#refitem(167, [Lv T, Suo L (2021) Water-in-salt widens the electrochemical stability window: thermodynamic and kinetic factors. Curr Opin Electrochem 29:100818. https://doi.org/10.1016/j.coelec.2021.100818])
#refitem(168, [Zhang J, Cao Z, Zhou L, Park G-T, Cavallo L, Wang L, Alshareef HN, Sun Y-K, Ming J (2020) Model-based Design of Stable Electrolytes for potassium ion batteries. ACS Energy Lett 5:3124–3131. https://doi.org/10.1021/acsenergylett.0c01634])
#refitem(169, [Han C, Li H, Li Y, Zhu J, Zhi C (2021) Proton-assisted calcium-ion storage in aromatic organic molecular crystal with coplanar stacked structure. Nat Commun 12:2400. https://doi.org/10.1038/s41467-021-22698-9 PubMed PubMedCentral])
#refitem(170, [Xu X, Duan M, Yue Y, Li Q, Zhang X, Wu L, Wu P, Song B, Mai L (2019) Bilayered Mg0.25V2O5·H2O as a stable cathode for rechargeable Ca-Ion batteries. ACS Energy Lett 4:1328–1335. https://doi.org/10.1021/acsenergylett.9b00830])
#refitem(171, [Li Z, Fuhr O, Fichtner M, Zhao-Karger Z (2019) Towards stable and efficient electrolytes for room-temperature rechargeable calcium batteries. Energy Environ Sci 12:3496–3501. https://doi.org/10.1039/c9ee01699f])
#refitem(172, [Song H, Li Y, Tian F, Wang C (2022) Electrolyte optimization and interphase regulation for significantly enhanced storage capability in ca-metal batteries. Adv Funct Mater 32:2200004. https://doi.org/10.1002/adfm.202200004])
#refitem(173, [Palacin MR (2009) Recent advances in rechargeable battery materials: a chemist’s perspective. Chem Soc Rev 38:2565–2575. https://doi.org/10.1039/b820555h PubMed])
