#import "../template.typ": *
#import "../figures.typ": *

#chap(5, [化解临床前生物医学研究中探索与验证之间的张力])

#byline([Ulrich Dirnagl])

#affil-note(([U. Dirnagl (\*)], [Department of Experimental Neurology and Center for Stroke Research Berlin, Charité –], [Universitätsmedizin Berlin, Berlin, Germany], [QUEST Center for Transforming Biomedical Research, Berlin Institute of Health (BIH), Berlin,], [Germany], [e-mail: ulrich.dirnagl\@charite.de],))

#chap-outline((([1], [引言]), ([2], [探索与验证的区分]), ([3], [探索必然导致高假阳性率]), ([4], [分叉路径的花园]), ([5], [确认必须剔除探索中的假阳性]), ([6], [精确重复不等于确认]), ([7], [探索性研究与验证性研究的设计、分析与解释]), ([8], [未经确认不得发表？]), ([9], [团队科学与临床前多中心试验]), ([10], [化解探索与验证之间的张力]),))

通过胜任的重复加以确认，是现代

科学的奠基性原则。然而，生物医学研究者因创新而获得回报，而非

因确认而获得回报，且验证性研究常被贴上缺乏原创性的标签，

并因此面临发表障碍。结果是，当前的生物医学

文献由探索性研究所主导，而更复杂的是，这些研究

往往伪装成验证性研究。直到最近，科学家和公众才

开始意识到，生物医学中那些备受瞩目的研究结果常常无法

被重复。因此，确认在保障研究结果稳健性的探索中已成为核心议题。

那些正在拓展或挑战

当前已知边界的研究，必然会产生

大量假阳性结果。因此，由于发现——科学进步的驱动力——

科学进步，不可避免地与高假阳性率联系在一起，并且无法

支持验证性推断，因此需要对关键结果进行专门的验证性研究。

用于关键结果。在本章中，我将论证两者之间的张力

研究的模式——探索与验证——若能从概念和实践上加以区分，便可迎刃而解。我将讨论

探索性研究与验证性研究的独特之处，重点探讨二者在研究设计、分析与解释方面的

探索性与验证性研究，重点关注二者各自的特定特征

设计、分析与解释。

#kw-line[假阴性 · 假阳性 · 临床前随机对照试验 · 重复（研究） · 可重复性 · 统计学 科学，无尽的前沿（V. Bush） 勇往直前，去前人未曾涉足之地（G. Roddenberry） 不可重复的单一事件对科学而言毫无意义（K. Popper）]

#sec("1", [引言])

科学家与公众对科学的看法偏向于创新、新颖与发现。然而，作为无法重复的单一事件，发现对科学而言毫无意义（Popper 1935）。因此，自文艺复兴时期现代科学发端以来，通过可靠的重复加以验证便一直是其奠基性原则之一。大多数科学家都认识到验证自身或他人结果与结论的必要性。然而，他们因创新而获得回报，而非因验证。验证性研究常被贬为缺乏原创性，并在发表上面临障碍。结果，当前的生物医学文献由探索所主导，而探索常常被伪装成验证。事实上，许多已发表的文章声称自己发现了一种现象，并用同一实验对其加以验证，这在逻辑上是不可能的：同一批数据不能既用于生成假设又用于检验假设。此外，探索性结果往往被冠以涉及面甚广的论断，宣称所观察到的现象对某种疾病未来的治疗乃至治愈具有意义。由于探索的结果只能是初步的，此类论断必须以经过验证的结果为基础。

#sec("2", [探索与验证的区分])

近来，科学家与公众开始担忧研究结果常常无法重复（Begley and Ellis 2012; Prinz et al. 2011; Baker 2016），以及将生物医学发现转化为改善患者治疗的疗法时损耗率极高（Dirnagl 2016）。毫无疑问，所谓的可重复性危机与转化障碍有着复杂的根源，其中重要的一点是大多数疾病的病理生理学极其复杂，以及许多“低垂的果实”（例如抗生素、抗糖尿病药、抗高血压药，以及多发性硬化、帕金森病和癫痫的治疗方法等，仅举数例）已被摘取。尽管如此，受偏倚干扰且缺乏统计功效的结果往往必然是虚假的（Ioannidis 2005），因而难以得到确认。我将论证，这两种研究模式需要加以区分，且临床前证据的临床转化应建立在验证的基础之上（Kimmelman et al. 2014）。因此，探索与验证对于生物医学研究的进展同等重要：在探索性研究中，研究者应致力于生成稳健的疾病病理生理学理论；在验证性研究中，研究者应致力于在相关动物模型中证明强效且可重复的治疗效应。在下文中，我将探讨这对实验设计、分析、解释与发表具有哪些直接而相关的后果。

#sec("3", [探索必然导致高假阳性率])

推动现有知识边界或挑战现有认识的研究必然会产生大量假阳性结果。事实上，初始发现越具原创性，其后能被证实的可能性就越小。这正是前沿甚至范式转换（Kuhn 1962）研究必须以低基础率为前提运行的直接而简单的结果，即所检验的假设实际上为真的先验概率很低。换言之，研究越主流、越不新颖，其假设最终被证实为真的可能性就越大。这一点很容易用统计学加以表述，无论是频率学派还是贝叶斯学派。例如，如果研究设定的假设为真的概率为 10%（这是一个保守估计），并且在 α 水平 5% 下接受 I 类错误、在 20% 下接受 II 类错误（即 80% 统计功效），那么将近 40% 的情况下，它会拒绝原假设（即得出具有统计学显著性的结果），而原假设实际上为真（假阳性）（Colquhoun 2014）。换言之，在这些条件下——而临床前医学中的实际情况甚至更为不利，其统计功效常常只有 50% 甚至更低（Button et al. 2013; Dirnagl 2006）——结果的阳性预测值（PPV）远劣于 I 类错误水平。这带来了严重后果，尤其是因为许多研究者混淆了 PPV 与显著性水平，从而滋生出一种错觉，认为自己仅在 5% 的情况下错误地接受假设，这一水平令人满意。作为推论，在这些条件下

真实效应量将被高估将近 50%。关于详细讨论以及用于模拟不同情形的 R 代码，参见 Colquhoun（2014）。

#sec("4", [分叉路径的花园])

“分岔小径的花园”（1944）是一个隐喻，统计学家 Gelman 和 Loken（2013）借用自豪尔赫·路易斯·博尔赫斯（1899—1986）的小说，用以批判心理学与生物医学研究中的实验设计、分析与解释：在探索性研究中，研究人员沿着分岔的小径穿行于知识的花园之中。这种漫游看似富有诗意，却暗藏某些危险。在穿越迷宫的过程中，研究人员以归纳式的决定论方式前行。他（或她）完全没有注意到自己所拥有的诸多自由度。这些自由度可能来自例如对实验的另一种分析（或解释）、偶然的假阳性或假阴性结果、选择另一种抗体或小鼠品系，或者选择另一篇文献作为进一步实验和解释的基础。这座迷宫是无限的，穿过它的路不止一条，而是有许多条，出口也有许多个。而且，由于我们的研究人员是以探索性的方式前行，他并未事先制定任何规则来规定应如何开展分析或规划后续实验。因此，许多其他可能的结果都被他忽略了，因为他所循的是他自己铺设的小径。结果是，他高估了自己所产生的证据的强度。尤其是，他高估了显著的 P 值对于其探索性漫游意味着什么。他本应将自己的结果与所有本可采用的替代性分析及解释进行比较，而这显然是一个荒谬的建议。事实上，在“分岔小径的花园”中，统计显著性的经典定义（如 P < 0.05）并不适用，因为它规定：在不存在效应的情况下，偶然遇到同样极端甚至更极端结果的概率低于 5%。你必须把花园中所有可能出现的数据和分析都考虑在内。这些其他路径中的每一条也都可能得到统计学显著的结果。然而，在探索性研究中，这样的比较是不可能的。如果你仍然计算出 P 值，那么根据 Gelman 和 Loken 的观点，你得到的将是一台“用于生产和发表随机模式的机器”。这一切所带来的后果是，我们从探索中得到的知识，其稳健性不如那一连串统计学显著的结果可能让我们相信的那样；而且，在探索中使用检验统计量帮助甚微，甚至可能多余，乃至具有误导性。

至此我们必须总结道，探索性研究即使质量极高，且没有选择性使用数据、没有 p-hacking（收集、选择或分析数据，直到统计学上不显著的结果变得显著），也没有 HARKING（“在结果已知之后再提出假设”），其所得结果充其量也只是初步的，为进一步的探究和确认提供基础。在这一背景下，令人清醒的是，现代频率派统计学的奠基人之一 Ronald Fisher 认为，仅在 5% 水平上显著的结果只是“值得再看一眼”（Nuzzo 2014）。而如今，临床试验可能就建立在这样的临床前发现之上。

#sec("5", [确认必须剔除探索中的假阳性])

由于发现过程不可避免地与高假阳性率相联系，且无法支持验证性推断，因此关键结果需要专门的验证性研究。如果结果是关键性的，并且是进一步研究的依据、因而会消耗资源，如果它们直接或间接地可能影响人类健康（例如，为未来临床开发的设计提供依据，包括人体试验（Yarborough et al. 2018）），或者如果它们在挑战某一领域公认的证据，那么这些结果就是关键性的，必须予以确认。探索必须非常灵敏，因为它必须能够如实捕捉到罕见但至关重要的结果（例如，阿尔茨海默病或癌症的治愈方法）；另一方面，确认必须具有高度特异性，因为对假阳性或不稳健的发现进行进一步研究和开发是浪费的，也是不道德的（Al-Shahi Salman et al. 2014）。

#sec("6", [精确重复不等于确认])

许多实验人员 routinely 重复自己的发现，并且只有在最初的发现得到重复后才继续开展一条研究路线。这值得称赞，但有几项注意事项。其一，一项在设计上精确模仿原始研究的重复研究，其信息量可能并不像大多数研究者所设想的那样大。与直觉相反，在精确重复中，使用新样本但样本量和处理组相同，并假设原始实验中发现的效应（p < 0.05，但 p 并不 × 0.05）等于真实的总体效应，则重复的概率（即再次获得相同或更大效应的显著结果的概率）仅为 50%（Goodman 1992）。换言之，对于一个在接近 5% 水平上显著的真正发现，其精确重复的预测价值就像抛硬币一样！顺便说一句，这正是 III 期临床试验（旨在确认）的样本量远大于 II 期临床试验（旨在探索）的主要原因。关于重复研究样本量计算的更多细节，参见 Simonsohn（2015）。

精确重复的第二个问题，特别是如果由做出最初观察的同一团队进行，就是系统误差问题。在科学近现代史上，关于搞砸的重复研究最令人尴尬且最具说明性的例子之一，涉及发现中微子比光速运动得更快。由声誉卓著的物理学家进行的一项大型国际实验的结果不仅震动了物理学界，还震撼了整个世界。中微子由日内瓦 CERN 的粒子加速器产生，并被发送进行一段 730 km 的旅程。它们的到达由埋在白云石山脉数千米岩石中的探测器记录。出乎意料的是，中微子比沿同一路线行进的光子到达得更快。该实验被重复了数次，结果仍然显著，p 值小于 3 × 10⁻⁷。在论文发表（OPERA Collaboration

2011）及媒体轰动之后的数周内，物理学家发现用于测量距离的 GPS 未正确同步，且有一根电缆松动。

#sec("7", [探索性研究与验证性研究的设计、分析与解释])

因此，探索性研究与验证性研究需要不同的研究设计。验证并非探索性实验的简单重复。探索性研究与验证性研究在许多方面存在差异。探索可以在没有任何假设的情况下开始（“无偏”），而恰当的假设则是任何验证工作必然的起点。探索旨在研究生理或病理生理机制，或致力于药物发现。探索所得的初步结果若确有意义，则需要加以验证。对假设的验证是验证性研究的默认主要终点，而次要终点则可以进行探索。两种模式都需要具备高度的内部有效性，这意味着二者都需要通过随机化、盲法以及预先规定纳入和排除标准，有效控制偏倚（选择偏倚、检测偏倚、失访偏倚等）。值得注意的是，偏倚控制在探索性研究中与在验证性研究中同等重要。在研究开始之前制定实验设计与分析计划，对探索性研究可能有用，但对验证性研究则是必需的。可推广性在验证性研究中比在探索性研究中更为重要，因此验证性研究需要具备高度的外部有效性。视所研究的疾病而定，这可能包括使用老年动物或患有合并症的动物。统计功效对任何类型的实验研究都很重要，因为功效低不仅会导致较高的假阴性率，还会增加假阳性结果的数量，并导致对效应量的高估（Button et al. 2013）。然而，由于探索旨在发现什么可能有效或什么“为真”，因此应尽量减少 II 型错误，从而需要较高的统计功效。相反，由于验证旨在剔除假阳性，I 型错误便成为主要关注点。为确保统计功效足以检出目标效应量，在探索性模式中推荐进行先验样本量计算，而在验证性研究中则是必需的；在验证性研究中，可达到的效应量和方差可以从先前的探索性证据中估计得出。由于存在多方面的限制，包括探索性研究（1）通常收集许多终点，因而进行多重组间比较，（2）通常统计功效不足，以及（3）在研究者在动物品系、生物制剂的选择以及结局参数的选择及其分析方面几乎拥有无限的自由度（“分岔路径花园”，见上文及（Gelman and Loken 2013）），因此统计显著性检验（如 t 检验、方差分析等）用处不大；探索中的重点应放在恰当的描述性统计上，包括变异性度量与置信区间。相反，在验证性模式中，预先规定的分析计划需要描述计划采用的统计显著性检验。为防止结局转换和发表偏倚，在验证性研究中，假设、实验计划和分析计划应当预注册（Nosek et al. 2018）。预注册可以设定禁发期直至研究结果发表，因此不会损害知识产权诉求。表 1 对探索性研究与验证性研究的一些特性作了初步概述。

#tableblock("5.1", [探索性与验证性临床前研究设计的建议差异], table(columns: (0.5600fr, 0.2200fr, 0.2200fr), stroke: none, align: (left + top,),
  table.hline(stroke: 0.9pt),
      table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[探索性]], table.cell(fill: c-soft, inset: (x: 4pt, y: 3.4pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[验证性]],
table.hline(stroke: 0.5pt),
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[阐明病理生理学、发现药物等]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[+++]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[(+)]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[假设]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[(+)]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[+++]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[盲法]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[+++]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[+++]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[随机化]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[+++]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[+++]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[外部效度（衰老、合并症等）]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[–]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[++]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[研究开始前确立实验与分析计划]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[+]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[+++]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[主要终点]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[–]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[++]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[纳入/排除标准（预先设定）]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[++]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[+++]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[预注册]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[( )]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[+++]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[样本量计算]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[(+)]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[+++]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[检验统计量]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[+]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[+++]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[灵敏度（II 类错误）：发现可能有效的作用]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[++]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[+]],
      table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[特异度（I 类错误）：剔除假阳性]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[+]], table.cell(inset: (x: 4pt, y: 3.2pt))[#set par(first-line-indent: 0pt, justify: false, leading: 0.66em, spacing: 0.25em); #text(size: 8.4pt)[+++]],
  table.hline(stroke: 0.9pt),
), note: [+++ 强烈推荐；++ 推荐；+ 可选；(+) 可能有用；– 不适用。])

#sec("8", [未经确认不得发表？])

鉴于当前将探索性临床前研究伪装为对新疾病机制或潜在治疗突破的确认，Mogil 和 Macleod 甚至提议为疾病疗法或预防措施的动物研究设立一种新的发表形式，即“临床前试验”（preclinical trial）。在此类发表中，研究者除介绍新的疾病机制或治疗途径外，还需纳入一项独立的、统计学上严格的中心假设确认（Mogil and Macleod 2017）。

目前尚不确定科学家或期刊是否会在不久的将来采纳这一合理提议。与此同时，另一种新型发表形式（至少在临床前领域）正日益受到关注：预注册。进行预注册时，研究者事先确定将要检验的假设、研究设计以及分析计划。这提供了充分的透明度，并防止 HARKING、p-hacking 以及许多其他可能妨碍研究结果可解释性和可信度的障碍。预注册不限于高质量的验证性研究，但尤其适合此类研究。事实上，有人可能主张，期刊在处理和发表验证性研究时应强制要求预注册。

#sec("9", [团队科学与临床前多中心试验])

确认缺乏发现所具有的吸引力，且通常需要更多资源。它需要更大的样本量，并受益于多实验室方法，而这会带来相当大的组织管理开销。监管机构的批准可能

可能难以获得，因为重复动物实验加上扩大样本量，可能与减少动物实验的目标相抵触。验证性结果的发表比新结果的发表面临更大的障碍。未能确认某项结果可能导致最初发表该发现的研究者与未能成功重复该结果的研究者之间产生紧张关系。潜在的隐藏调节因素以及该发现的背景敏感性主导着随之而来的讨论，同样主导讨论的还有将验证失败者归咎为能力不足。简而言之，目前的验证性研究不太有吸引力。只有设立专门的资助渠道支持团队科学和验证性研究，并且研究者因这一具有根本重要性的科学活动而获得奖励（而非蒙受污名），才能克服这一严峻局面。同样重要的是，要让科学界认识到，即使是最高质量的探索性研究，其结果本质上也是初步的、暂定的，对此类结果的胜任重复失败并不会使他们的工作失去资格，而只是科学正常进展的一个要素。

令人鼓舞的是，若干国际联盟已携手合作，致力于制定临床前生物医学国际协作研究的指南（MULTIPART 2016），或证明验证性临床前试验可以在合理的预算下开展并发表（Llovera et al. 2015）。

#sec("10", [化解探索与验证之间的张力])

科学通过探索与验证（或反驳）而进步。目前探索的作用被过度强调，这可能是当前“重复危机”和转化瓶颈的原因之一。此外，事后推测的生成常被误认为是预测的检验（Nosek et al. 2018）；换言之，探索与探索发生了混淆。我们需要利用两种研究模式各自的互补优势。这将有助于改进病理生理学理论的完善，以及为治疗在人体中的疗效在疾病模型中产生可靠证据。采用探索—验证双管齐下的方法，要求我们将目前偏向探索的平衡重新转向验证。研究者需要接受培训，学习如何胜任地开展高质量的探索和验证。资助方和机构需要建立资助和奖励验证性研究的机制。

#sec-plain([参考文献])

#refs-list(([Al-Shahi Salman R et al (2014) Increasing value and reducing waste in biomedical research regulation and management. Lancet 383:176–185], [Baker M (2016) 1,500 scientists lift the lid on reproducibility. Nature 533:452–454], [Begley CG, Ellis LM (2012) Drug development: raise standards for preclinical cancer research. Nature 483:531–533], [Button KS et al (2013) Power failure: why small sample size undermines the reliability of neuroscience. Nat Rev Neurosci 14:365–376], [Colquhoun D (2014) An investigation of the false discovery rate and the misinterpretation of P values. R Soc Open Sci 1:1–15. https://doi.org/10.1098/rsos.140216], [Dirnagl U (2006) Bench to bedside: the quest for quality in experimental stroke research. J Cereb Blood Flow Metab 26:1465–1478], [Dirnagl U (2016) Thomas Willis lecture: is translational stroke research broken, and if so, how can we fix it? Stroke 47:2148–2153], [Gelman A, Loken E (2013) The garden of forking paths: why multiple comparisons can be a problem, even when there is no “fishing expedition” or “p-hacking” and the research hypothesis was posited ahead of time. http://www.stat.columbia.edu/\~gelman/research/unpublished/p\_ hacking.pdf. Accessed 23 Aug 2018], [Goodman SN (1992) A comment on replication, p-values and evidence. Stat Med 11:875–879], [Ioannidis JPA (2005) Why most published research findings are false. PLoS Med 2:e124], [Kimmelman J, Mogil JS, Dirnagl U (2014) Distinguishing between exploratory and confirmatory preclinical research will improve translation. PLoS Biol 12:e1001863], [Kuhn TS (1962) The structure of scientific revolutions. The University of Chicago Press, Chicago], [Llovera G et al (2015) Results of a preclinical randomized controlled multicenter trial (pRCT): anti-CD49d treatment for acute brain ischemia. Sci Transl Med 7:299ra121], [Mogil JS, Macleod MR (2017) No publication without confirmation. Nature 542:409–411], [MULTIPART. Multicentre preclinical animal research team. http://www.dcn.ed.ac.uk/multipart/. Accessed 23 May 2016], [Nosek BA, Ebersole CR, DeHaven AC, Mellor DT (2018) The preregistration revolution. Proc Natl Acad Sci U S A 115:2600–2606], [Nuzzo R (2014) Statistical errors: P values, the ‘gold standard’ of statistical validity, are not as reliable as many scientists assume. Nature 506:150–152], [Popper K (1935) Logik der Forschung. Springer, Berlin], [Prinz F, Schlange T, Asadullah K (2011) Believe it or not: how much can we rely on published data on potential drug targets? Nat Rev Drug Discov 10:712], [Simonsohn U (2015) Small telescopes. Psychol Sci 26:559–569], [The OPERA Collaboration et al (2011) Measurement of the neutrino velocity with the OPERA detector in the CNGS beam. https://doi.org/10.1007/JHEP10(2012)093], [Yarborough M et al (2018) The bench is closer to the bedside than we think: uncovering the ethical ties between preclinical researchers in translational neuroscience and patients in clinical trials. PLoS Biol 16:e2006343],))

#oa-note()
