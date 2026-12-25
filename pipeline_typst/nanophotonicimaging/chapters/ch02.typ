#import "../template.typ": *
#chapter(2, "相干 X 射线成像")[
#chap-author[Tim Salditt、Anna-Lena Robisch]
#chap-affil[德国格廷根大学 X 射线物理研究所，Friedrich-Hund-Platz 1，37077 Göttingen，德国]

#epigraph([在我看来，科学为生命提供了一种部分解释。就其所及而言，它建立在事实、经验和实验之上。], attr: [Rosalind Franklin])

= X 射线传播

相干 X 射线成像建立在电磁波的波动光学传播之上，包括自由空间传播以及短波长光与物质的相互作用。本章概述 X 射线成像与场传播的基本原理，并给出相关文献。首先说明为何可使用标量波理论以及近轴（抛物）波动方程的近似；然后说明在已知 $z = 0$ 平面场分布的条件下，如何计算沿光轴 $z$ 距离 $d$ 处的波场，假设 $z = 0$ 与 $z = d$ 两平面之间为自由空间；接着讨论 X 射线成像中无处不在的投影近似，用它描述光学薄物体的复透射函数；最后介绍有限差分方程，作为处理物质中 X 射线传播以及不能近似为薄物体的更一般工具。

== 标量衍射理论与波动方程

静止 X 射线场在物质中的传播可用熟知的亥姆霍兹方程（HE）描述：

#eqn("2.1")[$ triangle bold(E)(bold(r), omega) + k^2 n^2 bold(E)(bold(r), omega) = 0, $]

#noind[其中 $k = omega \/ c$ 为真空波数，$c$ 为真空光速，$omega$ 为角频率，$n$ 为传播介质的复折射率。这里 $bold(E)(bold(r), omega)$ 是电场矢量 $bold(E)(bold(r), t)$ 对时间的傅里叶变换：]

#eqn("2.2")[$ bold(E)(bold(r), omega) = cal(F)_t [bold(E)(bold(r), t)](bold(r), omega) = 1/sqrt(2 pi) integral_(RR^3) bold(E)(bold(r), t) e^(-i omega t) dif t. $]

#noind[式 (2.1) 的齐次形式由麦克斯韦方程组导出，适用于均匀、各向同性、非磁性、不导电且不含自由电荷的介质中的静止场；此外场强须足够小，以忽略物质的非线性响应。虽然这一推导假设折射率恒定或至少分段恒定，但即使 $n -> n(bold(r))$，即物质分布（如待成像物体或折射透镜、波带片、波导等光学器件）在空间上变化，亥姆霍兹方程仍是极好的描述。在晶体中，折射率的连续介质近似当然会失效，但相对晶格矢量作傅里叶展开后仍可使用 (2.1)。事实上，无源但非均匀、介电函数 $epsilon(bold(r))$（等价地磁导率 $mu(bold(r))$）随空间变化的介质中的传播，也能由 (2.1) 很好描述。这有些出人意料，因为非均匀介质通常导致非齐次波动方程，在 (2.1) 右端出现相应源项。诚然，在 X 射线波长尺度上，$epsilon(bold(r))$ 并非缓慢变化的函数；但导出亥姆霍兹方程所用近似之所以仍成立，是因为 X 射线在物质中的折射率非常接近真空折射率，即对 X 射线有 $epsilon approx epsilon_0$、$mu approx mu_0$。这既是祸也是福：弱相互作用赋予硬 X 射线闻名的体穿透能力，也带来运动学衍射近似，常能保证定量重建（与电子和可见光光学不同，多数 X 射线成像应用中可安全忽略多次散射）；但弱相互作用又严重限制了我们制造聚焦器件等高效光学元件的能力。]

因此，简要考虑复折射率 $n(bold(r)) = 1 - delta(bold(r)) + i beta(bold(r))$。与电磁波谱其他区域相比，X 射线的高频表现为极小的色散量 $delta << 1$ 与吸收修正 $beta << 1$，分别描述物质中的相移与吸收。对给定元素和原子数密度 $rho_a$，折射率由原子形状因子给出：

#eqn("2.3")[$ n = 1 - delta + i beta = 1 - (r_e lambda^2)/(2 pi) rho_a (bold(r)) [Z + f'(omega)] + i (r_e lambda^2)/(2 pi) rho_a (bold(r)) f''(omega), $]

#noind[其中 $Z$ 为原子序数，$r_e = 2.82 times 10^(-15)$ m 为汤姆孙散射长度，$f'(omega) << Z$ 与 $f''(omega) << Z$ 分别是色散和吸收修正。对于混合元素组成，折射率按局部元素化学计量作加权平均。]

接下来说明为何 X 射线可用标量波理论。严格地说，须对电场和磁场的所有分量 $forall psi in {E_x, E_y, E_z, B_x, B_y, B_z}$ 求解亥姆霍兹方程；通常各场分量相互耦合（须满足完整麦克斯韦体系及/或不同边界条件）。例如，给定 (2.1) 的电场亥姆霍兹方程，其解还必须满足

#eqn("2.4")[$ nabla dot bold(E) = 0 quad "和" quad bold(B) = 1/(i omega) nabla times bold(E). $]

#noind[而在标量波理论中，通常只处理单个分量：]

#eqn("2.5")[$ triangle psi + k^2 n^2 psi = 0. $]

#noind[若对横向空间方向 $bold(r)_perp := (x, y)^T$ 作二维傅里叶变换，该式还可进一步化为二阶常微分方程：]

#eqn("2.6")[$ (partial^2 tilde(psi))/(partial z^2) + (k^2 n^2 - k_perp^2) tilde(psi) = (partial^2/(partial z^2) + beta^2) tilde(psi) = 0, $]

#noind[其中 $tilde(psi) = cal(F)_(bold(r)_perp)[psi](k_perp)$，$beta := sqrt(k^2 n^2 - k_perp^2)$ [1]。标量波理论在 X 射线光学与成像中无处不在，但只有在可忽略偏振效应、且不同偏振态的场传播等价时才成立。多数应用（除例如晶体中的传播外）满足这一点，因为相关衍射角远小于布儒斯特角。]

给定标量亥姆霍兹方程 (2.5) 的解 $psi$，如何得到有意义的解以及允许的电场和磁场偏振态？如 [1] 所示，对任意单位矢量 $bold(e)_p$，令 $psi = psi bold(e)_p$，再计算

#eqn("2.7")[$ bold(E) = i/k (nabla psi) times bold(e)_p quad "和" quad bold(B) = 1/c [1/k^2 nabla(bold(e)_p dot nabla psi) + n^2 psi bold(e)_p], $]

#noind[即可构造麦克斯韦体系的解。一般解可由三个独立标量势 $psi_x, psi_y, psi_z$ 的线性组合构造，即 $psi = psi_x bold(e)_x + psi_y bold(e)_y + psi_z bold(e)_z$。对于可写成缓慢变化包络 $u(bold(r))$ 与快振荡项乘积的近轴波（见图 2.1），且波矢沿光轴 $bold(e)_z$ 方向，即 $bold(k) = k bold(e)_z$、传播轴沿 $z$，有]

#eqn("2.8")[$ psi(bold(r)) = u(bold(r)) e^(-i n k bold(e)_z dot bold(r)), $]

#noind[相应电磁场矢量为 $bold(E) approx n psi bold(e)_x$、$bold(B) approx (n^2)/c psi bold(e)_y$ [1]。给定数值计算的标量场后，局部（时间平均）能流密度也可由完整电磁场通过坡印廷矢量得到 [1]：]

#eqn("2.9")[$ bold(S) = 1/mu_0 bold(E) times bold(B), $]

#noind[其中 $mu_0$ 为自由空间磁导率。能流密度（对曝光时间平均或积分）常称为光强。对时谐场并要求厄米对称 $bold(E)(-omega) = bold(E)^*(omega)$，可把场写成离散频率 $omega_i$（$i in NN$）之和：]

#eqn("2.9b")[$ bold(E)(bold(r), t) = cal(F)_omega^(-1)[bold(E)(bold(r), omega)](bold(r), t) = sqrt(2/pi) sum_(i in NN) [Re bold(E)(bold(r), omega_i) cos(omega_i t) + Im bold(E)(bold(r), omega_i) sin(omega_i t)], $]

#noind[$bold(B)$ 有等价表达式，可作为计算 $bold(S)$ 的起点。当各场由单个标量势 $psi$ 构造，且 $psi$ 沿 $bold(e)_p$ 方向缓慢变化，使得 $norm(nabla(bold(e)_p dot nabla psi)) << |n^2 k^2 psi|$ 时，时间平均坡印廷矢量可近似为 [1]]

#eqn("2.10")[$ chevron.l bold(S) chevron.r approx c epsilon_0/pi sum_(i in NN) Re[n(omega_i)]^2 |psi(omega_i)|^2 (nabla arg(psi(omega_i)))/k_i, $]

#noind[其中 $k_i = omega_i \/ c$。对近轴光束，由此得到]

#eqn("2.11")[$ chevron.l bold(S) chevron.r approx c epsilon_0/pi sum_(i in NN) Re[n(omega_i)]^3 |psi(omega_i)|^2 (nabla arg(psi(omega_i)))/(norm(nabla arg(psi(omega_i)))). $]

#noind[因此，对单色近轴光束，时间平均坡印廷矢量的大小即光强 $I$ 可写为 [1]]

#eqn("2.12")[$ I = norm(chevron.l bold(S) chevron.r) approx (c epsilon_0)/pi Re(n)^3 |psi|^2, $]

#noind[能量流方向沿相位梯度方向。]

上述坡印廷矢量近似是在近轴波假设下导出的。事实上，许多 X 射线光学问题都可用前向近轴衍射很好描述。因此可进一步近似标量亥姆霍兹方程，得到抛物波动方程。为此，对沿光轴 $z$ 传播的波 $psi(bold(r))$，从亥姆霍兹方程的分离变量试探解出发：

#eqn("2.13")[$ psi(bold(r)) = u(bold(r)) e^(i k z), $]

#noind[其中 $u(bold(r))$ 为波场 $psi(bold(r))$ 的（缓慢变化）包络。对 X 射线而言，我们通常不关心在原子长度尺度上变号的快振荡项，它正如时间谐波项一样无关紧要；数值计算与作图只关心 $u(bold(r))$ 的相位和振幅，它们适于监视在上千个原子上累积起来的微小相位与强度变化，见图 2.1。]

把 (2.13) 代入亥姆霍兹方程，得到包络 $u$ 的微分方程：

#eqn("2.14")[$ nabla^2 (u(bold(r)) e^(i k z)) + n^2 (bold(r)) k^2 u(bold(r)) e^(i k z) = 0. $]

#noind[展开左端微分算子：]

#eqn("2.15")[$ nabla_perp^2 u(bold(r)) e^(i k z) + partial_z [partial_z u(bold(r)) e^(i k z) + i k e^(i k z) u(bold(r))] = nabla_perp^2 u(bold(r)) e^(i k z) + [partial_z^2 u(bold(r)) + 2 (partial_z u(bold(r))) i k] e^(i k z) - k^2 e^(i k z) u(bold(r)), $]

#noind[两边除以 $e^(i k z)$，得到]

#eqn("2.16")[$ [nabla_perp^2 + partial_z^2 + 2 i k partial_z + k^2 (n^2 (bold(r)) - 1)] u(bold(r)) = 0. $]

#noind[对近轴光束，可忽略 $z$ 的二阶导数，因为 $|(partial^2 u)/(partial z^2)| << |k (partial u)/(partial z)|$（由 $partial_z^2 u << k^2 u$ 可知），于是得到近轴（抛物）波动方程：]

#eqn("2.17")[$ [nabla_perp^2 + 2 i k partial_z + k^2 (n^2 (bold(r)) - 1)] u(bold(r)) = 0. $]

#noind[在 $n^2 = 1$ 的自由空间中，抛物波动方程化为]

#eqn("2.18")[$ [nabla_perp^2 + 2 i k partial_z] u(bold(r)) = 0, $]

#noind[其解族包括著名的高斯光束。与椭圆型亥姆霍兹方程相比，其抛物近似具有更高数值稳定性；此外解在边界条件方面更易处理：只需在小 $z$ 平面给定初值及横向边界条件，不需要计算域高 $z$ 边界上的值。因此近轴近似已成为 X 射线光学的重要工具 [2–4]，并可通过谱方法推广到时变传播问题 [1]。与薛定谔方程类似，抛物波动方程可改写为]

#eqn("2.19")[$ (partial u)/(partial z) = 1/(2 i k) triangle_perp u - i k (n^2 - 1)/2 u. $]

#noind[这种形式通常用于 X 射线光学。]

回到写作 (2.6) 形式的亥姆霍兹方程。作为本节结尾，给出 [1] 中提出、基于 [5] 方法的另一种抛物波动方程形式。由于其推导所需近似限制更少，预计适用范围更广，特别是不再需要 $|(partial^2 u)/(partial z^2)| << |k (partial u)/(partial z)|$（或相应 $partial_z^2 u << k^2 u$）的假设。(2.6) 中的微分算子可写成两个算子的乘积：

#eqn("2.20")[$ (partial/(partial z) + i beta)(partial/(partial z) - i beta) tilde(psi) = 0. $]

#noind[因此标量亥姆霍兹方程可由以下任一微分方程（前向与后向 HELMHOLTZ 方程）的解满足：]

#eqn("2.20b")[$ (partial tilde(psi))/(partial z) = i beta tilde(psi) quad "和" quad (partial tilde(psi))/(partial z) = -i beta tilde(psi). $]

#noind[在近轴光束背景下，我们关心描述波矢沿 $bold(e)_z$ 方向的右侧方程；且对近轴光束，$tilde(psi)$ 的支撑局限于低空间频率 $k_perp^2 << k^2$，因此可在 $k_perp^2 = 0$ 附近对 $beta$ 的平方根作一阶泰勒近似 [1]：]

#eqn("2.20c")[$ beta = sqrt(k^2 n^2 - k_perp^2) approx k n - (k_perp^2)/(2 k n). $]

#noind[代入 (2.20) 右式并变换回实空间，得到 [1]]

#eqn("2.21")[$ (partial psi)/(partial z) = 1/(2 i k n) triangle_perp psi - i k n psi. $]

#noind[对由 $psi = u exp(-i k z)$ 定义的包络 $u$，(2.21) 可再次写成 [1]]

#eqn("2.22")[$ (partial u)/(partial z) = 1/(2 i k n) triangle_perp u - i k (n - 1) u. $]

#noind[当 $n = 1$ 时，(2.22) 与 (2.19) 相同。因此在硬 X 射线区域，两方程的解不会有差别；但对软 X 射线，差异可能变得重要。]

#figfile("2.1", [亥姆霍兹方程解的分离变量试探形式：波场可写成缓慢变化包络与在原子长度尺度上变号的快振荡项之积。一般关心的是包络函数。], width: 82%)

== 自由空间传播

先讨论自由空间中的传播，采用 Paganin 教材 [6] 所介绍的角谱方法。仍假设时间无关的单色波，即处理角频率为 $omega$、相应波长为 $lambda$ 的单一谱分量 $psi_omega (bold(r))$。有限带宽的一般含时场则由单色分量叠加得到：

#eqn("2.23")[$ Psi(bold(r), t) = 1/sqrt(2 pi) integral psi_omega (bold(r)) exp[i omega t] dif omega. $]

#noind[如上所述，单色分量 $psi_omega (bold(r))$ 须满足自由空间亥姆霍兹方程：]

#eqn("2.24")[$ [triangle + (2 pi/lambda)^2] psi(bold(r)) = 0, $]

#noind[为记号简洁，略去下标 $psi_omega -> psi$。亥姆霍兹方程的特解是平面波：]

#eqn("2.25")[$ psi_P (bold(r)) = exp[i bold(k) dot bold(r)] = exp[i(k_x x + k_y y + k_z z)], $]

#noind[其中 $k^2 = k_x^2 + k_y^2 + k_z^2 = (4 pi^2)/(lambda^2)$。平面波的 $z$ 相关部分可分离为]

#eqn("2.26")[$ psi_P (x, y, z) = exp[i(k_x x + k_y y)] exp[i z sqrt(k^2 - k_x^2 - k_y^2)]. $]

#noind[最后一式传达一个重要信息：已知源平面内平面波 $psi_P (x, y, z = 0) = exp[i(k_x x + k_y y)]$ 后，任意距离 $z$ 处的电磁场只需乘以所谓“自由空间传播子” $exp[i z sqrt(k^2 - k_x^2 - k_y^2)]$ 即可算出。要传播任意波场 $psi$，可把 $z = 0$ 平面的 $psi$ 用其傅里叶变换 $hat(psi)(k_x, k_y, z = 0)$ 表示：]

#eqn("2.27")[$ psi(x, y, z = 0) = 1/(2 pi) integral hat(psi)(k_x, k_y, z = 0) exp[i(k_x x + k_y y)] dif k_x dif k_y. $]

#noind[这一傅里叶变换可视为平面波的叠加。既然（几乎）任意感兴趣的波场都可在源平面展开为此类傅里叶积分，而平面波的传播已知，则一般波场的传播也已知；因此可由 $z = 0$ 的 $x y$ 平面内给定场计算任意距离 $z$ 处的场。于是可把 $z = 0$ 平面内的电磁扰动解释为固定波矢模长的平面波叠加，它们以不同角度离开该平面：]

#eqn("2.28")[$ theta = arcsin(sqrt(k_x^2 + k_y^2)/k), $]

#noind[参见图 2.2 与 [7]。每列平面波都可通过乘以自由空间传播子从 $z = 0$ 传播到任意距离 $z > 0$：]

#eqn("2.29")[$ psi(bold(r)) = 1/(2 pi) integral hat(psi)(k_x, k_y, z = 0) dot exp[i z sqrt(k^2 - k_x^2 - k_y^2)] dot exp[i(k_x x + k_y y)] dif k_x dif k_y. $]

#noind[接下来把感兴趣的波场限制为近轴波，即相对光轴 $z$ 以小角度传播的波。此时 $k_x$、$k_y$ 远小于 $k_z$，因而可用]

#eqn("2.30")[$ exp[i z sqrt(k^2 - k_x^2 - k_y^2)] approx exp[i k z] G_k (k_x, k_y; z) $]

#noind[近似自由空间传播子，其中]

#eqn("2.31")[$ G_k (k_x, k_y; z) := exp[-i z (k_x^2 + k_y^2)/(2 k)]. $]

#noind[利用 (2.30) 并把 (2.29) 写成算子方程，距离 $z$ 处的传播场为]

#eqn("2.32")[$ cal(D)_z [psi(x, y, z = 0)](x, y, z) := exp(i k z) cal(F)^(-1) {G_k (k_x, k_y; z) cal(F)[psi(x, y, z = 0)]}(x, y, z), $]

#noind[其中 $cal(F)$ 是关于 $x y$ 平面的傅里叶变换。对 (2.32) 应用傅里叶卷积定理并展开被积函数的指数，得到菲涅耳衍射积分：]

#eqn("2.33")[$ psi_omega (bold(r)) = k/(i 2 pi z) exp(i k z) exp(i k/(2 z) (x^2 + y^2)) integral integral psi_omega (x', y', 0) dot exp[i k/(2 z) (x'^2 + y'^2)] exp[-i k/z (x x' + y y')] dif x' dif y'. $]

#noind[啁啾函数 $exp[i k/(2 z) (x'^2 + y'^2)]$ 值得细看。改写指数自变量得]

#eqn("2.34")[$ k/(2 z) (x'^2 + y'^2) = pi (x'^2 + y'^2)/(lambda z). $]

#noind[项 $(x'^2 + y'^2)$ 衡量输入波场中特征的横向截面积平方。设 $a$ 为感兴趣的最小结构尺寸，则指数自变量即所谓啁啾由无量纲比值 $a^2 \/ (lambda z) =: F$（称为菲涅耳数）决定。对较大传播距离（相对波长与 $a$），菲涅耳数趋于零，啁啾函数接近 1：菲涅耳衍射积分变成波场的傅里叶变换。该极限即夫琅禾费远场近似。菲涅耳数接近 1 表示光学近场，此时啁啾函数不可忽略。实际上，下文会看到，正是啁啾函数使数值自由空间传播具有挑战性。重要的是，近轴传播仅由单个参数 $F$ 支配，因此所有模拟都可用像素大小等自然单位以及单个无量纲参数 $F$ 进行。]

在转向数值实现之前，需对相关特征尺寸 $a$ 的选择作简短说明。数值离散情形下自然的选择是像素尺寸 $a = Delta x$。于是随着 $z$ 增大，很快达到夫琅禾费区 $F << 1$。然而这些“远场”全息图看起来并不像通常与夫琅禾费近似联系在一起的远场衍射图样（物体傅里叶变换的模方），原因是总还有另一个长度尺度 $a$ 需要考虑，即光束尺寸。只有当对所有物体长度尺度以及光束长度尺度计算的菲涅耳数都远小于 1 时，才会得到不混入物波与一次波的常规夫琅禾费衍射图样。

#figfile("2.2", [任意波场传播的角谱方法：源平面内波场分解为以不同角度 (2.28) 相对光轴传播的平面波；每列平面波都可通过应用自由空间传播子进行传播。], width: 78%)

== 菲涅耳缩放定理

考虑物体被入射波场 $psi_i$ 照明的几何配置。照明几何有两个特别重要的极限：平面波照明与球面波照明。球面光束几何（亦称锥束几何）可用于实现纳米尺度射线成像，其分辨率远低于探测器像素尺寸 $Delta x$ 的限制。如图 2.3a、b 所示，这需要 X 射线纳米聚焦光学元件 [8, 9]（见第 3 章），以及物与探测器均位于焦点之后距离 $z_(01)$ 与 $z_(02)$ 处的离焦几何（另见第 13 章）。聚焦有两个目的：第一，只要离焦位置小于光学元件焦距 $z_(01) <= f$，物平面内光子密度便增加；第二，它放大近场图样（全息图），从而使分辨率可低于探测器像素尺寸 $Delta x$。为讨论球面照明函数 $psi_i$ 的影响并沿用投影近似，把输入波场稍作改写为照明与复值物体透射函数之积 $psi_omega (x', y', 0) = psi_i (x', y', 0) tau(x', y')$，代入 (2.33) 得

#eqn("2.35")[$ psi(bold(r)) = A(bold(r)) integral integral dif x' dif y' psi_i (x', y') tau(x, y) dot exp[i k/(2 z_(12)) (x'^2 + y'^2)] exp[-i k/z_(12) (x x' + y y')], $]

#noind[其中 $z_(12) := z_(02) - z_(01)$ 表示物到探测器的距离。为记号简洁略去下标 $omega$，复值前因子简写为 $A(bold(r))$。投影近似所依据的分解将在下文进一步说明。式 (2.33) 本质上描述平面波入射照明 $psi_i = e^(i k z)$ 且 $tau(x', y', 0) = psi(x', y', 0)$（即光路中无样品）的情形。若为点源照明]

#eqn("2.36")[$ psi_i = exp[i k sqrt(x'^2 + y'^2 + z_(01)^2)] approx exp(i k z_(01)) exp[i k/(2 z_(01)) (x'^2 + y'^2)], $]

#noind[积分变为]

#eqn("2.37")[$
  psi(bold(r)) = A(bold(r)) integral integral dif x' dif y' tau(x', y') exp(i k z_(01)) exp[-i k/z_(12) (x x' + y y')] dot exp[i k/(2 z_(01)) (x'^2 + y'^2)] exp[i k/(2 z_(12)) (x'^2 + y'^2)] \
  = A(bold(r)) exp(i k z_(01)) integral integral dif x' dif y' tau(x', y') exp[-i k/z_(12) (x x' + y y')] exp[i k/2 (1/z_(01) + 1/z_(12)) (x'^2 + y'^2)],
$]

#noind[其中 $A(bold(r))$ 还可计入球面波的振幅衰减。几何放大率给定为]

#eqn("2.38")[$ M = (z_(01) + z_(12))/z_(01), $]

#noind[并定义有效传播距离]

#eqn("2.39")[$ z_"eff" = (z_(01) z_(12))/(z_(01) + z_(12)) = (1/z_(01) + 1/z_(12))^(-1) = z_(12)/M, $]

#noind[便得到]

#eqn("2.40")[$ psi(bold(r)) = A(bold(r)) exp(i k z_(01)) integral integral dif x' dif y' tau(x', y') exp[i k/(2 z_"eff") (x'^2 + y'^2)] dot exp[-2 pi i ((x/M) x'/(lambda z_"eff") + (y/M) y'/(lambda z_"eff"))]. $]

#noind[也就是说，只要作简单的坐标变换，平面几何与球面几何中的波动传播等价。此结果称为菲涅耳缩放定理（FST）。按 FST，下节讨论的数值传播总在等效平行光束坐标系中进行。在此之前，还要指出球面光束传播的一个直接推论，图 2.3 也对此作了说明：物体与探测器距离增大时菲涅耳数 $F$ 减小，而发散光束配置正好相反。当 $z_(01)$ 减小时（$z_(02)$ 固定），成像区域变得越来越全息化（$F$ 减小），因为有效像素尺寸 $Delta x_"eff" = Delta x \/ M$ 的减小以平方方式进入，压过了 $z_"eff"$ 的影响。对下面将进一步讨论的对比度传递函数极小值而言，这意味着其数目随 $z_(01)$ 减小（或等价地 $M$ 增大）而增加，见图 2.3c 虚线。为用无量纲变量描绘发散光束几何，可用高斯照明强度作为衍射受限光束的模型：]

#eqn("2.41")[$ I(bold(r)) = I_0 (w_0/w(z))^2 exp(-2 dot (x^2 + y^2))/(w(z)^2), $]

#noind[其中束腰 $w_0$，$w(z) = w_0 sqrt(1 + (z \/ z_R)^2)$，瑞利长度 $z_R = w_0^2 pi \/ lambda$。接着用 $Z = z_(01) \/ z_(02) = 1 \/ M$ 参数化物体沿光轴的位置，使该逆放大率在 $1 \/ M_max = z_R \/ z_(02)$ 与 1 之间变化。相应光束横向宽度在 $w_0$ 与 $w_max = alpha z_(02)$ 之间变化，其中发散角 $alpha$ 定义数值孔径。用无量纲变量记光束宽度为 $W = w(Z) \/ w_max$，并在双对数坐标中画出 $W$ 随 $1 \/ M$ 的变化，见图 2.3c。蓝线表示光束宽度增加，橙线表示有效像素尺寸 $Delta x_"eff" = (Delta x \/ z_(02)) z_(01)$，即单个探测器像素的缩小尺寸。在无量纲变量中，该线在 $Z = 1$ 时达到 $W = Delta x \/ w_max$，并在 $Z = w_0 \/ Delta x$ 处穿过红色水平虚线。红色虚线根据有限数值孔径（N.A.）把可分辨的横向长度尺度（上方）与不可分辨的（下方）分开。]

#figfile("2.3", [a：平面波照明（平行光束）下单个点产生的全息图；b：球面波照明（锥束）下的等价情形。按菲涅耳缩放定理，两者仅相差简单的变量变换，包括几何放大率 $M$ 与有效离焦距离 $z_"eff"$。c：无量纲变量下的锥束几何，以高斯光束作为相干发散光束的例子。], width: 88%)

== 自由空间传播的数值实现

自由空间传播的数值实现并不简单，尤其必须保证啁啾函数的充分采样；详细文献见 [7, 10, 11]。实现传播主要有两种方案：第一种使用两次傅里叶变换，源平面与目的平面坐标系统相同；第二种基于单次变换，可处理尺寸和采样不同的平面。先看第一种，它基于 (2.29)：传播可设计为傅里叶空间中对波场的滤波操作，相应滤波器即近轴近似下由 (2.31) 给出的自由空间传播子 $G_k (k_x, k_y; z)$。传播子函数也可在实空间解析写出（称为脉冲响应函数），再作数值傅里叶变换。重要的是，输入场与输出场坐标系相同，且传播基于两次快速傅里叶变换（FFT）。

第二种方案可直接由 (2.33) 计算传播，只需一次傅里叶变换：既可用单次 FFT，也可用其他数值积分方法（例如用于非等距采样）。该方法适用于输入与输出像素尺寸必须变化的情形，例如覆盖衍射展宽后的探测器视场。

接着考虑第一种方法的采样判据。为正确采样自由空间传播子或倒空间啁啾，实空间采样间隔 $Delta x$ 须满足 [11]

#eqn("2.42")[$ Delta x >= (lambda z)/L, $]

#noind[其中 $L = N Delta x$ 为由 $N$ 个像素组成的视场。因此只有像素数 $N$ 很大或传播距离很短时，传播场才能无混叠采样。补救办法之一是人为增加像素数，但这会大幅降低计算速度；另一种方法是写出脉冲响应函数，即倒空间啁啾的实空间对应：]

#eqn("2.43")[$ cal(F)^(-1)[G_k (dot, dot; z)](x, y, z) = k/(i z) exp(i k (x^2 + y^2)/(2 z)). $]

#noind[相应采样判据为 [11]]

#eqn("2.44")[$ Delta x <= (lambda z)/L. $]

#noind[违反该式会导致啁啾的周期复制相互干涉。出路是用合适的窗函数限制啁啾 [7, 12]。由 (2.28) 与 [7]，平面波可发射的最大角度为]

#eqn("2.45")[$ theta_max = arcsin((Delta k_max)/k). $]

#noind[离散傅里叶变换中，香农采样定理由关系]

#eqn("2.46")[$ Delta k Delta x = (2 pi)/N $]

#noind[满足。最高可分辨空间频率对应跨越两个实空间像素的振荡，等价地]

#eqn("2.47")[$ Delta k_max = N/2 dot Delta k = N/2 (2 pi)/(Delta x N) = pi/(Delta x). $]

#noind[因此，辐射可发射且被正确采样的最大角度为]

#eqn("2.48")[$ theta_max = arcsin(lambda/(2 Delta x)). $]

#noind[可与实空间啁啾相乘的有用窗函数为 [7]]

#eqn("2.49")[$ W(theta) = cases(cos(pi/2 theta/theta_max) & "若" theta <= theta_max, 0 & "其他"). $]

#noind[最后考虑第二种传播方案的采样要求，它直接基于菲涅耳衍射积分，需要对源平面内的啁啾函数采样：]

#eqn("2.50")[$ Delta x <= (lambda z)/L. $]

#noind[实际上，若只关心目的平面内的强度，则观测啁啾无需采样。此外，可把输出场视为空间频率的函数而非探测器空间坐标的函数，而不必指定目的平面，这样便可完全省去观测啁啾。]

== 物质中的 X 射线传播

考虑自由空间传播之后，下一个挑战是理解 X 射线与物质的相互作用，并给出计算物质中静止波传播的合适近似。对于波传播，我们不关心康普顿散射等非相干非弹性过程，也不关心 X 射线光子光吸收后的级联过程 [13, 14]，只关心原子的弹性散射事件，它们集体导致衍射与折射效应。对 X 射线成像，物质主要有两种角色：光学元件，或感兴趣的样品/物体。若物体和光学元件足够薄，可忽略传播效应（亦称体效应），则传播效应可像下文那样用简单乘法描述；更一般情形须对近轴情况求解 (2.16) 或 (2.17)，这是艰巨任务，解析解只存在于很少的特殊情形（球、平板波导）。忽略只在完美晶体中才重要的原子尺度变化，可用连续介质近似把折射率写成 (2.3)，其中实值减量或色散项 $delta$ 为 [13]

#eqn("2.51")[$ delta(bold(r)) = (r_0 lambda^2)/(2 pi) rho_a (bold(r)) [Z + f'(E)], $]

#noind[其中 $rho_a$ 为原子数密度，$r_0 = 2.82 times 10^(-15)$ m 为汤姆孙散射长度，$Z$ 为原子中电子数，$f'(E)$ 为能量 $E$ 处原子形状因子修正的实部。虚部（吸收项）$beta$ 为]

#eqn("2.52")[$ beta(bold(r)) = (r_0 lambda^2)/(2 pi) rho_a (bold(r)) f''(omega), $]

#noind[其中 $f''(E)$ 为原子形状因子的虚部。注意各元素形状因子及其对光子能量 $E$ 的依赖关系已在《国际晶体学表》中列表，也可在线获取。远离吸收边时，$n(bold(r))$ 的实部只依赖总电子密度（对所有元素求和）：]

#eqn("2.53")[$ delta = (r_0 lambda^2)/(2 pi) rho(bold(r)). $]

#noind[由于汤姆孙散射长度很小导致 $delta << 1$，X 射线波段中的衍射与折射效应很弱，因此有充分空间作近似，特别是玻恩近似与雷托夫近似，[15–17] 结合 X 射线传播对此作了讨论。]

在玻恩近似一阶内，若样品足够薄，可忽略多次散射，把散射波 $psi_s (bold(r))$ 视作对一次波 $psi_0 (bold(r))$ 的小加性修正：

#eqn("2.54")[$ psi(bold(r)) = psi_0 (bold(r)) + psi_s (bold(r)). $]

#noind[对远场观察点，散射波为散射长度密度 $r_0 rho$ 的傅里叶变换，其中 $rho$ 为电子密度，$r_0$ 为汤姆孙散射长度：]

#eqn("2.55")[$ psi_s (bold(r)) prop r_0 integral dif bold(r)' rho(bold(r)') exp(i bold(q) dot bold(r)'), $]

#noind[其中 $bold(q)$ 为散射矢量。或者按雷托夫试探解，也可把解写成乘法形式：]

#eqn("2.56")[$ psi(bold(r)) = psi_0 (bold(r)) exp(phi_s (bold(r))), $]

#noind[其中 $phi_s (bold(r))$ 为散射场的复值相位，$psi_0 (bold(r))$ 仍为未受物体扰动的一次波振幅。雷托夫近似要求 $|(nabla phi_s)^2| << |tau|$，物体函数定义为 $tau(bold(r)) = k_0^2 (1 - n(bold(r)))$，其中 $k_0 = 2 pi \/ lambda$。利用格林函数 $G(bold(r)) = exp(i k r)/(4 pi r)$，可由 $tau$ 计算 $phi_s$ [17]：]

#eqn("2.57")[$ phi_s (bold(r)) = -1/psi_0 integral dif bold(r)' G(bold(r) - bold(r)') psi_0 tau(bold(r)'), $]

#noind[在频率空间得到 [17]]

#eqn("2.58")[$ tilde(phi)_s (k_x, k_y, z) = (exp[i z (sqrt(k_0^2 - k_x^2 - k_y^2) - k_0)])/(2 i sqrt(k_0^2 - k_x^2 - k_y^2)) dot tilde(tau)(k_x, k_y, sqrt(k_0^2 - k_x^2 - k_y^2) - k_0). $]

#noind[对近轴传播 $sqrt(k_0^2 - k_x^2 - k_y^2) approx k_0 (1 - (k_x^2)/(2 k_0^2) - (k_y^2)/(2 k_0^2))$，且对厚度 $Delta z$ 足够小的物体，可证明 [17]]

#eqn("2.59")[$ tilde(phi)_s (k_x, k_y, z) = 1/(2 i k_0) exp[-i lambda z/2 (k_x^2 + k_y^2)] tilde(tau)(k_x, k_y, 0). $]

#noind[上述考虑小物体厚度极限的思想非常有用，下面用更简单的方式表述。先考虑平面波 $exp(i k z)$ 在 $z = 0$ 入射到厚度为 $Delta z$ 的均匀平板，物体后的波场（出射波）可写为]

#eqn("2.60")[$ exp[i k_0 Delta z (1 - delta + i beta)] = exp(i k_0 Delta z) dot exp(-i k_0 delta Delta z) exp(-k_0 beta Delta z), $]

#noind[其中 $exp(-i k_0 delta Delta z)$ 描述相移，$exp(-k_0 beta Delta z) = exp(-mu Delta z \/ 2)$ 描述波在介质中的吸收（吸收系数 $mu$）。对非均匀介质且样品内部衍射可忽略，平板的复透射函数可由沿光程的积分表示：]

#eqn("2.61")[$ tau(x, y) = exp[-i k_0 integral_0^(Delta z) (delta(bold(r)) - i beta(bold(r))) dif z]. $]

#noind[其基本近似称为投影近似，基本假设是波场的值完全由沿未散射光束流线累积的相移与振幅变化决定，忽略了波在样品内部因衍射而扩展。因此它只在低于取决于分辨单元和光子能量 $E$ 的某样品尺寸时正确。投影近似对足够小的空间频率有效，满足]

#eqn("2.62")[$ sqrt(k_0^2 - k_x^2 - k_y^2) - k_0 << pi/(Delta T), $]

#noind[其中 $Delta T$ 表示物体厚度。穿过任意物体的传播可用一系列小投影与传播步骤处理，如同物质沿光轴排列成薄片（多层法）。关于该方法详见 [1, 18]。求解物质中传播的另一途径是下面给出的有限差分传播。有限差分传播与多层法已在 [1] 中作过比较。]

== 有限差分方程传播

下面给出近轴波动方程框架下有限差分方程（FD）传播的基本方案。近轴波动方程是抛物型偏微分方程，求解需初值与边界数据；但与亥姆霍兹方程等椭圆型方程不同，不需要封闭边界上的数据。换言之，可沿光轴从左向右传播，并期待因果性：场只由上游发生的事决定，而不由下游决定。对二维传播问题（光轴 $z$ 一维加单个横向方向 $x$，即折射率与 $y$ 无关），由 (2.19) 可把抛物波动方程写为

#eqn("2.63")[$ (partial u)/(partial z) = A (partial^2 u)/(partial x^2) + C(x, z) u, $]

#noind[其中]

#eqn("2.63b")[$ A := 1/(2 i k) quad "和" quad C(x, z) := k/(2 i) (n^2 (x, z) - 1). $]

#noind[边界条件为]

#eqn("2.64")[$ u(x, 0) = u_0 (x, 0), $]

#eqn("2.65")[$ u(x_0, z) = u_0 (x_0, z), $]

#eqn("2.66")[$ u(x_(N_x), z) = u_0 (x_(N_x), z), $]

#noind[其中 $u_0 (x, 0)$ 为初始平面内的场，$u_0 (x_0, z)$ 与 $u_0 (x_(N_x), z)$ 为沿平行于光轴、位于计算视场两侧的边界条件。计算视场横向 $x$ 方向设 $N_x + 1$ 个网格点，沿光轴设 $N_z + 1$ 个网格点。重要的是，与椭圆型偏微分方程相反，不必为 $u_0 (x, N_z + 1)$ 设值。初边值问题 (2.63)–(2.66) 可用有限差分格式数值求解 [3, 19]。关键在于更新格式（“模板”），见图 2.4b。对二维情形，Crank 与 Nicolson [20] 提出的模板沿光轴步长 $Delta z$ 与垂直光轴步长 $Delta x$ 均具有二阶精度 [21]。据此，(2.63) 用以下有限差分表达式近似 [3]：]

#eqn("2.67")[$ (partial u)/(partial z) -> (u_k^(n+1) - u_k^n)/(Delta z), $]

#eqn("2.68")[$ A (partial^2 u)/(partial x^2) -> A/2 ((u_(k-1)^n - 2 u_k^n + u_(k+1)^n)/(Delta x^2) + (u_(k-1)^(n+1) - 2 u_k^(n+1) + u_(k+1)^(n+1))/(Delta x^2)), $]

#eqn("2.69")[$ C(x, z) u -> C_k^(n + 1/2) (u_k^n + u_k^(n+1))/2, $]

#noind[其中 $u_k^n = u(x_k, z_n)$，$C_k^(n + 1/2) = C(x_k, z_(n + 1/2))$，由此得到有限差分方程 [3]：]

#eqn("2.70")[$ (u_k^(n+1) - u_k^n)/(Delta z) = A/2 ((u_(k-1)^n - 2 u_k^n + u_(k+1)^n)/(Delta x^2) + (u_(k-1)^(n+1) - 2 u_k^(n+1) + u_(k+1)^(n+1))/(Delta x^2)) + C_k^(n + 1/2)/2 (u_k^n + u_k^(n+1)). $]

#noind[再简记]

#eqn("2.71")[$ a_x := A (Delta z)/(Delta x^2), quad c_k^(n + 1/2) := C_k^(n + 1/2) (Delta z)/2, $]

#noind[则 (2.70) 可写成 $N_x - 1$ 个线性方程组成的方程组 [3]：]

#eqn("2.72")[$ bold(M)^n bold(u)^(n+1) = bold(d)^n, $]

#noind[其中]

#eqn("2.72b")[$ bold(M)^n = mat(delim: "[", 1 + a_x - c_1^(n + 1/2) & -a_x/2 & 0 & dots; -a_x/2 & 1 + a_x - c_2^(n + 1/2) & -a_x/2 & dots; dots & dots & dots & dots; 0 & dots & 1 + a_x - c_(N_x - 2)^(n + 1/2) & -a_x/2; 0 & dots & -a_x/2 & 1 + a_x - c_(N_x - 1)^(n + 1/2)), quad bold(u)^(n+1) = mat(delim: "[", u_1^(n+1); u_2^(n+1); dots; u_(N_x - 2)^(n+1); u_(N_x - 1)^(n+1)), $]

#eqn("2.72c")[$ bold(d)^n = mat(delim: "[", a_x/2 u_0^n + (1 - a_x + c_1^(n + 1/2)) u_1^n + a_x/2 u_2^n + a_x/2 u_0^(n+1); a_x/2 u_1^n + (1 - a_x + c_2^(n + 1/2)) u_2^n + a_x/2 u_3^n; dots; a_x/2 u_(N_x - 3)^n + (1 - a_x + c_(N_x - 2)^(n + 1/2)) u_(N_x - 2)^n + a_x/2 u_(N_x - 1)^n; a_x/2 u_(N_x - 2)^n + (1 - a_x + c_(N_x - 1)^(n + 1/2)) u_(N_x - 1)^n + a_x/2 u_(N_x)^n + a_x/2 u_(N_x)^(n+1)). $]

#noind[由于 $bold(d)^n$ 除 $u_0^(n+1)$ 与 $u_(N_x)^(n+1)$ 外不含 $n+1$ 层场值，而这两个值由边界条件 (2.65)、(2.66) 给定，因此可由第 $n$ 层计算第 $n+1$ 层场：求解 $N_x - 1$ 个线性方程。又因 $bold(M)^n$ 是三对角矩阵，可用 $O(N_x)$ 次运算完成 [21]。最后对所有 $N_z$ 个网格点顺序重复，数值复杂度为 $O(N_x times N_z)$。三维（2D + 1D）传播的更新格式在 [1, 22, 23] 中描述。]

#figfile("2.4", [a：体素化空间中折射率的三维分布，光轴平行于 $z$ 轴，X 射线（波矢 bold(k)）入射到样品。b：用 Crank–Nicolson 算法求解有限差分方程进行波传播；粗灰线表示边界条件/初值，彩色区域表示不同折射率区域。注意由于使用抛物波动方程，无需为 $u(x, z_(N_z + 1))$ 设置边界条件；计算 $u_k^(n+1)$ 需要 $u_k^n, u_(k-1)^n, u_(k+1)^n, u_(k-1)^(n+1), u_(k+1)^(n+1)$。], width: 86%)

= 相干成像

早期电子显微术深受电磁物镜像差限制。为克服这些困难，D. Gabor 受 L. Bragg 相干投影 X 射线显微镜设想启发，于 1948 年提出无透镜同轴全息成像，历史回顾见 [24]。Gabor 用可见光演示了无光学元件的相干成像思想 [25]：不在透镜系统中记录清晰像，而是在照相底片上记录（半透明）物体后的（近场）干涉图样。图样源于穿过物体的直射光束与物体衍射的次级波之间的干涉。用光照射（反转的）照相底片，即以底片作为物体，便得到样品的清晰像。在 Gabor 时代，这类全息重建必然采用模拟光学方式；如今，探测设备记录的全息图可数值重建。

电子显微术中的透镜问题最终得以解决，而 X 射线显微术也面临类似挑战：X 射线透镜（衍射或折射）缺乏我们习惯的可见光透镜的效率与数值孔径。与此同时，X 射线作为显微探针颇具吸引力，因为波长短，因而潜在分辨率高，穿透力强。因此，一旦同步辐射源（特别是波荡器发明后）能提供高亮度且相干性足够的辐射，Gabor 的相干无透镜成像思想便在 X 射线光学与显微术中重新兴起。相干衍射成像（CDI）在样品后阻挡一次光束，记录不与一次波或参考波干涉的衍射辐射；与此不同，X 射线全息术与 Gabor 装置直接类比，基于一次波与散射波在探测器上的干涉（见图 2.5）。

#figfile("2.5", [相干衍射成像（光学远场）与全息全场成像（光学近场）示意。a：常规晶体或非晶体样品的衍射中，测量散射到高角的强度并阻挡直射光束。b：相反，全息术利用衍射波与直射光束的干涉，使相位信息编码在强度图样中。注意两种技术需要不同探测器：(a) 更适于大数值孔径的单光子计数探测器；(b) 需要基于闪烁体的相机等高分辨探测设备。], width: 86%)

== 全场全息成像

同轴全息是一种全场成像技术，物体和探测器的许多分辨单元并行被照明，通常采用像素足够小的百万像素探测器记录散射波与一次波之间的细密干涉条纹。视场（FOV）当然可通过横向扫描进一步增大，但一次曝光即可获取大视场图像。这与基于聚焦光束扫描物体的相干技术形成对比；后者要求完全相干照明，因而受限于相应较小的视场。因此，全息成像尤其在层析成像中具有显著优势：与净计数时间相比，三个自由度的电机开销和探测器读出成为数据记录的主要时间因素；此外，时间分辨成像也更容易在并行采集而非串行采集中实现。

同轴 X 射线全息常用两种几何：（准）平行照明与（准）球面照明。第一种在同步辐射光束线上使用几乎全部未聚焦波荡器光束实现。此时发散角足够小，使物体平面与探测器平面内光束横向尺寸几乎相同，视场由物体上游的狭缝调节。该几何用于大物体的全息/层析成像，其分辨单元尺寸与探测器像素相当。

第二种为锥束照明，用于高分辨全息成像，因为通过调节焦点到物体的距离（所谓离焦距离），可改变几何放大率与视场。分辨单元尺寸为探测器像素尺寸除以几何放大率。图 2.6 以由球体集合构成的体模说明放大率与对比度演化。为数值上更方便，使用菲涅耳缩放定理在等效平行光束装置中计算对比度。

#figfile("2.6", [a：全息全场成像的锥束装置，物体被发散波前照明。b：把样品置于不同离焦位置，会在记录的全息图中产生空间频率的振荡对比度。c–e：几何放大率效应的示意：把样品靠近焦点（c）会提高放大率，并在把 CTF 画成空间频率函数时增加对比度振荡次数（b 中深蓝曲线）；把样品靠近探测器（d–e）则降低放大率并减少对比度振荡次数（b 中浅蓝和青色曲线）。], width: 86%)

== X 射线全息图中的对比度

如上所述，光与物质的弹性相互作用可用复折射率描述，这里重写为

#eqn("2.73")[$ n(lambda) = 1 - delta(lambda) + i beta(lambda), $]

#noind[以强调其对波长的依赖。对前向散射辐射并远离吸收边，$delta$ 正比于样品电子密度 $rho$ [13]：]

#eqn("2.74")[$ delta(lambda) = (r_0)/(2 pi) lambda^2 rho, $]

#noind[其中 $r_0$ 为经典电子半径。在这一（通常成立的）近似下，$delta$ 随波长二次变化，与样品化学计量无关；相反，折射率虚部 $beta(lambda)$ 强烈依赖元素组成，并在吸收边处呈现大得多的跳变不连续。对硬 X 射线和软物质、生物物质等低 $Z$ 材料，$delta(lambda)$ 比 $beta(lambda)$ 大至多三个数量级。因此全息图中由相移引起的干涉对比度常压过吸收对比度。通过相位对比增强射线成像，可使弱吸收成分的精细细节变得可探测，而在经典吸收型 X 射线射线成像中它们本来不可见。考察单色平面波（波长 $lambda$）穿过沿 $z$ 均匀、厚度为 $Delta T$ 的物体，即可看出物体对紧邻其后的所谓出射波 $psi_lambda (x, y)$ 相位的影响：]

#eqn("2.75")[$ psi_lambda (x, y) = exp[-i k delta(lambda, x, y) Delta T] dot exp[-1/2 mu(lambda, x, y) Delta T], $]

#noind[其中 $k = 2 pi \/ lambda$，$mu(lambda, x, y)$ 为吸收系数，$mu = 2 k beta$。忽略吸收并用 (2.74) 替换 $delta$，得]

#eqn("2.76")[$ psi_lambda (x, y) approx exp[-i r_0 lambda rho(x, y) Delta T]. $]

#noind[相位恢复技术旨在从测量强度分布中恢复出射平面相位]

#eqn("2.77")[$ phi(x, y, lambda) = -r_0 lambda rho(x, y) Delta T. $]

#noind[由 (2.77) 可见，若物体沿 $z$ 均匀，出射平面相位正比于局部电子密度。更一般地，对非均匀（薄）物体，相位正比于投影电子密度 $integral rho(x, y, z) dif z$。$phi(x, y)$ 的横向分布随后在物体后产生衍射；随着波传播，相位信息转化为强度图样。]

不同长度尺度（空间频率）特征的相对对比度会随物体与探测器间自由空间传播距离（更一般地，随菲涅耳数）发生特征性变化。这种对比度演化可通过考察全息图的傅里叶变换来分析。结果发现对比度是空间频率的振荡函数。对光学弱物体（相位变化弱且吸收小），可证明在傅里叶空间中强度是物体相位图与吸收图的线性组合 [26–29]：

#eqn("2.78")[$ cal(F)[I(x, y, z)/I_0 - 1] = 2 sin((z lambda)/(4 pi)(k_x^2 + k_y^2)) cal(F)[phi(x, y, lambda)] + cos((z lambda)/(4 pi)(k_x^2 + k_y^2)) cal(F)[mu(x, y, lambda)], $]

#noind[其中 $z$ 为样品到探测器距离，$k = 2 pi nu$ 为物体平面内的角空间频率。为得到这一线性关系，信号已对入射平面归一化并减去 1。若忽略照明波的衍射，该式可推广到非均匀照明场 $I_0 -> I(x, y, 0)$，关于空光束校正的讨论见 [30, 31]。式 (2.78) 的结构提示可定义描述对比度演化的线性滤波函数。对弱相位物体（相位变化弱、吸收可忽略），对比度传递函数（CTF）可定义为]

#eqn("2.79")[$ cal(F)[I(x, y, z)/I(x, y, 0) - 1] = "CTF"_p (nu_x, nu_y, F) dot cal(F)[phi(x, y, lambda)], $]

#noind[其中 $cal(F)[phi(x, y, lambda)]$ 为物体函数的傅里叶变换，且]

#eqn("2.80")[$ "CTF"_p (nu_x, nu_y, F) = 2 sin(pi/F sqrt(nu_x^2 + nu_y^2)). $]

#noind[若每个像素内相位与吸收成比例（单一材料物体），可推广为 [26, 28, 29]]

#eqn("2.81")[$ "CTF"(nu_x, nu_y, F) = 2 [sin(pi/F sqrt(nu_x^2 + nu_y^2)) + beta/delta cos(pi/F sqrt(nu_x^2 + nu_y^2))]. $]

#noind[一旦吸收变得重要，余弦项便不可忽略，并带有 $beta \/ delta$ 比例因子，即样品能量相关吸收与相移性质之比 [28, 29]。注意空间频率 $(nu_x, nu_y)$ 现以自然无量纲单位表示，$nu = k a \/ (2 pi)$，$a$ 为像素尺寸，从而突出了对菲涅耳数 $F = a^2 \/ (lambda z)$ 的依赖。倒空间中离散采样点间距为 $Delta nu = 1 \/ N$，$N$ 为水平或垂直方向像素数。图 2.6 给出说明：a 为锥束几何下不同距离与放大率模拟的全息图；b 为三个指示位置（或等价地三个 $F$）对应的相位 $"CTF"_p$（仅 CTF 的正弦部分）；c–e 为三个物体位置的全息图。菲涅耳数大时，图像对比度由边缘主导（边缘增强）。例如，b 中青色曲线在高空间频率最大，因此 e 中边缘相对区域被增强。把样品靠近源时（b 中浅蓝和深蓝曲线，c–d 全息图），在比 e 更低的空间频率处即出现振荡对比度。]

= 全息区域中的相位问题求解

考虑图 2.6 所示的全息强度分布。如果探测器能直接测量相位与振幅，便可对复波场作数值反向传播，得到物体出射平面的波场，其中相位代表投影电子密度的清晰图像。但测量相位当然完全不可能，因为硬 X 射线的频率约为 $10^(18)$ Hz。不过探测平面内的强度图样与出射平面内的相位直接相关。遗憾的是，相应方程组太大，无法直接求解，其规模等于像素数；此外一次波与散射波的干涉以及散射波自身的自干涉使方程非线性；最后，给定单幅探测器图像时方程组欠定，因为出射平面内振幅和相位图包含的未知数是探测平面内可用（实值）强度图的两倍。因此全息成像的首要问题在于设计实验，使测量数据充分，即实现唯一性。可通过改变菲涅耳数生成多幅数据多样性足够的探测器图像，但实践中更常见的是第二种策略：当能提出足够约束限制解时，减少未知数。例如，可在已知支撑外令相位图为零（支撑约束），或在物体吸收可忽略时假设振幅处处为 1（纯相位对比约束），或最后在物体近似具有相同化学计量、使相位与吸收耦合时（单一材料约束），相位问题就变得可控。

一旦满足数据充分与约束这一首要问题，第二个问题是解码全息图并恢复相位图，即把相位问题作为逆问题求解。相位恢复过程需要关于成像模型（即基于波动方程的正问题）的知识，包括所有实验参数，也需要基于物体性质可提出的约束。下面介绍两种基本相位恢复方法：确定性单步法与利用交替投影到约束集的迭代算法。

== 单步相位恢复

单步确定性重建技术在一定近似下反演全息成像过程。一个例子是基于 (2.81) 中对比度传递函数（CTF）的相位恢复。当全息图的傅里叶变换可表示为物体函数与振荡 CTF 之积

#eqn("2.82")[$ cal(F)[I(dot, dot, z)/I(dot, dot, 0) - 1](nu_x, nu_y, z) = "CTF"(nu_x, nu_y, F) dot cal(F)[phi(dot, dot, lambda)](nu_x, nu_y, lambda), $]

#noind[一个简单的试探是把傅里叶变换后的强度除以解析确定的 CTF [28]：]

#eqn("2.83")[$ phi(x, y, lambda) = cal(F)^(-1)[(cal(F)[I(dot, dot, z)/I(dot, dot, 0) - 1])/("CTF"(dot, dot, F))](x, y, lambda). $]

#noind[这种分离首先要求满足以下三个约束之一：纯相位对比、纯振幅对比或单一材料（耦合对比）。其次，CTF 的解析表达式只有在对样品光学性质线性化后才可能得到。注意导出 CTF 时最初的弱相移假设后来被放宽为弱变化相位 [27]。而且即便假设成立，正确实现基于 CTF 的相位恢复也需要正则化，以补偿 CTF 的零点 [26, 28, 29]。关于 CTF 形式实现及其推广到多距离的详细描述见 [32]。]

== 迭代相位恢复

解析单步重建技术快速，但有代价：如上所述，它们需要非常严格的假设或近似。迭代方法可显著扩展相位恢复的适用范围，虽计算量大，却兼容更广泛的约束，并适用于物体更一般的 X 射线光学性质。迭代算法在物平面与探测平面之间循环，交替施加物体约束以及解须满足测量数据的约束。下面介绍一些最常见的约束。

与测量数据的相容性由所谓模值约束保证：相位问题的解必须满足全息图测得的强度分布 $I(x, y)$。为此修改波场 $psi(x, y)$，使

#eqn("2.84")[$ [cal(P)_M psi](x, y) := [cal(D)_(-z) hat(psi)](x, y), quad hat(psi)(hat(x), hat(y)) = ([cal(D)_z psi](hat(x), hat(y)))/(|[cal(D)_z psi](hat(x), hat(y))|) dot sqrt(I(hat(x), hat(y))). $]

#noind[注意为了仅用投影表述相位恢复并把所有约束平等对待，物与探测器之间（及反向）的菲涅耳传播 $cal(D)_z$ 被并入投影算子。接下来至少需要第二个约束，特别是在物平面（更准确地说是出射平面）。一个非常一般的约束是范围约束：把物体后的模值严格设为 1（对入射强度归一化后），即假设物体为纯相位对比。更一般地，只要求振幅小于 1（从而固定振幅范围）。这是合理的，因为在紧邻物体之后尚未演化出干涉效应，波场振幅只能小于（物体吸收成分）或等于（透明成分）1：]

#eqn("2.85")[$ [cal(P)_A psi](x, y) := cases(1 & "若" |psi(x, y)| > 1, psi(x, y) & "其他"). $]

#noind[但需谨慎：应用范围约束要求用独立测量的空光束强度对强度归一化，而不仅用平均强度归一化。]

另一个直接但并非总适用的约束是支撑约束：重建样品只允许占据视场的有限部分 $D$：

#eqn("2.86")[$ [cal(P)_S psi](x, y) := cases(psi(x, y) & "若" (x, y) in D, 0\/1 & "其他（傅里叶/菲涅耳成像）"). $]

#noind[在相位恢复中该约束非常强大，例如有助于恢复对应 CTF 零点的空间频率 [33]，但遗憾的是不适用于扩展样品。]

紧支撑可视为稀疏性的特例。显然，若支撑很小，非零密度像素是稀疏的。更一般地，物体可依多种方式稀疏，即物体或其投影可由远少于像素（体素）数的独立值描述。稀疏约束要求图像在某种意义上稀疏，但不过分严格或具体。对 X 射线全息，施加稀疏性的合适方式是剪切波约束 [34]。剪切波是变形（缩放、平移与剪切）的小波型基函数 [35, 36]，特别适于表示所谓卡通类图像（紧支撑且二阶连续可微函数）[37–39]。因此，若物体透射函数的振幅与相位可归类为卡通类，则可用剪切波线性组合进行稀疏表示，并把该信息用作相位恢复的额外约束 [34]。不过剪切波约束的适用性不限于卡通类物体；在这种情况下所需剪切波集合小得多，因而约束可表述得更“严格”，对相位恢复更强大。

若无法为物体提出合理约束（即物体扩展、相位与振幅非耦合变化且不稀疏），则必须采集额外数据作为相位恢复输入。一种方法是通过物体或探测器的平移（纵向或横向）连续采集图像；对这种多测量作交替投影的各种更新方案称为多模值投影（mmp）[30, 40, 41]。在 mmp 中，照明（探针）必须完美或事先已知，例如通过在不同探测器位置采集完整 mmp 序列 [40]，这往往难以做到。

合适的替代办法是通过平移物体生成多测量，再在后续强制物体与探针可分离，从而使用叠层成像算法进行相位恢复。这种所谓可分离性约束可同时恢复物体与探针相位，从而考虑照明固有像差与样品调制相互干扰导致的图像质量与分辨率下降 [30, 31]。可分离性约束是所有叠层成像算法的关键 [42–44]，在 X 射线全息中以多种不同方式引入：要么使用波前散射器加横向平移 [45]，要么使用纵向平移 [46]，要么结合横向与纵向平移 [47]。最后一种对探针性质限制最少，详细比较与讨论另见 [48]。

图 2.7 给出迭代相位恢复算法示意。它由交替投影与反射到满足两个或更多约束的函数集合组成，最终目标是解码全息强度，揭示正比于样品电子密度分布的解。具体重建算法的更新方案（图 2.7 第 6 步）对收敛性有显著影响。下面简要介绍三种常见更新技术。

最古老的此类方案称为 Gerchberg–Saxton 型（GS）算法 [49]，由交替投影到满足 (2.84) 中模值或范围约束的函数集合组成。在两个不同离焦位置记录的全息图 $M_1 (x, y)$ 与 $M_2 (x, y)$ 提供所需数据；但单次测量也可能足够，例如纯相位对比情形。完整算法可写为

#eqn("2.87")[$ psi^(n+1)(x, y) = (cal(P)_(M_1) cal(P)_(M_2) psi^n)(x, y). $]

#noind[一旦找到不动点解 $psi^(n+1)(x, y) = psi^n (x, y)$，交替投影便停止。对纯相位物体，物域范围约束用 (2.85) 替换。可以证明 GS 算法对应局部优化，因而高度依赖初始猜测。基于两次投影迭代应用的非常相似算法是误差缩减算法，它交替施加模值（测量）约束与支撑约束。]

为避免停滞在局部极小值，可提出具有非局部搜索性质的一般更新格式。第一个例子是混合输入输出（HIO）算法，最初为远场相干衍射成像及有限支撑物体提出 [50]。其主要思想是把更新表述为上一次迭代波场（输入）与经测量投影并施加支撑约束后所得波场（输出）的线性组合，由参数 $beta in [0, 1]$ 控制，逐渐把 $D$ 外波场拉向零：

#eqn("2.88")[$ psi^(n+1)(x, y) = cases((cal(P)_M psi^n)(x, y) & "若" (x, y) in D, psi^n (x, y) - beta (cal(P)_M psi^n)(x, y) & "其他"). $]

#noind[因此 $psi^(n+1)(x, y)$ 既不完全满足模值约束，也不完全满足支撑约束，却能克服停滞，最终找到同时与支撑和范围约束相容的解。经典 HIO 算法针对远场成像（传播波场由傅里叶变换计算）设计；改进的 HIO 算法则针对全场全息 [33]，与原版的区别是用菲涅耳近场传播子替代傅里叶变换，并对支撑外波场的相位和振幅同时施加支撑约束 [33]，把振幅拉向 1、相位拉向 0。]

松弛平均交替反射（RAAR）算法 [51] 结合投影 $cal(P)$ 与反射 $cal(R) = 2 cal(P) - 1$，设计为

#eqn("2.89")[$ psi^(n+1)(x, y) = [lambda_n/2 (cal(R)_O cal(R)_M + "Id") + (1 - lambda_n) cal(P)_M] psi^n (x, y). $]

#noind[参数 $lambda_n$ 为松弛参数。与上文一样，下标 $M$ 指对能复现测量强度的函数集合作投影/反射，下标 $O$ 表示满足物域约束的操作；这些约束可以是范围约束、稀疏/剪切波约束、可分离性约束或支撑约束。关于该算法详见第 6 章与第 23 章。]

图 2.8 给出三种不同相位恢复方法应用于 a 中模拟全息强度的结果。b 中体模由体积内半径 50–200 nm、不同材料（Al、$"Al"_2"O"_3$、Ca）的球体组成。入射照明模拟为光子能量 7 keV 的平面波。球体并非单一材料，违反了导出单步 CTF 相位恢复 (2.79) 所需的假设；因此 d 中重建在某些区域显得模糊（吸收与相移分量 $beta$、$delta$ 被设为给定材料的平均值）。迭代改进 HIO（e）与 RAAR 算法能更清晰、更少模糊地揭示投影相位特征。实验数据中迭代与解析相位恢复的详细比较见 [52]。

#figfile("2.7", [迭代相位恢复示意：初始猜测的离开感兴趣物体的波场 $psi$（1）被强制满足紧邻样品后的约束（2），须满足波动方程（3 和 5），须匹配测得强度（4），随后更新形成新的猜测场 $psi$（6）。], width: 86%)

#figfile("2.8", [a：由多材料球体样品模拟的全息强度。b：样品真实投影相位。c：穿过体模及 d–f 重建结果的线剖面。d：基于 CTF 的单步技术重建相位。e：改进混合输入输出（mHIO）算法的相位恢复结果。f：松弛平均交替反射（RAAR）算法的相位恢复结果。], width: 88%)

= 从二维到三维：层析与相位恢复

用相位恢复技术反演全息强度分布，可得到正比于投影折射率变化（或只考虑实部时，正比于投影电子密度）的二维图像。但对三维物体 $f(x, y, z)$，还希望得到由折射率 $n(bold(r))$ 给出的三维结构。为此须在不同角度下记录样品的大量投影，见图 2.9a。图 2.9b 中沿角度 $theta$ 的直线 $s$ 的投影灰度值对应

#eqn("2.90")[$ cal(R)[f(bold(r))](s) := integral f(bold(r)) delta_"Dirac" (bold(r) dot bold(n)_theta - s) dif^2 x, $]

#noind[其中 $bold(r)$ 是三维体积中二维超平面内的矢量，$delta_"Dirac"$ 为狄拉克 $delta$ 分布，$bold(n)_theta$ 为沿 $s$ 方向的单位长矢量。算子 $cal(R)[f(bold(r))](s)$ 称为 Radon 变换，它给出样品到直线 $s$ 的一维投影。图 2.9b 说明 (2.90) 的离散版本（积分替换为求和）：图中显示穿过样品 $f$（灰色阴影区域）的选定切片（$x y$ 平面）的俯视图。算子 $cal(R)[f(bold(r))](s)$ 计算穿过物体的线积分：当标量积 $bold(r) dot bold(n)_theta$ 等于某确定值 $s$（此处为 $s_a$ 和 $s_b$），对应 $bold(r)$（此处以 $a_n, a_(n+m), b_n, b_(n+m)$ 表示）投影到 $bold(n)_theta$ 上时，物体值 $f(bold(r))$ 便贡献到探测器特定 bin 中的投影灰度值（此处为 $s_a$ 和 $s_b$ 处灰度值）。]

反演 Radon 变换（即由一组投影重建 $f(bold(r))$）有多种技术。最流行且广泛使用的是所谓滤波反投影法，其基本要素是用斜坡滤波器对投影数据作傅里叶滤波，再沿等于 Radon 变换线积分路径的直线反投影或涂抹滤波后的投影值。层析成像的深入文献见 [14, 53, 54]。最后，图 2.9c 概括三维全息 X 射线成像（全息层析）的基本步骤：小样品在（部分）相干光束中旋转（见图 2.6a），对每个角度记录一幅全息强度分布；每幅全息图都需经合适的相位恢复技术处理，得到正比于物体投影电子密度的图像；最后由所有投影汇集的信息计算三维物体。

另一种方法把相位恢复与层析重建结合起来。与其先对所有投影作相位恢复，第二步再作逆 Radon 变换（例如滤波反投影），不如把两步迭代交织：迭代重投影相位恢复（IRP）[55]。这样在整个过程中始终存在完整三维物体的迭代近似，从而保证所有投影的层析一致性。人们发现这有助于相位恢复，实际上充当了自身的一种约束。

由于 IRP 计算量很大，又有人提出同时进行层析重建与基于 CTF 的相位恢复，同样把先前顺序进行的两个操作耦合起来 [56]。它依赖对整个三维物体透射函数（传播物体）的传播，并要求对物体光学性质线性化。若该近似成立，平行传播整个三维物体的概念对全息层析极其有用，下面按 [56] 简要介绍。

考虑沿光轴 $z$ 入射到三维物体的平面波 $psi_0$，物体由折射率空间分布 $n(bold(r))$ 参数化。若投影近似成立，出射波 $psi(x, y, z = 0)$ 由折射率向垂直光轴平面的投影决定，可用 Radon 算子 $cal(R)(n - 1) := integral (n - 1) dif z$ 写为

#eqn("2.91")[$ psi(x, y, z = 0) = psi_0 (x, y) exp[i k_0 cal(R)(n - 1)] approx psi_0 (x, y) [1 + i k_0 cal(R)(n - 1)], $]

#noind[其中用光学弱物体近似 $|k_0 cal(R)(n - 1)| << 1$ 对指数函数线性化。按第 2.1.2 节角谱方法，到距离 $z$ 探测平面的自由空间传播（使用传播子 $cal(P)_z$）可写为]

#eqn("2.92")[$ psi(x, y, z) = cal(F)_(2d)^(-1) cal(P)_z cal(F)_(2d) psi(dot, dot, 0) approx psi_0 (x, y) exp[i k_0 z] + i k_0 psi_0 (x, y) [cal(F)_(2d)^(-1) cal(P)_(2d)(dot, dot, z) cal(F)_(2d) cal(R)(n - 1)](x, y), $]

#noind[其中径向对称自由空间传播子函数 $cal(P)_(2d)(k_x, k_y, z) := exp(i z [k_0^2 - k_x^2 - k_y^2]^(1\/2))$（傅里叶空间坐标 $k_x, k_y$，波数 $k_0 = 2 pi \/ lambda$），后接二维傅里叶反变换 $cal(F)_(2d)^(-1)$。接着考虑物体投影（例如沿 $z$）的二维傅里叶变换，可改写为]

#eqn("2.93")[$ cal(F)_(2d)[cal(R)(n - 1)] = integral_(-oo)^oo integral (n - 1) dif z dot exp[-i(k_x x + k_y y)] dif x dif y = [cal(F)_(3d)(n - 1)]_(k_z = 0). $]

#noind[由 (2.93) 可推断，物体（由 $n - 1$ 给出）三维傅里叶变换的中心切片等于垂直于该切片的投影的二维傅里叶变换。这是层析成像中的重要几何关系，称为傅里叶切片定理。这里用它证明投影与传播 $cal(D)$ 的次序可以交换 [56]。考虑投影 $cal(R)(n - 1)$ 的二维传播 $cal(D)_(2d)$ [56]：]

#eqn("2.94")[$
  cal(D)_(2d) cal(R)(n - 1) = cal(F)_(2d)^(-1) {cal(P)_(2d) dot cal(F)_(2d)[cal(R)(n(x, y, z) - 1)]} = cal(F)_(2d)^(-1) {cal(P)_(2d) dot [cal(F)_(3d)(n - 1)]_(k_z = 0)} \
  = cal(F)_(2d)^(-1) {cal(P)_(3d) dot cal(F)_(3d)[n - 1] dot delta_"Dirac"(k_z)} = cal(F)_(2d)^(-1) [cal(P)_(3d) dot cal(F)_(3d)(n - 1)]_(k_z = 0) \
  = cal(F)_(2d)^(-1) cal(F)_(2d) cal(R)[cal(F)_(3d)^(-1)(cal(P)_(3d) dot cal(F)_(3d)(n - 1))] = cal(R)[cal(D)_(3d)(n - 1)].
$]

#noind[其中 $cal(P)_(3d) = exp[i Delta sqrt(k_0^2 - k_x^2 - k_y^2 - k_z^2)]$ 为三维传播子函数。如 [56] 所述，该结果是进行 CTF 近似以及直接在三维中（即与层析重建同时）快速迭代相位恢复的起点。几次迭代之内便可强制满足层析一致性，并作为相位恢复的约束。]

#figfile("2.9", [从二维到三维：a：样品（由球体组成）在不同角度下记录投影，可通过旋转样品或探测器实现。b：(2.90) 示意：delta 分布与标量积 $bold(r) dot bold(n)_theta$ 结合，选出沿 $bold(n)_theta$ 方向分量为 $s$ 的点；这些点位于以角度 $theta$ 指向探测器的直线上，沿这些直线对 $f$（阴影区）求和的值由探测器记录。注意 b 给出垂直于旋转轴的三维物体单个平面/切片，清晰起见见 c 最右侧草图。c：全息 X 射线显微术用于高分辨层析：在不同角度采集全息强度分布，每幅单投影经相位恢复算法处理，重建相位用于反演 Radon 变换，即三维层析重建。], width: 88%)

#block(width: 100%, above: 1em, below: 0.5em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  #set text(size: 9.1pt, fill: luma(55))
  *致谢*　感谢课题组现任与前任成员提供的洞见与讨论，特别是 Lars Melchior、Aike Ruhlandt 和 Johannes Hagemann，他们分别在有限差分传播（L.M.）、数值自由空间传播子与三维传播（A.R.）以及全息相位恢复迭代方法（J.H.）方面取得进展。也感谢与数学同事 Russell Luke、Thorsten Hohage、Carolin Homann、Gerlind Plonka-Hoch、Stefan Look 和 Simon Maretzke 的有益交流。
]

#refhead()
#refs-list(
  [1. Melchior, L., Salditt, T.: Finite difference methods for stationary and time-dependent X-ray propagation. Opt. Express *25*, 32090–32109 (2017)],
  [2. Bergemann, C., Keymeulen, H., van der Veen, J.F.: Focusing x-ray beams to nanometer dimensions. Phys. Rev. Lett. *91*(20), 204801 (2003)],
  [3. Fuhse, C., Salditt, T.: Finite-difference field calculations for one-dimensionally confined X-ray waveguides. Phys. B *357*(1–2), 57–60 (2005)],
  [4. Kopylov, Y.V., Popov, A.V., Vinogradov, A.V.: Application of the parabolic wave equation to X-ray diffraction optics. Opt. Commun. *118*(5–6), 619–636 (1995)],
  [5. Husakou, A.: Nonlinear phenomena of ultrabroadband radiation in photonic crystal fibers and hollow waveguides. Ph.D. thesis, Freie Universität Berlin (2002)],
  [6. Paganin, D.M.: Coherent X-ray Optics. Oxford University, New York (2006)],
  [7. Ruhlandt, A.: Time-resolved x-ray phase-contrast tomography. Ph.D. thesis, Universität Göttingen (2018)],
  [8. Bartels, M., Krenkel, M., Haber, J., Wilke, R.N., Salditt, T.: X-ray holographic imaging of hydrated biological cells in solution. Phys. Rev. Lett. *114*, 048103 (2015)],
  [9. Döring, F., Robisch, A.L., Eberl, C., Osterhoff, M., Ruhlandt, A., Liese, T., Schlenkrich, F., Hoffmann, S., Bartels, M., Salditt, T., Krebs, H.U.: Sub-5 nm hard x-ray point focusing by a combined Kirkpatrick-Baez mirror and multilayer zone plate. Opt. Express *21*(16), 19311–19323 (2013)],
  [10. Voelz, D.G.: Computational Fourier Optics: A MATLAB Tutorial (SPIE Tutorial Texts Vol. TT89). SPIE press (2011)],
  [11. Voelz, D.G., Roggemann, M.C.: Digital simulation of scalar optical diffraction: revisiting chirp function sampling criteria and consequences. Appl. Opt. *48*(32), 6132–6142 (2009)],
  [12. Matsushima, K., Shimobaba, T.: Band-limited angular spectrum method for numerical simulation of free-space propagation in far and near fields. Opt. Express *17*(22), 19662–19673 (2009)],
  [13. Als-Nielsen, J., McMorrow, D.: Elements of Modern X-ray Physics, 2nd edn. Wiley (2011)],
  [14. Salditt, T., Aspelmeier, T., Aeffner, S.: Biomedical Imaging: Principles of Radiography, Tomography and Medical Physics. Walter de Gruyter GmbH & Co KG (2017)],
  [15. Davis, T.J.: Dynamical X-ray diffraction from imperfect crystals: a solution based on the Fokker-Planck equation. Acta Crystallogr. Sec. A *50*(2), 224–231 (1994)],
  [16. Gureyev, T.E., Davis, T.J., Pogany, A., Mayo, S.C., Wilkins, S.W.: Optical phase retrieval by use of first Born- and Rytov-type approximations. Appl. Opt. *43*(12), 2418–2430 (2004)],
  [17. Sung, Y., Barbastathis, G.: Rytov approximation for x-ray phase imaging. Opt. Express *21*(3), 2674–2682 (2013)],
  [18. Li, K., Wojcik, M., Jacobsen, C.: Multislice does it all-calculating the performance of nanofocusing x-ray optics. Opt. Express *25*(3), 1831–1846 (2017)],
  [19. Scarmozzino, R., Osgood, R.M.J.: Comparison of finite-difference and Fourier-transform solutions of the parabolic wave equation with emphasis on integrated-optics applications. J. Opt. Soc. Am. A *8*(5), 724–731 (1991)],
  [20. Crank, J., Nicolson, P.: A practical method for numerical evaluation of solutions of partial differential equations of the heat-conduction type. Proc. Camb. Philos. Soc. *43*, 55–67 (1947)],
  [21. Thomas, J.W.: Numerical Partial Differential Equations: Finite Difference Methods, vol. 22. Springer Science & Business Media (2013)],
  [22. Fuhse, C.: X-ray waveguides and waveguide-based lensless imaging. Ph.D. thesis (2006)],
  [23. Fuhse, C., Salditt, T.: Finite-difference field calculations for two-dimensionally confined x-ray waveguides. Appl. Opt. *45*(19), 4603–4608 (2006)],
  [24. Spence, J.C.: Lawrence Bragg, microdiffraction and X-ray lasers. Acta Crystallogr. Sect. A Found. Crystallogr. *69*(1), 25–33 (2013)],
  [25. Gabor, D.: A new microscopic principle. Nature *161*, 777–778 (1948)],
  [26. Cloetens, P., Ludwig, W., Baruchel, J., Guigay, J.P., Pernot-Rejmankova, P., Salome-Pateyron, M., Schlenker, M., Buffiere, J.Y., Maire, E., Peix, G.: Hard x-ray phase imaging using simple propagation of a coherent synchrotron radiation beam. J. Phys. D *32*(10A), A145–A151 (1999)],
  [27. Guigay, J.P.: Fourier transform analysis of Fresnel diffraction patterns and in-line holograms. Optik *49*(1), 121–125 (1977)],
  [28. Turner, L.D., Dhal, B.B., Hayes, J.P., Mancuso, A.P., Nugent, K.A., Paterson, D., Scholten, R.E., Tran, C.Q., Peele, A.G.: X-ray phase imaging: demonstration of extended conditions for homogeneous objects. Opt. Express *12*(13), 2960–2965 (2004)],
  [29. Zabler, S., Cloetens, P., Guigay, J.P., Baruchel, J., Schlenker, M.: Optimization of phase contrast imaging using hard x rays. Rev. Sci. Instrum. *76*(7), 073705 (2005)],
  [30. Hagemann, J., Robisch, A.-L., Luke, D.R., Homann, C., Hohage, T., Cloetens, P., Suhonen, H., Salditt, T.: Reconstruction of wave front and object for inline holography from a set of detection planes. Opt. Express *22*(10), 11552–11569 (2014)],
  [31. Homann, C., Hohage, T., Hagemann, J., Robisch, A.-L., Salditt, T.: Validity of the empty-beam correction in near-field imaging. Phys. Rev. A *91*, 013821 (2015)],
  [32. Krenkel, M.: Cone-beam x-ray phase-contrast tomography for the observation of single cells in whole organs. Ph.D. thesis, Universität Göttingen (2015)],
  [33. Giewekemeyer, K., Krüger, S.P., Kalbfleisch, S., Bartels, M., Beta, C., Salditt, T.: X-ray propagation microscopy of biological cells using waveguides as a quasipoint source. Phys. Rev. A *83*(2), 023804 (2011)],
  [34. Loock, S., Plonka, G.: Phase retrieval for Fresnel measurements using a shearlet sparsity constraint. Inverse Probl. *30*(5), 055005 (2014)],
  [35. Guo, K., Kutyniok, G., Labate, D.: Sparse multidimensional representations using anisotropic dilation and shear operators. In: Chen, G., Lai, M. (eds.) Wavelets and Splines. Nashboro Press, pp. 189–201 (2006)],
  [36. Labate, D., Lim, W.Q., Kutyniok, G., Weiss, G.: Sparse multidimensional representation using shearlets. In: Papadakis, M., Laine, A.F., Unser M.A. (eds.) Wavelets XI, Proceedings of the SPIE, vol. 5914, pp. 254–262 (2005)],
  [37. Donoho, D.L.: Sparse components of images and optimal atomic decomposition. Constr. Approx. *17*, 353–382 (2001)],
  [38. Kutyniok, G., Labate, D. (eds.): Shearlets: Multiscale Analysis for Multivariate Data. Birkhäuser (2012)],
  [39. Pein, A., Loock, S., Plonka, G., Salditt, T.: Using sparsity information for iterative phase retrieval in x-ray propagation imaging. Opt. Express *24*(8), 8332–8343 (2016)],
  [40. Hagemann, J., Robisch, A.-L., Osterhoff, M., Salditt, T.: Probe reconstruction for holographic X-ray imaging. J. Synchrotron Rad. *24*(2), 498–505 (2017)],
  [41. Hagemann, J., Salditt, T.: Divide and update: towards single-shot object and probe retrieval for near-field holography. Opt. Express *25*(18), 20953–20968 (2017)],
  [42. Guizar-Sicairos, M., Fienup, J.R.: Phase retrieval with transverse translation diversity: a nonlinear optimization approach. Opt. Express *16*(10), 7264–7278 (2008)],
  [43. Maiden, A.M., Rodenburg, J.M.: An improved ptychographical phase retrieval algorithm for diffractive imaging. Ultramicroscopy *109*(10), 1256–1262 (2009)],
  [44. Thibault, P., Dierolf, M., Menzel, A., Bunk, O., David, C., Pfeiffer, F.: High-resolution scanning x-ray diffraction microscopy. Science *321*(5887), 379–382 (2008)],
  [45. Stockmar, M., Cloetens, P., Zanette, I., Enders, B., Dierolf, M., Pfeiffer, F., Thibault, P.: Near-field ptychography: phase retrieval for inline holography using a structured illumination. Sci. Rep. *3*, 1927 (2013)],
  [46. Robisch, A.-L., Salditt, T.: Phase retrieval for object and probe using a series of defocus near-field images. Opt. Express *21*(20), 23345–23357 (2013)],
  [47. Robisch, A.-L., Kröger, K., Rack, A., Salditt, T.: Near-field ptychography using lateral and longitudinal shifts. New J. Phys. *17*(7), 073033 (2015)],
  [48. Robisch, A.-L.: Phase retrieval for object and probe in the optical near-field. Ph.D. thesis, Universität Göttingen (2016)],
  [49. Gerchberg, R.W., Saxton, W.O.: A practical algorithm for the determination of phase from image and diffraction plane pictures. Optik *35*(2), 237–246 (1972)],
  [50. Fienup, J.R.: Reconstruction of an object from the modulus of its Fourier transform. Opt. Lett. *3*(1), 27–29 (1978)],
  [51. Luke, D.R.: Relaxed averaged alternating reflections for diffraction imaging. Inverse Probl. *21*(1), 37 (2005)],
  [52. Krenkel, M., Toepperwien, M., Alves, F., Salditt, T.: Three-dimensional single-cell imaging with X-ray waveguides in the holographic regime. Acta Crystallogr. Sec. A *73*(4), 282–292 (2017)],
  [53. Buzug, T.: Computed Tomography: From Photon Statistics to Modern Cone-Beam CT. Springer (2008)],
  [54. Natterer, F.: The Mathematics of Computerized Tomography. Classics in Applied Mathematics. Society for Industrial and Applied Mathematics (2001)],
  [55. Ruhlandt, A., Krenkel, M., Bartels, M., Salditt, T.: Three-dimensional phase retrieval in propagation-based phase-contrast imaging. Phys. Rev. A *89*, 033847 (2014)],
  [56. Ruhlandt, A., Salditt, T.: Three-dimensional propagation in near-field tomographic X-ray phase retrieval. Acta Crystallogr. Sec. A *72*(2), 215–221 (2016)],
)
]
