#import "../style.typ": *


= 第38章　四元数算术群

在本章中，我们将把对离散群的拓扑与几何解释应用到我们所关心的情形：四元数单位群。

== 38.1　▷有理四元数群

经典模群 $PSL_2(bb(Z))$（第35章）是如下得到的：

- 从矩阵代数 $M_2(bb(Q))$ 出发；
- 在其中寻找整元，得到序 $M_2(bb(Z))$；
- 取其单位群 $GL_2(bb(Z))$；最后
- 将注意力限制到富克斯群 $PSL_2(bb(Z))$，从而得到其在上半平面上由保定向等距变换给出的忠实作用。

使本书这一部分充满活力的奇妙之处在于：如果我们把 $M_2(bb(Q))$ 换成整体域上的四元数代数 $B$，同样的事情仍然成立！在本节中，我们先以自包含的方式推导出这一方案对于 $bb(Q)$ 上四元数代数的关键方面，然后在本章余下部分展开更一般的研究。

在第32.1节中，我们已经处理了四元数代数为定的情形，并找到了一个有限的单位群；因此现在取
$B = (a,b)/(bb(Q))$ 为不定四元数代数。不失一般性地（为方便叙述），我们还可假定 $a,b > 0$ 且 $a,b in bb(Z)$。称 $B$ 不定，意味着
$B tensor_(bb(Q)) bb(R) = (a,b)/(bb(R)) tilde.eq M_2(bb(R))$；通过左正则表示（式 (2.3.2)）的一个共轭，我们得到如下嵌入：

#eqn("38.1.1")[$ι: B arrow.r M_2(bb(R)), quad
  t + x i + y j + z k mapsto
  mat(
    t + x sqrt(a), (y + z sqrt(a)) sqrt(b);
    (y - z sqrt(a)) sqrt(b), t - x sqrt(a)
  )$]

这一嵌入并不唯一，但另一个嵌入将对应于在后面复合一个 $bb(R)$-代数自同构；根据斯科伦–诺特定理（推论 7.1.4），$M_2(bb(R))$ 的每个这样的自同构都由 $GL_2(bb(R))$ 中某个元素的共轭给出，因此我们可以选定一个嵌入并接受这一歧义。

令
$O := bb(Z) chevron.l i,j chevron.r = bb(Z) + bb(Z)i + bb(Z)j + bb(Z)k$，
则 $O subset.eq B$ 是一个序，并且 $ι_infinity(O) subset.eq M_2(bb(Z))$ 由式 (38.1.1) 中 $t,x,y,z in bb(Z)$ 的那些矩阵组成。按照上述方案，我们定义
$O^1 := { gamma in O^times : op("nrd")(gamma) = 1}$，

并令
$Gamma_1(O) := ι(O^1)/{plus.minus 1} subset.eq PSL_2(bb(R))$。

#lem("38.1.2")[
群 $Gamma_1(O) le PSL_2(bb(R))$ 是一个富克斯群。
]

回忆一下，富克斯群（定义 34.7.3）是 $PSL_2(bb(R))$ 的离散子群；由定理 34.2.1，富克斯群通过保定向等距变换在上半平面 $H^2$ 上适当地作用。

*证明.* 由于 $Gamma_1(O)$ 是一个群，只需找出一个包含 $1$ 且不含 $Gamma_1(O)$ 中其他元素的开邻域。取
$U = { plus.minus mat(g_11, g_12; g_21, g_22) in PSL_2(bb(R)) : abs(g_11 - 1), abs(g_12), abs(g_21), abs(g_22 - 1) < 1/2}$。

若 $gamma = (g_(i,j))_(i,j) in U sect Gamma_1(O)$，则
$abs(2(t - 1)) = abs(g_11 + g_22 - 2) le abs(g_11 - 1) + abs(g_22 - 1) < 1$，
以及
$abs(2 y sqrt(b)) = abs(g_12 + g_21) le abs(g_12) + abs(g_21) < 1$。
由于 $t,y in bb(Z)$，我们有 $t = 1$ 且 $y = 0$。于是
$abs(x sqrt(a)) = abs(g_11) < 1/2$，
$abs(z sqrt(a b)) = abs(g_12) < 1/2$。
又由于 $a,b,x,z in bb(Z)$ 且 $a,b > 0$，我们得到 $x = z = 0$，从而 $gamma = plus.minus 1$。$square$

如果 $B tilde.eq M_2(bb(Q))$，那么 $Gamma_1(O) = PSL_2(bb(Z))$，而我们已经对这一情形作过详细研究。因此从现在起，假设 $B not tilde.eq M_2(bb(Q))$，或者等价地，假设 $B$ 是 $bb(Q)$ 上的除法代数。

#prop("38.1.3")[
商 $Gamma_1(O) backslash H^2$ 是紧的。
]

这一命题类似于类集的有限性（见第17.5节），其证明同样受到数的几何的启发。我们将在主定理 38.4.3 中给出证明。

上述紧性结果蕴含了 $Gamma_1(O)$ 的一些良好性质；从基本域中可以读出这些性质（如第37.1节所述）。取 $z_0 in H^2$，使得其稳定子群平凡，即
$Stab_(Gamma_1(O))(z_0) = {1}$。那么由定理 37.1.12，狄利克雷域
$D = D(Gamma_1(O); z_0) = {z in H^2 : rho(z,z_0) le rho(gamma z,z_0) " 对所有 " gamma in Gamma_1(O)}$
是 $Gamma_1(O)$ 的一个闭的、局部有限的、边为测地线的基本域。

#cor("38.1.4")[
$D$ 是一个紧的有限边双曲多边形，而群 $Gamma_1(O)$ 是有限呈示的。
]

*证明.* 写 $Gamma = Gamma_1(O)$。由命题 38.1.3，$Gamma backslash H^2$ 是紧的，因此对于 $Gamma z in X(Gamma)$，距离 $rho(Gamma z_0, Gamma z)$ 是有界的。于是按照构造，狄利克雷域包含在一个有界集合中，因而是紧的。由于 $D$ 是局部有限的，我们得到仅有有限多个 $gamma in Gamma$ 使得 $gamma D sect D ne emptyset$。但这些元素的集合正是边配对元素，它们生成 $Gamma$（定理 37.3.1），所以 $D$ 只有有限条边，而 $Gamma$ 是有限生成的。于是 $D$ 只有有限个顶点，顶点循环关系的集合是有限的，并且这些关系生成所有关系（命题 37.3.14）。因此 $Gamma$ 是有限呈示的。$square$

若 $H_1,H_2 le G$，则称子群 $H_1,H_2$ 是可交换的，如果 $H_1 sect H_2$ 在 $H_1,H_2$ 中都具有有限指数。

*38.1.5.* 若 $Gamma le PSL_2(bb(R))$ 与 $Gamma_1(O)$ 可交换，则称 $Gamma$ 是一个算术富克斯群，其定义四元数代数为 $B$。这个定义与序 $O$ 的选择无关：另一个子序或包含它的超序都具有有限指数，因此相应的单位群也具有有限指数。

对于每个与 $Gamma_1(O)$ 可交换的富克斯群 $Gamma le PSL_2(bb(R))$，命题 38.1.3 与推论 38.1.4 的结论仍然成立：对于有限指数包含 $Gamma' le Gamma$，相应的映射
$Gamma' backslash H^2 arrow.r Gamma backslash H^2$
是有限对一的，所需性质可从一个商传递到另一个商。

这样，我们就完成了任务：从 $bb(Q)$ 上的一个不定四元数代数 $B$ 出发，构造了一个富克斯群 $Gamma_1(O)$，它推广了 $PSL_2(bb(Z))$ 并作用在上半平面上。在本章中，我们将继续进行更一般的构造（考虑数域上的不定四元数代数），并在本书余下部分研究其几何与算术性质。

== 38.2　来自四元数群的等距变换

在本章余下部分，我们研究由数域上四元数代数的单位群得到的离散群。始终设 $F$ 为一个具有 $r$ 个实位和 $c$ 个复位的数域，因此
$[F : bb(Q)] = r + 2c = n$。
设 $B$ 是 $F$ 上的一个四元数代数。

*38.2.1.* 假设 $B$ 在 $t$ 个实位处分裂，而在其余 $r-t$ 个实位处分歧，于是
$B arrow.r B_R := B tensor_(bb(Q)) bb(R) arrow.r M_2(bb(R))^t times quad H^(r-t) times quad M_2(bb(C))^c$。#footnote[此处的分解是在相应各位的乘积意义下理解的。]

令
$ι = (ι_1, dots, ι_(t+c)): B arrow.r M_2(bb(R))^t times M_2(bb(C))^c$
表示将式 (38.2.2) 与投影到矩阵环因子复合所得的映射。只要 $t+c > 0$，就有
$ι(B^times) subset.eq GL_2(bb(R))^t times GL_2(bb(C))^c$。

我们有 $t = c = 0$ 当且仅当 $F$ 是全实的且 $B$ 是全定的；在这种情况下，几何消失了，我们退化为考察有限的单位群（见第32.3节）。这一情形仍有更多内容可说，我们将在第41章关于模形式的背景下回到它。但在本书的这一部分，我们沿着几何的线索前进，因此

$"从现在起假设" t + c > 0$；#footnote[这也是说 $B$ 是不定的，或等价地，$B$ 满足艾希勒条件（定义 28.5.1）。]

*38.2.6.* 现在我们限制到一个通过保定向等距变换忠实作用的子群。回忆
$F^times_(>0) = {x in F^times : v(x) > 0 " 对所有实位 " v}$
是 $F$ 的全正元素群。令
$B^times_(>0) := {alpha in B^times : op("nrd")(alpha) in F^times_(>0)}$
为 $B$ 的约化范数全正的单位群。由于对所有 $a in F^times$ 都有
$op("nrd")(a) = a^2 in F^times_(>0)$，
所以 $F^times subset.eq B^times_(>0)$。令
$P B^times_(>0) := B^times_(>0)/Z(B^times_(>0)) = B^times_(>0)/F^times$
为关于中心的商；于是 $ι$ 诱导出一个包含关系
$P iota(B^times_(>0)) subset.eq PSL_2(bb(R))^t times PSL_2(bb(C))^c$。
（这里 $PSL_2(bb(C)) tilde.eq PGL_2(bb(C))$，而
$PGL_2^+(bb(R)) tilde.eq PSL_2(bb(R))$，其中通过行列式进行了缩放。）因此，群 $P iota(B^times_(>0))$ 在
$H := (H^2)^t times (H^3)^c$
上通过分式线性变换忠实地从左作用，并且作用是保定向等距变换（定理 33.3.14 与 36.2.14）；也就是说，
$P iota(B^times_(>0)) subset.eq op("Isom")^+(H)$。

#rem("38.2.11")[
同样可以考虑 $P iota(B^times) subset.eq op("Isom")(H)$。事实上，
$PSL_2(bb(R))^t times PSL_2(bb(C))^c tilde.eq op("Isom")^+((H^2)^t) times op("Isom")^+((H^3)^c) subset.eq op("Isom")^+(H)$
是保持每个因子并保持定向的等距变换子群。完整的群 $op("Isom")(H)$ 还包含更多等距变换：置换同类因子是一种等距变换；加入这些变换后，我们得到群同构
$op("Isom")(H) tilde.eq (op("Isom")(H^2)^t times op("Isom")(H^3)^c) s e divides i r e c t.product (S_t times S_c)$。
]

其中 $S_m$ 表示对称群。由于 $op("PSL")_2(bb(R)) ≃ op("Isom")^+ (bb(H)^2) ≤ op("Isom")(bb(H)^2)$ 的指数为 $2$，而在 $bb(H)^3$ 上也同样如此，我们得到
$[op("Isom")(cal(H)):op("PSL")_2(bb(R))^t times op("PSL")_2(bb(C))^c]=2^(t+c)t!c!$。

保向子群 $op("Isom")^+(cal(H)) ≤ op("Isom")(cal(H))$ 的指数为 $2$；例如，它包含在两个分量中反转方向、在其余分量中保向的元素；如果在两个分量 $bb(H)^2$ 中反转方向，那么所得等距变换整体保向，但在这两个分量中并非全纯。

== 38.3　离散性

现在我们来寻找离散子群。

*38.3.1.* 令 $R=Z_F$ 为 $F$ 的整数环，并令 $O subset B$ 为一个 $R$-序。令
#eqn("38.3.2")[$O^1 := {gamma in O^times : nrd(gamma)=1} ≤ O^times$]
为约化范数为 $1$ 的单位子群，并令
#eqn("38.3.3")[$P O^1 := O^1/Z(O^1)=O^1/{±1}, quad Gamma_1(O):=P iota(O^1)$]
那么由式 (38.2.10)，有 $Gamma_1(O)<op("Isom")^+(cal(H))$。

#defn("38.3.4")[若子群 $Gamma≤op("Isom")^+(cal(H))$ 与某个四元数代数 $B$ 及其序 $O subset.eq B$ 所对应的 $Gamma_1(O)$（相对于某个嵌入 $iota$）可公度，则称 $Gamma$ 为算术群。]

若 $Gamma$ 与某个序 $O$ 所对应的 $Gamma_1(O)$ 可公度，那么它也与任意其他序 $O'$ 所对应的 $Gamma_1(O')$ 可公度，因为任意两个序的 $R$-指数有限，因而指数有限。所以我们也可以同一个固定的序（例如极大序）比较。算术群这一类特别包含我们最初研究的四元数单位群，也包含其他一些重要的群（包括子群以及有限指数的离散超群）。

#rem("38.3.5")[算术群还有一种更一般的定义，而该定义可以归结为这里给出的定义；见第 38.5 节。]

我们马上证明算术群是离散的。为此，需要两个简短的引理。

#lem("38.3.6")[设 $K,X$ 为豪斯多夫拓扑空间，并假设 $K$ 紧致。令 $pi:K times X arrow.r X$ 为投影，且令 $Y subset.eq K times X$ 离散且闭。则 $pi(Y) subset.eq X$ 离散。

]

*证明.* 首先，$Y$ 没有极限点：$Y$ 的极限点若存在，就属于 $Y$；但 $Y$ 是离散的，所以其中每个点都是孤立点。由同样的理由，$Y$ 的每个子集也都是（离散且）闭的：该子集的极限点也会是 $Y$ 的极限点。

现在令 $x in pi(Y)$，并令 $Y_x=Y setminus pi^(-1)(x)$。则 $Y_x subset.eq K times X$ 是闭集。因此，$(K times X) setminus Y_x$ 是开集且包含 $K times {x}$；由管状引理，它包含一个开集 $K times U$。于是 $U$ 是 $x$ 的所需邻域。□

#lem("38.3.7")[设 $G$ 为豪斯多夫拓扑群，且 $H≤G$ 为离散子群。则 $H$ 是闭的。

]

*证明.* 由于 $H$ 离散，存在单位元 $1$ 的一个邻域 $U$，使得 $U c a p H={1}$。此外，存在邻域 $V subset.eq U$，使得 $V^(-1)V subset.eq U$（乘法与取逆连续，见习题 12.4）。

我们证明 $G setminus H$ 是开集。对 $x in G$，$x V$ 是包含 $x$ 的开邻域。若 $h,h' in x V c a p H$，则 $x^(-1)h,x^(-1)h' in V$，于是
$(x^(-1)h)^(-1)(x^(-1)h')=h^(-1)h' in V^(-1)V subset.eq U$。
根据 $U$ 的假设，必有 $h^(-1)h'=1$，所以 $h=h'$。因此 $x V$ 至多包含 $H$ 中的一个元素。由于 $G$ 是豪斯多夫的，当 $x in.not H$ 时，如果有必要，我们可以缩小 $V$，使得 $x V c a p H=emptyset$，这正是所需。□

#prop("38.3.8")[设 $Gamma≤op("Isom")^+(cal(H))$ 为算术子群。则 $Gamma$ 是离散的。

]

*证明.* 只需对 $Gamma=Gamma_1(O)$ 证明命题，因为可公度群之间的离散性保持不变（它们在交集中的指数有限）。

由 17.7.6，映射 $O arrow.r B_R$ 的像（见式 (38.2.2)）是离散的：我们利用坐标进行了论证，并注意到 $R=Z_F arrow.r F_R$ 是离散的。因此，限制映射所得的像
#eqn("38.3.9")[$O^1 arrow.r B_R^1 ≃ (bb(H)^1)^(r-t) times op("SL")_2(bb(R))^t times op("SL")_2(bb(C))^c$]
也是离散的。此外，由于 $bb(H)^1$ 紧致，根据引理 38.3.6 和 38.3.7，将 $O^1 arrow.r op("SL")_2(bb(R))^t times op("SL")_2(bb(C))^c$ 的像投影得到的像是离散的。（进一步的投影不再是离散的；见习题 38.2。）□

*38.3.10.* 群 $Gamma_1(O)$ 是富克斯群，当且仅当 $t=1$ 且 $c=0$；也就是说，$F$ 是全实域，且 $B$ 在除一个实位以外的所有实位处分歧。群 $Gamma_1(O)$ 是克莱因群，当且仅当 $t=0$ 且 $c=1$；也就是说，$F$ 恰有一个复位，且 $B$ 在所有实位处分歧。

与富克斯群和克莱因群的情形类似，离散群还可以用以下若干等价刻画来描述。（良好轨形的概念见定义 34.8.10。）

#prop("38.3.11")[设 $Gamma≤op("Isom")^+(cal(H))$ 为子群。以下条件等价：

(i) $Gamma$（赋予子空间拓扑）是离散的；

(ii) 对所有 $z in cal(H)$，都有 $op("card")(op("Stab")_Gamma(z))<infinity$，并且存在 $z$ 的一个开邻域 $U$，使得 $gamma U c a p U ne emptyset$ 蕴含 $gamma in op("Stab")_Gamma(z)$；

(iii) 对所有紧子集 $K subset.eq cal(H)$，只有有限多个 $gamma in Gamma$ 满足 $K c a p gamma K ne emptyset$；以及

(iv) 对所有 $z in cal(H)$，轨道 $Gamma z subset.eq cal(H)$ 是离散的，且 $op("card")(op("Stab")_Gamma(z))<infinity$。

此外，若这些等价条件成立，则商空间 $Gamma backslash cal(H)$ 具有维数 $m=2t+3c$ 的良好黎曼轨形结构，并且商映射
$pi:cal(H) arrow.r Gamma backslash cal(H)$
在所有满足 $op("Stab")_Gamma(z)={1}$ 的点 $z$ 处都是局部等距。

]

*证明.* 当 $t=0$ 或 $c=0$ 时，我们已在命题 34.7.2 和 36.4.1 中证明此结论；一般情形的证明类似。□

== 38.4　紧致性与有限生成

现在我们来考察算术群的其他性质。重新回顾记号：令 $Gamma≤op("Isom")^+(cal(H))$ 为由四元数代数 $B$ 得到的算术群。

*38.4.1.* 由矩阵环情形 $B=M_2(F)$ 得到的算术离散群尤其重要：它们包括 $F=Q$ 时得到的经典模群 $Gamma=op("PSL")_2(Z)$（我们已在第 35 章研究过），也包括 $F=Q(i)$ 时得到的皮卡群 $Gamma=op("PSL")_2(Z[i])$（我们已在第 36.6 节考察过），以及更一般的比安奇群。令 $B=M_2(F)$。那么必有 $r=t$（矩阵环本身已经分裂！），因此 $cal(H)=(cal(H)^2)^r times (cal(H)^3)^c$，而式 (38.2.3) 中的嵌入 $iota$ 有如下简单描述：
#eqn("38.4.2")[$iota:M_2(F) arrow.r M_2(F_R) ≃ M_2(R)^r times M_2(C)^c, quad alpha=mat(a,b;c,d) mapsto (mat(a_v,b_v;c_v,d_v))_v$]
其中矩阵按分量嵌入，分量由 $F$ 的阿基米德位 $v$ 标记。

关于 $Y(Gamma)$ 的紧化已有大量论述；遗憾的是，若要完整讨论这一重要课题，就会离题太远：由此得到的群在若干方面都与 $B$ 为除代数的情形不同。

本节以下内容均假设 $B$ 为除代数。

令 $X(Gamma):=Gamma backslash cal(H)$ 为商空间，它是一个良好的黎曼轨形。

#thm("38.4.3", title: [主定理（Hey）])[轨形 $X(Gamma)$ 是紧致的。

]

*证明.* 我们遵循 Zassenhaus [Zas72, §1]；另见 Kleinert [Klt2000, Theorem 1.1]。

首先，群 $Gamma$ 与某个 $R$-序 $O$ 所对应的 $iota(O^1)$ 可公度；通过有限指数映射进行比较后，可以假设 $Gamma=Gamma_1(O)$。

其次，我们断言，只需证明 $O^1 backslash B_R^1$ 是紧致的。确实，回顾式 (38.3.9)，有
$O^1 arrow.r B_R^1 ≃ (bb(H)^1)^(r-t) times op("SL")_2(bb(R))^t times op("SL")_2(bb(C))^c$。

由对称空间模型（式 (34.6.3) 和 (36.3.14)），我们有同胚
$op("SL")_2(bb(R))/op("SO")(2) arrow.r cal(H)^2$
以及
$op("SL")_2(bb(C))/op("SU")(2) arrow.r cal(H)^3$。

因此，连续投影映射
$O^1 backslash B_R^1 arrow.r Gamma backslash cal(H)=Y(Gamma)$
的纤维为
$(bb(H)^1)^(r-t) times op("SO")(2)^t times op("SU")(2)^c$，
所以这些纤维紧致，断言得证。

现在由式 (38.2.2)，有
$O arrow.r B_R ≃ M_2(bb(R))^t times bb(H)^(r-t) times M_2(bb(C))^c$。


选择 $B_R$ 的一个 $R$-基，得到 $B_R≃R^(4n)$；在标准度量下，这使 $O≃Z^(4n)$ 具有欧几里得格结构（但不唯一）。令 $X subset.eq B_R$ 为紧致、凸且对称的子集，并满足
$vol(X)>2^(4n)op("covol")(O)$。（该余体积的精确值在论证中不会用到；而且它取决于欧几里得结构的选择；所有此类结构都会给出相同的拓扑。）因此，由闵可夫斯基凸体定理（定理 17.5.5），存在非零的 $alpha in O c a p X$。此外，对所有 $g=(g_v)_v in B_R^1$，都有
$vol(g X)=vol(X)$，
因为 $product_v det(g_v)=1$；而 $g X$ 仍是紧致、凸且对称的，所以同理存在非零的 $alpha_g in O c a p g X$。

我们将证明商空间 $O^1 backslash B_R^1$ 是序列紧的。为此，令 $(g_n)$ 为 $B_R^1$ 中的一个序列。由上一段可知，存在 $alpha_n in O$，使得 $alpha_n=g_n x_n$，其中 $x_n in X$ 且 $x_n$ 非零。由于 $X$ 紧致，我们可以取一个子列，使得 $x_n arrow.r x in X$ 收敛。

约化范数 $nrd:B arrow.r F$ 经扩张后给出连续函数 $nrd:B_R arrow.r F_R$。由于 $X subset.eq B_R$ 有界，$nrd(X) subset.eq F_R$ 也有界。但
$nrd(alpha_n)=nrd(g_n)nrd(x_n)=nrd(x_n) in nrd(X)$，
而取值 $nrd(alpha_n) in nrd(O) subset.eq Z_F$ 落在一个离散子集中，因此 $nrd(alpha_n)$ 只有有限种可能。此外，左理想 $I_n=O alpha_n$ 满足
#eqn("38.4.4")[$N(I_n)=N_(F|Q)(nrd(I_n))^2=N_(F|Q)(nrd(alpha_n))^2$]
且其范数有界，所以由引理 17.7.26，$I_n$ 只有有限种可能。因此，根据抽屉原理并取子列后，可以假设对所有 $n$ 都有 $I_n=O alpha_n=O alpha_1$ 且 $nrd(alpha_n)=nrd(alpha_1)$。于是对所有 $n$，都有 $alpha_n=gamma_n alpha_1$，其中 $gamma_n in O^1$。

最后注意，由于 $B$ 是除代数，
$nrd(x_n)=nrd(alpha_n)=nrd(alpha_1) ne 0$，
因此
$x_n^(-1)=overline(x_n)nrd(x_n)^(-1)=overline(x_n)nrd(alpha_1)^(-1) arrow.r overline(x)nrd(alpha_1)^(-1)=x^(-1)$
收敛。因此
$gamma_n^(-1)g_n=gamma_n^(-1)alpha_n x_n^(-1)=alpha_1x_n^(-1) arrow.r alpha_1x^(-1)$
也收敛。由此，商空间 $O^1 backslash B_R^1$ 是序列紧的，因而是紧致的。□

#rem("38.4.5")[主定理 38.4.3 是 Hey [Hey29, Hilfssatz 4] 在她 1929 年的博士论文中证明的（另见注 29.10.24），当时考虑的是 $B$ 为 $Q$ 上的除代数的情形。特别地，无需假设 $B$ 是中心的；因此，狄利克雷单位定理也作为推论包含在其中：见习题 38.6。

在讨论阿代尔陪集空间的分解之后，我们还将看到，Hey 定理实质上直接来自 Fujisaki 引理（主定理 27.6.14）：见定理 38.7.21。]

#thm("38.4.6")[群 $Gamma$ 是有限生成的。]

*证明.* 取 $x_0 in X(Gamma)$，使得 $op("Stab")_Gamma(x_0) = {1}$。由定理 37.4.18，狄利克雷区域 $Delta = Delta(Gamma; x_0)$ 是 $Gamma$ 的局部有限基本集。由主定理 38.4.3，$X(Gamma)$ 紧致，因此 $Delta$ 也紧致。由于 $Delta$ 局部有限，我们得出仅有有限多个 $gamma in Gamma$ 满足 $gamma Delta sect Delta ne emptyset$。再由定理 37.4.2，群 $Gamma$ 由这类元素生成，因此 $Gamma$ 是有限生成的。□

#rem("38.4.7")[事实上，$Gamma$ 是有限表示的。类似于命题 37.3.14 的论证表明，当 $gamma ne gamma'$ 时，非空子集 $Delta sect gamma Delta sect gamma' Delta$ 的轨道给出一组有限的生成关系（这是顶点循环关系的推广）；参见例如 Raghunathan [Rag72, Theorem 6.15]。]

== 38.5　∗算术群：更一般的情形

本节简要讨论算术群的更一般定义，并说明它们可归约为上文给出的“工作定义”（定义 38.3.4）。与上文一样，设 $F$ 为一个数域。

*38.5.1.* 设 $G le GL_(n,F)$ 是一个线性代数群，即由 $F$ 上关于矩阵元素及行列式逆的多项式方程定义的 $GL_(n,F)$ 子群簇。等价地，$G$ 是一个 $F$ 上的仿射簇，配备单位、乘法与取逆态射，从而具有群簇结构。我们称子群
$
Gamma le G(F_infinity) = product_(v | infinity) G(F_v) le product_(v | infinity) GL_n(F_v)
$
是算术的（作为 $G(F_infinity)$ 的子群），如果它与 $G(Z_F)$ 可公度。算术群的这一概念由 Borel [Bor62, Bor69] 作了重要发展。

*38.5.2.* 设 $B$ 是 $F$ 上的一个四元数代数。由正则表示，存在一个嵌入 $rho: B arrow.r M_4(F)$，如习题 2.11 所示。因此 $B^times le GL_4(F)$，且其像由明确的多项式方程描述（习题 38.5）。所以存在一个线性代数群 $G le GL_(4,F)$，使得 $G(F) tilde.eq B^times$。对 $B^1 le SL_4(F)$ 也有类似结论。

#lem("38.5.3")[设 $B$ 是一个四元数代数，$O subset.eq B$ 是一个序。若群 $Gamma$ 与 $Gamma_1(O)$ 可公度，则 $Gamma$ 按 38.5.1 的意义是算术群。]

*证明.* 应用 38.5.2，得到 $rho: B arrow.r M_4(F)$，通过适当的多项式方程将 $B^1 tilde.eq G(F) le GL_4(F)$ 实现为一个线性代数群。在此嵌入下，$O := rho(B) sect M_4(Z_F)$ 是一个 $Z_F$-序，因而 $O^1 tilde.eq G(Z_F)$，并且 $product_v G(F_v) tilde.eq product_v B_v^1$，这正是定义所要求的。□

根据定义 38.3.4，我们现在考虑反过来的问题：更一般的定义在何种条件下会导出二阶矩阵群的离散子群？

*38.5.4.* 设 $G$ 是 $F$ 上的线性代数群，并假设 $G_F tilde.eq GL_(2,F)$，这样便有可能得到与上文所讨论的类似的离散对称群。（若要完整处理，我们还应考虑 $SL_2$ 以及群 $PGL_2$，但论证类似。）此时称 $G$ 是代数群 $GL_2$ 的一个 $F$-形式。

#lem("38.5.5")[设 $G$ 是 $GL_2$ 的一个 $F$-形式。则存在一个 $F$ 上的四元数代数 $B$，在 $F$-代数同构意义下唯一，使得 $G(F) tilde.eq B^times$。]

*证明.* 这是非阿贝尔伽罗瓦上同调中的一个基本结果；证明它会使我们离题太远，故不在此给出：参见例如 Milne [Milne2017, Theorem 20.3.5]，更一般地参见 Serre [Ser79, Chapter X]。□

引理 38.5.5 说明，更一般的算术群概念并不会在我们的四元数定义之外带来任何新内容。

#rem("38.5.6")[在这一背景下，有一个推广主定理 38.4.3 的紧致性判据（由 Godement 猜想）：$G(R)$ 的离散子群是余紧的，当且仅当 $G$ 的单位连通分支的约化部分在 $F$ 上是非迷向的。若 $G$ 是半单群，则余紧性等价于要求 $G(F)$ 的每个元素都是半单的。这个判据由 Borel–Harish-Chandra [BHC62] 和 Mostow–Tamagawa [MT62] 证明；Godement [God62]（与 Weil 合作）扩展了 Mostow–Tamagawa 的方法，并通过直接在阿代尔群上工作简化了证明。另见 Platonov–Rapinchuk [PR94, §4.5]。]

== 38.6　∗从伊代尔角度看模曲线

我们已经看到，伊代尔方法既能在概念上简化问题，也能在计算上带来便利。上文定义的四元数群自然也适用于这一视角，我们将在最后两节对此加以说明。作为动机，本节先从伊代尔的角度重新考察经典模曲线。

*38.6.1.* 回忆一下，$QQ$ 的阿代尔分解为有限部分与无限部分：
$
bb(A)_QQ = bb(A)_(QQ,f) times RR.
$
设 $B = M_2(QQ)$。那么
$
bb(A)_B = M_2(bb(A)_QQ) = M_2(bb(A)_(QQ,f)) times M_2(RR) = bb(A)_(B,f) times B_infinity.
$
序 $O = M_2(ZZ)$ 是 $B$ 中的极大序，而其阿代尔序为 $hat(O) = M_2(hat(ZZ)) subset.eq M_2(bb(A)_(QQ,f))$。（我们已经看到，$B = M_2(QQ) le bb(A)_B = M_2(bb(A)_QQ)$ 是离散嵌入，且商 $B backslash bb(A)_B$ 紧致；与阿代尔商 $F backslash bb(A)_F$ 本身一样，这个例子并不十分有趣。）

类似地，有
#eqn("38.6.2")[$bb(A)_B^times = GL_2(bb(A)_QQ) = bb(A)_(B,f)^times times B_infinity^times = GL_2(bb(A)_(QQ,f)) times GL_2(RR).$]

强逼近的一个关键结论——不过在此情形下很容易证明（引理 28.2.4）——是
#eqn("38.6.3")[$B^times backslash bb(A)_B^times / hat(O)^times = GL_2(QQ) backslash GL_2(bb(A)_(QQ,f)) / GL_2(hat(ZZ)) = {1}$]
是平凡的：每个非零可逆分式右 $M_2(ZZ)$-理想都是主理想，或者等价地，$QQ^2$ 中的每个 $ZZ$-格都有一组基。

这一描述固然优美，却遗漏了实位；把它加回来，我们便能恢复阿基米德结构。

*38.6.4.* 投影映射
$
GL_2(bb(A)_QQ) = GL_2(bb(A)_(QQ,f)) times GL_2(RR) arrow.r GL_2(bb(A)_(QQ,f))
$
诱导出连续投影
$
GL_2(QQ) backslash GL_2(bb(A)_QQ) / GL_2(hat(ZZ))
arrow.r
GL_2(QQ) backslash GL_2(bb(A)_(QQ,f)) / GL_2(hat(ZZ)) = {1}
$
其中最后一个等号由式 (38.6.3) 得出。因此，$GL_2(bb(A)_QQ)$ 的每个元素在这个双陪集中的代表元都可以写成 $(1, alpha_infinity)$，其中 $alpha_infinity in GL_2(RR)$；而 $alpha_infinity$ 在下述群对 $(gamma, mu) in GL_2(QQ) times GL_2(hat(ZZ))$ 的作用下确定：
$
gamma (1, alpha_infinity) mu = (gamma mu, gamma alpha_infinity) = (1, alpha'_infinity)
$
因此 $gamma = mu^(-1) in GL_2(QQ) sect GL_2(hat(ZZ)) = GL_2(ZZ)$，并由左侧作用。换言之，我们有一个双射
#eqn("38.6.5")[$GL_2(QQ) backslash GL_2(bb(A)_QQ) / GL_2(hat(ZZ)) arrow.l.r GL_2(ZZ) backslash GL_2(RR).$]

*38.6.6.* 对商 $GL_2(ZZ) backslash GL_2(RR)$，我们现在已经很熟悉了！我们曾详细研究过与之相关的商 $SL_2(ZZ) backslash SL_2(RR)$：由对称空间描述，我们有一个等距映射
#eqn("38.6.7")[$SL_2(RR) / SO(2) arrow.r H^2,quad g SO(2) mapsto g i.$]
类似地，我们得到一个双射
#eqn("38.6.8")[$GL_2(RR) / (RR^times SO(2)) arrow.r H^2_+-tilde.eq bb(C) setminus bb(R).$]
（任何负行列式矩阵都会交换上、下半平面，因此我们仍得到一个双射。）于是对左侧取 $GL_2(ZZ)$ 的商，得到如下等同：
#eqn("38.6.9")[$Y(1) = PSL_2(ZZ) backslash H^2 = GL_2(ZZ) backslash GL_2(RR) / (RR^times SO(2))$]
其中用到了式 (38.6.7)；由此我们再次得到在第 35.1 节讨论过的经典模曲线。（在第 40.1 节中，我们还会看到这一空间的另一种描述：$Y(1)$ 参数化复格 $Lambda subset.eq bb(C)$，模去 $bb(C)^times$ 的缩放。）

将式 (38.6.9) 与式 (38.6.5) 合并，得到
#eqn("38.6.10")[$Y(1) arrow.l.r GL_2(ZZ) backslash H^2_+$]$
arrow.l.r GL_2(ZZ) backslash GL_2(RR) / (RR^times SO(2))$
$
arrow.l.r (GL_2(QQ) backslash GL_2(bb(A)_(QQ,f)) / GL_2(hat(ZZ))) / (RR^times SO(2))$
$
= GL_2(QQ) backslash (GL_2(bb(A)_(QQ,f)) / GL_2(hat(ZZ)) times GL_2(RR) / (RR^times SO(2)))$
$
= bb(A)_B^times backslash (bb(A)_(B,f)^times / hat(O)^times times B_infinity^times / K_infinity)$
$
= bb(A)_B^times backslash bb(A)_B^times / K.$
最后一行中，我们引入记号 $K_infinity := RR^times SO(2)$ 和 $K := hat(O)^times times K_infinity$，以便更清楚地理解这个双陪集。追踪所有映射可知，这个双射将 $z in H^2_+$ 映到 $(1, alpha) in GL_2(bb(A)_(QQ,f)) times GL_2(RR)$ 的等价类，其中 $z = alpha i$。请注意，式 (38.6.10) 右侧的表达式具有很好的对称性。

#rem("38.6.11")[这样，我们就把经典商空间包裹进了伊代尔之中。这种双陪集化（一个美妙而庞大的词）为描述更一般的四元数算术群所得到的轨形商提供了一种统一方式：尤其是，用双陪集的语言，类数问题会更加清晰。另一方面，这种语言并不总能呈现几何结构，因此本书同时采用了这两种方法。]

== 38.7　∗双陪集

本节将用伊代尔双陪集描述四元数轨形。我们沿用 38.2.1、38.2.6 和 38.3.1 中的记号。特别地，$F$ 是一个有 $r$ 个实位和 $c$ 个复位的数域，$B$ 是 $F$ 上的四元数代数，在 $t$ 个实位处分裂，且 $t + c > 0$；我们有一个嵌入
$
iota: B arrow.r M_2(RR)^t times M_2(CC)^c.
$

我们定义了
$
H = (H^2)^t times (H^3)^c
$
其中，也可以由对称空间分解写成
$
H^2 arrow.l.r SL_2(RR) / SO(2)
quad "和" quad
H^3 arrow.l.r SL_2(CC) / SU(2).
$
类似地，定义
$
H_+ = (H^2_+)^t times (H^3)^c,
$
其中同样有
$
H^2_+ arrow.l.r GL_2(RR) / (RR^times SO(2))
quad "和" quad
H^3 arrow.l.r GL_2(CC) / (CC^times SU(2)).
$ (38.7.1)

本章中，我们一直研究与 $Gamma_1(O) = P_iota(O^1)$ 可公度的群 $Gamma le op("Isom")^+(H)$。为了使用伊代尔方法，我们将注意力限制在能够用伊代尔方式定义的这类群上：它们就是同余子群。

#defn("38.7.2")[设 $M$ 为非零理想。令
$
O(M) := { alpha in O : alpha in R + M O }.
$

级为 $M subset.eq R$ 的主同余子群是
$
Gamma(M) = Gamma_1(O(M)) := P_iota(O(M)_1) le op("Isom")^+(H),
$
它由 $O(M)$ 中范数为 $1$ 的单位得到。

与 $Gamma_1(O)$ 交换子群的群 $Gamma$ 若包含某个 $Gamma(M)$，则称为同余子群。

同余子群由（有限多个）同余条件定义。设 $overline(Gamma)$ 是 $Gamma$ 关于 $B^times$ 上拓扑的闭包；注意，$1$ 的一个基本开邻域系由主同余子群的像给出。

#lem("38.7.3")[设 $Gamma$ 与 $Gamma_1(O)$ 交换子群。那么
$
Gamma c a p B^times = overline(Gamma)
$
当且仅当 $Gamma$ 是同余子群。]

]

*证明.* 群 $overline(Gamma)$ 是 $B^times$ 的闭子群，并且与紧开子群 $Gamma(1)$ 交换子群，因而 $overline(Gamma)$ 也是紧开子群。根据 $B^times$ 上拓扑的定义，$overline{Gamma} := Gamma c a p B^times$ 是包含 $Gamma$ 的最小同余群，并且 $overline{Gamma}$ 以有限指数包含 $Gamma$。因此，$Gamma$ 是同余子群，当且仅当 $Gamma = overline(Gamma)$。$quad □$

从现在起，设 $Gamma$ 是同余子群。

#rem("38.7.4")[一般而言，我们可以使用算术群 $Gamma$ 的同余闭包 $overline(Gamma) := Gamma c a p B^times ge Gamma$。]

*38.7.5.* 根据 (38.6.10) 与 (38.7.1)，令
$
K_infinity := product_(v | infinity) K_v,
$
其中
#eqn("38.7.6")[$K_v :=
cases(
  RR^times times H^1 & "若" v "为实位且在" B "处分歧；",
  RR^times times SO(2) & "若" v "为实位且在" B "处分裂；",
  CC^times times SU(2) & "若" v "为复位。"
)
$]


群 $K_v$ 是一个极大紧子群与中心的扩张。于是令
$
K := Gamma times K_infinity
$
并考察双陪集空间
#eqn("38.7.7")[$Y_"Sh"(Gamma) := B^times backslash B^times / K,$]
其中 $B^times$ 通过左乘（在对角嵌入下）作用于 $B^times$，而 $K$ 通过右乘作用于
$
B^times_infinity = B^times times B^times_infinity.
$

式 (38.7.7) 简洁明了，也具有良好的推广性，但我们还想知道它具体是什么样的。代入 (38.7.1)，有
$
B^times_infinity / K_infinity = H^p l u s m i nu s,
$
从而
#eqn("38.7.8")[$Y_"Sh"(Gamma) = B^times backslash ((B^times / Gamma) times H^p l u s m i nu s),$]
其中 $B^times$ 通过 $iota$ 作用在 $H^p l u s m i nu s$ 上，并通过左乘作用在 $B^times / Gamma$ 上。由于这种作用应当不会引起混淆，去掉括号后我们写作
$
Y_"Sh"(Gamma) = B^times backslash (B^times times H^p l u s m i nu s) / Gamma.
$

#defn("38.7.9")[我们称 $Y_"Sh"(Gamma)$ 为级为 $Gamma$ 的四元数 Shimura 轨形。]

定义 38.7.9 解释了下标 $S h$ 的含义。我们立即说明为何使用“轨形”这一名称；此外，我们将看到该空间可能不连通，并将其写成连通分支的并。

*38.7.10.* 根据弱逼近定理，存在元素 $alpha in B^times$，使得 $nrd(alpha)$ 在 $B$ 的各个分裂实位处具有任意可能的实符号。因此
#eqn("38.7.11")[$Y_"Sh"(Gamma) = B^times_(>0) backslash (B^times times H) / Gamma.$]

*38.7.12.* 存在一个自然的（连续）投影映射
#eqn("38.7.13")[$Y_"Sh"(Gamma) arrow.r B^times_(>0) backslash B^times / Gamma.$]

回忆 $t + c > 0$，且 $B$ 是不定的。因此，强逼近定理（如推论 28.6.8）蕴含双射
#eqn("38.7.14")[$nrd : B^times_(>0) backslash B^times / Gamma
  arrow.r F^times_(>0) backslash F^times / nrd(Gamma)
  =: Cl^+_(G(Gamma))(R).$]

因此，$Cl^+_(G(Gamma))(R)$ 是与群 $Gamma$ 相关的 $F$ 的一个（严格）类群；作为这样的类群，它是一个有限阿贝尔群，并且满射到严格类群 $Cl^+(R)$。

*38.7.15.* 由 38.7.12，空间 $Y_"Sh"(Gamma)$ 是由群 $Cl^+_(G(Gamma))(R)$ 编号的有限多个连通分支的不交并。我们如下明确识别这些连通分支。

令理想 $b subset.eq R$ 取遍 $Cl^+_(G(Gamma))(R)$ 的一组代表元，并令
$
b^"ad" := b tensor_Z Z^"ad"
$
为它们的阿代尔化；于是对于每个 $b$，存在 $beta in R$ 生成 $b$，从而
$
beta R c a p R = b.
$

为简单起见，对平凡类的代表元取 $b = R$ 与 $b = 1$。

由映射 (38.7.14) 的满射性，对每个 $b$，存在 $beta in B^times$ 使得
$
nrd(beta) = b.
$
因此
#eqn("38.7.16")[$Y_"Sh"(Gamma)
 = union_(b) B^times_(>0) backslash (beta B? Gamma times H).$]

对于每个 $b$，令
#eqn("38.7.17")[$Gamma_b := beta Gamma beta^(-1) c a p B^times_(>0).$]

于是有自然双射
#eqn("38.7.18")[$B^times_(>0) backslash (beta Gamma times H)
  <arrow.r Gamma_b backslash H,
quad quad
(beta Gamma, z) mapsto z.$]

令
$
Y(Gamma_b) := Gamma_b backslash H,
$
我们看到，每个 $Y(Gamma_b)$ 都是维数为 $2t + 3c$ 的连通轨形。对于平凡类，简记
$
Y(Gamma) = Y(Gamma_(1)).
$
将这些空间合在一起，得到
#eqn("38.7.19")[$Y_"Sh"(Gamma) = d i s j o op("int")-union_(b) Y(Gamma_b),$]
这是连通轨形的不交并。

#rem("38.7.20")[当 $c = 0$，即 $F$ 为全实域时，根据 Shimura [Shi67] 与 Deligne [Del71] 的工作，$Y_"Sh"(Gamma)$ 可以自然地赋予定义在某个数域上的代数簇结构；在此情形下，我们将 $Y_"Sh"(Gamma)$ 提升称为四元数 Shimura 簇。Shimura 簇理论既广博又深刻——参见 Milne [Milne-SV] 及其中的参考文献。我们将在第 43 章开始研究维数为 $1$ 的四元数 Shimura 簇，并在第 43.8 节简要涉及典范模型理论。]

上述描述有望提供一种更透明的方式来理解算术轨形。例如，我们可以如下证明 Hey 定理（主定理 38.4.3）的伊代尔版本。

#thm("38.7.21")[设 $B$ 为除代数。那么 $Y_"Sh"(Gamma)$ 是紧的。]

*证明.* 我们调用 Fujisaki 引理（主定理 27.6.14）：在 $B$ 为除代数这一重要假设下，商空间
$
B^times backslash B^"(1)"
$
是余紧的。令 $K_infinity$ 如 38.7.6 中所定义，并考虑先嵌入、再投影的映射
#eqn("38.7.22")[$B^times backslash B^"(1)"
  arrow.r B^times backslash B^times
  arrow.r B^times backslash B^times / K
  = Y_"Sh"(Gamma).$]
这些映射都是连续的，并且复合映射是满射，因为
$
RR^times le K_infinity
$
（对角嵌入）且
$
RR^times B^"(1)" = B^times.
$
所以目标空间是紧的，命题得证。$quad □$

== 习题

在这些习题中，我们沿用本章的记号：设 $F$ 是一个具有 $r$ 个实位与 $c$ 个复位的数域，次数为 $n = [F : QQ]$，整数环为 $R$；设 $O$ 是四元数代数 $B$ over $F$ 的一个 $R$-序。

#exer("38.1")[设 $alpha in R setminus QQ$。证明 $ZZ[alpha]$ 在 $RR$ 中不是离散的。（例如取 $alpha = sqrt(d)$，这说明当我们进行投影时，有理由担心数域的离散性。）]

#exer("38.2")[将 $O_1$ 对角嵌入到
$
SL_2(RR)^(r-t) times SL_2(CC)^c.
$
证明再投影到一个真因子后不是离散的。]

#exer("38.3")[设
$
B = (a, b)_(F),
$
且 $v$ 是 $B$ 的一个分裂实位。证明
$
O_1 arrow.r B^1_v tilde.eq SL_2(RR)
$
当且仅当 $F$ 是全实域，并且对所有非恒等实位 $v'$，都有
$
v'(a) < 0
$
且
$
v(b) < 0.
$]

#exer("38.4")[在本习题中，我们给出一个关于算术富克斯群离散性的直接论证。设 $F$ 是全实域，令 $v$ 为 $B$ 的一个分裂位，考虑
$
F arrow.r^v v(F) subset.eq RR
$
作为 $RR$ 的子域，并假设 $B$ 在所有其他（非恒等）实位处均分歧。证明
$
O_1 subset.eq SL_2(RR)
$
是离散的。

(a) 反设不然：则存在一个序列
$
alpha_n = t_n + x_n i + y_n j + z_n i j arrow.r 1,
$
其中 $t_n, x_n, y_n, z_n in F$ 且分母有界。约去公分母，设所有坐标都是整数。证明当 $n$ 充分大时，所有坐标都是整数且有界。

(b) 利用紧性证明，对于所有非恒等的 $v$，$v(alpha_n)$ 的坐标也有界。

(c) 最后证明，在每个坐标上都有界（即所有共轭都有界）的 $R$ 中元素只有有限多个。［提示：考察最小多项式的系数，并导出矛盾。］]

#exer("38.5")[考虑正则表示
$
rho : B arrow.r M_4(F)
$
（习题 2.11）。用矩阵元素上的多项式方程明确描述其像。由此推出，$B^times$ 与 $B^1$ 也可以由多项式方程描述。]

#exer("38.6")[设 $F$ 是一个数域，且 $R = Z_F$ 是其整数环。在本习题中，我们使用与主定理 38.4.3 证明中相同的方法，给出 Dirichlet 单位定理的一个证明。

(a) 证明
$
[R^times : R^1] le 2.
$

(b) 仿照主定理 38.4.3 的证明，证明
$
R^1 backslash F^1_R
$
是紧的。

(c) 在通常的对数嵌入
$
log : F^1_R arrow.r (product_(v) RR)^0
$
下，推出
$
log(R^1) backslash log(F^1_R)
$
是紧的，从而 $log(R^1)$ 作为一个加法群具有秩 $r + c - 1$。

(d) 推出 $R^times$ 作为一个乘法群具有秩 $r + c - 1$。]
