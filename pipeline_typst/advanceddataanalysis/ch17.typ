// 自动生成：ch17
#import "style.typ": *
#import "cetzfigs.typ": cetz-figs

= 第 17 章　混合模型

== 17.1 通向混合模型的两条路径

=== 17.1.1 从因子分析到混合模型

在因子分析中，其起源神话是：我们拥有数目相当少（$q$）的实值变量，它们恰好是未被观测的（“潜在的”），而我们实际观测到的数目大得多的 $p$ 个变量，则是这些因子加上噪声的线性组合。这个神话设定我们（或者某位“某人”）可以连续地调整潜变量，而可观测变量的分布会随之线性地变化。如果潜变量不是连续的，而是有序的，甚至是类别的呢？自然的想法是：潜变量的每一个取值都会给出可观测变量的一个不同分布。

=== 17.1.2 从核密度估计到混合模型

我们之前还讲过核密度估计：在每个观测数据点处放置一个权重很小（$""_n^1$）的核概率密度函数副本，然后把它们加起来，以此近似真实的分布。只要有足够多的数据，这种方法可以任意接近任何（合理的）概率密度，但它确实有一些缺点。在统计上，它深受维数灾难之苦；在计算上，我们必须记住所有数据点，而这是很大的负担。在讲完全非参数回归时，我们也遇到过类似的问题，随后看到，使用可加模型这类方法可以缓解这两方面的问题——可加模型比无约束的核平滑之类的方法施加了更多约束。那么，在密度估计中我们能否做类似的事情？

针对密度的可加建模不如针对回归的可加建模那么常见——

要想到它何时既自然又定义良好也更困难——但我们仍然可以对密度估计加以限制。例如，与其在每个点处放置

#deq(none)[$""<<""$]

核的副本，我们可以挑选少数几个点 $K$$n$——我们认为它们在某种意义上是数据的典型点或代表点——并在每个点处放置一个核的副本（权重为$""_K^1$）。这样占用的内存更少，但它忽略了其他数据点，而其中许多点很可能与我们选作原型的那些点非常相似。原型与其许多邻近点之间的差异不过是偶然因素或噪声所致。与其记住所有这些带噪声的细节，何不把这些数据点合并起来，只记住它们共同的分布呢？数据空间的不同区域会有不同的共同分布，但我们只需把它们组合起来即可。

=== 17.1.3 混合模型

更正式地，我们说分布 $f$ 是 $K$ 个 #strong[簇]分布 $f_1,... f_K$ 的混合，如果

#deq("17.1")[$f(x) = sum_(k=1)^(K) lambda_k f_k(x)$]

其中 $lambda_k$ 是混合权重，$lambda_k >$ 0，$product_k lambda_k$ = 1。式 17.1 是一个完整的随机模型，因此它给出了生成新数据点的方法：先按混合权重给出的概率选定一个分布，然后根据该分布生成一个观测。用符号表示为

#deq("17.3")[$Z ∼ "Mult"(lambda_1,... lambda_K) \ X|Z ∼ f_Z$]

其中我引入了离散随机变量 $Z$，它表明 $X$ 取自哪个簇。

我还没有说明各个$f_k$属于哪一类分布。原则上，我们可以让这些分布完全任意，这样仍然能得到一个完全合格的混合模型。但在实践中，人们把大量精力投入到参数混合模型上，其中$f_k$全都来自同一个参数族，只是参数不同——例如它们可能都是中心与方差各异的高斯分布，或者都是均值不同的泊松分布，或者都是指数不同的幂律分布。（它们不必都是同一种类型，这只是习惯做法。）我们把$k^(t h)$簇的参数或参数向量记作$theta_k,""$，于是模型变为

#deq("17.4")[$f(x) = sum lambda_k f(x;theta_k)$]

因此，混合模型的总体参数向量为$theta$ = ($lambda_1,... lambda_K,theta_1,... theta_K"".$

让我们考虑两个极端。当$K$ = 1 时，我们得到的是通常那种简单的参数分布，密度估计就归结为估计参数，可以用极大似然，或者任何我们想用的方法。另一方面，当$K$ =$n,""$，即观测数时，我们就又回到了核密度估计。如果$K$固定而$n$增长，我们仍然有一个参数模型，并且避开了维数灾难，但（比如说）十个高斯分布的混合比单个高斯分布更灵活——尽管真实分布可能仍然无法写成十个高斯分布的混合。所以我们面临通常的偏差—方差或准确度—精度权衡：在混合中使用许多簇，能让我们非常精确地拟合许多分布，近似误差或偏差很低，但这也意味着参数更多，因此无法把其中任何一个参数拟合得那么精确，估计中的方差也更大。

=== 17.1.4 几何

在第 15 章中，我们考察了主成分分析，它寻找具有$q$维的线性结构（直线、平面、超平面……），用以很好地近似我们的$p-$维数据，$q <<p.$ 在第 16 章中，我们考察了因子分析，它为数据围绕这个$q-$维平面的分布施加了一个统计模型（高斯噪声），并为平面上代表点的分布施加了一个统计模型（同样是高斯）。这一设定源自线性连续潜变量的那套神话式解释，但也可以通过其他方式产生。

从几何学中我们知道，确定一个 $q-$维平面需要 $q + 1$ 个点，而且一般而言平面上任意 $q+1$ 个点都可以。这意味着，如果我们使用含有 $q+1$ 个簇的混合模型，同样会得到分布在一个 $q-$维平面附近的数据。此外，通过调整每个簇的均值及其相对权重，我们可以把混合分布的全局均值调成任意我们想要的值。我们甚至可以通过使用含有 $q$ + 1 个簇的混合模型#footnote[参见 Bartholomew (1987, pp. 36–38)。该证明在代数上颇为繁琐。]，来匹配任意 $q-$因子模型的协方差矩阵。当然，这个混合分布几乎不会与因子模型的分布完全相同——高斯混合不是高斯分布，混合分布通常（但不总是）是多峰的，而因子分布总是单峰的——但二者具有相同的几何结构（一个 $q-$维子空间加上噪声），相同的均值和相同的协方差，因此我们必须在这些特征之外寻找线索才能把它们区分开。而坦率地说，人们几乎从不这么做。

=== 17.1.5 可识别性

在着手估计概率模型之前，我们需要确保模型是可识别的——也就是说，模型中不同的参数取值应当对应可观测变量上不同的分布。有时我们使用了过多的参数，或者参数选择不当，从而丧失了可识别性。如果#emph[确实存在]多个在观测上等价的不同表示，我们就需要要么改变模型，要么改变表示方式，要么通过某种约定固定一个唯一的表示。例如：

- 对于可加回归，当 $bb(E) [Y |X]$ =$x""$ = $alpha +product_j f_j(x_j),""$ 时，我们可以加上任意常数，只要它们相互抵消即可。也就是说，我们会得到相同的预测

当 $c_0$ = $-product_j c_j.$ 时，由 $alpha$ + $c_0$ +$product_j f_j(x_j) +c_j$ 得到。这是另一个

同种形式的模型，$alpha^'$ +$product_j f_j '(x_j),""$，因此它不可识别。我们当时的处理办法是

施加约定 $alpha$ = $bb(E) [Y ]$ 且 $bb(E) [f_j(X_j)]$ = 0——也就是从无穷多个等价的

表示中挑选出一个我们偏好的、方便的

表示。

- 当特征之间存在共线性时，线性回归会变得不可识别。共线性是不使用线性回归的一个好理由（也就是说，我们改变模型）。

- 因子分析由于旋转问题而不可识别。有些人的应对办法是设法固定某个特定的表示，另一些人则干脆置之不理。混合模型中常见两类识别问题；其一是

是平凡的，另一个则是根本性的。平凡的一个是：我们总可以交换任意两个簇的标签，而对任何可观测的东西毫无影响——如果我们决定把第 1 号簇改称为第 7 号簇，反之亦然，这完全不会改变 $X$ 的分布。这种标签交换或标签退化可能很烦人，尤其是对某些估计算法而言，但最糟糕也不过如此。

更根本的不可识别性问题出现在：当来自同一参数族的两个分布混合之后，得到的只是同一族中的第三个分布。例如，假设我们只有一个二元特征，比如某人是否会偿还信用卡的指示变量。我们可能认为存在两类客户，不还款的风险有高有低，于是试图用伯努利分布的混合来表示这一点。但尝试之后会发现，我们得到的只是一个还款风险居中的#emph[单一]伯努利分布。伯努利分布的混合永远只是另一个伯努利分布。更一般地，任意有限个类别上离散分布的混合也只是这些类别上的另一个分布#footnote[也就是说，任意两个 $n = 1$ 项分布的混合仍是另一个 $n = 1$ 项分布。当 $n> 1;""$ 时这一般不成立，例如 Binom(2$"", 0.75""$ 与 Binom(2$"", 0.25""$ 的混合并不是对任何 $p$ 而言的 $""$$""""$ Binom(2$"",p""$（习题 17.2）。然而，这两个二项分布都是 0$"", 1, 2$ 上的分布，它们的混合也是如此。这个看似平凡的观点实际上引出了非常深刻的话题，因为事实证明，哪些模型可以写成其他模型的混合，与从数据中究竟能学到数据生成过程的哪些性质密切相关：参见 Lauritzen (1984)。]。

=== 17.1.6 概率聚类

这里给出看待混合模型的又一种方式，我在谈到混合模型是把相似的数据点归入“簇”的一种方法时曾有所暗示，其中簇由进入混合的各个分布来表示。其思想是：属于同一簇或同一类的同类型数据点或多或少是等价的，都来自同一个分布，它们之间的任何差异都只是偶然因素所致。这一观点恰好对应于式 17.1 那样的混合模型；我在上文引入的隐变量 $Z$ 就是簇标签。

概率聚类的一个非常好的地方在于，式 17.1 实际上对数据的样子做出了断言：它声称数据服从某个特定的分布。我们可以检验数据是否确实如此，也可以检验#emph[新]数据是否服从这个分布。如果服从，很好；如果不服从，即预测系统性地失败，那么模型就是错的。我们可以比较不同概率

聚类在预测上的优劣（比如在交叉验证下）。

特别地，概率聚类为我们提供了一种合理的方式来回答“应该有多少个簇？”这个问题。最佳簇数就是最能泛化到未来数据的那个数目。如果我们不想等着获取新数据，可以用交叉验证，或任何其他自适应的模型选择程序来近似泛化性能。

=== 17.1.7 模拟

从混合模型中模拟，与从核密度估计中模拟颇为相似（$§14.7.1"".$ 要抽取一个新值 $X$˜，首先抽取一个随机整数

#deq(none)[$t h$]

$Z$，取值从 1 到 $k,""$，概率分别为 $lambda_k,""$，然后从第 $Z$个簇中抽取。（也就是说，$X$˜$""|Z ∼ f_Z.""$ 注意，如果我们想要多次抽取，$X$˜1$"", X$˜2$"",... X$˜$""_b,""$ 每次抽取都需要一个独立的 $Z.$

== 17.2 估计参数混合模型

从初级统计学课程中我们记得，只要可行，用极大似然来估计分布通常是个好主意。在这里我们该怎么做呢？

记住，似然是观测到我们数据的概率（或概率密度），它是参数的函数。假设样本相互独立，那就是

#deq("17.5")[$n \ ∪ f(x;theta) \ i \ i=1$]

其中 $x_1,x_2,... x_n.$ 为观测值。一如既往，我们将使用对数把乘法化为加法：

#deq("17.7")[$ℓ(theta) = sum_(i=1)^(n) "log" f(x_i;theta) \ = sum_(i=1)^(n) "log" sum_(k=1)^(K) lambda_k f(x_i;theta_k)$]

我们来试着对其中一个参数求导，比如 $theta_j.$

#deq("17.10")[$frac(∂ℓ, ∂theta_j) = sum_(i=1)^(n) frac(1, product^K_(k=1)lambda_k f(x_i;theta_k)) lambda_j frac(∂f(x_i;theta_j), ∂theta_j) \ = sum_(i=1)^(n) frac(lambda_j f(x_i;theta_j), product^K_(k=1)lambda_k f(x_i;theta_k)) frac(1, f(x_i;theta_j)) frac(∂f(x_i;theta_j), ∂theta_j) \ = sum_(i=1)^(n) frac(lambda_j f(x_i;theta_j), product^K_(k=1)lambda_k f(x_i;theta_k)) frac(∂ "log" f(x_i;theta_j), ∂theta_j)$]

另一方面，如果我们面对的只是一个普通的参数模型，对数似然的导数将是

#deq("17.11")[$sum^(n) frac(∂ "log" f(x_i;theta_j), ∂theta_j)$]

因此，最大化混合模型的似然就像在做加权似然最大化，其中 $x_i$ 的权重依赖于簇，为

#deq("17.12")[$w_(i j)= frac(lambda_j f(x_i;theta_j), product^K_(k=1)lambda_k f(x_i;theta_k))$]

问题在于，这些权重依赖于我们正试图估计的参数！#footnote[对于求 $lambda j;""$，情况既没有更好，也没有更糟，见习题 17.3。] 

我们再仔细看看这些权重$w_(i j)$。记住，$lambda_j$ 是隐藏类别变量 $Z$ 取 $j,""$ 的概率，所以权重中的分子是得到 $Z$ =$j$ 且 $X$ =$x_i.$ 的联合概率。分母是得到 $X$ =$x_i,""$ 的边缘概率，因此这个比值就是在 $X$ =$x_i,""$ 的条件下 $Z$ =$j$ 的条件概率

#deq("17.13")[$w_(i j)= frac(lambda_j f(x_i;theta_j), product^K_(k=1)lambda_k f(x_i;theta_k)) =p(Z=j|X=x_i;theta)$]

那么，如果我们试图估计这个混合模型，我们实际上是在做加权极大似然，权重由后验的簇概率给出。再强调一遍，这些权重又依赖于我们想要估计的参数，因此看起来陷入了恶性循环。

但正如俗话所说，一个人的恶性循环是另一个人的逐次逼近过程。一种粗糙的做法#footnote[这与所谓的“$k-"means"$ 聚类有关。$i=1$$i=1$ $h$$h$]是：先对各个簇的分布做一个初始猜测；找出每个点最可能来自哪个簇；只用被分配到该簇的点重新估计各簇，如此等等，直到收敛。这相当于把所有权重$w_(i j)$都取为 0 或 1。然而，这并不能最大化似然，因为我们已经看到，要做到这一点需要分数形式的权重。

所谓的 EM 算法，不过是对这种“硬”分配策略的显而易见的改进。1. 先对簇分布 $theta_1,theta_2,... theta_K$ 和混合

权重 $lambda_1,... lambda_K.$ 做出猜测。2. 重复以下步骤，直到没有明显变化：

1. 利用当前的参数猜测，计算权重 $w_(i j)$（E 步）

2. 利用当前的权重，最大化加权似然，得到新的

参数估计（M 步）3. 返回最终的参数估计（包括混合比例）以及簇

概率

“M 步”和“EM”中的 M 代表“最大化”（maximization），这一点相当直白。E 代表“期望”（expectation），因为它给出的是 $Z,""$ 取不同值的条件概率，而概率就是示性函数的期望。（事实上，在某些早期应用中，$Z$ 是二值的，所以人们确实是在计算 $Z.""$ 的期望。）因此，整个算法在形式上就是“期望—最大化”（expectation-maximization）算法，但“EM”这个叫法更常见。

=== 17.2.1 关于 EM 算法的更多内容

事实证明，EM 算法是在某些变量未被观测到时最大化似然的一种通用方法，因此除了混合模型之外还有其他用途（例如，当某些变量有时缺失时——参见附录 I.3.2）。所以在本节中，我将尝试解释它为什么有效，并采用稍微更一般、更抽象的表述。（而且这实际上还能简化记号。）我会把整个观测序列 $x_1,x_2,... x_n$ 打包成单个变量 $d$（代表“数据”），同样把整个 $z_1,z_2,... z_n$ 序列打包成 $h$（代表“隐藏”）。我们想要最大化的是

#deq("17.14")[$ℓ(theta) = "log" p(d;theta) = "log" sum_(h) p(d,h;theta)$]

这一点通常很难，因为即使 $p(d,h;theta)$ 具有很好的参数形式，当我们对 $h$ 的所有可能取值求和时，这种形式也会丢失（正如我们在上面的混合模型中看到的）。EM 算法的核心技巧不是最大化对数似然，而是最大化对数似然的一个下界，后者更容易处理；我们将会看到，这个下界有时是紧的，即与实际的对数似然重合，特别是在全局最优处重合。

我们可以引入一个任意的#footnote[嗯，几乎是任意的；如果某个 $h$ 对所有 $theta,""$ 的概率都是 $""> 0$，那么就不应该令那个 $h$ 的概率为零。$h$ $h$]分布，它定义在 $h,""$ 上，记作 $q(h),""$，并且我们写出

#deq("17.17")[$ℓ(theta) = "log" sum_(h) p(d,h;theta) \ = "log" sum_(h) frac(q(h), q(h)) p(d,h;theta) \ = "log" sum_(h) q(h) frac(p(d,h;theta), q(h))$]

到目前为止，一切都很简单。

现在我们需要关于对数函数的一个几何事实，即它的曲线是凹的：如果我们在曲线上任取两点，并用一条直线连接它们，那么曲线位于这条直线的上方（图 17.1 和习题 17.6）。从代数上说，这意味着

#deq("17.18")[$w "log" t_1 + (1 -w) "log" t_2<="log" w t_1 + (1 -w)t_2$]

对任意 0 $""<=w <=""$1，以及任意点 $t_1,t_2 >$ 0。这也不只对两个点成立：对任意 $r$ 个点 $t_1,t_2,... t_r >$ 0，以及任意一组非负权重 $product^r_(i=1) w_r$ = 1，

#deq("17.19")[$sum^(r) w_i "log" t_i<="log" sum^(r) w_i t_i$]

换言之：平均值的对数至少是对数的平均值。这称为#strong[Jensen 不等式]。因此

#deq("17.21")[$"log" sum q(h) frac(p(d,h;theta), q(h)) >= sum q(h) "log" frac(p(d,h;theta), q(h)) \ ≡ J(q,theta)$]

我们费这些周折，是因为希望最大化似然的这个下界会比最大化实际的似然更容易，并且还希望

```r
curve(log(x),from=0.4,to=2.1)
segments(0.5,log(0.5),2,log(2),lty=2)
```

#fig("17.1", [对数是一个凹函数，即连接任意两点的曲线位于连接这两点的直线之上。因此，对数的平均值小于平均值的对数。], image("figures/fig_17_1.png", width: 86%))

这个下界相当紧。至于紧性，假设我们令 $q(h) =p(h|d;theta).$ 对于 $q,""$ 的这个特殊选择，称其为 $q$ˆ，

#deq("17.22")[$frac(p(d,h;theta), q ˆ(h)) = frac(p(d,h;theta), p(h|d;theta)) = frac(p(d,h;theta), p(h,d;theta)/p(d;theta)) =p(d;theta)$]

无论 $h$ 是什么。这意味着 $J$(ˆ$q,theta"" =ℓ(theta):$

#deq("17.26")[$J(ˆ q,theta) = sum_(h) q ˆ(h) "log" frac(p(d,h;theta), q ˆ(h)) \ = sum p(h|d;theta) "log" p(d;theta) \ = "log" p(d;theta) sum p(h|d;theta) \ =ℓ(theta)$]

在第二行使用式 17.22。这意味着下界 $J(q,theta) <=ℓ(theta)$ 是紧的。此外，令 $q$ = $q$ˆ 可在固定 $theta.$ 时最大化 $J(q,theta)$

在这种表述下，EM 算法的步骤如下。1. 从关于聚类和混合权重的初始猜测 $theta^((0))$ 开始。2. 直到几乎不再发生变化

1. E 步：$q^((t))$ = argmax$""_q J(q,theta^((t))),""$，即设定 $q^((t))(h) =p(h|d;theta^((t))).$

2. M 步：$theta^((t+1))$ = argmax$""_(theta)J(q^((t)),theta)$ 3. 返回 $theta$ 和 $q$ 的最终估计值。此时 E 步和 M 步非常对称；二者都是关于最大化 $J.$ 的。容易看出，在 E 步之后，

#deq("17.27")[$J(q^((t)),theta^((t))) >=J(q^((t-1)),theta^((t)))$]

而在 M 步之后，

#deq("17.28")[$J(q^((t)),theta^((t+1))) >=J(q^((t)),theta^((t)))$]

把这两个不等式合在一起，

#deq("17.30")[$J(q^((t+1)),theta^((t+1))) >=J(q^((t)),theta^((t))) \ ℓ(theta^((t+1))) >=ℓ(theta^((t)))$]

因此 EM 的每次迭代只会改进似然，从而保证收敛到一个局部极大值。由于它只保证局部极大值，所以最好尝试几个不同的 $theta^((0))$ 初始值，并取其中最好的结果。

我们在上面看到，E 步中的最大化只是计算后验概率 $p(h|d;theta).$。那么 M 步中的最大化又是怎么回事呢？

#deq("17.31")[$sum_(h) q(h) "log" frac(p(d,h;theta), q(h)) = sum_(h) q(h) "log" p(d,h;theta) - sum_(h) q(h) "log" q(h)$]

第二个求和项完全不依赖于 $theta$，因此对最大化而言无关紧要，于是我们又回到了上一节的优化问题。这证实了：利用 Jensen 不等式的下界并没有得到一个不同的算法！（习题 17.10）

=== 17.2.2 主题模型与概率 LSA

基于词的混合模型为文档分析中的潜在语义索引（$§15.4""$）提供了一种替代方法。其思路不是寻找词袋向量的主成分，而是如下：语料库中的文档可以涉及一定数目的主题；每个主题对应一个词上的分布。文档中词的分布是各主题分布的混合。也就是说，可以这样生成一个词袋：先按一个多项分布选取主题（主题$i$以概率$lambda_i"",""$出现），再从该主题的分布中抽取一个词。主题的分布因文档而异，正是用它（而不是到主成分上的投影）来概括文档。据我所知，这一思想由 Hofmann (1999) 提出，他用 EM 对所有量进行估计。潜在狄利克雷分配（latent Dirichlet allocation）由 Blei 及其合作者提出（Blei et al., 2003），是一种对主题分布进行平滑的重要变体；CRAN 上有一个名为 `lda` 的包。Blei and Lafferty (2009) 是该领域一篇很好的综述。

== 17.3 非参数混合模型

我们可以用其他估计每个簇分布的方法来替换 EM 的 M 步。它可以是对参数的快速但粗糙的估计（比如当矩估计比极大似然估计更简单时就用矩估计），甚至可以是我们第 14 章讨论过的那类非参数密度估计。（回归混合模型等情形也类似。）此时维数问题重新浮现，收敛性也是如此：由于一般而言我们不再保证每一步都增大 $J$，因此更难确定算法确实会收敛。这是一个活跃的研究领域。

== 17.4 计算实例：再访 Snoqualmie Falls

=== 17.4.1 R 中的混合模型

有若干 R 包实现了混合模型。`mclust`

```r
age (http://www.stat.washington.edu/mclust/) is pretty much standard for
```

高斯混合模型。其中较新且功能强大的一个是 `mixtools`（Benaglia #emph[et al.], 2009），它除了处理经典的参数化密度混合之外，还能处理回归混合以及某些类型的非参数混合。`FlexMix` 包（Leisch, 2004）正如其名，非常擅长灵活地处理复杂情形，不过要利用这一点需要自己编写一些代码。

=== 17.4.2 用高斯混合模型拟合真实数据

让我们回到 Snoqualmie Falls 数据集，它上次出现在$§11.7^9.$在那里我们构建了一个系统，根据第 $t -$1 天的降水量来预测第 $t,""$ 天是否会降水。现在我们来看湿润天降水量的分布。

```r
snoqualmie <- scan("http://www.stat.washington.edu/peter/book.data/set1",skip=1)
snoq <- snoqualmie[snoqualmie > 0]
```

图 17.2 展示了一个直方图（分组数相当多），以及一个简单的核密度估计。这表明该分布明显右偏，简单的汇总统计量也印证了这一点：

```r
summary(snoq)
##   Min. 1st Qu.  Median   Mean 3rd Qu.   Max.
##   1.00   6.00   19.00   32.28   44.00  463.00
```

注意，均值大于中位数，而且从第一四分位数到中位数的距离（降水量 13\/100 英寸）远小于从中位数到第三四分位数的距离（25\/100 英寸）。当然，出现这种情况的一种可能是存在多种类型的湿润天，每种类型各有不同的特征性降水分布。

我们将通过拟合不同聚类数目的高斯混合模型来考察这一点。先从两个高斯成分的混合模型开始。我们本可以从头编写拟合该混合模型的 EM 算法，但这里改用 `mixtools` 包。

```r
library(mixtools)
snoq.k2 <- normalmixEM(snoq,k=2,maxit=100,epsilon=0.01)
```

EM 算法“一直运行到收敛”，也就是说，直到各量的变化小到我们不再在意为止。对于 `mixtools` 中的实现，这意味着一直运行到对数似然的改变量小于 `epsilon` 为止。收敛容差的默认值并非此处所用的 10$""^(-2),""$，而是 10$""^(-8),""$，这可能耗时极长。

```r
plot(hist(snoq,breaks=101),col="grey",border="grey",freq=FALSE,
    xlab="Precipitation (1/100 inch)",main="Precipitation in Snoqualmie Falls")
lines(density(snoq),lty="dashed")
```

#fig("17.2", [Snoqualmie Falls 湿润天降水量的直方图（灰色）。虚线是核密度估计，它并不完全令人满意。（例如，它给负降水量赋予了不可忽略的概率。）], image("figures/fig_17_2.png", width: 86%))

的确如此。此外，若迭代次数超过最大迭代次数，算法也会停止，即使尚未收敛；默认值为 1000，为保险起见，这里我把它调低到了 100。结果如何呢？

```r
snoq.k2 <- normalmixEM(snoq,k=2,maxit=100,epsilon=0.01)
summary(snoq.k2)
## summary of normalmixEM object:
##         comp 1   comp 2
## lambda  0.55758  0.44242
## mu    10.26786 60.01380
## sigma   8.51182 44.99843
## loglik at estimate:  -32681.21
```

共有两个簇，其权重（`lambda`）约为 0$.56$ 和 0$.44,""$，两个均值（`mu`）和两个标准差（`sigma`）。经过 59 次迭代得到的总体对数似然为 $-3.2681205 ×$ 104。（若要求收敛到 $± 10^(-8)$，则意味着对数似然的变化量须小于一万亿分之一，而我们只有 6920 个观测，这一要求显然过于苛刻。）

我们可以把它与数据的直方图以及非参数密度估计画在一起。为此我来写一个小函数。

```r
# Plot the (scaled) density associated with a Gaussian cluster
# Inputs: mixture object (mixture)
  # index number of the cluster (cluster.number)
  # optional additional arguments to curve (...)
# Outputs: None useful
# Side-effects: Plot is added to the current display
plot.gaussian.clusters <- function(mixture, cluster.number, ...) {
  curve(mixture$lambda[cluster.number] *
       dnorm(x,mean=mixture$mu[cluster.number],
       sd=mixture$sigma[cluster.number]), add=TRUE, ...)
}
```

这个函数把给定簇的密度添加到当前图形中，但会按该簇在混合中所占的比例进行缩放，使其在视觉上可以与总体密度相比较。

=== 17.4.3 混合模型的校准检验

考察这个两簇混合模型，它看起来并不完全令人满意——对于降水量约为 1 英寸的日子，它似乎总是给出过高的概率。让我们想一想如何检验这类问题。

在讨论逻辑回归时，我们看到了如何通过检验校准来核查概率预测——预测以概率 $p$ 发生的事件，实际上应以频率 $≈ p.$ 发生。这里我们没有二元事件，但确实有很多概率。特别地，我们有一个累积分布

#deq(none)[$""<=""$]

函数 $F(x),""$，它给出任意给定一天降水量$x$的概率。当 $x$ 是连续的且具有连续分布时，$F(x)$ 应服从均匀分布。#footnote[我们在第 5 章讨论生成随机变量时见过这一原理。] 两簇混合模型的 CDF 为

#deq("17.32")[$F(x) =lambda_1 F_1(x) +lambda_2 F_2(x)$]

```r
plot(hist(snoq,breaks=101),col="grey",border="grey",freq=FALSE,
    xlab="Precipitation (1/100 inch)",main="Precipitation in Snoqualmie Falls")
lines(density(snoq),lty=2)
invisible(sapply(1:2,plot.gaussian.clusters,mixture=snoq.k2))
```

#fig("17.3", [与前一图相同，另外加上了用 EM 算法对数据拟合的两高斯混合的各簇（虚线）。这些曲线已按各簇的混合权重缩放。你能把两个簇的密度之和也添加到图中吗？], image("figures/fig_17_3.png", width: 86%))

对于更多簇的情形也类似。稍作 R 试验，就得到一个计算高斯混合 CDF 的函数：

```r
pnormmix <- function(x,mixture) {
  lambda <- mixture$lambda
  k <- length(lambda)
  pnorm.from.mix <- function(x,cluster) {
   lambda[cluster]*pnorm(x,mean=mixture$mu[cluster],
                        sd=mixture$sigma[cluster])
  }
  pnorms <- sapply(1:k,pnorm.from.mix,x=x)
  return(rowSums(pnorms))
}
```

利用它我们可以得到类似图 17.4 的图。我们还没有工具来

判断偏离主对角线的幅度是否显著，但这些误差呈现出如此强的结构性，这一点相当可疑。

=== 17.4.4 用交叉验证选择簇的数目

既然两簇混合模型看起来不太可靠，我们可以考虑使用更多的簇。增加到三簇、四簇等等，会提高样本内似然，但当然也使我们面临过拟合的危险。这就需要某种模型选择。我们可以做交叉验证，也可以做假设检验。我们先试试交叉验证。

拟合本身我们已经会做了，但还需要在留出数据上计算对数似然。照例，我们来写一个函数；实际上，我们来写两个。

```r
# Probability density corresponding to a Gaussian mixture model
# Inputs: location for evaluating the pdf (x)
  # mixture-model object (mixture)
  # whether or not output should be logged (log)
# Output: the (possibly logged) PDF at the point(s) x
dnormalmix <- function(x,mixture,log=FALSE) {
  lambda <- mixture$lambda
  k <- length(lambda)
  # Calculate share of likelihood for all data for one cluster
  like.cluster <- function(x,cluster) {
   lambda[cluster]*dnorm(x,mean=mixture$mu[cluster],
                        sd=mixture$sigma[cluster])
  }
  # Create array with likelihood shares from all clusters over all data
  likes <- sapply(1:k,like.cluster,x=x)
  # Add up contributions from clusters
  d <- rowSums(likes)
  if (log) {
   d <- log(d)
  }
  return(d)
}
# Evaluate the loglikelihood of a mixture model at a vector of points
# Inputs: vector of data points (x)
  # mixture model object (mixture)
```

```r
# Output: sum of log probability densities over the points in x
loglike.normalmix <- function(x,mixture) {
  loglike <- dnormalmix(x,mixture,log=TRUE)
  return(sum(loglike))
}
```

为了检查代码中没有犯大错误：

```r
loglike.normalmix(snoq,mixture=snoq.k2)
## [1] -32681.21
```

结果与 `summary(snoq.k2)` 报告的对数似然一致。但我们的函数还可以用于不同的数据！

我们可以做五折或十折交叉验证，但为了说明这一方法，我们只做简单的数据集划分：随机选取一半数据用于拟合模型，另一半用于检验。

```r
n <- length(snoq)
data.points <- 1:n
data.points <- sample(data.points) # Permute randomly
train <- data.points[1:floor(n/2)] # First random half is training
test <- data.points[-(1:floor(n/2))] # 2nd random half is testing
candidate.cluster.numbers <- 2:10
loglikes <- vector(length=1+length(candidate.cluster.numbers))
# k=1 needs special handling
mu<-mean(snoq[train]) # MLE of mean
sigma <- sd(snoq[train])*sqrt((n-1)/n) # MLE of standard deviation
loglikes[1] <- sum(dnorm(snoq[test],mu,sigma,log=TRUE))
for (k in candidate.cluster.numbers) {
  mixture <- normalmixEM(snoq[train],k=k,maxit=400,epsilon=1e-2)
  loglikes[k] <- loglike.normalmix(snoq[test],mixture=mixture)
}
```

运行这段代码时，你可能会看到大量警告信息，说“某个方差正在趋于零；正在尝试新的初始值”。问题在于，我们可以把一个高斯分布的中心放在 $x$ 的任意一个取值上，并让其方差收缩到零，从而使似然任意地高。然而这通常被认为是没有意义的——它会导致那些使我们在非参数问题中无法做纯极大似然估计的病态情形（第 14 章）——因此当代码检测到这种情况时，就会重新开始。

如果观察这些对数似然，我们会看到前几个聚类带来了显著的改进，之后进展就大大放缓了：

```r
loglikes
##  [1] -17580.82 -16325.99 -15743.91 -15584.07 -15410.62 -15345.45 -15306.83
##  [8] -15308.07 -15295.15 -15296.83
```

（另见图 17.5。）这表明九个聚类的混合模型更优。其结果如图 17.6 所示。此时校准已近乎完美，至少在训练数据上是如此（图 17.7）。

=== 17.4.5 对混合模型中聚类的解释，或不解释

混合模型的聚类绝非随意。从图 17.6 可以看出，随着均值的增大，方差也随之增大。这一印象在图 17.8 中得到了证实。当然，Snoqualmie Falls 或许真的有九种类型的雨天，只是碰巧呈现出这种分布模式，但这似乎有点可疑——仿佛这个混合模型是在系统性地用高斯分布去逼近一个本质上不同的分布，而不是在刻画某个真正由九个不同高斯分布构成的东西。这一判断依赖于我们对天气的科学理解，正是这种理解使我们对参数中出现这样的模式感到意外。（把这称为“科学知识”有点言过其实，但意思你懂的。）当然，我们在这类事情上有时也会出错，所以这绝不能作为定论。也许真的#emph[存在]九种类型的天气日，每种都服从高斯分布，而且存在某种微妙的气象学原因使它们的均值和方差以这种方式相关联。就此而言，也许这恰恰是一个信号，表明气象学家遗漏了什么，应该努力去发现九种不同类型的天气日。

沿着这个思路可以有两个方向：纯统计学的方向，以及实质性的方向。

从纯统计的角度来看，如果我们关心的只是描述数据的分布并预测未来的降水量，那么九个簇的高斯混合模型是否在任何终极意义上为真，其实并不重要。交叉验证之所以选出九个簇，并不是因为真的存在九种类型的天气日，而是因为九簇模型在近似偏差与估计方差之间取得了最佳的权衡。所选出的混合模型表现相当不错，与核密度估计几乎不相上下（图 17.9）。它需要 26 个参数#footnote[九个簇各有一个均值和一个标准差（共 18 个参数），再加上混合权重（九个，但它们必须加起来等于 1）。]，看起来似乎很多，但核密度估计需要保留全部 6920 个数据点外加一个带宽。单就简洁性而言，混合模型有很多可取之处。

从实质内容的角度来看，我们可以做多种检验，来考察“降水日确实可以划分为九种类型”这一想法。这些检验需要借助我们关于天气的背景知识。比如，我们知道天气模式大体上按年度周期重复出现，而且不同类型的天气在一年中某些时段比其他时段更为常见。举例来说，如果我们持续在八月份发现第 6 类的天气日，这就表明这些类别至少与“它们是真实的气象模式、而不仅仅是近似产生的伪影”这一说法相容。

我们试着从视觉上考察一下这个问题。`snoq.k9$posterior` 是一个 6920$×$9 的数组，给出每一天属于每个类别的概率。我把它简化为将每一天归入其概率最大的类别：

```r
day.classes <- apply(snoq.k9$posterior,1,which.max)
```

我们不能直接把它画出来就指望看到有用的模式，因为我们想看到的是逐年重复的现象，而我们已经剔除了干燥日、年份的划分、处理闰日的填充等等。因此，需要施展一点 R 的技巧。还记得我们最初有一个包含所有日子（无论干湿）的巨大向量 `snoqualmie` 吗？我们把它复制到一个数据框中，再向其中加入类别和一年中的日期信息。

```r
snoqualmie.classes <- data.frame(precip=snoqualmie, class=0)
years <- 1948:1983
snoqualmie.classes$day <- rep(c(1:366,1:365,1:365,1:365),times=length(years)/4)
wet.days <- (snoqualmie > 0)
snoqualmie.classes$class[wet.days] <- day.classes
```

现在有个不太方便的地方：簇的编号数字并不能真正反映平均降水量。我们试着用这些均值来替换 `snoqualmie.classes` 中的数字标签。

```r
snoqualmie.classes$class[wet.days] <- snoq.k9$mu[day.classes]
```

这样干燥日保持不变（仍为零），NA 日也保持不变（仍为 NA）。现在可以绘图了（图 17.10）。

如果我们想从这些类别中读出更深层的含义，结果令人泄气。降水量最大的类别在冬季最为常见，但降水量第二大的类别等等也是如此。看起来天气是平滑变化的，而不是真的存在离散的类别。在这种情况下，混合模型似乎只是一种预测工具，而并未揭示任何隐藏的结构。#footnote[一种称为“II 型广义帕累托”的分布，其中 $p(x) ∝(1 +x/sigma)^(-theta-1),""$ 在这里提供了不错的拟合。（参见 Shalizi 2007；Arnold 1983 关于该分布及其估计。）它只有两个参数，而非 26 个，其对数似然仅比九聚类混合模型高 1%，并且其校准程度几乎但不完全一样好。II 型帕累托分布的一个来源是作为指数分布的混合（Maguire et al., 1952）。如果 $X|Z ∼ "Exp"(sigma/Z),""$ 且 $Z$ 本身服从 Gamma 分布，$Z ∼ Γ(theta, 1),""$ 那么 $X$ 的无条件分布是尺度为 $sigma$、形状为 $theta.$ 的 II 型帕累托分布。因此，我们不妨研究对 Snoqualmie Falls 数据拟合指数分布的有限混合，而不是高斯分布的有限混合。当然，我们最终仍可能得出结论：存在连续多种不同类型的天，而不是有限个离散类型。$i=1$] 

=== 17.4.6 用于混合模型选择的假设检验

选择混合模型数目时，除了交叉验证之外，另一种方法是使用假设检验。$k-$ 簇高斯混合模型嵌套于 $k + 1""-$ 簇模型之中，因此后者在训练数据上的似然必然严格更高。如果数据确实来自 $k-$ 簇混合模型（原假设），那么这部分额外的似然增量将服从某个分布；但如果数据来自更大的模型（备择假设），其分布就会不同，并且随机地更大。

基于一般的似然理论 （CROSS-REF），我们或许会期望，在大样本情形下，原假设下的分布为

#deq("17.33")[$2("log" L -"log" L) ∼ chi^2 \ k+1 k "dim"(k+1)-"dim"(k)$]

其中 $L_k$ 是 $k-$ 簇混合模型下的似然，$"dim"(k)$ 是该模型的参数个数。然而，有若干理由让我们不能轻信这样的近似，其中包括我们是通过 EM 算法来近似似然这一事实。作为替代，我们可以直接通过从较小的模型进行模拟来求出原假设下的分布，也就是说，我们可以做参数自助法（parametric bootstrap）。

虽然手工编写这个程序并不太难（习题 17.7），但 `mixtools` 包中已经有一个函数可以替我们完成这项工作，名为 `boot.comp`，意为“bootstrap 比较”。我们来试一试（图 17.11）。

图中的命令告诉 `boot.comp` 考虑最多 10 个簇的混合模型（正如我们用交叉验证时所做的那样），当 $k$ 与 $k$ + 1 之间的差异显著时，就增大所使用的混合模型的规模。（默认设置是“在 5% 水平上显著”，通过 100 次 bootstrap 重复来评估，但这是可以控制的。）该命令还告诉它使用何种类型的混合模型，并把控制设置传递给执行拟合的 EM 算法。每一次单独的拟合都相当耗时，而我们在每个 $k.$ 值处都要求做 200 次。这在我的笔记本电脑上运行了大约三分钟。

该方法选择了三个簇（而不是九个），并配有三幅相当漂亮的直方图来解释这一决策的原因（图 17.11）。请记住，只要表观的改进有哪怕 5% 的可能仅仅源于过拟合，`boot.comp` 就会停止扩展模型。这实际上相当保守，因此最终得到的簇数比交叉验证要少。

我们来考察一下 `boot.comp` 的输出，它已方便地存储在对象 `snoq.boot` 中。

```r
str(snoq.boot)
## List of 3
##  $ p.values   : num [1:3] 0 0 0.05
##  $ log.lik   :List of 3
##   ..$ : num [1:100] 3.696 2.014 2.41 0.461 1.707 ...
##   ..$ : num [1:100] 1.6934 3.4318 0.0718 0.2332 0.0474 ...
##   ..$ : num [1:100] 2639.667 0.274 4.33 1.03 0.151 ...
##  $ obs.log.lik: num [1:3] 5096 2354 920
```

这告诉我们 `snoq.boot` 是一个包含三个元素的列表，分别名为 `p.values`、`log.lik` 和 `obs.log.lik`，并对每个元素作了简要说明。`p.values` 包含用于检验 $H_1$（一个簇）对 $H_2$（两个簇）、检验 $H_2$ 对 $H_3,""$ 以及 $H_3$ 对 $H_4.$ 的 $p-$ 值。由于我们把阈值 $p-$ 值设为 0$.05,""$，它在最后一次检验处停止，接受了 $H_3.$。（在这种情况下，如果 $k$ = 3 与 $k$ = 4 之间的差异对我们确实很重要，那么明智的做法可能是增加自助法重复次数，以获得更精确的 $p-$ 值。）`log.lik` 本身也是一个列表，包含这三个假设检验的自助法对数似然比；`obs.log.lik` 则是相应检验统计量观测值构成的向量。

回顾图 17.5，模型从一簇增加到两簇、再从两簇增加到三簇时，泛化能力确实有显著提升，而此后复杂度带来的收益递减。在 $k$ = 3 处停止能得到相当合理的结果，不过重复图 17.10 的练习，对于潜在类别的真实性仍然没有给出更令人信服的证据。

```r
distinct.snoq <- sort(unique(snoq))
tcdfs <- pnormmix(distinct.snoq,mixture=snoq.k2)
ecdfs <- ecdf(snoq)(distinct.snoq)
plot(tcdfs,ecdfs,xlab="Theoretical CDF",ylab="Empirical CDF",xlim=c(0,1),
    ylim=c(0,1))
abline(0,1)
```

#fig("17.4", [两簇高斯混合模型的校准图。对每一个不同的降水量取值 $x,""$，横轴为混合模型预测有 $""<=x$ 降水量的天数比例，纵轴为实际有降水的天数比例 $""<=x.$], image("figures/fig_17_4.png", width: 86%))

```r
plot(x=1:10, y=loglikes,xlab="Number of mixture clusters",
    ylab="Log-likelihood on testing data")
```

#fig("17.5", [不同规模的混合模型的对数似然：在随机选取的一半数据上拟合（训练），在另一半数据上评估（测试）。], image("figures/fig_17_5.png", width: 86%))

```r
snoq.k9 <- normalmixEM(snoq,k=9,maxit=400,epsilon=1e-2)
plot(hist(snoq,breaks=101),col="grey",border="grey",freq=FALSE,
    xlab="Precipitation (1/100 inch)",main="Precipitation in Snoqualmie Falls")
lines(density(snoq),lty=2)
invisible(sapply(1:9,plot.gaussian.clusters,mixture=snoq.k9))
```

#fig("17.6", [同图 17.3，但使用九簇高斯混合模型。], image("figures/fig_17_6.png", width: 86%))

```r
distinct.snoq <- sort(unique(snoq))
tcdfs <- pnormmix(distinct.snoq,mixture=snoq.k9)
ecdfs <- ecdf(snoq)(distinct.snoq)
plot(tcdfs,ecdfs,xlab="Theoretical CDF",ylab="Empirical CDF",xlim=c(0,1),
    ylim=c(0,1))
abline(0,1)
```

#fig("17.7", [九簇高斯混合模型的校准图。], image("figures/fig_17_7.png", width: 86%))

```r
plot(0,xlim=range(snoq.k9$mu),ylim=range(snoq.k9$sigma),type="n",
    xlab="Cluster mean", ylab="Cluster standard deviation")
points(x=snoq.k9$mu,y=snoq.k9$sigma,pch=as.character(1:9),
      cex=sqrt(0.5+5*snoq.k9$lambda))
```

#fig("17.8", [九模高斯混合模型各簇的特征。横轴为簇均值，纵轴为其标准差。代表每个簇的数字的面积与该簇的混合权重成正比。], image("figures/fig_17_8.png", width: 86%))

```r
plot(density(snoq),lty=2,ylim=c(0,0.04),
    main=paste("Comparison of density estimates\n",
              "Kernel vs. Gaussian mixture"),
    xlab="Precipitation (1/100 inch)")
curve(dnormalmix(x,snoq.k9),add=TRUE)
```

#fig("17.9", [虚线：核密度估计。实线：九高斯混合模型。注意，与核密度估计不同，混合模型给负降水量分配的概率可以忽略不计。], image("figures/fig_17_9.png", width: 86%))

```r
plot(x=snoqualmie.classes$day, y=snoqualmie.classes$class,
    xlim=c(1,366),ylim=range(snoq.k9$mu),xaxt="n",
    xlab="Day of year",ylab="Expected precipiation (1/100 inch)",
    pch=16,cex=0.2)
axis(1,at=1+(0:11)*30)
```

#fig("17.10", [按九簇混合模型分类的日期图。横轴：一年中的日期，编号从 1 到 366（以处理闰年）。纵轴：根据当天最可能的类别，该日的预期降水量。], image("figures/fig_17_10.png", width: 86%))

```r
snoq.boot <- boot.comp(snoq,max.comp=10,mix.type="normalmix",
                    maxit=400,epsilon=1e-2)
```

#fig("17.11", [由 `boot.comp()` 生成的直方图。红色竖线标出观测到的对数似然差。], image("figures/fig_17_11.png", width: 86%))

== 17.5 进一步阅读

我对 EM 算法的讲解大量借鉴了 Neal 和 Hinton（1998）。

EM 算法非常有用且通用，被应用于许多含缺失数据或潜变量的问题，实际上已被多次重新发明。（例如，一些估计因子模型的旧方法基本上就是 EM 算法。）“EM 算法”这一名称来自 20 世纪 70 年代后期混合模型的统计学。

时间序列分析和信号处理中的一个常见问题是“滤波”或“状态估计”：有一个我们想知道的未知信号 $S_t,""$，但我们所能观测到的只是某个带噪的、受污染的测量值 $X_t$ = $h(S_t) +eta_t.$（一个历史上重要的、要从带噪测量中估计的“状态”例子是“我们的火箭在哪里、正朝哪个方向飞？”——见 McGee and Schmidt, 1985）。这个问题用 EM 算法求解，把信号作为隐变量；Fraser (2008) 对这类模型以及它们如何使用 EM 给出了非常好的介绍。自 20 世纪 60 年代以来，EM 算法在这种语境下一直被称为“Baum-Welch”算法。（待办:

除了仅仅做密度混合之外，还可以做 pre-Cross-ref

totime dictive 模型，比如回归混合或分类器混合。这里的隐变量 $Z$ 控制使用哪个回归函数。这种 series

chapter） 就是所谓的专家混合模型（mixture-of-experts model）（Jordan and Jacobs, 1994; Jacobs, 1997）——每个预测模型都是一个“专家”，并且可能有一组相当复杂的隐变量来决定何时使用哪个专家。

== 习题

17.1 编写一个函数，从高斯混合模型中进行模拟。通过以下方式检查它是否有效

将其输出上估计出的密度与理论密度进行比较。

17.2 证明 Binom(2$"", 0.75""$ 与 Binom(2$"", 0.25""$ 的混合并不是 Binom(2$"",p""$，对于

#deq(none)[$"any" p$]

17.3 依照 $§17.2,""$，假设我们想通过极大化似然来估计 $lambda_j$。

#deq("17.34")[$1. "Show" "that" \ frac(∂ℓ, ∂lambda j) = sum^(n) w_(i j) \ 2. "Explain" "why" w e "need" t o "add" a "Lagrange" "multiplier" t o "enforce" "the" "constraint" product^K lambda= \ j=1 j$]

1，以及为什么在式 17.10 中可以忽略这一点。

#deq(none)[$3. "Show" "that","including" "the" "Lagrange" "multiplier","the" "optimal" "value" o f lambda i s product^n w/n. \ j_(i=1)i j$]

你能为拉格朗日乘子找到一个简单的表达式吗？

17.4 对两个泊松分布的混合模型，推导其 E 步和 M 步。

17.5 为 $K$ 个高斯分布的混合模型编写 EM 算法的代码。从 $K$ = 3 个高斯分布模拟生成数据。

如果把真实的高斯参数作为初始猜测，你的代码将数据点分配到各簇的效果如何？

如果给定其他初始参数呢？

17.6 证明式 17.18。

17.7 编写一个函数，求用于检验假设的对数似然比的分布。

#deq(none)[$"esis" "that" "the" "mixture" "has" k "Gaussian" "clusters" "against" "the" "alternative" "that" i t "has" k + 1,b y$]

#deq(none)[$"simulating" "from" "the" k-"cluster" "model". "Compare" "the" "output" t o "the" "boot". "comp" "function" ∈$]

```r
mixtools.
```

17.8 编写一个函数，用 EM 算法拟合指数分布的混合模型。

它在发现 Snoqualmie Falls 数据中合理结构方面是否表现更好？

17.9 参照图 17.4 的思路，解释如何利用相对分布图（第 F 章）来检验校准。

图 17.4 中的各行。

17.10 抽象与具体 $§17.2.1$ 中的抽象 EM 算法非常一般化，远比前几页给出的具体算法更一般。

尽管如此，前者

#deq("17.35")[$"reduces" t o "the" "latter" "when" "the" "latent" "variable" Z "follows" a "multinomial" "distribution". \ 1. "Show" "that" "the" M "step" o f "the" "abstract" "EM" "algorithm" i s ≡"alent" t o "solving" \ sum_(i=1)^(n) w i j frac(∂ "log" f(x_i;theta_j), ∂theta_j) = 0 \ "for" "the" "new" theta. \ 2. "Show" "that" "the" "maximization" ∈ "the" E "step" o f "the" "abstract" "EM" "algorithm" "yields" E q.$]

17.13.

