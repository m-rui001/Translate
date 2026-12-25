#import "../template.typ": *

#h1([第 11 章　智能传感器阵列])

#align(center)[#text(size: 9.7pt, fill: luma(68))[Maik-Ivo Terasa、Leonard Siebert、Pia Holtz、Sören Kaps、Oleg Lupan、Jürgen Carstensen、Franz Faupel、Alexander Vahl、Rainer Adelung]]

#block(width: 100%, above: 0.55em, below: 1.05em)[
  #set par(first-line-indent: (amount: 2em, all: true), leading: 0.76em, spacing: 0.65em)
  #set text(size: 9.55pt, fill: luma(42))
  #text(weight: "bold", fill: accent)[摘要]　传感器在我们的日常生活中发挥着至关重要的作用，随着向智慧城市和“物联网”的过渡以及能源需求的不断增加，传感器的需求将变得越来越大。因此，提高传感器系统能效的研究已开始转向边缘计算和神经形态工程，同时增材制造作为快速、可扩展制造功能设备的一种手段而受到越来越多的关注，但在开发阶段具有巨大的设计自由度和快速的迭代周期。在本章中，演示了预先设计的组件与自组织材料系统的结合，以便通过直接墨水写入轻松制造传感器设备。作为示例，展示了 3D 打印的 CuO/Cu_2O/Cu- 和 CuO/Fe_2O_3 丙酮气体传感器，以及如何用贵金属纳米粒子装饰金属氧化物半导体传感器材料可以增强传感器在灵敏度、选择性和稳定性方面的性能。最后，引入了由电压脉冲刺激的电极之间的导电桥的组装，作为促进神经形态电路自组织的方法。
  #v(0.18em)
  #set text(size: 9.1pt, fill: luma(58))
  #text(weight: "bold", fill: accent)[关键词]　MEMS 传感器 · 金属氧化物半导体传感器 · 3D 打印 · 直写墨水 · 触发组装
]

#blist(([传感器和生物传感器],
  [纳米传感器],
  [传感器],
  [生物传感器],
  [自组装],
  [设备材料],
  [用于健康监测的可穿戴传感器技术],))

#h2([1　简介])

传感器是我们日常生活的关键组成部分。它们用于检测环境中危险或感兴趣的变化。生物体利用环境刺激触发其感觉系统作为输入，以使其行为适应周围环境，例如寻找食物或评估危险。在这方面，生物系统已经进行了进化优化，以实现最高的能源效率，因为这是生存的关键优势。一个例子是对永久背景刺激的适应\[1\]。如果刺激在很长一段时间内没有改变，感觉系统就会发生变化，对刺激的反应就会减弱。例如，人眼在暗室中，突然开灯时，瞳孔会收缩，以适应新的照明情况，从而使眼睛在适应后能够正常观看。然而，技术进步给人类带来了超出人类自然传感器能力的新挑战。技术传感器的开发是为了补偿或扩展人体的能力，特别是对于安全和健康应用，例如医疗保健。监测有害辐射或有毒气体的浓度，还用于多种用途，如磁场传感器、CCD 传感器或机械传感器。随着电子设备数量的不断增加以及“物联网”和“智慧城市”的发展，未来部署的传感器数量将显着增加，其中一个关键方面是伴随这种发展而来的不断增长的能源需求\[2, 3, 4\]。然而，在数据采集和处理方面，生物系统非常高效。这激发了研究人员模仿它们实现高能源效率的方式。提高能源效率以应对不断增长的能源需求的一个重要方法是利用边缘计算和神经形态工程的特性来克服冯·诺依曼瓶颈，即分散计算逻辑和内存以降低它们之间通信的功耗并减少向中央服务器传输数据的需求\[5, 6, 7, 8\]。在以下各节中，将讨论各种概念，这些概念推动传感器技术的研究，以满足高效、可扩展、专业和智能传感器设备的需求。首先将介绍忆阻器的概念，这是一种传感器与忆阻组件的新型连接，可产生额外的独特功能，例如适应永久背景刺激。将针对等效电路模型和 ZnO 针作为示例系统进行讨论。在传感器设备的制造方面，大多数工艺依赖于光刻和物理或化学气相沉积技术的微图案化，这对工作场所和材料质量有着固有的要求\[9, 10\]。在此，讨论基于廉价且高度可用的设备的增材制造（AM）作为传感器设备的制造方法。 AM 方法在传感器材料和形状方面提供了巨大的设计自由度以及快速的迭代周期，使其成为传感器设备研究和开发的宝贵工具。金属氧化物半导体（MOS）微粒被展示为可通过直接墨水写入（DIW）打印的传感器材料，并讨论了通过金属纳米颗粒装饰来增强其传感器性能。在最后一节中，以二甲亚砜（DMSO）和亚甲蓝（MB）电解质中的铜电极为例，介绍了液体基质中微尺度电极之间导电互连的动态建立，这是将大脑启发的可塑性机制扩展到更大范围的第一步。

#h2([2　智能传感器])

本章围绕属于半导体金属氧化物微纳米结构类别的传感器器件展开，例如 CuO、TiO$""_2$、ZnO。此类材料通常用于传感应用，例如光子传感器或气体传感器。虽然光子传感涉及相当大一部分的材料，具体取决于材料中的光子穿透深度，但气体传感与分子物质在传感器表面的吸附和解吸密切相关，因此可以被视为一种表面现象。有趣的是，用于 MOS 传感器和忆阻器件的材料之间存在相当大的重叠，它们依赖于氧空位迁移时的价态变化机制。这意味着，如果以正确的方式制造，单个设备可以本质上统一传感器和忆阻器件的固有功能，即刺激相关的电阻和电阻状态之间的可控切换。本节将阐明忆阻开关和刺激传感之间的结合处出现的记忆传感器的特性。为了获得记忆敏感特性，一个重要的要求是活性材料必须能够接触到所选的外部刺激。这一要求在很大程度上取决于刺激的类型——虽然气体传感器需要气体种类与传感器表面直接接触，但光子或磁场等其他刺激也可能穿透物质。这需要仔细选择垂直夹层器件的顶部电极或进行额外的结构化。另一种选择是使用横向结构，例如与周围介质直接接触的微米线或纳米线。这种水平结构的一个例子是氧化锌微针。直径在 $mu$m 范围内、长度在 cm 范围内的 ZnO 针如图 1a 所示。有关制造的详细信息在其他地方报道\[11\]。

#figimg("1", [ZnO 微棒器件作为 memsensor 器件原型能够表现出刺激依赖性磁滞。 b 使用具有三个组件的等效电路 c 来模拟刺激相关的磁滞 d 以及记忆传感器器件的电阻对外部刺激 e 的适应。在幅度自适应 e 的情况下，建模的记忆传感器的电阻响应（黑色）随着每个连续刺激脉冲的减小而减小，这是基于并联电阻器（红色）的内部状态变化比串联电阻器（绿色）更慢\[11\]。], "/figures/ch11_fig01.png", width: 95.3%)

ZnO 微针的电阻对紫外光子的照射表现出强烈的依赖性。有趣的是，ZnO 针装置的 IV 磁滞测量显示出 UV 依赖性磁滞，如图 1b 所示。虽然暗状态下的 IV 特性没有表现出收缩磁滞，并且通常表现出非常高的整体电阻，但在紫外线照射下，存在明显的收缩磁滞。因此，该设备需要紫外线刺激来显示忆阻切换。忆阻开关和传感之间的连接已被报道用于多种设备\[12, 13, 14\]。为了理解刺激依赖性磁滞现象并研究忆阻器的潜在特性，提出了一个简单的三分量模型（图1c），该模型可以研究忆阻开关和传感之间的相互作用\[11\]。在该模型中，在第一近似中，假设传感器响应是立即的，而忆阻器件可以在固定的 LRS 和 HRS 之间实现电阻状态的平滑过渡。因此，在给定电压窗口处再现了刺激相关的磁滞，如图 1d 所示。在该模型的背景下，刺激敏感磁滞的发生源于串行忆阻元件上电位降的差异，这导致在照明状态下磁滞明显更加明显。作为超出传感器和忆阻器件固有特征的附加记忆传感器功能，对恒定刺激的幅度适应进行了建模（图1e），主要由两种忆阻器件内部状态的不同变化率控制。这预示着传感和忆阻开关的结合有可能创造出智能传感器设备，这些设备显示出适应等生物启发的功能。

#h2([3　传感器的增材制造])

自组织系统是由正反馈和负反馈机制形成的，这意味着发生“正”事件使它们更有可能再次发生，而“负”事件则变得不太可能发生。这种反馈驱动的动态使得系统通常能够抵抗波动，并将引导其达到由反馈机制定义的最理想的状态。虽然自组织是高效仿生系统的一个重要特征，但有许多生物系统部分由固定模式形成的例子，因为它们通常服务于特定目的，例如眼睛作为感知视觉信息的手段。这种预先设计的模式通常构成每个技术设备，但当在神经形态计算等新兴概念中用于动态自组织系统时，建议在开发阶段具有快速迭代速度，以便能够快速适应和优化设计。同时，在零件的几何形状、材料或组成方面应保持尽可能多的设计自由度。在此背景下，增材制造 (AM) 领域已证明可以为结构和功能部件原型的快速设计和生产提供有益的功能。传统的零件制造大多是减材制造，例如铣削、钻孔等，从零件上去除材料，直到其形状符合预期。这会造成大量浪费，而且零件形状越复杂，制造就越困难，成本也越高。与这种自上而下的方法相反，增材制造 (AM) 通过用小部件组装最终零件来“自下而上”地工作。最常见的方法是通过将薄层材料堆叠在一起来创建 3D 对象（见图 2a）。对于每层材料的沉积，有几种不同的方法可用，具体取决于基体材料和零件的规格（例如最小特征尺寸）。熔融沉积成型 (FDM) 等工艺会熔化热塑性长丝，并通过喷嘴将其挤出以沉积材料，而立体光刻 (SLA) 则基于液态树脂薄层的光聚合。金属零件可以通过选择性激光烧结（SLS）或概念上类似的选择性激光熔化（SLM）来生产，加热金属粉末以将颗粒烧结或熔化在一起\[15, 16\]。最常见的对象数据由数字 3D 对象文件提供，例如STL 格式，由计算机辅助设计 (CAD) 程序创建。对象设计和制造是直接的后续步骤，如图 2b 所示。设计师在几何形状和材料方面拥有很大的自由度，同时也能够快速完成零件的迭代周期。这导致增材制造也被认为是“快速原型制作”，使其成为研发中使用的完美工具。

#figimg("2", [增材制造的优点： a 自下而上的方法（即堆叠材料层）有利于更复杂的几何形状，例如工件中心的底切，这很难通过传统机械加工制造。 b 通过直接链接设计和制造步骤，可以实现快速迭代周期], "/figures/ch11_fig02.svg", width: 95.3%)

直接墨水书写 (DIW) 是 AM 的一个子类型，其中由载体流体和高填料含量的胶体颗粒组成的墨水通过可移动喷嘴挤出到基材上。载液由挥发性溶剂和可能的聚合物粘合剂组成。挤出后溶剂蒸发并且墨水固化。虽然这项技术已经以数字图像喷墨打印机的形式存在多年，但最近它也作为通过墨水沉积陶瓷颗粒的增材制造手段而受到关注\[17, 18, 19\]。 DIW 允许打印任何粉末形式的材料，特别是不适合其他增材制造方法或具有复杂颗粒形态的材料。其中还包括四足 ZnO (t-ZnO，\[20\]) 等功能颗粒，它将增材制造的功能从纯结构部件扩展到功能或复合部件。然而，墨水的流变特性对于 DIW 的可靠制造至关重要。墨水必须保持均匀且流动均匀，以避免打印中出现缺陷或畸变。胶体悬浮油墨基于载体流体和一种或多种悬浮的微米颗粒和/或纳米颗粒。在某些情况下，必须将聚合物粘合剂添加到溶剂中以增加油墨粘度。例如。如果颗粒太大而无法悬浮在纯溶剂中，则添加聚合物粘合剂以增加粘度，防止颗粒沉淀。此外，形状复杂的颗粒（例如 t-ZnO）会形成高度多孔、缠结的团聚物。需要高粘度墨水来施加移动颗粒所需的剪切力，否则溶剂将流过与颗粒分离的孔。载液通常通过溶剂蒸发（例如 H_2O/PEG 或 EtOH/PVB 系统）或化学反应（例如有机硅）来固化。一旦凝固，它可以作为颗粒的结构基质持续存在，也可以通过热分解或化学分解去除。特别是对于功能性微粒，通常需要去除粘合剂以形成与其他外部物质（如气体或光）的界面，或形成接近块状材料性质的渗透或致密结构，例如，电导率。

#figimg("3", [a 以 t-ZnO 作为功能颗粒的 EtOH/PVB 油墨的印刷层。 b 将玻璃基板浸入水中会使印刷层分层。 c 分层的印刷品可以重新贴合到圆形或复杂的表面。 d 温和激光铣削工艺示意图。它可以精确剥离聚合物薄层以暴露功能颗粒，同时保持聚合物基础以保持结构稳定性。 e 一种独立式全印刷紫外线传感器，由 CNT-ink 作为布线和 t-ZnO 作为传感器组件组成。该印刷品经过激光铣削以暴露 ZnO，从而实现其传感器功能。 f 单独印刷和分层的 CNT 和 ZnO 印刷品可通过用乙醇稍微润湿接合处来自由组装], "/figures/ch11_fig03.svg", width: 95.3%)

使用乙醇 (EtOH) 作为溶剂和聚乙烯醇缩丁醛 (PVB) 作为聚合物粘合剂已证明可以产生有趣的可能性，这进一步增强了 DIW 对于基于微米或纳米颗粒的组件的灵活性，并且也可以转移到其他类似的系统。基于 EtOH/PVB 的墨水可以印刷在玻璃基板上（见图 3a）。由于PVB是疏水性聚合物，将玻璃基板浸入H_2O中会使印刷材料与玻璃分离（见图3b）。其结果是一种灵活的独立结构，其本身已经为可以折叠以创建 2.5 维设计的印刷品开辟了新的可能性。此外，如果再次用EtOH稍微润湿，打印件可以重新附着到任何合适的表面，包括圆形或复杂的表面，在这些表面上打印和大多数其他沉积技术（例如溅射沉积）是不可行的，甚至是不可能的，从而极大地提高了打印组件的适用性（见图3c）。此外，用高功率激光代替传统的非局部加热，可以在局部和功率传输方面精确控制热处理过程。使用 100 W CO$""_2$ 激光器实现了两个主要目标：(1) 在低功率输出的情况下，在单层印刷品上对薄部分聚合物粘合剂进行温和研磨。在不损坏嵌入的微粒的情况下，该层的顶部部分已被剥离其聚合物粘合剂，暴露出功能颗粒，同时保持粘合剂的底部部分作为机械支撑（图3d）。即使在激光铣削过程之后，印刷品仍然可能从基材上分离。通过结合 t-ZnO 和 CNT 墨水，用这种方法制造了全印刷独立式传感器装置，如图 3e 所示。几何和机械灵活性使此类传感器设备成为电子皮肤应用中组件的绝佳候选者\[21, 22\]。另外，单独打印的部件可以通过用乙醇润湿各自的连接处来自由组装（见图3f），或者储存以及机械加工，例如通过切割，允许生产库存或模块化设计。 (2) 随着更高的功率输出，金属颗粒的局部氧化已经完成，从而形成精确定位的金属/金属氧化物/金属界面，这是简单易行、精确且可扩展的 MOS 传感器器件制造工艺的一个有前途的起点。

基尔大学功能纳米材料主席建立了一个定制的 DIW 设置，用于使用高粘度油墨进行打印，如图 4a 所示。它的挤出装置能够通过齿轮步进电机驱动的钢活塞对墨水施加高达 40 巴的高压。墨水储存器是市售的聚丙烯 (PP) 注射器，封装在铝壳中，以防止 PP 在挤出过程中膨胀。挤出喷嘴是锥形注射器尖端，孔口直径为100 $mu$m至840 $mu$m。喷嘴尺寸决定了打印的空间分辨率，因为较小的直径会产生更细的线条，从而产生更精细的特征。但同时它限制了可打印微粒的尺寸、形态和填充因子。例如。臂长为 25 $mu$m 或更长的四足 ZnO 颗粒 (t-ZnO) 在超过 10 wt% 的较高填充系数下会堵塞直径为 100 $mu$} 的喷嘴，因为四足有缠结的倾向。此外，打印床可加热，3 W 计算机控制的蓝色激光指向打印点以进行精确的局部加热。图 4b 显示了使用此设置打印的精选微粒。该设置已用于打印此处和第 4 节中介绍的所有设备。 3.4.

#figimg("4", [定制的高粘度墨水打印设置的照片。 b 使用该设置打印的精选微粒种类，以及每种微粒的可能应用。], "/figures/ch11_fig04.png", width: 95.3%)

半导体金属氧化物（MOS）已被证明是气体传感应用的优质材料类别，这在工作场所安全、医疗保健或环境监测领域至关重要\[23\]。气体传感的机制通常归因于传感材料固气界面上分子的吸附或解吸改变了其电子景观，其中氧气被认为是最流行的表面吸附剂种类。氧通过结合来自导带的电子而吸附到 MOS 表面：

#eqblock("1", $upright("O")_2 + upright("e")^(-) arrow.r upright("O")_(2 \( upright("ad") \))^(-)$)

在 n 型半导体中，这会产生高电阻电子耗尽区，从而使传导沟道变窄，而在 p 型半导体中，会产生电阻较低的空穴累积层 (HAL)。传感器响应最常在化学反应或表面氧解吸减少电子耗尽层或空穴积累层的背景下讨论。糖尿病酮症酸中毒患者呼吸中的丙酮含量显着增加\[24\]。因此，丙酮呼吸传感是一种有前景的糖尿病患者无创诊断和监测工具，其目标是廉价、便携式和广泛使用的传感器设备，与传统的血液检测相比，为患者提供更便宜、更安全的医疗保健选择\[25\]。基于自组织 MOS 纳米结构（即 CuO/Cu_2O/Cu- 和 Fe_2O_3/Fe-nanospikes）的丙酮气体传感器已通过 DIW 和随后的热退火制造\[26, 27\]。各油墨的组成见表1。

#tab("1", [MOS传感器器件功能性油墨的成分], table(
  columns: 3,
  stroke: 0.45pt + luma(165),
  inset: (x: 5pt, y: 4pt),
  align: (col, row) => if col == 0 { left + top } else { center + top },
  table.hline(stroke: 0.85pt + accent),
  table.header([#strong[传感器]], [#strong[CuO/Cu_2O/Cu]], [#strong[氧化铜:Fe_2O_3]]),
  table.hline(stroke: 0.55pt + accent),
  [载液], [去离子H_2O], [乙醇],
  [高分子粘合剂], [聚乙二醇], [聚乙烯醇缩丁醛],
  [微粒子], [铜 (15–25 $mu$m)], [铜 (15–25 $mu$m) + 铁 (40–60 $mu$m)],
  table.hline(stroke: 0.85pt + accent),
))

墨线已印刷在带有沉积金触点的玻璃基板上（见图 5a-d）。打印件已在 425 $""^compose$C 下分别退火 2 小时 (CuO/Cu_2O/Cu) 和 4 小时 (CuO:Fe_2O_3)，作为去除粘合剂和氧化微粒的手段。

#figimg("5", [蜿蜒的印刷墨线图像：a 直接印刷后。 b 沉积金触点后。 c 单个传感器元件的特写。 d 传感器元件的 SEM 显微照片。], "/figures/ch11_fig05.png", width: 95.3%)

在氧化过程中，金属氧化物的自组织尖峰从颗粒向外生长，显着增加了颗粒的表面积并在颗粒之间产生了新的异质结，如图 6a-d 中的显微照片所示。 CuO和CuO:Fe_2O_3传感器在300 $""^compose$C或更高的工作温度下对丙酮蒸气表现出良好的选择性和灵敏度（见图6e+f）。

所提出的传感机制是丙酮与吸附的表面氧的反应：

#eqblock("2", $upright("CH")_3 upright("COCH")_3 \( upright("ads") \) + 8 upright("O")^(-) \( upright("ads") \) + 8 upright("h")^(+) arrow.r 3 upright("CO")_2 + 3 upright("H")_2 upright("O")$)

由于 CuO 是 p 型半导体，因此传感器响应基于 HAL 的还原。对于 CuO:Fe_2O_3 传感器，除了电荷积累/耗尽效应外，CuO 和 Fe_2O_3 纳米尖峰之间的界面形成 p-n 结，建议通过吸附丙酮提供额外的势垒来增加电阻。这些例子表明DIW技术非常适合传感器件的设计和生产。具有传感特性的任何种类甚至微粒组合都可以以极大的几何自由度进行部署，同时允许在预先设计的电路板或基板上进行打印以立即集成。

#figimg("6", [热处理后 Cu 和 Fe 微粒的 SEM 显微照片。 a-d 不同放大倍数下 CuO/Cu_2O/Cu- 和 Fe_2O_3/FeO/Fe- 纳米尖峰之间的界面。 e 3D 打印 CuO 传感器对 100 ppm 丙酮蒸气的气体响应。 f CuO:Fe_2O_3 传感器对 100 ppm 丙酮蒸气的气体响应。], "/figures/ch11_fig06.png", width: 95.3%)

MOS 传感器的气体传感性能，包括灵敏度、稳定性或选择性，可以通过金属纳米颗粒的掺杂和修饰来增强。举个例子，考虑ZnO作为H_2传感器。 ZnO纳米线（一种n型半导体）显示出H_2检测能力。为暴露于环境空气时的 H_2 传感机制提出的模型是基于进入的 H_2 分子与吸附的氧到 H_2O 的反应，在此过程中将电子释放到本体中，从而减少电子耗尽区：\[28\]

#eqblock("3", $upright("H")_2 + 1 / 2 upright("O")_(2 \( upright("ad") \))^(-) arrow.r upright("H")_2 upright("O") + 1 / 2 upright("e")^(-)$)

不过，此类传感器也会受到相对湿度 (RH) 等环境参数的影响，因此减轻对变化条件的响应有利于传感器性能 \[29\]。用金纳米颗粒 (AuNP) 装饰的 ZnO 纳米线对 30% 至 85% 之间的 RH 变化的敏感性显着降低 \[30\]。通过考虑 AuNP/ZnO 界面，初步提出的 AuNP 装饰 ZnO 纳米线的传感机制扩展了纯 ZnO 线的传感机制（见图 7）。由于 AuNP 具有较高的功函数 ($Phi_(upright("Au"))$ = 5.1 eV，$Phi_(upright("ZnO")) = 4.5$ eV)，电子从体流向界面，导致 Au/ZnO 界面处形成肖特基势垒，从而进一步扩大了电子耗尽区。

#figimg("7", [提出了贵金属纳米颗粒修饰的 ZnO 纳米线的气敏机制。 a 在环境空气下。 b 暴露于H_2 气体中。], "/figures/ch11_fig07.svg", width: 95.3%)

水通过放热反应的热量而解吸，并通过电子的释放减少电子耗尽层。 Au NP 装饰的 ZnO 的较高传感器响应归因于 Au NP 周围较大的耗尽层和感应肖特基势垒，这导致传导通道的调制更强 \[31\]。 MOS 传感器的掺杂和纳米颗粒装饰的影响已针对多种材料系统进行了研究。表 2 给出了示例概述。

#tab("2", [掺杂和纳米颗粒装饰对各种材料系统气体传感器性能的影响概述], table(
  columns: 4,
  stroke: 0.45pt + luma(165),
  inset: (x: 5pt, y: 4pt),
  align: (col, row) => if col == 0 { left + top } else { center + top },
  table.hline(stroke: 0.85pt + accent),
  table.header([#strong[基础系统]], [#strong[纳米粒子]], [#strong[效果]], [#strong[参考文献]]),
  table.hline(stroke: 0.55pt + accent),
  [氧化锌:铁], [氧化银/银], [对乙醇蒸气的敏感性增强], [\[32\]],
  [氧化锌:银], [银], [增强湿度稳定性], [\[33\]],
  [氧化锌:银], [银金], [增强对 VOC 的敏感性], [\[34\]],
  [氧化锌:银], [银铂], [增强氢气的选择性], [\[34\]],
  [TiO_2], [银、金、银金、银铂], [增强对各种气体的选择性], [\[35, 36\]],
  [氧化锌:铕], [钯], [将氢传感工作温度降低至 RT], [\[37\]],
  [氧化锌:钯], [氧化钯], [增强对氢气的选择性和灵敏度], [\[38, 39\]],
  [二氧化锡], [Zn_2SnO_4], [室温下对乙醇的敏感性增强], [\[40\]],
  table.hline(stroke: 0.85pt + accent),
))

除SnO_2/Zn_2SnO_4系统外，所有纳米颗粒均采用哈伯兰型气体聚集团簇源沉积，这在“忆阻切换：从单个纳米颗粒到复杂纳米颗粒网络”一章中有更详细的描述，并允许在沉积过程中精确调整合金成分。图 8 描绘了一系列气体传感器，其中 SEM 显微照片显示了形态和纳米粒子装饰，以及特征气体传感器测量结果。

#figimg("8", [基于掺杂和/或表面功能化 MOS 的气体传感器的集合。对于每个系统，都会显示 SEM 显微照片以及特征气体传感器测量结果：a+b Fe 掺杂 ZnO，装饰有 Ag NP \[32\]。 c+d Ag 掺杂 ZnO 装饰有 Ag NP \[33\]。 e+f SnO_2 用 Zn_2SnO_4 NP 修饰\[40\]。 AgAu NP 修饰的 g+h TiO_2 薄膜\[36\]。 i+j 铕掺杂 ZnO 装饰有 Pd NP \[37\]。用 PdO NP 修饰的 k+l Pd 掺杂 ZnO \[38\]。], "/figures/ch11_fig08.png", width: 95.3%)

纳米粒子的装饰已被证明可以增强基于 MOS 的传感器设备的性能。最近作品的彻底比较可以在\[34\]中找到。对参与的相互作用和机制的更深入了解将有助于为传感器应用定制专门或优化的材料系统。例如，“电子鼻”的概念可以通过一系列高选择性和稳定的气体传感器来实现，这被认为是食品工业或环境应用的有价值的工具\[41, 42\]。

#h2([4　触发组装])

人工智能和“物联网”\[2, 3, 4\]的发展对计算能力的需求不断增长，以及由此产生的能源消耗，将需要高效的计算机系统，而当今传统计算机的主要缺点之一是冯·诺依曼架构的损失。基于哺乳动物大脑的计算系统的仿生方法使用低频但高度并行的架构，其中内存、计算逻辑、能源和冷却是分散的。这种复杂系统的一个挑战是通信，以及并行组件之间的互连，类似于大脑皮质区域之间的连接\[5\]。在大脑中，互连是由神经元的时间紧密的尖峰形成的，称为尖峰时间依赖性可塑性（STDP），作为赫布学习规则，通常总结为“将电线一起激发的东西”。在附近另一个神经元之前几毫秒的窗口中出现峰值的神经元，增强了这些神经元之间的连接，从而提高了信号传输的效率\[43\]。在技术层面上，这个概念可以转移到最初未连接的电子元件的电路。如果两个附近的端子在很短的时间内（但不是同时）处于“活动”状态，则在两个附近的端子之间形成导电互连。这种活动驱动的导电互连的形成可以通过利用电化学金属化（ECM）来建立，其中本文中的“活动”用于描述端子相对于参考的电势。 ECM 电池的工作原理是向电极施加电压，其中至少一个电极由电化学活性材料（例如铜或银）组成，这导致金属离子溶解到电极之间的电解质中。离子在电场中向阴极漂移，在阴极被还原并在表面结晶：

#figimg("A", [原文中的无编号示意图], "/figures/ch11_figa.svg", width: 95.3%)

结晶金属形成桥接电解质的细丝，因此只要细丝固定，就可以降低电极之间的电阻。 ECM 通常在纳米尺度上用作忆阻开关机制，具有惰性对电极和固体电解质（例如 SiO$""_2$）\[44, 45\]。然而，也可以将该过程转移到更大的长度尺度，高达数百微米的范围。因此，当间距为 300 $mu$m 的铜电极浸入二甲亚砜 (DMSO) 和亚甲基蓝 (MB) 的液体电解质中时，也会发生电化学金属化的细丝生长，如图 9 所示。

#figimg("9", [在 DMSO 和 MB 电解液中，铜电极在 15 V 外加电压下，在 300 $mu$m 距离内进行电化学金属化过程的照片和电流测量。电压已施加到中心电极。垂直相邻的电极已接地。所有剩下的都漂浮着。 a 一开始，电流由电解质的电导率决定。 b 细丝通过金属化从阴极向阳极生长。建立接触的第一根细丝显着增加了电导。 c 进一步生长导致细丝变粗，电流逐渐增加], "/figures/ch11_fig09.svg", width: 95.3%)

通过向中心电极施加 15 V 电压并将相邻电极接地，就会在电场的引导下从阴极到阳极形成金属丝，从而显着增加它们之间的电导。 EDX 测量表明，形成的灯丝由电极材料组成，如图 10a+b 所示。液态有利于离子迁移并允许调节电解质浓度，电解质浓度可用作细丝生长时间常数的参数（见图10c）。

#figimg("10", [a+b 两个长有细丝的铜电极的 SEM 显微照片和各自的 EDX 图（Cu L$alpha$1 信号）。 c 对于两种电解质浓度，灯丝生长时间随施加电压变化的半对数图。斜率已通过线性回归计算], "/figures/ch11_fig10.svg", width: 95.3%)

如果考虑周期性电压信号用于围绕静止电势振荡的多个端子，则灯丝生长对于紧密但不完全同步的振荡器充当正反馈，因为会发生大的电压降，其中一个端子反复处于最大值，而附近的端子处于最小值。因此，如果正确设置电压幅度，并且两个附近的端子在足够长的时间内以相似（但不相等）的频率出现尖峰，它们将通过金属丝互连，从而大大增加它们之间的电导。秒级到分钟级的增长时间充当低通滤波器，因此只有那些在足够数量的尖峰上始终显示适当的电位下降的端子互连。较大的长度尺度使得这种方法成为集成到小世界设置中的合适基础，此外，与传感器设备的结合允许终端活动由外部刺激驱动。

#h2([5　结论])

随着“智慧城市”和“物联网”范式向数据驱动型社会的发展，对监控和传感设备的需求不断增长，并对性能、能源效率和数据处理以及传感器设备的设计、可扩展性和制造提出了新的挑战。本章讨论了应对这些挑战的各种概念。忆阻器的通用模型，其等效电路模型由刺激相关电阻器（即传感器）和两个忆阻元件组成，已显示出独特的功能，例如适应永久背景刺激。它是解释实验结果和预测忆敏设备行为的基础，促进智能、分散式传感器系统的开发。记忆敏感设备的独特功能可以应用于例如用于监测储存舱内有害气体的浓度。传感器不应对基于机舱内化学品的数量和种类的缓慢变化的永久背景做出反应，而只能对快速变化（例如容器损坏时）做出反应。此外，有人指出，增材制造是廉价、可扩展的传感器设备制造的完美候选者，在几何形状和材料空间以及快速迭代周期方面具有很大的设计自由度。基于微粒的 MOS 传感器已被作为 DIW 制造的传感器器件的示例。概述了各种材料系统，展示了通过纳米颗粒掺杂和修饰来增强 MOS 传感器的性能、选择性或稳定性，从而可以针对特定应用定制或设计传感器材料。最后，介绍了一种在液体基质中动态建立金属电极之间导电互连的方法。该概念基于电压脉冲刺激的电化学金属化。它作为一种自组织机制来增加类似于 STDP 的电路有源部分之间的电导。使用传感器设备，“活动”可以由外部刺激驱动，这提供了一种将神经形态可塑性引入传感器电路的新方法。

#h2([参考文献])

#reflist(([Webster, M.A.: Evolving concepts of sensory adaptation. F1000 Biol. Rep. 4, 21 (2012). https:\/\/doi.org/10.3410/B4-21],
  [Zanella, A., et al.: Internet of things for smart cities. IEEE Internet Things J. 1(1), 22–32 (2014). ISSN: 2327-4662. https:\/\/doi.org/10.1109/JIOT.2014.2306328],
  [Bellavista, P., et al.: Convergence of MANET and WSN in IoT urban scenarios. IEEE Sens. J. 13(10), 3558–3567 (2013). https:\/\/doi.org/10.1109/JSEN.2013.2272099],
  [Atzori, L., Iera, A., Morabito, G.: The internet of things: a survey. Comput. Netw. 54(15), 2787–2805 (2010). ISSN: 13891286. https:\/\/doi.org/10.1016/j.comnet.2010.05.010],
  [Merolla, P.A., et al.: Artificial brains. A million spiking-neuron integrated circuit with a scalable communication network and interface. Science (New York, N.Y.) 345(6197), 668–673 (2014). https:\/\/doi.org/10.1126/science.1254642],
  [Khan, W.Z., et al.: Edge computing: a survey. Future Gener. Comput. Syst. 97(99), 219–235 (2019). https:\/\/doi.org/10.1016/j.future.2019.02.050],
  [Shaafiee, M., Logeswaran, R., Seddon, A.: Over-coming the limitations of von Neumann architecture in big data systems. In: Bansal, A., Singhal, A., (eds.), Proceedings of the 7th International Conference Confluence 2017 on Cloud Computing, Data Science and Engineering, pp. 199–203. IEEE, Piscataway (2017). isbn: 978-1-5090-3519-9. https:\/\/doi.org/10.1109/CONFLUENCE.2017.7943149],
  [Kendall, J.D., Kumar, S.: The building blocks of a brain-inspired computer. Appl. Phys. Rev. 7(1), 011305 (2020). ISSN: 1931–9401. https:\/\/doi.org/10.1063/1.5129306],
  [Zou, L., et al.: Novel tactile sensor technology and smart tactile sensing systems: a review. Sensors (Basel, Switzerland) 17(11) (2017). https:\/\/doi.org/10.3390/s17112653],
  [Nazemi, H., et al.: Advanced micro- and nano-gas sensor technology: a review. Sensors (Basel, Switzerland) 19(6) (2019). https:\/\/doi.org/10.3390/s19061285],
  [Vahl, A., et al.: Concept and modelling of memsensors as two ter-minal devices with enhanced capabilities in neuromorphic engineering. Sci. Rep. 9(1), 4361 (2019). https:\/\/doi.org/10.1038/s41598-019-39008-5],
  [Chiolerio, A., et al.: Ultraviolet mem-sensors: Flexible anisotropic composites featuring giant photocurrent enhancement. In: Nano Res. 8(6), 1956–1963 (2015). ISSN: 1998-0124. https:\/\/doi.org/10.1007/s12274-014-0705-2],
  [Wang, X., et al.: Spintronic memristor temperature sensor. IEEE Electron Device Lett. 31(1), 20–22 (2010). ISSN: 0741-3106. https:\/\/doi.org/10.1109/LED.2009.2035643],
  [Li, H., et al.: Light and magnetic field double modulation on the resistive switching behavior in BaTiO$""_3$ /FeMn/BaTiO$""_3$ trilayer films. Phys. Lett. A 381(25–26), 2127–2130 (2017). ISSN: 03759601. https:\/\/doi.org/10.1016/j.physleta.2017.04.039],
  [Ngo, T.D., et al.: Additive manufacturing (3D printing): a review of ma-terials, methods, applications and challenges. Compos. Part B: Eng. 143(2), 172–196 (2018). ISSN: 13598368. https:\/\/doi.org/10.1016/j.compositesb.2018.02.012],
  [Kaufui V. Wong and Aldo Hernandez. “A Review of Additive Manufacturing. In: ISRN Mechanical Engineering 2012.4 (2012), pp. 1–10. ISSN: 2090-5130. https:\/\/doi.org/10.5402/2012/208760],
  [Lewis, J.A.: Direct ink writing of 3D functional materials. Adv. Funct. Mater. 16(17), 2193–2204 (2006). https:\/\/doi.org/10.1002/adfm.200600434],
  [Lewis, J.A.: Direct-write assembly of ceramics from colloidal inks. Current Opinion Solid State Mater. Sci. 6(3), 245– 250 (2002). ISSN: 13590286. https:\/\/doi.org/10.1016/S1359-0286(02)00031-1],
  [Rueschhoff, L., et al.: Additive manufacturing of dense ceramic parts via direct ink writing of aqueous alumina suspensions. Int. J. Appl. Ceram. Technol. 13(5), 821–830 (2016). https:\/\/doi.org/10.1111/ijac.12557],
  [Paulowicz, I., et al.: Zinc oxide nanotetrapods with four different arm mor-phologies for versatile nanosensors. Sens. Actuat. B: Chem. 262, 425–435 (2018). ISSN: 09254005. https:\/\/doi.org/10.1016/j.snb.2018.01.206],
  [Wagner, S., et al.: Electronic skin: architecture and components. Phys. E: Low-dimensional Syst. Nanostruct. 25(2–3), 326–334 (2004). ISSN: 13869477. https:\/\/doi.org/10.1016/j.physe.2004.06.032],
  [Wang, X., et al.: Recent progress in electronic skin. Adv. Sci. (Weinheim, Baden-Wurttemberg, Germany) 2(10), 1500169 (2015). ISSN: 2198-3844. https:\/\/doi.org/10.1002/advs.201500169],
  [Ji, H., Zeng, W., Li, Y.: Gas sensing mechanisms of metal oxide semiconductors: a focus review. Nanoscale 11(47), 22664–22684 (2019). https:\/\/doi.org/10.1039/c9nr07699a],
  [Anderson, J.C.: Measuring breath acetone for monitoring fat loss: review. Obesity (Silver Spring, Md.) 23(12), 2327–2334 (2015). https:\/\/doi.org/10.1002/oby.21242],
  [Saasa, V., et al.: Sensing technologies for detection of acetone in human breath for diabetes diagnosis and monitoring. Diagnostics (Basel, Switzerland) 8(1) (2018). ISSN: 2075-4418. https:\/\/doi.org/10.3390/diagnostics8010012],
  [Lupan, O., Siebert, L.: 3D-printed chemiresistive sensor array on nanowire CuO/Cu$""_2$O/Cu heterojunction nets. ACS Appl. Mater. Interfaces (2019)],
  [Siebert, L., et al.: Facile fabrication of semiconducting oxide nanostruc-tures by direct ink writing of readily available metal microparticles and their application as low power acetone gas sensors. Nano Energy 70(2), 104420 (2020). ISSN: 22112855. https:\/\/doi.org/10.1016/j.nanoen.2019.104420],
  [Lupan, O., et al.: Selective hydrogen gas nanosensor using individual ZnO nanowire with fast response at room temperature. In: Sens. Actuat. B: Chem. 144(1), 56–66 (2010). ISSN: 09254005. https:\/\/doi.org/10.1016/j.snb.2009.10.038],
  [Lupan, O. et al.: Highly sensitive and selective hydrogen single-nanowire nanosensor. Sens. Actuat. B: Chem. 173(3) 772–780 (2012). ISSN: 09254005. https:\/\/doi.org/10.1016/j.snb.2012.07.111],
  [Lupan, O. et al.: Room temperature gas nanosensors based on individual and multiple networked Au-modified ZnO nanowires. In: Sens. Actuat. B: Chem. 299, 126977 (2019). ISSN: 09254005. https:\/\/doi.org/10.1016/j.snb.2019.126977],
  [Lupan, O. et al.: Low-temperature solution synthesis of Au-modified ZnO nanowires for highly efficient hydrogen nanosensors. In: ACS Applied Materials and Interfaces (2019). https:\/\/doi.org/10.1021/acsami.9b08598],
  [Postica, V., et al.: Tuning doping and surface functionalization of columnar oxide films for volatile organic compound sensing: experiments and theory. J. Mater. Chem. A 6(46) 23669–23682 (2018). ISSN: 2050-7488. https:\/\/doi.org/10.1039/c8ta08985j],
  [Postica, V., et al.: Tuning ZnO sensors reactivity toward volatile organic compounds via Ag doping and nanoparticle functionalization. ACS Appl. Mater. Interfaces 11(34), 31452–31466 (2019)],
  [Vahl, A., et al.: Surface functionalization of ZnO: Ag columnar thin films with AgAu and AgPt bimetallic alloy nanoparticles as an efficient path-way for highly sensitive gas discrimination and early hazard detection in batteries. J. Mater. Chem. A 8(32), 16246– 16264 (2020). ISSN: 2050-7488. https:\/\/doi.org/10.1039/d0ta03224g],
  [Lupan, O., et al.: Ultra-thin TiO 2 films by atomic layer deposition and surface functionalization with Au nanodots for sensing applications. Mater. Sci. Semiconduct. Process. 87, 44–53 (2018). ISSN: 13698001. https:\/\/doi.org/10.1016/j.mssp.2018.06.031],
  [Ababii, N., et al.: Effect of noble metal functionalization and film thickness on sensing properties of sprayed TiO2 ultra-thin films. Sens. Actuat. A: Phys. 293, 242–258 (2019). ISSN: 09244247. https:\/\/doi.org/10.1016/j.sna.2019.04.017],
  [Lupan, C., et al.: Pd-functionalized ZnO: Eu columnar films for room-temperature hydrogen gas sensing: a combined experimental and com-putational approach. ACS Appl. Mater. Interfaces 12(22), 24951–24964 (2020). https:\/\/doi.org/10.1021/acsami.0c02103],
  [Lupan, O., et al.: PdO/PdO2 functionalized ZnO: Pd films for lower operating temperature H2 gas sensing. Nanoscale 10(29), 14107–14127 (2018). https:\/\/doi.org/10.1039/c8nr03260b],
  [Lupan, O. et al.: Functionalized Pd/ZnO nanowires for nanosensors. Physica Status solidi (RRL) - Rapid Res. Lett. 12(1), 1700321 (2018). ISSN: 18626254. https:\/\/doi.org/10.1002/pssr.201700321],
  [Lupan, O. et al.: Properties of a single SnO2: Zn2SnO4 – functional-ized nanowire based nanosensor. Ceram. Int. 44(5), 4859–4867 (2018). ISSN: 02728842. https:\/\/doi.org/10.1016/j.ceramint.2017.12.075],
  [Wilson, A., Baietto, M.: Applications and advances in electronic-nose technologies. Sensors 9(7), 5099–5148 (2009). ISSN: 1424-8220. https:\/\/doi.org/10.3390/s90705099],
  [Boeker, P.: On ‘Electronic Nose’ methodology. Sens. Actuat. B: Chem. 204, 2–17 (2014). ISSN: 09254005. https:\/\/doi.org/10.1016/j.snb.2014.07.087],
  [Caporale, N., Dan, Y.: Spike timing-dependent plasticity: a Heb-bian learning rule. In: Annual Review of Neuroscience, vol. 31, pp. 25–46 (2008). ISSN: 0147-006X],
  [Valov, I., et al.: Electrochemical metallization memories—fundamentals, applications, prospects. Nanotechnology 22(28), 289502 (2011). ISSN: 0957-4484. https:\/\/doi.org/10.1088/0957-4484/22/28/289502],
  [Peng, S., et al.: Mechanism for resistive switching in an oxide-based electrochemical metallization memory. Appl. Phys. Lett. 100(7), 072101 (2012). ISSN: 0003-6951. https:\/\/doi.org/10.1063/1.3683523],))
