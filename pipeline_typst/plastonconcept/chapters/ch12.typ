#import "../template.typ": *
#import "../cetz_figs.typ": *

#pagebreak(weak: true)

#heading(level: 1, numbering: none)[第 12 章　新型变形镁合金的设计与开发]

#align(center)[#text(size: 9.8pt, fill: luma(70))[Taisuke Sasaki, Kazuhiro Hono]]

#v(0.45cm)

== 12.1 引言

由于交通运输领域对轻质材料的需求不断增长，以期通过减重降低温室效应气体的排放，镁合金重新引起了研究兴趣。然而，镁合金的应用目前仅限于少数场合，例如用于发动机缸体的铸造合金。如果变形镁合金能够替代汽车车身中的部分结构件，则有望进一步减轻重量。但是，由于变形镁合金的力学性能较差、耐腐蚀性低、易燃以及加工成本高，其应用十分有限。因此，开发新型变形合金对于拓宽镁合金在汽车车身中的应用至关重要。本章通过简要回顾变形镁合金的力学性能，讨论使其在工业上可行的要求。文中提出了一种实现力学性能改善的新概念，并给出了新型可热处理变形镁合金的实例。

== 12.2 变形镁合金的要求

交通运输工具中的大多数结构部件由钢和铝合金构成。若要用变形镁合金替代其中部分材料，最理想的目标材料是 Al–Mg–Si 系（6XXX 系）合金，这类合金被用作车身面板、车门框架和空间框架。

如图 12.1（b）所示，某些镁变形合金的力学性能与 6XXX 系铝合金相当甚至更优。然而，变形镁合金的应用仍然有限。其主要原因之一在于其加工性能与成形性能较差所导致的高加工成本。较低的腐蚀敏感性和可燃性也会限制其应用。不过，可燃性差的问题可以通过添加 Ca 来改善。以下各节将讨论开发工业上可行的变形镁合金的方向，重点在于降低加工成本。

#figimg("12.1", [6XXX 系铝合金与变形镁合金的强度与断裂延伸率之间的关系。数据点取自 Davis (1993)；Abedesian 和 Baker (1999)；Kamado 等 (2005)], "/figures/fig_12_1.png", width: 82%)

=== 12.2.1 挤压合金

图 12.2 给出了多种镁合金与 AA6063 铝合金的挤压极限窗口图（Atwell 和 Barnett，2007）。该图显示了成功挤压所需的挤压温度范围与挤压速度。若挤压温度与速度处于工艺窗口之内，则可预期挤压成功。

#figimg("12.2", [Mg–$"x"$Al–1Zn（$"x"$ = 3, 6）（质量分数，%）合金的挤压极限窗口图。转载自 Atwell 和 Barnett（2007）的文献，经 Springer Nature 许可。], "/figures/fig_12_2.png", width: 54%)

Mg–6Al–1Zn（AZ61）与 Mg–6Zn–0.5Zr（ZK60）是商用变形镁合金，其屈服强度约为 230 MPa，与 AA6063 合金相当。然而，与 AA6063 相比，AZ61 和 ZK60 合金的挤压性能较差。这意味着 AZ61 和 ZK60 的加工成本远高于 AA6063。因此，使这些镁合金具备工业可行性的关键在于大幅改善其挤压性能。

图 12.2 还表明，通过降低合金元素的含量，可以获得更好的挤压性能；Mg–3Al–1Zn（AZ31）、Mg–2Zn–1Mn（ZM21）和 Mg–1Mn（M1）合金的挤压极限窗口远大于 AZ61 和 ZK60 合金。然而，降低合金元素含量伴随着屈服强度的下降（Murai，2004）。Murai 等报道，将 Mg–xAl 合金中的 Al 含量从 x = 2.0 降至 0.5，可以提高最大挤压速度。然而，Al 含量的降低导致屈服强度分别从 180 MPa 降至 140 MPa。使用可析出强化的“稀”合金可能是同时实现优异挤压性和高强度的有前景的途径，因为稀合金可进行固溶处理，并有望在单相区进行挤压。挤压产品有望通过后续的人工时效得到强化。这就是具有优异挤压性的高强度镁合金的设计理念。

== 12.2.2 板材合金

室温成形性是板材合金所需的重要性能之一，因为人们期望降低加工成本。尽管铝合金和钢板在室温下易于通过冲压或其他成形工艺加工成最终形状，但镁合金板材由于室温成形性较差，其成形过程需要约 300 °C 的高温环境。埃里克森杯突试验被广泛用作板材合金成形性的指标。该试验以埃里克森指数（I.E.）值来评价拉伸成形性，该值对应于由球形冲头使杯状金属板变形至断裂所需的高度（图 12.3（a））。图 12.3（b）展示了埃里克森杯突试验后样品的快照，表明 AZ31 商用合金板的拉伸成形性远低于纯铝板；AZ31 板的 I.E. 值仅为 2 ~ 3 mm，远低于纯铝合金的 8.9 mm。

#figimg("12.3", [(a) 埃里克森杯突试验原理示意图。(b) Mg–3Al–1Zn（质量分数，%）(AZ31) 合金与 6XXX 系铝合金薄板经埃里克森杯突试验后的快照。], "/figures/fig_12_3.png", width: 90%)

镁合金板材室温成形性差，归因于其六方密排（hcp）结构导致的滑移系数量有限，以及热轧过程中形成的强 (0002) 织构。如图 12.4（a）所示，在热轧过程中，镁晶粒的 [0002] 方向（c 轴）强烈地平行于板材法向（ND）。在这种情况下，沿板厚方向的变形难以进行，因为在镁合金中室温下滑移系仅限于基面滑移（图 12.4（b））。

#figimg("12.4", [(a) 镁合金板材中形成的典型晶体学织构示意图；(b) 镁及镁合金中基面 $<"a">$ 滑移的示意图], "/figures/fig_12_4.png", width: 90%)

已知弱化基面织构是改善室温成形性差的一种有效途径。例如，向 Mg–1Zn（质量分数，wt.%）合金中添加微量 Ce 可弱化强 (0002) 织构（Mackenzie 和 Pekguleryuz，2008）。Chino 等表明，Mg–1Zn–0.2Ce（wt.%）（ZE10）合金表现出高达 8–9 mm 的 I.E. 值，与 Al–Mg–Si（6XXX 系）铝合金相当（Chino 等，2008，2010a）。在 Mg–Zn 基合金中添加 Ca 或稀土（RE）元素后，也报道了这种弱化织构的形成（Chino 等，2009，2010b，2011；Wu 等，2011；Bhattacharjee 等，2014；Bian 等，2016；Park 等，2017），此外还有通过优化 Mg–Zn 和 Mg–Al 合金的热机械加工路线实现弱化织构的报道（Chino 和 Mabuchi，2009；Huang 等，2009，2011，2012，2015a，b；Suzuki 等，2015；Yi 等，2016；Trang 等，2018）。

图 12.5 给出了各种镁合金的屈服强度 $sigma_("ys")$ 与 I.E. 值之间的关系。一些镁合金的拉伸成形性与铝合金相当。然而，I.E. 值与屈服强度 $sigma_("ys")$ 之间存在权衡关系，即高 I.E. 值是以牺牲 $sigma_("ys")$ 为代价实现的。因此，由于 $sigma_("ys")$ 低于 150 MPa 的值不能满足汽车车身应用的要求，需要另一种方法同时实现优异的室温成形性和令人满意的强度。

#figimg("12.5", [各种镁合金的屈服强度 $sigma_"ys"$ 与 I.E. 值之间的关系。图中还包含 6XXX 系铝合金的数据], "/figures/fig_12_5.png", width: 63%)

为克服屈服强度与拉伸成形性之间的权衡关系，采用可析出硬化合金被视为一种有前景的途径。如图 12.6 所示，对热轧板材进行固溶处理，以形成过饱和固溶体与再结晶组织。若再结晶组织呈现较弱的（0001）织构，则固溶处理后的板材可能获得良好的室温成形性。固溶处理样品较低的强度可通过后续人工时效显著提高。这是开发可成形高强度镁合金板材的一种新设计理念。

#figimg("12.6", [可热处理合金的加工路线示意图], "/figures/fig_12_6.png", width: 95%)

== 12.3 工业可行可析出硬化合金的开发

由于大多数二元镁合金都基于具有析出强化潜力的合金系，因此选择具有析出强化的合金相对简单。然而，文献中报道的大多数可析出强化合金由于析出动力学缓慢和时效硬化性差，在工业上并不可行。图 12.7（a）显示了各种二元镁合金的维氏硬度（VHN）随时效时间的变化。为便于比较，图中还给出了 Al–Cu–Sn 合金的时效硬化曲线（Ringer 等，1995；Nie 等，2005；Sasaki 等，2006；Mendis 等，2007；Oh-ishi 等，2009）。与 Al–Cu–Sn 合金相比，二元镁合金的时效硬化动力学非常缓慢，人工时效带来的硬度增量相对较小。大多数镁合金需要数十小时才能通过人工时效达到峰值硬度。因此，要使析出强化可用于可热处理变形合金，必须大幅加速析出强化的动力学。

#figimg("12.7", [(a) 各种二元镁合金和 Al–Cu 合金的维氏硬度随时效时间的变化。(b) 各种镁合金在峰值时效状态下获得的明场 TEM 图像。转载自 Ringer 等 (1995)、Nie 等 (2005)、Sasaki 等 (2006)、Mendis 等 (2007)、Oh-ishi 等 (2009)，版权所有 2012，经 Elsevier 许可。], "/figures/fig_12_7.png", width: 90%)

在大多数二元镁合金中，析出相在镁基体的 (0002) 面（基面）上形成。由于基面滑移是镁合金中的主要变形机制，因此预期在基体棱柱面上形成的细小片状析出相的弥散分布对析出强化最为有效（Nie，2003）。然而，“棱柱面片状”析出相仅限于镁–稀土元素（Mg–RE）体系（Nie，2012）。由于在峰值时效二元合金中观察到的析出相粗大且非均匀弥散分布（图 12.7（b）），因此实现高峰值硬度的实用方法将是通过微合金化、双级时效或拉伸时效来细化析出相。近期关于可析出强化镁合金的研究表明，微合金化能够显著提高析出强化响应，在 Mg–Sn 和 Mg–Zn 基合金中获得了约 100 VHN 的极高峰值硬度（图 12.8）（Mendis 等，2007；Elsayed 等，2013；Sasaki 等，2015）。然而，由于这些合金含有高含量的合金元素，可能无法预期其具有优异的可挤压性或室温成形性。在寻找可析出强化的无稀土合金的过程中，Oh-ishi 等报道，微量添加 Zn 和 Al 可以显著增强稀 Mg–Ca 合金的时效硬化响应，因为强化相从以非共格界面异质析出的平衡 Mg2Ca 相转变为完全共格的 Guinier Preston（G.P.）区（Oh-ishi 等，2009）。Mg–Ca 体系中 G.P. 区的形成最早由 Oh 等报道（Oh 等，2005）。他们报道，在 Mg–0.5Ca（质量分数，wt.%）合金中微量添加 Zn 会形成富集 Ca 和 Zn 的单层 G.P. 区。随后，Oh-ishi 等系统研究了 Zn 含量对 Mg–Ca–Zn 合金时效硬化响应的影响（Oh-ishi 等，2009），报道称添加 1.6 wt.% 的 Zn 可获得最高的时效硬化响应，而过量添加 Zn 则会导致析出相发生变化。Oh-ishi 等还利用原子分辨高角环形暗场扫描透射电子显微镜（HAADF-STEM）观察确定了单层 G.P. 区的结构，如图 12.9（a）所示。在 G.P. 区中，Ca 或 Zn 以每隔两个 Mg 原子的间隔占据最近邻的 Mg 位点，从而形成如图 12.9（b）所示的有序结构。

#figimg("12.8", [不同镁合金维氏硬度随时效时间的变化。数据点取自 Mendis 等（2007）、Oh-ishi 等（2009）、Elsayed 等（2013）], "/figures/fig_12_8.png", width: 58%)

#figimg("12.9", [(a) 峰值时效 Mg–0.5Ca–1.6Zn 合金的 HAADF-STEM 图像；(b) Mg 单基面上形成的有序 G.P. 区示意图。转载自 Oh-ishi 等 (2009)，版权所有 2012，经 Elsevier 许可。], "/figures/fig_12_9.png", width: 95%)

图 12.10 展示了 Mg、Ca 和 Zn 之间原子半径与混合焓的关系。这些元素具有负的混合焓，且 Ca 的原子半径大于 Mg，而 Zn 的原子半径小于 Mg。这导致了如图 12.9 所示的基面单原子层内原子的内部有序。除 Zn 外，Al 与原子半径较小的 Ca 之间也具有很大的负混合焓。因此，Al 也被期望能够诱导有序 G.P. 区的析出。

#figimg("12.10", [Mg–Ca–Zn 和 Mg–Ca–Al 合金中合金元素与镁之间原子半径与混合焓的关系], "/figures/fig_12_10.png", width: 89%)

Jayaraj 等人证实，在 Mg–Ca 体系中加入微量 Al 同样能形成 G.P. 区。如图 12.11 所示的维氏硬度随时效时间的变化，在 Mg–0.5Ca 合金中微量合金化 Al 可导致峰值硬度的显著提高，同时伴随时效动力学的加速（Jayaraj 等，2010）。Mg–0.5Ca 合金仅表现出较小的硬度增量，而 Mg–0.5Ca–0.3Al 合金在 200 °C 时效仅 2 h 即达到 72 VHN 的较高峰值硬度。如峰时效 Mg–0.5Ca–0.3Al 合金的明场（BF）透射电子显微镜（TEM）像所示（图 12.11 (b)），从衍射衬度和选区衍射（SAD）花样中的条纹特征可以清楚地看出有序 G.P. 区的析出。峰时效 Mg–0.5Ca–0.3Al 合金的三维原子地图表明，Al 和 Ca 在 G.P. 区中富集（图 12.11 (c)）。

#figimg("12.11", [(a) Mg–0.5Ca–$"x"$Al（$"x"$ = 0.1、0.3、0.5 和 1.0）合金在 200 °C 人工时效过程中维氏硬度随时间的变化；(b) Mg–0.5Ca–0.3Al 合金；(c) 取自 Mg–0.5Ca–0.3Al 合金的 Al 和 Ca 三维原子分布图。转载自 Jayaraj 等（2010），版权所有 2012，经 Elsevier 许可。], "/figures/fig_12_11.png", width: 95%)

== 12.4 可热处理变形合金实例

=== 12.4.1 挤压合金

在稀 Mg–Ca–Al 和 Mg–Ca–Zn 合金时效硬化响应的基础性工作之后，Nakata 等证明，Mg–Ca–Al–Mn 基合金能够以与 6XXX 铝合金所用速度相当的高速度进行挤压（Nakata 等，2015）。如 Mg–0.3Al–0.15Ca–0.2Mn（AXM0301502）和 AZ31 合金以 60 m/min 挤压的实物照片所示（图 12.12），AXM0301502 挤压合金即使在 60 m/min 的模出口速度下也呈现出无裂纹表面，而 AZ31 挤压合金表面则出现许多垂直于挤压方向的裂纹。

#figimg("12.12", [在 60 m/min 速度下挤压的 Mg–0.3Al–0.15Ca–0.2Mn（AXM0301502）与 AZ31 合金的表面形貌。转载自 Nakata 等（2015），版权所有 2012，经 Elsevier 许可。], "/figures/fig_12_12.png", width: 63%)

挤压后立即进行仅 3 h 的人工时效，可使屈服强度从 170 MPa 提高到 207 MPa；由于 G.P. 区的析出，该强度高于 AZ31 合金（图 12.13（a））。通过将成分优化为 Mg–1.3Al–0.33Ca–0.46Mn（质量分数）（AXM10304）并进行后续 T6 处理（包括固溶处理和人工时效），屈服强度进一步提高到 290 MPa（图 12.13（b））。尽管 290 MPa 的屈服强度高于 6N01 铝合金，但如此高的强度是以牺牲挤压性为代价实现的。AXM10304 合金可在 24 m/min 的速度下挤压，低于 AXM0301502 合金 60 m/min 的挤压速度。然而，Nakata 等证明，通过优化挤压前的均匀化工艺，可以同时实现优异的挤压性和高屈服强度；Mg–1.6Al–0.2Ca–0.9Mn 合金可在 60 m/min 的速度下挤压，并表现出 284 MPa 的高屈服强度（Nakata 等，2017b）。

#figimg("12.13", [AZ31（a）以及挤压态和 T5 处理态 AXM0301502 合金的名义应力–应变曲线。注意，T5 处理是指在挤压后立即进行人工时效至峰值硬度。T6 处理态 6N01 铝合金（b）以及固溶处理态和 T6 处理态 Mg–1.3Al–0.33Ca–0.46Mn（AXM10304）合金的名义应力–应变曲线。转载自 Nakata 等（2015，2017a），版权 2012，经 Elsevier 许可。], "/figures/fig_12_13.png", width: 95%)

除良好的可挤压性和高强度外，稀 Mg–Ca–Al 合金还表现出一个有趣的特征。如图 12.13（b）所示，与析出强化的 Mg–Al、Mg–Zn 和 Mg–Sn 合金不同，稀 Mg–Ca–Al 合金经 T6 处理后并未出现明显的延性损失；峰值时效的 AXM10304 合金表现出 20% 的大延伸率，与固溶处理样品的延伸率相当。

== 12.4.2 板材合金

Mg–Ca–Al–Mn 合金的大拉伸伸长率表明，Mg–Al–Ca 基稀合金也可能表现出优异的室温成形性和令人满意的强度（Bian 等，2017）。然而，固溶处理的 Mg–1.2Al–0.5Ca–0.4Mn（AXM100）合金板材的 I.E. 值仅为 5.9 mm，与 6XXX 系铝合金相比更低，见图 12.14（a）。通过电子背散射衍射（EBSD）获得的极图（IPF）和（0002）极图（图 12.14（a））表明，成形性不足是由于强基面织构的发展，如 12.2.2 节所讨论（Bian 等，2016）。Bian 等报道，Mg–0.5Ca–0.1Zr（at.%）合金较差的室温成形性可通过添加 Zn 得到显著改善（Bian 等，2016）。Mg–1.2Al–0.8Zn–0.4Mn–0.5Ca（AZMX1000）合金在固溶处理状态下表现出 7.7 的高 I.E. 值，因为 Zn 的添加导致了“四极”织构的发展，其中（0002）极向 RD 和 TD 倾斜（图 12.14（b））。

#figimg("12.14", [埃里克森杯突试验后样品的快照、反极图以及固溶处理 (a) Mg–1.2Al–0.5Ca–0.4Mn (AXM100) 和 (b) Mg–1.2Al–0.8Zn–0.4Mn–0.5Ca (AZMX1000) 合金的 (0002) 极图。转载自 Bian 等 (2017)，版权所有 2012，经 Elsevier 许可。], "/figures/fig_12_14.png", width: 95%)

T6 处理可进一步提高 AZMX1000 合金板材的强度（Bian 等，2017）。AZMX1000 合金仅在 200 °C 下人工时效 1 h 即达到峰值硬度，其屈服强度从 177 MPa 提高到 204 MPa（图 12.15 (a)）。

#figimg("12.15", [(a) T4 和 T6 处理态 Mg–1.2Al–0.8Zn–0.4Mn–0.5Ca（AZMX1000）合金的名义应力–应变曲线，以及 (b) Mg–1.3Al–0.8Zn–0.7Mn–0.5Ca（质量分数，%）(AZMX1110) 和 (c) AZ31 合金在引入 2% 应变并于 170 °C 人工时效 20 min 前后的名义应力–应变曲线。转载自 Bian 等（2017，2018a），版权所有 2012，经 Elsevier 许可], "/figures/fig_12_15.png", width: 95%)

在实际的汽车制造过程中，由钢和铝合金制成的车身面板会经过短时间的低温热处理，例如在 170 °C 下保温 20 min 以固化漆面。板材在烤漆过程中强度提高的现象被称为“烘烤硬化”。烘烤硬化过程对应于应变时效，而烘烤硬化性的描述通常基于单轴拉伸试验。首先，对试样施加 2% 的应变，随后在 170 °C 下人工时效 20 min。需要注意的是，2% 的应变是冲压过程中车身材料所经历的典型应变量，而在 170 °C 下人工时效 20 min 则模拟了工业烤漆过程。经过预应变和人工时效的板材试样再次进行拉伸试验。烘烤硬化性定义为预应变过程中的最大应力与烘烤后的屈服应力之差。

镁合金中的烘烤硬化效应首次在 Mg–Ca–Al–Zn 稀合金中得到证实（Bian 等，2018a）。AZMX1110 合金经烘烤硬化处理后强度提高约 40 MPa，而商用 AZ31 合金则表现出软化而非强化，见图 12.15(b) 和 (c)（Bian 等，2018a）。因此，AZMX1110 合金的屈服强度经烘烤硬化过程从 177 MPa 提高至 238 MPa，显著高于 AZ31 合金的 186 MPa（图 12.15(c)）。

图 12.16 展示了各种镁基板材合金的屈服强度与 I.E. 值之间的关系。与现有合金相比，AZMX1110 合金表现出更高的室温成形性和屈服强度。因此，可烘烤硬化的 AZMX1110 板材合金成功克服了长期阻碍镁板材合金应用的成形性与强度之间的通常折中关系（Bian 等，2018a）。

#figimg("12.16", [各种镁基合金的屈服强度和Index Erichsen值。转载自 Bian 等（2018a）的参考文献，版权 2012，经 Elsevier 许可。], "/figures/fig_12_16.png", width: 63%)

== 12.4.3 室温成形性的改善

对拉伸成形过程中微观组织演变的详细分析，为通过微观组织设计进一步提高室温成形性指明了方向（Bian 等，2017，2018a）。图 12.17（a）和（b）给出了 AZMX1000 合金在埃里克森杯突试验中拉伸成形至穹顶高度 3 mm 和 7.7 mm 时的 IPF 图与 (0002) 极图。与未拉伸样品相比（图 12.14（b）和图 12.17），(0002) 极图显示这些 (0002) 极点的角度分布逐渐向 ND 方向收窄，表明拉伸成形过程中主要开动的是基面滑移。EBSD 辅助的滑移迹线分析还揭示，非基面滑移的激活是实现优异室温成形性的关键（Bian 等，2018b）。需要注意的是，EBSD 辅助滑移迹线分析首先利用 EBSD 取向数据预测主要滑移模式（如基面 $chevron.l "a" chevron.r$、棱柱面 $chevron.l "a" chevron.r$ 和锥面 II $chevron.l "c" + "a" chevron.r$）所产生的迹线。随后，将预测迹线与从 SEM 显微照片中检测到的迹线进行比较。从 SEM 显微照片中观察到的迹线（图 12.18（a））与基面 $chevron.l "a" chevron.r$ 滑移的预测迹线吻合良好，表明这些迹线是由基面 $chevron.l "a" chevron.r$ 滑移产生的。图 12.18（b）所示的分析结果表明，基面 $chevron.l "a" chevron.r$ 滑移是这些样品在拉伸成形过程中的主导变形模式，但图 12.18 也显示棱柱面 $chevron.l "a" chevron.r$ 滑移在拉伸成形过程中也活跃开动。

#figimg("12.17", [(a) 3 mm 和 (b) 7.7 mm 埃里克森杯突试验变形后，样品上下表面获得的反极图与 (0002) 极图。转载自 Bian 等（2017），版权所有 2012，经 Elsevier 许可。], "/figures/fig_12_17.png", width: 90%)

#figimg("12.18", [(a) 扫描电子显微镜（SEM）图像及对应的电子背散射衍射（EBSD）反极图（IPF）图，同时给出基面 $<"a">$、柱面 $<"a">$ 和锥面 II $<"c"+"a">$ 滑移迹线的预测，展示了用于拉伸变形晶粒滑移迹线分析的方法。(b) SEM 显微照片，显示在 Mg–1.2Al–0.3Ca–0.4Mn–0.3Zn 合金上 3 mm 拉伸成形表面由基面 $<"a">$、柱面 $<"a">$ 和锥面 II $<"c"+"a">$ 滑移产生的迹线。转载自 Bian 等（2018b），版权所有 2012，经 Elsevier 许可。], "/figures/fig_12_18.png", width: 95%)

由于 Koike 等（Koike 等，2003；Koike 和 Ohyama，2005）在拉伸试验中也报道了细晶 AZ31 和 AZ61 合金中柱面 $<"a">$ 滑移的活跃开动，因此柱面 $<"a">$ 滑移的开动将是具有相对细晶组织的镁合金的一个显著特征。Zheng 等还报道了在经高压扭转（HPT）处理的超细晶 Mg–6.2%Zn–0.5%Zr–0.2%Ca（质量分数）合金中，$<"c"+"a">$ 位错的开动增强了加工硬化并获得了大延伸率（Zheng 等，2019）。近期研究还报道，当平均晶粒尺寸降至微米尺度时，纯镁和镁合金即使在室温下也能通过晶界滑移和动态再结晶表现出超成形性（Somekawa 等，2017，2018；Zeng 等，2017）。因此，细晶组织的形成将是进一步提高室温成形性的关键。

== 12.4.4 G.P. 区强化

通过 TEM 与三维原子探针（3DAP）的关联分析，研究了 AZMX1110 合金板材烘烤硬化性的成因。如图 12.19（a）和（b）所示，在施加 2% 应变后于 170 °C 人工时效 20 min 的 AZMX1110 合金中，BF-TEM 图像和选区衍射花样中仅能观察到均匀的成像衬度。尽管从 TEM 分析结果难以理解烘烤硬化的原因，但对烘烤硬化

#figimg("12.19", [(a) 明场透射电子显微镜图像及沿晶带轴获取的选区衍射花样], "/figures/fig_12_19.png", width: 95%)

$[11overline(2)0]$、$[01overline(1)0]$ 和 $[0001]$。（b）施加 2% 应变并于 170 °C 人工时效 20 min 后，从 Mg–1.3Al–0.8Zn–0.7Mn–0.5Ca（质量分数，%）合金（AZMX1110）拍摄的 HAADF-STEM 图像。转载自 Bian 等（2018a），版权所有 2012，经 Elsevier 许可

样品进行 TEM-3DAP 关联分析，揭示了能够解释上述原因的组织特征。图 12.20（a）~（c）分别显示了 3DAP 试样的双束 BF-TEM 图像、Al、Zn、Mn 和 Ca 的三维原子分布图，以及 3DAP 分布图

#figimg("12.20", [(a) 三维原子探针分析前针状样品的明场像；(b) Mg、Ca、Zn、Al 和 Mn 的三维原子分布图；(c) Mg–1.3Al–0.8Zn–0.7Mn–0.5Ca（质量分数，%）(AZMX1110) 合金经 2% 应变诱导并在 170 °C 人工时效 20 min 后获得的明场 TEM 像与三维原子分布图的叠加图。(d) 为对 (b) 中红色箭头所指位错进行分析得到的位错线处局部溶质浓度的 proxigram 图；(e) 为所选区域内 Mg、溶质原子以及检测到的 Al、Zn 和 Ca 团簇的三维原子探针元素分布图。转载自 Bian et al. (2018a)，Copyright 2012，经 Elsevier 许可], "/figures/fig_12_20.png", width: 95%)

对烘烤硬化样品的分析揭示了能够解释上述原因的微观结构特征。图 12.20（a）～（c）分别显示了 3DAP 样品的双束 BF-TEM 图像、Al、Zn、Mn 和 Ca 的三维原子图，以及叠加在烘烤硬化样品相应 TEM 图像上的 3DAP 图。在 BF-TEM 图像中可以清楚地看到四条位错（标记为 a、b、c 和 d）（图 12.20（a））。在烘烤硬化样品中，这些位错被证实发生了 Ca 的偏聚（图 12.20（b））。图 12.20（c）中叠加在相应 TEM 图像上的 3DAP 图清楚地显示了这一特征。由红色箭头所指位错分析得到的 proxigram 表明，位错芯中 Al、Zn 和 Ca 的浓度显著高于基体中的浓度（图 12.20（d）），这意味着 Ca、Al 和 Zn 沿位错芯发生了偏聚。进一步观察图 12.20（e）中的三维原子图还发现，基体内存在富集 Ca、Al 和 Zn 的溶质团簇。因此，偏聚到位错芯中的 Al、Zn 和 Ca 原子，连同这些原子的共团簇化，被认为共同对烘烤硬化效应作出了贡献。

== 12.5 总结与未来展望

本章介绍了一种可热处理合金，作为一种新型变形镁合金，它将拓宽合金在交通运输领域的应用。随着具有显著时效硬化效果的析出硬化型镁合金的发展，微量合金化 Zn 和/或 Al 的 Mg–Ca 合金被发现有望成为工业上可行的析出硬化型合金。Mg–Al–Ca–Mn 稀合金可在 60 m/min 的速度下挤压，与 6XXX 系中强度铝合金的挤压速度相当，且经 T6 处理的样品由于 G.P. 区的弥散分布而表现出更高的屈服强度（280 MPa）。从 Mg–Ca–Al–Zn 合金中还开发出了一种具有优异室温成形性的烘烤硬化型合金。这是首次在镁合金中观察到烘烤硬化性。可烘烤硬化的 Mg–Al–Ca–Zn–Mn 合金的 I.E. 值所表示的拉伸成形性为 7.8 mm，与 6XXX 系铝合金相当。烘烤硬化导致溶质元素在位错芯处偏聚并形成溶质团簇，这些效应使强度提高到 240 MPa。尽管时效硬化现象尚未用于传统变形镁合金，但该优化合金表现出与许多可热处理铝合金中观察到的相当的时效硬化响应。可热处理镁合金的进一步发展可能使变形镁合金获得更广泛的应用。

致谢 本工作得到文部科学省（MEXT）结构材料元素战略计划（ESISM）（资助号 JPMXP[PHONE]）、日本学术振兴会（JSPS）科研费（KAKENHI）[资助号 JP18H01756] 以及先进低碳技术研究开发计划（ALCA）[资助号 12102886] 的支持。

== 参考文献

#refitem([1], [Atwell DL, Barnett MR (2007) Extrusion limits of magnesium alloys. Metall Mater Trans A 38:3032–3041. https://doi.org/10.1007/s11661-007-9323-2])

#refitem([2], [Bhattacharjee T, Suh B-C, Sasaki TT et al (2014) High strength and formable Mg–6.2Zn–0.5Zr– 0.2Ca alloy sheet processed by twin roll casting. Mater Sci Eng A 609:154–160. https://doi.org/ 10.1016/j.msea.2014.04.058])

#refitem([3], [Bian MZ, Zeng ZR, Xu SW et al (2016) Improving formability of Mg-Ca-Zr sheet alloy by microalloying of Zn. Adv Eng Mater 18:1763–1769. https://doi.org/10.1002/adem.201600293])

#refitem([4], [Bian MZ, Sasaki TT, Suh BC et al (2017) A heat-treatable Mg-Al-Ca-Mn-Zn sheet alloy with good room temperature formability. Scr Mater 138:151–155. https://doi.org/10.1016/j.scriptamat. 2017.05.034])

#refitem([5], [Bian MZ, Sasaki TT, Nakata T et al (2018a) Bake-hardenable Mg–Al–Zn–Mn–Ca sheet alloy processed by twin-roll casting. Acta Mater 158:278–288. https://doi.org/10.1016/j.actamat.2018. 07.057])

#refitem([6], [Bian MZ, Sasaki TT, Nakata T et al (2018b) Effects of rolling conditions on the microstructure and mechanical properties in a Mg–Al–Ca–Mn–Zn alloy sheet. Mater Sci Eng A 730:147–154. https://doi.org/10.1016/J.MSEA.2018.05.065])

#refitem([7], [Chino Y, Mabuchi M (2009) Enhanced stretch formability of Mg-Al-Zn alloy sheets rolled at high temperature (723 K). Scr Mater 60:447–450. https://doi.org/10.1016/j.scriptamat.2008.11.029])

#refitem([8], [Chino Y, Sassa K, Mabuchi M (2008) Tensile Properties and Stretch Formability of Mg-1.5 mass%0.2 mass%Ce Sheet Rolled at 723 K. Mater Trans 49:1710–1712. https://doi.org/10.2320/matert rans.MEP2008136])

#refitem([9], [Chino Y, Sassa K, Mabuchi M (2009) Texture and stretch formability of a rolled Mg-Zn alloy containing dilute content of Y. Mater Sci Eng A 513–514:394–400. https://doi.org/10.1016/j. msea.2009.01.074])

#refitem([10], [Chino Y, Huang X, Suzuki K et al (2010a) Inﬂuence of Zn concentration on stretch formability at room temperature of Mg–Zn–Ce alloy. Mater Sci Eng A 528:566–572. https://doi.org/10.1016/j. msea.2010.09.081])

#refitem([11], [Chino Y, Huang X, Suzuki K, Mabuchi M (2010b) Enhancement of stretch formability at room temperature by addition of Ca in Mg-Zn alloy. Mater Trans 51:818–821. https://doi.org/10.2320/ matertrans.M2009385])

#refitem([12], [Chino Y, Ueda T, Otomatsu Y et al (2011) Effects of Ca on tensile properties and stretch formability at room temperature in Mg-Zn and Mg-Al alloys. Mater Trans 52:1477–1482. https://doi.org/10. 2320/matertrans.M2011048])

#refitem([13], [Elsayed FR, Sasaki TT, Mendis CL et al (2013) Signiﬁcant enhancement of the age-hardening response in Mg–10Sn–3Al–1Zn alloy by Na microalloying. Scr Mater 68:797–800. https://doi. org/10.1016/j.scriptamat.2013.01.032])

#refitem([14], [Huang X, Suzuki K, Saito N (2009) Textures and stretch formability of Mg-6Al-1Zn magnesium alloy sheets rolled at high temperatures up to 793 K. Scr Mater 60:651–654. https://doi.org/10. 1016/j.scriptamat.2008.12.035])

#refitem([15], [Huang X, Suzuki K, Chino Y, Mabuchi M (2011) Improvement of stretch formability of Mg-3Al1Zn alloy sheet by high temperature rolling at ﬁnishing pass. J Alloy Compd 509:7579–7584. https://doi.org/10.1016/j.jallcom.2011.04.132])

#refitem([16], [Huang X, Suzuki K, Chino Y (2012) Static recrystallization and mechanical properties of Mg–4Y– 3RE magnesium alloy sheet processed by differential speed rolling at 823K. Mater Sci Eng A 538:281–287. https://doi.org/10.1016/j.msea.2012.01.044])

#refitem([17], [Huang X, Suzuki K, Chino Y, Mabuchi M (2015a) Texture and stretch formability of AZ61 and AM60 magnesium alloy sheets processed by high temperature rolling. J Alloy Compd 632:94– 102. https://doi.org/10.1016/j.jallcom.2015.01.148])

#refitem([18], [Huang X, Suzuki K, Chino Y, Mabuchi M (2015b) Inﬂuence of aluminum content on the texture and sheet formability of AM series magnesium alloys. Mater Sci Eng A 633:144–153. https:// doi.org/10.1016/j.msea.2015.03.018])

#refitem([19], [Jayaraj J, Mendis CL, Ohkubo T, Hono K (2010) Enhanced precipitation hardening of Mg–Ca alloy by Al addition. Scr Mater 63:831–834. https://doi.org/10.1016/j.scriptamat.2010.06.028])

#refitem([20], [Davis JR (ed) (1993) Aluminum and Aluminum Alloys. ASM International, Materials Park, OH])

#refitem([21], [Kamado S, Ohara H, Kojima Y (eds) (2005) Advanced manufacturing technologies of magnesium alloy. CMC Publishing CO., LTD., Tokyo])

#refitem([22], [Koike J, Ohyama R (2005) Geometrical criterion for the activation of prismatic slip in AZ61 Mg alloy sheets deformed at room temperature. Acta Mater 53:1963–1972. https://doi.org/10.1016/ j.actamat.2005.01.008])

#refitem([23], [Koike J, Kobayashi T, Mukai T et al (2003) The activity of non-basal slip systems and dynamic recovery at room temperature in ﬁne-grained AZ31B magnesium alloys. Acta Mater 51:2055– 2065. https://doi.org/10.1016/S1359-6454(03)00005-3])

#refitem([24], [Abedesian M, Baker H (eds) (1999) Magnesium and magnesium alloys. ASM International, Materials Park, OH])

#refitem([25], [Mackenzie L, Pekguleryuz M (2008) The recrystallization and texture of magnesium–zinc–cerium alloys. Scr Mater 59:665–668. https://doi.org/10.1016/j.scriptamat.2008.05.021])

#refitem([26], [Mendis CL, Oh-ishi K, Hono K (2007) Enhanced age hardening in a Mg–2.4 at.% Zn alloy by trace additions of Ag and Ca. Scr Mater 57:485–488. https://doi.org/10.1016/j.scriptamat.2007.05.031])

#refitem([27], [Murai T (2004) Extrusion of magnesium alloys. J Japan Inst Light Met 54:472–477])

#refitem([28], [Nakata T, Mezaki T, Ajima R et al (2015) High-speed extrusion of heat-treatable Mg–Al–Ca–Mn dilute alloy. Scr Mater 101:28–31. https://doi.org/10.1016/j.scriptamat.2015.01.010])

#refitem([29], [Nakata T, Xu C, Ajima R et al (2017a) Strong and ductile age-hardening Mg-Al-Ca-Mn alloy that can be extruded as fast as aluminum alloys. Acta Mater 130:261–270. https://doi.org/10.1016/j. actamat.2017.03.046])

#refitem([30], [Nakata T, Xu C, Sasaki TT et al (2017b) Development of high-strength high-speed-extrudable Mg–Al–Ca–MnAlloy.MagnesTechnol2017:17–21. https://doi.org/10.1007/978-3-319-52392-7])

#refitem([31], [NieJ-F(2003)Effectsofprecipitateshapeandorientationondispersionstrengtheninginmagnesium alloys. Scr Mater 48:1009–1015. https://doi.org/10.1016/S1359-6462(02)00497-9])

#refitem([32], [Nie J-F (2012) Precipitation and hardening in magnesium alloys. Metall Mater Trans A 43:3891– 3939. https://doi.org/10.1007/s11661-012-1217-2])

#refitem([33], [Nie J-F, Gao X, Zhu SM (2005) Enhanced age hardening response and creep resistance of Mg-Gd alloys containing Zn. Scr Mater 53:1049–1053. https://doi.org/10.1016/j.scriptamat.2005.07.004])

#refitem([34], [Oh J, Ohkubo T, Mukai T, Hono K (2005) TEM and 3DAP characterization of an age-hardened Mg–Ca–Zn alloy. Scr Mater 53:675–679. https://doi.org/10.1016/j.scriptamat.2005.05.030])

#refitem([35], [Oh-ishi K, Watanabe R, Mendis CL, Hono K (2009) Age-hardening response of Mg–0.3 at.% Ca alloys with different Zn contents. Mater Sci Eng A 526:177–184. https://doi.org/10.1016/j.msea. 2009.07.027])

#refitem([36], [Park SJ, Jung HC, Shin KS (2017) Deformation behaviors of twin roll cast Mg-Zn-X-Ca alloys for enhanced room-temperature formability. Mater Sci Eng A 679:329–339. https://doi.org/10.1016/ j.msea.2016.10.046])

#refitem([37], [Ringer SP, Hono K, Sakurai T (1995) The effect of trace additions of Sn on precipitation in Al-Cu alloys: An atom probe ﬁeld ion microscopy study. Metall Mater Trans A 26:2207–2217. https:// doi.org/10.1007/BF02671236])

#refitem([38], [Sasaki TT, Oh-ishi K, Ohkubo T, Hono K (2006) Enhanced age hardening response by the addition of Zn in Mg–Sn alloys. Scr Mater 55:251–254. https://doi.org/10.1016/j.scriptamat.2006.04.005])

#refitem([39], [Sasaki TT, Elsayed FR, Nakata T et al (2015) Strong and ductile heat-treatable Mg–Sn–Zn–Al wrought alloys. Acta Mater 99:176–186. https://doi.org/10.1016/j.actamat.2015.06.060])

#refitem([40], [Somekawa H, Kinoshita A, Kato A (2017) Great room temperature stretch formability of ﬁnegrainedMg-Mnalloy.MaterSciEngA697:217–223.https://doi.org/10.1016/j.msea.2017.05.012])

#refitem([41], [Somekawa H, Singh A, Sahara R, Inoue T (2018) Excellent room temperature deformability in high strain rate regimes of magnesium alloy. Sci Rep 8:1–9. https://doi.org/10.1038/s41598-017-191 24-w])

#refitem([42], [Suzuki K, Chino Y, Huang X et al (2015) Enhanced room-temperature stretch formability of Mg 0.2 mass % Ce alloy sheets processed by combination of high-temperature pre-annealing and warm rolling. Mater Trans 56:1096–1101. https://doi.org/10.2320/matertrans.L-M2015811])

#refitem([43], [Trang TTT, Zhang JH, Kim JH et al (2018) Designing a magnesium alloy with high strength and high formability. Nat Commun 9:2522. https://doi.org/10.1038/s41467-018-04981-4])

#refitem([44], [Wu D, Chen RS, Han EH (2011) Excellent room-temperature ductility and formability of rolled Mg-Gd-Zn alloy sheets. J Alloy Compd 509:2856–2863. https://doi.org/10.1016/j.jallcom.2010. 11.141])

#refitem([45], [Yi S, Park JH, Letzig D et al (2016) Microstructure and mechanical properties of Ca containing AZX310 alloy sheets produced via win toll casting technology. Magnes Technol 2016:389–393])

#refitem([46], [Zeng Z, Nie JF, Xu SW et al (2017) Super-formable pure magnesium at room temperature. Nat Commun 8:1–5. https://doi.org/10.1038/s41467-017-01330-9])

#refitem([47], [Zheng R, Bhattacharjee T, Gao S et al (2019) Change of deformation mechanisms leading to high strength and large ductility in Mg-Zn-Zr-Ca alloy with fully recrystallized ultraﬁne grained microstructures. Sci Rep 9:11702. https://doi.org/10.1038/s41598-019-48271-5])
