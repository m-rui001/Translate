#import "../template.typ": *

#h1([第 12 章　仿生神经形态声学传感])

#align(center)[#text(size: 9.7pt, fill: luma(68))[Claudia Lenk、Kalpan Ved、Steve Durstewitz、Tzvetan Ivanov、Martin Ziegler、Philipp Hövel]]

#block(width: 100%, above: 0.55em, below: 1.05em)[
  #set par(first-line-indent: (amount: 2em, all: true), leading: 0.76em, spacing: 0.65em)
  #set text(size: 9.55pt, fill: luma(42))
  #text(weight: "bold", fill: accent)[摘要]　我们概述了受生物学启发并通过微机电系统 (MEMS) 实现的声学传感领域的最新发展。为了支持理解，首先概述人类听觉的原理。在回顾仿生传感系统之后，我们继续概述基于自适应声学 MEMS 的传感器，该传感器通过简单的实时反馈提供自适应传感特性。传感器本身基于有源悬臂，具有基于压阻元件的集成偏转传感和利用热机械效应的集成驱动的优点。我们使用通过现场可编程门阵列或模拟电路实现的反馈环路来调整传感器系统的动态。因此，传递特性可以在主动线性模式和具有压缩特性的主动非线性模式之间切换，其中灵敏度和最小可检测声压级可以通过反馈强度设置（类似于品质因数的控制）。所提出的传感系统从实验和理论的角度进行了讨论，提供了适应不同环境的实时控制和具有线性或非线性特性的特定应用声音检测。
  #v(0.18em)
  #set text(size: 9.1pt, fill: luma(58))
  #text(weight: "bold", fill: accent)[关键词]　仿生声学传感 · 微机电系统 · 数学建模 · 实时反馈 · 自适应传感
]

#blist(([传感器和生物传感器],
  [生物医学微器件],
  [生物流体力学],
  [仿生工程],
  [微系统和MEMS],
  [工程声学],
  [MEMS 声学传感器技术],))

#h2([1　简介])

当前技术的声音和语音处理系统通常主要由三部分组成（示意图如图1所示）：传感单元、预处理单元和声音分析/处理单元。传感单元由一个或多个基于微机电系统 (MEMS) 技术的（通常为电容式）麦克风组成，具有线性传输特性，最大可检测声压级 (SPL) 为 120 dBA，自噪声本底（对应于最小可检测 SPL）为 $20 - 30$ dB（当前绝对最小值（非 MEMS）：$approx 7$ dB），以及频率范围为 20 Hz-20 kHz \[1\]。预处理单元用于调整感测信号，以便于处理/分析。它通常包括前置放大器，用于放大麦克风信号，以及滤波器级，用于将信号分解为不同的频带，以及附加级，例如，加权函数，校正信号和/或将其数字化。处理单元基于信号处理阶段和/或学习系统，例如卷积、循环和尖峰神经网络。因此，信号的预处理应通过提取重要的声音特征来提高处理性能，然后将其输入神经网络（参见\[2\]）。典型的低复杂度特征包括声音信号的包络、RMS 能量、频率（由过零率或频谱质心给出）或频谱扩展或通量。或者，声音数据直接输入神经网络（称为端到端学习），或者在输入网络之前首先转换为时频表示（称为声谱图）。目标是将语音等相关信息与噪声等不相关信息分开。

近年来，语音处理系统的性能大幅提高\[3, 4, 5, 6, 7\]。这主要归功于预处理阶段和声音处理网络的改进，因为包括读出在内的麦克风技术已经非常发达，制造简单且廉价，尺寸小，动态范围和性能大。预处理级通常包括用于放大麦克风信号的前置放大器、用于将信号分解为不同频带的滤波器级以及包括例如加权函数、对信号进行校正和/或数字化的附加级。预处理阶段的发展主要是通过实施仿生预处理（例如非线性放大）以及开发广泛的噪声消除算法来驱动的。因此，最近的研究表明，基于信号的频率滤波和非线性放大的非线性、仿生预处理对于声音处理尤为重要，因为它大大提高了语音分类任务的成功率\[8\]。对计算能力和能量日益增长的需求可以通过硅耳蜗、霍普金斯电子耳、AER-EAR 或 FPGA 耳蜗等硬件中的神经形态、仿生预处理实现来解决\[9\]。这些模型由内耳耳蜗进行声音处理，如图 1 所示，与软件实现相比，具有低延迟、实时性能、减少冗余信息和数据流（由于基于异步事件的尖峰输出）和更低功耗的优势。噪声消除算法可用于改善具有多个来源的更复杂的听力情况下的声音处理，但这会增加必要的计算能力和能耗。在这两种情况下，其想法都是改进音频信号中的声音特征表示，以允许神经网络中更好的声音处理。

#figimg("1", [技术语音处理系统和人类听觉系统的步骤比较。人类听觉的详细描述在第二章中给出。 BM-基底膜、OHC-外毛细胞、IHC-内毛细胞、AN-听神经], "/figures/ch12_fig01.png", width: 95.3%)

尽管取得了这些进展，房间混响（回声）、干扰噪声或对信号的任何其他扰动都会严重影响底层特征表示，从而限制声音处理性能，特别是在低信噪比（SNR）下\[10, 11, 12\]。进一步的挑战来自于无法从混合声信号中分离出单独的声源，无法推广到未知的声学条件，以及无法在低功耗嵌入式设备上运行。系统参数的适应可以帮助克服因声学环境变化而产生的问题，例如房间混响、噪声水平等。当前的研究集中在预处理阶段的适应：改变前置放大器的增益\[13\]、滤波器组的设置\[14\]、如何组合信号以改善方向性\[15\]、麦克风切换以增加动态范围\[16\]或神经形态系统中的自动增益控制\[17, 18\]。尽管已经发布了适应麦克风传感特性的方法，例如通过改变偏置电压或有效麦克风面积来调整灵敏度\[19\]，但这些方法并未（广泛）应用。虽然上述发展可以提高标准听力条件下的声音处理性能（结合更高的计算能力需求），但迄今为止，还无法得出在噪声环境中合理处理信号声音的令人满意的解决方案，即低信噪比、低音量的重要声音或大声的掩蔽声音。

因此，改进传感器级是弥补这一差距的下一个合乎逻辑的步骤。在本章中，我们将回顾（部分）仿生声学传感器的研究。为了更好地理解，我们将很快总结关于人类声学传感直到转导阶段的已知信息，包括发生在这一级别的处理和编码机制。接下来，将描述几种仿生传感器的处理能力，特别是声音信号的频率分解和非线性滤波，以及它们的适应特性，这是声学仿生传感中最重要的功能。最后，我们将提出一种仿生声学传感器\[20, 21, 22\]，它包括上述所有三个功能，即频率分解、非线性放大和自适应。

#h2([2　人类听觉/听觉通路])

在本节中，我们将简要概述直到声信号转导的听觉过程，特别关注在皮层进行实际声音分析之前发生的信号预处理（见图 1）。该描述主要基于\[23, 24\]中给出的信息，并根据耳朵的三个部分进行划分（见图2）：（i）外耳，包括耳廓和外耳道，（ii）中耳，包括砧骨，锤骨和镫骨组成的听骨链，以及（iii）内耳，包括耳蜗。

#figimg("2", [耳朵的示意图。], "/figures/ch12_fig02.png", width: 95.3%)

人类的听觉始于耳廓，它将声音信号输送到耳道，进一步将信号传输到鼓膜。即使在听觉过程的第一步，即声音信号实际转换为电信号（动作电位/尖峰）之前的几个步骤，也存在声学信号的预处理/调节，这将支持随后的声音处理和声音感知。具体而言，外耳耳廓和耳道的传输特性一方面与方向相关，提供定位线索，另一方面包括声音信号的频率选择性放大。后者放大 200Hz 至 10kHz 的重要范围内的声音信号，特别是在 2-4kHz 的范围内放大效果特别强，这是听觉最敏感的范围\[26\]。这种预调节主要是恒定的而不是自适应的。

在听觉过程的下一步中，由于声音激发而引起的鼓膜振动通过中耳的听骨链传递到内耳。其任务是在外耳中基于空气的声音与内耳中基于流体的声音传播之间提供阻抗匹配。如果没有这种匹配，大部分声能将在气液界面处反射，反射率约为99.9%。传输特性在 200Hz 和 8kHz 之间几乎是平坦的（1kHz-2kHz 和 4-5kHz 附近有小峰值），并且在该范围之外会降低。这里需要注意的是，声音传输的效率可以通过镫骨肌的收缩来适应低于 2 kHz 的小频率。它的收缩会增加听骨链的硬度，从而减少传递到内耳的声能。这种适应的主要目的是保护内耳免受大声噪音和自身声音感知衰减造成的损害。

#figimg("3", [示意图显示了耳蜗的横截面，重点关注柯蒂器，这是声音传导的地方。因此，柯蒂器位于中阶，耳蜗的三个液体填充室之一，下方为鼓阶，上方为前庭阶。这三个腔室由顶部的赖斯纳膜和下方的基底膜隔开，基底膜是柯蒂氏器的所在地。], "/figures/ch12_fig03.png", width: 95.3%)

声学传感过程的最后一部分是内耳，准确地说是耳蜗。耳蜗本身是一个类似蜗牛壳的骨质结构，由三个充满液体的腔室组成：前庭阶、鼓阶以及位于中阶之间的柯蒂器（见图 3）。因此，前庭阶通过一层薄膜（赖斯纳膜）与中阶分开。在下侧，音阶介质通过基底膜（BM）与音阶鼓室分开。

压力波由耳蜗卵圆窗处的镫骨发起，通过鼓阶传播到耳蜗顶点，在那里通过两个腔室的小连接传递到鳞前庭，然后在该腔室中向下传播到耳蜗基部，直到最终到达圆窗（见图4）。为了响应传播的声波，基底膜和赖斯纳膜发生振荡。因此，由于基底膜沿耳蜗长度的刚度和厚度变化，根据声波的频率（行波理论）在耳蜗的不同位置发生共振，从而产生输入信号的有效频率分解。这种将声音频率编码为沿着耳蜗的位置/场所的方式被称为音调，并且频率位置编码在整个听觉通路中一直保持到大脑中的听觉皮层。因此，人类可以区分仅相差 0.1% 的频率 \[28\]。讨论了频率分辨率和耳蜗灵敏度的清晰度进一步受到盖膜（TM）刚度纵向变化的影响\[29\]。

#figimg("4", [行波在耳蜗中传播的示意图。], "/figures/ch12_fig04.png", width: 95.3%)

皮质器官 (OoC) 位于基底膜上，并与中阶中的盖膜顶部相连，它承载着人类听觉的实际声换能器/受体，即毛细胞。这些细胞顶部有纤毛，因此得名。内耳中有两种类型的毛细胞，即内毛细胞（IHC）和外毛细胞（OHC），它们具有不同的功能、形态和用途\[23, 31\]。它们的顶部都有三排不同大小的纤毛，外毛细胞顶部的纤毛呈 V 形或 W 形，内毛细胞的纤毛呈直线。

内毛细胞按以下方式执行声学传感/传导。声压波使内毛细胞顶部的纤毛偏转。如果纤毛向最大的纤毛弯曲，细胞顶部的钾通道就会打开。因此，钾的流入使毛细胞极化并触发底部钙通道的打开。这反过来又引发神经递质谷氨酸释放到毛细胞和听神经之间的突触中。然后谷氨酸激活相连的听神经，从而增加其尖峰率。如果纤毛伸直/不偏转，则钾通道的一部分打开，从而产生持续的小神经递质释放和听神经细胞的持续尖峰。如果纤毛弯曲到另一个方向，即朝向最小的纤毛，（在声音正弦波的后半部分）钾通道关闭，钙通道关闭并且没有神经递质被释放。这会降低听神经的尖峰率。这样，声压的变化就转化为听神经尖峰频率的变化（电信号）。

这里，对声音信息进行额外的编码，特别是声音信号的声音幅度、声音频率和时间过程，如表 1 所示。

#tab("1", [传感过程中的预处理。缩写：BM-基底膜、IHC-内毛细胞、OHC-外毛细胞、AN-听觉神经], table(
  columns: 4,
  stroke: 0.45pt + luma(165),
  inset: (x: 5pt, y: 4pt),
  align: (col, row) => if col == 0 { left + top } else { center + top },
  table.hline(stroke: 0.85pt + accent),
  table.header([#strong[地点]], [#strong[预处理功能]], [#strong[功能相关性]], [#strong[功能实现]]),
  table.hline(stroke: 0.55pt + accent),
  table.cell(rowspan: 2)[外耳廓和耳道], [方向相关的传输特性], [本地化], [耳廓形状],
  [选频放大], [重要频率范围的放大], [耳道形状],
  [中耳听骨链], [声音的阻尼], [保护内耳免受响亮声音（包括自己的声音）的影响并减少自己声音的掩蔽], [肌肉收缩会降低听骨链的灵活性/降低传输特性的效率],
  [内耳BM、IHC], [频率分解], [声音分析], [BM 的共振行为（不同的刚度和质量）、IHC 的锁相、AN 的滤波特性],
  [OHC], [压缩放大（非线性滤波）], [检测接近或低于热噪声水平的声音、动态范围增加、振幅相关分辨率], [来自 OHC 的主动反馈（通过躯体运动和发束运动）],
  [IHC-AN 突触、OHC], [适应], [改善嘈杂环境中的感知、突出声音特征、提高效率（减少尖峰）], [传出反馈，可以抑制 OHC 运动（使用钙控制的电动性），并消耗突触处的神经递质],
  [IHC-AN 突触], [幅度编码], [将大动态范围映射到可能的尖峰率范围], [由单个神经元编码的尖峰速率（S 形依赖于振幅），在一个 IHC 上具有不同灵敏度和阈值的多个纤维响应的组合],
  table.hline(stroke: 0.85pt + accent),
))

上述毛细胞的极化/超极化与声音输入的锁相仅可能达到2kHz范围内的频率。除了上面讨论的频位码之外，锁相是另一种声音频率编码。对于大于 2kHz 的频率，毛细胞电位的交流分量减少，而直流分量（也称为直流分量）由于细胞的不完全复极化而增加。响应于此，听觉神经上的尖峰率首先会强烈增加，但随后快速下降并稳定在某个稳定值，以响应恒定的纯音输入（见图 5）。这被称为快速和短期适应，可以使用例如指数和幂律自适应\[32\]。在声音输入的偏移处，尖峰速率强烈降低至自发尖峰速率以下（甚至直至停止）并缓慢恢复至自发尖峰速率。除了刺激的持续时间之外，适应行为还取决于先前的刺激、声音幅度、先前的刺激历史和纤维的自发率\[33, 34\]，这使得建模相当复杂。适应过程背后的机制尚不完全清楚。讨论的原因是神经递质的耗尽或突触后受体的脱敏（参见例如\[35, 36\]）。这种适应对于声音处理是否重要尚不清楚。所讨论的这种适应的功能相关性是起始响应的形成，突出声音的起始和偏移，这可能很重要，例如，对于定位中使用的到达时间检测。

#figimg("5", [在内毛细胞和听觉神经之间的突触处观察到的尖峰率的短期适应，用于持续 500 毫秒的恒定幅度声音输入（来自 \[32\]）。], "/figures/ch12_fig05.png", width: 95.3%)

此外，声音的幅度以三种不同的方式编码在尖峰率中。首先，对于听觉神经的单根纤维，尖峰速率取决于受体（毛细胞）电位幅度的非线性（S形），即，对于低于和高于某个阈值的电位，尖峰速率是恒定的，并且在这些阈值之间观察到尖峰速率和幅度之间的相关性。与听觉的动态范围相比，阈值之间的范围很小，但可以实现高分辨率的幅度编码。为了覆盖更大的动态范围，具有不同灵敏度（从低到中到高）的多根光纤连接到一个 IHC。它们响应声音的尖峰率的组合使得能够编码更大的幅度范围。对于低音量的声音，只有高度敏感的纤维对声音幅度进行编码。对于较大的声级，高灵敏度纤维进入饱和状态（较高阈值），而中度纤维则跨越其较低阈值，从而对刺激的幅度进行编码。对于更高的声级，中等灵敏度纤维饱和，低灵敏度纤维可以对振幅进行编码。对于非常大的声级，激活的声音纤维的区域变得比特征频率预期的要大得多。在这种情况下，激活纤维的数量（激活区域的大小）也对声音幅度进行编码。这种不同灵敏度的组合有助于编码大动态范围。

然而，毛细胞必须对大范围的振幅 (120 dB) 和声压级 (SPL) 做出响应。对于较低的声压级，仅产生纤毛的亚纳米偏转，并且声波的能量表现出热噪声范围内的能级\[37, 38\]。对于纯线性传感器来说，不可能可靠地检测低声压级和大动态范围。这里，另一个效应实现了大振幅范围，即转导之前的压缩（非线性）放大。因此，讨论了两种机制作为非线性放大的主要来源，即毛束运动和外毛细胞的体细胞运动\[39\]。发束是毛细胞顶部的一组纤毛。它们通过细丝连接，称为尖端连接。如果这些尖端链接被拉伸，钾通道就会打开（开始激活毛细胞+听觉神经）。提出了一种适应机制，该机制使尖端连杆的板向下运动，从而减少其在恒定力作用下的拉伸。这在其他线性力-位移关系中创建了一个负刚度区域\[24\]。由于非线性关系，发束动力学也是非线性的，包括分叉到自激振荡等非线性动力学效应。第二个讨论的效应是躯体运动\[40\]，它是外毛细胞的拉伸和压缩运动，改变其长度。有关评论，请参阅 \[31, 39, 41\]。在这里，钾的流入（在偏转诱导的通道打开之后）导致氯离子从 prestin 分子中移位。 Prestin 是 OHC 膜中丰富的分子，其形状根据氯离子插入或去除所产生的电压而变化。如果氯离子离开 prestin 分子，它就会压缩，从而产生外毛细胞的压缩。当基底膜向上移动（朝向盖膜）时会发生这种情况。由于外毛细胞与两者（TM 和 BM）相连，因此 OHC 的压缩会产生向上 BM 运动的放大，即声音输入的放大。对于另一种情况，即 BM 向下移动（远离 TM），OHC 的钾通道关闭，导致氯离子返回到 prestin 分子中，prestin 分子又会拉伸。因此，OHC 拉伸并放大 BM 的向下运动。

除哺乳动物外，只有鸟类、鳄鱼、青蛙和蜥蜴有两种类型的毛细胞，因此只有哺乳动物中的一种才可能具有躯体运动能力\[40, 42, 43\]。然而，两栖动物和爬行动物，如青蛙、乌龟和蜥蜴，在听觉过程中也表现出非线性动力学\[44, 45, 46, 47, 48, 49\]。因此，有人提出\[24, 43, 50, 51\]，发束运动是非线性放大的原因，但增益低至十倍，而体细胞运动本质上是线性的，但提供额外的放大（由发束运动驱动），达到在哺乳动物中观察到的1000的放大系数。

除了上述频率分解、非线性放大和短期适应之外，信号的进一步预处理在内耳中发生，由后续处理阶段的传出反馈驱动\[52, 53, 54, 55\]。该反馈被提议通过钙驱动的运动来控制 OHC 运动。它预计将用于通过抑制 OHC 的放大来减少声音信号中不需要的/无人值守（不相关）的贡献。传出反馈同时控制更大的 OHC 组（从神经支配来看），但可以单独处理特定的频率范围。传出反馈被证明可以改善语音感知，特别是在嘈杂的环境中。据讨论，与与语音（或重要声音）相关的频带的放大相比，这种改善的感知是通过对噪声频带的有源阻尼（或缺乏有源放大）来实现的。

总之，在将信号转换为电信号的听觉过程中，涉及许多预处理步骤，这些步骤被认为可以改善声音/语音感知并提高系统效率。因此，最重要的预处理步骤是信号的频率分解、非线性（压缩）放大和各种自适应机制。

#h2([3　仿生声学传感])

如果将如上所述的仿生预处理引入技术语音处理系统中，它是否会带来优势？事实上，一些研究人员可以证明，集成仿生传感（包括预处理）可以极大地提高声音/语音处理系统的性能。第一个例子由 Araujo 等人给出。 \[8\]，他最近证明非线性滤波是成功语音识别的重要因素。他们利用语音数字识别任务来分析仿生预处理对其声音处理系统的单词成功率的影响。因此，他们对麦克风录制的声音样本进行了频率滤波，并添加了各种非线性放大/滤波方法，直至类似耳蜗的非线性滤波。然后，将预处理的信号输入神经网络以解决识别任务。阿劳若等人。 \[8\]可以表明，神经网络本身如果与线性频率滤波相结合，识别率可达70%\~80%，而非线性滤波与神经网络相结合，识别率可达96%。他们可以确定非线性滤波对识别率的贡献接近 80%。即使在噪声条件下（地铁、汽车等的声音样本），如果应用非线性滤波，也能实现高达 86% 的高识别率。

Wang 等人最近给出了仿生传感相对于传统系统优势的另一个例子。 \[56\]。他们开发了一种基于谐振操作的传感器，与下面的麦克风谐振操作相反，并测试了其对基于机器学习的生物特征认证（说话人识别）的效果。研究表明，与基于 MEMS 麦克风的系统相比，仅使用少量训练数据，仿生传感器在说话人识别方面的错误率显着降低。

第三个例子是 Kiselev 等人的工作。 \[18\]，他们可以在他们的工作中证明声学系统适应的重要性。他们在动态声学传感器中集成了自动增益控制，该控制改变带通滤波之前的衰减和/或带通滤波之后的放大，以将系统的尖峰率保持在预定义的范围内。应用这种自适应传感（预处理）系统来区分语音和噪声表明，该系统在低信噪比 (SNR) 下的性能要好得多，即与没有自适应的系统相比，准确度提高了 15%。低信噪比条件下的语音或声音是语音处理系统仍然难以应对的声学环境。

由于集成仿生预处理似乎是有利的，因此我们将在本章中讨论几种仿生声学传感系统，它们能够进行频率分解、非线性放大和/或自适应。结合或适应生物听觉机制的声音/语音处理系统可以分为两组：（i）具有预处理特性的传感器（仿生传感器）和（ii）在处理电路中结合预处理模型的系统。在我们更详细地描述具有集成预处理功能的仿生传感器之前，我们将在下一节中简要介绍在转导后阶段具有预处理功能的系统。

在麦克风之后的电路中集成预处理的系统是智能扬声器或助听器等语音处理系统的标准情况。这些系统主要应用数字信号处理来减少信号中的噪声，将不同的语音信号相互分离或放大某些频带。尽管这些基于软件的实现的开发具有优势，但它们在计算能力、功耗、延迟和数据流方面存在一些缺点，并且通常不位于传感器节点附近，而是基于云。在这里，基于硬件的实现可以针对上面列出的缺点来提高性能，从而实现本地和实时性能。神经形态耳蜗的设计从 20 世纪 80 年代末开始\[57\]，不断的开发产生了 64 通道双耳听觉传感器，它能够识别说话者、源定位，并且计算要求较低 \[58\]。神经拟态声音处理平台的示例包括所谓的硅耳蜗 \[57, 59\]、Hopkins 电子耳 \[60\]、AER-EAR（也称为动态听觉传感器）\[9, 61\] 或 FPGA 耳蜗 \[62, 63\]。这些主要由（i）多个级联或并行滤波器组组成，（ii）随后是非线性放大级，最后是（iii）尖峰生成级。此外，引入滤波器级\[64\]之间的主动耦合来改善频率响应的滚降以及两个硅耳蜗之间的同步以实现源定位\[65\]。先后包含了不同的适应机制。 OHC 模型阶段的自动增益控制作为描述内侧橄榄蜗核反馈的模型包含在内\[66\]。

本节重点介绍仿生传感器，它将仿生预处理集成到传感器/传感器属性本身中，而不是将其添加为传感阶段之后的附加阶段。因此，我们将根据集成预处理来回顾不同的系统，即频率分解、非线性/压缩放大和自适应。

频率分解

为了将频率分解纳入传感系统，应用了谐振操作。与此相反，麦克风通常在谐振以下运行，以保证大频率范围内的线性传输特性。谐振操作具有两个优点，即比非谐振操作更高的灵敏度和带通滤波功能。因此，与非谐振模式相比，谐振时振幅的增加与滤波器的带宽密切相关，并由系统中的阻尼决定。定量地，阻尼可以描述系统的品质因数。较高的品质因数表示较低的阻尼，与较低的品质因数相比，这会导致更大的振幅和更小的带宽。仿生声学传感系统中的共振频率主要由传感器的几何尺寸决定。主要应用两种几何方法：梁结构或膜，两者的示例如图 6 所示。

#figimg("6", [基于梁和基于膜的仿生声传感器的示例], "/figures/ch12_fig06.png", width: 95.3%)

梁结构有时称为人工毛细胞 (AHC)，可以单面或双面安装。为了调谐频率，通常改变光束的长度或宽度。使用具有不同谐振频率的多个波束获得更大频率范围的覆盖。然而，覆盖整个听觉范围的波束系统尚未实现，可能是由于带宽较小且需要大量波束。传感信号的读出可以通过多种方式实现：压电、电容、压阻或光学。

膜结构，也称为人工基底膜（ABM），通常具有三角形形状来模拟基底膜的频率分解。在光学读出的情况下，可以保留频率的模拟编码。然而，在大多数情况下，会添加额外的电极以更轻松地读取/更简单的校准，从而将膜偏转转换为电信号。这些通常基于压电效应\[56, 67, 68\]，但也可以是压阻效应或电容效应。

光束以及基于膜的装置在空气或流体中进行了操作演示。其中一些设备已经在豚鼠体内进行了植入测试，以激活内耳\[67, 68\]。在这里，可以观察到脑干反应，证明植入物激活了听觉神经。

除了基于膜和梁的结构之外，还使用声学超材料等分级材料属性来进行频率空间编码\[69, 70\]。

非线性动力学

存在多种方法可以将传感器（不仅仅是声学传感器）调整到非线性状态，以改善动态范围、带宽和（非线性）放大等传感特性，并利用整体效应。其中包括反馈或前馈环路\[72, 73, 74, 75, 76\]、流体动力耦合\[77\]、静电相互作用\[78\]、弹性特性、多模耦合和谐振器耦合\[79\]。

因此，一些基于反馈的系统试图明确地模拟生物过程，如发束适应或躯体运动\[73, 74, 75, 76\]。不幸的是，由于传感器的尺寸，它们在声音方面的应用要么尚未实现\[73, 74\]，要么仅表现出恒定的输出水平。 Crowley 等人的前馈系统。需要输入刺激的先验知识\[72\]。

除了传感方面的改进（如动态范围、分辨率等）之外，非线性机械谐振器还提供了将计算引入传感器域的可能性，正如最近所表明的\[80\]。因此，单个或非线性机械振荡器网络可用于实现储层计算\[81, 82\]。振荡器的非线性还被应用于实现位存储和位翻转操作\[83, 84\]，并且多个机械振荡器的耦合可用于实现二进制比较器和XOR/NAND逻辑门等逻辑电路\[85\]。

适应

最近才首次尝试实现基于感测信号的计算来调整传感器的想法\[86, 87\]。辻等人。 \[86\]开发了一种人工耳蜗膜，它根据频率在不同位置产生共振。他们采用了两步适应过程。在第一步中，检测谐振位置，在第二步（控制步骤）中，通过施加反馈信号来抑制相邻位置处的振荡。进一步的发展\[88\]提高了适应速度（图7）。

#figimg("7", [Yamazaki 等人改进了适应原理。 \[88\]], "/figures/ch12_fig07.png", width: 95.3%)

格雷罗等人。 \[87\]使用单个机械谐振器，并将其传感信号馈送到在微控制器单元中实现的泄漏积分和火神经元模型。产生的脉冲用于应用改变系统的 Q 因子的交流信号来模拟短期适应，并使用电荷泵电路应用直流信号来改变系统的弹簧常数来模拟长期适应。

#h2([4　最近开发的自适应声学悬臂梁传感器])

我们开发的声学传感器\[20, 21, 22, 89\]基于具有适当反馈的梁结构（见图8）。因此，梁是多层结构，由硅、二氧化硅和铝构成，典型长度为 350 µm，宽度为 150 µm，厚度在 $1 - 5$ µm 范围内。为了感测偏转，压阻元件集成在梁底部附近。顶部的铝环集成了热机械驱动原理，在施加电压时加热。由于不同材料的热膨胀系数不同，梁在加热时会弯曲，即由于施加在铝环上的电压信号而弯曲。这些梁有时被称为主动悬臂梁，最初是为原子力显微镜应用而开发的\[90, 91\]，但后来成功应用于扫描探针光刻、气流传感和粒子检测、红外传感等领域。有关梁制造和应用的详细信息可以在几篇评论中找到。例如，参见参考文献。 \[92, 93\]。

#figimg("8", [上图：传感系统示意图，包括悬臂、反馈和热执行器。所有变量如方程所示。 (4)-(6)。底部：MEMS 悬臂梁的显微镜图像，由硅体、铝驱动环（红色）和压阻偏转传感（绿色）组成], "/figures/ch12_fig08.png", width: 95.3%)

用于调整梁动态的反馈回路包括 (i) 读取传感器信号，(ii) 计算反馈函数，以及 (iii) 使用反馈信号驱动执行器（见图 8）。反馈信号的计算在 STEMlab 125-14 板上的 FPGA 架构中完成，从而实现近乎实时的反馈。在计算反馈之前，传感器信号被放大 1000 倍，经过高通滤波以仅使用交流信号，最后由 STEMlab 板上的模数转换器进行数字化（采样率 125 MHz 和 14 位分辨率）。虽然 STEMlab 板的输入范围可以在 1 V 和 20 V 之间切换，但输出范围仅限于 1 V。超出此范围的反馈信号值将映射到最大值。计算后，反馈信号由STEMlab板的数模转换器（采样率125 MHz）转换为模拟电压信号，馈送到缓冲板，最后施加到横梁的致动器。

悬臂梁传感器的固有频率 $omega_0 = 2 pi f$ 由传感器的长度 $l_(upright("Si"))$ 和厚度 $d_(upright("Si"))$ 以及弹性模块 $E_(upright("Si"))$ 和 Si 的密度 $rho_(upright("Si"))$ 确定，如下所示：

#eqblock("1", $f = frac(omega_0, 2 pi) = delta_n^2 frac(d_(upright("Si")), 2 pi l_(upright("Si"))^2) sqrt(frac(E_(upright("Si")), 12 rho_(upright("Si")))) \,$)

其中 $delta_n$ 表示第 n 个模式的前置因子。这里，仅考虑第一横模。表 2 给出了悬臂梁的材料参数。所考虑的传感器尺寸产生的光束频率为 $f approx 14$ kHz。

#tab("2", [传感器系统及周围流体（空气）参数], table(
  columns: 2,
  stroke: 0.45pt + luma(165),
  inset: (x: 5pt, y: 4pt),
  align: (col, row) => if col == 0 { left + top } else { center + top },
  table.hline(stroke: 0.85pt + accent),
  table.header([#strong[参数]], [#strong[价值]]),
  table.hline(stroke: 0.55pt + accent),
  [光束宽度 $w_(upright("Si"))$], [150 $mu$米],
  [梁的长度 $l_(upright("Si"))$], [350 $mu$米],
  [梁的厚度 $d_(upright("Si"))$], [1.25 $mu$米],
  [密度硅 $rho_(upright("Si"))$], [2329 公斤/米$""^3$],
  [硅杨氏模量 $E_(upright("Si"))$], [170 兆帕],
  [用于频率计算的模式因子 $delta_1$], [1.8751],
  [空气密度 $rho_(upright("gas"))$], [1.189 公斤/米$""^3$],
  [动力粘度空气 $eta_(upright("gas"))$], [$18.232 dot.op 10^(- 6)$ 帕·秒],
  table.hline(stroke: 0.85pt + accent),
))

根据器件参数，我们可以通过 Zoellner 等人推导出的空气中振荡梁的公式来计算悬臂梁的品质因数 $Q_0$。 \[94\]。它主要由周围流体的阻尼决定，并由下式给出

#eqblock("2", $Q_0 = frac(frac(4 rho_(upright("Si")) d_(upright("Si")), pi w_(upright("Si")) rho_(upright("gas"))) + 1.05333 + 3.7997 / sqrt(2 upright("Re")), 3.8019 / sqrt(2 upright("Re")) + frac(2.7364, 2 upright("Re")))$)

该系统的雷诺数 $upright("Re")$ 由下式给出

#eqblock("3", $upright("Re") = frac(2 pi f rho_(upright("gas")) w_(upright("Si"))^2, 4 eta_(upright("gas"))) .$)

$rho_(upright("gas"))$ 和 $eta_(upright("gas"))$ 分别表示周围介质（即空气）的密度和动态粘度（参见表 2）。对于所研究的传感器，我们在模拟中使用 $Q_0 approx 43.2$ 的品质因数（在实验中使用 $Q approx 40 - 50$）。

然而，在添加反馈后，我们发现传感器的带宽减少了（见图 9）。这种效应可以通过引入有效品质因数来描述，该品质因数取决于反馈强度。正如最近\[22\]所示，有效品质因数不仅描述了系统带宽的变化，还描述了灵敏度的变化（对于线性状态）。

#figimg("9", [仿生传感器在不同反馈强度和恒定声压级下的频率响应], "/figures/ch12_fig09.png", width: 95.3%)

人类听觉系统表现出非线性传输特性，如第 1 节所述。 2. 在图 10 中，显示了我们开发的传感器的响应与从测量获得的不同反馈强度 a 值的声压级的关系。如果反馈强度小于临界反馈强度，则观察到线性传输特性。因此，灵敏度很大程度上取决于反馈强度（有效 Q 因子）。接近临界反馈强度时，传递特性变得非线性，而对于较大的反馈强度，即使没有声音输入，也会观察到自主振荡。因此，通过调节反馈强度，可以获得与生物特性相当的非线性特性。

#figimg("10", [通过实验确定不同声压级的振荡幅度与 a 的关系。], "/figures/ch12_fig10.png", width: 95.3%)

为了理解从线性到非线性动力学的这种转变，我们对系统进行了非线性动力学分析和仿真，如下所示。悬臂传感器的建模是 Roeser 等人提出的模态描述的扩展版本。 \[96\]：

#eqblock("4a", $dot.double(x) \( t \) + omega_0 / Q_0 dot(x) \( t \) + omega_0^2 x \( t \) = & alpha theta \( t \) + frac(F_(upright("ext")) \( t \), m)$)

#eqblock("4b", $dot(theta) \( t \) + beta theta \( t \) = & gamma (frac(tanh u_(upright("act")) \( t \), R))^2$)

#eqblock("4c", $dot(u)_(upright("AC")) \( t \) = & - frac(u_(upright("AC")) \( t \), tau) + dot(u)_s \( t \) .$)

在等式中。 (4) 动态变量 x、$theta$ 和 $u_(upright("AC"))$ 分别表示悬臂梁（自由端）的偏转、梁结构与周围环境之间的温差以及传感电压 $u_s$ 的高通滤波版本。后者与具有比例因子 k 的偏转线性相关：

#eqblock("5", $u_s \( t \) = k x \( t \) .$)

驱动电压 $u_(upright("act")) \( t \)$ 由下式给出

#eqblock("6", $u_(upright("act")) \( t \) = a u_(upright("AC")) \( t \) + u_(upright("DC"))$)

反馈强度为a，偏置电压为$u_(upright("DC"))$。方程中的模型参数。 (4) 包括从温度到偏转的传递因子$alpha$、温度变化的时间常数$beta$、从驱动电压到温度变化的传递效率$gamma$以及执行器的电阻R。表 3 总结了它们。

#tab("3", [建模参数], table(
  columns: 2,
  stroke: 0.45pt + luma(165),
  inset: (x: 5pt, y: 4pt),
  align: (col, row) => if col == 0 { left + top } else { center + top },
  table.hline(stroke: 0.85pt + accent),
  table.header([#strong[变量]], [#strong[价值]]),
  table.hline(stroke: 0.55pt + accent),
  [光束频率 $f = omega_0 \/ \( 2 pi \)$], [14kHz],
  [品质因数 $Q_0$], [43.2],
  [传递因子 $alpha$（温度到偏转）], [749.3702 m/(Ks)$""^2$],
  [时间常数 $beta$（温度变化）], [$1.0066 dot.op 10^3$ 1/s],
  [传输因子（电压到温度）$gamma$], [$4.2588 dot.op 10^7$ K$Omega^2$/sV$""^2$],
  [加热器电阻R], [$25 med Omega$],
  [高通滤波器的时间常数 $tau$], [$10^(- 3)$ 秒],
  [校准系数 k（压阻传感和预放大）], [$10^6$V/m],
  [偏置电压 $u_(upright("DC"))$], [$- 200$ mV],
  table.hline(stroke: 0.85pt + accent),
))

#figimg("11", [固定点 $x^(*)$ 取决于偏置电压 $u_(upright("DC"))$，如方程式 1 所示。 (7)（实线）并通过直接模拟方程。 (4)（点）表示$a = 0.6$。参数如表3], "/figures/ch12_fig11.png", width: 95.3%)

设置方程式中的所有时间导数。 (4)归零，求悬臂传感器的固定点：

#eqblock("7", $x^(*) = frac(alpha gamma, omega_0^2 beta) (u_(upright("DC")) / R)^2 #h(0em) .$)

不动点是动力系统的一个属性，对应于系统的静止状态。固定点 $x^(*)$（即稳定状态或偏转的 DC 值）对偏置电压 $u_(upright("DC"))$ 的依赖性如图 11 所示。根据反馈强度 a，系统的动态行为会发生变化。图12示出了反馈强度$a = 0.7$（顶部）和$a = 0.9$（底部）（即，分别低于和高于分叉点）的示例性时间序列。在顶部图中，时间序列从初始条件 $x \( 0 \) = 1$ nm 开始快速接近固定点的值（参见图 11）。在分岔之上，固定点不稳定，因此动力学未达到稳定状态。相反，会出现振幅为 0.35 µm 的振荡。

#figimg("12", [左（固定点）：$a = 0.6$ 偏转的模拟时间序列。右图（振荡）：$a = 0.9$ 偏转的模拟时间序列。初始条件 $x \( 0 \) = 1$ nm。其他参数如表3], "/figures/ch12_fig12.png", width: 95.3%)

为了进一步了解振荡情况（分叉后）的完整动态，图 13 描绘了方程 1 的所有四个变量。 (4) 和 (6)：x、$y = dot(x)$、$theta$ 和 $u_(upright("AC"))$。

#figimg("13", [数值结果（振荡）：$a = 0.9$ 偏转的时间序列。不同的面板显示了方程的所有四个变量。 （4）和（6）。初始条件 $x \( 0 \) = 1$ nm。其他参数如表3], "/figures/ch12_fig13.png", width: 95.3%)

从定点行为到振荡动力学的转变通过 Hopf 分岔发生。超过临界点，振荡幅度对分叉参数（此处：a）的平方根依赖性提供了该分叉的良好指示。事实上，这如图 14 所示，它描绘了与反馈强度 a 相关的振荡幅度。振幅计算为 $max \[ x \( t \) \] - min \[ x \( t \) \]$，其中 $t in \[ 0.95 med upright("s") \, 1 med upright("s") \]$ 从初始条件 $x \( 0 \) = 1$ nm 开始。分叉发生在临界反馈强度 $a_(upright("crit")) approx 0.8$ 处。

#figimg("14", [数值结果：初始条件 $x \( 0 \) = 1$ nm 时振荡幅度与 a 的关系。其他参数如表3], "/figures/ch12_fig14.png", width: 95.3%)

由于传感器动态可以通过实时反馈轻松调整，因此可以通过动态改变反馈参数来实现自适应：反馈强度a和偏置电压$u_(D C)$。为了实现传感器的自动适应，感测信号的幅度用于控制适应。从概念上讲，如果幅度大于预定义的阈值，则反馈参数之一（此处：反馈强度 a）会切换到另一个值。因此，实现了两种自适应变体，其不同之处在于将反馈参数重置为其初始值：

#blist(([变体 1：在预定义的时间间隔后完成重置，与信号幅度无关。在这种情况下，系统的响应类似于系统对声音输入的基于事件或尖峰的响应。因此，利用固定阈值，可以对声音幅度进行基于尖峰率的编码。],
  [变型2：如果感测信号的幅度变得小于第二阈值，则将反馈参数重置为其初始值。该变体可实现自动增益控制和动态范围扩大。对于较小的声压级，系统的非线性响应比线性响应具有更大的增益，而对于较大的声压级，线性响应的增益会更高。因此，通常以非线性模式操作系统并针对较大声压级切换到线性模式可以确保整个输入范围的足够高的增益。请注意，与线性模式相比，非线性操作将小 SPL 的动态范围增加了大约 6dB。此外，系统的响应类似于毛细胞听觉神经突触对恒定声音输入的短期适应（参见第 2 节）。],))

这两种变体都可以突出显示声音开始，这可能会提高本地化等处理任务的性能。这些通常基于两个麦克风之间声音检测的时间差。因此，突出声音开始可能会提高定位处理的效率。

#figimg("15", [传感系统示意图，包括悬臂、自适应反馈（蓝色虚线框）和热执行器。适配包括包络发生器、切换触发器以及反馈强度 a 或偏置电压 $u_(upright("DC"))$ 的切换], "/figures/ch12_fig15.png", width: 95.3%)

两种变体的实现示意图如图 15 所示。它由 (i) 包络发生器组成，用于根据传感信号确定包络；(ii) 开关触发级，负责将包络与预定义阈值进行比较；以及 (iii) 开关级，用于将反馈参数设置为相应的值。由此，在FPGA中实现了变体1，用于反馈计算。变体 2 使用模拟电路实现，其中电路另外包含反馈计算 \[97\]。对于此实现，STEMLAb 板，包括其 ADC/DAC 和 FPGA，如第 1 节中所述。 4、没有使用过。

图 16 显示了变体 1 情况下感测信号的测量时间序列（左图）和变体 2 情况下感测信号的包络（右图）。对于变体 1，如果感测信号的包络达到 200mV 的值，则反馈参数 a 在 $a_0 = 0.75$（非线性模式）和 $a_1 = 0$（线性（无源）模式）之间变化。在线性模式下，声音输入不足以产生高于噪声水平的感测信号。因此，对于这种适应变体，观察到尖峰状输出。

#figimg("16", [（左）通过基于 FPGA 实现自适应变体 1 的实验获得的恒定声音输入（100 mV 驱动电压扬声器）的测得传感信号，在 $a_1 = 0.75$ 和 $a_0 = 0$ ($u_(upright("DC")) = - 200 m V$) 之间切换反馈强度 a。这里，反馈强度在恒定时间间隔$tau_2$内保持在较低值，然后将其重置为高灵敏度状态。传感器系统的这种尖峰响应的尖峰率取决于声音幅度相关部分 $tau_1$ 和重置的固定时间间隔 $tau_2$。 （右）适应变体 2 和 0.14 秒至 0.7 秒之间恒定声音输入的传感信号包络。由此，a从0.6切换到0.2，同时$u_(upright("DC"))$保持恒定在$- 200$ mV。通过改变扬声器的振幅来施加不同的声压（参见图例）。], "/figures/ch12_fig16.png", width: 95.3%)

两个尖峰之间的时间间隔由两部分组成：第一，传感器在切换之前的响应时间 $tau_1$；第二，关闭时间 $tau_2$，即反馈参数保持在较低值的预定义时间间隔。由于传感器的响应时间或瞬态行为很大程度上取决于输入幅度和反馈参数 a 的值，因此可以观察到声音幅度相关的尖峰率，从而通过尖峰率产生声音幅度的编码，并且可以通过改变 a 来调整尖峰形状。这种基于尖峰的输出可以提高传感系统的效率，因为它减少了能量消耗，因为反馈在尖峰之间关闭，并且如果仅传输尖峰时间，则可以减少需要发送到处理单元的数据量。

在第二个变体\[97\]中，如果达到阈值，则反馈强度a从高值（$a = 0.6$，非线性模式）切换到较低值（$a = 0.2$，线性模式）。如果感测信号的包络减小到第二阈值以下，则发生到初始值的重置。如果施加恒定的声音输入，传感器将首先以高灵敏度做出反应（由时间序列中的峰值表示），切换到较低水平后灵敏度会降低（由图 16 右图中的平台表示）。比较不同声压（即扬声器不同驱动电压）下峰值和平台处的幅度变化，可以清楚地看到从非线性特性（峰值区）到线性特性（平台区）的变化。这种变体有三个主要目的：首先，它可以增加动态范围，增益（或灵敏度）高于某个阈值。这对于大声压幅值尤其重要，因为在这种情况下，非线性特性产生小的增益。其次，整体形状突出了声音的开始，这对于处理定位或语音识别等任务可能很重要。第三，由于线性模式的反馈幅度减小，因此可以降低系统的功耗。此外，响应的形状类似于毛细胞和听觉神经之间突触处测量的响应。然而，到目前为止，尚不清楚这种适应是否是由生物限制（例如囊泡耗尽）引起的，或者是否具有后续加工的功能目的。

#h2([5　结论])

本章的目标有两个：(1) 从生物学角度概述声学传感；(2) 展示基于适应性声学微机电系统 (MEMS) 的传感器的实验和数值结果。数学模型反映了关键的实验特征。除了可访问的传感器信号之外，该模型还包括用于机电悬臂梁热驱动的变量。直接模拟表明该器件经历了 Hopf 分岔。从动态上讲，这对应于从固定点到自持振荡的转变。通过实验测量了对不同声压级的响应，我们确定了被动、主动线性和主动非线性模式。在本章的最后部分，我们强调了所考虑的 MEMS 的潜在应用。我们详细阐述了通过现场可编程门阵列 (FPGA) 实现的反馈强度切换来实现尖峰功能的实验。我们还证明了基于反馈强度动态切换的感觉适应的可能性。例如，这将为声音信号的频率选择性放大铺平道路。

#h2([参考文献])

#reflist(([Zawawi, S.A., Hamzah, A.A., Majlis, B.Y., Mohd-Yasin, F.: Micromachines. 11(5) (2020). https:\/\/doi.org/10.3390/mi11050484],
  [Papastratis, I. https:\/\/theaisummer.com/ (2021)],
  [Adavanne, S., Politis, A., Nikunen, J., Virtanen, T.: IEEE J. Sel. Top. Signal Process. 13, 34 (2018). https:\/\/doi.org/10.1109/JSTSP.2018.2885636],
  [Alvarez, R., Park, H.J.: In: IEEE International Conference on Acoustics, Speech and Signal Proc. (ICASSP), p. 6336 (2019). https:\/\/doi.org/10.1109/ICASSP.2019.8683557],
  [Abeßer, J.A.: Appl. Sci. 10 (2020). https:\/\/doi.org/10.3390/app10062020],
  [Bianco, M.J., Gerstoft, P., Traer, J., Ozanich, E., Roch, M.A., Gannot, S., Deledalle, C.A.: J. Acoust. Soc. Am. 146, 3590 (2019). https:\/\/doi.org/10.1121/1.5133944],
  [Wu, J., Yılmaz, E., Zhang, M., Li, H., Tan, K.: Front. Neurosci. 14, 199 (2020). https:\/\/doi.org/10.3389/fnins.2020.00199],
  [Abreu Araujo, F., Riou, M., Torrejon, J., Tsunegi, S., Querlioz, D., Yakushiji, K., Fukushima, A., Kubota, H., Yuasa, S., Stiles, M.D., Grollier, J.: Sci. Rep. 10(1), 1 (2020). https:\/\/doi.org/10.1038/s41598-019-56991-x],
  [Liu, S.C., Delbruck, T., Indiveri, G., Whatley, A., Douglas, R.: Event-Based Neuromorphic Systems. John Wiley & Sons (2015). https:\/\/doi.org/10.1002/9781118927601],
  [Schafer, P.B., Jin, D.Z.: Neural Comput. 26(3), 523 (2014). https:\/\/doi.org/10.1162/NECO_a_00557],
  [Barker, J., Vincent, E., Ma, N., Christensen, H., Green, P.: Special issue on speech separation and recognition in multisource environments. Comput. Speech & Lang. 27(3), 621 (2013). https:\/\/doi.org/10.1016/j.csl.2012.10.004],
  [Zai, A.T., Bhargava, S., Mesgarani, N., Liu, S.C.: Front. Neurosci. 9, 347 (2015). https:\/\/doi.org/10.3389/fnins.2015.00347],
  [Basinger, D.: Automatic gain control for implanted microphone. US Patent 8641595],
  [Mortensen, R., Pedersen, B.D.: J. Acoust. Soc. Am. 120(4) (2006). https:\/\/doi.org/10.1121/1.2372363],
  [Kompis, M., Dillier, N.: J. Acoust. Soc. Am. 109(3), 1123 (2001). https:\/\/doi.org/10.1121/1.1338557],
  [Haila, O.: J Acoust Soc Am. 133(3), 1844 (2013). https:\/\/doi.org/10.1121/1.4795045],
  [Wen, B., Boahen, K.: In: 2006 IEEE International Solid State Circuits Conference-Digest of Technical Papers, pp. 2268–2277. IEEE (2006). https:\/\/doi.org/10.1109/ISSCC.2006.1696289],
  [Kiselev, I., Liu, S.C.: In: 2021 IEEE International Symposium on Circuits and Systems (ISCAS), pp. 1–5 (2021). https:\/\/doi.org/10.1109/ISCAS51556.2021.9401742],
  [Josefsson, O.M.: Mems microphone with programmable sensitivity. US Patent 8,831,246 (2014)],
  [Lenk, C., Seeber, L., Ziegler, M., Hövel, P., Gutschmidt, S.: In: 2020 IEEE International Symposium on Circuits and Systems (ISCAS), pp. 1–4. IEEE (2020). https:\/\/doi.org/10.1038/s41928-023-00957-5],
  [Lenk, C., Gutschmidt, S., Rangelow, I.W.: Vorrichtung und verfahren zur detektion von schall in gasen und flüssigkeiten. DE Patent 102018117481B8 (2019)],
  [Lenk, C., Hövel, P., Ved, K., Durstewitz, S., Gutschmidt, S., Ivanov, T., Fritsch, T., Beer, D., Meurer, T., Ziegler, M.: Nat. Electron. 6, 380 (2023). https:\/\/doi.org/10.1038/s41928-023-00957-5],
  [Kandel, E., Schwartz, J., Jessell, T., Siegelbaum, S., Hudspeth, A.: Principles of Neural Science. McGraw-Hill (2012). ISBN 0-07-139011-1],
  [Hudspeth, A.: Nat Rev Neurosci. 15, 600 (2014). https:\/\/doi.org/10.1038/nrn3786],
  [By Chittka l. Brockmann, cc by 2.5. https:\/\/upload.wikimedia.org/wikipedia/commons/5/58/10.1371_journal.pbio.0030137.g001-L-A.jpg],
  [http:\/\/www.cochlea.eu/en/ear/external-ear],
  [By original: Oarih, vector: Fred the oyster—own work based on: Cochlea-crosssection.png, cc by-sa 3.0. https:\/\/commons.wikimedia.org/w/index.php?curid=9851471],
  [Spiegel, M.F., Watson, C.S.: J. Acoust. Soc. Am. 76(6), 1690 (1984). https:\/\/doi.org/10.1121/1.391605],
  [Sellon, J., Ghaffari, R., Freeman, D.: Cold Spring Harb Perspect Med. 9(10), a033514 (2019). https:\/\/doi.org/10.1101/cshperspect.a033514],
  [Boron, W.F., Boulpaep, E.: Medical Physiology: a Cellular and Molecular Approach, updated 2nd ed (2005). ISBN 1416023283],
  [Dallos, P., Popper, A., Fay, R.: The Cochlea. Springer (1996)],
  [Zilany, M.S.A., Bruce, I.C., Nelson, P.C., Carney, L.H.: J. Acoust. Soc. Am. 126(5), 2390 (2009). https:\/\/doi.org/10.1121/1.3238250],
  [Rhode, W.S., Smith, P.H.: Hear. Res. 18(2), 159 (1985). https:\/\/doi.org/10.1016/0378-5955(85)90008-5],
  [Relkin, E.M., Turner, C.W.: J. Acoust. Soc. Am. 84(2), 584 (1988). https:\/\/doi.org/10.1121/1.396836],
  [Goutman, J.D., Glowatzki, E.: Proc. Natl. Acad. Sci. 104(41), 16341 (2007). https:\/\/doi.org/10.1073/pnas.0705756104],
  [Raman, I.M., Zhang, S., Trussell, L.O.: J. Neurosci. 14(8), 4998 (1994). https:\/\/doi.org/10.1523/JNEUROSCI.14-08-04998.1994],
  [De Vries, H.: Phys. 14(1), 48 (1948). https:\/\/doi.org/10.1016/0031-8914(48)90060-3],
  [Sivian, L.J., White, S.D.: J. Acoust. Soc. Am. 4(4), 288 (1933). https:\/\/doi.org/10.1121/1.1915608],
  [Ashmore, J., Avan, P., Brownell, W.E., Dallos, P., Dierkes, K., Fettiplace, R., Grosh, K., Hackney, C.M., Hudspeth, A.J., Jülicher, F., Lindner, B., Martin, P., Meaud, J., Petit, C., Santos-Sacchi, J., Sacchi, J.R., Canlon, B.: Hear. Res.226(1), 1 (2010). https:\/\/doi.org/10.1016/j.heares.2010.05.001],
  [Brownell, W.E., Bader, C.R., Bertrand, D., de Ribaupierre, Y.: Sci. 227, 194 (1985). https:\/\/doi.org/10.1126/science.3966153],
  [Fettiplace, R.: Hair Cell Transduction, Tuning, and Synaptic Transmission in the Mammalian Cochlea, pp. 1197–1227. John Wiley & Sons, Ltd (2017). https:\/\/doi.org/10.1002/cphy.c160049],
  [Santos-Sacchi, J.: J. Neurosci. 11, 3096 (1991). https:\/\/doi.org/10.1523/JNEUROSCI.11-10-03096.1991],
  [Peng, A.W., Ricci, A.J.: Hear. Res. 273(1), 109 (2011). https:\/\/doi.org/10.1016/j.heares.2010.03.094],
  [Martin, P., Hudspeth, A.J.: Proc. Natl. Acad. Sci. 96(25), 14306 (1999). https:\/\/doi.org/10.1073/pnas.96.25.14306],
  [Crawford, A.C., Fettiplace, R.: J. Physiol. 364(1), 359 (1985). https:\/\/doi.org/10.1113/jphysiol.1985.sp015750],
  [Howard, J., Hudspeth, A.J.: Proc. Natl. Acad. Sci. 84(9), 3064 (1987). https:\/\/doi.org/10.1073/pnas.84.9.3064],
  [Denk, W., Webb, W.W.: Hear. Res. 60(1), 89 (1992). https:\/\/doi.org/10.1016/0378-5955(92)90062-R],
  [Benser, M.E., Marquis, R.E., Hudspeth, A.J.: J. Neurosci. 16(18), 5629 (1996). https:\/\/doi.org/10.1523/JNEUROSCI.16-18-05629.1996],
  [Martin, P., Mehta, A.D., Hudspeth, A.J.: Proc. Natl. Acad. Sci. 97(22), 12026 (2000). https:\/\/doi.org/10.1073/pnas.210389497],
  [Hudspeth, A.J.: Neuron. 59, 530 (2008). https:\/\/doi.org/10.1016/j.neuron.2008.07.012],
  [Maoiléidigh, D.Ó., Hudspeth, A.J.: Proc. Natl. Acad. Sci. 110(14), 5474 (2013). https:\/\/doi.org/10.1073/pnas.1302911110],
  [Guinan, J.J.J.: Curr. Opin. Otolaryngol. & Head Neck Surg. 18(5), 447 (2010). https:\/\/doi.org/10.1097/MOO.0b013e32833e05d6],
  [Rabbitt, R., Brownell, W.: Curr. Opin. Otolaryngol. & Head Neck Surg. 19(5), 376 (2011). https:\/\/doi.org/10.1097/MOO.0b013e32834a5be1],
  [Smith, D.W., Keil, A.: Front. Syst. Neurosci. 9, 12 (2015). https:\/\/doi.org/10.3389/fnsys.2015.00012],
  [Castellano-Munoz, M., Israel, S.H., Hudspeth, A.J.: PLOS ONE. 5(10), 1 (2010). https:\/\/doi.org/10.1371/journal.pone.0013777],
  [Wang, H.S., Hong, S.K., Han, J.H., Jung, Y.H., Jeong, H.K., Im, T.H., Jeong, C.K., Lee, B.Y., Kim, G., Yoo, C.D., Lee, K.J.: Sci. Adv. 7(7), eabe5683 (2021). https:\/\/doi.org/10.1126/sciadv.abe5683],
  [Lazzaro, J., Mead, C.: In: Analog VLSI Implementation of Neural Systems, p. 85 (1989). https:\/\/doi.org/10.1007/978-1-4613-1639-8_4],
  [Li, C.H., Delbruck, T., Liu, S.C.: In: 2012 IEEE International Symposium on Circuits and Systems (ISCAS), pp. 1159–1162 (2012). https:\/\/doi.org/10.1109/ISCAS.2012.6271438],
  [Hamilton, T.J., Jin, C., van Schaik, A., Tapson, J.: IEEE Trans. Biomed. Circuits Syst. 2(1), 30 (2008). https:\/\/doi.org/10.1109/TBCAS.2008.921602],
  [Liu, W., Andreou, A., Goldstein, M.: IEEE Trans. Neural Netw. 3(3), 477 (1992). https:\/\/doi.org/10.1109/72.129420],
  [Liu, S.C., van Schaik, A., Minch, B.A., Delbruck, T.: IEEE Trans. Biomed. Circuits Syst. 8(4), 453 (2014). https:\/\/doi.org/10.1109/TBCAS.2013.2281834],
  [Xu, Y., Thakur, C.S., Singh, R.K., Hamilton, T.J., Wang, R., van Schaik, A.: Front. Neurosci. 12, 213 (2018). https:\/\/doi.org/10.3389/fnins.2018.00198],
  [Jiménez-Fernandez, A., Cerezuela-Escudero, E., Miro-Amarante, L., Domínguez-Morales, M.J., de Asís Gómez-Rodríguez, F., Linares-Barranco, A., Jiménez-Moreno, G.: IEEE Trans. Neural Netw. Learn. Syst. 28, 804 (2017). https:\/\/doi.org/10.1109/TNNLS.2016.2583223],
  [Wen, B., Boahen, K.A.: IEEE Trans. Biomed. Circuits Syst. 3, 444 (2009). https:\/\/doi.org/10.1109/TBCAS.2009.2027127],
  [Chan, V., Liu, S.C., van Schaik, A.: IEEE Trans. Circuits Syst. I Regul. Pap. 54(1), 48 (2007). https:\/\/doi.org/10.1109/TCSI.2006.887979],
  [Lyon, R.F.: Human and Machine Hearing: Extracting Meaning from Sound. Cambridge University Press (2017). https:\/\/doi.org/10.1017/9781139051699],
  [Inaoka, T., Shintaku, H., Nakagawa, T., Kawano, S., Ogita, H., Sakamoto, T., Hamanishi, S., Wada, H., Ito, J.: Proc. Natl. Acad. Sci. 108(45), 18390 (2011). https:\/\/doi.org/10.1073/pnas.1110036108],
  [Zhao, C., Knisely, K.E., Colesa, D.J., Pfingst, B.E., Raphael, Y., Grosh, K.: Sci. Rep. 9(1), 1 (2019). https:\/\/doi.org/10.1038/s41598-019-39303-1],
  [Ammari, H., Davies, B.: Proc. R. Soc. A. 476(2234), 20190870 (2020). https:\/\/doi.org/10.1098/rspa.2019.0870],
  [Xie, Y., Tsai, T.H., Konneker, A., Popa, B.I., Brady, D.J., Cummer, S.A.: Proc. Natl. Acad. Sci. 112(34), 10595 (2015). https:\/\/doi.org/10.1073/pnas.150227611],
  [Han, J.H., Kwak, J.H., Joe, D.J., Hong, S.K., Wang, H.S., Park, J.H., Hur, S., Lee, K.J.: Nano Energy. 53, 198 (2018). https:\/\/doi.org/10.1016/j.nanoen.2018.08.053],
  [Crowley, K.M.: Thesis (2015). http:\/\/hdl.handle.net/10919/51611],
  [Joyce, B.S., Tarazaga, P.A.: J. Intell. Mater. Syst. Struct. 28(13), 1816 (2017). https:\/\/doi.org/10.1177/1045389X16679289],
  [Joyce, B.S., Tarazaga, P.A.: J. Intell. Mater. Syst. Struct. 28(6), 811 (2017). https:\/\/doi.org/10.1177/1045389X16657425],
  [Kim, H., Song, T., Ahn, K.H.: Appl. Phys. Lett. 98(1), 013704 (2011). https:\/\/doi.org/10.1063/1.3533907],
  [Song, T., Park, H.C., Ahn, K.H.: Appl. Phys. Lett. 95(1), 013702 (2009). https:\/\/doi.org/10.1063/1.3167818],
  [Magar, K.S.T., Reich, G.W., Rickey, M., Smyers, B., Beblo, R.: Aerodynamic Parameter Prediction on a Airfoil with Flap via Artificial Hair Sensors and Feedforward Neural Network. American Institute of Aeronautics and Astronautics, p. 1540 (2016). https:\/\/doi.org/10.2514/6.2016-1540],
  [Lee, C., Park, S.: Bioinspiration & Biomim. 7, 046013 (2012). http:\/\/hdl.handle.net/10919/51611],
  [Reichenbach, T., Hudspeth, A.J.: Phys. Rev. Lett. 106, 158701 (2011). https:\/\/doi.org/10.1103/PhysRevLett.106.158701],
  [Barazani, B., Dion, G., Morissette, J.F., Beaudoin, L., Sylvestre, J.: J. Microelectromechanical Syst. 29(3), 338 (2020). https:\/\/doi.org/10.1109/JMEMS.2020.2978467],
  [Dion, G., Mejaouri, S., Sylvestre, J.: J. Appl. Phys. 124(15), 152132 (2018). https:\/\/doi.org/10.1063/1.5038038],
  [Coulombe, J.C., Sylvestre, J.: PLOS ONE. 12(6), e0178663 (2017). https:\/\/doi.org/10.1371/journal.pone.0178663],
  [Mahboob, I., Yamaguchi, H.: Nat. Nanotech. 3, 275 (2008). https:\/\/doi.org/10.1038/nnano.2008.84],
  [Yao, A., Hikihara, T.: Appl. Phys. Lett. 105(12), 123104 (2014). https:\/\/doi.org/10.1063/1.4896272],
  [Hafiz, M.A.A., Kosuru, L., Younis, M.I.: J. Appl. Phys. 120(7), 074501 (2016). https:\/\/doi.org/10.1063/1.4961206],
  [Tsuji, T., Nakayama, A., Yamazaki, H., Kawano, S.: Micromachines. 9(6) (2018). https:\/\/doi.org/10.3390/mi9060273],
  [Guerreiro, J., Jackson, J.C., Windmill, J.F.: ICASSP, IEEE International Conference on Acoustics, Speech and Signal Processing—Proceedings, p. 1478 (2019). https:\/\/doi.org/10.1109/ICASSP.2019.8682831],
  [Yamazaki, H., Yamanaka, D., Kawano, S.: Micromachines. 11(7) (2020). https:\/\/doi.org/10.3390/mi11070644],
  [Lenk, C., Seeber, L., Ziegler, M.: In: Mikro-Nano-Integration; 8th GMM-Workshop, pp. 1–3 (2020)],
  [Pedrak, R., Ivanov, T., Ivanova, K., Gotszalk, T., Abedinov, N., Rangelow, I.W., Edinger, K., Tomerov, E., Schenkel, T., Hudek, P.: J. Vac. Sci. & Technol. B Microelectron. Nanometer Struct. Process. Meas. Phenom. 21(6), 3102 (2003). https:\/\/doi.org/10.1116/1.1614252],
  [Ivanov, T.: Thesis (2003). urn:nbn:de:hebis:34-1153],
  [Rangelow, I.W., Ivanov, T., Ahmad, A., Kaestner, M., Lenk, C., Bozchalooi, I.S., Xia, F., Youcef-Toumi, K., Holz, M., Reum, A.: J. Vac. Sci. & Technol. B. 35(6), 06G101 (2017). https:\/\/doi.org/10.1116/1.4992073],
  [Michels, T., Rangelow, I.W.: Microelectron. Eng. 126, 191 (2014). https:\/\/doi.org/10.1016/j.mee.2014.02.011],
  [Zöllner, J.P., Durstewitz, S., Stauffenberg, J., Ivanov, T., Holz, M., Ehrhardt, W., Riegel, W.U., Rangelow, I.W.: MDPI Proc. 2(13), 846 (2018). https:\/\/doi.org/10.3390/proceedings2130846],
  [Lenk, C., Ved, K., Gutschmidt, S., Ivanov, T., Hövel, P., Meurer, T., Ziegler, M.: Dynamically Adaptable Acoustic Sensor with Nonlinear Filtering Functionality (2021). https:\/\/mne2021.exordo.com/programme/presentation/353],
  [Roeser, D., Gutschmidt, S., Sattel, T., Rangelow, I.: J. Microelectromech. Syst. 25(1), 78 (2016). https:\/\/doi.org/10.1109/JMEMS.2015.2482389],
  [Durstewitz, S., Lenk, C., Ziegler, M.: In: 2022 IEEE International Symposium on Circuits and Systems (ISCAS) (2022). https:\/\/doi.org/10.1109/ISCAS48785.2022.9937484],))
