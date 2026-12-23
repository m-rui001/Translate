#import "../style.typ": *


= 第15章　判别式

判别式测量体积与算术复杂度，并且同时编码分歧现象。本章将专门研究判别式。

== 15.1　▷判别式的概念

设 $x_1, dots, x_n in bb(R)$，令 $A$ 为以 $x_i$ 为列的矩阵。则以从原点到 $x_i$ 的线段为棱的平行多面体，其体积为 $abs(det(A))$。我们还可以用另一种方式计算这个体积：
#eqn("15.1.1")[$det(A)^2 = det(A^t A) = det(M)$]
其中 $M$ 的 $i j$ 项等于通常的点积 $x_i dot x_j$。

数域的绝对判别式是一个体积，也是算术复杂度的一种度量，具体如下。设 $x_1, dots, x_n$ 是 $O_F$ 的一个 $bb(Z)$-基，并令
$ ι: F arrow.r F tensor_Q bb(R) tilde.eq bb(R)^n $
（在复位处额外乘以 $sqrt(2)$ 进行归一化），则在此嵌入下 $O_F$ 的体积是以 $ι(x_i)$ 为列的矩阵的绝对值行列式，其平方定义为 $F$ 的绝对判别式。将式 (15.1.1) 中 $M$ 的定义里的点积替换为迹型
$ (x, y) mapsto Tr_(F\/Q)(x y) ，$
我们看到绝对判别式是一个正整数。当且仅当素数 $p$ 整除判别式时，$p$ 在 $F$ 中分歧，因此这个体积也记录了 $F$ 的算术性质。

更一般地，只要在有限维 $F$-向量空间 $V$ 上给定一个对称双线性型
$T: V times V arrow.r F$，就可以通过行列式
$det(T(x_i, x_j))_(i,j)$
定义一个体积；当 $T$ 来源于二次型 $Q$ 时，这个体积就是 $Q$ 的判别式（在奇数次数时需乘以一个 $2$ 的归一化因子，见 6.3.1）。特别地，若 $B$ 是 $F$ 上的有限维代数，则有双线性型
$ B times B arrow.r F $
$ (alpha, beta) mapsto Tr_(B\/F)(alpha beta) $
（或者，当 $B$ 为半单时，使用与约化迹 $op("trd")$ 关联的双线性型），因而我们得到一个判别式——一种“平方的”体积——以某种方式测量 $B$ 的复杂度。正如交换情形一样，判别式编码了分歧。

本章将建立判别式的基本事实，包括它们在包含关系下（测量指标）以及局部化下的行为。为作说明，设 $B$ 是 $bb(Q)$ 上的四元数代数，且 $O subset B$ 是一个序。我们定义 $O$ 的判别式为
#eqn("15.1.2")[$disc(O) := abs(det(op("trd")(alpha_i alpha_j))_(i,j)) in bb(Z)_(>0)$]
其中 $alpha_1, dots, alpha_4$ 是 $O$ 的一个 $bb(Z)$-基。例如，若
$ B = (a, b | bb(Q)) ，$其中 $a, b in bb(Z) setminus {0}$，则标准序
$ O = bb(Z) + bb(Z)i + bb(Z)j + bb(Z)k $
满足
$ disc(O) = (4 a b)^2 ；$
事实上，这是约化范数限制在 $O$ 上得到的二次型
$ chevron.l 1, -a, -b, a b chevron.r $
的判别式。若 $a, b < 0$，即 $B$ 是定的，则约化范数是
$ B_infinity = B tensor_(bb(Q)) bb(R) tilde.eq bb(H) $
上的欧氏范数；在归一化时额外乘以 $sqrt(2)$，判别式就是格 $O subset B_infinity$ 的余体积的平方。例如，利普希茨序
$bb(Z) chevron.l i, j chevron.r$（11.1.1）满足
$disc(bb(Z) chevron.l i, j chevron.r) = 4^2$，
这是格
$ (sqrt(2) bb(Z))^4 subset bb(R)^4 $
的余体积的平方。

若 $O' supset.eq O$，则
$ disc(O) = [O':O]^2 disc(O') ；$
特别地，$O' = O$ 当且仅当 $disc(O') = disc(O)$。由此可知，序的判别式总是一个平方数，所以我们定义约化判别式 $discrd(O)$ 为其正的平方根，即
$discrd(O)^2 = disc(O)$。序的判别式测量该序距离成为极大序还有多远。我们将证明（定理 15.5.5）：$O$ 是极大序，当且仅当
$discrd(O) = disc(B)$，
其中 $disc(B)$ 是在 $B$ 中分歧的素数的（无平方因子的）乘积。

在戴德金整环的扩张中，扩张的不同理想是一个理想，其范数是扩张的判别式（见 Neukirch [Neu99, §III.2]）。不同理想或许不像它的判别式近亲那样流行，但它具有许多良好性质，包括在基扩张下易于理解的行为。在非交换情形中也有类似结论（见第 15.6 节）。

== 15.2　判别式

关于判别式的进一步参考，见 Reiner [Rei2003, §10, §14]。

设 $R$ 是一个诺特整环，且 $F = F r a c(R)$。设 $B$ 是 $F$ 上的半单代数，满足 $dim_F B = n$。对于元素 $alpha_1, dots, alpha_n in B$，定义
#eqn("15.2.1")[$d(alpha_1, dots, alpha_n) := det(op("trd")(alpha_i alpha_j))_(i,j=1,dots,n)$]

设 $I subset.eq B$ 是一个 $R$-格。

#defn("15.2.2")[
$ I $ 的判别式是由集合
$ { d(alpha_1, dots, alpha_n) : alpha_1, dots, alpha_n in I } $
生成的 $R$-子模 $disc(I) subset.eq F$。
]

*15.2.3.* 若 $I = O$，则对于 $alpha_1, dots, alpha_n in O$，有 $alpha_i alpha_j in O$，从而对所有 $i, j$ 都有
$op("trd")(alpha_i alpha_j) in R$。因此
$ d(alpha_1, dots, alpha_n) in R ，$
于是 $disc(O) subset.eq R$。

*注 15.2.4.* 在 $bb(Z)$ 上工作时，通常将判别式定义为作为理想的判别式的正生成元；在这两种定义之间转换不会引起混淆。

尽管定义 15.2.2 看起来可能不太简洁，但它在交换情形和非交换情形中同样有效。立即可见，如果 $O subset.eq O'$ 是 $R$-序，则
$disc(O') mid disc(O)$。

函数 $d$ 在换基下具有很好的变换性质，具体如下。

#lem("15.2.5")[
设 $alpha_1, dots, alpha_n in B$，并设 $beta_1, dots, beta_n in B$ 具有如下形式：
$ beta_i = sum_(j=1)^n m_(i j) alpha_j ，$
其中 $m_(i j) in F$。令
$ M = (m_(i j))_(i,j=1,dots,n) 。$则
#eqn("15.2.6")[$d(beta_1, dots, beta_n) = det(M)^2 d(alpha_1, dots, alpha_n)$]
]

*证明.* 根据行列式的性质，若 $beta_1, dots, beta_n$ 线性相关（在 $F$ 上），则
$ d(beta_1, dots, beta_n) = 0 ；$
而 $alpha_1, dots, alpha_n$ 或者也线性相关，或者 $det(M) = 0$。在这两种情形下，等式 (15.2.6) 都显然成立。

因此设 $beta_1, dots, beta_n$ 线性无关，则 $alpha_1, dots, alpha_n$ 也线性无关，并且矩阵 $M$（一个换基矩阵）是可逆的。通过高斯消元，我们可以将 $M$ 写成初等矩阵（除一个非对角元素外其余都与单位矩阵相同的矩阵）、置换矩阵（只需考虑交换行的情形）以及对角矩阵的乘积；因此只需检验 $M$ 为这些形式之一时的情形。对于这样的矩阵，利用行列式的相应性质即可直接检验该等式。$□$

#cor("15.2.7")[
若 $I$ 作为 $R$-模是自由的，且 $alpha_1, dots, alpha_n$ 是 $I$ 的一个 $R$-基，则
$ disc(I) = d(alpha_1, dots, alpha_n) R 。$
]

*证明.* 将任意其他的 $beta_1, dots, beta_n in I$ 用该基表示时所得的矩阵 $M$ 满足
$M in Mat_n(R)$，所以 $det(M) in R$。由引理 15.2.5，
$ d(beta_1, dots, beta_n) in d(alpha_1, dots, alpha_n) R 。$$□$

*15.2.8.* 更一般地，若 $I$ 是完全可分解的，即
$ I = a_1 alpha_1 d i r e c t s u m dots d i r e c t s u m a_n alpha_n $
如 (9.3.7) 中所示，则由式 (15.2.6) 得
$ disc(I) = (a_1 dots a_n)^2 d(alpha_1, dots, alpha_n) 。$

更一般地，由于约化迹具有良好的性质，判别式在自同构下也具有良好行为。

#cor("15.2.9")[
若
$phi: B arrow.r B tilde.eq $
是一个 $F$-代数自同构，则
$disc(phi(I)) = disc(I)$。
]

*证明.* 根据命题 7.8.6，对于所有 $alpha, beta in B$，有
$op("trd")(phi(alpha beta)) = op("trd")(alpha beta)$。
因此，对于所有 $alpha_1, dots, alpha_n in B$，有
$ d(phi(alpha_1), dots, phi(alpha_n)) = d(alpha_1, dots, alpha_n) ；$
所需结论
$disc(phi(I)) = disc(I)$
随即得到。$□$

我们的主要兴趣在于 $I = O$ 的情形。

#ex("15.2.10")[
设 $char(F) ne 2$。令
$ B := (a, b | F) ，$其中 $a, b in R$。令
$ O := R d i r e c t s u m R i d i r e c t s u m R j d i r e c t s u m R i j $
为标准序。则 $disc(O)$ 是由下式生成的主 $R$-理想：
#eqn("15.2.10")[$d(1, i, j, i j)
 = det(mat(2, 0, 0, 0; 0, 2a, 0, 0; 0, 0, 2b, 0; 0, 0, 0, -2a b))
 = -(4a b)^2$]
$char(F) = 2$ 时的计算留作习题 15.1。

#ex("15.2.11")[
令 $B := Mat_n(F)$，且 $O := Mat_n(R)$。则
$disc(O) = R$（习题 15.2）。
]

*15.2.12.* 设
$ B := (K, b | F) $
是 $F$ 上的四元数代数，其中 $b in R$，并设 $S$ 是 $K$ 中的一个 $R$-序。令
$ O := S d i r e c t s u m S j ；$
根据习题 10.7，$O$ 是 $B$ 中的一个 $R$-序。由习题 15.4，
$ disc(O) = b^2 disc(S)^2 。$

特别地，设 $F$ 是一个非阿基米德局部域，$R$ 是其赋值环，且
$ m a t h f r a k(p) = R pi $
是其极大理想；设 $B$ 是 $F$ 上的除四元数代数。由定理 13.3.11，有
$ B tilde.eq (K, pi | F) ，$
其中 $K supset.eq F$ 是 $F$ 的一个非分歧可分二次扩张。$K$ 的赋值环 $S$ 满足
$disc(S) = R$，
因此 $B$ 的赋值环
$ O = S d i r e c t s u m S j $
具有判别式
$disc(O) = m a t h f r a k(p)^2$。

*15.2.13.* 式 (15.2.6) 以及
$ I_(m a t h f r a k(p)) = I tensor_R R_(m a t h f r a k(p)) $
这一事实蕴含，在局部化下有等式
#eqn("15.2.13")[$disc(I_(m a t h f r a k(p))) = disc(I)_(m a t h f r a k(p))$]
同理，在完备化下有等式
$disc(I_p) = disc(I)_p$。
换言之，判别式保持局部化与完备化，因此可以在局部计算。于是由局部—整体原理（引理 9.4.6），
$ disc(I) = sect_(m a t h f r a k(p)) disc(I_(m a t h f r a k(p))) 。$

#lem("15.2.14")[
若 $B$ 作为 $F$-代数是可分的，且 $I$ 作为 $R$-模是投射的，则 $disc(I)$ 是 $R$ 的一个非零投射分式理想。
]

]

*证明.* 由于 $I$ 是一个 $R$-格，存在元素 $alpha_1, dots, alpha_n$，它们在 $F$ 上线性无关。由于 $B$ 是可分的，根据定理 7.9.4，$op("trd")$ 在 $B$ 上给出非退化双线性配对，因此 $disc(I)$ 是 $R$ 的非零理想。由引理 15.2.5，$disc(I)$ 作为 $R$-模是有限生成的，因为 $I$ 具有这一性质：我们对 $I$ 的一组生成元的所有子集应用 $d$ 即可。

为证明 $disc(I)$ 是投射的，根据 9.2.1，只需证明 $disc(I)$ 局部主。设 $m a t h f r a k(p)$ 是 $R$ 的一个素理想。由于 $I$ 是投射的 $R$-模，其局部化
$ I_(m a t h f r a k(p)) $
是自由的；因此由推论 15.2.7，$disc(I)_(m a t h f r a k(p)) = disc(I_(m a t h f r a k(p)))$ 在 $R_(m a t h f r a k(p))$ 上是主理想，并且由 $I$ 的一个 $R_(m a t h f r a k(p))$-基 $alpha_1, dots, alpha_n$ 所对应的
$disc(alpha_1, dots, alpha_n)$
生成。证毕。$□$

我们以如下方式结束本节：比较格的指标与判别式。我们回忆指标的定义（第 9.6 节）。

#lem("15.2.15")[设 $I, J subset.eq B$ 是投射 $R$-格，则
$ disc(I) = [J : I]^2_R disc(J). $
此外，若 $I subset.eq J$，则 $disc(I) = disc(J)$ 当且仅当 $I = J$。]

*证明.* 对于第一个断言，我们在局部化后进行论证，并结合式 (15.2.6) 与引理 9.6.4。对于第二个断言，显然 $disc(J) subset.eq disc(I)$；若 $I = J$，则等号成立。反过来，由
$ disc(I) = [J : I]^2_R disc(J) = disc(J) $
可得 $[J : I]_R = R$，于是由命题 9.6.8 得 $J = I$。$square$

#rem("15.2.16")[我们对半单代数定义判别式，使其能够用约化迹表示。将约化迹替换为代数迹 $Tr_(B m i d F)$，这个定义可以推广到任意有限维 $F$-代数 $B$。若 $B$ 是维数为 $n^2$ 的中心单 $F$-代数，则
$ n "trd" = Tr_(B m i d F) ；$
因此，当 $n in F^times$ 时，可以从这一更一般的定义恢复我们在此处所定义的判别式；但若 $n = 0 in F$，则用代数迹计算出的 $B$ 的判别式将为零。]

== 15.3　二次型

本质上，同样的判别式定义（定义 15.2.2）也适用于二次模，具体如下。我们回忆第 6.3.1 节，其中判别式是在任意特征下定义的。

设 $Q: M arrow.r L$ 是 $R$ 上的二次模（定义 9.7.3），其中 $r k M = n$，并令其对应的双线性映射为 $T: M times M arrow.r L$。

*15.3.1.* 设 $x_1, dots, x_n in M$ 且 $f in L^v e e := Hom_R(L, R)$。若 $n$ 为偶数，定义
#eqn("15.3.2")[$d(x_1, dots, x_n; f) := det((f(T(x_i, x_j)))_(i,j=1,dots,n)).$]
若 $n$ 为奇数，则按照第 6.3.4 节中特化普遍行列式的方式，定义
#eqn("15.3.3")[$d(x_1, dots, x_n; f) := det^(1/2)((f(T(x_i, x_j)))_(i,j=1,dots,n)).$]
于是，$Q$ 的判别式是由集合
#eqn("15.3.4")[${ d(x_1, dots, x_n; f) : x_1, dots, x_n in M, f in L^v e e }$]
生成的理想 $disc(Q) subset.eq R$。

*15.3.5.* 若 $M, L$ 是自由模，分别以 $x_1, dots, x_n$ 与 $e$ 为 $R$-基，那么令 $f in L^v e e$ 为 $e$ 的对偶元，即 $f(e) = 1$，则
$ disc(Q) = d(x_1, dots, x_n; f) R. $
特别地，由于 $M, L$ 是投射模，因而在 $R$ 上局部自由，所以 $Q$ 的判别式是局部自由的，从而是一个投射 $R$-理想。

#lem("15.3.6")[二次模的判别式在相似意义下是良定义的。]

*证明.* 设二次模 $Q: M arrow.r L$ 与 $Q': M' arrow.r L'$ 通过同构
$g: M tilde.eq M'$ 与 $h: L tilde.eq L'$ 在 $R$ 上相似。只需在局部验证不变性。因此，不妨设这些模都是自由的；取基
$M = b i g o p l u s_(i=1)^n R x_i$ 与 $M' = b i g o p l u s_(i=1)^n R x'_i$，其中 $x'_i = g(x_i)$，并取 $L = R e$、$L' = R e'$，其中 $e' = h(e)$。令 $f, f'$ 分别为 $e, e'$ 的对偶元；将 $Q$ 与 $Q'$ 分别复合以 $f, f'$ 后，不妨设 $L = L' = R$ 且 $h$ 为恒等映射。

于是对于所有 $x in M$，都有 $Q'(g(x)) = Q(x)$，因此对应的双线性型 $T, T'$ 也满足同样的关系。但是
$ d(x'_1, dots, x'_n) = d(x_1, dots, x_n) ，$
由 15.3.5 得
$disc(Q) = disc(Q')$
作为 $R$ 的理想成立。$square$

*15.3.7.* 设 $B$ 是带标准对合的有限维 $F$-代数。则约化范数是 $B$ 上的一个二次型，其对应的双线性型为
$T(alpha, beta) = "trd"(alpha beta)$。
尽管这个双线性型由于标准对合的出现而不同于 (15.2.1) 中的判别式定义，但所得到的判别式相同（相差一个 $R^times$ 中的因子）：见习题 15.13。

#lem("15.3.8")[二次模 $Q$ 非奇异，当且仅当 $disc(Q) = L$。

特别地，设 $M tilde.eq R^n$ 以 $e_i$ 为基且 $L = R$，并令
$[T] := (T(e_i, e_j))_(i,j) in M_n(R)$
为此基下的 Gram 矩阵。则当 $n$ 为偶数时，$Q$ 非奇异当且仅当 $det([T]) in R^times$；当 $n$ 为奇数时，$Q$ 非奇异当且仅当 $det^(1/2)([T]) in R^times$。]

*证明.* 映射
$T: M arrow.r Hom_R(M, L)$
是同构，当且仅当它在每个局部化下都是同构。因此，不妨设 $Q$ 是自由的，$M = R^n$ 且 $L = R$；换言之，我们可以在 $R$ 为局部环、极大理想为 $frak(p)$、剩余域为 $k := R/frak(p)$ 的情况下证明第二个断言。令
$Q mod frak(p): M tensor_R k arrow.r k$
为 $Q$ 的约化；其 Gram 矩阵为 $[T] mod frak(p) in M_n(k)$。

在域 $k$ 上，$Q mod frak(p)$ 非奇异，当且仅当它非退化，当且仅当在 $n$ 为偶数时 $det[T] ne 0$，在 $n$ 为奇数时 $det^(1/2)([T]) ne 0$；由于 $R$ 是局部环，这等价于要求这些值属于 $R^times$。再应用 Nakayama 引理即可得到结论。$square$

== 15.4　约化判别式

本节将提取四元数序判别式的平方根。事实上，在例 15.2.10 中我们看到，标准 $R$-序
$O subset.eq B = (a, b | F)$
的判别式为
$disc(O) = (4a b)^2 R$，
是一个平方。若 $O'$ 是另一个投射 $R$-序，则由引理 15.2.15，
$disc(O') = [O : O']^2_R disc(O)$，
所以每个 $R$-序的判别式实际上都是一个 $R$-理想的平方。

事实上，有一种直接定义这个平方根的方法，其灵感来自向量分析。

*15.4.1.* 若 $u, v, w in R^3$，则
$abs(u dot (v times w))$，
即所谓混合积（或标量三重积、盒积）的绝对值，是由 $u, v, w$ 所确定的平行六面体的体积；按照第 2.4 节将 $R^3 tilde.eq H_0$，由式 (2.4.10) 可写成
$ 2u dot (v times w) = u dot (v w - w v) = -"trd"(u(v w - w v)). $

例如，
$2 = -2i dot (j times k) = -i dot (j k - k j) = "trd"(i j k).$

更一般地（并仔细注意各个因子 $2$），我们作如下定义。设 $B$ 是 $F$ 上的四元数代数。

*15.4.2.* 对于 $alpha_1, alpha_2, alpha_3 in B$，定义
$ m(alpha_1, alpha_2, alpha_3) := "trd"((alpha_1 alpha_2 - alpha_2 alpha_1) alpha_3) $
$= alpha_1 alpha_2 alpha_3 - alpha_2 alpha_1 alpha_3 - alpha_3 alpha_2 alpha_1 + alpha_3 alpha_1 alpha_2.$

#lem("15.4.3")[$m: B times B times B arrow.r F$ 是一个交错三线性型，并且作为 $B/F$ 上的型是良定义的。]

*证明.* 对任意 $alpha_1, alpha_2 in B$，都有
$ m(alpha_1, alpha_1, alpha_2) = 0 $
且
$ m(alpha_1, alpha_2, alpha_1) = "trd"((alpha_1 alpha_2 - alpha_2 alpha_1) alpha_1) $
$= "trd"("nrd"(alpha_1) alpha_2) - "trd"(alpha_2 "nrd"(alpha_1)) = 0,$
同理 $m(alpha_1, alpha_2, alpha_2) = 0$，所以该型是交错的。三线性由约化迹的线性得到。最后，由这两个性质以及对所有 $alpha_1, alpha_2 in B$ 都有
$ m(1, alpha_1, alpha_2) = 0 $
可知它下降到 $B/F$ 上。$square$

（另一种方法是先验证这个配对下降到 $B/F$ 上，从而对合满足
$alpha + F = -alpha + F$，
然后交错性立即可得。）

#defn("15.4.4")[设 $I subset.eq B$ 是一个 $R$-格。$I$ 的约化判别式是由集合
$ {m(alpha_1, alpha_2, alpha_3) : alpha_1, alpha_2, alpha_3 in I} $
生成的 $F$ 的 $R$-子模，记为 $discrd(I)$。]

*15.4.5.* 若 $alpha_i, beta_i in B$，且对某个 $M in M_3(F)$ 有
$beta_i = M alpha_i$，则由习题 15.10，
#eqn("15.4.6")[$m(beta_1, beta_2, beta_3) = det(M) m(alpha_1, alpha_2, alpha_3).$]
因此，若 $I subset.eq J$ 是 $B$ 中的投射 $R$-格，则
$discrd(I) = [J : I] discrd(J).$

#lem("15.4.7")[若 $I$ 是 $B$ 中的投射 $R$-格，则
$disc(I) = discrd(I)^2.$]

*证明.* 首先，我们断言
$ m(i, j, i j)^2 = -d(1, i, j, i j). $
若 $char F ne 2$，则由例 15.2.10，
$disc(1, i, j, i j) = -(4a b)^2$，
并且
$ m(i, j, i j) = "trd"((i j - j i)i j) = "trd"(2i j(i j)) = 4a b,$
故断言成立。特征为 $2$ 的情形见习题 15.1。这个计算验证了序
$O = R + R i + R j + R i j$
的结论。

现在利用式 (15.2.6) 与式 (15.4.6)，即可得到引理，因为它们说明，对于所有
$alpha_1, alpha_2, alpha_3 in B$，都有
$ m(alpha_1, alpha_2, alpha_3)^2 = -d(1, alpha_1, alpha_2, alpha_3), $
而后者由习题 15.7 生成 $discrd(I)$。$square$

本节中的概念还可以更一般地推广到带标准对合的任意代数 $B$。

== 15.5　极大序与判别式

现在我们将判别式与极大序联系起来。本节始终假设 $R$ 是 Dedekind 整环。我们记录以下重要原则。

#lem("15.5.1")[设 $O subset.eq O'$ 是 $R$-序。则 $O = O'$ 当且仅当 $disc(O) = disc(O')$。]

*证明.* 在非平凡的方向上，由引理 15.2.15 有
$disc(O) = [O' : O]^2_R disc(O'),$
所以 $disc(O) = disc(O')$ 当且仅当 $O = O'$。$square$

首先，我们利用判别式保证极大序的存在（参见 10.4.2）。

#prop("15.5.2")[存在一个极大 $R$-序 $O subset.eq B$，并且每个序 $O$ 都包含于某个极大 $R$-序 $O' subset.eq B$ 中。]

*证明.* 代数 $B$ 至少有一个 $R$-序 $O$，它可以取为某个格的左序或右序（10.2.5）。若 $O$ 不是极大的，则由引理 15.5.1，存在一个序 $O' supset O$，满足
$disc(O') supset disc(O)$。若 $O'$ 是极大的，则结论成立；否则可以继续这一过程，得到序列
$O = O_1 s u b s e t n e q O_2 s u b s e t n e q dots$
以及 $R$ 的理想的升链
$disc(O_1) s u b s e t n e q disc(O_2) s u b s e t n e q dots$。
但由于 $R$ 是诺特环，后一个升链在有限步之后必然稳定；于是由引理 15.2.15，最终得到的序是极大的。$square$

利用判别式作为指标的度量，我们也可以类似地判断序何时为极大序。我们回忆 10.4.3，极大性的性质是局部的，因此先考察局部矩阵情形。

#lem("15.5.3")[设 $R$ 是一个离散赋值环，并令 $O subset.eq B := M_n(F)$ 为一个 $R$-序。则 $O$ 是极大的，当且仅当 $disc(O) = R$。]

*证明.* 首先设 $O$ 是极大的。由推论 10.5.5，得到
$O tilde.eq M_n(R)$
（在 $B$ 中共轭）。由推论 15.2.9，有
$disc(O) = disc(M_n(R))$；
而我们在例 15.2.11 中计算过
$disc(M_n(R)) = R$，
故结论成立。反过来，取一个包含 $O$ 的极大序 $O'$（由命题 15.5.2 保证其存在），再应用引理 15.5.1 即得结论。$square$

#ex("15.5.4")[由 15.2.12 可知，若 $F$ 是带赋值环 $R$ 的非阿基米德局部域，且 $B$ 是 $F$ 上的除四元数代数，则赋值环
$O subset B$
是唯一的极大序（定理 13.3.11），并且
$disc(O) = frak(p)^2$，
$discrd(O) = frak(p)$。
仿照引理 15.5.3 的论证，我们发现，$B$ 中的一个 $R$-序是极大的，当且仅当它的约化判别式为 $frak(p)$。]

在整体环上，也可以用判别式如下检测极大性。

#thm("15.5.5")[设 $R$ 是分式域为 $F$ 的整体环，$B$ 是 $F$ 上的四元数代数，且 $O subset.eq B$ 是一个 $R$-序。那么 $O$ 是极大序，当且仅当
#eqn("15.5.6")[$op("discrd")(O) = op("disc")_R(B)$]]

*证明.* 假设 $O$ 是极大序。那么对 $R$ 的所有素理想 $p$，$O_p$ 都是极大序。若 $B_p tilde.eq mat(2)(F_p)$ 分裂，则由引理 15.5.3，$op("discrd")(O_p) = R_p$；若 $B_p$ 是除代数，则 $op("discrd")(O_p) = p R_p$。由于判别式是局部定义的，我们得到
$op("discrd")(O) = product_(p in op("Ram")(B) setminus S) p = op("disc")_R(B)$
其中 $R$ 是 $S$-整数环。

反过来，若式 (15.5.6) 成立，取一个极大 $R$-超序 $O' supset.eq O$，于是 $op("disc")(O) = op("disc")_R(B)^2 = op("disc")(O')$，故由引理 15.5.1，$O = O'$ 是极大序。□

#ex("15.5.7")[回顾例 14.2.13，其中给出了素判别式 $D = p$ 的四元数代数 $B = (-p, -1 | bb(Q))$ 的显式描述。现在我们为这些代数分别给出一个显式的极大序。

当 $p = 2$ 时，$B = (-1, -1 | bb(Q))$，取 $O subset.eq B$ 为赫尔维茨序。

当 $p equiv 3 (mod 4)$ 时，我们取 $B = (-p, -1 | bb(Q))$。由 15.2.12，序 $O := bb(Z) l a n g l e (1+i)/2, j r a n g l e = S oplus S j$，其中 $S := bb(Z)[(1+i)/2]$，满足 $op("discrd")(O) = p$，故由定理 15.5.5，$O$ 是极大序。

当 $p equiv 1 (mod 4)$ 时，我们有 $B = (-p, -q | bb(Q))$，其中 $q equiv 3 (mod 4)$ 是素数且 $(q/p) = -1$；由二次互反律，$(-p/q) = 1$。此时，取 $c in bb(Z)$ 使得 $c^2 equiv -p (mod q)$。那么
$O := bb(Z) oplus bb(Z)(1+i)/2 oplus bb(Z)j oplus bb(Z)(c+i)j/q$
是一个极大序：直接验证可知 $O$ 对乘法封闭（特别是，基元素都是整的），并且 $op("disc")(O) = p$。序 $bb(Z) l a n g l e i, (1+j)/2 r a n g l e subset.eq O$ 的约化判别式较大，为 $p q$，因此第四个元素需要分母 $q$。

关于 $bb(Z)$ 上极大序的显式构造，进一步讨论见 Ibukiyama [Ibu82, pp. 181–182] 或 Pizer [Piz80a, Proposition 5.2]。关于更一般的构造，见习题 15.5。]

== 15.6　对偶性

为结束本章，我们将判别式与迹配对联系到对偶和逆微分理想。关于其他序相关结果背景下对偶的详细一般研究，见 Faddeev [Fad65]。

我们继续假设 $R$ 是一个整环且 $F = op("Frac")(R)$。设 $B$ 是一个 $F$-代数，且 $n := dim_F B < infinity$。由于迹配对将在下文中发挥重要作用，我们始终假设 $B$ 作为 $F$-代数是可分的（特别是半单的），并带有约化迹 $op("trd")$。设 $I, J$ 是 $B$ 中的 $R$-格。

#defn("15.6.1")[称 $I$ 的对偶（相对于 $R$ 和 $op("trd")$）为
$ I^s h a r p := { alpha in B : op("trd")(alpha I) subset.eq R} = { alpha in B : op("trd")(I alpha) subset.eq R} $.]

对偶的一些性质显然成立。

#lem("15.6.2")[（a）若 $I subset.eq J$，则 $I^s h a r p supset.eq J^s h a r p$。

（b）对所有 $beta in B^times$，都有 $(beta I)^s h a r p = I^s h a r p beta^(-1)$。

（c）若 $p subset.eq R$ 是素理想，则 $(I_(p))^s h a r p = (I^s h a r p)_(p)$，对完备化也有同样结论。]

*证明.* （a）和（b）见习题 15.15。（c）的证明同样直接。□

*15.6.3.* 假设 $I$ 在 $R$ 上是自由的，基为 $alpha_1, dots, alpha_n$。由于 $B$ 上的迹配对非退化（定理 7.9.4），存在 $B$ 中相对于约化迹 $op("trd")$ 与 $alpha_i$ 对偶的基 $alpha_1^s h a r p, dots, alpha_n^s h a r p$，使得 $op("trd")(alpha_i^s h a r p alpha_j)$ 在 $i ne j$ 时为 $0$，在 $i = j$ 时为 $1$。于是 $I^s h a r p$ 在 $R$ 上自由，基为 $alpha_1^s h a r p, dots, alpha_n^s h a r p$：若 $beta = b_1 alpha_1^s h a r p + dots + b_n alpha_n^s h a r p$，其中 $b_1, dots, b_n in F$，则 $beta in I^s h a r p$ 当且仅当对所有 $i$ 都有 $op("trd")(alpha_i beta) = b_i in R$。

#lem("15.6.4")[$I^s h a r p$ 是 $B$ 中的一个 $R$-格。]

*证明.* 取 $alpha_1, dots, alpha_n in I$ 为 $B$ 的一个 $F$-基，并令 $J = sum_(i=1)^n R alpha_i subset.eq I$。存在非零的 $r in R$ 使得 $r I subset.eq J$，故 $J subset.eq I subset.eq r^(-1)J$。令 $alpha_1^s h a r p, dots, alpha_n^s h a r p in B$ 为 15.6.3 中所述的对偶基。于是 $J^s h a r p = sum_(i=1)^n R alpha_i^s h a r p$ 是一个 $R$-格，进而由引理 15.6.2（a）–（b），有 $r J^s h a r p subset.eq I^s h a r p subset.eq J^s h a r p$；由于 $R$ 是诺特环，$I^s h a r p$ 是一个 $R$-格。□

从现在起，我们假设 $R$ 是戴德金整环；特别地，此时 $I$ 作为 $R$-模是投射的。

#lem("15.6.5")[自然包含映射 $I arrow.r (I^s h a r p)^s h a r p subset.eq B$ 是等式。]

*证明.* 若 $alpha in I$ 且 $beta in I^s h a r p$，则 $op("trd")(alpha beta) subset.eq R$，故 $alpha in (I^s h a r p)^s h a r p$。为证明该映射是等式，我们在局部进行论证，因此可假设 $I$ 在 $R$ 上自由，基为 $alpha_i$；于是应用两次 15.6.3，$(I^s h a r p)^s h a r p$ 的基为 $(alpha_i^s h a r p)^s h a r p = alpha_i$，等式成立。□

#prop("15.6.6")[$O_R(I) = O_L(I^s h a r p)$ 且 $O_L(I) = O_R(I^s h a r p)$。]

*证明.* 先证明包含关系（$subset.eq$）。取 $alpha in O_R(I)$；于是 $I alpha subset.eq I$，故 $I^s h a r p I alpha subset.eq I^s h a r p I$，并且
$op("trd")(alpha I^s h a r p I) = op("trd")(I^s h a r p I alpha) subset.eq op("trd")(I^s h a r p I) subset.eq R$
因此 $alpha I^s h a r p subset.eq I^s h a r p$，且 $alpha in O_L(I^s h a r p)$。于是由引理 15.6.5，
$O_R(I) subset.eq O_L(I^s h a r p) subset.eq O_R((I^s h a r p)^s h a r p) = O_R(I)$，
故两者相等。另一侧的证明类似。□

下面的引理解释了“对偶”这一名称。

#prop("15.6.7")[设 $op("trd")(I) = a subset.eq F$。映射
#eqn("15.6.8")[$I^s h a r p tilde.eq op("Hom")_R(I, a), quad beta mapsto (alpha mapsto op("trd")(alpha beta))$]
是 $R$ 上的 $O_R(I), O_L(I)$-双模同构。]

*证明.* 对 $beta in I$，定义 $phi_beta : I arrow.r a$ 为 $phi_beta(alpha) = op("trd")(alpha beta)$，其中 $alpha in I$。式 (15.6.8) 中的映射 $beta mapsto phi_beta in op("Hom")_R(I, a)$ 是一个 $R$-模同态。此外，它是 $O_R(I), O_L(I)$-双模映射：若 $gamma in O_L(I)$，则由引理 15.6.6，$gamma in O_R(I^s h a r p)$，其诱导映射满足
$phi_(beta gamma)(alpha) = op("trd")(alpha beta gamma) = op("trd")(gamma alpha beta) = phi_beta(gamma alpha) = (gamma phi_beta)(alpha)$
同理可证另一侧。

最后，我们证明映射 (15.6.8) 也是同构。将标量扩张到 $F$，迹配对给出 $F$-向量空间同构
$op("Hom")_R(I, a) tensor_R F tilde.eq op("Hom")_F(B, F) tilde.eq B$
因为配对非退化（$B$ 可分）。因此该映射立即是单射；它也是满射，因为若 $phi in op("Hom")_R(I, a)$，则对某个 $beta in B$ 有 $phi = phi_beta$，但这时对所有 $alpha in I$，$phi(alpha) = op("trd")(alpha beta) in R$，故由定义 $beta in I^s h a r p$。□

#rem("15.6.10")[命题 15.6.7 的内容是，虽然总能构造模对偶，但迹配对具体地将这个模对偶实现为一个格。（命题中我们称其为双模，是因为 $op("Hom")_R(I, a)$ 并未附带 $B$ 中 $R$-格的结构。）这种模对偶性以及 $I$ 在 $R$ 上是投射模这一事实，可用于给出引理 15.6.5 的另一种证明。]

对偶所要求的是在迹下配对为整的元素。我们也可以要求元素将一个格乘入另一个格，如下所示。

#defn("15.6.11")[设 $I, J$ 是 $R$-格。称 $I$ 关于 $J$ 的左冒号格为集合
$ (I : J)_L := { alpha in B : alpha J subset.eq I} $
类似地，右冒号格为
$ (I : J)_R := { alpha in B : J alpha subset.eq I} $.]

注意，$(I : I)_L = O_L(I)$ 是 $I$ 的左序（右侧也类似）。与引理 10.2.7 相同的证明表明，$(I : J)_L$ 和 $(I : J)_R$ 都是 $R$-格。

#lem("15.6.12")[$(I J)^s h a r p = (I^s h a r p : J)_R = (J^s h a r p : I)_L$。]

*证明.* $beta in (I J)^s h a r p$ 当且仅当 $op("trd")(beta I J) subset.eq R$，当且仅当对所有 $alpha in I$ 都有 $beta alpha in J^s h a r p$，当且仅当 $beta in (J^s h a r p : I)_L$。考虑 $op("trd")(I J beta)$ 可得另一侧的类似证明。□

#cor("15.6.13")[$O_L(I) = (I I^s h a r p)^s h a r p$ 且 $O_R(I) = (I^s h a r p I)^s h a r p$。]

*证明.* 结合引理 15.6.5 和 15.6.12，
$O_L(I) = (I : I)_L = ((I^s h a r p)^s h a r p : I)_L = (I I^s h a r p)^s h a r p$
右侧同理。□

#defn("15.6.14")[$I$ 的层级是分式理想 $op("lvl")(I) = op("nrd")(I^s h a r p) subset.eq F$。]

现在我们将上述对偶性与判别式联系起来。

#defn("15.6.15")[$O$ 的逆微分理想为
$op("codiff")(O) := O^s h a r p$.]

#lem("15.6.16")[$O_L(op("codiff")(O)) = O_R(op("codiff")(O)) = O$ 且 $O subset.eq op("codiff")(O)$。]

*证明.* 由命题 15.6.6，$O = O_R(O) = O_L(op("codiff")(O))$，右侧同理。又因为 $op("trd")(O O) = op("trd")(O) subset.eq R$，所以 $O subset.eq op("codiff")(O)$。□

逆微分理想发挥的主要作用在于它与判别式的关系，如下所示。

#lem("15.6.17")[$op("disc")(O) = [op("codiff")(O) : O]_R$。]

*证明.* 对素理想 $p subset.eq R$，有 $op("disc")(O)_(p) = op("disc")(O_(p))$ 且 $[O^s h a r p_(p) : O_(p)]_(R_(p)) = ([O^s h a r p : O]_R)_(p)$，因此为证明等式，我们可以在局部论证。由于 $O_(p)$ 在 $R_(p)$ 上自由，可归结为 $O$ 在 $R$ 上自由的情形；设 $O = sum_(i=1)^n R alpha_i$。如 15.6.3 中所述，令 $alpha_1^s h a r p, dots, alpha_n^s h a r p in B$ 为对偶基，则 $O^s h a r p = sum_(i=1)^n R alpha_i^s h a r p$。

理想 $op("disc")(O)$ 由 $d(alpha_1, dots, alpha_n) = det(op("trd")(alpha_i alpha_j))_(i,j)$ 生成；与此同时，$R$-指数 $[O^s h a r p : O]_R$ 由从 $alpha_i^s h a r p$ 到 $alpha_i$ 的换基矩阵 $delta$ 的行列式生成。但 $delta$ 正是矩阵 $(op("trd")(alpha_i alpha_j))_(i,j)$（习题 15.14），结论即得。□

#rem("15.6.18")[在某些情况下，使用一个测量判别式的整理想更为方便；因此，我们不使用逆微分理想，而改用微分理想：我们将需要取某种逆。我们将在下一章研究这一点：见第 16.8 节。]

== 习题

除非另有说明，设 $R$ 为诺特整环，分式域为 $F$。

#exer("15.1")[设 $op("char") F=2$，且 $B=[a,b)_F$ 是 $F$ 上的四元数代数，其中 $a,b in R$ 且 $b ne 0$。证明 $O=R+R i+R j+R i j$ 是 $B$ 中的一个 $R$-序，并计算 $O$ 的（约化）判别式。]

#exer("15.2")[设 $B=M_n(F)$ 且 $O=M_n(R)$，其中 $n ge 1$。证明 $op("disc")(O)=R$。[提示：在矩阵单位基 $\{e_(i j)\}_(i,j)$ 上直接计算，它们满足 $e_(i j)e_(i'j')=e_(i j')$（若 $j=i'$），否则乘积为零。]]

#exer("15.3")[设 $R$ 为整体环，因而 $F$ 为整体域；设 $B$ 是 $F$ 上的四元数代数，且 $O subset.eq B$ 是一个 $R$-序。证明对所有素理想 $p subset.eq R$，有 $O_p tilde.eq M_n(R_p)$ 当且仅当 $p nmid op("disc")(O)$。]

#exer("15.4")[设 $B:=(K,b mid F)$ 是域 $F$ 上的四元数代数，其中 $b in F^times$。设 $S subset.eq K$ 是一个 $R$-序，且 $d:=op("disc")(S)$；设 $m a t h f r a k b subset.eq K$ 是一个分式 $S$-理想（它可以是可逆理想，也可以不是），并令 $O:=S oplus m a t h f r a k b j$。

(a) 证明 $O$ 是一个 $R$-序，当且仅当 $N_(K|F)(m a t h f r a k b) subset.eq b^(-1)R$。

(b) 计算并证明 $op("discrd")(O)=d\,N_(K|F)(m a t h f r a k b)\,b$。]

#exer("15.5")[本题考虑在最简单的情形——在 $m a t h b b Q$ 上——以交叉积构造极大序，继续习题 14.9。设 $B:=(q^diamond,b mid m a t h b b Q)$ 是判别式为 $D$ 的四元数代数，其中 $b in m a t h b b Z$ 为平方自由整数且 $D mid b$；$q$ 是奇素数，$q^diamond=pm q equiv 1 p m o d 4$，若 $B$ 是不定的则取负号。

令 $K:=m a t h b b Q(sqrt(q^diamond))$ 为判别式 $q^diamond$ 的二次域。令 $S subset.eq K$ 为 $K$ 的整数环，故 $op("disc")(S)=q^diamond$。

(a) 证明对所有奇素数 $p mid (b/D)$，都有 $(q^diamond/p)=1$。由此推出存在理想 $m a t h f r a k b subset.eq S$，使得 $N m a t h f r a k b=b/D$。

(b) 令 $m a t h f r a k q subset.eq S$ 为 $q$ 上方唯一的素理想，并令
$ O:=S oplus (m a t h f r a k q m a t h f r a k b)^(-1)j. $
证明 $O$ 是 $B$ 中的一个极大序。

(c) 设 $c in m a t h b b Z$ 满足 $c^2 equiv q^diamond p m o d(4b/D)$。证明 (b) 中的序 $O$ 可写为
$ O=m a t h b b Z oplus m a t h b b Z f r a c(1+i, 2) oplus m a t h b b Z j oplus m a t h b b Z f r a c(D(c+i)j, 2b q). $]

#exer("15.6")[设 $B$ 是维数为 $n$ 的可分 $F$-代数。证明 $alpha_1,dots,alpha_n in B$ 在 $F$ 上线性无关，当且仅当 $d(alpha_1,dots,alpha_n) ne 0$。]

#exer("15.7")[设 $O$ 是一个 $R$-序。证明 $op("disc")(O)$ 由下列元素生成：
$ \{d(1,alpha_1,dots,alpha_(n-1)):alpha_1,dots,alpha_(n-1) in O\}. $]

#exer("15.8")[设 $I$ 是 $B$ 中的一个 $R$-格，$B$ 是定义在 $F$ 上的代数；设 $K$ 是 $F$ 的有限扩张域，且 $S$ 是一个包含 $R$、分式域为 $K$ 的整环。证明
$ op("disc")(I otimes_R S)=op("disc")(I)otimes_R S=op("disc")(I)S. $]

#exer("15.9")[设 $op("char") F ne 2$，且 $B$ 是 $F$ 上的四元数代数。设 $alpha,beta in B$ 满足 $F(alpha) c a p F(beta)=F$。回忆判别式型 $Delta$（习题 4.3），并令
$ s:=op("trd")(a l p h a b e t a)-frac(op("trd")(alpha)op("trd")(beta), 2). $
证明
$ d(1,alpha,beta,a l p h a b e t a)=-(s^2-4Delta(alpha)Delta(beta))^2=-Delta(a l p h a b e t a)^2. $

[提示：注意到 $s$ 的不变性，将问题化归到 $op("trd")(alpha)=op("trd")(beta)=0$ 的情形。]]

#exer("15.10")[设 $B$ 是一个四元数代数。定义 $m:B times B times B to F$：
$ m(alpha_1,alpha_2,alpha_3):=op("trd")([alpha_1,alpha_2]alpha_3), quad quad alpha_i in B. $
若 $beta_i=sum_j M_(i j)alpha_j$，其中 $M in M_3(F)$，证明
$ m(beta_1,beta_2,beta_3)=det(M)m(alpha_1,alpha_2,alpha_3). $]

#exer("15.11")[设 $B$ 是一个四元数代数。仿照 Brzezinski [Brz82, Lemma 1.1(a)]，对所有 $alpha_i in B$，给出
$ m(alpha_1,alpha_2,alpha_3)^2=d(1,alpha_1,alpha_2,alpha_3) $
的另一种证明，方法如下：

(a) 假设 $B=M_2(F)$。证明矩阵单位
$ e_(12)=mat(0,1;0,0), quad e_(21)=mat(0,0;1,0), quad e_(22)=mat(0,0;0,1) $
张成 $B/F$，且
$ m(e_(12),e_(21),e_(22))^2=d(1,e_(12),e_(21),e_(22)). $
利用习题 15.10 得出结论。

(b) 一般情形下，取 $B$ 的一个分裂域，将问题化归到 (a)。]

#exer("15.12")[设 $R=R(S)$ 是一个整体环，且 $2 in R^times$。设 $K sup F$ 是二次域扩张，且 $S subset.eq K$ 是一个 $R$-序。令 $op("Ram")(K)$ 为 $F$ 中在 $K$ 中分歧的位所成的集合。仿照定理 15.5.5，证明 $S$ 是极大序，当且仅当其判别式为
$ op("disc")_R(S)=p r o d_(p in op("Ram")(K)setminus S,backslash p subset.eq R)p. $]

#exer("15.13")[设 $B$ 是带标准对合的有限维 $F$-代数。对 $alpha_i in B$，比较
$ det(op("trd")(alpha_i a l p h a_j))_(i,j) quad"与"quad det(op("trd")(alpha_i o v e r l i n e(alpha_j)))_(i,j), $
并证明以其中任一配对定义 $B$ 中序 $O$ 的判别式，所得结果相同。]

#exer("15.14")[▷ 设 $B$ 是维数为 $n$ 的半单 $F$-代数；设 $I$ 是一个自由 $R$-格，基为 $alpha_1,dots,alpha_n$；令 $alpha_1^\#,dots,alpha_n^\#$ 为对偶基，即 $op("trd")(alpha_i^\#alpha_j)$ 在 $i=j$ 时为 $1$，否则为 $0$。证明从 $\{alpha_i^\#\}_i$ 到 $\{alpha_i\}_i$ 的换基矩阵为 $(op("trd")(alpha_i a l p h a_j))_(i,j)$。]

#exer("15.15")[设 $I subset.eq B$ 是可分代数 $B$ 中的一个 $R$-格。

(a) 若 $J subset.eq B$ 是一个满足 $I subset.eq J$ 的 $R$-格，证明 $I_R^\# supset.eq J_R^\#$。

(b) 证明对所有 $beta in B^times$，都有 $(beta I)_R^\#=I_R^\#beta^(-1)$。]

#exer("15.16")[设 $R$ 是离散赋值环，极大理想为 $p=pi R$，并令
$ O:=mat(R,R;pi^e R,R), quad quad e ge 0. $
计算余不同理想 $op("codiff")(O)$；特别地，证明 $op("codiff")(O)$ 是一个主双边 $O$-理想，并求出一个生成元。验证引理 15.6.17。]

#exer("15.17")[设 $R$ 是分式域为 $F=op("Frac")R$ 的诺特整环。设 $B$ 是 $F$ 上的中心单代数，且 $O subset.eq B$ 是一个 $R$-序。若 $O$ 是 $R$-单的，即每个双边理想 $I subset.eq O$ 都可写成 $a O=O a$，其中 $a=I c a p R subset.eq R$，则称 $O$ 为阿祖玛代数。

(a) 证明 $O$ 是阿祖玛代数，当且仅当每个 $R$-代数同态 $O to A$ 都是零映射或单射。

(b) 证明 $O$ 是阿祖玛代数，当且仅当对 $R$ 的每个极大理想 $m$，$O/m O$ 都是域 $R/m$ 上的中心单代数。

(c) 假设 $B$ 是四元数代数。证明四元数序 $O$ 是阿祖玛代数，当且仅当 $op("disc")(O)=R$。由此推出，局部域的赋值环 $R$ 上唯一的阿祖玛四元数代数是 $M_2(R)$，而 $m a t h b b Z$ 上唯一的阿祖玛四元数代数是 $M_2(m a t h b b Z)$。

[参见 Auslander 和 Goldman [AG60]，或 Milne [Milne80, §IV.1]。]]

#exer("15.18")[设 $G$ 是阶数为 $n=\#G$ 的有限群，且 $R$ 是分式域为 $F=op("Frac")R$ 的整环。假设 $op("char") F nmid n$。由习题 17.6，$B:=F[G]$ 是一个可分 $F$-代数。

(a) 考虑代数迹 $op("Tr")_(B|F)$ 及其对应的双线性型。证明在以 $G$ 的元素为基的 $F[G]$ 基下，迹配对的矩阵为标量矩阵 $n I$。

(b) 将 $B$ 写成简单 $F$-代数的乘积 $B tilde.eq B_1 times cdots times B_r$。令 $K_i$ 为 $B_i$ 的中心，并设 $dim_(K_i) B_i=n_i^2$。证明 $op("Tr")_(B_i|F)=n_i o p("trd")$。令 $O=R[G]$，并假设 $O tilde.eq O_1 times cdots times O_r$。证明
$ op("codiff")(O)=n_1^(-1)O_1 times cdots times n_r^(-1)O_r. $]

本章依据知识共享署名—非商业性 4.0 国际许可协议授权（http://creativecommons.org/licenses/by-nc/4.0/）。该协议允许任何非商业性使用、分享、改编、传播以及以任何媒介或格式进行复制，条件是适当注明原作者和来源，提供该知识共享许可协议的链接，并指出是否作过修改。

本章中的图像或其他第三方材料均包含在本章的知识共享许可协议授权范围内，除非材料的署名行另有说明。若某材料不在本章的知识共享许可协议授权范围内，且你的预期用途既不受法定规制许可，也超出许可范围，则必须直接向版权所有者取得许可。
