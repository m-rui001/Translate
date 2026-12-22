#import "../template.typ": *

#chapter-head("2", "单纯集", "Simplicial Sets")

单纯集是研究拓扑空间同伦理论的一种非常便利的工具。本章介绍单纯集理论。我们假定读者对范畴论语言有基本了解，但不要求事先具备单纯集知识。我们将给出基本定义与构造，包括单纯集的几何实现、范畴的神经，以及用洗牌（shuffle）描述两个单纯集的乘积。单纯集范畴是预层范畴的一个例子，我们也会借机讨论 Kan 扩张以及若干其他预层构造，它们将在本书后面再次用到。本章最后给出其他类型单纯对象（如双单纯集与单纯操作子）的例子。本章材料相当经典，前面引言中提到的著作有各种不同而各有优点的阐述。我们取材与叙述方式的主要动机，是为下一章把理论推广到树状集奠定基础。

#sec("2.1　单形范畴 Δ")

本节回顾有限线性序范畴 Δ 的定义，它位于单纯集理论的基础。事实上，这个范畴有两种等价定义：骨架的与非骨架的。骨架范畴 Δ 的对象是自然数，记作 $[n]$（$n >= 0$），视为线性序
$ [n] = {0 <= 1 <= 2 <= dots.c <= n} $
或等价地视为自由范畴
$ [n] = (0 -> 1 -> 2 -> dots.c -> n). $
Δ 中的态射 $alpha : [n] -> [m]$ 是非减函数；从第二种视角看，就是函子 $[n] -> [m]$。

有时考虑 Δ 的较大版本会更方便：其对象是有限非空线性序集，态射是它们之间的非减函数。两种版本之间的差别无关紧要，但为记号方便，我们通常坚持使用上述骨架版本。

Δ 中有一些态射我们引入额外记号。首先，对每个 $0 <= i <= n$，有单射单调函数
$ delta_i : [n-1] -> [n], $
它跳过值 $i$。其次，对每个 $0 <= j <= n-1$，有满射函数
$ sigma_j : [n] -> [n-1], $
它两次取到值 $j$，其余值各取一次；换言之，$sigma_j(k) = k$（$k <= j$），而 $sigma_j(k) = k-1$（$k > j$）。这些态射分别称为初等面映射与初等退化映射。

注意任何单射 $[m] -> [n]$ 都可以写成初等面映射的复合（尽管未必唯一）；任何满射都可以分解为初等退化映射的复合。由于任何态射 $[m] -> [n]$ 都可以分解为满射 $[m] -> [k]$ 后接单射 $[k] -> [n]$，这表明初等面与初等退化生成 Δ 的全部态射。容易看出这些生成映射所满足的关系。例如，若 $0 <= i < j <= n$，则复合
$ [n-2] ->^(delta_i) [n-1] ->^(delta_j) [n] $
是像中跳过 $i$ 与 $j$ 的单射，复合
$ [n-2] ->^(delta_(j-1)) [n-1] ->^(delta_i) [n] $
也如此。换言之，有关系
$ delta_j delta_i = delta_i delta_(j-1) quad (i < j). $
其他关系如下：
$ sigma_i sigma_j = sigma_(j-1) sigma_i quad (i < j), $
$ sigma_i delta_j = cases(
  delta_(j-1) sigma_i & "若" i < j - 1,
  "id" & "若" i = j - 1 " 或 " i = j,
  delta_j sigma_(i-1) & "若" i > j.
) $
这些关系称为余单纯恒等式。因此，从 Δ 到任意其他范畴 $cal(C)$ 的函子 $F$ 可以由所有 $n >= 0$ 的值 $F([n])$ 以及对应于初等面与初等退化的映射 $F(delta_i)$、$F(sigma_j)$ 给出，只要这些映射满足余单纯恒等式。

范畴 Δ 的极限与余极限很少，但有一些值得指出。设包含 $f : [k] -> [n]$ 与 $g : [k] -> [m]$，其中 $f$ 是“初始段”、$g$ 是“终端段”，即满足
$ f(i) = i quad "与" quad g(i) = i + m - k. $
则推出方形
$ [k] -> [n], quad [k] -> [m], quad [n] -> [n union_(f,k,g) m] $
在 Δ 中存在；事实上右下角就是线性序 $[m + n - k]$。最简单的例子是推出方形
$ [0] -> [n], quad [0] -> [m], quad [n] -> [m+n], quad [m] -> [m+n]. $
迭代这种推出，可以把 $[n]$ 写成只涉及 $[0]$ 与 $[1]$ 的图表之余极限：
$ [n] = [1] union_([0]) [1] union_([0]) dots.c union_([0]) [1]. $
这里有 $n$ 个 $[1]$ 副本，每个 $[0]$ 包含为其左边 $[1]$ 副本的顶点 1 与右边 $[1]$ 副本的顶点 0。

另一类例子是两个满射
$ [k] arrow.l <-- [n] -> [l] $
的推出。可以把 $[k]$ 看作由 $[n]$ 把某些段收缩为点得到，$[l]$ 类似。当把两族（可能重叠的）段都收缩为点时，得到进一步商 $[m]$，即 $p$ 与 $q$ 的推出。例如，对 $0 <= i < j < n$，方形
$ [n] ->^(sigma_j) [n-1], quad [n] ->^(sigma_i) [n-1], quad [n-1] ->^(sigma_i) [n-2], quad [n-1] ->^(sigma_(j-1)) [n-2] $
是这样的推出。Δ 中的这些推出具有特殊性质，由下面命题表达：

#prop("2.1", [
(i) 在上面 $i < j$ 的方形中，存在 $sigma_i$ 的截面 $alpha : [n-1] -> [n]$ 与 $sigma_i$ 的截面 $beta : [n-2] -> [n-1]$，它们相容，即 $sigma_j alpha = beta sigma_(j-1)$。
(ii) 考虑范畴 $cal(C)$ 中的交换方形，其中 $p$ 是分裂满射（即存在截面），$q$ 是满射。若存在 $p$ 与 $r$ 的相容截面 $alpha$ 与 $beta$（如 (i) 所述意义），则该方形是推出。事实上它是绝对推出，即从 Δ 到另一范畴的任何函子都把它送到推出方形。
(iii) 设 $[k] arrow.l <-- [n] -> [l]$ 是 Δ 中的满射。推出在 Δ 中存在且是绝对推出。
])

#pf([
(i) 定义 $alpha = delta_i : [n-1] -> [n]$，$beta = delta_i : [n-2] -> [n-1]$。等式 $sigma_j delta_i = delta_i sigma_(j-1)$ 正是上面讨论的余单纯恒等式之一。

(ii) 若 $X$ 是 $cal(C)$ 的对象，$f : B -> X$、$g : C -> X$ 是满足 $f q = g p$ 的映射，则定义相应映射 $h : D -> X$ 为 $h := f beta$。须验证 $h s = g$ 与 $h r = f$。第一个等式由 $f beta s = f q alpha = g p alpha = g$ 显然。对第二个等式，只需证 $h r q = f q$，因为 $q$ 是满射。左边等于 $h r q = f beta s p = f q alpha p = g p alpha p = g p$，由假设即等于 $f q$。为看出延拓 $h : D -> X$ 的选择由 $(f, g)$ 唯一决定，注意 $r$ 是满射。方形为绝对推出的结论来自我们的证明只使用了被任何函子保持的结构（分裂满射、交换图表）。

(iii) 满射 $p$ 与 $q$ 都可以分解为初等退化映射的复合，故结论由反复应用 (i) 与 (ii) 得到。
])

最后记录如下两个存在性结果：

#prop("2.2", [
(i) 若 $f : [m] -> [n]$ 是单态射，则沿 $f$ 对任意态射 $g : [k] -> [n]$ 的拉回存在，只要 $g$ 的像与 $f$ 的像非平凡相交。
(ii) 若 $f : [m] -> [n]$ 是满态射，则沿 $f$ 对任意态射 $g : [m] -> [k]$ 的推出存在。
])

#pf([
(i) 把 $g$ 限制到 $f([m])$ 的原像即可。(ii) 只需处理 $f$ 为初等退化 $sigma_i : [m] -> [m-1]$ 的情形。此时 $g$ 的推出是把区间 $[g(i), g(i+1)]$ 收缩为单点所得的映射。
])

#sec("2.2　单纯集与几何实现")

设 $cal(E)$ 是范畴。读者应记住 $cal(E)$ 为集合范畴、拓扑空间范畴或群范畴的例子。$cal(E)$ 中的单纯对象是函子
$ X : Delta^op -> cal(E). $
以这些函子之间的自然变换为态射，得到 $cal(E)$ 中单纯对象范畴，记作 $"s"cal(E)$。集合中的单纯对象通常称为单纯集；类似地有单纯空间、单纯群、单纯概形等。我们很快就会看到这类单纯对象的许多例子。

更详细地说，$cal(E)$ 中的单纯对象 $X$ 由 $cal(E)$ 中的对象序列 $X_n := X([n])$（$n >= 0$），连同对 Δ 中态射 $alpha : [m] -> [n]$ 的映射 $alpha^* : X_n -> X_m$ 给出。这些映射应函子化，即
$ "id"^* = "id" : X_n -> X_n, quad (alpha beta)^* = beta^* alpha^* : X_n -> X_k $
对 $[k] ->^(beta) [m] ->^(alpha) [n]$ 成立。两个这样的单纯对象 $X$ 与 $Y$ 之间的态射 $f$ 是 $cal(E)$ 中态射序列 $f : X_n -> Y_n$，与所有 $alpha^*$ 相容，即对 $alpha : [m] -> [n]$ 有
$ f_m alpha^* = alpha^* f_n. $
当 $cal(E) = "Sets"$ 时，常把集合 $X_n$ 的元素称为 $X$ 的 $n$-单形。

根据上一节对 Δ 中态射的描述，也可以只对初等面或初等退化 $alpha$ 指定运算 $alpha^*$ 来描述单纯对象。它们通常记作
$ d_i = (delta_i)^* : X_n -> X_(n-1) quad (i = 0, dots.c, n), $
$ s_j = (sigma_j)^* : X_(n-1) -> X_n quad (j = 0, dots.c, n-1). $
这些映射称为单纯对象 $X$ 的面映射与退化映射。为与 Δ 中相应的初等面与初等退化映射区别，文献中有时把后者称为余面与余退化。$alpha^*$ 的函子性要求等价于 $d_i$ 与 $s_j$ 满足如下单纯恒等式（与上一节余单纯恒等式对偶）：
$ d_i d_j = d_(j-1) d_i quad (i < j), $
$ s_j s_i = s_i s_(j-1) quad (i < j), $
$ d_j s_i = cases(
  s_i d_(j-1) & "若" i < j - 1,
  "id" & "若" i = j - 1 " 或 " i = j,
  s_(i-1) d_j & "若" i > j.
) $
类似地，一族映射 $f : X_n -> Y_n$ 确定单纯对象态射，当且仅当它与面映射和退化映射相容：
$ f_(n-1) d_i = d_i f_n quad (n >= 0, i = 0, dots.c, n), $
$ f_n s_j = s_j f_(n-1) quad (n >= 0, j = 0, dots.c, n-1). $

本节余下部分聚焦于单纯集范畴 $"sSets"$。单纯集概念的主要动机是给出组合式构造拓扑空间的方法（如下回顾），尽管如今单纯集与单纯对象的用途要广泛得多。

对每个 $n >= 0$，考虑标准拓扑 $n$-单形
$ Delta^n := {(t_0, dots.c, t_n) in RR^(n+1) | t_0 + dots.c + t_n = 1, t_i >= 0} $
（图中依次画出 $Delta^0, Delta^1, Delta^2, Delta^3, dots.c$）。这个标准单形有 $n+1$ 个顶点 $v_0, dots.c, v_n$，其中 $v_i = (0, dots.c, 0, 1, 0, dots.c, 0)$，1 位于第 $i$ 项。因此任何集合函数 $f : {0, dots.c, m} -> {0, dots.c, n}$ 定义一个仿射映射
$ f_* : Delta^m -> Delta^n, $
由条件 $f(v_i) = v_(f(i))$ 唯一确定。特别地，这使标准单形族成为函子
$ Delta^bullet : Delta -> "Top". $
对上述 $f$ 仍记 $Delta_alpha$ 为 $alpha_*$。明确地，对 $alpha : [m] -> [n]$，
$ alpha_*(t_0, dots.c, t_m) = (s_0, dots.c, s_n), quad s_i = sum_(alpha(j) = i) t_j. $
特别地，对初等面映射 $delta_i : [n-1] -> [n]$，映射 $(delta_i)_* : Delta^(n-1) -> Delta^n$ 把 $Delta^(n-1)$ 嵌入为与顶点 $v_i$ 相对的面。更一般地，对单射 $alpha : [m] -> [n]$，相应映射 $alpha_*$ 把 $m$-单形 $Delta^m$ 嵌入为 $Delta^n$ 的一个可能高余维的面。此外，对初等退化 $sigma_j : [n] -> [n-1]$，映射 $(sigma_j)_* : Delta^n -> Delta^(n-1)$ 沿平行于连接 $v_j$ 与 $v_(j+1)$ 的直线的投影把 $Delta^n$ 收缩到 $Delta^(n-1)$ 上。

我们将用这些拓扑 $n$-单形为每个单纯集 $X$ 定义其几何实现 $|X|$。它是如下大不交并的商：
$ ⨿_(n >= 0) X_n times Delta^n = ⨿_(n >= 0) ⨿_(x in X_n) Delta^n, $
其点记作 $(x, t)$（$x in X_n$，$t in Delta^n$）。商通过等同
$ (x, alpha_* t) ~ (alpha^* x, t) $
对 Δ 的每个态射 $alpha : [m] -> [n]$ 及 $x in X_n$、$t in Delta^m$ 形成。把 $(x, t) in X_n times Delta^n$ 的等价类记作 $x ⊗ t$。这个记号来自如下想法：$X$ 是 Δ 上的“右模”，$Delta^bullet$ 是“左模”，左右对应于反变与协变函子性。某种意义上 $|X|$ 可以解释为此类模的“张量积” $X ⊗_Delta Delta^bullet$，但我们不在此展开。

单纯集之间的映射 $f : X -> Y$ 诱导显然的连续映射
$ |f| : |X| -> |Y| : quad x ⊗ t |-> f(x) ⊗ t, $
其中在表达式 $f(x)$（$x in X_n$）中省略了下标 $n$。这一对应使几何实现成为函子
$ |dot| : "sSets" -> "Top". $
对单纯集，每个 $n$-单形 $x in X_n$ 定义映射
$ hat(x) : Delta^n -> |X| : quad t |-> x ⊗ t. $
所有这些映射的像显然覆盖整个 $|X|$，下一节将更仔细地考察它们如何重叠。目前注意，由形成几何实现所施加的等价关系，这些映射尊重 $X$ 的单纯结构：对任意 $alpha : [m] -> [n]$ 与 $y in X_m$（满足 $alpha^* x = y$），图表
$ Delta^m ->^(alpha_*) Delta^n, quad Delta^m ->^(hat(y)) |X|, quad Delta^n ->^(hat(x)) |X| $
交换。

若 $cal(C)_bullet : Delta -> cal(E)$ 是任意函子，则 $cal(E)$ 的每个对象 $E$ 通过公式
$ "Sing"_(cal(C)_bullet)(E)_n = cal(E)(cal(C)_n, E) $
定义一个单纯集，其中对 $alpha : [m] -> [n]$，映射 $alpha^*$ 由与 $cal(C)_alpha$（即 $alpha$ 在函子 $cal(C)_bullet$ 下的像）前复合给出。这种构造单纯集的一般方式特别适用于标准单形 $Delta^bullet : Delta -> "Top"$，因此任何拓扑空间 $T$ 定义一个单纯集 $"Sing"_(Delta^bullet)(T)$，通常简记为 $"Sing"(T)$，称为 $T$ 的奇异复形。

这样得到函子
$ "Sing" : "Top" -> "sSets", $
它与几何实现有特殊关系。事实上，连续映射 $phi : |X| -> T$ 由一族连续映射
$ phi ∘ hat(x) : Delta^n -> |X| -> T quad (x in X_n) $
给出，使得每个形如
$ Delta^m ->^(alpha_*) Delta^n, quad Delta^m ->^(phi ∘ hat(y)) T, quad Delta^n ->^(phi ∘ hat(x)) T $
的图表交换。于是 $phi$ 对每个 $n$ 定义集合映射
$ phi_n : X_n -> "Sing"(T)_n : quad x |-> phi ∘ hat(x), $
它们由上述相容性组合成单纯集映射。事实上，这给出自然双射
$ "Top"(|X|, T) ≃ "sSets"(X, "Sing"(T)), $
因此奇异复形函子是几何实现的右伴随：
$ |dot| : "sSets" <--> "Top" : "Sing". $

#sec("2.3　几何实现作为胞腔复形")

本节考察单纯集 $X$ 的几何实现的胞腔结构。回忆 $X_n$ 的元素称为 $X$ 的 $n$-单形。$n$-单形 $x in X_n$ 称为退化的，如果它位于某个退化算子 $s_i : X_(n-1) -> X_n$（$0 <= i <= n-1$）的像中。等价地，$x$ 退化当且仅当存在满射 $alpha : [n] -> [m]$ 与 $y in X_m$ 使 $x = alpha^* y$。事实上，若 $y$ 本身退化，再选择进一步的满射，显然可以安排 $x = beta^* z$，其中 $beta : [n] -> [k]$ 是满射，$z$ 是 $X$ 的非退化 $k$-单形。此外，给定 $x in X_n$，这种 $z$ 非退化的选择 $(beta, z)$ 是唯一的。确实，若 $(gamma, w)$ 是另一对满足 $gamma^* w = x$ 且 $w$ 非退化的对，则形成推出
$ [n] ->^beta [k], quad [n] ->^gamma [l], quad [k] -> [j], quad [l] -> [j]. $
由命题 2.1 它是绝对推出，因此相应方形
$ X_n <-^(beta^*) X_k, quad X_n <-^(gamma^*) X_l, quad X_k <- X_j, quad X_l <- X_j $
是拉回。于是存在 $v in X_j$，其在 $X_k$（相应地 $X_l$）中的像为 $z$（相应地 $w$）。由 $w$ 与 $z$ 非退化的假设，这只有在映射 $[k] -> [j]$ 与 $[l] -> [j]$ 都是恒等时才可能。因此 $beta = gamma$ 且 $z = w$。读者还应注意，任何 $0$-单形都是非退化的。

$|X|$ 的每个点都可以表示为 $y ⊗ s$ 的形式，其中 $y$ 是 $X$ 的非退化单形。事实上，对任意 $x ⊗ t in |X|$，取非退化 $y$ 与 $alpha : [n] -> [m]$ 使 $x = alpha^* y$。则 $alpha_* : Delta^n -> Delta^m$ 是满射，故存在 $s in Delta^m$ 使 $alpha_* s = t$，从而 $x ⊗ t = y ⊗ s$。本节旨在解释下面定理中更精确的陈述。回忆每个 $n$-单形 $x in X_n$ 确定映射 $hat(x) : Delta^n -> |X|$。

#thm("2.3", [
设 $X$ 是单纯集。其几何实现 $|X|$ 自然地具有 CW 复形结构，并且对每个非退化的 $n$-单形 $x in X_n$ 恰有一个闭 $n$-胞腔 $hat(x) : Delta^n -> |X|$。
])

我们先更详细地描述定理中的 CW 结构。回忆用 $x ⊗ t$ 表示由序对 $(x, t) in X_k times Delta^k$ 确定的 $|X|$ 中的点。记 $|X|^((n))$ 为 $|X|$ 中可由某些 $k <= n$ 的 $(x, t) in X_k times Delta^k$ 表示为 $x ⊗ t$ 的点构成的子空间。这给出 $X$ 的滤过
$ |X|^((0)) subset.eq |X|^((1)) subset.eq |X|^((2)) subset.eq dots.c, quad union_n |X|^((n)) = |X|, $
并且 $|X|$ 关于这些子空间具有弱拓扑。后者由 $|X|$ 作为 $⨿_n X_n times Delta^n$ 之商的定义即可看出。这个滤过将充当 $|X|$ 的 CW 结构的骨架滤过。

首先断言空间 $|X|^((0))$ 是离散的，事实上由 $X_0 times Delta^0$ 给出，因此 $X_0$ 的元素充当 $|X|$ 的 $0$-胞腔。显然映射 $X_0 times Delta^0 -> |X|^((0))$ 是满射。为看出它是双射，须论证 $X$ 的两个不同 $0$-单形在 $|X|$ 中不被等同。若 $x, y in X_0$，则 $x ⊗ 1$ 与 $y ⊗ 1$ 表示 $|X|$ 中同一点，仅当存在 $z ⊗ t$（$z in X_n$，$t in Delta^n$）以及态射 $alpha, beta : [0] -> [n]$，使得 $alpha^* z = x$，$beta^* z = y$，$alpha_* 1 = beta_* 1 = t$。最后条件立即蕴含 $alpha = beta$，从而 $x = y$。这就建立了断言。

尚须证明对 $n >= 1$，空间 $|X|^((n))$ 可由 $|X|^((n-1))$ 对每个非退化 $n$-单形粘上一个 $n$-胞腔得到。更精确地说，考虑方形
$ ⨿_(x in "nd"(X_n)) partial Delta^n -> |X|^((n-1)), quad ⨿_(x in "nd"(X_n)) Delta^n -> |X|^((n)), $
其中 $"nd"(X_n)$ 表示 $X_n$ 中由非退化 $n$-单形组成的子集。若可以证明这个方形是推出，定理的结论就清楚了。注意它是拉回：事实上，$|X|^((n))$ 中的点 $x ⊗ t$（$x in "nd"(X_n)$，$t in Delta^n$）包含在 $|X|^((n-1))$ 中当且仅当 $t$ 包含在 $Delta^n$ 的边界中。（若把非退化 $n$-单形的集合替换为全部 $n$-单形的集合，这一结论不成立。）

为看出方形是推出，应论证若 $(x, t)$ 与 $(y, s)$ 是 $⨿_(x in "nd"(X_n)) Delta^n$ 中的点且 $x ⊗ t = y ⊗ s$，则要么 $(x, t) = (y, s)$，要么 $(x, t)$ 与 $(y, s)$ 都包含在 $⨿_(x in "nd"(X_n)) partial Delta^n$ 中。这可由下面命题推出：

#prop("2.4", [
设 $xi in |X|$。选取 $x in X_n$ 与 $t in Delta^n$ 使 $xi = x ⊗ t$，并使 $n$ 尽可能小。则 $x$ 非退化，且若 $n >= 1$ 则 $t$ 包含在 $Delta^n$ 的内部。此外，满足 $x$ 非退化且 $t$ 在 $Delta^n$ 内部的表示 $(x, t)$ 是唯一的。
])

确实，由此推出定理如下：设 $x ⊗ t = y ⊗ s$，其中 $x, y in X_n$ 如上面一样非退化。若 $s$ 与 $t$ 都在 $Delta^n$ 内部，则命题蕴含 $(x, t) = (y, s)$。若其中一个（比如 $t$）在 $Delta^n$ 的边界上，则我们可以唯一地写成 $x ⊗ t = z ⊗ r$，其中 $z$ 维数更小为 $k$，$r$ 在 $Delta^k$ 内部。但那么 $s$ 也必在 $Delta^n$ 的边界上；若它在内部，就与命题所表达的代表唯一性矛盾。

#pf([
（命题 2.4 的证明）先证 $x$ 非退化。否则存在非平凡满射 $alpha : [n] -> [m]$ 与 $y in X_m$ 使 $alpha^* y = x$。但那么 $x ⊗ t = alpha^* y ⊗ t = y ⊗ alpha_* t$，与 $n$ 的极小性矛盾。也容易看出 $t$ 在 $Delta^n$ 内部（假设 $n >= 1$）：若它在边界 $partial Delta^n$ 上，则存在非平凡单射 $beta : [k] -> [n]$ 使 $t$ 位于 $beta_* : Delta^k -> Delta^n$ 的像中，于是可写 $t = beta_* s$。此时 $x ⊗ t = x ⊗ beta_* s = beta^* x ⊗ s$，再次与 $n$ 极小的假设矛盾。

尚须论证命题中的表示对 $(x, t)$ 唯一。设 $xi = x ⊗ t = y ⊗ s$，其中 $x, y$ 都非退化，$s, t$ 为 $Delta^n$ 的内点。由定义 $⊗$ 所用的等价关系，这意味着 Δ 中存在如下形式的之字形：
$ [n] <-^(alpha_1) [m_1] ->^(beta_1) [k_1] <-^(alpha_2) [m_2] ->^(beta_2) dots.c [k_N] -> [n], $
以及元素 $(a_i, u_i) in X_(k_i) times Delta^(k_i)$、$(b_i, v_i) in X_(m_i) times Delta^(m_i)$ 满足
$ alpha_i^* b_(i-1) = a_i, quad (alpha_i)_* u_i = v_(i-1), quad beta_i^* b_i = a_i, quad (beta_i)_* u_i = v_i. $
这里记 $(x, t) = (b_0, v_0)$，$(y, s) = (b_N, v_N)$。由于 $t = v_0$ 与 $s = v_N$ 是内点，映射 $alpha_1$ 与 $beta_N$ 必为满射。现在对之字形长度归纳。若 $N = 1$，则满射 $[n] <- [k_1] -> [n]$ 的推出在 Δ 中存在且绝对，因此 $X$ 把它变成拉回
$ X_n <-^(gamma^*) X_l, quad X_n <-^(alpha_1^*) X_(k_1), quad X_l <-^(beta_1^*) X_(k_1), $
其中 $l <= n$ 为适当值。于是存在 $z in X_l$ 使 $gamma^* z = x$，这意味着 $l$ 必须等于 $n$（否则与 $n$ 极小矛盾），且 $alpha_1 = beta_1 = "id"$。因此 $(x, t) = (y, s)$。若 $N > 1$，把 $beta_1$ 分解为
$ [k_1] ->^(epsilon) [m'_1] ->^(delta) [m_1], $
其中 $delta$ 是单态射，$epsilon$ 是满射。那么可以把上面的同一论证应用于退化
$ [n] <-^(alpha_1) [k_1] ->^(epsilon) [m'_1] $
的推出以及元素 $(x, t) in X_n times Delta^n$ 与 $(delta^* b_1, epsilon_* u_1) in X_(m'_1) times Delta^(m'_1)$，得出 $epsilon$ 必为恒等。因此 $beta_1 = delta$ 是单态射。但那么 $beta_1$ 与 $alpha_2$ 的拉回在 Δ 中存在（参见命题 2.2(i)），并且容易验证函子 $Delta^bullet$ 保持这种拉回。于是可以缩短之字形：把前两个张成替换为单个张成
$ [n] <-^(alpha_1 eta) [k'_1] ->^(beta_2 theta) [m_2], $
并使用元素 $(c, w) in X_(k'_1) times Delta^(k'_1)$，其中 $c = eta^* a_1 = theta^* a_2$，$w$ 是 $Delta^(k'_1)$ 中满足 $eta_* w = u_1$ 与 $theta_* w = u_2$ 的唯一一点。这完成了归纳步骤。
])

几何实现 $|X|$ 由子空间 $|X|^((n))$ 的滤过在单纯集理论中有对应物，称为 $X$ 的骨架滤过（skeletal filtration）。它在逐单形证明 $X$ 的性质时是基本工具。事实上，上面 $|X|$ 的滤过正是单纯集 $X$ 的骨架滤过的几何实现。

定义 $"sk"_n X$ 为 $X$ 的由维数至多 $n$ 的单形生成的单纯子集。换言之，它是包含所有 $x in X_k$（$k <= n$）的最小子对象 $"sk"_n X subset.eq X$。显然 $union_n "sk"_n X = X$。关键性质是 $"sk"_n X$ 可由 $"sk"_(n-1) X$ 通过“胞腔粘贴”构造：

#prop("2.5", [
显然的方形
$ ⨿_(x in "nd"(X_n)) partial Delta[n] -> "sk"_(n-1) X, quad ⨿_(x in "nd"(X_n)) Delta[n] -> "sk"_n X $
是推出。与前面一样，余积遍历 $X$ 的非退化 $n$-单形的集合 $"nd"(X_n)$。
])

#pf([
为证明之便，记 $P$ 为上图中的推出，$p : P -> "sk"_n X$ 为显然映射。须证明 $P$ 是单纯集的同构。

为看出 $p$ 满射，考虑 $n$-单形 $x in X_n$。可写 $x = alpha^* y$，其中 $alpha : [n] -> [m]$ 是退化映射，$y in X_m$ 是唯一非退化单形。若 $m < n$，则 $y$（从而 $x$）已包含在 $"sk"_(n-1) X$ 中，故在 $p$ 的像中。若 $m = n$，则 $alpha$ 为恒等且 $x$ 非退化，于是 $x$ 出现在命题方形左下角的余积中，故仍在 $p$ 的像中。

尚须论证 $p$ 单射。有两点要验证：
(a) 若 $x in "nd"(X_n)$，则相应张成 $Delta[n] ->^x "sk"_n X <- "sk"_(n-1) X$ 的拉回恰为边界 $partial Delta[n]$。
(b) 对两个不同的非退化单形 $x, y in "nd"(X_n)$，考虑拉回方形
$ Q -> Delta[n], quad Delta[n] -> "sk"_n X, quad Q -> Delta[n], quad Delta[n] -> Delta[n] $
其中竖直映射为 $v, w$，底映射为 $x, y$。则 $v$ 与 $w$ 经由边界包含 $partial Delta[n] subset.eq Delta[n]$ 分解。

确实，(a) 与 (b) 表达了如下想法：在向 $"sk"_(n-1) X$ 添加非退化 $n$-单形时所需的一切等同只涉及这些单形的边界。

(a) 的证明：设 $[k] ->^alpha [n]$ 是使 $alpha^* x$ 包含在 $"sk"_(n-1) X$ 中的映射。须证 $alpha$ 不是满射，从而经由 $partial Delta[n]$ 分解。反设 $alpha$ 满射。由 $(n-1)$-骨架的定义，可写 $alpha^* x = beta^* y$，其中 $y in X_m$（$m < n$）为非退化单形，$beta : [k] -> [l]$ 为满射。形成绝对推出方形
$ [k] -> [n], quad [k] -> [m], quad [n] -> [l], quad [m] -> [l] $
（边为 $alpha, beta, delta, gamma$）。由于 $X$ 把它变成拉回，存在 $z in X_l$ 使 $gamma^* z = y$ 且 $delta^* z = x$。现在 $delta$ 满射而 $x$ 非退化，故 $delta$ 必为恒等。但那么 $k = m$，与 $m < n <= k$ 矛盾。

(b) 的证明：考虑映射 $alpha, beta : [k] -> [n]$ 使 $alpha^* x = beta^* y$。须证 $alpha$ 与 $beta$ 都不是满射。把这些映射分解为
$ [k] ->^(alpha_-) [m_1] ->^(alpha_+) [n], quad [k] ->^(beta_-) [m_2] ->^(beta_+) [n], $
其中 $alpha_-, beta_-$ 满射，$alpha_+, beta_+$ 单射。形成绝对推出
$ [k] -> [m_1], quad [k] -> [m_2], quad [m_1] -> [l], quad [m_2] -> [l] $
（边为 $alpha_-, beta_-, delta, gamma$）。如前面一样，存在 $z in X_l$ 使 $(gamma alpha_-)^* z = x$ 且 $(delta beta_-)^* z = y$。$x, y$ 的非退化性于是蕴含上方形中所有满射实际上都是恒等。故 $alpha = alpha_+$ 与 $beta = beta_+$ 都是单射。尚须论证二者都不能是恒等。但若其中一个是，则 $[k] = [n]$，显然二者都是恒等，从而 $x = y$，与假设矛盾。
])

#sec("2.4　单纯集作为预层范畴")

对小范畴 $cal(C)$，函子
$ X : cal(C)^op -> "Sets" $
称为 $cal(C)$ 上的（集合）预层。连同其间的自然变换，这些预层构成范畴，记作
$ "PSh"(cal(C)). $
（其他常见记号有 $"Sets"^(cal(C)^op)$ 与 $hat(cal(C))$。）于是单纯集范畴 $"sSets"$ 是 Δ 上的预层范畴 $"PSh"(Delta)$，因而享有此类预层范畴的一般性质。本节回顾其中与我们有关的若干性质。

先设记号：对如上预层 $X$ 与 $cal(C)$ 中态射 $alpha : c -> d$，其在 $X$ 下的值记作
$ alpha^* : X(d) -> X(c). $
若 $f : X -> Y$ 是预层间态射，由一族自然映射 $f_c : X(c) -> Y(c)$（$c$ 遍历 $cal(C)$ 的对象）组成，若无混淆之虞，常把 $f_c$ 再次简记为 $f$。

*可表预层。* 每个对象 $c in cal(C)$ 确定一个所谓的可表预层 $y(c)$，在对象上定义为
$ y(c)(d) = cal(C)(d, c), $
其上的态射作用由前复合显然给出。也可记作 $cal(C)(-, c)$。这一构造对 $c$ 也函子化，确定函子
$ y : cal(C) -> "PSh"(cal(C)), $
称为 Yoneda 嵌入。基本 Yoneda 引理说，对任意预层 $X$，预层态射 $f : y(c) -> X$ 与元素 $x in X(c)$ 之间存在自然双射对应，由 $x = f("id"_c)$、$f(alpha) = alpha^* x$ 给出。对对应于 $x$ 的态射 $f$，我们记作 $x$。

*标准单形。* 对单纯集的特殊情形，可表预层 $y([n])$ 记作 $Delta[n]$，称为（单纯的）标准 $n$-单形。它镜像拓扑 $n$-单形 $Delta^n$，因为容易验证
$ |Delta[n]| = Delta^n. $
Yoneda 引理给出 $n$-单形 $x in X_n$ 与映射 $x : Delta[n] -> X$ 之间的对应，而后者的几何实现正是前面记作 $hat(x) : Delta^n -> |X|$ 的映射。

*极限与余极限。* 每个预层范畴 $"PSh"(cal(C))$ 拥有所有小极限与余极限，并且都“逐点”计算。确切地说，若
$ X : cal(I) -> "PSh"(cal(C)) : quad i |-> X_i $
是由小范畴 $cal(I)$ 索引的预层图表，则
$ (lim_(arrow.r.double, cal(I)) X_i)(c) ≃ lim_(arrow.r.double, cal(I)) X_i(c), $
左边余极限在 $"PSh"(cal(C))$ 中计算，右边在 $"Sets"$ 中计算；极限同理。举一个简单例子，单纯集 $X$ 与 $Y$ 的乘积构造为
$ (X times Y)_n = X_n times Y_n, $
其单纯算子（例如面与退化）逐分量定义，如 $d_i(x, y) = (d_i x, d_i y)$ 等。

类似地，满态射、单态射与像也有相应观察：预层间映射 $f : X -> Y$ 是满（相应地单）当且仅当它的每个分量 $f : X(c) -> Y(c)$ 都是。对一般 $f : X -> Y$，其像 $f(X) subset.eq Y$ 由 $f(X)(c) = f(X(c))$ 对每个 $cal(C)$ 的对象 $c$ 构造。单态射 $A -> Y$ 若每个分量 $A(c) -> Y(c)$ 都是子集包含，则称为 $Y$ 的子预层。有时也用这个术语指单态射 $A -> Y$ 的同构类，暗中把它们与共同像等同。

*可表预层的余极限。* 范畴 $cal(C)$ 上的每个预层 $X$ 都典范同构于可表预层的余极限。为看出这一点，先构造 $X$ 的元素范畴，文献中记作 $"El"(X)$、$integral_(cal(C)) X$ 或 $cal(C)\/X$。我们用后一记号。$cal(C)\/X$ 的对象是序对 $(c, x)$，其中 $c in cal(C)$，$x in X(c)$。态射 $(c, x) -> (d, y)$ 是满足 $alpha^* y = x$ 的态射 $alpha : c -> d$。有显然投影
$ pi_X : cal(C)\/X -> cal(C) : quad (c, x) |-> c $
以及同构
$ theta_X : lim_(arrow.r.double, cal(C)\/X) y ∘ pi_X -> X. $
这一自然变换 $theta_X$ 由态射 $x : y(c) -> X$（$(c, x)$ 遍历 $cal(C)\/X$ 的对象）诱导。

*Kan 扩张。* 范畴 $"PSh"(cal(C))$ 是由 $cal(C)$ 生成的具有所有小余极限的自由范畴。这话的意思是：对任何拥有所有小余极限的范畴 $cal(E)$，任何函子 $F : cal(C) -> cal(E)$ 都可以（在自然同构意义下唯一地）延拓为函子
$ F_! : "PSh"(cal(C)) -> cal(E), $
使得 $F_!$ 保持所有小余极限。为使这里“延拓”一词有意义，应通过 Yoneda 嵌入把 $cal(C)$ 视为 $"PSh"(cal(C))$ 的子范畴。换言之，有自然同构 $F_! ∘ y ≃ F$。$F_!$ 的另一常见记号是 $"Lan"_y F$，表示它是 $F$ 沿 $y$ 的左 Kan 扩张。函子 $F_!$ 可以通过把每个预层写成可表预层的余极限来显式构造：
$ F_!(X) = lim_(arrow.r.double, cal(C)\/X) F ∘ pi_X. $
更非形式地，也可写成
$ F_!(X) = lim_(arrow.r.double, c in cal(C), x in F(c)) F(c). $
为验证 $F_!$ 确实是函子，注意元素范畴的构造本身对 $X$ 函子化。为看出 $F_!$ 延拓 $F$，注意元素范畴 $cal(C)\/y(c)$ 同构于切片范畴 $cal(C)\/c$。后者有终对象，即 $"id"_c$，故对此范畴的余极限可以通过在该对象处的求值来计算。

刚构造的函子 $F_!$ 有右伴随 $F^*$。事实上，对 $E in cal(E)$，只需定义预层 $F^* E$ 为
$ F^* E(c) = cal(E)(F(c), E). $
$F^*$ 的函子性显然；为看出它确实是右伴随，考虑预层 $X in "PSh"(cal(C))$ 并观察自然同构序列
$ cal(E)(F_! X, E) ≃ lim_(arrow.l.double, cal(C)\/X) cal(E)(F ∘ pi_X, E) ≃ lim_(arrow.l.double, cal(C)\/X) F^* E ∘ pi_X ≃ lim_(arrow.l.double, cal(C)\/X) "PSh"(cal(C))(y ∘ pi_X, F^* E) ≃ "PSh"(cal(C))(X, F^* E). $
这里从第二行到第三行用了 Yoneda 引理。

*几何实现。* 拓扑空间范畴 $"Top"$ 拥有所有小余极限，因此上面的左 Kan 扩张适用于标准拓扑单形函子
$ Delta^bullet : Delta -> "Top". $
所得从 $"sSets"$ 到 $"Top"$ 的函子正是前面讨论的几何实现。事实上，几何实现保持余极限，且复合 $|dot| ∘ y$ 同构于函子 $Delta^bullet$。因此几何实现是 $Delta^bullet$ 到单纯集范畴的左 Kan 扩张。在这个具体例子中，上一段讨论的右伴随给出奇异复形函子
$ "Sing" : "Top" -> "sSets". $

*范畴的神经。* 一个与伴随对 $|dot|$、$"Sing"$ 类似的重要构造如下。考虑小范畴范畴 $"Cat"$。它包含偏序集与线性序集范畴作为满子范畴，特别有全忠实函子
$ iota : Delta -> "Cat" $
把对象 $[n]$ 送到相应线性序 $(0 -> 1 -> dots.c -> n)$。$iota$ 的左 Kan 扩张定义一个函子，文献中通常记作 $tau$：
$ tau = iota_! : "sSets" -> "Cat". $
按照上面解释的一般模式，该函子 $tau$ 有右伴随，称为神经函子，通常记作
$ N : "Cat" -> "sSets". $
把右伴随的一般公式在本例中展开，可以看到对小范畴 $cal(C)$，其神经可描述如下：$0$-单形集合 $(N cal(C))_0$ 是 $cal(C)$ 的对象集，$n$-单形集合 $(N cal(C))_n$ 是 $n$ 个可复合态射的字符串集合
$ c_0 ->^(f_1) c_1 ->^(f_2) dots.c ->^(f_n) c_n. $
单纯算子 $d_i : (N cal(C))_n -> (N cal(C))_(n-1)$ 与 $s_j : (N cal(C))_(n-1) -> (N cal(C))_n$ 可略为隐晦地描述为“$d_i$ 删除 $c_i$”与“$s_j$ 插入恒等 $c_j = c_j$”。更精确地，对 $0 < i < n$ 有：
$ d_0(c_0 ->^(f_1) c_1 ->^(f_2) dots.c ->^(f_n) c_n) = c_1 ->^(f_2) dots.c ->^(f_n) c_n, $
$ d_n(c_0 ->^(f_1) c_1 ->^(f_2) dots.c ->^(f_n) c_n) = c_0 ->^(f_1) dots.c ->^(f_(n-1)) c_(n-1), $
$ d_i(c_0 ->^(f_1) c_1 ->^(f_2) dots.c ->^(f_n) c_n) = c_0 ->^(f_1) dots.c c_(i-1) ->^(f_(i+1) ∘ f_i) c_(i+1) dots.c ->^(f_n) c_n, $
$ s_j(c_0 ->^(f_1) c_1 ->^(f_2) dots.c ->^(f_(n-1)) c_(n-1)) = c_0 ->^(f_1) dots.c -> c_j ->^("id"_(c_j)) c_j dots.c ->^(f_n) c_(n-1). $

容易验证神经函子 $N : "Cat" -> "sSets"$ 全忠实。换言之，函子 $cal(C) -> cal(D)$ 本质上与单纯集态射 $N cal(C) -> N cal(D)$ 是一回事。等价陈述是余单位 $tau N cal(C) -> cal(C)$ 为同构。这也可用下面 $tau$ 的显式描述验证。对单纯集 $X$，范畴 $tau X$ 以 $X_0$ 为对象集。任何 $1$-单形 $f in X_1$ 定义 $tau X$ 中态射 $x -> y$，其中 $x = d_1 f$，$y = d_0 f$。这些态射生成 $tau X$ 中所有态射，意即 $tau X$ 中任何箭头 $x -> y$ 都可以由有限“可复合” $1$-单形字符串 $(f_1, dots.c, f_k)$ 表示，即满足 $d_1 f_1 = x$、$d_0 f_k = y$、$d_0 f_i = d_1 f_(i+1)$。这些生成元满足的关系有两类：每个退化 $1$-单形在 $tau X$ 中与恒等态射等同；每个 $2$-单形 $xi in X_2$ 描述一个复合关系，即
$ d_1 xi = d_0 xi ∘ d_2 xi. $
更图形地说，$2$-单形 $xi$ 要求 $tau X$ 中相应的三角形交换（顶点 $x, y, z$，边 $d_2 xi : x -> y$，$d_1 xi : x -> z$，$d_0 xi : y -> z$）。

读者可能疑惑为什么这一显式描述确实描述 $tau$。这可以通过直接证明所描述函子左伴随于神经函子来证明。

为后面使用，注意函子 $tau : "Cat" -> "sSets"$ 保持乘积。事实上，对可表单纯集 $Delta[n]$ 与 $Delta[m]$，这由自然同构链
$ tau(Delta[n] times Delta[m]) ≃ tau N(iota[n] times iota[m]) ≃ iota[n] times iota[m] $
推出。一般单纯集是可表预层的余极限，由于涉及的函子分别保持每个变量中的余极限，断言得证。

*分类空间。* 把神经函子与几何实现复合，就重现了由范畴 $cal(C)$ 构造空间的重要构造，即其分类空间，记作
$ B cal(C) := |N cal(C)|. $
分类空间函子在把范畴的（上）同调与空间的（上）同调联系起来时特别有用；当 $cal(C)$ 是群 $G$（即以 $G$ 为单对象范畴，所有态射为同构）时，由同调代数定义的 $G$ 的（上）同调与其分类空间 $B G$ 的奇异（上）同调一致。这与几何实现函子与奇异复形函子在适当意义下互为同伦逆有关，本书第二部分将广泛讨论这一事实。

*内部 hom 或指数。* 任何预层范畴 $"PSh"(cal(C))$ 都是笛卡尔闭的，意思是：对任何对象 $X in "PSh"(cal(C))$，乘积函子
$ - times X : "PSh"(cal(C)) -> "PSh"(cal(C)) $
有右伴随。此右伴随称为内部 hom 或指数，相应地记作 $"hom"(X, -)$ 或 $(-)^X$。这个伴随的构造实际上可以看作上面通过 Kan 扩张得到伴随对 $F_!$、$F^*$ 的另一个例子。事实上，函子 $- times X$ 保持余极限，因为集合范畴中如此，而预层的余极限逐对象计算。因此 $- times X$ 是其限制到可表预层的左 Kan 扩张
$ F : cal(C) -> "PSh"(cal(C)) : quad c |-> y(c) times X. $
于是右伴随 $F^*$ 存在，并给出上面提到的指数。这些函子的伴随性是通常的指数关系
$ "PSh"(cal(C))(Z times X, Y) ≃ "PSh"(cal(C))(Z, Y^X). $
对单纯集的特殊情形，于是有公式
$ (Y^X)_n = "sSets"(Delta[n] times X, Y). $

本节讨论的某些函子对指数表现良好。对左伴随这很少见，但右伴随通常较好。明确地说，考虑具有有限乘积与指数的范畴之间的伴随对 $phi_! : cal(D) <--> cal(E) : phi^*$。则对对象 $X, Y in cal(E)$，指数律给出典范映射
$ gamma : phi^*(Y^X) -> (phi^* Y)^(phi^* X). $
事实上，有自然映射
$ phi_!(Z times phi^* X) -> phi_!(Z) times phi_!(phi^* X) -> phi_!(Z) times X. $
第一个来自乘积的普遍性质，第二个使用伴随对 $(phi_!, phi^*)$ 的余单位。记 $p$ 为这两个映射的复合。于是可以形成自然映射序列
$ cal(D)(Z, phi^*(Y^X)) ≃ cal(E)(phi_! Z times X, Y) ->^(p^*) cal(E)(phi_!(Z times phi^* X), Y) ≃ cal(D)(Z times phi^* X, phi^* Y) ≃ cal(D)(Z, (phi^* Y)^(phi^* X)). $
取 $Z = phi^*(Y^X)$ 及其恒等映射，就得到所承诺的比较映射 $gamma$。同时，我们得出：对所有 $X, Y in cal(E)$，$gamma$ 是同构，当且仅当对所有 $X in cal(E)$、$Z in cal(D)$，$p$ 是同构。例如，这适用于伴随对 $tau : "sSets" <--> "Cat" : N$。事实上，容易验证 $tau$ 与乘积交换。我们已注意到余单位 $tau N cal(C) -> cal(C)$ 是同构，因此对任何单纯集 $X$ 与小范畴 $cal(C)$，映射 $p : tau(X times N cal(C)) -> tau X times tau N cal(C) -> tau X times cal(C)$ 是同构。于是神经函子保持指数。

伴随对 $|dot|$ 与 $"Sing"$ 的情形不同；类似论证适用，只要 $"Top"$ 有指数、几何实现保持乘积、且 $"Sing"$ 全忠实。然而这三个陈述一般都不成立。前两个可以通过把空间范畴替换为“便利空间范畴”（例如紧生成弱 Hausdorff 空间范畴）来修正。第三个仍难办：对拓扑空间 $X$，映射 $|"Sing"(X)| -> X$ 一般不是同胚。不过它是弱同伦等价，如 8.6 节将讨论的。下一节我们还会回到几何实现与乘积的关系。

*对 $cal(C)$ 的依赖。* 我们加一个关于预层范畴 $"PSh"(cal(C))$ 如何依赖 $cal(C)$ 的一般说明。考虑小范畴之间的函子 $phi : cal(C) -> cal(D)$。它诱导显然的限制函子
$ phi^* : "PSh"(cal(D)) -> "PSh"(cal(C)), quad phi^* Y(c) = Y(phi c). $
由于预层范畴中的余极限逐点计算，函子 $phi^*$ 保持余极限。因此它是其限制到可表预层的左 Kan 扩张；由前面同样的逻辑，它必有右伴随，记作
$ phi_* : "PSh"(cal(C)) -> "PSh"(cal(D)), quad phi_* X(d) = "PSh"(cal(C))(phi^*(y(d)), X). $
但 $phi : cal(C) -> cal(D)$ 也诱导显然函子
$ y ∘ phi : cal(C) -> cal(D) -> "PSh"(cal(D)), $
给出另一对伴随函子，按照前面关于 Kan 扩张的讨论暂时记作 $(y ∘ phi)_!$ 与 $(y ∘ phi)^*$。但
$ (y ∘ phi)^* : "PSh"(cal(D)) -> "PSh"(cal(C)) $
由公式
$ (y ∘ phi)^* Y(c) = "PSh"(cal(D))((y ∘ phi)(c), Y) ≃ Y(phi(c)) $
给出，后者由 Yoneda 引理。换句话说，$(y ∘ phi)^* Y$ 同构于前面考虑的预层 $phi^* Y$，故无须区分 $phi^*$ 与 $(y ∘ phi)^*$。类似地，把 $(y ∘ phi)_!$ 简记为 $phi_!$。在自然同构意义下，它是唯一左伴随于限制函子 $phi^*$ 的函子
$ phi_! : "PSh"(cal(C)) -> "PSh"(cal(D)), $
并且也是唯一在自然同构意义下保持小余极限且在可表预层上与 $phi$ 一致（精确地说，有对 $c$ 自然的同构 $phi_! y(c) ≃ y(phi c)$）的函子。

作为例子，考虑包含
$ iota : Delta_(<= n) -> Delta, $
其中 $Delta_(<= n)$ 是 Δ 在对象 $[k]$（$k <= n$）上的满子范畴。它给出三个函子
$ "PSh"(Delta_(<= n)) <--> "sSets" $
其中 $iota_!$ 与 $iota_*$ 分别是 $iota^*$ 的左、右伴随。对单纯集 $X$，第一个伴随的余单位与第二个伴随的单位给出映射
$ iota_! iota^* X -> X -> iota_* iota^* X. $
单纯集 $iota_! iota^* X$ 正是 2.3 节末讨论的 $n$-骨架 $"sk"_n X$。对偶地，单纯集 $iota_* iota^* X$ 称为 $X$ 的 $n$-余骨架，通常记作 $"cosk"_n X$。

*常值预层。* 范畴 $cal(C)$ 上的常值预层有显然概念。事实上，取值集合 $S$ 的常值预层 $F$ 是满足对 $cal(C)$ 每个对象 $c$ 有 $F(c) = S$、并把 $cal(C)$ 每个态射送到 $S$ 恒等映射的函子。用上一段的记号，可考虑函子 $phi : cal(C) -> 1$，其中 $1$ 表示带一个对象与仅恒等态射的平凡范畴。则在显然同构 $"PSh"(1) ≃ "Sets"$ 下，取值 $S$ 的常值预层恰是 $phi^* S$。左伴随 $phi_!$（相应地右伴随 $phi_*$）现在是取预层 $F$ 在范畴 $cal(C)^op$ 上余极限（相应地极限）的函子。

在单纯集语境中，我们为此情形引入一些术语与记号。称单纯集 $X$ 是离散的，如果它作为 $Delta^op$ 上的预层是常值的。这个术语的原因是拓扑中的关系：对带离散拓扑的空间 $Y$，奇异复形 $"Sing"(Y)$ 是离散单纯集。把集合 $S$ 送到相应离散单纯集的函子有左伴随（上一段中的 $phi_!$），记作
$ pi_0 : "sSets" -> "Sets". $
正如记号所暗示的，把 $pi_0 X$ 称为 $X$ 的连通分支集。原因仍在于与拓扑的类比。确切地说，$pi_0 X$ 正好是几何实现 $|X|$ 的连通分支集。确实，给集合装备离散拓扑（视为 CW 复形）的包含 $"dis" : "Sets" -> "CW"$ 有左伴随（也记作 $pi_0$），把 CW 复形送到其连通分支集。右伴随的复合 $"Sing" ∘ "dis"$ 把集合送到相应离散单纯集。因此左伴随的复合 $pi_0 ∘ |dot|$ 与上面定义的函子 $pi_0$ 一致。

有兴趣的读者可以验证，实际计算 $pi_0 X$ 时只需取余等化子
$ X_1 ⇉ X_0 -> pi_0 X, $
而不必取整个图表 $X_bullet$ 在 $Delta^op$ 上的余极限。

#sec("2.5　单纯集的乘积与洗牌映射")

本节目标有两个：首先讨论两个单纯集 $X$ 与 $Y$ 的乘积 $X times Y$，特别是 $X$、$Y$ 可表的情形。后者的原因是：对单纯集，正如对任何笛卡尔闭范畴，乘积作为函子
$ X times - quad "或" quad - times Y : "sSets" -> "sSets" $
有右伴随，从而保持余极限。换言之，乘积分别保持每个变量中的余极限。由于每个单纯集都典范地是可表预层的余极限，乘积的许多性质可由两个标准单形乘积的性质推出。我们将较详细地讨论这些乘积及其用洗牌映射的描述，因为对洗牌映射及其推广的分析将在本书多处再次出现。本节第二部分考察几何实现函子对乘积以及更一般地对有限极限的行为。

考虑单纯集 $Delta[n] times Delta[m]$（两个标准单形的二元乘积）的 $p$-单形 $sigma$。它对应于一对映射
$ sigma_1 : Delta[p] -> Delta[n], quad sigma_2 : Delta[p] -> Delta[m], $
或更简单地对应于偏序集范畴中的态射（仍记作同样符号）
$ sigma : [p] -> [n] times [m]. $
若这个态射是单射，则称单纯形 $sigma$ 非退化。此外，这种单纯形 $sigma$ 是另一个非退化单纯形 $tau$ 的面，当且仅当偏序集映射 $sigma$ 可以如下延拓为单射 $tau$：
$ [p] ->^sigma [n] times [m], quad [p] -> [q] ->^tau [n] times [m]. $
称这样的单射 $tau : [q] -> [n] times [m]$ 是极大的，如果它不能再这样分解。这样的极大单纯形 $tau$ 恰好对应于单射 $[n+m] -> [n] times [m]$。乘积 $Delta[n] times Delta[m]$ 的任何非退化单纯形 $sigma$ 显然是某个极大非退化单纯形 $tau$ 的面，尽管这样的 $tau$ 未必唯一。

偏序集的单射 $tau : [n+m] -> [n] times [m]$ 可以画成阶梯。下面是 $(n, m) = (3, 2)$ 的例子，标出 $tau(0), dots.c, tau(5)$：它从 $tau(0) = (0, 0)$ 出发走到 $tau(n+m) = (n, m)$。我们把这样的极大单射 $tau$ 称为 $[n]$ 与 $[m]$ 的一个洗牌（shuffle）。术语的原因是：这样的洗牌由指定阶梯中的“步”唯一描述。事实上，观察阶梯由 $n+m$ 条边组成，其中 $n$ 条水平、$m$ 条竖直。竖直边由严格递增映射 $v_tau : {1, dots.c, m} -> {1, dots.c, n+m}$ 指定；等价地，也可由严格递增映射 $h_tau : {1, dots.c, n} -> {1, dots.c, n+m}$ 指定水平边，其像是前一个映射的补集。在这个意义上，上面的阶梯对应于线性序集 ${1, dots.c, n}$ 与 ${1, dots.c, m}$ 的一个“洗牌”。注意这样的洗牌有 $binom(n+m, n)$ 个。

为后面使用，注意这些洗牌上有自然偏序。事实上，对洗牌 $tau_1, tau_2$ 及如上关联映射 $v_(tau_1), v_(tau_2) : {1, dots.c, m} -> {1, dots.c, n+m}$，若对所有 $1 <= i <= m$ 有 $v_(tau_1)(i) <= v_(tau_2)(i)$，则规定 $tau_1 <= tau_2$。这个偏序有极小元与极大元（分别画为阶梯先在水平方向走完、先在竖直方向走完的两端）。下面的图也示出两个洗牌之间的典型关系：若在某一步 $tau_1$ 先竖后横而 $tau_2$ 先横后竖，则 $tau_1 <= tau_2$（局部交换一个“竖-横”为“横-竖”）。

讨论的结论是，可以写成
$ Delta[n] times Delta[m] = union_tau Delta[n+m], $
其中并遍历对应于洗牌 $tau$ 的所有单态射 $Delta[n+m] -> Delta[n] times Delta[m]$。这些单形重叠的方式容易用洗牌表达：对两个洗牌 $tau_1, tau_2$，拉回
$ Delta[k] -> Delta[n+m], quad Delta[n+m] -> Delta[n] times Delta[m], quad Delta[k] -> Delta[n+m], quad Delta[n+m] -> Delta[n] times Delta[m] $
（竖直映射为 $tau_2$、$tau_1$）对应于枚举 $tau_1$ 与 $tau_2$ 公共值的偏序集映射 $sigma : [k] -> [n] times [m]$，它总满足 $sigma(0) = (0, 0)$ 与 $sigma(k) = (n, m)$。一个典型例子可由两条阶梯的交点序列画出。

本节余下部分考察几何实现函子对单纯集乘积（以及更一般地有限极限）的行为。首先对考虑的拓扑空间类型作一说明。如前所述，拓扑空间范畴不是笛卡尔闭的；特别地，拓扑空间的乘积一般不与余极限表现良好，这与单纯集情形相反。为补救，我们在“便利空间范畴”中工作。对我们而言，这就是紧生成弱 Hausdorff 空间范畴，它包含所有 CW 复形且是笛卡尔闭的。两个这样的空间 $X$ 与 $Y$ 的乘积在二者都紧时与通常拓扑积一致。对一般紧生成弱 Hausdorff 空间 $X$ 与 $Y$，用紧生成拓扑重新拓扑化乘积 $X times Y$：子集 A 开当且仅当它与每个紧子集 $K subset X times Y$ 的交在 $K$ 中开。从现在起，$"Top"$ 总指这个紧生成弱 Hausdorff 空间范畴。

几何实现显然取值于这些紧生成弱 Hausdorff 空间。因此在 $"Top"$ 的这个新解释下，几何实现仍是 $"Sing"$ 函子的左伴随。我们将证明下面结果：

#prop("2.6", [
几何实现函子
$ |dot| : "sSets" -> "Top" $
保持有限极限。
])

为证明一个函子保持有限极限，只需证它保持有限乘积与等化子。几何实现保持等化子这一点相当容易（见引理 2.7），且它显然保持空乘积（即终对象），因为 $|Delta[0]| ≃ Delta^0$。引理 2.8 将证明它保持单形的二元乘积。由此推出一般单纯集 $X$ 与 $Y$ 有 $|X times Y| ≃ |X| times |Y|$：事实上，把 $X$ 与 $Y$ 表示为单形的余极限，利用左伴随函子几何实现保持余极限，最后利用（新解释下的）$"Top"$ 中乘积分别保持每个变量中的余极限。最后一步正是需要使用便利空间范畴的原因。

#lemma("2.7", [
几何实现函子保持等化子。
])

#pf([
若 $X$ 是单纯集，$E subset.eq X$ 是单纯子集，则 $|E|$ 是 $|X|$ 的子复形（按定理 2.3 视为 CW 复形）。特别地，$|E|$ 的拓扑是遗传自 $|X|$ 的子空间拓扑。因此只需证明：若
$ E -> X ⇉ Y $
是单纯集的等化子，则所得图表
$ |E| -> |X| ⇉ |Y| $
是集合的等化子。只需证明：若 $x ⊗ t$ 是 $|X|$ 中的点且满足在 $|Y|$ 中 $f(x) ⊗ t = g(x) ⊗ t$，则 $f(x) = g(x)$。可以假设 $x ⊗ t$ 具有命题 2.4 所描述的形式，即 $x$ 是非退化 $n$-单形，且 $n >= 1$ 时 $t$ 在 $Delta^n$ 内部。如 2.3 节开头所解释，存在唯一非退化 $k$-单形 $y$ of $Y$ 与满射 $alpha : [n] -> [k]$ 使 $f(x) = alpha^* y$。类似地，存在唯一非退化 $l$-单形 $z$ 与满射 $beta : [n] -> [l]$ 使 $g(x) = beta^* z$。于是
$ f(x) ⊗ t = y ⊗ alpha_* t = z ⊗ beta_* t = g(x) ⊗ t, $
由命题 2.4 中代表的唯一性，这蕴含 $y = z$（特别 $k = l$）且 $alpha_* t = beta_* t$。但容易验证，若两个满射映射 $alpha_*, beta_* : Delta^n -> Delta^k$ 在某内点 $t$ 上一致，则 $alpha = beta$。于是 $f(x) = alpha^* y = beta^* z = g(x)$，如所愿。
])

#lemma("2.8", [
自然映射
$ |Delta[n] times Delta[m]| -> |Delta[n]| times |Delta[m]| $
是同胚。
])

#pf([
把 $Delta^n = |Delta[n]|$ 的点写成顶点的凸线性组合：
$ t_0 v_0 + dots.c + t_n v_n, quad sum_i t_i = 1, quad t_i >= 0. $
类似地记 $Delta^m$ 的点为 $s_0 w_0 + dots.c + s_m w_m$。则 $Delta^n times Delta^m$ 是所有这类序对
$ (t_0 v_0 + dots.c + t_n v_n, s_0 w_0 + dots.c + s_m w_m) $
构成的空间。另一方面，每个洗牌映射 $tau : [n+m] -> [n] times [m]$ 定义嵌入
$ |tau| : Delta^(n+m) -> Delta^n times Delta^m, $
把 $(r_0, dots.c, r_(n+m))$ 送到凸组合
$ sum_i r_i (v_(tau_1(i)), w_(tau_2(i))), $
其中 $tau_1, tau_2$ 是 $tau$ 的分量。现在 $|Delta[n] times Delta[m]|$ 是这些嵌入沿上面讨论的交叠粘合所得的余极限。只需验证所得映射
$ T : union_tau Delta^(n+m) -> Delta^n times Delta^m $
是双射，因为涉及的空间都是紧 Hausdorff 的。

为看出 $T$ 单射，设 $tau$ 与 $sigma$ 是两个洗牌映射，并设
$ |tau|(r_0, dots.c, r_(n+m)) = |sigma|(r'_0, dots.c, r'_(n+m)), $
即对每个 $i = 0, dots.c, n+m$，
$ r_i (v_(tau_1(i)), w_(tau_2(i))) = r'_i (v_(sigma_1(i)), w_(sigma_2(i))). $
由于顶点 $(v_i, w_j) in Delta^n times Delta^m$ 线性无关，这只有在所有 $i$ 有 $r_i = r'_i$，且每当 $r_i != 0$ 有 $tau(i) = sigma(i)$ 时才可能。设 $rho : [k] -> [n+m]$ 枚举满足 $r_i != 0$ 的 $i$。则 $tau ∘ rho = sigma ∘ rho$ 且
$ |tau|(r_0, dots.c, r_(n+m)) = |tau ∘ rho|(r_(rho(0)), dots.c, r_(rho(k))) = |sigma|(r'_0, dots.c, r'_(n+m)). $
因此点 $tau ⊗ (r_0, dots.c, r_(n+m))$ 与 $sigma ⊗ (r'_0, dots.c, r'_(n+m))$ 在 $|Delta[n] times Delta[m]|$ 中已被等同，证明了单射。

为证 $T$ 满射，须验证 $Delta^n times Delta^m$ 的每个点都位于由某个洗牌映射 $tau : [n+m] -> [n] times [m]$ 枚举的顶点 $(v_(tau_1(i)), w_(tau_2(i)))$ 张成的 $(n+m)$-单形中。对 $n+m$ 归纳，注意 $n+m <= 1$ 的情形平凡。考虑 $Delta^n times Delta^m$ 的点
$ (x, y) = (t_0 v_0 + dots.c + t_n v_n, s_0 w_0 + dots.c + s_m w_m). $
若 $t_n <= s_m$，可把它写成
$ t_n(v_n, w_m) + (t_0 v_0 + dots.c + t_(n-1) v_(n-1), s_0 w_0 + dots.c + (s_m - t_n) w_m) = t_n(v_n, w_m) + (x', y'). $
此时令 $tau(n+m) = (n, m)$，$tau(n+m-1) = (n-1, m)$。注意若 $t_n = s_m = 1$，则 $(x, y) = (v_n, w_m)$，显然在 $phi$ 的像中。因此假设 $t_n < 1$。点
$ (x'', y'') := 1/(1 - t_n) (x', y') $
位于由顶点 $(v_i, w_j)$（$i = 0, dots.c, n-1$，$j = 0, dots.c, m$）张成的单形乘积 $Delta^(n-1) times Delta^m$ 中。由归纳假设，存在洗牌映射 $tau' : [n+m-1] -> [n-1] times [m]$ 使 $|tau'|$ 的像包含 $(x'', y'')$。换言之，存在系数 $r_i$ 满足 $sum_i r_i = 1$ 使得
$ (x'', y'') = sum_(i=0)^(n+m-1) r_i (v_(tau'_1(i)), w_(tau'_2(i))). $
把 $tau$ 的定义延拓为对 $i <= n+m-1$ 令 $tau(i) = tau'(i)$。则
$ (x, y) = t_n(v_n, w_m) + (1 - t_n) sum_(i=0)^(n+m-1) r_i (v_(tau'_1(i)), w_(tau'_2(i))) = sum_(i=0)^(n+m) r'_i (v_(tau_1(i)), w_(tau_2(i))), $
其中 $i < n+m$ 时 $r'_i = (1 - t_n) r_i$，$r'_(n+m) = t_n$，证明 $(x, y)$ 在 $phi$ 的像中。若 $t_n > s_m$，则令 $tau(n+m-1) = (n, m-1)$ 并类似处理。
])

本节以几何实现保持乘积的一个著名推论结束：

#cor("2.9", [
考虑小范畴之间的函子 $F, G : cal(C) -> cal(D)$ 及其间的自然变换 $nu : F -> G$。则 $nu$ 诱导相应分类空间映射之间的同伦
$ |N nu| : Delta^1 times B cal(C) -> B cal(D). $
])

#pf([
自然变换 $nu$ 可视为函子
$ nu : (0 -> 1) times cal(C) -> cal(D), $
应用神经函子（它作为右伴随保持乘积）得到
$ N nu : Delta[1] times N cal(C) -> N cal(D). $
应用几何实现并利用它保持乘积，得到映射
$ |N nu| : Delta^1 times B cal(C) -> B cal(D). $
])

特别地，考虑伴随对函子的单位与余单位，得到：

#cor("2.10", [
范畴 $cal(C)$ 与 $cal(D)$ 之间的伴随对函子诱导分类空间 $B cal(C)$ 与 $B cal(D)$ 之间的同伦等价。
])

#sec("2.6　单纯空间与双单纯集")

如 2.2 节开头所述，可以在任何范畴 $cal(E)$ 中把单纯对象定义为函子 $Delta^op -> cal(E)$。$cal(E)$ 为空间范畴或单纯集范畴本身的情形在文献中经常出现，我们需要为这些情形准备一些一般事实与构造。

#subsec("2.6.1　单纯空间")

单纯空间是函子 $X : Delta^op -> "Top"$。换言之，$X$ 是装备了每个 $X_n$ 上拓扑的单纯集，使得所有面映射 $d_i : X_n -> X_(n-1)$ 与退化映射 $s_j : X_(n-1) -> X_n$ 连续。连同其间自然变换，它们构成范畴，记作 $"sTop"$。

例如，若 $X$ 是单纯集，$T$ 是拓扑空间，可定义单纯空间 $X ⊗ T$：令
$ (X ⊗ T)_n = X_n times T, $
给 $X_n$ 离散拓扑、$X_n times T$ 乘积拓扑，并以显然方式定义面与退化映射。

第二个例子（也许是最重要的之一）如下。若 $G$ 是拓扑群，其神经 $N G$ 自然是单纯空间。回忆 2.4 节中作为单纯集它由 $(N G)_n = G^n$ 定义，现在可给它装备乘积拓扑。其面与退化映射为
$ d_i(g_1, dots.c, g_n) = cases(
  (g_2, dots.c, g_n) & "若" i = 0,
  (g_1, dots.c, g_(i+1) g_i, dots.c, g_n) & "若" 0 < i < n,
  (g_0, dots.c, g_(n-1)) & "若" i = n,
) $
以及
$ s_j(g_1, dots.c, g_(n-1)) = (g_1, dots.c, g_j, 1, g_(j+1), dots.c, g_(n-1)). $
对单纯空间 $X$，可以完全按单纯集的同一公式定义其几何实现 $|X|$，仍把它描述为
$ ⨿_(n >= 0) X_n times Delta^n $
的商空间，只是现在每个 $X_n$ 是拓扑空间（而非仅是集合）。这样得到函子
$ |dot| : "sTop" -> "Top", $
它仍保持余极限。在上面第一个例子中，对单纯集 $X$ 与拓扑空间 $T$，有
$ |X ⊗ T| ≃ |X| times T. $
对第二个例子中的拓扑群 $G$，定义
$ B G := |N(G)|, $
即 $G$ 的分类空间。

这个实现函子的同伦性质已在文献中广泛讨论，我们将在第 8 章论及其某些方面。

#subsec("2.6.2　双单纯集")

双单纯集是单纯集范畴中的单纯对象，即函子 $X : Delta^op -> "sSets"$，或等价地函子
$ X : (Delta times Delta)^op -> "Sets". $
于是这样的 $X$ 由一族集合 $X_(p, q)$（$p, q >= 0$）连同“水平”与“竖直”的面、退化映射给出：
$ X_(p, q) -> X_(p-1, q), quad X_(p, q) -> X_(p, q-1), quad X_(p-1, q) -> X_(p, q), quad X_(p, q-1) -> X_(p, q). $
这些水平与竖直运算应满足单纯恒等式，同时水平与竖直运算彼此交换。例如
$ d_i^h d_j^h = d_(j-1)^h d_i^h quad (i < j), quad d_i^h d_j^v = d_j^v d_i^h, quad "等等。" $
双单纯集及其间自然变换构成范畴，记作 $"bisSets"$。应用 2.4 节关于预层范畴的一般事实，对角函子
$ delta : Delta -> Delta times Delta $
诱导三重伴随函子
$ "sSets" <-- "bisSets", quad delta_! : "sSets" -> "bisSets", quad delta^* : "bisSets" -> "sSets", quad delta_* : "bisSets" -> "sSets". $
函子 $delta^*$ 通常称为对角，对双单纯集 $X$ 给出
$ (delta^* X)_n = X_(n, n). $
函子 $delta_!$ 本质上由它保持余极限并按 $delta$ 把可表对象送到可表对象唯一确定。若记
$ Delta[p, q] = (Delta times Delta)(-, ([p], [q])) $
为 $([p], [q]) in Delta times Delta$ 表示的双单纯集，则
$ delta_! Delta[n] = Delta[n, n]. $
任何两个单纯集 $X$ 与 $Y$ 通过
$ (X ⊠ Y)_(p, q) := X_p times Y_q $
定义其外积（external product）双单纯集 $X ⊠ Y$。例如可表双单纯集 $Delta[p, q] = Delta[p] ⊠ Delta[q]$ 就是这种外积。注意 $delta^*$ 把外积送到通常乘积，即
$ delta^*(X ⊠ Y) = X times Y. $
任何双单纯集 $X$ 产生两个单纯空间，分别由水平与竖直方向的几何实现得到。水平方向的是
$ |X|_q^((h)) = |X_(bullet, q)|, $
对每个固定 $q$ 取第 $q$ 行的几何实现；竖直方向的是
$ |X|_p^((v)) = |X_(p, bullet)|, $
类似地由列的实现得到。接着可以再实现这些单纯空间，得到空间
$ ||X|^((h))_bullet| quad "与" quad ||X|^((v))_bullet|. $
一个简单而有用的观察是：这两个空间自然同胚，并且与第三种“实现” $X$ 的方式——取对角的几何实现——一致。我们把这个结果记录如下：

#prop("2.11", [
有自然同胚
$ ||X|^((h))_bullet| ≃ |delta^* X| ≃ ||X|^((v))_bullet|. $
])

#pf([
注意涉及的三个函子都是保持余极限的函子 $"bisSets" -> "Top"$，因此只需证明它们在可表对象上自然同构，即对 $Delta[p, q]$ 有自然同胚
$ ||Delta[p, q]|^((h))_bullet| ≃ |delta^* Delta[p, q]| ≃ ||Delta[p, q]|^((v))_bullet|. $
回忆 $Delta[p, q] = Delta[p] ⊠ Delta[q]$。但对一般单纯集 $Y$ 与 $Z$ 有自然等同
$ |Y ⊠ Z|^((v)) = Y ⊗ |Z| quad "与" quad |Y ⊠ Z|^((h)) = |Y| ⊗ Z, $
故由本节开头的观察也有
$ ||Y ⊠ Z|^((v))| = |Y| times |Z| quad "与" quad ||Y ⊠ Z|^((h))| = |Y| times |Z|. $
最后，由几何实现保持乘积，
$ |delta^*(Y ⊠ Z)| = |Y times Z| ≃ |Y| times |Z|. $
令 $Y = Delta[p]$、$Z = Delta[q]$ 即得结论。
])

对双单纯集 $X$，有时记 $||X||$ 为 $|delta^* X|$，称为 $X$ 的几何实现。上述观察在考察单纯群的分类空间时有用。这样的单纯群当然是函子 $G : Delta^op -> "Gp"$，或等价地是每个 $G_n$ 上有群结构且 $G$ 的面、退化映射都是群同态的单纯集。取每个 $G_n$（把群视为单对象范畴）的神经，得到双单纯集
$ N G_(p, q) = N(G_p)_q = underbrace(G_p times dots.c times G_p, q "次"), $
其分类空间是几何实现
$ B G = ||N G||. $
特别地，由上面命题，$B G$ 与拓扑群 $|G|$ 的分类空间一致。（注意 $|G|$ 确实从 $G$ 继承群结构，因为几何实现保持乘积。）

#sec("2.7　单纯范畴与单纯操作子")

我们在第 1 章遇到过拓扑范畴与拓扑操作子的若干例子。当在同伦理论中描述代数结构（例如 $n$ 重环路空间的 $cal(E)_n$-操作子），以及当希望通过 $W$-分解等手段描述“在相容同伦意义下”的结构时，这些概念自然出现。本节用单纯集替换拓扑空间，讨论所得概念。

#subsec("2.7.1　内部范畴与富集范畴、操作子")

对带拉回的范畴 $cal(E)$，有 $cal(E)$ 中内部范畴（或 $cal(E)$ 中范畴对象）的概念。这样的内部范畴 $cal(C)$ 由两个对象 $"ob"(cal(C))$ 与 $"ar"(cal(C))$——$cal(C)$ 的“对象对象”与“箭头对象”——以及域、余域、恒等态射与复合的结构映射给出，整体构成 $cal(E)$ 中形如
$ "ar"(cal(C)) times_("ob"(cal(C))) "ar"(cal(C)) -> "ar"(cal(C)) ⇉ "ob"(cal(C)) $
的图表，满足通常的范畴等式。两个这样的内部范畴之间的态射 $f : cal(C) -> cal(D)$（也称内部函子）由两个满足通常等式的态射 $f_("ob") : "ob"(cal(C)) -> "ob"(cal(D))$ 与 $f_("ar") : "ar"(cal(C)) -> "ar"(cal(D))$ 组成。这样得到 $cal(E)$ 中内部范畴的范畴。

每个这样的内部范畴 $cal(C)$ 借助 $cal(E)$ 中的拉回产生 $cal(E)$ 中的单纯对象 $N cal(C)$，即其神经：对 $n >= 1$ 令
$ N cal(C)_n := underbrace("ar"(cal(C)) times_("ob"(cal(C))) dots.c times_("ob"(cal(C))) "ar"(cal(C)), n "次"), $
并令 $N cal(C)_0 := "ob"(cal(C))$。

密切相关的是 $cal(E)$-富集范畴（简记 $cal(E)$-范畴）的概念。$cal(E)$-范畴 $cal(C)$ 由一族对象 $"ob"(cal(C))$ 以及任意两个对象 $x, y$ 对应的 $cal(E)$ 对象 $cal(C)(x, y)$（从 $x$ 到 $y$ 的“箭头对象”）组成。此外还有复合结构映射
$ cal(C)(y, z) times cal(C)(x, y) -> cal(C)(x, z) $
以及恒等映射 $1 -> cal(C)(x, x)$，其中 $1$ 表示 $cal(E)$ 的终对象。这样的 $cal(E)$-范畴之间态射 $f : cal(C) -> cal(D)$ 由一个映射 $f : "ob"(cal(C)) -> "ob"(cal(D))$ 以及对每个 $x, y in "ob"(cal(C))$ 的 $cal(E)$ 中态射 $cal(C)(x, y) -> cal(D)(f(x), f(y))$ 组成，与复合、恒等相容。这样得到 $cal(E)$-范畴的范畴。

按我们刚才的描述，富集范畴概念比内部范畴概念限制更强：若 $cal(E)$ 有余积且余积对乘积分配，则可以把富集范畴 $cal(C)$ 视为内部范畴，其对象对象是由集合 $"ob"(cal(C))$ 索引的终对象副本之余积。另一方面，富集范畴的定义只用到乘积而非拉回，事实上当 $cal(E)$ 是任意幺半范畴时也有意义：定义中只需把乘积与终对象替换为幺半结构的张量积与单位。

完全相同的二分也适用于操作子。对带拉回的 $cal(E)$，有 $cal(E)$ 中内部操作子 $P$ 的概念，它由颜色对象 $C$ 以及对每个 $n >= 0$ 的运算对象 $P_n$ 给出。结构映射为 $P_n -> C^n times C$（域与余域）、对称群 $Sigma_n$ 在 $P_n$ 上的作用，以及单位与复合映射
$ P_n times_(C^n) (P_(k_1) times dots.c times P_(k_n)) -> P_(k_1 + dots.c + k_n), quad C -> P_1, $
满足留给读者写出的等式。

另一方面，富集于 $cal(E)$ 的操作子 $P$（或更简单地 $cal(E)$-操作子）由颜色集 $C$ 以及每个颜色序列 $(c_1, dots.c, c_n; c)$ 对应的 $cal(E)$ 对象 $P(c_1, dots.c, c_n; c)$ 组成，全都带有复合、对称性与单位结构映射，与第 1 章的操作子定义相似。

因此，当人们说拓扑或单纯操作子、范畴时，先验地不清楚指的是内部概念还是富集概念。本书中除非明确说明，总指富集概念，这也是文献中相当标准的用法；这与第 1 章使用“拓扑范畴”“拓扑操作子”一语一致。注意当对象对象是 $cal(E)$ 的终对象时（如拓扑或单纯群、幺半群、单色操作子），歧义消失。

#rem("2.12", [
“单纯范畴”的另一可能解释是 $"Cat"$ 中的单纯对象。留给读者验证，这本质上等同于内部于单纯集的范畴。
])

#subsec("2.7.2　单纯范畴")

按上面的约定，单纯范畴 $cal(C)$ 由对象集 $"ob"(cal(C))$ 以及任意两个对象 $x, y in "ob"(cal(C))$ 的从 $x$ 到 $y$ 的箭头单纯集 $cal(C)(x, y)$ 给出。此外有恒等元 $"id"_x in cal(C)(x, x)_0$ 以及复合映射 $cal(C)(y, z) times cal(C)(x, y) -> cal(C)(x, z)$。这些结构映射的等式归结为：对每个固定 $n$，有一个范畴 $cal(C)_n$，它们都有相同的对象集 $"ob"(cal(C))$，且各 $cal(C)_n$ 之间的面、退化算子在对象上是恒等。以如上定义的单纯范畴态射，得到范畴，记作 $"sCat"$。

单纯范畴的神经给出双单纯集 $N cal(C)$，其中对 $q > 0$，
$ N cal(C)_(p, q) = N(cal(C)_p)_q = ⨿_(x_0, dots.c, x_q) cal(C)_p(x_0, x_1) times dots.c times cal(C)_p(x_(q-1), x_q), $
而
$ N cal(C)_(p, 0) = "ob"(cal(C)_p) = "ob"(cal(C)), $
即这个双单纯集的底行是常值的（或离散的）。另一个相关构造是：取所有箭头对象的几何实现 $|cal(C)(x, y)|$，得到拓扑范畴 $|cal(C)|$。（它自然仍是范畴的原因同样是几何实现保持乘积。）可以显然地定义 $cal(C)$ 的分类空间，并按两种方式表达它（参见命题 2.11）：
$ B cal(C) = ||N cal(C)|| ≃ |N(|cal(C)|)|. $

#subsec("2.7.3　Boardman–Vogt 分解")

对单纯范畴 $cal(C)$，可以完全按拓扑情形构造其 Boardman–Vogt 分解 $W cal(C)$，只是现在用可表的 $1$-单形 $Delta[1]$ 代替拓扑单位区间 $[0, 1]$。事实上，该构造本质上只用到 $[0, 1]$ 的元素 $0, 1$ 以及上确界运算 $or : [0, 1] times [0, 1] -> [0, 1]$。现在把它们替换为顶点 $0, 1 : Delta[0] -> Delta[1]$（分别对应于 $partial_1$ 与 $partial_0$），以及对应于取序对上下确界的偏序集映射 $or : [1] times [1] -> [1]$ 的映射
$ or : Delta[1] times Delta[1] -> Delta[1]. $
因为这确实是我们所需要的全部结构，我们将稍微更一般地讨论 $W$-分解，即相对于任意区间对象。

对我们而言，区间对象是一个单纯集 $I$，连同映射
$ + : Delta[0] -> I quad "与" quad - : Delta[0] -> I $
以及一个结合运算 $or : I times I -> I$，其中 $-$ 是单位，$+$ 是吸收元，即 $x or + = + = + or x$。也可以在更一般的幺半范畴中定义这样的区间（并执行本节的大部分讨论），但我们仍停留在相对显式的单纯集背景。我们想到的最重要的区间例子如下：

#ex("2.13", [
(i) 可表单纯集 $Delta[1]$，取 $- = 0$、$+ = 1$，$or$ 为上确界，如上所述。

(ii) 上一例的反序：仍有 $I = Delta[1]$，但现在取 $- = 1$、$+ = 0$，$or$ 取下确界而非上确界。

(iii) “自由同构”的神经 $J$。确切地说，记 $cal(J)$ 为对象为 $- $ 与 $+$　并带有满足 $t s = "id"_+$、$s t = "id"_-$ 的态射 $t : - -> +$、$s : + -> -$ 的范畴。于是 $cal(J)$ 由两个对象及其间一个同构组成。定义 $J = N cal(J)$。$J$ 的几何实现同胚于无穷维球面。事实上，对每个 $n >= 0$，$J$ 有两个非退化 $n$-单形，由长度为 $n$ 的交替序列 $s t s dots.c$ 与 $t s t dots.c$ 给出。因此 $|J|$ 有每个维数恰有两个胞腔的 CW 结构。于是显然 $|J|^((0)) = S^0$，更一般地（由归纳）$|J|^((n))$ 是带其“赤道”胞腔结构（即由两个沿公共边界 $S^(n-1)$ 粘合的闭 $n$-胞腔组成）的 $n$-球面 $S^n$。像 $Delta[1]$ 一样把 $J$ 做成区间对象：令 $- = 0$、$+ = 1$ 并取上确界运算。这使显然包含 $Delta[1] -> J$ 成为区间态射。
])

现在详细描述单纯范畴 $W cal(C)$。其对象与 $cal(C)$ 相同。对 $cal(C)$ 的任意两个对象 $x, y$，把 $W cal(C)(x, y)$ 归纳构造为滤过的单纯集
$ W cal(C)(x, y)^((0)) subset.eq W cal(C)(x, y)^((1)) subset.eq dots.c, quad union_n W cal(C)(x, y)^((n)) = W cal(C)(x, y). $
从 $W cal(C)(x, y)^((0)) := cal(C)(x, y)$ 开始。每一步，$W cal(C)(x, y)^((n))$ 都将配备一个映射
$ ⨿_(x_1, dots.c, x_n) I^n times cal(C)(x, x_1) times dots.c times cal(C)(x_n, y) ->^(xi^((n))) W cal(C)(x, y)^((n)), $
它在 $n = 0$ 时为恒等。由 $W cal(C)(x, y)^((n-1))$ 与 $xi^((n-1))$，借助单纯集推出方形
$ A -> W cal(C)(x, y)^((n-1)), quad ⨿_(x_1, dots.c, x_n) I^n times cal(C)(x, x_1) times dots.c times cal(C)(x_n, y) ->^(xi^((n))) W cal(C)(x, y)^((n)) $
构造 $W cal(C)(x, y)^((n))$ 与映射 $xi^((n))$。这里 A 是左下角的单纯子集，由那些在 $I^n$ 的 $n$ 个位置之一取到 $-$ 或在某个位置 $cal(C)(x_i, x_(i+1))$ 取到 $cal(C)$ 的恒等箭头的元素组成。更明确地，A 是两类单纯子集的余积：第一类形如
$ I^(i-1) times Delta[0] times I^(n-i) times cal(C)(x, x_1) times dots.c times cal(C)(x_n, y), $
通过映射 $- : Delta[0] -> I$ 包含，并利用复合 $cal(C)(x_(i-1), x_i) times cal(C)(x_i, x_(i+1)) -> cal(C)(x_(i-1), x_(i+1))$ 以及显然等同 $I^(i-1) times Delta[0] times I^(n-i) ≃ I^(n-1)$ 映入 $W cal(C)(x, y)^((n-1))$，再与 $xi^((n-1))$ 复合。第二类子集形如
$ I^n times cal(C)(x, x_1) times dots.c times {"id"_(x_i)} times cal(C)(x_(i+1), x_(i+2)) times dots.c times cal(C)(x_n, y), $
通过映射
$ I^n ≃ I^(i-1) times I^2 times I^(n-i-1) ->^(id times or times id) I^(i-1) times I times I^(n-i-1) ≃ I^(n-1) $
映到 $I^(n-1) times cal(C)(x, x_1) times dots.c times cal(C)(x_i, x_(i+1)) times dots.c times cal(C)(x_n, y)$，再与 $xi^((n-1))$ 复合映入 $W cal(C)(x, y)^((n-1))$。

这一构造模仿拓扑情形中所作的等同，给出定义良好的单纯范畴 $W cal(C)$。$W cal(C)$ 中的复合由如下事实唯一确定：每个形如
$ (I^n times product_(i=0)^n cal(C)(x_i, x_(i+1))) times (I^m times product_(j=0)^m cal(C)(y_j, y_(j+1))) -> W cal(C)(x, y)^((n)) times W cal(C)(y, z)^((m)), $
$ I^n times I^m times product_(k=0)^(n+m+1) cal(C)(z_k, z_(k+1)) ->^(u times id) W cal(C)(x, z)^((n+m+1)), $
$ I^(n+m+1) times product_(k=0)^(n+m+1) cal(C)(z_k, z_(k+1)) ->^(xi^((n+m+1))) W cal(C)(x, z)^((n+m+1)) $
的图表交换，其中 $x_0 = x$，$x_(n+1) = y = y_0$，$y_(m+1) = z$；序列 $z_k$ 是序列 $x_0, dots.c, x_(n+1) = y_0, dots.c, y_(m+1)$；而
$ u : I^n times I^m ≃ I^n times Delta[0] times I^m -> I^n times I times I^m ≃ I^(n+m+1) $
在第 $(n+1)$ 个坐标插入 $+$。

#subsec("2.7.4　同伦相容神经")

与拓扑 Boardman–Vogt 分解一样，当 $cal(C)$ 是自由范畴
$ [n] = (0 -> 1 -> dots.c -> n) $
（视为离散单纯范畴）时，情形容易描述得多。本节取 $I = Delta[1]$，$- = 0$，$+ = 1$，如例 2.13(i)。明确地，$W[n]$ 与 $[n]$ 有相同对象，且对 $i <= j$，
$ W[n](i, j) = Delta[1]^(j-i-1), $
约定 $Delta[1]^(-1) = Delta[0]$。（与前面一样，启发式地把 $W[n]$ 中的箭头 $i -> j$ 看作虚拟复合 $i -> i+1 -> dots.c -> j-1 -> j$ 中对象 $i+1, dots.c, j-1$ 上的等待时间序列，因此有 $j-i-1$ 个等待时间。）复合
$ W[n](i, j) times W[n](j, k) -> W[n](i, k) $
由在适当位置插入 1 的映射给出：
$ Delta[1]^(j-i-1) times Delta[1]^(k-j-1) -> Delta[1]^(j-i-1) times Delta[0] times Delta[1]^(k-j-1) ->^(id times partial_0 times id) Delta[1]^(j-i-1) times Delta[1] times Delta[1]^(k-j-1) -> Delta[1]^(k-i-1). $
这一构造给出函子
$ W : Delta -> "sCat". $
由左 Kan 扩张的一般程序，它诱导伴随对
$ w_! : "sSets" <--> "sCat" : w^*. $
明确地，对单纯范畴 $cal(C)$，单纯集 $w^* cal(C)$ 由
$ w^* cal(C)_n = "Hom"(W[n], cal(C)) $
定义，其中 $"Hom"$ 是单纯范畴函子的集合。这个单纯集 $w^* cal(C)$ 称为 $cal(C)$ 的同伦相容神经。若 $cal(C)$ 恰是离散单纯范畴，则与通常神经 $N cal(C)$ 一致。左伴随 $w_!$ 由它保持余极限且在可表对象上与 $W$ 一致（即 $w_!(Delta[n]) = W[n]$）唯一确定（在同构意义下）。本书第二部分将解释这个伴随对在何意义上给出单纯集与单纯范畴同伦理论之间的等价。

#rem("2.14", [
伴随对 $(w_!, w^*)$ 在文献中通常记作 $(cal(C), N)$，但我们不使用这个记号。
])

#subsec("2.7.5　单纯操作子")

关于单纯范畴的讨论对单纯操作子有平行版本。单纯操作子 $P$ 由颜色集 $C$ 以及对每个颜色序列 $c_1, dots.c, c_n, c$ 一个单纯集 $P(c_1, dots.c, c_n; c)$ 给出，视为从 $c_1, dots.c, c_n$ 到 $c$ 的运算单纯集。此外有复合映射与对称群作用，以及每个颜色 $c$ 的单位 $q in P(c, c)_0$，与第 1 章讨论的集合和拓扑中的操作子情形类似。特别地，对每个单纯次数 $q$，有集合中的操作子 $P_q$，其颜色集仍为 $C$，运算集为 $P(c_1, dots.c, c_n; c)_q$。此外单纯面、退化算子分别给出操作子态射 $P_q -> P_(q-1)$ 与 $P_(q-1) -> P_q$。单纯操作子态射 $P -> Q$ 由 $P$、$Q$ 各自颜色集之间的函数 $phi : C -> D$ 以及一族单纯集态射（都仍记作 $phi$）
$ phi : P(c_1, dots.c, c_n; c) -> Q(phi(c_1), dots.c, phi(c_n); phi(c)), $
对 $P$ 的每个颜色序列 $c_1, dots.c, c_n, c$ 给出。这些态射须与复合、对称性与单位相容。另一种描述是把这样的态射看作一族集合中操作子态射 $phi_q : P_q -> Q_q$，关于面与退化算子对 $q$ 自然。这样得到单纯操作子范畴，记作 $"sOp"$。

由于几何实现保持乘积，每个这样的单纯操作子 $P$ 产生一个拓扑操作子，具有相同颜色集 $C$ 与运算空间 $|P(c_1, dots.c, c_n; c)|$。事实上，这定义函子
$ |dot| : "sOp" -> "Op"_"Top" $
（单纯操作子范畴与拓扑操作子范畴之间）。与上面关于单纯范畴的讨论相比，平行性似乎到此为止，因为我们手头还没有一个与范畴神经函子平行的操作子神经函子。这个空缺将在下一章填补，事实上它是本书的一大主题。

最后注意，任何单纯操作子 $P$ 当然“包含”一个单纯范畴 $j^* P$，其对象集为 $C$，从 $c$ 到 $d$ 的态射为单纯集 $P(c; d)$。反过来，任何单纯范畴 $cal(C)$ 都可以视为只含一元运算的单纯操作子（记作 $j_! cal(C)$），即除非 $n = 1$，$j_! cal(C)(c_1, dots.c, c_n; c)$ 为空的单纯操作子。这一程序容易看出定义伴随对
$ j_! : "sCat" <--> "sOp" : j^*. $

#subsec("2.7.6　Barratt–Eccles 操作子")

本节讨论单纯操作子的一个重要例子，即所谓的 Barratt–Eccles 操作子。与前面一样，对 $n >= 0$ 记 $Sigma_n$ 为 $n$ 个字母上的对称群。每个群 $G$（事实上每个幺半群）产生一个通常记作 $E G$ 的范畴，其对象为 $G$ 的元素，从 $g$ 到 $h$ 的箭头是满足 $g = h k$ 的元素 $k in G$。对群当然这个元素 $k$ 唯一，即 $k = h^(-1) g$。等价地，把 $G$ 视为以单对象 $ast$ 为对象、$G$ 的元素为态射的范畴，$E G$ 就是切片范畴 $G \/ ast$。于是对象 $ast$ 的恒等是 $E G$ 的终对象，因此其分类空间 $|N(E G)|$ 可缩。此外 $G$ 以显然方式（利用 $G$ 元素的乘法）从左侧作用在 $E G$ 上。显然这个作用是自由的。

单纯集 $N(E Sigma_n)$ 合在一起构成单色操作子，下面解释。我们通过先指定群同态
$ gamma : Sigma_n times Sigma_(k_1) times dots.c times Sigma_(k_n) -> Sigma_k $
（对每个 $n, k_1, dots.c, k_n >= 0$，$k = k_1 + dots.c + k_n$）来定义操作子复合映射。一种方式是把元素 $sigma in Sigma_n$ 看作置换矩阵，通过把 $sigma$ 的第 $i$ 列（第 $sigma(i)$ 行）中的 1 替换为置换矩阵 $tau_i$ 来定义 $gamma(sigma, tau_1, dots.c, tau_n)$。另一种方式是组合嵌入
$ "block" : Sigma_(k_1) times dots.c times Sigma_(k_n) -> Sigma_k, $
让 $Sigma_(k_i)$ 作用在集合 ${1, dots.c, k}$ 中第 $i$ 个长度为 $k_i$ 的“块”上，并与置换 $n$ 个块的同态 $Sigma_n -> Sigma_k$ 组合。若记
$ f : {1, dots.c, k} -> {1, dots.c, n} $
为把第 $i$ 块中每个元素送到数 $i$ 的映射，则把这同态记作 $f^* : Sigma_n -> Sigma_k$。于是映射 $gamma$ 可以描述为群 $Sigma_k$ 中的乘积：
$ gamma(sigma, tau_1, dots.c, tau_n) = f^* sigma dot "block"(tau_1, dots.c, tau_n) = "block"(tau_1, dots.c, tau_n) dot f^* sigma. $
现在映射 $N(E gamma)$ 给出所需的操作子复合。$Sigma_n$ 在 $E Sigma_n$ 上的作用如上所述，容易验证它们以所需方式与操作子复合相容。这样得到单纯与拓扑操作子 $"BE"_(Delta)$ 与 $"BE"_("Top")$，其中
$ "BE"_(Delta)(n) = N(E Sigma_n), quad "BE"_("Top")(n) = |N(E Sigma_n)|, $
称为（单纯与拓扑的）Barratt–Eccles 操作子。如已注意的，这是空间可缩且带自由 $Sigma_n$-作用的操作子。在这一点上它类似例 1.9 的小圆盘操作子 $cal(E)_infinity$。

#subsec("2.7.7　操作子的单纯 Boardman–Vogt 分解")

对单纯操作子 $P$，可以模仿拓扑操作子的拓扑 Boardman–Vogt 分解（如 1.7 节），构造单纯操作子 $W P$，并附带一个在颜色上为恒等的映射 $W P -> P$。向单纯情形的修改完全类似于 2.7.3 节对单纯范畴的 $W$-构造，只需用单形 $Delta[1]$ 替换拓扑单位区间。特别地，对颜色序列 $c_1, dots.c, c_n, c$，单纯集 $W P(c_1, dots.c, c_n; c)$ 是由单纯集 $W P(T)$ 的余积的商，索引 $T$ 遍历叶子编号、边用 $P$ 的颜色标记的平面树，使 $T$ 的叶子标以 $c_1, dots.c, c_n$（未必按此顺序），根标以 $c$。对这样的标号树 $T$，单纯集 $W P(T)$ 是乘积
$ product_(v in V(T)) P(v) times product_(e in "in"(T)) Delta[1], $
其中 $v$ 遍历顶点，$e$ 遍历内边，而 $P(v) = P(e_1, dots.c, e_n; e)$，$e_1, dots.c, e_n$ 是 $v$ 的输入边，$e$ 是其输出边。

本书后面将多次回到这个单纯 $W$-构造。目前注意，若 $P$ 只含一元运算（即是单纯范畴），这个 $W$-构造与 2.7.3 节的构造一致。回忆在那种情形 $W[n]$ 的描述比一般情形简单得多。对对应于树的自由操作子 $Omega(T)$ 也是如此，见 1.3 节。回忆 $Omega(T)$ 的颜色是 $T$ 的边，其运算由 $T$ 的顶点生成。Boardman–Vogt 分解 $W Omega(T)$ 的颜色仍是 $T$ 的边。对这样的边序列 $e_1, dots.c, e_n, e$，单纯集 $W Omega(T)(e_1, dots.c, e_n; e)$ 为空，除非存在 $T$ 的以 $e_1, dots.c, e_n$ 为叶子、以 $e$ 为根的子树 $S$。此时
$ W Omega(T)(e_1, dots.c, e_n; e) = product_(s in "in"(S)) Delta[1], $
乘积现在遍历 $S$ 的内边 $s$。$W Omega(T)$ 中的操作子复合由嫁接子树定义，现在给嫁接处沿着的边插入长度 1，与拓扑情形完全一样。

人们期望这一构造产生单纯操作子的“同伦相容神经”。在下一章为操作子神经找到适当语境之后，事实确实如此。

#heading(level: 2, numbering: none, outlined: true, bookmarked: true)[历史注记]

单纯集是作为以组合方式描述拓扑空间同伦性质的工具而被引入的。单纯集（当时称为完全半单纯复形）的第一个定义出现在 Eilenberg–Zilber 1950 年的论文 [54] 中。此后不久发展出大部分基础理论；Moore 在 1954–1955 年 Séminaire Henri Cartan 的讲义、他的综述论文 [118]，以及 Kan 的早期工作 [96, 97, 98] 都是经典文献。这些包括从单纯观点看同伦论的基础（如同伦群与纤维化）；其中很多内容将出现在本书第 5 章与第 7 章。标准教科书参考文献有 1960 年代 Gabriel–Zisman [61]、Lamotke [101] 与 May [111] 的著作。Curtis [47] 也对这一时期的工作给出了很有用的综述。

上述文献都聚焦于单纯集在拓扑空间同伦理论中的应用。焦点转向一般单纯对象及其应用稍晚才出现。单纯技术在代数问题上的应用也许最著名地由 Quillen [123, 126] 关于交换环的（上）同调与高等代数 K 理论的工作推动。本章定义的单纯范畴在 1980 年代 Dwyer–Kan [51, 50] 的工作中变得重要。较新的 Goerss–Jardine [69] 单纯同伦理论教科书包含了其中一些发展。

本章还引入了同伦相容神经，它从单纯范畴产生一个单纯集。这一构造最早出现在 Vogt [139] 关于空间的同伦相容图表的工作中，建立在它与 Boardman 早期关于同伦相容代数结构的工作 [21] 之上。Cordier [45] 系统研究了同伦相容神经的单纯版本，并把它与 Dwyer–Kan 关于单纯范畴的工作联系起来。我们刚描述的 Barratt–Eccles 操作子源自 [10]。
