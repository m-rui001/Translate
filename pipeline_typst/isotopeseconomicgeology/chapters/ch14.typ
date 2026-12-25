#import "../template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

#heading(level: 1, outlined: true, bookmarked: true)[第 14 章　铜同位素在矿产勘查中的应用]
#block(width: 100%, above: 0.1em, below: 1.0em)[
  #set par(first-line-indent: 0pt)
  #text(size: 10.2pt, fill: luma(55))[Ryan Mathur、Yun Zhao]
]
#heading(level: 2, outlined: true, bookmarked: true)[摘要]
过去二十年来，与矿床位置和成因相关的铜同位素的使用已大大扩展。矿石、岩石、土壤和水中的同位素值范围大于 10%，为识别和解释复杂的地质过程提供了充足的同位素变化。从勘查的角度来看，水、硫化物和风化岩石中的铜同位素值与深层矿化有关。地下水和地表水在绿色和棕地勘查方面显示出最大的潜力，而铁氧化物和其他相关矿石矿物同位素成分的勘查才刚刚起步。从矿床成因的角度来看，铜同位素作为氧化还原代理，有助于揭示与金属硫化物沉淀相关的岩浆和热液过程。总之，采矿业使用铜同位素方法是理想的，因为它们指向与具有经济利益的金属直接相关的过程，并且应该在从勘查到提取以及采矿后活动的环境监测的矿山寿命的所有阶段中使用。

#heading(level: 2, outlined: true, bookmarked: true)[1 引言]

不同类型地球材料的铜同位素分析是过渡金属同位素地球化学中不断扩展的领域。铜同位素对氧化还原反应高度敏感，迄今为止完成的大多数研究都使用铜同位素比率来追踪和理解涉及电子转移的地球化学反应。其他机制也被认为是同位素变化的原因，例如生物地球化学过程、液-气转变、不同地球化学储层的混合以及与流体-岩石相互作用相关的其他物理化学特征。从矿物勘查的角度来看，矿石、岩石、流体和土壤中的铜同位素特征已被用作引导矿石和了解矿床成因基本方面的手段。

Shields 等人首次报道了地球材料的铜同位素值。 （1965）。误差太大，无法识别这些材料之间的同位素差异。直到 20 世纪 90 年代中期先进的质谱仪器的引入，分析技术才允许更精确和准确的同位素测量。多接收器电感耦合等离子体质谱仪 (MC-ICP-MS) 允许同时测量多种金属同位素，同时增强金属电离，从而产生同位素比值小数点后第四位和第五位的误差（Halliday 等人，1995 年）。这一重大进步导致了金属同位素变化的测量，当同位素分馏原理在 20 世纪 40 年代首次开发时，最初预计这些变化是微不足道的 (Urey 1947)。

铜矿石在最早的铜同位素研究中受到了大部分关注，因为这些材料含有大量铜，并且相对容易纯化以进行同位素分析。文献中很快就发现，铜同位素分馏程度显着，并且大于类似质量的其他同位素系统（铁、镍和锌）。因此，不同分析物中铜的质谱分析和纯化受到了严格的审查，以验证大于 10‰ 的分馏（图 1）。大范围的同位素组成使得能够解释和识别各种不同的地质过程。

#fig("1", [该图显示了不同类型矿床、岩石、水体和土壤的 δ#super[65];Cu 值变化，包括斑岩矿床（Mathur et al. 2009；Wu et al. 2017）、高硫化浅成热液矿床（Duan et al. 2015；Wu et al. 2017）、矽卡岩矿床（Maher and Larson 2007；Wang et al. 2017）、海底热液矿床（Zhu et al. 2000；Rouxel et al. 2004）、与火山相关的块状硫化物（VMS）矿床（Mason et al. 2005；Housh and Çiftçi 2008；Ikehata et al. 2011）、铜镍矿床（Malitch et al. 2014；Ripley et al. 2015；Zhao et al.） al. 2017、2019、2022；Tang 等人，2020）、沉积物层状铜（SSC）矿床（Asael 等人，2007、2009、2012）、脉状矿床（Haest 等人，2009）、来自洋壳的原生铜（Dekov 等人，2013）以及岩石和流体（Mathur 和芬特尔2015）。块状硅酸盐土 (BSE) 的 δ#super[65];Cu 值为 0.06 ± 0.20‰ (2SD) (Liu et al. 2015)], "ch14_fig01.svg", width: 15.40cm)

从低温到高温水-岩石相互作用的几种不同类型的理论和实验论文强调了导致铜同位素分馏的各种机制（Zhu et al. 2002; Ehrlich et al. 2004; Weiss et al. 2004; Mathur et al. 2005; Markl et al. 2006; Seo et al. 2007; Pokrovsky et al. 2008;巴里特里等人，2008；马赫等人，2011；也许铜同位素研究最独特的方面是低温下的氧化还原反应引起迄今为止报道的过渡金属中测量到的一些最大的分馏。

在本章中，我们将概述用于测量铜同位素的技术、铜分馏机制，最重要的是，勘查地质学家如何在岩石、土壤和溶液中使用这些测量结果。具体来说，本章的组织将重点关注两个主题：（1）使用岩石、矿物和水中的铜同位素信号作为矢量，以及（2）使用岩石和矿石中的铜同位素信号作为定义金属来源和追踪成矿过程的手段。这里提出的技术可用于检测和定义含有富铜矿物或铜浓度较高的矿物的系统。本章通过对已发表文献中要点的比较总结，阐明了使用铜同位素分析对在高温到低温地质环境中形成的各种矿床类型和材料进行分析的能力。

#heading(level: 2, outlined: true, bookmarked: true)[2 分析方法]

为了在 MC-ICP-MS 上获得有意义的铜同位素测量，必须从溶液中的所有其他分析物中纯化铜。有几篇论文提供了从复杂化学基质中分离铜的液体离子色谱方案（Marechal 等人，1999；Zhu 等人，2000；Marechal 和 Albarede，2002；Mason 等人，2005；Mathur 等人，2005, 2012a；Chapman 等人，2006；Borrok 等人，2007；Petit 等人，2012 年。 2008；Sossi 等人，2014a，2015）。每篇论文均使用氯化物形式的阴离子交换树脂，并用不同浓度的盐酸洗脱铜。该过程去除了测量过程中可能导致质量偏差或干扰的不需要的离子。

用于分离铜的最常见树脂是 10 ml BioRad 柱中的 BioRad MP-1（大孔 HCl 形式的树脂珠）。该方案使用的大多数色谱柱都是 10 ml BioRad 旋转色谱柱。柱锥形端的长宽比会影响铜的分离。根据溶液的基质，如果铜在一次通过柱后未得到充分纯化，则重复柱程序。该工艺使用相对较大量的超纯酸，并根据树脂上的离子量进行调整。最近，Kidder 等人。 (2020) 证明，在自动离子交换色谱中使用净化阳离子交换柱是高富钠基质的理想选择。

在化学处理过程中回收 90-100% 的铜对于获得有意义的结果至关重要。马雷夏尔等人。 (1999) 首先指出，树脂可以在合成溶液的色谱分离过程中以 2-3‰ 的量级分馏铜。他们指出，与随后从柱中洗脱的 15 毫升铜相比，#super[63];Cu 在前 10 毫升中优先被去除。附着在树脂上的氯化铜的不同结合强度导致洗脱过程中铜的分级。朱等人。 (2000) 和马图尔等人。 (2005) 在天然岩石和矿物基质中发现了相同的关系。

铜浓度为 10% 的铜矿物不需要通过上述离子交换色谱法进行化学纯化。黄铜矿 (CuFeS#sub[2];)、辉铜矿 (Cu#sub[2];S)、铜氧化物（如碳酸铜，如孔雀石和蓝铜矿）和天然铜 (Cuº) 等矿物已被溶解和稀释，用于使用和不使用色谱法的同位素测量，并生成相同的铜同位素值。因此，这些矿物质的测量不需要纯化（Mathur et al. 2005；Zhang et al. 2020；Zhu et al. 2000）。

不同 MC-ICP-MS 系统上铜同位素的仪器设置和测量相对相似。测量是在湿等离子体和干等离子体中以低分辨率模式进行的。溶液浓度范围从干等离子体模式下的 40 ppb 到湿等离子体模式下的 300 ppb。在此设置中，铜同位素电压范围为 2 至 10 V。峰背景空白扣除以及标准品和样品的匹配在 30% 以内可产生可靠且可重复的测量结果。大多数研究在测量过程中不使用除氩气以外的气体。

测量期间的质量偏差校正有两种通用方法。最简单的方法是使用标准-样本-标准包围技术 (SSB)。 NIST 976 是文献中最常用的标准，铜同位素值以相对于 NIST 976 同位素标准的传统千分之一 (‰) 格式表示。第二种方法涉及用 Ni 或 Zn 标准品掺杂样品，并通过 Marechal 等人提出的指数定律校正质量偏差。 （1999）。由于铜只有两种同位素，因此无法添加相同的元素尖峰来解决质量偏差，并且无法识别自然样品中或铜同位素测量过程中的质量依赖性。为了使该方法发挥作用，添加的元素标准必须在等离子体中以与铜几乎相同的方式电离。使用这些技术报告的测量误差较小（SSB 为 ± 0.12 ‰，而掺杂为 ± 0.06 ‰，2σ）。刘等人。 (2014a) 建立了一种结合使用 SSB 和 Zn 掺杂的方法，其外部重现性优于 ± 0.05‰ (2σ)。 Sullivan 等人报道的掺杂样品的最佳准确度和精确度是使用葱。 （2020；Yang 等人（2019），误差约为 0.03 ‰。

分析的误差估计已通过多种方式进行评估。与分析的样品相比，与背景/空白铜相关的误差是最小的，并且不被认为是大的误差源。仪器测量误差也不是，与铜同位素比值测量相关的计数统计数据通常位于测量值的小数点后第四至第五位。测量的可重复性是通过比较整个程序重复、在一个会话中多次测量解决方案以及在整个会话期间监测 NIST 标准的变化来评估的（在这种方法中，该标准与会话中最接近的另一个标准放在一起）。在这三种技术中，所报告样本的最大错误是整个过程中标准的变化（Liu et al. 2014a）。

#heading(level: 3, outlined: true, bookmarked: true)[2.1 Cu 同位素分馏因素、实验工作和现场研究的证据]

不同体系中Cu同位素分馏因子对于Cu同位素追踪复杂地质过程的应用具有重要意义。高温实验结果表明，水相流体与硅酸盐之间的Cu同位素分馏因子受流体（例如CuCl（H#sub[2];O）、CuCl#super[2–];和CuCl#sub[3];#super[2−];）和硅酸盐熔体（CuO#sub[1/2];）中Cu形态的控制，Δ#super[65];Cu#sub[fluid-melt];范围为0.08±0.01‰到0.69 ± 0.02‰（Guo 等人，2020）。在 400–450 ℃ 下，液体和蒸汽之间的分馏因子 (Δ#super[65];Cu #sub[liquid–vapour];) 估计为 0.10 ± 0.07‰ (Rempel et al. 2012)。实验确定的硫化物熔体和硅酸盐岩浆之间的铜同位素分馏因子受硫化物中镍含量的控制，高镍（\~25 wt%，Δ#super[65];Cu#sub[sulfide melt-magma]; = \~ -0.1‰；）比低镍硫化物的分馏要小\[0.1至1.2 wt%，Δ#super[65];Cu#sub[sulfide melt-magma]; = 0.77 × 10#super[6];/T#super[2]; – 4.46 × 10#super[12];/T#super[4];，其中 T 的单位为 °K (Xia et al. 2019)\]。在 Savage 等人的实验工作中。 (2015)，相对于块状铜，硫化物相还优先结合轻铜同位素 (Δ#super[65];Cu#sub[sulfide melt-bulk Cu]; = \~ -0.1‰)。基于图拉尔根岩浆镍铜矿床块状硫化物矿石的数值瑞利分馏模型表明，Δ#super[65];Cu#sub[residual sulfide melt–MSS]; 约为 1.0011（Zhao 等人，2019）。最后，Ni 等人。 (2021) 通过使用激光蒸发证明，由于铜在超高温过程中具有挥发性，大的铜分馏因子会导致行星过程中 10% 的分馏。

对于较低温度的应用，铜同位素分馏因子已针对氧化还原、相变、吸附和其他机制进行了详细定义。硫化铜矿物的氧化溶解导致较重的同位素集中在水相中，正如多篇文章中指出的那样（Zhu et al. 2000, 2002；Marechal and Albarede 2002；Ehrlich et al. 2004；Mathur et al. 2005；Markl et al. 2006；Asael et al. 2007；Fernandez and Borrok） 2009）。 Sherman（2013）提供了详细的理论论证，证明了用瑞利蒸馏模型建模的动力学如何解释表生硫化物中测量的值。缺乏电子转移不会引起几乎与 Plumhoff 等人的氧化铜风化实验中看到的相同程度的铜同位素分馏。 （2021）。人们对与土壤和环境地球化学相关的生物和吸附机制进行了详细研究，其中与硫化物氧化还原反应相比，铜可以以相对较小的程度分馏（Pokrovsky 等人，2008；Bigalke 等人，2009、2010、2011；Weinstein 等人，2011；Liu 等人，2014b；Fekiacova 等人，2015； Babcsányi 等人，2016 年；Guinoiseau 等人，2017 年；Mihaljevič 等人，2018 年。这些研究清楚地表明了铜同位素分馏的各种机制如何在关键区域的低温相互作用特征中协同运作。

#heading(level: 3, outlined: true, bookmarked: true)[2.2 用作矢量和源信息的铜同位素]

#heading(level: 4, outlined: true, bookmarked: true)[2.2.1 矿物中的铜同位素特征]

多项研究已使用铜同位素组成来评估横向和垂直变化，作为使用铜同位素值作为追踪隐伏矿体的矢量的手段。该矢量是通过在地图上或横截面内绘制同位素值来开发的，以通过数据的轮廓来推断模式。这些研究大部分是在高温下运行的矿化系统上进行的。在这里，我们将总结这些具有经济意义的矿床中铜同位素值如何以及为何变化的发现和影响。

与硫化物矿化有关的最高温度系统是镁铁质-超镁铁质侵入体和伴生矿床。在一大套橄榄岩、玄武岩和俯冲相关的安山岩和英安岩中，地幔部分熔融和岩浆分异过程中铜同位素分馏作用不显着，块状硅酸盐地球（BSE）的平均δ#super[65];Cu值约为0.06‰（Liu等，2015；Savage等，2015；Huang等，2016）。然而，涉及地壳物质回收的地幔交代作用强烈分馏铜同位素，δ#super[65];Cu值范围很广，从−0.64‰到+1.82‰（Liu et al. 2015）。看来，地幔源区再循环地壳物质的加入会导致地幔源区出现明显的Cu同位素异质性。地幔部分熔融产生的岩浆预计会继承其来源的铜同位素组成。

最近的研究表明，岩浆镍铜矿床的形成过程中涉及显着的铜同位素分馏（δ#super[65];Cu值约为4‰）（图2；Malitch等人，2014；Ripley等人，2015；Zhao等人，2017，2019，2022；Brzozowski等人，2020；Tang等人，2020）。许多因素被用来解释这些矿床中铜同位素的巨大变化（δ#super[65];Cu值约为4‰），包括多个地幔源、不同程度的地幔熔化、不同的岩浆过程、地壳污染、R因子和/或氧化还原反应（Malitch等，2014；Ripley等，2015；Zhao等，2017，2019；Brzozowski等，2019）。 2020；唐等人，2020）。岩浆镍铜矿床的生成经历了一系列阶段：（1）地幔熔融； (2)岩浆上升； (3)硫化物熔体与硅酸盐熔体的分离及硫化物富集； (4) 硅酸盐矿物结晶和分离硫化物熔体中可能的内部分馏（Barnes 和 Lightfoot 2005；Naldrett 2010）。马利奇等人。 (2014) 断言，在诺里尔斯克矿床区域观察到的铜同位素变化可能是由于多次岩浆过程、不同的岩浆脉冲或外部来源对铜的同化造成的。苏必利尔湖地区片状矿化和导管状矿化之间 δ#super[65];Cu 值的明显差异可能是由地幔源、不同程度的熔融、硫化物滞留和硫化物液体分馏引起的(Ripley et al., 2015)。由于诺里尔斯克地区和苏必利尔湖地区的镁铁质-超镁铁质岩体位于不同的位置，围岩也不同，因此很难精确评估导致铜同位素组成显着变化的因素的贡献。赵等人。 (2017 2019) 报道了中国图拉尔根镍铜矿床的系统铜和铁同位素研究。在该矿床中，观察到δ#super[65];Cu值\>2‰的变化，并且排除了地壳污染、热液叠印、扩散、地幔源或岩浆过程的潜在影响(Zhao等，2017，2019)。基于黄铜矿δ#super[65];Cu和δ#super[56];Fe值之间的负相关性以及黄铜矿δ#super[65];Cu值和全岩δ#super[56];Fe值之间的正相关性，氧化还原反应预计是控制岩浆Ni-Cu成矿系统中Cu同位素分异的主要因素(Zhao等，2017，2019)。然而，唐等人。 (2020)提出，喀拉通克和白石泉矿床的铜同位素比值与岩体/矿体形状、矿体中样品的位置、岩相或矿化类型没有相关性。这些矿床中铜同位素组成的巨大变化归因于地幔源区和相关岩浆的部分熔融程度（Tang et al. 2020）。

#fig("2", [各种类型玄武岩的铜同位素组成直方图（Liu et al. 2015），以及苏必利尔湖地区的岩浆镍铜矿床（Ripley et al. 2015）、诺里尔斯克省（Malitch et al. 2014）、东部辉长岩（Brzozowski et al. 2020）、图拉尔根矿床（Zhao et al. 2014）的岩浆镍铜矿床（Zhao et al. 2014）。 2017、2019）以及喀拉通克和白石泉矿床（Tang 等人，2020）。块状硅酸盐土 (BSE) 的 δ#super[65];Cu 值为 0.06 ± 0.20 ‰ (2SD) (Liu et al. 2015)], "ch14_fig02.jpg", width: 12.04cm)

尽管有关镁铁质-超镁铁质侵入体中铜同位素分馏过程的争论需要在进一步的研究中得到解决，但铜同位素为矿物勘查提供了新的思路。马利奇等人。 (2014) 显示了从远端矿化（Kharaelakh 矿床）和 Talnakh 矿点的铜同位素值较低到 Noril’sk-1 侵入体附近铜同位素值较高的过程。诺里尔斯克地区单个侵入体的硫和铜同位素组成的负相关性可能是判断镍-铜-铂族元素硫化物矿床潜力的有用指标（Malitch 等，2014）。尽管应仔细评估来自外部来源的铜同化，但浸染状片状矿化和管道式矿化中的硫化物之间铜同位素组成的明显差异可能表明不同类型的矿化（Ripley等人，2015）。赵等人。 (2017) 报告了图拉尔根矿床中的铜同位素组成，并指出系统的近端部分比远端样品倾向于富集轻铜同位素。赵等人。 (2019)进一步结合PGE元素对Cu同位素变化进行建模，得出硫化物偏析富集轻Cu同位素的结论，这与高温实验工作一致(Xia et al. 2019)。数值计算还表明，单硫化物固溶体（MSS）和演化的硫化物熔体之间发生了显着的铜同位素分馏，重铜同位素更倾向于演化液体而不是MSS（图3；Zhao等人，2019）。考虑到 Ni 和 IPGE 优先掺入 MSS，而 Cu、Ni 和 PPGE 往往富集在演化的硫化物熔体中（例如，Li 等，1996；Barnes 和 Lightfoot，2005；Naldrett，2010、2011），Zhao 等人。 (2019)提出，含有轻铜同位素的镁铁质-超镁铁质侵入体可能是镍和铂族元素矿化的有利宿主，而δ#super[65];Cu值升高可能表明铜、镍、铂、钯和金的富集(图3)。我们注意到白石泉矿床的铜同位素比喀拉通克矿床稍重（Tang et al. 2020），这可能与不同的成矿过程有关。需要做进一步的工作来阐明如何使用铜同位素作为不同镁铁质-超镁铁质侵入体中矿物勘查的载体。

#figc("3", [图拉尔根岩浆镍铜矿床铜同位素分馏示意图（根据Zhao等人，2019修改）], {
  canvas({
// 图 14.3  岩浆演化过程中硫化物熔体不混溶分离与 Cu 同位素分馏示意（重绘，中文标注）
let ink = rgb("#263238")
let green = rgb("#6aa84f")
let green2 = rgb("#8fc96f")
let olive = rgb("#9a9a4f")
let yellow = rgb("#e8d96b")
let orange = rgb("#e69138")
let brown = rgb("#b45f06")
let red = rgb("#b03a2e")
let blue = rgb("#2e6fa8")

// 地幔源
draw.line((-5.45, -3.45), (-3.85, -3.45), (-3.55, -2.45), (-3.95, -1.75), (-5.25, -1.65), (-5.65, -2.45), close: true, fill: green, stroke: 0.5pt + rgb("#3b6d2f"))
draw.content((-4.65, -2.55), text(size: 8.2pt, fill: white)[地幔源], anchor: "center")
draw.content((-4.65, -3.03), text(size: 6.2pt, fill: white)[δ⁶⁵Cu = 0.06 ± 0.20‰], anchor: "center")
// 原生岩浆通道
draw.line((-4.95, -1.65), (-4.05, -0.75), (-2.85, -0.35), (-2.15, 0.2), (-1.68, 1.0), (-1.2, 1.42), (-0.72, 1.12), (-1.25, 0.38), (-1.95, -0.55), (-3.05, -1.15), (-4.15, -1.78), close: true, fill: green2, stroke: 0.5pt + olive)
draw.content((-3.45, -0.25), text(size: 7.5pt, fill: ink)[原生岩浆], anchor: "center")
draw.content((-3.4, -0.72), text(size: 6.3pt, fill: ink)[δ⁶⁵Cu = 0.06 ± 0.20‰], anchor: "center")
// 演化岩浆房
draw.line((-2.2, 0.95), (-2.0, 1.75), (-1.35, 2.45), (-0.25, 2.85), (1.1, 2.9), (2.35, 2.55), (3.15, 1.9), (3.35, 1.05), (2.95, 0.28), (1.95, -0.15), (0.55, -0.2), (-0.7, 0.12), (-1.65, 0.5), close: true, fill: yellow, stroke: 0.55pt + olive)
draw.content((0.6, 2.12), text(size: 7.9pt, fill: ink)[演化岩浆], anchor: "center")
draw.content((0.55, 1.68), text(size: 6.5pt, fill: ink)[δ⁶⁵Cu = 0.08 ± 0.05‰], anchor: "center")
// 不混溶硫化物液滴
let drops = ((-1.05, 1.25, 0.09), (-0.55, 0.98, 0.10), (0.02, 1.22, 0.07), (0.45, 0.82, 0.09), (0.95, 0.58, 0.08), (1.5, 0.9, 0.10), (2.05, 1.18, 0.07), (2.55, 0.82, 0.09), (2.2, 0.35, 0.10), (1.45, 0.15, 0.08), (0.72, 0.1, 0.09), (-0.08, 0.25, 0.08), (-0.65, 0.52, 0.09), (1.75, 1.95, 0.06), (0.28, 2.1, 0.07))
for (x, y, r) in drops {
  draw.circle((x, y), radius: r, fill: orange, stroke: 0.35pt + brown)
}
// 富 Fe 硫化物熔体（MSS）
draw.line((-1.65, 0.28), (-0.55, -0.02), (0.3, 0.02), (0.72, -0.32), (0.28, -0.72), (-0.5, -0.88), (-1.28, -0.62), (-1.72, -0.18), close: true, fill: brown, stroke: 0.45pt + rgb("#7a4a08"))
draw.content((-0.5, -0.42), text(size: 6.7pt, fill: white)[富 Fe 硫化物熔体], anchor: "center")
draw.content((-0.5, -0.72), text(size: 6.5pt, fill: white)[MSS], anchor: "center")
// 富 Cu 硫化物熔体
draw.line((1.12, 0.15), (1.82, -0.05), (2.55, 0.02), (2.92, -0.35), (2.68, -0.78), (1.92, -0.92), (1.25, -0.62), (0.95, -0.22), close: true, fill: rgb("#f6b26b"), stroke: 0.45pt + brown)
draw.content((1.95, -0.4), text(size: 6.7pt, fill: ink)[富 Cu 硫化物熔体], anchor: "center")
// 分离的硫化物小滴团
draw.circle((4.35, -1.25), radius: 0.4, fill: rgb("#f7dcb4"), stroke: 0.4pt + brown)
for (dx, dy) in ((-0.14, 0.1), (0.11, 0.14), (0.02, -0.1), (-0.17, -0.13), (0.19, -0.11), (0.0, 0.0)) {
  draw.circle((4.35 + dx, -1.25 + dy), radius: 0.065, fill: orange, stroke: 0.3pt + brown)
}
// 左上角小插图：氧逸度升高
draw.rect((-5.65, 1.55), (-3.65, 3.45), fill: rgb("#f5f7fa"), stroke: 0.4pt + luma(150), radius: 0.05)
draw.circle((-5.0, 2.55), radius: 0.38, fill: rgb("#6d9eeb"), stroke: 0.35pt + ink)
draw.circle((-4.3, 2.55), radius: 0.38, fill: rgb("#5b8bd4"), stroke: 0.35pt + ink)
for (x, y) in ((-5.12, 2.68), (-4.9, 2.42), (-4.15, 2.68), (-4.38, 2.42), (-4.25, 2.72)) {
  draw.circle((x, y), radius: 0.06, fill: yellow, stroke: 0.25pt + brown)
}
draw.line((-5.45, 3.12), (-4.1, 3.12), stroke: 0.6pt + red, mark: (end: "stealth", scale: 0.30))
draw.content((-4.65, 3.32), text(size: 5.7pt, fill: red)[氧逸度升高], anchor: "center")
draw.content((-4.6, 1.08), text(size: 6.4pt, fill: ink)[原生岩浆上升], anchor: "center")
draw.line((-4.15, 0.82), (-3.78, 0.48), stroke: 0.55pt + ink, mark: (end: "stealth", scale: 0.28))
// 顶部标题
draw.content((0.75, 4.15), text(size: 8.1pt, fill: blue, weight: "bold")[硫化物熔体从硅酸盐岩浆中不混溶分离], anchor: "center")
// 下方标注与引线
draw.line((-0.45, -0.95), (-0.45, -1.18), stroke: 0.45pt + ink)
draw.content((-0.9, -1.42), text(size: 6.5pt, fill: ink)[富 Fe 硫化物熔体（MSS）], anchor: "west")
draw.content((-0.9, -1.82), text(size: 6.3pt, fill: ink)[δ⁶⁵Cu = −0.42 ± 0.11‰], anchor: "west")
draw.line((1.95, -1.0), (1.95, -1.22), stroke: 0.45pt + ink)
draw.content((1.3, -1.46), text(size: 6.5pt, fill: ink)[富 Cu 硫化物熔体], anchor: "west")
draw.content((1.3, -1.86), text(size: 6.3pt, fill: ink)[δ⁶⁵Cu = 0.50 ± 0.02‰], anchor: "west")
// 分离硫化物说明
draw.content((4.4, -0.62), text(size: 6.2pt, fill: ink)[分离硫化物内部的分馏], anchor: "center")
draw.content((4.4, -1.98), text(size: 6.4pt, fill: ink)[分离的硫化物], anchor: "center")
draw.content((4.4, -2.36), text(size: 6.2pt, fill: ink)[δ⁶⁵Cu = −0.54 ± 0.41‰], anchor: "center")
draw.content((4.65, -3.45), text(size: 6.2pt, fill: ink)[不按比例], anchor: "center")
  })
}, width: 90%)

也许铜同位素研究最多的矿化系统是斑岩铜和热液相关的矿化，例如夕卡岩和浅成热液金矿床。图 4 显示了斑岩铜矿床黄铜矿中记录的一般模式。与高温蚀变硅酸盐矿物（如黑云母和钾长石）相关的系统核心中的黄铜矿具有较低的铜同位素值，集中在 0‰ 左右（Mathur 等人，2009、2010、2018；Mirnejad 等人，2010；Wall 等人，2010；Braxton 和 Mathur，2011；Asadi 等人，2015；格雷厄姆等人，2004；李等人，2016；格雷戈里和马图尔，2017。相比之下，来自系统远端部分的与较低温度蚀变硅酸盐矿物（如千枚岩和高岭石）相关的黄铜矿具有较高的铜同位素值。其他富含铜的矿物，如斑铜矿，也表现出与黄铜矿类似的模式（Dendas 2011）。

#fig("4", [铜同位素值显示了与斑岩岩侵入相关的网状结构和夕卡岩中近端和远端位置的模式。], "ch14_fig04.jpg", width: 15.40cm)

矽卡岩显示出相反的模式，其中在系统的核心中发现较高的铜同位素值，而在系统的外部部分中发现较低的值（Maher 等人，2003 年；Larson 等人，2003 年；Yao 等人，2016 年）。这种反比关系很可能与从热液中形成铜矿物的过程中分馏铜的机制有关。实验研究表明，与流体-蒸汽分离相关的 pH、fO#sub[2]; 和盐度控制铜物质进入气相（Maher 等人（2011）。因此，这两个系统之间的分馏模式差异可能与不同配体的金属传输有关。例如，CuCl 物质在与硅酸盐岩石中的斑岩铜矿床相关的酸性流体中形成，而 CuCO 物质在与夕卡岩矿化相关的缓冲反应中形成。不同的键Seo 等人 (2007) 提供了与不同键强度计算相关的理论计算，预测了该系统中可能发生的同位素变化。

浅成热液金矿床表现出与斑岩铜矿床类似的模式（Duan 等人，2016 年），这些系统中的富金矿石的值也集中在 0‰ 左右（Saunders 等人，2015 年；Mathur 等人，2012b）。有趣的是，矿床核心价值较低、边缘价值较高的模式与斑岩铜矿床相同。如果斑岩铜矿床与深部浅成热液系统有关，则系统核心的同位素值应高于斑岩铜矿的同位素值，而不是相同。迄今为止，仅在 Yanacocha 进行了浅成热液系统下斑岩铜矿床的铜同位素测定（Condon 等人，2012 年）。在亚纳科查，黄铜矿中的铜同位素值在斑岩最深处最低，到浅成热液系统底部则升高。浅成热液系统底部的黄铜矿和辉铜矿两个值返回0‰，然后到浅成热液系统的外部值变得更高。这些初步数据表明，这两个热液系统是独特的，与同一热液事件无关。

火山成因块状硫化物在高温热液系统中表现出最大范围的铜同位素变化。鲁克塞尔等人。 (2004) 提出了来自大西洋中部活跃 VMS 站点的值，并报告铜同位素值范围高达 3‰，这归因于铜的返工和后期动员。伯肯博斯等人。 （2015）发现太平洋现代 VMS 的变化较小，并指出液体蒸气分配可以解释分馏，因为从烟囱排放的蒸气富含金属。古代 VMS 系统在系统的块状矿石中并未显示出如此多的铜同位素变化，其值在 1‰ 左右。这些研究没有发现块状硫化物中铜同位素的简单、系统的空间变化（Ikehata 等人，2011 年；Mason 等人，2005 年）。

沉积铜矿床和表生铜矿床等较低温度系统表现出比 PCD 和 LMI 大得多的铜同位素变化。对铜同位素数据的解释涉及了解与较低温度下铜迁移相关的氧化还原反应。对于沉积铜矿床，Kuperschifer 等经典矿床（Asael 等人，2007、2009、2012；Pękala 等人，2011）和刚果民主共和国沉积铜矿床（Haest 等人，2009）在硫化物和氧化物矿物中具有铜同位素值，可追踪氧化还原反应并反映这些系统中的流体路径（图 5）。从美国密歇根州大量存在的原生铜矿床（Bornhorst 和 Mathur，2017）和巴西原生铜矿床（Baggio 等，2018）中的原生铜铜同位素值可以得出类似的结论。 Luczaj 和 Huang（2018）指出，美国中部 MVT 矿石中几乎没有铜同位素分馏，并指出缺乏氧化还原反应是造成这种均质性的原因。

#fig("5", [沉积铜矿床中的铜同位素变化。], "ch14_fig05.svg", width: 11.12cm)

铜同位素分馏在与表生过程相关的最低温度沉积物中达到最大。浸出区硫化物矿物和残留铁氧化物的铜同位素值范围为 − 10 ‰ 至 + 15 ‰。浸出盖矿物中铜同位素值较低与富集区铜同位素值较高的一般关系表明，与地下水位迁移相关的氧化是造成这种模式的原因。多项研究表明，矿石和浸盖矿物中铜同位素值的使用可用于评估风化程度（Mathur 等人，2005 年、2009 年、2010 年；Mirnejad 等人，2010 年；Asadi 等人，2015 年）。

以下两篇文章提供了在表生矿床勘查中使用铜同位素的具体示例。 Braxton 和 Mathur（2011）提供了一个很好的例子，说明如何利用浸出盖矿物中的铜同位素值来识别先前富集事件的多个风化步骤的存在。他们证明，浸出盖铁氧化物中较高的铜同位素值与深度较高的铜浓度相关。同样重要的是，他们指出辉铜矿的铜同位素值随水文地质梯度变化而变化，从而指出了矿化流体的流动路径。 Braxton 和 Mathur (2014) 表明，在覆盖有氧化铁但地表没有矿化的区域，氧化铁矿物的铜同位素矢量到地下表生辉铜矿已被风化和浓缩的区域。两项研究都指出了使用表面铁氧化物中铜同位素值的价值，这些值丰富且可用于识别埋藏勘查目标。

鉴于较低的温度过程会导致更大程度的分馏，再加上铜同位素的氧化还原敏感性，Mathur 等人。 (2018) 认识到辉铜矿的铜同位素特征可用于追踪其起源。许多矿床中表生过程的影响或叠加使得辉铜矿起源过程的识别变得神秘。这些作者认为（如图6所示）辉铜矿中较低的铜同位素值源自形成沉积铜矿床辉铜矿的氯化铜络合物，而表生辉铜矿具有较高的铜同位素值，因为它是在氧化环境中形成的。岩浆辉铜矿的值徘徊在 0‰ 左右，因为在较高温度下发生的分馏程度较小（图 6）。

#fig("6", [通过辉铜矿的铜同位素分析推断辉铜矿形成的起源。铜同位素组成与辉铜矿形成相关的不同遗传过程有关。], "ch14_fig06.svg", width: 15.40cm)

#fig("7", [如果矿物的起始铜同位素组成受到限制，则显示水的铜同位素组成的图表可用于推断铜矿物风化的类型。], "ch14_fig07.svg", width: 13.98cm)

#heading(level: 4, outlined: true, bookmarked: true)[2.2.2 岩石中的铜同位素特征]

岩石与矿石的关系尚未得到详细探讨。这些研究的主要目的是以某种方式将铜矿化与源材料联系起来的方法。在火成岩、变质岩和沉积岩中发现的铜同位素组成变化不大，铜同位素值的范围与0±1‰高温下形成的黄铜矿相似（Chapman等人，2004年；Sossi等人，2015年；Fru等人，2016年；Wang等人，2019年；Liu等人，2019年， 2014a；黄等人，2018；郑等人。 (2019) 提出了第一个论点，将在西藏 PCD 相关岩石中发现的较高铜同位素值联系起来。他们的论点集中在稍重（大约+0.3‰）的中间火成岩的几个值上，他们认为较高的特征源自风化铜，风化铜是由俯冲物质输运的同位素较重的铜。在另一份贡献中，Wang 等人。 (2019)指出非经济型硫化物矿床中的弧火山岩和硫化物具有相似性。这表明矿石和岩石可能具有相似的特征并可用于追踪金属。

目前还没有系统的研究将地幔和交代地幔与富含金属并从地幔通过下地壳输送到上地壳的岩浆的成因联系起来。多项研究表明，交代地幔（Liu et al. 2015；Zweifelhofer et al. 2018）可能具有高度可变的铜同位素值，因此岩浆的起点并不均匀。使岩石形成过程中可能改变铜同位素值的过程变得复杂的是，上升过程中任何时刻的硫化物分离都可能极大地影响火成岩中发现的铜同位素比率。目前，火成岩中铜同位素值的确切含义尚不清楚，需要进行更多研究来进一步解释和理解与地表矿石相关的岩石中测量的值。 Höhn 等人的一项研究。 (2017) 提供了来自变质矿床的黄铁矿中铜同位素的变化，产生了狭窄的 δ#super[65];Cu 范围 - 0.26 至 0.36‰。因此，铜如何移动以及在地幔和变质岩中发生的情况仍然值得更多关注，以解决如何解释这些岩石中的铜同位素值。

沉积岩中已记录到稍大的同位素变化。同样，变化约为 1‰，迄今为止还没有研究将沉积岩铜同位素特征与矿石直接联系起来。虽然Chi Fru等人。 （2016）使用铜同位素特征作为氧化还原信号，标志着太古代大氧化事件的开始，迄今为止，文献中还没有许多其他在沉积系统中的应用。尽管如此，在具有残余铜同位素比的沉积岩中寻找古流体路径的应用在寻找和理解沉积铜和石油系统方面具有潜力。

#heading(level: 4, outlined: true, bookmarked: true)[2.2.3 水和土壤中的铜同位素特征]

水中的铜同位素值具有最大的勘查潜力，因为由于水岩相互作用，水可以对地下进行采样。从地下水中获取同位素信息比从钻芯样本中获取数据要便宜得多。重要的是，由于硫化物-水相互作用而溶解铜的水显示出独特的铜同位素特征。这是因为 #super[65];Cu 由于键能而有利于铜的氧化（Mathur 等人，2005 年；Pokrovsky 等人，2008 年；Ehrlich 等人，2004 年；Wall 等人，2011 年）。因此，氧化产物（在本例中为溶液）相对富含 #super[65];Cu。例如，现代河流和海洋的铜同位素值为 1.1 ± 0.3 ‰ (2σ)（Bermin 等人，2006 年；Vance 等人，2008 年、2016 年；Little 等人，2014 年），从硫化铜浸出中提取的铜同位素值为 1.2 ± 0.3 ‰ (2σ)（Mathur 等人，2005 年， 2012a，2014；Kimball 等，2009；Mathur 和 Fantle，2015）。动力学过程显然对反应程度和硫化物溶解速率起着重要作用，这控制了关键区域的铜同位素分馏。

自然界中的一个例子是阿拉斯加卵石矿床的案例研究。这项研究表明，从 0.5% 铜品位等值线（通过广泛钻探定义）内的渗漏中收集的水的铜同位素值（2.6±1.0‰，2σ）明显高于从该区域之外的渗漏中提取的水（Mathur 等，2013）。该矿床0.5%铜的分布范围距矿化中心1.5公里以内，两个矿化带的铜同位素组成相似。基德等人。 (2021) 表明，PCD 和外来铜矿化附近的地下水中也存在相同的模式。

重要的是，这些水域比周围水域重约 1.5‰。研究表明，黄铜矿浸出后产生的水比浸出的黄铜矿重 1.5‰（Mathur 等人，2005 年；Kimball 等人，2009 年；Borrok 等人，2008 年）。其他硫化铜矿物的浸出也会导致水中铜同位素组成相对不同。例如，辉铜矿的风化导致水比浸出的辉铜矿重3‰。因此，通过估计矿石的起始铜同位素组成，流体的铜同位素组成不仅表明硫化铜的风化，而且还可以解释向溶液提供铜的矿物类型（Mathur 等，2014）。

地表流体的铜同位素组成也可能因多种类型的其他地球化学过程而变得复杂。例如，水与土壤和生物材料的相互作用会影响流体的铜同位素组成。在解释水的铜同位素值时，还应考虑粘土对流体铜同位素组成的生物和矿物学影响的广泛研究（Pokrovsky 等人，2008 年；Bigalke 等人，2009 年、2011 年；Weinstein 等人，2011 年；Liu 等人，2014b；Fekiacova 等人，2015 年；Babcsányi 等人，2015 年）。 2016；吉诺瓦索等人，2017）。 Kusonwiriyawong 等人报告称，洪泛平原上流体和土壤的铜同位素组成的实时变化表明铜同位素值每天发生 0.5‰ 的变化。 （2017）。这些研究表明，其他过程也可能影响天然水中的铜同位素信号，但是这些过程都没有以与硫化铜氧化相同的方向和幅度对铜进行分馏。例如，在低温下，没有生物、吸附或温度相关过程产生+3‰的同位素位移。

利用土壤进行深层矿化尚未受到太多关注。关于铜同位素和土壤的各种研究集中在如何利用铜同位素信号来追踪金属污染（Sivry et al. 2008；Bigalke et al. 2010；Li et al. 2016；Song et al. 2016；Blotevogel et al. 2018；Mihaljevič et al. 2018）。在土壤中使用铜同位素特征确实存在一些希望，正如 Mathur 等人 (2012a, b) 指出的那样，含硫化物的土壤的风化会产生与淋盖环境中类似的铜同位素特征垂直剖面。然而，需要更多的研究来明确确定土壤中铜同位素值在矿产勘查中的潜力。

#heading(level: 2, outlined: true, bookmarked: true)[3 结论]

矿石和水中的铜同位素分馏具有作为矿床载体的潜力。使用该技术的最大限制是矢量可以指出硫化铜矿化的存在，但不能清楚地用于指示系统中存在的铜的量。与其他地球物理和地球化学证据结合使用，获得的铜同位素数据显然为勘查地质学家提供了有价值的信息。对土壤和岩石的铜同位素组成的进一步研究将有助于我们进一步了解如何使用这些材料来寻找矿石系统。

除了勘查向量之外，上面总结的铜同位素证据表明，该分析提供了一种量化风化程度、高温和低温系统中不同类型金属传输以及所有类型地球化学反应中电子转移的方法。从这个角度来看，使用的数据显然为矿床成因模型增加了价值，并且能够捕获以前未量化和/或识别的反应动力学和动力学。

#heading(level: 2, outlined: true, bookmarked: true)[参考文献]
#block(width: 100%, above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt)
  #bibitem(1, [Asadi S, Mathur R, Moore F, Zarasvandi A (2015) Copper isotope fractionation in the Meiduk porphyry copper deposit, Northwest of Kerman Cenozoic magmatic arc, Iran. Terra Nova 27:36–41])
  #bibitem(2, [Asael D, Matthews A, Bar-Matthews M, Halicz L (2007) Copper isotope fractionation in sedimentary copper mineralization (Timna Valley, Israel). Chem Geol 243:238–254])
  #bibitem(3, [Asael D, Matthews A, Oszczepalski S, Bar-Matthews M, Halicz L (2009) Fluid speciation controls of low temperature copper isotope fractionation applied to the Kupferschiefer and Timna ore deposits. Chem Geol 262:147–158])
  #bibitem(4, [Asael D, Matthews A, Bar-Matthews M, Harlavan Y, Segal I (2012) Tracking redox controls and sources of sedimentary mineralization using copper and lead isotopes. Chem Geol 310–311:23–35])
  #bibitem(5, [Babcsányi I, Chabaux F, Granet M, Meite F, Payraudeau S, Duplay J, Imfeld G (2016) Copper in soil fractions and runoff in a vineyard catchment: Insights from copper stable isotopes. Sci Total Environ 557–558:154–162])
  #bibitem(6, [Baggio SB, Hartmann LA, Lazarov M, Massonne H-J, Opitz J, Theye T, Viefhaus T (2018) Origin of native copper in the Paraná volcanic province, Brazil, integrating Cu stable isotopes in a multi-analytical approach. Mineral Deposita 53:417–434])
  #bibitem(7, [Balistrieri LS, Borrok DM, Wanty RB, Ridley WI (2008) Fractionation of Cu and Zn isotopes during adsorption onto amorphous Fe(III) oxyhydroxide: experimental mixing of acid rock drainage and ambient river water. Geochim Cosmochim Acta 72:311–328])
  #bibitem(8, [Barnes S-J, Lightfoot PC (2005) Formation of magmatic nickel-sulfide ore deposits and processses affecting their copper and platinum-group element contents. Econ Geol 100th Anniv Vol 100:179–213])
  #bibitem(9, [Berkenbosch HA, de Ronde CEJ, Paul BT, Gemmell JB (2015) Characteristics of Cu isotopes from chalcopyrite-rich black smoker chimneys at Brothers volcano, Kermadec arc, and Niuatahi volcano, Lau basin. Mineral Deposita 50:811–824. https:\/\/doi.org/10.1007/s00126-014-0571-y])
  #bibitem(10, [Bermin J, Vance D, Archer C, Statham PJ (2006) The determination of the isotopic composition of Cu and Zn in sea water. Chem Geol 226:280–297])
  #bibitem(11, [Bigalke M, Weyer S, Wilcke W (2009) Stable copper isotopes: a novel tool to trace copper behavior in hydromorphic soils. Soil Sci Soc Am J 74:60–73. https:\/\/doi.org/10.2136/sssaj2008.0377])
  #bibitem(12, [Bigalke M, Weyer S, Kobza J, Wilcke W (2010) Stable Cu and Zn isotope ratios as tracers of sources and transport of Cu and Zn in contaminated soil. Geochim Cosmochim Acta 74:6801–6813])
  #bibitem(13, [Bigalke M, Weyer S, Wilcke W (2011) Stable Cu isotope fractionation in soils during oxic weathering and podzolization. Geochim Cosmochim Acta 75:3119–3134])
  #bibitem(14, [Blotevogel S, Oliva P, Sobanska S, Viers J, Vezin H, Audry S, Prunier J, Darrozes J, Orgogozo L, Courjault-Radé P, Schreck E (2018) The fate of Cu pesticides in vineyard soils: a case study using δ65Cu isotope ratios and EPR analysis. Chem Geol 477:35–46. https:\/\/doi.org/10.1016/j.chemgeo.2017.11.032])
  #bibitem(15, [Bornhorst T, Mathur R (2017) Copper isotope constraints on the genesis of the Keweenaw Peninsula native copper district, Michigan, USA. Minerals 7:185])
  #bibitem(16, [Borrok DM, Wanty RB, Ridley WI, Wolf R, Lamothe PJ, Adams M (2007) Separation of copper, iron, and zinc from complex aqueous solutions for isotopic measurement. Chem Geol 242:400–414])
  #bibitem(17, [Borrok DM, Nimick DA, Wanty RB, Ridley WI (2008) Isotopic variations of dissolved copper and zinc in stream waters affected by historical mining. Geochim Cosmochim Acta 72:329–344])
  #bibitem(18, [Braxton D, Mathur R (2011) Exploration applications of copper isotopes in the supergene environment: a case study of the Bayugo Porphyry Copper-Gold Deposit, Southern Philippines. Econ Geol 106:1447–1463. https:\/\/doi.org/10.2113/econgeo.106.8.1447])
  #bibitem(19, [Braxton DP, Mathur R (2014) Copper isotopic vectors to supergene enrichment: leaches cap iostopic footprint of the Quellaveco porphyry copper deposit, southern Peru. In: SEG conference proceedings: SEG 2014: building exploration capability for the 21st century])
  #bibitem(20, [Brzozowski MJ, Good DJ, Wu C, Li W (2020) Cu isotope systematics of conduit-type Cu–PGE mineralization in the Eastern Gabbro, Coldwell Complex, Canada. Mineral Deposita 56:707–724. https:\/\/doi.org/10.1007/s00126-020-00992-8])
  #bibitem(21, [Busigny V, Chen J, Philippot P, Borensztajn S, Moynier F (2018) Insight into hydrothermal and subduction processes from copper and nitrogen isotopes in oceanic metagabbros. Earth Planet Sci Lett 498:54–64])
  #bibitem(22, [Chapman JB, Mason TFD, Weiss DJ, Coles BJ, Wilkinson JJ, Anonymous (2004) An adapted column chemistry procedure for separation of Fe, Cu and Zn from geological matrices,and natural Zn isotopic variations in geological standard reference materials BCR-027, BCR-030 and NOD-P-1. Geol Soc Am Abstr Programs 36:448])
  #bibitem(23, [Chapman JB, Mason TFD, Weiss DJ, Coles BJ, Wilkinson JJ (2006) Chemical separation and isotopic variations of Cu and Zn from five geological reference materials. Geostand Geoanal Res 30:5–16])
  #bibitem(24, [Condon D, Mathur R, Simpson T, Mendoza N (2012) Cu isotope fractionation used to determine supergene processes at Yancocha mine in Northern Peru. Geol Soc Am Abstr Programs 46])
  #bibitem(25, [Dekov VM, Rouxel O, Asael D, Hålenius U, Munnik F (2013) Native Cu from the oceanic crust: isotopic insights into native metal origin. Chem Geol 359:136–149. https:\/\/doi.org/10.1016/j.chemgeo.2013.10.001])
  #bibitem(26, [Dendas M (2011) Copper isotopes tracers of fluid flow at Bingham Canyon, Utah. Unpub MSc thesis, University of Arizona])
  #bibitem(27, [Dótor-Almazán A, Armienta-Hernández MA, Talavera-Mendoza O, Ruiz J (2017) Geochemical behavior of Cu and sulfur isotopes in the tropical mining region of Taxco, Guerrero (southern Mexico). Chem Geol 471:1–12])
  #bibitem(28, [Duan J, Tang J, Li Y, Liu S-A, Wang Q, Yang C, Wang Y (2015) Copper isotopic signature of the Tiegelongnan high-sulfidation copper deposit, Tibet: implications for its origin and mineral exploration. Mineral Deposita 51:591–602. https:\/\/doi.org/10.1007/s00126-015-0624-x])
  #bibitem(29, [Duan J, Tang J, Li Y, Liu S-A, Wang Q, Yang C, Wang Y (2016) Copper isotopic signature of the Tiegelongnan high-sulfidation copper deposit, Tibet: implications for its origin and mineral exploration. Mineral Deposita 51:591–602. https:\/\/doi.org/10.1007/s00126-015-0624-x])
  #bibitem(30, [Ehrlich S, Butler I, Halicz L, Rickard D, Oldroyd A, Matthews A (2004) Experimental study of the copper isotope fractionation between aqueous Cu (II) and covellite, CuS. Chem Geol 209:259–269])
  #bibitem(31, [Fekiacova Z, Cornu S, Pichat S (2015) Tracing contamination sources in soils with Cu and Zn isotopic ratios. Sci Total Environ 517:96–105. https:\/\/doi.org/10.1016/j.scitotenv.2015.02.046])
  #bibitem(32, [Fernandez A, Borrok DM (2009) Fractionation of Cu, Fe, and Zn isotopes during the oxidative weathering of sulfide-rich rocks. Chem Geol 264:1–12. https:\/\/doi.org/10.1016/j.chemgeo.2009.01.024])
  #bibitem(33, [Fru EC, Rodríguez NP, Partin CA, Lalonde SV, Andersson P, Weiss DJ, El Albani A, Rodushkin I, Konhauser KO (2016) Cu isotopes in marine black shales record the great oxidation event. Proc Natl Acad Sci 113:4941–4946. https:\/\/doi.org/10.1073/pnas.1523544113])
  #bibitem(34, [Graham S, Pearson N, Jackson S, Griffin W, O’Reilly SY (2004) Tracing Cu and Fe from source to porphyry; in situ determination of Cu and Fe isotope ratios in sulfides from the Grasberg Cu-Au deposit. Chem Geol 207:147–169])
  #bibitem(35, [Gregory MJ, Mathur R (2017) Understanding copper isotope behavior in the high temperature magmatic-hydrothermal porphyry environment. Geochem Geophys Geosys 18:4000–4015. https:\/\/doi.org/10.1002/2017gc007026])
  #bibitem(36, [Guinoiseau D, Gélabert A, Allard T, Louvat P, Moreira-Turcq P, Benedetti MF (2017) Zinc and copper behaviour at the soil-river interface: new insights by Zn and Cu isotopes in the organic-rich Rio Negro basin. Geochim Cosmochim Acta 213:178–197. https:\/\/doi.org/10.1016/j.gca.2017.06.030])
  #bibitem(37, [Guo H, Xia Y, Bai R, Zhang X, Huang F (2020) Experiments on Cu-isotope fractionation between chlorine-bearing fluid and silicate magma: implications for fluid exsolution and porphyry Cu deposits. Natl Sci Rev 7:1319–1330])
  #bibitem(38, [Haest M, Muchez P, Petit JCJ, Vanhaecke F (2009) Cu isotope ratio variations in the Dikulushi Cu-Ag deposit, DRC: of primary origin or induced by supergene reworking. Econ Geol 104:1055–1064])
  #bibitem(39, [Halliday AN, Lee D-C, Christensen JN, Walder AJ, Freedman PA, Jones CE, Hall CM, Yi W, Teagle D (1995) Recent developments in inductively coupled plasma magnetic sector multiple collector mass spectrometry. Int J Mass Spectrom Ion Process 146:21–33])
  #bibitem(40, [Höhn S, Frimmel HE, Debaille V, Pašava J, Kuulmann L, Debouge W (2017) The case for metamorphic base metal mineralization: pyrite chemical, Cu and S isotope data from the Cu–Zn deposit at Kupferberg in Bavaria, Germany. Mineral Deposita. https:\/\/doi.org/10.1007/s00126-017-0714-z])
  #bibitem(41, [Housh TB, Çiftçi E (2008) Cu isotope geochemistry of volcanogenic massive sulphide deposits of the eastern Pontides, Turkey. In: IOP conference series: earth and environmental science. IOP Publishing, 012025])
  #bibitem(42, [Huang J, Liu S-A, Wörner G, Yu H, Xiao Y (2016) Copper isotope behavior during extreme magma differentiation and degassing: a case study on Laacher See phonolite tephra (East Eifel, Germany). Contrib Mineral Petrol 171:76])
  #bibitem(43, [Ikehata K, Notsu K, Hirata T, Navarrete JU, Borrok DM, Viveros M, Ellzey JT (2011) Copper isotope characteristics of copper-rich minerals from Besshi-type volcanogenic massive sulfide deposits, Japan, determined using a femtosecond LA-MC-ICM-MS. Econ Geol 106:307–316])
  #bibitem(44, [Kidder J, Voinot A, Leybourne M, Layton-Matthews D, Bowell R (2021) Using stable isotopes of Cu, Mo, S, and 87Sr/86Sr in hydrogeochemical mineral exploration as tracers of porphyry and exotic copper deposits. Appl Geochem 128:104935])
  #bibitem(45, [Kidder JA, Voinot A, Sullivan KV, Chipley D, Valentino M, Layton-Matthews D, Leybourne M (2020) Improved ion-exchange column chromatography for Cu purification from high-Na matrices and isotopic analysis by MC-ICPMS. J Anal Atomic Spectrom 35:776–783])
  #bibitem(46, [Kimball BE, Mathur R, Dohnalkova AC, Wall AJ, Runkel RL, Brantley SL (2009) Copper isotope fractionation in acid mine drainage. Geochim Cosmochim Acta 73:1247–1263])
  #bibitem(47, [Kusonwiriyawong C, Bigalke M, Abgottspon F, Lazarov M, Schuth S, Weyer S, Wilcke W (2017) Isotopic variation of dissolved and colloidal iron and copper in a carbonatic floodplain soil after experimental flooding. Chem Geol 459:13–23. https:\/\/doi.org/10.1016/j.chemgeo.2017.03.033])
  #bibitem(48, [Larson PB, Maher K, Ramos FC, Chang Z, Gaspar M, Meinert LD (2003) Copper isotope ratios in magmatic and hydrothermal ore-forming environments. Chem Geol 201:337–350])
  #bibitem(49, [Li C, Barnes S-J, Makovicky E, Rose-Hansen J, Makovicky M (1996) Partitioning of nickel, copper, iridium, platinum, and palladium between monosulfide solid solution and sulfide liquid: effects of composition and temperature. Geochim Cosmochim Acta 60:1231–1238])
  #bibitem(50, [Li S-Z, Zhu X-K, Wu L-H, Luo Y-M (2016) Cu isotopic compositions in Elsholtzia splendens: influence of soil condition and growth period on Cu isotopic fractionation in plant tissue. Chem Geol 444:49–58. https:\/\/doi.org/10.1016/j.chemgeo.2016.09.036])
  #bibitem(51, [Li W, Jackson SE, Pearson NJ, Graham S (2010) Copper isotopic zonation in the Northparkes porphyry Cu–Au deposit, SE Australia. Geochim Cosmochim Acta 74:4078–4096])
  #bibitem(52, [Little SH, Vance D, Walker-Brown C, Landing WM (2014) The oceanic mass balance of copper and zinc isotopes, investigated by analysis of their inputs, and outputs to ferromanganese oxide sediments. Geochim Cosmochim Acta 125:673–693. https:\/\/doi.org/10.1016/j.gca.2013.07.046])
  #bibitem(53, [Liu S-A, Li D, Li S, Teng F-Z, Ke S, He Y, Lu Y (2014a) High-precision copper and iron isotope analysis of igneous rock standards by MC-ICP-MS. J Anal Atomic Spectrom 29:122–133. https:\/\/doi.org/10.1039/C3JA50232E])
  #bibitem(54, [Liu S-A, Teng F-Z, Li S, Wei G-J, Ma J-L, Li D (2014b) Copper and iron isotope fractionation during weathering and pedogenesis: Insights from saprolite profiles. Geochim Cosmochim Acta 146:59–75])
  #bibitem(55, [Liu S-A, Huang J, Liu J, Wörner G, Yang W, Tang Y-J, Chen Y, Tang L, Zheng J, Li S (2015) Copper isotopic composition of the silicate Earth. Earth Planet Sci Lett 427:95–103])
  #bibitem(56, [Liu S-A, Liu P-P, Lv Y, Wang Z-Z, Dai J-G (2019) Cu and Zn isotope fractionation during oceanic alteration: implications for oceanic Cu and Zn cycles. Geochim Cosmochim Acta 257:191–205])
  #bibitem(57, [Lobo L, Degryse P, Shortland A, Eremin K, Vanhaecke F (2014) Copper and antimony isotopic analysis via multi-collector ICP-mass spectrometry for provenancing ancient glass. J Anal Atomic Spectrom 29:58–64])
  #bibitem(58, [Luczaj J, Huang H (2018) Copper and sulfur isotope ratios in Paleozoic-hosted Mississippi Valley-type mineralization in Wisconsin, USA. Appl Geochem 89:173–179])
  #bibitem(59, [Mah er KC, Ramos FC, Larson PB, Anonymous (2003) Copper isotope characteristics of the Cu (+Au, Ag) skarn at Coroccohuayco, Peru. Geol Soc Am AbstrPrograms 35:518])
  #bibitem(60, [Maher KC, Larson PB (2007) Variation in copper isotope ratios and controls on fractionation in hypogene skarn mineralization at Coroccohuayco and Tintaya, Perú. Econ Geol 102:225–237])
  #bibitem(61, [Maher KC, Jackson S, Mountain B (2011) Experimental evaluation of the fluid–mineral fractionation of Cu isotopes at 250 °C and 300 °C. Chem Geol 286:229–239])
  #bibitem(62, [Malitch KN, Latypov RM, Badanina IY, Sluzhenikin SF (2014) Insights into ore genesis of Ni–Cu–PGE sulfide deposits of the Noril’sk Province (Russia): evidence from copper and sulfur isotopes. Lithos 204:172–187])
  #bibitem(63, [Marechal C, Albarede F (2002) Ion-exchange fractionation of copper and zinc isotopes. Geochim Cosmochim Acta 66:1499–1509])
  #bibitem(64, [Marechal CN, Telouk P, Albarede F (1999) Precise analysis of copper and zinc isotopic compositions by plasma-source mass spectrometry. Chem Geol 156:251–273])
  #bibitem(65, [Markl G, Lahaye Y, Schwinn G (2006) Copper isotopes as monitors of redox processes in hydrothermal mineralization. Geochim Cosmochim Acta 70:4215–4228])
  #bibitem(66, [Mason TFD, Weiss DJ, Chapman JB, Wilkinson JJ, Tessalina SG, Spiro B, Horstwood MSA, Spratt J, Coles BJ (2005) Zn and Cu isotopic variability in the Alexandrinka volcanic-hosted massive sulphide (VHMS) ore deposit, Urals, Russia. Chem Geol 221:170–187])
  #bibitem(67, [Mathur R, Wang D (2019) Transition metal isotopes applied to exploration geochemistry: insights from Fe, Cu, and Zn. In: Decrée S, Robb LR (eds) Ore deposits: origin, exploration, and exploitation. American Geophysical Union, pp 163–184])
  #bibitem(68, [Mathur R, Ruiz J, Titley S, Liermann L, Buss H, Brantley SL (2005) Cu isotopic fractionation in the supergene environment with and without bacteria. Geochim Cosmochim Acta 69:5233–5246])
  #bibitem(69, [Mathur R, Titley S, Barra F, Brantley S, Wilson M, Phillips A, Munizaga F, Maksaev V, Vervoort J, Hart G (2009) Exploration potential of Cu isotope fractionation in porphyry copper deposits. J Geochem Explor 102:1–6])
  #bibitem(70, [Mathur R, Dendas M, Titley S, Phillips A (2010) Patterns in the copper isotope composition of minerals in Porphyry Copper deposits in Southwestern United States. Econ Geol 105:1457–1467])
  #bibitem(71, [Mathur R, Jin L, Prush V, Paul J, Ebersole C, Fornadel A, Williams JZ, Brantley S (2012a) Cu isotopes and concentrations during weathering of black shale of the Marcellus formation, Huntingdon County, Pennsylvania (USA). Chem Geol 304–305:175–184. https:\/\/doi.org/10.1016/j.chemgeo.2012.02.015])
  #bibitem(72, [Mathur R, Ruiz J, Casselman MJ, Megaw P, van Egmond R (2012b) Use of Cu isotopes to distinguish primary and secondary Cu mineralization in the Cañariaco Norte porphyry copper deposit, Northern Peru. Mineral Deposita 47:755–762])
  #bibitem(73, [Mathur R, Munk L, Nguyen M, Gregory M, Annell H, Lang J (2013) Modern and paleofluid pathways revealed by cu isotope compositions in surface waters and ores of the Pebble Porphyry Cu–Au–Mo Deposit, Alaska. Econ Geol 108:529–541. https:\/\/doi.org/10.2113/econgeo.108.3.529])
  #bibitem(74, [Mathur R, Munk LA, Townley B, Gou KY, Gómez Miguélez N, Titley S, Chen GG, Song S, Reich M, Tornos F, Ruiz J (2014) Tracing low-temperature aqueous metal migration in mineralized watersheds with Cu isotope fractionation. Appl Geochem 51:109–115])
  #bibitem(75, [Mathur R, Fantle MS (2015) Copper isotopic perspectives on supergene processes: implications for the global Cu cycle. Elements 11:323–329])
  #bibitem(76, [Mathur R, Falck H, Belogub E, Milton J, Wilson M, Rose A, Powell W (2018) Origins of chalcocite defined by copper isotope values. Geofluids 2018:5854829. https:\/\/doi.org/10.1155/2018/5854829])
  #bibitem(77, [Mihaljevič M, Jarošíková A, Ettler V, Vaněk A, Penížek V, Kříbek B, Chrastný V, Sracek O, Trubač J, Svoboda M, Nyambe I (2018) Copper isotopic record in soils and tree rings near a copper smelter, Copperbelt, Zambia. Sci Total Environ 621:9–17])
  #bibitem(78, [Mirnejad H, Mathur R, Einali M, Dendas M, Alirezaei S (2010) A comparative copper isotope study of porphyry copper deposits in Iran. Geochem Explor Environ Anal 10:413–418])
  #bibitem(79, [Naldrett AJ (2010) From the mantle to the bank: the life of a Ni-Cu-(PGE) sulfide deposit. S Afr J Geol 113:1–32])
  #bibitem(80, [Naldrett AJ (2011) Fundamentals of magmatic sulfide deposits. Rev Econ Geol 17:1–50])
  #bibitem(81, [Ni P, Macris CA, Darling EA, Shahar A (2021) Evaporation-induced copper isotope fractionation: insights from laser levitation experiments. Geochim Cosmochim Acta 298:131–148])
  #bibitem(82, [Pękala M, Asael D, Butler IB, Matthews A, Rickard D (2011) Experimental study of Cu isotope fractionation during the reaction of aqueous Cu(II) with Fe(II) sulphides at temperatures between 40 and 200 °C. Chem Geol 289:31–38])
  #bibitem(83, [Petit JC, De Jong J, Chou L, Mattielli N (2008) Development of Cu and Zn isotope MC-ICP-MS measurements: application to suspended particulate matter and sediments from the Scheldt Estuary. Geostand Geoanal Res 32:149–166])
  #bibitem(84, [Plumhoff AM, Mathur R, Milovský R, Majzlan J (2021) Fractionation of the copper, oxygen and hydrogen isotopes between malachite and aqueous phase. Geochim Cosmochim Acta 300:246–257])
  #bibitem(85, [Pokrovsky OS, Viers J, Emnova EE, Kompantseva EI, Freydier R (2008) Copper isotope fractionation during its interaction with soil and aquatic microorganisms and metal oxy(hydr)oxides; possible structural control. Geochim Cosmochim Acta 72:1742–1757])
  #bibitem(86, [Rempel KU, Liebscher A, Meixner A, Romer RL, Heinrich W (2012) An experimental study of the elemental and isotopic fractionation of copper between aqueous vapour and liquid to 450 °C and 400 bar in the CuCl–NaCl–H 2 O and CuCl–NaHS–NaCl–H 2 O systems. Geochim Cosmochim Acta 94:199–216])
  #bibitem(87, [Ripley EM, Dong S, Li C, Wasylenki LE (2015) Cu isotope variations between conduit and sheet-style Ni–Cu–PGE sulfide mineralization in the Midcontinent Rift System, North America. Chem Geol 414:59–68])
  #bibitem(88, [Rouxel O, Fouquet Y, Ludden JN (2004) Copper isotope systematics of the Lucky Strike, Rainbow, and Logatchev sea-floor hydrothermal fields on the Mid-Atlantic Ridge. Econ Geol 99:585–600])
  #bibitem(89, [Saunders JA, Mathur R, Kamenov GD, Shimizu T, Brueseke ME (2015) New isotopic evidence bearing on bonanza (Au–Ag) epithermal ore-forming processes. Mineral Deposita 51:1–11])
  #bibitem(90, [Savage PS, Moynier F, Chen H, Shofner G, Siebert J, Badro J, Puchtel I (2015) Copper isotope evidence for large-scale sulphide fractionation during Earth’s differentiation. Geochem Perspect Lett 1:53–64])
  #bibitem(91, [Seo JH, Lee SK, Lee I (2007) Quantum chemical calculations of equilibrium copper (I) isotope fractionations in ore-forming fluids. Chem Geol 243:225–237])
  #bibitem(92, [Sherman DM (2013) Equilibrium isotopic fractionation of copper during oxidation/reduction, aqueous complexation and ore-forming processes: predictions from hybrid density functional theory. Geochim Cosmochim Acta 118:85–97])
  #bibitem(93, [Shields W, Goldich S, Garner E, Murphy T (1965) Natural variations in the abundance ratio and the atomic weight of copper. J Geophys Res 70:479–491])
  #bibitem(94, [Sivry Y, Riotte J, Sonke JE, Audry S, Schäfer J, Viers J, Blanc G, Freydier R, Dupré B (2008) Zn isotopes as tracers of anthropogenic pollution from Zn-ore smelters The Riou Mort-Lot River system. Chem Geol 255:295–304])
  #bibitem(95, [Song S, Mathur R, Ruiz J, Chen D, Allin N, Guo K, Kang W (2016) Fingerprinting two metal contaminants in streams with Cu isotopes near the Dexing Mine, China. Sci Total Environ 544:677–685])
  #bibitem(96, [Sossi PA, Halverson GP, Nebel O, Eggins SM (2015) Combined separation of Cu, Fe and Zn from rock matrices and improved analytical protocols for stable isotope determination. Geostand Geoanal Res 39:129–149])
  #bibitem(97, [Sullivan K, Layton-Matthews D, Leybourne M, Kidder J, Mester Z, Yang L (2020) Copper isotopic analysis in geological and biological reference materials by MC-ICP-MS. Geostand Geoanal Res 44:349–362])
  #bibitem(98, [Tang D, Qin K, Su B, Mao Y, Evans NJ, Niu Y, Kang Z (2020) Sulfur and copper isotopic signatures of chalcopyrite at Kalatongke and Baishiquan: insights into the origin of magmatic Ni–Cu sulfide deposits. Geochim Cosmochim Acta 275:209–228])
  #bibitem(99, [Urey HC (1947) The thermodynamics of isotope substances. J Chem Soc 1947:562–581])
  #bibitem(100, [Vance D, Archer C, Bermin J, Perkins J, Statham PJ, Lohan MC, Ellwood MJ, Mills RA (2008) The copper isotope geochemistry of rivers and the oceans. Earth Planet Sci Lett 274:204–213])
  #bibitem(101, [Vance D, Matthews A, Keech A, Archer C, Hudson G, Pett-Ridge J, Chadwick OA (2016) The behaviour of Cu and Zn isotopes during soil development: controls on the dissolved load of rivers. Chem Geol 445:36–53])
  #bibitem(102, [Wall A, Heaney P, Mathur R, Gammons C, Brantley S (2010) Cu isotope systematics of the Butte mining district. Montana. Geochim Cosmochim Acta 74:A1093])
  #bibitem(103, [Wall AJ, Heaney PJ, Mathur R, Post JE, Hanson JC, Eng PJ (2011) A flow-through reaction cell that couples time-resolved X-ray diffraction with stable isotope analysis. J Appl Crystallogr 44:429–432])
  #bibitem(104, [Wang D, Sun X, Zheng Y, Wu S, Xia S, Chang H, Yu M (2017) Two pulses of mineralization and genesis of the Zhaxikang Sb–Pb–Zn–Ag deposit in southern Tibet: constraints from Fe–Zn isotopes. Ore Geol Rev 84:347–363])
  #bibitem(105, [Wang Z, Park J-W, Wang X, Zou Z, Kim J, Zhang P, Li M (2019) Evolution of copper isotopes in arc systems: insights from lavas and molten sulfur in Niuatahi volcano, Tonga rear arc. Geochim Cosmochim Acta 250:18–33])
  #bibitem(106, [Weinstein C, Moynier F, Wang K, Paniello R, Foriel J, Catalano J, Pichat S (2011) Isotopic fractionation of Cu in plants. Chem Geol 286:266–271])
  #bibitem(107, [Weiss DJ, Mason TFD, Tessalina SG, Horstwood MSA, Wilkinson JJ, Chapman JB, Parrish RR, Anonymous (2004) Controls of Cu and Zn isotope variability within a VHMS deposit. Geol Soc Am Abstr Programs 36:515])
  #bibitem(108, [Wu S, Zheng Y, Wang D, Chang H, Tan M (2017) Variation of copper isotopes in chalcopyrite from Dabu porphyry Cu–Mo deposit in Tibet and implications for mineral exploration. Ore Geol Rev 90:14–24])
  #bibitem(109, [Xia Y, Kiseeva ES, Wade J, Huang F (2019) The effect of core segregation on the Cu and Zn isotope composition of the silicate Moon. Geochem Perspect Lett 12:12–17])
  #bibitem(110, [Yang S-C, Welter L, Kolatkar A, Nieva J, Waitman KR, Huang K-F, Liao W-H, Takano S, Berelson WM, West AJ, Kuhn P, John SG (2019) A new anion exchange purification method for Cu stable isotopes in blood samples. Anal Bioanal Chem 411:765–776])
  #bibitem(111, [Yao J, Mathur R, Sun W, Song W, Chen H, Mutti L, Xiang X, Luo X (2016) Fractionation of Cu and Mo isotopes caused by vapor-liquid partitioning, evidence from the Dahutang W-Cu–Mo ore field. Geochem Geophys Geosyst 17:1725–1739])
  #bibitem(112, [Zhang Y, Bao Z, Lv N, Chen K, Zong C, Yuan H (2020) Copper isotope ratio measurements of Cu-dominated minerals without column chromatography using MC-ICP-MS. Front Chem 8:609])
  #bibitem(113, [Zhao Y, Xue C, Liu S-A, Symons DTA, Zhao X, Yang Y, Ke J (2017) Copper isotope fractionation during sulfide-magma differentiation in the Tulaergen magmatic Ni–Cu deposit, NW China. Lithos 286–287:206–215])
  #bibitem(114, [Zhao Y, Xue C, Liu S-A, Mathur R, Zhao X, Yang Y, Dai J, Man R, Liu X (2019) Redox reactions control Cu and Fe isotope fractionation in a magmatic Ni–Cu mineralization system. Geochim Cosmochim Acta 249:42–58])
  #bibitem(115, [Zhao Y, Liu SA, Xue C, Li ML (2022) Copper isotope evidence for a Cu-rich mantle source of the world-class Jinchuan magmatic Ni–Cu deposit. Am Mineral 107:673–683])
  #bibitem(116, [Zheng Y-C, Liu S-A, Wu C-D, Griffin WL, Li Z-Q, Xu B, Yang Z-M, Hou Z-Q, O’Reilly SY (2019) Cu isotopes reveal initial Cu enrichment in sources of giant porphyry deposits in a collisional setting. Geology 47:135–138])
  #bibitem(117, [Zhu XK, O’Nions RK, Guo Y, Belshaw NS, Rickard D (2000) Determination of natural Cu-isotope variation by plasma-source mass spectrometry; implications for use as geochemical tracers. Chem Geol 163:139–149])
  #bibitem(118, [Zhu XK, Guo Y, Williams RJP, O’Nions RK, Matthews A, Belshaw NS, Canters GW, de Waal EC, Weser U, Burgess BK, Salvato B (2002) Mass fractionation processes of transition metal isotopes. Earth Planet Sci Lett 200:47–62])
  #bibitem(119, [Zweifelhofer G, Kempton PD, Mathur R, Brueseke ME (2018) Cu-isotope heterogeneity in the lithospheric mantle: evidence from type I and type II peridotite xenoliths from the geronimo volcanic field, SE Arizona. Geol Soc Am Abstr Programs 50(4). https:\/\/doi.org/10.1130/abs/2018NC-312631])
]
