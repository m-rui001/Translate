#import "../template.typ": *

#chapter-head(4, [内磁层中的等离子体波], [Plasma Waves in the Inner Magnetosphere])

理解等离子体波的作用——从毫赫兹范围内的超低频（ULF）振荡中的磁流体力学（MHD）波，到频率为几千赫兹的甚低频（VLF）哨声模辐射——对于研究辐射带粒子的源和损失是必要的。为了使本书中这一理论性较强的部分对不熟悉波–粒相互作用的读者也能接受，我们把论述分为三章。在本章中，我们介绍对辐射带动力学最关键的最重要波模。这些波的驱动源在第 5 章讨论，波模作为辐射带粒子源和损失的作用在第 6 章讨论。

等离子体波的基本概念，如色散方程、波矢、折射率、相速度和群速度等，总结在附录 A.2 和 A.3 中。

== 4.1　辐射带的波环境

我们从 ULF 波开始。它们可以直接在空间中被观测到，也可以作为地磁脉动在地面上被观测到。当地空间观测不可用，或者波的频率较低使其难以用快速运动卫星上的仪器识别时，地面观测特别有用。地面磁力仪还可以通过磁力仪台站广泛的经度和纬度覆盖更全局地捕捉 ULF 波。另一方面，并非所有 ULF 波模都能到达地面，即使到达也可能在电离层中发生畸变。

在地磁脉动研究中，ULF 波传统上按不规则（Pi）和连续（Pc）脉动分类，再按观测到的周期进一步分类。表 4.1 总结了磁层物理中最常遇到的脉动周期。

#tbl("4.1", [Pc1–Pc5 以及 Pi1、Pi2 脉动的周期与频率（更多细节见 Jacobs et al. 1964）], {
  set text(size: 8.4pt)
  table(
    columns: (auto, auto, auto, auto, auto, auto, auto, auto),
    align: (left, center, center, center, center, center, center, center),
    stroke: (x: none, y: 0.5pt + luma(150)),
    inset: (x: 4pt, y: 3.5pt),
    table.header(
      [], [Pc1], [Pc2], [Pc3], [Pc4], [Pc5], [Pi1], [Pi2],
    ),
    [周期 (s)], [0.2–5], [5–10], [10–45], [45–150], [150–600], [1–40], [40–50],
    [频率 (Hz)], [5–0.2], [0.2–0.1], [0.1–0.02], [0.02–0.007], [0.007–0.0017], [1–0.025], [0.025–0.007],
  )
})

#fig("4.1", "figures/fig4_1.svg", [对辐射带电子最重要的波模在赤道附近出现区域的示意图。注意不同波模的出现情况随磁层活动以及驱动波的自由能可用性而变化；例如，合唱波和 EMIC 波在所有地方时都可观测到，只是频率低于此处所示区域。更详细的经验图在第 5 章给出。])

在辐射带语境中，最重要的 ULF 波频率位于 Pc1、Pc4 和 Pc5 脉动范围内。Pc4 和 Pc5 波是全球尺度的磁流体力学波（第 4.4 节）。它们在辐射带电子的径向扩散和输运中作用特别重要（第 6 章）。Pc1 范围包括电磁离子回旋（EMIC）波，也称为阿尔芬离子回旋波，其频率低于局地离子回旋频率但高于 Pc4 和 Pc5 波。EMIC 波的色散方程可通过求解冷等离子体色散方程（第 4.3 节）得到，不过确定其增长率和衰减率需要基于 Vlasov 理论的计算。EMIC 波在环电流以及超相对论辐射带电子的损失中起重要作用。

图 4.1 示出了与带电粒子相互作用能够导致辐射带电子加速、输运和损失的最常见波模的赤道区域。EMIC 波主要在下午扇区靠近等离子体层顶及其外侧被观测到。按频率递增顺序的下一个波模是赤道磁声噪声，观测频率从几 Hz 到几百 Hz。磁声噪声在昼侧等离子体层顶内外都有发现。等离子体层嘶声可在整个等离子体层中发现，最高出现率在昼侧，如图 4.1 所示。嘶声辐射的频率延伸到几千 Hz。然而，它们与辐射带电子的相互作用在 100 Hz 以下最有效。图 4.1 中频率最高的波是从约 0.5 kHz 到 10 kHz 的 VLF 哨声模合唱辐射。它们在等离子体层外被观测到，最常见于从黎明扇区到昼侧。

== 4.2　Vlasov 描述中的波

辐射带物理中最重要的波模的基本特征可以从简化的等离子体描述中得到，例如冷等离子体理论（EMIC、哨声模合唱、等离子体层嘶声）或磁流体力学（ULF 波）。然而，这些理论不足以描述波如何被驱动，也不足以描述波如何加速、散射和输运等离子体粒子。要理解辐射带中高能粒子的源和损失机制，需要更详细的处理。因此，我们从 Vlasov 理论的要素开始讨论等离子体波，然后转向冷等离子体和 MHD 描述。

=== 4.2.1　Vlasov 方程的 Landau 解

粒子种类 $alpha$ 的 Vlasov 方程（3.14）
$ (partial f_alpha)/(partial t) + bold(v) dot (partial f_alpha)/(partial bold(r)) + q_alpha/m_alpha (bold(E) + bold(v) times bold(B)) dot (partial f_alpha)/(partial bold(v)) = 0 $
不易求解。必须在电磁场满足麦克斯韦方程组的约束下进行，其源项（$rho, bold(J)$）由分布函数确定，而分布函数又按 Vlasov 方程演化。当寻找解析解时，实际上必须假设背景等离子体和磁场是均匀的。在空间物理中，这在各种边界层处是个问题，那里的波长变得与边界厚度相当。此外，Vlasov 方程中的力项是非线性的，只有在可以线性化的小扰动情况下才能解析求解。这在辐射带中有时是一个严重限制，因为已知那里的波幅会增长到非线性范围，这将在后续章节讨论。

我们首先把等离子体种类 $alpha$ 的分布函数和电磁场写成平衡解（下标 0）与小扰动（下标 1）之和：
$ f_alpha = f_(alpha 0) + f_(alpha 1) , quad bold(E) = bold(E)_0 + bold(E)_1 , quad bold(B) = bold(B)_0 + bold(B)_1 $
并通过只考虑扰动的一阶项来线性化 Vlasov 方程。问题仍然困难。例如，均匀背景磁场中均匀等离子体的一般线性化解直到 20 世纪 50 年代末才由 Bernstein（1958）给出。纳入空间不均匀性会迅速导致需要数值方法的问题。

Lev Landau（1946）求出了无背景场时 Vlasov 方程的解。乍看之下，这在粒子动力学由磁层磁场控制的辐射带语境中似乎无关。然而，Landau 解所描述的波–粒相互作用在磁化等离子体中也很重要，并为能量从等离子体波传递给带电粒子（反之亦然）奠定了基础。

让我们考虑无环境电磁场（$bold(E)_0 = bold(B)_0 = 0$）的均匀等离子体，采用静电近似，其中电场扰动由标量势的梯度给出 $bold(E)_1 = -nabla phi_1$，磁场扰动 $bold(B)_1 = 0$。线性化 Vlasov 方程现在为
#eqn("4.1")[$ (partial f_(alpha 1))/(partial t) + bold(v) dot (partial f_(alpha 1))/(partial bold(r)) - q_alpha/m_alpha (partial phi_1)/(partial bold(r)) dot (partial f_(alpha 0))/(partial bold(v)) = 0 , $]
其中
#eqn("4.2")[$ nabla^2 phi_1 = -1/epsilon_0 sum_alpha n_alpha q_alpha integral f_(alpha 1) dif^3 bold(v) . $]
这里把分布函数归一化为 1 是方便的。由于我们假设等离子体均匀，（4.2）中的常数背景密度 $n_alpha$ 已移到积分之外。

Vlasov 在 20 世纪 30 年代末试图用空间和时间的傅里叶变换求解这些方程。他最终得到积分
$ integral_(-infinity)^infinity (partial f_(alpha 0)\/partial bold(v))/(omega - bold(k) dot bold(v)) dif^3 bold(v) , $
它在积分路径上具有奇性。Vlasov 没有找到处理奇性的方法。

Landau 意识到，由于扰动必须在某个时刻开始，问题应作为初值问题处理，并且时间域中应使用拉普拉斯变换而不是傅里叶变换。在这种方法中，初始扰动原来是随时间消逝的瞬态，而渐近解给出等离子体的固有性质，即频率与波数之间的色散方程。拉普拉斯变换使频率成为复量 $omega = omega_r + i omega_i$，代入平面波表达式 $exp(i(bold(k) dot bold(r) - omega t))$ 后产生一个正比于 $exp(omega_i t)$ 的项，它随时间指数增长（$omega_i > 0$）或衰减（$omega_i < 0$）。

在空间作傅里叶变换、时间作拉普拉斯变换之后，扰动 $f_(alpha 1)$ 和 $phi_1$ 的渐近解给出色散方程
#eqn("4.3")[$ K(omega, bold(k)) = 0 , $]
其中
#eqn("4.4")[$ K(omega, bold(k)) = 1 + 1/epsilon_0 sum_alpha (n_alpha q_alpha^2)/m_alpha 1/k^2 integral (bold(k) dot partial f_(alpha 0)\/partial bold(v))/(omega - bold(k) dot bold(v)) dif^3 bold(v) . $]
$K$ 称为介电函数，因为它描述等离子体的介电行为，即形式上把电场与电位移联系起来 $bold(D) = K epsilon_0 bold(E)$。现在频率是 $omega = i p$，其中 $p$ 是拉普拉斯变换时间域 $exp(-p t)$ 中的坐标。

由于 $K(omega, bold(k))$ 包含频率与波矢之间关系的信息，我们通常不需要反变换回 $(t, bold(r))$ 空间。然而，重要的是知道如何作拉普拉斯反变换，以便正确处理（4.4）中的极点。这是复积分中的一个不平凡练习。其步骤可以在高级等离子体物理教科书中找到（例如 Koskinen 2011）。这里我们略去技术细节。

非磁化均匀等离子体本质上一维的。我们可以通过选取一个坐标轴沿 $bold(k)$ 方向来简化记号，并写出一维分布函数
#eqn("4.5")[$ F_(alpha 0)(u) equiv integral f_(alpha 0)(bold(v)) delta(u - (bold(k) dot bold(v))/|bold(k)|) dif^3 bold(v) , $]
其中 $delta(x)$ 是狄拉克 $delta$ 函数。

对拉普拉斯反变换的仔细分析表明，（4.4）中的积分必须沿一条在复平面上半部分闭合且从极点下方经过的围道计算。该积分路径称为 Landau 围道，记作 $integral_L$，色散方程为
#eqn("4.6")[$ K(omega, bold(k)) equiv 1 - sum_alpha (omega_(p alpha)^2)/(k^2) integral_L (partial F_(alpha 0)\/partial u)/(u - omega\/|bold(k)|) dif u = 0 . $]
积分中的极点导致（4.6）的复解
#eqn("4.7")[$ omega(bold(k)) = omega_r (bold(k)) + i omega_i (bold(k)) . $]
如果 $omega_i < 0$，静电势 $phi_1$ 被阻尼，分布函数是稳定的。如果 $omega_i > 0$，$phi_1$ 增长，对应于不稳定性。

回想这一分析是通过假设小扰动进行的，结果在渐近极限下有效。因此，解在 $|omega_i| << |omega_r|$ 时有效。这样的解称为简正模。较大的 $|omega_i|$ 会导致过阻尼波，或扰动增长到非线性范围。

=== 4.2.2　Langmuir 波的 Landau 阻尼

Landau 积分只对某些特定分布函数才能解析完成。即使麦克斯韦分布也会导致技术上的复杂性。

再次假设 $bold(E)_0 = bold(B)_0 = 0$，考虑一维麦克斯韦分布
#eqn("4.8")[$ F_(alpha 0)(u) = sqrt(m_alpha/(2 pi k_B T_alpha)) exp(-u^2\/v_("th",alpha)^2) , $]
其中热速度 $v_("th",alpha)$ 定义为
#eqn("4.9")[$ v_("th",alpha) = sqrt((2 k_B T_alpha)/m_alpha) . $]
Landau 围道的一个困难（尽管可以处理）是当 $u -> infinity$ 时在复平面中计算
$ integral (partial F_(alpha 0)\/partial u)/(u - omega\/|bold(k)|) dif u prop integral (u F_(alpha 0))/(u - omega\/|bold(k)|) dif u $
的积分路径闭合。其结果通常用等离子体色散函数
#eqn("4.10")[$ Z(zeta) = 1/sqrt(pi) integral_(-infinity)^infinity (exp(-x^2))/(x - zeta) dif x ; quad "Im"(zeta) > 0 $]
及其导数表示。$Z(zeta)$ 与数学中的误差函数有关，实践中必须数值计算。

只考虑电子振荡，类似于冷等离子体振荡的情形（第 3.1.2 节），但现在假设有限温度，色散方程变为
#eqn("4.11")[$ 1 - (omega_(p e)^2)/(k^2 v_("th",e)^2) Z'(omega/(k v_("th",e))) = 0 , $]
其中 $Z'$ 表示等离子体色散函数对其自变量的导数。

对简正模（$|omega_i| << omega_r$），色散方程可以在 $omega = omega_r$ 附近展开为
#eqn("4.12")[$ 1 - sum_alpha (omega_(p alpha)^2)/(k^2) [ integral "P" (partial F_(alpha 0)\/partial u)/(u - omega_r\/|bold(k)|) dif u + i omega_i partial/(partial omega_i) (integral "P" (partial F_(alpha 0)\/partial u)/(u - omega_r\/|bold(k)|) dif u) + pi i (partial F_(alpha 0))/(partial u) |_(u = omega_r\/|bold(k)|) ] = 0 . $]
这里 $"P"$ 表示柯西主值。括号中的第二项来自极点的留数。由于此情形下极点在实轴上，留数乘以 $pi i$ 而不是 $2 pi i$。利用这个表达式，我们可以找到长波长和短波长下色散方程的解。它们分别对应于色散函数 $Z$ 在大自变量和小自变量下的级数展开。在中等波长处，无法避免对 $Z$ 的数值计算。

最基本的简正模是基本等离子体振荡（第 3.1.2 节）的传播变体，称为 Langmuir 波。它可以作为（4.12）的长波长（$omega\/k >> v_"th"$）解找到。在这个极限下，
#eqn("4.13")[$ -"P" integral (partial F_(alpha 0)\/partial u)/(u - omega_r\/|bold(k)|) dif u = integral (partial F_(alpha 0))/(partial u) [ 1/(omega\/|bold(k)|) + u/(omega\/|bold(k)|)^2 + u^2/(omega\/|bold(k)|)^3 + dots.c ] dif u . $]
利用这个展开，只考虑电子动力学，并代入麦克斯韦电子分布函数，我们得到 Langmuir 波的色散方程。频率的实部为
#eqn("4.14")[$ omega_r approx omega_(p e) (1 + 3 k^2 lambda_(D e)^2)^(1\/2) approx omega_(p e) (1 + 3/2 k^2 lambda_(D e)^2) $]
虚部为
#eqn("4.15")[$ omega_i approx - sqrt(pi/8) (omega_(p e))/(|k^3 lambda_(D e)^3|) exp(-1/(2 k^2 lambda_(D e)^2) - 3/2) . $]
麦克斯韦分布的有限温度使驻波冷等离子体振荡变为传播波。此外，频率的负虚部表明波被阻尼。这种现象称为 Landau 阻尼。

Landau 阻尼不限于静电波。正如第 6 章将讨论的，它在电磁波引起投掷角接近 $90°$ 电子的共振散射时也很重要。

=== 4.2.3　Landau 阻尼的物理解释

#fig("4.2", "figures/fig4_2.svg", [在麦克斯韦等离子体中 $partial f\/partial v < 0$，在相速度 $v_"ph"$ 附近被 Langmuir 波加速的粒子多于向波损失能量的粒子。因此波被阻尼，电子群被加热。], width: 62%)

Landau 的解一直受到怀疑，直到 20 世纪 60 年代在实验室实验中被实验验证（Malmberg and Wharton 1964）。问题在于 Vlasov 方程守恒熵，而 Landau 解似乎并非如此。Langmuir 波的电场与电子相互作用，加速那些速度略小于波相速度的电子，减速那些运动稍快的电子。在麦克斯韦分布中 $partial f\/partial v < 0$，意味着在相速度附近较慢的电子比较快的电子多（图 4.2）。形象地说，波迫使相速度附近的粒子沿分布函数的斜坡“滑下”，直到粒子群足够热，把振荡阻尼到可观测水平以下。因此，存在从波到粒子的净能量传递。

尽管 Landau 阻尼看起来像耗散过程，但在 Vlasov 理论中熵守恒，由分布函数和静电势组成的组合系统不能丢失信息。这个表面上的矛盾可以通过仔细考虑阻尼过程中分布函数发生了什么来化解（详细讨论见例如 Krall and Trivelpiece 1973）。在时间渐近极限下，分布函数在傅里叶空间中多出一项：
#eqn("4.16")[$ f_(alpha bold(k)) = hat(f)_(alpha b) exp(-i bold(k) dot bold(v) t) + sum_(omega_bold(k)) hat(f)_(alpha bold(k)) exp(-i omega_bold(k) t) , $]
其中 $omega_bold(k)$ 是色散方程的解，$hat(f)_(alpha b)$ 和 $hat(f)_(alpha bold(k))$ 是与时间无关的振幅。对 $omega_bold(k)$ 求和的项与扰动势 $phi_bold(k)(t)$ 以相同速率阻尼。在（4.16）右边第一项中，下标 $b$ 代表弹道（ballistic）。弹道项是刘维尔定理的结果，根据该定理 Vlasov 方程守恒熵。由于系统是确定性的，每个粒子无论运动到相空间何处都“记得”其初始扰动。

当 $t$ 增大时，弹道项在速度空间中变得越来越振荡，其对 $phi_bold(k)(t)$ 的贡献在 $t -> infinity$ 极限下表现为
#eqn("4.17")[$ k^2 phi_bold(k) = 1/epsilon_0 sum_alpha q_alpha n_alpha integral hat(f)_(alpha b) exp(-i bold(k) dot bold(v) t) dif^3 bold(v) -> 0 . $]
也就是说，在时间渐近极限下，每个粒子种类的弹道项包含初始扰动的信息，但它们对可观测电场没有贡献。

弹道项的存在导致一种可观测的非线性现象，称为 Landau 回波。假设初始扰动发生在时刻 $t_1$，其频谱在波数 $k_1$ 附近很窄。等到扰动已阻尼到可观测极限以下，只剩下叠加在平衡分布上的弹道项。然后在时刻 $t_2$ 在 $k_2$ 附近发射另一个窄带波，并等待它也被阻尼。在由
#eqn("4.18")[$ k_1 (t_3 - t_1) - k_2 (t_3 - t_2) = 0 $]
定义的时刻 $t = t_3$，弹道项中的振荡发生相长干涉。前两个扰动的弹道项的这种拍频产生一个新的可观测涨落，即 Landau 回波。回波也是瞬态的，因为条件（4.18）只在很短的时间内满足，而且 Landau 阻尼也会作用于这个涨落。该效应已在实验室中得到验证，表明 Landau 阻尼在短于碰撞时间的尺度上并不违反熵守恒。

由于稀薄空间等离子体中的碰撞时间尺度往往比感兴趣的等离子体现象的相应时间尺度长得多，Landau 回波的存在表明，即使在小振幅扰动的情况下，微观层面也可能存在波模的非线性混合。这是看待等离子体湍流的一个视角。

=== 4.2.4　磁化等离子体中 Vlasov 方程的求解

磁层等离子体嵌在背景磁场中，我们需要寻找包括背景场 $bold(E)_0 (bold(r), t)$ 和 $bold(B)_0 (bold(r), t)$ 的更一般描述。线性化 Vlasov 方程写为
#eqn("4.19")[$ (partial/(partial t) + bold(v) dot partial/(partial bold(r)) + q_alpha/m_alpha (bold(E)_0 + bold(v) times bold(B)_0) dot partial/(partial bold(v))) f_(alpha 1) = -q_alpha/m_alpha (bold(E)_1 + bold(v) times bold(B)_1) dot (partial f_(alpha 0))/(partial bold(v)) . $]
这可以通过特征线法求解，该方法可描述为“沿未扰动轨道的积分”。定义新变量 $(bold(r)', bold(v)', t')$ 为
#eqn("4.20")[$ (dif bold(r)')/(dif t') = bold(v)' ; quad (dif bold(v)')/(dif t') = q_alpha/m_alpha (bold(E)_0 (bold(r)', t') + bold(v)' times bold(B)_0 (bold(r)', t')) , $]
其中加速度由背景场决定，边界条件为
#eqn("4.21")[$ bold(r)'(t' = t) = bold(r) , quad bold(v)'(t' = t) = bold(v) . $]
考虑 $f_(alpha 1)(bold(r)', bold(v)', t')$，并利用（4.19）计算其总时间导数：
#eqn("4.22")[
$ (dif f_(alpha 1)(bold(r)', bold(v)', t'))/(dif t') &= (partial f_(alpha 1)(bold(r)', bold(v)', t'))/(partial t') \
&+ (dif bold(r)')/(dif t') dot (partial f_(alpha 1)(bold(r)', bold(v)', t'))/(partial bold(r)') \
&+ (dif bold(v)')/(dif t') dot (partial f_(alpha 1)(bold(r)', bold(v)', t'))/(partial bold(v)') \
&= -q_alpha/m_alpha (bold(E)_1 (bold(r)', t') + bold(v)' times bold(B)_1 (bold(r)', t')) dot (partial f_(alpha 0)(bold(r)', bold(v)'))/(partial bold(v)') . $
]
边界条件（4.21）意味着在 $t' = t$ 时 $f_(alpha 1)(bold(r)', bold(v)', t') = f_(alpha 1)(bold(r), bold(v), t)$。因此，（4.22）在 $t' = t$ 时的解就是 Vlasov 方程的解。这个做法的要点在于（4.22）可以通过直接积分计算，因为其左边是全微分。形式解为
#eqn("4.23")[$ f_(alpha 1)(bold(r), bold(v), t) &= -q_alpha/m_alpha integral_(-infinity)^t (bold(E)_1 (bold(r)', t') + bold(v)' times bold(B)_1 (bold(r)', t')) dot (partial f_(alpha 0)(bold(r)', bold(v)'))/(partial bold(v)') dif t' \
&+ f_(alpha 1)(bold(r)'(-infinity), bold(v)'(-infinity), t'(-infinity)) . $]
该步骤可以这样解释：分布函数的扰动 $f_(alpha 1)$ 是通过沿 $(bold(r), bold(v))$ 空间中的路径从 $-infinity$ 到 $t$ 积分 Vlasov 方程得到的，该路径在每个时刻都与带电粒子在背景场 $bold(E)_0$ 和 $bold(B)_0$ 中的轨道重合。当然，这要求积分每一步对背景轨道的偏离都很小。因此，该方法限于线性扰动。

由 $f_(alpha 1)$ 可以计算 $n_(alpha 1)(bold(r), t)$ 和 $bold(V)_(alpha 1)(bold(r), t)$，并把它们代入麦克斯韦方程：
#eqn("4.24")[$ nabla times bold(E)_1 = -(partial bold(B)_1)/(partial t) $]
#eqn("4.25")[$ nabla dot bold(E)_1 = 1/epsilon_0 sum_alpha q_alpha n_(alpha 1) $]
#eqn("4.26")[$ nabla times bold(B)_1 = 1/c^2 (partial bold(E)_1)/(partial t) + mu_0 sum_alpha q_alpha (n_alpha bold(V)_alpha)_1 . $]
这组方程现在可以（原则上）像 Landau 解那样作为初值问题求解。接受 Landau 围道是处理共振积分的正确方式，假设波是平面波 $bold(E)_1 (bold(r), t) = bold(E)_(bold(k) omega) exp(i bold(k) dot bold(r) - i omega t)$，且 $f_(alpha 1)(bold(r)', bold(v)', t -> -infinity) -> 0$，则增长解（$"Im"(omega) > 0$）为
#eqn("4.27")[$ f_(alpha bold(k)) = -q_alpha/m_alpha integral_0^infinity (bold(E)_(bold(k) omega) + bold(v)' times bold(B)_(bold(k) omega)) dot (partial f_(alpha 0)(bold(v)'))/(partial bold(v)') exp[i(bold(k) dot bold(R) - omega tau)] dif tau , $]
其中 $tau = t' - t$，$bold(R) = bold(r)' - bold(r)$。衰减解（$"Im"(omega) < 0$）通过把 $f_(alpha bold(k))$ 解析延拓到下半平面得到。把它代入 $(omega, bold(k))$ 空间的麦克斯韦方程并消去 $bold(B)_(bold(k) omega)$，得到波动方程
#eqn("4.28")[$ bold(K) dot bold(E) = 0 . $]
现在介电函数是介电张量或色散张量 $bold(K)$。即使是在均匀背景磁场中，它也是一个复杂的函数。让我们从无场各向同性情况开始（$bold(E)_0 = bold(B)_0 = 0$ 且 $f_0 = f_0(v^2)$）。定义 $F_(alpha 0)(u) = integral f_(alpha 0) delta(u - bold(k) dot bold(v)\/|bold(k)|) dif^3 bold(v)$，并把波电场在波传播方向的分量记为 $E_k = (bold(k) dot bold(E))\/|bold(k)|$，横向分量记为 $E_perp = (bold(k) times bold(E))\/|bold(k)|$。波动方程变为
#eqn("4.29")[$ mat(delim: "[", K_perp, 0, 0; 0, K_perp, 0; 0, 0, K_k) mat(delim: "[", E_(perp 1); E_(perp 2); E_k) = 0 , $]
其中
#eqn("4.30")[$ K_perp = 1 - (k^2 c^2)/(omega^2) - sum_alpha (omega_(p alpha)^2)/omega integral (F_(alpha 0))/(omega - |bold(k)| u) dif u $]
#eqn("4.31")[$ K_k = 1 + sum_alpha (omega_(p alpha)^2)/omega integral_L (partial F_(alpha 0)\/partial u)/(omega\/|bold(k)| - u) dif u . $]
这些给出

- 静电模：$K_k = 0$（$E_perp = 0$）；
- 电磁模：$K_perp = 0$（$E_k = 0$）。

静电解就是上面熟悉的 Landau 解。电磁模的色散方程为
#eqn("4.32")[$ omega^2 = k^2 c^2 + sum_alpha omega_(p alpha)^2 integral_(-infinity)^infinity (omega F_(alpha 0))/(omega - |bold(k)| u) dif u . $]
当 $omega >> k v_("th",e)$ 时它有传播解，我们得到非磁化冷等离子体中的电磁波：
#eqn("4.33")[$ omega^2 approx k^2 c^2 + omega_(p e)^2 . $]
传播限于高于 $omega_(p e)$ 的频率。

下面加入均匀背景磁场 $bold(B)_0 = B_0 bold(e)_z$，但保持背景电场 $bold(E)_0$ 为零。假设背景粒子分布函数是回旋对称的，但可以是各向异性的 $f_(alpha 0) = f_(alpha 0)(v_perp^2, v_parallel)$。即使在这个非常对称的位形中，推导介电张量也是繁琐的过程。Bernstein（1958）首先给出的冗长计算得到介电张量的形式
#eqn("4.34")[$ bold(K)(omega, bold(k)) &= (1 - sum_alpha (omega_(p alpha)^2)/(omega^2)) bold(I) \
&- sum_alpha sum_(n = -infinity)^infinity (2 pi omega_(p alpha)^2)/(n_(alpha 0) omega^2) times integral_0^infinity integral_(-infinity)^infinity v_perp dif v_perp dif v_parallel \
&quad times ((k_parallel (partial f_(alpha 0))/(partial v_parallel) + (n omega_(c alpha))/v_perp (partial f_(alpha 0))/(partial v_perp)) bold(S)_(n alpha)(v_parallel, v_perp))/(k_parallel v_parallel + n omega_(c alpha) - omega) . $]
$bold(I)$ 是单位张量，张量 $bold(S)_(n alpha)$ 为
#eqn("4.35")[$ bold(S)_(n alpha)(v_parallel, v_perp) = mat(delim: "[",
(n^2 omega_(c alpha)^2)/(k_perp^2) J_n^2, (i n v_perp omega_(c alpha))/(k_perp) J_n J'_n, (n v_parallel omega_(c alpha))/(k_perp) J_n^2;
-(i n v_perp omega_(c alpha))/(k_perp) J_n J'_n, v_perp^2 J'^2_n, -i v_parallel v_perp J_n J'_n;
(n v_parallel omega_(c alpha))/(k_perp) J_n^2, i v_parallel v_perp J_n J'_n, v_parallel^2 J_n^2) . $]
这里 $J_n$ 是自变量为 $k_perp v_perp\/omega_(c alpha)$ 的第一类普通贝塞尔函数，$J'_n = dif J_n \/ dif (k_perp v_perp\/omega_(c alpha))$。

非零 $B_0$ 使等离子体行为各向异性。现在平行方向和垂直方向的温度可以不同，例如对双麦克斯韦分布：
#eqn("4.36")[$ f_(alpha 0) = sqrt((m_alpha)/(2 pi k_B T_(alpha perp))) sqrt((m_alpha)/(2 pi k_B T_(alpha parallel))) exp(-m_alpha/(2 k_B) (v_perp^2/T_(alpha perp) + v_parallel^2/T_(alpha parallel))) . $]
把它代入 $bold(K)$ 的元素后，沿 $v_parallel$ 方向的共振积分可以用等离子体色散函数 $Z$（4.10）表示。

波模是
#eqn("4.37")[$ bold(K) dot bold(E) = 0 $]
的非平凡解。模式结构现在比非磁化等离子体中更复杂：

- 静电模和电磁模之间的区分不再精确；仍存在满足 $bold(E) parallel bold(k)$ 的静电模作为近似，但电磁模也可能有沿 $bold(k)$ 的电场分量。
- 贝塞尔函数引入按 $omega = n omega_(c alpha)$ 对每种粒子种类 $alpha$ 组织的谐波模式结构。
- 各向同性等离子体的 Landau 共振 $omega = bold(k) dot bold(v)$ 被替换为
  #eqn("4.38")[$ omega - n omega_(c alpha) = k_parallel v_parallel . $]

因此只有沿 $bold(B)_0$ 的速度分量与 Landau 阻尼（$n = 0$）相关，并且只对 $k_parallel != 0$ 的波。

#boxhead[平行传播]

让我们首先看平行于背景磁场传播（$k_perp = 0$）的波模解。在最低频率（$omega << omega_(c i)$）下，我们得到平行传播的阿尔芬波
#eqn("4.39")[$ omega_r = (k_parallel v_A)/sqrt(1 + v_A^2\/c^2) , $]
其中 $v_A = B_0\/sqrt(rho_m mu_0)$ 是阿尔芬速度。这是将在第 4.4 节进一步讨论的 MHD 模。注意（4.39）分母中包含一个“冷等离子体修正”$(v_A^2\/c^2)$，这在 MHD 中没有。这是因为 Vlasov 和冷等离子体描述中把位移电流纳入了安培定律，与标准 MHD 不同。当 Vlasov 方程与完整的麦克斯韦方程组一起求解时，解把冷等离子体和 MHD 近似作为极限情况包含在内。

在 Vlasov 理论中阿尔芬波会被阻尼，这在理想 MHD 中没有。低频时阻尼率非常小。当 $omega -> omega_(c i)$ 时，模式接近离子回旋共振（见第 4.3 节冷等离子体波讨论中的图 4.4），阻尼率增大。在此极限下，模式是左旋（L）圆偏振电磁离子回旋（EMIC）波，它不仅被共振离子阻尼，也被具有足够大洛伦兹因子 $gamma$ 和多普勒频移 $k_parallel v_parallel$ 的相对论电子阻尼。这是超相对论辐射带电子的一种重要损失机制（第 6.5.4 节）。

我们在冷等离子体理论（第 4.3 节）中回到右旋（R）和左旋（L）圆偏振电磁模，在那里可以更清晰地描述它们。辐射带中最重要的右旋波模是哨声模。同样需要 Vlasov 理论来描述哨声模波的阻尼和增长，导致辐射带电子的加速和投掷角散射，如第 6 章所讨论。在电子回旋频率附近，哨声模过渡为电磁电子回旋波。

在线性近似中，平行传播的电磁波没有谐波结构。然而，如果振幅增长到非线性范围，波的表示（例如作为傅里叶级数）包含高次谐波。

#boxhead[垂直传播]

对于垂直传播（$k_parallel = 0$），波动方程简化为
#eqn("4.40")[$ mat(delim: "[", K_(x x), K_(x y), 0; K_(y x), K_(y y), 0; 0, 0, K_(z z)) dot mat(delim: "[", E_x; E_y; E_z) = 0 , $]
其中 $z$ 轴沿背景磁场。

假设各向同性背景分布函数，色散方程的一个分量为
#eqn("4.41")[$ K_(z z) = 1 - (k^2 c^2)/(omega^2) - (2 pi)/omega sum_alpha sum_n omega_(p alpha)^2 integral_(-infinity)^infinity dif v_parallel integral_0^infinity (J_n^2 f_(alpha 0) v_perp)/(omega - n omega_(c alpha)) dif v_perp = 0 . $]
这个方程的一个解是所谓的寻常模（O 模），它在冷等离子体近似中也能找到。$K_(z z) = 0$ 还给出了一系列窄带模，略高于回旋频率的谐波：
#eqn("4.42")[$ omega = n omega_(c alpha) (1 + O((omega_(p alpha)^2)/(k^2 c^2) (k r_(L alpha))^(2 n))) , $]
其中 $r_(L alpha)$ 是种类 $alpha$ 的回旋半径，$O$ 表示与其自变量同阶的项，此处相对于 1 很小。这些模是静电回旋波。电子和所有离子种类都有自己的静电回旋模族。

其余垂直传播的模由行列式
#eqn("4.43")[$ mat(delim: "|", K_(x x), K_(x y); -K_(x y), K_(y y)) = 0 $]
找到。这个方程覆盖满足 $|bold(E) dot bold(k)| << |bold(E) times bold(k)|$ 的电磁模。它们称为非寻常模（X 模），在冷等离子体理论中也能找到。

在低于冷等离子体低混杂共振频率 $omega_"LHR"$（由下文式 4.70 定义）的频率下，X 模常称为磁声模。它是 MHD 中垂直传播磁声模（第 4.4 节）从低于离子回旋频率向更高频率的延伸。在有限温度 Vlasov 理论中，X 模在离子回旋频率的倍数 $n omega_(c i)$（$n >= 1$，直到 $omega_"LHR"$）处有准共振，那里波的群速度（A.28）$partial omega\/partial bold(k) -> 0$。这使 X 模波具有可观测的带状结构，其例子示于图 5.14。这些带首先在 Bernstein 的介电张量（4.34）中被识别，因此称为 Bernstein 模。

（4.43）的另一组 Bernstein 模解出现在短波长处。这些模是准静电的（$|bold(E) dot bold(k)| >> |bold(E) times bold(k)|$），电子和所有离子种类都有。严格垂直的模没有 Landau 阻尼。如果模具有有限 $k_parallel$，当 $n != 0$ 时它们经历回旋阻尼。

#boxhead[向任意方向传播]

说明任意波矢方向下波解 $omega = omega(k_parallel, k_perp)$ 的一种方便方法，是把它们表示为三维 $(omega, k_parallel, k_perp)$ 空间中的色散曲面。色散曲面的一个例子在图 4.3 中给出。该曲面是通过对略在等离子体层顶外侧的内磁层等离子体参数求解式（4.37）得到的，使用了最初由 Kjell Rönnmark 编写的数值色散方程求解器 WHAMP（均匀各向异性磁化等离子体中的波）#footnote[WHAMP 可从 GitHub 获取：https://github.com/irfu/whamp。]。图 4.3 说明了当波矢方向从平行旋转向垂直方向时，平行传播的右旋哨声模如何与垂直传播的 X 模连接。色散曲面的更多例子见例如 André（1985）或 Koskinen（2011）。

增长率/阻尼率 $omega_i$ 在色散曲面上从一点到另一点变化，解在曲面的某些区域可能被强烈阻尼。取决于局地等离子体参数和粒子群的特征，可能存在驱动不稳定性的自由能，导致色散方程的增长解。这些将在第 5 章用实际例子讨论。

#fig("4.3", "figures/fig4_3.svg", [包含平行传播右旋哨声模和垂直传播 X 模的色散曲面。纵轴上的频率对局地质子回旋频率归一化，平行和垂直波数对质子回旋半径归一化。（图鸣谢：Yann Pfau-Kempf）], width: 60%)

== 4.3　冷等离子体波

虽然 Vlasov 理论对于处理等离子体波的生长和阻尼是必要的，但辐射带物理中几种最重要的线性波模特性的色散方程实部可以从简单得多的冷等离子体理论导出。

=== 4.3.1　磁化等离子体中冷等离子体波的色散方程

由麦克斯韦方程和欧姆定律 $bold(J) = bold(sigma) dot bold(E)$（其中 $bold(sigma)$ 一般为张量），容易导出波动方程形式
#eqn("4.44")[$ bold(k) times (bold(k) times bold(E)) + (omega^2)/(c^2) bold(K) dot bold(E) = 0 , $]
其中
#eqn("4.45")[$ bold(K) = bold(I) + i/(omega epsilon_0) bold(sigma) $]
是介电张量，$bold(I)$ 是单位张量。$bold(K)$ 是无量纲量，我们可以把它与经典电动力学中熟悉的介电介质的电容率联系起来：
#eqn("4.46")[$ bold(D) = bold(epsilon) dot bold(E) = epsilon_0 bold(K) dot bold(E) . $]
在无背景场（$bold(E)_0 = bold(B)_0 = 0$）的情况下，$bold(K)$ 简化为标量
#eqn("4.47")[$ K = 1 - (omega_(p e)^2)/(omega^2) equiv n^2 , $]
即 $K$ 是附录 A 中定义的折射率 $n$（A.24）的平方。波动方程有我们已经熟悉的解：

- $bold(k) parallel bold(E) => omega^2 = omega_(p e)^2$：纵向驻波等离子体振荡；
- $bold(k) perp bold(E) => omega^2 = k^2 c^2 + omega_(p e)^2$：等离子体中的电磁波。

现在考虑对均匀背景磁场 $bold(B)_0$ 的小扰动 $bold(B)_1$（$B_1 << B_0$）。在冷等离子体近似中，假设种类 $alpha$ 的所有粒子都以宏观流体速度 $bold(V)_alpha (bold(r), t)$ 运动。因此总等离子体电流为
#eqn("4.48")[$ bold(J) = sum_alpha n_alpha q_alpha bold(V)_alpha . $]
假设 $bold(V)_alpha (bold(r), t)$ 作正弦振荡 $prop exp(-i omega t)$，一阶宏观运动方程为
#eqn("4.49")[$ -i omega bold(V)_alpha = q_alpha/m_alpha (bold(E) + bold(V)_alpha times bold(B)_0) . $]
把垂直于 $bold(B)_0$ 的平面视为复平面并使用单位矢量基 ${1\/sqrt(2)(bold(e)_x + i bold(e)_y), 1\/sqrt(2)(bold(e)_x - i bold(e)_y), bold(e)_z}$（其中 $bold(B)_0 parallel bold(e)_z$）是方便的。用整数 $d = {-1, 1, 0}$ 表示此基中的分量，并把等离子体频率和回旋频率表示为
#eqn("4.50")[$ X_alpha = (omega_(p alpha)^2)/(omega^2) , quad Y_alpha = (s_alpha omega_(c alpha))/omega . $]
注意 $omega_(c alpha)$ 是无符号量，电荷符号由 $s_alpha$ 表示。在此基中电流分量为
#eqn("4.51")[$ J_(d,alpha) = i epsilon_0 omega (X_alpha)/(1 - d Y_alpha) E_d $]
介电张量（4.45）是对角的：
#eqn("4.52")[$ bold(K) = mat(delim: "[", 1 - sum_alpha X_alpha/(1 - Y_alpha), 0, 0; 0, 1 - sum_alpha X_alpha/(1 + Y_alpha), 0; 0, 0, 1 - sum_alpha X_alpha) . $]
张量的分量用字母 $R$、$L$ 和 $P$ 表示：
#eqn("4.53")[$ R = 1 - sum_alpha (omega_(p alpha)^2)/(omega^2) omega/(omega + s_alpha omega_(c alpha)) $]
#eqn("4.54")[$ L = 1 - sum_alpha (omega_(p alpha)^2)/(omega^2) omega/(omega - s_alpha omega_(c alpha)) $]
#eqn("4.55")[$ P = 1 - sum_alpha (omega_(p alpha)^2)/(omega^2) . $]
当 $omega = omega_(c e)$ 且 $s_alpha = -1$ 时，分量 $R$ 有奇性。在此频率，波与电子的回旋运动共振。因此 $R$ 对应于右旋圆偏振波。类似地，$L$ 与正离子有共振，对应于左旋圆偏振波。回想与光学不同（光学中手性由接近观察者的波电场旋转方向给出），磁化等离子体中的左旋和右旋对应于导心参考系中带电粒子绕背景磁场的回旋运动方向。如果观察者沿磁场指向方向看，左旋偏振波以与带正电粒子回旋运动相同的方向旋转。如果观察者逆着磁场看，波的旋转看起来是右旋的。

分量 $P$ 对应于冷等离子体近似中的驻波等离子体振荡。如上面 Vlasov 理论的讨论，有限温度使等离子体振荡成为传播的 Langmuir 波。

把 $bold(K)$ 变换回 ${x, y, z}$ 基，得到
#eqn("4.56")[$ bold(K) = mat(delim: "[", S, -i D, 0; i D, S, 0; 0, 0, P) , $]
其中 $S = (R + L)\/2$，$D = (R - L)\/2$。

波动方程可以用波法向量 $bold(n) = c bold(k)\/omega$ 写为
#eqn("4.57")[$ bold(n) times (bold(n) times bold(E)) + bold(K) dot bold(E) = 0 . $]
回想 $bold(B)_0$ 在 $z$ 方向。选择 $x$ 轴使 $bold(n)$ 位于 $x z$ 平面内。$bold(n)$ 与 $bold(B)_0$ 之间的夹角 $theta$ 是波法向角（WNA）。在这些坐标中波动方程为
#eqn("4.58")[$ mat(delim: "[", S - n^2 cos^2 theta, -i D, n^2 cos theta sin theta; i D, S - n^2, 0; n^2 cos theta sin theta, 0, P - n^2 sin^2 theta) mat(delim: "[", E_x; E_y; E_z) = 0 . $]
波动方程的解是色散方程
#eqn("4.59")[$ A n^4 - B n^2 + C = 0 $]
的非平凡根，其中
#eqn("4.60")[$ A = S sin^2 theta + P cos^2 theta , quad B = R L sin^2 theta + P S (1 + cos^2 theta) , quad C = P R L . $]
把色散方程（4.59）解为 $tan^2 theta$ 是方便的：
#eqn("4.61")[$ tan^2 theta = -(P (n^2 - R)(n^2 - L))/((S n^2 - R L)(n^2 - P)) . $]
有了这个方程，讨论波相对于背景磁场向不同方向的传播就很直接。沿磁场方向（$theta = 0$）和垂直于磁场方向（$theta = pi\/2$）传播的模称为主模：

- $theta = 0$：$P = 0, n^2 = R, n^2 = L$；
- $theta = pi\/2$：$n^2 = R L \/ S, n^2 = P$。

这些模有截止
$ n^2 -> 0 (v_p -> infinity, k -> 0, lambda -> infinity) : quad P = 0, R = 0, "or" L = 0 $
和共振
$ n^2 -> infinity (v_p -> 0, k -> infinity, lambda -> 0) : quad tan^2 theta = -P/S quad ("under the condition" P != 0) . $
当波接近有截止的区域（$n^2 -> 0$）时，它不能继续传播而被反射。在共振处，波能量被等离子体吸收。

=== 4.3.2　平行传播（$theta = 0$）

图 4.4 给出平行传播时冷等离子体色散方程的解。

右旋偏振模
#eqn("4.62")[$ n_R^2 = R = 1 - sum_i (omega_(p i)^2)/(omega (omega + omega_(c i))) - (omega_(p e)^2)/(omega (omega - omega_(c e))) $]
的共振频率是 $omega = omega_(c e)$。左旋偏振模
#eqn("4.63")[$ n_L^2 = L = 1 - sum_i (omega_(p i)^2)/(omega (omega - omega_(c i))) - (omega_(p e)^2)/(omega (omega + omega_(c e))) $]
对每种不同质量的离子在 $omega = omega_(c i)$ 处有共振。

在低于各自回旋频率下传播的左右手模的低频分支在辐射带物理中特别重要。在低频极限（$omega -> 0$）下，
$ n^2 -> c^2/v_A^2 $
且 L 模和 R 模合并为以阿尔芬速度 $v_A = omega\/k$ 平行传播的 MHD 波（第 4.4 节）。

随着 $k$ 增大，L 模和 R 模的相速度变得不同。由于线偏振波可以表示为左旋和右旋偏振分量之和，这导致线偏振波偏振的法拉第旋转。

#fig("4.4", "figures/fig4_4.svg", [高等离子体密度近似下的平行传播，这在辐射带中是很好的近似。红线表示 R 模，蓝线表示 L 模。截止位于色散曲线与频率轴相交处（$k = 0$），共振位于 $k -> infinity$ 的极限处], width: 62%)

#boxhead[电磁离子回旋波]

在每种离子的 $omega_(c i)$ 以下平行传播的左旋偏振波是电磁离子回旋（EMIC）波。在内磁层中最重要的离子种类是质子以及单电荷氦离子和氧离子，后两者来自电离层。图 4.5 是昼侧磁层中同时观测到氢和氦离子回旋波的一个例子。

#fig("4.5", "figures/fig4_5.png", [范艾伦探测器 A 于 2014 年 4 月 14 日在正午扇区（MLT $approx 11$，$L approx 5.7$）30 分钟期间的多带 EMIC 波观测。最上方画板显示 $"H"^+$ 和 $"He"^+$ 波段的磁功率谱，画板中红色线标出 $"He"^+$ 回旋频率。中间和下方画板表明波是圆偏振的（椭圆率接近 0）并沿磁场传播（小 WNA）。（引自 Fu et al. 2018，经 COSPAR 许可重印）], width: 86%)

#boxhead[哨声模]

在 $omega_(c i)$ 和 $omega_(c e)$ 之间频率传播的 R 模称为哨声模。如果 $omega_(c i) << omega << omega_(c e)$，色散方程可近似为
#eqn("4.64")[$ k = (omega_(p e))/c sqrt(omega/(omega_(c e))) $]
给出相速度和群速度
#eqn("4.65")[$ v_p = omega/k = c sqrt(omega_(c e)) / omega_(p e) sqrt(omega) $]
#eqn("4.66")[$ v_g = (partial omega)/(partial k) = 2 c sqrt(omega_(c e)) / omega_(p e) sqrt(omega) . $]
有频散的哨声模在第一次世界大战期间首次被识别为在约 10 kHz 频段感应到通信电缆中的下降哨声调。直到 Storey（1953）提出这些波源于闪电放电的宽带电磁辐射，信号的起源才被理解。一部分波能量沿磁场被导管引导作为哨声波传到另一个半球。到达时间取决于频率：
#eqn("4.67")[$ t(omega) = integral (dif s)/(v_g) = integral (omega_(p e)(s))/(2 c sqrt(omega) omega_(c e)(s)) dif s prop 1/sqrt(omega) , $]
这意味着较高频率先于较低音调到达，当作为音频信号重放时产生哨声。这个解释最初没有被立即接受，因为它要求内磁层中的等离子体密度比当时所知的更高。Storey 实际上发现了等离子体层，此后人们利用无线电波传播实验和原位卫星观测对其进行了彻底研究。

大气中某处总是有雷暴，因此在基于地面的 VLF 接收机记录中连续观测到闪电产生的哨声。为避免混淆、有时也包括误解，最好把“哨声”（whistler）一词专用于下降音调的闪电产生信号，而把此频率范围内所有右旋偏振波统称为“哨声模波”。例如，已知会影响辐射带的海军通信发射机的人造 VLF 信号并不会发出哨声，因为它们从一开始就是窄带信号。同样，在辐射带物理中最重要的哨声模合唱（第 5.2 节）和等离子体层嘶声（第 5.3 节）波也不同于闪电产生的哨声。例如，合唱由上升音调组成，反映的是内磁层中的局地非线性物理，而不是长距离传播。

#fig("4.6", "figures/fig4_6.svg", [冷等离子体近似中垂直传播波的示意图。红色曲线是 O 模，与非磁化冷等离子体中的电磁波相同。X 模有三个不同分支，其中最低的分支在辐射带语境中最重要], width: 60%)

=== 4.3.3　垂直传播（$theta = pi\/2$）

垂直传播的寻常和非寻常电磁波已在 Vlasov 理论中引入（第 4.2.4 节）#footnote[这些模称为寻常和非寻常是出于历史原因，尽管它们并没有什么特别寻常或非寻常之处。]。图 4.6 显示它们的色散曲线。

寻常（O）模是折射率为
#eqn("4.68")[$ n_O^2 = P = 1 - (omega_(p i)^2)/(omega^2) - (omega_(p e)^2)/(omega^2) approx 1 - (omega_(p e)^2)/(omega^2) $]
的模。这与各向同性等离子体中电磁波的折射率（4.47）相同。其电场沿背景磁场方向线偏振（$bold(E) parallel bold(B)_0$）。对于严格垂直传播，色散方程不含磁场。该模在 $omega = omega_(p e)$ 处有截止（图 4.6）。

非寻常（X）模是 $n_X^2 = R L \/ S$ 的解。利用 $omega_(c e) >> omega_(c i)$ 的平凡近似，可以找到两个混合共振（图 4.6）。上混合共振为
#eqn("4.69")[$ omega_"UHR"^2 approx omega_(p e)^2 + omega_(c e)^2 $]
而下混合共振，这里对单一离子种类写出，为
#eqn("4.70")[$ omega_"LHR"^2 approx (omega_(c i)^2 + omega_(p i)^2)/(1 + (omega_(p e)^2\/omega_(c e)^2)) approx omega_(c e) omega_(c i) ((omega_(p e)^2 + omega_(c e) omega_(c i))/(omega_(p e)^2 + omega_(p i)^2)) . $]
如果有独立方法确定局地磁场，上混合共振可用于从波观测确定等离子体密度。传播接近下混合共振频率的波很重要，因为它们能与电子和离子都共振。在低密度等离子体（$omega_(p e) << omega_(c e)$）中 $omega_"LHR" -> omega_(c i)$。当 $omega_(p e) > omega_(c e)$ 时（辐射带内靠近赤道的情况），$omega_"LHR" approx sqrt(omega_(c e) omega_(c i))$ 是很好的近似。

在低频极限下
#eqn("4.71")[$ n_X^2 -> 1 + (omega_(p i)^2)/(omega_(c i)^2) = 1 + c^2/v_A^2 . $]
这是 MHD 磁声模的冷等离子体表示。在 MHD（第 4.4 节）中，其色散方程为
#eqn("4.72")[$ (omega^2)/(k^2) = v_s^2 + v_A^2 , $]
其中 $v_s$ 是声速。在冷等离子体中 $v_s$ 被忽略（$-> 0$），而在 MHD 中位移电流被忽略，对应于 $c -> infinity$ 的极限。然而在稀薄空间等离子体中，$v_A$ 可以是 $c$ 的相当大一部分。结合有限 $v_s$ 和冷等离子体解，色散方程为
#eqn("4.73")[$ (omega^2)/(k^2) = (v_s^2 + v_A^2)/(1 + v_A^2\/c^2) . $]
随着 $k_perp$ 增大，磁声/X 模分支接近下混合共振。

=== 4.3.4　任意波法向角下的传播

等离子体波在 $0°$ 到 $90°$ 之间波法向角下的传播取决于局地等离子体参数。在第 5、6 章中，我们将给出观测和数值分析中斜传播哨声模和 X 模波的几个例子。正如第 4.2.4 节末尾所指出的，色散方程在任意 WNA 下传播的解可以表示为三维 $(omega, k_parallel, k_perp)$ 空间中的色散曲面。

图 4.3 是包含平行和斜传播右旋哨声模以及低于低混杂共振频率的垂直传播线偏振磁声/X 模的曲面的例子。虽然哨声模和 X 模在低于低混杂共振频率时都可观测到，但如果测量了足够的波场分量来确定波偏振，就可以区分它们。

== 4.4　磁流体力学波

磁层中远低于离子回旋频率的 ULF Pc4 和 Pc5 波属于磁流体力学波或阿尔芬波族。它们的波长与地球半径相当，因此偶极几何约束了能在内磁层中传播的模。正如第 6 章将讨论的，这些波在内磁层带电粒子的扩散输运中起主要作用。

=== 4.4.1　阿尔芬波的色散方程

我们通过引入均匀环境磁场中阿尔芬波的线性化色散方程来开始讨论。考虑磁场中可压缩、无粘、完全导电的流体，由 MHD 方程描述：
#eqn("4.74")[$ (partial rho_m)/(partial t) + nabla dot (rho_m bold(V)) = 0 $]
#eqn("4.75")[$ rho_m (partial bold(V))/(partial t) + rho_m (bold(V) dot nabla) bold(V) = -nabla P + bold(J) times bold(B) $]
#eqn("4.76")[$ nabla P = v_s^2 nabla rho_m $]
#eqn("4.77")[$ nabla times bold(B) = mu_0 bold(J) $]
#eqn("4.78")[$ nabla times bold(E) = -(partial bold(B))/(partial t) $]
#eqn("4.79")[$ bold(E) + bold(V) times bold(B) = 0 . $]
在式（4.76）中，我们对状态方程取了梯度，并引入了声速
#eqn("4.80")[$ v_s = sqrt(gamma_p P\/rho_m) = sqrt(gamma_p k_B\/m) , $]
其中 $gamma_p$ 是多方指数，$k_B$ 是玻尔兹曼常数。

从这组方程中我们可以消去 $bold(J)$、$bold(E)$ 和 $P$：
#eqn("4.81")[$ (partial rho_m)/(partial t) + nabla dot (rho_m bold(V)) = 0 $]
#eqn("4.82")[$ rho_m (partial bold(V))/(partial t) + rho_m (bold(V) dot nabla) bold(V) = -v_s^2 nabla rho_m + (nabla times bold(B)) times bold(B) / mu_0 $]
#eqn("4.83")[$ nabla times (bold(V) times bold(B)) = (partial bold(B))/(partial t) . $]
假设平衡时密度 $rho_(m 0)$ 是常数，并在等离子体静止系中寻找解，那里 $bold(V) = 0$。进一步令背景磁场 $bold(B)_0$ 均匀。通过考虑变量的小扰动
#eqn("4.84")[$ bold(B)(bold(r), t) = bold(B)_0 + bold(B)_1 (bold(r), t) $]
#eqn("4.85")[$ rho_m (bold(r), t) = rho_(m 0) + rho_(m 1)(bold(r), t) $]
#eqn("4.86")[$ bold(V)(bold(r), t) = bold(V)_1 (bold(r), t) $]
我们通过取一阶项来线性化方程：
#eqn("4.87")[$ (partial rho_(m 1))/(partial t) + rho_(m 0)(nabla dot bold(V)_1) = 0 $]
#eqn("4.88")[$ rho_(m 0) (partial bold(V)_1)/(partial t) + v_s^2 nabla rho_(m 1) + bold(B)_0 times (nabla times bold(B)_1)\/mu_0 = 0 $]
#eqn("4.89")[$ (partial bold(B)_1)/(partial t) - nabla times (bold(V)_1 times bold(B)_0) = 0 . $]
由此我们得到速度扰动 $bold(V)_1$ 的方程：
#eqn("4.90")[$ (partial^2 bold(V)_1)/(partial t^2) - v_s^2 nabla (nabla dot bold(V)_1) + bold(v)_A times {nabla times [nabla times (bold(V)_1 times bold(v)_A)]} = 0 , $]
其中我们引入了作为矢量的阿尔芬速度
#eqn("4.91")[$ bold(v)_A = (bold(B)_0)/sqrt(mu_0 rho_(m 0)) . $]
通过寻找平面波解 $bold(V)_1 (bold(r), t) = bold(V)_1 exp[i(bold(k) dot bold(r) - omega t)]$，我们得到代数方程
#eqn("4.92")[$ -omega^2 bold(V)_1 + v_s^2 (bold(k) dot bold(V)_1) bold(k) - bold(v)_A times {bold(k) times [bold(k) times (bold(V)_1 times bold(v)_A)]} = 0 . $]
经过直接的矢量运算，这导致理想 MHD 波的色散方程：
#eqn("4.93")[$ -omega^2 bold(V)_1 + (v_s^2 + v_A^2)(bold(k) dot bold(V)_1) bold(k) + (bold(k) dot bold(v)_A)[(bold(k) dot bold(v)_A) bold(V)_1 - (bold(v)_A dot bold(V)_1) bold(k) - (bold(k) dot bold(V)_1) bold(v)_A] = 0 . $]

#boxhead[平行传播]

对于 $bold(k) parallel bold(B)_0$，色散方程简化为
#eqn("4.94")[$ (k^2 v_A^2 - omega^2) bold(V)_1 + ((v_s^2)/(v_A^2) - 1) k^2 (bold(V)_1 dot bold(v)_A) bold(v)_A = 0 . $]
这描述了两个不同的波模。$bold(V)_1 parallel bold(B)_0 parallel bold(k)$ 给出声波
#eqn("4.95")[$ omega/k = v_s . $]
第二个解是线偏振横波，$bold(V)_1 perp bold(B)_0 parallel bold(k)$。现在 $bold(V)_1 dot bold(v)_A = 0$，我们得到阿尔芬波
#eqn("4.96")[$ omega/k = v_A . $]
阿尔芬波的磁场为
#eqn("4.97")[$ bold(B)_1 = - (bold(V)_1)/(omega\/k) B_0 . $]
波的磁场和电场垂直于背景场。该模不扰动密度或压力，但对磁场产生剪应力（$nabla dot (bold(B) bold(B))\/mu_0$）。因此，它也称为剪切阿尔芬波。

平行传播的线偏振波可以分解为左旋和右旋圆偏振分量。随着 $k$ 增大，阿尔芬波的圆偏振分量分裂为冷等离子体理论中发现的两个分支：从下方接近离子回旋频率的左旋偏振电磁离子回旋波和右旋偏振哨声模（图 4.4）。物理上，这种分裂是由于通过霍尔效应（3.41）使电子和离子运动解耦。

#boxhead[垂直传播]

垂直传播（$bold(k) perp bold(B)_0$）意味着 $bold(k) dot bold(v)_A = 0$，色散方程（4.93）简化为
#eqn("4.98")[$ bold(V)_1 = (v_s^2 + v_A^2)(bold(k) dot bold(V)_1) bold(k) \/ omega^2 . $]
显然 $bold(k) parallel bold(V)_1$，我们找到了 MHD 近似中的磁声波：
#eqn("4.99")[$ omega/k = sqrt(v_s^2 + v_A^2) . $]
对于平面波，线性化对流方程（4.89）变为
#eqn("4.100")[$ omega bold(B)_1 + bold(k) times (bold(V)_1 times bold(B)_0) = 0 , $]
给出波的磁场
#eqn("4.101")[$ bold(B)_1 = (bold(V)_1)/(omega\/k) B_0 . $]
波磁场沿背景磁场 $bold(B)_0$ 的方向。波电场由理想 MHD 欧姆定律 $bold(E)_1 = -bold(V)_1 times bold(B)_0$ 得到，垂直于 $bold(B)_0$，我们得到与冷等离子体描述中相同的偏振。在 MHD 中，该波称为压缩（或快）阿尔芬（或 MHD）波。

#boxhead[斜角传播]

为了找到任意波法向角下的色散方程，把 $theta$ 代入色散方程的点积中。选择 $z$ 轴平行于 $bold(B)_0$，$x$ 轴使 $bold(k)$ 位于 $x z$ 平面内，色散方程的分量为
#eqn("4.102")[$ V_(1 x) (-omega^2 + k^2 v_A^2 + k^2 v_s^2 sin^2 theta) + V_(1 z) (k^2 v_s^2 sin theta cos theta) = 0 $]
#eqn("4.103")[$ V_(1 y) (-omega^2 + k^2 v_A^2 cos^2 theta) = 0 $]
#eqn("4.104")[$ V_(1 x) (k^2 v_s^2 sin theta cos theta) + V_(1 z) (-omega^2 + k^2 v_s^2 cos^2 theta) = 0 . $]
$y$ 分量给出一支线偏振模，其相速度为
#eqn("4.105")[$ omega/k = v_A cos theta . $]
这是剪切阿尔芬波向斜方向的延伸。它不垂直于磁场传播，因为那里 $omega\/k -> 0$。

其余一对方程的非平凡解通过令 $V_(1 x)$ 和 $V_(1 z)$ 系数的行列式为零得到：
#eqn("4.106")[$ (omega/k)^2 = 1/2 (v_s^2 + v_A^2) plus.minus 1/2 [(v_s^2 + v_A^2)^2 - 4 v_s^2 v_A^2 cos^2 theta]^(1\/2) . $]
这些模是压缩性的。正号给出快 MHD 模的推广。它可以相对于背景磁场向所有方向传播。快模的磁场和密度压缩同相振荡。负号的解是慢 MHD 模。其密度和磁扰动反相振荡。慢模通过 Landau 机制被强烈阻尼，其计算需要动理学方法。

以上讨论假设均匀磁场和各向同性等离子体压力。把 MHD 推广到各向异性等离子体的最简单做法是双绝热理论（Chew et al. 1956），对平行和垂直压力有各自的状态方程。这导致平行于背景磁场方向的软管模和垂直于背景磁场方向的镜模（见例如 Koskinen 2011）。镜模在各向异性等离子体压力（$P_perp > P_parallel$）的内赤道磁层中很有意义。其密度和磁场反相振荡#footnote[这解释了镜模的名称：磁振荡形成局地磁瓶，磁瓶中心密度增大。]，类似于慢模波。注意镜模垂直于背景场传播，而慢模的相速度在 $theta -> 90°$ 时趋于零。在不均匀磁层中观测到的最低频长波长 ULF 振荡可以是慢模或镜模波（例如 Southwood and Hughes 1983；Chen and Hasegawa 1991）。

压缩 MHD 波可以陡化为激波。快模激波在太阳风中无处不在。当障碍物运动快于局地磁声速时它们形成，例如在行星磁层前方，或者当 ICME 相对于背景流足够快时。SIR 也逐渐发展出快前向和快反向激波，尽管大多在地球轨道之外。撞击磁层顶的压缩激波可以在磁层内部激发 ULF 波（第 5.4 节）。

慢模激波被强烈阻尼，因而难以观测。在磁层中，它们被发现与磁重联有关，在那里它们在把离子运动与电子等离子体流解耦以及把入流离子加速到出流速度方面起重要作用。

=== 4.4.2　MHD Pc4–Pc5 ULF 波

周期在 Pc4–Pc5 范围内（45–600 s，或 1.7–22 mHz）的磁层 MHD 波波长为非常长。例如，假设赤道阿尔芬速度为 $300 "km s"^(-1)$，频率 $f = 2 "mHz"$ 的 Pc5 波波长约为 $10 R_E$，与内磁层的大小相当。事实上，约 1 mHz 的频率实际上是内磁层中仍可把振荡描述为波的最低频率。在如此长的波长下，第 4.4.1 节假设的均匀背景磁场 $bold(B)_0$ 不再有效，涨落也不能再视为平面波。完整耦合非线性磁流体方程组必须用数值方法求解。边界条件通常在磁层顶和电离层给出。

准偶极内磁层中的 ULF 波保留了均匀磁场中 MHD 波的模式结构：波矢沿背景磁场的剪切阿尔芬波，以及可以向所有方向传播的快压缩模波。由于内磁层中的阿尔芬速度远大于声速，垂直传播快模（4.106）的相速度可以近似为阿尔芬速度 $v_A = B\/sqrt(mu_0 rho_m)$。

然而，ULF 波的偏振变得更复杂，并取决于背景场几何。在近偶极内磁层磁场中，用局地磁场对齐坐标给出 ULF 波的电场和磁场分量是有用的。文献中使用了若干不同记号。一个有充分依据的约定是使用右手单位矢量集 ${bold(e)_nu, bold(e)_phi, bold(e)_mu}$，其中 $bold(e)_mu$ 沿背景磁力线，$bold(e)_phi$ 沿方位方向（向东），$bold(e)_nu = bold(e)_phi times bold(e)_mu$ 在赤道平面内指向径向外侧。这些方向上的电场和磁场分量常用其他下标表示，例如用 ${r, a, p}$ 表示径向、方位和平行。

MHD 波的波电场 $bold(E)_1$ 总是垂直于背景磁场，因此只能有两个分量 $delta E_nu$ 和 $delta E_phi$。波磁场 $bold(B)_1$ 垂直于 $bold(E)_1$，可以指向所有方向。不同的偏振根据磁场涨落的形态来表征。磁场位于方位方向的波，即 $bold(B)_1 = delta B_phi$，称为环向模，对应于剪切阿尔芬波。相应的波电场必须在径向 $bold(E)_1 = delta E_nu$。而极向模指的是快模，它可以以所有波法向角传播。垂直传播（压缩）模的波磁场为 $bold(B)_1 = delta B_mu$，平行传播模为 $bold(B)_1 = delta B_nu$。相应的波电场在两种情况下都是方位向的 $bold(E)_1 = delta E_phi$。观测到的 ULF 波通常包含不同偏振的混合。

为保持讨论简单，让我们在偶极赤道上考虑不同偏振，那里 $bold(e)_nu$ 是径向单位矢量 $bold(e)_r$，我们可以使用柱坐标。在柱对称几何中，总电场可以展开为柱谐波：
#eqn("4.107")[$ bold(E)(r, phi, t) = bold(E)_0 (r, phi) + sum_(m = 0)^infinity delta E_(r m) sin(m phi plus.minus omega t + xi_(r m)) bold(e)_r + sum_(m = 0)^infinity delta E_(phi m) sin(m phi plus.minus omega t + xi_(phi m)) bold(e)_phi . $]
这里 $bold(E)_0 (r, phi)$ 是与时间无关的对流电场，$m$ 是方位模数，$delta E_(r m)$ 是环向模的振幅，$delta E_(phi m)$ 是极向模的振幅，$xi_(r m)$ 和 $xi_(phi m)$ 表示它们各自的相位滞后。

注意波场常按指数基函数 $exp(i(m phi - omega t))$ 展开。在这种展开中，方位模数 $m$ 是从 $-infinity$ 到 $infinity$ 的整数。由于 $phi$ 向东增加，负 $m$ 对应于向西传播的波相位，正 $m$ 对应于向东传播的波相位。在展开式（4.107）中，相反的传播方向对应于 $plus.minus omega t$ 的两个符号。

文献中的术语各不相同。通常只使用按电场分量划分为环向和极向模，而极向模包括压缩和非压缩偏振。有时平行传播（非压缩）极向模称为极向阿尔芬模，以区别于压缩振荡。此外，由于观测到的振荡通常同时具有环向和极向电场分量以及全部三个磁场分量，环向电场分量 $delta E_nu$ 和压缩磁场分量 $delta B_mu$ 的组合有时被视为另一种压缩模。然而，它是环向和压缩偏振的冗余组合。

图 4.7 显示了 THEMIS-A 卫星观测到的两个同时表现出所有偏振的 Pc5 波例子。在这两个事件中，涨落都发生在太阳风压力增强之后。事件 A 期间航天器位于午夜后扇区（约 03 MLT）、$L approx 10$；事件 B 期间位于昏侧翼（约 18 MLT）、$L approx 9$。两个事件都具有清晰的 ULF 频段涨落，所有三种偏振叠加。两个事件中环向模的振幅都最大。这与 Hudson 等（2004a）的统计结果一致：黎明和黄昏扇区的 Pc5 波优先是环向的。

具有小方位模数 $m$ 的 ULF 波主要呈环向偏振，而大 $m$ 的波主要是极向的。对于极限情况 $m = 0$ 和 $|m| -> infinity$，偶极场位形中的理想 MHD 解分别给出纯环向模和纯极向模。对于有限 $m$，不同偏振耦合，环向和极向波都可以有小 $m$ 和大 $m$。

ULF 波划分为环向、极向和压缩波，还因磁场和密度振荡常常被发现反相（例如 Zhang et al. 2019 及其参考文献）而进一步复杂化，这提示它们可能是慢模波，或者在各向异性压力情况下是镜模波，如第 4.4.1 节所述。在它们之间进行经验区分颇具挑战，因为波传播的方向和速度难以观测。

磁层磁力线连接到电离层，在那里环向阿尔芬波部分反射、部分透过中性大气传播到地面。这使得利用具有适当采样率的地面磁力仪遥感观测磁层 ULF 振荡成为可能。地面测量比单点空间观测提供给定波事件更宽的纬度和经度覆盖。例如，沿经度分开的磁力仪可用于确定方位波数（$m$），前提是它们的距离小于振荡方位波长的一半。然而，波从电离层传播到地面时会被衰减，这掩盖了它们的性质。

#fig("4.7", "figures/fig4_7.png", [磁场对齐坐标中的磁场（蓝色）和电场（红色）分量。数据已带通滤波以匹配观测到的 Pc5 范围 ULF 波频率，事件 A 为 0.9–2.7 mHz，事件 B 为 1.8–2.5 mHz。这里各分量为：$p$ 沿背景磁场方向，$r$ 指向（近乎）径向外侧，$a$ 沿方位向东。（引自 Shen et al. 2015，经美国地球物理联合会许可重印）], width: 86%)

为说明起见，假设电离层是偶极磁通量管两端的完全导电边界。这样的磁通量管是带有导电端板的平行传播波导，在电动力学中称为共振腔。完全导电意味着波电场在端板处为零，因此只有选定的波长满足麦克斯韦方程。如果磁力线从一个半球到另一个半球的长度为 $l$，允许的波长为 $lambda_parallel = 2 l\/n$，其中 $n$ 是整数。因此这些磁力线共振（FLR）的本征频率为
#eqn("4.108")[$ f = (n v_A)/(2 l) . $]
最低频率（$n = 1$）对应于在偶极赤道处有最大振幅的半波，奇次谐波（$n = 3, 5, dots.c$）也是如此。偶次谐波（$n = 2, 4, dots.c$）则在赤道处有极小值。有了磁场和等离子体密度的观测，可以估计本征频率并与观测到的振荡频率联系起来。图 4.7 中环向模径向电分量与方位磁分量之间 $90°$ 的时间滞后表明观测到的环向振荡是驻磁力线共振，正如共振腔中驻电磁波理论所预期的那样。

另一种共振腔可能为昼侧磁层顶与近赤道电离层之间的垂直传播波形成，导致驻腔模振荡（CMO），同样具有边界处为零的电场。当外部在昼侧磁层顶激发的压缩波向内传播时，它们被衰减。腔模在共振 $L$ 壳层处达到峰值，那里频率与环向（剪切）波的磁力线共振匹配，剪切模以压缩模为代价被放大（Kivelson and Southwood 1986）。

== 4.5　波模总结

为了跟踪辐射带中众多波模，本书最重要的波模简要总结在表 4.2 中。

#tbl("4.2", [与辐射带粒子动力学相关的内磁层关键波模、其频率、偏振和主导波法向角], {
  set text(size: 8.4pt)
  table(
    columns: (1.1fr, 1.35fr, 0.9fr, 1.6fr),
    align: (left, left, center, left),
    stroke: (x: none, y: 0.5pt + luma(150)),
    inset: (x: 4pt, y: 4pt),
    table.header(
      [波模], [频率], [偏振], [波法向角],
    ),
    [哨声模合唱], [0.5–10 kHz；下带：$0.1 f_(c e)$–$0.5 f_(c e)$；上带：$0.5 f_(c e)$–$1.0 f_(c e)$], [右旋圆偏振], [赤道附近 $approx 0°$，高纬更倾斜],
    [等离子体层嘶声], [$lt.tilde 100 "Hz"$ #text(size: 7.2pt)[a]], [右旋圆偏振], [赤道附近 $approx 0°$，高纬更倾斜],
    [磁声波], [几 Hz 到几百 Hz], [线偏振 X], [$approx 90°$，局限在赤道附近],
    [EMIC], [0.1–5 Hz；$"H"^+$ 带：$< f_(c "H"^+)$；$"He"^+$ 带：$< f_(c "He"^+)$], [左旋圆偏振], [$"H"^+$ 带：赤道附近 $approx 0°$，高纬更倾斜；$"He"^+$ 带：赤道附近 $approx 30°$，随纬度和 $L$ 增大更倾斜],
    [Pc4 和 Pc5 ULF 波], [1.7–22 mHz], [环向与极向混合], [从场向环向振荡到垂直压缩振荡],
  )
})

#tbl-note[a 较高频的嘶声（100 Hz 到几千 Hz）强度较低，与辐射带动力学的相关性较小。]
