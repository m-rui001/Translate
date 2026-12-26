#import "../template.typ": *

= 第 3 章　肿瘤治疗电场的热效应研究：胶质母细胞瘤治疗

#align(center)[#set par(first-line-indent: 0pt, justify: false)
  #text(size: 9.8pt, style: "italic", fill: luma(70))[Nichal Gentilal、Ricardo Salvador、Pedro Cavaleiro Miranda]]

== 1　引言

=== 1.1　电磁辐射与物质

电磁（EM）辐射与生物组织之间的相互作用长期以来一直是研究的主题。众所周知，这些相互作用的影响取决于场的强度、频率和持续时间等因素。由于可能产生的结果范围广泛，电磁辐射已被用于非常不同的领域。

在医学上，诸如经颅磁刺激 (TMS)、经颅交流电刺激 (tACS) 和经颅/经皮脊髓直流电刺激 (tDCS/tsDCS) 等低频范围 (\< 10 kHz) 的技术用于诊断和治疗一些神经和精神疾病。随着频率的增加，这些场在细胞水平上的主要作用不再是膜去极化，因此不会发生刺激。

随着波长变短，医疗应用开始发生变化。例如，几 MHz 或更高的频率通常用于在磁共振成像 (MRI) 和微波成像 (MWI) 等技术中生成人体解剖图像。在其他医疗程序中，例如热疗和消融技术，主要目标不是诊断，而是通过使肿瘤细胞过热来杀死它们。

对于高于可见光的频率，电磁辐射足以电离细胞并影响化学键。这种类型的辐射在癌症治疗中最有价值，其中放射治疗等技术是基于这种类型的相互作用而开发的。此类辐射的另一个常见应用是诊断（例如 X 射线成像、乳房 X 线摄影、计算机断层扫描 (CT) 等）。

在数百kHz区域存在一个频率范围，该频率范围太高而无法刺激组织，但太低而无法导致温度显着升高。直到本世纪初，人们普遍认为这种频率的场对组织没有任何生物效应，因此，它们在医学目的上实际上被忽视了。然而，2004年Kirson等人的体外研究。\[1\] 首次揭示了此类辐射的潜在应用：破坏癌细胞复制。这些发现催生了一种新的癌症治疗技术，称为肿瘤治疗电场（TTFields）。

=== 1.2　肿瘤治疗电场

TTField 包括施加频率在 100 至 500 kHz 之间的交变电场 (EF)。该技术的作用机制尚未完全了解。第一个假设提出了两阶段作用：在中期，这些场可以通过作用于细胞的高极性结构来破坏有丝分裂纺锤体的形成，而在胞质分裂期间，它们可以通过导致膜起泡来影响正确的细胞分裂\[1, 2\]。然而，最近的研究提出了一些计算，表明这些假设可能无法完全解释 TTFields 如何影响有丝分裂过程 \[3\]，并且自 \[4, 5\] 以来已经提出了新的可能机制。后者的一个例子是 Berkelmann 等人所做的计算。\[5\]提出，沉积在卵裂沟处的高能量可能会通过在末期和胞质分裂期间使肿瘤细胞过热来杀死肿瘤细胞。尽管存在这些不确定性，但在肿瘤床处诱导以实现抗有丝分裂作用的最小 EF 强度已确定为 1 V/cm。此外，在两个垂直方向交替施加这些场也被证明可以增加靶向细胞的数量\[1\]。

根据 EF-11 \[6\] 和 EF-14 \[7, 8\] 临床试验的结果，TTField 分别获得 FDA 批准用于治疗复发性和新诊断的多形性胶质母细胞瘤 (GBM) 病例。最近，STELLAR 临床试验 \[9\] 的结果表明，当该技术与化疗联合应用时，治疗效果有所改善，TTFields 也被批准用于治疗恶性胸膜间皮瘤。

对这些试验结果的事后分析可以确定一些可能影响治疗结果的最重要因素。Ballo等人详细分析了TTFields抑制效果与肿瘤部位电场强度之间的关系。\[10\] 使用来自 EF-14 试验的数据。在本研究中，瘤床 EF 较高的患者的中位总生存期 (OS) 和无进展生存期 (PFS) 显着较高。这证实了 Kirson 等人的研究中在体外细胞培养中已经观察到的情况。\[1\]。另一方面，其他研究调查了治疗时间与 OS 和 PFS 之间的相关性。坎纳等人。\[11\] 表明，对于复发性 GBM 患者，每天至少 75% 的依从性可以带来显着更好的治疗结果。在新诊断的 GBM 病例中，TTFields 与替莫唑胺联合应用，该值下降至 50%，如 \[12\] 中所述。Giladi 等人的研究进一步支持了延长治疗时间的想法。\[13\]其中表明，缓慢分裂的细胞施加的时间越长，就越有可能受到电场的影响。尽管显然需要最大限度地延长患者接触 TTField 的时间，但解决该技术如何影响生物组织也很重要，因为焦耳效应导致温度升高。这项工作的目的是量化这些上升并使用真实的头部模型预测热影响。此外，我们还根据我们获得的结果提出了应用这些领域的新的可能方法。

=== 1.3　Optune 设备

Optune (https:\/\/www.optune.com) 是 Novocure (https:\/\/www.novocure.com) 开发的用于使用 TTFields 治疗 GBM 的设备。它由连接到四个成对工作的换能器阵列的 EF 发生器组成。使用 NovoTAL 系统将阵列战略性地放置在患者剃光的头皮上，以增加肿瘤处的电场。这款经 FDA 批准的软件使用 MR 图像，通过调整配对阵列的配置来创建个性化治疗图。Wenger 等人的工作清楚地表明了个性化规划的重要性。\[14\]。在这项计算研究中，当阵列专门针对每位患者进行调整时，肿瘤处的最大电场几乎增加了一倍。Korshoej 等人进一步证实了这些结论。\[15\]其中作者评估了不同肿瘤位置的最佳阵列定位。

每个阵列由带有温度传感器的 3 × 3 互连传感器矩阵组成。每个换能器都是一个直径为 18 毫米、厚度为 1 毫米的陶瓷盘。Optune 器件工作频率为 200 kHz，在两个垂直方向交替注入约 900 mA 的电流幅度，切换时间为 1 s。为了让电流从电容式传感器流向头皮，在它们之间使用了一层薄薄的导电水凝胶。

正如 Lacoutre 等人在多篇著作 \[2,6,7,8\] 中所指出的和总结的那样。\[16\]，皮肤反应的发生是迄今为止报道的 TTFields 治疗期间的主要副作用。这些可能是由于使用水凝胶、水分、剃须或阵列移除造成的机械创伤而对皮肤产生化学刺激所致。为了避免灼伤，Optune 控制注入电流，将传感器温度保持在 41 °C 以下。

== 2　方法

=== 2.1　逼真的人体头部模型

使用真实的人体头部模型来进行此处介绍的研究。\[17\] 详细描述了创建该模型来研究 tCS 期间皮层电场的情况。简而言之，从 BrainWeb 检索分辨率为 1 × 1 × 1 mm #super[3] 的 Colin27 模板的 MR 图像。使用 BrainSuite 进行分割，结果创建了五种不同的表面网格来划分不同的组织：头皮、颅骨、脑脊液 (CSF)、灰质 (GM) 和白质 (WM)。然后使用 Mimics 进行一些修正和模型改进。后者包括表示眶上裂和视孔，以及添加被认为充满脑脊液的侧脑室。

\[18\] 中描述了该模型对 TTFields 研究的适应。不久，在 Mimics 的模型操作过程中，在大脑右半球靠近侧脑室的位置添加了一个虚拟损伤，该损伤与头部前部和后部区域的距离大致相同。该病变旨在代表 GBM 肿瘤，由两个同心球组成：一个代表坏死核心，直径为 1.4 厘米，另一个代表活性壳，直径为 2 厘米。在此阶段，四个换能器阵列也被添加到模型中。一对放置在头部的前部和后部区域（AP 配置），另一对放置在左右颞部和顶叶区域（LR 配置）。尽管该阵列定位并未针对该虚拟病变进行优化，但它代表了真实患者的可能布局。为了填充换能器和头皮之间的间隙，模型中添加了一层不同厚度（中值 0.7 毫米）的凝胶。进行这些修改后，生成了体积网格（图 1），它由大约 2.3 × 10 #super[6] 四面体单元组成，平均单元质量为 0.50。然后将该网格导入 COMSOL Multiphysics 中以运行模拟。

#figimg("1", [顶部：真实人体头部模型的网格的部分表示。底部：冠状（左）、矢状（中）和轴向（右）切过虚拟病变的中心质量。每种颜色代表不同的组织：头皮（橙色）、颅骨（蓝色）、脑脊液（黄色）、灰质（灰色）、白质（绿色）、肿瘤外壳（棕色）和肿瘤坏死核心（红色）。眼睛和视孔没有颜色], "figures/ch03_fig1.jpg", width: 84%)

=== 2.2　TTFields 中的传热：相关机制

在正常生理条件下，人体核心温度在各种环境条件下都保持在36℃至37.5℃之间\[19\]。相比之下，皮肤温度会随着周围环境的变化而发生显着变化。事实上，热量从最内部的器官和组织流到皮肤，然后消散到空气中\[20\]。

热量产生和热量损失之间的相互作用是一个复杂的系统，使身体能够自我调节以维持其活动。本节概述了接受 TTFields 治疗的患者最重要的传热机制。在这种情况下，主要的冷却机制包括传导、对流、汗水、辐射和血液灌注。另一方面，有两种主要机制导致组织温度升高：代谢活动和焦耳效应。如前所述，后者的重要性是该疗法所需的高日常依从性的结果。因此，通过考虑所有这些机制并评估它们对温度分布的相对贡献来预测可能的热危害。

==== 2.2.1　传导

热传导可以被视为涉及原子和分子运动的过程\[21\]。当两个接触的物体之间存在温差时，热量会通过振动和碰撞从能量最高的粒子流向能量较低的粒子。表征该过程的速率方程称为傅立叶定律：

#eq("1", $ F = - k nabla T $)

其中 F (W/m #super[2]) 为热通量，k (W/(m· #super[°] C)) 为热导率，T (#super[°] C) 为温度。这是能量从最内部组织流向最表层组织的主要过程。对于我们考虑的头部组织，导热系数最低的是头皮（0.34 W/(m·#super[°] C)），最高的是颅骨（1.16 W/(m·#super[°] C)）。

==== 2.2.2　对流

当运动的流体与不同温度的边界表面接触时，就会发生通过对流的热传递。这种机制是两个不同过程共同作用的结果\[21\]：随机分子运动（即扩散）和流体的整体运动（平流）。描述这种现象的速率方程是：

#eq("2", $ F = h (T_(upright("surface")) - T_(upright("fluid"))) $)

其中 h (W/(m #super[2] · #super[°] C)) 是对流系数，T #sub[surface] 和 T #sub[fluid] 分别是边界表面和流体温度 (°C)。当头皮、传感器和凝胶与较冷的空气接触时，这种机制可以降低它们的温度。我们认为头皮的 h = 4 (W/(m #super[2] · #super[°] C)) 和覆盖阵列的医用胶带 h = 0.25 (W/(m #super[2] · #super[°] C))。还有另外两个区域可以发生对流：血液和每个灌注组织之间（这将在下面讨论）以及脑脊液和邻近组织（GM 和颅骨）之间。大脑和脑脊液之间的热交换仍在研究中\[22\]。这两种组织之间非常大的表面接触在维持大脑的热安全以及提供结构和生化支持方面发挥着重要作用\[23\]。尽管如此，大脑和脑脊液之间的分子扩散非常有限\[24\]，并且几乎没有任何研究描述脑脊液平流在大脑温度控制中的作用。还需要进一步的研究来表征颅骨和脑脊液之间对流的重要性。

==== 2.2.3　辐射

当物体处于非零温度时，就会发生通过辐射进行的热传递。对于给定的室温，净辐射损耗（以 W/m #super[2] 为单位）由下式给出：

#eq("3", $ F = epsilon sigma (T_(upright("surface"))^4 - T_(upright("room"))^4) $)

其中，ε 表示表面发射率（无单位），σ 是 Stefan-Boltzmann 常数 (5.67 × 10 #super[−8] W/(m #super[2] · K #super[4]))，T 是以 K 为单位的温度。根据维恩位移定律，体温辐射造成的能量损失属于红外区域。辐射对于暴露于环境的所有表面（头皮、凝胶和换能器）都很重要。

==== 2.2.4　汗水

在炎热的环境下，当环境温度高于皮肤温度时，出汗是身体散热的唯一途径\[20\]。正常情况下，出汗量约为每天 600-700 毫升 \[19\]，但该值可能会根据环境、体力活动和生理条件而变化。

长期以来，人们一直在寻找一个能够真实模拟汗液流失的方程。第一次尝试无法令人满意地预测实际条件范围内的这些损失，无论是环境条件还是考虑到所有剩余的重要能源过程。夏皮罗方程 \[25\] 通常被认为是第一个正确模拟全身汗液流失对运动、环境和服装的响应的数学表达式。在他们的研究中，34 名热适应对象穿着不同的服装，在不同的环境中在跑步机上行走。获得的数据使作者能够推导出以下汗液损失方程：

#eq("4", $ upright("Sweating") med upright("rate") med (upright("W") \/ upright("m")^2) = 18.7 times E_(upright("req")) times (E_(upright("m") upright("ax")))^(- 0.455) $)

其中 E #sub[req] (W/m #super[2]) 是维持热平衡所需的蒸发冷却，E #sub[max] (W/m #super[2]) 是环境的最大蒸发能力。这两个量都在\[26\]中定义。为了产生冷却效果，E #sub[max] 应高于 E #sub[req]，通常情况下是这样。在某些情况下，当空气蒸气压过高时，例如在潮湿的条件下，皮肤蒸气压和湿润面积的增加不足以使身体冷却，从而发生热量储存。在数学上，E #sub[req] 定义为：

#eq("5", $ E_(upright("req")) med (upright("W") \/ upright("m")^2) = [M_(upright("net")) + (R + C)] \/ 1.8 $)

M #sub[net] (W) 是代谢热负荷，由身体总代谢率（M，以 W 为单位）与受试者在跑步机上行走所做的外部功之间的差异得出。因子 1.8 代表人体的平均表面积（单位为 m #super[2]）。

#eq("6", $ M_(upright("net")) med ( W ) = M - (0.098 med m_t times v times G) $)

在前面的方程中，m #sub[t] 是受试者的质量（单位为 kg），v 是行走速度（单位为 m/s），G 是实验期间跑步机的等级（单位为 %）。值 0.098 是转换因子（以 m/s 为单位）。作者计算的代谢率如下：

#eq("7", $ M "(W)" = m_t [(2.7 + 3.2 (v - 0.7)^(1.65)) + G (0.23 + 0.29 (v - 0.7))] $)

静止时（即，当 v = 0 m/s 时），M 假定为 105 W。

由辐射和对流引起的环境热负荷 (R + C)（以 W 为单位）定义为：

#eq("8", $ (R + C) med ( W ) = (11.6 / upright("clo")) (T_(upright("air")) - T_(upright("skin"))) $)

在前一个表达式中，clo 代表受试者衣服的总热阻，这是本实验感兴趣的一个因素。值为零对应于赤身裸体的人，而 clo = 1 是在 21 °C、空气流动为 0.1 m/s、湿度小于 50% 的房间内保持人舒适休息所需的衣物隔热值。该参数和不同服装的典型值可以在\[27\]中找到。

另一方面，方程中的 E #sub[max] (4) 由下式给出：

#eq("9", $ E_(upright("m") upright("ax")) (upright("W") \/ upright("m")^2) = 25.5 / 1.8 med (i_m / upright("clo")) (P_(upright("skin")) - P_(upright("air"))) $)

P #sub[skin] 和 P #sub[air] 分别是皮肤和空气中的蒸气压（以毫米汞柱为单位）。与 clo 因子类似，衣服的渗透性指数 i #sub[m] 也取决于受试者的衣服 \[26\]。值为零表示织物不渗透，而值 1 表示所有湿气都穿过材料。

Shapiro 及其同事推导出的汗液方程适用于 20 至 54 °C 的环境温度和 10% 至 90% 的相对湿度。此外，E #sub[req] 的值范围限制在 50 到 360 W/m #super[2] 之间，而 E #sub[max] 的有效范围在 20 到 525 W/m #super[2] 之间。20 多年来，该方程主要用于预测出汗量。然而，最近的一项研究 \[28\] 表明它可能高估了预测值。Gonzalez 等人在更广泛的条件下进行了额外的实验测试，并推导出了校正方程。\[28\]：

#eq("10", $ upright("Corrected") med upright("Shapiro")' upright("s") med upright("equation") med (upright("g") \/ (upright("m")^2 dot.c upright("h"))) = 147 med exp med (0.0012 times upright("OSE")) $)

其中 h 表示小时，OSE 表示原始夏皮罗方程（单位为 g/(m #super[2] · h)）。要将结果转换为 W/m #super[2]，需要将上式中获得的值乘以水的潜热（37 °C 时为 2410 J/g），再乘以 1/3600 h/s。事实证明，这一修正将结果的准确性提高了 58%。此外，还设计了一个新的汗液方程：

#eq("11", $ upright("Gonzalez")' upright("s") med upright("s") upright("weating") med upright("equation") med (upright("g") \/ (upright("m")^2 dot.c upright("h"))) = 147 + 1.527 times E_(upright("req")) - 0.87 times E_(upright("m") upright("ax")) $)

事实证明，最后一个方程在预测出汗量方面更加准确（65%）。最后两个方程适用于 15 至 46 °C 之间的环境温度、0.27 至 4.45 kPa 之间的水蒸气压力以及 0.4–2.5 m/s 的风速。

TTFields 患者出汗并不是一种不典型的情况 \[16\]。当环境炎热潮湿或患者戴着假发遮盖阵列时会观察到这种现象。出汗是冷却头部的另一种方式。尽管小汗腺的数量因头皮区域而异，但人们普遍认为前额的小汗腺密度较高\[29\]。因此，这也是出汗时降温最快的区域。然而，由于前面讨论的其他方面，并非所有汗水都通过蒸发直接转移到环境中。

==== 2.2.5　新陈代谢

新陈代谢可以定义为身体维持其功能和对外界刺激做出反应的细胞中发生的必要化学反应。此过程的结果是释放热量。细胞的基础代谢率与体育锻炼和额外化学反应的代谢率之和就是机体的最终代谢率\[19\]。特别是对于头部组织来说，由于大脑的活动，这种机制可以显着导致温度升高，而大脑是一个代谢要求很高的器官。它占人体总葡萄糖消耗量的 25%，约占总耗氧量的 20% \[23\]。毫不奇怪，在我们的模型中，GM 的代谢率最高（16,229 W/m #super[3]），而 CSF 的代谢率最低（0 W/m #super[3]）。

==== 2.2.6　血液灌注

当体温过高时，血管舒张是散热的主要机制之一，同时出汗和产热减少\[19\]。例如，血管舒张可以使皮肤的热交换增加 8 倍 \[19\]。如前所述，这种冷却机制背后的物理过程是血液和灌注组织之间的对流。Pennes \[30\] 推导了一个数学表达式来表达每个组织的血液灌注：

#eq("12", $ upright("Blood") med upright("perfusion") med (upright("W") \/ upright("m")^3) = omega_b rho_b c_b (T_b - T) $)

其中，ω 是组织的血液灌注速率 (s #super[−1])，ρ 是密度 (kg/m #super[3])，c 是比热 (J/(kg· #super[°] C))，T 是温度 (#super[°] C)。下标b代表血液。由于大脑是需要较多能量的器官，因此也是血液灌注量最高的器官。我们认为 GM 和 WM 的灌注速率分别为 0.0133 s #super[−1] 和 0.0037 s #super[−1]。

==== 2.2.7　焦耳热

当导电介质的两个区域之间存在电势差时，就会发生焦耳热，也称为欧姆热。电子与周围环境发生碰撞，并以热的形式发生能量传递。从数学上讲，该术语可以表示为：

#eq("13", $ upright("Joule") med upright("heating") med (upright("W") \/ upright("m")^3) = bold(J) dot.c bold(E) = sigma lr(|lr(|bold(E)|)|)^2 $)

其中 J 是电流密度矢量 (A/m #super[2])，E 是电场矢量 (V/m)，σ 是电导率 (S/m)。在 TTFields 中，需要最大化肿瘤床处的 EF 强度以及患者接受场的时间不可避免地导致温度升高，这可能对组织产生重大影响。

=== 2.3　TTFields 中的传热：Pennes 方程

Pennes 方程 \[30\] 用于获得作为空间和时间函数的温度分布。该方程是根据人体前臂温度的实验测量得出的，定义为：

#eq("14", $ rho c frac(partial T, partial t) = underbrace(nabla dot.c (k nabla T), upright("Conduction")) + underbrace(omega_b rho_b c_b (T_b - T), upright("Blood") med upright("perfusion")) + underbrace(Q_m, upright("Metabolic") med upright("heat")) + underbrace(bold(J) dot.c bold(E), upright("Joule") med upright("heat") upright("ing")) $)

该方程已考虑了先前讨论的一些传热机制。剩余的热过程（对流、辐射和汗水）在边界处被考虑。更具体地说，我们考虑通过辐射和对流进行的能量交换发生在头皮、换能器和凝胶的外边界上。

在我们的模型中，没有显示覆盖阵列的医用胶带。在真实的患者中，这种粘合剂覆盖了头皮的很大一部分，因此它改变了与环境能量交换的速率。为了最大限度地减少与缺乏代表性相关的误差，我们为换能器和凝胶选择了接近医用胶带的发射率和对流因子值。如前所述，TTFields 患者可能会出汗以降低头皮温度升高，但其中一些能量可能不会转移到环境中。医用胶带的织物可以保留一些汗液，因此水凝胶成分可能会发生变化。由于所有这些不确定性以及没有方程可以预测头部出汗冷却的事实，我们选择对整个头皮使用基于冈萨雷斯汗液方程的常数值 (125 W/m #super[2])，除了被凝胶和传感器覆盖的地方。

=== 2.4　模拟条件

TTFields 治疗中使用的频率为 200 kHz，处于电磁波长明显大于人体头部尺寸的频率范围内，这使我们能够使用麦克斯韦方程组的电准静态近似。在这种近似下，可以使用拉普拉斯方程计算电势。COMSOL Multiphysics 中使用 AC/DC 模块（电流、频域研究）来获取 AP 配置打开时的电场分布。前阵列和后阵列之间的电位差 (V #sub[AP]) 定义为振幅为 900 mA 的电流在两个阵列之间通过。在我们的模型中，这对应于 V #sub[AP] = 91.8 V。这项研究在具有 2 × 4 核 CPU（Intel Xeon W5580 \@ 3.2 GHz）和 48 GB RAM 的工作站中花费了大约 8 小时。求解器的相对容差设置为 10 #super[−6]。在模拟结束时，我们获得了总功率密度空间图，该图代表了该配置对焦耳效应的贡献。

然后使用传热模块（电磁加热、焦耳加热、频率瞬态研究）来计算应用 LR 配置时的电场分布，并预测温度升高。与之前的研究类似，在左右阵列之间定义了固定电位差 (V#sub[LR] = 68.2 V)，以确保注入 900 mA 的电流。

关于焦耳热项，方程的最后一项。(14)，在两项研究耦合后，每秒交替获取 AP 和 LR 配置的贡献。在上述工作站中，每次 360 秒的模拟大约需要 22 小时。我们还假设所有物理性质都是各向同性且均匀的。分配给每种组织和材料的值是在广泛的文献回顾后选择的。有关这些值以及如何进行研究的更多详细信息可以在 \[31\] 中找到。

== 3　结果

=== 3.1　肿瘤处的占空比和有效电场

在我们的第一项工作 \[31\] 中，我们预测了 TTField 的热影响并量化了 Optune 的占空比。我们将后者定义为每个配置的开启时间除以它可以传递磁场的最大时间，并假设只要任何传感器的平均温度达到截止温度，电流就会完全关闭。我们认为这个临界值为 40.4 °C，因为它对应于 41 °C 时传感器体积的大约 5%，我们假设这是温度传感器占据的体积。在这项工作中，我们没有考虑通过汗水损失的热量。我们的模拟表明，有一个传感器的温度比其他 35 个传感器（最重要的传感器或 MST）更快地达到阈值温度。因此，它是控制是否注入电流的因素。特别是在我们的头部模型中，传感器位于前阵列、上排、左侧 (ASL)。毫不奇怪，它也是注入电流最多的传感器之一（约 131 mA，见图 2）。每个阵列都可以看到一个等势面，其中更多的电流通过外部换能器注入，这种现象通常称为边缘效应\[32\]。

#figimg("2", [注入每个传感器的绝对电流。每个阵列都可以被视为等势表面，随着更多电流注入外部换能器，边缘效应变得明显。所有值均以 mA 为单位], "figures/ch03_fig2.jpg", width: 84%)

根据我们的结果，Optune 的操作方式可以概括如下：在治疗开始时，电流在两个垂直方向交替注入。换能器的温度开始以不同的速率升高，生物组织的温度也升高。大约两分半钟后，一个传感器 (MST) 的温度超过了 40.4 °C 的安全阈值，并且两个方向上的磁场都完全关闭。然后需要大约 2-4 秒的时间将 MST 的温度降低到临界限值以下，从而再次开始注入电流。交替施加磁场 2 秒后，温度将再次超过阈值，并且将再次发生电流关闭。这代表 Optune 的间歇运行模式（图 3）。

#figimg("3", [间歇运行期间最重要传感器的温度变化。虚线代表临界温度（40.4 °C）。每次关闭后，传感器的温度大约需要 2-4 秒才能降至 40.4 °C 以下。再次开始施加电流后，大约需要 2 秒才能再次超过阈值。这些加热和冷却速率导致每种配置产生不同的占空比], "figures/ch03_fig3.jpg", width: 84%)

这导致每种配置的占空比不同。在我们的模型中，电流在 AP 方向注入的时间占最大时间的 47%，而对于 LR 配置，该值下降到 30% 左右。这意味着，平均而言，患者使用 Optune 的时间大约有 39% 用于 GBM 治疗。

为了了解肿瘤中的有效电场，我们首先计算该区域中每种配置引起的 EF 强度。我们将 ATV1 定义为高于治疗阈值 1 V/cm 的肿瘤壳体积的百分比。从图 1 中可以看出，肿瘤距离右侧阵列更近，并且与前阵列和后阵列的距离大致相同。这解释了为什么 AP 配置的 ATV1 值仅为 13%，而 LR 的 ATV1 值为 72%。遵循这个基本原理，我们可以将肿瘤壳处的有效 ATV1 (ATV1 #sub[eff]) 定义为占空比和感应电场的综合贡献：

#eqn($ upright("ATV") 1_(upright("eff"))^(upright("std")) = upright("On")_(upright("AP")) times \% upright("ATV") 1_(upright("AP")) + upright("On")_(upright("LR")) times \% upright("ATV") 1_(upright("LR")) = 0.47 times 13 \% + 0.30 times 72 \% = 27.7 \% $)

其中 On #sub[x] 是配置 x 开启的时间分数，ATV1 #sub[x] 是应用此配置时肿瘤体积高于 1 V/cm 的百分比。

=== 3.2　改善占空比

有两种可能的方法来增加有效 ATV1：通过增加肿瘤壳处的电场强度或通过增加占空比。我们通过进行不同的研究（研究 1-4）来调查这些可能性，其中我们稍微改变了 Optune 的工作方式。在这里，我们讨论改善结果的操作模式。请注意，这些结果没有考虑通过汗水损失的热量。有关更多详细信息，请参阅\[31\]。

我们首先假设将注入电流量减少 1/√2，但同时激活两个阵列，可能会通过将焦耳效应减少一半来降低温度最大值，从而增加设备的开启时间（研究 1）。这种工作模式会影响电场强度和方向，导致占空比达到 70%。然而，ATV1 减少至肿瘤壳的 45% 左右。即便如此，这导致有效 ATV1 为 31.5%，高于标准配置中观察到的 27.7%。此外，在此模式下，电流仅沿一个方向注入，因为 EF 是矢量，因此净场方向相对于标准 AP 和 LR 方向大约为 45 #super[°]。然而，可以有意地改变注入电流的相位，从而获得更多的电场方向。后一种方法可能会增加受影响细胞的数量，从而提高治疗效果\[1\]。

然后我们更改了配置之间的切换时间。目前，Optune 每秒改变施加场的方向，因为根据体外研究，这是影响细胞分裂的最佳时间。我们研究了将切换时间增加到 2 秒的影响（研究 2）。我们的结果表明，虽然这会导致温度升高，但冷却速率也会增加，因为它取决于与环境的温差。因此，这种情况下的占空比得到改善，AP 和 LR 配置分别达到 47% 和 40%。这样，有效ATV1也增加到34.9%。值得注意的是，不同于 1 秒的切换时间可能不是最适合影响 GBM 细胞有丝分裂过程的。例如，Berkelmann 等人最近的一项体外研究。\[21\]得出结论，对于BT4Ca细胞系，最大化TTFields抗增殖作用的最佳切换时间是60秒。

在我们进行的所有研究中，始终有一个传感器控制 Optune 是否注入电流。由于冷却时间和 MST 在前阵列上的位置，LR 配置的应用时间比 AP 的要少。我们假设，如果对每种配置独立进行温度控制，那么占空比将会增加。为了应用此功能，我们认为可能有两个 MST，每个配置一个。实际上，这意味着如果一种配置的传感器达到阈值温度 (40.4 °C)，我们只会关闭该特定配置，而另一种配置可以继续交替运行，直到该配置的传感器达到临界温度（研究 3）。在这些条件下，AP 配置的占空比为 47%，而 46% 的时间电流沿 LR 方向注入，导致 ATV1 有效率为 39.2%。

最后，我们尝试增加肿瘤中的电场。我们研究了如果通过在每个传感器中精确注入 100 mA 电流来避免边缘效应会发生什么（研究 4）。我们注意到，这改变了 MST，并且改善了占空比（AP：46％；LR：42％），尽管瘤床处的 ATV1 与标准操作模式相比没有显着变化。在这种情况下，$upright("ATV") 1_(upright("eff"))^(upright("std"))$ 增加到 36.7%。

每项研究的有效 ATV1 如图 4 所示。

#figimg("4", [肿瘤壳的有效体积高于1V/cm。研究 1：注入电流较少，但所有阵列同时激活。研究 2：配置之间的切换时间增加至 2 秒。研究3：每个配置的温度控制是独立进行的。研究 4：每个传感器精确获得 100 mA 电流], "figures/ch03_fig4.jpg", width: 84%)

我们的结果指出，在我们测试的假设中，改善 TTFields 治疗的最佳方法是独立但交替地控制进入阵列对的电流。这可以弥补这样一个事实：在我们的模型中，总是有一个传感器来控制设备是否施加磁场。在 Optune 中包含此功能可能意味着更改设备的硬件和软件。

随着占空比的增加，焦耳效应也会增加，与标准情况相比，这可能导致温度显着升高。在宗派中。在 3.4 和 3.5 中，我们分析了温度变化并预测了该技术的热影响。

=== 3.3　汗液的影响

在预测热影响之前，如果我们考虑通过汗水损失的热量，我们首先研究温度分布和占空比的主要差异。如前所述，除了放置换能器的区域外，我们考虑整个头皮的恒定值为 125 W/m #super[2]。在这些条件下，冷却时间减少，大约需要 2 秒才能将 MST 冷却到 40.4 °C 以下的温度。这导致 AP 和 LR 配置的占空比约为 50%。

考虑汗水的有效 ATV1 为：

#eqn($ upright("ATV") 1_(upright("eff"))^(upright("sweat")) = upright("On")_(upright("AP")) times \% upright("ATV") 1_(upright("AP")) + upright("On")_(upright("LR")) times \% upright("ATV") 1_(upright("LR")) = 0.50 times 13 \% + 0.50 times 72 \% = 42.5 \% $)

将后一个值与图 4 中显示的值进行比较，可以得出结论，向模型中添加汗液使该疗法的预测结果得到了最大的改善。鉴于这种冷却机制的重要性，改进和验证所使用的模型非常重要。此外，添加汗液损失并结合研究 1-4 所代表的不同条件并量化占空比也很有趣。

=== 3.4　温度升高

标准操作模式和不考虑出汗情况下每个组织表面的温度分布如图 5 所示。具有此附加冷却机制的每个组织表面的温度分布如图 6 所示。

#figimg("5", [Optune 标准操作模式（不考虑汗水）以及模拟结束时（360 秒）每个组织表面的温度分布。第一排，头皮；第二排，颅骨；第三排，脑脊液；第四行，大脑。请注意每行的不同比例。所有值均以 ℃ 为单位], "figures/ch03_fig5.jpg", width: 84%)

#figimg("6", [当考虑头皮出汗时，Optune 标准操作模式模拟结束时（360 秒）每个组织表面的温度分布。第一排，头皮；第二排，颅骨；第三排，脑脊液；第四行，大脑。请注意每行的不同比例。所有值均以°C为单位], "figures/ch03_fig6.jpg", width: 84%)

这两幅图清楚地显示了局部温度升高，主要是在放置传感器的区域下方。在图 5 中，左侧和右侧的温度低于图 6 中的值，因为 LR 配置的占空比也较低。尽管当考虑出汗时，两种配置的占空比都增加到近 50%，但在两种情况下每个组织达到的最高温度实际上是相同的，因为电流关闭发生在相同的温度下。鉴于由于电荷积累而在组织界面处存在电场热点\[18\]，焦耳效应在这些区域也将更加显着。因此，预计每个组织中的温度最大值出现在表面上。在图 7 中，这种表面加热在大脑表面清晰可见。尽管同时应用两种配置，但前后方向的温度升高较高，如图 6 所示。这是我们模型中阵列定位的结果。AP 配置的阵列对中心换能器之间的距离约为 20 cm，LR 配置的中心换能器之间的距离约为 17 cm。在这种情况下，第一对之间的电位差较高，以确保注入 900 mA 电流（91.8 V 与 68.2 V，两个值均为幅度），因此该阵列对附近的电场和焦耳热也会较高。这解释了为什么 MST 位于前阵列。对于其他头部模型和其他阵列布局，最重要的传感器可能不同。

#figimg("7", [当考虑出汗时，t = 360 秒时阵列下四个不同切片的大脑温度分布。请注意，温度最大值出现在传感器下方的表面处，并且快速下降至恒定值 (37 °C)。数值单位为°C], "figures/ch03_fig7.jpg", width: 84%)

=== 3.5　热影响预测

我们使用两种不同的指标来预测 TTField 的热影响：每个组织达到的最高温度以及 43 °C (CEM 43 °C) 下等效分钟数的累积数。Sapareto 和 Dewey \[33\] 将后者定义为：

#eq("15", $ upright("CEM") med 43^(zws^compose) upright("C") = sum_(i = 1)^n t_i R^(43 - T_i) $)

式中，t #sub[i] (s) 和 T #sub[i] (°C) 分别是第 i 个时间间隔的持续时间和该时间段内的温度，n 是间隔总数，R 是与细胞获得的耐热性相关的常数。当温度高于 43 #super[°] C 时，其值为 0.5，否则为 0.25。文献 \[34, 35\] 中提供了基于 CEM 43 °C 值的热效应阈值。

鉴于温度升高非常局部化（图 6 和 7）并且主要发生在阵列下方，我们选择计算 MST 定义的圆柱体内每个组织的 CEM 43 °C 以及图 6 中所示的结果。该圆柱体的基础具有换能器的面积，并且圆柱体的轴平行于换能器表面的法向。为了做出预测，我们只考虑了模型中代表的五种组织的热影响阈值。此外，由于我们仅模拟治疗的前 6 分钟，因此我们假设最后一个时间步长的温度将保持不变，以计算典型治疗日（18 小时）的 CEM 43 °C。这种方法是可行的，因为每个组织的温度实际上已经达到稳态分布\[31\]。

我们的分析表明，头皮和颅骨的 CEM 43 °C 阈值并未超过，因此当患者受到场的作用时，预计不会造成组织病理学和功能水平的热损伤。关于 CSF 的热安全性，\[34, 35\] 中没有定义阈值来与我们的测量结果进行比较。我们观察到该组织的最大温度升高约 1.8 °C。考虑到脑脊液与间质液 (ISF) 接触，而后者有助于散发大脑的热量 \[36\]，实际温度升高可能会更低。对于大脑，假设治疗 18 小时，我们在传感器下方获得了 0.30 分钟的局部 CEM 43 °C 值。一些研究 \[34, 35\] 报道，高于 0.03 分钟的值足以增加血脑屏障 (BBB) 的通透性。其他可能的影响包括脑血流量（CBF）的变化和某些神经递质浓度的变化。对于后两者，究竟是上升还是下降，不同研究并没有达成共识。一些研究人员观察到 CEM 43 °C 0.03 和 16 分钟时脑组织的冲洗量较高，而其他研究人员则显示 1 和 34 分钟左右的值血流量减少。神经递质浓度在 0.115 分钟以上时也有所增加，但当 CEM 43 °C 超过 1.29 分钟时，会下降到基线浓度以下。

然而，值得注意的是，CEM 43 °C 阈值存在很多不确定性，当使用这些限制来预测肿瘤治疗电场的热影响时，这些结论可能不成立。创建该指标的目的是找到一种计算癌症治疗的热等效应剂量的方法。换句话说，其背后的基本原理是可以将组织处于给定温度的时间转换为 43 °C 下的等效时间。然而，这并不一定准确。正如 Sapareto 和 Dewey \[33\] 所指出的，加热方式以及评估损伤时的一个重要参数、组织的 pH 值以及不同细胞对热的耐热性。毫不奇怪，缺乏实验方案会导致对同一生理过程的变化得出不同的结论。

由于所有这些不确定性，首先有必要通过测量对此处报告的变化敏感的生物标志物来调查 CEM 43 °C 是否可以真正应用于 TTFields，并证实或反驳这些假设。如果该指标被证明是热影响的良好衡量标准，则需要针对长时间和重复暴露时间的特定阈值。文献中定义的大多数阈值都涉及全身加热，并不是专门为人体头部设计的。

预测热影响的另一种方法是评估每个组织达到的最高温度。最高温度（见图 6）仍然远低于 45 °C，这是蛋白质和脂质变性开始发生的温度 \[23\]。据 Moritz 和 Henriques 报道，头皮温度也低于 44 °C 的阈值，因为长时间暴露会使皮肤烧伤。\[37\]。在大脑中，获得了约 2°C 的最大温度变化。在动物身上进行的研究表明，脑氧代谢率 (CMRO #sub[2]) \[38, 39\] 和 CBF \[39\] 随温度或多或少呈线性增加。

沃尔古舍夫等人。\[40\]还表明，温度变化可以暂时改变新皮质的突触传递。同一作者的进一步研究\[41\]表明，随着温度升高，突触释放神经递质的可能性会增加。

这些变化是否有害尚不清楚。CMRO #sub[2] 的增加可能会导致温度升高，但较高的 CBF 也有助于更快地散发热量。当涉及到突触水平的变化时，结果的不确定性甚至更高。TTFields 治疗的频率太高，无法刺激细胞。临床试验的证据 \[6, 8\] 显示，当 TTFields 用作标准护理的一部分时，没有其他明显的神经系统疾病，这可能表明这些变化不存在或影响较低。由于这些效应都没有被观察到\[6,7,8\]，因此有必要了解为什么理论与实践不相符。主要的解释可能是：

#glistx((
  [这些变化在 TTFields 治疗期间不会发生：从文献中得出的结论仅适用于进行这些特定研究的条件和技术。这意味着必须针对人类审查基于动物研究定义的阈值。],
  [这些变化确实发生，但可以忽略不计：鉴于温度变化不是很高，这些生理变化没有意义，因此不会将它们视为副作用。],
  [这些变化发生了，但没有被测量：没有获得此处报告的变化的敏感生物标志物。],
  [这些是长期的变化，并被患者的病情所掩盖：这些可能的副作用可能不会在治疗的头几个月发生，只有存活更长时间的患者才会表现出这些变化。],
  [每日的高依从性导致细胞产生耐热性：考虑到复发病例的每日最短建议时间为 18 小时，并且应每天进行治疗，细胞可能对温度变化变得不那么敏感，因此在这些条件下阈值应该更高。],
  [所做的预测不正确：模型不能真实地代表实际处理，因此温度分布被高估。]))

排除其中一些假设的第一步是在 TTFields 治疗期间获取敏感的生物标志物。如果这些变化确实发生，则有必要进一步调查它们对患者是否有害或有益。另一方面，如果预测不正确，则应进一步改进我们的模型以使其更加可靠。

对于肿瘤来说，最大温度变化也出现在表面，尽管不高于0.1℃。众所周知，温度的显着升高会使细胞更容易受到辐射或某些药物的影响，这解释了为什么有时会在癌症治疗中使用高温疗法。在我们的研究中，肿瘤达到的最高温度为 37.1 °C，这表明 TTFields 的作用机制预计与温度无关。然而，Berkelmann 等人最近的一项工作。\[5\]为热在这种疗法中可能发挥的作用开辟了新的视角。作者预测，当电场方向平行于分裂细胞沙漏形态的纵轴时，在末期和胞质分裂期间，卵裂沟处的 SAR 值非常高。

=== 3.6　电场的连续与间歇施加

正如在《教派》中看到的那样。3.1.由于必要的热限制，Optune 可能会在占空比低于 100% 的情况下间歇性工作。在我们的下一项研究中，我们研究了需要减少多少注入电流，以使 MST 的平均温度不会超过关断温度 (40.4 °C)。换句话说，这意味着如果注入电流低于临界值（临界电流或 I#sub[C]），则可以不间断地施加磁场，从而实现 100% 的占空比。图 8 显示了考虑汗水时，MST 的平均温度作为 360 秒模拟注入电流的函数。当不考虑电流关断时，电流在两种配置之间交替施加，切换时间为 1 s。在上述工作站中，每次模拟大约需要 24 小时。分析函数（方程 16）适合该图中所示的每条曲线。

#figimg("8", [未实施电流关断时 MST 的平均温度变化。虚线代表基于等式中所示表达式的每种情况的最佳拟合。(16)], "figures/ch03_fig8.jpg", width: 84%)

#eq("16", $ T = C_1 + C_2 * (1 - exp (- t \/ C_3)) $)

其中 C #sub[1] (°C)、C #sub[2] (°C) 和 C #sub[3] (s) 是常数。该传感器达到的最大平均温度（T #sub[max]，单位°C）可以通过计算 t → ∞ 时 T 的极限来预测：

#eq("17", $ T_(upright("max")) = C_1 + C_2 $)

表 1 总结了 C #sub[1]、C #sub[2] 和 C #sub[3] 值以及 T #sub[max]，作为注入电流的函数。

#tab("1", [曲线拟合参数作为注入 MST 的电流的函数], [
  #set text(size: 8.0pt)
  #table(
  columns: (1fr,)*6,
  inset: (x: 3.2pt, y: 2.6pt),
  align: left + horizon,
  stroke: none,
  table.header([#strong[我（毫安）]], [#strong[C #sub[1] (°C)]], [#strong[C #sub[2] (°C)]], [#strong[C #sub[3] (s)]], [#strong[#super[2]]], [#strong[T #sub[最大] (°C)]]),
  table.hline(stroke: 0.6pt + luma(150)),
  [900（我#sub[0]）],
  [33.45],
  [12.50],
  [222.2],
  [0.9998],
  [45.95],
  [675（0.75 我#sub[0]）],
  [33.42],
  [7.05],
  [222.2],
  [0.9998],
  [40.47],
  [630（0.70 我#sub[0]）],
  [33.42],
  [6.15],
  [222.2],
  [0.9998],
  [39.57],
  table.hline(stroke: 0.7pt + c-main-d)
)
], breakable: false)

各参数的物理意义如下：C#sub[1]值代表换能器的初始平均温度；C #sub[2] 可以看作注入电流对温度升高的最大贡献。C #sub[3] 是与环境传热和注入电流有关的时间常数。当t=C#sub[3]时，MST的温度达到其最高温度的63.2%左右。图 8 还以虚线显示了根据表 1 的参数对每个注入电流量进行的最佳曲线拟合。请注意，拟合方程可能会低估长时间内的温度。

根据我们的计算，临界电流为 674 mA，与通常注入真实患者的电流相比减少了约 25%。当然，这种减少之后，组织中，更具体地说是肿瘤中的感应电场也会降低。表 2 给出了肿瘤壳中每种配置的 ATV1。

#tab("2", [肿瘤壳体积高于 1 V/cm 的百分比与注入电流的关系], [
  #set text(size: 8.8pt)
  #table(
  columns: (1fr,)*3,
  inset: (x: 3.2pt, y: 2.6pt),
  align: left + horizon,
  stroke: none,
  table.header([#strong[我（毫安）]], [#strong[ATV1 #sub[AP] (%)]], [#strong[ATV1 #sub[LR] (%)]]),
  table.hline(stroke: 0.6pt + luma(150)),
  [900（我#sub[0]）],
  [13],
  [72],
  [675（0.75 我#sub[0]）],
  [0],
  [39],
  [674（我#sub[C]）],
  [0],
  [34],
  [630（0.70 我#sub[0]）],
  [0],
  [31],
  table.hline(stroke: 0.7pt + c-main-d)
)
], breakable: false)

对于接近 I #sub[C] 的电流值，AP 配置的 ATV1 值减少至 0%，如前所述，这与肿瘤的位置有关。就治疗效果而言，降低电流以实现 100% 的占空比可实现有效的 ATV1：

#eqn($ upright("ATV") 1_(upright("eff"))^(upright("No") \_ upright("shut")) = 0 \% times 1.00 + 34 times 1.00 = 34.0 \% $)

后者的值仍然低于实施电流关断时获得的42.5%，这主要是受到AP配置在瘤床处不产生显着电场（即高于1 V/cm）的影响。尽管如此，注入较少的电流以避免关闭磁场的需要可能是增加对更浅表肿瘤的有效 ATV1 的一个很好的解决方案。

正如预期的那样，这种新的电流注入模式使最深组织的​​最高温度降低，因为组织中耗散的功率密度比施加 900 mA 时沉积的功率密度低 44%。图 9 显示了连续注入 674 mA 电流时考虑汗液热损失的温度分布。无论注入电流如何，组织表面温度的空间分布几乎保持不变（比较图 6 和图 9）。尽管 CEM 43 °C 和最高温度略有下降，但在 Sec. 中预测了相同的生理变化。3.5 适用于此处提供的结果。

#figimg("9", [当电流降至 674 mA 时，模拟结束时（360 秒）每个组织表面的温度分布，以避免关闭场并考虑汗水。第一排，头皮；第二排，颅骨；第三排，脑脊液；第四行，大脑。请注意每行的不同比例。所有值均以°C为单位], "figures/ch03_fig9.jpg", width: 84%)

== 4　局限性与未来工作

对肿瘤治疗电场进行建模时的主要缺点之一是缺乏能够同时评估电场、占空比和温度升高并权衡不同参数以找到最佳阵列放置等的指标。治疗效率通常通过 ATV1 等指标进行量化，这些指标可以研究诱导的 EF 是否高于最低治疗值。最近，功率密度已被用作电场和温度增加的测量\[10\]。将来，开发和验证结合了上述所有功能的新指标将非常有用。

我们的模拟结果预测了一些其他地方未报告的影响。获取对此处描述的生理变化敏感的必要生物标志物将可以证实或反驳我们的结论。如果我们的模型不能准确地代表真实的患者，并且从中得出的结论也不可靠，那么就需要对最关键的参数进行微调。后者包括使用更现实的方程来计算汗液损失并进行敏感性分析以评估温度分布中组织的电和热参数的不确定性的影响。覆盖换能器、凝胶和大面积头皮的医用胶带的表示也将使我们的模型更加真实。此外，在不同的头部模型中进行此类热研究并使用模型进行实验验证将有助于支持我们的工作。

== 参考文献

#reflist((
  [Kirson, E. D., et al. (2004). Disruption of cancer cell replication by alternating electric fields. Cancer Research, 64, 3288–3295.],
  [Kirson, E. D., et al. (2007). Alternating electric fields arrest cell proliferation in animal tumor models and human brain tumors. Proceedings of the National Academy of Sciences of the United States of America, 104, 10152–10157.],
  [Tuszynski, J. A., et al. (2016). An overview of sub-cellular mechanisms involved in the action of TTFields. International Journal of Environmental Research and Public Health, 13, 1128.],
  [Carlson, K. W., et al. (2019). Simulating the effect of 200 kHz AC electric fields on tumour cell structures to uncover the mechanism of a cancer therapy. In S. Makarov, M. Horner, & G. Noetscher (Eds.), Brain and human body modeling. Cham: Springer.],
  [Berkelmann, L., et al. (2019). Tumour-treating fields (TTFields): Investigations on the mechanism of action by electromagnetic exposure of cells in telophase/cytokinesis. Scientific Reports, 9, 7362.],
  [Stupp, R., et al. (2012). NovoTTF-100A versus physician’s choice chemotherapy in recurrent glioblastoma: A randomised phase III trial of a novel treatment modality. European Journal of Cancer, 48, 2192–2202.],
  [Stupp, R., et al. (2015). Maintenance therapy with tumor-treating fields plus temozolomide vs temozolomide alone for glioblastoma: A randomized clinical trial. JAMA, 314, 2535–2543.],
  [Stupp, R., et al. (2017). Effect of tumor-treating fields plus maintenance temozolomide vs maintenance temozolomide alone on survival in patients with glioblastoma: A randomized clinical trial. JAMA, 318, 2306–2316.],
  [Ceresoli, G., et al. (2018). MA12.06 STELLAR – Final results of a phase 2 trial of TTFields with chemotherapy for first-line treatment of malignant pleural mesothelioma. Journal of Thoracic Oncology, 13, S397–S398.],
  [Ballo, M. T., et al. (2019). Correlation of tumor treating fields dosimetry to survival outcomes in newly diagnosed glioblastoma: A large‐scale numerical simulation‐based analysis of data from the phase 3 EF‐14 randomized trial. International Journal of Radiation Oncology, Biology, Physics, 104, 1106–1113.],
  [Kanner, A. A., et al. (2014). Post Hoc analyses of intention-to-treat population in phase III comparison of NovoTTF-100A™ system versus best physician’s choice chemotherapy. Seminars in Oncology, 5, S25–S34.],
  [Toms, S. A., et al. (2019). Increased compliance with tumor treating fields therapy is prognostic for improved survival in the treatment of glioblastoma: A subgroup analysis of the EF-14 phase III trial. Journal of Neuro-Oncology, 141, 467–473.],
  [Giladi, M., et al. (2015). Mitotic spindle disruption by alternating electric fields leads to improper chromosome segregation and mitotic catastrophe in cancer cells. Scientific Reports, 5, 18046.],
  [Wenger, C., et al. (2016). Improving tumor treating fields treatment efficacy in patients with glioblastoma using personalized array layouts. International Journal of Radiation Oncology, Biology, Physics, 94, 1137–1143.],
  [Korshoej, A., et al. (2018). Importance of electrode position for the distribution of tumor treating fields (TTFields) in a human brain. Identification of effective layouts through systematic analysis of array positions for multiple tumor locations. PLoS One, 13, e0201957.],
  [Lacoutre, M. E., et al. (2014). Characterization and management of dermatologic adverse events with the NovoTTF-100A System, a novel anti-mitotic electric field device for the treatment of recurrent glioblastoma. Seminars in Oncology, 41, S1–S14.],
  [Miranda, P. C., et al. (2013). The electric field in the cortex during transcranial current stimulation. NeuroImage, 70, 48–58.],
  [Miranda, P. C., et al. (2014). Predicting the electric field distribution in the brain for the treatment of glioblastoma. Physics in Medicine and Biology, 59, 4137–4147.],
  [Guyton, A., & Hall, J. E. (2006). Text book of medical physiology (12th ed.). Philadelphia: Elsevier Saunders. Chapter 73.],
  [Lim, C. L., Byrne, C., & Lee, J. K. (2008). Human thermoregulation and measurement of body temperature in exercise and clinical settings. Annals of the Academy of Medicine, Singapore, 37, 347–353.],
  [Bergman, T. L., et al. (2011). Fundamentals of heat and mass transfer (7th ed.). New York: Wiley.],
  [Hladky, S. B., & Barrand, M. A. (2014). Mechanisms of fluid movement into, through and out of the brain: Evaluation of the evidence. Fluids Barriers CNS, 11, 26.],
  [Wang, H., et al. (2014). Brain temperature and its fundamental properties: A review for clinical neuroscientists. Frontiers in Neuroscience, 8, 307.],
  [Pardridge, W. M. (2011). Drug transport in brain via the cerebrospinal fluid. Fluids Barriers CNS, 8, 7.],
  [Shapiro, Y., Pandolf, K. B., & Goldman, R. F. (1982). Predicting sweat loss response to exercise, environment and clothing. European Journal of Applied Physiology, 48, 83–96.],
  [Givoni, B., & Goldman, R. F. (1972). Predicting rectal temperature response to work, environment, and clothing. Journal of Applied Physiology, 32, 812–822.],
  [ASHRAE. (2013). Fundamentals handbook. Atlanta: ASHRAE.],
  [Gonzalez, R. R., et al. (2009). Expanded prediction equations of human sweat loss and water needs. Journal of Applied Physiology, 107, 379–388.],
  [Harker, M. (2013). Psychological sweating: A systematic review focused on aetiology and cutaneous response. Skin Pharmacology and Physiology, 26, 92–100.],
  [Pennes, H. (1948). Analysis of tissue and arterial blood temperatures in resting human forearm. Journal of Applied Physiology, 1, 93–133.],
  [Gentilal, N., Salvador, R., & Miranda, P. C. (2019). Temperature control in TTFields therapy of GBM: Impact on the duty cycle and tissue temperature. Physics in Medicine and Biology, 64, 225008.],
  [Nathan, S. S., et al. (1993). Determination of current density distributions generated by electrical stimulation of the human cerebral cortex. Electroencephalography and Clinical Neurophysiology, 86, 183–192.],
  [Sapareto, S. A., & Dewey, W. C. (1984). Thermal dose determination in cancer therapy. International Journal of Radiation Oncology Biology Physics, 10, 787–800.],
  [Dewhirst, M. W., et al. (2003). Basic principles of thermal dosimetry and thermal thresholds for tissue damage from hyperthermia. International Journal of Hyperthermia, 19, 267–294.],
  [Yarmolenko, P., et al. (2011). Thresholds for thermal damage to normal tissues: An update. International Journal of Hyperthermia, 27, 320–343.],
  [Cserr, H. F. (1986). The neuronal microenvironment. Annals of the New York Academy of Sciences, 481, 123–134.],
  [Moritz, A. R., & Henriques, F. C. (1947). Studies of thermal injury: II. The relative importance of time and surface temperature in the causation of cutaneous burns. The American Journal of Pathology, 23, 695–720.],
  [Lanier, W. L. (1995). Cerebral metabolic rate and hypothermia: Their relationship with ischemic neurologic injury. Journal of Neurosurgical Anesthesiology, 7, 216–221.],
  [Rosomoff, H. L., & Holaday, D. A. (1954). Cerebral blood flow and cerebral oxygen consumption during hypothermia. American Journal of Physiology, 179, 85–88.],
  [Volgushev, M., et al. (2000). Synaptic transmission in the neocortex during reversible cooling. Neuroscience, 98, 9–22.],
  [Volgushev, M., et al. (2004). Probability of transmitter release at neocortical synapses at different temperatures. Journal of Neurophysiology, 92, 212–220.]))
