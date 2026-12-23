#import "../template.typ": *

= 第 13 章　Willmore 曲面

曲面 $f : M -> RR^3$ 的弯曲能量 $integral_a^b kappa^2 d s$ 的类比是 *Willmore 泛函* $W(f) = integral_M H^2 "det"$。Willmore 泛函有若干版本，它们在变分法意义下都等价。其中一个版本在把曲面作球面反演变换时保持不变。弹性曲线的类比称为 *Willmore 曲面*。

== 13.1　Willmore 泛函

在曲线 $gamma : [a,b] -> RR^2$ 的语境中，我们详细研究了总曲率平方 $integral kappa^2 d s$（记号见第 7.2 节末尾）。在曲面语境中，这个能量的类比是什么？

可以说，$kappa = 0$ 刻画直线，而直线在所有具有相同端点的曲线中极小化长度。因此 $integral_([a,b]) kappa^2 d s$ 度量偏离长度极小的程度。长度极小曲线的类比是面积极小曲面，即平均曲率 $H = 0$ 的极小曲面。因此，$integral_([a,b]) kappa^2 d s$ 的一个自然类比可以如下定义：

#defn("13.1")[
  若 $f : M -> RR^3$ 是曲面，则
  $ W(f) := integral_M H^2 "det" $
  称为 $f$ 的 *Willmore 泛函*。
]

Willmore 泛函的临界点曲面 $f$ 的特征是：在 $M$ 边界附近固定的条件下，它们“尽可能极小”。

或者可以说，$kappa = 0$ 只发生在直线段上，因此对曲面我们想度量偏离平面的程度。平面片段的参数化以两个主曲率都为零为特征，所以我们想度量 $kappa_1$ 与 $kappa_2$（而不只是它们的平均值 $H$）偏离零的程度。这一推理引出 $integral_([a,b]) kappa^2 d s$ 的另一个类比：

#defn("13.2")[
  若 $f : M -> RR^3$ 是曲面，则
  $ E(f) := 1/4 integral_M (kappa_1^2 + kappa_2^2) "det" = integral_M (H^2 - K/2) "det" $
  称为 $f$ 的*弯曲能量*。
]

弯曲能量的临界点曲面的特征是：在边界附近固定的条件下，它们“尽可能平坦”。

最后，也可以提出不同的愿望，要求曲面“尽可能圆”，即“尽可能接近球面”。鉴于脐点定理 8.12，这促使如下定义：

#defn("13.3")[
  若 $f : M -> RR^3$ 是曲面，则
  $ tilde(W)(f) := 1/4 integral_M (kappa_1 - kappa_2)^2 "det" = integral_M (H^2 - K) "det" $
  称为 $f$ 的*共形不变 Willmore 泛函*。
]

注意，上述三个能量的被积函数只相差一个与 $K "det"$ 成比例的项；因此 Gauss–Bonnet 定理 10.6 告诉我们，在变分法意义下（参见定义 A.4），这三个能量在很大程度上等价：

#thm("13.4")[
  设 $f, tilde(f) : M -> RR^3$ 是两个曲面，使得在 $M$ 内部某个紧集外有 $tilde(f)(p) = f(p)$。则
  $ W(tilde(f)) - W(f) = E(tilde(f)) - E(f) = tilde(W)(tilde(f)) - tilde(W)(f). $
]

对于闭合的曲面，我们看到三个泛函之间的差只依赖于亏格：

#thm("13.5")[
  设 $f : M -> RR^3$ 是亏格为 $g$ 的闭合曲面。则
  $ E(f) = W(f) + 2 pi (g - 1), quad tilde(W)(f) = W(f) + 4 pi (g - 1). $
]

#thm("13.6")[
  下面的估计是尖锐的，即每种情形都存在一个以指定亏格闭合且达到下界的曲面：
  #romlist(
    [若 $M$ 连通且曲面 $f : M -> RR^3$ 以亏格 $0$ 闭合，则 $W(f) >= 4 pi$。],
    [若 $M$ 连通且曲面 $f : M -> RR^3$ 以亏格 $1/2$ 闭合，则 $W(f) >= 12 pi$。],
    [若 $M$ 连通且曲面 $f : M -> RR^3$ 以亏格 $1$ 闭合，则 $W(f) >= 2 pi^2$。],
  )
]

我们不证明这个定理。定理 13.6 的 (i) 由 Tom Willmore 于 1965 年在 [46] 中证明，最小值由圆球面达到。(ii) 由 Rob Kusner 在 [21] 中证明，他同时证明了图 13.1 右侧所示的 Boy 曲面达到最小值 $12 pi$。图 13.2 右侧的两个曲面是 Lawson 曲面，由 Blaine Lawson [23] 发现，分别是在亏格 $g = 2$ 与 $g = 3$ 的所有曲面中极小化 Willmore 泛函的可能候选者 [18]。

#fig("13.1", [具有最小可能 Willmore 泛函 $12 pi$ 的 Boy 曲面。], width: 70%)

#fig("13.2", [左图的环面具有 Willmore 泛函 $2 pi^2$，这在亏格 $g = 1$ 的曲面中是最优的。右侧两个曲面分别是在亏格 $g = 2$ 与 $g = 3$ 的所有曲面中极小化 Willmore 泛函的可能候选者。], width: 78%)

在上面已提到的论文中，Willmore 也把 (iii) 表述为猜想，并证明 $2 pi^2$ 这个值由如下环面实现：把一个半径为 1 的圆绕一条轴旋转，使圆心到轴的距离为 $sqrt(2)$（图 13.2，左）。这个 Willmore 猜想在很长时间里一直是微分几何中著名的公开问题，直到 2012 年 Fernando Marques 与 André Neves 证明了该猜想 [26]。

#remark("13.7")[
  从二十世纪六十年代开始，在 T. Willmore 及其论文 [46] 的推动下，Willmore 泛函临界点的问题变得更加重要。后来人们发现，该理论的部分内容在二十世纪二十年代就已为 Wilhelm Blaschke [6] 及其学生 Gerhard Thomsen [38] 所知。关于该问题贡献的历史综述，见 [47] 的最后一章，或更近的综述 [27]。
]

== 13.2　Willmore 泛函的变分

根据第 13.1 节的讨论，Willmore 泛函 $cal(W)$ 有一些替代版本，它们度量曲面有多“不平”或多“不圆”。那里也解释了，在变分法意义下，所有这些不同版本的 Willmore 泛函都等价。成为 Willmore 泛函的临界点（取哪个版本无关紧要）意味着曲面（至少在局部）是“最优地圆”的。它也意味着，仅通过修改 $f$ 在给定点的一个小邻域而保持曲面其余部分不变，曲面的总曲率量不能减少。

#defn("13.8")[
  若曲面 $f : M -> RR^3$ 是 Willmore 泛函 $cal(W)$ 的临界点，则称它是 *Willmore 曲面*。
]

先对 $cal(W)$ 计算一般变分下的变化率，该变分未必在内部具有支集：

#thm("13.9（Willmore 泛函第一变分公式）")[
  设 $f : M -> RR^3$ 是具有单位法向量 $N$ 及沿边界 $partial M$ 的副法向量场 $B$ 的曲面。设 $t |-> f_t$ 是 $f$ 的变分，其变分向量场为
  $ dot(f) = phi N + d f(Z), $
  其中 $phi in C^infinity(M)$，$Z in Gamma(T M)$。则
  $ (d)/(d t)|_(t=0) cal(W)(f_t) &= -integral_M phi(Delta H + 2 H(H^2 - K)) "det" \
    &quad + integral_(partial M) chevron.l B, H^2 Z - H "grad" phi + phi "grad" H chevron.r d s. $
]

#proofbox[
  利用定理 12.18 以及借自那里的记号 $G := "grad" phi$，得到
  $ (H^2 "det")dot &= (2 H (dif_Z H - 1/2 "div" G - phi(2 H^2 - K)) + H^2 (2 H phi + "div" Z)) "det" \
    &= (2 H chevron.l "grad" H, Z chevron.r - H "div" G - 2 phi H(H^2 - K) + H^2 "div" Z) "det" \
    &= ("div"(H^2 Z) - H "div" G - 2 phi H(H^2 - K)) "det" \
    &= ("div"(H^2 Z - H G) + chevron.l "grad" H, "grad" phi chevron.r - 2 phi H(H^2 - K)) "det" \
    &= ("div"(H^2 Z - H G) + "div"(phi "grad" H) - phi Delta H - 2 phi H(H^2 - K)) "det" \
    &= ("div"(H^2 Z - H G + phi "grad" H) - phi(Delta H + 2 H(H^2 - K))) "det". $
  结合散度定理 12.7，即得结论。 #h(1fr) □
]

作为直接推论，我们得到（参见 [38]）

#thm("13.10")[
  曲面 $f : M -> RR^3$ 是 Willmore 曲面，当且仅当
  $ Delta H + 2 H(H^2 - K) = 0. $
]

圆球面是 Willmore 的，因为其上所有点都是脐点（所以 $H^2 - K = 0$）且 $H$ 为常数（所以 $Delta H = 0$）。此外，所有 $H = 0$ 的曲面（极小曲面）都是 Willmore 的。这里是另一个例子：

#example("13.11")[
  取单位速度曲线 $gamma : [0,L] -> RR^2 subset RR^3$，其中 $RR^2$ 实现为 $RR^3$ 中最后一个坐标为零的点。现在对具有光滑边界的紧区域 $M subset [0,L] times RR$，定义 $gamma$ 上的*柱面* $f : M -> RR^3$：
  $ f(u,v) = gamma(u) + v bold(e)_3. $
  容易验证 $f$ 的 Levi-Civita 联络为 $nabla U = nabla V = 0$，$f$ 的高斯曲率 $K$ 为零，且 $f$ 的平均曲率 $H$ 满足
  $ H(u,v) = kappa(u)/2, quad ("grad" H)(u,v) = (kappa'(u))/2 U(u,v), quad (Delta H)(u,v) = (kappa''(u))/2. $
  这意味着 $gamma$ 上的柱面 $f$ 是 Willmore 的，当且仅当 $gamma$ 是自由弹性的，即
  $ kappa'' + kappa^3/2 = 0. $
  自由弹性曲线上的柱面见图 13.3。
]

#fig("13.3", [自由弹性平面曲线上的柱面是 Willmore 曲面。], width: 72%)

构造 Willmore 曲面还有许多其他方法，其中大部分超出本书范围。图 13.4 中的曲面来自 2019 年的论文 [7]。

#fig("13.4", [另一个 Willmore 曲面。], width: 72%)

== 13.3　球面反演下的 Willmore 泛函

对曲面 $f : M -> RR^3$，Willmore 泛函
$ cal(W)(f) = integral_M H^2 "det" $
显然在把 $f$ 与等距 $g : RR^3 -> RR^3$ 复合后不变。它也在缩放下不变：对 $lambda != 0$，曲面 $tilde(f) = lambda f$ 具有相同的 Willmore 泛函。这是因为在这样的缩放下，$"det"$ 获得因子 $lambda^2$，而 $H$ 获得因子 $1/lambda$。正如名称所示，如果我们考虑 Möbius 不变的 Willmore 泛函
$ tilde(cal(W))(f) = integral_M (H^2 - K) "det", $
则对更一般的变换类也有类似结论；这些变换可以写成等距、缩放与球面反演的复合，即所谓的 *Möbius 变换*（图 13.5）。

#fig("13.5", [图 13.3 与 6.8 中曲面在反演下的像也分别是 Willmore 曲面。], width: 76%)

设 $f : M -> RR^3$ 是使得 $RR^3$ 的原点 $bold(o)$ 不在 $f$ 的像中的曲面。则可以把 $f$ 与所谓的*单位球面反演*
$ g : RR^3 \\ {bold(o)} -> RR^3, quad g(bold(p)) = bold(p)/(chevron.l bold(p), bold(p) chevron.r) $
复合，得到新曲面
$ tilde(f) : M -> RR^3, quad tilde(f) = f/(chevron.l f, f chevron.r). $
计算 $tilde(f)$ 的导数很直接，给出
$ d tilde(f) &= (d f)/(chevron.l f, f chevron.r) - 2 (chevron.l d f, f chevron.r f)/(chevron.l f, f chevron.r^2) \
  &= 1/(chevron.l f, f chevron.r) R d f, $
其中对每个 $p in M$，正交 $(3 times 3)$-矩阵 $R(p) in O(3)$ 作用在 $bold(v) in RR^3$ 上为
$ R(p) bold(v) = bold(v) - 2 (chevron.l f(p), bold(v) chevron.r)/(chevron.l f(p), f(p) chevron.r) f(p). $
对每个 $p in M$，矩阵 $R(p)$ 是反射，因而反定向。单位法向量的符号取决于定向，因此 $tilde(f)$ 的单位法向量场为
$ tilde(N) = -R N = (2 chevron.l N, f chevron.r)/(chevron.l f, f chevron.r) f - N. $

#thm("13.12")[
  在上述情形中，$tilde(f)$ 的诱导度量 $chevron.l dot, dot chevron.r^tilde$、面积形式 $tilde("det")$ 与形状算子 $tilde(A)$ 由
  $ chevron.l dot, dot chevron.r^tilde &= 1/(chevron.l f, f chevron.r^2) chevron.l dot, dot chevron.r, \
    quad tilde("det") &= 1/(chevron.l f, f chevron.r^2) "det", \
    quad tilde(A) &= -chevron.l f, f chevron.r A + 2 chevron.l N, f chevron.r I $
  给出。
]

#proofbox[
  前两个公式直接来自上面的计算。第三个来自
  $ d tilde(N) &= ((2 chevron.l d N, f chevron.r)/(chevron.l f, f chevron.r) - (4 chevron.l N, f chevron.r chevron.l d f, f chevron.r)/(chevron.l f, f chevron.r^2)) f \
    &quad + (2 chevron.l N, f chevron.r)/(chevron.l f, f chevron.r) d f - d N \
    &= 2 chevron.l N, f chevron.r d tilde(f) - chevron.l f, f chevron.r d tilde(f) compose A. $
  #h(1fr) □
]

#thm("13.13")[
  若 $tilde(f)$ 由 $f$ 经单位球面反演得到，则
  $ tilde(cal(W))(tilde(f)) = tilde(cal(W))(f). $
]

#proofbox[
  由定理 13.12，$tilde(f)$ 的主曲率 $tilde(kappa)_1, tilde(kappa)_2$ 满足
  $ tilde(kappa)_2 - tilde(kappa)_1 = -chevron.l f, f chevron.r (kappa_2 - kappa_1). $
  因此
  $ (tilde(H)^2 - tilde(K)) tilde("det") = 1/4 (tilde(kappa)_2 - tilde(kappa)_1)^2 tilde("det") = 1/4 (kappa_2 - kappa_1)^2 "det" = (H^2 - K) "det". $
  #h(1fr) □
]

#thm("13.14")[
  若 $f$ 是 Willmore 曲面，则其在单位球面反演下的像 $tilde(f)$ 也是 Willmore 曲面。
]

#proofbox[
  由定理 13.4，$tilde(cal(W))$ 与 $cal(W)$ 有相同临界点；由定理 13.13，单位球面反演把 $tilde(cal(W))$ 的临界点映到 $tilde(cal(W))$ 的临界点。 #h(1fr) □
]

图 13.6 右侧的曲面展示了欧拉早已知道的一个极小曲面（左图）在反演下的像，即所谓的悬链面 $f : M -> RR^3$，由
$ f(u,v) = vec((1 + u^2 + v^2)/(u^2 + v^2) u, (1 + u^2 + v^2)/(u^2 + v^2) v, log(u^2 + v^2)) $
给出。

#fig("13.6", [悬链面（左）及其在球面反演下的像（右）。], width: 76%)

所以，通过反演我们已经遇到的曲面，还可以得到更多的 Willmore 曲面（见图 13.5）。
