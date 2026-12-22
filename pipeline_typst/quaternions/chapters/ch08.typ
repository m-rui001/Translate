#import "../style.typ": *


= 第8章　单代数与对合

本章进一步考察四元数代数、单代数与对合之间的联系。

== 8.1　布劳尔群与对合

$F$-代数 $B$ 上的一个对合诱导出一个同构 $B arrow.r B^"op"$；例如，四元数代数 $B$ 上的标准对合就给出了这样的同构。更一般地，若 $B_1,B_2$ 是四元数代数，则张量积 $B_1 tensor B_2$ 具有由各因子上的标准对合所给出的对合，从而给出同构
$B_1 tensor B_2 arrow.r (B_1 tensor B_2)^"op" tilde.eq B_1^"op" tensor B_2^"op"$——但这个对合不再是标准对合（习题 8.1）。代数 $B_1 tensor B_2$ 是 $F$ 上的中心单代数，称为双四元数代数。在某些情况下，我们有
#eqn("8.1.1")[$B_1 tensor_F B_2 tilde.eq M_2(B_3)$]
其中 $B_3$ 仍是一个四元数代数，而在另一些情况下则不然；我们遵循 Albert，从研究式 (8.1.1) 和双四元数代数开始本章的讨论。

为此，我们考察 $F$ 上中心单代数的同构类集合；这个集合在张量积下封闭。如果我们认为矩阵环“不会比它的基环更复杂”，那么在中心单代数上引入一种等价关系，将一个除环与其上任意秩的矩阵环视为等价，便是自然的。更精确地，若 $A,A'$ 是 $F$ 上的中心单代数，我们称 $A,A'$ 布劳尔等价，如果存在 $n,n' ge 1$ 使得
$M_n(A) tilde.eq M_(n')(A')$。
这样，式 (8.1.1) 写成
$B_1 tensor_F B_2 s i m B_3$。
布劳尔等价类 $[A]$ 在张量积下构成一个群，称为 $F$ 的布劳尔群 $Br(F)$，其单位元为 $[F]$，逆元为
$[A]^(-1)=[A^"op"]$。
四元数代数 $B$ 的类 $[B] in Br(F)$ 是一个 $2$-扭元，因此双四元数代数也是如此。事实上，根据 Merkurjev 的一个引人注目的定理，当
$char(F) ne 2$ 时，$Br(F)$ 中所有 $2$-扭元都由四元数代数的张量积表示（见第 8.3 节）。

最后，我们在第 3 章对合的兴趣始于 Hamilton 的一个观察：在 $H$ 中，一个非零元素与其对合元素的乘积是正实数（即其范数或平方长度）。随后我们证明，存在这样的对合，以本质性的方式刻画了四元数代数。然而，人们也许希望放宽这一设置，转而考察非零元素与其对合元素的乘积仅具有正迹的情形。这种对合称为正对合，并且自然地出现在代数几何中：Rosati 对合是阿贝尔簇的自同态代数上的一个正对合；由此可知，这个代数（在 $QQ$ 上）是半单的，而四元数代数再次显著地发挥作用（见第 8.4–8.5 节）。

== 8.2　双四元数代数

设 $F$ 是一个域。本节中的所有张量积都取在 $F$ 上。

*8.2.1.* 设 $B_1,B_2$ 是 $F$ 上的四元数代数。张量积 $B_1 tensor B_2$ 是 $F$ 上维数 $4^2=16$ 的中心单代数，称为双四元数代数。一个双四元数代数可以用不同方式写成两个四元数代数的张量积，因此这两个因子的序对并不是双四元数代数的内在结构。

根据 Wedderburn–Artin 定理（主定理 7.3.10），这个代数恰好有以下三种可能性之一：

- $B_1 tensor B_2$ 是除代数；
- $B_1 tensor B_2 tilde.eq M_2(B_3)$，其中 $B_3$ 是 $F$ 上的四元数除代数；或者
- $B_1 tensor B_2 tilde.eq M_4(F)$。

我们可以将后两种情形合并，只说 $B_1 tensor B_2 tilde.eq M_2(B_3)$，其中 $B_3$ 是 $F$ 上的四元数代数，因为作为 $F$-代数，
$M_2(M_2(F)) tilde.eq M_4(F)$。

#ex("8.2.2")[由习题 8.2，当 $char(F) ne 2$ 时，我们有
$((a,b_1)/(F)) tensor ((a,b_2)/(F)) tilde.eq M_2(B_3)$
其中
$B_3=((a,b_1 b_2)/(F))$。
特别地，
$((a,b)/(F)) tensor ((a,b)/(F)) tilde.eq M_4(F)$，
因为
$((a,b^2)/(F)) tilde.eq M_2(F)$。]

例 8.2.2 并非偶然，下面的命题说明了这一点。

#prop("8.2.3", title: [Albert])[以下命题等价：

(a) 存在一个包含 $F$ 的二次域扩张 $K$，使得 $K$ 能作为 $F$-代数嵌入 $B_1$ 和 $B_2$；

(b) $B_1$ 和 $B_2$ 具有一个公共二次分裂域；

(c) $B_1 tensor B_2$ 不是除代数。

]

*证明.* 等价性 $(a) arrow.l.r (b)$ 由引理 5.4.7 得出。

对于蕴含 $(a) arrow.r (c)$，对 $i=1,2$，令 $alpha_i in B_i$ 生成 $K$，于是
$alpha_i^2=t alpha_i-n$
其中 $t,n in F$。令
$beta := alpha_1 tensor 1 - 1 tensor alpha_2$。
那么
#eqn("8.2.4")[$beta (alpha_1 tensor 1 + 1 tensor alpha_2-t)
 = alpha_1^2 tensor 1 - 1 tensor alpha_2^2 - t beta$]
并且
$= (t alpha_1-n) tensor 1 - 1 tensor (t alpha_2-n)-t beta=0$。
因此 $beta$ 是零因子，故 $B_1 tensor B_2$ 不是除代数。

最后，我们证明 $(c) arrow.r (a)$。我们有嵌入
$B_1 arrow.r B_1 tensor B_2$, $alpha |arrow.r alpha tensor 1$
以及类似的 $B_2$ 的嵌入；$B_1$ 和 $B_2$ 在 $B_1 tensor B_2$ 中的像彼此交换。写作
$B_2=((K,b_2)/(F))$。
考虑
$(B_1)_K=B_1 tensor K subset B_1 tensor B_2$；
则 $(B_1)_K$ 是 $K$ 上的四元数代数（且
$dim_F((B_1)_K)=8$）。

如果 $(B_1)_K$ 不是除代数，那么 $K$ 分裂 $B_1$，并且 $K arrow.r B_1$，于是结论成立。因此设 $(B_1)_K$ 是除代数。于是
$B_1 tensor B_2=(B_1)_K+(B_1)_K j$
作为左 $(B_1)_K$-模是秩为 $2$ 的自由模。

由于
$B_1 tensor B_2 tilde.eq M_2(B_3)$
不是除代数，存在非零的 $epsilon in B_1 tensor B_2$ 使得 $epsilon^2=0$。不妨设
$epsilon=alpha_1 tensor z+j$
其中 $alpha_1 in B_1$ 且 $z in K$。于是
#eqn("8.2.5")[$0=epsilon^2=alpha_1^2 tensor z^2+(alpha_1 tensor z)j+(alpha_1 tensor z)j+b_2$]
由 $(B_1)_K$ 上的基 $1,j$，若 $z=t-z$ 且 $t in F$，则我们得到
$alpha_1 tensor z+alpha_1 tensor(t-z)=alpha_1 tensor t=0$。
因此 $t=0$，并且对某个 $c in F^times$ 有 $z^2=c$。于是由式 (8.2.5)，
$c alpha_1^2+b_2=0$，
所以
$alpha_1^2=-b_2/c$，
而 $B_1$ 包含二次域 $F(sqrt(-b_2 c))$。$B_2$ 也包含这个域，因为
$(z j)^2=-b_2 c$。

（另一种证明见 Jacobson [Jacn2009, Theorem 2.10.3]。）□

#rem("8.2.6")[根据命题 8.2.3，我们称 $F$ 上的两个四元数代数 $B_1,B_2$ 是相联的，如果它们包含一个公共二次域扩张 $K supset.eq F$。关于特征为 $2$ 时双四元数代数与相联性的进一步讨论（此时必须区别处理可分扩张与不可分扩张），见 Knus [Knu93]、Lam [Lam2002] 或 Sah [Sah72]。Garibaldi–Saltman [GS2010] 研究了 $char(F) ne 2$ 的域上的四元数代数的子域。

从现在起，我们假设 $char(F) ne 2$。（关于 $char(F)=2$ 的情形，见 Chapman–Dolphin–Laghbribi [CDL2015, §6]。）]

*8.2.7.* 受命题 8.2.3 的启发，我们用二次型的语言来考察由 $B_1$ 和 $B_2$ 表示的二次扩张（回顾引理 5.5.4）。令
$V={alpha_1 tensor 1-1 tensor alpha_2 in B_1 tensor B_2 : op("trd")(alpha_1)=op("trd")(alpha_2)}$。
那么 $dim_F V=6$，并且我们可以将 $V$ 识别为
$V=B_1^0 tensor 1-1 tensor B_2^0$。
分别作用于两个因子的约化范数，通过取差，在 $V$ 上定义一个二次型：明确地，若
$B_1=((a_1,b_1)/(F))$ 且 $B_2=((a_2,b_2)/(F))$，
则取 $B_1,B_2$ 的标准基，得到
$Q(B_1,B_2) tilde.eq chevron.l -a_1,-b_1,a_1 b_1 chevron.r backslash t r i a n g l e -chevron.l -a_2,-b_2,a_2 b_2 chevron.r$
以及
$Q(B_1,B_2) tilde.eq chevron.l -a_1,-b_1,a_1 b_1,a_2,b_2,-a_2 b_2 chevron.r$。
二次型
$Q(B_1,B_2):V arrow.r F$
称为双四元数代数 $B_1 tensor B_2$ 的 Albert 型。

我们将命题 8.2.3 补充如下。

#prop("8.2.8", title: [Albert])[设 $B_1 tensor B_2$ 是 $F$ 上的双四元数代数（其中 $char(F) ne 2$），其 Albert 型为 $Q(B_1,B_2)$。则以下命题等价：

(a) $B_1,B_2$ 具有一个公共二次分裂域；

(d) $Q(B_1,B_2)$ 是迷向的。

]

*证明.* 蕴含 $(b) arrow.r (d)$ 由构造 8.2.7 得出。为证明 $(d) arrow.r (b)$，不妨设 $B_1,B_2$ 是除代数；于是 $Q$ 的一个迷向向量对应于元素 $alpha_1 in B_1$ 与 $alpha_2 in B_2$，使得
$alpha_1^2=alpha_2^2=c in F^times$。
因此 $K=F(sqrt(c))$ 是一个公共二次分裂域。□

#rem("8.2.9")[Albert 的著作 [Alb39] 论代数，直到今天读来仍然很有价值。命题 8.2.3 的证明归功于他 [Alb72]。（“我很久以前发现了这个定理。它似乎一直受到人们的关注，因此我现在将其发表。”）Albert 运用命题 8.2.8 证明，在
$F=RR(x,y)$
上
$B_1=((-1,-1)/(F))$
且
$B_2=((x,y)/(F))$
的张量积 $B_1 tensor_F B_2$ 是除代数，方法是验证 Albert 型 $Q(B_1,B_2)$ 在 $F$ 上是非迷向的。更多细节见 Lam [Lam2005, Example VI.1]。对于本书所关注的域（局部域与整体域），双四元数代数永远不会是除代数——这一事实的证明依赖于这些域上四元数代数的分类结果，我们将在第二部分正式讨论这些结果。]

== 8.3　布劳尔群

为了更一般地研究四元数代数 $B_1,B_2,B_3$ 中满足
$B_1 tensor B_2 tilde.eq M_2(B_3)$
的情形，现在我们转向布劳尔群。

令 $C S A(F)$ 表示中心单 $F$-代数的同构类集合。$C S A(F)$ 上的张量积运算定义了一个交换二元运算。

== 8.3　布劳尔群

恒等元为 $F$，但逆元并不具备（出于维数的原因）。因此，我们在 $op("CSA")(F)$ 上定义等价关系 $s i m$：

#eqn("8.3.1")[$A s i m A' quad "if" quad M_(n')(A) tilde.eq M_n(A') quad "for some" quad n,n' ge 1$]

此时称 $A,A'$ 是布劳尔等价的。特别地，对所有 $A in op("CSA")(F)$，都有 $A s i m M_n(A)$，这正是我们在上文中所需要的。

#lem("8.3.2")[在等价关系 $s i m$ 下，中心单 $F$-代数的等价类集合在张量积运算下构成一个阿贝尔群，其恒等元为 $[F]$，且逆元为 $[A]^(-1) = [A^op]$。]

*证明.* 根据习题 8.5，运算是良定义的：若 $A,A' in op("CSA")(F)$ 且 $A' s i m A'' in op("CSA")(F)$，则 $A otimes A' s i m A otimes A''$。为了完成证明，我们需要说明逆元存在。引理 7.5.4 给出了这一点：若 $dim_F A = n$，且 $A^op$ 是 $A$ 的逆代数（3.2.2），则映射

$ A otimes_F A^op arrow.r op("End")_F(A) tilde.eq M_n(F) $

$ alpha otimes beta |arrow.r (mu |arrow.r alpha mu beta) $

是 $F$-代数同构，因此 $[A]^(-1) = [A^op]$ 给出了 $[A]$ 的逆元。$square$

因此我们作如下定义。

#defn("8.3.3")[域 $F$ 的布劳尔群是中心单 $F$-代数的布劳尔等价类集合 $Br(F)$，其中布劳尔等价关系由式 (8.3.1) 给出，群运算为张量积。]

*8.3.4.* 设 $B$ 是 $F$ 上的四元数代数。我们有 $B tilde.eq M_2(F)$ 当且仅当 $[B] = [F]$ 是恒等元。否则，$B$ 是除代数。于是标准对合给出一个 $F$-代数同构 $B arrow.r B^op$，从而在 $Br(F)$ 中有 $[B]^(-1) = [B]$，所以 $[B]$ 是一个二阶元素。由于 $Br(F)$ 是阿贝尔群，遂知双四元数代数，或者更一般地，四元数代数 $B_1 otimes dots otimes B_t$ 的张量积，也都是 $Br(F)$ 中阶数至多为 $2$ 的元素。

#thm("8.3.5", title: [默库杰夫])[假设 $char F ne 2$。则 $Br(F)[2]$ 由 $F$ 上的四元数代数生成；也就是说，每个带有对合的有限维中心除 $F$-代数都布劳尔等价于四元数代数的张量积。]

#rem("8.3.6")[更一般地，默库杰夫在 1981 年证明了 [Mer82]：带有对合的除代数布劳尔等价于四元数代数的张量积；更精确地说，若 $D$ 是带有（不一定是标准）对合的除 $F$-代数，则存在 $n in bb(Z)_(ge 1)$，使得 $M_n(D)$ 同构于四元数代数的张量积。他的定理更准确的表述是，自然映射 $K_2(F) arrow.r Br(F)[2]$ 是同构。（在这一领域需要稍加注意：例如，Amitsur–Rowen–Tignol [ART79] 构造了一个带有对合、次数为 $8$ 的除代数 $D$，它不是四元数代数的张量积，但 $M_2(D)$ 是四元数代数的张量积。）关于默库杰夫定理的初等证明，参见 Wadsworth [Wad86]。]

#rem("8.3.7")[正如四元数代数与二次曲线相对应（推论 5.5.2），且四元数代数分裂当且仅当相应的二次曲线具有有理点（定理 5.5.3），类似地，一个域的布劳尔群也具有几何解释（例如见 Serre [Ser79, §X.6]）：中心单代数对应于布劳尔–塞韦里簇——对每个次数 $n ge 1$，两者都由伽罗瓦上同调集合
$H^1("Gal"(F_"sep" | F),"PGL"_n)$
参数化。]

== 8.4　正对合

现在我们转而研究比标准对合更一般的带对合代数。在本节中始终设 $F subset.eq RR$ 是 $RR$ 的子域，且 $B$ 是有限维 $F$-代数。我们定义迹映射 $Tr : B arrow.r RR$ 为左乘的迹。

#defn("8.4.1")[对合 $s t a r : B arrow.r B$ 称为正的，如果对所有 $alpha in B setminus {0}$，都有 $Tr(alpha^* alpha) > 0$。]

由于映射 $(alpha,beta) |arrow.r Tr(alpha^* beta)$ 是双线性的，对合 $s t a r$ 在 $B$ 上为正，当且仅当对 $B$ 的某个基中的 $alpha$ 都有 $Tr(alpha^* alpha) > 0$；因此，当且仅当它延拓到 $B otimes_F RR$ 后仍为正。

#ex("8.4.2")[$RR$、$CC$ 和 $HH$ 上的标准对合——定义为 $alpha |arrow.r op("trd")(alpha) - alpha$——都是正对合。$RR times RR$ 上的标准对合不是正的，因为对 $alpha = (x_1,x_2) in RR times RR$，有 $Tr(alpha^* alpha) = 2x_1x_2$。$M_2(RR)$ 上的标准对合也不是正的，因为对 $alpha in M_2(RR)$，有 $Tr(alpha^* alpha) = 4 det(alpha)$。]

*8.4.3.* 设 $D$ 是 $RR$、$CC$ 或 $HH$ 中的一个，且 $B = M_n(D)$。$D$ 上的标准对合逐坐标延拓为 $B$ 上的对合。共轭转置（或者更恰当地说，标准对合转置）映射

$ s t a r : B arrow.r B $
$ alpha |arrow.r alpha^* = alpha^t $

也在 $B$ 上定义了一个对合，其中 $t$ 是转置映射。若 $alpha = (a_(i,j))_(i,j=1,dots,n)$，则

#eqn("8.4.4")[$Tr(alpha^* alpha) = n (dim_R D) sum_(i,j=1)^n a_(i,j) overline(a_(i,j)) > 0.$]

因此 $s t a r$ 是正的，而范数 $alpha |arrow.r Tr(alpha^* alpha)$ 是 $B$ 上弗罗贝尼乌斯范数的一个整数倍。

我们很快将看到，每个正对合都可以由 8.4.3 中的共轭转置导出。首先，我们将情形化归到 $B$ 是半单代数的情况。

#lem("8.4.5")[设 $B$ 具有正对合 $s t a r$。则 $B$ 是半单的。]

*证明.* 我们给出两个证明。首先，应用定理 7.9.4：由于迹配对是正定的，所以它是非退化的，从而 $B$ 立即是半单的。

对于第二个（更一般的）证明，令 $J = rad B$ 为 $B$ 的雅各布森根。由引理 7.4.2，$B$ 是半单的当且仅当 $rad B = {0}$；由引理 7.4.8，$J = rad B$ 是幂零的。为导出矛盾，假设 $J ne {0}$。于是存在 $n > 0$，使得 $J^n ne {0}$ 但 $J^(n+1) = {0}$。取 $epsilon in J$，使得 $epsilon^n ne 0$ 但 $epsilon^(n+1) = 0$。对合给出一个同构 $B arrow.r B^op$，它把极大左理想映到极大右理想，因此由推论 7.4.6 可得 $J^* = J$。于是 $epsilon^n epsilon^* = 0$，从而

$Tr(epsilon^n (epsilon^*)^n) = Tr(epsilon^n (epsilon^n)^*) = 0$，

这与 $s t a r$ 为正相矛盾。$square$

*8.4.6.* 假设 $B$ 是带有正对合 $s t a r$ 的半单代数，并设 $B_i$ 是 $B$ 的一个单因子。则 $s t a r$ 保持 $B_i$：事实上，若 $B_i^* = B_j ne B_i$，则 $B_j$ 是一个单因子且 $B_i B_j = 0$，因而
$Tr(B_i B_i^*) = Tr(B_i B_j) = {0}$，矛盾。

结合引理 8.4.5 与 8.4.6，我们看到，只需对单 $RR$-代数上的正对合进行分类。根据弗罗贝尼乌斯定理（推论 3.5.8），$RR$ 上的单代数同构于 $M_n(D)$，其中 $D = RR, CC, HH$，因此 8.4.3 适用。

#prop("8.4.7")[设 $B tilde.eq M_n(D)$ 是一个单 $RR$-代数，且 $s t a r$ 是 $B$ 上的共轭转置对合。令 $dagger : B arrow.r B$ 是 $B$ 上另一个正对合。则存在元素 $mu in B^times$，满足 $mu^* = mu$，使得对所有 $alpha in B$，

$alpha^dagger = mu^(-1) alpha^* mu$。]

*证明.* 首先假设 $B$ 在 $RR$ 上为中心代数。于是对合 $dagger$ 与 $s t a r$ 给出两个 $RR$-代数映射 $B arrow.r B^op$。由斯科伦–诺特定理（主定理 7.7.1），存在 $mu in B^times$，使得
$alpha^dagger = mu^(-1) alpha^* mu$。由于

#eqn("8.4.8")[$alpha = (alpha^dagger)^dagger = (mu^(-1) alpha^* mu)^dagger = mu^(-1)(mu^(-1) alpha^* mu)^*mu = (mu^(-1)mu^*) alpha (mu^(-1)mu^*)^(-1)$]

对所有 $alpha in B$ 都成立，所以 $mu^(-1)mu^* in Z(B) = RR$，从而 $mu^* = c mu$，其中 $c in RR$。但是

$mu = (mu^*)^* = (c mu^*)^* = c^2 mu$，

故 $c = plus.minus 1$。若 $c = -1$，则 $mu$ 是斜对称的，所以它的左上角元素为 $mu_(1,1) = 0$；但对于矩阵单位 $e_(1,1)$，有

#eqn("8.4.9")[$Tr(e_(1,1)e_(1,1)^dagger) = Tr(e_(1,1)mu^(-1)e_(1,1)^*mu) = Tr(mu^(-1)e_(1,1)mu e_(1,1)) = Tr(mu^(-1)mu_(1,1)) = 0,$]

矛盾。

当 $B$ 的中心 $Z(B) = CC$ 时，类似的论证仍然成立。对合在 $Z(B)$ 上的限制或者是恒等映射，或者是复共轭；对于共轭转置对合以及 $dagger$，都是后者：若 $z in Z(B)$，则
$Tr(z z^dagger) = n^2(z z^dagger) > 0$，
所以必有 $z^dagger = overline(z)$。于是映射 $alpha |arrow.r (alpha^*)^dagger$ 是一个 $CC$-线性自同构，再次可得存在 $mu in B^times$，使得
$alpha^dagger = mu^(-1)alpha^*mu$。同样地，有 $mu^* = z mu$，其中 $z in CC$；但现在
$mu = (mu^*)^* = overline(z)z mu$，
所以 $abs(z) = 1$。令 $w^2 = w / overline(w) = z$；于是
$(w mu)^* = overline(w)mu^* = overline(w)z mu = w mu$。
将 $mu$ 替换为 $w mu$，便可取 $z = 1$。$square$

#cor("8.4.10")[实除代数上的唯一正对合是标准对合。]

*证明.* 在 $n = 1$ 的情形应用命题 8.4.7，并注意到 $mu^* = mu = overline(mu)$，故 $mu in RR$。$square$

*8.4.11.* 设 $mu in B^times$ 且 $mu^* = mu$。则关于配对
$(alpha,beta) |arrow.r Tr(alpha^* beta)$，$mu$ 是自伴的：

$ (mu alpha,beta) = Tr((mu alpha)^* beta) = Tr(alpha^*mu^* beta) = Tr(alpha^*mu beta) = (alpha,mu beta). $

由谱定理，$mu$ 在 $B$ 上作为 $RR$-代数的左乘所给出的 $RR$-线性自同态，可通过一个对称矩阵对角化（其特征值为实数）。如果 $mu$ 的所有特征值都为正，我们称 $mu$（相对于 $s t a r$）是正定的。映射
$alpha |arrow.r Tr(alpha^*mu alpha)$
在 $B$ 上定义了一个二次型，而 $mu$ 正定当且仅当这个二次型正定。

#lem("8.4.12")[设 $mu^* = mu$。则对合 $alpha^dagger = mu^(-1)alpha^*mu$ 为正，当且仅当 $mu$ 或 $-mu$ 是正定的。]

*证明.* 将二次型 $alpha |arrow.r Tr(alpha^*mu alpha)$ 在归一化基 $e_1,dots,e_m$ 下对角化为 $chevron.l a_1,dots,a_m chevron.r$，并且不妨设 $a_i = plus.minus 1$。若所有 $a_i = -1$，则将 $mu$ 替换为 $-mu$ 不会改变对合，于是可以设它们全都为 $+1$。

假设 $mu$ 不是正定的，并且不妨设 $a_1 < 0$ 且 $a_2 > 0$，则

$Tr((e_1 + e_2)^*mu(e_1 + e_2)) = -1 + 1 = 0$，

矛盾。反过来，若 $mu$ 正定，则所有特征值都是 $+1$。令 $nu = sqrt(mu)$，使得 $nu^* = nu$，于是

#eqn("8.4.13")[$Tr(alpha^*mu^(-1)alpha mu)
= Tr(alpha^nu^(-2)alpha nu^2)
= Tr((nu alpha^nu^(-1))(nu^(-1)alpha nu))
= Tr((nu^(-1)alpha nu)^(nu^(-1)alpha nu)) > 0$]

对所有 $alpha in B$ 都成立，所以 $dagger$ 是正的。$square$

#ex("8.4.14")[若 $n = 1$ 且 $B = D$，则条件 $mu^* = mu$ 蕴含 $mu in RR$，而 $mu$ 正定的条件是 $mu > 0$；重新缩放不影响对合，所以可以取 $mu = 1$，于是 $D$ 上由 $s t a r$ 给出的正对合是唯一的。]

#ex("8.4.15")[令 $B = M_2(RR)$。则

$mu = mat(2a,b; b,2c)$

正定当且仅当 $a > 0$ 且 $b^2 - 4a c < 0$。结合命题 8.4.7 与引理 8.4.12，我们看到，$B$ 上所有正对合 $dagger$ 都由
$alpha^dagger = mu^(-1)alpha^*mu$
给出，其中 $mu$ 是正定的。

我们也可以将正对合与标准对合 $alpha^*$ 而不是转置联系起来；为此，只需找到 $j in B^times = "GL"_2(RR)$，使得
$alpha^* = j^(-1)alpha^t j$。
元素

$ j = mat(0,1; -1,0) $

正好满足要求，因为

#eqn("8.4.16")[$j^(-1) mat(a,c; b,d) j = mat(d,-b; -c,a).$]

又由于

$mat(0,1; -1,0) mat(2a,b; b,2c) = mat(b,2c; -2a,-b),$

我们得到所有正对合都形如
$alpha^dagger = mu^(-1)alpha mu$，
其中 $mu^2 in RR_(<0)$。]

#rem("8.4.17")[除了在端同态代数中的应用之外，Weil [Weil60] 还从更一般的角度给出了关于正对合的观点，将它们与经典群联系起来。关于实闭域上有限维代数的对合，参见 Munn [Mun2004] 的工作。]

== 8.5　阿贝尔簇的端同态代数

我们以一个较为深入的（可选）应用结束本章：我们将用带对合的代数刻画（简单）阿贝尔簇的端同态代数。我们借用第 43.4 节中的概念。简言之，维数为 $g$ 的复环面是形如 $A = V / Lambda$ 的复流形，其中 $g ge 0$，$Lambda subset.eq V equiv C^g$ 是一个格（离散子群），且 $Lambda equiv Z^(2g)$。复阿贝尔簇是某种复环面。若阿贝尔簇 $A$ 除了 ${0}$ 和 $A$ 之外没有其他阿贝尔子簇，则称 $A$ 是简单的。

$A$ 的一个端同态是一个 $C$-线性映射 $alpha: V arrow.r V$，满足 $alpha(Lambda) subset.eq Lambda$。令 $End(A)$ 表示 $A$ 的端同态环（$Z$-代数）。

#prop("8.5.1")[令 $A$ 为复阿贝尔簇。则
$B = End(A) tensor_Q Q$
是一个有限维的 $Q$-代数，并且具有一个正对合 $dagger: B arrow.r B$。]

*证明.* 代数 $B$ 忠实地作用在 $Lambda tensor_Z Q equiv Q^(2g)$ 上，因此同构于 $M_(2g)(Q)$ 的一个子代数，因而是有限维的 $Q$-代数。关于正性，参见命题 43.4.24（在 $A$ 为主极化的情形）。□

#rem("8.5.2")[对合 $dagger: B arrow.r B$ 称为 Rosati 对合（它取决于极化 $lambda: A arrow.r A^v e e$ 的选择，其中 $A^v e e$ 是对偶阿贝尔簇）。]

现在引理 8.4.5 与命题 8.5.1 蕴含，$B$ 作为 $Q$-代数是半单的，即
$B equiv product_(i=1)^r M_(n_i)(D_i),$
其中每个 $D_i subset.eq B$ 都是一个除代数。于是，$A$ 与如下乘积同源：
$A equiv A_1^(n_1) times dots times A_r^(n_r),$
其中 $n_1, dots, n_r > 0$，而 $A_1, dots, A_r$ 是 $A$ 中两两不同源的简单阿贝尔子簇，并且
$D_i = End(A_i) tensor_Z Q$。

因此，我们归约到 $A$ 为简单的情形，此时
$D := End(A) tensor_Q Q$
是一个除代数。令 $K := Z(D)$ 为 $D$ 的中心，并令
$K_0 := K^dagger = {a in K : a^dagger = a}$
为 $K$ 中对合 $dagger$ 作用为恒等的子域。

#lem("8.5.3")[$K_0$ 是一个全实数域，即每个嵌入 $K_0 arrow.r C$ 都经过 $R$；如果 $dagger$ 在 $K$ 上非平凡地作用，则 $K$ 是一个 CM 域，即 $K$ 是 $K_0$ 的全虚扩张。]

*证明.* 由命题 8.4.7，正对合 $dagger$ 在 $Z(D)$ 上限制为复共轭，因此对于任意嵌入 $K_0 arrow.r C$，其像都包含在 $R$ 中。出于同样的原因，$dagger$ 不可能在 $K$ 上非平凡地作用而同时存在一个嵌入 $K arrow.r R$。□

下面的 Albert 定理分类了 $D$ 的各种可能性。

#thm("8.5.4", title: [Albert])[令 $D$ 为一个带正对合 $dagger$ 的（有限维）$Q$-除代数，中心为 $K = Z(D)$。令 $K_0 := K^dagger$，并令 $n := [K_0:Q]$。则 $K_0$ 是全实数域，并且下列四种情形之一成立：

(I) $D = K = K_0$，且 $dagger$ 是恒等对合；

(II) $K = K_0$，且 $D$ 是 $K_0$ 上的四元数代数，满足
$D tensor_Q R equiv M_2(R)^n,$
并且存在 $mu in D^times$，使得 $mu^2 = d in K^times$ 是全负的，且对所有 $alpha in D$，
$alpha^dagger = mu^(-1) alpha mu$；

(III) $K = K_0$，且 $D$ 是 $K_0$ 上的四元数代数，满足
$D tensor_Q R equiv H^n,$
且 $dagger$ 是标准对合；

(IV) $K s u p e r s e t K_0$，并且
$D tensor_Q R equiv M_d(C)^n$
（其中 $d ge 1$），且 $dagger$ 在每个因子 $M_d(C)$ 上延拓为共轭转置 $s t a r$。]

*证明.* 我们已经汇集了证明此定理所需的许多工具，并且希望已经充分说明了它的表述——但遗憾的是，证明仍然超出了我们目前的能力：我们还需要一些关于数域上四元数代数的结果，而这些结果尚未掌握。证明见 Mumford [Mum70, Application I, §21] 或 Birkenhake–Lange [BL2004, §§5.3–5.5]。

为了尽可能地把几个结论联系起来，我们现在在 $K = K_0$ 的情形下给出一个证明梗概，供愿意翻到第 14 章的读者参考。在这种情形下，$D$ 是 $K = K_0$ 上的中心除代数，并且具有一个 $K_0$-线性对合，从而给出 $K_0$-代数的同构
$D arrow.r D^op.$
考察布劳尔群 $Br(K_0)$，我们得到
$[D] = [D^op] = [D]^(-1),$
所以 $[D] in Br(K_0)$ 的阶至多为 $2$。由类域论（见注 14.6.10），我们得到 $D = K_0$，或者 $D$ 是 $K_0$ 上的（除）四元数代数。

若 $D = K_0$，我们处于情形 (I)，所以设 $D$ 是 $K_0$ 上的四元数代数。我们有
$D tensor_Q R equiv product_(v mid infinity) D_v,$
这是 $n$ 个四元数代数 $D_v$ 的直积，其中 $v$ 遍历 $K_0$ 的实位。我们有 $D_v equiv M_2(R)$ 或 $D_v equiv H$，并且我们的正对合在每个 $D_v$ 上诱导出相应的正对合。

如果存在某个 $v$ 使得 $D_v equiv H$，那么由推论 8.4.10，$D_v$ 上的正对合是标准对合，因此 $D$ 上的对合也是标准对合；于是所有分量都必须满足 $D_v equiv H$，因为标准对合在 $M_2(R)$ 上不是正的——我们处于情形 (III)。否则，我们处于情形 (II)，其中命题 8.4.7 与例 8.4.15 刻画了正对合。□

== 习题

设 $F$ 为一个域。

#exer("8.1")[设 $B_1, B_2$ 为 $F$ 上的四元数代数，并在两种情形中都将标准对合记为共轭。令 $A := B_1 tensor_F B_2$。

(a) 证明映射
$sigma: A arrow.r A,$
由
$alpha_1 tensor alpha_2 mapsto overline(alpha_1) tensor overline(alpha_2)$
（其中 $alpha_1 in B_1$ 且 $alpha_2 in B_2$）定义，并延拓为 $A$ 上的一个对合，但它不是标准对合。
【提示：考虑和。】

(b) 假设 $char(F) ne 2$。将
$A = A^+ oplus A^-$
对角化为 $sigma$ 的 $+1$ 与 $-1$ 特征子空间。证明
$A^+ = F oplus (B_1^- tensor B_2^-),$
以及
$A^- = (B_1^- tensor F) oplus (F tensor B_2^-)$。]

#exer("8.2")[假设 $char(F) ne 2$，并令
$B_1 := (a, b_1)_F$
和
$B_2 := (a, b_2)_F$
为 $F$ 上的四元数代数。

(a) 令 $B_3$ 为 $B_1 tensor B_2$ 中由
$1,quad i_3 := i_1 tensor 1,quad j_3 := j_1 tensor j_2,quad k_3 := i_3 j_3 = i_1 j_1 tensor j_2$
的 $F$-线性张成。证明
$B_3 equiv (a, b_1 b_2)_F$
作为 $F$-代数同构。

(b) 类似地，令 $B_4$ 为由
$1,quad i_4 := 1 tensor j_2,quad j_4 := (i_1 tensor k_2)/a,quad k_4 := i_4 j_4$
的 $F$-线性张成。证明
$B_4 equiv (b_2, -b_2)_F equiv M_2(F)$。

(c) 证明
$B_1 tensor B_2 equiv B_3 tensor B_4 equiv M_2(B_3)$。
【提示：证明 $B_3$ 与 $B_4$ 是交换子代数，或者考虑由乘法给出的映射
$B_3 tensor B_4 arrow.r B_1 tensor B_2$。】

(d) 恢复对称性，并重复 (a)--(c)，找出代数
$B'_3 equiv B_3$ 和
$B'_4 equiv (b_1, -b_1)_F$，
使得
$B_1 tensor B_2 equiv B'_3 tensor B'_4 equiv M_2(B'_3)$。]

#exer("8.3")[假设 $char(F) ne 2$。证明
$B_1 tensor B_2 equiv M_4(F)$
当且仅当 Albert 型 $Q(B_1, B_2)$ 是全双曲的。]

#exer("8.4")[令 $G$ 为有限群。证明由 $g mapsto g^(-1)$（$g in G$）诱导的映射在 $R[G]$ 上定义了一个正对合。然后证明，将这个映射与逐坐标复共轭复合，在 $C[G]$（作为 $R$-代数）上定义了一个正对合。]

#exer("8.5")[证明，若 $s i m$ 是 $C S A(F)$ 上的等价关系 (8.3.1)，则 $s i m$ 与张量积相容，即若 $A, A' in C S A(F)$ 且 $A' s i m A'' in C S A(F)$，则
$A tensor A' s i m A tensor A''$。]

#exer("8.6")[证明布劳尔群 $Br(F)$ 中的每个类都包含唯一的除 $F$-代数（在同构意义下）。]

#exer("8.7")[证明，如果 $F$ 是可分闭域，则
$Br(F) = {1}$；
并且
$Br(R) equiv Z / 2 Z$
以及
$Br(F_q) = {1}$。]

#exer("8.8")[令 $B in C S A(F)$，并假设 $B$ 具有一个对合（不一定是标准对合）。证明 $[B]$ 在 $Br(F)$ 中的阶至多为 $2$。]

#exer("8.9")[令 $K s u p e r s e t.eq F$ 为域扩张。证明映射
$A mapsto A tensor_F K$
诱导出群同态
$Br(F) arrow.r Br(K)$。
由此推出：满足
$D tensor_F K equiv M_n(K)$（对某个 $n ge 1$）的中心除 $F$-代数 $D$ 的同构类构成 $Br(F)$ 的一个子群，称为相对布劳尔群 $Br(K | F)$。]

#exer("8.10")[在本题中，我们给出一个无限维中心单代数的例子，称为 Weyl 代数。

假设 $char(F) = 0$，令 $F[x]$ 为变量 $x$ 上的 $F$-系数多项式环。在巨大代数 $End_F(F[x])$ 中，有算子
$f(x) mapsto x f(x)$，
也记为 $x$，以及微分算子
$delta: F[x] arrow.r F[x]$。这两个算子由乘积法则联系起来：
$delta(x f(x)) - x delta(f(x)) = f(x)$。

因此，由 $delta, x$ 生成的 $End_F(F[x])$ 的子代数同构于如下由生成元与关系给出的代数：
$W := F chevron.l delta, x chevron.r slash chevron.l delta x - x delta - 1 chevron.r,$
即两个变量的“非交换多项式环” $F chevron.l delta, x chevron.r$ 除以由
$delta x - x delta - 1$
生成的双边理想。

(a) 证明 $W$ 中每个元素都能写成
$sum_(i=0)^n f_i(x) delta^i$，
其中对所有 $i$ 都有 $f_i(x) in F[x]$；也就是说，$W$ 具有由
$x^i delta^j$（$i, j ge 0$）组成的 $F$-基。

(b) 证明 $Z(W) = F$。

(c) 令 $I$ 为 $W$ 的一个双边理想。证明，若存在非零的
$f(x) in F[x] intersection I$，
则 $I = W$。类似地，证明若对某个 $n ge 0$ 有
$delta^n in I$，
则 $I = W$。

(d) 证明 $W$ 是单代数。【提示：用归纳法论证。】]

#exer("8.11")[令 $B$ 为有限维 $R$-代数，并带有正对合
$s t a r: B arrow.r B$。令
$P(B, s t a r) := {mu in B : mu^s t a r = mu and mu$ 对 $s t a r$ 是正定的 $}$。

(a) 证明 $B^times$ 通过
$beta dot mu := beta^s t a r mu beta$
作用在 $P(B, s t a r)$ 上。

(b) 证明 $P(B, s t a r)$ 是
${alpha in B : alpha^s t a r = alpha}$
中的凸开子集，而后者是 $B$ 的一个 $R$-向量子空间。

(c) 令 $psi: B arrow.r B$ 为一个 $R$-代数自同态或反自同态。证明对 $alpha in B$，定义
$alpha^dagger := psi^(-1)(psi(alpha)^s t a r)$
给出了一个正对合，并且 $psi$ 将 $P(B, dagger)$ 双射到 $P(B, psi)$。]

本章依据知识共享署名—非商业性使用 4.0 国际许可协议（http://creativecommons.org/licenses/by-nc/4.0/）授权。该协议允许任何非商业性使用、分享、改编、分发及以任何媒介或格式复制本章内容，前提是适当注明原作者和来源，提供知识共享许可协议的链接，并说明是否作过修改。

除非材料的署名说明中另有标示，本章中的图像或其他第三方材料均包含在本章的知识共享许可协议之内。若某项材料未包含在本章的知识共享许可协议之内，且你拟进行的使用不受法定法规允许，或超出了许可范围，则需要直接向版权所有者取得许可。
