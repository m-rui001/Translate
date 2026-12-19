#import "../template.typ": *
#import "../figures.typ": *

= 傅里叶变换
== 经典离散傅里叶变换
傅里叶变换在经典计算的许多领域中都有着各种不同的版本，从信号处理到数据压缩，再到计算复杂性理论，应用十分广泛。

就我们的目的而言，傅里叶变换将是一个 $N times N$ 酉矩阵，其所有元素的模长相等。 对于 $N = 2$，它就是我们熟悉的 Hadamard 变换： $ F_2 = H = 1 / sqrt(2) mat(delim: "(", 1, 1; 1, - 1) . $ 在 3 维空间中用实数做类似的事情是不可能的：我们无法在 ${ + 1 \, - 1 }^3$ 中给出三个正交向量。然而，使用 #emph[复数] 允许我们为任何 $N$ 定义傅里叶变换。 令 $omega_N = e^(2 pi i \/ N)$ 为 $N$ 次本原单位根（"单位根"意味着 $omega_N^k = 1$ 对于某个整数 $k$ 成立，在本例中为 $k = N$）。 矩阵的行由 $j in { 0 \, dots.h \, N - 1 }$ 索引，列由 $k in { 0 \, dots.h \, N - 1 }$ 索引。 定义矩阵 $F_N$ 的 $\( j \, k \)$ 项为 $1 / sqrt(N) omega_N^(j k)$，其中指数 $j k$ 是两个整数的常规乘积： $ F_N = 1 / sqrt(N) mat(delim: "(", #none, dots.v, ; dots.h.c, omega_N^(j k), dots.h.c; #none, dots.v, ) $ 这个 $F_N$ 是一个酉矩阵，因为每一列的范数为 1，且任意两个不同的列（例如由 $k$ 和 $k'$ 索引的列）都是正交的： $ sum_(j = 0)^(N - 1) 1 / sqrt(N) \( omega_N^(j k) \)^(*) 1 / sqrt(N) omega_N^(j k') = 1 / N sum_(j = 0)^(N - 1) omega_N^(j \( k' - k \)) = cases(delim: "{", 1 & "若" k = k', 0 & "否则") $ 这里使用了来自 附录 B.1 的几何级数求和公式。

由于 $F_N$ 是酉矩阵且是对称的， 其逆矩阵 $F_N^(- 1) = F_N^(*)$ 与 $F_N$ 的区别仅在于矩阵项指数中的符号相反。 对于向量 $v in bb(R)^N$，向量 $hat(v) = F_N v$ 被称为 $v$ 的傅里叶变换。 #footnote[人们通常看到的是 #emph[函数] 的傅里叶变换，而不是向量的傅里叶变换，但在有限域上，这仅仅是符号上的变体：向量 $v in bb(R)^N$ 也可以看作是由 $v \( i \) = v_i$ 定义的函数 $v : { 0 \, dots.h \, N - 1 } arrow.r bb(R)$。此外，有时"傅里叶变换"一词也被用于指代我们所称的逆傅里叶变换。] 其各项由 $hat(v)_j = 1 / sqrt(N) sum_(k = 0)^(N - 1) omega_N^(j k) v_k$ 给出。

== 快速傅里叶变换
计算 $v in bb(R)^N$ 的傅里叶变换 $hat(v) = F_N v$ 的朴素方法是直接进行矩阵-向量乘法来计算 $hat(v)$ 的所有项。 这对于每一项需要 $O \( N \)$ 步（加法和乘法），计算整个向量 $hat(v)$ 则需要 $O \( N^2 \)$ 步。 然而，有一种更有效的计算 $hat(v)$ 的方法。 该算法被称为 #emph[快速傅里叶变换]（FFT，由 Cooley 和 Tukey 在 1965 年提出 \[98\]），仅需 $O \( N log N \)$ 步。 当 $N$ 较大时，二次方 $N^2$ 步与近线性 $N log N$ 步之间的差异在实践中极其重要，这也是傅里叶变换在实际中被广泛应用的主要原因。

我们假设 $N = 2^n$，这通常是可以接受的，因为我们可以通过在向量中补零使其维度变为 2 的幂次 （但类似的 FFT 也可以直接用于大多数非 2 的幂次的 $N$）。 FFT 的关键在于将 $hat(v)$ 的各项重写如下：

#eqblock("(4.1)", $ hat(v)_j &= 1 / sqrt(N) sum_(k = 0)^(N - 1) omega_N^(j k) v_k = 1 / sqrt(N) (sum_(k "为偶数") omega_N^(j k) v_k + omega_N^j sum_(k "为奇数") omega_N^(j \( k - 1 \)) v_k)\ &= 1 / sqrt(2) (1 / sqrt(N \/ 2) sum_(k "为偶数") omega_(N \/ 2)^(j k \/ 2) v_k + omega_N^j 1 / sqrt(N \/ 2) sum_(k "为奇数") omega_(N \/ 2)^(j \( k - 1 \) \/ 2) v_k) $)

注意，我们已经用两个 $N \/ 2$ 维的傅里叶变换重写了 $N$ 维傅里叶变换 $hat(v)$ 的各项， 一个是关于 $v$ 的偶数项，另一个是关于 $v$ 的奇数项。

这提示了一种计算 $hat(v)$ 的递归过程： 首先分别计算 $v$ 偶数项构成的 $N \/ 2$ 维向量的傅里叶变换 $hat(v_("偶"))$，以及奇数项构成的 $N \/ 2$ 维向量的傅里叶变换 $hat(v_("奇"))$，然后计算 $N$ 项 $ hat(v)_j = 1 / sqrt(2) \( hat(v_("偶"))_j + omega_N^j hat(v_("奇"))_j \) . $ 严格来说，这定义并不明确，因为 $hat(v_("偶"))$ 和 $hat(v_("奇"))$ 只是 $N \/ 2$ 维向量，而 $hat(v)$ 是 $N$ 维的。 然而，请注意，如果我们在 $j$ 上加上 $N \/ 2$，$omega_(N \/ 2)^(j k \/ 2)$（对于偶数 $k$）和 $omega_(N \/ 2)^(j \( k - 1 \) \/ 2)$（对于奇数 $k$）不会改变。因此，我们可以简单地将两个相同的副本 $hat(v_("偶"))$ 堆叠在一起得到一个 $N$ 维向量（即定义 $hat(v_("偶"))_(j + N \/ 2) = hat(v_("偶"))_j$），对于 $hat(v_("奇"))$ 同理，这样一切就按照 式 (4.1) 给出的 $N$ 项的定义运作了。

以这种方式实现 $F_N$ 所需的时间 $T \( N \)$ 可以递归地写为 $T \( N \) = 2 T \( N \/ 2 \) + O \( N \)$， 因为我们需要计算两个 $N \/ 2$ 维的傅里叶变换，并进行 $O \( N \)$ 次额外运算来计算 $hat(v)$。 正如所承诺的那样，该递归最终的时间复杂度为 $T \( N \) = O \( N log N \)$。 同样，我们也有一个同样高效的 #emph[逆]傅里叶变换 $F_N^(- 1) = F_N^(*)$ 算法， 其各项由 $1 / sqrt(N) omega_N^(- j k)$ 给出。

== 应用：两个多项式的乘法
假设给定两个实值多项式 $p$ 和 $q$，每个多项式的次数至多为 $d$： $ p \( x \) = sum_(j = 0)^d a_j x^j "与" q \( x \) = sum_(k = 0)^d b_k x^k $ 我们想要计算这两个多项式的乘积，即 $ \( p dot.op q \) \( x \) = (sum_(j = 0)^d a_j x^j) (sum_(k = 0)^d b_k x^k) = sum_(ell = 0)^(2 d) \( underbrace(sum_(j = 0)^(2 d) a_j b_(ell - j), c_ell) \) x^ell \, $ 其中我们隐式地设定 $a_j = b_j = 0$，当 $j > ell$ 时，$j > d$ 和 $b_(ell - j) = 0$。 显然，每个系数 $c_ell$ 本身需要 $O \( d \)$ 步（加法和乘法）来计算，这暗示了一个计算 $p dot.op q$ 系数的算法需要 $O \( d^2 \)$ 步。然而，使用快速傅里叶变换，我们可以按如下方式在 $O \( d log d \)$ 步内完成。

两个向量 $a \, b in bb(R)^N$ 的 #emph[卷积] 是一个向量 $a * b in bb(R)^N$，其 $ell$ 项定义为 $\( a * b \)_ell = 1 / sqrt(N) sum_(j = 0)^(N - 1) a_j b_(ell - j " 模 " N)$。 令 $N$ 为 $2 d + 1$（$p dot.op q$ 的非零系数个数），向上取整到最接近的 2 的幂次。 通过补零，使上述 $\( d + 1 \)$ 维的系数向量 $a$ 和 $b$ 变为 $N$ 维。 那么多项式 $p dot.op q$ 的系数与卷积的各项成正比： $c_ell = sqrt(N) \( a * b \)_ell$。 很容易证明（习题 4.2）$a$ 和 $b$ 卷积的傅里叶系数等于 $a$ 和 $b$ 傅里叶系数的乘积： 对于每一个 $ell in { 0 \, dots.h \, N - 1 }$，我们有 $(accent(a * b, ̂))_ell = hat(a)_ell dot.op hat(b)_ell$。 这直接提示了一种计算系数向量 $c_ell$ 的算法：对 $a$ 和 $b$ 应用 FFT 得到 $hat(a)$ 和 $hat(b)$，将这两个向量逐项相乘得到 $accent(a * b, ̂)$，应用逆 FFT 得到 $a * b$，最后将 $a * b$ 与 $sqrt(N)$ 相乘得到 $p dot.op q$ 的系数向量 $c$。由于 FFT 及其逆变换需要 $O \( N log N \)$ 步，而两个 $N$ 维向量的逐点乘法需要 $O \( N \)$ 步，因此该算法总共需要 $O \( N log N \) = O \( d log d \)$ 步。

请注意，如果两个数字 $a_d dots.h.c a_1 a_0$ 和 $b_d dots.h.c b_1 b_0$ 以十进制表示给出，那么我们可以将它们的数字分别解释为单变量 $d$ 次多项式 $p$ 和 $q$ 的系数： $p \( x \) = sum_(j = 0)^d a_j x^j$ 和 $q \( x \) = sum_(k = 0)^d b_k x^k$。 这两个数字现在将是 $p \( 10 \)$ 和 $q \( 10 \)$。 它们的乘积就是乘积多项式 $p dot.op q$ 在点 $x = 10$ 处的求值。 这表明我们可以使用上述过程（用于多项式的快速乘法）在 $O \( d log d \)$ 步内实现两个数字的相乘， 这将比小学学习的标准 $O \( d^2 \)$ 乘法算法快得多。 然而，在这种情况下我们必须小心，因为上述算法的步骤本身就是数字之间的乘法，如果我们的目标是实现数字间的乘法，我们就不能再以单位成本来计算这些步骤了！ 尽管如此，事实证明，仔细实现这一思想可以实现在 $O \( d log d log log d \)$ 次基本运算内将两个 $d$ 位的数字相乘。这就是所谓的 Schönhage-Strassen 算法 \[231\]（由 Fürer \[121\] 以及 Harvey 和 van der Hoeven \[142\] 进一步略微改进，他们将其优化到了 $O \( d log d \)$ 次基本运算），它是 Shor 算法的组成部分之一（第 5 章）。我们将跳过细节。

== 量子傅里叶变换
由于 $F_N$ 是一个 $N times N$ 酉矩阵，我们可以将其解释为一种量子操作， 将一个 $N$ 维的振幅向量映射为另一个 $N$ 维的振幅向量。 这被称为量子傅里叶变换（QFT）。 在 $N = 2^n$ 的情况下（这是我们唯一关心的情形），这将是一个 $n$ 量子比特的酉变换。 请仔细注意，这种量子操作与经典傅里叶变换的作用不同： 在经典情况下，我们给定一个向量 $v$（可以说写在纸上），我们计算出向量 $hat(v) = F_N v$，并将结果也写在纸上。 在量子情况下，我们处理的是 #emph[量子态]；它们是振幅向量，但我们并没有把它们写在任何地方------它们仅作为叠加态中的振幅存在。 我们将在下面看到，QFT 可以通过使用 $O \( n^2 \)$ 个基本门组成的量子电路来实现。 这比 FFT（需要 $O \( N log N \) = O \( 2^n n \)$ 步）还要快得多， 但它实现的目标不同：计算 QFT 不会给我们写在纸上的傅里叶变换各项，而只是将其作为结果状态的振幅。

== 高效量子电路
在这里，我们将描述用于 $n$ 量子比特 QFT 的高效电路。 我们允许使用的基本门是 Hadamard 门和受控 $R_s$ 门，其中 $ R_s = mat(delim: "(", 1, 0; 0, e^(2 pi i \/ 2^s)) . $ 注意 $R_1 = Z = mat(delim: "(", 1, 0; 0, - 1)$，$R_2 = mat(delim: "(", 1, 0; 0, i)$。 对于较大的 $s$，$e^(2 pi i \/ 2^s)$ 接近 1，因此 $R_s$ 门接近恒等门 $I$。为简单起见，我们将把每个 $R_s$ 视为一个基本门，而不是用某种有限门集来构建它们。

由于 QFT 是线性的，如果我们的电路能正确地作用于所有 $n$ 量子比特的基态 $\| k chevron.r$，即它应该映射 $ \| k chevron.r mapsto F_N \| k chevron.r = 1 / sqrt(N) sum_(j = 0)^(N - 1) omega_N^(j k) \| j chevron.r . $ 实现这一点的关键在于重写 $F_N \| k chevron.r$，结果证明它是一个 #emph[积态] （因此 $F_N$ 在作用于基态 $\| k chevron.r$ 时不会引入纠缠），如下所示。 令 $\| k chevron.r = \| k_1 dots.h k_n chevron.r$，$k_1$ 为最高有效位。 注意对于整数 $j = j_1 dots.h j_n$，我们可以写出 $j \/ 2^n = sum_(ell = 1)^n j_ell 2^(- ell)$。 例如，二进制 $0.101$ 是 $1 dot.op 2^(- 1) + 0 dot.op 2^(- 2) + 1 dot.op 2^(- 3) = 5 \/ 8$。 我们有以下一系列等式（通过从最后一个公式反推可能最容易验证）： $ F_N \| k chevron.r & = & 1 / sqrt(N) sum_(j = 0)^(N - 1) e^(2 pi i j k \/ 2^n) \| j chevron.r\
 & = & 1 / sqrt(2^n) sum_(j in { 0 \, 1 }^n) e^(2 pi i \( sum_(ell = 1)^n j_ell 2^(- ell) \) k) \| j_1 dots.h j_n chevron.r\
 & = & 1 / sqrt(2^n) sum_(j in { 0 \, 1 }^n) product_(ell = 1)^n e^(2 pi i j_ell k \/ 2^ell) \| j_1 dots.h j_n chevron.r\
 & = & ⊗_(ell = 1)^n 1 / sqrt(2) (\| 0 chevron.r + e^(2 pi i k \/ 2^ell) \| 1 chevron.r) . $ 注意 $e^(2 pi i k \/ 2^ell) = e^(2 pi i thin k_1 dots.h k_(n - ell) . k_(n - ell + 1) dots.h k_n) = e^(2 pi i thin 0 . k_(n - ell + 1) dots.h k_n)$：$k$ 的 $n - ell$ 个最高有效位对此值没有影响，因为如果 $m$ 是整数，则 $e^(2 pi i m) = 1$。

作为一个例子，对于 $n = 2$，我们有 2 量子比特的积态 $ F_4 \| k_1 k_2 chevron.r = 1 / sqrt(2) \( \| 0 chevron.r + e^(2 pi i 0 . k_2) \| 1 chevron.r \) ⊗ 1 / sqrt(2) \( \| 0 chevron.r + e^(2 pi i 0 . k_1 k_2) \| 1 chevron.r \) . $ 对于 $n = 3$，我们有 3 量子比特的积态 $ F_8 \| k_1 k_2 k_3 chevron.r = 1 / sqrt(2) \( \| 0 chevron.r + e^(2 pi i 0 . k_3) \| 1 chevron.r \) ⊗ 1 / sqrt(2) \( \| 0 chevron.r + e^(2 pi i 0 . k_2 k_3) \| 1 chevron.r \) ⊗ 1 / sqrt(2) \( \| 0 chevron.r + e^(2 pi i 0 . k_1 k_2 k_3) \| 1 chevron.r \) . $ 这些例子暗示了电路应该是什么样子。 为了准备所需状态 $F_8 \| k_1 k_2 k_3 chevron.r$ 的第一个量子比特，我们可以简单地对 $\| k_3 chevron.r$ 应用 Hadamard 门， 得到状态 $1 / sqrt(2) \( \| 0 chevron.r + \( - 1 \)^(k_3) \| 1 chevron.r \)$ 并观察到 $\( - 1 \)^(k_3) = e^(2 pi i 0 . k_3)$。 为了准备所需状态的第二个量子比特，对 $\| k_2 chevron.r$ 应用 Hadamard 门， 得到 $1 / sqrt(2) \( \| 0 chevron.r + e^(2 pi i 0 . k_2) \| 1 chevron.r \)$， 然后以 $k_3$ 为条件（在对 $\| k_3 chevron.r$ 应用 Hadamard 门 #emph[之前]）应用 $R_2$。 这会将 $\| 1 chevron.r$ 乘以一个相位 $e^(2 pi i 0.0 k_3)$，从而产生 正确的量子比特 $1 / sqrt(2) \( \| 0 chevron.r + e^(2 pi i 0 . k_2 k_3) \| 1 chevron.r \)$。 最后，为了准备所需状态的第三个量子比特，我们对 $\| k_1 chevron.r$ 应用 Hadamard 门， 以 $k_2$ 为条件应用 $R_2$，并以 $k_3$ 为条件应用 $R_3$。 这产生了正确的量子比特 $1 / sqrt(2) \( \| 0 chevron.r + e^(2 pi i 0 . k_1 k_2 k_3) \| 1 chevron.r \)$。 我们现在已经生成了所需状态 $F_8 \| k_1 k_2 k_3 chevron.r$ 的所有三个量子比特， #emph[但顺序是错误的]：第一个量子比特应该是第三个，反之亦然。所以最后一步只是交换量子比特 1 和 3。 图 4.1 展示了 $n = 3$ 情况下的电路。 这里黑圆圈表示每个受控 $R_s$ 操作的控制量子比特，电路末端的操作交换了量子比特 1 和 3。 一般情况的工作原理类似：从 $ell = 1$ 开始， 我们对 $\| k_ell chevron.r$ 应用 Hadamard 门，然后以后续位 $k_(ell + 1) dots.h k_n$ 的值为条件，"旋转进入"所需的额外相位。 末端的一些交换门随后将量子比特置于正确的顺序（回想一下，我们可以通过练习 2.3 用 3 个 CNOT 门实现交换）。

#figblock("4.1", [三量子比特量子傅里叶变换（QFT）的电路], fig-qft3(), width: 80%)

由于电路涉及 $n$ 个量子比特，且每个量子比特最多应用 $n$ 个门，因此整个电路最多使用 $n^2$ 个门。 事实上，其中许多门是 $s gt.double log n$ 的相位门 $R_s$，它们非常接近恒等变换，因此无论如何都不会产生太大影响。正如 Coppersmith \[99\] 所观察到的，我们实际上可以从电路中省略这些门，每个量子比特仅保留 $O \( log n \)$ 个门，总共 $O \( n log n \)$ 个门。 直观上，这些省略造成的总误差将很小（习题 4.4 要求你对此进行精确化）。 最后，请注意，通过反转电路（即反转门的顺序并对每个门 $U$ 取伴随 $U^(*)$），我们获得了用于逆傅里叶变换 $F_N^(- 1) = F_N^(*)$ 的同样高效的电路。

== 应用：相位估计
QFT 的一个重要应用是 #emph[相位估计]。该方法最初由 Kitaev~\[164\] 提出，随后由 Cleve 等人~\[96\] 将其置于更广泛的背景下，如今它已成为许多量子算法中非常通用的子程序。

假设我们可以应用一个酉变换 $U$，并且已知 $U$ 的一个特征向量 $\| psi chevron.r$，其对应的未知特征值为 $lambda$（即 $U \| psi chevron.r = lambda \| psi chevron.r$），我们希望计算或至少近似得到这个~$lambda$。由于 $U$ 是酉变换，$lambda$ 的模必然为 1，因此我们可以将其写为 $lambda = e^(2 pi i phi.alt)$，其中 $phi.alt in \[ 0 \, 1 \)$ 为某个实数。 以下是相位估计的算法，如图 4.1 所示：

+ 从 $\| 0^n chevron.r \| psi chevron.r$ 开始。

+ 对于 $N = 2^n$，对前 $n$ 个量子比特应用 $F_N$ 以得到 $1 / sqrt(2^n) sum_(j = 0)^(N - 1) \| j chevron.r \| psi chevron.r$； \
  事实上，$H^(⊗ n) ⊗ I$ 会产生相同的效果。

+ 应用映射 $\| j chevron.r \| psi chevron.r mapsto \| j chevron.r U^j \| psi chevron.r = e^(2 pi i phi.alt j) \| j chevron.r \| psi chevron.r$。 换句话说，对第二个寄存器应用~$U$，重复次数由第一个寄存器决定。我们可以将其拆解为若干次 $U$ 的 2 的幂次的受控应用：以 $j$ 的最高有效位为控制位，应用 $U^(2^(n - 1))$；以 $j$ 的次高有效位为控制位，应用 $U^(2^(n - 2))$，依此类推。

+ 对前 $n$ 个量子比特应用逆傅里叶变换 $F_N^(- 1)$ 并测量结果。

#figblock("4.2", [用 $n$ 位精度估计 $U$ 的特征态 $\| psi chevron.r$ 的特征值相位], fig-phase-estimation(), width: 92%)

总共进行了 $1 + 2 + dots.h.c + 2^(n - 1) = 2^n - 1$ 次 $U$ 的受控应用。 其实际成本取决于具体的应用。 注意，在步骤 3 之后，前 $n$ 个量子比特处于状态 $1 / sqrt(N) sum_(j = 0)^(N - 1) e^(2 pi i phi.alt j) \| j chevron.r = F_N \| 2^n phi.alt chevron.r$。因此，在 $phi.alt$ 可以用 $n$ 位精确表示的特殊情况下，逆傅里叶变换将以概率 1 给出 $\| 2^n phi.alt chevron.r = \| phi.alt_1 dots.h phi.alt_n chevron.r$！

在 $phi.alt$ 不能#emph[不]能用 $n$ 位精度精确表示的一般情况下，可以证明该过程仍然（以高概率）输出一个对 $phi.alt$ 的良好的 $n$ 位近似值，且加性误差为 $O \( 2^(- n) \)$；我们省略证明这一点的相当直接的计算。相应地，如果我们希望在加性误差 $plus.minus epsilon$ 以内计算 $phi.alt$ 的估计值，那么我们可以使用 $n = ceil.l log \( 1 \/ epsilon \) ceil.r$ 位的精度来运行相位估计。 其主要成本是相位估计电路中 $U$ 的应用次数，即 $lt.eq 2^n = O \( 1 \/ epsilon \)$。

#heading(level: 2, numbering: none)[习题]
#exercise-item("4.1", [

对于 $omega = e^(2 pi i \/ 3)$ 和 $F_3 = 1 / sqrt(3) mat(delim: "(", 1, 1, 1; 1, omega, omega^2; 1, omega^2, omega)$，计算 $F_3 vec(0, 1, 0)$ 和 $F_3 vec(1, omega^2, omega)$。

])

#exercise-item("4.2", [

证明向量 $a$ 和 $b$ 卷积的傅里叶系数等于 $a$ 和 $b$ 傅里叶系数的乘积。换句话说，证明对于每一个 $a \, b in bb(R)^N$ 和每一个 $ell in { 0 \, dots.h \, N - 1 }$，我们都有 $(accent(a * b, ̂))_ell = hat(a)_ell dot.op hat(b)_ell$。此处傅里叶变换 $hat(a)$ 定义为向量 $F_N a$，且卷积向量 $a * b$ 的第 $j$ 个分量为 $\( a * b \)_j = 1 / sqrt(N) sum_(k = 0)^(N - 1) a_k b_(\( j - k \) " 模 " N)$。

])

#exercise-item("4.3", [

\(H) 定义在同一集合上的两个概率分布 $P$ 和 $Q$ 之间的 #emph[总变差距离] 为 $d_(T V D) \( P \, Q \) = 1 / 2 sum_i lr(|P \( i \) - Q \( i \)|)$。定义该距离的另一种等价方式是： $d_(T V D) \( P \, Q \)$ 是在所有事件~$E$ 上，$\| P \( E \) - Q \( E \) \|$ 的最大值。因此，当且仅当所有事件在 $P$ 和 $Q$ 下的概率大致相同时，$d_(T V D) \( P \, Q \)$ 才较小。

两个状态 $\| phi.alt chevron.r = sum_i alpha_i \| i chevron.r$ 和 $\| psi chevron.r = sum_i beta_i \| i chevron.r$ 之间的 #emph[欧几里得距离] 定义为 $∥\| phi.alt chevron.r - \| psi chevron.r∥ = sqrt(sum_i \| alpha_i - beta_i \|^2)$。 假设这两个状态是（为简化起见）具有实振幅的单位向量。 假设欧几里得距离很小： $∥\| phi.alt chevron.r - \| psi chevron.r∥ = epsilon.alt$。 如果我们以计算基测量 $\| phi.alt chevron.r$，则结果的概率分布由 $\| alpha_i \|^2$ 给出；如果我们测量 $\| psi chevron.r$，则概率为 $\| beta_i \|^2$。证明这些分布是接近的：总变差距离 $1 / 2 sum_i lr(|alpha_i^2 - beta_i^2|)$ 为 $lt.eq epsilon.alt$。

])

#exercise-item("4.4", [

\(H) 矩阵~$A$ 的 #emph[算子范数] 定义为 $∥A∥ = max_(v : ∥v∥ = 1) ∥A v∥$。 \
一个等价的定义是 $∥A∥$ 是~$A$ 的最大奇异值（参见 附录 A.5）。 \
两个矩阵 $A$ 和 $B$ 之间的 #emph[距离] 定义为 $∥A - B∥$。

+ $2 times 2$ 单位矩阵与相位门 $mat(delim: "(", 1, 0; 0, e^(i phi.alt))$ 之间的距离是多少？

+ $4 times 4$ 单位矩阵与 (a) 中相位门的 #emph[受控]版本之间的距离是多少？

+ $2^n times 2^n$ 单位矩阵 $I_(2^n)$ 与 (b) 中受控相位门张量积 $I_(2^(n - 2))$ 之间的距离是多少？

+ 假设我们有一个 $n$ 量子比特酉变换的乘积 $U = U_T U_(T - 1) dots.h.c U_1$（例如，每个 $U_i$ 可以是作用在少数量子比特上的基本门，与其他量子比特张量积单位矩阵）。假设我们从该序列中删除了第 $j$ 个门： $U' = U_T U_(T - 1) dots.h.c U_(j + 1) U_(j - 1) dots.h.c U_1$。证明 $∥U' - U∥ = ∥I - U_j∥$。

+ 现在我们还删除了第 $k$ 个酉变换： $U'' = U_T U_(T - 1) dots.h.c U_(j + 1) U_(j - 1) dots.h.c dots.h.c U_(k + 1) U_(k - 1) dots.h.c U_1$。 证明 $∥U'' - U∥ lt.eq ∥I - U_j∥ + ∥I - U_k∥$。

+ 给出一个包含 $O \( n log n \)$ 个基本门的量子电路，其与傅里叶变换 $F_(2^n)$ 的距离小于 $1 \/ n$。

注：上述练习展示了一个重要事实，即如果我们有一个包含各种部分（"子程序"）的量子电路 $C$，那么一个以较小的算子范数误差而非完美实现这些子程序的电路 $tilde(C)$ 仍然能很好地工作：如果 $∥C - tilde(C)∥$ 很小，那么（根据算子范数的定义）对于所有初始状态 $\| phi.alt chevron.r$，状态 $C \| phi.alt chevron.r$ 和 $tilde(C) \| phi.alt chevron.r$ 在欧几里得距离上是接近的。根据 习题 4.3，最终输出分布也是接近的（在总变差距离意义下）。

])

#exercise-item("4.5", [

假设 $a in bb(R)^N$ 是一个（由 $ell = 0 \, dots.h \, N - 1$ 索引的）向量，它在以下意义上是 $r$-周期的： 存在一个整数 $r$，使得当 $ell$ 是 $r$ 的整数倍时 $a_ell = 1$，否则 $a_ell = 0$。 计算该向量的傅里叶变换 $F_N thin a$，即写出向量 $F_N a$ 各分量的公式。 假设 $r$ 整除 $N$，写出该分量公式的一个简单闭式。向量 $F_N thin a$ 中哪些分量是非零的，其模是多少？

])

#exercise-item("4.6", [

+ 平方傅里叶变换 $F_N^2$ 被证明可以将计算基状态映射为计算基状态。描述该映射，即确定对于每个 $k in { 0 \, 1 }^n$，基状态 $\| k chevron.r$ 被映射到哪个基状态。

+ 证明 $F_N^4 = I$。关于 $F_N$ 的特征值，你能得出什么结论？

])
