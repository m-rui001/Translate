#import "../template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

#heading(level: 1, outlined: true, bookmarked: true)[第 15 章　锌同位素在矿床科学与勘查中的潜力]
#block(width: 100%, above: 0.1em, below: 1.0em)[
  #set par(first-line-indent: 0pt)
  #text(size: 10.2pt, fill: luma(55))[Jamie J. Wilkinson]
]
#heading(level: 2, outlined: true, bookmarked: true)[摘要]
自世纪之交以来，锌同位素在陆地和行星科学多个领域的开发和应用呈指数级增长。锌同位素系统学在矿床形成过程中的应用潜力从一开始就显而易见，因为它们代表了地球上最重要的锌浓度，而且这种方法首次允许直接评估锌金属的来源和输运。本文简要总结了锌同位素分析的符号和分析程序，并总结了迄今为止报告的陆地数据。这些结果表明，岩石和矿石系统中锌同位素组成的变化实际上相当小（\<2‰），至少部分与自然界中锌存在的单一氧化态有关。根据文献评估，引起同位素分馏的主要机制都是相对低温的过程：（i）生物成因； (ii)表生溶解-再沉淀； (iii) 吸附-解吸反应； (iv) 热液沉淀。高温火成过程似乎不会产生显着的同位素变化。在矿床研究中，目前看来不太可能使用锌同位素来限制潜在的金属来源，除了来自同位素较重的碳酸盐母岩的锌之外。然而，在许多系统中，硫化物 δ#super[66];Zn 的系统变化表明矿石矿物沉淀过程中发生瑞利型分馏，这开启了使用锌同位素追踪流动路径和朝向矿化中心的矢量的可能性。目前，此类热液过程的建模因缺乏实验确定的分馏因子而受到阻碍，但随着此类工作的完成，我们更好地理解和利用锌同位素分带模式进行矿物勘查的能力将逐步增强。

#heading(level: 2, outlined: true, bookmarked: true)[1 引言]

在过去的十五年里，通过非传统稳定同位素的开发和应用，对地球和行星系统中金属传输途径和机制的新见解成为可能（Albarède 2004；Johnson 等，2004）。这一新兴领域是由多接收器电感耦合等离子体质谱 (MC-ICP-MS) 技术发展推动的。该技术利用等离子体电离和离子的多次收集，能够解决电离不良元素中的微小同位素变化，这是传统热电离质谱 (TIMS) 无法实现的目标。使用 MC-ICP-MS，分析精度通常约为或低于 0.05 ‰（δ 值），比迄今为止在陆地岩石、矿物和沉积物中测量的一系列元素的同位素范围小数十或数百倍。尽管如此，分析问题仍然存在，并且有许多研究致力于解决这些问题（例如 Moynier 等人，2017 年）。

直接测定成矿金属同位素组成的能力为热液矿石系统研究开辟了许多潜在应用，这些系统可以揭示源-输运-陷阱循环的几个关键部分（图1）。与传统的稳定同位素系统（例如O、H和S）相比，同位素组合物有可能能够查明金属来源，这有助于识别水或硫的来源，但可能只能间接表明金属的起源地。金属源的铅同位素示踪因放射性衰变校正的复杂性而受到阻碍。矿石金属同位素研究也可能有助于了解金属从源岩或岩浆中转移的过程，以及岩石和流体的哪些特征（例如矿物学、pH、fO#sub[2];）有助于有效提取；金属稳定同位素对于追踪氧化还原变化可能特别有效，因为它们是同位素分馏的主要控制因素。肥沃的热液流体可能会在其通道上留下可识别的金属同位素印记，从而能够识别流动路径。最后，在矿床环境本身中，同位素变化可能有助于了解矿石矿物沉积的控制。因此，这些稳定同位素的应用可能会影响源-输运-陷阱范式的各个方面。从长远来看，提高对这些过程的理解，特别是在受到分馏行为实验数据限制的情况下，将导致矿床模型的完善并最终影响勘查方法。然而，更直接的是，金属同位素有可能在热液环境中以系统的方式分馏，留下可直接用于引导至热液中心的分区模式，或可反映有效矿石沉积的诊断指纹，即系统生育能力的标志。

#figc("1", [水热系统示意图，突出显示可能发生锌同位素分馏的环境], {
  canvas({
// 图 15.1  锌同位素在矿床勘查中的示踪框架（重绘，中文标注）
let ink = rgb("#263238")
let blue = rgb("#2e6fa8")
let brown = rgb("#9a6b3f")
let orange = rgb("#d99a4e")
let grayb = rgb("#d9dee2")

// 流体源
draw.rect((-5.65, 1.75), (-3.95, 3.05), fill: rgb("#3d7fb5"), stroke: 0.55pt + rgb("#1f4e79"), radius: 0.05)
draw.content((-4.8, 2.58), text(size: 8.2pt, fill: white)[流体源], anchor: "center")
draw.content((-4.8, 2.08), text(size: 6.1pt, fill: white)[FLUID SOURCE], anchor: "center")
// 金属源
draw.rect((-2.15, -2.65), (-0.25, -1.2), fill: brown, stroke: 0.55pt + rgb("#6e4b32"), radius: 0.05)
draw.content((-1.2, -1.72), text(size: 8.2pt, fill: white)[金属源], anchor: "center")
draw.content((-1.2, -2.22), text(size: 6.1pt, fill: white)[METAL SOURCE], anchor: "center")
// 圈闭
draw.rect((0.85, -1.0), (2.75, 1.4), fill: rgb("#efc07a"), stroke: 0.55pt + rgb("#9a6b20"), radius: 0.06)
draw.content((1.8, 1.08), text(size: 8.3pt, fill: ink, weight: "bold")[圈闭], anchor: "center")
for (x, y, r) in ((1.25, 0.35, 0.10), (1.75, 0.12, 0.09), (2.28, 0.38, 0.12), (1.35, -0.28, 0.11), (1.95, -0.42, 0.09), (2.42, -0.08, 0.08), (1.68, -0.78, 0.10), (2.25, -0.72, 0.09)) {
  draw.circle((x, y), radius: r, fill: rgb("#fff2cc"), stroke: 0.4pt + rgb("#7d5a1d"))
}
draw.content((1.8, 0.67), text(size: 5.9pt, fill: ink)[金属硫化物], anchor: "center")
// 流体 → 金属源
draw.line((-4.8, 1.7), (-4.8, 0.0), (-3.1, -0.85), (-2.2, -1.38), stroke: 1.15pt + ink, mark: (end: "stealth", scale: 0.42))
draw.line((-4.2, 1.7), (-4.2, -0.45), (-2.95, -1.55), (-2.2, -1.8), stroke: 1.05pt + ink, mark: (end: "stealth", scale: 0.40))
// 金属源 → 圈闭
draw.line((-0.2, -1.45), (0.25, -1.15), (0.8, -0.55), stroke: 1.15pt + ink, mark: (end: "stealth", scale: 0.42))
draw.line((-0.2, -2.08), (0.35, -2.1), (0.82, -0.95), stroke: 1.05pt + ink, mark: (end: "stealth", scale: 0.40))
// 圈闭 → 流出区与找矿标志
draw.line((2.75, 0.95), (3.55, 1.55), (4.05, 2.05), stroke: 1.0pt + ink, mark: (end: "stealth", scale: 0.38))
draw.line((2.15, 1.45), (2.35, 2.25), (3.1, 2.95), (3.85, 3.3), stroke: 1.0pt + ink, mark: (end: "stealth", scale: 0.38))
// 表生分馏（顶部波浪线）
draw.bezier((-1.6, 3.45), (-0.95, 3.7), (-0.25, 3.25), (0.55, 3.48), stroke: 1.5pt + rgb("#8e6b4f"))
draw.content((-0.45, 3.92), text(size: 6.8pt, fill: ink)[表生过程中的同位素分馏], anchor: "center")
// 右侧与下部说明框
draw.rect((3.4, 0.15), (5.85, 1.28), fill: grayb, stroke: 0.45pt + luma(120), radius: 0.05)
draw.content((4.62, 0.9), text(size: 6.5pt, fill: ink)[沉积效率 · 同位素晕], anchor: "center")
draw.content((4.62, 0.5), text(size: 6.5pt, fill: ink)[成矿肥力标志], anchor: "center")
draw.line((2.8, 0.35), (3.35, 0.55), stroke: 0.6pt + ink, mark: (end: "stealth", scale: 0.3))
draw.content((4.45, 1.78), text(size: 6.5pt, fill: ink)[硫化物沉淀期间的同位素分馏], anchor: "center")
draw.content((4.55, 3.42), text(size: 6.9pt, fill: ink, weight: "bold")[找矿标志（矿化带）], anchor: "center")
draw.content((4.55, 2.55), text(size: 6.5pt, fill: ink)[流出区：金属亏损的排空流体], anchor: "center")
draw.rect((-5.85, -3.75), (-2.8, -2.55), fill: grayb, stroke: 0.45pt + luma(120), radius: 0.05)
draw.content((-4.32, -2.95), text(size: 6.5pt, fill: ink)[金属来源 · 萃取效率], anchor: "center")
draw.content((-4.32, -3.38), text(size: 6.5pt, fill: ink)[萃取过程], anchor: "center")
draw.content((-1.2, -3.3), text(size: 6.5pt, fill: ink)[金属浸出期间的同位素分馏], anchor: "center")
draw.content((0.65, -2.75), text(size: 6.7pt, fill: ink, weight: "bold")[追踪流体路径], anchor: "west")
draw.line((0.35, -3.2), (1.35, -3.2), (1.35, -2.95), stroke: 0.7pt + ink, mark: (end: "stealth", scale: 0.3))
draw.content((4.3, -1.95), text(size: 6.5pt, fill: ink)[与含水层岩石相互作用], anchor: "center")
draw.content((4.3, -2.35), text(size: 6.5pt, fill: ink)[期间的同位素分馏], anchor: "center")
draw.line((2.3, -1.05), (3.35, -1.65), stroke: 0.55pt + ink, mark: (end: "stealth", scale: 0.3))
draw.content((1.8, -1.35), text(size: 6.4pt, fill: ink)[流体—岩石相互作用], anchor: "center")
draw.line((1.8, -1.12), (1.8, -1.0), stroke: 0.45pt + ink)
// 顶部小注
draw.content((3.95, 3.85), text(size: 6.3pt, fill: rgb("#6e4b32"))[成矿期 / 成矿后], anchor: "east")
  })
}, width: 90%)

在本文中，我总结了迄今为止在热液矿床方面所做的工作，重点关注过渡金属锌。这并不是一次详尽的审查；为此，读者可以参考 Johnson 等人。 (2004)，克洛奎特等人。 (2008)，莫伊尼尔等人。 （2017）以及马图尔和王（2019）。相反，我重点关注文献中报告的发现和我们自己实验室的结果，这些发现开始增进我们对矿石系统中锌传输和沉积过程的理解，特别是与矿物勘查中可能的应用相关的知识。

#heading(level: 2, outlined: true, bookmarked: true)[2 锌稳定同位素]

锌有五种稳定同位素 #super[64];Zn、#super[66];Zn、#super[67];Zn、#super[68];Zn 和 #super[70];Zn（表 1），平均自然丰度分别为 48.63、27.90、4.10、18.75 和 0.62%（Rosman 和 Taylor 1998）。 δ#super[66];Zn 通常在文献中报道，与 #super[66];Zn/#super[64];Zn 比率相关，其中下标“X”指未知物质，“STD”指参考物质：

#eqn("1", $ delta^66 "Zn"_("X") = (frac("Zn"_("X")^(66 / 64) - "Zn"_("STD")^(66 / 64), "Zn"_("STD")^(66 / 64))) dot.op 10^3 $)

#tabcap("1", [自然界中发现的锌同位素列表以及文献中报告的 δ 66 Zn 值范围的统计数据，来自 483 项分析的汇编])
#block(width: 100%, breakable: true)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #set text(size: 7.4pt)
  #table(
    columns: (0.109fr, 0.127fr, 0.109fr, 0.109fr, 0.109fr, 0.109fr, 0.109fr, 0.109fr, 0.109fr,),
    inset: 3.2pt,
    stroke: 0.35pt + luma(160),
    align: (x, y) => if y < 1 { center + horizon } else { left + top },
    table.header(
      table.cell(fill: accent-soft)[元素],
      table.cell(fill: accent-soft)[同位素],
      table.cell(fill: accent-soft)[δ 表示法],
      table.cell(fill: accent-soft)[N（样品数）],
      table.cell(fill: accent-soft)[平均值（‰）],
      table.cell(fill: accent-soft)[最小值（‰）],
      table.cell(fill: accent-soft)[最大值（‰）],
      table.cell(fill: accent-soft)[极差（‰）],
      table.cell(fill: accent-soft)[平均精密度（‰）],
    ),
    [Zn],
    [#super[64];Zn (48.63%) #super[66];Zn (27.90%) #super[67];Zn (4.10%) #super[68];Zn (18.75%) #super[70];Zn (0.62%)],
    [δ#super[66];Zn (66/64)],
    [483],
    [0.33],
    [−0.43],
    [1.34],
    [1.77],
    [0.07],
  )
]

因此，δ#super[66];Zn 是指相对于标准的 #super[66];Zn/#super[64];Zn 同位素比。目前锌同位素测量没有通用标准，报告的一些数据涉及 IRMM 3702，一些数据涉及 Lyon 小组使用的 Johnson Matthey Corporation 锌标准 (Lyon JMC 3-0749-L Zn)，以及最近的 ETH 标准 AA-ETH (Archer 等人，2017)。相对于 IRMM 3702 (=AA-ETH) 报告的数据可以使用两个标准之间公布的 0.28 ‰ 偏移量重新计算为 Lyon JMC-Zn（δ#super[66];Zn#sub[IRMM 3702]; = δ#super[66];Zn#sub[AA-ETH]; = δ#super[66];Zn#sub[JMC-Zn]; + + 0.28 ‰；Ponzevera 等人，2006 年；Cloquet 等人，2006 年） 2008；阿彻等人，2017）。本文中提到的所有分析均与 JMC-Zn 标准相关。

#heading(level: 2, outlined: true, bookmarked: true)[3 锌同位素的测定]

锌同位素分析通常通过将溶液引入 MC-ICP-MS 来进行，并且需要样品纯化步骤以去除样品基质中潜在的干扰污染物（Albarède 和 Beard 2004）。这是通过使用离子交换树脂（例如 BioRad MP-1 或 AG1X8）的柱化学分离方法来完成的（Mathur 和 Wang 2019）。此类方法可能非常复杂，可能需要针对特定​​样品类型进行开发，以避免目标金属的收率不完全，因为这可能导致分馏（Sossi 等人，2015）。直到最近，同位素测量通常使用锌溶液中的铜尖峰来校正仪器质量偏差，并且样品中散布有标准品（标准样品包围）以校正漂移。最近，引入了双尖峰锌同位素测量，并产生了与标准包围技术获得的结果一致的结果（Moynier 等人，2017）。双尖峰技术的优点在于，它可以提供高精度的绝对元素丰度以及同位素比率，并解释化学分离过程中的质量歧视。这对于分析海水等困难基质中的锌非常重要（例如 Conway 和 John 2015）。通过比较 #super[66];Zn/#super[64];Zn 与 #super[67];Zn/#super[64];Zn、#super[68];Zn/#super[64];Zn 和 #super[70];Zn/#super[64];Zn 比率，可以检查预期的、自然的、质量相关的分馏关系，从而对数据质量提供有用的检查。典型的长期 2σ 测量精度约为 ± 0.04 ‰（例如 Chapman 等人，2006 年；Chen 等人，2013 年）。

#heading(level: 2, outlined: true, bookmarked: true)[4 锌同位素的自然变异]

总体而言，陆地岩石和矿物样品中锌同位素组成的变化相对较小。在 400 多项分析的汇编中，总范围 \< 2 ‰，大多数数据（第 25-75 个百分位数）落在 δ#super[66];Zn 范围 0.08-0.36 ‰ 内（图 2）。这至少部分是由于锌处于单一氧化态，这与钼、铁和铜等其他过渡金属不同，氧化还原变化会导致显着的同位素分馏。

#fig("2", [来自岩石、矿石和矿物的陆地 δ#super[66];Zn 数据摘要，按平均值递增排序。左侧的灰色框代表整个数据集。图例中以黑色显示的样品类型表示只有一种分析可用；对于其他样品类型，分析数量在方框中给出。图例的列出顺序与图中方框的顺序相同。框边界 = 第 25 个和第 75 个百分位数；线=中位数；点=平均值；晶须 = 非异常值的最极端值；圆圈 = 距第 25 或 75 个百分位数大于 1.5 × 四分位数间距的异常值；三角形 = 距离第 25 或第 75 个百分位数大于 3 × 四分位数范围的离群值], "ch15_fig02.svg", width: 15.40cm)

火成岩过程可能对锌进行分馏的证据有限：对花岗岩、花岗闪长岩（Viers 等人，2007 年）和安山岩（Bentahila 等人，2008 年）的单独测量得出的 δ#super[66];Zn 值分别为 0.47、0.41 和 0.55 ‰，大多略高于 0.2 至 0.5 ‰ 的玄武岩（Cloquet 等人） al. 2008），平均值为 0.32 ‰（图 2）。然而，分析的少数长英质火山岩似乎缺乏较重的锌同位素（图 2）。玄武岩标准 BCR-1 是分析最多的岩石，报告的 δ#super[66];Zn 平均值为 0.25 ± 0.09 ‰ (2σ)。火成岩的平均成分为 0.30 ± 0.07 ‰（n = 77, 1σ；Moynier 等人，2017 年），而大块地球的 δ#super[66];Zn 值为 0.28 ± 0.05 ‰（Chen 等人，2013 年）。

碎屑沉积岩数据（作为平均大陆地壳的代表）落在相似的范围内（平均值为 0.12–0.53 ‰；图 2），但碳酸盐往往向更高的 δ#super[66];Zn 方向移动，例如对于来自太平洋的近期深海碳酸盐岩，为 0.91 ± 0.48 ‰ (2σ)（Pichat 等人，2003 年）；对于马里诺雪球地球之后形成的盖白云岩，为 0.04–0.87 ‰（平均值 = 0.34 ± 0.35 ‰，2σ）（Kunzmann 等人，2013 年）。这很可能是由于海洋微生物的生物分馏，优先吸收轻锌同位素，从而导致其在海水中的消耗，同时可能还伴随着通过埋藏在有机物中去除轻锌同位素（例如 Vance 等人，2006 年；John 等人，2007 年，2018 年）。然而，通过碳酸锌相对于母体溶液的从头计算模型预测，正同位素分馏约为 1 ‰（Fujii 等人，2011），因此对部分这种转变的无机控制也许是可能的。

我们对表生风化过程中锌同位素的行为了解不多，但确实发生了可测量的分馏。 Mondillo 等人在对来自几种不同贱金属矿床类型的一系列次生锌矿物的研究中。 （2018）表明硅锌矿具有最大的成分变异性（δ#super[66];Zn -0.42 至 1.39 ‰），涵盖了迄今为止记录的陆地上锌同位素变异的整个范围。对于所有研究的矿物，记录了相对于前体相的正分馏方向和负分馏方向。观察到的数据用同位素分馏模型来解释，其中原生闪锌矿部分溶解，随后沉淀出初始第二相，由于强Zn-O键的发展，该第二相优先结合重Zn同位素。该过程逐渐耗尽残余流体，导致蒸馏效应，最终形成少量后期、轻同位素、表生锌矿物。

铁锰结核也在地表环境中形成，其中溶解-再沉淀反应、吸附和生物活性可能在同位素分馏中发挥作用。马雷夏尔等人。 (2000) 得出的结论是，在结核中观察到的高 δ#super[66];Zn 值（0.53–1.16 ‰；见图 2）与海洋生物生产力有关，其方式与海洋碳酸盐类似。在高纬度地区结核中观察到的较高 δ#super[66];Zn 的全球分布可以用季节性生产力波动来解释。然而，利特尔等人。 (2014) 表明，在从海水吸附到锰氧化物（特别是 δ-MnO#sub[2];）的过程中，重锌同位素可能会被优先吸收，因此可能会产生生物和无机的不同效应。

最近，Spinks 和 Uvarova (2019) 表明，陆地铁锰结壳也富含重同位素锌，其中那些覆盖在未矿化源上的锌比那些覆盖在轻同位素硫化物矿化源上的锌（最多 0.54 ‰）更富集（最多 0.37 ‰）。他们认为这种差异是由于两种环境中不同的锌络合行为造成的，并指出同位素对比可能在矿物勘查中有用。

最后，在现代海底热液和火山温泉系统中记录了锌同位素的变化，表明热液矿床形成过程中分馏的可能性。在一系列海底喷口位置测得的流体 δ#super[66];Zn 值范围为 0.00 至 1.04 ‰，较高且变化较大的值与较低温度相关（John 等人，2008 年）。有人认为，同位素轻闪锌矿的地下沉淀是流体成分变化的主要控制因素，这得到了对流体 δ#super[66];Zn 较低或相似的喷口烟囱硫化物的观察的支持。提出了类似的深层闪锌矿沉淀机制来解释瓜德罗普岛 La Soufrière 火山温泉水的高 δ#super[66];Zn (\~0.70 ‰)（Chen 等人，2014 年），这与使用分子动力学计算的 Zn 水复合物的同位素分馏一致（Black 等人，2011 年；Ducher 等人，2018 年）。

#heading(level: 2, outlined: true, bookmarked: true)[5 热液成矿系统中的锌同位素]

热液过程可使硫化物 δ#super[66];Zn 变化高达 0.9 ‰（Wilkinson 等人，2005a；Mason 等人，2005；John 等人，2008）。然而，对同位素分馏控制的了解仍然有限。下面，我考虑了迄今为止报告的一系列热液矿床的结果，并总结了当前的知识状况。

#heading(level: 3, outlined: true, bookmarked: true)[5.1 沉积物中的锌铅矿床]

几项研究调查了沉积物中贱金属矿床的深成锌同位素变化。第一项此类研究调查了对爱尔兰锌铅矿田闪锌矿锌同位素组成的可能控制（Wilkinson 等人，2005a）。对锌同位素变化的四种可能的控制进行了评估：（1）金属源区的成分变化； (2)多种锌源； (3)沉淀温度； (4)沉淀机理。获得的 δ#super[66];Zn 值范围为 -0.17 至 0.64 ‰，其中一个异常值为 1.33 ‰，涵盖了陆地变化（图 2）。尽管与其他硫化物数据很大程度上重叠，但与大多数岩石样本相比，爱尔兰闪锌矿的平均成分（0.15 ± 0.19 ‰，1σ；忽略异常值）的同位素成分较轻。

这项研究表明，闪锌矿的锌同位素组成与流体温度、盐度或可能的烃源岩之间没有明确的关系。威尔金森等人。 (2005a) 得出结论，基于 δ#super[66];Zn 的空间变异性，分馏是通过闪锌矿沉淀引起的，在快速过饱和期间具有推断的负动力学同位素效应。因此，当流体通过矿床向上和向外迁移时，通过瑞利分馏过程演变成较重的同位素成分，生成具有高 δ#super[66];Zn 的晚期和/或远端闪锌矿（图 3）。

#fig("3", [开放系统瑞利分馏模型解释爱尔兰锌铅矿田闪锌矿 δ#super[66];Zn 值的范围和空间分布。该模型受到包含测量的 δ#super[66];Zn 总范围的强加要求的限制，假设起始流体成分与下古生界基底杂砂岩样品确定的成分相同（Crowther 2007），假设从这些推断的烃源岩中 100% 提取（Wilkinson 等人，2005b）和瞬时平衡闪锌矿流体分馏因子 ε根据 Veeramani 等人的实验数据，(δ#super[66];Zn#sub[mineral]; − δ#super[66];Zn#sub[fluid];) 为 -0.3。 （2015）。来自 Wilkinson 等人的样本数据。 （2005a；未发表），Gagnevin 等人。 （2012）和克劳瑟（2007）。直方图显示了闪锌矿测量的 δ#super[66];Zn 范围，突出显示了第 90 个百分位数；大多数矿石都在这个范围内，并且根据模型，可能是在溶液中 0 至 80% 的锌沉淀后形成的。 Gagnevin 等人的散装闪锌矿精矿数据给出了“矿石平均”成分。 (2012) 表明平均矿石成分与溶液中约 25-55% 的锌被去除后沉淀一致。来自 Lisheen 矿床 Derryville 区支线断层的横断层（Wilkinson，未发表）的空间受限样本，在 x 轴上以红色的线性距离刻度任意绘制，可以用侧流过程中闪锌矿从批量流体中逐渐沉淀的方式来解释，最远端的闪锌矿（位于 730 m 处，位于矿体边缘）的成分与大约形成后的形成一致。 80%的锌已经从到达该点的批次流体中沉淀出来，即整个矿体的沉积效率为80%。测得的最极端 δ#super[66];Zn 值是 Galmoy 矿床的 1.33 ‰，这可以通过相对较近但非常晚期的孔洞中极少量闪锌矿的沉淀来解释，这些闪锌矿来自已经在溶液中沉积了大部分（\~99%）原始锌的流体。近端样品中模型线上方绘制的数据可以通过矿体核心溶液中高比例锌的快速、不平衡沉淀来解释，因此闪锌矿成分接近初始溶液δ#super[66];Zn 值。尽管该模型存在许多不确定性，但它证明了如何通过流动过程中的瑞利分馏过程来解释 δ#super[66];Zn 增加的空间和时间趋势。因此，观察到的δ#super[66];Zn从热液矿床中心向外增加的规律具有坚实的理论基础，可用于勘查。因此，发现少量的重同位素闪锌矿（或受痕量闪锌矿控制的具有高 δ#super[66];Zn 的整个岩石）可能表明附近其他地方闪锌矿的广泛沉淀。预计 δ#super[66];Zn 朝向矿石的梯度下降], "ch15_fig03.svg", width: 15.40cm)

加涅文等人。 (2012) 后续工作对爱尔兰 Navan 矿床进行了具体调查，发现 δ#super[66];Zn 与闪锌矿中的 δ#super[56];Fe 和 δ#super[34];S 相关。他们将其解释为闪锌矿沉淀期间负动力学 Zn（和 Fe）同位素分馏的结果，加上涉及对比 δ#super[34];S 流体的流体混合的相关过程。他们的闪锌矿散装精矿样品的平均 δ#super[66];Zn 为 0.01 ‰，证实了爱尔兰闪锌矿的平均同位素组成相对较轻，并表明普通矿石的 δ#super[66];Zn 低于通常在较粗晶闪锌矿晶粒中发现的δ#super[66];Zn，后者更适合钻探进行同位素分析。

在对红狗沉积物中的 Zn-Pb 区的研究中，Kelley 等人。 (2009) 关于闪锌矿中锌同位素分馏的控制得出了类似的结论。来自页岩块状硫化物和地层下脉角砾岩矿床的样品显示 δ#super[66];Zn 值范围为 0.00 至 0.60 ‰。在脉状角砾岩中观察到最低值，并且地层上覆（但结构上移位）矿床显示出 δ#super[66];Zn 从南向北增加的系统趋势（Main-Aqqaluk-Paalaaq-Anarraaq）。 δ#super[66];Zn 值与闪锌矿 Fe/Mn 呈负相关，并且在低铜闪锌矿中往往较高，这与靠近主要热液管道的具有较低 δ#super[66];Zn 的闪锌矿的沉淀一致。据推测，硫化物沉淀过程中的瑞利分馏导致轻锌同位素优先掺入在较深层（脉角砾岩）且靠近矿体主要流体管道形成的最早闪锌矿中。随后，具有较高 δ#super[66];Zn 的硫化物在流路的较浅和/或更远端部分沉淀。

最近，高等人。 （2018）报告了中国东升庙沉积物中的巨型锌铅矿床的类似趋势。 δ#super[66];Zn 变化范围为0.17\~0.40‰，主矿体内δ#super[66];Zn 呈从西南向东北递增的横向趋势。硫化矿石的铅同位素同质性表明，只有一个重要的金属来源，因此排除了多种金属来源的混合来控制这种模式。结论是，对空间变化最可能的控制是热液流动过程中的瑞利分馏，较轻的锌同位素优先结合到最早的硫化物中沉淀。

周等人。 (2014a, b) 研究了中国西南部川滇黔铅锌成矿省的天桥、板板桥和山树林碳酸盐岩铅锌矿床。这些矿床与逆断层相关的白云石化有关，可能属于密西西比河谷类型。所有三个矿床连续沉积阶段的闪锌矿都表现出 δ#super[66];Zn 值在 -0.26 至 0.71‰ 范围内增加。此外，天桥1号矿体核心部δ#super[66];Zn值低于外围。这两种趋势都与渐进沉淀过程中的动力学瑞利分馏效应一致，较早/较深的闪锌矿优先富集较轻的锌同位素。

#heading(level: 3, outlined: true, bookmarked: true)[5.2 火山蕴藏的大量硫化物矿床]

Mason 等人在对乌拉尔地区未变形泥盆纪亚历山大火山成因块状硫化物 (VHMS) 矿床的研究中。 (2005) 发现，脉网中富含黄铜矿的样品的 δ#super[66];Zn 相对于含闪锌矿样品（-0.03 至 0.08 ‰）低约 0.4 ‰（-0.43 至 -0.10 ‰），并将其归因于同位素轻 Zn 在沉淀过程中平衡分配到黄铜矿中。或者，在富含黄铜矿的样品（“Cu-Zn 矿石”；图 2）中测得的锌可能主要包含在少量闪锌矿中；在这种情况下，较低的 δ#super[66];Zn 可以通过轻锌同位素在更近端和更高温度的网状闪锌矿中优先沉淀来解释。在通风烟囱样品中，δ#super[66];Zn 向烟囱边缘增加了 0.26 ‰（-0.03 至 0.23 ‰），这可能是由温度变化（因此分馏因子）或瑞利蒸馏引起的。碎屑硫化物样品大多含有 \< 15% 闪锌矿，同位素较轻（-0.30 至 -0.05 ‰），可能是由于黄铜矿作为 Zn 主体占主导地位，或沉积后海底氧化溶解和再沉淀导致 δ#super[66];Zn 相对于原生硫化物发生系统性负移。

#heading(level: 3, outlined: true, bookmarked: true)[5.3 脉状锌铅矿床]

唯一被调查的脉型矿床是藏南的扎西康锑铅锌银矿床（Wang 等，2017，2018）。这种断层/矿脉控制的矿床的起源存在争议，有人提出了岩浆-热液（Duan 等人，2016）和岩浆-热液叠印的 SEDEX（Wang 等人，2017）起源。硫化物的 δ#super[66];Zn 值范围为 -0.03 至 0.38 ‰（图 2），无法区分这些替代品。注意到通过部分共生沉淀序列减少 δ#super[66];Zn 的趋势​​，尽管提出的沸腾与矿物沉淀作为对照的解释（Wang 等人，2018）与提出的瑞利蒸馏模型不一致，并且没有记录相分离的独立证据。

#heading(level: 3, outlined: true, bookmarked: true)[5.4 斑岩型及其他矿床]

迄今为止，仅在斑岩系统中对来自智利丘基卡马塔的黄铜矿进行了一次 δ#super[66];Zn 测定。这返回了 0.19 ‰ 的典型地壳值（Maréchal 等人，1999）。在斑岩矿床中，重点是原生矿金属、铜和钼（参见 Cooke 等人，2014 年；Mathur 和 Zhao，2023 年）。截至撰写本文时，尚未研究过以锌为主要或次要成分的其他矿床类型。

#heading(level: 2, outlined: true, bookmarked: true)[6 讨论]

#heading(level: 3, outlined: true, bookmarked: true)[6.1 识别金属来源]

尽管有相反的建议，但至少在目前，锌同位素测量不太可能被用来确定热液矿床的金属来源。主要原因是陆地储层的成分变化范围很窄，而且沉积过程中引入的变化明显更大。除此之外，几乎没有关于锌同位素在热液提取过程中如何被分馏或在输运过程中如何可能被改变的信息。因此，很难从样品中识别主要源信号，其中沿着系统流路可能发生各种分级步骤（图 1）。一个例外可能是锌来源于碳酸盐岩，因为这些岩石往往具有相当独特的重同位素成分（图 2）。因此，诸如围岩金属来源对于矽卡岩矿床的可能重要性以及来自不同含水层成分的金属的潜在来源对 MVT 矿床金属品位的影响等问题——特别是碳酸盐含水层和富锌矿床之间的明显关系（Sverjensky 1984）——可能是可以处理的。

#heading(level: 3, outlined: true, bookmarked: true)[6.2 沉淀效率]

如果源流体成分已知或可以推断，沉淀矿石矿物的同位素成分可以为沉积效率提供线索——沉积效率是矿石研究中的一个关键参数，但迄今为止几乎不可能对其进行限制。流体和矿物之间的任何分馏都会导致所沉积矿物的同位素组成发生逐渐变化。由于储层效应，矿体中一批流体的局部高度沉淀将导致矿石的平均同位素组成接近输入流体组成（图3）。相比之下，较低程度的沉淀可能会产生广泛的、高度偏斜的分布，在负 Δ#sub[fluid-mineral]; 分馏的情况下，会产生 δ#super[66];Zn 低于输入流体的近端矿石，以及稍后沉淀的更远端矿石，其 δ#super[66];Zn 高于初始流体。例如，在上述爱尔兰沉积物中的锌铅矿床中，锌同位素成分的分散性和矿石透镜体内重同位素成分的轻微偏差可以反映开放系统中的中等沉淀效率。

#heading(level: 3, outlined: true, bookmarked: true)[6.3 深成同位素分带]

从图 2 所示的全球汇编中，可以普遍观察到，以 Fe-Cu 或 Cu-Zn 硫化物为主的含铜矿石（混合矿物学样品）中的 δ#super[66];Zn 始终较低。鉴于从 Alexandrinka VHMS 矿床中分离出来的黄铜矿返回了迄今为止测得的一些最低 δ#super[66];Zn 值（Mason 等人，2005 年），人们可以得出结论，替代到黄铜矿结构中的 Zn 可能处于有利于轻同位素的成键环境中。这意味着，由于较高温度下黄铜矿丰度的增加，铜锌矿石的测量可能会显示出向系统核心方向较低 δ#super[66];Zn 的系统性转变。作为一种工具，其用途有限，因为测定和硫化物分区模式将是观察相同趋势的更简单且更便宜的方法。然而，如果此类样品中的微量闪锌矿控制了特征，则意味着闪锌矿可以记录从热液系统的高温核心到闪锌矿占主导地位的典型较低温度区域的系统分区。

根据对低温、沉积物中的 Zn-Pb 系统的现有研究，锌同位素似乎在矿石形成过程中以这种方式系统地分馏。在迄今为止完成的所有案例研究中，据推断，轻锌同位素优先掺入闪锌矿中（α#sub[sphalerite-fluid]; \< 1），因此流体（以及后来从中沉淀出来的闪锌矿）在时间和空间上向更重的成分演化（图 3、4）。这种行为与现代热液环境中观察到的现象一致（例如 John 等人，2008）。这种系统的分馏为开发可利用矿体周围闪锌矿（以及可能含有微量闪锌矿或其他含锌矿物的蚀变岩）中δ#super[66];Zn分带模式的勘查工具提供了理论基础（图4）。就爱尔兰矿石系统而言，有证据表明 δ#super[66];Zn 在整个系统中垂直向上以及在各个矿体之间横向变化，这种趋势可以使用瑞利型分馏方法进行建模（图 3）。

#figc("4", [卡通横截面说明了热液锌矿床中可能形成的锌同位素分带。地质学大致基于 SEDEX 型系统，但趋势适用于脉状热液矿床。色标说明了 δ#super[66];Zn 的模式，可以在闪锌矿矿物分离物中或在整个岩石中观察到，其中主要到痕量闪锌矿在样品的 Zn 预算中占主导地位。位于矿体边缘或沿逃逸构造发育的远端矿化被分馏为较重的同位素成分。后期的叠印矿化也可能是重同位素的。如果弱矿化卫星前景是由类似源流体的有限沉淀形成的，则它们可能具有与矿体中的近端闪锌矿相似的成分], {
  canvas({
// 图 15.4  沉积岩容矿型锌矿体周围 δ⁶⁶Zn 分带示意（重绘，中文标注）
let ink = rgb("#263238")
let host = rgb("#eceff1")
let layerc = rgb("#b0bec5")
let red = rgb("#b03a2e")

// 围岩与沉积层理
draw.rect((-5.8, -3.5), (3.3, 3.7), fill: host, stroke: 0.5pt + ink)
for k in range(0, 13) {
  let y = -3.25 + k * 0.56
  draw.line((-5.75, y), (3.25, y + 0.04 * calc.sin(k * 1.7)), stroke: 0.35pt + layerc)
}
// 断层 / 流体通道
draw.line((0.25, -3.5), (0.55, -1.4), (0.85, 0.15), stroke: 2.0pt + rgb("#5c6bc0"))
draw.line((0.25, -3.5), (0.55, -1.4), (0.85, 0.15), stroke: 0.7pt + rgb("#283593"))
// 热液羽状体（由外向内：蓝—绿—黄—橙—红）
draw.line((0.35, -3.45), (-0.4, -2.35), (-0.75, -1.25), (-1.0, -0.35), (-0.55, 0.15), (0.35, 0.45), (1.55, 0.35), (2.05, -0.25), (1.95, -1.3), (1.35, -2.25), (0.8, -3.45), close: true, fill: rgb("#63b7e6"), stroke: none)
draw.line((0.42, -3.3), (-0.25, -2.25), (-0.55, -1.2), (-0.72, -0.3), (-0.3, 0.18), (0.45, 0.35), (1.35, 0.25), (1.7, -0.3), (1.55, -1.25), (1.05, -2.2), (0.72, -3.3), close: true, fill: rgb("#7bc96f"), stroke: none)
draw.line((0.48, -3.05), (-0.05, -2.1), (-0.3, -1.1), (-0.4, -0.25), (-0.05, 0.16), (0.55, 0.25), (1.05, 0.12), (1.28, -0.35), (1.12, -1.15), (0.75, -2.0), (0.6, -3.0), close: true, fill: rgb("#f4e04d"), stroke: none)
draw.line((0.52, -2.7), (0.1, -1.9), (-0.08, -1.0), (-0.12, -0.15), (0.15, 0.15), (0.62, 0.18), (0.95, 0.02), (0.88, -0.35), (0.78, -1.05), (0.58, -1.85), (0.55, -2.7), close: true, fill: rgb("#f39c12"), stroke: none)
draw.line((0.55, -1.5), (0.28, -0.8), (0.22, -0.1), (0.45, 0.12), (0.78, 0.05), (0.78, -0.45), (0.62, -0.95), (0.58, -1.45), close: true, fill: rgb("#d9472b"), stroke: none)
// 主矿体（黑色透镜）与卫星矿体（紫色透镜）
draw.line((0.55, 1.25), (1.55, 1.05), (2.45, 1.28), (1.75, 1.58), (0.62, 1.5), close: true, fill: rgb("#263238"), stroke: 0.4pt + ink)
draw.line((-4.3, 1.52), (-3.65, 1.28), (-2.95, 1.42), (-3.45, 1.75), (-4.1, 1.72), close: true, fill: rgb("#6a1b9a"), stroke: 0.35pt + ink)
draw.line((-1.45, 1.5), (-1.05, 1.05), (-0.62, 0.55), stroke: 0.8pt + ink, mark: (end: "stealth", scale: 0.32))
// 矿体与热液的指示线
draw.content((-3.55, 2.25), text(size: 7.3pt, fill: ink)[卫星矿体], anchor: "center")
draw.line((-3.55, 2.02), (-3.6, 1.82), stroke: 0.55pt + ink)
draw.content((1.45, 2.35), text(size: 7.4pt, fill: ink)[矿体], anchor: "center")
draw.line((1.45, 2.12), (1.48, 1.66), stroke: 0.55pt + ink)
draw.content((1.6, 3.25), text(size: 7.1pt, fill: ink)[弱矿化远景区], anchor: "center")
draw.line((1.75, 3.02), (2.1, 2.35), (2.4, 1.65), stroke: 0.65pt + ink, mark: (end: "stealth", scale: 0.34))
draw.content((2.25, 1.95), text(size: 6.1pt, fill: ink)[氧化还原锋面], anchor: "west")
draw.line((0.35, -3.1), (0.55, -1.25), stroke: 0.7pt + ink, mark: (end: "stealth", scale: 0.32))
draw.content((-0.75, -3.2), text(size: 7.0pt, fill: ink)[含金属热液流体], anchor: "center")
draw.content((-2.9, -1.9), text(size: 6.7pt, fill: ink)[盆地卤水向上运移], anchor: "center")
draw.line((-2.1, -1.55), (-0.35, -0.8), stroke: 0.65pt + rgb("#283593"), mark: (end: "stealth", scale: 0.32))
// 右侧色标
draw.rect((3.65, -1.7), (3.95, 2.75), fill: white, stroke: 0.45pt + ink)
let cols = (rgb("#3b83bd"), rgb("#2e9e5b"), rgb("#f1c40f"), rgb("#e67e22"), rgb("#d9472b"), rgb("#8e2a86"), rgb("#5c1a5c"))
let vals = (-0.1, 0.0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6)
for i in range(7) {
  let y0 = -1.7 + i * (4.45 / 7)
  draw.rect((3.65, y0), (3.95, y0 + 4.45 / 7), fill: cols.at(6 - i), stroke: none)
}
for (i, v) in vals.enumerate() {
  let y = -1.7 + i * (4.45 / 7)
  draw.line((3.95, y), (4.06, y), stroke: 0.35pt + ink)
  draw.content((4.14, y), text(size: 6.2pt, fill: ink)[#v], anchor: "west")
}
draw.content((4.55, 3.42), text(size: 6.8pt, fill: ink)[δ⁶⁶Zn（‰）], anchor: "center")
draw.content((4.55, 3.08), text(size: 6.1pt, fill: ink)[MC-ICP-MS], anchor: "center")
// 图例框
draw.rect((3.55, -3.15), (5.95, -2.05), fill: white, stroke: 0.35pt + luma(160))
draw.content((4.75, -2.35), text(size: 6.1pt, fill: ink)[相对流体：；轻 Zn → 重 Zn], anchor: "center")
draw.content((4.8, -2.88), text(size: 6.0pt, fill: ink)[矿体中心富集重 Zn], anchor: "center")
  })
}, width: 90%)

#heading(level: 3, outlined: true, bookmarked: true)[6.4 表生同位素分带]

类似地，在现有硫化物矿床的表生改造中，预测大多数表生矿物中 δ#super[66];Zn 会增加，其中 Zn 在相对较强的 Zn-O 键中四面体配位（α#sub[secondary mineral-sphalerite]; \> 1），可以产生同位素重的表生矿石，但具有外围或共生晚期表生 Zn 矿物，这些矿物由于优先去除 δ#super[66];Zn 值而具有较低的 δ#super[66];Zn 值。通过早期沉淀从流体中分离出重锌同位素（Mondillo 等人，2018）。

#heading(level: 2, outlined: true, bookmarked: true)[7 总结与结论]

一般而言，非传统稳定同位素的研究以及特别是应用于矿床的研究仍处于起步阶段。很明显，热液矿床中的同位素组成变化比任何其他陆地环境中都大。这使得它们对进一步的研究特别有趣。一些研究推断了矿石矿物沉淀过程中锌的系统分馏过程中瑞利蒸馏过程的可能性。如果这个一般过程得到证实，它将开辟许多可能的应用，同位素系统学有可能跟踪穿过沉积物并进入“排出”区域（图 1）（废矿液的区域）的流动路径。

目前，解释矿石金属同位素分馏模式的模型受到限制，特别是因为流体矿物分馏的实验数据有限，并且缺乏关于平衡或动力学分馏是否可能占主导地位的知识。在低温系统中生物介导的锌分馏还存在额外的复杂性（例如 Wanty 等人，2013）。因此，目前的解释在某种程度上是推测性的，需要精心设计的实验研究来测量金属提取、输运和金属硫化物沉积的相关热液条件下的同位素分馏（图1）。一旦这些可用，定量建模将能够更好地测试自然数据集的替代假设。

尽管存在目前的局限性，此处总结的锌数据表明了矿石金属稳定同位素研究可能提供的新见解类型。随着时间的推移，这些同位素系统可能会为测试金属传输和沉积模型提供强大的新工具，从而改进基本上支撑所有现代矿物勘查的矿床模型。更直接地，瑞利蒸馏过程的操作可能会产生有助于解开复杂流动路径的模式，并产生可用于引导至热液系统中心的同位素梯度。如果存在同位素对比，例如侵入碳酸盐序列的岩浆，就有可能在岩浆热液系统边缘识别岩浆和围岩衍生金属之间的混合。

尽管存在这些机会，但事实仍然是，地球化学工具要想在矿产勘查行业中得到广泛采用，它需要便宜、快速，并且不需要高水平的技术知识来应用。锌同位素测量和随后的数据解释目前不满足这些要求。这意味着在可预见的将来，使用锌同位素分区的矢量化不太可能成为广泛使用的方法。即使是基于矿物微量元素化学的有效工具，虽然更容易应用，但仍然只是逐渐被主要勘查者采用（例如，Cooke 等人，2020a,b；Wilkinson 等人，2020），因为它们被认为成本相对较高，且实施缓慢（周转时间约为 6 周）。锌同位素在不久的将来对热液系统研究所能做出的最重要贡献可能是帮助解决传统数据集无法解决的有关热液过程的突出问题，例如了解从源岩中提取金属、追踪流动路径和确定沉积效率的控制。

#heading(level: 2, outlined: true, bookmarked: true)[参考文献]
#block(width: 100%, above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt)
  #bibitem(1, [Albarède F (2004) The stable isotope geochemistry of copper and zinc. Rev Mineral Geochem 55:409–427])
  #bibitem(2, [Albarède F, Beard BL (2004) Analytical methods for nontraditional isotopes. Rev Mineral Geochem 55:113–152])
  #bibitem(3, [Archer C, Andersen MB, Cloquet C, Conway TM, Dong S, Ellwood M, Moore R, Nelson J, Rehkämper M, Rouxel O, Samanta M, Shin K-C, Sohrin Y, Takano S, Wasylenki L (2017) Inter-calibration of a proposed new primary reference standard AA-ETH Zn for zinc isotopic analysis. J Anal at Spectrom 32:415–419])
  #bibitem(4, [Bentahila Y, Ben Othman D, Luck J-M (2008) Strontium, lead and zinc isotopes in marine cores as tracers of sedimentary provenance: a case study around Taiwan orogen. Chem Geol 248:62–82])
  #bibitem(5, [Black JR, Kavner A, Schauble EA (2011) Calculation of equilibrium stable isotope partition function ratios for aqueous zinc complexes and metallic zinc. Geochim Cosmochim Acta 75:769–783])
  #bibitem(6, [Chapman JB, Mason TFD, Weiss DJ, Coles BJ, Wilkinson JJ (2006) Chemical separation and isotopic variations of Cu and Zn from five geological reference materials. Geostand Geoanal Res 30:5–16])
  #bibitem(7, [Chen H, Savage P, Teng FZ, Helz RT, Moynier F (2013) No zinc isotope fractionation during magmatic differentiation and the isotopic composition of the bulk Earth. Earth Planet Sci Lett 369:34–42])
  #bibitem(8, [Chen J-B, Gaillardet J, Dessert C, Villemant B, Louvat P, Crispi O, Birck J-L, Wang Y-N (2014) Zn isotope compositions of the thermal spring waters of La Soufrière volcano, Guadeloupe island. Geochim Cosmochim Acta 127:67–82])
  #bibitem(9, [Cloquet C, Carignan J, Lehmann M, Vanhaecke F (2008) Variation in the isotopic composition of zinc in the natural environment and the use of zinc isotopes in biogeosciences: a review. Anal Bioanal Chem 390:451–463])
  #bibitem(10, [Conway TM, John SG (2015) The cycling of iron, zinc and cadmium in the North East Pacific Ocean—insights from stable isotopes. Geochim Cosmochim Acta 164:262–283])
  #bibitem(11, [Cooke DR, Hollings P, Wilkinson JJ, Tosdal RM (2014) Geochemistry of porphyry deposits. In: Treatise on geochemistry, 2nd edn, vol 13, pp 357–381])
  #bibitem(12, [Cooke DR, Agnew P, Hollings P, Baker M, Chang Z, Wilkinson JJ, Ahmed A, White NC, Zhang L, Thompson J, Gemmell JB, Chen H (2020a) Recent advances in the application of mineral chemistry to exploration for porphyry copper–gold–molybdenum deposits: detecting the geochemical fingerprints and footprints of hypogene mineralization and alteration. Geochem Environ Explor Anal 20:176–188. https:\/\/doi.org/10.1144/geochem2019-039])
  #bibitem(13, [Cooke DR, Wilkinson JJ, Baker M, Agnew P, Phillips J, Chang Z, Chen H, Wilkinson CC, Inglis S, Martin H (2020b) Using mineral chemistry to aid exploration—a case study from the Resolution porphyry Cu-Mo deposit, Arizona. Econ Geol 115:813–840])
  #bibitem(14, [Crowther HL (2007) A zinc isotope and trace element study of the Irish Zn-Pb orefield. Unpublished PhD thesis, Imperial College, University of London, 361 p])
  #bibitem(15, [Duan J, Tang J, Lin B (2016) Zinc and lead isotope signatures of the Zhaxikang Pb-Zn deposit, South Tibet: implications for the source of the ore-forming metals. Ore Geol Rev 78:58–68])
  #bibitem(16, [Ducher M, Blanchard M, Balan E (2018) Equilibrium isotopic fractionation between aqueous Zn and minerals from first-principles calculations. Chem Geol 483:342–350])
  #bibitem(17, [Fujii T, Moynier F, Pons ML, Albarède F (2011) The origin of Zn isotope fractionation in sulfides. Geochim Cosmochim Acta 75:7632–7643])
  #bibitem(18, [Gagnevin D, Boyce AJ, Barrie CD, Menuge JF, Blakeman RJ (2012) Zn, Fe and S isotope fractionation in a large hydrothermal system. Geochim Cosmochim Acta 88:183–198])
  #bibitem(19, [Gao Z, Zhu K, Sun J, Luo Z, Bao C, Tang C, Ma J (2018) Spatial evolution of Zn-Fe-Pb isotopes of sphalerite within a single ore body: a case study from the Dongshengmiao ore deposit, Inner Mongolia, China. Mineral Deposita 53:55–65])
  #bibitem(20, [John SG, Geis RW, Saito MA, Boyle EA (2007) Zinc isotope fractionation during high-affinity and low-affinity zinc transport by the marine diatom Thalassiosira oceanica. Limnol Oceanog 52(6):2710–2714])
  #bibitem(21, [John SG, Rouxel OJ, Craddock PR, Engwall AM, Boyle EA (2008) Zinc stable isotopes in seafloor hydrothermal vent fluids and chimneys. Earth Planet Sci Lett 269:17–28])
  #bibitem(22, [John SG, Helgoe J, Townsend E (2018) Biogeochemical cycling of Zn and Cd and their stable isotopes in the Eastern Tropical South Pacific. Marine Chem 201:256–262])
  #bibitem(23, [Johnson CM, Beard BL, Albarède F (eds) (2004) Geochemistry of non-traditional stable isotopes. Rev Mineral Geochem 55:454])
  #bibitem(24, [Kelley KD, Wilkinson JJ, Chapman JB, Crowther HL, Weiss DJ (2009) Zinc isotopes in sphalerite from base metal deposits in the Red Dog district, northern Alaska. Econ Geol 104:767–773])
  #bibitem(25, [Kunzmann M, Halverson GP, Sossi PA, Raub TD, Payne JL, Kirby J (2013) Zn isotope evidence for immediate resumption of primary productivity after snowball Earth. Geology 41:27–30])
  #bibitem(26, [Little SH, Sherman DM, Vance D, Hein JR (2014) Molecular controls on Cu and Zn isotopic fractionation in Fe–Mn crusts. Earth Planet Sci Lett 396:213–222])
  #bibitem(27, [Maréchal CN, Télouk P, Albarède F (1999) Precise analysis of copper and zinc isotopic compositions by plasma-source mass spectrometry. Chem Geol 156:251–273])
  #bibitem(28, [Maréchal CN, Nicolas E, Douchet C, Albarède F (2000) Abundance of zinc isotopes as a marine biogeochemical tracer. Geochem Geophys Geosyst 1:1015. https:\/\/doi.org/10.1029/1999GC000029])
  #bibitem(29, [Mason TFD, Weiss DJ, Chapman JB, Wilkinson JJ, Tessalina SG, Spiro B, Horstwood MSA, Spratt J, Coles BJ (2005) Zn and Cu isotopic variability in the Alexandrinka volcanic-hosted massive sulfide (VHMS) ore deposit, Urals, Russia. Chem Geol 221:170–187])
  #bibitem(30, [Mathur R, Wang D (2019) Transition metal isotopes applied to exploration geochemistry: insights from Fe, Cu and Zn. In: Decree S, Robb L (eds) Ore deposits: origin, exploration and exploitation. Wiley, New York, pp 167–183])
  #bibitem(31, [Mathur R, Zhao Y (2023) Copper isotopes used in mineral exploration. In: Huston DL, Gutzmer J (eds) Isotopes in economic geology, metallogensis and exploration. Springer, Berlin (this volume)])
  #bibitem(32, [Moeller K, Schoenberg R, Pedersen R-B, Weiss D, Dong S (2012) Calibration of the new certified reference materials ERM-AE633 and ERM-AE647 for copper and IRMM-3702 for zinc isotope amount ratio determinations. Geostand Geoanal Res 36:177–199])
  #bibitem(33, [Mondillo N, Wilkinson JJ, Boni M, Weiss DJ, Mathur R (2018) A global assessment of Zn isotope fractionation in secondary Zn minerals from sulfide and non-sulfide ore deposits and model for fractionation control. Chem Geol 500:182–193])
  #bibitem(34, [Moynier F, Vance D, Fujii T, Savage P (2017) The isotope geochemistry of zinc and copper. Rev Mineral Geochem 82:543–600])
  #bibitem(35, [Pichat S, Douchet C, Albarède F (2003) Zinc isotope variations in deep-sea carbonates from the eastern equatorial Pacific over the last 175 ka. Earth Planet Sci Lett 210:167–178])
  #bibitem(36, [Ponzevera E, Quétel CR, Berglund M, Taylor PDP, Evans P, Loss RD, Fortunato G (2006) Mass discrimination during MC-ICPMS isotopic ratio measurements: investigation by means of synthetic isotopic mixtures (IRMM-007 series) and application to the calibration of natural-like zinc materials (including IRMM-3702 and IRMM-651). J Am Soc Mass Spectr 17:1413–1428])
  #bibitem(37, [Rosman KJR, Taylor PDP (1998) Isotopic compositions of the elements. Pure Appl Chem 70:217–235])
  #bibitem(38, [Sossi PA, Halverson GP, Nebel O, Eggins SM (2015) Combined separation of Cu, Fe and Zn from rock matrices and improved analytical protocols for stable isotope determination. Geostand Geoanal Res 39:129–149])
  #bibitem(39, [Spinks SC, Uvarova Y (2019) Fractionation of Zn isotopes in terrestrial ferromanganese crusts and implications for tracing isotopically-heterogeneous metal sources. Chem Geol 529:119314])
  #bibitem(40, [Sverjensky DA (1984) Oilfield brines as ore-forming solutions. Econ Geol 79:23–37])
  #bibitem(41, [Vance D, Archer C, Bermin J, Kennaway G, Cox EJ, Statham PJ, Lohan MC, Ellwood MJ (2006) Zn isotopes as a new tracer of metal micronutrient usage in the oceans. Geochim Cosmochim Acta 70:A666])
  #bibitem(42, [Veeramani H, Eagling J, Jamieson-Hanes JH, Kong L, Ptacek CJ, Blowes DW (2015) Zinc isotope fractionation as an indicator of geochemical attenuation processes. Environ Sci Technol Lett 2:314–319])
  #bibitem(43, [Viers J, Oliva P, Nonelle A, Gelabert A, Sonke J, Freydier R, Gainville R, Dupre B (2007) Evidence of Zn isotopic frationation in a soil-plant system of a pristine tropical watershed (Nsimi, Cameroon). Chem Geol 239:124–137])
  #bibitem(44, [Wang D, Sun X, Zheng Y, Wu S, Xia S, Chang H, Yu M (2017) Two pulses of mineralization and genesis of the Zhaxikang Sb–Pb–Zn–Ag deposit in southern Tibet: constraints from Fe–Zn isotopes. Ore Geol Rev 84:347–363])
  #bibitem(45, [Wang D, Zheng Y, Mathur R, Wu S (2018) The Fe–Zn isotopic characteristics and fractionation models: implications for the genesis of the Zhaxikang Sb–Pb–Zn–Ag deposit in southern Tibet. Geofluids 2197891. https:\/\/doi.org/10.1155/2018/2197891])
  #bibitem(46, [Wanty RB, Podda F, De Giudici G, Cidu R, Lattanzi P (2013) Zinc isotope and transition-element dynamics accompanying hydrozincite biomineralization in the Rio Naracauli, Sardinia, Italy. Chem Geol 337–338:1–10])
  #bibitem(47, [Wilkinson JJ, Weiss DJ, Mason TFD, Coles BJ (2005a) Zinc isotope variation in hydrothermal systems: preliminary evidence from the Irish Midlands ore field. Econ Geol 100:583–590])
  #bibitem(48, [Wilkinson JJ, Everett CE, Boyce AJ, Gleeson SA, Rye DM (2005b) Intracratonic crustal seawater circulation and the genesis of subseafloor zinc-lead mineralization in the Irish orefield. Geology 33:805–808])
  #bibitem(49, [Wilkinson JJ, Baker MJ, Cooke DR, Wilkinson CC (2020) Exploration targeting in porphyry Cu systems using propylitic mineral chemistry: a case study of the El Teniente deposit, Chile. Econ Geol 115:771–791])
  #bibitem(50, [Zhou J-X, Huang Z-L, Zhou M-F, Zhu X-K, Muchez P (2014a) Zinc, sulfur and lead isotopic variations in carbonate-hosted Pb–Zn sulfide deposits, southwest China. Ore Geol Rev 58:41–54])
  #bibitem(51, [Zhou J-X, Huang Z-L, Lu Z-C, Zhu X-K, Gao J-G, Mirnejad H (2014b) Geology, isotope geochemistry and ore genesis of the Shanshulin carbonate-hosted Pb–Zn deposit, southwest China. Ore Geol Rev 63:209–225])
]
