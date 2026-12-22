#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 1, outlined: true, bookmarked: true)[第 7 章　后张法梁中钢绞线断裂后的二次锚固与预应力损失]

#heading(level: 2)[7.1　引言]

预应力混凝土（PC）因自重轻、成本低、耐久性好，广泛应用于大跨桥梁、高层建筑及其他大型结构 [20, 22]。然而近年来，关于既有 PC 结构劣化的报道较多 [11, 29]。腐蚀容易在预应力钢绞线中引起点蚀现象，可能导致钢绞线无预兆断裂 [16, 28, 36]。为确保结构安全，需充分研究腐蚀引起的钢绞线断裂对后张法混凝土（PT）梁残余预应力的影响。

通过灌浆材料对腐蚀断裂的钢绞线进行再锚固可以重建预应力。由于断裂钢绞线的再锚固，二次锚固产生的预应力评估变得更具挑战性。目前尚无研究或规范可用于确定锈蚀 PT 梁钢绞线断裂后的残余预应力，可能导致结构性能评估错误。断裂钢绞线二次锚固在 PT 梁中产生的残余预应力有待进一步研究。

本章安排如下：首先探讨 PT 梁中断裂钢绞线的二次锚固机理；然后验证二次锚固在 PT 梁中产生的残余预应力；接着建立断裂钢绞线二次锚固的数值模型；最后评估局部锈蚀 PT 梁钢绞线断裂后的损伤控制截面与受弯性能。

#heading(level: 2)[7.2　文献综述]

#heading(level: 3)[7.2.1　断裂钢绞线的黏结性能]

钢绞线与混凝土之间的黏结性能对 PC 结构的受弯性能至关重要。一些学者对未锈蚀钢绞线与混凝土之间的黏结性能进行了理论与试验研究，形成了较为完整的研究体系 [9, 20–23]。外部有害物质侵蚀必然导致钢绞线腐蚀。腐蚀不仅减小自身截面尺寸、改变与周围混凝土的接触介质和接触条件，还会引起混凝土保护层开裂，导致钢绞线与混凝土之间的黏结性能退化 [16]。

Wang 等 [31] 通过加速腐蚀试验、拉拔试验和梁静载试验，探讨了钢绞线腐蚀程度对黏结性能的影响。研究表明，黏结性能退化与钢绞线腐蚀程度有关，钢绞线临界腐蚀损失为 1.5%；当腐蚀程度低于 6.24% 时，腐蚀可增强钢绞线黏结性能；若腐蚀程度大于 9.26% 或锈胀裂缝宽度超过 0.67 mm，黏结性能显著退化。建立了不同钢绞线腐蚀损失下的黏结强度计算模型、传递长度以及黏结应力—滑移本构模型。

Liu 等 [17] 研究了钢绞线腐蚀损失、黏结长度和箍筋对黏结性能的影响，提出了腐蚀损失、箍筋间距和黏结长度影响下钢绞线与混凝土归一化黏结应力计算方法。钢绞线黏结性能随腐蚀程度增大先增强后减弱；同时指出 1.5% 为临界腐蚀损失。

Mao [18] 研究了锈胀裂缝宽度对黏结性能的影响，表明黏结刚度随纵向锈胀裂缝宽度增大线性减小。Morcous 等 [24] 研究了点蚀对钢绞线黏结强度的影响，表明轻微锈蚀钢绞线滑移较小时蚀坑可增强黏结强度；相反，严重腐蚀滑移较大时蚀坑会削弱钢绞线与混凝土之间的黏结强度。

目前，探讨钢绞线与灌浆材料之间黏结性能的学者很少。腐蚀引起的断裂钢绞线会与周围灌浆材料再锚固形成新预应力 [4]。El Zghayar 等 [10] 通过拉拔试验研究钢绞线与灌浆材料之间的黏结性能，表明钢绞线与灌浆材料之间的黏结应力可使钢绞线像先张法构件一样在灌浆材料中再锚固，其黏结应力由波纹管灌浆密实度决定。Zhao 等 [35] 通过拉拔试验探讨了波纹管直径和混凝土保护层厚度对钢绞线与灌浆材料黏结性能的影响，表明钢绞线黏结性能随保护层厚度和波纹管直径增大而提高。

然而，上述研究均采用拉拔试验，无法模拟霍耶效应和钢绞线高应力下钢绞线与灌浆材料之间的黏结行为。考虑霍耶效应与高应力时，钢绞线断裂后的黏结锚固机理、预应力形成及传递长度仍需进一步探讨。

#heading(level: 3)[7.2.2　断裂钢绞线的预应力损失]

钢绞线腐蚀会减小截面、导致力学参数退化、降低黏结强度并减弱周围混凝土约束，从而引起钢绞线预应力损失。一些学者对钢绞线腐蚀影响下 PC 结构的预应力损失进行了试验与理论研究。

Zhang 等 [34] 研究了不同钢绞线腐蚀损失下 PT 梁的预应力损失。锈蚀钢绞线和混凝土弹性变形变化对预应力损失的影响可忽略；研究表明 PT 梁残余预应力随腐蚀损失增大近似线性降低，并建立了评估钢绞线腐蚀影响下 PT 梁残余预应力的模型。

Dai 等 [6] 评估了不同钢绞线腐蚀损失下先张法混凝土梁的预应力损失，建立了考虑锈胀开裂、黏结强度退化等因素耦合效应的预应力损失评估模型。研究表明预应力损失受腐蚀损失影响，临界腐蚀损失为 6.6%；腐蚀程度低于 6.6% 时预应力基本不损失；随腐蚀损失继续增大，预应力损失逐渐增大；腐蚀损失超过 34% 时预应力基本丧失。

Osborn 等 [26] 对服役 42 年后从桥梁拆除的 7 根自然锈蚀预应力 T 梁进行了预应力损失评估，建立了确定自然腐蚀影响下预应力 T 梁残余预应力的评估模型。研究表明该评估模型足够准确，可评估锈蚀预应力 T 梁的预应力损失。

目前，关于钢绞线断裂后 PT 结构残余预应力评估与分析的工作较少。腐蚀引起的断裂钢绞线会与灌浆材料再锚固，因此结构预应力不会完全丧失。Coronelli 等 [5] 定性描述了断裂钢绞线与灌浆材料之间形成预应力的过程，但未定量分析结构中具体残余预应力。钢绞线断裂后 PT 结构残余预应力的评估与预测有待进一步研究。

#heading(level: 2)[7.3　断裂钢绞线的二次锚固]

#heading(level: 3)[7.3.1　钢绞线断裂试验]

设计并制作 5 个尺寸相同的试件，均为 200 mm × 350 mm × 4000 mm。5 根梁分为两部分：1 根钢绞线未断裂的对比梁（PT0）和 4 根在不同位置发生钢绞线断裂的梁（PT1、PT2、PT3、PT4）。梁底设置直径 15.2 mm 的七丝钢绞线，金属波纹管直径 50 mm。试件详图见图 7.1，钢绞线与钢筋的力学性能参数见表 7.1。

#imgfig("7.1", [试件构造详图（单位：mm）], "figures/img/fig7_1.png", width: 82%)

#tableblock("7.1", [钢绞线与钢筋力学性能参数], {
  datatable(
    ([类型, 直径（mm）, 屈服强度（MPa）, 极限强度（MPa）, 弹性模量（GPa）],),
    (
      ([钢绞线, 15.2, 1860, 1910, 195],),
      ([受拉钢筋/受压钢筋, 16/10, 400, 540, 200],),
      ([箍筋, 8, 300, 420, 210],),
    ),
    widths: (2fr, 1.1fr, 1.2fr, 1.2fr, 1.2fr),
    size: 8.4pt,
  )
})

混凝土配合比按中国《普通混凝土配合比设计规程》JGJ 55-2011 设计，水泥、粗骨料、细骨料和水的质量比为 1:2.89:2.06:0.45。所有梁均在同一批次浇筑。浇筑 3 个 150 mm × 150 mm × 150 mm 立方体试件，采用单轴抗压试验测定混凝土抗压强度，28 d 平均抗压强度为 46.6 MPa。

应力腐蚀会导致锈蚀 PT 结构中的钢绞线在服役期内发生脆性断裂。为模拟钢绞线脆性断裂，本研究在混凝土中直接锯断钢绞线。浇筑前在梁内设置 30 mm × 125 mm × 70 mm 的腔体，如图 7.1 所示；混凝土和灌浆材料养护后锯断腔体内的钢绞线。四根梁的钢绞线在四个不同位置断裂：PT1 钢绞线断裂位置位于锚固区；本文用 $L$ 表示试件长度，PT2 钢绞线断裂位置位于 $L\/4$ 区域，PT3 位于加载点区域，PT4 位于跨中区域。各试件钢绞线断裂的具体情况见图 7.2。

#imgfig("7.2", [钢绞线断裂位置与应变片布置（单位：mm）], "figures/img/fig7_2.png", width: 82%)

#heading(level: 3)[7.3.2　二次锚固机理]

严重腐蚀会导致 PT 试件中钢绞线断裂。断裂钢绞线回缩产生的回缩力首先作用于钢绞线—灌浆材料界面。灌浆材料与钢绞线之间产生界面力以阻止断裂钢绞线回缩，使回缩力沿梁长传递。钢绞线—灌浆材料界面力与断裂钢绞线回缩阶段有关，由化学粘结力、摩擦力和机械咬合力组成。在无滑移的初始阶段，灌浆材料对钢绞线表面的粘结作用产生化学粘结力，提供界面力；当灌浆材料与钢绞线发生滑移时，化学粘结力立即消失，形成摩擦力和机械咬合力以阻止断裂钢绞线回缩。界面摩擦力是灌浆材料在径向应力作用下抵抗断裂钢绞线相对滑移的力；断裂钢绞线回缩会使螺旋肋挤压灌浆材料形成斜向挤压力。类似地，机械咬合力是灌浆材料斜向挤压钢绞线螺旋肋产生的反向斜向挤压力的水平分量。

钢绞线张拉时由于泊松效应，其直径相较原始直径会减小。钢绞线断裂后，断裂位置处钢绞线原拉应力变为零，直径恢复至初始直径。随着断裂钢绞线应力逐渐传递，断裂钢绞线应力沿梁长方向逐渐增大，其直径逐渐减小，断裂钢绞线将与灌浆材料形成锚固楔效应。泊松比和螺旋钢丝的紧密程度影响钢绞线直径变化程度。钢绞线直径变化会对周围灌浆材料产生膨胀压力，相应地，周围灌浆材料会对钢绞线产生径向应力，如图 7.3 所示。螺旋压密和泊松效应引起的径向应力会导致更大的摩擦力，并改变钢绞线纵向界面力。界面力在钢绞线断裂位置处最大，沿钢绞线纵向逐渐减小。

#imgfig("7.3", [断裂钢绞线的二次锚固（左：端部锚固区断裂；右：其他区域断裂）], "figures/img/fig7_3.png", width: 82%)

本试验通过抽出预埋金属波纹管并向孔道内注入灌浆材料形成管道。灌浆材料因其微膨胀性和低黏度，能充分填充混凝土不规则表面，从而在灌浆材料与混凝土界面形成较大的机械咬合力和化学粘结力。断裂钢绞线的二次锚固存在两个相互作用界面：钢绞线与灌浆材料界面，以及灌浆材料与混凝土界面。断裂钢绞线回缩力首先通过钢绞线与灌浆材料界面的界面力作用于灌浆材料，随后通过灌浆材料与混凝土界面的界面力进一步传递至混凝土。在上述作用下，断裂钢绞线被再锚固，在 PT 结构中产生新预应力，称为二次锚固，如图 7.3 所示。

钢绞线断裂形成了一种新型锚固形式，与 PC 结构的锚固形式不同，一端为灌浆材料粘结锚固，另一端为锚具锚固。断裂钢绞线通过回缩的膨胀效应锚固在灌浆材料中，类似于霍耶效应但又不完全相同。PT 梁中钢绞线断裂位置不同会产生不同的传递机理：当钢绞线在端部锚固区断裂时，断裂钢绞线的锚固仅在一个方向产生，如图 7.3 所示；当钢绞线在其他区域（$L\/4$ 区域、$3L\/8$ 区域和跨中区域）断裂时，断裂钢绞线向两个方向回缩，如图 7.3 所示。断裂钢绞线产生的预应力也形成二次锚固传递长度。二次传递长度定义为梁产生界面力以平衡断裂钢绞线回缩力所需的最短长度。钢绞线在端部锚固区断裂时，梁中形成一个传递长度；在其他区域断裂时，形成两个传递长度。

#heading(level: 3)[7.3.3　钢绞线断裂后的二次传递长度]

本研究采用试件端部的锚固荷载传感器监测断裂钢绞线的残余预应力，如图 7.2 所示。一些研究通过钢绞线纵向应变评估传递长度 [7, 8, 10, 25]，因此钢绞线应变变化可用于反映钢绞线断裂后的二次传递长度。Coronelli 等 [5] 发现应变片在钢绞线断裂位置附近容易损坏；通过在金属波纹管表面粘贴应变片可间接获得钢绞线应变，这种方法也能有效避免应变片失效 [10]。根据 JTG 3362-2018 和 ACI 318-14，直径 15.2 mm 七丝钢绞线的传递长度分别为 972 mm 和 1024 mm。因此，应变片在 900～1300 mm 区域密集布置，在其他区域稀疏布置，如图 7.2 所示。

各断裂钢绞线二次锚固的传递长度由灌浆材料应变曲线结合 95% 平均最大应变法获得，如图 7.4 所示。Russell 和 Burns [27] 对 95% 平均最大应变法进行了详细介绍，许多学者采用该方法评估传递长度 [1, 13, 25]。如图 7.4 所示，钢绞线断裂后的二次传递长度为 1101～1165 mm，因此本研究二次锚固传递长度取平均值 1133 mm。

#imgfig("7.4", [试验应变与二次传递长度], "figures/img/fig7_4.png", width: 82%)

图 7.4 表明，钢绞线断裂位置不同决定了不同的传递机理。当钢绞线在端部锚固区断裂（PT1）时，试件中仅形成一个传递区；当钢绞线在其他区域断裂（PT2、PT3、PT4）时，试件中形成两个传递区。钢绞线断裂位置处应变降至零，表明钢绞线断裂位置预应力完全丧失。PT2 左侧断裂钢绞线应变始终处于增大状态，与 PT3 和 PT4 不同，表明当断裂钢绞线一侧梁长小于二次锚固传递长度时，钢绞线应变不趋于稳定。

#heading(level: 3)[7.3.4　断裂钢绞线二次锚固中的残余预应力]

整个试验过程中有效预应力的变化包括三个阶段：第一阶段为张拉钢绞线的预加应力阶段；第二阶段为灌浆阶段；第三阶段为钢绞线断裂阶段。不同阶段钢绞线有效预应力变化见表 7.2。钢绞线断裂前的有效预应力在一定程度上低于初始预应力，平均预应力损失 $rho_1$ 为 1.04%，该阶段预应力损失可能由时变损失、灌浆材料弹性压缩、摩擦损失和锚固损失引起。钢绞线断裂时，残余预应力通过二次锚固重建。由表 7.2 可见，钢绞线断裂后的残余预应力在一定程度上低于断裂前的有效预应力。钢绞线断裂位置决定二次锚固中的预应力损失 $rho_2$。当断裂钢绞线长度超过二次传递长度时，平均预应力损失 $rho_2$ 为 2.28%。值得注意的是，PT2（左）的预应力损失 $rho_2$ 为 6.55%，几乎是其他断裂钢绞线损失的三倍，这是由于该断裂钢绞线长度仅为 945 mm，无法在梁中完全锚固。本试验中断裂钢绞线残余预应力取平均值 1049 MPa。

#tableblock("7.2", [不同阶段钢绞线有效预应力变化], {
  datatable(
    ([类型, 初始预应力（MPa）, 断裂前有效预应力（MPa）, 预应力损失 $rho_1$（%）, 断裂后残余预应力（MPa）, 预应力损失 $rho_2$（%）],),
    (
      ([PT0, 1124, 1115, 0.80, /, /],),
      ([PT1, 1119, 1109, 0.96, 1087, 1.94],),
      ([PT2（左）, 1090, 1079, 0.98, 1009, 6.55],),
      ([PT2（右）, 1090, 1079, 0.98, 1039, 3.77],),
      ([PT3（左）, 1084, 1069, 1.32, 1046, 2.17],),
      ([PT3（右）, 1084, 1069, 1.32, 1049, 1.87],),
      ([PT4（左）, 1089, 1077, 1.12, 1061, 1.53],),
      ([PT4（右）, 1089, 1077, 1.12, 1051, 2.39],),
    ),
    widths: (1.3fr, 1.2fr, 1.5fr, 1.3fr, 1.5fr, 1.3fr),
    size: 7.9pt,
  )
})

#heading(level: 2)[7.4　钢绞线断裂后 PT 梁的残余预应力]

#heading(level: 3)[7.4.1　残余预应力计算]

已有一些确定 PC 构件残余预应力的方法，包括去压荷载法、切索法和开裂弯矩法 [3]。去压荷载法和切索法分别通过测试重复荷载和钢绞线应变评估残余预应力。腐蚀会导致粘贴在钢绞线表面的应变片失效；重复荷载监测操作复杂，需要应变片和裂缝张开传感器共同确定。上述方法均不适用于确定二次锚固产生的预应力。

首次开裂荷载易于监测，有利于评估二次锚固产生的预应力。此外，一些研究也采用开裂弯矩试验法计算既有 PC 结构的残余预应力 [12, 34]。本研究采用开裂弯矩法评估二次锚固产生的预应力。

腐蚀引起的钢绞线断裂可通过二次锚固重建新预应力。研究表明，PC 梁中的预应力与其开裂荷载有关，预应力较小时 PC 梁更容易开裂 [3]。加载过程中，断裂钢绞线试件底部混凝土主要承受自重引起的拉应力、施加荷载引起的拉应力以及二次锚固引起的预压应力。随着施加荷载持续作用，试件梁底部混凝土压应力逐渐减小；当施加荷载使试件梁底部混凝土首次开裂时，裂缝处底部混凝土拉应力等于混凝土抗拉强度，此时施加荷载即为开裂荷载。基于上述原理，断裂钢绞线二次锚固在局部锈蚀 PT 梁中产生的残余预应力 $P$ 可表示为

#eqn("7.1", $ P = (M_s y_z \/ I_z + M_c y_z \/ I_z - f_t)/(1\/A + e y_z \/ I_z) , $)

其中 $M_s$ 为梁自重形成的弯矩；$y_z$ 为开裂位置梁底边缘至换算截面重心的距离；$M_c$ 为开裂荷载形成的弯矩；$f_t$ 为混凝土抗拉强度；$e$ 为开裂位置钢绞线中心至换算截面重心的距离；$I_z$ 为开裂位置试验梁惯性矩；$A$ 为组合截面面积。

断裂钢绞线中的预应力重分布会影响梁的开裂荷载和极限荷载。通过静力加载试验研究不同钢绞线断裂位置后张法混凝土的开裂行为和极限荷载。梁采用四点受弯试验，剪弯跨和纯弯跨分别为 1300 mm 和 1000 mm。对梁单调施加荷载直至破坏，采用荷载传感器测量荷载；采用 5 个百分表测量支座、加载点和跨中截面的竖向位移；梁两侧 5 cm × 5 cm 网格用于描述裂缝分布。加载装置见图 7.5。

#imgfig("7.5", [试验加载布置（单位：mm）：a 示意图；b 照片], "figures/img/fig7_5.png", width: 82%)

以下分析中梁的挠度取跨中竖向位移。梁的荷载—挠度曲线由开裂点和屈服点分为三个区域，如图 7.6 所示。开裂点前的第一区域，各梁荷载—挠度曲线具有相似变形行为，表明钢绞线断裂对开裂前 PT 梁抗弯刚度影响可忽略，未开裂梁抗弯刚度由混凝土截面惯性矩决定。开裂点后的第二区域，断裂钢绞线梁曲线斜率小于 PT0，表明钢绞线断裂导致混凝土开裂后梁刚度降低；刚度退化随钢绞线断裂位置向跨中移动而增大。屈服点之后，梁挠度随施加荷载的微小增加迅速增大；最终，当主裂缝超过临界宽度或梁顶混凝土压碎时梁破坏。

#imgfig("7.6", [试件荷载—挠度曲线], "figures/img/fig7_6.png", width: 50%)

表 7.3 给出了梁的开裂荷载。四个 PT 试件的开裂荷载与钢绞线断裂位置有关。随着钢绞线断裂位置由锚固区向跨中区域移动，梁开裂荷载逐渐降低。由开裂荷载按式 (7.1) 计算二次锚固在 PT 试件中产生的残余预应力，结果见表 7.3。

#tableblock("7.3", [梁的开裂荷载与残余预应力], {
  datatable(
    ([梁编号, 断裂位置, 开裂荷载（kN）, 残余预应力（kN）, 预应力损失（%）],),
    (
      ([PT0, 对比梁, 61, 153.42, /],),
      ([PT1, 锚固区, 56, 132.44, 13.68],),
      ([PT2, $L\/4$ 区域, 41, 63.44, 58.65],),
      ([PT3, $3L\/8$ 区域, 30, 44.94, 70.71],),
      ([PT4, 跨中区域, 25, 7.09, 95.38],),
    ),
    widths: (0.9fr, 1.4fr, 1.3fr, 1.4fr, 1.3fr),
    size: 8.4pt,
  )
})

PT 梁中的残余预应力由钢绞线断裂位置决定。当钢绞线在锚固区断裂时，断裂钢绞线回缩力用于产生新预应力以抵抗外荷载，二次锚固形成的预应力仅比初始预应力低 13.68%。随着钢绞线断裂位置由锚固区向跨中区域移动，断裂钢绞线回缩力逐渐减小，相应预应力降低。当钢绞线断裂位置位于跨中区域时，预应力降低 95.38%，此时梁预应力几乎完全丧失，抗裂能力退化至与对比梁 PT0 相同。

#heading(level: 3)[7.4.2　残余预应力与钢绞线断裂位置的关系]

钢绞线断裂引起的 PT 结构预应力损失用残余预应力与初始预应力之比反映。图 7.7 给出了残余预应力与钢绞线断裂位置关系的曲线。PT 梁中的残余预应力 $P_c$ 写为

#eqn("7.2", $ P_c = (0.0688 L^2 - 0.5688 L + 0.927) P_0 , $)

其中 $L$ 为钢绞线断裂位置至梁端的距离，$P_0$ 为 PT 梁中的初始预应力。相容系数大致服从二次抛物线分布规律，与抛物线拟合的相关系数 $R^2 = 0.9793$。

#imgfig("7.7", [残余预应力与钢绞线断裂位置的关系], "figures/img/fig7_7.png", width: 50%)

截面预应力沿锚固长度变化，在二次传递长度之外保持恒定 [20, 22]。锚固长度定义为梁产生界面力以平衡断裂钢绞线回缩力所需的最短长度。四个 PT 试件的首次裂缝位置均在传递长度之外。计算本试验开裂荷载时，将截面预应力简化为常值。需要指出的是，钢绞线断裂后截面预应力沿二次传递长度的变化较为复杂，有待进一步研究。

#heading(level: 2)[7.5　断裂钢绞线二次锚固的数值模型]

#heading(level: 3)[7.5.1　数值模型建立]

建立与试件尺寸相同的 4000 mm × 200 mm × 350 mm 数值模型，预测钢绞线断裂后二次锚固的传递长度与残余预应力，如图 7.8a 所示。模型网格尺寸 25 mm。灌浆材料、混凝土、钢筋和预应力钢绞线采用不同类型单元模拟。在支座处放置矩形金属垫片以避免单元畸变，然后组装各部件。灌浆材料和混凝土采用八节点六面体单元模拟，钢绞线和钢筋采用两节点线性三维桁架单元模拟。钢绞线螺旋形状的建模会增加模型复杂性并降低计算效率，因此按等截面积原则将钢绞线形状简化为圆形。

#imgfig("7.8", [数值模拟：a 模型；b、c CDP 模型中组分单轴应力—应变曲线；d 钢筋应力—应变；e 钢绞线应力—应变；f 黏结应力—滑移], "figures/img/fig7_8.png", width: 82%)

采用 Xiong 等 [33] 提出的混凝土损伤塑性模型模拟混凝土和灌浆材料的本构模型（图 7.8b、c）。受拉和受压组分的应力—应变关系（$sigma$–$epsilon$）由式 (7.3) 和式 (7.4) 表达：

#eqn("7.3", $ sigma_t = (1 - d_t) E_0 (epsilon_t - overline(epsilon)_t^(c k)) , $)
#eqn("7.4", $ sigma_c = (1 - d_c) E_0 (epsilon_c - overline(epsilon)_c^(p l)) , $)

其中 $sigma_t$ 为受拉组分应力；$sigma_c$ 为受压组分应力；$d_t$ 和 $d_c$ 分别为组分受拉、受压损伤变量；$epsilon_t$ 和 $epsilon_c$ 分别为组分受拉、受压应变；$overline(epsilon)_t^(c k)$ 为组分开裂应变；$overline(epsilon)_c^(p l)$ 为受压组分等效塑性应变；$E_0$ 为组分弹性模量。

钢筋应力—应变关系（图 7.8d）采用 Li 等 [15] 提出的双线性本构模型，如式 (7.5) 所示：

#eqn("7.5", $ sigma = cases(
  E_s epsilon & quad epsilon < epsilon_y ,
  sigma_y + 0.01 E_s (epsilon - epsilon_y) & quad epsilon >= epsilon_y
) , $)

其中 $E_s$ 为钢筋弹性模量；$sigma_y$ 为钢筋屈服强度；$epsilon_y$ 为钢筋屈服应变。

预应力钢绞线应力—应变关系（图 7.8e）采用 Wang 等 [30] 提出的双线性本构模型，如式 (7.6) 所示：

#eqn("7.6", $ sigma = cases(
  E_p epsilon & quad epsilon < epsilon_(p y) ,
  sigma_(p y) + 0.01 E_(p p) (epsilon - epsilon_(p y)) & quad epsilon >= epsilon_(p y)
) , $)

其中 $E_p$ 为钢绞线弹性模量；$sigma_(p y)$ 为钢绞线屈服强度；$E_(p p)$ 为钢绞线硬化模量；$epsilon_(p y)$ 为钢绞线屈服应变。

#heading(level: 3)[7.5.2　界面黏结—滑移模拟]

模型中针对不同情况赋予不同界面黏结性能。为简化建模，将钢筋嵌入混凝土中。建立钢绞线—灌浆材料界面单元，界面黏结—滑移采用两节点非线性弹簧模拟，如图 7.9 所示。非线性弹簧由两个节点组成，每个节点具有一个自由度，钢绞线和灌浆材料分别连接这两个节点。非线性弹簧分别沿 $x$、$y$、$z$ 三个方向设置，$x$ 和 $y$ 方向弹簧刚度设为无穷大，表明非线性弹簧两节点仅允许沿 $z$ 方向相对运动，即钢绞线—灌浆材料界面仅出现沿钢绞线纵向的滑移。假定界面黏结滑移仅出现在钢绞线—灌浆材料界面，通过将钢筋嵌入混凝土简化数值建模。

#imgfig("7.9", [混凝土—灌浆材料界面与灌浆材料—钢绞线界面的相互作用], "figures/img/fig7_9.png", width: 82%)

数值模型（图 7.8f）采用 Wang 等 [32] 提出的钢绞线黏结应力—滑移模型。该模型可分为三个不同阶段：(1) 非线性增大阶段；(2) 线性下降阶段；(3) 恒定残余黏结应力阶段，如式 (7.7) 所示：

#eqn("7.7", $ tau = cases(
  tau_m (delta/delta_m)^alpha & quad 0 <= delta <= delta_m ,
  tau_m - (tau_m - tau_u) ((delta - delta_m)/(delta_u - delta_m)) & quad delta_m <= delta <= delta_u ,
  tau_u & quad delta_u < delta
) , $)

其中 $tau_m$ 为最大黏结应力，取 $1.25 sqrt(f_(c k))$；$f_(c k)$ 为混凝土特征抗压强度；$tau_u$ 为残余黏结应力，取 $0.4 tau_m$；最大黏结应力 $tau_m$ 对应滑移 3 mm，残余黏结应力 $tau_u$ 对应滑移 12 mm；$alpha$ 为常数，取 0.4。

将黏结应力—滑移曲线划分为若干微段，假定每个微段足够小且微段内黏结应力恒定，即每个微段内弹簧刚度为常数。根据每个微段内界面力与弹簧力一致，可得到滑移为 $delta_i$ 时弹簧刚度 $K(delta_i)$，如式 (7.8) 所示：

#eqn("7.8", $ K(delta_i) = (tau(delta_i) C_p l_p)/(d delta_i) , $)

其中 $tau(delta_i)$ 为滑移 $delta_i$ 时的钢绞线黏结强度；$C_p$ 为钢绞线周长；$l_p$ 为每个弹簧所包含的钢绞线长度。

#heading(level: 3)[7.5.3　钢绞线断裂模拟]

高应力下钢绞线易发生应力腐蚀，应力腐蚀可能引起钢绞线脆性断裂，改变断裂钢绞线的锚固形式。钢绞线断裂后的新锚固形式与 PC 结构锚固形式不同：一端为灌浆材料粘结锚固，另一端为锚具锚固。ABAQUS 中的模型改变相互作用允许单元失活与重新激活，可模拟部分模型的临时移除与恢复。因此，本模型通过模型相互作用变化模拟钢绞线断裂。

为避免钢绞线断裂前预应力引起钢绞线滑移，在预应力模拟前先使灌浆材料单元失活。模型采用降温法模拟钢绞线预应力，温降 $Delta T$ 写为

#eqn("7.9", $ Delta T = (N_p)/(alpha E_p A_p) , $)

其中 $N_p$ 为钢绞线初始预应力；$alpha$ 为热膨胀系数，取 $1.2 times 10^(-5) "\/°C"$；$E_p$ 为钢绞线弹性模量；$A_p$ 为钢绞线截面积。

断裂钢绞线向试件端部回缩，导致钢绞线—灌浆材料界面滑移。根据非线性弹簧和钢绞线的黏结应力—滑移模型，模拟钢绞线—灌浆材料界面的黏结滑移。采用上述方法，数值模型能够很好地模拟断裂钢绞线二次锚固的整个过程。钢绞线断裂后二次锚固全过程的数值模拟步骤如下：

*步骤 1*：激活除灌浆材料外的数值模型单元；

*步骤 2*：通过降温法模拟钢绞线预应力；

*步骤 3*：重新激活灌浆材料单元，模拟后张法混凝土梁的灌浆过程；

*步骤 4*：重新激活预应力钢绞线与灌浆材料之间的弹簧单元，模拟黏结滑移；

*步骤 5*：使断裂位置处钢绞线单元失活，实现钢绞线断裂模拟。

#heading(level: 3)[7.5.4　模型验证]

数值模型结果与试验结果的比较验证了所提模型的合理性。由于模型中钢绞线采用两节点线性三维桁架单元模拟，钢绞线仅承受纵向界面力和预应力，因此钢绞线仅沿其方向产生应变。通过数值模型中灌浆材料纵向应变的变化，可间接获得钢绞线断裂后的二次传递长度。图 7.10 给出了钢绞线断裂后的数值应变曲线。

#imgfig("7.10", [数值应变与二次传递长度], "figures/img/fig7_10.png", width: 82%)

钢绞线断裂后，除 PT2 左侧断裂钢绞线外，断裂钢绞线应变在距断裂位置一定距离处趋于稳定，如图 7.10 所示。这表明断裂钢绞线通过二次锚固在梁中被锚固。试验与数值计算的二次传递长度比较见表 7.4。断裂钢绞线二次传递长度的试验与数值计算平均相对误差为 3.5%，表明数值模拟能够很好地预测断裂钢绞线的二次传递长度。

#tableblock("7.4", [断裂钢绞线二次传递长度的试验与数值结果], {
  datatable(
    ([类型, PT1, PT2（左）, PT2（右）, PT3（左）, PT3（右）, PT4（左）, PT4（右）],),
    (
      ([试验结果（mm）, 1101, 960, 1109, 1165, 1133, 1138, 1151],),
      ([数值结果（mm）, 1137, 960, 1148, 1206, 1174, 1181, 1192],),
      ([相对误差（%）, 3.3, /, 3.5, 3.5, 3.6, 3.8, 3.6],),
    ),
    widths: (1.4fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
    size: 8.1pt,
  )
})

钢绞线仅受始终沿其方向的界面力和预应力作用。沿钢绞线方向的应力变化可视为钢绞线预应力变化，如图 7.11 所示。沿钢绞线方向的纵向应力从断裂位置逐渐增大，最终在传递区域之外趋于恒定。钢绞线断裂后二次锚固的残余预应力可用上述恒定应力表示。试验测量与数值计算所得断裂钢绞线残余预应力见图 7.12，数值模型结果与试验结果吻合良好，平均相对误差为 2.5%，考虑材料变异性时可以接受。这表明本数值模型能够准确预测断裂钢绞线的残余预应力。

以断裂位置左侧钢绞线为例，研究了不同断裂位置对断裂钢绞线残余预应力和二次传递长度的影响，如图 7.13 所示。一旦断裂钢绞线长度超过二次传递长度，二次传递长度趋于常值。钢绞线断裂位置决定断裂钢绞线的残余预应力：当断裂钢绞线长度小于二次锚固传递长度时，断裂钢绞线无法在灌浆材料中完全锚固，导致断裂钢绞线残余预应力远小于初始有效预应力；当断裂钢绞线长度超过二次传递长度时，断裂钢绞线将在混凝土中完全再锚固，预应力损失较小。

#imgfig("7.11", [数值模型中沿钢绞线方向的应力变化], "figures/img/fig7_11.png", width: 82%)

#imgfig("7.12", [断裂钢绞线残余预应力的试验与数值结果], "figures/img/fig7_12.png", width: 64%)

#imgfig("7.13", [断裂钢绞线的二次传递长度与残余预应力], "figures/img/fig7_13.png", width: 50%)

#heading(level: 2)[7.6　钢绞线断裂后损伤控制截面与抗弯承载力评估]

根据损伤控制截面传递原理，提出计算钢绞线断裂后 PT 梁抗弯承载力的方法。该方法根据钢绞线断裂位置选择不同损伤控制截面计算抗弯承载力。为简化计算作如下假定：(1) 钢绞线断裂位置预应力完全丧失；(2) 当损伤控制截面位于跨中纯弯区时，受拉和受压钢筋应力取屈服强度；(3) 当损伤控制截面位于钢绞线断裂位置时，受拉和受压钢筋应力分别取极限强度和屈服强度。

计算步骤如下：

首先，假定损伤控制截面位于跨中纯弯区，PT 梁抗弯承载力可计算为：

#eqn("7.10", $ F_u = 2/(L_2) [ f_(l q) A_l h_1 + f_(s q) A_s h_2 - f_(y q) A_y h_3 - ((f_(l q) A_l + f_(s q) A_s - f_(y q) A_y)^2)/(2 f_(c d) b) - (q L_1)/8 (4 L_2 - L_1) ] , $)

其中 $F_u$ 为钢绞线断裂后 PT 梁抗弯承载力；$f_(l q)$、$f_(s q)$ 和 $f_(y q)$ 分别为受拉钢筋、钢绞线和受压钢筋的屈服强度；$f_(c d)$ 为混凝土抗压强度；$A_l$、$A_s$ 和 $A_y$ 分别为受拉钢筋、钢绞线和受压钢筋的截面积；$h_1$、$h_2$ 和 $h_3$ 分别为梁截面顶部至受拉钢筋、钢绞线和受压钢筋中心的距离；$L_1$ 为梁长；$L_2$ 为加载点至支座的距离；$b$ 为梁截面宽度；$q$ 为梁自重引起的荷载集度。

其次，假定损伤控制截面位于钢绞线断裂位置，PT 梁抗弯承载力可计算为：

#eqn("7.11", $ F_u = 2/(L_4) [ f_(l u) A_l h_1 - f_(y q) A_y h_3 - ((f_(l u) A_l - f_(y q) A_y)^2)/(2 f_(c d) b) - q/2 (L_1 L - L_1 L_3 - L^2) ] , $)

其中 $f_(l u)$ 为受拉钢筋极限强度；$L$ 为断裂位置至梁端的距离；$L_3$ 为支座至梁端的长度；$L_4$ 为分段长度：

#eqn("7.12", $ L_4 = cases(L - L_3 & quad L < L_2 + L_3 , L_2 & quad L >= L_2 + L_3) . $)

然后，将由式 (7.10) 计算的 $F_u$ 代入式 (7.11) 计算临界控制截面。当钢绞线在临界控制截面左侧断裂时，PT 梁取跨中纯弯区作为损伤控制截面按式 (7.10) 计算抗弯承载力；当钢绞线在临界控制截面右侧断裂时，PT 梁取钢绞线断裂位置作为损伤控制截面按式 (7.11) 计算抗弯承载力。通过上述步骤可计算不同钢绞线断裂位置 PT 梁的抗弯承载力，计算流程见图 7.14。

#imgfig("7.14", [钢绞线断裂后 PT 梁抗弯承载力计算流程图], "figures/img/fig7_14.png", width: 82%)

试验结果验证了所提计算方法的准确性。计算与试验抗弯承载力见表 7.5。计算抗弯承载力与试验抗弯承载力最大相对误差为 13.46%，平均相对误差为 5.21%，表明该计算方法可用于评估钢绞线断裂后 PT 梁的残余抗弯承载力。

#tableblock("7.5", [试验梁抗弯承载力计算数据], {
  datatable(
    ([类型, PT0, PT1, PT2, PT3, PT4],),
    (
      ([试验值（kN）, 214, 192, 175, 148, 140],),
      ([计算值（kN）, 202.21, 202.21, 202.21, 148.30, 142.17],),
      ([相对误差（%）, 5.83, 5.05, 13.46, 0.20, 1.53],),
    ),
    widths: (1.6fr, 1fr, 1fr, 1fr, 1fr, 1fr),
    size: 8.4pt,
  )
})

#heading(level: 2)[7.7　结论]

1. 断裂钢绞线通过界面力锚固在混凝土中形成新预应力。局部锈蚀 PT 梁二次锚固的传递长度为 1133 mm。当断裂钢绞线长度超过二次传递长度时，二次锚固形成的预应力相比初始预应力略有降低。

2. 钢绞线断裂位置决定断裂钢绞线残余预应力分布。钢绞线在锚固区断裂时预应力损失为 13.68%；钢绞线断裂位置由锚固区向跨中区域移动时预应力损失增大；钢绞线在跨中区域断裂时预应力损失可达 95.38%。

3. 数值模型的特点是采用模型改变相互作用模拟钢绞线断裂过程及断裂钢绞线的二次锚固。预测结果表明本研究数值模型能够准确预测断裂钢绞线的残余预应力和二次传递长度。

4. 基于损伤控制截面传递原理，提出了计算断裂钢绞线 PT 梁抗弯承载力的方法。当钢绞线断裂位置位于临界控制截面左侧时，PT 梁取纯弯段作为破坏截面计算抗弯承载力；否则应以钢绞线断裂位置作为损伤控制截面计算 PT 梁抗弯承载力。

#heading(level: 2, outlined: false, bookmarked: false)[参考文献]

#refentry(1)[A.O. Abdelatif, J.S. Owen, M.F. Hussein, Modelling the prestress transfer in pre-tensioned concrete elements. Finite Elem. Anal. Des. 94, 47–63 (2015)]
#refentry(2)[ACI318-14, Building Code Requirements for Structural Concrete and Commentary (American Concrete Institute, Farmington Hill, 2011)]
#refentry(3)[N. Bagge, J. Nilimaa, L. Elfgren, In-situ methods to determine residual prestress forces in concrete bridges. Eng. Struct. 135, 41–52 (2017)]
#refentry(4)[S. Buchner, P. Lindsell, Testing of Prestressed Concrete Structures During Demolition, Structural Assessment: The Use of Full and Large Scale Testing (Butterworths, London, 1987), pp. 46–54]
#refentry(5)[D. Coronelli, A. Castel, N.A. Vu, R. François, Corroded post-tensioned beams with bonded tendons and wire failure. Eng. Struct. 31(8), 1687–1697 (2009)]
#refentry(6)[L. Dai, H. Bian, L. Wang, M. Potier-Ferry, J. Zhang, Prestress loss diagnostics in pretensioned concrete structures with corrosive cracking. J. Struct. Eng. 146(3), 04020013 (2020)]
#refentry(7)[L. Dai, H. Chen, L. Wang, Y. Ma, J. Zhang, Transfer length prediction in pre-tensioned concrete beams under corrosive cracking. Struct. J. 30, 938–948 (2021)]
#refentry(8)[C.N. Dang, R.W. Floyd, C.D. Murray, W.M. Hale, J.R. Martí-Vargas, Bond stress-slip model for 0.6 in. (15.2 mm) diameter strand. ACI Struct. J. 112(5), 625 (2015)]
#refentry(9)[C.N. Dang, C.D. Murray, R.W. Floyd, W.M. Hale, J.R. Mart-Vargas, Analysis of bond stress distribution for prestressing strand by Standard Test for Strand Bond. Eng. Struct. 72, 152–159 (2014)]
#refentry(10)[E. El Zghayar, K.R. Mackie, Z.B. Haber, W. Potter, Secondary anchorage in post-tensioned bridge systems. ACI Struct. J. 110(4), 629–638 (2013)]
#refentry(11)[R.W. Floyd, J.-S. Pei, J.P. Wright, Simple model for time-dependent bond transfer in pretensioned concrete using draw-in data. Eng. Struct. 160, 546–553 (2018)]
#refentry(12)[D.B. Garber, J.M. Gallardo, D.J. Deschenes, O. Bayrak, Experimental investigation of prestress losses in full-scale bridge girders. ACI Struct. J. 112(5), 553–564 (2015)]
#refentry(13)[B. Hwan Oh, E. Sung Kim, Y. Cheol Choi, Theoretical analysis of transfer lengths in pretensioned prestressed concrete members. J. Eng. Mech. 132(10), 1057–1066 (2006)]
#refentry(14)[JTG 3362-2018, Codes for Design of Highway Reinforced Concrete and Prestressed Concrete Bridge and Culverts (Ministry of Transport of the People’s Republic of China (MOT) (2018))]
#refentry(15)[C.Q. Li, S. Yang, M. Saaﬁ, Numerical simulation of behavior of reinforced concrete structures considering corrosion effects on bonding. J. Struct. Eng. 140(12), 04014092 (2014)]
#refentry(16)[F. Li, Y. Yuan, C.-Q. Li, Corrosion propagation of prestressing steel strands in concrete subject to chloride attack. Constr. Build. Mater. 25(10), 3878–3885 (2011)]
#refentry(17)[Y. Liu, Y. Fan, Q. Li, Experimental study on bonding properties between corroded strands and concrete. J. Build. Mater. 1–13 (2020) (in Chinese)]
#refentry(18)[Y. Mao, The low and model of corrosion of steel strands and concrete bonding performance degradation. Chin. Overseas Architect. 10, 110–113 (2014) (In Chinese)]
#refentry(19)[J. Martí-Vargas, P. Serna-Ros, M. Fernández-Prada, P. Miguel-Sosa, C. Arbeláez, Test method for determination of the transmission and anchorage lengths in prestressed reinforcement. Mag. Concr. Res. 58(1), 21–29 (2006)]
#refentry(20)[J.R. Martí-Vargas, E. García-Taengua, P. Serna, Influence of concrete composition on anchorage bond behavior of prestressing reinforcement. Constr. Build. Mater. 48, 1156–1164 (2013)]
#refentry(21)[J.R. Martí-Vargas, W. Hale, E. García-Taengua, P. Serna, Slip distribution model along the anchorage length of prestressing strands. Eng. Struct. 59, 674–685 (2014)]
#refentry(22)[J.R. Martí-Vargas, P. Serna, W. Hale, Strand bond performance in prestressed concrete accounting for bond slip. Eng. Struct. 51, 236–244 (2013)]
#refentry(23)[J.R. Martí-Vargas, P. Serna, J. Navarro-Gregori, L. Pallarés, Bond of 13 mm prestressing steel strands in pretensioned concrete members. Eng. Struct. 41, 403–412 (2012)]
#refentry(24)[G. Morcous, A. Hatami, M. Maguire, K. Hanna, M. Tadros, Mechanical and bond properties of 18-mm-(0.7-in.-) diameter prestressing strands. J. Mater. Civ. Eng. 24(6), 735–744 (2012)]
#refentry(25)[B.H. Oh, E.S. Kim, Realistic evaluation of transfer lengths in pretensioned, prestressed concrete members. Struct. J. 97(6), 821–830 (2000)]
#refentry(26)[G.P. Osborn, P.J. Barr, D.A. Petty, M.W. Halling, T.R. Brackus, Residual prestress forces and shear capacity of salvaged prestressed concrete bridge girders. J. Bridg. Eng. 17(2), 302–309 (2012)]
#refentry(27)[B.W. Russell, N.H. Burns, Measurement of transfer lengths on pretensioned concrete elements. J. Struct. Eng. 123(5), 541–549 (1997)]
#refentry(28)[B. Šavija, M. Luković, J. Pacheco, E. Schlangen, Cracking of the concrete cover due to reinforcement corrosion: a two-dimensional lattice model study. Constr. Build. Mater. 44, 626–638 (2013)]
#refentry(29)[M. Soliman, D.M. Frangopol, Life-cycle cost evaluation of conventional and corrosion-resistant steel for bridges. J. Bridg. Eng. 20(1), 06014005 (2015)]
#refentry(30)[L. Wang, T. Li, L. Dai, W. Chen, K. Huang, Corrosion morphology and mechanical behavior of corroded prestressing strands. J. Adv. Concr. Technol. 18(10), 545–557 (2020)]
#refentry(31)[L. Wang, J. Yi, J. Zhang, R.W. Floyd, Y. Ma, Bond behavior of corroded strand in pretensioned prestressed concrete beams. ACI Struct. J. 115(6) (2018)]
#refentry(32)[L. Wang, X. Zhang, J. Zhang, J. Yi, Y. Liu, Simplified model for corrosion-induced bond degradation between steel strand and concrete. J. Mater. Civ. Eng. 29(4), 04016257 (2017)]
#refentry(33)[Q. Xiong, X. Wang, A.P. Jivkov, A 3D multi-phase meso-scale model for modelling coupling of damage and transport properties in concrete. Cement Concr. Compos. 109, 103545 (2020)]
#refentry(34)[X. Zhang, L. Wang, J. Zhang, Y. Ma, Y. Liu, Flexural behavior of bonded post-tensioned concrete beams under strand corrosion. Nucl. Eng. Des. 313, 414–424 (2017)]
#refentry(35)[S. Zhao, Z. Zhen, C. Li, R. Guo, Experimental study on bonding properties of prestressing strand in corrugated pipes. Build. Sci. 35(11), 65–71 (2019) (In Chinese)]
#refentry(36)[Y. Zhao, X. Xu, Y. Wang, J. Dong, Characteristics of pitting corrosion in an existing reinforced concrete beam exposed to marine environment. Constr. Build. Mater. 234, 117392 (2020)]
