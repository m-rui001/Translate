// 14 Light Transport II: Volume Rendering
#import "../cetz_figs.typ": *
= 第 14 章 光传输 II：体积渲染

第 11 章中介绍的用于表示参与介质的抽象描述了介质如何散射光线，但并未提供模拟场景中光传输全局效应的能力。这种情况与 BSDF 类似：它们描述的是局部效应，但为了渲染图像，必须从第 13 章开始引入考虑直接光照和相互反射的积分器。本章将对体积散射做同样的事情。

我们从传输方程的介绍开始，它将光传输方程加以推广，用于描述含参与介质的场景中辐射亮度的平衡分布。与 11.2 节中的透射率方程类似，传输方程有一个零散射推广形式，允许对非均匀介质进行采样以实现无偏积分。我们还将介绍它的路径积分表述，它推广了 13.1.4 节中的表面路径积分。

接下来的几节讨论传输方程解的实现。14.2 节介绍两个 #raw("Integrator")，它们使用蒙特卡洛积分求解完整的传输方程，使得渲染具有复杂体积效应的场景成为可能。14.3 节随后描述 #raw("LayeredBxDF") 的实现，它求解传输方程的一维特化形式，用于建模表面处分层材料的散射。

== 14.1 传输方程

传输方程是支配光在吸收、发射和散射辐射的介质中行为的基本方程。它考虑了第 11 章中描述的所有体积散射过程——吸收、发射、内散射和外散射——从而给出一个描述辐射亮度平衡分布的方程。光传输方程实际上是它的一个特例：由于不存在参与介质而得到简化，并针对表面散射做了特化。（我们也等价地将传输方程称为#emph[体积光传输方程]。）

在其最基本的形式中，传输方程是一个积分微分方程，描述沿一束光的辐射亮度在空间某点处如何变化。它的推导方式是：从沿光束增加能量的过程（发射和内散射）中减去沿光束减少能量的散射过程（吸收和外散射）的效应。

首先，回顾 11.1.4 节中的源函数 $L_(upright(s))$：它给出了介质中某点 $upright(p)$ 处沿方向 $omega$ 的辐射亮度由于发射以及来自介质中其他点的内散射光而产生的变化：

#align(center)[$ L_(upright(s)) (upright(p) , omega) = frac(sigma_(upright(a)) (upright(p) , omega), sigma_(upright(t)) (upright(p) , omega)) L_(upright(e)) (upright(p) , omega) + frac(sigma_(upright(s)) (upright(p) , omega), sigma_(upright(t)) (upright(p) , omega)) integral_(cal(S)^(2)) p (upright(p) , omega_(upright(i)) , omega) L_(upright(i)) (upright(p) , omega_(upright(i))) upright(d) omega_(upright(i)) . $]

源函数考虑了所有为光线增加辐射亮度的过程。

衰减系数 $sigma_(upright(t)) (upright(p) , omega)$ 考虑了所有在某点处减少辐射亮度的过程：吸收和外散射。描述其效应的微分方程，即式 (11.4)，为

#align(center)[$ upright(d) L_(upright(o)) (upright(p) , omega) = - sigma_(upright(t)) (upright(p) , omega) L_(upright(i)) (upright(p) , - omega) upright(d) t . $]

将这两种效应相加，即可得到沿光线某点 $upright(p)' = upright(p) + t omega$ 处辐射亮度的总微分变化，也就是传输方程的积分微分形式：#footnote[由于源函数中存在对球面的积分，它是一个积分微分方程。]

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ frac(∂, ∂ t) L_(upright(o)) (upright(p)' , omega) = - sigma_(upright(t)) (upright(p)' , omega) L_(upright(i)) (upright(p)' , - omega) + sigma_(upright(t)) (upright(p)' , omega) L_(upright(s)) (upright(p)' , omega) . $, text(size: 8.5pt)[( 14.1 )])

（源函数中的 $sigma_(upright(t))$ 调制因子考虑了该点处介质的密度。）

在合适的边界条件下，这个方程可以转化为一个纯积分方程，描述沿光线无穷多点上参与介质的效应。例如，如果我们假设场景中没有表面，从而光线永远不会被阻挡且长度无限，那么传输方程的积分形式为

#align(center)[$ L_(upright(i)) (upright(p) , omega) = integral_(0)^(∞) T_(upright(r)) (upright(p)' → upright(p)) sigma_(upright(t)) (upright(p)' , omega) L_(upright(s)) (upright(p)' , - omega) upright(d) t . $]

（见图 14.1。）这个方程的含义相当直观：它只是说，从给定方向到达某点的辐射亮度，是通过累加沿光线所有点处增加的辐射亮度得到的。沿光线每个点处增加的辐射亮度中能够到达光线起点的部分，会被到该点的光束透射率所衰减。

#figure(
  [
#image("/figures/Light_Transport_II_Volume_Rendering__pha14f01.png", width: 455.0pt)
  ],
  caption: [图 14.1：传输方程给出了考虑参与介质效应后，点 $L_(upright(i)) (upright(p) , omega)$ 处的入射辐射亮度。沿光线的每个点 $upright(p)'$ 处，源函数 $L_(upright(s)) (upright(p)' , - omega)$ 给出该点由于散射和发射而增加的微分辐射亮度。这部分辐射亮度随后被从点 $upright(p)'$ 到光线起点的光束透射率 $T_(r) (upright(p)' → upright(p))$ 所衰减。],
  numbering: none,
  gap: 8pt,
)

更一般地说，如果场景中存在反射或发射表面，光线并不一定具有无限长度，光线首先击中的表面会影响其辐射度：该表面在交点处增加出射辐射度，并阻止沿光线超过交点处的点的辐射度对光线起点的辐射度做出贡献。如果一条光线 ($upright(p)$, $omega$) 在沿光线的参数距离 $t$ 处的某个点 $upright(p)_(upright(s))$ 与一个表面相交，那么传输积分方程为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ L_(upright(i)) (upright(p) , omega) = T_(upright(r)) (upright(p)_(upright(s)) → upright(p)) L_(upright(o)) (upright(p)_(upright(s)) , - omega) + integral_(0)^(t) T_(upright(r)) (upright(p)' → upright(p)) sigma_(upright(t)) (upright(p)' , omega) L_(upright(s)) (upright(p)' , - omega) upright(d) t' , $, text(size: 8.5pt)[( 14.2 )])

其中 $upright(p)' = upright(p) + t' omega$ 是沿光线上的点（图 14.2）。

#figure(
  [
#image("/figures/Light_Transport_II_Volume_Rendering__pha14f02.png", width: 455.0pt)
  ],
  caption: [图 14.2：对于与表面相交的有限光线，入射辐射度 $L_(upright(i)) (upright(p) , omega)$ 等于表面的出射辐射度 $L_(upright(o)) (upright(p)_(upright(s)) , - omega)$ 乘以到达表面的光束透射率，再加上从 $upright(p)$ 到 $upright(p)_(upright(s))$ 沿光线所有点贡献的附加辐射度。],
  numbering: none,
  gap: 8pt,
)

该方程描述了对沿光线辐射度有贡献的两种效应。第一，由表面沿光线反向反射的辐射度由 $L_(upright(o))$ 项给出，它表示表面发射和反射的辐射度。该辐射度可能被参与介质衰减；从光线起点到点 $upright(p)_(upright(s))$ 的光束透射率解释了这一点。第二项解释了由于体积散射和发射而沿光线直到光线与表面相交点处累积的附加辐射度；超出该点的部分不会影响沿光线的辐射度。

=== 14.1.1 零散射扩展

在第 11.2.1 节中我们看到了零散射的价值，它使得可以从一个修改后的透射率方程进行采样，并使用如 delta 跟踪和比率跟踪等算法计算两点之间透射率的无偏估计。零散射可以以类似的方式应用于传输方程，带来类似的好处。

为了简化下文的记号，我们将假设各种散射系数 $sigma$ 不随方向变化。与之前一样，我们还假设零散射系数 $sigma_(upright(n))$ 是非负的，并且已被设置为使介质密度均匀化为一个固定的主导函数 $sigma_(upright("maj")) = sigma_(upright(n)) + sigma_(upright(t))$。这两种简化都不会影响以下推导的进程；这两种推广都可以很容易地重新引入。

利用方程 (11.11) 中的关系式 $sigma_(upright(t)) = sigma_(upright("maj")) - sigma_(upright(n))$，可以找到传输方程的零散射推广形式。如果将该代入代入积分微分形式的传输方程，即方程 (14.1)，并应用沿光线距离 $t$ 处表面的边界条件，那么结果可以变换为纯积分方程

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ mat(delim: #none, align: #left, L_(upright(i)) (upright(p) , omega) =, T_(upright("maj")) (upright(p)_(upright(s)) → upright(p)) L_(upright(o)) (upright(p)_(upright(s)) , - omega); , + sigma_(upright("maj")) integral_(0)^(t) T_(upright("maj")) (upright(p)' → upright(p)) L_(upright(n)) (upright(p)' , - omega) upright(d) t' ,) $, text(size: 8.5pt)[( 14.3 )])

其中 $upright(p)' = upright(p) + t' omega$ 与之前一样，并且我们引入了 $T_(upright("maj"))$ 来表示同时考虑了常规衰减和零散射的主导透射率。按照之前相同的约定，即 $d = ‖ upright(p) - upright(p)' ‖$ 是点 $upright(p)$ 和 $upright(p)'$ 之间的距离，它为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ T_(upright("maj")) (upright(p)' → upright(p)) = upright(e)^(integral_(0)^(d) - (sigma_(upright(t)) (upright(p) + t omega) + sigma_(upright(n)) (upright(p) + t omega)) upright(d) t) = upright(e)^(- sigma_(upright("maj")) d) . $, text(size: 8.5pt)[( 14.4 )])

零散射源函数 $L_(upright(n))$ 是方程 (11.3) 中的源函数 $L_(upright(s))$ 加上一个新的第三项：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ mat(delim: #none, align: #left, L_(upright(n)) (upright(p) , omega) =, frac(sigma_(upright(a)) (upright(p)), sigma_(upright("maj"))) L_(upright(e)) (upright(p) , omega) + frac(sigma_(upright(s)) (upright(p)), sigma_(upright("maj"))) integral_(cal(S)^(2)) p (upright(p) , omega_(upright(i)) , omega) L_(upright(i)) (upright(p) , omega_(upright(i))) upright(d) omega_(upright(i)); , + frac(sigma_(upright(n)) (upright(p)), sigma_(upright("maj"))) L_(upright(i)) (upright(p) , omega) .) $, text(size: 8.5pt)[( 14.5 )])

由于它包含了零散射引起的衰减，$T_(upright("maj"))$ 始终小于或等于实际透射率。因此，方程 (14.3) 中的乘积 $T_(upright("maj")) L_(upright(o))$ 可能小于离开表面的实际辐射度贡献 $T_(upright(r)) L_(upright(o))$。然而，任何这样的不足都会由方程 (14.5) 的最后一项来补偿。

=== 14.1.2 求值传输方程

零散射传输方程中的 $T_(upright("maj"))$ 因子为在介质中沿光线采样距离 $t$ 提供了一个方便的分布，从而引出了体积路径追踪算法，我们现在将描述该算法。（我们将得到的算法有时被描述为使用 delta 跟踪来求解传输方程，因为这是它用于确定吸收和散射事件位置所使用的采样技术。）

如果我们暂时假设场景中没有几何体，那么零散射传输方程，即方程 (14.3)，可简化为

#align(center)[$ L_(upright(i)) (upright(p) , omega) = sigma_(upright("maj")) integral_(0)^(∞) T_(upright("maj")) (upright(p)' → upright(p)) L_(upright(n)) (upright(p)' , - omega) upright(d) t' . $]

由于零散射使主导介质变得均匀，$sigma_(upright("maj")) T_(upright("maj"))$ 可以被精确采样。路径追踪算法的第一步是从其分布中采样一个点 $upright(p)'$，得到估计量

#align(center)[$ L_(upright(i)) (upright(p) , omega) ≈ frac(sigma_(upright("maj")) T_(upright("maj")) (upright(p)' → upright(p)) L_(upright(n)) (upright(p)' , - omega), p (upright(p)')) . $]

从第 A.4.2 节我们知道，从指数分布 $upright(e)^(- sigma_(upright("maj")) t)$ 中采样距离 $t$ 的概率密度函数（PDF）是 $p (t) = sigma_(upright("maj")) upright(e)^(- sigma_(upright("maj")) t)$，因此估计量可简化为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ L_(upright(i)) (upright(p) , omega) ≈ L_(upright(n)) (upright(p)' , - omega) . $, text(size: 8.5pt)[( 14.6 )])

剩下的是对 $L_(upright(n))$ 求值。

因为 $sigma_(upright("maj")) = sigma_(upright(a)) + sigma_(upright(s)) + sigma_(upright(n))$，方程 (14.5) 每一项中的初始 $sigma$ 因子可以被视为三个概率，其总和为 1。如果按照其概率随机选择三项中的一项，并在去掉该因子的情况下对项的其余部分求值，那么结果的期望值等于 $L_(upright(n))$。考虑如何对每一项求值：

- 如果选择了 $sigma_(upright(a))$ 项，则返回 $L_(upright(e)) (upright(p)' , omega)$ 处的发射，采样终止。

- 对于 $sigma_(upright(s))$ 项，必须对球面方向上的积分进行估计。从某个分布中采样一个方向 $omega'$，然后递归地对 $L_(upright(i)) (upright(p)' , omega')$ 进行求值，并以相位函数与采样方向 $omega'$ 的概率之比进行加权。

- 如果选择了零散射项，则需要对 $L_(upright(i)) (upright(p)' , omega)$ 求值，这同样可以递归处理。



对于包含表面散射的完整传输方程，表面散射项和沿光线范围上的积分都会导致传输方程的递归求值。然而，在路径追踪的背景下，我们希望只对其中一项求值，以避免工作量的指数级增长。因此，我们首先定义一个概率 $q$ 用于估计表面散射项；否则对体积散射求值。给定这样一个 $q$，蒙特卡罗估计量

#align(center)[$ L_(upright(i)) (upright(p) , omega) ≈ cases(frac(T_(upright("maj")) (upright(p)_(upright(s)) → upright(p)) L_(upright(o)) (upright(p)_(upright(s)) , - omega), q) , & "以概率" q, frac(sigma_(upright("maj")) integral_(0)^(t) T_(upright("maj")) (upright(p)' → upright(p)) L_(upright(n)) (upright(p)' , - omega) upright(d) t', 1 - q) , & "否则") $]

在期望意义上给出 $L_(upright(i)) (upright(p) , omega)$。

对 $q$ 的一个好选择是令其等于 $T_(upright("maj")) (upright(p)_(upright(s)) → upright(p))$。这样，表面散射以与到表面的透射率成比例的概率被求值，且比值 $T_(upright("maj")) / q$ 等于 1，只剩下 $L_(upright(o))$ 因子。此外，可以使用一个采样技巧在这两项之间进行选择：如果从 $sigma_(upright("maj")) T_(upright("maj"))$ 的分布中抽取一个样本 $t' ∈ [0 , ∞)$，那么 $t' > t$ 的概率等于 $T_(upright("maj")) (upright(p)_(upright(s)) → upright(p))$。（这可以通过对 $T_(upright("maj"))$ 的 PDF 积分以求得其累积分布函数（CDF），然后考虑其 CDF 在 $t$ 处的值来证明。）使用这一技术，然后进行与得到方程 (14.6) 相同的简化，我们得到估计量

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ L_(upright(i)) (upright(p) , omega) ≈ cases(L_(upright(o)) (upright(p)_(upright(s)) , omega) , & "若" t' > t, L_(upright(n)) (upright(p)' , - omega) , & "否则" .) $, text(size: 8.5pt)[( 14.7 )])

从这里开始，表面的出射辐射度可以使用第 13 章中介绍的技术进行估计，而 $L_(upright(n))$ 可以按照前文所述进行估计。

=== 14.1.3 主导透射率采样

到目前为止，我们在呈现体积路径追踪时假设 $sigma_(upright("maj"))$ 沿光线是常数，因此 $T_(upright("maj"))$ 是单个指数函数。然而，这些假设与 #raw("Medium") 实现通过其 #raw("RayMajorantIterator") 提供的分段常数主导函数的区段并不兼容。我们现在将解决这一不兼容问题。

#figure(
  [
#image("/figures/Light_Transport_II_Volume_Rendering__pha14f03.svg", width: 305.7pt)
  ],
  caption: [图 14.3：(a) 对于沿光线各段上定义的分段常数主项，对应的光学厚度 $tau$ 是一个分段线性函数。(b) 对负光学厚度取指数，即可得到沿光线各点的透射率。透射率函数是连续且递减的，但在段与段之间的过渡处一阶导数不连续。],
  numbering: none,
  gap: 8pt,
)

图 14.3 展示了沿一条光线的若干主项示例、它们积分得到的光学厚度，以及由此得到的主项透射率函数。透射率函数是连续且严格递减的，只是递减速率取决于沿光线各点处的主项。若积分从 $t = 0$ 开始，并将第 $i$ 段的主项记为 $sigma_(upright("maj"))^(i)$、其端点记为 $upright(p)_(i)$，则透射率可以写为

#align(center)[$ T_(upright("maj")) (upright(p) → upright(p)') = T_(upright("maj"))^(1) (upright(p) → upright(p)_(1)) T_(upright("maj"))^(2) (upright(p)_(1) → upright(p)_(2)) ⋯ T_(upright("maj"))^(n) (upright(p)_(n - 1) → upright(p)') $]

其中 $T_(upright("maj"))^(i)$ 是第 $i$ 段的透射率函数，点 $upright(p)'$ 是第 $n$ 段的端点。（这一关系利用了式 (11.6) 中透射率的乘法性质。）

给定估计如下形式积分的一般任务

#align(center)[$ integral_(0)^(t) sigma_(upright("maj")) (upright(p)') T_(upright("maj")) (upright(p) → upright(p)') f (upright(p)') upright(d) t' $]

其中 $upright(p)' = upright(p) + t' omega$ 且 $omega = hat(upright(p)' - upright(p))$，将积分改写为对各个主项段分别进行会很有用，这样可得

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ mat(delim: #none, align: #left, sigma_(upright("maj"))^(1), integral_(0)^(t_(1)) T_(upright("maj"))^(1) (upright(p) → upright(p)') f (upright(p)') upright(d) t'; , + sigma_(upright("maj"))^(1) T_(upright("maj"))^(1) (upright(p) → upright(p)_(1)) sigma_(upright("maj"))^(2) integral_(t_(1))^(t_(2)) T_(upright("maj"))^(2) (upright(p)_(1) → upright(p)') f (upright(p)') upright(d) t'; , + sigma_(upright("maj"))^(1) T_(upright("maj"))^(1) (upright(p) → upright(p)_(1)) sigma_(upright("maj"))^(2) T_(upright("maj"))^(2) (upright(p)_(1) → upright(p)_(2)) integral_(t_(2))^(t_(3)) T_(upright("maj"))^(3) (upright(p)_(2) → upright(p)') f (upright(p)') upright(d) t' + ⋯ .) $, text(size: 8.5pt)[( 14.8 )])

注意，每一项的贡献都会被之前各段的透射率和主项所调制。

式 (14.8) 的形式暗示了一种采样策略：我们首先从 $T_(upright("maj"))^(1)$ 的分布 $p_(1)$ 中采样一个值 $t'_(1)$；若 $t'_(1)$ 小于 $t_(1)$，则在采样点 $upright(p)'$ 处求估计量的值：

#align(center)[$ frac(sigma_(upright("maj"))^(1) T_(upright("maj"))^(1) (upright(p) → upright(p)') f (upright(p)'), p_(1) (t'_(1))) = f (upright(p)') . $]

应用与导出式 (14.7) 相同的思路，否则我们继续考虑第二项，从 $T_(upright("maj"))^(2)$ 的分布中抽取一个样本 $t'_(2)$，从 $t_(1)$ 处开始。若采样点位于该段的端点 $t'_(2) < t_(2)$ 之前，则我们得到估计量

#align(center)[$ frac(sigma_(upright("maj"))^(1) T_(upright("maj"))^(1) (upright(p) → upright(p)_(1)) sigma_(upright("maj"))^(2) T_(upright("maj"))^(2) (upright(p)_(1) → upright(p)') f (upright(p)'), "probability" {t'_(1) > t_(1)} p_(2) (t'_(2))) . $]

由于 $t'_(1) > t$ 等于 $sigma_(upright("maj"))^(1) T_(upright("maj"))^(1) (upright(p) → upright(p)_(1))$ 的概率，第二项的估计量同样简化为 $f (upright(p)')$。否则，对后续各段采用同样的采样策略，最终也会得到相同的简化估计量。此外还可以证明，在任何一段中都没有生成样本的概率等于从 0 到 $t$ 的完整主项透射率，而这正是式 (14.7) 中表面/体积估计量所需的概率。

#raw("SampleT_maj()") 函数实现了这一采样策略，处理了遍历各 #raw("RayMajorantSegment") 并对其进行采样的细节。其功能将在后续的体积积分器中被反复使用。

```
<<Medium Sampling Functions>>=
template <typename F>
SampledSpectrum SampleT_maj(Ray ray, Float tMax, Float u,
    RNG &rng, const SampledWavelengths &lambda, F callback);
```

除了接受一条光线以及由 #raw("tMax") 指定的沿光线端点之外，#raw("SampleT_maj()") 还接受一个均匀样本和一个用于生成任何所需额外样本的 #raw("RNG")。这使得它可以沿光线使用来自 #raw("Sampler") 的一个分布良好的值来做第一个采样决策，同时在需要更多样本时避免消耗数量可变且无上界的样本维度（回顾 8.3 节关于样本维度消耗一致性的重要性的讨论）。

所提供的 #raw("SampledWavelengths") 扮演着它们通常的角色，不过其中第一个还有额外的含义：对于散射性质随波长变化的介质，采样时使用第一个波长处的主项。另一种做法是对每个波长独立采样，但这会导致在路径追踪等算法中需要求值的样本数量爆炸式增长。如果使用多重重要性采样（MIS），对单个波长进行采样也能很好地评估所有波长的贡献；这一主题将在 14.2.2 节进一步讨论。

回调函数是传给 #raw("SampleT_maj()") 的最后一个参数。这与 #raw("pbrt") 的其他采样方法有显著区别：那些方法每次被调用时都只生成一个样本（有时不生成样本）。然而，在对具有空散射的介质进行采样时，往往需要沿同一条光线连续生成一系列样本。（11.2.1 节描述的 delta tracking 就是这类算法的一个例子。）因此，#raw("SampleT_maj()") 每次取得样本时都会调用所提供的回调函数。回调处理完样本后，应返回一个布尔值，指示是否应从所提供的样本开始重新采样。采用这种实现方式，#raw("SampleT_maj()") 可以在沿光线的各样本之间维护诸如 #raw("RayMajorantIterator") 之类的状态，从而提高效率。

回调函数的签名应当如下：

```
bool callback(Point3f p, MediumProperties mp, SampledSpectrum sigma_maj,
              SampledSpectrum T_maj)
```

回调的每次调用都会传入沿光线的一个采样点、该点处介质对应的 #raw("MediumProperties") 和 $sigma_(upright("maj"))$，以及主项透射率 $T_(upright("maj"))$。#raw("callback") 第一次被调用时，主项透射率是从光线起点到该样本的；后续每次调用给出的则是从上一个样本到当前样本的透射率。

采样结束后，#raw("SampleT_maj()") 返回从介质中最后一个采样点（若未生成任何样本，则为光线起点）到光线端点的主项透射率 $T_(upright("maj"))$（见图 14.4）。

#figure(
  [
#image("/figures/Light_Transport_II_Volume_Rendering__pha14f04.png", width: 455.0pt)
  ],
  caption: [图 14.4：除了在介质中的采样点（图中以实心圆点表示）处调用所提供的回调函数之外，#raw("SampleT_maj()") 函数还返回从最后一个采样点到所给 $t_(upright("max"))$ 值的主项透射率 $T_(upright("maj"))$。],
  numbering: none,
  gap: 8pt,
)

仿佛这一切还不够复杂，#raw("SampleT_maj()") 的实现一开始就有一段棘手的 C++ 代码。我们稍后会介绍 #raw("SampleT_maj()") 的另一个变体，它根据被采样的 #raw("Medium") 的具体类型进行模板化。为了调用正确的模板特化版本，我们必须确定光线穿过的是哪种类型的 #raw("Medium")。从概念上讲，我们希望使用 #raw("TaggedPointer::Is()") 方法做如下事情：

```
if (ray.medium.Is<HomogeneousMedium>())
   SampleT_maj<HomogeneousMedium>(ray, tMax, u,rng, lambda, func);
else if (ray.medium.Is<UniformGridMedium>())
   //  …
```

然而，在 #raw("SampleT_maj()") 函数中枚举 #raw("pbrt") 中实现的所有介质是不可取的：这会给想要用新的 #raw("Medium") 扩展系统的用户增加一个意料之外且令人困惑的额外步骤。因此，第一个 #raw("SampleT_maj()") 函数利用 #raw("Medium") 的 #raw("TaggedPointer") 的动态分发能力以及一个泛型 lambda 函数 #raw("sample") 来确定 #raw("Medium") 的类型。#raw("TaggedPointer::Dispatch()") 最终会把 #raw("Medium") 指针传回给 #raw("sample")；由于该参数被声明为 #raw("auto")，它在被调用时会获得介质的实际类型。这样，下面的函数与上面的代码功能等价，但无需进一步修改就能自然处理 #raw("Medium") 类声明中列出的所有介质。

```
<<Medium Sampling Function Definitions>>+=
template <typename F>
SampledSpectrum SampleT_maj(Ray ray, Float tMax, Float u, RNG &rng,
                            const SampledWavelengths &lambda, F callback) {
    auto sample = [&](auto medium) {
        using M = typename std::remove_reference_t<decltype(*medium)>;
        return SampleT_maj<M>(ray, tMax, u, rng, lambda, callback);
    };
    return ray.medium.Dispatch(sample);
}
```

有了介质的具体类型之后，我们就可以继续执行 #raw("SampleTmaj()") 的第二个实例，它现在可以基于该类型进行特化。

```
<<Medium Sampling Function Definitions>>+=
template <typename ConcreteMedium, typename F>
SampledSpectrum SampleT_maj(Ray ray, Float tMax, Float u, RNG &rng,
                            const SampledWavelengths &lambda, F callback) {
    <<Normalize ray direction and update tMax accordingly>>
    <<Initialize MajorantIterator for ray majorant sampling>>
    <<Generate ray majorant samples until termination>>
}
```

该函数首先将光线方向归一化，使得沿光线的参数距离直接对应于到光线起点的距离。这简化了函数其余部分中后续的透射率计算。由于归一化会缩放方向的长度，#raw("tMax") 端点也必须相应更新，使其对应于光线上的同一个点。

```
<<Normalize ray direction and update tMax accordingly>>=
tMax *= Length(ray.d);
ray.d = Normalize(ray.d);
```

由于介质的实际类型已知，且所有 #raw("Medium") 实现都必须定义一个 #raw("MajorantIterator") 类型（参见第 11.4.1 节），因此介质的迭代器类型可以直接声明为一个栈上分配的变量。这带来了许多好处：不仅避免了动态分配的开销，而且后续在该函数中对迭代器的 #raw("Next()") 方法的调用都是常规方法调用，甚至可以由编译器内联展开；它们无需动态派发。知道介质类型的另一个额外好处是可以直接调用相应的 #raw("SampleRay()") 方法，而无需在此处承担动态派发的开销。

```
<<Initialize MajorantIterator for ray majorant sampling>>=
ConcreteMedium *medium = ray.medium.Cast<ConcreteMedium>();
typename ConcreteMedium::MajorantIterator iter =
    medium->SampleRay(ray, tMax, lambda);
```

迭代器初始化后，就可以沿光线进行采样了。这里声明的 #raw("T_maj") 变量用于跟踪从光线起点或沿光线的前一个采样点（取决于是否已生成采样）开始累积的 majorant 透射率。

```
<<Generate ray majorant samples until termination>>=
SampledSpectrum T_maj(1.f);
bool done = false;
while (!done) {
    <<Get next majorant segment from iterator and sample it>>
}
return SampledSpectrum(1.f);
```

如果迭代器没有更多的 majorant 区间可以提供，则采样完成。在这种情况下，重要的是返回 #raw("T_maj") 中累积的任何 majorant 透射率；它表示到光线端点的剩余透射率。否则，在沿该区间继续采样之前，需要处理一些细节。

```
<<Get next majorant segment from iterator and sample it>>=
pstd::optional<RayMajorantSegment> seg = iter.Next();
if (!seg)
    return T_maj;
<<Handle zero-valued majorant for current segment>>
<<Generate samples along current majorant segment>>
```

如果 majorant 在第一个波长上的值为 0，则沿该区间没有可采样的内容。处理这种情况很重要，否则该函数中后续对 #raw("SampleExponential()") 的调用将返回无穷大值，进而导致出现非数字（not-a-number）值。由于其他波长自身的 majorant 可能不为零，因此即使第一个波长的透射率保持不变，我们仍必须为该区间的 majorant 透射率更新 #raw("T_maj")。

```
<<Handle zero-valued majorant for current segment>>=
if (seg->sigma_maj[0] == 0) {
    Float dt = seg->tMax - seg->tMin;
    <<Handle infinite dt for ray majorant segment>>
    T_maj *= FastExp(-dt * seg->sigma_maj);
    continue;
}
```

在调用指数函数之前，必须处理一个边界情况。如果 #raw("tMax") 保存的是 IEEE 浮点无穷大值，那么 #raw("dt") 也会是无穷大；此时必须将其降低为最大的有限 #raw("Float")。这是必要的，因为在浮点运算中，零乘以无穷大会得到非数字值（而任何非零值乘以无穷大则得到无穷大）。否则，对于任何 majorant 值为零的 #raw("sigma_maj") 波长，非数字值就会被传递给 #raw("FastExp()")。

```
<<Handle infinite dt for ray majorant segment>>=
if (IsInf(dt))
    dt = std::numeric_limits<Float>::max();
```

除此之外，实现会尝试在当前区间上生成一个采样。这项工作位于一个 #raw("while") 循环内，以便可以沿该区间生成多个采样。

```
<<Generate samples along current majorant segment>>=
Float tMin = seg->tMin;
while (true) {
    <<Try to generate sample along current majorant segment>>
}
```

在通常情况下，根据概率密度函数 $sigma_(upright("maj")) upright(e)^(- sigma_(upright("maj")) t)$ 对距离进行采样。对位于当前 majorant 区间内的采样和超过该区间的采样分别进行不同的处理。

这段代码中需要注意的一个细节是，一旦均匀采样值 #raw("u") 被使用，就会立即使用提供的 #raw("RNG") 生成一个新的替换值。通过这种方式，该方法维护了 #raw("u") 始终是有效独立采样值的不变量。虽然这会导致每次调用 #raw("SampleT_maj()") 时对 #raw("RNG::Uniform()") 多出一次额外的调用，但它确保了提供给该方法的初始 #raw("u") 值仅被使用一次。

```
<<Try to generate sample along current majorant segment>>=
Float t = tMin + SampleExponential(u, seg->sigma_maj[0]);
u = rng.Uniform<Float>();
if (t < seg->tMax) {
    <<Call callback function for sample within segment>>
} else {
    <<Handle sample past end of majorant segment>>
}
```

对于位于区间范围内的采样，通过累积从 #raw("tMin") 到采样点的透射率，可以找到要传递给回调函数的最终 majorant 透射率。其余必要的介质属性可以通过 #raw("SamplePoint()") 获得。如果回调函数返回 #raw("false") 以指示采样应当结束，那么我们需要从双重嵌套的 #raw("while") 循环中跳出；一条 #raw("break") 语句负责跳出内层循环，而将 #raw("done") 设置为 #raw("true") 则使外层循环终止。

如果回调返回 #raw("true")，表示采样应当在刚刚生成的采样处重新开始，则累积的透射率被重置为 1，并且 #raw("tMin") 被更新为刚取得的采样位置。

```
<<Call callback function for sample within segment>>=
T_maj *= FastExp(-(t - tMin) * seg->sigma_maj);
MediumProperties mp = medium->SamplePoint(ray(t), lambda);
if (!callback(ray(t), mp, seg->sigma_maj, T_maj)) {
    done = true;
    break;
}
T_maj = SampledSpectrum(1.f);
tMin = t;
```

如果采样的距离 $t$ 超过了区间的末端，则该区间内不存在介质交互，将进入下一个区间（如果有的话）。在这种情况下，必须将直到该区间末端的 majorant 透射率累积到 #raw("T_maj") 中，以便在下一个有效采样（如果有的话）时提供沿光线的完整 majorant 透射率。

```
<<Handle sample past end of majorant segment>>=
Float dt = seg->tMax - tMin;
T_maj *= FastExp(-dt * seg->sigma_maj);
break;
```

=== 14.1.4 广义路径空间

正如将光传输方程（LTE）表示为散射事件路径之和是有帮助的一样，将无散射（null-scattering）传输积分方程表示成这种形式也是有益的。这样做使得可以应用诸如多重重要性采样之类的方差缩减技术，并且这是构建感知参与介质的双向积分器的先决条件。

回想第 13.1.4 节中，如何将 LTE 的表面形式反复代入其自身，从而推导出长度为 $n$ 的路径的路径空间贡献函数

#align(center)[$ P (overline(upright(p))_(n)) = underbrace(integral_(A) integral_(A) ⋯ integral_(A), n - 1) L_(upright(e)) (upright(p)_(n) → upright(p)_(n - 1)) T (overline(upright(p))_(n)) upright(d) A (upright(p)_(2)) ⋯ upright(d) A (upright(p)_(n)) , $]

其中吞吐量（throughput）$T (overline(upright(p))_(n))$ 定义为

#align(center)[$ T (overline(upright(p))_(n)) = product_(i = 1)^(n - 1) f (upright(p)_(i + 1) → upright(p)_(i) → upright(p)_(i - 1)) G (upright(p)_(i + 1) ↔ upright(p)_(i)) . $]

先前的这个定义只适用于表面，但使用类似的代入传输积分方程的方法，可以推导出感知介质的路径积分。推导过程繁琐，这里我们只给出最终结果。（“延伸阅读”一节提供了完整推导的指引。）

此前，积分是在表面位置 $A^(n)$ 的笛卡尔积上进行的。现在，我们需要一种正式的方式来表示对任意序列的积分，该序列由以下元素组成：二维表面位置 $A$、发生实际散射的参与介质中的三维位置 $V$，以及发生无散射（null scattering）的参与介质中的三维位置 $V_(∅)$。（两种介质 $V$ 和 $V_(∅)$ 表示具有相同散射属性的同一空间体积，但接下来我们会发现对它们加以区分是很方便的。）

首先，我们将只关注编码在配置向量 $bold(c)$ 中的 $n$ 个表面和介质顶点的特定排列。相关的路径集合由表面位置和介质位置的笛卡尔积给出，

#align(center)[$ cal(P)_(n)^(bold(c)) = ×_(i = 1)^(n) cases(A , & "若" bold(c)_(i) = 0, V , & "若" bold(c)_(i) = 1, V_(∅) , & "若" bold(c)_(i) = 2 .) $]

长度为 $n$ 的所有路径的集合是上述集合在所有可能配置向量上的并集：

#align(center)[$ cal(P)_(n) = ∪_(bold(c) ∈ {0 , 1 , 2}^(n)) cal(P)_(n)^(bold(c)) . $]

接下来，我们定义一个#emph[测度]（measure），它提供了子集 $D ⊆ cal(P)_(n)$ 体积的抽象概念，这对积分至关重要。我们将使用的测度只是对每个特定配置的路径空间中与各个顶点相关联的表面积和体积的乘积进行求和。

#align(center)[$ mu_(n) (D) = sum_(bold(c) ∈ {0 , 1}^(n)) mu_(n)^(bold(c)) (D ∩ cal(P)_(n)^(bold(c))) "其中" mu_(n)^(bold(c)) (D) = integral_(D) product_(i = 1)^(n) cases(upright(d) A (upright(p)_(i)) , & "若" bold(c)_(i) = 0, upright(d) V (upright(p)_(i)) , & "若" bold(c)_(i) = 1, upright(d) V_(∅) (upright(p)_(i)) , & "若" bold(c)_(i) = 2 .) $]

无散射顶点 $upright(d) V_(∅)$ 的测度包含一个狄拉克 delta 分布，以将积分限制在相继的真实散射顶点之间的直线上。

广义路径贡献 $hat(P) (overline(upright(p))_(n))$ 现在可以写为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ hat(P) (overline(upright(p))_(n)) = integral_(cal(P)_(n - 1)) hat(L)_(upright(e)) (upright(p)_(n) → upright(p)_(n - 1)) hat(T) (overline(upright(p))_(n)) upright(d) mu_(n - 1) (upright(p)_(2) , … , upright(p)_(n)) , $, text(size: 8.5pt)[( 14.9 )])

其中

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ hat(L)_(upright(e)) (upright(p)_(n) → upright(p)_(n - 1)) = cases(L_(upright(e)) (upright(p)_(n) → upright(p)_(n - 1)) & "若" upright(p)_(n) ∈ A ,, sigma_(upright(a)) (upright(p)_(n)) L_(upright(e)) (upright(p)_(n) → upright(p)_(n - 1)) & "若" upright(p)_(n) ∈ V .) $, text(size: 8.5pt)[( 14.10 )])

由于前面定义的测度，广义路径贡献是考虑了所有可能的表面、体积和无散射事件序列的许多积分之和。

完整的路径顶点集合 $upright(p)_(i)$ 同时包含无散射和真实散射事件。我们发现用 $upright(r)_(i)$ 来表示其中代表真实散射的子集会很有用（见图 14.5）。注意，给定的真实散射顶点 $upright(r)_(i)$ 在完整路径中通常会有不同的索引值。

#figure(
  [
#image("/figures/Light_Transport_II_Volume_Rendering__pha14f05.png", width: 455.0pt)
  ],
  caption: [图 14.5：在路径空间框架中，一条路径由一组 $n$ 顶点 $upright(p)_(i)$ 定义，其一端是发射体，另一端是传感器；中间顶点表示散射事件，包括空散射。表示真实散射事件的 $m$ 顶点子集标记为 $upright(r)_(i)$。],
  numbering: none,
  gap: 8pt,
)

随后可以定义路径吞吐量函数 $hat(T) (overline(upright(p))_(n))$：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ mat(delim: #none, align: #left, hat(T) (overline(upright(p))_(n)) =, (product_(i = 1)^(n - 1) hat(f) (upright(p)_(i + 1) → upright(p)_(i) → upright(p)_(i - 1))) (product_(i = 0)^(n - 1) T_(upright("maj")) (upright(p)_(i) → upright(p)_(i + 1))); , × (product_(i = 1)^(m - 1) hat(G) (upright(r)_(i) ↔ upright(r)_(i + 1)))) $, text(size: 8.5pt)[( 14.11 )])

现在它指的是广义散射分布函数 $hat(f)$ 和广义几何项 $hat(G)$。前者会根据顶点 $upright(p)_(i)$ 的类型，直接退化为 BSDF、相函数（乘以 $sigma_(upright(s))$），或用于约束空散射顶点顺序的因子。注意，式 (14.11) 中的前两个乘积遍历所有顶点，而第三个乘积仅遍历真实散射顶点。

散射分布函数 $hat(f)$ 定义为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ hat(f) (upright(p)_(i + 1) → upright(p)_(i) → upright(p)_(i - 1)) = cases(f (upright(p)_(i + 1) → upright(p)_(i) → upright(p)_(i - 1)) , & "若" upright(p)_(i) ∈ A, sigma_(upright(s)) (upright(p)_(i)) p (upright(p)_(i + 1) → upright(p)_(i) → upright(p)_(i - 1)) , & "若" upright(p)_(i) ∈ V, sigma_(upright(n)) (upright(p)_(i)) H ((upright(p)_(i) - upright(p)_(i + 1)) ⋅ (upright(p)_(i - 1) - upright(p)_(i))) , & "若" upright(p)_(i) ∈ V_(∅) .) $, text(size: 8.5pt)[( 14.12 )])

这里，$H$ 是 Heaviside 函数：当其参数为正时取 1，否则取 0。

第 13.1.3 节中的式 (13.2) 最初将几何项 $G$ 定义为

#align(center)[$ G (upright(p) ↔ upright(p)') = V (upright(p) ↔ upright(p)') frac(abs(cos theta) abs(cos theta'), ∥ upright(p) - upright(p)' ∥) . $]

该几何项的一种广义形式为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ hat(G) (upright(p) ↔ upright(p)') = V (upright(p) ↔ upright(p)') frac(C_(upright(p)) (upright(p) , upright(p)') C_(upright(p)') (upright(p)' , upright(p)), ∥ upright(p) - upright(p)' ∥) , $, text(size: 8.5pt)[( 14.13 )])

其中

#align(center)[$ C_(upright(p)) (upright(p) , upright(p)') = cases(abs(bold(n)_(upright(p)) ⋅ frac(upright(p) - upright(p)', ‖ upright(p) - upright(p)' ‖)) , & "若" upright(p) ∈ A, 1 , & "若" upright(p) ∈ V) $]

当底层顶点 $upright(p)$ 位于表面上时，会纳入连接线段与法线方向之间夹角余弦的绝对值。注意，$C_(upright(p))$ 只针对真实散射顶点 $upright(r)_(i)$ 求值，因此无需考虑 $upright(p) ∈ V_(∅)$ 的情况。

与对表面散射的路径空间进行积分类似，可以针对包含 $n$ 个路径顶点 $upright(p)_(i)$ 的路径 $overline(upright(p))_(n)$，定义路径贡献函数 $hat(P)$ 的蒙特卡洛估计量。所得蒙特卡洛估计量为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ hat(P) (overline(upright(p))_(n)) = frac(hat(T) (overline(upright(p))_(n)) hat(L)_(upright(e)) (upright(p)_(n) → upright(p)_(n - 1)), p (overline(upright(p))_(n))) , $, text(size: 8.5pt)[( 14.14 )])

其中，$p (overline(upright(p))_(n))$ 是相对于广义路径空间测度采样路径 $overline(upright(p))_(n)$ 的概率。

参照式 (13.8)，定义体积路径吞吐量权重同样会很有用

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ beta (overline(upright(p))_(n)) = frac(hat(T) (overline(upright(p))_(n)), p (overline(upright(p))_(n))) . $, text(size: 8.5pt)[( 14.15 )])

=== 14.1.5 计算体积路径积分

式 (14.14) 中空散射路径积分的蒙特卡洛估计量允许以多种方式采样路径顶点；例如，不必像路径追踪那样从相机开始逐步采样。下面我们将在路径积分框架下重新考察通过路径追踪采样路径的方法，以说明其用法。为简单起见，这里只考虑仅含体积散射的场景。

第 14.1.2 节中的体积路径追踪算法基于三种采样操作：沿当前光线采样到散射事件的距离，选择该点发生哪种类型的相互作用，以及在路径尚未终止时从该点采样一个新方向。对于式 (14.14) 中的广义路径贡献函数 $hat(P)$，可以将路径概率 $p (overline(upright(p))_(n))$ 表示为三个概率的乘积，从而写出相应的蒙特卡洛估计量：

- $p_(upright("maj")) (upright(p)_(i + 1) | upright(p)_(i) , omega_(i))$：从点 $upright(p)_(i)$ 沿方向 $omega_(i)$ 采样点 $upright(p)_(i + 1)$ 的概率。

- $p_(upright(e)) (upright(p)_(i))$：在 $upright(p)_(i)$ 处采样所选散射事件类型——吸收、真实散射或空散射——的离散概率。

- $p_(omega) (omega' | upright(r)_(i) , omega_(i))$：在点 $upright(r)_(i)$ 发生常规散射事件后，给定入射方向 $omega_(i)$，采样方向 $omega'$ 的概率。



对于具有 $m$ 个真实散射顶点的 $n$ 顶点路径，所得估计量为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ frac(hat(T) (overline(upright(p))_(n)) hat(L)_(upright(e)) (upright(p)_(n) → upright(p)_(n - 1)), (product_(i = 0)^(n - 1) p_(upright("maj")) (upright(p)_(i + 1) | upright(p)_(i) , omega_(i))) (product_(i = 1)^(n) p_(upright(e)) (upright(p)_(i))) (product_(i = 1)^(m - 1) p_(omega) (omega_(i + 1) | upright(r)_(i) , omega_(i)) hat(G) (upright(r)_(i) ↔ upright(r)_(i + 1)))) , $, text(size: 8.5pt)[( 14.16 )])

其中，$omega_(i)$ 表示从 $upright(p)_(i)$ 指向 $upright(p)_(i + 1)$ 的方向，分母中的 $hat(G)$ 因子则用于处理从相对于立体角采样到相对于路径空间测度采样的变量变换。

我们依次考察这三种采样操作，首先是距离采样，其密度为 $p_(upright("maj"))$。假设采用单一上界函数 $sigma_(upright("maj"))$，可知 $p_(upright("maj"))$ 的密度为 $sigma_(upright("maj")) upright(e)^(- sigma_(upright("maj")) t)$，而指数因子会与 $hat(T)$ 中的 $T_(upright("maj"))$ 因子相消，每一项都会留下一个 $1 / sigma_(upright("maj"))$ 因子。展开 $hat(T)$ 并化简，包括消去同样全部相消的 $hat(G)$ 因子，可得估计量

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ hat(P) (overline(upright(p))_(n)) = frac((product_(i = 1)^(n - 1) hat(f) (upright(p)_(i + 1) → upright(p)_(i) → upright(p)_(i - 1))) hat(L)_(upright(e)) (upright(p)_(n) → upright(p)_(n - 1)), (sigma_(upright("maj")))^(n) (product_(i = 1)^(n) p_(upright(e)) (upright(p)_(i))) (product_(i = 1)^(m - 1) p_(omega) (omega_(i + 1) | upright(r)_(i) , omega_(i)))) . $, text(size: 8.5pt)[( 14.17 )])

接下来考虑在三种散射事件类型之间进行的离散选择。概率 $p_(upright(e))$ 均为 $sigma_({upright(a) , upright(s) , upright(n)}) / sigma_(upright("maj"))$ 的形式，具体取决于每个顶点所选的散射事件类型。式 (14.17) 中的 $(sigma_(upright("maj")))^(n)$ 因子相消，得到

#align(center)[$ hat(P) (overline(upright(p))_(n)) = frac((product_(i = 1)^(n - 1) hat(f) (upright(p)_(i + 1) → upright(p)_(i) → upright(p)_(i - 1))) hat(L)_(upright(e)) (upright(p)_(n) → upright(p)_(n - 1)), (product_(i = 1)^(n) sigma_({upright(a) , upright(s) , upright(n)}_(i)) (upright(p)_(i))) (product_(i = 1)^(m - 1) p_(omega) (omega_(i + 1) | upright(r)_(i) , omega_(i)))) . $]

根据路径的采样方式，前 $n - 1$ 个 $sigma_({upright(a) , upright(s) , upright(n)})$ 因子必须是真实散射或空散射，而最后一个必须是 $sigma_(upright(a))$。因此，该估计量等价于

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ hat(P) (overline(upright(p))_(n)) = frac((product_(i = 1)^(n - 1) hat(f) (upright(p)_(i + 1) → upright(p)_(i) → upright(p)_(i - 1))) hat(L)_(upright(e)) (upright(p)_(n) → upright(p)_(n - 1)), (product_(i = 1)^(n - 1) sigma_({upright(s) , upright(n)}_(i)) (upright(p)_(i))) sigma_(upright(a)) (upright(p)_(n)) (product_(i = 1)^(m - 1) p_(omega) (omega_(i + 1) | upright(r)_(i) , omega_(i)))) . $, text(size: 8.5pt)[( 14.18 )])

由于目前忽略表面散射，$hat(f)$ 表示常规体积散射或空散射。回顾式 (14.12)，$hat(f)$ 在这两种情况下分别包含一个 $sigma_(upright(s))$ 或 $sigma_(upright(n))$ 因子，它们会与分母中 $sigma_({upright(s) , upright(n)})$ 乘积里的所有相应因子相消。此外，鉴于路径追踪采样顶点的方式，空散射的 $hat(f)$ 函数所对应的 Heaviside 函数始终为 1，因此分子中也可以只保留其余 $m$ 个真实散射事件。估计量可化简为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ hat(P) (overline(upright(p))_(n)) = (product_(i = 1)^(m - 1) frac(p (upright(r)_(i - 1) → upright(r)_(i) → upright(r)_(i + 1)), p_(omega) (omega_(i + 1) | upright(r)_(i) , omega_(i)))) frac(hat(L)_(upright(e)) (upright(p)_(n) → upright(p)_(n - 1)), sigma_(upright(a)) (upright(p)_(n))) . $, text(size: 8.5pt)[( 14.19 )])

路径空间发射函数式 (14.10) 中的 $sigma_(upright(a))$ 因子会消去剩余的 $sigma_(upright(a)) (upright(p)_(n))$。最终得到最后一个顶点处的发射 $L_(upright(e)) (upright(p)_(n) → upright(p)_(n - 1))$，再乘以相函数值与采样概率之比的乘积，作为估计量的值，这与我们在第 14.1.2 节中看到的结果一致。

== 14.2 体积散射积分器

传递方程的空散射形式的路径空间表达式，使多种采样技术能够应用于光传输问题。本节定义两个基于从相机出发的路径追踪积分器。

第一个是 #raw("SimpleVolPathIntegrator")，它采用简单的采样技术，实现短小且易于验证。在调试更复杂的体积采样与积分算法时，该积分器尤其适合用于计算参照结果。

接下来定义 #raw("VolPathIntegrator")。这个积分器相当复杂，但它将最先进的采样技术应用于体积光传输，同时以类似于 #raw("PathIntegrator") 的方式处理表面散射。它是 #raw("pbrt") 的默认积分器，也是第 15 章波前积分器的模板。

=== 14.2.1 一个简单的体积积分器

#raw("SimpleVolPathIntegrator") 实现了一个基础的体积路径追踪器，遵循第 14.1.2 节所述的采样方法。它的 #raw("Li()") 方法不到 100 行代码，而且其中没有特别棘手的部分。然而，这种简洁性也带来了若干限制。首先，与 #raw("RandomWalkIntegrator") 一样，它不执行任何显式光源采样，因此要求光线能够随机地与场景中的光源相交。其次，它不处理来自表面的散射。因此，如果将它用于包含狄拉克分布光源或具有非零值 BSDF 的表面的场景，就会发出错误消息。（这些缺陷都由第 14.2.2 节讨论的 #raw("VolPathIntegrator") 解决。）尽管如此，该积分器仍能够渲染复杂的体积效应；参见图 14.6。

#figure(
  [
#image("/figures/Light_Transport_II_Volume_Rendering__ground-explosion-simplepath.jpg", width: 450.8pt)
  ],
  caption: [图 14.6：使用 #raw("SimpleVolPathIntegrator") 渲染的爆炸效果。在每像素 256 个采样下，该积分器能够对这一体积模型给出相当准确的渲染结果，但由于积分器未直接对场景光源采样，某些像素存在方差尖峰（在体积底部尤为明显）。#raw("VolPathIntegrator") 采用了更复杂的采样策略，渲染该场景时 MSE 降低了 1,288 倍；它将在 14.2.2 节中讨论。#emph[（场景由 Jim Price 提供。）]],
  numbering: none,
  gap: 8pt,
)

```
<<SimpleVolPathIntegrator Definition>>=
class SimpleVolPathIntegrator : public RayIntegrator {
  public:
    <<SimpleVolPathIntegrator Public Methods>>
  private:
    <<SimpleVolPathIntegrator Private Members>>
};
```

该积分器唯一的参数是最大路径长度，它通过传递给构造函数的一个值来设置（此处未包含）。

```
<<SimpleVolPathIntegrator Private Members>>=
int maxDepth;
```

#raw("Li()") 方法的总体形式遵循 #raw("PathIntegrator") 的形式。

```
<<SimpleVolPathIntegrator Method Definitions>>=
SampledSpectrum SimpleVolPathIntegrator::Li(RayDifferential ray,
        SampledWavelengths &lambda, Sampler sampler, ScratchBuffer &buf,
        VisibleSurface *) const {
    <<Declare local variables for delta tracking integration>>
    <<Terminate secondary wavelengths before starting random walk>>
    while (true) {
        <<Estimate radiance for ray path using delta tracking>>
    }
    return L;
}
```

一些熟悉的变量用于跟踪路径状态，包括用于累加路径辐射亮度估计值的 #raw("L")。对于该积分器，跟踪路径吞吐量权重的 #raw("beta") 只是一个单一的 #raw("Float") 值，因为式 (14.19) 中相函数值与采样 PDF 之比的乘积是一个标量。

```
<<Declare local variables for delta tracking integration>>=
SampledSpectrum L(0.f);
Float beta = 1.f;
int depth = 0;
```

散射特性随波长变化的介质给蒙特卡洛估计量的采样与求值带来了若干复杂性。我们将推迟到介绍 #raw("VolPathIntegrator") 时再处理这些问题。#raw("SimpleVolPathIntegrator") 则通过终止除第一个波长样本之外的所有波长样本，在单一波长上估计辐射亮度。

这是该积分器实现中为简洁而牺牲效率的一个例子：我们本可以处理所有波长，直到遇到随光谱变化的散射特性为止，从而在可能的场景中享受同时估计所有波长所带来的方差缩减收益。然而，这样做会使积分器的实现更加复杂。

```
<<Terminate secondary wavelengths before starting random walk>>=
lambda.TerminateSecondary();
```

循环的第一步是求光线与场景几何体的交点（如果存在）。这给出了参数距离 $t$，超出该距离后不应再对当前光线采样，因为该交点要么表示进入了另一种介质，要么是一个遮挡更远点的表面。

此处声明的 #raw("scattered") 和 #raw("terminated") 变量将允许传递给 #raw("SampleT_maj()") 的 lambda 函数在采样终止后回报路径的状态。

```
<<Estimate radiance for ray path using delta tracking>>=
pstd::optional<ShapeIntersection> si = Intersect(ray);
bool scattered = false, terminated = false;
if (ray.medium) {
    <<Initialize RNG for sampling the majorant transmittance>>
    <<Sample medium using delta tracking>>
}
<<Handle terminated and unscattered rays after medium sampling>>
```

调用 #raw("SampleT_maj()") 函数需要一个 #raw("RNG")。我们基于来自采样器的两个随机值为它派生种子，通过哈希将 #raw("Float") 转换为整数。

```
<<Initialize RNG for sampling the majorant transmittance>>=
uint64_t hash0 = Hash(sampler.Get1D());
uint64_t hash1 = Hash(sampler.Get1D());
RNG rng(hash0, hash1);
```

至此，调用 #raw("SampleT_maj()") 即可开始按照 $sigma_(upright("maj")) T_(upright("maj"))$ 生成样本。#raw("Sampler") 用于生成传递给该方法的第一个均匀样本 #raw("u")；回想 14.1.3 节，后续样本将使用所提供的 #raw("RNG") 生成。类似地，#raw("Sampler") 在此处用作 #raw("uMode") 的初始值。它将用于在第一个采样点处从三种散射事件中进行选择。对于 #raw("uMode") 同样如此，#raw("RNG") 将提供后续的值。

在这种情况下，#raw("SampleT_maj()") 为最后一段返回的透射率并不需要，因此被忽略。

```
<<Sample medium using delta tracking>>=
Float tMax = si ? si->tHit : Infinity;
Float u = sampler.Get1D();
Float uMode = sampler.Get1D();
SampleT_maj(ray, tMax, u, rng, lambda,
    [&](Point3f p, MediumProperties mp, SampledSpectrum sigma_maj,
        SampledSpectrum T_maj) {
        <<Compute medium event probabilities for interaction>>
        <<Randomly sample medium scattering event for delta tracking>>
    });
```

对于 #raw("SampleT_maj()") 返回的每个样本，需要选择它代表哪种散射类型。第一步是计算每种可能性的概率。由于我们将 $sigma_(upright(n))$ 指定为非负且满足 $sigma_(upright(a)) + sigma_(upright(s)) + sigma_(upright(n)) = sigma_(upright("maj"))$，零散射概率可以用 1 减去另外两个概率得到。调用 #raw("std::max()") 可确保因浮点舍入误差产生的轻微负值被钳制为零。

```
<<Compute medium event probabilities for interaction>>=
Float pAbsorb = mp.sigma_a[0] / sigma_maj[0];
Float pScatter = mp.sigma_s[0] / sigma_maj[0];
Float pNull = std::max<Float>(0, 1 - pAbsorb - pScatter);
```

随后调用 #raw("SampleDiscrete()")，使用指定的概率从 $L_(upright(n))$ 的三项中选择一项。

```
<<Randomly sample medium scattering event for delta tracking>>=
int mode = SampleDiscrete({pAbsorb, pScatter, pNull}, uMode);
if (mode == 0) {
    <<Handle absorption event for medium sample>>
} else if (mode == 1) {
    <<Handle regular scattering event for medium sample>>
} else {
    <<Handle null-scattering event for medium sample>>
}
```

如果选择了吸收，路径终止。任何发射都被加到辐射亮度估计中，对式 (14.19) 的求值即告完成。因此该代码片段将 #raw("terminated") 设置为表示路径已结束，并从 lambda 函数返回 #raw("false")，从而不再沿该光线生成更多样本。

```
<<Handle absorption event for medium sample>>=
L += beta * mp.Le;
terminated = true;
return false;
```

对于散射事件，#raw("beta") 按照式 (14.19) 中相函数与其方向采样概率之比进行更新。

```
<<Handle regular scattering event for medium sample>>=
<<Stop path sampling if maximum depth has been reached>>
<<Sample phase function for medium scattering event>>
<<Update state for recursive evaluation of
upper L Subscript normal i








>>
```

散射事件计数器只对真实散射事件递增；我们不希望零散射事件的数量影响路径终止。如果这次散射事件使计数达到上限，路径即被终止。

```
<<Stop path sampling if maximum depth has been reached>>=
if (depth++ >= maxDepth) {
    terminated = true;
    return false;
}
```

如果路径未被终止，则从相函数的分布中采样一个新方向。

```
<<Sample phase function for medium scattering event>>=
Point2f u{rng.Uniform<Float>(), rng.Uniform<Float>()};
pstd::optional<PhaseFunctionSample> ps = mp.phase.Sample_p(-ray.d, u);
if (!ps) {
    terminated = true;
    return false;
}
```

得到采样方向后，必须更新 #raw("beta") 因子。体积路径追踪的实现常常假设相函数的采样分布与相函数的实际分布一致，从而完全省去 #raw("beta")，因为它恒等于 1。这种变体值得停下来思考：在这种情况下，路径末端发射的辐射亮度总是原样返回、不做缩放。透射率、相函数等所有效果完全蕴含在对各项求值频率的分布以及散射光线方向的分布之中。#raw("pbrt") 并不要求相函数的重要性采样技术是完美的，尽管 #raw("pbrt") 中的 Henyey–Greenstein 相函数正是这种情况。

无论是否使用 #raw("beta")，散射事件发生后都无需沿当前光线做任何进一步的工作，因此在下面的代码更新路径状态以计入散射之后，它同样返回 #raw("false")，指示不再沿该光线采样。

```
<<Update state for recursive evaluation of upper L Subscript normal i >>=
beta *= ps->p / ps->pdf;
ray.o = p;
ray.d = ps->wi;
scattered = true;
return false;
```

零散射事件被忽略，因此只需返回 #raw("true")，表示应沿当前光线继续采样。与真实散射的情况类似，这可以理解为从当前采样位置开始对式 (14.3) 的递归求值，而无需承担实际递归的开销。由于这是唯一可能导致 lambda 函数再次被调用的情况，#raw("uMode") 必须用新的均匀样本值刷新，以备生成另一个样本。

```
<<Handle null-scattering event for medium sample>>=
uMode = rng.Uniform<Float>();
return true;
```

如果路径因吸收而终止，那么 #raw("Li()") 方法中已无更多工作要做，可以直接返回最终的辐射亮度值。此外，如果光线发生了散射，那么只需重启 #raw("while") 循环并开始对散射光线采样即可。否则，光线要么未发生任何散射事件，要么只经历了零散射。

```
<<Handle terminated and unscattered rays after medium sampling>>=
if (terminated) return L;
if (scattered) continue;
<<Add emission to surviving ray>>
<<Handle surface intersection along ray path>>
```

如果光线既未散射也未被吸收，那么它所遇到的任何发光体都会为路径贡献辐射亮度。根据是否求得了与表面的交点，分别计入表面发射或来自无限远光源的发射。此外，如果光线未与表面相交，则路径已结束，可以返回辐射亮度估计值。

```
<<Add emission to surviving ray>>=
if (si)
    L += beta * si->intr.Le(-ray.d, lambda);
else {
    for (const auto &light : infiniteLights)
        L += beta * light.Le(ray, lambda);
    return L;
}
```

即使该积分器不处理来自表面的散射，仍然需要考虑表面交点。有三种情况需要考虑：

- 如果表面没有 BSDF，则它表示不同类型参与介质之间的过渡。调用 #raw("SkipIntersection()") 使光线越过该交点，并相应地更新其所在介质。

- 如果存在有效的 #raw("BSDF")，并且该 #raw("BDSF") 也从 #raw("Sample_f()") 返回了有效样本，那么我们就得到了一个会发生散射的 BSDF；此时会报错并停止渲染。

- 允许 BSDF 有效但取值为零；在使用该积分器渲染的场景中，应将此类 BSDF 赋给面光源。



```
<<Handle surface intersection along ray path>>=
BSDF bsdf = si->intr.GetBSDF(ray, lambda, camera, buf, sampler);
if (!bsdf)
    si->intr.SkipIntersection(&ray, si->tHit);
else {
    <<Report error if BSDF returns a valid sample>>
}
```

=== 14.2.2 采样技术的改进

与 #raw("SimpleVolPathIntegrator") 中实现的方法相比，#raw("VolPathIntegrator") 增加了三项重要改进：它既支持表面散射，也支持体积散射；它能处理随光谱变化的介质散射性质，而无需退回到只对单个波长进行采样；它还会直接对光源进行采样，并使用多重重要性采样来降低由此产生的方差。第一项改进（包括表面散射）主要只需应用式 (14.7) 的思路：在体积中采样距离，但如果采样距离超过了最近交点，则选择表面散射。对于另外两项改进，我们先讨论其基础原理，再介绍具体实现。

==== 色散介质

到目前为止，我们略过了介质性质随光谱变化所带来的一些影响。由于 #raw("pbrt") 使用点采样光谱，因此在计算修正路径吞吐量 $hat(T) (overline(upright(p))_(n))$ 或路径吞吐量权重 $beta (overline(upright(p))_(n))$ 等量时不会引入任何复杂性：给定一组路径顶点，可以使用 #raw("SampledSpectrum") 类对所有波长样本同时计算这些量。

介质性质随光谱变化所带来的问题出现在采样环节。考虑一个依赖于波长的函数 $f_(lambda) (x)$，我们希望在 $n$ 个波长 $lambda_(i)$ 处对它求积分。如果根据第一个波长，从一个依赖于波长的 PDF 中抽取样本 $x ∼ p_(lambda_(1))$，然后在所有波长处计算 $f$，那么得到的估计量为

#align(center)[$ frac([f_(lambda_(1)) (x) , f_(lambda_(2)) (x) , … , f_(lambda_(n)) (x)], p_(lambda_(1)) (x)) . $]

即使用于采样的 PDF $p_(lambda_(1))$ 与 $f_(lambda_(1))$ 匹配得很好，它也可能与其他波长处的 $f$ 匹配得很差。如果该 PDF 在函数非零的位置取值为零，那么它甚至可能不是这些波长对应的有效 PDF。然而，正如第 4.5.4 节所示，退回到每次只对一个波长求积分会非常低效。

在体积路径追踪中，单一采样 PDF 可能与依赖于波长的函数不匹配的问题会反复出现。例如，在一个波长处对上界透射率进行采样，可能并不适合在其他波长处对其进行采样。可以通过选取一个覆盖所有波长消光系数的上界来解决这个问题，但这样的上界会在那些本可使用小得多的上界的波长处产生大量空散射事件，从而损害性能。

路径追踪器在采样点处对吸收、真实散射和空散射三者所作的选择，无法以类似方式规避：不同波长下，这几类介质相互作用发生的概率可能大相径庭，但在路径追踪中，积分器只能选择其中一种。若拆分计算，让每个波长独立作出选择，其效率几乎与每次只考虑一个波长一样低。

然而，如果根据单个波长选择一种相互作用类型，再对所有波长计算修正路径贡献函数 $hat(P)$，其他波长处的方差就可能任意大。要理解其中原因，请注意式 (14.18) 中由 $p_(upright(e)) (upright(p)_(i))$ 因子产生的所有 $sigma_({upright(s) , upright(n)})$ 因子都会相互抵消，从而得到式 (14.19) 所示的 delta 追踪估计量。在光谱情形下，例如，如果根据波长 $lambda$ 的散射系数 $sigma_(upright(s))$ 选择真实散射，而波长 $lambda'$ 的散射系数为 $sigma'_(upright(s))$，那么 $lambda'$ 的最终估计量将包含一个可能任意大的因子 $sigma'_(upright(s)) / sigma_(upright(s))$。

尽管如此，#raw("SampleT_maj()") 仍会根据单个波长的上界透射率进行采样，这一事实表明该问题存在解决方案。这个方案依然是多重重要性采样。这里我们只使用一种采样技术，而不是对多种技术进行 MIS 加权，因此采用式 (2.16) 中的单样本 MIS 估计量，在此可写为

#align(center)[$ frac(w_(lambda_(1)) (x), q) frac([f_(lambda_(1)) (x) , f_(lambda_(2)) (x) , … , f_(lambda_(n)) (x)], p_(lambda_(1)) (x)) , $]

其中，$q$ 是使用波长 $lambda_(1)$ 进行采样的离散概率；这里均匀地取为 $1 / n$，其中 $n$ 为光谱样本数。

平衡启发式对于单样本 MIS 是最优的。它给出的 MIS 权重为

#align(center)[$ w_(lambda_(1)) (x) = frac(p_(lambda_(1)) (x), sum_(1)^(n) p_(lambda_(i)) (x)) , $]

由此得到估计量

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ frac(p_(lambda_(1)) (x), frac(1, n) sum_(1)^(n) p_(lambda_(i)) (x)) frac([f_(lambda_(1)) (x) , f_(lambda_(2)) (x) , … , f_(lambda_(n)) (x)], p_(lambda_(1)) (x)) = frac([f_(lambda_(1)) (x) , f_(lambda_(2)) (x) , … , f_(lambda_(n)) (x)], frac(1, n) sum_(1)^(n) p_(lambda_(i)) (x)) . $, text(size: 8.5pt)[( 14.20 )])

图 14.7 展示了一个例子，说明 MIS 对色散介质的益处。

#figure(
  [
#grid(
  columns: (1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Light_Transport_II_Volume_Rendering__chromatic-media-nomis.png", width: 100%)), align(center, text(size: 8pt)[(a) 不使用光谱 MIS])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Light_Transport_II_Volume_Rendering__chromatic-media-mis.png", width: 100%)), align(center, text(size: 8pt)[(b) 使用光谱 MIS])),
)
  ],
  caption: [图 14.7：色散体积介质。(a) 不使用光谱 MIS 时，方差很高。(b) 使用 #raw("VolPathIntegrator") 中实现的光谱 MIS 后，结果明显改善。对于该场景，MSE 降低了 149 倍。#emph[（场景由 Jim Price 提供。）]],
  numbering: none,
  gap: 8pt,
)

==== 直接光照

多重重要性采样同样是 #raw("VolPathIntegrator") 对直接光照进行采样的核心。与 #raw("PathIntegrator") 一样，我们希望结合光源采样与 BSDF 或相函数采样这两种策略来寻找携带光能的路径，然后使用 MIS 对每种采样技术的贡献进行加权。不过，这比不存在体积散射时更加复杂，因为不仅最后一个路径顶点处使用的采样分布不同（如前所述），而且 #raw("VolPathIntegrator") 还使用比率追踪来估计沿阴影光线的透射率。这是一种不同于采样光线路径时所用 delta 追踪方法的距离采样技术，因此会得到不同的路径 PDF。

下文中，我们将 #raw("VolPathIntegrator") 使用的两种路径采样技术称为#emph[单向路径采样]和#emph[光源路径采样]；它们各自的路径 PDF 分别记为 $p_(upright(u))$ 和 $p_(upright(l))$。第一种技术对应第 14.1.5 节中的采样方法：使用 delta 追踪寻找真实散射顶点，并在每个顶点处对相函数或 BSDF 进行采样以确定新的方向。光源路径采样在到达光源顶点之前的最后一个真实散射顶点之前采用相同方法；在该顶点处，由光源选择方向，随后通过比率追踪得到沿最后一段路径的透射率。（参见图 14.8。）给定路径 $overline(upright(p))_(n - 1)$，两种方法在到达顶点 $upright(p)_(n - 1)$ 之前具有相同的路径吞吐量权重 $beta$，并且在该顶点之前具有相同的路径 PDF，即 $p_(upright(u)) (overline(upright(p))_(n - 1))$.#footnote[严格来说，终止于光源上同一点的两条此类路径，可能由于最后一段上包含的空散射顶点数量不同而具有不同数量的顶点。为简化记号，这里将二者都描述为具有 n 个顶点的路径，其中 pn 是光源上的点，pn-1 是紧邻其前的散射顶点；最后一段上的中间顶点将另行编号。]

#figure(
  [
#image("/figures/Light_Transport_II_Volume_Rendering__pha14f08.svg", width: 247.9pt)
  ],
  caption: [图 14.8：在直接光照计算中，在每个路径顶点处会在光源上采样一个点，并追踪一条阴影光线（虚线）。#raw("VolPathIntegrator") 使用比率追踪来计算沿光线的透射率，方法是在沿光线采样的各点（空心圆）处累乘 $sigma_(upright(n)) / sigma_(upright("maj"))$。对于 MIS 权重，不仅需要能够计算在最后一个路径顶点处采样对应方向的 PDF，还需要能够计算用 delta 追踪生成这些样本的概率，因为使用单向路径采样时路径正是这样采样的。],
  numbering: none,
  gap: 8pt,
)

对于单向路径采样的完整 PDF，在最后一个散射顶点处，我们有散射概率 $sigma_(upright(s)) (upright(p)_(n - 1)) / sigma_(upright("maj"))$ 乘以采样新方向的方向概率 $p_(omega) (omega_(n))$，后者由用于 BSDF 或相函数的采样策略给出。然后，要使路径在顶点 $upright(p)_(n)$ 处找到一个发光体，它在 $upright(p)_(n - 1)$ 和 $upright(p)_(n)$ 之间必须只采样到空散射顶点；吸收或真实散射顶点都会使路径无法到达 $upright(p)_(n)$。

利用 14.1.5 节的结果，我们可以得出，两点 $upright(p)_(i)$ 和 $upright(p)_(j)$ 之间具有以 $k$ 索引的 $m$ 个中间空散射顶点的路径 PDF 由如下乘积给出

#align(center)[$ mat(delim: #none, align: #left, p_(upright(e)) (upright(p)_(i + k)), = frac(sigma_(upright(n)) (upright(p)_(i + k)), sigma_(upright("maj"))) "且"; p_(upright("maj")) (upright(p)_(i + k)), = sigma_(upright("maj")) T_(upright("maj")) (upright(p)_(i + k - 1) → upright(p)_(i + k))) $]

对所有空散射顶点而言。$sigma_(upright("maj"))$ 因子相互抵消，空散射路径概率为

#align(center)[$ p_(upright("null")) (upright(p)_(i) , upright(p)_(j)) = (product_(k = 1)^(m) sigma_(upright(n)) (upright(p)_(i + k)) T_(upright("maj")) (upright(p)_(i + k - 1) → upright(p)_(i + k))) T_(upright("maj")) (upright(p)_(i + m) → upright(p)_(j)) . $]

完整的单向路径概率则由下式给出

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ p_(upright(u)) (overline(upright(p))_(n)) = p_(upright(u)) (overline(upright(p))_(n - 1)) frac(sigma_(upright(s)) (upright(p)_(n - 1)), sigma_(upright("maj"))) p_(omega) (omega_(n)) p_(upright("null")) (upright(p)_(n - 1) , upright(p)_(n)) . $, text(size: 8.5pt)[( 14.21 )])

对于光源采样，我们同样有在 $upright(p)_(n - 1)$ 处散射的离散概率 $sigma_(upright(s)) (upright(p)_(n - 1)) / sigma_(upright("maj"))$，但顶点处的方向 PDF 由光源的采样分布决定，我们将其记为 $p_(upright(l) , omega) (omega_(n))$。唯一缺失的部分是最后一段（阴影光线）的 PDF，其中使用了比率追踪。在这种情况下，点是按照主控透射率采样的，因此在点 $upright(p)_(i)$ 和 $upright(p)_(j)$ 之间采样、具有 $m$ 个中间顶点的路径的 PDF 为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ p_(upright("ratio")) (upright(p)_(i) , upright(p)_(j)) = (product_(k = 1)^(m) T_(upright("maj")) (upright(p)_(i + k - 1) → upright(p)_(i + k)) sigma_(upright("maj"))) , T_(upright("maj")) (upright(p)_(i + m) → upright(p)_(j)) , $, text(size: 8.5pt)[( 14.22 )])

完整的光源采样路径 PDF 则由下式给出

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ p_(upright(l)) (overline(upright(p))_(n)) = p_(upright(u)) (overline(upright(p))_(n - 1)) frac(sigma_(upright(s)) (upright(p)_(n - 1)), sigma_(upright("maj"))) p_(upright(l) , omega) (omega_(n)) p_(upright("ratio")) (upright(p)_(n - 1) , upright(p)_(n)) . $, text(size: 8.5pt)[( 14.23 )])

#raw("VolPathIntegrator") 根据第一个波长 $lambda_(1)$ 对两类路径进行采样，但会在所有波长处计算这些 PDF，以便使用跨波长的 MIS。给定用单向路径采样得到的路径 $overline(upright(p))_(n)$，以及用光源路径采样得到的路径 $overline(upright(p))'_(n)$，双样本 MIS 估计量为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ w_(upright(u)) (overline(upright(p))_(n)) frac(hat(T) (overline(upright(p))_(n)) L_(upright(e)) (upright(p)_(n) → upright(p)_(n - 1)), p_(upright(u) , lambda_(1)) (overline(upright(p))_(n))) + w_(upright(l)) (overline(upright(p))'_(n)) frac(hat(T) (overline(upright(p))'_(n)) L_(upright(e)) (upright(p)' → upright(p)'_(n - 1)), p_(upright(l) , lambda_(1)) (overline(upright(p))'_(n))) . $, text(size: 8.5pt)[( 14.24 )])

注意，由于两条路径在全部 $overline(upright(p))_(n - 1)$ 上共享相同的顶点，不仅两个 $hat(T)$ 因子有公共因子，根据式 (14.21) 和 (14.23)，$p_(upright(u) , lambda_(1)) (overline(upright(p))_(n))$ 和 $p_(upright(l) , lambda_(1)) (overline(upright(p))'_(n))$ 也是如此。

在这种情况下，MIS 权重不仅可以考虑单向采样与光源路径采样之间的差异，还可以考虑每种采样策略在不同波长上的概率差异。例如，使用平衡启发式时，单向策略的 MIS 权重为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ w_(upright(u)) (overline(upright(p))_(n)) = frac(p_(upright(u) , lambda_(1)) (overline(upright(p))_(n)), frac(1, m) (sum_(i)^(m) p_(upright(u) , lambda_(i)) (overline(upright(p))_(n)) + sum_(i)^(m) p_(upright(l) , lambda_(i)) (overline(upright(p))_(n)))) , $, text(size: 8.5pt)[( 14.25 )])

其中 $m$ 是光谱样本的数量。光源采样的 MIS 权重与之等价，只是将分子中的 $p_(upright(u) , lambda_(1))$ 函数替换为 $p_(upright(l) , lambda_(1))$。

=== 14.2.3 改进的体积积分器

#figure(
  [
#image("/figures/Light_Transport_II_Volume_Rendering__volumetric-lightbulbs.jpg", width: 455.0pt)
  ],
  caption: [图 14.9：灯泡内的体积发射。每个灯泡中的火焰用参与介质建模，并使用 #raw("VolPathIntegrator") 渲染。#emph[（场景由 Jim Price 提供。）]],
  numbering: none,
  gap: 8pt,
)

#figure(
  [
#image("/figures/Light_Transport_II_Volume_Rendering__volumetric-paint-water.jpg", width: 438.9pt)
  ],
  caption: [图 14.10：液体中的体积散射。颜料混合的水中的散射用参与介质建模，并使用 #raw("VolPathIntegrator") 渲染。#emph[（场景由 Angelo Ferretti 提供。）]],
  numbering: none,
  gap: 8pt,
)

#raw("VolPathIntegrator") 将上述所有思想整合在一起，从而稳健地处理表面和体积两种传输。参见图 14.9 和图 14.10，这些用该积分器渲染的图像展示了体积发射、色散介质以及参与介质中多重散射所带来的视觉复杂性。

```
<<VolPathIntegrator Definition>>=
class VolPathIntegrator : public RayIntegrator {
  public:
    <<VolPathIntegrator Public Methods>>
  private:
    <<VolPathIntegrator Private Methods>>
    <<VolPathIntegrator Private Members>>
};
```

与我们目前看到的其他 #raw("Integrator") 构造函数一样，#raw("VolPathIntegrator") 构造函数不执行任何有意义的计算，只是用给定的值初始化成员变量。这三个构造函数都与 #raw("PathIntegrator") 中对应的构造函数等价。

```
<<VolPathIntegrator Private Members>>=
int maxDepth;
LightSampler lightSampler;
bool regularize;
```

```
<<VolPathIntegrator Method Definitions>>=
SampledSpectrum VolPathIntegrator::Li(RayDifferential ray,
        SampledWavelengths &lambda, Sampler sampler,
        ScratchBuffer &scratchBuffer, VisibleSurface *visibleSurf) const {
    <<Declare state variables for volumetric path sampling>>
    while (true) {
        <<Sample segment of volumetric scattering path>>
    }
    return L;
}
```

双样本 MIS 估计量（式 (14.24)）第一项的分母与 MIS 权重（式 (14.25)）的分子中存在公共因子 $p_(upright(u) , lambda_(1)) (overline(upright(p))_(n))$。估计量的第二项和 $w_(upright(l))$ 权重中也有对应的 $p_(upright(l) , lambda_(1))$ 因子。人们很容易想把这些因子约掉；在这种情况下，积分器需要追踪的路径状态将由 $hat(T) (overline(upright(p))_(n))$ 以及随波长变化的概率 $p_(upright(u)) (overline(upright(p))_(n))$ 和 $p_(upright(l)) (overline(upright(p))_(n))$ 组成。这样做在数学上是有效的，并且能提供计算式 (14.24) 所需的全部量，但存在的问题是，这些量可能会溢出或下溢出可表示的浮点数范围。

为理解这个问题，考虑一个高度镜面的表面——BSDF 在其峰值附近的方向上会有很大的值，但采样这些方向的 PDF 也会很大。这在 #raw("PathIntegrator") 中不会造成问题，因为它的 #raw("beta") 变量追踪的是二者的比值，最终接近 1。然而，如果 $hat(T) (overline(upright(p))_(n))$ 被独立维护，一系列镜面反弹可能导致溢出。（路径上大量的空散射事件也会造成类似的问题。）

因此，#raw("VolPathIntegrator") 追踪所采样路径的路径吞吐量权重

#align(center)[$ beta (overline(upright(p))_(n)) = frac(hat(T) (overline(upright(p))_(n)), p_(upright(u) , lambda_(1)) (overline(upright(p))_(n))) , $]

它在数值上表现良好。直接追踪概率 $p_(upright(u)) (overline(upright(p))_(n))$ 和 $p_(upright(l)) (overline(upright(p))_(n))$ 同样会给浮点数的取值范围带来压力，因此它改为追踪#emph[重标度的路径概率]

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ r_(upright(u) , lambda_(i)) (overline(upright(p))_(n)) = frac(p_(upright(u) , lambda_(i)) (overline(upright(p))_(n)), p_(upright("path")) (overline(upright(p))_(n))) "且" r_(upright(l) , lambda_(i)) (overline(upright(p))_(n)) = frac(p_(upright(l) , lambda_(i)) (overline(upright(p))_(n)), p_(upright("path")) (overline(upright(p))_(n))) , $, text(size: 8.5pt)[( 14.26 )])

其中 $p_(upright("path")) (overline(upright(p))_(n))$ 是采样当前路径的概率。对于以光源路径采样产生的阴影光线结束的路径，它等于光源路径概率 $p_(upright(l) , lambda_(1))$；否则等于单向路径概率。（在后文的实现中，我们将利用这样一个事实：直到最后一个散射顶点之前，这两个概率是相同的，这进而意味着无论选择哪一个作为 $p_(upright("path"))$，都不会影响 $r_(upright(u) , lambda_(i)) (overline(upright(p))_(n - 1))$ 和 $r_(upright(l) , lambda_(i)) (overline(upright(p))_(n - 1))$ 的值。）

这些重标度的路径概率在路径采样过程中都很容易增量式地更新。若 $p_(upright("path")) = p_(upright(u) , lambda_(1))$，则可以像式 (14.25) 中那样，用下式求得 MIS 权重

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ w_(upright(u)) (overline(upright(p))_(n)) = frac(1, frac(1, m) (sum_(i)^(m) r_(upright(u) , lambda_(i)) (overline(upright(p))_(n)) + sum_(i)^(m) r_(upright(l) , lambda_(i)) (overline(upright(p))_(n)))) , $, text(size: 8.5pt)[( 14.27 )])

当 $p_(upright("path")) = p_(upright(l) , lambda_(1))$ 时，$w_(upright(l))$ 的计算与之类似。

下面代码片段中其余变量的功能与 #raw("PathIntegrator") 中同名变量的功能相同。

```
<<Declare state variables for volumetric path sampling>>=
SampledSpectrum L(0.f), beta(1.f), r_u(1.f), r_l(1.f);
bool specularBounce = false, anyNonSpecularBounces = false;
int depth = 0;
Float etaScale = 1;
```

每条光线段的 #raw("while") 循环开始时的做法与 #raw("SimpleVolPathIntegrator") 中对应的循环类似：积分器先追踪一条光线，在采样光线起点与交点之间的介质（如果有的话）之前，先求出最近表面交点处的 $t_(upright("max"))$ 值。

```
<<Sample segment of volumetric scattering path>>=
pstd::optional<ShapeIntersection> si = Intersect(ray);
if (ray.medium) {
    <<Sample the participating medium>>
}
<<Handle surviving unscattered rays>>
```

采样介质的代码片段的形式也类似：使用光线求交结果 $t$（如果可用）设置 #raw("tMax")，并在介质采样开始前准备一个 #raw("RNG")。如果路径被终止或在介质中发生真实散射，则不再进行光线交点处表面散射的采样工作。

```
<<Sample the participating medium>>=
bool scattered = false, terminated = false;
Float tMax = si ? si->tHit : Infinity;
<<Initialize RNG for sampling the majorant transmittance>>
SampledSpectrum T_maj = SampleT_maj(ray, tMax, sampler.Get1D(), rng, lambda,
        [&](Point3f p, MediumProperties mp, SampledSpectrum sigma_maj,
            SampledSpectrum T_maj) {
            <<Handle medium scattering event for ray>>
        });
<<Handle terminated, scattered, and unscattered medium rays>>
```

给定介质中一个采样点 $upright(p)'$，lambda 函数的任务是计算 $L_(upright(n))$ 源函数，处理式 (14.7) 的第二种情况。

```
<<Handle medium scattering event for ray>>=
<<Add emission from medium scattering event>>
<<Compute medium event probabilities for interaction>>
<<Sample medium scattering event type and update path>>
```

与 #raw("SimpleVolPathIntegrator") 略有不同的是，体积发射会在介质中每个被采样的点处加入，而不是仅在采样到吸收情形时加入。这样做没有任何问题，因为发射量已经可以通过传给 lambda 函数的 #raw("MediumProperties") 获得。

```
<<Add emission from medium scattering event>>=
if (depth < maxDepth && mp.Le) {
    <<Compute
beta prime








 at new path vertex>>
    <<Compute rescaled path probability for absorption at path vertex>>
    <<Update L for medium emission>>
}
```

下面，我们有时会用记号 $[overline(upright(p))_(n) + upright(p)']$ 表示在路径 $overline(upright(p))_(n)$ 末尾追加顶点 $upright(p)'$ 后得到的路径。因此，例如，$overline(upright(p))_(n) = [overline(upright(p))_(n - 1) + upright(p)_(n)]$。于是，给出 $upright(p)'$ 处体积发射贡献的估计量为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ beta ([overline(upright(p))_(n) + upright(p)']) sigma_(upright(a)) (upright(p)') L_(upright(e)) (upright(p)' → upright(p)_(n)) . $, text(size: 8.5pt)[( 14.28 )])

#raw("beta") 保存了 $beta (overline(upright(p))_(n))$，因此我们可以通过以下方式增量计算 $beta ([overline(upright(p))_(n) + upright(p)'])$

#align(center)[$ beta ([overline(upright(p))_(n) + upright(p)']) = frac(beta (overline(upright(p))_(n)) T_(upright("maj")) (upright(p)_(n) → upright(p)'), p_(upright(e)) (upright(p)') p_(upright("maj")) (upright(p)' | upright(p)_(n) , omega)) . $]

根据第 14.1.5 节，我们知道 $p_(upright("maj")) (upright(p)_(i + 1) | upright(p)_(i) , omega) = sigma_(upright("maj")) upright(e)^(- sigma_(upright("maj")) t)$。由于就计入发射而言我们始终在采样吸收，因此这里的 $p_(upright(e))$ 为 1。

```
<<Compute beta prime at new path vertex>>=
Float pdf = sigma_maj[0] * T_maj[0];
SampledSpectrum betap = beta * T_maj / pdf;
```

尽管这是体积发射唯一的采样技术，但不同波长可能以不同的概率采样该顶点，因此值得根据各波长的概率应用多重重要性采样。令 #raw("r_u") 存储截至上一个路径顶点的重缩放单向概率，则用于采样发射顶点的重缩放路径概率 #raw("r_e") 可以通过以下方式求得：将 #raw("r_u") 乘以各波长的 $p_(upright("maj"))$ 概率，再除以用于采样 $upright(p)'$ 的那个波长的概率；该概率已经保存在 #raw("pdf") 中。（注意，在单色介质中，这些比值均为 1。）

```
<<Compute rescaled path probability for absorption at path vertex>>=
SampledSpectrum r_e = r_u * sigma_maj * T_maj / pdf;
```

这里我们使用单样本多重重要性采样估计量，其平衡启发式权重为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ w_(upright(e)) ([overline(upright(p))_(n) + upright(p)']) = frac(1, frac(1, m) sum_(i)^(m) r_(upright(e) , lambda_(i)) ([overline(upright(p))_(n) + upright(p)'])) . $, text(size: 8.5pt)[( 14.29 )])

用于计算式 (14.28) 的吸收系数和发射辐射亮度可分别从 #raw("MediumProperties") 和 #raw("SampledSpectrum::Average()") 方法中获得，而后者还能方便地计算式 (14.29) 分母中重缩放概率的平均值。

```
<<Update L for medium emission>>=
if (r_e)
    L += betap * mp.sigma_a * mp.Le / r_e.Average();
```

简要回到前面代码片段中对 #raw("betap") 和 #raw("r_e") 的初始化：把其中的 #raw("T_maj") 因子约掉似乎很诱人，但请注意，最终的估计量并不是对这两个量逐分量相除，而是在计算多重重要性采样权重时除以重缩放概率的平均值。因此，进行这样的约消会导致错误的结果。#footnote[这种误解在我们最初开发这个积分器时曾不时产生影响。]

处理完发射后，下一步是确定要计算 $L_(upright(n))$ 的哪一项；这与 #raw("SimpleVolPathIntegrator") 中采用的方法相同。

```
<<Sample medium scattering event type and update path>>=
Float um = rng.Uniform<Float>();
int mode = SampleDiscrete({pAbsorb, pScatter, pNull}, um);
if (mode == 0) {
    <<Handle absorption along ray path>>
} else if (mode == 1) {
    <<Handle scattering along ray path>>
} else {
    <<Handle null scattering along ray path>>
}
```

和前面一样，路径在发生吸收时终止。由于采样点处的任何体积发射都已经加入，因此现在只需处理与路径结束相关的细节。

```
<<Handle absorption along ray path>>=
terminated = true;
return false;
```

对于真实散射事件，会向光源追踪一条阴影光线以采样直接光照，并更新路径状态以纳入这条新光线。lambda 函数返回的 #raw("false") 值会阻止沿当前光线继续生成样本。

```
<<Handle scattering along ray path>>=
<<Stop path sampling if maximum depth has been reached>>
<<Update beta and r_u for real-scattering event>>
if (beta && r_u) {
    <<Sample direct lighting at volume-scattering event>>
    <<Sample new direction at real-scattering event>>
}
return false;
```

该顶点处真实散射的概率密度函数，是沿光线采样其距离的概率密度函数 $sigma_(upright("maj")) upright(e)^(- sigma_(upright("maj")) t)$ 与采样真实散射的概率 $sigma_(upright(s)) (upright(p)') / sigma_(upright("maj"))$ 的乘积。$sigma_(upright("maj"))$ 的值会相互抵消。

得到概率密度函数值后，可以更新 #raw("beta")，将截至新顶点这一路径段上的 $T_(upright("maj"))$ 除以该概率密度函数后计入其中。重缩放概率按照与路径采样概率密度函数相同的方式计算，然后再除以该概率密度函数，如式 (14.26) 所示。重缩放的光路径概率将在稍后采样出新的光线方向后设置。

```
<<Update beta and r_u for real-scattering event>>=
Float pdf = T_maj[0] * mp.sigma_s[0];
beta *= T_maj * mp.sigma_s / pdf;
r_u *= T_maj * mp.sigma_s / pdf;
```

直接光照由 #raw("SampleLd()") 方法处理，我们将在本节稍后讨论它。

```
<<Sample direct lighting at volume-scattering event>>=
MediumInteraction intr(p, -ray.d, ray.time, ray.medium, mp.phase);
L += SampleLd(intr, nullptr, lambda, sampler, beta, r_u);
```

对相函数进行采样会在散射事件处给出一个新的方向。

```
<<Sample new direction at real-scattering event>>=
Point2f u = sampler.Get2D();
pstd::optional<PhaseFunctionSample> ps = intr.phase.Sample_p(-ray.d, u);
if (!ps || ps->pdf == 0)
    terminated = true;
else {
    <<Update ray path state for indirect volume scattering>>
}
```

真实散射事件发生后，还需要处理一些 bookkeeping 工作。现在可以将相函数值计入 #raw("beta")，从而完成式 (14.12) 中 $hat(f)$ 的贡献。由于单向路径采样和光路径采样在到达真实散射顶点之前使用同一组采样操作，因此重缩放光路径采样概率 #raw("r_l") 的初始值可取自散射前的重缩放单向概率。这里要将它除以该顶点处来自 $p_(upright(u) , lambda_(1))$ 的方向概率密度函数。该顶点处用于光源采样的相应方向概率密度函数将在稍后计入 #raw("r_l")。这里无需更新 #raw("r_u")，因为散射方向的概率对所有波长都相同，所以更新因子始终为 1。

此时，积分器还会更新用于记录散射历史的各种变量，并更新当前光线。

```
<<Update ray path state for indirect volume scattering>>=
beta *= ps->p / ps->pdf;
r_l = r_u / ps->pdf;
prevIntrContext = LightSampleContext(intr);
scattered = true;
ray.o = p;
ray.d = ps->wi;
specularBounce = false;
anyNonSpecularBounces = true;
```

如果光线与光源相交，就需要用到上一个路径顶点处的 #raw("LightSampleContext") 来计算多重重要性采样权重；无论散射发生在介质中还是表面上，每次散射事件后都会更新 #raw("prevIntrContext") 来保存它。

```
<<Declare state variables for volumetric path sampling>>+=
LightSampleContext prevIntrContext;
```

如果选择了空散射，那么对 #raw("beta") 和重缩放路径采样概率的更新与前面所见的形式相同：前者由式 (14.11) 给出，后者则带有一个 $p_(upright(e)) = sigma_(upright(n)) / sigma_(upright("maj"))$ 因子；与真实散射一样，其中的 $sigma_(upright("maj"))$ 会与 $p_(upright("maj"))$ 概率中的相应因子抵消（见第 14.1.5 节）。

在这种情况下，我们还必须更新通过光路径采样来采样该路径顶点的重缩放路径概率，而光路径采样会根据 $p_(upright("maj"))$ 采样路径顶点。

这个代码片段完成了传给 #raw("SampleT_maj()") 函数的 lambda 函数的实现。

```
<<Handle null scattering along ray path>>=
SampledSpectrum sigma_n = ClampZero(sigma_maj - mp.sigma_a - mp.sigma_s);
Float pdf = T_maj[0] * sigma_n[0];
beta *= T_maj * sigma_n / pdf;
if (pdf == 0) beta = SampledSpectrum(0.f);
r_u *= T_maj * sigma_n / pdf;
r_l *= T_maj * sigma_maj / pdf;
return beta && r_u;
```

回到 #raw("SampleT_maj()") 调用之后紧接着的 #raw("Li()") 方法：如果路径因吸收而终止，那么只有在这里才能跳出循环，并将辐射亮度估计值返回给 #raw("Li()") 方法的调用者。此外，对于在介质中发生散射的光线，也只有在这里才能跳回 #raw("while") 循环的开头。

```
<<Handle terminated, scattered, and unscattered medium rays>>=
if (terminated || !beta || !r_u) return L;
if (scattered) continue;
```

处理完这些情况后，剩下的光线要么在介质中没有经历任何散射事件，要么只经历了空散射。对于这些情况，必须同时更新路径吞吐量权重 $beta$ 和重缩放路径概率。$beta$ 需要乘以因子 $T_(upright("maj"))$，以计入从上一次空散射事件或光线起点到光线 $t_(upright("max"))$ 位置之间的透射率。重缩放单向采样概率和光源采样概率也要乘以相同的 $T_(upright("maj"))$，它对应于 $p_(upright("null"))$ 和 $p_(upright("ratio"))$ 定义中括号外最后的因子。

```
<<Handle terminated, scattered, and unscattered medium rays>>+=
beta *= T_maj / T_maj[0];
r_u *= T_maj / T_maj[0];
r_l *= T_maj / T_maj[0];
```

对于逃逸出场景的光线，或是在没有发生介质散射或吸收的情况下与表面相交的光线，还有更多工作要做。我们将把对下面第一个代码片段 \<\<在体积路径顶点处加入发射光或加入来自环境的光\>\> 的讨论推迟到本节稍后讨论直接光照计算时进行。其余几个片段则通过复用前面积分器中的代码来实现。

```
<<Handle surviving unscattered rays>>=
<<Add emitted light at volume path vertex or from the environment>>
<<Get BSDF and skip over medium boundaries>>
<<Initialize visibleSurf at first intersection>>
<<Terminate path if maximum depth reached>>
<<Possibly regularize the BSDF>>
<<Sample illumination from lights to find attenuated path contribution>>
<<Sample BSDF to get new volumetric path direction>>
<<Account for attenuated subsurface scattering, if applicable>>
<<Possibly terminate volumetric path with Russian roulette>>
```

与 #raw("PathIntegrator") 一样，只有在计入所相交的任何自发光表面产生的光照之后，路径才会因达到最大深度而终止。

```
<<Terminate path if maximum depth reached>>=
if (depth++ >= maxDepth)
    return L;
```

表面交点处的光源采样由同一个 #raw("SampleLd()") 方法处理，该方法也会在介质中的真实散射顶点处被调用。与介质散射一样，与此次散射事件对应的 #raw("LightSampleContext") 会被记录下来，以备之后计算多重重要性采样权重时使用。

```
<<Sample illumination from lights to find attenuated path contribution>>=
if (IsNonSpecular(bsdf.Flags()))
    L += SampleLd(isect, &bsdf, lambda, sampler, beta, r_u);
prevIntrContext = LightSampleContext(isect);
```

在表面对散射进行采样的逻辑，与#raw("PathIntegrator")中的相应逻辑非常相似。

```
<<Sample BSDF to get new volumetric path direction>>=
Vector3f wo = isect.wo;
Float u = sampler.Get1D();
pstd::optional<BSDFSample> bs = bsdf.Sample_f(wo, u, sampler.Get2D());
if (!bs) break;
<<Update beta and rescaled path probabilities for BSDF scattering>>
<<Update volumetric integrator path state after surface scattering>>
```

给定一个 BSDF 样本后，首先将$beta$乘以 BSDF 的值，从而处理式 (14.12) 中的$hat(f)$。此时也适合一并计入广义几何项，即式 (14.13) 中$C_(upright(p))$因子的余弦项。

重缩放路径概率的更新方式与介质散射时相同：首先，无需更新#raw("r_u")，因为所有波长上的概率都相同。重缩放的光路采样概率同样由#raw("r_u")初始化，这里也只包含$1 / p_(upright(u) , lambda_(1))$因子。只有当光线与发光体相交时，才会计算并计入#raw("r_l")中的其他因子；否则不会使用#raw("r_l")。

更新#raw("r_l")时有一个小问题：#raw("BSDFSample")返回的 BSDF 和 PDF 值可能只在相差一个共同缩放因子的意义下是正确的。采用#raw("LayeredBxDF")所用的随机游走等采样技术时就会出现这种情况，相关内容见第 14.3.2 节。在这种情况下，调用#raw("BSDF::PDF()")可以得到一个独立的 PDF 值供使用。

```
<<Update beta and rescaled path probabilities for BSDF scattering>>=
beta *= bs->f * AbsDot(bs->wi, isect.shading.n) / bs->pdf;
if (bs->pdfIsProportional)
    r_l = r_u / bsdf.PDF(wo, bs->wi);
else
    r_l = r_u / bs->pdf;
```

表面散射之后，还必须更新另外几个状态变量。

```
<<Update volumetric integrator path state after surface scattering>>=
specularBounce = bs->IsSpecular();
anyNonSpecularBounces |= !bs->IsSpecular();
if (bs->IsTransmission())
    etaScale *= Sqr(bs->eta);
ray = isect.SpawnRay(ray, bsdf, bs->wi, bs->flags, bs->eta);
```

俄罗斯轮盘赌沿用之前的一般做法，不过我们会根据#raw("etaScale")中编码的透射辐射亮度缩放的累积效应来缩放#raw("beta")，并在各个波长上使用平衡启发式。如果俄罗斯轮盘赌测试通过，则用因子#raw("1 - q")更新#raw("beta")，以计入存活概率。

```
<<Possibly terminate volumetric path with Russian roulette>>=
SampledSpectrum rrBeta = beta * etaScale / r_u.Average();
Float uRR = sampler.Get1D();
if (rrBeta.MaxComponentValue() < 1 && depth > 1) {
    Float q = std::max<Float>(0, 1 - rrBeta.MaxComponentValue());
    if (uRR < q) break;
    beta /= 1 - q;
}
```

==== 估计直接光照

#raw("VolPathIntegrator")的实现中剩下的就是直接光照。我们先介绍#raw("SampleLd()")方法，它通过对光源进行采样来估计介质中和表面上的散射点由直接光照产生的散射辐射亮度。（它负责计算式 (14.24) 的第二项。）它的大多数参数的用途应该都很明显。最后一个参数#raw("r_p")给出截至顶点#raw("intr")的重缩放路径概率。（函数实现中会使用一个名为#raw("r_u")的独立变量，因此这里需要换一个新名字。）

```
<<VolPathIntegrator Method Definitions>>+=
SampledSpectrum VolPathIntegrator::SampleLd(const Interaction &intr,
        const BSDF *bsdf, SampledWavelengths &lambda, Sampler sampler,
        SampledSpectrum beta, SampledSpectrum r_p) const {
    <<Estimate light-sampled direct illumination at intr>>
}
```

该方法的整体实现结构类似于#raw("PathIntegrator")的#raw("SampleLd()")方法：先对光源及其上的一个点进行采样，再计算该顶点的散射函数，最后确定光源的可见性。这里增加了两项复杂性：需要计算散射点与光源上采样点之间的透射率，而不是求出一个二值可见性因子；还需要为 MIS 计算光谱路径采样权重。

```
<<Estimate light-sampled direct illumination at intr>>=
<<Initialize LightSampleContext for volumetric light sampling>>
<<Sample a light source using lightSampler>>
<<Sample a point on the light source>>
<<Evaluate BSDF or phase function for light sample direction>>
<<Declare path state variables for ray to light source>>
while (lightRay.d != Vector3f(0, 0, 0)) {
    <<Trace ray through media to estimate transmittance>>
}
<<Return path contribution function estimate for direct lighting>>
```

由于该方法既用于表面散射路径顶点，也用于体积散射路径顶点，因此#raw("SampleLd()")使用普通的#raw("Interaction")来表示散射点。因此，初始化#raw("LightSampleContext")时需要格外小心：如果散射发生在表面上，就必须将这次交互正确地解释为#raw("SurfaceInteraction")，以便将着色法线计入#raw("LightSampleContext")。与#raw("PathIntegrator")中的做法一样，这种情况也提供了一个机会，可以偏移光源采样点，以免错误地采样到面光源的自发光。

```
<<Initialize LightSampleContext for volumetric light sampling>>=
LightSampleContext ctx;
if (bsdf) {
    ctx = LightSampleContext(intr.AsSurface());
    <<Try to nudge the light sampling position to correct side of the surface>>
}
else ctx = LightSampleContext(intr);
```

光源上点的采样采用常规方式。注意，无论光源采样是否成功，该实现都会谨慎地消耗#raw("Sampler")中的两个采样维度，以确保在各个像素样本中，采样器维度与积分维度之间的对应关系保持不变。

```
<<Sample a light source using lightSampler>>=
Float u = sampler.Get1D();
pstd::optional<SampledLight> sampledLight = lightSampler.Sample(ctx, u);
Point2f uLight = sampler.Get2D();
if (!sampledLight)
    return SampledSpectrum(0.f);
Light light = sampledLight->light;
```

光源按通常方式从参考点采样一个方向。传给#raw("Light::SampleLi()")的#raw("allowIncompletePDF")参数的#raw("true")值表示这里要使用 MIS。

```
<<Sample a point on the light source>>=
pstd::optional<LightLiSample> ls =
    light.SampleLi(ctx, uLight, lambda, true);
if (!ls || !ls->L || ls->pdf == 0)
    return SampledSpectrum(0.f);
Float lightPDF = sampledLight->p * ls->pdf;
```

与#raw("PathIntegrator::SampleLd()")中一样，在追踪阴影光线之前先计算 BSDF 或相函数是值得的：如果它对于通向光源的方向取值为零，就可以提前退出，不再执行后续工作。

```
<<Evaluate BSDF or phase function for light sample direction>>=
Float scatterPDF;
SampledSpectrum f_hat;
Vector3f wo = intr.wo, wi = ls->wi;
if (bsdf) {
    <<Update f_hat and scatterPDF accounting for the BSDF>>
} else {
    <<Update f_hat and scatterPDF accounting for the phase function>>
}
if (!f_hat) return SampledSpectrum(0.f);
```

保存散射函数值的变量#raw("f_hat")命名略有不妥：它还包含表面散射的余弦因子，并且不包含参与介质散射的$sigma_(upright(s))$，因为后者已经计入所提供的#raw("beta")值中。

```
<<Update f_hat and scatterPDF accounting for the BSDF>>=
f_hat = bsdf->f(wo, wi) * AbsDot(wi, intr.AsSurface().shading.n);
scatterPDF = bsdf->PDF(wo, wi);
```

```
<<Update f_hat and scatterPDF accounting for the phase function>>=
PhaseFunction phase = intr.AsMedium().phase;
f_hat = SampledSpectrum(phase.p(wo, wi));
scatterPDF = phase.PDF(wo, wi);
```

有几个变量负责记录在计算透射率时执行的光线追踪和介质采样操作所需的一些实用量。#raw("T_ray")保存沿光线的透射率，#raw("r_u")和#raw("r_l")分别保存单向采样和光源采样的重缩放路径概率，但仅限于沿这条光线的部分。将这些值与完整路径贡献和 PDF 独立维护，有助于在透射率计算中使用俄罗斯轮盘赌。

```
<<Declare path state variables for ray to light source>>=
Ray lightRay = intr.SpawnRayTo(ls->pLight);
SampledSpectrum T_ray(1.f), r_l(1.f), r_u(1.f);
RNG rng(Hash(lightRay.o), Hash(lightRay.d));
```

#raw("SampleLd()")将阴影光线与场景几何体依次求交；如果发现不透明表面，就返回零贡献，否则对介质进行采样，以估计到交点为止的透射率。对于表示不同介质之间过渡的交点，这一过程会不断重复，直到光线到达光源。

对于某些场景，更高效的做法可能是先检查是否存在与不透明表面的交点，然后再对介质采样以计算透射率。按照当前的实现，有可能在沿光线更远处发现不透明表面之前，已经在估计透射率上做了无用功。

```
<<Trace ray through media to estimate transmittance>>=
pstd::optional<ShapeIntersection> si = Intersect(lightRay, 1-ShadowEpsilon);
<<Handle opaque surface along ray’s path>>
<<Update transmittance for current ray segment>>
<<Generate next ray segment or return final transmittance>>
```

如果发现某个表面具有非#raw("nullptr")的#raw("Material")，则可见性项为零，该方法可以立即返回。

```
<<Handle opaque surface along ray’s path>>=
if (si && si->intr.material)
    return SampledSpectrum(0.f);
```

否则，如果存在参与介质，就调用#raw("SampleT_maj()")沿光线对其进行采样，直到表面交点或光源上的采样点两者中较近的那个位置。

```
<<Update transmittance for current ray segment>>=
if (lightRay.medium) {
    Float tMax = si ? si->tHit : (1 - ShadowEpsilon);
    Float u = rng.Uniform<Float>();
    SampledSpectrum T_maj = SampleT_maj(lightRay, tMax, u, rng, lambda,
            [&](Point3f p, MediumProperties mp, SampledSpectrum sigma_maj,
                SampledSpectrum T_maj) {
                <<Update ray transmittance estimate at sampled point>>
            });
    <<Update transmittance estimate for final segment>>
}
```

对于介质中的每个采样点，都会在考虑俄罗斯轮盘赌之前更新透射率和重缩放路径概率。

```
<<Update ray transmittance estimate at sampled point>>=
<<Update T_ray and PDFs using ratio-tracking estimator>>
<<Possibly terminate transmittance computation using Russian roulette>>
return true;
```

在传输方程的语境下，使用比率追踪计算透射率，可以理解为：根据上界透射率沿光线采样距离，然后只计入源函数$L_(upright(n))$中的零散射分量，以修正由$T_(upright("maj"))$造成的任何透射率低估。由于沿透射光线只采样零散射顶点，因此在每个顶点更新透射率和重缩放路径概率的逻辑，完全遵循 \<\<Handle null scattering along ray path\>\> 代码片段。

```
<<Update T_ray and PDFs using ratio-tracking estimator>>=
SampledSpectrum sigma_n = ClampZero(sigma_maj - mp.sigma_a - mp.sigma_s);
Float pdf = T_maj[0] * sigma_maj[0];
T_ray *= T_maj * sigma_n / pdf;
r_l *= T_maj * sigma_maj / pdf;
r_u *= T_maj * sigma_n / pdf;
```

俄罗斯轮盘赌用于随机终止透射率较低的光线。一个看似自然的选择是将存活概率设为等于透射率，这与根据$beta$终止来自相机的光线路径时使用俄罗斯轮盘赌的方式类似。然而，这样做实际上会把比率追踪变成 delta 追踪，使透射率始终只能取零或一。因此，该实现采用了不那么激进的终止概率，并且只将其应用于衰减程度很高的光线。

在计算用于俄罗斯轮盘赌测试的透射率值时，请注意，这里按照式 (14.27) 的思路，使用了同时考虑单向采样和光源采样两种策略的 MIS 权重。

```
<<Possibly terminate transmittance computation using Russian roulette>>=
SampledSpectrum Tr = T_ray / (r_l + r_u).Average();
if (Tr.MaxComponentValue() < 0.05f) {
    Float q = 0.75f;
    if (rng.Uniform<Float>() < q)
        T_ray = SampledSpectrum(0.);
    else
        T_ray /= 1 - q;
}
```

在 #raw("SampleT_maj()") 调用返回后，对于最后一段光线，透射率和重缩放路径概率都必须乘以 #raw("SampleT_maj()") 返回的 #raw("T_maj")。（各项为何如此更新，参见前文 \<\<Handle terminated, scattered, and unscattered medium rays\>\> 片段的讨论。）

```
<<Update transmittance estimate for final segment>>=
T_ray *= T_maj / T_maj[0];
r_l *= T_maj / T_maj[0];
r_u *= T_maj / T_maj[0];
```

如果透射率为零（例如，由于俄罗斯轮盘赌而终止），则可以立即返回。此外，如果不存在表面交点，就无需继续进行介质采样，可以转而计算来自光源的散射辐射亮度。反之，如果存在交点，则该交点必然位于表示两种介质分界面的表面上；#raw("SpawnRayTo()") 方法调用会返回表面另一侧的延续光线，并适当设置其成员变量 #raw("medium")。

```
<<Generate next ray segment or return final transmittance>>=
if (!T_ray) return SampledSpectrum(0.f);
if (!si) break;
lightRay = si->intr.SpawnRayTo(ls->pLight);
```

在 #raw("while") 循环终止后，我们可以计算最终的重缩放路径概率、计算 MIS 权重，并返回该光源样本的路径贡献函数的最终估计值。

传递给 #raw("SampleLd()") 的 #raw("r_p") 变量存储了到正在计算直接光照的顶点为止，路径单向采样的重缩放路径概率——不过在这里，#raw("r_u") 和 #raw("r_l") 已使用光路采样概率进行了重缩放，因为这些顶点正是沿阴影光线以这种方式采样的。不过，回想式 (14.21) 和 (14.23)，$p_(upright(u) , lambda_(1)) (overline(upright(p))_(n)) = p_(upright(l) , lambda_(1)) (overline(upright(p))_(n))$ 是针对直到散射顶点为止的路径。因此，#raw("r_p") 可以解释为使用 $1 / p_(upright(l) , lambda_(1))$ 进行了重缩放。这样便可将 #raw("r_l") 和 #raw("r_u") 乘以 #raw("r_p")，以计算最终的重缩放路径概率。

如果光源由 δ 分布描述，则只能使用光源采样技术；通过采样 BSDF 或相函数不可能与这类光源相交。在这种情况下，我们仍使用所有波长各自的路径概率密度函数来应用 MIS，以降低有色介质中的方差。

对于面光源，我们可以同时使用光源样本和散射函数样本，由此得到两种主要采样策略；每种策略针对每个波长都有单独的权重。

```
<<Return path contribution function estimate for direct lighting>>=
r_l *= r_p * lightPDF;
r_u *= r_p * scatterPDF;
if (IsDeltaLight(light.Type()))
    return beta * f_hat * T_ray * ls->L / r_l.Average();
else
    return beta * f_hat * T_ray * ls->L / (r_l + r_u).Average();
```

实现 #raw("SampleLd()") 后，我们将回到 #raw("Li()") 方法中处理以下情况的片段：光线逃出场景并可能从无限面积光源获得照明，以及光线与自发光表面相交。这些片段处理直接光照 MIS 估计量式 (14.24) 的第一项。

```
<<Add emitted light at volume path vertex or from the environment>>=
if (!si) {
    <<Accumulate contributions from infinite light sources>>
    break;
}
SurfaceInteraction &isect = si->intr;
if (SampledSpectrum Le = isect.Le(-ray.d, lambda); Le) {
    <<Add contribution of emission from intersected surface>>
}
```

与 #raw("PathIntegrator") 的情况一样，如果先前的散射事件由 δ 分布散射函数产生，那么采样光源并不是一种有用的策略。在这种情况下，MIS 权重仅基于单向采样策略的各波长概率密度函数。

```
<<Accumulate contributions from infinite light sources>>=
for (const auto &light : infiniteLights) {
    if (SampledSpectrum Le = light.Le(ray, lambda); Le) {
        if (depth == 0 || specularBounce)
            L += beta * Le / r_u.Average();
        else {
            <<Add infinite light contribution using both PDFs with MIS>>
        }
    }
}
```

否则，MIS 权重应同时考虑两种采样技术。此时，#raw("r_l") 已具备除光源自身采样概率之外的所有概率。（回想一下，前面在实际散射顶点初始化 #raw("r_l") 时，我们推迟了这一项。）纳入该因子后，剩下的工作就是计算同时考虑两种采样策略的最终权重。

```
<<Add infinite light contribution using both PDFs with MIS>>=
Float lightPDF = lightSampler.PMF(prevIntrContext, light) *
                 light.PDF_Li(prevIntrContext, ray.d, true);
r_l *= lightPDF;
L += beta * Le / (r_u + r_l).Average();
```

\<\<Add contribution of emission from intersected surface\>\> 片段中所做的工作与处理无限光源时非常相似，因此此处不再列出。

== 14.3 分层材质的散射

除了描述云或烟雾等较大尺度体积介质的散射外，传输方程还可用于模拟小得多的尺度上的散射。#raw("LayeredBxDF") 将其应用于这一任务，实现了一种反射模型，该模型考虑了来自两个界面的散射；这两个界面由具有独立 BSDF 的表面表示，二者之间存在介质。可以采用蒙特卡洛方法估计描述总体散射行为的积分，其方式类似于光传输算法中的做法。这种方法实际上是第 9.5.1 节中 #raw("ThinDielectricBxDF") 里用于汇总一对完全光滑电介质界面总体散射的技术的推广。

将表面反射建模为多个层的组合，可以描述各种无法由第 9 章介绍的 BSDF 很好建模的表面。例如，汽车漆通常会在表面涂有一层光滑且具有反射性的“清漆”层；车漆的整体外观由该层界面以及漆层的光散射共同决定。（见图 14.11。）失去光泽的金属可以建模为底层金属 BRDF 上覆盖一层薄散射介质；同样，是多种光散射路径的综合结果决定了表面的整体外观。

#figure(
  [
#image("/figures/Light_Transport_II_Volume_Rendering__pha14f11.svg", width: 198.7pt)
  ],
  caption: [图 14.11：分层表面的散射。表面反射可以用一系列层来建模，其中介质之间的每个界面都用一个 BSDF 表示，而层与层之间的介质本身既可以吸收也可以散射光。这类结构的总体散射可通过求解传输方程来确定。],
  numbering: none,
  gap: 8pt,
)

对于一般的分层介质，光线离开表面的位置可能不同于其进入表面的位置。#raw("LayeredBxDF") 不模拟这种效应，而是假设光线在表面的同一点进入和离开。（无论如何，作为 #raw("BxDF")，它也无法表达任何其他类型的散射。）如果两个界面的间距相对较小，这是合理的近似。该近似使我们可以使用传输方程的简化一维形式。推导出这一形式后，我们将展示如何用它计算和采样这类 BSDF。

=== 14.3.1 一维传输方程

对于#emph[平面平行]的三维散射介质，如果其散射性质在各个平面内均匀且仅随深度变化，同时入射照明在介质的平面边界上不随位置变化，那么描述散射的方程就可以写成以深度为自变量的一维函数形式（见图 14.12）。

#figure(
  [
#image("/figures/Light_Transport_II_Volume_Rendering__pha14f12.svg", width: 138.9pt)
  ],
  caption: [图 14.12：一维传输方程的设定。如果介质性质只在一维上变化，并且入射照明在其边界上均匀，那么平衡辐射亮度分布就只随深度 $z$ 和方向 $omega$ 变化，此时可以使用传输方程的一维特化形式。],
  numbering: none,
  gap: 8pt,
)

在这种情况下，将各种量表示为深度 $z$ 的函数，而不是沿光线距离 $t$ 的函数，会更加方便。例如，若消光系数由 $sigma_(upright(t)) (z)$ 给出，则方向为 $omega$ 的光线在两个深度 $z_(0)$ 与 $z_(1)$ 之间的透射率为

#align(center)[$ T_(upright(r)) (z_(0) → z_(1) , omega) = upright(e)^(- integral_(z_(0))^(z_(1)) sigma_(upright(t)) (z') / abs(cos theta) upright(d) z') = upright(e)^(- integral_(z_(0))^(z_(1)) sigma_(upright(t)) (z') / abs(omega_(z)) upright(d) z') . $]

见图 14.13。该定义利用了以下事实：如果方向为 $omega$ 的光线传播距离 $t$，那么 $z$ 的变化量就是 $t omega_(z)$。

#figure(
  [
#image("/figures/Light_Transport_II_Volume_Rendering__pha14f13.svg", width: 129.9pt)
  ],
  caption: [图 14.13：一维中的透射率。两个深度 $d$ 之间的距离由它们之间的 $z$ 距离除以光线与 $z$ 轴夹角的余弦 $theta$ 得到。由此可得透射率。],
  numbering: none,
  gap: 8pt,
)

在均匀介质的情况下，

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ T_(upright(r)) (z_(0) → z_(1) , omega) = upright(e)^(- sigma_(upright(t)) abs(frac(z_(0) - z_(1), omega_(z)))) . $, text(size: 8.5pt)[( 14.30 )])

一维传输方程可以用类似的方式得到。它表明，在介质内部的点处，深度 $z$ 处沿方向 $omega$ 的入射辐射亮度为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ L_(upright(i)) (z , omega) = T_(upright(r)) (z → z_(upright(i)) , omega) L_(upright(o)) (z_(upright(i)) , - omega) + integral_(z)^(z_(upright(i))) frac(T_(upright(r)) (z → z' , omega) L_(upright(s)) (z' , - omega), abs(omega_(z))) upright(d) z' , $, text(size: 8.5pt)[( 14.31 )])

其中 $z_(upright(i))$ 是从 $z$ 出发沿方向 $omega$ 的光线与介质界面相交处的深度。（见图 14.14。）在边界处，对于指向介质内部的方向 $omega$，入射辐射亮度函数由式 (14.31) 给出。对于指向介质外部的方向，入射辐射亮度则通过对场景中的光照进行积分得到。

#figure(
  [
#image("/figures/Light_Transport_II_Volume_Rendering__pha14f14.png", width: 455.0pt)
  ],
  caption: [图 14.14：式 (14.31) 中传输方程的一维特化形式将深度 $z$ 处的入射辐射亮度 $L_(upright(i))$ 表示为两部分之和：沿光线可见的界面处经衰减的辐射亮度 $L_(upright(o))$，以及在 $z$ 上积分的经透射调制的源函数 $L_(upright(s))$。],
  numbering: none,
  gap: 8pt,
)

介质边界处来自界面的散射由入射辐射亮度经该边界 BSDF 调制后给出，

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ L_(upright(o)) (z , omega_(upright(o))) = integral_(cal(S)^(2)) f_(z) (omega_(upright(o)) , omega') L_(upright(i)) (z , omega') abs(cos theta') upright(d) omega' . $, text(size: 8.5pt)[( 14.32 )])

如果我们进一步假设不存在体积发射（在 #raw("LayeredBxDF") 中我们将这样做），那么式 (14.31) 中的源函数可简化为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ L_(upright(s)) (z , omega) = frac(sigma_(upright(s)), sigma_(upright(t))) integral_(cal(S)^(2)) p (omega' , omega) L_(upright(i)) (z , omega') upright(d) omega' . $, text(size: 8.5pt)[( 14.33 )])

#raw("LayeredBxDF") 还进一步假设 $sigma_(upright(t))$ 在介质中所有波长上均为常数，这意味着在介质中采样距离时无需空散射。如有必要，空散射也很容易纳入传输方程的一维简化形式，但此处我们不做此处理。出于类似原因，我们也不会推导其路径积分的一维形式，不过通过对 14.1.4 节所用方法做适当简化同样可以得到。“延伸阅读”一节提供了更多细节的参考。

=== 14.3.2 分层 BxDF

传输方程描述的是辐射亮度的平衡分布，而我们这里关心的是求值与采样表示分层介质全部散射的 BSDF。幸运的是，这两者可以联系起来。如果我们想对一对方向 $omega_(upright(o))$ 和 $omega_(upright(i))$ 求值 BSDF，那么可以定义一个来自位于 $omega_(upright(i))$ 的虚拟光源的入射辐射亮度函数为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ L_(upright(i)) (omega) = frac(delta (omega - omega_(upright(i))), abs(cos theta_(upright(i)))) . $, text(size: 8.5pt)[( 14.34 )])

如果一维介质被这样的光源照亮，那么介质界面处的出射辐射亮度 $L_(upright(o)) (omega_(upright(o)))$ 就等价于 BSDF 的值 $f (omega_(upright(o)) , omega_(upright(i)))$（见图 14.15）。理解这一点的一种方式是考虑将这样的光源用于表面反射方程：

#align(center)[$ L_(upright(o)) (omega_(upright(o))) = integral_(cal(S)^(2)) f (omega_(upright(o)) , omega) L_(upright(i)) (omega) abs(cos theta) upright(d) omega = integral_(cal(S)^(2)) f (omega_(upright(o)) , omega) delta (omega - omega_(upright(i))) upright(d) omega = f (omega_(upright(o)) , omega_(upright(i))) . $]

#figure(
  [
#image("/figures/Light_Transport_II_Volume_Rendering__pha14f15.png", width: 455.0pt)
  ],
  caption: [图 14.15：如果介质被形如式 (14.34) 的虚拟光源照亮，那么沿方向 $omega_(upright(o))$ 离开表面的辐射亮度就等价于分层表面的 BSDF，即 $f (omega_(upright(o)) , omega_(upright(i)))$。],
  numbering: none,
  gap: 8pt,
)

因此，用这样的光源对传输方程进行积分，就能让我们求值并采样相应的 BSDF。然而，这意味着与第 9 章中所有 #raw("BxDF") 实现不同，#raw("LayeredBxDF") 从 #raw("f()") 和 #raw("PDF()") 等方法返回的值是随机的。在 #raw("pbrt") 所有基于蒙特卡洛的技术背景下这完全没有问题，也不会影响使用这些值的其他估计量的正确性；它只是又一个误差来源，可以通过增加采样数以可预测的方式加以控制。

#raw("LayeredBxDF") 只允许指定两个界面以及它们之间的一个均匀参与介质。图 14.16 展示了几何设置。具有更多层的表面可以用一个 #raw("LayeredBxDF") 来建模，其一个或两个层本身又是 #raw("LayeredBxDF")。（本章末尾的一道习题讨论了支持更多层的一种更高效的方法。）

#figure(
  [
#image("/figures/Light_Transport_II_Volume_Rendering__pha14f16.png", width: 455.0pt)
  ],
  caption: [图 14.16：#raw("LayeredBxDF") 的几何设置。散射由两个带有各自 BSDF 的界面指定，其中下面的界面位于 $z = 0$，两个界面之间是用户指定厚度的介质。],
  numbering: none,
  gap: 8pt,
)

两个界面处 #raw("BxDF") 的类型可以作为模板参数提供。虽然 #raw("LayeredBxDF") 的用户可以自由地为这两个类型提供 #raw("BxDF")（此时将使用 #raw("pbrt") 常规的动态分发机制），但如果它们是特定的 #raw("BxDF")，编译器能够生成特化的实现，性能会更好。14.3.3 节中定义的 #raw("CoatedDiffuseBxDF") 和 #raw("CoatedConductorBxDF") 就采用了这种方法。（#raw("twoSided") 模板参数的含义将在几页之后用到它时解释。）

```
<<LayeredBxDF Definition>>=
template <typename TopBxDF, typename BottomBxDF, bool twoSided>
class LayeredBxDF {
  public:
    <<LayeredBxDF Public Methods>>
  private:
    <<LayeredBxDF Private Methods>>
    <<LayeredBxDF Private Members>>
};
```

#figure(
  [
#grid(
  columns: (1fr, 1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Light_Transport_II_Volume_Rendering__dragon-layered-thick0.jpg", width: 100%))), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Light_Transport_II_Volume_Rendering__dragon-layered-thick0.15.jpg", width: 100%))), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Light_Transport_II_Volume_Rendering__dragon-layered-thick0.5.jpg", width: 100%))),
)
  ],
  caption: [图 14.17：使用 #raw("LayeredBxDF") 时改变介质厚度的效果。(a) 龙模型，其表面反射率由光滑导体底层及其上方的电介质界面建模。(b) 在界面与导体之间加入反照率为 $0.7$、厚度为 $0.15$ 的散射层后，导体的反射略微变暗。(c) 当散射层厚度增至 $0.5$ 时，导体被大幅衰减，整体反射更加漫反射。#emph[（龙模型由斯坦福大学计算机图形学实验室提供。）]],
  numbering: none,
  gap: 8pt,
)

除了两个界面的 #raw("BxDF") 之外，#raw("LayeredBxDF") 还维护着描述二者之间介质的成员变量。散射系数手动设置起来可能不够直观，因此它不让用户直接指定散射系数，而是假设介质具有 $sigma_(upright(t)) = 1$，由用户指定介质的厚度及其散射反照率。图 14.17 展示了改变导体底层与电介质界面之间介质厚度的效果。

```
<<LayeredBxDF Private Members>>=
TopBxDF top;
BottomBxDF bottom;
Float thickness, g;
SampledSpectrum albedo;
```

有两个参数控制蒙特卡洛估计。#raw("maxDepth") 的作用一如既往，用于设定一条路径上散射事件的最大次数，#raw("nSamples") 则控制被平均的估计量独立样本的数量。由于在这种情形下增加样本不需要追踪更多光线或求值纹理，因此如果提高像素采样率没有其他用处，那么通过提高该采样率来减少随机 BSDF 带来的噪声会比提高像素采样率更高效。

```
<<LayeredBxDF Private Members>>+=
int maxDepth, nSamples;
```

我们会发现有一个辅助函数 #raw("Tr()") 很有用，它按照式 (14.30)（取 $sigma_(upright(t)) = 1$）返回 $z$ 中沿给定方向 #raw("w")、穿过距离 #raw("dz") 的光线段的透射率。

```
<<LayeredBxDF Private Methods>>=
static Float Tr(Float dz, Vector3f w) {
    return FastExp(-std::abs(dz / w.z));
}
```

虽然 #raw("LayeredBxDF") 是以上、下界面来定义的，但我们会发现根据需要交换“上”与“下”会很有用，以便约定入射光线所相交的界面被定义为上界面。（见图 14.18。）一个辅助类 #raw("TopOrBottomBxDF") 负责管理与此相关的逻辑。顾名思义，它存储一个指向作为模板参数提供的两种 #raw("BxDF") 类型之一的（且仅一个）指针。

#figure(
  [
#image("/figures/Light_Transport_II_Volume_Rendering__pha14f18.png", width: 455.0pt)
  ],
  caption: [图 14.18：如果入射光线在 $z = upright("thickness")$ 处与该层相交，那么上界面就是 #raw("LayeredBxDF::top") 成员变量中所指定的那个。然而，如果光线从另一方向在 $z = 0$ 处与表面相交，我们会发现将 $z = 0$ 层视为上界面、另一层视为下界面会很有用。#raw("TopOrBottomBxDF") 类帮助处理相关的簿记工作。],
  numbering: none,
  gap: 8pt,
)

```
<<TopOrBottomBxDF Definition>>=
template <typename TopBxDF, typename BottomBxDF>
class TopOrBottomBxDF {
  public:
    <<TopOrBottomBxDF Public Methods>>
  private:
    const TopBxDF *top = nullptr;
    const BottomBxDF *bottom = nullptr;
};
```

#raw("TopOrBottomBxDF") 提供了许多 #raw("BxDF") 方法（如 #raw("f()")）的实现，它会调用所提供的两种 #raw("BxDF") 类型中相应类型的方法。除了 #raw("f()") 之外，它还有类似的简单直接的 #raw("Sample_f()")、#raw("PDF()") 和 #raw("Flags()") 方法，此处不再列出。

```
<<TopOrBottomBxDF Public Methods>>=
SampledSpectrum f(Vector3f wo, Vector3f wi, TransportMode mode) const {
    return top ? top->f(wo, wi, mode) : bottom->f(wo, wi, mode);
}
```

==== BSDF 求值

现在可以实现 BSDF 求值方法 #raw("f()")；该方法返回指定数量的独立样本的平均值。

```
<<LayeredBxDF Public Methods>>=
SampledSpectrum f(Vector3f wo, Vector3f wi, TransportMode mode) const {
    SampledSpectrum f(0.);
    <<Estimate LayeredBxDF value f using random sampling>>
    return f / nSamples;
}
```

在通过采样估计 BSDF 值之前，还需要进行一些与各个样本无关的预备计算。随机估计开始前，有几段代码会完成这些计算。

```
<<Estimate LayeredBxDF value f using random sampling>>=
<<Set wo and wi for layered BSDF evaluation>>
<<Determine entrance interface for layered BSDF>>
<<Determine exit interface and exit
z






 for layered BSDF>>
<<Account for reflection at the entrance interface>>
<<Declare RNG for layered BSDF evaluation>>
for (int s = 0; s < nSamples; ++s) {
    <<Sample random walk through layers to estimate BSDF value>>
}
```

对于这种 BSDF，可以通过模板参数 #raw("twoSided") 将分层材质指定为单面或双面。如果材质是单面的，则使用物体表面的法线来确定入射光线进入哪个界面。如果光线与表面法线位于同一半球，它就进入上界面，否则进入下界面。当两个界面都是透射界面且具有不同的 BSDF 时，这种配置尤其有用。

对于双面材质，光线总是进入上界面。当下界面不透明时，这种选项很有用，例如 #raw("CoatedDiffuseBxDF") 就是如此。在这种情况下，通常希望无论光线从哪一侧与表面相交，都将两层的散射都计算在内。

在 #raw("f()") 方法中处理这些选项的一种方式是：如果 $omega_(upright(o))$ 指向表面下方且材质为双面，就将两个方向同时取反，并递归调用 #raw("f()")。然而，这种方案并不适合 GPU，因为它很可能引入线程发散。（第 15.1.1 节会更详细地讨论这一主题。）因此，该方法一开始就对两个方向取反，并且在这种情况下不进行递归调用，从而得到等价的结果。

```
<<Set wo and wi for layered BSDF evaluation>>=
if (twoSided && wo.z < 0) {
    wo = -wo;
    wi = -wi;
}
```

下一步是确定入射光线最先遇到两个 #raw("BxDF") 中的哪一个。在反射坐标系中，$omega_(upright(o))$ 的 $z$ 分量的符号给出了答案。

```
<<Determine entrance interface for layered BSDF>>=
TopOrBottomBxDF<TopBxDF, BottomBxDF> enterInterface;
bool enteredTop = twoSided || wo.z > 0;
if (enteredTop) enterInterface = &top;
else            enterInterface = &bottom;
```

还需要确定 $omega_(upright(i))$ 从哪个界面出射。这既取决于 $omega_(upright(o))$ 进入的是哪个界面，也取决于 $omega_(upright(o))$ 和 $omega_(upright(i))$ 是否位于同一半球。这里会遇到一个适合使用异或运算符的特殊情况。在此过程中，该方法还会记录 $omega_(upright(i))$ 不会从哪个界面出射。在各层和介质中采样随机路径时，实现总是会在该界面选择反射而非透射，因为选择透射会终止路径，使其无法沿 $omega_(upright(i))$ 方向散射出去。同样的逻辑随后也用于确定光线路径将在哪个 $z$ 深度离开表面。

```
<<Determine exit interface and exit z for layered BSDF>>=
TopOrBottomBxDF<TopBxDF, BottomBxDF> exitInterface, nonExitInterface;
if (SameHemisphere(wo, wi) ^ enteredTop) {
    exitInterface = &bottom;
    nonExitInterface = &top;
} else {
    exitInterface = &top;
    nonExitInterface = &bottom;
}
Float exitZ = (SameHemisphere(wo, wi) ^ enteredTop) ? 0 : thickness;
```

如果两个方向位于表面的同一侧，那么 BSDF 值的一部分来自入射界面处的反射。这可以通过直接调用该界面的 BSDF 的 #raw("f()") 方法来求值。由于最终返回值会除以 #raw("nSamples")，所得结果必须按该方法用于估计 BSDF 的样本总数进行缩放。

```
<<Account for reflection at the entrance interface>>=
if (SameHemisphere(wo, wi))
    f = nSamples * enterInterface.f(wo, wi, mode);
```

#raw("pbrt") 的 #raw("BxDF") 接口没有将任何均匀样本值作为参数传给 #raw("f()") 方法；系统中的其他任何 #raw("BxDF") 也都不需要这些值。无论如何，在对分层 BSDF 求值时，采样操作需要数量不受限制的均匀随机数。因此，#raw("f()") 会初始化一个 #raw("RNG")，并定义一个用于返回均匀随机样本值的便捷 lambda 函数。这确实意味着这里无法获得使用分布良好的点集进行采样的好处；本章末尾的一道习题会再次讨论这个问题。

#raw("RNG") 的种子经过了谨慎设置：重要的是，以不同方向调用 #raw("f()") 时应使用不同的种子，以免一个像素内或相邻像素间的多个样本所使用的 #raw("RNG") 因相关性而引发错误。不过，我们也希望采样是确定性的，使得以相同的两个方向调用 #raw("f()") 时，始终得到相同的一组随机样本。这种可复现性对调试很重要，因为这样程序多次运行时错误会以一致的方式出现。对给定的两个方向与系统级种子一起进行哈希，可以满足所有这些要求。

```
<<Declare RNG for layered BSDF evaluation>>=
RNG rng(Hash(GetOptions().seed, wo), Hash(wi));
auto r = [&rng]() { return std::min<Float>(rng.Uniform<Float>(),
                                           OneMinusEpsilon); };
```

为了求出沿 $omega_(upright(o))$ 方向离开界面的辐射亮度，我们需要对该界面处余弦加权 BTDF 与来自介质内部的入射辐射亮度的乘积进行积分，

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ integral_(cal(H)_(upright(t))^(2)) f_(upright(t)) (omega_(upright(o)) , omega') L_(upright(i)) (z , omega') abs(cos theta') upright(d) omega' , $, text(size: 8.5pt)[( 14.35 )])

其中 $cal(H)_(upright(t))^(2)$ 是介质内部的半球（见图 14.19）。实现采用标准的蒙特卡洛估计量：从 BTDF 中抽取一个样本 $omega'$，然后继续估计 $L_(upright(i))$。

#figure(
  [
#image("/figures/Light_Transport_II_Volume_Rendering__pha14f19.svg", width: 134.0pt)
  ],
  caption: [图 14.19：在界面各层之间散射的光的贡献，可以通过将入射界面处余弦加权 BTDF 与来自介质的入射辐射亮度的乘积进行积分来求得，见式 (14.35)。],
  numbering: none,
  gap: 8pt,
)

```
<<Sample random walk through layers to estimate BSDF value>>=
<<Sample transmission direction through entrance interface>>
<<Sample BSDF for virtual light from wi>>
<<Declare state for random walk through BSDF layers>>
for (int depth = 0; depth < maxDepth; ++depth) {
    <<Sample next event for layered BSDF evaluation random walk>>
}
```

在采样方向 $omega'$ 时，能够向 #raw("Sample_f()") 指定只对透射进行采样是很有用的。

```
<<Sample transmission direction through entrance interface>>=
Float uc = r();
pstd::optional<BSDFSample> wos =
    enterInterface.Sample_f(wo, uc, Point2f(r(), r()), mode,
                            BxDFReflTransFlags::Transmission);
if (!wos || !wos->f || wos->pdf == 0 || wos->wi.z == 0)
    continue;
```

现在的任务是计算一维传输方程，即式 (14.31) 的蒙特卡洛估计。不过，在讨论如何对其进行采样之前，我们先考虑一些与虚拟光源照明计算有关的细节。在路径的每个顶点处，我们都需要计算由该光源产生的入射光照。如图 14.20 所示，光源的贡献包含三个因素：方向 $omega$ 上的相函数或界面 BSDF 的值、该顶点与出射界面之间的透射率，以及界面 BTDF 在从 $- omega$ 到 $omega_(upright(i))$ 的方向上的值。

#figure(
  [
#image("/figures/Light_Transport_II_Volume_Rendering__pha14f20.svg", width: 198.8pt)
  ],
  caption: [图 14.20：虚拟光源的照明贡献。在路径顶点处，虚拟光源的贡献由以下各项的乘积给出：用于计入路径上先前散射的路径吞吐量权重 $beta$、该顶点处的散射、到出射界面的透射率 $T_(upright(r))$，以及界面处 BTDF 的作用。],
  numbering: none,
  gap: 8pt,
)

这三个因素中的每一个都可用于采样；与前面一样，其中某个因素有时可能比其他因素有效得多。#raw("LayeredBxDF") 的实现使用了其中两个因素——根据具体情况在当前路径顶点处采样相函数或 BRDF，以及在出射界面处采样 BTDF——然后使用多重重要性采样对结果加权。

由于方向 $omega_(upright(i))$ 是固定的，因此没有理由在每个路径顶点处反复采样出射界面的 BTDF。所以，下面的代码段只采样一次，并保存所得的 #raw("BSDFSample")。注意，调用 #raw("Sample_f()") 时对 #raw("TransportMode") 的参数值 #raw("mode") 取了反；这一点很重要，因为相对于按 $omega_(upright(o))$ 进行的采样，该采样操作沿的是反向路径。这一细节至关重要，只有这样，底层的 #raw("BxDF") 才能正确处理非对称散射；参见第 9.5.2 节。

```
<<Sample BSDF for virtual light from wi>>=
uc = r();
pstd::optional<BSDFSample> wis =
    exitInterface.Sample_f(wi, uc, Point2f(r(), r()), !mode,
                           BxDFReflTransFlags::Transmission);
if (!wis || !wis->f || wis->pdf == 0 || wis->wi.z == 0)
    continue;
```

接下来讨论传输方程的随机游走估计，其实现会维护当前的路径吞吐量权重 #raw("beta")、最近一次散射事件的深度 #raw("z")，以及光线方向 #raw("w")。

```
<<Declare state for random walk through BSDF layers>>=
SampledSpectrum beta = wos->f * AbsCosTheta(wos->wi) / wos->pdf;
Float z = enteredTop ? thickness : 0;
Vector3f w = wos->wi;
HGPhaseFunction phase(g);
```

现在可以进入沿路径遍历散射事件的内层循环主体。在进行俄罗斯轮盘赌测试后，沿光线采样一个距离，以确定下一个路径顶点位于介质内部，还是位于光线所相交的某个界面上。

```
<<Sample next event for layered BSDF evaluation random walk>>=
<<Possibly terminate layered BSDF random walk with Russian roulette>>
<<Account for media between layers and possibly scatter>>
<<Account for scattering at appropriate interface>>
```

当路径吞吐量权重变得较小时，考虑终止路径是值得的，不过这里的终止概率设置得不像在 #raw("PathIntegrator") 和 #raw("VolPathIntegrator") 中那样激进。这是因为这里每次反弹的计算开销都相对较低，因此多做一些工作来提高估计精度是值得的。

```
<<Possibly terminate layered BSDF random walk with Russian roulette>>=
if (depth > 3 && beta.MaxComponentValue() < 0.25f) {
    Float q = std::max<Float>(0, 1 - beta.MaxComponentValue());
    if (r() < q) break;
    beta /= 1 - q;
}
```

介质中不发生散射的常见情况会单独处理，因为与必须考虑体积散射的情况相比，它要简单得多。

```
<<Account for media between layers and possibly scatter>>=
if (!albedo) {
    <<Advance to next layer boundary and update beta for transmittance>>
} else {
    <<Sample medium scattering for layered BSDF evaluation>>
}
```

如果介质不发生散射，那么只需计算式 (14.31) 的第一项。路径顶点会在两个界面之间交替。这里，#raw("beta") 要乘以光线穿过介质这一段的透射率；$L_(upright(o))$ 因子则通过估计式 (14.32) 得到，稍后将对此进行处理。

```
<<Advance to next layer boundary and update beta for transmittance>>=
z = (z == thickness) ? 0 : thickness;
beta *= Tr(thickness, w);
```

如果介质会散射，那么我们只对一维传输方程的两项之一进行采样，即在介质内部采样与在另一界面处散射之间作出选择。深度变化量 $upright(Delta) z$ 可以根据一维光束透射率，即式 (14.30)，进行完美采样。由于 $sigma_(upright(t)) = 1$，概率密度函数为

#align(center)[$ p (upright(Delta) z) = frac(1, abs(omega_(z))) upright(e)^(- frac(upright(Delta) z, abs(omega_(z)))) . $]

给定深度 $z'$，它根据光线方向在当前深度 $z$ 上加上或减去 $upright(Delta) z$ 得到；如果 $z'$ 位于介质内部，就选择介质散射，否则选择表面散射。（因此，该采样方案类似于 #raw("VolPathIntegrator") 在介质散射与表面散射之间进行选择的方式。）对于来自界面的散射，#raw("Clamp()") 调用实际上会强制 $z$ 位于光线接下来相交的任一界面上。

```
<<Sample medium scattering for layered BSDF evaluation>>=
Float sigma_t = 1;
Float dz = SampleExponential(r(), sigma_t / std::abs(w.z));
Float zp = w.z > 0 ? (z + dz) : (z - dz);
if (0 < zp && zp < thickness) {
    <<Handle scattering event in layered BSDF medium>>
    continue;
}
z = Clamp(zp, 0, thickness);
```

如果 $z'$ 位于介质内部，则估计量为

#align(center)[$ frac(T_(upright(r)) (z → z') L_(upright(s)) (z' , - omega), p (upright(Delta) z) abs(omega_(z))) . $]

$T_(upright(r))$ 和 $p (upright(Delta) z)$ 中的指数因子与 $abs(omega_(z))$ 因子都会相互抵消，最终只剩下源函数 $L_(upright(s)) (z' , - omega)$，它应乘以路径吞吐量。下面的代码片段将其估计值加入 #raw("f") 的总和中。

```
<<Handle scattering event in layered BSDF medium>>=
<<Account for scattering through exitInterface using wis>>
<<Sample phase function and update layered path state>>
<<Possibly account for scattering through exitInterface>>
```

对于介质内部的散射事件，需要将虚拟光源的贡献加入路径辐射亮度估计，并采样一个新方向以继续路径。对于基于界面 BTDF 采样的 MIS 光照样本，从路径顶点出射的方向已由 BTDF 样本 #raw("wis") 确定；路径贡献的所有因子都很容易计算，而 MIS 权重则使用另一种采样技术，即相函数采样的概率密度函数来求得。

```
<<Account for scattering through exitInterface using wis>>=
Float wt = 1;
if (!IsSpecular(exitInterface.Flags()))
    wt = PowerHeuristic(1, wis->pdf, 1, phase.PDF(-w, -wis->wi));
f += beta * albedo * phase.p(-w, -wis->wi) * wt * Tr(zp - exitZ, wis->wi) *
     wis->f / wis->pdf;
```

虚拟光源的第二种采样策略是先采样相函数，再通过出射界面连接到虚拟光源。这样做与为路径采样新方向有一部分共同工作，因此实现中会借此机会在这里采样相函数后更新路径状态。

```
<<Sample phase function and update layered path state>>=
Point2f u{r(), r()};
pstd::optional<PhaseFunctionSample> ps = phase.Sample_p(-w, u);
if (!ps || ps->pdf == 0 || ps->wi.z == 0)
    continue;
beta *= albedo * ps->p / ps->pdf;
w = ps->wi;
z = zp;
```

如果当前光线方向背离出射界面，或者该界面的 BSDF 是完美镜面的，就没有理由尝试通过出射界面进行连接。

```
<<Possibly account for scattering through exitInterface>>=
if (((z < exitZ && w.z > 0) || (z > exitZ && w.z < 0)) &&
     !IsSpecular(exitInterface.Flags())) {
    <<Account for scattering through exitInterface>>
}
```

如果光通过界面发生透射，那么由于 #raw("beta") 已经更新为包含在 $z'$ 处散射的影响，因此只需计算到出射界面的透射率、MIS 权重和 BTDF 值，就能得到该光源的贡献。下面代码中一个重要细节是第一行调用 #raw("f()") 时参数的顺序：由于 BTDF 不具有互易性，交换这两个参数会导致错误结果。#footnote[正如在实现这个 #raw("BxDF") 的过程中，我们痛苦地认识到的那样。]

```
<<Account for scattering through exitInterface>>=
SampledSpectrum fExit = exitInterface.f(-w, wi, mode);
if (fExit) {
    Float exitPDF =
        exitInterface.PDF(-w, wi, mode, BxDFReflTransFlags::Transmission);
    Float wt = PowerHeuristic(1, ps->pdf, 1, exitPDF);
    f += beta * Tr(zp - exitZ, ps->wi) * fExit * wt;
}
```

如果没有采样到介质散射事件，那么下一个路径顶点就位于界面上。在这种情况下，可以忽略沿光线的透射率：和前面一样，计算式 (14.31) 第一项的概率等于 $T_(upright(r))$，因此两个 $T_(upright(r))$ 因子相互抵消，只需计算边界处的散射，即式 (14.32)。具体细节取决于光线与哪个界面相交。

```
<<Account for scattering at appropriate interface>>=
if (z == exitZ) {
    <<Account for reflection at exitInterface>>
} else {
    <<Account for scattering at nonExitInterface>>
}
```

如果光线与出射界面相交，那么只需更新路径吞吐量：这里不连接虚拟光源，因为穿过出射界面到达光源的透射贡献已经由前一个顶点处的光照计算处理了。这里的代码片段只采样路径的反射分量，因为透射到介质外部的光线会终止路径。

```
<<Account for reflection at exitInterface>>=
Float uc = r();
pstd::optional<BSDFSample> bs = exitInterface.Sample_f(
    -w, uc, Point2f(r(), r()), mode, BxDFReflTransFlags::Reflection);
if (!bs || !bs->f || bs->pdf == 0 || bs->wi.z == 0)
    break;
beta *= bs->f * AbsCosTheta(bs->wi) / bs->pdf;
w = bs->wi;
```

\<\<Account for scattering at #raw("nonExitInterface")\>\> 代码片段处理来自另一界面的散射。它使用 MIS 计算虚拟光源的贡献，并采样一个新方向，其形式与介质内部散射的情况非常相似，只是将用于计算和采样的相函数替换为 BRDF。因此，这里不再给出其实现。

==== BSDF 采样

#raw("Sample_f()") 的实现通常与 #raw("f()") 相似，因此这里同样不给出其实现。它的任务实际上更简单：给定层某个边界处的初始方向 $omega_(upright(o))$，它会沿着各层和介质中的散射事件进行随机游走，同时维护路径吞吐量以及每次采样决策的 PDF 乘积。当随机游走离开介质时，出射方向就是在 #raw("BSDFSample") 中返回的采样方向。

采用这种方法可以证明，路径吞吐量与 PDF 之比等于采样方向上 BSDF 的实际值与其 PDF 之比（详见“延伸阅读”一节）。因此，当加权路径吞吐量乘以 #raw("BSDFSample::f") 与 #raw("BSDFSample::pdf") 之比时，得到的正是正确的权重项。（例如，可回顾 #raw("PathIntegrator") 中的 \<\<Update path state variables after surface scattering\>\> 代码片段。）

然而，这意味着如果采样光线击中发光表面，就不能使用 #raw("Sample_f()") 返回的 PDF 值来计算多重重要性采样权重；在这种情况下，必须调用 #raw("PDF()") 方法独立计算 PDF 的估计值。成员变量 #raw("BSDFSample::pdfIsProportional") 用于标记这种情况，并由这里的 #raw("Sample_f()") 设置。

==== PDF 计算

#figure(
  [
#image("/figures/Light_Transport_II_Volume_Rendering__pha14f21.png", width: 455.0pt)
  ],
  caption: [图 14.21：给出分层 BSDF 的 PDF 的无穷级数中的前两项。(a) 界面 BSDF 的反射分量的 PDF 描述了未进入各层便发生散射的光。(b) 第二项由关于方向的二重积分给出。先采样一个指向介质内部的方向 $omega'$；它为界面 BTDF 的 PDF $p_(upright(t))^(+)$ 提供第二个方向，而它的反方向则为 $p_(upright(r))^(-)$ 提供两个方向之一。第二个方向 $omega''$ 既用于 $p_(upright(r))^(-)$，也用于对 $p_(upright(t))^(+)$ 进行第二次计算。],
  numbering: none,
  gap: 8pt,
)

与某个 #raw("LayeredBxDF") 的 BSDF 对应的 PDF $p (omega_(upright(o)) , omega_(upright(i)))$ 可以表示为一个无穷级数。例如，考虑这样一个情形：底层以 BRDF $f_(upright(r))^(-)$ 反射光，顶层既以 BRDF $f_(upright(r))^(+)$ 反射光，又以 BTDF $f_(upright(t))^(+)$ 透射光，整体 BSDF 为 $f^(+) = f_(upright(r))^(+) + f_(upright(t))^(+)$。如果这些 BSDF 各自具有关联的 PDF $p$，且忽略介质中的散射，那么整体 PDF 为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ mat(delim: #none, align: #left, p (omega_(upright(o)) , omega_(upright(i))), = p_(upright(r))^(+) (omega_(upright(o)) , omega_(upright(i))); , + integral_(cal(S)^(2)) integral_(cal(S)^(2)) p_(upright(t))^(+) (omega_(upright(o)) , omega') p_(upright(r))^(-) (- omega' , omega'') p_(upright(t))^(+) (- omega'' , omega_(upright(i))) upright(d) omega' upright(d) omega''_(+ ⋯ .)) $, text(size: 8.5pt)[( 14.36 )])

第一项给出了在顶层界面处的 PDF 贡献，第二项则是方向 $omega_(upright(i))$ 的 PDF，这些方向是通过顶层界面的透射、在底层的散射、然后再经透射返回并朝方向 $omega_(upright(i))$ 出射而采样的。注意被积函数中各 PDF 因子之间方向的耦合关系：初始透射方向 $omega'$ 取负后即为计算底层 PDF $p_(upright(r))^(-)$ 的第一个方向，依此类推（见图 14.21）。该级数中的后续项考虑了那些在顶层界面处被向下反射而不是穿出各层的光；如果底层也是透射性的，同样可以找到形式类似的表达式来给出 PDF。

可以通过对积分应用蒙特卡洛方法，并使用俄罗斯轮盘赌来终止无穷级数，从而计算 PDF 的随机估计。例如，对于式 (14.36) 中的积分，我们有如下估计量

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ frac(p_(upright(t))^(+) (omega_(upright(o)) , omega') p_(upright(r))^(-) (- omega' , omega'') p_(upright(t))^(+) (- omega'' , omega_(upright(i))), p_(1) (omega') p_(2) (omega'')) , $, text(size: 8.5pt)[( 14.37 )])

其中 $omega'$ 从某个分布 $p_(1)$ 中采样，$omega''$ 从分布 $p_(2)$ 中采样。在选取分布 $p_(1)$ 和 $p_(2)$ 时有很大的自由度。然而，与路径追踪等算法一样，如果某些 PDF 是狄拉克 delta 分布，就必须小心处理。例如，如果底层是完美镜面，那么除非 $omega''$ 是按照其 PDF 采样的，否则 $p_(upright(r))^(-) (- omega' , omega'')$ 将始终为零。

考虑如果 $omega'$ 使用 $f_(upright(t))^(+)$ 的采样方法并条件于 $omega_(upright(o))$ 进行采样，而 $omega''$ 使用 $f_(upright(t))^(+)$ 的采样方法并条件于 $omega_(upright(i))$ 进行采样，会发生什么：分子中的第一个和最后一个概率会与分母中的概率相消，最终估计量就简单地是 $p_(upright(r))^(-) (- omega' , omega'')$；$f_(upright(t))^(+)$ 对 PDF 的影响被用于求值 $p_(upright(r))^(-)$ 的方向分布完全涵盖了。

可以通过随机游走的方式计算 PDF 的随机估计，其过程类似于 #raw("f()") 方法，只是把相位函数和 BSDF 的求值替换为对相应 PDF 的求值。然而，由于 #raw("PDF()") 方法仅被调用以计算用于 MIS 权重的 PDF 值，这里的实现将返回一个近似的 PDF；这样做并不会使 MIS 估计量失效。#footnote[不可否认，提供一个实现，其名称明确表明它应当返回一个有效的 PDF，但实际上却并非如此，并以此函数当前的用法作为理由来为这一做法辩护，这确实不太友好。这代表了一个潜在的、颇为棘手的隐患，将来有人在扩展系统时可能不会预料到这一点。对此，我们提前致歉。]

```
<<LayeredBxDF Public Methods>>+=
Float PDF(Vector3f wo, Vector3f wi, TransportMode mode,
          BxDFReflTransFlags sampleFlags = BxDFReflTransFlags::All) const {
    <<Set wo and wi for layered BSDF evaluation>>
    <<Declare RNG for layered PDF evaluation>>
    <<Update pdfSum for reflection at the entrance layer>>
    for (int s = 0; s < nSamples; ++s) {
        <<Evaluate layered BSDF PDF sample>>
    }
    <<Return mixture of PDF estimate and constant PDF>>
}
```

重要的是，#raw("PDF()") 方法所使用的 #raw("RNG") 必须以不同于 #raw("f()") 方法的方式进行播种，因为它常常会以与传给 #raw("f()") 的相同的一对方向被调用，而我们希望确保二者返回的结果之间不存在相关性。

```
<<Declare RNG for layered PDF evaluation>>=
RNG rng(Hash(GetOptions().seed, wi), Hash(wo));
auto r = [&rng]() { return std::min<Float>(rng.Uniform<Float>(),
                                           OneMinusEpsilon); };
```

如果两个方向位于表面的同一侧，那么完整 PDF 的一部分由界面处反射的 PDF 给出（即式 (14.36) 的第一项）。假设底层的 #raw("PDF()") 方法本身不是随机的，那么该分量可以以非随机的方式求值。

```
<<Update pdfSum for reflection at the entrance layer>>=
bool enteredTop = twoSided || wo.z > 0;
Float pdfSum = 0;
if (SameHemisphere(wo, wi)) {
    auto reflFlag = BxDFReflTransFlags::Reflection;
    pdfSum += enteredTop ?
              nSamples * top.PDF(wo, wi, mode, reflFlag) :
              nSamples * bottom.PDF(wo, wi, mode, reflFlag);
}
```

光被散射的次数越多，其方向分布往往就越趋于各向同性。我们可以利用这一事实：只计算随机 PDF 估计中的第一项，而其余各项用均匀分布来建模。我们进一步忽略介质中散射的影响，这同样是基于如下假设：如果该散射显著，均匀分布也将是一个合适的近似。

```
<<Evaluate layered BSDF PDF sample>>=
if (SameHemisphere(wo, wi)) {
    <<Evaluate TRT term for PDF estimate>>
} else {
    <<Evaluate TT term for PDF estimate>>
}
```

如果两个方向位于界面的同一侧，那么剩余的 PDF 积分就是我们前面考虑过的三个 PDF 乘积的二重积分。我们对这种情形使用简写 “TRT”，对应于先透射、再反射、再透射。

```
<<Evaluate TRT term for PDF estimate>>=
TopOrBottomBxDF<TopBxDF, BottomBxDF> rInterface, tInterface;
if (enteredTop) {
    rInterface = &bottom;  tInterface = &top;
} else {
    rInterface = &top;     tInterface = &bottom;
}
<<Sample tInterface to get direction into the layers>>
<<Update pdfSum accounting for TRT scattering events>>
```

我们将应用两种采样策略。第一种是通过 #raw("tInterface") 采样两个方向，一次条件于 $omega_(upright(o))$，一次条件于 $omega_(upright(i))$——实际上是一种双向方法。第二种是通过 #raw("tInterface") 条件于 $omega_(upright(o))$ 采样一个方向，而另一个方向通过 #raw("rInterface") 条件于第一个已采样方向进行采样。然后使用多重重要性采样将它们结合起来。在消去各项因子并引入 MIS 权重 $w (omega'')$ 之后，式 (14.37) 简化为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ w (omega'') frac(p_(upright(r))^(-) (- omega' , omega'') p_(upright(t))^(+) (- omega'' , omega_(upright(i))), p (omega'')) , $, text(size: 8.5pt)[( 14.38 )])

这就是两种策略共同的估计量。

两种采样方法都会使用 #raw("wos") 样本，而只有一种方法会使用 #raw("wis")。

```
<<Sample tInterface to get direction into the layers>>=
auto trans = BxDFReflTransFlags::Transmission;
pstd::optional<BSDFSample> wos, wis;
wos = tInterface.Sample_f(wo, r(), {r(), r()},  mode, trans);
wis = tInterface.Sample_f(wi, r(), {r(), r()}, !mode, trans);
```

如果 #raw("tInterface") 是完美镜面，那么就没有必要尝试采样 $p_(upright(r))^(-)$ 或应用 MIS。此时只剩下式 (14.38) 中的 $p_(upright(r))^(-)$ PDF。

```
<<Update pdfSum accounting for TRT scattering events>>=
if (wos && wos->f && wos->pdf > 0 && wis && wis->f && wis->pdf > 0) {
    if (!IsNonSpecular(tInterface.Flags()))
        pdfSum += rInterface.PDF(-wos->wi, -wis->wi, mode);
    else {
        <<Use multiple importance sampling to estimate PDF product>>
    }
}
```

否则，我们同样从 $p_(upright(r))^(-)$ 中采样。如果该样本来自完美镜面分量，那么同样无需使用 MIS，估计量就只是 $p_(upright(t))^(+) (- omega'' , omega_(upright(i)))$。

```
<<Use multiple importance sampling to estimate PDF product>>=
pstd::optional<BSDFSample> rs =
    rInterface.Sample_f(-wos->wi, r(), {r(), r()}, mode);
if (rs && rs->f && rs->pdf > 0) {
    if (!IsNonSpecular(rInterface.Flags()))
        pdfSum += tInterface.PDF(-rs->wi, wi, mode);
    else {
        <<Compute MIS-weighted estimate of Equation (14.38)>>
    }
}
```

如果两个界面都没有镜面样本，那么将二者结合起来。对于第一种采样技术，第二个 $p_(upright(t))^(+)$ 因子也会消去，估计量即为 $p_(upright(r))^(-) (- omega' , - omega'')$ 乘以 MIS 权重。

```
<<Compute MIS-weighted estimate of Equation (14.38)>>=
Float rPDF = rInterface.PDF(-wos->wi, -wis->wi, mode);
Float wt = PowerHeuristic(1, wis->pdf, 1, rPDF);
pdfSum += wt * rPDF;
```

类似地，对于第二种采样技术，我们只需对一个 $p_(upright(t))^(+)$ PDF 求值，然后用 MIS 进行加权。

```
<<Compute MIS-weighted estimate of Equation (14.38)>>+=
Float tPDF = tInterface.PDF(-rs->wi, wi, mode);
wt = PowerHeuristic(1, rs->pdf, 1, tPDF);
pdfSum += wt * tPDF;
```

\<\<Evaluate TT term for PDF estimate\>\> 片段的形式与之类似，因此此处不再列出。

最终返回的 PDF 值是将均匀球面采样的 PDF $1 / 4 pi$ 与该估计量混合，以考虑更高阶的项。

```
<<Return mixture of PDF estimate and constant PDF>>=
return Lerp(0.9f, 1 / (4 * Pi), pdfSum / nSamples);
```

=== 14.3.3 涂覆漫反射与涂覆导体材质

在漫反射材质和导体之上添加一个电介质界面，对于建模表面反射常常很有用。例如，可以通过在这样的界面下方放置漫反射材质来建模塑料，也可以通过添加这样的界面来建模涂覆金属。在这两种情形中，引入一个散射层可以模拟失去光泽或风化等效果。图 14.22 展示了具有这些变体中若干种情况的龙模型。

#raw("pbrt") 为此类用途同时提供了 #raw("CoatedDiffuseBxDF") 和 #raw("CoatedConductorBxDF")。它们的实现几乎没有什么内容，只是以相应的两个界面类型从 #raw("LayeredBxDF") 进行公有继承。

```
<<CoatedDiffuseBxDF Definition>>=
class CoatedDiffuseBxDF :
    public LayeredBxDF<DielectricBxDF, DiffuseBxDF, true> {
  public:
    <<CoatedDiffuseBxDF Public Methods>>
};
```

```
<<CoatedConductorBxDF Definition>>=
class CoatedConductorBxDF :
    public LayeredBxDF<DielectricBxDF, ConductorBxDF, true> {
  public:
    <<CoatedConductorBxDF Public Methods>>
};
```

#figure(
  [
#grid(
  columns: (1fr, 1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Light_Transport_II_Volume_Rendering__dragon-diffuse.jpg", width: 100%))), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Light_Transport_II_Volume_Rendering__dragon-coated-diffuse-r0.jpg", width: 100%))), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Light_Transport_II_Volume_Rendering__dragon-coated-diffuse-r0.2.jpg", width: 100%))),
)
  ],
  caption: [图 14.22：使用分层材质可以实现的多种效果。(a) 使用蓝色漫反射 BRDF 的龙模型。(b) 在漫反射 BRDF 之上添加光滑电介质界面的效果。除了高光之外，请注意颜色变得更加饱和，这是由于路径从出射界面反射回介质内部并发生多重散射所致。(c) 使界面变得粗糙后的效果。表面光泽感减弱，但蓝色仍保持更饱和。#emph[(龙模型由斯坦福大学计算机图形实验室提供。)]],
  numbering: none,
  gap: 8pt,
)

此外还有相应的 #raw("Material") 实现，即 #raw("CoatedDiffuseMaterial") 和 #raw("CoatedConductorMaterial")。它们的实现遵循常见的模式：先计算纹理，再初始化相应的 #raw("BxDF")，因此这里不再列出。

== 延伸阅读

Lommel（1889）首先推导出了传输方程。他不仅推导了该方程，还在一些简化情形下求解了它，以便估算真实世界表面（包括大理石和纸张）的反射函数，并将所得解与这些表面的实测反射率数据进行比较。不久之后，Khvolson（1890）独立发现了传输方程；关于该领域早期工作的历史，请参见 Mishchenko（2013）。

Schuster（1905）似乎并不了解 Lommel 的工作，他是辐射传输领域下一位研究多重散射效应的学者。他用 #emph[自照明] 一词来描述介质的每一部分都会受到介质其他部分照明这一事实，并在假设存在各向同性散射的条件下，推导了描述沿法线方向从平板反射的微分方程。他所建立的概念框架在辐射传输领域至今基本未变。

此后不久，Schwarzschild（1906）引入了辐射平衡的概念；Jackson（1910）则以积分形式表达了 Schuster 的方程，并指出“显然的物理解法是 Liouville 的逐次代换法”（即诺伊曼级数解）。最后，King（1913）以一般积分形式给出了传输方程，从而完成了对该方程的重新发现。

Chandrasekhar（1960）、Preisendorfer（1965、1976）和 van de Hulst（1980）的著作深入讨论了体积光传输。D’Eon 的著作（2016）广泛探讨了散射问题，包括解析解和蒙特卡洛解，并收录了大量其他领域相关工作的参考文献。

Kajiya 和 Von Herzen（1984）将传输方程引入计算机图形学。Arvo（1993）在图形学中已有的光传输形式化表述与传输方程之间，以及它们与整个辐射传输领域之间建立了关键联系。Pauly 等人（2000）推导了光传输方程路径积分形式在体积散射情形下的推广；完整推导另见 Jakob 博士论文（2013）第 3 章。

积分零散射体积光传输方程由 Galtier 等人（2013）在辐射传输领域推导出来；Eymet 等人（2013）描述了包含表面散射的推广形式。Novák 等人（2014）将这一方法引入图形学。Miller 等人（2019）推导了它的路径积分形式，从而能够应用基于多重重要性采样的强大方差缩减技术。

==== 体积路径追踪

von Neumann 最初是在中子传输问题的背景下描述蒙特卡洛算法的（Ulam 等人，1947）；他的技术包括从指数分布中采样距离的算法（本书式（A.17））、通过对 $cos theta$ 进行均匀采样来均匀采样三维方向（如 #raw("SampleUniformSphere()") 中所实现），以及按照第 14.1.2 节所述在散射事件之间进行随机选择。

Rushmeier（1988）首次在一般情形下使用蒙特卡洛方法求解体积光传输方程。

Szirmay-Kalos 等人（2005）预先计算了介质中采样点之间的相互作用，以便更快地计算多重散射。Kulla 和 Fajardo（2012）提出了一种专门的采样技术，对位于参与介质内部的光源非常有效。（该技术最早由 Kalli 和 Cashwell（1977）在中子传输领域提出。）Georgiev 等人（2013）指出，增量式路径采样在参与介质中可能会生成特别糟糕的路径。他们提出了新的多顶点采样方法，能够更好地考虑传输方程中的所有相关项。

对于被界面包围的介质内部点，从光源采样直接照明颇具挑战；传统的直接照明算法不适用于介质内部的点，因为光线穿过界面时发生的折射会改变阴影光线的路径。Walter 等人（2009）研究了这一问题，并开发出能够在考虑折射的情况下高效寻找通往光源路径的算法。Holzschuch（2015）和 Koerner 等人（2016）近期也对该主题进行了研究。Weber 等人（2017）允许在通往光源的路径上发生多次散射，从而提出了一种在前向散射介质中更有效地采样直接照明的方法。

Szirmay-Kalos 等人（2017）首次展示了如何使用积分零散射体积光传输方程来渲染散射非均匀介质。随后，Kutz 等人（2017）将其应用于光谱介质的高效渲染，Szirmay-Kalos 等人（2018）则开发了用于采样多重散射的改进算法。在推导出路径积分形式后，Miller 等人（2019）利用它展示了通过多重重要性散射组合多种采样技术的有效性，其中包括双向路径追踪。

云等高反照率物体的视觉外观十分引人注目，但要获得良好结果可能需要许多次反弹。Wrenninge 等人（2013）描述了一种近似方法：在最初几次反弹之后，逐步减小散射系数、阴影光线的衰减系数以及相函数的偏心率。Kallweit 等人（2017）使用神经网络存储预先计算的多重散射解，以用于渲染强散射云。

Pegoraro 等人（2008b）开发了一种用于渲染参与介质的蒙特卡洛采样方法，该方法利用先前样本的信息来引导后续采样。Herholz 等人近期在体积路径引导方面的工作采用了基于相函数与介质中光分布近似值的乘积采样（Herholz 等人，2019）。Wrenninge 和 Villemin（2020）开发了一种体积乘积采样方法：先调整上界函数以考虑被积函数的重要区域，再根据权重在候选样本之间随机选择，而这些权重还考虑了透射率以外的因素。Villeneuve 等人（2021）也开发了介质中的乘积采样算法，并考虑了面光源处的表面法线、沿光线的透射率以及相函数。

体积发射无法由 #raw("VolPathIntegrator") 高效地处理，因为其中没有专门针对体积发射的采样技术。Villemin 和 Hery（2013）预先计算了用于采样体积发射的表格化 CDF，而 Simon 等人（2017）进一步加以改进，包括沿光线对发射进行积分，以及仅利用体积中的采样点来确定初始采样方向；这些方法在稠密介质中能获得更好的结果。

#raw("LayeredBxDF") 中实现的一维体积光传输算法基于 Guo 等人（2018）的方法。

==== 其他光传输算法

Blinn（1982b）首次将基本的体积散射算法用于计算机图形学。Rushmeier 和 Torrance（1987）使用有限元方法渲染参与介质。计算机图形学中其他早期的体积散射研究包括 Max（1986）的工作；Nishita、Miyawaki 和 Nakamae（1987）的工作；Bhate 和 Tokuta 基于球谐函数的方法（Bhate 和 Tokuta 1992）；以及 Blasi 等人的两遍式蒙特卡洛算法，其中第一遍从光源发射能量并将其存储在网格中，第二遍利用该网格估计场景各点的光照，从而完成最终渲染（Blasi 等人 1993）。Glassner（1995）对这一主题及其在图形学中的早期应用作了详尽综述，Max 的综述文章（Max 1995）也很好地涵盖了早期工作。关于截至 2005 年的参与介质渲染方法，可参阅 Cerezo 等人（2005）的广泛综述。

体积散射算法在计算机图形学中的一项重要应用是模拟大气散射。这一领域的工作包括 Klassen（1987）和 Preetham 等人（1999）的早期论文，后者提出了一种物理上严格且计算高效的大气与天空光照模型。Haber 等人（2005）描述了一种暮光模型，Hošek 和 Wilkie（2012，2013）则开发了一套全面的天空光与日光模型。Bruneton 评估了多种大气散射模型的准确性和效率（Bruneton 2017）。Wilkie 等人（2021）近期提出了一种精细的模型，能够准确处理偏振、处于任意海拔高度的观察者，以及有限距离处物体所受大气散射的影响。

Jarosz 等人（2008a）首次将辐照度缓存的原理扩展到参与介质。Marco 等人（2018）基于 Schwarzhaupt 等人针对表面提出的二阶导数方法（Schwarzhaupt 等人 2012），描述了一种先进的体积辐射亮度缓存算法。

Jensen 和 Christensen（1998）首次将光子映射算法推广到参与介质。Knaus 和 Zwicker（2011）展示了如何使用随机渐进光子映射（SPPM）渲染参与介质。Jarosz 等人（2008b）提出了一个重要洞见：将穿过介质的光束上的散射积分表示为待求值的测量量，可以使光子映射的收敛速度远高于沿每条光线进行一系列点光子估计的方法。Hachisuka 学位论文（2011）的第 5.6 节以及 Jarosz 等人（2011a，2011b）展示了如何渐进地应用这种方法。关于另一种表示方法，可参阅 Jakob 等人（2011），他们用一组各向异性高斯函数之和来拟合参与介质中的平衡辐射亮度分布。

第 13 章“延伸阅读”一节中讨论的许多其他双向光传输算法，也都有相应的推广形式以处理参与介质。另可参阅 Jarosz 的学位论文（2008），其中提供了这一主题的广泛背景，并包含多项重要贡献。

一些研究者成功推导出了描述参与介质中未遮挡光线段上散射的闭式表达式；与对一系列点样本进行积分相比，这些方法的效率可能高得多。此类方法的示例可参阅 Sun 等人（2005）、Pegoraro 和 Parker（2009），以及 Pegoraro 等人（2009，2010，2011）。（值得注意的是，Pegoraro 及其合作者的工作给出了一个闭式表达式，用于描述点光源发出的光沿穿过具有各向异性相函数的均匀参与介质的光线所产生的散射。）

==== 次表面散射

基于体积光传输的次表面散射模型最早由 Hanrahan 和 Krueger（1993）引入图形学领域，不过他们的方法并未尝试模拟从着色点以外的位置进入物体的光。Dorsey 等人（1999）应用光子映射来模拟包含这一效应的次表面散射，而 Pharr 和 Hanrahan（2000）提出了一种通过对介质深度进行积分，为任意散射介质计算 BSSRDF 的方法。

#emph[扩散近似]已被证明是渲染中模拟高散射介质的一种有效方法。它最早由 Kajiya 和 Von Herzen（1984）引入图形学领域，不过 Stam（1995）是首位明确指出其在渲染中诸多优势的人。

Farrell 等人（1992）提出了一种基于偶极子的扩散近似解法；Jensen 等人（2001b）将该方法用于渲染中的 BSSRDF 建模。随后，Jensen 和 Buhler（2002）提高了该方法的效率。Habel 等人（2013）提出了一种基于#emph[光子束扩散]的更准确解法。（本书的在线版包含一个基于光子束扩散的 BSSRDF 模型实现，以及更多相关工作的参考文献。）

渲染逼真的人体皮肤是一个富有挑战性的问题。随着皮肤分层建模以及层间散射的更精确模拟等问题得到解决，这一问题推动了许多新的次表面散射渲染方法在最初的偶极子方法之后相继出现。关于这些问题的良好综述，可参阅 Igarashi 等人（2007）关于皮肤内部散射机制以及皮肤测量与渲染方法的综述。这一领域的重要研究包括 Donner 和 Jensen（2006）、d’Eon 等人（2007）、Ghosh 等人（2008）以及 Donner 等人（2008）的论文。Donner 的学位论文讨论了准确的光谱表示对于高质量皮肤渲染的重要性（Donner 2006，第 8.5 节）。关于皮肤散射特性的测量及其与 BSSRDF 模型的拟合方面的新近工作，可参阅 Gitlina 等人（2020）。

对于次表面散射，另一种选择是不采用基于 BSSRDF 的方法，而是应用与其他散射介质相同的体积蒙特卡洛路径追踪技术。这种方法在影视制作中的应用日益增多（Chiang 等人 2016b）。关于一种旨在兼顾艺术控制与表现力的此类模型，可参阅 Wrenninge 等人（2017）。

Křivánek 和 d’Eon 提出了用于路径追踪次表面散射的零方差随机游走理论，将 Dwivedi 的采样技术（1982a；1982b）用于引导路径贴近表面，同时保持估计量无偏（Křivánek and d’Eon 2014）。Meng 等人（2016）进一步改进了这一方法，其中包括能够更有效处理背光物体的策略。d’Eon 和 Křivánek（2020）关于零方差理论的较新工作在各向同性散射方面取得了更好的结果，并提出了进一步降低方差的新采样方案。

Leonard 等人（2021）将机器学习应用于次表面散射，训练条件变分自编码器来对散射进行采样、建模吸收概率，并采样球形区域中光线路径的位置。随后，他们利用这些能力实现了一种高效的球面追踪算法。

==== 泛化

Moon 等人（2007）提出了一个重要观察：传输方程所依据的一些假设——介质中的散射粒子彼此距离不太近，因此散射事件可以视为统计独立——对于包含小晶体、冰或大量小型玻璃物体的有趣场景而言，实际上并不成立。他们针对这类#emph[离散随机介质]开发了一种新的光传输算法，该算法基于组合预计算的散射解。（另见 Lee 和 O’Sullivan（2007）关于组合散射解的同期工作。）Müller 等人（2016）、Guo 等人（2019）以及 Zhang 和 Zhao（2020）进一步研究了这类材料的渲染。

#emph[非指数]介质的相互作用分布不能用指数分布描述。这类介质源于其粒子分布中存在相关性。我们在第 11 章采用并在本章中一直使用的介质不相关假设，只要考虑到任意两个粒子之间必然存在最小距离，就可以立即看出至少并不完全正确；因此，这种分布不可能是完全不相关的。实际上，具有更显著相关性的介质很常见；Bitterli 等人（2018b）描述了导致这类相关性的各种物理效应。d’Eon（2018）和 Jarabo 等人（2018a）都提出了允许非指数介质的传输方程推广。Bitterli 等人（2018b）给出了该方程的一种更一般的路径积分形式，它保持了互易性并允许异质介质。

Jakob 等人（2010）推导了一个广义传输方程，用于描述由取向粒子分布产生的散射。他们提出了#emph[微薄片]散射模型，作为粒子分布的一个具体示例（其中，微薄片是表面上微表面的体积对应物），并展示了基于蒙特卡洛、有限元和偶极子模型求解该方程的多种方法。较近时，Heitz 等人（2015）推导出一种广义微薄片分布，其采样和求值效率高得多。他们的模型利用从不同方向观察到的投影面积来量化局部散射特性，从而引入了一个定义明确的体积细节层次概念。Zhao 等人（2016）以及 Loubet 和 Neyret（2018）开发了在对微薄片分布进行降采样的同时保持其视觉外观的技术。

传输方程假设介质的折射率只在离散边界处发生变化，尽管许多实际介质具有连续变化的折射率。Ament 等人（2014）推导了传输方程的一种变体，允许这种情况，并应用光子映射渲染图像。Pediredla 等人（2020）进一步研究了这一主题，并基于路径追踪为这类介质开发了一种无偏渲染算法。

在体积散射的背景下处理荧光会引入许多复杂问题，Mojzík 等人（2018）对此进行了讨论，并推导出一种考虑荧光的采样算法。

=== 参考文献

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ament, M., C. Bergmann, and D. Weiskopf. 2014. Refractive radiative transfer equation. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2014)] #emph[33] (2), 17:1–22.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Arvo, J. 1993. Transfer equations in global illumination. In #emph[Global Illumination, SIGGRAPH ’93 Course Notes], Volume 42, 1:1–30.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Bhate, N., and A. Tokuta. 1992. Photorealistic volume rendering of media with directional scattering. In #emph[Proceedings of the Third Eurographics Rendering Workshop], 227–45.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Bitterli, B., S. Ravichandran, T. Müller, M. Wrenninge, J. Novák, S. Marschner, and W. Jarosz. 2018b. A radiative transfer framework for non-exponential media. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia)] #emph[37] (6), 225:1–17.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Blasi, P., B. L. Saëc, and C. Schlick. 1993. A rendering algorithm for discrete volume density objects. #emph[Computer Graphics Forum (Proceedings of Eurographics ’93)] #emph[12] (3), 201–10.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Blinn, J. F. 1982b. Light reflection functions for simulation of clouds and dusty surfaces. #emph[Computer Graphics] #emph[16] (3), 21–29.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Bruneton, E. 2017. A qualitative and quantitative evaluation of 8 clear sky models. #emph[IEEE Transactions on Visualization and Computer Graphics] #emph[23] (12), 2641–55.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Cerezo, E., F. Perez-Cazorla, X. Pueyo, F. Seron, and F. Sillion. 2005. A survey on participating media rendering techniques. #emph[The Visual Computer] #emph[21] (5), 303–28.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Chandrasekhar, S. 1960. #emph[Radiative Transfer]. New York: Dover Publications. Originally published by Oxford University Press, 1950.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Chiang, M. J.-Y., P. Kutz, and B. Burley. 2016b. Practical and controllable subsurface scattering for production path tracing. #emph[ACM SIGGRAPH 2016 Talks], 49:1–2.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[d’Eon, E. 2016. #emph[A Hitchhiker’s Guide to Multiple Scattering]. http://www.eugenedeon.com/hitchhikers.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[d’Eon, E. 2018. A reciprocal formulation of non-exponential radiative transfer. 1: Sketch and motivation. arXiv:1803.03259 \[physics.comp-ph\].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[d’Eon, E., and J. Křivánek. 2020. Zero-variance theory for efficient subsurface scattering. #emph[SIGGRAPH 2020 Course: Advances in Monte Carlo rendering: The legacy of Jaroslav Křivánek], 3:1–366.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[d’Eon, E., D. Luebke, and E. Enderton. 2007. Efficient rendering of human skin. In #emph[Rendering Techniques 2007: 18th Eurographics Workshop on Rendering], 147–58.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Donner, C. 2006. Towards realistic image synthesis of scattering materials. Ph.D. thesis, University of California, San Diego.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Donner, C., and H. W. Jensen. 2006. A spectral BSSRDF for shading human skin. #emph[Rendering Techniques 2006: 17th Eurographics Workshop on Rendering], 409–17.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Donner, C., T. Weyrich, E. d’Eon, R. Ramamoorthi, and S. Rusinkiewicz. 2008. A layered, heterogeneous reflectance model for acquiring and rendering human skin. #emph[ACM Transactions on Graphics (Proceedings of ACM SIGGRAPH Asia 2008)] #emph[27] (5), 140:1–12.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Dorsey, J., A. Edelman, J. Legakis, H. W. Jensen, and H. K. Pedersen. 1999. Modeling and rendering of weathered stone. In #emph[Proceedings of SIGGRAPH ’99], Computer Graphics Proceedings, Annual Conference Series, 225–34.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Dwivedi, S. 1982a. A new importance biasing scheme for deep-penetration Monte Carlo. #emph[Annals of Nuclear Energy] #emph[9] (7), 359–68.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Dwivedi, S. R. 1982b. Zero variance biasing schemes for Monte Carlo calculations of neutron and radiation transport. #emph[Nuclear Science and Engineering] #emph[80] (1), 172–78.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Eymet, V., D. Poitou, M. Galtier, M. El-Hafi, G. Terrée, and R. Fournier. 2013. Null-collision meshless Monte-Carlo—Application to the validation of fast radiative transfer solvers embedded in combustion simulators. #emph[Journal of Quantitative Spectroscopy and Radiative Transfer] #emph[129], 145–57.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Farrell, T., M. Patterson, and B. Wilson. 1992. A diffusion theory model of spatially resolved, steady-state diffuse reflectance for the noninvasive determination of tissue optical properties #emph[in vivo]. #emph[Med. Phys.] #emph[19] (4), 879–88.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Galtier, M., S. Blanco, C. Caliot, C. Coustet, J. Dauchet, M. El Hafi, V. Eymet, R. Fournier, J. Gautrais, A. Khuong, B. Piaud, and G. Terrée. 2013. Integral formulation of null-collision Monte Carlo algorithms. #emph[Journal of Quantitative Spectroscopy and Radiative Transfer] #emph[125], 57–68.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Gamboa, L. E., A. Gruson, and D. Nowrouzezahrai. 2020. An efficient transport estimator for complex layered materials. #emph[Computer Graphics Forum] #emph[39] (2), 363–71.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Georgiev, I., J. Křivánek, T. Hachisuka, D. Nowrouzezahrai, and W. Jarosz. 2013. Joint importance sampling of low-order volumetric scattering. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia 2013)] #emph[32] (6), 164:1–14.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ghosh, A., T. Hawkins, P. Peers, S. Frederiksen, and P. Debevec. 2008. Practical modeling and acquisition of layered facial reflectance. #emph[ACM Transactions on Graphics (Proceedings of ACM SIGGRAPH Asia 2008)] #emph[27] (5), 139:1–10.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Gitlina, Y., G. C. Guarnera, D. D. Singh, J. Hansen, A. Lattas, D. Pai, and A. Ghosh. 2020. Practical measurement and reconstruction of spectral skin reflectance. #emph[Computer Graphics Forum] #emph[39] (4), 75–89.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Glassner, A. 1995. #emph[Principles of Digital Image Synthesis]. San Francisco: Morgan Kaufmann.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Guo, J., Y. Chen, B. Hu, L.-Q. Yan, Y. Guo, and Y. Liu. 2019. Fractional Gaussian fields for modeling and rendering of spatially-correlated media. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[38] (4), 45:1–13.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Guo, Y., M. Hašan, and S. Zhao. 2018. Position-free Monte Carlo simulation for arbitrary layered BSDFs. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia)] #emph[37] (6), 279:1–14.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Habel, R., P. H. Christensen, and W. Jarosz. 2013. Photon beam diffusion: A hybrid Monte Carlo method for subsurface scattering. #emph[Computer Graphics Forum (Proceedings of the 2013 Eurographics Symposium on Rendering)] #emph[32] (4), 27–37.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Haber, J., M. Magnor, and H.-P. Seidel. 2005. Physically-based simulation of twilight phenomena. #emph[ACM Transactions on Graphics] #emph[24] (4), 1353–73.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hachisuka, T. 2011b. Robust light transport simulation using progressive density estimation. Ph.D. thesis, University of California, San Diego.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hanrahan, P., and W. Krueger. 1993. Reflection from layered surfaces due to subsurface scattering. #emph[Computer Graphics (SIGGRAPH ’93 Proceedings)], 165–74.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Heitz, E., J. Dupuy, C. Crassin, and C. Dachsbacher. 2015. The SGGX microflake distribution. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2015)] #emph[34] (4), 48:1–11.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Herholz, S., Y. Zhao, O. Elek, D. Nowrouzezahrai, H. P. A. Lensch, and J. Křivánek. 2019. Volume path guiding based on zero-variance random walk theory. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[38] (3), 25:1–19.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hošek, L., and A. Wilkie. 2012. An analytic model for full spectral sky-dome radiance. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2012)] #emph[31] (4), 95:1–9.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hošek, L., and A. Wilkie. 2013. Adding a solar-radiance function to the Hošek–Wilkie skylight model. #emph[IEEE Computer Graphics and Applications] #emph[33] (3), 44–52.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Holzschuch, N. 2015. Accurate computation of single scattering in participating media with refractive boundaries. #emph[Computer Graphics Forum] #emph[34] (6), 48–59.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Igarashi, T., K. Nishino, and S. K. Nayar. 2007. The appearance of human skin: A survey. #emph[Foundations and Trends in Computer Graphics and Vision] #emph[3] (1), 1–95.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Jackson, W. H. 1910. The solution of an integral equation occurring in the theory of radiation. #emph[Bulletin of the American Mathematical Society] #emph[16], 473–75.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Jakob, W. 2013. Light transport on path-space manifolds. Ph.D. thesis, Cornell University.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Jakob, W., A. Arbree, J. T. Moon, K. Bala, and M. Steve. 2010. A radiative transfer framework for rendering materials with anisotropic structure. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2010)] #emph[29] (4), 53:1–13.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Jakob, W., C. Regg, and W. Jarosz. 2011. Progressive expectation-maximization for hierarchical volumetric photon mapping. #emph[Computer Graphics Forum (Proceedings of the 2011 Eurographics Symposium on Rendering)] #emph[30] (4), 1287–97.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Jarabo, A., C. Aliaga, and D. Gutierrez. 2018a. A radiative transfer framework for spatially-correlated materials. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[37] (4).]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Jarosz, W. 2008. Efficient Monte Carlo methods for light transport in scattering media. Ph.D. thesis, UC San Diego.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Jarosz, W., C. Donner, M. Zwicker, and H. W. Jensen. 2008a. Radiance caching for participating media. #emph[ACM Transactions on Graphics] #emph[27] (1), 7:1–11.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Jarosz, W., D. Nowrouzezahrai, I. Sadeghi, and H. W. Jensen. 2011a. A comprehensive theory of volumetric radiance estimation using photon points and beams. #emph[ACM Transactions on Graphics] #emph[30] (1), 5:1–19.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Jarosz, W., D. Nowrouzezahrai, R. Thomas, P.-P. Sloan, and M. Zwicker. 2011b. Progressive photon beams. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia 2011)] #emph[30] (6), 181:1–12.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Jarosz, W., M. Zwicker, and H. W. Jensen. 2008b. The beam radiance estimate for volumetric photon mapping. #emph[Computer Graphics Forum (Proceedings of Eurographics 2008)] #emph[27] (2), 557–66.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Jensen, H. W., and J. Buhler. 2002. A rapid hierarchical rendering technique for translucent materials. #emph[ACM Transactions on Graphics] #emph[21] (3), 576–81.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Jensen, H. W., and P. H. Christensen. 1998. Efficient simulation of light transport in scenes with participating media using photon maps. In #emph[SIGGRAPH ’98 Conference Proceedings], Annual Conference Series, 311–20.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Jensen, H. W., S. R. Marschner, M. Levoy, and P. Hanrahan. 2001b. A practical model for subsurface light transport. In #emph[Proceedings of ACM SIGGRAPH 2001], Computer Graphics Proceedings, Annual Conference Series, 511–18.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Křivánek, J., and E. d’Eon. 2014. A zero-variance-based sampling scheme for Monte Carlo subsurface scattering. #emph[SIGGRAPH 2014 Talks,] 66:1.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kajiya, J. T., and B. P. Von Herzen. 1984. Ray tracing volume densities. In #emph[Computer Graphics (Proceedings of SIGGRAPH ’84)], Volume 18, 165–74.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kalli, H. J., and E. D. Cashwell. 1977. Evaluation of three Monte Carlo estimation schemes for flux at a point. #emph[LA-6865-MS], Los Alamos National Laboratory.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kallweit, S., T. Müller, B. McWilliams, M. Gross, and J. Novák. 2017. Deep scattering: Rendering atmospheric clouds with radiance-predicting neural networks. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia)] #emph[36] (6), 231:1–11.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Khvolson, O. D. 1890. Grundzüge einer matematischen Theorie der inneren Diffusion des Lichtes. #emph[Izv. Peterburg. Academii Nauk] #emph[33], 221–65.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[King, L. V. 1913. On the scattering and absorption of light in gaseous media, with applications to the intensity of sky radiation. #emph[Philosophical Transactions of the Royal Society of London. Series A. Mathematical and Physical Sciences] #emph[212], 375–433.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Klassen, R. V. 1987. Modeling the effect of the atmosphere on light. #emph[ACM Transactions on Graphics] #emph[6] (3), 215–37.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Knaus, C., and M. Zwicker. 2011. Progressive photon mapping: A probabilistic approach. #emph[ACM Transactions on Graphics] #emph[30] (3), 25:1–13.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Koerner, D., J. Novák, P. Kutz, R. Habel, and W. Jarosz. 2016. Subdivision next-event estimation for path-traced subsurface scattering. #emph[Eurographics Symposium on Rendering—Experimental Ideas and Implementations], 91–96.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kulla, C., and M. Fajardo. 2012. Importance sampling techniques for path tracing in participating media. #emph[Computer Graphics Forum (Proceedings of the 2012 Eurographics Symposium on Rendering)] #emph[31] (4), 1519–28.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kutz, P., R. Habel, Y. K. Li, and J. Novák. 2017. Spectral and decomposition tracking for rendering heterogeneous volumes. #emph[ACM Transactions on Graphics] #emph[36] (4), 111:1–16.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Lee, R., and C. O’Sullivan. 2007. Accelerated light propagation through participating media. #emph[Proceedings of the Sixth Eurographics / IEEE VGTC Conference on Volume Graphics], 17–23.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Leonard, L., K. Höhlein, and R. Westermann. 2021. Learning multiple-scattering solutions for sphere-tracing of volumetric subsurface effects. #emph[Computer Graphics Forum (Proceedings of Eurographics)] #emph[40] (2), 165–78.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Lommel, E. 1889. Die Photometrie der diffusen Zurückwerfung. #emph[Annalen der Physik] #emph[36], 473–502.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Loubet, G., and F. Neyret. 2018. A new microflake model with microscopic self-shadowing for accurate volume downsampling. #emph[Computer Graphics Forum] #emph[37] (2), 111–21.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Müller, T., M. Papas, M. Gross, W. Jarosz, and J. Novák. 2016. Efficient rendering of heterogeneous polydisperse granular media. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia)] #emph[35] (6), 168:1–14.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Marco, J., A. Jarabo, W. Jarosz, and D. Gutierrez. 2018. Second-order occlusion-aware volumetric radiance caching. #emph[ACM Transactions on Graphics] #emph[37] (2), 20:1–14.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Max, N. L. 1995. Optical models for direct volume rendering. #emph[IEEE Transactions on Visualization and Computer Graphics] #emph[1] (2), 99–108.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Max, N. L. 1986. Atmospheric illumination and shadows. In #emph[Computer Graphics (Proceedings of SIGGRAPH ’86)], Volume 20, 117–24.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Meng, J., J. Hanika, and C. Dachsbacher. 2016. Improving the Dwivedi sampling scheme. #emph[Computer Graphics Forum] #emph[35] (4), 37–44.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Miller, B., I. Georgiev, and W. Jarosz. 2019. A null-scattering path integral formulation of light transport. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[38] (4), 1–13.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Mishchenko, M. I. 2013. 125 years of radiative transfer: Enduring triumphs and persisting misconceptions. #emph[AIP Conference Proceedings] #emph[1531] (11), 11–18.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Mojzík, M., A. Fichet, and A. Wilkie. 2018. Handling fluorescence in a uni-directional spectral path tracer. #emph[Computer Graphics Forum] #emph[37] (4), 77–94.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Moon, J., B. Walter, and S. Marschner. 2007. Rendering discrete random media using precomputed scattering solutions. #emph[Rendering Techniques 2007: 18th Eurographics Workshop on Rendering], 231–42.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Nishita, T., Y. Miyawaki, and E. Nakamae. 1987. A shading model for atmospheric scattering considering luminous intensity distribution of light sources. In #emph[Computer Graphics (Proceedings of SIGGRAPH ’87)], Volume 21, 303–10.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Novák, J., A. Selle, and W. Jarosz. 2014. Residual ratio tracking for estimating attenuation in participating media. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia 2014)] #emph[33] (6), 179:1–11.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Pauly, M., T. Kollig, and A. Keller. 2000. Metropolis light transport for participating media. In #emph[Rendering Techniques 2000: 11th Eurographics Workshop on Rendering], 11–22.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Pediredla, A., Y. K. Chalmiani, M. G. Scopelliti, M. Chamanzar, S. Narasimhan, and I. Gkioulekas. 2020. Path tracing estimators for refractive radiative transfer. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia)] #emph[39] (6), 241:1–15.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Pegoraro, V., and S. Parker. 2009. An analytical solution to single scattering in homogeneous participating media. #emph[Computer Graphics Forum (Proceedings of Eurographics 2009)] #emph[28] (2), 329–35.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Pegoraro, V., I. Wald, and S. Parker. 2008b. Sequential Monte Carlo adaptation in low-anisotropy participating media. #emph[Computer Graphics Forum (Proceedings of the 2008 Eurographics Symposium on Rendering)] #emph[27] (4), 1097–104.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Pegoraro, V., M. Schott, and P. Slusallek. 2011. A mathematical framework for efficient closed-form single scattering. In #emph[Proceedings of Graphics Interface 2011], 151–58.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Pegoraro, V., M. Schott, and S. G. Parker. 2010. A closed-form solution to single scattering for general phase functions and light distributions. #emph[Computer Graphics Forum (Proceedings of the 2010 Eurographics Symposium on Rendering)] #emph[29] (4), 1365–74.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Pegoraro, V., M. Schott, and S. Parker. 2009. An analytical approach to single scattering for anisotropic media and light distributions. In #emph[Proceedings of Graphics Interface 2009], 71–77.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Pharr, M., and P. M. Hanrahan. 2000. Monte Carlo evaluation of non-linear scattering equations for subsurface reflection. In #emph[Proceedings of ACM SIGGRAPH 2000], Computer Graphics Proceedings, Annual Conference Series, 75–84.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Preetham, A. J., P. S. Shirley, and B. E. Smits. 1999. A practical analytic model for daylight. In #emph[Proceedings of SIGGRAPH ’99], Computer Graphics Proceedings, Annual Conference Series, 91–100.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Preisendorfer, R. W. 1965. #emph[Radiative Transfer on Discrete Spaces]. Oxford: Pergamon Press.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Preisendorfer, R. W. 1976. #emph[Hydrologic Optics]. Honolulu, Hawaii: U.S. Department of Commerce, National Oceanic and Atmospheric Administration.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Rushmeier, H. E. 1988. Realistic image synthesis for scenes with radiatively participating media. Ph.D. thesis, Cornell University.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Rushmeier, H. E., and K. E. Torrance. 1987. The zonal method for calculating light intensities in the presence of a participating medium. In #emph[Computer Graphics (Proceedings of SIGGRAPH ’87)], Volume 21, 293–302.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Schuster, A. 1905. Radiation through a foggy atmosphere. #emph[Astrophysical Journal] #emph[21] (1), 1–22.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Schwarzhaupt, J., H. W. Jensen, and W. Jarosz. 2012. Practical Hessian-based error control for irradiance caching. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia)] #emph[31] (6), 193:1–10.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Schwarzschild, K. 1906. On the equilibrium of the sun’s atmosphere (Nachrichten von der Koniglichen Gesellschaft der Wissenschaften zu Gottigen). #emph[Göttinger Nachrichten] #emph[195], 41–53.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Simon, F., J. Hanika, T. Zirr, and C. Dachsbacher. 2017. Line integration for rendering heterogeneous emissive volumes. #emph[Computer Graphics Forum] #emph[36] (4), 101–10.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Stam, J. 1995. Multiple scattering as a diffusion process. In #emph[Rendering Techniques (Proceedings of the Eurographics Rendering Workshop)], 41–50.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Sun, B., R. Ramamoorthi, S. Narasimhan, and S. Nayar. 2005. A practical analytic single scattering model for real time rendering. #emph[ACM Transactions on Graphics] #emph[24] (3), 1040–49.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Szirmay-Kalos, L., I. Georgiev, M. Magdics, B. Molnár, and D. Légrády. 2017. Unbiased light transport estimators for inhomogeneous participating media. #emph[Computer Graphics Forum] #emph[36] (2), 9–19.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Szirmay-Kalos, L., M. Magdics, and M. Sbert. 2018. Multiple scattering in inhomogeneous participating media using Rao-Blackwellization and control variates. #emph[Computer Graphics Forum] #emph[37] (2), 63–74.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Szirmay-Kalos, L., M. Sbert, and T. Umenhoffer. 2005. Real-time multiple scattering in participating media with illumination networks. #emph[Rendering Techniques 2005: 16th Eurographics Workshop on Rendering], 277–82.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ulam, S., R. D. Richtmyer, and J. von Neumann. 1947. Statistical methods in neutron diffusion. #emph[] Los Alamos Scientific Laboratory Report LAMS-551.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[van de Hulst, H. C. 1980. #emph[Multiple Light Scattering]. New York: Academic Press.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Villemin, R., and C. Hery. 2013. Practical illumination from flames. #emph[Journal of Computer Graphics Techniques (JCGT)] #emph[2] (2), 142–55.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Villeneuve, K., A. Gruson, I. Georgiev, and D. Nowrouzezahrai. 2021. Practical product sampling for single scattering in media. #emph[Proceedings of the Eurographics Symposium on Rendering], 55–60.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Walter, B., S. Zhao, N. Holzschuch, and K. Bala. 2009. Single scattering in refractive media with triangle mesh boundaries. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2009)] #emph[28] (3), 92:1–8.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Weber, P., J. Hanika, and C. Dachsbacher. 2017. Multiple vertex next event estimation for lighting in dense, forward-scattering media. #emph[Computer Graphics Forum] #emph[36] (2), 21–30.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wilkie, A., P. Vevoda, T. Bashford-Rogers, L. Hošek, T. Iser, M. Kolářová, T. Rittig, and J. Křivánek. 2021. A fitted radiance and attenuation model for realistic atmospheres. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[40] (4), 135:1–14.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wrenninge, M., and R. Villemin. 2020. Product importance sampling of the volume rendering equation using virtual density segments. #emph[Pixar Technical Memo \#20-01].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wrenninge, M., C. Kulla, and V. Lundqvist. 2013. Oz: The great and volumetric. In #emph[ACM SIGGRAPH 2013 Talks], 46:1.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wrenninge, M., R. Villemin, and C. Hery. 2017. Path traced subsurface scattering using anisotropic phase functions and non-exponential free flights. #emph[Pixar Technical Memo \#17-07].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Zhang, C., and S. Zhao. 2020. Multi-scale appearance modeling of granular materials with continuously varying grain properties. #emph[Computer Graphics Forum] #emph[39] (4).]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Zhao, S., L. Wu, F. Durand, and R. Ramamoorthi. 2016. Downsampling scattering parameters for rendering anisotropic media. #emph[ACM Transactions on Graphics] #emph[35] (6), 166:1–11.]]

#v(0.25em)

== 习题

+ 将 #raw("VolPathIntegrator::SampleLd()") 方法中的比率追踪替换为 delta 追踪。在确认修改后的方法收敛到正确结果之后，测量性能与 MSE 的差异，以便比较这两种方法在各种体积数据集上的蒙特卡洛效率。你是否发现 delta 追踪在某些情况下更高效？如果是，你能解释原因吗？

+ #emph[残差比率追踪]在稠密介质中计算透射率的效率可以高于比率追踪；它的基本做法是在空间区域中寻找 $sigma_(upright(t))$ 的下界，解析地计算透射率的这部分，然后对剩余变化使用比率追踪（Novák et al. 2014）。在 #raw("pbrt") 中实现这一方法并测量其效果。注意，为此你需要同时修改 #raw("Medium") 的 #raw("RayMajorantSegment") 表示以及 #raw("VolPathIntegrator") 的实现。

+ 当前 #raw("SampleT_maj()") 的实现会为介质迭代器返回的每个 #raw("RayMajorantSegment") 消耗一个新的均匀随机值。它的采样操作也可以改为使用单个均匀随机值来采样总光学厚度，然后沿光线找到累计达到该光学厚度的位置。修改 #raw("SampleT_maj()") 以实现这种方法，并测量渲染性能。与当前实现相比，这种方法是否有优势？

+ 使用当前的 #raw("Medium") 接口无法直接对体积中的发射进行采样。因此，积分器只能在通过介质的随机游走恰好找到发射区域时，才将发射计入。这种方法可能非常低效，尤其是对于局部明亮发射。向 #raw("Medium") 接口添加允许对发射进行采样的方法，并修改 #raw("VolPathIntegrator") 中的直接光照计算以使用这些方法。作为参考，阅读 Villemin 和 Hery（2013）以及 Simon 等人（2017）关于三维发射体积蒙特卡洛采样的论文可能会有所帮助。测量你的方法带来的效率提升。是否存在会降低性能的情况？

+ 虽然根据主项在参与介质中按距离采样比均匀采样有效得多，但它并未考虑沿光线变化的其他因素，例如散射系数和相函数，或来自光源的光照变化。请实现 Wrenninge 和 Villemin（2020）所描述的基于乘积采样的方法：调整主项以考虑被积函数中的多个因素，然后在加权采样点之间随机选择。（你会发现加权蓄水池采样（第 A.2 节）是一种有用的技术，可以避免维护候选样本的存储开销。）测量你的实现的性能，以及它对复杂体积场景图像质量的提升程度。

+ 为 #raw("LayeredBxDF") 中的底面接口添加指定凹凸贴图或法线贴图的功能。（当前实现仅在顶面接口应用凹凸贴图。）渲染图像，展示在顶面接口扰动法线而底面接口保持平滑时的效果差异，以及相反情况下的差异。

+ 研究改进 #raw("LayeredBxDF") 中所用采样模式的效果——例如，用低差异点替换其中使用的均匀随机数。为此你可能需要向 BSDF 求值例程传递更多信息，例如当前像素、像素样本和当前光线深度。测量你的修改减少了多少误差，以及它们对性能的影响。

+ 将 #raw("LayeredBxDF") 泛化，以允许指定任意数量的层，且各层之间具有不同的介质。你可能需要查阅 Gamboa 等人（2020）针对这种情况提出的改进采样技术。验证你的实现与嵌套应用 #raw("LayeredBxDF") 的结果等价，并测量两种方法之间的效率差异。


