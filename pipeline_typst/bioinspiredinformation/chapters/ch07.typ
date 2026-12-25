#import "../template.typ": *

#h1([第 7 章　忆阻器件在 130 nm CMOS 基线工艺中的集成])

#align(center)[#text(size: 9.7pt, fill: luma(68))[Mamathamba Kalishettyhalli Mahadevaiah、Marco Lisker、Mirko Fraschke、Steffen Marschmeyer、Eduardo Perez、Emilio Perez-Bosch Quesada、Christian Wenger、Andreas Mai]]

#block(width: 100%, above: 0.55em, below: 1.05em)[
  #set par(first-line-indent: (amount: 2em, all: true), leading: 0.76em, spacing: 0.65em)
  #set text(size: 9.55pt, fill: luma(42))
  #text(weight: "bold", fill: accent)[摘要]　忆阻器件有两个主要特点，即低功耗和 CMOS 兼容性，使其成为神经形态应用的有希望的候选者。忆阻器件与 CMOS 电路的单片集成为内存计算铺平了道路。本章重点讨论控制 CMOS 集成工艺的因素。首先，简要讨论了CMOS基线工艺选择对忆阻器模块的影响。其次，解释了金属层互连的选择及其对忆阻器件性能的影响。此外，还介绍了广泛使用的 CMOS 兼容忆阻开关层沉积技术。最后，根据电气特性结果介绍了忆阻模块制造优化工艺的实现及其对器件性能的影响。
  #v(0.18em)
  #set text(size: 9.1pt, fill: luma(58))
  #text(weight: "bold", fill: accent)[关键词]　CMOS 兼容性 · CMOS 集成 · 忆阻器件 · 原始电流 · 阻变 · 热预算 · 封装
]

#blist(([纳米级器件],
  [半导体],
  [电子材料],
  [电脑硬件],
  [设备材料],
  [微系统和MEMS],
  [神经形态计算中的忆阻器件],))

#h2([1　简介])

众所周知且广泛使用的当代计算机硬件架构，即冯·诺依曼、哈佛、图形处理单元（GPU）等，其内存和逻辑在不同的处理节点中制造\[1, 2\]。逻辑和存储器组件之间存在的可扩展性差距是其制造差异的主要原因。这种具有独立内存和逻辑的硬件配置会导致两者之间移动数据的延迟，这被称为冯·诺依曼瓶颈（VNB）\[3\]。结果，硬件架构的吞吐量变得有限，并且已经提出了几种方法来克服这个问题。然而，为了解决VNB问题，硬件架构的改变变得不可避免。忆阻器件可以通过用于逻辑电路的互补金属氧化物半导体 (CMOS) 基线技术轻松制造。这种内存和逻辑单片集成的可能性为未来内存计算硬件架构铺平了道路\[2\]。

此外，忆阻器件由于其快速切换、多级传导、低功耗、高可扩展性和CMOS兼容性而被认为是神经形态和边缘计算应用领域的潜在候选者之一\[4\]。为了获得忆阻器件可靠且可重复的性能，将它们与 CMOS 晶体管集成非常重要。首先，与忆阻器串联制造的晶体管通过充当选择器器件来防止忆阻阵列中的潜行电流\[5\]。其次，晶体管通过设置符合特定栅极电压偏置的电流来限制通过忆阻器件的电流\[6\]，从而防止器件的硬击穿。最后，忆阻器件与 CMOS 平台的集成减少了不需要的寄生效应 \[7\]。

#h2([2　集成忆阻器件的一般技术方面])

为了将忆阻模块集成到CMOS基线技术中，需要从技术角度考虑以下几个方面：

$bullet$ CMOS 基线技术节点。

$bullet$ 后端 (BEOL) 互连中的金属层选择。

$bullet$ CMOS 兼容忆阻切换层。

$bullet$ 忆阻器模块制造工艺步骤的优化。

将忆阻器件与 CMOS 晶体管集成的第一步是选择兼容的 CMOS 基线技术。技术节点越小，功耗越低，电阻开关速度越快\[8\]。 BEOL 工艺中集成的忆阻器件的尺寸可以缩小到 10 $times$ 10 nm$""^2$ \[9\] 的尺寸。然而，由于执行形成和复位操作所需的电压电平，缩小 CMOS 晶体管的横向尺寸是一个挑战\[10, 11\]。缩小晶体管尺寸同时保持至少 10 的存储窗口 \[9\] 符合忆阻器件应用的最佳利益。在这项工作中，选择了来自IHP 130 nm CMOS基线技术的栅极长度130 nm和栅极宽度150 nm的小型晶体管用于忆阻模块集成。图 1a 显示了 1T-1R 集成测试结构的透射电子显微镜 (TEM) 横截面以及能量色散 X 射线 (EDX) 分析。

#figimg("1", [a TEM 横截面，其中基于 EDX 的忆阻模块化学成分图，集成到 IHP 的 130 nm CMOS 技术中；b 忆阻模块的顶视图布局设计规则], "/figures/ch07_fig01.png", width: 95.3%)

一般来说，忆阻模块由金属-绝缘体-金属（MIM）堆叠组成，如图1a所示。忆阻器模块仅使用一个额外的 MIM 掩模进行集成，如图 1b 所示。 BEOL 互连中忆阻器件顶部的过孔尺寸决定了其尺寸。一般来说，忆阻器件的尺寸必须大于过孔的尺寸，如图1b所示。通过该通孔与忆阻器件的顶部电极进行接触。此外，必须保持忆阻层（MIM 层）相对于下方金属层（图 1b 中的 Enc.1）和上方通孔层（图 1b 中的 Enc.2）的预定义布局设计规则“封闭”边缘。该封装裕度旨在防止可能的干蚀刻相关损坏，获得金属层之间的可靠接触，并在整个晶圆上实现可再现的工艺参数。忆阻器可以采用的最小可能尺寸是通孔的尺寸。为了减小忆阻器件的尺寸，正在大力开发在通孔顶部制造该器件的工艺\[12\]。然而，这种制造方法超出了本工作的范围。

为了更好地控制忆阻器件的性能，重要的是在靠近晶体管的地方制造它们。然而，它不应该放置得太近，以免影响晶体管的性能。忆阻器是一个两端器件，原则上，该模块可以放置在 BEOL 互连中的任意两个金属层之间。我们避免将单元放置在 Metal1 上，以保持 CMOS 晶体管的正常功能并减少不需要的寄生电容和衬底电容 \[13, 14\]。用于集成忆阻器件的 BEOL 金属层的选择取决于制造所用的技术、应用领域以及忆阻开关层所用的材料 \[15, 16, 17, 18\]。此外，所需的热预算是为忆阻器模块集成选择特定金属层的原因之一\[19\]。此外，根据 CMOS 基线技术中定义的设计规则，忆阻器器件的尺寸以及器件顶部通孔的允许尺寸也发挥着重要作用。

BEOL 热预算主要包括从制造工艺步骤（包括金属化、通孔互连和层间电介质 (ILD) 沉积）转移到晶圆的热能。此外，热预算包括在扩散退火炉中在 BEOL 兼容温度下进行生产线末端 (EOL) 制造工艺的成形气体钝化步骤。钝化步骤中和了界面处存在的悬挂键，改善了硅和金属之间的接触，从而改善了所制造器件的电性能\[20\]。忆阻器模块遇到的热能是通过选择制造模块的金属层来仔细选择的\[12\]。 BEOL 热预算步骤激活忆阻器模块中存在的除氧层 (OSL) 的特性，从而降低忆阻器开关层中的氧含量 \[21\]。

热预算在选择忆阻切换层的相位方面起着重要作用。忆阻层的相位说明了氧空位的分布，进而说明了器件的性能\[22\]。在多晶层中，氧空位主要集中在晶界处，而它们均匀分布在非晶层中\[23\]。多晶忆阻膜中存在的晶界会导致更高的器件间 (D2D) 变异性。而非晶忆阻膜会导致 D2D 变异性降低 \[24, 25\]。

从图1和图2所示的X射线衍射(XRD)图案可以清楚地看出。从图2和图3可以看出，HfO$""_2$和Al掺杂的HfO$""_2$的沉积层本质上是非晶态的。两层均在 $400 thin^compose$C 下退火 90 m，这是 IHP 130 nm CMOS 技术中的 BEOL 热预算。 HfO$""_2$ 层变成多晶，而 Al 掺杂的 HfO$""_2$ 在退火过程后仍保持非晶态。

#figimg("2", [沉积态和烧结退火 HfO$""_2$ 层的 XRD], "/figures/ch07_fig02.svg", width: 95.3%)

#figimg("3", [沉积态和烧结退火 Al 掺杂 HfO$""_2$ 层的 XRD], "/figures/ch07_fig03.svg", width: 95.3%)

将忆阻模块成功集成到 CMOS 基线技术中需要 CMOS 兼容的忆阻切换层。几个 CMOS 兼容忆阻层，即 TiO$""_2$ \[26\]、Al$""_2$O$""_3$ \[27\]、SiO$""_2$ \[28\]、ZrO$""_2$ \[29\]、Ta$""_2$O$""_5$ \[30\]、 HfO$""_2$ \[31\] 等已在文献中针对各种应用进行了研究。其中，HfO$""_2$ 由于其 CMOS 兼容性、用于沉积工艺的简单前体化学物质、高介电常数和成熟的沉积工艺而被广泛研究并用作忆阻切换层 \[32\]。除了选择适当的顶部和底部电极及其面积之外，忆阻器堆栈配置还决定了开关行为的类型，即基于接口的开关或基于丝状的开关\[33, 34, 35\]。前者超出了本工作的范围。

原子层沉积 (ALD) 是沉积 HfO$""_2$ 忆阻层的常用方法之一。沉积温度与 BEOL 热预算兼容。 ALD 工艺可产生化学计量、高度均匀且保形的层。首次使用 TiN 等惰性金属电极在完全化学计量的 HfO$""_2$ 层中软击穿以创建导电丝 (CF) 几乎是不可能的 \[36\]。因此，需要在 ALD HfO$""_2$ 层顶部沉积像 Ti 这样对氧具有高亲和力的活性金属电极。 Ti金属电极充当除氧层（OSL），其在电铸操作期间从HfO$""_2$层中清除氧，从而能够形成CF \[37\]。根据施加电场的方向，CF 可以多次破裂和形成。这分别决定了器件的高阻状态 (HRS) 和低阻状态 (LRS)。

本工作中使用的 HfO$""_2$ 忆阻层是在 ASM 的 Pulsar^® 模块中使用热原子层沉积 (TALD) 工艺在 $300 thin^compose$C 下沉积的。这些层是通过使用自终止反应技术来生长的。通过 HfCl$""_4$ 和 H$""_2$O 前体的交替脉冲进行沉积。为了减少碳原子对忆阻器件性能的影响，基于卤化物的前体优于基于有机金属的前体\[19\]。此外，可以通过以规则间隔用掺杂剂脉冲代替Hf脉冲来将掺杂剂掺入HfO$""_2$层中。掺杂百分比可以随着掺杂剂脉冲的数量而改变。大多数情况下，HfO$""_2$忆阻层掺杂有Al原子，以便由于上述优点而使忆阻层保持非晶态。

#figimg("4", [基于 EDX 的忆阻器层化学成分图 a HfO$""_2$ b HfO$""_2$:Al$""_2$O$""_3$ (8 nm: 1 nm) c HfO$""_2$:Al$""_2$O$""_3$ (8 nm: 2 nm)], "/figures/ch07_fig04.png", width: 95.3%)

最后，HfO$""_2$ 和 Al$""_2$O$""_3$ 层也可以在不破坏真空的情况下沉积在堆叠中。最初，使用三甲基铝 (TMA) 和 H$""_2$O 作为前驱体，在 $""_3$C 下在 TiN 金属层上沉积厚度为 1 和 2 nm 的 Al$""_2$O$300 thin^compose$ 层。 Al$""_2$O$""_3$ 沉积后立即进行 HfO$""_2$ 沉积，无需破坏真空。图 4 中基于 EDX 的化学成分图的 TEM 横截面清楚地显示了具有和不具有 Al$""_2$O$""_3$ 层的忆阻层之间的差异。HfO$""_2$ /Al$""_2$O$""_3$ 双层忆阻器件领域正在进行大量研究。在 HfO$""_2$ 层下方添加薄 Al$""_3$O$""_2$ 层已证明忆阻器件在 HRS 可靠性方面的性能得到改善 \[15, 38\]。此外，在双层忆阻器件中观察到了模拟行为，这提高了神经形态计算系统中模式识别的准确性\[39\]。

尽管忆阻器件具有低功耗、快速切换、CMOS 兼容性和许多其他潜在特性，但其 D2D 和周期间 (C2C) 可变性、可靠性和性能仍然是一个挑战 \[40\]。文献中已经研究了许多与电气特性和制造技术有关的方法，以减少可变性并提高器件的性能。其中一种方法是使用写入和验证方案（例如带有验证算法的增量步进脉冲（ISPVA）\[41\]）对忆阻器件进行编程。其间具有读取电流操作的小增量电压步骤允许该方案控制CF的形成/破坏，从而减少可变性并支持多位操作\[5\]。此外，在技术方面，通过使用无机前驱体来降低忆阻层中的碳含量，以在D2D和C2C变化的情况下获得有希望的结果\[19\]。

从技术角度提高忆阻器件性能的方法之一是优化BEOL集成工艺中的器件制造技术。在这项工作中，我们使用 IHP 的 SiGe-BiCMOS 技术制造的 TiN/HfO$""_2$/Ti/TiN 忆阻器件来说明三种不同的制造方法类型 1、2 和 3 及其对器件电气性能的影响 \[42\]。忆阻器器件堆栈由 150 nm 溅射沉积 TiN 顶部电极 (TE) 和底部电极 (BE)、8 nm ALD 沉积 HfO$""_2$ 层和忆阻 HfO$""_2$ 层顶部的 7 nm 溅射沉积 Ti 组成。堆栈的反应离子蚀刻（RIE）是忆阻模块集成的关键步骤之一。叠层的 RIE 蚀刻具有挑战性，因为叠层由 Ti 金属层组成，在后续工艺步骤中可能会被氧化。此外，顶部电极的蚀刻残留物如果在器件的侧壁上占主导地位，则会降低忆阻器件的性能\[43, 44\]。

使用三种不同制造方法类型 1、2 和 3 制造的器件的工艺流程如图 5 所示。在类型 1 方法的情况下，使用光刻胶作为掩模，在一个步骤中对 Ti/TiN 和 HfO$""_2$ 层进行 RIE 蚀刻。在类型 2 方法的情况下，使用光刻胶作为掩模仅蚀刻 Ti/TiN 层。使用TiN作为硬掩模来蚀刻HfO$""_2$层。类型 3 方法遵循与类型 2 类似的工艺流程，直至 Ti/TiN TE 蚀刻。然而，在蚀刻 HfO$""_x$ 忆阻器层之前，类型 3 方法中的 Ti/TiN 层在侧壁上覆盖有 Si$""_y$N$""_z$O$""_2$ 间隔物。最后，通过沉积 Si$""_x$N$""_y$O$""_z$ 层来封装所有三种方法制造的器件。所有三种制造方法中的 RIE 蚀刻步骤之后都是等离子体灰化步骤和称为中性氧化物蚀刻 (NOE) 的湿法蚀刻步骤，该步骤分别去除晶圆表面的蚀刻残留物和聚合物杂质。此外，在类型 1 方法的情况下，由于使用光致抗蚀剂对 HfO$""_2$ 层进行图案化，因此即使在灰化和 NOE 清洁步骤之后，抗蚀剂的残留物仍然存在。因此，在忆阻器层蚀刻之后执行氧 RIE 等离子体步骤，去除残留的抗蚀剂，从而有助于后续的灰化和 NOE 清洁步骤 \[45\]。

#figimg("5", [使用三种不同方法制造的忆阻器件的工艺流程。转载自 \[42\]（许可证 ID：1252381-1；https:\/\/marketplace.copyright.com/）], "/figures/ch07_fig05.svg", width: 95.3%)

忆阻器器件的性能最初在专用过程控制监视器（PCM）结构上进行测试，如图 6a 所示。 PCM结构由并联连接的2457个尺寸为10 $times$ 10 $mu$m$""^2$的忆阻器器件组成。该结构展示了具有 9828 个角和 98,280 $mu$m 周长的敏感器件拓扑。此外，可以通过晶圆厂内的在线测试仪测量来检查忆阻器器件的质量、边缘图案及其电气性能。如果电气结果不符合规格，则可以重新设计忆阻器制造工艺步骤。

#figimg("6", [在使用 b 型 1、c 型 2 和 d 型 3 方法制造的忆阻模块的专用 PCM 结构上测量的原始状态电流。], "/figures/ch07_fig06.png", width: 95.3%)

忆阻器件的原始状态电流可以被视为其开关性能的直接体现。使用三种不同方法制造的忆阻器件的晶圆级原始状态电流如图6所示。原始状态电流在0.1V的电压下测量。清楚地表明，与使用类型1和类型2方法制造的忆阻器件相比，使用间隔件和封装技术的类型3方法制造的器件表现出较低的原始状态电流\[42\]。

忆阻器的等效电路始终由并联的电阻器和电容器组成，以考虑寄生损耗\[7\]。在这种情况下，并联电阻器是忆阻器器件的侧壁。与类型 1 和类型 2 器件相比，类型 3 器件在蚀刻 HfO$""_x$ 层之前，其 TE 侧壁受到 Si$""_y$N$""_z$O$""_2$ 间隔物的保护。因此，含钛聚合物到达忆阻器件侧壁的可能性大大降低。因此，并联电阻值保持较高，最终导致 3 类器件的漏电流值较低 \[42\]。

此外，为了分析三种不同制造方法对忆阻堆栈元素成分的影响，进行了基于 EDX 的化学成分分析的 TEM 横截面（图 7）。选择尺寸为 75 $times$ 75 $mu$m$""^2$ 的忆阻器件进行分析。对于类型 1 器件，Ti 在侧壁处被氧化，并且在顶部和底部电极上形成 Ti$""_x$O$""_y$N$""_z$。有助于去除残留抗蚀剂的氧气 RIE 等离子体步骤可能导致了这种氧化。类型 2 器件显示 Ti$""_x$O$""_y$N$""_z$ 主要在 TE 上形成，而在类型 3 器件中则大大减少。由于使用相同的材料和 RIE 蚀刻角度，很难区分间隔层和封装层。尽管很难注意到器件侧壁上的钛杂质，但电学测量结果支持了这一说法\[42\]。

#figimg("7", [使用 1 型、b 型 2 和 c 型 3 方法制造的忆阻器件侧壁的 TEM 横截面和 EDX 分析。], "/figures/ch07_fig07.png", width: 95.3%)

#figimg("8", [从使用三种不同方法制造的忆阻器件的 1$""^s t$ 和 50$""^t h$ 组循环中提取的MW。], "/figures/ch07_fig08.svg", width: 95.3%)

75 $times$ 75 $mu$m$""^2$ 忆阻器器件的电阻开关操作进一步具有特征。 3 类器件在形成、复位和设定电压方面表现出较小的变异性。这些器件会循环执行 50 个复位和设置操作周期。器件的存储窗口 (MW) 是从 50 个设定周期中提取的。从图8中可以清楚地注意到，在类型1器件中MW随着循环而减小，而在类型2和3器件中MW随着循环而增加。此外，与 1 型和 2 型设备相比，3 型设备显示出略高的 MW，且变异性较小 \[42\]。

#h2([3　结论])

讨论了将忆阻器件集成到 CMOS 基线技术中的必要性和重要性。忆阻模块集成的技术方面分为四个不同部分：(1) CMOS 基线技术 (2) BEOL 互连中的金属层选择 (3) CMOS 兼容的忆阻开关层 (4) 忆阻模块制造工艺步骤的优化。在第一部分中，简要讨论了控制忆阻器件尺寸的因素以及忆阻模块集成的布局设计规则。在第二部分中，介绍了根据 CMOS 性能和 BEOL 工艺热预算进行的金属层选择。此外，还介绍了忆阻开关层的相位及其对 D2D 和 C2C 可变性方面器件性能的影响。在第三部分中，简要讨论了 ALD 及其广泛用作忆阻层沉积工艺背后的原因。在第四部分中，忆阻器模块是使用三种不同的方法制造的。通过基于 EDX 的化学分析，根据 TEM 横截面系统地研究了优化的制造工艺步骤，并将其与器件性能相关联。使用带有间隔物和封装技术的 3 类方法制造的器件在晶圆级分析中表现出较低的原始状态电流。最后，与类型 1 和类型 2 设备相比，类型 3 设备的提取 MW 表现出更高的值，且变异性稍小。

#h2([参考文献])

#reflist(([Yin, S., et al.: Monolithically integrated RRAM-and CMOS-based in-memory computing optimizations for efficient deep learning. IEEE Micro. 39, 54–63 (2019)],
  [Staff, E.: Monolithic embedded RRAM presents challenges, opportunities kernel description. https:\/\/www.embedded.com/monolithic-embedded-rram-presents-challenges-opportunities/ (2021)],
  [Zhang, W., et al.: Neuro-inspired computing chips. Nat. Electron. 3, 371–382 (2020)],
  [Kim, S.G., Han, J.S., Kim, H., Kim, S.Y., Jang, H.W.: Recent advances in memristive materials for artificial synapses. Adv. Mater. Technol. 3, 1800457 (2018)],
  [Mahadevaiah, M.K., Perez, E., Wenger, C.: Influence of specific forming algorithms on the device-to-device variability of memristive Al-doped HfO$""_2$ arrays. J. Vac. Sci. & Technol. B Nanotechnol. Microelectron. Mater. Process. Meas. Phenom. 38, 013201 (2020)],
  [Yu, S.: Resistive Random Access Memory (RRAM). In: Synthesis Lectures on Emerging Engineering Technologies, vol. 2, pp. 1–79 (2016)],
  [Li, H., et al.: A SPICE model of resistive random access memory for large-scale memory array simulation. IEEE Electron Device Lett. 35, 211–213 (2013)],
  [Tang, X., Gaillardon, P.-E., De Micheli, G.: A high-performance low-power near-Vt RRAM-based FPGA. In: 2014 International Conference on Field-Programmable Technology (FPT), pp. 207–214 (2014)],
  [Govoreanu, B., et al.: 10 $times$10nm$""^2$ Hf/HfO$""_x$ crossbar resistive RAM with excellent performance, reliability and low-energy operation. In: 2011 Inter-national Electron Devices Meeting, pp. 31–6 (2011)],
  [Fackenthal, R., et al.: 19.7 A 16Gb ReRAM with 200MB/s write and 1GB/s read in 27nm technology. In: 2014 IEEE International Solid-State Circuits Conference Digest of Technical Papers (ISSCC), pp. 338–339 (2014)],
  [Yu, S., Shim, W., Peng, X., Luo, Y.: RRAM for compute-in-memory: from inference to training. IEEE Trans. Circuits Syst. I Regul. Pap. (2021)],
  [Lv, H., et al.: BEOL based RRAM with one extra-mask for low cost, highly reliable embedded application in 28 nm node and beyond. In: 2017 IEEE International Electron Devices Meeting (IEDM), pp. 2–4 (2017)],
  [O’Connell, B., Thibeault, T., Chaparala, P.: Plasma damage consider-ations involving metal-insulator-metal (MIM) capacitors. In: 2004 Interna-tional Conference on Integrated Circuit Design and Technology (IEEE Cat. No. 04EX866), pp. 123–126 (2004)],
  [Wang, Z., et al.: Plasma-charging damage of floating MIM capacitors. IEEE Trans. Electron Devices. 51, 1017–1024 (2004)],
  [Azzaz, M., et al.: Benefit of Al2o3/HfO$""_2$ bilayer for BEOL RRAM integration through 16kb memory cut characterization. In: 2015 45th European Solid State Device Research Conference (ESSDERC), pp. 266–269 (2015)],
  [Diokh, T., et al.: Investigation of the impact of the oxide thickness and RESET conditions on disturb in HfO$""_2$-RRAM integrated in a 65nm CMOS technology. In: 2013 IEEE International Reliability Physics Symposium (IRPS), pp. 5E–4 (2013)],
  [Portal, J.-M., et al.: Design and simulation of a 128 kb embedded nonvolatile memory based on a hybrid RRAM (HfO$""_2$)/28 nm FDSOI CMOS technol-ogy. IEEE Trans. Nanotechnol. 16, 677–686 (2017)],
  [Ito, S., et al.: ReRAM technologies for embedded memory and further applications. In: 2018 IEEE International Memory Workshop (IMW), pp. 1–4 (2018)],
  [Grossi, A., et al.: Impact of the precursor chemistry and process conditions on the cell-to-cell variability in 1T–1R based HfO$""_2$ RRAM devices. Sci. Rep. 8, 1–11 (2018)],
  [Tsai, T.-L., Chang, H.-Y., Jiang, F.-S., Tseng, T.-Y.: Impact of post-oxide deposition annealing on resistive switching in HfO$""_2$-based oxide RRAM and conductive-bridge RAM devices. IEEE Electron Device Lett. 36, 1146–1148 (2015)],
  [Walczyk, C., et al.: On the role of Ti adlayers for resistive switching in HfO$""_2$-based metal-insulator-metal structures: top versus bottom electrode integration. J. Vac. Sci. & Technol. B Nanotechnol. Microelectron. Mater. Process. Meas. Phenom. 29, 01AD02 (2011)],
  [Milo, V., et al.: Multilevel HfO$""_2$-based RRAM devices for low-power neuro-morphic networks. APL Mater. 7, 081120 (2019)],
  [Lanza, M., et al.: Grain boundaries as preferential sites for resistive switching in the HfO2 resistive random access memory structures. Appl. Phys. Lett. 100, 123508 (2012)],
  [Grossi, A., et al.: Electrical characterization and modeling of 1T–1R RRAM arrays with amorphous and poly-crystalline HfO$""_2$. Solid State Electron. 128, 187–193 (2017)],
  [Grossi, A., Perez, E., Zambelli, C., Olivo, P., Wenger, C.: Performance and reliability comparison of 1T-1R RRAM arrays with amorphous and polycrystalline HfO$""_2$. In: 2016 Joint International EUROSOI Workshop and International Conference on Ultimate Integration on Silicon (EUROSOI-ULIS), pp. 80–83 (2016)],
  [Carta, D., et al.: Investigation of the switching mechanism in TiO$""_2$-based RRAM: a two-dimensional EDX approach. ACS Appl. Mater. & Interfaces. 8, 19605–19611 (2016)],
  [Sarkar, B., Lee, B., Misra, V.: Understanding the gradual reset in Pt/Al2O3/Ni RRAM for synaptic applications. Semicond. Sci. Technol. 30, 105014 (2015)],
  [Wang, Z., et al.: Engineering incremental resistive switching in TaO$""_x$ based memristors for brain-inspired computing. Nanoscale. 8, 14015–14022 (2016)],
  [Wang, S.-Y., Lee, D.-Y., Huang, T.-Y., Wu, J.-W., Tseng, T.-Y.: Con-trollable oxygen vacancies to enhance resistive switching performance in a ZrO$""_2$-based RRAM with embedded Mo layer. Nanotechnol. 21, 495201 (2010)],
  [Lee, T.S., et al.: Compliance current-controlled conducting filament formation in tantalum oxide-based RRAM devices with different top electrodes. ACS Appl. Electron. Mater. 2, 1154–1161 (2020)],
  [Mahadevaiah, M., et al.: Reliability of cmos integrated memristive HfO$""_2$ arrays with respect to neuromorphic computing. In: 2019 IEEE International Reliability Physics Symposium (IRPS), pp. 1–4 (2019)],
  [Long, S., et al.: Cycle-to-cycle intrinsic RESET statistics in HfO$""_2$-based unipolar RRAM devices. IEEE Electron Device Lett. 34, 623–625 (2013)],
  [Baeumer, C., et al.: Spectroscopic elucidation of ionic motion processes in tunnel oxide-based memristive devices. Faraday Discuss. 213, 215–230 (2019)],
  [Sassine, G., et al.: Interfacial versus filamentary resistive switching in TiO$""_2$ and HfO$""_2$ devices. J. Vac. Sci. & Technol. B Nanotechnol. Microelectron. Mater. Process. Meas. Phenom. 34, 012202 (2016)],
  [Peng, H., et al.: Electrode dependence of resistive switching in Mn-doped ZnO: filamentary versus interfacial mechanisms. Appl. Phys. Lett. 96, 192113 (2010)],
  [Niu, G., et al.: Geometric conductive filament confinement by nanotips for resistive switching of HfO$""_2$-RRAM devices with high performance. Sci. Rep. 6, 1–9 (2016)],
  [Niu, G., et al.: Material insights of HfO$""_2$-based integrated 1-transistor-1-resistor resistive random access memory devices processed by batch atomic layer deposition. Sci. Rep. 6, 1–11 (2016)],
  [Kalishettyhalli Mahadevaiah, M., et al.: Modulating the filamentary-based resistive switching properties of HfO$""_2$ memristive devices by adding Al2O3 layers. Electron. 11, 1540 (2022)],
  [Woo, J., et al.: Improved synaptic behavior under identical pulses using AlOx/HfO2 bilayer RRAM array for neuromorphic systems. IEEE Electron Device Lett. 37, 994–997 (2016)],
  [Wong, H.-S.P., et al.: Metal-oxide RRAM. Proc. IEEE. 100, 1951–1970 (2012)],
  [Pérez, E., et al.: Reduction of the cell-to-cell variability in Hf1–xAlxOy based RRAM arrays by using program algorithms. IEEE Electron Device Lett. 38, 175–178 (2016)],
  [Mahadevaiah, M.K., et al.: Optimized HfO$""_2$-based MIM module fabrication for emerging memory applications. ECS Trans. 92, 211 (2019)],
  [Gu, P.-Y., et al.: Scalability with silicon nitride encapsulation layer for Ti/HfO$""_x$ pillar RRAM. In: Proceedings of 2010 International Symposium on VLSI Technology, System and Application, pp. 146–147 (2010)],
  [Jousseaume, V., et al.: Back-end-of-line integration approaches for resistive memories. In: 2009 IEEE International Interconnect Technology Conference, pp. 41–43 (2009)],
  [Shamiryan, D., Baklanov, M., Vanhaelemeersch, S., Maex, K.: Comparative study of SiOCH low-k films with varied porosity interacting with etching and cleaning plasma. J. Vac. Sci. & Technol. B Microelectron. Nanometer Struct. Process. Meas. Phenom. 20, 1923–1928 (2002)],))
