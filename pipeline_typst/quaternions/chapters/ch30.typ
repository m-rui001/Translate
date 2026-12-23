#import "../style.typ": *


= 第30章　最优嵌入

作为我们解析部分的总结，我们应用伊代尔方法来理解二次序到四元数序中的嵌入。

== 30.1　▷表示数

用整数二次型表示一个整数的表示数是一个古老而且至今仍受关注的主题，特别是作为平方和的表示数。由于本书的主题，我们考虑三元和四元二次型，其中四元数能够提供有益的洞见。

拉格朗日著名地证明了每个正整数都是四个平方数之和。我们通过把四个平方数之和看作利普希茨序上的约化范数，证明了拉格朗日定理（定理 11.4.3），并通过与作为欧几里得环的赫尔维茨序进行比较而完成了论证。在定理 14.3.8 中，我们证明了勒让德三平方定理：每个不具有形式 $4^a(8b+7)$ 的整数 $n ge 0$ 都是三个平方数之和。三平方数的情形比四平方数的情形更难证明（见注 11.4.4）：我们的证明使用了哈塞–闵可夫斯基定理（二次型在 $bb(Q)$ 上的局部–整体原理），以及赫尔维茨序具有类数 $1$ 这一事实。（我们在习题 14.5 中给出了一个变式，其中使用了嵌入的局部–整体原理。）

在上述每种情形中，我们还可以询问这类表示的个数。对 $k in bb(Z)_(ge 1)$ 和 $n in bb(Z)_(ge 0)$，令
#eqn("30.1.1")[$r_k(n) := \#{(x_1, x_2, dots, x_k) in bb(Z)^k : x_1^2 + x_2^2 + dots + x_k^2 = n}$]
表示将 $n$ 写成 $k$ 个平方数之和的方法数；等价地，这是 $bb(R)^k$ 中半径为 $sqrt(n)$ 的球面上的格点数。$r_4(n)$ 可以用 $n$ 在赫尔维茨序（或利普希茨序）中的分解来计算，并且有一个简单的答案：我们在习题 11.3 中看到，对于奇素数 $p$，
$ r_4(p) = 8(p+1) ，$
并且在习题 26.7 中将其推广为 $r_4(n)$ 关于 $n$ 的（奇）因子之和的一个一般公式。

我们同样可以询问 $r_3$ 的公式，但无论是陈述还是证明都更加困难。定义
#eqn("30.1.2")[$r_3^"prim"(n) := \#{(x, y, z) in bb(Z)^3 : x^2 + y^2 + z^2 = n and gcd(x, y, z) = 1}$]
为 $n$ 表示成三个平方数之和的本原表示数。于是，当 $n$ 无平方因子时，$r_3^"prim"(n) = r_3(n)$，更一般地，
$ r_3(n) = sum_(d^2 | n) r_3^"prim"(n/d^2) 。$
令 $h(d) = \# Pic(S_d)$ 为判别式 $d < 0$ 的二次序的类数；等价地，$h(d)$ 是判别式为 $d$ 的约化本原整正定二元二次型的个数。

高斯 [Gau86, Section 291] 证明了 $r_3^"prim"(n)$ 是 $h(-4n)$ 的一个常数倍，具体如下。

#thm("30.1.3", title: [高斯])[
  我们有 $r_3(1) = 6$、$r_3(3) = 8$，并且对 $n in bb(Z)_(ge 0)$，
  $
  r_3^"prim"(n) =
  cases(
    0 & "若 " n equiv 0, 4, 7 " (mod 8)," \
    12 h(-4n) & "若 " n equiv 1, 2, 5, 6 " (mod 8) 且 " n ne 1, " \
    8 h(-4n) = 24 h(-n) & """若"" " n equiv 3 " (mod 8) ""且"" " n ne 3."
  )
  $
]

（通过计入 $bb(Q)(sqrt(-n))$ 中额外的单位根，可以把 $n=1,3$ 的情形统一包括进来。）

定理 30.1.3 是定理 30.4.7 的一个特殊情形——见习题 30.4。不过，出于历史和动机方面的原因，我们在下一节中仍然按照 Venkov [Ven22, Ven29] 的方法，对 $n equiv 1, 2 (mod 4)$ 的情形给出一个基本上自包含的证明。

推广高斯定理（定理 30.1.3）的主要障碍在于，四元数序不一定具有类数 $1$：在这一假设下、以“遵循 Venkov 所描述的一般计划”为基础的推广由 Shemanske [Shem86] 给出。另一个烦恼是，为了给出所涉及的显式常数，局部计算日益变得技术性强。这两个问题在某种意义上都可以通过采用伊代尔方法而得到解决（因此本章被安排在本书的这一位置）；甚至高斯定理本身的证明也因这些方法而得以简化（见下一节）。所得结果即定理 30.4.7：表示数分布在一个序的属中的各个序上，而常数由局部因子给出（本章先对极大序、随后对艾希勒序计算这些局部因子）。

*30.1.4.* 对于不定四元数序，强逼近成立；我们几乎总能证明，一个属中每个序所作出的贡献相等，但存在一个相当微妙的问题，称为选择性：在某些罕见情形下，一个二次序恰好嵌入一个属中半数的序。我们将在下一章（第31章）研究选择性；这是一个技术性很强且颇为非同寻常的主题，需要谨慎处理。

幸运的是，$bb(Z)$ 上的局部范数极大序（例如艾希勒序）并不具有选择性！

一个重要的应用是将质量公式细化为类数公式。回顾艾希勒质量公式（定理 25.3.18）：若 $B$ 是判别式为 $D$ 的 $bb(Q)$ 上的定定四元数代数，且 $O subset B$ 是水平为 $M$ 的艾希勒序，则
#eqn("30.1.4")[$ sum_([J] in Cls(O)) 1/w_J = frac(varphi(D) psi(M), 12), $]
其中 $w_J = \# O_L(J)^times/{plus.minus 1}$。我们可以计入必要的修正项：
#eqn("30.1.5")[$ \# Cls(O)
  = sum_([J] in Cls(O)) 1
  = sum_([J] in Cls(O)) 1/w_J
    + sum_(
      [J] in Cls(O),
      w_J > 1
    ) (1 - 1/w_J)
  = frac(varphi(D) psi(M), 12)
    + sum_(
      [J] in Cls(O),
      w_J > 1
    ) (1 - 1/w_J). $]
后一个“误差项”由分布在代表性左序 $O_L(J)$ 中的（有限）循环子群所产生，而这正是上面用伊代尔方法计算出的贡献！

#thm("30.1.5", title: [艾希勒类数公式])[
  设 $B$ 是判别式为 $D$ 的 $bb(Q)$ 上的定定四元数代数，且 $O subset B$ 是水平为 $M$ 的艾希勒序。令 $N = D M = op("discrd")(O)$。则
  $
  \# Cls(O) = frac(varphi(D) psi(M), 12) + frac(epsilon_2, 4) + frac(epsilon_3, 3),
  $
  其中
  $
  epsilon_2 =
  cases(
    product_(p | D) (1 - frac(-4,p)) product_(p | M) (1 + frac(-4,p)) & "若" 4 nmid N, \
    0 & "若" 4 | N,
  )
  $
  且
  $
  epsilon_3 =
  cases(
    product_(p | D) (1 - frac(-3,p)) product_(p | M) (1 + frac(-3,p)) & "若" 9 nmid N, \
    0 & "若" 9 | N.
  )
  $
]

== 30.2　三平方之和

在本节中，我们证明高斯定理，说明一个整数表示为三个平方数之和的表示数就是一个类数。关于进一步的阅读，还可参见 Grosswald [Gro85, Chapter 4] 及其中的参考文献。

有几部分内容很容易建立。计数 $r_3(1) = 6$ 是直接的。如果 $4 | n$，则 $r_3^"prim"(n) = 0$，因为 $x^2+y^2+z^2 equiv 0 (mod 4)$ 蕴含 $x equiv y equiv z equiv 0 (mod 2)$。同样，如果 $n equiv 7 (mod 8)$，则由三平方定理有 $r_3^"prim"(n) = r_3(n) = 0$。

剩下的两个情形则要深入得多。一个使用四元数的证明归功于 Venkov [Ven22, Ven29]；Hanlon [Hanlon81, Chapter 2] 和 Rehm [Reh76] 给出了其他论述。为了给出一个尽可能自包含、同时又能预示本章所包含的思想和结构的论证，我们给出 $n equiv 1, 2 (mod 4)$ 时的证明。

*定理 30.1.3 在 $n equiv 1, 2 (mod 4)$ 时的证明.* 假设 $n equiv 1, 2 (mod 4)$。令
$S := bb(Z)[sqrt(-n)] subset K := bb(Q)(sqrt(-n))$。于是 $S$ 是极大序，并且在 $2$ 处分歧，即
$S tensor_(bb(Z)) bb(Z)_2$ 是域
$K tensor_(bb(Q)) bb(Q)_2 = bb(Q)_2(sqrt(-n))$
的整数环。

令 $B = (-1,-1 | bb(Q))$ 为有理哈密顿四元数，并令 $O subset B$ 为赫尔维茨序。我们考虑集合
#eqn("30.2.1")[$W = {alpha = x i + y j + z k in O : alpha " 是本原的且 " op("nrd")(alpha) = n};$]
于是 $ \#W = r_3^"prim"(n)$。由三平方定理，$W ne emptyset$，因此取 $alpha in W$。我们嵌入
$ K arrow.r B ，$
$ sqrt(-n) mapsto alpha ，$
并为方便起见将 $K$ 与其像等同。由斯科伦–诺特定理（推论 7.1.5），$W$ 中的每个其他元素 $alpha' in W$ 都具有形式
$alpha' = beta^(-1) alpha beta$，其中 $beta in B^times$（但反过来未必成立！）。令
#eqn("30.2.2")[$E := {beta in B^times : beta^(-1) alpha beta in W}.$]
集合 $E$ 在序 $O$ 的正规化子 $N_(B^times)(O)$ 上具有右作用（需检查本原性得到保持）。

我们如下将 $E$ 与分式理想群 $Idl(S)$ 联系起来。设 $m a t h f r a k b subset K$ 是一个分式 $S$-理想。由于 $O$ 是（右）欧几里得的，存在某个 $beta in B^times$ 使得
$m a t h f r a k b O = beta O$，并且 $beta$ 在右乘 $O^times$ 的意义下确定。证明的核心是下面的断言：映射
#eqn("30.2.3")[$Idl(S) arrow.r E/N_(B^times)(O),
  m a t h f r a k b mapsto beta N_(B^times)(O)$]
是一个良定义的满射。

证明这一断言最有效（也最清楚）的方法是使用伊代尔方法；我们分两步进行证明。

首先，映射 (30.2.3) 是良定义的：也就是说，$beta in E$。写作
$m a t h f r a k b S = m a t h f r a k b S$，
从而
$beta O = m a t h f r a k b O$，
且
$beta = b mu$
，其中 $mu in O^times$。由于 $m a t h f r a k b$ 与 $alpha$ 对易（它们都在 $K subset B$ 中），所以
$
alpha' = beta^(-1) alpha beta
= mu^(-1) b^(-1) alpha b mu
= mu^(-1) alpha mu
in mu^(-1) O mu
subset.eq mu^(-1) O mu sect B
= O sect B
= O.
$

为了证明映射是满射，我们还需要建立另一个比较整体与伊代尔的重要事实：我们断言存在
$nu in N_(B^times)(O)$，使得
#eqn("30.2.4")[$nu^(-1) alpha nu = beta^(-1) alpha beta.$]
$nu$ 的存在性可以局部地建立。我们将在命题 30.5.3 中证明这一点：当 $p ne 2$ 时，这归结为证明 $M_2(bb(Z)_p)$ 中两个平方为 $-n$ 的元素在 $GL_2(bb(Z)_p)$ 下共轭；当 $p=2$ 时，则由赋值环的描述得到。这正是在此处使用 $S$ 在 $2$ 处极大的事实，但这只是一个技术问题。（读者可以接受 (30.2.4) 并继续阅读，或者在此停下，在习题 30.3 中完成这一论证。）

由 (30.2.4)，我们看到 $beta nu^(-1)$ 在 $B^times$ 中中心化 $alpha$，因此属于 $K^times$，从而
$ beta in K^times N_(B^times)(O) 。$

最后，由于 $2$ 在 $K$ 中分歧——再次使用 $n = 1, 2 (mod 4)$——并且 $N_(B^times)(O)/O^times tilde.eq Z/2Z$ 中的非平凡类由约化范数为 $2$ 的元素表示，我们有
$
K^times N_(B^times)(O) = K^times O^times,
$
因此 $beta = b mu$，其中 $b in K^times$ 且 $mu in O^times$。于是 $b O = beta O$，从而 $beta O = b O$，其中 $m a t h f r a k b = b S$。

由此断言，我们得到该定理。$beta^(-1) alpha beta = alpha$ 当且仅当 $beta$ 使 $alpha$ 对易，当且仅当 $beta in K^times$；因此，所需的元素 $beta^(-1) alpha beta$ 在 $N_(B^times)(O)$ 作用下由类 $[m a t h f r a k b] in Pic S = Idl S / P Idl S$ 唯一确定。最后，当 $n > 1$ 时，我们有 $S^times = {+/- 1}$，所以
$
\# O^times / S^times = 12,
$
结论成立。□

重要的是，上述 Venkov 对 Gauss 定理的证明是显式且构造性的，只要给出至少一种表示为三个平方数之和的表示即可。

上述证明中较早出现的观察是：三个平方数之和，就是将约化范数限制在赫尔维茨序的迹为零元素上所得的形式。接下来，我们寻求对一般得到的二次型 $Q = nrd|_(O_0)$ 作类似的描述。（这几乎就是通过第 22 章中的克利福德代数构造与 $O$ 本身相关联的三元二次型；差别在于，对于后者，我们取该序的对偶并进行缩放，如式 (22.1.3) 所示。）

正如上面的证明，对于一个对应于 $alpha in O$ 且满足 $alpha^2 + n = 0$ 的表示 $Q(x, y, z) = n$，我们得到一个嵌入
$
S = Z[sqrt(-n)] arrow.r O
$
即将一个二次序嵌入四元数序；反过来，对于这样的嵌入，我们可以找到一个表示。处理嵌入更为方便，因为嵌入具有更多结构。从这个角度看，我们也可以等价地把约化范数从 $O$ 限制到序 $S$ 本身，然后所要研究的就是四元二次型表示一个二元二次型的问题。

== 30.3　最优嵌入

现在我们正式开始。我们先考察四元数中的二次嵌入，包括有理的和整的情形。设 $R$ 是一个 Dedekind 整环，$F = F r a c R$，且 $B$ 是 $F$ 上的一个四元数代数。

设 $K$ 是一个可分二次 $F$-代数：于是，或者 $K supset.eq F$ 是一个可分二次域扩张，或者 $K tilde.eq F times F$。假设给定一个嵌入 $K arrow.r B$。

*30.3.1.* $K$ 到 $B$ 的嵌入集合由 $K^times backslash B^times$ 识别，这由 7.7.12 得到：如果 $phi: K arrow.r B$ 是另一个嵌入，那么根据斯科伦–诺特定理，存在 $beta in B^times$，使得对于所有 $alpha in K$，
$
phi(alpha) = beta^(-1) alpha beta,
$
其中 $beta$ 在左乘 $K^times$ 的意义下确定；$K^times$ 正是 $B^times$ 通过共轭作用于 $K$ 时的中心化子。

现在转向整理论。设 $O subset.eq B$ 是一个四元数 $R$-序，且 $S subset.eq K$ 是一个二次 $R$-序；我们关注嵌入 $phi: S arrow.r O$。这样的嵌入通过扩张标量给出一个嵌入 $phi: K arrow.r B$。我们将如下组织各种子序所对应的嵌入。

#defn("30.3.2")[一个 $R$-代数嵌入 $phi: S arrow.r O$ 称为最优的，如果
$
phi(K) sect O = phi(S).
$]

令
$
E m b_R(S, O) := {"最优嵌入" S arrow.r O}.
$ (30.3.3)

在不会引起混淆时，我们省略下标 $R$，简单写作 $E m b(S, O)$。

*30.3.4.* 如果嵌入 $phi: S arrow.r O$ 不是最优的，那么它对于某个更大的序 $S' supset.eq S$ 是最优的。因此存在自然分解
$
{S arrow.r O "的嵌入"}
= union_(S' supset.eq S) E m b(S', O).
$ (30.3.5)

#lem("30.3.6")[一个 $R$-代数嵌入 $phi: S arrow.r O$ 是最优的，当且仅当由它诱导的
$R_p$-代数嵌入 $S_p arrow.r O_p$ 对所有素理想 $p subset.eq R$ 都是最优的。]

*证明.* 这直接由格的局部–整体字典（定理 9.4.9）得到。□

引理 30.3.6 表明，对于一个嵌入而言，最优性是一个局部性质。

我们定义
$
E = E_(S,O) := { beta in B^times : beta^(-1) K beta sect O = beta^(-1) S beta } 
$ (30.3.7)
$
= { beta in B^times : K sect beta O beta^(-1) = S }.
$

（集合 $E$ 也取决于固定的嵌入 $K arrow.r B$，但这一“参考”嵌入在全文中始终固定。）在式 (30.3.7) 中，我们看到了理解嵌入的两种不同方式：或者移动 $S$，观察它如何嵌入 $O$；或者固定 $K$，移动 $O$。

#lem("30.3.8")[映射
$
K^times backslash E arrow.r E m b(S,O)
$ (30.3.9)
$
beta mapsto phi_beta,
$
其中对于 $alpha in S$ 定义 $phi_beta(alpha) := beta^(-1) alpha beta$，是一个双射。]

*证明.* 由 30.3.1 立即得到。□

我们进一步如下地组织共轭意义下的最优嵌入。

*30.3.10.* 设
$
O^1 subset.eq Gamma subset.eq N_(B^times)(O).
$
则 $Gamma$ 在 $N_(B^times)(O)/F^times$ 中的像具有有限指数。例如，可以取 $Gamma = O^times$。（标量在嵌入理论中不起作用：它们在共轭作用下恒等。）

对于 $gamma in Gamma$ 和一个最优嵌入 $phi in E m b(S,O)$，通过
$
alpha mapsto gamma^(-1) phi(alpha) gamma
$
得到一个新的嵌入；也就是说，$Gamma$ 通过共轭在 $E m b(S,O)$ 上右作用，并相应地通过右乘在 $E$ 上右作用。

令
$
E m b(S,O; Gamma)
:= {S arrow.r O "的最优嵌入的" Gamma-"共轭类"}.
$ (30.3.11)

$
m(S,O; Gamma) := \# E m b(S,O; Gamma).
$ (30.3.12)

量 $m(S,O; Gamma)$ 只取决于 $O$ 的型（即同构类）；当然，在序的同构下要将 $Gamma$ 一并传输。

由引理 30.3.8，存在双射
$
E m b(S,O; Gamma) arrow.r K^times backslash E / Gamma.
$ (30.3.13)

我们以如下比较结束本节：对于介于单位群和范数为 $1$ 的单位群之间的群 $Gamma$，嵌入数可以如下比较。

#lem("30.3.14")[如果 $O^1 subset.eq Gamma subset.eq O^times$，则
$
m(S,O; Gamma)
= m(S,O; O^times)
[nrd(O^times) : nrd(Gamma) nrd(S^times)].
$ (30.3.15)]

*证明.* 我们有一个满射
$
E m b(S,O; Gamma) arrow.r E m b(S,O; O^times),
$
而引理归结为考察其纤维。由式 (30.3.13)，我们转而考察
$
K^times backslash E / Gamma arrow.r K^times backslash E / O^times.
$

对于 $beta in E$，$K^times beta O^times$ 上的纤维为
$
K^times backslash K^times beta O^times / Gamma
tilde.eq
K_beta^times backslash K_beta^times O^times / Gamma
tilde.eq
(K_beta^times sect O^times) backslash O^times / Gamma,
$ (30.3.16)
其中 $K_beta = beta^(-1) K beta$。但是由 $beta$ 所满足的假设，我们有
$
K_beta^times sect O^times = S_beta^times,
$
所以该纤维与
$
K^times backslash K^times beta O^times / Gamma
tilde.eq
S_beta^times backslash O^times / Gamma
$
双射。

最后，约化范数给出同态 $O^times arrow.r R^times$，其核为 $O^1$；由于 $O^1 subset.eq Gamma subset.eq O^times$，我们有
$
\#(S_beta^times backslash O^times / Gamma)
= \# (nrd(O^times) / nrd(S_beta^times Gamma))
= [nrd(O^times) : nrd(Gamma) nrd(S^times)],
$
该数量与 $beta$ 无关，结论得证。□

#rem("30.3.17")[“最优”一词至少可以追溯到 Schilling [Schi35]，但这一概念在极大序的背景下也曾由 Chevalley [Chev34]、Hasse [Hass34] 和 Noether [Noe34] 研究。此后，最优嵌入理论由 Eichler [Eic56a, §3] 发展起来；许多关键思想都可以在 Eichler [Eic73, Chapter II, §§3–5] 中清楚地看到。关于截至目前的进一步历史，请参见注 30.6.18。]

== 30.4　用伊代尔计数嵌入：迹公式

本节中，我们使用局部–整体（伊代尔）方法，给出嵌入共轭类数目的公式。我们保留上一节的记号，但现在专门考虑 $R$ 是一个整体环且 $F = F r a c R$ 的情形。我们使用如 27.6.4 中的阿代尔（主要是伊代尔）记号。

我们在上一节从一个初始嵌入 $K arrow.r B$ 开始。提醒如下：这种嵌入的存在性由下述局部–整体原理决定。

*30.4.1.* 根据嵌入的局部–整体原理（命题 14.6.7；当 $K tilde.eq F times F$ 时见命题 14.6.8），存在一个 $F$-代数嵌入 $K arrow.r B$，当且仅当对所有 $v in P l F$ 都存在 $F_v$-代数嵌入
$
K_v arrow.r B_v,
$
当且仅当对于所有 $v in Ram B$，$K_v$ 都是一个域。

*30.4.2.* 上一节的定义延拓到每个完备化。令
$
hat(K) = K tensor_F A_F
$
并类似地令
$
hat(S) = S tensor_R hat(R).
$
设
$
hat(Gamma) = (Gamma_v)_v subset.eq N_(hat(B)^times)(hat(O))
$
是一个子群，且其在 $N_(B^times)(O)/F^times$ 中的像具有有限指数。例如，我们可以取 $hat(Gamma)$ 为 $Gamma$ 的同余闭包。

于是，我们类似地定义
$
E m b_hat(R)(hat(S), hat(O); hat(Gamma))
:= {hat(Gamma)-"共轭类的最优" hat(S) arrow.r hat(O)}.
$ (30.4.3)

以及
$
m(hat(S), hat(O); hat(Gamma))
:= \# E m b_hat(R)(hat(S), hat(O); hat(Gamma)).
$ (30.4.4)

*30.4.5.* 如引理 30.3.8 中那样，我们定义
$
hat(E) = E_(hat(S),hat(O))
:= { beta in hat(B)^times :
beta^(-1) hat(K) beta sect hat(O)
= beta^(-1) hat(S) beta }
$

并得到一个双射
$
E m b_hat(R)(hat(S),hat(O);hat(Gamma))
arrow.r
hat(K)^times backslash hat(E) / hat(Gamma).
$ (30.4.6)

其中作用为共轭。

现在我们说明，全局嵌入的数目等于一个类数乘以局部嵌入的数目。根据引理 30.3.14，我们可以集中考虑 $Gamma = O^times$ 的情形。像往常一样，我们将 $O$ 的右类集记作 $Cls O$。

#thm("30.4.7", title: [迹公式])[设 $h(S) := \# Pic S$。则
$
sum_([I] in Cls O)
m(S, O_L(I); O_L(I)^times)
=
h(S) m(hat(S),hat(O);hat(O)^times).
$ (30.4.8)]

关于“迹公式”这一名称的解释，请参见注 30.4.24。

*证明.* 我们以两种不同的方式分解集合 $K^t i m e s b a c k s l a s h E/O^times$。

首先，有一个自然映射
#eqn("30.4.9")[$K^t i m e s b a c k s l a s h E/O^times arrow.r B^t i m e s b a c k s l a s h B^times/O^times$ \ $  $]
它是 pointed 集合之间的满射。式 (30.4.9) 在单位元上的纤维为
#eqn("30.4.10")[$K^t i m e s b a c k s l a s h K^times/S^times tilde.eq Pic(S)$ \ $  $]

我们断言，式 (30.4.9) 的各个纤维也可以类似地加以识别。事实上，位于 $K^times beta O^times$ 上的纤维由双陪集 $K^times nu beta O^times$ 构成，其中 $K^times nu in K^t i m e s b a c k s l a s h K^times$，并且
$K^times nu beta O^times = K^times beta O^times$
当且仅当
$nu beta = rho beta mu$
其中 $rho in K^times$ 且 $mu in O^times$；这又当且仅当
#eqn("30.4.11")[$rho^(-1)nu = beta mu beta^(-1) in K^times sect beta O^times beta^(-1) = S^times$ \ $  $]
（因为 $beta in E$）；这再当且仅当 $K^times nu subset.eq K^times S^times$，断言得证。由此断言及式 (30.4.6)，得到
#eqn("30.4.12")[$\#(K^t i m e s b a c k s l a s h E/O^times) = h(S)m(overline(S), O; O^times).$ \ $  $]

另一方面，每个 $beta O^times in E/O^times$ 定义了一个右 $O$-理想；将其与 $B$ 相交，并按这些右理想的类进行整理，我们现在说明它们产生了相应左序的极优嵌入。为简便起见，记 $O_I = O_L(I)$。有一个 pointed 集合之间的映射
#eqn("30.4.13")[$K^t i m e s b a c k s l a s h E/O^times arrow.r B^t i m e s b a c k s l a s h B^times/O^times arrow.r "Cls" O.$ \ $  $]

取代表元
#eqn("30.4.14")[$B^t i m e s b a c k s l a s h B^times/O^times = {B^times alpha_I O^times}_([I] in "Cls" O)$ \ $  $]
使得 $I = alpha_I O sect B$。于是
$O_I = O_L(I) = alpha_I O alpha_I^(-1) sect B.$

令
#eqn("30.4.15")[$E_I := {beta in B^times : K sect beta O_I beta^(-1) = S}.$ \ $  $]

现在，若
$beta O^times in E/O^times$，
则存在唯一的 $I$，使得
$B^times beta O^times subset.eq B^times alpha_I O^times$，
因而对某个 $beta' in B^times$ 有
$beta O^times = (beta' alpha_I^(-1))O^times$。
若 $beta'' in B^times$ 是另一个这样的元素，则
$beta'^(-1) beta'' in alpha_I O^times alpha_I^(-1) sect B = O_I^times$，
所以类 $beta'O_I^times$ 是良定义的。

我们断言 $beta' in E_I$；反之，若 $beta' in E_I$，则 $beta' alpha_I^(-1) in E$。事实上，
$K sect beta' O_I beta'^(-1)
 = K sect (beta' alpha_I^(-1))(alpha_I O alpha_I^(-1))(alpha_I beta'^(-1))
 = K sect beta' alpha_I^(-1) O alpha_I beta'^(-1).$

因此
$K sect beta' O_I beta'^(-1) = S$ 当且仅当 $K sect (beta' alpha_I^(-1))O(beta' alpha_I^(-1))^(-1) = S$。于是存在双射
#eqn("30.4.16")[$K^t i m e s b a c k s l a s h E/O^times arrow.r K^t i m e s b a c k s l a s h E_I/O_I^times arrow.r E m b(S,O_I;O_I^times)$ \ $  $]
其中
$K^times beta O^times mapsto K^times beta' O_I^times$。

将式 (30.4.12) 与式 (30.4.16) 合并并计数，定理得证。$square$

当 $O$ 的类数为 $1$ 时，我们恰好得到嵌入数。

#cor("30.4.17")[
若 $\# "Cls" O = 1$，则
$m(S,O;O^times) = h(S)m(overline(S),O;O^times).$
]

*证明.* 由定理 30.4.7 立即得到。$square$

我们回顾，$O$ 的属（定义 17.4.8）是集合 $"Gen" O$，其中元素 $O' subset.eq B$ 是与 $O$ 局部同构的 $R$-序。

#cor("30.4.18")[
若对所有素数 $p$ 都有 $E m b(S_p,O_p) = emptyset$，则存在一个序 $O' in "Gen" O$，使得 $E m b(S,O') = emptyset$。
]

*证明.* 由迹公式，
$p r o d_p m(S_p,O_p;O_p^times) = m(overline(S),O;O^times) > 0$，
因此，由于公式中的所有项都是非负整数，对某个 $[I] in "Cls" O$ 有
$m(S,O_L(I);O_L(I)^times) > 0$，
且 $O_L(I) in "Gen" O$。$square$

#rem("30.4.19")[
局部极优嵌入可能无法“粘合”为嵌入 $O$ 的全局极优嵌入；这种失败由选择性现象所度量。我们将在第 31 章研究这一现象。
]

*30.4.20.* 更一般地，序的同构 $phi: O tilde.eq O'$ 诱导双射
$E m b_R(S,O) arrow.r E m b_R(S,O')$，
并且 $phi(O^times) = O'^times$，因此我们可以按照类型集 $"Typ" O$ 将式 (30.4.8) 中的项归并。令

$h(O) := [Idl(O) : PIdl(O)]$

即，可逆双边分式 $O$-理想中主双边分式 $O$-理想子群的指数；这一对象在第 18.5 节中研究过。由命题 18.5.10，式 (30.4.8) 变为
#eqn("30.4.21")[$sum_([O'] in "Typ" O) h(O')m(S,O';O'^times) = h(S)m(overline(S),O;O^times).$ \ $  $]

#rem("30.4.22")[
基础公式 (30.4.8) 是通过以两种不同方式计数一个集合而证明的。因此，它也有一个纯粹组合的证明：Brzezinski [Brz89] 说明，该公式可由考察“群在两组集合上的传递作用，以及相对于这些作用不变的关系”得到 [Brz89, p. 199]。
]

我们还记录如下推论（与注 30.4.22 的思路相同）。

#cor("30.4.23")[
左乘定义了一个群作用
$K^t i m e s b a c k s l a s h K^times/S^times l o n g a r r o w.r K^t i m e s b a c k s l a s h E/O^times$
它给出了皮卡群 $Pic(S)$ 在集合
$d i s j o i n t_union_([I] in "Cls" O) E m b(S,O_L(I);O_L(I)^times)$
上的自由作用。
]

*证明.* 在迹公式的证明中，我们把 $K^t i m e s b a c k s l a s h K^times/S^times$ 识别为 $Pic(S)$，并在式 (30.4.16) 中建立了从伊代尔对象到整体对象的双射；在式 (30.4.11) 中，映射 (30.4.9) 的每个纤维都被识别为 $Pic(S)$，这描述了该作用的轨道。（另见习题 30.12，其中要求给出一个直接证明。）$square$

#rem("30.4.24")[
定理 30.4.7 被称为迹公式，因为它可以用于计算某些矩阵（称为勃兰特矩阵）的迹，而这些矩阵编码了赫克算子在模形式空间上的作用。我们将在第 41 章详细回到这一重要观点，并在第 41.5 节应用上述公式计算迹。
]

== 30.5　局部嵌入数：极大序

由定理 30.4.7 可见，除去基环的一个类数因子后，极优嵌入可以完全用局部项来计数。在本节和下一节中，我们计算相关的局部嵌入数；之后，我们将回到整体情形，把这些结果合并起来。

为此，在本节和下一节中，设 $R$ 是局部的（如 23.2.1 中所述）：因此 $R$ 是一个完备离散赋值环，其极大理想为 $p = pi R$，剩余域 $k := R/p$ 是有限的。

*30.5.1.* 由于现在处于局部情形，$R$-序 $S$ 是自由的，因此对某个（不唯一的）$gamma in S$ 有 $S = R[gamma]$。令
$f_gamma(x) := x^2 - t_gamma x + n_gamma$
为 $gamma$ 的最小多项式，并令
$d_gamma := t_gamma^2 - 4n_gamma$
为 $f_gamma$ 的判别式；它等于 $S$ 在 $R/R^times{}^2$ 中的判别式。于是，一个从 $S$ 出发的 $R$-代数嵌入由 $gamma$ 的像唯一确定。

我们现在计算极大序情形下的（局部）嵌入数；为此先引入一些记号。

*30.5.2.* 回忆 $K supset.eq F$ 是一个可分二次 $F$-代数，而 $p$ 是 $R$ 的极大理想。我们定义如下符号来记录素理想 $p$ 在 $K$ 中的分裂情形（仿照克罗内克符号）：
$( K / p ) :=
cases(
  1 & "若" K tilde.eq F times F "分裂；",
  0 & "若" K supset.eq F "是分歧域扩张；",
  -1 & "若" K supset.eq F "是不分歧域扩张。"
)$

若 $q = \#k$ 为奇数，且 $K tilde.eq F[x]/(x^2-d)$，则
$( K / p ) = ( d / p )$
是通常的勒让德符号。

#prop("30.5.3")[
以下陈述成立。

(a) 有
$m(S,M_2(R);GL_2(R)) = 1$。

(b) 设 $B$ 是一个除代数，且 $O subset.eq B$ 是其赋值环。若 $K$ 是一个域并且 $S = R K$ 是整闭的，则
$m(S,O;N_(B^times)(O)) = 1$，
以及
$m(S,O;O^times) = 1 - ( K / p ).$

若 $K$ 不是域，或者 $S$ 不是整闭的，则 $E m b(S,O) = emptyset$。
]

我们回顾，$N_(GL_2(F))(M_2(R)) = F^times GL_2(R)$，所以 (a) 也包含正规化子的情形。

*证明.* 首先证明 (a)。至少存在一个嵌入
$phi: S arrow.r End_R(S) tilde.eq M_2(R)$，
它由 $S$ 在自身上的正则表示给出。取基 $1,gamma$，则有
#eqn("30.5.4")[$gamma mapsto mat(0, -n_gamma; 1, t_gamma).$ \ $  $]
这是一个有理标准形的矩阵。这个嵌入是极优的，因为若 $x,y in F$ 满足
$phi(x+y gamma) = mat(x, -n_gamma y; y, x+t_gamma y) in M_2(R)$，
则已有 $x,y in R$，所以
$phi(K) sect M_2(R) = phi(S)$。

为了完成 (a)，我们需要证明嵌入 (30.5.4) 在被 $GL_2(R)$ 共轭的意义下是唯一的。于是设
$psi: S arrow.r M_2(R)$
是另一个极优嵌入。通过 $psi$，$R$-模 $M=R^2$（列向量）具有左 $S$-模结构；$psi$ 为极优嵌入的条件转化为：$R^2$ 在 $K$ 中的（左）乘子环恰好是 $S$，因此由习题……

16.13，因此是主理想，由 $x in M$ 生成，从而 $M = S x = R x + R gamma x$。在 $R$-基 $x, gamma x$ 下，左正则表示具有形式 (30.5.4)，证明完毕。

下面给出第二种简洁的矩阵证明（显式找出循环基）。设 $gamma mapsto mat(a,b;c,d) in M_2(R)$ 是一个最优嵌入；于是 $b, c, d-a$ 中至少有一个属于 $R^times$。因此存在 $x_1, x_2 in R$，使得
$ q(x_1,x_2) = c x_1^2 + (d-a)x_1 x_2 - b x_2^2 in R^times 。$
令 $x = (x_1,x_2)^t$；则 $gamma x = (a x_1+b x_2, c x_1+d x_2)^t$。令 $alpha in M_2(R)$ 为以 $x, gamma x$ 为列的矩阵。那么 $det alpha = q(x_1,x_2) in R^times$，故实际上 $alpha in GL_2(R)$。于是计算得
$ mat(a,b;c,d) = alpha mat(0,-(a d-b c);1,a+d) alpha^(-1) $
如所述。（下一节讨论艾希勒序时，将推广这种矩阵证明。）

接下来证明 (b)。由推论 13.4.5，存在嵌入 $K arrow.r B$ 当且仅当 $K$ 是一个域，因此不妨设 $K$ 是域。由命题 13.3.4，赋值环 $O$ 是 $B$ 中唯一的极大 $R$-序，由所有整元组成，因此由唯一性，嵌入限制为嵌入 $S arrow.r O$。设 $S = R_K$；则嵌入 $S arrow.r O$ 延拓为 $K arrow.r B$，由 30.3.1 可知，在 $B^times$ 的作用下，它与任意其他嵌入共轭。但赋值环唯一，所以 $N_(B^times)(O) = B^times$。因此 $m(S,O;N_(B^times)(O)) = 1$。最后，$N_(B^times)(O)/(F^times O^times) cong Z/2Z$，由任意满足 $nrd(j) = pi$ 的 $j in O$ 生成。若扩张 $K supset.eq F$ 分歧，则 $K = F(j)$，故 $j$ 与 $K$ 中的元素对易，于是 $m(S,O;N_(B^times)(O)) = m(S,O;O^times) = 1$。反之，若 $K supset.eq F$ 非分歧，则 $B cong (K,j | F)$，且由 $j$ 共轭给出的作用规范化 $K$，但不与 $K$ 对易，因此 $m(S,O;O^times) = 2$。□

所有情况下，局部嵌入数都是有限的。

#cor("30.5.5")[$m(S,O;Gamma) < infinity$。]

*证明.* 回忆 $Gamma$ 在 $N_(B^times)(O)/F^times$ 中的像是有限指数子群，因此自然满射
$ E m b(S,O;Gamma) arrow.r E m b(S,O;N_(B^times)(O)) $
是有限到一的；重复应用这一论证，可将问题归结为 $Gamma = O^times$ 的情形。

令 $O' supset.eq O$ 为一个极大 $R$-序。则 $O^times subset.eq O'^times$。此外，每个 $phi in E m b(S,O)$ 通过与 $O arrow.r O'$ 复合，给出一个嵌入 $phi: S arrow.r O'$，它对某个上序 $S' supset.eq S$ 是最优的。因此
$ m(S,O;O^times) le sum_(S' supset.eq S) [O'^times:O^times] m(S',O';O'^times) 。$
该和中只有有限多个上序 $S'$，因为整闭包 $R_K$ 包含所有 $S'$，所以 $[R_K:S']_R$ 整除 $[R_K:S]_R$；或者也可以比较判别式。应用命题 30.5.3，得 $m(S,O;O^times) < infinity$。□

== 30.6 ∗局部嵌入数：艾希勒序

此时，局部嵌入数的讲述开始变得复杂：对于更一般的序，局部嵌入数的公式往往远不如命题 30.5.3 中的公式简单。为了避免讨论变得过于繁杂，我们遵循 Hijikata [Hij74, Theorem 2.3]，给出 $O$ 为局部艾希勒序（剩余域上分裂）时的公式。进一步的参考资料见注 30.6.18。

本节仍假设 $R$ 是局部环，并沿用 30.5.1 中的记号。此外，假设 $O$ 是层数为 $p^e$ 的艾希勒序，其中 $e ge 0$。

*30.6.1.* 令
$ v a r p i = mat(0,1;pi^e,0) in O ；$

则
#eqn("30.6.2")[$N_(B^times)(O)/(F^times O^times) = l a n g l e v a r p i r a n g l e$]
若 $e = 0$，则 $v a r p i in O^times$ 且 $N_(B^times)(O) = F^times O^times$；若 $e ge 1$，则 $l a n g l e v a r p i r a n g l e cong Z/2Z$。

对 $phi in E m b(S,O)$，定义 $phi^v a r p i$ 为
$ phi^v a r p i: S arrow.r O, quad phi^v a r p i(alpha) = v a r p i^(-1) phi(alpha) v a r p i 。$
由 (30.6.2)，$phi, phi' in E m b(S,O)$ 在 $E m b(S,O;N_(B^times)(O))$ 中等价，当且仅当 $phi'$ 在 $E m b(S,O;O^times)$ 中与 $phi$ 或 $phi^v a r p i$ 等价。

#lem("30.6.3")[设 $phi in E m b(S,O)$。则存在 $x in R$ 和 $nu in N_(B^times)(O)$，使得
$ f_gamma(x) = x^2 - t_gamma x + n_gamma equiv 0 (mod p^e) $
且
$ nu^(-1) phi(gamma) nu = mat(x,1;-f_gamma(x),t_gamma-x)"。" $]

*证明.* 不妨设 $O$ 是标准艾希勒序。令 $phi: S arrow.r O$ 为一个嵌入，其中
$ phi(gamma) = mat(a,b;c pi^e,d) in O $
且 $a,b,c,d in R$。我们有 $t_gamma = trd(gamma) = a+d$，以及 $n_gamma = nrd(gamma) = a d-b c pi^e$。注意，$phi$ 是最优嵌入，当且仅当 $b,c,a-d$ 中至少有一个属于 $R^times$：确实，存在 $z in R$ 使得 $(gamma-z)/pi in O$，当且仅当它们全都属于 $p$。

现在假设 $phi$ 是最优嵌入。分三种情况讨论。

若 $b in R^times$，则取 $nu = mat(1,0;0,b^(-1)) in O^times$。计算得
$ f_gamma(a) = a^2-(a+d)a+(a d-b c pi^e) = -b c pi^e $
且
#eqn("30.6.5")[$nu^(-1) phi(gamma) nu = mat(a,1;b c pi^e,d) = mat(a,1;-f_gamma(a),t_gamma-a)$]
如所需。

若 $c in R^times$，则取 $nu = v a r p i = mat(0,1;pi^e,0)$；此时
#eqn("30.6.6")[$nu^(-1) phi(gamma) nu = mat(d,c;b pi^e,a)$]
再应用前一种情况。

最后，若 $a-d in R^times$，不妨在 $e=0$ 时也假设 $b,c in p$，并取 $nu = mat(1,1;0,1)$，得到
#eqn("30.6.7")[$nu^(-1) phi(gamma) nu = mat(a-c pi^e,a-d+b-c pi^e;c pi^e,c pi^e+d)$]
从而再次归结为第一种情况。□

#defn("30.6.8")[若最优嵌入 $phi in E m b(S,O)$ 满足
$ phi(gamma) = mat(x,1;-f_gamma(x),t_gamma-x) $
（如 (30.6.4)），则称 $phi$ 以 $x in R$ 为关联元且已标准化。]

引理 30.6.3 表明，对所有 $phi in E m b(S,O)$，$phi$ 或 $phi^v a r p i$ 在 $E m b(S,O;O^times)$ 中的等价类，都有一个由标准化嵌入代表。要完成这部分讨论，我们需要确定其中哪些嵌入彼此等价。回忆 $d_gamma = t_gamma^2-4n_gamma$。

#lem("30.6.9")[设 $phi, phi'$ 是分别以 $x,x' in R$ 为关联元的标准化嵌入。则下列结论成立。

(a) $phi, phi'$ 在 $O^times$ 下共轭，当且仅当 $x equiv x' (mod p^e)$。

(b) 若 $d_gamma in R^times$ 或 $e=0$，则 $phi^v a r p i$ 在 $E m b(S,O;O^times)$ 中与 $phi'$ 等价，当且仅当 $x' equiv t_gamma-x (mod p^e)$。

(c) 若 $d_gamma n o t i n R^times$ 且 $e ge 1$，则 $phi^v a r p i$ 在 $E m b(S,O;O^times)$ 中与 $phi'$ 等价，当且仅当 $x' equiv t_gamma-x (mod p^e)$ 且 $f_gamma(x) not equiv 0 (mod p^(e+1))$。]

*证明.* 先证 (a)。若 $phi, phi'$ 被某个 $mu in O^times$ 共轭，则将其模 $p^e M_2(R)$ 化简，得到上三角矩阵环，由此可见 $phi(gamma), phi'(gamma)$ 的对角元模 $p^e$ 同余，尤其是 $x equiv x' (mod p^e)$。反过来，若 $x equiv x' (mod p^e)$，令
$ mu = mat(1,0;x'-x,1) ；$
直接验证可得
$ mu^(-1) phi(gamma) mu = mat(x',1;-f_gamma(x'),t_gamma-x') = phi'(gamma) 。$

为证明 (b) 和 (c)，注意到
#eqn("30.6.10")[$phi^v a r p i(gamma) = mat(t_gamma-x,-f_gamma(x)/pi^e;pi^e,x)$]

===== PDF PAGE 561 =====

现在证明 (b)。若 $e=0$，结论成立：$v a r p i in O^times$，且所有嵌入都共轭。假设 $e ge 1$。由于 $f_gamma(x) equiv 0 (mod p^e)$，我们有
$ d_gamma equiv (x-(t_gamma-x))^2 = (t_gamma-2x)^2 (mod p^e) $
因此 $t_gamma-2x in R^times$。对 $u in R$，令 $mu = mat(1,u;0,1)$，并考虑
#eqn("30.6.11")[$mu^(-1) phi^v a r p i(gamma) mu = mat(t_gamma-x-u pi^e,u(t_gamma-2x)-u^2 pi^e-pi^(-e)f_gamma(x);pi^e,x+u pi^e)$ \ $ quad equiv mat(t_gamma-x,u(t_gamma-2x)-f_gamma(x)/pi^e;pi^e,x) (mod p^e)"。" $]
因此可以选取 $u$，使得 (30.6.11) 的右上角元素等于 $1$。由 (a) 即得结论。

最后证明 (c)，此时 $e ge 1$ 且 $d_gamma n o t i n R^times$。若 $pi^(-e) f_gamma(x) in R^times$，则由 (30.6.10)，并回看 (30.6.5)，可知 $phi^v a r p i$ 已经在 $O^times$ 下与以 $t_gamma-x$ 为关联元的标准化嵌入共轭。因此由 (a)，$phi^v a r p i$ 与 $phi'$ 等价当且仅当 $x' equiv t_gamma-x (mod p^e)$。最后，设 $f_gamma(x) in p^(e+1)$ 且 $d_gamma in p$。模 $p^e M_2(R)$ 化简后，环 $O/(p^e M_2(R))$ 由上三角矩阵组成，其单位群由对角矩阵以及前一段中所述的 $mu$ 型单位生成。但由 (30.6.11)，$phi^v a r p i(gamma)$ 的每个 $O^times$-共轭的右上角元素都属于 $p$，因此不可能等于 $phi'(gamma)$。□

以上结论给出了一种通过 $R$ 的算术来计算局部嵌入数的方法。

#prop("30.6.12")[对 $s in Z_(ge 1)$，令
$ M(s) := {x in R/p^s : f_gamma(x) equiv 0 (mod p^s)} 。$
则当 $e ge 1$ 时，
$ m(S,O;O^times) = cases(\#M(e) & d_gamma in R^times, \#M(e) + \#img(M(e+1) arrow.r R/p^e) & "否则") 。$]

*证明.* 由引理 30.6.3，集合 $E m b(S,O;O^times)$ 可由标准化嵌入及其在 $v a r p i$ 下的共轭代表。由引理 30.6.9(a)，对应于 $x in M(s)$ 的标准化嵌入彼此不同；由 (b)–(c)，其余共轭嵌入在提升到 $M(e+1)$ 时给出新的嵌入。□

#ex("30.6.14")[令 $R=Z_2$ 且 $S=Z_2[sqrt(-1)]$，于是 $gamma=sqrt(-1)$ 且 $f_gamma(x)=x^2+1$。我们有
$ M(s) = cases({1 mod 2} & s=1, emptyset & s ge 2) 。$
因此由命题 30.6.12，若 $O$ 是 $Z_2$ 上层数为 $2^e$ 的艾希勒序，则
$ m(Z_2[sqrt(-1)],O;O^times) = cases(1 & e le 1, 0 & e ge 2) 。$]

我们记录一个重要的特殊情形。

#lem("30.6.16")[若 $e=1$，且 $S$ 是 $K$ 中的极大 $R$-序（等价地，$S$ 在 $K$ 中整闭），则
$
m(S, O; O^times) = 1 + frac(K, frak(p)).
$]

*证明.* 参照命题 30.6.12，我们先计算 $M(1)$ 的元素个数，也就是有限域 $k=R/frak(p)$ 上满足 $f_gamma(x) equiv 0 (mod frak(p))$ 的解的个数。根据 $frac(K,frak(p))=1,0,-1$，该数分别为 $2,1,0$。若 $d in R^times$，结论即得；因此不妨设 $d n o t i n R^times$，从而 $frac(K,frak(p))=0$。取 $x in M(2)$。我们断言 $(gamma-x)/pi$ 是整的，这与 $S$ 极大矛盾。事实上，$pi^2 mid f_gamma(x)=x^2-t_gamma x+n_gamma=nrd(gamma-x)$，且 $frak(p) mid d_gamma=t_gamma^2-4n_gamma=(t_gamma-2x)^2$，故 $frak(p) mid (t_gamma-2x)=trd(gamma-x)$。因此 $M(2)=emptyset$，计数保持不变。$square$

最后，当 $q=|k|$ 为奇数时，我们可以将命题 30.6.12 完全显式化。

#lem("30.6.17")[设 $|k|=q$ 为奇数，$e ge 1$，并令 $f:=ord_frak(p)(d_gamma)$。

(a) 若 $f=0$，则
$
m(S,O;O^times)=1+frac(K,frak(p)).
$

(b) 若 $e<f$，则
$
m(S,O;O^times)=cases(
2q^((e-1)/2) & "若 e 为奇数",
q^(e/2-1)(q+1) & "若 e 为偶数"
).
$

(c) 若 $e=f$，则
$
m(S,O;O^times)=cases(
q^((f-1)/2) & "若 f 为奇数",
q^(f/2)+q^(f/2-1)(1+frac(K,frak(p))) & "若 f 为偶数"
).
$

(d) 若 $e>f>0$，则
$
m(S,O;O^times)=cases(
0 & "若 f 为奇数",
q^(f/2-1)(q+1)(1+frac(K,frak(p))) & "若 f 为偶数"
).
$]

*证明.* 由于剩余域 $k$ 的特征为奇数，我们可以配方，并且不失一般性地假设 $trd(gamma)=0$，且
$
M(s)=\{x in R/frak(p)^s : x^2 equiv d (mod frak(p)^s)\}.
$
简记 $m=m(S,O;O^times)$，并反复使用命题 30.6.12。

先设 $f=0$。此时 $d_gamma in R^times$，故由命题 30.6.12，$m=|M(e)|$。由亨泽尔引理，对所有 $e ge 1$，当 $d$ 在 $R$ 中是平方或不是平方时，$|M(e)|$ 分别为 $2$ 或 $0$。

接着设 $e<f$。方程 $x^2 equiv 0 (mod frak(p)^s)$ 的解是满足 $x equiv 0 (mod frak(p)^(ceil(s/2)))$ 的元素。因此 $|M(e)|=q^(e-ceil(e/2))=q^(floor(e/2))$，并且
$
|i m a g e(M(e+1) arrow.r R/frak(p)^e)|=q^(e-ceil((e+1)/2)).
$
于是，若 $e$ 为奇数，则 $m=2q^((e-1)/2)$；若 $e$ 为偶数，则
$
m=q^(e/2)+q^(e/2-1)=q^(e/2-1)(q+1).
$

若 $e=f$，则同样有 $|M(e)|=q^(floor(e/2))$。为了计算第二个有贡献的集合，我们必须求解 $x^2 equiv d_gamma (mod frak(p)^(e+1))$。若 $e=f$ 为奇数，则此同余式无解。若 $e$ 为偶数，则必须求解
$
y^2=(x/pi^(f/2))^2 equiv d_gamma/pi^f (mod frak(p)),
$
其中 $pi$ 是 $frak(p)$ 处的一个素元。这个后一个同余式在 $d$ 为平方时有两个解，否则无解。给定这样的解 $y$，原同余式的解为 $x equiv y (mod pi^(f/2+1))$，所以解的个数为 $0$ 或 $2q^(f-(f/2+1))=2q^(f/2-1)$，如所述。

最后，设 $e>f>0$。若 $f$ 为奇数，则 $x^2 equiv d_gamma (mod frak(p)^e)$ 无解。若 $f$ 为偶数，则当 $d_gamma$ 不是平方时无解；否则解如上所述为 $x equiv y (mod frak(p)^(e-f/2))$，总数为
$
2q^(f/2)+2q^(f/2-1)=2q^(f/2-1)(q+1).
$
$square$

另一方面，当剩余域 $k$ 的特征为偶数时，计算会更加复杂！

#rem("30.6.18")[Eichler 很早便研究了最优嵌入 [Eic38b, §2]，并计算了质量公式中来自单位的贡献（即来自将 $Z[omega]$ 和 $Z[i]$ 嵌入极大序 $O$ 的贡献）。随后，他又研究了二次序到其平方自由层数的 Eichler 序中的一般最优嵌入 [Eic56a, §3]。Hijikata [Hij74, §2] 在计算 $Gamma_0(N)$（一般 $N$）上 Hecke 算子的迹时研究最优嵌入，并给出了某些序的嵌入数。另见 Eichler 在模形式基问题背景下的论述 [Eic73, §3]，以及 Pizer 的讲解 [Piz76a, §3]。（更多细节见注 41.5.13。）Brzezinski [Brz91, 推论 1.16]（其中有一处印刷错误，将其标作推论 1.6）给出了 Eichler 序的一般公式（也就是说，将引理 30.6.17 推广到包括 $q$ 为偶数的情形）；其证明方法不同于上述 Hijikata 的方法，结论的组织方式也与引理 30.6.17 略有不同。

然而，这些论文只是开端，后续还有大量成果。其中许多成果是为了追求逐步推广的迹公式而获得的（例如参见 Hashimoto [Hash77] 对结果的综述）。Shimizu [Shz63, §§26–27] 在全实域上研究嵌入数，用以计算椭圆元素对尖形式空间维数公式的贡献，后来又用于迹公式 [Shz65, §3]。Prestel [Pre68, §5] 也研究了全实域上椭圆元素的贡献；Schneider [Schn75] 和 Vignéras [Vig76a, §4] 则更一般地研究了嵌入，其中 Schneider 对实二次域的情形作了明确处理 [Schn77]。

Pizer [Piz76b, §§3–5] 研究了 $Q$ 上剩余分裂序的最优嵌入（见 24.3.7），并将其应用于模形式基问题的更多情形 [Piz76c, Piz80b]。随后 Hijikata–Pizer–Shemanske [HPS89b, §§1–5] 以统一方式发展了基本序（他们称之为特殊序，参见注 24.5.7）的最优嵌入理论；其在迹公式中的应用见他们的专著 [HPS89a]。Brzezinski [Brz90, §3] 也利用对序自同构群的有效描述，在特征不为 $2$ 的情形下，得到了局部 Bass 序（等价地，基本序）的最优嵌入数的递推公式。]

== 30.7　整体嵌入数

现在我们结合前面三节的内容，得到整体嵌入数的公式。

我们回到第 30.4 节的设定，其中 $R$ 是一个整体环。

*30.7.1.* 我们的整体环 $R=R(T)$ 来自一个合格集合 $T subset.eq P l(F)$。（这个集合通常记作 $S$，但为了避免与二次 $R$-代数 $S subset.eq K$ 混淆，我们不这样记。）

除有限多个 $v n o t i n T$ 外，我们有 $O_v tilde.eq M_2(R_v)$，且 $O_v$ 为极大序，$Gamma_v=O_v^times$。由命题 30.5.3(a)，对这样的 $v$，有 $|E m b_(R_v)(S_v,O_v;O_v^times)|=1$。因此，阿代尔嵌入数
$
m(S,O;Gamma)=|E m b_R(S,O;Gamma)|
$
由以下良定义的有限乘积给出：
#eqn("30.7.2")[$m(S,O;Gamma)=p r o d_v m(S_v,O_v;Gamma_v).$]

我们得到第一个整体结果。

#thm("30.7.3")[令 $N=discrd(O)$。则
$
sum_([I] in Cls(O)) m(S,O_L(I);O_L(I)^times)
=h(S) p r o d_(frak(p) mid N) m(S_frak(p),O_frak(p);O_frak(p)^times).
$]

*证明.* 对所有 $frak(p) n o t m i d N$，都有 $O_frak(p) tilde.eq M_2(R_frak(p))$，故结合定理 30.4.7 与 30.7.1 即得。$square$

改用正规化子，我们得到以下结果。

#prop("30.7.4")[设 $O$ 是一个极大序，且 $|Cls(O)|=1$。则
$
m(S,O;N B^times(O))=h(S).
$]

*证明.* 证明与定理 30.7.3 相同，再进一步应用命题 30.5.3，说明所有局部嵌入数都等于 $1$。$square$

下面是一个重要且有说明性的特殊情形。

#ex("30.7.5")[令 $D=disc_R(B)$，并设 $O subset.eq B$ 是一个层数为平方自由数 $M$ 的 Eichler $R$-序，因此 $discrd(O)=D M$。进一步设 $S$ 是 $K$ 中的极大 $R$-序。此时定理 30.7.3 给出
$
sum_([I] in Cls(O))m(S,O_L(I);O_L(I)^times)
=h(S) p r o d_(frak(p) mid D)(1-frac(K,frak(p))) p r o d_(frak(p) mid M)(1+frac(K,frak(p))),
$
其中 $frak(p) mid D$ 处的局部嵌入数由命题 30.5.3(b) 计算，而 $frak(p) mid M$ 处的局部嵌入数由引理 30.6.16 计算。

进一步设 $B$ 是 $T$-非定定的，且 $|Cl_Omega(R)|=1$；于是由推论 28.5.17（强逼近的一个应用），$|Cls(O)|=|Cl_Omega(R)|$，故
#eqn("30.7.6")[$m(S,O;O^times)
=h(S) p r o d_(frak(p) mid D)(1-frac(K,frak(p))) p r o d_(frak(p) mid M)(1+frac(K,frak(p))).$]]

分圆序的嵌入尤其值得关注。

#ex("30.7.7")[考虑 $F=Q$ 且 $R=Z$ 的情形。令 $D=disc(B)$，并设 $O$ 是层数为 $M$ 的 Eichler 序，因此 $N=D M=discrd(O)$。我们回顾一下，$D$ 是平方自由数，且 $gcd(D,M)=1$。设 $B$ 非定定。由定理 28.2.11（强逼近的一个应用），$|Cls(O)|=1$。

若 $K supset.eq Q$ 是分圆二次扩张，则 $K=Q(omega)=Q(sqrt(-3))$ 或 $K=Q(i)=Q(sqrt(-4))$，相应的整数环分别为 $Z_K=Z[omega]$ 和 $Z_K=Z[i]$，且二者的类数均为 $1$。利用引理 30.6.17 计算局部嵌入数，定理 30.7.3 遂给出
$
m(Z[omega],O;O^times)=cases(
p r o d_(p mid D)(1-frac(-3,p)) p r o d_(p mid M)(1+frac(-3,p)) & "若 9 notdiv M",
0 & "若 9 mid M"
).
$

类似地，利用式 (30.6.15)，有
$
m(Z[i],O;O^times)=cases(
p r o d_(p mid D)(1-frac(-4,p)) p r o d_(p mid M)(1+frac(-4,p)) & "若 4 notdiv M",
0 & "若 4 mid M"
).
$

若不加进一步假设，就很难从定理 30.4.7 中对左序求和的项里分离出 $m(S,O;O^times)$。在下一章中，我们将证明，$B$ 是 $T$-非定定这一假设几乎足够。]

== 30.8　类数公式

本节将说明，如何利用最优嵌入理论把质量公式转化为类数公式，这一思路遵循 Eichler。

在本节中始终假设 $B$ 是 $T$-定定的。由引理 26.5.1，群 $O^times/R^times$ 是有限群；令 $w_O=[O^times:R^times]$。

*30.8.1.* 对于 $O^times/R^times$ 的一个非平凡循环子群，我们关联到它在 $F$ 上生成的二次域 $K$；这样的域必为分圆域，且对某个循环子群阶数 $q$，有 $K tilde.eq F(zeta_(2q))"。"（$ 只有某些 $F(zeta_(2q))$ 会成为 $F$ 的二次扩张，并且不同的 $q$ 可能对应同构的二次域。）

反过来，给定一个包含 $F$ 的二次域 $K$，我们得到循环子群 $(K^times c a p O^times)/R^times$，它可能是平凡的。

#lem("30.8.2")[每个非平凡的 $alpha R^times in O^times/R^times$ 都属于唯一一个极大循环子群。]

*证明.* 由于 $O^times/R^times$ 有限，$alpha$ 至少属于一个极大循环子群；若它属于两个这样的子群，则相应的二次域都包含由 $alpha$ 对应的域，因此由次数可知这两个域相等，进而由极大性可知这两个循环子群相等。□

*30.8.3.* 回忆一下，$m(S, O; O^times)$ 计数最优嵌入 $phi: S arrow.r O$ 在 $O^times$ 共轭下的等价类。由于 $O^times/R^times$ 有限，集合 $op("Emb")(S, O)$ 本身也是有限的。恰有两个嵌入给出相同的像 $phi(S)$，它们相差一个（必然非平凡的）标准对合。$O^times$ 在 $phi in op("Emb")(S, O)$ 上的稳定子为 $O^times c a p phi(S) = phi(S)^times tilde.eq S^times$。令 $w_S = [S^times : R^times]$。我们已经证明
#eqn("30.8.4")[$m(S, O; O^times) = frac(2w_S, w_O) \#{phi(S) subset.eq O : phi in op("Emb")(S; O)}.$]

#prop("30.8.5")[我们有
#eqn("30.8.5")[$1 - frac(1, w_O) = frac(1, 2) sum_(q ge 2, [S^times : R^times] = q) (1 - frac(1, q)) m(S, O; O^times).$]]

*证明.* 我们按极大循环子群对群 $O^times/R^times$ 进行计数，并将平凡类单独处理。由引理 30.8.2，每个非平凡的 $alpha R^times in O^times/R^times$ 都属于唯一一个阶为 $q ge 2$ 的极大循环子群：这样的子群形如 $phi(S)^times/R^times$，其中 $phi(S) subset.eq O$ 是一个最优嵌入的序，并且该子群有 $q - 1$ 个非平凡元素。因此
$
w_O - 1 = sum_(q ge 2, S subset.eq K_q, [S^times : R^times] = q) (q - 1) \#{phi(S) subset.eq O : phi in op("Emb")(S; O)}.
$

代入式 (30.8.4)，得到
$
w_O - 1 = sum_(q ge 2, S subset.eq K_q, [S^times : R^times] = q) frac((q - 1) m(S, O; O^times) w_O, 2q).
$

两边除以 $w_O$，即得结论。□

现在回顾艾希勒质量公式（主定理 26.1.5），它给出加权类数的显式公式
$
m a s s(Cls O) := sum_([I] in Cls O) frac(1, w_I),
$
其中 $w_I = [O_(L(I))^times : R^times]$。

#thm("30.8.6", title: [艾希勒类数公式])[设 $R$ 是具有合格集合 $T$ 的整体环，设 $B$ 是 $F = F r a c R$ 上一个 $T$-定的四元数代数，且 $O subset.eq B$ 是一个 $R$-序。那么
#eqn("30.8.6")[$\# Cls O = m a s s(Cls O) + frac(1, 2) sum_(q ge 2, [S^times : R^times] = q) (1 - frac(1, q)) h(S) m(S, O; O^times),$]
其中内层求和遍历所有满足 $S supset.eq R$ 且 $[S^times : R^times] = q in bb(Z)_(ge 2)$ 的二次 $R$-代数 $S$，并且 $h(S) = \# Pic S$。]

*证明.* 对每个满足 $[I] in Cls O$ 的序 $O_(L(I))$ 应用命题 30.8.5 并求和，得到
$
sum_([I] in Cls O) frac(1, w_I)
= \# Cls O - m a s s(Cls O)
$
$
= frac(1, 2) sum_(q ge 2, [S^times : R^times] = q) (1 - frac(1, q)) sum_([I] in Cls O) m(S, O_(L(I)); O_(L(I))^times)
$
$
= frac(1, 2) sum_(q ge 2, [S^times : R^times] = q) (1 - frac(1, q)) h(S) m(S, O; O^times),
$
最后一个等号由定理 30.4.7 得出。□

艾希勒类数公式（主定理 30.8.6）中的表达式涉及较多算术结构，但可以有效计算。在特殊情形下，它们给出相当简单的公式，正如前文所述。

#ex("30.8.7")[当 $F = bb(Q)$ 时，主定理 30.8.6 给出定理 30.1.5 中的公式，其中局部类数的计算见例 30.7.7。]

#rem("30.8.8")[平方自由层数的艾希勒序（即遗传序）的类数公式由 Eichler 给出 [Eic56a, Satz 10–11]；任意层数的 $bb(Q)$ 上艾希勒序的类数公式（如例 30.8.7）由 Pizer 给出 [Piz76a, Theorem 16]。主定理 30.8.6 由 Vignéras [Vig80a, Corollaire V.2.5] 和 Körner [Kör87, Theorem 2] 证明。关于进一步的参考资料和讨论（涉及局部嵌入数的计算），见注 30.6.18。]

*30.8.9.* 设 $K supset.eq F$ 是一个二次域扩张，$R_K$ 是 $R$ 在 $K$ 中的整闭包，且 $S subset.eq K$ 是一个导子为 $f$ 的 $R$-序。那么有正合列
#eqn("30.8.10")[$1 arrow.r S^times arrow.r R_K^times arrow.r frac((R_K / f R_K)^times, (R / f)^times) arrow.r Pic S arrow.r Pic R_K arrow.r 1,$]
由此得到 Dedekind 公式
#eqn("30.8.11")[$h(S) = frac(h(R_K), [R_K^times : S^times]) N(f) product_(p | f) (1 - frac((K/p), N(p))).$]
其中 $N$ 是绝对范数，而 $(K/p)$ 的全局定义见第 30.5.2 节：
$
(K/p) = cases(
-1 & "若" p "在" K "中惰性分解；",
0 & "若" p "在" K "中分歧；",
1 & "若" p "在" K "中分裂。"
)
$

== 30.9　型数公式

我们继续沿用上一节的假设。计算类数的方法还可进一步用于计算型数。方法确实非常相似：重排推论 18.5.12，得到
#eqn("30.9.1")[$\# Typ O = frac(\# Cls O, \# Pic_R O) + sum_([O'] in Typ O) frac(1, z_(O') ),$]
其中 $z_(O') = [N_(B^times)(O') : F^times O'^times]$。但现在规范化子群的结构也会起作用；至少对于艾希勒序，可以用某些嵌入数给出类似于类数公式 30.8.6 的型数公式。遗憾的是，即使在 $bb(Q)$ 上，这些公式也很快变得十分复杂！为了展示已有结果的范围，本节给出一个特殊但有趣的情形下的型数公式；该结果最初由 Deuring [Deu51] 得出。更多参考资料见注 30.9.12。

#prop("30.9.2", title: [Deuring])[设 $B$ 是 $bb(Q)$ 上判别式为素数 $p$ 的定四元数代数，且 $O subset.eq B$ 是一个极大序。那么当 $p = 2, 3$ 时，$\# Typ O = 1$；当 $p ge 5$ 时，
#eqn("30.9.2")[$\# Typ O = frac(1, 2) \# Cls O + frac(1, 4) [h(-p)] + frac(1, 2) h(-4p),$]
其中当 $p equiv 3 (mod 4)$ 时 $[h(-p)] = h(-p)$，否则 $[h(-p)] = 0$。]

*证明.* 根据式 (30.9.1)，我们先考虑皮卡群 $Pic O$（取 $R = bb(Z)$）：由 18.4.8，$Pic(O) tilde.eq bb(Z)/2 bb(Z)$，其生成元是唯一满足 $nrd(J) = p$ 的右理想 $J subset.eq O$。该理想 $J$ 自动是双边理想，并包含所有约化范数被 $p$ 整除的元素（见 13.3.7）；因此，$J$ 是主理想，当且仅当存在元素 $alpha in O$ 使得 $nrd(alpha) = p$，这又当且仅当 $z_O = 2$。
因此，式 (30.9.1) 化为
#eqn("30.9.3")[$\# Typ O = frac(1, 2) \# Cls O + frac(1, 2) sum_([O'] in Typ O) \#{J' subset.eq O' : J' "是满足" nrd(J') = p "的主右理想"}.$]

现在我们用嵌入数来计算这个和。首先，映射 $alpha mapsto alpha O$ 给出
#eqn("30.9.4")[$\#{J subset.eq O : J "是满足" nrd(J) = p "的主右理想"} = frac(1, 2w_O) \#{alpha in O : nrd(alpha) = p},$]
其中 $w_O = [O^times : bb(Z)^times]$。

接下来我们断言，若 $alpha in O$ 且 $nrd(alpha) = p$，则 $trd(alpha) = 0$，即 $alpha^2 + p = 0$。事实上，若 $t = trd(alpha)$，则域 $K = bb(Q)(alpha)$ 的判别式为 $t^2 - 4p < 0$（因为 $B$ 是定代数），故 $abs(t) < 2 sqrt(p)$。若 $t ne 0$，则多项式 $x^2 - t x + p$ 在模 $p$ 下分裂，因此 $p$ 在 $K$ 中分裂；但 $K_p arrow.r B_p$，而 $B_p$ 是除代数，所以 $K_p$ 是一个域，矛盾。故 $t = 0$。

有了这些结果，我们便可引入嵌入数理论。我们有
#eqn("30.9.5")[$\#{alpha in O : nrd(alpha) = p} = \#{alpha in O : alpha^2 + p = 0} = sum_(S supset.eq bb(Z)[sqrt(-p)]) \# op("Emb")(S, O).$]
群 $O^times/{±1}$ 如 30.8.3 中那样通过共轭作用于 $op("Emb")(S, O)$，且没有不动点：因为 $p ne 2, 3$，故 $S^times = {±1}$。因此
#eqn("30.9.6")[$\# op("Emb")(S, O) = w_O m(S, O; O^times).$]

结合式 (30.9.4)、(30.9.5) 和 (30.9.6)，再代入式 (30.9.3)，得到
#eqn("30.9.7")[$\# Typ O = frac(1, 2) \# Cls O + frac(1, 4) sum_(S supset.eq bb(Z)[sqrt(-p)], [O'] in Typ O) m(S, O'; O'^times).$]

由式 (30.4.21)（即重写定理 30.4.7），对于 $S supset.eq bb(Z)[sqrt(-p)]$，有
$
sum_([O'] in Typ O) h(O') m(S, O'; O'^times) = h(S) m(S, O; O^times),
$
其中 $h(O') = [Idl O' : PIdl O']$；但由首段可知，只要 $m(S, O'; O'^times) ne 0$，就有 $h(O') = 1$。因此我们可以代入式 (30.9.7)，得到
#eqn("30.9.8")[$\# Typ O = frac(1, 2) \# Cls O + frac(1, 4) sum_(S supset.eq bb(Z)[sqrt(-p)]) h(S) m(S, O; O^times).$]

序 $O$ 是极大序，因此阿代尔嵌入数是命题 30.5.3 中计算的局部嵌入数之积。只有在 $p$ 处可能有非零贡献；由于 $p ne 2$，序 $S$ 是极大序，而 $K$ 分歧，因此 $m(S_p, O_p; O_p^times) = 1$，从而 $m(S, O; O^times) = 1$。

最后，当 $p equiv 1 (mod 4)$ 时，判别式为 $-4p$ 的序 $bb(Z)[sqrt(-p)]$ 是极大序，故该和就是 $h(-4p)$；当 $p equiv 3 (mod 4)$ 时，这个序包含于判别式为 $-p$ 的极大序中，因此该和为 $h(-p) + h(-4p)$。结论得证。□

#rem("30.9.9")[关于命题 30.9.2 的另一种直接证明（使用椭圆曲线），见 Cox [Cox89, Theorem 14.18]。]

*30.9.10.* 命题 30.9.2 中类数之和可以统一地用整数环改写如下：

$[h(-p)] + h(-4p) = op("card") Cl(bb(Q)(sqrt(-p))) cdot cases(1 & "若 " p equiv 1 (mod 4), 4 & "若 " p equiv 3 (mod 8), 2 & "若 " p equiv 7 (mod 8))$

当 $p equiv 1 (mod 4)$ 时，无须做任何处理。当 $p equiv 3 (mod 4)$ 时，根据 $2$ 在 $K = bb(Q)(sqrt(-p))$ 中是惰性还是分裂的，有

$h(-4p) = cases(3h(-p) & "若 " p equiv 3 (mod 8), h(-p) & "若 " p equiv 7 (mod 8))$

#rem("30.9.11")[在第 42.1–42.2 节中，我们将四元数代数与超奇异椭圆曲线联系起来；用这种语言，命题 30.9.2 给出了定义在 $bb(F)_p$ 上的超奇异椭圆曲线在同构意义下的个数公式。]

#rem("30.9.12")[Eichler [Eic56a, Satz 11] 给出了全实域上定定遗传序的型数公式；该公式存在错误，Peters [Pet69, Satz 14, Satz 15] 在类数为 $1$ 的域上对其作了修正，而 Pizer [Piz73, Theorem A] 则在一般情形下作了修正。Pizer [Piz76a, Theorem 26] 给出了 $bb(Q)$ 上（一般）艾希勒序的型数公式。最后，Vignéras [Vig80a, Corollaire V.2.6] 给出了艾希勒序的一个“结构性”型数公式（未对求和作显式计算），而 Körner [Kör87, Theorem 3] 给出了一个一般的型数公式。关于其在整体域上素指标中心单代数中的全定定序情形的推广，参见 Brzezinski [Brz97]。]

== 习题

#exer("30.1")[如第 30.1 节，设 $k ge 1$，令
$r_k(n) := op("card"){(x_1, x_2, ..., x_k) in bb(Z)^k : x_1^2 + x_2^2 + dots + x_k^2 = n}$。
我们已经给出了 $r_3(n)$、$r_4(n)$ 的公式。为完整起见，请验证：当 $n$ 是平方数时 $r_1(n)=2$，否则 $r_1(n)=0$；并用 $n$ 在环 $bb(Z)[i]$ 中的分解给出 $r_2(n)$ 的公式。]

#exer("30.2")[▷ 设 $B$ 是 $bb(Q)$ 上的四元数代数，$O subset B$ 是一个序，$K$ 是一个二次域，并且有嵌入 $K arrow.r B$。假设 $S = K c a p O$ 是 $K$ 的整数环。

(a) 设 $b subset K$ 是一个可逆分式 $S$-理想。证明 $b O c a p K = b$。[提示：由于 $1 in O$，有 $b O c a p K supset.eq b$。对于另一边的包含关系，考虑
$(b O c a p K) cdot b^(-1)b subset.eq (bb^(-1)O c a p K) cdot b = b$。]

(b) 将 (a) 的证明改写为伊代尔语言。]

#exer("30.3")[▷ 设 $n equiv 1, 2 (mod 4)$。

(a) 设 $p$ 是奇素数，且 $alpha, alpha' in Mat_2(bb(Z)_p)$ 满足 $alpha^2 + n = 0$。证明存在 $mu in op("GL")_2(bb(Z)_p)$，使得 $alpha' = mu^(-1) alpha mu$。

(b) 设 $B_2 = (-1,-1)_(bb(Q)_2)$，$O_2$ 是其赋值环。证明若 $alpha, alpha'$ 具有相同的约化特征多项式，则存在 $nu in N_(B_2^times)(O_2)$，使得 $alpha' = nu^(-1) alpha nu$。[提示：$N_(B_2^times)(O_2) = B_2^times$。]

(c) 综合 (a) 和 (b)，推出式 (30.2.4)。]

#exer("30.4")[由定理 30.4.7 推出高斯定理（定理 30.1.3）。]

#exer("30.5")[设 $m,n in bb(Z)_(>0)$ 是互素的奇数，且 $m < 2sqrt(n)$。证明下列方程有 $12h(m^2 - 4n)$ 组解：
$ a^2 + b^2 + c^2 + d^2 = n $
$ a + b + c + d = m $
其中 $a,b,c,d in bb(Z)$。[提示：考虑赫尔维茨序中的单位 $(1-i-j-k)/2$。]]

#exer("30.6")[将定理 30.1.5 特化到 $D=p$、$N=1$ 的情形如下。设 $B$ 是判别式为素数 $D=p$ 的定定 $bb(Q)$ 上四元数代数，$O subset B$ 是一个极大序（即等级 $M=1$ 的艾希勒序）。证明
$op("card") Cls(O) = cases(1 & "若 " p = 2, 3, (p - 1)/12 & "若 " p equiv 1 (mod 12), (p + 7)/12 & "若 " p equiv 5 (mod 12), (p + 5)/12 & "若 " p equiv 7 (mod 12), (p + 13)/12 & "若 " p equiv 11 (mod 12))$。]

#exer("30.7")[设 $R$ 是局部环，$O$ 是等级为 $p$ 的艾希勒 $R$-序（因此 $O$ 是遗传序，但不是极大序）。设 $K$ 是一个二次 $F$-代数，$S subset.eq K$ 是一个 $R$-序。证明
$m(S,O;O^times) = emptyset$
当且仅当 $S$ 是极大序且 $(K/p) = -1$。]

#exer("30.8")[设 $B$ 是判别式为 $D$ 的 $bb(Q)$ 上不定四元数代数，$O subset B$ 是一个艾希勒序。设 $S subset.eq K$ 是判别式为 $d_S = d f^2$ 的二次序，其中 $d$ 是基本判别式。

(a) 假设 $O$ 是极大序。证明存在最优嵌入 $S arrow.r O$，当且仅当对所有 $p | D$，都有 $(K/p) ne 1$ 且 $p n o t i n f$。

(b) 假设 $O$ 是等级为 $M$ 的艾希勒序，并且（为简单起见）$N := D M$ 是奇数。证明存在最优嵌入 $S arrow.r O$，当且仅当以下条件成立：
- 对所有 $p | D$，都有 $(K/p) ne 1$。
- 对每个 $p^e parallel M$，或者 $(K/p) = 1$，或者 $p^e | d_S$。

[提示：回忆 $op("card") Typ(O) = 1$。]

[通过在 $bb(Q)_2$ 上分析 $p=2$ 处的局部嵌入，可以将此结果推广到所有 $N$。]]

#exer("30.9")[设 $F = bb(Q)(sqrt(d))$ 是判别式 $d > 0$ 的实二次域。证明存在 $q in {2,3}$ 使得 $[F(zeta_(2q)) : F] = 2$，当且仅当 $d = 5, 8, 12$。]

#exer("30.10")[设 $R$ 是分式域为 $F$ 的整体环，$B$ 是 $F$ 上的四元数代数，且 $O,O' subset.eq B$ 是极大 $R$-序。设 $K subset.eq B$ 是 $B$ 中的二次 $F$-代数，并假设 $K c a p O = K c a p O'$；令 $S$ 为这个共同的、最优嵌入的二次 $R$-序。证明存在一个可逆分式 $S$-理想 $a subset.eq K$，使得 $O a = a O'$。[提示：该命题是局部的，因此取艾希勒序 $O c a p O'$ 和 $S$ 中的生成元 $gamma$，使其具有标准形式；证明存在 $mu_p in O^times cong op("GL")_2(R)$ 和 $alpha_p in S_p$，使得 $mu_p alpha_p = v a r p i_p$，其中 $v a r p i_p$ 生成正规化子。]]

#exer("30.11")[本题中，我们将以自包含的方式证明最优嵌入的局部—整体原理。[若要了解更精确的结果，请继续阅读第 31 章！]设 $F$ 是数域，整数环为 $R$。设 $B$ 是 $F$ 上的四元数代数，$O subset.eq B$ 是一个 $R$-序。设 $K$ 是二次 $F$-代数，$S subset.eq K$ 是一个 $R$-序。假设 $K arrow.r B$；等价地，由嵌入的局部—整体原理（命题 14.6.7），每个位 $v in P l F$ 都不在 $K$ 中分裂。

(a) 假设对 $R$ 的所有素理想 $p$，都存在一个最优嵌入 $phi_p : S_p arrow.r O_p$。证明存在一个序 $O' in Gen(O)$（因此 $O'$ 与 $O$ 局部同构）以及一个最优嵌入 $phi : S arrow.r O'$。[提示：选取一个包含 $S$ 的极大序，并作有限次局部修正。]

(b) 现在假设 $op("card") Cl_G(O) = 1$。证明存在一个最优嵌入 $phi : S arrow.r O$。

(c) 证明 (a) 和 (b) 都可由迹公式（定理 30.4.7）推出。]

#exer("30.12")[直接证明推论 30.4.23。]
