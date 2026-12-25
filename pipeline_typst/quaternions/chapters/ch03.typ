#import "../style.typ": *


= 第3章　对合

本章定义四元数代数上的标准对合。借此，我们将除环四元数代数刻画为配备标准对合的非交换除环。

== 3.1　▷共轭

哈密顿四元数 $H$ 上定义的四元数共轭映射 (2.4.6)，自然源于 Hamilton 所定义的实部与纯部（虚部）的概念。当域 $F$ 的特征不为 $2$ 时，这个对合自然推广到域 $F$ 上的四元数代数 $B = (a, b divides F)$：我们定义
#eqn("3.2.10")[$
alpha = t + x i + y j + z i j arrow.r overline(alpha) = t - (x i + y j + z i j).
$]

展开相乘后，我们验证
$
alpha overline(alpha) = overline(alpha) alpha = t^2 - a x^2 - b y^2 + a b z^2 in F.
$

由于基元素 $i,j,k$ 反交换，交叉项恰好消去；这种计算总是令人着迷！

然而，这个定义似乎依赖于基，因此并非内蕴定义。究竟哪些性质刻画了它？它是唯一的吗？我们希望给出 $F$-代数 $B$ 上共轭 $B arrow.r B$ 的一个良好定义；我们将这样的映射称为标准对合。

我们所考虑的对合应具有基本的线性性质：它们是 $F$-线性的（且 $1 = 1$，所以在 $F$ 上恒等），并且作为 $F$-线性映射具有阶 $2$。对合还应当尊重 $B$ 上的乘法结构，但我们不应要求它是 $F$-代数同构：相反，正如逆映射（或转置映射）会颠倒乘法的顺序一样，我们要求对所有 $alpha in B$ 都有
$
overline(alpha beta) = overline(beta) overline(alpha).
$
最后，我们希望标准对合给出迹与范数（大小的一种度量）；也就是说，对所有 $alpha in B$，我们希望
$
alpha + overline(alpha) in F
$
且
$
alpha overline(alpha) = overline(alpha) alpha in F.
$
精确定义见定义 3.2.1，而这些定义性质是刚性的：如果代数 $B$ 具有标准对合，那么它必然唯一（推论 3.4.4）。

标准对合的存在意味着 $B$ 中每个元素都满足一个二次方程：直接代入可见，$alpha in B$ 是多项式
$
x^2 - t x + n in F[x]
$
的根，其中
$
t := alpha + overline(alpha)
$
且
$
n := alpha overline(alpha) = overline(alpha) alpha,
$
因为恒有
$
alpha^2 - (alpha + overline(alpha)) alpha + alpha overline(alpha) = 0.
$

因此，我们定义约化迹
$
trd: B arrow.r F, quad alpha mapsto alpha + overline(alpha)
$
以及约化范数
$
nrd: B arrow.r F, quad alpha mapsto alpha overline(alpha).
$
我们注意到，$trd$ 是 $F$-线性的，而 $nrd$ 在 $B^times$ 上是乘法的。

受此背景启发，如果 $B$ 中每个元素 $alpha in B$ 都满足 $F[x]$ 中的一个二次（首一）多项式，并且为避免平凡情形，$B not= F$（等价地，$B$ 中至少有一个元素不满足一次多项式），我们称 $B$ 的次数为 $2$。本节的最后结果是如下定理（见定理 3.5.1）。

#thm("3.1.1")[设 $B$ 是域 $F$ 上次数为 $2$ 的除 $F$-代数，且 $F$ 的特征不为 $2$。那么，要么 $B = K$ 是 $F$ 的一个二次域扩张，要么 $B$ 是 $F$ 上的除环四元数代数。]

因此，当 $F$ 的特征不为 $2$ 时，除环四元数代数可以刻画为具有标准对合的非交换除代数。

== 3.2　对合

在本章中，始终设 $B$ 为一个 $F$-代数。暂时允许 $F$ 具有任意特征。我们首先定义 $B$ 上的对合。

#defn("3.2.1")[对合 $overline((cdot)): B arrow.r B$ 是满足下列条件的 $F$-线性映射：

(i) $overline(1) = 1$；

(ii) 对所有 $alpha in B$，$overline(overline(alpha)) = alpha$；以及

(iii) 对所有 $alpha, beta in B$，$overline(alpha beta) = overline(beta) overline(alpha)$（该映射是一个反自同构）。]

*3.2.2.* 我们定义 $B$ 的逆代数为 $B^op = B$ 作为 $F$-向量空间，但乘法规定为
$
alpha dot.op beta = beta alpha
$
其中 $alpha, beta in B$。

于是，也可以等价地将对合定义为一个 $F$-代数同构
$
B arrow.r B^op
$
其底层的 $F$-线性映射的阶至多为 $2$。

#rem("3.2.3")[我们定义的对合在其他语境中称为第一类对合。第二类对合是指在限制于 $F$ 时非平凡作用的映射，因而不是 $F$-线性的；尽管这些对合在其他语境中很有意义，但它们不会出现在我们的讨论中（无论如何，也可以把这样的代数看作固定域上的代数）。]

#defn("3.2.4")[对合 $overline((cdot))$ 称为标准的，如果对所有 $alpha in B$ 都有 $alpha overline(alpha) in F$。]

#rem("3.2.5")[标准对合还有许多其他名称。之所以采用“标准”这一术语，是因为四元数代数上的共轭是这类对合的“标准”例子。其他作者将标准对合称为四元数代数上的主对合，但随后会遇到一些情形，其中“主”对合按我们的定义并不是标准的。标准对合在 $B$ 上也称为共轭，但这可能与 $B^times$ 中元素所作的共轭相混淆。我们将在推论 3.4.4 中看到，标准对合是唯一的，因此它也称为典范对合；然而，在其他情况下也可以典范地定义某些并非标准的对合（例如群环 $F[G]$ 上由 $g mapsto g^(-1)$ 诱导的映射）。]

*3.2.6.* 如果 $overline((cdot))$ 是标准对合，即对所有 $alpha in B$ 都有 $alpha overline(alpha) in F$，那么
$
(alpha + 1)(overline(alpha) + 1) = (alpha + 1)(overline(alpha) + 1) = alpha overline(alpha) + alpha + overline(alpha) + 1 in F
$
从而对所有 $alpha in B$ 也有
$
alpha + overline(alpha) in F;
$
进而还可推出
$
alpha overline(alpha) = overline(alpha) alpha,
$
因为
$
(alpha + overline(alpha)) alpha = alpha (alpha + overline(alpha)).
$

#ex("3.2.7")[恒等映射是 $B = F$ 作为 $F$-代数时的一个标准对合。$RR$-代数 $CC$ 具有一个标准对合，即复共轭。]

#ex("3.2.8")[伴随矩阵映射
$
A = mat(a, b; c, d) mapsto A^dagger = mat(d, -b; -c, a)
$
是 $M_2(F)$ 上的标准对合，因为
$
A A^dagger = A^dagger A = a d - b c = det A in F.
$

矩阵转置是 $M_n(F)$ 上的一个对合，但它是标准对合当且仅当 $n = 1$。]

*3.2.9.* 假设 $F$ 的特征不为 $2$，并令 $B = (a, b divides F)$。则映射
$
B arrow.r B, quad
alpha = t + x i + y j + z i j mapsto overline(alpha) = t - x i - y j - z i j
$
在 $B$ 上定义了一个标准对合，并且
$
overline(alpha) = 2 t - alpha.
$
该映射是 $F$-线性的，且 $overline(1) = 1$、$overline(overline(alpha)) = alpha$，所以性质 (i) 和 (ii) 成立。由 $F$-线性，只需在一组基上检验性质 (iii)（习题 3.1）；例如，我们验证
$
overline(i j) = overline(i) overline(j) = (-i)(-j) = i j = j i = overline((-j)(-i)) = overline(j) overline(i)
$
（见习题 3.3）。最后，由于
$
(t + x i + y j + z i j)(t - x i - y j - z i j) = t^2 - a x^2 - b y^2 + a b z^2 in F
$
该对合是标准的。

#rem("3.2.11")[带对合的代数在分析中发挥着重要作用，尤其是带对合的 Banach 代数和 $C^*$-代数（通常为无限维）。一个很好的参考文献是 Dixmier 的著作 [Dix77]（或者更具入门性的 Conway 著作 [Con2012]）。]

== 3.3　约化迹与约化范数

设 $overline((cdot)): B arrow.r B$ 是 $B$ 上的一个标准对合。我们定义 $B$ 上的约化迹为
#eqn("3.3.1")[$
trd: B arrow.r F
$
$
alpha mapsto alpha + overline(alpha)
$]
类似地，定义约化范数为
#eqn("3.3.2")[$
nrd: B arrow.r F
$
$
alpha mapsto alpha overline(alpha).
$]

#ex("3.3.3")[对于 $B = M_2(F)$，赋予其例 3.2.8 中所述的、作为标准对合的伴随矩阵映射，约化迹就是通常的矩阵迹，而约化范数就是行列式。]

*3.3.4.* 约化迹 $trd$ 是一个 $F$-线性映射，因为标准对合具有这一性质：
#eqn("3.3.5")[$
trd(alpha + beta)
= overline(alpha + beta) + (alpha + beta)
= (overline(alpha) + alpha) + (overline(beta) + beta)
= trd(alpha) + trd(beta)
$]
其中 $alpha, beta in B$。约化范数 $nrd$ 是乘法的，因为
$
nrd(alpha beta)
= (alpha beta) overline((alpha beta))
= alpha beta overline(beta) overline(alpha)
= alpha nrd(beta) overline(alpha)
= nrd(alpha) nrd(beta)
$
对所有 $alpha, beta in B$ 都成立。

记
$
B_0 := { alpha in B : trd(alpha) = 0 }
$
$
B_1 := { alpha in B^times : nrd(alpha) = 1 }
$
分别表示约化迹为 $0$ 的元素所成的 $F$-子空间 $B_0 subset.eq B$，以及约化范数为 $1$ 的元素所成的子群 $B_1 subset.eq B^times$。

我们注意到，由乘法性，$B_1 n o r m a l B^times$ 是正规子群；事实上，我们有群的正合序列
$
1 arrow.r B_1 arrow.r B^times arrow.r F^times
$
其中最后一个映射为 $nrd$（注意约化范数映射不一定是满射）。

#lem("3.3.6")[如果 $B$ 不是零环，那么 $alpha in B$ 是一个单位元（具有双边逆元）当且仅当 $nrd(alpha) ne 0$。]

*证明.* 习题 3.5。□

#lem("3.3.7")[对所有 $alpha, beta in B$，都有 $trd(beta alpha) = trd(alpha beta)$。]

*证明.* 有
$
op("trd")(alpha beta)
= op("trd")(alpha(op("trd")(beta)-beta))
= op("trd")(alpha) op("trd")(beta)-op("trd")(alpha beta),
$
因此
$
op("trd")(alpha beta)
= op("trd")(alpha) op("trd")(beta)-op("trd")(beta alpha),
$
从而 $op("trd")(alpha beta)=op("trd")(beta alpha)$。□

#rem("3.3.8")[映射 $op("trd")$ 和 $op("nrd")$ 被称为约化的，原因如下。

设 $A$ 是有限维 $F$-代数，并考虑左正则表示 $lambda:A arrow.r op("End")_F(A)$，它由 $A$ 中的左乘法给出（参见命题 2.3.1，不过这里底域为 $F$）。于是有一个（左）迹映射 $op("Tr"):A arrow.r F$ 和一个（左）范数映射 $op("Nm"):A arrow.r F$，分别将 $alpha in A$ 映到端同态 $lambda_alpha in op("End")_F(A)$ 的迹和行列式。

当 $A=op("M")_2(F)$ 时，直接计算（习题 3.13）可知
$
op("Tr")(alpha)=2 op("trd")(alpha)=2 op("tr")(alpha)
$
（分别为代数迹、约化迹和矩阵迹；左与右并无区别），并且对所有 $alpha in A$，
$
op("Nm")(alpha)=op("nrd")(alpha)^2=op("det")(alpha)^2,
$
因此得名“约化”。（预先借用第 7 章的术语，这一计算可以简洁地概括为：作为左 $A$-模，$A$ 是两个简单 $A$-模的直和——它们作用于矩阵的列上——而约化迹与约化范数表示这一作用的“一半”。）]

*3.3.9.* 由于恒等式
#eqn("3.3.10")[$alpha^2-(alpha+overline(alpha))alpha+alpha overline(alpha)=0$]
恒成立，我们看到 $alpha in B$ 是多项式
#eqn("3.3.11")[$x^2-op("trd")(alpha)x+op("nrd")(alpha) in F[x]$]
的一个根。我们称它为 $alpha$ 的约化特征多项式。$alpha$ 满足其约化特征多项式这一事实，称为具有标准对合的代数的约化凯莱–哈密顿定理。当 $alpha in.not F$ 时，$alpha$ 的约化特征多项式就是它的最小多项式，因为若 $alpha$ 满足一个一次多项式，则 $alpha in F$。

== 3.4　唯一性与次数

#defn("3.4.1")[维数满足 $dim_F K=2$ 的 $F$-代数 $K$ 称为二次代数。]

#lem("3.4.2")[设 $K$ 是一个二次 $F$-代数。那么 $K$ 是交换的，并且有唯一的标准对合。]

*证明.* 取 $alpha in K s e t.minus F$。则 $K=F d i r e c t.sum F alpha=F[alpha]$，因此 $K$ 是交换的。于是存在唯一的 $t,n in F$，使得 $alpha^2=t alpha-n$，因为 $1,alpha$ 是 $K$ 的一组基。

若 $sigma:K arrow.r K$ 是任意标准对合，则由式 (3.3.10) 及唯一性可知 $t=alpha+overline(alpha)$ 且 $n=alpha overline(alpha)$，因此任意对合都必须满足 $overline(alpha)=t-alpha$。另一方面，满足 $overline(alpha)=t-alpha$ 的标准对合 $x mapsto overline(x):K arrow.r K$ 唯一；验证是直接的（见习题 3.2）。□

#ex("3.4.3")[二次代数上的约化迹与约化范数，恰好就是通常的代数迹与范数。若 $char F ne 2$，且 $K supset.eq F$ 是 $F$ 的二次域扩张，那么标准对合就是 $Gal(K | F)$ 中的非平凡元素。]

#cor("3.4.4")[若 $B$ 有标准对合，则该对合唯一。]

*证明.* 对任意 $alpha in B s e t.minus F$，由式 (3.3.10) 可知 $dim_F F[alpha]=2$，因此标准对合在 $F[alpha]$ 上的限制唯一。故 $B$ 上的标准对合本身唯一。□

我们已经看到，式 (3.3.10) 意味着若 $B$ 有标准对合，则每个 $alpha in B$ 都满足一个二次方程；这一点在上述证明中起了重要作用。为了进一步阐明这两个概念之间的关系，我们作如下定义。

#defn("3.4.5")[$B$ 的次数是满足下述条件的最小 $m in bb(Z)_(ge 0)$：每个元素 $alpha in B$ 都满足一个 $F[x]$ 中次数为 $m$ 的首一多项式 $f(x)$；若不存在这样的整数，则称 $B$ 的次数为 $infinity$。]

*3.4.6.* 若 $B$ 的维数有限，记 $n=dim_F B<infinity$，则 $B$ 中每个元素都满足次数至多为 $n$ 的多项式：若 $alpha in B$，则元素 $1,alpha,dots,alpha^n$ 在 $F$ 上线性相关。因此，每个有限维 $F$-代数都有一个定义良好的整数次数，且至多为 $n$。

#ex("3.4.7")[按照约定，我们将定义 3.4.5 理解为零环的次数为 $0$（因为 $1=0$，元素 $0$ 满足首一多项式 $0x$）——不管怎样！若 $B$ 的次数为 $1$，则 $B=F$。若 $B$ 有标准对合，则由式 (3.3.11) 可知，或者 $B=F$，或者 $B$ 的次数为 $2$。]

== 3.5　四元数代数

现在我们已经可以刻画 $char F ne 2$ 时次数为 $2$ 的除代数。（关于 $char F=2$ 的情形，见第 6 章。）

#thm("3.5.1")[设 $char F ne 2$，且 $B$ 是一个除 $F$-代数。那么 $B$ 的次数至多为 $2$，当且仅当下列情形之一成立：

(i) $B=F$；

(ii) $B=K$，其中 $K$ 是 $F$ 的二次域扩张；或

(iii) $B$ 是 $F$ 上的除四元数代数。]

*证明.* 由例 3.4.7，可设 $B ne F$ 且 $B$ 的次数为 $2$。

取 $i in B s e t.minus F$。则 $F[i]=K$ 是除环 $B$ 的一个（交换）二次 $F$-子代数，故 $K=F(i)$ 是一个域。若 $K=B$，则结论成立。配方（因为 $char F ne 2$），可设 $i^2=a in F^times$。

令 $phi:B arrow.r B$ 为由 $i$ 的共轭作用给出的映射，即 $phi(alpha)=i^(-1)alpha i$。将 $B$ 看作左 $K$-向量空间，则 $phi$ 是一个 $K$-线性端同态，且 $phi^2$ 是 $B$ 上的恒等映射。因此 $phi$ 可对角化，我们可以将 $B$ 分解为 $phi$ 的特征空间直和 $B^+ d i r e c t.sum B^-$；具体来说，总可以写成
$
alpha=frac(alpha+phi(alpha),2)+frac(alpha-phi(alpha),2) in B^+ d i r e c t.sum B^-.
$

现在证明 $dim_K B^+=1$。取 $alpha in B^+$。则 $L=F(alpha,i)$ 是一个域。由于 $char F ne 2$，且 $L$ 是 $F$ 的二次扩张的合成域，原始元定理蕴含 $L=F(beta)$，其中某个 $beta in L$。但根据假设，$beta$ 满足一个二次方程，故 $dim_F L=2$，从而 $L=K$。（这个结论的另一种直接证明见习题 3.10。）

若 $B=B^+=K$，则结论成立。于是设 $B^- ne {0}$。我们将证明 $dim_K B^-=1$。若 $0 ne j in B^-$，则 $i^(-1)j i=-j$，所以 $i=-j^(-1)i j$，因此 $B^-$ 中所有元素都将 $i$ 共轭为 $-i$。于是，若 $0 ne j_1,j_2 in B^-$，则 $j_1 j_2$ 与 $i$ 交换，且 $j_1 j_2 in B^+=K$。因此 $B^-$ 中任意两个非零元素互为 $K$-倍数。

最后，取 $j in B^- s e t.minus {0}$；则 $B=B^+ d i r e c t.sum B^-=K d i r e c t.sum K j$，所以 $B$ 的 $F$-基为 $1,i,j,i j$，且 $j i=-i j$。断言 $op("trd")(j)=0$：事实上，$j$ 和 $i^(-1)j i=-j$ 满足同一个二次约化特征（或最小）多项式，故 $op("trd")(j)=op("trd")(-j)=-op("trd")(j)$，从而 $op("trd")(j)=0$。因此 $j^2=b in F^times$，按定义，$B$ 是一个四元数代数。□

#rem("3.5.2")[定理 3.5.1 中我们无需假设 $B$ 是有限维的；不知何故，这其实是一个结论：每个次数至多为 $2$ 的 $F$ 上除代数（其中 $char F ne 2$）都是有限维的。

$F$ 上存在维数任意（有限或无限）的次数为 $2$ 的代数：见习题 3.15。此外，布尔环（见习题 3.12）作为 $bb(F)_2$-代数的次数为 $2$，而 $bb(F)_2$ 上存在维数任意的此类环。当然，这些代数与除环相去甚远。]

#rem("3.5.3")[定理 3.5.1 的证明颇有历史渊源，van Praag [vPr2002] 对此作了讨论（并给出了若干证明）。平行的证明见 Lam [Lam2005, Theorem III.5.1]。Moore [Moore35, Theorem 14.4] 于 1915 年研究了斜域上的矩阵代数，尤其考察了对合的作用，并给出了该定理的一个初等证明（其中假设 $char F ne 2$）。Dieudonné [Die48, Die53] 给出了另一个依赖有限维除代数结构理论的证明。]

#cor("3.5.4")[设 $B$ 是一个除 $F$-代数，且 $char F ne 2$。那么 $B$ 的次数至多为 $2$，当且仅当 $B$ 有标准对合。]

*证明.* 在情形 (i)–(iii) 中，$B$ 都有标准对合；反过来，若 $B$ 有标准对合，则 $B$ 的次数至多为 $2$（例 3.4.7）。□

#rem("3.5.5")[推论 3.5.4 的结论在更一般的情形下仍成立，即使 $B$ 不一定是除环：设 $B$ 是一个 $F$-代数，且 $char F ne 2$。那么 $B$ 有标准对合，当且仅当 $B$ 的次数至多为 $2$ [Voi2011b]。但在特征 $2$ 时这一结论不再成立（习题 3.12）。]

#cor("3.5.6")[设 $B$ 是一个除 $F$-代数，且 $char F ne 2$。那么下列条件等价：

(i) $B$ 是一个四元数代数；

(ii) $B$ 非交换且次数为 $2$；以及

(iii) $B$ 是中心的且次数为 $2$。]

#defn("3.5.7")[$F$-代数 $B$ 称为代数的，若每个 $alpha in B$ 都在 $F$ 上代数（即 $alpha$ 满足一个系数属于 $F$ 的多项式）。]

若 $B$ 的次数有限（例如 $dim_F B=n<infinity$），则 $B$ 是代数的。

#cor("3.5.8", title: [弗罗贝尼乌斯])[$bb(R)$ 上的代数除代数 $B$ 必满足以下之一：$B=bb(R)$、$B tilde.eq bb(C)$，或 $B tilde.eq bb(H)$，其中同构均为 $bb(R)$-代数同构。]

*证明.* 若 $alpha in B s e t.minus bb(R)$，则 $bb(R)(alpha) tilde.eq bb(C)$，所以 $alpha$ 满足一个二次多项式。因此，若 $B ne bb(R)$，则 $B$ 的次数为 $2$，并且或者 $B tilde.eq bb(C)$，或者 $B$ 是 $bb(R)$ 上的除四元数代数；由习题 2.4(c)，后一种情形下 $B tilde.eq bb(H)$。□

#ex("3.5.9")[$bb(R)$ 上有许多无限维除代数。$bb(R)$ 的超越域扩张，例如函数域 $bb(R)(x)$ 或洛朗级数域 $bb(R)((x))$，都是 $bb(R)$ 上的无限维除代数。此外，两个（不交换）变量上的自由代数是某个除环 $B$（它的“非交换分式环”）的子环，且 $B$ 的中心为 $bb(R)$，在 $bb(R)$ 上的维数无限。]

#rem("3.5.10")[弗罗贝尼乌斯定理（推论 3.5.8）可以直接推广到类似 $bb(R)$ 的域 $F$，如下所述。若 $-1$ 不能在 $F$ 中表示为平方和，则称 $F$ 为形式实域；若 $F$ 是形式实域，且没有形式实的真代数扩张，则称 $F$ 为实闭域。实数域 $bb(R)$ 和全体实代数数构成的域都是实闭域。实闭域的特征为零、可全序，并且每个非负元素都有平方根；在 $F$ 中添入不可约多项式 $x^2+1$ 的一个根所得到的域是代数闭域。关于这些结论，见 Rajwade [Raj93, Chapter 15]。实闭域 $F$ 上的每个有限维除代数都是 $F$、$K=F(sqrt(-1))$ 或 $B=(-1,-1 | F)$。]

#rem("3.5.11")[维数为 $3$ 的代数处于二次扩张与四元数代数之间，也可以用类似的方式刻画。若 $B$ 是一个维数为 $3$ 的 $bb(R)$-代数，则或者 $B$ 是交换的，或者 $B$ 有标准对合，且同构于 $op("M")_2(bb(R))$ 中的上三角矩阵子环。对于交换整环 $R$ 上秩为 $3$ 的自由 $R$-代数，也有类似结论；见 Levin [Lev2013]。]

== 习题

在以下习题中，设 $F$ 为一个域。

#exer("3.1")[▷ 设 $B$ 为一个 $F$-代数，且 $overline((cdot)): B arrow.r B$ 为满足 $overline(1)=1$ 的 $F$-线性映射。证明：$overline((cdot))$ 是一个对合，当且仅当定义 3.2.1 中的 (ii)–(iii) 对 $B$ 的一组 $F$-向量空间基成立。]

#exer("3.2")[▷ 设 $K=F[alpha]$ 为一个二次 $F$-代数，满足 $alpha^2=t alpha-n$，其中 $t,n in F$ 唯一确定。证明：线性延拓后，存在唯一的标准对合 $overline((cdot)):K arrow.r K$ 满足 $overline(alpha)=t-alpha$，并证明对所有 $x+y alpha in F[alpha]$，有
$ trd(x+y alpha)=2x+t y $
以及
$ nrd(x+y alpha)=x^2+t x y+n y^2 。$]

#exer("3.3")[▷ 验证例 3.2.9 中的映射是一个标准对合。]

#exer("3.4")[确定 $K=F times F$ 上的标准对合，其中 $F arrow.r K$ 由对角映射给出。]

#exer("3.5")[▷ 设 $B$ 为带有标准对合的 $F$-代数。证明：$0 ne alpha in B$ 是左零因子，当且仅当 $alpha$ 是右零因子，当且仅当 $nrd(alpha)=0$。特别地，若 $B$ 不是零环，则 $alpha in B$ 可逆（左右可逆），当且仅当 $nrd(alpha) ne 0$。]

#exer("3.6")[设 $char F ne 2$，令 $B$ 为 $F$ 上的除四元数代数，并设 $K_1,K_2 subset.eq B$ 为满足 $K_1 c a p K_2=F$ 的子域。证明由 $K_1$ 和 $K_2$ 生成的 $B$ 的 $F$-子代数等于 $B$。由此推出：若 $1,alpha,beta in B$ 在 $F$ 上线性无关，则 $1,alpha,beta,alpha beta$ 是 $B$ 的一组 $F$-基。[提示：使用对合。]作为反例，证明这些结论对 $B=Mat_2(F)$ 未必成立。]

#exer("3.7")[证明 $B=Mat_n(F)$ 有标准对合，当且仅当 $n le 2$。]

#exer("3.8")[设 $G$ 为有限群。证明由 $g mapsto g^(-1)$（$g in G$）诱导的 $F$-线性映射是群环 $F[G]=sum_(g in G) F g$ 上的一个对合。确定该映射成为标准对合的充要条件。]

#exer("3.9")[设 $B$ 为带有标准对合 $overline((cdot)):B arrow.r B$ 的 $F$-代数。本题考察 $overline((cdot))$ 何时为恒等映射。
(a) 证明：若 $char F ne 2$，则 $x in B$ 满足 $overline(x)=x$，当且仅当 $x in F$。
(b) 假设 $dim_F B<infinity$。证明：恒等映射是 $B$ 上的标准对合，当且仅当 (i) $B=F$，或 (ii) $char F=2$ 且 $B$ 是交换环
$F[x_1, dots, x_n]/(x_1^2-a_1, dots, x_n^2-a_n)$
的一个商，其中 $a_i in F$。]

#exer("3.10")[设 $K supset.eq F$ 为一个域，并且按定义 3.4.5 的意义，$K$ 作为 $F$-代数的次数为 $m$。假设 $char F divides.not m$。证明 $[K:F]=m$，即 $K$ 在通常意义下的次数为 $m$。（若 $char F divides m$，会发生什么？）]

#exer("3.11")[设 $B$ 为带有标准对合的 $F$-代数。假设 $phi:B arrow.r B$ 是一个 $F$-代数自同构。证明对 $alpha in B$，有 $phi(overline{alpha})=overline{phi(alpha)}$，从而
$trd(phi(alpha))=trd(alpha)$ 且 $nrd(phi(alpha))=nrd(alpha)$。[提示：考虑映射 $alpha mapsto phi^(-1)(overline{phi(alpha)})$。]]

#exer("3.12")[本题进一步探讨二次次数代数与带有标准对合的代数之间的关系（注 3.5.5）。
(a) 假设 $char F ne 2$，并令 $B$ 为有限维 $F$-代数。证明 $B$ 有标准对合，当且仅当 $deg_F B le 2$。
(b) 令 $F=F_2$，并设 $B$ 为布尔环，即满足对所有 $x in B$ 都有 $x^2=x$ 的环。（验证 $2=0$ 于 $B$，故 $B$ 是一个 $F_2$-代数。）证明：除非 $B=F_2$ 或 $B=F_2 times F_2$，否则 $B$ 没有标准对合；然而，任意布尔环的次数至多为 $2$。]

#exer("3.13")[▷ 令 $B=Mat_n(F)$，并考虑映射 $lambda:B arrow.r End_F(B)$，其中 $alpha mapsto lambda_alpha$ 由 $B$ 中的左乘法定义。证明对所有 $alpha in Mat_n(F)$，$lambda_alpha$ 的特征多项式是 $alpha$ 的通常特征多项式的 $n$ 次幂。由此在 $n=2$ 时推出 $tr(alpha)=2 trd(alpha)$ 且 $det(alpha)=nrd(alpha)^2$。]

#exer("3.14")[从与上一题略有不同的角度考虑：设 $B$ 为 $F$ 上的四元数代数。证明由 $alpha in B$ 左乘和右乘所得到的线性变换具有相同的特征多项式，且该特征多项式是约化特征多项式的平方。[提示：若直接计算过于繁琐，可考虑应用上一题，并使用 2.3.8 中的左正则表示。]]

#exer("3.15")[设 $V$ 为一个 $F$-向量空间，且 $t:V arrow.r F$ 为一个 $F$-线性映射。令 $B=F d i r e c t.sum V$，并对 $x,y in V$ 定义二元运算 $x dot y=t(x)y$。证明 $dot$ 在 $B$ 上诱导出一个乘法，并且映射 $x mapsto overline{x}=t(x)-x$（$x in V$）在 $B$ 上诱导出一个标准对合。[这样的代数称为例外代数 [GrLu2009, Voi2011b]。]由此推出：对任意维数 $n=dim_F B ge 3$，都存在一个带有标准对合的中心 $F$-代数 $B$。]

#exer("3.16")[▷ 本题仿照定理 3.5.1 的证明，证明奇数阶有限域上的四元数代数不是除环。这是韦德伯恩小定理（有限除环必为域）的一个特例。
反设 $B$ 是 $F=F_q$ 上的除四元数代数，其中 $q$ 为奇数。
(a) 取 $i in B setminus F$。证明 $B^times$ 中 $i$ 的中心化子
$C_(B^times)(i)={alpha in B^times: i alpha=alpha i}$
满足 $C_(B^times)(i)=F(i)^times$。
(b) 推出 $B^times$ 中任意非中心共轭类的阶为 $q^2+1$。
(c) 利用类方程
$ q^4-1=q-1+m(q^2+1) $
（其中 $m in Z$）导出矛盾。

[关于 $q$ 为偶数的情形，见习题 6.16；有兴趣的读者不妨直接证明 $F=F_2$ 时的韦德伯恩小定理。]]

#exer("3.17")[推导欧拉恒等式 (1.1.6)，即四个平方和的乘积仍是四个平方和，方法如下。令
$F=Q(x_1, dots, x_4,y_1, dots, y_4)$
为 $Q$ 上关于 $8$ 个变量的函数域，并考虑四元数代数 $(-1,-1 | F)$。证明（给出一个显式的通用公式）：若 $R$ 是任意交换环，且 $x,y in R$ 都是 $R$ 中四个平方数之和，则 $x y$ 也是 $R$ 中四个平方数之和。]

#exer("3.18")[假设 $char F ne 2$。对一个 $F$-代数 $B$，令
$ V(B)={alpha in B setminus F: alpha^2 in F} union {0}. $
设 $B$ 为一个除环。证明：$V(B)$ 是一个向量空间（对加法封闭），当且仅当 $B=F$，或 $B=K$ 是 $F$ 的二次域扩张，或 $B$ 是 $F$ 上的四元数代数。]

#exer("3.19")[设 $B$ 为一个 $F$-代数，且 $e_1,e_2,dots,e_n$ 是其一组 $F$-基。令 $overline((cdot)):B arrow.r B$ 为一个对合。证明：$overline((cdot))$ 是标准对合，当且仅当对所有 $i,j=1,dots,n$，
$e_i overline{e_i} in F$
且
$(e_i+e_j)overline{(e_i+e_j)} in F$。]

本章依据知识共享署名—非商业性使用 4.0 国际许可协议授权（http://creativecommons.org/licenses/by-nc/4.0/）。该协议允许在适当注明原作者和来源、提供知识共享许可协议链接并说明是否作出修改的前提下，以任何媒介或格式进行任何非商业性使用、分享、改编、传播和复制。

本章中的图像或其他第三方材料均包含在本章的知识共享许可协议中，除非材料的署名说明另有注明。如果某项材料不包含在本章的知识共享许可协议中，且您拟进行的使用既不受法律法规允许，也超出许可范围，则需要直接向版权所有者取得许可。
