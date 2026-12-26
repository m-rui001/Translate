#import "../template.typ": *

= 第 14 章　小尺度与大尺度神经回路连接组模型的功能需求

#align(center)[#set par(first-line-indent: 0pt, justify: false)
  #text(size: 9.8pt, style: "italic", fill: luma(70))[Kristen W. Carlson、Jay L. Shils、Longzhi Mei、Jeffrey E. Arle]]

== 1　引言

由于先进的成像工具、功能连接分析和种间连接比较等方法以及模拟神经回路的计算能力的融合，我们真正进入了连接组时代\[1,2,3,4,5,6,7,8\]。人们对连接组的兴趣体现在有关该主题的文章数量呈指数级增长（图 1）。What are our goals?连接组建模器的“功能要求”是什么？我们对这些问题给出了我们小组的观点，该小组的重点是模拟神经系统疾病，例如神经性背痛、癫痫、帕金森病和与年龄相关的认知能力下降，并通过神经调节来治疗它们。

#figimg("1", [1990 年至 2018 年间每年网络神经科学的出版物数量。转载自 Douw 等人。\[1\]], "figures/ch14_fig1.jpg", width: 84%)

== 2　目标与手段

=== 2.1　电子药物与神经调控

电疗法和神经调节的最终目标是利用电磁场以可预测的方式改变中枢和周围神经系统的任何组成部分，以恢复或增强其正常功能。神经调节更侧重于从患病状态恢复功能，而 Electroceutical 的重点是使用电磁场来复制药物效果，从而提供比通过替代医疗设备途径进行药物开发和监管途径便宜得多且耗时的途径，从而节省高达 90% 的成本和时间。

在过去的十年中，随着数值建模和仿真变得更加复杂，它们在减少研发时间和费用方面的作用变得越来越清晰和有价值\[9, 10\]。美国食品和药物管理局和美国机械工程师学会率先将模拟范式形式化，使其结果及其有效性水平令人满意地透明 \[11, 12\]。

=== 2.2　数值建模的好处

数值建模的好处首先在于能够预测电磁场分布以及电磁场向目标和非目标结构传递的力和能量。与实证研究相比，建模具有显着的优势，特别是在以下普遍适用于神经系统的条件下：

#glistx((
  [难以或不可能凭经验衡量价值的地方],
  [Where preclinical studies are expensive or impossible],
  [在不均匀、各向异性材料中],
  [Where material parameters are imprecisely established]))

此外，建模者可以交互式或以自动化批处理方式，在大型参数空间中开展广泛的“假设”探索。采用上述标准后，建模者可以通过交换模型来比较结果，或以他人的模型作为新探索的起点，从而获益。

=== 2.3　简单模型与复杂模型的作用

雅培实验室（Abbott Laboratories）的 Freddie Hansen 在 6 年间构建了 300 多个仿真模型——他是如何做到的？对于大多数模型，Hansen 将 COMSOL 有限元建模（FEM）软件用作“FEM 袖珍计算器”，在数小时到数天内快速搭建粗略的有限元模型 \[13\]。这些模型旨在回答单一而简单的问题。通过相关参数扫描，可以处理粗略定义的参数和较大的误差范围，从而勾勒可能的响应范围并确定灵敏度。

在该领域，这类简单模型常被称为“子模型”，即对大型模型中某一组成部分的研究。神经系统——即使是在比人类更简单的模式生物中——也如此复杂，以至于子建模将成为连接组校准、验证和功能剖析的一项重要技术。

更复杂、更精细的模型（例如 Hansen 的心脏泵主模型）需要数周乃至数月来构建、校准和验证。一般而言，复杂模型比简单模型更重视验证，而且需要更多时间才能使模型达到预期的校准与验证行为。因此，在连接组内校准子模型可以成为提高效率和实施模型控制的重要途径。

连接体子模型的一个例子是 H 反射，它是当医生用橡皮锤敲击你的膝盖时触发的相对简单的脊髓回路。单突触 H 反射的连通性是众所周知的（图 2），但对于更复杂的电路来说，情况通常并非如此，因此需要从已知的东西开始，并在冒险进入未知领域之前对其进行校准。H 反射的校准涉及平衡 Ia 兴奋性感觉纤维、Renshaw 细胞 (RC) 抑制反馈环路和 α 运动神经元电路之间的连接强度，以便该微型电路复制其报告的约 50 ms 不应时间（图 3）。

#figimg("2", [霍夫曼反射（H 反射）示意图，这是从传入感觉纤维 Ia 到 α 运动神经元 (αMN) 的单突触中继，并通过大的 A-α 传出纤维返回肌肉。The refractory time of the circuit is principally mediated by a Renshaw cell (RC) clock], "figures/ch14_fig2.jpg", width: 84%)

#figimg("3", [在 H 反射脊髓运动回路的神经回路模型校准中记录跨膜电位，以复制其约 50 毫秒的回路不应时间。x 轴：时间（以毫秒为单位）。y 轴：跨膜电位（mV）。Ia 感觉纤维中的动作电位 (AP) 在 12、47 和 82 毫秒（红色箭头）处启动，触发反射。α运动神经元细胞反应的时间由双伦肖细胞 (RC) 抑制“时钟”调节（图 1）。通过正确校准轴突延迟和连接强度，α运动神经元在 12 ms 和 82 ms AP 时响应 Ia 纤维，但受到 RC 时钟的抑制，在 47 ms 时不放电，这证明了不应期], "figures/ch14_fig3.jpg", width: 84%)

虽然一两个这样的小型校准对于简单模型来说可能就足够了，但在复杂模型中可能需要许多这样的小型校准，以便施加足够的约束来验证模型。新的自上而下建模方法的日益成熟极大地改善了校准/验证过程（参见第 2.5 节）。

=== 2.4　奥卡姆剃刀驱动所有建模

“用更少的假设可以解释的事情，用更多的假设来解释是徒劳的”是有影响力的中世纪经院思想家奥卡姆的威廉（William of Ockham，1285-1349）经常引用的一条原则\[14\]。同样，在建模中，指导原则是使模型的复杂性不超过捕获所需现象所需的复杂度。在对人脑和脊髓进行建模时，人们别无选择，只能频繁调用这一原理，因为这些系统是如此复​​杂且相互交织。例如，人们无法对整个大脑进行建模来捕获特定的疾病，例如帕金森病中由于黑质致密部多巴胺能神经元缺失而导致的运动障碍，其中中央基底神经节环路从外部中心发送和接收信号。在这样的模型中，皮层和丘脑等大片区域可以表示为单个组或单个兴奋性和抑制性对\[15\]。

=== 2.5　捕捉所需的细节级别

与奥卡姆剃刀原理类似，建模者必须决定他们希望捕获的细节级别以及捕获目标级别所需的开发和计算成本 \[16, 17\]。

生物学从根本上来说是一门多系统级别的学科，因此，建模者必须决定关注哪个系统级别\[18,19,20\]。但与此同时，系统级方法为建模者提供了一定的灵活性，可以在底层系统级将元素“公理化”或“黑盒化”到手头的元素，从而简化模型并使其行为更易于理解。这种方法可以追溯到冯·诺依曼关于如何建模神经系统的最早想法\[21\]。

=== 2.6　哪种神经回路软件？

一旦至少在系统级别和详细程度上暂时做出决定，就会选择一个旨在捕获目标详细级别的建模工具\[22\]。

举例来说，我们的连接组模型使用了以下工具，每个工具都旨在对不同的神经系统级别进行建模，并且对于所需任务而言具有计算效率：

#glistx((
  [UNCuS（通用神经回路模拟器）用 C++ 和 Java 编写，结合了基于 12 个参数的电紧张树突室和神经元类型校准 \[6,16,23,24\]],
  [C++ 和 Java 中的主动神经纤维电缆模型结合了 0.25 ms 时间步长的离子通道门控 \[25\]],
  [基于相对阈值或 Weiss 方程的绝对版本的更简单的无源光纤模型，使用有限元模型中预测的沿着光纤的电场电位的第二有限差分（图 4）\[26, 27\]],
  [COMSOL Multiphysics™ 中电磁神经调节装置的有限元模型及其在异质生物组织中产生的电位、电流密度等 \[26, 27\]],
  [用 Mathematica（WRI，美国伊利诺伊州香槟市）编写的专用数值模型，描述阴极和阳极刺激阶段引起的纤维阈值变化，以阐明传统低频、“突发”和高频脊髓刺激的假设 \[28, 29\]]))

#figimg("4", [Rheobase（神经纤维在持续刺激下的最小阈值）和 chronaxie（在两倍 rheobase 刺激强度下标准化的纤维时间常数）共同决定了被动纤维建模中任何长度刺激下的纤维阈值。Rheobase 可以相对于给定的经验模型，也可以是绝对的，通过在有限元软件中复制模型并测量沿虚拟光纤的电场梯度来测量 \[26\]], "figures/ch14_fig4.jpg", width: 84%)

近年来，神经回路软件通常分为三种不同的模型范例，全部使用耦合微分方程。例如，Rubin \[30\] 描述了用于选择适合帕金森病基底神经节建模的范式的考虑因素：

#glistx((
  [基于活动或放电率模型],
  [集成和激发模型],
  [基于电导的模型]))

一种较旧的工具 NEURON 通常用于小型神经回路以及单个神经元和轴突行为，并为那些能够加快学习其界面所需的学习曲线的人提供透明度的优势 \[31\]。

然而，随着对更大的连接组和更长的时间序列进行建模的需求迅速增长，新的方法正在开发中\[32,33,34,35,36\]。高效模型范式的其他驱动力是“仿生”或“仿生”系统以及神经假体与生物神经回路连接的前景\[37,38,39,40\]。这种范例寻求将软件和硬件需求结合起来（“算法-硬件协同设计”）以产生最终的计算效率\[41, 42\]。这些较新的方法可能会在十年内淘汰当前的方法。

=== 2.7　初始条件

目前还没有确定神经回路初始条件的明确指导方针，这更像是一门艺术，而不是一门科学。人们可以从随机连接和连接强度开始，例如，缺乏对特定连接和连接强度的任何了解，即高熵配置，并施加限制电路的校准，减少其熵，直到它发送其“消息”，即根据所需的规范进行行为。

“中间立场”初始条件方法的一个例子是指定从文献中已知的粗粒度连接，并使用启发式方法来确保一些合理的性能或更可能避免不合理的性能。一种这样的启发法是将抑制性组到兴奋性组以及兴奋性组到抑制性组的连接强度设置为逐渐强于从兴奋性组到兴奋性组以及从抑制性组到抑制性组的连接强度，使得电路最初不会陷入过度活跃。类似的启发式方法是降低兴奋性与抑制性连接的比率，从而最初产生稳定性。第三种技术是施加假设的外源“黑匣子”抑制输入来稳定电路。任何高度重复的电路拓扑都需要这种类型的稳定负反馈启发式 \[6\]。我们在人类脊髓连接组中使用了第一种和第三种技术，其中外源黑匣子代表来自高级大脑中心的已知但未量化的下行抑制控制。

我们的人类脊髓连接组模型需要通过从文献中剔除所有拓扑，包括源外周纤维或神经组、它们的目标（特定的 Rexed 层，即脊髓的灰质）、连接强度和神经递质来进行自下而上的校准的最终尝试\[6\]。最终结果是，由于缺乏完整的数据，特别是在连接强度方面，整个模型受到约束不足。我们的结论是双重的。首先，该模型作为校准无数体现脊髓连接组的局部电路模型的起始模板很有价值。其次，虽然成像技术的进步预示着未来某个时候完全自下而上校准的可能性，但出于实际目的，在连接组建模中需要通过复制电路行为（输入输出规范）进行自上而下校准。

=== 2.8　校准和验证

一般校准/验证过程是从文献中挑选给定电路的一组校准，并逐个添加校准，直到模型以合理的精度预测一个或多个剩余校准，即根据剩余的经验标准进行验证。校准可以手动迭代完成，这可能非常缓慢且乏味，但对于神经回路的一般行为方式、实现电路的特定软件如何行为以及特定电路及其组件如何相互影响而言，非常有教育意义。

另一方面，神经回路的校准可以通过优化程序自动执行，该优化程序使用一个或多个目标函数和客观标准中的误差容限作为“while”循环的终止条件。这种自动批处理可能是对中等大小的电路进行均匀编程的唯一快捷方式。

如前所述，该领域正在转向利用各种经验技术（例如成像技术、脑电图和脑磁图）进行自上而下的校准，而不是使用自下而上的校准，这些技术结合起来，对模型的限制比迄今为止可能的更多，尤其是在疾病状态建模中\[43, 44\]。较低级别的连接、连接强度、个体神经处理的多样性和轴突延迟都反映在新出现的高级行为中 \[45, 46\]。

例如，为了揭示连接性和连接强度，纤维追踪研究并确定树突树上轴突突触的位置已被扩散加权磁共振图像 (MRI) 和血氧水平依赖 (BOLD) 数据所取代，从中推断出网络的“功能”连接性 \[47, 48\]。在快速发展的范式中，该技术的变体与旧方法一起使用，为建模者提供可能的校准/验证数据集的菜单（表 1、2、3 和 4）。新范式中的疾病“特征”（生物标志物）可用于校准患病状态与健康状态的模型，并测量神经调节、电疗法或制药技术恢复健康状态的效果\[24,49,50,51,52\]。

#tab("1", [自上而下校准方法的演变\[43\]], [
  #set text(size: 8.8pt)
  #table(
  columns: (1fr,)*1,
  inset: (x: 3.2pt, y: 2.6pt),
  align: left + horizon,
  stroke: none,
  [静息态功能连接网络行为],
  [动态功能连接网络行为],
  [静息态 fMRI 振荡],
  [脑节律关系（例如逆 α 节律）],
  [兴奋抑制平衡],
  [短期和长期尺度上的尖峰放电模式和功能磁共振成像],
  [fMRI 幂律缩放],
  [fMRI 功能磁共振成像],
  table.hline(stroke: 0.7pt + c-main-d)
)
], breakable: false)

#tab("2", [用于相关神经系统级别和时间尺度的建模软件类型], [
  #set text(size: 8.8pt)
  #table(
  columns: (1fr,)*3,
  inset: (x: 3.2pt, y: 2.6pt),
  align: left + horizon,
  stroke: none,
  table.header([#strong[模型软件]], [#strong[时间尺度]], [#strong[典型应用]]),
  table.hline(stroke: 0.6pt + luma(150)),
  [分子动力学],
  [10 #super[−12] –10 #super[−9]],
  [细粒度离子通道动力学],
  [活性纤维],
  [10 #super[−6] –10 #super[0]],
  [μs/ms 离子通道水平的神经纤维激活和阻断阈值详细信息],
  [无源光纤],
  [10 #super[−3] –10 #super[3]],
  [快速、黑盒神经纤维激活和阻断阈值],
  [神经回路#super[a]],
  [10 #super[1] –10 #super[3+]],
  [正常、疾病和神经调节回路的静息状态和动态功能连接],
  table.hline(stroke: 0.7pt + c-main-d)
)
], breakable: false)

#tab("3", [高效电路组装的软件功能需求建模], [
  #set text(size: 8.8pt)
  #table(
  columns: (1fr,)*1,
  inset: (x: 3.2pt, y: 2.6pt),
  align: left + horizon,
  stroke: none,
  [批量处理],
  [参数扫描],
  [通过优化标准自动校准：],
  [while\[f #sub[objective] \[u\] = false,loop(参数#sub[1],…参数#sub[n])\]],
  [导入用户特定波形],
  [导入神经元类型的用户特定电压-电流（电流-电压）曲线],
  [导入校准验证连接数据],
  table.hline(stroke: 0.7pt + c-main-d)
)
], breakable: false)

#tab("4", [旨在为医疗设备和药物开发提供信息的连接组模型的理想化要求], [
  #set text(size: 8.8pt)
  #table(
  columns: (1fr,)*1,
  inset: (x: 3.2pt, y: 2.6pt),
  align: left + horizon,
  stroke: none,
  [涉及的外周纤维群、其受体类型、直径、传导速度、数量以及激活和阻断阈值],
  [源和目标神经元群、它们的神经递质和受体、已知的连接性和轴突延迟],
  [静息状态、动态状态及其测量健康和患病回路功能连接的变分方法],
  [组织参数：几何形状、电导率、介电常数和磁导率],
  [医疗设备参数：几何电极阵列和波形特征，包括阳极、阴极和静止相脉冲宽度和形状、频率和占空比],
  [药物对神经系统靶点的影响，例如周围纤维类型和中枢神经群],
  table.hline(stroke: 0.7pt + c-main-d)
)
], breakable: false)

== 3　功能要求

在较高层面上，有效构建有价值的连接组模型需要满足以下条件：

#glistx((
  [用户友好的建模软件，适用于正确的系统级别],
  [标准化零件清单（轴突和神经元类型）],
  [装配说明（外形和重量）],
  [校准、验证方法及其在这些过程中使用的相关数据集]))

== 4　结论

“连接组”已经成熟，现在正处于与 15 年前基因组相似的阶段。巨大的进步和好处即将到来。然而，构建连接体的功能要求现在已经众所周知。与硬件原型设计或神经系统工作原理的体外和体内研究相比，连接组模拟快速且廉价。神经调节和神经系统电刺激作用的连接组模型将导致靶点和手段的爆炸式增长，以更好地控制疾病和紊乱的治疗并增强神经行为。

== 参考文献

#reflist((
  [Douw, L., et al. (2019). The road ahead in clinical network neuroscience. Network Neuroscience, 3, 969–993.],
  [Ardesch, D. J., et al. (2019). The human connectome from an evolutionary perspective. Progress in Brain Research, 250, 129–151.],
  [Ito, T., et al. (2019). Discovering the computational relevance of brain network organization. Trends in Cognitive Sciences. https:\/\/doi.org/10.1016/j.tics.2019.10.005.],
  [Ito, T., et al. (2017). Cognitive task information is transferred between brain regions via resting-state network topology. Nature Communications, 8, 1027.],
  [Rilling, J. K., & van den Heuvel, M. P. (2018). Comparative primate connectomics. Brain, Behavior and Evolution, 91, 170–179.],
  [Arle, J. E., et al. (2018). Dynamic computational model of the human spinal cord connectome. Neural Computation, 1–29. https:\/\/doi.org/10.1162/neco\_a\_01159.],
  [Van Essen, D. C., et al. (2013). The WU-Minn human connectome project: An overview. NeuroImage, 80, 62–79.],
  [Kuan, L., et al. (2015). Neuroinformatics of the Allen mouse brain connectivity atlas. Methods, 73, 4–17.],
  [Glotzer, S. C., et al. (2009). International assessment of research and development in simulation-based engineering and Science. Baltimore: World Technology Evaluation Center, Inc.],
  [Forster, M. (2019). Multiphysics simulation illuminates the future. In IEEE spectrum: Multiphysics modeling. Piscataway: IEEE.],
  [U.S. FDA. (2016). Reporting on computational modeling studies in medical device submissions. Rockville: U. S. Food and Drug Administration.],
  [ASME. (2018). Assessing credibility of computational modeling through verification and validation: Application to medical devices. New York: American Society of Mechanical Engineers.],
  [Hansen, F. (2018). COMSOL Inc. Designing improved heart pumps with simulation. https:\/\/www.comsol.com/blogs/keynote-video-designing-improved-heart-pumps-with-simulation/. Accessed 20 Dec 2018.],
  [Moody, E. A. (1974). Ockham. In C. C. Gillispie (Ed.), Dictionary of scientific biography (Vol. X, pp. 171–175). New York: Charles Scribner’s Sons.],
  [Humphries, M. D., et al. (2018). Insights into Parkinson’s disease from computational models of the basal ganglia. Journal of Neurology, Neurosurgery, and Psychiatry, 89, 1181–1188.],
  [Arle, J. E., et al. (2008). Modeling parkinsonian circuitry and the DBS electrode. I. Biophysical background and software. Stereotactic and Functional Neurosurgery, 86, 1–15.],
  [Igarashi, J., et al. (2011). Real-time simulation of a spiking neural network model of the basal ganglia circuitry using general purpose computing on graphics processing units. Neural Networks, 24, 950–960.],
  [Olivier, B. G., et al. (2016). Modeling and simulation tools: From systems biology to systems medicine. Methods in Molecular Biology, 1386, 441–463.],
  [Tretter, F. (2010). Systems biology in psychiatric research: From high-throughput data to mathematical modeling. Weinheim: Wiley-VCH. Book],
  [Wellstead, P. (2012). Systems biology of Parkinson’s disease. New York: Springer. Book],
  [von Neumann, J. (1956). The general and logical theory of automata. In J. R. Newman (Ed.), The world of mathematics (Vol. 4, pp. 2070–2098). New York: John Wiley & Sons.],
  [Herz, A. V., et al. (2006). Modeling single-neuron dynamics and computations: A balance of detail and abstraction. Science, 314, 80–85.],
  [Arle, J. E. (1992). Neural modeling of the cochlear nucleus (PhD Thesis), University of Connecticut.],
  [Arle, J. E., & Carlson, K. W. (2016). The use of dynamic computational models of neural circuitry to streamline new drug development. Drug Discovery Today: Disease Models, 19, 69–75.],
  [Arle, J. E., et al. (2014). Mechanism of dorsal column stimulation to treat neuropathic but not nociceptive pain: Analysis with a computational model. Neuromodulation, 17, 642–655.],
  [Arle, J. E., et al. (2014). Modeling effects of scar on patterns of dorsal column stimulation. Neuromodulation, 17, 320–333.],
  [Arle, J. E., et al. (2016). Investigation of mechanisms of vagus nerve stimulation for seizure using finite element modeling. Epilepsy Research, 126, 109–118.],
  [Arle, J. E., et al. (2019 (in press)). Neuromodulation. https:\/\/doi.org/10.1111/ner.13076],
  [Breakspear, M., et al. (2003). Modulation of excitatory synaptic coupling facilitates synchronization and complex dynamics in a biophysical model of neuronal dynamics. Network, 14, 703–732.],
  [Rubin, J. E. (2017). Computational models of basal ganglia dysfunction: The dynamics is in the details. Current Opinion in Neurobiology, 46, 127–135.],
  [Hines, M. L., & Carnevale, N. T. (2001). NEURON: A tool for neuroscientists. The Neuroscientist, 7, 123–135.],
  [Olin-Ammentorp, W., & Cady, N. (2019). Biologically-inspired neuromorphic computing. Science Progress, 102, 261–276.],
  [Thakur, C. S., et al. (2018). Large-scale neuromorphic spiking array processors: A quest to mimic the brain. Frontiers in Neuroscience, 12, 891.],
  [Rozenberg, M. J., et al. (2019). An ultra-compact leaky-integrate-and-fire model for building spiking neural networks. Scientific Reports, 9, 11123.],
  [Breslin, C., & O’Lenskie, A. (2001). Neuromorphic hardware databases for exploring structure-function relationships in the brain. Philosophical Transactions of the Royal Society of London. Series B, Biological Sciences, 356, 1249–1258.],
  [Sanz-Leon, P., et al. (2015). Mathematical framework for large-scale brain network modeling in the virtual brain. NeuroImage, 111, 385–430.],
  [Lee, Y., & Lee, T. W. (2019). Organic synapses for neuromorphic electronics: From brain-inspired computing to sensorimotor Nervetronics. Accounts of Chemical Research, 52, 964–974.],
  [Park, H. L., et al. (2019). Flexible neuromorphic electronics for computing, soft robotics, and neuroprosthetics. Advanced Materials, e1903558. https:\/\/doi.org/10.1002/adma.201903558.],
  [Tang, J., et al. (2019). Bridging biological and artificial neural networks with emerging neuromorphic devices: Fundamentals, progress, and challenges. Advanced Materials, 31, e1902761.],
  [Chiolerio, A., et al. (2017). Coupling resistive switching devices with neurons: State of the art and perspectives. Frontiers in Neuroscience, 11, 70.],
  [Roy, K., et al. (2019). Towards spike-based machine intelligence with neuromorphic computing. Nature, 575, 607–617.],
  [Neftci, E. O. (2018). Data and power efficient intelligence with neuromorphic learning machines. iScience, 5, 52–68.],
  [Schirner, M., et al. (2018). Inferring multi-scale neural mechanisms with brain network modelling. eLife, 7, e28927.],
  [Garbarino, S., et al. (2019). Differences in topological progression profile among neurodegenerative diseases from imaging data. eLife, 8, e49298.],
  [Beim Graben, P., et al. (2019). Metastable resting state brain dynamics. Frontiers in Computational Neuroscience, 13, 62.],
  [Noble, S., et al. (2019). A decade of test-retest reliability of functional connectivity: A systematic review and meta-analysis. NeuroImage, 203, 116157.],
  [Smitha, K. A., et al. (2017). Resting state fMRI: A review on methods in resting state connectivity analysis and resting state networks. The Neuroradiology Journal, 30, 305–317.],
  [Chen, L. M., et al. (2017). Biophysical and neural basis of resting state functional connectivity: Evidence from non-human primates. Magnetic Resonance Imaging, 39, 71–81.],
  [Hughes, L. E., et al. (2019). Biomagnetic biomarkers for dementia: A pilot multicentre study with a recommended methodological framework for magnetoencephalography. Alzheimer’s & Dementia (Amst), 11, 450–462.],
  [Lopez-Sanz, D., et al. (2019). Electrophysiological brain signatures for the classification of subjective cognitive decline: Towards an individual detection in the preclinical stages of dementia. Alzheimer’s Research & Therapy, 11, 49.],
  [Zhang, C., et al. (2019). Dynamic alterations of spontaneous neural activity in Parkinson’s disease: A resting-state fMRI study. Frontiers in Neurology, 10, 1052.],
  [Siekmeier, P. J., & vanMaanen, D. P. (2013). Development of antipsychotic medications with novel mechanisms of action based on computational modeling of hippocampal neuropathology. PLoS One, 8, e58607.]))
