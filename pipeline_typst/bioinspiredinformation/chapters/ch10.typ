#import "../template.typ": *

#h1([第 10 章　用于金属线形成的光催化沉积])

#align(center)[#text(size: 9.7pt, fill: luma(68))[Salih Veziroglu、Moritz Paulsen、Jan Schardt、Blessing Adejube、Cenk Aktas、Alexander Vahl、Martina Gerken]]

#block(width: 100%, above: 0.55em, below: 1.05em)[
  #set par(first-line-indent: (amount: 2em, all: true), leading: 0.76em, spacing: 0.65em)
  #set text(size: 9.55pt, fill: luma(42))
  #text(weight: "bold", fill: accent)[摘要]　在神经系统中，可塑性存在于各种尺度上，从两个神经元之间的局部突触可塑性到较大神经元集合内的远程连接和全局可塑性。虽然忆阻器件作为代表局部突触的潜在神经形态类似物而引起了广泛关注，并被认为是神经形态工程的有前景的构建模块，但长距离连接和全局介导的方面（如同质可塑性）尚未广泛考虑用于神经形态系统。在本章中，光催化沉积被讨论为一种从整体液体储层形成金属结构的方法。在这种情况下，TiO_2 薄膜的光催化特性被用来减少周围溶液中的金属物质。本章将阐明光催化 TiO_2 薄膜光催化沉积的基本过程，并以局部生长的金属 Au 结构的排列为例展示金属结构形成的适用性。
  #v(0.18em)
  #set text(size: 9.1pt, fill: luma(58))
  #text(weight: "bold", fill: accent)[关键词]　光催化 · 自组装 · 薄膜 · 条状导体 · 光学表征
]

#blist(([神经模式],
  [纳米加工和纳米图案化],
  [计算材料科学],
  [纳米材料],
  [光催化],
  [材料化学],
  [神经形态计算中的忆阻器件],))

#h2([1　简介])

神经元网络等高度并行系统将局部突触级别的处理和记忆结合起来，能够以出色的效率完成模式分离和完成等复杂任务\[1\]。神经形态工程从神经网络中汲取灵感，追求开发新颖的、受神经元启发的高效计算方法的目标。忆阻器件由于其统一处理和数据存储的能力，在新型计算范式的发展和神经形态工程领域得到了广泛的研究\[2\]。通常，忆阻器件被用作突触的电表示并排列在交叉阵列中，这使得有趣的应用成为可能，例如内存计算\[3\]。然而，在神经形态工程领域，需要新的范例来捕获神经网络中的整个信号处理\[1, 4\]。神经网络的一个重要方面是它们能够动态按需重新配置各个神经元之间的突触连接。突触修剪的开始令人印象深刻地证明了这一点，突触修剪描述了发育完全的大脑中神经元之间连接数量的减少。因此，生物神经网络的发展发生在两个不同的时间尺度上：快速突触可塑性（在两个神经元之间的局部突触连接水平）和缓慢的开花和修剪（在整个神经网络的全局水平）。虽然第一个方面，即突触可塑性，已经吸引了相当大的研究兴趣，并且忆阻器件已很容易应用于模拟各种突触特性，但整体可塑性的后一个方面仍在研究中，需要新的方法将其纳入未来的仿生硬件中 \[4, 5, 6\]。复制神经元组件的全局相互作用的第一个方法是考虑通过电解质门控的全局连接，因此在液体介质中\[7\]。在本章中，讨论了从液相在模板基底上形成金属线的方法，认为这是一种有趣的方法，有可能为实现长程、全局可塑性铺平道路。

在模板基板上形成金属线需要一种能够形成明确的局部金属结构的方法。创建高精度线条的有效方法是通过在预结构化基板上进行局部反应来制造。需要一种合适的化合物，其可以在水性介质中反应以引起金属原子沉积，从而使金属在模板表面上局部生长。 TiO_2是一种金属氧化物，以其光还原能力和高光催化性能而闻名。在紫外光存在下，当介质中存在 TiO_2 时，正电金属离子会发生光还原。例如，道森等人。研究表明HAuCl_4可以在TiO_2纳米颗粒表面被还原，形成以TiO_2为核的金封端纳米复合材料\[8\]。讨论了TiO_2核的浓度影响纳米复合材料的尺寸和稳定性。当置于 HAuCl_4 水介质中时，表面上的预结构化 TiO_2 薄膜可以作为金纳米颗粒生长的基础。该过程基于 TiO_2 对金前体离子的光催化还原，然后将 Au 纳米颗粒固定在 TiO_2 图案化的区域上，在基材上形成结构化金属生长。因此，了解所涉及的光催化过程至关重要。

基于半导体的光催化在能源、环境、卫生和消毒等一些重要领域涵盖了广泛的前沿应用\[9, 10\]。光催化主要被描述为光激发和表面催化的结合。光激发包含光吸收和电荷输出，而表面催化涉及利用光生载流子（电子（e^−）和空穴（h^+））进行还原或氧化反应\[11\]。该过程高度依赖于各种参数，包括半导体的光催化活性、光波长和强度以及反应温度\[12\]。近年来，半导体基光催化剂（TiO_2、ZnO、WO_3等）由于其解决环境和能源问题的巨大潜力而受到广泛关注\[13\]。然而，这些光催化材料也可以被认为可以轻松合成金属或金属氧化物结构（形成混合结构），用于不同类型的应用（疏水和亲水涂层、传感器设备、可重构连接等），而不仅仅是将它们用于环境和能源应用\[14\]。

近十年来，氧化钛(IV)氧化物(TiO_2)因其具有强光氧化能力、无毒、在较宽的pH范围内具有良好的稳定性、化学惰性、低成本制备以及由其带隙能量和导带(CB)和价带(VB)位置而产生的光催化性能等显着特性，成为研究最广泛的半导体光催化剂之一\[15, 16, 17\]。 TiO_2 表面光催化反应的总体机制分为两个主要过程，例如（i）氧分子（O_2）的还原和（ii）光生载流子（e^− 和 h^+）氧化水分子（H_2O）\[18\]。最初，当由于照射而将光电子从TiO_2的填充VB激发到空CB时，光催化反应开始。吸收的光子的能量必须等于或大于 TiO_2 的带隙 (3.0–3.2 eV) 才能激发 VB 中的电子。然后，激励过程在 VB 中留下一个洞\[19\]。在这里，作为最终结果，电子 (e^−) 和空穴 (h^+) 对由方程式生成。 (1) 如下。

#eqblock("1", $upright("Ti") upright("O")_2 + upright("hv") (upright("UV")) arrow.r upright("Ti") upright("O")_2 \( e^(-) (upright("CB")) \) + upright("Ti") upright("O")_2 \( upright("h")^(+) (upright("VB")) \)$)

随后，VB处的光生空穴与水分子反应生成羟基(OH^\*)自由基。这些羟基自由基是极其强大的氧化剂，它们会吸引吸附的有机分子，根据其结构和稳定性水平将其矿化\[19\]。当光生空穴与水反应生成羟基自由基时，CB中的电子被氧（O_2）分子吸收，产生阴离子超氧自由基（O_2^−\*）。这些超氧自由基形成氢过氧自由基（HO_2^\*）和随后的过氧化氢（H_2O_2），后者进一步离解成高反应性羟基（OH^\*）自由基。所有这些氧化和还原过程通常发生在TiO_2光催化剂的表面上\[19\]。因此，TiO_2的表面积对于实现所需应用的高光催化活性非常重要。

最近的研究表明，TiO_2的粒径在光催化活性中起着至关重要的作用\[20\]。将颗粒尺寸减小到纳米级（增加活性表面积）会导致更高的光催化活性。然而，传统的纳米粉体光催化剂在光催化反应后需要在浆料体系中进行后处理分离。这个问题可以通过将 TiO_2 颗粒作为坚固且稳定的薄膜固定在固体表面上来解决\[21, 22\]。然而，与纳米粒子系统相比，薄膜的表面积有限，并且表现出有限的光催化活性，必须通过进一步的策略来改进，例如（i）定制形态和晶体结构，（ii）装饰/沉积贵金属（Au，Ag，Pt等）和（iii）耦合金属氧化物半导体（ZnO，CeO_2等）\[23\]。

沉积在半导体表面的贵金属纳米粒子（Au、Ag、Pt等）由于其不寻常的（光）催化和光电特性\[24\]以及它们定制半导体金属氧化物气体传感器11的传感器特性的潜力而得到了广泛的研究。特别是，由Au和Ag等贵金属纳米粒子修饰的TiO_2因其在特定应用中显着改善TiO_2的光催化活性而受到越来越多的关注\[22\]。这些贵金属纳米粒子的尺寸和分布是影响光催化剂活性的最有效参数\[24\]。此外，贵金属修饰的TiO_2的光催化性能高度依赖于一些外部因素，例如与金属和载体的强烈接触\[25\]。贵金属可以通过溅射、物理混合、化学还原、电沉积、光催化还原等多种方法沉积在TiO_2表面。然而，在上述方法中，光催化沉积（有时称为光沉积或光还原）是一种简便、简单、低温的过程，具有有效的金属-载体相互作用，特别是对于作为载体的TiO_2薄膜\[26\]。

光催化沉积方法是基于半导体材料的光催化特性（带隙、活性等）。一般来说，需要几个条件才能允许金属沉积在半导体表面上。首先，光（太阳能或人造光）的光子能量应大于半导体的能带隙。由于 TiO_2 的禁带宽度约为 3.0 eV，金属光催化沉积到 TiO_2 上的方法大多在人工紫外线 (UV) 光照射下进行。当光具有适当的能量时，光被半导体吸收，并且其VB中的电子被激发到其CB。这些电子用于还原过程。其次，半导体的CB能级应该比金属离子的还原电位（M^+）更负。第三，通过电子供体进行有效的电荷（e^− 和 h^+）分离和迁移对于继续反应是必要的\[27\]。最后，半导体充当金属结构的模板，如图 1 所示。

#figimg("1", [半导体表面金属结构光沉积示意图（M：金属和D：电子供体）], "/figures/ch10_fig01.png", width: 95.3%)

如果上述所有条件均可用，则通过光催化沉积在半导体表面上沉积贵金属是可能的。然而，还需要考虑各种参数，以允许在半导体表面上发生良好控制的（精确的形状、尺寸和分布）光沉积过程，例如牺牲试剂、pH、温度、金属前驱体、曝光时间和强度、介质中是否存在氧气\[14, 28, 29\]。

在本章中，光催化沉积被讨论为一种从整体液体储层形成金属结构的方法。在这种情况下，TiO_2 薄膜的光催化性能被用来减少周围溶液中的金属物质。本章将阐明光催化 TiO_2 薄膜光还原的基本过程，并以局部生长的金属 Au 结构的排列为例展示金属结构形成的适用性。

#h2([2　光催化TiO 2 薄膜的反应溅射])

TiO_2 通常被表征为 n 型半导体，具有三种晶相，例如锐钛矿（四方晶系）、金红石（四方晶系）和板钛矿（斜方晶系）\[30\]。一般来说，锐钛矿比金红石和板钛矿表现出更高的光催化活性，这主要是由于其间接带隙结构（低电子空穴复合率）。因此，大多数研究人员集中于制备主要为锐钛矿型TiO_2结构以实现高光催化活性\[31\]。然而，最近的研究表明，锐钛矿和金红石的混合物对降低光生电子空穴对的复合率具有协同作用，从而提高了整体光催化性能\[32\]。

如前所述，TiO_2由于其独特的光学、电子和光催化性能而被广泛应用于各种领域。在这些应用中，它主要以粉末形式（尺寸约为 25 nm 的纳米颗粒）使用，由于高表面积而表现出高光催化活性。然而，使用传统的过滤系统在反应结束后从反应介质中分离这些微小颗粒是非常困难的\[33\]。近年来，由于分离和团聚问题，TiO_2薄膜已逐渐取代传统的TiO_2粉末，特别是其长期使用。

各种沉积方法已用于制备TiO_2薄膜，如溶胶-凝胶浸涂、溶胶-凝胶旋涂、化学气相沉积（CVD）、物理气相沉积（PVD）、电子束、喷雾热解法\[34\]。在这些沉积方法中，PVD方法因其可以容易地控制所制备的薄膜的成分和形貌而被广泛使用。各种PVD方法被用于沉积TiO_2薄膜，例如热蒸发、脉冲激光沉积、DC和RF磁控溅射\[35\]。直流磁控溅射因其附着力好、沉积速率高、薄膜质量高且均匀而成为最优选的方法之一\[36\]。在这种沉积方法中，有许多重要参数（溅射功率、基板与靶材之间的距离、氩/氧比、工作压力、基板温度和退火处理）来优化薄膜的质量。然而，由于其有限的表面积，实现与TiO_2纳米颗粒竞争的高光催化活性TiO_2薄膜仍然是一个挑战\[33\]。为了实现高表面积，目前在溅射沉积TiO_2薄膜中建立了一种有效的工艺，称为纳米裂纹网络形成。例如，汉高等人。报道了热控制纳米裂纹形成作为提高粘附性好、反应性直流溅射 TiO_2 薄膜光催化性能的一种可能方法\[37\]。通过热退火将纳米级裂纹网络制成定制的柱状 TiO_2 薄膜，如图 2 所示。

#figimg("2", [溅射TiO_2薄膜的SEM图像，a之前和b热退火之后（650℃，1h），重要的形貌特征用红线和蓝线标记。 （经\[37\]许可印刷。版权所有（2018）IOP）], "/figures/ch10_fig02.png", width: 95.3%)

从图2a中可以很容易地看出，不规则和狭窄的柱体（分别用蓝色和红色标记下划线）主导了TiO_2-基底界面处薄膜的形成。根据作者的观察，更宽的柱状结构在距基底200 nm处开始生长，并成为TiO_2薄膜表面更显着的特征。然而，热退火后，深沟槽分离成小束的TiO_2柱，这增强了整体光催化活性表面积（图2b）。此外，他们还报道说，热退火步骤（650℃，1小时）不仅对于纳米裂纹网络的形成至关重要，而且对于非晶相（沉积态TiO_2）向锐钛矿相和金红石相（锐钛矿占主导地位）的混合物的转变至关重要，这对于增强光催化活性极为有利。同样，詹等人。观察到退火温度与TiO_2从非晶相到锐钛矿相（\>300℃）、部分金红石相（约600-800℃）和完全金红石相（1000℃）的相变之间的相关性\[34, 38\]。

纳米裂纹网络的形成是在薄膜表面实现高表面积的一种有前途的方法。这可以说是薄膜光催化剂与纳米粒子光催化剂竞争的最大特点之一。古里等人。研究表明，与固定化 TiO_2 (Degussa P25) 纳米粒子制备的参考 TiO_2 薄膜相比，具有纳米裂纹网络的溅射沉积 TiO_2 薄膜表现出极高的光催化活性 \[21\]。在这里，作者报道了在高氧分压和低沉积速率下溅射TiO_2导致形成具有弱柱间键合的高纵横比结构，该结构可以通过热退火过程转变为裂纹网络（图3a）。

#figimg("3", [热退火后溅射沉积的 TiO_2 薄膜和旋涂参考 TiO_2 薄膜的 SEM 图像。 （插图显示横截面 SEM 显微照片） c 在紫外照射下溅射沉积薄膜和参考 TiO_2 薄膜存在下 MB 溶液的归一化降解（图）。 （石英基板（作为空白）用作对照基板）。 （经 \[21\] 许可印刷。版权所有 (2018) Elsevier）], "/figures/ch10_fig03.png", width: 95.3%)

作为比较，他们通过旋涂制备了参考薄膜。制备的薄膜具有由商业球形TiO_2纳米粒子组成的多孔结构，其分布良好并保持其原始尺寸（25-30 nm）和形状（图3b）。溅射沉积的 TiO_2 薄膜和参考 TiO_2 薄膜的厚度约为 400–450 nm，以便进行可靠的比较。通过紫外照射下亚甲基蓝(MB)水溶液的降解研究了两种TiO_2薄膜的光催化活性。结果表明，溅射沉积的TiO_2薄膜在4.95分钟内降解了90%的MB，而参考TiO_2薄膜需要大约25分钟（图3c）。

如上所述，热退火过程是一种简单可靠的相变和纳米裂纹网络形成过程，可实现更好的光催化性能。然而，还可以控制一些额外的工艺参数以获得高光催化性能。通常，结晶TiO_2薄膜在较低的操作温度下沉积在基底上。这里，TiO_2薄膜的结晶度主要可以通过改变总压和氧分压来调节\[39\]。总气体压力影响溅射原子的动能，这增加了粒子碰撞和加速的概率，从而增加了粒子能量\[40\]。因此，当金红石相在低总压下形成时，锐钛矿相在高总压下形成\[40, 41\]。

在磁控溅射过程中，分别使用氩气(Ar)和氧气(O_2)作为等离子体气体和反应气体。氧气在磁控溅射尤其是反应溅射沉积TiO_2薄膜中起着重要作用。许多研究人员指出，磁控溅射过程中的氧浓度可能会影响沉积薄膜中氧空位的形成\[41\]。此外，氧分压（氧/氩比）对放电参数有巨大影响，例如等离子体电位、放电电压和放电离子组成\[42\]。例如，张等人。据报道，放电电压随着氧气流量增加到一定阈值而增加。在达到阈值之前，金属Ti和TiO_2的混合物沉积在基底上。只有当氧气流量达到一定阈值后，均匀的 TiO_2 薄膜才会在基底上形成\[34, 43\]。

尽管人们进行了大量的尝试来研究氧/氩比与TiO_2薄膜光催化活性之间的关系，但迄今为止尚未达成明确的共识。然而，TiO_2薄膜的许多性能受到氧/氩比的影响，如沉积速率、晶粒尺寸和表面粗糙度、表面化学成分和光学参数，这些性能可能直接或间接影响光催化活性\[44, 45\]。例如，瓦尔等人。据报道，反应溅射过程中氧气的可用性是调整薄膜形态以获得高光催化性能的重要参数（图4）\[46\]。

#figimg("4", [不同氧/氩流量比的 TiO_2 薄膜在热处理之前（顶行）和之后（底行）的俯视 SEM 图像（经 \[46\] 许可打印。版权所有 (2019) IOP）], "/figures/ch10_fig04.png", width: 95.3%)

作者报告说，在较高的氧/氩比下沉积的 TiO_2 薄膜，纳米裂纹网络的形成更加明显。其原因可能是存在用于高氧分流的结晶锐钛矿晶种。这些种子通过热退火过程更有效地生长为明确的纳米裂纹网络。在此，沉积不同氧/氩比例的退火TiO_2薄膜在紫外照射下表现出不同的MB降解活性。经过7小时的紫外照射，氧/氩比为3%的TiO_2薄膜降解了近81.2%的MB，而氧/氩比为6%的TiO_2薄膜则降解了96.1%。

#h2([3　光催化还原金属结构的沉积])

正如前几章所讨论的，人们提出了各种策略来提高 TiO_2 薄膜的体积与表面积之比，以获得高光催化活性。此外，掺入贵金属纳米粒子的TiO_2薄膜可以被认为是通过调节TiO_2的费米能级并充当电子汇来增强（光）催化性能的另一种策略\[47\]。所制备的贵金属/TiO_2杂化结构不仅在环境应用方面具有巨大潜力，而且在疏水和亲水涂层、传感器器件、可重构连接等不同类型的应用中具有巨大的潜力\[13\]。

文献中，有多种方法可用于合成贵金属/半导体纳米复合材料，如水热法、液滴法、沉淀法、电化学法等\[27\]。光沉积是仅利用半导体带隙制备贵金属/半导体混合结构的最简单方法之一\[48\]。该方法仅需要光源（人造或太阳光）的照射，而不需要额外的还原剂、高温、多步骤处理等\[49\]。此外，通过调整（贵）金属前驱体的浓度、照射强度和持续时间，光沉积方法可以轻松应用于2D基板（例如薄膜）\[50\]。例如，门多萨-迪亚兹等人。证明使用 Au 前驱体溶液，在紫外照射（365 nm，100 W，30 分钟）下通过光沉积工艺将 Au 纳米粒子沉积在柱状 TiO_2 结构上（图 5）\[51\]。

#figimg("5", [（左）TiO_2 和 TiO_2/Au 杂化结构的示意图。 （中）样品表面积的 SEM 图像。 （右）HAADF-STEM截面图：TiO_2薄膜； b Au-on-TiO_2（插图：黄色的 Au NP 尺寸分散体）。字母 C 对应于保护性溅射碳的顶层。 （经\[51\]许可印刷。版权所有（2020）美国化学会）], "/figures/ch10_fig05.png", width: 95.3%)

从图5a中的SEM图像可以很容易地看出，TiO_2薄膜具有柱状形貌，晶粒尺寸为\~20至50 nm。这种柱状形貌通常在通过化学和物理气相沉积技术沉积的 TiO_2 薄膜中观察到\[52, 53\]。对于Au-on-TiO_2 样品，Au 纳米颗粒沉积在TiO_2 薄膜表面上（图5b）。光沉积的金纳米颗粒呈球形，尺寸范围为 30−70 nm（图 5b 中的插图）。作者报告说，光沉积纳米粒子的尺寸分散性与柱状 TiO_2 结构的粗糙度所施加的几何约束密切相关\[51\]。

同样，Veziroglu 等人。结果表明，不仅 TiO_2 形貌而且前驱体溶液的组成对光沉积 Au 结构的尺寸和分布都有显着影响，如图 6 所示\[28\]。图6a显示，以水为溶剂，仅在TiO_2表面上光沉积了少量Au纳米团簇（表面覆盖率为9.2%）。然而，当使用1-己醇-水（v/v：20/ 80）的混合物时，在TiO_2上获得了密集分布的Au纳米簇（表面覆盖率为51.6％）（图6d）。

#figimg("6", [a 水、b 丙酮-水 (v/v: 20/80)、c 异丙醇-水 (v/v: 20/80) 和 d 1-己醇-水 (v/v: 20/80) 混合物中光沉积到 TiO_2 薄膜表面的金纳米团簇的氦离子显微镜 (HIM) 图像。 e 不同溶剂光沉积金纳米团簇的表面覆盖率（%）。 （经 \[28\] 许可印刷。版权所有 (2020) 美国化学会……）], "/figures/ch10_fig06.png", width: 95.3%)

在这里，人们可以很容易地看到氦离子显微镜（HIM）图像中给出的形态差异（图6a-d），溶剂类型（或前体溶液的成分）显着影响光沉积金纳米团簇的最终形态。因为在光沉积过程中，TiO_2薄膜与Au前驱体溶液接触，形成固液界面。该界面在电子从光催化剂表面转移到溶液中的电子受体物质（例如 Au^3+ 离子）中起着至关重要的作用。当前驱体溶液的成分发生变化时，电势分布也会发生变化\[54\]。这种现象创造了多种途径将 TiO_2 上的 Au^3+ 离子还原为金属 Au 纳米团簇，形成不同的形状、尺寸和分布轮廓。

同样，前驱体溶液的 pH 值也会影响固液界面的电荷分布。不幸的是，据作者所知，目前还没有任何有关pH值对光沉积Au结构尤其是TiO_2薄膜表面光沉积Au结构的直接影响的系统研究。然而，类似的研究可以让我们全面了解 pH 对光沉积颗粒的影响。例如，郭等人。据报道，pH 在光沉积 Au 纳米粒子在板状 BiOBr 上的成核位置中起着重要作用 \[55\]。从图 7 中可以看出，光沉积过程后的 SEM 图像显示出具有 pH 依赖性的 Au 颗粒的小面选择性沉积。在 pH 值为 3 时，他们观察到 Au 纳米颗粒的整体沉积，特别是在顶部（\[001\] 面），如图 7a 所示。然而，当将前体溶液的 pH 值增加到 3、5 和 9 时，光沉积纳米颗粒的图案逐渐发生变化（图 7a-c）。例如，在 pH 5 时，Au 纳米颗粒存在于每个面（分别是顶部和侧面的 \[001\] 和 \[102\] 面），而 pH 9 时，仅在侧面（\[102\]面\] 上存在。

#figimg("7", [BiOBr 的 SEM 图像显示了 Au 纳米颗粒的 pH 依赖性几何沉积。 Au/BiOBr，pH 3； b pH 5； c pH 9。比例尺始终对应于 200 nm。 （经\[55\]许可印刷。版权所有（2018）英国皇家化学会）], "/figures/ch10_fig07.png", width: 95.3%)

作者报告说，只有在低 pH 值时，半导体和前驱体界面的电荷密度才较弱。因此，\[001\]面带弱正电，这可能显着减少光生电荷载流子（电子和空穴）的复合。这种现象可以增强光沉积过程期间半导体表面上的电子/空穴介导的反应。然而，在高 pH 值下，所有面都带有相当强的负电荷。因此，电子不再被吸引向\[001\]小平面表面。它们不再可用于还原表面上的金离子。因此，在高pH值\[55\]下，Au离子与金属Au纳米颗粒的光沉积反应的面选择性从\[001\]面反转为\[102\]面。

如前所述，由于光沉积过程中固液界面的不同电荷分布，前驱体溶液的组成和 pH 值对光沉积纳米颗粒在半导体表面的尺寸、分布和位置有巨大影响。此外，半导体的光催化活性影响表面沉积颗粒的最终形态，因为它限制了光催化剂在光照下可以产生的电子数量。例如，Veziroglu 等人。证明了通过紫外线照射，分层金针簇（HAuNC）沉积在高活性的 TiO_2 薄膜表面上（图 8a-b）。在这里，沉积的 HAuNC 的尺寸和几何形状可以通过简单地改变 TiO_2 的光催化活性（取决于晶体结构）、紫外光强度和照射时间来控制 \[14\]。 HAuNC 的基本增长机制在语义上如图 8c 所示。首先，通过紫外照射产生TiO_2薄膜中的光生载流子（电子和空穴）。这些电子将 Au^3+ 离子还原成稳定的 Au 簇。这第一步几乎与不同类型金属结构的所有传统光沉积工艺相同\[56\]。然而，所制备的高光催化活性TiO_2薄膜可以产生高密度的电子。因此，在第一个胚胎 Au 团簇成核的表面上，Au^3+ 离子的相对减少会在很短的时间内发生。这促进了更多Au^3+离子的扩散（从较高浓度区域到较低浓度区域），随后Au纳米团簇优先堆积成针状结构（图8a-b）。似乎电子的高密度触发了金纳米结构的定向生长（生长）。这些由 TiO_2 薄膜产生的致密电子可以被以前的 Au 纳米团簇（原子核）捕获，并且它们充当从前体溶液中进入的 Au^3+ 离子的进一步成核位点（针形成）。

#figimg("8", [沉积在 TiO_2 上的 HAuNC 的 SEM 图像。 b 单个 HAuNC 的 HIM 图像。 c HAuNC生长机制的示意图。 d 周期性 HAuNC 阵列和 e 单个 HAuNC 的 SEM 图像。 （经 \[14\] 许可印刷。版权所有 (2020) Wiley）], "/figures/ch10_fig08.png", width: 95.3%)

此外，作者报告说，紫外线强度在决赛中起着重要作用。沉积过程中沉积金结构的尺寸和清晰度。由于紫外光强度也决定了TiO_2光生电子的数量，从而导致快速成核和高生长速率。这是关于在光沉积过程中控制成核点的关键信息。为此，他们在光源和样品之间使用了聚合物掩模。在这里，通过选择性光照射获得了 TiO_2 薄膜表面的图案化 HAuNC 结构，如图 8d-e 所示。这些图案化的 HAuNC 结构有一些应用，特别是催化、等离子体和生物医学技术。

#h2([4　通过光催化还原形成金属线])

如上一节所述，使用荫罩对连续 TiO_2 薄膜进行局部照射会导致前驱体溶液形成金属纳米结构和微米结构。下面，将讨论获得金属结构的局部形成的第二种方法。本质上，这种方法是基于图像反转光刻过程。一般工艺方案如图 9 所示。该工艺类似于正性光刻胶光刻，不同之处在于，在这种情况下，包括化学改性步骤以确保光刻胶的交联。此外，该过程还涉及抗蚀剂的两次曝光，这使得正性抗蚀剂的作用类似于高分辨率负性抗蚀剂。

#figimg("9", [获得高分辨率结构所需的图像反转过程的主要步骤的图示], "/figures/ch10_fig09.png", width: 95.3%)

程序包括：玻璃晶圆的清洁和底漆、抗蚀剂的旋涂、软烘烤（110℃，50秒）、曝光、硬烘烤（120℃，2分钟）、泛光曝光、显影、检查、TiO_2沉积、剥离、最终检查。

图像反转技术是优选的，因为其想法是将掩模的反转结构转移到玻璃基板上。然后将 TiO_2 直接沉积到玻璃表面上，形成掩模的图案，而其他地方都覆盖有抗蚀剂。剥离（使用丙酮）后，只有结构化的 TiO_2（不受丙酮影响）保留在基材上。通过这种方法，非常细的 TiO_2 线被转移到玻璃基板上。它允许在基板上制造非常小的结构。例如，几微米宽的 TiO_2 线以足够的精度构造在玻璃基板上。

具有光刻结构的TiO_2薄膜的基底连续用作从前驱体溶液中光催化沉积金属金的基底。对于原位监测，采用光催化生长的金在二氧化钛表面上的吸收和反射作为衡量标准。标准透射显微镜 (Leica DMi8) 设置与外部 UV-LED 一起使用来刺激光催化过程，如图 10 所示。

#figimg("10", [用于原位监测光催化金生长的透射显微镜装置。光催化金生长由外部 UV-LED 激发。使用具有明场照明的标准显微镜装置（Leica DmI8）通过在生长过程中记录图像来跟踪生长], "/figures/ch10_fig10.png", width: 95.3%)

该装置的光谱仪扩展用于记录明场和 UV-LED 光谱。 UV-LED 的峰值约为 365 nm，而明场光源在 UV 范围内没有能量，因此适合现场监测。紫外光的强度由距样品的距离控制，并使用功率计 (Newport 2936-C) 针对不同距离进行测定。将样品放置在装有 HAuCl_4 溶液的烧杯中。定期拍摄图像并进行计算以获得该过程的生长动态图。

在第一个实验中，使用 0.736 10^−3 mol/l HAuCl_4 溶液在部分覆盖有二氧化钛层的样品上以不同的照明间隔生长 Au。图 11 显示了该样本的三个示例透射图像。左侧没有TiO_2，右侧则覆盖有二氧化钛。由于 TiO_2 上光催化 Au 的生长，透射强度降低。整个实验持续时间完成后，总归一化传输率为 0.72。

#figimg("11", [半覆盖 TiO_2 的样品在光催化金生长过程中三个不同时间的明场显微镜透射图像。计算区域如左图所示。在红色参考区域中，没有 TiO_2，并且发生的生长可以忽略不计。蓝色区域位于 TiO_2 上，随着生长过程中表面金层的增加，蓝色区域变得更暗。两小时后，二氧化钛的归一化透射率降至 0.72], "/figures/ch10_fig11.png", width: 95.3%)

在 MATLAB 环境中，随着时间的推移，选择并评估图像的不同区域。首先，对这些区域的 RGB 通道以及所有像素进行求和，然后将其归一化为第一张图片，这被视为每次测量的完全归一化传输。归一化考虑了不同的损耗机制，例如溶液和烧杯中的薄膜干涉、吸收和散射。下面，更详细地考虑二氧化钛上的三个红色参考区域和三个蓝色区域。这六个区域的传输时间演变如图 12 所示。两分钟无照明的时间间隔之后是五分钟的 UV 照明。采用两种照明水平：前两个间隔的激发强度较低，为 1.8 mW/cm^2，第三个照明阶段的激发强度较高，为 2.7 mW/cm^2。

#figimg("12", [不同照明功率下二氧化钛表面金生长动力学的归一化透射测量。对应于六个时间线的图像区域如图11所示。蓝线显示二氧化钛表面区域的透射率，红线是基板上的参考区域。描绘了不同的照明间隔], "/figures/ch10_fig12.png", width: 95.3%)

图 12 中的结果清楚地表明了所选方法用于监测金生长过程的适用性。在参考区域（红线）中几乎没有观察到强度变化，表明没有金沉积在基材上。在二氧化钛（蓝线）的三个区域中，透射强度的变化清晰可见。此外，观察到生长速度受光照强度控制。

图13显示了宽度为200μm的TiO_2线上的生长结果。如阶段 (a-d) 所示，进行了三个生长过程。第一次生长实验（0.736 10^−3 mol/l HAuCl_4，2.7 mW/cm^2 紫外线强度，21 小时）仅产生金簇，没有完全覆盖。重复实验导致表面完全覆盖，然后通过用氮气干燥样品来破坏表面，如图 13c 所示。为了完全覆盖，样品进行了第四次生长实验，显示出钛结构上的快速且均匀的生长。如图和图13d所示。我们发现，当重复进行生长时，生长过程更快并且具有更好的覆盖范围。在相同设置的其他实验中也可以观察到这种效应，目前正在研究中。生长的金线的图片如图 14 所示。线宽从 10 到 500 µm 不等。

#figimg("13", [200 µm TiO_2 线上金生长的不同阶段。 a显示了生长前的结构，b、c和d显示了第一次、第二次和第三次生长实验后的结构。该图描绘了 (c) 和 (d) 之间生长过程的归一化透射测量。绿线是偏离结构参考点的，蓝色是在连接点上的（这里只看到左边的点），红色是在线本身上的], "/figures/ch10_fig13.png", width: 95.3%)

#figimg("14", [不同宽度和长度的生长金线的反射显微镜图像], "/figures/ch10_fig14.png", width: 95.3%)

图 15 显示了不同线宽（范围为 50 至 250 µm）的生长金属线的结果。生长表现出均匀性。样品干燥导致管线内损坏。

#figimg("15", [金在不同线宽的二氧化钛线上生长：50 µm (a, f)、100 µm (b, g)、150 µm (c, h)、200 µm (d, i)、250 µm (e, j)], "/figures/ch10_fig15.png", width: 95.3%)

在生长过程后，使用扫描电子显微镜 (SEM) 对样品进行进一步表征，以更好地了解层组成和 Au 颗粒对 TiO_2 的覆盖情况。在HAuCl_4溶液中第一次生长后，观察到稀疏分布的Au纳米团簇，生长团簇之间有很大的空间（比较图16a）。对这一观察结果的解释可能是 TiO_2-溶剂界面上的电子转移速率 \[28\]。电子转移速率取决于界面处的电势梯度，该电势梯度可能与液体的介电常数成反比。对于具有高介电常数的水，预计电子转移率较低\[28\]。

#figimg("16", [TiO_2光催化生长Au簇一次(a)和连续三次(b)放大8000倍的SEM图像], "/figures/ch10_fig16.png", width: 95.3%)

在同一样品上进行第二次和第三次生长过程后，金纳米团簇的表面覆盖率急剧增加。已经沉积的金纳米粒子有可能充当聚集的成核位点，并且纳米团簇将倾向于向更有能量的有利方向生长。图 16b 中的 SEM 图像显示，与第一次生长相比，已经形成了大簇，支持了这一假设。

它还表明，在没有成核源的情况下，Au^3+ 的光催化沉积仍然发生在表面上，导致新的簇的形成。它们的生长取决于有多少 TiO_2 层仍然可以被紫外光激发，尽管存在金颗粒。它们反射光，从而阻止该区域产生电子。实验表明，连续光催化金生长可以大大提高表面覆盖率。

#h2([5　结论])

在本章中，以光催化活性 TiO_2 薄膜上局部生长的金属 Au 结构为例，展示了金属纳米和微米结构的光沉积。在 TiO_2 薄膜的各种沉积方法中，从溶胶凝胶合成到蒸发到溅射，特别是反应性直流磁控溅射沉积，已被发现提供了定制光催化薄膜形貌的潜力。在热处理时引入纳米裂纹网络的例子显示了如何定制薄膜的光催化性能。

以光催化TiO_2薄膜为基底，通过光还原反应可以在薄膜表面沉积Au微米粒子和纳米粒子等金属结构。在紫外光照射 TiO_2 薄膜时，金属前体通过与光生电子/空穴的反应被还原，从而形成固体金属结构。 TiO_2基底的选择、光照强度和前驱体溶液的组成对光沉积金属结构的形貌、尺寸和覆盖率有很大影响。 TiO_2薄膜具有高光催化性能，可以获得高纵横比的结构，例如纳米针。薄膜的选择以及照明强度决定了所获得结构的形态。两个例子展示了金属结构沉积的横向选择性：一方面，选择性照明（例如，通过使用荫罩）导致局部金生长。另一方面，通过结构化 TiO_2 薄膜（例如，通过光刻和剥离），可以局部限制金属结构的形成。为了获得更好的洞察和控制，可以通过透射率的变化对通过紫外线刺激光沉积形成的金属结构进行原位监测。所生长的纳米结构和微米结构的密度可以在执行从单个纳米结构到致密覆盖的连续生长步骤时变化。此外，在向前体溶液中添加添加剂后，可以进一步调整表面覆盖率。因此，金属结构的光刺激光沉积是一种有趣的技术，用于局部按需形成金属聚集体，并且有可能有助于将长距离连接和全局介导的方面（如同质可塑性）纳入神经形态系统领域。

#h2([参考文献])

#reflist(([Kendall, J.D., Kumar, S.: The building blocks of a brain-inspired computer. Appl. Phys. Rev. 7 (2020). https:\/\/doi.org/10.1063/1.5129306],
  [Strukov, D.B., Snider, G.S., Stewart, D.R., Williams, R.S.: The missing memristor found. Nature 453, 80–83 (2008). https:\/\/doi.org/10.1038/nature06932],
  [Wright, C.D.: Precise computing with imprecise devices. Nat. Electron. 1, 212–213 (2018)],
  [Sangwan, V.K., Hersam, M.C.: Neuromorphic nanoelectronic materials. Nat. Nanotechnol. 15, 517–528 (2020). https:\/\/doi.org/10.1038/s41565-020-0647-z],
  [Zhu, X., Lee, S.H., Lu, W.D.: Nanoionic resistive-switching devices. Adv. Electron. Mater. 5, 1–21 (2019). https:\/\/doi.org/10.1002/aelm.201900184],
  [Tang, J., Yuan, F., Shen, X., Wang, Z., Rao, M., He, Y., Sun, Y., Li, X., Zhang, W., Li, Y. et al.: Bridging biological and artificial neural networks with emerging neuromorphic devices: fundamentals, progress, and challenges. Adv. Mater. 31 (2019).https:\/\/doi.org/10.1002/adma.201902761],
  [Gkoupidenis, P., Koutsouras, D.A., Malliaras, G.G.: Neuromorphic device architectures with global connectivity through electrolyte gating. Nat. Commun. 8, 1–8 (2017). https:\/\/doi.org/10.1038/ncomms15448],
  [Dawson, A., Kamat, P.V.: Semiconductor−metal nanocomposites. Photoinduced fusion and photocatalysis of gold-capped TiO 2 (TiO 2 /Gold) nanoparticles. J Phys Chem B 105, 960–966 (2001). https:\/\/doi.org/10.1021/jp0033263],
  [Chen, X., Shen, S., Guo, L., Mao, S.S.: Semiconductor-based photocatalytic hydrogen generation. Chem. Rev. 110, 6503–6570 (2010). https:\/\/doi.org/10.1021/cr1001645],
  [Neal, L.M., Everett, M.L., Hoflund, G.B., Hagelin-Weaver, H.E.: Characterization of palladium oxide catalysts supported on nanoparticle metal oxides for the oxidative coupling of 4-methylpyridine. J. Mol. Catal. A Chem. 335, 210–221 (2011). https:\/\/doi.org/10.1016/j.molcata.2010.11.036],
  [Jiang, D., Wang, W., Sun, S., Zhang, L., Zheng, Y.: Equilibrating the plasmonic and catalytic roles of metallic nanostructures in photocatalytic oxidation over Au-modified CeO2. ACS Catal. 5, 613–621 (2015). https:\/\/doi.org/10.1021/cs501633q],
  [Haselmann, G.M., Eder, D.: Early-stage deactivation of platinum-loaded TiO 2 using in situ photodeposition during photocatalytic hydrogen evolution. ACS Catal. 7, 4668–4675 (2017). https:\/\/doi.org/10.1021/acscatal.7b00845],
  [Zulfiqar, A., Temerov, F., Saarinen, J.J.: Multilayer TiO2 inverse opal with gold nanoparticles for enhanced photocatalytic activity. ACS Omega 5, 11595–11604 (2020). https:\/\/doi.org/10.1021/acsomega.0c00833],
  [Veziroglu, S., Ghori, M.Z., Kamp, M., Kienle, L., Rubahn, H.G., Strunskus, T., Fiutowski, J., Adam, J., Faupel, F., Aktas, O.C.: Photocatalytic growth of hierarchical Au needle clusters on highly active TiO2 thin film. Adv. Mater. Interfaces 5, 1–7 (2018). https:\/\/doi.org/10.1002/admi.201800465],
  [Yu, Y., He, T., Guo, L.L.L., Yang, Y., Guo, L.L.L., Tang, Y., Cao, Y.: Efficient visible-light photocatalytic degradation system assisted by conventional Pd catalysis. Sci. Rep. 5, 1–7 (2015). https:\/\/doi.org/10.1038/srep09561],
  [Safajou, H., Khojasteh, H., Salavati-Niasari, M., Mortazavi-Derazkola, S.: Enhanced photocatalytic degradation of dyes over graphene/Pd/TiO2 nanocomposites: TiO2 nanowires versus TiO2 nanoparticles. J. Colloid Interface Sci. 498, 423–432 (2017). https:\/\/doi.org/10.1016/j.jcis.2017.03.078],
  [Kusmierek, E.: A CeO2 semiconductor as a photocatalytic and photoelectrocatalytic material for the remediation of pollutants in industrial wastewater: A review. Catalysts 10, 1–54 (2020). https:\/\/doi.org/10.3390/catal10121435],
  [Bahruji, H., Bowker, M., Davies, P.R., Pedrono, F.: New insights into the mechanism of photocatalytic reforming on Pd/TiO2. Appl. Catal. B Environ. 107, 205–209 (2011). https:\/\/doi.org/10.1016/j.apcatb.2011.07.015],
  [Ajmal, A., Majeed, I., Malik, R.N., Idriss, H., Nadeem, M.A.: Principles and mechanisms of photocatalytic dye degradation on TiO_2 based photocatalysts: a comparative overview. RSC Adv. 4, 37003–37026 (2014). https:\/\/doi.org/10.1039/C4RA06658H],
  [Kočí, K., Obalová, L., Matějová, L., Plachá, D., Lacný, Z., Jirkovský, J., Šolcová, O.: Effect of TiO2 particle size on the photocatalytic reduction of CO2. Appl. Catal. B Environ. 89, 494–502 (2009). https:\/\/doi.org/10.1016/j.apcatb.2009.01.010],
  [Ghori, M.Z., Veziroglu, S., Henkel, B., Vahl, A., Polonskyi, O., Strunskus, T., Faupel, F., Aktas, O.C.: A comparative study of photocatalysis on highly active columnar TiO2 nanostructures in-air and in-solution. Sol. Energy Mater. Sol. Cells 178, 170–178 (2018)],
  [Zhou, J., Cheng, Y., Yu, J.: Preparation and characterization of visible-light-driven plasmonic photocatalyst Ag/AgCl/TiO2 nanocomposite thin films. J. Photochem. Photobiol. A Chem. 223, 82–87 (2011). https:\/\/doi.org/10.1016/j.jphotochem.2011.07.016],
  [Schneider, J., Matsuoka, M., Takeuchi, M., Zhang, J., Horiuchi, Y., Anpo, M., Bahnemann, D.W.: Understanding TiO2 photocatalysis: mechanisms and materials. Chem. Rev. 114, 9919–9986 (2014)],
  [Ma, J., Guo, X., Zhang, Y., Ge, H.: Catalytic performance of TiO2at Ag composites prepared by modified photodeposition method. Chem. Eng. J. 258, 247–253 (2014). https:\/\/doi.org/10.1016/j.cej.2014.06.120],
  [Ayati, A., Ahmadpour, A., Bamoharram, F.F., Tanhaei, B., Mänttäri, M., Sillanpää, M.: A review on catalytic applications of Au/TiO2 nanoparticles in the removal of water pollutant. Chemosphere 107, 163–174 (2014)],
  [Tossi, C., Hällström, L., Selin, J., Vaelma, M., See, E., Lahtinen, J., Tittonen, I.: Size- and density-controlled photodeposition of metallic platinum nanoparticles on titanium dioxide for photocatalytic applications. J. Mater. Chem. A 7, 14519–14525 (2019). https:\/\/doi.org/10.1039/c8ta09037h],
  [Lee, Y., Kim, E., Park, Y., Kim, J., Ryu, W.H., Rho, J., Kim, K.: Photodeposited metal-semiconductor nanocomposites and their applications. J. Mater. 4, 83–94 (2018). https:\/\/doi.org/10.1016/j.jmat.2018.01.004],
  [Veziroglu, S., Obermann, A.-L., Ullrich, M., Hussain, M., Kamp, M., Kienle, L., Leißner, T., Rubahn, H.-G., Polonskyi, O., Strunskus, T. et al.: Photodeposition of Au nanoclusters for enhanced photocatalytic dye degradation over TiO_2 thin film. ACS Appl. Mater. Interfaces 12, 14983–14992. https:\/\/doi.org/10.1021/acsami.9b18817],
  [Wenderich, K., Mul, G.: Methods, mechanism, and applications of photodeposition in photocatalysis: a review. Am. Chem. Soc. 116, 14587–14619 (2016)],
  [Hanaor, D.A.H., Sorrell, C.C.. Review of the anatase to rutile phase transformation. J. Mater. Sci. 46, 855–874 (2010). https:\/\/doi.org/10.1007/S10853-010-5113-0],
  [Taherniya, A., Raoufi, D.: The annealing temperature dependence of anatase TiO2 thin films prepared by the electron-beam evaporation method. Semicond. Sci. Technol. 31, (2016). https:\/\/doi.org/10.1088/0268-1242/31/12/125012],
  [Siah, W.R., Lintang, H.O., Shamsuddin, M., Yuliati, L.: High photocatalytic activity of mixed anatase-rutile phases on commercial TiO2 nanoparticles. IOP Conf. Ser. Mater. Sci. Eng. 107, 012005 (2016). https:\/\/doi.org/10.1088/1757-899X/107/1/012005],
  [Zheng, S.K., Xiang, G., Wang, T.M., Pan, F., Wang, C., Hao, W.C.: Photocatalytic activity studies of TiO2 thin films prepared by r.f. magnetron reactive sputtering. Vacuum 72, 79–84 (2003). https:\/\/doi.org/10.1016/S0042-207X(03)00104-0],
  [Wang, Y.-H., Rahman, K.H., Wu, C.-C., Chen, K.-C.: A review on the pathways of the improved structural characteristics and photocatalytic performance of titanium dioxide (TiO2) thin films fabricated by the magnetron-sputtering technique. Catalysts 10, 598 (2020). https:\/\/doi.org/10.3390/catal10060598],
  [Lee, M.K., Park, Y.C.: Super-hydrophilic anatase TiO2 thin film in-situ deposited by DC magnetron sputtering. Thin Solid Films 638, 9–16 (2017). https:\/\/doi.org/10.1016/j.tsf.2017.07.046],
  [Wang, Q.M., Zhang, T.F., Kwon, S.H., Kim, K.H.: Fabrication of TiO_2 films on glass substrates by a pulsed DC reactive magnetron sputtering. Appl. Mech. Mater. 71–78, 5050–5053 (2011). https:\/\/doi.org/10.4028/www.scientific.net/AMM.71-78.5050],
  [Henkel, B., Vahl, A., Aktas, O.C., Strunskus, T., Faupel, F.: Self-organized nanocrack networks: a pathway to enlarge catalytic surface area in sputtered ceramic thin films, showcased for photocatalytic TiO2. Nanotechnology 29, 35703 (2018). https:\/\/doi.org/10.1088/1361-6528/aa9d35],
  [Zhang, W., Zhu, S., Li, Y., Wang, F.: Photocatalytic property of TiO2 films deposited by pulsed DC magnetron sputtering. J. Mater. Sci. Technol. 20, 31–34 (2004)],
  [Kavaliunas, V., Sestakauskaite, A., Sriubas, M., Laukaitis, G.: Influence of deposition parameters on the structure of TiO2 thin films prepared by reactive magnetron sputtering technique. Lect. Notes Netw. Syst. 53, 49–57 (2019). https:\/\/doi.org/10.1007/978-3-319-99834-3_7],
  [Bersani, D., Lottici, P.P., Ding, X.-Z.: Phonon confinement effects in the Raman scattering by TiO2 nanocrystals. Appl. Phys. Lett. 72, 73 (1998). https:\/\/doi.org/10.1063/1.120648],
  [Lee, S.H., Yamasue, E., Okumura, H., Ishihara, K.N.: Effect of oxygen and nitrogen concentration of nitrogen doped TiOx film as photocatalyst prepared by reactive sputtering. Appl. Catal. A Gen. 371, 179–190 (2009). https:\/\/doi.org/10.1016/J.APCATA.2009.10.011],
  [Zeman, P., Takabayashi, S.: Effect of total and oxygen partial pressures on structure of photocatalytic TiO2 films sputtered on unheated substrate. Surf. Coatings Technol. 153, 93–99 (2002). https:\/\/doi.org/10.1016/S0257-8972(01)01553-5],
  [Zhang, W., Li, Y., Zhu, S., Wang, F.: Influence of argon flow rate on TiO2 photocatalyst film deposited by dc reactive magnetron sputtering. Surf. Coat. Technol. 182, 192–198 (2004). https:\/\/doi.org/10.1016/J.SURFCOAT.2003.08.050],
  [Laha, P., Panda, A.B., Mahapatra, S.K., Barhai, P.K., Das, A.K., Banerjee, I.: Development of rf plasma sputtered Al2O3–TiO2 multilayer broad band antireflecting coatings and its correlation with plasma parameters. Appl. Surf. Sci. 258, 2275–2282 (2012). https:\/\/doi.org/10.1016/J.APSUSC.2011.09.118],
  [Liu, B., Zhao, X., Zhao, Q., Li, C., He, X.: The effect of O2 partial pressure on the structure and photocatalytic property of TiO2 films prepared by sputtering. Mater. Chem. Phys. 90, 207–212 (2005). https:\/\/doi.org/10.1016/J.MATCHEMPHYS.2004.10.038],
  [Vahl, A., Dittmann, J., Jetter, J., Veziroglu, S., Shree, S., Ababii, N., Lupan, O., Aktas, O.C., Strunskus, T., Quandt, E., et al.: The impact of O2/Ar ratio on morphology and functional properties in reactive sputtering of metal oxide thin films. Nanotechnology 30, 235603 (2019). https:\/\/doi.org/10.1088/1361-6528/ab0837],
  [Singhal, N., Kumar, U.: Noble metal modified TiO2: selective photoreduction of CO2 to hydrocarbons. Mol. Catal. 439, 91–99 (2017). https:\/\/doi.org/10.1016/J.MCAT.2017.06.031],
  [Veziroglu, S., Ghori, M.Z., Obermann, A.L., Röder, K., Polonskyi, O., Strunskus, T., Faupel, F., Aktas, O.C.: Ag nanoparticles decorated TiO2 thin films with enhanced photocatalytic activity. Phys. Status Solidi Appl. Mater. Sci. 216, 1–6 (2019). https:\/\/doi.org/10.1002/pssa.201800898],
  [Li, H., Wu, J., Yin, Z., Zhang, H.: Preparation and applications of mechanically exfoliated single-layer and multilayer MoS2 and WSe2 nanosheets. Acc. Chem. Res. 47, 1067–1075 (2014). https:\/\/doi.org/10.1021/AR4002312],
  [Veziroglu, S., Ullrich, M., Hussain, M., Drewes, J., Shondo, J., Strunskus, T., Adam, J., Faupel, F., Aktas, O.C.: Plasmonic and non-plasmonic contributions on photocatalytic activity of Au-TiO2 thin film under mixed UV–visible light. Surf. Coat. Technol. 389, 125613 (2020). https:\/\/doi.org/10.1016/j.surfcoat.2020.125613],
  [Mendoza-Diaz, M.I., Cure, J., Rouhani, M.D., Tan, K., Patnaik, S.G., Pech, D., Quevedo-Lopez, M., Hungria, T., Rossi, C., Estève, A.: On the UV-visible light synergetic mechanisms in Au/TiO2 hybrid model nanostructures achieving photoreduction of water. J. Phys. Chem. C 124, 25421–25430 (2020). https:\/\/doi.org/10.1021/acs.jpcc.0c08381],
  [Miquelot, A., Debieu, O., Rouessac, V., Villeneuve, C., Prud’homme, N., Cure, J., Constantoudis, V., Papavieros, G., Roualdes, S., Vahlas, C.: TiO2 nanotree films for the production of green H2 by solar water splitting: from microstructural and optical characteristics to the photocatalytic properties. Appl. Surf. Sci. 494, 1127–1137 (2019). https:\/\/doi.org/10.1016/J.APSUSC.2019.07.191],
  [Vahl, A., Veziroglu, S., Henkel, B., Strunskus, T., Polonskyi, O., Aktas, O.C., Faupel, F.: Pathways to tailor photocatalytic performance of TiO2 thin films deposited by reactive magnetron sputtering. Materials (Basel). 12, 2840 (2019). https:\/\/doi.org/10.3390/ma12172840],
  [Grätzel, M.: Heterogenous Photochemical Electron Transfer. CRC Press (2018). ISBN 9781351073202],
  [Guo, Y., Siretanu, I., Zhang, Y., Mei, B., Li, X., Mugele, F., Huang, H., Mul, G.: PH-dependence in facet-selective photo-deposition of metals and metal oxides on semiconductor particles. J. Mater. Chem. A 6, 7500–7508 (2018). https:\/\/doi.org/10.1039/c8ta00781k],
  [Wenderich, K., Mul, G.: Methods, mechanism, and applications of photodeposition in photocatalysis: a review. Chem. Rev. 116, 14587–14619 (2016). https:\/\/doi.org/10.1021/acs.chemrev.6b00327],))
