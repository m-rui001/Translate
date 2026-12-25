#import "../template.typ": *

= 第 2 章　肿瘤治疗电场如何发挥作用？

#align(center)[#set par(first-line-indent: 0pt, justify: false)
  #text(size: 9.8pt, style: "italic", fill: luma(70))[Kristen W. Carlson、Jack A. Tuszynski、Socrates Dokos、Nirmal Paudel、Thomas Dreeben、Ze’ev Bomzon]]

== 1　引言

自2015年FDA批准用于治疗胶质母细胞瘤脑癌以来，肿瘤治疗电场（TTFields）已迅速成为继手术、化疗和放疗之后的第四种癌症治疗方式\[1\]。TTFields 目前正处于针对多种癌症类型的临床试验中。虽然功效已在临床中得到证实，但在体外和动物模型中也证明了更高的功效，这表明更大的临床功效是可能的。为了实现 TTFields 的巨大前景，有必要揭示其作用机制 (MoA)。

TTField 是 200 kHz 交流电场，经颅或经皮引导至肿瘤部位，目标场强为 2-4 V/cm。TTFields 通过未知的 MoA 杀死癌细胞，延长脑癌患者的生存时间。实证研究表明 TTFields 对细胞过程产生多种影响 \[2,3,4,5\]。虽然因果链正在研究中，但它们最终会破坏有丝分裂，这是精心策划的细胞分裂过程，这种情况在癌细胞中比在健康细胞中更常见。本文将回顾迄今为止发现的有关 TTFields MoA 的线索和假设。我们提出了新的假设，即由 Bcl-2 上调并由 BAX 抑制的内在线粒体凋亡途径是 TTFields MoA 的关键组成部分。

=== 1.1　TTFields影响大极性分子

关于 TTFields MoA 的早期假设指出，它对亚细胞结构（例如细胞中常见的微管蛋白）等亚细胞结构具有破坏性影响 \[2, 3\]。然而，详细的后续计算表明，TTFields 对单个偶极子的影响似乎不足以破坏其功能（图 1）\[6\]。Tuszynski 等人使用范围高端的参数。计算得出，1 V/cm TTFields 对游离、未聚合的 3000 德拜微管蛋白二聚体施加的力为 10 #super[−24] J，比电池的背景热能小几个数量级，因此太低而无法扭转（表 1）。另一方面，由许多偶极子组成的较大分子，例如微管（MT）、隔膜和细胞器，可能在其结构中积累足够的偶极矩而受到显着影响。

#figimg("1", [COMSOL（美国马萨诸塞州伯灵顿）近似微管蛋白二聚体的偶极子二维轴对称有限元模型。左：色标，电势（以伏特为单位）。流线：电场。右：电场模等值线（V/m）；参见TTFields 施加约 2 × 10 #super[2] V/m 的场强。模型证实了 Tuszynski 等人的计算。预测 TTFields 对类似亚细胞偶极子的直接影响太弱了几个数量级，不足以对细胞结构产生破坏性影响 \[6\]。因此，工作人员寻找细胞中 TTFields 效应被放大的位置，例如在由微管蛋白二聚体组成的高传导性微管中，或在有丝分裂后期的细胞沟中 \[7\]], "figures/ch02_fig1.jpg", width: 84%)

#tab("1", [三种普遍存在的细胞能量水平；若通过外源超过这些水平，将破坏多种过程], [
  #set text(size: 8.8pt)
  #table(
  columns: (1fr,)*2,
  inset: (x: 3.2pt, y: 2.6pt),
  align: left + horizon,
  stroke: none,
  table.header([#strong[破坏指标]], [#strong[能量]]),
  table.hline(stroke: 0.6pt + luma(150)),
  [背景热能],
  [kT = 4 × 10#super[-21] 焦耳],
  [跨细胞膜离子能量（如 K⁺、Na⁺）],
  [20–100 meV ≈ 1–4 kT],
  [三磷酸腺苷（ATP）],
  [≈ 25 kT ≈ 10#super[-19] 焦耳],
  table.hline(stroke: 0.7pt + c-main-d)
)
], breakable: false)

此外，TTFields的能量很可能在细胞内的不同位置得到放大。识别这些放大位置是我们研究计划的重要组成部分\[7\]。

TTFields还可以调节线粒体膜中的离子通道门，进而调节细胞凋亡（程序性细胞死亡）等细胞过程。

一般来说，细胞过程进化为在存在背景热噪声的情况下发送信号，其值由玻尔兹曼常数 k 乘以绝对温度 T 给出\[6\]。出于实际目的，我们假设破坏所需的能量必须至少比 kT 高 1-2 个数量级，因为可靠系统中的信号/噪声比绝不是 1:1（表 2）\[8\]。细胞活动中（例如 MT 解聚或运动蛋白转运）中另一个普遍存在的能量阈值是 ATP 能量（表 1）。由于 ATP 能量是细胞用于众多结合或解除结合过程的实际能量，而不是像 kT 那样的概率下限，因此 TTFields 能量无需大幅超过它即可干扰 ATP 驱动的过程。虽然 kT 和 ATP 能量在细胞中无处不在，但也存在其他更专门的能量水平。TTFields 能量超过驱动该过程的阈值能量的任何细胞过程都是 TTFields MoA 的候选者。

#tab("2", [信号理论中的信噪比指导], [
  #set text(size: 8.8pt)
  #table(
  columns: (1fr,)*2,
  inset: (x: 3.2pt, y: 2.6pt),
  align: left + horizon,
  stroke: none,
  table.header([#strong[信噪比 (dB)]], [#strong[装备品质]]),
  table.hline(stroke: 0.6pt + luma(150)),
  [1–10],
  [adj.不可靠],
  [20],
  [可以听懂，但有噪音],
  [60],
  [高保真],
  table.hline(stroke: 0.7pt + c-main-d)
)
], breakable: false)

图辛斯基等人。提出了一个“来自上方的能量约束”，3 × 10 #super[−12] W，大约是细胞产生的功率，基于这样的假设：TTFields 不能破坏许多正常和有丝分裂的细胞过程，如果细胞吸收的能量明显加热它就会发生这种情况 \[6\]，并且根据经验没有观察到显着的加热效应 \[2\]。然而，虽然细胞的大部分能量用于将其加热到可能发生生化反应的温度，但从 TTField 吸收的能量可能会集中在关键结构上，并在熵食物链的更高层产生非热效应。

=== 1.2　对“完整”TTFields理论的需求

我们主张构建一个“完整”的 TTFields 理论，将 TTFields 功效的潜在机制与其对亚细胞结构、细胞信号传导途径和观察到的效果的未观察到的影响联系起来（表 3）。一个完整的理论将弄清楚什么是因果效应，什么是附带效应或下游效应。例如，尚不清楚 TTFields 处理的细胞中细胞中线关键运动蛋白 septin 的减少 \[5\] 或游离微管蛋白相对增加 25% \[4\] 是否会导致有丝分裂破坏，或者只是副作用。重要的是，完整的理论对其表述施加了最大的限制，这在概念上和对 TTFields 效应建模方面很有帮助。关于 TTFields MoA（第 3 节）的几个假设相互冲突，并且在不同方面与经验证据相冲突，必须加以解决。检查孤立的 TTFields 现象会产生欠约束模型。

#tab("3", [完整TTFields理论的组成部分], [
  #set text(size: 8.8pt)
  #table(
  columns: (1fr,)*2,
  inset: (x: 3.2pt, y: 2.6pt),
  align: left + horizon,
  stroke: none,
  table.header([#strong[TTFields理论的组成部分]], [#strong[示例]]),
  table.hline(stroke: 0.6pt + luma(150)),
  [对亚细胞结构预计的电磁效应],
  [晚期有丝分裂期间细胞沟附近大分子的介电泳 \[9, 10\]],
  [电磁效应对细胞信号通路的预测影响],
  [通过直接作用于线粒体外膜（MOM）或通过过量游离微管蛋白阻碍MOM电压门控离子通道的间接作用，触发Bcl2/BAX介导的内源性细胞凋亡],
  [TTFields对细胞结构的影响观察],
  [过量的游离微管蛋白\[4\]和细胞中线处有丝分裂蛋白的减少\[5\]，两者均与有丝分裂纺锤体畸形和其他有丝分裂异常相关，如细胞起泡、多核、非整倍体和间期细胞凋亡],
  [可验证的预测，实现最大功效],
  [从多个方向施加方向变化，以增加体内随机定向细胞与细胞轴线对齐和正交的发生率。为治疗脑癌水肿，用塞来昔布替代地塞米松（dex），以消除地塞米松对TTFields诱发内在性凋亡的抑制作用\[11\]。],
  table.hline(stroke: 0.7pt + c-main-d)
)
], breakable: false)

== 2　来自 TTFields 作用机制的经验线索

在本节中，我们汇编了为TTFields的作用机理理论提供信息和约束的关键线索。

=== 2.1　TTFields仅杀死快速分裂的细胞

TTFields 不会影响正常细胞，只会影响比正常细胞分裂更频繁的细胞，即癌细胞。因此，MoA 的想法侧重于细胞分裂阶段（有丝分裂）与细胞分裂之间（分裂间期）不同的亚细胞结构。例如，MT 在有丝分裂期间其长度变得更加动态，并且在有丝分裂期间，一些隔膜结构与细胞轴对齐，而其他隔膜结构与其正交旋转，而在间期它们通常随机对齐。

=== 2.2　TTFields需要2–4 V/cm的场强

图 2（左）显示了根据 TTFields 体外环境场强度绘制的死细胞与活细胞的关系图 \[2\]。基于这项工作和其他早期工作，许多头部和身体建模研究使用 2 V/cm 作为 TTField 所需功效的阈值。然而，考虑到 TTFields 与细胞轴不对齐时效果会减弱（第 2.4 节），并且需要杀死癌症中的所有细胞以消除复发和转移（肿瘤细胞从原始部位扩散到其他器官），我们建议 4 V/cm 作为疗效阈值。

#figimg("2", [频率和电场强度依赖性 TTFields 对几种癌细胞类型增殖的影响。左：1.75 V/cm 不同频率处理 24 小时后细胞数量的相对变化。右图：24 小时暴露于强度不断增加的 TTFields（最佳频率）的效果。● B16F1（小鼠黑色素瘤）。■ MDA-MB-231（人乳腺癌）。▲ΔF-98（人类神经胶质瘤脑癌）。H1299（小肺细胞癌）。（来自 Kirson 等人 \[3\]，经许可，版权所有 (2007) National Academy of Sciences）], "figures/ch02_fig2.svg", width: 84%)

=== 2.3　TTFields对频率敏感，仅在100–300 kHz范围内有效

TTFields已被证明可以有效杀死多种肿瘤细胞类型，但在所有情况下，频率范围仅限于100-300 kHz，相当于3.3-10 μs的周期范围，并且具体频率因肿瘤细胞类型而异（图2，右）\[2, 3\]。例如，TTFields 对胶质母细胞瘤和星形细胞瘤脑癌、卵巢癌和间皮瘤肺癌的疗效在 200 kHz 时达到最大，而对于各种类型的肺癌、胰腺癌、宫颈癌和乳腺癌，峰值效果在 150 kHz 时\[4, 12\]。我们认为部分潜在机制是细胞膜对该频率范围内的电磁辐射变得半透明，从而允许足够的场强进入细胞并影响亚细胞有丝分裂结构（图3）\[9\]。范围上限和不同频率响应的机制尚不清楚，例如，这可能与 DEP 效应中的弛豫时间常数、破坏聚合所需的 MT+ 端持续电流持续时间、或对 MT 反离子/耗尽离子层/C 端电容器充电所需的持续时间（这反过来又可能破坏 MT 功能）有关。

#figimg("3", [在 200 kHz 时，由于其膜的复介电常数，10 μm 半径的电池对于外源电场 (2 V/cm) 变得“半透明”，而在较低频率下它是不透明的，而在较高频率（例如 MHz-GHz）下它是透明的 \[9\]。该场大部分但并非完全在细胞周围分流，其一小部分能量穿透细胞以影响亚细胞结构。左：在与细胞轴成 0、45 #super[°] 和 90 #super[°]（从左到右）位置分割细胞。电势（彩条，V）和电流（箭头）。箭头：电流密度。右：彩条：电场强度 (V/cm)], "figures/ch02_fig3.jpg", width: 84%)

对于所有细胞类型来说，功效与场强的关系都是非线性的（图 2 右），并且表明存在幂律，其中至少有两个候选者。一般来说，电磁波中的能量和功率与电磁波产生的场强的平方有关（方程 1）。介电泳力与场强的平方成正比（方程2）\[9\]；请参阅Zhao 和Zhang 的不同分析\[13\]，并且还有其他可能相关的幂律关系。值得注意的是，虽然电场强度的平方也与频率成正比，但 TTFields 功效不会随着频率超出 100-300 kHz 范围而增加（第 2.2 节）。根本原因尚不清楚。

#eq("1", $ I_(upright("ave")) = frac(c epsilon.alt_0 E_0^2, 2) $)

#eq("2", $ ⟨upright(bold(F))_(upright("DEP"))⟩ tilde.op nabla ["Re" [tilde(bold(E))]^2 + "Im" [tilde(bold(E))]^2] $)

=== 2.4　TTFields具有高度方向性

一项体外实验研究了与细胞轴线与周围TTFields方向的夹角相关的细胞死亡比例\[2\]。该研究发现，TTFields与细胞轴线平行时最具杀伤力，与细胞轴线垂直时具有较弱的次要作用，但与细胞轴线成45°时则无显著作用。我们对这些结果的解读是，至少存在两种作用机制，且它们并非叠加。

根据刚刚描述的实验的结论，并假设细胞在开始有丝分裂时是随机定向的，可以合乎逻辑地假设，与仅从一个方向应用处理相比，改变 TTField 的方向将使更多的细胞经历场对齐或正交。一个可能的权衡是减少占空比——在给定方向上花费的时间比例。为了对亚细胞结构产生破坏性影响，磁场可能必须施加最短的持续时间。

因此，另一项研究比较了TTFields在不改变方向与每秒改变一次方向时的疗效\[2\]。后一种方案所杀死的细胞比不改变方向施加TTFields多20%。

第三组实验发表在美国专利\[14\]中。该专利中的图4比较了在不同方向变化频率下，从两个正交方向施加200 kHz TTFields的神经胶质瘤F98细胞（脑癌）的生长速度变化。

#figimg("4", [（来自帕尔蒂\[14\]）。将 200 kHz TTField 以不同的占空比频率（即两个方向之间的变化频率不同）从两个正交方向应用于培养中的脑癌细胞。当每 50 毫秒改变一次方向时，效果最佳。50 毫秒的最佳占空比可能是了解潜在作用机制的重要线索，例如，大细胞内大分子中的介电泳弛豫时间], "figures/ch02_fig4.svg", width: 84%)

几组实验相互印证，但对于改变方向的占空比增强肿瘤细胞杀伤作用的潜在机制仍有待深入了解。

=== 2.5　TTFields在前期和中期具有最强的作用

Kirson等人还通过实验研究了TTFields在细胞分裂周期的不同阶段的疗效。他们发现，最强的作用发生在中期，即有丝分裂的早期，此时电场方向与细胞轴线一致\[2\]。其次，当TTFields与细胞轴正交时，它们的效果较小，同样是在中期，具体是在有丝分裂开始时的前期。

=== 2.6　TTFields增加有丝分裂纺锤体区域的游离微管蛋白并减少聚合微管蛋白

Giladi 等人通过仔细的实验证明，在 TTFields 处理的细胞中，游离微管蛋白绝对增加了 12.8%，相对增加了约 25%，而聚合微管蛋白（即微管中）也随之减少 \[4\]。该效果与长春花生物碱化疗剂长春瑞滨导致的游离微管蛋白与聚合微管蛋白的增加类似，但不那么明显，而与稳定 MT 聚合的紫杉醇类化疗剂的作用相反，从而降低了游离微管蛋白与聚合微管蛋白的比率。吉拉迪等人。还显示出异常纺锤体形成、有丝分裂“滑动”（有丝分裂阶段延迟）、非整倍性（染色体数量异常）等现象，以及其他可能触发细胞凋亡的内在形式或象征性的效应。

这些结果提出了 TTFields 像长春花生物碱一样破坏 MT 聚合的可能性，但没有化疗所指出的有害副作用。在一项研究中，TTFields 被证明在治疗脑癌方面与化疗一样有效 \[15\]，而在其他研究中，TTFields 被证明与肺癌化疗具有协同作用，减少了达到相同疗效所需的剂量 \[16\]，并在与几种化疗药物联合使用时提高疗效 \[12\]。

== 3　候选作用机制（MoA）

=== 3.1　介电泳（DEP）效应

多项建模研究表明，随着母细胞和子细胞在有丝分裂后期伸长并进入胞质分裂（分裂为两个子细胞），连接两个细胞的沟附近的场强显着增强 \[9,10,13\]。由于 DEP 效应与电场幅度的平方成正比（方程 2），因此当细胞最大伸长并且场线最集中在细胞沟附近时，DEP 力在有丝分裂后期急剧增加。此外，很容易看出，当 TTFields 与细胞轴对齐时，DEP 效果会增强，这与实验数据一致（第 2.4 节）。

然而，DEP效应与经验数据不符，经验数据表明，当TTFields与细胞轴成45 #super[°]角时没有作用，而在90 #super[°]角时有中等作用（第2.4节和图 5）。同样与DEP作用机理理论相悖的是，它们在有丝分裂周期的早期作用较弱，而在有丝分裂周期的后期作用较强，这与实验数据相矛盾（第2.5节）。

#figimg("5", [图示为处于晚期有丝分裂并接近胞质分裂的半径为10 μm的正在分裂的细胞，外加2 V/cm的200 kHz TTFields，作用角度分别为0°、45°和90°（从左到右）于细胞轴。当电场与细胞轴线对齐时，电场强度（色条，V/cm）和电流（箭头）的放大程度最大，在45 #super[°]时放大程度较小，在90 #super[°]时则完全不放大。（COMSOL模型由Wenger等人提供\[9\]）], "figures/ch02_fig5.svg", width: 84%)

=== 3.2　微管作用

针对 TTFields 对 MT 的破坏提出了几种假设，包括对 C 末端状态转换的直接影响、沿 MT 运输货物的运动蛋白驱动蛋白的失速以及干扰 MT 聚合。由于随着有丝分裂的进行，MT 变得更加活跃，长度增加，并且其中一部分与细胞轴对齐，因此它们参与 TTFields MoA 的假设符合作用于有丝分裂而非间期细胞的限制，以及当场与细胞轴对齐或正交时的功效（第 2.1 和 2.4 节）。

我们计算 TTFields 对基本电荷施加的力如下。对于每个 100 V/m = 100 N/C = 100 N/(6.2415 × 10 #super[18] e)，或 1.60218 × 10 #super[−17] N/e（其中 N 是牛顿，e 是基本电荷）。对于 8 个 C 端电荷和 TTField 目标强度为 200 V/m，这会产生 2.56 × 10 #super[−16] N，其数量级小于干扰 C 端状态转换所需的最小估计值 10 #super[-10] –10 #super[−12] N。

另一方面，对于运动蛋白驱动蛋白沿着 MT（8 nm 二聚体）“行走”的失速力的估计各不相同。一组将步行的每个步骤分为两个阶段：第一个阶段由驱动蛋白“颈部”固有的机械张力驱动，需要至少 pN 级的力才能停止，而第二个阶段是热能驱动的步行步骤，仅需要 10 #super[−16] N 即可停止 \[17\]。因此，通过之前的计算和我们的建模，TTFields 对驱动蛋白行走的破坏是可能的，并且在“完整”理论方法下，注意力集中在将破坏的预测效果与观察到的效果相关联。

TTFields 干扰 MT 聚合存在多种可能性。TTFields 在未放大场强下对微管蛋白二聚体的直接作用，虽然在早期 MoA 提案中有所怀疑，但已被排除，如第 1 节中所述。1.1.然而，由于 TTField 与 MT 正交时的电容效应，场强可能会在发生聚合的 MT+ 端被放大。其次，Santelices 等人。研究表明，MT 电导率比周围细胞质的电导率大几个数量级 \[18\]。仅此性质就意味着 MT 将充当电池内 TTFields 感应电流的电分流器，这将具有场放大效应。此外，导电MT层很可能是被C端电荷吸引的反离子层，其导电机制尚不确定\[19\]。如果反离子电阻是非欧姆的，例如，与 MT 长度不成比例，可能是无损的，那么随着早期有丝分裂中 MT 长度的增加，它会拾取不断增加的场梯度，并且如果产生的电压、电流、能量或功率超过破坏阈值，例如对于聚合，这可以解释为什么 TTFields 影响有丝分裂但不影响间期细胞（第 2.1 节）。该假设目前正在调查中。

=== 3.3　隔蛋白效应

如前所述，格拉等人。研究显示，在有丝分裂期间，细胞中线的隔蛋白浓度降低，特别是当细胞进入后期时，有丝分裂纺锤体形成的错误变得无法纠正，并不可避免地导致异常有丝分裂退出和/或程序性细胞死亡\[5\]。事实上，Septin 是 TTFields 效应的理想候选者，因为 septin 家族成员自组装成各种结构（六聚体和八聚体四级结构、丝、环和纱网），这些结构快速形成，并在各种有丝分裂阶段（特别是包括前期）与细胞轴精确对齐或正交（图 6；第 2.4 和 2.5 节）\[20,21,22\]。格拉等人。估计 2711 德拜处的 septin 2-6-7 复合物的偶极矩，并注意当该复合物聚集成更高阶的 septin 结构时，可能会出现更高的值。

#figimg("6", [细胞周期中的 Septin（After Ong 等人，\[21\]）。为了使细胞分裂成功，细胞骨架蛋白 septin 家族的成员需要精确组装成与细胞轴对齐或正交的各种结构。一些隔蛋白是大的可极化分子，例如，隔蛋白复合物 2-6-7，Gera 等人。估计其偶极矩为 2711 德拜，在高阶结构中可能更大 \[5\]。由于 TTFields 可以影响大的极化分子，并且在与细胞轴对齐或正交时具有最强的效果，因此隔蛋白是 TTFields 可能的机制目标。], "figures/ch02_fig6.jpg", width: 84%)

他们认为，TTFields 对 septin 的影响与结果相关，结果表明，septin 耗尽会导致其细胞骨架作用受损，以防止膜形状不当，例如，当细胞在后期有丝分裂期间形状急剧改变时，稳定异常突出的膜（“起泡”）以抵抗内部静水压力 \[20, 23\]，他们和其他人在 TTFields 影响的细胞中观察到了这一点 \[24\]。但请注意，吉尔登等人。发现 septin 与另一种细胞骨架蛋白肌动蛋白一起在泡处迅速积累，因此细胞中线处 septin 的消耗与细胞膜处 septin 的积累没有明显的联系，而它可能与细胞分裂沟处观察到的效应有关 \[25\]。另一种可能性是，中线任何隔膜的消耗都可能触发其他细胞位置的隔膜消耗，因为家族成员之间的隔膜消耗是相关的，也许是因为隔膜复合物的形成依赖于多个隔膜\[26\]。此外，Gera 等人。在有丝分裂早期没有观察到隔蛋白耗尽（参见第 2.4 节）。相比之下，埃斯蒂等人。研究表明，在胞质分裂早期，septins 2 和 7 的消耗会导致双核，这已在 TTFields 处理的细胞中观察到\[26\]。

格拉等人。假设 (1) 当细胞进入后期时，TTFields 会扭转 septin 2-6-7 复合物并干扰其自组装成晶格；(2) 当细胞向胞质分裂延伸时，苯尼林无法募集隔蛋白复合物来发挥其保持细胞结构完整性的作用，(3) 膜起泡通过免疫系统触发细胞死亡。虽然他们推测 p53 诱导的外源性、免疫驱动的细胞凋亡可能是细胞死亡的最终原因，并发现了 p53 依赖性 G #sub[0/1] 细胞周期阻断的证据，但他们无法在 TTFields 处理的细胞中发现 p53 的更高表达。此外，p53 在细胞信号传导、细胞周期检查点和细胞凋亡中发挥着复杂的作用 \[27\]，并且非 p53 依赖性细胞凋亡途径是可能的，p53 参与内在、线粒体细胞凋亡与外在细胞凋亡也是如此（第 3.4 节）\[28, 29\]。而格拉等人。结论是 p53 在 TTFields MoA 中的作用尚不清楚，他们的重点是 septin，其结果值得进一步研究。

=== 3.4　内源性凋亡是 TTFields 触发的关键信号通路吗？

黄等人。假设 TTFields 可能会诱导免疫系统反应 \[24\]，并指出地塞米松 (dex) 的 MoA（常规用于减轻脑癌患者的炎症和水肿）是类固醇驱动的免疫系统功能降低 \[11\]。他们创建了两个队列：其中一个将 dex 剂量减少至 \<4.1 毫克/天，结果是低 dex 队列的总生存期显着延长，这或许支持了免疫系统参与 TTFields MoA 的假设。

另一种假设是可能的。首先，请注意，最初的体外研究并未涉及免疫系统活性，其中 TTFields 被证明比人体试验具有更高的功效 \[2, 3\]。其次，免疫反应与人类患者在治疗几个月后出现的更好的反应相关\[24\]，这也不是几天内发生的体外疗效的一个因素。

第三，在回顾dex与细胞凋亡的文献时，我们发现dex对两种不同的细胞凋亡途径具有多效性作用。在一些组织中，dex 增强免疫系统、p53 驱动的（“外在”）细胞凋亡 \[30, 31\]，而在其他组织中，dex 抑制 Bcl-2/BAX 调节的（“内在”或“线粒体”）细胞凋亡（图 7）\[32, 33\]。第四，事实上，dex 已被证明可以抑制胶质母细胞瘤的内在细胞凋亡，并被怀疑会干扰化疗和放射治疗中的细胞凋亡 \[34,35,36,37\]。第五，放射治疗诱导靶细胞 DNA 损伤的一个主要 MoA 是内在细胞凋亡 \[38\]。因此，dex 干扰 TTFields 和放射治疗的原因似乎是相同的：抑制内在细胞凋亡。

#figimg("7", [该图显示了内在的线粒体（左）和外在的免疫相关（右）凋亡途径。在内源途径中，类固醇地塞米松 (dex) 具有抗凋亡作用，而在外源途径中，dex 具有促凋亡作用。由于 dex 会干扰 TTFields 功效，这表明内在细胞凋亡是其作用机制 (Mo A) 的关键信号通路。由于 dex 也会干扰放疗，并且已知内在凋亡是主要的 MoA，因此它支持 TTFields MoA 的内在凋亡理论，并表明 TTFields 的作用类似于放疗和长春花生物碱化疗，但值得注意的是没有其有害的副作用。（来源，经 ResearchGate 许可：\[39\]）], "figures/ch02_fig7.jpg", width: 84%)

我们假设 TTFields 触发内在凋亡途径作为其 MoA 的关键组成部分，并且 TTFields、长春花生物碱、替莫唑胺和放射治疗的 MoA 重叠。值得注意的是，TTFields 不会产生副作用，而化疗和放疗会对健康的非肿瘤细胞产生严重的有害影响，并降低患者的生活质量。

内在细胞凋亡理论并不一定与上述假设相冲突，上述假设关注的是电场对亚细胞结构的影响。相反，完整的 TTFields 理论需要将对亚细胞靶标的场效应与下游触发内在细胞凋亡联系起来。一种可能性是 TTFields 对线粒体外膜 (MOM) 有直接或间接的影响，后者通过其离子通道调节内在的细胞凋亡。研究表明，TTFields 直接作用于离子通道，类似于轴突和神经元离子通道在低得多的频率（0-30 kHz）下的电场调制\[40\]。

间接影响也是可能的。研究表明，游离微管蛋白具有正确的构象，可以阻断 MOM 中的电压门控阴离子通道 (VDAC)，并且微管蛋白亚型可调节 MOM 电位 \[41,42,43\]。游离微管蛋白浓度过高，如 Giladi 等人所示。\[4\]，可能导致 VDAC 或其他 MOM 离子通道的调节，并影响内在细胞凋亡的调节。由于微管蛋白通过亚型阻断 MOM 通道的程度来调节 MOM 通道 \[44, 45\]，因此可以通过识别 TTFields 释放的亚型与聚合的亚型并查看相同的亚型是否调节触发内在细胞凋亡的 MOM 通道来检验这一假设。

触发内在细胞凋亡的细胞与 Giladi 等人的经验观察结果相似。例如，TTFields 处理的细胞中，许多细胞退出有丝分裂并在间期死亡 \[4, 28\]。

内在细胞凋亡理论预测，降低 Bcl-2/BAX 比率将增强 TTFields 的疗效，就像放射治疗一样，同时，增加 Bcl-2/BAX 比率可以解释 TTFields 的耐药性，就像放射治疗一样，特别是在神经胶质瘤细胞中 \[46,47,48\]。

因此，内在细胞凋亡假说可能满足“完整”TTFields理论（第1.2节）的要求，该理论将电磁效应对细胞内结构、细胞信号传导途径、观察到的TTFields经验效应以及导致临床疗效与高体外和动物模型体内疗效相匹配的预测联系在一起。

== 4　结论

自 2004 年以来，积累了大量证据，并据此提出了越来越具体的关于 TTFields 工作原理的理论。这些理论最终必须将电场对亚细胞结构、细胞信号传导途径的影响、经验观察到的对细胞的影响以及导致临床疗效与体外和动物模型中证明的高效相匹配的预测结合起来。我们介绍了领先的候选者，并强调了 TTFields 触发内在的、线粒体调节的细胞凋亡途径作为其 MoA 的关键组成部分的理论。内在细胞凋亡理论表明，TTFields 的 MoA 与长春花生物碱和放射治疗相似，但缺乏其有害副作用，并预测了增强 TTFields 临床疗效的方法。

== 参考文献

#reflist((
  [Mun, E. J., et al. (2017). Tumor-treating fields: A fourth modality in cancer treatment. Clinical Cancer Research, 24, 266–275.],
  [Kirson, E. D., et al. (2004). Disruption of cancer cell replication by alternating electric fields. Cancer Research, 64, 3288–3295.],
  [Kirson, E. D., et al. (2007). Alternating electric fields arrest cell proliferation in animal tumor models and human brain tumors. Proceedings of the National Academy of Sciences of the United States of America, 104, 10152–10157.],
  [Giladi, M., et al. (2015). Mitotic spindle disruption by alternating electric fields leads to improper chromosome segregation and mitotic catastrophe in cancer cells. Scientific Reports, 5, 18046.],
  [Gera, N., et al. (2015). Tumor treating fields perturb the localization of septins and cause aberrant mitotic exit. PLoS One, 10, e0125269.],
  [Tuszynski, J. A., et al. (2016). An overview of sub-cellular mechanisms involved in the action of TTFields. International Journal of Environmental Research and Public Health, 13 (11), 1128.],
  [Tuszynski, J. A. (2019). The bioelectric circuitry of the cell. In S. Makarov, M. Horner, & G. Noetscher (Eds.), Brain and human body modeling: Computational human modeling at EMBC 2018 (pp. 195–208). Cham: Springer. https:\/\/doi.org/10.1007/978-3-030-21293-3\_11. Chapter],
  [Pierce, J. R. (1981). Signals: The telephone and beyond. San Francisco: W.H. Freeman.],
  [Wenger, C., et al. (2015). Modeling Tumor Treating Fields (TTFields) application in single cells during metaphase and telophase. Conference Proceedings: Annual International Conference of the IEEE Engineering in Medicine and Biology Society, 2015, 6892–6895.],
  [Berkelmann, L., et al. (2019). Tumour-treating fields (TTFields): Investigations on the mechanism of action by electromagnetic exposure of cells in telophase/cytokinesis. Scientific Reports, 9, 7362.],
  [Wong, E. T., et al. (2015). Dexamethasone exerts profound immunologic interference on treatment efficacy for recurrent glioblastoma. British Journal of Cancer, 113, 232–241.],
  [Giladi, M., et al. (2014). Alternating electric fields (tumor-treating fields therapy) can improve chemotherapy treatment efficacy in non-small cell lung cancer both in vitro and in vivo. Seminars in Oncology, 41 (Suppl 6), S35–S41.],
  [Zhao, Y., & Zhang, G. (2018). Elucidating the mechanism of 200 kHz tumor treating fields with a modified DEP theory. IEEE International Symposium on Signal Processing and Information Technology (ISSPIT).],
  [Palti, Y. (2011). Optimizing characteristics of an electric field to increase the Field’s effect on proliferating cells. US patent 7,917,227 B2 US Application 11/537,026.],
  [Stupp, R., et al. (2012). NovoTTF-100A versus physician's choice chemotherapy in recurrent glioblastoma: A randomised phase III trial of a novel treatment modality. European Journal of Cancer, 48, 2192–2202.],
  [Kirson, E. D., et al. (2009). Chemotherapeutic treatment efficacy and sensitivity are increased by adjuvant alternating electric fields (TTFields). BMC Medical Physics, 9, 1.],
  [Sozanski, K., et al. (2015). Small crowders slow down kinesin-1 stepping by hindering motor domain diffusion. Physical Review Letters, 115, 218102.],
  [Santelices, I. B., et al. (2017). Response to alternating electric fields of tubulin dimers and microtubule ensembles in electrolytic solutions. Scientific Reports, 7, 9594.],
  [Priel, A., et al. (2005). Transitions in microtubule C-termini conformations as a possible dendritic signaling phenomenon. European Biophysics Journal, 35, 40–52.],
  [Gilden, J. K., et al. (2012). The septin cytoskeleton facilitates membrane retraction during motility and blebbing. The Journal of Cell Biology, 196, 103–114.],
  [Ong, K., et al. (2014). Architecture and dynamic remodelling of the septin cytoskeleton during the cell cycle. Nature Communications, 5, 5698.],
  [Ong, K., et al. (2016). Visualization of in vivo septin ultrastructures by platinum replica electron microscopy. Methods in Cell Biology, 136, 73–97.],
  [Stewart, M. P., et al. (2011). Hydrostatic pressure and the actomyosin cortex drive mitotic cell rounding. Nature, 469, 226–230.],
  [Swanson, K. D., et al. (2016). An overview of alternating electric fields therapy (NovoTTF therapy) for the treatment of malignant glioma. Current Neurology and Neuroscience Reports, 16, 8.],
  [Normand, G., & King, R. W. (2010). Understanding cytokinesis failure. Advances in Experimental Medicine and Biology, 676, 27–55.],
  [Estey, M. P., et al. (2010). Distinct roles of septins in cytokinesis: SEPT9 mediates midbody abscission. The Journal of Cell Biology, 191, 741–749.],
  [Ozaki, T., & Nakagawara, A. (2011). Role of p53 in cell death and human cancers. Cancers (Basel), 3, 994–1013.],
  [Varmark, H., et al. (2009). DNA damage-induced cell death is enhanced by progression through mitosis. Cell Cycle, 8, 2951–2963.],
  [Luna-Vargas, M. P., & Chipuk, J. E. (2016). The deadly landscape of pro-apoptotic BCL-2 proteins in the outer mitochondrial membrane. The FEBS Journal, 283, 2676–2689.],
  [Price, L. C., et al. (2015). Dexamethasone induces apoptosis in pulmonary arterial smooth muscle cells. Respiratory Research, 16, 114.],
  [Li, H., et al. (2012). Glucocorticoid receptor and sequential P53 activation by dexamethasone mediates apoptosis and cell cycle arrest of osteoblastic MC3T3-E1 cells. PLoS One, 7, e37030.],
  [Tsai, H. C., et al. (2015). Dexamethasone inhibits brain apoptosis in mice with eosinophilic meningitis caused by Angiostrongylus cantonensis infection. Parasites & Vectors, 8, 200.],
  [Lee, I. N., et al. (2015). Dexamethasone reduces brain cell apoptosis and inhibits inflammatory response in rats with intracerebral hemorrhage. Journal of Neuroscience Research, 93, 178–188.],
  [Das, A., et al. (2004). Dexamethasone protected human glioblastoma U87MG cells from temozolomide induced apoptosis by maintaining Bax:Bcl-2 ratio and preventing proteolytic activities. Molecular Cancer, 3, 36.],
  [Das, A., et al. (2008). Modulatory effects of acetazolomide and dexamethasone on temozolomide-mediated apoptosis in human glioblastoma T98G and U87MG cells. Cancer Investigation, 26, 352–358.],
  [Sur, P., et al. (2005). Dexamethasone decreases temozolomide-induced apoptosis in human glioblastoma T98G cells. Glia, 50, 160–167.],
  [Pitter, K. L., et al. (2016). Corticosteroids compromise survival in glioblastoma. Brain, 139, 1458–1471.],
  [Rupnow, B. A., et al. (1998). Direct evidence that apoptosis enhances tumor responses to fractionated radiotherapy. Cancer Research, 58, 1779–1784.],
  [Gomez-Sintes, R., et al. (2011). GSK-3 mouse models to study neuronal apoptosis and neurodegeneration. Frontiers in Molecular Neuroscience, 4, 45.],
  [Neuhaus, E., et al. (2019). Alternating electric fields (TTFields) activate Cav1.2 channels in human glioblastoma cells. Cancers (Basel), 11, 110.],
  [Rostovtseva, T. K., & Bezrukov, S. M. (2012). VDAC inhibition by tubulin and its physiological implications. Biochimica et Biophysica Acta, 1818, 1526–1535.],
  [Maldonado, E. N., et al. (2010). Free tubulin modulates mitochondrial membrane potential in cancer cells. Cancer Research, 70, 10192–10201.],
  [Carre, M., et al. (2002). Tubulin is an inherent component of mitochondrial membranes that interacts with the voltage-dependent anion channel. The Journal of Biological Chemistry, 277, 33664–33669.],
  [Sheldon, K. L., et al. (2015). Tubulin tail sequences and post-translational modifications regulate closure of mitochondrial voltage-dependent anion channel (VDAC). The Journal of Biological Chemistry, 290, 26784–26789.],
  [Rostovtseva, T. K., et al. (2018). Sequence diversity of tubulin isotypess in regulation of the mitochondrial voltage-dependent anion channel. The Journal of Biological Chemistry, 293, 10949–10962.],
  [Azimian, H., et al. (2018). Bax/Bcl-2 expression ratio in prediction of response to breast cancer radiotherapy. Iranian Journal of Basic Medical Sciences, 21, 325–332.],
  [Sun, D., et al. (2018). MicroRNA-153-3p enhances cell radiosensitivity by targeting BCL2 in human glioma. Biological Research, 51, 56.],
  [Liu, J. J., et al. (2005). Expression of survivin and bax/bcl-2 in peroxisome proliferator activated receptor-gamma ligands induces apoptosis on human myeloid leukemia cells in vitro. Annals of Oncology, 16, 455–459.]))
