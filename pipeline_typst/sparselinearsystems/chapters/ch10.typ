#import "../template.typ": *

#heading(level: 1, outlined: true, bookmarked: true)[第 10 章　不完全因子分解]

#quote-box[它们[不完全因子分解]可以看作是通过不允许某些填充来近似给定矩阵 $A$ 的精确 LU 因子分解（例如通过高斯消去计算的）。与多重网格和区域分解等其他基于 PDE 的预条件子不同，这类预条件子本质上是代数的，原则上可应用于任何稀疏矩阵。应用于 PDE 问题时它们通常不是最优的……另一方面，它们往往相当稳健。#h(0.4em)—— Chan & van der Vorst (1997)]

上一章介绍了不完全因子分解预条件子，本章关注计算这类因子分解的不同方式及其与稀疏直接方法所用完全因子分解的关系。用 $tilde(L)$ 和 $tilde(U)$ 表示不完全因子；在 SPD 情形下 $tilde(U) = tilde(L)^T$。假定 $A$ 及其不完全因子的稀疏模式总包含对角元位置。

== 10.1　ILU(0) 因子分解

不完全因子分解最简单的稀疏模式是 $cal(S){tilde(L) + tilde(U)} = cal(S){A}$，即 $tilde(L)$ 或 $tilde(U)$ 中不允许出现 $cal(S){A}$ 之外的元素，只保留位置 $(i, j) in cal(S){A}$ 的元素于（不完全）消去矩阵中。所得不完全因子分解称为 ILU(0) 因子分解（若 $A$ 是 SPD 则称为 IC(0) 因子分解）。

考虑 $cal(S){A}$ 的超集作为稀疏模式的动机来自下述直接但重要的结果。

#thm("定理", "10.1（Chan & van der Vorst 1997；van der Vorst 2003）", [考虑稀疏模式为 $cal(S){tilde(L) + tilde(U)}$ 的不完全 LU 因子分解 $A + E = tilde(L) tilde(U)$。误差矩阵 $E$ 在位置 $(i, j) in cal(S){tilde(L) + tilde(U)}$ 处的元素为零。])

#proof[
  结论对 $j = 1$ 显然成立。设 $(i, j) in cal(S){tilde(L) + tilde(U)}$，不失一般性设 $i > j > 1$。$tilde(L)$ 的 $(i, j)$ 元素计算为
  $ tilde(l)_(i j) = (a_(i j) - sum_(k=1)^(j-1) tilde(l)_(i k) tilde(u)_(k j)) \/ tilde(u)_(j j), $
  其中求和的 $k$ 满足 $(i, k) in cal(S){tilde(L) + tilde(U)}$ 且 $(k, j) in cal(S){tilde(L) + tilde(U)}$。这给出
  $ a_(i j) = tilde(L)_(i, 1:j-1) tilde(U)_(1:j-1, j) + tilde(l)_(i j) tilde(u)_(j j) = tilde(L)_(i, 1:j) tilde(U)_(1:j, j) = tilde(L)_(i, 1:j) tilde(U)_(1:j, j), $
  于是 $E$ 的相应元素为零。
]

定理 10.1 的一个推论是，扩展 $cal(S){tilde(L) + tilde(U)}$ 会扩大误差为零的 $A$ 元素集合。只要不完全因子分解仍能便宜地计算和使用且不需要过多内存，这就有吸引力。某些情况下有直接方式扩展 $cal(S){tilde(L) + tilde(U)}$。例如考虑 PDE 在矩形网格上的简单离散。图 10.1 给出了相应 SPD 矩阵 $A$ 的稀疏模式、图 $cal(G)(A)$ 以及 $A$ 的 Cholesky 因子分解前三步（依次消去变量 1、2、3）。$A$ 在一条对角线和四条次对角线上有元素，填充位于 $"band"(A)$ 内。一个自然的选择是允许 $cal(S){tilde(L) + tilde(U)}$ 包含带内沿少数额外对角线的填充。

#fig("10.1", [$8 times 8$ 带状稀疏 SPD 矩阵 $A$ 及其图 $cal(G)(A)$。图中给出 Cholesky 因子分解的前三步。填充元素记为 $f$。], image("../figures/fig10.1.svg", width: 84%), width: 90%)

== 10.2　基本不完全因子分解

我们从两种基本不完全因子分解开始。这里及其他地方使用分片记号，但运算只对非零元进行。算法 10.1 给出的 Crout 变体逐行计算 $tilde(U)$、逐列计算 $tilde(L)$，并在每行、每列计算出来时立即用目标稀疏模式 $cal(S){tilde(L) + tilde(U)}$ 稀疏化。算法 10.2 概述的广泛使用的变体逐行构造 $tilde(L)$ 和 $tilde(U)$。事先规定合适的稀疏模式可能很困难。若没有提供，可以在 $k$ 循环内部实施稀疏化（例如丢弃绝对值小于所选容差的元素），并随因子分解推进更新因子的稀疏模式。

算法 10.1 和 10.2 使用稀疏数据结构可直接实现。在主步 $i$，算法 10.2 计算 $tilde(L)_(i, 1:i-1)$ 和 $tilde(U)_(i, i+1:n)$，这两行可以用单个辅助向量保存。注意在算法 10.1 中，部分计算向量的稀疏化在 $k$ 循环外进行，而在算法 10.2 中在 $k$ 循环内进行。实践中两种方式都可使用，产生略有不同的变体。

#algo("10.1", "Crout 不完全 LU 因子分解",
  input: [矩阵 $A$，可选的目标稀疏模式 $cal(S){tilde(L) + tilde(U)}$。],
  output: [不完全 LU 因子分解 $A approx tilde(L) tilde(U)$。],
  lines: (
    AL(0, [$"for" j = 1 : n "do"$]),
    AL(1, [$tilde(l)_(j j) = 1, quad tilde(L)_(j+1:n, j) = A_(j+1:n, j)$]),
    AL(1, [$tilde(U)_(j, j:n) = A_(j, j:n)$]),
    AL(1, [$"for" k = 1 : j - 1 " such that " (j, k) in cal(S){tilde(L)} "do"$]),
    AL(2, [$tilde(U)_(j, j:n) = tilde(U)_(j, j:n) - tilde(l)_(j k) tilde(U)_(k, j:n)$], com: [稀疏线性组合]),
    AL(1, [$"end for"$]),
    AL(1, [对 $tilde(U)_(j, j+1:n)$ 稀疏化], com: [丢弃 $tilde(U)$ 第 $j$ 行元素]),
    AL(1, [$"for" k = 1 : j - 1 " such that " (k, j) in cal(S){tilde(U)} "do"$]),
    AL(2, [$tilde(L)_(j+1:n, j) = tilde(L)_(j+1:n, j) - tilde(u)_(k j) tilde(L)_(j+1:n, k)$], com: [稀疏线性组合]),
    AL(1, [$"end for"$]),
    AL(1, [对 $tilde(L)_(j+1:n, j)$ 稀疏化], com: [丢弃 $tilde(L)$ 第 $j$ 列元素]),
    AL(1, [$tilde(L)_(j+1:n, j) = tilde(L)_(j+1:n, j) \/ tilde(u)_(j j)$]),
    AL(0, [$"end for"$]),
  ))

#algo("10.2", "行不完全 LU 因子分解",
  input: [矩阵 $A$，可选的目标稀疏模式 $cal(S){tilde(L) + tilde(U)}$。],
  output: [不完全 LU 因子分解 $A approx tilde(L) tilde(U)$。],
  lines: (
    AL(0, [$"for" i = 1 : n "do"$]),
    AL(1, [$tilde(l)_(i i) = 1, quad tilde(L)_(i, 1:i-1) = A_(i, 1:i-1)$]),
    AL(1, [$tilde(U)_(i, i:n) = A_(i, i:n)$]),
    AL(1, [对 $tilde(L)_(i, 1:i-1)$ 和 $tilde(U)_(i, i+1:n)$ 稀疏化]),
    AL(1, [$"for" k = 1 : i - 1 " such that " (i, k) in cal(S){tilde(L)} "do"$]),
    AL(2, [$tilde(l)_(i k) = tilde(l)_(i k) \/ tilde(u)_(k k)$]),
    AL(2, [$tilde(L)_(i, k+1:i-1) = tilde(L)_(i, k+1:i-1) - tilde(l)_(i k) tilde(U)_(k, k+1:i-1)$]),
    AL(2, [对 $tilde(L)_(i, k+1:i-1)$ 稀疏化]),
    AL(2, [$tilde(U)_(i, i:n) = tilde(U)_(i, i:n) - tilde(l)_(i k) tilde(U)_(k, i:n)$]),
    AL(2, [对 $tilde(U)_(i, i+1:n)$ 稀疏化]),
    AL(1, [$"end for"$]),
    AL(0, [$"end for"$]),
  ))

== 10.3　基于最短填充路径的不完全因子分解

接下来考虑使用基于结构的丢弃策略的不完全 LU 因子分解。对应于 $A$ 非零元的因子元素赋层次 0，而位置 $(i, j)$ 的每个潜在填充元素按如下方式赋层次：
#eqn("10.1")[$ "level"(i, j) = min_(1 <= k < min{i, j}) ("level"(i, k) + "level"(k, j) + 1). $]
给定 $ell >= 0$，因子分解期间只要 $"level"(i, j) <= ell$ 就允许位置 $(i, j)$ 有填充元素。所得基于层次的不完全因子分解记为 ILU($ell$)（或 IC($ell$)）；基本行变体由算法 10.3 给出。图 10.2 描绘了方形网格上离散 Laplace 方程的矩阵 $A$（见 (9.14) 中较小的问题）以及具有更一般对称稀疏模式的矩阵的 IC($ell$) 因子分解的 $cal(S){tilde(L) + tilde(L)^T}$。填充通常在因子分解过程中不规则地产生：起初只需少量更新，后来步骤涉及许多更新，导致大量丢弃。此外，填充量可随 $ell$ 增大而快速增长，因此 $ell$ 通常较小，基于层次的丢弃常与基于阈值的丢弃结合，或在因子分解开始前稀疏化 $A$（例如丢弃 $A$ 中绝对值小的元素）。

#algo("10.3", "基于层次的不完全 LU 因子分解",
  input: [矩阵 $A$ 和层次参数 $ell >= 0$。],
  output: [ILU($ell$) 因子分解 $A approx tilde(L) tilde(U)$。],
  lines: (
    AL(0, [对 $A$ 的非零元和对角元初始化 level 为 0，其余为 $n + 1$]),
    AL(0, [$"for" i = 1 : n "do"$], com: [循环遍历行]),
    AL(1, [$tilde(l)_(i i) = 1, quad tilde(L)_(i, 1:i-1) = A_(i, 1:i-1), quad tilde(U)_(i, i:n) = A_(i, i:n)$], com: [初始化 $tilde(L)$ 和 $tilde(U)$ 的第 $i$ 行]),
    AL(1, [$"for" k = 1 : i - 1 " such that " "level"(i, k) <= ell "do"$]),
    AL(2, [$tilde(l)_(i k) = tilde(l)_(i k) \/ tilde(u)_(k k)$]),
    AL(2, [$"for" j = k + 1 : i - 1 "do"$]),
    AL(3, [$tilde(l)_(i j) = tilde(l)_(i j) - tilde(l)_(i k) tilde(u)_(k j)$ 并更新 $"level"(i, j)$]),
    AL(2, [$"end for"$]),
    AL(2, [$"for" j = i : n "do"$]),
    AL(3, [$tilde(u)_(i j) = tilde(u)_(i j) - tilde(l)_(i k) tilde(u)_(k j)$ 并更新 $"level"(i, j)$]),
    AL(2, [$"end for"$]),
    AL(1, [$"end for"$]),
    AL(1, [$"for" k = 1 : i - 1 "do"$], com: [丢弃第 $i$ 行中层次过高的元素]),
    AL(2, [$"if" "level"(i, k) > ell "then" tilde(l)_(i k) = 0$]),
    AL(1, [$"end for"$]),
    AL(1, [$"for" k = i : n "do"$]),
    AL(2, [$"if" "level"(i, k) > ell "then" tilde(u)_(i k) = 0$]),
    AL(1, [$"end for"$]),
    AL(0, [$"end for"$]),
  ))

#fig("10.2", [方形网格上离散 Laplace 方程的矩阵 $A$（上）及更一般对称稀疏矩阵（下）的 IC($ell$) 因子的稀疏模式。], image("../figures/fig10.2.svg", width: 86%), width: 92%)

基于层次的策略来自观察：在实际例子中，因子中 level 较大位置的元素绝对值通常较小，对离散 PDE 的模型问题即是如此。进一步观察发现基于层次的 ILU 因子分解与完全因子分解之间有惊人的联系：level 值大的元素对应长的填充路径。这由定理 10.2 表述，并允许先验地确定不完全因子的稀疏模式。

#thm("定理", "10.2（Hysom & Pothen 2002）", [考虑 $A$ 的 ILU($ell$) 因子分解。$"level"(i, j) = k$（某 $k <= ell$）当且仅当在邻接图 $cal(G)(A)$ 中存在一条最短填充路径 $i arrow.r j$，长度为 $k + 1$。])

算法 10.4 概述寻找 $tilde(U)$ 第 $i$ 行的模式；寻找 $tilde(L)$ 各列的模式类似。只需要 $cal(G)(A)$，因此因子每一行的稀疏模式可以独立并行计算。该算法通过简单的广度优先搜索运行，寻找顶点 $i$ 与经图遍历至多 $ell + 1$ 条边可达的顶点之间的最短路径。算法正确性由定理 10.2 推出。

#algo("10.4", [求 $A$ 的 ILU($ell$) 因子 $tilde(U)$ 第 $i$ 行的稀疏模式],
  input: [图 $cal(G)(A)$、层次参数 $ell >= 0$ 和行下标 $i$。],
  output: [ILU($ell$) 因子分解 $A approx tilde(L) tilde(U)$ 中第 $i$ 行的稀疏模式 $cal(S){tilde(U)_(i, i:n)}$。],
  lines: (
    AL(0, [$cal(S){tilde(U)_(i, i:n)} = {i}, quad Q = {i}$], com: [队列初始含 $i$]),
    AL(0, [$"length"(i) = 0$]),
    AL(0, [$"visited"(i) = i$]),
    AL(0, [$"while" Q "is not empty" "do"$]),
    AL(1, [$"pop"(Q, k)$], com: [从队列取出 $k$]),
    AL(1, [$"for" j in "adj"_cal(G)(A)(k) " with " "visited"(j) != i "do"$]),
    AL(2, [$"visited"(j) = i$]),
    AL(2, [$"if" j < i " and " "length"(k) < ell "then"$]),
    AL(3, [$"append"(Q, j)$], com: [把 $j$ 加入队列]),
    AL(3, [$"length"(j) = "length"(k) + 1$]),
    AL(2, [$"else if" j > i "then"$]),
    AL(3, [$cal(S){tilde(U)_(i, i:n)} = cal(S){tilde(U)_(i, i:n)} union {j}$], com: [把 $j$ 加入第 $i$ 行稀疏模式]),
    AL(2, [$"end if"$]),
    AL(1, [$"end for"$]),
    AL(0, [$"end while"$]),
  ))

== 10.4　基于保持行和的修改

本节假定目标稀疏模式 $cal(S){tilde(L) + tilde(U)}$ 包含 $cal(S){A}$。

修改的不完全因子分解（MILU，SPD 情形下为 MIC）力求保持 $A$ 与 $tilde(L) tilde(U)$ 的行和相等，即 $tilde(L) tilde(U) e = A e$（$e$ 为全 1 向量）。该方法不是丢弃目标稀疏模式之外的潜在填充，而是把它从 $tilde(U)$ 的对角元中减去；这在算法 10.5 中概述。注意 MILU 因子分解可能中断。若目标稀疏模式对应于 ILU($ell$) 因子分解的模式，则计算出 MILU($ell$) 因子分解。

$A$ 与 $tilde(L) tilde(U)$ 行和相等可如下理解。若保留所有填充元素（即 $cal(S){tilde(L) + tilde(U)} = cal(S){tilde(L) + tilde(U)}$），则结论显然成立。现假设某些填充元素未保留。若 $A$ 第 $i$ 行第 $j$ 列的元素属于目标稀疏模式，则在 $i <= j$ 时其值在第 8 步修改，在 $i > j$ 时在第 15 步修改；否则修改 $tilde(U)$ 的第 $i$ 个对角元（第 10 或 17 步）。每种情形下都从 $tilde(L) tilde(U)$ 第 $i$ 行的元素中减去 $tilde(l)_(i k) tilde(u)_(k j)$。考虑 $tilde(L) tilde(U)$ 的第 $i$ 行，该乘积为
$ sum_(j=1)^(i-1) tilde(l)_(i j) sum_(k=j)^n tilde(u)_(j k) &= sum_(j=1)^(i-1) tilde(l)_(i j) tilde(u)_(j j) + sum_(j=1)^(i-1) tilde(l)_(i j) sum_(k=j+1)^n tilde(u)_(j k) + sum_(k=i)^n tilde(u)_(i k) \
&= sum_(j=1)^(i-1) (a_(i j) - sum_(k=1)^(j-1) tilde(l)_(i k) tilde(u)_(k j)) + sum_(j=1)^(i-1) tilde(l)_(i j) sum_(k=j+1)^n tilde(u)_(j k) + sum_(k=i)^n (a_(i k) - sum_(j=1)^(i-1) tilde(l)_(i j) tilde(u)_(j k)) \
&= sum_(j=1)^n a_(i j) + sum_(j=1)^(i-1) tilde(l)_(i j) sum_(k=j+1)^n tilde(u)_(j k) - (sum_(j=1)^(i-1) sum_(k=1)^(j-1) tilde(l)_(i k) tilde(u)_(k j) + sum_(k=i)^n sum_(j=1)^(i-1) tilde(l)_(i j) tilde(u)_(j k)). $
重排二重求和的指标，最后三项相互抵消。此外，新增的二重求和是算法 10.5 中所有修改项 $tilde(l)_(i k) tilde(u)_(k j)$ 之和，而被减去的两个二重求和也包含全部修改项。因此不完全因子的乘积保持了 $A$ 的行和。

对于模型 PDE 问题，定理 10.3 为保持常数行和提供了动机。该结果对 Neumann 或混合边界条件也成立，并可推广到三维问题和 $ell > 0$ 的 MIC($ell$)。然而，虽然定理 10.1 对 MILU 因子分解成立，该方法对一般 $A$ 可能并不有用。

#thm("定理", "10.3（Gustafsson 1978；Bern 等 2006）", [设 $A$ 来自均匀二维矩形网格上带 Dirichlet 边界条件的离散 Poisson 问题，离散参数为 $h$。则基于层次的 MIC(0) 预条件子的条件数 $kappa((tilde(L) tilde(U))^(-1) A)$ 为 $O(h^(-1))$。])

可选地，在算法 10.5 的第 10 和 17 步中，更新项 $tilde(l)_(i k) tilde(u)_(k j)$ 可在从对角元 $tilde(u)_(i i)$ 减去之前乘以参数 $theta$（$0 < theta < 1$）。引入 $theta$ 被提出作为把 MILU 推广到非离散 PDE 线性系统的实用方式。显然，使用 $theta < 1$ 会减小对角元被修改的量。

#algo("10.5", "修改的不完全因子分解（MILU）",
  input: [矩阵 $A = L_A + D_A + U_A$（见 (9.6)）以及包含 $cal(S){A}$ 的目标稀疏模式 $cal(S){tilde(L) + tilde(U)}$。],
  output: [不完全 LU 因子分解 $A approx tilde(L) tilde(U)$。],
  lines: (
    AL(0, [$tilde(l)_(i j) = (I + L_A)_(i j)$ 对所有 $(i, j) in cal(S)(tilde(L))$], com: [$cal(S)(L_A) subset.eq cal(S)(tilde(L))$]),
    AL(0, [$tilde(u)_(i j) = (D_A + U_A)_(i j)$ 对所有 $(i, j) in cal(S)(tilde(U))$], com: [$cal(S)(U_A) subset.eq cal(S)(tilde(U))$]),
    AL(0, [$"for" k = 1 : n - 1 "do"$]),
    AL(1, [$"for" i = k + 1 : n " such that " (i, k) in cal(S){tilde(L)} "do"$]),
    AL(2, [$tilde(l)_(i k) = tilde(l)_(i k) \/ tilde(u)_(k k)$], com: [检查 $tilde(u)_(k k)$ 非零]),
    AL(2, [$"for" j = i : n " such that " (k, j) in cal(S){tilde(U)} "do"$]),
    AL(3, [$"if" (i, j) in cal(S){tilde(U)} "then"$]),
    AL(4, [$tilde(u)_(i j) = tilde(u)_(i j) - tilde(l)_(i k) tilde(u)_(k j)$]),
    AL(3, [$"else"$]),
    AL(4, [$tilde(u)_(i i) = tilde(u)_(i i) - tilde(l)_(i k) tilde(u)_(k j)$], com: [修改对角线而不是产生填充]),
    AL(3, [$"end if"$]),
    AL(2, [$"end for"$]),
    AL(2, [$"for" j = k + 1 : i - 1 " such that " (k, j) in cal(S){tilde(U)} "do"$]),
    AL(3, [$"if" (i, j) in cal(S){tilde(L)} "then"$]),
    AL(4, [$tilde(l)_(i j) = tilde(l)_(i j) - tilde(l)_(i k) tilde(u)_(k j)$]),
    AL(3, [$"else"$]),
    AL(4, [$tilde(u)_(i i) = tilde(u)_(i i) - tilde(l)_(i k) tilde(u)_(k j)$], com: [修改对角线而不是产生填充]),
    AL(3, [$"end if"$]),
    AL(2, [$"end for"$]),
    AL(1, [$"end for"$]),
    AL(0, [$"end for"$]),
  ))

== 10.5　动态补偿

如 9.4.1 节所述，丢弃元素可能导致中断。在精确算术下避免它的一种方式是动态修改计算出的元素，这在算法 10.6 中概述。该方法不是在位置 $(i, j)$ 接受一个填充元素，而是把其绝对值的（加权）倍数加到相应对角元 $tilde(u)_(i i)$ 和 $tilde(u)_(j j)$ 上。只要修改次数较少，若 $A$ 是对角占优矩阵并缩放使其对角元非负，这可能有用。参数 $omega$ 控制 $tilde(U)$ 对角元被修改的量，但若 $omega < 1$，仍可能中断。当纳入 SPD 矩阵 $A$ 的 IC 因子分解时动态补偿可以成功，因为所得局部修改对应于向 $A$ 加入半正定矩阵。实践中所得预条件子的行为可能与上一节 MIC 方法计算的非常不同。

一个相关格式称为*对角补偿归约*：在因子分解开始前修改 $A$，把其所有正非对角元素的值加到相应对角元上，然后把这些非对角元素置零。若 $A$ 是 SPD，则所得矩阵是对称 M-矩阵，不完全因子分解不会中断（定理 9.4）。然而修改后的矩阵可能与 $A$ 相差太大，使其不完全因子不再有用。

#algo("10.6", "带动态补偿的 ILU 因子分解",
  input: [矩阵 $A = L_A + D_A + U_A$（见 (9.6)）、目标稀疏模式 $cal(S){tilde(L) + tilde(U)}$ 及参数 $omega$（$0 <= omega <= 1$）。],
  output: [不完全 LU 因子分解 $A approx tilde(L) tilde(U)$。],
  lines: (
    AL(0, [$tilde(l)_(i j) = (I + L_A)_(i j)$ 对所有 $(i, j) in cal(S)(tilde(L))$]),
    AL(0, [$tilde(u)_(i j) = (D_A + U_A)_(i j)$ 对所有 $(i, j) in cal(S)(tilde(U))$]),
    AL(0, [$"for" k = 1 : n - 1 "do"$]),
    AL(1, [$"for" i = k + 1 : n " such that " (i, k) in cal(S){tilde(L)} "do"$]),
    AL(2, [$tilde(l)_(i k) = tilde(l)_(i k) \/ tilde(u)_(k k)$]),
    AL(2, [$"for" j = i : n " such that " (k, j) in cal(S){tilde(U)} "do"$]),
    AL(3, [$"if" (i, j) in cal(S){tilde(U)} "then"$]),
    AL(4, [$tilde(u)_(i j) = tilde(u)_(i j) - tilde(l)_(i k) tilde(u)_(k j)$]),
    AL(3, [$"else"$]),
    AL(4, [$rho = (tilde(u)_(i i) \/ tilde(u)_(j j))^(1/2)$]),
    AL(4, [$tilde(u)_(i i) = tilde(u)_(i i) + omega rho |tilde(l)_(i k) tilde(u)_(k j)|$, $tilde(u)_(j j) = tilde(u)_(j j) + omega |tilde(l)_(i k) tilde(u)_(k j)| \/ rho$, $tilde(u)_(i j) = 0$]),
    AL(3, [$"end if"$]),
    AL(2, [$"end for"$]),
    AL(2, [$"for" j = k + 1 : i - 1 " such that " (k, j) in cal(S){tilde(U)} "do"$]),
    AL(3, [$"if" (i, j) in cal(S){tilde(L)} "then"$]),
    AL(4, [$tilde(l)_(i j) = tilde(l)_(i j) - tilde(l)_(i k) tilde(u)_(k j)$]),
    AL(3, [$"else"$]),
    AL(4, [$rho = (tilde(u)_(i i) \/ tilde(u)_(j j))^(1/2)$]),
    AL(4, [$tilde(u)_(i i) = tilde(u)_(i i) + omega rho |tilde(l)_(i k) tilde(u)_(k j)|$, $tilde(u)_(j j) = tilde(u)_(j j) + omega |tilde(l)_(i k) tilde(u)_(k j)| \/ rho$, $tilde(l)_(i j) = 0$]),
    AL(3, [$"end if"$]),
    AL(2, [$"end for"$]),
    AL(1, [$"end for"$]),
    AL(0, [$"end for"$]),
  ))

== 10.6　内存受限的不完全因子分解

接下来考虑更精巧的修改格式，它引入中间内存：在构造不完全因子期间使用，随后丢弃。目标是获得高质量预条件子，同时保持稀疏性并允许用户控制使用多少内存（包括构造预条件子和存储不完全因子 $tilde(L)$）。

设矩阵 $A$ 是 SPD，考虑分解
$ A = (tilde(L) + tilde(R)) (tilde(L) + tilde(R))^T - E. $
其中不完全因子 $tilde(L)$ 是对角元为正的下三角矩阵，$tilde(R)$ 是元素“小”的严格下三角矩阵，误差矩阵 $E = tilde(R) tilde(R)^T$。每一步计算 $tilde(L)$ 的下一列，然后修改剩余 Schur 补。在不完全因子分解第 $j$ 步，Schur 补 $S^((j))$ 的第一列被分成和
$ tilde(L)_(j:n, j) + tilde(R)_(j:n, j), $
其中 $tilde(L)_(j:n, j)$ 包含最终不完全因子分解第 $j$ 列保留的元素，$(tilde(R))_(j j) = 0$，$tilde(R)_(j+1:n, j)$ 包含丢弃的元素。若计算完全因子分解，Schur 补将通过减去 $(tilde(L)_(j+1:n, j) + tilde(R)_(j+1:n, j))(tilde(L)_(j+1:n, j) + tilde(R)_(j+1:n, j))^T$ 更新；然而不完全因子分解丢弃项
$ E^((j)) = tilde(R)_(j+1:n, j) tilde(R)_(j+1:n, j)^T. $
因此矩阵 $E^((j))$ 被隐式加到 $A$ 上；由于 $E^((j))$ 半正定，该方法自然无中断。

$tilde(R)_(j+1:n, j)$ 的显然选择是该列中最小的非对角元素（绝对值小于所选容差的那些）。随后隐式加入 $E^((j))$ 与 IC 因子分解的标准步骤结合，在更新施加到 Schur 补之后从 $tilde(L)$ 丢弃元素。图 10.3 描绘该方法第一步：第一行和第一列中，$*$ 和 $delta$ 分别表示 $tilde(L)_(1:n, 1)$ 和 $tilde(R)_(1:n, 1)$ 的元素。因为标准稀疏化格式不存储最小元素，使用这种格式在丢弃元素对应的行和列不产生填充（左图）；使用中间内存的因子分解中的填充如右图所示，显然构造 $tilde(L)$ 时使用了更多填充元素。

#fig("10.3", [标准稀疏化 IC 因子分解（左）与使用中间内存的方法（右）在因子分解一步后的填充示意。第 1 行和第 1 列中绝对值小的元素记为 $delta$，填充元素记为 $f$。], image("../figures/fig10.3.svg", width: 84%), width: 90%)

该策略使得可以比标准方法更紧密地遵循完全因子分解的结构。图 10.4 说明了这一点。若位置 $(1, 3)$ 和 $(3, 1)$ 的小元素不被丢弃，则位置 $(3, 2)$ 有填充元素，这使使用中间内存的不完全因子分解能在 IC 因子分解第二步涉及位置 $(5, 2)$ 和 $(6, 2)$ 的（大）非对角元素。

#fig("10.4", [左图为在位置 $(1, 3)$ 和 $(3, 1)$ 有绝对值小元素的 SPD 矩阵；中图为丢弃位置 $(3, 1)$ 的小元素 $delta$ 后使用标准 IC 因子分解计算的 $cal(S){tilde(L)}$（此例无填充）；右图为使用中间内存的不完全因子分解第一步后消去矩阵的下三角部分，填充元素记为 $f$。], image("../figures/fig10.4.png", width: 86%), width: 92%)

遗憾的是，由于列 $tilde(R)_(j+1:n, j)$ 必须保留以执行下一步更新，总内存需求基本上与完全因子分解相同。然而可以通过引入两个丢弃容差来减少内存，使 $tilde(L)$ 中只保留绝对值至少为 $tau_1$ 的元素，而从 $tilde(R)$ 丢弃小于 $tau_2$ 的元素。此时因子分解不再保证无中断，并且 $tilde(L)$ 和 $tilde(R)$ 中的元素个数事先未知。

另一个同时限制不完全因子元素个数和中间内存的想法是固定 $tilde(L)$ 和 $tilde(R)$ 每列的最大元素数。这在算法 10.7 中概述。这里 $l_"size" >= 0$ 和 $r_"size" >= 0$ 分别是 $tilde(L)$ 每列填充元素的最大数和 $tilde(R)$ 每列元素的最大数，$"nz"(A_(j:n, j))$ 表示 $A$ 第 $j$ 列下三角部分的元素数。$tilde(L)$ 中元素数小于 $"nz"(A) + (n - 1) l_"size"$（$"nz"(A)$ 是 $A$ 下三角部分的元素数），$tilde(R)$ 至多有 $(n - 1) r_"size"$ 个元素。若参数 $r_"size"$ 设为 0，则不使用中间内存；但一般而言选取 $r_"size" > 0$ 会使计算的 $tilde(L)$ 成为更高质量的预条件子。若发生中断，算法可结合使用全局移位，见算法 9.1。

#algo("10.7", "Crout 内存受限 IC 因子分解",
  input: [SPD 矩阵 $A$、内存控制参数 $l_"size" > 0$ 和 $r_"size" >= 0$。],
  output: [不完全 Cholesky 因子分解 $A approx tilde(L) tilde(L)^T$。],
  lines: (
    AL(0, [$w_i = 0$，$1 <= i <= n$]),
    AL(0, [$"for" j = 1 : n "do"$]),
    AL(1, [$"for" i = j : n " such that " a_(i j) != 0 "do"$]),
    AL(2, [$w_i = a_(i j)$]),
    AL(1, [$"end for"$]),
    AL(1, [$"for" k < j " such that " tilde(l)_(j k) != 0 "do"$]),
    AL(2, [$"for" i = j : n " such that " tilde(l)_(i k) != 0 "do"$]),
    AL(3, [$w_i = w_i - tilde(l)_(i k) tilde(l)_(j k)$]),
    AL(2, [$"end for"$]),
    AL(2, [$"for" i = j : n " such that " tilde(r)_(i k) != 0 "do"$]),
    AL(3, [$w_i = w_i - tilde(r)_(i k) tilde(l)_(j k)$]),
    AL(2, [$"end for"$]),
    AL(1, [$"end for"$]),
    AL(1, [$"for" k < j " such that " tilde(r)_(j k) != 0 "do"$]),
    AL(2, [$"for" i = j : n " such that " tilde(l)_(i k) != 0 "do"$]),
    AL(3, [$w_i = w_i - tilde(l)_(i k) tilde(r)_(j k)$]),
    AL(2, [$"end for"$]),
    AL(1, [$"end for"$]),
    AL(1, [把 $w$ 中绝对值最大的 $l_"size" + "nz"(A_(j:n, j))$ 个元素复制到 $tilde(L)_(j:n, j)$]),
    AL(1, [把 $w$ 中绝对值次大的 $r_"size"$ 个元素复制到 $tilde(R)_(j+1:n, j)$]),
    AL(1, [缩放 $tilde(l)_(j j) = (w_j)^(1/2)$，$tilde(L)_(j+1:n, j) = tilde(L)_(j+1:n, j) \/ tilde(l)_(j j)$，$tilde(R)_(j+1:n, j) = tilde(R)_(j+1:n, j) \/ tilde(l)_(j j)$]),
    AL(1, [把 $w$ 的元素重置为零]),
    AL(0, [$"end for"$]),
    AL(0, [可选地丢弃 $tilde(R)$], com: [$tilde(R)$ 常只用于构造 $tilde(L)$]),
  ))

== 10.7　计算 ILU 因子分解的定点迭代

定点 ILU 算法与基于高斯消去的方法根本不同。给定目标稀疏模式 $cal(S){tilde(L) + tilde(U)}$，目标是迭代生成满足 ILU 性质
$ (tilde(L) tilde(U))_(i j) = a_(i j), quad (i, j) in cal(S){tilde(L) + tilde(U)} $
的不完全因子（见定理 10.1）。该想法很有吸引力，因为 $tilde(L)$ 和 $tilde(U)$ 的元素可以用约束
$ sum_(k=1)^(min(i, j)) tilde(l)_(i k) tilde(u)_(k j) = a_(i j), quad (i, j) in cal(S){tilde(L) + tilde(U)}, $
及归一化 $tilde(l)_(i i) = 1$ 并行迭代计算。利用关系
#eqn("10.2")[$ tilde(l)_(i j) = (a_(i j) - sum_(k=1)^(j-1) tilde(l)_(i k) tilde(u)_(k j)) \/ tilde(u)_(j j), quad i > j, $]
#eqn("10.3")[$ tilde(u)_(i j) = a_(i j) - sum_(k=1)^(i-1) tilde(l)_(i k) tilde(u)_(k j), quad i <= j, $]
该方法可表述为形如 $w^(k+1) = f(w^k)$（$k = 0, 1, dots$）的定点迭代，其中 $w$ 是包含未知量 $tilde(l)_(i j)$ 和 $tilde(u)_(i j)$ 的向量。每次定点迭代称为一次*扫描*。算法 10.8 概述了该方法。

一个重要问题是如何选择因子元素的初值。某些应用中有自然的初始猜测。例如在时间相关的问题中，上一时间步算出的 $tilde(L)$ 和 $tilde(U)$ 可为当前时间步提供合适的初始猜测。其他情形下，一种可能策略是把 $A$ 对称缩放为单位对角线，然后取初始 $tilde(L)$ 和 $tilde(U)$ 分别为缩放矩阵的下、上部分。实践中若干次扫描可能足以生成质量上与经典不完全高斯消去算法相当甚至更好的预条件子。

#algo("10.8", "定点 ILU 因子分解",
  input: [矩阵 $A$、目标稀疏模式 $cal(S){tilde(L) + tilde(U)}$ 以及初始不完全因子 $tilde(L)$ 和 $tilde(U)$。],
  output: [更新后的不完全因子。],
  lines: (
    AL(0, [$"for" (i, j) in cal(S){tilde(L) + tilde(U)} "do"$]),
    AL(1, [把 $tilde(l)_(i j)$ 和 $tilde(u)_(i j)$ 设为给定初值]),
    AL(0, [$"end for"$]),
    AL(0, [$"for" "sweep" = 1, 2, dots "do"$]),
    AL(1, [$"for" (i, j) in cal(S){tilde(L) + tilde(U)} "do"$]),
    AL(2, [$"if" i > j "then"$]),
    AL(3, [用 (10.2) 计算 $tilde(l)_(i j)$]),
    AL(2, [$"else"$]),
    AL(3, [用 (10.3) 计算 $tilde(u)_(i j)$]),
    AL(2, [$"end if"$]),
    AL(1, [$"end for"$]),
    AL(0, [$"end for"$]),
  ))

以下特点使定点 ILU 算法区别于经典方法，并使其对现代体系结构上的并行计算有吸引力：

- 算法是细粒度的，可扩展到极多处理器，只受目标稀疏模式中非零元个数的限制；
- 不需要预排序 $A$ 来增强并行性，因此可以使用提高不完全因子分解精度的排序；
- 算法可以利用 ILU 因子分解的初始猜测。

为提高预条件子质量，可以把算法 10.8 与根据问题特征动态调整 $cal(S){tilde(L) + tilde(U)}$ 的策略交替使用。在基于高度并行构件的迭代过程中，这允许在并行共享内存体系结构上计算基于阈值的 ILU 因子分解，并能高效利用流式体系结构（如 GPU）。

== 10.8　不完全因子分解中的排序

为稀疏直接求解器设计的排序算法（见第 8 章）可以对预条件 Krylov 子空间方法的稳健性和性能产生积极影响。然而不完全因子分解预条件子的最佳排序可能不同于完全因子分解，尽管排序的效果以及允许多少填充已被广泛展示，但尚未完全理解。

当使用自然（字典序）排序时，无填充 ILU 因子分解得到的不完全三角因子可能高度病态，即使矩阵 $A$ 条件数良好。在因子中允许更多填充（例如使用 ILU(1) 而不是 ILU(0)）可能解决问题，但不保证。某些情况下预排序 $A$ 可导致更稳定的因子从而更有效的预条件子，但同样尚未被理解。

最小度排序（8.1.2 节）对直接方法很流行，但对不完全因子分解需要注意确保丢弃策略与排序相容。这是因为置换后矩阵的行（和列）计数可能显著不同。此时使用基于内存的丢弃（其中 $tilde(L)$ 每行允许的最大填充元素数对所有行相同）可能不是好方法。另一种策略是规定允许的填充与完全因子分解的填充成比例（完全因子分解可用算法 4.3 计算）。

可以使用降低矩阵带宽或轮廓的层次集排序（8.2 节）。对完全因子分解，因子中的填充可能比嵌套剖分或最小度多得多，但对不完全因子分解它们可以非常有效。特别是使用 RCM 排序（算法 8.3）常被发现比使用自然排序得到更高质量的预条件子。基于 RCM 的排序通常计算便宜，并能很好地复用计算机缓存。

基于分治方法的全局排序，特别是嵌套剖分（8.4 节），对完全因子分解很重要；但这类排序切断了 $A$ 的图中的局部连接，用于不完全因子分解时可能导致质量差的预条件子。专门针对不完全因子分解的全局排序是*红黑（或棋盘）排序*。考虑由 PDE 在规则二维网格上简单 5 点离散产生的 SPD 矩阵 $A$ 的图 $cal(G)(A)$，用两种颜色给顶点着色，使同色顶点不共享边（图 10.5）。由于没有红顶点与其他红顶点相邻，红顶点是独立集；同样黑顶点也是独立集。红顶点可以按任意顺序处理，只要它们都在任何黑顶点之前处理。这使红黑排序便于并行实现，也是它常用于定常迭代方法的主要原因。

#fig("10.5", [说明红黑排序的模型问题。图中给出带有着色顶点的网格图 $cal(G)(A)$，以及矩阵 $A$（左）和使用红黑排序对称置换后的矩阵（右）。], image("../figures/fig10.5.svg", width: 88%), width: 92%)

二分图是顶点可划分为两个不相交集合、且每个集合都是独立集的无向图（6.3.1 节）。因此红黑排序存在当且仅当 $cal(G)(A)$ 是二分图。该排序常推广如下：先找一组彼此不相邻的顶点（即独立集），标记为红顶点。消去红顶点对应变量并采用稀疏化策略后，得到 Schur 补矩阵。在此矩阵中继续找彼此不相邻的顶点集，标记为红顶点并递归进行。这种方法可显著降低预条件矩阵的条件数。对任意图的另一种推广是使用更多颜色（多着色），着色同样可在并行计算中利用。为高效起见，需要考虑着色顶点的负载平衡。由于重排顶点可能影响迭代求解器的收敛速率，每次迭代并行性能的潜在收益可能被较慢的收敛速率抵消。

== 10.9　利用块结构

完全因子分解的分块方法可以推广到不完全因子分解，目标是加速因子计算并获得更有效的预条件子。在块因子分解中，形如 $tilde(l)_(i k) = a_(i k) \/ tilde(u)_(k k)$ 的标量运算替换为矩阵运算
$ tilde(L)_(i_b, k_b) = A_(i_b, k_b) tilde(U)_(k_b, k_b)^(-1), $
因子元素的标量乘法替换为矩阵-矩阵乘积。丢弃元素时，不使用绝对值，而使用块元素的简单范数（如 1-范数、最大范数或 Frobenius 范数）。

不完全因子分解可以从完全因子的超节点结构开始。若对个别列施加丢弃，该结构通常会丢失。为尝试保留它，可以修改丢弃策略，要么丢弃当前超节点中某一行的非零元集合，要么保留它。为获得足够稀疏的不完全因子，可能需要细分每个超节点，从而在丢弃多少行方面有更大灵活性。还可以放松分块操作，使超节点不精确但允许产生一些填充。

== 10.10　注释与参考文献

稀疏结构是 20 世纪 50 年代末发展的第一批代数预条件子的主要成分。非零结构表示规则网格上 PDE 离散化产生的模板。最早的贡献是 Buleev (1959)，后来推广到三维问题。Varga (1960) 给出了独立推导及其作为来自简单 5 点模板稀疏矩阵不完全因子分解的解释；其他早期工作有 Baker & Oliphant (1960)。关于早期贡献的概述和不完全因子分解的动机，见 Il'in (1992)；另参阅 Chan & van der Vorst (1997) 的综述。

把不完全因子分解预条件用于实际问题的重要突破来自两篇关键论文。第一篇 Meijerink & van der Vorst (1977) 认识到预条件对共轭梯度方法的重要性。第二篇 Kershaw (1978) 提出局部用小的正数替换主元以防止因子分解中断，这为此后基于计算元素大小进行丢弃的不完全因子分解铺平了道路，其思想更早由 Tuff & Jennings (1973) 引入。

算法 10.1 概述的 Crout 不完全 LU 因子分解由 Lin & Moré (1999) 在对称问题的成功代码中实现，该工作建立在 Jones & Plassmann (1995) 和 Eisenstat 等 (1982) 的早期思想之上（另见 Li 等 (2003) 对该方法的后续贡献）。算法 10.2 结合使用丢弃容差和限制不完全因子每列元素数的稀疏化策略，由 Saad (1994a) 作为双阈值 ILUT 方法发表。对一般非对称矩阵，ILUT 非常流行并得到进一步发展（例如见 MacLachlan 等，2012）。但由于它基于行因子分解，忽略了 $A$ 的对称性；若 $A$ 对称，则算出的 $tilde(L)$ 与 $tilde(U)^T$ 的稀疏模式通常不同，此时 Crout 不完全因子分解可能更可取。基于层次概念的稀疏结构层级由 Watts-III (1981) 引入。此后该工作显著改进，特别是 Hysom & Pothen (2002) 的并行实现。Euclid 库是并行基于层次 ILU 算法的可扩展实现，作为线性求解器 hypre 库的一部分提供（见 Falgout 等，2006, 2021）。“可扩展”意为当问题规模 $n$ 按处理器数成比例缩放时，不完全因子分解和三角求解时间几乎保持常数。Hénon 等 (2008) 提出了另一种使用自适应块实现的并行基于层次 ILU 预条件子。

10.4 节的修改不完全因子分解在 Saad (2003b) 中描述。定理 10.3 的证明见 Bern 等 (2006)，但也可关注早期关于修改不完全因子分解预条件矩阵条件数渐近界的工作：Dupont 等 (1968)、Axelsson (1972) 和 Gustafsson (1978)；Meurant (1999) 有优雅的描述。

带动态补偿的不完全因子分解最初由 Ajiz & Jennings (1984) 引入，已在实践中常规使用。然而基于放松 Tismenetsky (1991) 策略的内存受限方法常导致更有效的预条件子；见 Kaporin (1998) 的基于行的构造，最近被 Konshin 等 (2017, 2019) 用于求解有挑战性的实际问题。Scott & Tůma (2014b) 给出了精巧内存受限不完全因子分解的 Crout 构造，并在 HSL 数学软件库中为 SPD 系统提供稳健实现（软件包 HSL_MI28，Scott & Tůma, 2014a）；HSL 中还包括对称鞍点系统的变体。

使用定点迭代并行计算不完全因子分解是相对较新的思想，由 Chow & Patel (2015) 提出并分析。Anzt 等 (2018) 提出把定点迭代与调整稀疏模式的过程交替进行。Aliaga 等 (2016, 2019) 给出了基于软件包 ILUPACK（Bollhöfer 等，2012）并行计算和使用 ILU 预条件子的其他尝试。Gupta & George (2010) 给出了通过放松超节点并行化不完全因子分解的不同方法。

人们非常关注使用 $A$ 的排序来提高不完全因子分解预条件子的质量。关于 SPD 问题重排序的早期且常被引用的比较是 Duff & Meurant (1989)。对更一般的矩阵，见 Benzi 等 (1999)、Oliker 等 (2002) 或 Osei-Kuffuor 等 (2015)。Saad (1996a) 和 Saad & Zhang (1999) 推广了红黑排序并考虑块和/或更多颜色；另见 Saad & Suchomel (2002)、Li 等 (2003) 和 Carpentieri 等 (2014) 的论文。

#block(width: 100%, above: 1.2em, stroke: (top: 0.5pt + luma(170)), inset: (top: 0.6em))[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 8.8pt, fill: luma(60))
  *开放获取*　本章依据 Creative Commons Attribution 4.0 International License（http://creativecommons.org/licenses/by/4.0/）条款授权，允许以任何媒介或格式使用、共享、改编、分发和复制，只要适当署名原作者与来源、提供许可证链接，并说明是否作了修改。本章中的图片或其他第三方材料均包含在本章的知识共享许可之内，除非在材料的署名行中另有说明。若某材料未包含在本章的知识共享许可之内，而您的预期用途又为法规所不允许或超出许可范围，则需另行取得版权持有人的许可。
]
