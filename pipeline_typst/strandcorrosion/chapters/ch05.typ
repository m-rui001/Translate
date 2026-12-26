#import "../template.typ": *
#import "../figures.typ": *

#heading(level: 1, outlined: true, bookmarked: true)[第 5 章　考虑旋转效应的锈蚀钢绞线黏结—滑移模型]

#heading(level: 2)[5.1　引言]

预应力钢绞线与混凝土之间的黏结性能对 PC 结构十分重要。为便于计算，钢绞线与混凝土之间的黏结可理想化为沿黏结界面的剪应力 [23]。在侵蚀环境中氯离子侵入会使钢绞线发生腐蚀，接触面损伤和锈胀开裂会破坏钢绞线黏结。

针对 RC 结构中锈蚀钢筋的黏结行为已有大量研究，可归纳为试验研究、理论分析和数值模拟。现有关于腐蚀影响下黏结强度的研究大多基于试验 [6, 31, 33]，且多数试验基于中心拉拔试验。现有试验表明，钢绞线黏结强度在腐蚀初期增大，超过某一临界腐蚀状态后下降，最终达到稳定状态。基于现有试验结果，文献 [38, 40] 建立了评估锈蚀钢绞线黏结强度退化的经验公式。然而，这些试验预测结果高度依赖试验条件，在实际工程中应用有限。

一些学者通过试验探讨了箍筋约束下锈蚀钢筋与混凝土之间的黏结—滑移行为。Almusallam 等 [3] 通过拉拔试验研究了锈蚀 RC 梁的黏结强度和破坏模式，讨论了保护层厚度、钢筋直径、混凝土强度、箍筋类型和裂缝宽度对锈蚀钢筋黏结性能的影响。Al-Hammoud 等 [2] 比较了静载和动载下锈蚀 RC 梁黏结性能的差异。Choi 等 [13] 讨论了自然腐蚀和加速腐蚀下混凝土结构黏结性能的差异，指出加速腐蚀方法可能低估腐蚀对黏结退化的影响。此外，一些学者还讨论了普通骨料和再生骨料锈蚀 RC 梁黏结行为的退化。

一些分析模型也被提出用于预测锈蚀 RC 梁的黏结性能。Wang 等 [38] 指出，锈蚀钢绞线与混凝土之间的黏结强度受腐蚀程度、钢筋类型、相邻间距和箍筋数量等多种因素影响，其中腐蚀程度对黏结强度影响最为显著。一些学者基于厚壁圆筒理论提出了预测锈蚀钢绞线黏结强度的模型，考虑钢筋腐蚀深度与混凝土径向位移之间的关系。Chen 等 [12] 提出了考虑开裂混凝土软化行为的锈蚀 RC 梁黏结强度预测模型。Abrishami 等 [1] 建立了先张法构件传递区和锚固区峰值黏结应力的计算模型。

一些学者采用有限元软件对锈蚀 RC 梁的黏结行为进行数值模拟。Lee 等 [23] 使用黏结平面单元和黏结界面单元模拟锈蚀 RC 梁的黏结行为。一些研究者采用摩擦型和损伤型两种数值方法模拟锈蚀 RC 梁的黏结性能。Bolmsvik 和 Lundgren [9] 分别讨论了腐蚀对带肋钢筋和光圆钢筋黏结性能的影响。一些学者采用格构方法模拟锈蚀 RC 梁的黏结性能，能够合理模拟裂缝中腐蚀产物填充程度的影响。这些研究均基于带肋钢筋，针对预应力钢绞线的研究很少。

基于上述研究背景，本章考虑钢绞线捻制结构引起的旋转特性，理论推导并分析锈蚀钢绞线的黏结强度模型：首先建立考虑钢绞线旋转的未锈蚀钢绞线黏结强度分析模型；然后理论分析锈胀开裂对锈蚀钢绞线极限黏结强度的影响；最后得到锈蚀钢绞线黏结强度的理论模型。

#heading(level: 2)[5.2　考虑旋转效应的钢绞线黏结强度]

桥梁中常用七丝预应力钢绞线，它由六根外丝绕中心丝捻制旋转而成。由于捻制结构，钢绞线达到极限黏结强度时往往伴随混凝土劈裂或钢绞线旋转。对于配置七丝钢绞线的拉拔梁，可识别出两种典型黏结破坏模式：混凝土劈裂破坏和拔出破坏。混凝土对钢绞线的约束决定这两种破坏模式，从而导致不同的黏结强度。混凝土劈裂破坏可解释为周围混凝土完全劈裂时的黏结破坏，如图 5.1a 所示；当钢绞线未受到保护层混凝土充分约束时发生劈裂破坏。相反，拔出破坏发生在约束良好的条件下。当约束充分时，由于钢绞线的捻制结构，钢绞线在达到混凝土最大约束应力前发生旋转滑移，此时混凝土未完全劈裂，如图 5.1b 所示。破坏模式由多种参数决定，包括钢绞线表面状况、保护层厚度和混凝土抗拉强度；此外，骨料尺寸也可能影响破坏模式，已有研究表明骨料尺寸会影响带肋钢筋的咬合作用。

#imgfig("5.1", [黏结破坏模式：a 混凝土劈裂破坏；b 拔出破坏], "figures/fig5_1.png", width: 82%)

一般而言，PC 结构在钢绞线周围设计足够的保护层和附加钢筋以防止劈裂破坏，因此最常见的破坏类型为拔出破坏。然而，钢绞线的拔出破坏与带肋钢筋不同：发生拔出破坏时，钢绞线并非直接从混凝土块中拔出，而是倾向于绕混凝土形成的孔道作螺旋运动而被拔出。钢绞线的黏结机理决定了其旋转行为。本部分理论分析螺旋钢绞线拔出破坏时的极限黏结强度。

#heading(level: 3)[5.2.1　黏结强度的理论表达式]

本部分根据伴随钢绞线旋转的拔出破坏模式提出黏结强度预测模型。一般而言，钢筋与混凝土之间的黏结应力可视为沿黏结界面的均匀剪应力。对于单根七丝钢绞线，平均黏结应力 $tau_b$ 写为：

#eqn("5.1", $ tau_b = F_p \/ (i dot pi dot d dot l_t) , $)

其中 $F_p$、$l_t$ 和 $d$ 分别为拉力、黏结长度和钢绞线公称直径；$i$ 为周长系数，七丝钢绞线可取 4/3 [23]。

钢绞线由绕中心直钢丝缠绕的六根螺旋外丝组成。由于外丝的螺旋形状，钢绞线任意横截面沿纵向的投影在一个捻距内不会完全重合。捻距定义为外丝绕中心丝旋转一周的距离。假定将钢绞线沿纵向划分为若干等长微段，每段高度为 $dif z$。钢绞线微段示意图见图 5.2。

#imgfig("5.2", [高度为 $dif z$ 的钢绞线微段示意图], "figures/fig5_2.png", width: 82%)

由图 5.2 可见，纵向长度 $dif z$ 与钢绞线投影平面上旋转角 $dif alpha$ 相关。假定六根外丝均匀缠绕在中心直钢丝上，$dif alpha$ 与 $dif z$ 的关系为：

#eqn("5.2", $ (dif alpha)/(2 pi) = (dif z)/(l_(l a y)) , $)

其中 $l_(l a y)$ 为钢绞线捻距。根据 ASTM A416 标准，$l_(l a y)$ 可近似取 $14 d$。

此外，外丝绕芯丝旋转产生倾角 $delta$（见图 5.2），可写为：

#eqn("5.3", $ tan delta = (r_c + r_e) dot (dif alpha)/(dif z) . $)

对于具有确定直径和捻距的钢绞线，联立式 (5.2) 和式 (5.3) 可计算 $delta$。因此，当捻距为 $14 d$ 时，对于不同直径的钢绞线，$delta$ 可确定为 8.7°。

由于倾斜平面与纵向相对应，螺旋肋上产生机械咬合力。钢绞线沿纵向的一个微段投影如图 5.3a 所示。

图 5.3a 中阴影部分为钢绞线肋提供咬合力的受力面积。阴影部分可近似视为六个不完整月牙形。假定钢绞线各外丝受力相同，取其中一根月牙形外丝进行分析，如图 5.3b 所示。该简化月牙形肋与带肋钢筋的肋相似。由于外丝的螺旋特征，承压面沿钢绞线长度呈螺旋形，导致边界条件复杂。假定提供机械咬合的肋仅由外丝的切向运动产生，而非中心丝旋转产生，因此可将螺旋面简化为平面，月牙形肋可与模拟带肋钢筋的肋相类比。带肋钢筋肋的受力分析与钢绞线受力分析相关 [11]。对于中心埋置钢绞线，假定六根外丝在某一截面处边界条件相同，因此可任取一根钢丝进行力学分析。值得指出的是，将钢绞线视为整体，故忽略钢丝之间作用力的影响。

#imgfig("5.3", [a 钢绞线一个微段沿纵向的投影；b 外丝肋上的有效承压面], "figures/fig5_3.png", width: 68%)

考虑作用在夹角为 $dif theta$ 的肋段上的力（见图 5.3b），肋面上相应面积 $dif A$ 写为：

#eqn("5.4", $ dif A = h_w / sin delta dot r_e dot dif theta , $)

其中 $h_w$ 为肋高；$theta$ 为不完整月牙形的有效覆盖角，取值范围为 $[-pi\/6, pi\/2]$。

图 5.4a 给出了单个肋上机械咬合力的受力分析。假定当黏结界面上的剪应力超过螺旋肋与混凝土之间的粘结能力和摩擦力时发生拔出破坏。作用在肋面上的机械咬合力可分解为与肋面法线成角度 $phi$ 的倾斜分力 $dif F_g$ 和平行于肋面的分力 $dif F_s$。$dif F_s$ 和 $dif F_g$ 可写为：

#eqn("5.5", $ dif F_s = sigma_c dot dif A , $)
#eqn("5.6", $ dif F_g = sigma_n dot dif A / cos phi , $)

#imgfig("5.4", [a 单个肋的受力分析；b 胀裂力产生的扭矩], "figures/fig5_4.png", width: 82%)

其中 $sigma_c$ 为肋承压面与混凝土之间的单位粘结强度，可估计为 $0.11 f_c$ [11]；$phi$ 和 $sigma_n$ 分别为钢绞线与混凝土之间的摩擦角及剪切破坏面上的法向应力。

力 $dif F_g$ 和 $dif F_s$ 可分解为 $dif F_(p u)$ 和 $dif F_(b u)$，其中 $dif F_(p u)$ 平行于钢绞线轴向，$dif F_(b u)$ 垂直于钢绞线轴向：

#eqn("5.7", $ dif F_(p u) = (sigma_n dot (dif A)/(cos phi)) dot sin(delta + phi) + sigma_c dot dif A dot cos delta , $)
#eqn("5.8", $ dif F_(b u) = (sigma_n dot (dif A)/(cos phi)) dot cos(delta + phi) - sigma_c dot dif A dot sin delta . $)

沿肋承压面对式 (5.7) 积分，可得到对总抗力的贡献 $F_p$：

#eqn("5.9", $ F_p = 6 integral_(-pi\/6)^(pi\/2) dif F_(p u) dif theta = 6 [ (sigma_n)/(cos phi) (sin(delta + phi))/(sin delta) + sigma_c dot cot delta ] dot A_r , $)

其中 $d_e$ 为外丝直径；$A_r$ 为一个不完整月牙形的面积，可写为：

#eqn("5.10", $ A_r = 2/3 { pi (d_e^2)/4 - pi (d_e)/2 [ (d_e)/2 - ((d_c + d_e)/2) dif alpha ] } , $)

其中 $d_c$ 为中心丝直径。

忽略中心丝与外丝直径差异，联立式 (5.9) 和式 (5.10) 可得长度 $dif z$ 范围内的 $F_p$：

#eqn("5.11", $ F_p = 2 [ (sigma_n)/(cos phi) dot (sin(delta + phi))/(sin delta) + sigma_c cot delta ] pi d_e^2 dif alpha . $)

将式 (5.11) 中的 $F_p$ 代入式 (5.1)，可得黏结应力：

#eqn("5.12", $ tau_b = 3/14 pi (d_e/d)^2 [ (sigma_n)/(cos phi) dot (sin(delta + phi))/(sin delta) + sigma_c dot cot delta ] . $)

由式 (5.12) 可见，$tau_b$ 与外丝直径与钢绞线公称直径之比 $d_e \/ d$、摩擦角 $phi$、钢绞线肋倾角 $delta$、混凝土与钢绞线单位粘结强度 $sigma_c$ 以及剪切面法向应力 $sigma_n$ 等参数有关。下面说明如何考虑钢绞线旋转来计算法向约束应力 $sigma_n$。

对于伴随钢绞线旋转的梁拔出破坏，对机械咬合力的径向分量 $dif F_(b u)$ 积分，会在外丝周围产生胀裂力 $F_(r i b)$（见图 5.4b）。因此，由于外丝的螺旋形状，钢绞线上作用有扭矩 $M_(r i b)$。当施加在钢绞线上的 $M_(r i b)$ 克服摩擦力提供的阻力时，钢绞线开始以螺旋方式旋转。钢绞线一旦旋转，其黏结强度和约束应力均达到峰值。因此，与伴随钢绞线旋转的梁拔出破坏相对应的法向应力 $sigma_n$ 视为临界约束应力 $sigma_(n, c r i t)$，可根据绕钢绞线中心的力矩平衡求得。

首先需计算外丝的 $F_(r i b)$。$F_(r i b)$ 由竖向力 $F_(r i b v)$ 和水平力 $F_(r i b h)$ 组成，分别写为：

#eqn("5.13", $ F_(r i b v) = integral_(-pi\/6)^(pi\/2) dif F_(b u) dot cos theta dot dif theta = 3/4 [ (sigma_n cos(delta + phi))/(cos phi sin delta) - sigma_c ] h_w d_e , $)
#eqn("5.14", $ F_(r i b h) = integral_(-pi\/6)^(pi\/2) dif F_(b u) dot sin theta dot dif theta = sqrt(3)/4 [ (sigma_n cos(delta + phi))/(cos phi sin delta) - sigma_c ] h_w d_e . $)

因此，单根外丝的 $F_(r i b)$ 写为：

#eqn("5.15", $ F_(r i b) = sqrt(F_(r i b v)^2 + F_(r i b h)^2) = sqrt(3)/2 [ (sigma_n cos(delta + phi))/(cos phi sin delta) - sigma_c ] h_w d_e . $)

#imgfig("5.5", [摩擦力产生的扭矩], "figures/fig5_5.png", width: 46%)

长度 $dif z$ 范围内六根外肋引起的扭矩 $M_(r i b)$ 用 $sigma_n$ 表示为：

#eqn("5.16", $ M_(r i b) = 9/2 [ (sigma_n cos(delta + phi))/(cos phi sin delta) - sigma_c ] d_e^3 dif alpha . $)

摩擦力绕钢绞线产生的扭矩 $M_(f r i)$ 假定沿肋面均匀分布（见图 5.5），可写为：

#eqn("5.17", $ (M_(f r i))/12 = integral_(-pi\/6)^(pi\/2) mu sigma_n dif A (d_e)/2 (cos theta)^2 + integral_(-pi\/6)^(pi\/2) mu sigma_n dif A sin theta ((d_e + d_c)/2 + (d_e)/2 sin theta) , $)

其中 $mu = tan phi$ 为摩擦系数。

假定中心丝直径 $d_c$ 与外丝直径 $d_e$ 相同，则摩擦力提供的扭矩 $M_(f r i)$ 可写为：

#eqn("5.18", $ M_(f r i) = (3 sqrt(3) + 2 pi) (mu sigma_n)/(sin delta) d_e^3 dif alpha . $)

令式 (5.16) 与式 (5.18) 相等，可得到伴随钢绞线旋转拔出破坏时式 (5.12) 中的应力 $sigma_(n, c r i t)$：

#eqn("5.19", $ sigma_(n, c r i t) = k dot sigma_c , $)

其中

#deq($ k = 1 \/ [ (cos(delta + phi))/(cos phi dot sin delta) - ((2 sqrt(3))/3 + (4 pi)/9) (tan phi)/(sin delta) ] . $)

将式 (5.19) 中的 $sigma_(n, c r i t)$ 代入式 (5.12)，可得黏结应力：

#eqn("5.20", $ tau_b = 3/14 pi (d_e/d)^2 [ (k dot sigma_c)/(cos phi) dot (sin(delta + phi))/(sin delta) + sigma_c dot cot delta ] . $)

值得注意的是，式 (5.19) 中的 $sigma_(n, c r i t)$ 是针对伴随钢绞线旋转的拔出破坏情况计算的，这种情况仅出现在约束良好的条件下。也就是说，若周围混凝土对钢绞线提供足够约束，式 (5.19) 中的 $sigma_(n, c r i t)$ 可能低于最大约束应力。此时应使用 $sigma_(n, c r i t)$ 而非最大约束应力，以避免高估黏结应力。

混凝土压应力 $sigma_n$ 定义为剪切破坏面上的法向应力，几乎垂直于钢绞线纵向。$sigma_n$ 的产生与钢绞线的螺旋特性密切相关：由于螺旋肋的形状，钢绞线被迫垂直于黏结面运动，从而在钢绞线周围产生径向约束应力。因此假定径向约束应力等于法向应力 $sigma_n$。

#heading(level: 3)[5.2.2　模型验证]

本部分收集了与拉拔试验相关的试验结果，共 63 个试件，包括 50 根直径 12.7 mm 钢绞线和 13 根直径 15.2 mm 钢绞线。将试验数据与模型分析结果进行比较。梁的其他细节（如最小保护层厚度和黏结长度）见表 5.1。此外，所选试验中所有钢绞线在拉拔试验前均处于无应力状态，与式 (5.12) 的应力状态一致。

在应用式 (5.20) 计算伴随钢绞线旋转的拔出破坏极限黏结应力前，还需确定所有所选试验中混凝土提供的最大约束应力 $sigma_(n, m a x)$，以避免高估黏结应力。对于具有一定保护层厚度和混凝土抗压强度的中心埋置钢绞线，周围混凝土提供的 $sigma_(n, m a x)$ 可视为常值。

引入 Den [16] 提出的混凝土约束模型确定最大约束应力 $sigma_(n, m a x)$。该约束压力模型与保护层厚度和混凝土强度密切相关。根据该研究，钢绞线周围混凝土可视为厚壁圆筒，圆筒内半径为钢绞线公称直径，外半径为混凝土最小保护层厚度。根据混凝土界面径向位移，确定未开裂、部分开裂和完全开裂等不同阶段混凝土的径向约束应力。在部分开裂阶段，当劈裂裂缝穿透约 70% 的圆筒壁厚时，径向应力达到最大值 $sigma_(n, m a x)$（Den [16]）；裂缝进一步穿透导致径向应力迅速降低。部分开裂阶段的径向约束应力 $sigma_n$ 写为：

#eqn("5.21", $ sigma_n = (r_k)/(r_s) f_(c t) ((c^2 - r_k^2)/(c^2 + r_k^2)) + f_(c t) [ (a dot 2 pi epsilon_c dot r_s)/(2 n dot w_0) ((r_k)/(r_s) - 1)^2 + b ((r_k)/(r_s) - 1) ] , $)

其中 $r_s = d\/2$ 为钢绞线公称半径；$c$ 为混凝土最小保护层厚度；$r_k$ 为裂缝前沿半径，取值从 $r_s$ 到 $c$；$f_(c t)$ 为混凝土抗拉强度；$a$ 和 $b$ 为常数，其值与开裂混凝土软化行为有关；$epsilon_c = f_(c t)\/E_c$，$E_c$ 为混凝土弹性模量；$n$ 和 $w_0$ 分别为虚拟劈裂裂缝数量（$n = 3$）和混凝土破坏时的最小裂缝宽度（$w_0 = 0.2$ mm）[32]。

式 (5.21) 中的应力 $sigma_n$ 随裂缝前沿 $r_k$ 发展而变化；但 $sigma_(n, m a x)$ 为常值，与特定保护层厚度和混凝土抗拉强度有关。当梁的 $r_k$ 穿透约 70% 圆筒壁厚时，径向约束应力达到峰值，即常值。

在确定式 (5.19) 和式 (5.21) 中的最大约束应力与临界约束应力前，需确定混凝土抗拉强度 $f_(c t)$、钢绞线与混凝土单位粘结强度 $sigma_c$、肋倾角 $delta$ 及摩擦系数 $mu$ 等参数。根据 ACI 318-14，抗拉强度 $f_(c t)$ 可与混凝土抗压强度 $f_c$ 关联为 $f_(c t) = 0.56 f_c^(1\/2)$。$sigma_c$ 取 $0.11 f_c$ [11]。所有数据中钢绞线均未涂层；根据已有研究，摩擦角 $phi$ 估计为 20°，对应摩擦系数 $mu = 0.36$。所有试验中倾角 $delta$ 取 8.7°。假定拔出破坏时承压面上没有多余混凝土粘结以增大倾角。

表 5.1 分别给出了直径 12.7 mm 和 15.2 mm 钢绞线的最大约束应力 $sigma_(n, m a x)$ 与伴随旋转拔出破坏的临界约束应力 $sigma_(n, c r i t)$ 之比。

#block(breakable: false)[
#tableblock("5.1", [既有研究试验梁详情与预测结果], {
  datatable(
    ([文献], [梁数量], [保护层（mm）], [黏结长度（mm）], [$sigma_(n, m a x) \/ sigma_(n, c r i t)$], [试验/预测（不考虑旋转）], [试验/预测（考虑旋转）]),
    (
      ([12.7 mm], [均值（标准差）], [], [], [], [], []),
      ([[24]], [12], [144], [457], [1.80], [1.83(0.31)], [1.04(0.17)]),
      ([], [4], [144], [457], [1.97], [2.05(0.06)], [0.96(0.25)]),
      ([], [7], [144], [200], [1.41], [3.67(0.88)], [1.03(0.17)]),
      ([], [6], [144], [457], [1.53], [2.11(0.32)], [1.02(0.15)]),
      ([], [7], [144], [457], [1.86], [2.12(0.32)], [0.95(0.23)]),
      ([], [6], [109], [457], [1.35], [2.33(0.88)], [0.92(0.36)]),
      ([], [8], [95], [305], [1.08], [2.15(0.95)], [1.02(0.31)]),
      ([15.2 mm], [均值（标准差）], [], [], [], [], []),
      ([], [6], [142], [200], [3.87], [3.92(1.48)], [1.01(0.34)]),
      ([], [7], [94], [305], [3.04], [2.98(0.74)], [0.99(0.17)]),
    ),
    widths: (1.3fr, 0.9fr, 1fr, 1.1fr, 1.4fr, 1.6fr, 1.6fr),
    size: 7.8pt,
  )
})
]

表 5.1 中所有所选文献的最大约束应力均大于伴随钢绞线旋转拔出破坏对应的约束应力。因此，式 (5.19) 中的径向约束应力可用于式 (5.20) 计算钢绞线拔出破坏时的极限黏结强度。表 5.1 和图 5.6 给出了试验与预测黏结强度的比较。

#imgfig("5.6", [黏结强度预测与试验结果：a 12.7 mm 钢绞线；b 15.2 mm 钢绞线], "figures/fig5_6.png", width: 82%)

图 5.6 和表 5.1 的结果表明，所提模型结合拔出破坏与钢绞线旋转，预测钢绞线与混凝土之间的极限黏结强度；考虑钢绞线旋转可提高预测精度。考虑钢绞线旋转后，直径 12.7 mm 钢绞线的试验结果与预测结果之比平均为 0.92～1.04，标准差最小为 0.15；直径 15.2 mm 钢绞线的平均比值为 0.99～1.01，标准差最小为 0.17。

#heading(level: 2)[5.3　锈蚀钢绞线黏结强度模型]

#heading(level: 3)[5.3.1　锈蚀钢绞线的极限黏结强度]

第 5.2 节首先对未锈蚀七丝钢绞线在混凝土劈裂破坏时的黏结强度进行了理论分析，然后研究了钢绞线承压面上的机械咬合力，并用钢绞线—混凝土界面的法向应力表示黏结应力。本节通过考虑腐蚀在界面产生的附加压力，修正未锈蚀钢绞线黏结模型，以预测锈蚀钢绞线的黏结强度。

第 5.2 节式 (5.12) 中未锈蚀钢绞线的黏结应力 $tau_b$ 与外丝直径与钢绞线公称直径之比 $d_e \/ d$、摩擦角 $phi$、肋相对钢绞线中心线的倾角 $delta$、单位粘结强度 $sigma_c$ 及沿剪切面的法向应力 $sigma_n$ 等参数有关。

为建立锈蚀钢绞线模型，需在锈蚀带肋钢筋黏结模型基础上增加其他参数：首先需考虑界面处的腐蚀压力；其次修正式 (5.12) 中的影响参数。因此，锈蚀钢绞线的极限黏结强度 $tau_b(rho_p)$ 可写为：

#eqn("5.22", $ tau_b(rho_p) = tau_(C P)(rho_p) + tau_(A D)(rho_p) + tau_(C O R)(rho_p) , $)

其中 $rho_p$ 为钢绞线腐蚀损失；$tau_(C P)(rho_p)$ 为最大约束应力的贡献；$tau_(A D)(rho_p)$ 为粘结应力的贡献；$tau_(C O R)(rho_p)$ 为腐蚀引起的压力贡献。

假定七根锈蚀钢丝直径减小量相同，并忽略中心丝与外丝原始半径差异，则任意锈蚀钢丝半径计算为 $r_(e s) = r_e - x$，其中 $r_e$ 为未锈蚀外丝半径。

本研究认为腐蚀效应均匀分布。腐蚀损失 $rho_p$ 可写为腐蚀深度 $x$ 的函数：

#eqn("5.23", $ rho_p = (1 - (r_e - x)^2/(r_e^2)) times 100% . $)

基于第 5.2 节式 (5.12) 的钢绞线黏结强度模型，$tau_(C P)(rho_p)$、$tau_(A D)(rho_p)$ 和 $tau_(C O R)(rho_p)$ 可写为：

#eqn("5.24a", $ tau_(C P)(rho_p) = 3/14 pi ((d_e(rho_p))/(d(rho_p)))^2 (sin(delta + phi)(rho_p))/(cos phi(rho_p) dot sin delta(rho_p)) sigma_(n, m a x)(rho_p) , $)
#eqn("5.24b", $ tau_(A D)(rho_p) = 3/14 pi ((d_e(rho_p))/(d(rho_p)))^2 cot delta(rho_p) sigma_c (rho_p) , $)
#eqn("5.24c", $ tau_(C O R)(rho_p) = mu(rho_p) dot p_r (rho_p) , $)

其中 $sigma_(n, m a x)(rho_p)$ 和 $p_r(rho_p)$ 分别为黏结破坏时周围混凝土在界面提供的最大径向约束应力和腐蚀引起的压力。

为定量描述腐蚀损伤其他影响参数的演化，假定摩擦系数 $mu$ 随腐蚀深度 $x$ 线性变化。锈蚀钢绞线与开裂混凝土之间的摩擦系数计算为 $mu = 0.345 - 0.26 (x - x_(c r))$ [7]。钢绞线氧化和腐蚀产物堆积改变了钢绞线—混凝土界面的化学粘结条件，肋面上的粘结应力发生定量退化。一些作者假定带肋钢筋的粘结力随腐蚀程度线性变化 [12, 15, 39]。基于带肋钢筋与钢绞线黏结机理的相似性，假定锈蚀钢绞线粘结力随腐蚀损失 $x$ 增大线性减小，$sigma_c$ 计算为 $sigma_c = 3 - 22.08 (x - x_(c r))$，其中 $x_(c r)$ 为保护层开裂时的临界腐蚀深度 [7]。

此外，还需计算腐蚀压力 $p_r(rho_p)$ 和 $sigma_(n, m a x)(rho_p)$。

#heading(level: 3)[5.3.2　黏结界面处的锈蚀压力]

界面腐蚀压力按以下过程测量：首先，考虑钢绞线截面特征，获得腐蚀产物体积膨胀引起的界面径向位移；其次，采用 Den [16] 提出的约束模型描述界面径向压力与径向位移的函数关系，据此推断腐蚀压力 $p_r(rho_p)$ 随腐蚀发展的变化。

基于厚壁圆筒理论推断界面腐蚀径向位移。圆筒半径为钢绞线处的最小混凝土保护层厚度。一般而言，腐蚀产物扩展导致从钢绞线—混凝土界面到混凝土外表面产生多条裂缝。假定这些裂缝朝向混凝土外表面发展，裂缝前沿半径记为 $r_i$。裂缝前沿 $r_i$ 处的混凝土应变值与混凝土名义拉应变 $epsilon_(c t)$ 一致，其中 $epsilon_(c t) = f_(c t)\/E_0$；$f_(c t)$ 为混凝土抗拉强度；$E_0$ 为混凝土弹性模量。

单位长度锈蚀钢绞线的体积损失 $Delta V_s$ 写为：

#eqn("5.25", $ Delta V_s = 6(pi r_e^2 - pi r_(e s)^2) = 6(2 pi r_e x - pi x^2) . $)

为简化计算，假定六根外丝的腐蚀产物沿钢绞线公称直径均匀分布，腐蚀产物外半径为 $r_r$。腐蚀产物发展示意图见图 5.7。

#imgfig("5.7", [厚壁圆筒模型], "figures/fig5_7.png", width: 46%)

腐蚀过程中，钢绞线腐蚀形成的产物不仅积聚在钢绞线周围，还渗入锈胀裂缝。腐蚀形成产物的体积 $Delta V_r$ 表示为：

#eqn("5.26", $ Delta V_r = m dot Delta V_s = pi (r_r^2 - r_0^2) + 6 pi (r_e^2 - r_(e s)^2) + (sum w dot (r_i - r_r))/2 , $)

其中 $sum w$ 为半径 $r_r$ 处锈胀裂缝宽度之和，可计算为：

#eqn("5.27", $ sum w = 2 pi u_r |_(r = r_0) = 2 pi (r_r - r_0) , quad r_r = r_0 + u_r . $)

界面处 $r = r_0$ 的锈胀径向位移 $u_r |_(r = r_0)$ 写为：

#eqn("5.28", $ u_r |_(r = r_0) = r_r - r_0 = ((m - 1)(12 r_c x - 6 x^2))/(r_0 + r_i) , $)

其中 $m$ 为腐蚀产物相对原始钢绞线的体积膨胀率。根据腐蚀产物类型，$m$ 范围为 1.7～6.15 [30]。

腐蚀过程中保护层按开裂程度可分为三个阶段：未开裂阶段、部分开裂阶段和完全开裂阶段 [12]。半径 $r_0$ 处的径向位移 $u_(r, r_0)$ 逐渐增大。分析表明，未开裂阶段和部分开裂阶段的腐蚀压力与径向位移密切相关；混凝土完全开裂后，腐蚀压力逐渐减小。由于式 (5.28) 已用 $x$ 表示 $u_(r, r_0)$，采用 Den [16] 提出的径向压力模型计算随开裂阶段发展的 $p_r$。该径向压力模型将 $u_(r, r_0)$ 与径向压力联系起来。

对于混凝土未开裂阶段，$u_(r, r_0)$ 与 $p_r$ 的函数关系可写为：

#eqn("5.29", $ u_(r, r_0) = (r_0 p_r)/(E_0) ((r_c^2 + r_0^2)/(r_c^2 - r_0^2) + nu_c) , $)

其中 $nu_c$ 为混凝土泊松比；$r_c$ 为圆筒半径，等于最小混凝土保护层厚度。

联立式 (5.26) 和式 (5.28) 可得未开裂阶段的 $p_r$，可表示为：

#eqn("5.30", $ p_r = ((m - 1) E_0 (r_c^2 - r_0^2)(12 r_b x - 6 x^2))/(2 r_0^2 [r_c^2 (1 + nu_c) + r_0^2 (1 - nu_c)]) . $)

当钢绞线—混凝土界面环向拉应力等于 $f_(c t)$ 时，出现混凝土未开裂阶段的最大腐蚀压力 $p_(r, 1)$：

#eqn("5.31", $ p_(r, 1) = f_(c t) (r_c^2 - r_0^2)/(r_c^2 + r_0^2) . $)

将式 (5.31) 代入式 (5.30) 可得腐蚀深度 $x_1$，它对应混凝土初始开裂。

部分开裂阶段中，未开裂圆筒和已开裂圆筒分别对 $p_r$ 和 $u_(r, r_0)$ 有贡献。基于虚拟裂缝模型，计算已开裂圆筒对径向位移的贡献 [32]，其中考虑开裂混凝土的双线性软化特性。开裂混凝土双线性软化模型见图 5.8。

#imgfig("5.8", [受拉开裂混凝土的双线性模型 [30]], "figures/fig5_8.png", width: 56%)

如图 5.8 所示，双线性曲线在点 $(alpha, beta)$ 处变化。$alpha$ 和 $beta$ 为双线性软化模型系数，与断裂能 $G_f$、混凝土抗拉强度 $sigma_(c t)$ 等开裂混凝土性能密切相关。根据 CEB-FIB 规范，$alpha$ 和 $beta$ 取 0.15，其中 $W$ 为归一化裂缝宽度，$W(r) = f_(c t) dot w(r) \/ G_f$，$w(r)$ 为半径 $r$ 处实际裂缝宽度；$G_f = 0.5 dot (alpha + beta) dot W_u dot f_(c t)$，$W_u$ 为破坏时的局部化变形。

部分开裂阶段的位移 $u_(r, r_0)$ 写为：

#eqn("5.32", $ u_(r, r_0) &= r_i epsilon_(c r)(1 + nu_c C_1) + epsilon_(c r) C_1 r_i ln((r_i)/(r_0)) \
  &quad + epsilon_(c r) b (r_i ln(r_i \/ r_0) - (r_i - r_0)) + (epsilon_(c r) a C_2)/4 (2 r_i^2 ln((r_i)/(r_0)) - r_i^2 + r_0^2) , $)

其中

#deq($ C_1 = (r_c^2 - r_i^2)/(r_c^2 + r_i^2) , quad C_2 = (2 pi epsilon_(c t))/(n W_u) , $)

$n$ 为虚拟裂缝数量；$a$ 和 $b$ 反映裂缝宽度对混凝土拉应力 $sigma_(c t, r)$ 的影响，不同情况下系数 $a$、$b$ 的取值见表 5.2。

部分开裂阶段的应力 $p_r$ 可写为：

#eqn("5.33", $ p_r = (r_i)/(r_0) f_(c t) C_1 + f_(c t) ( (a C_2 r_0)/2 ((r_i)/(r_0) - 1)^2 + b ((r_i)/(r_0) - 1) ) . $)

令式 (5.28) 与式 (5.32) 相等，可得到裂缝前沿半径 $r_i$ 与腐蚀深度 $x$ 的函数关系。将 $r_c$ 代入 $r_i$ 可得保护层完全开裂时的腐蚀深度 $x_2$。此外，将 $r_i$ 代入式 (5.33) 可得部分开裂阶段不同腐蚀深度 $x$ 下的应力 $p_r$。

完全开裂阶段已开裂圆筒对 $p_r$ 的贡献与部分开裂阶段相当。假定圆筒在任意半径 $r$ 处的总伸长量 $Delta_(t o t)$ 相同，其中 $Delta_(t o t) = 2 pi r dot epsilon_(c t) + n W_u (sigma_(c t, r)\/f_(c t) - b)\/a$。混凝土完全开裂阶段的位移 $u_(r, r_0)$ 写为：

#eqn("5.34", $ u_(r, r_0) = C_3 (n W_0)/(2 pi) + epsilon_(c r)(a C_3 + b)(r_c ln((r_c)/(r_0)) - r_c + r_0) - (a C_2 epsilon_(c r))/4 (2 r_c^2 ln((r_c)/(r_0)) - r_c^2 + r_0^2) , $)

其中 $C_3 = Delta_(t o t)\/(n W_u)$。应力 $p_r$ 可写为：

#eqn("5.35", $ p_r = f_(c t)(a C_3 + b)((r_c)/(r_0) - 1) - (f_(c t) a C_2 r_0)/2 (((r_c)/(r_0))^2 - 1) . $)

根据式 (5.30)、式 (5.33) 和式 (5.35) 可计算 $p_r$。上述腐蚀压力模型在混凝土开裂过程中需要迭代分析，实际结构评估中的各阶段表达式可能较为复杂。因此，需要在现有方程基础上建立简化方程以进行有效评估。腐蚀过程中腐蚀压力的原始图线见图 5.9。

#tableblock("5.2", [开裂混凝土软化行为对应的 $a$ 与 $b$], {
  datatable(
    ([$W$（mm）], [$a$], [$b$]),
    (
      ([$0 < W\/W_u <= alpha$], [$-(1 - beta)\/alpha$], [1]),
      ([$alpha < W\/W_u <= 1$], [$-beta\/(1 - alpha)$], [$beta\/(1 - alpha)$]),
    ),
    widths: (1.4fr, 1.2fr, 1.2fr),
    size: 8.4pt,
  )
})

#imgfig("5.9", [腐蚀压力计算值与拟合曲线的比较], "figures/fig5_9.png", width: 58%)

曲线总体趋势近似抛物线，直到混凝土完全开裂；随后应力 $p_r$ 急剧下降并缓慢趋近一个近似稳定值，这与指数函数的性质一致。因此，基于计算值的数据拟合，得到以临界腐蚀损失 $rho_(c r i t)$ 分段的分段简化函数。部分参数已被证明会影响应力 $p_r$，如保护层厚度 $r_c$、混凝土抗拉强度 $f_(c t)$ 和钢绞线直径 $r_0$，这些参数也需在方程中考虑。

#eqn("5.36", $ p_r = cases(
  [-56.7 rho^2 + (94.2 + r_0) rho + r_0^2 - 43.29] dot f_(c t) / r_0 & quad rho <= rho_(c r i t) ,
  (0.067 + 32.8 dot e^(-3 rho)) dot f_(c t) dot (r_c/r_0 - 1) & quad rho > rho_(c r i t) .
) $)

现有模型与简化方程预测的腐蚀压力比较见图 5.9，总体吻合良好。

#heading(level: 3)[5.3.3　黏结破坏时的约束应力]

为计算锈蚀钢绞线的极限黏结强度，需确定式 (5.24a) 中黏结破坏时的最大约束应力 $sigma_(n, m a x)$。对于无附加配筋梁，仅混凝土对钢绞线起约束作用；对于有附加配筋梁，$sigma_(n, m a x)$ 由周围混凝土与箍筋共同提供。Giuriani 等 [19] 修正了未锈蚀钢筋的开裂混凝土和箍筋约束模型，以纳入腐蚀影响。

#eqn("5.37a", $ sigma_(n, m a x)(rho_p) = sigma_(n, m a x c)(rho_p) + sigma_(n, m a x s)(rho_p) , $)
#eqn("5.37b", $ sigma_(n, m a x c)(rho_p) = { (b_p)/([d_0(rho_p) + 2 t_r(rho_p)]) - 1 } (a (W_t)/(W_0) + b) f_(c t) , $)
#eqn("5.37c", $ sigma_(n, m a x s)(rho_p) = { (n_s A_s)/([d_0(rho_p) + 2 t_r(rho_p)] S_v) } times E_(s t) sqrt((a_2 W_t^2)/(alpha_(s t)^2 d_(s t)^2) + (a_1 W_t)/(alpha_(s t) d_(s t)) + a_0) , $)

其中 $sigma_(n, m a x c)$ 和 $sigma_(n, m a x s)$ 分别为黏结破坏时开裂混凝土和箍筋提供的最大约束应力；$t_r(rho_p)$ 为腐蚀层厚度；$b_p$ 为试件宽度；$n_s$ 为 $b_p$ 范围内箍筋数量；$A_s$ 为试件箍筋截面积；$W_t$ 为虚拟裂缝宽度；$S_v$ 为箍筋间距；$E_(s t)$ 为箍筋弹性模量，$d_(s t)$ 为箍筋直径。$a_0$、$a_1$、$a_2$ 为系数，显然与箍筋局部黏结—滑移规律有关，其取值可参见文献 [19]。$alpha_(s t)$ 为箍筋形状系数，取 2。

需要说明的是，对于拔出破坏情况，基于式 (5.37) 的约束应力未考虑钢绞线旋转的影响。如前所述，当混凝土或横向钢筋提供的约束足够时，钢绞线由于其捻制结构发生旋转滑移，随后发生拔出破坏。这种情况下，梁在混凝土和钢筋约束达到最大值之前即因钢绞线旋转而破坏，这意味着式 (5.37) 中的最大约束在未锈蚀阶段和初期腐蚀阶段可能被高估。因此，需考虑伴随钢绞线旋转时拔出破坏的最大约束。

对于拔出破坏情况，当钢绞线旋转时，对机械咬合力的径向分量 $dif F_(b u)(rho_p)$ 积分，会在钢绞线周围产生胀裂力 $F_(r i b)(rho_p)$（见图 5.10）。由于外丝的螺旋结构，钢绞线上产生扭矩 $M_(r i b)(rho_p)$。初始拉拔阶段，钢绞线周围的摩擦力抵抗该扭矩；随着拉拔力进一步增大，当摩擦力无法抵抗扭矩时，钢绞线开始在混凝土槽内旋转。钢绞线旋转时，黏结强度和约束应力分别达到最大值。因此，与拔出破坏对应的约束应力 $sigma_n(rho_p)$ 可根据钢绞线中心力矩平衡计算。

#imgfig("5.10", [胀裂力与摩擦力之间的力矩平衡], "figures/fig5_10.png", width: 82%)

首先需确定单根外丝的作用力 $F_(r i b)(rho_p)$，它由竖向分量 $F_(r i b v)(rho_p)$ 和平行分量 $F_(r i b h)(rho_p)$ 组成，可表示为：

#eqn("5.38", $ F_(r i b v)(rho_p) = integral_(-pi\/6)^(pi\/2) dif F_(b u)(rho_p) dot cos theta dot dif theta = 3/4 [ (sigma_n(rho_p) cos(delta + phi(rho_p)))/(cos phi(rho_p) sin delta) - sigma_c (rho_p) ] h_w d_e (rho_p) , $)
#eqn("5.39", $ F_(r i b h)(rho_p) = integral_(-pi\/6)^(pi\/2) dif F_(b u)(rho_p) dot sin theta dot dif theta = sqrt(3)/4 [ (sigma_n(rho_p) cos(delta + phi(rho_p)))/(cos phi(rho_p) sin delta) - sigma_c (rho_p) ] h_w d_e (rho_p) . $)

因此，单根外丝的胀裂力 $F_(r i b)(rho_p)$ 可写为：

#eqn("5.40", $ F_(r i b)(rho_p) = sqrt(F_(r i b v)^2(rho_p) + F_(r i b h)^2(rho_p)) = sqrt(3)/2 [ (sigma_n(rho_p) cos(delta + phi(rho_p)))/(cos phi(rho_p) sin delta) - sigma_c (rho_p) ] h_w d_e (rho_p) . $)

长度 $dif z$ 范围内六根外丝肋引起的扭矩 $M_(r i b)(rho_p)$ 用 $sigma_n(rho_p)$ 表示为：

#eqn("5.41", $ M_(r i b)(rho_p) = 9/2 [ (sigma_n(rho_p) cos(delta + phi(rho_p)))/(cos phi(rho_p) sin delta) - sigma_c (rho_p) ] d_e^3 (rho_p) dif alpha . $)

摩擦力 $M_(f r i)(rho_p)$ 提供的扭矩假定沿肋面均匀分布（见图 5.10），最大扭矩 $M_(m a x)(rho_p)$ 可写为：

#eqn("5.42", $ (M_(m a x)(rho_p))/12 &= integral_(-pi\/6)^(pi\/2) mu(rho_p) sigma_n(rho_p) dif A (d_e(rho_p))/2 (cos theta)^2 \
  &quad + integral_(-pi\/6)^(pi\/2) mu(rho_p) sigma_n(rho_p) dif A sin theta ((d_f(rho_p) + d_e(rho_p))/2 + (d_e(rho_p))/2 sin theta) . $)

令 $d_f(rho_p) = d_e(rho_p)$，扭矩 $M_(m a x)(rho_p)$ 可简化为：

#eqn("5.43", $ M_(m a x)(rho_p) = (3 sqrt(3) + 2 pi) (mu(rho_p) sigma_n(rho_p))/(sin delta) d_e^3 (rho_p) dif alpha . $)

令式 (5.41) 与式 (5.43) 相等，可得临界约束应力 $sigma_(n, c r i t)(rho_p)$：

#eqn("5.44", $ sigma_(n, c r i t)(rho_p) = sigma_c (rho_p) \/ [ (cos(delta + phi(rho_p)))/(cos phi(rho_p) dot sin delta) - ((2 sqrt(3))/3 + (4 pi)/9) (tan phi(rho_p))/(sin delta) ] . $)

式 (5.44) 中的临界约束应力是针对伴随钢绞线旋转的拔出破坏计算的。这种情况下，梁在临界约束应力下破坏，式 (5.37) 中的约束应力无法达到最大值。对于该破坏模式，应以临界约束应力替代最大约束应力，以避免高估极限黏结强度。当锈蚀梁的临界约束应力大于最大约束应力时，混凝土在拔出破坏前发生劈裂破坏，此时极限黏结强度可直接由式 (5.37) 得到 $sigma_(n, m a x)(rho_p)$。

#heading(level: 3)[5.3.4　模型验证]

通过比较试验结果与预测结果，验证所提模型预测锈蚀钢绞线与开裂混凝土之间极限黏结强度的有效性。采用直径 15.2 mm 锈蚀钢绞线试件的拉拔试验结果 [37] 进行比较。试验研究设计了 20 根无箍筋和有箍筋拉拔梁，加速钢绞线腐蚀使混凝土保护层开裂。所有梁尺寸均为 150 mm × 150 mm × 1200 mm，有效黏结长度 1100 mm，保护层厚度 67.4 mm。有箍筋梁配置 9 根间距 150 mm 的光圆钢筋作为附加约束。所有试验均通过从混凝土块中直接拔出钢绞线，研究锈胀裂缝对钢绞线黏结的影响，详见第 4 章第 4.2 节。

计算极限黏结强度前，需确定所提模型中的参数。本试验混凝土抗压强度 $f_c = 35$ MPa；混凝土抗拉强度 $f_(c t) = 0.56(f_c)^(1\/2) = 3.29$ MPa；混凝土弹性模量 $E_0 = 4735(f_c)^(1\/2) = 2.8 times 10^4$ MPa；开裂时混凝土拉应变 $epsilon_(c t) = 0.000117$；混凝土泊松比 $nu_c = 0.2$。此外，基于已知混凝土性能，估计开裂混凝土软化行为相关参数：破坏时局部化变形 $W_u = 0.2$ mm；腐蚀产物膨胀体积比 $m = 4.25$；虚拟裂缝数量 $n$ 根据既有研究假定为 3 或 4，基于钢绞线锈胀开裂的试验证据，本文最终取 $n = 4$ [36]。

#imgfig("5.11", [预测结果与试验结果的比较], "figures/fig5_11.png", width: 60%)

无箍筋梁与有箍筋梁的预测结果分别与试验结果比较，如图 5.11 和图 5.12 所示。由最大约束应力、粘结应力和压力分别引起的三个分量 $tau_(C P)(rho_p)$、$tau_(A D)(rho_p)$ 和 $tau_(C O R)(rho_p)$ 的变化也可表示为腐蚀损失的函数。

由图 5.11 的比较结果可见，无箍筋梁极限黏结强度的预测与试验结果吻合良好，尤其是腐蚀损失大于 2% 时。预测结果随钢绞线腐蚀发展而变化：混凝土开裂初期黏结强度首先增大；当裂缝穿透至约 2/3 保护层厚度或腐蚀损失超过 0.8% 时，黏结强度下降。在初期上升阶段，腐蚀压力对黏结强度提高贡献最大，因为界面胀裂应力和摩擦系数均增大，这与锈蚀带肋钢筋的结果相当 [7]。在随后的下降阶段，保护层完全开裂，腐蚀损失为 1.3% 时黏结强度迅速下降，约束应力和腐蚀压力的贡献均急剧降低。当腐蚀损失进一步增至 2% 以上时，黏结强度受约束应力与腐蚀压力的共同影响；此阶段所提理论模型能够较好地预测黏结强度及腐蚀损失进一步增大时的下降趋势。

#imgfig("5.12", [预测结果与试验结果的比较], "figures/fig5_12.png", width: 60%)

有箍筋梁的极限黏结强度预测见图 5.12。本部分所提模型能够合理预测锈蚀钢绞线极限黏结强度的演化，尤其是完全开裂混凝土；特别是考虑箍筋在约束模型中的附加贡献，可以很好地模拟箍筋延缓腐蚀引起的黏结退化的作用（见图 5.13）。

#imgfig("5.13", [箍筋延缓黏结退化的作用], "figures/fig5_13.png", width: 52%)

混凝土抗拉强度对黏结强度演化的影响见图 5.14。如预测所示，抗拉强度增大可导致黏结强度提高，这是因为腐蚀压力和约束应力的贡献与混凝土抗拉强度成正比。此外，比较两条随机曲线结果可见，随着腐蚀进一步发展，黏结强度差异逐渐减小；这是由于混凝土抗拉强度的软化行为：保护层完全开裂后，抗拉强度退化使其对黏结强度的影响减小。

#imgfig("5.14", [混凝土抗拉强度对黏结强度演化的影响], "figures/fig5_14.png", width: 52%)

此外，本节还研究了虚拟裂缝数量 $n$ 对黏结强度的影响（图 5.15）。如前所述，$n$ 可取 3 或 4，本节对两者进行比较。由图 5.15 曲线比较结果可知，$n = 3$ 时钢绞线与混凝土之间的黏结强度略低于 $n = 4$。

#imgfig("5.15", [虚拟裂缝数量对黏结强度的影响], "figures/fig5_15.png", width: 52%)

#heading(level: 2)[5.4　锈蚀钢绞线与混凝土的黏结—滑移模型]

#heading(level: 3)[5.4.1　局部黏结特性方法]

本研究改进 Haskett 等 [20] 提出的数值模型，以获得锈蚀钢绞线与混凝土之间合适的局部黏结—滑移关系，并采用试验力—位移曲线校准模型参数，详见下文。

给定假定的局部黏结—滑移关系，施加荷载 $F_p$ 下加载端滑移 $s_p$ 的表达式见图 5.17。为简化计算，将拉拔梁划分为若干区段，编号为 1 至 $n$，任意区段 $i$ 长度为 $l_i$；各区段的力和滑移值取其平均值。具体计算步骤见图 5.16。

#imgfig("5.16", [计算流程图], "figures/fig5_16.png", width: 60%)

#imgfig("5.17", [数值分析示意图], "figures/fig5_17.png", width: 82%)

已获得第二区段的 $F_2$ 和 $s_2$，数值程序继续重复计算其余区段 $i$ 的 $F_i$ 和 $s_i$，直至已知边界条件满足要求；若边界条件不满足，则修正假定的加载端滑移 $s_p$ 并重复上述过程。

根据黏结长度与有效黏结长度的相对关系，有两种边界条件：其一，对于黏结长度较长或拉拔荷载较小的试件，拉拔力沿钢绞线的传递局限于试件内部区段而未传至自由端，此时边界条件为某一区段 $i$ 处钢绞线的拉力 $F_i$ 和滑移 $s_i$ 均为 0；其二，对于黏结长度较短或拉拔荷载较大的试件，拉拔力传递至整个黏结区域，此时边界条件为自由端钢绞线拉力 $F_n$ 等于 0。

拉拔试验中钢绞线可能屈服，此时计算钢绞线应变 $epsilon_s$ 需考虑塑性变形影响。本研究采用 Zhang 等 [40] 提出的钢绞线弹塑性本构模型：

#eqn("5.45", $ sigma = cases(
  epsilon E_s & quad epsilon <= epsilon_(s y) ,
  f_(s y) + E_(s p)(epsilon - epsilon_(s y)) & quad epsilon > epsilon_(s y)
) , $)

其中 $f_(s y)$ 为钢绞线屈服强度；$epsilon_(s y)$ 为钢绞线屈服应变；$E_(s p)$ 为钢材硬化模量。

考虑塑性变形影响的钢绞线应变可计算为：

#eqn("5.46", $ epsilon_(s i) = cases(
  F_i/(A_s E_s) & quad F_i <= A_s f_(s y) ,
  epsilon_(s y) + F_i/(A_s E_(s p)) - f_(s y)/(E_(s p)) & quad F_i > A_s f_(s y)
) . $)

一些学者指出，当混凝土非线性变形发生时，混凝土应力超过其抗压强度的 33%；在此之前混凝土基本处于线弹性变形阶段 [21]。本节混凝土最大压应力约为 12 MPa，各梁实测抗压强度在 34.1～35.6 MPa 之间。因此，为简化计算，计算中不考虑混凝土非线性变形。

#heading(level: 3)[5.4.2　锈蚀钢绞线与混凝土的局部黏结—滑移]

现有研究提出了多种模型表达局部黏结应力—滑移关系。图 5.18a、b 分别给出了分段均匀函数和多折线线性函数 [4, 26, 35]，但这两种模型对当前研究而言过于简单。图 5.18c 为对数函数 [34]，该模型中黏结应力随荷载增大逐渐增大，没有下降段，可能导致黏结应力异常偏大。CEB 模式规范将函数分为四个不同区域，建议采用最大黏结应力平台描述带肋钢筋与混凝土之间的黏结行为，如图 5.18d 所示；但 Eligehausen 等 [17] 试验中未观察到平台。

为反映带肋钢筋与混凝土之间的局部黏结行为 [20, 25]，CEB 模式规范推荐了图 5.18d 的改进分布，如图 5.19 所示。黏结传递分为三个不同区域：黏结应力非线性增大至最大值区、黏结应力线性下降区和恒定残余强度区。改进模型中去除了最大黏结应力平台。如前所述，钢绞线黏结机理与带肋钢筋相似，因此带肋钢筋与混凝土之间的改进局部黏结应力—滑移模型也适用于描述钢绞线与混凝土之间的黏结行为。

#imgfig("5.18", [常见局部黏结应力—滑移模型：a 分段均匀分布；b 多折线分布；c 对数分布；d CEB 模式规范建议分布], "figures/fig5_18.png", width: 76%)

#imgfig("5.19", [改进的局部黏结应力—滑移模型], "figures/fig5_19.png", width: 50%)

该模型可描述黏结机理与黏结破坏模式：黏结力和黏结刚度由粘结力提供；随着滑移增大，粘结力逐渐消失，但钢绞线的滑移和旋转受到混凝土抵抗，在钢—混凝土界面产生摩擦力和机械咬合力；黏结应力随滑移增大而逐渐增至最大值；随后混凝土约束表面出现局部压碎和微裂缝，黏结应力逐渐减小，直至滑移过大、混凝土被剪坏或压碎；此时黏结力仅由纵向摩擦力提供，其值较小且基本恒定。

基于 CEB 模式规范，改进的黏结应力—滑移模型可写为：

#eqn("5.47", $ tau = cases(
  tau_(m a x) (s/s_2)^alpha & quad 0 <= s <= s_2 ,
  tau_(m a x) - (tau_(m a x) - tau_f) ((s - s_2)/(s_3 - s_2)) & quad s_2 <= s <= s_3 ,
  tau_f & quad s_3 <= s
) , $)

其中 $tau_(m a x)$ 和 $tau_f$ 分别为最大黏结应力和残余摩擦应力，$tau_f = 0.4 tau_(m a x)$；$alpha$、$s_2$ 和 $s_3$ 为常数。对于带肋钢筋，最大黏结应力 $tau_(m a x)$ 在良好黏结条件和其他黏结条件下分别计算为 $1.25 sqrt(f_(c k))$ 和 $2.5 sqrt(f_(c k))$，$f_(c k)$ 为混凝土特征抗压强度；$tau_f$ 取 $0.4 tau_(m a x)$；$alpha$ 和 $s_2$ 可分别取 0.4 和 3 mm；$s_3$ 表示带肋钢筋两肋之间的净间距。如前所述，埋置在混凝土中的钢绞线黏结机理与带肋钢筋非常相似，因此本节近似采用与带肋钢筋类似的参数表征钢绞线的局部黏结特性。由于钢绞线没有肋，假定 $s_3$ 表示为相邻钢丝与混凝土齿之间距离的一半，即 $s_3 = 0.5 s_l$，$s_l = s_t \/ sin alpha$，如图 5.20 所示。

#imgfig("5.20", [黏结机理：a 埋置于混凝土中的钢绞线；b 埋置于混凝土中的带肋钢筋], "figures/fig5_20.png", width: 82%)

将上述参数应用于局部黏结应力—滑移模型，并用梁 PS0 校准。最大黏结应力 $tau_(m a x)$ 取 $1.25 sqrt(f_(c k))$，$s_3$ 取 12.0 mm。由图 5.21 可见，计算得到的加载端荷载—位移曲线与试验加载端荷载—位移曲线吻合良好；梁 PS0 的预测破坏模式也与试验结果一致（即钢绞线断裂）。这表明局部黏结应力—滑移模型及假定参数适用于埋置于混凝土中的未锈蚀钢绞线。

#imgfig("5.21", [未锈蚀试件的试验与计算荷载—位移曲线], "figures/fig5_21.png", width: 50%)

对于锈蚀梁，这些参数需重新校准。如前所述，钢绞线腐蚀不仅影响黏结强度，还影响黏结刚度。根据式 (5.47)，黏结刚度与最大黏结应力 $tau_(m a x)$ 有关，因此对锈蚀梁修正局部黏结应力—滑移模型的表达式。

采用试验数据校准锈蚀梁的最大黏结应力 $tau_(m a x)$。图 5.22 比较了所有锈蚀梁的试验与校准荷载—位移曲线，计算曲线与试验曲线吻合良好，表明通过修正 $tau_(m a x)$，优化后的局部黏结应力—滑移模型同样适用于锈蚀梁。

#imgfig("5.22", [锈蚀梁的试验与计算力—位移曲线：a 梁 PS1、PS3、PS5、PS7；b 梁 PS2、PS4、PS6、PS9], "figures/fig5_22.png", width: 82%)

图 5.22 给出了锈蚀梁的最大黏结应力 $tau_(m a x)$。$tau'_(m a x)$ 为未锈蚀梁的最大黏结应力，其值为 $1.25 sqrt(f_(c k))$。腐蚀率较小的梁 PS1 和 PS2 的 $tau_(m a x)$ 大于未锈蚀梁的 $tau'_(m a x)$；腐蚀严重时，锈蚀梁的 $tau_(m a x)$ 小于未锈蚀梁的 $tau'_(m a x)$，且 $tau_(m a x)$ 随腐蚀损失增大而减小。

采用归一化最大黏结应力 $R$ 研究钢绞线腐蚀对黏结行为的影响，$R$ 定义为锈蚀梁最大黏结应力与相应原梁之比，如图 5.23 所示。图 5.23 还给出了 $R$ 随 $eta$ 变化的拟合曲线。由图可见，当腐蚀损失小于 6% 时，$R$ 可增大；但随着腐蚀进一步发展，归一化最大黏结应力显著降低。锈蚀 PC 与 RC 试件在拉拔试验中的黏结行为具有相似变化规律 [5, 8, 14, 18]。

#imgfig("5.23", [归一化最大黏结强度与腐蚀的关系], "figures/fig5_23.png", width: 50%)

基于图 5.23 中的试验数据，引入经验模型描述锈蚀钢绞线与混凝土之间黏结的逐渐退化：

#eqn("5.48", $ R = cases(
  1.0 & quad eta <= 6% ,
  2.03 e^(-0.118 eta) & quad eta > 6%
) . $)

为确认经验模型的准确性，将梁 PS8 的预测荷载—位移曲线与试验曲线比较，如图 5.24 所示。钢绞线发生过大滑移前，预测曲线与试验曲线较为接近；钢绞线滑移过大后，拉拔力增大受自由端未锈蚀钢绞线影响，经验模型无法预测这一现象，从而产生一定预测误差。总体而言，该经验模型对锈蚀钢绞线与混凝土之间黏结退化具有较高预测精度。

#imgfig("5.24", [梁 PS8 的预测与试验荷载—位移曲线], "figures/fig5_24.png", width: 50%)

研究发现轻微锈蚀钢绞线的黏结强度增大，黏结强度提高有利于混凝土构件；经验模型未考虑黏结强度增大，当腐蚀损失小于 6% 时假定钢绞线 $R$ 保持为 1.0，当腐蚀损失超过 6% 时 $R$ 呈指数下降。该经验模型可用于预测埋置于混凝土中的锈蚀钢绞线残余黏结强度。

#heading(level: 2)[5.5　结论]

1. 本文提出的黏结强度模型基于钢绞线螺旋形表面推导。通过理论分析，模型中考虑并应用了界面约束应力、混凝土抗压强度、钢绞线直径和摩擦系数等因素。

2. 预测结果与文献试验结果比较表明，该经验模型能够合理预测极限黏结强度；考虑钢绞线旋转可提高预测精度。

3. 基于锈蚀钢绞线的螺旋形特征，提出了锈蚀钢绞线与开裂混凝土之间的黏结强度模型，考虑了腐蚀压力、粘结力和约束对锈蚀钢绞线极限黏结强度的贡献。

4. 混凝土开裂初期极限黏结强度处于增大状态；当裂缝穿透约 2/3 混凝土保护层或梁腐蚀损失超过 0.8% 时，极限黏结强度下降；随着混凝土开裂进一步扩展，极限黏结强度逐渐衰减至残余值。

5. 提出了预测锈蚀钢绞线与混凝土之间残余黏结强度的简化经验模型：当腐蚀损失小于 6% 时，假定归一化最大黏结应力保持为 1.0；当腐蚀损失超过 6% 时，归一化最大黏结应力呈指数下降。

#heading(level: 2, outlined: false, bookmarked: false)[参考文献]

#refentry(1)[H.G. Abrishami, D. Mitchell, Bond characteristics of pretensioned strand. Mater. J. 90(3), 228–235 (1993)]
#refentry(2)[R. Al-Hammoud, K. Soudki, T.H. Topper, Confinement effect on the bond behaviour of beams under static and repeated loading. Constr. Build. Mater. 40, 934–943 (2013)]
#refentry(3)[A.A. Almusallam, A.S. Al-Gahtani, A.R. Aziz, Effect of reinforcement corrosion on bond strength. Constr. Build. Mater. 10(2), 123–129 (1996)]
#refentry(4)[J.M. Alsiwat, M. Saatcioglu, Reinforcement anchorage slip under monotonic loading. J. Struct. Eng. 118(9), 2421–2438 (1992)]
#refentry(5)[Y. Auyeung, P. Balaguru, L. Chung, Bond behavior of corroded reinforcement bars. Mater. J. 97(2), 214–220 (2000)]
#refentry(6)[E. Baran, T. Akis, S. Yesilmen, Pull-out behavior of prestressing strands in steel fiber reinforced concrete. Constr. Build. Mater. 28(1), 362–371 (2012)]
#refentry(7)[K. Bhargava, A. Ghosh, Y. Mori, S. Ramanujam, Models for corrosion-induced bond strength degradation in reinforced concrete. ACI Mater. J. 104(6), 594–603 (2007)]
#refentry(8)[K. Bhargava, A. Ghosh, Y. Mori, S. Ramanujam, Suggested empirical models for corrosion-induced bond degradation in reinforced concrete. J. Struct. Eng. 134(2), 221–230 (2008)]
#refentry(9)[R. Bolmsvik, K. Lundgren, Modelling of bond between three-wire strands and concrete. Mag. Concr. Res. 58(3), 123–133 (2006)]
#refentry(10)[L.M. Brearley Jr., D.W. Johnston, Pull-out bond tests of epoxy-coated prestressing strand. J. Struct. Eng. 116(8), 2236–2252 (1990)]
#refentry(11)[J. Cairns, R.B. Abdullah, Bond strength of black and epoxy-coated reinforcement-a theoretical approach. Mater. J. 93(4), 362–369 (1996)]
#refentry(12)[H.-P. Chen, J. Nepal, Analytical model for residual bond strength of corroded reinforcement in concrete structures. J. Eng. Mech. 142(2), 04015079 (2016)]
#refentry(13)[Y.S. Choi, S.-T. Yi, M.Y. Kim, W.Y. Jung, E.I. Yang, Effect of corrosion method of the reinforcing bar on bond characteristics in reinforced concrete specimens. Constr. Build. Mater. 54, 180–189 (2014)]
#refentry(14)[L. Chung, S.-H. Cho, J.-H.J. Kim, S.-T. Yi, Correction factor suggestion for ACI development length provisions based on flexural testing of RC slabs with various levels of corroded reinforcing bars. Eng. Struct. 26(8), 1013–1026 (2004)]
#refentry(15)[D. Coronelli, Corrosion cracking and bond strength modeling for corroded bars in reinforced concrete. Struct. J. 99(3), 267–276 (2002)]
#refentry(16)[J.A. Den Uijl, A.J. Bigaj, A bond model for ribbed bars based on concrete confinement. Heron-Engl. Edn. 41, 201–226 (1996)]
#refentry(17)[R. Eligehausen, E.P. Popov, V.V. Bertero, Local bond stress-slip relationships of deformed bars under generalized excitations, UCB/EERC83/23, 4, 69–80 (1982)]
#refentry(18)[C. Fang, K. Lundgren, L. Chen, C. Zhu, Corrosion influence on bond in reinforced concrete. Cem. Concr. Res. 34(11), 2159–2167 (2004)]
#refentry(19)[E. Giuriani, G. Plizzari, C. Schumm, Role of stirrups and residual tensile strength of cracked concrete on bond. J. Struct. Eng. 117(1), 1–18 (1991)]
#refentry(20)[M. Haskett, D.J. Oehlers, M.S. Mohamed Ali, Local and global bond characteristics of steel reinforcing bars. Eng. Struct. 30(2), 376–383 (2008)]
#refentry(21)[H.B. Kaushik, D.C. Rai, S.K. Jain, Stress-strain characteristics of clay brick masonry under uniaxial compression. J. Mater. Civ. Eng. 19(9), 728–739 (2007)]
#refentry(22)[K.H. Larson, R.J. Peterman, A. Esmaeily, Bond characteristics of self-consolidating concrete for prestressed bridge girders. PCI J. 52(4), 44–57 (2007)]
#refentry(23)[H.-S. Lee, T. Noguchi, F. Tomosawa, Evaluation of the bond properties between concrete and reinforcement as a function of the degree of reinforcement corrosion. Cem. Concr. Res. 32(8), 1313–1318 (2002)]
#refentry(24)[D.R. Logan, Acceptance criteria for bond quality of strand for pretensioned prestressed concrete applications. PCI J. 42(2), 52–90 (1997)]
#refentry(25)[X. Long, K.H. Tan, C.K. Lee, Bond stress-slip prediction under pullout and dowel action in reinforced concrete joints. ACI Struct. J 111(4), 977–987 (2014)]
#refentry(26)[L.N. Lowes, A. Altoontash, Modeling reinforced-concrete beam-column joints subjected to cyclic loading. J. Struct. Eng. 129(12), 1686–1697 (2003)]
#refentry(27)[J.R. Martí-Vargas, E. García-Taengua, P. Serna, Influence of concrete composition on anchorage bond behavior of prestressing reinforcement. Constr. Build. Mater. 48, 1156–1164 (2013)]
#refentry(28)[J.R. Martí-Vargas, P. Serna, W. Hale, Strand bond performance in prestressed concrete accounting for bond slip. Eng. Struct. 51, 236–244 (2013)]
#refentry(29)[C. Naito, G. Brunn, G. Parent, T. Tate, Comparative performance of high early strength and self consolidating concrete for use in precast bridge beam construction, ATLSS report, 05–03 (2005)]
#refentry(30)[S.J. Pantazopoulou, K. Papoulia, Modeling cover-cracking due to reinforcement corrosion in RC structures. J. Eng. Mech. 127(4), 342–351 (2001)]
#refentry(31)[A. Pozolo, B. Andrawes, Analytical prediction of transfer length in prestressed self-consolidating concrete girders using pull-out test results. Constr. Build. Mater. 25(2), 1026–1036 (2011)]
#refentry(32)[P. Roelfstra, Numerical method to link strain softening with failure of concrete. Fracture Toughness Fracture Energy Concrete, 163–175 (1986)]
#refentry(33)[D.R. Rose, B.W. Russell, Investigation of standardized tests to measure the bond performance of prestressing strand. PCI J. 42(4), 56–80 (1997)]
#refentry(34)[H. Shima, L.-L. Chou, H. Okamura, Micro and macro models for bond in reinforced concrete. J. Faculty Eng. 39(2), 133–194 (1987)]
#refentry(35)[T. Ueda, I. Lin, N. Hawkins, Beam bar anchorage in exterior column-beam connections. In J. Proc. 83(3), 412–422 (1986)]
#refentry(36)[L. Wang, L. Dai, X. Zhang, J. Zhang, Concrete cracking prediction including the filling proportion of strand corrosion products. Materials 10(1), 6 (2017)]
#refentry(37)[L. Wang, J. Yi, J. Zhang, Y. Jiang, X. Zhang, Effect of corrosion-induced crack on the bond between strand and concrete. Constr. Build. Mater. 153, 598–606 (2017)]
#refentry(38)[L. Wang, X. Zhang, J. Zhang, J. Yi, Y. Liu, Simplified model for corrosion-induced bond degradation between steel strand and concrete. J. Mater. Civ. Eng. 29(4), 04016257 (2017)]
#refentry(39)[X. Wang, X. Liu, Bond strength modeling for corroded reinforcements. Constr. Build. Mater. 20(3), 177–186 (2006)]
#refentry(40)[X. Zhang, L. Wang, J. Zhang, Y. Liu, Corrosion-induced flexural behavior degradation of locally ungrouted post-tensioned concrete beams. Constr. Build. Mater. 134, 7–17 (2017)]
