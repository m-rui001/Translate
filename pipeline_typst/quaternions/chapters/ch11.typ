#import "../style.typ": *


= 第11章　赫尔维茨序

有了前面关于格与序的章节作为基础，我们现在已经准备好开始系统研究数域上的四元数代数及其序的算术。开始之前，为了激发兴趣并享受其中的乐趣，本章先考察赫尔维茨序这一特殊情形。这不仅符合历史精神，也为后续内容提供了启发；此外，赫尔维茨序具有某些特殊的对称性，值得专门研究。

== 11.1　▷赫尔维茨序

赫尔维茨于 1919 年在一篇论著 [Hur19] 中发展了整四元数理论。关于四元数群与赫尔维茨序的更多现代而丰富的细节（以及许多其他内容），可参见 Conway–Smith [CSm2003] 的著作；Baez [Bae2005] 的评论也提供了易于理解的概览。

本章考察从 $bb(R)$ 到 $bb(Q)$ 的哈密顿四元数的限制，即四元数代数
$ B = ((-1,-1)_bb(Q)) $。我们进一步限制到具有整数坐标的元素
#eqn("11.1.1")[$bb(Z) chevron.l i, j chevron.r = bb(Z) + bb(Z)i + bb(Z)j + bb(Z)k,$]
其中 $k := i j$。由例 10.2.4，这个环是 $B$ 中的一个序，称为利普希茨序。在本章剩余部分，我们将在 $bb(Z)$ 上工作，因此将简称“格”和“序”。

利普希茨序不是极大序，而极大序具有更好的性质。这类似于环 $bb(Z)[sqrt(-3)]$ 是 $bb(Q)(sqrt(-3))$ 中的一个序但不是极大的（不是整闭的），并且真包含于性质更好的艾森斯坦整数的极大序 $bb(Z)[(-1 + sqrt(-3))/2]$ 中。与艾森斯坦整数的比较并非偶然：元素 $alpha = i + j + k$ 满足 $alpha^2 + 3 = 0$，因此自然考虑
$ omega := (-1 + i + j + k)/2 $
它满足 $omega^2 + omega + 1 = 0$。我们可以扩充利普希茨序使其包含 $omega$——事实上，这是唯一的可能性。

#lem("11.1.2")[
格
$ O = bb(Z) + bb(Z)i + bb(Z)j + bb(Z)omega
  = bb(Z) chevron.l i, j chevron.r + bb(Z) chevron.l i, j chevron.r omega $
#eqn("11.1.3")[]
是 $B$ 中唯一真包含 $bb(Z) chevron.l i, j chevron.r$ 的序，并且 $O$ 是极大序。
]

式 (11.1.3) 中的序 $O$ 称为赫尔维茨序，它以指数 $2$ 包含 $bb(Z) chevron.l i, j chevron.r$。注意，如果 $alpha in O$，那么
$ alpha in bb(Z) chevron.l i, j chevron.r $
当且仅当
$ op("trd")(alpha) in 2bb(Z) $。

*证明.* 由习题 11.1，格 $O$ 是一个序。

设 $O' s u p s e t n e q bb(Z) chevron.l i, j chevron.r$，并令
$ alpha = t + x i + y j + z k in O' $
其中 $t,x,y,z in bb(Q)$。则
$ op("trd")(alpha) = 2t in bb(Z) $，
所以由推论 10.3.6，有 $t in 1/2 bb(Z)$。同样，$alpha i in O'$，因此
$ op("trd")(alpha i) = -2x in bb(Z) $
且 $x in 1/2 bb(Z)$；同理，$y,z in 1/2 bb(Z)$。最后，
$ op("nrd")(alpha) = t^2 + x^2 + y^2 + z^2 in bb(Z) $，
模 $4$ 考虑可知，$t,x,y,z$ 要么全都属于 $bb(Z)$，要么全都属于 $1/2 + bb(Z)$；因此 $alpha in O$，从而 $O' = O$。$square$

*11.1.4.* 我们也可以用格的局部—整体字典（定理 9.1.1）重新表述这一计算。由于
$ O[1/2] = bb(Z) chevron.l i, j chevron.r[1/2] $，
对于每个奇素数 $p$，都有
$ O_(p) = bb(Z) chevron.l i, j chevron.r_(p) $，
而
$ O_(2) s u p s e t n e q bb(Z) chevron.l i, j chevron.r_(2) $。

== 11.2　▷赫尔维茨单位

现在考察单位群；在本节中，令 $k := i j$。元素
$ gamma = t + x i + y j + z k in bb(Z) chevron.l i, j chevron.r $
是单位，当且仅当
$ op("nrd")(gamma) = t^2 + x^2 + y^2 + z^2 in bb(Z)^times $，
即 $op("nrd")(gamma) = 1$。由于 $t,x,y,z in bb(Z)$，我们立即得到
$ bb(Z) chevron.l i, j chevron.r^times = { plus.minus 1, plus.minus i, plus.minus j, plus.minus k } tilde.eq Q_8 $
即阶为 $8$ 的四元数群。

类似地，取赫尔维茨序中的 $gamma in O$，允许 $t,x,y,z in 1/2 bb(Z)$，使得 $2t,2x,2y,2z$ 具有相同的奇偶性，我们得到
$ O^times = Q_8 union { (plus.minus 1 plus.minus i plus.minus j plus.minus k)/2 } $
这是一个阶为 $24$ 的群。

我们有 $O^times not tilde.eq S_4$（四个字母上的对称群），因为不存在嵌入 $Q_8 arrow.r S_4$。（由唯一的指数为 $4$ 的子群 $chevron.l -1 chevron.r$ 在陪集上的作用得到的置换表示 $Q_8 arrow.r S_4$，会经过商群
$Q_8/{plus.minus 1} tilde.eq V_4 arrow.r S_4$，
其中 $V_4$ 是克莱因四元群。）阶为 $24$ 的群按同构计有 $15$ 个！我们如下识别出正确的那个。

#lem("11.2.1")[
$O^times tilde.eq "SL"_2(bb(F)_3)$。
]

*证明.* 我们模 $3$ 约化。有一个环同态
$ O arrow.r O/3O tilde.eq bb(F)_3 chevron.l i, j chevron.r tilde.eq ((-1,-1)_bb(F)_3) $。

由韦德伯恩小定理，有限域上的任意四元数代数都同构于矩阵环（习题 3.16、6.16 和 7.30）。具体地，元素
$ epsilon = i + j + k $
满足
$ epsilon^2 = 0 in O/3O $。由 $epsilon$ 生成的左理想 $I$ 是一个 $bb(F)_3$-向量空间，我们计算得到它以
$epsilon$ 和
$ i epsilon = -1 - j + k $
为基。正如式 (7.6.3)（命题 7.6.2）中那样，这给出一个同构
$ O/3O arrow.r "M"_2(bb(F)_3) $
，其中
$ i mapsto mat(0, -1; 1, 0), quad j mapsto mat(1, 1; 1, -1) $。

（这一陈述也可以在习题 11.3 中明确而独立地验证。）由于约化范数对应于行列式，且 $op("nrd")(O^times) = {1}$，我们得到群同态
$ O^times arrow.r "SL"_2(bb(F)_3) $。如果 $gamma in O^times$ 且
$gamma - 1 in 3O$，则由直接检查可得 $gamma = 1$，所以该同态是单射。由于
$\# O^times = \# "SL"_2(bb(F)_3) = 24$，
映射
$ O^times arrow.r "SL"_2(bb(F)_3) $
是同构。$square$

*11.2.2.* 群 $"SL"_2(bb(F)_3)$ 左作用于非零列向量集合
$bb(F)_3^2$
在差一个符号的意义下的商集上，该集合的基数为
$(9 - 1)/2 = 4$。（更一般地，$"SL"_2(bb(F)_p)$ 作用于
$"P"_1(bb(F)_p) := (bb(F)_p^2 setminus {(0,0)})/bb(F)_p^times$，
这是一个基数为 $p+1$ 的集合。）该作用给出一个置换表示
$"SL"_2(bb(F)_3) arrow.r S_4$；这个映射的核是由标量矩阵 $-1$ 生成的子群，因此该表示给出一个单射群同态
$"PSL"_2(bb(F)_3) := "SL"_2(bb(F)_3)/{plus.minus 1} arrow.r S_4$。
由于 $A_4 subset.eq S_4$ 是唯一的大小为
$24/2 = 12$
的子群，我们必有
$"PSL"_2(bb(F)_3) tilde.eq A_4$，
从而得到正合序列
#eqn("11.2.3")[$1 arrow.r {plus.minus 1} arrow.r O^times arrow.r A_4 arrow.r 1$]。


*11.2.4.* 我们也可以将哈密顿四元数看作旋转来直观地表示群 $O^times$ 以及正合序列 (11.2.3)（第 2.4 节）。回忆正合序列（推论 2.4.21）
#eqn("11.2.5")[$1 arrow.r {plus.minus 1} arrow.r H_1 arrow.r "SO"(3) arrow.r 1$]
它由左作用
$ alpha mapsto alpha v alpha^(-1) $
得到，其中 $alpha in H_1$ 且 $v in H_0 tilde.eq bb(R)^3$；具体地，根据命题 2.4.18，四元数
$ alpha = cos(theta) + I(alpha) sin(theta) $
绕轴 $I(alpha)$ 旋转角度 $2theta$。

我们一直在考察
#eqn("11.2.6")[$O arrow.r B = ((-1,-1)_bb(Q)) arrow.r B tensor_bb(Q) bb(R)
= ((-1,-1)_bb(R)) = H$]，

现在考虑相应的群嵌入
$O_1 = O^times arrow.r H_1$。
这使我们想到，群
$O^times/{plus.minus 1} tilde.eq A_4$
是四面体的对称群（刚性运动群），或者更准确地说，是一个四面体及其对偶的对称群，如图 11.2.7 所示。

#fig("11.2.7")[四面体的对称性，从四元数的角度观察]

在 $bb(R)^3$ 中顶点为
$ (plus.minus 1, plus.minus 1, plus.minus 1) = plus.minus i plus.minus j plus.minus k $
的立方体内部，可以找到四个内接四面体。例如，四面体 $T$ 的顶点为
$ i + j + k, quad i - j - k, quad -i + j - k, quad -i - j + k $。

于是，元素 $plus.minus i, plus.minus j, plus.minus k$ 分别绕 $x,y,z$ 轴旋转角度 $pi$（因此交换具有相同 $x$、$y$、$z$ 坐标的点）。元素
$plus.minus omega = plus.minus(-1 + i + j + k)/2$
旋转角度 $2pi/3$，固定点 $(1,1,1)$，并循环置换其他三个点；由对称性，我们理解 $O^times$ 中其他元素的作用。因此，我们称 $O^times$ 为二元四面体群。沿用 Conway–Smith [CSm2003, §3.3] 的记号，我们也写
$2T = O^times$；
记号 $A_4$ 也被使用。

子群
$Q_8 n o r m a l 2T$
是正规子群（因为它是特征子群，由 $O$ 中所有阶整除 $4$ 的元素组成），因此可以写成
$2T = Q_8 s e m i d i r e c t product chevron.l omega chevron.r$，
其中
$chevron.l omega chevron.r tilde.eq bb(Z)/3bb(Z)$
通过共轭作用于 $Q_8$，循环地旋转元素 $i,j,k$。最后，群 $2T$ 有如下表示（习题 11.6）：
#eqn("11.2.8")[$2T tilde.eq chevron.l r, s, t mid r^2 = s^3 = t^3 = r s t = -1 chevron.r$]
其中
$ r = i $，
$ s = omega = (-1 + i + j + k)/2 $，
以及
$ t = (-1 + i + j - k)/2 $。

最后指出，利普希茨序与赫尔维茨序之间的差异被额外的单位“覆盖”了。

#lem("11.2.9")[
对于每个 $beta in O$，存在 $gamma in O^times$，使得
$beta gamma in bb(Z) chevron.l i, j chevron.r$。
]

*证明.* 如果 $beta in ZZ chevron.l i, j chevron.r$，则结论显然成立。否则，
$2 beta = t + x i + y j + z k$，其中 $t,x,y,z in ZZ$ 全为奇数。选取相应的符号，存在
$gamma in O^times$ 使得
$2 beta equiv 2 gamma (mod 4 O)$。因此
$(2 beta) gamma^(-1) equiv 2 (mod 4 O)$，
从而 $beta gamma^(-1) in ZZ + 2 O = ZZ chevron.l i, j chevron.r$，所以在引理的表述中可以取
$gamma^(-1)$。□

== 11.3　▷欧几里得算法

爱森斯坦序 $ZZ[(-1 + sqrt(-3))/2]$ 具有若干优良性质。其中最为优美的或许是：它是一个欧几里得整环，因而特别是主理想整环与唯一分解整环。（遗憾的是，环 $ZZ[sqrt(-3)]$ 恰好不是欧几里得整环。）

*11.3.1.* 赫尔维茨序也具有一种左（或右）欧几里得算法，它推广了交换情形中的算法，具体如下。存在嵌入
$B arrow.r B tensor_Q RR tilde.eq HH$；在 $HH tilde.eq RR^4$ 中，赫尔维茨序是一个装备了欧几里得内积的 $ZZ$-格。因此，我们可以将约化范数理解为距离。

在利普希茨序中，通过对坐标取整可见，对所有 $gamma in B$，存在
$mu in ZZ chevron.l i, j chevron.r$，使得
$nrd(gamma - mu) le 4 dot (1/2)^2 = 1$——最远点出现在单位立方体的中心
$(1/2,1/2,1/2,1/2)$。但这正是赫尔维茨四元数出现的点；由此可知，对所有 $gamma in B$，存在 $mu in O$，使得
$nrd(gamma - mu) < 1$。（事实上，可以取 $nrd(gamma - mu) le 1/2$；见习题 11.7。）

段落 11.3.1 于是给出了如下的右欧几里得算法，它与交换情形相同。

#lem("11.3.2", title: [赫尔维茨序是右范数欧几里得的])[对所有 $alpha, beta in O$ 且 $beta ne 0$，存在 $mu, rho in O$，使得
#eqn("11.3.3")[$alpha = beta mu + rho$]
并且 $nrd(rho) < nrd(beta)$。]

*证明.* 如果 $nrd(alpha) < nrd(beta)$，则可取 $mu = 0$ 且 $rho = alpha$。因此设
$nrd(alpha) ge nrd(beta) > 0$。令 $gamma = beta^(-1) alpha in B$。由 11.3.1，存在 $mu in O$ 使得
$nrd(gamma - mu) < 1$。令 $rho = alpha - beta mu$。由范数的乘法性，

$ nrd(rho) = nrd(alpha - beta mu) < nrd(beta). $

□

引理 11.3.2 也有一个关于左除的类似表述，即在式 (11.3.3) 中，我们可以取
$alpha = mu beta + rho$（当然，此时 $mu,rho in O$ 可能与之前不同）。

#prop("11.3.4")[$O$ 的每个右理想 $I$ 都是右主理想，即存在 $beta in I$ 使得
$I = beta O$。]

*证明.* 设 $I subset.eq O$ 是一个右理想。如果 $I = {0}$，则结论显然成立。否则，存在元素
$0 ne beta in I$，使得约化范数 $nrd(beta) in ZZ_(>0)$ 最小。我们断言 $I = beta O$。

对所有 $alpha in I$，由引理 11.3.2 中的左欧几里得算法，存在 $mu in O$ 使得
$alpha = beta mu + rho$ 且 $nrd(rho) < nrd(beta)$；但
$rho = alpha - beta mu in I$，所以由最小性可知 $nrd(rho) = 0$ 且 $rho = 0$，从而
$alpha = beta mu in beta O$，断言得证。□

#defn("11.3.5")[设 $alpha,beta in O$。如果存在 $gamma in O$ 使得 $alpha = beta gamma$，则称 $beta$ 右整除 $alpha$（或称 $alpha$ 是 $beta$ 的右倍数），记作
$beta |_"R" alpha$。

$alpha,beta in O$ 的一个右公因子，是指满足 $gamma |_"R" alpha,beta$ 的元素 $gamma in O$。$alpha,beta$ 的一个右最大公因子，是指一个公因子 $gamma$，并且对于 $alpha,beta$ 的每个公因子 $delta$，都有 $delta |_"R" gamma$。]

由引理 11.3.2，以与交换情形相同的方式可知：如果 $alpha,beta$ 不同时为零，则它们存在一个最大公因子，即右欧几里得算法中最后一个非零余数。

#cor("11.3.6", title: [贝祖定理])[$alpha,beta in O$ 不同时为零时，存在 $mu,nu in O$，使得
$alpha mu + beta nu = gamma$，其中 $gamma$ 是 $alpha,beta$ 的一个右最大公因子。]

*证明.* 由命题 11.3.4，可写成
$alpha O + beta O = gamma O$，其中 $gamma in O$。于是
$gamma in alpha O + beta O$，所以存在 $mu,nu in O$ 使得
$alpha mu + beta nu = gamma$。□

#prop("11.3.7")[设 $O' subset B$ 是一个极大序。则存在 $alpha in B^times$ 使得
$O' = alpha^(-1) O alpha$，特别地，$O' tilde.eq O$ 作为环同构。]

*证明.* 通过消去分母，存在非零 $a in ZZ$ 使得 $a O' subset.eq O$。令
$I = a O' O$，即由 $a O'$ 生成的 $O$ 的右理想。则
$O' subset.eq O_L(I)$；由于 $O'$ 是极大序，等号成立。由命题 11.3.4，存在 $beta in B^times$ 使得
$I = beta O$。由习题 10.14，
$O_L(I) = beta O beta^(-1)$，所以
$O' = beta O beta^(-1)$，取 $alpha = beta^(-1)$ 即可。□

#ex("11.3.8", title: [例])[利普希茨序 $ZZ chevron.l i,j chevron.r$ 不具有每个右理想都是主理想这一性质，下面的例子说明了这一点。]

令
$I = 2O = 2ZZ + 2i Z Z + 2j Z Z + (1+i+j+k)ZZ$。
则
$I subset.eq ZZ chevron.l i,j chevron.r$，并且 $I$ 具有一个右 $ZZ chevron.l i,j chevron.r$-理想的结构；事实上，
$I = 2ZZ chevron.l i,j chevron.r + (1+i+j+k)ZZ chevron.l i,j chevron.r$。
我们断言，$I$ 不是一个主右 $ZZ chevron.l i,j chevron.r$-理想。事实上，假设
$I = alpha ZZ chevron.l i,j chevron.r$，其中 $alpha in I$。由于 $alpha in 2O$，有
$4 | nrd(alpha)$。但 $2 in I$，所以存在 $beta in ZZ chevron.l i,j chevron.r$ 使得
$2 = alpha beta$，从而
$4 = nrd(2) = nrd(alpha) nrd(beta)$，因此 $nrd(alpha) = 4$ 且 $nrd(beta) = 1$。于是
$beta in ZZ chevron.l i,j chevron.r^times$，所以
$2O = I = alpha ZZ chevron.l i,j chevron.r = 2ZZ chevron.l i,j chevron.r$。
约去因子 $2$，得到
$O = ZZ chevron.l i,j chevron.r$，矛盾。

更多内容见习题 11.10。

== 11.4　▷唯一分解

由于乘法顺序很重要，不能推出 $O$ 中存在传统意义下的唯一分解。不过，$O$ 中仍有如下的素因子分解理论。

#lem("11.4.1")[设 $p$ 是素数。则存在 $pi in O$ 使得
$pi overline(pi) = nrd(pi) = p$。]

*证明.* 由于
$nrd(1+i) = 1^2 + 1^2 = 2$，所以可以设 $p ge 3$ 为奇素数。由韦德伯恩小定理，
$O/p O tilde.eq (-1,-1 | bb(F)_p) tilde.eq Mat_2(bb(F)_p)$，于是存在一个模 $p$ 的右理想
$I mod p subset O/p O$，满足
$dim_(bb(F)_p)(I mod p) = 2$。令
$ I = { alpha in O : alpha mod p in I mod p } $
为映射 $O arrow.r O/p O$ 下 $I mod p$ 的原像。于是
$p O s u b s e t n e q I s u b s e t n e q O$。因此 $I subset O$ 是一个右理想，并且 $I ne O$。但由命题 11.3.4，$I = beta O$ 是右主理想。

我们断言 $nrd(beta) = p$。由于 $p in I$，存在 $mu in O$ 使得
$p = beta mu$，从而
$nrd(p) = p^2 = nrd(beta) nrd(mu)$，所以 $nrd(beta) | p^2$。不能有 $nrd(beta)=1$ 或 $nrd(beta)=p^2$，因为这将分别推出 $I=O$ 或 $I=p O$，均不可能。因此
$nrd(beta)=p$。□

#rem("11.4.2")[一旦我们建立了适当的范数理论，上面证明 $nrd(beta)=p$ 的过程将是直接的：如果定义
$N(I) := \#(O/I)$，那么由构造可知 $N(I)=p^2$，而事实证明
$N(I)=nrd(beta)^2$。]

#thm("11.4.3", title: [拉格朗日])[每个整数 $n ge 0$ 都是四个平方数之和，即存在
$t,x,y,z in ZZ$ 使得
$n = t^2 + x^2 + y^2 + z^2$。]

*证明.* 我们寻求一个元素 $beta in ZZ chevron.l i,j chevron.r$，使得 $nrd(beta)=n$。由约化范数的乘法性，只需处理 $n=p$ 为素数的情形。由引理 11.4.1，得到
$pi in O$ 使得 $nrd(pi)=p$。现在，由引理 11.2.9，存在 $gamma in O^times$ 使得
$pi gamma in ZZ chevron.l i,j chevron.r$，因此结论成立。□

#rem("11.4.4")[拉格朗日定理（定理 11.4.3）的一个对应结果，是勒让德与高斯关于三个平方数之和的下述定理：每个不具有形式
$n = 4^a m$ 且 $m equiv 7 (mod 8)$ 的整数 $n$，都可以写成三个平方数之和
$n = x^2 + y^2 + z^2$。

我们将在第 30 章重新讨论这个经典定理，以此作为研究嵌入数的动机；按照高斯的结果，这些表示的数目将用类数表示。Mordell [Mor69, §20, Theorem 1] 给出了三平方数定理的一个直接证明，但他指出：“对于这个定理，目前尚不知道真正初等的处理方法。”]

我们以讨论赫尔维茨序中的“唯一分解”结束本节。

#defn("11.4.5")[元素 $pi in O$ 称为不可约的，如果当 $pi = alpha beta$ 且 $alpha,beta in O$ 时，$alpha in O^times$ 或 $beta in O^times$。]

#lem("11.4.6")[设 $pi in O$。则 $pi$ 不可约，当且仅当
$nrd(pi) = p in ZZ$ 是素数。]

*证明.* 如果 $nrd(pi)=p$ 是素数且 $pi=alpha beta$，则
$nrd(pi)=p=nrd(alpha)nrd(beta)$，所以 $nrd(alpha)=1$ 或 $nrd(beta)=1$，从而
$alpha in O^times$ 或 $beta in O^times$。

反过来，设 $pi$ 不可约，并令 $p | nrd(pi)$。令
$I = pi O + p O = alpha O$。则
$nrd(alpha) | nrd(p) = p^2$。不能有 $nrd(alpha)=1$，因为 $I$ 中每个元素的约化范数都被 $p$ 整除。同样不能有 $nrd(alpha)=p^2$，因为这将推出 $pi in p O$；但由引理 11.4.1，$p$ 是可约的，矛盾。因此
$nrd(alpha)=p$。由 $pi in I=alpha O$，得到 $pi=alpha beta$，其中 $beta in O$；由不可约性，$beta in O^times$，于是
$nrd(pi)=nrd(alpha)=p$。□

#defn("11.4.7")[元素 $alpha in O$ 称为本原的，如果对于所有 $n in ZZ_(ge 2)$，都有
$alpha n o t i n n O$。]

#thm("11.4.8", title: [康威–史密斯])[设 $alpha in O$ 是本原元素，并令 $a=nrd(alpha)$。将
$a = p_1 p_2 dots p_r$ 分解为素数之积。则存在
$pi_1, pi_2, dots, pi_r in O$，使得
#eqn("11.4.9")[$alpha = pi_1 pi_2 dots pi_r, quad nrd(pi_i)=p_i quad "for all" i.$]]

此外，任何其他这样的分解都具有如下形式：
#eqn("11.4.10")[$alpha = (pi_1 gamma_1)(gamma_1^(-1) pi_2 gamma_2) dots (gamma_(r-1)^(-1) pi_r)$]
其中 $gamma_1,dots,gamma_r in O^times$。

*证明.* 令
$I = alpha O + p_1 O$；如引理 11.4.6 的证明中那样，我们得到
$I = pi_1 O$ 且 $nrd(pi_1)=p_1$，因为若
$nrd(pi_1) | p_1^2$，则由 $alpha in p_1 O$ 将与 $alpha$ 为本原元素相矛盾。于是 $pi_1$ 在右乘一个单位的意义下唯一，并且
$alpha = pi_1 alpha_2$。然后对 $r$ 作归纳即可得到结论。□

称分解式 (11.4.10) 是由
$alpha = pi_1 dots pi_r$ 通过单位迁移得到的。

#rem("11.4.11")[要考察 $alpha$ 的所有如式 (11.4.9) 的素因子分解，就必须考虑
$a = p_1 dots p_r$ 的各种可能分解。康威–史密斯将这一过程称为元交换（metacommutation）[CSm2003, Chapter 5]；Cohn–Kumar [CK2015]、Forsyth–Gurev–Shrima [FGS] 对元交换进行了分析，Chari [Cha2020] 则在非常一般的背景下研究了它。]

== 11.5　有限四元数单位群

我们以讨论四元数单位群结束本节，这是对第 11.2 节讨论的延伸：我们分类 $HH^times$ 的有限子群，并将可能出现的子群实现为来自四元数单位群的子群。

*11.5.1.* 先进行分类。设 $Gamma subset.eq HH^times$ 是有限子群。则
$nrd(Gamma)$ 是 $RR^times_(>0)$ 的有限子群，因此恒等于 $1$，从而
$Gamma subset.eq HH^1$。

类似地，如果
$Gamma subset.eq HH^times / RR^times tilde.eq HH^1/{plus.minus 1}$
是有限子群，那么它通过投影
$HH^1 arrow.r HH^1/{plus.minus 1}$
提升为 $HH^1$ 的一个有限子群。

因此设 $Gamma subset.eq HH^1$ 是有限子群。于是
$Gamma/{plus.minus 1} arrow.r HH^1/{plus.minus 1} tilde.eq SO(3)$，
后一个同构正是哈密顿最初研究四元数代数的动机（！）（推论 2.4.21）。所以
$Gamma/{plus.minus 1} subset.eq SO(3)$ 是一个有限旋转群，而这类群自古以来便已为人所知。

#prop("11.5.2")[有限群 $SO(3)$ 的有限子群属于下列类型之一：

( i ) 循环群；

( ii ) 二面体群；

( iii ) 阶为 $12$ 的四面体群 $A_4$；]

(iv) 阶为 $24$ 的八面体群 $S_4$；或  
(v) 阶为 $60$ 的二十面体群 $A_5$。

情形 (iii)–(v) 是相应柏拉图立体的对称群，称为例外旋转群。

*证明.* 设 $G subset.eq op("SO")(3)$ 是有限子群，且 $|G| = n > 1$；则 $G$ 必由绕同一固定点（其重心）的旋转组成，我们可以将该点取为原点。于是群 $G$ 作用在单位球面上，而 $G$ 的每个非恒等元素都绕某条轴旋转，并固定该轴在球面上的两极。令 $V$ 为单位球面上所有这些极点构成的子集；稍后，集合 $V$ 将成为我们所考虑的（可能退化的）多面体的顶点。令

$
X = {(g, v) : g in G setminus {1} "且" v "是" g "的一个极点"}.
$

由于每个 $g in G setminus {1}$ 恰有两个极点，因此 $|X| = 2(n - 1)$。另一方面，我们也可以按轨道来计数。选取代表元 $v_1, dots, v_r$，每个代表元取自 $G$ 在 $V$ 上的一个轨道，并令

$
n_i = |"Stab"_G(v_i)| = |{g in G : g v_i = v_i}|
$

为稳定子群的阶：该群是绕同一条轴旋转的循环子群。由轨道—稳定子定理，

$
2n - 2 = |X|
= sum_(i=1)^r |G v_i|(n_i - 1)
= sum_(i=1)^r frac(n, n_i)(n_i - 1)
= n sum_(i=1)^r (1 - frac(1, n_i)).
$

两边除以 $n$ 得到

#eqn("11.5.3")[$2 - frac(2, n) = sum_(i=1)^r (1 - frac(1, n_i)).$]

由于 $n > 1$，有 $1 le 2 - 2/n < 2$；又由于每个 $n_i ge 2$，有 $1/2 le 1 - 1/n_i < 1$。综合这两点，必有 $r = 2, 3$。

若 $r = 2$，则 (11.5.3) 化为 $2 = n/n_1 + n/n_2$，其中 $n/n_i = |G v_i| ge 1$，故 $n_1 = n_2 = n$，旋转轴只有一条，而 $G$ 是循环群。

若 $r = 3$，在 $n_1 le n_2 le n_3$ 的条件下，$(n_1, n_2, n_3)$ 只有以下可能：
$(2, 2, c)$、$(2, 3, 3)$、$(2, 3, 4)$、$(2, 3, 5)$；相应群的阶分别为 $2c$、$12$、$24$、$60$。通过对轨道进行细致但经典的分析，可以将它们分别识别为 $D_(2c)$、$A_4$、$S_4$、$A_5$。参见 Armstrong [Arm88, 第19章]、Grove–Benson [GB2008, §2.4] 或 Conway–Smith [CSm2003, §3.3]。□

在 11.2.4 中，我们对二元四面体群（将四面体群提升到 $bb(H)^1$）作了四元数可视化；现在我们再对另外两个例外旋转群作同样的处理，仍令 $k := i j$。

*11.5.4.* 八面体群 $S_4$ 的原像是二元八面体群 $2O subset.eq bb(H)^1$，其阶为 $24 times 2 = 48$，其元素以刚性运动的方式作用于八面体（或对偶地，立方体）。我们沿用 11.2.4 中的对应关系，如图 11.5.5 所示。

#fig("11.5.5")[从四元数的角度观察八面体与立方体的对称性]

正规子群 $2T t r i a n g l e e q 2O$（即二元四面体群）阶为 $24$，由刚性运动组成；群 $2O$ 由一个元素生成，该元素映到一个绕六个面之一旋转 $4$ 阶的旋转，也就是说，它是以下 $12$ 个元素之一：
$
frac(plus.minus 1 plus.minus i, sqrt(2)), quad
frac(plus.minus 1 plus.minus j, sqrt(2)), quad
frac(plus.minus 1 plus.minus k, sqrt(2)).
$

群 $2O$ 有如下 Coxeter 表示：

$
2O tilde.eq l a n g l e r, s, t mid r^2 = s^3 = t^4 = r s t = -1 r a n g l e
$

（其中 $-1$ 是中心元素，且 $(-1)^2 = 1$）。也可记作 $2O tilde.eq S_4$。

令 $F = bb(Q)(sqrt(2))$ 且 $R = bb(Z)[sqrt(2)]$。若将哈密顿四元数限制到 $F$ 上，取
$
B = (-1, -1)_F,
$
则群 $2O subset.eq bb(H)^1$ 生成一个 $R$-序：令 $i, j$ 为标准生成元，仍令 $k := i j$，并令 $alpha = (1 + i)/sqrt(2)$、$beta = (1 + j)/sqrt(2)$，则

#eqn("11.5.6")[$cal(O)_(2O) = R + R alpha + R beta + R alpha beta;$]

这个序包含赫尔维茨序在 $R$ 上的标量扩张，并且实际上是极大 $R$-序。（标量扩张是必要的：$S_4$ 含有一个 $4$ 阶元素，它在 $2O$ 中提升为 $8$ 阶元素；这样的元素迹为 $plus.minus(zeta_8 + zeta_8^(-1)) = plus.minus sqrt(2)$。）

*11.5.7.* 最后，我们讨论二元二十面体群 $2I subset.eq bb(H)^1$，其阶为 $60 times 2 = 120$，它以刚性运动的方式作用于二十面体（或对偶地，十二面体）。我们选取正二十面体，使其顶点为

$
plus.minus i plus.minus j plus.minus k, quad
plus.minus tau i plus.minus tau^(-1) j, quad
plus.minus tau j plus.minus tau^(-1) k, quad
plus.minus tau k plus.minus tau^(-1) i
$

其中 $tau = (1 + sqrt(5))/2$ 是黄金比例。阶为 $5$ 的元素由元素
$
zeta = (tau + tau^(-1)i + j)/2
$
的共轭与幂给出；该元素绕一个面旋转。群 $2I$ 可表示为

$
2I tilde.eq l a n g l e r, s, t mid r^2 = s^3 = t^5 = r s t = -1 r a n g l e,
$

并且有 $2I tilde.eq A_5 tilde.eq op("SL")_2(bb(F)_5)$。现在令 $F = bb(Q)(sqrt(5))$ 且 $R = bb(Z)[tau]$，由 $2I$ 生成的 $R$-代数是极大序

#eqn("11.5.8")[$cal(O)_(2I) = R + R i + R zeta + R i zeta.$]

更多参考资料见 Conway–Sloane [CSl88, §8.2]，其中详细描述了二元二十面体群，并称之为二十面体四元数群。

现在我们来考察 $bb(Q)$ 上相关的可能性。（我们将在第32.4节回到一般分类。）为了将问题置于与 11.2.6 类似的情形，设
$
B = (a, b)_(bb(Q))
$
是一个定义在 $bb(Q)$ 上的四元数代数，使得
$
B tensor_(bb(Q)) bb(R) tilde.eq (-1, -1)_(bb(R)) tilde.eq bb(H)"；"
$
在这种情况下，我们称 $B$ 为定定四元数代数。由习题 2.4，$B$ 是定定四元数代数当且仅当 $a, b < 0$。设 $cal(O) subset.eq B$ 是 $B$ 中的一个序；我们希望了解它的单位群。

#lem("11.5.9")[单位群 $cal(O)^times = cal(O)^1$ 是有限群。
]

*证明.* 我们可以取 $B = (a, b | bb(Q))$，其中 $a, b < 0$。考虑约化范数
$
"nrd": B arrow.r bb(Q),
$
它由
$
"nrd"(t + x i + y j + z i j) = t^2 + |a|x^2 + |b|y^2 + |a b|z^2
$
给出，因此 $"nrd"(B^times) subset.eq bb(Q)_(>0)^times$。同时，$"nrd"(cal(O)^times) subset.eq bb(Z)^times = {plus.minus 1}$，所以可得 $cal(O)^times = cal(O)^1$。这个群是有限的，因为约化范数在 $cal(O) cong bb(Z)^4$ 上的限制定义了一个（仍然）正定二次型，因此 $cal(O)$ 中约化范数为任意固定值的元素只有有限多个。（从几何角度看，将 $cal(O)^1$ 的元素视为 $bb(R)^4$ 中椭球面上的格点，参见命题 17.5.6。）□

由引理 11.5.9，有限旋转群的分类（命题 11.5.2）适用。我们逐一考察各种情形。

*11.5.10.* 在（非平凡）循环群中，定义在 $bb(Q)$ 上的情形只有阶为 $2$、$4$、$6$ 的子群可能出现。确实，生成元满足一个整数系数的二次方程，因此属于某个虚二次域的整数环；而只有两个虚二次域存在除 $plus.minus 1$ 以外的单位，即判别式为 $-3$ 的艾森斯坦序
$
bb(Z)[(-1 + sqrt(-3))/2]
$
和判别式为 $-4$ 的高斯序
$
bb(Z)[sqrt(-1)],
$
它们的单位群阶分别为 $6$、$4$。（更精确地问是否存在指定阶的单位，属于嵌入数问题，这是第30章的主题。）

*11.5.11.* 接下来，设 $cal(O)^times/{plus.minus 1}$ 是二面体群，并设 $j in cal(O)^times setminus {plus.minus 1}$ 在一个由元素 $i$ 生成的循环群（其阶为 $2$ 或 $3$，由 11.5.10 可知）上作用为取逆（等价地，作用为共轭）。令 $K = bb(Q)(i)$。由于 $j$ 作用为取逆，故 $j^2 in bb(Q)$；又由于 $j in cal(O)^times$，有 $j^2 = -1$。因此对所有 $alpha in K$，都有 $j alpha = overline(alpha)j$。于是
$
B tilde.eq (K, -1)_(bb(Q)),
$
并有以下两种可能：

(i) 若 $i$ 的阶为 $4$，则 $B tilde.eq (-1, -1 | bb(Q))$，而 $cal(O)$ 包含由 $i, j$ 生成的序。这就是第11.2节所讨论的情形：$cal(O)$ 是利普希茨序，且 $cal(O)^times tilde.eq Q_8$，即阶为 $8$ 的四元数群。

(ii) 否则，$i = omega$ 的阶为 $6$，且 $B tilde.eq (-3, -1 | bb(Q))$。由习题 11.11(a)，
$
(-3, -1 | bb(Q)) tilde.eq (-1, -1 | bb(Q)).
$
通过类似于引理 11.1.2 的论证——而且第32章还有更多类似内容——我们看到

#eqn("11.5.12")[$cal(O) = bb(Z) + bb(Z)omega + bb(Z)j + bb(Z)omega j$]

是极大序。群 $cal(O)^times/{plus.minus 1} tilde.eq D_6$ 是阶为 $6$ 的二面体群，而群 $cal(O)^times$ 由 $omega, j$ 生成，满足关系
$
omega^3 = j^2 = -1, quad j omega = omega^(-1)j;
$
换言之，$cal(O)^times tilde.eq C_3 r t i m e s C_4$，即阶为 $3$ 的循环群 $C_3$ 与阶为 $4$ 的循环群 $C_4$ 的半直积，其中 $C_4$ 的生成元通过取逆作用于 $C_3$。由于 $i^2 = -1$ 是中心元素，我们也有正合列
$
1 arrow.r C_6 arrow.r cal(O)^times arrow.r C_2 arrow.r 1,
$
其中 $C_6 cong l a n g l e omega r a n g l e$，而 $C_2 cong l a n g l e j r a n g l e/{plus.minus 1}$。这个群也称为阶为 $12$ 的二元二面体群或二循环群，记作 $2D_6$。

*11.5.13.* 最后，假设 $cal(O)^times/{plus.minus 1}$ 是例外群。这些群都包含一个二面体群，因此 11.5.11 中的论证仍适用：我们看到的唯一新群是由赫尔维茨单位得到的（半）四面体群（第11.2节）。这里还有另一种证明：$S_4$ 含有一个 $4$ 阶元素，而 $A_5$ 含有一个 $5$ 阶元素；它们在 $cal(O)^times$ 中分别提升为 $8$ 阶、$10$ 阶元素，这是不可能的。

我们已经证明了以下定理。

#thm("11.5.14")[设 $B = (a, b | bb(Q))$ 是一个定义在 $bb(Q)$ 上的四元数代数，其中 $a, b < 0$，并设 $cal(O) subset.eq B$ 是一个序。那么 $cal(O)^times$ 要么是阶为 $2$、$4$、$6$ 的循环群，要么是阶为 $8$ 的四元数群、阶为 $12$ 的二元二面体群，或阶为 $24$ 的二元四面体群。

此外，$cal(O)^times$ 是四元数群、二元二面体群或二元四面体群，当且仅当 $cal(O)$ 分别同构于利普希茨序、序 (11.5.12) 或赫尔维茨序。
]

*证明.* 综合 11.5.10、11.5.11 和 11.5.13 即得。□

== 习题

▷ #exer("11.1")[直接验证，赫尔维茨序
$
cal(O) = bb(Z) + bb(Z)i + bb(Z)j + bb(Z) frac(1 + i + j + k, 2)
$]

== 习题

#exer("11.1")[证明赫尔维茨序 $cal(O) = bb(Z) + bb(Z)i + bb(Z)j + bb(Z)(1+i+j+i j)/2$ 确实是四元数代数 $B = (-1,-1 | bb(Q))$ 中的一个序。]

#exer("11.2")[设 $B = (-1,-1 | bb(Q))$，且 $cal(O) subset.eq B$ 是赫尔维茨序。对于正规化子
$N_(B^times)(cal(O)) := {alpha in B^times : alpha^(-1) cal(O) alpha = cal(O)}$，
证明等式 $N_(B^times)(bb(Z) chevron.l i,j chevron.r) = N_(B^times)(cal(O))$。提示：考虑单位和它们的迹。]

#exer("11.3")[
(a) 证明利普希茨序 $bb(Z) chevron.l i,j chevron.r$ 是赫尔维茨序 $cal(O)$ 中指数为 $2$（作为阿贝尔群）的唯一子序。

(b) 证明
$bb(Z) chevron.l i,j chevron.r = {alpha in cal(O) : "trd"(alpha) text(" 为偶数")}$。

验证引理 11.2.1 中的映射
$cal(O)/3cal(O) arrow.r Mat_2(bb(F)_3)$，
$i mapsto mat(0, -1; 1, 0), quad j mapsto mat(1, 1; 1, -1)$
是一个 $bb(F)_3$-代数同构。]

#exer("11.4")[将上一题推广，证明对于任意奇素数 $p$，都有 $cal(O)/p c a l(O) tilde.eq Mat_2(bb(F)_p)$。]

#exer("11.5")[画出 $SL_2(bb(F)_3)$ 的子群格，并标明正规子群（及其商群）。]

#exer("11.6")[显式证明
$2T tilde.eq chevron.l r, s, t | r^2 = s^3 = t^3 = r s t = -1 chevron.r$
（参见式 (11.2.8)）。]

#exer("11.7")[设
$Lambda = bb(Z)^4 + bb(Z)(1/2, 1/2, 1/2, 1/2) subset.eq bb(R)^4$
是赫尔维茨序 $cal(O)$ 在自然嵌入 $cal(O) arrow.r bb(H) tilde.eq bb(R)^4$ 下的像。证明对于每个 $x in bb(R)^4$，都存在 $lambda in Lambda$ 使得 $norm(lambda)^2 le 1/2$。提示：不妨设对所有 $i$ 都有 $0 le x_i le 1/2$；继而证明可以设 $x_1+x_2+x_3+x_4 le 1$；最后说明满足这些条件的 $norm(x)^2$ 的最大值在点 $(1/2,1/2,0,0)$ 处取得。]

#exer("11.8")[设 $B$ 是 $bb(Q)$ 上的定定四元数代数，且 $cal(O) subset.eq B$ 是一个序。证明 $cal(O)$ 关于范数 $N$ 是左欧几里得的，当且仅当它是右欧几里得的。]

#exer("11.9")[设 $cal(O) subset B := (-1,-1 | bb(Q))$ 是赫尔维茨序。

(a) 考虑自然环同态 $cal(O) arrow.r cal(O)/2cal(O) = cal(O) otimes_(bb(Z)) bb(F)_2$，它给出代数 $cal(O)$ 模 $2$ 的约化。证明 $cal(O)/2cal(O)$ 是一个 $bb(F)_2$-代数，且 $ \#(cal(O)/2cal(O)) = 16$，并且 $(cal(O)/2cal(O))^times tilde.eq A_4$，即它同构于 4 个元素的交错群。由此推出 $cal(O)/2cal(O) not tilde.eq Mat_2(bb(F)_2)$，因此 $cal(O)/2cal(O)$ 不是 $bb(F)_2$ 上的四元数代数。

(b) 证明环 $cal(O)/2cal(O)$ 的自同构群为
$Aut(cal(O)/2cal(O)) tilde.eq S_4$。

(c) 更一般地，设 $F$ 是特征为 $2$ 的域，证明存在正合列
$1 arrow.r bb(F)_2 arrow.r Aut(cal(O) otimes_(bb(Z)) F) arrow.r SL_2(F) arrow.r 1$，
其中 $bb(F)_2$ 是加法群。提示：令 $J = rad(cal(O) otimes_(bb(Z)) F)$ 为该代数的雅各布森根，并证明该正合列由 $J$ 的 $F$-线性自同构以及自同构 $omega mapsto omega + epsilon$（其中 $epsilon in J$）诱导。这个构造若改为在八元数上考虑，就会出现在特征 $2$ 下构造例外群 $G_2$ 的过程中 [Wils2009, §4.4.1]。]

#exer("11.10")[虽然利普希茨序相对于范数还差一点才是欧几里得的（见例 11.3.8），但从赫尔维茨序出发，通过限制理想的取值范围，仍可得到关于主性的结果。设 $I subset.eq bb(Z) chevron.l i,j chevron.r$ 是一个右理想。

(a) 证明存在 $beta in I O sect bb(Z) chevron.l i,j chevron.r$，使得 $I O = beta cal(O)$。

(b) 证明 $I_(2) = bb(Z)_(2) chevron.l i,j chevron.r$ 当且仅当 $I$ 由约化范数为奇数的元素生成。

(c) 若 $I_(2) = bb(Z)_(2) chevron.l i,j chevron.r$，证明 $I O sect bb(Z) chevron.l i,j chevron.r = I$，并由此推出 $I$ 是右主理想。提示：在局部进行论证。]

#exer("11.11")[设 $B := (-1,-3 | bb(Q))$，且
$cal(O) := bb(Z) chevron.l i,(1+j)/2 chevron.r = bb(Z) + bb(Z)i + bb(Z)(1+j)/2 + bb(Z)i(1+j)/2$。

(a) 证明 $B tilde.eq (-1,-1 | bb(Q))$。

(b) 证明 $cal(O)$ 是 $B$ 中的极大序。

(c) 证明 $cal(O)$ 关于约化范数是欧几里得的，其中
$nrd(t+xi+y(1+j)/2+z i(1+j)/2) = t^2+t y+x^2+x z+y^2+z^2$。

(d) 证明 $B$ 中的每个极大序都与 $cal(O)$ 共轭。]

#exer("11.12")[设 $G subset.eq O(2)$ 是一个有限子群，且对所有 $g in G$，都有 $tr(g), det(g) in bb(Q)$。证明 $G$ 在 $O(2)$ 中共轭于以下群之一： (i) 阶为 $1,2,3,4,6$ 且是 $SO(2)$ 子群的循环群；或 (ii) 阶为 $2,4,6,8,12$ 且不包含于 $SO(2)$ 的二面体群。]

#exer("11.13")[设 $p$ 是奇素数。

(a) 群 $GL_2(bb(Z)_(p))$ 通过右乘作用于矩阵集合
$pi in Mat_2(bb(Z)_(p))$，其中 $p || det(pi)$（即 $p$ 恰好整除以既约形式写出的 $det(pi)$ 的分子）。证明恰有 $p+1$ 个轨道，其代表元为
$pi = mat(p,0;0,1)$
以及
$pi = mat(1,0;a,p), quad a=0,1,dots,p-1$。
提示：使用列变换。

(b) 将 (a) 中的 $GL_2(bb(Z)_(p))$ 换成 $SL_2(bb(Z)_(p))$，并将矩阵集合换成满足 $det(pi)=p$ 的矩阵，证明结论仍然相同。

(c) 证明 $cal(O)$ 中约化范数为 $p$ 的左理想（或右理想）个数等于 $p+1$。

(d) 考虑单位，推出将奇素数 $p$ 表示为四个平方数之和的方法数等于 $8(p+1)$。]

#exer("11.14")[在本题中，我们考虑一个计算问题，适合具有一定数论算法背景的读者（参见 Cohen [Coh93]）。

(a) 证明可以在关于 $log p$ 的概率多项式时间内找到 $x,y,z in bb(Z)$，使得 $x^2+y^2+z^2=pm$，其中 $p n o t i n m$。

(b) 描述将右欧几里得算法应用于 $alpha=xi+y j+z k$ 和 $p$，从而得到满足 $nrd(pi)=p$ 的 $pi in cal(O)$ 的过程。仿照引理 11.2.9 进行调整，找到满足 $x^2+y^2+z^2=p$ 的整数解 $x,y,z in bb(Z)$。估计该算法的运行时间。]
