#import "../style.typ": *


= 第42章　超奇异椭圆曲线

在上一章中，我们说明了定定四元数代数 $B$ 中某个序的勃兰特矩阵包含丰富的算术信息。在 $disc B = p$ 为素数的特殊情形下，勃兰特矩阵与超奇异椭圆曲线理论之间还有一个更加优美的联系，其来源是如下重要结果：在 $F_p$ 上的超奇异椭圆曲线范畴，与一个固定极大序 $O subset.eq B$ 中的右理想范畴等价。本章将为具有更多代数曲线背景的读者探讨这一重要联系。

== 42.1　超奇异椭圆曲线

本节简要回顾椭圆曲线理论中我们所需的内容；更一般的参考文献见 Silverman [Sil2009]。设 $F$ 为一个域，$F^"al"$ 为其代数闭包。

#defn("42.1.1")[椭圆曲线是一个光滑射影曲线（维数为 $1$ 的簇），其亏格为 $1$，并且配备一个有理点。每条椭圆曲线 $E$ 都同构于由如下仿射方程所对应的射影曲线：
$ E: y^2 + a_1 x y + a_3 y = x^3 + a_2 x^2 + a_4 x + a_6, $
其中 $a_i in F$。]

#defn("42.1.2")[同源 $phi: E arrow.r E'$ 是有 pointed 曲线之间的一个非常值态射；这样的映射自动是满射，也是群同态，并以标记点为单位元。]

设 $Hom(E,E')$ 表示在 $F$ 上定义的从 $E$ 到 $E'$ 的同源所组成的集合；如果需要允许在更大的域上定义的同源，我们也相应扩张椭圆曲线的定义域。于是，$Hom(E,E')$ 是一个无挠 $Z$-模，其秩至多为四。令 $End(E) := Hom(E,E)$ 为 $E$ 的自同态环，并令 $End(E)_Q := End(E) tensor_Z Q$ 为自同态代数。

*42.1.3.* 对于每个非零同源 $phi: E arrow.r E'$，存在一个对偶同源 $phi^v e e: E' arrow.r E$，使得 $phi^v e e compose phi$ 和 $phi compose phi^v e e$ 分别等于次数 $deg phi in Z_(>0)$ 的乘法映射作用于 $E$ 和 $E'$。特别地，对偶映射 $v e e$ 是 $End(E)$ 上的一个标准对合，并且是正的（见 8.4.1）；因此，$Q$-代数 $End(E)_Q := End(E) tensor_Z Q$ 是一个除环。特别地，对于所有非零 $phi in End(E)$，有
#eqn("42.1.4")[$phi^(-1) = frac(1, deg phi) phi^v e e$]

从现在起，设 $E$ 为定义在 $F$ 上的椭圆曲线。

#lem("42.1.5")[椭圆曲线 $E$ 的自同态代数 $End(E)_Q$ 或者是 $Q$，或者是一个虚二次域 $K$，或者是一个定义在 $Q$ 上的定四元数代数。]

*证明.* 应用定理 3.5.1 可知，$End(E)_Q$ 或者是 $Q$，或者是一个二次域，或者是一个除四元数代数。然后由例 8.4.2 可知，当且仅当 $End(E)_R$ 是 $R$、$C$ 或 $H$ 时，对合是正的。因此在第二种情形中，我们必须得到一个虚二次域；在第三种情形中，我们必须得到一个定四元数代数。□

*42.1.6.* 在引理 42.1.5 的几种可能性中，如果 $End(E^"al")_Q$ 是一个四元数代数，则称 $E$ 为超奇异的。

关于超奇异椭圆曲线的处理，见 Silverman [Sil2009, §V.3]。

#prop("42.1.7")[若 $E$ 是超奇异的，则 $char F = p > 0$。此外，以下条件等价：

(i) $E$ 是超奇异的；

(ii) $E[p](F^"al") = {0}$；以及

(iii) 映射 $[p]: E arrow.r E$ 是纯不可分的，并且 $j(E) in F_(p^2)$。

若 $F$ 是有限域，则这些条件还等价于

(iv) $op("trd")(phi) = phi + phi^v e e equiv 0 (mod p)$，其中 $phi: E arrow.r E$ 是 Frobenius 自同态。]

*证明.* 见 Silverman [Sil2009, V.3.1]。□

*42.1.8.* 通常可以将关于超奇异椭圆曲线的问题化归到基域 $F$ 为 $F_(p^2)$ 的情形，具体如下：根据命题 42.1.7(iii)，若 $E$ 是超奇异的，则 $E$ 在 $F^"al"$ 上同构于一个定义在 $F_(p^2)$ 上的曲线 $E$。

下面的基本结果归功于 Deuring [Deu41]；我们给出 Lenstra [Len96, §3] 所给证明的一个版本。

#thm("42.1.9")[设 $E$ 是定义在 $F$ 上的椭圆曲线，并设 $r k_Z End(E) = 4$。则 $B = End(E)_Q$ 是一个在 $p = char F$ 和 $infinity$ 处分歧的 $Q$ 上四元数代数，而 $End(E)$ 是 $B$ 中的极大序。

特别地，若在 $F$ 上有 $dim End(E) = 4$，则 $E$ 的所有自同态自动都定义在 $F$ 上。]

*证明.* 令 $O = End E subset.eq B = End(E)_Q$。设 $n > 0$ 且与 $p$ 互素。则有同构 [Sil2009, Corollary III.6.4(b)]
$ E[n] = E[n](F^"al") tilde.eq Z/n Z oplus Z/n Z $
（作为阿贝尔群），并且这个阿贝尔群的自同态环为
$ End E[n] tilde.eq M_2(Z/n Z) 。$

我们断言，结构映射 $O/n O arrow.r End E[n]$ 是单射；换言之，$E[n]$ 是一个忠实的 $O/n O$-模。事实上，设 $phi in O$ 湮灭 $E[n]$；由于 $n$ 的乘法映射是可分的，根据椭圆曲线的同态定理 [Sil2009, Corollary III.4.11]，存在 $psi in O$ 使得 $phi = n psi$，故 $phi equiv 0 in O/n O$，从而证明了单射性。然而，由于
$ \#O/n O = \# End E[n] = n^4, $
结构映射实际上是同构。

由于 $O$ 是自由 $Z$-模，有
$ O_l := O tensor_Z Z_l = O tensor_Z lim_(n arrow.r infinity) Z/l^n Z tilde.eq lim_(n arrow.r infinity) O/l^n O. $

上一段中的结构同构关于 $l$ 的幂彼此相容，因此结合上一行得到 $Z_l$-代数同构
$ O_l tilde.eq lim_(n arrow.r infinity) End E[l^n] = End_(Z_l) E[l^infinity] tilde.eq M_2(Z_l), $
从而特别地，$O_l$ 是极大序，且 $B_l tilde.eq M_2(Q_l)$，所以 $B$ 在 $l$ 处分裂。

由于 $B$ 是定的，由分类定理（主定理 14.1.3，等价于二次互反律）可知
$ Ram(B) = {p, infinity}, $
因此 $B_p$ 是 $Q_p$ 上的除代数。

最后，我们证明 $O_p$ 是极大序。对于 $phi in O$ 为同源，令 $deg_i phi$ 为 $phi$ 的不可分次数，它是 $p$ 的幂。规定 $deg_i 0 = infinity$。于是，$deg_i phi$ 被 $q = p^r$ 整除，当且仅当 $phi$ 通过 $q$ 次幂 Frobenius 态射 $E arrow.r E^(q)$ 分解。对 $a in Q$ 以及 $phi in End(E)$，定义
#eqn("42.1.10")[$v(a phi) = ord_p(a) + frac(1,2) ord_p(deg_i phi)$]
其中
$ v: End(E)_Q arrow.r Q union {infinity}. $
该定义良定，因为 $deg_i [p] = deg [p] = p^2$。将同源分解为可分部分与不可分部分可知
$ ord_p(deg_i phi) = ord_p(deg phi) = ord_p(op("nrd") phi), $
所以 (42.1.10) 正是 $B = End(E)_Q$ 上延拓 $Q$ 的 $p$-进赋值的赋值（式 (13.3.1)）。另见习题 42.2。

为完成证明，我们说明 $O^((p))$ 是 $B$ 的赋值环（式 (13.3.3)，因而是极大序（命题 13.3.4））。若 $alpha in O^((p)) = O tensor_Z Z^((p))$，则 $deg alpha in Z^((p))$，所以 $alpha$ 属于赋值环。反过来，设 $alpha in B$ 是一个满足 $v(alpha) ge 0$ 的有理同源，并写成 $alpha = a phi$，其中 $phi$ 是一个不被任何整数整除的（实际）同源。于是

$ v(alpha) = ord_p(a) + v(phi) ge 0 $
且 $0 le v(phi) le 1/2$，因为 $p$ 的乘法映射是纯不可分的；所以 $ord_p(a) ge -1/2$，从而 $a in Z^((p))$，因此 $alpha in O^((p))$。

最后，一个序是极大的，当且仅当它局部极大；因此 $O$ 是四元数代数 $B$ 中的极大序。□

鉴于 42.1.8，从现在起令 $F = F_p^"al"$ 为 $F_p$ 的代数闭包。设 $E,E'$ 为定义在 $F$ 上的椭圆曲线。若 $E$ 与 $E'$ 同源，则 $E$ 是超奇异的当且仅当 $E'$ 是超奇异的（见习题 42.1）。反之亦然，具体如下。

#lem("42.1.11")[设 $E,E'$ 是定义在 $F$ 上的超奇异椭圆曲线。则 $Hom(E,E')$ 是一个秩为 $4$ 的 $Z$-模；在前复合下，它是一个可逆的右 $End(E)$-模；在后复合下，它是一个可逆的左 $End(E')$-模。

特别地，若 $E,E'$ 是定义在 $F_p^"al"$ 上的超奇异椭圆曲线，则存在一个可分同源 $E arrow.r E'$。]

*证明.* 不妨设 $E$ 定义在某个有限域 $F_q$ 上，且 $E$ 的所有自同态都定义在 $F_q$ 上。令 $pi in O = End(E)$ 为 $q$-次幂 Frobenius 自同态。则 $B = O tensor_Z Q$ 是一个定义在 $Q$ 上的四元数代数。由于 $End(E)$ 定义在 $F_q$ 上，自同态 $pi$ 与每个同源 $alpha in O$ 交换，因此 $pi$ 位于 $O$ 的中心；由于 $Z(B) = Q$，我们有 $pi in Z = Z(O)$。但是
$ deg pi = pi overline(pi) = pi^2 = q, $
所以 $pi = plus.minus sqrt(q) in Z$。因此
$ \#E(F_q) = q + 1 minus.plus 2 sqrt(q). $
于是
$ \#E(F_(q^2)) = q^2 + 1 - 2q = (q - 1)^2. $

继续扩张 $F_q$，我们可以对 $E'$ 重复上述论证，得到
$ \#E(F_q) = \#E'(F_q). $
由此可知，$E,E'$ 在 $F_q$ 上同源 [Sil2009, Exercise III.5.4(b)]，但我们将证明这一点以及更多结论。设 $l ne p$ 为素数，并令
$ T_l(E) = lim_(n arrow.r infinity) E[l^n] tilde.eq Z_l^2 $
为 $E$ 的 $l$-进 Tate 模。根据同源定理 [Sil2009, Theorem III.7.7(a)]，对每个素数 $l ne p$，自然映射
$ Hom_(F_q)(E,E') tensor_Z Z_l arrow.r Hom_(F_q)(T_l(E), T_l(E')) $
是同构。其中，$Hom_(F_q)(E,E')$ 表示定义在 $F_q$ 上的从 $E$ 到 $E'$ 的同源群；$Hom_(F_q)(T_l(E),T_l(E'))$ 表示与 $q$-次幂 Frobenius Galois 自同构的作用交换的 $Z_l$-线性映射群。在第一段中，我们说明了这个 Frobenius 作用是标量作用，因此交换条件自动满足，并且
$ Hom_(F_q)(T_l(E), T_l(E')) = Hom(Z_l^2, Z_l^2) tilde.eq M_2(Z_l); $
此外，$Hom_(F_q)(E,E') = Hom(E,E')$，且
$ r k_Z Hom(E,E') = 4. $

最后，我们可以与 $O$ 的自同态进行前复合，因此 $Hom(E,E')$ 是一个带有 $O$ 右作用的无挠 $Z$-模。取非零元 $psi in Hom(E,E')$，令 $psi^v e e: E' arrow.r E$ 为对偶同源。则
$ I := psi^v e e Hom(E,E') subset.eq O $
是一个整右 $O$-理想；由于根据定理 42.1.9，$O$ 是极大序，右 $O$-理想 $I$ 必然可逆（见 23.1.1），于是 $Hom(E,E')$ 作为右 $O$-模也具有可逆性。作为左 $End(E')$-模同样如此，并且这两个作用彼此交换。□

== 42.2　超奇异同源

现在我们更详细地研究超奇异椭圆曲线的四元数自同态环；主要参考 Waterhouse [Wate69, §3]。设 $E$ 是域 $bb(F) := overline(bb(F)_p)$ 上的超奇异椭圆曲线，令 $cal(O) := "End"(E)$，且 $B := cal(O) tensor_Q$。由定理 42.1.9，$"Ram"(B) = {p, infinity}$，并且 $cal(O) subset.eq B$ 是一个极大序。因此 $disc B = p = disc_"rd" cal(O)$（回顾第 15.1 节）。

我们暂时简要使用群概形的语言，所用程度与 Waterhouse [Wate69] 相同。不熟悉这一语言的读者宜跳到 42.2.4，并且只考虑约化范数与 $p$ 互素的左理想 $I$（或等价地，只考虑可分同源）。

*42.2.1.* 设 $I subset.eq cal(O)$ 是非零整左 $cal(O)$-理想。由于 $cal(O)$ 是极大序，由命题 16.1.2，$I$ 必定局部主（特别地，可逆）。

我们定义 $E[I] subset.eq E$ 为概形意义下的交：
#eqn("42.2.2")[$E[I] := b i g c a p_(alpha in I) E[alpha]$]
其中 $E[alpha] = "ker" alpha$，视为 $bb(F)$ 上的群概形。

相应地，存在一个同源 $phi_I: E arrow.r E_I$，其中 $E_I = E/E[I]$。

*42.2.3.* 除了可以通过核的秩来测量同源的次数之外，我们不需要太多群概形理论。设 $H le E(bb(F))$ 是有限的 $bb(F)$-子群概形，例如 $H := "ker" phi$，其中 $phi: E arrow.r E' $ 是一个同源。则 $H = "Spec" A_H$ 是仿射的，且 $A_H$ 是有限 $bb(F)$-代数；我们定义 $H$ 的秩为 $r k H := dim_(bb(F)) A_H$。在所有情况下，即使 $phi$ 不可分，也有 $r k "ker" phi = "deg" phi$。

这种一般的概形论构造通常可以直观地表述如下。

*42.2.4.* 如果存在一个非零 $alpha in I$，使得 $alpha: E arrow.r E$ 是可分同源，那么
#eqn("42.2.5")[$E[I](bb(F)) = {P in E(bb(F)) : alpha(P) = 0 " 对所有 " alpha in I}$]

此时有更熟悉的可分同源 $phi_I: E arrow.r E/E[I]$，其核为 $ker(phi_I) = E[I]$ [Sil2009, 命题 III.4.12]，并且 $r k "ker" phi_I = \# "ker" phi_I(bb(F)) = "deg" phi_I$。

剩下的是不可分同源。由于 $"Ram"(B) = {p, infinity}$ 且 $cal(O)$ 是极大序，由定理 18.1.3（更一般地，见 23.3.19），存在唯一一个约化范数为 $p$ 的双边 $cal(O)$-理想 $cal(P) subset.eq cal(O)$。于是映射 $E arrow.r E_cal(P) tilde.eq E^(p)$ 是 $p$-弗罗贝尼乌斯映射，并且 $r k "ker" phi_cal(P) = p = "deg" phi$，尽管 $( "ker" phi)(bb(F)) = {0}$。等式 $cal(P)^2 = p c a l(O)$ 对应于 $E[cal(P)^2] = E[p]$，而这正是命题 42.1.7 中 $j(E) in bb(F)_(p^2)$ 这一事实的依据。

因此，一个左 $cal(O)$-理想 $I$ 可以唯一地写成 $I = cal(P)^r I'$，其中 $"nrd"(I')$ 与 $p$ 互素；这对应于分解
#eqn("42.2.6")[$phi_I: E arrow.r E_(cal(P)^r) arrow.r E_I$]

其中 $E_I tilde.eq E_(cal(P)^r) / E_(cal(P)^r)[I']$，同源 $E arrow.r E_(cal(P)^r)$ 是纯不可分的，而同源 $E_(cal(P)^r) arrow.r E_I$ 是可分的。（这对应于函数域扩张先分解为可分扩张、再分解为纯不可分扩张 [Sil2009, 推论 II.2.12]。）

#lem("42.2.7")[拉回映射
$phi_I^*: "Hom"(E_I, E) arrow.r I$
$psi mapsto psi phi_I$
是左 $cal(O)$-模的同构。]

*证明.* 将 $"Hom"(E_I,E)$ 中的元素与 $phi_I$ 作前复合，其像落在 $"End"(E) = cal(O)$ 中；并且这些元素都经过 $phi_I$ 分解，因此按定义落在 $I$ 中。映射 $phi_I^*$ 是单射的阿贝尔群同态。它与左 $cal(O)$-作用相容：在 $"Hom"(E_I,E)$ 上该作用由后复合给出，在 $I$ 上则由左乘法给出。

为完成证明，我们说明它也是满射。设 $alpha in I$；由构造，$alpha(E[I]) = {0}$。若 $alpha$ 可分，则 $alpha$ 可经由 $phi_I: E arrow.r E_I$ 分解 [Sil2009, 推论 III.4.11]。一般情形下，将 $phi_I$ 按 (42.2.6) 分解，再将前一句中的可分情形与 $p^r$-弗罗贝尼乌斯映射结合即可。□

最后，我们可以如下识别右模结构。

#lem("42.2.9")[环同态
$ iota: "End"(E_I) arrow.r B$
$ iota(beta) = phi_I^(-1) beta phi_I = frac(1, "deg" phi_I)(phi_I^v e e beta phi_I)$
是单射，并且 $iota("End"(E_I)) = cal(O)_R(I)$。]

*证明.* (42.2.10) 中的等式由 (42.1.4) 得到证明。这个引理的内容由前一个引理 42.2.7 中的识别推出，只需传递结构：对 $beta in "End"(E_I)$，令其通过前复合起作用，并考虑下图：
$ mat("Hom"(E_I,E), I; "Hom"(E_I,E), I) $
其中横向映射均为 $phi_I^*$，左侧的纵向映射为由 $beta$ 给出的前复合，右侧的纵向映射为 $beta^*$。于是
#eqn("42.2.12")[$beta^*(psi phi_I) = psi beta phi_I = psi phi_I(phi_I^(-1) beta phi_I)$]
因此，$iota$ 给出 $I$ 上由右乘法定义的诱导作用，从而得到包含 $iota("End"(E_I)) subset.eq cal(O)_R(I)$。然而 $"End"(E_I)$ 是极大序，而 $cal(O)_R(I)$ 是一个序，所以两者相等。□

接下来我们证明，$E_I$ 的同构类只依赖于 $I$ 的左理想类。

#lem("42.2.13")[若 $J = I beta subset.eq cal(O)$，其中 $beta in B^times$，则 $E_I tilde.eq E_J$。]

*证明.* 首先设 $beta in cal(O)$。则
$ E[I beta] = {P in E(bb(F)) : alpha beta(P) = 0 " 对所有 " alpha in I} 。$

我们断言 $beta E[I beta] = E[I]$。包含关系 $(subset.eq)$ 是显然的。对于反向包含，取 $Q in E[I]$。由于 $beta$ 是满射（它不是常值映射），存在 $P in E(bb(F))$ 使得 $beta(P) = Q$。于是对所有 $alpha in I$，都有 $(alpha beta)(P) = alpha(Q) = 0$，所以 $P in E[I beta]$。由此断言可得 $phi_(I beta) = phi_I beta$，因此 $E_(I beta) tilde.eq E_I$。

一般而言，存在非零 $m in bb(Z)$ 使得 $m beta in cal(O)$。由上一段可得同构
$E_I tilde.eq E_(I(m beta)) = E_((I beta)m) tilde.eq E_(I beta)$。□

到目前为止，我们已经说明，如何通过核从左 $cal(O)$-理想类得到（相互同源的）超奇异椭圆曲线。我们也可以反向进行。

*42.2.14.* 给定有限子群概形 $H le E(bb(F))$，定义
$ I(H) := {alpha in cal(O) : alpha(P) = 0 " 对所有 " P in H} subset.eq cal(O); $
则 $I(H)$ 是一个左 $cal(O)$-理想，且非零，因为 $\#H in I(H)$。

若 $H_1 le H_2 le E(bb(F))$ 是两个这样的子群，则 $I(H_1) supset.eq I(H_2)$。

#lem("42.2.15")[若 $H_1 subset.eq H_2$ 且 $I(H_1) = I(H_2)$，则 $H_1 = H_2$。]

*证明.* 设 $phi_1: E arrow.r E/H_1$。经分解后，不失一般性，可假设 $phi_1$ 或者是可分的，或者是纯不可分的。先设 $phi_1$ 可分，并令 $n = \#H_2(bb(F))$。由定理 42.1.9 的证明，结构映射 $cal(O)/n c a l(O) arrow.r "End" E[n]$ 是忠实的。因此若 $H_2 > H_1$，则存在 $alpha in cal(O)$，使得 $alpha(H_1) = {0}$，但 $alpha(H_2) ne {0}$，故 $I(H_2) ne I(H_1)$。

其次，设 $phi_1$ 纯不可分：则 $H_1 = "ker" phi_p^(r_1)$，即某个 $r_1 > 0$ 次弗罗贝尼乌斯映射的核，并且由 42.2.4，$I(H_1) = cal(P)^(r_1)$。于是 $p^(r_1) in I(H_1) = I(H_2)$，所以 $E arrow.r E/H_2$ 也是纯不可分的，且 $H_2 = "ker" phi_p^(r_2)$、$I(H_2) = cal(P)^(r_2)$。因此 $r_1 = r_2$，从而 $H_1 = H_2$。□

#prop("42.2.16")[以下陈述成立。

(a) $"deg" phi_I = "nrd"(I)$。

(b) $I(E[I]) = I$。]

命题 42.2.16 说明了使用多义记号的合理性。我们的证明遵循 Waterhouse [Wate69, 定理 3.15]。

*证明.* 先证明 (a)。我们先在一个说明性的特殊情形中证明它。设 $I = cal(O) beta$ 是主左 $cal(O)$-理想。则 $E[I] = E[beta]$，且 $phi_I = beta: E arrow.r E$，并且
$"deg" beta = beta overline(beta) = "nrd"(beta) = "nrd"(I)$
是 $beta$ 的（约化）特征多项式的常数项。

现在回到一般情形。首先证明 $"deg" phi_I mid "deg" phi_I'$。令 $cal(O)' := cal(O)_R(I) = cal(O)_L(I^(-1))$。由习题 17.5，存在 $alpha in B^times$，使得 $I' := I^(-1) alpha subset.eq cal(O)'$ 与 $I^(-1)$ 属于同一个右 $cal(O)'$-理想类，并且 $"nrd"(I')$ 与 $"deg" phi_I$ 互素。因此
$I I' = cal(O) alpha subset.eq cal(O)$
是一个相容乘积，且 $alpha in cal(O)$。由上一段可知

===== PDF 第 785 页 =====

$"deg" phi_(I I') = "nrd"(I I') = "nrd"(I) "nrd"(I')$。

映射 $phi_(I I')$ 经由 $phi_I$ 分解，所以 $"deg" phi_I mid "deg" phi_(I I')$。由于 $"nrd"(I')$ 与 $"deg" phi_I$ 互素，我们得到 $"deg" phi_I mid "nrd"(I)$。

重复这一论证，也有 $"deg" phi_(I') mid "nrd"(I')$。合并两者可得 (a)。我们有
#eqn("42.2.17")[$("deg" phi_I)("deg" phi_(I')) mid "nrd"(I) "nrd"(I') = "deg" phi_(I I')$]
而
#eqn("42.2.18")[$"deg" phi_(I I') = r k E[I I'] mid (r k E[I])(r k E[I']) = ("deg" phi_I)("deg" phi_(I'))$]
结合 (42.2.17)–(42.2.18)，可知等号成立，因此 $"deg" phi_I = "nrd"(I)$。

现在证明 (b)。令 $J = I(E[I])$。由于 $I E[I] = {0}$，有 $I subset.eq J$；因此 $E[I] supset.eq E[J]$。同时，
#eqn("42.2.19")[$E[J] = b i g c a p_(alpha in J) E[alpha] = b i g c a p_(alpha in cal(O), alpha E[I] = {0}) E[alpha] supset.eq b i g c a p_(alpha in I) E[alpha] = E[I]$]
所以两者相等，且 $E[I] = E[J]$。因此 $"deg" phi_I = "deg" phi_J$。由 (a)，
#eqn("42.2.20")[$"nrd"(I) = "deg" phi_I = "deg" phi_J = "nrd"(J)$]

由于 $I subset.eq J$，有 $cal(O) subset.eq J I^(-1)$。由命题 16.4.3 和 (42.2.20)，$"nrd"(J I^(-1)) = [cal(O) : J I^(-1)] = 1$，所以 $cal(O) = J I^(-1)$，从而 $I = J$。□

#cor("42.2.21")[对每个同源 $phi: E arrow.r E'$，都存在一个左 $cal(O)$-理想 $I$ 及一个同构 $rho: E_I arrow.r E'$，使得 $phi = rho phi_I$。此外，对每个极大序 $cal(O)' subset.eq B$，都存在 $E'$ 使得 $cal(O)' tilde.eq "End"(E')$。]

*证明.* 令 $H$ 为 $phi$ 的概形论核。则 $H subset.eq E[I(H)]$，所以 $phi_(I(H))$ 经由 $phi$ 分解，即存在同源 $rho: E' arrow.r E_(I(H))$ 使得 $phi_(I(H)) = rho phi$。但由命题 42.2.16，$I(H) = I(E[I(H)])$，故由引理 42.2.15，$H = E[I(H)]$。因此 $"deg" phi_(I(H)) = "deg" phi$，从而 $"deg" rho = 1$，且 $rho$ 是同构；于是 $phi = rho^(-1) phi_(I(H))$。第二个陈述可类似地由连接两个序的理想推出（见第 17.4 节）。□

现在我们可以类似于引理 42.2.7 来比较自同态。

#lem("42.2.22")[设 $I, I' subset.eq cal(O)$ 是非零整左 $cal(O)$-理想。则自然映射
$"Hom"(E_I,E) times "Hom"(E_(I'),E_I) arrow.r "Hom"(E_(I'),E)$
是双射，并且还给出如下双射：
#eqn("42.2.23")[$"Hom"(E_(I'),E_I) arrow.r (I' : I)_R = I^(-1)I'$]$psi mapsto phi_I^(-1) psi phi_(I')$]】【。

*证明.* 由引理 42.2.7，有 $op("Hom")(E_I,E) phi_I=I$。由命题 42.2.16，有 $m=deg(phi_I)=op("nrd")(I)$。左理想 $I s u b s e t.eq O$ 可逆，故 $m=op("nrd")(I)in I I^(-1)$，于是存在有限多个 $alpha_i,beta_i i n o p("Hom")(E_I,E)$，使得
#eqn("42.2.24")[$[m]=sum_i (alpha_i p h i_I)(beta_i p h i_I)^v e e
  = sum_i (alpha_i p h i_I)(phi_I^v e e b e t a_i^v e e)
  = sum_i alpha_i[m]beta_i^v e e$]
因此
#eqn("42.2.25")[$[1]=sum_i alpha_i b e t a_i^v e e in op("End")(E)$]
对于 $p s i i n o p("Hom")(E_(I'),E)$，在式 (42.2.25) 后复合得到
#eqn("42.2.26")[$psi=sum_i alpha_i(beta_i^v e e p s i)
  in op("Hom")(E_I,E)op("Hom")(E_(I'),E_I)$]
所以自然的单射是双射。这给出
#eqn("42.2.27")[$I p h i_I^(-1)op("Hom")(E_(I'),E_I)phi_(I')=I'$]
从而得到双射 (42.2.23)；关于它与冒号理想的关系，使用习题 16.11。□

== 42.3　范畴的等价

现在我们证明，从超奇异椭圆曲线到右理想的对应是一个范畴等价。回忆 $F$ 是特征为素数 $p=o p e r a t o r n a m e{char}(F)$ 的代数闭域。

*42.3.1.* 设 $E_0$ 是定义在 $F:=F^"al p"$ 上的超奇异椭圆曲线；它将作为一个基对象。令 $O_0:=op("End")(E_0)$，并令 $B_0:=O_0tensor Q$。

#thm("42.3.2")[
  对应 $E m a p s t o o p("Hom")(E,E_0)$ 是函子的，并且在下列两个范畴之间给出一个等价：
  
  在同源映射之下的 $F$ 上的超奇异椭圆曲线范畴；
  
  以及
  
  在非零左 $O_0$-模同态之下的可逆左 $O_0$-模范畴。
]

#rem("42.3.3")[
  这样写时，函子 $op("Hom")(-,E_0)$ 是逆变的。同样可以取 $op("Hom")(E_0,-)$，从而得到一个带有右 $O_0$-模的协变函子；利用标准对合，可以看出这两种表述包含相同的内容。
]

*证明.* 首先，我们需要证明 $op("Hom")(-,E_0)$ 是一个函子。由引理 42.1.11，对象上的对应 $E m a p s t o o p("Hom")(E,E_0)$ 是有意义的。在态射上，对于一个同源映射 $phi:E t o E'$，我们赋予它
#eqn("42.3.4")[$phi^*:o p e r a t o r n a m e{Hom}(E',E_0) arrow.r op("Hom")(E,E_0)$]\
  $psi mapsto p s i p h i$

映射 $phi^*$ 是左 $O_0$-模同态，因为它与 $O_0=op("End")(E)$ 的后复合相容，所以 $op("Hom")(-,E_0)$ 是函子的。

其次，我们断言 $op("Hom")(-,E_0)$ 是本质满的。设 $I$ 是一个可逆左 $O_0$-模。张量上 $Q$ 后，我们得到一个嵌入 $I_0h o o k a r r o w I_0tensor Q s i m e q B_0$，因此在左 $O_0$-模同构的意义下，不妨设 $I s u b s e t.eq B_0$。再乘以一个整数，我们可以设 $I s u b s e t.eq O_0$ 是一个左 $O_0$-理想。令 $E_I=E/E[I]$。由引理 42.2.7，作为左 $O_0$-模，有
$op("Hom")(E_I,E_0)simeq I$，这正是所需的结论。

最后，我们证明 $op("Hom")(-,E_0)$ 是完全忠实的，即映射
#eqn("42.3.5")[$op("Hom")(E,E') arrow.r
  op("Hom")(op("Hom")(E',E_0),op("Hom")(E,E_0))$]\
  $phi mapsto phi^*$

是双射；前者取同源映射，后者取左 $O_0$-模同态。由推论 42.2.21，存在一个左 $O_0$-理想 $I$，使得 $E s i m e q E_(0,I)$；应用这个同构后，不妨设 $E=E_(0,I)$。于是由引理 42.2.7，有
$I=op("Hom")(E_(0,I),E_0)phi_(0,I)$。
对 $E'$ 和 $I'$ 重复这一过程。作出这些识别后，我们就归约到引理 42.2.22 的情形（其中素数的位置交换了）：映射
#eqn("42.3.6")[$op("Hom")(E_(0,I),E_(0,I'))
  arrow.r (I':I)_R=I'^(-1)I$]\
  $psi mapsto phi_(0,I')^(-1)p s i p h i_(0,I)$

确实是双射。□

#rem("42.3.6")[
  另见 Kohel [Koh96, Theorem 45]，其中范畴配备了一个弗罗贝尼乌斯态射。
]

#cor("42.3.7", title: [德林对应])[
  在 $F$ 上的超奇异椭圆曲线的同构类与左类集 $op("Cls")_L O_0$ 之间存在一个双射。在此双射下，若 $E a r r o w[I]$，则
  $op("End")(E)simeq O_R(I)$ 且 $op("Aut")(E)simeq O_R(I)^times$。
]

*证明.* 在定理 42.3.2 的等价两边都取同构类，并比较自同态群与自同构群即可。（在范畴等价中，我们必须使用左 $O_0$-模，但每个对象的同构类都由一个包含于 $B$ 中的左 $O_0$-理想 $I$ 表示。）□

*42.3.8.* 由艾希勒质量公式和推论 42.3.7（如注 42.3.3 中那样交换左与右），我们得到
#eqn("42.3.9")[$sum_([E]) 1/(\# "Aut"(E))
  = sum_([I] in "Cls"_R O) 1/(\# O_L(I)^times)
  = (p-1)/24$]
其中左边的求和遍历定义在 $F=F^"al p"$ 上的超奇异椭圆曲线的同构类。

类似地，由艾希勒类数公式（定理 30.1.5），定义在 $F$ 上的超奇异椭圆曲线的同构类数等于
$ (p-1)/12 + epsilon_2/4 (1-frac(-4,p)) + epsilon_3/3 (1-frac(-3,p)) 。$

== 42.4　超奇异自同态环

#rem("42.3.10")[
  我们可以将这一设置略作推广如下。令 $M i n bb(Z)_(>0)$ 且与 $p$ 互素，并令 $C_0le E_0(F)$ 是一个阶为 $M$ 的循环子群。则
  $op("End")(E_0,C_0)simeq O_0(M)$ 是 $B_0$ 中一个水平为 $M$、约化判别式为 $p M$ 的艾希勒序。以与上面类似的方式，可以证明 $op("Hom")(-,(E_0,C_0))$ 在下列两个范畴之间给出一个等价：带有一个循环 $M$-同源映射的超奇异椭圆曲线范畴（在保持循环子群的同源映射之下），以及在同态之下的可逆左 $O_0(M)$-模范畴。此时质量公式为
  #eqn("42.3.10")[$sum_([(E,C)]) 1/(\# "Aut"(E,C))
    = sum_([I] in "Cls" O_0(M)) 1/(\# O_L(I))
    = (p-1)/24 psi(M)$]
  也可以改为考虑循环 $M$-同源映射 $phi:E t o E'$ 的范畴。
]

#ex("42.3.11")[
  考虑 $p=11$。代数
  $B=((-1,-11)/bb(Q))$
  的判别式为 $11$，而极大序为
  $O=bb(Z) chevron.l i, (1+j)/2 chevron.r$。我们有 $\#"Cls" O=2$，其中非平凡类由理想 $I$ 表示，该理想由 $2$ 和 $1+i(1+j)/2$ 生成。

  我们有 $O^times=chevron.l i chevron.r$，其阶为 $4$；并且
  $O_L(I)=chevron.l 1/2-i(1+j)/4 chevron.r$，其阶为 $6$；确实，
  $1/4+1/6=10/24=5/12$。模 $11$ 的两个超奇异曲线是 $j$-不变量为 $0$ 和 $1728equiv 1 (mod 11)$ 的曲线。当 $j(E)=1728$ 时，$op("End")(E)simeq O$；而对于 $op("End")(E')simeq O'$，我们有 $op("Hom")(E,E')simeq I$，换言之，$E'simeq E/E[I]$。
]

*42.3.12.* 回到例 41.1.2。序 $O=O_1$ 是椭圆曲线
$E_1:y^2=x^3-x$ 的自同态环，其中 $j(E_1)=1728equiv 3 (mod 23)$；类似地，
$E_2:y^2=x(x-1)(x+2)$，其中 $j(E_2)=19$；以及
$E_3:y^2=x^3+1$，其中 $j(E_3)=0$。我们有 $2w_i=\#"Aut"(E_i)$，即 $2w_i$ 是 $E_i$ 的自同构群的阶。而 $p$-勃兰特图就是这三个定义在 $F_(23)$ 上的超奇异椭圆曲线之间的 $p$-同源映射图。

*42.3.13.* 最后，也是最重要的，在上述对应中，勃兰特矩阵 $T(n)$ 的元素具有计数同源映射的意义。当 $n$ 与 $p$ 互素时，元素 $T(n)_(i j)$ 等于满足 $E_i/H s i m e q E_j$ 的子群 $H l e E_i(F)$ 的数量。这个陈述正是引理 42.2.22 的翻译。Gross [Gro87] 在 $op("disc")(B)=p$ 的特殊情形下，给出了前一章结果的一个优美且基本自包含的介绍。

#rem("42.3.14")[
  通过超奇异椭圆曲线的途径还以另一种方式与前文相连：Serre [Ser96] 在给 Tate 的一封信中给出了模 $p$ 模形式的另一种处理方法：在超奇异椭圆曲线上取经典模形式的值，然后将其与模 $p$ 的四元数模形式联系起来。
]

在本节中，我们给出第二种范畴论视角，沿着 Ribet [Rib1989, p. 360–361]（他将此归功于 Mestre–Oesterlé）给出推论 42.3.7 的一个不依赖基对象的细化。为此，我们需要处理一个与定义域有关的小微妙之处（通过记录额外数据来固定）。回忆 $F=F^"al p"$。

#lem("42.4.1")[
  设 $O$ 是一个极大序。则在 $F$ 上同构意义下，存在一个或两个超奇异椭圆曲线 $E$，使得 $op("End")(E)simeq O$。存在两个这样的椭圆曲线，当且仅当 $j(E)in F_(p^2)setminus F_p$；这又当且仅当 $O$ 中约化范数为 $p$ 的唯一双边理想不是主理想。
]

*证明.* 在推论 42.2.21 中，我们利用一个连接理想证明了总是至少存在一个超奇异椭圆曲线 $E$，使得 $op("End")(E)simeq O$。现在我们进一步说明这一点，并细化计数。

由推论 42.3.7，超奇异椭圆曲线的同构类与左类集 $op("Cls")_L O_0$ 一一对应；它们的自同态环于是由
$op("End")(E)simeq O_R(I)$ 给出，其中 $[I]i n o p("Cls")_L O_0$。由引理 17.4.13（交换左与右），映射
#eqn("42.4.2")[$op("Cls")_L O_0 arrow.r "Typ" O_0$]\
  $[I]_L mapsto "class of" O_R(I)$

是集合的满射。连接理想恰好是这个映射的纤维；由推论 42.3.7 的双射，满足 $op("End")(E)simeq O$ 的超奇异椭圆曲线集合，与该映射在 $O$ 的同构类上的纤维之间存在一个双射。

现在我们来计数这些纤维。回忆定理 18.1.3 中 $D=p$ 的情形及其后面的文字（交换左与右）：这些纤维由商群
$op("PIdl") O b a c k s l a s h o p("Idl") O$
给出，其中分子是所有可逆分式双边 $O$-理想，分母是这些理想中的主理想组成的子群。存在一个满射
$op("Pic")(O)t o o p("PIdl") O b a c k s l a s h o p("Idl") O$，并且
$op("Pic")(O)simeq bb(Z)/2bb(Z)$，它由唯一的约化范数为 $p$ 的极大双边理想 $P$ 生成。$P$ 在该商群中的类是平凡的，当且仅当 $P=O p i$ 是主理想。

最后回忆 42.2.4：弗罗贝尼乌斯映射是映射
$E t o E_P s i m e q E^(p)$。因此，$P$ 是主理想，当且仅当
$E^(p)simeq E$；这又当且仅当
$j(E)=j(E^(p))=j(E)^p$；也即当且仅当 $j(E)in F_p$。□

我们再进一步探讨这一问题。

*42.4.3.* 设 $E$ 是定义在 $F^"al p"$ 上的超奇异椭圆曲线。设 $omega$ 是 $E$ 上一个非零不变微分。则存在一个环同态
#eqn("42.4.4")[$a:op("End")(E) arrow.r F^"al p"$]\
  $phi mapsto a_phi, quad "其中" quad phi^*omega=a_p h i o m e g a$

（见 Silverman [Sil2009, Corollary III.5.6]），且它与 $omega$ 的选择无关。

鉴于 42.4.3，我们作出如下定义。令 $B$ 是一个判别式为 $op("disc")(B)=p$ 的有理数四元数代数；这样的代数在同构意义下唯一。令 $O s u b s e t.eq B$ 是 $B$ 中的一个极大序；于是 $op("discrd")(O)=p$。

#defn("42.4.5")[
  $O$ 的一个定向是一个环同态 $O t o F^"al p"$。
]

*42.4.6.* 我们断言，$O$ 有两种可能的定向。事实上，$P=[O,O]$ 是交换子理想（参见习题 13.7），而一个定向会通过交换子理想分解。由于 $op("nrd")(P)=p$，局部化后，由定理 13.3.11(c) 有
$O/P s i m e q O_p/P_p s i m e q F_(p^2)$。断言随即成立，因为存在两个嵌入
$F_(p^2)to F^"al p"$。

*有向极大序的同构*这一概念显然。

#defn("42.4.7")[从 $(O, zeta)$ 到 $(O', zeta')$ 的有向极大序同构，是一个序的同构 $phi: O arrow.r O'$，满足 $zeta' phi = zeta$。]

我们将约化同构的集合定义为 $op("Isom")(E, E')/{plus.minus 1}$。

#prop("42.4.8")[赋值 $E mapsto (op("End")(E) subset.eq op("End")(E)_bb(Q), a)$ 是函子，并诱导出如下范畴之间的等价：
$ "方括号" $]
- $bb(F)_p^a l g$ 上的超奇异椭圆曲线，在约化同构下构成的范畴；
- 判别式为 $p$ 的四元数代数 $B$ 中的有向极大序 $(O subset.eq B, zeta)$，在同构下构成的范畴。

在后一范畴中，我们不选择判别式为 $p$ 的四元数代数同构类的代表；它只是随同出现，为该序提供一个四元数外壳。

*证明.* 由定理 42.1.9（关于序）和 42.4.3（关于定向），赋值的目标确实如上。这个赋值关于同构是（协变）函子。事实上，若 $psi: E arrow.r E'$ 是椭圆曲线的同构，则诱导出同构
#eqn("42.4.9")[$phi mapsto psi phi psi^(-1), quad op("End")(E) arrow.r op("End")(E')$]
并且它与复合相容。如下所示，同构 (42.4.9) 也与定向相容。设 $omega'$ 是 $E'$ 上非零的不变微分；则 $psi^* omega'$ 是 $E$ 上的不变微分。因此，对所有 $phi in op("End")(E)$，有
#eqn("42.4.10")[$a_phi psi^* omega' = phi^* psi^* omega' = psi^* (psi^*)^(-1) phi^* psi^* omega' = psi^* (psi phi psi^(-1))^* omega' = psi^* (a'_(psi phi psi^(-1)) omega') = a'_(psi phi psi^(-1)) psi^* omega'$]
所以 $a'_(psi phi psi^(-1)) = a_phi$，这正是所需的相容性。

这个函子是本质满的，也就是说，每个有向极大序都在同构意义下出现：每个极大序都出现，是推论 42.2.21 的结果；而定向可以如此选取，则对应于应用 Frobenius 态射，见 42.2.4 和 42.4.6。

最后，我们证明该映射是全忠实的，也就是说，有限集之间的映射
$op("Isom")(E, E')/{plus.minus 1} arrow.r op("Isom")((op("End")(E), zeta), (op("End")(E'), zeta'))$
由 (42.4.9) 给出，并且是双射。左边任意两个约化同构相差一个 $E$ 的自同构；右边也同样如此。因此只需证明映射
#eqn("42.4.11")[$op("Aut")(E)/{plus.minus 1} arrow.r op("Aut")(op("End")(E), zeta), quad nu mapsto (phi mapsto nu phi nu^(-1))$]
是双射。令 $O = op("End")(E)$，于是 $op("Aut")(E) tilde.eq O^times$。又有 $op("Aut")(O) tilde.eq N_(B^times)(O)/bb(Q)^times$，并且
$1 arrow.r O^times/{plus.minus 1} arrow.r op("Aut")(O) arrow.r op("AL")(O) arrow.r 1$
是正合列，其中 Atkin–Lehner 群 $op("AL")(O)$ 非平凡（且同构于 $bb(Z)/2bb(Z)$）当且仅当 $P = pi O$ 是主理想；但由 $pi$ 的共轭作用在 $O/P$ 上非平凡，且不与 $zeta$ 交换，因此它不能作为 $(op("End")(E), zeta)$ 的自同构作用。故
$op("Aut")(E)/{plus.minus 1} tilde.eq O^times/{plus.minus 1} tilde.eq op("Aut")(O, zeta)$。

（定义这个等价时，我们不需要选择基对象！）□

#cor("42.4.12")[$bb(F)_p^a l g$ 上超奇异椭圆曲线的同构类，与判别式为 $p$ 的四元数代数 $B$ 中有向极大序之间存在双射。]

*证明.* 同样地，我们取命题 42.4.8 中对象的同构类。□

== 习题

#exer("42.1")[设 $E, E'$ 是 $bb(F)$ 上的椭圆曲线，并假设 $E, E'$ 同源（必然由一个非零同源给出）。证明 $E$ 是超奇异的，当且仅当 $E'$ 是超奇异的。[提示：证明 $dim_bb(Q) op("End")(E_bb(F)^a l g)_bb(Q) = dim_bb(Q) op("End")(E'_bb(F)^a l g)_bb(Q)$；或者证明 $deg_i([p]) = deg_i([p]')$，其中 $[p], [p]'$ 分别是 $E, E'$ 上的乘以 $p$ 映射。]]

#exer("42.2")[设 $E$ 是特征为 $p$ 的域 $bb(F)$ 上的椭圆曲线。证明对所有 $phi, psi in op("End")(E)$，都有
$deg_i(phi psi) = deg_i(phi) deg_i(psi), quad deg_i(phi + psi) ge min{deg_i phi, deg_i psi}.$

推出 $abs(phi) = 1/deg_i(phi)$ 在 $op("End")(E)_(p)$ 上定义了一个非阿基米德绝对值。]

#exer("42.3")[本题给出引理 42.2.9 的另一种“直接动手”证明。设 $E$ 是 $bb(F) = bb(F)_p^a l g$ 上的超奇异椭圆曲线，令 $O = op("End")(E)$ 且 $B = O tensor_bb(Z) bb(Q)$。设 $I subset.eq O$ 是非零整左 $O$-理想，并令 $phi_I: E arrow.r E_I$，其中 $E_I = E/E[I]$。考虑由 $psi mapsto psi phi_I$ 给出的拉回同构 $phi_I^*: op("Hom")(E_I, E) arrow.r I$，见 (42.2.8)。

(a) 证明 $phi_I^*$ 诱导出 $O$-模自同态环的同构
$rho: op("End")(op("Hom")(E_I, E)) tilde.eq op("End")(I), quad alpha mapsto phi_I^* alpha (phi_I^*)^(-1)$。

(b) 证明 $op("End")(I) = O_R(I)^op$。

(c) 证明 $op("End")(op("Hom")(E_I, E)) = op("End")(E_I)^op$。[提示：$op("End")(E_I)$ 是极大序，所以自然包含实际上是等号。]

(d) 推出 $rho^op$ 诱导出同构 $op("End")(E_I) tilde.eq O_R(I)$。

(e) 证明 $rho^op$ 就是 (42.2.10) 中的映射 $iota$。]

#exer("42.4")[设 $B$ 是定义在 $bb(Q)$ 上、判别式为素数 $p$ 的四元数代数。回忆勃兰特矩阵的定义（例如 (41.1.1)，以及更一般的 41.2.2）。设 $I_i$（$i = 1, dots, h$）是左类集合 $op("Cls")_L O$ 的代表元，其中 $h = \#op("Cls")_L O$。令 $E_i$ 是推论 42.3.7 中与 $I_i$ 对应的 $bb(F)_p^a l g$ 上的超奇异椭圆曲线。

(a) 对每个 $m ge 1$，证明 $T(m)_(i,j)$ 等于 $E_j$ 中阶为 $m$ 且满足 $E_j/C tilde.eq E_i$ 的子群概形 $C$ 的个数。

(b) 证明 $T(p)$ 是一个阶数整除 $2$ 的置换矩阵，并且对所有 $r ge 1$，有 $T(p^r) = T(p)^r$。

(c) 证明 $E_i$ 与 $E_j$ 在 $op("Aut")(bb(F)_p^a l g)$ 中某个元素的共轭下相同，当且仅当 $i = j$ 或 $T(p)_(i,j) = 1$。推出定义在 $bb(F)_p$ 上的椭圆曲线 $E_i$ 的个数等于 $tr T(p)$。]

本章采用知识共享署名—非商业性使用 4.0 国际许可协议（http://creativecommons.org/licenses/by-nc/4.0/）授权，该协议允许在任何媒介或格式中进行任何非商业性使用、分享、改编、传播和复制，前提是适当注明原作者和来源，提供知识共享许可协议的链接，并说明是否进行了修改。

本章中的图像或其他第三方材料均包含在本章的知识共享许可协议中，除非材料的署名说明中另有标注。如果某项材料未包含在本章的知识共享许可协议中，且你拟进行的使用既不受法律法规允许，也超出了许可范围，则需要直接向版权所有者取得许可。
