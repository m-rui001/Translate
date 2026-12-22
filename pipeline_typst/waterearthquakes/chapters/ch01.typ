#import "../style.typ": *

#chapter(1)[引言]

#block(
  width: 100%, above: 0.1em, below: 0.9em, inset: (left: 14pt, right: 10pt, y: 6pt),
  stroke: (left: 1.2pt + accent2),
  {
    set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.55em)
    set text(size: 9.4pt, fill: luma(45))
    [“看来与海洋完全断绝了联系的那些内陆水域——泉水、湖泊——在许多遥远的地方同时发生了异乎寻常的骚动。瑞士的大多数湖泊、马克地区滕普林湖畔的湖泊、挪威和瑞典的一些湖泊，都呈现出远比风暴更为汹涌的旋转运动，而与此同时空气却十分平静。讷沙泰尔湖，如果消息可靠的话，竟潜入隐蔽的裂隙，迈宁根的湖也是如此，但很快又恢复了原状。就在这几分钟里，波希米亚特普利茨的矿泉突然停止涌出，随即变成血红色。水流漂移的力量拓宽了它原来的河道，从而获得了更强的人流。这座城市的居民不得不唱起《赞美颂》……在非洲非斯王国，一股地下力量劈开了一座山，从山口倾泻出血红色的溪流。在法国的昂古莱姆，地下发出轰鸣，平原上裂开了一个幽深的坑穴，其中蓄着深不可测的水。在普罗旺斯的格梅诺斯，一眼泉水突然变得浑浊发红。周边地区也报告了泉水类似的改变。这一切都发生在摧毁葡萄牙海岸的那场地震的同一几分钟之内。就在这短短的几分钟里，遥远国度偶尔也感到了大地的震颤。几乎一切都发生在靠近海岸的地方。在爱尔兰的科克，如同在格吕克施塔特以及海滨的其他一些地方一样，也出现了轻微的变化。米兰也许是在同一天距离湖岸最远却仍受到震动的地方。就在今天早上八点，维苏威火山在尼阿波利斯（那不勒斯）怒吼，而当震动传到葡萄牙时它又重归沉寂……”——冯·康德（von Kant, 1756），由波茨坦大学 Christian Mohr 译。
  ]
})


数千年来，人们一直在记录地震之后的水文变化。例子包括河流流量增加、地下水位变化、地下水温度与化学成分变化、新泉形成、原有活动泉消失、沉积物液化，以及泥火山和间歇泉活动改变。例如，开篇所引康德（Kant）的段落就描述了整个欧洲对 1755 年里斯本大地震的响应。地震能够引起水文变化并不出人意料，因为地震产生的应力可以非常大。令人惊讶的，是水文响应的巨大振幅以及这些变化发生的遥远距离。例如，2004 年苏门答腊 M9.2 级地震之后，距震中 3200 km 的中国南方发生了地下水喷涌；图 1.1 所示的喷泉水柱在震后第一天首次被发现时，高达地表以上 50–60 m。由于地震与水通过应力和岩石物理性质的变化相互作用，理解水文响应的成因可以为了解原本无法研究的时空尺度上的水文地质与构造过程提供独特洞见。

#fig("1.1", [中国广东梅州的一口井对 2004 年 12 月 26 日苏门答腊 M9.2 级地震的响应，该地震发生在 3200 km 之外；照片摄于苏门答腊地震后 2 天。地震后第一天首次被看到时，喷泉高达 50–60 m。照片由梅州市地震局侯邦华拍摄。], [#figph("1.1")])

地震会引起地壳应力的静态变化与动态变化。两类应力变化都随震源距离增大而衰减，但衰减速率不同。图 1.2 引自 Kilb 等（2002），展示了静态应力变化与动态应力变化如何随震中距离增大而变化。库仑应力变化的动态分量 $Delta "CFS"(t)$（定义见图 1.2 图注）是分解到某一可能破坏面上的库仑破坏应力随时间的改变。静态应力变化 $Delta "CFS"$ 随距离衰减得比瞬态动态变化快得多。因此，在较近的距离上，比值 $("峰值" Delta "CFS"(t)) \/ Delta "CFS"$ 大致与震源—接收点距离成反比，即 $r^(-1)$；在更远的距离上则正比于 $r^(-2)$（Aki and Richards 1980）。在约为 1 个破裂断层长度的距离以内，静态变化与峰值动态变化在量级上相当；而在数倍于破裂断层长度的距离之外，峰值动态变化远大于静态变化。

#fig("1.2", [示意说明峰值动态库仑应力变化（峰值 $Delta "CFS"(t)$）与静态库仑应力变化（$Delta "CFS"$）及其随距破裂断层距离的变化。$Delta "CFS"(t) equiv tau(t) - mu [sigma_n(t) - P(t)]$，其中 $tau$ 是断层面上的剪应力，$sigma_n$ 是垂直于断层的应力，$P$ 是孔隙压力，$mu$ 是摩擦系数。在远场，峰值动态应力 $Delta "CFS"(t)$ 远大于静态变化 $Delta "CFS"$；而在近场，二者在量级上相当。修改自 Kilb 等（2002）。], [#figph("1.2")])

正如后续各章所讨论的，静态应力与动态应力的相对大小反映在地震的水文响应之中，对于理解水文变化的成因至关重要。因此，下文用“近场”表示约在一个破裂断层长度以内的距离，用“远场”表示数倍于断层长度的距离，介于两者之间的距离则用“中场”。

地震诱发的水文变化研究不仅具有学术意义，还对水资源、油气勘探和工程系统具有重要影响。例如，地震后的地下水位变化可能影响供水（Chen and Wang 2009）。迈锡尼文明晚期克里特岛的废弃，被一些人归因于地震造成的地下水资源枯竭（Gorokhovich 2005）。在较近的年代，在供水损失的保险索赔中，有时需要评估地震的原因作用（Roeloffs 1998）。此外，地震引起的地壳渗透率增大（例如 Rojstaczer et al. 1995; Roeloffs 1998; Brodsky et al. 2003; Wang et al. 2004; Elkhoury et al. 2006; Wang and Chia 2008; Zhang et al. 2019a, b）一方面对油气运移与开采具有重要影响，另一方面也影响污染物运移。“取证地震水文学”还被用来评估地震是否可能在 2006 年印度尼西亚东爪哇省诗都阿佐（Sidoarjo）附近泥浆喷发中起到致因作用——那次喷发造成了巨大的财产损失和人员疏散（Tingay et al. 2018）。地震后的地下水位变化还可能使某些地下废物处置库面临风险（Carrigan et al. 1991; O’Brien 1992; Wang et al. 2018）。地震引起的流体压力变化可诱发地面液化，对工程结构造成巨大破坏（例如 Seed and Lee 1966; National Research Council 2016），影响油气生产（Beresnev and Johnson 1994），并触发地震活动（Hill and Prejean 2007; Guglielmi et al. 2015; Craig et al. 2017）。最后，观测到的岩石孔隙压力和（或）地下水化学成分变化，有时被视为地壳对构造变形响应的标志（例如 Davis et al. 2006），甚至被视为地震前兆（例如 Silver and Wakita 1996）。

过去二十年间，记录地震期间及震后水文变化的定量数据在数量上——尤其是质量上——迅速增加，这主要归功于全球现代水文、地震与大地测量监测系统的实施。然而，这一课题的研究成果分散发表在多种期刊和多个领域（地球科学、水文学、岩土工程、石油地质学）之中。我们认为，有必要把迄今取得的进展——包括观测及其分析与解释——总结在一本书里。这样一本书一方面可以作为该领域活跃研究人员的便捷参考，另一方面也可以作为对该主题感兴趣的学生们的起点，从而有助于推动水与地震相互作用的研究。

本书并未涵盖水与地震之间所有可能的相互作用。例如，海啸就不在讨论之列。我们也不讨论水的化学性质如何影响断层与岩石破坏，只讨论水对岩石性质的物理效应。此外，大多数地下水对地震响应的研究往往集中于能够直接探测和测量的地下水系统响应，例如井中水位的同震与震后变化、河流流量、水温与化学成分变化。另一些研究则考虑了深部流体系统的响应，例如发生在数十千米深处变质过程中释放的流体（例如 Ingebritsen and Manning 2010），其地震响应无法直接测量。为使本书保持合理的范围，我们聚焦于可用现有仪器直接测量的过程，因而相对较浅；尽管深部变质与岩浆过程对于理解地球地下水分循环以及地壳中构造与流体之间的反馈同样相关且重要。

本着《地球系统科学讲义》丛书的精神，我们以讲义风格撰写各章；我们还在 2019 年秋季加州大学伯克利分校的一门研究生课程中使用了其中部分章节。地下水流动与运移以及水文—力学耦合的基本原理总结于第 2、3 章。这两章为初学水文地质学的读者提供背景，后续讨论观测时会引用其中的概念与结果。第 4 章讨论诱发地震活动，即受水影响的地震。第 5 章讨论地下水对潮汐与气压的响应，以及如何利用这些响应监测地震引起的变化。后面各章分别讨论地震引起的不同类型水文变化，包括地下水位变化（第 6 章）、河流流量变化（第 7 章）、地下水温度变化（第 8 章）、地下水成分变化（第 9 章）、间歇泉活动变化（第 10 章）、地震诱发液化（第 11 章），以及泥火山与岩浆火山的喷发（第 12 章）。第 13 章还总结了当前探测与解释震前水文前兆的研究现状。全书交替使用动态应变与地震能量密度这两个概念。后者在第 3 章中定义为：根据地震震级与距震源距离估算的、单位体积内可用于做功的最大地震能量。它提供了一个便捷的度量，用以关联和比较不同的水文响应，并使我们能够在最后一章（第 14 章）中综合比较各种水文响应，为所有这些响应提供一幅连贯的图景。

#heading(level: 2, numbering: none)[参考文献]

#block(above: 0.6em, below: 0.6em, {
  set par(first-line-indent: 0pt, leading: 0.74em, spacing: 0.5em, justify: true)
  set text(size: 9.1pt)
  let refs = (
    [Aki K, Richards PG (1980) Quantitative seismology. New York, W.H, Freeman and Company],
    [Beresnev IA, Johnson PA (1994) Elastic wave stimulation of oil production: a review of methods and results. Geophysics 59:1000–1017],
    [Brodsky EE, Roeloffs E, Woodcock D et al (2003) A mechanism for sustained groundwater pressure changes induced by distant earthquakes. J Geophys Res 108:2390. https://doi.org/10.1029/2002JB002321],
    [Carrigan CR, King GCP, Barr GE et al (1991) Potential for water-table excursions induced by seismic events at Yucca Mountain, Nevada. Geology 19:1157–1160],
    [Chen JS, Wang CY (2009) Rising springs along the Silk Road. Geology 37:243–246],
    [Craig TJ, Chanard K, Calais E (2017) Hydrologically-driven crustal stresses and seismicity in the New Madrid Seismic Zone. Nat Commun 8:1–11],
    [Davis EE, Becker K, Wang K et al (2006) A discrete episode of seismic and aseismic deformation of the Nankai trough subduction zone accretionary prism and incoming Philippine Sea plate. Earth Planet Sci Lett 242:73–84],
    [Elkhoury JE, Brodsky EE, Agnew DC (2006) Seismic waves increase permeability. Nature 411:1135–1138],
    [Gorokhovich Y (2005) Abandonment of Minoan palaces on Crete in relation to the earthquake induced changes in groundwater supply. J Archaeol Sci 32(2):217–222],
    [Guglielmi Y, Cappa F, Avouac JP et al (2015) Seismicity triggered by fluid injection–induced aseismic slip. Science 348(6240):1224–1226],
    [Hill DP, Prejean SG (2007) Dynamic triggering. In: Schubert G (ed) Treatise on geophysics, vol 4, p 257–292],
    [Ingebritsen SE, Manning CE (2010) Permeability of the continental crust: dynamic variations inferred from seismicity and metamorphism. Geofluids 10:193–205],
    [Kilb D, Gomberg J, Bodin P (2002) Aftershock triggering by complete Coulomb stress changes. J Geophys Res 107(B4):2060. https://doi.org/10.1029/2001JB000202],
    [National Research Council (2016) State of the art and practice in the assessment of earthquake-induced soil liquefaction and its consequences. The National Academies Press, Washington DC. https://doi.org/10.17226/23474],
    [O’Brien GM (1992) Earthquake-induced Water-level Fluctuations at Yucca Mountain, vol 92, Nevada. US Department of the Interior, US Geological Survey],
    [Roeloffs EA (1998) Persistent water level changes in a well near Parkfield, California, due to local and distant earthquakes. J Geophys Res 103:869–889],
    [Rojstaczer S, Wolf S, Michel R (1995) Permeability enhancement in the shallow crust as a cause of earthquake-induced hydrological changes. Nature 373:237–239],
    [Seed HB, Lee KL (1966) Liquefaction of saturated sands during cyclic loading. J Soil Mech Found Div 92:105–134],
    [Silver PG, Wakita H (1996) A search for earthquake precursors. Science 273:77–78],
    [Tingay M, Manga M, Rudolph ML et al (2018) An alternative review of facts, coincidences and past and future studies of the Lusi eruption. Mar Pet Geol 95:345–361],
    [von Kant E (1756) Geschichte und Naturbeschreibung der merkwürdigsten Vorfälle des Erdbebens welches an dem Ende des 1755sten Jahres einen grossen Theil der Erde erschüttert hat, Konigberg, Hartung],
    [Wang CY, Chia Y (2008) Mechanism of water level changes during earthquakes: near field versus intermediate field. Geophys Res Lett 35:L12402. https://doi.org/10.1029/2008GL034227],
    [Wang CY, Doan ML, Xue L et al (2018) Tidal response of groundwater in a leaky aquifer—application to Oklahoma. Water Resour Res 54:8019–8033. https://doi.org/10.1029/2018WR022793],
    [Wang CY, Wang CH, Manga M (2004) Coseismic release of water from mountains: evidence from the 1999 (Mw=7.5) Chi-Chi earthquake. Geology 32:769–772],
    [Zhang H, Shi Z, Wang G et al (2019) Large earthquake reshapes the groundwater flow system: Insight from the water-level response to Earth tides and atmospheric pressure in a deep well. Water Resour Res 55:4207–4219. https://doi.org/10.1029/2018WR024608],
    [Zhang Y, Wang CY, Fu LY et al (2019) Unexpected far-field hydrological response to a great earthquake. Earth Planet Sci Lett 519:202–212. https://doi.org/10.1016/j.epsl.2019.05.007],
  )
  grid(
    columns: (2.1em, 1fr), column-gutter: 0.45em, row-gutter: 0.5em,
    ..refs.enumerate().map(pair => {
      let (i, r) = pair
      (align(left + top, [#("[" + str(i + 1) + "]")]), align(left + top, r))
    }).flatten(),
  )
})
