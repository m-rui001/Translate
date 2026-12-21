#import "../template.typ": *
#import "../cetz_figs.typ": *

#chapter-head(10, "机制异质性可能破坏多方法研究的诸多威胁",
  "The Many Threats from Mechanistic Heterogeneity That Can Spoil Multimethod Research",
  "Markus B. Siewert, Derek Beach")

#abstract-box[
  过去十年中，把跨案例分析与案例内分析结合起来的多种方法研究（MMR）设计在社会科学中获得相当大的吸引力。MMR 流行的一个理由基于如下观念：不同方法可以相互补充，即一种方法的优势可以弥补另一种方法的盲点与弱点，反之亦然。在本章中，我们批判性地讨论 MMR 的这一核心前提，重点放在把某种跨案例方法（如标准回归或定性比较分析）与案例研究分析结合使用时应用的外部有效性。在简要概述 MMR 的理由之后，我们详细讨论在研究情境很可能表现出机制异质性时，推导关于机制的可推广主张的问题。在此过程中，我们澄清所谓机制异质性的含义，以及研究者应在何处寻找机制异质性的潜在来源。最后，我们提出一种策略，通过基于总体多样性战略性地选择案例进行案例内分析，逐步更新我们对关于因果机制主张之外部有效性的信心。
]

#objective-box(items: (
  [理解社会科学中多方法研究背后的主要理由。],
  [了解不同的本体论与认识论假设及其对开展多方法研究的后果。],
  [分析性地把握机制异质性概念。],
  [批判性讨论机制层面因果异质性的不同来源，及其对多方法研究中因果推断的影响。],
  [更有意识地为自己研究项目生成推广策略，并批判性检查现有多方法研究的外部有效性。],
))

#sec[10.1　引言]

过去几十年中，多种方法研究（MMR）在公共政策分析中获得了相当大的流行（关于公共政策中 MMR 研究的概述见 Fielding, 2010; Hendren et al., 2018; Wolf, 2010），呼应了政治学与社会科学中的普遍趋势（开创性工作见 Lieberman, 2005；最新讨论见 Beach & Kaas, 2020; Goertz, 2017; Humphreys & Jacobs, 2015; Seawright, 2016）。许多文本把 MMR 定义为使用两种或更多方法分析同一研究主题的任何研究设计，通常涉及对原因与结果之间关联模式的跨案例分析，以及对因果联系如何运作的案例内分析（各种定义见 Creswell & Plano Clark, 2018; Schoonenboom & Burke Johnson, 2017; Tashakkori & Teddlie, 2021）。#footnote[在本章中，我们有意搁置使用解释性技术的 MMR 问题。无论其许多优点如何，解释性技术聚焦的研究主题从根本上不同于本章讨论的因果问题类型。因此，我们保持在宽泛的本体论假设内：因果关系以因果效应/不变关联与因果机制的形式存在，并且可以经验地考察（见第 2 章）——这一线索连接本卷所有贡献。关于解释性方法的最新发展，见 Schwartz-Shea 与 Yanow（2012）。]

MMR 能否兑现这一承诺——不同方法能否有效互补并加强整体因果推断，“因为单独来看，每种证据都有显著局限”（Clarke et al., 2014, 341）——这一问题并非没有争议。事实上，方法论文献中有一条值得注意的脉络反思 MMR 中的相互补充观念。这场辩论的核心涉及：作出不同类型因果主张、使用不同类型证据的不同方法，是否真的能像通常描绘的那样无缝融合（Beach & Kaas, 2020）。除其他事项外，已有强调指出，MMR 可能涉及概念拉伸问题，甚至可能在分析从跨案例层转向案例内层时向概念添加/删除特定因果属性而引入概念不协调（Ahmed & Sil, 2009; Ahram, 2013）。类似地，虽然案例研究可以用于检查测量误差或发展情境敏感指标（例如 Seawright, 2016, 50–53），但把案例内观察转换为可比较的跨案例数据，以及反过来，既不直观也不直接（Ahram, 2013; Kuehn & Rohlfing, 2009）。最后，人们经常提到案例研究可以在 MMR 中用于检查跨案例层解释模型的说明不足和/或说明过度（Lieberman, 2005; Seawright, 2016: 67–74）。然而，Rohlfing（2008）有说服力地表明，模型误设可以在不同分析层次之间传播，因为残差与效应量可能指向错误的案例进行进一步案例内研究，从而加剧状况，因为错误模型通过观察错误案例而被证实。简言之，众多陷阱可能使 MMR 设计中不同路径与方法的有效整合复杂化。

本章聚焦另一个重要问题：通过研究因果机制在一个案例中如何运作而获得的洞见，如何推广到我们没有用案例研究考察、但在跨案例层看起来相似的案例？迄今为止，推广问题在政治学 MMR 文献中很大程度上被忽视。如下文所示，在表现出机制异质性的情境中，关于机制的推广尤其困难。我们把机制异质性定义为多个不同机制把同一解释因素 $X$ 连接到同一结果 $Y$ 的情形（Álamos-Concha et al., 2021; Beach et al., 2019）。例如，我们可能发现认知权威（即专家）在一个案例中通过专家加入官僚机构本身从而获得接触决策者渠道的过程，取得对一项政策的影响（Löblová, 2018）。然而在另一个案例中，影响可能通过其他过程实现，例如专家或游说者从外部框定辩论。

这种机制层面的异质性与复杂性形式在基于案例的方法论文献中被广泛讨论（Beach & Pedersen, 2016, 2019; Bennett & Checkel, 2015; Blatter & Haverland, 2012; Falleti & Lynch, 2009; George & Bennett, 2005; Rohlfing, 2012）。然而，在大多数处理跨案例与案例内分析整合的论述中，它很大程度上被忽视（但见 Beach et al., 2019; Goertz, 2017; Weller & Barnes, 2016），这就是为什么我们尚未很好理解如何在 MMR 中让跨案例与案例内分析相互沟通。简言之，跨案例分析告诉我们 $X$ 与 $Y$ 层面的差异与相似性；相反，案例内分析告诉我们 $X$ 与 $Y$ 之间的联系（如果有）。事实上，我们正在作出不同类型的因果主张，使用非常不同类型的经验材料（Clarke et al., 2014）。

在一本关于政策研究中因果关系的文集中讨论这一问题，有几个重要理由。第一，我们可以观察到社会科学中一种明显的“机制转向”逐渐扩展到各子领域，包括公共政策分析领域（例如 Capano et al., 2019; Capano & Howlett, 2021; Fontaine, 2020; Kay & Baker, 2015; Lindquist & Wellstead, 2019; van der Heijden et al., 2019）。例如，Fontaine（2020, 274）强调，一个新出现的共识认为，通过过程追踪产生关于机制的证据对比较政策分析具有显著“潜在贡献”。Capano 与 Howlett（2021, 142，原文斜体）更进一步，主张“政策制定者……如果想要设计出实际上比不常更常发生的事情，并逃脱构思不良的相关默会知识、经验与启发式的陷阱，就需要一种关于政策工具部署时会发生什么以及如何发生的现实主义因果理论。”然而第二，如果我们接受产生全面因果解释既需要 $X$ 与 $Y$ 相关/关联的稳健证据，也需要连接 $X$ 与 $Y$ 的因果机制的可靠证据，那么把机制性主张从一个已研究案例推广到属于同一总体的其他案例的能力就成为一个显著问题。在一个案例研究中，我们可能发现联系以某种方式运作，但如果我们没有同样调查其他案例，如何知道联系（如果有）是否类似？例如，我们能否假定政治企业家在危机期间奏效的某一策略会在其他情境中奏效？假定机制在其他未研究案例中以类似方式运作，实际上是根据希望而非证据进行推广。如果研究者与政策制定者需要知道什么有效、如何有效以及在什么条件下有效，那么对某案例总体内运作的底层机制进行充分知情的绘图，对推广 $X$ 与 $Y$ 在总体内不同案例中如何联系至关重要。

本章结构如下：10.2 节概述 MMR 设计背后的基本观念，介绍主要模板，并讨论结合跨案例与案例内分析时关键的本体论与认识论差异。10.3 节通过说明机制层面异质性意味着什么来处理机制异质性问题。之后，10.4 节呈现一组精选的潜在来源，研究者应据此检查 MMR 中的机制异质性。10.5 节讨论一种对机制异质性敏感的渐进推广策略，其主要目标是通过逐步扩展关于机制在不同（组）案例中如何运作的知识，逐步更新对机制外部有效性的信心。本章以若干结语收尾。

#sec[10.2　MMR 背后的基本观念]

在 MMR 中结合跨案例方法与案例内方法的主要理由，是它允许研究者作出不同类型的因果推断（例如 Beach, 2020; Beach & Rohlfing, 2018; Goertz, 2017; Lieberman, 2005; Rohlfing & Schneider, 2018; Seawright, 2016; Weller & Barnes, 2016）。一方面，跨案例分析特别擅长通过考察受控实验、相关性或集合关系等形式的规律关联，跨案例样本识别原因—结果关系。另一方面，案例内分析可以通过追踪底层因果机制，确立一个或若干原因与相应贡献之间的因果联系。通过整合两种分析视角并把方法结合使用以处理共同研究主题，有理由认为可以加强推断的合理性与稳健性，因为每种分析模式都有特定优势，可以弥补另一种的盲点（Cartwright, 2011; Clarke et al., 2014; Steel, 2008）。

但这种分工在研究实践中如何运作？MMR 文献已经产生大量不同设计的分类法与类型学（见 Bryman, 2006; Creswell & Plano Clark, 2018; Schoonenboom & Burke Johnson, 2017; Tashakkori & Teddlie, 2021 等）。一个常见的界定要素是方法是平行还是顺序应用。在平行设计中，两种或更多方法同时应用；在顺序设计中，一种在另一种之后使用。另一个特征是 MMR 研究各部分是否相互依赖或独立执行。在前一种情形中，一项研究的洞见为另一项的数据收集和/或分析提供信息；在后一种情形中，数据收集和/或分析在每种方法内部单独进行。

顺序研究策略可能是政治学研究中最常见的。通常区分两种变体（例如 Beach & Rohlfing, 2018, 11–18; Lieberman, 2005; Rohlfing, 2008; Rohlfing & Schneider, 2018, 44–45; Seawright, 2016）。在“跨案例在先/案例内在后”设计中，研究者从某种跨案例分析开始，识别一组解释因素 $X$ 与感兴趣结果 $Y$ 之间的稳健联系。随后基于第一分析步骤的发现进行一个或若干案例研究。另一方面，“案例内在先/跨案例在后”设计遵循相反逻辑。这里，分析从案例内层开始，揭示某种因果联系和/或机制，然后继续跨案例分析，探索所识别关系是否也在案例总体中成立。

虽然 MMR 方法学工作最初动机之一（至少部分地）克服定性与定量方法之间的分裂，但近期辩论再次强调研究路径之间的本体论与认识论差异，以及它们把不同文化的方法整合到一个（至少有些连贯的）MMR 设计中造成的挑战。至少可以区分两类路径：基于方差与基于案例（以下见 Beach & Kaas, 2020）。

#note-box("框 10.1　MMR 的基于方差路径与基于案例路径")[
  关于 MMR 基于方差与基于案例路径的问题，需要放在科学哲学（例如 Cartwright, 2011; Russo & Williamson, 2011）与政治学更广泛的讨论中。在此意义上，它连接到开创性读物如 King 等人（1994），后者主张在定量与定性（即经验取向的基于案例方法）之间共享因果推断理解。这在近期辩论中受到挑战，后者（再次）指出定性与定量方法之间的本体论与认识论差异（Brady & Collier, 2010）。因此，出现了针对不同 MMR 设计的方法学指南，取决于其所立足的研究传统（概述见 Beach & Kaas, 2020）。

  正如正文所指出，基于方差的 MMR 路径（例如 Lieberman, 2005; Seawright, 2016; Weller & Barnes, 2014, 2016）通常建立在潜在结果框架（即反事实因果）之上。它采用自上而下视角，主要目标是在案例总体或其样本中识别稳健因果效应（以随机对照试验为黄金标准）。随后在案例内层评估因果关系是否成立。使用受控比较的跨案例分析是因果推断的主要工具，聚焦于差异制造。为对齐跨案例与案例内分析，基于方差的路径通常把因果机制理解为中间变量，其差异制造可通过案例间受控比较评估。

  对于基于案例的 MMR 路径，其本体论基础多种多样，依赖规律性理论（如 QCA）或机制（如过程追踪）（Beach & Rohlfing, 2018; Goertz, 2017; Rohlfing & Schneider, 2018; Schneider & Rohlfing, 2016；另见第 1、2、6、7 章）。然而，所有现有框架的共同点是，主要因果推断通过案例研究方法（如过程追踪）在案例内层发生。在这方面，基于案例的路径是自下而上的，聚焦于因果在单个案例中如何展开，之后才可能向其他案例推广。至于对因果机制的理解，正在形成一种关于机制的生产性说明的共识——本章也赞同——它把机制理解为行动者从事活动，以生产性因果关系把原因与结果连接起来。尽管如此，关于如何识别机制运作的认识论讨论仍在继续（另见第 2、6、8 章）。
]

#sec[10.3　MMR 中机制异质性对外部有效性的问题]

从一个已研究案例推广关于机制运作的结论到未研究的其他案例，是社会科学及之外的关键问题（例如 Cartwright, 2011; Khosrowi, 2019; Steel, 2008; Wilde & Parkkinen, 2019）。知道一项政策干预在一个案例中如何运作，并不必然告诉我们它在其他未研究案例中会如何运作。

这一问题在基于案例的路径中显而易见，其中机制考察是主要推断工具。但作出关于机制的可推广主张的能力对基于方差的路径也必不可少。例如，Weller 与 Barnes（2014, 21）主张案例内分析的一个目标是“理解单个案例层面的实质关系，并利用这些洞见了解具有该实质关系的案例总体”。因此，大型 N 中介分析（见第 6 章）常被用于研究机制。然而，使用基于方差的方法研究许多案例，我们了解的是 $X$（或中间变量）对 $Y$ 值的平均因果效应。平均值并不告诉我们联系在任何给定案例中如何运作。用 Cartwright 的话说，平均因果效应告诉我们“它在某处有效”，却让我们对它在任何给定案例中实际如何运作一无所知（Cartwright, 2011）。

一旦我们使用案例内分析在一个已研究案例中发现因果机制，关键问题就是：能否推断类似——注意：不是完全相同！——的机制也在其他案例中连接 $X$ 与 $Y$？换言之，我们如何确保关于因果机制发现的外部有效性？答案在很大程度上取决于案例内层因果异质性的程度。

如果两个或更多足够相似的机制在显示 $X$ 与 $Y$ 同一关系的所有案例中运作，我们称为机制同质性。相反，机制异质性指两种情形：（1）同一 $X$ 与 $Y$ 通过不同机制连接（机制殊途同归）；或（2）同一 $X$ 触发不同机制导致不同 $Y$（机制多途同归）（Beach, 2020; Beach et al., 2019; Beach & Rohlfing, 2018; Falleti & Lynch, 2009; George & Bennett, 2005; Gerring, 2010; Goertz, 2017; Sayer, 2000; Weller & Barnes, 2016）。需要注意的是，我们不把因果机制理解为事件链，而是理解为过程层面的因果解释，说明行动者正在做什么。该说明解释行动者的活动为何相互连接，以及它们如何有助于在案例中产生结果。当然，这些过程层面解释可以具有不同细节（即抽象）程度。最抽象层面是聚焦最关键互动的图式理论，以非常抽象的术语描述行动者及其行为（例如“政治企业家发表演讲试图框定辩论”）。另一极端是非常详细、案例特定的说明，使用专有名词描述行动者，包含许多不同部分，活动被非常详细地说明（框 10.2）。

#note-box("框 10.2　因果异质性")[
  因果异质性一词包含一系列与复杂因果模式相关的现象，这些模式可以刻画任何 $X/Y$ 关系。在统计文献中，因果异质性问题起重要作用，例如当考虑给定总体中不同子群是否对特定处理（如实施的某项政策工具）作出不同反应时（例如 Seawright, 2016; Pearl, 2017; Xie et al., 2012）。因果异质性问题在 QCA 语境中也很突出，在那里围绕合取因果、殊途同归与非对称性加以讨论（Ragin, 2008；另见第 7 章）。然而，研究者必须意识到，因果异质性不仅涉及 $X/Y$ 关系，也涉及机制层面（例如 Beach et al., 2019; Beach & Rohlfing, 2018; Goertz, 2017; Weller & Barnes, 2016）。
]

#fig("10.1", [机制同质性与异质性的抽象例子。作者绘制。], scale(100%, reflow: true, cetz_10_1()), width: 96%)

图 10.1 用简洁形式的因果图说明简单 $X/Y$ 关系的机制同质性与异质性问题。第一个情景显示机制同质性的一种变体，其中 $X$ 与 $Y$ 在两个案例中都通过同一机制（CM1）连接。相反，接下来的情景都指向不同形式的机制异质性。

在第二个情景中，两个单一但不同的机制把同一 $X$ 连接到同一 $Y$，一个案例中为 CM1，另一个案例中为 CM2。#footnote[当然，当整个过程在案例之间不同时异质性适用，但当其中部分显示有意义的多样性时也适用。]

第三个情景变得更复杂。这里，同一 $X$ 在两个案例中触发多个机制，即机制多途同归；然而只有一个机制为两个案例共享（CM1），而两个案例在 $X$ 触发的第二个机制上不同，即 CM2 对 CM3。

最后，第四个情景显示不同机制如何在案例之间以不同方式相互作用——一个案例中为 CM1 与 CM2，第二个案例中为 CM1、CM2 与 CM3。

当然，这些例示都是非常简单的场景。更常见的是，解释模型不涉及单个因素，而涉及若干因素 $X_1, X_2, X_3, dots, X_i$。这里模式可能变得复杂得多。因果机制可以相加或相互作用，以不同顺序出现，显示互补而非冲突效应（进一步例示见 Beach & Rohlfing, 2018, 18–25; Goertz, 2017, 53–57; Mikkelsen, 2017, 429–34; Weller & Barnes, 2016, 433–37）。例如，$X_1$ 与 $X_2$ 可能触发两个机制 CM1 与 CM2，但在一个案例中这同时发生，而在其他背景中 $X_1$ 先于 $X_2$，甚至 $X_1$ 触发 CM1，进而导致 $X_2$ 触发 CM2——突出作为机制异质性反映的时间或因果排序。另一个例子在“掩蔽”标签下讨论（Clarke et al., 2014; Steel, 2008, 68; 另见 George & Bennett, 2005, 145–47）。掩蔽意味着给定 $X$ 可能通过多个对 $Y$ 有相反效应的机制连接到同一 $Y$。例如，一场危机可能触发一个过程，其中一些行动者疯狂寻找解决方案并为其辩护。与此同时，同一危机可能推动其他行动者变得规避风险，从而启动抵抗任何变化的过程。在该案例中，两个过程都可能运作，结果是双方都不想要的某种温和变化的妥协。

#sec[10.4　MMR 中机制异质性的来源]

当在 MMR 中结合跨案例分析与案例内分析以识别因果机制并对其作出可推广主张时，一个关键问题是跨案例层所利用的信息通常对机制在案例内层发生什么没有信息量。让我们回顾图 10.1 展示的抽象例子：仅看 $X/Y$ 关系根本无法确定连接 $X$ 与 $Y$ 的机制究竟如何展开。在此背景下，通过研究机制在一个案例中如何运作并将其推广到其他未研究案例，极其冒险。同一 $X/Y$ 关系下可能潜伏着非常不同的机制情景。

在下一节勾勒对机制异质性敏感的推广策略之前，我们讨论三个主要潜在机制异质性来源，以便研究者知道在推广机制主张时到哪里寻找异质性陷阱（框 10.3）。

#note-box("框 10.3　机制异质性的潜在来源")[
  与跨案例分析一样，机制层面因果同质性假设通常过于英雄主义，难以在社会科学中满足。因此，我们主张在开展案例内分析一般而言以及 MMR 特别而言时，应把机制异质性作为默认假设（Beach et al., 2019）。研究者如果想避免对因果机制运作作出有缺陷的推广，就不应只是假定事情在不同案例中以相同方式运作，而应经验检验总体中是否存在机制异质性。

  机制异质性的非穷尽、非排他来源清单包括（但不限于）：基于具有特定因果属性之多重属性的复杂概念与测度；概念内及测度中的定性修饰语触发多个不同机制；省略的因果因素与混杂因素；变化的背景与情境条件差异；在跨案例层被识别为冗余或不显著但在机制层仍有因果影响的因子；或构成 $X/Y$ 关系基础的不同形式的时间/因果动态。
]

#subsec[10.4.1　复杂概念或测度]

机制异质性的第一个来源是跨案例分析中使用的概念与测度捕捉不止一种因果属性，并可能触发多个机制。社会科学中的概念通常被视为具有若干分析层次即属性与指标的多维构造（Adcock & Collier, 2001; Goertz, 2020）。概念与概念形成文献已经发展出多种策略来系统化一个概念的构成属性，使其能富有成效地应用于经验研究。

在所谓的概念形成*经典路径*中，一个概念的构成属性各自必要且共同充分（Goertz, 2020; Sartori, 1970）。图 10.2a 的文氏图说明底层逻辑：我们从三个构成属性（A、B、C）出发。对使用经典路径的概念而言，要捕捉一个案例，全部三个属性都必须存在——即 A 且 B 且 C。如果三个属性中只缺一个，该社会现象就不算作该概念的一个表现。

另一方面，*家族相似路径*提供另一种概念形成策略。与经典路径相反，概念只有充分属性，没有某个特征是各自必要的。在家族相似下，当一个案例具有至少一个构成属性时，无论哪一个，就由该概念描述。图 10.2d 的文氏图说明这一路径：A 或 B 或 C 的存在——或三者任何组合——足以使概念出现（Barrenechea & Castillo, 2019; Goertz, 2020）。#footnote[在形式上，经典概念形成路径依赖逻辑 AND 组合，以布尔“\*”标记，即 A·B·C。家族相似路径基于逻辑 OR 组合，以布尔“+”标记，即 A+B+C。另见第 7 章定性比较分析。]

除了这两种标准概念形成路径，*混合类型*也可能。例如，一种变体中没有单一充分属性可构成概念；相反，若干概念属性必须存在，但其中没有一个必要。例如，如果要求三个属性中至少两个存在才能出现概念，这可能意味着概念描述任何显示 A 与 B，或 A 与 C，或 B 与 C，或 A、B 与 C 的案例。图 10.2c 基于三个（$n$）概念属性例示这一逻辑，其中至少两个（$m$）必须给定概念才适用。

两种标准路径的另一种混合类型基于如下观念：概念的一个或更多构成属性是必要的，但还需要额外属性，这些属性必要但不充分。例如，再次设想由三个属性 A、B、C 构成的概念，我们可以设想 A 是必要的，但还必须加入 B 或 C，案例才由相应概念描述。如图 10.2b 所示，该概念只有在 A 之外还满足另一个属性时才适用。#footnote[形式上可表达为 A·(B+C)。]

这与机制异质性有什么关系？关键在于这些结构可能把不同水平的（因果）异质性引入概念（Barrenechea & Castillo, 2019; Beach et al., 2019; Collier & Mahon, 1993; Goertz, 2020）。如图 10.2a 所强调，基于必要且共同充分条件的概念非常同质，因为只有显示全部三个属性的案例才由该概念描述。在谱系另一端，遵循家族相似逻辑的概念显示高度潜在异质性，因为总共有七种特征组合导致概念出现——即除 ~A·B·C 之外的所有组合（图 10.2d）。两种混合类型位于中间。由于不同属性具有不同因果属性并可能触发不同因果机制，不难设想这也会导致机制异质性。

Binder（2015）关于国际冲突中稳健联合国干预条件的研究说明了这一点。这里，“溢出效应”因素通过捕捉不同溢出方面的三个属性概念化。三个方面是：第一，难民流；第二，跨国运作的叛乱团体；第三，其他负面效应如毒品贩运、恐怖主义与经济衰退。要算作具有溢出效应的冲突，按照家族相似路径，三个因素中任何一个都充分。在这种情况下，跨案例分析中编码为经历溢出效应的案例按设计包含机制异质性：一些只遭受其中一个因素，即难民流或跨国运作叛乱者或经济衰退；另一些则来自两个甚至全部三个因素的组合。但每个属性触发的因果机制很可能非常不同，尽管它们都被编码为“溢出效应”案例。

在此类情境中，仅通过观察 $X$（这里即溢出效应）与 $Y$（这里即联合国干预）之间的关系，我们不知道给定案例中实际存在哪个机制。因此，我们不能从一个案例推广到任何其他案例，因为不清楚只显示高难民流的案例是否触发与只有跨国运作叛乱者或三个属性都存在的案例相同的机制。至多，我们可能推广到共享相同概念属性组态的案例。但如下文所强调，即便这也困难，因为共享相同属性的案例中仍可能有不同动态在起作用。

（因果）异质性问题涉及各种概念形成策略与复杂测度。如果构建子类型并以排序量表形式使用，也会发生（Collier & Levitsky, 1997; Møller & Skaaning, 2010）。它内在于指数构建，后者建立在指数不同层次同质性假设之上（Barrenechea & Castillo, 2019）。它也可能适用于词汇量表，其中定义属性按层级排列，较低层属性对下一较高层是必要的（Skaaning et al., 2015）。

总之，在研究公共政策现象时，我们应预期因果异质性、进而机制异质性普遍存在，尤其考虑到跨案例分析中复杂概念的广泛使用。虽然如果只对确立 $X/Y$ 关系感兴趣，这可能不是问题；但如果目标是把案例内层获得的洞见推广到更大的未研究案例样本，它就变成 MMR 中的关键陷阱。在这种情况下，简单假定因果机制在所有案例中以类似方式展开是没有保证的。

#fig("10.2", [概念形成策略与概念异质性。作者根据 Barrenechea 与 Castillo（2019）绘制。], scale(100%, reflow: true, cetz_10_2()), width: 98%)

#subsec[10.4.2　已知与未知的省略条件]

机制异质性的第二个来源来自跨分析中已知和/或未知的省略条件。未知省略条件问题，即不属于原始模型的背景或解释因素，在方法论文献中常被讨论为 MMR 的问题（Kuehn & Rohlfing, 2009; Radaelli & Wagemann, 2018; Seawright, 2016; Weller & Barnes, 2016）。已知省略条件，即因在跨案例分析中不产生差异而未在案例内分析中考虑的因素，在文献中较少被问题化（但见 Álamos-Concha et al., 2021; Beach et al., 2019; Schneider & Rohlfing, 2019）。跨案例分析中省略的条件可以实质性影响案例内层，因为它们可能引入额外机制或与现有机制互动。对于从解释模型中省略的因素，问题很直接，例如在文献中作为潜在混杂因素被广泛讨论（例如 Goertz, 2017; Radaelli & Wagemann, 2018; Seawright, 2016; Weller & Barnes, 2014）。然而，被省略的背景（即情境）条件也可以起重要作用，因为它们可能影响机制如何运作（即 Bunge, 1997; George & Bennett, 2005; Gerring, 2010; Goertz & Mahoney, 2009; Sayer, 2000）。这一思路也很好地契合 Pawson 与 Tilley（1997）关于现实评估的背景—机制—结果（CMO）框架。简言之，该框架主张任何因果关系背后的机制都需要被恰当地置于背景中，而它们在不同背景中以相似还是不同方式运作仍是一个经验问题。回到上面溢出效应与联合国干预强度的例子（Binder, 2015），关于从一个案例向另一个案例推广的一个问题会问：机制是否随冲突持续时间而不同。例如，在旷日持久的冲突中，暴力强度可能起伏，并可能出现多波难民，每一波都累积更多国际行动压力。在短暂但极端暴力的冲突中可能观察到不同动态。当然，这对把机制视为不同是否有意义取决于理论视角。

虽然分析中未考虑的条件可以在机制异质性及机制跨案例推广中起关键作用，但它们不是唯一来源。在整合案例内与跨案例分析以对机制作出推广时，我们可能想到的一个问题是：解释因素可能在跨案例层被证明冗余、无关或不显著，但在案例内层仍起重要因果作用。这是因为严格说来，原因运作的层次总是在单个案例之内。因此，使用统计技术或 QCA 确立差异制造者模式并不告诉我们案例内部发生什么；相反，它们只允许我们观察跨案例的（不）变异模式。

例如，一个 QCA 模型可能显示条件 C 无关，因为结果 $Y$ 与 C 在场（如 ABC）及其缺席（如 A B~C）一起出现。简言之，从跨案例视角看 C 不是差异制造者（Baumgartner & Falk, 2019；另见第 7 章）。然而，一旦下移到案例层，C 的在场或缺席可能对机制运作有因果相关性，因为它仍构成因果机制嵌入其中的分析上重要背景（Álamos-Concha et al., 2021; Beach et al., 2019; Schneider & Rohlfing, 2019）。对回归分析中被证明（不）显著的变量也同样。回归所说的一切是 $X$ 平均而言对 $Y$ 有特定效应，或没有；但给定因素是否影响机制在给定案例中如何运作是完全不同的问题，只能通过案例内分析处理，因为该信息不能从统计效应推导（Goertz, 2017; Seawright, 2016; Weller & Barnes, 2014）。

总之，像背景敏感性、恰当界定情境或省略因素作为因果异质性来源之类的问题，在讨论各种跨案例与案例内方法的文献中被广泛承认。从 MMR 与推广因果机制的任务看，问题加剧，因为研究者需要意识到 $X$ 对 $Y$ 效应之下有限的同质性，以及多个机制跨案例子集连接 $X$ 与 $Y$ 的可能性。

#subsec[10.4.3　因果与时间动态]

在 MMR 中推广关于机制运作洞见的第三个问题，是跨案例层识别的 $X/Y$ 关系通常（几乎）不告诉我们底层因果和/或时间动态。查看案例内研究与 MMR 文献会发现，同一 $X/Y$ 关系下可能潜伏着各种不同动态（Beach & Rohlfing, 2018, 18–25; Beach et al., 2019, 125–28; Blatter & Haverland, 2012, 94; Falleti & Mahoney, 2015, 217; Goertz, 2017, 123–69; Grzymala-Busse, 2011, 1275; Mikkelsen, 2017, 429–34; Weller & Barnes, 2016, 434–35）。如果未被注意，它们可能对机制主张的可推广性产生巨大影响，因为研究者会假定相同模式在所有案例中连接 $X$ 与 $Y$，而现实中它们跨案例不同。

一个可能隐藏在相同 $X/Y$ 关系背后的机制异质性例子是条件与机制的时间序列。例如，基于 QCA 或标准回归技术的跨案例分析可能显示三个因素 A、B、C 与 $Y$ 相关。为例示，我们使用大规模难民流、跨国运作叛乱团体以及毒品贩运、恐怖主义与经济衰退增加等其他负面效应的例子，它们引发稳健的联合国干预。我们可以设想一个案例，三个因素按时间序列展开：跨国叛乱团体兴起（B）首先导致难民流增加（A），进而导致经济衰退与其他负面后果（C），最终引起稳健的联合国人道主义干预。现在我们能假定同一序列存在于所有案例吗？这大概是一个相当英雄主义的假设，因为许多其他序列仍可合理理论化。例如，三个因素可能同时出现，或者条件的排序可能不同。

互动模式可能是机制异质性表现自身的另一种方式。例如，机制在不同案例中可能独立运作还是联合运作。再次回到该例子，难民流增加、跨国叛乱团体兴起以及毒品贩运、恐怖主义与经济衰退等负面效应，可能各自通过不同行动者与场域触发单独因果机制，最终导致联合国干预。换言之，A 通过因果机制 CM1 导致 $Y$，B 通过 CM2 导致 $Y$，C 通过 CM3 导致 $Y$。然而在其他案例中，我们可能发现不同情形。一个合理替代是三个因素不显示独立效应，而是联合运作，使每个因果机制相互增加或强化，直到联合国决定进行稳健人道主义干预。#footnote[中介分析、结构方程模型或巧合分析等技术通过绘出（因果）链与排序因素提供部分补救。然而，其他方面，如事件速度是否影响多个机制之间复杂动态的展开，仍然悬而未决。此外，机制异质性的其他来源仍起作用。]

#sec[10.5　更认真地对待 MMR 中的机制异质性]

在上一节描述的所有情形中，从一个已研究案例推广到尚未研究的其他案例，有风险对哪些因果机制在不同案例中运作作出有缺陷推断。严格说来，我们只有通过调查给定案例才能知道其中哪些机制运作。这意味着研究者在确立机制主张外部有效性时面临固有权衡：以巨大分析成本考察给定总体内所有案例，或基于希望作出机制性推广而没有经验证据支持（Khosrowi, 2019）。这一权衡与公共政策特别相关，因为不同背景（空间与时间上）的过程复杂性使机制异质性很可能普遍存在。

为应对这一固有权衡，我们提出一种密切关注机制异质性的推广策略，使用顺序的“跨案例分析在先/案例内分析在后”设计。建立在 Weller 与 Barnes（2014, 2016）的工作之上，我们建议进行多个后续案例研究，评估总体中战略选择案例里存在哪些因果机制，从而逐步确立我们机制主张外部有效性的边界。在发现机制异质性的情境中，我们应绘制在总体不同子集中运作的不同因果机制，以澄清为什么不同机制在不同案例子集中运作（更详细讨论见 Beach et al., 2019, 133–54）（框 10.4）。

#note-box("框 10.4　在机制异质性假设下检验机制可推广性的策略")[
  所建议的向外滚雪球程序背后的理由，是利用案例内分析发现修正关于特定机制运作边界之知识，并逐步更新对可作与不可作机制主张之外部有效性的信心。所建议策略由六个步骤组成，从跨案例分析产生稳健 $X/Y$ 关系之后开始：

  （i）理论拆解所有可能连接 $X$ 与 $Y$ 的潜在可信机制。

  （ii）绘制潜在案例总体。

  （iii）对与总体阳性案例最相似的案例进行初次过程追踪。

  （iv）对与初始案例尽可能相似的阳性案例进行第二次过程追踪。

  （v）逐步探查更不相似的阳性案例，密切关注机制异质性的潜在来源。

  （vi）以聚焦机制的对偏差案例比较作结，通过追踪此前识别机制的崩溃来探索潜在必要因素。
]

当然，在后续步骤中，仍应广泛撒网，对此早期阶段未假设的因果机制保持开放以获取进一步证据；然而第一步应包括对最可信的不同机制情景及其可能发生的相应设定进行理论绘图。

基于这一绘图，我们可以选择一个案例追踪 $X$ 与 $Y$ 之间的底层机制。在初始阶段，所有属于 $X(s)$、$Y$ 与给定背景的阳性案例都是过程追踪的潜在候选，因为机制只能在 $X$ 与 $Y$ 在场的案例中被观察。理想情况下，这一过程追踪识别在给定背景 C 中连接 $X$ 与 $Y$ 的一个或若干机制。

然而，也可能在所选案例中没有识别出机制。这里，我们建议继续另一个类似案例研究，检查是否也没有连接 $X$ 与 $Y$ 的机制。如果也是如此，证据指向单纯相关。此外，过程追踪也可能揭示一个或更多影响机制运作但迄今未考虑的背景因素。这些新背景特征随后应被加入，以修正案例绘图并定义更同质的子集。

基于对一个案例的初次过程追踪，如果资源允许，我们应进行第二个案例研究，该案例在尽可能多相关因果与背景因素上与初始研究案例尽可能相似。在第二个案例中发现相似机制运作，增加我们对过程跨案例类似运作的信心。这样，我们减少遗漏可能影响机制如何运作之重要因素的风险。相反，如果在类似案例中发现不同（或没有）机制运作，我们需要寻找两个案例之间不同的省略条件，这些条件解释底层机制的差异。

机制异质性的探索随后通过战略性地选择越来越不同的案例继续，以识别机制运作的边界。当我们发现不同机制运作时，我们想评估案例之间哪些条件不同，以理解在什么条件下不同机制运作。

这一经验检验机制异质性的练习应着眼于那些对研究设计似乎特别有问题的来源。例如，如果主要解释因素之一通过复杂概念操作化，应检查不同因果属性是否影响机制的展开。类似地，如果有某种理论或经验论据使研究者预期，应密切关注隐藏在简单 $X/Y$ 关系背后的潜在互动、排序及机制间其他动态。换言之，我们鼓励研究者不要假定同一因果机制存在于所有显示 $X$ 与 $Y$ 的案例中，而应超越跨案例分析结果，利用额外理论与经验洞见，探查其 MMR 设计中存在的是机制同质性还是异质性。

#sec[10.6　结语]

假定机制层面因果同质性使 MMR 设计容易得多。但尽管听起来诱人，对于任何试图整合案例内研究洞见与跨案例分析结果的 MMR 设计，我们根本不能先验知道这一假设是否正确。更直白地说，“……仅仅假定总体在较低层次相似，将等于基于希望的推断”（Khosrowi, 2019, 48）。#footnote[放眼社会科学之外，机制层面因果异质性在生命科学中也起关键作用，正如 Steel（2008）与 Wilde 和 Parkkinen（2019）的讨论所强调。] 在此背景下，我们呼吁研究者做得比假定机制同质性更好。相反，我们应经验检验我们能推广机制主张的限度，透明地绘制机制异质性的存在，并为推广确立恰当边界。

关于如何实现这一目标的辩论才刚刚开始。我们希望本章呈现的指南与洞见有助于改进研究实践，并鼓励更多关于在部署不同方法组合时如何处理机制异质性的明确指南。

#subsec[延伸阅读]

#num-list((
  [Beach, Derek, and Rasmus Brun Pedersen. 2019. _Process-Tracing Methods: Foundations and Guidelines_. Second Edition. Ann Arbor: University of Michigan Press.],
  [Beach, Derek, and Ingo Rohlfing. 2018. Integrating Cross-Case Analyses and Process Tracing in Set-Theoretic Research: Strategies and Parameters of Debate. _Sociological Methods & Research_ 47(1): 3–36.],
  [Lieberman, Evan S. 2005. Nested Analysis as a Mixed-Method Strategy for Comparative Research. _American Political Science Review_ 99 (03): 435–52.],
  [Seawright, Jason. 2016. _Multi-Method Social Science: Combining Qualitative and Quantitative Tools_. Strategies for Social Inquiry. Cambridge: Cambridge University Press.],
  [Schneider, Carsten Q., and Ingo Rohlfing. 2016. Case Studies Nested in Fuzzy-Set QCA on Sufficiency: Formalizing Case Selection and Causal Inference. _Sociological Methods & Research_ 45 (3): 526–68.],
  [Weller, Nicholas, and Jeb Barnes. 2016. Pathway Analysis and the Search for Causal Mechanisms. _Sociological Methods & Research_ 45 (3): 424–57.],
))

#point-box("复习问题")[
  #bullet-list((
    [多方法研究的主要目的是什么？你能例示其主要优势吗？],
    [多方法研究带来哪些陷阱与权衡？],
    [基于方差与基于案例的多方法研究路径有何不同？],
    [用你自己的话定义机制异质性与同质性。你能从自己的研究领域给出机制异质性的一两个例子吗？],
    [讨论你认为机制异质性问题在政治学中有多严重？例如，它常见还是罕见？它是否取决于对机制的理解，还是机制异质性问题与现有变体无关？],
    [你能例示机制异质性如何使多方法研究中的推广任务复杂化吗？],
    [复杂概念、省略条件与因果/时间动态可以被视为连接跨案例与案例内分析时机制异质性的主要来源。你能从自己的研究领域想出说明所述问题的例子吗？],
    [列出在多方法研究中绘制并检验推广边界之策略的优点与缺点。讨论额外努力是否证成所提出的收益。从你的视角看，基于希望推广机制是更好的策略吗？],
  ))
]

#refs-heading()

#ref-entry[Adcock, R., & Collier, D. (2001). Measurement validity: A shared standard for qualitative and quantitative research. _American Political Science Review, 95_(3), 529–546. https://doi.org/10.1017/S0003055401003100]

#ref-entry[Ahmed, A., & Sil, R. (2009). Is multi-method research really ‘better’? _Qualitative & Multi-Method Research, 7_(2), 2–6.]

#ref-entry[Ahram, A. I. (2013). Concepts and measurement in multimethod research. _Political Research Quarterly, 66_(2), 280–291.]

#ref-entry[Álamos-Concha, P., Pattyn, V., Rihoux, B., Schalembier, B., Beach, D., & Cambré, B. (2021, August). Conservative solutions for progress: On solution types when combining QCA with in-depth process-tracing. _Quality & Quantity_. https://doi.org/10.1007/s11135-021-01191-x]

#ref-entry[Barrenechea, R., & Castillo, I. (2019). The many roads to Rome: Family resemblance concepts in the social sciences. _Quality & Quantity, 53_(1), 107–130. https://doi.org/10.1007/s11135-018-0732-7]

#ref-entry[Baumgartner, M., & Falk, C. (2019, October). Boolean difference-making: A modern regularity theory of causation. _The British Journal for the Philosophy of Science_. https://doi.org/10.1093/bjps/axz047]

#ref-entry[Beach, D. (2020). Multi-method research in the social sciences: A review of recent frameworks and a way forward. _Government and Opposition, 55_(1), 163–182. https://doi.org/10.1017/gov.2018.53]

#ref-entry[Beach, D., & Kaas, J. G. (2020). The great divides: Incommensurability, the impossibility of mixed-methodology, and what to do about it. _International Studies Review, 22_(2), 214–235. https://doi.org/10.1093/isr/viaa016]

#ref-entry[Beach, D., & Pedersen, R. B. (2016). _Causal case study methods: Foundations and guidelines for comparing, matching, and tracing_. University of Michigan Press. http://www.press.umich.edu/6576809]

#ref-entry[Beach, D., & Pedersen, R. B. (2019). _Process-tracing methods: Foundations and guidelines_ (2nd ed.). University of Michigan Press.]

#ref-entry[Beach, D., & Rohlfing, I. (2018). Integrating cross-case analyses and process tracing in set-theoretic research: Strategies and parameters of debate. _Sociological Methods & Research, 47_(1), 3–36. https://doi.org/10.1177/0049124115613780]

#ref-entry[Beach, D., Pedersen, R. B., & Siewert, M. B. (2019). Case selection and nesting of process-tracing case studies. In _Process-tracing methods: Foundations and guidelines_ (2nd ed.). University of Michigan Press.]

#ref-entry[Bennett, A., & Checkel, J. T. (Eds.). (2015). _Process tracing. From metaphor to analytic tool_. Cambridge University Press.]

#ref-entry[Binder, M. (2015). Paths to intervention: What explains the UN’s selective response to humanitarian crises? _Journal of Peace Research, 52_(6), 712–726. https://doi.org/10.1177/0022343315585847]

#ref-entry[Blatter, J., & Haverland, M. (2012). _Designing case studies: Explanatory approaches in small-N research_. Palgrave Macmillan.]

#ref-entry[Brady, H. E., & Collier, D. (Eds.). (2010). _Rethinking social inquiry: Diverse tools, shared standards_ (2nd ed.). Rowman & Littlefield Publishers.]

#ref-entry[Bryman, A. (2006). _Mixed methods. Sage benchmarks in social research methods_. Sage.]

#ref-entry[Bunge, M. (1997). Mechanism and explanation. _Philosophy of the Social Sciences, 27_(4), 410–465.]

#ref-entry[Capano, G., & Howlett, M. (2021). Causal logic and mechanisms in policy design: How and why adopting a mechanistic perspective can improve policy design. _Public Policy and Administration, 36_(2), 141–162. https://doi.org/10.1177/0952076719827068]

#ref-entry[Capano, G., Howlett, M., & Ramesh, M. (2019). Disentangling the mechanistic chain for better policy design. In G. Capano, H. Michael, M. Ramesh, & A. Virani (Eds.), _Making policies work. First and second-order mechanisms in policy design_ (pp. 2–13). Edward Elgar Publishing. https://doi.org/10.4337/9781788118194.00008]

#ref-entry[Cartwright, N. (2011). Predicting ‘it will work for us’: (Way) beyond statistics. In P. M. K. Illari, F. Russo, & J. Williamson (Eds.), _Causality in the sciences_ (pp. 750–768). Oxford University Press. https://doi.org/10.1093/acprof:oso/9780199574131.003.0035]

#ref-entry[Clarke, B., Gillies, D., Illari, P., Russo, F., & Williamson, J. (2014). Mechanisms and the evidence hierarchy. _Topoi, 33_(2), 339–360. https://doi.org/10.1007/s11245-013-9220-9]

#ref-entry[Collier, D., & Levitsky, S. (1997). Democracy with adjectives: Conceptual innovation in comparative research. _World Politics, 49_(3), 430–451.]

#ref-entry[Collier, D., & Mahon, J. E., Jr. (1993). Conceptual ‘stretching’ revisited: Adapting categories in comparative analysis. _American Political Science Review, 87_(4), 845–855.]

#ref-entry[Creswell, J. W., & Plano Clark, V. L. (2018). _Designing and conducting mixed methods research_ (3rd ed.). SAGE.]

#ref-entry[Falleti, T. G., & Lynch, J. F. (2009). Context and causal mechanisms in political analysis. _Comparative Political Studies, 42_(9), 1143–1166.]

#ref-entry[Falleti, T. G., & Mahoney, J. (2015). The comparative sequential method. In J. Mahoney & K. Thelen (Eds.), _Advances in comparative-historical analysis_ (pp. 211–239). Cambridge University Press.]

#ref-entry[Fielding, N. (2010). Mixed methods research in the real world. _International Journal of Social Research Methodology, 13_(2), 127–138. https://doi.org/10.1080/13645570902996186]

#ref-entry[Fontaine, G. (2020). Process tracing for comparative policy analysis: A realist approach. In B. Guy Peters, M. Falk, & G. Fontaine (Eds.), _Handbook of research methods and applications in comparative policy analysis_ (pp. 273–291). Edward Elgar Publishing.]

#ref-entry[George, A. L., & Bennett, A. (2005). _Case studies and theory development in the social sciences_. The MIT Press.]

#ref-entry[Gerring, J. (2010). Causal mechanisms: Yes, but…. _Comparative Political Studies, 43_(11), 1499–1526. https://doi.org/10.1177/0010414010376911]

#ref-entry[Goertz, G. (2017). _Multimethod research, causal mechanisms, and case studies: An integrated approach_. Princeton University Press.]

#ref-entry[Goertz, G. (2020). _Social science concepts and measurement. New and completely revised edition_. Princeton University Press.]

#ref-entry[Goertz, G., & Mahoney, J. (2009). Scope in case-study research. In D. Byrne & C. C. Ragin (Eds.), _The Sage handbook of case-based methods_ (pp. 307–317). SAGE.]

#ref-entry[Grzymala-Busse, A. (2011). Time will tell? Temporality and the analysis of causal mechanisms and processes. _Comparative Political Studies, 44_(9), 1267–1297.]

#ref-entry[Hendren, K., Luo, Q. E., & Pandey, S. K. (2018). The state of mixed methods research in public administration and public policy. _Public Administration Review, 78_(6), 904–916. https://doi.org/10.1111/puar.12981]

#ref-entry[Humphreys, M., & Jacobs, A. M. (2015). Mixing methods: A Bayesian approach. _American Political Science Review, 109_(04), 653–673. https://doi.org/10.1017/S0003055415000453]

#ref-entry[Kay, A., & Baker, P. (2015). What can causal process tracing offer to policy studies? A review of the literature. _Policy Studies Journal, 43_(1), 1–21. https://doi.org/10.1111/psj.12092]

#ref-entry[Khosrowi, D. (2019). Extrapolation of causal effects – Hopes, assumptions, and the extrapolator’s circle. _Journal of Economic Methodology, 26_(1), 45–58. https://doi.org/10.1080/1350178X.2018.1561078]

#ref-entry[King, G., Keohane, R. O., & Verba, S. (1994). _Designing social inquiry: Scientific inference in qualitative research_. Princeton University Press.]

#ref-entry[Kuehn, D., & Rohlfing, I. (2009). Does it, really? Measurement error and omitted variables in multi-method research. _Qualitative & Multi-Method Research, 7_(2), 18–22.]

#ref-entry[Lieberman, E. S. (2005). Nested analysis as a mixed-method strategy for comparative research. _American Political Science Review, 99_(03), 435–452. https://doi.org/10.1017/S0003055405051762]

#ref-entry[Lindquist, E., & Wellstead, A. (2019). Policy process research and the causal mechanism movement: Reinvigorating the field? In G. Capano, H. Michael, M. Ramesh, & A. Virani (Eds.), _Making policies work. First- and second-order mechanisms in policy design_ (pp. 14–38). Edward Elgar Publishing. https://doi.org/10.4337/9781788118194.00009]

#ref-entry[Löblová, O. (2018). When epistemic communities fail: Exploring the mechanism of policy influence. _Policy Studies Journal, 46_(1), 160–189. https://doi.org/10.1111/psj.12213]

#ref-entry[Mikkelsen, K. S. (2017). Fuzzy-set case studies. _Sociological Methods & Research, 46_(3), 422–455. https://doi.org/10.1177/0049124115578032]

#ref-entry[Møller, J., & Skaaning, S.-E. (2010). Beyond the radial delusion: Conceptualizing and measuring democracy and non-democracy. _International Political Science Review, 31_(3), 261–283. https://doi.org/10.1177/0192512110369522]

#ref-entry[Pearl, J. (2017). Detecting latent heterogeneity. _Sociological Methods & Research, 46_(3), 370–389. https://doi.org/10.1177/0049124115600597]

#ref-entry[Pawson, R., & Tilley, N. (1997). _Realistic evaluation_. London: SAGE Publications.]

#ref-entry[Radaelli, C. M., & Wagemann, C. (2018). What did I leave out? Omitted variables in regression and qualitative comparative analysis. _European Political Science_ online first (January). https://doi.org/10.1057/s41304-017-0142-7]

#ref-entry[Ragin, C. C. (2008). _Redesigning social inquiry: Fuzzy sets and beyond_. University of Chicago Press.]

#ref-entry[Rohlfing, I. (2008). What you see and what you get: Pitfalls and principles of nested analysis in comparative research. _Comparative Political Studies, 41_(11), 1492–1514. https://doi.org/10.1177/0010414007308019]

#ref-entry[Rohlfing, I. (2012). _Case studies and causal inference: An integrative framework_. Palgrave Macmillan.]

#ref-entry[Rohlfing, I., & Schneider, C. Q. (2018). A unifying framework for causal analysis in set-theoretic multimethod research. _Sociological Methods & Research, 47_(1), 37–63. https://doi.org/10.1177/0049124115626170]

#ref-entry[Runhardt, R. W. (2015). Evidence for causal mechanisms in social science: Recommendations from Woodward’s manipulability theory of causation. _Philosophy of Science, 82_(5), 1296–1307.]

#ref-entry[Runhardt, R. W. (2021). Evidential pluralism and epistemic reliability in political science: Deciphering contradictions between process tracing methodologies. _Philosophy of the Social Sciences, 51_(4), 425–442.]

#ref-entry[Russo, F., & Williamson, J. (2011). Generic versus single-case causality: The case of autopsy, 25.]

#ref-entry[Sartori, G. (1970). Concept misformation in comparative politics. _American Political Science Review, 64_(4), 1033–1053. https://doi.org/10.2307/1958356]

#ref-entry[Sayer, A. (2000). _Realism and social science_. Sage. https://doi.org/10.4135/9781446218730]

#ref-entry[Schneider, C. Q., & Rohlfing, I. (2016). Case studies nested in fuzzy-set QCA on sufficiency: Formalizing case selection and causal inference. _Sociological Methods & Research, 45_(3), 526–568. https://doi.org/10.1177/0049124114532446]

#ref-entry[Schneider, C. Q., & Rohlfing, I. (2019). Set-theoretic multimethod research: The role of test corridors and conjunctions for case selection. _Swiss Political Science Review, 25_(3), 253–275. https://doi.org/10.1111/spsr.12382]

#ref-entry[Schoonenboom, J., & Burke Johnson, R. (2017). How to construct a mixed methods research design. _KZfSS Kölner Zeitschrift Für Soziologie Und Sozialpsychologie, 69_(S2), 107–131. https://doi.org/10.1007/s11577-017-0454-1]

#ref-entry[Schwartz-Shea, P., & Yanow, D. (2012). _Interpretive research design. Concepts and processes_. Routledge.]

#ref-entry[Seawright, J. (2016). _Multi-method social science: Combining qualitative and quantitative tools. Strategies for social inquiry_. Cambridge University Press.]

#ref-entry[Skaaning, S.-E., Gerring, J., & Bartusevičius, H. (2015). A lexical index of electoral democracy. _Comparative Political Studies, 48_(12), 1491–1525. https://doi.org/10.1177/0010414015581050]

#ref-entry[Steel, D. (2008). _Across the boundaries: Extrapolation in biology and social science (Environmental ethics and science policy series)_. Oxford University Press.]

#ref-entry[Tashakkori, A., & Teddlie, C. (2021). _SAGE handbook of mixed methods in social & behavioral research_. SAGE.]

#ref-entry[van der Heijden, J., Kuhlmann, J., Lindquist, E., & Wellstead, A. (2019, April). Have policy process scholars embraced causal mechanisms? A review of five popular frameworks. _Public Policy and Administration, 095207671881489_. https://doi.org/10.1177/0952076718814894]

#ref-entry[Weller, N., & Barnes, J. (2014). _Finding pathways: Mixed-method research for studying causal mechanisms_. Cambridge University Press.]

#ref-entry[Weller, N., & Barnes, J. (2016). Pathway analysis and the search for causal mechanisms. _Sociological Methods & Research, 45_(3), 424–457. https://doi.org/10.1177/0049124114544420]

#ref-entry[Wilde, M., & Parkkinen, V.-P. (2019). Extrapolation and the Russo–Williamson thesis. _Synthese, 196_(8), 3251–3262. https://doi.org/10.1007/s11229-017-1573-y]

#ref-entry[Wolf, F. (2010). Enlightened eclecticism or hazardous hotchpotch? Mixed methods and triangulation strategies in comparative public policy research. _Journal of Mixed Methods Research, 4_(2), 144–167. https://doi.org/10.1177/1558689810364987]

#ref-entry[Xie, Y., Brand, J. E., & Jann, B. (2012). Estimating heterogeneous treatment effects with observational data. _Sociological Methodology, 42_(1), 314–347. https://doi.org/10.1177/0081175012452652]
