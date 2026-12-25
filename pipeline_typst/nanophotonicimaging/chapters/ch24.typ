#import "../template.typ": *
#chapter(24, "一维离散时间相位恢复")[
#chap-author[Robert Beinert、Gerlind Plonka]
#chap-affil[奥地利格拉茨大学数学与科学计算研究所；德国格廷根大学数值与应用数学研究所]

#block(width: 100%, above: 0.2em, below: 0.9em)[
 #set par(leading: 0.78em, spacing: 0.7em, first-line-indent: 0em)
 #text(weight: "bold")[摘要] 相位恢复问题历史悠久且内容丰富，在晶体学、天文学和激光光学等物理与工程领域有广泛应用。通常，相位恢复是从傅里叶变换的强度测量恢复实值或复值信号。若频域完整相位信息丢失，信号重建问题严重不适定并具有许多非平凡歧义。因此只能利用适当额外信号信息求解。我们限于从傅里叶强度进行一维离散时间相位恢复，特别考虑有限支撑信号。第一部分研究由此产生歧义的结构，并展示如何用给定傅里叶强度刻画它们。利用这些观察，第二部分研究对信号的不同先验假设，特别关注它们减少非平凡歧义甚至确保解唯一性的能力。特别考虑解信号非负性、时域中某些信号分量的额外幅度或相位，或频域中干涉测量的额外强度。最后把结果推广到强度测量来自 Fresnel 变换或分数 Fourier 变换等相位恢复问题。
]
#text(size: 9pt)[2010 数学主题分类：42A05 · 94A08 · 94A12 · 94A20]

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[24.1 引言]]
经典相位恢复问题通常面临从傅里叶变换强度测量恢复复值信号。此类恢复问题在晶体学[1–3]、天文学[4,5]和激光光学[6,7]等物理与工程中有许多有趣应用。特别参见第2章。没有关于未知信号的进一步信息，相位恢复问题高度歧义，使在解集中恢复真实解几乎无望。

本章考虑相位恢复问题的一维离散时间变体，限于恢复有限支撑长度复值信号。该问题解集可通过研究和分解相关自相关函数刻画，自相关函数与给定傅里叶强度平方一致，见[4,8,9]。作为该刻画结果，我们展示离散时间相位恢复问题歧义如何与真实解信号相关。平凡歧义由乘以单模常数、时间平移、反射和共轭造成。非平凡歧义本质上通过共轭由信号值定义的代数多项式的线性因子获得[8]。这些非平凡歧义数量本质上依赖给定强度结构[10]。

根据应用，可加入不同先验条件或关于未知信号的进一步信息以摆脱不想要的歧义。减少解集的一种方法是假设未知信号实值且非负。若原始信号表示强度或概率密度，通常采用非负条件，例如[3,4,11]。此外先验非负性被交替投影算法[5,11–13]或自适应多级 Gauss-Newton 方法[6]等多种数值方法利用。然而这里考虑的一维情形，非负约束非常不稳定[14]。特殊情形受限相位恢复问题可唯一求解。但许多情况非负假设可能根本不减少解集，或导致空解集。

有时如波前传感和激光光学[7]，还可获得未知信号本身幅度。所得时域附加幅度信息的受限一维相位恢复问题可用多级 Gauss-Newton 方法高效求解[6,15,16]。虽然这些数值方法某些情形工作良好，其稳定性强烈依赖给定傅里叶强度[17]。此外算法可能收敛到与真实解信号本质不同的近似解。基于这些数值观察，我们研究信号分量幅度知识能否保证唯一性。我们的发现意味着相关相位恢复问题对几乎所有有限长度信号唯一可解[8,18]。但也存在具有给定信号分量幅度的非唯一相位恢复问题实例[10]。关于解唯一性的结果可转移到时域附加相位信息的相位恢复问题[18]。

进一步减少解集或确保唯一性的方法是利用频域额外测量，这些测量来自未知真实信号与适当参考信号的干涉。若参考信号预先已知，离散相位恢复问题解集减少到至多两个不同信号[8,19,20]。在温和假设下，也可用未知参考信号保证唯一性[8,21–23]。除了采用与未知真实信号无关的已知或未知参考信号，也可用未知信号自身调制作为参考[24,25]。

经典相位恢复问题的一种推广是把离散时间傅里叶变换替换为其它信号变换。若把一维离散相位恢复问题限于固定支撑 ${0, dots, M-1}$ 信号(可表示为 $M$ 维向量)，则不同点 $omega_k in [-pi, pi]$ 处傅里叶强度 $|hat(x)(omega_k)|$ 可写为幅度 $|chevron.l x, v_k chevron.r|$，其中 $v_k := (e^(i omega_k m))_(m=0)^(M-1)$。若现在把傅里叶向量 $v_k$ 替换为 $CC^M$ 某框架元素，则问题变为如何选择框架向量以保证真实信号唯一恢复。该问题例如在[26–29]研究。把傅里叶变换替换为符号傅里叶变换或短时傅里叶变换的进一步推广分别在[30]和[31–33]研究，并见其中参考文献。

关于适当框架的傅里叶相位恢复问题推广常与真实信号在框架中稀疏表示的先验假设相伴。此类相位恢复问题已对剪切波框架[34]和平移不变 Haar 金字塔紧框架[35]研究。当然稀疏假设不限于框架表示。若真实信号稀疏性足够强，该先验条件也保证经典相位恢复问题唯一性，见[31]及其参考文献。此外真实信号稀疏性在尖峰和样条函数恢复[36,37]以及结构函数重建[38]中起关键作用。

本章组织如下。第一部分第24.2和24.3节更详细引入一维离散时间相位恢复问题，并通过适当分解自相关函数(傅里叶强度平方)导出整个解集刻画。利用该刻画展示每个歧义由真实信号卷积表示中因子的旋转、时间平移、共轭和反射造成。

第二部分第24.4–24.6节利用解集发现研究不同先验假设和信号额外信息保证未知真实信号唯一恢复的能力。特别研究三种先验假设：非负性，时域额外已知直接测量或强度测量，频域额外强度测量。频域测量来自真实信号与另一信号干涉。特别研究已知参考信号干涉、未知参考信号干涉以及未知解信号调制干涉。

最后第24.7节简要讨论离散时间相位恢复问题推广，其中傅里叶变换替换为所谓线性正则变换。线性正则变换覆盖 Fresnel 和分数 Fourier 变换等整类著名变换。由于这些变换结构，解集刻画和唯一性保证可容易转移到新设定。

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[24.2 离散时间相位恢复问题]]
相位恢复中心任务是从傅里叶变换测量强度恢复未知复值信号。换言之，我们完全丢失频域相位信息。虽然傅里叶变换本身是熟悉的等距同构，缺失相位显著阻碍重建过程，把相位恢复问题变成不适定二次逆问题。

本章考虑离散时间版本相位恢复问题：从傅里叶强度
#eqn("24.1")[$ abs(cal(F)[x](omega)) := abs(hat(x)(omega)) := abs(sum_(n in ZZ) x[n] e^(-i omega n)) quad (omega in RR) $]
#noind[恢复未知复值信号 $x := (x[n])_(n in ZZ)$。全章假设真实信号 $x$ 具有有限支撑，即只有有限多个分量 $x[n]$ 非零。称信号 $x$ 支撑长度 $N$，若存在整数 $n_0$ 使 $x[n_0]$ 和 $x[n_0 + N - 1]$ 非零且对所有 $n in.not {n_0, dots, n_0 + N - 1}$ 有 $x[n] = 0$。由于(24.1)指数和只有有限项，傅里叶强度 $|hat(x)|$ 总是良定义。]

傅里叶强度 $|hat(x)|$ 与 $x$ 的自相关信号 $a := (a[n])_(n in ZZ)$ 密切相关：
$ a[n] := sum_(k in ZZ) x[k] overline(x[k + n]) quad (n in ZZ). $
#noind[自相关信号系数共轭对称，即对所有 $n in ZZ$ 有 $a[n] = overline(a[-n])$。此外自相关信号支撑总是 ${-N+1, dots, N-1}$，其中 $N$ 再次表示原信号 $x$ 支撑长度，且不依赖真实信号 $x$ 非零元素实际位置。]

用自相关信号定义观察
$ |hat(x)(omega)|^2 = sum_(n in ZZ) sum_(k in ZZ) x[n] overline(x[k]) e^(-i omega (n-k)) = sum_(n in ZZ) sum_(k in ZZ) x[k] overline(x[k+n]) e^(-i omega n) = hat(a)(omega), $
#noind[其中 $hat(a)$ 称 $x$ 的自相关函数。因此相位恢复问题等价于从自相关信号 $a$ 恢复真实信号 $x$。由于自相关信号 $a$ 支撑 ${-N+1, dots, N-1}$，平方强度 $|hat(x)|^2$ 是 $N-1$ 次三角多项式，这意味着 $|hat(x)|$ 已完全由 $[-pi, pi)$ 中 $2N-1$ 个测量确定。为方便仍假设整个傅里叶强度已知。]

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[24.3 平凡与非平凡歧义]]
$x$ 在频域未知相位不能完全任意，因为平方傅里叶强度是三角多项式。但没有进一步信息，相位恢复问题从不唯一可解。出现的最简单歧义是
1. 旋转信号 $(e^(-i alpha) x[n])_(n in ZZ)$,$alpha in RR$,
2. 时间平移信号 $(x[n - n_0])_(n in ZZ)$,$n_0 in ZZ$，和
3. 反射共轭信号 $(overline(x[-n]))_(n in ZZ)$,
它们显然与真实信号 $x$ 具有相同傅里叶强度 $|hat(x)|$。由于这些信号与真实信号 $x$ 密切相关，称这些歧义平凡。

下面关注离散时间相位恢复问题所有非平凡解。给出显式刻画前，从以下观察开始。若真实信号 $x$ 可表示为卷积 $x = x_1 ast x_2$,
$ (x_1 ast x_2)[n] := sum_(k in ZZ) x_1[k] x_2[n-k] quad (n in ZZ), $
#noind[其中 $x_1$ 和 $x_2$ 是两个有限支撑信号，则傅里叶卷积定理蕴含信号]
#eqn("24.2")[$ (e^(-i alpha) x_1[n])_(n in ZZ) ast (x_2[n - n_0])_(n in ZZ) $]
#noind[($alpha in RR$,$n_0 in ZZ$)具有相同傅里叶强度 $|hat(x)|$。与平凡歧义不同，(24.2)构造信号可与原信号 $x$ 结构完全不同。本节将展示离散时间相位恢复中所有歧义——平凡与非平凡——都可写成(24.2)，即由适当卷积下各单因子旋转、时间平移、反射和共轭造成。]

为此，利用三角多项式 $a$ 与 $2N-2$ 次代数多项式 $P_a$ 密切相关导出给定自相关函数 $a$ 的适当分解：
#eqn("24.3")[$ P_a(z) := sum_(n=0)^(2N-2) a[n-N+1] z^n quad (z in CC). $]
#noind[更精确地有 $|hat(x)(omega)|^2 = hat(a)(omega) = e^(i omega (N-1)) P_a(e^(-i omega))$。下面称 $P_a$ 为与 $a$ 关联的代数多项式。]

由于共轭对称 $a[n] = overline(a[-n])$($n=0,dots,N-1$)，多项式 $P_a$ 共轭回文，这蕴含所有根以 $(gamma, overline(gamma)^(-1))$ 对出现，其中 $gamma$ 和 $overline(gamma)^(-1)$ 重数完全相同。此外单位圆上零点有偶数重数。因此关联多项式可写为
$ P_a(z) = a[N-1] product_(j=1)^(N-1) (z - gamma_j)(z - overline(gamma)_j^(-1)). $
#noind[利用恒等式]
#eqn("24.4")[$ abs((e^(-i omega) - gamma_j)(e^(-i omega) - overline(gamma)_j^(-1))) = |gamma_j|^(-1) |e^(-i omega) - gamma_j| |overline(gamma)_j - e^(i omega)| = |gamma_j|^(-1) |e^(-i omega) - gamma_j|^2, $]
#noind[得到分解]
$ hat(a)(omega) = |P_a(e^(-i omega))| = |a[N-1]| product_(j=1)^(N-1) abs((e^(-i omega) - gamma_j)(e^(-i omega) - overline(gamma)_j^(-1))) = |a[N-1]| product_(j=1)^(N-1) |gamma_j|^(-1) dot product_(j=1)^(N-1) |e^(-i omega) - gamma_j|^2, $
#noind[见例如[8,10,39]。]

现在 $hat(a)$ 的平方根给出有限支撑信号傅里叶变换，从而给出关于自相关函数 $a$ 的相位恢复问题解。交换(24.4)中 $gamma_j$ 与 $overline(gamma)_j^(-1)$ 角色，可显式构造问题进一步非平凡解。带着该思想，可刻画给定平方傅里叶强度 $|hat(x)|^2 = hat(a)$ 的离散时间相位恢复问题所有解 $x$。

#text(weight: "bold")[定理 24.1([8])] 设 $hat(a): RR arrow.r [0, infinity)$ 是 $N-1$ 次任意非负三角多项式。每个满足 $|hat(x)|^2 = hat(a)$ 的有限支撑信号 $x$ 的傅里叶变换可写为
#eqn("24.5")[$ hat(x)(omega) = e^(i(alpha - n_0 omega)) sqrt(|a[N-1]| product_(j=1)^(N-1) |beta_j|^(-1)) dot product_(j=1)^(N-1) (e^(-i omega) - beta_j), $]
#noind[其中 $alpha$ 是实数，$n_0$ 是整数，$beta_j$ 从关联多项式 $P_a$ 的零对 $(gamma_j, overline(gamma)_j^(-1))$ 中选择。]

定理24.1中平凡旋转歧义由因子 $e^(i alpha)$ 覆盖，时间平移歧义由 $e^(i n_0 omega)$ 覆盖。此外若真实信号 $x$ 对应零点集 ${beta_1,dots,beta_(N-1)}$，则反射共轭信号 $overline(x[-dot])$ 对应零点集 ${overline(beta)_1^(-1),dots,overline(beta)_(N-1)^(-1)}$。因此平凡反射共轭歧义也被覆盖。

利用频域所有歧义表示(24.5)，最终可展示相位恢复问题 $|hat(x)|^2 = hat(a)$ 每个非平凡解 $x$ 可由真实信号适当卷积分解描述。

#text(weight: "bold")[定理 24.2([8])] 设 $x$ 和 $y$ 是两个有限支撑离散时间信号且具有相同傅里叶强度 $|hat(x)|$。则存在两个有限支撑信号 $x_1$ 和 $x_2$ 使
$ x = x_1 ast x_2 quad "和" quad y = (e^(i alpha) x_1[-n])_(n in ZZ) ast (x_2[n - n_0])_(n in ZZ), $
#noind[其中 $alpha$ 是适当实数，$n_0$ 是适当整数。]

利用定理24.1所有解刻画，可对 $j=1,dots,N-1$ 选择 $beta_j = gamma_j$ 或 $beta_j = overline(gamma)_j^(-1)$，构造 $2^(N-1)$ 个零点集 ${beta_1,dots,beta_(N-1)}$，每个零点集确定 $|hat(x)|^2 = hat(a)$ 一个解 $x$。记住单位圆上所有零点反射对应相关信号反射共轭，因此最多有 $2^(N-2)$ 个不同非平凡解。

然而真正非平凡不同解 $x$ 数目可小得多，依赖可构造的不同零点集 ${beta_1,dots,beta_(N-1)}$ 数目。若所有零点位于单位圆，则所有 $j=1,dots,N-1$ 有 $gamma_j = overline(gamma)_j^(-1)$，因此解唯一。若某些零对 $(gamma_ell, overline(gamma)_ell^(-1))$ 有更高重数 $m_ell > 1$，类似观察成立，此时两两不同零点集数目相应减少。

#text(weight: "bold")[定理 24.3([10])] 设 $x$ 是有限支撑离散时间信号。又设 $L$ 是自相关函数 $a$ 关联多项式 $P_a$ 不位于单位圆上不同零对 $(gamma_ell, overline(gamma)_ell^(-1))$ 数目，$m_ell$ 是这些零对重数。精确恢复信号 $x$ 的相应相位恢复问题有
$ 1/2 product_(ell=1)^L (m_ell + 1) $
#noind[个非平凡歧义。]

#text(weight: "bold")[例 24.1] 相位恢复中实际非平凡歧义数强烈依赖自相关函数零点。例如由自相关函数
$ hat(a)(omega) = |P_a(e^(-i omega))| = abs(e^(-i omega) + 1/2)^4 abs(e^(-i omega) + 2)^4 abs(e^(-i omega) + e^(i pi/10))^(10) $
#noind[给出的相位恢复问题恰有三个非平凡不同解，即]
$ hat(x)_1(omega) = abs(e^(-i omega) - 1/2)^4 abs(e^(-i omega) + e^(i pi/10))^5, $
$ hat(x)_2(omega) = 1/2 abs(e^(-i omega) - 1/2)^3 abs(e^(-i omega) - 2) abs(e^(-i omega) + e^(i pi/10))^5, $
#noind[和]
$ hat(x)_3(omega) = 1/4 abs(e^(-i omega) - 1/2)^2 abs(e^(-i omega) - 2)^2 abs(e^(-i omega) + e^(i pi/10))^5. $
#noind[从 $1/2$ 到 $2$ 反射超过两个单位圆零点只产生由线性因子共轭造成的进一步平凡歧义。三个非平凡不同解 $hat(x)_1,hat(x)_2,hat(x)_3$ 绝对值与系数见图24.1。]

#figfile("24.1", [相位恢复问题 $hat(a)=|hat(x)|^2$ 恰有三个非平凡不同解，如例24.1，见[10]], width: 76%)

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[24.4 非负信号]]
如定理24.3所见，离散时间相位恢复问题解集通常由大量形状结构强烈不同的非平凡解组成。为在解集中恢复真实信号 $x$，必须依赖期望信号进一步先验知识。许多应用可假设未知信号实值非负，见例如[3,4,11]。因此研究：对给定自相关函数，存在多少个满足 $|hat(x)|^2 = hat(a)$ 的非平凡实值非负信号?换言之，$x$ 实值非负的先验假设能否帮助找到唯一解或至少本质减少非平凡歧义数?

现假设 $x$ 支撑 ${0,dots,N-1}$，所有 $n in {0,dots,N-1}$ 分量 $x[n]$ 实且非负。定理24.1表示(24.5)无旋转时间平移——$alpha=0$ 和 $n_0=0$——给出解
#eqn("24.6")[$ hat(x)(omega) = |a[N-1]|^(1/2) product_(j=1)^(N-1) |beta_j|^(-1/2) abs(e^(-i omega) - beta_j). $]
#noind[$x$ 非负性现在等价于代数多项式]
#eqn("24.7")[$ Q(z) := product_(j=1)^(N-1) (z - beta_j) $]
#noind[系数非负。由于零点 $beta_j$ 总非零， $Q$ 首项系数和常数项甚至必须严格正。此类代数多项式通常称正多项式。]

更仔细检查表明非负条件不总减少相位恢复问题非平凡歧义数。

#text(weight: "bold")[定理 24.4([14])] 设 $x$ 是有限支撑实值离散时间信号。若(24.6)中 $x$ 对应零点集 ${beta_1,dots,beta_(N-1)}$ 包含于左半平面，即所有 $j=1,dots,N-1$ 有 $"Re" beta_j < 0$，则相应相位恢复问题所有出现的实值非平凡歧义非负。

证明 由于(24.7)多项式 $Q$ 实值，零点 $beta_j$ 必须实或成共轭对 $(beta_j, overline(beta)_j)$。相应线性或二次因子形式为
$ (e^(-i omega) - beta_j) quad "或" quad (e^(-i omega) - beta_j)(e^(-i omega) - overline(beta)_j) = e^(-2i omega) - 2("Re" beta_j)e^(-i omega) + |beta_j|^2. $
#noind[由假设这些因子所有系数非负。因此多项式 $Q$ 所有系数也非负， $Q$ 因此总导致相位恢复问题非负解 $x$。]

#figfile("24.2", [相位恢复问题 $hat(a)=|hat(x)|^2$ 未约化非负解集，见[10]], width: 78%)

然而若定理24.4假设不满足，离散时间相位恢复问题非负非平凡歧义数通常减少。

#text(weight: "bold")[例 24.2] 图24.2、24.3和24.4显示非负限制下可能出现的不同情形。图24.2呈现可从自相关函数 $|hat(x)|^2$ 构造的所有非平凡解，其中 $x$ 是长度 6 标记信号，由零点集
$ {beta_1,dots,beta_5} := {-18/5, -5/2, -9/5, -6/5, -7/8} $
#noind[确定。如定理24.4所示，通过(24.6)构造的所有非平凡解实且非负。解集未呈现反射共轭信号。该例有 $2^4=16$ 个不同解，是定理24.3最大非平凡歧义数。]

第二个例子见图24.3，非负条件强到足以保证相位恢复问题唯一性。这里唯一非负解 $x_1$ 对应零点集
$ {beta_1,dots,beta_5} := {-3/2, -1/2 + 3/2 i, -1/2 - 3/2 i, 1 + i, 1 - i}. $
#noind[注意问题只有四个非平凡歧义，因为刻画(24.5)复零点还必须选为共轭对。]

最后例子图24.4中非负限制太强，因为相位恢复问题每个解都有一些负系数，意味着给定相位恢复问题不能由实值非负信号求解。图24.4b中信号 $x_1$ 对应零点集
$ {beta_1,dots,beta_5} := {1/2, -1/2 + 3/2 i, -1/2 - 3/2 i, 1 + i, 1 - i}. $

#figfile("24.3", [相位恢复问题 $hat(a)=|hat(x)|^2$ 的唯一非负解，见[10]], width: 78%)
#figfile("24.4", [相位恢复问题 $hat(a)=|hat(x)|^2$ 的空非负解集，见[10]], width: 78%)

由于代数多项式系数连续依赖零点集 ${beta_1,dots,beta_(N-1)}$，具有非零分量真实信号 $x$ 附近非负非平凡歧义数在零点集某(小)邻域保持不变。基于该观察可证明，由傅里叶强度和先验已知非负性唯一确定的信号，以及不能由这些条件唯一确定的信号，都不构成可忽略集合。不幸没有简单方法从给定强度数据判断非负先验条件是否有助于减少离散时间相位恢复问题歧义数。数学上可证明以下结果。

#text(weight: "bold")[定理 24.5([14])] 支撑 ${0,dots,N-1}$ 长度 $N>0$ 可唯一恢复至反射的实值离散时间信号集合，以及不能利用非负约束从其傅里叶强度唯一恢复的信号集合，都是无界集合且包含无限 Lebesgue 测度锥。

换言之，真实信号非负性不是保证相关一维相位恢复问题解唯一性的适当先验假设。

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[24.5 时域附加数据]]
在电子显微、波前传感和激光光学[6]等某些应用，可直接访问时域一个或多个信号值 $x[n]$ 或幅度 $|x[n]|$。为利用这些额外信息，需知道测量在真实信号支撑内位置。为简化下面考虑，限于有限离散时间信号 $x = (x[n])_(n in ZZ)$ 支撑 ${0,dots,N-1}$。这些信号可解释为 $CC^N$ 中复值向量 $x = (x[n])_(n=0)^(N-1)$。若 $x[0]$ 和 $x[N-1]$ 还非零，称信号 $x$ 支撑长度 $N$ 规范化。Xu 等已考虑除实值信号 $|hat(x)|$ 外端点 $x[N-1]$ 也已知的先验约束[40]，这几乎总强制唯一性。在[18]这些思想推广到给定时域幅度 $|x[n]|$ 或部分相位信息 $"arg"(x[n])$ 的离散时间相位恢复问题。

再次问题在于此类先验信息是否足以确定离散时间相位恢复问题唯一解(至平凡歧义)。

#text(size: 10.8pt, weight: "bold")[24.5.1 使用一个附加信号值]
为获启发思想，从以下问题开始：对给定 $N-1$ 次非负三角多项式 $hat(a)$(定理24.1)和给定常数 $C in CC$，约束相位恢复问题
#eqn("24.8")[$ |hat(x)|^2 = hat(a) quad "和" quad x[N-1] = C $]
#noind[有多少支撑 ${0,dots,N-1}$ 的非平凡解 $x$? 由定理24.1已知，至多存在 $2^(N-2)$ 个非平凡不同信号 $x = (x[n])_(n in ZZ)$ 具有傅里叶强度 $|hat(x)|^2 = hat(a)$。但其中多少个还满足边条件 $x[N-1] = C$?]

为回答，利用对(24.5)解结构知识。回忆 $hat(x)(omega) = sum_(n=0)^(N-1) x[n] e^(-i omega n)$，注意到(24.5)中 $n_0 = 0$ 时系数 $x[N-1]$ 为
$ x[N-1] = e^(i alpha) abs(|a[N-1]| product_(j=1)^(N-1) |beta_j|^(-1))^(1/2). $
#noind[因此导出一致性条件]
#eqn("24.9")[$ |C|^2 = |a[N-1]| product_(j=1)^(N-1) |beta_j|^(-1). $]
#noind[若该条件不满足，则没有满足边条件 $x[N-1]=C$ 的解信号。假设(24.9)对某零点集 ${beta_1,dots,beta_(N-1)}$ 满足，至少找到(24.8)一个解，其中 $alpha$ 按复值 $C$ 相位取。由定理24.1，所有进一步具有傅里叶强度 $|hat(x)|^2 = hat(a)$ 的解通过(24.5)表示中对某些指标 $j in {1,dots,N-1}$ 把零点从 $beta_j$ 反射到单位圆上 $overline(beta)_j^(-1)$ 获得。]

现假设确实存在(24.8)第二个解 $tilde(x)$ 满足(24.9)，并设 ${tilde(beta)_1,dots,tilde(beta)_(N-1)}$ 为(24.5)中相应零点集。则可不妨设相应零点由
$ tilde(beta)_j = cases(beta_j^(-1) & (j = 0,dots,L), beta_j & "否则") $
#noind[给出，其中某 $L in {1,dots,N-1}$。一致性条件(24.9)现在蕴含]
$ product_(j=1)^(N-1) |beta_j|^(-1) = product_(j=1)^L |beta_j| product_(j=L+1)^(N-1) |beta_j|^(-1), $
#noind[从而 $product_(j=1)^L |beta_j|^2 = 1$。因此可陈述以下定理。]

#text(weight: "bold")[定理 24.6([8])] 设 $x$ 是规范化支撑长度 $N$ 的复值离散时间信号，即 $x$ 为(24.5)形式且 $n_0 = 0$。则从傅里叶强度 $|hat(x)|$ 和信号值 $x[N-1]$ 恢复 $x$ 的约束相位恢复问题唯一可解当且仅当对 $B$ 的每个非空子集 $cal(B)$,
$ product_(beta_j in cal(B)) |beta_j|^2 != 1, $
#noind[其中 $B$ 表示 $x$ 相应零点集中不位于单位圆上的值集合。]

由于 $x$ 支撑规范化为 ${0,dots,N-1}$，且(24.5)中旋转因子 $alpha$ 由给定常数 $C$ 相位固定，没有旋转或平移造成的平凡歧义。此外反射共轭歧义不能出现，因为这里特别假设 $product_(j=1)^(N-1) |beta_j|^2 != 1$。把零点集简化到模不为 1 的零点，是因为单位圆上零点反射不导致进一步非平凡解。

#text(size: 10.8pt, weight: "bold")[24.5.2 使用信号附加幅度值]
下面推广(24.8)问题，假设除傅里叶强度 $|hat(x)|^2$ 外，还给定全部或至少部分幅度 $|x[n]|$($n=0,dots,N-1$)。具有这些约束的相位恢复问题例如在[6,15,16]考虑。[15]中寻找相位恢复解的数值方法基于多级 Gauss-Newton 方法。但这些算法不总稳定，有时重建与期望解不同的信号。

因此研究以下约束相位恢复问题解唯一性：对给定 $N-1$ 次非负三角多项式 $hat(a)$(定理24.1)和给定 $C>0$，约束相位恢复问题
#eqn("24.10")[$ |hat(x)|^2 = hat(a) quad "和" quad |x[N-1]| = C $]
#noind[有多少支撑 ${0,dots,N-1}$ 的非平凡解 $x$? 为刻画(24.10)解，可类似第24.5.1节进行。得到相同一致性条件(24.9)，但显然给定绝对值 $|x[N-1]|$ 不提供如何选择旋转因子 $e^(i alpha)$ 信息；因此不能消除旋转歧义。]

#text(weight: "bold")[推论 24.1([8])] 设 $x$ 是规范化支撑长度 $N$ 的复值离散时间信号，即 $x$ 为(24.5)形式且 $n_0 = 0$。则从傅里叶强度 $|hat(x)|$ 和绝对值 $|x[N-1]|$ 恢复 $x$ 的约束相位恢复问题唯一可解至旋转当且仅当对 $B$ 的每个非空子集 $cal(B)$,$product_(beta_j in cal(B)) |beta_j|^2 != 1$，其中 $B$ 表示 $x$ 相应零点集中不位于单位圆上的值集合。

在[18]推广这些观察到约束相位恢复问题
#eqn("24.11")[$ |hat(x)|^2 = hat(a) quad "和" quad |x[n]| = C $]
#noind[对某 $n in {0,dots,N-1}$。类似可导出一致性条件以及用自相关函数 $hat(a)$ 零点表示的条件，保证(24.11)解 $x$ 唯一至平凡歧义。但相应条件更复杂，需要广泛研究 $(N-1)$ 元初等对称多项式，它们由 Vieta 公式与真实信号 $x$ 分量相关。这些研究重要结果概括如下。]

#text(weight: "bold")[定理 24.7([18])] 设 $x$ 是规范化支撑长度 $N$ 的复值离散时间信号，$ell$ 是 0 到 $N-1$ 间任意整数。从傅里叶强度 $|hat(x)|$ 和绝对值 $|x[N-1-ell]|$ 恢复 $x$ 的相位恢复问题只要 $ell != (N-1)/2$ 就几乎总唯一可解至旋转。特别当 $ell=(N-1)/2$，重建几乎总唯一至旋转和共轭反射。

这里"几乎总"指允许进一步非平凡解的规范化支撑长度 $N$ 信号并集对应 $RR^(2N)$ 中有限多个代数簇并集，Lebesgue 测度零，见[18]。特别，若给定所有信号值幅度 $|x[n]|$($n=0,dots,N-1$)，几乎总获得唯一性。

#text(weight: "bold")[推论 24.2([10])] 设 $x$ 是规范化支撑长度 $N$ 的复值离散时间信号。从傅里叶强度 $|hat(x)|$ 和模 $(|x[n]|)_(n in ZZ)$ 恢复 $x$ 的相位恢复问题几乎总唯一可解至旋转。

显然推论24.2是定理24.7简单结果。但以下问题仍存在：知道全部幅度 $|x[n]|$($n=0,dots,N-1$)是否已足以获得约束问题 $|hat(x)|^2 = hat(a)$ 和 $|x[n]| = C_n$($n=0,dots,N-1$)唯一解至旋转歧义? 下面例子表明不幸并非如此。

#text(weight: "bold")[例 24.3] 考虑由相应零点
$ beta_1 := -1/2 - 1/2 i, quad beta_2 := -e^(-2 pi/3 i)(1+i), quad beta_3 := -e^(2 pi/3 i)(1+i) $
#noind[以及(24.5)表示中 $alpha=0$、$n_0=0$ 确定的复值信号 $x$。知道自相关函数 $hat(a)(omega)=|hat(x)(omega)|^2$($omega in RR$)和所有分量模 $|x[n]|$($n in ZZ$)，仍不能唯一恢复 $x$。该特定例子中找到至旋转三个非平凡解，见图24.5。]

可对所有问题维数 $N$ 构造具有几个非平凡解的进一步例子，见[10]。因此先验知道分量模强烈减少歧义集，但不能对每个信号保证唯一性(至平凡歧义)。

#figfile("24.5", [相位恢复问题 $hat(a)=|hat(x)|^2$ 给定模 $|x[n]|$($n=0,dots,3$)的三个非平凡解，如例24.3，见[10]], width: 78%)

用类似方法可研究时域附加幅度知识替换为时域先验相位信息的受限离散时间相位恢复问题。由于平凡旋转歧义，只有给定至少两个信号分量相位时才能期望减少非平凡解集。

#text(weight: "bold")[定理 24.8([18])] 设 $x$ 是规范化支撑长度 $N$ 的复值离散时间信号，$ell_1$ 和 $ell_2$ 是 0 到 $N-1$ 间不同整数。从傅里叶强度以及两个相位 $"arg" x[N-1-ell_1]$ 和 $"arg" x[N-1-ell_2]$ 恢复 $x$ 的相位恢复问题只要 $ell_1+ell_2 != N-1$ 就几乎总唯一可解。若 $ell_1+ell_2 = N-1$，则重建只唯一至共轭反射，除非 $ell_1$ 和 $ell_2$ 对应两个端点。

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[24.6 干涉测量]]
减少所考虑离散时间相位恢复问题歧义的另一种方法是利用额外参考测量 $|cal(F)[x+h]|$，其中 $h$ 是适当有限支撑参考信号。这里考虑两种情形：参考信号 $h$ 预先已知，或也未知。第一种情形将展示给定强度 $|cal(F)[x]|$ 和 $|cal(F)[x+h]|$ 的相应相位恢复问题至多两个非平凡解。若 $h$ 未知，假设给定傅里叶强度 $|cal(F)[x]|$、$|cal(F)[h]|$ 和 $|cal(F)[x+h]|$，并在适当边条件下展示唯一恢复结果。最后考察未知参考信号是真实信号 $x$ 自身调制版本特殊情形。

#text(size: 10.8pt, weight: "bold")[24.6.1 与已知参考信号干涉]
假设所考虑参考信号 $h=(h[n])_(n in ZZ)$ 有限支撑且完全预先已知。相应相位恢复问题则几乎唯一可解至多一个歧义，见[8,20]。

#text(weight: "bold")[定理 24.9([8])] 设 $x$ 和 $h$ 是两个有限支撑离散时间信号，其中非零参考信号 $h$ 预先已知。则信号 $x$ 可从傅里叶强度 $|cal(F)[x]|$ 和 $|cal(F)[x+h]|$ 恢复，至多一个歧义。若 $h$ 具有线性相位，该歧义平凡。

证明 设 $y=x+h$ 是未知信号 $x$ 与已知参考信号 $h$ 干涉。则 $y$ 是有限长度信号，已知傅里叶强度 $|cal(F)[y]|=|cal(F)[x+h]|$。进一步，记 $hat(x)(omega)=|hat(x)(omega)|e^(i phi(omega))$ 和 $hat(h)(omega)=|hat(h)(omega)|e^(i psi(omega))$，可得
$ |hat(y)(omega)|^2 = |hat(x)(omega)|^2 + |hat(h)(omega)|^2 + 2 "Re"(hat(x)(omega) overline(hat(h)(omega))) = |hat(x)(omega)|^2 + |hat(h)(omega)|^2 + 2 |hat(x)(omega)| |hat(h)(omega)| cos(phi(omega)-psi(omega)), $
#noind[因此对每个 $omega in RR$ 可提取相位差 $phi(omega)-psi(omega)$ 至符号和 $2pi$ 整数倍。由于相位 $phi$ 和 $psi$ 分段连续，存在开区间使符号处处为正或负。由于每个三角多项式由其开集上值完全确定，得出至多两个不同解。若把这两个解 $hat(x)$ 和 $hat(tilde(x))$ 写成 $hat(x)(omega)=|hat(x)(omega)|e^(i phi_1(omega))$ 和 $hat(tilde(x))(omega)=|hat(x)(omega)|e^(i phi_2(omega))$，则相位 $phi_1$ 和 $phi_2$ 相关为]
$ phi_1(omega)-psi(omega) = -phi_2(omega)+psi(omega)+2pi ell omega, $
#noind[即 $phi_2(omega) = -phi_1(omega)+2psi(omega)+2pi ell omega$。若参考 $h$ 具有线性相位，即相位 $psi(omega)=n_0 omega+alpha$($n_0 in ZZ$,$alpha in RR$)，则 $tilde(x)$ 是 $x$ 由支撑平移和旋转得到的平凡歧义。]

若信号 $h$ 不具线性相位，则如下例所示歧义 $tilde(x)$ 可非平凡不同。

#text(weight: "bold")[例 24.4] 考虑离散时间相位恢复问题从傅里叶强度 $|cal(F)[x]|$ 和 $|cal(F)[x+h]|$ 恢复真实信号
$ x := 1/128 (dots, 0, 55-15i, -84+87i, 34+82i, 204-120i, -16+16i, -96, 128, 0, dots), $
#noind[其中 $h$ 是已知参考信号]
$ h := (dots, 0, 0, 20-10i, 19-17i, -4-4i, 4-4i, 16, 0, dots). $
#noind[这里给指标 0 项加了下划线。由于 $h$ 不具线性相位(参见图24.6c)，由定理24.9可能存在进一步非平凡不同解，确实信号]
$ hat(tilde(x)) := 1/128 (dots, 0, 160-80i, -28-96i, -173+31i, 95-44i, 76+16i, -120-44i, 40-8i, 0, dots) $
#noind[产生相同傅里叶强度。信号和给定傅里叶强度见图24.6。]

#figfile("24.6", [离散时间相位恢复问题从傅里叶强度 $|cal(F)[x]|$ 和 $|cal(F)[x+h]|$ 恢复 $x$，其中 $h$ 是例24.4已知参考信号。除真实解 $x$ 外，非平凡歧义 $tilde(x)$ 是问题唯一进一步解，见[10]], width: 88%)

#text(size: 10.8pt, weight: "bold")[24.6.2 与未知参考信号干涉]
现考虑有限支撑信号 $h$ 也未知情形。对实信号，该问题已在[21]研究。对复信号，参考 Raz 等[22]工作，其中除下一定理三个傅里叶强度外，还使用形式 $|hat(x)(omega)+i hat(h)(omega)|$ 的第四强度恢复 $x$。理论上不需要该强度保证唯一性，但该额外信息允许导出显式解析解。

#text(weight: "bold")[定理 24.10([8])] 设 $x$ 和 $h$ 是两个有限支撑离散时间信号。若信号 $x$ 和 $h$ 相应零点集不相交，则两个信号 $x$ 和 $h$ 可从傅里叶强度 $|cal(F)[x]|$、$|cal(F)[h]|$ 和 $|cal(F)[x+h]|$ 唯一恢复至共同平凡歧义。

"共同平凡歧义"指可用相同单模常数 $e^(i alpha)$ 乘两信号 $x$ 和 $h$，或用相同整数 $n_0$ 平移两信号，或对两信号取反射共轭，所有这些作用不改变定理24.10给定傅里叶强度。定理详细证明参见[8]。证明主要部分大量基于定理24.2结果，其中展示每个具有傅里叶强度 $|cal(F)[tilde(x)]|=|cal(F)[x]|$ 和 $|cal(F)[tilde(h)]|=|cal(F)[h]|$ 的进一步解 $(tilde(x),tilde(h))$ 与真实解 $(x,h)$ 通过某分解相关：
$ hat(tilde(x))(omega) = e^(i alpha_1 + n_1 omega) hat(x)_1(omega) hat(x)_2(omega) quad "对" hat(x)(omega)=hat(x)_1(omega)hat(x)_2(omega) $
#noind[和]
$ hat(tilde(h))(omega) = e^(i alpha_2 + n_2 omega) hat(h)_1(omega) hat(h)_2(omega) quad "对" hat(h)(omega)=hat(h)_1(omega)hat(h)_2(omega) $
#noind[其中旋转 $alpha_1,alpha_2 in [-pi,pi)$、平移 $n_1,n_2 in ZZ$。随后利用信号乘积表示详细比较第三傅里叶强度 $|hat(x)(omega)+hat(h)(omega)|^2 = |hat(tilde(x))(omega)+hat(tilde(h))(omega)|^2$ 得出断言。]

若定理24.10假设违反且 $x$ 和 $h$ 在(24.5)表示定义零点集中有共同零点，则如下例可找到更多非平凡解。

#text(weight: "bold")[例 24.5] 想恢复例24.4中信号 $x$，其对应(24.5)表示零点集
$ {beta_1,dots,beta_6} := 1/4 {1+i, 3-2i, -3-i, -4+2i, 4+4i, 2-4i}. $
#noind[进一步选择参考信号 $h$，相应零点集]
$ {eta_1,dots,eta_5} := 1/4 {1+i, 4+4i, -4-3i, -4+2i, -4i}. $
#noind[若两信号都未知，必须从傅里叶强度 $|cal(F)[x]|$、$|cal(F)[h]|$ 和 $|cal(F)[x+h]|$ 恢复 $x$ 和 $h$。这里 $x$ 和 $h$ 相应零点集交集为 $1/4 {1+i, 4+4i}$，因此解唯一性不被定理24.10覆盖。确实，把两信号(24.5)表示中零点 $1/4(1+i)$ 和 $1/4(4+4i)$ 在单位圆反射，找到第二个非平凡解 $(tilde(x),tilde(h))$。两个解 $(x,h)$ 和 $(tilde(x),tilde(h))$ 见图24.7。]

#figfile("24.7", [离散时间相位恢复问题从傅里叶强度 $|cal(F)[x]|$、$|cal(F)[h]|$ 和 $|cal(F)[x+h]|$ 恢复 $x$ 和 $h$，其中 $h$ 是例24.5未知参考信号。除真实解 $(x,h)$ 外，非平凡歧义 $(tilde(x),tilde(h))$ 也是问题解，见[10]], width: 88%)

#text(size: 10.8pt, weight: "bold")[24.6.3 与调制信号干涉]
最后考虑未知参考信号是信号 $x$ 自身调制版本模型。对(周期)离散傅里叶变换的类似方法已在[25,41]研究。这里特别依赖[24]结果。离散时间相位恢复问题现可表述为：从傅里叶强度 $|hat(x)|$ 和一组干涉测量 $|cal(F)[x + e^(i alpha) e^(i mu dot) x]|$ 恢复有限支撑信号 $x$，其中调制和旋转由 $mu in RR$ 和 $alpha in [0,2pi)$ 描述。为保证唯一性，除傅里叶强度 $|hat(x)|$ 外只需两个额外干涉信号。

#text(weight: "bold")[定理 24.11([24])] 设 $x$ 是有限支撑长度 $N$ 离散时间信号。若 $mu$ 满足对所有 $k=1,dots,2N-1$ 有 $k mu not equiv 0 mod 2pi$，则信号 $x$ 可从傅里叶强度 $|hat(x)|$ 和两个干涉信号傅里叶强度
#text(size: 8.4pt)[$ abs(cal(F)[x + e^(i alpha_1) e^(i mu dot) x]) quad "和" quad abs(cal(F)[x + e^(i alpha_2) e^(i mu dot) x]) $]
#noind[唯一恢复至旋转歧义，其中 $alpha_1,alpha_2$ 是两个实数且对所有 $k in ZZ$ 满足 $alpha_1-alpha_2 != pi k$。]

证明 把未知傅里叶变换信号写成 $hat(x)(omega)=|hat(x)(omega)|e^(i phi(omega))$，只需恢复相位 $phi(omega)$ 求解给定相位恢复问题。第一个干涉信号傅里叶强度测量给出
#text(size: 8.4pt)[$ abs(cal(F)[x + e^(i alpha_1) e^(i mu dot) x]) = |hat(x)(omega) + e^(i alpha_1) hat(x)(omega-mu)|^2 = |hat(x)(omega)|^2 + |hat(x)(omega-mu)|^2 + 2|hat(x)(omega)||hat(x)(omega-mu)| cos(phi(omega-mu)-phi(omega)+alpha_1) $]
#noind[从而相对相位余弦]
$ cos(phi(omega-mu)-phi(omega)+alpha_1) = cos(alpha_1)cos(phi(omega-mu)-phi(omega)) - sin(alpha_1)sin(phi(omega-mu)-phi(omega)). $
#noind[类似可从第二干涉信号傅里叶强度测量提取 $cos(phi(omega-mu)-phi(omega)+alpha_2)$。由于对所有 $k in ZZ$ 有 $alpha_1-alpha_2 != pi k$，因此对每个 $omega in RR$ 可唯一确定相位差 $phi(omega-mu)-phi(omega)$。显然解只能恢复至旋转。取任意相位 $phi(omega_0)$，可计算相应相位 $phi(omega_0+k mu)$($k=0,dots,2N-1$)，从而计算傅里叶值 $hat(x)(omega_0+k mu)$。还需从这些傅里叶值恢复信号 $x$ 特别是未知支撑。由于支撑长度 $N$，傅里叶变换可写为]
$ hat(x)(omega) = e^(-i omega n_0) sum_(n=0)^(N-1) c_n e^(-i omega n) quad c_n := x[n+n_0]. $
#noind[用找到的傅里叶值得到方程组]
$ hat(x)(omega_0 + k mu) = sum_(n=0)^(N-1) [c_n e^(-i omega_0(n+n_0))] e^(-i k mu(n+n_0)) = sum_(n=0)^(N-1) d_n z_k^n, quad k=0,dots,2N-1, $
#noind[其中 $d_n := c_n e^(-i omega_0(n+n_0))$,$z_n := e^(-i mu(n+n_0))$。若对 $k=0,dots,2N-1$ 值 $omega_0+ k mu mod 2pi$ 两两不同，即所有 $k=1,dots,2N-1$ 有 $k mu$ 不是 $2pi$ 倍数，则该方程组可由 Prony 方法求解，见例如[42]。]

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[24.7 线性正则相位恢复]]
到目前假设频域给定测量来自傅里叶变换真实信号。这些测量可视为 Fourier 光学中所谓远场强度。本节简要研究问题：若把远场强度测量例如替换为近场强度测量——把傅里叶变换替换为 Fresnel 或分数 Fourier 变换——已建立唯一性保证如何变化?

离散时间 Fourier、分数 Fourier 和 Fresnel 变换是所谓线性正则变换特例。参考[43,44]，对实参数 $a,b,c,d$ 满足 $a d - b c = 1$ 且 $b != 0$，定义信号 $x := (x[n])_(n in ZZ)$ 的离散时间线性正则变换为
$ cal(C)_((a,b,c,d))[x](omega) := sum_(n in ZZ) x[n] K_((a,b,c,d))(omega,n), $
#noind[其中核 $K_((a,b,c,d))$ 为]
$ K_((a,b,c,d))(omega,t) := 1/sqrt(2 pi b) e^(-i pi/4) e^(i/2 ((a/b) t^2 - (2/b) omega t + (d/b) omega^2)). $
#noind[逆离散时间线性正则变换为]
$ cal(C)_((a,b,c,d))^(-1)[x][n] = integral_(-pi |b|)^(pi |b|) hat(x)(omega) overline(K_((a,b,c,d))(omega,n)) dif omega, $
#noind[见[43,44]。经典离散时间傅里叶变换 $cal(F)$ 与线性正则变换 $cal(C)_((0,1,-1,0))$ 只差乘性常数 $theta := theta(a,b,c,d) := 1/sqrt(2 pi b) e^(-i pi/4)$。离散时间 Fresnel 变换[45]和分数 Fourier 变换[46]分别由线性正则变换 $cal(C)_((1,1/(2alpha),0,1))$ 和 $cal(C)_((cos alpha,sin alpha,-sin alpha,cos alpha))$ 覆盖($alpha in RR$)。]

由于假设 $b != 0$，可把线性正则变换关于离散时间傅里叶变换改写为
#eqn("24.12")[$ cal(C)_((a,b,c,d))[x](omega) = theta(a,b,c,d) e^(i d/(2b) omega^2) cal(F)[x[dot] e^(i a/(2b) dot^2)](omega/b). $]
#noind[现考虑线性正则相位恢复问题：从线性正则变换强度 $|cal(C)_((a,b,c,d))[x]|$ 恢复有限支撑复值离散时间信号 $x := (x[n])_(n in NN)$。与傅里叶相位恢复问题类似，特别关注产生歧义和唯一性保证。用联系线性正则变换与离散时间傅里叶变换的替代表述(24.12)，容易看出恢复真实信号 $x$ 的线性正则相位恢复问题也由以下解决：]
1. 旋转信号 $e^(i alpha) x$,$alpha in RR$,
2. 平移信号 $e^(-i a n_0 dot / b) x[dot - n_0]$,$n_0 in ZZ$，和
3. 共轭反射信号 $e^(-i a dot^2/b) overline(x[-dot])$。
再次这些平凡歧义次要。

表示(24.12)意味从 $|cal(C)_((a,b,c,d))[x]|$ 恢复 $x$ 的线性正则相位恢复问题等价于从傅里叶强度 $|cal(F)[x[dot] e^(i a dot^2/(2b)])|$ 恢复信号 $(x[n] e^(i a n^2/(2b)))_(n in NN)$，可立即把定理24.1完整解集刻画转移到新设定。

#text(weight: "bold")[定理 24.12([44])] 设 $x$ 是有限支撑离散时间信号。则每个满足 $|cal(C)_((a,b,c,d))[y]| = |cal(C)_((a,b,c,d))[x]|$ 的有限支撑信号 $y$ 由
$ cal(F)[theta e^(i a/(2b) dot^2) y](omega) = e^(i(alpha + omega n_0)) sqrt(|a[N-1]| product_(j=1)^(N-1) |beta_j|^(-1)) dot product_(j=1)^(N-1) (e^(-i omega) - beta_j) $
#noind[刻画，其中 $alpha$ 是实数，$n_0$ 是整数，$beta_j$ 从关联多项式 $P_a$ 关于 $theta e^(i a dot^2/(2b)) x[dot]$ 自相关信号的零对 $(gamma_j, overline(gamma)_j^(-1))$ 中选择。]

有了平凡与非平凡歧义刻画，线性正则相位恢复问题也继承离散时间傅里叶相位恢复问题唯一性保证；因此若可访问时域进一步幅度或相位(参见第24.5节)，或有进一步干涉测量(参见第24.6节)，线性正则相位恢复解几乎总唯一(至平凡歧义)。

#text(weight: "bold")[致谢] 第一作者感谢奥地利科学基金(FWF)项目 P28858 资助。第一作者所属格拉茨大学数学与科学计算研究所是 NAWI Graz(http://www.nawigraz.at/)成员。

#refhead()
#refs-list(
 [1. Hauptman, H.A.: The phase problem of X-ray crystallography. Rep. Progr. Phys. *54*(11), 1427–1454 (1991)],
 [2. Kim, W., Hayes, M.H.: The phase retrieval problem in X-ray crystallography. In: IEEE International Conference on Acoustics, Speech and Signal Processing. Proceedings: ICASSP 91, May 14–17, vol. 3, pp. 1765–1768. IEEE Signal Processing Society (1991)],
 [3. Millane, R.P.: Phase retrieval in crystallography and optics. J. Opt. Soc. Am. A *7*(3), 394–411 (1990)],
 [4. Bruck, Y.M., Sodin, L.G.: On the ambiguity of the image reconstruction problem. Opt. Commun. *30*(3), 304–308 (1979)],
 [5. Dainty, J.C., Fienup, J.R.: Phase retrieval and image reconstruction for astronomy. In: Stark, H. (ed.) Image Recovery: Theory and Application, pp. 231–275. Academic Press, Orlando, Florida (1987)],
 [6. Seifert, B., Stolz, H., Donatelli, M., Langemann, D., Tasche, M.: Multilevel Gauss-Newton methods for phase retrieval problems. J. Phys. A, Math. Gen. *39*(16), 4191–4206 (2006)],
 [7. Seifert, B., Stolz, H., Tasche, M.: Nontrivial ambiguities for blind frequency-resolved optical gating and the problem of uniqueness. J. Opt. Soc. Amer. B Opt. Phys. *21*(5), 1089–1097 (2004)],
 [8. Beinert, R., Plonka, G.: Ambiguities in one-dimensional discrete phase retrieval from Fourier magnitudes. J. Fourier Anal. Appl. *21*(6), 1169–1198 (2015)],
 [9. Oppenheim, A.V., Schafer, R.W.: Discrete-Time Signal Processing. Prentice Hall Signal Processing Series. Prentice Hall, Englewood Cliffs, NJ (1989)],
 [10. Beinert, R.: Ambiguities in one-dimensional phase retrieval from Fourier magnitudes. Dissertation, University of Göttingen (2015)],
 [11. Fienup, J.R.: Reconstruction of an object from the modulus of its Fourier transform. Opt. Lett. *3*(1), 27–29 (1978)],
 [12. Adams, D., Martin, L.S., Seaberg, M.D., Gardner, D., Kapteyn, H., Murnane, M.: A generalization for optimized phase retrieval algorithms. Opt. Express *20*(22), 24778–24790 (2012)],
 [13. Bauschke, H.H., Combettes, P.L., Luke, D.: Hybrid projection-reflection method for phase retrieval. J. Opt. Soc. Am. A Opt. Image Sci. Vis. *20*(6), 1025–1034 (2003)],
 [14. Beinert, R.: Non-negativity constraints in the one-dimensional discrete-time phase retrieval problem. Inf. Inference *6*(2), 213–224 (2017)],
 [15. Langemann, D., Tasche, M.: Phase reconstruction by a multilevel iteratively regularized Gauss-Newton method. Inverse Probl. *24*(3), 035006 (2008)],
 [16. Langemann, D., Tasche, M.: Multilevel phase reconstruction for a rapidly decreasing interpolating function. Results Math. *53*(3–4), 333–340 (2009)],
 [17. Beinert, R.: Multilevel Gauss-Newton-Methoden zur Phasenrekonstruktion. Master's thesis, University of Göttingen (2013)],
 [18. Beinert, R., Plonka, G.: Enforcing uniqueness in one-dimensional phase retrieval by additional signal information in time domain. Appl. Comput. Harmon. Anal. *45*(3), 505–525 (2018)],
 [19. Kim, W., Hayes, M.H.: Iterative phase retrieval using two Fourier transform intensities. In: IEEE International Conference on Acoustics, Speech and Signal Processing. Proceedings: ICASSP 90, Apr 3–6, vol. 3, pp. 1563–1566. IEEE Signal Processing Society (1990)],
 [20. Kim, W., Hayes, M.H.: Phase retrieval using two Fourier-transform intensities. J. Opt. Soc. Am. A *7*(3), 441–449 (1990)],
 [21. Kim, W., Hayes, M.H.: Phase retrieval using a window function. IEEE Trans. Signal Process. *41*(3), 1409–1412 (1993)],
 [22. Raz, O., Dudovich, N., Nadler, B.: Vectorial phase retrieval of 1-D signals. IEEE Trans. Signal Process. *61*(7), 1632–1643 (2013)],
 [23. Raz, O., Schwartz, O., Austin, D., Wyatt, A.S., Schiavi, A., Smirnova, O., Nadler, B., Walmsley, I.A., Oron, D., Dudovich, N.: Vectorial phase retrieval for linear characterization of attosecond pulses. Phys. Rev. Lett. *107*(13), 133902 (2011)],
 [24. Beinert, R.: One-dimensional phase retrieval with additional interference measurements. Results Math. *72*(1), 1–24 (2017)],
 [25. Candès, E.J., Eldar, Y.C., Strohmer, T., Voroninski, V.: Phase retrieval via matrix completion. SIAM J. Imaging Sci. *6*(1), 199–225 (2013)],
 [26. Balan, R., Bodmann, B.G., Casazza, P.G., Edidin, D.: Painless reconstruction from magnitudes of frame coefficients. J. Fourier Anal. Appl. *15*(4), 488–501 (2009)],
 [27. Balan, R., Casazza, P.G., Edidin, D.: On signal reconstruction without phase. Appl. Comput. Harmon. Anal. *20*(3), 345–356 (2006)],
 [28. Bandeira, A.S., Chen, Y., Mixon, D.G.: Phase retrieval from power spectra of masked signals. Inf. Inference *3*(2), 83–102 (2014)],
 [29. Bodmann, B.G., Hammen, N.: Stable phase retrieval with low-redundancy frames. Adv. Comput. Math. *41*(2), 317–331 (2015)],
 [30. van Hove, P., Hayes, M.H., Lim, J.S., Oppenheim, A.V.: Signal reconstruction from signed Fourier transform magnitude. IEEE Trans. Acoust. Speech Signal Process. *ASSP 31*(5), 1286–1293 (1983)],
 [31. Bendory, T., Beinert, R., Eldar, Y.: Fourier phase retrieval: uniqueness and algorithms. In: Boche, H., Caire, G., Calderbank, R., März, M., Kutyniok, G., Mathar, R. (eds.) Compressed Sensing and Its Applications, pp. 231–275. Birkhäuser (2017)],
 [32. Nawab, S., Quatieri, T.F., Lim, J.S.: Algorithms for signal reconstruction from short-time Fourier transform magnitude. In: IEEE International Conference on Acoustics, Speech, and Signal. Proceedings: ICASSP 83, vol. 8, pp. 800–803. IEEE (1983)],
 [33. Nawab, S., Quatieri, T.F., Lim, J.S.: Signal reconstruction from short-time Fourier transform magnitude. IEEE Trans. Acoust. Speech Signal Process. *ASSP 31*(4), 986–998 (1983)],
 [34. Loock, S., Plonka, G.: Phase retrieval for Fresnel measurements using a shearlet sparsity constraint. Inverse Probl. *30*(5), 055005 (2014)],
 [35. Shi, B., Lian, Q., Chen, S.: Sparse representation utilizing tight frame for phase retrieval. EURASIP J. Adv. Signal Process. *96* (2015)],
 [36. Beinert, R., Plonka, G.: Sparse phase retrieval of one-dimensional signals by Prony's method. Front. Appl. Math. Stat. *3*(5) (2017)],
 [37. Ranieri, J., Chebira, A., Lu, Y.M., Vetterli, M.: Phase retrieval for sparse signals: uniqueness conditions (2013). Preprint, arXiv:1308.3058v2],
 [38. Beinert, R., Plonka, G.: Sparse phase retrieval of structured signals by Prony's method. PAMM. Proc. Appl. Math. Mech. *17*(1), 829–830 (2017)],
 [39. Fejér, L.: Über trigonometrische Polynome. J. Reine Angew. Math. *146*(2), 53–82 (1916)],
 [40. Xu, L., Yan, P., Chang, T.: Almost unique specification of discrete finite length signal: from its end point and Fourier transform magnitude. In: IEEE International Conference on Acoustics, Speech, and Signal Processing. Proceedings: ICASSP 87, vol. 12, pp. 2097–2100. IEEE (1987)],
 [41. Alexeev, B., Bandeira, A.S., Fickus, M., Mixon, D.G.: Phase retrieval with polarization. SIAM J. Imaging Sci. *7*(1), 235–66 (2014)],
 [42. Plonka, G., Tasche, M.: Prony methods for recovery of structured functions. GAMM-Mitt. *37*(2), 239–258 (2014)],
 [43. Wolf, K.B.: Integral Transforms in Science and Engineering. Plenum Press, New York (1979)],
 [44. Beinert, R.: Ambiguities in one-dimensional phase retrieval from magnitudes of a linear canonical transform. ZAMM Z. Angew. Math. Mech. *97*(9), 1078–1082 (2017)],
 [45. Gori, F.: Fresnel transform and sampling theorem. Opt. Commun. *39*(5), 293–297 (1981)],
 [46. Pei, S.C., Ding, J.J.: Relations between fractional operations and time-frequency distributions, and their applications. IEEE Trans. Signal Process. *49*(8), 1638–1655 (2001)],
)
]
