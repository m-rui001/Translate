#import "../template.typ": *

= 第 15 章　开放电池体系的技术经济分析
#chapmeta([Christine Minke], [循环经济系统讲席，克劳斯塔尔工业大学，德国克劳斯塔尔-采勒费尔德], [技术经济分析；成本评估；液流电池])


== 15.1 技术经济分析的自下而上方法

新兴技术的技术经济分析需要自下而上的方法。理想情况下，它应由三个相互关联的建模层级组成（图 15.1）。其基础是电化学层级。考虑热力学约束（开路电池电压，OCV）和损失后的电池性能计算可用于评估可达到的功率 #emph[P]，而电解质中氧化还原活性物种的可用量决定能量含量 #emph[E]。在组件层级，确定电芯关键元件（膜、电极、双极板）和电解质的成本。最后，系统层级必须考虑技术系统设计，包括功率电子装置以及所考虑应用的电厂辅助设备（BOP）。

#figcetz("15.1", [液流电池技术经济建模中的层级关联。（来源：Christine Minke）], fig151-levels())

=== 15.1.1 液流电池的电化学特性

液流电池（FB）中可达到的功率 #emph[P] 可通过电芯数量 #emph[N] 和单个电芯功率计算，后者由电芯电压 #emph[U]#sub[cell]、施加的电流密度 #emph[I] 和电芯面积 #emph[A]#sub[cell] 给出：

#diseq[$ P = N dot P_"cell" = U_"cell" dot i dot A_"cell" $]

然后可基于开路电池电压 #emph[U]₀ 和损失 #emph[R]#sub[cell] 方便地计算电芯电压：

#diseq[$ U_"cell" = U_0 - R_"cell" dot i $]

开路电池电压取决于热力学平衡电位、电解质组成（即电池的荷电状态 SOC）以及各种损失。用能斯特方程精确计算相当复杂，因为浓电解质混合物表现出非理想行为 \[4\]。更困难的是确定由电解质和电池组件（膜、电极、双极板）的欧姆电阻、半电池反应的动力学过电位以及传质阻力引起的额外浓差极化所导致的电流密度相关损失 \[1\]。此外，析氢 \[16\] 等副反应以及氧化还原活性物种穿过膜的传输（即交叉 \[15\]）也是精确描述液流电池动态性能时必须考虑的影响。

然而，从技术经济分析角度对这类损失进行简化而又足够精确的评估时，可采用总电芯电阻 #emph[R]#sub[cell] \[17\]，它可方便地从实测极化曲线或更详细的基于物理化学的液流电池模型中获得。由此得到的电池功率方程为：

#diseq[$ P = N dot (U_0 - R_"cell" dot i) dot i dot A_"cell" $]

电池的能量含量 #emph[E] 是功率 #emph[P] 与充/放电时间 #emph[t] 的乘积：

#diseq[$ E = P dot t $]

根据法拉第定律，可利用元电荷 #emph[e]、转移电子数 #emph[z] 和阿伏伽德罗常数 #emph[N]#sub[A] 计算电解质中氧化还原活性物种所需的摩尔流率 $dot(n)_"R"$：

#diseq[$ dot(n)_"R" = P / (U_"cell" dot e dot z dot N_A) $]

于是正极电解质 PE 和负极电解质 NE 的体积可由下式求得：

#diseq[$ V_"PE" = V_"NE" = (dot(n)_"R" dot t) / (c_"R" dot "DOD") $]

其中，#emph[c]#sub[R] 是氧化还原活性物种的浓度，DOD 是放电深度，即电池最小与最大 SOC 之差。

最后，泵送功率 #emph[P]ₚᵤₘₚ 可通过流经电芯的电解质流量 $dot(V)$ 及相应的压降 Δ#emph[p] 来估算：

#diseq[$ P_"pump" = dot(V) dot Delta p = f dot (dot(n)_"R") / c_"R" dot Delta p $]

因子 #emph[f] 是理论所需流量的合理倍数（例如十倍），用于维持两个半电池中近似恒定的浓度；压降通常用达西定律计算。

利用上述各量，还可以计算液流电池电堆或系统的能量效率：

#diseq[$ eta_"E" = (P_"discharge" - P_"pump") / (-P_"charge") = eta_"C" dot eta_"V" $]

这里，电芯的库仑效率 #emph[η]#sub[C] 和电压效率 #emph[η]#sub[V] 分别定义为放电与充电电压之比。库仑效率主要受副反应和交叉过程影响，通常高于 95%。另一方面，电压效率由电流密度相关损失决定，在电流密度选择合理时典型值约为 80%。

=== 15.1.2 液流电池的组件成本

液流电池的关键组件是含氧化还原活性物种的电解质以及电堆核心元件，即膜、双极板（BPP）和电极。

膜的技术经济分析已在先前工作中给出 \[13\]。研究表明，对于价格相对较高的阳离子交换膜（即 Nafion#super[TM]），膜对总成本有显著影响。此外，鉴于生产工艺复杂且原材料昂贵，这些价格不太可能大幅下降。替代方案是基于磺化聚醚醚酮（SPEEK）或其他低成本材料的低成本膜 \[3\]，或甚至更具成本效益的纳米多孔隔膜。然而，与致密膜相比增强的对流需要有效控制两个半电池之间的压差 \[20\]。

如碳-聚合物双极板的技术经济分析所示 \[10\]，双极板对成本的影响位居第二。特别是石墨原材料的选择决定了复合材料的可加工性、生产成本和电化学性能。仍然存在的挑战是大面积双极板的制造。对于平方米级尺寸，标准方法（即注塑成型）不再适用，而适用于商业应用的合适挤出技术尚待开发 \[12\]。

考虑到每个单元电芯需要两个电极，碳电极的电极成本可设定在与双极板成本大致相同的水平。然而，根据碳电极生产所用原材料的不同，可能存在相当大的差异 \[11\]。

最后但同样重要的是，电解质对液流电池总成本具有极高重要性。对最先进的全钒液流电池（VFB）系统的详细分析表明，根据电池的 #emph[E]/#emph[P] 比，高达 50% 的总成本可归因于钒原材料 \[14\]。这方面的一大问题是钒价强烈波动以及未来价格走势的不确定性。尽管可能开发出基于五氧化二钒的更低成本电解质生产工艺 \[5, 8\]，VFB 的原材料成本仍将居高不下。

因此，近年来基于（可能）更廉价氧化还原活性组分的液流电池技术开发有所加强。一个突出例子是电解质成本极低的全铁液流电池 \[19\]。其他研究者提出了醌类等有机氧化还原活性组分 \[7\]。然而，与寿命几乎无限的无机能量载体不同，这些有机物质容易发生化学和电化学降解。因此，这些材料的稳定性是其成本效益的关键参数 \[2, 6\]。

对于给定额定功率 #emph[P] 和能量含量 #emph[E] 的液流电池，关键组件所需数量的计算很直接 \[12\]：

=== 15.1.3 液流电池的系统成本

系统描述可以单独定义。不过，为保证技术经济研究的准确性和透明度，强烈建议采用线性且全面的系统定义。图 15.2 展示了液流电池的详细技术系统定义。

#figimg("15.2", [液流电池的详细技术系统定义。（来源：Christine Minke）], "/figures/fig15.2.svg", width: 7.77cm)

它由能量子系统（关键组件为电解质）、功率子系统（含电芯电堆）、功率电子装置以及电厂辅助设备组件构成。其他方面（如建筑和场地）在技术模型中通常不详细考虑，但可以在技术经济模型的完整系统定义中纳入。

== 15.2 技术经济分析中的数据基础与质量

输入数据的质量对任何定量评估都至关重要。输入数据包括技术数据和经济数据。数据质量涵盖数据的性质与来源（一手、二手、估算）以及不确定性方面（准确性、有效性、时间依赖性）。

=== 15.2.1 输入数据

输入数据需要以技术和经济指标形式提供。技术数据至少应包括以下关键指标：

在更详细的技术描述中，关键指标清单还应补充：

考虑电池系统的制造时，应提供关于材料、电芯几何结构和制造工艺（包括能耗）的数据。电池运行需要由电化学测量得到的详细数据，以定量描述性能、寿命和循环寿命。

经济输入数据必须与技术自下而上系统描述相对应。因此，在第一个处理步骤中，价格数据必须适配技术组件描述；对于液流电池，通常按面积或功率比以及体积或能量比来指定。材料、组件或系统的价格数据通常还需补充制造成本或至少装配成本。此外，详细成本数据往往仅限于关键组件，而其他系统组件（如 BOP）的成本则通过补充系数计算。

=== 15.2.2 数据质量

输入数据可来自一手或二手来源。一手数据是直接从主要来源（即特定制造工艺或运行现场的具体电池）获取的数据。将所有数据都作为一手数据收集几乎不可能。因此，二手数据或通用数据被广泛使用，包括来自文献、数据库或手册的数据。若有任何数据缺口，可使用估算和类比，并仔细记录。就其本质而言，估算的数据质量最低。总之，数据质量与数据可得性密切相关。

这种数据质量排序的一个合理例外是价格数据。由于复杂的市场和社会经济变化，价格数据可能随时间高度波动。因此，来自供应商特定价格信息的离散一手数据可能可靠性较低。从这个角度看，来自数据库、具有合理技术、地理和时间评估限制的通用数据更可取。

不确定性方面涵盖数据的准确性、有效性和时间依赖性。准确性涉及数据的可靠性和完整性。此外最好使所有系统组件的准确性保持均衡，以避免模型内部出现不对称。有效性和时间依赖性指数据与研究日期的适用性和时间相关性。在调整电池设计（例如从千瓦级放大到兆瓦级）时复用输入数据并不少见。时间相关性在旨在预测未来发展的前瞻性技术经济分析中尤为重要。这些预测通常具有不确定性，必须通过敏感性分析适当反映。

== 15.3 技术经济分析中的目标指标

本节介绍开放电池体系技术经济分析中五个常用经济目标指标的经济建模方法，即生产成本 #emph[C]、资本支出与运营支出 CAPEX 与 OPEX，以及由此导出的总储存成本和平准化储存成本 LCOS。

=== 15.3.1 资本成本

技术经济评估的一个常见目标是对液流电池系统的资本成本 #emph[C]（同义词为系统成本或生产成本）进行计算和敏感性分析。为此，采用准确而详细的自下而上建模方法并结合高质量输入数据更为有利。常见的详细程度是编制组件清单，列出按质量、体积、面积或单元计的成本。文献中的详细程度差异很大。一方面，清单可能仅限于关键组件；另一方面，可以对任何组件的每个生产过程建立详细过程模型，涵盖输入材料、机械加工和人工，从而达到最高详细程度。

资本成本 #emph[C] 可表示为每个液流电池的欧元绝对成本（或其他货币），也可表示为比成本形式。这些可以是功率比或能量比成本，通常相对于额定系统功率（EUR/kW）或额定能量容量（EUR/(kWh)）。在任何技术经济模型中，结果对 #emph[E/P] 比的依赖都不容忽视。因此，技术经济评估中的成本结构通常反映能量 #emph[E] 和功率 #emph[P] 的独立可扩展性。常用两种不同方法 \[14\]。一种方法将所有项目分配到预定义的功率子系统或能量子系统，从而得到描述总系统成本 #emph[C]（以欧元计）的数学方程，即功率子系统成本与能量子系统成本之和：

#diseq[$ C = P dot c_(P,"sub") + E dot c_(E,"sub") $]

其中功率子系统和能量子系统的成本率分别为 #emph[c]#sub[P,sub]（EUR/kW）和 #emph[c]#sub[E,sub]（EUR/(kWh)）。#emph[c]#sub[P,sub] 和 #emph[c]#sub[E,sub] 的各个加项是图 15.2 所列组件的成本。

另一种方法在方程中加入固定成本 #emph[C]#sub[fix]，其思路是并非所有项目都可分配到能量和功率子系统：

#diseq[$ C = P dot c_(P,"sub") + E dot c_(E,"sub") + C_"fix" $]

为计算 EUR/kW 和 EUR/(kWh) 的比系统成本，可将总系统成本除以额定系统功率 #emph[c]#sub[P] = #emph[C]/#emph[P] 或能量容量 #emph[c]#sub[E] = #emph[C]/#emph[E]。

这些指标的信息价值有限，必须始终结合 #emph[E/P] 比来考虑。一个说明性例子是将其应用于功率范围 10 至 1000 kW、提供 #emph[E/P] = 2 至 10 h 能量的 VFB：

#diseq[$ C_"VFB" = P dot 1000 " EUR/kW" + E dot 300 " EUR/kWh" $]

该经验公式基于对文献和价格的详细定性与定量分析 \[12\]。

=== 15.3.2 总储存成本

总储存成本是技术经济分析中的常用术语，特别是在不同储能技术的比较研究中。然而，该术语尚未形成标准化的数学定义。总体而言，从用户角度看，它包括与购买和使用电池系统相关的所有费用。

在此背景下更标准化的术语是平准化储存成本（LCOS）。其定义和应用类似于针对光伏系统等发电技术计算的平准化能源成本（LCOE）。其基本思想是计算系统输出的每千瓦时能量的价格。因此，LCOS 定义为投资期内的总拥有成本除以储能系统输送的能量。

为计算 LCOS，可将上述资本成本评估方法从两方面扩展：第一，考虑 CAPEX 的额外成本项，从而计入投资；第二，考虑运行阶段及相关 OPEX。LCOS 以液流电池在其寿命期内、总共 #emph[N]#sub[cycle] 次充放电循环中输出的能量 #emph[E] 的每 kWh 欧元数表示。因此，LCOS 取决于系统能量效率、DOD、寿命和电价。这些相互关系的简化数学描述为：

#diseq[$ "LCOS" = ("CAPEX" + "OPEX") / (E dot N_"cycle") $]

参照扩展资本价值法的性质，包含货币价值时间相关性的完整数学方程为：

#diseq[$ "LCOS" = sum_(t=0)^n (("CAPEX"_t - R_t + "OPEX"_t + c_("el",t) dot E_t / eta) / ((1 + i)^t dot E_t)) $]

其中考虑寿命从 #emph[t] = 0 到第 #emph[n] 年、储存组件寿命终了时的残值 #emph[R]、电价 #emph[c]ₑₗ、电池每年输出能量 #emph[E]ₜ、系统能量效率 #emph[η] 以及折现率 #emph[i]。

计算 CAPEX 的额外成本项包括利率以及与借款和资产管理相关的其他成本，以及液流电池组件和系统的运输与安装成本。

OPEX 通常包括运行与维护费率以及输入电池的能量成本。这些成本必须除以系统效率，以计算可从系统放出的能量。在技术经济分析进行盈利能力评估时（即将 CAPEX 和 OPEX 与寿命期收入比较），会考虑由此产生的能量损失。下文列出了液流电池技术经济分析中所用经济参数的一些示例 \[18\]：

该关键指标非常复杂，因此下面给出 VFB 的一些示例数值供参考。类似于上一节关于资本成本的讨论，对于 2 至 10 h 的 #emph[E/P] 比，计算得到 LCOS = 0.05 至 0.30 EUR/(kWh)，并随 #emph[E/P] 增大而降低 \[17\]。两项可比研究考虑 #emph[E/P] = 4 h 的 VFB \[9, 18\]。这三项独立研究一致认为 LCOS 的可能范围为 0.10 至 0.25 EUR/(kWh)。不过，当考虑维护成本以延长 VFB 使用寿命时，假设 LCOS 较高，为 0.15 至 0.35 EUR/(kWh)，并随维护投入增加而升高 \[9\]。

== 15.4 结论

总之，针对液流电池技术经济分析，目前尚无关于范围或详细程度的标准定义。本小节为通常存在不确定性的新兴技术技术经济分析提供了评估框架。液流电池有多种变体，涵盖广泛的活性物种、额定功率、能量容量、电芯几何结构、材料选择和运行策略。面对这种复杂程度，详细且透明的技术经济分析就显得更加重要。

因此，应特别重视液流电池高度复杂的技术维度。技术模型可以保持相当简单，但至少应包括关键指标，即 #emph[E/P] 比、总欧姆电芯电阻、电流密度、系统能量效率以及组件和系统寿命。技术数据透明的技术经济分析能产生更有意义的结果，尤其是在经测量数据验证时。

== 参考文献

#refitem(1, [Arenas LF, Ponce de León C, Walsh FC (2019) Redox flow batteries for energy storage: their promise, achievements and challenges. Curr Opin Electrochem 16:117–126 https://doi.org/10.1016/j.coelec.2019.05.007])
#refitem(2, [Brushett FR, Aziz MJ, Rodby KE (2020) On lifetime and cost of redox-active organics for aqueous flow batteries. ACS Energy Lett 5(3):879–884 https://doi.org/10.1021/acsenergylett.0c00140])
#refitem(3, [Düerkop D, Widdecke H, Schilde C, Kunz U, Schmiemann A (2021) Polymer membranes for all-vanadium redox flow batteries: a review. Membranes 11(3)])
#refitem(4, [Hayer N, Kohns M (2020) Thermodynamically rigorous description of the open circuit voltage of redox flow batteries. ECS Trans 167(11):110516])
#refitem(5, [Kazacos M, Skyllas-Kazacos M (2006) High energy density vanadium electrolyte solutions, methods of preparation thereof and all-vanadium redox cells and batteries containing high energy vanadium electrolyte solutions US6468688B2])
#refitem(6, [Kwabi DG, Ji Y, Aziz MJ (2020) Electrolyte lifetime in aqueous organic redox flow batteries: a critical review. Chem Rev 120(14):6467–6489 https://doi.org/10.1021/acs.chemrev.9b00599 PubMed])
#refitem(7, [Lin K, Chen Q, Gerhardt MR, Tong L, Kim SB, Eisenach L, Valle AW, Hardee D, Gordon RG, Aziz MJ, Marshak MP (2015) Alkaline quinone flow battery. Science (New York, N.Y.) 349(6255):1529–1532 https://doi.org/10.1126/science.aab3033 PubMed])
#refitem(8, [Martin J, Schafner K, Turek T (2020) Preparation of electrolyte for vanadium redox-flow batteries based on vanadium pentoxide. Energy Technol 8(9):2000522 https://doi.org/10.1002/ente.202000522])
#refitem(9, [Minke C, Dorantes Ledesma MA (2019) Impact of cell design and maintenance strategy on life cycle costs of vanadium redox flow batteries. J Energy Storage 21:571–580 https://doi.org/10.1016/j.est.2018.12.019])
#refitem(10, [Minke C, Hickmann T, dos Santos AR, Kunz U, Turek T (2016) Cost and performance prospects for composite bipolar plates in fuel cells and redox flow batteries. J Power Sour 305:182–190 https://doi.org/10.1016/j.jpowsour.2015.11.052])
#refitem(11, [Minke C, Kunz U, Turek T (2017a) Carbon felt and carbon fiber – a techno-economic assessment of felt electrodes for redox flow battery applications. J Power Sour 342:116–124 https://doi.org/10.1016/j.jpowsour.2016.12.039])
#refitem(12, [Minke C, Kunz U, Turek T (2017b) Techno-economic assessment of novel vanadium redox flow batteries with large-area cells. J Power Sour 361:105–114 https://doi.org/10.1016/j.jpowsour.2017.06.066])
#refitem(13, [Minke C, Turek T (2015) Economics of vanadium redox flow battery membranes. J Power Sour 286:247–257 https://doi.org/10.1016/j.jpowsour.2015.03.144])
#refitem(14, [Minke C, Turek T (2018) Materials, system designs and modelling approaches in techno-economic assessment of all-vanadium redox flow batteries – a review. J Power Sour 376:66–81 https://doi.org/10.1016/j.jpowsour.2017.11.058])
#refitem(15, [Perry ML, Saraidaridis JD, Darling RM (2020) Crossover mitigation strategies for redox-flow batteries. Curr Opin Electrochem 21:311–318 https://doi.org/10.1016/j.coelec.2020.03.024])
#refitem(16, [Rudolph S, Schröder U, Bayanov IM (2013) On-line controlled state of charge rebalancing in vanadium redox flow battery. J Electroanal Chem 703:29–37 https://doi.org/10.1016/j.jelechem.2013.05.011])
#refitem(17, [Skyllas-Kazacos M (2019) (Invited) performance improvements and cost considerations of the vanadium redox flow battery. ECS Trans 89(1):29–45 https://doi.org/10.1149/08901.0029ecst])
#refitem(18, [Viswanathan V, Crawford A, Stephenson D, Kim S, Wang W, Li B, Coffey G, Thomsen E, Graff G, Balducci P, Kintner-Meyer M, Sprenkle V (2014) Cost and performance model for redox flow batteries. J Power Sour 247:1040–1051 https://doi.org/10.1016/j.jpowsour.2012.12.023])
#refitem(19, [Zhang H, Sun C (2021) Cost-effective iron-based aqueous redox flow batteries for large-scale energy storage application: a review. J Power Sour 493(2):229445 https://doi.org/10.1016/j.jpowsour.2020.229445])
#refitem(20, [Zhou XL, Zhao TS, An L, Zeng YK, Wei L (2016) Modeling of ion transport through a porous separator in vanadium redox flow batteries. J Power Sour 327:67–76 https://doi.org/10.1016/j.jpowsour.2016.07.046])
