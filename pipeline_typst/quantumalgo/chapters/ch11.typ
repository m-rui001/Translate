#import "../template.typ": *

== 第 11 章　非阿贝尔群中的傅里叶分析

我们已经看到，隐藏子群态包含了确定隐藏子群所需的充分信息。

现在我们想知道能否高效地提取这些信息。本讲将介绍一般群上的傅里叶分析理论，这是有效处理这一问题的重要工具。

=== 11.1　表示论简述

要理解非阿贝尔傅里叶分析，我们首先需要介绍群表示论中的一些概念。关于这一主题的进一步信息，一本很好的基础参考书是 Serre 的《有限群的线性表示》[101]。

群 $G$ 在向量空间 $CC^n$ 上的一个线性表示（或简称表示）是一个同态 $sigma:G -> GL(CC^n)$，即一个将群元素映到非奇异 $n times n$ 复矩阵的映射，并且对所有 $x,y in G$ 都满足 $sigma(x)sigma(y)=sigma(xy)$。显然，$sigma(1)=1$ 且 $sigma(x)^(-1)=sigma(x^(-1))$。我们称 $CC^n$ 为 $sigma$ 的表示空间，其中 $n$ 称为它的维数（或次数），记作 $d_sigma$。

具有表示空间 $CC^n$ 的两个表示 $sigma$ 和 $sigma'$ 称为同构的（记作 $sigma tilde sigma'$），如果存在可逆线性变换 $M in CC^(n times n)$，使得对所有 $x in G$ 都有 $M sigma(x)=sigma'(x)M$。否则，它们称为非同构的（记作 $sigma ≁ sigma'$）。特别地，维数不同的表示必然非同构。有限群的每个表示都同构于一个酉表示，即对所有 $x in G$ 都满足 $sigma(x)^(-1)=sigma(x)^dagger$ 的表示。因此，不失一般性，我们可以只关注酉表示。

最简单的表示是一维表示，其中对所有 $x in G$ 都有 $sigma(x) in CC$ 且 $|sigma(x)|=1$。每个群都有一个称为平凡表示的一维表示，其定义为对所有 $x in G$ 都有 $sigma(x)=1$。

群 $G$ 的两个特别有用的表示是左正则表示和右正则表示。这两个表示的维数都是 $|G|$，其表示空间是群代数 $CC G$，即由基向量 $|x⟩$（其中 $x in G$）张成的 $|G|$ 维复向量空间。左正则表示 $L$ 满足 $L(x)|y⟩=|xy⟩$，右正则表示 $R$ 满足 $R(x)|y⟩=|y x^(-1)⟩$。特别地，这两个正则表示都是置换表示：它们的每个表示矩阵都是置换矩阵。

给定两个表示 $sigma:G -> V$ 和 $sigma':G -> V'$，可以定义它们的直和，即一个维数为 $d_(sigma ⊕ sigma')=d_sigma+d_(sigma')$ 的表示 $sigma ⊕ sigma':G -> V ⊕ V'$。$sigma ⊕ sigma'$ 的表示矩阵是块对角矩阵，形式为

#eqn("11.1")[$ (sigma ⊕ sigma')(x) = mat(sigma(x), 0; 0, sigma'(x)) $]

对所有 $x in G$ 都成立。

如果一个表示不能分解为另外两个表示的直和，就称它是不可约的。有限群 $G$ 的任何表示都可以写成 $G$ 的不可约表示（简称 irrep）的直和。

组合两个表示的另一种方式是使用张量积。$sigma : G -> V$ 与 $sigma' : G -> V'$ 的张量积是 $sigma ⊗ sigma' : G -> V ⊗ V'$，它是 $G$ 的一个表示，其维数为 $d_(sigma ⊗ sigma') = d_sigma d_sigma'$。

表示 $sigma$ 的特征标是函数 $chi_sigma : G -> CC$，定义为 $chi_sigma(x) := tr(sigma(x))$。我们有

- $chi_sigma(1) = d_sigma$（因为 $sigma(1)$ 是 $Id$，即 $d$ 维单位矩阵）；

- $chi_sigma(x^(-1)) = chi_sigma(x)^*$（因为我们可以假设 $sigma$ 是酉的）；

- 对所有 $x,y in G$，都有 $chi_sigma(yx) = chi_sigma(xy)$（因为迹具有循环性）。

特别地，$chi_sigma(y x y^(-1)) = chi_sigma(x)$，因此特征标在共轭类上为常数。对于两个表示 $sigma,sigma'$，有 $chi_(sigma ⊕ sigma') = chi_sigma + chi_sigma'$ 和 $chi_(sigma ⊗ sigma') = chi_sigma · chi_sigma'$。

表示论中最有用的结果或许就是舒尔引理，它可以表述如下：

#thm("定理", "11.1")[（舒尔引理）设 $sigma$ 和 $sigma'$ 是 $G$ 的两个不可约表示，并设 $M in CC^(d_sigma times d_sigma')$ 是满足

$ sigma(x) M = M sigma'(x) $

对所有 $x in G$ 都成立的矩阵。那么，如果 $sigma tilde.not sigma'$，则 $M = 0$；如果 $sigma = sigma'$，则 $M$ 是单位矩阵的标量倍。]

舒尔引理可用于证明不可约表示的如下正交关系：

#thm("定理", "11.2")[（不可约表示的正交性）对于 $G$ 的两个不可约表示 $sigma$ 和 $sigma'$，有

#eqn("11.2")[$ d_sigma/(|G|) sum_(x in G) sigma(x)^*_(i,j) sigma'(x)_(i',j') = delta_(sigma,sigma') delta_(i,i') delta_(j,j') $]

其中，当 $sigma tilde sigma'$ 时，我们将 $delta_(sigma,sigma')$ 理解为 $1$，否则理解为 $0$。]

这蕴含了不可约特征标（即不可约表示的特征标）的相应正交关系：

#thm("定理", "11.3")[（特征标的正交性）对于 $G$ 的两个不可约表示 $sigma$ 和 $sigma'$，有

#eqn("11.3")[$ (chi_sigma, chi_sigma') := 1/(|G|) sum_(x in G) chi_sigma(x)^* chi_sigma'(x) = delta_(sigma,sigma') $] ]

$G$ 的特征标给出了类函数空间的一组标准正交基；类函数是指在 $G$ 的共轭类上为常数的函数。（回顾一下，特征标本身都是类函数。）这体现为 $G$ 的特征标表的正交归一性：特征标表是一个方阵，其行由不可约表示标记，列由共轭类标记，而矩阵元则是相应的特征标。特征标

正交性定理表明，只要每个矩阵元都乘以相应共轭类大小与 $|G|$ 之比的平方根，该矩阵的各行就是正交归一的。事实上，其各列在同样的意义下也是正交归一的。

$G$ 的任何表示都可以分解为不可约分量。$G$ 的正则表示有助于理解这类分解，因为它们包含 $G$ 的所有可能的不可约表示，并且每个不可约表示出现的次数等于其维数。令 $hat(G)$ 表示 $G$ 的一组完整的不可约表示（它们在同构意义下是唯一的），则有

#eqn("11.4")[$ L ≅ ⊕_(sigma in hat(G)) sigma ⊗ I_(d_sigma), quad R ≅ ⊕_(sigma in hat(G)) I_(d_sigma) ⊗ sigma^* . $]

事实上，由于左正则表示与右正则表示相互对易，$L$ 和 $R$ 可以通过同一个同构写成上述形式。这个同构正是 $G$ 上的傅里叶变换，我们将在下文中进一步讨论。

考虑到 $chi_L(1) = chi_R(1) = |G|$，并利用这一分解，可以得到著名的恒等式

#eqn("11.5")[$ sum_(sigma in hat(G)) d_sigma^2 = |G|. $]

此外，注意到对任意 $x in G without {1}$，都有 $chi_L(x) = chi_R(x) = 0$，因此

#eqn("11.6")[$ sum_(sigma in hat(G)) d_sigma chi_sigma(x) = 0. $]

一般而言，不可约表示 $sigma in hat(G)$ 在 $G$ 的任意表示 $tau$ 中出现的重数由 $mu_sigma^tau := (chi_sigma, chi_tau)$ 给出。于是有分解

#eqn("11.7")[$ tau ≅ ⊕_(sigma in hat(G)) sigma ⊗ I_(mu_sigma^tau). $]

特征标还提供了一个判断不可约性的简单准则：对任意表示 $sigma$，$(chi_sigma, chi_sigma)$ 都是正整数，并且它等于 $1$ 当且仅当 $sigma$ 是不可约的。

$G$ 的任何表示 $sigma$ 也都可以看作 $G$ 的任意子群 $H <= G$ 的表示，只需将其定义域限制在 $H$ 的元素上。我们将所得的限制表示记为 $Res_H^G sigma$。即使 $sigma$ 在 $G$ 上是不可约的，它在 $H$ 上也未必不可约。

=== 11.2　非阿贝尔群的傅里叶分析

傅里叶变换是一个从群代数 $CC G$ 到复向量空间 $⊕_(sigma in hat(G)) (CC^(d_sigma) ⊗ CC^(d_sigma))$ 的酉变换，该空间的基向量对应于 $G$ 的不可约表示 $sigma in hat(G)$ 的矩阵元。由式 (11.5) 可知，这两个空间的维数相同。

群元素 $x in G$ 所对应的基向量 $|x⟩ in CC G$ 的傅里叶变换，是对所有不可约表示 $sigma in hat(G)$ 的加权叠加，即

#eqn("11.8")[$ |hat(x)⟩ := sum_(sigma in hat(G)) sqrt(d_sigma / |G|) |sigma, sigma(x)⟩, $]

其中，$|sigma⟩$ 是标记不可约表示的态，而 $|sigma(x)⟩$ 是一个归一化的 $d_sigma^2$ 维态，其振幅对应于矩阵 $sigma(x) / sqrt(d_sigma)$ 的各个元素：

#eqn("11.9")[$ |sigma(x)⟩ := sum_(j,k=1)^(d_sigma) sigma(x)_(j,k) / sqrt(d_sigma) |j,k⟩. $]

如果 $sigma$ 是一维表示，那么 $|sigma(x)⟩$ 只是一个相位因子 $sigma(x) = chi_sigma(x) in CC$，且 $|sigma(x)| = 1$。$G$ 上的傅里叶变换是酉矩阵

#eqn("11.10")[$ F_G := sum_(x in G) |hat(x)⟩⟨x| $]

#eqn("11.11")[$ = sum_(x in G) sum_(sigma in hat(G)) sqrt(d_sigma / |G|) sum_(j,k=1)^(d_sigma) sigma(x)_(j,k) |sigma,j,k⟩⟨x|. $]

注意，$G$ 上的傅里叶变换并非唯一定义，而是取决于为每个不可约表示所选取的基。

直接验证即可确认 $F_G$ 确实是一个酉变换。利用恒等式

#eqn("11.12")[$ ⟨sigma(y)|sigma(x)⟩ = tr(sigma^dagger(y) sigma(x)) / d_sigma $]

#eqn("11.13")[$ = tr(sigma(y^(-1)x)) / d_sigma $]

#eqn("11.14")[$ ⟨sigma(y)|sigma(x)⟩ = chi_sigma(y^(-1)x)/d_sigma, $]

于是有

#eqn("11.15")[$ ⟨hat(y)|hat(x)⟩ = sum_(sigma in hat(G)) d_sigma^2/(|G|) ⟨sigma(y)|sigma(x)⟩ $]

#eqn("11.16")[$ = sum_(sigma in hat(G)) d_sigma/(|G|) chi_sigma(y^(-1)x). $]

因此，由上面的式 (11.5–11.6) 可知，$⟨hat(y)|hat(x)⟩ = delta_(x,y)$。

$F_G$ 正是将 $G$ 的左、右正则表示都分解为其不可约分量的变换。下面我们对左正则表示 $L$ 显式地验证这一点。回顾该表示满足 $L(x)|y⟩ = |x y⟩$，因此有

#eqn("11.17")[$ hat(L)(x) := F_G L(x) F_G^dagger $]

#eqn("11.18")[$ = sum_(y in G) |hat(x y)⟩⟨hat(y)| $]

#eqn("11.19")[$ = sum_(y in G) sum_(sigma,sigma' in hat(G)) sum_(j,k=1)^(d_sigma) sum_(j',k'=1)^(d_(sigma')) sqrt(d_sigma d_(sigma')/(|G|)) sigma(x y)_(j,k) sigma'(y)^*_(j',k') |sigma,j,k⟩⟨sigma',j',k'| $]

#eqn("11.20")[$ = sum_(y in G) sum_(sigma,sigma' in hat(G)) sum_(j,k,ell=1)^(d_sigma) sum_(j',k'=1)^(d_(sigma')) sqrt(d_sigma d_(sigma')/(|G|)) sigma(x)_(j,ell) sigma(y)_(ell,k) sigma'(y)^*_(j',k') |sigma,j,k⟩⟨sigma',j',k'| $]

#eqn("11.21")[$ = sum_(sigma in hat(G)) sum_(j,k,ell=1)^(d_sigma) sigma(x)_(j,ell) |sigma,j,k⟩⟨sigma,ell,k| $]

#eqn("11.22")[$ = ⊕_(sigma in hat(G)) (sigma(x) ⊗ I_(d_sigma)), $]

其中，在第四行中，我们使用了不可约表示的正交关系。

对于由 $R(x)|y⟩ = |y x^(-1)⟩$ 定义的右正则表示，也可以进行类似的计算，得到

#eqn("11.23")[$ hat(R)(x) := F_G R(x) F_G^dagger $]

#eqn("11.24")[$ = ⨁_(sigma in hat(G)) I_(d_sigma) ⊗ sigma(x)^*. $]

这一恒等式在分析量子傅里叶变换对隐藏子群问题的应用时将会很有用。

为了将傅里叶变换用作量子计算的一部分，我们必须能够通过某种量子电路高效地实现它。对于许多但并非所有的非阿贝尔群，人们已经知道高效的量子傅里叶变换电路。已知存在高效 QFT 的群包括亚循环群（即循环群的半直积），例如二面体群；对称群；以及许多具有性质足够良好的子群塔的群族。也有一些值得注意的群，目前尚不知道其高效 QFT，例如有限域 $FF_q$（含有 $q$ 个元素）上由 $n times n$ 可逆矩阵构成的一般线性群 $GL_n(q)$。
