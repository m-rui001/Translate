#import "../style.typ": *


= 第39章　体积公式

本章给出一个四元数群协体积的公式，并展示它的许多应用。

== 39.1　▷陈述

我们在式 (35.1.5) 中看到，商空间 $op("SL")_2(bb(Z)) "∖" cal(H)^2$ 的双曲面积可以直接由基本域
$◊ = {z in cal(H)^2 : abs("Re" z) le 1/2 " and " abs(z) ge 1}$
计算为
#eqn("39.1.1")[$a r e a(op("SL")_2(bb(Z)) "∖" cal(H)^2) = a r e a(◊) = integral_◊ frac(d x d y, y^2) = frac(pi, 3).$]

事实上，给定富克斯群或克莱因群 $Gamma$，商空间 $Gamma "∖" cal(H)$（其中 $cal(H) = cal(H)^2, cal(H)^3$，分别对应两种情形）的双曲面积或体积，可以不借助基本域而直接计算：它由产生 $Gamma$ 的序与四元数代数的算术不变量给出。

首先，我们考虑四元数代数定义在 $bb(Q)$ 上这一已颇有意义的情形。

#thm("39.1.2")[
设 $B$ 是一个判别式为 $D$ 的 $bb(Q)$ 上的四元数代数，且 $O subset.eq B$ 是一个极大序。设 $Gamma_1^0(D) subset.eq op("PSL")_2(bb(R))$ 是与约化范数为 $1$ 的单位群 $P O^1 = O^1/{-1,1}$ 相联系的富克斯群。

那么
#eqn("39.1.3")[$a r e a(Gamma_1^0(D) "∖" cal(H)^2) = frac(pi, 3) varphi(D),$]
其中
#eqn("39.1.4")[$varphi(D) := p r o d_(p|D)(p - 1) = D p r o d_(p|D)(1 - frac(1, p)).$]
]

回忆一下，判别式 $D in bb(Z)$ 是一个正的无平方因子整数，因此函数 $varphi$ 就是欧拉 φ 函数。取 $D = 1$，定理 39.1.2 即得式 (39.1.1)。

#ex("39.1.5")[
回忆第 38.1 节中的情形 $X_1^0(6)$。我们验证，由基本域计算的双曲面积与定理 39.1.2 中的公式一致：
$a r e a(X_1^0(6, 1)) = frac(pi, 3) varphi(6) psi(1) = frac(2 pi, 3).$
]

式 (39.1.3) 与艾希勒质量公式（定理 25.3.15）颇为相似。事实上，证明方法相同，都涉及序 $O$ 的 ζ 函数。对于定号四元数代数，单位群是有限的，我们曾用定理 26.2.12 将质量与 ζ 函数的留数联系起来（尤其参见命题 26.5.10）；而对于不定四元数代数，要在一般情形下完成这一计算，则需要处理一个多变量积分，其求值过程类似于命题 26.2.18 的证明（交换情形），这并不是一个令人期待的前景。尽管如此，Shimizu [Shz65, 附录] 曾在全实域 $F$ 上用 ζ 函数作过这类直接论证。

我们更倾向于使用伊代尔方法；我们已经计算出归一化的 Tamagawa 测度 $tau_1(B^1 "∖" B^1) = 1$（见定理 29.11.3），而这个数恰好包含了我们需要的一切！将它与双曲商空间的体积联系起来，计算要简单得多：我们将在第 39.3 节中完成这一步。

以下记号将在全文中使用。

*39.1.6.* 设 $F$ 是一个数域，其次数为 $n = [F : bb(Q)]$，有 $r$ 个实位和 $c$ 个复位，因而 $r + 2c = n$。设 $B$ 是一个判别式为 $D$ 的 $F$ 上的四元数代数，并且在 $t$ 个实位处分裂。假设 $B$ 是不定的（即 $t + c > 0$）。

令 $R = bb(Z)_F$ 为 $F$ 的整数环。设 $O subset.eq B$ 是一个约化判别式为 $N$ 且局部范数极大的 $R$-序。令
$cal(H) := (cal(H)^2)^t times (cal(H)^3)^c$
并令
$Gamma_1(O) subset.eq op("PSL")_2(bb(R))^t times op("PSL")_2(bb(C))^c$
为作用于 $cal(H)$ 上、与 $O$ 的约化范数为 $1$ 的单位群 $P O^1 = O^1/{-1,1}$ 相联系的离散群。

对于满足 $p mid N$ 且 $Nm(p) = q$ 的素理想 $p$，令 $(O | p) in {-1, 0, 1}$ 为艾希勒符号（定义 24.3.2），并令
$lambda(O, p) := frac(1 - Nm(p)^(-2), 1 - (O | p) Nm(p)^(-1)).$
也就是说，
$lambda(O, p) = cases(1 + 1/q & "若 " (O | p) = 1, 1 - 1/q & "若 " (O | p) = -1, 1 - 1/q^2 & "若 " (O | p) = 0.)$

#thm("39.1.8", title: [主定理])[
使用 39.1.6 中的记号，有
#eqn("39.1.9")[$vol(Gamma_1(O) "∖" cal(H)) = frac(2(4 pi)^t, (4 pi^2)^r (8 pi^2)^c) zeta_F(2) d_F^(3/2) Nm(N) p r o d_(p|N) lambda(O, p).$]
]

主定理 39.1.8 将在主定理 39.3.1 中证明。由于 $zeta_F(2) approx 1$，对于签名 $r, s, t$ 固定的代数 $B$，我们可以粗略估计
$vol(Gamma_1(O)) approx d_F^(3/2) Nm(d i s c r_d O).$ <label>

*39.1.11.* 式 (39.1.9) 中的常数因子这样写是为了便于记忆；将其展开可得
$frac(2(4 pi)^t, (4 pi^2)^r (8 pi^2)^c) = frac(1, 2^(2r+3c-2t-1) pi^(2r+2c-t)).$

注意，式 (39.1.9) 的右端与 $O$ 所属亏格中的序的选择无关，因为它只依赖于 $O$。

#rem("39.1.12")[
如果 $O$ 不是局部范数极大的，则需像式 (39.2.10) 那样插入因子 $[R_p^times : nrd(O_p^times)]$ 来修正公式；由于 $R_p^times subset.eq O_p^times$，我们有 $R_p^(times 2) subset.eq nrd(O_p^times)$，所以每个这样的因子至多为 $2$。
]

主定理 39.1.8 的一个重要特例是 $O$ 为艾希勒序的情形，它推广了定理 39.1.2。

#thm("39.1.13")[
设 $O = O_0(M)$ 是一个层为 $M$ 的艾希勒序，且 $disc B = D$，因此 $N = D M$。记 $Gamma_1^0(M) = Gamma_1(O)$，并令 $Gamma_1(1)$ 为与包含 $O_0(M)$ 的极大序 $O(1)$ 相联系的群。那么
$vol(Gamma_1^0(M) "∖" cal(H)) = frac(2(4 pi)^t, (4 pi^2)^r (8 pi^2)^c) zeta_F(2) d_F^(3/2) varphi(D) psi(M),$
其中
#eqn("39.1.14")[$varphi(D) = \#(bb(Z)_F / D)^times = Nm(D) p r o d_(p|D)(1 - frac(1, Nm(p))), quad psi(M) = [Gamma_1(1) : Gamma_1^0(M)] = Nm(M) p r o d_(p^e||M)(1 + frac(1, Nm(p))).$]
]

我们用 $p^e || M$ 表示 $p^e$ 恰好整除 $M$，即 $ord_p(M) = e$；在定义 $psi$ 时，乘积取遍 $M$ 的所有素数幂因子。

特别地，当 $O$ 是极大序时，$M = R$ 且 $psi(M) = 1$。

#rem("39.1.15")[
定理 39.1.13 通常归功于 Borel [Bor81]，他是在假设 $tau_1(B^1 "∖" B^1) = 1$ 的条件下推导出该定理的；这个假设极不平凡！
]

#ex("39.1.16")[
令 $Gamma_1 = op("PSL")_2(bb(Z)[i])$。那么
$vol(X_1) = frac(2, 8 pi^2) 4^(3/2) zeta_F(2) = frac(2, pi^2) zeta_F(2) = 0.3053 dot dot dot.$

这与我们用基本域所作的计算一致（见 36.6.8）。对于导子为 $4$ 的特征 $chi$（见 36.6.14），有
$frac(2, pi^2) zeta_F(2) = frac(2, pi^2) zeta(2) L(2, chi) = frac(1, 3) L(2, chi).$
]

== 39.2　体积计算的准备

本节为体积公式的证明预先进行若干计算。

设 $F$ 是判别式为 $d_F$ 的数域，$B$ 是判别式为 $D = disc B$ 的 $F$ 上四元数代数，且 $O subset.eq B$ 是一个序。证明的关键依据是定理 29.11.3 给出的等式
#eqn("39.2.1")[$tau_1(B^1 "∖" B^1) = 1.$]

我们将通过分离有限位以及无穷位中实分歧位的贡献，把体积 (39.2.1) 转化为所需的形式：剩下的就是我们所求的轨形的体积，随后再将其从阿代尔体积重新归一化为标准双曲体积。

定义
$hat(O) := hat(O) times B_infinity subset.eq hat(B).$

于是
$hat(O)^1 = {gamma in hat(O)^times : nrd(gamma) = 1} = hat(O)^times c a p hat(B)^1$
并且
$O^1 = O^1 times B_infinity^1.$

现在我们使用一个重要假设：假设 $B$ 是不定的。$B$ 不定这一假设是必要的，否则甚至无法得到一个非平凡空间 $cal(H) = (cal(H)^2)^t times (cal(H)^3)^c$ 供该群作用！$B$ 定号的情形已在艾希勒质量公式的证明中处理（主定理 25.3.19）。

*39.2.2.* 根据强逼近定理（推论 28.5.12），我们有 $B^1 = B^1 hat(O)^1$。因此，自然包含映射
$hat(O)^1 "∖" O^1 arrow.r B^1 "∖" B^1$
也是满射，因而是同构。于是由式 (39.2.1) 得
#eqn("39.2.3")[$tau_1(hat(O)^1 "∖" O^1) = tau_1(B^1 "∖" B^1) = 1.$]

我们有一个嵌入 $O^1 arrow.r B_infinity^1$，因此
#eqn("39.2.4")[$1 = tau_1(hat(O)^1 "∖" O^1) = tau_1(hat(O)^1) tau_(1,infinity)(O^1 "∖" B_infinity^1).$]

*39.2.5.* 如果 $O$ 是极大序，那么由式 (29.7.25) 有
$ tau_1(hat(O)^1) = p r o d_p tau_(1,p)(hat(O)_p^1) = |d_F|^(-3/2) zeta_F(2)^(-1) p r o d_(p in Ram(B))(Nm(p) - 1)^(-1),$
从而
#eqn("39.2.6")[$tau_1(hat(O)^1)^(-1) = |d_F|^(3/2) zeta_F(2) varphi(D).$]

因此由式 (39.2.6) 可得
#eqn("39.2.7")[$tau_(1,infinity)(O^1 "∖" B_infinity^1) = d_F^(3/2) zeta_F(2) varphi(D).$]

*39.2.8.* 一般而言，若 $cal(O) subset.eq cal(O)'$ 且 $cal(O)'$ 是极大序，则
$ tau_1(cal(O)'^1) = [cal(O)'^1 : cal(O)^1] tau_1(cal(O)^1) ，$
因此同理有

#eqn("39.2.9")[$tau_1^infinity(cal(O)^1 backslash B^1_infinity) = d_F^(3/2) zeta_F(2) phi(D) [cal(O)'^1 : cal(O)^1].$]

若 $cal(O)$ 是局部范数极大的，则进一步有

#eqn("39.2.10")[$[cal(O)'^1 : cal(O)^1] = [cal(O)'^times : cal(O)^times]$]

并且由引理 26.6.7，令 $N = d i s c r_d cal(O)$，得到

#eqn("39.2.11")[$phi(D) [cal(O)'^times : cal(O)^times] = product_(p | N) [cal(O)'_p : cal(O)_p] lambda(cal(O), p) = Nm(N) product_(p | N) lambda(cal(O), p),$]

如式 (26.6.8)。

接下来，我们将 $SL_2(bb(R))$ 和 $SL_2(bb(C))$ 上的测度与相应的 $bb(H)^2$ 和 $bb(H)^3$ 上的测度联系起来。

*39.2.12.* 回忆对称空间的识别

#eqn("39.2.13")[$bb(H)^2 arrow.r SL_2(bb(R)) / SO(2).$]

双曲平面 $bb(H)^2$ 配备双曲测度 $mu$，这是在 $PSL_2(bb(R))$ 作用下不变的唯一测度；群 $SL_2(bb(R))$ 配备 Haar 测度 $tau_1$，它在 $SL_2(bb(R))$ 的左作用下也不变。因此，识别 (39.2.13) 将这两个测度联系起来，相差一个常数 $v(SO(2))$；该常数为 $SO(2)$ 赋予总测度（即对其 Haar 测度作归一化）。对 $bb(H)^3$ 和 $SU(2)$ 也同样成立，对应常数为 $v(SU(2))$。

#lem("39.2.14")[$ v(SO(2)) = pi quad "且" quad v(SU(2)) = 8 pi^2. $]

*证明.* 可以通过计算一个相容的积分来求出相关常数，但我们更倾向于引用一个双方都已算出的例子。考虑 $SL_2(bb(Z))$ 在 $SL_2(bb(R))$ 上作用的一个在 $SO(2)$ 作用下不变的基本域；例如，可以通过 (39.2.13) 将 $PSL_2(bb(Z))$ 在 $bb(H)^2$ 上作用的一个基本域提升得到。这里 $SL_2(bb(Z))$ 与 $PSL_2(bb(Z)) = SL_2(bb(Z)) / { -1, 1 }$ 之间的差别，令人恼火地变得重要！我们有
$PSL_2(bb(Z)) backslash bb(H)^2 = PSL_2(bb(Z)) backslash SL_2(bb(R)) / SO(2)$；
若令 $SO(2)_2 approx SO(2) / { -1, 1 }$ 表示旋转群，使其作用角度为 $2 theta$ 而非 $theta$，则可以从 $PSL_2(bb(Z))$ 提升到 $SL_2(bb(Z))$，并且

$PSL_2(bb(Z)) backslash SL_2(bb(R)) / SO(2) = SL_2(bb(Z)) backslash SL_2(bb(R)) / SO(2)_2,$

在相容的度量下，这给出

#eqn("39.2.15")[$v(SO(2)) = 2 v(SO(2)_2) = 2 frac(tau_1(SL_2(bb(Z)) backslash SL_2(bb(R))), mu(PSL_2(bb(Z)) backslash bb(H)^2)).$]

分母为 $mu(SL_2(bb(Z)) backslash bb(H)^2) = pi / 3$，由 (35.1.5) 得到；分子为 $tau_1(SL_2(bb(Z)) backslash SL_2(bb(R))) = zeta(2) = pi^2 / 6$，由 (39.2.9) 得到。代入后计算得

#eqn("39.2.16")[$v(SO(2)) = 2 frac(pi^2 / 6, pi / 3) = pi.$]

类似地，

#eqn("39.2.17")[$v(SU(2)) = 2 frac(tau_1(SL_2(bb(Z)[i]) backslash SL_2(bb(C))), mu(PSL_2(bb(Z)[i]) backslash bb(H)^3)) = 2 frac(4^(3/2) zeta_(bb(Q)(i))(2), (2 / pi^2) zeta_(bb(Q)(i))(2)) = 8 pi^2$]

由例 39.1.16 和 (39.2.9) 得到。$square$

== 39.3　体积公式的推导

现在我们利用 Tamagawa 测度的计算（定理 29.11.3、式 (39.2.1)），按照 Borel [Bor81, 7.3] 的方法，建立体积公式（主定理 39.1.8）。

我们沿用 39.1.6 中的记号，特别地，令 $n = [F : bb(Q)]$，且 $F$ 有 $r$ 个实位和 $c$ 个复位，$B$ 在 $t$ 个实位处分裂。$B$ 是不定的，故 $t + c > 0$；并且 $cal(O) subset.eq B$ 是一个局部范数极大的序。为方便起见，我们重述该公式。

#thm("39.3.1", title: [主定理])[$ vol(Gamma_1(cal(O)) backslash bb(H)) = frac(2 (4 pi)^t, (4 pi^2)^r (8 pi^2)^c) zeta_F(2) d_F^(3/2) Nm(N) product_(p | N) lambda(cal(O), p). $]

*证明.* 总结上一节的内容，我们从 $tau_1(B^1 backslash B^1)$ 出发，利用强逼近得到 $tau_1(cal(O)^1 backslash cal(O)^1) = 1$；再将其分解为有限部分与无穷部分，有限部分用序来计算，无穷部分则为

#eqn("39.3.3")[$cal(O)^1 backslash B^1_infinity = cal(O)^1 backslash product_(v | infinity) B_v^1 approx (product_(v in Omega) B_v^1) times (cal(O)^1 backslash product_(v | infinity, v n o t i n Omega) B_v^1).$]

每一项都对体积有所贡献。对于第一个乘积中的各项，对每个 $v in Omega$（共 $r - t$ 个）有 $B_v^1 approx H^1$；由引理 29.5.9，我们算得 $tau_1(H^1) = 4 pi^2$。对于其余各项，我们使用测度之间的比较公式（引理 39.2.14），并且还要处理因 $Gamma_1(cal(O))$ 来自 $P O^1 / { -1, 1 }$ 而产生的同一个因子 $2$。综合这些结果，分解式 (39.3.3) 给出体积

#eqn("39.3.4")[$tau_1^infinity(cal(O)^1 backslash B^1_infinity) = frac(1, 2) (4 pi^2)^(r-t) pi^t (8 pi^2)^c vol(Gamma_1 backslash bb(H)) = frac((4 pi^2)^r (8 pi^2)^c, 2 (4 pi)^t) vol(Gamma_1 backslash bb(H)).$]

由 (39.2.9) 和 (39.3.4) 得到

#eqn("39.3.5")[$vol(Gamma_1 backslash bb(H)) = frac(2 (4 pi)^t, (4 pi^2)^r (8 pi^2)^c) tau_1^infinity(cal(O)^1 backslash B^1_infinity) backslash = frac(2 (4 pi)^t, (4 pi^2)^r (8 pi^2)^c) d_F^(3/2) zeta_F(2) phi(D) [cal(O)'^1 : cal(O)^1].$]

最后，局部指数的计算 (39.2.11) 完成证明。$square$

#rem("39.3.6")[$ F $ 是函数域，或 $Gamma$ 是 $S$-算术群时，也可以采用类似的证明；但在这两种情形下，仍需假设 $B$ 对某个合适的集合 $S$ 是 $S$-不定的（该集合在上文中起到阿基米德位的作用）。]

#ex("39.3.7")[$ F $ 是全实域，且取 $B = M_2(F)$、$cal(O) = M_2(Z_F)$。则 $bb(H) = (bb(H)^2)^n$，并且
$ vol(Gamma_1(cal(O)) backslash bb(H)) = frac(2 zeta_F(2) (4 pi)^n, (4 pi^2)^n) d_F^(3/2) = frac(2 zeta_F(2), pi^n) d_F^(3/2). $]

== 39.4　亏格公式

本节将体积公式（主定理 39.3.1）应用于富克斯群的特殊情形，并将其推广为 Shimura 曲线亏格的公式。

我们沿用原有记号，但现在专门讨论 $c = 0$ 且 $t = 1$ 的情形：特别地，$F$ 是全实域，且 $B$ 是不定的。因此，$Gamma = Gamma_1(cal(O)) subset.eq PSL_2(bb(R))$ 是一个富克斯群。

我们假设 $cal(O)$ 是一个水平为 $M$ 的艾希勒序。

*39.4.1.* 回忆 37.7，令 $(g; e_1, dots, e_k; delta)$ 为 $Gamma$ 的特征。则 $Y(Gamma)$ 的亏格为 $g$；它有 $k$ 个阶为 $e_1, dots, e_k in bb(Z)_(ge 2)$ 的椭圆循环，对应于 $Y(Gamma)$ 上阶数各异的圆锥点；并且有 $delta$ 个抛物循环，对应于 $Y(Gamma)$ 的尖点。除非 $B = M_2(bb(Q))$（即经典模曲线的情形），否则 $delta = 0$。

由命题 37.7.4，

$mu(Y(Gamma)) = 2 pi (2g - 2 + sum_(i=1)^k (1 - 1 / e_i) + delta).$

将其稍作改写。对 $q in bb(Z)_(ge 2)$，令 $m_q$ 表示阶为 $q$ 的椭圆循环个数。于是

#eqn("39.4.2")[$frac(mu(Y(Gamma)), 2 pi) = 2g - 2 + sum_(q ge 2) m_q (1 - 1 / q) + delta,$]

且此和为有限和。

数 $m_q$ 由二次序嵌入四元数序的嵌入数决定，详见第 30 章。

*39.4.3.* 令 $q in bb(Z)_(ge 2)$。假设 $m_q > 0$，则 $cal(O)^1$ 有一个阶为 $2q$ 的极大有限子群 $chevron.l gamma chevron.r subset.eq cal(O)^1$。于是域 $K_q = F(zeta_(2q)) supset F$ 是一个二次域扩张，且 $K_q arrow.r B$；其中 $zeta_(2q)$ 是一个本原 $2q$ 次单位根，并且由 $gamma$ 和 $bar(gamma)$ 给出两个最优嵌入
$S = F(gamma) sect cal(O) arrow.r cal(O)$。
反过来，对每个嵌入 $phi: K_q arrow.r B$，我们关联序 $S = phi(K_q) sect cal(O)$ 和有限子群 $S^times_"tors" subset.eq cal(O)^1$。

因此存在一个二对一映射

$ {cal(O)^1 "-" "共轭类：最优嵌入" phi: S arrow.r cal(O), quad S^times_"tors" = 2q} \
arrow.r {Gamma "的阶为" 2q "的椭圆循环"}.$

"用" 30.3.10 "的记号""，""我们已证明"

#eqn("39.4.4")[$m_q = frac(1, 2) sum_(K_q supset.eq S supset.eq R[zeta_(2q)], \# S^times_"tors" = 2q) m(S, cal(O); cal(O)^1).$]

"下一个主要要素是选择性理论""，""见第" 31 "章""。"

*39.4.5.* "我们断言" $K_q$ "不满足选择性条件" $(O S)$"，""该条件定义于" 31.1.6"。""若" $cal(O)$ "是艾希勒序""，""我们可以应用命题" 31.2.1 "和条件" (a)"：""由于" $F$ "是全实域而" $K_q$ "是全虚域""，""且" $B$ "在一个实位处分裂""，""条件" (a) "不成立""。"

"因此""，""由主定理" 31.1.7(a)"，"$Gen cal(O)$ "不是最优选择性的""。""由推论" 31.1.10"，""对每个" $R$-"序" $S subset.eq K_q$"，""有"

#eqn("39.4.6")[$m(S, cal(O); cal(O)^times) = frac(h(S), [R^times : S^times]) \# Cl_Omega(R) m(S, cal(O); cal(O)^times).$]

"这里我们用到了" $ \# Cl_s(cal(O)) = \# Cl_Omega(R)$（"由推论" 28.5.17 "得到"）"。"

"阿代尔嵌入数" $m(S, cal(O); cal(O)^times)$ "是若干"（"有限个"）"局部嵌入数的乘积""，""由" 30.7.1 "给出""，""其计算见第" 30.6 "节""。"

"我们还需要一个联系单位与类数的引理""。"

#lem("39.4.7")[$ [R^times_(>Omega 0) : R^times^2] = 2 [Cl_Omega(R) : Cl(R)]. $]

*"证明".* "指数" $[R^times_(>Omega 0) : R^times^2]$ "与" $S$ "无关""，""它与类数的关系如下""。""对每个实位" $v$"，""定义"
$sgn_v: F^times arrow.r { -1, 1 }$
"为实符号" $sgn_v(a) = sgn(v(a))$"。""令"

$sgn_Omega: F^times arrow.r { -1, 1 }^Omega,quad a mapsto (sgn_v(a))_v$

"收集各位" $v in Omega$ "处的符号""。""于是有正合列"

#eqn("39.4.8")[$1 arrow.r { -1, 1 }^Omega / sgn_Omega(R^times) arrow.r Cl_Omega(R) arrow.r Cl(R) arrow.r 1,$]

"其中左侧的映射由如下方式诱导""：""将" ${ -1, 1 }^Omega$ "中的符号组映到任意一个具有相应符号的" $a in F^times$ "所生成的主理想""。"

"还有第二个"（"平凡的"）"正合列"

#eqn("39.4.9")[$1 arrow.r R^times_(>Omega 0) / R^times^2 arrow.r R^times / R^times^2 arrow.r^(sgn_Omega) { -1, 1 }^Omega arrow.r { -1, 1 }^Omega / sgn_Omega(R^times) arrow.r 1$]

"它是由初等阿贝尔" $2$-"群"（"或" $bb(F)_2$-"向量空间"）"组成的""。""将" (39.4.9) "与" (39.4.8) "合并""，""并注意到由狄利克雷单位定理有" $[R^times : R^times^2] = 2^r$"，""而由假设有" $ \# Omega = r - 1$"，""我们得到"

$[R^times_(>Omega 0) : R^times^2] = 2^(r - \# Omega) [Cl_Omega(R) : Cl(R)] = 2 [Cl_Omega(R) : Cl(R)]. square$

#defn("39.4.10")["对于二次" $R$-"序" $S subset.eq K$"，哈塞单位指数定义为"
$ Q(S) := [op("Nm")_(K|F)(S^times) : R^(times 2)]. $
"由于" $S^times$ "和" $R^times$ "的" $bb(Z)$-"秩相同，我们有" $Q(S) < infinity$"。"]

#rem("39.4.11")["哈塞" [H a s s52, Sät z e 14–29] "证明了许多关于" $Q(bb(Z)_K)$ "的定理，其中包括" $Q(bb(Z)_K) le 2$"；另见" W a s h i n g t o n [W a s97, T h e o r e m 4.12]"。"]

"现在我们可以用一种简化的方式写出椭圆周期数" $m_q$"。"

#prop("39.4.12")[$
m_q = sum_(S subset K_q, \#S^times_"tors" = 2q) frac(h(S), h(R) Q(S)) m(S, O; O^times),
$
"其中" $h(R) = \# Pic R$"，且" $h(S) = \# Pic S$"。"]

*"证明".* "从式" (39.4.4) "开始，我们有"

#eqn("39.4.13")[$m_q = frac(1, 2) sum_(S subset K_q, \#S^times_"tors" = 2q) m(S, O; O^1).$]"由引理" 30.3.14"，"

#eqn("39.4.14")[$m(S, O; O^1) = m(S, O; O^times) [op("nrd")(O^times) : op("nrd")(S^times)].$]"由于" $B$ "是不定的，由推论" 31.1.11 "可知" $op("nrd")(O^times) = R^times_(> Omega_0)$"。由引理" 39.4.7"，"

$b r a c k e t.l R^times_(> Omega_0) : R^(times 2) b r a c k e t.r = 2 b r a c k e t.l Cl_Omega R : Cl R b r a c k e t.r$"。"

"因此"

#eqn("39.4.15")[$[op("nrd")(O^times) : op("nrd")(S^times)]
= [R^times_(> Omega_0) : R^(times 2)] [R^(times 2) : op("nrd")(S^times)]
= frac(2[Cl_Omega R : Cl R], Q(S)).$]"将式" (39.4.6) "和式" (39.4.15) "代入式" (39.4.14)"，得到"

#eqn("39.4.16")[$m(S, O; O^1)
= m(S, O; O^times) [op("nrd")(O^times) : op("nrd")(S^times)]
= frac(h(S)[R^times_(> Omega_0) : R^(times 2)], 2 \#Cl_Omega R) m(S, O; O^times)
= frac(h(S), h(R) Q(S)) m(S, O; O^times).$]"最后，将式" (39.4.16) "代入式" (39.4.13)"，并约去因子" $2$"，即得所求。"□

#cor("39.4.17")["志村曲线的签名只依赖于判别式" $D$ "和水平" $M$"。"]

*"证明".* "这里的不确定性对应于水平为" $M$ "的艾希勒序的选择以及分裂实位的选择；当" $F = bb(Q)$ "时，这两种选择都没有不确定性。因此可以假设" $Gamma$ "没有抛物周期。此时只需注意，椭圆周期数的公式"（"命题" 39.4.12）"只依赖于" $O$"。"□

#ex("39.4.18")["作为命题" 39.4.12 "的一个特例，假设" $N = D M$ "与" $q$ "互素。那么如例" 30.7.5 "所示，我们有"
$ m_q = p r o d_(p | D) (1 - (K_q / p)) p r o d_(p | M) (1 + (K_q / p)) sum_(S subset K_q, \#S^times_"tors" = 2q) frac(h(S), Q(S)). $]

"现在我们已经具备给出志村曲线公式所需的所有要素。"

#thm("39.4.19")["设" $Y_1(O) = Gamma_1(O) backslash H^2$"。那么" $Y_1(O)$ "是一个属为" $g$ "的轨形，其中"

#eqn("39.4.19")[$2g - 2 = frac(4 zeta_F(2) d_F^(3/2) phi(D) psi(M), (4 pi^2)^r) - sum_(q ge 2) m_q (1 - frac(1, q)),$]"其中" $m_q$ "由命题" 39.4.12 "给出。"]

*"证明".* "将体积公式"（"主定理" 39.3.1）"与式" (39.4.2) "合并即可。"□

$F = bb(Q)$ "的特殊情形本身也很重要。"

#thm("39.4.20")["设" $D = op("disc") B > 1$"，且令" $O subset.eq B$ "为水平为" $M$ "的艾希勒序，其中" $N = D M = op("discrd") O$"，"$D$ "无平方因子且" $gcd(D, M) = 1$"。那么" $X_1(O) = Gamma_1(O) backslash H^2$ "是一个属为" $g$ "的轨形，其中"
$ 2g - 2 = frac(phi(D) psi(M), 6) - frac(m_2, 2) - frac(2m_3, 3), $
"嵌入数在例" 30.7.7 "中已计算："
$ m_2 = m(bb(Z)[i], O; O^times) = cases(p r o d_(p | D) (1 - (-4 / p)) p r o d_(p | M) (1 + (-4 / p)) & "若 " 4 n o t i n M, 0 & "若 " 4 in M), $
$ m_3 = m(bb(Z)[omega], O; O^times) = cases(p r o d_(p | D) (1 - (-3 / p)) p r o d_(p | M) (1 + (-3 / p)) & "若 " 9 n o t i n M, 0 & "若 " 9 in M). $]

#ex("39.4.21")["设" $D = 6$ "且" $M = 1$"，因此我们处于定理的情形。此时" $m_2 = m_3 = 2$"，并且"
$ 2g - 2 = frac(phi(6), 6) - frac(2, 2) - frac(2 dot 2, 3) = -2 $"，"
"所以" $g = 0$"；这证实了" $X_1(O)$ "的签名为" $(0; 2, 2, 3, 3)$"，与" 37.9.10 "中的结果一致。"]

== "习题"

#exer("39.1")["设" $F$ "是曲线" $X$ "上的函数域，"$X$ "定义在" $bb(F)_q$ "上且属为" $g$"。设" $B$ "是" $F$ "上的四元数代数。"

(a) "设" $v in P l F$ "是" $B$ "中分裂的位。令" $S = {v}$"，"$R = R(S)$"，并设" $O subset.eq B$ "是一个" $R$-"序。令" $T$ "为与" $B_v tilde.eq op("Mat")_2(F_v)$ "对应的" B r u h a t–T i t s "树。通过嵌入" $iota : B arrow.r B_v$"，证明群" $Gamma_1(O) = P iota(O^1)$ "通过左乘作用在" $T$ "上，且它是一个以适当方式作用的离散群。"

(b) "继续" (a) "的设定，用第" 39.3 "节的方法计算" $Gamma_1(O) backslash T$ "的测度。"]

#exer("39.2")["将上一题推广如下：设" $F$ "是一个整体域，"$B$ "是" $F$ "上的四元数代数，"$S$ "是一个合格集合，并假设" $B$ "是" $S$-"不定的。令" $R = R(S)$"，并设" $O subset.eq B$ "是一个" $R$-"序。定义一个对称空间" $H$"，使得" $P O^1$ "在其上作为离散群以适当方式作用，并计算" $Gamma_1(O) backslash H$ "的测度。"]
