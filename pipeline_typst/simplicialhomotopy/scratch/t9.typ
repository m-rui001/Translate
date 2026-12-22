#import "../template.typ": *
$ gamma : Sigma_n times Sigma_(k_1) times dots.c times Sigma_(k_n) -> Sigma_k $
（对每个 $n, k_1, dots.c, k_n >= 0$，$k = k_1 + dots.c + k_n$）来定义操作子复合映射。一种方式是把元素 $sigma in Sigma_n$ 看作置换矩阵，通过把 $sigma$ 的第 $i$ 列（第 $sigma(i)$ 行）中的 1 替换为置换矩阵 $tau_i$ 来定义 $gamma(sigma, tau_1, dots.c, tau_n)$。另一种方式是组合嵌入
$ "block" : Sigma_(k_1) times dots.c times Sigma_(k_n) -> Sigma_k, $
让 $Sigma_(k_i)$ 作用在集合 ${1, dots.c, k}$ 中第 $i$ 个长度为 $k_i$ 的“块”上，并与置换 $n$ 个块的同态 $Sigma_n -> Sigma_k$ 组合。若记
$ f : {1, dots.c, k} -> {1, dots.c, n} $
为把第 $i$ 块中每个元素送到数 $i$ 的映射，则把这同态记作 $f^* : Sigma_n -> Sigma_k$。于是映射 $gamma$ 可以描述为群 $Sigma_k$ 中的乘积：
$ gamma(sigma, tau_1, dots.c, tau_n) = f^* sigma dot "block"(tau_1, dots.c, tau_n) = "block"(tau_1, dots.c, tau_n) dot f^* sigma. $
现在映射 $N(E gamma)$ 给出所需的操作子复合。$Sigma_n$ 在 $E Sigma_n$ 上的作用如上所述，容易验证它们以所需方式与操作子复合相容。这样得到单纯与拓扑操作子 $"BE"_Delta$ 与 $"BE"_"Top"，其中
$ "BE"_Delta(n) = N(E Sigma_n), quad "BE"_"Top"(n) = |N(E Sigma_n)|, $
称为（单纯与拓扑的）Barratt–Eccles 操作子。如已注意的，这是空间可缩且带自由 $Sigma_n$-作用的操作子。在这一点上它类似例 1.9 的小圆盘操作子 $cal(E)_infinity$。

#subsec("2.7.7　操作子的单纯 Boardman–Vogt 分解")

对单纯操作子 $P$，可以模仿拓扑操作子的拓扑 Boardman–Vogt 分解（如 1.7 节），构造单纯操作子 $W P$，并附带一个在颜色上为恒等的映射 $W P -> P$。向单纯情形的修改完全类似于 2.7.3 节对单纯范畴的 $W$-构造，只需用单形 $Delta[1]$ 替换拓扑单位区间。特别地，对颜色序列 $c_1, dots.c, c_n, c$，单纯集 $W P(c_1, dots.c, c_n; c)$ 是由单纯集 $W P(T)$ 的余积的商，索引 $T$ 遍历叶子编号、边用 $P$ 的颜色标记的平面树，使 $T$ 的叶子标以 $c_1, dots.c, c_n$（未必按此顺序），根标以 $c$。对这样的标号树 $T$，单纯集 $W P(T)$ 是乘积
$ product_(v in V(T)) P(v) times product_(e in "in"(T)) Delta[1], $
其中 $v$ 遍历顶点，$e$ 遍历内边，而 $P(v) = P(e_1, dots.c, e_n; e)$，$e_1, dots.c, e_n$ 是 $v$ 的输入边，$e$ 是其输出边。

本书后面将多次回到这个单纯 $W$-构造。目前注意，若 $P$ 只含一元运算（即是单纯范畴），这个 $W$-构造与 2.7.3 节的构造一致。回忆在那种情形 $W[n]$ 的描述比一般情形简单得多。对对应于树的自由操作子 $Omega(T)$ 也是如此，见 1.3 节。回忆 $Omega(T)$ 的颜色是 $T$ 的边，其运算由 $T$ 的顶点生成。Boardman–Vogt 分解 $W Omega(T)$ 的颜色仍是 $T$ 的边。对这样的边序列 $e_1, dots.c, e_n, e$，单纯集 $W Omega(T)(e_1, dots.c, e_n; e)$ 为空，除非存在 $T$ 的以 $e_1, dots.c, e_n$ 为叶子、以 $e$ 为根的子树 $S$。此时
$ W Omega(T)(e_1, dots.c, e_n; e) = product_(s in "in"(S)) Delta[1], $
乘积现在遍历 $S$ 的内边 $s$。$W Omega(T)$ 中的操作子复合由嫁接子树定义，现在给嫁接处沿着的边插入长度 1，与拓扑情形完全一样。
