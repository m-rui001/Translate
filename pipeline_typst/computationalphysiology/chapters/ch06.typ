#import "../template.typ": *

#h1[第 6 章　机械—电反馈对药物与牵张致心律失常的影响]

#block(width: 100%, above: 0.3em, below: 0.7em)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em, spacing: 0.3em)
  #align(center)[
    #text(size: 10.4pt, fill: luma(35))[Anthony Asencio, Melania Buonocunto, Matthew W. Ellis, Karl Munthe, Kyle T. Stark, Joakim Sundnes, Henrik Finsberg, Hermenegild J. Arevalo]
  ]
  #v(0.35em)
  #align(center)[
    #set text(size: 8.3pt, fill: luma(75))
    #set par(leading: 0.65em, spacing: 0.24em)
    Anthony Asencio：美国华盛顿大学生物工程系；Melania Buonocunto：荷兰马斯特里赫特大学生物医学工程系、马斯特里赫特心血管研究所（CARIM）；\
    Matthew W. Ellis：美国加州大学圣迭戈分校医学系；Karl Munthe：挪威 Simula 研究实验室计算生理学系、奥斯陆大学信息学系；\
    Kyle T. Stark：美国加州大学圣迭戈分校机械与航空航天工程系；\
    Joakim Sundnes、Henrik Finsberg、Hermenegild J. Arevalo：挪威 Simula 研究实验室计算生理学系。\
    通讯作者：Joakim Sundnes（#link("mailto:sundnes@simula.no")[#text("sundnes@simula.no")]）。
  ]
]

#block(width: 100%, fill: box-bg, stroke: (left: 2.4pt + accent2), inset: (left: 11pt, right: 10pt, top: 8pt, bottom: 8pt), radius: 2pt, above: 0.8em, below: 1.0em)[
  #set par(first-line-indent: 2em, justify: true, leading: 0.80em, spacing: 0.55em)
  #set text(size: 9.7pt)
  #text(weight: "bold", fill: accent)[摘要]　机械—电反馈（MEF）被认为是在心力衰竭和慢性梗死患者中临床观察到的心律失常风险增加的重要因素。在此，我们利用病理性牵张作为参数，研究心脏电生理和力学对 MEF 的敏感性。为模拟牵张的影响，我们将牵张激活离子通道（SAC）纳入基于成熟的 O’Hara–Rudy（ORd，电生理）与 Land（力学）模型的耦合电—力学模型。我们研究了不同程度的牵张对动作电位时程、钙瞬变等电生理参数以及力产生等功能参数的影响。我们还确定了心脏细胞在牵张下对多种致心律失常和抗心律失常药物的敏感性，以更好地为药物风险分类和适应证提供依据。我们的结果表明，病理性牵张可能对心脏细胞产生严重致心律失常作用，显著加剧致心律失常药物的风险特征，而抗心律失常化合物可减轻这一作用。
]

== 6.1　引言

心力衰竭患者心律失常风险增加，某些用于治疗的药物可能加剧这一风险。全面体外致心律失常检测（CiPA）结合计算和实验建模以及临床观察，为临床处方的心力衰竭药物形成风险分层特征。在本研究中，我们试图通过将机械—电反馈（MEF）纳入药物作用的计算机建模来进一步充实这些风险特征，所用模型基于人类心室电生理的 O’Hara–Rudy 模型（ORd）[1] 和 Land 等人的心肌细胞力学模型 [2]。两个模型的耦合主要通过细胞内钙实现，细胞内钙通过与肌钙蛋白 C 结合调节张力发展，详见例如 [2]。这种结合是张力依赖的，从而产生 MEF 效应：心肌细胞的力学状态影响游离钙浓度，进而影响细胞的电活动。

MEF 被认为在心力衰竭患者自发性心律失常发生中起重要作用 [3]，但在耦合心脏电生理与力学的计算研究中尚未得到深入考察。除张力依赖性钙缓冲外，已知的 MEF 机制还包括牵张激活离子通道（SAC）[4]。这些是细胞膜上响应机械刺激（即细胞牵张）而开放的通道，从而允许离子进出细胞。心脏组织中通常识别出三种 SAC：非选择性阳离子通道（SACns），主要传导钠和钾（以及程度较小的钙）；钾选择性通道（SACK）；以及钙选择性通道（SACCa）。我们将这三种 SAC 的成熟且具有生理代表性的数学表述纳入耦合电—力学模型。

此外，我们选择了跨风险谱的多种 CiPA 化合物，包括多非利特（Dofetilide）和贝普地尔（Bepridil，高风险）、多潘立酮（Domperidone）和西沙必利（Cisapride，中等风险），以及雷诺嗪（Ranolazine）和地尔硫䓬（Diltiazem，低风险）。选择这些药物是因为它们阻断整流钾电流（导致动作电位（AP）延长和可能的早期后去极化事件）、钙电流（MEF 中的关键连接机制）或二者兼有。我们旨在评估在基线以及联合药物作用下，通过 SAC 激活的病理性牵张对电生理和力学的影响，以研究对药物作用的敏感性是否发生改变。

== 6.2　模型与方法

本节首先描述单细胞电—力学模型，包括 MEF 和纳入药物的修改，以及实验方案。耦合电—力学模型基于已发表的 ORd 与 Land 等人模型 [1, 2] 版本，这里重点讨论模型在钙结合、力发展和 SAC 方面的耦合。模型的完整规范请参阅原始文献。

=== 6.2.1　牵张激活通道

我们在耦合 ORd–Land 模型中纳入了三种 SAC 电流：$I_"SACns"$、$I_"SACKo"$ 和 $I_"SACCaP"$。前两种电流的实现基于 Niederer 与 Smith（2007）[5] 的表述，而其校准以及 $I_"SACns"$ 表达式的牵张依赖性基于 Buonocunto 等人（2023）[6]。最后，我们由 ORd 模型的背景钙电流表达式导出最后一个电流。SAC 的力学输入是伸长比 $lambda$，即当前肌节长度（SL）与松弛长度之比。SAC 的表述使其在 $lambda <= 1$（收缩）时关闭且不导电，在 $lambda > 1$（牵张）时开放。

牵张激活的 $I_"SACns"$ 电流定义为钠成分与钾成分之和：

#eq("6.1", $I_"SACns" = I_"SACnsNa" + I_"SACnsK",$)

其中

#eq("6.2", $I_"SACnsNa" = r dot g_"ns" dot gamma_("SL","ns") dot (V_m - E_"Na"),$)
#eq("6.3", $I_"SACnsK" = g_"ns" dot gamma_("SL","K") dot (V_m - E_"K").$)

这里 $g_"ns"$ 是 $"SAC"_"ns"$ 的最大电导，$E_"Na"$ 和 $E_"K"$ 是钠和钾的反转电位，$gamma_("SL","ns")$ 是电导的 S 形牵张依赖性，定义为

#eqn($gamma_("SL","ns") = 0.5 (beta_"ns" (lambda - 1)^3)/(0.15^3 + (lambda - 1)^3).$)

此外，牵张激活的 $I_"Ko"$ 电流表述为

#eq("6.4", $I_"SACKo" = g_"Ko" dot (gamma_("SL","Ko") dot (V - E_K))/(1 + e^((10 + V)/45)),$)

其中 $g_"Ko"$ 是 $"SAC"_"Ko"$ 的最大电导，$gamma_("SL","Ko")$ 是由 $gamma_("SL","Ko") = beta_"Ko"(lambda - 1) + 0.7$ 定义的电导牵张依赖性。最后，我们将钙机械敏感电流表述为

#eq("6.5", $I_"SACCaP" = 4 dot G_"CaP" dot x dot (-0.341 dot ["Ca"^(2+)]_o + ["Ca"^(2+)]_i dot e^((2 V F)/(R T))) dot (V F^2)/(R T (e^((2 V F)/(R T)) - 1.0)),$)

其中 $G_"CaP"$ 是通道电导，F、R、T 为常规热力学常数，$["Ca"^(2+)]_i$ 和 $["Ca"^(2+)]_o$ 为细胞内、外钙浓度。此外，$I_"SACns"$ 和 $I_"SACKo"$ 都除以膜电容 $C_m$，后者表示为随牵张增加而增加的 Hill 曲线：

#eq("6.6", $C_m = 1.534 times 10^(-4) (((lambda - 1)^4)/(0.035^4 + (lambda - 1)^4) + 1),$)

如 [7] 实验观察并由 [6] 参数化。

=== 6.2.2　力学建模

我们模型的力学方面通过纳入 Land 的心脏收缩模型 [2] 来处理。这里，总力表示为不同被动和主动贡献之和 [8]。主动力来自横桥循环，其中 ATP 驱动的肌球蛋白沿丝状肌动蛋白移动。所得力表示为平均横桥畸变与横桥刚度的乘积，假定它们表现为弹性弹簧。被动力包括主要来自肌联蛋白和胶原的弹性成分，以及黏性成分。力平衡要求心肌细胞上的净力为零：

#eq("6.7", $F_a + F_p + F_"se" + F_v + F_"pre" = 0,$)

其中 $F_a$ 是主动力，$F_p$ 是被动弹性力，$F_"se" = K_"se"(lambda - lambda_"set")$ 是串联弹性力，其弹簧刚度 $K_"se"$ 和设定牵张 $lambda_"set"$ 可以变化以模拟不同实验设置。此外，$F_v$ 是黏性力，$F_"pre"$ 是施加于心肌细胞的恒定前负荷。

主动力的表述取自 [2]，由下式给出：

#eq("6.8", $F_a = h(lambda) (T_"ref")/r_s ((1 + zeta_s) S + zeta_w W).$)

这里 $T_"ref"$ 是静息长度 $lambda = 1$ 时的强直（最大）力 [8, 2]，$r_s$ 是稳态占空比，而 $h(lambda)$ 是描述力—长度关系的现象学函数。最后，表达式 $((1 + zeta_s) S + zeta_w W)$ 描述动态力如何随横桥循环变化，其中 $zeta_s$ 和 $zeta_w$ 分别为强结合态（$S$）和弱结合态（$W$）横桥的畸变。

主动力对牵张的敏感性因原肌球蛋白沿肌动蛋白的协同性而增强。钙与单个肌钙蛋白位点的结合增加了钙与相邻位点结合的概率，从而提高肌球蛋白结合概率，并因此提高主动力。更详细的描述和完整方程表述请参阅 Land 等人 [2]。

=== 6.2.3　药物效应建模

为对多种药物对离子通道电导的作用建模，我们使用以下方程：

#eq("6.9", $"SF" = (g_"drug")/g = [1 + (("EFTPC")/("IC"_50))^h]^(-1).$)

这里 $g$ 是离子通道电导的度量，EFTPC 是每种药物的有效游离治疗血浆浓度，$I C_50$ 是将相应通道活动降低至 $50%$ 所需的药物抑制浓度，$h$ 是表征药物与通道相互作用协同性的 Hill 系数。本研究中所用每种药物和通道的 EFTPC、$I C_50$ 和 $h$ 基于已发表的实验和临床结果 [9, 10, 11]。SF 表示各通道的缩放因子，可作为耦合模型中的参数来模拟药物作用。

作为示例，表 6.1 汇总了化合物雷诺嗪在各离子通道上的缩放因子。

#tab("6.1", [不同血浆浓度雷诺嗪的离子通道缩放因子（SF）。], table(
  columns: (auto, auto, auto, auto),
  stroke: 0.5pt + line-soft,
  inset: (x: 8pt, y: 2.6pt),
  align: (left + horizon, center + horizon, center + horizon, center + horizon),
  fill: (x, y) => if y == 0 { luma(238) } else { none },
  table.header([*通道*], [*1× EFTPC*], [*2× EFTPC*], [*4× EFTPC*]),
  [$I_(K r)$], [$0.810$], [$0.681$], [$0.516$],
  [$I_"Na"$], [$0.663$], [$0.512$], [$0.360$],
  [$I_"NaL"$], [$0.800$], [$0.668$], [$0.503$],
  [$I_"CaL"$], [$0.975$], [$0.954$], [$0.918$],
  [$I_(K s)$], [$0.994$], [$0.989$], [$0.978$],
  [$I_(K 1)$], [$1.000$], [$1.000$], [$1.000$],
  [$I_"to"$], [$1.000$], [$1.000$], [$1.000$],
))

=== 6.2.4　实验方案

在将仿真预起搏 50 个搏动以使所有电生理信号达到稳态后，我们使用上述控制方程和 $K_"se" = 10^6$ 进行等长测试仿真。在整个周期长度（1000 ms）内保持牵张恒定（$lambda = 0.9, 0.95, 1, 1.05, 1.1, 1.2$），同时评估电—力学信号。此外，为观察快速释放牵张对电—力学信号的影响，我们进行了牵张/释放测试。该测试包括将牵张恒定保持在设定值（$lambda = 1.00, 1.05, 1.1$）持续 600 ms，然后突然释放所施加牵张的 $2%$，并在剩余周期长度（400 ms）内保持恒定。

== 6.3　结果

=== 6.3.1　等长行为

在存在 SAC 时，施加等长牵张和收缩在 $lambda <= 1$ 时未引起任何变化，而 $lambda > 1$ 时导致 AP 延长（图 6.1（A））。此外，$lambda = 1.20$ 导致 AP 形态完全丧失并阻止复极化。同样地，细胞内 $"Ca"^(2+)$ 峰值随所有 $lambda$ 值增加，尽管在 $lambda > 1$ 时引起更大增加（图 6.1（B））。然而，$lambda = 1.2$ 使信号完全变平。类似行为也见于与肌钙蛋白结合的 $"Ca"^(2+)$（数据未展示）。此外，在图 6.2（A） 中，当无 SAC 时，主动力信号随膨胀（牵张 $> 1$）和压缩（牵张 $<= 1$）均正向增加。加入来自 SAC 的电流（图 6.2（B））延长了主动力信号的持续时间，并在牵张值 $> 1$ 时强化了穹顶形状。小于或等于 1 的牵张值不受 SAC 存在的影响；但牵张 $> 1$ 时，相对于无 SAC 情况，主动力增加。

#figimg("6.1", [存在 SAC 时，一系列等长牵张下的膜电位 A）和细胞内 $["Ca"^(2+)]$ B）。], "figures/ch6_fig6_1.png", width: 96%)

#figimg("6.2", [不同等长牵张程度下的主动力：A）无 SAC；B）有 SAC。], "figures/ch6_fig6_2.png", width: 96%)

=== 6.3.2　牵张/释放测试

我们进行了牵张/释放测试，并评估了在释放时刻以及存在 SAC 时电—力学信号的变化。在 $lambda > 1$ 时，膜电压幅度突然下降（$< 5%$）（图 6.3（A）），而主动力出现更明显的下降（最大 $25%$）以及随后幅度降低的信号恢复（图 6.3（B））。

#figimg("6.3", [牵张/释放测试对 A）膜电位和 B）主动力的影响（存在 SAC）。], "figures/ch6_fig6_3.png", width: 96%)

=== 6.3.3　等长条件下的药物效应

使用式 (6.9) 及药物浓度和活性的参考值 [9, 10, 11]，我们评估了每种药物对 AP 和力输出的影响。结果汇总于表 6.2，代表性图见图 6.4。

#figimg("6.4", [各种 CiPA 药物化合物对心脏动作电位的影响。], "figures/ch6_fig6_4.png", width: 96%)

#tab("6.2", [CiPA 药物对 90% 复极化动作电位时程（$"APD"_90$）和最大力的影响。], table(
  columns: (1fr, auto, auto),
  stroke: 0.5pt + line-soft,
  inset: (x: 8pt, y: 2.8pt),
  align: (left + horizon, center + horizon, center + horizon),
  fill: (x, y) => if y == 0 { luma(238) } else { none },
  table.header([*药物*], [$"APD"_90$（ms）], [*最大力*（kPa）]),
  [对照], [$263.7$], [$20.6$],
  [多非利特（Dofetilide）], [$317.9$], [$22.8$],
  [贝普地尔（Bepridil）], [$339.2$], [$21.5$],
  [多潘立酮（Domperidone）], [$296.2$], [$22.5$],
  [西沙必利（Cisapride）], [$312.8$], [$22.6$],
  [雷诺嗪（Ranolazine）], [$286.1$], [$28.0$],
  [地尔硫䓬（Diltiazem）], [$236.9$], [$10.3$],
))

在所评估的药物中，相对于对照状态，贝普地尔对 AP 的影响最为显著，在 EFTPC 下引起 $"APD"_90$ 的最大增加。为进一步表征贝普地尔的致心律失常作用，我们在该药物 EFTPC 的 2 倍和 4 倍下进行了额外仿真，观察到上述结果恶化，包括随剂量增加 $"APD"_90$ 更长、最大力值更低，并出现指示心律失常风险的早期后去极化。

=== 6.3.4　药物与牵张联合

为更全面地评估 MEF 的影响，我们接下来将病理性牵张建模与药物实现相结合。基于已知药物活性以及我们在每种模拟药物 EFTPC 下的结果，我们重点研究贝普地尔（一种高风险 CiPA 致心律失常化合物，相对于对照延长 $"APD"_90$）和地尔硫䓬（一种低风险 CiPA 抗心律失常化合物，相对于对照缩短 $"APD"_90$ 并大幅降低最大力），以表征牵张使心肌细胞对药物作用敏感化的程度。如图 6.5 所示，我们发现在 1× EFTPC 贝普地尔下引入 $5%$ 病理性牵张使 $"APD"_90$ 相对于未牵张条件延长超过 $200$ ms，达对照条件时程的两倍，同时加剧了早期后去极化事件的出现。另一方面，地尔硫䓬的存在极大地减轻了病理性牵张的不利影响，在 1× EFTPC 与 $5%$ 病理性牵张下，动作电位时程和形态与对照条件相似。

#figimg("6.5", [将 2 倍血浆浓度的致心律失常药贝普地尔和抗心律失常药地尔硫䓬与病理性牵张联合时对心脏动作电位的影响。], "figures/ch6_fig6_5.png", width: 96%)

== 6.4　结论

我们通过将 SAC 形式的机械—电反馈纳入 ORd–Land 耦合电—力学模型，开发了人类心肌细胞机械—电反馈的耦合模型。SAC 的表述使其在牵张小于或等于 1 时对肌节力产生或 AP 形态没有影响，这与先前研究一致。然而，在病理性牵张条件下，SAC 被证明会放大力量—牵张关系以及随牵张增加的 $"Ca"^(2+)$ 结合，这是可以预期的，因为 SAC 会引起 $"Ca"^(2+)$ 内流增加。根据这一发现，我们将非生理性牵张纳入药物实现方案。聚焦于所评估的最强致心律失常化合物贝普地尔以及最强抗心律失常药物地尔硫䓬，我们能够表征药物活性与病理性牵张之间的相互作用。值得注意的是，我们发现即使 $5%$ 的非生理性牵张也能显著加剧贝普地尔的致心律失常状态，显著延长 $"APD"_90$，产生更类似于许多倍有效游离治疗血浆浓度药物的 AP 特征。这与抗心律失常钙通道阻滞剂地尔硫䓬形成对比，后者能够减轻非生理性牵张的病理性活动，保持与未牵张对照条件高度相似的 AP 特征。带 SAC 的 ORd–Land 模型还被直接实现于基于 FEniCS#footnote[#link("https://fenicsproject.org/")[https://fenicsproject.org/]] 的三维有限元（FEM）求解器中，用于计算一小块矩形心肌组织的收缩与舒张。初步结果表明，组织反应在定性上与细胞模型相似，但还需要进一步研究来量化纳入 SAC 后三维 FEM 模型的变化，并将仿真结果与实验结果进行比较。由于机械—电反馈在心律失常风险分层模型中仍是一个研究不足的考虑因素，我们相信本文的发现为心脏疾病建模提供了更全面的模型，并更好地为药物风险分类和适应证提供依据，从而改善心脏病患者的临床照护。

== 参考文献

#reflist((
  [Thomas O’Hara, László Virág, András Varró, and Yoram Rudy. Simulation of the undiseased human cardiac ventricular action potential: model formulation and experimental validation. *PLoS computational biology*, 7(5):e1002061, 2011.],
  [Sander Land, So-Jin Park-Holohan, Nicolas P Smith, Cristobal G Dos Remedios, Jonathan C Kentish, and Steven A Niederer. A model of cardiac contraction based on novel measurements of tension development in human cardiomyocytes. *J. Mol. Cell. Cardiol.*, 106:68–83, May 2017.],
  [T Alexander Quinn and Peter Kohl. Cardiac mechano-electric coupling: acute effects of mechanical stimulation on heart rate and rhythm. *Physiological reviews*, 101(1):37–92, 2021.],
  [Rémi Peyronnet, Jeanne M Nerbonne, and Peter Kohl. Cardiac mechano-gated ion channels and arrhythmias. *Circulation research*, 118(2):311–329, 2016.],
  [Steven A Niederer and Nicolas P Smith. A mathematical model of the slow force response to stretch in rat ventricular myocytes. *Biophysical journal*, 92(11):4030–4044, 2007.],
  [Melania Buonocunto, Aurore Lyon, Tammo Delhaas, Jordi Heijman, and Joost Lumens. Electrophysiological effects of stretch-activated ion channels: a systematic computational characterization. *The Journal of Physiology*, 2023.],
  [Bernardo L de Oliveira, Emily R Pfeiffer, Joakim Sundnes, Samuel T Wall, and Andrew D McCulloch. Increased cell membrane capacitance is the dominant mechanism of stretch-dependent conduction slowing in the rabbit heart: a computational study. *Cellular and molecular bioengineering*, 8:237–246, 2015.],
  [A. Raaum. *Computational study of the impact of parameter variability and drugs on healthy and failing cardiac cells: A population of models approach to characterize drug effects on cell electrophysiology and mechanics*. University of Oslo, Spring 2023.],
  [William J. Crumb, Jose Vicente, Lars Johannesen, and David G. Strauss. An evaluation of 30 clinical drugs against the comprehensive in vitro proarrhythmia assay (cipa) proposed ion channel panel. *Journal of Pharmacological and Toxicological Methods*, 81:251–262, 2016. Focused Issue on Safety Pharmacology.],
  [Zhihua Li, Sara Dutta, Jiansong Sheng, Phu N. Tran, Wendy Wu, Kelly Chang, Thembi Mdluli, David G. Strauss, and Thomas Colatsky. Improving the in silico assessment of proarrhythmia risk by combining herg (human ether-à-go-go-related gene) channel–drug binding kinetics and multichannel pharmacology. *Circulation: Arrhythmia and Electrophysiology*, 10(2):e004628, 2017.],
  [Jordi Llopis-Lorente, Beatriz Trenor, and Javier Saiz. Considering population variability of electrophysiological models improves the in silico assessment of drug-induced torsadogenic risk. *Computer Methods and Programs in Biomedicine*, 221:106934, 2022.],
))
