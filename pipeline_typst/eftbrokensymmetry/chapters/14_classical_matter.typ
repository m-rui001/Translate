#import "../template.typ": *
#import "../cetz_figs.typ": *

= 第14章　经典物质中的破缺时空对称性

我在引言（第 1 章）中提到的 Nambu–Goldstone（NG）玻色子的第一个例子是流体动力学声。然而随后对自发对称破缺（SSB）的探索把我们带得远离了这个最初目标。事实上，我几乎完全专注于量子世界。这有充分理由：SSB 的许多概念微妙性根源于用量子希尔伯特态空间上的算符描述量子对称性。随后我们做了大量工作来建立对称性非线性实现与 NG 玻色子有效场论（EFT）的方法。最终我们发现在 SSB 量子系统中 EFT 导数展开的领头阶（LO）是经典场论。在本章中，我们将闭合这个圆环，看所发展的技术如何应用于纯经典系统。

为建立必要直觉，我将从 14.1 节一个原始的弹性固体玩具模型开始。虽然在细节上物理上不充分，但它足以表明经典介质可以具有反映其内部结构的演生对称性。正确识别这类演生对称性是区分具有其他方面相同微观动力学的物质热力学相（如固体与流体）的关键。随后的分析直接了当，遵循从非线性实现到有效作用量的标准工作流。纯时空对称性加上经典物质演生对称性的非线性实现在 14.2 节详述。随后在 14.3 节我将算出不同物质相 EFT 的显式例子。

== 14.1 经典物质的演生对称性

经典物质的特征是可以唯一标记其组成单元并单独追踪其演化。这样做时必须仔细区分两种不同坐标。第一类是真正的时空坐标，与时空中有何种物质无关。第二类是标记介质各个组成单元的坐标。经典力学中这些称为体坐标（参见 [1] 的 8.1 节）或物质坐标（[2] 第 4 章）。它们捕捉介质材料性质的内部变化。用一个例子最能阐明两类坐标的差异。

=== 14.1.1 引论：弹性的弹簧模型

最基本、说明从质点力学过渡到连续场论的机械模型之一是线性弹簧链，如图 14.1 所示。为讨论起见，假设由弹簧连接的质点一般质量不等。同样，弹簧本身可以有不同劲度常数，不过为简单起见我假设静止（无载）长度相等为 $a$。记第 $i$ 个粒子的位置为 $bold(x)_i$，系统拉格朗日量为

#eqn("14.1", $ L = sum_i [1/2 m_i dot(bold(x))_i^2 - 1/2 k_i (x_(i+1) - x_i - a)^2] . $)

该系统的基态对应于静止质点链，最近邻间距相等为 $a$。可选择坐标原点使基态中 $chevron.l x_i chevron.r = i a$。现在希望作连续极限，假设 $a$ 非常小。这要求远离平衡位置的位移 $x_i - i a$ 只在远长于 $a$ 的距离上显著变化。我通过 $i -> X\/a$ 把离散指标 $i$ 替换为连续体坐标 $X$。单个质量 $m_i$ 通过 $m_i -> a rho(X)$ 替换为线质量密度 $rho(X)$，劲度常数 $k_i$ 通过 $k_i -> E(X)\/a$ 替换为局域弹性（杨氏）模量 $E(X)$。把拉格朗日量 (14.1) 视为黎曼和得到连续近似

#eqn("14.2", $ L -> integral dif X [1/2 rho(X) (partial_0 x(X,t))^2 - 1/2 E(X) (partial_X x(X,t) - 1)^2] . $)

这是空间一维的场论，动力学自由度为 $x(X,t)$。只要 $rho(X)$ 与 $E(X)$ 对任意 $X in RR$ 为正（来自它们以 $m_i$ 与 $k_i$ 为起源），基态就是 $chevron.l x(X,t) chevron.r = X$ 外加一个可加常数。这一残余自由来自空间平移的自发破缺。用场 $phi.alt(X,t) equiv x(X,t)-X$ 参数化介质偏离平衡的位移，基态附近涨落由运动方程（EoM）支配，

#eqn("14.3", $ rho(X) partial_0^2 phi.alt(X,t) = partial_X [E(X) partial_X phi.alt(X,t)] . $)

在质量 $m_i$ 与劲度常数 $k_i$ 相等的极限下，函数 $rho(X)$ 与 $E(X)$ 变为常数。EoM (14.3) 随后描述以相速度 $v=sqrt(E\/rho)$ 沿链传播的压缩波。在此极限下，$phi.alt(X,t)$ 的作用量具有一组原始离散模型 (14.1) 中不存在的演生连续对称性。最明显的是“平移”$X -> X + epsilon$ 下的不变性。直接应用诺特定理表明相应积分荷在整体归一化外为

#eqn("14.4", $ P_"pseudo" = -integral dif X rho partial_0 phi.alt(X,t) partial_X phi.alt(X,t) . $)

尽管与平移不变性有启发性的类比，这并不是原始离散链振荡质量携带的动量。后者反而是

#eqn("14.5", $ P = sum_i m_i dot(x)_i -> integral dif X rho(X) partial_0 phi.alt(X,t) . $)

这一谜题的解答是：在均匀经典介质存在时，我们有两种不同坐标，因而有两种不同平移对称性。质量 $m_i$ 相对于实验室惯性参考系的位置由坐标 $x_i$ 给出。相应地，真正的空间平移是移位 $x -> x + epsilon$。在我们将场论写成 (14.2) 的形式时，这像“内部对称性”那样作用。即它变换因变量 $x(X,t)$ 而保持自变量 $X$ 不变。应用诺特定理恢复积分动量 （14.5）。这对任意函数 $rho(X)$ 与 $E(X)$ 选择都守恒。这是因为动量守恒反映底层空间本身的均匀性；它不关心介质性质。相应局域守恒律等价于 (14.3)，后者是质点 $m_i$ 牛顿 EoM 的连续极限。

另一个积分荷 (14.4) 通常称为赝动量。如已强调，它来自 $X -> X + epsilon$ 下的不变性。鉴于 $X$ 是作为物质坐标引入的，$P_"pseudo"$ 守恒应反映介质均匀性。果然，推导 (14.4) 时假设 $rho(X)$ 与 $E(X)$ 为常数是关键。动量与赝动量的区分在历史上导致流体连续介质力学研究中的许多混乱。关于一些相关微妙性的教学阐述见 [3]。

动量与赝动量的比较最好地说明基本时空对称性与物质演生对称性之间鲜明对比。然而场论 (14.2) 除了平移外还具有其他演生对称性。即对常数 $rho(X)$ 与 $E(X)$，其作用量在作用于 $X,t$ 的整个庞加莱群 $I S O(1,1)$ 下不变。这些包括 $X$ 的“平移”，产生赝动量守恒，以及通常时间平移，导致能量守恒。此外理论具有混合 $X$ 与 $t$ 的“推动”下的演生 $S O(1,1)$ 洛伦兹不变性。算出相应守恒律很直接，但我不做，因为不需要。最后，非相对论弹簧链的动力学应在伽利略推动下不变。在相应变换 $x -> x + v t$($v$ 为推动速度）下，拉格朗日量 (14.2) 移动一个总时间导数。与空间平移类似，这是对任意 $rho(X)$ 与 $E(X)$ 选择都存在的真正时空对称性。

结束玩具模型讨论前，简要考察其向更高空间维数 $d$ 的推广。为说明起见，取 $d=2$ 并考虑如图 14.2 的矩形弹簧网络就足够了。粒子 $m_(i,j)$ 的位置现在由二分矢量 $bold(x)_(i,j)$ 给出。假设其余动力学与先前相同，即每个弹簧的势能是其伸长量的二次函数，拉格朗日量变为

#eqn("14.6", $ L = sum_(i,j) [1/2 m_(i,j) dot(bold(x))_(i,j)^2 - 1/2 k_(i,j)^1 (|bold(x)_(i+1,j) - bold(x)_(i,j)| - a)^2 - 1/2 k_(i,j)^2 (|bold(x)_(i,j+1) - bold(x)_(i,j)| - a)^2] . $)

该模型的基态对应于静止、等距放置粒子的矩形网络。可在平面中选笛卡尔坐标使 $chevron.l bold(x)_(i,j) chevron.r = (i a, j a)$。作连续极限时，作替换 $(i,j) -> bold(X)\/a$ 与 $m_(i,j) -> a^2 rho(bold(X))$，其中 $bold(X)$ 是二分矢量体坐标，$rho(bold(X))$ 是局域质量密度。还需要两个弹性模量，$k_(i,j)^1 -> E_1(bold(X))$ 与 $k_(i,j)^2 -> E_2(bold(X))$。用位移矢量 $phi.alt^r(bold(X),t) equiv x^r_1(bold(X),t)-X^r$ 表示，所得连续二维理论的拉格朗日量读作

#eqn("14.7", $ L -> integral dif^2 bold(X) [1/2 rho(bold(X)) (partial_0 bold(phi.alt))^2 - 1/2 E_1(bold(X)) (partial_1 phi.alt^1)^2 - 1/2 E_2(bold(X)) (partial_2 phi.alt^2)^2 + dots.c] . $)

省略号表示 $phi.alt^r$ 的更高阶项；在 $d >= 2$ 维，弹簧网络动力学并不分解为一维简谐振动的叠加。此外模型 (14.7) 即使在简谐近似下也不能正确捕捉弹性固体物理。即对于纯横向振荡，使对每个固定 $r$ 有 $partial phi.alt^r \/ partial X_r = 0$，没有线性回复力，运动是强非简谐的。尽管有这些缺陷，模型 (14.7) 足以阐明演生对称性的命运。

我们总能发现真正时空平移、空间旋转与伽利略推动下的精确不变性，与函数 $rho(bold(X))$ 与 $E_(1,2)(bold(X))$ 选择无关。从模型离散版本 (14.6) 这很清楚。这些对称性反映时空本身的性质，对介质材料结构不敏感。若介质均匀，$rho(bold(X))$ 与 $E_(1,2)(bold(X))$ 为常数，则我们额外有 $bold(X)$ 的连续“内部平移”下的不变性。此对称性保证赝动量守恒，可以预期它出现在真实晶体材料的长距离描述中。然而一般不能预期 $bold(X)$ 的连续“内部旋转”不变性，除非要求 $E_1=E_2$ 并把拉格朗日量 (14.7) 限制到 $phi.alt^r$ 幂展开的最低阶。这提示真实晶体的宏观性质即使在连续极限 $a -> 0$ 也倾向于均匀但各向异性，这与经验观察一致。拉格朗日量对 $bold(X)$ 的依赖随后受连续内部平移不变性与晶体点阵离散点对称群约束。

=== 14.1.2 固体与流体的演生对称性

现在把上述观察综合为描述经典物质的一般设置。本小节大部分讨论受 [2] 第 4 章启发。基本假设是我们处理的是量子关联限于短距离（通常由于热涨落）的热力学态。于是可以识别彼此可区分并能赋予唯一标记的介质组成单元。这一要求把下面发展的 EFT 有效性限制在远长于量子关联与物质离散结构特征尺度的距离。

介质组成单元上的标记 $X^i$ 取值于靶空间 $cal(M)$，通常是实空间中的某区域 $RR^d$。对有限大小的孤立物体，该区域有限。不过这里主要关心充满整个空间的物质性质，此时自然取 $cal(M) tilde.eq RR^d$。在两种情况下，标记 $X^i$ 表示附着在固定介质单元上的随动体坐标。单元轨迹由给出其位置作为时间的函数 $bold(x)(bold(X),t)$ 定义。这是连续介质力学的标准拉格朗日图像，我用它表述玩具模型 (14.2) 与 （14.7）。为突出真正时空对称性，更方便的是反转 $bold(x)^r$ 与 $X^i$ 的关系。介质的时间演化随后由从时空 $cal(M)$ 到 $cal(M)$ 的映射指定，给每个点 $x^mu in cal(M)$ 指定占据该点的组成单元的物质坐标 $X^i(bold(x),t) equiv X^i(bold(x))$。介质组成单元标记的唯一性通过要求对任意固定时刻 $t$，映射 $bold(x)^r -> X^i(bold(x),t)$ 是空间与 $cal(M)$ 之间的微分同胚来保证。此图像的优点是标记 $X^i$ 在任何参考系中取相同值。换言之，函数 $X^i(bold(x))$ 相对于任何时空对称性都是标量场。另一方面，仅作用于 $X^i$ 的演生对称性随后可当作内部对称性处理，即 $cal(M)$ 上的点变换。

场 $X^i(bold(x))$ 的显式实现依赖坐标选择。重要的是，时空中坐标 $x^mu$ 与物质坐标 $X^i$ 可以彼此独立地固定。这一自由的可视化见图 14.3。下面我专门处理平坦时空中的物质。相应地，对相对论系统使用标准闵可夫斯基坐标 $x^mu$，对非相对论系统使用笛卡尔坐标 $bold(x)^r$ 加牛顿时间 $t$。这仍留下任意选择体坐标 $X^i$ 的自由，应把它与作用于 $cal(M)$ 的任何内部对称性区分开。在 14.1.1 节我通过用离散标记 $i,j$ 定义 $bold(X)^r$ 默许固定了这种自由。为避免误解并突出体坐标的标量性质，我现在把记号从 $bold(X)^r$ 改为 $X^i$。

标量场 $X^i(bold(x),t)$ 是我们经典物质连续场论描述的广义坐标。相应广义速度是 $partial_0 X^i(bold(x),t)$。这与介质相对于实验室系的实际局域（欧拉）速度如何相关？回忆 $X^i$ 是随动标记，沿介质单元轨迹不能改变。把轨迹参数化为 $bold(x)(t)$，条件 $dif X^i(bold(x)(t),t)\/dif t=0$ 导致 $partial_0 X^i = -dot(bold(x))^r partial_r X^i$，其中 $dot(bold(x)) equiv dif bold(x)\/dif t$ 是所需局域速度。矩阵 $cal(M)^i_r(bold(x),t) equiv partial_r X^i(bold(x),t)$ 由于映射 $bold(x)^r -> X^i$ 是微分同胚而可逆。于是

#eqn("14.8", $ dot(bold(x))^r = -(cal(M)^(-1))^r_i partial_0 X^i . $)

还有另一种更优雅 albeit 数学上稍高级的方式用 $X^i(bold(x))$ 的导数表示局域介质速度。首先在 $cal(M)$ 上任取函数 $f(bold(X))$ 并定义流

#eqn("14.9", $ J_f^mu equiv (f(bold(X))) / (d!) epsilon^(mu nu_1 dots.c nu_d) epsilon_(i_1 dots.c i_d) partial_(nu_1) X^(i_1) dots.c partial_(nu_d) X^(i_d) . $)

由 Levi-Civita（LC）符号的反对称性，$J_f^mu partial_mu X^i = 0$ 对任意 $i$ 成立。把它展开为 $J_f^0 partial_0 X^i + J_f^r cal(M)^i_r = 0$ 给出 $J_f^r = -J_f^0 (cal(M)^(-1))^r_i partial_0 X^i$。利用 (14.8)，可以把流改写为

#eqn("14.10", $ J_f^mu = (J_f^0, J_f^0 dot(bold(x))) . $)

由 LC 符号反对称性还可得出，对任意函数 $f(bold(X))$ 选择，流 (14.9) 守恒，$partial_mu J_f^mu=0$。因此很自然地识别 $J_f^0 = f(bold(X)) det cal(M)$ 为实验室系观察到的守恒荷密度。流的空间部分 $J_f^r = J_f^0 dot(bold(x))^r$ 随后表示此荷的流动。最后，$f(bold(X))$ 本身是同一荷在随动物质坐标中的密度，因为 $det cal(M)$ 只是时空与物质坐标系之间变换的雅可比。

流 $J_f^mu$ 的起源可追溯到我们经典介质各个组成单元可区分这一事实。事实上，原则上可以给每个单元附着专门的“荷”。所有这类荷按构造都守恒。任意选择函数 $f(bold(X))$ 的自由只是这一观察的连续版本。操作上，存在无穷多守恒律（每个 $f(bold(X))$ 一个）不是问题。即 $J_f^mu$ 不是诺特流，其守恒不要求 EoM。这类恒等守恒流的存在不约束介质局域经典动力学。

上述并不意味流 $J_f^mu$ 必然是连续介质力学拉格朗日图像的、宏观不可观测的赝象。假设我们的介质携带守恒荷。这可以是例如粒子数，或在非相对论极限中它们的质量。通过选择 $f(bold(X))$ 为物质坐标中的荷密度，得到描述该荷宏观流动的流 $J_f^mu$。

数学上，流 (14.9) 来自 $cal(M)$ 上的 $d$-形式 $f(bold(X)) dif X^1 ∧ dots.c ∧ dif X^d$。作为顶维形式，任何这样的 $d$-形式自动闭。当 $d$-形式通过映射 $x^mu -> X^i(bold(x))$ 拉回到时空时，闭性保持。对随后得到的闭时空 $d$-形式取 Hodge 对偶，给出散度为零的流 $J_f^mu$。

建立基本设置后，终于可以讨论各类经典物质的演生对称性。我将聚焦两种最常见的经典物相：晶体固体与流体。由于这在某种程度上只是收集组织先前已作的一些观察，我可以简短些。

*固体*　我们关心晶体固体在远长于微观晶体结构晶格间距的距离上的准平衡动力学。在此区域，可以预期固体内部均匀，因而在连续内部平移群 $RR^d$ 下对称。这些平移在 $cal(M)$ 的“笛卡尔坐标”中取特别简单的形式，即 $X^i -> X^i + epsilon^i$。除可能的准不变贡献外，有效拉格朗日量于是只能通过 $X^i(bold(x))$ 的导数依赖它们。此外对 $X^i(bold(x))$ 的依赖受晶格点对称性约束。这可以按 $X^i$ 幂次逐阶用张量方法施加。这里不详述，参见 [4] 第 10 节。为说明起见，我只处理各向同性固体的特殊情况，它在 $X^i(bold(x))$ 连续旋转下具有完整 $S O(d)$ 对称性。精确完整各向同性对任何晶体材料都不能真正实现。不过一些多晶材料在远长于晶粒典型尺寸的距离上有效各向同性，这得益于晶粒随机取向。

*流体*　固体与流体的关键区别是后者没有抵消剪切应变的弹性回复力。这使宏观流动成为可能，其物理很大程度上受耗散影响。不幸的是，耗散效应在拉格朗日场论中众所周知难以纳入。为使构造的流体 EFT 有意义，需要作一些简化假设。即限制到不涉及熵产生的物理过程。此外只考虑均匀平衡的扰动态，其中物质坐标中的熵密度为常数。这类流体称为正压流体；其热力学态可由单个变量如压强或密度描述。因此我们的 EFT 能捕捉如声传播过程，但不能捕捉例如由初始温度梯度引起的对流传热。

按定义，正压流体的能量与熵（因而任何其他广延性质）的局域密度对应于 $cal(M)$ 上的常数函数 $f$。同时，流体的宏观态完全由实验室系观察到的局域欧拉速度与密度 $J_f^0$ 指定。拉格朗日量也应如此，它直接联系到能量密度与压强等可观测量。因此用标量场 $X^i(bold(x))$ 对流体作的场论描述，应在保持流 (14.9) 的 $cal(M)$ 上任意点变换下不变。这不仅是 $cal(M)$ 上坐标选择自由。它对应于流体组成单元的实际物理重排，不影响其宏观性质。现在 $J_f^0=f det cal(M)$ 要求 $cal(M)$ 上的点变换保持 $det cal(M)$，因而必须有单位雅可比。我们得出结论：正压流体的动力学具有 $cal(M)$ 上保体积微分同胚（VPD）群 $S "Diff"(cal(M))$ 下的演生对称性。这是一个无限维对称群，包含固体的内部平移与旋转作为子群。关于微分同胚群在流体动力学中作用的详细论述见 [5]，流体变分方法的两种互补综述见 [6,7]。

表 14.1 综述了经典物质不同相中的演生对称性与相关子群。$G_"cryst"$ 符号表示晶格的晶体学点群。此外，$S "Diff"_0(RR^d)$ 是 $RR^d$ 中固定原点的 VPD 群。陪集空间 $G_"int"\/H_"int"$ 在所有情况下等价于 $RR^d$。未破缺子群 $H_phi$ 表示均匀静态平衡态的对称性。下标“diag”表示对空间与体坐标作用彼此锁定的对角对称性。最后一列所示取值假设 $G_"s.t."$ 中仅作用于空间坐标的与时间无关变换子群为欧几里得群 $I S O(d)$。$H_phi$ 中的因子 $RR$ 对应于时间平移。

#tabcap("14.1", [不同经典物相中的演生对称性与相关子群])
#booktable(columns: 4,
  [物质], [演生对称性 $G_"int"$], [各向同性群 $H_"int"$], [未破缺子群 $H_phi$],
  [固体], $G_"cryst" ⋉ RR^d$, $G_"cryst"$, $(G_"cryst" ⋉ RR^d)_"diag" times RR$,
  [各向同性固体], $I S O(d)$, $S O(d)$, $[I S O(d)]_"diag" times RR$,
  [流体], $S "Diff"(RR^d)$, $S "Diff"_0(RR^d)$, $[I S O(d)]_"diag" times RR$,
)

== 14.2 演生对称性的非线性实现

我们已花费大量精力仔细识别经典物质的演生对称性。现在努力将得到回报，因为下一步会相当直接。在缺乏对其他对称性敏感的自由度时，经典介质的对称群是 $G tilde.eq G_"s.t." times G_"int"$。这里 $G_"s.t."$ 是适合手头系统的任何时空对称性，如亚里士多德、伽利略或庞加莱。群 $G_"int"$ 收集所有作为内部对称性作用于标量场 $X^i(bold(x))$ 的演生对称性。为方便读者，均匀固体与正压流体的 $G_"int"$ 选择总结在表 14.1 前两列。对称群的乘积结构 $G tilde.eq G_"s.t." times G_"int"$ 已出现在 13.2 节，我们将能大量遵循那里铺好的路。

=== 14.2.1 场变量与未破缺对称性

首先，时空原点的各向同性群是 $H_0 tilde.eq H_"s.t." times G_"int"$，其中 $H_"s.t."$ 收集 $G_"s.t."$ 中固定原点的所有变换（通常为旋转与推动）。我将始终假设 $G_"int"$ 包含一组在 $cal(M) tilde.eq RR^d$ 上传递作用的彼此对易平移。于是各向同性子群 $H_((bold(X)_0,0))$ 对任意参考点 $bold(X)_0^i$ 选择都相同，至多相差 $G_"int"$ 中一个元素的共轭。方便地设 $bold(X)_0^i=0$，于是 $H_((bold(X)_0,0)) tilde.eq H_"s.t." times H_"int"$，其中 $H_"int"$ 由固定 $cal(M)$ 中原点的所有演生对称性组成。固体与流体的具体各向同性子群列在表 14.1 第三列。注意流体情形 $G_"int" tilde.eq S "Diff"(RR^d)$ 与 $H_"int" tilde.eq S "Diff"_0(RR^d)$ 都是无限维。然而由于假设 $G_"int"$ 在 $cal(M)$ 上传递作用，陪集空间 $G_"int"\/H_"int"$ 对任意 $G_"int"$ 选择都等价于 $RR^d$。这再次确认经典物质 EFT 的动力学自由度将始终是 $d$ 个 NG 场 $X^i(bold(x))$。这与不可知论非线性实现（参见 12.3.2 与 13.3.4 节）形成对比，后者应用于流体会提示具有无限多个准 NG 场的 EFT；详见 [8]。

在继续构造有效作用量之前，让我们检验 $G$ 中哪些对称性实际自发破缺。假设关心静态平衡态附近涨落物理，由与时间无关的真空期望值（VEV）刻画，

#eqn("14.11", $ chevron.l X^i(bold(x),t) chevron.r equiv phi^i(bold(x)) . $)

由于 $G$ 的乘积结构，元素 $(g_"s.t.",g_"int") in G$ 如下变换时空与体坐标：$T_g: (X^i,x^mu) arrow.r (X'^i,x'^mu) equiv (F^i(bold(X),g_"int"), X^mu(bold(x),g_"s.t."))$。这里与 $x^mu$ 无关的函数 $F^i$ 实现 $G_"int"$ 在 $cal(M)$ 上的作用，而 $X^i$ 无关的函数 $X^mu$ 实现 $G_"s.t."$ 在时空上的作用。未破缺子群 $H_phi$ 由保持 (14.11) 的变换组成，

#eqn("14.12", $ F^i(phi(bold(x)),h_"int") = phi^i(bold(X)(bold(x),h_"s.t.")), quad (h_"s.t.", h_"int") in H_phi . $)

此条件有 $phi^i$ 作为映射 $cal(M) -> cal(M)$ 在 $H_phi$ 作用下的等变性的几何意义，即 $F ∘ phi = phi ∘ X$。由于 $phi^i(bold(x))$ 是坐标空间与 $cal(M)$ 之间的微分同胚，(14.12) 定义映射 $F^i$ 与 $X^r$ 之间的一一对应。在此意义上，$H_phi$ 是 $G_"s.t." times G_"int"$ 的“对角子群”。它也包括 $G_"s.t."$ 中对 $x^r$ 平凡作用的变换，即时间平移。固体与流体中未破缺子群的综述见表 14.1 最后一列。

=== 14.2.2 构造有效作用量的基本构件

在缺乏其他自由度时，我们处理 $d$ 个标量场 $X^i(bold(x))$。所有这些都是 NG 类型，非线性实现 $cal(M) tilde.eq RR^d$ 上的演生内部平移。把平移生成元记为 $Pi_i$。现在通过参数化 $U(bold(X)) equiv exp(i X^i Pi_i)$，最终固定任意选择 $cal(M) tilde.eq G_"int"\/H_"int" tilde.eq RR^d$ 上坐标的自由。这给出先前提到 $cal(M)$ 上“笛卡尔坐标”的精确定义，其中来自 $G_"int"$ 的平移对 $X^i$ 的作用是平凡移位 $X^i -> X^i + epsilon^i$。根据 (13.24),Maurer–Cartan（MC）形式随后为

#eqn("14.13", $ omega(bold(X), bold(x)) = Pi_i dif X^i + bold(P) dot dif bold(x) , $)

其中 $P_mu$ 生成时空平移。时空余标架平凡，即 $e^(ast mu)=delta_nu^mu dif x^nu$。相应地，无需对框架指标与坐标基指标用不同记号。NG 场的协变导数就是 $nabla_mu X^i = partial_mu X^i$。这使得可以使用与超流体（13.2.2 节）相同的幂次计数，即 $X^i$ 的 $n$ 阶偏导数赋计数次数 $n-1$。EFT 的 LO 因此由每个场 $X^i$ 恰好携带一个导数的拉格朗日量密度定义。

有效作用量的不变性如下保证。首先，整个内部对称性 $G_"int"$ 下的不变性通过使用 MC 形式作为构件并仅施加线性实现各向同性群 $H_"int"$ 来保证。类似地，必须显式施加线性实现时空各向同性群 $H_"s.t."$ 下的不变性。最后，时空平移下的不变性要求拉格朗日量密度不显式依赖时空坐标。

流体情形下，陪集空间 $G_"int"\/H_"int" tilde.eq S "Diff"(RR^d)\/S "Diff"_0(RR^d)$ 不可约化，因此使用 MC 形式变换性质 (13.10) 的推理路线不一定适用。这种情况下可能不得不手动施加整个演生对称群 $G_"int"$ 下的不变性。幸运的是我们先验知道 VPD 如何作用于坐标 $X^i$，因而也知道如何作用于 $cal(M)$ 上的 1-形式 $dif X^i$。这将使能在 14.3.4 节构造流体 EFT。

== 14.3 经典物质的低能有效场论

现在将对几种感兴趣的物理系统施行上述纲领。从许多方面最简单的各向同性相对论固体开始。热身之后，再看唯象上更相关的非相对论固体。最后回到最非平凡的流体情形及其无限维对称群。

=== 14.3.1 相对论固体

考虑具有相对论微观动力学的系统，它稳定到具有各向同性固体对称性的热力学平衡态。完整对称为 $G_"s.t." times G_"int" tilde.eq I S O(d,1) times I S O(d)$，其中第一个因子是时空庞加莱群，第二个是演生内部对称性。每个场一个导数时，满足线性实现洛伦兹对称性 $H_"s.t." tilde.eq S O(d,1)$ 的唯一方式是两两缩并 $partial_mu X^i$ 上的指标。于是 LO 有效拉格朗日量是洛伦兹不变矩阵算符

#eqn("14.14", $ bold(Xi)^(i j) equiv partial_mu X^i partial^mu X^j . $)

的某个函数。还需施加 $H_"int" tilde.eq S O(d)$ 下的不变性。由于 $bold(Xi)^(i j)$ 是对称张量，其 $H_"int"$-不变函数只能是其 $d$ 个实本征值的函数。这些可以用由 $bold(Xi)^(i j)$ 构造的任意 $d$ 个代数独立不变量编码，例如 $bold(Xi)^(i j)$ 前 $d$ 次幂的迹。相对论各向同性固体的 LO 有效作用量因此读作

#eqn("14.15", $ S_"eff"{bold(X)} = integral dif^D x F("tr" bold(Xi)(bold(x)), "tr" bold(Xi)(bold(x))^2, dots.c, "tr" bold(Xi)(bold(x))^d) + dots.c , $)

其中 $F$ 是所列宗量的函数，省略号表示导数展开中更高阶修正。这些包括平均每个 $X^i$ 多于一个导数的算符，以及以尊重 $H_"s.t." times H_"int" tilde.eq S O(d,1) times S O(d)$ 对称性的方式缩并洛伦兹与内部指标的算符。

有了先前建立的所有背景，通往 (14.15) 的路很短。不过还有几个潜在漏洞要补。第一，我默认有效拉格朗日量在所有对称性下严格不变。拉格朗日量是否可能有准不变贡献？这里请读者参见 [10]，它证明相对论各向同性固体的对称性在 $d=2$ 或 3 维空间不允许任何真正准不变拉格朗日量。可以合理假设同样结论对任意 $d >= 2$ 成立。

第二，仍需检验试探平衡 (14.11) 是否是 EFT (14.15) 的稳定态。首先，EFT 的 LO EoM 是

#eqn("14.16", $ partial_mu ( (partial F) / (partial bold(Xi)^(i j)) partial^mu X^j ) = 0 . $)

均匀平衡中，不变量 (14.14) 的 VEV $chevron.l bold(Xi)^(i j) chevron.r = -nabla phi^i dot nabla phi^j$ 应与坐标无关。EoM 于是意味着函数 $phi^i(bold(x))$ 必须调和，$nabla^2 phi^i=0$。把拉普拉斯算符作用于 $chevron.l bold(Xi)^(i j) chevron.r$，依次得到 $(partial_r nabla phi^i) dot (partial^r nabla phi^j)=0$。令其中 $i=j$ 表明 $nabla phi^i$ 的所有偏导数消失。因此 $phi^i(bold(x))$ 是坐标的线性函数，$phi^i(bold(x)) = cal(M)^i_r x^r + c^i$，其中 $cal(M)^i_r$ 为常可逆矩阵，$c^i$ 为常数。常数集 $c^i$ 可通过平移坐标原点移除。最后，假设内部平移生成元 $Pi_i$ 选为 $H_"int" tilde.eq S O(d)$ 标准矢量表示的基。通过奇异值分解并辅以场 $X^i$ 与坐标 $x^r$ 的适当正交旋转，矩阵 $cal(M)^i_r$ 可化为对角且半正定。于是未破缺对角 $S O(d)$ 空间与体坐标旋转下的不变性要求 $cal(M)^i_r ∝ delta_r^i$。最后比例因子可吸收到体坐标 $X^i$ 与生成元 $Pi_i$ 的同时重新标度中。因此不妨说固体的均匀平衡可由

#eqn("14.17", $ chevron.l X^i(bold(x),t) chevron.r = delta_r^i x^r . $)

描述。下面我将默认对非相对论固体与（相对论或非相对论）流体取相同基态。

对有效拉格朗日量参数的进一步约束来自要求态 (14.17) 对小涨落是（亚）稳定的。为此用一组 NG 场 $pi^i(bold(x)) equiv X^i(bold(x)) - delta_r^i x^r$ 参数化 $X^i$ 的涨落。用这些场，有

#eqn("14.18", $ bold(Xi)^(i j) = -delta^(i j) - (delta^(i r) partial_r pi^j + delta^(j r) partial_r pi^i) + partial_mu pi^i partial^mu pi^j . $)

现在把作用量 (14.15) 展开到 $pi^i$ 二阶并计算激发谱是直接了当的代数。欢迎读者做此练习，或查看 [11] 对 $d=3$ 空间维特殊情形的分析。这里不详算，因为下面将在可能更现实的非相对论固体设置中处理同一问题。

=== 14.3.2 非相对论超固体

大多数天然固体材料安全处于非相对论区域。因此在与经典弹性理论 [4] 更直接联系的设置中展示 EFT 形式论的效用似乎更合适。然而为使下面讨论不只是用非相对论记号重述 14.3.1 节，我将添加一个新的物理要素。即已知有些材料在低温进入称为超固体的量子相。在此相中，物质表现出晶体固体有序与超流的结合。后者源于内部自发破缺 $U(1)$ 对称性的存在。找到超固体有效作用量后，通过使超流体 NG 玻色子退耦就能恢复普通固体 EFT。本小节内容深受 [12] 影响。

数学设置紧密遵循 13.3.3 节非相对论超流体的讨论，细节请读者参阅那里。为避免过多交叉引用，我将显式说明设置的主要特征。非相对论超固体的完整对称性由 Bargmann 群加上经典各向同性固体的演生 $I S O(d)$ 对称性给出，即

#eqn("14.19", $ G tilde.eq S O(d) ⋉ {RR^d_K ⋉ [RR^D times U(1)_Q]} times I S O(d) . $)

这里 $S O(d)$ 因子表示空间旋转，$RR^d_K$ 为伽利略推动，$RR^D$ 为时空平移，$U(1)_Q$ 为计数粒子数的内部对称性。对称群没有简单直积结构 $G_"s.t." times G_"int"$。这由于 $U(1)_Q$ 的双重性质，它既是内部对称性又同时中心扩张时空伽利略群。不过稍作修改仍能遵循 14.2 节的哲学。特别地，此情形时空各向同性群为 $H_0 tilde.eq [S O(d) ⋉ RR^d_K] times U(1)_Q times I S O(d)$。

为能应用基本的时空对称性 EFT 框架，需要非线性实现伽利略推动。为此需要伽利略矢量序参量 $A^mu=(A^0,bold(A))$，选择类时参考点 $A_0^mu=(a,bold(0))$，其中 $a!=0$。它伴随另外两个序参量：在 $U(1)_Q$ 下带荷的复标量 $psi$ 与体坐标 $X^i$。取任意 $psi_0 != 0$ 与 $X_0^i=0$ 导致 $H_(((psi_0,A_0,X_0),0)) tilde.eq S O(d) times S O(d)$，其中两个因子分别作用于空间与体坐标。对称性非线性实现的相关陪集空间为 $H_0\/H_(((psi_0,A_0,X_0),0)) tilde.eq RR^d_K times U(1)_Q times RR^d$。最后一个 $RR^d$ 因子相对 13.3.3 节是新的，携带固体自由度。整个陪集空间由 NG 变量 $pi, xi^r$ 与 $X^i$ 通过

#eqn("14.20", $ U(pi,xi,bold(X)) equiv e^(i pi Q) e^(i xi dot bold(K)) exp(i X^i Pi_i) , $)

参数化，其中 $Q$ 是 $U(1)_Q$ 生成元，$K^r$ 是伽利略推动生成元。利用 Bargmann 群对易关系计算 MC 形式，

#eqn("14.21", $ omega(pi,xi,bold(X),bold(x),t) &= Q[dif pi - xi dot dif bold(x) + (1/2) xi^2 dif t] + bold(K) dot dif xi + Pi_i dif X^i \ &quad + H dif t + bold(P) dot (dif bold(x) - xi dif t) . $)

其中第二行定义时空余标架，$e^(ast 0)=dif t$ 与 $e^(ast r)=delta_s^r (dif x^s - xi^s dif t)$。这允许从 MC 形式的 $omega_perp$ 部分提取所有 NG 场的协变导数，

#eqn("14.22", $ nabla_0 pi &= partial_0 pi + xi dot nabla pi - xi^2\/2, quad nabla_r pi = partial_r pi - xi_r, \ nabla_0 xi^r &= (partial_0 + xi dot nabla) xi^r, quad nabla_s xi^r = partial_s xi^r, \ nabla_0 X^i &= (partial_0 + xi dot nabla) X^i, quad nabla_r X^i = partial_r X^i . $)

为记号简单，我已省略区分时空与框架指标的下划线。

准 NG 场 $xi^r(bold(x))$ 是非物理的，可通过施加逆希格斯约束（IHC）$nabla_r pi=0$ 即 $xi(bold(x))=nabla pi(bold(x))$ 消去。这给 $xi^r$ 赋计数次数零。结果 $nabla_mu xi^r$ 次数为一，而 $nabla_mu pi$ 与 $nabla_mu X^i$ 都是零次。构造 LO 有效拉格朗日量的构件于是

#eqn("14.23", $ nabla_0 pi -> partial_0 pi + (nabla pi)^2\/2, quad nabla_0 X^i -> (partial_0 + nabla pi dot nabla) X^i, quad nabla_r X^i -> partial_r X^i . $)

这些自动照顾伽利略推动、$U(1)_Q$ 变换与 $X^i$ 内部平移下的非线性实现对称性。为确保空间旋转下不变性，注意 $nabla_0 pi$ 与 $nabla_0 X^i$ 都是标量，而 $nabla_r X^i$ 在空间 $S O(d)$ 下是矢量。所有空间指标因此必须缩并到

#eqn("14.24", $ tilde(bold(Xi))^(i j) equiv delta^(r s) nabla_r X^i nabla_s X^j = nabla X^i dot nabla X^j . $)

这个对称张量与此前定义矩阵 $cal(M)^i_r(bold(x)) equiv partial_r X^i(bold(x))$ 通过 $tilde(bold(Xi)) = cal(M) cal(M)^T$ 联系。注意不存在额外代数独立的旋转不变算符让 $nabla_r X^i$ 上的空间指标与 LC 符号缩并，因为 $epsilon_(r_1 dots.c r_d) nabla_(r_1) X^(i_1) dots.c nabla_(r_d) X^(i_d) = epsilon_(i_1 dots.c i_d) det cal(M) = epsilon_(i_1 dots.c i_d) sqrt(det tilde(bold(Xi)))$。总之，非相对论超固体的 LO 有效作用量由 [12]

#eqn("14.25", $ S_"eff"{pi,bold(X)} = integral dif^D x F(nabla_0 pi(bold(x)), nabla_0 bold(X)(bold(x)), tilde(bold(Xi))(bold(x))) + dots.c . $)

给出。$nabla_0 X^i$ 与 $tilde(bold(Xi))^(i j)$ 上的指标应以尊重内部 $S O(d)$ 旋转不变性的方式缩并。

同样，我没有显式考虑拉格朗日量准不变贡献的可能性。有 $d+1$ 个这样的项，仅由超流模式 $pi$ 构造；参见 13.3.3 节。然而它们只在导数展开 LO 以外相关。在 $d=2$ 维还存在一个包含固体变量 $X^i$ 的额外准不变拉格朗日量，[10] 找到。它同样只在导数展开更高阶贡献。

=== 14.3.3 非相对论固体

现在看是否能从超固体 EFT (14.25) 恢复经典（各向同性）固体的物理。似乎只需删去 NG 场 $pi(bold(x))$。这当然不妨碍固体对称性在 $X^i$ 上的非线性实现，因为后者完全独立于 $pi$。构件 (14.23) 随后归结为 $partial_0 X^i$ 与 $partial_r X^i$。空间旋转下的不变性再次要求 $partial_r X^i$ 只通过组合 $tilde(bold(Xi))^(i j)$ 进入 LO EFT。然而时间导数 $partial_0 X^i$ 可能有麻烦，因为与 $nabla_0 X^i$ 不同，它在伽利略推动下不变性不同。这实际上有道理：回忆 (14.2) 或 (14.7) 中的非相对论动能项只在伽利略推动下准不变。受类比指导，固体的动能项应为 $(1/2)rho(bold(x),t)[dot(bold(x))(bold(X),t)]^2$。这里 $bold(x)(bold(X),t)$ 是我们在 14.1 节使用的拉格朗日变量，$rho(bold(x),t)$ 是实验室系中固体局域质量密度。

现在 $rho(bold(x)) = rho_0 det cal(M)(bold(x)) = rho_0 sqrt(det tilde(bold(Xi))(bold(x)))}$，其中 $rho_0$ 是固体在体坐标中的质量密度，由于假设固体均匀而为常数。最后利用 (14.8)，经典非相对论各向同性固体的 LO 有效作用量可写为

#eqn("14.26", $ S_"eff"{bold(X)} = integral dif^D x ((rho_0) / 2) sqrt(det tilde(bold(Xi))(bold(x))) [tilde(bold(Xi))(bold(x))^(-1)]^(i j) partial_0 X^i(bold(x)) partial_0 X^j(bold(x)) - integral dif^D x F(tilde(bold(Xi))(bold(x))) + dots.c . $)

函数 $F(tilde(bold(Xi)))$ 定义固体静态弹性形变的自由能。我们对 (14.26) 中动能项的推导基于合理猜测。不过也可以从超固体 EFT (14.25) 中严格伽利略不变算符出发并添加正比于 $pi(bold(x))$ 梯度的表面项恢复。这解释了为什么设 $pi -> 0$ 不会完全破坏伽利略不变性，而只使 (14.26) 准不变。详见 [12]。

现在紧密遵循 [4] 回顾各向同性固体的基本弹性性质。如 14.1.1 节，携带标记 $bold(X)$ 的固体单元偏离平衡位置的位移由 $phi.alt^i(bold(X),t) equiv delta_r^i x^r(bold(X),t) - X^i$ 给出。然而此参数化不适合以标量场 $X^i(bold(x))$ 为动力学变量的 EFT。需要反转 $x^r$ 与 $phi.alt^i$ 的关系，这不能以闭形式做到。幸运的是，只需 $X^i$ 偏离其 VEV 到 $phi.alt^i$ 的一阶，

#eqn("14.27", $ X^i(bold(x)) = delta_r^i x^r - phi.alt^i(bold(x)) + O(phi.alt^2) . $)

到相同阶，矩阵变量 $tilde(bold(Xi))^(i j)$ 读作

#eqn("14.28", $ tilde(bold(Xi))^(i j)(bold(x)) = delta^(i j) - [delta^(i r) partial_r phi.alt^j(bold(x)) + delta^(j r) partial_r phi.alt^i(bold(x))] + O(phi.alt^2) . $)

用简写 $phi.alt^r(bold(x)) equiv delta_r^i phi.alt^i(bold(x))$，固体小形变于是编码在应变张量

#eqn("14.29", $ e_(r s)(bold(x)) equiv 1/2 [partial_r phi.alt^s(bold(x)) + partial_s phi.alt^r(bold(x))] . $)

按定义，$phi.alt^i(bold(x))$ 在未破缺对角 $S O(d)$ 子群下按矢量变换。应变张量因此像二阶对称张量那样行为。

固体小静态弹性形变的能量代价由 $F(tilde(bold(Xi)))$ 按 $tilde(bold(Xi))^(i j)-delta^(i j)$ 或直接按应变张量展开支配。展开不能含线性项，因为那将立即意味着 $chevron.l phi.alt^i(bold(x)) chevron.r=0$ 的平衡态不稳定。小弹性形变物理因此由 $F(tilde(bold(Xi)))$ 中双线性于应变张量的部分支配。未破缺对角旋转下的不变性在最低导数阶允许两个独立二次算符，

#eqn("14.30", $ F = mu "tr" e^2 + lambda/2 ("tr" e)^2 + dots.c . $)

这里 $lambda,mu$ 称为 Lamé 系数，省略号表示 $phi.alt^i$ 或导数更高阶贡献。把 (14.30) 改写为

#eqn("14.31", $ F = mu "tr"(e - ("tr" e)/d bold(1))^2 + K/2 ("tr" e)^2 + dots.c , $)

较方便，其中 $K equiv lambda + 2 mu\/d$。重要的是，存在固体构型使 (14.31) 中两项之一消失而另一非零。$mu$ 项为零当且仅当 $e_(r s)$ 正比于 $delta_(r s)$，即固体均匀膨胀或收缩。这种整体体积变化由 $"tr" e = nabla dot bold(phi.alt)$ 探测，它衡量雅可比 $det cal(M)$ 偏离 1。因此参数 $K$ 通常称为体积模量。另一方面，对不影响固体体积的形状形变，(14.31) 中 $K$ 项消失。这类形变的能量由剪切模量 $mu$ 衡量。由于 (14.31) 中两项可彼此独立地设为零，固体的体稳定性要求

#eqn("14.32", $ K > 0, quad mu > 0 . $)

#subhead[例 14.1]

约束 (14.32) 看起来平凡，但对固体小振荡有非常可观测的后果。为此只需考虑 (14.26) 中双线性于场 $phi.alt^i(bold(x))$ 的部分，

#eqn("14.33", $ L_"eff" = (rho_0) / 2 delta^(r s) partial_0 phi.alt^r partial_0 phi.alt^s - mu "tr" e^2 - lambda/2 ("tr" e)^2 + dots.c . $)

相应 EoM 读作

#eqn("14.34", $ rho_0 partial_0^2 phi.alt^r approx mu nabla^2 phi.alt^r + (lambda + mu) partial_r nabla dot bold(phi.alt) , $)

其中符号 $approx$ 表示线性近似。它有如下类型平面波解

#eqn("14.35", $ phi.alt^r(bold(x),t) = hat(phi.alt)^r e^(-i E t) e^(i bold(p) dot bold(x)) , $)

其中 $hat(phi.alt)^r$ 是振幅。满足 $hat(phi.alt) parallel bold(p)$ 与 $hat(phi.alt) perp bold(p)$ 的解分别表示纵向与横向声。相应相速度为

#eqn("14.36", $ v_L = sqrt((lambda + 2 mu) / rho_0) = sqrt((K + 2 mu (1 - 1\/d)) / rho_0), quad v_T = sqrt(mu / rho_0) . $)

稳定性条件 $K>0$ 意味着纵波与横波速度之间特定层级，

#eqn("14.37", $ (v_L) / (v_T) > sqrt(2 (1 - 1/d)) . $)

若只关注声波谱本身，这一关系将完全不可见。因此在寻找稳定性要求对 EFT 参数施加的约束时，考虑 EFT 整个构型空间至关重要。

=== 14.3.4 理想流体

作为经典物质探索的最后一站，现在回到流体。我将恢复完整庞加莱不变性，部分因为相对论流体在天体物理与粒子物理中常见，部分因为它使分析更简单。

如 14.3.1 节所论证，NG 场 $X^i(bold(x))$ 必然通过组合 $bold(Xi)^(i j) equiv partial_mu X^i partial^mu X^j$ 进入有效拉格朗日量。然而并非所有固体型 (14.15) 作用量都与流体作用量所需的 $G_"int" tilde.eq S "Diff"(RR^d)$ 不变性一致。从固体到流体的过渡可视为前者有效耦合的“微调”。只有一个是代数独立的 $bold(Xi)^(i j)$ 函数符合要求，即 $det bold(Xi) equiv |bold(Xi)|$。因此相对论理想（正压）流体的 LO 有效拉格朗日量读作

#eqn("14.38", $ S_"eff"{bold(X)} = integral dif^D x F(|bold(Xi)(bold(x))|) + dots.c . $)

借助恒等式 $partial |bold(Xi)| \/ partial bold(Xi)^(i j) = |bold(Xi)| (bold(Xi)^(-1))^(j i)$，容易提取相应 LO EoM,

#eqn("14.39", $ partial_mu [F'(|bold(Xi)|) |bold(Xi)| (bold(Xi)^(-1))^(i j) partial^mu X^j] = 0 , $)

其中撇号表示 $F(|bold(Xi)|)$ 对其宗量 $|bold(Xi)|$ 的导数。

原则上可以到此为止，因为我们已经完成构造理想流体 EFT 的目标。然而要阐明 (14.38) 与 (14.39) 的物理内容还需要额外工作。第一步是导出 EFT 的能量–动量（EM）张量。这是标准问题（参见例 4.3），结果为

#eqn("14.40", $ T^(mu nu) = 2 F'(|bold(Xi)|) |bold(Xi)| (bold(Xi)^(-1))^(i j) partial^mu X^i partial^nu X^j - g^(mu nu) F(|bold(Xi)|) . $)

稍作运算，这已告诉我们 EoM (14.39) 等价于能量与动量的局域守恒律。下一步是把对导数 $partial_mu X^i$ 的显式依赖换成流体的局域欧拉速度。为此考虑 $f(bold(X))=1$ 的流 (14.9),

#eqn("14.41", $ J^mu equiv J_1^mu = 1/(d!) epsilon^(mu nu_1 dots.c nu_d) epsilon_(i_1 dots.c i_d) partial_(nu_1) X^(i_1) dots.c partial_(nu_d) X^(i_d) . $)

直接了当的代数可验证 $J^mu J_mu = (-1)^d |bold(Xi)|$。额外符号补偿我们的约定集，其中 $chevron.l bold(Xi)^(i j) chevron.r = -delta^(i j)$ 但 $chevron.l J^mu chevron.r = delta^mu_0$。时空矢量

#eqn("14.42", $ u^mu equiv J^mu / sqrt((-1)^d |bold(Xi)|) . $)

于是归一化为单位矢量，$u^2=1$。此外根据 (14.10)，其空间部分正比于流体局域欧拉速度 $dot(bold(x))$。因此 $u^mu$ 是实验室系观察到的速度时空矢量。

现在考虑对称张量 $G^(mu nu) equiv (bold(Xi)^(-1))^(i j) partial^mu X^i partial^nu X^j + u^mu u^nu$。由于 $partial^mu X^i$ 作为时空矢量与 $J^mu$ 从而与 $u^mu$ 正交，可得 $G^(mu nu) u_nu = u^mu$。同时容易看出 $G^(mu nu) partial_nu X^i = partial^mu X^i$。合起来，$i=1,dots.c,d$ 的 $partial^mu X^i$ 与 $u^mu$ 构成时空上 $D$ 个线性独立矢量的基，因此对任意时空矢量 $A^mu$ 有 $G^(mu nu) A_nu = A^mu = g^(mu nu) A_nu$。这意味着有用恒等式

#eqn("14.43", $ (bold(Xi)^(-1))^(i j) partial_mu X^i partial_nu X^j = g_(mu nu) - u_mu u_nu , $)

它允许把 EM 张量 (14.40) 改写为

#eqn("14.44", $ T^(mu nu) = 2 F'(|bold(Xi)|) |bold(Xi)| (g^(mu nu) - u^mu u^nu) - g^(mu nu) F(|bold(Xi)|) . $)

在局域随流体运动（局域静止系）的惯性参考系中，EM 张量应对角且各向同性，$T^(mu nu)= "diag"(U,P,dots.c,P)$。这里 $U$ 是局域能量密度，$P$ 是流体压强。这可以写成协变形式 $T^(mu nu)=(U+P)u^mu u^nu - P g^(mu nu)$。标量函数 $U$ 与 $P$ 可以用 $T^(mu nu) u_mu u_nu=U$ 与 $T^mu_mu = U - d P$ 从 EM 张量投影出来。于是尚未知的函数 $F(|bold(Xi)|)$ 通过

#eqn("14.45", $ U(|bold(Xi)|) = -F(|bold(Xi)|), quad P(|bold(Xi)|) = F(|bold(Xi)|) - 2 F'(|bold(Xi)|) |bold(Xi)| . $)

与能量和压强联系。

#subhead[例 14.2]

为检验基本物理正确，用 EFT 计算流体声速。为此需要找到有效拉格朗日量中双线性于涨落 $pi^i(bold(x)) equiv X^i(bold(x)) - delta_r^i x^r$ 的部分。我概述主要步骤但跳过直接了当细节。首先，$bold(Xi)^(i j)$ 本身的涨落由 (14.18) 给出，

#eqn("14.46", $ bold(Xi)^(i j) = -delta^(i j) + delta bold(Xi)^(i j), quad delta bold(Xi)^(i j) equiv -(delta^(i r) partial_r pi^j + delta^(j r) partial_r pi^i) + partial_mu pi^i partial^mu pi^j . $)

利用恒等式 $det bold(Xi) = exp "tr" log bold(Xi)$，得到展开

#eqn("14.47", $ (-1)^d |bold(Xi)| = 1 - "tr" delta bold(Xi) + 1/2 [("tr" delta bold(Xi))^2 - "tr"((delta bold(Xi))^2)] + O(delta bold(Xi)^3) . $)

剩下只需把拉格朗日量 $L_"eff"=F(|bold(Xi)|)$ 按 $pi^i$ 泰勒展开。丢弃常数与表面项，得到

#eqn("14.48", $ L_"eff" tilde.eq -(-1)^d F_0' (partial_0 pi)^2 + [(-1)^d F_0' + 2 F_0''] (nabla dot pi)^2 + dots.c , $)

其中 $F_0'$ 与 $F_0''$ 是 $F(|bold(Xi)|)$ 在平衡 $chevron.l |bold(Xi)| chevron.r = (-1)^d$ 处的导数。注意 (14.48) 不含 $pi^i(bold(x))$ 的任何横向梯度。这是预期的，只说明由于流体中缺乏剪切弹性力，横向涨落不通过简谐振荡传播。流体只支持纵向声波，其相速度随后为

#eqn("14.49", $ v_L = sqrt(1 + 2 (-1)^d (F_0'') / (F_0')) . $)

借助 (14.45) 容易看出这等于 $sqrt(P'(|bold(Xi)|) \/ U'(|bold(Xi)|)) = sqrt(dif P \/ dif U)$，正如热力学声所预期。

#subhead[例 14.3]

EFT 的另一个有信息检验是取非相对论极限。为此利用函数 $F(|bold(Xi)|)$ 与能量密度 $U(|bold(Xi)|)$ 之间的关系 (14.45) 把前者分解为

#eqn("14.50", $ F(|bold(Xi)|) = -rho_0 sqrt((-1)^d |bold(Xi)|) - F(sqrt((-1)^d |bold(Xi)|)) . $)

常数 $rho_0$ 是流体在体坐标中的质量密度。在局域静止系中，$rho_0 sqrt((-1)^d |bold(Xi)|) -> rho_0 sqrt(tilde(bold(Xi)))$，其中 $tilde(bold(Xi))^(i j)$ 由 (14.24) 定义，是流体的静止质量密度。这是非相对论极限中预期主导能量的部分。另一方面，$F(sqrt((-1)^d |bold(Xi)|)) -> F(|tilde(bold(Xi))|)$ 变为流体的弹性自由能。其对 $F(|bold(Xi)|)$ 的贡献假设相对于 (14.50) 领头项被光速的两个负幂次抑制。

在实验室系中，写 $bold(Xi)^(i j) = partial_0 X^i partial_0 X^j - tilde(bold(Xi))^(i j)$ 并再次使用恒等式 $det bold(Xi)=exp "tr" log bold(Xi)$。这给出

#eqn("14.51", $ sqrt((-1)^d |bold(Xi)|) = sqrt(|tilde(bold(Xi))|) [1 - (tilde(bold(Xi))^(-1))^(i j) partial_0 X^i partial_0 X^j + dots.c] , $)

其中省略号表示非相对论极限可忽略的高阶修正。反过来，(14.45) 变为

#eqn("14.52", $ U &= rho_0 sqrt(|tilde(bold(Xi))|) - (rho_0)/2 sqrt(|tilde(bold(Xi))|) (tilde(bold(Xi))^(-1))^(i j) partial_0 X^i partial_0 X^j + F(|tilde(bold(Xi))|) + dots.c , \ P &= -F(|tilde(bold(Xi))|) + 2 F'(|tilde(bold(Xi))|) |tilde(bold(Xi))| + dots.c . $)

这有简单解释。$U$ 的三个贡献除符号外分别对应相对论静止能量、非相对论动能与热力学（内）能量，而 $P$ 是非相对论压强。同样展开把作用量 (14.38) 转为

#eqn("14.53", $ S_"eff"{bold(X)} = integral dif^D x [-rho_0 sqrt(|tilde(bold(Xi))(bold(x))|) + (rho_0)/2 sqrt(|tilde(bold(Xi))(bold(x))|) [tilde(bold(Xi))(bold(x))^(-1)]^(i j) partial_0 X^i(bold(x)) partial_0 X^j(bold(x)) - F(|tilde(bold(Xi))(bold(x))|) + dots.c] . $)

这复制了我们先前通过合理猜测得到的非相对论固体 EFT （14.26）。唯一差别是梯度自由能 $F$ 现在只允许依赖于 $sqrt(|tilde(bold(Xi))|)$($rho_0 sqrt(|tilde(bold(Xi))|)$ 项积分后给出常数可丢弃）。非相对论流体 EFT (14.53) 从其相对论祖先 (14.38) 继承靶空间 $cal(M)$ 上 VPD 下的对称性。其对称性的时空部分不同，包括时空平移、空间旋转与伽利略推动。

流体在 VPD 下的对称性 $G_"int" tilde.eq S "Diff"(RR^d)$ 意味着存在无穷多守恒流。事实上，无穷小 VPD 作用可表为 $delta X^i = epsilon V^i(bold(X))$，其中 $epsilon$ 是参数，$V^i(bold(X))$ 是 $cal(M) tilde.eq RR^d$ 上散度为零的任意光滑矢量场，$partial V^i(bold(X)) \/ partial X^i=0$。直接应用诺特定理给出流

#eqn("14.54", $ J_V^mu = F'(|bold(Xi)|) |bold(Xi)| (bold(Xi)^(-1))^(i j) partial^mu X^i V^j(bold(X)) . $)

其在壳守恒也直接由 EoM (14.39) 看出。相应积分荷守恒把所谓的 Kelvin 环量定理推广到相对论流体；详见 [13]。

== 14.4 将南部-戈尔德斯通玻色子耦合到经典物质

结束经典物质 EFT 讨论前，退一步看它与本书其余部分的联系。我们从第 12 章相当一般的时空对称性非线性实现构造开始分析自发破缺时空对称性。然而在随后应用中，我们逐渐增加对对称性与序参量的假设。在本章，我们最终完全丢弃了与量子基态长程序相关的 NG 模式可能存在的考虑。这里可以用很少努力把一些松散末端系起来。细心读者可能注意到了我在很不相同背景中作的两个相关观察。在 13.3.3 节，我指出有可能使具有亚里士多德对称性的 EFT 在推动（伽利略或洛伦兹）下不变。所需只是一个表示 EFT 所在介质速度的辅助变量。另一方面，我们在 14.1.2 节学到该速度自然编码在恒等守恒流 (14.9) 中。沿着这一联系，我现在简要勾勒如何通过把 EFT 耦合到经典介质，使破缺内部对称性的亚里士多德 EFT 成为推动不变的。这种混合系统的一般 EFT 框架似乎尚不存在。为说明起见，把讨论限制在经典介质为流体的系统。构造受 Pavaskar 等 [14] 松散启发。

不再长篇提醒，细节请读者参阅第 8 章破缺内部对称性 EFT 的构造。（执行摘要见 8.1.4 节。）所有这些 EFT 都假设亚里士多德对称性，即时空平移与空间旋转下的对称性。若想用推动扩充此时空对称性，要注意两个细节。第一，一般亚里士多德有效拉格朗日量 (8.33) 中独立出现的时间与空间导数，必须以尊重推动不变性的方式组合。第二，任何在所有时空与内部对称性下不变的算符，都可以乘以 $|bold(Xi)|$（相对论流体）或 $sqrt(|tilde(bold(Xi))|)$（非相对论流体）的任意函数。从现在起，方便地分开两种情况讨论。

假设要使亚里士多德 EFT 在伽利略推动下不变。空间导数无需处理，它们本身已伽利略不变。时间导数可通过与流 (14.41) 缩并来修正。用体坐标 $X^i$ 与介质速度 $dot(bold(x))$ 表示，这相当于把破缺内部对称性的 NG 场 $pi^a$ 的时间导数替换为 $J^mu partial_mu pi^a = det cal(M) (partial_0 pi^a + dot(bold(x)) dot nabla pi^a) equiv det cal(M) (nabla_0 pi^a)$。有效拉格朗日量 (8.33) 两部分导数项的最小修改随后读作

#eqn("14.55", $ L_"eff"^((2,0)) &= -1/2 kappa_(c d)(|bold(Xi)|) omega_c^a(pi) omega_d^b(pi) nabla pi_a dot nabla pi_b \ &quad - 1/2 lambda_(c d)(|bold(Xi)|) omega_c^a(pi) omega_d^b(pi) epsilon^(r s) partial_r pi_a partial_s pi_b , \ L_"eff"^((0,2)) &= 1/2 overline(kappa)_(c d)(|bold(Xi)|) omega_c^a(pi) omega_d^b(pi) nabla_0 pi_a nabla_0 pi_b . $)

来自替换 $partial_0 pi^a -> J^mu partial_mu pi^a$ 的两个 $det cal(M)$ 因子不失一般性吸收到 $overline(kappa)_(a b)(|bold(Xi)|)$ 中。为保持作用于 $pi^a$ 的内部对称性，耦合函数 $kappa_(a b)(|bold(Xi)|)$、$overline(kappa)_(a b)(|bold(Xi)|)$ 与 $lambda_(a b)(|bold(Xi)|)$ 必须对所有 $X^i(bold(x))$ 取值满足约束 (8.34) 与 （8.35）。耦合函数对 $|bold(Xi)|$ 的确切依赖可通过测量有效耦合 $kappa_(a b)$、$overline(kappa)_(a b)$、$lambda_(a b)$ 作为底层介质密度的函数来固定。

EFT (8.33) “伽利略化”中唯一非平凡的一点在于拉格朗日量具有单个时间导数的部分 $L_"eff"^((0,1))$。若它也严格在内部对称性下不变，可提升为

#eqn("14.56", $ L_"eff"^((0,1)) = -sigma_b(|bold(Xi)|) omega_a^b(pi) nabla_0 pi^a , $)

其中 $sigma_b(|bold(Xi)|)$ 受条件 $f_(alpha a)^b sigma_b(|bold(Xi)|)=0$ 约束；参见 （8.39）。然而若 $L_"eff"^((0,1))$ 仅准不变，不能乘以 $|bold(Xi)|$ 的任意函数。此时唯一出路似乎是设

#eqn("14.57", $ L_"eff"^((0,1)) = c_a(pi) J^mu partial_mu pi^a , $)

其中 1-形式 $c(pi) equiv c_a(pi) dif pi^a$ 受其外微分 $dif c(pi)$ 所需严格不变性约束。这使伽利略推动下的不变性显然可见，同时作用于 $pi^a$ 的内部对称性下的准不变性由 $J^mu$ 的恒等守恒保持。注意在此特殊情形，施加伽利略不变性产生 NG 场 $pi^a$ 与物质变量 $X^i$ 之间唯一耦合，没有新的先验未知参数。数学上，拉格朗日量 (14.57) 来自破缺内部对称性陪集空间上的 $(d+1)$-形式 $c(pi) ∧ dif X^1 ∧ dots.c ∧ dif X^d$。

#subhead[例 14.4]

具有 $L_"eff"^((0,1))$ 拉格朗日量的系统的主要例子一直是铁磁体（参见 9.2 节）。虽然大多数天然铁磁体是金属，也有铁磁材料是晶体绝缘体。这类材料的低能 EFT 把铁磁磁振子与晶格声子结合在一起。这时两部分导数拉格朗日量对张量 $tilde(bold(Xi))^(i j)$ 的依赖比 (14.55) 更复杂。原因在于晶体相较于流体的演生对称性减少；详见 [14]。然而单导数部分拉格朗日量仍是 (14.57)，产生磁振子与声子之间唯一耦合。

最后看若把伽利略不变性要求换为相对论庞加莱不变性，上述论证需如何修改。此时两部分导数拉格朗日量只能具有正确缩并的洛伦兹指标。把反对称 $lambda_(a b)$ 项嵌入洛伦兹不变算符可以通过替换 $epsilon^(r s) partial_r pi^a partial_s pi^b -> epsilon^(lambda mu nu) J_lambda partial_mu pi^a partial_nu pi^b$。类似地，空间梯度算符 $nabla pi^a dot nabla pi^b$ 应嵌入到 $-g^(mu nu) partial_mu pi^a partial_nu pi^b$。为在底层介质局域静止系中保持两部分导数拉格朗日量形式，方便地把它写为

#eqn("14.58", $ L_"eff"^((2,0)) &= 1/2 kappa_(c d)(|bold(Xi)|) omega_c^a(pi) omega_d^b(pi) partial_mu pi_a partial^mu pi_b \ &quad - 1/2 lambda_(c d)(|bold(Xi)|) omega_c^a(pi) omega_d^b(pi) epsilon^(lambda mu nu) J_lambda partial_mu pi_a partial_nu pi_b , \ L_"eff"^((0,2)) &= 1/2 [overline(kappa)_(c d)(|bold(Xi)|) - kappa_(c d)(|bold(Xi)|)] omega_c^a(pi) omega_d^b(pi) (J^mu partial_mu pi_a)(J^nu partial_nu pi_b) . $)

这自然纳入 A 型 NG 玻色子以与光速无关的速度传播同时保持完整庞加莱不变性的可能性。耦合函数 $kappa_(a b)(|bold(Xi)|)$、$overline(kappa)_(a b)(|bold(Xi)|)$ 与 $lambda_(a b)(|bold(Xi)|)$ 仍对所有 $X^i(bold(x))$ 取值受约束 （8.34）、（8.35）。单导数拉格朗日量 $L_"eff"^((0,1))$ 若严格不变，可通过稍作修改 (14.56) 耦合到介质，

#eqn("14.59", $ L_"eff"^((0,1)) = -sigma_b(|bold(Xi)|) omega_a^b(pi) J^mu partial_mu pi^a . $)

当 $L_"eff"^((0,1))$ 仅准不变时，仍可通过 (14.57) 耦合到经典介质。事实上，(14.57) 由于其起源于 $(d+1)$-形式 $c(pi) ∧ dif X^1 ∧ dots.c ∧ dif X^d$，实际上尊重保持时空体积形式的无限维变换群。该群同时包含伽利略推动与洛伦兹推动。

#figcetz("14.1", [由线性弹簧连接的一维质点链，用作弹性的玩具模型。], fig_14_1())
#figcetz("14.2", [作为二维弹性固体玩具模型的矩形弹簧网络。], fig_14_2())
#figcetz("14.3", [经典介质的时间演化作为从时空 $cal(M)$ 到体坐标靶空间 $cal(M)$ 的映射。], fig_14_3())

#heading(level: 2)[参考文献]

#refs[
#ref(1)[J.V. José, E.J. Saletan, *Classical Dynamics: A Contemporary Approach* (Cambridge University Press, Cambridge, 1998). https://doi.org/10.1017/CBO9780511803772]
#ref(2)[D.E. Soper, *Classical Field Theory* (Dover Publications, Mineola, 2008)]
#ref(3)[M. Stone, in *Artificial Black Holes*, ed. by M. Novello, M. Visser, G. Volovik (World Scientific, Singapore, 2002), pp. 335–364. https://doi.org/10.1142/4861]
#ref(4)[L.D. Landau, E.M. Lifshitz, *Theory of Elasticity*. Course of Theoretical Physics, vol. 7, 3rd edn. (Pergamon Press, Oxford, 1986)]
#ref(5)[V.I. Arnold, B.A. Khesin, *Topological Methods in Hydrodynamics* (Springer, Cham, 2021). https://doi.org/10.1007/978-3-030-74278-2]
#ref(6)[R. Jackiw, V.P. Nair, S.Y. Pi, A.P. Polychronakos, J. Phys. A37, R327 (2004). https://doi.org/10.1088/0305-4470/37/42/R01]
#ref(7)[N. Andersson, G.L. Comer, Living Rev. Rel. 24, 3 (2021). https://doi.org/10.1007/s41114-021-00031-6]
#ref(8)[A. Nicolis, R. Penco, R.A. Rosen, Phys. Rev. D89, 045002 (2014). https://doi.org/10.1103/PhysRevD.89.045002]
#ref(9)[H. Liu, P. Glorioso, PoS TASI2017, 008 (2018). https://doi.org/10.22323/1.305.0008]
#ref(10)[L.V. Delacrétaz, A. Nicolis, R. Penco, R.A. Rosen, Phys. Rev. Lett. 114, 091601 (2015). https://doi.org/10.1103/PhysRevLett.114.091601]
#ref(11)[S. Endlich, A. Nicolis, J. Wang, J. Cosmol. Astropart. Phys. 10, 011 (2013). https://doi.org/10.1088/1475-7516/2013/10/011]
#ref(12)[D.T. Son, Phys. Rev. Lett. 94, 175301 (2005). https://doi.org/10.1103/PhysRevLett.94.175301]
#ref(13)[S. Dubovsky, T. Gregoire, A. Nicolis, R. Rattazzi, J. High Energy Phys. 03, 025 (2006). https://doi.org/10.1088/1126-6708/2006/03/025]
#ref(14)[S. Pavaskar, R. Penco, I.Z. Rothstein, SciPost Phys. 12, 155 (2022). https://doi.org/10.21468/SciPostPhys.12.5.155]
]