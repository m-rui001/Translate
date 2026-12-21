#import "../template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

#heading(level: 1, outlined: true, bookmarked: true)[第 2 章　矿床放射性测年：理论和方法]
#block(width: 100%, above: 0.1em, below: 1.0em)[
  #set par(first-line-indent: 0pt)
  #text(size: 10.2pt, fill: luma(55))[Massimo Chiaradia]
]
#heading(level: 2, outlined: true, bookmarked: true)[摘要]
自史前时代起，金属矿床就为人类社会的发展做出了贡献，如今已成为前所未有的技术发展的支柱之一。为了了解金属矿床是如何形成的，从而构建可作为勘查指南的遗传模型，确定矿床的年龄是所需的最重要的信息之一。最近，很明显，确定矿化事件的持续时间可以提供有关某些矿床如何形成的有价值的信息，从而改善遗传模型。对矿石矿物或在空间和时间上与矿化明显相关的其他矿物进行放射性测年是确定矿床年代的最准确和精确的工具。本介绍性章节总结了关于矿床测年为何重要以及如何通过不同方法实现这一点的基本概念。它说明了不同方法之间的基本差异，并作为对以下各章中具体定年方法的更详细描述的介绍。

#heading(level: 2, outlined: true, bookmarked: true)[1 引言]

金属矿床是地球表面几公里内金属商品的异常堆积，其浓度明显高于其平均地壳含量，并且其矿物学形式使其具有经济和冶金上的可开采性（例如，Skinner 1997）。尽管地壳中的金属富集涉及各种地质过程，但大多数矿床中的金属（除了某些类型（例如正射岩浆矿床））都是由具有一系列温度和 pH 条件的水溶液沉淀出来的（例如，Seward 和 Barnes 1997）。这些水溶液可能直接来自冷却和/或上升的岩浆，也可能是改性海水、大气水或原生水，或所有上述流体和其他流体的混合物，具体取决于形成的矿床的类型（例如，Giggenbach 1997；Scott 1997；Mckibben 和 Hardie 1997）。金属从这些水溶液中的沉淀通常伴随着流体路径附近岩石的蚀变过程（例如，Reed 1997）。这是由于流体和与之相互作用的岩石之间的化学不平衡造成的。因此，矿化过程最终导致含金属矿石矿物（通常是硫化物和/或氧化物）和贫金属脉石矿物（例如碳酸盐、硫酸盐、硅酸盐）直接从热液中沉淀或通过流体-岩石反应替代预先存在的矿物相。

确定过去地壳中金属富集的时间有助于全面了解形成矿床的地质过程。确定矿化时间使我们能够将其与岩浆、变质、气候、生物、构造和/或地球动力学事件联系起来，这些事件是矿化过程的驱动因素。许多研究人员研究了矿床类型随时间的分布，强调它们与地球历史重大事件（例如超大陆组装、氧化事件、气候变化）的联系及其时间重现或独特性（Watson 1978；Veizer 等人 1989；Barley 和 Groves 1992；Goldfarb 等人 2001；Frimmel 2005；Heinrich 2015）。矿床地质年代学对于查明这些关系、评估其随时间的重复性并最终为在特定地质年代窗口内勘查不同矿床提供“预测”工具至关重要。

此外，建立矿化事件的时间尺度可以提高我们对导致金属沉淀的物理化学过程的理解，特别是金属沉淀发生的速率，它是系统能量及其随时间分布的函数（Weis et al. 2012; Chiaradia et al. 2013, 2014; Chelle-Michou et al. 2017; Chiaradia and Caricchi 2017; Chiaradia 2020）。

矿床的测年可以通过“间接”地层学方法（例如，古地磁学、化石组合、使用 C 和 Sr 同位素的同位素化学地层学）或“直接”绝对放射性测年方法（例如，U-Pb、Re-Os、#super[40];Ar/#super[39];Ar、K/Ar、Rb-Sr）来完成。应该强调的是，通过“间接”地层学方法获得的年龄最终是通过绝对放射性测年确定的，该测年建立了沉积在我们星球表面的沉积序列的地质时间尺度（Gradstein et al. 2020）。这种“间接”地层学方法只能应用于被解释或推断为同成岩或同沉积的矿床，例如，VHMS 矿床，可能但不一定是沉积物中的贱金属矿床和碳酸盐中的铅锌矿床（Symons 和 Sangster，1994 年；Leach 等人，2001 年）。对于非同沉积矿床，这些地层学方法只能让我们确定矿化年龄的上限和/或下限。识别矿化的同成岩或同沉积性质是一项艰巨的任务，特别是当较老的沉积物被随后的地质事件所覆盖时，可能会掩盖原始的结构关系（例如，参见关于赞比亚铜矿带年龄的争议：Sillitoe et al. 2017a, b; Hitzman and Broughton 2017; Muchez et al. 2017）。

确定矿床年龄的最准确和精确的方法是放射性测年，同时认识到，为了确定与矿化遗传相关的矿石或蚀变矿物的年代，对用于测年的矿物进行仔细的结构限制至关重要（例如，Chiaradia 等，2013）。准确性是指年龄测量值与“真实”值的接近程度，评估这一点并不容易，因为我们先验地不知道“真实”年龄是多少。准确性的估计可以通过测量已知的、经过认证的年龄的标准并评估我们的测量值与认证值的差距来完成。然而，如果未知样本受到开放系统行为的影响，此类测量并不能保证样本年龄是准确的。如下文将讨论的，几个参数可能影响年龄确定的准确性。精度表示我们可以对所测量的年龄赋予的不确定性，并且通常取决于所使用的分析工具的限制。

本章的目的是提供有关矿物、技术、用于金属矿床测年的放射性测年方法的准确性和精密度的基本信息。

#heading(level: 2, outlined: true, bookmarked: true)[2 放射性测年原理]

#heading(level: 3, outlined: true, bookmarked: true)[2.1 放射性衰变]

同位素是相同元素的核素，因此具有相同数量的质子但不同数量的中子的特征。放射性是自然不稳定的元素同位素发射亚原子粒子和能量的过程，导致质子和中子数量的变化，从而导致初始同位素转变为另一种元素的同位素（图1）（Rutherford和Soddy 1902a，b）。当放射性同位素在矿物形成时掺入其中时，它就成为一个自然时钟，可以确定过去发生这种掺入或矿物形成的时间。 Strutt (1905) 是第一个使用放射性作为地质年代学工具的人。虽然矿物的形成在人类生命的尺度上可能不是瞬时的，但在大多数地质事件的尺度上都是如此。放射性同位素时钟的工作原理是，在几种特定矿物中，某些元素的放射性同位素的含量足以用现有的分析技术和仪器（质谱仪）进行测量。随着时间的推移，这些放射性同位素（称为母体）会衰变，释放出各种形式的能量和亚原子粒子，并转化为其他元素的同位素（称为放射性子体），如果自矿物形成以来已经有足够的时间允许放射性同位素充分衰变，那么这些同位素也可以测量（图 1）。存在几种类型的放射性衰变（例如，α 和 β 衰变：图 1），并适用于不同的母体放射性同位素（更多详细信息，请参阅具体文献：例如，Faure 和 Mensing 2005；Dickin 2005；表 1）。放射性衰变的产物可能是稳定的（即非放射性的）子体同位素（典型的例子是 #super[187];Re 通过 β#super[−]; 衰变衰变为稳定的 #super[187];Os，或 #super[147];Sm 通过 α 衰变衰变为 #super[143];Nd）或子体同位素，它们本身就是放射性母体并衰变为另一个子体同位素，后者的典型例子是衰变链#super[238];U 到 #super[206];Pb，这是通过 α 和 β 衰变过程形成的一系列中间放射性子/母体同位素发生的，例如，

#eqn("1", $ ""^238 "U" arrow.r^alpha ""^234 "Th" arrow.r^beta ""^234 "Pa" arrow.r^beta ""^234 "U" arrow.r^alpha ""^230 "Th" $)

#fig("1", [α 和 β 衰变过程及其在核素表相关部分中的表达的图形示例], "ch02_fig01.jpg", width: 15.40cm)

#tabcap("1", [一些放射性系统衰变方案及其在矿床测年中的应用])
#block(width: 100%, breakable: true)[
  #set par(first-line-indent: 0pt, leading: 0.72em)
  #set text(size: 8.4pt)
  #table(
    columns: (0.202fr, 0.202fr, 0.193fr, 0.202fr, 0.202fr,),
    inset: 4.2pt,
    stroke: 0.35pt + luma(160),
    align: (x, y) => if y < 1 { center + horizon } else { left + top },
    table.header(
      table.cell(fill: accent-soft)[衰变方案],
      table.cell(fill: accent-soft)[衰变常数],
      table.cell(fill: accent-soft)[半衰期],
      table.cell(fill: accent-soft)[可定年矿物类型],
      table.cell(fill: accent-soft)[可定年矿物],
    ),
    [#super[238];U → #super[206];Pb
#super[235];U → #super[207];Pb],
    [1.55125×10#super[–10];
9.8485×10#super[–10];],
    [4.468×10#super[9];
0.704×10#super[9];],
    [岩浆和热液伴生矿物±矿石矿物（例如锡石）],
    [zr、tit、rt、bd、xen、mon、全部、cs、gar],
    [#super[232];Th → #super[208];Pb],
    [4.9475×10#super[–11];],
    [14.010×10#super[9];],
    [岩浆和热液伴生矿物±矿石矿物],
    [all、mon],
    [#super[187];Re → #super[187];Os],
    [1.66×10#super[–11];],
    [4.17×10#super[10];],
    [矿石矿物（硫化物）],
    [mol、各类硫化物],
    [#super[40]; K → #super[40];Ar],
    [\~ 5.81×10#super[–11];],
    [1.193×10#super[10];],
    [脉石热液矿物±矿石和脉石矿物中含有的流体],
    [含钾矿物（云母、amph、Kf、al……）和液体],
    [#super[87];Rb → #super[87];Sr],
    [1.42×10#super[–11];],
    [4.88×10#super[10];],
    [脉石热液矿物±矿石和脉石矿物中含有的流体],
    [含云母、Kf、sl 和 Rb 的流体（作为石英等包裹体）],
    [#super[147];Sm → #super[143];Nd],
    [6.54×10#super[–12];],
    [1.06×10#super[11];],
    [某些脉石和矿石矿物（例如白钨矿）],
    [cpx、gar、sch],
    [#super[176];Lu → #super[176];Hf],
    [1.94×10#super[–11];],
    [3.57×10#super[10];],
    [某些脉石矿物],
    [加尔],
    [#super[234];U → #super[230Th];],
    [2.829×10#super[–6];],
    [2.45×10#super[5];],
    [年轻的锆石和碳酸盐],
    [锆、碳酸盐],
    [#super[230];Th → #super[226];Ra],
    [9.1929×10#super[–6];],
    [7.54×10#super[4];],
    [年轻的锆石和碳酸盐],
    [锆、碳酸盐],
    [#super[226];Ra → #super[222];Rn],
    [4.33×10#super[–4];],
    [1.6×10#super[3];],
    [年轻的碳酸盐（例如石灰华）],
    [碳酸盐],
    [#super[210];Pb → #super[210];Bi],
    [3.06×10#super[–2];],
    [2.26×10#super[1];],
    [湖泊沉积物、雪/冰],
    [大量沉积物、雪/冰],
  )
]

依此类推，直到 #super[206];Pb 稳定。

使用放射性作为地质钟是可能的，因为大量特定放射性同位素的衰变率在统计上是恒定的（因此它被称为衰变常数，用希腊字母 λ 标识），可以测量和量化，并且不会随着物理化学参数的变化而变化，例如温度、压力和放射性同位素所在相的组成（例如，Faure 和 Mensing 2005）。不同的放射性母体同位素的衰变速率差异很大，涵盖 \> 10 个数量级（表 1），这使得可以根据所选的同位素衰变系统确定年龄范围从数十亿年前到几十年前的事件。因此，通过测量当今矿物中存在的放射性母体同位素和子体产物的量，并了解母体衰变成子体的恒定速率，我们可以确定矿物自形成以来积累子体同位素所经过的时间。父母和子体的时间、崩解速率和原子丰度通过一个简单的指数方程联系在一起

#eqn("2", $ D^(*) = N (e^(lambda t) - 1) $)

其中 D\* 和 N 分别是当今系统中测得的放射性子体同位素和放射性母体同位素的数量，λ 是衰变率（称为衰变常数），t 是自系统（地质应用中的矿物）形成并包含放射性母体同位素以来的时间。解此方程即可得到时间

#eqn("3", $ t = 1 / lambda ln (D^(*) / N + 1) . $)

#heading(level: 3, outlined: true, bookmarked: true)[2.2 条件]

为了使用方程式，必须满足几个条件。 (3)获得有意义的年龄。首先，矿物自形成以来必须表现为一个封闭系统，不允许母体同位素或子体同位素有任何逸出或进入，否则会改变放射性衰变产生的 D#super[\*];/N 比率。

这是一个很难实现的条件，因为：（i）矿物中存在的所有元素，包括放射性同位素，在化学和热梯度的驱动下，往往会扩散，以便与周围环境重新平衡； (ii) 放射性衰变对矿物晶格造成损害，有利于元素逸出或侵入； (iii) 含有放射性母体的矿物在其地质寿命期间可能会与流体相互作用，从而导致放射性同位素和母体同位素的释放或侵入（读者可以参考Mattinson 2005，了解如何在U-Pb地质年代学中解决锆石晶格损伤的问题）。在这三个过程中，热激活扩散是一种普遍存在的过程，元素在晶体内扩散是原子尺寸、晶体结构和尺寸以及温度的函数。对于特定晶体结构中的特定元素，通过称为阿累尼乌斯定律的指数函数，扩散随着温度的升高而变得越来越快。

上述所有观点都涉及一个基本问题：当我们将辐射时钟应用于矿物时，我们到底在测定什么？在理想情况下，矿物自形成以来一直保持封闭系统，答案是我们正在测定矿物结晶以来所经过的时间。在其他情况下，辐射年龄可以反映自矿物冷却到某一温度以来的时间，低于该温度母体同位素和子体同位素的扩散变得如此缓慢以致于矿物充当封闭系统。该温度称为闭合温度（Dodson 1973）。由于闭合温度取决于晶体结构、晶体晶粒尺寸和扩散同位素的原子尺寸，因此适用于不同矿物的不同放射性测年系统有很宽的闭合温度范围（从 \> 900 到 \< 100 ℃）（图 2）。

#fig("2", [各种地质计时器的闭合温度范围。], "ch02_fig02.jpg", width: 15.40cm)

如果矿物在低于其感兴趣的同位素系统的闭合温度的温度下生长，则该系统的同位素年龄可能反映该矿物的形成时间。相反，当矿物在高于其闭合温度的温度下生长时，同位素年龄将比矿物形成的时间更年轻。矿物低于其闭合温度的时间可能比其形成时间短，并且反映了含有该矿物的岩石的热历史。

这些考虑因素强调需要根据具体情况仔细评估辐射年龄的地质意义，需要尽可能多地了解样本的地质背景。

#heading(level: 3, outlined: true, bookmarked: true)[2.3 不含初始子体或初始子体已知的体系]

岩石或矿物可以使用方程式测定年代。 (3) 仅当其在其形成过程中未结合任何大量来自周围环境的子体同位素，或者所结合的子体同位素的数量和同位素组成已知时。在这种情况下，矿物中测量的所有子体同位素都可以归因于原位放射性衰变，或者可以针对初始子体同位素的掺入对其进行校正。任何父子系统的子体同位素在地球上的任何地方都会不断产生，因此可以使用方程： (3) 取决于矿物在矿物形成时选择性结合放射性母体并排除放射性子体的能力。几种常见的矿物和同位素对满足这一要求，例如锆石中的 U-Pb 系统、辉钼矿中的 Re-Os 系统以及在某种程度上云母和长石中的 K-Ar 系统。在后一种情况下，假设矿物中存在的初始氩具有大气氩的同位素组成，该组成是已知的并且假定没有随时间变化（见下文）：这允许减去初始大气氩。

含钾矿物的 K-Ar 定年法比锆石的 U-Pb 定年法和辉钼矿的 Re-Os 定年法更复杂，至少有两个额外的物理和方法问题。第一个问题是，由于 Ar 的高扩散率，通常含钾矿物中 Ar 扩散的闭合温度相对较低（图 2），这意味着 K-Ar 测年记录了矿物经过其 Ar 闭合温度以下的时间。对于大多数含钾矿物来说，后者属于较低的热液温度范围（图 2），因此可能低于测年的矿物结晶温度。在这种情况下，矿物记录的 K-Ar 年龄将小于矿物结晶年龄。在其他情况下，含钾矿物的结晶可能在接近或低于其闭合温度的温度下发生。在这种情况下，#super[40];Ar/#super[39];Ar 日期将得出矿物的结晶年龄。应进行仔细的岩相研究，以评估与矿床伴生的含钾矿物的 K-Ar 年龄的意义。这在像斑岩矿床这样的多脉冲系统中尤其如此，这些系统的特点是长期存在的热异常高于通常定年含钾矿物的闭合温度（例如，Chiaradia 等人，2014 年）。相比之下，锆石（Cherniak 和 Watson，2001 年）和辉钼矿（Stein 等人，2001 年）对于相应的 U-Pb 和 Re-Os 系统的闭合温度很高，大多数时候都高于这些矿物的结晶温度，这意味着在这些矿物上获得的日期是结晶年龄。第二个问题是 K-Ar 方法需要通过不同的分析方法对不同的样品等分试样独立测量 K 和 Ar，如果样品等分试样不均匀，就会出现问题。

#super[40];Ar/#super[39];Ar测年法是K-Ar法的衍生方法，其优点是通过在核反应堆中通过中子辐照将样品的#super[39];K转化为#super[39];Ar，在惰性气体质谱仪上对同一样品等份进行单次测量即可获得日期。由于 #super[39];K 和 #super[40];K 以固定比例出现，因此 #super[39];Ar 成为 #super[40];K 测量的代理。该方法需要使用已知年龄的监测仪来量化反应堆中#super[39];K到#super[39];Ar的转化，因此是一种依赖于监测仪年龄准确性的间接测年方法。

#super[40];Ar/#super[39];Ar 方法的另一个优点是，它允许通过逐渐加热同一样品来采集同一样品的一系列数据，这会导致在每个不同的加热步骤释放 Ar 等分试样。如此获得的日期对应于Ar从矿物的越来越保留（即，更高的闭合温度）部分或晶域的释放。这种方法使我们能够使用矿物加热过程中释放的每个氩气步骤获得的日期来绘制年龄谱图。在理想情况下，几个步骤（通常是较高温度的步骤）提供统计上相同的年龄，形成所谓的平台年龄。较年轻的年龄，通常涉及较低的温度步骤，对应于经历了可变Ar损失的矿物的部分和/或晶域。有时，年龄比平台期更老的步骤也可能发生，并且可能与 #super[40];Ar/#super[39];Ar 方法的其他问题相关，例如 Ar 过量和 Ar 反冲。请读者查阅具体文献（例如，Faure 和 Mensing 2005；Dickin 2005），以获取有关 K-Ar 和 #super[40];Ar/#super[39];Ar 测年方法的详细信息。

#heading(level: 3, outlined: true, bookmarked: true)[2.4 含初始子体的体系——等时线法]

对于其他情况，在矿物形成时可能会掺入大量且不受限制的子体同位素

#eqn("4", $ D = D_i + D^(*) $)

其中 D 是子体同位素的总量，是矿物形成时从周围环境中吸收的子体同位素 (D#sub[i];) 加上矿物形成后通过吸收的放射性母体衰变产生的子体同位素 (D#super[\*];) 的总和。

因此，等式。将式(4)代入，则变为： (2) 进入其中，

#eqn("5", $ D = D_i + N (e^(lambda t) - 1) $)

和等式。 (5) 可解得 t

#eqn("6", $ t = 1 / lambda ln (frac(D - D_i, N) + 1) $)

要求解 t 的这个方程需要了解 D#sub[i];，如果不知道 t，则无法知道 D#sub[i];，除非在某些情况下，如上面讨论的 K-Ar 系统，其中所有初始 Ar (D#sub[i];) 都归因于大气 Ar。然而，方程的解决方案。 (6) 由以下观察给出

#eqn("7", $ frac(D - D_i, N) $)

是空间 \[D–D#sub[i];\] 中直线与 N 的斜率，对应于等时线。方程的所有项。 (7) 通常标准化为通用参考同位素，例如子元素的稳定非放射性同位素。

这个解决方案使我们能够解决年龄方程。 (6)通过确定由于放射性衰变而形成的子体放射性同位素和母体放射性同位素之间的线性回归的斜率。

为了获得线性回归，至少应该获得两个点，但实际上，两点和三点回归的统计意义非常有限（例如，Ludwig 2001）。因此，线性回归的可靠性和精度取决于形成它们的点数以及回归周围的统计分散度（图3）。

#fig("3", [不同合成 Rb-Sr 等时线的示例，具有 #super[87];Sr/#super[86];Sr 和 #super[87];Rb/#super[86];Sr 值的共同自然范围，并且斜率对应于 701 Ma 的年龄：单点分析具有较大内部不确定性的 4 点等时线（#super[87];Sr/#super[86];Sr 高达 1.3%），产生很大的年龄不确定性（\~80%）； b 相同的 4 点等时线，单点分析的内部不确定性小 10 倍，年龄精度提高 10 倍\~8%）； c 4 点等时线，#super[87];Rb/#super[86];Sr 值的分布较大，从而产生更小的年龄不确定性 (\~2%)； d 7 点等时线，#super[87];Rb/#super[86];Sr 值具有相同的分布，从而产生更小的年龄不确定性 (\< 2%)], "ch02_fig03.jpg", width: 15.40cm)

回归的稳健性和精度取决于：(i) 点沿等时线的分布（分布越宽，等时线年龄的不确定性越低），(ii) 每个分析的同位素比率的分析不确定性（这种不确定性越低，年龄的不确定性越低），以及 (iii) 定义回归的点数（图 3）。在地质年代学中等时线方法的许多应用中，线性回归的不同点由不同但同生的矿物表示。不同矿物的使用确保了它们具有广泛的母体/子体比率，这是获得沿回归分布的点的先决条件。在某些情况下（例如，Pb-Pb 等时线），可以通过顺序浸出矿物并从中提取不同比例的放射性铅来获得单一矿物等时线（例如，Frei 和 Kamber 1995）。

使用方程。 (6) 要求用于回归的矿物（或矿物渗滤液部分）自形成以来一直保持封闭系统，并且它们已形成与非放射性同位素相同比例的来自地层环境（流体）的放射性同位素，即，在热液矿床的情况下，它们必须由同位素均质热液流体形成。应该指出的是，由于上面讨论和图 3 中总结的原因，等时线测年方法的精度通常低于包含很少初始子体同位素的矿物测年，例如锆石的 U-Pb 测年、辉钼矿的 Re-Os 测年、含 K 矿物的 #super[40];Ar/#super[39];Ar (K-Ar) 测年（在所有初始 Ar 都是大气的合理假设下）。

#heading(level: 2, outlined: true, bookmarked: true)[3 定年方法]

表 1 报告了矿石地质学中最常用的放射性测年系统。这些方法的有效性取决于任何特定矿石系统中可确定数据的矿物的出现情况。

每种方法都有不同的适用范围，但放射性测年方法的一级评估涉及它们可以测定什么类型的矿石或与矿石相关的矿物。从这个角度来看，我们可以区分三个主要类别：

#numlist([1. 可直接测定矿石矿物（如硫化物、氧化物）年代的方法；], [2. 由于流体-岩石相互作用或矿石流体共沉淀而与矿石矿物共生相关的热液矿物的年代测定方法；], [3. 允许对矿石事件进行年龄上限和下限划分的方法。])

#heading(level: 3, outlined: true, bookmarked: true)[3.1 直接测定矿石矿物年代的方法]

Re-Os 是直接测定矿石矿物年代的最精确和准确的方法（Stein 等人，2001 年；Norman，2023 年）。铼是一种亲铁元素到亲铜元素，它不同程度地融入硫化物矿物中。该方法可以通过方程式对辉钼矿 (MoS#sub[2];) 进行高精度定年。 （3）以及多种硫化物（黄铁矿、黄铜矿等；Morelli et al. 2007；Saintilan et al. 2018）通过等时线法（式（6））。由于辉钼矿和其他硫化物广泛存在，可通过 Re-Os 法在各种地质环境中进行测年，因此该方法非常通用，可以对各种矿床进行测年（例如，斑岩系统、层状铜矿床、氧化铁铜-金矿床 (IOCG)、火山成因块状硫化物 (VHMS)、密西西比河谷型 (MVT) 矿床）：Li 等人。 2017；刘等人，2014；

另一种用于直接测定矿石矿物（闪锌矿）年代的方法是铷-锶等时线法。这种方法可以直接测定 MVT 矿床中闪锌矿的年代（Nakai 等人，1993 年；Christensen 等人，1997 年）。锡石的 U-Pb 测年是另一种可以直接对含有这种矿物的矿石进行测年的方法（例如，Yuan 等人，2011 年）。

在特定情况下直接用于矿石矿物测年的其他方法有硫化物和氧化物的 Pb-Pb 等时线（Frei 和 Kamber 1995；Requia 等人 2003）、黄铁矿的 #super[40];Ar/#super[39];Ar 测年法（Smith 等人 2001）、闪锌矿（Qiu 和 Jiang 2007）以及铁氧化物的 U-Th/He 测年法（韦尼克和利波尔特，1994）。热液石英流体包裹体的 #super[40];Ar/#super[39];Ar 测年（Kendrick 等，2001）和石英流体包裹体的 Rb-Sr 等时线测年（Li 等，2008）是已应用于对矿石相关流体进行测年的方法。此外，Sm-Nd 等时线测年已应用于对作为主要矿石矿物的白钨矿 (CaWO#sub[4];) 进行测年（Eichhorn 等人，1997 年）或与不同年龄和类型的金矿化相关（例如，Anglin 等人，1996 年；Zhang 等人，2019 年）。这些方法可能是确定某些类型矿床中矿化年代的唯一可能性，并且可能会返回成功的结果。

#heading(level: 3, outlined: true, bookmarked: true)[3.2 与矿化相关的热液蚀变测年方法]

含钾相的 #super[40];Ar/#super[39];Ar 测年是与矿石过程相关的热液蚀变测年最常用的方法。这是因为 #super[40];Ar/#super[39];Ar 测年可产生高精度的日期和年龄光谱，表明测年矿物的热历史（见上文）。含钾蚀变矿物（从角闪石到黑云母、白云母、白云母、伊利石、明矾石和各种粘土矿物）几乎普遍与斑岩系矿化和低硫化浅成热液矿床相关，但也与其他类型的矿化（造山金、卡林型、VHMS）相关，因此它们被广泛用于测定与各种类型的矿化相关的热液活动（例如，Henry等，2017）。马什等人，1997 年；阿雷哈特等人，2003 年。如上所述，#super[40];Ar/#super[39];Ar 系统由于大多数有数据矿物的闭合温度较低（图 2），因此记录了某种矿物低于其闭合温度的时间。上述最常见的定年含钾矿物的闭合温度范围在 550° 至 200 ℃ 之间（图 2），这是各种地质过程的温度范围。因此，该方法对后来的地质事件很敏感，在此期间温度可能会上升到这些矿物的闭合温度以上，但甚至对同一矿化事件生命周期中的持续温度敏感，其特征可能是由多次后续岩浆侵入引起的长期热异常（Chiaradia等，2013）。在这种情况下，矿物记录的时间将是温度降至每种矿物的闭合温度以下的时间，该温度可能晚于其形成时间。相反，在其他情况下，含钾矿物的形成温度可与其闭合温度相似，和/或矿物的冷却速率可足够快，使得冷却年龄实际上与矿物的结晶年龄一致。

热液矿物（黑云母、白云母）的 Rb-Sr 测年与 #super[40];Ar/#super[39];Ar （图 2）具有相同的闭合温度问题，而且由于这种情况下的日期是通过等时线方法获得的，因此精度较低（见上文）。

热液钛矿、锆石、金红石、独居石、磷钇矿、铜榴石的 U-Pb 测年以及石榴石的 U-Pb 等时线测年已应用于多项研究中，并且可以对不同矿化类型（如矽卡岩、VHMS 和造山金型矿床等）进行测年（例如，Vielreicher 等人，2003 年；Schaltegger 2007 年；Chiaradia 等人，2007 年）。 2009；菲尔丁等人，2017；施艾拉和劳伦特，2021）。 U-Pb 等时线已应用于测定与 MVT 矿化相关的热液碳酸盐的年代（Grandia 等，2000）。

#heading(level: 3, outlined: true, bookmarked: true)[3.3 区间限定]

对与矿化有关的矿石或热液矿物进行直接测年的另一种方法是对矿化范围内的地质事件进行测年。最常见的情况是通过地层或交叉关系确定岩浆事件的年代，这些岩浆事件显然是在成矿之前和之后发生的。

例如，锆石 U-Pb 测年已被广泛用于通过对斑岩侵入前、同、后的斑岩侵入来确定与斑岩型矿化相关的岩浆热液活动的年龄和持续时间（例如，von Quadt 等，2011）。图 4 显示了这种情况的理想化示例，其中矿化矿脉的年龄可以用随后侵位的斑岩侵入体的 U-Pb 锆石年龄来划分。同样的方法适用于对地层束缚的 VHMS 矿化的地层下盘和上盘中出现的火山岩进行测年，也已用于对 VHMS 矿化的年龄进行划分（例如，Barrie 等人，2002 年）。当然，包围事件的年龄越接近，所得到的年龄对于限制矿化时间就越有用。不幸的是，这不能先验地知道，尽管在斑岩和 VHMS 环境遗传模型中都表明用于包围的岩浆活动在时间上间隔很近（在大多数情况下最多几百秒或数千年）。在没有替代方法的情况下，这仍然是一种强大的方法，主要是当它基于目前最准确和精确的测年方法，即锆石 U-Pb 测年法时。

#fig("4", [斑岩铜矿和围岩中早期斑岩（即矿前）、矿间和晚期矿斑岩阶段之间的示意性横切关系（根据 Sillitoe 2010 和 Chiaradia 等人 2014 修改）。 U-Pb 锆石、Re-Os 辉钼矿和 #super[40];Ar/#super[39];Ar 测年可应用于岩浆相和热液脉。随着年龄的增长，每个岩浆单元可能会呈现出越来越多的锆石类型，这些锆石类型是从更深的母体岩浆室中的长期结晶继承而来的], "ch02_fig04.jpg", width: 15.40cm)

#heading(level: 3, outlined: true, bookmarked: true)[3.4 适用于矿床测年和相关过程的其他方法]

U-Th/He 等低温热年代学方法和裂变径迹测年方法已与地质年代学方法（例如 U-Pb 锆石测年）结合使用，以确定斑岩成矿过程的时间和持续时间、侵入相关矿床的折返和侵蚀速率以及比较保存潜力（例如，McInnes 2005）。

#heading(level: 2, outlined: true, bookmarked: true)[4 矿床的成功测年]

可靠且准确地确定成矿事件年代的可能性取决于矿化中合适矿物的出现。与中长英质岩浆作用密切相关的矿床（例如斑岩矿床、高硫化浅成热液矿床、矽卡岩矿床）可能是最可靠、最精确的可测量数据的矿床。之所以如此，是因为这些沉积物可以通过三种可用的最准确和精确的测年方法来测年。 U-Pb 锆石年龄提供了接近矿化的时间上限，或者在显示横切关系的多个侵入事件的情况下，也提供了紧密的时间包围（图 4）。此外，此类矿床通常含有辉钼矿，可以直接对矿化进行 Re-Os 测年，并与与之相关的岩浆脉冲的锆石 U-Pb 年龄进行比较（图 4）。对这些类型矿床的进一步限制来自于通过 #super[40];Ar/#super[39];Ar 方法对含钾蚀变矿物进行测年的可能性。大量文献表明，U-Pb 测年（锆石、钛矿）、Re-Os（辉钼矿）和 #super[40];Ar/#super[39];Ar（各种含钾蚀变相）在斑岩铜金矿床、高硫化浅成热液矿床和矽卡岩矿床中成功结合使用（例如，Maksaev 等人，2004 年；Barra 等人，2013 年；德卡特等人，2013 年；巴罗斯等人，2020 年。图 5 显示了纳米比亚（厄瓜多尔）的金夕卡岩的一个例子，它已使用成因斑岩侵入体的锆石中的 U-Pb 测年，对顺行夕卡岩热液钛矿进行 U-Pb 定年，以及对逆行夕卡岩阶段的脉辉钼矿进行 Re-Os 定年，横切金矿化（Chiaradia 等，2017）。 2009）。所有这三种矿物的年龄都无法区分，约为 145 Ma，不确定性表明岩浆侵入、矽卡岩形成和金沉积发生在短时间内，无法用最精确的放射性测量技术的现有精度来解析。在同一共生组合中出现的绢云母（图 5）也可用于该矿物的 #super[40];Ar/#super[39];Ar 测年。

#fig("5", [来自 Nambija 金矽卡岩（厄瓜多尔）的矽卡岩和伴生矿石以及蚀变矿物组合，显示了采用不同技术测定年代的各种矿物（根据 Chiaradia 等人，2009 年修改）。内皮卡岩组合与热液钛矿 (ttn) 的显微照片，已通过 U-Pb 方法（透射光、正交尼科尔）测年。 b 辉钼矿（mol）采用铼-锇法测年，位于穿过石榴石顺行夕卡岩和后期逆行夕卡岩金矿化的富硫化物矿脉中。 c 富含硫化物矿脉中辉钼矿的显微照片，采用 Re-Os 测年（反射光）。在夕卡岩组合中还存在含钾矿物（例如钾长石、绢云母），最终可以通过 #super[40];Ar/#super[39];Ar 方法进行测年。 U-Pb 钛铁矿和 Re-Os 辉钼矿测年结果也与导致斑岩侵入体的 U-Pb 锆石测年结果无法区分（\~145 Ma）（详情参见 Chiaradia 等人，2009 年）。其他缩写：act = 阳起石、ap = 磷灰石、cp = 黄铜矿、kfs = 钾长石、pl = 斜长石、px = 辉石、py = 黄铁矿、qtz = 石英、ser = 绢云母], "ch02_fig05.jpg", width: 15.40cm)

与岩浆活动的遗传和空间关联更加难以捉摸的矿床依赖于可测定数据的矿石和/或脉石矿物的出现。这些矿床的例子有低硫化浅成热液矿床，已通过 #super[40];Ar/#super[39];Ar 对含 K 矿物进行测年（Love 等人，1998 年；Hames 等人，2009 年）；利用辉钼矿 Re-Os 年龄对 IOCG 矿床进行测年（Requia 等人，2003 年）；对赤铁矿进行 U-Pb 年龄测年；对独居石进行 U-Th-Pb 测年。 （Zhou et al. 2017；Courtney-Davies et al. 2019、2020），以及使用多种方法测定年代的造山金矿床（硫化物上的铼-锇等时线、热液独居石和磷钇矿上的U-Pb、白云母上的#super[40];Ar/#super[39];Ar）。

沉积层序所赋存的低温热液矿床，例如卡林型矿床、MVT 矿床、沉积物赋存的块状硫化物、层状铜矿床，可能是迄今为止最困难的，因为缺乏可靠而精确的方法可测量的矿物，并且矿物尺寸较小，这使得它们更容易出现开放系统行为（例如，方解石上的 Rb-Sr、萤石和方解石上的 Sm-Nd、萤石和方解石上的 Re-Os）。铜钴硫化物：Tretbar 等人，2000 年；Tan 等人，2019 年。

总之，只要有可能，对涵盖成矿过程不同阶段（岩浆作用、矿石沉积、蚀变）的矿物进行的多方法方法以及对同一矿物进行岩相约束颗粒的原位测年与更高精度的块体颗粒或亚颗粒方法的耦合应被视为成功矿床测年的理想方法。

#heading(level: 2, outlined: true, bookmarked: true)[5 矿化过程的时间和持续时间]

引言中强调，放射性测年可以提供两种类型的信息：（i）过去发生矿化的时间以及可能的（ii）矿化过程持续了多长时间。

矿床的形成总是与特定的触发过程相关，而特定的触发过程又取决于可能反复或循环发生的大规模地球动力学、气候和生物事件（例如，Bekker等人，2010年；Richards，2013年；Wilkinson，2013年；Heinrich，2015年）。确定过去发生矿化的时间使我们能够将矿化事件与触发并导致矿化的地质过程联系起来。例如，安第斯山脉成矿带的测年就是这样的情况，它揭示了成矿斑岩带最初向海沟方向移动，后来随着时间的推移从海沟向弧后方向移动（Sillitoe 1988）。造山金矿床的年代测定也强调了它们与地球历史上主要地球动力学变化的联系（Goldfarb 等，2001）。这些信息可以帮助我们了解由于地球动力学事件和/或保存而在特定时间间隔内发现类似矿床的可能性，因此对于矿物勘查策略至关重要。

近年来，矿石地质学家也开始认识到确定矿化过程持续时间的重要性。事实上，这可以提供有关金属沉积速率的有价值的信息，从而更好地了解控制金属沉积和矿床形成的过程（例如，Chelle-Michou 等人，2017 年；Chiaradia 和 Caricchi，2017 年、2022 年）。从这个角度来看，斑岩矿床的研究最多，因为最准确和精确的测年方法（U-Pb、Re-Os、#super[40];Ar/#super[39];Ar）都可以应用于此类矿化。我们现在还结合热力学（Cathles 等人，1997 年）、数值模拟（Weis 等人，2012 年）以及元素扩散研究（Mercer 等人，2015 年），对单个矿化脉冲和整个矿化事件可以持续多长时间形成斑岩矿床有了很好的了解。在这些矿床中获得的高精度测年结果（参见 Chiaradia 等人，2013 年、2014 年；Chiaradia 和 Caricchi 2017 年；Chiaradia 2020 年的总结）与通过热力学和数值模型（Cathles 等人，1997 年；Weis 等人，2012 年）或通过使用活跃地热场的金属浓度和流体通量进行的质量平衡计算（例如 Simmons）获得的持续时间一致。和布朗 2006）。根据这些数据，单个岩浆脉冲和相关的热液矿石活动最多持续数十秒或数千年。然而，为了形成最大的矿床，这些单脉冲事件必须重复几次，整个过程导致矿床的金属禀赋在长达一百万年以上的时间间隔内逐步增加（Ballard 等人，2001 年；Deckart 等人，2013 年；Chiaradia 和 Caricchi，2017 年；Chiaradia 2020 年）。

#heading(level: 2, outlined: true, bookmarked: true)[6 仪器仪表]

高精度放射性测年是通过质谱法进行的（读者可以查阅Faure and Mensing 2005和Dickin 2005以获取关于质谱法的更详细介绍）。目前，以下类型的质谱技术最常用于矿床的放射性测年：

#numlist([1. 同位素稀释热电离质谱 (ID-TIMS)（Chelle-Michou 和 Schaltegger 2023）：该技术通常用于各种矿物的 U-Pb、Re-Os、Rb-Sr 和 Sm-Nd 定年。将单个或多个颗粒，甚至单个颗粒的一部分（图 6）溶解在酸中，并通过柱化学将感兴趣的元素彼此分离，然后在质谱仪上进行测量。], [2. 稀有气体质谱法：这是用于 #super[40];Ar/#super[39];Ar 定年的技术。先前对待分析样品进行照射，将 #super[39];K 转化为 #super[39];Ar，然后使用熔炉或激光在真空下对样品进行脱气，以逐步释放其中所含的 Ar 气体（见上文）。在每个步骤中都会获得 Ar 同位素比率，可以将其转换为日期，从而产生年龄谱（见上文）。], [3. LA-(MC)-ICPMS（Chelle-Michou 和 Schaltegger 2023）：与多或单收集器质谱仪耦合的激光烧蚀用于对锆石（大部分）以及其他矿物（例如钛矿、锡石、独居石、赤铁矿、方解石）进行测年。被分析的材料被烧蚀室内的激光烧蚀并转移到质谱仪中，在质谱仪中材料被电离并测量同位素比率。烧蚀材料通常对应于直径为 30–60 µm、深度为几 µm 的圆形凹坑，总烧蚀体积约为 10#super[3];–10#super[4]; µm#super[3];，而 TIMS 分析约为 10#super[5]; µm#super[3];（Sylvester 2008）（图 6）。], [4. SIMS（Chelle-Michou 和 Schaltegger 2023）：二次离子质谱法是一种主要用于矿物 U-Pb 定年的测年技术，其概念上与 LA-ICPMS 类似，但从矿物中提取分析元素的方式不同。在 SIMS 中，离子束（通常是用于 U-Pb 测年的氧离子）撞击矿物表面并溅射它，产生二次离子，这些二次离子被加速并聚焦到质谱仪中。光束尺寸可以小至 15 µm，从而提供所有测年技术中最高的空间分辨率，但也导致分析材料体积更小（\~10#super[2]; µm#super[3];；Sylvester 2008）（图 6）。图6 高精度U-Pb地质年代学分析技术。 a CA-ID-TIMS：化学磨损、同位素稀释热电离质谱法可应用于散装单个颗粒或其部分。 LA-ICP-MS（激光烧蚀电感耦合等离子体质谱）和 SIMS（二次离子质谱）是原位技术，可实现更高的空间分辨率，但分析材料的体积更小。 b CA-ID-TIMS 与原位 LA-ICPMS 和 SIMS 方法的不同精度是由于这些方法分析的锆石体积不同而导致的。 2SD 误差条指的是 100 Myr 旧锆石的单点或单/分数颗粒，假设与 2 种方法相关的典型精度（即 CA-ID-TIMS 为 0.1%，LA-ICPMS 和 SIMS 为 3%）。请参阅文本以进行进一步讨论 全尺寸图像])

这些技术在所获得的年龄的精度和准确度方面的主要区别有两个：上述技术 1 和 2 凭借分析的材料量较大，可产生更高的精度，而原位技术（上述 3 和 4）产生的空间分辨率是散装矿物技术无法获得的（图 6）。此外，原位技术具有更高的吞吐量和更低的总体运营成本。

应该强调的是，“散装”矿物（1 和 2）和原位（3 和 4）方法应被视为互补，并且其中一种或另一种的选择取决于测年的实际目标。 ID-TIMS 高精度测年是精确限制热液事件时间尺度的唯一技术，其中可以使用高精度 U-Pb 和 Re-Os 技术对矿物进行定年，而原位技术是区域研究和对具有复杂结构（表明多个生长事件）的矿物进行测年的选择。锆石的高精度 CA-ID-TIMS 定年也可能受益于先前通过原位方法对相同锆石进行的定年，以便选择最合适的锆石颗粒，随后通过劳动强度更大的 CA-ID-TIMS 技术进行定年（Chelle-Michou 等，2014）。

所有放射性测年的一个限制是质谱仪中信号检测器精确测量极低信号的物理限制。这限制了非常年轻的地质系统中年龄的精确度和准确度，在这些系统中，没有足够的时间来形成可测量的放射性子体同位素信号（Chiaradia 等，2013）。这些限制正在通过离子检测技术的进步逐步得到改善。所有测年方法的准确性和精密度还取决于测量系统内“空白”和背景信号的最小化，即与样品制备和/或仪器清洁度相关的干扰同位素信号的存在。

#heading(level: 2, outlined: true, bookmarked: true)[7 方法内年龄再现性、实验室间比较、方法间比较和其他注意事项]

从上面的讨论可以清楚地看出，矿床的放射性测年可以通过不同的方法进行。世界各地的不同实验室可以使用各种分析技术。实验室数据输出的质量通过对已知（理想情况下经过认证的）同位素成分的标准品（天然或合成）进行连续分析来监测，并插入未知样品的测量。在实验室获得的与年龄相关的两个主要参数可用于评估测量的质量：(i) 测量值的不确定度（精度）和 (ii) 所获得值的准确性。不确定性主要取决于程序方法（包括空白）的重复性、测量的计数统计以及不同同位素之间的质量仪器偏差。计数统计数据取决于分析样本的大小 (Chiaradia et al. 2013)，这会转化为质谱仪中分析的同位素的较高或较低信号（计数）。质量仪器偏差可能代表与年龄相关的最大不确定性（例如，U-Pb：Schmitz 和 Schoene 2007），并且可以通过对未知样品使用适当的掺杂溶液（尖峰）来克服。这些溶液由已知比例的同位素混合物组成，可确定与测量相关的仪器分馏因子，可用于校正辐射系统质谱仪中的同位素比测量（U-Pb、Re-Os：Markey 等人，2003 年；Schmitz 和 Schoene，2007 年）。其他不确定性来源来自尖峰校准的不确定性、衰变常数的不确定性以及 #super[40];Ar/#super[39];Ar 方法中二级标准年龄的不确定性（例如，Min 等人，2000 年；Kuiper 等人，2008 年；Renne 等人，2010 年）。

测量的准确性是指测量值与“真实”值的接近程度。评估实验室测量准确性的一种方法是测量经过认证的标准，以查看测量结果是否返回经过认证的标准的预期值。准确性取决于各种来源的系统不确定性（Chiaradia 等人，2013 年；Schaltegger 等人，2015 年）。

使用相同放射性测年方法在同一实验室内获得的年龄数据可以使用与该实验室测量相关的“内部”再现性进行自信地相互比较。在这种情况下，可以忽略与尖峰校准和衰减常数相关的不确定性，因为它们以相同的方式应用于所有样品分析（因为同一实验室将使用相同的尖峰解决方案，并且对于给定的放射性测量系统，衰减常数不确定性是固定的）。对于主要测年系统（即锆石的 ID-TIMS U/Pb 测年、辉钼矿的 ID-NTIMS Re-Os 测年、富钾矿物的 #super[40];Ar/#super[39];Ar 测年；Chiaradia 等，2013），这些“内部”不确定性非常低（\< 0.1–0.2%，95% 置信度）。这意味着 10 Ma 年龄的矿物的不确定性只有 10,000 年！然而，如果想要比较在两个不同实验室使用相同放射性测年方法获得的年龄，那么如果两个实验室不使用相同的校准尖峰溶液，则必须考虑尖峰校准中的“外部”不确定性。尖峰校准的不确定性可能相当大，而尖峰校准是 ID-(N)TIMS 测年技术（Chiaradia 等人，2013）获得高精度的重要组成部分（Chiaradia 等人，2013）。因此，地质年代学界越来越认识到使用通用的校准尖峰解决方案，从而可以在同一实验室内测年所获得的相同不确定性水平上实现来自不同实验室的标准矿物的可重复年龄（例如，Condon 等人，2015）。

当我们想要比较不同辐射系统（例如 U-Pb 与 Re-Os 和 #super[40];Ar/#super[39];Ar）的年龄时，还必须考虑衰变常数的不确定性。目前，#super[238];U 和 #super[235];U 的衰变常数比 #super[40];K 和 #super[187];Re 的衰变常数具有更高的精度（参见 Chiaradia 等人 2013 年的讨论），这是使用 U-Pb 系统作为参考系统的主要原因之一。因此，当人们想要将年龄测量与在同一实验室中使用相同辐射系统的另一测量进行比较时（“内部”不确定性主要与计数统计和仪器偏差相关），或者与在另一个实验室中使用相同辐射系统获得的另一测量进行比较（“内部”不确定性加上“外部”不确定性，如果不使用相同的校准溶液，则与尖峰校准的不确定性相关），或者与使用另一个辐射系统进行的测量（“内部”加上“外部”不确定性，加上衰减常数的不确定性）。

还必须考虑二次测年方法（如 #super[40];Ar/#super[39];Ar）中标准年龄的准确性，这可能会导致使用不同地质年代计的同一地质事件的日期出现显着差异（参见 Chiaradia 等人 2013、2014 中的讨论）。

#heading(level: 3, outlined: true, bookmarked: true)[7.1 地质因素]

关于放射性测年的一个重要的地质考虑因素是，矿物测年时间越长，它就越有可能受到形成后地质过程的影响，这些过程可能会不同程度地扰乱其封闭系统行为，这是成为可靠矿物测年的基本要求。叠加的地质过程还可能导致在与初始矿化不同的时间重新活化和形成新的矿石矿物，从而使地质年代数据的解释复杂化。

#heading(level: 2, outlined: true, bookmarked: true)[8 结论]

放射性测量系统提供了确定矿床年代的唯一定量工具。矿床测年是制定成矿模型的重要步骤，因为它使我们能够将矿床的形成与特定的地质原因或触发因素联系起来。在某些情况下，例如斑岩系统，它还使我们能够确定矿化事件的持续时间，从而提供有关形成此类矿床所需的能量、流体和岩浆量的基本信息，并可用于对符合此类时间尺度所需的岩浆系统特征进行建模。

然而，使用辐射测定方法对矿床进行年代测定并不是一件容易的事，需要专门的实验室和训练有素的人员。人们应该记住，对矿床中的矿物进行测年应该是详细的地质和岩相学工作的最后一步，该工作已经为我们提供了我们打算测定的事件的相对时间与绝对年龄的概念。明确的地质和岩相事件序列与绝对放射性测年之间的不一致应该警告我们，某些问题可能会影响放射性测年。

成功的矿床放射性测年最好使用多种方法来完成，通过这种方法，可以使用不同的方法对属于矿床不同阶段（例如成因岩浆侵入、矿石沉积、蚀变）的矿物进行测年。另一方面，如上所述，这需要仔细考虑并解决比较使用不同辐射时钟获得的日期所暗示的问题。此外，将原位测年技术与“整体”（单晶或亚晶）测年相结合是一种补充方法，应考虑最佳利用这些不同方法所提供的不同优势。

过去 10-15 年以及持续不断的分析和技术发展提高了放射性测年的准确性和精密度，这为应用地质年代学来了解矿床的形成开辟了新的途径。

#heading(level: 2, outlined: true, bookmarked: true)[参考文献]
#block(width: 100%, above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt)
  #bibitem(1, [Anglin CD, Jonasson IR, Franklin JM (1996) Sm–Nd dating of scheelite and tourmaline: implications for the genesis of Archean gold deposits, Val d’Or, Canada. Econ Geol 91:1372–1382])
  #bibitem(2, [Arehart GB, Chakurian AM, Tretbar DR, Christensen JR, McInnes BA, Donelick RA (2003) Evaluation of radioisotope dating of Carlin-type deposits in the Great Basin, western North America, and implications for deposit genesis. Econ Geol 98:235–248])
  #bibitem(3, [Ballard JR, Palin JM, Williams IS, Campbell IH (2001) Two ages of porphyry intrusion resolved for the super-giant Chuquicamata copper deposit of northern Chile by ELA-ICP-MS and SHRIMP. Geology 29:383–386])
  #bibitem(4, [Barley ME, Groves DI (1992) Supercontinent cycles and the distribution of metals through time. Geology 20:291–294])
  #bibitem(5, [Barra F, Alcota H, Rivera S, Valencia V, Munizaga F, Maksaev V (2013) Timing and formation of porphyry Cu–Mo mineralization in the Chuquicamata district, northern Chile: new constraints from the Toki cluster. Miner Depos 48:629–651])
  #bibitem(6, [Barrie TC, Amelin Y, Pascual E (2002) U–Pb Geochronology of VMS mineralization in the Iberian Pyrite Belt. Miner Depos 37:684–703])
  #bibitem(7, [Bekker A, Slack JF, Planavsky N, Krapez B, Hofmann A, Konhauser KO, Rouxel OJ (2010) Iron formation: the sedimentary product of a complex interplay among mantle, tectonic, oceanic, and biospheric processes. Econ Geol 105:467–508])
  #bibitem(8, [Burrows DR, Rennison M, Burt D, Davies R (2020) The Onto Cu–Au discovery, eastern Sumbawa, Indonesia: a large, Middle Pleistocene lithocap-hosted high-sulfidation covellite-pyrite porphyry deposit. Econ Geol 115:1385–1412])
  #bibitem(9, [Cathles LM, Erendi AHJ, Barrie T (1997) How long can a hydrothermal system be sustained by a single intrusive event? Econ Geol 92:766–771])
  #bibitem(10, [Chelle-Michou C, Schaltegger U (2023) U–Pb dating of mineral deposits: from age constrains to ore-forming processes. This volume])
  #bibitem(11, [Chelle-Michou C, Chiaradia M, Ovtcharova M, Ulianov A, Wotzlaw JF (2014) Zircon petrochronology reveals the temporal link between porphyry systems and the magmatic evolution of their hidden plutonic roots (the Eocene Coroccohuayco deposit, Peru). Lithos 198:129–140])
  #bibitem(12, [Chelle-Michou C, Rottier B, Caricchi L, Simpson G (2017) Tempo of magma degassing and the genesis of porphyry copper deposits. Sci Rep 7:40566])
  #bibitem(13, [Cherniak DJ, Watson EB (2001) Pb diffusion in zircon. Chem Geol 172:5–24])
  #bibitem(14, [Chiaradia M (2020) Gold endowments of porphyry deposits controlled by precipitation efficiency. Nat Commun 11:248. https:\/\/doi.org/10.1038/s41467-019-14113-1])
  #bibitem(15, [Chiaradia M, Caricchi L (2017) Stochastic modelling of deep magmatic controls on porphyry copper deposit endowment. Sci Rep 7:44523])
  #bibitem(16, [Chiaradia M, Caricchi L (2022) Supergiant porphyry copper deposits are failed large eruptions. Res Sq, https:\/\/doi.org/10.21203/rs.3.rs-802055/v1])
  #bibitem(17, [Chiaradia M, Vallance J, Fontboté L, Stein H, Schaltegger U, Coder J, Richards J, Villeneuve M, Gendall I (2009) U–Pb, Re–Os, and 40 Ar/ 39 Ar geochronology of the Nambija Au skarn and Pangui porphyry-Cu deposits, Ecuador: implications for the Jurassic metallogenic belt of the Northern Andes. Miner Depos 44:371−387])
  #bibitem(18, [Chiaradia M, Schaltegger U, Spikings R, Wotzlaw JF, Ovtcharova M (2013) How accurately can we date the duration of magmatic-hydrothermal events in porphyry systems? An invited paper. Econ Geol 108:565–584])
  #bibitem(19, [Chiaradia M, Schaltegger U, Spikings R (2014) Time scales of mineral systems—advances in understanding over the past decade. SEG Spec Publ 18:37–58])
  #bibitem(20, [Christensen JN, Halliday AN, Leigh KE, Randell RN, Kesler SE (1997) Direct dating of sulfides by Rb–Sr: a critical test using the Polaris Mississippi Valley-type Zn–Pb deposit. Geochim Cosmochim Acta 59:5191–5197])
  #bibitem(21, [Condon DJ, Schoene B, McLean NM, Bowring SA, Parrish RR (2015) Metrology and traceability of U–Pb isotope dilution geochronology (EARTHTIME Tracer Calibration Part I). Geochim Cosmochim Acta 164:464–480])
  #bibitem(22, [Courtney-Davies L, Ciobanu CL, Verdugo-Ihl MR, Dmitrijeva M, Cook NJ, Ehrig K, Wade BP (2019) Hematite geochemistry and geochronology resolve genetic and temporal links among iron-oxide copper gold systems, Olympic Dam district, South Australia. Precamb Res 335:105480])
  #bibitem(23, [Courtney-Davies L, Ciobanu CL, Tapster SR, Cook NJ, Ehrig K, Crowley JL, Verdugo-Ihl MR, Wade BP, Condon DJ (2020) Opening the magmatic-hydrothermal window: high-precision U–Pb geochronology of the Mesoproterozoic Olympic Dam Cu–U–Au–Ag deposit, South Australia. Econ Geol 115:1855–1870])
  #bibitem(24, [Deckart K, Clark AH, Cuadra P, Fanning M (2013) Refinement of the time-space evolution of the giant Mio-Pliocene Río Blanco-Los Bronces porphyry Cu–Mo cluster, Central Chile: New U–Pb (SHRIMP II) and Re–Os geochronology and 40 Ar/ 39 Ar thermochronology data. Miner Depos 48:57–79])
  #bibitem(25, [Dickin AP (2005) Radiogenic isotope geology, 2nd edn. Cambridge University Press, Cambridge])
  #bibitem(26, [Dodson MH (1973) Closure temperature in cooling geochronological and petrological systems. Contrib Miner Petrol 40:259–274])
  #bibitem(27, [Eichhorn R, Höll R, Jagout E, Schärer U (1997) Dating scheelite stages: a strontium, neodymium, lead approach from the Felhertal tungsten deposit, Central Alps, Austria. Geochim Cosmichim Acta 61:5005–5022])
  #bibitem(28, [Faure G, Mensing TM (2005) Isotopes: principles and applications. Wiley, New York])
  #bibitem(29, [Fielding IOH, Johnson SP, Zi J-W, Rasmussen B, Muhling JR, Dunkley DJ, Sheppard S, Wingate MTD, Rogers JR (2017) Using in Situ SHRIMP U–Pb monazite and xenotime geochronology to determine the age of orogenic gold mineralization: an example from the Paulsens Mine, Southern Pilbara Craton. Econ Geol 112:1205–1230])
  #bibitem(30, [Frei R, Kamber BS (1995) Single mineral Pb–Pb dating. Earth Planet Sci Lett 129:261–268])
  #bibitem(31, [Frimmel HE (2005) Archaean atmospheric evolution: evidence from the Witwatersrand gold fields, South Africa. Earth-Sci Rev 70:1–46])
  #bibitem(32, [Giggenbach WF (1997) The origin and evolution of fluids in magmatic-hydrothermal systems. In: Barnes HL (ed) Geochemistry of hydrothermal ore deposits, 3rd edn. Wiley, New York, pp 737–795])
  #bibitem(33, [Goldfarb RJ, Groves DI, Gardoll S (2001) Orogenic gold and geologic time: a global synthesis. Ore Geol Rev 18:1–75])
  #bibitem(34, [Gradstein F, Ogg JG, Schmitz M, Ogg G (2020) The geologic time scale 2020, 2nd edn. Elsevier, Amsterdam])
  #bibitem(35, [Grandia F, Asmerom Y, Getty S, Cardellach E, Canals À (2000) Pb dating of MVT ore-stage calcite: implications for fluid flow in a Mesozoic extensional basin from Iberian Peninsula. J Geocheml Explor 69:377–380])
  #bibitem(36, [Hames W, Unger D, Saunders J, Kamenov G (2009) Early Yellowstone hotspot magmatism and gold metallogeny. J Volcanol Geotherm Res 188:214–224])
  #bibitem(37, [Heinrich CA (2015) Witwatersrand gold deposits formed by volcanic rain, anoxic rivers and Archaean life. Nat Geosci 8:206–209])
  #bibitem(38, [Henry CD, Elson HB, McIntosh WC, Heizler MT, Castor SB (1997) Brief duration of hydrothermal activity at Round Mountain, Nevada, determined from 40Ar/39Ar geochronology. Econ Geol 92:807–826])
  #bibitem(39, [Hitzman MW, Broughton DW (2017) Discussion: “Age of the Zambian copperbelt” by Sillitoe et al (2017). Miner Depos 52:1273–1275])
  #bibitem(40, [Kendrick MA, Burgess R, Pattrick RAD, Turner G (2001) Halogen and Ar–Ar age determinations of inclusions within quartz veins from porphyry copper deposits using complementary noble gas extraction techniques. Chem Geol 177:351–370])
  #bibitem(41, [Kuiper KF, Deino A, Hilgen FJ, Krijgsman W, Renne PR, Wijbrans JR (2008) Synchronizing rock clocks of Earth history. Science 320:500–504])
  #bibitem(42, [Leach DL, Bradley D, Lewchuk MT, Symons DT, Marsily G, Branon J (2001) Mississippi Valley-type lead–zinc deposits through geological time: implications from recent age-dating research. Miner Depos 36:711–740])
  #bibitem(43, [Li Q-L, Chen F, Yang J-H, Fan H-R (2008) Single grain pyrite Rb–Sr dating of the Linglong gold deposit, eastern China. Ore Geol Rev 34:263–270])
  #bibitem(44, [Li Y, Selby D, Feely M, Costanzo A, Li X-H (2017) Fluid inclusion characteristics and molybdenite Re–Os geochronology of the Qulong porphyry copper-molybdenum deposit. Tibet. Miner Depos 52:137–158])
  #bibitem(45, [Liu Y, Qi L, Gao J, Ye L, Huang Z, Zhou J (2015) Re–Os dating of galena and sphalerite from lead-zinc sulfide deposits in Yunnan Province, SW China. J Earth Sci 26:343–351])
  #bibitem(46, [Love DA, Clark AH, Hodgson CJ, Mortensen JK, Archibald DA, Farrar E (1998) The timing of adularia-sericite-type mineralization and alunite-kaolinite-type alteration, Mount Skukum epithermal gold deposit, Yukon Territory, Canada: 40 Ar– 39 Ar and U–Pb geochronology. Econ Geol 93:437–462])
  #bibitem(47, [Ludwig KR (2001) Isoplot v. 2.2—a geochronological toolkit for Microsoft Excel. Berkeley Geochron Cent Spec Publ 1a])
  #bibitem(48, [Maksaev V, Munizaga F, McWilliams M, Fanning M, Mathur R, Ruiz J, Zentilli M (2004) New chronology for El Teniente, Chilean Andes, from U–Pb, 40 Ar/ 39 Ar Re–Os, and fission-track dating: implications for the evolution of a supergiant porphyry Cu–Mo deposit. SEG Spec Publ 11:15–54])
  #bibitem(49, [Markey R, Hannah JL, Morgan JW, Stein HJ (2003) A double spike for osmium analysis of highly radiogenic samples. Chem Geol 200:395–406])
  #bibitem(50, [Marsh TM, Einaudi MT, McWilliams M (1997) 40 Ar/ 39 Ar geochronology of Cu–Au and Au–Ag mineralization in the Potrerillos district, Chile. Econ Geol 92:784–806])
  #bibitem(51, [Mattinson JM (2005) Zircon U–Pb chemical abrasion (“CA-TIMS”) method: combined annealing and multi-step partial dissolution analysis for improved precision and accuracy of zircon ages. Chem Geol 220:47–66])
  #bibitem(52, [McInnes BIA (2005) Application of thermochronology to hydrothermal ore deposits. Rev Mineral Geochem 58:467–498])
  #bibitem(53, [McKibben MA, Hardie LA (1997) Ore-forming brines in active continental rifts. In: Barnes HL (ed) Geochemistry of hydrothermal ore deposits, 3rd edn. Wiley, New York, pp 877–935])
  #bibitem(54, [Mercer CN, Reed MH, Mercer CM (2015) Time scales of porphyry Cu deposit formation: insights from titanium diffusion in quartz. Econ Geol 110:587–602])
  #bibitem(55, [Min K, Mundil R, Renne PR, Ludwig KR (2000) A test for systematic errors in 40 Ar/ 39 Ar geochronology through comparison with U–Pb analysis of a 1.1-Ga rhyolite. Geochim Cosmochim Acta 64:73–98])
  #bibitem(56, [Morelli RM, Creaser RA, Seltmann R, Stuart FM, Selby D, Graupner T (2007) Age and source constraints for the giant Muruntau gold deposit, Uzbekistan, from coupled Re–Os–He isotopes in arsenopyrite. Geology 35:795–798])
  #bibitem(57, [Muchez P, André-Mayer A, Dewaele S, Large R (2017) Discussion: age of the Zambian copperbelt. Miner Depos 52:1269–1271])
  #bibitem(58, [Nakai S, Halliday AN, Kesler SE, Jones HD, Kyle JR, Lane TE (1993) Rb-Sr dating of sphalerites from Mississippi valley-type (MVT) ore deposits. Geochim Cosmochim Acta 57:417–427])
  #bibitem(59, [Norman M (2023) The 187 Re– 187 Os and 190 Pt– 186 Os radiogenic isotope systems: techniques and applications to metallogenic systems. This volume])
  #bibitem(60, [Nozaki T, Kato Y, Suzuki K (2014) Re–Os geochronology of the Hitachi volcanogenic massive sulfide deposit: the oldest ore deposit in Japan. Econ Geol 109:2023–2034])
  #bibitem(61, [Qiu H-N, Jiang Y-D (2007) Sphalerite 40 Ar/ 39 Ar progressive crushing and stepwise heating techniques. Earth Planet Sci Lett 256:224–232])
  #bibitem(62, [Reed MH (1997) Hydrothermal alteration and its relationship to ore fluid composition. In: Barnes HL (ed) Geochemistry of hydrothermal ore deposits, 3rd edn. Wiley, New York, pp 303–365])
  #bibitem(63, [Renne PR, Mundil R, Balco G, Min K, Ludwig KR (2010) Joint determination of 40 K decay constants and 40 Ar\*/ 40 K for the Fish Canyon sanidine standard, and improved accuracy for 40 Ar/ 39 Ar geochronology. Geochim Cosmochim Acta 74:5349–5367])
  #bibitem(64, [Requia K, Stein H, Fonboté L, Chiaradia M (2003) Re–Os and Pb–Pb geochronology in the Archean Salobo iron oxide copper-gold deposit, Carajás mineral province, northern Brazil. Miner Depos 38:727–738])
  #bibitem(65, [Richards JP (2013) Giant ore deposits formed by optimal alignments and combinations of geological processes. Nat Geosci 6:911–916])
  #bibitem(66, [Rutherford E, Soddy F (1902a) The cause and nature of radioactivity. Pt I Philos Mag 4 (Ser 6):370−396])
  #bibitem(67, [Rutherford E, Soddy F (1902b) The cause and nature of radioactivity. Pt II Philos Mag 4 (Ser 6):569−585])
  #bibitem(68, [Saintilan NJ, Creaser RA, Bookstrom AA (2017) Re–Os systematics and geochemistry of cobaltite (CoAsS) in the Idaho cobalt belt, Belt-Purcell Basin, USA: evidence for middle Mesoproterozoic sediment-hosted Co–Cu sulfide mineralization with Grenvillian and Cretaceous remobilization. Ore Geol Rev 86:509–525])
  #bibitem(69, [Saintilan NJ, Selby D, Creaser RA, Dewaele S (2018) Sulphide Re–Os geochronology links orogenesis, salt and Cu–Co ores in the Central African Copperbelt. Sci Rep 8:14946])
  #bibitem(70, [Schaltegger U (2007) Hydrothermal zircon. Elements 3(1):51–79])
  #bibitem(71, [Schaltegger U, Schmitt AK, Horstwood MSA (2015) U-Th–Pb zircon geochronology by ID-TIMS, SIMS, and laser ablation ICP-MS: recipes, interpretations, and opportunities. Chem Geol 402:89–110])
  #bibitem(72, [Schirra M, Laurent O (2021) Petrochronology of hydrothermal rutile in mineralized porphyry Cu systems. Chem Geol 581:120407])
  #bibitem(73, [Schmitz MD, Schoene B (2007) Derivation of isotope ratios, errors, and error correlations for U–Pb geochronology using 205 Pb– 235 U–(233 U)-spiked isotope dilution thermal ionization mass spectrometric data. Geochem Geophys Geosys 8:Q08006. https:\/\/doi.org/10.1029/2006GC001492])
  #bibitem(74, [Scott SD (1997) Submarine hydrothermal systems and deposits. In: Barnes HL (ed) Geochemistry of hydrothermal ore deposits, 3rd edn. Wiley, New York, pp 797–875])
  #bibitem(75, [Seward TM, Barnes HL (1997) Metal transport by hydrothermal ore fluids. In: Barnes HL (ed) Geochemistry of hydrothermal ore deposits, 3rd edn. Wiley, New York, pp 435–485])
  #bibitem(76, [Sillitoe RH (1988) Epochs of intrusion-related copper mineralization in the Andes. J South Am Earth Sci 1:89–108])
  #bibitem(77, [Sillitoe RH (2010) Porphyry copper systems. Econ Geol 105:3–41])
  #bibitem(78, [Sillitoe RH, Perelló J, Creaser RA, Wilton J, Wilson AJ, Dawborn T (2017a) Age of the Zambian copperbelt. Miner Depos 52:1245–1268])
  #bibitem(79, [Sillitoe RH, Perelló J, Creaser RA, Wilton J, Wilson AJ, Dawborn T (2017b) Reply to discussions of “Age of the Zambian Copperbelt” by Hitzman and Broughton and Muchez et al. Miner Depos 52:1277–1281])
  #bibitem(80, [Simmons SF, Brown KL (2006) Gold in magmatic hydrothermal solutions and the rapid formation of a giant ore deposit. Science 314:288–291])
  #bibitem(81, [Skinner BJ (1997) Hydrothermal mineral deposits: what we do and don’t know. In: Barnes HL (ed) Geochemistry of hydrothermal ore deposits, 3rd edn. Wiley, New York, pp 1–29])
  #bibitem(82, [Smith PE, Evensen NM, York D, Szatmari P, de Oliveira DC (2001) Single-crystal 40 Ar– 39 Ar dating of pyrite: no fool’s clock. Geology 29:403–406])
  #bibitem(83, [Stein HJ, Markey RJ, Morgan JW, Hannah JL, Scherstén A (2001) The remarkable Re–Os chronometer in molybdenite: How and why it works. Terra Nova 13:479–486])
  #bibitem(84, [Strutt RJ (1905) On the radioactive minerals. Proc R Soc London Ser A 76:88–101])
  #bibitem(85, [Sylvester PJ (2008) LA-(MC)-ICP-MS trends in 2006 and 2007 with particular emphasis on measurement uncertainties. Geostand Geoanal Res 32:469–488])
  #bibitem(86, [Symons DTA, Sangster DF (1994) Palaeomagnetic methods for dating the genesis of mississippi valley-type Lead-Zinc deposits. In: Fontboté L, Boni M (eds) Sediment-hosted Zn–Pb Ores. Spec Publ Soc Geol Appl Miner Depos 10:42−58])
  #bibitem(87, [Tan Q, Xia Y, Xie Z, Wang Z, Wei D, Zhao Y, Yan J, Li S (2019) Two hydrothermal events at the Shuiyindong Carlin-type gold deposit in southwestern China: insight from Sm–Nd dating of fluorite and calcite. Minerals 9:230])
  #bibitem(88, [Tretbar DR, Arehart GB, Christensen JN (2000) Dating gold deposition in a Carlin-type gold deposit using Rb/Sr methods on the mineral galkhaite. Geology 28:947–950])
  #bibitem(89, [Veizer J, Laznicka P, Jansen SL (1989) Mineralization through geologic time: recycling perspective. Am J Sci 289:484–524])
  #bibitem(90, [Vielreicher NM, Groves DI, Fletcher IR, McNaughton NJ, Rasmussen B (2003) Hydrothermal monazite and xenotime geochronology: a new direction for precise dating of orogenic gold mineralization. SEG Newsl 53(1):10–16])
  #bibitem(91, [Von Quadt A, Erni M, Martinek K, Moll M, Peytcheva I, Heinrich CA (2011) Zircon crystallization and the lifetimes of ore-forming magmatic-hydrothermal systems. Geology 39:731–734])
  #bibitem(92, [Wafforn S, Seman S, Kyle RJ, Stockli D, Leys C, Sonbait D, Cloos M (2018) Andradite garnet U–Pb geochronology of the big Gossan skarn, Ertsberg-Grasberg mining district, Indonesia. Econ Geol 113:769–778])
  #bibitem(93, [Watson JV (1978) Ore deposits through geological time. Proc R Soc London 362:305–328])
  #bibitem(94, [Weis P, Driesner T, Heinrich CA (2012) Porphyry-copper ore shells form at stable pressure-temperature fronts within dynamic fluid plumes. Science 338:1613–1616])
  #bibitem(95, [Wernicke RS, Lippolt HJ (1994) Dating of vein specularite using internal (U+Th)/4He isochrons. Geophys Res Lett 21:345–347])
  #bibitem(96, [Wilkinson JJ (2013) Triggers for the formation of porphyry ore deposits in magmatic arcs. Nat Geosci 6:917–925])
  #bibitem(97, [Yuan S, Peng J, Hao S, Li H, Geng J, Zhang D (2011) In-situ LA-MC-ICP-MS and ID-TIMS U–Pb geochronology of cassiterite in the giant Furong tin deposit, Hunan Province, South China: new constraints on the timing of tin-polymetallic mineralization. Ore Geol Rev 43:235–242])
  #bibitem(98, [Zhang Z, Xie G, Mao J, Liu W, Olin P, Li W (2019) Sm-Nd dating and in-situ LA-ICP-MS trace element analyses of scheelite from the Longshan Sb–Au deposit, Xiangzhong metallogenic province, south China. Minerals 9:87])
  #bibitem(99, [Zhou H, Sun X, Wu Z, Liao J, Fu Y, Li D, Hollings P, Liu Y, Lin H, Lin Z (2017) Hematite U–Pb geochronometer: insights from monazite and hematite integrated chronology of the Yaoan gold deposit, Southwest China. Econ Geol 112:2023–2039])
]
