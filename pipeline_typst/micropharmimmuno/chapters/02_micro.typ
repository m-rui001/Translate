// ch02 -- 第 2 章　微生物学基础
#import "../template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#chopen([第 2 章　微生物学基础], [Basic Microbiology])

== 2.1　原核细胞概述

所有植物细胞和动物细胞都是真核细胞。一些微生物由原核细胞组成，而另一些由真核细胞组成。原核微生物归类于古菌域和细菌域，而真核生物归类于真核域。

细胞内的结构类似于人体内的器官，具有适合特定功能的独特结构。原核细胞中的一些结构类似于某些真核细胞中的结构；另一些则是原核生物特有的。尽管存在一些例外，真核细胞往往比原核细胞大。真核细胞相对较大的体积决定了需要使用复杂的膜结合细胞器将各种化学过程分隔在细胞的不同区域。相比之下，原核细胞通常缺乏膜结合细胞器；然而，它们常含有将细胞质分隔的包涵体。图 2.1 展示了通常与原核细胞相关的结构。这些结构将在下一节更详细描述。

#figimg("2.1", [典型原核细胞含有细胞膜、集中于拟核的染色体 DNA、核糖体和细胞壁。一些原核细胞还可能具有鞭毛、伞毛、菌毛和荚膜], "figures/2.1.jpg", width: 13.3cm)

=== 常见细胞形态与排列

特定原核生物的单个细胞通常形状相似，即细胞形态相似。尽管已鉴定出数千种原核生物，但在显微镜下常见的细胞形态只有少数几种。表 2.1 列出并图示了原核细胞中常见的细胞形态。除细胞形状外，同一物种的原核细胞可根据细胞分裂平面以某些特征性排列聚集在一起。表 2.2 显示了一些常见排列。

#tabwrap(table(
  columns: (0.26fr, 0.16fr, 0.29fr, 0.29fr,),
  stroke: tstroke,
  inset: (x: 4.2pt, y: 3.4pt),
  align: (left + top),
  table.header(
  table.cell(colspan: 4, stroke: none, inset: (bottom: 3pt))[#align(center)[#tabcap("2.1", [常见原核细胞形状])]],
  table.cell(fill: c-soft, [#tcell([#strong[名称]], size: 8.0pt, head: true)]), table.cell(fill: c-soft, [#tcell([#strong[描述]], size: 8.0pt, head: true)]), table.cell(fill: c-soft, [#tcell([#strong[示意图]], size: 8.0pt, head: true)]), table.cell(fill: c-soft, [#tcell([#strong[图像]], size: 8.0pt, head: true)]),
  ),
  table.cell([#tcell([球菌#linebreak()（复数 cocci）], size: 8.0pt, head: false)]), table.cell([#tcell([圆形], size: 8.0pt, head: false)]), table.cell([#tcell([#box(image("../figures/table-2.1-part-1.jpeg", height: 0.86cm))], size: 8.0pt, head: false)]), table.cell([#tcell([#box(image("../figures/table-2.1-part-7.jpeg", height: 0.86cm))], size: 8.0pt, head: false)]),
  table.cell([#tcell([杆菌#linebreak()（复数 bacilli）], size: 8.0pt, head: false)]), table.cell([#tcell([杆状], size: 8.0pt, head: false)]), table.cell([#tcell([#box(image("../figures/table-2.1-part-2.jpeg", height: 1.08cm))], size: 8.0pt, head: false)]), table.cell([#tcell([#box(image("../figures/table-2.1-part-8.jpeg", height: 1.01cm))], size: 8.0pt, head: false)]),
  table.cell([#tcell([弧菌#linebreak()（复数 vibrios）], size: 8.0pt, head: false)]), table.cell([#tcell([弯曲杆状], size: 8.0pt, head: false)]), table.cell([#tcell([#box(image("../figures/table-2.1-part-3.jpeg", height: 1.08cm))], size: 8.0pt, head: false)]), table.cell([#tcell([#box(image("../figures/table-2.1-part-9.jpeg", height: 0.97cm))], size: 8.0pt, head: false)]),
  table.cell([#tcell([球杆菌#linebreak()（复数 coccobacilli）], size: 8.0pt, head: false)]), table.cell([#tcell([短杆状], size: 8.0pt, head: false)]), table.cell([#tcell([#box(image("../figures/table-2.1-part-4.jpeg", height: 1.16cm))], size: 8.0pt, head: false)]), table.cell([#tcell([#box(image("../figures/table-2.1-part-10.jpeg", height: 1.02cm))], size: 8.0pt, head: false)]),
  table.cell([#tcell([螺菌#linebreak()（复数 spirilla）], size: 8.0pt, head: false)]), table.cell([#tcell([螺旋状], size: 8.0pt, head: false)]), table.cell([#tcell([#box(image("../figures/table-2.1-part-5.jpeg", height: 1.25cm))], size: 8.0pt, head: false)]), table.cell([#tcell([#box(image("../figures/table-2.1-part-11.jpeg", height: 1.13cm))], size: 8.0pt, head: false)]),
  table.cell([#tcell([螺旋体#linebreak()（复数 spirochetes）], size: 8.0pt, head: false)]), table.cell([#tcell([长而疏松的螺旋], size: 8.0pt, head: false)]), table.cell([#tcell([#box(image("../figures/table-2.1-part-6.jpeg", height: 1.36cm))], size: 8.0pt, head: false)]), table.cell([#tcell([#box(image("../figures/table-2.1-part-12.jpeg", height: 0.86cm))], size: 8.0pt, head: false)]),
))

#tabwrap(table(
  columns: (0.39fr, 0.22fr, 0.39fr,),
  stroke: tstroke,
  inset: (x: 4.2pt, y: 3.4pt),
  align: (left + top),
  table.header(
  table.cell(colspan: 3, stroke: none, inset: (bottom: 3pt))[#align(center)[#tabcap("2.2", [常见原核细胞排列])]],
  table.cell(fill: c-soft, [#tcell([#strong[名称]], size: 8.4pt, head: true)]), table.cell(fill: c-soft, [#tcell([#strong[描述]], size: 8.4pt, head: true)]), table.cell(fill: c-soft, [#tcell([#strong[示意图]], size: 8.4pt, head: true)]),
  ),
  table.cell([#tcell([球菌#linebreak()（复数 cocci）], size: 8.4pt, head: false)]), table.cell([#tcell([单个球菌], size: 8.4pt, head: false)]), table.cell([#tcell([#box(image("../figures/table-2.2-part-1.jpeg", height: 0.76cm))], size: 8.4pt, head: false)]),
  table.cell([#tcell([双球菌#linebreak()（复数 diplococci）], size: 8.4pt, head: false)]), table.cell([#tcell([成对的球菌], size: 8.4pt, head: false)]), table.cell([#tcell([#box(image("../figures/table-2.2-part-2.jpeg", height: 0.76cm))], size: 8.4pt, head: false)]),
  table.cell([#tcell([四联球菌#linebreak()（复数 tetrads）], size: 8.4pt, head: false)]), table.cell([#tcell([四个细胞排列成方形], size: 8.4pt, head: false)]), table.cell([#tcell([#box(image("../figures/table-2.2-part-3.jpeg", height: 0.76cm))], size: 8.4pt, head: false)]),
  table.cell([#tcell([链球菌#linebreak()（复数 streptococci）], size: 8.4pt, head: false)]), table.cell([#tcell([球菌链], size: 8.4pt, head: false)]), table.cell([#tcell([#box(image("../figures/table-2.2-part-4.jpeg", height: 0.76cm))], size: 8.4pt, head: false)]),
  table.cell([#tcell([葡萄球菌#linebreak()（复数 staphylococci）], size: 8.4pt, head: false)]), table.cell([#tcell([球菌簇], size: 8.4pt, head: false)]), table.cell([#tcell([#box(image("../figures/table-2.2-part-5.jpeg", height: 0.76cm))], size: 8.4pt, head: false)]),
  table.cell([#tcell([杆菌#linebreak()（复数 bacilli）], size: 8.4pt, head: false)]), table.cell([#tcell([单个杆菌], size: 8.4pt, head: false)]), table.cell([#tcell([#box(image("../figures/table-2.2-part-6.jpeg", height: 0.76cm))], size: 8.4pt, head: false)]),
  table.cell([#tcell([链杆菌#linebreak()（复数 streptobacilli）], size: 8.4pt, head: false)]), table.cell([#tcell([杆菌链], size: 8.4pt, head: false)]), table.cell([#tcell([#box(image("../figures/table-2.2-part-7.jpeg", height: 0.76cm))], size: 8.4pt, head: false)]),
))

=== 拟核

原核 DNA 和 DNA 相关蛋白集中在细胞的拟核区域（图 2.2）。一般来说，原核 DNA 与拟核相关蛋白（NAP）相互作用，后者协助染色体的组织和包装。在细菌中，NAP 的功能类似于组蛋白，即真核细胞中发现的 DNA 组织蛋白。在古菌中，拟核由 NAP 或类组蛋白 DNA 组织蛋白组织。

#figimg("2.2", [拟核区域（绿色虚线围成的区域）是原核细胞内发现的浓缩 DNA 区域。由于该区域密度高，不易染色，在透射电子显微镜下观察时颜色较浅], "figures/2.2.jpg", width: 9.7cm)

=== 质粒

原核细胞还可能含有染色体外 DNA，即不属于染色体的 DNA。这种染色体外 DNA 存在于质粒中，质粒是小型环状双链 DNA 分子。质粒更常见于细菌；然而，在古菌和真核生物中也发现了质粒。质粒常携带赋予有利性状（如抗生素耐药性）的基因。因此，它们对生物的生存很重要。

在原核生物中，水平基因转移（HGT），即在同一世代内将遗传物质从一个生物引入另一个生物，是引入遗传多样性的重要方式。HGT 甚至允许远缘物种共享基因，影响其表型。据认为 HGT 在原核生物中更普遍，但在任一时刻只有一小部分原核基因组可能通过此类转移传递。随着对该现象更深入的研究，可能会发现它甚至更常见。许多科学家认为，HGT 和突变是原核生物中遗传变异——自然选择过程的原材料——的重要来源。

已知原核生物中的 HGT 通过三种主要机制发生，如图 2.3 所示并总结于表 2.3：

#glist(([转化：从环境中摄取裸露 DNA], [转导：基因通过病毒在细胞间转移（见第 2.11 节）], [接合：利用称为接合菌毛的中空管在细胞间转移基因],), ordered: true, size: 9.7pt)

#figimg("2.3", [三种原核生物特有的水平基因转移机制。a）转化中，细胞直接从环境摄取 DNA。DNA 可保持为独立质粒或整合入宿主基因组。b）转导中，噬菌体注入由病毒 DNA 和先前感染细菌细胞 DNA 组成的杂合 DNA。c）接合中，接合菌毛将两个细胞拉近到足以形成细胞质桥后，DNA 通过细胞质桥在细胞间转移], "figures/2.3.jpg", width: 16.2cm)

#tabwrap(table(
  columns: (0.32fr, 0.68fr,),
  stroke: tstroke,
  inset: (x: 4.2pt, y: 3.4pt),
  align: (left + top),
  table.header(
  table.cell(colspan: 2, stroke: none, inset: (bottom: 3pt))[#align(center)[#tabcap("2.3", [原核生物遗传多样性机制总结])]],
  table.cell(fill: c-soft, [#tcell([术语], size: 8.4pt, head: true)]), table.cell(fill: c-soft, [#tcell([定义], size: 8.4pt, head: true)]),
  ),
  table.cell([#tcell([接合], size: 8.4pt, head: false)]), table.cell([#tcell([利用接合菌毛通过直接接触转移 DNA], size: 8.4pt, head: false)]),
  table.cell([#tcell([转导], size: 8.4pt, head: false)]), table.cell([#tcell([细菌中通过病毒感染转移基因的水平基因转移机制], size: 8.4pt, head: false)]),
  table.cell([#tcell([转化], size: 8.4pt, head: false)]), table.cell([#tcell([细菌细胞摄取裸露环境 DNA 的水平基因转移机制], size: 8.4pt, head: false)]),
  table.cell([#tcell([转座], size: 8.4pt, head: false)]), table.cell([#tcell([DNA 从一个 DNA 分子中的一个位置独立切除并整合到别处的过程], size: 8.4pt, head: false)]),
))

=== 核糖体

核糖体本身由蛋白质和核糖体 RNA（rRNA）构成。原核核糖体存在于细胞质中。它们被称为 70S 核糖体，因为其大小为 70S（图 2.4），而真核细胞质核糖体大小为 80S。尽管大小相同，细菌和古菌核糖体具有不同的蛋白质和 rRNA 分子，且古菌版本比细菌中的更类似于真核对应物。

#figimg("2.4", [原核核糖体（70S）由两个亚基组成：30S（小亚基）和 50S（大亚基），每个亚基由蛋白质和 rRNA 成分组成], "figures/2.4.jpg", width: 12.1cm)

=== 包涵体

作为生活在不稳定环境中的单细胞生物，一些原核细胞能够在称为包涵体的细胞质结构中储存过量营养。以聚合形式储存营养是有利的，因为它减少了细胞积累溶质时发生的渗透压升高。各种类型的包涵体储存糖原和淀粉，其中含有细胞可用于获取能量的碳。异染颗粒（因染色特性又称异染粒）是储存聚合无机磷酸盐的包涵体，可用于代谢并协助生物膜形成。已知含有异染颗粒的微生物包括古菌 #emph[Methanosarcina]、细菌#emph[白喉棒状杆菌]以及单细胞真核藻类#emph[衣藻]。硫颗粒是另一种包涵体，存在于 #emph[Thiobacillus] 属的硫细菌中；这些颗粒储存元素硫，细菌用于代谢。

有时某些类型的包涵体外包围有镶嵌蛋白质的磷脂单层。聚羟基丁酸酯（PHB）可由 #emph[Bacillus] 和 #emph[Pseudomonas] 属物种产生，是显示这种单层结构的包涵体例子。在工业上，PHB 也被用作生物塑料的可生物降解聚合物来源。图 2.5 展示了几种不同类型的包涵体。

#figimg("2.5", [原核细胞可有各种类型的包涵体。（a）聚羟基丁酸酯脂滴的透射电子显微照片。（b）异染颗粒的光学显微照片。（c）硫颗粒的相衬显微照片。（d）磁小体的透射电子显微照片。（e）气泡的透射电子显微照片], "figures/2.5.jpg", width: 16.2cm)

=== 芽孢

细菌细胞通常以营养细胞形式观察，但某些细菌属能够在环境条件不利时形成芽孢，这种结构基本上以休眠状态保护细菌基因组。芽孢（不要与真菌形成的繁殖孢子混淆）使一些细菌细胞能够在没有食物或水的情况下长期存活，并能耐受化学物质、极端温度甚至辐射。表 2.4 比较了营养细胞和芽孢的特征。

#tabwrap(table(
  columns: (0.43fr, 0.57fr,),
  stroke: tstroke,
  inset: (x: 4.2pt, y: 3.4pt),
  align: (left + top),
  table.header(
  table.cell(colspan: 2, stroke: none, inset: (bottom: 3pt))[#align(center)[#tabcap("2.4", [营养细胞与芽孢的特征])]],
  table.cell(fill: c-soft, [#tcell([营养细胞], size: 8.4pt, head: true)]), table.cell(fill: c-soft, [#tcell([芽孢], size: 8.4pt, head: true)]),
  ),
  table.cell([#tcell([对极端温度和辐射敏感], size: 8.4pt, head: false)]), table.cell([#tcell([对极端温度和辐射有抗性], size: 8.4pt, head: false)]),
  table.cell([#tcell([革兰阳性], size: 8.4pt, head: false)]), table.cell([#tcell([不吸收革兰染色，仅用特殊芽孢染色（见第 2.2 节）], size: 8.4pt, head: false)]),
  table.cell([#tcell([正常含水量和酶活性], size: 8.4pt, head: false)]), table.cell([#tcell([脱水；无代谢活性], size: 8.4pt, head: false)]),
  table.cell([#tcell([能够活跃生长和代谢], size: 8.4pt, head: false)]), table.cell([#tcell([休眠；无生长或代谢活性], size: 8.4pt, head: false)]),
))

营养细胞转变为芽孢的过程称为产芽孢，通常在营养耗尽或环境条件变得不利时开始（图 2.6）。该过程始于营养细菌细胞中隔膜的形成。隔膜不对称地分裂细胞，将 DNA 前孢子与母细胞分开。将形成芽孢核心的前孢子本质上是细胞染色体的副本，并由第二层膜与母细胞分隔。通过在膜之间沉积钙和吡啶二羧酸层，前孢子周围逐渐形成皮层。随后在皮层周围形成蛋白芽孢衣，同时母细胞的 DNA 解体。随着最外层外壁的形成，芽孢进一步成熟。母细胞解体后释放芽孢，完成产芽孢过程。

#figimg("2.6", [（a）产芽孢始于不对称细胞分裂之后。前孢子被双层膜、皮层和蛋白芽孢衣包围，随后在母细胞解体时作为成熟芽孢释放。（b）#emph[Carboxydothermus hydrogenoformans] 芽孢的电子显微照片。（c）这些 #emph[Bacillus] 属细胞正在产芽孢。芽孢已用孔雀绿芽孢染色显示], "figures/2.6.jpg", width: 16.2cm)

并非所有细菌都能形成芽孢；然而，#emph[Bacillus] 和 #emph[Clostridium] 属中有许多临床重要的产芽孢革兰阳性菌。包括炭疽病原体#emph[炭疽芽孢杆菌]，其产生的芽孢可存活数十年1；#emph[破伤风梭菌]（引起破伤风）；#emph[艰难梭菌]（引起伪膜性结肠炎）；#emph[产气荚膜梭菌]（引起气性坏疽）；以及#emph[肉毒梭菌]（引起肉毒中毒）。此类病原体特别难以对抗，因为其芽孢极难杀灭。#super[1]

=== 细胞壁

细菌细胞壁的主要成分称为肽聚糖（或胞壁质）；仅存在于细菌中。在结构上，肽聚糖类似一层网状或织物（图 2.7）。每一层由 N-乙酰葡糖胺（NAG）和 N-乙酰胞壁酸（NAM）交替分子组成的长链构成。长链结构由于在每个肽聚糖层内连接 NAG 和 NAM 的肽桥形成而具有显著的二维抗张强度。在革兰阴性菌中，从每个 NAM 单元延伸的四肽链直接交联，而在革兰阳性菌中，这些四肽链通过五甘氨酸交桥连接。肽聚糖亚基在细菌细胞内部制造，然后输出并分层组装，赋予细胞形状。

由于肽聚糖是细菌特有的，许多抗生素药物旨在干扰肽聚糖合成，削弱细胞壁，使细菌细胞更易受渗透压影响（见第 9.2 节）。此外，人类免疫系统的某些细胞能够通过检测细菌细胞表面的肽聚糖来“识别”细菌病原体；这些细胞随后吞噬并摧毁细菌细胞，使用溶菌酶等酶分解并消化其细胞壁中的肽聚糖（见第 1.6 节）。

#figimg("2.7", [肽聚糖由 NAM 和 NAG 亚基交替组成的聚合物构成，这些亚基通过连接不同聚糖链 NAM 亚基的肽桥交联。这为细胞壁提供二维抗张强度], "figures/2.7.jpg", width: 16.2cm)

革兰染色方案（见第 2.2 节）用于区分两种常见类型的细胞壁结构（图 2.8）。革兰阳性细胞具有由许多层肽聚糖组成的细胞壁，总厚度 30–100 nm。这些肽聚糖层通常嵌入磷壁酸（TA），即延伸穿过并超出肽聚糖层的碳水化合物链。#super[2] 据认为 TA 通过增加刚性来稳定肽聚糖。TA 还在致病性革兰阳性菌（如#emph[链球菌属]）结合宿主细胞表面某些蛋白的能力中发挥作用，增强其引起感染的能力。除肽聚糖和 TA 外，#emph[Mycobacteriaceae] 科的细菌细胞壁具有蜡质分枝菌酸外层；如第 2.2 节所述，这些细菌被称为抗酸性，因为显微镜检查必须使用抗酸染色穿透分枝菌酸层（图 2.9）。

#figimg("2.8", [细菌含有两种常见的细胞壁结构类型。革兰阳性细胞壁结构简单，含厚层肽聚糖，质膜外侧嵌入磷壁酸。#super[1] 革兰阴性细胞壁结构更复杂，含薄层肽聚糖和含脂多糖的外膜], "figures/2.8.jpg", width: 16.2cm)

#figimg("2.9", [（a）包括 #emph[Mycobacteriaceae] 成员在内的一些革兰阳性菌在其结构独特的肽聚糖外侧产生蜡质分枝菌酸。（b）抗酸染色方案检测富含分枝菌酸的细胞壁的存在。抗酸细胞被石炭酸复红染为红色], "figures/2.9.jpg", width: 16.2cm)

革兰阴性细胞的肽聚糖层比革兰阳性细胞薄得多（不超过约 4 nm 厚#super[3]），其细胞被膜的整体结构更复杂。在革兰阴性细胞中，凝胶样基质占据细胞壁与质膜之间的周质空间。此外，还有第二层脂双层称为外膜，位于肽聚糖层之外（图 2.8）。该外膜通过胞壁质脂蛋白附着于肽聚糖。外膜的外小叶含有脂多糖（LPS）分子，在涉及革兰阴性菌的感染中作为内毒素，促成发热、出血和脓毒性休克等症状。每个 LPS 分子由脂质 A、核心多糖和 O-侧链组成，O-侧链由构成 LPS 外表面的类糖分子组成（图 2.10）。O-侧链的组成在不同细菌物种和菌株之间有所不同。称为抗原的 O-侧链部分可通过血清学或免疫学试验检测，以鉴定特定致病菌株，如 #emph[Escherichia coli] O157:H7，一种引起血性腹泻和肾衰竭的致命细菌菌株。

#figimg("2.10", [革兰阴性细菌细胞的外膜含有脂多糖（LPS），一种由嵌入外膜的脂质 A、核心多糖和 O-侧链组成的毒素], "figures/2.10.jpg", width: 6.5cm)

古菌细胞壁结构在几个重要方面与细菌不同。首先，古菌细胞壁不含肽聚糖；而是含有一种类似的聚合物称为假肽聚糖（假胞壁质），其中 NAM 被不同的亚基替代。其他古菌可能具有一层糖蛋白或多糖作为细胞壁，而非假肽聚糖。最后，与某些细菌物种一样，少数古菌似乎完全没有细胞壁。

=== 糖萼与 S 层

尽管大多数原核细胞有细胞壁，但一些可能在细胞壁外具有额外的细胞被膜结构，如糖萼和 S 层。糖萼是糖衣，有两种重要类型：荚膜和黏液层。荚膜是位于细胞壁外的有组织结构，通常由多糖或蛋白质组成（图 2.11）。黏液层是组织较松散的结构，仅松散附着于细胞壁，更易洗脱。黏液层可由多糖、糖蛋白或糖脂组成。

糖萼使细胞能够黏附于表面，有助于生物膜（在表面分层形成的微生物菌落）的形成。在自然界中，大多数微生物生活在生物膜内的混合群落中，部分原因是生物膜为它们提供了一定程度的保护。生物膜通常像海绵一样保持水分，防止干燥。它们还保护细胞免受捕食，并阻碍抗生素和消毒剂的作用。所有这些特性对生活在生物膜中的微生物有利，但在临床环境中提出了挑战，因为通常目标是清除微生物。

#figimg("2.11", [（a）荚膜是一种糖萼，由组织化的多糖层组成。（b）#emph[铜绿假单胞菌]的荚膜染色，该细菌病原体能够在人类中引起许多不同类型的感染], "figures/2.11.jpg", width: 16.2cm)

产生荚膜的能力可促成微生物的致病性（引起疾病的能力），因为荚膜可使吞噬细胞（如白细胞）更难吞噬并杀死微生物。例如，#emph[肺炎链球菌]产生的荚膜众所周知有助于该菌的致病性。如第 2.2 节所述，荚膜难以染色用于显微镜检查；通常使用负染色技术。

S 层是另一种细胞被膜结构；由结构蛋白和糖蛋白的混合物组成。在细菌中，S 层位于细胞壁外，但在某些古菌中，S 层#emph[作为]细胞壁。S 层的精确功能尚未完全了解，且难以研究。现有证据表明，它们可能在不同原核细胞中发挥多种功能，如帮助细胞承受渗透压，以及对某些病原体而言与宿主免疫系统相互作用。

=== 丝状附属物

许多细菌细胞具有嵌入细胞被膜并向外延伸的蛋白附属物，允许与环境相互作用。这些附属物可附着于其他表面、转移 DNA 或提供运动。丝状附属物包括菌毛（fimbriae）、伞毛（pili）和鞭毛。

==== 菌毛与伞毛

菌毛和伞毛结构相似，且由于二者难以区分，这些术语常互换使用。#super[4]#super[5] 菌毛一词通常指从细胞表面成百伸出、短而刚毛状的蛋白。菌毛使细胞能够附着于表面和其他细胞。对于致病菌，附着于宿主细胞对定植、感染性和毒力很重要。附着于表面对生物膜形成也很重要。

#figimg("2.12", [细菌可产生两种不同类型的蛋白附属物以协助表面附着。菌毛通常更多更短，而伞毛（此处所示）较长且每个细胞数量较少], "figures/2.12.jpg", width: 10.5cm)

伞毛一词通常指较长、数量较少的蛋白附属物，协助附着于表面（图 2.12）。一种特定类型的伞毛称为 F 伞毛或性伞毛，在细菌细胞间 DNA 转移中很重要，发生于同一代成员之间两个细胞实际转移或交换各自基因组部分时。

==== 鞭毛

细菌鞭毛作用类似螺旋桨。它们是由鞭毛蛋白亚基组成的坚硬螺旋丝，从细胞向外延伸并在溶液中旋转。基体是鞭毛的马达，嵌入质膜（图 2.13）。钩区连接基体与丝。革兰阳性和革兰阴性菌由于细胞壁结构差异而具有不同的基体构型。

#figimg("2.13", [细菌鞭毛的基本结构由基体、钩和丝组成。基体的组成和排列在革兰阳性菌和革兰阴性菌之间不同], "figures/2.13.jpg", width: 16.2cm)

不同类型的运动细菌表现出不同的鞭毛排列（图 2.14）。具有单根鞭毛（通常位于细胞一端〔极生〕）的细菌称为单毛菌。单毛鞭毛致病菌的例子是#emph[霍乱弧菌]，引起霍乱的革兰阴性菌。具有两端鞭毛的细胞两端各有一根或一簇鞭毛。例子是#emph[小螺菌]，螺菌性（亚洲）鼠咬热或 sodoku 的病原体。具有单端丛毛的细胞在一端有一簇鞭毛。革兰阴性杆菌#emph[铜绿假单胞菌]（一种机会性病原体，以引起包括游泳耳和烧伤创面感染在内的许多感染而闻名）具有单端丛毛。覆盖细菌细胞整个表面的鞭毛称为周毛。革兰阴性菌#emph[大肠埃希菌]显示周毛排列。

#figimg("2.14", [有鞭毛的细菌可表现出多种鞭毛排列。常见排列包括单毛、两端毛、单端丛毛或周毛], "figures/2.14.jpg", width: 16.2cm)

定向运动取决于鞭毛的构型。细菌可响应多种环境信号而运动，包括光（趋光性）、利用磁小体的磁场（趋磁性），以及最常见的化学梯度（趋化性）。在周毛细菌中，鞭毛以明显流线型的方式全部成束（图 2.15），允许高效运动。

#figimg("2.15", [细菌通过改变鞭毛旋转实现定向运动。在具有周毛的细胞中，鞭毛逆时针旋转时成束，产生“跑动”。然而，当鞭毛顺时针旋转时，鞭毛不再成束，导致“翻滚”], "figures/2.15.jpg", width: 13.3cm)

== 2.2　显微镜标本染色

=== 革兰染色

革兰染色程序是一种涉及多个步骤的鉴别染色程序。由丹麦微生物学家汉斯·克里斯蒂安·革兰于 1884 年开发，作为区分具有不同类型细胞壁的细菌的有效方法。即使在今天，它仍是最常用的染色技术之一。革兰染色程序的步骤如下所列，并在表 2.5 和 2.6 中图示。

#glist(([首先，将初染染料结晶紫施加于热固定的涂片，使所有细胞呈紫色。], [接下来，加入革兰碘液（媒染剂）。媒染剂是用于固定或稳定染色剂或染料的物质；在此情况下，革兰碘液作为捕获剂与结晶紫络合，使结晶紫-碘复合物聚集并留在细胞壁厚层肽聚糖中。], [接下来，加入脱色剂，通常为乙醇或丙酮/乙醇溶液。细胞壁具有厚肽聚糖层的细胞受脱色剂影响小得多；它们通常保留结晶紫染料并保持紫色。然而，脱色剂更容易将染料从肽聚糖层较薄的细胞中洗出，使其再次变为无色。], [最后，加入复染剂，通常为番红。这将脱色的细胞染成粉红色，而在仍含结晶紫染料的细胞中不太明显。],), ordered: true, size: 9.7pt)

紫色、结晶紫染色的细胞称为革兰阳性细胞，而红色、番红染色的细胞为革兰阴性（图 2.16）。除了与染料和脱色剂的不同相互作用外，革兰阳性和革兰阴性细胞之间的化学差异还具有其他临床相关意义。例如，革兰染色可帮助临床医生将样本中的细菌病原体归入与特定性质相关的类别。革兰阴性菌往往比革兰阳性菌对某些抗生素更具耐药性。我们将在后文更详细讨论这一点及革兰染色的其他应用。

#tabwrap(table(
  columns: (0.32fr, 0.23fr, 0.23fr, 0.23fr,),
  stroke: tstroke,
  inset: (x: 4.2pt, y: 3.4pt),
  align: (left + top),
  table.header(
  table.cell(colspan: 4, stroke: none, inset: (bottom: 3pt))[#align(center)[#tabcap("2.5", [革兰染色过程。革兰染色是一种鉴别染色技术，使用初染染料和复染剂区分革兰阳性菌和革兰阴性菌。])]],
  table.cell(fill: c-soft, [#tcell([#strong[革兰染色步骤]], size: 8.0pt, head: true)]), table.cell(fill: c-soft, [#tcell([#strong[细胞效应]], size: 8.0pt, head: true)]), table.cell(fill: c-soft, [#tcell([#strong[革兰阳性]], size: 8.0pt, head: true)]), table.cell(fill: c-soft, [#tcell([#strong[革兰阴性]], size: 8.0pt, head: true)]),
  ),
  table.cell([#tcell([#strong[步骤 1#linebreak()结晶紫]#linebreak()#emph[向标本涂片加入初染染料]], size: 8.0pt, head: false)]), table.cell([#tcell([将细胞染成紫色或蓝色。], size: 8.0pt, head: false)]), table.cell([#tcell([#box(image("../figures/table-2.5-part-1.jpeg", height: 0.76cm))], size: 8.0pt, head: false)]), table.cell([#tcell([#box(image("../figures/table-2.5-part-5.jpeg", height: 0.76cm))], size: 8.0pt, head: false)]),
  table.cell([#tcell([#strong[步骤 2#linebreak()碘液]#linebreak()#emph[媒染剂使染料溶解度降低，从而附着于细胞壁。]], size: 8.0pt, head: false)]), table.cell([#tcell([将细胞染成紫色或蓝色。], size: 8.0pt, head: false)]), table.cell([#tcell([#box(image("../figures/table-2.5-part-1.jpeg", height: 0.76cm))], size: 8.0pt, head: false)]), table.cell([#tcell([#box(image("../figures/table-2.5-part-5.jpeg", height: 0.76cm))], size: 8.0pt, head: false)]),
  table.cell([#tcell([#strong[步骤 3#linebreak()酒精]#linebreak()#emph[脱色剂洗去革兰阴性细胞壁的染色。]], size: 8.0pt, head: false)]), table.cell([#tcell([革兰阳性细胞保持紫色或蓝色。革兰阴性细胞无色。], size: 8.0pt, head: false)]), table.cell([#tcell([#box(image("../figures/table-2.5-part-1.jpeg", height: 0.76cm))], size: 8.0pt, head: false)]), table.cell([#tcell([#box(image("../figures/table-2.5-part-7.jpeg", height: 0.78cm))], size: 8.0pt, head: false)]),
  table.cell([#tcell([#strong[步骤 4#linebreak()番红]#linebreak()#emph[复染剂使染料附着于革兰阴性细胞。]], size: 8.0pt, head: false)]), table.cell([#tcell([革兰阳性细胞保持紫色或蓝色。革兰阴性细胞呈粉色或红色。], size: 8.0pt, head: false)]), table.cell([#tcell([#box(image("../figures/table-2.5-part-1.jpeg", height: 0.76cm))], size: 8.0pt, head: false)]), table.cell([#tcell([#box(image("../figures/table-2.5-part-8.jpeg", height: 0.93cm))], size: 8.0pt, head: false)]),
))

=== 抗酸染色

#figimg("2.16", [在该标本中，革兰阳性菌#emph[金黄色葡萄球菌]即使在加入脱色剂后仍保留结晶紫染料。革兰阴性#emph[大肠埃希菌]（最常用的革兰染色质控细菌）被脱色，仅在加入粉色复染剂番红后可见], "figures/2.16.png", width: 11.5cm)

抗酸染色（表 2.5 和 2.6）是另一种常用的鉴别染色技术，可作为重要诊断工具。抗酸染色能够区分两种类型的革兰阳性细胞：细胞壁含蜡质分枝菌酸的细胞和不含的细胞。两种不同的抗酸染色方法是 Ziehl-Neelsen 技术和 Kinyoun 技术。二者均使用石炭酸复红作为初染染料。蜡质抗酸细胞即使在施加脱色剂（酸-酒精溶液）后仍保留石炭酸复红。随后施加复染剂亚甲蓝，使非抗酸细胞呈蓝色。

#figimg("2.17", [Ziehl-Neelsen 染色使这些#emph[结核分枝杆菌]细胞呈红色，周围生长指示剂呈亚甲蓝蓝色], "figures/2.17.png", width: 15.3cm)

引起结核病的细菌#emph[结核分枝杆菌]可根据抗酸杆菌的存在在标本中检测。通常从患者痰样本制备涂片，然后使用 Ziehl-Neelsen 技术染色（图 2.17）。如果确认抗酸细菌，通常进行培养以作出阳性鉴定。该方法的变化可用作确定是否存在#emph[结核分枝杆菌]或其他抗酸细菌的第一步，尽管来自身体其他部位（如尿液）的样本可能含有其他#emph[分枝杆菌]属物种（图 2.42）。

确定#emph[结核分枝杆菌]存在的另一种方法是免疫荧光。在该技术中，荧光色素标记的抗体（如果存在）与#emph[结核分枝杆菌]结合。抗体特异性荧光染料可用于在荧光显微镜下观察分枝杆菌。

=== 荚膜染色

某些细菌和酵母具有称为荚膜的保护性外部结构。由于荚膜的存在与微生物的毒力（引起疾病的能力）直接相关，确定样本中细胞是否有荚膜的能力是重要诊断工具。荚膜不吸收大多数碱性染料；因此，荚膜染色通常使用负染色技术（染色细胞周围）。染料染色背景但不穿透荚膜，荚膜在细胞边缘周围呈现晕圈。负染色前标本不需要热固定。

鉴定有荚膜酵母和细菌的一种常见负染色技术是向标本中加入几滴印度墨汁或黑素。其他荚膜染色也可用于负染色有荚膜细胞（图 2.18）。或者，可结合正染色和负染色技术以显示荚膜：正染色使细胞主体着色，负染色使背景着色但不使荚膜着色，在每个细胞周围留下晕圈。

#figimg("2.18", [（a）使用印度墨汁染色这些酵母#emph[新型隐球菌]细胞周围的背景。细胞周围的晕圈是多糖荚膜。（b）结晶紫和硫酸铜染料不能穿透该负染色样本中有荚膜的 #emph[Bacillus] 细胞。有荚膜细胞呈现浅蓝色晕圈], "figures/2.18.png", width: 15.3cm)

=== 芽孢染色

芽孢是某些细菌细胞内产生的结构，使其能够在恶劣条件下存活。仅革兰染色不能显示芽孢，革兰染色细胞观察时芽孢呈透明。芽孢染色使用两种染色剂区分芽孢与细胞其余部分。Schaeffer-Fulton 法（最常用的芽孢染色技术）使用加热使皮层和蛋白芽孢衣通透，允许初染染料渗透入芽孢。用水洗涤使细胞脱色，但芽孢保留绿色染色。随后用番红将细胞复染为粉色。所得图像显示芽孢（如果存在）的形状和位置。绿色芽孢将显现于粉色营养细胞内，或完全与粉色细胞分离。如果没有芽孢，则仅可见粉色营养细胞（图 2.19）。

#figimg("2.19", [#emph[枯草芽孢杆菌]染色标本显示芽孢为绿色，营养细胞为粉色], "figures/2.19.png", width: 15.3cm)

芽孢染色技术对鉴定 #emph[Bacillus] 和 #emph[Clostridium] 很重要，这两个产芽孢细菌属含有临床重要物种。其中，#emph[炭疽芽孢杆菌]（引起炭疽）特别受关注，因为担心其芽孢可用作生物恐怖制剂。#emph[艰难梭菌]是引起通常为医院获得性感染（称为“C. diff”）的特别重要物种。

=== 鞭毛染色

#figimg("2.20", [#emph[蜡样芽孢杆菌]（食源性疾病常见病因）的鞭毛染色显示该细胞具有许多用于运动的鞭毛], "figures/2.20.png", width: 15.3cm)

鞭毛（单数 flagellum）是某些细菌、古菌和真核生物用于运动的尾状细胞结构。由于非常细，鞭毛在光学显微镜下通常看不到，除非使用专门的鞭毛染色技术。鞭毛染色首先施加媒染剂（一般为鞣酸，有时为钾明矾）包被鞭毛使其变粗；然后标本用副品红（最常用）或碱性复红染色（图 2.20）。

尽管鞭毛染色在临床环境中不常见，但微生物学家常用该技术，因为鞭毛的位置和数量可用于对样本中的细菌进行分类和鉴定。

#tabwrap(table(
  columns: (0.16fr, 0.22fr, 0.21fr, 0.18fr, 0.23fr,),
  stroke: tstroke,
  inset: (x: 4.2pt, y: 3.4pt),
  align: (left + top),
  table.header(
  table.cell(colspan: 5, stroke: none, inset: (bottom: 3pt))[#align(center)[#tabcap("2.6", [简单染色。])]],
  table.cell(fill: c-soft, [#tcell([#strong[染色类型]], size: 7.6pt, head: true)]), table.cell(fill: c-soft, [#tcell([#strong[具体染料]], size: 7.6pt, head: true)]), table.cell(fill: c-soft, [#tcell([#strong[目的]], size: 7.6pt, head: true)]), table.cell(fill: c-soft, [#tcell([#strong[结果]], size: 7.6pt, head: true)]), table.cell(fill: c-soft, [#tcell([#strong[样本图像]], size: 7.6pt, head: true)]),
  ),
  table.cell([#tcell([#strong[#emph[碱性染料]]], size: 7.6pt, head: false)]), table.cell([#tcell([亚甲蓝、结晶紫、孔雀绿、碱性复红、石炭酸复红、番红], size: 7.6pt, head: false)]), table.cell([#tcell([染色带负电荷的分子和结构，如核酸和蛋白质], size: 7.6pt, head: false)]), table.cell([#tcell([正染色], size: 7.6pt, head: false)]), table.cell([#tcell([#box(image("../figures/table-2.6-part-1-300x201.jpeg", height: 0.86cm))], size: 7.6pt, head: false)]),
  table.cell([#tcell([#strong[#emph[酸性染料]]], size: 7.6pt, head: false)]), table.cell([#tcell([伊红、酸性复红、孟加拉玫瑰红、刚果红], size: 7.6pt, head: false)]), table.cell([#tcell([染色带正电荷的分子和结构，如蛋白质], size: 7.6pt, head: false)]), table.cell([#tcell([可为正染色或负染色，取决于细胞化学性质], size: 7.6pt, head: false)]), table.cell([#tcell([#box(image("../figures/table-2.6-part-2-227x300.png", height: 0.86cm))], size: 7.6pt, head: false)]),
  table.cell([#tcell([#strong[#emph[负染色]]], size: 7.6pt, head: false)]), table.cell([#tcell([印度墨汁、黑素], size: 7.6pt, head: false)]), table.cell([#tcell([染色背景，不染色标本], size: 7.6pt, head: false)]), table.cell([#tcell([深色背景伴浅色标本], size: 7.6pt, head: false)]), table.cell([#tcell([#box(image("../figures/table-2.6-part-3.png", height: 0.86cm))], size: 7.6pt, head: false)]),
))

== 2.3　微生物如何生长

细菌细胞周期涉及通过 DNA 复制产生新细胞以及将细胞成分分配到两个子细胞。在原核生物中，繁殖总是无性的，尽管存在以水平基因转移形式发生的大量基因重组。大多数细菌有一个环状染色体；然而存在一些例外。例如，莱姆病病原体#emph[伯氏疏螺旋体]具有线性染色体。

=== 二分裂

#figimg("2.21", [（a）电子显微照片显示二分裂事件后的两个#emph[鼠伤寒沙门菌]细胞。（b）细菌二分裂始于细胞伸长时 DNA 的复制。细胞中央形成分裂隔膜。形成两个大小相似的子细胞并分开，各自接受原始染色体的一个副本], "figures/2.21.jpg", width: 16.2cm)

细菌中最常见的细胞复制机制是称为二分裂的过程，如图 2.21 所示。分裂前，细胞生长并增加其细胞成分数量。接下来，DNA 复制从环状染色体上称为复制起点的位置开始，染色体在此处附着于内膜。复制沿染色体向相反方向继续，直至到达终止点。

=== 生长曲线

#figimg("2.22", [细菌培养物的生长曲线以活细胞数的对数作为时间函数表示。该图可根据斜率分为四个阶段，每个阶段对应细胞中的事件。四个阶段是延滞期、对数期、稳定期和死亡期], "figures/2.22.jpg", width: 12.8cm)

在封闭培养（也称分批培养）中生长的微生物——不添加营养且大多数废物不排除——遵循可重复的生长模式，称为生长曲线。培养密度定义为每单位体积的细胞数。在封闭环境中，培养密度也是种群细胞数的量度。身体感染并不总是遵循生长曲线，但根据感染部位和类型可存在相关性。当绘制活细胞数对时间的图时，在曲线上可观察到不同阶段（图 2.22）。

==== 延滞期

生长曲线开始代表少量细胞，称为接种物，加入到新鲜培养基（支持生长的营养肉汤）中。生长曲线的初始阶段称为延滞期，在此期间细胞为下一生长阶段做准备。延滞期细胞数不变；然而细胞变大且代谢活跃，合成在培养基中生长所需的蛋白质。如果有细胞在转移到新培养基期间受损或受冲击，修复发生在延滞期。延滞期的持续时间由许多因素决定，包括细胞物种和遗传组成、培养基组成、培养基温度和原始接种物大小。

==== 对数期

在对数（log）生长期，有时称为指数生长期，细胞通过二分裂活跃分裂，其数量呈指数增加。对于任何给定细菌物种，特定生长条件（营养、温度、pH 等）下的世代时间由遗传决定，该世代时间称为内在生长速率。在对数期，时间与细胞数之间的关系不是线性而是指数的；然而，生长曲线常绘制在半对数图上，如图 2.23 所示，呈现线性关系的表象。

对数期细胞显示恒定生长速率和均匀代谢活性。因此，对数期细胞优先用于工业应用和研究工作。对数期也是细菌对消毒剂和影响蛋白质、DNA 和细胞壁合成的常用抗生素作用最敏感的阶段。

#figimg("2.23", [两图均说明初始种群为一个细胞、倍增时间为 1 小时的细菌样本在对数期的种群增长。（a）绘制在算术尺度上时，生长速率呈曲线状。（b）绘制在半对数尺度上（即 y 轴数值为对数）时，生长速率呈线性], "figures/2.23.jpg", width: 16.2cm)

==== 稳定期

随着细胞数通过对数期增加，若干因素促成生长速率减慢。废物积累，营养逐渐耗尽。此外，氧气逐渐耗竭开始限制需氧细胞生长。这种不利条件的组合减慢并最终停滞种群增长。活细胞总数达到称为稳定期的平台（图 2.22）。在此阶段，细胞分裂产生的新细胞数等于死亡细胞数；因此，活细胞总数相对停滞。稳定期培养物的培养密度恒定。培养物的环境容纳量或最大培养密度取决于培养物中微生物类型和培养的具体条件；然而，对于在相同条件下生长的给定生物，环境容纳量是恒定的。

在稳定期，细胞转向生存型代谢。随着生长减慢，肽聚糖、蛋白质和核酸的合成也减慢；因此，稳定期培养物对破坏这些过程的抗生素较不敏感。在能产生芽孢的细菌中，许多细胞在稳定期进行产芽孢。次级代谢产物（包括抗生素）在稳定期合成。在某些致病菌中，稳定期还与毒力因子的表达相关，毒力因子是有助于微生物在宿主生物中生存、繁殖和引起疾病的产品。例如，#emph[金黄色葡萄球菌]中的群体感应启动可分解人体组织和细胞碎片的酶的产生，为细菌扩散到营养更丰富的新组织扫清道路。

==== 死亡期

随着培养基积累有毒副产物且营养耗尽，细胞死亡数量越来越大。很快，死亡细胞数超过分裂细胞数，导致细胞数指数下降（图 2.22）。这就是恰如其名的死亡期，有时称为衰退期。许多细胞裂解并向培养基释放营养，使存活细胞维持活力并形成芽孢。少数细胞即所谓的持留细胞，其特征是代谢率低。持留细胞在医学上重要，因为它们与某些对抗生素治疗无反应的慢性感染（如结核病）相关。

== 2.4　变形菌门

1987 年，美国微生物学家卡尔·沃斯（Carl Woese，1928–2012）提出，一组庞大而多样的细菌——他称为“紫色细菌及其亲属”——应基于其基因组中核苷酸序列的相似性被定义为 #emph[Bacteria] 域内的一个独立门。#super[6] 这个革兰阴性菌门随后获得 Proteobacteria（变形菌门）之名。它包括许多作为正常人类菌群一部分的细菌以及许多病原体。变形菌门进一步分为五个纲：α-变形菌纲、β-变形菌纲、γ-变形菌纲、δ-变形菌纲和 ε-变形菌纲。

=== α-变形菌纲

变形菌门的第一个纲是 α-变形菌纲，其中许多是专性或兼性胞内细菌。一些物种被描述为寡营养生物，即能够在低营养环境（如深海沉积物、冰川冰或深层地表下土壤）中生活的生物。

α-变形菌纲中包括#emph[立克次体]，专性胞内病原体，需要其生活史的一部分在其他细胞（称为宿主细胞）内发生。当不在宿主细胞内生长时，#emph[Rickettsia] 在宿主细胞外代谢不活跃。它们不能合成自己的三磷酸腺苷（ATP），因此依赖细胞满足能量需求。

#figimg("2.24", [#emph[Rickettsias] 需要特殊染色方法才能在显微镜下看见。此处显示引起落基山斑点热的 #emph[R. rickettsii] 感染蜱细胞], "figures/2.24.jpg", width: 9.1cm)

#emph[Rickettsia] 属包括许多严重的人类病原体。例如，#emph[R. rickettsii] 引起落基山斑点热，一种危及生命的脑膜脑炎（包裹脑的膜炎症）。#emph[R. rickettsii] 感染蜱，可通过受感染蜱的叮咬传播给人类（图 2.24）。

#emph[Rickettsia] 的另一物种 #emph[R. prowazekii] 由虱传播。它引起流行性斑疹伤寒，一种在战争和大规模人口迁移中常见的严重传染病。#emph[R. prowazekii] 感染人内皮细胞，引起血管内衬炎症、高热、腹痛，有时谵妄。其近亲 #emph[R. typhi] 引起较轻的疾病，称为鼠型或地方性斑疹伤寒，在美国西南部温暖季节仍可见到。

表 2.7 总结了 α-变形菌纲重要属的特征。

#tabwrap(table(
  columns: (0.25fr, 0.26fr, 0.49fr,),
  stroke: tstroke,
  inset: (x: 4.2pt, y: 3.4pt),
  align: (left + top),
  table.header(
  table.cell(colspan: 3, stroke: none, inset: (bottom: 3pt))[#align(center)[#tabcap("2.7", [α-变形菌纲])]],
  table.cell(fill: c-soft, [#tcell([属], size: 8.4pt, head: true)]), table.cell(fill: c-soft, [#tcell([显微形态], size: 8.4pt, head: true)]), table.cell(fill: c-soft, [#tcell([独特特征], size: 8.4pt, head: true)]),
  ),
  table.cell([#tcell([#emph[Agrobacterium]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阴性杆菌], size: 8.4pt, head: false)]), table.cell([#tcell([植物病原体；一种 #emph[A. tumefaciens] 在植物中引起肿瘤], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Bartonella]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阴性、多形性、有鞭毛球杆菌], size: 8.4pt, head: false)]), table.cell([#tcell([兼性胞内细菌，由虱和蚤传播，在人类中引起战壕热和猫抓病], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Brucella]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阴性、小型、有鞭毛球杆菌], size: 8.4pt, head: false)]), table.cell([#tcell([兼性胞内细菌，由受感染奶牛的污染牛奶传播，在牛和人类中引起布鲁菌病], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Caulobacter]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阴性杆菌], size: 8.4pt, head: false)]), table.cell([#tcell([因其特殊生活史（细胞分裂期间形成游动细胞和柄细胞）而用于细胞适应和分化研究], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Coxiella]], size: 8.4pt, head: false)]), table.cell([#tcell([小型革兰阴性杆菌], size: 8.4pt, head: false)]), table.cell([#tcell([专性胞内细菌；引起 Q 热；有潜力用作生物武器], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Ehrlichia]], size: 8.4pt, head: false)]), table.cell([#tcell([非常小的革兰阴性球状或卵圆形细菌], size: 8.4pt, head: false)]), table.cell([#tcell([专性胞内细菌；可从细胞转移到细胞；由蜱传播；在人类和狗中引起埃里希体病（白细胞破坏和炎症）], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Hyphomicrobium]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阴性杆菌；从柄上生长], size: 8.4pt, head: false)]), table.cell([#tcell([类似于#emph[Caulobacter]（见上）], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Methylocystis]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阴性球状或短杆菌], size: 8.4pt, head: false)]), table.cell([#tcell([固氮好氧细菌], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Rhizobium]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阴性、矩形杆菌，圆端形成簇], size: 8.4pt, head: false)]), table.cell([#tcell([生活在土壤中的固氮细菌，与豆科植物（如三叶草、苜蓿和豆类）根形成共生关系], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Rickettsia]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阴性、高度多形性细菌（可为球菌、杆菌或丝状）], size: 8.4pt, head: false)]), table.cell([#tcell([专性胞内细菌；由蜱传播；可引起落基山斑点热和斑疹伤寒], size: 8.4pt, head: false)]),
))

=== β-变形菌纲

β-变形菌纲是一组多样的细菌。该组内的不同细菌物种利用广泛的代谢策略，并能在多种环境中生存。一些属包括的人类病原体物种能够引起严重、有时危及生命的疾病。例如，#emph[Neisseria] 属包括细菌#emph[淋病奈瑟菌]（性传播感染淋病的病原体）和#emph[脑膜炎奈瑟菌]（细菌性脑膜炎的病原体）。

#figimg("2.25", [在巧克力琼脂平板上以菌落生长的#emph[脑膜炎奈瑟菌]], "figures/2.25.jpg", width: 16.2cm)

#emph[Neisseria] 是生活于人体黏膜表面的球菌。它们营养要求苛刻，难以培养，需要高湿度、营养补充剂和二氧化碳。此外，#emph[Neisseria] 是微需氧的，意味着它们需要低水平氧气。为最佳生长和鉴定目的，#emph[Neisseria] 属在巧克力琼脂（即补充了部分溶血红细胞的琼脂）上生长。其在培养中的特征生长模式为双球菌：形似咖啡豆的成对细胞（图 2.25）。

引起百日咳的病原体也是 β-变形菌纲的成员。#emph[百日咳博德特菌]属于伯克霍尔德菌目，产生几种毒素，麻痹人呼吸道纤毛运动并直接损伤呼吸道细胞，引起严重咳嗽。

表 2.8 总结了 β-变形菌纲重要属的特征。

#tabwrap(table(
  columns: (0.26fr, 0.23fr, 0.51fr,),
  stroke: tstroke,
  inset: (x: 4.2pt, y: 3.4pt),
  align: (left + top),
  table.header(
  table.cell(colspan: 3, stroke: none, inset: (bottom: 3pt))[#align(center)[#tabcap("2.8", [β-变形菌纲])]],
  table.cell(fill: c-soft, [#tcell([示例属], size: 8.4pt, head: true)]), table.cell(fill: c-soft, [#tcell([显微形态], size: 8.4pt, head: true)]), table.cell(fill: c-soft, [#tcell([独特特征], size: 8.4pt, head: true)]),
  ),
  table.cell([#tcell([#emph[Bordetella]], size: 8.4pt, head: false)]), table.cell([#tcell([小型革兰阴性球杆菌], size: 8.4pt, head: false)]), table.cell([#tcell([需氧、营养要求非常苛刻；#emph[B. pertussis] 引起百日咳], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Burkholderia]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阴性杆菌], size: 8.4pt, head: false)]), table.cell([#tcell([需氧、水生，在马和人类（尤其是囊性纤维化患者）中引起疾病；医院感染病原体], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Leptothrix]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阴性、有鞘、丝状杆菌], size: 8.4pt, head: false)]), table.cell([#tcell([水生；氧化铁和锰；可生活在污水处理厂并堵塞管道], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Neisseria]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阴性、咖啡豆形球菌，成对排列], size: 8.4pt, head: false)]), table.cell([#tcell([需要湿度和高浓度二氧化碳；氧化酶阳性，在巧克力琼脂上生长；致病物种引起淋病和脑膜炎], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Thiobacillus]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阴性杆菌], size: 8.4pt, head: false)]), table.cell([#tcell([嗜热、嗜酸、严格需氧细菌；氧化铁和硫], size: 8.4pt, head: false)]),
))

=== γ-变形菌纲

最多样的革兰阴性菌纲是 γ-变形菌纲，它包括许多人类病原体。例如，一个庞大而多样的科 #emph[Pseudomonaceae] 包括 #emph[Pseudomonas] 属。该属中有 #emph[P. aeruginosa] 物种，一种在身体各区域引起多种感染的病原体。#emph[P. aeruginosa] 是严格需氧、非发酵、高度运动的细菌。它常感染伤口和烧伤，可引起慢性尿路感染，并且是囊性纤维化患者或机械通气患者呼吸道感染的重要原因。#emph[P. aeruginosa] 感染常难以治疗，因为该菌对许多抗生素耐药且具有显著的生物膜形成能力。#emph[Pseudomonas] 的其他代表包括荧光（发光）细菌 #emph[P. fluorescens] 和土壤细菌 #emph[P. putida]，后者以降解外源物质（非自然产生或存在于生物体中的物质）的能力而闻名。

#emph[Pasteurellaceae] 也包括几个临床相关的属和物种。该科包括几种人类和/或动物病原体。例如，#emph[Pasteurella haemolytica] 在绵羊和山羊中引起严重肺炎。#emph[P. multocida] 是可通过咬伤从动物传播给人类、引起皮肤和更深部组织感染的物种。#emph[Haemophilus] 属包含两种人类病原体：#emph[H. influenzae] 和 #emph[H. ducreyi]。尽管名称如此，#emph[H. influenzae] 不引起流感（一种病毒性疾病）。#emph[H. influenzae] 可引起上呼吸道和下呼吸道感染，包括鼻窦炎、支气管炎、耳部感染和肺炎。在有效疫苗开发之前，#emph[H. influenzae] 菌株是更侵袭性疾病（如儿童脑膜炎）的主要原因。#emph[H. ducreyi] 引起称为软下疳的性传播感染。

弧菌目包括人类病原体#emph[霍乱弧菌]。这种逗号形水生细菌在浅潟湖和海港等高碱性环境中繁盛。#emph[V. cholerae] 产生的毒素引起大肠电解质和水过度分泌，导致大量水样腹泻和脱水。#emph[V. parahaemolyticus] 也是人类胃肠道疾病的病因，而 #emph[V. vulnificus] 引起严重且可能危及生命的蜂窝织炎（皮肤和更深部组织感染）和血源性感染。弧菌目的另一代表 #emph[Aliivibrio fischeri] 与乌贼形成共生关系。乌贼为细菌生长提供营养，细菌产生生物发光保护乌贼免受捕食者侵害（图 2.26）。

#figimg("2.26", [（a）#emph[Aliivibrio fischeri] 是一种生物发光细菌。（b）#emph[A. fischeri] 定植于夏威夷短尾乌贼（#emph[Euprymna scolopes]）并与之共生生活], "figures/2.26.jpg", width: 16.2cm)

#figimg("2.27", [（a）#emph[嗜肺军团菌]是军团病的病原体，在温水中繁盛。（b）军团病暴发常起源于大型建筑的空调机组，当系统内或附近的水被 #emph[L. pneumophila] 污染时], "figures/2.27.jpg", width: 16.2cm)

#emph[Legionella] 属也属于 γ-变形菌纲。#emph[L. pneumophila] 是军团病的病原体，一种倾向于栖息在温水水体（如大型建筑空调机组水箱中的水）中的水生细菌（图 2.27）。由于细菌可在气溶胶中传播，军团病暴发常影响水被 #emph[Legionella] 污染的建筑物居民。事实上，这些细菌的名字来源于首次已知的军团病暴发，发生于 1976 年费城一家接待美国退伍军人协会大会的酒店。

#emph[Enterobacteriaceae] 是肠杆菌科，属于 γ-变形菌纲的一大科肠道细菌。它们是兼性厌氧菌，能够发酵碳水化合物。在该科内，微生物学家识别出两个不同类别。第一类称为大肠菌群，以其典型细菌物种#emph[大肠埃希菌]命名。大肠菌群能完全发酵乳糖（即产生酸和气体）。第二类非大肠菌群要么不能发酵乳糖，要么只能不完全发酵（产生酸或气体，但非二者兼有）。非大肠菌群包括一些值得注意的人类病原体，如 #emph[Salmonella] 属、#emph[Shigella] 属和#emph[鼠疫耶尔森菌]。

#emph[大肠埃希菌]自 1886 年由特奥多尔·埃舍里希（Theodor Escherich，1857–1911）首次描述以来，可能是研究最多的细菌。许多#emph[大肠埃希菌]菌株与人类形成互利关系。然而，一些菌株产生一种称为志贺毒素的潜在致命毒素。志贺毒素是已鉴定出的最强效细菌毒素之一。进入靶细胞后，志贺毒素与核糖体相互作用，阻止蛋白质合成。蛋白质合成缺乏导致细胞死亡和出血性结肠炎，特征为肠道炎症和血性腹泻。在最严重病例中，患者可发生致命的溶血尿毒综合征。其他#emph[大肠埃希菌]菌株可引起旅行者腹泻，一种较轻但非常广泛的疾病。

#figimg("2.28", [#emph[伤寒沙门菌]是伤寒的病原体], "figures/2.28.jpg", width: 10.7cm)

属于#emph[Enterobacteriaceae] 非大肠菌群的 #emph[Salmonella] 属有趣之处在于，关于它包含多少物种仍未达成共识。科学家已将许多曾认为是物种的类群重新分类为血清型（也称血清变型），即同一细菌物种的菌株或变异。其分类基于动物抗血清对细菌细胞表面分子的反应性模式。多种#emph[沙门菌]血清型可引起沙门菌病，特征为小肠和大肠炎症，伴发热、呕吐和腹泻。#emph[S. enterobacterica]（血清型 #emph[typhi]）引起伤寒，症状包括发热、腹痛和皮疹（图 2.28）。

表 2.9 总结了 γ-变形菌纲重要属的特征。

#tabwrap(table(
  columns: (0.20fr, 0.18fr, 0.62fr,),
  stroke: tstroke,
  inset: (x: 4.2pt, y: 3.4pt),
  align: (left + top),
  table.header(
  table.cell(colspan: 3, stroke: none, inset: (bottom: 3pt))[#align(center)[#tabcap("2.9", [γ-变形菌纲])]],
  table.cell(fill: c-soft, [#tcell([示例属], size: 8.4pt, head: true)]), table.cell(fill: c-soft, [#tcell([显微形态], size: 8.4pt, head: true)]), table.cell(fill: c-soft, [#tcell([独特特征], size: 8.4pt, head: true)]),
  ),
  table.cell([#tcell([#emph[Beggiatoa]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阴性细菌；盘状或圆柱状], size: 8.4pt, head: false)]), table.cell([#tcell([水生，生活于含大量硫化氢的水中；可对污水处理造成问题], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Enterobacter]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阴性杆菌], size: 8.4pt, head: false)]), table.cell([#tcell([兼性厌氧；在住院患者中引起尿路和呼吸道感染；与肥胖发病机制相关], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Erwinia]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阴性杆菌], size: 8.4pt, head: false)]), table.cell([#tcell([植物病原体，引起叶斑和变色；可消化纤维素；偏好相对低温（25–30 °C）], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Escherichia]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阴性杆菌], size: 8.4pt, head: false)]), table.cell([#tcell([兼性厌氧；栖息于温血动物胃肠道；一些菌株为互利共生，产生维生素 K；其他如 #emph[E. coli] O157:H7 血清型为病原体；#emph[E. coli] 一直是遗传学和分子生物学许多研究的模式生物], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Hemophilus]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阴性杆菌], size: 8.4pt, head: false)]), table.cell([#tcell([多形性，可呈球杆菌、需氧或兼性厌氧；在血琼脂上生长；致病物种可引起呼吸道感染、软下疳和其他疾病], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Klebsiella]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阴性杆菌；比其他肠杆菌科成员更圆更粗], size: 8.4pt, head: false)]), table.cell([#tcell([兼性厌氧、有荚膜、无动力；致病物种可引起肺炎，尤其是酒精依赖者], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Legionella]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阴性杆菌], size: 8.4pt, head: false)]), table.cell([#tcell([营养要求苛刻，在炭缓冲酵母浸膏上生长；#emph[L. pneumophila] 引起军团病], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Methylomonas]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阴性杆菌], size: 8.4pt, head: false)]), table.cell([#tcell([利用甲烷作为碳和能量来源], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Proteus]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阴性杆菌（多形性）], size: 8.4pt, head: false)]), table.cell([#tcell([人类胃肠道常见栖居者；有动力；产生尿素酶；机会性病原体；可引起尿路感染和脓毒症], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Pseudomonas]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阴性杆菌], size: 8.4pt, head: false)]), table.cell([#tcell([需氧；多才多艺；产生黄色和蓝色色素，在培养中呈绿色；机会性、抗生素耐药病原体可引起伤口感染、医院获得性感染以及囊性纤维化患者的继发感染], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Serratia]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阴性杆菌], size: 8.4pt, head: false)]), table.cell([#tcell([有动力；可产生红色色素；机会性病原体，引起大量医院获得性感染], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Shigella]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阴性杆菌], size: 8.4pt, head: false)]), table.cell([#tcell([无动力；致病性强；产生志贺毒素，可摧毁胃肠道细胞；可引起痢疾], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Vibrio]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阴性、逗号形或弯曲杆状细菌], size: 8.4pt, head: false)]), table.cell([#tcell([栖息于海水；有鞭毛、有动力；可产生引起胃肠道水和电解质过度分泌的毒素；一些物种可引起严重伤口感染], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Yersinia]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阴性杆菌], size: 8.4pt, head: false)]), table.cell([#tcell([由啮齿动物携带；人类病原体；#emph[Y. pestis] 引起腺鼠疫和肺鼠疫；#emph[Y. enterocolitica] 可为引起人类腹泻的病原体], size: 8.4pt, head: false)]),
))

=== δ-变形菌纲

δ-变形菌纲是革兰阴性变形菌门中一个较小的纲，包括硫酸盐还原菌（SRB），之所以如此命名是因为它们在电子传递链中利用硫酸盐作为最终电子受体。少数 SRB 是致病性的。然而，SRB #emph[Desulfovibrio orale] 与牙周病（牙龈疾病）相关。

δ-变形菌纲还包括 #emph[Bdellovibrio] 属，其物种是其他革兰阴性菌的寄生虫。#emph[Bdellovibrio] 侵入宿主细菌细胞，将自己置于周质（质膜与细胞壁之间的空间），以宿主的蛋白质和多糖为食。感染对宿主细胞是致命的。

#figimg("2.29", [黏细菌形成子实体], "figures/2.29.jpg", width: 13.8cm)

另一种 δ-变形菌纲是黏细菌，生活在土壤中，清除无机化合物。它们有动力且高度社会化，与自身群体内外的其他细菌相互作用。它们可形成多细胞、肉眼可见的#strong[子实体]（图 2.29），这些结构仍正被生物学家和细菌生态学家研究。#super[7] 这些细菌还可形成代谢不活跃的黏孢子。

表 2.10 总结了 δ-变形菌纲几个重要属的特征。

#tabwrap(table(
  columns: (0.36fr, 0.25fr, 0.39fr,),
  stroke: tstroke,
  inset: (x: 4.2pt, y: 3.4pt),
  align: (left + top),
  table.header(
  table.cell(colspan: 3, stroke: none, inset: (bottom: 3pt))[#align(center)[#tabcap("2.10", [δ-变形菌纲])]],
  table.cell(fill: c-soft, [#tcell([属], size: 8.4pt, head: true)]), table.cell(fill: c-soft, [#tcell([显微形态], size: 8.4pt, head: true)]), table.cell(fill: c-soft, [#tcell([独特特征], size: 8.4pt, head: true)]),
  ),
  table.cell([#tcell([#emph[Bdellovibrio]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阴性、逗号形杆菌], size: 8.4pt, head: false)]), table.cell([#tcell([专性需氧；有动力；寄生性（感染其他细菌）], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Desulfovibrio]（原 #emph[Desufuromonas]）], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阴性、逗号形杆菌], size: 8.4pt, head: false)]), table.cell([#tcell([还原硫；可用于去除有毒和放射性废物], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Myxobacterium]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阴性球状细菌，形成菌落（游群）], size: 8.4pt, head: false)]), table.cell([#tcell([生活在土壤；可通过滑行运动；用作研究细胞间通讯（信号传导）的模式生物], size: 8.4pt, head: false)]),
))

=== ε-变形菌纲

变形菌门最小的纲是 ε-变形菌纲，为革兰阴性微需氧细菌（意味着它们只需要环境中少量氧气）。两个临床相关的 ε-变形菌纲属是 #emph[Campylobacter] 和 #emph[Helicobacter]，二者都包括人类病原体。#emph[Campylobacter] 可引起表现为严重肠炎（小肠炎症）的食物中毒。该病由 #emph[C. jejuni] 引起，在发达国家相当常见，通常因食用受污染的家禽产品。鸡常在胃肠道和粪便中携带 #emph[C. jejuni]，其肉在加工过程中可被污染。

#figimg("2.30", [#emph[幽门螺杆菌]可引起慢性胃炎，进而导致溃疡和胃癌], "figures/2.30.jpg", width: 10.7cm)

在 #emph[Helicobacter] 属中，螺旋状、有鞭毛的细菌 #emph[H. pylori] 已被确认为胃菌群的有益成员，但它也是慢性胃炎及胃和十二指肠溃疡最常见的病因（图 2.30）。研究还表明 #emph[H. pylori] 与胃癌相关。#super[8] #emph[H. pylori] 在胃的高度酸性环境中生存的能力有些不同寻常。它产生尿素酶和其他酶，改变其环境使其酸性降低。

表 2.11 总结了 ε-变形菌纲最临床相关属的特征。

#tabwrap(table(
  columns: (0.29fr, 0.24fr, 0.47fr,),
  stroke: tstroke,
  inset: (x: 4.2pt, y: 3.4pt),
  align: (left + top),
  table.header(
  table.cell(colspan: 3, stroke: none, inset: (bottom: 3pt))[#align(center)[#tabcap("2.11", [ε-变形菌纲])]],
  table.cell(fill: c-soft, [#tcell([示例属], size: 8.4pt, head: true)]), table.cell(fill: c-soft, [#tcell([显微形态], size: 8.4pt, head: true)]), table.cell(fill: c-soft, [#tcell([独特特征], size: 8.4pt, head: true)]),
  ),
  table.cell([#tcell([#emph[Campylobacter]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阴性、螺旋状杆菌], size: 8.4pt, head: false)]), table.cell([#tcell([需氧（微需氧）；常感染鸡；可经未煮熟肉类感染人类，引起严重肠炎], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Helicobacter]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阴性、螺旋状杆菌], size: 8.4pt, head: false)]), table.cell([#tcell([需氧（微需氧）细菌；可损伤胃内衬，引起慢性胃炎、消化性溃疡和胃癌], size: 8.4pt, head: false)]),
))

== 2.5　非变形菌门革兰阴性菌与光养细菌

大多数革兰阴性菌属于变形菌门。不属于的称为非变形菌门。本节将描述四类革兰阴性非变形菌门：#emph[Chlamydia]、螺旋体、CFB 群和浮霉菌门。包括变形菌门和非变形菌门的多样光养细菌群将在本节末尾讨论。

=== 衣原体

#emph[C. trachomatis] 是引起沙眼（一种眼部疾病，常导致失明）的人类病原体。#emph[C. trachomatis] 也引起性传播疾病性病性淋巴肉芽肿（LGV）。该病通常症状轻微，表现为区域淋巴结肿大，或可无症状，但传染性极强，在大学校园常见。

#emph[Chlamydia] 属成员是革兰阴性专性胞内病原体，对细胞防御极具抗性，使其能够通过原体在宿主间快速传播。代谢和繁殖不活跃的原体是胞内细菌的一种类芽孢形式，进入上皮细胞后变为活跃。图 2.31 展示了 #emph[Chlamydia] 的生活史。

#figimg("2.31", [#emph[Chlamydia] 在代谢不活跃的原体进入上皮细胞时开始感染宿主。一旦进入宿主细胞，原体转变为活跃的网状体。网状体繁殖，并在 #emph[Chlamydia] 耗尽宿主细胞全部 ATP 后细胞死亡时释放更多原体], "figures/2.31.jpg", width: 12.0cm)

=== 螺旋体

螺旋体的特征是其长（可达 250 μm）的螺旋形菌体。大多数螺旋体也非常细，这使得在常规明场显微镜下难以检查革兰染色标本。通常改用暗场荧光显微镜。螺旋体也难以甚至不可能培养。它们高度运动，利用轴丝推动自身。轴丝类似于鞭毛，但它缠绕细胞并运行于螺旋体细胞体内的周质空间（外膜与质膜之间）（图 2.32）。

几个螺旋体属包括人类病原体。例如，#emph[Treponema] 属包括 #emph[T. pallidum] 物种，进一步分为四个亚种：#emph[T. pallidum pallidum]、#emph[T. pallidum pertenue]、#emph[T. pallidum carateum] 和 #emph[T. pallidum endemicum]。亚种 #emph[T. pallidum pallidum] 引起称为梅毒的性传播感染，是美国第三常见的性传播细菌感染，仅次于衣原体和淋病。#emph[T. pallidum] 的其他亚种引起皮肤、骨和关节的热带传染病。

#figimg("2.32", [螺旋体通常使用暗场显微镜观察（左）。然而，电子显微镜（上中、下中）提供了其细胞形态的更详细视图。螺旋体内膜和外膜之间发现的鞭毛缠绕细菌，产生用于运动的扭转运动], "figures/2.32.jpg", width: 16.2cm)

另一个螺旋体属 #emph[Borrelia] 包含许多致病物种。#emph[B. burgdorferi] 引起莱姆病，由几个蜱属（尤其是 #emph[Ixodes] 和 #emph[Amblyomma]）传播，常产生靶心状皮疹、发热、疲劳，有时还有使人虚弱的关节炎。#emph[B. recurrens] 引起称为回归热的疾病。

=== 噬纤维菌属、梭杆菌属和拟杆菌属

#emph[Cytophaga]、#emph[Fusobacterium] 和 #emph[Bacteroides] 属的革兰阴性非变形菌门被一起归类为一个门，称为 CFB 群。尽管系统发育上多样，CFB 群细菌在其 DNA 核苷酸序列上有一些相似性。它们是适应厌氧环境（如牙龈、肠道和反刍动物瘤胃组织）的杆状细菌。CFB 细菌是贪婪的发酵者，能够处理瘤胃中的纤维素，从而使反刍动物能够从放牧中获得碳和能量。

#figimg("2.33", [#emph[Bacteroides] 占人类肠道正常菌群的 30%], "figures/2.33.jpg", width: 15.2cm)

#emph[Cytophaga] 是滑行的有动力水生细菌。#emph[Fusobacteria] 栖居人类口腔，可引起严重传染病。CFB 群最大的属是 #emph[Bacteroides]，包括数十种普遍存在于人类大肠的物种，占整个肠道微生物组的约 30%（图 2.33）。一克人类粪便含有高达 1000 亿个#emph[拟杆菌]细胞。大多数#emph[拟杆菌]是互利共生的。它们受益于在肠道中发现的营养，而人类受益于它们防止病原体定植大肠的能力。事实上，当肠道中#emph[拟杆菌]种群减少时——如患者服用抗生素时常发生——肠道成为致病细菌和真菌更有利的环境，可引起继发感染。

只有少数#emph[拟杆菌]物种是致病性的。例如，#emph[B. melaninogenicus] 可在免疫系统减弱的患者中引起伤口感染。

=== 浮霉菌门

浮霉菌门存在于水生环境中，栖息于淡水、咸水和半咸水。浮霉菌门的特殊之处在于通过出芽繁殖，即不是一个母细胞在二分裂过程中分裂为两个相等的子细胞，而是母细胞形成一个芽，芽脱落并作为独立细胞生活。这些所谓的游动细胞有动力且不附着于表面。然而，它们很快分化为固着（不运动）细胞，具有称为固着器的附属物，使其能够附着于水中表面（图 2.34）。只有固着细胞能够繁殖。

#figimg("2.34", [（a）固着浮霉菌具有固着器，使其能够附着于水生环境中的表面。（b）游动细胞有动力且缺乏固着器], "figures/2.34.jpg", width: 10.7cm)

表 2.12 总结了非变形菌门一些最临床相关属的特征。

#tabwrap(table(
  columns: (0.21fr, 0.27fr, 0.52fr,),
  stroke: tstroke,
  inset: (x: 4.2pt, y: 3.4pt),
  align: (left + top),
  table.header(
  table.cell(colspan: 3, stroke: none, inset: (bottom: 3pt))[#align(center)[#tabcap("2.12", [非变形菌纲])]],
  table.cell(fill: c-soft, [#tcell([示例属], size: 8.4pt, head: true)]), table.cell(fill: c-soft, [#tcell([显微形态], size: 8.4pt, head: true)]), table.cell(fill: c-soft, [#tcell([独特特征], size: 8.4pt, head: true)]),
  ),
  table.cell([#tcell([#emph[Chlamydia]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阴性球状或卵圆形细菌], size: 8.4pt, head: false)]), table.cell([#tcell([专性胞内细菌；一些引起衣原体病、沙眼和肺炎], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Bacteroides]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阴性杆菌], size: 8.4pt, head: false)]), table.cell([#tcell([专性厌氧细菌；在人类胃肠道中丰富；通常互利共生，尽管一些物种是机会性病原体], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Cytophaga]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阴性杆菌], size: 8.4pt, head: false)]), table.cell([#tcell([通过滑行运动；生活在土壤或水中；分解纤维素；可在鱼中引起疾病], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Fusobacterium]], size: 8.4pt, head: false)]), table.cell([#tcell([末端尖细的革兰阴性杆菌], size: 8.4pt, head: false)]), table.cell([#tcell([厌氧；形成生物膜；一些物种在人类中引起疾病（牙周炎、溃疡）], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Leptospira]], size: 8.4pt, head: false)]), table.cell([#tcell([螺旋形细菌（螺旋体）；类革兰阴性（暗场显微镜观察更佳）；非常细], size: 8.4pt, head: false)]), table.cell([#tcell([需氧，在浅水水库中丰富；感染啮齿动物和家畜；可经受感染动物尿液传播给人类；可引起严重疾病], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Borrelia]], size: 8.4pt, head: false)]), table.cell([#tcell([类革兰阴性螺旋体；非常细；暗场显微镜观察更佳], size: 8.4pt, head: false)]), table.cell([#tcell([#emph[B. burgdorferi] 引起莱姆病，#emph[B. recurrens] 引起回归热], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Treponema]], size: 8.4pt, head: false)]), table.cell([#tcell([类革兰阴性螺旋体；非常细；暗场显微镜观察更佳], size: 8.4pt, head: false)]), table.cell([#tcell([有动力；不在培养中生长；#emph[T. pallidum]（亚种 #emph[T. pallidum pallidum]）引起梅毒], size: 8.4pt, head: false)]),
))

=== 光养细菌

光养细菌是一大类多样的细菌，并不代表一个分类单元，而是一组利用阳光作为主要能量来源的细菌。该群包含变形菌门和非变形菌门。它们利用太阳能通过光合作用合成 ATP。当它们产生氧气时，进行产氧光合作用。当它们不产生氧气时，进行不产氧光合作用。除一些蓝细菌外，大多数光养细菌进行不产氧光合作用。

一大类光养细菌包括紫色或绿色细菌，它们在细菌叶绿素帮助下进行光合作用，细菌叶绿素是与植物叶绿素相似的绿色、紫色或蓝色色素。其中一些细菌含有不同数量的红色或橙色色素，称为类胡萝卜素。其颜色从橙色到红色到紫色到绿色不等（图 2.35），能够吸收各种波长的光。传统上，这些细菌分为硫细菌和非硫细菌；并进一步按颜色区分。

#figimg("2.35", [紫色和绿色硫细菌利用细菌叶绿素进行光合作用], "figures/2.35.jpg", width: 9.3cm)

硫细菌进行不产氧光合作用，利用亚硫酸盐作为电子供体并释放游离元素硫。非硫细菌利用有机底物（如琥珀酸和苹果酸）作为电子供体。

紫色硫细菌将硫化氢氧化为元素硫和硫酸。它们从细菌叶绿素和类胡萝卜素色素获得紫色。#emph[Chromatium] 属细菌是紫色硫 γ-变形菌纲。这些微生物是严格厌氧菌，生活在水中。它们利用二氧化碳作为唯一碳源，但仅在亚硫酸盐存在下才能生存和生长，亚硫酸盐作为电子供体。自 1950 年代以来，#emph[Chromatium] 一直被用作细菌光合作用研究的模型。#super[9]

绿色硫细菌利用硫化物进行氧化并产生大量绿色细菌叶绿素。#emph[Chlorobium] 属是绿色硫细菌，因产生温室气体甲烷而与气候变化相关。这些细菌利用至少四种叶绿素进行光合作用。其中最普遍的细菌叶绿素储存在称为绿体的特殊囊泡样细胞器中。

紫色非硫细菌类似于紫色硫细菌，只是它们利用氢气而非硫化氢进行氧化。紫色非硫细菌中包括 #emph[Rhodospirillum] 属。这些微生物是兼性厌氧菌，实际呈粉色而非紫色，并能代谢（“固定”）氮。由于具有生产生物塑料和氢燃料的潜力，它们在生物技术领域可能有价值。#super[10]

绿色非硫细菌类似于绿色硫细菌，只是利用硫化物以外的底物进行氧化。#emph[Chloroflexus] 是绿色非硫细菌的例子。在暗处生长时它常呈橙色，但在阳光下生长时变为绿色。它像 #emph[Chlorobium] 一样将细菌叶绿素储存在绿体中，并利用有机亚硫酸盐（低浓度）或分子氢作为电子供体进行不产氧光合作用，因此如果有氧存在，它可以在黑暗中生存。#emph[Chloroflexus] 没有鞭毛但能滑行，像 #emph[Cytophaga] 一样。它在 35 °C 至 70 °C 的宽温度范围内生长，因此可以是嗜热的。

另一大类多样的光养细菌构成蓝细菌门；它们从细胞中所含叶绿素获得蓝绿色（图 2.36）。该群物种进行产氧光合作用，产生百万吨计的气态氧。科学家假设蓝细菌在 10–20 亿年前地球缺氧大气转变为今天富氧环境中发挥了关键作用。#super[11]

#figimg("2.36", [（a）#emph[Microcystis aeruginosa] 是一种常见于淡水环境的蓝细菌。（b）在温暖温度下，#emph[M. aeruginosa] 和其他蓝细菌可迅速繁殖并产生神经毒素，导致对鱼类和其他水生动物有害的水华], "figures/2.36.jpg", width: 16.2cm)

蓝细菌还有其他显著特性。它们适应性惊人，在许多栖息地繁盛，包括海洋和淡水环境、土壤甚至岩石。它们能在宽温度范围生活，甚至在南极的极端温度中。它们可作为单细胞生物或菌落生活，也可呈丝状，形成鞘或生物膜。其中许多能固氮，将分子氮转化为其他细菌、植物和动物可利用的亚硝酸盐和硝酸盐。固氮反应发生在称为异形胞的特化细胞中。

蓝细菌中的光合作用是产氧的，使用与植物和藻类中发现的相同类型叶绿素作为主要光合色素。蓝细菌还使用藻蓝蛋白和蓝细菌肽，两种次光合色素赋予其特有的蓝色。它们位于称为藻胆体的特殊细胞器和称为类囊体的细胞膜折叠中，与植物的光合器非常相似。科学家假设植物起源于祖先真核细胞和祖先光合细菌的内共生。#super[12] 蓝细菌也是生物化学中有趣的研究对象，#super[13] 研究调查其作为生物吸附剂的潜力#super[14] 和人类营养产品。#super[15]

不幸的是，蓝细菌有时会对人类健康产生负面影响。#emph[Microcystis] 等属可形成有害蓝细菌水华，在水体上形成致密浮膜并产生大量毒素，危害野生动物和人类。这些毒素与动物和人类的肝肿瘤及神经系统疾病相关。#super[16]

表 2.13 总结了重要光养细菌的特征。

#tabwrap(table(
  columns: (0.12fr, 0.16fr, 0.25fr, 0.16fr, 0.16fr, 0.16fr,),
  stroke: tstroke,
  inset: (x: 4.2pt, y: 3.4pt),
  align: (left + top),
  table.header(
  table.cell(colspan: 6, stroke: none, inset: (bottom: 3pt))[#align(center)[#tabcap("2.13", [光养细菌])]],
  table.cell(fill: c-soft, [#tcell([门], size: 7.6pt, head: true)]), table.cell(fill: c-soft, [#tcell([纲], size: 7.6pt, head: true)]), table.cell(fill: c-soft, [#tcell([示例属或种], size: 7.6pt, head: true)]), table.cell(fill: c-soft, [#tcell([俗名], size: 7.6pt, head: true)]), table.cell(fill: c-soft, [#tcell([产氧或不产氧], size: 7.6pt, head: true)]), table.cell(fill: c-soft, [#tcell([硫沉积], size: 7.6pt, head: true)]),
  ),
  table.cell([#tcell([蓝细菌门], size: 7.6pt, head: false)]), table.cell([#tcell([蓝藻纲], size: 7.6pt, head: false)]), table.cell([#tcell([#emph[Microcystis aeruginosa]], size: 7.6pt, head: false)]), table.cell([#tcell([蓝绿细菌], size: 7.6pt, head: false)]), table.cell([#tcell([产氧], size: 7.6pt, head: false)]), table.cell([#tcell([无], size: 7.6pt, head: false)]),
  table.cell([#tcell([绿菌门], size: 7.6pt, head: false)]), table.cell([#tcell([绿菌纲], size: 7.6pt, head: false)]), table.cell([#tcell([#emph[Chlorobium]], size: 7.6pt, head: false)]), table.cell([#tcell([绿色硫细菌], size: 7.6pt, head: false)]), table.cell([#tcell([不产氧], size: 7.6pt, head: false)]), table.cell([#tcell([细胞外], size: 7.6pt, head: false)]),
  table.cell([#tcell([绿弯菌门（门）], size: 7.6pt, head: false)]), table.cell([#tcell([绿弯菌纲], size: 7.6pt, head: false)]), table.cell([#tcell([#emph[Chloroflexus]], size: 7.6pt, head: false)]), table.cell([#tcell([绿色非硫细菌], size: 7.6pt, head: false)]), table.cell([#tcell([不产氧], size: 7.6pt, head: false)]), table.cell([#tcell([无], size: 7.6pt, head: false)]),
  table.cell(rowspan: 3, [#tcell([变形菌门], size: 7.6pt, head: false)]), table.cell([#tcell([α-变形菌纲], size: 7.6pt, head: false)]), table.cell([#tcell([#emph[Rhodospirillum]], size: 7.6pt, head: false)]), table.cell([#tcell([紫色非硫细菌], size: 7.6pt, head: false)]), table.cell([#tcell([不产氧], size: 7.6pt, head: false)]), table.cell([#tcell([无], size: 7.6pt, head: false)]),
  table.cell([#tcell([β-变形菌纲], size: 7.6pt, head: false)]), table.cell([#tcell([#emph[Rhodocyclus]], size: 7.6pt, head: false)]), table.cell([#tcell([紫色非硫细菌], size: 7.6pt, head: false)]), table.cell([#tcell([不产氧], size: 7.6pt, head: false)]), table.cell([#tcell([无], size: 7.6pt, head: false)]),
  table.cell([#tcell([γ-变形菌纲], size: 7.6pt, head: false)]), table.cell([#tcell([#emph[Chromatium]], size: 7.6pt, head: false)]), table.cell([#tcell([紫色硫细菌], size: 7.6pt, head: false)]), table.cell([#tcell([不产氧], size: 7.6pt, head: false)]), table.cell([#tcell([细胞内], size: 7.6pt, head: false)]),
))

== 2.6　革兰阳性菌

如果原核生物具有形成细胞壁的多层肽聚糖基质，即被鉴定为革兰阳性。核酸生物化学的进展揭示了可用于分类革兰阳性原核生物的其他特征，即 DNA 中鸟嘌呤与胞嘧啶的比率（G+C）和 16S rRNA 亚基的组成。微生物学家目前识别出两个不同的革兰阳性或弱染色的革兰阳性原核生物群。放线菌纲包括高 G+C 革兰阳性菌，其 DNA 中鸟嘌呤和胞嘧啶核苷酸超过 50%。芽孢杆菌纲包括低 G+C 革兰阳性菌，其 DNA 中鸟嘌呤和胞嘧啶核苷酸少于 50%。

=== 放线菌：高 G+C 革兰阳性菌

放线菌（Actinobacteria）之名来自希腊语#emph[射线]和#emph[小杆]，但放线菌非常多样。其显微外观可从细丝状分支杆菌到球杆菌不等。大多数放线菌生活在土壤中，但有些是水生的。绝大多数是需氧的。该群的一个显著特征是在细胞壁中存在几种不同的肽聚糖。

#emph[Actinomyces] 属在土壤生态中发挥重要作用，一些物种是人类病原体。许多 #emph[Actinomyces] 属栖居人类口腔，是机会性病原体，引起牙周炎（牙龈炎症）和口腔脓肿等传染病。#emph[A. israelii] 物种是厌氧菌，以引起心内膜炎（心脏内衬炎症）而臭名昭著（图 2.37）。

#figimg("2.37", [（a）#emph[Actinomyces israelii]（伪彩扫描电子显微照片 \[SEM\]）具有分支结构。（b）#emph[Corynebacterium diphtheria] 引起致命疾病白喉。注意特征性的栅栏状排列。（c）革兰不定菌 #emph[Gardnerella vaginalis] 在女性中引起细菌性阴道病。该显微照片显示患有阴道病女性的巴氏涂片], "figures/2.37.jpg", width: 16.2cm)

#emph[Mycobacterium] 属的代表是覆盖分枝菌酸外层的杆菌。该蜡质外层保护细菌免受某些抗生素影响，防止它们干燥，并阻止革兰染色试剂渗透（见第 2.2 节）。因此，使用特殊抗酸染色程序显示这些细菌。#emph[Mycobacterium] 属是多种传染病的重要病因。#emph[M. tuberculosis] 是结核病的病原体，该病主要影响肺，但也可感染身体其他部位。据估计，世界人口的三分之一已感染 #emph[M. tuberculosis]，每年发生数百万新感染。#emph[M. tuberculosis] 的治疗具有挑战性，需要患者长期服用联合药物。使治疗更复杂的是该病原体耐多药菌株的发展和传播。

另一种致病物种 #emph[M. leprae] 是汉森病（麻风病）的病因，一种影响外周神经以及皮肤和呼吸道黏膜表面完整性的慢性疾病。痛觉丧失和皮肤病变的存在增加对继发损伤和其他病原体感染的易感性。

#emph[Corynebacterium] 属的细菌细胞壁含二氨基庚二酸，显微镜下常形成#emph[栅栏状]排列，或形似字母 #emph[V] 的成对杆状细胞。细胞可能含异染颗粒，即无机磷酸盐的胞内储存，有助于鉴定 #emph[Corynebacterium]。绝大多数 #emph[Corynebacterium] 属非致病；然而，#emph[C. diphtheria] 是白喉的病原体，一种可致命的疾病，尤其是儿童（图 2.37）。#emph[C. diphtheria] 产生一种毒素，在患者咽喉形成伪膜，引起肿胀、呼吸困难和其他症状，若不治疗可变得严重。

#emph[Bifidobacterium] 属由丝状厌氧菌组成，其中许多常见于胃肠道、阴道和口腔。事实上，#emph[Bifidobacterium] 属构成人类肠道菌群的很大部分，常被用作益生菌和酸奶生产。

#emph[Gardnerella] 属仅含一个物种 #emph[G. vaginalis]。该物种定义为革兰不定，因为其小球杆菌在革兰染色时不显示一致结果（图 2.37）。基于其基因组，它被归入高 G+C 革兰阳性群。#emph[G. vaginalis] 可在女性中引起细菌性阴道病；症状通常轻微甚至不可检测，但可在妊娠期间导致并发症。

表 2.14 总结了放线菌几个重要属的特征。

#tabwrap(table(
  columns: (0.23fr, 0.21fr, 0.56fr,),
  stroke: tstroke,
  inset: (x: 4.2pt, y: 3.4pt),
  align: (left + top),
  table.header(
  table.cell(colspan: 3, stroke: none, inset: (bottom: 3pt))[#align(center)[#tabcap("2.14", [放线菌：高 G+C 革兰阳性])]],
  table.cell(fill: c-soft, [#tcell([示例属], size: 8.4pt, head: true)]), table.cell(fill: c-soft, [#tcell([显微形态], size: 8.4pt, head: true)]), table.cell(fill: c-soft, [#tcell([独特特征], size: 8.4pt, head: true)]),
  ),
  table.cell([#tcell([#emph[Actinomyces]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阳性杆菌；在菌落中显示真菌样丝（菌丝）], size: 8.4pt, head: false)]), table.cell([#tcell([兼性厌氧；在土壤中分解有机物；在人类口腔中可引起牙龈疾病], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Arthrobacter]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阳性杆菌（对数生长期）或球菌（稳定期）], size: 8.4pt, head: false)]), table.cell([#tcell([专性需氧；通过“折断”分裂，形成 #emph[V] 形子细胞对；降解酚，可用于生物修复], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Bifidobacterium]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阳性丝状放线菌], size: 8.4pt, head: false)]), table.cell([#tcell([常见于人类肠道菌群的厌氧菌], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Corynebacterium]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阳性杆菌], size: 8.4pt, head: false)]), table.cell([#tcell([需氧或兼性厌氧；形成栅栏状排列；生长缓慢；培养需要营养丰富的培养基；#emph[C. diphtheriae] 引起白喉], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Frankia]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阳性、真菌样（丝状）杆菌], size: 8.4pt, head: false)]), table.cell([#tcell([固氮细菌；与豆科植物共生], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Gardnerella]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰不定球杆菌], size: 8.4pt, head: false)]), table.cell([#tcell([定植人类阴道，可改变微生物生态，导致阴道病], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Micrococcus]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阳性球菌，形成微小簇], size: 8.4pt, head: false)]), table.cell([#tcell([普遍存在于环境和人体皮肤；氧化酶阳性（与形态相似的#emph[金黄色葡萄球菌]相反）；一些是机会性病原体], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Mycobacterium]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阳性抗酸杆菌], size: 8.4pt, head: false)]), table.cell([#tcell([生长缓慢、需氧、耐干燥和吞噬；覆盖由分枝菌酸组成的蜡质外层；#emph[M. tuberculosis] 引起结核病；#emph[M. leprae] 引起麻风病], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Nocardia]], size: 8.4pt, head: false)]), table.cell([#tcell([弱革兰阳性杆菌；形成抗酸分支], size: 8.4pt, head: false)]), table.cell([#tcell([可定植人类牙龈；可引起严重肺炎和皮肤炎症], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Propionibacterium]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阳性杆菌], size: 8.4pt, head: false)]), table.cell([#tcell([耐氧厌氧菌；生长缓慢；#emph[P. acnes] 在人类皮脂腺中繁殖，可引起或促进痤疮], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Rhodococcus]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阳性杆菌], size: 8.4pt, head: false)]), table.cell([#tcell([严格需氧；工业上用于污染物生物降解；#emph[R. fascians] 是植物病原体，#emph[R. equi] 引起驹肺炎], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Streptomyces]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阳性、真菌样（丝状）杆菌], size: 8.4pt, head: false)]), table.cell([#tcell([非常多样的属（\>500 种）；需氧、产芽孢细菌；土壤中的清道夫、分解者（赋予土壤泥土气味）；制药工业中用作抗生素生产者（超过三分之二的临床有用抗生素）], size: 8.4pt, head: false)]),
))

=== 低 G+C 革兰阳性菌

低 G+C 革兰阳性菌的 DNA 中鸟嘌呤和胞嘧啶少于 50%，该群包括许多致病性细菌属。

==== 梭菌纲

低 G+C 革兰阳性菌中一大而多样的纲是梭菌纲。该纲研究最充分的属是 #emph[Clostridium]。这些杆状细菌通常为专性厌氧菌，产生芽孢，可见于富含有机营养的土壤和水生沉积物等厌氧生境。芽孢可存活多年。

#figimg("2.38", [#emph[艰难梭菌]，一种革兰阳性杆状细菌，引起严重结肠炎和腹泻，常在正常肠道菌群被抗生素清除后发生], "figures/2.38.jpg", width: 16.2cm)

#emph[Clostridium] 属产生的蛋白毒素种类比任何其他细菌属都多，几个物种是人类病原体。#emph[C. perfringens] 是美国第三常见的食物中毒病因，也是更严重疾病气性坏疽的病原体。当 #emph[C. perfringens] 芽孢进入伤口并萌发，成为有活力的细菌细胞并产生可引起组织坏死（死亡）的毒素时，即发生气性坏疽。引起破伤风的 #emph[C. tetani] 产生神经毒素，能够进入神经元，行进至中枢神经系统区域，在那里阻断参与肌肉收缩的神经冲动抑制，引起危及生命的痉挛性瘫痪。#emph[C. botulinum] 产生肉毒神经毒素，已知最致命的生物毒素。肉毒毒素是罕见但常致命的肉毒中毒病例的原因。毒素阻断神经肌肉接头乙酰胆碱释放，引起弛缓性麻痹。在极低浓度下，肉毒毒素已被用于治疗人类肌肉病变，以及用于消除皱纹的美容操作。#emph[C. difficile] 是医院获得性感染的常见来源（图 2.38），可导致严重甚至致命的结肠炎（大肠炎症）病例。感染常发生于免疫抑制或正在接受改变胃肠道正常菌群抗生素治疗的患者。

==== 乳杆菌目

乳杆菌目包括低 G+C 革兰阳性菌，包含 #emph[Lactobacillus]、#emph[Leuconostoc]、#emph[Enterococcus] 和 #emph[Streptococcus] 属的杆菌和球菌。后三个属的细菌通常呈球形或卵圆形，常形成链。

#emph[Streptococcus] 之名来自希腊语#emph[扭链]，在人类中负责多种传染病。该属物种常称为链球菌，通常按称为 Lancefield 群的血清型及其在血琼脂上生长时裂解红细胞的能力分类。

#figimg("2.39", [（a）#emph[Streptococcus pyogenes] 的革兰染色标本显示该生物形态特征性的球菌链。（b）血琼脂上的 #emph[S. pyogenes] 显示特征性红细胞裂解，表现为菌落周围的透明晕圈], "figures/2.39.jpg", width: 16.2cm)

#emph[S. pyogenes] 属于 Lancefield A 群 β-溶血性#emph[链球菌]。该物种被认为是化脓性病原体，因为其引起的感染伴有脓产生（图 2.39）。#emph[S. pyogenes] 是细菌性咽炎（链球菌性咽炎）最常见的原因；它也是各种皮肤感染的重要原因，这些感染可相对轻微（如脓疱疮）或危及生命（如坏死性筋膜炎，又称食肉病）。

非化脓性（即与脓产生无关的）链球菌是一组链球菌物种，它们不是一个分类单元，而是因为栖居人类口腔而被归在一起。非化脓性链球菌不属于任何 Lancefield 群。大多数是共生菌，但少数如 #emph[S. mutans] 与龋齿发展相关。

#emph[S. pneumoniae]（通常称为肺炎球菌）是一种也不属于任何 Lancefield 群的#emph[链球菌]物种。#emph[S. pneumoniae] 细胞显微镜下呈双球菌（成对细胞），而非大多数链球菌典型的长链。自 19 世纪以来科学家就知道 #emph[S. pneumoniae] 引起肺炎和其他呼吸道感染。然而，该菌还可引起广泛的其他疾病，包括脑膜炎、败血症、骨髓炎和心内膜炎，尤其是新生儿、老年人和免疫缺陷患者。

==== 芽孢杆菌纲

芽孢杆菌纲之名暗示它由杆状细菌组成，但它是一个形态多样的纲，包括杆状和球状属。该纲的许多属中有两个在临床上非常重要：#emph[Bacillus] 和 #emph[Staphylococcus]。

#emph[Bacillus] 属细菌呈杆状，能产生芽孢。它们包括需氧或兼性厌氧菌。许多 #emph[Bacillus] 属用于各种工业，包括生产抗生素（如 barnase）、酶（如 α-淀粉酶、BamH1 限制性内切酶）和洗涤剂（如枯草杆菌蛋白酶）。

两个值得注意的病原体属于 #emph[Bacillus] 属。#emph[B. anthracis] 是引起炭疽的病原体，一种影响野生动物和家畜的严重疾病，可从受感染动物传播给人类。炭疽在人类中表现为皮肤炭黑色溃疡、严重小肠结肠炎、肺炎和肿胀引起的脑损伤。如不治疗，炭疽致命。#emph[B. cereus] 是一种密切相关的物种，是可引起食物中毒的病原体。它是形成链的杆状物种。在血琼脂上培养时菌落呈乳白色、形状不规则（图 2.40）。另一个重要物种是 #emph[B. thuringiensis]。该细菌产生许多用作杀虫剂的物质，因为它们对昆虫有毒。

#figimg("2.40", [（a）在该革兰染色标本中，形成链的紫色杆状细胞是革兰阳性菌#emph[蜡样芽孢杆菌]。小的粉色细胞是革兰阴性菌#emph[大肠埃希菌]。（b）在该培养中，#emph[B. cereus] 的白色菌落已在绵羊血琼脂上生长], "figures/2.40.jpg", width: 16.2cm)

#figimg("2.41", [#emph[金黄色葡萄球菌]的该 SEM 图示典型的葡萄状细胞簇], "figures/2.41.jpg", width: 16.2cm)

#emph[Staphylococcus] 属也属于芽孢杆菌纲，尽管其形状是球菌而非杆菌。#emph[Staphylococcus] 之名来自希腊语#emph[葡萄串]，描述其在培养中的显微外观（图 2.41）。#emph[Staphylococcus] 属是兼性厌氧、嗜盐且无动力的。该属研究最充分的两个物种是 #emph[S. epidermidis] 和 #emph[S. aureus]。

主要生境为人体皮肤的 #emph[S. epidermidis] 被认为对免疫系统健康的人非致病，但在免疫缺陷患者中，它可引起皮肤伤口和假体（如人工关节、心脏瓣膜）感染。#emph[S. epidermidis] 也是与静脉导管相关感染的重要原因。这使其成为医院环境中的危险病原体，因为许多患者可能免疫功能低下。

#emph[S. aureus] 菌株在人类中引起广泛各种感染，包括产生疖、痈、蜂窝织炎或脓疱疮的皮肤感染。某些 #emph[S. aureus] 菌株产生称为肠毒素的物质，可引起严重肠炎，常称葡萄球菌食物中毒。一些 #emph[S. aureus] 菌株产生导致中毒性休克综合征的毒素，可导致心血管衰竭和死亡。

许多 #emph[S. aureus] 菌株已对抗生素产生耐药。一些耐药菌株被指定为耐甲氧西林#emph[金黄色葡萄球菌]（MRSA）和耐万古霉素#emph[金黄色葡萄球菌]（VRSA）。这些菌株是最难治疗的，因为它们对几乎所有可用抗生素表现耐药，而不仅是甲氧西林和万古霉素。由于难以用抗生素治疗，感染可致命。MRSA 和 VRSA 也具有传染性，在医院、养老院、透析设施以及其他有大量老年人、卧床和/或免疫功能低下患者的地方构成严重威胁。

==== 支原体

尽管 #emph[Mycoplasma] 属没有细胞壁，因此不被革兰染色试剂染色，但该属仍被归入低 G+C 革兰阳性菌。#emph[Mycoplasma] 属包括 100 多种，具有几个独特特征。它们是非常小的细胞，一些直径约 0.2 μm，比一些大病毒还小。它们没有细胞壁，因此呈多形性，意味着可呈现多种形状，甚至可类似非常小的动物细胞。由于缺乏特征性形状，它们可能难以识别。一个物种 #emph[M. pneumoniae] 引起称为“行走性肺炎”或“非典型肺炎”的轻型肺炎。这种肺炎通常比由其他细菌或病毒引起的类型轻。

表 2.15 总结了低 G+C 革兰阳性菌显著属的特征。

#tabwrap(table(
  columns: (0.22fr, 0.25fr, 0.53fr,),
  stroke: tstroke,
  inset: (x: 4.2pt, y: 3.4pt),
  align: (left + top),
  table.header(
  table.cell(colspan: 3, stroke: none, inset: (bottom: 3pt))[#align(center)[#tabcap("2.15", [芽孢杆菌纲：低 G+C 革兰阳性菌])]],
  table.cell(fill: c-soft, [#tcell([示例属], size: 8.4pt, head: true)]), table.cell(fill: c-soft, [#tcell([显微形态], size: 8.4pt, head: true)]), table.cell(fill: c-soft, [#tcell([独特特征], size: 8.4pt, head: true)]),
  ),
  table.cell([#tcell([#emph[Bacillus]], size: 8.4pt, head: false)]), table.cell([#tcell([大型革兰阳性杆菌], size: 8.4pt, head: false)]), table.cell([#tcell([需氧或兼性厌氧；形成芽孢；#emph[B. anthracis] 在牛和人类中引起炭疽，#emph[B. cereus] 可引起食物中毒], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Clostridium]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阳性杆菌], size: 8.4pt, head: false)]), table.cell([#tcell([严格厌氧；形成芽孢；所有已知物种均致病，引起破伤风、气性坏疽、肉毒中毒和结肠炎], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Enterococcus]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阳性球菌；在培养中形成显微镜下成对（类似#emph[肺炎链球菌]）], size: 8.4pt, head: false)]), table.cell([#tcell([耐氧厌氧菌，在人类肠道丰富，可在医院环境中引起尿路和其他感染], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Lactobacillus]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阳性杆菌], size: 8.4pt, head: false)]), table.cell([#tcell([兼性厌氧；将糖发酵为乳酸；阴道菌群的一部分；用作益生菌], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Leuconostoc]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阳性球菌；在培养中可形成显微镜下链], size: 8.4pt, head: false)]), table.cell([#tcell([发酵菌，食品工业用于生产酸菜和开菲尔], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Mycoplasma]], size: 8.4pt, head: false)]), table.cell([#tcell([最小的细菌；电子显微镜下呈多形性], size: 8.4pt, head: false)]), table.cell([#tcell([无细胞壁；因其基因组归为低 G+C 革兰阳性菌；#emph[M. pneumoniae] 引起“行走性”肺炎], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Staphylococcus]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阳性球菌；在培养中形成类似葡萄串的显微簇], size: 8.4pt, head: false)]), table.cell([#tcell([耐受高盐浓度；兼性厌氧；产生过氧化氢酶；#emph[S. aureus] 还可产生凝固酶和导致局部（皮肤）及全身感染的毒素], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Streptococcus]], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阳性球菌；在培养中形成链或成对], size: 8.4pt, head: false)]), table.cell([#tcell([多样的属；根据共享某些抗原分组；一些物种引起溶血并可产生导致人类局部（咽喉）和全身疾病的毒素], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Ureaplasma]], size: 8.4pt, head: false)]), table.cell([#tcell([类似于 #emph[Mycoplasma]], size: 8.4pt, head: false)]), table.cell([#tcell([人类阴道和下尿路菌群的一部分；可引起炎症，有时导致内部瘢痕和不育], size: 8.4pt, head: false)]),
))

== 2.7　单细胞真核寄生虫

#figimg("2.42", [#emph[M. tuberculosis] 在 Löwenstein-Jensen（LJ）琼脂上生长为独特的菌落], "figures/2.42.jpg", width: 16.2cm)

真核微生物是一个极其多样的群，包括具有广泛生活史、形态特化和营养需求的物种（表 2.16）。尽管病毒和细菌引起的疾病多于显微真核生物，但这些真核生物负责一些具有重大公共卫生重要性的疾病。原生生物寄生虫#emph[贾第虫]引起腹泻病（贾第虫病），易通过受污染供水传播。在美国，#emph[贾第虫]是最常见的人类肠道寄生虫（图 2.44）。即使在发达国家，这些蠕虫也是影响人类和家畜的显著寄生虫。真菌病原体较少，但它们也是重要的疾病原因。同时，真菌在产生青霉素等抗菌物质方面也很重要。

#figimg("2.43", [癣表现为隆起的环，在棕色或黑色皮肤上呈灰色或棕色（a），在较浅皮肤上呈红色（b）], "figures/2.43.png", width: 15.6cm)

本节将考察原生生物、蠕虫和真菌的特征，同时考虑其在引起疾病中的作用。

#figimg("2.44", [（a）扫描电子显微照片显示沙鼠肠道中许多处于滋养体（摄食阶段）的#emph[贾第虫]寄生虫。（b）#emph[G. lamblia] 单个滋养体，此处为扫描电子显微照片。这种水媒原生生物摄入后引起严重腹泻], "figures/2.44.jpg", width: 15.2cm)

=== 原生生物的特征

原虫栖息于水生和陆生等多种生境。许多是自由生活的，而另一些是寄生的，在宿主内完成生活史并可能引起疾病。还有有益共生体为宿主提供代谢服务。在其生活史的摄食和生长阶段，它们称为滋养体；这些以细菌等小型颗粒食物源为食。虽然某些类型原虫仅以滋养体形式存在，但另一些在环境条件对滋养体过于严酷时，可从滋养体发育为有囊壁的包囊阶段。包囊是具保护壁的细胞，滋养体变为包囊的过程称为成囊。当条件变得更有利时，这些包囊受环境线索触发，通过脱囊再次变为活跃。

一个能够成囊的原虫属是 #emph[Eimeria]，包括一些人类和动物病原体。图 2.45 展示了 #emph[Eimeria] 的生活史。

#figimg("2.45", [在 #emph[Eimeria] 的有性/无性生活史中，卵囊（插图）随粪便排出，被新宿主摄入时可引起疾病], "figures/2.45.jpg", width: 13.7cm)

原虫具有多种繁殖机制。一些原虫无性繁殖，另一些有性繁殖；还有一些能够进行有性和无性繁殖。在原虫中，无性繁殖通过二分裂、出芽或裂体生殖发生。在裂体生殖中，细胞核在细胞分裂为许多较小细胞之前分裂多次。裂体生殖的产物称为裂殖子，储存在称为裂殖体的结构中。原虫也可有性繁殖，增加遗传多样性并可导致复杂生活史。原虫可产生单倍体配子，通过配子融合结合。然而，它们也可通过称为接合的过程连接交换 DNA 来交换遗传物质。这与细菌中发生的接合不同。原生生物接合一词指两个不同交配型细胞之间真正的真核有性生殖形式。见于纤毛虫，一个原虫群。

所有原虫都有质膜（plasmalemma），一些在膜内侧有蛋白带增加刚性，形成称为表膜的结构。一些原生生物（包括原虫）在膜下具有不同的细胞质层。在这些原生生物中，外部凝胶层（含肌动蛋白微丝）称为外质。该层内部是称为内质的溶胶（流体）细胞质区域。这些结构促成一些原虫复杂的细胞形状，而其他（如变形虫）形状更灵活（图 2.46）。

不同原虫群具有特化的摄食结构。它们可能具有通过吞噬摄取食物的特化结构（称为胞口），以及排泄废物的特化结构（称为胞肛）。通向胞口的口沟衬有毛状纤毛以扫入食物颗粒。原虫是异养的。全动物营养型原虫通过吞噬摄入整个食物颗粒。腐生营养型摄入小的可溶性食物分子。

许多原生生物有由微管构成的鞭状鞭毛或毛状纤毛，可用于运动（图 2.46）。其他原生生物利用称为伪足（“假足”）的细胞质延伸将细胞附着于表面；然后让细胞质流入延伸部，从而向前移动自身。

原虫具有各种独特细胞器，有时缺乏其他细胞中发现的细胞器。一些具有伸缩泡，可用于将水移出细胞进行渗透调节（盐水平衡）的细胞器（图 2.46）。寄生虫中线粒体可能缺失，或可改变为动基体（修饰的线粒体）或氢化酶体。

#figimg("2.46", [（a）#emph[Paramecium] 属具有称为纤毛的毛状附属物用于运动。（b）#emph[Amoeba] 属利用叶状伪足将细胞锚定于固体表面并向前拉。（c）#emph[Euglena] 属利用称为鞭毛的鞭状结构推动细胞], "figures/2.46.jpg", width: 16.2cm)

表 2.16 列出了真核超群及一些例子。

#tabwrap(table(
  columns: (0.06fr, 0.13fr, 0.21fr, 0.35fr, 0.25fr,),
  stroke: tstroke,
  inset: (x: 4.2pt, y: 3.4pt),
  align: (left + top),
  table.header(
  table.cell(colspan: 5, stroke: none, inset: (bottom: 3pt))[#align(center)[#tabcap("2.16", [真核生物超群及一些例子])]],
  table.cell(fill: c-soft, [#tcell([超群], size: 7.6pt, head: true)]), table.cell(fill: c-soft, [#tcell([亚群], size: 7.6pt, head: true)]), table.cell(fill: c-soft, [#tcell([鉴别特征], size: 7.6pt, head: true)]), table.cell(fill: c-soft, [#tcell([示例], size: 7.6pt, head: true)]), table.cell(fill: c-soft, [#tcell([临床注记], size: 7.6pt, head: true)]),
  ),
  table.cell(rowspan: 5, [#tcell([古虫界], size: 7.6pt, head: false)]), table.cell([#tcell([Fornicata], size: 7.6pt, head: false)]), table.cell([#tcell([形成包囊#linebreak()一对相等细胞核#linebreak()无线粒体#linebreak()常寄生#linebreak()四根游离鞭毛], size: 7.6pt, head: false)]), table.cell([#tcell([#emph[Giardia lamblia]], size: 7.6pt, head: false)]), table.cell([#tcell([贾第虫病], size: 7.6pt, head: false)]),
  table.cell([#tcell([副基体类], size: 7.6pt, head: false)]), table.cell([#tcell([无线粒体#linebreak()四根游离鞭毛#linebreak()一根附着鞭毛#linebreak()无包囊#linebreak()寄生或共生#linebreak()基体#linebreak()动基体], size: 7.6pt, head: false)]), table.cell([#tcell([#emph[Trichomonas]], size: 7.6pt, head: false)]), table.cell([#tcell([滴虫病], size: 7.6pt, head: false)]),
  table.cell(rowspan: 3, [#tcell([裸藻类], size: 7.6pt, head: false)]), table.cell(rowspan: 3, [#tcell([光合或异养#linebreak()鞭毛], size: 7.6pt, head: false)]), table.cell([#tcell([#emph[Euglena]], size: 7.6pt, head: false)]), table.cell([#tcell([不适用], size: 7.6pt, head: false)]),
  table.cell([#tcell([#emph[Trypanosoma]], size: 7.6pt, head: false)]), table.cell([#tcell([非洲睡眠病、恰加斯病], size: 7.6pt, head: false)]),
  table.cell([#tcell([#emph[Leishmania]], size: 7.6pt, head: false)]), table.cell([#tcell([利什曼病], size: 7.6pt, head: false)]),
  table.cell(rowspan: 11, [#tcell([囊泡虫类], size: 7.6pt, head: false)]), table.cell(rowspan: 3, [#tcell([甲藻], size: 7.6pt, head: false)]), table.cell(rowspan: 3, [#tcell([纤维素鞘#linebreak()两根不同鞭毛], size: 7.6pt, head: false)]), table.cell([#tcell([#emph[Gonyaulax]], size: 7.6pt, head: false)]), table.cell([#tcell([赤潮], size: 7.6pt, head: false)]),
  table.cell([#tcell([#emph[Alexandrium]], size: 7.6pt, head: false)]), table.cell([#tcell([麻痹性贝类中毒], size: 7.6pt, head: false)]),
  table.cell([#tcell([#emph[Pfiesteria]], size: 7.6pt, head: false)]), table.cell([#tcell([有害藻华], size: 7.6pt, head: false)]),
  table.cell(rowspan: 4, [#tcell([顶复门], size: 7.6pt, head: false)]), table.cell(rowspan: 4, [#tcell([胞内寄生虫#linebreak()顶端细胞器], size: 7.6pt, head: false)]), table.cell([#tcell([#emph[Plasmodium]], size: 7.6pt, head: false)]), table.cell([#tcell([疟疾], size: 7.6pt, head: false)]),
  table.cell([#tcell([#emph[Cryptosporidium]], size: 7.6pt, head: false)]), table.cell([#tcell([隐孢子虫病], size: 7.6pt, head: false)]),
  table.cell([#tcell([#emph[Theileria (Babesia)]], size: 7.6pt, head: false)]), table.cell([#tcell([巴贝虫病], size: 7.6pt, head: false)]),
  table.cell([#tcell([#emph[Toxoplasma]], size: 7.6pt, head: false)]), table.cell([#tcell([弓形虫病], size: 7.6pt, head: false)]),
  table.cell(rowspan: 3, [#tcell([纤毛虫], size: 7.6pt, head: false)]), table.cell(rowspan: 3, [#tcell([纤毛], size: 7.6pt, head: false)]), table.cell([#tcell([#emph[Balantidium]], size: 7.6pt, head: false)]), table.cell([#tcell([小袋纤毛虫病], size: 7.6pt, head: false)]),
  table.cell([#tcell([#emph[Paramecium]], size: 7.6pt, head: false)]), table.cell([#tcell([不适用], size: 7.6pt, head: false)]),
  table.cell([#tcell([#emph[Stentor]], size: 7.6pt, head: false)]), table.cell([#tcell([不适用], size: 7.6pt, head: false)]),
  table.cell([#tcell([卵菌/霜霉纲], size: 7.6pt, head: false)]), table.cell([#tcell([“水霉”#linebreak()一般二倍体#linebreak()纤维素细胞壁], size: 7.6pt, head: false)]), table.cell([#tcell([#emph[Phytophthora]], size: 7.6pt, head: false)]), table.cell([#tcell([作物病害], size: 7.6pt, head: false)]),
  table.cell(rowspan: 4, [#tcell([丝足虫界], size: 7.6pt, head: false)]), table.cell([#tcell([有孔虫], size: 7.6pt, head: false)]), table.cell([#tcell([变形虫样#linebreak()丝状伪足#linebreak()碳酸钙壳], size: 7.6pt, head: false)]), table.cell([#tcell([#emph[Astrolonche]], size: 7.6pt, head: false)]), table.cell([#tcell([不适用], size: 7.6pt, head: false)]),
  table.cell([#tcell([放射虫], size: 7.6pt, head: false)]), table.cell([#tcell([变形虫样#linebreak()丝状伪足#linebreak()硅质壳], size: 7.6pt, head: false)]), table.cell([#tcell([#emph[Actinomma]], size: 7.6pt, head: false)]), table.cell([#tcell([不适用], size: 7.6pt, head: false)]),
  table.cell(rowspan: 2, [#tcell([丝足虫门], size: 7.6pt, head: false)]), table.cell(rowspan: 2, [#tcell([变形虫样#linebreak()丝状伪足#linebreak()复杂壳#linebreak()寄生形式], size: 7.6pt, head: false)]), table.cell([#tcell([#emph[Spongospora subterranea]], size: 7.6pt, head: false)]), table.cell([#tcell([粉痂病（马铃薯病害）], size: 7.6pt, head: false)]),
  table.cell([#tcell([#emph[Plasmodiophora brassicae]], size: 7.6pt, head: false)]), table.cell([#tcell([十字花科根肿病], size: 7.6pt, head: false)]),
  table.cell(rowspan: 4, [#tcell([原始色素体生物], size: 7.6pt, head: false)]), table.cell(rowspan: 2, [#tcell([红藻], size: 7.6pt, head: false)]), table.cell(rowspan: 2, [#tcell([叶绿素 #emph[a]#linebreak()藻红蛋白#linebreak()藻蓝蛋白#linebreak()红藻淀粉#linebreak()细胞壁琼脂], size: 7.6pt, head: false)]), table.cell([#tcell([#emph[Gelidium]], size: 7.6pt, head: false)]), table.cell([#tcell([琼脂来源], size: 7.6pt, head: false)]),
  table.cell([#tcell([#emph[Gracilaria]], size: 7.6pt, head: false)]), table.cell([#tcell([琼脂来源], size: 7.6pt, head: false)]),
  table.cell(rowspan: 2, [#tcell([绿藻], size: 7.6pt, head: false)]), table.cell(rowspan: 2, [#tcell([叶绿素 #emph[a]#linebreak()叶绿素 #emph[b]#linebreak()纤维素细胞壁#linebreak()淀粉储存], size: 7.6pt, head: false)]), table.cell([#tcell([#emph[Acetabularia]], size: 7.6pt, head: false)]), table.cell([#tcell([不适用], size: 7.6pt, head: false)]),
  table.cell([#tcell([#emph[Ulva]], size: 7.6pt, head: false)]), table.cell([#tcell([不适用], size: 7.6pt, head: false)]),
  table.cell(rowspan: 4, [#tcell([变形虫门], size: 7.6pt, head: false)]), table.cell([#tcell([黏菌], size: 7.6pt, head: false)]), table.cell([#tcell([原质团和细胞形式], size: 7.6pt, head: false)]), table.cell([#tcell([#emph[Dictyostelium]], size: 7.6pt, head: false)]), table.cell([#tcell([不适用], size: 7.6pt, head: false)]),
  table.cell(rowspan: 3, [#tcell([内阿米巴], size: 7.6pt, head: false)]), table.cell(rowspan: 3, [#tcell([滋养体#linebreak()形成包囊], size: 7.6pt, head: false)]), table.cell([#tcell([#emph[Entamoeba]], size: 7.6pt, head: false)]), table.cell([#tcell([阿米巴病], size: 7.6pt, head: false)]),
  table.cell([#tcell([#emph[Naegleria]], size: 7.6pt, head: false)]), table.cell([#tcell([原发性阿米巴脑膜脑炎], size: 7.6pt, head: false)]),
  table.cell([#tcell([#emph[Acanthamoeba]], size: 7.6pt, head: false)]), table.cell([#tcell([角膜炎、肉芽肿性阿米巴脑炎], size: 7.6pt, head: false)]),
  table.cell(rowspan: 7, [#tcell([后鞭毛生物], size: 7.6pt, head: false)]), table.cell(rowspan: 4, [#tcell([真菌], size: 7.6pt, head: false)]), table.cell(rowspan: 4, [#tcell([几丁质细胞壁#linebreak()单细胞或多细胞#linebreak()常有菌丝], size: 7.6pt, head: false)]), table.cell([#tcell([接合菌纲], size: 7.6pt, head: false)]), table.cell([#tcell([接合菌病], size: 7.6pt, head: false)]),
  table.cell([#tcell([子囊菌纲], size: 7.6pt, head: false)]), table.cell([#tcell([念珠菌病], size: 7.6pt, head: false)]),
  table.cell([#tcell([担子菌纲], size: 7.6pt, head: false)]), table.cell([#tcell([隐球菌病], size: 7.6pt, head: false)]),
  table.cell([#tcell([微孢子虫], size: 7.6pt, head: false)]), table.cell([#tcell([微孢子虫病], size: 7.6pt, head: false)]),
  table.cell(rowspan: 3, [#tcell([动物], size: 7.6pt, head: false)]), table.cell(rowspan: 3, [#tcell([多细胞异养生物#linebreak()无细胞壁], size: 7.6pt, head: false)]), table.cell([#tcell([线虫], size: 7.6pt, head: false)]), table.cell([#tcell([旋毛虫病；钩虫和蛲虫感染], size: 7.6pt, head: false)]),
  table.cell([#tcell([吸虫], size: 7.6pt, head: false)]), table.cell([#tcell([血吸虫病], size: 7.6pt, head: false)]),
  table.cell([#tcell([绦虫], size: 7.6pt, head: false)]), table.cell([#tcell([绦虫感染], size: 7.6pt, head: false)]),
))

==== 变形虫门

变形虫门超级群包括利用变形运动的原虫。肌动蛋白微丝产生伪足，其余原生质流入其中，从而移动生物。#emph[Entamoeba] 属包括共生或寄生物种，包括医学重要的 #emph[E. histolytica]，经粪便中的包囊传播，是阿米巴痢疾的主要原因。该群中对人类致病的另一成员是 #emph[Acanthamoeba]，可引起角膜炎（角膜炎症）和失明。臭名昭著的“食脑阿米巴”#emph[Naegleria fowleri] 被认为是变形虫门的远亲，归类于 Percolozoa 门。

真黏菌纲是一类不寻常的生物，称为黏菌，以前曾被归类为动物、真菌和植物（图 2.47）。黏菌可分为两类：细胞黏菌和原质团黏菌。细胞黏菌以单个变形细胞存在，周期性地聚集为可移动的蛞蝓体。聚集体随后形成产生单倍体孢子的子实体。原质团黏菌以大型多核变形细胞存在，形成生殖柄产生孢子，孢子分裂为配子。一种细胞黏菌 #emph[Dictyostelium discoideum] 一直是理解细胞分化的重要研究生物，因为它具有单细胞和多细胞生活阶段，在多细胞形式中细胞显示出一定程度的分化。图 2.48 和图 2.49 分别展示细胞黏菌和原质团黏菌的生活史。

#figimg("2.47", [（a）细胞黏菌 #emph[Dictyostelium discoideum] 可在培养皿中的琼脂上生长。在该图中，单个变形细胞（可见为小球体）正汇集成聚集体，并开始在图像右上角升起。原始多细胞聚集体由各自具有自己细胞核的单个细胞组成。（b）#emph[Fuligo septica] 是一种原质团黏菌。这种颜色鲜艳的生物由一个含许多细胞核的大细胞组成], "figures/2.47.jpg", width: 16.2cm)

#figimg("2.48", [细胞黏菌 #emph[Dictyostelium discoideum] 的生活史主要涉及单个变形虫，但包括由单核合子（两个单个变形细胞融合的结果）形成的多核原质团。原质团能够移动并形成产生单倍体孢子的子实体], "figures/2.48.jpg", width: 11.5cm)

#figimg("2.49", [原质团黏菌以大型多核变形细胞存在，形成生殖柄产生孢子，孢子分裂为配子], "figures/2.49.jpg", width: 11.4cm)

==== 囊泡虫类

囊泡虫类超级群因其成员质体起源相似而联合在一起，包括顶复门、纤毛虫、硅藻和甲藻等群。顶复门是胞内或胞外寄生虫，在细胞一端具有顶复合体。顶复合体是细胞器、液泡和微管的集中，使寄生虫能够进入宿主细胞（图 2.50）。顶复门具有复杂生活史，包括感染性子孢子通过裂体生殖产生许多裂殖子（见图 2.45 的例子）。许多能够感染从昆虫到家畜到人类的多种动物细胞，其生活史常依赖多个宿主之间的传播。#emph[Plasmodium] 属是该群的一个例子。

#figimg("2.50", [（a）顶复门是寄生性原生生物。它们具有特征性顶复合体，使其能够感染宿主细胞。（b）#emph[Plasmodium] 子孢子的彩色电子显微镜图像], "figures/2.50.jpg", width: 16.2cm)

其他顶复门也具有医学重要性。#emph[Cryptosporidium parvum] 引起肠道症状，当包囊污染饮用水时可引起流行性腹泻。由蜱 #emph[Ixodes scapularis] 传播的 #emph[Theileria (Babesia) microti] 引起可致命的反复发热，并正成为美国常见的输血传播病原体（#emph[Theileria] 和 #emph[Babesia] 是密切相关的属，关于最佳分类存在一些争议）。最后，#emph[Toxoplasma gondii] 引起弓形虫病，可从猫粪、未洗的水果和蔬菜或未煮熟肉类传播。由于弓形虫病可与严重出生缺陷相关，孕妇需要了解这一风险，并在接触可能感染猫的粪便时谨慎。一项全国调查发现美国有弓形虫病抗体（因而可能当前有潜伏感染）的个体频率为 11%。其他国家的比率高得多，包括一些发达国家。#super[17] 还有证据和大量理论推测该寄生虫可能负责改变感染人类的行为和人格特征。#super[18]

#figimg("2.51", [该纤毛虫 #emph[Balantidium coli] 标本为从灵长类肠道分离的滋养体形式。#emph[B. coli] 是唯一能寄生于人类的纤毛虫], "figures/2.51.jpg", width: 15.2cm)

纤毛虫（Ciliaphora）也属于囊泡虫类，是一个庞大且非常多样的群，特征为细胞表面存在纤毛。尽管纤毛可用于运动，但它们也常用于摄食，一些形式不运动。#emph[Balantidium coli]（图 2.51）是唯一通过引起肠道疾病影响人类的寄生纤毛虫，尽管除免疫低下者（免疫系统减弱者）外很少引起严重医学问题。也许最熟悉的纤毛虫是 #emph[Paramecium]，一种有动力生物，具有清晰可见的胞口和胞肛，常在生物学实验室研究（图 2.52）。另一种纤毛虫 #emph[Stentor] 是固着的，利用纤毛摄食（图 2.53）。一般来说，这些生物具有二倍体、体细胞性的小核，用于通过接合进行有性生殖。它们还具有来源于小核的大核；大核变为多倍体（多套重复染色体），并具有缩减的代谢基因集。

#figimg("2.52", [#emph[Paramecium] 具有原始口（称为口沟）摄食，以及肛门孔排泄。伸缩泡使生物能够排出多余水分。纤毛使生物能够运动], "figures/2.52.jpg", width: 16.2cm)

#figimg("2.53", [#emph[Stentor roeselie] 的该微分干涉对比显微照片（放大倍数：×65）显示围绕胞口结构边缘存在纤毛；纤毛移动食物颗粒], "figures/2.53.jpg", width: 9.7cm)

纤毛虫能够通过接合繁殖，两个细胞相互附着。在每个细胞中，二倍体小核进行减数分裂，各产生八个单倍体核。然后，除一个单倍体小核外其余小核及大核解体；剩余（单倍体）小核进行有丝分裂。随后两个细胞各交换一个小核，与其剩余小核融合形成新的遗传上不同的二倍体小核。二倍体小核进行两次有丝分裂，使每个细胞有四个小核。随后这四个小核中的两个结合形成新大核。大核中的染色体反复复制，大核达到多倍体状态，两个细胞分离。两个细胞现在彼此及与先前版本在遗传上不同。

#figimg("2.54", [腐生卵菌（水霉）吞噬一只死昆虫], "figures/2.54.jpg", width: 16.2cm)

卵菌（Öomycetes），也称水霉，与真菌有相似之处，曾被与真菌归为一类。然而，它们在几个重要方面与真菌不同。与真菌的几丁质细胞壁不同，卵菌具有由纤维素组成的壁。此外，它们一般为二倍体，而真菌的优势生活型通常为单倍体。土壤中发现引起爱尔兰马铃薯饥荒的植物病原体 #emph[Phytophthora] 即归于该群（图 2.54）。

==== 古虫界

本节要考虑的第三个也是最后一个超群是古虫界，包括原始真核生物和许多代谢能力有限的寄生虫。这些生物具有复杂的细胞形状和结构，常包括细胞表面的凹陷称为古虫沟。古虫界包括 Fornicata、Parabasalia 和 Euglenozoa 亚群。Fornicata 缺乏线粒体但有鞭毛。该群包括 #emph[Giardia lamblia]（又称 #emph[G. intestinalis] 或 #emph[G. duodenalis]），一种广泛病原体，引起腹泻病，可通过污染供水的粪便包囊传播（图 2.44）。Parabasalia 是常见的动物内共生体；它们生活在白蚁和蟑螂等动物肠道中。它们具有基体和修饰的线粒体（动基体）。它们还具有带波动膜的大型复杂细胞结构，常有鞭毛。毛滴虫（Parabasalia 的一个亚群）包括 #emph[Trichomonas vaginalis] 等病原体，引起人类性传播疾病滴虫病。滴虫病在男性中通常不引起症状，但男性能够传播感染。在女性中，它引起阴道不适和分泌物，若不治疗可在妊娠中引起并发症。

裸藻类在环境中常见，包括光合和非光合物种。#emph[Euglena] 属成员通常不致病。其细胞有两根鞭毛、表膜、感受光线的眼点以及用于光合作用的叶绿体（图 2.55）。#emph[Euglena] 的表膜由围绕细胞的一系列蛋白带组成；它支持细胞膜并赋予细胞形状。

#figimg("2.55", [（a）#emph[Euglena] 的该图示显示特征性结构，如眼点和鞭毛。（b）细胞膜下的表膜赋予细胞独特形状，在该图中可见为整个细胞表面精致的平行条纹（尤其在灰色伸缩泡上方可见）], "figures/2.55.jpg", width: 16.2cm)

裸藻类还包括锥虫，即寄生性病原体。#emph[Trypanosoma] 属包括引起非洲锥虫病（非洲睡眠病）的 #emph[T. brucei] 和引起美洲锥虫病（恰加斯病）的 #emph[T. cruzi]。这些热带疾病由昆虫叮咬传播。在非洲睡眠病中，#emph[T. brucei] 经采采蝇（#emph[Glossina] 属）叮咬传播后在血液和脑中定植（图 2.56）。早期症状包括意识模糊、睡眠困难和协调能力差。如不治疗，可致命。

恰加斯病起源于拉丁美洲并在那里最常见。该病由 #emph[Triatoma] 属传播，这些昆虫常称为“接吻虫”，影响心脏组织或消化系统组织。未治疗病例最终可导致心力衰竭或显著的消化或神经系统疾病。

#emph[Leishmania] 属包括引起毁容性皮肤病、有时也引起全身性疾病的锥虫。

#figimg("2.56", [#emph[Trypanosoma brucei]，非洲锥虫病的病原体，其生活史一部分在采采蝇中，一部分在人体中], "figures/2.56.jpg", width: 14.2cm)

== 2.8　寄生蠕虫

寄生蠕虫有两大类：线虫（Nematoda）和扁形动物（Platyhelminthes）。在这些群中存在的许多物种里，约一半是寄生的，一些是重要的人类病原体。作为动物，它们是多细胞的并具有器官系统。然而，寄生种通常消化道、神经系统和运动能力有限。寄生形式可能具有复杂繁殖周期，有几种不同生活阶段和不止一种宿主。一些是雌雄同体的，在单个个体中同时具有雄性和雌性生殖器官，而另一些是雌雄异体的，各自具有雄性 either 或雌性生殖器官。

=== 线虫（线虫纲）

线虫门（线虫）是一个多样的群，包含 15,000 多种，其中几种是值得注意的人类寄生虫（图 2.57）。这些不分节的蠕虫即使寄生时也具有完整消化系统。一些是常见肠道寄生虫，其虫卵有时可在感染者粪便或肛门周围鉴定。#emph[Ascaris lumbricoides] 是人类中发现的最大的线虫肠道寄生虫；雌性长度可超过 1 米。#emph[A. lumbricoides] 也非常广泛，即使在发达国家，尽管现在在美国是相对少见的问题。它可引起从相对轻微（如咳嗽和轻度腹痛）到严重（如肠梗阻和生长障碍）的症状。

#figimg("2.57", [线虫 #emph[Enterobius vermicularis]（又称蛲虫）的显微照片], "figures/2.57.jpg", width: 7.7cm)

在美国所有线虫感染中，蛲虫（由 #emph[Enterobius vermicularis] 引起）最常见。蛲虫引起失眠和肛门周围瘙痒，雌虫在夜间于该处产卵。#emph[Toxocara canis] 和 #emph[T. cati] 分别是发现于狗和猫的线虫，可传播给人类引起弓首线虫病。约 13.9% 的美国人群中发现针对这些寄生虫的抗体，表明暴露常见。#super[19] 感染可引起幼虫移行症，可导致视力丧失和眼部炎症，或发热、疲劳、咳嗽和腹痛，取决于生物感染眼还是内脏。另一种常见线虫感染是钩虫，由 #emph[Necator americanus]（新世界或北美钩虫）和 #emph[Ancylostoma duodenale]（旧世界钩虫）引起。钩虫感染症状可包括腹痛、腹泻、食欲减退、体重减轻、疲劳和贫血。

旋毛虫病（trichinellosis，又称 trichinosis）由 #emph[Trichinella spiralis] 引起，通过食用未煮熟肉类感染，肉类释放幼虫并使其在肌肉中成囊。感染可引起发热、肌肉疼痛和消化系统问题；严重感染可导致协调能力差、呼吸和心脏问题，甚至死亡。最后，狗和其他动物的心丝虫由线虫 #emph[Dirofilaria immitis] 引起，由蚊传播。症状包括疲劳和咳嗽；如不治疗，可导致死亡。

=== 扁形动物（扁形动物门）

扁形动物门（platyhelminthes）是扁形动物。该群包括吸虫、绦虫和涡虫，后者包括涡虫。吸虫和绦虫是医学相关寄生虫（图 2.58）。

吸虫（trematodes）是不分节的扁形动物，具有口吸盘（图 2.59）（有时还有第二腹吸盘），附着于肠、肺、大血管或肝的内壁。吸虫具有复杂生活史，常有多个宿主。几个重要例子是肝吸虫（#emph[Clonorchis] 和 #emph[Opisthorchis]）、肠吸虫（#emph[Fasciolopsis buski]）和东方肺吸虫（#emph[Paragonimus westermani]）。血吸虫病是一种严重寄生虫病，对人类种群的影响规模仅次于疟疾。寄生虫 #emph[Schistosoma mansoni]、#emph[S. haematobium] 和 #emph[S. japonicum]（发现于淡水螺中）是血吸虫病的病原体。未成熟形式钻穿皮肤进入血液。它们迁移至肺，然后至肝，以后至其他器官。症状包括贫血、营养不良、发热、腹痛、积液，有时死亡。图 2.60 展示 #emph[Schistosoma] 属的生活史。

#figimg("2.58", [扁形动物门分为四个纲。（a）涡虫纲包括 Bedford 扁虫（#emph[Pseudobiceros bedfordi]），长约 8–10 cm。（b）寄生性单殖纲包括 #emph[Dactylogyrus] 属。该属蠕虫通常称为鳃吸虫。此处所示标本长约 0.2 mm，具有两个锚（箭头所示），用于附着在宿主鱼的鳃上。（c）吸虫纲包括常见肝吸虫 #emph[Fasciola hepatica] 和巨大肝吸虫 #emph[Fascioloides magna]（右）。此处所示 #emph[F. magna] 标本长约 7 cm。（d）绦虫纲包括 #emph[Taenia saginata] 等绦虫，感染牛和人类，长度可达 4–10 米；此处所示标本长约 4 米], "figures/2.58.jpg", width: 12.2cm)

另一医学重要的扁形动物群通常称为绦虫（cestodes），是有节片的扁形动物，头节（头部区域）可能有吸盘或钩（图 2.59）。绦虫利用这些吸盘或钩附着于小肠壁。蠕虫身体由称为节片的节段组成，节片含生殖结构；当配子受精时节片脱落，释放含卵的孕节。绦虫常有中间宿主摄入虫卵，虫卵孵化成称为六钩蚴的幼虫形式。六钩蚴迁移至中间宿主的特定组织或器官，在那里形成囊尾蚴。被终宿主食用后，囊尾蚴在宿主消化系统中发育为成虫绦虫（图 2.61）。#emph[Taenia saginata]（牛肉绦虫）和 #emph[T. solium]（猪肉绦虫）通过摄入未煮熟的受污染肉类进入人体。成虫在肠道中发育并居留，但幼虫阶段可迁移并发现于骨骼肌和平滑肌等其他身体部位。牛肉绦虫相对良性，尽管可引起消化问题，偶尔过敏反应。猪肉绦虫在幼虫离开肠道并定植其他组织（包括中枢神经系统组织）时可引起更严重问题。#emph[Diphylobothrium latum] 是最大的人类绦虫，可经未煮熟鱼摄入，长度可达 15 米。#emph[Echinococcus granulosus]（狗绦虫）可寄生于人类并以狗为宿主。

#figimg("2.59", [（a）该肝吸虫 #emph[Opisthorchis viverrini] 前端可见口吸盘。（b）该显微照片显示绦虫 #emph[Taenia solium]（又称猪肉绦虫）的头节。可见的吸盘和钩使蠕虫能够附着于肠内壁], "figures/2.59.jpg", width: 16.2cm)

#figimg("2.60", [#emph[Schistosoma] 属的生活史包括几种水螺，作为第二宿主。寄生虫通过接触受污染水传播给人类，并定居于消化系统静脉中。虫卵随尿液或粪便离开宿主并感染螺以完成生活史], "figures/2.60.jpg", width: 10.6cm)

#figimg("2.61", [绦虫的生活史], "figures/2.61.jpg", width: 11.9cm)

== 2.9　真菌

真菌在许多方面对人类很重要。显微和肉眼可见的真菌都具有医学相关性，一些致病物种可引起真菌病（真菌引起的疾病）。一些致病真菌是机会性的，意味着它们主要在宿主免疫防御受损时引起感染，通常不在健康个体中引起疾病。真菌在其他方面也很重要。它们在环境中作为分解者，并且对某些食品（如奶酪）的生产至关重要。真菌还是抗生素的主要来源，如来自真菌 #emph[Penicillium] 的青霉素。

=== 真菌的特征

真菌具有明确的特征，使其与其他生物区分。大多数多细胞真菌体通常称为霉菌，由称为菌丝的丝状体组成。菌丝可形成称为菌丝体的缠结网络，并形成肉质真菌的叶状体（身体）。细胞间有壁的菌丝称为有隔菌丝；细胞间缺乏壁和细胞膜的菌丝称为无隔或共胞菌丝（图 2.62）。

#figimg("2.62", [多细胞真菌（霉菌）形成菌丝，可有隔或无隔。单细胞真菌（酵母）细胞由单个酵母细胞形成假菌丝], "figures/2.62.jpg", width: 16.2cm)

与霉菌相反，酵母是单细胞真菌。出芽酵母通过出芽产生较小女儿细胞进行无性繁殖；所得细胞有时可黏在一起形成短链或假菌丝（图 2.62）。

一些真菌是二形的，意味着它们在其生活史中具有不止一种形态。这些二形真菌可能表现为酵母或霉菌，这对感染性很重要。它们能够响应环境变化（如营养可用性或温度波动）而改变外观，例如在 25 °C（77 °F）生长为霉菌，在 37 °C（98.6 °F）为酵母细胞。这种能力帮助二形真菌在多样环境中生存。二形酵母的两个例子是人类病原体 #emph[Histoplasma capsulatum] 和 #emph[Candida albicans]。#emph[H. capsulatum] 引起肺部疾病组织胞浆菌病，#emph[C. albicans] 与阴道酵母菌感染、鹅口疮和皮肤念珠菌病相关（图 2.63）。

#figimg("2.63", [#emph[Histoplasma capsulatum] 是一种二形真菌，生长于暴露于鸟粪或蝙蝠粪（guano）的土壤中（左上）。它可改变形态以在不同温度下生存。在户外，它通常生长为菌丝体（如左下显微照片所示），但当孢子被吸入（右）时，它响应身体高内部温度（37 °C \[98.6 °F\]）而转变为可在肺中繁殖的酵母，引起慢性肺病组织胞浆菌病], "figures/2.63.jpg", width: 16.2cm)

真菌细胞壁和膜具有值得注意的独特特征。真菌细胞壁含几丁质，而植物和许多原生生物细胞壁中是纤维素。此外，动物细胞膜含胆固醇，而真菌细胞膜具有不同的甾醇称为麦角甾醇。麦角甾醇常被用作抗真菌药物的靶点。

真菌生活史独特而复杂。真菌通过异体或自体受精进行有性繁殖。单倍体真菌形成顶端有配子的菌丝。涉及两种不同交配型（表示为 + 型和 − 型）。+ 型和 − 型配子的细胞质融合（称为质配的事件），产生具有两个不同细胞核的细胞（双核细胞）。后来，细胞核融合（称为核配的事件）形成二倍体合子。合子进行减数分裂形成孢子，孢子萌发开始单倍体阶段，最终产生更多单倍体菌丝体（图 2.64）。根据分类群，这些有性产生的孢子称为接合孢子（接合菌门中）、子囊孢子（子囊菌门中）或担孢子（担子菌门中）（图 2.65）。

#figimg("2.64", [接合菌具有有性和无性生活史。在有性生活史中，+ 和 − 交配型接合形成接合孢子囊], "figures/2.64.jpg", width: 11.1cm)

真菌还可通过有丝分裂、有丝分裂伴出芽、菌丝断裂以及通过有丝分裂形成无性孢子进行无性繁殖。这些孢子是特化细胞，根据生物不同可具有用于生存、繁殖和扩散的独特特征。真菌表现出几种类型的无性孢子，这些在分类中很重要。

#figimg("2.65", [这些图像显示无性产生的孢子。（a）该明场显微照片显示孢子从菌丝末端称为孢子囊梗的孢子囊释放。该生物是毛霉属（#emph[Mucor] sp.）真菌，一种常在室内发现的霉菌。（b）孢子囊生长在柄末端，柄呈现为此面包霉（#emph[Rhizopus stolonifer]）上的白色绒毛。面包霉的尖端是深色、含孢子的孢子囊], "figures/2.65.jpg", width: 16.2cm)

=== 真菌多样性

真菌非常多样，包括七个主要群。并非所有七个群都含病原体。其中一些群通常与植物相关并包括植物病原体。例如，Urediniomycetes 和 Ustilagomycetes 分别包括植物锈菌和黑粉菌。它们分别在植物上形成红色或深色团块，作为锈（红色）或黑粉（深色）。一些物种因降低作物产量而具有重大经济影响。球囊菌门包括菌根真菌，是植物根的重要共生体，可像延伸的根系一样促进植物生长。球囊菌门是专性共生体，意味着它们只能在附着植物根时生存；真菌从植物获得碳水化合物，植物受益于从土壤吸收营养和矿物质的能力增强。壶菌纲（chytrids）是小真菌，但在生态上极其重要。壶菌一般水生，具有有鞭毛、能运动的配子；特定类型与世界各地两栖动物减少有关。由于其医学重要性，我们将关注接合菌门、子囊菌门、担子菌门和微孢子虫。表 2.17 总结了这些医学重要真菌群的特征。

接合菌门（zygomycetes）主要是腐生菌，具有共胞菌丝和单倍体核。它们使用孢囊孢子进行无性繁殖。群名来自它们用于有性繁殖的接合孢子（图 2.64），接合孢子具有由两个个体生殖细胞融合形成的坚硬壁。接合菌对食品科学和作为作物病原体很重要。一个例子是 #emph[Rhizopus stolonifer]（图 2.65），一种重要的面包霉，也引起水稻苗枯病。#emph[Mucor] 是真菌的一个属，可能引起人类坏死性感染，尽管大多数物种不耐受哺乳动物体内的温度（图 2.65）。

子囊菌门包括用作食品的真菌（食用蘑菇、羊肚菌和松露）、作为食品腐败常见原因的其他真菌（面包霉和植物病原体），以及作为人类病原体的其他真菌。子囊菌门可有隔菌丝和称为子囊果的杯状子实体。子囊菌门的一些属使用有性产生的子囊孢子以及称为分生孢子的无性孢子，但其他属的有性阶段尚未发现或描述。一些在子囊果内产生含子囊孢子的子囊（图 2.66）。

#figimg("2.66", [（a）该明场显微照片显示真菌 #emph[Talaromyces flavus] var. #emph[flavus] 的子囊释放子囊孢子。（b）该电子显微照片显示 #emph[Aspergillus] 分生孢子梗上产生的分生孢子（孢子），#emph[Aspergillus] 是一种主要见于土壤和植物的毒性真菌。（c）该明场显微照片显示酵母 #emph[Candida albicans]，念珠菌病和鹅口疮的病原体], "figures/2.66.jpg", width: 16.2cm)

#figimg("2.67", [这些在子囊内排列成行的子囊孢子为有性产生], "figures/2.67.jpg", width: 7.7cm)

子囊菌门的例子包括几种面包霉和次要病原体，以及能引起更严重真菌病的物种。#emph[Aspergillus] 属物种是过敏和感染的重要原因，并在研究和某些发酵酒精饮料（如日本清酒）生产中很有用。真菌 #emph[Aspergillus flavus] 是坚果和储存谷物的污染物，产生黄曲霉毒素，既是毒素又是已知最强效的天然致癌物。#emph[Neurospora crassa] 在遗传学研究中特别有用，因为减数分裂产生的孢子排列在子囊内，其排列反映产生它们的细胞分裂，可直接观察基因的分离和组合（图 2.67）。#emph[Penicillium] 产生抗生素青霉素（图 2.66）。

许多子囊菌物种具有医学重要性。#emph[Trichophyton]、#emph[Microsporum] 和 #emph[Epidermophyton] 属中的大量物种是皮肤癣菌，能引起足癣、股癣和癣等皮肤感染的致病真菌（图 2.42）。#emph[Blastomyces dermatitidis] 是一种二形真菌，可引起芽生菌病，一种呼吸道感染，如不治疗可播散至其他身体部位，有时导致死亡。另一种重要的呼吸道病原体是二形真菌 #emph[Histoplasma capsulatum]（图 2.63），与俄亥俄河和密西西比河谷的鸟类和蝙蝠相关。#emph[Coccidioides immitis] 引起严重肺病谷热。#emph[Candida albicans] 是阴道和其他酵母菌感染最常见的原因，也是子囊菌真菌；它是皮肤、肠、生殖道和耳正常菌群的一部分（图 2.66）。子囊菌还引起植物病害，包括麦角感染、荷兰榆树病和白粉病。

#emph[Saccharomyces] 酵母，包括面包酵母 #emph[S. cerevisiae]，是具单倍体和二倍体阶段的单细胞子囊菌（图 2.68）。该物种和其他 #emph[Saccharomyces] 物种用于酿造啤酒。

#figimg("2.68", [子囊菌的生活史特征为在有性阶段产生子囊。单倍体阶段是生活史的主要阶段。无论孢子通过有性或无性过程产生，它们都能萌发为单倍体菌丝], "figures/2.68.jpg", width: 10.5cm)

担子菌门（basidiomycetes）是具有担子（棒状结构）的真菌，在称为担子果的子实体内产生担孢子（通过出芽产生的孢子）（图 2.69）。它们作为分解者和食品很重要。该群包括锈菌、鬼笔、马勃和蘑菇。几个物种特别重要。#emph[Cryptococcus neoformans]，一种在环境中常以酵母存在的真菌，被免疫系统减弱者吸入时可引起严重肺部感染。食用草菇 #emph[Agricus campestris] 是担子菌，有毒蘑菇 #emph[Amanita phalloides]（称为毒鹅膏）也是。#emph[A. phalloides] 产生的致命毒素已被用于研究转录。

#figimg("2.69", [担子菌的生活史交替单倍体世代和菌丝中存在两个细胞核（双核体）的延长阶段], "figures/2.69.jpg", width: 10.5cm)

最后，微孢子虫是专性胞内寄生的单细胞真菌。它们缺乏线粒体、过氧化物酶体和中心粒，但其孢子释放独特的极管，刺穿宿主细胞膜使真菌进入细胞。许多微孢子虫是人类病原体，微孢子虫感染称为微孢子虫病。一个致病物种是 #emph[Enterocystozoan bieneusi]，可引起腹泻、胆囊炎（胆囊炎症）以及罕见情况下呼吸系统疾病等症状。

#tabwrap(table(
  columns: (0.09fr, 0.15fr, 0.24fr, 0.29fr, 0.23fr,),
  stroke: tstroke,
  inset: (x: 4.2pt, y: 3.4pt),
  align: (left + top),
  table.header(
  table.cell(colspan: 5, stroke: none, inset: (bottom: 3pt))[#align(center)[#tabcap("2.17", [部分真菌群])]],
  table.cell(fill: c-soft, [#tcell([#strong[群]], size: 7.6pt, head: true)]), table.cell(fill: c-soft, [#tcell([#strong[特征]], size: 7.6pt, head: true)]), table.cell(fill: c-soft, [#tcell([#strong[示例]], size: 7.6pt, head: true)]), table.cell(fill: c-soft, [#tcell([#strong[医学重要物种]], size: 7.6pt, head: true)]), table.cell(fill: c-soft, [#tcell([#strong[图像]], size: 7.6pt, head: true)]),
  ),
  table.cell([#tcell([子囊菌门], size: 7.6pt, head: false)]), table.cell([#tcell([有隔菌丝#linebreak()子囊果中含子囊孢子的子囊#linebreak()分生孢子], size: 7.6pt, head: false)]), table.cell([#tcell([杯状真菌#linebreak()食用蘑菇#linebreak()羊肚菌#linebreak()松露#linebreak()#emph[Neurospora]#linebreak()#emph[Penicillium]], size: 7.6pt, head: false)]), table.cell([#tcell([#emph[Aspergillus] 属#linebreak()#emph[Trichophyton] 属#linebreak()#emph[Microsporum] 属#linebreak()#emph[Epidermophyton] 属#linebreak()#emph[Blastomyces dermatitidis]#linebreak()#emph[Histoplasma capsulatum]], size: 7.6pt, head: false)]), table.cell([#tcell([#box(image("../figures/table-2.17-part-1-300x208.jpeg", height: 2.30cm))#linebreak()#emph[Aspergillus niger]], size: 7.6pt, head: false)]),
  table.cell([#tcell([担子菌门], size: 7.6pt, head: false)]), table.cell([#tcell([担子在担子果中产生担孢子], size: 7.6pt, head: false)]), table.cell([#tcell([蕈菌#linebreak()锈菌#linebreak()鬼笔#linebreak()马勃#linebreak()蘑菇#linebreak()#emph[Cryptococcus neoformans]#linebreak()#emph[Amanita phalloides]], size: 7.6pt, head: false)]), table.cell([#tcell([#emph[Cryptococcus neoformans]], size: 7.6pt, head: false)]), table.cell([#tcell([#box(image("../figures/table-2.17-part-2-258x300.jpeg", height: 2.30cm))#linebreak()#emph[Amanita phalloides]], size: 7.6pt, head: false)]),
  table.cell([#tcell([微孢子虫], size: 7.6pt, head: false)]), table.cell([#tcell([缺乏线粒体、过氧化物酶体、中心粒#linebreak()孢子产生极管], size: 7.6pt, head: false)]), table.cell([#tcell([#emph[Enterocystozoan bieneusi]], size: 7.6pt, head: false)]), table.cell([#tcell([#emph[Enterocystozoan bieneusi]], size: 7.6pt, head: false)]), table.cell([#tcell([#box(image("../figures/table-2.17-part-3.jpg", height: 2.30cm))#linebreak()微孢子虫（未鉴定）], size: 7.6pt, head: false)]),
  table.cell([#tcell([接合菌门], size: 7.6pt, head: false)]), table.cell([#tcell([主要为腐生菌#linebreak()共胞菌丝#linebreak()单倍体核#linebreak()接合孢子], size: 7.6pt, head: false)]), table.cell([#tcell([#emph[Rhizopus stolonifera]], size: 7.6pt, head: false)]), table.cell([#tcell([#emph[Mucor] 属], size: 7.6pt, head: false)]), table.cell([#tcell([#box(image("../figures/table-2.17-part-4-300x288.jpeg", height: 2.30cm))#linebreak()#emph[Rhizopus] sp.], size: 7.6pt, head: false)]),
))

== 2.10　病毒

病毒是独特的生物实体；然而，其进化起源仍是推测的问题。在分类学上，它们不被纳入生命树，因为它们是非细胞的（不由细胞组成）。为了生存和繁殖，病毒必须感染细胞宿主，使其成为专性胞内寄生虫。病毒的基因组进入宿主细胞并指导产生形成新病毒颗粒（称为病毒体）所需的病毒成分（蛋白质和核酸）。新病毒体通过在宿主细胞中组装病毒成分而产生。新病毒体将病毒基因组运输至另一个宿主细胞进行另一轮感染。表 2.18 总结了病毒的特性。

#tabwrap(table(
  columns: (1.00fr,),
  stroke: tstroke,
  inset: (x: 4.2pt, y: 3.4pt),
  align: (left + top),
  table.header(
  table.cell(colspan: 1, stroke: none, inset: (bottom: 3pt))[#align(center)[#tabcap("2.18", [病毒的特征])]],
  table.cell(fill: c-soft, [#tcell([病毒的特征], size: 8.4pt, head: true)]),
  ),
  table.cell([#tcell([传染性、非细胞病原体], size: 8.4pt, head: false)]),
  table.cell([#tcell([具有宿主和细胞类型特异性的专性胞内寄生虫], size: 8.4pt, head: false)]),
  table.cell([#tcell([DNA 或 RNA 基因组（绝不同时具有二者）], size: 8.4pt, head: false)]),
  table.cell([#tcell([基因组被蛋白衣壳包围，在某些情况下还有镶嵌病毒糖蛋白的磷脂膜], size: 8.4pt, head: false)]),
  table.cell([#tcell([缺乏成功繁殖所需的许多产物基因，需要利用宿主细胞基因组来繁殖], size: 8.4pt, head: false)]),
))

=== 宿主与病毒传播

病毒可通过直接接触、间接接触污染物或通过媒介传播：媒介是将病原体从一个宿主传播给另一个宿主的动物。蚊、蜱和蝇等节肢动物是病毒性疾病的典型媒介，它们可作为机械媒介或生物媒介。机械传播发生于节肢动物在其体外携带病毒病原体并通过物理接触传播给新宿主时。生物传播发生于节肢动物在其体内携带病毒病原体并通过叮咬传播给新宿主时。

可从动物宿主传播给人类宿主的病毒可引起人兽共患病。例如，禽流感病毒起源于鸟类但可在人类中引起疾病。逆向人兽共患病由起源于人类的病毒感染动物引起。

=== 病毒结构

一般来说，病毒体（病毒颗粒）很小，不能用普通光学显微镜观察。它们比原核和真核细胞小得多；这是一种使病毒能够感染这些较大细胞的适应（见图 2.70）。病毒体大小可从小编病毒的 20 nm 到典型大病毒的 900 nm（见图 2.72）。然而，最近的发现鉴定了新的巨大病毒物种，如 #emph[Pandoravirus salinus] 和 #emph[Pithovirus sibericum]，大小接近细菌细胞。#super[20]

#figimg("2.70", [（a）在该透射电子显微照片中，噬菌体（感染细菌的病毒）与其感染的细菌细胞相比显得很小。（b）显微照片中噬菌体的示意图], "figures/2.70.jpg", width: 16.2cm)

#figimg("2.71", [病毒大小相对于大多数细菌和真核细胞及其细胞器较小], "figures/2.71.jpg", width: 16.2cm)

根据总体组成，病毒有两类。仅由核酸和衣壳形成的病毒称为裸露病毒或无包膜病毒。由核酸填充的衣壳被脂质层包围形成的病毒称为有包膜病毒（见图 2.72）。病毒包膜是病毒体从宿主细胞出芽时获得的一小部分磷脂膜。病毒包膜可来源于胞内或细胞质。

在一些裸露病毒和有包膜病毒上，从衣壳向外延伸的是称为刺突的蛋白结构。这些刺突顶端是使病毒能够附着并进入细胞的结构，如流感病毒血凝素刺突（H）或神经氨酸酶（N）等酶——流感病毒刺突使病毒在释放新病毒体期间从细胞表面脱离。流感病毒常通过其 H 和 N 刺突鉴定。例如，H1N1 流感病毒是 1918 年和 2009 年大流行的病原体，#super[21] H2N2 为 1957 年大流行，H3N2 为 1968 年大流行。

病毒衣壳形状各异，可为螺旋形、多面体或复杂形。螺旋衣壳形成烟草花叶病毒（TMV，一种裸露螺旋病毒）和埃博拉病毒（一种有包膜螺旋病毒）的形状。衣壳呈圆柱形或杆状，基因组恰好容纳在衣壳长度内。多面体衣壳形成脊髓灰质炎病毒和鼻病毒的形态，由核酸被二十面体形式的多面体（多边）衣壳包围组成。二十面体衣壳是三维、20 面结构，有 12 个顶点。这些衣壳有些类似足球。螺旋和多面体病毒都可有包膜。某些噬菌体（如 T4 噬菌体）和痘病毒（如牛痘病毒）中所见的病毒形状可能兼具多面体和螺旋病毒的特征，因此被描述为复杂病毒形状（见图 2.73）。在噬菌体复杂形式中，基因组位于多面体头部内，尾鞘连接头部与尾丝和尾钉，帮助病毒附着于宿主细胞表面受体。具有复杂形状的痘病毒常呈砖形，具有其他衣壳类别中所见不到的复杂表面特征。

#figimg("2.72", [（a）裸露的 atadenovirus 利用其衣壳糖蛋白制成的刺突结合宿主细胞。（b）有包膜的人类免疫缺陷病毒利用嵌入其包膜的糖蛋白刺突结合宿主细胞], "figures/2.72.jpg", width: 11.7cm)

#figimg("2.73", [病毒衣壳可为（a）螺旋形、（b）多面体形或（c）复杂形状。依合理使用许可使用], "figures/2.73.jpg", width: 14.8cm)

=== 病毒的分类与分类学

迄今为止，ICTV 已将已知病毒分类为 7 个目、96 个科和 350 个属。病毒科名以 –#emph[viridae] 结尾（如 #emph[Parvoviridae]），属名以 #emph[−virus] 结尾（如 #emph[Parvovirus]）。病毒目、科和属的名称均斜体。提及病毒物种时，我们常使用属和种加词，如 #emph[Pandoravirus dulcis] 或 #emph[Pandoravirus salinus]。

巴尔的摩分类系统是 ICTV 命名法的替代方案。巴尔的摩系统根据其基因组（DNA 或 RNA、单链对双链以及复制模式）对病毒分类。该系统因此创建了具有共同遗传学和生物学的七个病毒群。

除正式命名系统外，病毒常根据化学、形态或共有其他特征非正式地分组。类别可包括裸露或有包膜结构、单链（ss）或双链（ds）DNA 或 ss 或 ds RNA 基因组、分节或不分节基因组，以及正链（+）或负链（−）RNA。例如，疱疹病毒可分类为 dsDNA 有包膜病毒；人类免疫缺陷病毒（HIV）是 +ssRNA 有包膜病毒，烟草花叶病毒是 +ssRNA 病毒。其他特征如宿主特异性、组织特异性、衣壳形状以及特殊基因或酶也可用于描述相似病毒群。表 2.19 按基因组类型列出了一些最常见的人类病原病毒。

#tabwrap(table(
  columns: (0.10fr, 0.31fr, 0.35fr, 0.24fr,),
  stroke: tstroke,
  inset: (x: 4.2pt, y: 3.4pt),
  align: (left + top),
  table.header(
  table.cell(colspan: 4, stroke: none, inset: (bottom: 3pt))[#align(center)[#tabcap("2.19", [常见致病病毒])]],
  table.cell(fill: c-soft, [#tcell([基因组], size: 8.0pt, head: true)]), table.cell(fill: c-soft, [#tcell([科], size: 8.0pt, head: true)]), table.cell(fill: c-soft, [#tcell([示例病毒], size: 8.0pt, head: true)]), table.cell(fill: c-soft, [#tcell([临床特征], size: 8.0pt, head: true)]),
  ),
  table.cell(rowspan: 3, [#tcell([dsDNA，有包膜], size: 8.0pt, head: false)]), table.cell([#tcell([#emph[Poxviridae]], size: 8.0pt, head: false)]), table.cell([#tcell([#emph[Orthopoxvirus]], size: 8.0pt, head: false)]), table.cell([#tcell([皮肤丘疹、脓疱、病变], size: 8.0pt, head: false)]),
  table.cell([#tcell([#emph[Poxviridae]], size: 8.0pt, head: false)]), table.cell([#tcell([#emph[Parapoxvirus]], size: 8.0pt, head: false)]), table.cell([#tcell([皮肤病变], size: 8.0pt, head: false)]),
  table.cell([#tcell([#emph[Herpesviridae]], size: 8.0pt, head: false)]), table.cell([#tcell([#emph[Simplexvirus]], size: 8.0pt, head: false)]), table.cell([#tcell([唇疱疹、生殖器疱疹、性传播疾病], size: 8.0pt, head: false)]),
  table.cell(rowspan: 3, [#tcell([dsDNA，裸露], size: 8.0pt, head: false)]), table.cell([#tcell([#emph[Adenoviridae]], size: 8.0pt, head: false)]), table.cell([#tcell([#emph[Atadenovirus]], size: 8.0pt, head: false)]), table.cell([#tcell([呼吸道感染（普通感冒）], size: 8.0pt, head: false)]),
  table.cell([#tcell([#emph[Papillomaviridae]], size: 8.0pt, head: false)]), table.cell([#tcell([#emph[Papillomavirus]], size: 8.0pt, head: false)]), table.cell([#tcell([生殖器疣、寻常疣和跖疣、宫颈癌、阴道癌或口咽癌], size: 8.0pt, head: false)]),
  table.cell([#tcell([#emph[Reoviridae]], size: 8.0pt, head: false)]), table.cell([#tcell([#emph[Reovirus]], size: 8.0pt, head: false)]), table.cell([#tcell([胃肠炎、严重腹泻（胃肠型流感）], size: 8.0pt, head: false)]),
  table.cell(rowspan: 2, [#tcell([ssDNA，裸露], size: 8.0pt, head: false)]), table.cell([#tcell([#emph[Parvoviridae]], size: 8.0pt, head: false)]), table.cell([#tcell([#emph[Adeno-associated dependoparvovirus A]], size: 8.0pt, head: false)]), table.cell([#tcell([呼吸道感染], size: 8.0pt, head: false)]),
  table.cell([#tcell([#emph[Parvoviridae]], size: 8.0pt, head: false)]), table.cell([#tcell([#emph[Adeno-associated dependoparvovirus B]], size: 8.0pt, head: false)]), table.cell([#tcell([呼吸道感染], size: 8.0pt, head: false)]),
  table.cell([#tcell([dsRNA，裸露], size: 8.0pt, head: false)]), table.cell([#tcell([#emph[Reoviridae]], size: 8.0pt, head: false)]), table.cell([#tcell([#emph[Rotavirus]], size: 8.0pt, head: false)]), table.cell([#tcell([胃肠炎], size: 8.0pt, head: false)]),
  table.cell(rowspan: 3, [#tcell([+ssRNA，裸露], size: 8.0pt, head: false)]), table.cell([#tcell([#emph[Picornaviridae]], size: 8.0pt, head: false)]), table.cell([#tcell([#emph[Enterovirus C]], size: 8.0pt, head: false)]), table.cell([#tcell([脊髓灰质炎], size: 8.0pt, head: false)]),
  table.cell([#tcell([#emph[Picornaviridae]], size: 8.0pt, head: false)]), table.cell([#tcell([#emph[Rhinovirus]], size: 8.0pt, head: false)]), table.cell([#tcell([上呼吸道感染（普通感冒）], size: 8.0pt, head: false)]),
  table.cell([#tcell([#emph[Picornaviridae]], size: 8.0pt, head: false)]), table.cell([#tcell([#emph[Hepatovirus]], size: 8.0pt, head: false)]), table.cell([#tcell([肝炎], size: 8.0pt, head: false)]),
  table.cell(rowspan: 3, [#tcell([+ssRNA，有包膜], size: 8.0pt, head: false)]), table.cell([#tcell([#emph[Togaviridae]], size: 8.0pt, head: false)]), table.cell([#tcell([#emph[Alphavirus]], size: 8.0pt, head: false)]), table.cell([#tcell([脑炎、出血热], size: 8.0pt, head: false)]),
  table.cell([#tcell([#emph[Togaviridae]], size: 8.0pt, head: false)]), table.cell([#tcell([#emph[Rubivirus]], size: 8.0pt, head: false)]), table.cell([#tcell([风疹], size: 8.0pt, head: false)]),
  table.cell([#tcell([#emph[Retroviridae]], size: 8.0pt, head: false)]), table.cell([#tcell([#emph[Lentivirus]], size: 8.0pt, head: false)]), table.cell([#tcell([获得性免疫缺陷综合征（艾滋病）], size: 8.0pt, head: false)]),
  table.cell(rowspan: 3, [#tcell([−ssRNA，有包膜], size: 8.0pt, head: false)]), table.cell([#tcell([#emph[Filoviridae]], size: 8.0pt, head: false)]), table.cell([#tcell([#emph[Zaire Ebolavirus]], size: 8.0pt, head: false)]), table.cell([#tcell([出血热], size: 8.0pt, head: false)]),
  table.cell([#tcell([#emph[Orthomyxoviridae]], size: 8.0pt, head: false)]), table.cell([#tcell([#emph[Influenzavirus A, B, C]], size: 8.0pt, head: false)]), table.cell([#tcell([流感], size: 8.0pt, head: false)]),
  table.cell([#tcell([#emph[Rhabdoviridae]], size: 8.0pt, head: false)]), table.cell([#tcell([#emph[Lyssavirus]], size: 8.0pt, head: false)]), table.cell([#tcell([狂犬病], size: 8.0pt, head: false)]),
))

== 2.11　病毒生活史

所有病毒都依赖细胞进行繁殖和代谢过程。病毒本身不编码病毒复制所需的全部酶。但在宿主细胞内，病毒可征用细胞机器产生更多病毒颗粒。噬菌体仅在细胞质中复制，因为原核细胞没有细胞核或细胞器。在真核细胞中，大多数 DNA 病毒可在细胞核内复制，但大型 DNA 病毒（如痘病毒）可在细胞质中复制是例外。除少数例外，感染动物细胞的 RNA 病毒在细胞质中复制。稍后将强调的一个重要例外是流感病毒。

=== 以原核生物为宿主的病毒生活史

噬菌体的生活史是理解病毒如何影响其感染细胞的好模型，因为在真核病毒中也观察到类似过程，真核病毒可引起细胞立即死亡或建立潜伏或慢性感染。烈性噬菌体通常通过细胞裂解导致细胞死亡。另一方面，温和噬菌体可成为宿主染色体的一部分并与细胞基因组一起复制，直至被诱导产生新组装的病毒（子代病毒）。

==== 裂解周期

在烈性噬菌体的裂解周期中，噬菌体接管细胞，复制新噬菌体并摧毁细胞。T 偶数噬菌体是充分表征的烈性噬菌体类的好例子。噬菌体裂解周期有五个阶段（见图 2.74）。吸附是感染过程的第一阶段，噬菌体与特定细菌表面受体（如宿主表面的脂多糖和 OmpC 蛋白）相互作用。大多数噬菌体宿主范围狭窄，可感染一种细菌或一个物种内的一个菌株。这种独特识别可用于噬菌体疗法靶向治疗细菌感染，或用于噬菌体分型鉴定独特细菌亚种或菌株。感染的第二阶段是进入或穿入。这通过尾鞘收缩发生，尾鞘像皮下注射针一样将病毒基因组注入穿过细胞壁和膜。噬菌体头部和其余成分留在细菌外。

#figcetz("2.74", [烈性噬菌体仅显示此处所示的裂解周期。在裂解周期中，噬菌体复制并裂解宿主细胞], canvas({
  draw.rect((0, 0), (16.2, 4.8), fill: white, stroke: none)
  // ===== 阶段 1：吸附 =====
  draw.circle((1.65, 3.15), radius: (1.02, 0.62), fill: c-soft2, stroke: (paint: c-main, thickness: 1pt))
  draw.circle((2.15, 4.32), radius: 0.15, fill: c-accent, stroke: (paint: c-main-d, thickness: 0.7pt))
  draw.line((2.15, 4.17), (2.15, 4.02), stroke: (paint: c-main-d, thickness: 0.9pt))
  draw.line((2.03, 4.02), (2.27, 4.02), stroke: (paint: c-main-d, thickness: 0.8pt))
  draw.line((2.03, 4.02), (1.93, 3.86), stroke: (paint: c-main-d, thickness: 0.6pt))
  draw.line((2.27, 4.02), (2.37, 3.86), stroke: (paint: c-main-d, thickness: 0.6pt))
  draw.content((1.65, 3.15), text(size: 6.8pt, fill: c-main-d)[宿主细胞], anchor: "center")
  // ===== 阶段 2：穿入 =====
  draw.circle((4.87, 3.15), radius: (1.02, 0.62), fill: c-soft2, stroke: (paint: c-main, thickness: 1pt))
  draw.circle((5.37, 4.02), radius: 0.15, fill: c-accent, stroke: (paint: c-main-d, thickness: 0.7pt))
  draw.line((5.37, 3.87), (5.37, 3.77), stroke: (paint: c-main-d, thickness: 0.9pt))
  draw.line((5.25, 3.77), (5.49, 3.77), stroke: (paint: c-main-d, thickness: 0.8pt))
  draw.line((5.37, 3.68), (5.15, 3.38), (5.38, 3.10), (5.18, 2.82), stroke: (paint: c-amber, thickness: 1pt))
  draw.content((4.87, 3.15), text(size: 6.8pt, fill: c-main-d)[病毒 DNA], anchor: "center")
  // ===== 阶段 3：生物合成 =====
  draw.circle((8.09, 3.15), radius: (1.02, 0.62), fill: c-soft2, stroke: (paint: c-main, thickness: 1pt))
  draw.line((7.58, 3.38), (7.78, 3.08), (7.58, 2.80), stroke: (paint: c-amber, thickness: 1pt))
  draw.line((8.20, 3.42), (8.40, 3.12), (8.20, 2.82), stroke: (paint: c-amber, thickness: 1pt))
  draw.circle((7.82, 2.92), radius: 0.06, fill: c-accent, stroke: none)
  draw.circle((8.46, 3.28), radius: 0.06, fill: c-accent, stroke: none)
  draw.circle((8.10, 3.20), radius: 0.06, fill: c-accent, stroke: none)
  // ===== 阶段 4：成熟 =====
  draw.circle((11.31, 3.15), radius: (1.02, 0.62), fill: c-soft2, stroke: (paint: c-main, thickness: 1pt))
  draw.circle((10.78, 3.05), radius: 0.10, fill: c-accent, stroke: none)
  draw.line((10.78, 2.95), (10.78, 2.85), stroke: (paint: c-main-d, thickness: 0.7pt))
  draw.circle((11.27, 3.28), radius: 0.10, fill: c-accent, stroke: none)
  draw.line((11.27, 3.18), (11.27, 3.08), stroke: (paint: c-main-d, thickness: 0.7pt))
  draw.circle((11.78, 2.95), radius: 0.10, fill: c-accent, stroke: none)
  draw.line((11.78, 2.85), (11.78, 2.75), stroke: (paint: c-main-d, thickness: 0.7pt))
  draw.line((11.14, 2.90), (11.40, 2.90), stroke: (paint: c-main-d, thickness: 0.6pt))
  // ===== 阶段 5：裂解 =====
  draw.circle((14.53, 3.15), radius: (0.90, 0.54), fill: white, stroke: (paint: c-main, thickness: 1pt, dash: "dashed"))
  draw.circle((13.86, 3.99), radius: 0.13, fill: c-accent, stroke: none)
  draw.line((13.86, 3.86), (13.86, 3.76), stroke: (paint: c-main-d, thickness: 0.7pt))
  draw.circle((15.22, 3.98), radius: 0.13, fill: c-accent, stroke: none)
  draw.line((15.22, 3.85), (15.22, 3.75), stroke: (paint: c-main-d, thickness: 0.7pt))
  draw.circle((13.95, 2.40), radius: 0.13, fill: c-accent, stroke: none)
  draw.line((13.95, 2.27), (13.95, 2.17), stroke: (paint: c-main-d, thickness: 0.7pt))
  draw.circle((15.25, 2.42), radius: 0.13, fill: c-accent, stroke: none)
  draw.line((15.25, 2.29), (15.25, 2.19), stroke: (paint: c-main-d, thickness: 0.7pt))
  // ===== 阶段之间的箭头 =====
  draw.line((2.72, 3.15), (3.79, 3.15), stroke: (paint: c-accent, thickness: 1.1pt), mark: (end: ">", fill: c-accent))
  draw.line((5.94, 3.15), (7.01, 3.15), stroke: (paint: c-accent, thickness: 1.1pt), mark: (end: ">", fill: c-accent))
  draw.line((9.16, 3.15), (10.23, 3.15), stroke: (paint: c-accent, thickness: 1.1pt), mark: (end: ">", fill: c-accent))
  draw.line((12.38, 3.15), (13.45, 3.15), stroke: (paint: c-accent, thickness: 1.1pt), mark: (end: ">", fill: c-accent))
  // ===== 阶段标题与说明 =====
  draw.content((1.65, 1.98), text(size: 8pt, weight: "bold", fill: c-main-d, font: ("Noto Sans SC", "Times New Roman"))[① 吸附], anchor: "center")
  draw.content((1.65, 1.60), block(width: 2.95cm, { set par(leading: 0.58em, first-line-indent: 0pt); align(center, text(size: 7pt)[噬菌体附着宿主细胞表面]) }), anchor: "north")
  draw.content((4.87, 1.98), text(size: 8pt, weight: "bold", fill: c-main-d, font: ("Noto Sans SC", "Times New Roman"))[② 穿入], anchor: "center")
  draw.content((4.87, 1.60), block(width: 2.95cm, { set par(leading: 0.58em, first-line-indent: 0pt); align(center, text(size: 7pt)[病毒 DNA 进入宿主细胞]) }), anchor: "north")
  draw.content((8.09, 1.98), text(size: 8pt, weight: "bold", fill: c-main-d, font: ("Noto Sans SC", "Times New Roman"))[③ 生物合成], anchor: "center")
  draw.content((8.09, 1.60), block(width: 2.95cm, { set par(leading: 0.58em, first-line-indent: 0pt); align(center, text(size: 7pt)[DNA 复制与病毒蛋白合成]) }), anchor: "north")
  draw.content((11.31, 1.98), text(size: 8pt, weight: "bold", fill: c-main-d, font: ("Noto Sans SC", "Times New Roman"))[④ 成熟], anchor: "center")
  draw.content((11.31, 1.60), block(width: 2.95cm, { set par(leading: 0.58em, first-line-indent: 0pt); align(center, text(size: 7pt)[组装新的噬菌体颗粒]) }), anchor: "north")
  draw.content((14.53, 1.98), text(size: 8pt, weight: "bold", fill: c-main-d, font: ("Noto Sans SC", "Times New Roman"))[⑤ 裂解], anchor: "center")
  draw.content((14.53, 1.60), block(width: 2.95cm, { set par(leading: 0.58em, first-line-indent: 0pt); align(center, text(size: 7pt)[细胞裂解，释放新噬菌体]) }), anchor: "north")
}), width: 100%)

感染的第三阶段是新病毒成分的生物合成。进入宿主细胞后，病毒合成分病毒的核酸内切酶降解细菌染色体。然后它劫持宿主细胞复制、转录和翻译组装新病毒所需的病毒成分（壳粒、尾鞘、基板、尾丝和病毒酶）。聚合酶基因通常在周期早期表达，而衣壳和尾部蛋白在后期表达。在成熟阶段，产生新病毒体。为释放游离噬菌体，细菌细胞壁被孔素或溶菌酶等噬菌体蛋白破坏。最后阶段是释放新制造的噬菌体。成熟病毒在称为裂解的过程中从宿主细胞爆出，子代病毒释放到环境中感染新细胞。

==== 溶原周期

在溶原周期中，噬菌体基因组也通过吸附和穿入进入细胞。具有此类生活史的噬菌体的典型例子是 λ 噬菌体。在溶原周期中，噬菌体基因组不杀死宿主，而是整合入细菌染色体并成为宿主的一部分。整合的噬菌体基因组称为前噬菌体。带有前噬菌体的细菌宿主称为溶原菌。细菌被温和噬菌体感染的过程称为溶原性。温和噬菌体在细胞内处于潜伏或失活状态是典型的。当细菌复制其染色体时，它也复制噬菌体 DNA 并在繁殖过程中传递给新子细胞。噬菌体的存在可改变细菌的表型，因为它可带入额外基因（如可增加细菌毒力的毒素基因）。这种宿主表型变化称为溶原性转换或噬菌体转换。一些细菌（如#emph[霍乱弧菌]和#emph[肉毒梭菌]）在没有前噬菌体时毒力较弱。感染这些细菌的噬菌体在其基因组中携带毒素基因，当毒素基因表达时增强宿主的毒力。对于 #emph[V. cholera]，噬菌体编码的毒素可引起严重腹泻；对于 #emph[C. botulinum]，毒素可引起瘫痪。在溶原性期间，前噬菌体将持续存在于宿主染色体中直至诱导，诱导导致病毒基因组从宿主染色体切除。诱导发生后，温和噬菌体可经历裂解周期，然后在新感染的细胞中经历溶原性（见图 2.75）。

#figimg("2.75", [温和噬菌体具有裂解和溶原两种周期。在溶原周期中，噬菌体 DNA 整合入宿主基因组形成前噬菌体，并传递给随后世代的细胞。环境应激（如饥饿或暴露于毒性化学物质）可导致前噬菌体切除并进入裂解周期], "figures/2.75.jpg", width: 16.2cm)

=== 转导

转导发生于噬菌体在连续感染期间将细菌 DNA 从一个细菌转移至另一个细菌时。有两种转导类型：普遍性转导和局限性转导。在病毒复制的裂解周期中，病毒劫持宿主细胞，降解宿主染色体并制造更多病毒基因组。当它组装并将 DNA 包装入噬菌体头部时，包装偶尔会出错。它不包装病毒 DNA，而是取一段随机宿主 DNA 并插入衣壳。释放后，该病毒体将把前宿主的 DNA 注入新感染的宿主。遗传信息的无性转移可导致 DNA 重组发生，从而为新宿主提供新基因（如抗生素耐药基因或糖代谢基因）。普遍性转导发生于噬菌体在裂解周期转移随机细菌染色体 DNA 片段时。局限性转导发生于溶原周期结束时，当前噬菌体切除且噬菌体进入裂解周期。由于噬菌体整合入宿主基因组，前噬菌体可作为宿主的一部分复制。然而，某些条件（如紫外线暴露或化学暴露）刺激前噬菌体进行诱导，导致噬菌体从基因组切除、进入裂解周期并产生新噬菌体离开宿主细胞。在从宿主染色体切除过程中，噬菌体偶尔可移除病毒整合位点附近的一些细菌 DNA。来自整合位点一端或两端的噬菌体和宿主 DNA 被包装在衣壳内。从此处被转移至新感染的宿主。由于噬菌体转移的 DNA 不是随机包装的，而是整合位点附近的特定 DNA 片段，这种基因转移机制称为局限性转导（见图 2.76）。DNA 随后可与宿主染色体重组，赋予后者新特征。转导似乎在细菌进化过程中发挥重要作用，为它们提供无性交换遗传信息的机制。

#figimg("2.76", [该流程图说明局限性转导机制。整合的噬菌体切除时带入与其插入点相邻的一段 DNA。再感染新细菌时，噬菌体 DNA 连同从先前宿主获得的遗传物质一起整合], "figures/2.76.jpg", width: 16.2cm)

=== 以动物为宿主的病毒生活史

裂解性动物病毒遵循与噬菌体相似的感染阶段：吸附、穿入、生物合成、成熟和释放（见图 2.77）。然而，穿入、核酸生物合成和释放的机制在细菌病毒和动物病毒之间不同。与宿主受体结合后，动物病毒通过内吞（被宿主细胞吞入）或通过膜融合（病毒包膜与宿主细胞膜）进入。许多病毒具有宿主特异性，意味着它们只感染特定类型宿主；且大多数病毒只感染组织内特定类型细胞。这种特异性称为组织嗜性。这方面的例子包括脊髓灰质炎病毒（对脑和脊髓组织显示嗜性）或流感病毒（主要对呼吸道有嗜性）。

动物病毒并不总是使用正常的遗传信息流——从 DNA 到 RNA 到蛋白质——来表达其基因。一些病毒具有像细胞生物一样的 dsDNA 基因组，可遵循正常流程。然而，其他病毒可能具有 ssDNA、dsRNA 或 ssRNA 基因组。基因组的性质决定基因组如何复制并表达为病毒蛋白。如果基因组是 ssDNA，将使用宿主酶合成与基因组链互补的第二条链，从而产生 dsDNA。dsDNA 现在可类似宿主 DNA 进行复制、转录和翻译。

如果病毒基因组是 RNA，必须使用不同机制。RNA 基因组有三种类型：dsRNA、正（+）单链（+ssRNA）或负（−）单链 RNA（−ssRNA）。如果病毒具有 +ssRNA 基因组，可直接翻译制造病毒蛋白。病毒基因组 +ssRNA 作用类似细胞 mRNA。然而，如果病毒含 −ssRNA 基因组，宿主核糖体不能翻译它，直到 −ssRNA 被病毒 RNA 依赖性 RNA 聚合酶（RdRP）复制为 +ssRNA（见图 2.78）。RdRP 由病毒带入，可用于从原始 −ssRNA 基因组制造 +ssRNA。RdRP 也是 dsRNA 病毒复制的重要酶，因为它使用双链基因组的负链作为模板创建 +ssRNA。新合成的 +ssRNA 副本随后可由细胞核糖体翻译。

#figimg("2.77", [流感病毒是少数在细胞核中复制的 RNA 病毒之一。在流感病毒感染中，病毒糖蛋白将病毒附着于宿主上皮细胞。结果，病毒被吞入。制造病毒 RNA 和病毒蛋白并组装为新病毒体，通过出芽释放], "figures/2.77.jpg", width: 14.5cm)

#figimg("2.78", [RNA 病毒可含可直接被核糖体读取以合成病毒蛋白的 +ssRNA。含 −ssRNA 的病毒必须首先以 −ssRNA 为模板合成 +ssRNA，然后才能合成病毒蛋白], "figures/2.78.jpg", width: 13.1cm)

在逆转录病毒（+ssRNA 病毒）中观察到病毒核酸合成的另一种机制（见图 2.79）。HIV 等单链 RNA 病毒在衣壳内携带称为逆转录酶的特殊酶，利用 +ssRNA 基因组作为模板合成互补 ssDNA（cDNA）副本。然后 ssDNA 制成 dsDNA，可整合入宿主染色体并成为宿主永久部分。整合的病毒基因组称为原病毒。病毒现在可在宿主中长期存在以建立慢性感染。原病毒阶段类似于溶原周期中细菌感染的前噬菌体阶段。然而，与前噬菌体不同，原病毒在剪接进入基因组后不发生切除。

#figimg("2.79", [HIV，一种有包膜二十面体逆转录病毒，附着于免疫细胞的细胞表面受体并与细胞膜融合。病毒内容物释放入细胞，病毒酶将单链 RNA 基因组转化为 DNA 并整合入宿主基因组], "figures/2.79.jpg", width: 9.0cm)

=== 持续性感染

当病毒未从宿主系统完全清除而是留在感染者某些组织或器官中时，即发生持续感染。病毒可保持沉默或进行生产性感染而不严重伤害或杀死宿主。持续感染机制可能涉及病毒或宿主基因表达的调控或宿主免疫应答的改变。持续感染的两个主要类别是潜伏感染和慢性感染。引起潜伏感染的病毒例子包括单纯疱疹病毒（口唇和生殖器疱疹）、水痘-带状疱疹病毒（水痘和带状疱疹）和 EB 病毒（单核细胞增多症）。丙型肝炎病毒和 HIV 是引起长期慢性感染的两个病毒例子。

==== 潜伏感染

并非所有动物病毒都通过裂解周期进行复制。有些病毒能够在细胞内保持隐藏或休眠，这一过程称为潜伏。这些类型病毒称为潜伏病毒，可引起潜伏感染。在某些情况下，能够潜伏的病毒可能首先引起急性感染然后进入休眠。

例如，水痘-带状疱疹病毒感染全身许多细胞并引起水痘，特征为覆盖皮肤的疱疹性皮疹。感染后约 10 至 12 天，疾病消退，病毒进入休眠，在神经节内生活多年。在此期间，病毒不杀死神经细胞或继续复制。尚不清楚为什么病毒在神经细胞内停止复制并表达少量病毒蛋白，但在某些情况下，通常在多年休眠后，病毒被再激活并引起称为带状疱疹的新疾病（图 2.80）。水痘影响全身许多区域，而带状疱疹是起源于病毒休眠神经节的神经细胞特异性疾病。

#figimg("2.80", [（a）水痘-带状疱疹（引起水痘的病毒）在该透射电子显微照片中可见有包膜二十面体衣壳。其双链 DNA 基因组整合入宿主 DNA。（b）经过潜伏期后，病毒可以带状疱疹形式再激活，通常表现为身体一侧疼痛的局限性皮疹。依合理使用许可使用], "figures/2.80.png", width: 14.3cm)

潜伏病毒可通过作为宿主染色体外的环状病毒基因组分子存在而保持休眠。其他通过整合入宿主基因组成为原病毒。在休眠期间，病毒不引起任何疾病症状，可能难以检测。除非进行病毒诊断试验，患者可能不知道自己携带病毒。

==== 慢性感染

慢性感染是症状在长时间内反复或持续的疾病。如果身体无法清除病毒，一些病毒感染可为慢性。HIV 是产生慢性感染的病毒例子，通常在长期潜伏后。一旦人感染 HIV，此后可在组织中持续检测到病毒，但未治疗患者常多年无症状。然而，病毒通过几种干扰免疫功能的机制维持慢性持续，包括阻止病毒抗原在感染细胞表面表达、改变免疫细胞本身、限制病毒基因表达以及通过突变迅速改变病毒抗原。最终，免疫系统损伤导致疾病进展，导致获得性

=== 病毒生长曲线

#figimg("2.81", [噬菌体种群的一步生长曲线遵循三个步骤：1）接种，病毒体附着于宿主细胞；2）隐蔽期，病毒基因组进入；3）裂解释放，产生足够数量的新病毒体并从宿主细胞释放。裂解量是每个细菌产生的最大病毒体数], "figures/2.81.jpg", width: 13.8cm)

与细菌种群生长曲线不同，病毒种群在其生活史中的生长曲线不遵循 S 形曲线。在初始阶段，病毒接种物引起感染。在隐蔽期，病毒结合并穿入细胞，培养基中检测不到病毒体。病毒生长曲线与细菌生长曲线相比接下来出现的主要差异发生于病毒体从裂解的宿主细胞同时释放时。这种发生称为裂解释放，每个细菌释放的病毒体数称为裂解量。在噬菌体一步生长曲线中，宿主细胞裂解，向培养基释放许多病毒颗粒，导致病毒滴度（每单位体积病毒体数）非常陡峭上升。如果没有存活的宿主细胞，病毒颗粒在培养衰退期间开始降解（见图 2.81）。

=== 病毒的检测

无论培养方法如何，一旦病毒被引入完整宿主生物、胚胎或组织培养细胞，即可从感染宿主、胚胎或细胞系制备样本，用明场、电子或荧光显微镜进一步分析。细胞病变效应（CPE）是病毒感染引起的明显可观察细胞异常。CPE 可包括对容器表面附着丧失、细胞形状由扁平变为圆形、细胞核皱缩、细胞质空泡、细胞质膜融合和多核合胞体形成、细胞核或细胞质包涵体以及完全细胞裂解（见表 2.20）。

进一步的病理变化包括病毒破坏宿主基因组并将正常细胞改变为转化细胞，即与癌和肉瘤相关的细胞类型。CPE 的类型或严重程度取决于所涉及病毒的类型。表 2.20 列出了特定病毒的 CPE。

#tabwrap(table(
  columns: (0.28fr, 0.36fr, 0.36fr,),
  stroke: tstroke,
  inset: (x: 4.2pt, y: 3.4pt),
  align: (left + top),
  table.header(
  table.cell(colspan: 3, stroke: none, inset: (bottom: 3pt))[#align(center)[#tabcap("2.20", [特定病毒的细胞病变效应])]],
  table.cell(fill: c-soft, [#tcell([#strong[病毒]], size: 8.4pt, head: true)]), table.cell(fill: c-soft, [#tcell([#strong[细胞病变效应]], size: 8.4pt, head: true)]), table.cell(fill: c-soft, [#tcell([#strong[示例]], size: 8.4pt, head: true)]),
  ),
  table.cell([#tcell([#emph[Paramyxovirus]], size: 8.4pt, head: false)]), table.cell([#tcell([合胞体和浅淡嗜碱性胞质包涵体], size: 8.4pt, head: false)]), table.cell([#tcell([#box(image("../figures/table-2.20-part-1-300x265.png", height: 1.15cm))], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Poxvirus]], size: 8.4pt, head: false)]), table.cell([#tcell([粉红色嗜酸性胞质包涵体（箭头）和细胞肿胀], size: 8.4pt, head: false)]), table.cell([#tcell([#box(image("../figures/table-2.20-part-2-300x255.png", height: 1.15cm))], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Herpesvirus]], size: 8.4pt, head: false)]), table.cell([#tcell([胞质丝状化（箭头）和核包涵体（虚线箭头）], size: 8.4pt, head: false)]), table.cell([#tcell([#box(image("../figures/table-2.20-part-3-300x293.png", height: 1.15cm))], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Adenovirus]], size: 8.4pt, head: false)]), table.cell([#tcell([细胞增大、变圆和特征性“葡萄样”簇], size: 8.4pt, head: false)]), table.cell([#tcell([#box(image("../figures/table-2.20-part-4-300x287.png", height: 1.15cm))], size: 8.4pt, head: false)]),
))

==== 血凝试验

血清学试验用于检测患者血清中某些类型病毒的存在。血清可用于称为血凝试验的直接试验，以检测患者样本中特定类型病毒。血凝是红细胞凝集（聚集）。许多病毒产生称为血凝素的表面蛋白或刺突，能与红细胞膜上的受体结合并引起细胞凝集。血凝无需显微镜即可观察，但该方法并不总能区分感染性和非感染性病毒颗粒，因为二者均可凝集红细胞。

要使用血凝鉴定特定致病病毒，我们必须使用间接方法。患者免疫系统为对抗特定病毒产生的称为抗体的蛋白质，可用于与特定类型病毒独特相关的成分（如血凝素）结合。抗体与病毒上血凝素的结合随后阻止红细胞直接与病毒相互作用。因此当红细胞加入抗体包被的病毒时，不出现凝集；凝集已被抑制。我们称这类检测病毒特异性抗体的间接试验为血凝抑制（HAI）试验。HAI 可用于检测针对许多类型病毒的抗体，这些病毒可能在感染后数月甚至数年仍在引起或曾引起患者感染（见图 2.82）。

#figimg("2.82", [该图显示血凝试验的可能结果。A 行：红细胞不结合在一起并沉降到孔板底部；表现为孔中央的红点。B 行：许多病毒具有引起红细胞凝集的血凝素；所得血凝形成晶格结构，导致整个孔呈红色。C 行：将病毒特异性抗体、病毒和红细胞加入孔板。病毒特异性抗体抑制凝集，可见为孔底部的红点], "figures/2.82.jpg", width: 16.1cm)

==== 核酸扩增试验

核酸扩增试验（NAAT）在分子生物学中用于检测患者样本中病毒的独特核酸序列。聚合酶链反应（PCR）是一种 NAAT，用于检测患者组织或体液样本中病毒 DNA 的存在。PCR 是一种扩增（即合成许多拷贝）感兴趣的病毒 DNA 片段的技术。使用 PCR，称为引物的短核苷酸序列与病毒 DNA 的特定序列结合，从而能够鉴定病毒。

逆转录酶-PCR（RT-PCR）是一种用于检测 RNA 病毒存在的 NAAT。RT-PCR 与 PCR 不同之处在于使用逆转录酶（RT）从标本中少量病毒 RNA 制造 cDNA。然后 cDNA 可通过 PCR 扩增。PCR 和 RT-PCR 均用于检测和确认患者标本中病毒核酸的存在。

==== 酶免疫测定

酶免疫测定（EIA）依赖抗体检测并附着于称为抗原的特定生物分子的能力。检测抗体以高度特异性附着于目标抗原，即使处于可能复杂的生物分子混合物中。此类试验还包括附着于检测抗体的无色酶。酶作为检测抗体上的标签，可与无色底物相互作用，产生有色终产物。EIA 常依赖几层抗体捕获抗原并与抗原反应，所有这些都附着于膜过滤器（见图 2.83）。病毒抗原的 EIA 常作为初步筛查试验。如果结果阳性，进一步确认将需要敏感性更高的试验，如 Western 印迹或 NAAT。

#figimg("2.83", [类似于快速非处方妊娠试验，病毒抗原 EIA 需要将几滴稀释的患者血清或血浆施加于膜过滤器（1）。膜过滤器先前已被修饰并嵌入针对病毒抗原的抗体和内对照。向过滤器加入抗体结合物（2），在阳性试验情况下目标抗体附着于抗原。从过滤器洗去过量结合物（3）。加入底物（4）激活酶介导的反应以显示阳性试验的颜色变化], "figures/2.83.jpg", width: 8.7cm)

== 2.12　类病毒、病毒拟似体与朊粒

为发现先前未研究疾病的病原体而进行的研究尝试导致了与病毒截然不同的非生命病原体的发现。这些包括仅由 RNA 或仅由蛋白质组成的颗粒，尽管如此，它们能够以宿主为代价自我繁殖——与病毒的关键相似之处使它们能够引起疾病状态。迄今为止，这些发现包括类病毒、病毒拟似体和蛋白质性朊粒。

=== 朊粒

曾有一时，科学家认为任何感染性颗粒都必须含 DNA 或 RNA。然后，1982 年，研究痒病（绵羊的一种致命退行性疾病）的医学博士斯坦利·普鲁西纳发现该病由蛋白质性感染颗粒即朊粒引起。由于蛋白质是非细胞的且不含 DNA 或 RNA，普鲁西纳的发现最初遭到抵制和怀疑；然而，他的研究最终得到验证，他于 1997 年获得诺贝尔生理学或医学奖。

朊粒是细胞中发现的正常蛋白（PrPc）的错误折叠异常形式。这种异常朊蛋白（PrPsc）可由基因突变引起或自发发生，具有感染性，刺激其他内源性正常蛋白错误折叠，形成斑块（见图 2.84）。如今已知朊粒在人类和动物中引起各种形式的传染性海绵状脑病（TSE）。TSE 是一种影响脑和神经系统的罕见退行性疾病。异常蛋白的积累使脑组织变得像海绵，杀死脑细胞并在组织中形成孔洞，导致脑损伤、运动协调丧失和痴呆（见图 2.85）。感染者智力受损，变得不能移动或说话。无治愈方法，疾病进展迅速，最终在数月或数年内导致死亡。

#figimg("2.84", [内源性正常朊蛋白（PrPc）在遇到这种变异形式的蛋白时转化为致病形式（PrPsc）。PrPsc 可在脑组织中自发产生，尤其是在存在突变形式蛋白时，也可起源于食物中摄入的错误折叠朊粒，最终进入脑组织], "figures/2.84.jpg", width: 16.2cm)

#figimg("2.85", [克雅病（CJD）是一种导致神经组织变性的致命疾病。（a）这些脑扫描比较正常脑与 CJD 脑。（b）与正常脑相比，CJD 患者脑组织充满海绵样病变，由朊蛋白异常形成引起], "figures/2.85.jpg", width: 16.2cm)

人类 TSE 包括库鲁病、致死性家族性失眠症、Gerstmann-Straussler-Scheinker 病和克雅病（见图 2.85）。动物 TSE 包括疯牛病、痒病（绵羊和山羊中）和慢性消耗性疾病（麋鹿和鹿中）。TSE 可通过食用受污染肉类或动物饲料在动物间及从动物传播给人类。人间传播可通过遗传（GSS 和 CJD 常如此）或接触受污染组织（如输血或器官移植期间可能发生）。没有证据表明通过偶然接触感染者传播。表 2.21 列出了影响人类的 TSE 及其传播方式。

#tabwrap(table(
  columns: (0.47fr, 0.53fr,),
  stroke: tstroke,
  inset: (x: 4.2pt, y: 3.4pt),
  align: (left + top),
  table.header(
  table.cell(colspan: 2, stroke: none, inset: (bottom: 3pt))[#align(center)[#tabcap("2.21", [人类传染性海绵状脑病（TSE）。美国国家神经疾病和中风研究所“克雅病事实表”，http://www.ninds.nih.gov/disorders/cjd/detail\_cjd.htm（2015 年 12 月 31 日访问）。])]],
  table.cell(fill: c-soft, [#tcell([疾病], size: 8.4pt, head: true)]), table.cell(fill: c-soft, [#tcell([传播机制\*], size: 8.4pt, head: true)]),
  ),
  table.cell([#tcell([散发性 CJD（sCJD）], size: 8.4pt, head: false)]), table.cell([#tcell([未知；可能由体细胞突变导致正常朊蛋白（PrP）转变为异常形式], size: 8.4pt, head: false)]),
  table.cell([#tcell([变异型 CJD（vCJD）], size: 8.4pt, head: false)]), table.cell([#tcell([食用受污染牛产品以及继发性血源性传播], size: 8.4pt, head: false)]),
  table.cell([#tcell([家族性 CJD（fCJD）], size: 8.4pt, head: false)]), table.cell([#tcell([生殖系 PrP 基因突变], size: 8.4pt, head: false)]),
  table.cell([#tcell([医源性 CJD（iCJD）], size: 8.4pt, head: false)]), table.cell([#tcell([受污染神经外科器械、角膜移植、促性腺激素，以及继发性经输血传播], size: 8.4pt, head: false)]),
  table.cell([#tcell([库鲁病], size: 8.4pt, head: false)]), table.cell([#tcell([通过仪式性同类相食食用受感染肉类], size: 8.4pt, head: false)]),
  table.cell([#tcell([Gerstmann-Straussler-Scheinker 病（GSS）], size: 8.4pt, head: false)]), table.cell([#tcell([生殖系 PrP 基因突变], size: 8.4pt, head: false)]),
  table.cell([#tcell([致死性家族性失眠症（FFI）], size: 8.4pt, head: false)]), table.cell([#tcell([生殖系 PrP 基因突变], size: 8.4pt, head: false)]),
))

朊粒极难破坏，因为它们耐热、耐化学物质和耐辐射。即使标准灭菌程序也不能确保破坏这些颗粒。目前，TSE 病没有治疗或治愈方法，受污染肉类或受感染动物必须按照联邦指南处理以防止传播。

== 2.13　病原体如何致病

对于大多数传染病，准确鉴定病原体的能力是寻找或开出有效治疗的关键步骤。今天的医生、患者和研究人员在很大程度上归功于医生罗伯特·科赫（Robert Koch，1843–1910），他设计了确认疾病与特定病原体之间因果关系的系统方法。

=== 科赫法则

1884 年，科赫发表了四条法则（表 2.22），总结了他确定特定微生物是否为特定疾病病因的方法。科赫法则的每一条都代表一个标准，必须满足才能将疾病与病原体阳性关联。为确定是否满足标准，对实验动物进行试验，并比较健康动物和患病动物的培养物（图 2.86）。

#tabwrap(table(
  columns: (1.00fr,),
  stroke: tstroke,
  inset: (x: 4.2pt, y: 3.4pt),
  align: (left + top),
  table.header(
  table.cell(colspan: 1, stroke: none, inset: (bottom: 3pt))[#align(center)[#tabcap("2.22", [科赫法则])]],
  table.cell(fill: c-soft, [#tcell([科赫法则], size: 8.4pt, head: true)]),
  ),
  table.cell([#tcell([（1）疑似病原体必须在每一疾病病例中发现，且在健康个体中未发现。], size: 8.4pt, head: false)]),
  table.cell([#tcell([（2）疑似病原体能够分离并在纯培养中生长。], size: 8.4pt, head: false)]),
  table.cell([#tcell([（3）感染疑似病原体的健康试验对象必须出现与法则 1 中所见相同的疾病体征和症状。], size: 8.4pt, head: false)]),
  table.cell([#tcell([（4）必须从新宿主重新分离病原体，且必须与法则 2 中的病原体相同。], size: 8.4pt, head: false)]),
))

在许多方面，科赫法则对于我们目前对疾病原因的理解仍然核心。然而，微生物学的进展揭示了科赫标准的一些重要局限。科赫作出了几个我们现在知道在许多情况下不成立的假设。第一个涉及法则 1，假设病原体仅存在于患病个体而非健康个体中。这对许多病原体并不成立。

科赫的第二个错误假设是所有健康试验对象对疾病同样易感。我们现在知道个体对疾病并非同样易感。个体在其菌群以及任何给定时间的免疫系统状态方面都是独特的。常驻菌群的构成可影响个体对感染的易感性。正常菌群成员通过抑制短暂病原体生长在免疫中发挥重要作用。在某些情况下，菌群可阻止病原体建立感染；在其他情况下，它可能不完全预防感染，但可影响体征和症状的严重程度或类型。

#figimg("2.86", [使用科赫法则确认病原体是特定疾病病因的步骤], "figures/2.86.png", width: 15.3cm)

科赫还假设所有病原体都是可在纯培养中生长的微生物（法则 2），且动物可作为人类疾病的可靠模型。然而，我们现在知道并非所有病原体都能在纯培养中生长，且许多人类疾病不能在动物宿主中可靠复制。病毒和某些细菌（包括 #emph[Rickettsia] 和 #emph[Chlamydia]）是专性胞内病原体，只能在宿主细胞内生长。如果微生物不能培养，研究者无法通过法则 2。同样，没有合适的非人类宿主，研究者不得不故意感染人类来评估法则 3，这带来明显的伦理问题。艾滋病就是此类疾病的例子，因为人类免疫缺陷病毒（HIV）只在人类中引起疾病。

=== 分子科赫法则

1988 年，斯坦利·福尔科（Stanley Falkow，1934–）提出了修订形式的科赫法则，称为分子科赫法则。这些列于表 2.23 左列。分子科赫法则的前提不在于分离特定病原体的能力，而在于鉴定可能使生物致病的基因。

福尔科对科赫原始法则的修改不仅解释了胞内病原体引起的感染，还解释了通常非致病生物的致病菌株的存在。例如，#emph[大肠埃希菌]的主要形式是人类肠道正常菌群成员，通常被认为无害。然而，存在#emph[大肠埃希菌]的致病菌株，如产肠毒素#emph[大肠埃希菌]（ETEC）和肠出血性#emph[大肠埃希菌]（O157:H7）（EHEC）。我们现在知道 ETEC 和 EHEC 的存在是因为曾经无害的#emph[大肠埃希菌]获得了新基因，这些致病菌株现在能够产生毒素并引起疾病。

#tabwrap(table(
  columns: (0.40fr, 0.60fr,),
  stroke: tstroke,
  inset: (x: 4.2pt, y: 3.4pt),
  align: (left + top),
  table.header(
  table.cell(colspan: 2, stroke: none, inset: (bottom: 3pt))[#align(center)[#tabcap("2.23", [应用于 EHEC 的分子科赫法则])]],
  table.cell(fill: c-soft, [#tcell([分子科赫法则], size: 8.4pt, head: true)]), table.cell(fill: c-soft, [#tcell([应用于 EHEC], size: 8.4pt, head: true)]),
  ),
  table.cell([#tcell([（1）表型（疾病体征或症状）应仅与一个物种的致病菌株相关。], size: 8.4pt, head: false)]), table.cell([#tcell([EHEC 引起肠道炎症和腹泻，而非致病性#emph[大肠埃希菌]菌株不引起。], size: 8.4pt, head: false)]),
  table.cell([#tcell([（2）灭活与致病性相关的疑似基因应导致可测量的致病性丧失。], size: 8.4pt, head: false)]), table.cell([#tcell([EHEC 中的一个基因编码志贺毒素，一种抑制蛋白质合成的细菌毒素（毒物）。灭活该基因降低细菌引起疾病的能力。], size: 8.4pt, head: false)]),
  table.cell([#tcell([（3）无活性基因的回复应恢复疾病表型。], size: 8.4pt, head: false)]), table.cell([#tcell([通过将编码毒素的基因加回基因组（如用噬菌体或质粒），EHEC 的致病能力得到恢复。], size: 8.4pt, head: false)]),
))

=== 致病性与毒力

微生物因子引起疾病的能力称为#strong[致病性]，生物致病的程度称为#strong[毒力]。毒力是一个连续谱。一端是无毒力（无害）的生物，另一端是高度毒力的生物。高度毒力病原体引入身体后几乎总会导致疾病状态，有些甚至可在健康个体中引起多器官和身体系统衰竭。毒力较低的病原体可能引起初始感染，但不一定总引起严重疾病。低毒力病原体更可能导致轻微的疾病体征和症状，如低热、头痛或肌肉酸痛。一些个体甚至可能无症状。

#figimg("2.87", [类似这样的图用于通过绘制病原体浓度对感染试验动物死亡百分比来确定 LD50。在该例中，LD50 = 10\^4 个致病颗粒], "figures/2.87.png", width: 12.1cm)

病原体的毒力可使用实验室动物的对照实验定量。毒力的两个重要指标是半数感染剂量（ID50）和半数致死剂量（LD50），二者通常使用动物模型实验确定。ID50 是引起 50% 接种动物活动性感染所需的病原体细胞或病毒体数。LD50 是杀死 50% 感染动物所需的致病细胞、病毒体数或毒素量。为计算这些值，每组动物接种一系列已知数量之一的病原体细胞或病毒体。在如图 2.87 所示的图中，已感染（ID50）或死亡（LD50）动物的百分比对接种病原体浓度作图。图 2.87 表示来自测量病原体 LD50 的假想实验的数据图。对该图数据的解释表明，该病原体对试验动物的 LD50 为 10\^4 个病原体细胞或病毒体（取决于所研究病原体）。

表 2.24 列出了部分食源性病原体及其在人类中的 ID50 值（由流行病学数据和对人类志愿者的研究确定）。请记住这些是#emph[中位]值。个体的实际感染剂量可差异很大，取决于进入途径、宿主年龄、健康和免疫状态，以及环境和病原体特异性因素（如对胃酸性 pH 的敏感性）等因素。同样重要的是要注意病原体的感染剂量不一定与疾病严重程度相关。例如，仅单个 #emph[Salmonella enterica] 鼠伤寒血清型细胞即可导致活动性感染。所致疾病沙门菌胃肠炎或沙门菌病可引起恶心、呕吐和腹泻，但在健康成人中病死率低于 1%。相比之下，#emph[S. enterica] 伤寒血清型具有高得多的 ID50，通常需要多达 1,000 个细胞才能产生感染。然而，该血清型引起伤寒，一种更全身性和严重的疾病，在未治疗个体中病死率高达 10%。

#tabwrap(table(
  columns: (0.62fr, 0.38fr,),
  stroke: tstroke,
  inset: (x: 4.2pt, y: 3.4pt),
  align: (left + top),
  table.header(
  table.cell(colspan: 2, stroke: none, inset: (bottom: 3pt))[#align(center)[#tabcap("2.24", [部分食源性疾病 ID50（来源：美国食品药品监督管理局《Bad Bug Book, Foodborne Pathogenic Microorganisms and Natural Toxins》第 2 版。Silver Spring, MD：美国食品药品监督管理局；2012。）])]],
  table.cell(fill: c-soft, [#tcell([病原体], size: 8.4pt, head: true)]), table.cell(fill: c-soft, [#tcell([ID50], size: 8.4pt, head: true)]),
  ),
  table.cell(colspan: 2, [#tcell([#strong[病毒]], size: 8.4pt, head: false)]),
  table.cell([#tcell([甲型肝炎病毒], size: 8.4pt, head: false)]), table.cell([#tcell([10–100], size: 8.4pt, head: false)]),
  table.cell([#tcell([诺如病毒], size: 8.4pt, head: false)]), table.cell([#tcell([1–10], size: 8.4pt, head: false)]),
  table.cell([#tcell([轮状病毒], size: 8.4pt, head: false)]), table.cell([#tcell([10–100], size: 8.4pt, head: false)]),
  table.cell(colspan: 2, [#tcell([#strong[细菌]], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Escherichia coli]，肠出血性（EHEC，O157 血清型）], size: 8.4pt, head: false)]), table.cell([#tcell([10–100], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[E. coli]，肠侵袭性（EIEC）], size: 8.4pt, head: false)]), table.cell([#tcell([200–5,000], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[E. coli]，肠致病性（EPEC）], size: 8.4pt, head: false)]), table.cell([#tcell([10,000,000–10,000,000,000], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[E. coli]，产肠毒素（ETEC）], size: 8.4pt, head: false)]), table.cell([#tcell([10,000,000–10,000,000,000], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Salmonella enterica] 伤寒血清型], size: 8.4pt, head: false)]), table.cell([#tcell([\<1,000], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[S. enterica] 鼠伤寒血清型], size: 8.4pt, head: false)]), table.cell([#tcell([≥1], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Shigella dysenteriae]], size: 8.4pt, head: false)]), table.cell([#tcell([10–200], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Vibrio cholerae]（O139、O1 血清型）], size: 8.4pt, head: false)]), table.cell([#tcell([1,000,000], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[V. parahemolyticus]], size: 8.4pt, head: false)]), table.cell([#tcell([100,000,000], size: 8.4pt, head: false)]),
  table.cell(colspan: 2, [#tcell([#strong[原虫]], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Giardia lamblia]], size: 8.4pt, head: false)]), table.cell([#tcell([1], size: 8.4pt, head: false)]),
  table.cell([#tcell([#emph[Cryptosporidium parvum]], size: 8.4pt, head: false)]), table.cell([#tcell([10–100], size: 8.4pt, head: false)]),
))

=== 原发病原体与机会性病原体

病原体可分为原发病原体或机会性病原体。原发病原体可在宿主中引起疾病，无论宿主的常驻菌群或免疫系统如何。相比之下，机会性病原体只能在宿主防御（如身体保护屏障、免疫系统或正常菌群）受损的情况下引起疾病。对机会性感染易感的个体包括幼儿、老年人、孕妇、接受化疗患者、免疫缺陷者（如获得性免疫缺陷综合征［AIDS］）、术后康复患者以及保护屏障破损者（如严重伤口或烧伤）。

原发病原体的例子是肠出血性#emph[大肠埃希菌]（EHEC），它产生称为志贺毒素的毒力因子。该毒素抑制蛋白质合成，导致严重血性腹泻、炎症和肾衰竭，即使在免疫系统健康的患者中也是如此。另一方面，#emph[表皮葡萄球菌]是机会性病原体，是医院感染最常见的原因之一。#super[22] #emph[S. epidermidis] 是皮肤正常菌群成员，在皮肤上通常无毒力。然而，在医院中，它也可在手术期间插入体内的导管、植入物或其他装置上形成的生物膜中生长。一旦进入体内，#emph[S. epidermidis] 可引起心内膜炎等严重感染，并产生促进此类感染持续的毒力因子。

正常菌群的其他成员在某些条件下也可引起机会性感染。这常发生于无害寄居在身体一个部位的微生物最终进入不同身体系统并在那里引起疾病时。例如，通常存在于大肠的#emph[大肠埃希菌]若进入膀胱，可引起尿路感染。这是女性尿路感染的主要原因。

当身体环境改变导致特定微生物过度生长时，正常菌群成员也可引起疾病。例如，酵母#emph[念珠菌]是皮肤、口腔、肠和阴道正常菌群的一部分，但其种群受菌群中其他生物控制。然而，如果个体正在服用抗菌药物，通常抑制#emph[念珠菌]生长的细菌可被杀死，导致#emph[念珠菌]种群突然增长，而#emph[念珠菌]因是真菌不受抗菌药物影响。#emph[念珠菌]过度生长可表现为鹅口疮（口腔、咽喉和舌上生长）、阴道酵母菌感染或皮肤念珠菌病。其他情况也可为#emph[念珠菌]感染提供机会。未治疗的糖尿病可导致唾液葡萄糖浓度高，为#emph[念珠菌]生长提供最佳环境，导致鹅口疮。HIV、艾滋病和癌症患者中所见的免疫缺陷也导致鹅口疮发生率更高。阴道酵母菌感染可因月经或绝经期间雌激素水平下降而发生。阴道中乳杆菌可利用的糖原量由雌激素水平控制；当雌激素水平低时，乳杆菌产生较少乳酸。阴道 pH 随之升高允许#emph[念珠菌]在阴道中过度生长。

=== 发病机制阶段

要引起疾病，病原体必须成功完成发病机制的四个步骤或阶段：暴露（接触）、黏附（定植）、侵袭和感染。病原体必须能够进入宿主，行进至可建立感染的部位，逃避或克服宿主免疫应答，并对宿主造成损伤（即疾病）。在许多情况下，当病原体离开宿主并传播给新宿主时，循环完成。

==== 暴露

与潜在病原体的遭遇称为暴露或接触。我们吃的食物和我们触摸的物品都是我们可能接触潜在病原体的方式。然而，并非所有接触都导致感染和疾病。病原体要引起疾病，需要能够进入宿主组织。病原体可进入宿主组织的解剖部位称为侵入门户。这些是宿主细胞与外部环境直接接触的位置。主要侵入门户见图 2.88，包括皮肤、黏膜和胃肠外途径。

#figimg("2.88", [图示病原体可进入身体的不同侵入门户。除仅在妊娠期间存在的胎盘外，大多数侵入门户直接暴露于外部环境。], "figures/2.88.png", width: 13.8cm)

黏膜表面是微生物最重要的侵入门户；包括呼吸道、胃肠道和泌尿生殖道的黏膜。尽管大多数黏膜表面位于身体内部，但有些在各种身体开口处与外部皮肤连续，包括眼、鼻、口、尿道和肛门。

大多数病原体适合特定侵入门户。病原体的门户特异性由生物的环境适应及其分泌的酶和毒素决定。呼吸道和胃肠道是特别脆弱的侵入门户，因为含微生物的颗粒不断被吸入或摄入。

病原体也可通过皮肤和黏膜保护屏障的破损进入。以这种方式进入身体的病原体据说经胃肠外途径进入。例如，皮肤是对病原体的良好天然屏障，但皮肤破损（如伤口、昆虫叮咬、动物咬伤、针刺）可为微生物提供胃肠外侵入门户。

在孕妇中，胎盘通常阻止微生物从母体传给胎儿。然而，少数病原体能够穿过血胎盘屏障。引起食源性疾病李斯特菌病的革兰阳性菌#emph[单核细胞增生李斯特菌]就是一个例子，对胎儿构成严重风险，有时可导致自然流产。其他可穿过胎盘屏障感染胎儿的病原体统称为 TORCH（表 2.25）。

母婴传播在婴儿通过产道出生时也是一个问题。母亲有活动性衣原体或淋病感染的婴儿可能在阴道暴露于病原体，导致可致盲的眼部感染。为预防，标准做法是出生后不久给婴儿眼睛滴抗生素滴眼液。

#tabwrap(table(
  columns: (0.23fr, 0.27fr, 0.50fr,),
  stroke: tstroke,
  inset: (x: 4.2pt, y: 3.4pt),
  align: (left + top),
  table.header(
  table.cell(colspan: 3, stroke: none, inset: (bottom: 3pt))[#align(center)[#tabcap("2.25", [能够穿过胎盘屏障的病原体（TORCH 感染）])]],
  table.cell(fill: c-soft, [#tcell([], size: 8.4pt, head: true)]), table.cell(fill: c-soft, [#tcell([疾病], size: 8.4pt, head: true)]), table.cell(fill: c-soft, [#tcell([病原体], size: 8.4pt, head: true)]),
  ),
  table.cell([#tcell([#strong[T]], size: 8.4pt, head: false)]), table.cell([#tcell([弓形虫病], size: 8.4pt, head: false)]), table.cell([#tcell([#emph[Toxoplasma gondii]（原虫）], size: 8.4pt, head: false)]),
  table.cell([#tcell([#strong[O]\*], size: 8.4pt, head: false)]), table.cell([#tcell([梅毒#linebreak()水痘#linebreak()乙型肝炎#linebreak()HIV#linebreak()第五病（传染性红斑）], size: 8.4pt, head: false)]), table.cell([#tcell([#emph[Treponema pallidum]（细菌）#linebreak()水痘-带状疱疹病毒（人疱疹病毒 3 型）#linebreak()乙型肝炎病毒（嗜肝 DNA 病毒）#linebreak()逆转录病毒#linebreak()细小病毒 B19], size: 8.4pt, head: false)]),
  table.cell([#tcell([#strong[R]], size: 8.4pt, head: false)]), table.cell([#tcell([风疹（德国麻疹）], size: 8.4pt, head: false)]), table.cell([#tcell([披膜病毒], size: 8.4pt, head: false)]),
  table.cell([#tcell([#strong[C]], size: 8.4pt, head: false)]), table.cell([#tcell([巨细胞病毒], size: 8.4pt, head: false)]), table.cell([#tcell([人疱疹病毒 5 型], size: 8.4pt, head: false)]),
  table.cell([#tcell([#strong[H]], size: 8.4pt, head: false)]), table.cell([#tcell([疱疹], size: 8.4pt, head: false)]), table.cell([#tcell([单纯疱疹病毒（HSV）1 和 2 型], size: 8.4pt, head: false)]),
  table.cell(colspan: 3, [#tcell([\*TORCH 中的 O 代表“其他”。], size: 8.4pt, head: false)]),
))

==== 黏附

初始暴露后，病原体在侵入门户黏附。黏附一词指致病微生物利用黏附因子附着于身体细胞的能力，不同病原体使用各种机制附着于宿主组织细胞。

#figimg("2.89", [生物膜中细菌产生的糖萼使细胞能够附着于宿主组织和医疗器械，如此处所示的导管表面], "figures/2.89.png", width: 15.3cm)

称为黏附素的分子（蛋白质或碳水化合物）存在于某些病原体表面，并与宿主细胞上的特定受体（糖蛋白）结合。黏附素存在于细菌的菌毛和鞭毛、原虫的纤毛以及病毒的衣壳或膜上。原虫也可使用钩和倒刺进行黏附；病毒上的刺突蛋白也增强病毒黏附。糖萼（黏液层和荚膜）的产生（图 2.89）因其高糖和蛋白含量，也可使某些细菌病原体附着于细胞。

生物膜生长也可作为黏附因子。生物膜是产生糖萼（称为胞外聚合物，EPS）的细菌群落，使生物膜能够附着于表面。持续性#emph[铜绿假单胞菌]感染在囊性纤维化、烧伤创面和中耳感染（中耳炎）患者中常见，因为 #emph[P. aeruginosa] 产生生物膜。EPS 使细菌能够附着于宿主细胞，并使宿主更难物理清除病原体。EPS 不仅允许附着，还提供针对免疫系统和抗生素治疗的防护，阻止抗生素到达生物膜内的细菌细胞。此外，并非生物膜中所有细菌都快速生长；一些处于稳定期。由于抗生素对快速生长的细菌最有效，生物膜中的部分细菌受到保护而免受抗生素作用。#super[23]

==== 侵袭

一旦黏附成功，侵袭即可进行。侵袭涉及病原体在局部组织或身体中的播散。病原体可产生外酶或毒素，作为毒力因子使其在向身体深处扩散时定植并损伤宿主组织。病原体还可产生保护其免受免疫系统防御的毒力因子。病原体的特定毒力因子决定发生的组织损伤程度。图 2.90 显示 #emph[H. pylori] 侵袭胃组织，在进展过程中造成损伤。

#figimg("2.90", [#emph[H. pylori] 能够通过产生使其穿过覆盖上皮细胞的黏蛋白层的毒力因子侵入胃内衬], "figures/2.90.png", width: 15.1cm)

胞内病原体通过进入宿主细胞并繁殖实现侵袭。一些是专性胞内病原体（意味着它们只能在宿主细胞内繁殖），另一些是兼性胞内病原体（意味着它们可在宿主细胞内或外繁殖）。通过进入宿主细胞，胞内病原体能够逃避某些免疫系统机制，同时利用宿主细胞中的营养。

进入细胞可通过内吞发生。对于大多数类型宿主细胞，病原体使用两种不同内吞和进入机制之一。一种机制依赖病原体分泌的效应蛋白；这些效应蛋白触发进入宿主细胞。这是#emph[沙门菌]和#emph[志贺菌]侵袭肠上皮细胞时使用的方法。当这些病原体与肠上皮细胞接触时，它们分泌效应分子引起膜皱褶突起，将细菌细胞带入。该过程称为膜皱褶。第二种机制依赖病原体表面表达的表面蛋白与宿主细胞受体结合，导致进入。例如，#emph[假结核耶尔森菌]产生称为侵袭素的表面蛋白，与宿主细胞表面表达的 β-1 整合素结合。

一些宿主细胞（如白细胞和免疫系统的其他吞噬细胞）通过称为吞噬作用的过程主动内吞病原体。尽管吞噬作用允许病原体进入宿主细胞，但在大多数情况下，宿主细胞利用消化酶杀死并降解病原体。通常，当病原体被吞噬细胞摄入时，它被包裹在细胞质中的吞噬体内；吞噬体与溶酶体融合形成吞噬溶酶体，消化酶在此杀死病原体（见第 1.6 节）。然而，一些胞内病原体能够在吞噬细胞内生存和繁殖。例子包括#emph[单核细胞增生李斯特菌]和#emph[志贺菌]；这些细菌产生在吞噬体与溶酶体融合前裂解吞噬体的蛋白，使细菌逃逸到吞噬细胞细胞质中繁殖。#emph[结核分枝杆菌]、#emph[嗜肺军团菌]和 #emph[Salmonella] 属等细菌使用稍有不同的机制逃避被吞噬细胞消化。这些细菌阻止吞噬体与溶酶体融合，从而在吞噬体内保持存活并分裂。

==== 感染

侵袭后，病原体成功繁殖导致感染。根据感染范围，感染可描述为局部、病灶性或全身性。局部感染局限于身体小区域，通常靠近侵入门户。例如，被#emph[金黄色葡萄球菌]感染感染的毛囊可能导致感染部位周围疖肿，但细菌大部分局限于此小部位。涉及更广泛组织受累的局部感染其他例子包括局限于膀胱的尿路感染或局限于肺的肺炎。

在病灶性感染中，局部病原体或其产生的毒素可扩散至继发部位。例如，牙科洁治员用锐器划伤牙龈可导致口腔正常菌群#emph[链球菌]在牙龈局部感染。这些#emph[链球菌]随后可进入血流并前往身体其他部位，导致继发感染。

当感染播散至全身时，称为全身性感染。例如，水痘-带状疱疹病毒感染通常经上呼吸道黏膜进入。然后它播散至全身，导致与水痘相关的典型红色皮肤病变。由于这些病变不是初始感染部位，它们是全身性感染的征象。

有时原发感染（由一种病原体引起的初始感染）可导致另一种病原体的继发感染。例如，原发感染 HIV 患者的免疫系统受损，使患者更易患鹅口疮等继发疾病及其他机会性病原体引起的疾病。同样，流感病毒原发感染损害并降低肺防御机制，使患者更易受由#emph[流感嗜血杆菌]或#emph[肺炎链球菌]等细菌病原体引起的继发性肺炎感染。一些继发感染甚至可作为原发感染治疗的结果而发生。针对原发病原体的抗生素治疗可对正常菌群造成附带损伤，为机会性病原体创造开口。

=== 疾病传播

病原体要持续存在，必须使自己处于可传播给新宿主的位置，通过排出门户离开感染宿主（图 2.91）。与侵入门户一样，许多病原体适应使用特定排出门户。与侵入门户类似，最常见排出门户包括皮肤以及呼吸道、泌尿生殖道和胃肠道。咳嗽和打喷嚏可将病原体排出呼吸道。一个喷嚏可将数千病毒颗粒送入空气。分泌物和排泄物可将病原体运出其他排出门户。粪便、尿液、精液、阴道分泌物、泪液、汗液和脱落的皮肤细胞都可作为病原体离开身体的载体。依赖昆虫媒介传播的病原体在叮咬昆虫吸取的血液中离开身体。同样，一些病原体在针头抽取的血液中离开身体。

#figimg("2.91", [病原体通过不同排出门户离开感染宿主身体以感染新宿主], "figures/2.91.png", width: 16.2cm)

== 2.14　细菌和病毒病原体的毒力因子

一些病原体比其他病原体毒力更强。这是由于各个病原体产生的独特毒力因子决定了它们可能引起的疾病范围和严重程度。病原体的毒力因子由可使用分子科赫法则鉴定的基因编码。当编码毒力因子的基因失活时，病原体的毒力减弱。本节考察各种类型和具体例子毒力因子及其如何促成发病机制每一步。

=== 黏附的毒力因子

发病机制的前两步是暴露和黏附。回忆黏附素是发现于病原体表面、附着于宿主细胞受体的蛋白质或糖蛋白。黏附素发现于细菌、病毒、真菌和原虫病原体。细菌黏附素的一个例子是 1 型菌毛黏附素，一种发现于产肠毒素#emph[大肠埃希菌]（ETEC）菌毛尖端的分子。回忆菌毛是细胞表面的毛状蛋白刚毛。1 型菌毛黏附素允许 ETEC 细胞的菌毛附着于肠上皮细胞表达的甘露糖聚糖。表 2.26 列出了我们已讨论或将在本章后文见到的一些病原体中发现的常见黏附素。

#tabwrap(table(
  columns: (0.39fr, 0.20fr, 0.21fr, 0.20fr,),
  stroke: tstroke,
  inset: (x: 4.2pt, y: 3.4pt),
  align: (left + top),
  table.header(
  table.cell(colspan: 4, stroke: none, inset: (bottom: 3pt))[#align(center)[#tabcap("2.26", [部分细菌黏附素及其宿主附着位点])]],
  table.cell(fill: c-soft, [#tcell([病原体], size: 8.0pt, head: true)]), table.cell(fill: c-soft, [#tcell([疾病], size: 8.0pt, head: true)]), table.cell(fill: c-soft, [#tcell([黏附素], size: 8.0pt, head: true)]), table.cell(fill: c-soft, [#tcell([附着位点], size: 8.0pt, head: true)]),
  ),
  table.cell([#tcell([#emph[Streptococcus pyogenes]], size: 8.0pt, head: false)]), table.cell([#tcell([链球菌性咽炎], size: 8.0pt, head: false)]), table.cell([#tcell([蛋白 F], size: 8.0pt, head: false)]), table.cell([#tcell([呼吸道上皮细胞], size: 8.0pt, head: false)]),
  table.cell([#tcell([#emph[Streptococcus mutans]], size: 8.0pt, head: false)]), table.cell([#tcell([龋齿], size: 8.0pt, head: false)]), table.cell([#tcell([黏附素 P1], size: 8.0pt, head: false)]), table.cell([#tcell([牙齿], size: 8.0pt, head: false)]),
  table.cell([#tcell([#emph[Neisseria gonorrhoeae]], size: 8.0pt, head: false)]), table.cell([#tcell([淋病], size: 8.0pt, head: false)]), table.cell([#tcell([IV 型菌毛], size: 8.0pt, head: false)]), table.cell([#tcell([尿道上皮细胞], size: 8.0pt, head: false)]),
  table.cell([#tcell([#emph[产肠毒素大肠埃希菌]（ETEC）], size: 8.0pt, head: false)]), table.cell([#tcell([旅行者腹泻], size: 8.0pt, head: false)]), table.cell([#tcell([1 型菌毛], size: 8.0pt, head: false)]), table.cell([#tcell([肠上皮细胞], size: 8.0pt, head: false)]),
  table.cell([#tcell([#emph[Vibrio cholerae]], size: 8.0pt, head: false)]), table.cell([#tcell([霍乱], size: 8.0pt, head: false)]), table.cell([#tcell([N-甲基苯丙氨酸菌毛], size: 8.0pt, head: false)]), table.cell([#tcell([肠上皮细胞], size: 8.0pt, head: false)]),
))

=== 细菌外酶和毒素作为毒力因子

暴露和黏附后，发病机制的下一步是侵袭，可涉及酶和毒素。许多病原体通过进入血流实现侵袭，这是一种有效的播散方式，因为血管靠近体内每个细胞。这种播散机制的缺点在于血液也包含众多免疫系统成分。各种以 –emia 结尾的术语用于描述病原体在血流中的存在。血液中细菌的存在称为菌血症。涉及化脓菌的菌血症称为脓毒血症。血液中发现病毒时称为病毒血症。毒血症一词描述血液中发现毒素的情况。如果细菌既存在于血液中又繁殖，这种情况称为败血症。

#figimg("2.92", [该患者右手组织水肿。当细菌引起免疫细胞释放促炎分子且这些分子引起血管通透性增加，使液体从血流逃逸进入组织时，可发生此类肿胀], "figures/2.92.png", width: 14.6cm)

败血症患者被描述为脓毒性的，可导致休克，即危及生命的血压下降（收缩压 \<90 mm Hg），阻止细胞和器官获得足够氧和营养。一些细菌可通过释放毒素（可引起组织损伤的毒力因子）导致休克和低血压。革兰阴性菌被免疫系统吞噬细胞吞噬，吞噬细胞随后释放肿瘤坏死因子，一种参与炎症和发热的分子。肿瘤坏死因子与毛细血管结合增加其通透性，使液体从血管进入组织，引起肿胀或水肿（图 2.92）。高浓度肿瘤坏死因子时，炎症反应严重，循环系统丢失足够液体使血压降至危险低水平。这可有严重后果，因为心脏、肺和肾依赖正常血压才能正常功能；因此，可发生多器官衰竭、休克和死亡。

==== 外酶

一些病原体产生胞外酶（外酶），使其能够侵入宿主细胞和更深部组织。外酶有广泛靶点。表 2.27 列出了一些外酶的一般类别及相关病原体。这些外酶各自在特定组织结构的背景下发挥作用以促进侵袭或支持自身生长并防御免疫系统。例如，透明质酸酶 S 是由#emph[金黄色葡萄球菌]、#emph[化脓性链球菌]和#emph[产气荚膜梭菌]等病原体产生的酶，降解糖苷透明质酸（玻尿酸），后者充当结缔组织中相邻细胞间的细胞间黏合剂（图 2.93）。这允许病原体穿过侵入门户处的组织层并在身体其他部位播散（图 2.93）。

#tabwrap(table(
  columns: (0.18fr, 0.42fr, 0.40fr,),
  stroke: tstroke,
  inset: (x: 4.2pt, y: 3.4pt),
  align: (left + top),
  table.header(
  table.cell(colspan: 3, stroke: none, inset: (bottom: 3pt))[#align(center)[#tabcap("2.27", [部分外酶类别及其靶点])]],
  table.cell(fill: c-soft, [#tcell([类别], size: 8.4pt, head: true)]), table.cell(fill: c-soft, [#tcell([示例], size: 8.4pt, head: true)]), table.cell(fill: c-soft, [#tcell([功能], size: 8.4pt, head: true)]),
  ),
  table.cell([#tcell([糖水解酶], size: 8.4pt, head: false)]), table.cell([#tcell([#emph[Staphylococcus aureus] 中的透明质酸酶 S], size: 8.4pt, head: false)]), table.cell([#tcell([降解将细胞黏合在一起的透明质酸以促进通过组织扩散], size: 8.4pt, head: false)]),
  table.cell([#tcell([核酸酶], size: 8.4pt, head: false)]), table.cell([#tcell([#emph[S. aureus] 产生的 DNAse], size: 8.4pt, head: false)]), table.cell([#tcell([降解垂死细胞（细菌和宿主细胞）释放的可捕获细菌的 DNA，从而促进扩散], size: 8.4pt, head: false)]),
  table.cell([#tcell([磷脂酶], size: 8.4pt, head: false)]), table.cell([#tcell([#emph[Bacillus anthracis] 的磷脂酶 C], size: 8.4pt, head: false)]), table.cell([#tcell([降解宿主细胞磷脂双分子层引起细胞裂解，并降解吞噬体膜以逃逸至细胞质], size: 8.4pt, head: false)]),
  table.cell([#tcell([蛋白酶], size: 8.4pt, head: false)]), table.cell([#tcell([#emph[Clostridium perfringens] 中的胶原酶], size: 8.4pt, head: false)]), table.cell([#tcell([降解结缔组织中的胶原以促进扩散], size: 8.4pt, head: false)]),
))

#figimg("2.93", [（a）透明质酸是发现于连接相邻细胞的表皮层中的聚合物。（b）细菌产生的透明质酸酶降解细胞外基质中的这种黏附聚合物，允许通过原本受阻的细胞间通道], "figures/2.93.png", width: 15.3cm)

病原体产生的核酸酶，如 #emph[S. aureus] 产生的 DNAse，降解胞外 DNA 作为逃逸和通过组织扩散的手段。当细菌和宿主细胞在感染部位死亡时，它们裂解并释放胞内内容物。DNA 染色体是最大的胞内分子，大量胞外 DNA 可捕获细菌并阻止其扩散。#emph[S. aureus] 产生 DNAse 降解胞外 DNA 网以便逃逸并扩散至邻近组织。该策略也被 #emph[S. aureus] 和其他病原体用于降解并逃逸免疫系统吞噬细胞产生的用于捕获细菌的胞外 DNA 网。

降解细胞膜磷脂的酶称为磷脂酶。它们的作用在作用于磷脂类型以及酶切分子位置方面具有特异性。炭疽病原体#emph[炭疽芽孢杆菌]产生磷脂酶 C。当#emph[炭疽芽孢杆菌]被免疫系统吞噬细胞摄入时，磷脂酶 C 在吞噬体与溶酶体融合前降解吞噬体膜，使病原体逃逸到细胞质并繁殖。磷脂酶还可靶向吞噬细胞内包围吞噬体的膜。如本章前面所述，这是#emph[单核细胞增生李斯特菌]和 #emph[Rickettsia] 等胞内病原体用于逃逸吞噬体并在吞噬细胞细胞质中繁殖的机制。磷脂酶在细菌毒力中的作用不限于吞噬体逃逸。许多病原体产生磷脂酶，作用为降解细胞膜并引起靶细胞裂解。这些磷脂酶参与红细胞、白细胞和组织细胞的裂解。

细菌病原体还产生各种蛋白消化酶或蛋白酶。蛋白酶可根据其底物靶点分类（如丝氨酸蛋白酶靶向含丝氨酸的蛋白质），或根据其活性位点是否含金属分类（如锌金属蛋白酶含锌离子，是酶活性所必需的）。

==== 毒素

除胞外酶外，某些病原体能够产生毒素，即协助其侵袭和损伤组织的生物毒物。病原体产生毒素损伤宿主细胞的能力称为产毒性。

毒素可分为内毒素或外毒素。革兰阴性菌外膜上发现的脂多糖（LPS）称为内毒素（图 2.94）。在感染和疾病期间，革兰阴性菌病原体在细胞死亡（导致膜解体）时或在细菌进行二分裂时释放内毒素。内毒素的脂质成分脂质 A 负责 LPS 分子的毒性特性。脂质 A 在不同革兰阴性菌属之间相对保守；因此，无论革兰阴性病原体如何，脂质 A 的毒性特性相似。类似于肿瘤坏死因子的方式，脂质 A 触发免疫系统炎症应答（见第 1.7 节）。如果体内内毒素浓度低，炎症应答可为宿主提供有效防御感染；另一方面，血液中高浓度内毒素可引起过度炎症应答，导致血压严重下降、多器官衰竭和死亡。

#figimg("2.94", [脂多糖由脂质 A、核心糖脂和 O 特异性多糖侧链组成。脂质 A 是促进炎症和发热的毒性成分], "figures/2.94.png", width: 15.3cm)

检测内毒素的经典方法是使用鲎变形细胞溶解物（LAL）试验。在该程序中，鲎（#emph[Limulus polyphemus]）的血细胞（变形细胞）与患者血清混合。变形细胞对任何内毒素的存在作出反应。该反应可通过产色（颜色）或寻找血清内凝血（凝块反应）观察。已使用的替代方法是酶联免疫吸附试验（ELISA），使用抗体检测内毒素的存在。

与内毒素的毒性脂质 A 不同，外毒素是由多种活致病菌产生的蛋白分子。尽管一些革兰阴性病原体产生外毒素，大多数由革兰阳性病原体产生。外毒素在几个其他关键特征上与内毒素不同，总结于表 2.28。内毒素释放时刺激一般全身性炎症应答，相比之下，外毒素在作用及其相互作用的细胞上特异性强得多。每种外毒素靶向特定细胞上的特定受体，并通过独特分子机制损伤那些细胞。内毒素在高温下保持稳定，需要 121 °C（250 °F）加热 45 分钟才能灭活。相比之下，大多数外毒素因其蛋白结构对热不稳定，许多在高于 41 °C（106 °F）的温度下变性（失活）。如前所述，内毒素在极高浓度下可刺激致命炎症应答，其测得 LD50 为 0.24 mg/kg。相比之下，极低浓度外毒素即可致死。例如，引起肉毒中毒的肉毒毒素 LD50 为 0.000001 mg/kg（比内毒素致死性强 240,000 倍）。

#tabwrap(table(
  columns: (0.27fr, 0.30fr, 0.42fr,),
  stroke: tstroke,
  inset: (x: 4.2pt, y: 3.4pt),
  align: (left + top),
  table.header(
  table.cell(colspan: 3, stroke: none, inset: (bottom: 3pt))[#align(center)[#tabcap("2.28", [细菌产生的内毒素和外毒素比较])]],
  table.cell(fill: c-soft, [#tcell([特征], size: 8.4pt, head: true)]), table.cell(fill: c-soft, [#tcell([内毒素], size: 8.4pt, head: true)]), table.cell(fill: c-soft, [#tcell([外毒素], size: 8.4pt, head: true)]),
  ),
  table.cell([#tcell([来源], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阴性菌], size: 8.4pt, head: false)]), table.cell([#tcell([革兰阳性菌（主要）和革兰阴性菌], size: 8.4pt, head: false)]),
  table.cell([#tcell([组成], size: 8.4pt, head: false)]), table.cell([#tcell([脂多糖的脂质 A 成分], size: 8.4pt, head: false)]), table.cell([#tcell([蛋白质], size: 8.4pt, head: false)]),
  table.cell([#tcell([对宿主的影响], size: 8.4pt, head: false)]), table.cell([#tcell([一般全身性炎症和发热症状], size: 8.4pt, head: false)]), table.cell([#tcell([对细胞的特异性损伤，取决于受体介导的细胞靶向和特定作用机制], size: 8.4pt, head: false)]),
  table.cell([#tcell([热稳定性], size: 8.4pt, head: false)]), table.cell([#tcell([热稳定], size: 8.4pt, head: false)]), table.cell([#tcell([大多数对热不稳定，但一些热稳定], size: 8.4pt, head: false)]),
  table.cell([#tcell([LD#sub[50]], size: 8.4pt, head: false)]), table.cell([#tcell([高], size: 8.4pt, head: false)]), table.cell([#tcell([低], size: 8.4pt, head: false)]),
))

外毒素可根据其靶点分为三类：胞内靶向、膜破坏和超抗原。表 2.29 提供这三类中充分表征的毒素例子。

胞内靶向毒素包含两个成分：A 为活性，B 为结合。因此，这类毒素称为 A-B 外毒素（图 2.95）。B 成分负责毒素的细胞特异性，并介导毒素初始附着于特定细胞表面受体。一旦 A-B 毒素与宿主细胞结合，它通过内吞被带入细胞并包裹在液泡中。随着液泡酸化，A 和 B 亚基分离。A 亚基随后进入细胞质并干扰其靶向的特定内部细胞功能。

#tabwrap(table(
  columns: (0.07fr, 0.19fr, 0.44fr, 0.31fr,),
  stroke: tstroke,
  inset: (x: 4.2pt, y: 3.4pt),
  align: (left + top),
  table.header(
  table.cell(colspan: 4, stroke: none, inset: (bottom: 3pt))[#align(center)[#tabcap("2.29", [一些常见外毒素及相关细菌病原体])]],
  table.cell(fill: c-soft, [#tcell([类别], size: 8.0pt, head: true)]), table.cell(fill: c-soft, [#tcell([示例], size: 8.0pt, head: true)]), table.cell(fill: c-soft, [#tcell([病原体], size: 8.0pt, head: true)]), table.cell(fill: c-soft, [#tcell([机制与疾病], size: 8.0pt, head: true)]),
  ),
  table.cell(rowspan: 4, [#tcell([胞内靶向毒素], size: 8.0pt, head: false)]), table.cell([#tcell([霍乱毒素], size: 8.0pt, head: false)]), table.cell([#tcell([#emph[Vibrio cholerae]], size: 8.0pt, head: false)]), table.cell([#tcell([激活肠细胞中腺苷酸环化酶，引起环磷酸腺苷（cAMP）水平升高以及液体和电解质分泌出细胞，导致腹泻], size: 8.0pt, head: false)]),
  table.cell([#tcell([破伤风毒素], size: 8.0pt, head: false)]), table.cell([#tcell([#emph[Clostridium tetani]], size: 8.0pt, head: false)]), table.cell([#tcell([抑制中枢神经系统抑制性神经递质释放，引起痉挛性瘫痪], size: 8.0pt, head: false)]),
  table.cell([#tcell([肉毒毒素], size: 8.0pt, head: false)]), table.cell([#tcell([#emph[Clostridium botulinum]], size: 8.0pt, head: false)]), table.cell([#tcell([抑制神经元释放神经递质乙酰胆碱，导致弛缓性麻痹], size: 8.0pt, head: false)]),
  table.cell([#tcell([白喉毒素], size: 8.0pt, head: false)]), table.cell([#tcell([#emph[Corynebacterium diphtheriae]], size: 8.0pt, head: false)]), table.cell([#tcell([抑制蛋白质合成，导致细胞死亡], size: 8.0pt, head: false)]),
  table.cell(rowspan: 6, [#tcell([膜破坏毒素], size: 8.0pt, head: false)]), table.cell([#tcell([链球菌溶血素], size: 8.0pt, head: false)]), table.cell([#tcell([#emph[Streptococcus pyogenes]], size: 8.0pt, head: false)]), table.cell(rowspan: 3, [#tcell([在细胞膜中组装成孔的蛋白质，破坏其功能并杀死细胞], size: 8.0pt, head: false)]),
  table.cell([#tcell([肺炎球菌溶血素], size: 8.0pt, head: false)]), table.cell([#tcell([#emph[Streptococcus pneumoniae]], size: 8.0pt, head: false)]),
  table.cell([#tcell([α 毒素], size: 8.0pt, head: false)]), table.cell([#tcell([#emph[Staphylococcus aureus]], size: 8.0pt, head: false)]),
  table.cell([#tcell([α 毒素], size: 8.0pt, head: false)]), table.cell([#tcell([#emph[Clostridium perfringens]], size: 8.0pt, head: false)]), table.cell(rowspan: 3, [#tcell([降解细胞膜磷脂的磷脂酶，破坏膜功能并杀死细胞], size: 8.0pt, head: false)]),
  table.cell([#tcell([磷脂酶 C], size: 8.0pt, head: false)]), table.cell([#tcell([#emph[Pseudomonas aeruginosa]], size: 8.0pt, head: false)]),
  table.cell([#tcell([β 毒素], size: 8.0pt, head: false)]), table.cell([#tcell([#emph[Staphylococcus aureus]], size: 8.0pt, head: false)]),
  table.cell(rowspan: 3, [#tcell([超抗原], size: 8.0pt, head: false)]), table.cell([#tcell([中毒性休克综合征毒素], size: 8.0pt, head: false)]), table.cell([#tcell([#emph[Staphylococcus aureus]], size: 8.0pt, head: false)]), table.cell(rowspan: 3, [#tcell([刺激免疫系统细胞过度活化并释放细胞因子（化学介质）。结果导致危及生命的发热、炎症和休克。], size: 8.0pt, head: false)]),
  table.cell([#tcell([链球菌促有丝分裂外毒素], size: 8.0pt, head: false)]), table.cell([#tcell([#emph[Streptococcus pyogenes]], size: 8.0pt, head: false)]),
  table.cell([#tcell([链球菌致热毒素], size: 8.0pt, head: false)]), table.cell([#tcell([#emph[Streptococcus pyogenes]], size: 8.0pt, head: false)]),
))

#figcetz("2.95", [（a）在 A-B 毒素中，B 成分通过与特定细胞表面受体相互作用与宿主细胞结合。（b）毒素通过内吞被带入。（c）一旦进入液泡内，A 成分（活性成分）与 B 成分分离，A 成分进入细胞质], canvas({
  draw.rect((0, 0), (15.8, 4.65), fill: white, stroke: none)
  // ===== 通用：细胞膜与细胞质区域 =====
  // 面板 a
  draw.rect((0.65, 2.10), (5.15, 3.28), fill: c-soft2, stroke: none)
  draw.line((0.65, 3.28), (5.15, 3.28), stroke: (paint: c-main, thickness: 1.6pt))
  draw.line((0.65, 3.16), (5.15, 3.16), stroke: (paint: c-main, thickness: 0.7pt))
  draw.content((1.30, 2.58), text(size: 7pt, fill: c-main-d)[细胞质], anchor: "center")
  draw.content((4.72, 3.52), text(size: 7pt, fill: c-main-d)[细胞膜], anchor: "center")
  // 受体
  draw.line((2.90, 3.20), (2.90, 3.58), stroke: (paint: c-main-d, thickness: 1.2pt))
  draw.line((2.90, 3.58), (2.76, 3.76), stroke: (paint: c-main-d, thickness: 1.2pt))
  draw.line((2.90, 3.58), (3.04, 3.76), stroke: (paint: c-main-d, thickness: 1.2pt))
  // B 亚基与受体结合，A 亚基相连
  draw.circle((2.90, 3.94), radius: 0.17, fill: c-accent, stroke: (paint: c-main-d, thickness: 0.7pt))
  draw.content((2.90, 3.94), text(size: 7pt, fill: white, weight: "bold")[B], anchor: "center")
  draw.line((2.90, 4.11), (2.90, 4.22), stroke: (paint: c-main-d, thickness: 0.8pt))
  draw.circle((2.90, 4.38), radius: 0.17, fill: c-amber, stroke: (paint: c-main-d, thickness: 0.7pt))
  draw.content((2.90, 4.38), text(size: 7pt, fill: white, weight: "bold")[A], anchor: "center")
  draw.content((3.52, 3.94), text(size: 7pt, fill: c-main-d)[受体], anchor: "west")
  // 面板 b
  draw.rect((5.95, 2.10), (10.45, 3.28), fill: c-soft2, stroke: none)
  draw.line((5.95, 3.28), (10.45, 3.28), stroke: (paint: c-main, thickness: 1.6pt))
  draw.line((5.95, 3.16), (10.45, 3.16), stroke: (paint: c-main, thickness: 0.7pt))
  // 内吞形成的液泡
  draw.circle((8.20, 2.65), radius: 0.52, fill: white, stroke: (paint: c-main, thickness: 1pt))
  draw.circle((8.20, 2.65), radius: 0.43, fill: c-soft, stroke: none)
  draw.circle((8.20, 2.58), radius: 0.13, fill: c-accent, stroke: none)
  draw.content((8.20, 2.58), text(size: 5.5pt, fill: white, weight: "bold")[B], anchor: "center")
  draw.circle((8.20, 2.98), radius: 0.13, fill: c-amber, stroke: none)
  draw.content((8.20, 2.98), text(size: 5.5pt, fill: white, weight: "bold")[A], anchor: "center")
  draw.line((8.20, 2.45), (8.20, 3.22), stroke: (paint: c-main-d, thickness: 0.9pt), mark: (end: ">", fill: c-main-d))
  draw.content((6.40, 2.58), text(size: 7pt, fill: c-main-d)[细胞质], anchor: "center")
  draw.content((9.78, 3.52), text(size: 7pt, fill: c-main-d)[细胞膜], anchor: "center")
  // 面板 c
  draw.rect((11.25, 2.10), (15.75, 3.28), fill: c-soft2, stroke: none)
  draw.line((11.25, 3.28), (15.75, 3.28), stroke: (paint: c-main, thickness: 1.6pt))
  draw.line((11.25, 3.16), (15.75, 3.16), stroke: (paint: c-main, thickness: 0.7pt))
  // 酸性液泡，B 亚基仍与受体结合
  draw.circle((12.55, 2.64), radius: 0.50, fill: white, stroke: (paint: c-main, thickness: 1pt))
  draw.circle((12.55, 2.64), radius: 0.41, fill: c-soft, stroke: none)
  draw.line((12.55, 2.22), (12.55, 2.52), stroke: (paint: c-main-d, thickness: 1pt))
  draw.line((12.55, 2.52), (12.42, 2.68), stroke: (paint: c-main-d, thickness: 1pt))
  draw.line((12.55, 2.52), (12.68, 2.68), stroke: (paint: c-main-d, thickness: 1pt))
  draw.circle((12.55, 2.82), radius: 0.14, fill: c-accent, stroke: none)
  draw.content((12.55, 2.82), text(size: 5.5pt, fill: white, weight: "bold")[B], anchor: "center")
  draw.content((11.62, 2.68), text(size: 6.3pt, fill: c-accent)[H⁺], anchor: "center")
  // A 亚基进入细胞质
  draw.circle((14.15, 2.66), radius: 0.17, fill: c-amber, stroke: (paint: c-main-d, thickness: 0.7pt))
  draw.content((14.15, 2.66), text(size: 7pt, fill: white, weight: "bold")[A], anchor: "center")
  draw.line((13.08, 2.64), (13.88, 2.64), stroke: (paint: c-amber, thickness: 1.2pt), mark: (end: ">", fill: c-amber))
  draw.content((14.95, 2.58), text(size: 7pt, fill: c-main-d)[细胞质], anchor: "center")
  draw.content((15.08, 3.52), text(size: 7pt, fill: c-main-d)[细胞膜], anchor: "center")
  // 面板箭头
  draw.line((5.38, 2.74), (5.74, 2.74), stroke: (paint: c-accent, thickness: 1.1pt), mark: (end: ">", fill: c-accent))
  draw.line((10.68, 2.74), (11.04, 2.74), stroke: (paint: c-accent, thickness: 1.1pt), mark: (end: ">", fill: c-accent))
  // 面板标题与说明
  draw.content((2.90, 1.72), text(size: 8pt, weight: "bold", fill: c-main-d, font: ("Noto Sans SC", "Times New Roman"))[（a）结合], anchor: "center")
  draw.content((2.90, 1.34), block(width: 4.2cm, { set par(leading: 0.58em, first-line-indent: 0pt); align(center, text(size: 7pt)[B 亚基与宿主细胞表面受体结合]) }), anchor: "north")
  draw.content((8.20, 1.72), text(size: 8pt, weight: "bold", fill: c-main-d, font: ("Noto Sans SC", "Times New Roman"))[（b）内吞], anchor: "center")
  draw.content((8.20, 1.34), block(width: 4.2cm, { set par(leading: 0.58em, first-line-indent: 0pt); align(center, text(size: 7pt)[毒素被内吞进入液泡]) }), anchor: "north")
  draw.content((13.50, 1.72), text(size: 8pt, weight: "bold", fill: c-main-d, font: ("Noto Sans SC", "Times New Roman"))[（c）A 亚基进入细胞质], anchor: "center")
  draw.content((13.50, 1.34), block(width: 4.2cm, { set par(leading: 0.58em, first-line-indent: 0pt); align(center, text(size: 7pt)[液泡酸化，A 亚基分离并进入细胞质]) }), anchor: "north")
}), width: 100%)

#figimg("2.96", [白喉毒素抑制蛋白质合成的机制。A 亚基通过转移 ADP-核糖使延伸因子 2 失活。这停止蛋白质延伸，抑制蛋白质合成并杀死细胞], "figures/2.96.png", width: 14.1cm)

A-B 毒素的四个独特例子是白喉、霍乱、肉毒和破伤风毒素。白喉毒素由革兰阳性菌#emph[白喉棒状杆菌]产生，是鼻咽和皮肤白喉的病原体。白喉毒素 A 亚基分离并进入细胞质后，促进将二磷酸腺苷（ADP）-核糖转移至蛋白质合成所需的延伸因子蛋白（EF-2）上。因此，白喉毒素抑制宿主细胞蛋白质合成，最终杀死细胞（图 2.96）。

霍乱毒素是由革兰阴性菌#emph[霍乱弧菌]产生的肠毒素，由一个 A 亚基和五个 B 亚基组成。霍乱毒素的作用机制复杂。B 亚基与小肠肠上皮细胞上的受体结合。进入上皮细胞细胞质后，A 亚基激活胞内 G 蛋白。活化的 G 蛋白进而激活酶腺苷酸环化酶，开始产生环 AMP（第二信使分子）浓度增加。cAMP 增加破坏肠上皮细胞的正常生理，使其向肠道腔分泌过量液体和电解质，导致霍乱特征性的严重“米泔水样便”腹泻。

肉毒毒素（又称 botox）是由革兰阳性菌#emph[肉毒梭菌]产生的神经毒素。它是迄今已知最急性毒的 substance。毒素由轻 A 亚基和重蛋白链 B 亚基组成。B 亚基与神经元结合使肉毒毒素在神经肌肉接头进入神经元。A 亚基作为蛋白酶切割参与神经元释放神经递质乙酰胆碱的蛋白。正常情况下，神经元释放乙酰胆碱诱导肌纤维收缩。毒素阻断乙酰胆碱释放的能力导致肌肉收缩受抑，引起肌肉松弛。这有可能停止呼吸并导致死亡。由于其作用，低浓度肉毒毒素用于美容和医疗操作，包括去除皱纹和治疗膀胱过度活动。

另一种神经毒素是破伤风毒素，由革兰阳性菌#emph[破伤风梭菌]产生。该毒素也有轻 A 亚基和重蛋白链 B 亚基。与肉毒毒素不同，破伤风毒素与抑制性中间神经元结合，这些神经元负责释放抑制性神经递质甘氨酸和 γ-氨基丁酸（GABA）。正常情况下，这些神经递质在神经肌肉接头与神经元结合，抑制乙酰胆碱释放。破伤风毒素抑制甘氨酸和 GABA 从中间神经元释放，导致永久肌肉收缩。首个症状通常为下颌僵硬（牙关紧闭）。随后身体其他部位剧烈肌肉痉挛，通常最终导致呼吸衰竭和死亡。图 2.97 显示肉毒和破伤风毒素的作用。

#figimg("2.97", [肉毒毒素和破伤风毒素的机制], "figures/2.97.png", width: 15.3cm)

膜破坏毒素通过形成孔或破坏宿主细胞膜中磷脂双分子层影响细胞膜功能。两类膜破坏外毒素是溶血素和杀白细胞素，它们在细胞膜中形成孔，导致细胞质内容物泄漏和细胞裂解。这些毒素最初被认为分别靶向红细胞和白细胞，但我们现在知道它们也能影响其他细胞。革兰阳性菌#emph[化脓性链球菌]产生链球菌溶血素，即与宿主细胞膜中胆固醇部分结合形成孔的水溶性溶血素。两种链球菌溶血素 O 和 S 按其在无氧或有氧条件下引起红细胞溶血的能力分类。链球菌溶血素 O 在有氧时无活性，而链球菌溶血素 S 在有氧时有活性。其他重要成孔膜破坏毒素包括#emph[金黄色葡萄球菌]的 α 毒素和#emph[肺炎链球菌]的肺炎球菌溶血素。

细菌磷脂酶是降解细胞膜磷脂双分子层而非形成孔的膜破坏毒素。我们已讨论与#emph[炭疽芽孢杆菌]、#emph[嗜肺军团菌]和 #emph[Rickettsia] 属相关的使这些细菌能够影响吞噬体裂解的磷脂酶。这些相同的磷脂酶也是溶血素。其他作为溶血素的磷脂酶包括#emph[产气荚膜梭菌]的 α 毒素、#emph[铜绿假单胞菌]的磷脂酶 C 和#emph[金黄色葡萄球菌]的 β 毒素。

一些#emph[金黄色葡萄球菌]菌株还产生称为潘顿-瓦伦丁杀白细胞素（PVL）的杀白细胞素。PVL 由两个亚基 S 和 F 组成。S 成分的作用类似于 A-B 外毒素的 B 亚基，与动物细胞外质膜上的糖脂结合。F 成分的作用类似于 A-B 外毒素的 A 亚基，携带酶活性。毒素插入并组装成膜中的孔。编码 PVL 的基因更常存在于引起皮肤感染和肺炎的 #emph[S. aureus] 菌株中。#super[24] PVL 通过引起水肿、红斑（血管扩张引起的皮肤发红）和皮肤坏死促进皮肤感染。PVL 也被证明可引起坏死性肺炎。PVL 促进对肺泡白细胞的促炎和细胞毒性作用。这导致白细胞释放酶，进而损伤肺组织。

第三类外毒素是超抗原。这些是触发免疫细胞过度、非特异性刺激以分泌细胞因子（化学信使）的外毒素。细胞因子过量产生常称为细胞因子风暴，引起强烈免疫和炎症应答，可导致危及生命的高热、低血压、多器官衰竭、休克和死亡。原型超抗原是 #emph[S. aureus] 的中毒性休克综合征毒素。大多数中毒性休克综合征病例与月经期妇女产毒 #emph[S. aureus] 阴道定植相关；然而，身体其他部位定植也可发生。一些#emph[化脓性链球菌]菌株也产生超抗原；它们称为链球菌促有丝分裂外毒素和链球菌致热毒素。

=== 在宿主中生存和免疫逃逸的毒力因子

逃避免疫系统对侵袭性也很重要。细菌使用各种毒力因子逃避免疫系统细胞的吞噬作用。例如，许多细菌产生荚膜，用于黏附，也通过阻止吞噬细胞摄入帮助免疫逃逸。荚膜组成阻止免疫细胞黏附然后吞噬细胞。此外，荚膜使细菌细胞大得多，使免疫细胞更难吞噬病原体（图 2.98）。一个值得注意的产荚膜细菌是革兰阳性病原体#emph[肺炎链球菌]，它引起肺炎球菌肺炎、脑膜炎、败血症和其他呼吸道感染。#emph[S. pneumoniae] 有荚膜菌株比无荚膜菌株毒力更强，更可能侵入血流并引起败血症和脑膜炎。

一些病原体还能产生蛋白酶保护自己免受吞噬作用。人类免疫系统产生抗体，与特定细菌上发现的表面分子（如荚膜、菌毛、鞭毛、LPS）结合。这种结合启动吞噬作用和其他抗菌杀伤和清除机制。蛋白酶通过攻击和消化抗体分子对抗抗体介导的杀伤和清除（图 2.98）。

#figimg("2.98", [（a）细菌细胞周围荚膜的显微照片。（b）抗体通常通过与病原菌表面分子抗原结合发挥作用。吞噬细胞随后与抗体结合，启动吞噬作用。（c）一些细菌还产生蛋白酶，即分解宿主抗体以逃避吞噬作用的毒力因子], "figures/2.98.png", width: 15.3cm)

除荚膜和蛋白酶外，一些细菌病原体产生其他使其能够逃避免疫系统的毒力因子。某些#emph[链球菌]属的菌毛含 M 蛋白，改变#emph[链球菌]表面并通过阻断协助吞噬细胞摄入细菌病原体的补体分子结合抑制吞噬作用。抗酸杆菌#emph[结核分枝杆菌]（结核病病原体）在其细胞包膜中产生称为分枝菌酸的蜡状物质。当它被肺中吞噬细胞吞噬时，保护性分枝菌酸外衣使细菌能够抵抗吞噬溶酶体内的某些杀伤机制。

一些细菌产生通过利用宿主天然产生的分子促进感染的毒力因子。例如，大多数#emph[金黄色葡萄球菌]菌株产生外酶凝固酶，利用血液凝固的天然机制逃避免疫系统。正常情况下，血管损伤触发血液凝固；血小板开始堵塞凝块，并发生一系列反应，其中纤维蛋白原（肝脏产生的可溶性蛋白）被切割为纤维蛋白。纤维蛋白是不溶性线状蛋白，与血小板结合、交联并收缩形成聚集血小板和红细胞的网。所得凝块防止受损血管进一步失血。然而，如果细菌将凝固酶释放到血流中，纤维蛋白原向纤维蛋白的级联在无血管损伤时被触发。所得凝块用纤维蛋白包裹细菌，保护细菌免受血流中循环的吞噬免疫细胞暴露。

凝固酶导致血液凝固，而激酶通过触发纤溶酶原转化为纤溶酶产生相反作用，纤溶酶参与纤维蛋白凝块消化。通过消化凝块，激酶允许被困在凝块中的病原体逃逸和扩散，类似于胶原酶、透明质酸酶和 DNAse 促进感染扩散的方式。激酶例子包括分别由#emph[金黄色葡萄球菌]和#emph[化脓性链球菌]产生的葡萄球菌激酶和链球菌激酶。有趣的是，#emph[S. aureus] 既能产生促进凝血的凝固酶又能产生刺激凝块消化的葡萄球菌激酶。凝固酶作用提供针对免疫系统的重要保护屏障，但当营养供应减少或其他条件表明病原体需要逃逸和扩散时，葡萄球菌激酶产生可启动该过程。

病原体用于保护自己免受免疫系统的最后一种机制称为抗原变异，即表面蛋白改变使病原体不再被宿主免疫系统识别。例如，莱姆病病原体#emph[伯氏疏螺旋体]含称为 VlsE 的表面脂蛋白。由于 DNA 复制和修复过程中的基因重组，这种细菌蛋白发生抗原变异。每次发热发生时，#emph[B. burgdorferi] 中的 VlsE 蛋白可差异很大，使针对先前 VlsE 序列的抗体无效。据信 VlsE 的这种变异促成#emph[B. burgdorferi] 引起慢性病的能力。另一种使用抗原变异逃避免疫系统的重要人类细菌病原体是#emph[淋病奈瑟菌]，它引起性传播疾病淋病。这种细菌以其 IV 型菌毛发生抗原变异逃避免疫防御的能力而闻名。

=== 病毒毒力

尽管病毒病原体在结构上与细菌病原体不相似，但促成其毒力的一些特性相似。病毒使用黏附素促进黏附于宿主细胞，某些包膜病毒依赖抗原变异逃避宿主免疫防御。这些毒力因子将在以下各节更详细讨论。

==== 病毒黏附素

任何病毒感染的第一步是病毒黏附于细胞表面特定受体。该过程由作为病毒衣壳或膜包膜一部分的黏附素介导。病毒黏附素与特定细胞受体相互作用定义了病毒对体内特定细胞、组织和器官的嗜性（优先靶向）。流感病毒上发现的刺突蛋白血凝素是病毒黏附素的例子；它使病毒结合宿主呼吸和肠细胞膜上的唾液酸。另一种病毒黏附素是 HIV 上发现的糖蛋白 gp120。HIV 感染免疫系统细胞必须与细胞表面两个受体相互作用。第一次相互作用涉及 gp120 与一些必需免疫系统细胞上发现的 CD4 细胞标志物结合。然而，病毒进入细胞前，必须发生 gp120 与两种趋化因子受体（CCR5 和 CXCR4）之一的第二次相互作用。表 2.30 列出了部分常见病毒病原体的黏附素及这些黏附素使病毒附着的特定部位。

#tabwrap(table(
  columns: (0.23fr, 0.21fr, 0.23fr, 0.33fr,),
  stroke: tstroke,
  inset: (x: 4.2pt, y: 3.4pt),
  align: (left + top),
  table.header(
  table.cell(colspan: 4, stroke: none, inset: (bottom: 3pt))[#align(center)[#tabcap("2.30", [部分病毒黏附素及其宿主附着位点])]],
  table.cell(fill: c-soft, [#tcell([病原体], size: 8.0pt, head: true)]), table.cell(fill: c-soft, [#tcell([疾病], size: 8.0pt, head: true)]), table.cell(fill: c-soft, [#tcell([黏附素], size: 8.0pt, head: true)]), table.cell(fill: c-soft, [#tcell([附着位点], size: 8.0pt, head: true)]),
  ),
  table.cell([#tcell([流感病毒], size: 8.0pt, head: false)]), table.cell([#tcell([流感], size: 8.0pt, head: false)]), table.cell([#tcell([血凝素], size: 8.0pt, head: false)]), table.cell([#tcell([呼吸和肠细胞的唾液酸], size: 8.0pt, head: false)]),
  table.cell([#tcell([单纯疱疹病毒 I 或 II 型], size: 8.0pt, head: false)]), table.cell([#tcell([口唇疱疹、生殖器疱疹], size: 8.0pt, head: false)]), table.cell([#tcell([糖蛋白 gB、gC、gD], size: 8.0pt, head: false)]), table.cell([#tcell([口和生殖器黏膜表面的硫酸乙酰肝素], size: 8.0pt, head: false)]),
  table.cell([#tcell([人类免疫缺陷病毒], size: 8.0pt, head: false)]), table.cell([#tcell([HIV/AIDS], size: 8.0pt, head: false)]), table.cell([#tcell([糖蛋白 gp120], size: 8.0pt, head: false)]), table.cell([#tcell([免疫系统细胞的 CD4 以及 CCR5 或 CXCR4], size: 8.0pt, head: false)]),
))

==== 病毒中的抗原变异

抗原变异也发生在某些类型包膜病毒中，包括流感病毒，它们表现出两种抗原变异形式：抗原漂变和抗原转变（图 2.99）。抗原漂变是点突变导致刺突蛋白血凝素（H）和神经氨酸酶（N）轻微变化的结果。另一方面，抗原转变是由于基因重配导致刺突蛋白的重大变化。这种抗原转变的重配通常发生在两种不同流感病毒感染同一宿主时。

流感病毒抗原变异速率非常高，使免疫系统难以识别许多不同流感病毒株。尽管身体可通过自然暴露或疫苗接种对一种菌株产生免疫，抗原变异导致免疫系统不会识别的新菌株持续出现。这是流感病毒疫苗必须每年接种的主要原因。每年的流感疫苗提供对该年最流行菌株的保护，但新或不同的菌株次年可能更流行。

#figimg("2.99", [流感病毒中的抗原漂变和抗原转变。（a）在抗原漂变中，表面蛋白神经氨酸酶和/或血凝素基因突变导致随时间的小抗原变化。（b）在抗原转变中，细胞同时感染两种不同流感病毒导致基因混合。所得病毒具有原始病毒蛋白的混合物。流感大流行通常可追溯到抗原转变], "figures/2.99.png", width: 16.2cm)

#endsection([图像说明])
#descitem("2.1", [杆状原核细胞示意图。最外层较厚结构称为荚膜，其内为较薄的细胞壁，再内为更薄的质膜。质膜内是称为细胞质的液体，还有称为核糖体的小点、称为内含物的小球、称为质粒的小环状 DNA，以及称为拟核的大折叠环状 DNA。长突起起自质膜并延伸出荚膜，称为鞭毛；较短的突起标注为菌毛；许多极短突起标注为伞毛。])
#descitem("2.2", [椭圆形细胞的显微照片，细胞中央有较浅区域。浅色区域约占细胞体积的三分之一，标注为拟核。])
#descitem("2.3", [原核生物特有的三种水平基因转移机制。a）转化：细胞直接从环境摄取 DNA。DNA 可作为质粒保持独立或整合入宿主基因组。b）转导：噬菌体注入的 DNA 是病毒 DNA 与此前感染细菌细胞 DNA 的杂合体。c）接合：接合菌毛将两个细胞拉近至足以形成细胞质桥后，DNA 通过细胞质桥在细胞间转移。])
#descitem("2.4", [示意图显示完整核糖体由小亚基和大亚基组成。小亚基约为大亚基的一半大小。小亚基大小为 30S，大亚基大小为 50S，完整核糖体（含小亚基和大亚基）大小为 70S。])
#descitem("2.5", [a）显微照片显示灰色球体，每个球体内含 2–8 个较小的白色球体；灰色球体直径约 600 nm。B）显微照片显示长约 100 µm 的细带；每条带中央有一排许多暗点。C）显微照片显示直径约 4 µm 的灰色球体，其底部聚集着较小的白色球体。D）显微照片显示直径约 10 µm 的较大球体，其内含许多直径约 1 µm 的较小球体。3）显微照片显示长超过 500 nm 的长带，中央有小点；放大显示这些小点是直径约 20 nm 的球体链。])
#descitem("2.6", [a）芽孢形成过程示意图。步骤 1——DNA 复制；图像显示杆状细胞中有 2 个 DNA 环，一个在中央，一个靠近细胞末端。步骤 2——DNA 周围形成膜；图示细胞末端 DNA 环周围出现环绕线。步骤 3——前芽孢形成额外膜；DNA 环周围线条增厚。步骤 4——孢子周围形成保护性皮层；DNA 环周围线条进一步增厚。步骤 5——皮层周围形成蛋白衣；DNA 环周围线条再次增厚，外层细胞裂解。步骤 6——释放芽孢；显示一个内部含 DNA、外包许多厚层的小球形结构。B）芽孢显微照片显示浅色区域内的暗色中央核，外部被厚层包围。C）显微照片显示链状红色杆菌；许多杆菌中央有绿色小点。])
#descitem("2.7", [革兰阳性细胞壁示意图显示交替排列的 NAG（N-乙酰葡糖胺）和 NAM（N-乙酰胞壁酸）链，以交替的红色和蓝色球体表示。红蓝球体链通过较小黄色球体组成的五肽链和较小绿色球体组成的四肽与相邻链连接。链中每个 NAG 通过一个与五肽相连的四肽与相邻链中的 NAG 连接。革兰阴性细胞壁示意图具有相同的 NAG 和 NAM 链，但这一次它们通过直接连线与相邻链连接。])
#descitem("2.8", [革兰阳性细菌细胞壁示意图显示细胞质上方的质膜。细胞壁显示为厚层肽聚糖，通过磷壁酸与质膜连接。革兰阴性细胞壁同样在细胞质上方有质膜。质膜上方是薄的周质间隙，其上是薄肽聚糖细胞壁，再上是外膜；外膜含连接外膜与肽聚糖细胞壁的胞壁质脂蛋白。脂质 A、O 抗原和脂多糖位于外膜上。孔蛋白是连接外膜外侧与肽聚糖细胞壁区域的管道。])
#descitem("2.9", [A）革兰阳性抗酸细菌示意图。细胞质上方显示质膜，质膜外为厚层肽聚糖构成细胞壁。磷壁酸将肽聚糖与质膜连接。肽聚糖上方是分枝菌酸、脂甘露聚糖和阿拉伯聚糖。B）红色细胞的显微照片，标注为抗酸细菌。])
#descitem("2.10", [革兰阴性菌外膜示意图。图顶部为长链结构，标注为 O 抗原；其下为较短链，标注为核心；再下为两个球体，标注为脂质 A。脂质 A 上连接着弯曲尾巴，标注为脂肪酸。])
#descitem("2.11", [a）细菌细胞外部结构示意图。较厚外层标注为荚膜，其下为较薄细胞壁，再下为更薄质膜。B）显微照片显示红色染色细胞外的透明区为荚膜；显微照片背景为淡粉色。])
#descitem("2.12", [a）细菌细胞外部结构示意图。较厚外层标注为荚膜，其下为较薄细胞壁，再下为更薄质膜。B）显微照片显示红色染色细胞外的透明区为荚膜；显微照片背景为淡粉色。])
#descitem("2.13", [革兰阳性和革兰阴性细菌鞭毛附着点示意图。革兰阳性图中，丝状体位于细胞壁外；标注为钩的弯曲结构将丝状体连接到细胞壁。丝状体与钩之间的细线标注为连接处。钩连接一根杆，杆连接内膜中的基体。基体是复杂结构，底部有 C 环；环中央是标注为 III 型分泌蛋白的球体；其外是标注为定子的椭圆形结构；分泌蛋白上方是标注为 MS 环的环。革兰阴性鞭毛类似：丝状体连接到连接处，再连接到钩；外膜中有标注为 L 环的环，连接周质间隙中的杆；细胞壁中有 P 环；内膜中有 C 环、III 型分泌系统、MS 环和定子。])
#descitem("2.14", [鞭毛排列示意图。单端鞭毛菌在一端有一根鞭毛；双端鞭毛菌在两端各有一根鞭毛；丛毛菌在一端有一簇鞭毛；周毛菌在细胞外侧四周都有鞭毛。])
#descitem("2.15", [细菌运动“跑动与翻转”示意图。翻转是鞭毛顺时针旋转使细菌细胞翻滚；跑动是鞭毛逆时针旋转使细菌细胞沿直线方向运动。])
#descitem("2.16", [显微照片显示紫色圆形和粉色杆状细胞。])
#descitem("2.17", [显微照片显示蓝色背景上的红色细胞链。])
#descitem("2.18", [显微照片 a 显示黑色背景上的透明圆圈；显微照片 b 显示深色背景上带透明晕圈的红色杆菌。])
#descitem("2.19", [显微照片显示红色杆菌链，每个红色杆菌中含绿色椭圆体。指向绿色椭圆体的箭头说明：细菌细胞内的绿色芽孢。])
#descitem("2.20", [透明背景上的三个红色矩形，每个矩形伸出许多细而弯曲的线。])
#descitem("2.21", [A）两株杆状细胞末端相连的显微照片。B）二分裂示意图：首先细胞复制 DNA 并伸长；随后细胞继续伸长，每个 DNA 环移动至一端；接着细胞中央开始收缩，最终形成两个各含一个 DNA 环的细胞。])
#descitem("2.22", [以时间为横轴、活菌数的对数为纵轴的曲线图。曲线起点靠近纵轴底部并短暂保持水平，标注为 1）延滞期：活菌数不增加。随后曲线向上倾斜，标注为对数期：活菌数指数增长。接着曲线再次变平，标注为 3）稳定期：活菌数平台期，细胞分裂速率与死亡速率大致相等。最后曲线向下倾斜，标注为 4）死亡或衰亡期：活菌数指数减少。])
#descitem("2.23", [a）显示对数期生长的算术刻度图：横轴为时间（小时），纵轴为细胞数。曲线起初较平，读数有 (1,2) 和 (5,32)，随后迅速陡升，最终读数为 (10,1024)。B）对数期生长的半对数刻度图：横轴为时间（小时），纵轴为细胞数的 log10 值，能更清楚显示 10\^1 与 10\^3 的差异。曲线为斜穿图表的直线，点 (1,2)、(5,32) 和 (10,1024) 与第一幅图相同。两图方程均为 N=2\^n。])
#descitem("2.24", [蓝色细胞的显微照片，标注为蜱血淋巴细胞。这些细胞内有小的红色细胞，标注为 R. rickettsia。])
#descitem("2.25", [显示棕色背景上圆形隆起的照片。])
#descitem("2.26", [a）黑色背景上发亮绿色小点的照片。B）发光鱿鱼的照片。])
#descitem("2.27", [A）杆状细胞的显微照片。B）空调的照片。])
#descitem("2.28", [许多杆状细胞的显微照片。])
#descitem("2.29", [标注为子实体的圆形结构图像；该结构上的较小球体标注为含黏孢子的孢子囊。])
#descitem("2.30", [带许多长突起的杆状细胞显微照片。])
#descitem("2.31", [衣原体生活史示意图。上皮细胞被标注为原体的小球感染。12 小时内，原体形成网状体，后者在 24 小时内分裂形成包涵体。包涵体内形成更多原体，并在 72 小时内随细胞破裂而释放。])
#descitem("2.32", [长螺旋形细胞的光学显微照片。其 TEM 横断面显示由细胞膜勾勒的圆圈；细胞内有细胞质和标注为拟核的较暗区域；其外是周质间隙，再外是外膜。周质间隙内的膨出标注为轴丝；轴丝内的微小点标注为内鞭毛。原始光学显微照片对应的 SEM 显示看似细绳缠绕在较粗绳上，细绳标注为轴丝。])
#descitem("2.33", [许多杆状细胞的显微照片。])
#descitem("2.34", [a）椭圆形细胞的显微照片，长突起附着于标注为固着器的根状结构；椭圆形细胞直径约 500 nm。B）相似细胞的显微照片，其长突起未附着于固着器。])
#descitem("2.35", [装满紫色区域和绿色区域的厚玻璃管，紫色区域标注为紫色细菌，绿色区域标注为绿色细菌。])
#descitem("2.36", [a）绿色球形细胞的显微照片。B）绿色湖泊的照片。])
#descitem("2.37", [a）分枝状细胞的显微照片。B）排列成 V 形细胞的显微照片，这些标注为栅栏状排列。C）带细胞核的玉米片状细胞显微照片；其外较小的细胞由箭头指示。])
#descitem("2.38", [许多杆状细胞的显微照片。])
#descitem("2.39", [a）链状球形细胞的显微照片。B）琼脂上菌落的照片；琼脂为红色，每个菌落周围有透明圈。])
#descitem("2.40", [a）链状杆状细胞的显微照片。B）琼脂上菌落的照片；琼脂为红色，菌落为白色、蓬松状。])
#descitem("2.41", [成簇球形细胞的显微照片。])
#descitem("2.42", [琼脂上菌落的照片；琼脂为蓝色，菌落看起来像一堆珠子。])
#descitem("2.43", [两幅皮肤皮疹照片，第一幅为较大的隆起灰白色环，第二幅为隆起的红色环。])
#descitem("2.44", [a）风筝形寄生虫的显微照片。B）单个带多根鞭毛的三角形寄生虫。])
#descitem("2.45", [艾美耳球虫生活史。环境孢子生殖是发生在宿主体外的孢子形成过程，需要数天和氧气。非感染性未孢子化卵囊变为感染性孢子化卵囊。它们被吞入后进入肠道，开始无性裂殖生殖过程。卵囊释放孢子囊，孢子囊释放子孢子。子孢子侵入肠细胞并形成滋养体。滋养体进行裂殖生殖（无性繁殖）形成裂殖体，裂殖体释放裂殖子。裂殖子可再感染并再次成为滋养体，或继续进行有性配子生殖，由裂殖子形成雄性和雌性配子。配子进行融合（有性生殖）形成发育中的卵囊，成熟为未孢子化非感染性卵囊。这又回到生活史中环境孢子生殖阶段的起点。])
#descitem("2.46", [a）草履虫细胞，外侧有短丝，标注为纤毛；外层凹陷标注为胞口；胞口底部细胞内的球体标注为胞肛；细胞内星形结构标注为伸缩泡。B）变形虫细胞，外侧突起标注为伪足；细胞外层标注为外质，内层标注为内质；细胞内球体标注为伸缩泡。C）眼虫，外侧有一根长鞭毛；外层标注为外质，内层标注为内质；星形结构标注为伸缩泡。])
#descitem("2.47", [a）显微照片显示圆形穹顶，向外放射状伸出长分枝。B）照片显示黄色结构，看起来像树枝上的泡沫。])
#descitem("2.48", [成熟子实体产生高柄，柄端球体通过减数分裂产生孢子。成熟子实体释放孢子。单倍体孢子萌发并形成变形虫，变形虫分裂形成更多个体细胞。两个变形虫融合形成合子。合子可生长并进行减数分裂和多轮有丝分裂，释放新的单倍体变形虫。受精产生变形虫，它们聚集为称为蛞蝓体的结构。蛞蝓体以每小时 2 mm 的速度迁移。迁移停止后聚集体在柄端形成子实体。这又回到生活史中的子实体阶段。])
#descitem("2.49", [成熟原质团（多核自由流动的原生质团块）可在干燥栖息地产生菌核（小细胞）。成熟原质团还产生二倍体孢子囊，后者通过减数分裂产生单倍体孢子。成熟孢子囊释放成熟孢子，孢子萌发产生可在变形虫型和鞭毛型之间转换的细胞。质配是两个细胞质的融合；核配是细胞核融合并导致二倍体合子产生。合子分裂形成多核摄食原质团。这又回到生活史中原质团阶段的起点。])
#descitem("2.50", [a）顶复门原生生物示意图。细胞为长椭圆形，顶端有顶复器。B）该原生生物的显微照片，显示长椭圆形。])
#descitem("2.51", [带许多短突起的椭圆形细胞显微照片。])
#descitem("2.52", [草履虫细胞外侧有短丝，标注为纤毛；外层凹陷标注为胞口；胞口外缘的细胞凹陷标注为口沟；胞口底部细胞内的球体标注为食物泡，附近另一球体标注为胞肛；细胞中较小开口标注为肛孔；细胞内星形结构标注为伸缩泡；大椭圆标注为大核，小椭圆标注为小核。])
#descitem("2.53", [长喇叭形细胞的显微照片。细胞宽阔部分有标注为胞口的椭圆形结构，以及标注为纤毛的小突起。])
#descitem("2.54", [一只覆盖白色绒毛的昆虫照片，标注为水霉。])
#descitem("2.55", [椭圆形细胞，一端靠近感光器（副鞭毛体）处有一根长鞭毛。细胞内大椭圆标注为细胞核，其内含较小椭圆标注为核仁。绿色结构标注为叶绿体。红色圆圈标注为眼点。另一球体标注为伸缩泡，一大球体标注为表膜带。灰色结构标注为光合作用储存的多糖。])
#descitem("2.56", [布氏锥虫生活史发生在舌蝇和人体内。舌蝇吸血时将布氏锥虫注入人体血流。布氏锥虫在血液、淋巴液和脊髓液中通过二分裂繁殖。另一只舌蝇吸血时摄入布氏锥虫，后者在蝇中肠通过二分裂繁殖。随后布氏锥虫转化为感染期，进入唾液腺并繁殖，可传播给另一个人。])
#descitem("2.57", [小型透明渐细蠕虫的显微照片。])
#descitem("2.58", [a）涡虫纲——扁椭圆形蠕虫照片，标注为 #emph[Pseudobiceros bedfordi]。B）单殖纲——一端带球部的矩形细胞显微照片，标注为 #emph[Dactylogyrus] sp. C）吸虫纲——长椭圆形生物照片，标注为 #emph[Fascioloides magna]，另有两只较小椭圆形生物标注为 #emph[Fasciola hepatica]。D）绦虫纲——很长绦虫照片，标注为 #emph[Taenia saginata]。])
#descitem("2.59", [a）#emph[Opisthorchis viverrini] 的显微照片：椭圆形细胞，一端有突起。B）#emph[Taenia solium] 一端的显微照片，显示标注为头节的区域上方有一圈小突起。])
#descitem("2.60", [曼氏血吸虫、日本血吸虫和埃及血吸虫可在粪便中发现；日本血吸虫和埃及血吸虫也可见于尿液。可在水中诊断，它们产生卵，卵孵化释放毛蚴。毛蚴穿入螺组织并在螺内产生孢子囊（连续数代）。螺释放入水的尾蚴自由游动，是能穿透皮肤的感染期。曼氏血吸虫前往大肠，日本血吸虫前往小肠，埃及血吸虫前往直肠。尾蚴在穿透时失去尾部成为童虫。童虫进入循环并迁移至肝门静脉血，成熟为成虫。配对成虫迁移至肠/直肠肠系膜小静脉（产卵进入肝脏并随粪便排出）——曼氏血吸虫和日本血吸虫如此；埃及血吸虫迁移至膀胱静脉丛。])
#descitem("2.61", [感染者的卵或孕节排入环境，此为诊断期。牛（#emph[T. saginata]）和猪（#emph[T. solium]）摄入被卵或孕节污染的植物而感染。六钩蚴孵化，穿入肠壁并循环至肌肉。六钩蚴在肌肉中发育为囊尾蚴并具感染性。人通过摄入生的或未煮熟的感染肉类而感染。头节附着于肠，成虫见于小肠。])
#descitem("2.62", [霉菌可有隔膜菌丝——由细胞壁分隔细胞核的长丝；或无隔（多核）菌丝——无细胞壁分隔细胞核的长丝；或假菌丝——看起来像细胞链，间隔处有小簇。])
#descitem("2.63", [阁楼中蝙蝠的示意图。鸟粪中显示真菌体。真菌显微照片显示菌丝（长丝）和标注为分生孢子的球体。生活史显示人吸入孢子，孢子到达肺并分裂为酵母型，随后进入淋巴和血液。])
#descitem("2.64", [接合菌生活史。菌丝体可通过有丝分裂形成孢子进行无性生殖；孢子萌发形成菌丝体。单倍体孢子也可进行有性生殖。第一步是萌发形成菌丝体。若两种交配型（+ 和 -）靠近，它们之间形成称为配子囊的延伸。接着是质配，即 + 与 - 交配型融合，形成含多个单倍体核的接合孢子囊。接合孢子囊形成厚保护层。随后在核配中核融合形成含多个二倍体核的合子。这形成二倍体合子。接着有丝分裂和萌发：孢子囊在短柄上生长，内部形成单倍体孢子。孢子在萌发中释放，又回到生活史的孢子阶段。])
#descitem("2.65", [a）长丝显微照片，标注为菌丝，其中一条长丝末端有球体（标注为孢子囊）。B）面包霉照片；白色绒毛上有黑点，标注为孢子囊。])
#descitem("2.66", [a）大椭圆（10 µm）显微照片，标注为子囊；较小椭圆（5 µm）标注为子囊孢子。B）长柄显微照片，柄端球体伸出成串球体；球体直径约 2 µm。C）带成簇球体的长丝；每个球体内的小点标注为细胞核。])
#descitem("2.67", [显微照片显示粗管内有 8 个椭圆形结构排列成行。])
#descitem("2.68", [子囊菌生活史。菌丝体产生分生孢子梗，通过有丝分裂无性产生孢子；这些孢子萌发成新菌丝体。有性生殖开始于一条菌丝产生产囊体，另一条产生雄器。在质配中产囊体和雄器融合。有丝分裂和细胞分裂形成许多双核菌丝，它们形成称为子囊果的子实体。子囊在这些菌丝末端形成。在核配中，子囊内细胞核融合形成二倍体合子。随后减数分裂在子囊内产生四个单倍体核。再经有丝分裂和细胞分裂，子囊内形成八个单倍体子囊孢子。这些子囊孢子散布并萌发成新菌丝体。])
#descitem("2.69", [担子菌生活史。单倍体担孢子萌发形成菌丝体，有两种交配型（+ 和 -）。在质配中，+ 与 - 交配型融合形成双核菌丝体。在适宜环境条件下，通过有丝分裂形成担子果。担子果菌褶含称为担子的细胞。蘑菇照片将蘑菇标注为担子果，将菌褶内结构标注为担子。担子在核配中形成二倍体核，产生二倍体合子。经减数分裂在担子内形成四个单倍体核。细胞分裂产生四个单倍体担孢子。这些孢子散布并萌发成新菌丝体。])
#descitem("2.70", [图 a 为电子显微照片，显示细菌细胞表面的病毒。病毒有较大的头部、较粗的颈部和附着于细菌的细蜘蛛腿状结构。图 b 为示意图：头部外侧标注为衣壳，内部为病毒基因组；颈部标注为尾鞘；腿状结构标注为尾丝。])
#descitem("2.71", [比例尺显示各种实体的大小。最大的是蛙卵，约 1 mm；人类卵细胞和花粉约 400 µm；典型植物和动物细胞为 10–100 µm；红细胞小于 10 µm；线粒体和细菌约 1 µm；天花病毒约 500 nm；流感病毒约 100 nm；脊髓灰质炎病毒约 50 nm；蛋白质为 5–10 nm；脂质为 1–5 nm；原子约 0.1 nm。])
#descitem("2.72", [A 部分显示腺病毒显微照片，看起来像底部附有较大、较平坦结构的纤细球体。右侧示意图标注衣壳粒、衣壳、DNA 和由糖蛋白构成的刺突。B 部分显示黑白人类免疫缺陷病毒（包膜病毒）；右侧示意图标注基质蛋白、病毒包膜、糖蛋白刺突、逆转录酶、衣壳和 RNA。])
#descitem("2.73", [图 a 为螺旋病毒，具有长线形结构：外部蛋白为排列成长中空管的小球，管内是遗传物质。烟草花叶病毒是螺旋病毒的例子。图 b 为二十面体病毒，具有多面体结构，所示例子为人鼻病毒，呈五边形结构。复合病毒结构更复杂，例子为天花病毒，呈卵圆形结构。])
#descitem("2.74", [本图概述裂解周期各阶段。步骤 1 为吸附：噬菌体附着于宿主表面，图示噬菌体位于细菌宿主细胞表面。步骤 2 为穿入：病毒 DNA 进入宿主细胞，图示病毒内 DNA 被注入宿主 DNA。步骤 3 为生物合成：噬菌体 DNA 复制并合成噬菌体蛋白，图示细胞内正在构建各种病毒部件。步骤 4 为成熟：新噬菌体颗粒组装，图示病毒成分在细胞内组合。第五步为裂解：细胞裂解并释放新制造的噬菌体，图示细胞破裂并释放构建好的病毒。])
#descitem("2.75", [裂解周期和溶原周期步骤。首先噬菌体感染细胞：图示病毒位于细胞外并将 DNA 注入细胞。下一步噬菌体 DNA 整合入宿主基因组。再下一步细胞分裂，前噬菌体 DNA 传给子细胞；图示细胞分裂且宿主基因组内的病毒 DNA 也传给子细胞。下一步显示病毒 DNA 从宿主基因组跳出：在应激条件下，前噬菌体 DNA 从细菌染色体切出并进入裂解周期。随后噬菌体 DNA 复制并合成噬菌体蛋白，图示细胞内制造病毒部件。下一步组装新噬菌体颗粒，图示病毒正在构建。最后一步细胞裂解并释放新制造的噬菌体。])
#descitem("2.76", [局限性转导步骤。步骤 1 为病毒吸附和穿入：噬菌体感染细胞，图示病毒位于细胞外并将 DNA 注入细胞。步骤 2 为整合：噬菌体 DNA 整合入宿主基因组。步骤 3 为切出：噬菌体连同短段细菌 DNA 从细菌染色体切出，DNA 随后包装入新形成的衣壳。病毒颗粒组装时，DNA 同时含病毒和宿主片段。步骤 4 为感染：含病毒和细菌 DNA 的噬菌体感染新宿主细胞。步骤 5 为重组：噬菌体 DNA 连同附着的细菌 DNA 整合入新细胞；图示新细菌细胞基因组中既有病毒 DNA 也有其他细菌 DNA。])
#descitem("2.77", [流感感染步骤。步骤 1 为吸附：流感病毒附着于靶上皮细胞，图示球形病毒结合宿主细胞表面。步骤 2 为穿入：细胞通过内吞摄入病毒，图示病毒位于液泡内。步骤 3 为脱衣壳：病毒内容物释放，图示病毒从液泡释放。步骤 4 为生物合成：病毒 RNA 进入细胞核，由 RNA 聚合酶复制。步骤 5 为组装：新噬菌体颗粒组装。步骤 6 为释放：新病毒颗粒形成并释放到细胞外液。此过程中细胞未被杀死，继续制造新病毒。])
#descitem("2.78", [具有 −ssRNA（负单链 RNA）的病毒使用 RdRP（病毒 RNA 依赖性 RNA 聚合酶）制造 +ssRNA（正单链 RNA）。RdRP 也可用于将 +ssRNA 转为 −ssRNA。+ssRNA 利用宿主核糖体制造病毒蛋白。])
#descitem("2.79", [HIV 病毒周期。步骤 1：HIV 与宿主细胞表面融合。具体而言，病毒表面 gp120 蛋白与 CD4 结合，随后与较小的辅助受体（CCR5 或 CXCR4）结合。步骤 2：HIV RNA、逆转录酶、整合酶和其他病毒蛋白进入宿主细胞。病毒被带入宿主细胞并脱衣壳，病毒 RNA 和逆转录酶释放入细胞。步骤 3：通过逆转录形成病毒 DNA。步骤 4：病毒 DNA 转运穿过细胞核并整合入宿主 DNA；病毒 DNA 上存在整合酶。宿主 DNA 中的病毒 DNA 称为前病毒。步骤 5：新病毒 RNA 用作基因组 RNA 并制造病毒蛋白；新病毒 RNA 链制成并离开细胞核。步骤 6：新病毒 RNA 和蛋白移至细胞表面，形成新的未成熟 HIV；病毒在宿主细胞外凸处组装。步骤 7：蛋白酶释放形成成熟 HIV 的蛋白，病毒成熟；成熟病毒体释放。])
#descitem("2.80", [图 A 为电子显微照片，显示较大团块状结构内的一个球体。图 B 显示人脸上的隆起红色小点。])
#descitem("2.81", [曲线图纵轴为“感染性病毒体数的对数”，横轴为“小时”。曲线开始段向下倾斜，标注为“1：接种：病毒接种物与细胞结合”。接着为平坦段，标注为“2：隐蔽期：病毒体穿入细胞”。随后为上升段，标注为“3：裂解释放：宿主细胞释放许多病毒颗粒”。最后为另一平坦段，标注为“4：裂解量：每个细菌释放的病毒体数”。])
#descitem("2.82", [本图有三列，分别标注为组分、相互作用和微量滴定结果。A 行中组分为红细胞，不与任何物质相互作用，微量滴定结果显示无反应；无反应表现为孔中央的小红点。B 行中组分为病毒和红细胞；病毒与红细胞凝集成团，微量滴定结果显示整个孔发红，称为血凝。C 行中组分为病毒、红细胞和抗体；病毒与抗体凝集，但红细胞不与任何物质凝集，同样显示无反应，称为血凝抑制。])
#descitem("2.83", [EIA 的说明分为阳性样本和阴性样本两种情况。首先将患者样本加于膜滤器；若样本含病毒，则被滤器截留。接着加入酶标记抗体；若存在抗原，抗体会与之结合。然后洗涤：若存在病毒，酶结合在病毒上；若不存在，酶被洗去。最后加入底物：若抗体存在（因结合于病毒），附着的酶引起颜色变化；若无酶标抗体，则不发生颜色变化。])
#descitem("2.84", [图 A 显示正常朊蛋白如何转化为致病形式。内源性 PrPc 与 PrPSc 相互作用，将 PrPc 转化为 PrPSc，PrPSc 累积。图 B 为显示脑组织孔洞的显微照片。])
#descitem("2.85", [CJD 脑组织有更大间隙，全脑图像中表现为更多黑色区域。显微照片显示脑组织中的孔洞。])
#descitem("2.86", [科赫法则示意图。1——可疑病原体必须不存在于所有健康生物中，但存在于所有患病生物中；通过显微镜观察病鼠组织切片见到可疑病原体，而健康鼠切片仅显示健康红细胞来证明。2——必须从患病生物分离病原体并纯培养；通过病鼠培养皿有生长而健康鼠无生长来证明。3——将培养的病原体接种健康易感生物必须引起相同疾病；通过向健康鼠注射培养病原体并使其患病来证明。4——必须从接种后患病生物中再次分离出相同病原体；通过最后这只鼠的培养皿显示病原体生长来证明。])
#descitem("2.87", [曲线图横轴为“病原体数（细胞或病毒体）”，纵轴为实验组死亡率百分比。曲线从 (0,0) 开始上升，至 10\^5 时死亡率近 100%，随后在 100% 形成平台。50% 死亡率出现在 10\^4，即 LD50。])
#descitem("2.88", [侵入门户：眼（结膜）、鼻、口、耳、针头、破损皮肤、昆虫叮咬、尿道、阴道、肛门、胎盘（胎儿侵入门户）。])
#descitem("2.89", [长丝将圆形细胞附着于表面的显微照片。])
#descitem("2.90", [幽门螺杆菌侵入胃内衬的示意图。第一幅图中，幽门螺杆菌（带 3 根鞭毛的椭圆形细胞）不能穿透上皮细胞上方的胃黏蛋白凝胶；与胃酸接触使覆盖上皮细胞层的黏蛋白保持海绵状凝胶状态，该稠度对幽门螺杆菌不可渗透。第二幅图显示细菌进入内衬：细菌释放尿素酶中和胃酸，使黏蛋白液化，细菌即可直接游过。])
#descitem("2.91", [排出门户：眼（泪液）、针头、乳腺（乳汁、分泌物）、胎盘（传给胎儿）、阴道（分泌物、血液）、尿道（尿液）、破损皮肤、破损皮肤（血液）、皮肤（皮屑）、鼻（分泌物）、口（唾液、痰）、耳（耳垢）、尿道（尿液、精液、分泌物）、肛门（粪便）。])
#descitem("2.92", [一名右手肿胀者的照片。])
#descitem("2.93", [a）沿膜连接的上皮细胞示意图，透明质酸酶从这些连接点进入。B）透明质酸酶分解细胞间连接后，细菌可通过开口流动。])
#descitem("2.94", [长链 O 抗原以各种几何形状排成一行；接着是核心，即类似形状的较短区域；再下是两个标注为脂质 A 的圆圈，每个圆圈伸出 2 或 3 条长波浪线。])
#descitem("2.95", [A-B 毒素作用示意图。B 亚基与细胞膜上的细胞受体结合，此时 A 亚基与 B 亚基结合。细胞将毒素吞入液泡。在酸性液泡内，A 亚基解离并逃逸至细胞质。])
#descitem("2.96", [白喉毒素机制示意图。外侧为膜及附着的 B 亚基；内侧为 A 亚基与 NAD 结合。通过与 ADP-核糖结合阻断 EF-2。图中还显示 mRNA 与核糖体结合并制造蛋白质；A 亚基使蛋白质延伸停止。])
#descitem("2.97", [肉毒毒素引起弛缓性麻痹并停止肌肉收缩。图中正常机制为乙酰胆碱在轴突末梢释放，然后与肌细胞膜受体结合；异常机制为肉毒毒素阻断乙酰胆碱释放，停止肌肉收缩。破伤风毒素引起痉挛性麻痹和不随意肌肉收缩。正常机制显示甘氨酸和 GABA 从一个轴突末梢释放并结合到另一轴突末梢的受体，使乙酰胆碱留在囊泡内而不与肌细胞受体结合；异常机制中破伤风毒素阻止甘氨酸和 GABA 释放，因此乙酰胆碱释放并与肌肉受体结合，阻止肌肉舒张。])
#descitem("2.98", [A）显微照片显示未荚膜细胞为浅背景上的蓝色椭圆；有荚膜细胞在蓝色细胞周围有厚的透明环。B）吞噬细胞上的抗体与细菌细胞上的抗原结合；细菌细胞上的荚膜覆盖抗原，阻止抗体与抗原结合。C）细菌细胞释放标注为蛋白酶的小点，正在分解抗体。])
#descitem("2.99", [A）抗原漂变源于基因突变。病毒 A 外侧显示形状不同的片段，标注为神经氨酸酶和血凝素；突变的血凝素形状不同。B）抗原转变源于基因重配。病毒 A 外侧有绿色血凝素和橙色神经氨酸酶；病毒 B 有紫色神经氨酸酶和蓝色血凝素。二者进入同一宿主细胞后产生病毒 C，其具有来自病毒 A 的神经氨酸酶和来自病毒 B 的血凝素。])

#endsection([图片出处])
#columns(2, gutter: 16pt)[
#frefitem("2.1", [典型原核细胞含细胞膜、集中于拟核的染色体 DNA、核糖体和细胞壁。© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。表 2.1：常见原核细胞形状。插图：© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。球菌显微照片：改编自 Janice Haney Carr（美国疾病控制与预防中心）作品，公有领域。杆菌显微照片：改编自美国国家过敏与传染病研究所作品，公有领域，https://commons.wikimedia.org/wiki/File:E.\_coli\_Bacteria\_(7316101966).jpg。弧菌显微照片：改编自 Janice Haney Carr（美国疾病控制与预防中心）作品，公有领域，https://phil.cdc.gov/Details.aspx?pid=6937。球杆菌显微照片：改编自 Janice Carr（美国疾病控制与预防中心）作品，公有领域。螺菌显微照片：改编自 Wolframm Adlassnig 作品，公有领域，https://commons.wikimedia.org/wiki/File:Spirillen.jpg。螺旋体显微照片：改编自美国疾病控制与预防中心作品，公有领域。表 2.2：常见原核细胞排列。© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。])
#frefitem("2.2", [拟核区（绿色虚线所围区域）是原核细胞中 DNA 浓缩的区域。© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。])
#frefitem("2.3", [原核生物特有的三种水平基因转移机制。© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。])
#frefitem("2.4", [原核核糖体（70S）由两个亚基组成：30S（小亚基）和 50S（大亚基），各由蛋白质和 rRNA 成分构成。© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。])
#frefitem("2.5", [原核细胞可有多种类型的内含物。图 a 取自 Moore, R.A., Tuanyok, A. & Woods, D.E. Survival of Burkholderia pseudomallei in Water. BMC Res Notes 1, 11 (2008). https://doi.org/10.1186/1756-0500-1-11，CC BY 2.0。图 b、c、d：© 美国微生物学会，经署名许可再分发。图 e：改编自 Blondeau, M., Guyodo, Y., Guyot, F. 等 Magnetic-field induced rotation of magnetosome chains in silicified magnetotactic bacteria. Sci Rep 8, 7699 (2018). https://doi.org/10.1038/s41598-018-25972-x，CC BY 4.0。图 b、c、d：© 美国微生物学会，经署名许可再分发。])
#frefitem("2.6", [芽孢形成始于不对称细胞分裂。图 a：© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。图 b：© Jonathan Eisen，CC BY 1.0 Generic，https://commons.wikimedia.org/wiki/File:Electron\_micrograph\_of\_endospore\_of\_the\_bacterium\_Carboxydothermus\_hydrogenoformans.png。图 c：美国疾病控制与预防中心，公有领域，https://phil.cdc.gov/Details.aspx?pid=1894。])
#frefitem("2.7", [肽聚糖由交替的 NAM 和 NAG 亚基聚合物组成，并由连接不同聚糖链上 NAM 亚基的肽桥交联。© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。])
#frefitem("2.8", [细菌有两种常见细胞壁结构类型。© 赖斯大学，CC BY 4.0，改编自 © Franciscosp2 “Bacteria cell wall2”，CC BY 3.0 Unported，https://commons.wikimedia.org/wiki/File:Bacteria\_cell\_wall2.svg。])
#frefitem("2.9", [一些革兰阳性菌（包括分枝杆菌科成员）在其结构独特的肽聚糖外侧产生蜡质分枝菌酸。左图：© 赖斯大学，CC BY 4.0，改编自 © Franciscosp2 “Bacteria cell wall2”，CC BY 3.0 Unported，https://commons.wikimedia.org/wiki/File:Bacteria\_cell\_wall2.svg。右图：改编自美国疾病控制与预防中心/Dr George P. Kubica 作品，公有领域，https://commons.wikimedia.org/wiki/File:Mycobacterium\_tuberculosis\_Ziehl-Neelsen\_stain\_02.jpg。])
#frefitem("2.10", [革兰阴性菌细胞外膜含脂多糖（LPS），这是一种由嵌于外膜的脂质 A、核心多糖和 O 侧链组成的毒素。© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。])
#frefitem("2.11", [荚膜是一类由有序多糖层组成的糖萼。左图：© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。右图：© 美国微生物学会，经署名许可再分发。])
#frefitem("2.12", [细菌可产生两种不同类型的蛋白附属物以帮助表面附着。© 美国微生物学会，经署名许可再分发。])
#frefitem("2.13", [细菌鞭毛的基本结构由基体、钩和丝状体组成。改编自 LadyofHats/Mariana Ruiz Villareal 作品，公有领域，https://commons.wikimedia.org/wiki/File:Flagellum\_base\_diagram-en.svg。])
#frefitem("2.14", [有鞭毛细菌可表现出多种鞭毛排列方式。© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。])
#frefitem("2.15", [细菌通过改变鞭毛旋转实现定向运动。© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。表 2.5：革兰染色过程。革兰染色是一种鉴别染色技术，使用初染剂和复染剂区分革兰阳性和革兰阴性菌。© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。])
#frefitem("2.16", [在此标本中，革兰阳性菌#emph[金黄色葡萄球菌]即使加入脱色剂后仍保留结晶紫染料。改编自 © Nina Parker 作品，CC BY 4.0。])
#frefitem("2.17", [齐尔-尼尔森染色使这些#emph[结核分枝杆菌]细胞呈红色，周围生长指示剂呈亚甲蓝。© 美国微生物学会，经署名许可再分发。])
#frefitem("2.18", [使用印度墨汁染色这些新型隐球菌酵母细胞周围的背景。© 美国微生物学会，经署名许可再分发。])
#frefitem("2.19", [#emph[枯草芽孢杆菌]染色标本显示芽孢为绿色，营养细胞为粉色。© 美国微生物学会，经署名许可再分发。])
#frefitem("2.20", [#emph[蜡样芽孢杆菌]（常见食源性疾病病原）的鞭毛染色显示细胞具许多用于运动的鞭毛。改编自美国疾病控制与预防中心作品，公有领域。表 2.6：简单染色。上：改编自美国疾病控制与预防中心作品，公有领域。中：改编自 Danovaro, R., Dell’Anno, A., Pusceddu, A. 等 The first metazoa living in permanently anoxic conditions. BMC Biol 8, 30 (2010). https://doi.org/10.1186/1741-7007-8-30 图 1C，CC BY 2.0。下：© 改编自 Anh-Hue Tu 作品，CC BY 4.0。])
#frefitem("2.21", [电子显微照片显示二分裂后的两个#emph[鼠伤寒沙门菌]细胞。左图：改编自美国疾病控制与预防中心作品，公有领域。右图：© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。])
#frefitem("2.22", [细菌培养生长曲线以活菌数对数对时间作图表示。© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。])
#frefitem("2.23", [两图均说明初始种群为一个细胞、倍增时间为 1 小时的细菌样本在对数期的种群增长。© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。])
#frefitem("2.24", [立克次体需要特殊染色方法才能在显微镜下看到。改编自美国疾病控制与预防中心作品，公有领域。])
#frefitem("2.25", [在巧克力琼脂平板上菌落生长的#emph[脑膜炎奈瑟菌]。美国疾病控制与预防中心，公有领域。])
#frefitem("2.26", [#emph[费氏弧菌]是一种生物发光细菌。左图：© 美国微生物学会，经署名许可再分发。右图：改编自 © Margaret McFall-Ngai 作品，CC BY 4.0，https://commons.wikimedia.org/wiki/File:Hawaiian\_Bobtail\_squid.tiff。])
#frefitem("2.27", [#emph[嗜肺军团菌]（军团病病原体）在温水中繁殖。左图：改编自美国疾病控制与预防中心作品，公有领域。右图：公有领域。])
#frefitem("2.28", [#emph[伤寒沙门菌]是伤寒的病原体。美国疾病控制与预防中心，公有领域。])
#frefitem("2.29", [黏细菌形成子实体。改编自 Michiel Vos 在 (2005) Antisocial Behavior in Cooperative Bacteria (or, Why Can’t Bacteria Just Get Along?). PLoS Biol 3(11): e398. https://doi.org/10.1371/journal.pbio.0030398 中的作品，https://commons.wikimedia.org/wiki/File:Myxococcus\_xanthus.png，CC BY 2.5。])
#frefitem("2.30", [#emph[幽门螺杆菌]可引起慢性胃炎，进而导致溃疡和胃癌。作者 Yutaka Tsutsumi，经许可使用，https://commons.wikimedia.org/wiki/File:EMpylori.jpg。])
#frefitem("2.31", [衣原体感染宿主始于代谢不活跃的原体进入上皮细胞。改编自美国疾病控制与预防中心作品，公有领域。])
#frefitem("2.32", [螺旋体通常用暗视野显微镜观察（左）。左：改编自美国疾病控制与预防中心作品，公有领域。中：© 改编自 Guyard C, Raffel SJ, Schrumpf ME, Dahlstrom E, Sturdevant D, Ricklefs SM, 等 (2013) Periplasmic Flagellar Export Apparatus Protein, FliH, Is Involved in Post-Transcriptional Regulation of FlaB, Motility and Virulence of the Relapsing Fever Spirochete Borrelia hermsii. PLoS ONE 8(8): e72550. https://doi.org/10.1371/journal.pone.0072550 图 2a 和 e，CC0/公有领域。右：© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。])
#frefitem("2.33", [拟杆菌最多可占人类肠道正常菌群的 30%。NOAA，公有领域。])
#frefitem("2.34", [（a）固着型浮霉菌具有固着器，使其能附着于水生环境中的表面。© 美国微生物学会，经署名许可再分发。])
#frefitem("2.35", [紫色和绿色硫细菌利用细菌叶绿素进行光合作用。改编自 kOchstudiO 作品，公有领域，https://commons.wikimedia.org/wiki/File:Green\_d\_winogradsky.jpg。])
#frefitem("2.36", [（a）#emph[铜绿微囊藻]是常见于淡水生境的蓝细菌。a 图：改编自 Dr. Barry H. Rosen/美国地质调查局作品；b 图：改编自 NOAA 作品。公有领域。])
#frefitem("2.37", [#emph[以色列放线菌]。a 图：改编自 Graham Beards 作品，CC BY 3.0，https://commons.wikimedia.org/wiki/File:Actinomyces\_israelii.jpg。b 图：改编自美国疾病控制与预防中心作品，公有领域，https://commons.wikimedia.org/wiki/File:Corynebacterium\_diphtheriae\_Gram\_stain.jpg。c 图：改编自 Mwakigonja, A.R., Torres, L.M.M., Mwakyoma, H.A. 等 Cervical cytological changes in HIV-infected patients attending care and treatment clinic at Muhimbili National Hospital, Dar es Salaam, Tanzania. Infect Agents Cancer 7, 3 (2012). https://doi.org/10.1186/1750-9378-7-3 图 3，CC BY 2.0。])
#frefitem("2.38", [#emph[艰难梭菌]是一种革兰阳性杆菌，常在抗菌药物清除正常肠道菌群后引起严重结肠炎和腹泻。改编自美国疾病控制与预防中心作品，公有领域。])
#frefitem("2.39", [#emph[化脓性链球菌]革兰染色标本显示该菌特征性的链状球菌形态。© 美国微生物学会，经署名许可再分发。])
#frefitem("2.40", [在此革兰染色标本中，形成链的紫色杆状细胞是革兰阳性菌#emph[蜡样芽孢杆菌]。a 图：改编自 © Bibliomaniac 15 作品，CC BY 3.0 Unported，https://commons.wikimedia.org/wiki/File:Bacillus\_cereus\_and\_Escherichia\_coli.jpg；b 图：改编自美国疾病控制与预防中心作品，公有领域，https://commons.wikimedia.org/wiki/File:Bacillus\_cereus\_01.png。])
#frefitem("2.41", [#emph[金黄色葡萄球菌]的这张扫描电镜图显示典型的葡萄串状细胞簇。改编自美国疾病控制与预防中心作品，公有领域。])
#frefitem("2.42", [#emph[结核分枝杆菌]在 Löwenstein-Jensen（LJ）琼脂上形成独特菌落。美国疾病控制与预防中心，公有领域。])
#frefitem("2.43", [癣表现为隆起的环，在棕色或黑色皮肤上呈灰色或棕色（a），在较浅皮肤上呈红色（b）。美国疾病控制与预防中心，公有领域。])
#frefitem("2.44", [扫描电镜图显示沙鼠肠道内许多处于滋养体（摄食期）的#emph[贾第虫]寄生原虫。改编自美国疾病控制与预防中心作品，公有领域。])
#frefitem("2.45", [在艾美耳球虫的有性/无性生活史中，卵囊（插图）随粪便排出，被新宿主摄入后可致病。“life cycle”“micrograph”：改编自 USDA 作品，公有领域。])
#frefitem("2.46", [#emph[草履虫]属具有称为纤毛的毛状附属物用于运动。© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。])
#frefitem("2.47", [细胞黏菌#emph[盘基网柄菌]。作者 Bruno in Columbus，公有领域，https://commons.wikimedia.org/wiki/File:Dictyostelium\_Aggregation.JPG。（b）#emph[煤绒菌]。作者 Siga，公有领域，https://commons.wikimedia.org/wiki/File:Fuligo\_septica\_bl1.JPG。])
#frefitem("2.48", [细胞黏菌#emph[盘基网柄菌]的生活史。© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。照片改编自 © thatredhead4，CC BY 2.0，https://flic.kr/p/6JdBCD。])
#frefitem("2.49", [原质团黏菌以大多核变形虫样细胞存在，形成繁殖柄产生孢子，孢子分裂为配子。© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。])
#frefitem("2.50", [顶复门为寄生性原生生物。左：© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。右：改编自 © Ute Frevert 作品，CC BY 2.5 Generic，https://commons.wikimedia.org/wiki/File:Malaria.jpg。])
#frefitem("2.51", [该#emph[结肠小袋纤毛虫]标本为分离自灵长类肠道的滋养体。改编自 Kouassi RY, McGraw SW, Yao PK, Abou-Bacar A, Brunet J, Pesson B, Bonfoh B, N’goran EK, Candolfi E. Diversity and prevalence of gastrointestinal parasites in seven non-human primates of the Taï National Park, Côte d’Ivoire. Parasite. 2015;22:1. doi: 10.1051/parasite/2015001 图 2g，CC BY 4.0，https://commons.wikimedia.org/wiki/File:Balantidium\_coli\_trophozoite.jpg。])
#frefitem("2.52", [草履虫有原始口（称为口沟）摄食，有肛孔排泄。左：© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。右：Luis Fernández García，CC BY SA 3.0 Unported，https://commons.wikimedia.org/wiki/File:Paramecium.jpg。])
#frefitem("2.53", [#emph[Stentor roeselie] 的微分干涉差显微照片（放大 ×65）显示胞口周围结构边缘的纤毛；纤毛移动食物颗粒。改编自 © picturepest 作品，https://flic.kr/p/oRgy8Q，CC BY 2.0。])
#frefitem("2.54", [腐生卵菌（水霉）包围一只死昆虫。改编自 © Thomas Bresson 作品，https://commons.wikimedia.org/wiki/File:Dead\_insect\_(6).jpg，CC BY 2.0。])
#frefitem("2.55", [眼虫示意图显示其典型结构，如眼点和鞭毛。左：改编自 © Claudio Miklos 作品，公有领域，https://commons.wikimedia.org/wiki/File:Euglena\_diagram.jpg。右：改编自 David Shykind 作品，公有领域，https://commons.wikimedia.org/wiki/File:Euglena\_pellicle\_2.jpg。])
#frefitem("2.56", [#emph[布氏锥虫]是非洲锥虫病的病原体，其生活史的一部分在舌蝇中度过，一部分在人体内度过。改编自美国疾病控制与预防中心作品；“photo”：DPDx/美国疾病控制与预防中心。公有领域。])
#frefitem("2.57", [蛲虫#emph[蠕形住肠蛲虫]的显微照片。改编自美国疾病控制与预防中心作品，公有领域。])
#frefitem("2.58", [扁形动物门分为四个纲。图 a、b、d：公有领域。图 c：改编自 © Flukeman 作品，CC BY 2.5 Generic，https://commons.wikimedia.org/wiki/File:F.magna\_1\_a\_F.hepatica\_2.jpg。])
#frefitem("2.59", [该肝吸虫#emph[泰国后睾吸虫]前端可见口吸盘。左：© 改编自 Sripa B., Kaewkes S., Sithithaworn P., Mairiang E., Laha T., 等 (2007). “Liver Fluke Induces Cholangiocarcinoma”. PLoS Medicine 4(7): e201. doi:10.1371/journal.pmed.0040201 图 2，CC BY 2.5 Generic，https://commons.wikimedia.org/wiki/File:Opisthorchis\_viverrini\_3.png。右：改编自美国疾病控制与预防中心作品，公有领域。])
#frefitem("2.60", [#emph[血吸虫]属生活史包括数种水螺作为第二宿主。示意图：© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。改编自美国疾病控制与预防中心作品，公有领域，https://www.cdc.gov/dpdx/schistosomiasis/modules/Schistomes\_LifeCycle\_lg.jpg。步骤 3 照片：改编自 © Lewis FA, Liang Y-s, Raghavan N, Knight M (2008) The NIH-NIAID Schistosomiasis Resource Center. PLoS Negl Trop Dis 2(7): e267. https://doi.org/10.1371/journal.pntd.0000267 图 1，CC BY。])
#frefitem("2.61", [绦虫生活史。示意图：改编自美国疾病控制与预防中心作品。步骤 1、2、4、5、6 图：公有领域。步骤 3 图：© 美国微生物学会，经署名许可再分发。])
#frefitem("2.62", [多细胞真菌（霉菌）形成菌丝，可有隔膜或无隔膜。© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。])
#frefitem("2.63", [#emph[荚膜组织胞浆菌]是一种二型性真菌，生长于暴露于鸟粪或蝙蝠粪（guano）的土壤（左上）。改编自美国疾病控制与预防中心作品，公有领域。])
#frefitem("2.64", [接合菌具有有性和无性生活史。在有性生活史中，+ 和 − 交配型接合形成接合孢子囊。© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。])
#frefitem("2.65", [这些图像显示无性产生的孢子。左：改编自美国疾病控制与预防中心作品，公有领域。右：改编自 Ciar 作品，公有领域，https://commons.wikimedia.org/wiki/File:Moldy\_old\_bread.JPG。])
#frefitem("2.66", [该明场显微照片显示真菌 #emph[Talaromyces flavus] var. #emph[flavus] 的子囊释放子囊孢子。改编自美国疾病控制与预防中心作品，公有领域。])
#frefitem("2.67", [这些在子囊内排成行的子囊孢子为有性产生。© Peter G. Werner，CC BY 3.0 Unported，https://commons.wikimedia.org/wiki/File:Morelasci.jpg。])
#frefitem("2.68", [子囊菌生活史的性阶段以产生子囊为特征。© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。])
#frefitem("2.69", [担子菌生活史在单倍体世代与菌丝中含两个核（双核体）的延长阶段之间交替。© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。表 2.17：部分真菌类群。图 a：子囊菌门显微照片，改编自 Dr. Lucille Georg（美国疾病控制与预防中心）作品，公有领域，https://commons.wikimedia.org/wiki/File:Aspergillus\_niger\_01.jpg。图 b：担子菌门，改编自 Sanislaw Skowron 作品，公有领域，https://commons.wikimedia.org/wiki/File:Amanita\_phalloides\_young.jpg。图 c：微孢子虫显微照片，改编自美国疾病控制与预防中心作品，公有领域，https://www.cdc.gov/dpdx/microsporidiosis/images/2/Microsporidia\_2012.jpg。图 d：接合菌门显微照片，改编自 Agong 作品，公有领域，https://commons.wikimedia.org/wiki/File:Rhizopus\_fungus.jpg。])
#frefitem("2.70", [（a）在此透射电镜图中，噬菌体（感染细菌的病毒）与其感染的细菌细胞相比显得很小。左：改编自美国能源部科学办公室、LBL、PBD 作品，公有领域。右：© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。])
#frefitem("2.71", [病毒大小相对于大多数细菌和真核细胞及其细胞器而言很小。© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。])
#frefitem("2.72", [无包膜腺病毒利用其衣壳上由糖蛋白构成的刺突与宿主细胞结合。左上：改编自 NIAID 作品，公有领域。左下：改编自美国疾病控制与预防中心作品，公有领域。右：© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。])
#frefitem("2.73", [病毒衣壳可呈（a）螺旋形、（b）多面体形或（c）复合形状。左上：改编自 USDA ARS 作品，公有领域。中上：改编自美国能源部作品，公有领域。右上：威斯康星大学拉克罗斯分校微生物学项目，合理使用，https://web.archive.org/web/20220531010814/https://commons.wikimedia.org/wiki/File:Monkeypox.gif。下：© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。])
#frefitem("2.74", [烈性噬菌体只表现出图示的裂解周期。© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。])
#frefitem("2.75", [温和噬菌体同时具有裂解周期和溶原周期。© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。])
#frefitem("2.76", [本流程图说明局限性转导的机制。© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。])
#frefitem("2.77", [流感病毒是少数在细胞核内复制的 RNA 病毒之一。© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。])
#frefitem("2.78", [RNA 病毒可含 +ssRNA，核糖体可直接读取以合成病毒蛋白。© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。])
#frefitem("2.79", [HIV 是一种有包膜的二十面体逆转录病毒，与免疫细胞表面受体附着并与细胞膜融合。改编自 NIAID、NIH 作品，公有领域。])
#frefitem("2.80", [水痘-带状疱疹病毒，即引起水痘的病毒。左：改编自 Erskine Palmer 和 B.G. Partin/CDC 作品，https://commons.wikimedia.org/wiki/File:Varicella\_(Chickenpox)\_Virus\_PHIL\_1878\_lores.jpg。比例尺数据来自 Matt Russell，CC BY 4.0。右：© Paulo O.，合理使用，https://flic.kr/p/8Dt2fc。])
#frefitem("2.81", [噬菌体种群的一步生长曲线遵循三个步骤。© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。#linebreak()表 2.20：特定病毒的细胞病变效应。© 美国微生物学会，经署名许可再分发。])
#frefitem("2.82", [本图显示血凝试验的可能结果。改编自美国疾病控制与预防中心作品，公有领域。])
#frefitem("2.83", [与快速的非处方验孕试纸类似，病毒抗原 EIA 需要将几滴稀释的患者血清或血浆加于膜滤器（1）。改编自 “Cavitri” 作品，CC BY 3.0 Unported，https://commons.wikimedia.org/wiki/File:ELISA\_diagram.png。])
#frefitem("2.84", [内源性正常朊蛋白（PrPc）遇到致病型朊蛋白（PrPSc）时转化为致病形式。左：© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。右：改编自 USDA/Dr. Al Jenny 作品，公有领域，https://commons.wikimedia.org/wiki/File:Histology\_bse.jpg。])
#frefitem("2.85", [克雅病（CJD）是一种引起神经组织变性的致死性疾病。左：改编自 © Dr. Laughlin Dawes 作品，CC BY 4.0。右上：改编自 © Suzanne Wakim 作品，CC BY 4.0。右下：改编自美国疾病控制与预防中心作品，公有领域。])
#frefitem("2.86", [使用科赫法则确认病原体为特定疾病病因的步骤。© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。])
#frefitem("2.87", [此类图通过将病原体浓度对感染后死亡实验动物的百分比作图来确定 LD50。© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。])
#frefitem("2.88", [图中显示病原体进入身体的不同侵入门户。© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。])
#frefitem("2.89", [生物膜中细菌产生的糖萼使细胞能附着于宿主组织及医疗器械，如此处所示的导管表面。改编自美国疾病控制与预防中心作品，公有领域。])
#frefitem("2.90", [#emph[幽门螺杆菌]能够通过产生使其穿过覆盖上皮细胞黏蛋白层的毒力因子侵入胃内衬。改编自 Zina Deretsky（美国国家科学基金会）作品，公有领域。])
#frefitem("2.91", [病原体通过不同排出门户离开感染宿主身体以感染新宿主。© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。])
#frefitem("2.92", [该患者右手组织水肿。署名 OpenStaxCNX，CC BY 3.0 Unported，https://commons.wikimedia.org/wiki/File:2707\_Edema\_of\_Right\_Hand\_Due\_to\_Allergic\_Reaction.jpg。])
#frefitem("2.93", [透明质酸是发现于连接相邻细胞的表皮层中的聚合物。© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。])
#frefitem("2.94", [脂多糖由脂质 A、核心糖脂和 O 特异性多糖侧链组成。© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。])
#frefitem("2.95", [在 A-B 毒素中，B 成分通过与特定细胞表面受体相互作用与宿主细胞结合。改编自 © “Biology Discussion Forum”/YouTube 作品，CC BY 4.0。])
#frefitem("2.96", [白喉毒素抑制蛋白质合成的机制。© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。])
#frefitem("2.97", [肉毒毒素和破伤风毒素的机制。左：改编自美国疾病控制与预防中心作品。右：© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。])
#frefitem("2.98", [（a）细菌细胞周围荚膜的显微照片。左：改编自美国疾病控制与预防中心作品，公有领域。中、右：© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。])
#frefitem("2.99", [流感病毒中的抗原漂变和抗原转变。© 赖斯大学，OpenStax Microbiology，CC BY 4.0，https://openstax.org/details/books/microbiology。])
]

#endsection([参考文献])
#columns(2, gutter: 16pt)[
#refitem("1", [R. Sinclair et al. “Persistence of Category A Select Agents in the Environment.” #emph[Applied and Environmental Microbiology] 74 no. 3 (2008):555–563.])
#refitem("2", [T.J. Silhavy, D. Kahne, S. Walker. “The Bacterial Cell Envelope.” #emph[Cold Spring Harbor Perspectives in Biology] 2 no. 5 (2010):a000414.])
#refitem("3", [L. Gana, S. Chena, G.J. Jensena. “Molecular Organization of Gram-Negative Peptidoglycan.” #emph[Proceedings of the National Academy of Sciences of the United States of America] 105 no. 48 (2008):18953–18957])
#refitem("4", [J.A. Garnetta et al. “Structural Insights Into the Biogenesis and Biofilm Formation by the #emph[Escherichia coli] Common Pilus.” #emph[Proceedings of the National Academy of Sciences of the United States of America] 109 no. 10 (2012):3950–3955.])
#refitem("5", [T. Proft, E.N. Baker. “Pili in Gram-Negative and Gram-Positive Bacteria—Structure, Assembly and Their Role in Disease.” #emph[Cellular and Molecular Life Sciences] 66 (2009):613.])
#refitem("6", [C.R. Woese. “Bacterial Evolution.” #emph[Microbiological Review] 51 no. 2 (1987):221–271.])
#refitem("7", [H. Reichenbach. “Myxobacteria, Producers of Novel Bioactive Substances.” #emph[Journal of Industrial Microbiology & Biotechnology] 27 no. 3 (2001):149–156.])
#refitem("8", [S. Suerbaum, P. Michetti. “#emph[Helicobacter pylori] infection.” #emph[New England Journal of Medicine] 347 no. 15 (2002):1175–1186.])
#refitem("9", [R.C. Fuller et al. “Carbon Metabolism in #emph[Chromatium].” #emph[Journal of Biological Chemistry] 236 (1961):2140–2149.])
#refitem("10", [T.T. Selao et al. “Comparative Proteomic Studies in #emph[Rhodospirillum rubrum] Grown Under Different Nitrogen Conditions.” #emph[Journal of Proteome Research] 7 no. 8 (2008):3267–3275.])
#refitem("11", [A. De los Rios et al. “Ultrastructural and Genetic Characteristics of Endolithic Cyanobacterial Biofilms Colonizing Antarctic Granite Rocks.” #emph[FEMS Microbiology Ecology] 59 no. 2 (2007):386–395.])
#refitem("12", [T. Cavalier-Smith. “Membrane Heredity and Early Chloroplast Evolution.” #emph[Trends in Plant Science] 5 no. 4 (2000):174–182.])
#refitem("13", [S. Zhang, D.A. Bryant. “The Tricarboxylic Acid Cycle in Cyanobacteria.” #emph[Science] 334 no. 6062 (2011):1551–1553.])
#refitem("14", [A. Cain et al. “Cyanobacteria as a Biosorbent for Mercuric Ion.” Bioresource Technology 99 no. 14 (2008):6578–6586.])
#refitem("15", [C.S. Ku et al. “Edible Blue-Green Algae Reduce the Production of Pro-Inflammatory Cytokines by Inhibiting NF-κB Pathway in Macrophages and Splenocytes.” #emph[Biochimica et Biophysica Acta] 1830 no. 4 (2013):2981–2988.])
#refitem("16", [I. Stewart et al. "Cyanobacterial Poisoning in Livestock, Wild Mammals and Birds – an Overview." #emph[Advances in Experimental Medicine and Biology] 619 (2008):613–637.])
#refitem("17", [J. Flegr et al. “Toxoplasmosis—A Global Threat. Correlation of Latent Toxoplasmosis With Specific Disease Burden in a Set of 88 Countries.” #emph[PloS ONE] 9 no. 3 (2014):e90203.])
#refitem("18", [J. Flegr. “Effects of Toxoplasma on Human Behavior.” #emph[Schizophrenia Bull] 33, no. 3 (2007):757–760.])
#refitem("19", [Won K, Kruszon-Moran D, Schantz P, Jones J. “National seroprevalence and risk factors for zoonotic Toxocara spp. infection.” In: Abstracts of the 56th American Society of Tropical Medicine and Hygiene; Philadelphia, Pennsylvania; 2007 Nov 4-8.])
#refitem("20", [N. Philippe et al. “Pandoraviruses: Amoeba Viruses with Genomes up to 2.5 Mb Reaching that of Parasitic Eukaryotes.” #emph[Science]341, no. 6143 (2013): 281–286.])
#refitem("21", [J. Cohen. “What’s Old Is New: 1918 Virus Matches 2009 H1N1 Strain. #emph[Science] 327, no. 5973 (2010): 1563–1564.National Institute of Neurological Disorders and Stroke. “Creutzfeldt-Jakob Disease Fact Sheet.” http://www.ninds.nih.gov/disorders/cjd/detail\_cjd.htm (accessed December 31, 2015) / https://www.ninds.nih.gov/health-information/disorders/creutzfeldt-jakob-disease (accessed March 19, 2025).])
#refitem("22", [M. Otto. “#emph[Staphylococcus epidermidis]--The ‘Accidental’ Pathogen.” #emph[Nature Reviews Microbiology] 7 no. 8 (2009):555–567.])
#refitem("23", [D. Davies. “Understanding Biofilm Resistance to Antibacterial Agents.” #emph[Nature Reviews Drug Discovery] 2 (2003):114–122.])
#refitem("24", [V. Meka. “Panton-Valentine Leukocidin.” http://www.antimicrobe.org/h04c.files/history/PVL-S-aureus.asp (accessed before 2025) / https://web.archive.org/web/20220504110622/http://www.antimicrobe.org/h04c.files/history/PVL-S-aureus.asp (accessed March 26, 2025)])
]
