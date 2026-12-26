#import "../template.typ": *

#h1([第 3 章　基于氧化还原的双层金属氧化物忆阻器件])

#align(center)[#text(size: 9.7pt, fill: luma(68))[Finn Zahari、Seongae Park、Mamathamba K. Mahadevaiah、Christian Wenger、Hermann Kohlstedt、Martin Ziegler]]

#block(width: 100%, above: 0.55em, below: 1.05em)[
  #set par(first-line-indent: (amount: 2em, all: true), leading: 0.76em, spacing: 0.65em)
  #set text(size: 9.55pt, fill: luma(42))
  #text(weight: "bold", fill: accent)[摘要]　在忆阻器或所谓的忆阻器件中，电阻状态取决于先前流过器件的电荷。新的电阻状态被存储并将忆阻器分类为非易失性存储器件。同样独特和简单的功能使忆阻器件成为通用存储器和冯·诺依曼计算架构之外的有吸引力的隔间，包括内存计算和神经形态电路。在本章中，我们介绍了两种双层金属氧化物忆阻器件的研究，其层顺序为 Nb/NbO$""_(upright("z"))$/Al$""_2$O$""_3$/Nb$""_(upright("x"))$O$""_(upright("y"))$/Au 和TiN/TiO$""_(upright("x"))$/HfO$""_(upright("x"))$/Au，通过反应直流磁控溅射、蚀刻和光学光刻制备。结果表明，此类器件的忆阻特性是可以设计的，这使得能够针对特定应用定制忆阻器件。
  #v(0.18em)
  #set text(size: 9.1pt, fill: luma(58))
  #text(weight: "bold", fill: accent)[关键词]　双层氧化物 · 氧化还原忆阻器 · 双势垒器件 · 氧离子迁移 · 非晶氧化物
]

#blist(([纳米级器件],
  [金属氧化物],
  [纳米传感器],
  [电子材料],
  [设备材料],
  [氧化石墨烯],
  [神经形态计算中的忆阻器件],))

#h2([1　简介])

“忆阻器”一词是“存储器”和“电阻器”这两个词的合成词。忆阻器（也称为忆阻器件）通常由类似电容器的层序列组成，即金属-绝缘体-金属结构。忆阻器件概念的一个普遍特性是忆阻状态取决于先前感应的电荷流、施加的电流或施加的电场，这导致不同的存储电阻状态。这种独特而简单的设备原理，加上通用存储器和认知电子系统的新型非布尔计算方案等领域突破性技术的预测潜力，推动了忆阻器和基于忆阻器的电路的研究和开发。忆阻器件在上世纪六七十年代得到了深入研究\[1, 2, 3\]。 Leon Chua (1971) 建立的忆阻器理论背景以及惠普 (HP) 实验室 (2008) 相应的实验实现和解释进一步推动了该领域的发展 \[4, 5\]。

目前，忆阻器件可以探索两种主要的开发途径。第一个重点关注电阻式随机存取存储器 (RRAM)。人们相信，当今现有的记忆多样性动物园可以被单一（通用）记忆概念所取代。 RRAM 被认为是通用存储器的有吸引力的候选者，因为它们：显示非易失性数据存储、可以密集集成、速度快且生产成本低。特别是，这样的通用存储器可能会减轻现代数字计算机中被称为内存延迟的问题\[6, 7\]。除了可归类为“超越摩尔”标签的 RRAM 目标之外，人们还提出了新颖且非常有吸引力的计算机架构，其中忆阻器可能发挥着至关重要的作用。可能的忆阻器件应用的另一个主要焦点可能是非布尔计算、生物启发信息处理、神经形态工程或认知电子学等流行语\[8, 9, 10, 11, 12, 13, 14, 15, 16\]。在局部突触水平上，神经系统的学习可以通过赫布学习规则 \[17\] 以及尖峰时序依赖性可塑性 (STDP) \[18\] 来解释。 STDP 和在神经系统中观察到的其他记忆相关机制，例如长期增强 (LTP) 和长期抑制 (LTD) \[19\]，已被忆阻器件成功模仿 \[8, 20, 21, 22\]。更大的忆阻器件网络可以在多大程度上模拟更高的大脑功能仍然未知。

到目前为止，由各种金属/绝缘体材料组合组成的忆阻器器件的大量实验结果已经发表，所有这些都显示了忆阻 $I upright("-") V$ 曲线 \[23\]。有关电阻开关和潜在物理化学机制的详细信息，我们建议读者参阅有关该主题的大量文献\[12, 14, 23, 24, 25, 26, 27\]。这些物理化学机制包括电子效应（例如，电子陷阱充电）\[25, 26\]、磁效应（例如，自旋转移矩 - STT）\[28\] 或铁电性（例如，铁电隧道结 - FTJ）\[29\]。此外，纳米离子机制被广泛用于构建忆阻器件。其中包括相变存储器（PCM）器件\[30\]，其中有源层的电阻通过晶相和非晶相之间的切换来调制。此外，基于由金属离子组成的导电丝的形成和溶解的器件，即电化学金属化效应（ECM）\[31\]，或由氧空位组成的导电丝，即价态变化机制（VCM）\[23, 32\]，都属于此类。此外，VCM也可以在没有导电丝的情况下实现。在这些基于界面的忆阻器件中，通过调节界面特性（例如肖特基势垒高度\[24, 32, 33, 34\]）或氧空位或氧离子\[23, 25\]的移动来调节隧道概率\[35, 36, 37\]来改变电阻。因此，VCM 器件的功能基于氧化还原反应。基于丝状器件和基于接口的器件的草图分别如图 1a 和 b 所示。本章讨论由双层金属氧化物组成的 VCM 器件。

#figimg("1", [基于细丝形成 (a) 和均匀离子运动 (b) 的 VCM 装置示意图], "/figures/ch03_fig01.png", width: 95.3%)

由于器件必须满足的要求取决于应用，因此对两种类型的器件进行了不同目的的研究，如 https:\/\/doi.org/Neuromorphic Circuits with Redox-Based Memristive Devices 章节和其他文献 \[23, 38, 39, 40, 41\] 中更详细地描述的。在这方面，与基于接口的设备相比，基于丝线的设备具有更成熟的技术\[41\]。然而，与基于接口的器件相比，需要初始电铸步骤、切换电流顺应性、切换过程明显的固有随机性以及可实现的电阻状态数量有限，这些都是一些缺点\[24, 38, 39, 40, 41, 42\]。另一方面，耐用性、保持性、开关速度和可扩展性是丝状器件已报道的一些优点\[38, 39, 40, 41, 42\]。基于接口的设备的属性将在第 2 节中进一步详细讨论。 2 节中描述了基于丝的装置的特性。 3.

发生离子运动的固态电解质的质量决定了开关特性。在这方面，理论上已经表明，x 在 1.5 到 1.75 之间的缺氧 HfO$""_(upright("x"))$ 是最有效的空位成核作为细丝生长起点的必要条件 \[43\]。帕克等人。 \[44\] 通过实验验证了这一点，表明 $x = 1.8$ 导致丝状开关，而 $x = 1.98$ 导致基于界面的开关。然而，据报道，化学计量的 HfO$""_2$ 矩阵也显示出通过局部还原为 HfO$""_(upright(2 - x))$ \[45, 46\] 实现的丝状开关。对于 Sr$""_2$TiO$""_4$ \[47\] 也有类似的观察结果。然而，在这些器件中，仅通过空位的移动来解释灯丝型开关。相反，基于界面的开关是通过电子陷阱的充电和放电来解释的。此外，研究表明，HfO$""_(upright("x"))$ \[44, 45\] 和 TaO$""_(upright("x"))$ \[48\] 中的氧含量可用于修改丝状器件中的重要器件参数，例如形成和切换电压、存储窗口以及高阻态 (HRS) 和低阻态 (LRS) 电流。此外，在模拟研究中还报道了通过定制缺陷密度来调整开关窗口的基于接口的器件\[44, 49\]。工程设备属性将在第 2 节中更详细地讨论。 4.双层系统中的第二种氧化物可以具有不同的功能，例如充当氧气储存器或扩散屏障。诸如 TiO$""_(upright("x"))$ \[50, 51\]、TaO$""_(upright("x"))$ \[37\] 或在 TiN 电极界面形成的 TiON \[52, 53\] 等储层允许在执行忆阻切换时增加或减少固态电解质中的氧空位或离子浓度。另一方面，像 Al$""_2$O$""_3$ \[54, 55, 56, 57\] 这样的扩散势垒限制了电解质内的离子运动，因此可以改善保留时间 \[55\] 或开关线性 \[56\]，并可以导致多状态操作 \[56, 57\]。这里应该注意的是，双层金属氧化物忆阻器件不一定通过离子迁移来切换。据报道，作为第二种开关机制，电子陷阱的充电和放电负责金属氧化物结中的忆阻开关\[58, 59, 60, 61, 62, 63\]。

下面描述了由双层金属氧化物组成的基于界面的和基于丝状的VCM器件，并且示例性的实现在章节中示出。分别为2和3。第 1 节提供了设计这些忆阻器件的电气参数以满足特定应用要求的策略。 4.

#h2([2　基于接口的设备])

在基于界面的忆阻器件中，电流传输均匀地分布在电极区域上。这里，电阻由所结合材料的界面特性决定。因此，电阻变化基于改变界面特性，例如肖特基势垒高度或宽度\[24, 32, 33, 34\]或隧道概率\[35, 36, 37\]。这是通过氧空位或氧离子的重排\[23, 25\]或通过充电和放电电子陷阱\[58, 59, 60, 62\]来实现的。通过这种方式，基于接口的忆阻器件显示模拟，即逐渐切换\[24, 35, 41\]。此外，不需要电成型，并且报道了具有高 $I upright("-") V$ 非线性度\[33, 64\]的器件，以避免需要额外的选择器元件来进行无源交叉开关集成\[65\]。此外，内在的随机性不如丝状装置明显\[38, 41\]。此外，基于接口的 VCM 器件已经集成到互补金属氧化物半导体 (CMOS) 技术的 3D 堆栈中，最小特征尺寸为 5 nm \[64\]。然而，CMOS 集成和纳米级缩放对于大多数已报道的器件来说都具有挑战性\[41\]。如果 CMOS 生产线中未使用合并的材料或所需的沉积步骤，或者如果所使用的材料不能承受 CMOS 制造步骤，则 CMOS 集成将面临挑战。将忆阻器件集成到 130 nm CMOS 基线技术一章对此进行了详细解释。缩小尺寸具有挑战性，因为基于接口的器件的电阻随电极面积而变化，并且大多数报道的器件即使在微米尺度上也具有高电阻。此外，与丝状器件相比，缺点是保留时间更差，开关速度更慢\[41\]。因此，基于接口的设备是模拟仿生神经形态网络中突触的良好候选者\[11, 40\]，如使用基于氧化还原的忆阻器件的神经形态电路一章中详细描述的。本节介绍两种不同的设备。第一个器件基于 Nb$""_(upright("x"))$O$""_(upright("y"))$/Al$""_2$O$""_3$ 双层，其中 Nb$""_(upright("x"))$O$""_(upright("y"))$ 充当固态电解质，而Al$""_2$O$""_3$ 是限制 Nb$""_(upright("x"))$O$""_(upright("y"))$ 层中离子运动的扩散势垒 \[55\]。第二种器件基于 HfO$""_2$/TiO$""_(upright("x"))$ 双层。在这里，TiO$""_(upright("x"))$ 充当储氧层，能够与 HfO$""_2$ \[44\] 进行氧气交换。

#figimg("2", [双势垒忆阻器件 (DBMD)。材料堆栈示意图。 b 典型的$lr(|J|) upright("-") V$磁滞曲线。 c HRS（红色）和LRS（蓝色）中与区域相关的电流传输。 d 包含 DBMD 的 $16 dot.op 16$ 交叉阵列的光学显微镜照片。 e 交叉开关集成器件（红色）和单个器件（黑色）的典型 $lr(|I|) upright("-") V$ 曲线。 f 保留 DBMD（黑色）和没有 Al$""_2$O$""_3$ 层的器件。], "/figures/ch03_fig02.png", width: 61.8%)

第一个器件被命名为双势垒忆阻器件（DBMD）\[55\]。双氧化层 Nb$""_(upright("x"))$O$""_(upright("y"))$/Al$""_2$O$""_3$ 夹在 Au 顶部电极和 Nb 底部电极之间，如图 2a 所示。 Au 导致肖特基势垒形成，而氧化铝则充当隧道势垒。据报道，在施加电场下，Nb$""_(upright("x"))$O$""_(upright("y"))$ 内氧离子的运动负责忆阻切换 \[55, 66\]，如动力学蒙特卡罗模拟 \[67\] 所建模，该模拟在银基丝状忆阻器件的建模和模拟一章中有更详细的解释。应该指出的是，不能排除电子陷阱的充电和放电作为开关机制\[55\]。然而，Nb$""_(upright("x"))$O$""_(upright("y"))$ 内电荷分布的变化会导致肖特基势垒高度和有效隧道宽度的变化。通过将固态电解质缩小到 2.5 nm，即单个电子波的长度尺度，体电阻的影响被最小化，并且两个势垒之间实现了非常强的相互依赖性。因此，当电荷分布变化时，两个界面同时改变。

有源面积在 70 $mu upright("m")^2$ 和 2500 $mu upright("m")^2$ 之间的器件是在 100 mm Si 晶圆上生产的，并通过热 SiO$""_2$ 层进行钝化。所有层均在同一个真空室中通过直流磁控溅射沉积，且不破坏真空。该器件采用标准光学光刻结合剥离和蚀刻步骤构建。使用 SiO$""_(upright("x"))$ 进行额外钝化可以沉积钛金属接触垫，从而可以自动测量整个晶圆上的器件特性。这将在第 2 节中更详细地讨论。 4.1.制造过程在\[55, 66\]中有详细解释。首先，在Ar气氛中沉积Nb和Al。随后在 Ar/O2 气氛中从金属靶沉积 Nb$""_(upright("x"))$O$""_(upright("y"))$ 导致 Al 完全氧化为 Al$""_2$O$""_3$，正如在透射电子显微镜 (TEM) 中的电子能量损失谱 (EELS) 和能量色散 X 射线光谱 (EDX) 中观察到的那样 \[69\]。 Nb$""_(upright("x"))$O$""_(upright("y"))$ 化学计量被发现介于氧化态 $upright("Nb")_(upright("2")) upright("O")_(upright("5"))$ 和 $upright("Nb")_("") upright("O")_(upright("2"))$。除 Nb/Al$""_2$O$""_3$ 界面外的所有界面在纳米尺度上看起来都是光滑的。由于下界面处的粗糙度，氧化铝的最薄部分被确定为 1.3 nm，如图 2a 所示。此外，Nb底部电极和Al$""_2$O$""_3$之间的界面也被轻微氧化。 TEM 测量（包括 EELS 和 EDX）在忆阻器件上的异位和原位 TEM 测量的批判性讨论一章中有更详细的描述。

图 2b 显示了 DBMD 的典型电流密度与电压 ($J upright("-") V$) 磁滞曲线，该曲线是使用接地 Nb 电极测量的，同时电压施加到 Au 电极。从 HRS 到 LRS 的切换是逐渐发生的，即以模拟方式，通过向 Au 顶部电极施加正电压。通过向顶部电极施加负偏压即可切换回 HRS。不需要初始电铸，并且存在固有的电流顺应性。 HRS 和 LRS 都显示出依赖于面积的电流传输，如图 2c 所示，因为器件面积 A 和电阻 R 的乘积导致两种状态都是恒定值。电流密度的绝对值如图 2b 中的对数刻度所示，显示出高度的非线性和不对称性。对于纵横阵列中的密集器件集成，需要一个与每个忆阻元件串联的选择器器件或一个强大的内置非线性器件，以避免在寻址特定器件时出现寄生电流，即潜行路径问题\[65, 70\]。 DBMD 的内置类似二极管的特性允许交叉集成，而不需要额外的选择器设备 \[68\]。由 256 个 DBMD 组成的交叉阵列的照片如图 2d 所示。这里，器件位于金属化线的交叉点处。这样，每个顶部和底部接触垫连接阵列的一列中的顶部电极。每个左焊盘和右焊盘连接一行的底部电极。因此，仅需要 32 个接触垫即可对所有 256 个忆阻器件进行寻址。 Crossbar集成器件的$I upright("-") V$特性与参考器件类似，如图2e所示，其中黑线分别属于参考器件，红线属于Crossbar集成器件。此外，图 2f 显示了 DBMD 的保留时间。将设备从 $R_(o f f)$ (HRS) 设置为 $R_(o n)$ (LRS) 后，每 60 秒用幅度为 0.5 V、持续时间为 2 秒的电压脉冲记录一次电阻。以这种方式，执行电阻状态的非破坏性读出，并测量状态的弛豫。阻力在前 600 秒（黑色数据点）快速增加，而之后阻力变化明显不那么明显。一天后仍然存在超过一个数量级的 $R_(o n) \/ R_(o f f)$ 比率。这种行为可以通过将实验数据拟合到 $tilde.op t^beta$ 幂律（红线）\[61\] 来定量描述。在前 600 秒内，松弛可以用 $tilde.op t^0.65$ 来描述，而之后，$tilde.op t^0.18$ 成立。两种不同的幂律在不同的时间间隔中占主导地位，这表明不同的物理过程可能负责忆阻切换，例如，陷阱的充电和离子在更快和更慢时间尺度上的运动分别。图2f还显示，Al$""_2$O$""_3$显着影响保留时间。灰色方块显示在没有氧化铝的器件上的相同测量结果。这些器件的保留特性显示，在前 700 秒内电阻没有增加，但随后根据 $tilde.op t^2.3$ 幂律拟合，电阻急剧增加。因此，Al$""_2$O$""_3$ 确实显着增加了保留时间。此外，由于 Nb$""_(upright("x"))$O$""_(upright("y"))$ 内的氧离子数量有限，并且两种氧化物之间没有氧交换，氧化铝作为氧的扩散势垒 \[54, 56, 57\] 也被认为会导致自限性转换行为。

DBMD 的保留时间不允许将这些设备用于经典存储器应用，而是用于神经形态电路 \[11\]。利用交叉集成 DBMD 作为硬件突触的生物启发视觉模式学习已经得到证实 \[68\]。这在“具有基于氧化还原的忆阻器件的神经形态电路”一章中有详细解释。然而，DBMD 的缺点是上面提到的基于接口的设备的缺点 \[41\]。在这方面，由于高电阻，即使在微米尺度上，可扩展性也具有挑战性。对于馈电尺寸为 10 $mu upright("m")$ 的二次器件，0.5 V 典型读出电压的 HRS 电流在 pA 范围内。因此，为了将器件缩小到纳米级，电阻必须按数量级进行调整。另一方面，低功率应用需要高欧姆器件。因此，必须调整电阻，使电流足够高以适合电子电路，但又足够低以考虑能源效率。第 1 节给出了工程器件性能的策略。 4. 此外，与CMOS技术的兼容性对于开发集成电路至关重要。虽然 Al_2O_3 是 CMOS 技术中众所周知的电介质，但所需化学计量的 Nb$""_(upright("x"))$O$""_(upright("y"))$ 集成到最先进的生产线可能更具挑战性。此外，在 CMOS 制造中不需要金。此外，还必须考虑其他制造步骤（例如，后端工艺中的回火\[71\]）的影响。将忆阻器件集成到 130 nm CMOS 基准技术一章中介绍了忆阻器件的 CMOS 集成。然而，如果不可能进行 CMOS 集成，则可以在其他生产线中直接在 CMOS 处理的基板上制造器件 \[72, 73\]。

在描述了器件性能（包括所引入的 DBMD 的优点和缺点）之后，下面将更详细地解释电流传输和忆阻开关的模型。图 3a 显示了模拟 $I upright("-") V$ 特性的等效电路 \[55, 66\]。这里，Au/Nb$""_(upright("x"))$O$""_(upright("y"))$ 接口被建模为肖特基二极管 $D_s$，Nb$""_(upright("x"))$O$""_(upright("y"))$ 被建模为电阻器 $R_(N b O)$ 和电阻器的并联电路电容器 $C_(N b O)$，Al$""_2$O$""_3$ 层被建模为压控电流源 $I_t$，模拟与电容器 $C_(A l O)$ 并联的弹性隧道。描述忆阻状态 x 的变量表示 Nb$""_(upright("x"))$O$""_(upright("y"))$ 内的平均离子位置。更准确地说，采用热电子发射理论来模拟肖特基二极管\[74, 75\]。根据该理论，由于施加的电场，电荷载流子具有足够的能量来穿过金属和半导体之间的势垒。对于施加的正向偏置 V，该电流可以通过以下公式计算

#eqblock("1", $I_S = I_R (e^(frac(q V, n k_B T)) - 1) \,$)

#figimg("3", [DBMD 模型 \[66\] a 等效电路 b 能带图示意图。], "/figures/ch03_fig03.png", width: 95.3%)

其中 q 是元素电荷，$k_B$ 是玻尔兹曼常数，T 是温度，n 是理想因子。如果$n > 1$，则表明与理想热电子发射理论的偏差。这种偏差可能是由例如穿过势垒的额外隧道（热电子场发射）、额外的界面态或势垒不均匀性引起的\[74, 75\]。反向电流 $I_R$ 由下式给出

#eqblock("2", $I_R = A^(*) A T^2 e^(- frac(Phi_B, k_B T)) .$)

其中，$A^(*)$ 是有效理查森常数，A 是器件面积，$Phi_B$ 是肖特基势垒高度。然而，对于反向偏压，如果表观势垒高度 $Phi_B$ 相当小于绝缘体的带隙，则反向电流会随着施加的负偏压而逐渐减小。这可以描述为

#eqblock("3", $I_(R \, V < 0) = - A^(*) A T^2 e^(- frac(Phi_B, k_B T)) e^(- frac(alpha_r sqrt(lr(|V|)), k_B T)) .$)

器件相关参数 $alpha_r$ 用于拟合实验观察到的反向电压依赖性。正如\[55\]中所述，肖特基二极管在电压低于 0.5 V (LRS) 和 1.0 V (HRS) 时主导电流传输。对于正向状态中的较高电压，即 Au 电极上较高的正电压，Al$""_2$O$""_3$ 隧道势垒变得相关并充当内在电流顺应性。隧道电流可以通过 Simmons 方程建模 \[76\]

#eqblock("4", $I_(t u n) = frac(K A, d_(t o x) ""^2) [x_1 ""^2 e^((- alpha d_(t o x) x_1)) - x_2 ""^2 e^((- alpha d_(t o x) x_2))] .$)

在等式中。 4 成立 $x 1 = sqrt(Phi - e V_I \/ 2)$ 和 $x 2 = sqrt(Phi + e V_I \/ 2)$。这里，$Phi$ 是隧道势垒高度，$V_I$ 是隧道势垒两端产生的电压。此外，A是器件面积，K是常数值，$d_(t o x)$是势垒厚度，$alpha = 2 sqrt(2 m) \/ ℏ$（m：自由电子质量；$ℏ$：普朗克常数除以$2 pi$）。

如图3a所示，肖特基势垒高度$Phi_B$、有效隧道势垒宽度$d_(e f f)$（对应于方程4中的$d_(t o x)$）以及Nb$""_(upright("x"))$O$""_(upright("y"))$的电阻$R_(N b O)$ 取决于状态变量 x，即平均离子位置。因此，Nb$""_(upright("x"))$O$""_(upright("y"))$内氧离子的重新分布导致肖特基势垒和隧道势垒的界面特性发生变化，而Nb$""_(upright("x"))$O$""_(upright("y"))$的电阻仅受到轻微影响\[55\]。有关施加偏压下 x 的演化以及对界面特性影响的详细信息，请参阅 \[55, 66\]。该模型由 Dirkmann 等人改编。 \[67\].此处，包含肖特基二极管和隧道势垒的集总元件电路模型始终与离子传输的 3D 动力学蒙特卡罗模型耦合。模拟结果表明，Nb$""_(upright("x"))$O$""_(upright("y"))$ 内带电氧离子的漂移可以解释电阻开关行为。这样，肖特基势垒高度从 0.90 eV 降低到 0.83 eV，理想因子从 4.0 降低到 3.4，有效隧道势垒厚度从 1.3 nm 降低到 1.2 nm，从而解释了超过一个数量级的 $R_(o n) \/ R_(o f f)$ 比率。该模型还涵盖了保留行为。此外，仿真表明，在反向偏压和低正向偏压下，整个施加电压会在肖特基势垒上下降，而隧道势垒则负责较高正向偏压下的内置电流顺应性。该模型还在银基丝状忆阻器件的建模和仿真一章中进行了更详细的描述。图 3b 给出了 HRS 和 LRS 的能带图草图，显示了从 HRS 切换到 LRS 时肖特基势垒高度和隧道势垒宽度的减小\[66\]。

#figimg("4", [基于界面的 TiN/TiO$""_(upright("x"))$/HfO$""_(upright("x"))$/Au 器件。典型的 $lr(|I|) upright("-") V$ 磁滞曲线。 b 材料堆叠示意图以及指示的切换模型。红色和蓝色球体分别表示移动的氧离子和固定的氧空位。 c 等效电路 d 基于接口的设备（红色）和丝状设备（蓝色）的保留。], "/figures/ch03_fig04.png", width: 71.3%)

现在讨论另一种基于夹在 Au 顶部电极和 TiN 底部电极之间的氧化物双层 HfO$""_2$/TiO$""_(upright("x"))$ 的器件\[44\]。除 Au 之外的所有使用材料均已集成到 CMOS 生产线中 \[77\]。面积为 100 $mu upright(" m")^2$ 的器件的典型 $I upright("-") V$ 特性如图 4a 中灰点所示。据报道，切换机制与 DBMD 类似。 Au 和 HfO$""_2$ 之间形成肖特基势垒。 HfO$""_2$ 内的移动氧离子会导致电阻切换，如图 4b、c 所示。然而，对于DBMD，电子陷阱的充电和放电不能作为切换的原因被忽略\[44\]。 $I upright("-") V$ 特性在质量上与 DBMD 相似。因此，存在针对超过特定阈值的电压的逐渐且电铸自由切换以及导致类似二极管行为的高非线性度。然而，一个区别是，开关时使用 10 $mu upright(" A")$ 的电流顺应性，以防止电介质击穿。此外，切换窗口，即HRS和LRS之间的差异，随着器件面积的增加而减小。这导致 HRS 显示出与区域相关的电流传输，而 LRS 似乎与区域无关。然而，正如\[44\]中详细描述的那样，氧离子的漂移速度被建模为与面积相关，这导致增加器件面积时开关次数减少，从而导致$R dot.op A$减少。保留时间可以用幂律函数 $tilde.op t^0.3$ 拟合，如图 4d 中的红点所示。

这些器件是通过直流磁控管溅射所有材料而生产的，无需破坏真空，并在用热 SiO$""_2$ 钝化的 100 mm Si 晶圆上进行后续标准光学光刻和磨边步骤。 100 至 2500 $mu upright(" m")^2$ 之间的器件面积均在同一晶圆上制造。这种材料系统的一个明显优点是 HfO$""_2$ 的化学计量可以在溅射过程中轻松调整。 HfO$""_1.98$（出于简单原因在本章中被命名为 HfO$""_2$）会带来所描述的器件性能，而 HfO$""_1.8$ 会带来基于丝状的开关，这在 Sects 中有所介绍。 3 and 4.2.

图 4c 所示的器件模型包含在 Au 和 HfO$""_2$ 之间形成的肖特基二极管，该二极管由热电子发射理论描述（参见方程 1-3）。氧化物均由并联 RC 电路建模。 \[44\]中详细描述的模型很好地再现了 $I upright("-") V$ 特性，如图 4a 中红色实线所示。在这里，通过考虑氧离子运动作为切换机制，电阻切换的主导因素是肖特基势垒高度从 0.71 eV 降低到 0.61 eV，理想因子从 3.9 增加到 4.45。该模型还涵盖了随着 A 的增加而减少的 $R dot.op A$。

#h2([3　基于丝的设备])

许多基于过渡金属氧化物的忆阻器件表现出与丝状 VCM 相关的电阻开关\[23, 32, 78\]。 VCM 是由过渡金属氧化物中场辅助氧离子相关缺陷的迁移触发的。与氧离子相关的缺陷通常是比过渡金属阳离子更容易移动的氧空位\[79\]。阳离子亚晶格的氧空位迁移和价态变化通常以氧化物局部区域中导电丝的形成和溶解的形式出现，从而导致丝状开关。

电阻切换通常是在丝状器件的初始电成型步骤之后观察到的\[79\]。通过电铸产生带双正电的氧空位（$V_0^(+ +)$），并且$V_0^(+ +)$在施加的电场下发生迁移。如果 $V_0^(+ +)$ 彼此接近，则单一带电状态 ($V_0^(+)$) 变得更有利。 $V_0^(+)$ 簇排列成丝状结构，其中 $V_0^(+)$ 的扩散能垒明显高于 $V_0^(+ +)$ \[80\]。局部导电丝导致局部电阻率和整体器件电阻的可逆变化\[81\]。位于灯丝中的空位具有高扩散能垒。因此，丝状装置通常表现出长期保留特性。

对于丝状忆阻器件，双层金属氧化物器件通常由氧空位存储层和固态电解质层组成\[82\]。在施加的电场下，氧空位从储层注入固态电解质。氧空位在电解质层中形成局部导电丝，从而降低了整体电阻。如果电解质层在接触金属电极的界面处建立类肖特基势垒，则导电丝会导致势垒高度降低，从而降低整体器件电阻\[50\]。丝状器件可以通过电阻面积积来识别\[83\]。导通状态 (LRS) 下的电阻与电极面积大小无关，因为导电丝是以局部形式创建的。

丝状 RRAM 器件的优点是多方面的。这些器件可以表现出高耐用性、高保留时间、快速开关速度（高达 ns 范围）以及 nm 范围内的出色可扩展性 \[38, 39, 40, 41, 42\]。此外，它们已经集成到 CMOS 技术中，允许将传统电子电路与 RRAM 器件组合在同一芯片上 \[77, 84, 85, 86, 87\]，甚至已经展示了 3D 集成 \[84, 88, 89\]。缺点是需要初始电铸步骤和切换电流顺应性，需要选择器器件将它们集成到存储器阵列中，切换过程明显的固有随机性，可实现的电阻状态数量有限，以及相当低的电阻\[38, 39, 40, 41, 42, 65, 70\]。然而，双层金属氧化物概念最近引起了人们的关注，以解决丝状器件中固有的随机性问题\[57\]。此外，随机性可以用于某些任务\[90, 91\]。此外，尽管大多数 RRAM 器件只能在两种电阻状态（二进制器件）之间切换，但多电平器件已经有报道。对于这种多状态操作，通常需要用于切换到 LRS 的可变电流顺应性和用于切换到 HRS 的可变开关电压 \[45, 52, 92, 93, 94\]，或者可以使用可变脉冲宽度 \[45\]。然而，也有报道显示具有相同脉冲的逐渐切换的装置\[56, 95\]。此外，据报道，更复杂的编程算法可以达到特定的电阻状态\[57, 85, 87, 88, 94, 96, 97\]。

在本节中，主要介绍 TiO$""_(upright("x"))$-HfO$""_(upright("x"))$ 双层氧化物器件作为基于丝状的 VCM 忆阻器件的示例\[44\]。使用 TiO$""_(upright("x"))$-HfO$""_(upright("x"))$ 双层氧化物器件，显示了丝状器件的典型电气特性。

TiO$""_(upright("x"))$-HfO$""_(upright("x"))$忆阻器件由 TiN(50 nm) 作为底部电极、TiO$""_(upright("x"))$(30 nm)/$upright("HfO")_(upright("x"))$(2-8 nm) 金属氧化物双层和Au(50 nm) 作为顶部电极。该器件在 4 英寸晶圆上制造，具有 6 种不同的有源区域尺寸，HfO$""_(upright("x"))$ 层的厚度梯度从 2 nm 到 8 nm。这种 4 英寸晶圆制造工艺能够排除晶圆间的差异，并研究 HfO$""_(upright("x"))$ 的面积尺寸和厚度对忆阻器件电性能的影响。

在图5中，TiO$""_(upright("x"))$/HfO$""_(upright("x"))$双层忆阻器件显示出典型的丝状器件的$I upright("-") V$曲线。首先，需要通过电铸步骤来启动 TiO$""_(upright("x"))$/HfO$""_(upright("x"))$ 忆阻器件中的电阻切换。电铸过程的特点是在比设置/重置电压更高的电压（2.3 V）下电流突然跳跃。然而，电铸产生的高电压可能会使忆阻器件难以集成到 CMOS 电路中。克服这个问题的策略已经被报道过 \[45, 98, 99\] 并在第 2 节中得到解决。 4.2.

电铸周期结束后，在 TiO$""_(upright("x"))$/HfO$""_(upright("x"))$ 忆阻器件中观察到电阻切换。对于 SET 过程，切换需要 5 mA 的外部电流合规性，而 RESET 则表现出无合规性行为。观察到双极开关特性，并且开关电压的幅度是对称的，SET 和 RESET 分别为 -0.7 V 和 0.7 V。 TiO$""_(upright("x"))$/HfO$""_(upright("x"))$ 器件具有逐渐的开关特性，而典型的丝状器件则表现出突然的 SET 过程。 SET 期间突变的起源与电流增加和焦耳热之间的正反馈有关\[100\]。为了实现逐步切换行为，提出了层堆栈修改\[100\]和多层堆栈方法\[51\]。例如，在多层堆栈概念中，可以利用 TiO$""_(upright("x"))$/HfO$""_(upright("x"))$ 双层氧化物，其中 TiO$""_(upright("x"))$ 作为氧空位的储存库并稳定开关过程\[57\]。逐步切换可以促进设备操作期间的一致性。此外，SET 和 RESET 期间的逐渐电阻转变有利于模拟计算应用\[101\]。

#figimg("5", [通过直流电压扫描测量获得的 $I upright("-") V$ 曲线显示丝状 TiO$""_(upright("x"))$/HfO$""_(upright("x"))$ 器件中的 RS 和电成型], "/figures/ch03_fig05.png", width: 95.3%)

#figimg("6", [a 一串 20 个设置电压脉冲和随后的 20 个复位电压脉冲。观察到从 SET 到 RESET 的非线性转变。 b 电阻变化的线性趋势取决于开关脉冲电压的幅度。 c SET 中的多状态和 d RESET 中的多状态是由开关电压的调整幅度产生的。], "/figures/ch03_fig06.png", width: 95.3%)

逐渐切换通常与模拟行为有关。可以使用脉冲测量来研究模拟行为，将一系列电压脉冲施加到忆阻器件。图 6a 显示了 TiO$""_(upright("x"))$/HfO$""_(upright("x"))$ 器件在脉冲测量中的开关行为。为了进行测量，先施加 20 个 SET 电压脉冲，然后施加 20 个 RESET 电压脉冲，同时在每个开关脉冲之后施加读取脉冲以读取器件的电阻。 TiO$""_(upright("x"))$/HfO$""_(upright("x"))$器件显示出从SET到RESET的非线性过渡，如图6a所示。然而，电阻变化的幅度受到图6c、d中所施加的开关电压脉冲的幅度的影响。通过施加不同幅度的开关电压脉冲来观察脉冲幅度的影响，每个脉冲后面跟着 200 个读取脉冲。此外，从图6c、d中提取电阻的中值，并计算在每个开关电压幅度下相对于初始状态的电阻变化。图 6b 中的 SET 和 RESET 操作之间的电阻变化显示出对称性。对称和模拟电阻开关对于神经形态计算来说是理想的，因为这使得忆阻器件的编程更加高效\[102\]。

丝状装置的另一个指标是保持性能。在图4d中，将TiO$""_(upright("x"))$/HfO$""_(upright("x"))$器件的保留性能与第4节中描述的界面型器件进行了比较。 2. 界面型器件具有相同的材料配置，但 HfO$""_(upright("x"))$ 层中的氧空位较少 ($x = 1.98$)。由于丝内空位的高扩散势垒，丝状型器件比界面型器件显示出更长的保留时间。这已经通过将保留测量拟合到第 4 节中引入的 $tilde.op t^beta$ 幂律 \[61\] 来定量地显示。 2，与基于接口的设备的 $beta = 0.02$ 相比，导致 $beta = 0.3$。因此，在丝状装置中，电阻的松弛进行得较慢几个数量级。

#h2([4　忆阻器件的工程$I upright("-") V$特性])

调整忆阻器件的电气参数的可能性允许设计器件性能以满足特定应用的要求\[45, 49\]。可以设计开关电压、形成电压、HRS、LRS、开关动态或电阻状态数量等参数。典型的策略是通过调整氧空位或离子的化学计量或密度\[44, 45, 47, 48, 49\]、掺杂额外的阳离子\[94\]或使用不同的氧化物相\[91, 94\]来定制开关氧化物本身。此外，添加额外的氧化层来影响氧交换\[55, 56, 57\]或局部温度分布\[51\]可以影响忆阻行为。开关氧化物厚度 \[44, 71\] 或器件面积 \[44, 55\] 等几何参数也会影响 $I upright("-") V$ 特性。昆虫。 4.1，定制第 4 节中介绍的基于接口的设备的策略。描述了2个。这包括对 DBMD 溅射沉积过程中的工艺等离子体进行彻底分析。 4.2 节涉及定制第 4 节中所示的基于灯丝的器件的工程方法。 3.

章节中描述的设备。图2是通过磁控溅射制造的\[103, 104\]。薄膜沉积条件，如压力、气体成分、磁场结构和强度、放电幅度和形式以及基底位置和方向，强烈影响电学和光学材料特性\[105, 106, 107, 108, 109\]。在这方面，气体流速和由此产生的压力显着影响粒子能量，从而影响沉积薄膜的结构和密度\[106, 107\]。此外，气体成分影响气相和表面（靶材、基材）的化学反应，例如影响化学计量。此外，基板相对于溅射靶的位置和方向会影响薄膜特性，因为等离子体环境中的粒子通量和电势可能由于所涉及的磁场的结构和强度而表现出强烈的空间不均匀性\[105, 107, 108, 109\]。在电负性气体（如 $upright(O^2)$）中进行反应溅射沉积期间的另一个关键参数是带负电离子的密度。如果目标表面完全中毒，则会形成负氧离子，并通过电场加速朝向基材。由于高动能，这可能会导致沉积材料中的缺陷或应力\[105, 110\]。这些离子的径向分布、能量和撞击角度取决于目标的侵蚀（即目标几何形状）和放电电压。研究表明，由于带负电的氧离子的影响，靶材的侵蚀状态可能与氧化物的电阻率相关\[105, 111\]。侵蚀几乎仅发生在由磁场确定的环形区域（称为跑道）中。

#figimg("7", [100 mm 晶圆上不同位置处的 DBMD 的电气特性：a 使用 1.6 V 测量的电阻图。 b 器件电阻取决于正偏压（黑点）和负偏压（红色方块）的径向位置。 c–f) 不同径向位置 1 至 4 处的典型 $lr(|J|) upright("-") V$ 曲线（−25 mm、$+$5 mm、$+$30 mm 和 $+$35 mm）。], "/figures/ch03_fig07.png", width: 90.6%)

为了将等离子体特性与 DBMD 的电特性相关联，在 Nb 靶下方的不同位置测量了 Nb$""_(upright("x"))$O$""_(upright("y"))$ 沉积过程的几个等离子体参数，因为 $I upright("-") V$ 特性在 100 mm 晶圆上的不同位置有所不同 \[49\]。图 7 显示了整个晶圆上器件与器件之间的差异。图 7a 包含在 1.6 V 读出电压、1 mm 空间分辨率下测得的电阻图，显示出圆形对称性。这里测量了 5336 个面积为 400 $mu upright(m^2)$ 的设备。图 7b 描绘了正偏压（黑点）和负偏压（红色方块）的电阻对径向位置的依赖性。因此，每个位置最多十个设备的电阻被平均。有缺陷的设备（短路或未正确连接到接线）和测试结构\[图 7a 中的灰色方块\]未用于求平均值。在半径约为 25 mm 的晶圆内部区域中，观察到电流整流，并且器件表现出如第 2 节中所述的忆阻行为。 2. 然而，不仅电阻随位置变化，开关窗口也随位置变化，通过比较图 7c 和 d 可以看出。图 7a 中的黄色环从距中心约 30 mm 处开始，包含电阻相对较高的器件。 $I upright("-") V$ 特性与中心的功能器件显着不同\[图 1\]。 7e\]。没有观察到任何整流和滞后现象。这里是目标的赛道所在。在图 7a 的外部红色区域中，电阻相当低，与内部区域的电阻相当。然而，没有明显的整流和滞后现象\[图2\]。 7f\]。应该注意的是，图 7e、f 中描绘了具有较低电压的 $I upright("-") V$ 曲线，因为器件在这些位置处会因较高电压而遭受介电击穿。

#figimg("8", [等离子体参数取决于径向位置。 a 能量通量 b 电子温度，c 探针的浮动电位 d 等离子体电位 e 正离子电流。在 a-e 中，描绘了通过每个位置的两次测量（中心位置为三个）确定的平均值和标准差（带有误差条的方块）。实线和虚线显示平均值的拟合。目标与探头距离为 60 mm 和 80 mm 时获得的结果分别以红色（正方形/实线）和蓝色（正方形/虚线）显示。], "/figures/ch03_fig08.png", width: 90.7%)

如上所述，位于 100 mm 晶圆上不同位置的器件表现出显着不同的 $I upright("-") V$ 特性，即使它们是在同一个工艺中生产的。因此，DBMD 非常适合将等离子体工艺参数与材料特性以及最终与电特性相关联\[49\]。总体目标是首先了解几个等离子体参数对电性能的影响，其次利用这些发现开发一种工艺来制造针对特定应用定制的等离子体工程设备。因此，用探针记录等离子体参数，该探针由传感器铜板（直径 11 mm）组成，传感器铜板背面连接到用于温度测量的热电偶（40 $mu$V/K）和铜偏置线 \[109\]。这被用作无源热探头（PTP）\[109, 112\]和朗缪尔探头（LP）\[113, 114\]。 PTP 用于测量样品位置的能量平衡。能量通量主要由撞击粒子、表面反应、入射辐射和损失过程（例如通过周围气体的热传导和对流以及发射的辐射）来控制\[106\]。因此，能量平衡取决于上述工艺参数，对薄膜性能具有至关重要的影响\[106, 107, 115\]。 Nb$""_(upright("x"))$O$""_(upright("y"))$在不同位置沉积过程中的能量平衡如图8a所示。另一方面，对于 LP，需要额外的工艺参数，例如电子温度 $T_e$ \[图 1\]。 8b\]，探针的浮动电位$Phi_(f l)$ \[图8b\] 8c\]，等离子体电势$Phi_(p l)$ \[图8c\] 8d\]，以及带正电的离子到探针的电流密度$j_(i o n)$ \[图8d\]。 \[8e\] 通过向偏置线施加电压扫描并评估测得的电流 \[116, 117\] 来测量。虽然能量通量和 $j_(i o n)$ 显示出高斯分布，正如不平衡磁控管所预期的那样，最大值位于中心，但其他参数显示出对位置的更复杂的依赖性。特别是，$T_e$ 和 $Phi_(p l)$ 在赛道位置处具有局部最大值，而 $Phi_(f l)$ 在赛道位置处具有约 10 倍的局部最小值。距中心 20 mm 处，器件显示出最大的开关窗口和最低的正偏压电阻以及明显的整流\[比较图 7a-d\]。因此，预计能量平衡的影响与其他等离子体参数和带负电的氧离子的分布叠加，以获得具有 DBMD 中忆阻切换所需特性（例如，氧化态和缺陷浓度）的 Nb$""_(upright("x"))$O$""_(upright("y"))$ 薄膜。通过使用多频电容耦合等离子体 (MFCCP) 进行溅射沉积，这些知识可以潜在地用于工程器件性能。 MFCCP 允许在溅射过程中相互独立地控制离子能量和离子通量，因此有助于控制不同的工艺参数 \[118, 119\]。

为了显示等离子体参数对 Nb$""_(upright("x"))$O$""_(upright("y"))$ 化学计量的影响，在两种不同的设备上进行了 TEM/EELS 测量，一种位于 5 mm 的径向位置（显示忆阻行为），另一种位于 -30 mm 的径向位置（显示相对较高的电阻且无切换）\[49\]。而功能器件的Nb$""_(upright("x"))$O$""_(upright("y"))$处于$upright("Nb")_(upright("2")) upright("O")_(upright("5"))$和$upright("Nb")_("") upright("O")_(upright("2"))$，如\[69\]之前所示，来自非功能器件的 Nb$""_(upright("x"))$O$""_(upright("y"))$ 显示出明显较少的掺入氧，并且不能分配给已知的铌氧化态之一（即， $upright("Nb")_(upright("2")) upright("O")_(upright("5"))$、$upright("Nb")_("") upright("O")_(upright("2"))$ 或 $upright("Nb")_("") upright("O")_("")$)。此外，两个位置之间的薄膜厚度仅变化 0.1 nm，因此在 TEM 测量的标准偏差内。薄膜厚度的偏差并不能解释 $I upright("-") V$ 特性的显着偏差，因为如果具有两种厚度的器件位于晶圆的中心内，则它们会导致忆阻开关器件。因此，$I upright("-") V$特性的偏差主要归因于氧化铌的化学和电子特性，而几何特性不太重要。这确实可以与等离子体工艺参数相关。此外，第 4 节中介绍的动力学蒙特卡罗模拟\[67\]。 2 被扩展以显示移动带电缺陷的浓度对切换窗口的影响\[49\]。结果如图 9a 所示。特别是，结果表明，缺陷浓度 $n_d$ 从 $2 dot.op 10^20 upright("cm")^(- 3)$ 增加到 $8 dot.op 10^20 upright("cm")^(- 3)$ 将 0.5 V 时的开关窗口从约 1 倍增加。 3 的约因数。 $4 dot.op 10^5$。因此，将缺陷浓度增加 4 倍确实会导致开关窗口增加 5 个数量级。模拟显示，增加基于界面的 HfO$""_(upright("x"))$/TiO$""_(upright("x"))$ 器件中的离子浓度也会导致更大的开关窗口 \[44\]。此外，如图9b所示，可以观察到磁滞回线的电压范围也随着离子浓度的变化而变化，并且与DBMD模型中一样，反向电流也受到更大的影响。

#figimg("9", [建模滞后曲线取决于移动缺陷浓度。 DBMD 的 $lr(|J|) upright("-") V$ 曲线。转载自 \[49\], F. Zahari et al., Journal of Vacuum Science & Technology B 37, 061203 (2019)\]，经 AIP Publishing 许可。 b 基于界面的 TiN/TiO$lr(|I|) upright("-") V$/HfO$""_(upright("x"))$/Au 器件的 $""_(upright("x"))$ 曲线。转载自 \[44\]（根据 CC BY 4.0 许可，https:\/\/creativecommons.org/licenses/by/4.0/）], "/figures/ch03_fig09.png", width: 72.8%)

#figimg("10", [通过调节 HfO$""_(upright("x"))$ 厚度来定制丝状 TiO$""_(upright("x"))$/HfO$""_(upright("x"))$ 器件中的电铸电压。], "/figures/ch03_fig10.png", width: 95.3%)

#figimg("11", [通过模拟确定氧空位浓度对开关滞后的影响。转载自 \[44\]（根据 CC BY 4.0 许可，https:\/\/creativecommons.org/licenses/by/4.0/）。 a 氧空位浓度和电阻切换行为。 b 切换窗口与氧空位浓度的关系], "/figures/ch03_fig11.png", width: 95.3%)

#figimg("12", [TiO$""_(upright("x"))$/HfO$""_(upright("x"))$ 器件变异性取决于活性面积和 HfO$""_(upright("x"))$ 厚度的乘积。], "/figures/ch03_fig12.png", width: 95.3%)

本节介绍设计丝状忆阻器件特性的方法，例如电成型、$I upright("-") V$非线性、保留和可变性。特别是 TiO$""_(upright("x"))$/HfO$""_(upright("x"))$ 忆阻器件的工程方法，在第 2 节中介绍。 3、进一步说明。

金属氧化物中氧空位的浓度是丝状开关行为的决定性参数之一\[43\]。在 TiO$""_(upright("x"))$/HfO$""_(upright("x"))$ 忆阻器件中，HfO$""_(upright("x"))$ 在 X 射线光电子能谱 (XPS) 测量中表现出 $x = 1.8$ 的亚化学计量特性。 HfO$""_(upright("x"))$层具有高效电铸和丝状开关的最佳环境\[43\]。在 TiO$""_(upright("x"))$/HfO$""_(upright("x"))$ 器件中，HfO$""_(upright("x"))$ 中的氧缺陷是通过使用楔形溅射方法刻意生长亚化学计量氧化膜来实现的。改变氧化物层中氧空位的另一种方法是插入除氧金属层\[120\]。如上所述，调整空位浓度是调整电开关参数（例如形成电压或开关电压）的常用方法\[45, 48, 98, 99\]。另一种调节形成电压的方法是调整金属氧化物层的厚度。在图10中，TiO$""_(upright("x"))$/HfO$""_(upright("x"))$器件中的电铸电压显示出对$upright("HfO")_(upright("x"))$厚度的依赖性。开关氧化层越厚，启动电阻开关所需的电压就越高。

除了影响形成电压和开关电压外，空位浓度还会影响开关磁滞。在图11a中，模拟结果显示了对TiO$""_(upright("x"))$/HfO$""_(upright("x"))$器件的影响。在 $2.5 dot.op 10^26$ m$""^(- 3)$ 处存在最佳氧空位浓度，其中 TiO$""_(upright("x"))$/HfO$""_(upright("x"))$ 器件在读出电压为 -0.1 V 时具有最大开关窗口，如图 11b 所示。模拟表明，由于氧扩散的阈值，该器件存在较高浓度的氧空位\[44\]。

细丝的形成和溶解是随机过程，这意味着丝状器件在切换过程中通常表现出很高的可变性。然而，缩小活动区域大小可以减少可变性\[120\]。此外，对 TiO$""_(upright("x"))$/HfO$""_(upright("x"))$ 丝状器件的研究表明，变化性可能受到氧化物层厚度和有源区域尺寸之间相关性的影响。如图 12 所示，存在氧化物厚度和有源区域尺寸的最佳组合以获得可靠的开关操作。

界面型和丝状型TiO$""_(upright("x"))$/HfO$""_(upright("x"))$器件保留时间的比较\[见图4d\]表明HfO$""_(upright("x"))$层中氧缺陷的改变可以控制保留性能。在这方面，许多研究提出了通过引入保留稳定层来改变氧缺陷来延长保留时间的方法\[54, 121\]。

#h2([参考文献])

#reflist(([Hickmott, T.W.: Low-frequency negative resistance in thin anodic oxide films. J. Appl. Phys. 33, 2669–2682 (1962)],
  [Argall, F.: Switching phenomena in titanium oxide thin films. Solid-State Electron. 11, 535–541 (1968)],
  [Dearnaley, G., Stoneham, A.M., Morgan, D.V.: Electrical phenomena in amorphous oxide films. Rep. Prog. Phys. 33, 1129–1191 (1970)],
  [Chua, L.: Memristor-the missing circuit element. IEEE Trans. Circuit Theory 18, 507–519 (1971)],
  [Strukov, D.B., Snider, G.S., Stewart, D.R., et al.: The missing memristor found. Nature 453, 80–83 (2008)],
  [Iniewski, K. (ed.): CMOS Processors and Memories. Springer Netherlands (2010). ISBN: 978-90-481-9215-1. https:\/\/doi.org/10.1007/978-90-481-9216-8],
  [Banerjee, W.: Challenges and applications of emerging nonvolatile memory devices. Electronics 9, 1029 (2020)],
  [Linares-Barranco, B., Serrano-Gotarredona, T., Camu-as-Mesa, L., et al.: On spike-timing-dependent-plasticity, memristive devices, and building a self-learning visual cortex. Front. Neurosci. 5, 26 (2011)],
  [Ranjan, R., Ponce, P.M., Hellweg, W.L., et al.: Integrated circuit with memristor emulator array and neuron circuits for biologically inspired neuromorphic pattern recognition. J. Circuit Syst. Comp. 26, 1750183 (2017)],
  [Hu, M., Graves Catherine, E., Li, C., et al.: Memristor-based analog computation and neural network classification with a dot product engine. Adv. Mater. 30, 1705914 (2018)],
  [Ziegler, M., Wenger, C., Chicca, E., et al.: Tutorial: concepts for closely mimicking biological learning with memristive devices: principles to emulate cellular forms of learning. J. Appl. Phys. 124, 152003 (2018)],
  [Wang, R., Yang, J.-Q., Mao, J.-Y., et al.: Recent advances of volatile memristors: devices, mechanisms, and applications. Adv. Intell. Syst. 2, 2000055 (2020)],
  [Spiga, S., Sebastian, A., Querlioz, D., et al.: Memristive Devices for Brain-Inspired Computing: From Materials, Devices, and Circuits to Applications - Computational Memory, Deep Learning, and Spiking Neural Networks. Woodhead Publishing (2020). ISBN: 978-0-08-102787-5],
  [Bian, H., Goh, Y.Y., Liu, Y., et al.: Stimuli-responsive memristive materials for artificial synapses and neuromorphic computing. Adv. Mater. 33, 2006469 (2021)],
  [Sun, K., Chen, J., Yan, X.: The future of memristors: materials engineering and neural networks. Adv. Funct. Mater. 31, 2006773 (2021)],
  [Kaspar, C., Ravoo, B.J., van der Wiel, W.G., et al.: The rise of intelligent matter. Nature 594, 345–355 (2021)],
  [Hebb, D.O.: The Organization of Behavior: A Neuropsychological Theory. Psychology Press, New York (2002). ISBN: 978-1-4106-1240-3. https:\/\/doi.org/10.4324/9781410612403],
  [Bi, G.-Q., Poo, M.-M.: Synaptic modifications in cultured hippocampal neurons: dependence on spike timing, synaptic strength, and postsynaptic cell type. J. Neurosci. 18, 10464–10472 (1998)],
  [Bliss, T.V.P., Lømo, T.: Long-lasting potentiation of synaptic transmission in the dentate area of the anaesthetized rabbit following stimulation of the perforant path. J. Physiol. 232, 331–356 (1973)],
  [Jo, S.H., Chang, T., Ebong, I., et al.: Nanoscale memristor device as synapse in neuromorphic systems. Nano Lett. 10, 1297–1301 (2010)],
  [Ohno, T., Hasegawa, T., Tsuruoka, T., et al.: Short-term plasticity and long-term potentiation mimicked in single inorganic synapses. Nat. Mater 10, 591–595 (2011)],
  [Winterfeld, H., Ziegler, M., Hanssen, H., et al.: Technology and electrical characterization of memflash cells for neuromorphic applications. J. Phys. D: Appl. Phys. 51, 324003 (2018)],
  [Ielmini, D., Waser, R. (eds.): Resistive Switching: From Fundamentals of Nanoionic Redox Processes to Memristive Device Applications. Wiley-VCH Verlag GmbH & Co., KGaA, Weinheim (2016). ISBN: 978-3- 527-33417-9],
  [Sawa, A.: Resistive switching in transition metal oxides. Mater. Today 11, 28–36 (2008)],
  [Waser, R., Dittmann, R., Menzel, S., et al.: Introduction to new memory paradigms: memristive phenomena and neuromorphic applications. Faraday Discuss. 213, 11–27 (2019)],
  [Wang, J., Zhuge, X., Zhuge, F.: Hybrid oxide brain-inspired neuromorphic devices for hardware implementation of artificial intelligence. Sci. Technol. Adv. Mater. 22, 326–344 (2021)],
  [Lanza, M., Waser, R., Ielmini, D., et al.: Standards for the characterization of endurance in resistive switching devices. ACS Nano 15, 17214–17231 (2021)],
  [Kawahara, T., Ito, K., Takemura, R., et al.: Spin-transfer torque RAM technology: review and prospect. Microelectron. Reliab. 52, 613–627 (2012)],
  [Garcia, V., Bibes, M.: Ferroelectric tunnel junctions for information storage and processing. Nat. Commun. 5, 4289 (2014)],
  [Burr, G.W., Brightsky, M.J., Sebastian, A., et al.: Recent progress in phase-change memory technology. IEEE J. Emerg. Sel. Top. Circuits Syst. 6, 146–162 (2016)],
  [Valov, I., Waser, R., Jameson, J.R., et al.: Electrochemical metallization memories-fundamentals, applications, prospects. Nanotechnology 22, 254003 (2011)],
  [Waser, R., Dittmann, R., Staikov, G., et al.: Redox-based resistive switching memories - nanoionic mechanisms, prospects, and challenges. Adv. Mater. 21, 2632–2663 (2009)],
  [Park, S., Jung, S., Siddik, M., et al.: Self-formed schottky barrier induced selector-less rram for cross-point memory applications. Physica status solidi (RRL) – Rapid Res. Lett. 6, 454–456 (2012)],
  [Hsu, C.-W., Wang, Y.-F., Wan, C.-C., et al.: Homogeneous barrier modulation of TaO x /TiO 2 bilayers for ultra-high endurance three-dimensional storage-class memory. Nanotechnology 25, 165202 (2014)],
  [Meyer, R., Schloss, L., Brewer, J., et al.: Oxide dual-layer memory element for scalable non-volatile cross-point memory technology. In: 2008 9th Annual Non-Volatile Memory Technology Symposium (NVMTS), pp. 1–5 (2008). https:\/\/doi.org/10.1109/NVMT.2008.4731194],
  [Govoreanu, B., Redolfi, A., Zhang, L., et al.: Vacancy-modulated conductive oxide resistive ram (vmco-rram): an area-scalable switching current, self-compliant, highly nonlinear and wide on/off-window resistive switching cell. In: 2013 IEEE International Electron Devices Meeting, pp. 10.2.1–10.2.4 (2013). https:\/\/doi.org/10.1109/IEDM.2013.6724599],
  [Baeumer, C., Heisig, T., Arndt, B., et al.: Spectroscopic elucidation of ionic motion processes in tunnel oxide-based memristive devices. Faraday Discuss. 213, 215–230 (2019)],
  [Burr, G.W., Shelby, R.M., Sebastian, A., et al.: Neuromorphic computing using non-volatile memory. Adv. Phys. X 2, 89–124 (2017)],
  [Ielmini, D., Wong, H.-S.P.: In-memory computing with resistive switching devices. Nat. Electron 1, 333–343 (2018)],
  [Sebastian, A., Le Gallo, M., Khaddam-Aljameh, R., et al.: Memory devices and applications for in-memory computing. Nat. Nanotechnol. 15, 529–544 (2020)],
  [Christensen, D.V., Dittmann, R., Linares-Barranco, B., et al.: 2022 Roadmap on Neuromorphic Computing and Engineering (2021). arXiv:2105.05956 \[cond-mat\]],
  [Wong, H.S.P., Lee, H.Y., Yu, S., et al.: Metal-oxide RRAM. Proc. IEEE 100, 1951–1970 (2012)],
  [McKenna, K.P.: Optimal stoichiometry for nucleation and growth of conductive filaments in HfO$""_x$. Modell. Simul. Mater. Sci. Eng. 22, 025001 (2014)],
  [Park, S., Klett, S., Ivanov, T., et al.: Engineering method for tailoring electrical characteristics in TiN/TiOx/ HfOx/Au bi-layer oxide memristive devices 3, 16 (2021)],
  [He, W., Sun, H., Zhou, Y., et al.: Customized binary and multi-level HfO 2–x -based memristors tuned by oxidation conditions. Sci. Rep. 7, 10070 (2017)],
  [Sokolov, A.S., Jeon, Y.-R., Kim, S., et al.: Influence of oxygen vacancies in ALD HfO2-x thin films on non-volatile resistive switching phenomena with a Ti/HfO2-x/Pt structure. Appl. Surf. Sci. 434, 822–830 (2018)],
  [Shibuya, K., Dittmann, R., Mi, S., et al.: Impact of defect distribution on resistive switching characteristics of Sr2TiO4 thin films. Adv. Mater. 22, 411–414 (2010)],
  [Skaja, K., Andrä, M., Rana, V., et al.: Reduction of the forming voltage through tailored oxygen non-stoichiometry in tantalum oxide ReRAM devices. Sci. Rep. 8, 10861 (2018)],
  [Zahari, F., Schlichting, F., Strobel, J., et al.: Correlation between sputter deposition parameters and I-V characteristics in double-barrier memristive devices. J. Vac. Sci. Technol. B 37, 061203 (2019)],
  [Asanuma, S., Akoh, H., Yamada, H., et al.: Relationship between resistive switching characteristics and band diagrams of Ti/Pr$""_(1 - x)$Ca$""_x$MnO$""_3$ junctions. Phys. Rev. B 80, 235113 (2009)],
  [Hardtdegen, A., Torre, C.L., Cüppers, F., et al.: Improved switching stability and the effect of an internal series resistor in HfO2/TiOxBilayer ReRAM cells. IEEE Trans. Electron Devices 65, 3229–3236 (2018)],
  [Yu, S., Wu, Y., Jeyasingh, R., et al.: An electronic synapse device based on metal oxide resistive switching memory for neuromorphic computation. IEEE Trans. Electron Devices 58, 2729–2737 (2011)],
  [Niu, G., Calka, P., Huang, P., et al.: Operando diagnostic detection of interfacial oxygen ‘breathing’ of resistive random access memory by bulk-sensitive hard x-ray photoelectron spectroscopy. Mater. Res. Lett. 7, 117–123 (2019)],
  [Baeumer, C., Schmitz, C., Ramadan, A.H.H., et al.: Spectromicroscopic insights for rational design of redox-based memristive devices. Nat. Commun. 6, 8610 (2015)],
  [Hansen, M., Ziegler, M., Kolberg, L., et al.: A double barrier memristive device. Sci. Rep. 5, 13753 (2015)],
  [Woo, J., Moon, K., Song, J., et al.: Improved synaptic behavior under identical pulses using AlOx/HfO2 bilayer RRAM array for neuromorphic systems. IEEE Electron Device Lett. 37, 994–997 (2016)],
  [Stathopoulos, S., Khiat, A., Trapatseli, M., et al.: Multibit memory operation of metal-oxide bi-layer memristors. Sci. Rep. 7, 17532 (2017)],
  [Sawa, A., Fujii, T., Kawasaki, M., et al.: Hysteretic current–voltage characteristics and resistance switching at a rectifying Ti/Pr0.7Ca0.3MnO3 interface. Appl. Phys. Lett. 85, 4073–4075 (2004)],
  [Seong, D.-J., Jo, M., Lee, D., et al.: HPHA effect on reversible resistive switching of Pt / Nb -doped SrTiO3 schottky junction for nonvolatile memory application. Electrochem. Solid-State Lett. 10, H168 (2007)],
  [Yoon, J.H., Song, S.J., Yoo, I.-H., et al.: Highly uniform, electroforming-free, and self-rectifying resistive memory in the Pt/Ta2O5/HfO2-x/TiN structure. Adv. Funct. Mater. 24, 5086–5095 (2014)],
  [Mikheev, E., Hoskins, B.D., Strukov, D.B., et al.: Resistive switching and its suppression in Pt/Nb:SrTiO3 junctions. Nat. Commun. 5, 3990 (2014)],
  [Kim, Y., Kwon, Y.J., Kwon, D.E., et al.: Nociceptive memristor. Adv. Mater. 30, 1704320 (2018)],
  [Choi, S., Kim, Y., Nguyen, T.V., et al.: Low-power self-rectifying memristive artificial neural network for near internet-of-things sensor computing. Adv. Electron. Mater. 7, 2100050 (2021)],
  [Luo, Q., Xu, X., Gong, T., et al.: 8-layers 3D vertical RRAM with excellent scalability towards storage class memory applications. In: 2017 IEEE International Electron Devices Meeting (IEDM), pp. 2.7.1–2.7.4 (2017). https:\/\/doi.org/10.1109/IEDM.2017.8268315],
  [Burr, G.W., Shenoy, R.S., Virwani, K., et al.: Access devices for 3D crosspoint memory. J. Vac. Sci. Technol. B 32, 040802 (2014)],
  [Hansen, M., Ziegler, M., Kohlstedt, H.: Double barrier memristive devices for neuromorphic computing. In: 2016 IEEE International Conference on Rebooting Computing (ICRC), pp. 1–8 (2016). https:\/\/doi.org/10.1109/ICRC.2016.7738713],
  [Dirkmann, S., Hansen, M., Ziegler, M., et al.: The role of ion transport phenomena in memristive double barrier devices. Sci. Rep. 6, srep35686 (2016)],
  [Hansen, M., Zahari, F., Kohlstedt, H., et al.: Unsupervised Hebbian learning experimentally realized with analogue memristive crossbar arrays. Sci. Rep. 8, 8914 (2018)],
  [Strobel, J., Hansen, M., Dirkmann, S., et al.: In depth nano spectroscopic analysis on homogeneously switching double barrier memristive devices. J. Appl. Phys. 121, 245307 (2017)],
  [Zidan, M.A., Fahmy, H.A.H., Hussain, M.M., et al.: Memristor-based memory: the sneak paths problem and solutions. Microelectron. J. 44, 176–183 (2013)],
  [Kim, H.-D., Crupi, F., Lukosius, M., et al.: Resistive switching characteristics of integrated polycrystalline hafnium oxide based one transistor and one resistor devices fabricated by atomic vapor deposition methods. J. Vac. Sci. Technol. B 33, 052204 (2015)],
  [Li, C., Hu, M., Li, Y., et al.: Analogue signal and image processing with large memristor crossbars. Nat. Electron 1, 52–59 (2018)],
  [Kiani, F., Yin, J., Wang, Z., et al.: A fully hardware-based memristive multilayer neural network. Sci. Adv. 7, eabj4801 (2021)],
  [Sze, S.M.: Physics of Semiconductor Devices, pp. 134–196. Wiley (2006). ISBN: 978-0-470-06832-8],
  [Tung, R.T.: The physics and chemistry of the schottky barrier height. Appl. Phys. Rev. 1, 011304 (2014)],
  [Simmons, J.G.: Generalized formula for the electric tunnel effect between similar electrodes separated by a thin insulating film. J. Appl. Phys. 34, 1793–1803 (1963)],
  [Walczyk, D., Walczyk, C., Schroeder, T., et al.: Resistive switching characteristics of CMOS embedded HfO2-based 1T1R Cells. In: Microelectronic Engineering. Proceedings of the 17th Biennial International Insulating Films on Semiconductor Conference 88, 1133–1135 (2011)],
  [Lim, E.W., Ismail, R.: Conduction mechanism of valence change resistive switching memory: a survey. Electronics 4, 586–613 (2015)],
  [Yang, J.J., Miao, F., Pickett, M.D., et al.: The mechanism of electroforming of metal oxide memristive switches. Nanotechnology 20, 215201 (2009)],
  [Duncan, D., Magyari-Köpe, B., Nishi, Y.: Filament-induced anisotropic oxygen vacancy diffusion and charge trapping effects in hafnium oxide RRAM. IEEE Electron Device Lett. 37, 400–403 (2016)],
  [Zidan, M.A., Chen, A., Indiveri, G., et al.: Memristive computing devices and applications. J. Electroceramics 39, 4–20 (2017)],
  [Xiong, W., Zhu, L.Q., Ye, C., et al.: Bilayered oxide-based cognitive memristor with brain-inspired learning activities. Adv. Electron. Mat. 5, 1900439 (2019)],
  [Bagdzevicius, S., Maas, K., Boudard, M., et al.: Interface-type resistive switching in perovskite materials. J. Electroceramics 39, 157–184 (2017)],
  [Chen, H.-Y., Yu, S., Gao, B., et al.: HfOx based vertical resistive random access memory for cost-effective 3D cross-point architecture without cell selector. In: 2012 International Electron Devices Meeting, pp. 20.7.1–20.7.4 (2012). https:\/\/doi.org/10.1109/IEDM.2012.6479083],
  [Mochida, R., Kouno, K., Hayata, Y., et al.: A 4M synapses integrated analog ReRAM based 66.5 TOPS/W neural-network processor with cell current controlled writing and flexible network architecture. In: 2018 IEEE Symposium on VLSI Technology, pp. 175–176 (2018). https:\/\/doi.org/10.1109/VLSIT.2018.8510676],
  [Valentian, A., Rummens, F., Vianello, E., et al.: Fully integrated spiking neural network with analog neurons and RRAM synapses. In 2019 IEEE International Electron Devices Meeting (IEDM), pp. 14.3.1–14.3.4 (2019). https:\/\/doi.org/10.1109/IEDM19573.2019.8993431],
  [Le, B.Q., Grossi, A., Vianello, E., et al.: Resistive RAM with multiple bits per cell: array-level demonstration of 3 bits per cell. IEEE Trans. Electron Devices 66, 641–646 (2019)],
  [Adam, G.C., Hoskins, B.D., Prezioso, M., et al.: 3-D memristor crossbars for analog and neuromorphic computing applications. IEEE Trans. Electron Devices 64, 312–318 (2017)],
  [Lin, P., Li, C., Wang, Z., et al.: Three-dimensional memristor circuits as complex neural networks. Nat. Electron. 3, 225–232 (2020)],
  [Suri, M., Bichler, O., Querlioz, D., et al.: CBRAM devices as binary synapses for low-power stochastic neuromorphic systems: auditory (Cochlea) and visual (Retina) cognitive processing applications. In: 2012 International Electron Devices Meeting, pp. 10.3.1–10.3.4 (2012). https:\/\/doi.org/10.1109/IEDM.2012.6479017],
  [Zahari, F., Pérez, E., Mahadevaiah, M.K., et al.: Analogue pattern recognition with stochastic switching binary CMOS-integrated memristive devices. Sci. Rep. 10, 14450 (2020)],
  [Wang, S.-Y., Huang, C.-W., Lee, D.-Y., et al.: Multilevel resistive switching in Ti/CuxO/Pt memory devices. J. Appl. Phys. 108, 114110 (2010)],
  [Wu, Y., Yu, S., Wong, H.-S. P., et al.: AlOx-based resistive switching device with gradual resistance modulation for neuromorphic device application. In: 2012 4th IEEE International Memory Workshop, pp. 1–4 (2012). https:\/\/doi.org/10.1109/IMW.2012.6213663],
  [Milo, V., Zambelli, C., Olivo, P., et al.: Multilevel HfO2-based RRAM devices for low-power neuromorphic networks. APL Mater. 7, 081120 (2019)],
  [Perez, E., Mahadevaiah, M.K., Perez-Bosch Quesada, E., et al.: In-depth characterization of switching dynamics in amorphous hfo2 memristive arrays for the implementation of synaptic updating rules. Jpn. J. Appl. Phys. (2022). https:\/\/doi.org/10.35848/1347-4065/ac6a3b],
  [Alibart, F., Gao, L., Hoskins, B.D., et al.: High precision tuning of state for memristive devices by adaptable variation-tolerant algorithm. Nanotechnology 23, 075201 (2012)],
  [Pérez, E., Pérez-Ávila, A.J., Romero-Zaliz, R., et al.: Optimization of multi-level operation in RRAM arrays for in-memory computing. Electronics 10, 1084 (2021)],
  [Bousoulas, P., Michelakaki, I., Skotadis, E., et al.: Low-power forming free TiO 2–x/HfO 2-y/TiO 2-x-trilayer RRAM devices exhibiting synaptic property characteristics. IEEE Trans. Electron Devices 64, 3151–3158 (2017)],
  [Milano, G., Raffone, F., Luebben, M., et al.: Water-mediated ionic migration in memristive nanowires with a tunable resistive switching mechanism. ACS Appl. Mater. Interfaces 12, 48773–48780 (2020)],
  [Cüppers, F., Menzel, S., Bengel, C., et al.: Exploiting the switching dynamics of HfO2-based ReRAM devices for reliable analog memristive behavior. APL Mater. 7, 091105 (2019)],
  [Tan, Z.J., Somjit, V., Toparli, C., et al.: Electronegative metal dopants improve switching consistency in Al2O3 resistive switching devices (2021). arXiv:2104.13301],
  [Wang, Z., Yin, M., Zhang, T., et al.: Engineering incremental resistive switching in TaO x based memristors for brain-inspired computing. Nanoscale 8, 14015–14022 (2016)],
  [Kelly, P.D., Arnell, R.D.: Magnetron Sputtering: A Review of Recent Developments and Applications (2000)],
  [Bräuer, G., Szyszka, B., Vergöhl, M., et al.: Magnetron sputtering – milestones of 30 years. In: Vacuum. Selected Papers from the Proceedings of The Tenth International Symposium on Sputtering and Plasma Processes (ISSP 2009), 8th–10th July 2009, Kanazawa, Japan 84, 1354–1359 (2010)],
  [Minami, T., Miyata, T., Yamamoto, T., et al.: Origin of electrical property distribution on the surface of ZnO: Al films prepared by magnetron sputtering. J. Vac. Sci. Technol. A 18, 1584–1589 (2000)],
  [Kersten, H., Deutsch, H., Steffen, H., et al.: The energy balance at substrate surfaces during plasma processing. Vacuum 63, 385–431 (2001)],
  [Bornholdt, S., Itagaki, N., Kuwahara, K., et al.: Characterization of the energy flux toward the substrate during magnetron sputter deposition of ZnO thin films. Plasma Sources Sci. Technol. 22, 025019 (2013)],
  [Haase, F., Lundin, D., Bornholdt, S., et al.: On the impact of electron temperature in magnetron sputtering benchmarked with energy flux measurements. Contrib. Plasma Phys. 55, 701–713 (2018)],
  [Gauter, S., Haase, F., Kersten, H.: Experimentally unraveling the energy flux originating from a DC magnetron sputtering source. Thin Solid Films 669, 8–18 (2019)],
  [Ellmer, K., Welzel, T.: Reactive magnetron sputtering of transparent conductive oxide thin films: role of energetic particle (Ion) bombardment. J. Mater. Res. 27, 765–779 (2012)],
  [Welzel, T., Ellmer, K.: The influence of the target age on laterally resolved ion distributions in reactive planar magnetron sputtering. Surface and coatings technology. PSE 2010 Special Issue 205, S294–S298 (2011)],
  [Thornton, J.A.: Substrate heating in cylindrical magnetron sputtering sources. Thin Solid Films 54, 23–31 (1978)],
  [Mott-Smith, H.M., Langmuir, I.: The theory of collectors in gaseous discharges. Phys. Rev. 28, 727–763 (1926)],
  [Cherrington, B.E.: The use of electrostatic probes for plasma diagnostics–a review. Plasma Chem. Plasma Process 2, 113–140 (1982)],
  [Kersten, H., Kroesen, G.M.W., Hippler, R.: On the energy influx to the substrate during sputter deposition of thin aluminium films. Thin Solid Films 332, 282–289 (1998)],
  [Piejak, R., Godyak, V., Alexandrovich, B., et al.: Surface temperature and thermal balance of probes immersed in high density plasma. Plasma Sources Sci. Technol. 7, 590–598 (1998)],
  [Piel, A.: Plasma Physics: An Introduction to Laboratory, Space, and Fusion Plasmas isbn: 978-3-642-43631-4. Springer, Berlin Heidelberg (2010)],
  [Heil, B.G., Czarnetzki, U., Brinkmann, R.P., et al.: On the possibility of making a geometrically symmetric RF-CCP discharge electrically asymmetric. J. Phys. D: Appl. Phys. 41, 165202 (2008)],
  [Bienholz, S., Bibinov, N., Awakowicz, P.: Multiple frequency capacitively coupled plasmas as a new technology for sputter processes. J. Phys. D: Appl. Phys. 46, 084010 (2013)],
  [Lee, J., Shin, J., Lee, D., et al.: Diode-less nano-scale ZrO x/HfO x RRAM device with excellent switching uniformity and reliability for high-density cross-point memory applications. In: 2010 International Electron Devices Meeting, pp. 19–5 (2010)],
  [Huang, H.-M., Wang, Z., Wang, T., et al.: Artificial neural networks based on memristive devices: from device to system. Adv. Intell. Syst. 2, 2000149 (2020)],))
