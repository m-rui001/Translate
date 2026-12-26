#import "../template.typ": *

= 第 12 章　神经回路中的鲁棒性

#align(center)[#set par(first-line-indent: 0pt, justify: false)
  #text(size: 9.8pt, style: "italic", fill: luma(70))[Jeffrey E. Arle、Longzhi Mei、Kristen W. Carlson]]

== 1　引言：稳定性、恢复力与“鲁棒性”

复杂的系统无处不在——从调度到交通、食物到气候、经济到生态、大脑和宇宙。复杂系统通常具有许多元素、这些元素的多种互连模式，并且通常表现出对初始条件的敏感性。复杂系统本质上通常是不可预测的并且可能高度不稳定。

然而，大多数高度连接的复杂系统实际上相当稳定，并且能够抵抗参数微小变化的干扰\[1\]。这是一个源自伯纳德和坎农（稳态）的概念，现在是理论生物学中“鲁棒性”的中心假设\[2,3,4,5\]。Demongeot 和 Demetrius \[6\] 的更现代的评论捕捉了鲁棒性、熵和复杂性概念之间的关系：

稳定性的特征是衡量扰动初始条件或默认参数如何导致永久偏离基线行为与返回初始条件（例如吸引力盆地）的趋势\[7,8,9\]。生物鲁棒性是指系统从扰乱其自然健康平衡进入其参数空间的有害区域中恢复的能力\[7,10,11,12,13\]。非线性动力系统理论中的数学分析为鲁棒性理论提供了理论基础\[14,15,16\]。自从控制理论出现以来，工程师们一直强调负反馈作为一种恢复机制\[17,18,19,20\]。需要在许多生物系统层面进行更多的实证工作，将理论与实践结合起来\[13,21,22,23,24,25,26\]。

在实际方面，举例来说，医学和神经科学文献中有许多例子，其中阈值、神经元数量、突触、位置、分支、电导率、电容、阻抗、时变动力学等不准确、不已知，甚至在不同出版物中都不同。通常，敏感性分析对于理解潜在的动态至关重要，系统必须补偿敏感性以保持稳定性和鲁棒性\[27\]。在这方面，神经回路系统的复杂性可以补偿参数准确性中的大误差线\[28,29,30,31\]。

出于实践和理论的兴趣，我们试图使用蒙特卡罗模拟来检查神经回路参数空间的稳定性和鲁棒性与复杂性。

== 2　方法

=== 2.1　多个系统级别粒度的节点参数

使用通用神经回路模拟（UNCuS）软件\[32,33,34\]，我们为由不同数量的群体、组和细胞（神经元）数量组成的样本空间指定了十个神经元参数的子集。为了对组合参数空间进行全局采样，我们使用了蒙特卡罗方法（表 1）\[27\]。在大约 5 x 10 #super[11] 参数配置的空间中，我们采样了 5 x 10 #super[3] 组合。UNCuS 和蒙特卡洛抽样程序由我们用 C++（微软，美国华盛顿州雷德蒙德）和 Java（Oracle 公司，美国加利福尼亚州雷德伍德城）编写。UNCuS 专门设计用于对大型和小型电路执行计算高效的神经回路模拟。该程序集成了离子通道电导和树突树发射电流的底层系统级别的基本行为，并且在当前规模的项目中可以很好地扩展\[32, 35\]。

#tab("1", [神经回路拓扑在模型中的多个系统粒度级别上改变节点总数（数量）], [
  #set text(size: 8.8pt)
  #table(
  columns: (1fr,)*2,
  inset: (x: 3.2pt, y: 2.6pt),
  align: left + horizon,
  stroke: none,
  table.header([#strong[电路参数]], [#strong[范围]]),
  table.hline(stroke: 0.6pt + luma(150)),
  [\#人口],
  [设置 1：2 或 9。设置 2：3、4、5、6、7 或 8],
  [\#细胞/组],
  [从 5 – 150 的范围内随机选择，步长为 5：{5, 10, …, 145, 150}],
  [\#组间联系],
  [恒定为 40% – 每个源神经元连接到 40% 的目标组神经元],
  [节点参数],
  [定义],
  [\#细胞/配置],
  [(\#人口-1) \* 2 \* \#细胞],
  [\#投影/单元格],
  [40% \* \#细胞/组],
  [\#投影/配置],
  [\#Cells \* \#Projections/Cell],
  [\#突触/配置],
  [\#树突隔室 \* \#Projections],
  [\#突触],
  [\#Synapses \* \#Cells \* \#Projections],
  table.hline(stroke: 0.7pt + c-main-d)
)
], breakable: false)

群体数量从二到九不等，每个群体总是只有两组神经元，一组是兴奋性的，一组是抑制性的。一个群体中的群体从来不会相互联系，但总是以相同的密度与其他群体中的所有其他群体相连。配置的不同之处在于（1）每组细胞的数量和（2）细胞的神经元参数。图 1 显示了 UNCuS 示例配置的屏幕截图。

#figimg("1", [来自通用神经回路仿真软件 UNCuS 的四个示例项目配置。神经元群（圆圈）包含编号的组以及识别为兴奋性（蓝色）或抑制性（绿色）的组之间的连接。每组中的每个神经元都与其目标神经元的 40% 连接。突触总数可以抽象地认为是复杂系统中的节点总数], "figures/ch12_fig1.jpg", width: 84%)

我们创建了 50 个独立的项目配置，每种情况下每组的单元数量相同。最初，我们研究了参数空间的极端情况，即 2 个群体的 7 种配置和 9 种群体的 7 种配置，总共 14 种配置。然后，我们使用 6 种配置来查看种群和群体的中间数量，每种配置有 3、4、5、6、7 和 8 个种群，总共 36 种配置。

为了设置每个群体中不同的细胞数量，程序从集合 {5,10, …, 145, 150} 中随机选择了一些细胞。

从源群体到目标群体的连接数固定为40%；例如，从任意数量的神经元的源组到例如 100 个神经元的目标组，每个源神经元连接到目标组的 40 个神经元。群体永远不会回归到自身或群体中的其他群体，总是回到其他群体中的外源目标群体（图1）；因此，在计算连接总数时，我们从该案例中的总体总数中减一。

在每个靶细胞处，轴突突触到树突中间十个电紧张室中的两个，特别是第四和第五室。请参阅下面的限制，了解选择 40% 的固定连接强度和近端-远端范围中间的两个树突隔室背后的原因。

=== 2.2　神经元细胞参数

正如每个项目案例每组都有随机数量的细胞一样，采样程序也随机选择一组神经元细胞参数。在 UNCuS 中，有 12 个参数来表征神经元类型。我们排除了不应时间和尖峰宽度，留下 10 个细胞参数可供选择。参数、默认基线值以及随机抽样的值范围如表2所示。每种情况下所有组中的所有细胞都使用相同的随机选择的细胞参数。有关控制细胞行为的方程，请参阅 Arle 等人。\[32, 33\]。

#tab("2", [通过蒙特卡罗模拟采样的神经元参数], [
  #set text(size: 8.8pt)
  #table(
  columns: (1fr,)*3,
  inset: (x: 3.2pt, y: 2.6pt),
  align: left + horizon,
  stroke: none,
  table.header([#strong[符号]], [#strong[定义]], [#strong[（最小值、最大值、间隔）、（基线值）]]),
  table.hline(stroke: 0.6pt + luma(150)),
  [埃克],
  [整流钾电导的反转电位],
  [(−105,−25,1),−65 mV],
  [埃布],
  [基本通道反转潜力],
  [−65毫伏],
  [Gk],
  [校正钾电导],
  [(5, 20, 1), 10 纳秒],
  [国标],
  [“集总”离子通道电导],
  [(5, 20, 1), 10 纳秒],
  [温度],
  [膜时间常数],
  [(1, 11, 1), 5 毫秒],
  [TGK],
  [整流钾电导时间常数],
  [（0.5、5、0.5）、2 毫秒],
  [tTh],
  [膜阈值时间常数],
  [（0.5、5、0.5）、5 毫秒],
  [C],
  [门槛调节期限],
  [(0.1, 0.9, 0.1), 0.2（无量纲）],
  [乙],
  [延迟整流钾电导强度],
  [(100, 1000, 1), 500 纳秒],
  [Th0],
  [阈值跨膜电位],
  [(2.0,20,1),12毫伏],
  table.hline(stroke: 0.7pt + c-main-d)
)
], breakable: false)

在之前的项目中，我们通常会驱动一个对特定细胞组进行特定刺激的电路，使其初始放电率与文献中报道的相符。在这里，我们将背景噪声提高到激活所有电路的水平，特别是 1.7 nA，我们发现这已经足够了。

图 2 显示了典型尖峰神经元膜电压随时间的变化图。

#figimg("2", [模拟中神经元随时间变化的典型膜电位。我们的计算中忽略了前 100 毫秒的瞬态周期。为了更清楚地显示尖峰活动，我们绘制了 200 毫秒到 800 毫秒之间中间 600 毫秒的活动], "figures/ch12_fig2.jpg", width: 84%)

==== 2.2.1　输入幅度的动态调整

该程序动态地将每个细胞的输入幅度从所有传入的兴奋性或抑制性突触后电位（EPSP、IPSP）压缩到 -5 到 +5 nA 之间的标准化范围。这里的推理是，实际神经元除了刺激或抑制细胞之外还有一定的范围，并没有更大的影响。然而，在建模和仿真中，通常存在一系列参数，人们已经验证了仿真实体的行为，而超出该验证值时，行为是未知的并且可能是不可预测的。本质上，所使用的方法是根据 UNCuS 的树突发射电流查找表、已知的树突室（\#4 和 \#5）、已知的输入数量（40%，例如每 100 个单元 40 个）计算给定项目案例的最大可能输入电流，然后在每个时间步长将每个单元的输入乘以将规模压缩到 -5 至 +5 nA 所需的因子。

=== 2.3　仿真时长、时间步长与放电率计算

所有模拟均以 0.25 毫秒的时间步长运行 1000 毫秒，我们发现这通常在初始瞬态期之后能够提供稳定的细胞行为。我们通过移动 100 毫秒的窗口、时间步长到 1000 毫秒来定义“瞬时放电率”，获取每个间隔中的尖峰总数，并将该数字除以间隔长度 100 毫秒，得到尖峰/秒。此方法会丢弃前 100 毫秒，如上所述，这通常涉及过渡到稳态行为的瞬态周期。

该程序记录了每个神经元的尖峰，获取瞬时放电率，并对一组中的所有细胞进行平均，得出组放电率，这是结果中显示的数据的基础。

=== 2.4　用变异系数（CV）定义“鲁棒性”

我们使用变异系数（又名“变异”）（CV）作为“鲁棒性”的度量，其中标准差除以基线神经元细胞的尖峰率，而不是蒙特卡罗采样数据的平均值：

#eq("1", $ c v = frac(1, F R_(b a s e)) sqrt(sum_(i = 1)^n frac((F R_i - F R_(b a s e)), n - 1)) $)

其中 n = 50，群体配置的数量（每个配置都有一组随机的 10 个细胞参数），FR #sub[i] 是给定配置的放电率，FR #sub[base] 是基线神经参数的放电率。因此，表 2 中所示的基线参数建立了一个放电率，将根据该放电率检查所有蒙特卡洛采样配置的偏差。

=== 2.5　用修正李雅普诺夫指数定义“鲁棒性”

为了从第二个角度了解复杂性水平如何影响神经系统与其基线性能的偏差，我们采用了 Lyapunov 指数的标准公式，就像 CV 的定义一样。因此，基线神经元细胞放电率被用作初始条件，在计算李亚普诺夫指数 (LE) 时比较随时间的偏差\[35, 36\]：

#eq("2", $ lambda = lim_(s arrow.r oo) 1 / s sum_(k = 0)^(s - 1) italic(ln) lr(|frac(F R_k, F R_(b a s e  \,  k))|) $)

其中 s 是时间步长，FR #sub[k] 是采样参数点在时间步长 k 处的瞬时放电率，FR #sub[base,k] 是时间步长 k 处的基线放电率，s 是时间步长总数。当采样配置放电率等于基线时，不存在发散且 LE = 0。

=== 2.6　累积放电率与瞬时放电率

我们将累积放电率 (CFR) 计算为电路随时间的整体反映，与瞬时放电率不同。CFR 在时间 t 处定义为截至 t 的尖峰总数除以 t，得出尖峰率/秒。

=== 2.7　局限性

除了我们选择探索的方法之外，还有许多其他方法可以改变神经回路参数。值得注意的是，许多不同的连接电路拓扑被编程为执行特定的行为。其中，例如，我们没有探索必须稳定才能执行其功能的电路，例如时钟和节奏发生器，或者进化为紧急稳定的电路，例如功能连接分析揭示的各种网络\[37\]。连接强度的空间也可以得到更充分的探索。我们过去构建小型和大型连接组模型的经验\[34,38,39\]以及本研究的初步结果表明，在连接强度极限时，非常低或高的连接密度和/或很少的远端树突区室连接或许多近端树突区室连接分别给出不活动或过度活动。另一方面，如果电路的某些部分受到电路其他部分的调节，则可以构建具有高连接密度的电路；实际上无限数量的此类特定电路是可能的。

存在其他神经回路模拟软件，并且由于对构建连接组模型的兴趣迅速增加，其种类正在迅速发展（参见本书其他地方的 Carlson 等人 \[24\]）。

== 3　结果

一般来说，在非静态电路中，表征系统在时域中的短期行为的瞬时放电率从来都不是恒定的，而是动态的。对于鲁棒性测量，兴奋性组和抑制性组的行为相似，因此下面仅显示兴奋性组的结果。

=== 3.1　两种群体配置的放电率的采样时间过程

图 3 使我们能够直观地看到相对简单与相对复杂的神经回路随时间的变化，然后再应用指标来获得更精确的理解。该图绘制了两种极端人群配置中的放电率的时间过程；左侧显示了每组 5 个细胞的 2 个群体，右侧显示了每组 150 个细胞的 9 个群体。在这些配置中，每条曲线都是一组独特的十个神经元参数值。请注意，在简单模型中很容易看到的两个异常参数配置也存在于复杂模型中，但在某种程度上被更高的连通性和电路元件数量所“驯服”。一种影响是，在更复杂的系统中，错误的随机输入可以相互抵消。

#figimg("3", [简单与复杂神经回路中超过 1 秒的瞬时放电率。左：2 个相互连接的群体，每组仅 5 个细胞（所有配置中始终有 2 个组/群体）。右图：9 个相互关联的群体，每组 150 个细胞。在这些配置中，50 个不同神经参数的放电率在 1 秒内（在 100 毫秒的瞬态期之后）绘制，基线参数情况以黑色显示。由于来自更多数量的细胞的循环输入，较复杂系统中的放电率高于简单系统中的放电率。左侧情况中最外面的曲线意味着一组特定的十个参数值比其他参数值更敏感，即十个参数中的一个可能比其余参数更敏感。简单系统中的 CV 为 0.754，更复杂系统中的 CV 为 0.236], "figures/ch12_fig3.jpg", width: 84%)

==== 3.1.1　所有采样点放电率与基线参数的关系图

图 4 中的三幅图显示了所有数据，并检查了通过几个不同电路元件的数量测量的复杂性不断增加的鲁棒性。

#figimg("4", [左上：放电率与神经细胞群数量的关系。右上：放电率与系统中神经元总数的关系。底部：放电率与总系统预测。每个点都是 1 秒运行，具有一组独特的 10 个神经细胞参数值（彩色点）与基线值（黑点），总共 5100 个样本点。一般来说，随着复杂性的增加，方差会减少，即系统变得更加鲁棒], "figures/ch12_fig4.jpg", width: 84%)

==== 3.1.2　以变异系数（CV）衡量的鲁棒性与元件数量的关系

下图（图 5）显示了与基线配置（红线）相比，蒙特卡罗样本放电率与复杂性参数的 CV（方程 1）。请注意，我们将基线放电率作为“期望值”，因此 CV \< 1 意味着采样放电率的标准差小于基线放电率（方程 1）。每个点显示超过 50 个群体配置的 CV，每个群体配置都有一组随机选择的神经元参数，每个图显示 100 个这样的点。由于突触总数和组合复杂度呈线性相关（在我们的研究中，突触数量是投影数量的两倍，因为每个投影在树突区室 4 和 5 上发生突触），因此它们的 CV 分布相似，因此省略了多个突触的数据。

#figimg("5", [左上：变异系数与总体数量的关系。100 个点中的每一个都是 50 次运行，具有一组唯一的 10 个神经元参数值。CV 随着种群数量的增加而下降，并在 7 个以上种群处收敛到恒定值 0.197。右上：变异系数与细胞总数的关系。针对系统中不同数量的细胞，CV 比改变群体数量时更大。这里 CV 收敛到 0.281。底部：变异系数与总预测数的关系。CV 在 \~10 #super[5] 投影处收敛到 0.252，与改变单元数量时类似], "figures/ch12_fig5.jpg", width: 84%)

==== 3.1.3　以李雅普诺夫指数（LE）衡量的鲁棒性与元件数量的关系

在这里，我们使用了一种不同的鲁棒性度量，即李亚普诺夫指数（LE，方程 2），基于采样的群体神经元参数样本点的放电率如何随着时间的推移与基线神经元参数情况的放电率发生偏离。然而，不同复杂程度的结果与之前使用 CV 作为指标的结果非常相似。图 6 显示了 LE 与群体、细胞和预测数量的关系。

#figimg("6", [随时间变化的放电率与系统复杂性的李雅普诺夫指数 (LE) 分析。每个点都是在 50 种总体和组数组合中使用一组唯一的 10 个神经元参数值进行的运行，总共 5000 个样本点。LE 测量样本配置的放电率随时间的推移如何偏离基线情况。LE \> 0：样本放电率 \> 基线。LE \< 0 样本放电率 \< 基线。LE = 0：与基线没有偏差。左上：放电率与人口的 LE。右上：放电率 LE 与细胞总数的关系。底部：放电率 LE 与总预测数量的关系。分歧随着人口数量的增加而减少。一般来说，随着电路达到稳定状态，放电率会随着时间的推移而降低，并且采样点的放电率低于基线情况。采样配置的放电率通常高于基线情况，并且与系统总预测的偏差减小。发散随着系统复杂性的增加而减少], "figures/ch12_fig6.jpg", width: 84%)

==== 3.1.4　以累积放电率（CFR）衡量的鲁棒性与元件数量的关系

累积放电率 (CFR) 可以与瞬时放电率进行比较，作为电路行为随时间而不是给定时间点的全局反映。

图 7 显示了总群体、总细胞、总预测、总预测与基线的偏差 (LE) 以及总群体与基线的偏差 (CV) 的 CFR。结果与上面显示的模拟类似。

#figimg("7", [累积放电率 (CFR) 是每个时间步 100 毫秒的动态累积放电率除以模拟中经过的时间。绘图显示了总人群的 CFR（左上）、总细胞（右上）、总预测（左中）、总预测的 CFR 与基线参数模型的差异的 LE（右中）以及总人群的 CFR 与基线的差异的 CV（左下与图例右下）。在所有情况下，采样配置的 CFR 随着系统元件数量的增加而降低], "figures/ch12_fig7.jpg", width: 84%)

== 4　讨论

=== 4.1　主要结果

数据表明，神经回路随着其复杂性的增加而变得越来越强大，与各种生物体中神经元的数量相比，其复杂性相对较小。研究中的突触总数范围为 160 到 5.18 x 10 #super[6] - 回想一下，一个 3 岁的人的整个大脑中估计有 10 #super[15] 个突触。

因此，中等复杂且充分互连的神经回路的固有性质导致局部参数变化不太可能对电路行为产生显着变化。如果有足够的连接性，鲁棒性会随着元素数量的增加而增加，并且一旦达到过渡窗口就可以维持。在我们的模拟中，元素是神经元，并且其他参数相同，最大鲁棒性的过渡窗口在约 100-1000 个细胞的范围内。

与细胞或轴突投影的数量相比，单个突触的数量似乎对实现鲁棒性的影响最小。

=== 4.2　生物系统的鲁棒性和简并性

我们的务实兴趣是将研究结果和相关工作应用于忠实地模拟神经系统疾病，例如帕金森病、癫痫、神经性疼痛等，以及如何通过神经调节来治疗它们。

生物系统已经进化出适应性稳态以提高其鲁棒性；相反，适应性稳态的丧失可能导致疾病和紊乱，并且是衰老的标志\[1,2,40,41,42,43,44,45\]。更广泛地说，复杂系统理论中的“简并”一词已应用于生物系统，以描述其维持功能完整性的能力下降\[46\]，而简并分析在生物学和神经回路中的应用尤其可能在神经系统疾病和衰老及其治疗中发挥重要作用\[47\]。

=== 4.3　功能连接大脑网络的鲁棒性和简并性

在过去的二十年中，功能连接（FC）——通过成像和监测大脑电活动来识别的大脑区域之间的相关活动——已成为理解健康和疾病状态的主要范例。FC 网络的“静息状态”和时间进程可以构成健康与疾病状况的特征。健康 FC 的退化与患病状态相同。在许多情况下，神经系统疾病和疾病的建模者可能会发现系统的复杂性可能是疾病状态的基础。例如，在帕金森病中，高达 80% 的黑质多巴胺能神经元在运动障碍出现之前就消失了，其原因尚不清楚。基底神经节复杂性和连通性丧失导致的退化可能是该机制的一部分。

=== 4.4　缩放导致的无意建模误差

鲁棒性有助于阐明在缩放元素数量时连接体建模中可能出现的错误。在构建人类脊髓连接组的完整模型时 \[34\]，我们发现 Rexed lamina II 的神经元数量是 lamina I 的约 1300 倍。因此，在缩小神经元总数以建立计算效率更高的模型时，我们无意中降低了模型的鲁棒性，这表现为第一层的高放电率，并且必须将其放大以纠正这一点。这种无意的影响同样会使许多神经回路模型失效，尤其是癫痫发作模型。

== 5　结论

生物系统的复杂性，特别是神经回路，由元素（神经元）和连通性（突触拓扑）的数量定义，是其鲁棒性的关键因素——当从健康状态转向疾病或无序状态时，它们本质上试图恢复到健康状态的程度。我们通过蒙特卡罗采样模拟了大参数空间中的神经回路复杂性和连接性。我们的结果证实了这样的理论：更复杂、互联的系统本质上比更简单的系统更稳定。这些结果对于模拟神经系统疾病（例如帕金森病、慢性疼痛、癫痫发作和与年龄相关的认知能力下降）以及如何通过神经调节治疗这些疾病具有重要意义。

== 参考文献

#reflist((
  [Lehar, J., et al. (2008). High-order combination effects and biological robustness. Molecular Systems Biology, 4, 215.],
  [Davies, K. J. (2016). Adaptive homeostasis. Molecular Aspects of Medicine, 49, 1–7.],
  [Bernard, C. (1974). Lectures on the Phenomena of Life Common to Animals and Plants. Springfield: Charles C Thoma.],
  [Cannon, W. B. (1926). Physiological regulation of normal states: Some tentative postulates concerning biological homeostatics. In A. Pettit (Ed.), A Charles Riches amis, ses collègues, ses élèves (in French) (p. 91). Paris: Les Éditions Médicales.],
  [Felix, M. A., & Barkoulas, M. (2015). Pervasive robustness in biological systems. Nature Reviews. Genetics, 16, 483–496.],
  [Demongeot J., & Demetrius, L. (2015). Complexity and stability in biological systems. International Journal of Bifurcation and Chaos, 25.],
  [Demongeot, J., et al. (2010). Attraction basins as gauges of robustness against boundary conditions in biological complex systems. PLoS One, 5, e11793.],
  [Li, Y., & Lin, Z. (2013). Multistability and its robustness of a class of biological systems. IEEE Transactions on Nanobioscience, 12, 321–331.],
  [Kaluza, P., et al. (2008). Self-correcting networks: Function, robustness, and motif distributions in biological signal processing. Chaos, 18, 026113.],
  [Alcalde Cuesta, F., et al. (2016). Exploring the topological sources of robustness against invasion in biological and technological networks. Scientific Reports, 6, 20666.],
  [Apri, M., et al. (2010). Efficient estimation of the robustness region of biological models with oscillatory behavior. PLoS One, 5, e9865.],
  [Barkai, N., & Shilo, B. Z. (2007). Variability and robustness in biomolecular systems. Molecular Cell, 28, 755–760.],
  [Chambers, A. R., & Rumpel, S. (2017). A stable brain from unstable components: Emerging concepts and implications for neural computation. Neuroscience, 357, 172–184.],
  [Anafi, R. C., & Bates, J. H. (2010). Balancing robustness against the dangers of multiple attractors in a Hopfield-type model of biological attractors. PLoS One, 5, e14413.],
  [Ay, N., & Krakauer, D. C. (2007). Geometric robustness theory and biological networks. Theory in Biosciences, 125, 93–121.],
  [Radde, N. (2009). The impact of time delays on the robustness of biological oscillators and the effect of bifurcations on the inverse problem. EURASIP Journal on Bioinformatics and Systems Biology. https:\/\/doi.org/10.1155/2009/327503.],
  [Khammash, M. (2016). An engineering viewpoint on biological robustness. BMC Biology, 14, 22.],
  [Kwon, Y. K., & Cho, K. H. (2008). Quantitative analysis of robustness and fragility in biological networks based on feedback dynamics. Bioinformatics, 24, 987–994.],
  [O'Leary, T. (2018). Can engineering principles help us understand nervous system Robustness? In C. T. Wolfe, P. Huneman, T. A. C. Reydon, M. Bertolaso, S. Caianiello, & E. Serrelli (Eds.), Biological Robustness: Emerging perspectives from within the life sciences. Cham: Springer.],
  [Mensi, M., & Oliva, G. (2018). Robustness vs. control in distributed systems. In C. T. Wolfe, P. Huneman, T. A. C. Reydon, M. Bertolaso, S. Caianiello, & E. Serrelli (Eds.), Biological Robustness: Emerging Perspectives from within the life sciences. Cham: Springer.],
  [Wu, Y., et al. (2009). Identification of a topological characteristic responsible for the biological robustness of regulatory networks. PLoS Computational Biology, 5, e1000442.],
  [Von Dassow, G., et al. (2000). The segment polarity network is a robust developmental module. Nature, 406, 188–192.],
  [Whitacre, J. M. (2012). Biological robustness: Paradigms, mechanisms, and systems principles. Frontiers in Genetics, 3, 67.],
  [Carlson, K. W., et al. (2020). Functional requirements of small- and large-scale neural circuitry connectome models. In S. Makarov, M. Horner, & G. Noetscher (Eds.), Brain and human body modeling: Computational human modeling at EMBC 2019. Cham: Springer. In press.],
  [Melin, P., & Castillo, O. (2019). Modelling, simulation and control of non-linear dynamical systems: An intelligent approach using soft computing and fractal theory. CRC Press.],
  [S.J. Guastello, et al. (2008). Chaos and complexity in psychology: The theory of nonlinear dynamical systems, Book],
  [Pusnik, Z., et al. (2019). Computational analysis of viable parameter regions in models of synthetic biological systems. Journal of Biological Engineering, 13, 75.],
  [Calin-Jageman, R. J., & Cumming, G. (2019). eNeuro. https:\/\/doi.org/10.1523/ENEURO.0205-19.2019.],
  [Gutenkunst, R. N., et al. (2007). Extracting falsifiable predictions from sloppy models. Annals of the New York Academy of Sciences, 1115, 203–211.],
  [Gutenkunst, R. N., et al. (2007). Universally sloppy parameter sensitivities in systems biology models. PLoS Computational Biology, 3, 1871–1878.],
  [Soltis, A. R., & Saucerman, J. J. (2011). Robustness portraits of diverse biological networks conserved despite order-of-magnitude parameter uncertainty. Bioinformatics, 27, 2888–2894.],
  [Arle, J. E. (1992). Neural modeling of the cochlear nucleus (PhD Thesis), University of Connecticut.],
  [Arle, J. E., et al. (2008). Modeling parkinsonian circuitry and the DBS electrode. I. Biophysical background and software. Stereotactic and Functional Neurosurgery, 86, 1–15.],
  [Arle, J. E., et al. (2018). Dynamic computational model of the human spinal cord connectome. Neural computation. https:\/\/doi.org/10.1162/neco\_a\_01159 1–29.],
  [Barreira, L. (2017). Lyapunov exponents. New York/Berlin/Heidelberg: Springer.],
  [Politi, A. (2016). Lyapunov exponents: A tool to explore complex dynamics. Cambridge: Cambridge University Press.],
  [Bijsterbosch, J., et al. (2017). Introduction to resting state fMRI functional connectivity],
  [Arle, J. E., & Carlson, K. W. (2016). The use of dynamic computational models of neural circuitry to streamline new drug development. Drug Discovery Today: Disease Models, 19, 69–75.],
  [Arle, J. E., et al. (2014). Mechanism of dorsal column stimulation to treat neuropathic but not nociceptive pain: Analysis with a computational model. Neuromodulation, 17, 642–655.],
  [Pomatto, L. C. D., et al. (2019). To adapt or not to adapt: Consequences of declining adaptive homeostasis and proteostasis with age. Mechanisms of Ageing and Development, 177, 80–87.],
  [Pomatto, L. C. D., et al. (2019). Limitations to adaptive homeostasis in an hyperoxia-induced model of accelerated ageing. Redox Biology, 24, 101194.],
  [Pomatto, L. C. D., & Davies, K. J. A. (2018). Adaptive homeostasis and the free radical theory of ageing. Free Radical Biology & Medicine, 124, 420–430.],
  [Pomatto, L. C. D., & Davies, K. J. A. (2017). The role of declining adaptive homeostasis in ageing. The Journal of Physiology, 595, 7275–7309.],
  [Lomeli, N., et al. (2017). Diminished stress resistance and defective adaptive homeostasis in age-related diseases. Clinical Science (London, England), 131, 2573–2599.],
  [Whitacre, J. M. (2010). Degeneracy: A link between evolvability, robustness and complexity in biological systems. Theoretical Biology & Medical Modelling, 7, 6.],
  [Mason, P. H., et al. (2015). Hidden in plain view: Degeneracy in complex systems. Biosystems, 128, 1–8.],
  [Rathour, R. K., & Narayanan, R. (2019). Degeneracy in hippocampal physiology and plasticity. Hippocampus, 29, 980–1022.]))
