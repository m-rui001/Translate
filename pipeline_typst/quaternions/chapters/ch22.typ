#import "../style.typ": *


= 第二十二章　四元数序与三元二次型

本章中，我们用三元二次型对戴德金整环上的序进行分类；这是我们在第五章对域所做工作的整系数类比。

== 22.1　▷四元数序与三元二次型

我们从回到域上的分类开始这一研究：在第五章和第六章中（见主定理 5.2.5 和定理 6.4.7），我们看到，域 $F$ 上的四元数代数由非退化三元二次型在 $F$ 上的相似类分类。我们很快将看到，经过适当解释，四元数序由整系数三元二次型的相似类分类。

设 $R$ 是一个 PID，分式域为 $F := "Frac" R$。回忆，三元二次型 $Q: R^3 arrow.r R$ 的相似类由定义域上 $op("GL")_3(R)$ 的自然变量替换以及值域上 $R^times$ 的缩放确定；并且，$Q$ 非退化当且仅当 $disc(Q) ne 0$。

#thm("22.1.1", title: [主定理])[
设 $R$ 是一个 PID。则存在一个保约化判别式的双射
$
"非退化三元二次型" quad "（在 " R " 上，模相似）"
arrow.l.r
"R 上的四元数序，模同构""。"
$
]

主定理 22.1.1 中这个双射的一个优美之处在于，它可以显式给出。设 $Q: R^3 arrow.r R$ 是一个判别式非零的三元二次型，令 $e_1, e_2, e_3$ 为 $R^3$ 的标准基。则将 $Q$ 延拓到 $F$ 上得到 $Q_F: F^3 arrow.r F$，这是一个三元二次空间，其偶克利福德代数（第 5.3 节）是一个四元数代数 $B$。此外，以
$
1, quad i := e_2 e_3, quad j := e_3 e_1, quad k := e_1 e_2
$
为基的 $R$-格 $O$ 对乘法封闭，因而定义了 $B$ 中的一个 $R$-序。具体地，若二次型 $Q$ 给定为
$
Q(x, y, z) = a x^2 + b y^2 + c z^2 + u y z + v x z + w x y in R[x, y, z]
$

且其（半）判别式为
$
N := 4 a b c + u v w - a u^2 - b v^2 - c w^2 ne 0,
$
则我们将具有基 $1, i, j, k$ 的四元数 $R$-序 $O subset.eq B$ 与下列乘法关系相联系：
#eqn("22.1.2")[$i^2 = u i - b c quad j k = a i = a(u - i) \
j^2 = v j - a c quad k i = b j = b(v - j) \
k^2 = w k - a b quad i j = c k = c(w - k)$]

其余乘法规则由标准对合所给出的反对称交换关系 (4.2.16) 确定；一个优美的推论是等式
$
i j k = j k i = k i j = a b c.
$

由 (22.1.2) 定义的 $R$-序 $O$ 称为 $Q$ 的偶克利福德代数 $Cl_0(Q)$)——其代数结构是从 $Q_F$ 的偶克利福德代数限制而来——并且 $O$ 的约化判别式为 $d i s c r_d(O) = (N)$。由于 $Q$ 非退化，$Q$ 在标准基下的格拉姆矩阵的以下子式至少有一个非零：
$
u^2 - 4 b c, quad v^2 - 4 a c, quad w^2 - 4 a b.
$
因此，例如，若 $w^2 - 4 a b ne 0$ 且 $char F ne 2$，配方可得
$
O subset.eq B tilde.eq ( frac(w^2 - 4 a b, -a N) o v e r F ).
$

直接验证可知，$O$ 的同构类由 $Q$ 的相似类确定（利用偶克利福德代数构造）。因此，主定理 22.1.1 的证明归结为验证：每个四元数序都在同构意义下以这种方式得到，并且同构的四元数代数给出相似的三元二次型。

为此，我们定义偶克利福德代数构造的逆映射。设 $O subset.eq B$ 是 $R$ 上的四元数序，其约化判别式由非零元 $N in R$ 生成。回忆第 15.6 节，令
$
(O^s h a r p)^0 = { alpha in O^s h a r p : trd(alpha) = 0}
$
为关于约化迹配对的对偶 $O^s h a r p$ 中迹为零的元素。于是我们将以下三元二次型与之相联系：
#eqn("22.1.3")[$N nrd^s h a r p(O): (O^s h a r p)^0 arrow.r R \
alpha mapsto N nrd(alpha)$]
具体地，有
$
N i^s h a r p = j k - k j, quad N j^s h a r p = k i - i k, quad N k^s h a r p = i j - j i.
$

其中 $1, i, j, k$ 是 $O$ 的一个 $R$-基，因此
#eqn("22.1.4")[$N nrd^s h a r p(x, y, z) = nrd(x(j k - k j) + y(k i - i k) + z(i j - j i)).$]

随后，只需稍作优美的代数计算，即可验证 $N nrd^s h a r p$ 的判别式为 $N$，且 (22.1.3) 给出了偶克利福德映射的逆映射。

与域上的情形一样，从四元数序到三元二次型的转换使分类问题变得更容易：我们用选择二次型系数这一较简单的概念，替代了在四元数代数中寻找一个对乘法封闭的格这一可能相当复杂的概念。

作为本节引言的结尾，我们陈述一个用格表述的更一般的双射结果。设 $R$ 是一个戴德金整环，$F = "Frac" R$，并设 $Q_F: V arrow.r F$ 是非退化三元二次型。若 $M subset.eq V$ 是一个 $R$-格，且 $l subset.eq F$ 是 $R$ 的分式理想，并满足 $Q(M) subset.eq l$，则可得到诱导的二次型 $Q: M arrow.r l$；我们称这样的形式为 $V$ 中的二次模。给定分式理想 $a subset.eq F$，二次模 $Q: M arrow.r l$ 关于 $a$ 的扭转是二次模 $a M arrow.r a^2 l$。$V$ 中二次模 $Q, Q'$ 之间的扭曲相似，是指 $Q$ 与 $Q'$ 的某个扭转相似。基于这些概念，我们有以下定理（主定理 22.5.7 的一个特例）。

#thm("22.1.5")[
设 $R$ 是一个戴德金整环，且 $Q_F: V arrow.r F$ 是非退化三元二次型。令 $B := Cl_0(V)$。则偶克利福德映射给出一个保判别式的双射
$
"V 中的二次模，模扭曲相似"
arrow.l.r
"B 中的四元数序，模同构""，"
$
并且该双射关于 $R$ 是函子性的。
]

所谓关于 $R$ 函子性，含义与推论 5.2.6 中相同，只是这里考虑戴德金整环的任意同态 $R arrow.r S$。特别地，定理 22.1.5 中的双射与在 $R$ 的局部化上得到的双射相容，包括此前得到的 $F$ 上四元数代数与非退化三元二次型之间的双射。用二次型的语言（定义 9.7.13），经过一些额外工作（厘清相似与等距之间的差异）后，我们得出：若三元二次模 $Q$ 对应于四元数序 $O$，则存在双射
#eqn("22.1.6")[$Cl Q arrow.l.r Typ O,$]
也就是说，四元数序的类型数等于相应三元二次型的类数。

#rem("22.1.7")[
若将对应关系限制在本原模 $Q: M arrow.r l$（即 $Q(M) = l$）上，则只需记住底层格 $M$；在另一侧恰好得到 Gorenstein 序。这些序将在 24.1.1 中引入，此对应关系将在第 24.2 节证明。
]

== 22.2　偶克利福德代数

本节构造与二次模相关联的偶克利福德代数：更多参考资料见下文注 22.2.14。初读时希望跳过技术细节的读者，不妨跳过本节，并将 22.3.2 接受为定义。

设 $R$ 是一个诺特整环，且 $F = "Frac" R$。设 $Q: M arrow.r L$ 是一个 $R$-上的二次模（见第 9.7 节），因此 $M$ 是有限秩投射 $R$-模，而 $L$ 是可逆 $R$-模（秩为 $1$）。记 $L^v e e := Hom_R(L, R)$，并令 $M^(otimes 0) = R$。（关于张量代数的更多参考资料，见 Matsumura [Mat89, Appendix C] 或 Curtis–Reiner [CR81, §12]。）

*22.2.1.* 令
$
T e n_0(M; L) := sum_(d=0)^infinity (M tensor M tensor L^v e e)^(tensor d).
$
现在，$T e n_0(M; L)$ 有一个自然的张量乘法（通过重新排列张量实现），因此 $T e n_0(M; L)$ 是一个分次 $R$-代数。令 $I_0(Q)$ 为 $T e n_0(M; L)$ 中由下式定义的双边理想：
#eqn("22.2.2")[$I_0(Q) := l r.angle x tensor x tensor g - g(Q(x)) : x in M, g in L^v e e r r.angle subset.eq T e n_0(M; L);$]
注意，$Q(x) in L$，所以 $g(Q(x)) in R$。我们将 $Q$ 的偶克利福德代数定义为以下商：
#eqn("22.2.3")[$Cl_0(Q) = T e n_0(M; L) / I_0(Q).$]

#rem("22.2.4")[
我们或许会尝试定义
$
T e n(M; L) := sum_(d=0)^infinity M^(tensor d) tensor (L^v e e)^(tensor floor(d/2)) = R oplus M oplus (M tensor M tensor L^v e e) oplus dots;
$
遗憾的是，$T e n(M; L)$ 没有自然的张量乘法，因为不存在自然映射 $M tensor M arrow.r M tensor M tensor L^v e e$。不过，奇部见下文 22.2.16。
]

#ex("22.2.5")[
在包含映射 $R arrow.r F$ 下，有自然同一识别
#eqn("22.2.6")[$Cl_0(Q) tensor_R F tilde.eq Cl_0(Q_F).$]
我们由此得出，由 $R^3$ 的像在 $Cl_0(Q_F)$ 中定义的 $R$-格对乘法封闭（这一点也可以直接验证），因此 $Cl_0(Q)$ 是 $Cl_0(Q_F)$ 中的一个 $R$-序。
]

*22.2.7.* 与 5.3.7 中一样，对于所有 $x, y in M$ 及 $g in L^v e e$，以下计算在 $Cl_0(Q)$ 中成立：
#eqn("22.2.8")[$x tensor y tensor g + y tensor x tensor g = g(T(x, y)) in R$]
其中 $T(x, y) = Q(x + y) - Q(x) - Q(y) in L$。

*22.2.9.* 若 $M tilde.eq R^n$ 是以基 $e_1, dots, e_n$ 为基的自由模，且 $L = R g$ 是自由模，则由 22.2.8，正如域上的情形 5.3.9，$Clf_0(Q)$ 是以
$e_(i_1) otimes dots otimes e_(i_d) otimes g^(-d/2)$，其中 $1 le i_1 l t dots l t i_d le n$ 且 $d$ 为偶数，
为基的自由 $R$-模。特别地，通过局部化，若 $M$ 作为 $R$-模的秩为 $n$，则 $Clf_0(Q)$ 是秩为 $2^(n-1)$ 的投射 $R$-模。为简便起见，我们在书写 $Clf_0(Q)$ 的元素时省略张量符号。

*22.2.10.* 在简单张量上定义反转映射
$r e v: Clf_0(Q) arrow.r Clf_0(Q)$
以及
$x_1 otimes dots otimes x_d otimes (g_1 dots g_(d/2)) mapsto x_d otimes dots otimes x_1 otimes (g_1 dots g_(d/2))$，
其中 $x_i in M$ 且 $g_i in L^d u a l$，并将其延拓为 $R$-线性映射，则它是一个 $R$-线性的对合。

#thm("22.2.11")[将 $Q$ 对应到 $Clf_0(Q)$ 的对应关系，给出从带相似关系的二次 $R$-模范畴到带对合的投射 $R$-代数范畴（态射为同构）的一个函子。此外，该对应关系关于 $R$ 也是函子的。]

我们把定理 22.2.11 中的对应关系 $Q mapsto Clf_0(Q)$ 称为偶克利福德函子。

*22.2.12.* “关于 $R$ 是函子的”这一表述的含义如下：给定一个环同态 $R arrow.r S$，在 $R$ 上的偶克利福德函子与在 $S$ 上的偶克利福德函子之间存在一个自然变换。具体地，给定环同态 $R arrow.r S$ 以及二次模 $Q: M arrow.r L$，我们有二次模
$Q_S: M otimes_R S arrow.r L otimes_R S$，
并且
$Clf_0(Q) otimes_R S tilde.eq Clf_0(Q_S)$，
而且这一对应与每个范畴中的态射相容。特别地，这恢复了例 22.2.5 中由 $R arrow.r F$ 得到的同一性。

#rem("22.2.13")[完整克利福德代数的对应关系 $Q mapsto Clf(Q)$，给出从带等距关系的二次 $R$-模范畴到带对合的 $R$-代数范畴（态射为同构）的一个函子，并且关于 $R$ 也是函子的。参见 Bischel–Knus [BK94]。]

*定理 22.2.11 的证明.* 22.2.1 中的构造给出了一个作为 $R$-模为投射的 $R$-代数；我们需要在态射层面定义一个对应关系。令 $Q': M' arrow.r L'$ 为一个二次模，令 $(f,h)$ 为一个相似，其中 $f: M tilde.eq M'$ 且 $h: L tilde.eq L'$，满足
$Q'(f(x)) = h(Q(x))$。
我们仿照引理 5.3.21 的证明。通过下式定义一个映射：
$T e n_0(M;L) arrow.r T e n_0(M';L')$
以及
$x otimes y otimes g mapsto f(x) otimes f(y) otimes (h^(-1))^*(g)$，
其中 $x,y in M$ 且 $g in L^d u a l$，并将其乘法延拓；这里
$(h^(-1))^*(g) := g compose h^(-1): L' arrow.r R$
是沿 $h^(-1)$ 的拉回。

于是
$x otimes x otimes g - g(Q(x)) mapsto f(x) otimes f(x) otimes (h^(-1))^*(g) - g(Q(x))$，
并且由于
$g(Q(x)) = g(h^(-1)(Q'(f(x)))) = (h^(-1))^*(g)(Q'(f(x)))$，
我们得到 $I_0(Q)$ 被映射到 $I_0(Q')$。再对逆相似 $(f^(-1),h^(-1))$ 重复上述论证，并复合得到恒等映射，便可知诱导映射
$Clf_0(Q) arrow.r Clf_0(Q')$
是一个 $R$-代数同构。
    
22.2.12 意义下的函子性随即直接得到。□

#rem("22.2.14")[Bichsel 在其学位论文 [Bic85] 中，利用忠实平坦下降，在仿射概形上构造了取值于线丛的二次型所对应的偶克利福德代数。Bischel–Knus [BK94] 给出了一个相关且更一般的构造。还有其他若干构造可供使用：参见 Auel [Auel2011, §1.8] 及其中的参考文献。

上述直接张量构造对于三元二次模由 Voight [Voi2011a, (1.10)] 给出，对于一般情形由 Auel [Auel2011, §1.8] 给出，并在 Auel [Auel2015, §1.2] 中作了进一步详述。关于这一直接构造与其他构造的比较，参见 Auel–Bernardara–Bolognesi [ABB2014, §1.5, 附录 A]。]

#rem("22.2.15")[允许二次型取值于一个可逆模，对于下文以及许多其他目的都是必不可少的；综述参见 Auel [Auel2011] 的引言。]

*22.2.16.* 令
$T e n_1(M;L) := M otimes (M otimes M otimes L^d u a l) plus dots$
其中求和遍历所有正奇数 $d$，即
$T e n_1(M;L) := b i g o p l u s_(d ge 1, d o d d) M^(otimes d) otimes (L^d u a l)^(otimes floor(d/2)) = M plus (M otimes M otimes M otimes L^d u a l) plus dots$。
则 $T e n_1(M;L)$ 在自然张量乘法下是一个分次 $T e n_0(M;L)$-双模。令 $I_1(Q)$ 为 $T e n_1(M;L)$ 中由 $I_0(Q)$ 在左侧和右侧与 $M$ 相乘所得像所生成的 $R$-子模；于是 $I_1(Q)$ 是由下列形式的元素生成的 $T e n_0(M;L)$-双子模：
$x otimes x otimes y otimes g - g(Q(x))y$
以及
$y otimes x otimes x otimes g - g(Q(x))y$，
其中 $x,y in M$ 且 $g in L^d u a l$。

我们将奇克利福德双模定义为
$Clf_1(Q) := T e n_1(M;L)/I_1(Q)$。

显然，$Clf_1(Q)$ 是偶克利福德代数 $Clf_0(Q)$ 的一个双模。

*22.2.17.* 当 $L = R$ 时，我们可以将偶克利福德代数及其奇克利福德双模的构造结合起来，从而构造完整克利福德代数，正如域上第 5.3 节中的情形：参见习题 22.7。当 $L ne R$ 时，这一直接张量构造并不能以显然的方式推广，因为我们需要定义一个乘法映射
$M otimes M arrow.r M otimes M otimes L^d u a l$。

*22.2.18.* 下文将使用外代数演算：这是在一般情形下记录我们的模映射的一种方便方法。令 $M$ 为一个 $R$-模且 $r ge 1$。$M$ 的第 $r$ 个外幂（在 $R$ 上）为
$w e d g e^r M := M^(otimes r)/E_r$，
其中 $E_r$ 是由下列元素生成的 $R$-模：
$x_1 otimes dots otimes x_r$，其中 $x_1,dots,x_r in M$ 且对某个 $i ne j$ 有 $x_i = x_j$。
我们令 $w e d g e^0 M = R$（以及 $w e d g e^1 M = M$）。元素
$x_1 otimes dots otimes x_r in M^(otimes r)$
在 $w e d g e^r M$ 中的像记为
$x_1 w e d g e dots w e d g e x_r$。若 $M$ 是秩为 $n$ 的投射 $R$-模，则 $w e d g e^r M$ 是秩为 $binom(n,r)$ 的投射模。

= 第22章　[二次型]

== 22.3　三元二次模的偶克利福德代数

现在设 $Q: M arrow.r L$ 是一个三元二次模，也就是说 $M$ 的秩为 $3$；本节研究其偶克利福德代数 $Clf_0(Q)$。回忆一下，若一个 $R$-序作为 $R$-模是投射的，则称其为投射的。本节的主要结果如下。

#thm("22.3.1")[令 $R$ 为诺特整环。则对应关系 $Q mapsto Clf_0(Q)$ 给出从
非退化的三元二次 $R$-模（态射为相似）
到
投射四元数序（态射为同构）
的一个函子。]

上一节中，我们定义了偶克利福德函子，其陪域是投射 $R$-代数范畴；本节将证明，将其限制在非退化三元二次模上后，其值确实落在投射四元数序中。

我们从一些显式描述开始。

*22.3.2.* 由 22.2.9，偶克利福德代数 $Clf_0(Q)$ 是一个作为 $R$-模秩为 $4$ 的投射 $R$-代数。具体地，作为 $R$-模，我们有
$Clf_0(Q) tilde.eq R plus (M otimes M otimes L^d u a l) / I_0(Q)$，
其中 $I_0(Q)$ 是由形如
$x otimes x otimes g - 1 otimes g(Q(x))$
的元素生成的 $R$-子模，其中 $x in M$ 且 $g in L^d u a l$。

现在我们在自由情形下显式给出三元二次模的偶克利福德代数；当 $R$ 是主理想整环且 $M = R^3$ 时，也可以将此作为定义。

*22.3.4.* 令 $M = R^3$，以标准基 $e_1,e_2,e_3$ 为基，并赋予二次型
$Q: M arrow.r R$，其定义为
$Q(x,y,z) = Q(x e_1 + y e_2 + z e_3) = a x^2 + b y^2 + c z^2 + u y z + v x z + w x y$。
#eqn("22.3.5")[$Q(x,y,z) = Q(x e_1 + y e_2 + z e_3) = a x^2 + b y^2 + c z^2 + u y z + v x z + w x y,$]
其中 $a,b,c,u,v,w in R$。于是
#eqn("22.3.6")[$N := op("disc")(Q) = 4a b c + u v w - a u^2 - b v^2 - c w^2 in R/R^times.$]

由 22.2.9，我们有
$Clf_0(Q) = R plus R i plus R j plus R k$，
其中
$i := e_2 e_3, quad j := e_3 e_1, quad k := e_1 e_2$。

反转对合的作用为
$overline(i) = e_3 e_2 = T(e_2,e_3) - i = u - i$，
类似地，由 22.2.8，
$overline(j) = v - j$ 且 $overline(k) = w - k$。

然后我们直接计算乘法表：
#eqn("22.3.7")[$i^2 = u i - b c quad j k = a i \
j^2 = v j - a c quad k i = b j \
k^2 = w k - a b quad i j = c k$]

例如，
$i^2 = (e_2e_3)(e_2e_3) = e_2(e_3e_2)e_3 = e_2(u-e_2e_3)e_3 = u e_2e_3 - e_2^2e_3^2 = u i - b c$，
以及
$j k = (e_3e_1)(e_1e_2) = a e_3e_2 = a i$。

其余乘法规律可以用同样的方法计算，也可以利用反转对合和 (22.3.7) 得到：我们计算
$a i = j k = overline(k j) = (w-k)(v-j) = v w - w j - v k + k j$，
所以
$k j = -v w + a i + w j + v k$。由对称性，我们得到：
#eqn("22.3.8")[$k j = -v w + a i + w j + v k \
i k = -u w + w i + b j + u k \
j i = -u v + v i + u j + c k$]

我们还注意到如下公式：
#eqn("22.3.9")[$i j k = j k i = k i j = a b c.$]

#ex("22.3.10")[为说明问题，下面详细处理对角情形。设 $B = (a,b | F)$，其中 $a,b in R$，并令
$ O = R chevron.l i, j chevron.r = R + R i + R j + R i j subset B $
为由标准生成元生成的 $R$-序，且令 $k = i j$。则：
$ i^2 = a, quad j^2 = b, quad k^2 = -a b, quad j k = b i = -i b, quad k i = a j = -j a, quad i j = -k = k -1. $ #footnote[此处最后一个等式中的 $k -1$ 表示 $-k$。]

#ex("22.3.12")[考虑
$ Q(x,y,z) = x y - z^2 $
因此 $(a,b,c,u,v,w) = (0,0,-1,0,0,1)$；于是 $disc(Q) = -c w^2 = 1$。此时，偶克利福德代数 $Clf^0(Q) = R + R i + R j + R k$ 的乘法表为
$ i^2 = 0, quad j^2 = 0, quad k^2 = k, quad j k = 0, quad k i = 0, quad i j = -k = k - 1. $
我们得到 $R$-代数同构
$ Clf^0(Q) tilde.eq M_2(R), $
其中
$ i arrow.r mat(0, 1; 0, 0), quad j arrow.r mat(0, 0; -1, 0), quad k arrow.r mat(0, 0; 0, 1). $

*22.3.15.* 回到自由二次型 22.3.4，群 $GL_3(R)$ 通过换基自然作用于 $M$，并且由函子性诱导出对 $Clf^0(Q)$ 的 $R$-代数自同构作用。具体而言，对于 $rho in GL_3(R)$，其在基 $i,j,k$ 上的作用由 $rho$ 的伴随矩阵 $a d j(rho)$ 给出；该矩阵是一个 $3 times 3$ 矩阵，其元素是 $rho$ 的 $2 times 2$ 子式。验证此事实留作习题 22.2。

*22.3.16.* 令 $F = F r a c(R)$。通过基扩张，我们得到二次型 $Q_F: V to F$，其中 $V = M tensor_R F$；由包含映射 $R to F$ 并利用函子性 22.2.12，我们得到包含
$ Clf^0(Q) to Clf^0(Q_F), $
它将 $Clf^0(Q)$ 实现为 $F$-代数 $Clf^0(Q_F)$ 中的一个 $R$-序。

#lem("22.3.17")[反转对合是 $Clf^0(Q_F)$ 上的标准对合。]

]]

*证明.* 为了检验该对合是标准的，我们本可以诉诸习题 3.19；但我们认为，在一个普遍元素上展示这个对合会更有启发性，并能得到一个相当优美的公式。我们选取 $V$ 的一组基，并使用 22.3.4 中 $Clf^0(Q_F)$ 的表示。

令 $alpha = t + x i + y j + z i j$，其中 $t,x,y,z in F$。则
$ overline(alpha) = 2t + u x + v y + w z - alpha, $
并且我们得到
$ alpha^2 - (alpha + overline(alpha)) alpha + alpha overline(alpha) = alpha^2 - tau(alpha) alpha + nu(alpha) = 0. $

其中
$ tau(alpha) = 2t + u x + v y + w z $
#eqn("22.3.18")[$nu(alpha) = t^2 + u t x + v t y + w t z + b c x^2 + (u v - c w) x y + (u w - b v) x z + a c y^2 + (v w - a u) y z + a b z^2.$]

因此，反转映射 $alpha arrow.r tau(alpha) - alpha$ 定义了一个标准对合。 □

#lem("22.3.19")[我们有
$ discrd(Clf^0(Q)) = disc(Q) R. $]

*证明.* 偶克利福德代数的构造关于局部化是函子的，而该命题本身也是局部的，因此我们可以设 $M = R^3$、$L = R$ 是自由的，并采用 22.3.4 中 $O = Clf^0(Q)$ 的表示。

参见第 15.4 节和引理 15.4.7：我们计算
$ m(i,j,k) = trd((i j - j i) k) $
$ = trd(-2 a b c + a u^2 + c w^2 - a u i + (b v - u w) j - c w k) $
#eqn("22.3.20")[$= -4 a b c + a u^2 + c w^2 - u v w + b v^2 = -disc(Q).$]

于是 $discrd(O) = m(i,j,k) R$，结论得证。

另一种方法是直接计算
$ d(1,i,j,k) = det(mat(2, u, v, w; u, u^2 - 2 b c, c w, b v; v, c w, v^2 - 2 a c, a u; w, b v, a u, w^2 - 2 a b)) $
#eqn("22.3.21")[$= -(4 a b c + u v w - a u^2 - b v^2 - c w^2)^2 = -disc(Q)^2.$]

因此 $disc(O) = disc(Q)^2 R$，对其取平方根（作为理想）即可得到结论。 □

#cor("22.3.22")[若 $Q$ 非退化，则 $Clf^0(Q)$ 是四元数代数 $B = Clf^0(Q_F)$ 中的一个 $R$-序。]

*证明.* 标准对合的判别式为
$ disc(nrd) = disc(O)^2 = disc(Q_F) ne 0"；"$
于是根据具有非退化标准对合的代数的刻画（主定理 4.4.1 和定理 6.4.1），结论成立。 □

#rem("22.3.23")[推论 22.3.22 给出了一个与特征无关的证明，说明域 $F$ 上非退化三元二次型的偶克利福德代数是 $F$ 上的四元数代数：当 $char(F) ne 2$ 时，我们已在 5.3.23 中证明了这一点；当 $char(F) = 2$ 时，则见习题 6.10。

介于一般的抽象定义与自由情形下的显式描述之间的，是模完全可分解的情形；此时我们可以使用伪基。]

#ex("22.3.24")[令 $R$ 为戴德金整环。于是对于某些分式理想 $a,b,c,l$，我们可以写成
$ M = a e_1 d i r e c t s u m b e_2 d i r e c t s u m c e_3 quad "and" quad L = l. $
令 $V = M tensor_R F tilde.eq F^3$，其基为 $e_1,e_2,e_3$，于是 $M to V$ 是一个三元 $R$-格。我们可以令 $Q_F: V to F$ 具有 22.3.5 的形式，并且 $Clf^0(Q_F) = B$ 是一个四元数代数，其中 $O := Clf^0(Q) subset.eq B$ 是一个 $R$-序。

扩展 22.3.4 中的描述，我们得到
#eqn("22.3.25")[$O = R d i r e c t s u m b c l^(-1) i d i r e c t s u m a c l^(-1) j d i r e c t s u m a b l^(-1) k,$]
其中 $i,j,k$ 满足乘法表 22.3.7。我们可以直接验证 $O$ 在乘法下封闭：例如，若 $alpha in b c l^(-1)$，从而 $alpha i in O$，则
$ (alpha i)^2 = u alpha i - alpha^2 b c in O $
因为 $Q(b e_2) = b^2 Q(e_2) subset.eq l$，所以
$ b = Q(e_2) in l b^(-2), $
从而
$ alpha^2 b c in (b c l^(-1))^2 (l b^(-2)) (l c^(-2)) = R. $

#ex("22.3.26")[令 $F = QQ(sqrt(10))$，且 $R = Z_F = QQ[sqrt(10)]$ 为整数环。则
$ p = (3,4 + sqrt(10)) $
是位于 $3$ 上的一个非主素理想。

令 $Q: M = R^3 to p$ 为二次模
$ Q(x,y,z) = 3 x^2 + 3 y^2 + (4 + sqrt(10)) z^2. $

我们有 $p = Q(R^3)$。于是偶克利福德代数为
$ O = Clf^0(Q) = R + p^(-1) i + p^(-1) j d i r e c t s u m p^(-1) k $
其乘法律为
$ i^2 = -3(4 + sqrt(10)), quad j^2 = -3(4 + sqrt(10)), quad k^2 = -9, $
#eqn("22.3.27")[$j k = 3 i, quad k i = 3 j, quad i j = (4 + sqrt(10)) k.$]

我们有
$ discrd(O) = 4(9)(4 + sqrt(10)) p^(-3) = (2,sqrt(10))^5 (3,2 + sqrt(10))^2, $
特别地，$p$ 不整除 $discrd(O)$，并且
$ O subset B = (-3(4 + sqrt(10)),-3(4 + sqrt(10)) | F), $
其中 $disc(B) = (2 + sqrt(10))R$，所以
$ Ram(B) = {(2,sqrt(10)), p, infinity_1, infinity_2}, $
其中 $infinity_1,infinity_2$ 是 $F$ 的两个实位。]

== 22.4　在 PID 上

在前两节中，我们观察到，偶克利福德代数的构造给出了从非退化三元二次模到四元数序的一个函子性对应。在本节中，我们证明，当 $R$ 是 PID 时，该函子在同构类上给出一个双射；证明遵循 Gross–Lucianovic [GrLu2009, §4]。

#thm("22.4.1", title: [主定理])[设 $R$ 为 PID。则对应 $Q arrow.r Clf^0(Q)$ 在同构类上诱导出一个保持判别式的双射
#eqn("22.4.2")[${"非退化三元二次型" o v e r R " 按相似分类"} tilde.eq {R "上的四元数序" " 按同构分类"},$]
并且该双射关于 $R$ 具有函子性。]

#rem("22.4.3")[该双射也可以用一个群的轨道来重新表述（沿用 Gross–Lucianovic [GrLu2009] 的表述）。群 $GL_3(R)$ 通过
$ (g Q)(x,y,z) = (det g) Q(g^(-1)(x,y,z)^t) $
自然地以扭曲方式作用于二次型；也就是说，这是通常的作用，另乘以 $det(g) in R^times$ 这一缩放因子。这是 $R$-模
$Sym^2((R^3)^d u a l) tensor w e d g e^3 R^3$
上的自然作用，或者等价地，这是二次模集合
$ Q: R^3 to w e d g e^3 R^3 $
上的自然作用。主定理 22.1.1 说明，该作用的非退化轨道与 $R$ 上四元数序的同构类集合之间存在函子性双射。

我们分几步证明这个定理。在本节始终令 $R$ 为 PID。

首先，我们证明映射 (22.4.2) 是满射，或者等价地说，偶克利福德函子从非退化三元二次型范畴到四元数序范畴本质满。]

#prop("22.4.4")[每一个四元数 $R$-序都同构于某个非退化三元二次型的偶克利福德代数。]

]

*证明.* 我们显式地使用乘法表，希望使它看起来像 22.3.7。

令 $O$ 为一个四元数 $R$-序。由于 $R$ 是 PID，$O$ 作为 $R$-模是自由的。我们还需要对这一点作一个小小的加强；习题 22.1 提供了所需的技术结果：事实上，$O$ 有一组包含 $1$ 的 $R$-基。

于是令 $1,i,j,k$ 为 $O$ 的一组 $R$-基。由于 $O$ 的每个元素都在 $R$ 上整，并满足其在 $R$ 上次数为 $2$ 的约化特征多项式，因此对于某些 $l,m,n,u,v,w in R$，有
$ i^2 = u i + l, quad j^2 = v j + m, quad k^2 = w k + n. $

乘积 $j k = r - a i + q j + alpha k$ 可以写成 $1,i,j,k$ 的一个 $R$-线性组合，其中 $q,r,a,alpha in R$。令 $k' := k - q$，则
$ j k' = j(k-q) = r - a i + alpha k = (r + alpha q) - a i + alpha k'. $

因此，经过换基，我们可以假设 $j k$ 是 $1,i,k$ 的一个 $R$-线性组合（不含 $j$ 项）。由对称性，在乘积 $k i$ 中可以假设 $k$ 的系数为零，在 $i j$ 中可以假设 $i$ 的系数为零。因此：
$
j k = r - a i + alpha k \
k i = s - b j + beta i \
i j = t - c k + gamma j
$

与前面一样，可以利用标准对合计算其他乘积。例如，我们有
$
i k + k i = -"trd"(k i) + "trd"(k)i + "trd"(i)k \
= -"trd"(k(u-i)) + w i + u k \
= (-u w + 2s - b v + beta u) + w i + u k
$
因此
#eqn("22.4.5")[$i k = (s + beta u - b v - u w) + (w - beta)i + b j + u k.$]

然而，由这些乘法律可算出左乘 $i$ 的迹为 $Tr(i)=0+u+gamma+u=2u+gamma$。但在四元数代数中，$Tr(i)=2 "trd"(i)=2u$，所以必有 $gamma=0$。由对称性可得 $alpha=beta=0$。最后，结合律对乘法表中的结构常数施加了关系：我们有
#eqn("22.4.6")[$j(k k) = (j k)k \
-n j = (r-a i)(w-k) = r w - a w i - r k + a i k \
-n j = (r w + a s - a b v - a u w) + a b j + (a u-r)k$]
这里在最后一步使用了 (22.4.5) 中 $beta=0$ 的情形；比较 $j,k$ 项的系数，得到 $r=a u$ 且 $n=-a b$。由对称性可得 $s=b v$、$t=c w$、$m=-a c$、$n=-a b$，因此乘法表如下：
$
i^2 = u i - b c quad j k = a i \
j^2 = v j - a c quad k i = b j \
k^2 = w k - a b quad i j = c k
$
这恰好与二次型 $Q(x,y,z)=a x^2+b y^2+c z^2+u y z+v x z+w x y$ 的偶克利福德代数的乘法表 (22.3.7) 相符。$square$

*22.4.7.* 更一般地，若 $R$ 是整环，且 $O$ 是四元数 $R$-序，使得 $O$ 作为 $R$-模以 $1,i,j,k$ 为基自由，那么命题 22.4.4 的证明表明，$O$ 有一组基 $1,i,j,k$，满足偶克利福德代数的乘法律 (22.3.7)；我们称这样的基为 $O$ 的一组好基。此外，我们已经看到，给定一组基 $1,i,j,k$，存在唯一的 $eta(i),eta(j),eta(k) in R$（事实上，它们是乘法表中的某些系数），使得
$
1, i-eta(i), j-eta(j), k-eta(k)
$
是一组好基。

为完成证明，我们需要说明，若两个四元数 $R$-序同构，则它们对应相似的三元二次型。为此，我们定义一个逆映射。

*22.4.8.* 设 $O subset.eq B$ 是四元数 $R$-序，其 $R$-基为 $1,i,j,k$。设 $N in R$ 满足 $(N)="discrd"(O)$；则 $N ne 0$，且它在乘以 $R^times$ 的意义下唯一确定。令 $1^s h a r p,i^s h a r p,j^s h a r p,k^s h a r p$ 为对偶基（见 15.6.3）；则 ${"trd"}(i^s h a r p)="trd"(1 dot i^s h a r p)=0$，对 $j^s h a r p,k^s h a r p$ 也同样成立，因此
$
(O^s h a r p)_0 = {alpha in O^s h a r p : "trd"(alpha)=0} = R i^s h a r p + R j^s h a r p + R k^s h a r p.
$
我们定义候选二次型
#eqn("22.4.9")[$N "nrd"^s h a r p(O)(x,y,z) = N "nrd"(xi^s h a r p+y j^s h a r p+z k^s h a r p),$]
它在相似意义下良定义（构造过程中我们选取了基和一个生成元 $"discrd"(O)$）。

#ex("22.4.10")[回到例 22.3.10。$R$-序 $O$ 的约化判别式为 $N=4a b$。重标度后的对偶基为
$
N i^s h a r p=2b i, quad N j^s h a r p=2a j, quad N k^s h a r p=-2k
$
而 $i^s h a r p,j^s h a r p,k^s h a r p$ 是 $(O^s h a r p)_0$ 的一组基；因此
$
N "nrd"(xi^s h a r p+y j^s h a r p+z k^s h a r p)
= frac(1,N)(-4a b^2x^2-4a^2b y^2+4a b z^2)
= -b x^2-a y^2+z^2.
$]

#ex("22.4.11")[回到例 22.3.12。我们有
$
i^s h a r p = mat(0,0;1,0), quad
j^s h a r p = mat(0,-1;0,0), quad
k^s h a r p = mat(-1,0;0,1),
$
且 $N=1$，所以
$
N "nrd"(xi^s h a r p+y j^s h a r p+z k^s h a r p)
= det(mat(-z,-y;x,z))
= x y-z^2.
$]

#prop("22.4.12")[$Q: R^3 arrow.r R$ 是非退化三元二次型，且 $"disc"(Q)=N$。则 $N "nrd"^s h a r p("Clf"_0(Q))$ 与 $Q$ 相似。若 $O$ 是满足 $"discrd"(O)=(N)$ 的四元数 $R$-序，则 $N "nrd"^s h a r p(O):R^3 arrow.r R$ 满足 $Clf_0(N "nrd"^s h a r p(O)) cong O$。]

*证明.* 命题 22.4.4 表明，偶克利福德函子从 $R$ 上非退化三元二次型的相似类到四元数 $R$-序的同构类，诱导出一个满射。若证明第一个断言，则第二个断言由集合论得出（也可以用类似的方法验证）。

我们从二次型 (22.3.5) 开始，并令 $O$ 满足乘法律 (22.3.7)。设 $N:="disc"(Q)$。我们断言
#eqn("22.4.13")[$N i^s h a r p = j k-k j = (a u+v w)-2a i-w j-v k \
N j^s h a r p = k i-i k = (b v+u w)-w i-2b j-u k \
N k^s h a r p = i j-j i = (c w+u v)-v i-u j-2c k.$]
"可见" ${"trd"}(N i^s h a r p)=0$"，""对" $j^s h a r p,k^s h a r p$ "也同样成立""。""回忆交错三重线性形式" $m$（"定义见" 15.4.2）"。""由" (22.3.20)"，""有"
$
m(i,j,k) = -N = "trd"(i(j k-k j)) = "trd"(i(N i^s h a r p))
$
"并且"
$
m(j,j,k)=0="trd"(j(j k-k j))="trd"(j(N i^s h a r p)),
$
"同理" ${"trd"}(k(N i^s h a r p))=0$"。""其他等式也可类似得到""，""这就验证了对偶基" (22.4.13)"。""特别地""，"
${"trd"}(N i^s h a r p)={"trd"}(N j^s h a r p)={"trd"}(N k^s h a r p)=0$"。"

"接着我们在这组基上计算二次型""，""并断言"
#eqn("22.4.14")[$"nrd"(N(xi^s h a r p+y j^s h a r p+z k^s h a r p))
= N(a x^2+b y^2+c z^2+u y z+v x z+w x y) \
= N Q(x,y,z).$]
"事实上""，"
$
2 "nrd"(N i^s h a r p)
= "trd"((N i^s h a r p)(N i^s h a r p))
= -"trd"((N i^s h a r p)^2)
= -(-2a)N
= 2a N
$
"因为只有项" ${"trd"}(N i^s h a r p i)=N$ "非零""；""并且"
$
"trd"(N i^s h a r p N j^s h a r p)=-w N.
$
"其余等式由对称性得到""。""于是""，""由断言" (22.4.14) "可得"
$N "nrd"(xi^s h a r p+y j^s h a r p+z k^s h a r p)=Q(x,y,z)$"，""这正是所需""。"$square$

#cor("22.4.15")[$O$ "是四元数" $R$-"序""。""则"
$
O = R + "discrd"(O)(O^s h a r p)_0(O^s h a r p)_0
= R + "discrd"(O)O^s h a r p O^s h a r p.
$]

*"证明".* "若在命题" 22.4.12 "的证明中于" $B supset.eq O$ "内取相应的同一识别""，""则" $Clf_0(N "nrd"^s h a r p(O))$ "由以下元素在" $R$ "上张成""："
$
1, N i^s h a r p j^s h a r p, N j^s h a r p k^s h a r p, N k^s h a r p i^s h a r p
$
"其中" $"discrd"(O)=(N)$"。""为了说明其余因子也属于这个环""，""我们计算得"
#eqn("22.4.16")[$(N i^s h a r p)^2=-a N \
(N j^s h a r p)^2=-b N \
(N k^s h a r p)^2=-c N$]
"并且"
#eqn("22.4.17")[$(N j^s h a r p)(N i^s h a r p)=-N k \
(N k^s h a r p)(N j^s h a r p)=-N i \
(N i^s h a r p)(N k^s h a r p)=-N j.$]

"若还要加入含" $1^s h a r p$ "的因子""，""则可验证""："
$
N 1^s h a r p = 2N - i i^s h a r p - j j^s h a r p - k k^s h a r p \
= N-2(a b c+u v w)+(a u+v w)i+(b v+u w)j+(c w+u v)k.
$

"该元素满足"
#eqn("22.4.18")[$(N 1^s h a r p)^2-N(N 1^s h a r p)+N(a b c+u v w)=0$]
"并且"
$
(N 1^s h a r p)(N i^s h a r p) = -N(a u+v w-a i-v k)
= (N i^s h a r p)(N 1^s h a r p)+N(w j-v k) \
(N 1^s h a r p)(N j^s h a r p) = -N(b v+w u-w i-b j)
= (N j^s h a r p)(N 1^s h a r p)+N(-w i+u k) \
(N 1^s h a r p)(N k^s h a r p) = -N(c w+u v-u j-c k)
= (N k^s h a r p)(N 1^s h a r p)+N(v i-u j).
$
"结论得证""。"$square$

"最后""，""我们正式合并前面的工作""，""证明本节的主定理""。"

*"主定理" 22.4.1 "的证明".* "结合命题" 22.4.4 "和" 22.4.12"。"$square$

#rem("22.4.19")["与第" 5.5 "节一样""，""我们可以考察二次环嵌入序的问题""。""不过""，""从有理数情形转到整数情形稍有些棘手""，""而嵌入问题将在第" 30 "章再次成为重要主题""。""在该处""，""考察另一种三元二次型来度量嵌入会更加自然""；""它与上述双射中得到的二次型相关""，""但并不相同""，""正如迹为零的情形一样""。"]

== 22.5　"扭转与最终双射"

"在最后一节中""，""我们给出最终的双射""。""我们必须追踪理想类这一额外数据""，""并在过程中允许系数理想""。""以下均设" $R$ "为戴德金整环""。"

"首先""，""我们需要稍作修订的相似概念""，""以便容纳分式理想的缩放""，""从而"“"粘合"”"局部相似""。"

#defn("22.5.1")[$Q:M arrow.r l$ "是一个二次模""，""其中" $l$ "是分式" $R$-"理想""。""将" $Q$ "按分式" $R$-"理想" $u$ "扭转""，""所得二次型"
$u tensor Q:u tensor M arrow.r u^2l$
"由" $(u tensor Q)(u tensor x)=u^2Q(x)$ "定义""。"

"二次模" $Q$ "与" $Q'$ "之间的扭转相似""，""是指" $Q$ "与某个分式" $R$-"理想" $u$ "的扭转" $u tensor Q'$ "之间的相似""。"]

#ex("22.5.2")["若" $u=u R$ "是主分式理想""，""则" $Q$ "与" $a Q'=u Q'$ "之间的扭转相似""，""恰好是将" $Q$ "与" $Q'$ "之间的相似乘以" $u$ "得到的""。""特别地""，""若" $R$ "是主理想整环""，""则相似与扭转相似的概念一致""。"]

#ex("22.5.3")[$Q,Q':M,M' arrow.r l$ "是余域相同的二次模""。""则" $Q,Q'$ "扭转相似""，""当且仅当它们相似""。""事实上""，""若" $u^2l=l$"，""则" $u=R$"。"]

*22.5.4.* "其次""，""我们将" 22.4.8 "中逆映射的定义推广到诺特整环" $R$"，""并使用约化范数如下""。""设" $O subset.eq B$ "是四元数" $R$-"序""。""由于"

$R$ 是 Dedekind 域，则 $O$ 的约化判别式 $op("discrd")(O) subset.eq R$ 是一个可逆 $R$-理想。定义映射
#eqn("22.5.5")[$op("nrd")^s h a r p(O): (O^s h a r p)_0 arrow.r F, quad alpha mapsto op("nrd")(alpha).$]

#lem("22.5.6")[四元数序 $O$ 的映射 $op("nrd")^s h a r p(O)$ 定义了一个取值于 $op("discrd")(O)^(-1)$ 的三元二次模。]

*证明.* 约化范数定义了一个二次映射，因此我们只需验证其陪域是正确的。为此，由于约化范数和约化判别式都与局部化交换，我们可以逐局部地检验。化归到局部情形，设 $R$ 是局部 Dedekind 域，因而是主理想整环。取一个基，我们在式 (22.4.14) 中验证了：当 $op("discrd")(O) = (N)$ 时，
$N op("nrd")^s h a r p(O) subset.eq R$，结论即得。□

#thm("22.5.7", title: [主定理])[设 $R$ 是 Dedekind 域。则以下对应关系
${
  "R 上的非退化三元二次模" "↔" "R 上的四元数序"
}$

分别按扭曲相似和同构取等价类，给出保持判别式的双射；该双射还关于 $R$ 具有函子性：
#eqn("22.5.8")[$Q mapsto Clf^0(Q), quad op("nrd")^s h a r p(O) arrow O.$]
这些对应互为逆。]

*证明.* 当 $R$ 是主理想整环时，我们已经在定理 22.4.1 中证明了该命题的一个版本。一般地，现在我们使用伪基而不是基，这也解释了扭曲相似出现的原因。

偶克利福德映射的满射性来自于将命题 22.4.4 和 22.4.7 中的论证推广，以证明 $O$ 具有一个良好伪基；见习题 22.5。

设 $Q: M arrow.r l$ 是一个二次模，并令 $O := Clf^0(Q)$。回到例 22.3.24，对于某些分式理想 $a,b,c$，我们可以写成
$M = a e_1 oplus b e_2 oplus c e_3$，
并令
$Q_F(x,y,z) := Q(x e_1 + y e_2 + z e_3)$，
其中 $Q_F$ 具有式 (22.3.5) 所给出的通常形式。令 $N := disc(Q_F)$。则
$O = R oplus b c l^(-1) i oplus a c l^(-1) j oplus a b l^(-1) k$。

考虑
$op("nrd")^s h a r p(O): (O^s h a r p)_0 arrow.r op("discrd")(O)^(-1)$：
如同 22.4.8 中一样，我们有
#eqn("22.5.9")[$(O^s h a r p)_0 = l (b c)^(-1) i^s h a r p oplus l (a c)^(-1) j^s h a r p oplus l (a b)^(-1) k^s h a r p.$]

为准备扭曲相似，令
#eqn("22.5.10")[$d := a b c l^(-1) tilde.eq 3M tensor L^v e e.$]

于是
#eqn("22.5.11")[$d (O^s h a r p)_0 = a i^s h a r p oplus b j^s h a r p oplus c k^s h a r p.$]

我们断言，$d (O^s h a r p)_0$ 上的约化范数取值于 $N^(-1)l$ 中，并且与 $Q$ 相似。该断言来自命题 22.4.12 证明中的同一计算，即
$op("nrd")(x i^s h a r p + y j^s h a r p + z k^s h a r p) = N^(-1) Q_F(x,y,z)$！
因此，$op("nrd")^s h a r p(O)$ 与 $Q$ 扭曲相似。□

我们以二次型的如下应用结束本节。

#cor("22.5.12")[设 $Q: M arrow.r l$ 是一个三元二次模，并令 $O := Clf^0(Q)$。则偶克利福德映射诱导出一个双射
$Cl Q arrow.r Typ O$。]

*证明.* 我们首先断言，偶克利福德映射诱导出一个嵌入
$Gen Q arrow.r Gen O$，
从而给出一个嵌入 $Cl Q arrow.r Typ O$。事实上，设 $Q' in Gen Q$，于是 $Q': M' arrow.r l'$ 在局部上与 $Q$ 等距。令 $O' := Clf^0(Q')$。由于 $Q'$ 与 $Q$ 在局部上等距，它们在局部上相似，因此由主定理 22.4.1，$O'$ 与 $O$ 在局部上同构，从而 $O' in Gen O$。如果 $Q' tilde.eq Q$ 是等距的，那么它们再次是（扭曲）相似的，于是由主定理 22.5.7 得到 $O' tilde.eq O$。

为了完成证明，我们需要说明偶克利福德映射是满射的。我们按照推论 5.2.6 证明中的相同方法，从相似类转到等距类。为此，设 $O' in Gen(O)$。如式 (22.5.11) 中那样，令 $Q' := d op("nrd")^s h a r p(O')$。按照推论 5.2.6 中给出的同样的缩放论证，对 $Q'$ 施加一个相似变换后，我们还可以进一步假设
$disc Q'_F = disc Q_F in F^times slash F^(times 2)$。
由主定理 22.5.7 的满射性，对于 $R$ 的每个素理想 $p$，存在一个从 $Q'(p)$ 到 $Q(p)$ 的扭曲相似变换，其定义在 $R_(p)$ 上；而由于每个 $R_(p)$ 都是主理想整环，根据例 22.5.2，这些实际上都是相似变换。取这样一个相似变换，并将其视为定义在 $F$ 上的相似变换，再次重复推论 5.2.6 末尾的同一论证，我们得到 $Q'$ 与 $Q$ 在局部上等距，因此 $Q' in Gen Q$。最后，如果 $O' tilde.eq O$，则我们再一次在 $R$ 上重复这些论证（首先从扭曲相似转到相似，然后注意到该相似变换给出一个等距变换），便得到 $Q' tilde.eq Q$。□

#rem("22.5.13")[三元二次型与四元数序之间的对应关系有着特别丰富的历史。或许最早的原型是 Hermite [Herm1854] 提出的，他研究了三元二次型的自同构的乘积。

在 $Z$ 上，这一对应关系的早期版本由 Latimer [Lat37, Theorem 3]、Pall [Pall46, Theorems 4–5] 和 Brandt [Bra43, §3ff] 给出，他们使用了显式公式。

人们曾多次尝试将这种对应推广到 Dedekind 域，棘手的问题在于如何处理非平凡类群。Eichler [Eic53, §14, p. 96] 给出了这样一种推广。Peters [Pet69, §4] 注意到，由于类群问题，Eichler 的对应并非满射；他给出了一种重缩放版本，对 Gorenstein 序给出了一个双射。Nipp [Nip74, §3] 进一步调整了 Eichler 的对应，他选择了一个不同的缩放因子，该因子不局限于某一类序，但他的对应并非满射 [Nip74, p. 536]。

Brzezinski [Brz80, §3], [Brz85, §3] 进一步发展了这些对应关系；他将序的结构与相应整体二次曲线的相对极小模型联系起来；另见注 24.3.11。此后，他又在 Gorenstein 序 [Brz82, §3] 和 Bass 序 [Brz83b, §2] 的背景下重新研究了这一对应关系。Lemurell [Lem2011, Theorem 4.3] 对 Brzezinski 在主理想整环上的对应给出了简明叙述（其中的核心内容包含在 [Brz82, (3.2)] 中）。

最近，Gross–Lucianovic [GrLu2009, §4] 重新研究了主理想整环或局部环上的对应关系，并将其推广到非零判别式的二次型，同时不再限制于 Gorenstein 序；这一推广对于自守形式方面的原因十分重要，它与 $P G S p(6)$ 上模形式的 Fourier 系数有关，正如 Lucianovic 在其学位论文 [Luc2003] 中所发展的那样。Balaji [Bal2007, Theorem 3.1] 在正交群与 Witt 不变量的背景下研究了三元二次模的退化，并证明偶克利福德函子在一般概形上是双射。最后，Voight [Voi2011a, Theorem B] 给出了一个一般且函子性的对应关系，不需要上述任何限制性假设，其中包括前面给出的偶克利福德函子的函子性逆。]

#rem("22.5.14")[在这一对应关系的最一般表述中，允许任意环上的任意三元二次模判别式，Voight [Voi2011a, Theorem A] 刻画了偶克利福德函子的像如下。设 $B$ 是一个 $R$-代数，作为 $R$-模是秩为 $4$ 的（忠实）投射模。如果对于某个三元二次模 $Q$ 有 $B tilde.eq Clf^0(Q)$，则称 $B$ 是一个四元数环。那么，$B$ 是四元数环，当且仅当 $B$ 具有标准对合，并且对所有 $x in B$，$x$ 在 $B$ 上的左（或右）乘法的迹等于 $2 op("trd")(x)$。

例如，若取二次型 $Q: R^3 arrow.r R$，其定义为 $Q(x,y,z) = 0$ 恒成立，则 $Clf^0(Q)$ 上的乘法表给出交换环
$Clf^0(Q) tilde.eq R[i,j,k] slash (i,j,k)^2$。

从代数几何的意义上看，可以将其视为四元数代数的一种形变，即令 $a,b arrow.r 0$。]

== 习题

#exer("22.1")[▷设 $R$ 是主理想整环或局部诺特整环。设 $A$ 是一个作为 $R$-模具有有限秩的 $R$-代数。证明 $A$ 有一个包含 $1$ 的 $R$-基。［提示：证明商 $A/R$ 是无挠的，因而是自由的；由于自由模是投射的，短正合列
$0 arrow.r R arrow.r A arrow.r A/R arrow.r 0$
分裂，从而 $A tilde.eq R oplus A/R$。］]

#exer("22.2")[▷对于自由三元二次型（如 22.3.4），证明基变换 $rho in "GL"_3(R)$ 通过伴随矩阵 $a d j(rho) in "GL"_3(R)$ 作用于 $i,j,k in Clf^0(Q)$（其中 $a d j(rho)$ 的元素是 $rho$ 的 $2 times 2$ 余子式，并且 $rho a d j(rho) = det(rho)$）。]

#exer("22.3")[设 $R$ 是一个整环，令 $Pic R$ 表示可逆 $R$-模的同构类群（等价地，表示 $F$ 中分式 $R$-理想的类群）。证明，按扭曲相似取等价类时，二次模的目标只取决于它在 $Pic R slash 2 Pic R$ 中的类。［见例 9.7.5。］]

#exer("22.4")[完成例 22.3.24 中关于 $O$ 在乘法下封闭的直接验证。]

#exer("22.5")[▷设 $R$ 是 Dedekind 域，且 $O$ 是一个四元数 $R$-序。证明存在 $i,j,k in O$ 以及分式 $R$-理想 $a,b,c subset.eq F$，使得
$O = R + a i + b j + c k$，
并且 $1,i,j,k$ 满足式 (22.3.7) 中的乘法规则，其中某些
$a,b,c,u,v,w in F$；这样的表示称为 $O$ 的一个良好伪基。［提示：重新考察 22.4.7 中所使用的内容；一个简单的观察就足够了！］]

#exer("22.6")[设 $Q: R^3 arrow.r R$ 是一个三元二次型，并令 $O := Clf^0(Q)$。证明
$disc(op("nrd")|_O) = (disc Q)^2$。
［提示：见式 (22.3.18)。］]

#exer("22.7")[设 $Q: M arrow.r R$ 是 $R$ 上的一个二次型。构造一个具有类似于命题 5.3.1 中泛性质的克利福德代数，并恢复偶克利福德代数和奇克利福德双模。]

#exer("22.8")[设 $Q: M arrow.r R$ 是一个二次型，并且存在 $x in M$ 使得 $Q(x) in R^times$。

(a) 证明奇克利福德双模 $Clf^1(Q)$ 作为 $Clf^0(Q)$-模是秩为 $1$ 的自由模。

(b) 将此结果推广到 $Q: M arrow.r L$ 是二次模的情形。]

#exer("22.9")[设 $Q: M arrow.r R$ 是 $R$ 上的一个二次型，其中 $M$ 作为 $R$-模具有奇数秩，并令 $F = F r a c R$。令
$S := Z(Clf Q) arrow.r K := Z(Clf Q_F)$
为 $Q$ 的克利福德代数的中心。证明 $S$ 是 $K$ 中的一个 $R$-序。]

#exer("22.10")[▷证明
$op("nrd")(O^s h a r p) = op("nrd")((O^s h a r p)_0)$。
［提示：使用式 (22.4.18)。］]

#exer("22.11")[设 $R$ 是 Dedekind 域，$F = F r a c R$，设 $B$ 是 $F$ 上的四元数代数，且 $O subset.eq B$ 是一个 $R$-序。令 $S subset.eq O$ 是一个 $R$-序。

(a) 假设 $S subset.eq O$ 是整闭的。证明 $O$ 作为左 $S$-模是秩为 $2$ 的投射模。

(b) 如果 $S$ 不是整闭的，证明 (a) 未必成立，考虑如下例子。令 $R = Z$、$F = Q$、$B = (-1,-1 mid Q)$，并且对一个奇素数 $p$，令
$O = Z + Z p i + Z j + Z i j$
（这里是 $p i$，而不是 $pi$！）。令 $S = Z[p i] subset.eq O$。证明 $O$ 作为左 $S$-模不是投射模。

(c) 证明 $O$ 作为 $S$-模是投射模这一性质是一个局部性质（在 $R$ 的素理想上）。

(d) 根据 (c)，假设 $R$ 是主理想整环，并用良好基（22.3.7）写出 $O$。假设 $S = R[i]$ 且
$i^2 = u i - b c$。
证明 $O$ 作为 $S$-模是投射模，当且仅当二次型
$b x^2 + u x y + c y^2$
表示一个单位。

(e) 使用 (d)，证明一般地，如果 $S$ 的导子与 $op("discrd")(O)$ 互素，则 $O$ 作为 $S$-模是投射模。]

#exer("22.12")[设 $R$ 是一个整体环，令 $F := F r a c R$，设 $B,B'$ 是 $F$ 上的四元数代数，且 $O subset.eq B$ 与 $O' subset.eq B'$ 是 $R$-序。考虑四次二次型
$Q := op("nrd")|_O: O arrow.r R$，
并类似地在 $O'$ 上考虑 $Q'$。

(a) 证明如果 $Q$ 与 $Q'$ 等距，则存在一个 $F$-代数同构
$B arrow.r B'$。

（b）鉴于（a），设 $O,O' subset.eq B = B'$。证明：$O,O'$ 作为 $R$-序同构，当且仅当 $Q,Q'$ 作为（四元）二次模等距。[提示：若 $Q$ 与 $Q'$ 等距，则证明在对偶模的迹为零元素上存在一个相似变换，从而给出一个同构 $O tilde.eq O'$。]]

#exer("2.13")[设 $Q: M arrow.r L$ 是一个二次模。证明，偶克利福德代数 $Clf_0(Q)$ 及其映射
$ ι: M otimes M otimes L^v e e arrow.r Clf_0(Q) $
具有如下泛性质：若 $A$ 是一个 $R$-代数，且
$ ι_A: M otimes M otimes L^v e e arrow.r A $
是一个 $R$-模同态，满足

（i）对所有 $x in M$ 和 $f in L^v e e$，有
$ ι_A(x otimes x otimes f) = f(Q(x)) ；$

（ii）对所有 $x,y,z in M$ 以及 $f,g in L^v e e$，有
$ ι_A(x otimes y otimes f) ι_A(y otimes z otimes g) = f(Q(y)) ι_A(x otimes z otimes g) ；$

则存在唯一的 $R$-代数同态 $φ: Clf_0(Q) arrow.r A$，使得下图交换；等价地，
$ φ compose ι = ι_A 。$

由此推出，$(Clf_0(Q),ι)$ 在唯一同构意义下是唯一的。]
