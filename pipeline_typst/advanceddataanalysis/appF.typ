// 自动生成：appF
#import "style.typ": *
#import "cetzfigs.typ": cetz-figs

= 附录 F　相对分布与拟合优度光滑检验

在$§5.2.2.3,""$中，我们看到了如何利用分位数函数把均匀分布的随机数变成具有基本任意分布的随机数。本章将介绍两种密切相关、但方向相反的数据分析工具，它们试图把数据变成均匀分布的数。其一是光滑检验，它把许多问题转化为检验均匀分布的问题。其二是相对分布，它为我们提供了一种比较整个分布（而非期望或方差等特定统计量）的方法。

== F.1 拟合优度光滑检验

=== F.1.1 从连续累积分布函数到均匀分布

假设$X$具有概率密度函数$f,""$，且$f$是连续的。相应的累积分布函数$F$就是连续且严格递增的（在$f"".$的支撑集上）。由于$F$是一个固定的函数，我们可以问$F(X)$的概率分布是什么。显然，

#deq("F.2")[$"Pr" (F(X) <=0) = 0 \ "Pr" (F(X) <=1) = 1$]

由于$F$连续且严格递增，它存在反函数，即分位数函

#deq(none)[$""<= <=""$]

数$Q,""$，它同样连续且严格递增。于是，对于 0$a$1，

#deq("F.5")[$"Pr" (F(X) <=a) = "Pr" (Q(F(X)) <=Q(a)) \ = "Pr" (X<=Q(a)) \ =F(Q(a)) =a$]

因此，当$F$连续且严格递增时，$F(X)$在单位区间上服从均匀分布，

#deq("F.6")[$F(X) ∼ "Unif"(0, 1)$]

如果$X$的分布是$F,""$，但我们猜测它服从某个其他分布，其累积分布函数为$F_0,""$，那么这个技巧就不管用了。$F_0(X)$仍然会落在单位区间内，但它将不再服从均匀分布：

只有当$X$确实服从$F.$分布时，这才成立。反之，如果$X$服从的是比如$F_0,""$分布，那么$F(X)$仍然会落在单位区间内，但它将不再服从均匀分布：

#deq("F.8")[$"Pr" (F_0(X) <=a) = "Pr" (X<=Q_0(a)) \ =F(Q_0(a)) =a$]

因为 $F_0$ =$Q^(-1).$

综合以上，我们看到，当 $X$ 具有连续分布时，$F(X) ∼$Unif(0$"", 1""$ 当且仅当 $F$ 是其累积分布函数

#deq(none)[$∼$]

$X.$这意味着我们可以把检验 $X$$F$ 是否成立的问题，归结为检验 $F(X)$ 是否服从均匀分布的问题。我们只需解决一个检验问题，而不必针对许多不同分布分别解决许多不同的检验问题。

=== F.1.2 检验均匀性

现在我们有一个随机变量，设为$Y ,""$它取值于单位区间 \[0$"", 1"",""$我们想检验它是否服从均匀分布。有几种不同的方法可以做到这一点。一种常用的策略是使用 Kolmogorov-Smirnov 检验：计算 K-S 距离，

#deq("F.9")[$d_("KS")="max" F_(hat((n,Y))) (a) -a \ a ∈[0,1]$]

其中$hat(F)_(n,Y) (a)$是 $Y ,""$ 的经验累积分布函数，然后查 K-S 检验相应的 $p-$值。这里也可以使用任何其他单样本非参数检验，比如 Cramér-von Mises 检验或 Anderson-Darling 检验#footnote[你甚至可以使用 $chi^2$ 检验，但这样做很愚蠢。由于 $chi^2$ 检验要求数据是离散的，使用它就意味着要把连续取值分箱，从而破坏信息，却毫无益处。$d$ $j=1$]在合适的情形下，这些检验都能表现得相当好，而且它们的优点是，除了输入 `ks.test` 之类的命令之外，几乎不需要额外的工作。

=== F.1.3 Neyman 光滑检验

然而，直接套用现成的检验来检查均匀性有两个缺点。其一，事实证明这些检验的功效往往不太高。其二，在某种意义上更为严重：拒绝均匀性的原假设并不能告诉你均匀性是如何被破坏的——它没有提示任何自然的备择假设。

正如你从我提出这些问题中所能猜到的，有一种检验可以同时避免这两个困难，称为 Neyman 光滑检验。它的做法是把单位区间上的均匀分布嵌入到一个更大的备择分布类中，然后针对这些备择分布检验均匀性这一原假设。

这些备择分布的概率密度函数都具有如下形式

#deq("F.10")[$( frac(product_(e^j)^d_(=1)"thetajhj"_(y), z(theta)) \ g(y;theta) ≡ 0 <=y<=1)$]

0（其他情形）其中 $h_j$ 是经过精心挑选的函数（见下文），而归一化#strong[因子]或配分函数 $z(theta)$ 只是用来保证密度积分等于 1：

#deq("F.11")[$sum_(1d) \ z(theta) ≡ e product^(j=1"thetajhj"(y))d y \ 0$]

无论我们为$h_j,""$选取什么函数，均匀性都对应于 $theta$ = 0 的选择，因为此时密度就是 1。当 $theta$ 稍微偏离 0 时，密度就平滑地偏离均匀性；检验的名称由此而来。

为了保证一切顺利，我们需要对函数 $h_j:$ 施加一些要求：它们必须彼此正交，并且与常函数正交，

#deq("F.13")[$sum_1 \ h_j(y)d y= 0 \ 0 \ sum_1 \ h_j(y)h_k(y)d y= 0 \ 0$]

并且在幅值上归一化，

#deq("F.14")[$sum_1 \ h^2(y)d y= 1 \ j \ 0$]

进一步的细节虽然在实践中很重要，但并不影响对这一检验总体思想的把握，因此我将其推迟到 $§$F.1.3.1 再讨论。

我们可以用极大似然法估计 $theta$。由于均匀分布对应于 $theta$ = 0，我们可以用似然比检验来检验 $theta$ = 0 这一假设，备择假设为 $theta$ = 0。记 $ℓ(theta)$ˆ) 为极大似然估计下的对数似然，$ℓ(0)$ 为原假设下的对数似然，则根据似然比的一般结果，在原假设下，当 $n ->∞,""$

#deq("F.15")[$2(ℓ(theta ˆ) -ℓ(0)) ⇝chi^2 \ d$]

事实上，$ℓ(0)$ = 0（为什么？），所以我们只需计算备择假设下的对数似然，并且当且仅当该对数似然较大时拒绝均匀性。

另一种做法——这也是 Neyman 最初的建议，也就是通常所说的他的“光滑检验”——是计算每个 $h_j,""$ 的样本均值

#deq("F.16")[$h_j= frac(1, n) sum_(i=1)^(n) h_j(y_i)$]

并构造检验统计量

#deq("F.17")[$Ψ^2=n sum h^2 \ j$]

它在原假设下同样服从 $chi^2_d$ 分布。#footnote[要理解其中的原理，请注意在原假设下，由大数定律有 $h j ->0$。2（这里就用到了与常数函数 $h 0(y) = 1$ 正交$""_√(#h(0.25em))$这一性质。）将 $h j$乘以 $n$ 相当于考察 $n h j,""$，根据中心极限定理，它应当是一个高斯变量；$""_√(#h(0.25em))$ 该高斯变量的方差$""_√(#h(0.25em))$为 1。（这里就用到了对每个 $h j$ 的归一化。）最后，$n h j$ 与2 $n h k$ 互不相关。（这里就用到了 $h j$ 之间的相互正交性。）因此，Ψ 统计量是 $d$ 个互不相关的标准高斯变量之和，服从 $chi^2_d$ 分布。] 

可以证明，Neyman 的光滑检验在某种意义上对这类光滑备择假设具有最优的功效——具体细节可参见 Rayner and Best (1989) 或 Bera and Ghosh (2002)。更重要的是，从数据分析的角度看，当我们拒绝均匀性的原假设时，我们有一个现成的备择模型可以退而使用，即 $g(y; theta)$ˆ)。

要让这一切得以实现，我们必须选取一些“基函数” $h_j,""$，并且需要决定要使用多少个，$d.$

#emph[F.1.3.1 函数基的选取] Neyman 最初建议使用标准正交多项式作为基函数：$h_j$ 是一个次数为 $j,""$ 的多项式，它与之前所有多项式正交，

#deq("F.18")[$sum_1 \ h_j(y)h_k(y)d y= 0 ∀ k<j \ 0$]

包括常数“多项式” $h_0(y) = 1,""$ 在内，并且被归一化为大小为 1，

#deq("F.19")[$sum_1 \ h^2(y)d y= 1 \ j \ 0$]

由于次数为 $j,""$ 的多项式共有 $j$ + 1 个系数，而这就给出了 $j + 1$ 个方程，因此该多项式被唯一确定。事实上，存在递推公式，可以由之前各多项式的系数#footnote[事实上，Neyman 提议使用的多项式，正如他自己所知，正是“勒让德多项式”，$-$不过许多数学教材（以及维基百科）给出的是定义在 \[1$"", 1"",""$ 而非 \[0$"", 1"".$ 上的版本。若 $l j$ 是定义在 \[$-1, 1"",""$ 上的多项式，则 $h j(y) =l j(2(y -0.5)).$]求出 $h_j$ 的系数。图 F.1 展示了这些多项式中的前几个，以及它们的指数化版本（即出现在式 F.10 中的形式）。

经验表明，基函数的具体选择并不像确保它们标准正交那样重要。例如，可以使用 $h_j(y) =c_j$ cos 2$"pijy",""$，其中 $c_j$ 是一个归一化常数#footnote[如果这让你联想到傅里叶分析，那你是对的。]。

#emph[F.1.3.2 基函数个数的选择] 随着式 F.10 中的 $d$ 增大，我们在“均匀性”这一原假设的备择假设中纳入了越来越多的分布。事实上，由于 \[0$"", 1""$ 上的任何光滑函数都可以被足够高阶的多项式任意逼近#footnote[这一点看似显然，但要把它表述得严格（“光滑”和“任意逼近”是什么意思？），靠的是“Stone-Weierstrauss 定理”。多项式在这里并没有什么神奇之处；我们同样可以使用正弦和余弦，或许多其他函数基。]，当我们让 $d ->∞$ 时，最终所有连续分布（除均匀分布外）都会成为备择假设的一部分。然而，使用较大的 $d$ 意味着

```r
par(mfrow = c(2, 1))
h1 <- function(y) {
   sqrt(12) * (y - 0.5)
}
h2 <- function(y) {
   sqrt(5) * (6 * (y - 0.5)^2 - 0.5)
}
h3 <- function(y) {
   sqrt(7) * (20 * (y - 0.5)^3 - 3 * (y - 0.5))
}
curve(h1(x), ylab = expression(h[j](y)), xlab = "y")
curve(h2(x), add = TRUE, lty = "dashed")
curve(h3(x), add = TRUE, lty = "dotted")
legend(legend = c(expression(h[1]), expression(h[2]), expression(h[3])), lty = c("solid",
   "dashed", "dotted"), x = "bottomright")
curve(exp(h1(x)), ylab = expression(e^h[j](y)), xlab = "y")
curve(exp(h2(x)), add = TRUE, lty = "dashed")
curve(exp(h3(x)), add = TRUE, lty = "dotted")
legend(legend = c(expression(h[1]), expression(h[2]), expression(h[3])), lty = c("solid",
   "dashed", "dotted"), x = "bottomright")
par(mfrow = c(1, 1))
```

```r
x <- (1:1e+06)/1e+06
z <- sum(exp(h1(x) + h2(x) - h3(x)))/1e+06
curve(exp(h1(x) + h2(x) - h3(x))/z, xlab = "y", ylab = expression(g(y, theta)))
abline(h = 1, col = "grey")
```

#fig("F.2", [光滑备择密度的示意：使用与之前相同的基函数，取 $theta 1$ = 1，$theta 2$ = 1，$theta 3$ =$-1.$ R 代码的前两行通过简单的数值积分计算归一化常数 $z(theta)$。灰线表示均匀密度。], image("figures/fig_F_2.png", width: 86%))

要估计大量参数，这意味着我们面临过拟合的风险。该怎么办？

Neyman 最初的建议是在查看数据之前先猜测一个特定的 $d$ 值，并坚持使用它。（他认为 $d$ = 4 通常就足够了。）更现代的做法则试图自适应地选取一个好的 $d.$ 值。我们可以尝试通过基于对数似然的交叉验证来实现，但在已实现的软件中，通常的做法是选取$d$以最大化 Schwarz 信息准则：

#deq("F.20")[$d^""*= "argmax" frac(1, n) ℓ(hat(theta)^((d))) - frac(d, 2) frac("log" n, n) \ d$]

它对每个参数施加一个额外的惩罚（$d"",""$，惩罚的大小取决于数据量的多少，并且随着 $n$ 的增大而相对变得更加严苛#footnote[在文献中，常见该准则被写成整体乘以 $n,""$ 甚至乘以 2$n.$ 的形式。此外，它常被称为“贝叶斯信息准则”，即 BIC。这个名称并不恰当，因为尽管 Schwarz (1978) 是这么认为的，它其实与贝叶斯法则乃至贝叶斯统计毫无关系。最好把它看作交叉验证的一种快速、但非常粗糙且并不总是十分准确的近似。如果想了解更多，Claeskens and Hjort (2008) 或许是最好的参考文献。]。因此，在数据驱动的光滑检验（Kallenberg and Ledwina, 1997）中，我们选取 $d^""*""$

利用式 F.20，然后用 $d^""*.$ 计算检验统计量

不幸的是，由于 $d^""*""$（通过数据）是随机的，那个说检验统计量在原假设下服从 $chi^2_d$ 的漂亮渐近理论不再适用。然而，这正是自助法派上用场的地方：通过从原假设出发进行模拟——记住，原假设就是 Unif(0$"", 1"",""$——并把模拟输出当作真实数据来处理，我们就可以按需要的精度求出抽样分布。这个抽样分布随后就给出我们的 $p-$ 值。

#emph[F.1.3.3 应用：合并] $p$#emph[ 值] $p-$ 值的一个有用性质是，在原假设#footnote[当然，前提是没有人把计算搞砸。]下它们总是在 \[0$"", 1""$ 上均匀分布的。假设我们对同一个原假设进行了多次检验——这些可能是同一种药的不同临床试验，或者是在不同实验室中对某个惊人效应的重复尝试。

药物，或试图在多个独立实验室中重复某个惊人效应。如果这些检验相互独立，那么各个 $p-$ 值应当是独立同分布且均匀的。看起来我们应当能够把它们合并成某种总体的 $p-$ 值。这#emph[正是] Neyman 的均匀性光滑检验让我们能够做到的事情。

#emph[F.1.3.4 用级数展开做密度估计] 顺带一提，注意我们做了什么。正如我所说，通过使用足够大的 $d,""$，形如式 F.10 的密度可以任意接近 \[0$"", 1"".$ 上的任何光滑密度。而现在我们至少有两种选取 $d:$ 的方法：通过交叉

#deq(none)[$->∞$]

验证，或者通过 Schwarz 信息准则（式 F.20）。如果我们让 $d$ 随$n ->∞,""$增大，那么我们就得到了一种逼近单位区间上任意密度的方法，而无需事先知道这个密度是什么，也无需为它假定某个特定的参数形式。也就是说，我们得到了一种做非参数密度估计的方法，至少在 \[0$"", 1"",""$ 上，而且不用核方法。

如果你想估计 ($-∞, ∞""$ 上而不是 \[0$"", 1"",""$ 上的密度，可以通过一个变换来实现，比如反 logit 变换。这与你在

#deq(none)[$-∞ ∞$]

作业中所做的恰好相反：在那里你用变换把 \[0$"", 1""$ 映到 ($"",""$)，以便使用核密度估计。

=== F.1.4 非均匀参数族的光滑检验

记住，我们之所以详细讨论这些关于均匀性检验的内容，是因为我们想检验 $X$ 是否服从某个以 $F.$ 为 CDF 的连续分布。根据 $§$F.1.1，如果我们定义 $Y$ = $F(X),""$，那么 $X ∼ F$ 就等价于 $Y ∼$Unif(0$"", 1"",""$

于是我们得到一个检验 $X ∼ F$ 的两步程序：1. 用 CDF $F$ 变换数据，$y_i$ =$F(x_i)$ 2. 检验变换后的数据 $y_i$ 是否均匀分布

我们来想一想检验中所考虑的备择假设是什么样子的。对于 $y,""$，备择密度为（重复式 F.10）

#deq("F.21")[$( frac(product_(e^j)^d_(=1)"thetajhj"_(y), z(theta)) \ g(y;theta) ≡ 0 <=y<=1)$]

0，其他地方为 0。由于 $X$ =$F^(-1)(Y ),""$，这就意味着 $X:$ 的密度为

#deq("F.23")[$g_X(x;theta) = frac(e product^d_(j=1)theta j h j(F (x)), z(theta)) frac(d F, d x) \ = frac(e product^d_(j=1)theta j h j(F (x)), z(theta)) f(x)$]

其中 $f$ 是与 CDF $F.$ 相对应的概率密度函数（为什么我们不必担心在某个范围之外将其设为零？）。正如 $g(·;theta)$ 是均匀密度的调制或变形一样，$g_X(·;theta)$ 是 $f(·).$ 的调制或变形。当我们拒绝该密度时，$f, g_X(·;theta)$ 就可以作为备择假设供我们使用。

即使$h_j(y)$是关于$y,h_j(F(x))$的多项式，它也（一般而言）不会是$x,""$的多项式，但仍然成立的是

#deq("F.24")[$sum_(∞) \ h_j(F(x))h_k(F(x))f(x)d x =delta_(j k)$]

图 F.3 展示了基函数以及特定备择假设所发生的变化。

在实际进行光滑检验时，我们既可以使用似然比，也可以计算

#deq("F.25")[$h_j= frac(1, n) sum_(i=1)^(n) h_j(y_i) = frac(1, n) sum_(i=1)^(n) h_j(F(x_i))$]

和之前一样，由此得到检验统计量

#deq("F.26")[$Ψ^2=n sum h^2 \ j$]

```r
par(mfrow = c(2, 1))
curve(h1(pnorm(x)), xlab = "x", ylab = expression(h[j](F(x))), from = -5, to = 5,
   ylim = c(-3, 3))
curve(h2(pnorm(x)), add = TRUE, lty = "dashed")
curve(h3(pnorm(x)), add = TRUE, lty = "dotted")
legend(legend = c(expression(h[1]), expression(h[2]), expression(h[3])), lty = c("solid",
   "dashed", "dotted"), x = "bottomright")
curve(dnorm(x) * exp(h1(pnorm(x)) + h2(pnorm(x)) - h3(pnorm(x)))/z, xlab = "x", ylab = expression(g[
   theta)), from = -5, to = 5)
curve(dnorm(x), add = TRUE, col = "grey")
par(mfrow = c(1, 1))
```

#fig("F.3", [左图：图 F.1 中的基函数与标准高斯 CDF 的复合。右图：与图 F.2 中绘制的均匀分布备择假设相对应的标准高斯分布的备择假设，即 $theta_1$ =$theta_2$ = 1，$theta_3$ =$-1.$ 灰色曲线是标准高斯密度，对应于图 F.2 中的水平直线。], image("figures/fig_F_3.png", width: 86%))

在原假设下，检验统计量的分布不变，也就是说，若 $d$ 固定，则仍为 $chi^2_d$。（自由度仍为 $d$，因为我们仍然固定了形如式 F.23 的分布中的 $d$ 个参数。）如果 $d$ 是从数据中选出的，我们仍然需要自助法，但可以像之前那样进行。

#emph[F.1.4.1 估计的参数] 到目前为止，讨论都假定 $F$ 是固定的，不会随数据而改变。这往往不太符合实际。更常见的情况是，$F$ 来自某个参数化的分布族，其参数（比如说）为 $beta,""$，也就是说，对于 $F(·;beta)$ 的每个取值，$beta.$ 都是一个不同的 CDF。例如对于高斯分布，$beta$ 是由均值和方差（或均值和标准差）构成的向量。我们假设总是存在相应的密度 $f(·;beta),""$，并且它们总是连续的。

我们并不知道 $beta$，所以必须对它进行估计。估计之后，我们想检验模型是否真的与数据相符。如果能够按以下步骤进行会很方便：1. 由 $x_1,x_2,... x_n$ 得到估计值$hat(beta)$；2. 计算 $y_i$ =$F(x_i;hat(beta))$；3. 对 $y_1,y_2,... y_n$ 施加均匀性的光滑检验。也就是说，如果我们能干脆忽略必须估计 $beta.$ 这一事实，那会很方便。

如果 $hat(beta)$ 是极大似然估计，我们就可以这样做。要理解这一点，想一想我们在检验中现在所考虑的备择分布族。将其代入式 F.23，它们为

#deq("F.27")[$g_X(x;beta,theta) = frac(e product^d_(j=1)theta j h j(F (x;beta)), z(theta)) f(x;beta)$]

因此，“对某个 $beta$ 有 $X ∼ F(·;beta)$”这一原假设对应于 $X ∼$ $G_X(·;beta, 0)$——我们仍然是在更大的模型族中固定 $d$ 个参数。而且，一般而言

，当我们在参数模型中固定 $d$ 个参数时，对数似然比检验就会得到 $chi_d$ 分布。如果 $d$ 不是固定的，而是由数据驱动的，那么同样需要用自助法。

=== F.1.5 在 R 中的实现

R 中光滑检验的主要实现是 `ddst` 包（Biecek and Ledwina, 2010），其名称意为“数据驱动的光滑检验”。它提供了一个 `ddst.uniform.test`，可用于任何能够计算累积分布函数的分布族。此外，它还提供了直接检验若干分布族的函数，尤其是高斯分布（`ddst.norm.test`）和指数分布

```r
(ddst.exp.test).
```

#emph[F.1.5.1 一些例子] 我们给 `ddst.norm.test` 一些高斯数据，看看会发生什么。

```r
r <- rnorm(100)
(r.normality <- ddst.norm.test(r))
##
##  Data Driven Smooth Test for Normality
##
## data:  r,   base: ddst.base.legendre,   c: 100
## WT* = 2.3625, n. coord = 1
```

这提醒了我们数据是什么，并告诉我们该检验使用的是勒让德多项式（而不是余弦函数），$d$ 被选为 1，检验统计量的值为 2$.36.$（$c$ 设置与阶数选择的惩罚有关，对大多数用户来说基本可以忽略。）这些数字都是返回对象的属性。

缺少的是 $p-$ 值，因为它的计算代价很高。（你可以控制它使用多少次自助抽样，默认值是 1000。）

```r
(r.normality <- ddst.norm.test(r, compute.p = TRUE))
##
##  Data Driven Smooth Test for Normality
##
## data:  r,   base: ddst.base.legendre,   c: 100
## WT* = 2.3625, n. coord = 1, p-value = 0.1479
```

所以 $p-$ 值为 0$.148,""$，我们几乎没有理由拒绝高斯分布——这是好事，因为我们看到的正是来自标准高斯分布的数。如果我们忽略 $d$ 是从数据中选出的事实，直接代入相应的 $chi^2_d$ 分布，就会得到 $p-$ 值为

```r
pchisq(r.normality$statistic, df = 1, lower.tail = FALSE)
##      WT*
## 0.1242842
```

也就是说相对误差约为 16%。

如果我们给这个方法一些非高斯数据会怎样？比如，来自自由度为 5 的 $t$ 分布的同样数量的数据？

```r
ng <- rt(100, df = 5)
ddst.norm.test(ng, compute.p = TRUE)
##
##  Data Driven Smooth Test for Normality
##
## data:  ng,   base: ddst.base.legendre,   c: 100
## WT* = 1.1016, n. coord = 1, p-value = 0.3111
```

当然，它并不总会拒绝，因为我们只看了 100 个样本，而且 $t$ 分布与高斯分布的差别并不算大。不过，当我多次重复这个实验时，在标准的 5% 显著性水平下我们得到了相当不错的功效：

```r
mean(replicate(100, ddst.norm.test(rt(100, df = 5), compute.p = TRUE)$p.value) <
   0.05)
## [1] 0.48
```

```r
par(mfrow = c(2, 1))
plot(hist(r, plot = FALSE), freq = FALSE, main = "")
rug(r)
curve(dnorm(x), add = TRUE, col = "grey")
rF <- pnorm(r, mean = mean(r), sd = sd(r))
plot(hist(rF, plot = FALSE), freq = FALSE, main = "")
rug(rF)
abline(h = 1, col = "grey")
par(mfrow = c(1, 1))
```

#fig("F.4", [左图：正文中使用的来自标准高斯分布的 100 个随机值的直方图（具体数值沿横轴标出），灰色为真实密度。右图：按照用极大似然法拟合数据的那个高斯分布对数据进行的变换。], image("figures/fig_F_4.png", width: 86%))

关于用 `ddst.exp.test` 检验帕累托分布的一个小项目，见习题 F.3。

=== F.1.6 条件分布与校准

假设我们关心的不是 $X,""$ 的边缘分布，而是它在给定某个或某些其他变量 $C$（即“协变量”）时的条件分布。如果条件密度$f(x|C)$ =$c""$对每个$c,""$都是关于$x$连续的，那么仿照 $§$F.1.1 的论证，很容易说明 $F(X|C)$ =$c"",""$，即条件 CDF，应当服从 $∼$Unif(0$"", 1"".$ 因此，只要用条件 CDF 对 $X,""$ 做变换，就可以像之前一样应用光滑检验。

这一方法的一个重要应用是回归残差。假设$X$是回归的目标变

量，$C$是预测变量，并且我们对噪声（比如说高斯噪声）有一个参数化的分布假设，噪声 $epsilon$ 与 $C.$ 独立。那么模型为 $X$ =$r(C) +epsilon,""$，因此考察 $X$ 在给定 $Z$ 时的条件 CDF，等价于考察残差的无条件 CDF。这样我们就可以真正检验残差是否为高斯分布，而不只是眯着眼睛看 Q-Q 图。我们也可以对变换后的残差应用 K-S 检验，但上面支持光滑检验的所有理由在这里依然成立。

顺便注意，对残差应用 CDF 变换，我们实际上是在检验模型是否得到了恰当的校准，也就是说，模型声称以概率 $p$ 发生的事件，其实际频率是否接近 $p.$。要检验回归模型的校准情况，我们确实需要对噪声的分布做一些假设，因为如果只是预测期望值，我们并没有说明任何特定取值范围应当以怎样的频率出现。

后面在讨论图模型和时间序列时，我们会看到另外几个重要的情形，其中统计模型实质上关注的是条件分布，因而可以通过考察条件 CDF 变换来加以检验。在条件 CDF 变换之后，应用 K-S 检验似乎比光滑检验更常见一些（例如 Bai 2003），但我认为这只是因为光滑检验没有得到应有的广泛了解和使用。

== F.2 相对分布

到目前为止，我一直在讨论如何利用“$F(X)$ 服从均匀分布当且仅当$X$ 的 CDF 为 $F.$”这一事实，来检验我们的数据是否服从某个假设的分布或分布族。如果 $F(x_i)$ 的取值足够接近均匀分布，那么真实的 CDF 必定相当接近 $F$（以较高的置信度）；如果它们远离均匀分布，那么真实的 CDF 必定远离$F$（同样以较高的置信度）。

然而在许多情形中，我们已经知道（或至少相当确信）$X$ 并不服从某个分布，比如 $F_0,""$，而我们感兴趣的是 $X$ 究竟以何种方式偏离它；换句话说，我们想把$X$的分布与某个参考分布 $F_0.$ 进行比较。例如：1. 我们正在试用一种新的医疗手段，想要比较其分

接受治疗的患者与未接受治疗的患者的结局分布。

2. 我们想在同一时间比较某项社会性结局在两个类别之间的分布。

（例如，我们可能比较男性与女性的收入或寿命。）

3. 我们可能想比较同一类别在不同时间或不同地点的成员。

（我们可以比较 1980 年与 2010 年美国男性的收入分布，

或者比较 2010 年美国男性与加拿大男性的寿命。）

4. 我们可能将实际总体与某个已知过于简单（或只是近似）的模型所预测的分布进行比较，以了解该模型遗漏了什么。

模型，我们明知它过于简单（或只是近似），却要借此探究它

遗漏了什么。在初级统计学里，你学过如何比较分布的简单汇总量。（例如，你学过如何通过 $t-$ 检验来比较各组的均值。）这些方法固然有其用武之地，但它们可能遗漏大量信息。举个例子，几年前，一位麻醉科医生来到卡内基梅隆大学（CMU）统计系，寻求帮助以评估一种新的疼痛管理方案，据称该方案能减少术后康复患者所需的止痛药用量。无论在旧方案还是新方案下，用药量的分布都呈强烈的双峰形态：有些患者几乎不需要止痛药，很多患者需要得多，还有少数患者需要大量的药物。如果只看平均用药量的变化，甚至只看均值和

方差的变化，都几乎无法告诉我们情况是否有所改善。

在这个例子中，参考分布 $F_0,""$ 由旧疼痛管理方案下患者的用药需求分布给出。新样本（即比较样本）$x_1,... x_n,""$ 是随机变量 $X,""$ 的实现，该随机变量表示新方案下对止痛药的需求。$X$ 服从#strong[比较分布]$F,""$它想必不同于$F_0;""$——它究竟有何不同？

相对分布的思想是：利用$F_0$把$X$变换到 \[0$"", 1"",""$区间，然后考察它偏离均匀分布的程度，以此刻画分布的变化。相对数据（或称等级，grades）为

#deq("F.28")[$r_i=F_0(x_i)$]

简而言之，我们取比较数据点，看它们落在参考分布的什么位置。

相对数据的累积分布函数是什么？我们先在总体层面考察，此时我们有 $F_0$（参考分布）和 $F$（比较分布），而不仅仅是样本。我们把相对数据的 CDF 记为 $G:$

#deq("F.32")[$G(a) ≡ "Pr" (R <=a) \ = "Pr" (F_0(X) <=a) \ = "Pr" (X<=Q_0(a)) \ =F(Q_0(a))$]

其中，回忆一下，$Q_0$ =$F$ 0$""^(-1)$是参考分布的分位数函数。这进而意味着相对数据具有如下概率密度函数：

#deq("F.35")[$g(y) ≡ frac(d G, d a) \ a=y \ = frac(d F, d u) frac(d F_0^(-1), d a) \ u=Q 0(y)a=y \ =f(Q_0(y)) frac(1, f_0(Q_0(y))) = frac(f(Q_0(y)), f_0(Q_0(y)))$]

这只在 $y ∈$\[0$"", 1"";""$ 时成立；在其他情形下，$g(y)$ 显然为 0。

当 $g(y) >$ 1 时，我们有 $f(Q_0(y)) > f_0(Q_0(y))$——也就是说，与参考分布相比，比较分布中 $Q_0(y)$ 附近的取值相对更可能出现。类似地，当$g(y)< 1,""$时，比较分布对 $Q_0(y)$ 附近取值赋予的权重小于参考分布。当然，如果比较分布与参考分布完全相同，我们就会处处得到 $g(y) = 1$。

相对分布的一个非常重要的性质是它在单调变换下保持不变。也就是说，假设我们不考察 $X,""$，而是考察 $h(X)$，其中 $h.$ 是某个单调函数（一个显而易见的例子是改变单位，但我们也可以取对数或幂。）均值之差之类的汇总统计量通常连等变性#footnote[回忆一下，统计量，比如 $delta,""$，是数据 $delta(x 1,x 2,... x n).$ 的函数。若 $delta(h(x 1),h(x 2),... h(x n)) =delta(x 1,x 2,... x n)$，则称该统计量在变换 $h$ 下不变——即该变换不改变统计量。若统计量“随变换一同变化”，$delta(h(x 1),h(x 2),... h(x n)) =h(delta(x 1,x 2,... x n)).$，则称其为等变的。极大似然估计是等变的。均值之类的统计量在线性变换和仿射变换下是等变的（但在其他变换下则不然）。]都不具备。但很容易验证（习题 F.4），$h(X)$ 的相对分布与$X.$的相对分布相同。这表达了这样一个思想：参考分布与比较分布之间的差异与我们为 $X.$ 选取的坐标系无关。

=== F.2.1 相对分布的估计

在某些情形下，参考分布可以来自理论模型，但比较分布是未知的，尽管我们手头有样本。此时估计相对密度 $g$ 与上一节中假设检验所做的工作极为相似。因此，$g$ 的非参数估计既可以像式 F.10 那样通过拟合级数展开来实现（并如上所述以数据驱动的方式选取 $d,""$），也可以通过一个固定的、与数据无关的变换把 \[0$"", 1""$ 映射到 ($-∞, ∞""$，然后使用核密度估计#footnote[我们在作业中已经见过如何做到这一点]。

另一方面，如果参考分布和比较分布都不完全已知，但我们拥有来自两者的样本，那么估计相对分布就涉及估计 $Q_0,""$，即参考分布的分位数函数。通常的做法就是直接用经验分位数函数来估计它，但原则上也可以使用诸如核平滑之类的手段来求 $Q_0.$。不过，一旦得到了它的估计，我们就把估计 $g$ 的问题化归为上一段所考虑的情形。

相对密度估计值 $g$ 的不确定性，一如既往，最容易通过自助法来评估。如果参考分位数需要估计，要注意把 $Q_0$ 估计中的不确定性也一并纳入。不过，也可以

#deq(none)[$§$]

使用渐近近似（Handcock and Morris, 1999,9.6）。

=== F.2.2 R 实现与示例

相对分布方法由 Handcock and Morris (1998, 1999) 提出，他们还编写了一个 R 包 `reldist`，这是目前处理相对分布最简便的工具。我们不做抽象的原理讲解，而是直接进入示例。

#emph[F.2.2.1 示例：保守派大脑与自由派大脑] 数据分析习题集 18 考察了 Kanai et al. (2011) 的数据，其中记录了大脑两个部位——杏仁核与前扣带回皮层（ACC）——经体型、性别等因素调整后的体积，以及按五点顺序量表测量的政治倾向，1 代表最保守，5 代表最自由#footnote[感谢 Kanai 博士慷慨地分享数据。]。由于研究对象是英国大学生，记录到的政治倾向最低分为 2，因此我们将考察这些学生与其余样本之间的相对分布。也就是说，我们把

保守派作为比较样本，其余作为参考样本。

将数据载入数据框 `n90` 之后，我们可以对两类人群在两个变量上做简单的密度估计（图 F.6）。结果表明，保守派被试的杏仁核往往相对较大，而 ACC 往往相对较小，但两组之间重叠程度相当大。（这里我们完全没有考虑不确定性。）

准备工作到此为止，下面来求相对分布（图 F.7）。

```r
acc.rel <- reldist(y = n90$acc[n90$orientation < 3], yo = n90$acc[n90$orientation >
   2], ci = TRUE, yolabs = pretty(n90$acc[n90$orientation > 2]), main = "Relative density of adjust
```

```r
par(mfrow = c(2, 1))
plot(density(n90$amygdala[n90$orientation > 2]), main = "", xlab = "Adjusted amygdala volume")
lines(density(n90$amygdala[n90$orientation < 3]), lty = "dashed")
plot(density(n90$acc[n90$orientation < 3]), lty = "dashed", main = "", xlab = "Adjusted ACC volume")
lines(density(n90$acc[n90$orientation > 2]))
par(mfrow = c(1, 1))
```

#fig("F.6", [非保守派（实线）与保守派（虚线）学生杏仁核（上图）和 ACC（下图）（调整后）体积的估计密度。], image("figures/fig_F_6.png", width: 86%))

第一个参数是比较样本；第二个是参考样本。水平轴的标注采用参考分布的分位数；我通过可选的`yolabs`参数#footnote[函数 `pretty()` 是一个内置例程，用于从]将其转换回原始单位。这些点显示的是逐点的 95% 置信带，但它基于渐近近似，当只有 77 个参考样本和仅 13 个比较样本时，不应当真对待。

#emph[F.2.2.2 例：经济增长率] 第二个例子，让我们回到第 14 章中介绍过的 OECD 经济增长数据。我们想知道，经济上已经发达的国家的经济增长率，与发展中国家和欠发达国家的增长率相比如何。与$§14.5.1.$中一样，我用“是否为 OECD 成员国”来近似“是否为发达国家”。我将把非发达国家作为参照分布，把 OECD 成员国作为比较组，这主要是因为前者数量更多，而且更加多样。

基本命令与之前一样（只是从另一个程序包中载入数据）：

考察所得的图（图 F.8），相对分布是单峰的，峰值出现在参照分布的第 60 百分位数附近，对应每年约 2$.$5% 的增长率。在低（负）增长率和高（$"">$ 0$.$05%）增长率处，相对分布都降到 1 以下——发达国家，至少在本数据所覆盖的时期内，往往增长平稳且处于相当窄的区间内，不像非发达国家那样在正负两个极端上都表现得那么剧烈#footnote[对于为什么穷国的增长率分布如此之宽，很容易讲出一个道理来。一些穷国增长非常缓慢甚至萎缩，是因为它们受制于糟糕的制度、腐败、战争、资源匮乏、技术落后等等；而一些穷国如果克服或摆脱了这些障碍，并能迅速利用其他地方已开发的技术，就会增长得非常快。但对于为什么所有发达国家的增长率如此相似，却没有人能给出一个特别好的解释。但这显然是错误的，查阅那里所引用的原始论文可以看出该变量的正确含义。我不确定为什么对它取了对数。（顺便说一句，`humancap`代表“人力资本”。教育是否最好以这种方式来理解，乃至受教育年数是否是人力资本的一个好的度量，都是难题，所幸我们不必回答。）] 

同样值得演示的是如何使用 `reldist` 来与理论累积分布函数进行比较。一个非常原始的——或者不如说是虚无主义的——经济增长模型会说，导致经济扩张或收缩的因素如此之多、如此多样、如此复杂，以至于不可能系统地追踪它们，我们不如把它们视为实际上是随机的。正如我们从概率论入门中所知，许多小的独立项的平均值近似服从高斯分布；因此我们就假设每个国家每年都以某个独立的高斯量增长（或收缩）。

这样做只是把该模型分布的累积分布函数应用于比较组样本的取值，如图 F.9 所示。结果与图 F.8 看起来没有太大差别。（这并不意味着虚无主义的经济增长模型是正确的。）

=== F.2.3 对协变量进行调整

相对分布的另一个妙用是：对协变量或预测变量进行调整，其灵活程度是回归方法难以企及的。假设我们有

```r
vector. See help(pretty).
```

```r
##
##   Bayesian density estimation via no-U-turn sampling with
##   a warm-up of size 1000 and 4000 retained samples.
##
## SAMPLING FOR MODEL 'PoissonSimpleMixedModel' NOW (CHAIN 1).
## Chain 1:
## Chain 1: Gradient evaluation took 0.000219 seconds
## Chain 1: 1000 transitions using 10 leapfrog steps per transition would take 2.19 seconds.
## Chain 1: Adjust your expectations accordingly!
## Chain 1:
## Chain 1:
## Chain 1: Iteration:   1 / 5000 [  0%]  (Warmup)
## Chain 1: Iteration:  500 / 5000 [ 10%]  (Warmup)
## Chain 1: Iteration: 1000 / 5000 [ 20%]  (Warmup)
## Chain 1: Iteration: 1001 / 5000 [ 20%]  (Sampling)
## Chain 1: Iteration: 1500 / 5000 [ 30%]  (Sampling)
## Chain 1: Iteration: 2000 / 5000 [ 40%]  (Sampling)
## Chain 1: Iteration: 2500 / 5000 [ 50%]  (Sampling)
## Chain 1: Iteration: 3000 / 5000 [ 60%]  (Sampling)
## Chain 1: Iteration: 3500 / 5000 [ 70%]  (Sampling)
## Chain 1: Iteration: 4000 / 5000 [ 80%]  (Sampling)
## Chain 1: Iteration: 4500 / 5000 [ 90%]  (Sampling)
## Chain 1: Iteration: 5000 / 5000 [100%]  (Sampling)
## Chain 1:
## Chain 1:  Elapsed Time: 12.0341 seconds (Warm-up)
## Chain 1:              26.1917 seconds (Sampling)
## Chain 1:              38.2258 seconds (Total)
## Chain 1:
   ## Warning: There were 1 transitions after warmup that exceeded the maximum
               treedepth. Increase max treedepth above 10. See
      ## https://mc-stan.org/misc/warnings.html#maximum-treedepth-exceeded
 ## Warning: There were 1 chains where the estimated Bayesian Fraction of Missing
                         Information was low. See
              ## https://mc-stan.org/misc/warnings.html#bfmi-low
       ## Warning: Examine the pairs() plot to diagnose sampling problems
    ## Warning: The largest R-hat is 1.24, indicating chains have not mixed.
           ## Running the chains for more iterations may help. See
               ## https://mc-stan.org/misc/warnings.html#r-hat
 ## Warning: Bulk Effective Samples Size (ESS) is too low, indicating posterior
                    means and medians may be unreliable.
           ## Running the chains for more iterations may help. See
              ## https://mc-stan.org/misc/warnings.html#bulk-ess
 ## Warning: Tail Effective Samples Size (ESS) is too low, indicating posterior
               variances and tail quantiles may be unreliable.
           ## Running the chains for more iterations may help. See
              ## https://mc-stan.org/misc/warnings.html#tail-ess
##
##   Bayesian density estimation via no-U-turn sampling with
##   a warm-up of size 1000 and 4000 retained samples.
##
## SAMPLING FOR MODEL 'PoissonSimpleMixedModel' NOW (CHAIN 1).
## Chain 1:
## Chain 1: Gradient evaluation took 0.000116 seconds
## Chain 1: 1000 transitions using 10 leapfrog steps per transition would take 1.16 seconds.
## Chain 1: Adjust your expectations accordingly!
## Chain 1:
## Chain 1:
## Chain 1: Iteration:   1 / 5000 [  0%]  (Warmup)
## Chain 1: Iteration:  500 / 5000 [ 10%]  (Warmup)
## Chain 1: Iteration: 1000 / 5000 [ 20%]  (Warmup)
## Chain 1: Iteration: 1001 / 5000 [ 20%]  (Sampling)
```

```r
##
##   Bayesian density estimation via no-U-turn sampling with
##   a warm-up of size 1000 and 4000 retained samples.
##
## SAMPLING FOR MODEL 'PoissonSimpleMixedModel' NOW (CHAIN 1).
## Chain 1:
## Chain 1: Gradient evaluation took 0.000132 seconds
## Chain 1: 1000 transitions using 10 leapfrog steps per transition would take 1.32 seconds.
## Chain 1: Adjust your expectations accordingly!
## Chain 1:
## Chain 1:
## Chain 1: Iteration:   1 / 5000 [  0%]  (Warmup)
## Chain 1: Iteration:  500 / 5000 [ 10%]  (Warmup)
## Chain 1: Iteration: 1000 / 5000 [ 20%]  (Warmup)
## Chain 1: Iteration: 1001 / 5000 [ 20%]  (Sampling)
## Chain 1: Iteration: 1500 / 5000 [ 30%]  (Sampling)
## Chain 1: Iteration: 2000 / 5000 [ 40%]  (Sampling)
## Chain 1: Iteration: 2500 / 5000 [ 50%]  (Sampling)
## Chain 1: Iteration: 3000 / 5000 [ 60%]  (Sampling)
## Chain 1: Iteration: 3500 / 5000 [ 70%]  (Sampling)
## Chain 1: Iteration: 4000 / 5000 [ 80%]  (Sampling)
## Chain 1: Iteration: 4500 / 5000 [ 90%]  (Sampling)
## Chain 1: Iteration: 5000 / 5000 [100%]  (Sampling)
## Chain 1:
## Chain 1:  Elapsed Time: 9.53197 seconds (Warm-up)
## Chain 1:              8.59392 seconds (Sampling)
## Chain 1:              18.1259 seconds (Total)
## Chain 1:
 ## Warning: There were 1 chains where the estimated Bayesian Fraction of Missing
                         Information was low. See
              ## https://mc-stan.org/misc/warnings.html#bfmi-low
       ## Warning: Examine the pairs() plot to diagnose sampling problems
```

```r
##
##   Bayesian density estimation via no-U-turn sampling with
##   a warm-up of size 1000 and 4000 retained samples.
##
## SAMPLING FOR MODEL 'PoissonSimpleMixedModel' NOW (CHAIN 1).
## Chain 1:
## Chain 1: Gradient evaluation took 0.000133 seconds
## Chain 1: 1000 transitions using 10 leapfrog steps per transition would take 1.33 seconds.
## Chain 1: Adjust your expectations accordingly!
## Chain 1:
## Chain 1:
## Chain 1: Iteration:   1 / 5000 [  0%]  (Warmup)
## Chain 1: Iteration:  500 / 5000 [ 10%]  (Warmup)
## Chain 1: Iteration: 1000 / 5000 [ 20%]  (Warmup)
## Chain 1: Iteration: 1001 / 5000 [ 20%]  (Sampling)
## Chain 1: Iteration: 1500 / 5000 [ 30%]  (Sampling)
## Chain 1: Iteration: 2000 / 5000 [ 40%]  (Sampling)
## Chain 1: Iteration: 2500 / 5000 [ 50%]  (Sampling)
## Chain 1: Iteration: 3000 / 5000 [ 60%]  (Sampling)
## Chain 1: Iteration: 3500 / 5000 [ 70%]  (Sampling)
## Chain 1: Iteration: 4000 / 5000 [ 80%]  (Sampling)
## Chain 1: Iteration: 4500 / 5000 [ 90%]  (Sampling)
## Chain 1: Iteration: 5000 / 5000 [100%]  (Sampling)
## Chain 1:
## Chain 1:  Elapsed Time: 9.83051 seconds (Warm-up)
## Chain 1:              13.6468 seconds (Sampling)
## Chain 1:              23.4773 seconds (Total)
## Chain 1:
```

两个变量的测量值 $X$ 和 $Z.$。一般而言，当我们从参照总体转移到比较总体时，两个变量的边缘分布都会发生变化。如果 $Z$ 的边缘分布发生了变化，而给定 $Z$ 时 $X$ 的条件分布没有变化，那么 $X$ 的边缘分布也会随之改变。了解 $X$ 分布的变化与仅由 $Z:$ 的变化所预期的变化相比如何，往往是有启发意义的。

- 这两个总体可能是同一行业中的男性劳动者和女性劳动者，其中 $X$ 是收入，$Z$ 是（比如说）受教育程度，或某种资历的度量。

- 这两个总体也可能是两所不同学校的学生，或以两种不同方式施教的学生，其中 $X$ 是他们年末的考试成绩，$Z$ 是某种先验知识的度量。将参照总体中给定 $Z$ 时 $X$ 的条件密度记为

$f_0(x|z).$ 那么，仅根据条件概率和边缘概率的定义，

#deq("F.36")[$sum \ f_0(x) =f_0(x|z)f_0(z)d z$]

如果协变量 $Z$ 的分布改取自比较总体，我们就会得到 $x,""$ 的另一个分布，

#deq("F.37")[$sum \ f_(0C)(x) =f_0(x|z)f(z)d z$]

其中 $C$ 代表“协变量”（covariate）或“补偿的”（compensated），取决于你问的是谁。这就是当 $X$ 的分布发生移动而 $X$ 与 $Z$ 之间的关系保持不变时，我们本应看到的 $X$ 的分布。

前面我们考察了比较分布 $F$ 相对于参照分布 $F_0,""$ 的相对分布，后者具有密度（式 F.35）$g(y)$ = $f(Q_0(y))/f_0(Q_0(y)).$。注意到

#deq("F.38")[$frac(f(Q_0(y)), f_0(Q_0(y))) = frac(f_(0C)(Q_0(y)), f_0(Q_0(y))) frac(f(Q_0(y)), f_(0C)(Q_0(y)))$]

右端第一个比值是 $F_(0C)$ 相对于 $f_0;""$ 的相对密度，第二个比值是 $F$ 相对于 $F_(0C).$ 的相对密度。

我在上面的叙述中都把 $Z$ 当作标量来处理，但它也可以是向量，因此我们可以同时对多个协变量进行调整。此外，必须强调的是，这里并不意味着 $Z$ 在任何意义上是 $X$ 的原因（尽管当这一点成立时，这类调整往往更有意思）。

#emph[F.2.3.1 例子：对增长率进行调整] 我们来看一个例子，了解这种方法是如何运作的。`oecdpanel` 数据集中还包含一个名为 `humancap` 的变量，它是十五岁以上人群平均受教育年数的对数17。在对教育进行调整之后，发达国家的增长率与欠发达国家的增长率相比如何？

17 如果查看 `help(oecdpanel)`，它把这个变量称为“平均中学入学率”，

如图 F.10 所示，在调整教育水平之后，相对密度 somewhat 向左移动，其峰值更接近参照分布的中位数。也就是说，发达国家高于寻常的增长，有一部分可以由其（异常高的：图 F.11）教育水平来解释。但此时相对密度的峰形反而比之前更加尖锐。

同样，对此过度解读因果关系是轻率的。可能是教育促进了经济增长#footnote[当然，教师这样想是很方便的。]，也可能是教育只是富裕社会的奢侈品，而这些社会因其他原因增长得比平均水平更快。

== F.3 延伸阅读

关于拟合优度的光滑检验，参见 Bera and Ghosh (2002)（一篇令人愉快的#emph[热情洋溢]的论文）以及 Rayner and Best (1989)。`ddst` 包最终基于 Kallenberg and Ledwina (1997)。关于相对分布，参见 Handcock and Morris (1998)（一篇面向社会科学家的阐释性论文）以及 Handcock and Morris (1999)（一本更全面、包含技术细节的专著）。

== 习题

F.1$§F.1.3.1$ 断言可以在 Neyman 检验中使用余弦标准正交基函数，

#deq(none)[$"with" h_j(x)=c_(j "cos" 2)"pijx". "Find" a n "expression" "for" "the" "normalizing" "constant" c_j "such" "that"$]

这些函数满足式 F.18 与式 F.19。

F.2 证明式 F.24。提示：变量替换。另外，证明

#deq(none)[$sum_(∞d)sum_(1d) \ f(x) "exp" product_(j=1)theta j h j(F (x))_(d x ="exp") product^(j=1"thetajhj"(y))d y=z(theta)$]

(F.39)

#deq(none)[$-∞ 0$]

F.3 若 $X ∼$Pareto($alpha,x 0"",""$，则 log$X/x 0 ∼$Exp($alpha""$ —— 即幂律分布的

变量取对数后服从指数分布。利用第 6 章的 `wealth.dat` 数据，

#deq(none)[$"ddst". "exp". "test","test" "whether" "net" "worths" "over"\$3 × 10^8 "follow" a "Pareto" "distribution".$]

F.4 设 $T$ = $h(X)$，其中 $h.$ 为某个固定且严格单调的函数。证明相对

#deq(none)[$"density" o f T i s "the" "same" a s "the" "relative" "density" o f X. "Hint":"find" "the" "density" o f T "under" \ "both" "the" "reference" "and" "comparison" "distribution" ∈ "terms" o f f 0,f "and" h.$]

```r
##
##   Bayesian density estimation via no-U-turn sampling with
##   a warm-up of size 1000 and 4000 retained samples.
##
## SAMPLING FOR MODEL 'PoissonSimpleMixedModel' NOW (CHAIN 1).
## Chain 1:
## Chain 1: Gradient evaluation took 0.000132 seconds
## Chain 1: 1000 transitions using 10 leapfrog steps per transition would take 1.32 seconds.
## Chain 1: Adjust your expectations accordingly!
## Chain 1:
## Chain 1:
## Chain 1: Iteration:   1 / 5000 [  0%]  (Warmup)
## Chain 1: Iteration:  500 / 5000 [ 10%]  (Warmup)
## Chain 1: Iteration: 1000 / 5000 [ 20%]  (Warmup)
## Chain 1: Iteration: 1001 / 5000 [ 20%]  (Sampling)
## Chain 1: Iteration: 1500 / 5000 [ 30%]  (Sampling)
## Chain 1: Iteration: 2000 / 5000 [ 40%]  (Sampling)
## Chain 1: Iteration: 2500 / 5000 [ 50%]  (Sampling)
## Chain 1: Iteration: 3000 / 5000 [ 60%]  (Sampling)
## Chain 1: Iteration: 3500 / 5000 [ 70%]  (Sampling)
## Chain 1: Iteration: 4000 / 5000 [ 80%]  (Sampling)
## Chain 1: Iteration: 4500 / 5000 [ 90%]  (Sampling)
## Chain 1: Iteration: 5000 / 5000 [100%]  (Sampling)
## Chain 1:
## Chain 1:  Elapsed Time: 10.9103 seconds (Warm-up)
## Chain 1:              14.7626 seconds (Sampling)
## Chain 1:              25.6728 seconds (Total)
## Chain 1:
 ## Warning: There were 1 chains where the estimated Bayesian Fraction of Missing
                         Information was low. See
              ## https://mc-stan.org/misc/warnings.html#bfmi-low
       ## Warning: Examine the pairs() plot to diagnose sampling problems
 ## Warning: Bulk Effective Samples Size (ESS) is too low, indicating posterior
                    means and medians may be unreliable.
           ## Running the chains for more iterations may help. See
              ## https://mc-stan.org/misc/warnings.html#bulk-ess
```

```r
##
##   Bayesian density estimation via no-U-turn sampling with
##   a warm-up of size 1000 and 4000 retained samples.
##
## SAMPLING FOR MODEL 'PoissonSimpleMixedModel' NOW (CHAIN 1).
## Chain 1:
## Chain 1: Gradient evaluation took 0.00014 seconds
## Chain 1: 1000 transitions using 10 leapfrog steps per transition would take 1.4 seconds.
## Chain 1: Adjust your expectations accordingly!
## Chain 1:
## Chain 1:
## Chain 1: Iteration:   1 / 5000 [  0%]  (Warmup)
## Chain 1: Iteration:  500 / 5000 [ 10%]  (Warmup)
## Chain 1: Iteration: 1000 / 5000 [ 20%]  (Warmup)
## Chain 1: Iteration: 1001 / 5000 [ 20%]  (Sampling)
## Chain 1: Iteration: 1500 / 5000 [ 30%]  (Sampling)
## Chain 1: Iteration: 2000 / 5000 [ 40%]  (Sampling)
## Chain 1: Iteration: 2500 / 5000 [ 50%]  (Sampling)
## Chain 1: Iteration: 3000 / 5000 [ 60%]  (Sampling)
## Chain 1: Iteration: 3500 / 5000 [ 70%]  (Sampling)
## Chain 1: Iteration: 4000 / 5000 [ 80%]  (Sampling)
## Chain 1: Iteration: 4500 / 5000 [ 90%]  (Sampling)
## Chain 1: Iteration: 5000 / 5000 [100%]  (Sampling)
## Chain 1:
## Chain 1:  Elapsed Time: 33.8186 seconds (Warm-up)
## Chain 1:              131.82 seconds (Sampling)
## Chain 1:              165.638 seconds (Total)
## Chain 1:
   ## Warning: There were 7 transitions after warmup that exceeded the maximum
               treedepth. Increase max treedepth above 10. See
      ## https://mc-stan.org/misc/warnings.html#maximum-treedepth-exceeded
       ## Warning: Examine the pairs() plot to diagnose sampling problems
```

