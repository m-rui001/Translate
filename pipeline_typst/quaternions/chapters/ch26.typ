#import "../style.typ": *


= 第26章　经典 ζ 函数

本章中，我们用经典解析方法证明全实域上定定四元数代数中四元数序的艾希勒质量数公式。

== 26.1　▷艾希勒质量公式

上一章中，我们概述了如何利用四元数 ζ 函数的解析方法，为 $bb(Q)$ 上定定四元数代数中的四元数序给出加权类数公式；这与狄利克雷关于二次域的解析类数公式类似。本节的主要结果是将艾希勒质量公式推广到全实数域上的定定四元数序。本节给出这一结果的陈述。

*26.1.1.* 设 $F$ 是次数为 $n = [F : bb(Q)]$、绝对判别式为 $d_F$ 的全实数域，整数环记为 $R := bb(Z)_F$。设 $h_F$ 是 $F$ 的类数。令
$ ζ_F(s) := sum_(a subset.eq R) 1 / N(a)^s $
为 $F$ 的戴德金 ζ 函数，其中 $N(a) = [R : a] in bb(Z)_(>0)$。设 $B$ 是判别式为 $D$ 的全定四元数代数。设 $O subset.eq B$ 是一个 $R$-序，其约化判别式为 $d i s c r_d(O) = N$。

对满足 $m a t h f r a k p | N$ 且 $N(m a t h f r a k p) = q$ 的素理想 $m a t h f r a k p$，令 $(O | m a t h f r a k p) in {-1, 0, 1}$ 为艾希勒符号（定义 24.3.2），并令
#eqn("26.1.2")[$lambda(O, m a t h f r a k p) := frac(1 - N(m a t h f r a k p)^(-2), 1 - N(m a t h f r a k p)^(-1))
= cases(
  1 + 1/q & "若 " (O | m a t h f r a k p) = 1,
  1 - 1/q & "若 " (O | m a t h f r a k p) = -1,
  1 - 1/q^2 & "若 " (O | m a t h f r a k p) = 0.
)$]

*26.1.3.* 我们在引理 17.7.13 中看到，对每个定定序 $O$，约化范数为 $1$ 的单位群 $O^1$ 是有限群；我们将在引理 26.5.1 中看到，群 $O^times / R^times$ 也有限。对一个右 $O$-理想 $J$，$J$ 的自同构群（作为右 $O$-模）由满足 $mu J = J$ 的元素 $mu in B^times$ 所给出的右乘映射组成；也就是说，$mu in O_L(J)^times$。

从艾希勒质量公式中已经可以看出（这也是数学中的一个普遍原则），按自同构群阶的倒数加权，往往能得到对对象更好的计数。因此，我们按 $[O_L(J)^times : R^times]^-1$ 对右理想类 $[J]$ 加权，并作如下加权类数定义。

#defn("26.1.4")[定义 $Cls O$ 的质量为
$ m a s s(Cls O) = sum_([J] in Cls O) [O_L(J)^times : R^times]^-1 $.]

#thm("26.1.5", title: [艾希勒质量公式])[采用 26.1.1 中的记号，有
#eqn("26.1.6")[$m a s s(Cls O) = frac(2 ζ_F(2), (2 pi)^(2n)) d_F^(3/2) h_F N(N) product_(m a t h f r a k p | N) lambda(O, m a t h f r a k p).$]]

*26.1.7.* 戴德金 ζ 函数的函数方程将 $s$ 与 $1-s$ 联系起来，因此式 (26.1.6) 也可写为
#eqn("26.1.8")[$frac(2 ζ_F(2), (2 pi)^(2n)) d_F^(3/2) = frac(abs(ζ_F(-1)), 2^(n-1)).$]
我们注意到，艾希勒质量公式由此推出 $ζ_F(-1) in bb(Q)$。

#rem("26.1.9")[更一般地，$ζ_F(-n)$ 在 $n in bb(Z)_(>0)$ 时的有理性是西格尔 [Sie69] 和德利涅–里贝 [DR80] 的定理。]

#rem("26.1.10")[质量公式中的加权正是主定理 26.1.5 如此简洁的原因。在（不大可能出现的）$w_J = w_O$ 与 $J$ 无关的情形下，我们便会得到一个类数公式；但更一般地，我们需要通过计算分圆二次序的嵌入数来考虑单位群：我们将在第 30 章中进行这项工作。]

现在我们将式 (26.1.6) 在艾希勒序的情形下写得更具体一些。

*26.1.11.* 设 $O$ 是水平为 $M$ 的艾希勒序，因此 $N = D M$，且 $D, M$ 互素。则
$ (O | m a t h f r a k p) = cases(
  -1 & "若 " m a t h f r a k p | D,
  1 & "若 " m a t h f r a k p | M,
  * & "若 " m a t h f r a k p n o t i n N.
) $
据此，我们定义广义欧拉 $phi$ 函数和戴德金 $psi$ 函数：
$ phi(D) := product_(m a t h f r a k p | D) (N(m a t h f r a k p) - 1) = N(D) product_(m a t h f r a k p | D) (1 - 1/N(m a t h f r a k p)) $
以及
$ psi(M) := product_(m a t h f r a k p^e || M) N(m a t h f r a k p)^(e-1)(N(m a t h f r a k p) + 1) = N(M) product_(m a t h f r a k p | M) (1 + 1/N(m a t h f r a k p)) 。$
（回忆一下，$D$ 是无平方因子的；对任意 $D$，自然地有 $phi(D) = \#(R/D)^times$。）$psi$ 函数计算一个单位指数：见引理 26.6.7。

艾希勒序的艾希勒质量公式（主定理 26.1.5）如下。

#thm("26.1.12", title: [艾希勒质量公式，艾希勒序])[采用 26.1.11 中的记号，有
#eqn("26.1.13")[$m a s s(Cls O) = frac(2 ζ_F(2), (2 pi)^(2n)) d_F^(3/2) h_F phi(D) psi(M).$]]

#rem("26.1.14")[艾希勒在全实数域的一般情形下，运用本章的技巧证明了极大序的艾希勒质量公式 (26.1.13) [Eic38b, Satz 1]；之后又将其推广到平方自由水平 $N$ 的情形（即遗传序）[Eic56a, §4]。布热津斯基 [Brz90, (4.6)] 将其推广为 $bb(Q)$ 上的一般公式；科尔纳 [Kör87, Theorem 1] 则运用伊代尔方法给出推广。]

证明主定理 26.1.5 的经典方法与我们在第 25 章中概述的 $bb(Q)$ 上的证明类似，只是要增加一些处理数域所带来技术细节。我们将先证明 $O$ 为极大序时的公式，然后推出一般情形。第 29 章中，我们将回过头来从伊代尔的观点重新考察艾希勒质量公式，并将其看作体积公式的一个特例（针对一个有限的“商点”集合）。希望本章既能展示经典方法的力量，也能展现其局限，之后我们再用伊代尔方法在此基础上继续发展。

== 26.2　解析类数公式

本节中，为准备讨论四元数情形，我们简要回顾数域 $F$ 的解析类数公式中所需的内容。相关参考资料包括 Borevich–Shafarevich [BS66, Chapter 5]、Lang [Lang94, Chapter VI] 和 Neukirch [Neu99, Chapter VII]。

先引入本章余下部分将一直使用的一些记号。设 $F$ 是次数为 $n := [F : bb(Q)]$ 的数域，具有 $r$ 个实位和 $c$ 个复位，因此 $n = r + 2c$。令 $R := bb(Z)_F$ 为 $F$ 的整数环，$d_F$ 为 $F$ 的判别式。令 $w_F$ 为 $F$ 中单位根的个数，$h_F := \# Cl R$ 为 $F$ 的类数，$R e g_F$ 为 $F$ 的调节子（即 $R^times$ 在闵可夫斯基嵌入下的余体积）。

对满足 $R e(s) > 1$ 的 $s in bb(C)$，定义戴德金 ζ 函数为
$ ζ_F(s) := sum_(a subset.eq R) 1 / N(a)^s $
其中求和遍及 $R$ 的所有非零理想，且 $N(a) = \#(R/a) = [R : a]$ 是绝对范数；这里 $N(a) = Nm(a)$，范数取自 $F$ 到 $bb(Q)$，并取正生成元。

*26.2.1.* 戴德金 ζ 函数在 $R e(s) > 1$ 时收敛，并具有欧拉乘积
#eqn("26.2.2")[$ζ_F(s) = product_(m a t h f r a k p) (1 - 1/N(m a t h f r a k p)^s)^(-1)$]
其中乘积遍及 $R$ 的所有非零素理想；在证明删去有限项后的乘积收敛之后，这一结论形式上由理想的唯一分解推出。

戴德金 ζ 函数具有与黎曼 ζ 函数类似的性质；后者是 $F = bb(Q)$ 时的特例。特别地，我们可以用类似于 25.2.1 的方式将 $ζ_F(s)$ 延拓到 $R e(s) > 0$。对 $a in bb(C)$，记 $ζ_F^*(a)$ 为 $ζ_F$ 在 $s = a$ 处的洛朗级数展开的首项系数。

#thm("26.2.3", title: [解析类数公式])[$ζ_F(s)$ 可解析延拓至 $R e(s) > 0$，并在 $s = 1$ 处有一个简单极点，其留数为
#eqn("26.2.4")[$ζ_F^*(1) = lim_(s arrow.r 1) (s - 1) ζ_F(s)
= frac(2^r (2 pi)^c, w_F sqrt(abs(d_F))) h_F R e g_F.$]]

#rem("26.2.5")[公式 (26.2.4) 称为狄利克雷解析类数公式（尽管狄利克雷定理的原始形式涉及二次型，而非理想类，因此更接近定理 25.2.12）。]

#ex("26.2.6")[当 $F$ 是虚二次域（$r = 0$ 且 $c = 1$）时，我们有 $R e g_F = 1$，定理 26.2.3 即为定理 25.2.12。]

结束本节之前，我们回顾解析类数公式 (26.2.4) 证明中的一些要点，为艾希勒质量公式作准备。

*26.2.7.* 首先，将戴德金 ζ 函数写成对给定理想类 $[b] in Cl(R)$ 中理想的求和：定义部分 ζ 函数
#eqn("26.2.8")[$ζ_(F,[b])(s) := sum_(
  cases(a subset.eq R, [a] = [b])
) 1/N(a)^s$]
它通过与调和级数比较，在 $R e(s) > 1$ 时收敛，因此
#eqn("26.2.9")[$ζ_F(s) = sum_([b] in Cl R) ζ_(F,[b])(s).$]
现在注意到 $[a] = [b]$ 当且仅当 $a = alpha b$，其中非零
$ alpha in b^(-1) = {x in F : x b subset.eq R} ，$
因此，满足 $[a] = [b]$ 的非零理想 $a subset.eq R$ 与 $b^(-1)/R^times$ 中的非零元素之间存在一个双射。于是
#eqn("26.2.10")[$ζ_(F,[b])(s) = frac(1, N(b)^s) sum_(0 ne alpha in b^(-1)/R^times) 1/abs(Nm(alpha))^s.$]

接下来，我们将问题归结为关于 $R^times$ 作用下一个基本域中的格点的问题；考察 $s = 1$ 处的极点留数，则属于一个更一般的框架（下文还会再次运用这一框架）。

#defn("26.2.11")[锥 $X subset.eq bb(R)^n$ 是指在正数倍乘下封闭的子集，即对所有 $t in bb(R)_(>0)$，都有 $t X = X$。]

#thm("26.2.12")[设 $X subset.eq bb(R)^n$ 是一个锥。设 $N : X arrow.r bb(R)_(>0)$ 是满足
$ N(t x) = t^n N(x) quad "对所有" x in X, t in bb(R)_(>0) $
的函数。

假设
#eqn("26.2.13")[$X_(le 1) := {x in X : N(x) le 1} subset.eq bb(R)^n$]
是一个有界子集，其体积为 $vol(X_(le 1))$。设 $Lambda subset.eq bb(R)^n$ 是 $bb(R)^n$ 中一个（满秩）$bb(Z)$-格，并令
$ zeta_(Lambda,X)(s) := sum_(lambda in X sect Lambda) 1 / N(lambda)^s 。$
那么当 $op("Re")(s) > 1$ 时，$zeta_(Lambda,X)(s)$ 收敛，并在 $s = 1$ 处有一个简单极点，其留数为
$ zeta_(Lambda,X)^*(1) = lim_(s arrow.r 1) (s - 1) zeta_(Lambda,X)(s) = vol(X_(le 1)) / c o v o l(Lambda) 。$]

*证明.* 见 Borevich–Shafarevich [BS66, 第5章，第1.1节，定理1]。□

*26.2.14.* 为了将定理 26.2.12 应用于 $zeta_(F,[b])(s)$，我们嵌入 $F arrow.r F_R tilde.eq bb(R)^r times bb(C)^c$，并在 $F_R$ 上赋予内积
#eqn("26.2.15")[$chevron.l x, y chevron.r = sum_(i=1)^r x_i y_i + sum_(j=1)^c 2 op("Re")(x_(r+j) y_(r+j))$]
其中 $x = (x_i)_i$、$y = (y_i)_i in F_R$。这个内积通过重新缩放复坐标，改变了通常的内积；由 $chevron.l , chevron.r$ 诱导的体积形式 $vol$ 是 $bb(R)^r times bb(C)^c$ 上标准勒贝格体积的 $2^c$ 倍。按照这一约定，我们有 $chevron.l x, 1 chevron.r = Tr_(F|bb(Q))(x)$ 且 $c o v o l(R) = sqrt(abs(d_F))$。

接着，取 $Lambda$ 为 $b^(-1)$ 的像，并取 $X$ 为单位群 $R^times$ 作用的一个锥基本域。绝对范数 $N(x) = abs(Nm_(F|bb(Q))(x))$ 满足所需的齐次性条件，且 $X_(le 1)$ 有界，因此由定理 26.2.12 得
#eqn("26.2.16")[$zeta_(F,[b])^*(1) = 1 / N(b) cdot vol(X_(le 1)) / c o v o l(Lambda)$]。

我们有
#eqn("26.2.17")[$c o v o l(Lambda) = c o v o l(R) / N(b) = sqrt(abs(d_F)) / N(b)$]。

计算 $vol(X_(le 1))$ 还需要多做一些工作。

#prop("26.2.18")[我们有
#eqn("26.2.19")[$vol(X_(le 1)) = 2^r (2 pi)^c R e g_F / w_F$]。]

*证明.* 见习题 26.3：证明可以很好地概括为一次“变量代换”，但读者也可能更喜欢阿代尔的观点（第29章），在那里积分“更容易”。详细证明见 Borevich–Shafarevich [BS66, §5.1.3]、Lang [Lang94, §VI.3, 定理3] 和 Neukirch [Neu99, §VII.5]。□

将 (26.2.19) 和 (26.2.17) 代入 (26.2.16)，得到
#eqn("26.2.20")[$zeta_(F,[b])^*(1) = (2^r (2 pi)^c) / (w_F sqrt(abs(d_F))) R e g_F$]；
特别要注意，这与类 $[b]$ 无关！于是解析类数公式（定理 26.2.3）给出
#eqn("26.2.21")[$zeta_F^*(1) = sum_([b]) zeta_(F,[b])^*(1) = ((2^r (2 pi)^c) / (w_F sqrt(abs(d_F)))) R e g_F h_F$]。

== 26.3　四元数代数的经典 ζ 函数

现在我们转而在四元数的情形中证明相应结果，仿照上面的论证。沿用数域 $F$ 的记号。以下始终设 $B$ 是判别式为 $D$ 的 $F$ 上四元数代数，且 $O subset.eq B$ 是一个 $R$-序。（我们主要关注 $O$ 为极大序的情形，但许多定义也适用于一般情形。）

首先，本节定义经典 ζ 函数并证明它有欧拉乘积。

*26.3.1.* 设 $I$ 是一个可逆的整右 $O$-理想，因此 $I subset.eq O$；按定义，$I$ 饱和，故 $O_R(I) = O$。回顾我们定义过 $N(I) = \#(O / I)$；并且 $N(I) = N(nrd(I))^2$（段落 16.4.10）。

例如，若 $a subset.eq R$ 是一个非零理想，则 $N(a O) = N(a)^4$。

我们将 $O$ 的（经典）ζ 函数定义为
#eqn("26.3.2")[$zeta_O(s) := sum_(I subset.eq O) 1 / N(I)^s = sum_n a_n(O) / N(n)^(2s)$]
其中第一个求和遍历所有（非零）整可逆右 $O$-理想，而在第二个求和中定义
#eqn("26.3.3")[$a_n(O) := \#{I subset.eq O : nrd(I) = n}$]
（由引理 17.7.26，$a_n(O)$ 是有限的）。

#lem("26.3.4")[若 $O, O'$ 局部同构，则对所有 $n$ 都有 $a_n(O) = a_n(O')$。]

*证明.* 我们使用格的局部—整体对应（定理 9.4.9）。为简化记号中的括号，我们在完备化上进行论证，不过也可以只在局部化上进行。对所有 $p$，都有 $O'_p = nu_p^(-1) O_p nu_p$，其中某个 $nu_p in B_p^times$；并且除有限多个 $p$ 外，我们可以取 $nu_p = 1$。元素 $nu_p$ 在左乘 $O_p^times$ 和右乘 $O_p'^times$ 的意义下确定。

于是，对一个整可逆右 $O$-理想 $I$，我们对应于唯一的格 $I'$，使得 $I'_p = nu_p^(-1) I_p nu_p$；这个格不依赖于 $nu_p$ 的选取。按构造，$O_R(I'_p) = O'_p$，因此 $O_R(I') = O'$。又由于 $I$ 是整的，$I_p subset.eq O_p$，从而 $I'_p subset.eq nu_p^(-1) I_p nu_p subset.eq O'_p$，故 $I'$ 局部整，因而整。由于 $I$ 可逆，它是局部主的，所以 $I'$ 也局部主，因而可逆。最后，再逐局部检查可得 $nrd(I') = nrd(I)$。

将此论证从 $I'$ 反向应用于 $I$，可见相应的理想集合之间存在双射，结论得证。□

*26.3.5.* 由引理 26.3.4 可知，$zeta_O(s)$ 只依赖于 $O$ 的属。由于 $B$ 中极大序的属唯一，仿照数域的情形，我们记 $zeta_B(s) = zeta_O(s)$，其中 $O$ 是任意极大序。

接下来，我们要为 $zeta_O(s)$ 建立欧拉乘积。我们先证明一个关于可逆格分解的更一般结果。

#lem("26.3.6")[设 $I$ 是一个可逆整格，并假设 $nrd(I) = m n$，其中 $m, n subset.eq R$ 是互素理想。那么存在唯一的可逆整格 $J$，使得 $I$ 与 $J^(-1)$ 相容，$I J^(-1)$ 为整格，且 $nrd(J) = m$。]

*证明.* 我们使用格的局部—整体对应，并定义 $J subset.eq B$ 为满足下式的唯一格：
#eqn("26.3.7")[$J_(p) := cases(
  O_(p) & p n o t i n m n,
  I_(p) & p in m,
  O_(p) & p in n
)$]
由于这些性质局部成立，我们有 $O_R(J) = O$ 且 $nrd(J) = m$。整性和可逆性都是局部性质；因为它们对 $I$ 成立，所以对 $J$ 也成立。最后，我们计算得：对所有 $p n o t i n n$，$(I J^(-1))_(p) = O_(p)$；而对所有 $p in n$，$(I J^(-1))_(p) = I_(p)$。因此 $I J^(-1)$ 局部整，故为整格。$J$ 的唯一性可直接验证（习题 26.4）。□

*26.3.8.* 考虑引理 26.3.6 中的情形。令 $I' = I J^(-1)$。于是 $I = I'J$，并且 $I'$ 是整的、可逆的（段落 16.5.3），且与 $J$ 相容。由于 $nrd(I') = n$，我们已将 $I$ “分解”了。

我们有 $O_R(I') = O_L(J)$，由相容性可知；但这个共同的序只在局部与 $O$ 同构，因为 $I'$、$J$ 局部主，却未必是主的。因此，从某种意义上说，这个分解不是在 $O$ 上，而是在 $O$ 的属上进行的——不过这只是无关紧要的推广。

#prop("26.3.9")[若 $m, n$ 互素，则 $a_(m n)(O) = a_m(O) a_n(O)$。]

*证明.* 记 $A_n(O)$ 为满足 $nrd(I) = n$ 的整可逆右 $O$-理想 $I$ 的集合。于是 $\#A_n(O) = a_n(O)$。由引理 26.3.6，存在映射
#eqn("26.3.10")[$A_(m n)(O) arrow.r A_n(O), quad I mapsto J$]

我们断言该映射是满射，并且每个纤维的基数都是 $a_m(O)$。事实上，以下观察同时推出这两个结论：若 $J in A_n(O)$ 且 $O' = O_L(J)$，那么对每个 $I' in A_m(O')$，都有 $I'$ 与 $J$ 相容，且 $I = I'J in A_(m n)(O)$，反之亦然。因此，(26.3.10) 的纤维与 $A_m(O')$ 对应，其基数为 $a_m(O') = a_m(O)$，最后一个等式由引理 26.3.4 得出。□

*26.3.11.* 由命题 26.3.9 和 $R$ 中理想的唯一分解性可得，$zeta_O$ 有欧拉乘积
#eqn("26.3.12")[$zeta_O(s) = product_p zeta_(O_p)(s)$]
其中
#eqn("26.3.13")[$zeta_(O_p)(s) := sum_(I_p subset.eq O_p) 1 / N(I_p)^s = sum_(e=0)^infinity a_(p^e)(O) / N(p)^(2e s)$]。

#rem("26.3.14")[按照 Solomon [Sol77] 的做法，可以用与 (26.3.2) 相同的方式定义数域上半单代数的 ζ 函数：见 Bushnell–Reiner [BR85] 关于非交换数论解析方法的综述。]

#rem("26.3.15")[L 函数的世界既丰富又深邃：关于自守 L 函数解析理论的历史性精彩综述，见 Gelbart–Miller [GM2004]。特别地，本节没有给出 ζ 函数（或 L 函数）的一般定义；不过，通常认为 Selberg 类包含了必要的基本特征：定义为狄利克雷级数、可亚纯延拓到复平面、具有欧拉乘积和函数方程。参见例如 Conrey–Ghosh [CG93] 及其中的参考文献。]

== 26.4　极大序中理想的计数

现在我们来计数素数幂范数的理想。由局部—整体对应，有双射
$ {I subset.eq O : nrd(I) = p^e} arrow.r {I_p subset.eq O_p : nrd(I_p) = p^e} 。$
因此，只需计算局部情形中的理想个数。本节对极大序进行这一计数。

设 $p subset.eq R$ 是一个（非零）素理想，并令 $q := Nm(p)$。设 $O_p subset.eq B_p$ 是一个极大序。令
$ a_(p^e)(O_p) = \#{I_p = alpha_p O_p subset.eq O_p : nrd(I_p) = p^e} $
表示范数为 $p^e$ 的整右 $O_p$-理想的个数。由于 $O_p$ 是极大序，每个非零理想都可逆；又因为 $R_p$ 是离散赋值环，所有这类可逆理想都是主理想。

#lem("26.4.1")[设 $O_p subset.eq B_p$ 是极大序，且 $e in bb(Z)_(ge 0)$。

(a) 若 $B_p$ 是除环，则每个整右 $O_p$-理想都是极大理想的幂，并且 $a_(p^e)(O_p) = 1$。]

(b) 若 $B_p tilde.eq M_2(F_p)$，从而 $O_p tilde.eq M_2(R_p)$，则约化范数为 $p^e$ 的右整 $O_p$-理想的集合与下列集合一一对应：
$
mat(pi^u, 0; c, pi^v)
: u, v in bb(Z)_(ge 0), u + v = e, c in R/p^v
$
并且
#eqn("26.4.2")[$a_(p^e)(O_p) = 1 + q + dots.c + q^e.$]

*证明.* 对于 (a)，若 $p$ 分歧，则由第 13.3 节的结果，存在唯一的极大序 $O_p$，它有唯一的（双边）极大理想 $J_p$，满足 $nrd(J_p)=p$，且 $O_p$ 的所有理想都是 $J_p$ 的幂。

证明 (b) 时，我们使用初等因子理论（在右侧进行列变换）。设 $O_p=M_2(R_p)$。令 $I_p=alpha_p O_p$ 是一个范数为 $p^e$ 的右整 $O_p$-理想，并令 $pi$ 为 $p$ 的一个一致化子。由初等因子理论，我们可以写成
$
alpha_p = mat(pi^u, 0; c, pi^v)
$
其中 $u,v in bb(Z)_(ge 0)$ 是唯一满足 $u+v=e$ 的数，而 $c in R$ 作为 $R/p^v$ 中的元素唯一确定（习题 26.6）。因此，这类理想的个数等于 $sum_(v=0)^e q^v=1+q+dots.c+q^e$。□

*26.4.3.* 还有一种非常有用的一一对应。我们称整右 $O$-理想 $I$ 是 $p$-本原的，如果它不包含 $p O$（因此我们不能写成 $I=p I'$，其中 $I'$ 是整理想）。

对于交换环 $A$，定义 $A$ 上的射影直线为集合
$
P^1(A) := {(x,y) in A^2 : x A + y A = A}/A^times
$
并将等价类记为 $(x:y) in P^1(A)$。

于是，对于 $O_p=M_2(R_p)$，有一一对应
#eqn("26.4.4")[$P^1(R/p^e) arrow.r {I_p subset.eq O_p : I_p " primitive and " nrd(I_p)=p^e}
quad (a:c) mapsto mat(a,0;c,0) O_p + p^e O_p.$]

(26.4.4) 右侧中任一形式的理想，都是约化范数为 $p^e$ 的本原右整 $O_p$-理想。反过来，设 $I_p=alpha_p O_p$ 是本原的。我们有 $nrd(alpha_p) equiv 0 " (mod " p^e ")"$。通过考察 $alpha_p$ 的左核，我们为 $I_p$ 找到一种“标准形式”。令
$
L := {x in (R/p^e)^2 : x alpha_p equiv 0 " (mod " p^e ")"}.
$
我们断言 $L$ 是秩为 1 的自由 $R/p^e$-模。事实上，因为 $I_p$ 是本原的，$alpha_p n e u i v 0 " (mod " p)$，所以 $L$ 在 $R/p$ 上是一维的；由亨泽尔引理可知，$L$ 也是一维的。因此，$L$ 有唯一的生成元 $(a:c) in P^1(R/p^e)$。于是我们定义映射 $I_p mapsto (-c:a)$，并验证它给出了 (26.4.4) 的逆映射。

由于当 $e ge 1$ 时 $\#P^1(R/p^e)=q^e+q^(e-1)$，我们重新得到计数公式 (26.4.2)：
$
a_(p^e)(O_p) = sum_(i=0)^(floor(e/2)) \#P^1(R/p^(e-2i)) = q^e + q^(e-1) + dots.c + q + 1.
$

*26.4.5.* 引理 26.4.1 蕴含了 $zeta_(B_p)(s)=zeta_(O_p)(s)$ 的一个因式分解。记
#eqn("26.4.6")[$zeta_(F_p)(s) = sum_(e=0)^infinity 1/q^(e s) = (1-q^(-s))^(-1),$]
于是 $zeta_F(s)=product_p zeta_(F_p)(s)$。

#cor("26.4.7")[
我们有
$
zeta_(B_p)(s) = cases(
(1-q^(-2s))^(-1) & "若 " p " 分歧；",
(1-q^(-2s))^(-1)(1-q^(1-2s))^(-1) & "若 " p " 分裂。"
)
$
等价地，
$
zeta_(B_p)(s) = cases(
zeta_(F_p)(2s) & "若 " p " 分歧；",
zeta_(F_p)(2s)zeta_(F_p)(2s-1) & "若 " p " 分裂。"
)
$
]

*证明.* 我们使用引理 26.4.1。若 $B_p$ 是除环，则适用引理 26.4.1(a)，结论立即成立。对于第二种情形，我们计算
$
zeta_(B_p)(s)
&= sum_(e=0)^infinity (1+q+dots.c+q^e)/q^(2e s) \
&= sum_(e=0)^infinity (1-q^(e+1))/((1-q)q^(2e s)) \
&= 1/(1-q) sum_(e=0)^infinity 1/q^(2e s) - q/(1-q) sum_(e=0)^infinity 1/q^((2s-1)e) \
&= 1/(1-q) (1/(1-q^(-2s)) - q/(1-q^(1-2s))) \
&= 1/((1-q^(-2s))(1-q^(1-2s))),
$
如所述。□

我们已经证明了以下结果。

#thm("26.4.9", title: [极大序的 $zeta_B(s)$ 的因式分解])[
设 $B$ 是判别式为 $D=disc B$ 的四元数代数。则
#eqn("26.4.10")[$zeta_B(s) = product_p zeta_(B_p)(s)
= zeta_F(2s)zeta_F(2s-1) product_(p|D)(1-N(p)^(1-2s)).$]
]

*证明.* 结合欧拉乘积 (26.3.11) 与推论 26.4.7。□

#cor("26.4.11")[
$zeta_B(s)$ 在 $s=1$ 处有一个简单极点，其留数为
#eqn("26.4.12")[$zeta_B^*(1) := lim_(s arrow.r 1) (s-1)zeta_B(s)
= zeta_F(2)zeta_F^(1) product_(p|D)(1-N(p)^(-1)).$]
]

*证明.* 由于 $zeta_F(s)$ 仅在 $s=1$ 处有简单极点，且其留数已在定理 26.2.3 中计算，因此 $zeta_B(s)$ 在 $s=1$ 处只有一个简单极点。□

== 26.5　艾希勒质量公式：极大序

现在我们完成艾希勒质量公式（主定理 26.1.5）对于极大序 (26.1.13) 的证明。在下一节中，我们将由此推出一般公式：对于非极大序，每个整除判别式的素数都会带来额外因子，因此将这些因子另行处理更为简单。

本节中，我们假设 $B$ 是定定四元数代数，因此 $F$ 是全实域（且 $d_F>0$）。特别地，$B$ 是除代数。我们在 26.1.3 中看到，按理想类的自同构群（模去标量）大小的倒数加权是自然的。为此，注意到 $R^times$ 是 $O^times$ 的中心正规子群，我们证明以下引理。

#lem("26.5.1")[$O^times/R^times$ 是有限群。]

*证明.* 在引理 17.7.13 中，我们证明了
$
O^1 := {gamma in O^times : nrd(gamma)=1}
$
是有限群：将 $O$ 嵌入 $B_R tilde.eq R^(4n)$，并相对于绝对约化范数（见 17.7.10）视为一个欧几里得格即可。由于 $O^1 sect R^times={plus.minus 1}$，约化范数给出正合列
#eqn("26.5.2")[$1 arrow.r O^1/{plus.minus 1} arrow.r O^times/R^times
o v e r s e t(nrd)(arrow.r) R^times/R^(times 2).$]
由狄利克雷单位定理，群 $R^times$ 是有限生成的（秩为 $r+c-1$），因此 $R^times/R^(times 2)$ 是有限阿贝尔 2-群。结论随之成立。□

我们将在第 32 章详细考察单位群。有了这一有限性结论，我们作如下定义。

#defn("26.5.3")[
定义 $O$ 的质量为
$
m a s s(Cls O) := sum_([J] in Cls O) 1/w_J,
$
其中 $w_J=[O_(L(J))^times:R^times] in bb(Z)_(ge 1)$。
]

#thm("26.5.4", title: [艾希勒质量公式])[
设 $O$ 是全定四元数代数 $B$ 中的一个极大序，且 $B$ 的判别式为 $D$。则
$
m a s s(Cls O) = (2 zeta_F(2) h_F d_F^(3/2) phi(D))/(2pi)^(2n),
$
其中 $phi(D)=product_(p|D)(N(p)-1)$。
]

遵循经典情形中证明解析类数公式的策略，为证明定理 26.5.4，我们将把 $zeta_O(s)$ 写成右理想类上的和，并通过体积计算分析它在 $s=1$ 处的留数。

*26.5.5.* 对于一个整可逆右 $O$-理想 $J$，令
#eqn("26.5.6")[$zeta_(O,[J])(s) := sum_(I subset.eq O, [I]=[J]) 1/N(I)^s.$]
则
$
zeta_O(s) = sum_([J] in Cls O) zeta_(O,[J])(s).
$
$[I]=[J]$ 当且仅当 $I tilde.eq J$，当且仅当存在非零 $alpha in J^(-1)$ 使得 $I=alpha J$。由于 $mu J=J$ 当且仅当 $mu in O_(L(J))^times$（习题 16.3），因此
#eqn("26.5.7")[$zeta_(O,[J])(s) = 1/N(J)^s sum_(alpha in J^(-1)/O_(L(J))^times) 1/N(alpha)^s.$]

由引理 26.5.1，我们有
#eqn("26.5.8")[$w_J := [O_(L(J))^times:R^times] in bb(Z)_(> 0).$]

于是 (26.5.7) 变为
#eqn("26.5.9")[$zeta_(O,[J])(s) = 1/(w_J N(J)^s) sum_(alpha in J^(-1)/R^times) 1/N(alpha)^s.$]

#prop("26.5.10")[
令 $N:=discrd(O)$。则 $zeta_(O,[J])(s)$ 在 $s=1$ 处有一个简单极点，留数为
$
zeta_(O,[J])^*(1)
= (2^n(2pi)^(2n)R e g_F)/(8w_J d_F^2 N(N)).
$
]

*证明.* 我们利用定理 26.2.12 将留数与体积联系起来。我们再次回顾 17.7.10：它给出
$
J^(-1) arrow.r B arrow.r B_R := B tensor_Q R tilde.eq H^n tilde.eq R^(4n)
$
的结构，使其成为相对于绝对约化范数的欧几里得格 $Lambda subset.eq R^(4n)$。在定理 26.2.12 中，我们取函数 $N$ 为绝对范数 $N$（回顾 16.4.8）。

我们断言
#eqn("26.5.11")[$"covol"(cal(O)) = frac(d_F^2 N(N), 2^n).$]

通过相容的实数缩放，只需证明该关系对某个序成立；我们选取
#eqn("26.5.12")[$cal(O) = RR oplus RR i oplus RR j oplus RR k.$]
这里，格 $RR subset.eq F_R$ 的余体积为 $sqrt(d_F)$，所以 $RR^4$ 的余体积为 $d_F^2$；序 $ZZ oplus ZZ i oplus ZZ j oplus ZZ k$ 的约化判别式为 $4$ 且余体积为 $1$；将这些合并起来，即验证了式 (26.5.11)。

于是，由式 (26.5.11) 以及 $N(J) = [cal(O) : J]_ZZ = [J^(-1) : cal(O)]$，得到
#eqn("26.5.13")[$"covol"(Lambda) = frac(d_F^2 N(N), N(J))
  = frac("covol"(cal(O)), 2^n N(J)).$]

接下来，群 $O_L(J)^times$ 作用在 $J^(-1)$（以及 $B_R$）上；该群包含 $RR^times$，且其指数有限，记为 $w_J = [O_L(J)^times : RR^times]$，因此
#eqn("26.5.14")[$"vol"(O_L(J)^times backslash B_R)
  = frac(1, w_J) "vol"(RR^times backslash B_R).$]

乘法给出一个同构
$B_(R, le 1) tilde.eq F_(R, le 1) times (H^1)^n$，

因此
#eqn("26.5.15")[$X_(le 1) = RR^times backslash B_(R, le 1)
  tilde.eq (E backslash F_(R, le 1)) times ({plus.minus 1} backslash (H^1)^n),$]
其中 $E subset.eq RR^times$ 通过平方作用。于是
#eqn("26.5.16")[$"vol"(RR^times backslash F_(R, le 1))
  = 2^(2^n - 1) "Reg"_F = 4 "Reg"_F.$]

因此
#eqn("26.5.17")[$"vol"(X_(le 1))
  = frac((2 pi^2)^n "Reg"_F, 8 w_J).$]

由定理 26.2.12，结合式 (26.5.13) 与式 (26.5.17)，得到
#eqn("26.5.18")[$ zeta^*_(O,[J])(1)
  = frac(2^n (2 pi)^(2n) "Reg"_F, 8 w_J d_F^2 N(N)). $]
□

现在我们完成证明。

*定理 26.5.4 的证明.* 现在设 $cal(O) subset B$ 是一个极大序，并记相应的函数为 $zeta_B(s)$ 与 $zeta_(B,[J])(s)$。我们比较推论 26.4.11 与命题 26.5.10 给出的留数值。由于 $zeta_B(s)$ 以及每个 $zeta_(B,[J])(s)$ 在 $s = 1$ 处都有简单极点，所以
$
zeta_B^*(1) = sum_( [J] in Cls cal(O)) zeta_(B,[J])^*(1).
$

由式 (26.4.12)，
#eqn("26.5.19")[$zeta_B^*(1)
  = zeta_F(2) zeta_F^*(1) product_(frak(p) | D)
  (1 - 1/N(f r a k(p)))
  = zeta_F(2) zeta_F^*(1) frac(phi(D), N(D)).$]

由解析类数公式（定理 26.2.3），
$
zeta_F^*(1) = frac(2^n, 2 sqrt(d_F)) h_F "Reg"_F,
$
因为 $w_F = 2$（$F$ 是全实域）。

将引理 26.5.10 中的留数相加，得到
#eqn("26.5.20")[$ frac(2^n zeta_F(2) h_F "Reg"_F phi(D),
    4 sqrt(d_F) N(D))
  =
  frac(2^n (2 pi)^(2n) "Reg"_F,
    8 d_F^2 N(D))
  sum_([J] in Cls cal(O)) 1/w_J. $]

约去公因子，得到
#eqn("26.5.21")[$ "mass"(Cls cal(O))
  = sum_([J] in Cls cal(O)) 1/w_J
  = frac(4, (2 pi)^(2n))
    zeta_F(2) d_F^(3/2) h_F phi(D). $]
证明完毕。□

#rem("26.5.22")[在这一情形下，关于使用 Epstein ζ 函数的另一种直接方法，参见 Sands [San2017]。]

== 26.6　艾希勒质量公式：一般情形

现在我们考虑艾希勒质量公式的一般情形，其中包括两个步骤。首先，我们将子序的类集与一个（极大）上序的类集联系起来；其次，我们通过单位群的群作用计算这个映射的纤维。

在这些步骤中，我们更新记号，并允许 $B$ 是 $F$ 上的定或不定四元数代数。

*26.6.1.* 令 $O' supset.eq O$ 是一个 $R$-上序，并假设存在一个素理想 $frak(p)$，使得对所有素理想 $frak(q) ne frak(p)$ 都有 $O'_(frak(q)) = O_(frak(q))$。我们如下细化习题 17.3(b) 中的映射。对于 $I subset.eq O$ 的右 $O$-理想，我们定义通过扩张得到的右 $O'$-理想
$
rho(I) = I O' subset.eq O'.
$
于是 $rho$ 诱导出一个映射
#eqn("26.6.2")[$ Cls O arrow.r Cls O',
  quad [I] mapsto [I O'], $]
该映射良定义且满射（习题 26.5(a)）。令 $[I'] in Cls O'$，并考虑
$
rho^(-1)(I') = { I subset.eq O : I O' = I' },
$
即扩张映射在 $I'$ 上的纤维。

我们定义群 $O'_(frak(p))^times$ 在 $rho^(-1)(I')$ 上的作用如下。写成 $I'_(frak(p)) = beta_(frak(p)) O'_(frak(p))$。对于 $mu_(frak(p)) in O'_(frak(p))^times$，令 $I chevron.l mu_(frak(p)) chevron.r$ 为唯一的格（此记号意在表示“由 $mu_(frak(p))$ 生成的格”），使得
$
(I chevron.l mu_(frak(p)) chevron.r)_(frak(p))
= beta_(frak(p)) mu_(frak(p)) O_(frak(p))
$
且对所有 $frak(q) ne frak(p)$，
$
(I chevron.l mu_(frak(p)) chevron.r)_(frak(q))
= I_(frak(q)) = I'_(frak(q)),
$
其中使用了局部—整体字典（定理 9.4.9）。

这定义了 $O'_(frak(p))^times$ 的一个右作用；它在 $rho^(-1)(I')$ 上自由传递，而该作用的核显然是子群 $O_(frak(p))^times$。因此
$
\#rho^(-1)(I') = [O'_(frak(p))^times : O_(frak(p))^times].
$

现在考察纤维中的类。若 $mu_(frak(p)), nu_(frak(p)) in O'_(frak(p))^times$ 满足
$
[I chevron.l mu_(frak(p)) chevron.r]
= [I chevron.l nu_(frak(p)) chevron.r] in Cls O,
$
则存在 $alpha in B^times$ 使得
$
alpha I chevron.l mu_(frak(p)) chevron.r
= I chevron.l nu_(frak(p)) chevron.r
$
并且通过扩张有 $alpha I' = I'$，所以 $alpha in O_L(I')$，反之亦然。因此我们有一个双射
#eqn("26.6.3")[$ Cls O tilde.eq
  union_([I'] in Cls O') O_L(I')^times backslash rho^(-1)(I'). $]

另见 Pacetti–Sirolli [PS2014, §3]。

#prop("26.6.4")[
令 $O' supset.eq O$ 是一个 $R$-上序，并假设存在一个素理想 $frak(p)$，使得对所有素理想 $frak(q) ne frak(p)$ 都有 $O'_(frak(q)) = O_(frak(q))$。则
$
"mass"(Cls O)
= [O'_(frak(p))^times : O_(frak(p))^times]
  "mass"(Cls O').
$
]

*证明.* 由式 (26.6.3)，我们得到
$
"mass"(Cls O)
= sum_([I] in Cls O) 1/w_I
= sum_([I'] in Cls O') sum_(
  I O' = I') 1/w_I
$
以及
#eqn("26.6.5")[$ "mass"(Cls O)
  = sum_([I'] in Cls O')
    [O'_(frak(p))^times : O_(frak(p))^times] frac(1, w_(I'))
  = [O'_(frak(p))^times : O_(frak(p))^times]
    "mass"(Cls O'). $]
如所断言。□

为了应用命题 26.6.4，我们需要计算单位群的指数；这个量取决于（局部定义的）艾希勒符号。对于素理想 $frak(p)$，定义
#eqn("26.6.6")[$lambda(O, frak(p))
  := frac(1 - N(f r a k(p))^(-2),
    1 - N(f r a k(p))^(-1))
  =
  cases(
    1 + 1/q & "if" (O | frak(p)) = 1,
    1 - 1/q & "if" (O | frak(p)) = -1,
    1 - 1/q^2 & "if" (O | frak(p)) = 0.
  )$]

#lem("26.6.7")[
令 $O' supset.eq O$ 是两个 $R$-序之间的包含关系，且 $O'$ 为极大序。则
$
[O'_(frak(p))^times : O_(frak(p))^times]
=
[O'_(frak(p)) : O_(frak(p))] lambda(O, frak(p))
times
cases(
  1 & "if" )$frak(p)$ "在" $B$ "中分裂""；"
  (1 - 1/q)^(-1) & "if" $frak(p)$ "在" $B$ "中分歧""。"
)
$
]

*证明.* 我们遵循 Körner [Kör85, §3]。为证明该引理，我们可以在 $frak(p)$ 处局部化，因此省略下标。取 $n in ZZ_(ge 1)$，使得 $frak(p)^n O' subset.eq frak(p) O$。则
$
[O'^times : O^times]
=
frac(
  [O'^times : 1 + frak(p) O']
  [1 + frak(p) O' : 1 + frak(p)^n O'],
  [O^times : 1 + frak(p) O]
  [1 + frak(p) O : 1 + frak(p)^n O']
).
$

对于 $gamma, delta in 1 + frak(p) O$，有
$
gamma delta^(-1) in 1 + frak(p)^n O'
$
当且仅当
$
gamma - delta in frak(p)^n O'.
$
因此
$
[1 + frak(p) O : 1 + frak(p)^n O']
= [frak(p) O : frak(p)^n O']
= [O : frak(p)^(n-1) O']
$
并且对 $O'$ 也有类似结论，所有指数均取为阿贝尔群的指数。因此
$
frac([1 + frak(p) O' : 1 + frak(p)^n O'],
  [1 + frak(p) O : 1 + frak(p)^n O'])
= [O' : O].
$

对于其他各项，我们回顾引理 24.3.12。我们分情形讨论，并注意到若 $(O' | frak(p)) = -1$，则根据分类（习题 24.3）必有 $epsilon = -1, 0$；这留下 6 种情形需要计算。例如，若 $(O' | frak(p)) = *$ 且 $(O' | frak(p)) = 1$，则
$
frac([O'^times : 1 + frak(p) O'],
  [O^times : 1 + frak(p) O])
= frac(q (q - 1)^2 (q + 1), q^2 (q - 1)^2)
= 1 + 1/q.
$

其他情形类似（习题 26.8）。□

现在我们可以完成证明。

*主定理 26.1.5 的证明.* 首先，对包含 $O$ 的一个极大序 $O' supset.eq O$ 应用定理 26.5.4，得到
#eqn("26.6.8")[$"mass"(Cls O')
  =
  frac(2 h_F d_F^(3/2) N(D), (2 pi)^(2n))
  product_(frak(p) | D)
  (1 - 1/N(f r a k(p))).$]

由命题 26.6.4 与引理 26.6.7，有
$
"mass"(Cls O)
= "mass"(Cls O')
  product_(frak(p) | N)
  [O'_(frak(p))^times : O_(frak(p))^times]
$
$
= "mass"(Cls O') [O' : O]_ZZ
  product_(frak(p) | D)
  (1 - 1/N(f r a k(p)))
  product_(frak(p) | N) lambda(O, frak(p))
$
$
= frac(2 h_F d_F^(3/2) N(N), (2 pi)^(2n))
  product_(frak(p) | N) lambda(O, frak(p)),
$
其中使用了
$
N(N) = N(D) [O' : O]_ZZ.
$
□

== 26.7　类数为一

为了对质量的总体大小有所了解，考虑如下结果。

*26.7.1.* 设 $m(D, M)$ 是任意一个层为 $M$ 的艾希勒序的质量。与布劳尔–西格尔定理类似，当 $d_F "Nm"(D M) arrow.r infinity$ 且次数 $n$ 固定时，有
#eqn("26.7.2")[$log m(D, M) tilde.eq frac(3,2) log d_F + log h_F + log "Nm"(D M)$]
参见习题 26.9。特别地，当 $F = bb(Q)$ 时，
$log m(D, M) tilde.eq log(D M)$。
由于 $F$ 是全实的，通常预期 $h_F$ 与 $d_F$ 相比很小——但是存在一族调节子很小的实二次域；Chowla 首先研究了这族域，其中 $log h_F tilde.eq frac(1,2) log d_F$，这一结果归于 Montgomery–Weinberger [MW77]。

作为本节的总结，与第 25.4 节（在 $bb(Q)$ 上）一样，艾希勒质量公式现在可以用来解决四元数序的类数为一问题，即全实域上的定定四元数序的类数为一问题。Kirschmer–Lorch [KL2016] 最近开展了这项工作：他们给出了类型数为一的定定序的完整列表；再次利用 $| "Typ" O | le | "Cls" O |$，可以证明如下定理。

#thm("26.7.3", title: [基尔施默–洛奇])[存在 4194 个原始正定三元二次型的单类属（等价地，满足 $| "Typ" O | = 1$ 的定定四元数序 $O$，按同构计）：它们出现在 30 个可能的基域上，基域次数至多为 5。

恰好存在 154 个类数为一的定定四元数序 $O$ 的同构类；其中 144 个是戈伦斯坦的，10 个是非戈伦斯坦的。]

#rem("26.7.4")[Kirschmer–Lorch [KL2016] 还枚举了双类属；完整列表可在线获得 [KLwww]。Cerri–Chaubert–Lezowski [CCL2013] 也研究了全定的欧几里得序，即全实域上的欧几里得序，并给出了在 $bb(Q)$ 以及二次域上的完整列表：所有这些序关于约化范数都是欧几里得的。]

== 26.8　函数方程与分类

作为本章的结束，我们讨论函数方程及其在数域上四元数代数分类中的重要应用。本节是第 29 章材料的预览（也是学习该章的动机！），但我们将结果置于与本章结果相同的脉络中。

继黎曼之后，我们将 $zeta(s) := sum_(n=1)^infinity n^(-s)$ 完备化为函数
$xi(s) := pi^(-s/2) zeta(s) Gamma(s/2)$，

其中 $Gamma(s)$ 是复 $Gamma$ 函数（习题 26.2）。黎曼证明了 $xi(s)$ 延拓为 $bb(C)$ 上的亚纯函数，并满足函数方程
#eqn("26.8.1")[$xi(1 - s) = xi(s)$]

（通常也将 $xi(s)$ 乘以 $s(1-s)$，以消去 $s = 0, 1$ 处的极点。）我们将在第 29.1 节证明这一点——等不及的读者可以先翻到那里！

*26.8.2.* 这一结果可以推广到戴德金 ζ 函数（沿用第 26.2 节中的记号）。定义
#eqn("26.8.3")[$Gamma_R(s) := pi^(-s/2) Gamma(s/2), quad Gamma_C(s) := 2 (2 pi)^(-s) Gamma(s)$]
于是我们定义完备的戴德金 ζ 函数为
#eqn("26.8.4")[$xi_F(s) := |d_F|^(s/2) Gamma_R(s)^r Gamma_C(s)^c zeta_F(s)$]
那么，对所有 $s in bb(C)$，$xi_F(s)$ 满足函数方程
#eqn("26.8.5")[$xi_F(1-s) = xi_F(s)$]
我们将使用伊代尔方法，在推论 29.10.3(a) 中证明式 (26.8.5)；这一证明也将说明上述完备化定义的动机。现在，我们先借用未来的结果。函数方程通过下式给出 $zeta_F(s)$ 到 $bb(C)$ 的亚纯延拓：
#eqn("26.8.6")[$zeta_F(1-s) = zeta_F(s) frac(|d_F|^(s - 1/2), 4^c pi^n) frac(Gamma(s/2)^r Gamma(s)^c, Gamma((1-s)/2)^r Gamma(1-s)^c)$]

*26.8.7.* 利用函数方程 (26.8.6)，我们可以重写式 (26.2.4)，得到更简洁的表达式
#eqn("26.8.8")[$zeta_F^a s t(0) := lim_(s arrow.r 0) s^(-(r+c-1)) zeta_F(s) = frac(h_F "Reg"_F, w_F)$]
特别地，根据狄利克雷单位定理，$zeta_F$ 在 $s = 0$ 处有一个 $r + c - 1$ 阶的零点；这正是 $R$ 的单位群的秩。

用完备的戴德金 ζ 函数表示，我们发现 $xi_F(s)$ 延拓为 $bb(C) setminus {0, 1}$ 上的解析函数，在 $s = 0, 1$ 处有简单极点，其留数为
#eqn("26.8.9")[$xi_F^a s t(0) = xi_F^a s t(1) = frac(2^(r+c) h_F "Reg"_F, w_F)$]

#ex("26.8.10")[当 $F$ 是虚二次域时（$r = 0$ 且 $c = 1$），我们有 $"Reg"_F = 1$ 以及 $zeta_F^a s t(0) = zeta_F(0)$，所以 $h_F / w_F = zeta_F(0)$；特别地，当 $|d_F| > 4$ 时，$h_F = 2 zeta_F(0)$。]

现在转向四元数的推广。

*26.8.11.* 定理 26.4.9 中 $zeta_B(s)$ 的分解，结合 $zeta_F(s)$ 的函数方程，蕴含了 $zeta_B(s)$ 的函数方程。这个函数方程最适合用完备的 ζ 函数来表述。回忆
$ zeta_B(s) = zeta_F(2s) zeta_F(2s - 1) p r o d_(frak(p) | D) (1 - "Nm"(frak(p))^(1 - 2s)) 。$

正如函数 $zeta_F$ 完备化为具有简单函数方程的 $xi_F$ 一样，我们类似地将 $zeta_B$ 完备化为
#eqn("26.8.12")[$xi_B(s) := xi_F(2s) xi_F(2s - 1) p r o d_(frak(p) | D) ("Nm"(frak(p))^s (1 - "Nm"(frak(p))^(1 - 2s))) p r o d_(v in Omega) (2s - 1)$]
其中 $Omega subset.eq "Ram" B$ 是 $B$ 中分歧的实位所组成的集合。定义 (26.8.12) 的动机在于函数方程的简洁性；另见下文注 26.8.15。

写成另一种形式，
#eqn("26.8.13")[$xi_B(s) = (2 pi)^t (|d_F|^4 "Nm"(D)^2)^(s/2) Gamma_B(s) zeta_B(s)$]
其中 $t$ 是分裂实位的个数，因此 $| "Pl"(F) | = |Omega| + t$，
#eqn("26.8.14")[$Gamma_B(s) := Gamma_R(2s)^r Gamma_R(2s + 1)^(r-t) Gamma_R(2s - 1)^t Gamma_C(2s)^c Gamma_C(2s - 1)^c$]
并且我们使用了公式
$ (2s - 1) Gamma_R(2s - 1) = 2 (s - 1/2) pi^(-(2s-1)/2) Gamma(s - 1/2) = (2 pi) pi^(-(2s+1)/2) Gamma(s + 1/2) = 2 pi Gamma_R(2s + 1) 。$

#rem("26.8.15")[完备化因子 (26.8.12) 并非任意选取；从伊代尔的观点看，它们具有自然的解释。也许这正是采用伊代尔方法的一个动机：也就是说，它有助于确定这类量！更多内容见第 29.8 节。]

从 (26.8.12) 可以容易地读出一些性质。

#prop("26.8.16", title: [解析延拓，函数方程])[令 $m = | "Ram" B |$。则下列陈述成立。

(a) $xi_B(s)$ 延拓为 $bb(C)$ 上的亚纯函数，并且在 $bb(C) setminus {0, 1/2, 1}$ 上全纯，在 $s = 0, 1$ 处有简单极点。

(b) $xi_B(s)$ 满足函数方程
#eqn("26.8.17")[$xi_B(1-s) = (-1)^m xi_B(s)$]

(c) $xi_B(s)$ 在 $s = 1/2$ 处有 $2-m$ 阶极点；特别地，如果 $m ge 2$，则 $xi_B(s)$ 在 $s = 1/2$ 处全纯。]

*证明.* (a) 由 (26.8.12) 得出，因为根据 26.8.7，$xi_F(s)$ 在 $bb(C) setminus {0,1}$ 上全纯，并在 $s = 0,1$ 处有简单极点。(c) 同样由 (b) 得出，因为 (26.8.12) 中的其他因子在 $s = 1/2$ 处都有一个简单零点。

为了证明 (b)，我们考察定义 (26.8.12) 中的每一项。对 $xi_F(s)$ 应用 (26.8.5) 中的函数方程，并令 $s arrow 1-s$，得到
#eqn("26.8.18")[$xi_F(2(1-s)) xi_F(2(1-s)-1) = xi_F(2-2s) xi_F(1-2s)$]\
  $ = xi_F(1-(2-2s)) xi_F(1-(1-2s)) = xi_F(2s-1) xi_F(2s) $


对于
$ e l l(s) = q^s (1-q^(1-2s)) = q^s - q^(1-s) $
且 $q > 0$，我们有 $e l l(1-s) = -e l l(s)$，所以取 $q = "Nm"(frak(p))$ 即可处理 $frak(p) | D$ 的因子。最后，$2(1-s)-1 = -(2s-1)$ 处理了 $v in Omega$ 的因子，故 (b) 得证。□

命题 26.8.16 展示了 $B$ 的代数性质如何对应于 $xi_B$ 的解析性质。更深入的研究最终将揭示如下基本结果。

#thm("26.8.19", title: [函数方程的符号，全纯性])[$xi_B(s)$ 满足函数方程
#eqn("26.8.20")[$xi_B(1-s) = xi_B(s)$]
此外，如果 $B$ 是除代数，则 $xi_B(s)$ 在 $s = 1/2$ 处全纯。]

*证明.* 该定理由 Hey [Hey29, §3] 证明（更一般地，是对 $bb(Q)$ 上的除代数证明的），其遵循了戴德金 ζ 函数函数方程证明的一般思路；后者最初由 Hecke 证明，关键工具是泊松求和。Eichler [Eic38a, 第 V 部分] 也给出了这一论证。我们则使用伊代尔语言（主定理 29.2.6）证明该定理，因为这样可以简化计算——并且为了使论述中的思想保持连续，我们先借用未来的结果。□

假设定理 26.8.19 成立，现在可以推出数域上四元数代数的主要分类定理（主定理 14.6.1）。首先，希尔伯特互反律是一个直接推论。

#cor("26.8.21", title: [希尔伯特互反律，参见推论 14.6.2])[$| "Ram" B |$ 是偶数。]

*证明.* 由 (26.8.17) 和 (26.8.20) 立即得到。□

接下来我们得到至关重要的局部–整体原理。

#cor("26.8.22")[$B tilde.eq "Mat"_2(F)$ 当且仅当对所有（除一个以外的）位 $v in "Pl" F$，都有 $B_v tilde.eq "Mat"_2(F_v)$。]

*证明.* 蕴含 $(arrow.r)$ 是立即的。反过来，对于 $(arrow.l)$，由命题 26.8.16(c)，$xi_B(s)$ 在 $s = 1/2$ 处有 $2-m$ 阶极点，所以如果 $m le 1$，则 $xi_B(s)$ 在 $s = 1/2$ 处不全纯；但根据定理 26.8.19，此时 $B$ 不是除代数，因此 $B tilde.eq "Mat"_2(F)$（并且极点的阶必为 2，且对所有 $v$ 都有 $B_v tilde.eq "Mat"_2(F_v)$）。□

由此推论，我们能够推出二次扩张的哈塞范数定理。

#thm("26.8.23", title: [哈塞范数定理])[设 $K supset.eq F$ 是一个可分二次域扩张，且 $b in F^times$。那么
$ b in "Nm"_(K/F)(K^times) $
当且仅当对所有（除一个以外的）位 $v in "Pl" F$，都有
$ b in "Nm"_(K_v/F_v)(K_v^times) 。$]

*证明.* 考虑四元数代数 $B = (K, b | F)$。由主定理 5.4.4，$b in Nm_(K|F)(K^times)$ 当且仅当 $B tilde.eq M_2(F)$。由推论 26.8.22，这当且仅当对所有（除一个以外的）位 $v$，都有 $B_v tilde.eq M_2(F_v)$。再次应用主定理 5.4.4，这当且仅当对所有（除一个以外的）$v$，都有 $B_v tilde.eq M_2(F_v)$。□

我们同样可以得到二次型的全部重要的局部—整体原理。

#thm("26.8.24", title: [哈塞–闵可夫斯基定理])[设 $Q$ 是 $F$ 上的二次型。那么，$Q$ 在 $F$ 上迷向，当且仅当对 $F$ 的所有位 $v$，$Q_v$ 在 $F_v$ 上迷向。]

*证明.* 蕴含 $(arrow.r)$ 是显然的，因此我们证明 $(arrow.l)$。不妨设 $Q$ 非退化。若 $n = dim_F V = 1$，则定理是空洞的。

设 $n = 2$。经过缩放，不妨设 $Q = chevron.l 1, -a chevron.r$，于是 $Q$ 迷向当且仅当 $a$ 是平方。为导出矛盾，假设 $K = F(sqrt(a))$ 是一个域。由于对所有 $v$，$Q_v$ 都是迷向的，所以对所有 $v$ 都有 $K_v tilde.eq F_v times F_v$，从而
$
zeta_K(s) = zeta_F(s)^2.
$
但是作为戴德金 ζ 函数，$zeta_F(s)$ 和 $zeta_K(s)$ 在 $s = 1$ 处的极点阶数都是 $1$（我们在解析类数公式，即定理 26.2.3 中计算过其留数），矛盾。

设 $n = 3$。同样经过缩放，不妨设 $Q = chevron.l 1, -a, -b chevron.r$。此时 $Q$ 迷向当且仅当 $b$ 是 $F[sqrt(a)]$ 中某个元素的范数；于是由定理 26.8.23 得到所需等价性。

接着设 $n = 4$，且 $Q = chevron.l 1, -a, -b, c chevron.r$。令 $K = F(sqrt(a b c))$。扩张标量后，$Q$ 在 $K$ 上及其所有完备化上都是迷向的。然而现在在 $K$ 上
$
Q tilde.eq chevron.l 1, -a, -b, a b chevron.r.
$
令 $B = (a, b | K)$。于是由主定理 5.4.4，对所有 $w$ 都有 $B_w tilde.eq M_2(K_w)$；因此由推论 26.8.22，有 $B tilde.eq M_2(K)$，所以 $K$ 分裂 $B$。由 5.4.7，有 $K arrow.r B$，因而存在 $x, y, z in F$，使得
$
nrd(alpha) = nrd(x i + y j + z i j) = -a x^2 - b y^2 + a b z^2 = -a b c.
$
两边除以 $a b$，得到
$
z^2 - a (y/a)^2 - b (x/b)^2 + c = 0,
$
所以 $Q(z, y/a, x/b, 1) = 0$。

最后，当 $n ge 5$ 时，我们作类似于定理 14.3.3 证明结尾处的论证：我们遵循 Lam [Lam2005, Theorem VI.3.8] 和 Milne [Milne-CFT, Theorem VIII.3.5(b)]，但从略。写成 $Q = Q_1 o r t h o g o n a l.sum Q_2$，其中 $Q_1 = chevron.l a, b chevron.r$，且 $dim_F V_2 ge 3$。选取一个三元子型并考察其四元数代数，可找到有限集 $T subset.eq P l F$，使得对所有 $v n o t i n T$，$Q_2$ 在 $v$ 处迷向。对每个 $v in T$，取 $Q(z_v) = 0$，并令 $c_v = Q_1(z_v) = -Q_2(z_v)$。选取足够接近的 $x, y in F^times$，使得 $z = Q_1(x)$ 满足对所有 $v in T$，$z c_v in F_v^(times 2)$。型
$
Q' = chevron.l c chevron.r o r t h o g o n a l.sum Q_2
$
含有 $n - 1$ 个变量，并且对所有 $v$ 都是迷向的：对 $v in T$，这是特意安排的；而对 $v n o t i n T$，$Q_2$ 已在 $v$ 处迷向。由关于 $n$ 的归纳假设，我们得到 $Q'$ 是迷向的；将其对角化，可写成 $Q = chevron.l d chevron.r o r t h o g o n a l.sum Q'$，于是 $Q$ 是迷向的。□

#cor("26.8.25")[设 $Q,Q'$ 是 $F$ 上具有相同变量数的二次型。那么，$Q tilde.eq Q'$ 当且仅当对所有位 $v in P l F$，都有 $Q_v tilde.eq Q'_v$。]

*证明.* 应用推论 14.3.7 证明中的同一方法；见习题 26.10。□

现在再加入一个输入，我们便可以完成分类。

#thm("26.8.26", title: [数域上等差数列中的素数无穷多定理])[设 $n subset.eq O_F$ 是非零理想，$a in (O_F/n)^times$，并且对每个无穷实位 $v$，令 $epsilon_v in {+-1}$。则存在无穷多个素元 $p in O_F$，满足 $sgn(v(p)) = epsilon_v$ 且 $p equiv a mod n$。]

*证明.* 该定理推广了狄利克雷关于等差数列中素数无穷多的定理（定理 14.2.9）：见 Lang [Lang94, Theorem VIII.4.10] 或 Neukirch [Neu99, Theorem VII.13.4]。□

*主定理 14.6.1 的证明，$F$ 为数域。* 首先，由希尔伯特互反律（推论 26.8.21），映射 $B mapsto Ram B$ 的陪域正确。满射性由习题 14.17 得出（使用定理 26.8.26）。为了证明单射性，我们引用推论 5.2.6：它给出了 $F$ 上四元数代数按同构分类与判别式为 $1$ 的三元二次型按等距分类之间的双射；并回忆定理 12.3.4：除缩放外，判别式为 $1$ 的非迷向三元二次型按等距唯一。因此，推论 26.8.25 蕴含映射 $B mapsto Ram B$ 是单射的，因为集合 $Ram B$ 记录了与 $B$ 关联的三元二次型在哪些位 $v$ 处是非迷向的。□

我们还将利用命题 27.5.15 中对伊代尔范数的刻画，给出整体域上主定理 14.6.1 的另一个证明（从而避免对二次型的繁琐处理以及对等差数列中素数定理的使用）。

#rem("26.8.27")[对于接受备注 14.6.10 中类域论基本正合序列的读者，上述论证可以反向进行，并且定理 26.8.19 中的解析命题可以作为推论得到。]

== 习题

#exer("26.1")[在实二次域的特殊情形下，证明命题 26.2.18，即
$
vol(X_(le 1)) = frac(2^r (2 pi)^c R e g_F, w_F).
$]

#exer("26.2")[令
$
Gamma(s) := integral_0^infinity x^s e^(-x) d i f x
$
为复 $m a t h i t{Gamma}$ 函数，定义域为 $R e(s) > 0$。验证 $Gamma(s)$ 的下列基本性质。

(a) $Gamma(1) = 1$ 且 $Gamma(1/2) = sqrt(pi)$。

(b) 对所有 $R e(s) > 0$，$Gamma(s + 1) = s Gamma(s)$，并且当 $n ge 1$ 时，$Gamma(n) = (n - 1)!$。

(c) $Gamma(s)$ 可亚纯延拓到 $C$，除在 $Z_(le 0)$ 处的简单极点外处处全纯。

(d) $Gamma(s)$ 在 $C$ 中没有零点。]

#exer("26.3")[在本题中证明命题 26.2.18。设 $F$ 是一个数域，整数环为 $R$；设 $X subset.eq F_R$ 是 $R^times$ 的锥形基本域。令 $R e g_F$ 为 $F$ 的调节子，令 $w_F$ 为 $F$ 中单位根的个数。

(a) 令 $V = F_R$ 为环境空间。令 $mu(R^times) subset.eq R^times$ 为由一组基本单位生成的群，于是 $R^times / mu(R^times) tilde.eq R^times_"tors"$。证明
$
vol((V / R^times)_(le 1))
= frac(2^c, w_F)
integral_(V_(le 1) / mu(R^times)) d i f x d i f z,
$
其中 $x_i,z_j$ 是 $R^r times C^c$ 上多重指标记号中的标准坐标。

(b) 令 $rho_j, theta_j$ 是 $C^c$ 上的极坐标，并将 $V$ 的定义域限制为 $V^+$，其中对所有 $i$ 都有 $x_i > 0$。令 $W^+$ 为 $V^+$ 在 $x,rho$ 坐标平面上的投影，并令 $x_(r+j) = rho_j^2$。证明
$
integral_(V_(le 1) / mu(R^times)) d i f x d i f z
= 2^r pi^c integral_(W^+_(le 1) / mu(R^times)) d i f x.
$

(c) 作变量代换 $u_i = log x_i$，得到
$
integral_(W^+_(le 1) / R^times) d i f x
= integral_P d i f u,
$
其中 $P$ 是 $R^times$ 的加性（对数）作用的基本平行四边形。推出
$
vol(X_(le 1)) = frac(2^r (2 pi)^c R e g_F, w_F).
$]

#exer("26.4")[证明引理 26.3.6 中的理想 $J$ 是唯一的。更具体地，设 $I$ 是可逆整格，并假设 $nrd(I) = m n$，其中 $m,n subset.eq R$ 是互素理想。证明：若可逆整格 $J$ 使得 $I$ 与 $J^(-1)$ 相容、$I J^(-1)$ 为整且 $nrd(J) = m$，则这样的 $J$ 是唯一的。]

#exer("26.5")[设 $F$ 是数域，整数环为 $R$；设 $B$ 是 $F$ 上的四元数代数，且 $O subset.eq O' subset.eq B$ 是 $R$-序。对于 $I subset.eq O$ 的右 $O$-理想，定义通过扩张得到的右 $O'$-理想 $rho(I) = I O' subset.eq O'$。

(a) 证明 $rho$ 诱导出一个带基点集合之间的（良定义的）满射
$
Cls(O) arrow.r Cls(O'), quad [I] mapsto [I O'],
$
且其纤维有限。

(b) 在 $O$ 为利普希茨序而 $O'$ 为赫尔维茨序的情形下，证明 (a) 中的映射是双射（参见引理 11.2.9）。]

#exer("26.6")[设 $R$ 是含一致化元 $pi$ 的离散赋值环，令 $I$ 是一个（可逆）整右 $M_2(R)$-理想。证明 $I$ 由下式生成：
$
x = mat(pi^u, 0; c, pi^v),
$
其中 $u,v in Z_(ge 0)$ 且 $c in R / pi^v$，并且这些元素是唯一的。]

#exer("26.7")[将习题 11.13 推广如下。对 $n in Z$，令
$
r_4(n) := \#{(t,x,y,z) in Z^4 : t^2 + x^2 + y^2 + z^2 = n}
$
并令 $r'_4(n) := r_4(n) / 8$。

(a) 证明对所有 $e ge 1$，$r'_4(2^e) = 1$；对所有奇素数 $p$ 及 $e ge 1$，
$
r'_4(p^e) = 1 + p + dots + p^e.
$
【提示：将计数与右理想的个数联系起来，并考察 ζ 函数的系数。】

(b) 证明 $r'_4$ 是积性函数：当 $gcd(m,n) = 1$ 时，
$
r'_4(m n) = r'_4(m) r'_4(n).
$

(c) 推出
$
r_4(n) =
cases(
8 sum_(d | n) d & n o d d,
24 sum_(d | m) d & n = 2^e m  "为偶数，且" m o d d.
)
$]

#exer("26.8")[完成引理 26.6.7 的证明，方法是检验剩余情形。]

#exer("26.9")[证明式 (26.7.2)。具体地，设 $F$ 是数域，$D,M$ 是互素理想，且 $D$ 无平方因子并与 $M$ 互素，定义质量
$
m(F,D,M)
:= frac(2 zeta_F(2), (2 pi)^(2n) d_F^(3/2))
h_F varphi(D) psi(M).
$
令 $N := D M$。证明对固定的 $n$，当 $d_F Nm(N) arrow.r infinity$ 时，
#eqn("26.8.28")[$log m(F,D,M) a s y m p 3/2 log d_F + log h_F + log Nm(N)$]
，具体如下。

(a) 证明
$
zeta_Q(2)^n
= product_p (1 - p^(-2))^(-n)
le zeta_F(2)
le product_p (1 - p^(-2n))^(-1)
= zeta_Q(2n),
$
从而 $zeta_F(2) a s y m p 1$。

(b) 证明
$
frac(Nm(N), log log Nm(D))
l l varphi(D) psi(M)
l l Nm(N) log log Nm(M).
$
【提示：可能需要使用一些经过相应调整的解析数论初等估计；可以先从 $F = Q$ 的情形开始。】

(c) 推出式 (26.8.28)。]

#exer("26.10")[证明推论 26.8.25：若 $Q,Q'$ 是 $F$ 上具有相同变量数的二次型，则 $Q tilde.eq Q'$ 当且仅当对所有位 $v in P l F$，$Q_v tilde.eq Q'_v$。【提示：见推论 14.3.7。】]

== 习题

#exer("26.11")[▷ 使用狄利克雷解析类数公式证明算术级数定理（定理 14.2.9），步骤如下。

(a) 令 $F = bb(Q)(zeta_m)$。证明
$ zeta_F(s) = zeta(s) product_(chi ne 1) L(s, chi), $
其中 $chi$ 遍历所有非平凡狄利克雷特征 $chi: (bb(Z) \/ m bb(Z))^times arrow.r bb(C)^times$，且
$ L(s, chi) = sum_(n=1)^infinity chi(n) / n^s. $
[提示：按照分解 $m = r e f$ 进行因式分解。]

(b) 利用部分求和以及部分和有界这一事实，证明每个 $chi ne 1$ 的 $L(s, chi)$ 在 $s = 1$ 处全纯。

(c) 由解析类数公式推出，对于 $chi ne 1$，有 $L(1, chi) ne 0$。

(d) 对于 $gcd(a,m) = 1$，利用 (c) 证明当 $s$ 从上方趋于 $1$ 时，
$ (log zeta(s)) / phi(m) = sum_(p equiv a (mod m)) p^(-s) + O(1), $
并由此推出满足 $p equiv a (mod m)$ 的素数 $p$ 有无穷多个。]

#exer("26.12")[▷ 设 $F$ 是一个非阿基米德局部域，其赋值环 $cal(R)$ 的极大理想为 $frak(p)$，剩余域 $k$ 的大小为 $q := \#k$。对于 $n ge 1$，令 $B_n := op("Mat")_n(F)$，$O_n := op("Mat")_n(cal(R))$。本题将引理 26.4.1(b) 推广如下。

(a) 证明 $O_n$ 的右整理想集合与下列矩阵集合一一对应：
$ mat(
pi^(u_1), 0, 0, dots.c, 0;
c_(21), pi^(u_2), 0, dots.c, 0;
c_(31), c_(32), pi^(u_3), dots.c, 0;
v d o t s, v d o t s, v d o t s, d d o t s, v d o t s;
c_(n 1), c_(n 2), c_(n 3), dots.c, pi^(u_n)
) quad
u_1, dots, u_n in bb(Z)_(ge 0), quad
c_(i j) in cal(R) / frak(p)^(u_j). $
[提示：利用初等因子理论，并在右侧施行列变换。]

(b) 令 $a_(frak(p)^e)(O_n)$ 表示 $O_n$ 中约化范数为 $frak(p)^e$ 的右理想个数。证明
$ a_(frak(p)^e)(O_n) = sum_(f=0)^e a_(frak(p)^f)(O_(n-1)) q^((n-1)(e-f)). $

(c) 令
$ zeta_(O_n)(s) := sum_(I subset.eq O_n) 1 / N(I), $
其中求和遍历 $O_n$ 的非零右理想。证明 $zeta_(O_1)(s) = zeta_F(s) = (1 - q^(-s))^(-1)$。

(d) 证明对于 $n ge 2$，
$ zeta_(O_n)(s) = sum_(e=0)^infinity a_(frak(p)^e)(O_n) / q^(n e s) = zeta_(O_(n-1))(n s / (n - 1)) zeta_(O_1)(n s - (n - 1)). $

(e) 推出
$ zeta_(O_n)(s) = zeta_F(n s) zeta_F(n s - 1) dots zeta_F(n s - (n - 1)) = product_(i=0)^(n-1) zeta_F(n s - i) $
（参见推论 26.4.7）。]

本章依据知识共享署名—非商业性使用 4.0 国际许可协议授权（http://creativecommons.org/licenses/by-nc/4.0/）。该协议允许以任何媒介或格式进行任何非商业性使用、分享、改编、传播和复制，但须适当注明原作者和来源，提供知识共享许可协议的链接，并说明是否进行了修改。

本章中的图像或其他第三方材料均包含在本章的知识共享许可协议范围内，除非相关材料的署名说明另有标示。如果某项材料不在本章的知识共享许可协议范围内，且您的预期使用方式不受法律法规允许或超出许可范围，则需要直接向版权持有人取得许可。
