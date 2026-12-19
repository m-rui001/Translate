#import "../template.typ": *
#import "../figures.typ": *

= 一些有用的线性代数
在本附录中，我们将快速介绍线性代数的基本元素，其中的大部分内容将在本讲义的各个地方用到。

== 向量空间
域 $bb(F)$ 上的 #emph[向量空间] $V$ 是满足以下条件的一组对象（称为向量）：若 $v \, w in V$，则对于所有的 $c \, d in bb(F)$，有 $c v + d w in V$。换句话说，$V$ 对加法和标量乘法是封闭的。（线性）#emph[子空间] $W$ 是指本身也是一个向量空间（即对加法和标量乘法封闭）的子集 $W subset.eq V$。 例如，$V = bb(C)^d$ 是 $d$ 维复向量空间，它是所有由 $d$ 个复数组成的列向量的集合。 前两个分量为~0 的向量构成的集合 $W subset.eq V$ 是 $V = { 0 \, 1 }^d$ 的一个子空间。 作为另一个例子，所有 $d$ 位向量构成的集合 $bb(F)_2 = { 0 \, 1 }$（采用模~2 的分量逐项加法）是一个线性空间，此处的域是 $W subset.eq V$。前两个分量相等的向量构成的集合是 ~$V$ 的一个子空间。

如果使 $sum_(i = 1)^m a_i v_i$ 等于零向量 $0$ 的唯一方法是令 $a_1 = dots.h.c = a_m = 0$，则称一组向量 $v_1 \, dots.h \, v_m in V$ 是 #emph[线性无关] 的。 一组向量 $S = { v_1 \, dots.h \, v_m } subset.eq V$（在域 $bb(F)$ 上）的 #emph[张成]是可以写成线性组合 $sum_(i = 1)^m a_i v_i$（系数为 $a_1 \, dots.h \, a_m in bb(F)$）的所有向量的集合 $"张成" \( S \)$。 $V$ 的 #emph[基] 是指一个线性无关的向量集 $S$，使得 $"张成" \( S \) = V$。可以证明，$V$ 的所有基都具有相同的大小；这个大小被称为 $V$ 的 #emph[维数]。 如果我们固定一个有序基 $S = \( v_1 \, dots.h \, v_m \)$，那么每一个 $w in V$ 都可以唯一地写成带有系数 $w_i$ 的线性组合 $sum_(i = 1)^m w_i v_i$，并且也可以在该基下写为 $\( w_1 \, dots.h \, w_m \)$。 这样一则 $w$ 的 #emph[支撑集]（Support）是指 $w$ 非零的位置的集合 ${ i divides w_i eq.not 0 }$。例如，如果我们从 1 开始给位置编号（在本讲义中，有时我们也会从 0 开始给位置编号），则 $w = \( 1 \, 5 \, 0 \, 4 \)$ 的支撑集是 ${ 1 \, 2 \, 4 }$。

== 矩阵
矩阵表示具有特定基的两个向量空间之间的线性映射。 我们假设读者熟悉矩阵加法和乘法的基本规则。 我们用 $A_(i j)$ 表示矩阵 $A$ 的 $\( i \, j \)$ 个元素， 用 $A^T$ 表示其 #emph[转置]， 它满足 $A_(i j)^T = A_(j i)$。 我们用 $I_d$ 表示 $d times d$ 单位矩阵， 它的对角线上为 1，其余位置为 0； 当维度从上下文中可以明确看出时，我们通常会省略下标 ~$d$。 如果 $A$ 是方阵，且存在矩阵 $B$ 使得 $A B = B A = I$， 那么我们用 $A^(- 1)$ 来表示这个 $B$，它被称为 $A$ 的 #emph[逆矩阵]（若其存在则是唯一的）。 注意 $\( A B \)^(- 1) = B^(- 1) A^(- 1)$。

在本附录的其余部分，我们将主要考虑复数域。 如果 $A$ 是一个矩阵（不一定是方阵），那么 $A^(*)$ 表示其 #emph[共轭转置]（或 #emph[伴随矩阵]）： 即通过对 $A$ 进行转置并取所有元素复共轭所得到的矩阵。注意 $\( A B \)^(*) = B^(*) A^(*)$。 物理学家通常写成 $A^dagger$（读作"$A$-dagger"），而不是 $A^(*)$，但在本讲义中，我们将坚持数学中常见的 $A^(*)$~符号。

== 向量的内积与范数
对于具有实数或复数元素的向量 $v \, w$，我们用 $chevron.l v \| w chevron.r = v^(*) w = sum_i v_i^(*) w_i$ 来表示它们的 #emph[内积]。#footnote[这里我们遵循物理学惯例，对第一个向量的元素取共轭；而数学家通常对第二个向量的元素取共轭，定义 $chevron.l v \| w chevron.r = sum_i v_i w_i^(*)$。] 向量空间 $V$ 与该内积的结合 被称为 #emph[希尔伯特空间]。 如果 $chevron.l v \| w chevron.r = 0$，则称两个向量 $v \, w$ 是 #emph[正交] 的。 如果所有向量两两正交，即当 $i eq.not j$ 时 $chevron.l v_i \| v_j chevron.r = 0$， 则称一组向量 ${ v_i }$ 为 #emph[正交] 向量集。 如果此外所有向量的范数都为 1，则该向量集被称为 #emph[标准正交] 的。

内积导出了向量的 #emph[范数] $∥v∥ = sqrt(chevron.l v \| v chevron.r) = sqrt(sum_i \| v_i \|^2)$。 这就是通常的欧几里得范数（或向量的"长度"）。 范数反过来又导出了向量 $v$ 与 ~$w$ 之间的 #emph[distance] $∥v - w∥$。 注意，距离和内积密切相关： $ ∥v - w∥^2 = chevron.l v - w \| v - w chevron.r = ∥v∥^2 + ∥w∥^2 - chevron.l v \| w chevron.r - chevron.l w \| v chevron.r . $ 特别是，对于单位向量 $v$ 和 $w$，其内积的实部等于 $1 - 1 / 2 ∥v - w∥^2$。 因此，靠得很近的单位向量其内积接近于 1，反之亦然。 #emph[柯西-施瓦茨不等式] 给出了 $\| chevron.l v \| w chevron.r \| lt.eq ∥v∥ dot.op ∥w∥$（另见 附录 B）。

#emph[和] $v$ 的 $w$外积 是矩阵 $v w^(*)$。

== 酉矩阵
下面我们将局限于方阵，除非另有明确说明。

如果 $A^(- 1) = A^(*)$，则矩阵 $A$ 是 #emph[酉矩阵]（Unitary）。 以下条件是等价的：

+ $A$ 是酉矩阵

+ $A$ 保持内积不变：对于所有 $v \, w$，有 $chevron.l A v \| A w chevron.r = chevron.l v \| w chevron.r$

+ $A$ 保持范数不变：对于所有 $v$，有 $∥A v∥ = ∥v∥$

+ 如果 $∥v∥ = 1$，则 $∥A v∥ = 1$

\(1) 推出 (2) 是因为如果 $A$ 是酉矩阵，则 $A^(*) A = I$， 因此 $chevron.l A v \| A w chevron.r = \( v^(*) A^(*) \) A w = chevron.l v \| w chevron.r$。 (2) 推出 (1) 如下：如果 $A$ 不是酉矩阵，则 $A^(*) A eq.not I$， 于是存在一个 $w$ 使得 $A^(*) A w eq.not w$，进而存在一个 $v$ 使得 $chevron.l v \| w chevron.r eq.not chevron.l v \| A^(*) A w chevron.r = chevron.l A v \| A w chevron.r$，这与 (2) 矛盾。 显然 (2) 推出 (3)。 此外，(3) 意味着 $A$ 通过以下恒等式保持内积的实部不变： $ ∥v + w∥^2 = ∥v∥^2 + ∥w∥^2 + chevron.l v \| w chevron.r + chevron.l w \| v chevron.r = ∥v∥^2 + ∥w∥^2 + 2 bb(R) \( chevron.l v \| w chevron.r \) . $ 同理，它也保持内积的虚部不变，因此 (3) 推出 (2)。

\(3) 和 (4) 的等价性是显而易见的。

注意，根据 (4)，酉矩阵的特征值的绝对值为~1。

== 对角化与奇异值
如果存在某个非零向量 $v$（称为 #emph[特征向量]）使得 $A v = lambda v$， 则复数 $lambda$ 是（方阵）矩阵 $A$ 的一个 #emph[特征值]。 此类特征值的集合被称为 ~$A$ 的 #emph[谱]。

如果存在一个可逆矩阵 $S$ 使得 $A = S B S^(- 1)$， 则矩阵 $A$ 和 $B$ 是 #emph[相似] 的。 注意，如果 $A v = lambda v$，则 $B S^(- 1) v = lambda S^(- 1) v$， 因此相似矩阵具有相同的特征值。 舒尔三角化定理 表明，每个矩阵 $A$ 都相似于一个上三角矩阵：对于某些酉矩阵 $U$ 和上三角矩阵 $T$，有 $A = U T U^(- 1)$。 由于相似矩阵具有相同的特征值，且上三角矩阵的特征值恰好为其对角线元素，因此 $T$ 的对角线包含了 ~$A$ 的特征值。

如果当 $i eq.not j$ 时总有 $D_(i j) = 0$， 则矩阵 $D$ 是 #emph[对角] 矩阵。 设 $S$ 是满足对于某个对角矩阵 $D$ 有 $A S = S D$ 的某个矩阵。设 $v_i$ 是 $S$ 的第 $i$ 列， 且 $lambda_i$ 是 $D$ 对角线上的第 $i$ 个元素，则 $ underbrace(mat(delim: "(", dots.v, , dots.v; A v_1, dots.h.c, A v_d; dots.v, , dots.v), A S) = underbrace(mat(delim: "(", dots.v, , dots.v; lambda_1 v_1, dots.h.c, lambda_d v_d; dots.v, , dots.v), S D) \, $ 我们看到 $v_i$ 是 $A$ 对应于特征值 $lambda_i$ 的特征向量。反之，如果 $v_1 \, dots.h \, v_d$ 是 $A$ 的特征向量，对应的特征值为 $lambda_1 \, dots.h \, lambda_d$， 那么我们有 $A S = S D$，其中 $S$ 以 $v_i$ 为列， 而 $D$ 是由 $lambda_i$ 组成的对角矩阵。 如果方阵 $A$ 相似于某个对角矩阵 $D$（即 $A = S D S^(- 1)$）， 则称其为 #emph[可对角化] 的。 此时该 $D$ 的对角线上具有 $A$ 的特征值 $lambda_i$， 其中一些可能为零。 注意，$A$ 可对角化当且仅当它有一组线性无关的 $d$ 个特征向量。 这些特征向量将构成 $S$ 的各列，从而得到 $A S = S D$， 并且线性无关性保证了 $S$ 具有逆矩阵，从而得到 $A = S D S^(- 1)$。 矩阵 $A$ 是 #emph[酉可对角化] 的，当且仅当它可以通过酉矩阵 $U$ 进行对角化：$A = U D U^(- 1)$。 如果 $U$ 的各列是向量 $u_i$，而 $D$ 的对角线元素是 $lambda_i$，那么我们也可以写成 $A = sum_i lambda_i u_i u_i^(*)$；这有时被称为 ~$A$ 的 #emph[谱分解]。 通过与前面相同的论证，$A$ 是酉可对角化的 当且仅当它有一组标准正交的 $d$ 个特征向量。

如果矩阵 $A$ 与其共轭转置可交换（$A^(*) A = A A^(*)$）， 则称其为 #emph[正规] 矩阵。 例如，酉矩阵是正规矩阵。 如果 $A$ 是正规的，且对于某个上三角矩阵 $T$（根据舒尔三角化定理，这样的矩阵必定存在）有 $A = U T U^(- 1)$， 则 $T = U^(- 1) A U$ 且 $T^(*) = U^(- 1) A^(*) U$，因此 $T T^(*) = U^(- 1) A A^(*) U = U^(- 1) A^(*) A U = T^(*) T$。 因此 $T$ 是正规且上三角的， （经过一点推导）这意味着 $T$ 是对角矩阵。 这表明正规矩阵是酉可对角化的。 反之，如果 $A$ 作为 $U D U^(- 1)$ 是酉可对角化的，则 $A A^(*) = U D D^(*) U^(*) = U D^(*) D U^(- 1) = A^(*) A$，因此 $A$ 是正规的。 因此，一个矩阵是正规的当且仅当它是酉可对角化的。 如果 $A$ 不是正规的，它仍然可能通过非酉的 $S$ 进行对角化，例如： $ underbrace(mat(delim: "(", 1, 1; 0, 2), A) = underbrace(mat(delim: "(", 1, 1; 0, 1), S) dot.op underbrace(mat(delim: "(", 1, 0; 0, 2), D) dot.op underbrace(mat(delim: "(", 1, - 1; 0, 1), S^(- 1)) . $ 如果 $A = U D U^(- 1)$，则 $A^(*) = U D^(*) U^(- 1)$，因此 ~$A^(*)$ 的特征值 是 ~$A$ 的特征值的复共轭。

正规矩阵（因而也是酉可对角化矩阵）的一个重要类别是 #emph[埃尔米特] 矩阵（Hermitian）， 即满足 $A = A^(*)$ 的矩阵。注意，上一段的最后一行 意味着埃尔米特矩阵的特征值全为实数。

如果埃尔米特矩阵 ~$A$ 的所有特征值都是非负的（或正的），则称其为 #emph[半正定]（分别对应 #emph[正定]）矩阵。 一个等价的定义是：$A$ 是半正定矩阵（psd）当且仅当存在一个矩阵 $C$ 使得 $A = C^(*) C$（换句话说，存在向量 $c_i$ 使得对于所有 $i \, j$，我们有 $A_(i j) = chevron.l c_i \| c_j chevron.r$）。 一个有用且易于证明的性质是：$A$ 是半正定矩阵当且仅当对于所有半正定矩阵 ~$B$，有 $upright("Tr") \( A B \) gt.eq 0$。 通过定义：当且仅当 $A - B$ 是半正定矩阵时，$A succ.curly.eq B$，我们在所有埃尔米特矩阵的集合上获得了一种偏序关系。 如果所有特征值都是 0 或 1，则称 $A$ 为 #emph[投影]（或 #emph[投影矩阵] 或 #emph[投影算子]）。这等价于要求 $A^2 = A$。

并非所有矩阵都是可对角化的， 例如 $A = mat(delim: "(", 0, 1; 0, 0)$ 就不是。 然而，每个矩阵都有一个 #emph[奇异值分解]（SVD），它几乎和对角化一样有用。 我们将在下面为任意（不一定是方阵）矩阵 ~$A$ 推导这一点。 由于 $A^(*) A$ 是半正定矩阵，我们可以将其写为 $A^(*) A = V D V^(- 1)$， 其中 $V$ 是某些酉矩阵，其列 $v_i$ 是 $A^(*) A$ 的标准正交特征向量，而 $D$ 是具有相应特征值的某个非负对角矩阵。 矩阵 $Sigma = sqrt(D)$ 的元素 $sigma_i$ 被称为 ~$A$ 的 #emph[奇异值]（其中一些可能为零）。 定义向量 $u_i = A v_i \/ sigma_i$。注意，$u_i$ 构成一个正交系统，因为 $u_i^(*) u_j = v_i^(*) \( A^(*) A v_j \) \/ sigma_i sigma_j = v_i^(*) \( sigma_j^2 v_j \) \/ sigma_i sigma_j$，当 $i = j$ 时为 1，当 $i eq.not j$ 时为 0。因此，以这些 $u_i$ 为列的矩阵 $U$ 是酉矩阵。我们有 $U = A V Sigma^(- 1)$，所以我们可以写出 $A = U Sigma V^(- 1)$，这就是 ~$A$ 的奇异值分解。等价地，我们可以写出 $A = sum_i sigma_i u_i v_i^(*)$。 奇异值分解 $A = U Sigma V^(- 1)$ 的这一推导可以很容易地推广到任意 $m times n$ 矩阵 ~$A$；$U$ 将是一个 $m times m$ 阶的酉矩阵，$Sigma$ 将是 $m times n$（如果 $A$ 的秩为 $< m \, n$，则用 0 填充），而 $V$ 将是一个 $n times n$ 阶的酉矩阵。

== 张量积
如果 $A = \( A_(i j) \)$ 是一个 $m times n$ 矩阵，而 $B$ 是一个 $m' times n'$ 矩阵， 那么它们的 #emph[张量] 积（又称 ~#emph[克罗内克] 积，Kronecker product）是 $m m' times n n'$ 矩阵 $ A ⊗ B = mat(delim: "(", A_11 B, dots.h.c, A_(1 n) B; A_21 B, dots.h.c, A_(2 n) B; #none, dots.down, ; A_(m 1) B, dots.h.c, A_(m n) B) . $ 例如： $ mat(delim: "(", 1 / sqrt(2), 1 / sqrt(2); 1 / sqrt(2), - 1 / sqrt(2)) ⊗ mat(delim: "(", 0, 1; - 1, 0) = mat(delim: "(", 0, 1 / sqrt(2), 0, 1 / sqrt(2); - 1 / sqrt(2), 0, - 1 / sqrt(2), 0; 0, 1 / sqrt(2), 0, - 1 / sqrt(2); - 1 / sqrt(2), 0, 1 / sqrt(2), 0) . $ 注意，两个数字（即 $1 times 1$ 矩阵）的张量积本身就是一个数字，而两个列向量的张量积本身就是一个列向量。

张量积的以下性质很容易验证：

- $c \( A ⊗ B \) = \( c A \) ⊗ B = A ⊗ \( c B \)$

- $\( A ⊗ B \)^(*) = A^(*) ⊗ B^(*)$，逆矩阵和转置矩阵也有类似的性质（注意张量因子的顺序没有改变）。

- $A ⊗ \( B + C \) = \( A ⊗ B \) + \( A ⊗ C \)$

- $A ⊗ \( B ⊗ C \) = \( A ⊗ B \) ⊗ C$

- $\( A ⊗ B \) \( C ⊗ D \) = \( A C \) ⊗ \( B D \)$

不同的向量空间也可以通过张量积组合起来。 如果 $V$ 和 $V'$ 分别是维数为 $d$ 和 $d'$ 且基分别为 ${ v_1 \, dots.h \, v_d }$ 和 ${ v'_1 \, dots.h \, v'_(d') }$ 的向量空间， 那么它们的张量积空间是由 ${ v_i ⊗ v'_j divides 1 lt.eq i lt.eq d \, 1 lt.eq j lt.eq d' }$ 张成的 维数为 $d dot.op d'$ 的空间 $W = V ⊗ V'$。 将线性算子 $A$ 作用于 $V$ 且将 $B$ 作用于 $V'$， 对应于将张量积 $A ⊗ B$ 作用于张量积空间 $W$。

== 迹
方阵 #emph[迹] $A$ 是其对角线元素之和：$upright("Tr") \( A \) = sum_i A_(i i)$。 关于 $upright("Tr") \( A \)$ 的一些重要且易于验证的性质如下：

- $upright("Tr") \( A + B \) = upright("Tr") \( A \) + upright("Tr") \( B \)$

- $upright("Tr") \( A B \) = upright("Tr") \( B A \)$，这被称为迹的"循环性质"或"循环性"。 \
  例如，$upright("Tr") \( A v v^(*) \) = v^(*) A v$。

- $upright("Tr") \( A \)$ 是 $A$ 的特征值之和。#footnote[特征值的 #emph[乘积] 是 $A$ 的 #emph[行列式]，但在本讲义中我们很少用到这一点。] \
  （这可以由 Schur 分解及前述结论得出： $upright("Tr") \( A \) = upright("Tr") \( U T U^(- 1) \) = upright("Tr") \( U^(- 1) U T \) = upright("Tr") \( T \) = sum_i lambda_i$）

- $upright("Tr") \( A ⊗ B \) = upright("Tr") \( A \) upright("Tr") \( B \)$

== 秩
矩阵 $A$（在域 $bb(F)$ 上）的 #emph[秩] 是 $A$ 的行向量构成的最大线性无关组的大小（线性无关性是在 $bb(F)$ 上定义的）。 除非另有说明，我们默认 $bb(F)$ 为复数域。 如果矩阵的秩等于其维度，我们称 $A$ 具有 #emph[满秩]。 以下性质均易于证明：

- $upright("rank") \( A \) = upright("rank") \( A^(*) \)$

- $upright("rank") \( A \)$ 等于 $A$ 的非零奇异值的个数 （计入重数）

- $upright("rank") \( A + B \) lt.eq upright("rank") \( A \) + upright("rank") \( B \)$

- $upright("rank") \( A B \) lt.eq min { upright("rank") \( A \) \, upright("rank") \( B \) }$

- $upright("rank") \( A ⊗ B \) = upright("rank") \( A \) dot.op upright("rank") \( B \)$

- $A$ 可逆当且仅当 $A$ 满秩

== Pauli 矩阵
四个 #emph[Pauli 矩阵] 为： $ I = mat(delim: "(", 1, 0; 0, 1) \, med X = mat(delim: "(", 0, 1; 1, 0) \, med Y = mat(delim: "(", 0, - i; i, 0) \, "与" Z = mat(delim: "(", 1, 0; 0, - 1) . $ 注意，每个 Pauli 矩阵~$P$ 既是酉矩阵又是 Hermitian 矩阵，因此是自逆的：$P^(- 1) = P$。这意味着它们的特征值在 ${ - 1 \, 1 }$ 中。 不同的非单位 Pauli 矩阵反交换：如果 $P \, Q in { X \, Y \, Z }$ 不同，则 $P Q = - Q P$。注意 $Y = i X Z$。此外，两个不同 Pauli 矩阵的乘积迹为 0。

在 $d times d$ 矩阵空间上定义 #emph[Hilbert-Schmidt] 内积为 $chevron.l A \, B chevron.r = 1 / d upright("Tr") \( A^(*) B \)$。关于此内积（对于 $d = 2$），这四个 Pauli 矩阵构成一个正交归一集。这意味着每个复 $2 times 2$ 矩阵 $A$ 都可以写成 Pauli 矩阵的线性组合： $ A = alpha_0 I + alpha_1 X + alpha_2 Y + alpha_3 Z \, $ 其中系数 $alpha_i$ 为复数。如果 $A$ 是 Hermitian 矩阵，则这些系数将为实数。

我们也可以考虑 $n$-量子比特 的 #emph[Pauli 矩阵]，它们是上述 $2 times 2$ Pauli 矩阵的 $n$ 重张量积。例如 $X ⊗ Z ⊗ I ⊗ Y ⊗ Z$ 是一个 5-量子比特 Pauli 矩阵。共有 $4^n$ 个 $n$-量子比特 Pauli 矩阵，因为对于 $n$ 个张量因子中的每一个，我们都有 4 种可能性，并且这些 $4^n$ 个矩阵关于 ~Hilbert-Schmidt 内积构成一个正交归一集。相应地，每个 $2^n times 2^n$ 矩阵~$A$ 都可以唯一地写成 $4^n$ 个 $n$-量子比特 Pauli 矩阵的线性组合。同样，如果 $A$ 是 Hermitian 矩阵，则 $4^n$ 系数将为实数。

== Dirac 符号
物理学家常使用 #emph[Dirac 符号] 来书写线性代数，我们在表示量子态时也将遵循这一习惯。 在这种符号中，我们写作 $\| v chevron.r = v$ 和 $chevron.l v \| = v^(*)$。 前者称为 #emph[右矢 (ket)]，后者称为 #emph[左矢 (bra)]。 关于此符号的几点说明：

- $chevron.l v \| w chevron.r = chevron.l v \| \| w chevron.r$：内积是左矢-右矢（“括号”）积。

- 如果矩阵 $A$ 可酉对角化，则 $A = sum_i lambda_i \| v_i chevron.r chevron.l v_i \|$，其中 ${ v_i }$ 为一组正交归一的特征向量。

- $\| v chevron.r chevron.l v \| ⊗ \| w chevron.r chevron.l w \| = \( \| v chevron.r ⊗ \| w chevron.r \) \( chevron.l v \| ⊗ chevron.l w \| \)$，后者常简写为 $\| v chevron.r ⊗ \| w chevron.r chevron.l v \| ⊗ chevron.l w \|$。通过省略张量积符号进一步简化后者会导致危险的歧义，尽管有时仍可根据上下文明确含义。

- $\( U \| v chevron.r \)^(*) = chevron.l v \| U^(*)$ 和 $\( \| u chevron.r ⊗ \| v chevron.r \)^(*) = chevron.l u \| ⊗ chevron.l v \|$（张量因子的顺序不会改变）。

- 不要将右矢写在其他右矢或左矢内部：符号 $chevron.l u \| \( alpha \| v chevron.r + beta \| w chevron.r \) chevron.r$ 实际上没有意义。
