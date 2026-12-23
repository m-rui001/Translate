#import "../template.typ": *
#import "../cetz_figs.typ": *

= 第9章　在粒子物理与凝聚态物理中的应用

第 7、8 章的材料原则上足以构造任何具有自发破缺内部对称性的系统的低能有效场论（EFT）。然而把一般方法论落实到具体物理系统往往仍需要大量非平凡努力。此外，EFT 的实际现象学可能敏感依赖所存在的内部与时空对称性。因此本章将详细研究该一般形式体系的两个应用：一个在粒子物理，一个在凝聚态物理。除了作为广泛说明外，这还让我们深入探讨 NG 玻色子 EFT 的一些技术细节：有效拉格朗日量导数展开的一致性，以及准不变拉格朗日量的拓扑方面。

== 9.1 介子的手征微扰论

历史上，NG 玻色子 EFT 的发展很大程度上由低能强子物理的唯象描述需求推动#footnote[这反映在广泛使用的术语中。在高能物理文献中，把 NG 玻色子统称为“$pi$ 介子”仍很常见。]。一方面，从第一性原理计算强子性质具有挑战性，因为强核相互作用在低于量子色动力学（QCD）内禀能标的能量下不适于微扰处理。另一方面，最轻强子谱呈现能标分离；见图 9.1。谱中最轻的八个粒子——三个 $pi$ 介子、四个 $K$ 介子与 $eta$ 介子——都是不同夸克味组成的赝标量。它们的质量远低于根据 $u, d$ 夸克约 $300 "MeV"$、$s$ 夸克近 $500 "MeV"$ 的组分质量所预期的值。这提示轻赝标量介子的低能物理应由 EFT 刻画。

#figcetz("9.1", [轻强子质量谱。括号内所有质量以 MeV 给出。写作本书时的最新数值见《粒子物理评论》[1]。], fig_9_1())

理解强子谱中观测到的能标分离的关键由自发对称破缺（SSB）提供。QCD 规范相互作用是矢量型的，即胶子同等耦合到左手与右手夸克。此外，相互作用对夸克味不敏感。因此，在夸克质量为零极限下，具有 $n_f$ 味夸克的 QCD 拥有 $G tilde.eq S U(n_f)_L times S U(n_f)_R times U(1)_B$ 对称性。在元素 $(g_L, g_R, e^(i epsilon)) in G$ 下，左手与右手夸克旋量 $Psi_(L,R)$ 变换为

#eqn("9.1")[$ Psi_L -> e^(i epsilon\/3) g_L Psi_L , quad Psi_R -> e^(i epsilon\/3) g_R Psi_R . $]

幺正矩阵 $g_(L,R)$ 作用于夸克场的味指标。矢量型 $U(1)_B$ 群对应于重子数守恒，（9.1）中的因子 $1\/3$ 表示单个夸克的重子数。除这一内部手征对称性外，QCD 还在时空庞加莱群以及电荷共轭、宇称与时间反演离散对称性下不变。

在（仍无质量）QCD 基态中，手征对称性自发破缺到“矢量”子群 $H tilde.eq S U(n_f)_V times U(1)_B$，它由 $(g, g, e^(i epsilon))$ 类型元素组成，即 $g_L = g_R$。这意味着存在 $n_f^2 - 1$ 个赝标量 NG 玻色子。限制到 $n_f = 2$ 对应最轻介子：$pi$ 介子三重态。$n_f = 3$ 时出现的额外五个模式是奇异赝标量介子（$K$ 介子）与 $eta$ 介子。当然，现实中它们都不是严格无质量的。它们都是赝 NG 玻色子，因为手征对称性只是近似的，被流夸克质量显式破缺。奇异介子比 $pi$ 介子重这一事实，是 $s$ 夸克比 $u, d$ 夸克重得多的后果。$c, t, b$ 夸克质量如此之高（超过 QCD 内禀能标），以至于 $n_f >= 4$ 时 QCD 连近似手征对称性都没有。因此实践中关注 $n_f = 2, 3$ 情形就足够了。

#notebox[
  无质量 QCD 的经典拉格朗日量还在轴 $U(1)_A$ 对称性 $Psi_(L,R) -> e^(plus.minus i epsilon) Psi_(L,R)$ 下不变。它在 QCD 真空也自发破缺，这将提示存在另一个味单态赝标量介子。然而最轻的候选是 $eta'$ 介子，质量 $958 "MeV"$。这太高，不能由夸克质量的显式对称破缺解释。这个所谓 $U(1)_A$ 问题的解决在于：轴对称性在量子层次被轴反常破坏，后者来自非微扰胶子动力学。详见 [2] 13.6 节。
]

下面构造的轻赝标量介子 EFT 称为手征微扰论（ChPT）#footnote[我将沿用这一既定名称，但强调它是个误称。下面推导的 ChPT 导数展开与量子场论中熟悉的通常微扰论无关。]。读者会在专著 [3] 中找到 ChPT 的现代研究生层次阐述。不过 Gasser 与 Leutwyler 的开创性工作 [4, 5] 仍是宝贵洞见来源。ChPT 的构造将遵循 8.2 节发展的一般机器，取适当陪集空间 $G\/H tilde.eq [S U(n_f)_L times S U(n_f)_R]\/S U(n_f)_V$。这里我已默认丢掉了 QCD 对称群的 $U(1)_B$ 因子。它保持未破缺，而且不改变介子场，因此对 ChPT 拉格朗日量的不变部分没有影响。我将在 9.1.4 节恢复 $U(1)_B$ 对称性，那里它将帮助我们构造拉格朗日量的准不变（反常）部分。

=== 9.1.1 幂计数

在洛伦兹不变 EFT 中，有效拉格朗日量按空间与时间导数的总数 $n = s + t$ 组织：

#eqn("9.2")[$ cal(L)_("eff")[pi] = sum_(n >= 2) cal(L)_("eff")^((n))[pi] . $]

忽略可能的线性于 $pi^a$ 的快子算符，非线性实现的内部对称性与洛伦兹不变性强制至少两个导数。后者通过用闵可夫斯基度规 $g_(mu nu)$ 或列维–奇维塔（LC）张量 $epsilon_(mu nu lambda ...)$ 缩并时空导数的洛伦兹指标来保证。因此，在偶数维时空 $D$（QCD 的 $D = 4$ 就是如此）中，只有偶数 $n$ 的算符能贡献于（9.2）。

为评估各部分 $cal(L)_("eff")^((n))$ 的相对重要性，考虑贡献于给定可观测量的一个一般费曼图 $bold(Gamma)$。假设图总共包含 $I$ 条内传播子、$L$ 个圈以及来自每个 $cal(L)_("eff")^((n))$ 的 $V_n$ 个相互作用顶点。傅里叶变换后，图将计算为外腿能量–动量的齐次函数。把来自顶点、传播子与圈积分的所有能量–动量幂次相加，图作为外能量–动量函数的次数为

#eqn("9.3")[$ "deg" bold(Gamma) = D L - 2 I + sum_(n >= 2) n V_n . $]

变量 $I$ 可用图论中任何连通图都成立的恒等式 $I = L + sum_n V_n - 1$ 消去（例如见 [6] 13.4 节）。这导致

#eqn("9.4")[$ "deg" bold(Gamma) = 2 + (D - 2) L + sum_(n >= 2) (n - 2) V_n . $]

给定可观测量的图表贡献现在可以按能量–动量的递增幂次组织；更高幂次意味着低能下更强压低。任何费曼图都有 $"deg" bold(Gamma) >= 2$。可观测量的领头阶（LO）贡献对应于 $"deg" bold(Gamma) = 2$，由所有顶点来自 $cal(L)_("eff")^((2))$ 的树级（$L = 0$）图组成。这事后证明本书关注导数数目最低的经典拉格朗日量是合理的。

加入来自拉格朗日量更高阶（$n >= 3$）部分的顶点或加入圈，可以提高次数 $"deg" bold(Gamma)$。在 $D = 4$ 维中，次领头阶（NLO）对应于 $"deg" bold(Gamma) = 4$。这可以通过两种不同方式达到：要么限制在树级图但允许一个来自 $cal(L)_("eff")^((4))$ 的顶点，要么允许一圈但保持所有顶点来自 $cal(L)_("eff")^((2))$。容易把这一推理推广到分类导数展开更高偶阶对任何可观测量的可能贡献。

让我用几点评论结束幂计数讨论。第一，对赝 NG 玻色子，传播子 $i\/(p^2 - m^2)$ 因质量 $m$ 实际上不是能量–动量 $p_mu$ 的齐次函数。可以通过赋予质量形式计数次数 1 使 $m^2$ 与 $p^2$ 同等计数来修正。这影响 ChPT 有效拉格朗日量中纳入夸克质量 $m_q$ 显式破坏手征对称性效应的算符分类。基于 6.4.1 节，预期 $m$ 按 $sqrt(m_q)$ 缩放。因此只要把夸克质量计为次数 $"deg" m_q = 2$ 的小量，就可以继续使用（9.4）。同样，我们将把 ChPT 耦合到一组背景规范场 $A_mu$。为使幂计数与背景规范不变性一致，必须赋予这些场次数 $"deg" A_mu = 1$。

第二，计数规则（9.4）也告诉我们如何重整化 EFT。为消除费曼图 $bold(Gamma)$ 中的整体发散，需要在 $cal(L)_("eff")^(("deg" bold(Gamma)))$ 的算符中引入抵消项。由于所有 $"deg" bold(Gamma) = 2$ 图都是树级，$cal(L)_("eff")^((2))$ 的有效耦合是不随重整化标度跑动的有限常数。$cal(L)_("eff")^((n >= 3))$ 的有效耦合必须包含抵消次数 $n$ 圈图的发散。它们的跑动由相应重整化群方程决定。重要的是，在导数展开任何有限阶，只需要有限数目算符与有限数目抵消项。

第三，注意对 $D = 2$，具有相同 $V_(n >= 4)$ 和任意 $V_2$ 的所有圈图在导数展开同一阶贡献。圈效应缺乏压低提示 EFT 不再弱耦合。最终结果表明，$D = 2$ 维中 NG 玻色子的红外涨落如此剧烈，以至于破坏导致 SSB 的序参量。我将在 15.2 节回到这点。

最后，基本计数规则（9.4）以及上面许多评论同样适用于任何只含 A 型 NG 玻色子的 EFT，无论相对论与否。LO 拉格朗日量仍是 $cal(L)_("eff")^((2))$。任何可观测量的 LO 贡献来自所有顶点来自 $cal(L)_("eff")^((2))$ 的树级图。更高阶贡献的分类可能因存在奇数 $n >= 3$ 的算符而改变，与时空维数 $D$ 无关。对任何特定有效拉格朗日量与 $D$ 的选择，细节用（9.4）容易算出。

=== 9.1.2 有效拉格朗日量

QCD 的陪集空间 $G\/H tilde.eq [S U(n_f)_L times S U(n_f)_R]\/S U(n_f)_V$ 是对称的。因此让我先回顾对称陪集空间的一些一般性质；完整细节见 7.3.2 节。

按定义，若 $G$ 的李代数 $frak(g)$ 具有自同构 $R$，它在未破缺子代数 $frak(h)$ 上为恒等、在补子空间 $frak(g)\/frak(h)$ 上为负恒等，则陪集空间称为对称的。粗略地说，$R$ 改变 $G$ 所有破缺生成元的符号而保持所有未破缺生成元不变。自同构 $R$ 至少在局域上可从李代数 $frak(g)$ 提升到李群 $G$。于是可以选择陪集代表元 $U(pi)$ 使得 $R(U(pi)) = U(pi)^(-1)$。有了这一选择，就可以构造在整个群 $G$ 下线性变换的矩阵值 NG 场：

#eqn("9.5")[$ Sigma(pi) equiv U(pi)^2 , quad Sigma(pi) ->^g Sigma(pi'(pi, g)) = g Sigma(pi) R(g)^(-1) . $]

自同构 $R$ 使投影出规范化毛雷尔–嘉当（MC）形式（8.47）的破缺分量变得容易：

#eqn("9.6")[$ Omega_perp(pi, A) = 1/2 [Omega(pi, A) - R(Omega(pi, A))] , $]

其中 $A equiv A_mu dif x^mu$ 是 $G$ 的取值于 $frak(g)$ 的 1-形式规范场。利用 $R$ 的定义稍作运算，得到

#eqn("9.7")[$ Omega_perp(pi, A) = -i/2 U(pi)^(-1) D Sigma(pi) U(pi)^(-1) = i/2 U(pi) D Sigma(pi)^(-1) U(pi) , $]

其中

#eqn("9.8")[$ D Sigma(pi) = dif Sigma(pi) - i A Sigma(pi) + i Sigma(pi) R(A) $]

是 $Sigma(pi)$ 的 $G$ 协变导数，$D Sigma(pi)^(-1)$ 类似定义。

在 ChPT 情形中这一切转化为什么？这里 $R$ 通过交换左手与右手夸克的变换起作用：$R(g_L, g_R) = (g_R, g_L)$。于是自然选择陪集代表元

#eqn("9.9")[$ U(pi) = (u(pi), u(pi)^(-1)) quad "where" u(pi) in S U(n_f) . $]

矩阵变量 $Sigma(pi) = (u(pi)^2, u(pi)^(-2))$ 服从线性变换 $Sigma(pi) ->^((g_L, g_R)) (g_L, g_R) Sigma(pi) (g_R, g_L)^(-1)$。关于 NG 场的所有信息于是可以编码在单个取值于 $S U(n_f)$ 的矩阵变量中：

#eqn("9.10")[$ U(pi) equiv u(pi)^2 , quad U(pi) ->^((g_L, g_R)) U(pi'(pi, g_L, g_R)) = g_L U(pi) g_R^(-1) . $]

$S U(n_f)_L times S U(n_f)_R$ 的李代数是 $frak(s u)(n_f)_L plus frak(s u)(n_f)_R$。用我们的配对记号，矩阵值规范场 $A_mu$ 可以分解为 $A_mu = (A_(L mu), 1) + (1, A_(R mu))$，其中 $A_(L,R mu)$ 是分别作用于左手与右手夸克的独立取值于 $frak(s u)(n_f)$ 的规范场。直接运算得到 $D Sigma(pi) = (D U(pi), U(pi)^(-1)) + (U(pi), D U(pi)^(-1))$，其中

#eqn("9.11")[$ D_mu U(pi) = partial_mu U(pi) - i A_(L mu) U(pi) + i U(pi) A_(R mu) , \
  quad D_mu U(pi)^(-1) = partial_mu U(pi)^(-1) - i A_(R mu) U(pi)^(-1) + i U(pi)^(-1) A_(L mu) . $]

这最终给出

#eqn("9.12")[$ Omega_perp = -i/2 [u^(-1) (D U) u^(-1), 1] + [1, u (D U^(-1)) u] . $]

在写出 ChPT 的 LO 有效拉格朗日量之前，仍需讨论夸克质量对手征对称性的显式破缺。QCD 微观拉格朗日量中的质量项形式为 $overline(Psi)_L M Psi_R + overline(Psi)_R M^dagger Psi_L$，其中 $M = "diag"(m_u, m_d, ...)$ 是收集夸克质量的实对角矩阵。按 8.2.3 节精神，把它提升为在手征对称性下变换为 $M ->^((g_L, g_R)) g_L M g_R^(-1)$ 的复矩阵场，从而恢复 QCD 拉格朗日量的严格手征不变性。把显式对称破缺效应纳入 ChPT 的基本构造块于是为矩阵场

#eqn("9.13")[$ bold(Xi)(pi, M) = u(pi)^(-1) M u(pi)^(-1) . $]

由于关于夸克质量线性，赋予它阶 $"deg" bold(Xi) = 2$。

我们现在拥有构造 ChPT LO 有效拉格朗日量的算符，概略地说，是 $Omega_(perp mu) Omega_perp^mu$ 与 $bold(Xi)$。确保这些算符在线性实现的未破缺子群 $S U(n_f)_V$ 下不变的唯一办法是取迹。此外，$bold(Xi)$ 必须通过 $tr(bold(Xi) + bold(Xi)^dagger)$ 进入拉格朗日量。这由 QCD 的宇称不变性以及宇称交换左手与右手夸克、从而通过厄米共轭同时作用于 $u(pi)$ 与 $M$ 这一事实所要求。尘埃落定后，能放入 LO 拉格朗日量的只有两个独立算符：

#eqn("9.14")[$ cal(L)_("eff")^((2)) = (f_pi^2)/4 tr(D_mu U(pi)^dagger D^mu U(pi)) + (f_pi^2 B)/2 tr(M U^dagger(pi) + M^dagger U(pi)) . $]

相应地有两个独立参数，惯例记作 $f_pi$ 与 $B$，都具有质量量纲 1。

#example("9.1", [
  让我们推导 LO 拉格朗日量（9.14）的一些直接后果。为此丢弃背景规范场，并用厄米无迹矩阵 $Pi(pi)$ 参数化 $U(pi)$：$U(pi) = exp[i Pi(pi)\/f_pi]$。这是陪集空间熟悉指数参数化的矩阵版本；插入因子 $f_pi$ 使 $Pi$ 具有质量量纲 1。按 $Pi$ 幂次展开，拉格朗日量变为
  #eqn("9.15")[$ cal(L)_("eff")^((2)) = (f_pi^2 B)/2 tr(M + M^dagger) + 1/4 tr(partial_mu Pi(pi) partial^mu Pi(pi)) - B/4 tr((M + M^dagger) Pi(pi)^2) + cal(O)(Pi^4) , $]
  其中使用了 $M$ 最终厄米因而丢弃关于 $Pi(pi)$ 线性与三次项。\
  第一个常数项贡献手征对称破缺真空的能量密度。对真空能量密度关于任一个夸克质量求导，就给出相应质量算符的真空期望值（VEV）；参见（5.16）。后者作为手征对称性自发破缺的序参量。基于（9.15）的 ChPT LO 预言是这个所谓手征凝聚与夸克味无关。对所有夸克味求和的总凝聚等于
  #eqn("9.16")[$ chevron.l overline(Psi) Psi chevron.r = -n_f f_pi^2 B . $]
  
  现在关注（9.15）的双线性部分。用 $n_f^2 - 1$ 个介子场 $pi^a$ 把矩阵 $Pi(pi)$ 进一步参数化为 $Pi(pi) = pi^a lambda_a$ 是方便的。这里 $lambda_a$ 是无迹厄米 $n_f times n_f$ 矩阵的基，归一化为 $tr(lambda_a lambda_b) = 2 delta_(a b)$。这保证介子场动能项的正则归一化。$n_f = 2$ 时 $lambda_a$ 就是通常的泡利矩阵 $tau_a$，而 $n_f = 3$ 时可使用所谓盖尔曼矩阵。下一步是找出 $pi^a$ 质量矩阵的本征值。取 $n_f = 3$ 并利用轻赝标量介子的已知味组成，这些本征值可与图 9.1 中单个态的质量对应：
  #eqn("9.17")[$ & m_(pi^0)^2 = (2B)/3 (m_u + m_d + m_s \
    & quad - sqrt(m_u^2 + m_d^2 + m_s^2 - m_u m_d - m_u m_s - m_d m_s)) , \
    & m_(pi^plus.minus)^2 = B(m_u + m_d) , quad m_(K^plus.minus)^2 = B(m_u + m_s) , quad m_(K^0)^2 = B(m_d + m_s) , \
    & m_eta^2 = (2B)/3 (m_u + m_d + m_s \
    & quad + sqrt(m_u^2 + m_d^2 + m_s^2 - m_u m_d - m_u m_s - m_d m_s)) . $]
  这用三个流夸克质量确定了五种不同介子质量，然而后者并不能由（9.17）唯一固定。确实，夸克质量的任何整体重标都可以吸收进参数 $B$ 的重定义。不过可以利用（9.17）完全消去 $B$ 与夸克质量，从而得到介子谱的一个约束：
  #eqn("9.18")[$ 2(m_(pi^plus.minus)^2 + m_(K^plus.minus)^2 + m_(K^0)^2) = 3(m_(pi^0)^2 + m_eta^2) . $]
  这个所谓盖尔曼–大久保公式例如可以解释为根据 $pi$ 介子与 $K$ 介子质量估计 $eta$ 介子质量。以图 9.1 所示数据为输入，得到 $m_eta approx 568 "MeV"$，与正确值相差不到百分之四。
])

8.2 节发展的机器原则上可应用于 ChPT 导数展开任意高阶。然而在 NLO（$n = 4$）构造有效拉格朗日量已经是非平凡练习。因此我满足于写出最终结果，读者可参阅 [7] 3.2 节，那里所有细节都相当学究地给出。对 $n_f = 2$ 与 $n_f = 3$ 两者，ChPT 拉格朗日量 NLO 的不变部分可以写成

  #eqn("9.19")[$ & cal(L)_("eff")^((4)) = c_1 tr(D_mu U D^mu U^dagger D_nu U D^nu U^dagger) \
    & quad + c_2 tr(D_mu U D^mu U^dagger) tr(D_nu U D^nu U^dagger) \
    & quad + c_3 tr(D_mu U D_nu U^dagger) tr(D^mu U D^nu U^dagger) \
    & quad + c_4 tr(F_(mu nu)^L D^mu U D^nu U^dagger + F_(mu nu)^R D^mu U^dagger D^nu U) \
    & quad + c_5 tr(F_(mu nu)^L U F_(R)^(mu nu) U^dagger) \
    & quad + c_6 (F_(mu nu)^L F^(L mu nu) + F_(mu nu)^R F^(R mu nu)) \
    & quad + d_1 tr(M U^dagger) tr(M^dagger U) \
    & quad + d_2 [(tr M U^dagger)^2 + (tr M^dagger U)^2] \
    & quad + d_3 tr(M U^dagger M U^dagger + M^dagger U M^dagger U) \
    & quad + d_4 tr(M M^dagger) \
    & quad + d_5 tr(M U^dagger + M^dagger U) tr(D_mu U D^mu U^dagger) \
    & quad + d_6 tr((M U^dagger + U M^dagger) D_mu U D^mu U^dagger) . $]

这里 $F_(mu nu)^L$ 与 $F_(mu nu)^R$ 是背景规范场的场强张量。12 个有效耦合 $c_(1-6)$ 与 $d_(1-6)$ 在 $n_f = 3$ 情形彼此独立。对 $n_f = 2$，$2 times 2$ 矩阵的特殊性质使 $c_1$ 算符与 $c_2$ 冗余，$d_6$ 算符与 $d_5$ 冗余。

（9.19）所示 NLO 拉格朗日量形式与 [7] 的详细推导一致。不过文献中常使用略有不同的算符基。为方便读者，这里列出上面引入的参数 $c_(1-6), d_(1-6)$ 与更常见的 ChPT NLO 耦合 $L_(1-10), H_(1-2)$ 之间的详细关系，参见 [3] 3.5.1 节：

  #eqn("9.20")[$ & c_1 = L_3 , quad c_2 = L_1 , quad c_3 = L_2 , \
    & quad c_4 = -i L_9 , quad c_5 = L_10 , quad c_6 = H_1 , \
    & d_1 = 2(L_6 - L_7) , quad d_2 = L_6 + L_7 , quad d_3 = L_8 , \
    & quad d_4 = H_2 , quad d_5 = L_4 , quad d_6 = L_5 . $]

=== 9.1.3 与外场的相互作用

为进一步说明 ChPT 的用途，我将利用其最简单版本：“同位旋对称”极限下的 $n_f = 2$ ChPT。在此极限令 $m_u = m_d = m$，使所有三个 $pi$ 介子具有相同质量平方 $m_pi^2 = 2 B m$。相应地，LO 拉格朗日量（9.14）约化为

#eqn("9.21")[$ cal(L)_("eff")^((2)) = (f_pi^2)/4 [tr(D_mu U^dagger D^mu U) + m_pi^2 tr(U + U^dagger)] . $]

动能项可以进一步展开并按背景规范场幂次组织：

  #eqn("9.22")[$ & tr(D_mu U^dagger D^mu U) = tr(partial_mu U^dagger partial^mu U) \
    & quad - i A_(L mu) (U partial^mu U^dagger - partial^mu U U^dagger) \
    & quad - i A_(R mu) (U^dagger partial^mu U - partial^mu U^dagger U) \
    & quad - 2 U A_(R mu) U^dagger A_L^mu + A_(L mu) A_L^mu + A_(R mu) A_R^mu . $]

知道对背景场的显式依赖，是推导手征对称性诺特流的有用起点。不过我将关注说明某些实际物理背景场选择的意义。

#example("9.2", [
  如例子 8.7 所解释，参数化多体系统统计平衡的化学势可以作为恒定时间规范场引入拉格朗日量。因此，同位旋（即 $S U(2)_V$ 的对角生成元）非零密度的效应可通过令
  #eqn("9.23")[$ A_(L mu) = A_(R mu) = delta_mu^0 mu_I tau_3/2 $]
  来刻画，其中 $mu_I$ 是同位旋化学势。实际统计基态通过最小化 ChPT 哈密顿量关于 $U$ 得到。详细分析表明基态可由实正交矩阵表示：
  #eqn("9.24")[$ chevron.l U chevron.r = mat(cos alpha, sin alpha ; -sin alpha, cos alpha) . $]
  对 $|mu_I| <= m_pi$，使能量最小的角度 $alpha = 0$，即 $chevron.l U chevron.r = 1$。这是通常 QCD 真空。另一方面，对 $|mu_I| >= m_pi$，基态对应于 $cos alpha = m_pi^2\/mu_I^2$。这个态描述带电 $pi$ 介子的玻色–爱因斯坦凝聚。凝聚体携带非零同位旋密度，由哈密顿量密度关于 $mu_I$ 的导数取负得到：
  #eqn("9.25")[$ n_I = f_pi^2 mu_I sin^2 alpha = f_pi^2 mu_I (1 - m_pi^4/mu_I^4) . $]
  
  接下来看基态（9.24）之上的激发谱。这可通过把拉格朗日量（9.21）按（9.24）附近涨落展开到二阶提取。在真空相（$|mu_I| < m_pi$），中性 $pi$ 介子保持相对论色散关系 $E_(pi^0)(bold(p)) = sqrt(bold(p)^2 + m_pi^2)$。另一方面，带电 $pi$ 介子能量被化学势平凡平移：$E_(pi^plus.minus)(bold(p)) = sqrt(bold(p)^2 + m_pi^2) minus.plus mu_I$。在 $pi$ 凝聚相（$|mu_I| > m_pi$），中性 $pi$ 介子色散变为
  #eqn("9.26")[$ E_(pi^0)(bold(p)) = sqrt(bold(p)^2 + mu_I^2) . $]
  这看起来是相对论性色散，只是“质量”等于 $|mu_I|$。这并非巧合。在 $pi$ 凝聚相，中性 $pi$ 介子模式可以解释为同位旋 $S U(2)_V$ 对称性的有质量 NG 玻色子；详见 6.4.3 节与 [8]。在带电 $pi$ 介子扇区，由于 SSB，不再能区分同位旋（或电荷）本征态。存在两个混合 $pi^+$ 与 $pi^-$ 的激发分支，其能量平方为
  #eqn("9.27")[$ E_plus.minus(bold(p))^2 = bold(p)^2 + (mu_I^2)/2 (1 + 3 cos^2 alpha) plus.minus mu_I/2 sqrt((1 + 3 cos^2 alpha)^2 mu_I^2 + 16 bold(p)^2 cos^2 alpha) . $]
  两个分支中较低者无能隙，$E_-(0) = 0$。这是自发破缺同位旋对称性的 NG 玻色子。关于 QCD 中介子凝聚的进一步讨论例如见教学式综述 [9]。
])

QCD 本身并不涵盖全部粒子物理。强子还可以通过弱相互作用与电磁相互作用。ChPT 使赝标量介子与标准模型电弱扇区的耦合变得容易（例如见 [10] 20.2 节概述）。确实，可以通过令

#eqn("9.28")[$ A_(L mu) = g/2 tau dot bold(A)_mu + g'/6 B_mu , quad A_(R mu) = g' Q B_mu $]

来模仿夸克与电弱规范玻色子的耦合。这里 $bold(A)_mu$ 是弱同位旋规范群 $S U(2)_I$ 的三重态势。同样，$B_mu$ 是超荷规范群 $U(1)_Y$ 的势。相应规范耦合为 $g, g'$。最后，$Q$ 是 $u$ 与 $d$ 夸克的电荷矩阵：

#eqn("9.29")[$ Q = mat(2/3, 0 ; 0, -1/3) = 1/6 + 1/2 tau_3 . $]

于是把上述定义代入（9.22）就得到 $pi$ 介子完整带头阶电弱相互作用集合。

#example("9.3", [
  瞥一眼（9.22）可见，加入电弱规范扇区即使在 ChPT 基态 $chevron.l U chevron.r = 1$ 也会导致非平凡效应。也就是说，（9.22）最后三项生成电弱规范玻色子的质量项：
  #eqn("9.30")[$ & (f_pi^2)/4 tr(A_(L mu) A_L^mu + A_(R mu) A_R^mu - 2 A_(L mu) A_R^mu) \
    & = (f_pi^2)/4 tr((A_(L mu) - A_(R mu))(A_L^mu - A_R^mu)) \
    & = (f_pi^2)/8 [(g A_(1 mu))^2 + (g A_(2 mu))^2 + (g A_(3 mu) - g' B_mu)^2] \
    & = (f_pi^2)/8 [2 g^2 W_mu^+ W^-mu + (g^2 + g'^2) Z_mu Z^mu] . $]
  这里引入了带电规范玻色子场 $W_mu^plus.minus equiv (A_(1 mu) plus.minus i A_(2 mu))\/sqrt(2)$，以及中性弱规范玻色子 $Z_mu equiv A_(3 mu) cos theta_W - B_mu sin theta_W$。最后，温伯格角 $theta_W$ 与规范耦合的关系为 $cos theta_W = g\/sqrt(g^2 + g'^2)$。因此 QCD 中手征对称性的自发破缺导致电弱规范玻色子质量的以下贡献：
  #eqn("9.31")[$ m_W^2 = 1/4 f_pi^2 g^2 , quad m_Z^2 = 1/4 f_pi^2 (g^2 + g'^2) . $]
  给定 QCD 特征能标（编码在下面精确确定的 $f_pi$ 值中），这些贡献很小。不过规范玻色子质量可能由自发破缺手征对称性的强动力学产生的想法很引人入胜。它位于动力学电弱对称破缺的“ technicolor”方案背后。在此方案中，希格斯玻色子不是基本的，而是组分“ techniquark”的复合束缚态。$f_pi$ 值预期为电弱标度量级，即几百 $"GeV"$。 technicolor 模型的教学式介绍见 [11]。
])

$f_pi$ 的物理值同样可以利用 $pi$ 介子与标准模型电弱扇区的耦合来固定。我们只需要一个不依赖任何其他尚未知参数的可观测量。合适候选是带电 $pi$ 介子的轻子衰变。

#figcetz("9.2", [带电 $pi$ 介子衰变领头（树级）贡献的费曼图。$pi^+$–$W^+$ 耦合由 ChPT 提供，而 $W^+$ 与带电轻子流之间的相互作用顶点来自电弱相互作用标准模型。], fig_9_2())

#example("9.4", [
  带电 $pi$ 介子 $pi^+$ 以 $99.988%$ 的概率衰变为反 $mu$ 子 $mu^+$ 与 $mu$ 中微子 $nu_mu$。该衰变振幅的领头微扰贡献见图 9.2。壳上 $pi$ 介子到虚 $W$ 玻色子的转换由我们的拉格朗日量（9.21）描述。确实，把它按 $W_mu^plus.minus$ 与 $pi^plus.minus equiv (pi^1 plus.minus i pi^2)\/sqrt(2)$ 两者一阶展开，得到双线性项 $-f_pi g\/2 (W^+mu partial_mu pi^- + W^-mu partial_mu pi^+)$。虚 $W$ 玻色子随后衰变为轻子对，由标准模型的“带电流”相互作用支配，具体是算符 $(g\/sqrt(2)) (W_mu^+ overline(mu)_L gamma^mu nu_(mu L) + W_mu^- overline(nu)_(mu L) gamma^mu mu_L)$。我使用了表示轻子的旋量场的显然记号。把各部分合在一起，$pi^+ -> mu^+ + nu_mu$ 过程的不变振幅成为
  #eqn("9.32")[$ cal(A)_(pi^+ -> mu^+ + nu_mu) = i f_pi G_F overline(u)(p) cancel(k) (1 - gamma_5) v(q) . $]
  这里 $k^mu, p^mu, q^mu$ 分别是 $pi$ 介子、$mu$ 中微子与反 $mu$ 子的四动量。$u(p)$ 与 $v(q)$ 是相应狄拉克旋量；为清晰略去极化指标。最后，$G_F$ 是费米耦合常数：
  #eqn("9.33")[$ G_F = g^2/(4 sqrt(2) m_W^2) approx 1.166 times 10^(-5) "GeV"^(-2) . $]
  把振幅平方并对末态粒子极化求和，在 $pi$ 介子静止系中积分衰变率为
  #eqn("9.34")[$ bold(Gamma)_(pi^+ -> mu^+ + nu_mu) = (f_pi^2 G_F^2 m_mu^2 (m_pi^2 - m_mu^2)^2)/(4 pi m_pi^3) . $]
  我把中微子当作无质量粒子。$pi$ 介子与反 $mu$ 子质量分别为 $m_pi approx 139.6 "MeV"$ 与 $m_mu approx 105.7 "MeV"$。最后需要带电 $pi$ 介子寿命输入 $tau approx 2.60 times 10^(-8) "s"$。这换算为总衰变率 $bold(Gamma) approx 2.53 times 10^(-8) "eV"$。尘埃落定后，得到 $pi$ 介子衰变常数的估计：
  #eqn("9.35")[$ f_pi approx 91 "MeV" . $]
  
  结果（9.34）告诉我们的不只是带电 $pi$ 介子总衰变率的良好估计。不同代的轻子具有相同弱相互作用。把 $m_mu$ 换成电子质量 $m_e$，（9.34）因此也给出 $pi^+ -> e^+ + nu_e$ 过程的衰变率。用分支比表示更方便：
  #eqn("9.36")[$ R_(pi^+ -> e^+ + nu_e) approx (bold(Gamma)_(pi^+ -> e^+ + nu_e))/(bold(Gamma)_(pi^+ -> mu^+ + nu_mu)) = (m_e^2 (m_pi^2 - m_e^2)^2)/(m_mu^2 (m_pi^2 - m_mu^2)^2) approx 1.28 times 10^(-4) . $]
  这与实验值约 $1.23 times 10^(-4)$ [1] 非常接近。电子衰变道相对 $mu$ 子道的压低纯粹是运动学的。由角动量守恒，末态一个轻子必须左旋、一个右旋。然而 $W$ 玻色子只耦合到手征费米子场。这两种效应的结合需要一次螺旋度翻转，正是（9.34）正比于轻子质量平方的原因。
])

=== 9.1.4 手征反常的效应

迄今我按 8.2 节默认 ChPT 有效作用量在背景场存在时规范不变。这允许我们在 ChPT 导数展开的 LO（9.14）与 NLO（9.19）构造严格规范不变拉格朗日量。是否存在仅准不变的 ChPT 拉格朗日量贡献？详细推导这类贡献及其与背景规范场的耦合，需要类似 8.1 节的微分几何方法。找出所有这类韦斯–朱米诺（WZ）即韦斯–朱米诺–维滕项的问题在 20 世纪 80 与 90 年代得到透彻研究。与本书精神接近的讨论请读者参阅 [12, 13]。包括广泛一类陪集空间准不变拉格朗日量显式表达式的教学式叙述见 [14]。

这里我将借助一个技巧，它在 $n_f = 2$ 夸克味情形给出正确答案。假设我们能构造一个离壳守恒（即不施加 EFT 中 NG 场运动方程而守恒）的流 $J^mu$。如果 EFT 还包括阿贝尔规范场 $A_mu$，那么算符 $A_mu J^mu$ 准不变，可以加入拉格朗日量密度。剩下的是猜测 $J^mu$ 与 $A_mu$ 在 ChPT 中可能是什么。流是棘手部分。暂时我直接写下来，下面会给出部分事后证明：

#eqn("9.37")[$ J_("GW")^mu = lambda epsilon^(mu nu alpha beta) tr[(U D_nu U^dagger)(U D_alpha U^dagger)(U D_beta U^dagger) - (3i)/2 ((D_nu U U^dagger) F_(alpha beta)^L - (D_nu U^dagger U) F_(alpha beta)^R)] . $]

这是戈尔德斯通–威尔切克（GW）流；整体因子 $lambda$ 原则上任意。在无背景场时，GW 流因 LC 张量反对称性与迹的循环性而明显守恒。有背景时，这是一个非平凡但直接的练习（见#footnote[希望验证的读者应注意 GW 流明显规范不变。因此计算其规范协变导数就足够且有利。这保持每一步的规范不变性，并借助 $F_(mu nu)^(L,R)$ 的比安基恒等式简化计算。]）：

#eqn("9.38")[$ partial_mu J_("GW")^mu = (3 lambda)/4 epsilon^(mu nu alpha beta) tr(-F_(mu nu)^L F_(alpha beta)^L + F_(mu nu)^R F_(alpha beta)^R) . $]

正所承诺，该流并不守恒，除非背景纯矢量型 $A_(L mu) = A_(R mu)$。幸运的是，这不是问题。事实上，GW 流的不守恒结果恰好是在 ChPT 中正确实现 QCD 微观物理所需要的。

为此回想 QCD 的味对称性只有一个 $U(1)$ 因子，即重子数 $U(1)_B$。它也可以耦合到背景规范场 $A_mu^B$，即使这样的场可能没有显然的实验实现。ChPT 作用量中存在耦合 $A_mu^B J_("GW")^mu$ 意味着可以仅由介子场产生重子数。这一有趣可能性最早由 Skyrme 在 20 世纪 60 年代提出。存在手征背景场 $A_(L,R mu)$ 时，由于手征反常，重子数不守恒。显式计算（见 [15] 22.3 节）表明，若令 $lambda = -1\/(24 pi^2)$，（9.38）在 ChPT 层次重现这一反常。这带我们到 $n_f = 2$ 夸克味 ChPT 拉格朗日量中 WZ 项的最终表达式：

#eqn("9.39")[$ cal(L)_("WZ")^((4)) = -1/(24 pi^2) epsilon^(mu nu alpha beta) A_mu^B tr[(U D_nu U^dagger)(U D_alpha U^dagger)(U D_beta U^dagger) - (3i)/2 ((D_nu U U^dagger) F_(alpha beta)^L - (D_nu U^dagger U) F_(alpha beta)^R)] . $]

上标 $(4)$ 表明 WZ 项进入 ChPT 导数展开的 NLO。注意它不带任意耦合。WZ 项的归一化由反常匹配固定，且不接收任何辐射修正。

#notebox[
  WZ 项（9.39）在 $S U(2)_L times S U(2)_R$ 手征群的背景规范变换下明显不变。相反，在背景 $U(1)_B$ 变换 $A_mu^B -> A_mu^B + partial_mu epsilon^B$ 下，相应 WZ 作用量改变为
  #eqn("9.40")[$ delta S_("WZ") = -integral dif^4 x epsilon^B(x) partial_mu J_("GW")^mu(x) , $]
  其中 $J_("GW")^mu$ 的散度由（9.38）给出。注意两个对称性的相互作用：作用量在 $U(1)_B$ 下的变分正比于 $S U(2)_L times S U(2)_R$ 的背景场。我们这里有的是混合 't Hooft 反常的例子。这应与 QCD 天真的 $U(1)_A$ 轴对称性对比。轴流的散度收到动力学胶子场的贡献，给出阿德勒–贝尔–贾基夫反常的例子。这类反常从根本上使量子系统的一个所谓经典对称性失效。另一方面，展现 't Hooft 反常的对称性仍意味着理论生成泛函的精确关系（沃德恒等式）。这使 't Hooft 反常成为约束低能 EFT 的强有力工具，正如我在这里说明的。
]

WZ 项（9.39）的构造并非只是学术练习，尽管“重子数规范场”的存在可能让人怀疑。该项对 $pi$ 介子的电磁相互作用有可测量后果。要看出为什么，回想（9.29）表明电荷由于不是无迹的而不属于手征李代数 $frak(s u)(2)_L times frak(s u)(2)_R$。$pi$ 介子与外部电磁场（所有其他背景场关闭）的相互作用于是可以通过令

#eqn("9.41")[$ A_(L mu) = A_(R mu) = e/2 tau_3 A_mu^Q , quad A_mu^B = e Q/2 A_mu^Q $]

生成。这里 $A_mu^Q$ 是电磁规范势，$e$ 是电磁耦合。通过 WZ 项与电磁场相互作用的效应在中性 $pi$ 介子情形最显著。

#example("9.5", [
  只保留电磁背景场与中性 $pi$ 介子 $pi^0$。用替换 $U -> exp(i pi^0 tau_3\/f_pi)$ 丢弃带电 $pi$ 介子。简单分部积分后，整个 WZ 项（9.39）归结为
  #eqn("9.42")[$ cal(L)_("WZ")^((4)) -> -e^2/(32 pi^2 f_pi) pi^0 epsilon^(mu nu alpha beta) F_(mu nu)^Q F_(alpha beta)^Q . $]
  这个算符支配 $pi^0$ 到光子对的电磁衰变。把 $pi$ 介子四动量记作 $k^mu$，光子记作 $p^mu, q^mu$，衰变不变振幅结果为
  #eqn("9.43")[$ cal(A)_(pi^0 -> gamma + gamma) = -e^2/(4 pi^2 f_pi) epsilon^(mu nu alpha beta) p_mu epsilon_nu^(ast)(p) q_alpha epsilon_beta^(ast)(q) . $]
  这里 $epsilon_mu^(ast)(p)$ 与 $epsilon_mu^(ast)(q)$ 是末态光子的极化矢量。剩下平方并对光子极化求和。$pi$ 介子静止系中衰变率最终结果为
  #eqn("9.44")[$ bold(Gamma)_(pi^0 -> gamma + gamma) = (alpha^2 m_pi^3)/(64 pi^3 f_pi^2) , $]
  其中 $alpha equiv e^2\/(4 pi)$ 是精细结构常数。用数值输入 $m_pi approx 135.0 "MeV"$、$alpha approx 7.297 times 10^(-3)$ 以及例子 9.4 得到的 $f_pi$ 值，最终结果为 $bold(Gamma)_(pi^0 -> gamma + gamma) approx 8.0 "eV"$。与实验值 $7.81 "eV"$ [1] 相差不到 3%。
])

两味 WZ 项（9.39）有显著物理后果，但按构造在无外场时消失。$n_f = 3$ 夸克味时故事出现新转折。这里出现另一个 WZ 项，即使在无背景场时也保持非零。它支配奇数个介子的散射过程，如 $K^+ + K^- -> pi^+ + pi^- + pi^0$，否则在 ChPT 中被禁止。这个 WZ 项的数学起源与 8.1 节分析的带一个时间导数准不变拉格朗日量的起源平行。WZ 项的拉格朗日量密度可以映射到 4-形式 $omega_("WZ")$，使得 5-形式 $dif omega_("WZ")$ 手征不变、闭而不恰当。这样的 5-形式由陪集空间第五德·拉姆上同调群分类。陪集空间 $[S U(3)_L times S U(3)_R]\/S U(3)_V$ 有唯一的 5 阶上同调生成元：

#eqn("9.45")[$ dif omega_("WZ") prop tr[(U^(-1) dif U) and (U^(-1) dif U) and (U^(-1) dif U) and (U^(-1) dif U) and (U^(-1) dif U)] . $]

整体归一化再次由匹配 QCD 味反常固定。关于这个 WZ 项几何性质及其与背景规范场耦合的更多细节见 Witten 的原始工作 [16]。

两味陪集空间 $[S U(2)_L times S U(2)_R]\/S U(2)_V$ 是三维的，显然第五上同调群为零。然而它确实有非平凡第三德·拉姆上同调，具有单生成元

#eqn("9.46")[$ omega_("GW") prop tr[(U^(-1) dif U) and (U^(-1) dif U) and (U^(-1) dif U)] . $]

拉回到四维闵可夫斯基时空时，$omega_("GW")$ 正是无外场时 GW 流（9.37）的霍奇对偶。这解释了为什么这种恒等守恒流首先存在。此外，$J_("GW")^0$ 在 $RR^3$ 上的积定义拓扑不变量的守恒电荷。经适当归一化，它与视为映射 $S^3 -> S^3$ 的 $pi$ 介子场的布劳威尔度一致；参见例子 A.25。斯格明子是拓扑荷非零的 $pi$ 介子场构型。由于（9.39）中与 $A_mu^B$ 的耦合，拓扑荷具有重子数的解释。这为费米子的 Skyrme 模型提供了数学基础。

== 9.2 铁磁体与反铁磁体中的自旋波

我已反复用铁磁体说明 SSB 的各种特征，包括非相对论系统中 NG 玻色子谱的奇特之处。为使本节自足，我将从基本事实的简明总结开始。

铁磁体与反铁磁体是 exhibit 自旋序的物相。虽然这种序也可以在相对论性物质中诱导，我将隐式想到它在普通结晶固体中的实现。这一限制的优点是，在非相对论极限下自旋可当作内部自由度。于是（反）铁磁体 EFT 的构造可以基于内部 $G tilde.eq S U(2)$ 自旋对称性的自发破缺。两类系统中未破缺子群都是 $H tilde.eq U(1)$，对应于绕自旋排列轴的自旋旋转。因此陪集空间是 $G\/H tilde.eq S U(2)\/U(1) tilde.eq S^2$。从低能 EFT 视角，铁磁体与反铁磁体的唯一区别是前者自旋具有非零 VEV。这直接反映在 NG 玻色子谱中：自旋波或磁振子。铁磁体中有一个 B 型磁振子，而反铁磁体有两个 A 型磁振子。

$G tilde.eq S U(2)$ 的生成元可取为 $tau_A\/2$。不失一般性，可选择自旋轴使 $H tilde.eq U(1)$ 由 $tau_3\/2$ 生成。陪集空间 $S U(2)\/U(1)$ 于是由于内自同构 $R(g) = R^(-1) g R$（$g in S U(2)$，$R = i tau_3$）而对���。这使把陪集代表元 $U(pi)$ 映射到单位矢量变量 $bold(n)(pi) in S^2$ 成为可能：

#eqn("9.47")[$ tau dot bold(n)(pi) equiv N(pi) = U(pi)^2 tau_3 = U(pi) tau_3 U(pi)^(-1) . $]

矩阵场 $N(pi)$ 在 $G$ 的伴随表示中线性变换。因此 $G$ 协变导数（9.8）归结为

#eqn("9.48")[$ D bold(n)(pi) = dif bold(n)(pi) + bold(A) times bold(n)(pi) , $]

其中 $bold(A)_mu$ 是 $S U(2)$ 背景规范场的三重态。协变导数 $D_mu bold(n)(pi)$ 是构造（反）铁磁体 EFT 的基本构造块。

除内部自旋对称性外，我还假定连续时空平移与连续空间旋转不变性。当然这只是真实材料的粗略理想化，其中这种理想对称性可能被各种微扰显式破缺。特别包括底层晶格诱导的各向异性与自旋–轨道耦合效应。不过我先假定理想无微扰极限。显式对称破缺的一些现象学后果概述推迟到 9.2.3 节。

=== 9.2.1 幂计数与有效拉格朗日量

（反）铁磁体 EFT 导数展开的一般哲学与 9.1.1 节详述的 ChPT 密切相似。不过两类情形由于（反）铁磁磁振子谱的定性差异而大不相同。我从更非平凡、真正非相对论性的铁磁体情形开始。

===== 9.2.1.1 铁磁体

铁磁磁振子的能量至少在长波极限下在动量上是二次的。为给给定费曼图赋予良定义次数，因此把动量计为 1 阶、能量计为 2 阶。磁振子的薛定谔型传播子于是总次数为 $-2$。与（9.3）密切平行，费曼图 $bold(Gamma)$ 的次数成为

#eqn("9.49")[$ "deg" bold(Gamma) = (D + 1) L - 2 I + sum_(s, t) (s + 2t) V_(s, t) . $]

这里 $V_(s, t)$ 表示来自 $cal(L)_("eff")^((s, t))$（有效拉格朗日量中含 $s$ 个空间导数与 $t$ 个时间导数的部分）的顶点数。如前，传播子数 $I$ 可通过 $I = L + sum_(s, t) V_(s, t) - 1$ 消去，导致最终结果

#eqn("9.50")[$ "deg" bold(Gamma) = 2 + (D - 1) L + sum_(s, t) (s + 2t - 2) V_(s, t) . $]

导数展开的 LO，$"deg" bold(Gamma) = 2$，对应于所有顶点满足 $s + 2t = 2$ 的树级图（$L = 0$）。因此 LO 有效拉格朗日量由 $cal(L)_("eff")^((0, 1))$ 与 $cal(L)_("eff")^((2, 0))$ 组成。构造它们之前，让我们简要考虑导数展开更高阶。

首先注意与 ChPT 不同，这里即使在 $D = 2$ 时空维也有良好定义的导数展开。确实，可由导数耦合低能 EFT 描述的铁磁序甚至存在于一维自旋链中。这是 B 型 NG 玻色子特有的，我将在 15.2 节说明。

导数展开的 NLO 究竟由什么构成取决于维数。对 $D = 2$（铁磁链），NLO 对应于 $"deg" bold(Gamma) = 3$。它收集来自所有顶点取 LO 拉格朗日量的单圈图贡献，以及来自含一个 $cal(L)_("eff")^((3, 0))$ 顶点的树级图贡献（如果存在这样的算符；它们可能被宇称禁止）。另一方面，在 $D = 4$ 维（块体铁磁体），有两种选项。若允许 $cal(L)_("eff")^((3, 0))$，则含一个该顶点的树级图构成 $"deg" bold(Gamma) = 3$ 的唯一贡献。否则 NLO 对应于 $"deg" bold(Gamma) = 4$，由含一个来自 $cal(L)_("eff")^((4, 0))$、$cal(L)_("eff")^((2, 1))$ 或 $cal(L)_("eff")^((0, 2))$ 顶点的树级图组成。至并包括 NLO，没有量子修正；圈只在 $"deg" bold(Gamma) = 5$ 开始贡献。也许最有趣的是 $D = 3$（薄铁磁薄膜或层）情形。除非可能存在 $cal(L)_("eff")^((3, 0))$，这里 NLO 是 $"deg" bold(Gamma) = 4$。它同时包括所有顶点取 LO 拉格朗日量的单圈图与含一个 NLO 拉格朗日量顶点的树级图。

显然，导数展开的设置非常敏感地依赖具体材料选择（影响宇称等离散对称性）与样品（控制维数 $D$）。因此我把讨论限于 LO 有效拉格朗日量。至四阶导数可能算符的详细分类，包括离散晶体对称性与时间反演对称性效应，见 [17]。

LO 拉格朗日量的 $cal(L)_("eff")^((2, 0))$ 部分很平凡。按 8.2 节一般分析，预期它为 $kappa_(a b) delta^(r s) Omega_r^a Omega_s^b$ 类型，其中耦合 $kappa_(a b)$ 必须在 $H tilde.eq U(1)$ 伴随作用下不变。规范化 MC 形式（9.7）的破缺部分现在取具体形式

#eqn("9.51")[$ Omega_perp(pi, A) = -i/2 U(pi)^(-1) D N(pi) U(pi) tau_3 = i/2 tau_3 U(pi)^(-1) D N(pi) U(pi) . $]

$Omega_perp$ 与自身对称张量乘积的 $H$ 不变部分通过取迹投影出来。这立即导致拉格朗日量

#eqn("9.52")[$ cal(L)_("eff")^((2, 0)) = -(rho_s)/4 tr[D N(pi) dot D N(pi)] = -(rho_s)/2 delta^(r s) D_r bold(n)(pi) dot D_s bold(n)(pi) . $]

参数 $rho_s$ 称为自旋刚度，控制“弯曲”均匀基态磁化产生的梯度能量。

#notebox[
  在 $d = 2$ 空间维，还可以用反对称张量乘积 $lambda_(a b) epsilon^(r s) Omega_r^a Omega_s^b$ 构造不变算符。这导致算符 $epsilon^(r s) bold(n) dot (D_r bold(n) times D_s bold(n))$。无背景场时，后者是纯表面项；它在 $RR^2$ 上的积分在归一化意义下给出映射 $bold(n) : RR^2 -> S^2$ 的布劳威尔度。然而 EFT 耦合到背景规范场时不再如此。简短计算表明，至多差表面项，$epsilon^(r s) bold(n) dot (D_r bold(n) times D_s bold(n)) tilde.eq epsilon^(r s) bold(n) dot bold(F)_(r s)$，其中 $bold(F)_(mu nu) = partial_mu bold(A)_nu - partial_nu bold(A)_mu + bold(A)_mu times bold(A)_nu$ 是背景场强。加入拉格朗日量后，该算符将修改自旋波 EoM；参见 8.3 节关于 EoM 的讨论。下文中仍忽略这一 EFT 贡献。第一，它只存在于 $d = 2$ 维，而且破坏时间反演（在其下 $bold(n)(bold(x), t) -> -bold(n)(bold(x), -t)$）。第二，它需要特定非平凡背景才非零，因而对自由磁振子传播没有影响。
]

现在关注 LO 拉格朗日量的 $cal(L)_("eff")^((0, 1))$ 部分。按 8.2 节一般讨论，它读作

#eqn("9.53")[$ cal(L)_("eff")^((0, 1)) = -M omega_a^3(pi) dot(pi)^a + M nu_A^3(pi) A_0^A , $]

其中 $M$ 是铁磁基态中的自旋（磁化）密度。（9.53）第二项等于 $M bold(A)_0 dot bold(n)(pi)$。为计算第一项，通过与 $tau_3$ 取迹投影出 MC 形式的第三分量。然后应用指数参数化 $U(pi) = exp(i pi^a tau_a\/2)$ 并使用（7.31）：

  #eqn("9.54")[$ -M omega_a^3(pi) dot(pi)^a = i M tr(tau_3 U(pi)^(-1) partial_0 U(pi)) = -M/2 dot(pi)^a integral_0^1 dif tau tr(tau_3 U(tau pi)^(-1) tau_a U(tau pi)) \
    quad = -M dot(pi)^a integral_0^1 dif tau n^a(tau pi) approx M pi^a integral_0^1 dif tau dot(n)^a(tau pi) , $]

其中 $approx$ 表示至多相差全导数。指标 $a$ 遍历 $1, 2$，不过可以形式上把 $pi^a$ 延拓为三分量矢量 $pi$ 并写出 $pi^a dot(n)^a = pi dot dot(bold(n)) = (bold(n) times pi) dot (bold(n) times dot(bold(n)))$。用定义（9.47）求导 $partial_tau N(tau pi)$，得到 $bold(n)(tau pi) times pi = partial_tau bold(n)(tau pi)$。把所有部分合在一起，便到达铁磁体 LO 有效拉格朗日量的最终表达式：

#eqn("9.55")[$ cal(L)_("eff")^("LO") = M integral_0^1 dif tau partial_tau bold(n)(tau pi) dot [bold(n)(tau pi) times dot(bold(n))(tau pi)] + M bold(A)_0 dot bold(n)(pi) - (rho_s)/2 delta^(r s) D_r bold(n)(pi) dot D_s bold(n)(pi) . $]

（9.55）第二项是通常自旋与外磁场的塞曼耦合，第三项表示自旋构型的梯度能量。不过第一项值得评论，因为对参数 $tau$ 的积分使它看起来非局域。为去掉积分，退一步。考虑单参数场族 $bold(n)(tau, pi)$，$tau in [0, 1]$，使得 $bold(n)(0, pi) = (0, 0, 1) equiv bold(n)_0$（基态），$bold(n)(1, pi) = bold(n)(pi)$。（9.55）使用的显式插值对应于 $bold(n)(tau, pi) = bold(n)(tau pi)$。容易检查，对场的任何光滑形变 $delta bold(n)(tau, pi)$，作用量变分只依赖 $delta bold(n)(1, pi) = delta bold(n)(pi)$。因此 $tau = 0$ 与 $tau = 1$ 极限之间的具体插值选择无关紧要。为简单假定 $n^3(bold(x), t)$ 作为时空函数处处非负，可以把插值改为

#eqn("9.56")[$ bold(n)(tau, pi) = (tau n^1(pi), tau n^2(pi), sqrt(1 - tau^2 [(n^1(pi))^2 + (n^2(pi))^2])) , $]

使得可以对 $tau$ 积分：

#eqn("9.57")[$ cal(L)_("eff")^("LO") = -M (epsilon_(a b) n^a(pi) dot(n)^b(pi))/(1 + n^3(pi)) + M bold(A)_0 dot bold(n)(pi) - (rho_s)/2 delta^(r s) D_r bold(n)(pi) dot D_s bold(n)(pi) . $]

这是我们能做到的最远。拉格朗日量是局域的，并在 $H tilde.eq U(1)$ 下明显不变。此外，它只通过 $bold(n)(pi)$ 依赖 NG 场 $pi^a$，因而并不依赖最初用于推导（9.55）的 $U(pi)$ 指数参数化。

===== 9.2.1.2 反铁磁体

就有效拉格朗日量构造而言，反铁磁体比铁磁体简单得多。谱由两个 A 型 NG 玻色子组成，其能量在长波极限下在动量上线性。为幂计数，因此必须同等对待空间与时间导数。所得给定费曼图次数的表达式是 ChPT 中（9.4）的平凡推广：

#eqn("9.58")[$ "deg" bold(Gamma) = 2 + (D - 2) L + sum_(s, t) (s + t - 2) V_(s, t) . $]

与 ChPT 的唯一区别是空间与时间导数可以独立进入有效拉格朗日量。

由于相同的对称破缺模式，构造 EFT 的构造块对铁磁体与反铁磁体相同。主要区别是后者缺少带单个时间导数的部分 $cal(L)_("eff")^((0, 1))$；反铁磁体净磁化为零。LO 拉格朗日量于是由 $cal(L)_("eff")^((2, 0))$ 与 $cal(L)_("eff")^((0, 2))$ 组成，可以立即写出：

#eqn("9.59")[$ cal(L)_("eff")^("LO") = (rho_s)/(2v^2) [D_0 bold(n)(pi) dot D_0 bold(n)(pi) - v^2 delta^(r s) D_r bold(n)(pi) dot D_s bold(n)(pi)] . $]

有两个独立参数，容易与物理可观测量联系。自旋刚度 $rho_s$ 测量序参量的梯度能量，而 $v$ 结果是反铁磁磁振子的相速度。

与铁磁体类似，LO 之外的导数展开组织敏感依赖 $D$ 以及宇称或时间反演等离散对称性的存在。因此我在这里停止幂计数讨论，转向 LO 时 EFT 的后果。

=== 9.2.2 运动方程与磁振子谱

我们已经知道铁磁体与反铁磁体中磁振子的数目与类型。不过 EFT 告诉我们更多，特别是相应序参量涨落的样子。为此丢弃背景规范场并推导对应于 LO 有效拉格朗日量的 EoM。

从铁磁体开始。如上面所暗示，对（9.55）变分给出 $tau$ 中的一个表面项，这允许仅用 $delta bold(n)(pi)$ 写出作用量变分：

#eqn("9.60")[$ delta S_("eff")^("LO") = integral d^D x delta bold(n) dot [M bold(n) times dot(bold(n)) + rho_s nabla^2 bold(n)] . $]

变分 $delta bold(n)$ 不是任意的，而应保持 $bold(n)$ 在陪集空间即单位球面 $S^2$ 上。换言之，$delta bold(n)$ 应是球面的切矢量。因此 $delta S_("eff")^("LO")$ 为零要求

#eqn("9.61")[$ M bold(n) times dot(bold(n)) + rho_s nabla^2 bold(n) = lambda bold(n) ; $]

$lambda$ 可以解释为约束 $bold(n) dot bold(n) = 1$ 的拉格朗日乘子。通过与 $bold(n)$ 取叉积可消去它，得到朗道–栗弗席兹方程：

#eqn("9.62")[$ dot(bold(n)) = (rho_s)/M bold(n) times nabla^2 bold(n) . $]

此前在 4.3.1 节，我从自旋变量 $bold(n)(bold(x))$ 的假定泊松括号利用场论哈密顿（辛）形式推导了这一方程；参见（4.29）。铁磁体的拉格朗日与哈密顿描述当然等价。例如，辛 2-形式（4.33）可通过注意到按（9.53）辛势为 $-M omega^3$ 恢复。其外微分容易用 MC 方程（8.11）计算。这表明 $bold(n)(bold(x))$ 的基本泊松括号已经自动建立在铁磁体的低能拉格朗日 EFT 中。

由于非线性，求解朗道–栗弗席兹方程（9.62）是困难问题。容易做的是把方程在基态附近小涨落中线性化。代入 $bold(n) = bold(n)_0 + delta bold(n)$ 并只保留 $delta bold(n)$ 线性项，得到

#eqn("9.63")[$ dot(delta bold(n)) = (rho_s)/M bold(n)_0 times nabla^2 delta bold(n) . $]

现在可以用拟设

#eqn("9.64")[$ delta bold(n)(bold(x), t) = bold(A) e^(-i E t) e^(i bold(p) dot bold(x)) $]

寻找平面波解，其中 $bold(A)$ 是正交于 $bold(n)_0 = (0, 0, 1)$ 的复振幅。把拟设代入（9.63）表明能量与动量满足典型 B 型 NG 玻色子的色散关系

#eqn("9.65")[$ E(bold(p)) = (rho_s)/M bold(p)^2 . $]

振幅必须满足约束 $i bold(A) = bold(n)_0 times bold(A)$。这被任意 $bold(A) prop (1, -i, 0)$ 解出。铁磁自旋波在垂直于基态磁化方向 $bold(n)_0$ 的平面内圆偏振，与动量 $bold(p)$ 方向无关。这可以理解为单个自旋绕自旋极化背景产生的有效磁场的拉莫尔进动。

反铁磁体可以用同样方式处理，没有拉格朗日量中单时间导数算符带来的复杂性。由（9.59）得到的 EoM 可以写成

#eqn("9.66")[$ (rho_s)/(v^2) (partial_0^2 bold(n) - v^2 nabla^2 bold(n)) = lambda bold(n) , $]

其中 $lambda$ 是拉格朗日乘子。在基态 $bold(n)_0$ 附近线性化后，我们发现与（9.64）同一般形式的平面波解。不过色散关系现在是 $E(bold(p)) = v abs(bold(p))$，典型 A 型 NG 玻色子。复振幅 $bold(A)$ 必须正交于 $bold(n)_0$。我们得出结论：反铁磁自旋波也在垂直于 $bold(n)_0$ 方向的平面内偏振，与动量方向无关。不过偏振可以是线性的、圆的，或一般椭圆的。因此有两种不同、独立类型的反铁磁磁振子，可选为线偏振。

=== 9.2.3 对称破缺微扰的效应

迄今我们假定了 $S U(2)$ 自旋旋转、连续时空平移与空间旋转的严格对称性。现在简要考虑一些现象学上重要的微扰效应。它们可以分成两大类：由外场控制的微扰，以及给定材料内禀的微扰。

（反）铁磁体中自旋可暴露于的最自然可调微扰是外磁场 $bold(B)$。只要其对轨道自由度的效应可忽略，磁场直接耦合到 $G tilde.eq S U(2)$ 的守恒电荷：总自旋。因此可把它当作矢量值化学势。在低能 EFT 中，这通过令 $bold(A)_mu(bold(x)) = delta_mu^0 bold(B)(bold(x))$ 实现；自旋磁矩被吸收进 $bold(B)$ 的定义。现在我将说明把 $bold(B)$ 当作背景规范场允许我们对磁振子谱作一些精确陈述。重要的是，我们不必向拉格朗日量引入任何新的任意参数。

#example("9.6", [
  按（9.55），外磁场对铁磁体的效应通过向拉格朗日量添加塞曼项 $M bold(B) dot bold(n)(pi)$ 来考虑。只要磁场均匀（下文中我将如此假定），基态 $bold(n)_0$ 也保持均匀。不过其取向不再任意，而必须平行于 $bold(B)$。磁场选择唯一稳定平衡态。对磁振子谱的效应也容易算出。朗道–栗弗席兹方程（9.62）左边必须通过替换 $dot(bold(n)) -> D_0 bold(n) = dot(bold(n)) + bold(B) times bold(n)$ 修改。线性化后，平面波磁振子解仍是在垂直于 $bold(n)_0 parallel bold(B)$ 的平面内圆偏振。磁场的唯一效应是色散关系（9.65）的常数平移：
  #eqn("9.67")[$ E(bold(p)) = abs(bold(B)) + (rho_s)/M bold(p)^2 . $]
  铁磁体对均匀磁场响应如此简单的原因是 $bold(B)$ 耦合到的守恒电荷保持未破缺。因此能级可以用自旋在 $bold(B)$ 方向的投影标记。具有自旋 $S$（相对基态）的态激发能量将被磁场平移 $-S abs(bold(B))$。铁磁基态最大极化，单个磁振子携带比基态少一个单位的自旋。这解释了为什么磁振子获得等于 $abs(bold(B))$ 的能隙。这是一个精确结果，在导数展开所有阶成立；铁磁磁振子是 6.4.3 节意义下有质量 NG 玻色子的例子。
])

#example("9.7", [
  磁场对反铁磁体的效应不那么平凡。按（9.59），其 LO 拉格朗日量（除 $bold(B)$ 外无其他微扰）成为
  #eqn("9.68")[$ cal(L)_("eff")^("LO") = (rho_s)/(2v^2) [(partial_0 bold(n)(pi) + bold(B) times bold(n)(pi))^2 - v^2 delta^(r s) partial_r bold(n)(pi) dot partial_s bold(n)(pi)] . $]
  相应哈密顿量密度为
  #eqn("9.69")[$ cal(H)_("eff")^("LO") = (rho_s)/(2v^2) [(partial_0 bold(n)(pi))^2 - (bold(B) times bold(n)(pi))^2 + v^2 delta^(r s) partial_r bold(n)(pi) dot partial_s bold(n)(pi)] . $]
  基态的响应与铁磁体很不同：能量由任何 $bold(n)_0 perp bold(B)$ 最小化。因此绕 $bold(B)$ 方向自旋旋转的 $U(1)$ 群自发破缺。我们预期谱包含一个真正 NG 玻色子，而另一个磁振子应从磁场获得能隙。\
  为明确看出这一点，令 $bold(B) = (0, 0, abs(bold(B)))$，$bold(n)_0 = (1, 0, 0)$。可以用 $n^2$ 与 $n^3$ 作为序参量的两个独立涨落，并把后者参数化为
  #eqn("9.70")[$ bold(n)(bold(x)) = (sqrt(1 - [(n^2(bold(x)))^2 + (n^3(bold(x)))^2]), n^2(bold(x)), n^3(bold(x))) . $]
  按涨落二阶展开并至多相差全时间导数，拉格朗日量读作
  #eqn("9.71")[$ cal(L)_("eff")^("LO") approx (rho_s)/(2v^2) sum_(i = 2, 3) [(partial_0 n^i)^2 - v^2 nabla n^i dot nabla n^i] + B^2 (1 - (n^3)^2) + ... . $]
  这清楚表明 $n^2(bold(x))$ 保持无能隙，正如预期。另一方面，$n^3(bold(x))$ 模式获得能隙，其完整色散关系为 $E(bold(p)) = sqrt(v^2 bold(p)^2 + B^2)$。结论 $E(0) = abs(bold(B))$ 是精确的。理想反铁磁体在均匀磁场中的谱包含一个真正 NG 玻色子与一个有质量 NG 玻色子。
])

与外部场效应相反，底层晶格诱导的微扰是给定材料内禀的，因而不能“关闭”。其中突出的是微观相互作用空间或自旋结构中的各向异性。我满足于最简单说明性例子，即区分一个自旋轴与另外两个轴的晶体各向异性：

#eqn("9.72")[$ cal(L)_("pert") = epsilon (n^3)^2 . $]

对 $epsilon > 0$，微扰偏好沿第三轴自旋排列；这种各向异性称为易轴。在相反情形 $epsilon < 0$，沿第一或第二轴自旋排列更受偏好。这是易面各向异性。易轴与易面各向异性对铁磁体与反铁磁体的效应很不同。因此最好分开讨论。每种情形中，我先确定基态，再把拉格朗日量按涨落二阶展开。

#example("9.8", [
  从铁磁体开始。无背景规范场但存在各向异性时，拉格朗日量（9.57）变为
  #eqn("9.73")[$ cal(L)_("eff")^("LO") = -M (epsilon_(a b) n^a dot(n)^b)/(1 + n^3) - (rho_s)/2 delta^(r s) partial_r bold(n) dot partial_s bold(n) + epsilon (n^3)^2 . $]
  在易轴铁磁体中，基态除整体符号外唯一：$bold(n)_0 = (0, 0, 1)$。两个独立涨落可取为 $n^1$ 与 $n^2$。各向异性与基态都保持绕第三轴自旋旋转的 $U(1)$ 对称性。因此可以寻找作为该对称性本征态的简正模式。这启发引入复场 $psi equiv (n^1 + i n^2)\/sqrt(2)$。丢弃基态能量密度并把拉格朗日量按 $psi$ 二阶展开，得到
  #eqn("9.74")[$ cal(L)_("eff")^("LO") approx i M psi^dagger partial_0 psi - rho_s nabla psi^dagger dot nabla psi - 2 epsilon psi^dagger psi + ... . $]
  这导致薛定谔型方程，描述圆偏振自旋波，色散关系为
  #eqn("9.75")[$ E(bold(p)) = sqrt((2 epsilon)/M + (rho_s)/M bold(p)^2) . $]
  各向异性给磁振子能隙，因为在优选基态中自发破缺的 $S U(2)$ 两个生成元也被显式破缺。与（9.67）对比，（9.75）预言的能隙 $E(0) = 2 epsilon\/M$ 只是 LO 结果，将在导数展开更高阶收到修正。下面推导的所有其他磁振子色散关系也同样。磁振子已成为赝 NG 玻色子。\
  在易面情形，任何 $chevron.l n^3 chevron.r = 0$ 的均匀态都最小化能量。选择基态 $bold(n)_0 = (1, 0, 0)$，独立涨落为 $n^2$ 与 $n^3$。用参数化（9.70）展开后，拉格朗日量变为
  #eqn("9.76")[$ cal(L)_("eff")^("LO") approx M n^3 partial_0 n^2 - (rho_s)/2 sum_(i = 2, 3) nabla n^i dot nabla n^i - abs(epsilon) (n^3)^2 + ... . $]
  我们已经在 3.2.1 节找到这类拉格朗日量的谱，因此可以直接写出最终结果：
  #eqn("9.77")[$ E(bold(p)) = (rho_s \/ M) abs(bold(p)) sqrt(bold(p)^2 + (2 abs(epsilon))/rho_s) . $]
  色散关系仍无能隙但变为线性。这是因为各向异性留下的 $U(1)$ 自旋旋转群现在自发破缺。各向异性把磁振子变成了 A 型 NG 玻色子。
])

#example("9.9", [
  接下来转向反铁磁体，这次分析容易得多。无背景规范场但加入各向异性项时，拉格朗日量（9.59）变为
  #eqn("9.78")[$ cal(L)_("eff")^("LO") = (rho_s)/(2v^2) [(partial_0 bold(n))^2 - v^2 delta^(r s) partial_r bold(n) dot partial_s bold(n)] + epsilon (n^3)^2 . $]
  这个拉格朗日量在 $n^i$ 的自旋指标上对角。因此识别基态及其独立涨落后可以立即读出谱。在易轴反铁磁体中，基态为 $bold(n)_0 = (0, 0, 1)$（至多差符号），其涨落为 $n^1, n^2$。它们激发两个有能隙磁振子：
  #eqn("9.79")[$ E_(1, 2)(bold(p)) = sqrt(v^2 bold(p)^2 + (2 v^2 epsilon)/rho_s) . $]
  可以自由选择独立自旋波的基，线性的、圆的或一般椭圆的。另一方面，在易面情形，可选择基态 $bold(n)_0 = (1, 0, 0)$，涨落为 $n^2, n^3$。这里发现两个不同激发分支，具有不同色散关系，对应于线偏振自旋波：
  #eqn("9.80")[$ E_2(bold(p)) = v abs(bold(p)) , quad E_3(bold(p)) = sqrt(v^2 bold(p)^2 + (2 v^2 abs(epsilon))/rho_s) . $]
  一个激发保持无能隙的原因是存在一个被微扰留下并自发破缺的严格 $U(1)$ 对称性。
])

我将用自旋系统中一个非常奇特并导致迷人现象学的微扰例子结束讨论。直到现在，我基于空间旋转不变性排除了 $cal(L)_("eff")^((1, 0))$ 的存在。然而事实上，只要满足两个条件，就可以构造不破坏旋转的带单个空间导数的算符。第一，宇称必须破缺，通常由底层晶格结构破缺。第二，必须计入自旋–轨道耦合。这把空间（轨道）旋转与自旋旋转的分别对称性破缺为单个 $S U(2)$，在其下空间坐标 $bold(x)$ 与自旋矢量 $bold(n)$ 同时变换。于是可以向（反）铁磁体拉格朗日量添加贾洛申斯基–守谷（DM）项：

#eqn("9.81")[$ cal(L)_("eff")^((1, 0)) = -(2 pi rho_s)/(lambda_("DM")) bold(n) dot (nabla times bold(n)) , $]

其中 $lambda_("DM")$ 是量纲为长度的新参数。这一长度标度由具体材料选择固定，通常远大于底层晶格尺度。例如在 MnSi 中 $lambda_("DM") approx 18 "nm"$，在 FeGe 中 $lambda_("DM") approx 70 "nm"$ [18]。这证明把微扰耦合 $2 pi rho_s \/ lambda_("DM")$ 当作幂计数中次数 1 的小参数是合理的。于是 $cal(L)_("eff")^((1, 0))$ 可以一致地包含进导数展开的 LO。

#example("9.10", [
  如果限制到与时间无关的自旋构型，DM 相互作用诱导的基态可以联合讨论铁磁体与反铁磁体。无外部规范场与各向异性时，LO 哈密顿量简化为
  #eqn("9.82")[$ cal(H)_("eff")^("LO") = (rho_s)/2 delta^(r s) partial_r bold(n) dot partial_s bold(n) + (2 pi rho_s)/(lambda_("DM")) bold(n) dot (nabla times bold(n)) . $]
  最小能量条件通过“配方”得到：
  #eqn("9.83")[$ cal(H)_("eff")^("LO") approx (rho_s)/2 [(nabla dot bold(n))^2 + (nabla times bold(n))^2] + (2 pi rho_s)/(lambda_("DM")) bold(n) dot (nabla times bold(n)) = (rho_s)/2 (nabla dot bold(n))^2 + (rho_s)/2 (nabla times bold(n) + (2 pi)/(lambda_("DM")) bold(n))^2 - (2 pi^2 rho_s)/(lambda_("DM")^2) . $]
  第二项由任何满足一阶微分方程 $nabla times bold(n) = -(2 pi \/ lambda_("DM")) bold(n)$ 的自旋构型最小化。这无需进一步条件就保证第一项 $(nabla dot bold(n))^2$ 最小化，从而整个哈密顿量最小化。\
  现在暂时忘记 $bold(n)(bold(x))$ 在任何 $bold(x)$ 应为单位矢量，把它傅里叶变换到动量空间。动量 $bold(p)$ 平面波的复振幅 $bold(n)_bold(p)$ 于是服从条件 $i bold(p) times bold(n)_bold(p) = -(2 pi \/ lambda_("DM")) bold(n)_bold(p)$。这要求对任何使 $bold(n)_bold(p)$ 非零的 $bold(p)$，有 $bold(p) perp bold(n)_bold(p)$ 且 $abs(bold(p)) = 2 pi \/ lambda_("DM")$。这赋予参数 $lambda_("DM")$ 由 DM 相互作用诱导的空间非均匀序的波长解释。然而固定 $abs(bold(p))$ 的平面波任意线性组合不被约束 $bold(n) dot bold(n) = 1$ 允许。不深入技术细节，让我给出最终结果。\
  基态对应于一条右手螺旋（$lambda_("DM") > 0$）或左手螺旋（$lambda_("DM") < 0$）。螺旋轴方向任意，并自发破缺空间旋转与自旋旋转对称性。为说明选择其沿 $z$ 轴，且在 $z = 0$ 时 $bold(n)$ 沿 $x$ 轴，基态成为
  #eqn("9.84")[$ chevron.l bold(n)(bold(x)) chevron.r = (cos (2 pi z)/lambda_("DM"), sin (2 pi z)/lambda_("DM"), 0) . $]
  存在 DM 相互作用时，自旋系统成为螺旋磁体。\
  螺旋磁体的磁振子谱不亚于其基态迷人。若底层自旋序为铁磁的，则只有一个磁振子分支（参见例子 6.5）。它具有不寻常的强各向异性色散关系。沿螺旋轴，对远长于 $lambda_("DM")$ 的波长，能量在动量上线性，而在两个横向方向上是二次的 [19]。此外可以证明，前一种情形自旋波是线偏振的，而后一种情形像铁磁体中通常那样圆偏振。
])

=== 9.2.4 铁磁体的一些拓扑方面

自旋系统有趣特征清单并不止于各种微扰可诱导的大量织构。特别是铁磁体展现出一些可由有效拉格朗日量 $cal(L)_("eff")^((0, 1))$ 部分追溯的迷人拓扑性质。下面给出简要样本。希望更多了解自旋系统拓扑的读者可参阅 [20]。

让我们从把铁磁体拉格朗日量（9.55）的单时间导数部分改写成暴露其几何性质的形式开始。假设场 $bold(n)(bold(x), t)$ 当 $t -> plus.minus infinity$ 时趋于常数；这是为场建立变分原理的通常假定。于是视为 $tau$ 与 $t$ 的函数，$bold(n)$ 把 $[0, 1] times RR$ 映射到 $S^2$ 上的“圆盘” $D$，其边界 $bold(Gamma)$ 携带物理场（$tau = 1$）。由（9.55）定义的作用量可以写成

#eqn("9.85")[$ S_("eff")^("LO")\{bold(n), A\} = M integral d^d x integral_D Omega[bold(n)](bold(x), t, tau) + ... , $]

其中 $Omega[bold(n)] equiv bold(n) dot (partial_t bold(n) times partial_tau bold(n)) dif t and dif tau$；省略号表示（9.55）第二、三项的时空积分。注意 $bold(n) dot (dif bold(n) times dif bold(n))$ 是 $S^2$ 上的面积形式。因此作用量几何上由 $S^2$ 上以曲线 $bold(Gamma)$ 为边界的区域面积决定；可视化见图 9.3。

#figcetz("9.3", [铁磁体有效拉格朗日量（9.55）中单时间导数项的几何解释。自旋构型 $bold(n)(bold(x), t)$ 把时间轴映射到陪集空间 $S^2$ 上的闭合曲线 $bold(Gamma)$。拉格朗日量在 $S U(2)$ 自旋旋转下的明显不变性可以通过把积分从 $bold(Gamma)$ 延拓到以 $bold(Gamma)$ 为边界的圆盘 $D$（阴影区域）来保持。], fig_9_3())

但我们怎么知道是哪个区域？我已经表明，光滑改变 $tau = 0$ 与 $tau = 1$ 固定极限之间的插值 $bold(n)(tau, pi)$ 不改变作用量。然而存在相互不能光滑形变的不同映射类。例如可以把插值看作填充图 9.3 所示阴影区域 $D$，或其在球面上的补集。先验地没有办法区分曲线 $bold(Gamma)$ 的“内部”与“外部”。插值 $bold(n)(tau, pi)$ 甚至可以在趋于曲线 $bold(Gamma)$ 之前多次覆盖整个球面。绕开这一内禀歧义的唯一办法是确保它不可物理观测。

为此考虑由同一物理场的两个不同插值 $bold(n)_1(tau, pi)$ 与 $bold(n)_2(tau, pi)$ 扫出的两个区域 $D_1, D_2$，其中 $bold(n)_1(1, pi) = bold(n)_2(1, pi) = bold(n)(pi)$。可以把两个映射粘成单个映射 $tilde(bold(n))(tau, pi)$，$tau in [0, 2]$，令

#eqn("9.86")[$ tilde(bold(n))(tau, pi) equiv bold(n)_1(tau, pi) quad "for" tau in [0, 1] , quad tilde(bold(n))(tau, pi) equiv bold(n)_2(2 - tau, pi) quad "for" tau in [1, 2] . $]

这个新映射满足 $tilde(bold(n))(0, pi) = tilde(bold(n))(2, pi) = bold(n)_0$。由于时间轴紧化到圆周 $S^1$，可以把它看作映射 $S^2 -> S^2$，定义域由变量 $tau, t$ 张成。点 $tau = 0$ 与 $tau = 2$ 是定义域极点，$tau = 1$ 是赤道。因此

#eqn("9.87")[$ integral_(D_1) Omega[bold(n)_1] - integral_(D_2) Omega[bold(n)_2] = 4 pi w[tilde(bold(n))] , $]

其中 $w[tilde(bold(n))]$ 是 $tilde(bold(n))$ 的整数值布劳威尔度（A.145）。结论是铁磁体的经典作用量遭受拓扑歧义，平移 $4 pi M V w[tilde(bold(n))]$，其中 $V$ 是空间体积。EFT 作为量子理论的泛函积分仍将良定义，只要作用量仅模糊到 $2 pi$ 的整数倍。这要求总自旋 $M V$ 量子化为半整数。仅基于陪集空间几何构造的铁磁体低能 EFT，“知道”自旋的量子化！

既然已经确立 $cal(L)_("eff")^((0, 1))$ 拉格朗日量的拓扑本质，让我们看其一些后果。最直接的是贝里相的存在；一般介绍见 [21] 1.5 节，在 NG 玻色子 EFT 中的应用见 [22]。把对应于序参量 $chevron.l bold(n) chevron.r = bold(n)_0$ 的铁磁体量子力学基态记作 $|bold(n)_0 chevron.r$。假设把铁磁体暴露于弱均匀磁场 $bold(B)$。这迫使它把磁化与磁场对齐，使 $chevron.l bold(n) chevron.r equiv bold(n)(bold(B)) = bold(B)\/abs(bold(B))$，相应真空态为 $|bold(n)(bold(B)) chevron.r$。

现在考虑含时磁场 $bold(B)(t)$，并安排 $t = 0$ 时铁磁体态 $|psi(0) chevron.r$ 为真空态 $|bold(n)(bold(B)(0)) chevron.r$。若 $bold(B)(t)$ 随时间变化足够慢，系统态 $|psi(t) chevron.r$ 的演化将是绝热的。可以把基态能量 $E$ 设为零以消去平凡相位因子 $e^(-i E t)$。即使如此，也不能预期 $|psi(t) chevron.r$ 等于 $|bold(n)(bold(B)(t)) chevron.r$。相反，

#eqn("9.88")[$ |psi(t) chevron.r = exp[i gamma_B(t)] |bold(n)(bold(B)(t)) chevron.r , $]

其中 $gamma_B(t)$ 是贝里相。对（9.88）求时间导数并把结果投影到 $|psi(t) chevron.r$ 得到 $dot(gamma)_B(t) = i chevron.l bold(n)(bold(B)(t))|partial_0|bold(n)(bold(B)(t)) chevron.r$。在区间 $[t_1, t_2]$ 上积累的总相位 $integral_(t_1)^(t_2) dot(gamma)_B(t) dif t$ 只依赖 $bold(B)$ 所沿路径，而不依赖其精确时间依赖。为强调贝里相的几何本质，引入贝里联络

#eqn("9.89")[$ omega_B(bold(B)) equiv i chevron.l bold(n)(bold(B))|dif|bold(n)(bold(B)) chevron.r , $]

它是铁磁体所有量子基态空间上的 1-形式。与贝里联络相关的规范自由度相当于对每个 $bold(B)$ 值任意选择 $|bold(n)(bold(B)) chevron.r$ 的相位。由于态 $|bold(n)(bold(B)) chevron.r$ 只依赖 $bold(B)$ 的方向，贝里联络自然在铁磁体陪集空间 $S^2$ 上诱导 1-形式。当磁场变化使其在参数空间中描绘闭合回路时，总贝里相为

#eqn("9.90")[$ gamma_B(bold(Gamma)) = integral_bold(Gamma) omega_B = integral_D dif omega_B . $]

这里 $bold(Gamma)$ 是序参量在过程中描绘的 $S^2$ 上回路，$D$ 是其界定的圆盘，如图 9.3。2-形式 $dif omega_B$ 称为贝里曲率。

要看出贝里相与铁磁体有效拉格朗日量之间的联系，回想用矩阵 $U(pi)$ 对陪集空间的参数化。稍微滥用记号，可写 $|bold(n)(bold(B)) chevron.r = U(pi(bold(B)))|bold(n)_0 chevron.r$。贝里联络于是读作

#eqn("9.91")[$ omega_B = i chevron.l bold(n)_0|U(pi)^(-1) dif U(pi)|bold(n)_0 chevron.r = - chevron.l bold(n)_0|omega(pi)|bold(n)_0 chevron.r = -M V omega^3(pi) . $]

与（9.53）比较可见，除去体积因子，贝里联络恰是定义拉格朗日量密度 $cal(L)_("eff")^((0, 1))$ 的 1-形式。另一方面，由（9.85）与斯托克斯定理可知 $-dif omega^3$ 是 $S^2$ 上的面积形式。因此贝里相（9.90）等于系统总自旋乘以 $D$ 的面积。

数学上，面积 2-形式是 $S^2$ 第二德·拉姆上同调群的单生成元。$cal(L)_("eff")^((0, 1))$ 的拓扑特征源于把这个 2-形式拉回到变量 $tau, t$ 的空间。不过把它拉回到整个时空也产生有趣物理。为简单起见，现在限制到 $d = 2$ 空间维。所得闭时空 2-形式于是与一个流霍奇对偶，惯例归一化为

#eqn("9.92")[$ J^mu[bold(n)] = 1/(8 pi) epsilon^(mu nu lambda) epsilon_(i j k) n^i partial_nu n^j partial_lambda n^k . $]

这个流离壳守恒，类似于 9.1.4 节引入的 GW 流。遵循类比，我们预期密度 $J^0[bold(n)]$ 产生拓扑荷，即场 $bold(n)(bold(x), t)$ 的拓扑不变量。确实，$integral d^2 x J^0[bold(n)](bold(x), t)$ 正是映射 $bold(n) : RR^2 -> S^2$ 的布劳威尔度 $w[bold(n)]$。在 $d = 2$ 维，存在携带非零 $w[bold(n)]$ 值的光滑自旋构型，称为斯格明子，有时称 baby skyrmion，以区别于 QCD 中的对应物。关于这一迷人主题的更多细节见专著 [20]。

现在回想 4.3.1 节概述的铁磁体辛方法。容易显式检查，作为铁磁体相空间上的泛函，$w[bold(n)]$ 与任何其他泛函的泊松括号为零。这是拓扑荷不在相空间生成任何流这一普遍特征的例子。让我们看看若通过插入空间坐标的任意函数来形变 $w[bold(n)]$ 会发生什么。为方便改变整体归一化，定义一类泛函：

#eqn("9.93")[$ Q_f[bold(n)] equiv M/2 integral d^2 x f(bold(x)) epsilon^(r s) epsilon_(i j k) n^i(bold(x)) partial_r n^j(bold(x)) partial_s n^k(bold(x)) . $]

简单练习可验证这些泛函的泊松代数重现 $RR^2$ 上函数代数：

#eqn("9.94")[$ \{Q_f, Q_g\} = Q_(epsilon^(r s) partial_r f partial_s g) equiv Q_\{f, g\} . $]

此外，泛函 $Q_f$ 通过

#eqn("9.95")[$ \{bold(n)(bold(x)), Q_f[bold(n)]\} = epsilon^(r s) partial_r f(bold(x)) partial_s bold(n)(bold(x)) $]

在相空间上生成流。有趣的是，这使把 $P^r equiv Q_(epsilon^(r s) x^s)$ 识别为空间平移生成元即动量成为可能。真正的惊喜现在来了：按（9.94），

#eqn("9.96")[$ \{P^r[bold(n)], P^s[bold(n)]\} = 4 pi M epsilon^(r s) w[bold(n)] . $]

对携带非零 $w[bold(n)]$ 的斯格明子，动量两个分量彼此不对易。这有简单物理解释。也就是说，对非零 $w[bold(n)]$，

#eqn("9.97")[$ x_w^r[bold(n)] equiv 1/(8 pi w[bold(n)]) integral d^2 x x^r epsilon^(u v) epsilon_(i j k) n^i(bold(x)) partial_u n^j(bold(x)) partial_v n^k(bold(x)) = -(epsilon^(r s) P^s[bold(n)])/(4 pi M w[bold(n)]) $]

表示拓扑荷分布的中心。无外力时动量守恒意味着荷中心守恒。斯格明子被钉在固定位置，除非施加外场。事实 $\{x_w^r[bold(n)], x_w^s[bold(n)]\} = epsilon^(r s)\/(4 pi M w[bold(n)])$ 提示斯格明子动力学与磁场中带电粒子动力学非常相似。

== 参考文献

#refs[
#ref(1)[R.L. Workman, et al., Prog. Theor. Exp. Phys. 2022, 083C01 (2022). https://doi.org/10.1093/ptep/ptac097]
#ref(2)[V.P. Nair, *Quantum Field Theory: A Modern Perspective* (Springer Science+Business Media, New York, 2005). https://doi.org/10.1007/b106781]
#ref(3)[S. Scherer, M.R. Schindler, *A Primer for Chiral Perturbation Theory*. Lecture Notes in Physics, vol. 830 (Springer, Berlin, 2012). https://doi.org/10.1007/978-3-642-19254-8]
#ref(4)[J. Gasser, H. Leutwyler, Ann. Phys. 158, 142 (1984). https://doi.org/10.1016/0003-4916(84)90242-2]
#ref(5)[J. Gasser, H. Leutwyler, Nucl. Phys. B250, 465 (1985). https://doi.org/10.1016/0550-3213(85)90492-4]
#ref(6)[J. Matoušek, J. Nešetřil, *Invitation to Discrete Mathematics* (Oxford University Press, Oxford, 2009)]
#ref(7)[J.O. Andersen, T. Brauner, C.P. Hofmann, A. Vuorinen, J. High Energy Phys. 08, 088 (2014). https://doi.org/10.1007/JHEP08(2014)088]
#ref(8)[H. Watanabe, T. Brauner, H. Murayama, Phys. Rev. Lett. 111, 021601 (2013). https://doi.org/10.1103/PhysRevLett.111.021601]
#ref(9)[M. Mannarelli, Particles 2, 411 (2019). https://doi.org/10.3390/particles2030025]
#ref(10)[M.E. Peskin, D.V. Schroeder, *An Introduction to Quantum Field Theory* (CRC Press, Boca Raton, 2018). https://doi.org/10.1201/9780429503559]
#ref(11)[J.R. Andersen, et al., Eur. Phys. J. Plus 126, 81 (2011). https://doi.org/10.1140/epjp/i2011-11081-1]
#ref(12)[E. D’Hoker, S. Weinberg, Phys. Rev. D50, 6050 (1994). https://doi.org/10.1103/PhysRevD.50.R6050]
#ref(13)[E. D’Hoker, Nucl. Phys. B451, 725 (1995). https://doi.org/10.1016/0550-3213(95)00265-T]
#ref(14)[T. Brauner, H. Kolešová, Nucl. Phys. B945, 114676 (2019). https://doi.org/10.1016/j.nuclphysb.2019.114676]
#ref(15)[S. Weinberg, *The Quantum Theory of Fields*, vol. II (Cambridge University Press, Cambridge, 1996). https://doi.org/10.1017/CBO9781139644174]
#ref(16)[E. Witten, Nucl. Phys. B223, 422 (1983). https://doi.org/10.1016/0550-3213(83)90063-9]
#ref(17)[J.M. Román, J. Soto, Int. J. Mod. Phys. B13, 755 (1999). https://doi.org/10.1142/S0217979299000655]
#ref(18)[Y. Togawa, Y. Kousaka, K. Inoue, J.I. Kishine, J. Phys. Soc. Jpn. 85, 112001 (2016). https://doi.org/10.7566/JPSJ.85.112001]
#ref(19)[T.R. Kirkpatrick, D. Belitz, Phys. Rev. B72, 180402 (2005). https://doi.org/10.1103/PhysRevB.72.180402]
#ref(20)[J.H. Han, *Skyrmions in Condensed Matter*. Springer Tracts in Modern Physics, vol. 278 (Springer, Berlin, 2017). https://doi.org/10.1007/978-3-319-69246-3]
#ref(21)[D. Tong, https://arxiv.org/abs/1606.06687]
#ref(22)[H. Watanabe, H. Murayama, Phys. Rev. X4, 031057 (2014). https://doi.org/10.1103/PhysRevX.4.031057]
]