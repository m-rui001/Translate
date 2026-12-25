#import "../template.typ": *
#import "../figures.typ": *

== 第 32 章　绝热优化成功的一个例子

=== 32.1　绝热优化成功的一个例子

在本讲中，我们描述一个可通过绝热优化在多项式时间内求最小值的简单函数示例 [48]。

==== 32.1.1　一致环

考虑排列在环上的 $n$ 个比特 $z_1,z_2,dots,z_n$。对于每一对相邻比特，我们加入一个子句，当且仅当这两个比特相同时该子句得到满足。这个实例恰好有两个满足赋值，即所有比特都一致的赋值：$z_1=z_2=dots=z_n=0$ 和 $z_1=z_2=dots=z_n=1$。不过，尽管它并不构成计算上的挑战，研究绝热优化在这个简单“问题”上的表现仍然很有意思。

对全部 $n$ 个子句求和，代价函数为

#eqn("32.1")[$ h(z)=sum_(j=1)^n (1-delta_(z_j,z_(j+1))) $]

#eqn("32.2")[$ h(z)=sum_(j=1)^n (1-(2z_j-1)(2z_(j+1)-1))/2 $]

其中我们约定 $z_(n+1):=z_1$。因此，问题哈密顿量可以用泡利算子写成

#eqn("32.3")[$ H_P:=sum_z h(z)|z⟩⟨z| $]

#eqn("32.4")[$ H_P=1/2 sum_(j=1)^n (1-sigma_z^(j)sigma_z^(j+1)) $]

其中我们类似地约定 $sigma_z^(n+1):=sigma_z^(1)$。为了制备 $H_P$ 的基态，我们将从 $x$ 方向的磁场（即超立方体的邻接矩阵）出发进行线性插值，得到

#eqn("32.5")[$ H(s)=-(1-s)sum_(j=1)^n sigma_x^(j)+s/2 sum_(j=1)^n (1-sigma_z^(j)sigma_z^(j+1)). $]

为了理解所得绝热算法的表现，我们希望计算能隙

该哈密顿量的能隙 $Delta(s)$ 随 $s$ 变化。严格来说，这个能隙为零，因为最终的基态是简并的：二维子空间 $"张成"{|0 dots 0⟩, |1 dots 1⟩}$ 中的任何态能量都为零。不过，注意到该哈密顿量与算子

#eqn("32.6")[$ G := product_(j=1)^n sigma_x(j), $]

对易，并且初态 $|S⟩$（其中 $S = {0,1}^n$）是 $G$ 的特征态，特征值为 $+1$。演化完全发生在 $G$ 的 $+1$ 特征子空间内，因此我们可以只关注这个子空间。于是，令 $Delta(s)$ 表示 $H(s)$ 的基态与 $G$ 的 $+1$ 特征子空间中第一激发态之间的能隙。对于从 $|S⟩$ 出发的绝热演化而言，这才是相关的能隙；其最终目标是制备 $H_P$ 在 $G=+1$ 子空间中的唯一基态，即 GHZ 态

#eqn("32.7")[$ frac(|0 dots 0⟩ + |1 dots 1⟩, sqrt(2)) . $]

在计算基中测量该态，将得到这 $n$ 个比特的两个满足赋值之一，每个赋值出现的概率均为 $1/2$。

哈密顿量 (32.5) 在统计力学中广为人知，被称为横向磁场中的铁磁伊辛模型。它可以用约旦–维格纳变换对角化，下面我们介绍这一变换。

==== 32.1.2　约旦–维格纳变换：从自旋到费米子

约旦–维格纳变换是一种将一维自旋系统映射为自由费米子系统的方法。确定所得无相互作用费米子系统的能谱只需对一个 $n times n$ 矩阵对角化，而确定一般 $n$ 自旋系统的能谱则需要对一个 $2^n times 2^n$ 矩阵对角化。因此，约旦–维格纳变换表明一维自旋系统特别简单，并为分析这类系统提供了有力工具。

我们将重点讨论横向磁场中的一维伊辛自旋系统，其中最近邻耦合和磁场可以随格点任意变化。换言之，

$ H = -sum_(j=1)^n J_j sigma_z(j) sigma_z(j+1) - sum_(j=1)^n h_j sigma_x(j). $

#eqn("32.8")[$ H = sum_(i=1)^n J_i sigma_z^(i) sigma_z^(i+1) + sum_(i=1)^n h_i sigma_x^(i) $]

其中实数 $J_i$ 和 $h_i$ 取某些值。我们可以采用周期边界条件（将 $sigma_z^(n+1)$ 与 $sigma_z^(1)$ 等同起来），也可以采用开放边界条件（令 $J_n=0$）。

约旦-维格纳变换由如下定义给出：

#eqn("32.9")[$ a_j := sigma_x^(1) sigma_x^(2) dots.c sigma_x^(j-1) tilde(sigma)_-^(j) 1^(j+1) dots.c 1^(n) $]

它最终将对应于一个费米子湮灭算子。其中，我们在 $x$ 基下定义了自旋升降算子：

#eqn("32.10")[$ tilde(sigma)_± := R (sigma_x ∓ i sigma_y)/2 R $]

#eqn("32.11")[$ = #sym.bar.v#box[∓]chevron.r chevron.l#box[$plus.minus$]#sym.bar.v $]

这里

#eqn("32.12")[$ R := 1/sqrt(2) mat(1, 1; 1, -1) $]

是阿达玛变换，而 $#sym.bar.v#box[$plus.minus$]chevron.r := (|0⟩ ± |1⟩) \/ sqrt(2)$ 是 $sigma_x$ 的特征向量。

为了看出 $a_j$ 对应于费米子湮灭算子，我们注意到 $a_j$ 和

#eqn("32.13")[$ a_j^dagger = sigma_x^(1) sigma_x^(2) dots.c sigma_x^(j-1) tilde(sigma)_+^(j) 1^(j+1) dots.c 1^(n) $]

满足费米子反对易关系。特别地，令

#eqn("32.14")[$ {A,B} := A B + B A $]

表示反对易子。当 $j<k$ 时，我们有

#eqn("32.15")[$ {a_j,a_k} = {tilde(sigma)_-^(j),sigma_x^(j)} sigma_x^(j+1) dots.c sigma_x^(k-1) tilde(sigma)_-^(k) = 0 $]

以及

#eqn("32.16")[$ {a_j,a_k^dagger} = {tilde(sigma)_-^(j),sigma_x^(j)} sigma_x^(j+1) dots.c sigma_x^(k-1) tilde(sigma)_+^(k) = 0. $]

另一方面，当 $j=k$ 时，我们有

#eqn("32.17")[$ {a_j,a_j} = {tilde(sigma)_-^(j), tilde(sigma)_-^(j)} = 2(#sym.bar.v#box[+]chevron.r chevron.l#box[−]#sym.bar.v #sym.bar.v#box[+]chevron.r chevron.l#box[−]#sym.bar.v)^(j) = 0 $]

以及

#eqn("32.18")[$ {a_j,a_j^dagger} = {tilde(sigma)_-^(j), tilde(sigma)_+^(j)} = (#sym.bar.v#box[+]chevron.r chevron.l#box[−]#sym.bar.v #sym.bar.v#box[−]chevron.r chevron.l#box[+]#sym.bar.v + #sym.bar.v#box[−]chevron.r chevron.l#box[+]#sym.bar.v #sym.bar.v#box[+]chevron.r chevron.l#box[−]#sym.bar.v)^(j) = 1. $]

由此，我们得到费米子的反对易关系

#eqn("32.19")[$ {a_j,a_k}=0 $]

#eqn("32.20")[$ {a_j,a_k^dagger}=delta_(j,k). $]

为了将 $H$ 费米子化，我们需要用费米子算符表示 $sigma_x^(j)$ 和 $sigma_z^(j)sigma_z^(j+1)$。关键在于，尽管各个 $a_j$ 和 $a_j^dagger$ 都是高度非局域的自旋算符，但它们的某些局域组合对应于局域自旋算符，反之亦然。对于磁场项，我们有

#eqn("32.21")[$ a_j^dagger a_j=tilde(sigma)_+^(j)tilde(sigma)_-^(j) $]

#eqn("32.22")[$ =(|−⟩⟨−|)^(j) $]

#eqn("32.23")[$ =1/2(1-sigma_x^(j)), $]

因此

#eqn("32.24")[$ sigma_x^(j)=1-2a_j^dagger a_j $]

#eqn("32.25")[$ =a_j a_j^dagger-a_j^dagger a_j. $]

对于伊辛耦合项，我们有（其中 $j=1,2,dots,n-1$）

#eqn("32.26")[$ (a_j^dagger-a_j)(a_(j+1)^dagger+a_(j+1))=(tilde(sigma)_+^(j)-tilde(sigma)_-^(j))sigma_x^(j)(tilde(sigma)_+^(j+1)+tilde(sigma)_-^(j+1)) $]

#eqn("32.27")[$ =sigma_z^(j)sigma_z^(j+1). $]

如果希望采用周期性边界条件，并包含算符 $sigma_z^(n)sigma_z^(1)$，那么就必须对它单独处理。我们有

#eqn("32.28")[$ (a_n^dagger-a_n)(a_1^dagger+a_1)=product_(j=1)^(n-1)sigma_x^(j)(tilde(sigma)_+^(n)-tilde(sigma)_-^(n))(tilde(sigma)_+^(1)+tilde(sigma)_-^(1)) $]

#eqn("32.29")[
  $ (a_n^dagger-a_n)(a_1^dagger+a_1)
    = i product_(j=1)^(n-1) sigma_x^(j) sigma_y^(n) sigma_z^(1)
    = -G sigma_z^(n) sigma_z^(1) $
]

其中，$G$ 是式 (32.6) 中定义的自旋翻转算子。由于 $sigma_x$ 与 $sigma_z$ 反对易，算子 $G$ 与每个伊辛耦合项对易，因而也与任何形如式 (32.8) 的 $H$ 对易。因此，为了求得 $H$ 的谱，只需分别确定 $G=+1$ 和 $G=-1$ 两个子空间中的谱。

注意到，由于 $sigma_x=(-1)^(1/2(1-sigma_x))$，我们可以写成

#eqn("32.30")[
  $ G=(-1)^(sum_(j=1)^n 1/2(1-sigma_x^(j))) $
]

#eqn("32.31")[
  $ G=(-1)^(sum_(j=1)^n a_j^dagger a_j). $
]

因此，$G=+1$ 和 $G=-1$ 两种情形分别对应于占据的费米子模式数为偶数或奇数的情形。

总体而言，Jordan-Wigner 变换给出

#eqn("32.32")[
  $ H=sum_(i=1)^n J'_i (a_i^dagger-a_i)(a_(i+1)^dagger+a_(i+1))
    -sum_(i=1)^n h_i(a_i^dagger a_i-a_i a_i^dagger) $
]

其中 $a_(n+1):=a_1$，并且

#eqn("32.33")[
  $ J'_i:=cases(
    J_i & i in {1, dots, n-1},
    -G J_n & i=n
  ) $
]

由于这个哈密顿量关于费米子算子是二次的，它对应于一个由 $n$ 个自由费米子组成的系统。现在剩下的任务是对这样的哈密顿量进行对角化。

=== 32.2　自由费米子系统的对角化

考虑最一般的二次费米子哈密顿量，

#eqn("32.34")[
  $ H=sum_(j,k=1)^n (mu_(j,k)a_j^dagger a_k+nu_(j,k)a_j a_k)+"h.c." $
]

利用费米子反对易关系 (32.19) 和 (32.20)，我们可以将这个哈密顿量改写为

#eqn("32.35")[$ H = a^dagger mat(mu, nu; -nu^*, -mu^*) a + tr mu $]

其中，$mu$ 和 $nu$ 分别表示第 $(j,k)$ 个元素为 $mu_(j,k)$ 和 $nu_(j,k)$ 的矩阵，而 $a$ 表示一个列向量，其第一块的分量为 $a_1, dots, a_n$，第二块的分量为 $a_1^dagger, dots, a_n^dagger$。由于 $H$ 是厄米的，我们总可以选取 $mu$、$nu$，使得 $mu = mu^dagger$ 且 $nu = -nu^T$。

我们希望定义一个基变换，变到一组新的费米子算子 $b_j$、$b_j^dagger$，使哈密顿量在该基下为对角形式。如果令

#eqn("32.36")[$ b_j := sum_(k=1)^n (kappa_(j,k) a_k + lambda_(j,k) a_k^dagger) $]

（这有时称为 Bogoliubov 变换），那么有

#eqn("32.37")[$ b = mat(kappa, lambda; lambda^*, kappa^*) a $]

矩阵 $kappa$ 和 $lambda$ 并非任意选取，因为我们要求变换后的 $b_j$ 和 $b_j^dagger$ 仍然是费米子算子，即满足费米子反对易关系

#eqn("32.38")[$ {b_j, b_k} = 0 $]

#eqn("32.39")[$ {b_j, b_k^dagger} = delta_(j,k) $]

验证这些关系成立当且仅当 (32.37) 中的矩阵是酉矩阵，是一个很好的练习。

虽然我们在此不介绍证明#super[1]，但结果表明，任何二次费米子哈密顿量都可以通过这种变换对角化。特别地，总可以选取 $kappa$、$lambda$，使得

#eqn("32.40")[$ H = b^dagger mat(omega, 0; 0, -omega) b + tr mu $]

#footnote[实数 $mu$、$nu$ 情形下 $H$ 的对角化见 [79]。对于一般的 $mu$、$nu$，以及包含费米子算符线性项的情形，见 [41]。]

=== 32.3　对角化自由费米子系统

其中，$omega$ 是一个对角矩阵，其对角元为式 (32.35) 中出现的 $2 times 2$ 分块矩阵的正特征值；该分块矩阵表示一个 $2n times 2n$ 矩阵，其特征值成 $plus.minus$ 对出现。展开这一表达式，并再次使用费米子反对易关系，得到

#eqn("32.41")[
$ H = sum_(j=1)^n omega_j (2 b_j^dagger b_j - 1) + tr mu $
]

由于 $b_j^dagger b_j$ 是特征值为 0 和 1 的对易算子，因此，对于 $s_1,s_2,dots,s_n=plus.minus 1$ 的每一种赋值，$H$ 的谱由以下 $2^n$ 个数给出：

#eqn("32.42")[
$ sum_(j=1)^n s_j omega_j + tr mu $
]

当 $mu$、$nu$ 为实数时，计算 $omega_j$ 尤其简单，式 (32.32) 中的情形正是如此。此时有（现在将式 (32.12) 中的 $R$ 视为分块矩阵）

#eqn("32.43")[
$ R mat(mu, -nu; nu, -mu) R = mat(0, mu + nu; mu - nu, 0). $
]

由于该矩阵的平方为

#eqn("32.44")[
$ mat(0, mu + nu; mu - nu, 0)^2 = mat((mu + nu)(mu - nu), 0; 0, (mu - nu)(mu + nu)), $
]

因此，$omega_j$ 就是 $n times n$ 矩阵 $(mu+nu)(mu-nu)$（等价地，矩阵 $(mu-nu)(mu+nu)$）的特征值的正平方根。

最后，我们专门考虑伊辛形式 (32.32) 的哈密顿量。此时有

#eqn("32.45")[
$ mu = 1/2 mat(
  0, J_1, 0, dots.h, 0, J_(n');
  J_1, 0, J_2, 0, dots.h, 0;
  0, J_2, 0, J_3, dots.down, dots.v;
  dots.v, 0, J_3, dots.down, dots.down, 0;
  0, dots.v, dots.down, dots.down, 0, J_(n-1);
  J_(n'), 0, dots.h, 0, J_(n-1), 0
) - mat(
  h_1, 0, dots.h, 0;
  0, h_2, dots.down, dots.v;
  dots.v, dots.down, dots.down, 0;
  0, dots.h, 0, h_n
) $
]

#eqn("32.46")[
$ nu = 1/2 mat(
  0, J_1, 0, dots.h, 0, -J_(n');
  -J_1, 0, J_2, 0, dots.h, 0;
  0, -J_2, 0, J_3, dots.down, dots.v;
  dots.v, 0, -J_3, dots.down, dots.down, 0;
  0, dots.v, dots.down, dots.down, 0, J_(n-1);
  J_(n'), 0, dots.h, 0, -J_(n-1), 0
), $
]

因此，矩阵 $(mu + nu)(mu - nu)$ 为

#eqn("32.47")[$ mat(
  J_1^2 + h_1^2, -J_1 h_2, 0, dots.c, 0, -J_(n') h_1;
  -J_1 h_2, J_2^2 + h_2^2, -J_2 h_3, 0, dots.c, 0;
  0, -J_2 h_3, J_3^2 + h_3^2, -J_3 h_4, dots.v, dots.v;
  dots.v, dots.v, dots.v, dots.v, dots.v, 0;
  0, dots.c, 0, -J_(n-2) h_(n-1), J_(n-1)^2 + h_(n-1)^2, -J_(n-1) h_n;
  -J_(n') h_1, 0, dots.c, 0, -J_(n-1) h_n, J_n^2 + h_n^2
) . $]

对应于满足 $G=±1$ 的本征态的特征值，可以按如下方式确定。变换 (32.37) 是可逆的，因此，$a_j$ 和 $a_j^dagger$ 的任何二次表达式都可以写成 $b_j$ 和 $b_j^dagger$ 的二次表达式。由于二次费米子算符不会改变被占据模式总数的奇偶性，这意味着 $a$ 模式的奇偶性与 $b$ 模式的奇偶性相同。换言之，

#eqn("32.48")[$ G = (-1)^(sum_(j=1)^n b_j^dagger b_j) $]

因此，$G=+1$ 的特征值对应于式 (32.42) 中取值为 $+1$ 的 $s_j$ 个数为偶数的情形，而 $G=-1$ 的特征值对应于取值为 $+1$ 的 $s_j$ 个数为奇数的情形。特别地，我们看到，在 $G=+1$ 子空间中，基态与第一激发态之间的能隙等于 $2(omega_1+omega_2)$，其中 $omega_1$ 和 $omega_2$ 是式 (32.47) 中矩阵的两个最小特征值的平方根。

在周期边界条件的情形下，注意到对于 $G$ 的每个取值，我们各有一个不同的矩阵 (32.47)。然而，当 $G$ 的取值固定时，只有约一半的 $s_j$ 取值组合会产生哈密顿量的特征值，因此我们仍然得到正确数量的特征值。这里同样有，在 $G=+1$ 子空间中，基态与第一激发态之间的能隙等于 $2(omega_1+omega_2)$，不过现在 $omega_1$ 和 $omega_2$ 是 $G=+1$ 时式 (32.47) 中矩阵的两个最小特征值的平方根。

==== 32.3.1　对一致环进行对角化

哈密顿量 (32.5) 具有式 (32.8) 的形式，其中对每个 $i=1,2,dots,n$，都有 $J_i=-s/2$ 和 $h_i=-(1-s)$。（注意，我们可以忽略与恒等算符成比例的项，因为它们不会影响能隙。）于是，根据式 (32.47)，能隙等于以下矩阵的两个最小特征值的平方根之和的两倍：

#eqn("32.49")[
  $ (J_i^2+h_i^2)-J_i h_i(D+D^(-1))
    = 1/4 [s^2+4(1-s)^2-2s(1-s)(D+D^(-1))] $
]

其中 $D$ 是斜循环矩阵

$ mat(
  0, 1, 0, dots, 0;
  0, 0, 1, dots, dots.v;
  dots.v, dots, dots, dots, 0;
  0, dots, 0, 0, 1;
  -1, 0, dots, 0, 0
) $

#eqn("32.50")[
  $ D := mat(
    0, 1, 0, dots, 0;
    0, 0, 1, dots, 0;
    dots.v, dots, dots, dots, dots.v;
    0, dots, dots, 0, 1;
    -1, 0, dots, 0, 0
  ) $
]

#eqn("32.51")[
  $ = sum_(x=0)^(n-2) |x + 1⟩⟨x| - |0⟩⟨n - 1| . $
]

现在，正如循环矩阵

#eqn("32.52")[
  $ C := mat(
    0, 1, 0, dots, 0;
    0, 0, 1, dots, 0;
    dots.v, dots, dots, dots, dots.v;
    0, dots, dots, 0, 1;
    1, 0, dots, 0, 0
  ) $
]

#eqn("32.53")[
  $ = sum_(x=0)^(n-1) |x + 1 mod n⟩⟨x| $
]

（从而也包括任意循环矩阵）在傅里叶基

#eqn("32.54")[
  $ |phi_k⟩ := 1/sqrt(n) sum_(x=0)^(n-1) e^(2 pi i k x slash n) |x⟩ $
]

中是对角的。

=== 32.4　对一致环进行对角化

对于 $k=0,1,dots,n-1$，可以证明矩阵 $D$（因而任意斜循环矩阵）在斜傅里叶基下均为对角矩阵，该基为

#eqn("32.55")[$ |chi_k⟩ := 1/sqrt(n) sum_(x=0)^(n-1) e^(pi i (2k+1)x/n) |x⟩, $]

其中 $k=0,1,dots,n-1$。特别地，

#eqn("32.56")[$ D|chi_k⟩ = e^(-pi i (2k+1)/n) |chi_k⟩. $]

因此，式 (32.49) 的特征值为

#eqn("32.57")[$ 1/4 [s^2 + 4(1-s)^2 - 4s(1-s) cos(pi(2k+1)/n)]. $]

最小的两个特征值彼此相等，分别在 $k=0$ 和 $k=n-1$ 时取得。因此，能隙作为插值参数的函数为

#eqn("32.58")[$ Delta(s) = 2 sqrt(s^2 + 4(1-s)^2 - 4s(1-s) cos(pi/n)), $]

当 $n=50$ 时，其图像如下：

#fig("32.1", [n=50 时能隙 $Delta(s)$ 随插值参数 $s$ 变化的曲线], fig_adiab_ring())

对于较大的 $n$，

#eqn("32.59")[$ cos(pi/n) = 1 - pi^2/(2n^2) + O(1/n^4), $]

因此

#eqn("32.60")[$ Delta(s) = 2 sqrt((3s-2)^2 + (2pi^2 s(1-s))/n^2 + O(1/n^4)). $]

令 $frac(d Delta(s)^2, d s)=0$，可知最小值出现在 $s=2/3+O(1/n^2)$ 处，此时最小能隙为

#eqn("32.61")[$ Delta = frac(4 pi, 3n)+O(1/n^3). $]

由于最小能隙仅按 $1/poly(n)$ 的速度减小，因此绝热优化能够高效地为一致环找到一个满足赋值。尽管一致环本身并不是一个有趣的计算问题，但我们可以将此视为绝热优化有时能够成功的初步证据。

然而，绝热算法也可能失败，至少对于插值哈密顿量的某些自然选择而言是如此，即使成本函数几乎与一致环一样简单。例如，假设有 $4n$ 个自旋排列成一个环，并定义成本函数

#eqn("32.62")[$ h'(z) = sum_(j=1)^n (1-delta_(z_j,z_(j+1))) + 2 sum_(j=n+1)^(2n) (1-delta_(z_j,z_(j+1))) + sum_(j=2n+1)^(3n) (1-delta_(z_j,z_(j+1))) + 2 sum_(j=3n+1)^(4n) (1-delta_(z_j,z_(j+1))). $]

换言之，当相邻比特不一致时，我们同样对该字符串施加惩罚，但在由 $n$ 对自旋构成的各个连续区块中，惩罚为 1 或 2。在这种情况下，可以证明能隙呈指数级小。遗憾的是，我们没有时间讨论这一计算的细节。
