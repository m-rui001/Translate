#import "../template.typ": *
#chapter(14, "X 射线相位对比成像中的约束重建：唯一性、稳定性与算法")[
#chap-author[Simon Maretzke、Thorsten Hohage]
#chap-affil[德国格廷根大学数值与应用数学研究所，Lotzestr. 16-18,37083 Göttingen，德国]

#block(width: 100%, above: 0.2em, below: 0.9em)[
 #set par(leading: 0.78em, spacing: 0.7em, first-line-indent: 0em)
 #text(weight: "bold")[摘要] 本章考虑第2章引入的 X 射线相位对比成像(XPCI)逆问题。分析物理先验知识例如成像样品近似尺寸(支撑知识)如何影响逆问题：证明在支撑约束下唯一性乃至(对线性化模型)良定性成立，确保从真实含噪数据重建的稳定性。为利用这些理论见解，提出正则化 Newton 方法作为一类重建算法，灵活纳入约束并考虑 XPCI 的固有非线性。考虑该方法的 Kaczmarz 型变体用于层析 XPCI 的三维图像恢复，对大规模数据仍适用。通过数值重建例子展示约束的相关性和所提算法的能力。
]
#text(size: 9pt)[2010 数学主题分类：65R10 · 65R32 · 78A45 · 78A46 · 92C55 · 94A08]

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[14.1 正演模型]]
我们旨在用逆问题语言描述(基于传播的)X 射线相位对比成像(XPCI)。为此推导正演算子 $cal(F): X -> Y$，建模测量近场衍射图样(称全息图)$I in Y$ 对表征样品参数 $f in X$(所求图像)的依赖。对不同实际感兴趣设置得到不同模型 $cal(F)$，包括 X 射线相位对比层析(XPCT)。

#figfile("14.1", [XPCI 基本物理模型：入射平面波在成像物体上散射，物体由空间变化折射率 $n$ 参数化。所得衍射图样(全息图)在样品后某距离的光学近场记录], width: 80%)

#text(size: 10.8pt, weight: "bold")[14.1.1 物理模型与预备]
XPCI 基本物理模型在第2章详述并由图14.1总结：入射单色 X 射线(由平面波建模)被成像样品散射，样品由空间变化折射率 $n(x, z) = 1 - delta(x, z) + i beta(x, z)$ 参数化($delta, beta$：折射和吸收减量)。通过散射相互作用，一个扰动(图像)印在透射 X 射线波场上。受扰波场的强度 $I$ 由放在样品后有限距离 $d > 0$ 的探测器记录。

如第2.1节推导，全息图强度 $I$ 对样品参数 $delta, beta$ 的依赖由
#eqn("14.1")[$ I(x) = |Psi(x, d)|^2 = |cal(D)(exp(-mu - i phi))(x)|^2 quad forall x in RR^2, quad phi(x) = k integral_RR delta(x, z) dif z, quad mu(x) := k integral_RR beta(x, z) dif z $]
#noind[给出。相位和吸收图像 $phi, mu$ 是三维密度 $delta, beta$ 沿入射 $z$ 方向的二维投影($k$:X 射线波数)。菲涅耳传播子 $cal(D)$ 建模物体与探测器间 X 射线自由空间传播，定义为]
#eqn("14.2")[$ cal(D)(f) -> cal(F)^(-1)(m_f dot cal(F)(f)) quad "其中" quad m_f(xi) := exp(-i xi^2/(2f)). $]
#noind[这里 $cal(F)(f)(xi) := (2 pi)^(-m/2) integral_(RR^m) exp(-i xi dot x) f(x) dif x$ 是傅里叶变换，$f = k b^2/d > 0$ 是与物理长度 $b$ 关联的修正菲涅耳数，在所选无量纲坐标中将其等同于 1。]

XPCI 实验提供形如(14.1)的强度数据 $I$(除数据误差外)，而图像 $phi, mu$ 是感兴趣量。因此必须解以下主逆问题：

*逆问题 1(XPCI)* 对某集合 $cal(A)$，从形如(14.1)的测量全息图 $I$ 重建二维图像 $h = mu + i phi in cal(A)$。

通过旋转图14.1中物体，可对不同入射方向 $theta_j in S^2 = {x in RR^3 : |x| = 1}$(图14.1 中入射方向与 $z$ 轴重合)采集全息图 $I_(theta_j)$。这是 X 射线相位对比层析(XPCT)设置。第14.1.3节给出数学模型。XPCT 允许探测 $delta, beta$ 超出单纯投影 $phi, mu$ 的三维变化。

*逆问题 2(XPCT)* 对某集合 $cal(A)$，从不同入射方向 ${theta_j} subset S^2$ 下测量的全息图 ${I_(theta_j)}$ 恢复三维图像 $f = k beta + i k delta in cal(A)$。

*14.1.1.1 先验约束* 逆问题 1 和 2 中可容许图像集 $cal(A)$ 高度相关。为促进和稳定图像重建，应尽可能用可用物理先验知识限制 $cal(A)$:
• 支撑约束：现实样品尺寸有限。这意味着函数 $f in {phi, mu, delta, beta}: RR^m -> RR$ 有紧支撑，即在某有界物体域 $Omega subset RR^m$ 外恒为零。
• 非负性：由硬 X 射线物理，减量 $delta, beta$ 以及 $phi, mu$ 总是非负。
• 纯相位物体：特别是对生物样品，$beta, mu$ 通常比 $delta, phi$ 小几个数量级。假设纯相移即非吸收物体 $beta, mu = 0$ 是良好近似。
• 均匀物体：如对单材料组成样品严格成立，常可假设 $delta$ 与 $beta$[$phi$ 与 $mu$]成比例。
• 正则性：现实图像 $phi, mu, delta, beta$ 不是任意奇异函数，而通常有某种特征光滑性。
• 层析一致性：作为同一物体不同入射方向层析投影产生的图像 $phi, mu$ 相关。

聚焦支撑知识，我们研究此类约束对逆问题 1 和 2 的作用，并概述如何在算法上利用。

*14.1.1.2 附加记号* 我们在平方可积函数空间研究逆问题 1 和 2:
#eqn("14.3")[$ L^2(RR^m) = {f: RR^m -> CC : norm(f)_(L^2) < infinity}, quad norm(f)_(L^2)^2 := integral_(RR^m) |f(x)|^2 dif x. $]
#noind[重点在具有紧支撑 $"supp"(f)$ 的函数 $f in L^2(RR^m)$，即在某有界域 $Omega subset RR^m$ 外为零：]
#eqn("14.4")[$ "supp"(f) subset Omega :<==> f|_(RR^m without Omega) = 0, $]
#noind[$f|_B$ 表示 $f$ 到 $B subset RR^m$ 的限制，定义为若 $x in B$ 则 $f|_B(x) = f(x)$，否则为 0。对 $Omega subset RR^m$，写]
#eqn("14.5")[$ L^2(Omega) = {f in L^2(RR^m) : "supp"(f) subset Omega}. $]
#noind[此外定义实值 $L^2$ 函数空间：]
#eqn("14.6")[$ L^2(Omega, RR) = {f in L^2(Omega) : "Im"(f) = 0}, $]
#noind[其中 $"Re"(dot), "Im"(dot)$ 分别表示实部和虚部。]

#text(size: 10.8pt, weight: "bold")[14.1.2 XPCI 的正演算子]
基于第14.1.1节，我们引入建模不同 XPCI 设置的正演映射 $cal(F): X -> Y$。注意我们在任意维数 $m in {1, 2, 3, dots}$ 定义映射，尽管自然情形是二维图像和全息图 $m = 2$。好处将在第14.3.4.1节看到。

*14.1.2.1 一般非线性正演算子* 最一般(也最具挑战)的 XPCI 设置是从单幅全息图重建相位 $phi$ 和吸收 $mu$。根据(14.1)，该设置由正演映射
#eqn("14.7")[$ cal(N)(h) = I - 1 = |cal(D)(exp(-h))|^2 - 1 $]
#noind[建模，对复值图像 $h = mu + i phi$。注意已减去常数背景强度 1，使 $cal(N)(0) = 0$。好处是 $cal(N)$ 可作为 $L^2$ 空间上算子分析：对任何有界 $Omega subset RR^m$,]
#eqn("14.8")[$ cal(N): L^2(Omega) -> L^2(RR^m) $]
#noind[本质上是定义良好的非线性算子。此外可证明[1,2] $cal(N)$ 连续 Fréchet 可微，即足够光滑以允许局部线性近似。导数为]
#eqn("14.9")[$ cal(N)'[f]h = -2 "Re"(cal(D)(exp(-f)) dot overline(cal(D)(exp(-f) dot h))). $]

#noind[*14.1.2.2 线性化正演映射与对比传递函数* 正演映射 $cal(N)$ 的非线性在分析和实际图像重建中都造成困难。因此标准做法[3–7]求助于对弱散射样品有效的线性化(适用范围细节见例如[7])：思想是图像 $f$ 足够"小"，高阶项可忽略：]
#eqn("14.10")[$ cal(N)(h) = cal(T)(h) + O(h^2) approx cal(T)(h) quad "其中" quad cal(T)(h) := -2 "Re"(cal(D)(h)). $]
#noind[线性化正演映射 $cal(T) = cal(N)'[0]$ 也称对比传递函数(CTF)模型，指以下替代形式(与第2.2节比较):]
#eqn("14.11")[$ cal(T)(-mu - i phi) = -2 cal(F)^(-1)(sin(|xi|^2/(2f)) underbrace(=: s_0(xi)) cal(F)(phi) + cos(|xi|^2/(2f)) underbrace(=: c_0(xi)) cal(F)(mu)). $]
#noind[根据(14.11)，傅里叶空间线性化对比由相位和吸收图像 $phi, mu$ 的傅里叶变换叠加给出，分别由振荡 CTF $s_0$ 和 $c_0$ 调制。由于对所有 $xi in RR^m$ 有 $|s_0(xi)|, |c_0(xi)| <= 1$,$cal(T): L^2(RR^m) -> L^2(RR^m)$ 是有界($RR$-)线性算子，对所有 $h in L^2(RR^m)$ 有 $norm(cal(T)(h))_(L^2) <= 2 norm(h)_(L^2)$。]

*14.1.2.3 均匀物体与纯相位物体* 均匀物体和纯相位物体情形(见第14.1.1.1节)可统一处理：把复值图像 $h = mu + i phi = i e^(i nu) phi$ 用单一实值函数 $phi$ 和参数 $nu = arctan(beta/delta) in [0; pi/2)$($nu = 0$：纯相位物体)表示。这样的均匀性约束可通过修正正演映射纳入一般正演模型：
#eqn("14.12")[$ cal(N)_nu: L^2(Omega, RR) -> L^2(RR^m); quad phi -> cal(N)(i e^(-i nu) phi) = |cal(D)(exp(-i e^(-i nu) phi))|^2 - 1. $]
#noind[均匀性约束下线性化模型可通过单一 CTF $s_nu(xi) := sin(|xi|^2/(2f) + nu)$ 表示：对 $phi in L^2(RR^m, RR)$ 有]
#eqn("14.13")[$ cal(S)_nu(phi) := -2 cal(F)^(-1)(s_nu dot cal(F)(phi)) = cal(T)(i e^(-i nu) phi). $]
#noind[虽然(14.13)只对实值 $phi$ 成立，我们在一般 $L^2$ 空间定义 $cal(S)_nu: L^2(RR^m) -> L^2(RR^m)$($norm(cal(S)_nu) = 2$)。对其性质，考虑实值还是复值函数基本无关，因为 $cal(S)_nu$ 与逐点实部交换：对所有 $h in L^2(RR^m)$, $"Re"(cal(S)_nu(h)) = cal(S)_nu("Re"(h))$。]

*14.1.2.4 多幅全息图* 为在 XPCI 获得更丰富数据，标准做法是在若干物体到探测器距离采集多幅全息图 $I_1, I_2, dots, I_ell$，对应不同菲涅耳数 $f_1, f_2, dots, f_ell$。这可通过把单个全息图正演映射 $cal(F)_j: X -> L^2(RR^m); h -> I_j - 1$,$cal(F)_j in {cal(N)^((f_j)), cal(N)_nu^((f_j)), cal(T)^((f_j)), cal(S)_nu^((f_j))}$ 组合为"向量值"算子建模：
#eqn("14.14")[$ cal(F)^((f_1, dots, f_ell)): X -> L^2(RR^m)^ell; quad h -> (cal(F)_1(h), dots, cal(F)_ell(h)). $]

#text(size: 10.8pt, weight: "bold")[14.1.3 XPCT 的正演算子]
在 X 射线相位对比层析(XPCT)中，全息图在不同入射方向 $theta in S^2$ 测量。根据基本模型(14.1)，所得强度 $I_theta$ 由
#eqn("14.15")[$ I_theta = |cal(D)(exp(-P_theta(k beta + i k delta)))(x)|^2, $]
#noind[给出，其中 $P_theta$ 是沿 $theta$($theta perp n_x perp n_y perp theta$)的平行束投影：]
#eqn("14.16")[$ P_theta(f)(x, y) := integral_RR f(x n_x + y n_y + z theta) dif z, quad x, y in RR. $]
#noind[根据计算机层析标准理论，对合适入射方向集 $Theta$，投影数据 ${P_theta(f)}_(theta in Theta)$ 允许重建潜在三维函数 $f: RR^3 -> CC$。类似地，XPCT 目标是从层析全息图序列 ${I_theta}_(theta in Theta)$ 重建样品折射率减量 $delta, beta$ 的三维变化。]

投影 $P_theta$ 与第14.1.2节任何正演映射 $cal(F) in {cal(N), cal(N)_nu, cal(T), cal(S)_nu}: X -> L^2(RR^m)$ 组合诱导相应 XPCT 模型：对 $Theta = {theta_1, dots, theta_t}$，层析全息图数据由
#eqn("14.17")[$ cal(F)_"PCT": f -> (cal(F)(P_(theta_j)(f)))_(theta_j in Theta) = (I_(theta_j) - 1)_(theta_j in Theta) $]
#noind[建模。]

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[14.2 唯一性理论]]
实践中，测量强度数据 $I$ 是否唯一确定所求图像 $h = mu + i phi$(或 XPCT 中 $f = k beta + i k delta$)高度相关。否则可能发生两个结构不同样品由成像方法不可区分，这不可取。逆问题的(非)唯一性等价于支配正演算子 $cal(F): X -> Y$ 的(非)单射性。因此它取决于不同方面：
1. 数据丰富性，即数据空间 $Y$ 的大小：例如通常认为在不同菲涅耳数测量若干全息图 $I_1, I_2, dots$(见第14.1.2.4节)有助于确保 XPCI 唯一性。
2. 可用先验知识，即物体空间 $X$ 的大小：$X$ 越小，任何两幅 $h_1 != h_2$ 的图像 $h_1, h_2 in X$ 诱导可区分数据 $cal(F)(h_1) != cal(F)(h_2)$ 的可能性越大。

此外可能发生非线性正演模型唯一而线性化非唯一或反之。因此第14.1.2节不同正演模型必须单独研究。

#text(size: 10.8pt, weight: "bold")[14.2.1 初步结果与反例]
我们首先回顾 XPCI(非)唯一性的一些已知结果。首先，从单幅全息图重建图像一般非唯一：
• 线性化模型：$cal(T): L^2(RR^m) -> L^2(RR^m); h -> -2 "Re"(h)$ 有巨大零空间，由所有使 $cal(D)(h)$ 为纯虚值的 $h$ 组成：
#eqn("14.18")[$ "ker"(cal(T)) := {h in L^2(RR^m) : cal(T)(h) = 0} = cal(D)^(-1)(i L^2(RR^m, RR)). $]
#noind[• 非线性模型([8]例子)：图像 $h_plus.minus: RR^2 without {0} -> CC; x -> a(|x|) plus.minus i nu arctan_2(x)$ 对 $nu in NN$ 和光滑函数 $a: RR_(>= 0) -> RR$ 在波场中产生所谓相位涡旋。涡旋符号不由菲涅耳强度确定($A := exp(-a)$):]
#eqn("14.19")[$ |cal(D)(exp(-h_+))|^2 = |cal(D)(A dot exp(-i nu arctan_2(dot)))|^2 = |cal(D)(A dot exp(i nu arctan_2(dot)))|^2 = |cal(D)(exp(-h_-))|^2. $]
#noind[基于这些否定结果，通常认为唯一性至少需要两幅全息图和/或均匀性约束。确实，后一设置中情况大幅改善：
• 均匀性约束下唯一性(线性)：第14.1.2.3节算子 $cal(S)_nu: L^2(RR^m) -> L^2(RR^m)$ 单射，因为傅里叶乘子 $s_nu$ 的零流形在 $RR^m$ 中 Lebesgue 测度为 0。
• 两幅全息图唯一性(线性):[9]通过基于 CTF 表示(14.11)的类似论证证明，对所有 $f_1 != f_2$，算子 $cal(T)^((f_1, f_2)): L^2(RR^m) -> L^2(RR^m)^2$(见第14.1.2.4节)也单射。]

此外，[9]论证两个结果都可推广到非线性模型，只要图像 $h$ 紧支撑。确实，如下所见，这种假设下更强唯一性结果成立。

#text(size: 10.8pt, weight: "bold")[14.2.2 非唯一性来源--相位问题]
根据基本物理模型(14.1)，图像形成在数学上等于三个操作：逐点指数 $h -> exp(-h)$、菲涅耳传播 $exp(-h) -> cal(D)(exp(-h))$、逐点模平方 $cal(D)(exp(-h)) -> |cal(D)(exp(-h))|^2$。其中 $cal(D)$ 是可逆操作，即不破坏信息。另两个操作则不然，它们产生不同非唯一性来源：
• 相位包裹：指数对其自变量虚部是 $2 pi$ 周期的。因此相位图像 $phi = "Im"(h)$ 只能由数据确定到 $2 pi$ 倍数增量。
• 相位问题：来自 X 射线探测器仅测量强度的限制的模平方消除相位信息。

第一方面更易分析，在 XPCI 中往往实际影响较小：对中等强散射样品，$phi$ 先验已知取值在 $[0; 2 pi)$ 内，因此相位包裹造成非唯一性不成问题。下面我们聚焦相位问题造成的可能模糊。

#text(size: 10.8pt, weight: "bold")[14.2.3 与经典相位恢复问题的关系]
除去可能残留的相位包裹模糊，XPCI 中图像重建问题可重述如下：给定数据 $I = |cal(D)(O)|^2$，从某可容许集 $tilde(cal(A))$ 重建物体透射函数(OTF)$O := exp(-h) in tilde(cal(A))$。

此类设置称为相位恢复问题，因为恢复 $O$ 等价于恢复 $cal(D)(O)$ 的缺失相位(然后反演 $cal(D)$)。自 Walther[10]和 Akutowicz[11,12]的开创性工作以来，相位恢复唯一性已被广泛研究，主要是 $cal(D)$ 替换为傅里叶变换 $cal(F)$ 的情形，即从无相位傅里叶数据重建。综述见[13–17]。

确实，菲涅耳数据可容易归约到经典傅里叶设置，把菲涅耳传播子重写为
#eqn("14.20")[$ cal(D)(f)(x) = u_0 f^(m/2) n_f(x) dot cal(F)(n_f dot f)(f x) quad forall x in RR^m $]
#noind[其中 $n_f(x) = exp(i f x^2/2)$,$u_0 = exp(-i m pi/4)$。因此若定义 $tilde(O) := n_f dot O$，则 XPCI 中全息图为 $tilde(O)$ 提供傅里叶数据：]
#eqn("14.21")[$ I(xi/f) = |cal(D)(O)(xi/f)|^2 = f^m |cal(F)(tilde(O))(xi)|^2 quad forall xi in RR^m. $]
#noind[基于(14.21)的识别，傅里叶相位恢复唯一性结果可适配到菲涅耳区。然而值得注意的是，多数此类唯一性定理假设目标紧支撑。重要的是，这在 XPCI 设置中并不合理：OTF $O$ 在任何现实设置中都不是紧支撑函数。只有对比 $o := O - 1$ 通常有紧支撑。]

#text(size: 10.8pt, weight: "bold")[14.2.4 XPCI 中相位恢复的全息性质]
为强调与经典相位恢复问题的结构差异，把 XPCI 模型重写为
#eqn("14.22")[$ I = |cal(D)(O)|^2 = |cal(D)(1) + cal(D)(o)|^2 = 1 + 2 "Re"(cal(D)(o)) + |cal(D)(o)|^2 = 1 + cal(D)(o) + overline(cal(D)(o)) + |cal(D)(o)|^2, $]
#noind[其中使用了 $cal(D)$ 把常数函数映到自身。根据第14.1.1节物理模型，(14.22)右端各项可解释为 X 射线波场的散射和透射部分：常数 1 是入射平面波强度，最后一项是物体散射波强度，而第二项描述这两个波场分量在探测器上的干涉。]

公式(14.22)把 XPCI 逆问题置于全息相位恢复问题领域，即存在参考信号时的重建——这里参考信号由入射 X 射线的未散射部分提供。若干理论和实践工作表明这种全息参考促进相位恢复，见例如[18–21]。

#text(size: 10.8pt, weight: "bold")[14.2.5 支撑约束下的一般唯一性]
根据(14.22),XPCI 中图像重建等价于从形如(14.22)的数据恢复 $o = exp(-h) - 1$(除去可能相位包裹)。由菲涅耳传播子 $cal(D)$ 的可逆性，若能把和项 $cal(D)(o)$、$overline(cal(D)(o))$ 和 $|cal(D)(o)|^2$ 分离，则唯一性成立。如[22]用整函数理论证明，只要 $o$ 已知紧支撑(对任何有限尺寸样品成立)，后者确实可能。主要结果如下：

*定理 14.1(XPCI 唯一性[22])* 令 $o(= exp(-h) - 1)$ 为紧支撑函数(或分布)。则 $o$ 由 XPCI 数据 $I = |cal(D)(1 + o)|^2$ 唯一确定。此外，若只有限制数据 $I|_K$ 可用，对任何包含开集的探测域 $K subset RR^m$ 测量，唯一性仍保留。

对任何此类 $K$ 和有界 $Omega subset RR^m$,$cal(N)_K: h -> cal(N)(h)|_K$ 单射到相位包裹：若 $h_1, h_2 in L^2(Omega)$ 满足 $cal(N)(h_1)|_K = cal(N)(h_2)|_K$，则对几乎所有 $x in RR^m$,
#eqn("14.23")[$ h_1(x) - h_2(x) in 2 pi i ZZ. $]

#noind[重要的是，定理 14.1 在最困难 XPCI 设置建立唯一性：单幅全息图，无均匀性约束。结果平凡地推广到任何数据更多或额外约束的更易情形。然而注意，把唯一性扩展到限制测量 $I|_K$ 基于数据的解析延拓——实践中非常不稳定的程序。]

*14.2.5.1 线性化模型的唯一性* 线性化 XPCI 模型唯一性必须单独证明。根据第14.1.2.2节，它对应形如 $I_"lin" = 1 - cal(D)(h) - overline(cal(D)(h))$ 的数据。与(14.22)相比，仅省略二次项 $|cal(D)(o)|^2$，并把 $o = exp(-h) - 1$ 替换为 $-h$(注意这排除相位包裹!)。因此[22]主要唯一性论证仍有效：和项 $cal(D)(h)$ 与 $overline(cal(D)(h))$ 可因其作为整函数的不同"指纹"而分离：

*推论 14.1(线性化 XPCI 唯一性[22])* 对任何有界域 $Omega subset RR^m$ 和任何包含开集的 $K subset RR^m$，线性化正演算子 $cal(T)_K: L^2(Omega) -> L^2(RR^m); h -> cal(T)(h)|_K$ 单射。

*14.2.5.2 XPCT 唯一性* 结合 Radon 变换理论描述的标准层析重建唯一性结果，唯一性定理可容易扩展到 XPCT。细节见[22]。

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[14.3 稳定性理论]]
上节唯一性结果尽管出奇强，并不保证从真实 XPCI 装置采集的全息图实际能重建准确图像。实验数据总含噪声和/或物理模型不准确造成的误差。如第5章详述，由于不适定性现象，此类数据误差可导致任意严重损坏的图像：即使正演模型 $cal(F): X -> Y$ 单射，其逆 $cal(F)^(-1): cal(F)(X) -> X$ 可能不连续，使数据小扰动 $g_"obs" = cal(F)(f) + epsilon$ 在重建 $cal(F)^(-1)(cal(F)(f) + epsilon)$ 中被任意放大。因此本节旨在用稳定性分析补充唯一性结果，探索图像重建对数据误差的敏感性，从而阐明实践中哪些重建可行。由于非线性造成困难，稳定性分析限于线性化正演模型。

#text(size: 10.8pt, weight: "bold")[14.3.1 Lipschitz 稳定性及其意义]
虽然逆问题领域常见其他(更弱)稳定性概念，Lipschitz 稳定性概念对 XPCI 最合适：赋范空间 $X, Y$ 间正演映射 $cal(F): X -> Y$ 称为 Lipschitz 稳定，若存在常数 $C_"stab" > 0$ 使形如
#eqn("14.24")[$ norm(cal(F)(f_1) - cal(F)(f_2))_Y >= C_"stab" norm(f_1 - f_2)_X quad forall f_1, f_2 in X $]
#noind[的稳定性估计成立。此情形下 $cal(F)$ 有 Lipschitz 连续逆：对所有 $g_1, g_2 in cal(F)(X)$, $norm(cal(F)^(-1)(g_1) - cal(F)^(-1)(g_2))_X <= C_"stab"^(-1) norm(g_1 - g_2)_Y$。值得注意的是，这意味着对数据误差的鲁棒性：给定测量 $g_epsilon = cal(F)(f^dagger) + epsilon in cal(F)(X)$，所得重建误差由]
#eqn("14.25")[$ norm(f^dagger - cal(F)^(-1)(g_epsilon))_X = norm(cal(F)^(-1)(cal(F)(f^dagger)) - cal(F)^(-1)(cal(F)(g_epsilon)))_X <= C_"stab"^(-1) norm(epsilon)_Y $]
#noind[界定。界(14.25)表明数据误差在恢复对象中最多被有限因子 $C_"stab"^(-1)$ 放大。因此 $C_"stab"$ 应尽可能大：若 $C_"stab" << 1$，则(14.25)预测的误差放大可能太大，无法在现实噪声水平 $norm(epsilon)_Y$ 保证准确重建。]

值得注意的是，对线性正演模型 $cal(F): X -> Y$,(14.24)等价于
#eqn("14.26")[$ C_"stab" = inf_(f in X, norm(f)_X = 1) norm(cal(F)(h))_Y > 0. $]
#noind[此外，线性逆问题良定当且仅当(14.26)成立。]

#text(size: 10.8pt, weight: "bold")[14.3.2 一般物体与单幅全息图的稳定性]
首先考虑最具挑战的设置：从单幅(线性化)全息图 $I approx 1 + cal(T)(h)$ 重建任意相位和吸收图像 $phi, mu$。通常认为正演映射 $cal(T)$ 的稳定反演不可行。确实，如第14.2.1节所见，对一般图像 $phi, mu in L^2(RR^m)$ 正演模型甚至不唯一，只有 $phi, mu$ 紧支撑时才唯一。因此下面假设支撑约束：
#eqn("14.27")[$ h = mu + i phi in L^2(Omega) quad "对某有界" Omega subset RR^m. $]

#noind[*14.3.2.1 解析方法* 我们分析稳定性的方法最终基于全息重建原理[23]，这使 Dennis Gabor 获得 1971 年诺贝尔物理学奖。思想是把正演映射重写为]
#eqn("14.28")[$ -cal(T)(h) = 2 "Re"(cal(D)(h)) = cal(D)(h) + overline(cal(D)(h)) = cal(D)(h) + cal(D)^(-1)(h), $]
#noind[这揭示线性化 XPCI 数据是传播图像 $cal(D)(h)$ 与反向传播孪生像 $h$ 的叠加。对全息图应用菲涅耳传播子 $cal(D)$ 因而恢复孪生像 $h$，被来自二次传播图像 $cal(D)^2(h)$ 的条纹图案扰动：]
#eqn("14.29")[$ -cal(D)(cal(T)(h)) = cal(D)^2(h) + h. $]
#noind[这是 Gabor 原始的全息重建思想，图14.2前两个面板对真实数据例子说明。]

对稳定性分析，我们反方向使用这一思想。由约束 $h in L^2(Omega)$，通过限制到 $Omega$ 的补集 $Omega^c$，可从(14.29)消除清晰孪生像(Gabor 眼中的有价值部分):
#eqn("14.30")[$ -cal(D)(cal(T)(h))|_(Omega^c) = cal(D)^2(h)|_(Omega^c) + h|_(Omega^c) = cal(D)^2(h)|_(Omega^c), quad "supp"(h) subset Omega. $]
#noind[由(14.30)，剩下不完整(但有相位!)的菲涅耳数据 $cal(D)^2(h)|_(Omega^c)$。值得注意的是，到此为止对 XPCI 数据只应用了稳定操作，不放大 $L^2$ 范数中的数据误差：对任何 $g in L^2(RR^m)$, $norm(cal(D)(g)|_(Omega^c))_(L^2) <= norm(g)_(L^2)$。应用于(14.30)得]
#eqn("14.31")[$ norm(cal(T)(h))_(L^2) >= norm(cal(D)(cal(T)(h))|_(Omega^c))_(L^2) = norm(cal(D)^2(h)|_(Omega^c))_(L^2). $]
#noind[最后，利用 $cal(D)$ 的替代形式(14.20),(14.31)右端菲涅耳数据可识别为不完整傅里叶数据：]
#eqn("14.32")[$ norm(cal(T)(h))_(L^2) >= norm(cal(D)^2(h)|_(Omega^c))_(L^2) = norm(cal(F)(tilde(h))|_(Omega_f^c))_(L^2) $]
#noind[其中 $tilde(h) = n_(f/2) dot h$,$Omega_f := {x in RR^m : (2/f) dot x in Omega}$。]

*14.3.2.2 稳定性界* 由于 $norm(tilde(h))_(L^2) = norm(h)_(L^2)$，界(14.32)可视为相对稳定性估计：从 XPCI 数据 $cal(T)(h)$ 恢复图像 $h in L^2(Omega)$ 至少与从域 $Omega_f$ 外傅里叶数据重建 $tilde(h) in L^2(Omega)$ 一样稳定。从不完整傅里叶数据重建是研究充分的问题：[27]的不确定性原理意味着，只要 $Omega$ 沿至少一个维度有界，Lipschitz 稳定性成立，$norm(cal(F)(tilde(h))|_(Omega_f^c)) >= C_"stab"^"gen" norm(tilde(h))$ 对某 $C_"stab"^"gen" > 0$。对矩形域 $Omega$，稳定性常数 $C_"stab"^"gen"$ 可用紧自伴算子的主特征值表示，其渐近在[28]导出。通过(14.32)，这些结果给出线性化 XPCI 稳定性估计：

*定理 14.2(一般图像的稳定性估计[24])* 令 $Omega = [-1/2; 1/2]^m$。则
#eqn("14.33")[$ C_"stab"^"gen"(Omega, f) := inf_(h in L^2(Omega), norm(h)=1) norm(cal(T)(h)) > 0, $]
#noind[即从线性化 XPCI 数据重建支撑在 $Omega$ 的图像良定。当 $f -> infinity$，稳定性常数满足界]
#eqn("14.34")[$ C_"stab"^"gen"(Omega, f) >= m^(1/2) (2 pi f)^(1/4) (1 - 3/(8f) + O(f^(-2))) exp(-f/8). $]
#noind[虽然定理 14.2 只给所有图像 $h$ 上数据对比 $norm(cal(T)(h))/norm(h)$ 的最坏情形界，结果可显著锐化，详见[24]：对任何 $h in L^2(Omega)$，可基于[28]特征值给出 $norm(cal(T)(h))$ 的个别下界，最小化 $norm(cal(T)(h))/norm(h)$ 的图像可由相关特征模态刻画。]

*14.3.2.3 实际意义的稳定性?* [24]数值计算表明界(14.34)相当锐。虽然这对(纯)数学家是好消息，从应用角度却是坏消息：预测的(准)指数衰减 $C_"stab"^"gen"(Omega, f) approx exp(f/8)$ 意味着 $f$ 较大时常数很快变得非常小，例如 $f > approx 100$ 时 $C_"stab"^"gen"(Omega, f) < approx 10^(-5)$。注意 $f = k b^2/d$ 是与支撑域 $Omega$ 宽度即成像样品直径关联的修正菲涅耳数。同步辐射典型 XPCI 实验中 $10^2 < approx f < approx 10^5$，因此定理 14.2 只在典型菲涅耳数较低端的成像设置保证实践稳定。

值得注意的是，这与经验一致：毕竟从业者普遍认为从单幅全息图独立重建相位和吸收图像 $phi, mu$(如这里分析)不可行。因此问题在技术上至少良定这一事实本身已非常令人惊讶。

*14.3.2.4 扩展到其它域* 定理 14.2 看似只适用于非常特定的域 $Omega subset RR^m$ 选择。然而它可通过以下性质容易推广：
• 平移旋转不变性：由于映射 $cal(T)$ 对坐标平移和/或旋转不变，只要 $tilde(Omega)$ 是 $Omega subset RR^m$ 的平移和/或旋转版本，就有 $C_"stab"^"gen"(tilde(Omega), f) = C_"stab"^"gen"(Omega, f)$。
• 单调性：对任何 $Omega_1 subset Omega_2 subset RR^m$, $C_"stab"^"gen"(Omega_1, f) >= C_"stab"^"gen"(Omega_2, f)$。
• 缩放：对任何 $Omega subset RR^m$ 和 $r > 0$, $C_"stab"^"gen"(r dot Omega, f) >= C_"stab"^"gen"(Omega, r^2 f)$。
第14.3.3节稳定性常数有类似性质。

#text(size: 10.8pt, weight: "bold")[14.3.3 均匀物体与多幅全息图]
多数实践工作旨在通过以下方法之一(实际常两者兼用)稳定 XPCI 图像重建：
1. 施加均匀性约束，例如若吸收可忽略($mu approx 0$)假设纯相位物体 $h = i phi$，见第14.1.2.3节。
2. 从多于一幅全息图重建，见第14.1.2.4节。

根据第14.2.1节，无支撑约束时唯一性也成立，但图像重建一般仍不适定：由于 CTF 的零点，相关正演映射 $cal(S)_nu: L^2(RR^m) -> L^2(RR^m)$ 和 $cal(T)^((f_1, dots, f_ell)): L^2(RR^m) -> L^2(RR^m)^ell$ 没有有界逆。

当均匀性和支撑约束都可假设时，良定性成立且稳定性常数相比(14.34)改善：

*定理 14.3(均匀物体的稳定性估计[24])* 令 $Omega subset RR^m$ 为直径 1 的球，不失一般性 $Omega = {x in RR^m : |x| <= 1/2}$。则
#eqn("14.35")[$ C_"stab"^"hom"(Omega, f, nu) := inf_(phi in L^2(Omega), norm(phi)_(L^2)=1) norm(cal(S)_nu(phi))_(L^2) >= max(min(c_1, c_2 f^(-1)), min(c_3 nu, c_4 f^(-1/2))) $]
#noind[对某仅依赖 $m$ 的常数 $c_j > 0$。]

由定理 14.3，当 $f -> infinity$ 稳定性常数原来的衰减 $C_"stab"^"gen" approx exp(-f/8)$ 改善为 $C_"stab"^"hom"(Omega, f, nu) approx f^(-gamma)$，其中 $nu = 0$ 时 $gamma = 1$,$nu > 0$ 时 $gamma = 1/2$。这在较大菲涅耳数也确保实践稳定。

从两幅全息图重建一般物体(无均匀性约束)也有类似改善：

*定理 14.4(两幅全息图的稳定性估计[24])* 令 $cal(T)^((f_1, f_2)): h -> (cal(T)^((f_1))(h), cal(T)^((f_2))(h))$ 表示菲涅耳数 $f_1 != f_2$ 处两幅全息图的线性化 XPCI 模型(见第14.1.2.4节)。令 $cal(S)_0^((f_-))$ 为定理 14.3 中 $nu = 0$ 且 $f = f_- := |f_1^(-1) - f_2^(-1)|^(-1)$ 的正演映射。则对所有 $h in L^2(RR^m)$,
#eqn("14.36")[$ norm(cal(T)^((f_1, f_2))(h))_(L^2) >= 2^(-1/2) norm(cal(S)_0^((f_-))(h))_(L^2). $]
#noind[特别地，对任何支撑域 $Omega subset RR^m$，以下稳定性估计成立：]
#eqn("14.37")[$ C_"stab"^"two"(Omega, f_1, f_2) := inf_(h in L^2(Omega), norm(h)_(L^2)=1) norm(cal(T)^((f_1, f_2))(h))_(L^2) >= 2^(-1/2) C_"stab"^"hom"(Omega, f_-, 0). $]
#noind[注意稳定性界(14.37)右端随倒数菲涅耳数 $f_1^(-1), f_2^(-1)$ 之差 $f_-^(-1)$ 增加。因此只有 $f_1$ 和 $f_2$ 差异很大，即两幅全息图在显著不同实验装置采集时，才有改善稳定性保证。]

*14.3.3.1 阶最优性* 对 $nu = 0$，可证明定理 14.3 中约 $f^(-1)$ 阶衰减不能改善：对固定有界域 $Omega subset RR^m$(内部非空)，存在常数 $c_"max"(Omega) > 0$ 使
#eqn("14.38")[$ C_"stab"^"hom"(Omega, f, 0) <= c_"max"(Omega) f^(-1). $]
#noind[这是界 $norm(cal(S)_0(phi))_(L^2) <= 1/f norm(Delta phi)_(L^2)$ 的推论，其中 $Delta$ 是拉普拉斯算子；该界又来自对所有 $xi in RR^m$ 有 $|s_0(xi)| <= xi^2/(2f)$。]

值得注意的是，即使多幅全息图设置也没有更好速率：对任何菲涅耳数 $f_1, dots, f_ell$，类似论证给出
#eqn("14.39")[$ inf_(phi in L^2(Omega), norm(phi)_(L^2)=1) norm(cal(S)_0^((f_1, dots, f_ell))(phi))_(L^2) <= c_"max"(Omega) (sum_(i=1)^ell f_i^(-2))^(1/2). $]
#noind[这一关于多幅全息图益处的意外否定结果之原因，是 CTF $s_0^((f_i))(xi) = sin(xi^2/(2 f_i))$ 都在 $xi = 0$ 共享二阶零点。这对应 XPCI 众所周知的低频不稳定性，产生已证明的稳定性常数 $f^(-1)$ 速率。]

*14.3.3.2 数值稳定性计算* 与定理 14.2 设置不同，若插入[24]常数 $c_j$ 的解析界，对稳定性常数 $C_"stab"^"hom"$(因而 $C_"stab"^"two"$)的预测(14.35)远非锐。然而 $C_"stab"^"hom"$ 的锐值可通过[29，第3.4节]技术近似算子 $cal(S)_nu$ 的最小奇异值数值计算。

#text(size: 10.8pt, weight: "bold")[14.3.4 扩展]
*14.3.4.1 相位对比层析* 虽然 XPCI 物理设置对应 $m = 2$ 维，定理 14.2 至 14.4 稳定性结果对任意 $m$ 表述。好处是稳定性可容易扩展到 XPCT：对所考虑线性化正演模型，XPCT 数据形如 $I_theta - 1 = cal(T)(P_theta(f))$，对 $cal(T) in {cal(T), cal(S)_nu}$ 和入射方向 $theta in Theta subset S^2$，比较第14.1.3节。如[30,31]指出，投影 $P_theta$ 与 $cal(T)$ 的次序可交换：
#eqn("14.40")[$ I_theta - 1 = cal(T)(P_theta(f)) = P_theta(cal(T)^((3d))(f)), $]
#noind[其中 $cal(T)^((3d)) in {cal(T)^((3d)), cal(S)_nu^((3d))}$ 是 $cal(T)$ 在 $m = 3$ 维的等价。如[29，第3.3节]详述，关系(14.40)允许通过已知层析重建结果结合 $cal(T)^((3d)), cal(S)_nu^((3d)): L^2(Omega) -> L^2(RR^3)$ 稳定性界($Omega subset RR^3$)表达线性化 XPCT 稳定性。稳定性于是取决于成像样品折射率的三维支撑约束 $"supp"(beta + i delta) subset Omega subset RR^3$。]

*14.3.4.2 有限探测器成像* 所得稳定性估计有若干理想化假设：除忽略非线性以及基本物理模型中全相干等理想化外，还假设全息图 $I$ 在图14.1整个探测平面测量。然而由于现实探测器有限尺寸(以及更根本的照明 X 射线束有限宽度)，实践中只有到某有界域 $K$ 的限制 $I|_K$。

根据定理 14.1，若 $K$ 包含开集，此类限制数据对唯一性无影响。稳定性情形相当不同，如[32]分析：对任何有界 $K subset RR^m$(无论多大),XPCI 逆问题变得严重不适定，即 Lipschitz 稳定性丧失，使数据误差严重损坏重建图像。然而[32]也证明情况可通过限制到有限分辨率图像 $h = mu + i phi$ 修复(第14.1.1.1节意义的光滑性约束)：通过要求 $h$ 是间距足够大 $r(Omega, K, f) > 0$ 的笛卡尔网格上的 B 样条(某种意义上像素化图像)，有限探测器设置中可恢复 Lipschitz 稳定性。物理上，这种限制的必要性对应探测器尺寸关联的有限数值孔径产生的分辨率极限。

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[14.4 XPCI 的正则化 Newton 方法]]
以下考虑 XPCI 图像重建的正则化 Newton 型方法。所提算法由第14.2和14.3节理论见解推动。

#text(size: 10.8pt, weight: "bold")[14.4.1 动机]
*14.4.1.1 约束的重要性* 第14.3节稳定性结果严重依赖支撑约束——没有它，XPCI 不适定甚至非唯一。为在实践保证稳定性，图像重建方法必须能利用支撑知识。其它类型先验知识(见第14.1.1.1节)也已知有益。特别是施加非负性往往有与支撑约束类似的稳定效应。

*14.4.1.2 迭代方法的必要性* 同步辐射 XPCI 最常用重建方法远非直接 CTF 反演，如第2.3节所述。用本章记号，该方法对应应用于线性化正演映射 $cal(S)_nu^((f_1, dots, f_ell))$ 或 $cal(T)^((f_1, dots, f_ell))$ 的二次 Tikhonov 正则化。由于这些映射的线性和平移不变性，重建可通过傅里叶空间乘法(反卷积)实现，使方法计算快速。然而直接 CTF 反演与上述约束不相容：
• 对 $Omega subset RR^m$ 的支撑约束 $"supp"(h) subset Omega$ 破坏平移不变性。
• 非负性是非线性约束：任何施加它的重建非线性依赖数据 $I - 1$——即使对线性正演模型!

两种情形中重建都不能再通过反卷积实现。因此在缺乏高效直接重建公式时，必须应用迭代算法施加支撑和/或非负性约束。

*14.4.1.3 超越线性模型的 XPCI* 虽然 XPCI 线性 CTF 模型有惊人大的有效范围，有些设置中线性图像重建因忽略非线性产生严重伪影，如第13.3节演示。因此原则上优选基于完整非线性 XPCI 模型的重建算法。使用此类的主要障碍是非线性模型的直接反演公式未知。然而当无论如何需要迭代方法时(第14.4.1.2节)，非线性正演映射只造成很小额外困难。

#text(size: 10.8pt, weight: "bold")[14.4.2 重建方法]
下面提出满足第14.4.1节讨论要求的重建算法。细节见[33]。

通过选择 $cal(F): X -> L^2(RR^m) in {cal(N), cal(N)_nu}$, $X = L^2(Omega, (RR))$,$Omega subset RR^m$，可选均匀性和/或支撑约束被纳入正演算子 $cal(F)$。因此若通过任何逆问题通用正则化方法反演 $cal(F)$ 执行 XPCI 图像重建(见第5章)，此类约束自动施加。为利用 $cal(N)$ 的 Fréchet 可微性(见第14.1.2.1节)和 XPCI 相对温和的非线性，我们选择第5章引入的正则化 Newton 方法：
#eqn("14.41")[$ h^(k+1) in arg min_(h in X) norm(cal(F)(h^k) + cal(F)'[h^k](h - h^k) - (I_"obs" - 1))_(L^2)^2 + alpha_k norm(h - h^0)_(H^s)^2 + R_(>= 0)(h, h^k), $]
#noind[对 $k = 0, 1, dots, k_"stop"$，初始猜测 $h^0 in X$(通常 $h^0 = 0$)、观测(含噪)全息图 $I_"obs"$ 和正则化参数 $alpha_k > 0$。]

注意我们在(14.41)使用标准平方 $L^2$ 范数作为数据保真项，因为平场修正全息图中数据误差统计缺少准确模型。平方 Sobolev 项 $alpha_k norm(h - h^0)_(H^s)^2$($norm(f)_(H^s)^2 := norm((1 + xi^2)^(s/2) dot cal(F)(f))_(H^s)^2$)施加(通过 $s >= 0$ 选择可调)迭代 $h^k$ 的光滑性并充当正则化子。最后，$R_(>= 0)(h, h^k)$ 是二次惩罚项，设计用于修正后续迭代 $h^(k+1)$ 中 $"Re"(h^k)$ 或 $"Im"(h^k)$ 的负值，细节见[33]。

数值算法中，(14.41)二次最小化问题的离散类似对图像 $h^* in CC^N$、数据 $I_"obs" in RR^M$ 和正演映射 $cal(F)_"dis": CC^N -> RR^M$ 通过共轭梯度法求解。$alpha_k$ 和 $k_"stop"$ 以高度自动化方式选择，详见[33]。

#text(size: 10.8pt, weight: "bold")[14.4.3 重建例子]
我们通过从单幅模拟含噪全息图(图14.3a)重建相位 $phi$ 和吸收 $mu$ 作为独立参数评估所提方法能力。所考虑测试情形在[33]详述，其中也考虑类似设置的真实数据例子。

真实相位图像 $phi$(图14.3b)由幅度 0.2 的大圆盘给出，而真实吸收图像 $0 <= mu <= 0.02$ 显示标志结构(图14.3c)。因此无均匀性约束适用，测试情形处于 XPCI 最具挑战、最不稳定的设置，已在第14.3.2节分析。特别回忆不利用进一步约束时图像重建非唯一。

数据用第14.4.2节正则化 Newton 方法重建，施加 $phi, mu$ 非负性以及支撑约束，只允许 $phi, mu$ 在图14.3b,c 蓝色虚线标记圆区域内非零。图14.3d,e 重建图像表明所提方法正确把圆盘结构归因于相位图像 $phi$，把标志图案归因于 $mu$，没有明显"混淆"迹象。 $mu$ 相比 $phi$ 整体较低重建质量是由于该参数信噪比较低，因为测试情形假设现实低吸收折射比 $beta/delta <= 0.1$。

那么为何与通常经验相反，这里从单幅全息图重建 $phi$ 和 $mu$ 都可行?圆支撑直径对应相对较低的(修正)菲涅耳数 $f approx 87$。根据第14.3.2节分析，这确保图像重建稳定性，详见[33]和[24，第6节]。通过施加支撑约束(和非负性)的能力，所提 Newton 型方法允许在实践中利用这一理论稳定性。

#figfile("14.3", [通过正则化 Newton 方法从单幅模拟全息图重建一般图像 $h = mu + i phi$(测试情形来自[33])。a 尺寸 $1920 times 1080$ 全息图。b, c 真实图像 $phi$ 和 $mu$(相关区域放大，即(a)中红虚线标记)。d, e 重建图像 $phi$ 和 $mu$，通过施加 $phi, mu$ 在(b)、(c)蓝虚线圈定圆区域内非负性和支撑得到], width: 90%)

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[14.5 用于 XPCT 的正则化 Newton-Kaczmarz-SART]]
最后一节提出 X 射线相位对比层析(XPCT)的 Newton 型重建方法，它是在先验约束灵活性和计算性能间的折中。注意该方法是全同时方法，如[30,31,34]也提出：三维物体参数 $delta, beta$ 直接从完整层析全息图序列恢复，而非先对每幅全息图单独重建二维图像 $phi, mu$。由此层析一致性作为额外约束施加在图像重建中，比较第14.1.1.1节。

把 $cal(F) in {cal(N), cal(N)_nu}$ 替换为第14.1.3节相应层析正演算子 $cal(F)_"PCT": X -> L^2(RR^2)^t; f -> (cal(F)(P_(theta_j)(f)))_(j=1)^t$, $X = L^2(Omega, (RR))$,$Omega subset RR^3$，第14.4.2节正则化 Newton 方法可容易适配求解 XPCT 逆问题：
#eqn("14.42")[$ cal(F)_"PCT"(f) approx (I_(theta_j)^"obs" - 1)_(j=1)^t quad "对" quad f = k beta + i k delta in X. $]
#noind[这在[2]中完成。然而 XPCT 中典型问题规模约 $10^9$ 维离散物体和数据空间，对计算时间和内存要求而言该法太大而不具竞争力。]

作为补救，我们用以利用 XPCT 问题(14.42)块结构的 Kaczmarz 型策略补充方法。思想是循环对不同层析入射方向 $theta_j$ 下测量全息图 $I_(theta_j)^"obs"$ 定义的小子问题 $I_(theta_j)^"obs" - 1 approx cal(F)(P_(theta_j)(f))$ 执行正则化 Newton 步：
#eqn("14.43")[$ f^(k+1) in arg min_(f in X) norm(cal(F)(P_(theta_(j_k))(f^k)) + cal(F)'[P_(theta_(j_k))(f^k)] P_(theta_(j_k))(f - f^k) - (I_(theta_(j_k))^"obs" - 1))^2 + alpha((1 - gamma) norm(f - f^k)_(L^2)^2 + gamma norm(nabla(f - f^k))_(L^2)^2) $]
#noind[对 $k = 0, 1, dots, t n_"stop" - 1$, $n_"stop" in NN$。参数 $alpha > 0$、$0 <= gamma <= 1$ 控制相对于前迭代 $f^k$ 的正则化和光滑化。]

形如(14.43)的迭代称为正则化 Newton-Kaczmarz [35]。相比整体(即非 Kaczmarz)方法的优势是算子块 $f -> cal(F)(P_(theta_j)(f))$ 求值计算量远小于总 XPCT 算子 $cal(F)_"PCT"$，允许高效计算迭代(14.41)。此外 Kaczmarz 型方法常表现快速初始收敛，通常一到两次数据循环后即达到良好重建，即 $n_"stop" in {1, 2}$。为促进收敛，数据块处理顺序 ${j_1, j_2, dots} subset {1, dots, t}$ 应选择使后续拟合方向 $theta_(j_k), theta_(j_(k+1))$ 差异尽可能大，我们通过遵循[36]的"多级方案"实现。

#text(size: 10.8pt, weight: "bold")[14.5.1 通过广义 SART 的高效计算]
虽然 Kaczmarz 策略减少了处理数据规模，迭代(14.41)仍涉及三维物体 $f$ 高维空间上的最小化问题。此外，若最小化迭代执行，每次迭代需要求值(离散)投影 $P_(theta_(j_k))$ 及其伴随 $P_(theta_(j_k))^*$(反投影)，两者通常计算成本远高于求值 XPCI 正演映射 $cal(F)$。

两个计算问题都可通过广义 SART(GenSART)方案计算迭代(14.41)解决，该方案在[38]中为更一般类层析 Kaczmarz 迭代引入：

#block(width: 96%, above: 0.4em, below: 0.8em, inset: 8pt, fill: luma(246))[
 #set par(first-line-indent: 0em, leading: 0.74em)
 #text(weight: "bold")[Newton-Kaczmarz 迭代的 GenSART:] \\
1. 前向投影：$p^k := P_(theta_(j_k))(f^k)$ \\
2. 投影空间优化($u_j = P_(theta_j)(1_Omega)$):
#eqn("14.44")[$ Delta p^k in arg min_(p in L^2(RR^2, (RR))) norm(cal(F)(p^k) + cal(F)'[p^k](u_(j_k) dot p) - (I_(theta_(j_k))^"obs" - 1))_(L^2)^2 + alpha((1 - gamma) norm(u_(j_k)^(1/2) dot p)_(L^2)^2 + gamma norm(u_(j_k)^(1/2) dot nabla p)_(L^2)^2) $]
3. 反投影更新：$f^(k+1) = f^k + P_(theta_(j_k))^*(Delta p^k)$
]

方法的主要好处是所需最小化被转到投影空间，即不再需在三维物体高维空间求解，而只在二维图像上求解。此外整个方案只需单次求值 $P_(theta_(j_k))$(1.)及其伴随 $P_(theta_(j_k))^*(3.)$，而优化(2.)不再涉及任何这些昂贵操作。

如 Kaczmarz 型方法标准做法，可通过在 GenSART 方案添加最后一步施加迭代 $f^(k+1)$(实部和虚部)非负性：$f^(k+1, >= 0) = max{0, "Re"(f^(k+1))} + i max{0, "Im"(f^(k+1))}$。

#text(size: 10.8pt, weight: "bold")[14.5.2 并行化与大规模实现]
正则化 Newton-Kaczmarz 经 GenSART 方案计算，很适合大规模计算且可高效并行实现。详见[29，第6.3节]，这里提最重要方面：
• 低内存需求：若反投影更新(3.)(以及可选非负性投影)实现为原地操作，整个 Newton-Kaczmarz 重建期间只需在内存保留单个三维数组(存储 $f^0, f^1, f^(1,>=0), f^2, dots$)。
• 并行化优化：由于优化步(2.)只作用于二维图像，其内存需求足够低，即使大规模数据也可在单个图形处理单元(GPU)执行。这允许该步高效并行实现。
• 并行化三维计算：三维物体 $f^k$ 上唯一操作是前向和反投影 $P_(theta_(j_k)), P_(theta_(j_k))^*$ 以及逐点算术。所有这些可容易并行且处理器间通信需求低。事实上可分布式实现 GenSART 方案：物体迭代 $f^k$ 可分成块，在整个重建期间由专用机器存储和管理。该性质允许在多 GPU 高效运行 Newton-Kaczmarz 重建。

#text(size: 10.8pt, weight: "bold")[14.5.3 重建例子]
我们评估用于冻干耐辐射奇球菌 XPCT 数据的 Newton-Kaczmarz 方法。实验数据集用第3章 GINIX 装置采集，由 641 幅尺寸 $2048 times 2048$ 的全息图组成，层析入射角 $theta = 0 degree, 0.25 degree, dots, 119 degree, 139 degree, 139.25 degree, dots, 180 degree$(每角一幅全息图)。三维层析数据(两个空间维和一个角维)的二维正交切片如图14.4a–c，强调 $theta = 119 degree$ 与 $theta = 139 degree$ 间缺失数据。

生物样品良好近似为纯相位物体，即假设吸收消失 $beta = 0$。此外样品定位在成像 $2048 times 2048$ 视场的小子域，如图14.4a–c 所示，即可施加支撑约束。

为比较，我们用不同方法重建 XPCT 数据：
1. CTF+FBP：对每幅全息图直接 CTF 反演，随后对恢复的 $delta$ 投影应用滤波反投影。
2. 线性 Kaczmarz：用(14.43)在单循环 $n_"stop" = 1$ 重建，使用线性化 XPCI 模型 $cal(F) = cal(S)_0$。施加重建 $delta$ 非负性及在中心 $512^3$ 体素立方体内支撑。
3. Newton-Kaczmarz：同(2.)，但用非线性模型 $cal(F) = cal(N)_0$。

通过重建 $512 times 512 times 512$ 体的二维正交切片如图14.4d–l。我们注意以下观察：
• 相比"CTF+FBP","线性 Kaczmarz"利用的额外约束大幅消除低频背景伪影(比较图14.4e–h)，从而使定量正确重建 $delta$ 成为可能。
• 虽然样品诱导相移中等，$phi_theta = k P_theta(delta) < approx 1$，转向非线性 XPCI 模型有显著效应：特别在图14.4h 中可见，相比图14.4i–l 非线性 Newton-Kaczmarz 重建，使用线性化模型在恢复物体密度中造成人为畸变。

因此，所提 Newton-Kaczmarz 方法的非线性和利用先验约束的能力在这里都被证明对准确重建成像细菌预期三维结构至关重要：细胞质含 blob 状包涵体(含 DNA)，每种化合物密度近似均匀。

#figfile("14.4", [用不同算法对耐辐射奇球菌的 XPCT 重建。行显示二维正交切片：a–c 641 幅 $2048 times 2048$ 像素全息图堆栈($x, y$：探测器坐标，$theta$：层析入射角);d–l 用不同方法重建物体体(d–f CTF 反演后 FBP 重建，g–i 线性 Kaczmarz,j–l Newton-Kaczmarz)。层析轴为 $y$ 轴。比例尺：1 µm。详见正文], width: 96%)

#refhead()
#refs-list(
 [1. Davidoiu, V., Sixou, B., Langer, M., Peyrin, F.: Nonlinear approaches for the single-distance phase retrieval problem involving regularizations with sparsity constraints. Appl. Opt. *52*(17), 3977–3986 (2013)],
 [2. Maretzke, S.: Regularized Newton methods for simultaneous Radon inversion and phase retrieval in phase contrast tomography (2015). arXiv:1502.05073],
 [3. Cloetens, P., Ludwig, W., Baruchel, J., Van Dyck, D., Van Landuyt, J., Guigay, J., Schlenker, M.: Holotomography: quantitative phase tomography with micrometer resolution using hard synchrotron radiation X-rays. Appl. Phys. Lett. *75*(19), 2912–2914 (1999)],
 [4. Hofmann, R., Moosmann, J., Baumbach, T.: Criticality in single-distance phase retrieval. Opt. Express *19*(27), 25881–25890 (2011)],
 [5. Krenkel, M., Toepperwien, M., Alves, F., Salditt, T.: Three-dimensional single-cell imaging with X-ray waveguides in the holographic regime. Acta Crystallogr. A *73*(4), 282–292 (2017)],
 [6. Langer, M., Cloetens, P., Guigay, J.P., Peyrin, F.: Quantitative comparison of direct phase retrieval algorithms in in-line phase tomography. Med. Phys. *35*(10), 4556–4566 (2008)],
 [7. Turner, L., Dhal, B., Hayes, J., Mancuso, A., Nugent, K., Paterson, D., Scholten, R., Tran, C., Peele, A.: X-ray phase imaging: demonstration of extended conditions for homogeneous objects. Opt. Express *12*(13), 2960–2965 (2004)],
 [8. Nugent, K.A.: X-ray noninterferometric phase imaging: a unified picture. J. Opt. Soc. Am. A *24*(2), 536–547 (2007)],
 [9. Jonas, P., Louis, A.: Phase contrast tomography using holographic measurements. Inverse Probl. *20*(1), 75 (2004)],
 [10. Walther, A.: The question of phase retrieval in optics. J. Mod. Opt. *10*(1), 41–49 (1963)],
 [11. Akutowicz, E.J.: On the determination of the phase of a Fourier integral, i. Proc. Am. Math. Soc., 179–192 (1956)],
 [12. Akutowicz, E.J.: On the determination of the phase of a Fourier integral, ii. Proc. Am. Math. Soc. *8*(2), 234–238 (1957)],
 [13. Fienup, J.: Phase retrieval algorithms: a personal tour. Appl. Opt. *52*(1), 45–56 (2013)],
 [14. Klibanov, M.V., Sacks, P.E., Tikhonravov, A.V.: The phase retrieval problem. Inverse Probl. *11*(1), 1 (1995)],
 [15. Luke, D.R.: Phase retrieval, what's new. SIAG/OPT Views News *25*(1), 1–5 (2017)],
 [16. Millane, R.: Phase retrieval in crystallography and optics. J. Opt. Soc. Am. A *7*(3), 394–411 (1990)],
 [17. Shechtman, Y., Eldar, Y.C., Cohen, O., Chapman, H.N., Miao, J., Segev, M.: Phase retrieval with application to optical imaging: a contemporary overview. IEEE Signal Proc. Mag. *32*(3), 87–109 (2015)],
 [18. Beinert, R.: One-dimensional phase retrieval with additional interference intensity measurements. Results Math. *72*(1–2), 1–24 (2017)],
 [19. Bendory, T., Beinert, R., Eldar, Y.C.: Fourier phase retrieval: uniqueness and algorithms. In: Compressed Sensing and its Applications, pp. 55–91. Springer (2017)],
 [20. Leshem, B., Xu, R., Dallal, Y., Miao, J., Nadler, B., Oron, D., Dudovich, N., Raz, O.: Direct single-shot phase retrieval from the diffraction pattern of separated objects. Nat. Commun. *7*, 10820 (2016)],
 [21. Raz, O., Leshem, B., Miao, J., Nadler, B., Oron, D., Dudovich, N.: Direct phase retrieval in double blind Fourier holography. Opt. Express *22*(21), 24935–24950 (2014)],
 [22. Maretzke, S.: A uniqueness result for propagation-based phase contrast imaging from a single measurement. Inverse Probl. *31*, 065003 (2015)],
 [23. Gabor, D., et al.: A new microscopic principle. Nature *161*(4098), 777–778 (1948)],
 [24. Maretzke, S., Hohage, T.: Stability estimates for linearized near-field phase retrieval in X-ray phase contrast imaging. SIAM J. Appl. Math. *77*, 384–408 (2017)],
 [25. Kalbfleisch, S., Neubauer, H., Krüger, S., Bartels, M., Osterhoff, M., Mai, D., Giewekemeyer, K., Hartmann, B., Sprung, M., Salditt, T.: The Göttingen holography endstation of beamline P10 at PETRA III/DESY. In: AIP Conference Proceedings, vol. 1365, pp. 96–99. AIP (2011)],
 [26. Salditt, T., Osterhoff, M., Krenkel, M., Wilke, R.N., Priebe, M., Bartels, M., Kalbfleisch, S., Sprung, M.: Compound focusing mirror and x-ray waveguide optics for coherent imaging and nano-diffraction. J. Synchrotron Rad. *22*(4), 867–878 (2015)],
 [27. Havin, V., Jöricke, B.: The Uncertainty Principle in Harmonic Analysis. Springer, Berlin (1994)],
 [28. Slepian, D., Sonnenblick, E.: Eigenvalues associated with prolate spheroidal wave functions of zero order. Bell Syst. Tech. J. *44*(8), 1745–1759 (1965)],
 [29. Maretzke, S.: Inverse problems in propagation-based X-ray phase contrast imaging and tomography: stability analysis and reconstruction methods. eDiss Uni Göttingen (2019)],
 [30. Kostenko, A., Batenburg, K.J., King, A., Offerman, S.E., van Vliet, L.J.: Total variation minimization approach in in-line X-ray phase-contrast tomography. Opt. Express *21*(10), 12185–12196 (2013)],
 [31. Ruhlandt, A., Salditt, T.: Three-dimensional propagation in near-field tomographic X-ray phase retrieval. Acta Crystallogr. A *72*(2) (2016)],
 [32. Maretzke, S.: Locality estimates for Fresnel-wave-propagation and stability of near-field X-ray propagation imaging with finite detectors. Inverse Probl. *34*(12), 124004 (2018)],
 [33. Maretzke, S., Bartels, M., Krenkel, M., Salditt, T., Hohage, T.: Regularized Newton methods for X-ray phase contrast and general imaging problems. Opt. Express *24*(6), 6490–6506 (2016)],
 [34. Ruhlandt, A., Krenkel, M., Bartels, M., Salditt, T.: Three-dimensional phase retrieval in propagation-based phase-contrast imaging. Phys. Rev. A *89*(3), 033847 (2014)],
 [35. Burger, M., Kaltenbacher, B.: Regularizing Newton-Kaczmarz methods for nonlinear ill-posed problems. SIAM J. Numer. Anal. *44*(1), 153–182 (2006)],
 [36. Guan, H., Gordon, R.: A projection access order for speedy convergence of ART (algebraic reconstruction technique): a multilevel scheme for computed tomography. Phys. Med. Biol. *39*(11), 2005 (1994)],
 [37. Andersen, A.H., Kak, A.C.: Simultaneous algebraic reconstruction technique (SART): a superior implementation of the ART algorithm. Ultrason. Imaging *6*(1), 81–94 (1984)],
 [38. Maretzke, S.: Generalized SART-methods for tomographic imaging. arXiv:1803.04726 (2018)],
)
]
