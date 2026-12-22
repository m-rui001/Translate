#import "../style.typ": *


= 第24章　四元数序：第二次相遇

本章继续考察四元数序，并介绍一些更为高级的类型。

== 24.1　▷高级四元数序

设 $B$ 是判别式为 $D = disc B$ 的 $QQ$ 上四元数代数，且 $O subset.eq B$ 是一个序，其约化判别式为 $N = discrd(O)$。于是 $N = D M$，其中 $M in ZZ_(ge 1)$。

*24.1.1. Gorenstein 序与 Bass 序.* 虽然艾希勒序可能不再具有其所有理想都可逆的性质，但我们仍可要求其对偶是可逆的。回忆定义 15.6.15，序的余微分是格
$ codiff(O) = O^s h a r p $
它由迹配对在 $R$ 上的对偶得到。若 $codiff(O)$ 可逆，则称 $O$ 是 Gorenstein 的；等价地（推论 16.8.7），每个饱和的左或右分式 $O$-理想（即左或右序等于 $O$ 的格 $I subset.eq B$）都是可逆的。遗传序是 Gorenstein 的，因为对于遗传序，每个左或右分式 $O$-理想（不必饱和）都是可逆的。

Gorenstein 性质是局部性质，因为可逆性是局部的。艾希勒序是 Gorenstein 的，但也存在不是艾希勒序的 Gorenstein 序。一个序是 Gorenstein 的，当且仅当与它相关的三元二次型是本原的，即其系数的最大公因数为 $1$；等价地，其取值生成 $ZZ$。

若每个包含 $O$ 的超序 $O' supset.eq O$（包括 $O' = O$）都是 Gorenstein 的，则称 $O$ 是 Bass 序。Bass 序是 Gorenstein 的，但反之并不总成立。每个超序都是 Gorenstein 的这一事实，反映出 Bass 序具有良好的结构性质。最重要的是，一个 $ZZ_p$-序 $O$ 是 Bass 序，当且仅当它包含 $ZZ_p times ZZ_p$ 或某个二次扩张 $K supset.eq QQ_p$ 的整数环（这些序有时称为本原序；我们称其为基本序）。这个嵌入的子代数使得可以对该序进行显式计算，并在模形式的算术中有重要应用；我们将在本书最后一部分讨论这一主题。

总之，有如下严格蕴含链：
$ m a x i m a l arrow.r h e r e d i t a r y arrow.r E i c h l e r arrow.r B a s s arrow.r G o r e n s t e i n $ (24.1.2)

对于序 $O subset.eq B$，上述每个蕴含一般都是严格的。

给定一个序 $O$，定义其根理想化子为
$ O^n a t u r a l = O_L(rad O) = O_R(rad O) $。
我们有 $O subset.eq O^n a t u r a l$，并且等号成立当且仅当 $O$ 是遗传序。迭代这一构造，得到一个自然附属于 $O$ 的超序列：
$ O = O_0 subset O_1 = O^n a t u r a l subset dots subset O_s $ (24.1.3)
其中 $O_s$ 是遗传序。对序的更精细分类包括对链 (24.1.3) 进行显式分解。

还有最后一种序的分类方法，它很好地推广到非交换情形；这一方法归功于 Brzezinski。作为类比，我们回忆二次域中的序由导子刻画。设 $K = QQ(sqrt(d_K))$，令 $ZZ_K$ 为 $K$ 的整数环，并令 $d_K in ZZ$ 为 $ZZ_K$ 的判别式。$K$ 中的一个序 $S$ 具有形式
$ S = ZZ + f ZZ_K $，
其中 $f in ZZ_(ge 1)$ 是 $S$ 在其极大序中的导子，而 $S$ 的判别式为 $d = f^2 d_K$。即使在经典情形中，考察非基本判别式的二元二次型时，也会自然出现这些序。

#prop("24.1.4")[
设 $B$ 是 $QQ$ 上的四元数代数，且 $O subset.eq B$ 是一个序。则存在唯一的整数 $f(O) ge 1$ 以及 Gorenstein 序 $G o r(O)$，使得
$ O = ZZ + f(O) G o r(O) $。

两个序 $O, O'$ 同构，当且仅当 $f(O) = f(O')$ 且 $G o r(O) tilde.eq G o r(O')$。
]

序 $G o r(O)$ 称为 $O$ 的 Gorenstein 饱和，而我们称 $f(O)$ 为该序的 Gorenstein 导子（有时也称为 Brandt 不变量）：一个序是 Gorenstein 的，当且仅当 $f(O) = 1$。因此，这提供了大量非 Gorenstein 序。特别地，通过 Gorenstein 饱和这一操作，要分类所有序，只需分类 Gorenstein 序即可。

#rem("24.1.5")[
驯服四元数序这片“动物园”的第一次尝试，是 Eichler [Eic36, Satz 12] 所作的；他分类了自己称为本原序（即我们所称的基本序）的序。后来 Brzezinski [Brz83a, §5] 将其推广，并澄清了某些方面 [Brz90, §1]。Lemurell [Lem2011] 对四元数序的相关事实作了很好的总结。
]

== 24.2　Gorenstein 序

本节定义性质良好的 Gorenstein 序。关于 Gorenstein 环这一类的更多背景，见注 24.2.24。

回忆余微分的定义（定义 15.6.15）：
$ codiff(O) = O^s h a r p := { alpha in B : trd(alpha O) subset.eq R } subset.eq B $。

我们有 $codiff(O)$ 是一个双边饱和 $O$-理想，且 $O subset.eq codiff(O)$（引理 15.6.16），并且
$ disc(O) = [codiff(O) : O]_R $。
我们已经在第 16.8 节看到下面这一类序的重要性。

#defn("24.2.1")[
若 $codiff(O)$ 可逆，则称 $O$ 是 Gorenstein 的。
]

*24.2.2.* 成为 Gorenstein 序的性质是局部的（$O$ 是 Gorenstein 的，当且仅当对所有素数 $p$，$O_p$ 是 Gorenstein 的），因为可逆性是局部性质。

#prop("24.2.3")[
以下条件等价：

$(i)$ $O$ 是 Gorenstein 的；

$(i i)$ $codiff(O)$ 作为 $O$-双模是投射的；

$(i i i)$ $O^v e e = Hom_R(O, R)$ 作为 $O$-双模是投射的；以及

$(i v)$ 所有饱和的左或右分式 $O$-理想作为 $O$-理想都是可逆的。
]

*证明.* 对于 $(i) equiv (i i)$，由于 $codiff(O)$ 是饱和的，由定理 20.3.3 可知，$O$ 是 Gorenstein 的，当且仅当 $codiff(O)$ 作为 $O$-双模是投射的。对于 $(i i) equiv (i i i)$，由命题 15.6.7，我们有作为 $R$ 上 $O$-双模的同构
$ codiff(O) tilde.eq Hom_R(O, R) $。
最后，$(i) equiv (i v)$ 由推论 16.8.7 得出。$square$

*24.2.4.* 我们还可以借助主定理 20.3.9：命题 24.2.3 中等价的左右两侧性质也全部等价。特别地，适当定义的左 Gorenstein 或右 Gorenstein 概念也会与之等价。

Gorenstein 条件可以通过范数层面如下检测。

#lem("24.2.5")[
我们有
$ nrd(codiff(O)) discrd(O) subset.eq R $，
且 $O$ 是 Gorenstein 的，当且仅当等号成立。
]

*证明.* 参见命题 16.4.3 和 16.4.5：我们有
$ [O : O^s h a r p]_R supset.eq N_(B|F)(O^s h a r p) = nrd(O^s h a r p)^2 $，
且等号成立当且仅当 $O^s h a r p$ 是局部主的。但是由引理 15.6.17，
$ [O^s h a r p : O]_R = disc(O) = discrd(O)^2 $，
合并这些等式即得结论。$square$

下面的主要结果将 Gorenstein 条件与相应三元二次模的一个性质联系起来。设 $Q: M arrow.r L$ 是一个三元二次模。我们遵循 Gross–Lucianovic [GrLu2009, Propositions 6.1–6.2]，并考察奇 Clifford 双模。

#prop("24.2.6")[
左乘给出一个配对
$ Clf^0(Q) times Clf^1(Q) arrow.r Clf^1(Q)/M tilde.eq w e d g e^3 M tensor L^v e e $
它诱导出一个同构
$ Hom_R(Clf^0(Q), w e d g e^3 M tensor L^v e e) arrow.r Clf^1(Q)^v e e $ (24.2.7)
其中的同构是左 $Clf^0(Q)$-模的同构。
]

我们在右侧有类似的论证。

#rem("24.2.8")[
若 $R$ 是 Dedekind 域，则为 $M$ 选取一个伪基后，可以写成
$ M = a e_1 + b e_2 + c e_3 $，
其中 $a,b,c$ 是分式理想；不失一般性，可以取 $L = l$ 为一个分式理想。于是
$ w e d g e^3 M = a b c(e_1 w e d g e e_2 w e d g e e_3) tilde.eq a b c $
正是 $M$ 的 Steinitz 类，而
$ w e d g e^3 M tensor L^v e e tilde.eq a b c l^(-1) $
如 (22.5.10) 中所示。限制在这一情形仍然很有说明性。
]

*证明.* 根据 Clifford 代数的构造，作为 $R$-模，我们有
$ Clf^1(Q) tilde.eq M d i r e c t s u m w e d g e^3 M tensor L^v e e $，
所以
$ Clf^1(Q)/M tilde.eq w e d g e^3 M tensor L^v e e $。
$Clf(Q)$ 中的乘法诱导出一个配对，并且由 $Clf(Q)$ 中乘法的结合律，该配对诱导出一个 $Clf^0(Q)$-双模同态。为证明这个配对诱导出同构，我们可以在局部进行论证，并设 $M tilde.eq R^3$，其基为 $e_1,e_2,e_3$，且 $L tilde.eq R$；此时二次型为
$ Q(x, y, z) = a x^2 + b y^2 + c z^2 + u y z + v x z + w x y $。

于是 $1, e_2 e_3, e_3 e_1, e_1 e_2$ 是 $Clf^0(Q)$ 的一个 $R$-基，而
$ Clf^1(Q) = (R e_1 + R e_2 + R e_3) + R e_1 e_2 e_3 $
且
$ Clf^1(Q)/M tilde.eq R e_1 e_2 e_3 $。

接着，我们相对于 $Clf^0(Q)$ 的基，计算 $Clf^1(Q)$ 的对偶基：
$ e_1 e_2 e_3 - u e_1 - v e_2 - w e_3, e_1, e_2, e_3 $。 (24.2.9)

例如，
$ e_2 e_3(e_1 e_2 e_3) = e_2(-e_1 e_3 + v)e_2 e_3 equiv -e_2 e_1 e_3(e_2 e_3) mod M $，

所以
$ e_2 e_3(e_1 e_2 e_3 - u e_1 - v e_2 - w e_3) equiv e_1(e_2 e_3)^2 - u e_1 e_2 e_3 $
$ equiv e_1(u e_2 e_3) - u e_1 e_2 e_3 = 0 mod M $。

其他乘积也可以用同样直接的方式计算。$square$

回忆定义 9.7.14，若 $Q: M arrow.r L$ 的取值 $Q(M)$ 作为 $R$-模生成 $L$，则称 $Q$ 是本原的。

#thm("24.2.10")[
$O$ 是 Gorenstein 的，当且仅当其相关的三元二次模 $Q = psi_O$ 是本原的。
]

*证明.* 该陈述是局部的，因此可以设 $R$ 是极大理想为 $p$ 的局部整环，并且 $M tilde.eq R^3$、$L tilde.eq R$，从而
$ w e d g e^3 M tensor L^v e e tilde.eq R $。
令 $J = Clf^1(Q)$ 为奇 Clifford 双模，并将其视为左 $O$-模。由命题 24.2.6（具体地说，由 (24.2.7)），我们有作为左 $O$-模的同构
$ Clf^1(Q) tilde.eq Hom_R(O, R) $。
由命题 24.2.3 和 24.2.4（或者在右侧重复同样的论证），我们希望证明 $J$ 是主模。

设 $Q$ 为本原形式。令 $alpha = x e_1 + y e_2 + z e_3$。计算得
$
mat(
  x, 0, c z + v x, -(b y + u z);
  y, -c z, v y, a x + v z + w y;
  z, b y + u z, -(a x + w y), 0;
  0, x, y, z
)
$
其中间矩阵的行列式恰为 $Q(x,y,z)^2$。因此，$Q(alpha) in R^times$ 当且仅当 $alpha O = O$。

反过来，设 $Q$ 不是本原的。于是 $Q equiv 0 (mod p)$。若 $alpha = x e_1 + y e_2 + z e_3 + t e_1 e_2 e_3$，其中 $x,y,z,t in R$，则
$
alpha e_2 e_3 equiv x e_1 e_2 e_3 (mod p),
$
对其他乘积也有类似结论。因此，$alpha O$ 在 $R/p$ 上的秩至多为 $2$，从而对所有 $alpha$ 都有 $alpha O subset.eq J$。□

#cor("24.2.11")[设 $R$ 为戴德金整环。以下两类对象之间的对应：
非退化本原三元二次模（按扭曲相似分类）与 $R$ 上的 Gorenstein 四元数序（按同构分类），
$
Q mapsto Cl_f^0(Q), quad O mapsto nrd^s h a r p(O),
$
给出互逆的、保持判别式的双射，并且关于 $R$ 也是函子性的。]

*证明.* 将主定理 22.5.7 中的双射加以限制，并应用定理 24.2.10。□

#rem("24.2.13")[由推论 24.2.11 可知，与非 Gorenstein 序对应的三元二次型所涉及的问题，在于未能顾及二次模的陪域：非 Gorenstein 序来自取值满足 $Q(M) p r o p e r.subset L$ 的二次模 $Q: M to L$。]

*24.2.14.* 由 23.4.12 和定理 24.2.10 可知，每个艾希勒序都是 Gorenstein 的；直接证明见习题 24.1。

因此，非 Gorenstein 序比比皆是：事实上，任何与非本原形式对应的序都可以。更一般地，我们如下构造一个规范关联的 Gorenstein 序，使给定序包含在其中。

#prop("24.2.15")[存在唯一的理想 $f(O) subset.eq R$ 和唯一的 Gorenstein 序 $G o r(O) subset.eq B$，使得
$
O = R + f(O) G o r(O).
$]

事实上，
$
f(O) = discrd(O) nrd(O^s h a r p), quad
G o r(O) = R + nrd(O^s h a r p)^(-1) O^s h a r p O^s h a r p.
$

*24.2.16.* 式中的 $f(O)$ 称为导子，$G o r(O)$ 称为 $O$ 的 Gorenstein 饱和。

#defn("24.2.17")[(24.2.16) 中的 $f(O) subset.eq R$ 称为导子，$G o r(O)$ 称为 $O$ 的 Gorenstein 饱和。]

#rem("24.2.18")[Brzezinski [Brz83a] 用 $b(O)$ 代替 $f(O)$，并称之为勃兰特不变量。其他作者将 $G o r(O)$ 称为 Gorenstein 闭包，但这个术语可能会造成混淆：$G o r(O)$ 不一定是包含 $O$ 的最小 Gorenstein 序（见习题 24.11）。]

*24.2.19.* 设三元二次模 $Q: M to L$ 对应于一个四元数 $R$-序 $O$。对于非零理想 $a subset.eq R$，定义 $Q(a): M to a^(-1)L$ 为同一个 $Q$，但将其值视为取在 $a^(-1) s u p e r s e t e q L$ 中。我们断言，对所有 $R$-理想 $a$，在对应关系下有
$
Q(a): M to a^(-1)L quad l o n g a r r o w quad O(a) := R + a O.
$ (24.2.20)

由偶克利福德代数的构造（22.2.3）可直接看出 $Cl_f^0(Q[a]) = R + a O$；例 22.3.24 中的描述（22.3.25）也能看出这一点。反过来，有
$
nrd^s h a r p(O(a)): (O(a)^s h a r p)^0 = a^(-1)(O^s h a r p)^0
  to discrd(O(a))^(-1) = a^(-3) discrd(O)^(-1),
$
现在再用 $a$ 扭曲，得到
$
a tensor nrd(O(a)^s h a r p): (O^s h a r p)^0 to a^(-1) discrd(O)^(-1).
$ (24.2.21)

*证明命题 24.2.15.* 我们借助三元二次模进行论证：证明的要点是将可能非本原的形式替换成本原形式，依据的是定理 24.2.10。

令 $Q = psi_O: M to L$ 为与 $O$ 关联的三元二次模，它在扭曲相似意义下确定。为明确起见，我们可取 $L = l subset.eq L tensor_R F equiv F$；相应地，设 $l$ 是 $R$ 的分式理想。于是 $Q(M) = n subset.eq l$ 是一个有限生成的非零 $R$-子模；由于 $R$ 是戴德金整环，$n$ 可逆。令
$
f = f(O) := n l^(-1) subset.eq R.
$
令 $G o r(Q) = Q(f): M to n$，即通过限制陪域得到的本原三元二次模。由定理 24.2.10，$Cl_f^0(G o r(Q))$ 是 Gorenstein 序，并且由 (24.2.20) 得
$
Cl_f^0(Q) = R + f(O) Cl_f^0(G o r(Q)).
$
因此令 $G o r(O) := Cl_f^0(G o r(Q))$。唯一性直接由 (24.2.20) 得出：若 $O = R + a O'$ 且 $O'$ 是 Gorenstein 的，则 $Q(a^(-1)): M to a l$ 是本原的，并且 $Q(M) = n = a l$，故 $a = f(O)$，且 $O' = Cl_f^0(Q(a)) = G o r(O)$。

为了证明其余结论，回顾推论 22.4.15，可得在所有情形下
$
O = R + discrd(O) O^s h a r p O^s h a r p.
$
而 (24.2.21) 中
$
nrd(O(f^(-1))^s h a r p) tensor f^(-1): (O^s h a r p)^0 to f discrd(O)^(-1)
$
的本原性等价于
$
nrd((O^s h a r p)^0) = f discrd(O)^(-1),
$
亦即 $f = discrd(O) nrd((O^s h a r p)^0)$。最后，$nrd(O^s h a r p) = nrd((O^s h a r p)^0)$ 由习题 22.10 证明。□

#lem("24.2.22")[设 $O' subset.eq B$ 是一个 $R$-序。那么，$O cong O'$ 作为 $R$-序，当且仅当 $G o r(O) cong G o r(O')$ 且 $f(O) = f(O')$。]

*证明.* 由命题 24.2.15 中的唯一性断言立即可得。□

用三元二次型的本原性来刻画 Gorenstein 性质，使得这一性质相当容易处理。例如，下面的结果说明 Gorenstein 条件在基变换下保持不变。

#prop("24.2.23")[设 $K supset.eq F$ 为有限扩张，$S$ 为 $R$ 在 $K$ 中的整闭包。那么，$O$ 是 Gorenstein 的 $R$-序，当且仅当 $O tensor_R S$ 是 Gorenstein 的 $S$-序。]

*证明.* 设 $Q: M to L$ 为与 $O$ 对应的三元二次模；用下标表示扩张标量，则对应于 $O_S$ 的是 $Q_S: M_S to L_S$。我们要证明 $Q$ 本原当且仅当 $Q_S$ 本原，也就是说，$Q(M) = L$ 当且仅当 $Q_S(M) = Q(M)S = L_S$。由于分式 $R$-理想满足这一结论（习题 23.2），故命题得证。□

#rem("24.2.24")[Gorenstein 环由 Gorenstein [Gor52] 在平面曲线的背景下引入（相关结果来自他的博士论文）；Bass [Bas62, Footnote 2] 写道：“写完这篇论文后，我从 Serre 教授那里得知，Grothendieck 也研究过这些环，并将它们命名为 ‘Gorenstein 环’。在他的框架中，它们的特征是某个微分模局部自由且秩为一。”Bass [Bas63] 对（交换）Gorenstein 环作了综述，并指出其无处不在；另见 Huneke [Hun99] 后来的综述。Gorenstein 环确实十分常见：它们包括仿射平面曲线的坐标环、仅有双重点作为奇点的曲线的坐标环、完全交以及有限群的整群环。

Bass 的上述论文 [Bas63] 还促成了以他命名的一类序的研究，这类序的每个上序都是 Gorenstein 的；在完备离散赋值环上，这些序已由 Drozd–Kirichenko–Roiter [DKR67] 完全分类，并与遗传序和 Gorenstein 序联系起来。四元数代数背景下的 Gorenstein 序由 Brzezinski [Brz82] 研究。（Brzezinski [Brz87] 还研究了更一般的一类序，其中每个格都是局部主的；但对于四元数代数，这类序仍然就是 Gorenstein 序。）]

== 24.3　艾希勒符号

正如局部二次扩张可分为分歧、惰性或分裂，我们也需要对四元数序作类似的分类。

我们先在局部情形下工作，并且在另行说明之前，假设 $R$ 是局部的（如 23.2.1）。

*24.3.1.* $k$-代数 $O / rad O$ 是半单的，并且带有标准对合（因为 $rad O$ 在该对合下保持不变）；因此由例 7.4.9，该标准对合是非退化的。由分类结果（主定理 4.4.1 和定理 6.4.1），有三种可能：$O / rad O$ 或者是 $k$，或者是可分二次 $k$-代数，或者是 $k$ 上的四元数代数。

我们如下为 24.3.1 中的各种情形赋予符号。

#defn("24.3.2")[令 $J := rad O$。定义艾希勒符号如下：
$
(O | frak(p)) := cases(
  a s t & "若 O / J 是四元数代数；",
  1 & "若 O / J equiv k times k，此时称 O 为剩余分裂；",
  0 & "若 O / J equiv k，此时称 O 为剩余分歧；",
  -1 & "若 O / J 是 k 的可分二次域扩张，此时称 O 为剩余惰性。"
)
$
为了排版方便，我们也将它写作 $(O | frak(p))$。艾希勒符号与其他类似二次符号的相似性是有意为之：由于符号的参数不同，不应将它与其他符号混淆。如果读者觉得这种符号复用令人不快，也可以使用符号 $epsilon_p(O)$。]

*24.3.3.* 回顾判别式二次型的定义
$
Delta: B to F
$
$
Delta(alpha) = trd(alpha)^2 - 4 nrd(alpha).
$ (24.3.4)

它在基 $1, alpha$ 下计算 $F[alpha] = F[x] / (x^2 - trd(alpha)x + nrd(alpha))$ 的判别式。该形式可通过映射 $Delta: B/F to F$ 分解。

设 $k$ 有限。对 $a in R$，定义广义克罗内克符号 $(a | frak(p))$：若 $F[x]/(x^2-a)$ 分歧、分裂（同构于 $F times F$）或惰性，则其值分别为 $0$、$1$、$-1$。若 $char k neq 2$，则它就是勒让德符号。于是有如下刻画（习题 24.4）：

(a) $(O | frak(p)) = a s t$，当且仅当 $Delta(alpha) / frak(p)$ 对 $alpha in O$ 取遍 $-1, 0, 1$。

(b) $(O | frak(p)) = epsilon$，当且仅当 $Delta(alpha) / frak(p)$ 对 $alpha in O$ 取值集合 $\{0, epsilon\}$。

我们现在依次考察艾希勒符号的各种可能取值。

*24.3.5.* 由维数考虑，$(O | p) = s t a r$ 当且仅当 $op("rad")(O) = p O$。若进一步 $\#k < infinity$，则 $(O | p) = s t a r$ 当且仅当 $O tilde.eq op("Mat")_2(R)$，因为此时 $k$ 上唯一的四元数代数是 $op("Mat")_2(k)$，而利用亨泽尔引理可以提升矩阵单位。

引理 24.3.6。序 $O$ 是艾希勒序，当且仅当 $O$ 是极大序或剩余分裂。

*证明.* 若 $O$ 是艾希勒序，则由 (23.4.17)，$O$ 要么是极大序，要么 $O / op("rad")(O) tilde.eq k times k$。反过来，极大序按定义就是艾希勒序，因此假设 $O$ 剩余分裂，即 $O / op("rad")(O) tilde.eq k times k$。那么（如引理 20.6.8），$k times k$ 的非平凡正交幂等元可提升为 $O$ 中的正交幂等元 $e_1, e_2$。由于 $e_1 e_2 = 0$，立即得到 $B tilde.eq op("Mat")_2(F)$。在 $B$ 中共轭后，可设 $e_1 = e_11$，从而 $e_2 = e_22$，于是由命题 23.4.3 得出结论。

再给出另一种证明，权作消遣。我们有分解 $O = I_1 plus I_2 = O e_1 plus O e_2$。因此 $O = O_L(I_1) sect O_L(I_2)$。将标量扩张到 $F$，得到 $B = (I_1)_F plus (I_2)_F$；于是由维数可知 $(I_1)_F tilde.eq (I_2)_F tilde.eq F^2$，即 $B$ 的简单模，并且每个 $I_i$ 都同构于 $F^2$ 中的一个 $R$-格 $M_i$。因此 $O_L(I_i) tilde.eq op("End")_F(M_i) tilde.eq op("Mat")_2(R)$，且每个 $O_L(I_i)$ 都是极大序，所以 $O$ 是两个极大序的交。□

*24.3.7.* Pizer [Piz76b] 研究了 $Q_p$ 上分歧四元数代数 $B$ 中的剩余惯性序，并作如下描述。令 $K = Q_(p^2)$ 为 $Q_p$ 的非分歧扩张，则 $K h o o k a r r o w.r B$。考虑左正则表示 $B arrow.r op("Mat")_2(K)$；其像为

#eqn("24.3.8")[$mat(z, w; p overline(w), overline(z)), quad z, w in K$]

$B$ 的赋值环由其中满足 $z, w in Z_(p^2)$ 的元素组成，其中 $Z_(p^2)$ 是 $K$ 的赋值环。接着，Pizer 考察满足 $z in Z_(p^2)$ 且 $p^r | w$ 的那些序。他 [Piz80a, Remark 1.5, Proposition 1.6] 指出剩余惯性序与剩余分裂序之间的联系：他注意到 (24.3.8) 与标准艾希勒序惊人地相似，并评论道：

因此，$O'_p$ 与 $O_p$（艾希勒序与 Pizer 序）本质上都是 $R_(p^(2r+1))$ 的子环，它们分别由 $L / Q_p$ 的伽罗瓦群诱导的某些（不同的！）伽罗瓦作用固定。由此它们可以视为彼此的扭曲版本。因此，当素数 $q ne p$ 时，$O$ 与 $O'$ 在 $q$ 处局部同构，而在 $p$ 处几乎同构。所以它们之间存在密切联系，并不令人意外。

Pizer 对剩余惯性序进行了明确且算法化的研究 [Piz80a]，并将其应用于计算某些非平方自由层的模形式。

*24.3.9.* 我们还可以从相伴三元二次型 $Q$ 的约化来解释艾希勒符号。

我们有 $(O | p) = s t a r$ 当且仅当 $Q mod p$ 非退化，从而定义 $k$ 上的光滑二次曲线。

若 $(O | p) = 1$，则由引理 24.3.6，$O$ 是艾希勒序，而由 23.4.12，$Q mod p tilde.eq Q(x, y) = x y$，它是秩为 2 的退化二次型，截出 $k$ 上两条相交直线；反过来也成立。

假设 $(O | p) = -1$。令 $i in O$ 生成二次扩张 $e l l = O / op("rad")(O)$，令 $K = F(i)$，并令 $S$ 为 $K$ 中 $R$ 的整闭包。那么 $K$ 是 $F$ 上的非分歧扩张，且 $p S$ 是 $S$ 的极大理想。现在，$S$-序 $O_S := O tensor_R S$ 满足 $O_S / op("rad")(O_S) tilde.eq e l l times e l l$，且 $(O_S | p S) = 1$。因此，$Q mod p$ 在 $e l l$ 上是秩为 2 的退化二次型，在 $k$ 上也如此；又因为我们不在前一种情形中，它由不可约二次多项式定义（即从 $e l l$ 到 $k$ 的范数型）。因此，$Q mod p$ 截出两条由 $e l l$ 定义、且在 $op("Gal")(e l l | k)$ 作用下互为共轭的直线。特别地，剩余惯性序是 Gorenstein 序。

剩下的可能性只有 $Q mod p$ 恒为零，或秩为 1（由一个线性因子的平方定义）；相应地，它们截出整个射影平面或一条重直线。这些情形对应于 $(O | p) = 0$。

*24.3.10.* 由 24.3.9 可知，与剩余惯性序相伴的三元二次型相似于

$ Q(x, y, z) = pi^e x^2 + op("Nm")_(K | F)(z + y i) $

这与 (23.2.7) 一样；$e$ 为奇数当且仅当 $B$ 是除代数，而 $e$ 为偶数当且仅当 $B$ 分裂。

剩余分歧序不具有如此简单的分类；我们将在接下来的几节中进一步研究它们。

注 24.3.11。令 $R$ 为离散赋值环，令 $O$ 为 Gorenstein $R$-序，并令 $Q$ 为一个代表与 $O$ 相伴相似类的 $R$ 上三元二次型。那么 $Q$ 是本原的，因此定义了 $F = F r a c R$ 上二次曲线 $C subset.eq P^2$ 的一个整模型。根据判别式，该二次曲线具有良好约化，当且仅当 $O$ 是极大序。此外，我们通过直接计算看到，这条二次曲线具有最简单类型的坏约化——正则，且在 $k$ 上恰有一个节点——当且仅当 $O$ 是遗传序。这并非巧合：事实上，$C$ 正规当且仅当 $C$ 是 Bass。关于二次曲线整模型与四元数序之间关系的更多内容，参见 Brzezinski [Brz80]；其后续工作 [Brz85] 则表明，以遗传序为终点的递增 Bass 序列对应于一系列初等爆破变换。

研究艾希勒符号的另一个动机是它控制单位群的结构，如下所示。

引理 24.3.12。令 $\#k = q$。则 $1 + p O subset.eq O^times$，并且

$ [O^times : 1 + p O] = cases( q (q^2 - 1)(q^2 - q) & "if " (O | p) = s t a r, (q - 1)^2 q^2 & "if " (O | p) = 1, q^2 (q^2 - 1) & "if " (O | p) = -1, (q - 1) q^3 & "if " (O | p) = 0 ) $

*证明.* 由于 $J subset.eq p O$，若 $mu in 1 + p O$，则 $mu - 1$ 是拓扑幂零元，故 $mu in O^times$。

现在计算这些指数。若 $(O | p) = s t a r$，则我们要计算 $\#{op("GL")_2(k)} = (q^2 - 1)(q^2 - q)$。若 $(O | p) = 1$，则 $O / J tilde.eq k times k$ 且 $dim_k J / p O = 2$，所以指数为 $(q - 1)^2 q^2$。类似地，若 $(O | p) = -1$，则得到 $(q^2 - 1) q^2$。若 $(O | p) = 0$，则 $O / J tilde.eq k$，所以指数为 $(q - 1) q^3$。□

我们以一个整体定义结束本节，因此现在恢复设定：$R$ 是戴德金整环。

定义 24.3.13。对非零素理想 $p subset.eq R$，定义 $p$ 处的艾希勒符号为

$ (O / p) := (O_p / p R_p) $

即完备化 $O_p$ 的艾希勒符号。

若对所有素理想 $p$ 都有 $(O / p) in {s t a r, -1}$，则称 $O$ 是局部剩余惯性序。

类似定义的局部剩余分裂序已有名称：它们就是非极大的艾希勒序。

== 24.4　序的链

我们还要考察几类序，但在继续这一巡览之前，先停下来讨论更一般分类中的一个方面：我们希望将每个序置于一条上序链中，并以极大序为终点。

在本节中始终假设 $R$ 是局部环。

定义 24.4.1。$O$ 的根理想化子为

$ O^n a t u r a l := O_L(op("rad")(O)) sect O_R(op("rad")(O)) $

*24.4.2.* 由习题 20.2，$O_L(op("rad")(O)) = O_R(op("rad")(O)) = O^n a t u r a l$，所以这个对称定义可以用交集中的任意一个序来替代。

*24.4.3.* 回忆一下我们研究极值序的动机 21.2.1：$O^n a t u r a l$ 根覆盖 $O$，且由命题 21.2.3，$O^n a t u r a l = O$ 当且仅当 $O$ 是极值序。由定理 21.5.1，$O$ 是极值序当且仅当 $O$ 是遗传序。反复应用这一过程，可得到一条典范关联的序链

#eqn("24.4.4")[$O = O_0 s u b s e t n e q O_1 = O^n a t u r a l s u b s e t n e q dot dot dot s u b s e t n e q O_r$]

其终点 $O_r$ 是遗传序。（由 23.3.1 和命题 23.4.3(iv)，$O_r$ 要么是极大序，要么恰包含于两个可能的极大序中。）我们称 $O_r$ 为 $O$ 的遗传闭包。

*24.4.5.* 假设 $(O | p) = 1$，即 $O$ 是艾希勒序（引理 24.3.6）。再假设 $O$ 的层为 $p^e$。由 (23.4.18)，$O^n a t u r a l$ 是层为 $p^(e - 2)$ 的艾希勒序——由推论 23.4.10 可知，它必然是某个层的艾希勒序。因此，链 (24.4.4) 的长度为 $floor(e / 2)$，且

$ dim_k(O_i / O_(i + 1)) = 2 $

在布吕阿–蒂茨树上，艾希勒序对应于长度为 $e$ 的路径（见 23.5.16），而 $O^n a t u r a l$ 是删去两端顶点后得到的长度为 $e - 2$ 的路径。（如果需要，可以通过在每一步之间插入一个额外的艾希勒序来细化这条链。）

*24.4.6.* 若 $O = R + p O'$，其中 $O'$ 是一个序，则由习题 24.5，$O^n a t u r a l = O'$。

一般地，写成 $O = R + p^f G o r(O)$，其中 $p^f = f(O)$ 是 $O$ 的 Gorenstein 导子，而 $G o r(O)$ 是命题 24.2.15 中的 Gorenstein 饱和。那么根理想化子的链始于

$ O s u b s e t n e q O_1 = R + p^(f - 1) G o r(O) s u b s e t n e q dot dot dot s u b s e t n e q O_f = G o r(O) $

对每个 $i$，都有 $dim_k(O_i / O_(i + 1)) = 3$。

接下来考察局部剩余惯性序之上的上序链。

#prop("24.4.7")[令 $O$ 为剩余惯性 $R$-序。则有以下结论。

(a) $op("rad")(O^n a t u r a l) sect O = op("rad")(O) = p O^n a t u r a l$。

(b) 假设 $O$ 不是极大序。那么 $O^n a t u r a l$ 是 $O$ 的唯一极小上序。此外，$O^n a t u r a l$ 是剩余惯性序，且 $[O^n a t u r a l : O]_R = p^2$。]

*证明.* 我们先证明 (a) 的第一部分，即 $op("rad")(O^n a t u r a l) sect O = op("rad")(O)$。如 21.2.1 所述，$O^n a t u r a l$ 是根覆盖，因此 $op("rad")(O) subset.eq op("rad")(O^n a t u r a l) sect O$。但如引理 21.2.4 的证明中所论证的，$op("rad")(O^n a t u r a l)$ 作为一个 $O'$-理想是拓扑幂零的，且当 $r$ 足够大时 $p^r O' subset.eq p O$，所以 $op("rad")(O^n a t u r a l) sect O$ 作为一个 $O$-理想是拓扑幂零的，从而 $op("rad")(O^n a t u r a l) sect O subset.eq op("rad")(O)$。

因此我们得到一个映射

#eqn("24.4.8")[$O / op("rad")(O) arrow.r O^n a t u r a l / op("rad")(O^n a t u r a l)$]

由于 $O / op("rad")(O)$ 是二次域，我们必须有 $(O^n a t u r a l | p) = s t a r, -1$；也就是说，$O^n a t u r a l$ 要么是极大序，要么是剩余惯性序——后一种情况下，(24.4.8) 是同构。

令 $i in O$ 生成 $e l l = O / op("rad")(O)$ 作为 $k$ 的二次扩张。令 $K = F(i)$，并令 $S$ 为 $K$ 中 $R$ 的整闭包。那么 $K$ 是 $F$ 上（可分且）非分歧的。我们断言 $O_S = O tensor_R S$ 是剩余分裂的。事实上，有一个 $k$-代数同构

$ (O / p O) tensor_k e l l tilde.eq O_S / p O_S $

又由于 $e l l$ 在 $k$ 上可分，有（习题 7.19）如下识别：

$ op("rad")((O / p O) tensor_k e l l) = op("rad")(O / p) tensor e l l $

从而 $(op("rad")(O))_S = op("rad")(O_S)$，并且

$ (O / op("rad")(O)) tensor_k e l l tilde.eq O_S / op("rad")(O_S) $

但 $O / op("rad")(O) = e l l$，且 $e l l tensor_k e l l tilde.eq e l l times e l l$。这说明 $(O_S | p S) = 1$。

最后，由 (23.4.18)，(a) 中的 $op("rad")(O^n a t u r a l) sect O = p O^n a t u r a l$ 以及 (b) 中的 $[O^n a t u r a l : O]_R = p^2$ 对 $O_S$ 成立，因此对 $O$ 也成立。由命题 24.4.12 得到极小性。□

*24.4.9.* 作为命题 24.4.7 的推论，若 $O$ 是一个约化不分裂的 $R$-序，且
$op("discd")(O) = p^e$，则根理想正规化链
$O subset O_1 = O^round subset dots subset O_r$
的长度为 $r = floor(e/2)$，其中 $O_r$ 是极大序，并且对所有 $i$ 都有
$dim_k(O_i/O_(i+1)) = 2$；相应地，$e$ 为偶数当且仅当
$B tilde.eq Mat_2(F)$，而 $e$ 为奇数当且仅当 $B$ 是除代数。

我们以如下结论结束本节：在某些假设下，根理想正规化是一个极小的（真）上序。这些结果归功于 Drozd–Kirichenko–Roiter [DKR67, Propositions 1.3, 10.3]；我们遵循 Curtis–Reiner [CR81, Exercises 37.5, 37.7]。

#defn("24.4.10")[设 $I' subset.eq I$ 是 $B$ 中的左分式 $O$-理想。若对于每个左 $O$-模同态 $phi: I' arrow.r I$，都有 $phi(I') subset.eq I'$，则称 $I'$ 在 $I$ 中是（左）超特征的。]

#lem("24.4.11")[映射 $O' arrow.r I' = (O')^s h a r p$ 给出了从包含 $O$ 的 $R$-上序 $O' supset.eq O$ 的集合到包含于 $O^s h a r p$ 中的右超特征 $R$-子格的集合之间的一个反包含双射。]

*证明.* 反包含性由引理 15.6.2(a) 得到。由引理 17.3.3 的证明，我们有一个自然同构
$Hom_O(I', I) tilde.eq (I : I')_R$，它由右乘法给出。

首先证明，若 $O' supset.eq O$，则 $(O')^s h a r p subset.eq O^s h a r p$ 是右超特征的；因此我们验证
$(O^s h a r p : (O')^s h a r p)_R subset.eq (O')^s h a r p$。若 $(O')^s h a r p alpha subset.eq O^s h a r p$，则
$
((O')^s h a r p alpha)^s h a r p = alpha^(-1) O' supset.eq (O^s h a r p)^s h a r p = O
$
所以 $alpha O subset.eq O'$，从而
$alpha = alpha dot 1 in O' = O_R((O')^s h a r p)$。

反过来，给定 $I' subset.eq O^s h a r p$ 为超特征的格，有
$alpha in (I')^s h a r p$
当且仅当 $trd(I' alpha) subset.eq R$，当且仅当
$alpha in (I' : O)_R = (I' : I') = O_R(I')$。
因此 $(I')^s h a r p = O_R(I')$ 是一个 $R$-序。$square$

#prop("24.4.12")[设 $R$ 是局部环，且 $O$ 是一个非极大的 Gorenstein $R$-序，并假设 $O$ 作为左 $O$-模是不可分解的。则存在唯一的极小 $R$-上序 $O' supset O$，且 $O' = O^round$。]

*证明.* 由于 $O$ 是一个投射不可分解的 $O$-模，而 $O$ 是 Gorenstein 的，所以必有某个 $alpha in B^times$ 使得 $O^s h a r p = O alpha$。令 $J = rad O$。由推论 20.6.9，$J O^s h a r p$ 是 $O^s h a r p$ 的唯一 $O$-子模。若对某个 $beta in B^times$ 有 $J O^s h a r p beta = O^s h a r p$，则
$J = O alpha beta alpha^(-1)$，所以 $O_L(J) = O$，且 $O$ 是极值序；但不可分解的极值序已经是极大序，矛盾。

因此，若 $J O^s h a r p beta subset.eq O^s h a r p$，则该包含是严格的；由极大性可知
$J O^s h a r p beta subset.eq J O^s h a r p$；换言之，$J O^s h a r p$ 在 $O^s h a r p$ 中是超特征的。由引理 24.4.11 以及反包含性，我们得到
$
O' = (J O^s h a r p)^s h a r p = (J O alpha)^s h a r p = alpha^(-1) J^s h a r p
$
是唯一的极小 $R$-上序，并且由命题 15.6.6，
$O' = O_R(J^s h a r p) = O_L(J)$。$square$

*24.4.13.* 设 $R$ 是局部环，且 $O$ 是一个 Gorenstein $R$-序。由引理 20.6.8，$O$ 不可分解这一条件等价于 $O / rad O$ 作为 $k$-代数是单的，即
$((O | p)) ne 0$，或者等价地，$O$ 不是艾希勒序。我们已在 24.4.5 中讨论了艾希勒情形，因此进一步假设 $O$ 不是艾希勒序（特别地，它不是极大序）。那么由命题 24.4.12，$O^round supset.eq O$ 是 $O$ 上的极小 $R$-上序。若 $O^round$ 本身不是 Gorenstein 的，则我们可以考虑其 Gorenstein 饱和
$G o r(O^round)$。这样，我们得到 $O$ 的一个规范的 Gorenstein 上序链。

== 24.5　Bass 序与基本序

鉴于 Gorenstein 条件的重要性，我们希望为“每个上序都是 Gorenstein 的”这一条件赋予一个名称。

在本节中，我们恢复 $R$ 是 Dedekind 整环这一假设。

#defn("24.5.1")[若每个序 $O' supset.eq O$ 都是 Gorenstein 的，则称序 $O$ 是 Bass 序。]

*24.5.2.* 由于 Gorenstein 条件由 24.2.2 知是局部的，Bass 条件也是局部的。此外，艾希勒序（即约化分裂的序）是 Bass 序，因为由 24.2.14，艾希勒序是 Gorenstein 的，并且艾希勒序的每个上序仍是艾希勒序（推论 23.4.10）。

在本节余下部分，我们研究 Bass 序的局部结构，并假设 $R$ 是局部环。下面的命题在后文中不会使用，但我们陈述它以说明背景。

#prop("24.5.3")[设 $R$ 是局部环。则以下条件等价：

(a) 每个 $O$-理想都由两个元素生成；

(b) $O$ 是 Bass 序；以及

(c) 每个 $O$-格都同构于若干个 $O$-理想的直和。]

*证明.* 参见 Drozd–Kirichenko–Roiter [DKR67, Propositions 12.1, 12.5] 或 Curtis–Reiner [CR81, §37]；蕴含
(a) $arrow.r$ (b) $arrow.r$ (c) 总是成立，而 (c) $arrow.r$ (a) 成立是因为 $B$ 是四元数代数。$square$

约化不分裂的序，即 Eichler 符号 $((O | p)) = -1$ 的序，依照 Brzezinski [Brz83a, §3]，提供了一类 Bass 序。

#prop("24.5.4")[设 $O$ 是一个约化不分裂的 $R$-序。则 $O$ 是 Bass 序。]

*证明.* 我们仿照命题 24.4.7 的证明开始：令 $i in O$ 生成域扩张 $O / p supset.eq k$，然后作基域扩张到 $K = F(i)$，其中 $i in O$ 生成 $O / rad O$；于是 $O_S$ 是约化分裂的，即 $O_S$ 是艾希勒序。

接着应用命题 24.2.23：Gorenstein 条件在基域变换下保持不变。因此，对于每个上序 $O' supset.eq O$，我们有一个上序 $O'_S supset.eq O_S$，由 24.5.2，$O'_S$ 是 Gorenstein 的，所以 $O'$ 是 Gorenstein 的。因此 $O$ 是 Bass 序。$square$

*24.5.5.* 结合 24.5.2 与命题 24.5.4，我们看到，若 $O$ 不是 Bass 序，则
$((O | p)) = 0$。

Bass 序的另一重要来源是基本序。

#defn("24.5.6")[若 $O$ 包含某个极大交换 $F$-子代数 $K subset.eq B$ 中的极大 $R$-序，则称 $O$ 是基本序。]

#rem("24.5.7")[除四元数代数中的局部基本序外，Hijikata–Pizer–Shemanske [HPS89b] 还研究了整体序 $O$，其中当 $p in Ram(B)$ 时 $O_(p)$ 是基本序，而当 $p n o t i n Ram(B)$ 时 $O_(p)$ 是艾希勒序；他们将这类序称为特殊序。其他类型的局部基本序（约化分歧序，以及矩阵环中的约化不分裂序）由 Brzezinski [Brz90] 研究，Jun [Jun97] 也进一步开展了相关工作。嵌入的极大二次 $R$-代数 $S$ 的作用在于，我们可以计算其中的嵌入数（例如参见 Hijikata–Pizer–Shemanske [HPS89a] 的开创性工作），从而可以利用迹公式进行显式计算。

其他作者使用“本原”一词而不是“基本”，但这很快会造成混淆，因为“本原”一词还用于三元二次型，而这两个概念并不相同。下面的命题表明，“基本”一词的含义是恰当的。]

#prop("24.5.8")[设 $R$ 是局部环。则 $O$ 是基本序当且仅当 $O$ 是 Bass 序。]

*证明.* 参见 Chari–Smertnig–Voight [CSV2019, Theorem 1.1]。为了说明证明过程，这里仅解释 $2 in R^times$ 的情形，遵循 Brzezinski [Brz90, Proposition 1.11]。

令 $Q: M arrow.r R$ 是与 $O$ 相关的三元二次型，选取一个在扭相似意义下的代表，使得 $Q$ 是整的。我们使用二次型 (22.3.5) 以及在良好基 (22.3.7) 下序作为克利福德代数的乘法表来进行明确论证。

首先，假设 $O$ 是 Bass 序。则 $O$ 是 Gorenstein 的，所以经过重新缩放后可设
$Q tilde.eq chevron.l -1, b, c chevron.r$，而乘法表为：
$
i^2 = -b c, quad j k = -i \
j^2 = c, quad k i = b j \
k^2 = b, quad i j = c k
$ 
#eqn("24.5.9")[$i^2 = -b c & j k = -i \
j^2 = c & k i = b j \
k^2 = b & i j = c k$]

若 $ord_p(b) le 1$ 或 $ord_p(c) le 1$，则相应地 $R[j]$ 或 $R[k]$ 是极大序（同样由判别式的赋值可知），所以设
$ord_p(b), ord_p(c) ge 2$。考虑由 $1, i', j, k$ 生成的 $R$-子模 $O'$，其中
$i' = i/pi$。乘法表的整性仍然成立，因此 $O'$ 是一个序，其新的系数为
$a' = pi$、$b' = b/pi$、$c' = c/pi$。相应的三元二次型 $Q'$，根据我们关于赋值的假设，现在是非本原的，而 $O'$ 不是 Gorenstein 的；这与 $O$ 是 Bass 序的事实矛盾。

反过来，假设 $O$ 是基本序。若包含于 $O$ 中的极大 $R$-序 $S$ 位于非分歧子代数 $K = F S$ 中，则它在剩余域上生成一个非分歧扩张，并且 $((O | p)) ne 0$；于是由 24.5.5，我们知道 $O$ 是 Bass 序。现在，由于 $O$ 包含一个极大 $R$-序，三个乘积 $b c, a c, a b$ 中至少有一个的赋值为 $1$；不失一般性，经过重新缩放可取 $a = -1$，且
$ord_p(b) = 1 le ord_p(c)$，并且 $S = R[k]$。因此 $Q$ 是本原的，且 $O$ 是 Gorenstein 的。

现在计算得到
$rad O = chevron.l pi, i, j, k chevron.r$，所以
$
O^round = O_L(rad O) = R + p^(-1)i + R j + R k
$
是极小上序，并且它仍然是基本序。由极小性，要证明 $O$ 是 Bass 序，只需证明 $O' = O^round$ 是 Bass 序。在新的参数下，
$a', b', c' = -pi, b/pi, c/pi$，因此
$ord_p(b') = 0$，且 $ord_p(c') = ord_p(c) - 1$。交换 $i', j'$ 会交换 $a', b'$，于是我们回到了原来的情形，但 $ord_p(c)$ 减少了。利用归纳法，我们可以如此继续，直到 $ord_p(c) = 0$；此时 $R[j]$ 是非分歧扩张中的极大序，证明完成。$square$

#prop("24.5.10")[设 $F = F r a c(R)$ 是一个数域。则对于 $R$-序 $O$，以下条件等价：

(a) $O$ 是基本序；

(b) 对 $R$ 的所有素理想 $p$，$O_(p)$ 都是基本序；以及

(c) $O$ 是 Bass 序。

换言之，对于数域上四元数代数中的序，“基本”是一个局部性质，并且它等价于“Bass”。]

*证明.* 参见 Chari–Smertnig–Voight [CSV2019, Theorem 1.2]；该结果建立在 Eichler [Eic36, Satz 8] 关于 $F = QQ$ 情形的工作之上。$square$

#rem("24.5.11")[类似地，可以为一般 Dedekind 整环 $R$ 定义基本序，但前面的结果在如此一般的层次上尚未被证明。]

*24.5.12.* 在命题 24.5.8 的证明过程中，我们还建立了其他几个重要性质，现在将它们记录下来。设 $R$ 是局部环，$2 in R^times$，并且 $O$ 是一个约化分歧的 Bass 序（即基本序）。那么与 $O$ 相关的二次型相似于
$chevron.l -1, b, c chevron.r$，其中
$ord_p(b) = 1 le ord_p(c)$，因此乘法表 (24.5.9) 成立。唯一的上序 $O^round$ 满足
$[O^round : O]_R = p$，其相关的三元二次型为
$chevron.l -1, b, -c/b chevron.r$（见习题 24.13）。

#cor("24.5.13")[若 $O^round$ 不是遗传序，则
$((O^round | p)) = ((O | p))$。]

*证明.* 由于 $O^round$ 不是遗传序，我们不能有 $O$ 为极大序，所以
$((O | p)) = 1, 0, -1$。若 $((O | p)) = 1$，则 $O$ 是艾希勒序，其上序也都是艾希勒序。若 $((O | p)) = -1$ 且 $O^round$ 不是极大序，则由命题 24.4.7(b) 有
$((O^round | p)) = -1$。对于 $((O | p)) = 0$ 的情形，我们应用 24.5.12。$square$

我们可以将关于基本序的上述结果重新整理为关于其遗传闭包的另一种描述。

#prop("24.5.14")[设 $O$ 是判别式为 $op("discrd")(O)=frak(p)^n$ 的基本非遗传 $R$-序。假设 $2 in R^times$，并设 $S subset.eq O$ 是 $F$-代数 $K$ 中的一个极大 $R$-序。令 $J$ 为 $O$ 的遗传闭包的雅各布森根。则有以下结论。

(a) 若 $O$ 剩余不分歧，则 $O = S + J^m$，其中当 $B$ 分歧时 $m=n/2$，当 $B$ 分裂时 $m=n-1$。

(b) 若 $O$ 剩余分歧，则 $O = S + J^m$，其中 $m=n-1$。]

*证明.* 由第 24.3.7、24.5.12 和 24.5.12 节中对这些序的显式描述，通过归纳即可得出结论。另见 Brzezinski [Brz90, Proposition 1.12]。□

== 24.6　奇数特征巴斯序的树

作为本章的总结，我们绘出巴斯序包含关系的示意图。

设 $R$ 是剩余域有限且 $2 in R^times$ 的局部环。我们将剩余分裂情形（第 24.4.5 节）、剩余不分歧情形（第 24.4.9 节）以及剩余分歧情形（第 24.5.12 节）的根理想化链放在一起。由此得到的巴斯序之树见图 24.6.1。

#fig("24.6.1")[奇数特征剩余域上的局部巴斯序之树]

此图的每个顶点表示一个巴斯序的同构类；当且仅当两个顶点之间存在极小包含关系时，它们之间才有一条边。在每种情形下，这种包含关系由根理想化给出，但剩余分裂的序除外（此时根理想化会跨两级，跳过极小上序）。

关于 $2$ 是 $R$ 的一个一致元时的树，以及许多其他显式计算，见 Lemurell [Lem2011, §5] 和 Pacetti–Sirolli [PS2014, §5]。

== 习题

除非另有说明，设 $R$ 是 Dedekind 整环，$F = F r a c R$，且 $O subset.eq B$ 是四元数代数 $B$ 中的一个 $R$-序。

#exer("24.1")[证明每个艾希勒序 $O$ 都是 Gorenstein 序：直接计算并证明 $O^s h a r p$ 局部主。]

#exer("24.2")[证明 $codiff(O)$ 右可逆，当且仅当
$codiff(O)(codiff(O)^2)^s h a r p = O$；
并证明 $codiff(O)$ 左可逆，当且仅当
$(codiff(O)^2)^s h a r p codiff(O) = O$。

[提示：证明 $(codiff(O)^(-1))^s h a r p = codiff(O)^2$。]]

#exer("24.3")[▷设 $R$ 是局部环。证明若 $O$ 是一个 $R$-序且 $B$ 是除代数，则
$frac(O,frak(p)) in {1,0}$.]

#exer("24.4")[▷设 $R$ 是剩余域有限的局部环。回忆判别式二次型以及第 24.3.3 节中的广义 Kronecker 符号。

(a) 证明 $frac(O,frak(p)) = *$，当且仅当 $frac(Delta(alpha),frak(p))$ 对 $alpha in O$ 取遍 $-1,0,1$。

(b) 对 $epsilon = -1,0,1$，证明 $frac(O,frak(p)) = epsilon$，当且仅当 $frac(Delta(alpha),frak(p))$ 对 $alpha in O$ 取值于 ${0,epsilon}$。]

#exer("24.5")[▷设 $R$ 是局部环，并设 $O = R + frak(p)O'$，其中 $O'$ 是一个序。证明 $rad O = frak(p)O'$ 且 $O^n a t u r a l = O'$。[提示：仿照第 23.4.15 节论证。]]

#exer("24.6")[设 $Q: M arrow.r L$ 是一个三元二次模，且 $a$ 是一个分式理想。将扭曲记为 $a Q = Q tensor a: M tensor a arrow.r L tensor a^2$。证明存在双射 $Cl Q <arrow.r Cl a Q$，并由此得出双射 $Typ O <arrow.r Typ G o r(O)$，其中 $G o r(O)$ 是 Gorenstein 饱和。]

#exer("24.7")[(a) 证明若 $discrd(O)$ 是无立方因子的（即不存在 $R$ 的素理想 $frak(p)$ 使得 $frak(p)^3 | discrd(O)$），则 $O$ 是巴斯序。

(b) 证明存在一个（局部）Gorenstein 序 $O$，满足 $frac(O,frak(p)) = 0$，但不是巴斯序，且 $discrd(O) = frak(p)^4$。]

#exer("24.8")[设 $O$ 是 Gorenstein 序且 $frac(O,frak(p)) = 1$。令 $O'$ 为 $O$ 的遗传闭包。证明 $N_(B^times)(O) le N_(B^times)(O')$；并进一步证明当 $O$ 剩余不分歧时等号成立。]

#exer("24.9")[设 $R$ 是局部环，且 $O$ 是一个剩余分歧的四元数 $R$-序，它是 Gorenstein 序但不是巴斯序。令 $O^n a t u r a l$ 为包含 $O$ 的唯一极小序。证明 $f(O^n a t u r a l) = frak(p)$。[见 Brzezinski [Brz83a, Lemma 4.4]。]]

#exer("24.10")[设 $R$ 是满足 $2 in R^times$ 的局部环，并令 $Q = chevron.l -1,b,c chevron.r: R^3 arrow.r R$，其中 $0 < ord_(frak(p))(b) < ord_(frak(p))(c)$。令 $O = Cl_f^0(Q)$ 为其偶克利福德代数。证明
$frac(O,frak(p)) = frac(b,frak(p))$.]

#exer("24.11")[设 $R$ 是局部环，令 $O = M_2(R)$，令 $O_1$ 是水平为 $frak(p)^e$ 的标准艾希勒序，令 $O_2 = R + frak(p)^e O$。证明 $O_2 s u b s e t n e q O_1 s u b s e t n e q O$，$G o r(O_2) = O$，但 $G o r(O_1) = O_1$；由此得出 Gorenstein 饱和不一定是最小的 Gorenstein 上序。]

#exer("24.12")[设 $R$ 是局部环，令 $O$ 为水平 $frak(p)^e$ 的标准艾希勒序，其中 $e ge 2$。证明 $O$ 不包含任何作为整环的整闭二次 $R$-序（尽管 $O$ 包含 $R times R$）。]

#exer("24.13")[▷设 $R$ 是满足 $2 in R^times$ 的局部环。

(a) 证明（利用命题 24.5.8 的证明）$O$ 是满足 $frac(O,frak(p)) = 0$ 的局部巴斯序，当且仅当其对应的三元二次型与 $chevron.l -1,b,c chevron.r$ 相似，其中 $ord_(frak(p))(b) = 1 le ord_(frak(p))(c)$。

(b) 在 (a) 的情形下，证明极小上序 $O'$ 对应于三元二次型 $chevron.l -1,b,-c/b chevron.r$ 的相似类。]
