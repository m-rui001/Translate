#import "../template.typ": *

#chapter-head(14, [声音的衰减], [Attenuation of Sound])

== 目录

在单组分均匀流体中传播时，导致声能被吸收、声波发生衰减的机制有四种：

- 体流体中的黏性（剪切）效应
- 体流体中的热传导
- 体流体中的分子吸收
- 热黏性边界层损耗

声学扰动振幅或振动运动振幅（由于耗散机制）的减小，一直是贯穿本书的主题。在本章中，我们将利用此前在这些分析上的积累，来理解不受固体表面邻近效应影响的流体中声波的衰减。这类耗散机制在极高频率和短距离，或极低频率和地质尺度距离的情况下尤为重要。

在 2.4 节中，将机械阻力元件与简谐振子的刚度和质量并联相加，导致振动振幅随时间呈指数衰减。

（力学上）刚度元件与机械阻力的串联组合，见第 4.4.1 节的 Maxwell 模型；而在第 4.4.2 节的黏弹性标准线性模型中，引入了松弛时间 $tau_R$ 的概念，它作为无量纲频率 $omega tau_R$ 的函数，对弹性（同相）响应和耗散（正交）响应都有显著影响。这些响应曲线是“普适的”，因为因果性通过 Kramers-Kronig 关系将弹性响应与耗散响应联系起来，如第 4.4.4 节所述。

这种松弛时间视角及其相关的数学推论，对于推导介质中声音衰减的表达式至关重要；这些介质可由一个或多个松弛时间来表征，而这些松弛时间与那些使状态方程成为频率函数的内部自由度有关。这些松弛时间效应的例子包括：气体中不同分子种类之间的碰撞速率（例如空气中的氮气和水蒸气）、海水中溶解盐的离子缔合-解离对压力的依赖性（例如 MgS$O_4$ 和 $H_3$B$O_3$），以及当流体在其蒸气平衡附近振荡时的蒸发-凝结效应（例如空气中的雾滴或液体中的气泡）。

在 Helmholtz 共振器颈部内振荡的流体所受的黏性阻力，与该共振器柔顺性（等温）表面处绝热温度变化的热松弛相结合，导致了第 9.4.4 节中集总元件流体振荡器中的能量耗散，产生的阻尼以与机械阻力限制受驱简谐振子品质因数完全相同的方式限制了这些共振的品质因数；后者最初是在第 1.7.1 节中作为相似性（即量纲分析）的推论引入的。

式 (9.38) 中总结的热黏性边界层耗散，被用于计算第 13.5.5 节中在波导内传播的平面波的衰减。正如本章将明确展示的那样，对于大多数实验室尺度的物体（包括将实验室本身视为三维封闭空间时），热黏性边界层损耗在低频下（即集总元件系统和截止频率以下的波导）提供了主导的耗散机制。对于并非由紧邻其所含流体的固体表面上的耗散所主导的流体系统，流体自身内部的损耗（即体损耗）可以直接由第 7.3 节的流体力学方程计算。

为了重新引入通常用于表征声音在空间或时间上衰减的复波数或复频率概念，首先将推导 Navier-Stokes 方程的一个简单解。这种方法即使在没有松弛效应的情况下，也不能给出正确的声衰减结果，因为它没有恰当地考虑流体中产生平面波所必需的剪切变形与静水压缩之间的关系（见图 14.1）。该关系曾在第 4.2.2 节和图 4.3 中用于将各向同性固体的单轴压缩模量（又称膨胀模量）与其他各向同性模量联系起来。由流体的剪切黏度 μ、热导率 $kappa$ 以及内部自由度的松弛（即“体黏度”）$zeta$ 引起的体损耗的完整解，将遵循这一近乎正确的入门处理方法，并基于与熵产生相关的论证，类似于第 9.3.3 节中的分析。

== 14.1 一个近乎正确的黏性衰减表达式

由于我们从使用 Navier-Stokes 方程对均匀、各向同性、单组分流体进行完整流体力学描述出发，现在已准备好研究使远离任何固体边界影响的传播声波振幅衰减的耗散机制。下面重述 Navier-Stokes 方程 (9.2) 的一维线性化版本：

#fig("14.1")[产生流体微元单侧压缩（对应左上角所示的平面波）所需的剪切变形与静水压变形组合的二维示意图。若左上角的原始流体微团是实线所示的正方形，则伴随平面波的压缩不改变上下边界，但要求两条竖直边界线收缩到两条虚线所示的位置。这种变形可以通过先沿一条对角线剪切正方形流体微元、再沿另一条对角线剪切来实现，如箭头所示。这两次变形使正方形变为矩形。当该矩形受到静水压压缩时，它就被压缩成所需的形状。]

#eqn("14.1")[$ rho_m (partial v_1 (x, t))/(partial t) + (partial p_1 (x, t))/(partial x) - mu (partial^2 v_1 (x, t))/(partial x^2) = 0 $]

线性化的一维连续性方程 (10.1) 不受 Navier–Stokes 方程中引入黏性的影响。

#eqn("14.2")[$ (partial rho_1 (x, t))/(partial t) + rho_m (partial v_1 (x, t))/(partial x) = 0 $]

由于忽略流体的热导率，即 $kappa = 0$，仍可调用绝热状态方程的线性化形式，用 $p_1(x, t)$ 消去 $rho_1(x, t)$，从而可以用与式 (14.1) 相同的变量来表示连续性方程。

#eqn("14.3")[$ rho_1 (x, t) = ((partial rho)/(partial p))_s p_1 (x, t) = (p_1 (x, t))/(c^2) \ => quad 1/(rho_m c^2) (partial p_1 (x, t))/(partial t) + (partial v_1 (x, t))/(partial x) = 0 $]

正如之前多次所做的那样，将通过假设一个右行行波来计算色散关系 $omega(k)$，从而把齐次偏微分方程 (14.1) 和 (14.3) 转换为耦合的代数方程。

#eqn("14.4")[$ -j k p_1 + (j omega rho_m + k^2 mu) v_1 &= 0 \ j omega p_1 / (rho_m c^2) - j k v_1 &= 0 $]

现在，耦合代数方程中同时出现了实部和虚部项，这与它们的无耗散对应形式（如式 (10.16) 和 (10.17)）不同。式 (14.4) 存在非平凡解，要求其系数行列式为零。

#eqn("14.5")[$ mat( j omega / (rho_m c^2), -j k; -j k, j omega rho_m + k^2 mu ) = 0 $]

计算该行列式可得到久期方程，它将用角频率#footnote[将 $omega$ 视为实数、从而迫使波数 $k$ 成为方便使用的（复数）数，这一决定是任意的。它导致空间衰减系数与波数的虚部相关。将波长 $lambda = 2 pi / k$ 视为实数，则迫使频率 $omega$ 成为方便使用的数，从而产生时间衰减系数。当然，空间与时间之间的转换可以利用声速完成，如式 (14.10) 所示。] $omega$ 来确定复波数 $k$。

#eqn("14.6")[$ (omega / c)^2 = k^2 (1 + (j omega mu) / (rho_m c^2)) $]

如果 $omega mu / rho_m c^2 << 1$，可以两次使用二项式展开来近似空间衰减系数 $alpha$。

#eqn("14.7")[$ bold(k) approx omega / c - j (omega^2 mu) / (2 rho_m c^3) = k - j alpha_"almost" $]

为了提醒我们自己这个结果并不完全正确，该空间衰减系数被记作 $alpha_"almost" = omega^2 (mu / 2 rho_m c^3)$。这一结果的形式，特别是衰减与 $omega^2 / rho_m$ 成正比这一事实，表明实验结果可以绘制为频率平方除以平均压力的函数，如图 14.4 所示。

同样有用的是注意到，式 (14.6) 中的 $mu / rho_m c^2$ 具有时间的量纲，因此式 (14.6) 那些二项式展开中的“小参数”具有 $j omega tau_ell$ 的形式。同样重要的是认识到，这样的弛豫时间 $tau_ell$ 与气体中的碰撞时间处于同一量级，后者基于第 9.5.1 节 [1] 中由简单气体动理论导出的平均自由程 $"bar"(ell)$。

#eqn("14.8")[$ tau_ell = "bar"(ell) / c approx (3 mu_"gas") / (rho_m c^2) = 3 / gamma mu_"gas" / p_m $]

这与弛豫时间 $tau_R$ 不同，后者可以表征状态方程的时间依赖性，或第 4.4 节所述黏弹性介质的响应，其中 $omega tau_R >= 1$。在高于 $omega_ell approx (tau_ell)^(-1)$ 的频率下，流体动力学方法所依据的假设不再成立（见第 7 章问题 1）。对于室温附近、大气压力下的空气，$tau_ell approx 400 "ps"$，因此 $f = omega / 2 pi approx 400 "MHz"$。这与式 (9.24) 中得到的临界频率 $omega_"crit"$ 的结果相同，在该频率处，空气中的声传播从低频下的绝热过渡到高频下的等温。在 $omega tau_ell > 1$ 的区域，在（唯象的）流体动力学理论背景下变得值得怀疑 [1]。

与第 9.3.1 节和第 9.4.2 节中考察的边界附近指数衰减的热波和黏性波的复波数（其中 $Re[k] = Im[k]$）不同，远离边界的体流体中的大多数衰减机制满足 $Re[k] >> Im[k]$ 或 $|k| >> alpha$。如果将 $k$ 代入沿 $+x$ 方向传播的单频一维平面波的压力表达式 $p_1 (x, t)$ 中，很容易看出 $alpha$ 会导致声波振幅随传播距离呈指数衰减。

#eqn("14.9")[$ p_1 (x, t) = Re[hat(p) e^(j(omega t - k x))] = Re[hat(p) e^(j(omega t - (k - j alpha) x))] = e^(-alpha x) Re[hat(p) e^(j(omega t - k x))] $]

由于空间和时间可以通过声速相互转换，可以定义一个实数的时间衰减系数 $beta = alpha c$，用来描述平面波振幅随时间衰减的速率。

#eqn("14.10")[$ p_1 (x, t) = e^(-beta t) Re[hat(p) e^(j(omega t - k x))] quad "其中" quad beta = alpha c $]

尽管 $alpha_"almost"$ 的结果并不完全正确，但它确实展现了包含热黏性耗散的空间衰减系数正确结果的一个特征，该正确结果由式 (14.31) 中的 $alpha_"classical"$ 给出，其中内部弛豫效应在第 14.5.2 节中讨论。#footnote[由于惰性气体没有内部自由度，$alpha_"classical"$ 给出了它们的全部衰减常数。]

与式 (13.78) 中给出的波导中平面波耗散的空间衰减系数（其与 $sqrt(omega)$ 成正比）不同，式 (14.7) 表明 $alpha_"almost"$ 与频率的平方成正比，$alpha_"classical"$ 也是如此。

== 14.2 流体中的体热黏性衰减

尽管前面关于 $alpha_"almost"$ 的结果并不完整，但它既介绍了决定衰减距离的复波数 $k$，又引入了一个弛豫时间 $tau_l$，该时间设定了频率的上限，超过该上限时流体的连续介质模型就不再适用。前面关于黏性衰减的结果不完整的一个原因是，我们忽略了这样一个事实：与平面波通过相对应的流体形变需要两个剪切形变和一个静水压缩的叠加。这种剪切应变和静水应变的叠加在图 14.1 中示意性地示出。当然，第 14.1 节中衰减系数 $alpha_"almost"$ 的结果也尚未包含流体的热导率 $kappa$。

为了纳入流体中的所有耗散效应，必须从单组分均匀流体中熵产生的完整表达式出发。机械能耗散 $E_"mech"$ 是从给定的非平衡能量状态 $E_o$ 回到平衡态 $E(S)$ 时所能做的最大功量，这发生在转变是可逆的（即熵不变）情况下 [2]。$dot(E)_"mech"$ 是机械能因波运动所编排的从非平衡态到平衡态的周期性转变而耗散的速率。

#eqn("14.11")[$ dot(Pi)_"mech" = -dot(E)(S) = -(partial E)/(partial S) dot(S) = T_m dot(S) $]

式 (14.11) 中最右侧的表达式利用了能量对熵的导数等于平均绝对温度的平衡值 $T_m$ 这一事实。熵方程 (7.43) 可以改写为，使剪应力和静水应力能够以笛卡尔分量对称地表示。#footnote[分量形式假定方程对重复指标 $i$ 和 $k$ 求和。这被称为“爱因斯坦求和约定”。]

#eqn("14.12")[$ rho T (partial s / partial t + arrow(v) dot arrow(nabla) s) = arrow(nabla) dot (kappa arrow(nabla) T) + 1/2 mu (partial v_i / partial x_k + partial v_k / partial x_i - 2/3 partial v_i / partial x_i)^2 + zeta (arrow(nabla) dot arrow(v))^2 $]

两个交叉导数 $(partial v_i / partial x_k)$ 和 $(partial v_k / partial x_i)$ 表示去除了静水压分量的两种剪切变形：$2/3 (partial v_i / partial x_i)$ [3]。静水变形的平方由 $(arrow(nabla) dot arrow(v))^2$ 表示。静水变形乘以一个新的正标量系数 $zeta$，其单位必须与剪切黏度相同 [Pa-s]。

由于具有守恒方程的形式（见第 10.5 节），式 (14.12) 的右侧表示由热传导、黏性剪切以及某种可能的熵产生机制（此时尚未指定，但最终与状态方程的时间依赖性有关）所引起的熵产生率 $dot(S)$，该机制与静水变形相关。利用式 (14.12)，可以通过对包含平面波扰动的体积元 $"dV"$ 积分来评估耗散的机械功率 $Pi_"mech"$。

#eqn("14.13")[$ Pi_"mech" = - kappa / T_m integral (arrow(nabla) T)^2 "dV" - mu / 2 integral (partial v_i / partial x_k + partial v_k / partial x_i - 2/3 partial v_i / partial x_i)^2 "dV" - zeta integral (arrow(nabla) dot arrow(v))^2 "dV" $]

由于我们仍在尝试在线性极限内求解，功率耗散的最低阶贡献必须是波偏离平衡的位移的二阶量；在这种情况下，$T_1^2$ 和 $|arrow(v)_1|^2$，因此它是正定的（见第 10.5 节）。因此，绝对温度 $T$ 可以提到积分号外，并用 $T_m$ 表示，因为允许该温度项存在声学变化会给热传导损失增加一个偏离平衡位移的三阶修正。

对于沿 $x$ 方向传播的平面波，方便地表示为 $v_x = v_1 sin(omega t - k x)$，并令 $v_y = v_z = 0$。代入式 (14.13) 的最后两项可得到（非热）机械耗散。

#eqn("14.14")[$ -(4/3 mu + zeta) integral (partial v_1 / partial x)^2 "dV" = -k^2 (4/3 mu + zeta) v_1^2 integral cos^2(omega t - k x) "dV" $]

由于我们只关心时间平均功率耗散，式 (14.13) 中非热项的贡献为 $(k^2 / 2)[(4 mu / 3) + zeta] v_1^2 V_o$，其中 $V_o$ 是所考虑的、平面波在其中传播的流体体积。

值得将乘以剪切黏度 $mu$ 的因子 $4/3$ 的出现，与第 4.2.2 节引入的单向压缩模量 $D$（又称膨胀模量）相对于表 4.1 中剪切模量 $G$ 和体积模量 $B$ 的相应表达式进行比较：$D = (4G / 3) + B$。同样，这是平面波产生的畸变可以分解为两个剪切（与 $G$ 相关）和一个静水压缩（与 $B$ 相关）这一事实的直接结果。

式 (14.14) 中不含 $zeta$ 的结果最早由斯托克斯得出，他将其表示为时间衰减系数 [4]。他的理论预测与实验测量之间的不一致，为现代试图解释……提供了起点。

以分子弛豫的形式描述衰减 [5]。由黏性耗散引起的空间衰减系数最早由 Stefan 于 1866 年引入#footnote[Stefan 是 Boltzmann 的学位论文导师，Boltzmann 是 Ehrenfest 的导师，Ehrenfest 是 Uhlenbeck 的导师，Uhlenbeck 是 Putterman 的导师，而 Putterman 是我在 UCLA 读研究生时的导师之一，另一位导师是 Isadore Rudnick。] [6]。首次同时考虑热导率和剪切黏度对声吸收影响的计算由 Kirchhoff 于 1868 年发表 [7]。

为了评估式 (14.13) 中热传导对机械耗散的贡献，需要将温度变化与压力变化联系起来，以计算一维温度梯度 $( partial T/ partial x)$。对于理想气体，这一关系应当很熟悉，已在式 (1.21) 和 (7.25) 中推导过。

#eqn("14.15")[$ ( partial T/ partial p)_s = (( gamma - 1)/ gamma ) T_m/p_m $]

由于我们希望得到一个适用于所有流体的衰减系数，因此需要计算 $( partial T/ partial p)_s$ 的更一般表达式，以评估 $( partial T/ partial x)$。

#eqn("14.16")[$ ( partial T/ partial x)_s = ( partial T/ partial p)_s ( partial p/ partial v)_s ( partial v/ partial x)_s = - rho _m c ( partial T/ partial p)_s k v_1 cos( omega t - k x) $]

对于近绝热平面波，压力对速度的导数可直接由欧拉方程得到：$p_1 = rho _m c v_1$。

温度对密度的导数可以利用焓函数 $H(S, p) = U + "pV"$ 来评估；该函数将第 7.1.2 节中为计算热容而引入的内能 $U$ 与机械功 $W = "pV"$ 相加。根据式 (7.8、7.9 和 7.10)，利用微分乘积法则，可以将内能 $U(S, V)$ 变换为焓 $H(S, p)$。在热力学中，这一操作称为勒让德变换 [8]。

#eqn("14.17")[$ "dU" = T "dS" - p "dV" = T "dS" - d("pV") + V "dp" \ ⇒ d(U + "pV") equiv "dH" = T "dS" + V "dp" $]

焓的变化 $"dH"(S, p)$ 可以展开为泰勒级数，只保留线性项。

#eqn("14.18")[$ "dH" = ( partial H/ partial S)_p "dS" + ( partial H/ partial p)_S "dp" $]

比较式 (14.17) 和 (14.18) 可用于评估这些导数。

#eqn("14.19")[$ ( partial H/ partial S)_p = T quad "and" quad ( partial H/ partial p)_S = V $]

由于求导次序无关紧要，混合偏导数必须相等。

#eqn("14.20")[$ ( partial ^2 H)/( partial p partial S) = ( partial ^2 H)/( partial S partial p) ⇒ ( partial T/ partial p)_S = ( partial V/ partial S)_p $]

这一结果是若干被称为麦克斯韦关系的热力学恒等式之一 [9]。

#eqn("14.21")[$ ( partial V)/( partial S)_p = ( partial V)/( partial T)_p ( partial T)/( partial S)_p $]

式 (14.21) 的结果可以用表格化的材料性质 [10] 来表示：利用式 (7.14) 中定压（广延）热容 $C_p$ 或定压（强度）比热（单位质量）$c_p$ 的定义，以及等压（定压）体积热膨胀系数 $beta _p$ 的定义。

#eqn("14.22")[$ C_p = T ( partial S)/( partial T)_p quad "或" quad c_p = T ( partial s)/( partial T)_p quad "且" quad beta _p = 1/V ( partial V)/( partial T)_p = -1/ rho _m ( partial rho )/( partial T)_p $]

这些结果可以结合起来，利用式 (14.16) 得到用于计算式 (14.13) 中热传导积分的温度梯度表达式。

#eqn("14.23")[$ ( partial T)/( partial x) = c ( beta _p T_m)/(c_p) ( partial v_1)/( partial x) = -c ( beta _p T_m)/(c_p) v_1 k cos( omega t - k x) $]

与之前一样，我们关注的是时间平均值，用于计算式 (14.12) 中 $Pi _"mech"$ 的积分表达式里的热传导项。

#eqn("14.24")[$ chevron.l - kappa /T_m integral ( nabla T)^2 "dV" chevron.r_t = -( kappa c^2 beta _p^2 v_1^2 k^2)/(2 c_p^2) V_o $]

这一结果可以用比热之差来求值；热力学论证表明，对于理想气体，式 (7.14) 给出 $C_P - C_V = Re$，或 $c_p - c_v = Re /M$，其中 $Re$ 是普适气体常数，$M$ 是理想气体或理想气体混合物的平均分子或原子质量。根据同样的热力学论证，比热差的一般结果可以用式 (14.22) 中的流体参数表示 [11]。

#eqn("14.25")[$ c_p - c_v = T beta _p^2 ( partial p)/( partial rho )_T = T beta _p^2 (c_v)/(c_p) ( partial p)/( partial rho )_s = T beta _p^2 c^2 (c_v)/(c_p) $]

等温声速的平方 $( partial p/ partial rho )_T$ 与绝热声速的平方 $( partial p/ partial rho )_s = c^2$ 之间的关系应当很熟悉，因为 $(c_v/c_p) = gamma ^(-1)$。

将式 (14.25) 代入式 (14.24)，可得到时间平均功率耗散的紧凑表达式，它既适用于理想气体，也适用于所有其他均匀流体。

#eqn("14.26")[$ chevron.l - kappa /T_m integral ( nabla T)^2 "dV" chevron.r_t = -(1/2) kappa k^2 v_1^2 V_o (1/(c_v) - 1/(c_p)) $]

将式 (14.26) 与式 (14.14) 结合，可得到由所有不可逆耗散机制引起的时间平均机械功率耗散的表达式。

#eqn("14.27")[$ chevron.l Pi _"mech"chevron.r_t = -(1/2) k^2 v_1^2 V_o [ 4/3 mu + zeta + kappa (1/(c_v) - 1/(c_p)) ] $]

占据体积 $V_o$ 的平面波的总能量 $E$，可以用最大动能密度 $("KE")_"max"$ 来表示。

#eqn("14.28")[$ E = (op("KE")_max) V_o = (1/2) rho_m v_1^2 V_o $]

由于能量的衰减率是振幅衰减率的两倍，因此反映热黏性损耗（以及无论 $zeta$ 代表什么！）的空间衰减常数 $alpha_(T-V)$ 可以用式 (14.27) 中的时间平均功率耗散 $chevron.l Pi_"mech" chevron.r_t$ 和式 (14.28) 中的平均总能量 E 来表示。

#eqn("14.29")[$ alpha_(T-V) = (|chevron.l Pi_"mech" chevron.r|_t) / (2 c E) = omega^2 / (2 rho_m c^3) [4/3 mu + zeta + kappa (1/c_v - 1/c_p)] $]

$alpha_(T-V)$ 的这一最终结果对所有流体都成立，只要声波振幅在单个波长距离上的减小相对较小，即 $alpha_(T-V)$ $lambda$ << 1，因为所储存的能量是针对无阻尼声波计算的。

我们还看到，这一结果与第 14.1 节中由 Navier-Stokes 方程计算出的“几乎正确”的结果 $alpha_"almost"$ 相似。对频率 $omega$、质量密度 $rho_m$ 和声速 c 的依赖关系完全相同，但剪切黏度 μ 不再是介质中唯一对声波衰减有贡献的输运性质；在式 (14.29) 中，μ 已被方括号内的项所取代。

正如前面在式 (14.8) 中所证明的，式 (14.29) 给出的衰减表达式对气体中的声波总是成立的，因为运动黏度 $nu_"gas"$ $= "mu"_"gas"  / rho_m$ 的量级为平均自由程 $ell$ 与气体分子平均热速度或声速的乘积。

#eqn("14.30")[$ (nu_"gas" omega) / c^2 approx ell omega / c approx ell / lambda << 1 $]

== 14.3 经典热黏性衰减

在人们认识到分子弛豫的作用并引入相应的耗散系数 $zeta$ 之前，Kirchhoff [7] 计算了由热黏性损耗引起的声衰减。该结果通常称为经典吸收系数 $alpha_"classical"$。

#eqn("14.31")[$ alpha_"classical" = omega^2 / (2 rho_m c^3) [4/3 mu + kappa (1/c_v - 1/c_p)] = omega^2 / (2 c^3) [4/3 mu / rho_m + kappa / (rho_m c_p) (c_p / c_v - 1)] $]

对于理想气体，经典衰减系数可以用运动黏度 $nu$ $= "mu"  / rho_m$、多方系数 $gamma$ $= c_p / c_v$，以及热扩散常数与黏性扩散常数的无量纲比值——即第 9.5.4 节中引入的普朗特数 Pr $equiv$ $("mu" c_p)  / kappa$ $= ( delta$_$nu$ / $delta$_$kappa )^2$——更清晰地表示出来。

#eqn("14.32")[$ alpha_"classical" = (omega^2 nu) / (2 c^3) [4/3 + (gamma - 1) / "Pr"] quad => quad alpha_"classical" / f^2 = (2 pi^2 nu) / c^3 [4/3 + (gamma - 1) / "Pr"] $]

大多数单组分气体和许多气体混合物都有 Pr $approx$ 2/3。对于大气压和 20" °C" 下的空气，$nu$ $= 1.51$ $times$ $10^(-5) m^2/s$，$"Pr" = 0.709$，$gamma$ $= 1.402$，$c = 343.2 m/s$。在这些条件下，$alpha_"classical" / f^2 = 1.40$ $times$ $10^(-11) s^2/m$。高频极限下 $alpha / f^2$ 的公认值为 1.84 $times$ $10^(-11) s^2/m$。这一差异是由于式 (14.32) 中缺少 $zeta$ 所致 [12]。

由于液体的定压比热与定容比热之差很小，黏性对经典衰减常数的贡献占主导地位。对于 280 K 的纯水，$nu_"H2O"$ $= 1.44$ $times$ $10^(-6) m^2/s$，$"Pr"_"H2O" = 10.4 [13]$，且 $c_"H2O" = 1500 m/s$，由此得到淡水的 $alpha_"classical" /f^2 = 1.1$ $times$ $10^(-14) s^2/m$。高频极限下 $alpha /f^2$ 的公认值为 2.5 $times$ $10^(-14) s^2/m$，这同样是由于式 (14.32) 中缺少 $zeta$ [14]。

== 14.4 含时状态方程

平面波通过所引起的流体微元畸变被分解为剪切形变（改变微元形状）和静水压形变（改变微元体积），如图 14.1 所示。这两种形变都会引入不可逆性，使熵增加，如式 (14.12) 所表达，并导致式 (14.13) 所表达的能量耗散。根据第 9.4 节的讨论，引入剪切黏度 μ 来将剪切形变与耗散性剪切应力联系起来。

另一个系数 $zeta$ 被引入，用来将熵产生与流体速度场的散度 $nabla$ $dot$ v 联系起来。连续性方程要求，当 $nabla$ $dot$ v $!=$ 0 时，流体的密度也必须发生变化：($partial rho$/$partial$t) $!=$ 0。为什么流体密度的变化会与不可逆熵产生相关？

在引入唯象模型时，曾假设只需五个变量就能完全确定均匀、各向同性、单组分流体的状态：一个力学变量（p 或 $rho$）和一个热学变量（s 或 T），再加上速度的三个分量（例如 $v_x$、$v_y$ 和 $v_z$）。对于静态流体，$|v| = 0$，只需两个变量，从而得到平衡热力学定律（即能量守恒和熵增），而不是流体力学定律（后者也包含热力学）。这些变量的演化由五个守恒方程（即质量、熵和矢量动量）的施加所决定。这一论断包含一个隐含假设：存在一个状态方程，并且可以用它来瞬时地将热力学变量（力学变量和热学变量）相互联系起来。

对于某些流体，密度对压力变化作出瞬时响应的假设并不成立。（惰性气体是一个显著的例外，因为它们没有任何转动自由度。）基于气体动理论的气体微观模型引入了组成粒子（原子和/或分子）之间碰撞时间的概念，以及式 (7.2) 中的能量均分定理；该定理指出，通过这些碰撞可以建立一种平衡，使系统的总热能（平均而言）在所有可用自由度之间公平分配。到目前为止被忽略的事实是，碰撞建立这种平衡需要非零时间；如果流体微元的条件在这段时间内发生变化，系统可能永远无法达到平衡。

我们为什么能在这么长时间里一直沿用这种“五变量骗局”？一个答案隐藏在理想气体中绝热声速到等温声速的过渡之中。式 (9.24) 定义了一个临界频率 $omega_"crit"$，在该频率下热扩散速度等于声传播速度。在该频率下，声波的波长对应一个距离，约为粒子间平均间距的 20 倍，即碰撞平均自由程 $ell$。由于该碰撞频率远高于我们感兴趣的频率，多原子分子气体中平动与转动自由度之间的平衡发生得非常快，以至于状态方程看起来是瞬时起作用的 [15]。尽管振动物体与气体中的平动自由度耦合，但平动和转动自由度达到平衡所需的时间远小于振动物体振荡的周期。

#fig("14.2")[弛豫频率 $f_R = (2 pi tau_R)^(-1)$，表示 $O_2$ 或 $N_2$ 与水蒸气（$H_2O$）之间达到平衡时的弛豫频率，作为空气中水蒸气摩尔分数 $h$ 的函数，在 $p_m = 1$ 个大气压下。图顶部有刻度，可用于将 x 轴上的 $H_2O$ 摩尔分数与更常用的 $5 degree C$ 和 $20 degree C$ 下“相对湿度”百分比表示法联系起来 [16]]

这种“欺骗”被我们在声速表达式中使用 $gamma = 7/5$ 所掩盖，该表达式把空气视为在内部平动和转动自由度之间瞬时共享能量。

当气体或液体中存在其他组分时，它们的弛豫时间可能足够接近所关注的声学周期，以至于它们对声学诱导变化的“平衡”不能被认为是瞬时发生的。例如，在空气中，如果存在水蒸气，它将与 $O_2$ 和 $N_2$ 在可与人类感知所关注的声波周期（即 20 "Hz" lt.eq f lt.eq 20 "kHz"）相比的时间尺度上达到平衡。图 14.2 显示了弛豫频率作为 $H_2O$ 摩尔分数 $h$ 的函数，以及作为百分比表示的相对湿度 [16]。

这些平衡时间取决于气体混合物的温度、压力和混合物浓度（即水蒸气摩尔分数 $h$，或相对湿度 $"RH"$）[17]。显然，在普通温度和湿度值下，图 14.2 中的弛豫频率处于音频范围内 [17]。

#eqn("14.33")[$ f_(r O) = p_m / p_("ref") { 24 + [(4.04 times 10^4 h)(0.02 + h)] / (0.391 + h) } \ f_(r N) = p_m / p_("ref") (T / T_("ref"))^(-1/3) (9 + 280 h exp { -4.170 [ (T / T_("ref"))^(-1/3) - 1 ] }) $]

水蒸气与氮气的弛豫频率 $f_("rN")$，以及水蒸气与氧气的弛豫频率 $f_("rO")$，均假定采用标准大气组成：在参考压力 $p_"ref" = 101,325 "Pa"$ 和参考温度 $T_"ref" = 293.15 "K" = 20.0 degree C$ 下，含 78.1% 氮气、20.9% 氧气和 314 ppm 二氧化碳。在式 (14.33) 中，水蒸气的摩尔浓度 $h$ 以百分数表示。对于海平面附近的普通大气条件，$0.2% lt.eq h lt.eq 2.0%$。

为了将 $R H$ 与 $h$（两者均以 % 表示）联系起来，首先需要利用三相点等温温度 $T_01 = 273.16 "K" = +0.01 degree C$，计算空气中水相对于环境压力 $p_"ref" = 101.325 "kPa"$ 的饱和蒸气压 $p_"sat"$。

#eqn("14.34")[$ p_"sat" / p_"ref" = 10^C; quad C = -6.8346 (T_01 / T)^(1).261} + 4.6151 $]

然后，水蒸气的摩尔浓度 $h$（以百分数表示）可以用相对湿度 $R H$（同样以百分数表示）来表示 [17]。

#eqn("14.35")[$ h = R H (p_"sat" / p_m) $]

在海水中也观察到类似效应：在 20" °C" 时，硼酸 $B("OH")_3$ 和硫酸镁 $M g S O_4$ 的弛豫频率分别为 1.18 kHz 和 145 kHz [18]。对于这些盐类，弛豫时间代表溶解盐与其离子之间依赖于压力的缔合—解离反应。

== 14.5 由内部弛豫时间引起的衰减

#quote(block: true)[“如果系统处于稳定平衡状态，那么其参数的任何自发变化都必须引起使系统恢复平衡的过程。” H. L. Le Châtelier#footnote[亨利$dot$路易$dot$勒夏特列（Henry Louis Le Châtelier，1850–1936）是一位巴黎化学家。该原理有时也归功于德国物理学家卡尔$dot$费迪南德$dot$布劳恩（Karl Ferdinand Braun，1850–1918），他是阴极射线管和示波器的发明者。]]

在熵守恒方程 (14.12) 中引入了一个新的正标量系数 $zeta$，用于衡量静水流体变形的不可逆性。它与剪切黏度具有相同的单位 ["Pa-s"]#footnote[由于 $zeta$ 与剪切黏度具有相同的单位，它通常被称为体积黏度或第二黏度，尽管其效应与剪切应变完全无关。我认为这两个术语都具有误导性，并试图在本教材中避免使用它们，但声学家必须意识到，它们代表了用于标识流体内部自由度弛豫相关损耗的常用命名法。]，并且通常具有大致相同的量级。如果介质不具有任何必须达到平衡的额外内部自由度，那么其值可以恒等于零。对于惰性气体（He、Ne、Ar、Kr、Xe 和 Rn），该常数为零；这些气体本质上是单原子的，其原子呈球对称，因而缺乏转动自由度（见第 7.2 节）。另一方面，如图 14.2 所示，如果存在弛豫时间接近所关注频率的过程，那么在这些频率附近，$zeta$ 的值可以比 $mu$ 大若干个数量级。

在声学压缩或膨胀过程中，如同任何快速状态变化一样，流体无法保持热力学平衡。根据勒夏特列原理#footnote[亨利$dot$路易$dot$勒夏特列（Henry Louis Le Châtelier，1850–1936）是一位巴黎化学家。该原理有时也归功于德国物理学家卡尔$dot$费迪南德$dot$布劳恩（Karl Ferdinand Braun，1850–1918），他是阴极射线管和示波器的发明者。]，系统将试图回到一个新的平衡状态，该状态与使其偏离原状态的新的参数值相一致。

先前的平衡状态。在某些情况下，这种平衡化发生得非常快，以至于介质仿佛始终处于平衡状态。在另一些情况下，平衡化很慢，介质永远跟不上。无论哪种情况，试图重新建立平衡的过程都是不可逆的，因此会产生熵并耗散能量。

如果 $xi$ 表示流体的某个物理参数，$xi_o$ 表示 $xi$ 在平衡时的值，那么当流体不处于平衡状态时，$xi$ 将随时间变化。如果流体离平衡不太远，因此差值 $xi - xi_o$ 很小（即 $|xi - xi_o|/xi_o << 1$），那么该参数的变化率 $dot(xi)$ 可以展开为泰勒级数，只保留第一项，并认识到 $dot(xi)$ 的任何零阶贡献都必须消失，因为在平衡时 $xi = xi_o$。

#eqn("14.36")[$ dot(xi) = - (xi - xi_o) / tau_R $]

这表明系统向新的平衡状态呈指数弛豫。勒夏特列原理要求该速率必须为负，且弛豫时间 $tau_R$ 必须为正。

对于参数 $xi$ 在频率 $omega$ 下由声学引起的正弦变化，声速将取决于声波周期 $T = 2 pi / omega$ 与弛豫时间 $tau_R$ 的相对大小。如果扰动的周期远长于指数平衡时间 $tau_R$，使得 $omega tau_R = 2 pi tau_R / T << 1$，那么流体在声学扰动期间几乎始终处于平衡状态。在该极限下，声速将是平衡声速 $c_o$。在相反的极限下，$omega tau_R = 2 pi tau_R / T >> 1$，介质的声速 $c_infinity > c_o$ 将由流体的弹性响应决定，前提是内部自由度不能被扰动激发。换句话说，在该极限下内部自由度被“冻结”；在系统状态改变之前，它们根本没有足够的时间参与。

思考这种效应的一种方法是考虑由具有三个平动自由度和两个转动自由度的双原子分子组成的气体中的声速。单原子和多原子气体的比热已在第 7.2 节中讨论，此类气体中的声速与比热比 $gamma = c_p / c_v$ 之间的关系在式 (10.22) 中给出。如果转动自由度未被激发，那么气体表现得就像单原子气体一样，因此 $gamma = 5/3$。如果转动自由度和平动自由度始终处于平衡，那么 $gamma = 7/5 < 5/3$，因此 $c_infinity = sqrt(25/21) c_o$。

表示具有内部自由度（或“弛豫第六变量”）的均匀介质中声波衰减和色散所需的数学“机制”，已经在第 4.4.2 节中为描述黏弹性固体而建立。图 4.25 同样可以描述传播速度（实线）作为无量纲频率 $omega tau_R$ 的函数，其中 $c_o$ 是 $omega tau_R = 2 pi tau_R / T << 1$ 时的极限声速，$c_infinity$ 是 $omega tau_R = 2 pi tau_R / T >> 1$ 时的声速。此外，第 4.4.4 节的 Kramers-Kronig 关系仍然适用；声速随频率的变化要求衰减随频率变化，如图 4.25 中的虚线所示，反之亦然。

对黏弹性介质的刚度和阻尼所得结果的变换，只需声速与弹性模量（即刚度）的平方根成正比，如式 (10.21) 所表达。该代换使式 (4.67) 能够给出传播速度作为无量纲频率 $omega tau_R$ 的函数。

#eqn("14.37")[$ c^2 = c_o^2 + (c_infinity^2 - c_o^2) ((omega tau_R)^2) / (1 + (omega tau_R)^2) $]

将同样的方法应用于式 (4.70)，可给出每波长衰减 $alpha lambda$ 作为无量纲频率 $omega tau_R$ 的函数。

#eqn("14.38")[$ (alpha lambda) = 2 pi ((c_infinity^2 - c_o^2)(omega tau_R)) / (c_o^2 [1 + (omega tau_R)^2] + (c_infinity^2 - c_o^2)(omega tau_R)^2) $]

根据式 (4.71) 或式 (4.89)，式 (14.38) 中每波长衰减的最大值将出现在一个唯一的无量纲频率值 $(omega tau_R)_"max"$ 处。

#eqn("14.39")[$ (omega tau_R)_"max" = c_o / c_infinity quad "and" quad (alpha lambda)_"max" = pi ((c_infinity^2 - c_o^2)) / (c_infinity c_o) $]

正如第 4.4.2 节所强调的，对于此类单弛豫时间现象，Kramers-Kronig 关系的推论是：衰减完全由色散决定，反之亦然。

利用这些结果，可以用弛豫频率 $f_R = (2 pi tau_R)^(-1)$ 写出由内部自由度激发引起的衰减的简单通用表达式。

#eqn("14.40")[$ (alpha lambda) / (alpha lambda)_"max" = 2 / (f / f_R + f_R / f) quad => quad alpha(f) = [2 (alpha lambda)_"max"] / (c f_R) f^2 / (1 + (f / f_R)^2) $]

每波长衰减 $alpha lambda$ 和传播速度 $c$ 随无量纲频率 $omega tau_R$ 的变化绘制在图 14.3 中，并应与图 4.25 中黏弹性固体的图进行比较，后者表现出相同的行为。对于远高于所关注频率 $f$ 的弛豫频率 $f_R$，可以恢复衰减常数的二次频率依赖关系，正如式 (14.7) 中对 $alpha_"almost"$ 以及式 (14.29) 中对 $alpha_(T-V)$ 所推导的那样。

#fig("14.3")[对于 $c_infinity = c_o sqrt(25/21)$、其中 $c_o = 345 "m/s"$ 的流体，其衰减和色散随无量纲频率 $omega tau_R$ 的变化。每波长衰减（实线）$alpha lambda$ 的数值应从左侧纵轴读取，声速（虚线）的数值应从右侧纵轴读取。这种行为与图 4.25 所示的黏弹性固体的行为相同，因为 Kramers-Kronig 关系决定了线性响应的实部与虚部之间的关系]

=== 14.5.1 气体及气体混合物中的弛豫衰减

气体中内自由度弛豫对声速和衰减影响的第一个例子，取自 Shields 对氟的测量结果 [19]。卤素蒸气（例如氯、氟、溴、碘）的独特之处在于，它们由同核双原子分子组成，在室温下具有可观的振动能，$E_V = (n + 1/2) ħ omega _V$（见 7.2.2 节）。由于这些双原子分子表现为简单的（量子力学）谐振子，该内自由度可以用一个对应于其谐振振荡角周期的单一弛豫时间来表征。

图 14.4 给出了氟气中每波长衰减量 $alpha lambda$ 和声速 $c$ 的测量值随频率（也按压力归一化，单位为 kHz/atm）的变化关系。

#fig("14.4")[在 $102 plus.minus 2 degree C$ 下氟气中每波长衰减量和色散（声速）的测量数据 [19]。声速应从左侧纵轴读取，每波长衰减量 $alpha lambda$ 应从右侧标有“Intensity Attenuation (Nepers/Wavelength)”的纵轴读取。奈培（Nepers）是一个古老的无量纲单位，在该数据发表时常用它来表示以 Np/m 为单位的 $alpha$。它仅指空间衰减系数，以对数的发明者 John Napier 命名。$1 "Np" = 8.69 "dB"$。实线是基于式 (14.37) 和 (14.38) 之类表达式对数据点的拟合。]

在 102 $plus.minus$ 2" °C" 下，对含气体的管表面边界层损失进行修正后 [20]。

双原子氟在 102" °C" 下的振动弛豫时间为 $tau_R$ $= 10.7 "mus"$，对应的弛豫频率为 $f_R = (2 pi tau_R )^(-1) = 14.9 "kHz"$。根据对声速的拟合，极限声速为 $c_0 = 332 m/s$ 和 $c_ infinity$ $= 339 m/s$。根据式 (14.39)，每波长衰减的峰值 ($alpha lambda )_max = 0.13$ 出现在 ($omega tau_R )_max = 0.98$ 处，与图 14.4 中的数据非常吻合。

湿空气中的弛豫衰减更为复杂，因为水蒸气与氮气以及与氧气达到平衡的两个弛豫频率不同，如式 (14.33) 所示并在图 14.2 中绘出。由于能量损失是累积的，可以将衰减常数 $alpha_"tot"$ 表示为经典值引起的衰减 $alpha_"classical"$ 与两个弛豫过程的贡献之和。

#eqn("14.41")[$ alpha_"tot" = alpha_"classical" + alpha_(O_2) + alpha_(N_2) $]

总衰减系数的压力、频率和温度依赖性由式 (14.33) 的弛豫时间共同给出，并在图 14.5 中作为频率/压力比的函数、针对不同相对湿度值绘出 [21]。

#eqn("14.42")[
  $ alpha_"Air" / f^2 = 1.84 times 10^(-11) (p_m / p_"ref")^(-1) (T / T_"ref")^(1/3) $ \
  $ + (T / T_"ref")^(-5/2) times { 0.01275 e^(-2239/T) [f_(r O) / (f_(r O)^2 + f^2)] + 0.1068 e^(-3352/T) [f_(r N) / (f_(r N)^2 + f^2)] } $
]

经典衰减常数与总衰减之间的差异显然非常大。在 2 kHz 和 1 atm 下，$alpha_"classical"$ $= 0.02 "dB"/m$，但在 10% 相对湿度下，衰减为 $alpha_"tot"$ $= 0.80 "dB"/m$。

一项标准中列出了不同温度（从 $-$25" °C" 到 +50" °C"）和 10% RH 至 100% RH 下、频率从 50 Hz 到 10 kHz（以 1/3 倍频程递增）的纯音在 dB/km 单位的衰减值 [17]。表 14.1 给出了该数据的一小部分。

== 14.5.2 淡水和盐水中的弛豫衰减

如第 14.3 节先前所述，水中声的实测衰减比基于剪切黏度的 $alpha_"classical" /f^2$ 大两倍以上。在计算水的 $alpha_"classical"$ 时，忽略了热导率。可以证明，忽略热导率并不是造成这一差异的原因。在 4" °C" 下测量衰减时，水具有密度最大值且热膨胀系数为零，这意味着 $c_p = c_v$，因此根据式 (14.25)，声压变化不会伴随温度变化 [22]。

超额衰减被归因于一种结构弛豫过程，其中声致压力变化引起分子重排。在声压缩过程中，水分子被拉得更近，并通过更紧密地重新堆积而重排。这种重新堆积需要非零的时间，并导致弛豫衰减，使 $zeta$ $!=$ 0 [23]。该过程的弛豫时间 $tau_R$ 随水温的变化在皮秒量级，并在图 14.6 中作为温度的函数绘出。

在 4" °C" 下，$tau_R$ $approx$ 3.5 ps，对应的弛豫频率为 $f_R = (2 pi tau_R )^(-1) = 45 "GHz"$，远高于实验可及频率。因此，如图 14.7 所示，衰减随频率的变化中没有“弛豫峰”。尽管如此，这种结构弛豫使 $zeta$ > μ，从而解释了纯水中的超额衰减。

#fig("14.5")[20" °C" 时空气中每大气压的声吸收系数。各条曲线的参数标注为 0% 至 100% 的相对湿度。[21] 干燥空气（$"RH" = 0$）的额外衰减源于 $N_2$ 与 C$O_2$ 之间的碰撞。]

海水中的声衰减与潮湿空气中的声衰减类似，其中弛豫频率处于感兴趣的频率范围内。在海水中，由于溶解的硼酸 B(OH)$""_3$ 和溶解的硫酸镁 MgS$O_4$，存在两个与压力相关的离子缔合—解离反应。它们对衰减的贡献具有式 (14.40) 中引入的一般形式。

#tab("14.1")[（左）20" °C"、相对湿度 $"RH" = 50%$ 时空气中以 dB/km 为单位的衰减随频率的变化。（右）20" °C" 时，在 20% $<=$ RH $<=$ 70% 的相对湿度范围内，4.0 kHz 处空气中以 dB/km 为单位的衰减 [17]]

#fig("14.6")[由声压变化引起的水分子重新排列的结构弛豫时间 [23]]

#eqn("14.43")[$ "MgSO"_4 + "H"_2"O" -> "Mg"^(+3) + "SO"_4^(-2) + "H"_2"O"; quad alpha_("MgSO"_4) approx (4.6 times 10^(-3) ("kHz")^2) / (4100 + ("kHz")^2) \ "B(OH)"_3 + ("OH")^- <-> "B(OH)"_4^-; quad alpha_("B(OH)"_3) approx (1.2 times 10^(-5) ("kHz")^2) / (1 + ("kHz")^2) $]

式 (14.43) 中的近似衰减值 $alpha_("MgSO"_4)$ 和 $alpha_("B(OH)"_3)$，当频率以 kHz 表示时，其单位为 [m⁻¹]。

那些弛豫频率取决于绝对温度 $T$ 和盐度 $S$（以千分率 ‰ 表示）的反应，其弛豫频率 $f_("rBH"_3"O"_3)$ 和 $f_("rMgSO"_4)$ 以赫兹为单位 [24, 25]。

#eqn("14.44")[$ f_("rBH"_3"O"_3) = 2,800 sqrt(S/35) times 10^(4 - (1,245/T)) \ f_("rMgSO"_4) = (8,170 times 10^(8 - (1,990/T))) / (1 + 0.008(S - 35)) $]

对于盐度 $S = 35$‰ 和 $T = 293$ K，$f_("rB(OH)"_3) = 1.58$ kHz，$f_("rMgSO"_4) = 132$ kHz。

#fig("14.7")[“标准”海水中声音的衰减 [26]，盐度为 3.5%，$"pH" = 8.0$，温度为 4 C [18]。在 1 MHz 以下，由硼酸 B(OH)3 和硫酸镁 MgSO4 的缔合-解离引起的弛豫衰减主导了“经典”贡献]

衰减系数具有基于式 (14.40) 的预期形式，并在图 14.7 中绘制为频率的函数。

#eqn("14.45")[$ alpha / f^2 = (A_(B("OH")_3) f_(B("OH")_3)) / (f^2 + f_(B("OH")_3)^2) + (P_("MgSO"_4) A_("MgSO"_4) f_("MgSO"_4)) / (f^2 + f_("MgSO"_4)^2) + A_o P_o $]

表示弛豫强度的系数 $A$ 和压力修正因子 $P$ 的近似表达式由 Fisher 和 Simmons [18] 给出，更精确的数值由 François 和 Garrison [24, 25] 提供。

== 14.6 传输损耗

流体中声的体衰减与频率的平方成正比，这一事实对超声（$f > 20\ "kHz"$）和远距离声传播具有重要影响。在极低频率下，地球大气中的次声可以绕整个地球传播，美国太平洋沿岸风暴产生的碎浪声已被华盛顿特区国家标准局的低频传声器探测到。一个由 60 个次声监测站组成的国际监测系统已在全球部署，用于探测违反《全面禁止核试验条约》的行为 [27]。

=== 14.6.1 短波长与极短波长

如第 12.8.1 节所述，瑞利分辨率判据意味着超声图像中可分辨的最小特征将受限于产生该图像所用声波的波长。由于许多超声成像系统用于生物医学应用，我们可以假设生物组织中的声速近似等于水中的声速，$c_"H2O" = 1500\ "m/s"$ [28]。要分辨约一毫米的物体，则需要频率为 $f = c/lambda approx 1.5\ "MHz"$ 的声波。在该频率下，肝组织中声的衰减超过 $2\ "dB"/"cm"$，因此往返传播到 $10\ "cm"$ 深度的传输损耗为 $40\ "dB"$。

由于液体中的声速通常比光速慢 200,000 倍，因此使用频率为 3\ "GHz" 的声波可以实现约 $5000" Å = 0.5" mu m$ 的光学波长分辨率。此外，声学显微术产生的图像“对比度”源于样品声吸收的变化，以及由样品与周围材料之间因密度和压缩率差异导致的声阻抗失配所引起的散射（见第 12.6.1 和 12.6.2 节）。与根据光学折射率或光学反射率变化所能推断的信息相比，这些对比度来源将揭示关于样品的完全不同信息。此外，声可以穿透光学不透明物体，并且不需要染色即可增强对比度。#footnote[偶尔使用包封微气泡来提供相当于光学成像中“染色”的超声图像增强。]

如前所述，声学显微术受到衰减对频率如此强烈依赖这一事实的限制。在 1.0\ "GHz" 时，水中声的衰减为 $200\ "dB"/"mm"$ [29]。尽管衰减损耗很高，声学显微镜仍可在 1.1\ "GHz" 下对红细胞进行声学成像，其分辨率相当于放大倍数为 1000 的油浸光学显微镜 [30]。由于能够区分各种细胞质细胞器的非凡对比度，小至 $0.1$–$0.2" mu m"$ 的亚细胞细节（例如细胞核、核仁、线粒体和肌动蛋白缆）已被分辨出来 [31]。

使用声学显微术所达到的最高分辨率是在温度接近绝对零度的超流氦中实现的，其声速为 $c_1 approx 240\ "m/s"$，甚至低于空气中的声速。由于温度低于 $T_lambda = 2.17\ "K"$ 时液氦的动力学由量子力学决定，衰减机制与经典流体不同，这也使其衰减小得多。在低温下，T < 0.5 K 时，声子平均自由程受“旋子”散射控制，旋子是超流体的量子化集体激发 [32]。在非成像实验中，频率为 1.0 GHz 时，液氦中短于 $2000 Å = 0.2 "mum"$ 的声波波长，在 1970 年之前已由 Imai 和 Rudnick [33] 研究过。

=== 14.6.2 极长波长

在相反的极端，即在低得多的频率下，吸收可以相当小。尽管前面已经提到过，利用电子压力传感器和复杂信号处理、用于确保遵守《全面禁止核试验条约》的全球次声监测站网络 [27]，但最著名的远距离次声传播测量是用气压计完成的。

1883 年 8 月 27 日，爪哇以东印度尼西亚的喀拉喀托岛被一次巨大的火山爆发摧毁。由此产生的压力波在随后数天内在全球 50 多个气象站被记录下来。其中几个站记录到该波环绕地球多达七次：

“格拉斯哥的气压计记录到七次通过：分别在喷发后 11 小时、25 小时、48 小时、59 小时、84 小时、94 小时和 121 小时（5 天）。” [34]

爆炸后约 4 小时，压力脉冲出现在加尔各答的气压计上。6 小时后，脉冲到达东京；10 小时后到达维也纳；15 小时后到达纽约。脉冲周期在 100 到 200 s 之间，对应约 7 mHz 的基频。其传播速度在 300 到 325 m/s 之间 [35]。尽管这接近室温附近空气中的声速，但该波类似于浅水重力波，其中大气高度随波的通过而升降 [36]。

== 14.7 经典力学中的量子力学表现

“微观理论的主要作用是推导唯象理论。” G. E. Uhlenbeck#footnote[George Eugène Uhlenbeck（1900–1988）是荷兰理论物理学家，他与同胞 Samuel Goudsmit（1902–1978）首次提出量子化“自旋”作为电子的内部自由度。]

尽管声学被合理地视为经典唯象学的一个领域，但许多声学效应的起源在于原子的微观理论，因此表现出只能用量子力学解释的宏观行为。这些“隐变量”的影响贯穿本教材，从简谐振子的阻尼开始，它将“系统”与环境联系起来，从而产生布朗运动 [37]，这与第 2 章中耦合涨落与耗散的更一般理论 [38] 相关。#footnote[Lars Onsager（1903–1976）是挪威出生的物理化学家和理论物理学家，因涨落与耗散之间的倒易关系（现称为“Onsager 倒易关系”）于 1968 年获得诺贝尔化学奖。]

这一主题在第 7 章再次出现，当时分子振动和转动的能级量子化影响了气体的比热；在第 9 章中，则用简单的气体动理论确定了黏度和热导率的压力和温度变化。现在我们在本章看到水中的结构弛豫 [23]，就像图 5.23 中四种钚的晶体结构 [39]、超流体中声子与旋子的散射 [32]，或 $F_2$ 中的分子振动 [19] 与气体混合物中的碰撞时间 [15]，或化学反应 [24, 25]，都会在声音的衰减中表现出来。

这些内部弛豫效应已通过引入一个额外的耗散过程纳入我们的唯象理论；该过程通过引入一个频率相关参数 $zeta$ 来量化，$zeta$ 与剪切黏度系数 μ 具有相同的单位。这种单位上的一致导致这个新参数被称为“体积黏度”系数（有时也称“第二黏度”），尽管它与流体的剪切变形无关，也不是动量输运的来源。

#block(fill: luma(235), inset: 12pt, radius: 2pt)[
*像声学家一样说话*

#grid(
  columns: (1fr, 1fr),
  column-gutter: 24pt,
  [黏弹性], [平均自由程],
  [黏性阻力], [动理论],
  [热弛豫], [爱因斯坦求和约定],
  [热黏性边界层], [体积黏度],
  [空间衰减系数], [第二黏度],
  [时间衰减系数], [勒夏特列原理],
  [剪切应变], [无量纲频率],
  [静水应变], [振动弛豫时间],
  [碰撞时间], [结构弛豫],
  [焓函数], [缔合-解离反应],
  [勒让德变换], [Kramers-Kronig 关系],
  [麦克斯韦关系], [],
  [弛豫时间], [],
)
]

== 习题

#exer(1)[*体积衰减与混响时间。* 式 (13.29) 给出了一个表达式，用于将封闭空间内空气的衰减纳入混响时间的表达式中。式 (13.30) 提供了一个“有用关联式”，适用于 1500 Hz $<=$ f $<=$ 10,000 Hz 以及相对湿度在 20% $<=$ RH $<=$ 70% 的范围内。
  (a) *平均频率依赖性。* 表 14.1（左）给出了 ANSI/ASA 标准在 20" °C"、$"RH" = 50%$ 时指定频率范围内的衰减，单位为 dB/km [17]。绘制空间衰减 $alpha$（单位 m⁻¹）的 $log_10$ 对频率 f（单位 kHz）的 $log_10$ 的关系图，以确定对频率的幂律依赖关系（见 1.9.3 节）。在最小二乘拟合的统计不确定度范围内，你的结果是否与 f¹$dot$⁷ 成正比？请记住，以 [dB/m] 表示的衰减必须乘以 0.1151 $approx$ [10$log_10$($e^2$)]⁻¹ 才能换算为 m⁻¹（有时会包含无量纲的“奈培”，以 Nepers/m 报告结果）。
  (b) *湿度依赖性。* 表 14.1（右）还给出了 4.0 kHz、20" °C" 下，20% $<=$ RH $<=$ 70% 范围内的衰减，单位为 dB/km。“有用关联式”声称，相对湿度变化对频率依赖性的修正应与 (50%/RH) 成线性关系。在 4.0 kHz 下，这种假定的湿度依赖性与表中相对湿度变化对应的数值有多接近？]

#exer(2)[*所有 PA 系统之母。* 图 14.8 展示了一个扬声器，它通过使用安装在音圈上的圆柱形“阀门”（类似于电动式扬声器所用的音圈）来调制加压气流（像警报器一样），从而产生 30,000 瓦的声功率。该声源位于号筒的顶点，被称为“调制气流扬声器”。[40]

#fig("14.8")[安装在 18 轮牵引挂车上的一个非常大的号筒扬声器。（照片由 Wiley Labs 提供）]

这种扩音系统是为了用敌方战斗人员的母语，告诉不识字的敌方战斗人员放下武器并投降而研制的；其作用距离大于炮弹能够飞越的距离。尽管电话语音在具有很好可懂度时的带宽通常为 300 Hz 至 3.4 kHz，但对于这个问题，我们将重点关注 1 kHz 纯音的传播。由于该系统部署在沙漠地形中，假设 $"RH" = 10%$，$T_m = +50" °C" = 122 °F$，且 $p_m = 100 "kPa"$。

(a) *100 m 处的声级。* 假设半球形扩散且无声吸收，如果声源产生 30 kW 的声功率，并且可以忽略任何可能引起谐波失真的非线性效应（见第 15.2.3 节），那么均方根声压幅值是多少？同时忽略由温度或风引起的声速梯度所造成的任何折射效应，如第 11.3 节所述。请分别以均方根声压幅值和以 $20 mu"Pa"_"rms"$ 为参考的 dB 值报告结果。

(b) *更远的距离。* 重复 a 部分，但确定 1.0 km 和 3.0 km 处的声压，同样忽略衰减。

(c) *计入衰减。* 确定这些条件下 1.0 kHz 处的空间衰减系数，并用它把 0.1 km、1.0 km 和 3.0 km 处的声压降低到仅由半球形扩散所得到的值以下。]

#exer(3)[*参量阵的泵波衰减。* 两个共线高频声束的非线性声学相互作用产生高度定向声束的问题将在第 15.3.3 节讨论。利用图 14.5 中的图，计算典型 40 kHz 声束在干燥空气（$"RH" = 0%$）和潮湿空气（$"RH" = 60%$）中的指数衰减长度 $ell$ = $alpha^(-1)$。]

#exer(4)[*警报器。* 图 14.9 所示的警报器消耗 $2500 "ft"^3/min$ 的空气，其压力比环境压力高 $5 psi$，以在 500 Hz 下产生 50 马力的声功率，并且效率为 72% [41]。

(a) *水力功率。* 根据给定的体积流量 U 和可用压降 $Delta$p，可用的时间平均功率 $chevron.l Pi_"hy" chevron.r_t$ $= ( Delta$p)|U| 是多少，分别以瓦特和马力表示？

(b) *半球形扩散。* 假设测量期间的平均温度为 $T_m = 20" °C"$，$p_m = 100 "kPa"$，那么在距离为

#fig("14.9")[(左) 安装在卡车上的 50 马力警报器与压缩机的照片。进气滤清器和压缩机位于近侧，指数号筒位于较远处。(右) 当警报器放置在曼哈顿大桥上并朝向金融区时，在整个曼哈顿下城测得的等响曲线。警报器在 500 Hz 处的指向性指数为 11.8 dB（见第 12.8.2 节）[41]]

如果警报器产生 50 马力的声功率，那么在距警报器 1000 ft 处的结果是什么？请分别以声压和 dB re: 20 μPa#sub[ms] 报告结果。

(c) *计入衰减。* 如果 $"RH" = 50%$，在相同距离处由吸收产生的额外损失是多少 dB？]

#exer(5)[*SOFAR 声道。* 定位在海洋上空坠毁的飞行员的一种方法是投放一个爆炸声源，使其在等于深海声道轴线的深度处引爆；该声道由如图 11.8 所示的声速剖面形成。在该图中，声道轴线位于海面以下 1112 m。被捕获在该声道中的声音在超过某个过渡距离后将呈柱面扩展而非球面扩展；假定该过渡距离远小于所关心的距离，因此声振幅将按与 $sqrt$R 成反比的方式减小，其中 R 是声源与接收器之间的距离。

(a) *柱面扩展。* 相对于距声源 1 km 处的声级，在 5000 km 范围内由柱面扩展造成的损失是多少 dB？

(b) *计入衰减。* 利用图 14.7 中海水的结果，对于频率为 100 Hz 的声音，必须乘以 (a) 部分计算出的 5.0 km 柱面扩展损失的空间衰减是多少 dB？再计算 5000 km 后由海水衰减造成的损失。]

#exer(6)[*空气和水中高频弛豫衰减常数。*

(a) *极限频率依赖性。* 利用式 (14.40)，证明对于远高于最高弛豫频率 f#sub[R] 的频率，声音的衰减与频率无关。

(b) *空气的弛豫衰减常数（体积黏度）。* 在式 (14.42) 中，空气中空间衰减常数的高频极限测量值为 $alpha_"air"/f^2 = 1.84$ $times$ 10#super[$-$11] s#super[2]/m。计算大气压和 20" °C" 下空气的 $alpha$#sub[classical]/f#super[2]，并利用两个高频结果（即考虑和不考虑弛豫效应）确定高频极限下 $zeta$#sub[air] 的值。

(c) *纯水的弛豫衰减常数（体积黏度）。* 在 4 °C 下，纯水中空间衰减常数的高频极限测量值为 $lim_(f >> f_R) alpha_"H2O"/f^2 = 2.5 times 10^(-14) s^2/m$。基于大气压和 4 °C 下纯水的 $alpha_"classical"/f^2$，确定高频极限下 $zeta_"H2O"$ 的值。]

== 参考文献
- M. Greenspan, Transmission of sound waves in gases at very low pressures, in *Physical Acoustics*, vol. 2A, (Academic Press, 1965), pp. 1–45
- L.D. Landau, E.M. Lifshitz, *Fluid Mechanics*, 2nd edn (Butterworth-Heinemann, 1987). See §79; ISBN 0-7506-2767-0
- H. Lamb, *Hydrodynamics*, 6th edn (Cambridge, 1932), reprinted (Dover, 1945). See §30; ISBN 0-486-60256-7
- G.G. Stokes, On the theories of the internal friction of fluids in motion and the equilibrium and motion of elastic solids. Philos. Trans. (Cambridge) *8*, 287–302 (1845)
- R. B. Lindsay, *Acoustics: Historical and Philosophical Development* (Dowden, Hutchinson & Ross, 1973). p. 261; ISBN 0-87933-015-5
- M.J. Stefan, Über den Einfluss der inneren Reibung in der Luft auf die Schallbewegung. Sitzber. Akad. Wiss. Wein *53*, 526–537 (1866)
- G. Krichhoff, Über den Einfluss der Warmeleitung in einen Gase auf die Schallbewegung. Ann. Phys. Chem. *134*, 177–193 (1868). English translation: On the influence of thermal conduction in a gas on sound propagation, in *Physical Acoustics*, ed. by R.B. Lindsay (Dowden, Hutchinson & Ross, 1974). pp. 7–19
- A. Bejan, *Advanced Engineering Thermodynamics*, 2nd edn (Wiley, 1997). See §4.4; ISBN 0-471-14880-6
- F. Reif, *Fundamentals of Statistical and Thermal Physics* (McGraw-Hill, 1965), See §5.5
- *American Institute of Physics Handbook*, 3rd edn, ed. by D.W. Grey (McGraw-Hill, 1972). ISBN 07-001485-X
- J.J. Markham, R.T. Beyer, R.B. Lindsay, Absorption of sound in fluids. Rev. Mod. Phys. *23*(4), 353–411 (1951). See Eq. (A-13)
- H.E. Bass, L.C. Sutherland, A.J. Zuckerwar, D.T. Blackstock, D.M. Hester, Erratum: Atmospheric absorption of sound: Further developments. J. Acoust. Soc. Am. *97*, 680–683 (1995), J. Acoust. Soc. Am. *99*(2), 1259 (1996)
- J.T.R. Watson, R.S. Basu, J.V. Sengers, An improved representative equation for the dynamic viscosity of water substance. J. Phys. Chem. Ref. Prop. *9*(4), 1255–1290 (1980)
- J.M.M. Pinkerton, A pulse method for the measurement of ultrasonic absorption in liquid: Results for water. Nature *160*, 128–129 (1947)
- M. Greenspan, Rotational relaxation in nitrogen, oxygen, and air. J. Acoust. Soc. Am. *31*(2), 155–160 (1959)
- A.D. Pierce, *Acoustics: An Introduction to its Physical Principles and Applications*, 2nd edn (Acoustical Society of America, 1989). ISBN 0-88318-612-8, pp 554
- R.J. Peppin, A. Scharine, *Methods for Calculation of the Absorption of Sound in the Atmosphere*, Am. Nat. Standard ANSI/ASA S1.26-2014. See §5.2.1
- F.H. Fisher, V.P. Simmons, Sound absorption in sea water. J. Acoust. Soc. Am. *62*(3), 558–564 (1977)
- F.D. Shields, Thermal relaxation in fluorine. J. Acoust. Soc. Am. *34*(3), 271–274 (1962)
- F.D. Shields, R.T. Lagemann, Tube corrections in the study of sound absorption. J. Acoust. Soc. Am. *29*(4), 470–475 (1957)
- H. E. Bass, L. C. Sutherland, A. J. Zuckerwar, D. T. Blackstock, and D. M. Hester, Atmospheric absorption of sound: Further developments. J. Acoust. Soc. Am. *97*(1), 680–683 (1995), as corrected in the erratum, J. Acoust. Soc. Am. *99*(2), 1259 (1996)
- F.E. Fox, G.D. Rock, Compressional viscosity and sound absorption in water at different temperatures. Phys. Rev. *70*(1/2), 68–73 (1946)
- L. Hall, The origin of ultrasonic absorption in water. Phys. Rev. *73*(7), 775–781 (1948)
- R.E. François, G.R. Garrison, Sound absorption based on ocean measurements. Part I: Pure water and magnesium sulfate contributions. J. Acoust. Soc. Am. *72*(3), 896–907 (1982)
- R.E. François, G.R. Garrison, Sound absorption based on ocean measurements: Part II – Boric acid contribution and equation for total absorption. J. Acoust. Soc. Am. *72*(6), 1879–1890 (1982)
- J. Lyman, R.H. Fleming, Composition of sea water. J. Mar. Res. *3*, 134–146 (1940)
- H.E. Bass, J. Bhattacharyya, M.A. Garcés, M. Hedlin, J.V. Olson, R.L. Woodward, Infrasound. Acoust. Today *2*(1), 9–19 (2006)
- J.C. Bamber, Speed of sound, in *Principles of Medical Ultrasonics*, 2nd edn, ed. by C.R. Hill, J.C. Bamber, G.R. ter Haar (Wiley, 2005). See Fig. 5.3, pg. 178; ISBN 0-470-09396-X
- R.A. Lemons, C.F. Quate, Acoustic microscopy: Biomedical application. Science *181*(4191), 905–911 (1975)
- C.F. Quate, A. Atalar, H.K. Wickramasinghe, Acoustic microscopy with mechanical scanning – A review. Proc. IEEE *67*(8), 1092–1114 (1975)
- R.A. Johnston, A. Atalar, J. Heiserman, V. Jipson, C.F. Quate, Acoustic microscopy: Resolution of subcellular detail. Proc. Natl. Acad. Sci. U.S.A. *76*(7), 3325–3329 (1979)
- I.M. Khalatnikov, D.M. Chernikova, Zh. Eksperim. i Teor. Fiz. *49*, 1957 (1965), *50*, 411 (1966). Translation: Sov. Phys.-JETP *22*, 1336 (1966), *23*, 274 (1966)
- J.S. Imai, I. Rudnick, Ultrasonic attenuation in liquid helium at 1 GHz. Phys. Rev. Lett. *22*(14), 694–697 (1969)

- "G.J". "Symons" ("ed".), _The "Eruption" "of" "Krakatoa" and "Subsequent" "Phenomena"_. "Report" "of" "the" "Krakatoa" "Committee" "of" "the" "Royal" "Society" ("Tr"ü"bner" & "Co"., "London", 1888)
- T.B. Gabrielson, Krakatoa and the Royal Society: The Krakatoa explosion of 1883. Acoust. Today 6(2), 14–18 (2010)
- G.I. Taylor, Waves and tides in the atmosphere. Proc. R. Soc. A126(800), 169–183 (1929)
- G.E. Uhlenbeck, S. Goudsmit, A problem in Brownian motion. Phys. Rev. 34, 145–151 (1929)
- C.W. McCombie, Fluctuation theory in physical measurements. Rep. Prog. Phys. 16, 266–319 (1953)
- Y. Suzuki, V.R. Fanelli, J.B. Betts, F.J. Freibert, C.H. Mielke, J.N. Mitchell, M. Ramos, T.A. Saleh, A. Migliori, Temperature dependence of elastic moduli of polycrystalline $beta$ plutonium. Phys. Rev. B 84, 064105 (2011)
- V. Salmon, J.C. Burgess, Modulated airstream loudspeaker. J. Acoust. Soc. Am. 29, 767 (1957)
- R.C. Jones, A fifty horsepower siren. J. Acoust. Soc. Am. 18(2), 371–387 (1946)

*开放获取* 本章依据知识共享署名 4.0 国际许可协议（http://creativecommons.org/licenses/by/4.0/）的条款授权，该协议允许以任何媒介或格式使用、共享、改编、分发和复制，只要您适当注明原作者和来源、提供知识共享许可协议的链接，并说明是否进行了修改。

本章中的图像或其他第三方材料均包含在本章的知识共享许可协议中，除非在材料的署名行中另有说明。如果材料未包含在本章的知识共享许可协议中，且您的预期用途不受法定法规允许或超出允许的使用范围，您需要直接从版权持有人处获得许可。
