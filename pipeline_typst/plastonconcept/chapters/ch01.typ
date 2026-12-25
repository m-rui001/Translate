#import "../template.typ": *
#import "../cetz_figs.typ": *

#pagebreak(weak: true)

#heading(level: 1, numbering: none)[第 1 章　提出塑变子概念及兼顾先进结构材料高强度与大延展性的策略——基于块体纳米结构金属的独特力学性能]

#align(center)[#text(size: 9.8pt, fill: luma(70))[Nobuhiro Tsuji, Shigenobu Ogata, Haruyuki Inui, Isao Tanaka, Kyosuke Kishida]]

#v(0.45cm)

== 1.1 引言

如今，结构材料需要越来越高的强度，以减轻汽车等运输机械的重量从而提高燃料效率，实现超高层塔楼等巨型建筑，并保障人类和社会免受碰撞、地震等事故和灾害的侵害。然而，如图 1.1 所示，材料的延性和/或韧性通常随强度的提高而降低。由于图 1.1 所示的形状，这种显示强度与延性/韧性之间权衡关系的曲线常被称为“香蕉曲线”（Demeri，2013）。在三大工业材料中，陶瓷强度很高但通常很脆，几乎不表现出塑性。聚合物在许多情况下既轻又具有延性，但其强度有限。只有金属能够同时实现高强度和大塑性，这源于其金属键合的本质。然而，即使在金属材料中，延性与韧性也会随强度提高而恶化。为了在未来实现终极结构材料，我们必须克服强度与延性/韧性之间的权衡关系，因为高强度材料也需要通过金属加工工艺制造成设计形状，并且在实际使用中必须避免脆性断裂或早期断裂。近来，许多文章声称发现了兼具高强度与良好延性的新型金属材料（Zhao 等，2006；Lu 等，2009；Copper 等，2011；Liu 等，2013，2018；Wu 等，2014，2015；Wei 等，2014；Kim 等，2015；Li 等，2016；He 等，2017；Lei 等，2018；Tong 等，2018；Yang 等，2018；Sun 等，2019；Zhang 等，2019；Ma 和 Zhu，2017）。然而，大多数论文主要关注的是在具有不同（且大多复杂）微观结构的特定材料中所发现的优异力学性能，而关于这些材料为何能够实现高强度和大延性的讨论仍停留在唯象层面。对于如何在先进结构材料中同时兼顾高强度与高延性，我们仍然缺乏指导原则。

#figcetz("1.1", [各类材料强度—塑性平衡的示意图])[#fig11-banana()]

本文的第一作者在过去几十年中持续研究了块体纳米结构金属（换言之，即超细晶（UFG）金属材料），并发现了它们独特的力学性能，例如在 UFG 金属与合金中普遍观察到的、与其化学成分和晶体结构无关的意外屈服降现象（Tsuji 等，2002；Tian 等，2018a，2020a，b；Saha 等，2013；Yoshida 等，2017，2019；Terada 等，2008；Zheng 等，2017，2019，2020a；Gao 等，2014a；Bai 等，2021）、额外的霍尔–佩奇强化（Gao 等，2014a；Kamikawa 等，2009；Tian 等，2020）、“退火硬化与变形软化”现象（Huang 等，2006）等。与传统粗晶对应材料相比，块体纳米结构金属表现出非常高的强度，但其中大多数仍存在强度–延性权衡的困境（Tsuji 等，2002，2008）。另一方面，近期研究还发现，块体纳米结构金属，尤其是合金，能够同时兼顾高强度与延性（Tsuji 等，2019；Tian 等，2014，2015，2016，2018b；Chen 等，2014；Bai 等，2018；Gao 等，2019；Chong 等，2019；Zhang 等，2020）。在本手稿中，作者阐明了此类块体纳米结构金属能够克服强度–延性权衡的原因，并提出了一种在先进结构材料中同时实现高强度与大延性的策略。我们还提出了“塑变子”（plaston）这一新概念，用于考虑不同变形模式的形核（Tsuji 等，2020，2021），这可能是实现该策略的关键。

== 1.2 强度–延性权衡的原因及典型块体纳米结构金属的力学性能

一般而言，我们社会中使用的金属材料是由许多彼此具有不同晶体学取向的晶粒构成的多晶体。众所周知，多晶金属材料中晶粒尺寸的细化会改善其强度、韧性等力学性能。然而，通过常规制备工艺所能获得的块体金属中的最小平均晶粒尺寸约为 10 µm。自 20 世纪 90 年代以来，超细晶（UFG）金属——其平均晶粒尺寸小于 1 µm——受到了极大关注，因为剧烈塑性变形（SPD）（Altan，2006；Azushima 等，2008）等各种新型工艺使得制备具有此类超细晶结构的块体金属材料成为可能。等通道转角挤压（ECAE）、高压扭转（HPT）、累积叠轧（ARB）等，是能够在块体金属中制备超细晶（UFG）结构的典型剧烈塑性变形（SPD）工艺（Altan，2006；Azushima 等，2008）。图 1.2 给出了多晶材料中晶界体积分数随平均晶粒尺寸的变化关系，其中假定晶界区域的厚度为 1 nm，在该区域内原子的排列偏离了晶粒内部周期性且组织良好的晶体结构（Tsuji，2002，2007）。在平均晶粒尺寸超过 10 µm 的多晶材料中——这对应于人类迄今所使用的传统金属材料——晶界的体积分数小到可以忽略不计。因此可以说，传统金属与合金尽管是多晶材料，却几乎不包含晶界。然而，当晶粒尺寸减小到 1 µm 以下时，晶界所占比例会迅速增大。平均晶粒尺寸分别为 1 µm、0.1 µm（100 nm）和 10 nm 的材料中，晶界的体积分数分别为 0.2%、2% 和 20%。也就是说，UFG 金属是充满晶界的材料。因此，UFG 或纳米晶材料表现出与晶粒尺寸超过 10 µm 的常规粗晶金属显著不同的独特行为和优异性能，也就不足为奇了。我们可以将这种具有宏观尺寸且平均晶粒尺寸为纳米尺度的 UFG 金属材料称为“块体纳米结构金属”。

#figimg("1.2", [多晶材料中晶界体积分数随平均晶粒尺寸的变化。假设晶界区域的厚度为 1 nm，在该区域内原子排列相对于晶粒内部周期性且有序的晶体结构发生局部畸变。], "/figures/fig_1_2.png", width: 63%)

块体纳米结构金属通常表现出非常高的强度。图 1.3 给出了商业纯 Al（JIS 1100-Al）和超低碳无间隙原子（IF）钢的抗拉强度（Tsuji，2007）。图 1.3 中的蓝色柱表示具有常规粗晶平均晶粒尺寸（$"d" approx 20$ µm）的起始材料的抗拉强度，而红色柱表示通过 ARB 工艺制备的 UFG 试样（$"d" approx 0.2$ µm）的抗拉强度。1100-Al 的粗晶试样抗拉强度为 84 MPa，但当晶粒尺寸减小到 0.2 µm 时，其抗拉强度提高到 330 MPa。UFG Al 的强度是粗晶对应试样的四倍，并且令人惊讶地高于常规晶粒尺寸 IF 钢的强度（274 MPa）。也就是说，通过超细晶细化，铝的强度可以提高到与钢相当的水平。纳米结构金属中的这种强化在 IF 钢中也有发现（图 1.3）。粗晶起始 IF 钢试样的典型强度（274 MPa）通过纳米结构化提高到超过 1 GPa。

#figimg("1.3", [商用纯铝（JIS 1100-Al）与具有不同平均晶粒尺寸（$"d"$）的 IF 钢的抗拉强度。原始材料的晶粒尺寸为常规粗晶（$"d" ~ 20$ µm），而采用 ARB 工艺制备的相同材料的纳米结构试样则显示出 $"d" ~ 0.2$ µm。], "/figures/fig_1_3.svg", width: 63%)

块体纳米结构金属虽表现出如此高的强度，但在大多数情况下其拉伸延性受到限制。图 1.4a 给出了纳米结构金属中强度与拉伸延性之间权衡关系的典型示例，该图显示了平均晶粒尺寸（d）在 0.4 至 33 µm 范围内变化的一种超低碳无间隙原子（IF）钢（Takechi，1994）的工程应力–应变曲线（Gao 等，2014b）。IF 钢具有体心立方（BCC）晶体结构的单相 α 基体。具有各种平均晶粒尺寸的试样通过采用 ARB 工艺（Saito 等，1998，1999；Tsuji 等，2003）的 SPD 及随后的退火（Gao 等，2014b）制备而成。图 1.4b 显示了在场发射型扫描电子显微镜（FE-SEM）中通过电子背散射衍射（EBSD）分析获得的试样微观结构。平均晶粒尺寸 $"d" = 0.4$ µm 的试样为 ARB 态试样，其 EBSD 反极图（IPF）显示为沿单方向进行 SPD 加工的金属中典型的拉长层片状 UFG 晶粒（Tsuji 等，2019）。这也是一种由晶粒细分机制形成的变形组织（Tsuji 等，2019），其中晶粒沿主变形方向拉长，并包含高位错密度的变形亚结构。通过提高退火温度和时间，发生回复与晶界迁移，使位错密度降低、晶粒尺寸增大。平均晶粒尺寸为 1.3 µm 或更大的试样显示出无位错的等轴晶粒，相当于再结晶组织。IF 钢的强度，尤其是屈服强度，随晶粒尺寸减小而升高（图 1.4a）。屈服强度与平均晶粒尺寸之间的关系遵循著名的霍尔–佩奇关系（Hall，1951；Petch，1953）。霍尔–佩奇关系可表示为

#figimg("1.4", [a 不同平均晶粒尺寸（$"d"$）从 0.4 µm 到 33 µm 的超低碳 IF 钢的工程应力–应变曲线。试样采用 ARB 工艺制备，随后进行退火处理（Tsuji et al. 2020a）。b EBSD-IPF 图显示试样的典型微观组织。颜色表示平行于轧制方向（RD）的晶体取向（Gao et al. 2014b）。转载自 Scripta Materialia，第 181 卷，Tsuji et al.，Strategy for managing both high strength and large ductility in structural materials–sequential nucleation of different deformation modes based on a concept of plaston，第 36 页，版权所有（2020），经 Elsevier 许可。], "/figures/fig_1_4.png", width: 63%)

#eqn("1.1")[$ sigma_"y" = sigma_0 + "k" "d"^(-1/2) $]

其中 $sigma_"y"$ 为材料的屈服强度，$sigma_0$ 与 $"k"$ 为取决于材料的常数，$"d"$ 为平均晶粒尺寸。与强度不同，当平均晶粒尺寸小于 1 µm 时，IF 钢的拉伸延性，尤其是均匀延伸率，会突然下降至仅几个百分点（图 1.4a）。这是大多数块体纳米结构金属中观察到的典型强度–延性权衡（Tsuji 等，2002，2008；Tsuji，2002，2007）。顺便还应指出，晶粒尺寸小于 2 µm 的试样表现出以明显屈服降现象为特征的不连续屈服，尽管 IF 钢不含间隙碳原子和氮原子，通常表现出连续屈服（Takechi，1994）。事实上，晶粒尺寸大于 5 µm 的 IF 钢试样表现出典型的连续屈服，没有屈服降（图 1.4a）。完全退火或再结晶的超细晶（UFG）金属与合金，无论其化学成分和晶体结构如何，普遍表现出这种屈服降现象（Tsuji 等，2002；Tian 等，2018a，2020a；Saha 等，2013；Yoshida 等，2017，2019；Terada 等，2008；Zheng 等，2017，2019，2020a；Gao 等，2014a；Bai 等，2021）。正如后文将要论述的，块体纳米结构金属中发现的屈服降现象是塑变子被激活（或新变形模式被激活）的标志。

块体纳米结构金属的典型应力–应变曲线的另一个例子如图 1.5 所示，该图给出了具有不同平均晶粒尺寸的高纯（纯度为 99.99 质量%）Al 的工程（名义）应力–应变曲线（Kamikawa 等，2009）。试样通过 ARB 及后续退火工艺制备。经 ARB 加工后的试样具有 $"d" = 0.88$ µm 的超细晶结构，但仍以某种方式保留了变形组织的特征，即拉长的晶粒形貌和晶粒内部的位错（Kamikawa 等，2009）。对于高纯金属而言，该试样表现出相对较高的屈服强度，但均匀延伸率再次非常有限（1–2%）。该试样的总延伸率相当大（>20%），这可能是因为材料纯度高且较软。尽管平均晶粒尺寸为 1.2 µm 或更大的试样已经具有位错密度较低的近等轴晶组织（Kamikawa 等，2009），但晶粒尺寸为 1.2 和 1.9 µm 的试样仍表现出有限的均匀延伸率。需要再次指出的是，平均晶粒尺寸为 1.2、1.9 和 3.2 µm 的试样表现出明显的屈服降，尽管（Kamikawa 等，2009），平均晶粒尺寸为 1.2 µm 和 1.9 µm 的试样仍表现出有限的均匀延伸率。需要再次指出的是，平均晶粒尺寸为 1.2、1.9 和 3.2 µm 的试样均表现出明显的屈服降，而粗晶高纯 Al（d = 23 µm）则表现出面心立方（FCC）金属中常见的连续屈服。甚至在 3.2 µm 晶粒尺寸的试样中观察到了典型的吕德斯变形，这对应于应力–应变曲线上近乎平坦的部分。在吕德斯变形之后，试样表现出轻微的应变硬化，因此尽管强度已大幅下降，3.2 µm 晶粒尺寸试样的拉伸延性（均匀延伸率）仍显著恢复。这些特征与图 1.4 所示具有体心立方（BCC）结构的超细晶 IF 钢的基本特征相同。图 1.4a 和图 1.5 所示应力–应变曲线的轮廓呈香蕉状，与图 1.1 所示的强度–延性权衡曲线相对应。

#figimg("1.5", [不同平均晶粒尺寸（$"d"$）范围在 0.88 至 23 µm 的高纯铝（纯度为 99.99 质量%）的工程应力–应变曲线。试样通过 ARB 工艺随后退火制备（Kamikawa et al. 2009）], "/figures/fig_1_5.svg", width: 63%)

块体纳米结构金属中均匀延伸率与拉伸延性的突然下降，可以简单地用塑性失稳来解释（Tsuji 等，2002；Tsuji，2007；Wang 等，2002；Morris，2008）。在材料的拉伸试验中，标距部分可能发生颈缩。由于颈缩区域的横截面积变得小于未颈缩区域，颈缩区域的拉伸应力变得更高。另一方面，颈缩区域比未颈缩区域变得更硬，因为颈缩区域比未颈缩区域发生了更多的塑性变形和应变硬化。因此，颈缩是否进一步发展，取决于颈缩区域增加的拉伸应力与增加的强度之间的平衡，这被称为塑性失稳条件。下面给出的 Considère 判据是应变速率不敏感材料的一个著名塑性失稳条件（Wagoner 和 Chenot，1997）。

#eqn("1.2")[$ ("dif" sigma)/("dif" epsilon) <= sigma $]

这里，$sigma$ 为真流变应力，$epsilon$ 为真应变，因此 $("dif" sigma)/("dif" epsilon)$ 对应于加工硬化率。塑性失稳条件指示了颈缩的扩展，即拉伸试验中的均匀延伸率。式（1.2）表明，加工硬化率 $("dif" sigma)/("dif" epsilon)$ 对材料的均匀延伸率起着关键作用。金属材料的晶粒细化主要根据式（1.1）所示的霍尔–佩奇关系（Hall，1951；Petch，1953）提高屈服强度和流变应力（$sigma$），但材料的加工硬化能力 $("dif" sigma)/("dif" epsilon)$ 并未增强，因为晶粒细化并不改变晶粒内部的结构。因此，在晶粒尺寸更细的材料中，塑性失稳会在拉伸变形的较早阶段发生。图 1.6 示意性地描绘了这种情况。该图显示了在保持加工硬化率不变的情况下提高屈服强度时塑性失稳点的变化，清楚地表明在晶粒尺寸更细的材料中，塑性失稳在拉伸试验的较早阶段发生。

#figcetz("1.6", [晶粒细化引起塑性失稳点（即均匀延伸率点）变化的示意图。假设晶粒细化使屈服强度提高，而应变硬化率（$"d" sigma / "d" epsilon$）保持不变。])[#fig16-instability()]

针对平均晶粒尺寸（d）各异的 IF 钢，考察了 UFG 材料中的塑性失稳条件，其拉伸性能如图 1.4a 所示。图 1.7 给出了该 IF 钢的真应力–应变曲线，以及晶粒尺寸为 d = 33 µm（蓝色）和 d = 0.4 µm（红色）试样的应变硬化曲线。应力–应变曲线在均匀延伸率之前以实线绘制，该均匀延伸率由相应的工程应力–应变曲线确定；在均匀延伸率之后则以虚线绘制。通常，金属材料的应变硬化率随塑性应变的增加而单调下降，并与真应力–应变曲线相交。该交点对应于塑性失稳。粗晶（d = 33 µm）IF 钢的蓝色曲线典型地表现出这种行为。两条曲线的交点（塑性失稳点）与均匀延伸率点吻合良好，该点处曲线由实线变为虚线。对于 d = 0.4 µm 的超细晶试样，红色加工硬化率曲线迅速下降，并在最大应力附近与流变应力曲线相交，这也表明塑性失稳点与均匀延伸率点重合。结果证实，这些试样的均匀延伸率可由塑性失稳很好地解释。加工硬化率快速下降的原因之一是伴随屈服降出现的局部化变形。然而，0.4 µm 试样的加工硬化率并未再次恢复，而 1.3 µm 试样在屈服降和吕德斯带变形之后加工硬化率再次上升。无论如何，图 1.7 显然证实了细晶材料中的早期塑性失稳，正如 1.6 节中示意性解释的那样。由此可见，对于具有超细晶（UFG）结构的块体纳米结构金属而言，由早期塑性失稳所导致的有限均匀延伸率（即有限的拉伸延性）似乎是不可避免的。

#figimg("1.7", [不同晶粒尺寸的 IF 钢试样的真应力–应变曲线，以及平均晶粒尺寸为 33 和 0.4 µm 的试样的应变硬化率（$"d" sigma / "d" epsilon$）曲线。应力–应变曲线在均匀伸长点之前用实线绘制，该点由工程应力–应变曲线确定；在均匀伸长后的区域则用虚线绘制。代表性的粗晶（$"d" = 33$ µm）和超细晶（$"d" = 0.4$ µm）试样的曲线分别用蓝色和红色表示（Tsuji et al. 2020a）。转载自 Scripta Materialia, vol. 181, Tsuji et al., Strategy for managing both high strength and large ductility in structural materials–sequential nucleation of different deformation modes based on a concept of plaston, p. 36, Copyright (2020)，经 Elsevier 许可。], "/figures/fig_1_7.svg", width: 63%)

== 1.3 兼具高强度与大延性的块体纳米结构金属

尽管许多块体纳米结构金属如前文 1.2 节所示表现出早期塑性失稳，但最近发现某些具有超细晶（UFG）显微组织的合金能够同时兼顾高强度与大拉伸延性（Tsuji 等，2019；Tian 等，2014，2015，2016，2018b；Chen 等，2014；Bai 等，2018，2021；Gao 等，2019；Chong 等，2019；Zhang 等，2020）。其中一个例子见于 Mg–6.2Zn–0.5Zr–0.2Ca（质量分数，%）合金（ZKX600）（Zheng 等，2017，2019）。图 1.8 给出了经高压扭转（HPT）工艺剧烈变形后再退火的 ZKX600 试样的 EBSD IPF 图与晶界（GB）图。获得了平均晶粒尺寸从 0.77 µm 到 23.3 µm 不等的完全再结晶显微组织。图 1.9 给出了平均晶粒尺寸从 0.1 µm 到 23.3 µm 不等的 Mg–Zn–Zr–Ca 试样的工程（名义）应力–应变曲线。0.1 µm 试样仅经过 HPT 处理，其屈服强度很高，但拉伸伸长率有限。这些是经 SPD 处理材料的典型力学性能，图 1.4a 和图 1.5 中也可看到类似现象。图 1.9 中的其他试样均已完全再结晶，即使晶粒尺寸为 0.77 µm 的试样也是如此，如图 1.8 所示（Zheng 等，2017，2019）。该合金的强度随晶粒尺寸减小而持续升高。有趣的是，当平均晶粒尺寸从 23.3 µm 减小到 6.11 µm 时，拉伸伸长率反而增大。当晶粒尺寸进一步减小时，伸长率有所下降，但仍保持在 20% 以上的较大值。也就是说，该 UFG Mg–Zn–Zr–Ca 合金同时实现了高强度和大拉伸延性。晶粒尺寸为 23.3 µm 的试样表现出典型的连续屈服，而随着晶粒细化，屈服行为转变为不连续型。尽管在图 1.9 中未观察到明显的屈服降，但通过数字图像相关（DIC）技术进行的局部应变分析证实，晶粒尺寸为 0.77 µm 的试样在屈服附近表现出类似于吕德斯带的局部化变形（Zheng 等，2019）。

#figimg("1.8", [经高压扭转（HPT）严重变形后在不同条件下退火的ZKX600镁合金的EBSD IPF图（a、c、e、g）和晶界（GB）图（b、d、f、h）。a、b 在300 °C退火60 s；c、d 在400 °C退火1.8 ks；e、f 在450 °C退火1.8 ks；g、h 在500 °C退火1.8 ks。IPF图中的颜色表示平行于圆盘试样法向（ND）的晶体取向。在GB图中，取向差（$theta$）大于15°的大角度晶界和2° ≦ $theta$ < 15°的小角度晶界分别用蓝色和绿色线条绘制（Zheng et al. 2017, 2019）], "/figures/fig_1_8.png", width: 95%)

#figimg("1.9", [不同平均晶粒尺寸（$"d"$）的 Mg–Zn–Zr–Ca 合金（ZKX600）的工程应力–应变曲线，晶粒尺寸范围为 0.1 至 23.3 µm，样品经 HPT 及后续退火制备（Zheng et al. 2017, 2019）], "/figures/fig_1_9.png", width: 63%)

为比较力学性能，选取了粗晶与超细晶两种晶粒尺寸的试样（分别为 d = 23.3 µm 和 0.77 µm）。晶粒尺寸由 23.3 µm 细化至 0.77 µm，使 ZKX600 镁合金的屈服强度显著提高，分别由 90 MPa 增至 235 MPa（Zheng 等，2017）。如上所述，粗晶试样表现出常规粗晶镁合金中常见的连续屈服行为，而 UFG 试样则呈现不连续屈服形态。与 IF 钢（图 1.4）和纯 Al（图 1.5）不同，UFG 镁合金在屈服后表现出良好的应变硬化，因而其抗拉强度（328 MPa）以及均匀延伸率和总延伸率（分别为 20.5% 和 26.1%）均高于粗晶试样（其抗拉强度、均匀延伸率和总延伸率分别为 256 MPa、17.6% 和 20.3%）。$"d" = 23.3   "µm"$ 和 $"d" = 0.77   "µm"$ 试样的真应力–应变曲线及加工硬化率曲线如图 1.10 所示（Zheng 等，2019；Tsuji 等，2020a），以考察塑性失稳条件。粗晶试样的曲线用蓝色绘制，超细晶试样的曲线用红色绘制。UFG 试样（$"d" = 0.77   "µm"$；红色曲线）的加工硬化率（$"d" sigma / "d" epsilon$）在拉伸变形初期迅速下降，这对应于该试样的不连续屈服。然而，加工硬化率随后恢复，并显示出与粗晶试样（$"d" = 23.3   "µm"$；蓝色曲线）的加工硬化率相当的高值。

#figimg("1.10", [平均晶粒尺寸为 23.3 µm（蓝色）和 0.77 µm（红色）的 ZXK600 镁合金试样的真应力–应变曲线及应变硬化速率（$"dif" sigma / "dif" epsilon$）曲线（Zheng et al. 2019; Tsuji et al. 2020a）。转载自 Scripta Materialia, vol. 181, Tsuji et al., Strategy for managing both high strength and large ductility in structural materials–sequential nucleation of different deformation modes based on a concept of plaston, Copyright (2020)，经 Elsevier 许可。], "/figures/fig_1_10.svg", width: 63%)

在拉伸变形的后期阶段，UFG 试样的加工硬化率保持高于粗晶试样的值，这解释了塑性失稳的推迟以及 UFG 试样比粗晶试样具有更大的均匀延伸率。

为什么镁合金的 UFG 试样能够同时表现出高强度和大拉伸延性？为了阐明这一点，研究者对镁合金中的变形机制进行了研究。众所周知，在六方密排（HCP）晶体结构中，伯格斯矢量（$bold("b")$）平行于 $chevron.l "a" chevron.r$ 轴的基面滑移是 HCP 镁及其合金中最容易发生的变形模式（Yoshinaga 和 Horiuchi，1964）。然而，由于 HCP 晶体中只有一个基面，基面滑移在每个晶粒中只能实现二维变形。因此，在镁及其合金中，具有沿 $"c"$ 轴变形分量的形变孪晶也会发生。通过使用 EBSD 进行晶体学分析，测量了当前试样在不同应变下拉伸变形后的形变孪晶面积分数。图 1.11 显示了平均晶粒尺寸为 23.3 和 0.98 µm 的试样中测得的形变孪晶面积分数（Zheng 等，2019）。在粗晶试样（d = 23.3 µm）中，形变孪晶的体积分数随拉伸应变的增加而增大，这是镁合金中的典型行为。另一方面，在 UFG 试样（d = 0.98 µm）中，形变孪晶受到显著抑制。即使经过 13% 的拉伸应变，形变孪晶的面积分数也仅约为 2%。在这种情况下，UFG 试样中相邻晶粒之间无不相容性的三维塑性变形是如何实现的？为阐明这一点，采用透射电子显微镜（TEM）观察了位错亚结构。图 1.12 显示了 ZKX600 镁合金 UFG 试样（d = 0.77 µm）拉伸变形至 9.5% 应变后的 TEM 图像（Zheng 等，2019；Tsuji 等，2020a）。在从近 $[01 overline(1) 0]$ 晶带轴观察的明场图像中，超细晶内观察到大量位错（图 1.12a）。图 1.12b 显示了（a）中红色虚线矩形所围区域的暗场像。由于暗场观察采用 $bold("g") = 0002$，根据 $bold("g") dot bold("b") = 0$ 判据，伯格斯矢量（$bold("b")$）仅含 $chevron.l "a" chevron.r$ 分量的基面滑移系位错的衬度必然消失。然而，图 1.12b 中仍能清晰观察到大量位错，这表明超细晶粒内存在许多伯格斯矢量含 $chevron.l "c" chevron.r$ 分量的位错。它们推测是伯格斯矢量为 $chevron.l "c" + "a" chevron.r$ 的锥面滑移系位错。由此可以得出结论：在 UFG 镁合金中，形变孪晶受到极大抑制，取而代之的是 $chevron.l "c" + "a" chevron.r$ 位错被激活，以实现三维塑性变形，从而满足多晶材料中的变形协调性。无论晶粒尺寸如何，所有试样中易启动的基面滑移也都被激活。属于如此不同滑移系、具有不同伯格斯矢量的位错会彼此相互作用，进而抑制螺型位错的交滑移所导致的动态回复，使位错密度和加工硬化率显著提高，如图 1.10 所示。异常 $chevron.l "c" + "a" chevron.r$ 位错的意外激活，正是块体纳米结构镁合金中应变硬化得以再生、并克服强度与延性之间权衡关系的原因。

#figimg("1.11", [平均晶粒尺寸为 23.3 和 0.98 µm 的 ZKX600 镁合金试样中形变孪晶的面积分数（Zheng et al. 2019）], "/figures/fig_1_11.svg", width: 63%)

#figimg("1.12", [ZKX600 镁合金超细晶试样（$"d" = 0.77$ µm）拉伸变形至 9.5% 工程应变后的透射电子显微镜图像。a 在双束条件下，从近 $[01overline(1)0]$ 晶带轴观察到的明场像。b (a) 中红色虚线矩形区域的暗场像，采用 $"g" = 0002$（Zheng et al. 2019; Tsuji et al. 2020a）。转载自 Scripta Materialia，第 181 卷，Tsuji et al.，Strategy for managing both high strength and large ductility in structural materials–sequential nucleation of different deformation modes based on a concept of plaston，版权所有 (2020)，经 Elsevier 许可。], "/figures/fig_1_12.png", width: 95%)

接下来介绍另一类超细晶（UFG）材料克服强度–延性权衡关系的实例。图 1.13 给出了平均晶粒尺寸在 0.60 至 15.4 µm 范围内变化的 31Mn–3Al–3Si（质量分数）钢的工程应力–应变曲线（Kitamura，2017；Bai 等，2016，2021）。31Mn–3Al–3Si 钢在室温下具有稳定的奥氏体（面心立方（FCC）晶体结构）单相显微组织。高锰钢以能够同时兼顾高强度与良好拉伸延性而著称。人们认为，其良好的力学性能归因于塑性变形过程中频繁发生的形变孪晶，因此这类钢被称为孪生诱发塑性（TWIP）钢（Grässel 等，2000；De Cooman 等，2018）。31Mn–3Al–3Si 钢是典型的高锰 TWIP 钢之一。通过常规大压下量冷轧及后续退火，制备了平均晶粒尺寸（d）在 0.60 至 15.4 µm 范围内变化的各种试样，所有试样均呈现完全再结晶的显微组织。如图 1.13 所示，该合金的强度随晶粒尺寸减小而升高。从 d = 15.4 µm 到 d = 7.8 µm，拉伸延性几乎保持相同的高值（约 100%），随后随晶粒尺寸减小而逐渐降低。然而，即使 d = 0.60 µm 的超细晶试样也表现出超过 40% 的大拉伸伸长率（均匀延伸率）。31Mn–3Al–3Si 钢为单相奥氏体组织，因此粗晶试样表现出 FCC 金属和合金中典型的连续屈服。另一方面，平均晶粒尺寸小于 1.5 µm 的 UFG 试样中出现了具有明显屈服降的不连续屈服。

#figimg("1.13", [不同平均晶粒尺寸（$"d"$）的 31Mn–3Al–3Si（质量%）钢的工程应力–应变曲线，$"d"$ 范围为 0.79 至 85.6 µm，该钢采用常规大压下冷轧及后续退火工艺制备（Kitamura 2017；Bai et al. 2016, 2021）], "/figures/fig_1_13.svg", width: 63%)

0.60 µm 试样的应力–应变曲线显示出对应于吕德斯变形的平坦部分，尽管吕德斯应变较小（约 4%）。

图 1.14 给出了粗晶（d = 15.4 µm；蓝色）和超细晶（d = 0.60 µm；红色）Fe–31Mn–3Al–3Si 试样的真应力–应变曲线及相应的加工硬化率曲线（Tsuji 等，2020a）。与 IF 钢（图 1.7）和 ZKX600 镁合金（图 1.10）类似，奥氏体钢的强度通过晶粒细化显著提高。d = 0.60 µm 的超细晶试样的加工硬化率（dσ/dε）迅速下降，这与伴随屈服降的不连续屈服相对应，但随后迅速恢复，并保持在比粗晶试样更高的水平。因此，超细晶试样表现出高抗拉强度（836 MPa）和大均匀延伸率（43.3%）。

#figimg("1.14", [粗晶（$"d" = 15.4$ µm；蓝色）与超细晶（$"d" = 0.60$ µm；红色）31Mn–3Al–3Si 奥氏体钢试样的真应力–应变曲线及相应的应变硬化速率曲线（Tsuji et al. 2020a）。转载自 Scripta Materialia，第 181 卷，Tsuji et al.，Strategy for managing both high strength and large ductility in structural materials– sequential nucleation of different deformation modes based on a concept of plaston，版权所有（2020），经 Elsevier 许可。], "/figures/fig_1_14.svg", width: 63%)

为了理解变形机制，对 Fe–31Mn–3Al–3Si 试样拉伸变形后的变形微观组织进行了细致观察。首先，将平均晶粒尺寸分别为 15.4 µm（粗晶）、4.5 µm（细晶）和 0.79 µm（超细晶）的试样通过拉伸试验变形至不同应变，随后在 SEM 中采用电子通道衬度成像（ECCI）观察变形亚结构。根据 ECCI 数据，测量了形变孪晶的面积分数和数密度。图 1.15 汇总了形变孪晶数密度［个/m²］随拉伸变形进行的变化。实验已经表明并普遍认为，基体的晶粒细化会抑制 FCC 金属和合金中的形变孪晶（Surya 等，1999）。晶粒细化对形变孪晶的抑制作用，通常被解释为面心立方（FCC）晶体中产生形变孪晶的位错反应概率降低（Venables，1961；Cohen 和 Weertman，1963；Miura 等，1968；Mahajan 和 Chin，1975）。然而，图 1.15 清楚地表明，单位面积上的形变孪晶数量随晶粒细化而增加。特别是，$"d" = 0.79$ µm 的超细晶（UFG）试样所表现出的孪晶数量远多于 $"d" = 15.4$ µm 的传统粗晶试样。

#figimg("1.15", [不同平均晶粒尺寸（15.4 µm、4.5 µm 和 0.79 µm）的拉伸变形试样中，由 ECC 图像获得的单位面积形变孪晶数量，绘制为拉伸工程应变的函数（Bai et al. 2021）], "/figures/fig_1_15.svg", width: 63%)

图 1.16 给出了平均晶粒尺寸 $"d" = 0.79$ µm 的超细晶试样拉伸变形至 1.6% 时的 ECC 图像（Tsuji 等，2020a；Kitamura，2017；Bai 等，2021）。在屈服降之后拉伸变形的这一早期阶段，细小的形变孪晶从超细晶的晶界处形核。此外，还利用 TEM 仔细观察了不同平均晶粒尺寸的 31Mn–3Al–3Si 试样的形变微观结构（Hung 等，2021a, b, c）。图 1.17 所示的 TEM 图像表明，形变亚结构从较粗晶粒内的滑移位错转变为超细晶中从晶界处形核的形变孪晶（Hung 等，2021a）。应当指出，这些形变孪晶非常薄，厚度仅为几 nm 至 10 nm。因此，超细晶试样中形变孪晶的面积分数反而小于粗晶试样。由于孪晶界属于大角度晶界（大多为 3 型晶界），它们对位错滑移构成强障碍。大量细薄孪晶的形成使基体被大幅细分，并会缩短位错的滑移长度，导致更多位错累积。这可能是 UFG 31Mn–3Al–3Si 试样应变硬化得到增强、并实现兼具高强度与大拉伸延性（均匀延伸率）的良好力学性能的原因。需要再次强调的是，在 31Mn–3Al–3Si 钢的 UFG 试样中，形变孪晶得到了异常增强，且孪晶是从晶界形核的（而非由晶内位错交互作用形成）。

#figimg("1.16", [Fe–31Mn–3Al–3Si 试样经 1.6% 拉伸变形后的 SEM-ECCI 照片，该试样具有超细晶粒尺寸（$"d" = 0.79$ µm）。观察到细小的形变孪晶从晶界处形核（Tsuji et al. 2020a; Kitamura 2017; Bai et al. 2021）。转载自 Scripta Materialia，第 181 卷，Tsuji 等，Strategy for managing both high strength and large ductility in structural materials–sequential nucleation of different deformation modes based on a concept of plaston，版权所有（2020），经 Elsevier 许可。], "/figures/fig_1_16.png", width: 63%)

#figimg("1.17", [透射电子显微镜图像显示变形显微组织的转变：由粗晶粒内的滑移位错转变为超细晶粒中从晶界形核的形变孪晶（Hung et al. 2021a）], "/figures/fig_1_17.png", width: 95%)

作为兼具高强度与大拉伸延性的块体纳米结构金属，最后一个例子是 24Ni–0.3C（质量分数）钢。尽管 Fe–24Ni–0.3C 合金在室温下同样呈面心立方（FCC）单相，但奥氏体为亚稳相，可通过形变转变为具有体心立方或体心四方（BCC 或 BCT）晶体结构的 α’ 马氏体。采用高压扭转（HPT）进行剧烈塑性变形（SPD），随后在不同条件下进行热处理，制备出由不同平均晶粒尺寸的单相 FCC 奥氏体组成的 24Ni–0.3C 钢完全再结晶试样（Chen 等，2014，2015）。图 1.18 给出了 24Ni–0.3C 钢粗晶（d = 35 µm）、细晶（d = 1.1 µm）和超细晶（UFG，d = 0.5 µm）试样的工程（名义）应力–应变曲线。在这种亚稳奥氏体钢中，即使是粗晶试样（d = 35 μm）也表现出很高的加工硬化率，从而获得了高强度以及超过 240% 延伸率的优异拉伸延性。良好的力学性能归因于形变诱发的马氏体相变，这被称为相变诱发塑性（TRIP）（Zackay 等，1967）。众所周知，TRIP 钢的拉伸延伸率在很大程度上取决于变形温度，因为奥氏体对马氏体相变的稳定性随温度而变化，并且在某一特定变形温度下可获得最大延伸率。图 1.18 所示的应力–应变曲线即为不同晶粒尺寸试样中表现出最大延伸率的曲线。拉伸试验在所示的不同温度下进行，因为晶粒细化会使奥氏体对马氏体相变更加稳定（Umemoto 和 Owen，1974）。实际上，随着奥氏体晶粒尺寸从 35 µm 细化至 0.5 µm，奥氏体冷却时的马氏体相变开始温度（Ms）由 −26 °C 降至 −66 °C（Chen 等，2014；Chen，2015）。材料的强度随晶粒尺寸减小而大幅提高。粗晶试样（d = 35 µm）表现出典型的连续屈服，而细晶（d = 1.1 µm）与超细晶（d = 0.5 µm）试样则表现出不连续屈服，并伴有明显的屈服降，这与在 UFG IF 钢（图 1.4a）、纯 Al（图 1.5）、ZKX600 镁合金（图 1.9）以及 31Mn–3Al–3Si 奥氏体钢（图 1.13）中观察到的现象一致。尽管拉伸延性随晶粒尺寸减小而降低，0.5 µm 晶粒尺寸的试样仍保持了超过 100% 的相当大的拉伸延伸率。在所有试样的应力–应变曲线上均明显观察到锯齿。这些锯齿被认为是变形过程中形变诱发马氏体相变所致，尽管 TRIP 钢中锯齿行为的确切机制仍不清楚（Hwang 等，2021）。通过 EBSD 测量了这些试样拉伸至不同应变时转变马氏体的分数，并绘制于图 1.18b（Chen，2015）。该图清楚表明，尽管如上所述奥氏体因晶粒细化而稳定化，但在 UFG 试样中形变诱发马氏体相变反而得到增强。图 1.18b 中马氏体分数的增加与图 1.18a 中应力–应变曲线上锯齿的出现吻合良好。

#figimg("1.18", [a 三种不同晶粒尺寸（35 µm、1.1 µm 和 0.5 µm）的 24Ni–0.3C 试样的工程（名义）应力–应变曲线（Chen 2015）。晶粒尺寸为 35 µm、1.1 µm 和 0.5 µm 的试样分别在 50 °C、30 °C 和 20 °C 下进行拉伸试验，试验温度对应于各试样表现出最大延伸率的温度。b 三种不同平均晶粒尺寸的试样拉伸至不同应变时的马氏体分数（Chen 2015）], "/figures/fig_1_18.svg", width: 63%)

平均晶粒尺寸分别为 35 µm（蓝色）和 0.5 µm（红色）的 Fe–24Ni–0.3C 钢的真应力–应变曲线及相应的加工硬化率曲线如图 1.19 所示（Tsuji 等，2020）。具有不同平均晶粒尺寸、完全再结晶奥氏体显微组织的试样通过大变形及后续热处理制备（Chen 等，2014），拉伸试验在室温下进行。粗晶试样的加工硬化率呈现出 TRIP 钢中典型的 S 形特征。也就是说，加工硬化率因形变诱发的马氏体相变而得以再生。含碳钢中的马氏体比奥氏体硬得多。UFG 试样的加工硬化率由于再次出现的不连续屈服而迅速下降，但随后逐渐恢复，呈现出 S 形曲线。尽管超细晶试样的加工硬化率提升幅度较为温和，但与粗晶试样相比，其在变形后期仍维持了较高的加工硬化率。因此，超细晶试样的塑性失稳点较粗晶试样反而有所推迟。已证实超细晶试样中的形变诱发马氏体是从奥氏体基体的晶界处形核的（Tsuji 等，2020a；Mao，2021）。

#figimg("1.19", [平均晶粒尺寸为 35 µm（蓝色）和 0.5 µm（红色）的 Fe–24Ni–0.3C 钢的真应力–应变曲线及相应的应变硬化速率曲线（Tsuji et al. 2020）], "/figures/fig_1_19.svg", width: 63%)

总之，在超细晶 24Ni–0.3C 亚稳奥氏体钢中，形变诱发的马氏体相变被意外激活，这使加工硬化率显著回升，从而实现了高强度与大延性的兼顾。形变诱发的马氏体自奥氏体晶界形核。该结果与前述 ZKX600 镁合金中 $chevron.l "c" + "a" chevron.r$ 位错的意外激活（图 1.12）以及超细晶 31Mn–3Al–3Si 奥氏体钢中形变孪晶的异常增强（图 1.15、图 1.6 和图 1.17）十分相似，这表明在块体纳米结构金属（或超细晶金属材料）中存在一种普遍发生的关键现象，可用于克服强度–延性之间的权衡。

== 1.4 塑变子概念的提出及克服强度–延性权衡的策略

在上一节 1.3 中，介绍了若干种块体纳米结构金属的力学性能。有趣的是，某些块体纳米结构金属同时实现了高强度与大延性，这表明有可能克服图 1.1 所示的强度–延性权衡。在这类块体纳米结构金属中，不同的变形模式被意外激活，即 ZKX600 镁合金中异常的 $chevron.l "c" + "a" chevron.r$ 位错、31Mn–3Al–3Si 钢中具有纳米厚度的形变孪晶，以及 24Ni–0.3C 亚稳奥氏体钢中形变诱发的马氏体。它们提高或再生了材料的加工硬化率，从而带来高强度与大延性。那么问题在于，为什么这类意外的变形模式会被激活？

块体纳米结构金属中普遍发生的屈服降现象或不连续屈服，将是理解非常规变形模式被激活的关键现象。如图 1.4a、1.5、1.9、1.13 和 1.18a 所示，IF 钢、纯 Al、ZKX600 镁合金、31Mn–3Al–3Si 钢和 24Ni–0.3C 钢均表现出不连续屈服，其特征在大多数情况下是明显的屈服降，尽管相同合金的粗晶对应物表现出连续屈服。这里应当注意，表现出不连续屈服的 UFG 试样具有再结晶显微组织。我们认为，这是因为在体积有限的完全再结晶超细晶内，常规变形模式（即常规位错滑移）变得难以开动（Bai 等，2021；Tsuji 等，2017）。过去十年中，微柱实验之后也报道了类似现象（Uchic 等，2004，2009；Greer 等，2005；Kraft 等，2010）。当采用聚焦离子束（FIB）加工制备的各类材料微柱单晶尺寸减小到几微米以下时，其强度大幅提高，并且在载荷控制变形条件下，载荷–位移曲线上频繁观察到“应变爆发”（Uchic 等，2004，2009；Greer 等，2005；Kraft 等，2010；Fujimura 等，2011；Inoue 等，2013；Chen 等，2016；Okamoto 等，2016；Zhang 等，2017；Higashi 等，2018），这也对应于纳米压痕试验中的“pop-in”现象（Li 等，2021）。这些现象已用所谓的位错源硬化来解释（Greer 等，2005；Uchic 等，2009；Parthasarathy 等，2007；Lee 和 Nix，2012）。金属材料即使在退火后仍保持相对大量的位错，因此粗大晶体通常包含易于开动的位错源（如 Frank–Read 源（Anderson 等，2017）以及预先存在的可动位错。因此，粗晶无需新形核位错即可启动并持续塑性变形。当晶体尺寸大幅减小时，细晶可能随机地不含任何位错源，从而导致高屈服强度，有时接近晶体的理想强度（Uchic 等，2009；Bei 等，2008；Zhu 等，2008，2009；Jennings 等，2013；Sudharshan Phani 等，2013；Ogata 等，2002，2004；Zhu 和 Li，2010）。可以合理地认为，在晶粒尺寸为亚微米级的退火多晶晶粒中也会发生类似情况。我们认为，无论材料种类如何，在完全再结晶的块体纳米结构金属中普遍观察到的屈服降现象和不连续屈服（Tsuji 等，2002；Tian 等，2018a，2020a；Saha 等，2013；Yoshida 等，2017，2019；Terada 等，2008；Zheng 等，2017，2019，2020a；Gao 等，（Tsuji 等，2002；Tian 等，2018a，2020a；Saha 等，2013；Yoshida 等，2017，2019；Terada 等，2008；Zheng 等，2017，2019，2020a；Gao 等，2014a）反映了这样一种情况，因为众所周知，屈服降现象通常发生在晶体中缺乏自由（可动）位错的时候（Hall，1970）。

已知再结晶金属材料中的位错密度约为 $10^12$ $"m"^-2$–$10^13$ $"m"^-2$。这样的位错密度可能并不依赖于晶粒尺寸。然而，正如表 1.1 所总结的，每个晶粒中存在的位错数目自然会随着平均晶粒尺寸的减小而减少。在计算中，简单地假设晶粒为立方体形状，且位错密度（$rho$）为 $10^12$ $"m"^-2$ 或 $10^13$ $"m"^-2$。从表 1.1 可以清楚地看出，在小于 1 µm 的超细晶粒尺寸下，每个晶粒中的位错数目受到显著限制，而在常规粗晶材料中，即使在退火状态下，每个晶粒也拥有超过 100 个位错。在这种粗晶多晶体中，加载会诱发每个晶粒中预先存在位错的滑移。位错可以通过预先存在的 Frank–Read 源以及通过位错的增强滑移（如双交滑移）形成的位错源进行增殖。这些因素导致粗晶多晶金属发生连续屈服。另一方面，当平均晶粒尺寸减小到 1 µm 时，在位错密度分别为 $10^12$ $"m"^-2$ 或 $10^13$ $"m"^-2$ 的情况下，每个晶粒内的位错数目将分别只有一根或十根。如此少量预存位错的滑移无法连续地引发大规模塑性变形。此外，在每个微小晶粒中，位错之间发生相互作用、从而形成能够增殖位错并实现连续塑性变形的位错源的机会也更少。因此，在具有再结晶显微组织的超细晶中，宏观屈服难以启动。为了在此类纳米结构金属中引发塑性变形，必须使某种塑性变形载体形核。当外加应力（或局部应力）达到临界值时，此类变形载体便形核，塑性变形随之开始。在微柱和纳米压痕的情形下，变形模式的形核最可能从表面开始（Okamoto 等，2013，2014；Nakatsuka 等，1760；Kishida 等，2018），并且可能激活不寻常的变形模式。事实上，Kishida 等（2020）最近发现，由于试样尺寸较小，纯 Ti 的 $[0001]$ 取向微柱中的变形模式从形变孪晶转变为 {10–11} 锥面 $chevron.l "c" + "a" chevron.r$ 位错。在晶界密度较高的块体纳米结构金属中，变形模式可能从晶界处被激活，这与实验观察到的 UFG 31Mn–3Al–3Si 钢中形变孪晶（图 1.16 和图 1.17）以及 UFG 24Ni–0.3C 钢中形变诱发马氏体从晶界处形核的结果一致（Tsuji 等，2020a；Mao，2021）。由于每个再结晶超细晶粒中预先存在的位错与位错源不足，正常的位错滑移受到抑制，由此产生的高应力状态也是激活这些非预期变形模式的关键因素。类似的情况必然也发生在超细晶 IF 钢和纯 Al 中。然而，其中只有与粗晶对应材料相同的变形模式在起作用（即 BCC 晶体中的正常 $"a"/2 chevron.l 1 1 1 chevron.r$ 位错和 FCC 晶体中的 $"a"/2 chevron.l 1 1 0 chevron.r {1 1 1}$ 位错），因此 IF 钢和纯 Al 中的加工硬化率无法再生。由此可以得出结论：激活不同的变形模式对于提高或再生材料的加工硬化率至关重要，从而实现高强度与大拉伸延性的兼得。

#tabcap("1.1")[具有不同平均晶粒尺寸（$d$）的材料中每个晶粒的位错数。假设多晶材料中的位错密度（$rho$）为 $10^(12) "m"^(-2)$ 或 $10^(13) "m"^(-2)$]
#block(width: 100%, above: 0.25em, below: 0.9em)[
  #set par(first-line-indent: 0em, justify: false, leading: 0.58em)
  #text(size: 8.6pt)[
    #table(
      columns: (2.7fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
      inset: (x: 4pt, y: 3.2pt),
      align: center + horizon,
      stroke: (x, y) => if y == 0 { (top: 0.8pt + luma(80), bottom: 0.6pt + luma(80)) } else { (bottom: 0.3pt + luma(190)) },
      table.header([平均晶粒尺寸 $d / "µm"$], [100], [50], [10], [5], [1], [0.5], [0.1]),
      [每晶粒位错数（$rho = 10^(12) "m"^(-2)$）], [10,000], [2,500], [100], [25], [1], [0.25], [0.01],
      [每晶粒位错数（$rho = 10^(13) "m"^(-2)$）], [100,000], [25,000], [1,000], [250], [10], [2.5], [0.1]
    )
  ]
]

综上所述，可以提出一种兼顾高强度与大拉伸延性的总体策略，其示意如图 1.20 所示。常规变形模式（如传统位错滑移）的启动会促进应变硬化。然而，一般而言，应变硬化率会随塑性变形的进行而单调下降，如图 1.6 和图 1.7 所示。若激活另一种变形模式（图 1.20 中的变形模式 2），则材料的应变硬化能力可能因不同变形模式之间的相互作用（换言之，不同类型晶格缺陷产物之间的相互作用）而得以再生，从而推迟塑性失稳。当不同变形模式被依次激活时，应变硬化能力可在所有这些时刻得以再生，从而使材料兼具高强度与大延性，如图 1.20 所示。图 1.20 还以这种激活为例，示意了上述超细晶金属中从晶界形核新变形模式的过程。关于其原因的详细说明图 1.20 还给出了上述超细晶（UFG）金属中从晶界形核新变形模式的示意图，作为此类激活的一个示例。不同变形模式的运行为何能重新产生应变硬化，其细节原因仍不清楚。高锰钢和亚稳奥氏体（Ni–C）钢原本就被认为即使在常规粗晶尺寸下也能表现出良好的强度与延性平衡（Demeri，2013）。其良好的力学性能一直被认为源于形变孪晶或形变诱发的马氏体相变，二者分别被命名为孪生诱发塑性（TWIP）（Grässel 等，2000；De Cooman 等，2018）或相变诱发塑性（TRIP）（Zackay 等，1967）。然而，即便是对于传统的 TWIP 和 TRIP 现象，应变硬化增强的机制也尚未被确切阐明（Luo 和 Huang，2018）。

#figimg("1.20", [示意图展示了一种新策略，该策略受块体纳米结构金属研究结果的启发，通过不同变形模式的顺序形核（激活）以及应变硬化率的再生，在金属材料中同时实现高强度与大延展性。底部示意图以超细晶材料为例，展示了新变形模式从晶界处形核的过程。转载自 Scripta Materialia, vol. 181, Tsuji et al., Strategy for managing both high strength and large ductility in structural materials–sequential nucleation of different deformation modes based on a concept of plaston, Copyright (2020)，经 Elsevier 许可。], "/figures/fig_1_20.svg", width: 63%)

另一个尚未明确且有待澄清的关键点，是不同变形模式的激活（形核）机制（Li，2007）。为了设计具有适当化学成分和微观结构、能够依次激活不同变形模式并如图 1.20 所示增强应变硬化的金属材料，我们必须弄清其激活机制。为了普遍地理解变形模式的激活，我们应当考虑在机械载荷（应力）下该变形模式的能量学与动力学，如图 1.21 所示。图 1.21a 展示了变形模式激活过程中系统（材料）自由能的变化，其作为反应坐标（集体变量）的函数，即此情形下的塑性应变。图 1.21b 示意性地表达了晶体中局部原子结构的变化，对应于图 1.21a 中的不同阶段。图 1.21b-1 与 b-2 展示的是图 1.21a 中初始点（A）与能量峰值点（B）之间的状态，而图 1.21b-3 则表示图 1.21a 中点（B）与点（C）之间的状态。图 1.21a 中绘出了两条不同的自由能曲线，分别对应无应力情形（黑色）与受应力情形（红色）。在这两种情形下，材料都需要克服一个能垒（$Delta "G"$）才能被激活。当不施加应力时，只有热激活可能有助于克服该能垒（$Delta "G"_0$）。然而，由于塑性变形引入了晶格缺陷（例如位错、表面台阶、形变孪晶、马氏体晶体等），所得状态（C）的自由能将高于初始状态（A），因此，在没有机械加载（应力）的情况下，经由（B）从（A）到（C）的反应不能自发发生。当对材料施加应力时，通过力学激活，激活势垒由 $"G"_0$ 降低至 $"G"_1$。（注意，在图 1.21a 中，无论卸载还是加载情形，起点 A 均固定不变。）相应地，应当注意，在加载情形下，终态（C）变得低于初态（A），这是由于塑性变形释放了能量。这意味着在应力作用下，由（A）向（C）的驱动力得以产生。

#figimg("1.21", [a 根据反应坐标（集合变量，此处为塑性应变），变形模式形核过程中系统（材料）自由能的变化。图中给出了两条不同的自由能曲线，分别对应无应力情形（黑色）和受力情形（红色）。b 示意图展示了晶体中原子结构的变化，对应于 (a) 中所示形核的不同阶段。红色原子对应于“塑变子”，即在材料中某一奇异区域被力学和热学共同激活的局部缺陷区。塑变子的扩展引起塑性变形，并可能留下特定的晶格缺陷，如堆垛层错、形变孪晶、马氏体等。转载自 Scripta Materialia, vol. 181, Tsuji et al., Strategy for managing both high strength and large ductility in structural materials–sequential nucleation of different deformation modes based on a concept of plaston, Copyright (2020)，经 Elsevier 许可。], "/figures/fig_1_21.svg", width: 63%)

1 由于新变形模式的启动会释放材料中储存的弹性应变能，该时刻的流变应力可能下降，这一点反映在图 1.20 中。这对应于再结晶超细晶（UFG）材料中普遍出现的屈服降现象，如前所述。这种应力下降在微观结构存在不均匀性的大块材料中可能被掩盖，但在纳米尺度材料中则可能更明显地显现。这种应力下降是否出现在宏观应力–应变曲线上，还取决于新变形模式的形核动力学及其在材料中出现的不均匀程度。

在加载情形下，由于塑性变形释放了能量，其能量低于初始状态（A）。这意味着在应力作用下会产生一个从（A）到（C）的驱动力。

这里我们考察图 1.21b 所示过程中局部原子结构的变化。此处考虑的是不含任何可作为塑性变形载体的晶格缺陷（如位错）的完整晶体。在这种情况下，我们需要形核一种新的变形模式，以通过塑性变形来松弛应力。在材料中局部应力高和/或能量集中的奇异区域，如晶界/相界、表面、裂纹尖端等，一定数量的原子会在力学和热学作用下被激活，进而形成缺陷区（图 1.21b 中以红色原子表示）。局部缺陷区的迁移会产生塑性应变。在图 1.21a 中能量势垒之前的状态（A）与（B）之间，缺陷区可能来回迁移。然而，在克服势垒（$"G"_1$）之后，缺陷区便沿单一方向迁移，从而产生进一步的塑性变形。这种局部缺陷区的形成与迁移，是新变形模式形核的基本过程。缺陷区的扩展可能留下特定的缺陷，如位错、层错、形变孪晶、马氏体、再生金属玻璃等，具体取决于变形模式的类型。我们愿将这种由力学和热激发原子构成的局域缺陷区（图 1.21b 中以红色原子表示）称为“塑变子”（plaston），^2^ 因为它是通过其迁移导致塑性应变的基本结构。位错芯中的原子结构便是此类局域缺陷区之一。这类结构可在形变孪晶、马氏体以及金属玻璃中剪切带的迁移尖端处观察到。

如上所述，通过形变孪晶和形变诱发马氏体相变同时提高强度与延性的方法，已分别被称为 TWIP（Grässel 等，2000；De Cooman 等，2018）和 TRIP（Zackay 等，1967）。然而，我们目前尚不能主动控制 TRIP 和 TWIP，因为我们仍不清楚形变孪晶和形变诱发马氏体相变的临界原子尺度形核过程。此外，我们认为，形变孪晶（TWIP）和马氏体相变（TRIP）为何能增强材料的整体应变硬化，尚未得到明确证明。位错理论通常能有力地解释金属材料的塑性变形和强度，但存在局限性。位错理论基于位错周围的弹性场，而位错的弹性场是在假设 Volterra 空心圆柱（Lee 和 Nix，2012；Anderson 等，2017）的条件下获得的。因此，位错理论不处理离散的原子尺度信息。结果，我们无法讨论位错的形核。形变孪晶的形核与长大

2 在此，作者需要指出，据作者所知，“plaston”一词最早由 Korbel 等（1986）、Korbel 和 Martin（1986）、Pawełek 和 Korbel（1990）使用。Korbel 等（1986）、Korbel 和 Martin（1986）、Pawełek 和 Korbel（1990）研究了多晶金属中剪切带的形成。他们认为，剪切带化过程中位错的雪崩式运动将以类似于“孤子”的方式促进局部应力的传播，因此他们使用“plaston”一词来描述位错群运动以形成剪切带的过程。因此，应当强调，本手稿及我们的论文（Tsuji 等，2020a；Tsuji 等，2020b）中“plaston”的定义与 Korbel 等（1986）、Korbel 和 Martin（1986）、Pawełek 和 Korbel（1990）的定义完全不同。

（尤其是在面心立方（FCC）晶体中）以及马氏体，常常用不全位错或界面位错的运动以及位错反应来描述，然而这些描述仅仅基于几何学。正如 1.4 节所论述的，由于传统金属材料通常含有大量预先存在的位错和易于开动的位错源，在大多数情况下考虑位错的形核是相当不必要的。然而，如上文所示，对于具有再结晶超细晶（UFG）结构的纳米结构金属，我们需要考虑位错的形核。同样众所周知的是，孪晶和马氏体优先从晶界处形核。在本手稿中，我们确实已经表明，超细晶金属中的形变孪晶、马氏体以及密排六方（HCP）镁合金中的 c + a 位错均从晶界处形核（图 1.12、图 1.16、图 1.17 和图 1.18）。这些形核过程无法用传统的位错理论来描述。为了控制图 1.20 所示的顺序形核，我们需要在原子尺度上结合其热力学与动力学来理解这些现象的基本过程。

图 1.21 所示的塑变子确实描述了这类原子尺度过程。图 1.21 所表达的塑变子概念适用于多种塑性现象，即位错（Shinzato 等，2019）、形变孪晶（Ogata 等，2005；Ishii 等，2016）、马氏体、向错、位错环（Zhu 等，2008，2007；Du 等，2016；Li 等，2018；Sato 等，2019）、晶界/界面上的位错-台阶/台阶/阶（Combe 等，2016；MacKain 等，2017）、空位/间隙原子团簇、玻璃中的剪切转变（Shimizu 等，2006，2007；Zhao 等，2013；Boioli 等，2017）以及其他原子尺度上未知现象的形核与迁移。最近，我们基于塑变子概念，成功解释了具有不同平均晶粒尺寸的再结晶纯 Mg 中不同变形模式的力学激活。2017），以及原子尺度上其他未知的结构。最近，我们基于塑变子的概念，根据一个展示从晶界激活不同变形模式的临界应力的简单图，成功解释了具有不同平均晶粒尺寸的再结晶纯 Mg 中不同变形模式的力学激活（Zheng 等，2020b）。另一方面，Mao（2021）通过实验量化了 Fe–23Ni–3.55Mn 合金中形变诱发马氏体相变的激活能。这种考虑塑变子的原子尺度实验分析与计算机模拟的积累，将加深对产生塑性的局域缺陷区（塑变子）的激活与迁移特性的理解。不同种类的塑变子将具有不同的激活能以及对应力和温度的不同依赖性。一旦弄清这些性质，我们便能够设计出具有合适化学成分与微观结构的优化材料，并能够在适当的温度与应变速率下实现优化工艺，以控制塑变子的激活。塑变子的概念对于考虑材料的疲劳与断裂行为也将是有用的，因为裂纹尖端附近的区域是典型的应力奇点。于是，不仅有可能克服强度–延性之间的权衡，而且有可能使不易变形的材料获得塑性。

== 1.5 结论

如今，结构材料往往要求极高的强度，但兼顾高强度与大延性一直是包括金属与合金在内的各类材料所面临的挑战。块体纳米结构

如今，结构材料往往要求极高的强度，但如何同时兼顾高强度与大延性，对包括金属与合金在内的各类材料而言始终是一项挑战。由平均晶粒尺寸小于 1 µm 的超细晶组成的块体纳米结构金属，与粗晶对应材料相比表现出非常高的强度，但块体纳米结构金属通常由于过早的塑性失稳而只呈现有限的均匀拉伸延伸率，仅为百分之几。另一方面，本文作者已发现若干具有再结晶结构的块体纳米结构合金例外，它们能够克服强度–延性之间的权衡。在这类块体纳米结构合金中，由于每个再结晶超细晶内位错与位错源的稀缺，激活了意想不到的变形模式。被激活的意外变形模式的具体实例包括：镁合金中的 ⟨c + a⟩ 位错、高锰奥氏体钢中的纳米形变孪晶，以及亚稳奥氏体钢中的形变诱发马氏体。所有这些新激活的变形模式似乎都从纳米结构金属中的晶界处形核，并且它们增强了材料的应变硬化（可能是由于包括普通位错在内的不同变形模式之间的相互作用），从而推迟了塑性失稳，并获得了兼具高强度和大拉伸延性的优异力学性能。基于块体纳米结构金属中的这些实验结果，作者提出了一种通过不同变形模式的顺序形核来实现具有优异力学性能的先进结构材料的新策略，以及一个用于理解机械加载下变形模式形核过程的塑变子新概念。理解塑变子概念，将使得设计先进结构材料成为可能，这类材料能够在变形过程中以适当的时序控制各种变形模式的激活，并将为兼顾高强度与高延性/韧性提供基本的指导原则。

致谢 本工作得到了文部科学省（MEXT）结构材料元素战略倡议（ESISM）的资助（资助编号 JPMXP[PHONE]），部分得到了日本学术振兴会（JSPS）科研费（资助编号 JP15H05767、JP20H00306）以及 JST CREST（资助编号 JPMJCR1994）的资助。

== 参考文献

#refitem([1], [Altan BS (2006) Severe plastic deformation toward bulk production of nanostructured materials. NOVA Science Publishers, NY])

#refitem([2], [Anderson PM, Hirth JP, Lothe J (2017) Theory of dislocations, 3rd edn. Cambridge University Press, Cambridge])

#refitem([3], [Azushima A, Kopp R, Korhonen A, Yang DY, Micari F, Lahoti GD, Groche P, Yanagimoto J, Tsuji N, Rosochowski A, Yanagida A (2008) SIRP Ann 57:716–735])

#refitem([4], [Bai Y, Kitamura H, Gao S, Tian Y, Park N, Park M, Adachi H, Shibata A, Sato M, Murayama M, Tsuji N (2021) Unique transition of yielding mechanism and unexpected activation of deformation twinning in ultraﬁne grained Fe–31Mn–3Al–3Si alloy, Sci Rep 11:15870])

#refitem([5], [Bai Y, Momotani Y, Chen MC, Shibata A, Tsuji N (2016) Mater Sci Eng A 651:935–944])

#refitem([6], [Bai Y, Tian Y, Gao S, Shibata A, Tsuji N (2018) J Mater Res 32:4592–4604])

#refitem([7], [Bei H, Shim S, Pharr GM, George EP (2008) Acta Mater 56:4762–4770])

#refitem([8], [Boioli F, Albaret T, Rodney D (2017) Phys Rev E 95:033005])

#refitem([9], [Chen S (2015) PhD thesis. Kyoto University])

#refitem([10], [Chen S, Shibata A, Gao S, Tsuji N (2014) Mater Trans 55:223–226])

#refitem([11], [Chen ZMT, Okamoto NL, Demura M, Inui H (2016) Scripta Mater 121:28–31])

#refitem([12], [Chong Y, Deng G, Gao S, Yi J, Shibata A, Tsuji N (2019) Yielding nature and Hall-Petch relationship in Ti–6Al–4V alloy with fully equiaxed and bimodal microstructures. Scripta Mater 172:77–82])

#refitem([13], [Combe N, Mompiou F, Legros M (2016) Phys Rev B 024109])

#refitem([14], [Cohen J, Weertman J (1963) A dislocation model for twinning in fcc metals. Acta Metall 11:996–998])

#refitem([15], [De Cooman BC, Estrin Y, Kim SK (2018) Twinning-induced plasticity (TWIP) steels. Acta Mater 142:283–362])

#refitem([16], [Copper N, Fang TH, Li WL, Tao NR, Lu K (2011) Science 331:1587–1590])

#refitem([17], [Demeri MY (2013) Advanced high-strength steels: science, technology, and applications. ASM International, Materials Park, Ohio])

#refitem([18], [Du J-P, Wang Y-J, Lo Y-C, Wan L, Ogata S (2016) Phys Rev B 94:104110])

#refitem([19], [Fujimura K, Kishida K, Tanaka K, Inui H, Symp MRS (2011) Proc 1295:201–206])

#refitem([20], [Gao S, Bai Y, Zheng R, Tian Y, Mao W, Shibata A, Tsuji N (2019) Mechanism of huge Luders deformation in ultraﬁne grained austenitic stainless steel. Scripta Mater 159:28–32])

#refitem([21], [Gao S, Chen MC, Chen S, Kamikawa N, Shibata A, Tsuji N (2014a) Yielding behavior and its effect on uniform elongation of ﬁne grained IF steel. Mater Trans 55:73–77])

#refitem([22], [Gao S, Chen M, Chen S, Kamikawa N, Shibata A, Tsuji N (2014b) Mater Trans 55:73–77])

#refitem([23], [Grässel O, Kruger L, Frommeyer G, Meyer L (2000) Int J Plast 16:1391–1409])

#refitem([24], [Greer JR, Oliver WC, Nix WD (2005) Acta Mater 53:1821–1830])

#refitem([25], [Hall EO (1951) Proc Phys Soc London B 64:742–747])

#refitem([26], [Hall EO (1970) Yield point phenomena in metals & alloys. Plenum Press, New York])

#refitem([27], [He BB, Hu B, Yen HW, Cheng GJ, Wang ZK, Luo HW, Huang MX (2017) Science 357:1029–1032])

#refitem([28], [Higashi M, Momono S, Kishida K, Okamoto NL, Inui H (2018) Acta Mater 161:161–170])

#refitem([29], [Huang X, Hansen N, Tsuji N (2006) Hardening by annealing and softening by deformation in nanostructured metals. Science 312:249–251])

#refitem([30], [Hung C-Y, Bai Y, Tsuji N, Murayama M (2021a) Grain size altering yielding mechanisms in ultraﬁne grained highustenitic steel: Advanced TEM investigations. J Mater Sci Tech 86:192–203])

#refitem([31], [Hung C-Y, Bai Y, Shimokawa T, Tsuji N, Murayama M (2021b) A correlation between grain boundary character and deformation twin nucleation mechanism in coarse-grained high-Mn austenitic steel. Sci Rep 11:8468])

#refitem([32], [Hung C-Y, Shimokawa T, Bai Y, Tsuji N, Murayama M (2021c) Investigating the dislocation reactions on 3{111} twin boundary during deformation twin nucleation process in an ultraﬁnegrained high-manganese austenitic steel. Sci Rep 11:19298])

#refitem([33], [Hwang S, Park M, Bai Y, Shibata A, Mao W, Adachi H, Sato M, Tsuji N (2021) Mesoscopic nature of serration behavior in high-Mn austenitic steel. Acta Mater 205:116543])

#refitem([34], [Inoue A, Kishida K, Inui H, Hagihara K, Symp MRS (2013) Proc 1516:151–156])

#refitem([35], [Ishii A, Li J, Ogata S (2016) Int J Plast 82:32–43])

#refitem([36], [Jennings AT, Weinberger CR, Lee SW, Aitken ZH, Meza L, Greer JR (2013) Acta Mater 61:2244– 2259])

#refitem([37], [Kamikawa N, Huang X, Tsuji N, Hansen N (2009) Strengthening mechanisms in nanostructured high purity aluminum deformed to high strains and annealed. Acta Mater 157:4198–4208])

#refitem([38], [Kim S-H, Kim H, Kim NJ (2015) Nature 518:77–79])

#refitem([39], [Kishida K, Kim JG, Nagae T, Inui H (2020) Experimental evaluation of critical resolved shear stress for ﬁrst-prder pyramidal c + a slip in commercially pure Ti by micropillar compression method. Acta Mater 196:168–174])

#refitem([40], [Kishida K, Maruyama T, Matsunoshita H, Fukuyama T, Inui H (2018) Acta Mater 159:416–428])

#refitem([41], [Kitamura H (2017) Master thesis. Kyoto University])

#refitem([42], [Kraft O, Gruber PA, Mönig R, Weygand D (2010) Annu Rev Mater Res 40:293–317])

#refitem([43], [Korbel A (1986) A real nature of shear bands-plastons. Archiwum Hutnictwa 31:33–41])

#refitem([44], [Korbel A, Martin P (1986) Microscopic versus macroscopic aspect of shear bands deformation. Acta Metall 34:1905–1909])

#refitem([45], [Lee SW, Nix WD (2012) Philos Mag 92:1238–1260])

#refitem([46], [Lei Z, Liu X, Wu Y, Wang H, Jiang S, Wang S, Hui X, Wu Y, Gault B, Kontis P, Raabe D, Gu L, Zhang Q, Chen H, Wang H, Liu J, An K, Zeng Q, Nieh TG, Lu Z (2018) Nature 563:546–550])

#refitem([47], [Li J (2007) MRS Bull 32:151–159])

#refitem([48], [Li H, Gao S, Tomota Y, Ii S, Tsuji N, Ohmura T (2021) Mechanical response of dislocation interaction with grain boundary in ultraﬁne-grained interstitial-free steel. Acta Mater 206:116621])

#refitem([49], [Li Q-J, Xu B, Hara S, Li J, Ma E (2018) Acta Mater 145:19–29])

#refitem([50], [Li Z, Pradeep KG, Deng Y, Raabe D, Tasan CC (2016) Nature 534:227–230])

#refitem([51], [Lu L, Chen X, Huang X, Lu K (2009) Science 323:607–610])

#refitem([52], [Liu L, Ding Q, Zhong Y, Zou J, Wu J, Chiu YL, Li J, Zhang Z, Yu Q, Shen Z (2018) Mater Today 21:354–361])

#refitem([53], [Liu G, Zhang GJ, Jiang F, Ding XD, Sun YJ, Sun J, Ma E (2013) Nat Mater 12:344–350])

#refitem([54], [Luo ZC, Huang MX (2018) Scripta Mater 142:28–31])

#refitem([55], [Ma E, Zhu T (2017) Mater Today 20:323–331])

#refitem([56], [MacKain O, Cottura M, Rodney D, Clouet E (2017) Phys Rev B 134102])

#refitem([57], [Mao W (2021) PhD Thesis. Kyoto University])

#refitem([58], [Mahajan S, Chin G (1975) Comments on deformation twinning is silver-and copper-alloy crystals. Scr Metall 9:815–817])

#refitem([59], [Miura S, Takamura J, Narita N (1968) Trans JIM 9:555–561])

#refitem([60], [Morris JW Jr (2008) ISIJ Int 48:1063–1070])

#refitem([61], [Nakatsuka S, Kishida K, Inui H (2015) MRS Symp Proc 1760, mrsf14-1760-yy05-09])

#refitem([62], [Ogata S, Li J, Hirosaki N, Shibutani Y (2004) Phys Rev B 70:104104])

#refitem([63], [Ogata S, Li J, Yip S (2002) Science 298:807–811])

#refitem([64], [Ogata S, Li J, Yip S (2005) Phys Rev B 71:224102])

#refitem([65], [Okamoto NL, Fujimoto S, Kambara Y, Kawamura M, Chen ZMT, Matsunoshita H, Tanaka K, Inui H, George EP (2016) Sci Rep 6:35863])

#refitem([66], [Okamoto NL, Kashioka D, Inomoto M, Inui H, Takebayashi H, Yamaguchi S (2013) Scripta Mater 69:307–310])

#refitem([67], [Okamoto NL, Inomoto M, Adachi H, Takebayashi H, Inui H (2014) Acta Mater 65:229–239])

#refitem([68], [Parthasarathy TA, Rao SI, Dimiduk DM, Uchic MD, Trinkle DR (2007) Scripta Mater 56:313–316])

#refitem([69], [Pawełek A, Korbel A (1990) Soliton-like behavior of a moving dislocation group. Phil Mag B 61:829–842])

#refitem([70], [Petch NJ (1953) J Iron Steel Inst 174:25–28])

#refitem([71], [Saha R, Ueji R, Tsuji N (2013) Fully recrystallized nanostructure fabricated without severe plastic deformation in high-Mn austenitic steel. Scr Mater 68:813–816])

#refitem([72], [Saito Y, Tsuji N, Utsunomiya H, Sakai T, Hong RG (1998) Scripta Mater 39:1221–1227])

#refitem([73], [Saito Y, Utsunomiya H, Tsuji N, Sakai T (1999) Acta Mater 47:579–583])

#refitem([74], [Sato Y, Shinzato S, Ohmura T, Ogata S (2019) Int J Plast 121:280–292])

#refitem([75], [Shimizu F, Ogata S, Li J (2006) Acta Mater 54:4293–4298])

#refitem([76], [Shimizu F, Ogata S, Li J (2007) Mater Trans 48:2923–2927])

#refitem([77], [Shinzato S, Wakeda M, Ogata S (2019) Int J Plast 122:319–337])

#refitem([78], [Sudharshan Phani P, Johanns KE, George EP, Pharr GM (2013) Acta Mater 61:2489–2499])

#refitem([79], [Sun W, Zhu Y, Marceau R, Wang L, Zhang Q, Gao X, Hutchinson C (2019) Science 363:972–975])

#refitem([80], [Surya EE-D, Kalidindi R, Doherty RD (1999) Metall Mater Trans A 30:1223–1233])

#refitem([81], [Takechi H (1994) ISIJ Int 34:1–8])

#refitem([82], [Terada D, Inoue M, Kitahara H, Tsuji N (2008) Change in mechanical properties and microstructures of ARB processed Ti during annealing. Mater Trans 49:41–46])

#refitem([83], [Tian YZ, Bai Y, Chen MC, Shibata A, Terada D, Tsuji N (2014) Metall Mater Trans A 45:5300–5301])

#refitem([84], [Tian YZ, Gao S, Zhao LJ, Lu S, Pippan R, Zhang ZF, Tsuji N (2018a) Remarkable transitions of yield behavior and Lüders deformation in pure Cu by changing grain sizes. Scripta Mater 142:88–91])

#refitem([85], [TianYZ,XiongT,ZhengSJ,BaiY,FreudenbergerJ,PippanR,ZhangZF,TsujiN(2018b)Materialia 3:162–168])

#refitem([86], [Tian YZ, Gao S, Zheng RX, Wang JH, Ren YP, Pan HC, Qin GW, Zhang ZF, Tsuji N (2020a) Two-stage Hall-Petch relationship in Cu with recrystallized structure. J Mater Sci Tech 48:31–35])

#refitem([87], [Tian YZ, Ren YP, Gao S, Zheng RX, Wang JH, Pan HC, Zhang ZF, Tsuji N, Qin GW (2020b) Two-stage Hall-Petch relationship in Cu with recrystallized structure. J Mater Sci Tech 31–35])

#refitem([88], [Tian YZ, Zhao LJ, Chen S, Shibata A, Zhang ZF, Tsuji N (2015) Sci Rep 5:16707])

#refitem([89], [Tian YZ, Zhao LJ, Park N, Liu R, Zhang P, Zhang ZJ, Shibata A, Zhang ZF, Tsuji N (2016) Acta Mater 110:61–72])

#refitem([90], [Tong Y, Zhao YL, Hu A, Lu K, Cai JX, Kai JJ, Liu Y, Yang T, Wei J, Liu CT, Han XD, Jiao ZB, Chen D (2018) Science 362:933–937])

#refitem([91], [Tsuji N (2002) Ultraﬁne grained steels. Tetsu-to-Haganè 88:359–369])

#refitem([92], [Tsuji N (2007) Unique mechanical properties of nano-structured metals. J Nanosci Nanotechnol 7:3765–3770])

#refitem([93], [Tsuji N, Gholizadeh R, Ueji R, Kamikawa N, Zhao L, Tian Y, Bai Y, Shibata A (2019) Formation mechanism of ultraﬁne grained microstructures: various possibilities for fabricating bulk nanostructured metals and alloys. Mater Trans 60:1518–1532])

#refitem([94], [Tsuji N, Hansen N, Huang X, Godfrey A (2017) Personal communications])

#refitem([95], [Tsuji N, Kamikawa N, Ueji R, Takata N, Koyama H, Terada D (2008) Managing both strength and ductility in ultraﬁne grained steels. ISIJ Int 48:1114–1121])

#refitem([96], [Tsuji N, Ito Y, Saito Y, Minamino Y (2002) Strength and ductility of ultraﬁne grained aluminum and iron produced by ARB and annealing. Scripta Mater 47:893–899])

#refitem([97], [Tsuji N, Ogata S, Inui H, Tanaka I, Kishida K, Gao S, Mao W, Bai Y, Zheng R, Du JP (2020) Strategy for managing both high strength and large ductility in structural materials—sequential nucleation of different deformation modes based in a concept of plaston. Scripta Mater 181:35–42])

#refitem([98], [Tsuji N, Ogata S, Inui H, Tanaka I, Kishida K, Gao S, Mao W, Bai Y, Zheng R, Du JP (2021) Corrigendum to ‘Strategy for managing both high strength and large ductility in structural materials—sequential nucleation of different deformation modes based on a concept of plaston. Scripta Mater 181:35–42; SMM 13102, Scripta Mater 196:113755])

#refitem([99], [Tsuji N, Saito Y, Lee SH, Minamino Y (2003) Adv Eng Mater 5:338–344])

#refitem([100], [Uchic MD, Dimiduk DM, Florando JN, Nix WD (2004) Science 305:986–989])

#refitem([101], [Uchic MD, Shade PA, Dimiduk DM (2009) Annu Rev Mater Res 39:361–386])

#refitem([102], [Umemoto M, Owen WS (1974) Metall Trans 5:2041–2046])

#refitem([103], [Venables JA (1961) Deformation twinning in face-centered-cubic metals. Philos Mag 6:396–397])

#refitem([104], [Wagoner RH, Chenot JL (1997) Fundamentals of metal formong. Wiley, New York])

#refitem([105], [Wang Y, Chen M, Zhou F, Ma E (2002) Nature 419:912])

#refitem([106], [Wei Y, Li Y, Zhu L, Liu Y, Lei X, Wang G, Wu Y, Mi Z, Liu J, Wang H, Gao H (2014) Nat Comm 5:3580])

#refitem([107], [Wu X, Jiang P, Chen L, Yuan F, Zhu YT (2014) Proc Natl Acad Sci 111:7197–7201])

#refitem([108], [Wu X, Yang M, Yuan F, Wu G, Wei Y, Huang X, Zhu Y (2015) Proc Natl Acad Sci 112:14501–14505])

#refitem([109], [Yang M, Yan D, Yuan F, Jiang P, Ma E, Wu X (2018) Proc Natl Acad Sci 115:7224–7229])

#refitem([110], [Yoshinaga H, Horiuchi R (1964) Trans JIM 5:14–21])

#refitem([111], [Yoshida S, Bhattacharjee T, Bai Y, Tsuji N (2017) Friction stress and Hall-Petch relationship in CoCrNi equi-atomic medium entropy alloy processed by severe plastic deformation and subsequent annealing. Scripta Mater 134:33–36])

#refitem([112], [Yoshida S, Ikeuchi T, Bhattacharjee T, Bai Y, Shibata A, Tsuji N (2019) Effect of elemental combination on friction stress and Hall-Petch relationship in face-centered cubic high/medium entropy alloys. Acta Mater 171:201–215])

#refitem([113], [Zackay VF, Parker ER, Fahr D, Bush R (1967) Trans ASM 60:252–259])

#refitem([114], [Zhang B, Chong Y, Zheng R, Bai Y, Gholizadeh R, Huang M, Wang D, Sun Q, Wang Y, Tsuji N (2020) Enhanced mechanical properties in beta-Ti alloy aged from recrystallized ultraﬁne beta grains. Mater Des 109017])

#refitem([115], [Zhang J, Beyerlein IJ, Han W (2019) Phys Rev Lett 122:255501])

#refitem([116], [Zhang J, Kishida K, Inui H (2017) Int J Plast 92:45–56])

#refitem([117], [Zhao P, Li J, Wang Y (2013) Int J Plast 40:1–22])

#refitem([118], [Zhao YH, Liao XZ, Cheng S, Ma E, Zhu YT (2006) Adv Mater 18:2280–2283])

#refitem([119], [Zheng RX, Bhattacharjee T, Shibata A, Sasaki T, Hono K, Joshi M, Tsuji N (2017) Simultaneously enhanced strength and ductility of Mg–Zn–Zr–Ca alloy with fully recrystallized ultraﬁne grained structures. Scripta Mater 131:1–5])

#refitem([120], [Zheng RX, Bhattacharjee T, Gao S, Gong W, Shibata A, Sasaki T, Hono K, Tsuji N (2019) Change of deformation mechanisms leading to high strength and large ductility in Mg–Zn–Zr–Ca alloy with fully recrystallized ultraﬁne grained microstructures. Sci Rep 9:11702])

#refitem([121], [Zheng R, Du JP, Gao S, Somekawa H, Ogata S, Tsuji N (2020a) Transition of dominant deformation mode in bulk polycrystalline pure Mg by ultra-grain reﬁnement down to sub-micrometer. Acta Mater 198:35–46])

#refitem([122], [Zheng R, Du JP, Gao S, Somekawa H, Ogata S, Tsuji N (2020b) Transition of dominant deformation mode in bulk polycrystalline pure Mg by ultyra-grain reﬁnement down to sub-micrometer. Acta Mater 198:35–46])

#refitem([123], [Zhu T, Li J (2010) Prog Mater Sci 55:710–757])

#refitem([124], [Zhu T, Li J, Ogata S, Yip S (2009) MRS Bull 34:167–172])

#refitem([125], [Zhu T, Li J, Samanta A, Kim HG, Suresh S (2007) Proc Natl Acad Sci 104:3031–3036])

#refitem([126], [Zhu T, Li J, Samanta A, Leach A, Gall K (2008) Phys Rev Lett 100:025502-1-25504])
