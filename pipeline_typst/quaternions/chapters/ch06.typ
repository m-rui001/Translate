#import "../style.typ": *


= 第6章　特征 2

本章将前四章的结果推广到此前未讨论的情形，即基域的特征为 2。贯穿本章，设 $F$ 为一个域，其代数闭包为 $F_"al"$。

== 6.1　可分性

先来介绍一种适用于任意特征的四元数代数记号（符号），在许多场合都很方便。

#defn("6.1.1")[设 $A$ 是 $F$ 上一个交换有限维代数。若
$A tensor_F F_"al" tilde.eq F_"al" times dots times F_"al"$，
则称 $A$ 是可分的；否则称 $A$ 是不可分的。]

#ex("6.1.2")[若 $A tilde.eq_F F[x]/(f(x))$，其中 $f(x) in F[x]$，则 $A$ 可分当且仅当 $f$ 在 $F_"al"$ 中有互异的根。]

*6.1.3.* 若 $char F ne 2$，且 $K$ 是一个二次 $F$-代数，那么配方后可知以下条件等价：

(i) $K$ 可分；

(ii) $K tilde.eq_F F[x]/(x^2-a)$，其中 $a ne 0$；

(iii) $K$ 是约化的（即 $K$ 没有非零幂零元）；

(iv) $K$ 是一个域，或 $K tilde.eq_F F times F$。

*6.1.4.* 若 $char F = 2$，则二次 $F$-代数 $K$ 可分当且仅当
$K tilde.eq_F F[x]/(x^2+x+a)$，
其中 $a in F$。形如 $K=F[x]/(x^2+a)$（$a in F$）的二次代数是不可分的。

现在我们引入更一般的记号。

*6.1.5.* 设 $K$ 是一个可分二次 $F$-代数，且 $b in F^times$。我们记
$(K,b | F) := K plus K j$
为一个 $F$-代数，它以 $1,j$ 为左 $K$-向量空间的一组基，并满足乘法规则
$j^2=b$ 且 $j alpha=overline(alpha)j$（$alpha in K$），其中 $overline(" ")$ 是 $K$ 上的标准对合（若 $K$ 是域，则它对应于 $Gal(K | F)$ 中的非平凡元素）。为排版方便，我们也将其记为 $(K,b | F)$。

由 6.1.3 可知，若 $char F ne 2$，写作 $K tilde.eq_F F[x]/(x^2-a)$ 后，可得
$(K,b | F) tilde.eq_F (a,b | F)$，
这是一个 $F$ 上的四元数代数。关键在于，特征为 2 时无法配方，因此这一更一般的记号给出了一个与特征无关的四元数代数定义。使用这个符号时，我们打破了标准生成元 $i,j$ 之间的对称性，但除此之外，定义并无变化。

== 6.2　四元数代数

本章余下部分中，我们均假设 $char F=2$。（我们偶尔会提醒读者这一假设，但它在本章始终成立。）

#defn("6.2.1")[若存在 $B$ 的一组 $F$-基 $1,i,j,k$，使得
$i^2+i=a, quad j^2=b, quad k=i j=j(i+1)$
其中 $a in F$ 且 $b in F^times$，则称 $F$-代数 $B$（$char F=2$）为四元数代数。]

与 $char F ne 2$ 时一样，我们发现四元数代数 $B$ 的乘法表由规则（6.2.2）决定，例如
$j k=j(i j)=(i j+j)j=b i+b=k j+b$。

我们将以 $1,i,j,i j$ 为基、满足乘法规则（6.2.2）的 $F$-代数记为 $(a,b | F)$ 或 $[a,b | F)$。代数 $[a,b | F)$ 关于 $a,b$ 并不对称（这也解释了记号的选择），但它仍然关于域 $F$ 具有函子性。

若令 $K=F[i] tilde.eq_F F[x]/(x^2+x+a)$，则
$[a,b | F) tilde.eq_F (K,b | F)$，
因此我们的记号扩展了第 6.1 节中的记号。

#ex("6.2.3")[系数在 $F$ 中的 $2 times 2$ 矩阵环 $M_2(F)$ 仍是一个 $F$ 上的四元数代数，其同构为
$[1,1 | F) tilde.eq M_2(F)$，
其中
$i mapsto mat(0, 1; 1, 1), quad j mapsto mat(0, 1; 1, 0)$。]

#lem("6.2.4")[$F$-代数 $B$ 是四元数代数，当且仅当存在 $F$-代数生成元 $i,j in B$ 满足
$i^2+i=a, quad j^2=b, quad i j=j(i+1)$。]

*证明.* 证明方法与引理 2.2.5 相同。□

*6.2.6.* 设 $B=[a,b | F)$ 是一个 $F$ 上的四元数代数。那么 $B$ 有一个（唯一的）标准对合 $overline(" "): B arrow.r B$，由
$alpha=t+xi+y j+z i j mapsto overline(alpha)=x+alpha=(t+x)+xi+y j+z i j$
给出，因为
#eqn("6.2.7")[$alpha overline(alpha)=(t+xi+y j+z i j)((t+x)+xi+y j+z i j)
=t^2+t x+a x^2+b y^2+b y z+a b z^2 in F$]
因此，$B$ 上有约化迹和约化范数，定义与第 3 章相同。

现在我们陈述特征为 2 时定理 3.5.1 的一个版本；证明类似，留作习题。

#thm("6.2.8")[设 $B$ 是一个带有非恒等标准对合的除 $F$-代数。那么，$B$ 要么是 $F$ 的可分二次域扩张，要么是 $F$ 上的四元数代数。]

*证明.* 习题 6.9。（此定理也可由定理 6.4.1 推出。）□

== 6.3　∗二次型

现在转向 $char F=2$ 时 $F$ 上二次型的理论。第 4.2 节中的基本定义仍然适用。关于特征为 2 的二次型，可参见 Grove [Grov2002, 第 12–14 章]；Elman–Karpenko–Merkurjev 的著作 [EKM2008, 第 I–II 章] 讨论了所有特征下的双线性型和二次型。

设 $Q: V arrow.r F$ 是一个二次型，$dim_F V=n<infinity$，其对应的双线性型为 $T$。那么对所有 $x in V$，都有 $T(x,x)=2Q(x)=0$，因此无法从对称（等价地，交错）双线性型恢复二次型。

*6.3.1.* 我们先定义判别式。当 $n$ 为偶数时，直接定义
$op("disc")(Q)=det(T) in F/(F^times)^2$；
这与定义 4.3.3 等价（当 $char F ne 2$ 时），其中因子 $2$ 的平方已被吸收。

当 $n$ 为奇数时，对称矩阵 $T$ 的行列式恒为 $0$（习题 6.8）；我们需要将它“除以 2”。因此，我们改为使用一般二次型，具体如下。考虑二次型
#eqn("6.3.2")[$Q_"univ"(x_1, dots, x_n):=sum_(1 le i le j le n) a_(i j)x_i x_j
=a_(11)x_1^2+a_(12)x_1x_2+dots+a_(n n)x_n^2$]
其定义在域 $F_"univ":=bb(Q)(a_(i j))_(i,j=1,dots,n)$ 上（现在的特征为零！），其中 $a_(i j)$ 是超越元。我们计算它的泛行列式
#eqn("6.3.3")[$det([T_"univ"])=det(mat(2a_(11), a_(12), dots, a_(1n); a_(12), 2a_(22), dots, a_(2n); dots, dots, dots, dots; a_(1n), a_(2n), dots, 2a_(n n))) in 2bb(Z)[a_(i j)]_(i,j)$]
将其视为一个具有整数系数的多项式。我们断言这些系数全为偶数：事实上，将其模 2 约化并在 $bb(F)_2(a_(i j))_(i,j)$ 上计算行列式时，注意到奇数阶交错矩阵的行列式为零（在任意域上均如此）。因此，我们可以令
#eqn("6.3.4")[$delta(a_(11),dots,a_(n n)):=det(T_"univ")/2 in bb(Z)[a_(i j)]_(i,j)$]
作为泛（半）判别式。随后通过特化定义
$op("disc")(Q):=delta(Q(e_1),T(e_1,e_2),dots,Q(e_n)) in F/(F^times)^2$。
重复 4.3.2 中的论证，若 $t_(i j) in F$ 且 $e'_i:=sum_j t_(i j)e_j$，则
$delta(Q(e'_1),T(e'_1,e'_2),dots,Q(e'_n))
=delta(Q(e_1),T(e_1,e_2),dots,Q(e_n)) det(t_(i j))^2$
（可在一般情形下验证！），故 $op("disc")(Q)$ 定义良好。此外，当 $char F ne 2$ 时，此定义与定义 4.3.3 一致。

#ex("6.3.5")[例如，对 $a in F$，有 $op("disc")(chevron.l a chevron.r)=a$；若
$Q(x,y,z)=a x^2+b y^2+c z^2+u y z+v x z+w x y$
其中 $a,b,c,u,v,w in F$，则在任意特征下都有
$op("disc")(Q)=4a b c+u v w-a u^2-b v^2-c w^2$。]

#defn("6.3.6")[若 $op("disc")(Q) ne 0$，则称 $Q$ 非退化。]

接下来，尽管并非每个 $F$ 上的二次型都能对角化，我们还会用到另一种形式：对 $a,b in F$，记 $[a,b]$ 为 $F^2$ 上的二次型
$a x^2+a x y+b y^2$。

#lem("6.3.7")[存在 $V$ 的一组基，使得
#eqn("6.3.8")[$Q tilde.eq [a_1,b_1] o p p l u s dots.h.c [a_m,b_m] o p p l u s chevron.l c_1, dots, c_r chevron.r$],]
其中 $a_i,b_i,c_j in F$。

*证明.* 习题 6.11。□

若二次型 $Q$ 在某组基下表示为式 (6.3.8)，则称 $Q$ 是规范化的。

#ex("6.3.9")[二次型 $Q(x,y,z)=x^2+y z+z^2$ 和 $Q(x,y,z)=x^2+y^2+z^2$ 在 $F_2$ 上是规范化的，而二次型 $Q(x,y,z)=x z+y z+z^2$ 不是。]

#ex("6.3.10")[对于式 (6.3.8) 中的规范化二次型，
$disc(Q)=disc([a_1,b_1] o p p l u s dots.h.c [a_m,b_m]) disc(chevron.l c_1,dots,c_r chevron.r)
=(a_1 dots a_m)^2 disc(chevron.l c_1,dots,c_r chevron.r).$

在 $F^times "/" F^(times 2)$ 中，
$disc(chevron.l c_1,dots,c_r chevron.r)=cases(0 & "if" r ge 2, c_1 & "if" r=1, 1 & "if" r=0).$

因此，$Q$ 非退化，当且仅当 $a_1 dots a_m c_1 dots c_r ne 0$ 且 $r le 1$。]

#ex("6.3.11")[设 $B=[a,b)_F$ 是一个四元数代数。则 $1,i,j,i j$ 是 $B$ 的一组规范化基，并且由式 (6.2.7)，
$nrd tilde.eq [1,a] o p p l u s [b,a b],$
所以 $disc(nrd)=b^2$，从而 $nrd$ 非退化。]

== 6.4　刻画四元数代数

现在我们来考察如何将四元数代数刻画为带有非退化标准对合的代数（重新审视主定理 4.4.1，但现在允许 $char F=2$）。

#thm("6.4.1")[设 $B$ 是一个 $F$-代数（其中 $char F=2$）。则 $B$ 有非退化标准对合，当且仅当以下情形之一成立：

(i) $B=F$；

(ii) $B=K$ 是一个可分二次 $F$-代数；或者

(iii) $B$ 是 $F$ 上的四元数代数。]

*证明.* 若 $B=F$，则标准对合是恒等映射；由于二次型 $nrd(x)=x^2$ 的约化（半）判别式为 $1$，故 $nrd$ 在 $F$ 上非退化。

若 $dim_F B=2$，则 $B=K$ 有唯一的标准对合（引理 3.4.2）。由 6.1.4 可知，该对合非退化，当且仅当 $K$ 可分。

现在假设 $dim_F B>2$。由于 $B$ 有非退化标准对合，存在元素 $i in B$ 使得 $T(i,1)=trd(i) ne 0$。由于 $trd(F)={0}$，有 $i in.not F$。将 $i$ 适当缩放，可设 $trd(i)=1$，于是 $i^2=i+a$，其中 $a in F$，且 $nrd|_(F+F i)=[1,a]$。（我们已经开始了引理 6.3.7 的证明；在这个特殊情形下，$1,i$ 是规范化基的一部分。）

由非退化性，存在 $j in {1,i}^perp$ 使得 $nrd(j)=b ne 0$。于是 $trd(j)=0$，所以 $j=overline(j)$ 且 $j^2=b in F^times$。此外，
$0=trd(i j)=i j+j i=i j+j(i+1),$
因此 $i j=j(i+1)$。于是 $i,j$ 生成一个 $F$-子代数 $A tilde.eq [a,b)_F$。

证明的结论与式 (4.4.3) 完全相同：若 $k in {1,i,j,i j}^perp$，则 $k(i j)=k(j i)$，这导致矛盾。□

#cor("6.4.2")[设 $B$ 是 $F$ 上的四元数代数，并设 $K subset.eq B$ 是一个交换可分 $F$-子代数。则 $dim_F K le 2$。此外，若 $K ne F$，则 $K^times$ 在 $B^times$ 中的中心化子仍为 $K^times$。]

接下来，我们用二次型的语言刻画特征为 $2$ 时四元数代数的同构类。

*6.4.3.* 设 $B$ 是 $F$ 上的四元数代数。我们再次定义
#eqn("6.4.4")[$B_0 := {alpha in B : trd(alpha)=0}={1}^perp.$]

但现在 $B_0=F o p p l u s F j o p p l u s F k$，并且在这组基下，
#eqn("6.4.5")[$nrd(x+y j+z i j)=x^2+b y^2+b y z+a b z^2,$]
因此 $nrd|_(B_0) tilde.eq chevron.l 1 chevron.r o p p l u s [b,a b]$。所以判别式为
#eqn("6.4.6")[$disc(nrd|_(B_0))=b^2=1 in F^times "/" F^(times 2).$]

#thm("6.4.7")[设 $F$ 是特征为 $2$ 的域。则函子 $B mapsto nrd|_(B_0)$ 给出以下范畴之间的等价：
$cases(
"F 上的四元数代数", "在 " F"-代数同构下",
"F 上判别式为 " 1 in F^times "/" F^(times 2) " 的三元二次型", "在等距变换下"
)$。]

*证明.* 我们按照定理 5.6.8 的证明进行论证，但令 $char F=2$。这里的论证更简单，因为所有符号问题都消失了，也不必追踪定向：由习题 6.12，存在唯一的 $zeta in Cl_f^1(Q) setminus F$ 满足 $zeta^2=1$。包含映射 $iota:B_0 to B$ 诱导一个满射 $F$-代数同态 $Cl_f^0(nrd|_(B_0)) to B$；由维数可知它是同构，这给出一个自然变换。反过来，映射 $m_zeta:V to B_0$，$v mapsto v zeta$，由式 (5.6.10) 也是等距变换，这给出另一个自然变换。

这里再给出第二个直接证明。由 6.4.3，二次型 $nrd|_(B_0)$ 的判别式为 $1$。为证明该函子本质满，设 $Q:V to F$ 是判别式为 $1 in F^times "/" F^(times 2)$ 的三元二次型。则对某些 $u,b,c in F$，
$Q tilde.eq chevron.l u chevron.r o p p l u s [b,c].$
有 $disc(Q)=u b^2=1 in F^(times 2)$，故 $b in F^times$ 且 $u in F^(times 2)$。将第一个变量缩放后，得到 $Q tilde.eq chevron.l 1 chevron.r o p p l u s [b,c]$。因此由 6.4.3，$Q$ 在等距意义下来自四元数代数 $[c b^(-1),b)_F$。

对于态射，我们按照命题 5.2.4 证明中的方法论证，但令 $char F=2$。一个方向上，$F$-代数同构 $B arrow.r B'$ 由标准对合的唯一性诱导出等距变换 $B_0 arrow.r (B')_0$。反过来，设 $f:B_0 to (B')_0$ 是等距变换。设 $B tilde.eq [a,b)_F$。将 $f$ 延拓为 $F$-线性映射 $B to B'$，并令
$f(i)=b^(-1)f(i j)f(j)$。

映射 $f$ 保持 $1$：由习题 6.15，$f$ 将 $F$ 映到 $F$，因为 $F=(B_0)^perp=((B')_0)^perp$；并且
$1=nrd(1)=nrd(f(1))=f(1)^2,$
所以 $f(1)=1$。我们有 $f(j)^2=nrd(f(j))=nrd(j)=b$；同理，由于 $j,i j in B_0$，有 $f(i j)^2=a b$。因此
$1=trd(i)=b^(-1)trd((i j)j)=b^(-1)T(i j,j)$
$=b^(-1)T(f(i j),f(j))=trd(b^(-1)f(i j)f(j))=trd(f(i)),$
并且类似地 $nrd(f(i))=nrd(i)=a$，所以 $f(i)^2+f(i)+a=0$。最后，
$f(i)f(j)=b^(-1)f(i j)f(j)^2=f(i j),$
并且
$f(j)f(i)=b^(-1)f(j)f(i j)f(j)$
$=b^(-1)f(j)(f(j)f(i j)+T(f(j),f(i j)))$
$=f(i j)+f(j)=(f(i)+1)f(j)=f(i)f(j),$
故 $f$ 是 $F$-代数同构。因此该函子是满且忠实的，从而给出范畴等价。□

#cor("6.4.8")[映射 $B mapsto Q=nrd|_(B_0) mapsto C=V(Q)$ 给出以下双射，并且这些双射关于 $F$ 是函子的：
$cases(
"F 上四元数代数的同构类", "arrow " "判别式为 " 1 in F^times "/" F^(times 2) " 的非退化三元二次型的等距类",
"F 上非退化三元二次型的等距类", "arrow " "F 上非退化三元二次型的相似类",
"F 上非退化三元二次型的相似类", "arrow " "F 上二次曲线的同构类"
)$。]

*证明.* 该双射的其余部分可按照推论 5.2.6 的证明得到。□

现在我们转而识别特征为 $2$ 时的矩阵环。

#defn("6.4.9")[二次型 $H:V to F$ 称为双曲平面，如果 $H tilde.eq [1,0]$。]

回忆一下，$[1,0]:F^2 to F$ 由二次型 $x^2+x y=x(x+y)$ 给出，显然它与二次型 $x y$ 等距。经过基变换后，定义 6.4.9 与定义 5.4.1 一致。

#lem("6.4.10")[$Q$ 非退化且迷向，当且仅当 $Q tilde.eq H o p p l u s Q'$，其中 $H$ 是一个双曲平面。]

*证明.* 重复引理 5.4.2 的证明。□

我们仍可像主定理 5.4.4 和定理 5.5.3 那样，通过考察约化范数这一二次型来刻画除四元数代数。

#thm("6.4.11")[设 $B=[a,b)_F$（其中 $char F=2$）。则以下条件等价：

(i) $B tilde.eq [1,1)_F tilde.eq M_2(F)$；

(ii) $B$ 不是除环；

(iii) 二次型 $nrd$ 迷向；

(iv) 二次型 $nrd|_(B_0)$ 迷向；

(v) 二元型 $[1,a]$ 表示 $b$；

(vi) $b in Nm_(K|F)(K^times)$，其中 $K=F[i]$；以及

(vii) 圆锥曲线 $C:=V(nrd|_(B_0)) subset.eq P^2$ 有一个 $F$-有理点。]

*证明.* 对于特征为 $2$ 的情形，只有条件 (v) 需要显著修改；参见习题 6.13。□

#lem("6.4.12")[设 $K sup F$ 是域的二次扩张。则 $K$ 是 $B$ 的分裂域，当且仅当存在一个单射 $F$-代数同态 $K to B$。]

*证明.* 若 $iota:K to B$ 且 $K=F(alpha)$，则 $1 otimes alpha-iota(alpha) otimes 1$ 是 $B otimes_F K$ 中的零因子，因为
#eqn("6.4.13")[$(1 otimes alpha-iota(alpha) otimes 1)(1 otimes alpha-iota(overline(alpha)) otimes 1)=0,$]
所以 $B otimes_F K tilde.eq M_2(K)$，且 $K$ 是一个分裂域。

反过来，设 $K=F(alpha)$ 且 $B otimes_F K tilde.eq M_2(K)$。若 $B tilde.eq M_2(F)$，我们可以取一个嵌入，将 $alpha$ 映到具有相同有理标准形的矩阵。因此设 $B=[a,b)_F$ 是一个除环。由定理 6.4.11(iv)（在 $K$ 上）和 6.4.3，存在 $x,y,z,u,v,w in F$，它们不全为零，并且
#eqn("6.4.14")[$(x+u alpha)^2+b(y+v alpha)^2+b(y+v alpha)(z+w alpha)+a b(z+w alpha)^2=0.$]

将其展开并改写为 $alpha$ 的幂次，得到

#eqn("6.4.15")[$(u^2 + b v^2 + b v w + a b w^2) alpha^2 + (v z + w y)b alpha + (x^2 + b y^2 + b y z + a b z^2) = 0$]

令 $beta := x + y j + z i j$，$gamma := u + v j + w i j$。则 $gamma in B^times$，因为若 $gamma = 0$，便有 $nrd(beta) = 0$，然而 $B$ 是除环。于是，式 (6.4.15) 可写为

$ nrd(gamma) alpha^2 + trd(beta gamma) alpha + nrd(beta) = 0 $

直接计算可得，元素

$ mu = beta gamma^(-1) = nrd(gamma)^(-1) beta overline(gamma) $

满足与式 (6.4.15) 相同的关于 $alpha$ 的方程，因此存在嵌入 $K arrow.r B$，由 $alpha mapsto mu$ 给出。 □

== 习题

在以下各题中，除非另有说明，均设 $F$ 为任意特征的域。

#exer("6.1")[回忆伽罗瓦理论中的本原元定理：若 $K supset.eq F$ 是有限次数可分域扩张，则存在 $alpha in K$ 使得 $K = F(alpha)$，因而 $K ≃ F[x]/(f(x))$，其中 $f(x) in F[x]$ 是 $alpha$ 的极小多项式。将此定理推广到代数：设 $B$ 是可分、交换的有限维 $F$-代数。证明存在某个 $f(x) in F[x]$ 使得 $B ≃ F[x]/(f(x))$。]

#exer("6.2")[▷ 设 $B$ 是 $F$ 上的四元数代数，且 $K subset B$ 是可分二次 $F$-代数。证明存在 $b in F^times$，使得 $B ≃ (K,b)_F$（如式 (6.1.5)）。]

#exer("6.3")[设 $F_"sep"$ 是 $F$ 的可分闭包，且 $B$ 是 $F$ 上的四元数代数。证明 $B tensor_F F_"sep" ≃ M_2(F_"sep")$。[更一般的情形见习题 7.24。]]

#exer("6.4")[▷ 设 $K$ 是可分二次 $F$-代数，且 $u,b in F^times$。证明
$ (K,b)_F ≃ (K,u b)_F $
当且仅当 $u in nrd(K^times) = Nm_(K|F)(K^times)$。]

#exer("6.5")[设 $B$ 是 $F$ 上的四元数代数，且 $K_0 supset.eq F$ 是二次域。证明存在一个与 $K_0$ 在 $F$ 上线性无交的可分扩张 $K supset.eq F$（即 $K tensor_F K_0$ 是整环），使得 $K$ 分裂 $B$。]

#exer("6.6")[设 $char F = 2$，且 $a in F$、$b in F^times$。
(a) 证明若 $a ne 0$，则 $ (a,b)_F ≃ (a,a b)_F 。$
(b) 证明若 $t in F$ 且 $u in F^times$，则
$ (a,b)_F ≃ (a + (t + t^2), b u^2)_F 。$]

#exer("6.7")[设 $char F = 2$，且 $B = (a,b)_F$ 是 $F$ 上的四元数代数。计算左正则表示 $lambda: B arrow.r End_K(B) ≃ M_2(K)$，其中 $K = F[i]$，如式 (2.3.8)。]

#exer("6.8")[▷ 设 $char F = 2$。令 $M in M_n(F)$ 为对称矩阵，其中 $n$ 为奇数，并假设 $M$ 的所有对角元均为零。证明 $det M = 0$。]

#exer("6.9")[▷ 设 $char F = 2$，且 $B$ 是带有标准对合的 $F$-除代数。证明：要么标准对合是恒等映射（因此 $B$ 可由习题 3.9 分类），要么 $B$ 满足定理 3.5.1 的结论，即 $B = K$ 是 $F$ 的可分二次域扩张，或 $B$ 是 $F$ 上的四元数代数。[提示：将关于 $i$ 的共轭替换为映射 $phi(x) = i x + xi$，并证明 $phi^2 = phi$。然后对角化，并按 $char F ne 2$ 的情形继续。]]

#exer("6.10")[▷ 设 $char F = 2$。证明非退化三元二次型 $Q: V arrow.r F$ 的偶克利福德代数 $Cl^0 Q$ 是 $F$ 上的四元数代数。]

#exer("6.11")[证明引理 6.3.7：每个 $char F = 2$ 的域 $F$ 上的二次型都有一组标准化基。]

#exer("6.12")[▷ 设 $char F = 2$，且 $Q: V arrow.r F$ 是 $F$ 上判别式为 $d in F^times/(F^times)^2$、维数 $dim_F V = n$ 为奇数的二次型。证明 $Z(Cl Q) ≃ F[x]/(x^2 - d)$，并且存在唯一的 $zeta in Z(Cl Q) sect Cl^1 Q$ 使得 $zeta^2 = 1$。]

#exer("6.13")[▷ 证明定理 6.4.11。]

#exer("6.14")[▷ 设 $Q := Q' perp Q''$ 是 $F$ 上两个非迷向二次型的正交和（$F$ 的特征任意）。证明 $Q$ 迷向，当且仅当存在 $c in F^times$，使得 $c$ 同时由 $Q'$ 和 $-Q''$ 表示。]

#exer("6.15")[▷ 设 $B$ 是 $F$ 上的四元数代数（$F$ 的特征任意）。证明 $F = (B^0)^perp$。]

#exer("6.16")[▷ 证明韦德伯恩小定理的以下特殊情形：偶数阶有限域上的四元数代数不是除环。[提示：见习题 3.16。]]
