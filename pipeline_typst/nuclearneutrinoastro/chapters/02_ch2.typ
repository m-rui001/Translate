#import "../template.typ": *
#import "../tables.typ": *
#import "../cetz_figs.typ": *

= 第 2 章 核天体物理学的数学方法

== 2.1 引言：宇宙元素的核合成

根据目前对宇宙演化的理解，现今观测到的宇宙状态是从一个极高密度且极高温的奇点起源膨胀的结果。利用基于“大爆炸”假说的标准宇宙学模型来描述宇宙的演化，宇宙学核合成在膨胀过程中合适的温度下发生，并一直持续到温度下降导致核反应停止为止。由于质量数 5 和质量数 8 的不稳定性间隙，以及当前宇宙密度和温度的限制，除了氦-4 之外，没有发生显著的宇宙学核合成。然而，众所周知，“大爆炸”核合成产生的锂-7 含量与太阳系中该核素的丰度相当。表 2.1 以及图 2.1 和图 2.2 列出了宇宙学核合成的一些一般特征。

恒星诞生于星际气体，并被认为是其寿命期间发生恒星核合成的场所。现在认为，大多数重元素是在历代恒星中“烹饪”出来的。从表 2.1 以及图 2.1 和图 2.2 可以看出，在大爆炸后的 $10^9$ 年内，恒星形成，恒星核合成活动可以在这些恒星中进行。正是通过对宇宙元素数量分布随原子量变化的详细图谱研究（参见图 2.1 和图 2.2）以及对库仑势垒穿透的考虑，促使 Burbidge 等人 (1957) 提出了如表 2.1 所示的恒星基本核合成过程。氢燃烧将四个氢核转化为一个氦-4 核，可以通过两组不同的核反应发生：质子-质子链和 CNO 循环。CNO 循环最重要的特征是将碳-12 和氧-16 转化为氮-14。氦燃烧通过三体反应跨越了质量数 5 和质量数 8 的不稳定性间隙：$3$ 氦-4 $arrow.r$ 碳-12。氦燃烧包括将氦-4 转化为更重的元素，如碳-12、氧-16 和氖-20。氦燃烧也被认为是慢中子俘获过程（s-过程）的发生地。碳燃烧...

#tab21()

#figimg("2.1", [宇宙中元素的标准丰度分布（以 $"Si" equiv 10^6$ 归一化）（Burbidge 等（1957））], "figures/fig2.1.svg", width: 56%)

#figimg("2.2", [s 过程、r 过程和 p 过程元素的丰度], "figures/fig2.2.svg", width: 50%)

碳燃烧过程包括碳核自身的融合，以构建质量数在 $16 <= A <= 28$ 范围内的核素。氖燃烧是一个短暂的阶段，通过光致蜕变将氖-20 分解为氧-16 和 alpha 粒子。氧燃烧同样产生质量数在 $16 <= A <= 28$ 范围内的元素，但其温度比碳燃烧时更高。在硅燃烧中，主要从硅-28 中释放出强烈的中子、质子和 alpha 粒子流。这些粒子被其他原子核捕获，产生直到铁峰值的元素。因此，在这些合成与分解之间的平衡过程中，产生了具有最高核稳定性的元素。随着恒星内部硅燃烧过程的发生，所谓的稳态恒星核合成便告结束。由铁峰元素组成的恒星核心将会坍缩，且永远不会被核能产生反应所阻止。在坍缩过程中，会产生一个向外穿过恒星传播的冲击波，对其经过的恒星物质进行绝热压缩并由此加热。恒星每个核燃烧壳层的温度都会突然升高，并导致恒星各壳层中的爆发性恒星核合成。这种坍缩的最终阶段和爆发性核合成将被观测为超新星。

恒星核合成最重要的特征之一是，对于铁峰之后的核素（$A > 60$），每个核子的结合能随质量数的增加而减少，且这些原子核具有巨大的库仑势垒（参见图 2.1 和图 2.2）。因此，它们不能通过带电粒子反应形成。据信，这些重元素中的大多数是通过从中子群原子核开始的中子捕获反应产生的。这些反应可以分为两组：如果中子通量较弱，大多数中子捕获链在产物核发生 $beta$ 衰变之前只包含少数几次捕获。由于中子捕获寿命比 $beta$ 衰变寿命慢，这种中子捕获被称为 s-过程。在相反的情况下，如果存在强中子通量，富中子元素将通过快速中子捕获过程形成，其中中子捕获寿命远小于 $beta$ 衰变寿命（r-过程）。还有一些非常稀有的原子核位于稳定线的富质子侧。据信它们是通过 p-过程产生的，在该过程中，s-过程核发生了光致蜕变（图 2.1 和图 2.2）。

顺便提一下，还有一些丰度极低的极轻核（氢-2、氦-3、铍、锂、硼）。它们在宇宙学核合成中产生的数量不足，并且在恒星核合成过程中立即被热核反应破坏。这些原子核被归因于 l-过程：在高能和低能宇宙射线中，由质子或 alpha 粒子对碳、氮和氧核进行的散裂反应。

目前普遍接受的核天体物理学框架已经可以在 Burbidge 等人 (1957) 的经典论文中找到，并且最近在 Fowler (1983) 的诺贝尔奖演讲中进行了回顾。关于在核实验室中进行大范围研究的元素合成核反应的核天体物理学实验室方法，已在 Fowler 等人 (1967, 1975) 的《天体物理学手册》（Handbücher der Astrophysik）中介绍。利用现有的最佳核数据对宇宙学、稳态以及爆发性恒星核合成进行模型计算的结果，总结在由 Biswas 等人 (1980) 编辑的《核合成》（Nucleosynthesis）文章中。本章的目的是为 Fowler 论文（1983，第 154 页表 I 和第 155 页表 II；另见 Bethe 1967）中所描述的核反应率参数化问题做出贡献。在这方面，我们试图延续 Atkinson 和 Houtermans (1929)、Gamow 和 Teller (1938)、Salpeter (1952)、Bahcall (1966) 以及 Critchfield (1972) 的早期研究，正如最近在 Haubold 和 John (1982) 以及 Haubold 和 Mathai (1984) 中所考虑的那样。随后各节中给出的核反应率解析表示的示例，应从更偏向数学的角度阐明核天体物理学领域。它们是本着 Fowler (1974) 在乔治·达尔文讲座中所作评论的精神完成的：“……每一个精确测量或根据良好系统性计算出的反应率，都是确定核合成与能量产生的物理环境及场所的诊断工具。”

== 2.2 热核反应率

在讨论核反应率解析表示的数学方法之前，讨论一些包含热核反应率的基本核天体物理关系将是有益的。该领域的大部分形式体系...
Fowler 等人（1967, 1975）给出了在宇宙学或恒星条件下相互作用粒子的反应率表。
对于最常见的情况，即初始通道中的两个粒子（1 和 2）形成末态通道中的两个粒子（3 和 4）：

#eqn("2.1")[$ 1+2 arrow.r 3+4+E_(12), $]

反应率 $r_(12)$ 定义为（Fowler 等人 1967, 1975；Haubold 和 Mathai 1984）：

#eqn("2.2")[$ r_(12)=(1-1/2 delta_(12))n_1 n_2 < sigma v >_(12), quad [r_(12)]="cm"^(-3)"s"^(-1), $]

其中 $n_1$ 和 $n_2$ 分别是原子核 1 和 2 的数密度，$delta_(12)$ 是 Kronecker 符号，$E_(12)$ 是释放的能量（$E_(12)=(m_1+m_2-m_3-m_4)c^2$），$c$ 表示光速。引入 Kronecker 符号是为了避免当 1 和 2 相同时在反应中重复计数。在式（2.2）中，量 $< sigma v >$ 是反应截面 $sigma$ 与相互作用粒子 1 和 2 的相对速度 $v$ 乘积的热平均值，正如我们将在 2.3 节中看到的，这实际上是热核反应率（2.2）解析表示中最重要的量。对于平均密度为 $rho$ 的气体，粒子 $i$ 的数密度 $n_i$ 可以通过其质量分数 $X_i$ 由以下关系式表示：

#eqn("2.3")[$ n_i=rho N_A (X_i)/(A_i), quad i=1,2,3,4, quad [n_i]="cm"^(-3), $]

其中 $N_A$ 代表阿伏伽德罗常数，$A_i$ 是粒子 $i$ 以原子质量单位计的原子质量（注意 $sum_i X_i=1$）。
粒子 1 与粒子 2 相互作用的平均寿命 $tau_2(1)$ 可由下式给出：

#eqn("2.4")[$ lambda_2(1)&=1/(tau_2(1))=n_2 < sigma v >_(12)=rho N_A (X_2)/(A_2) < sigma v >_(12) \ &=-1/(n_1)(upright(d) n_1 / upright(d)t)_2=-1/(X_1)(upright(d)X_1 / upright(d) t)_2, quad [tau_2(1)]="s"^(-1), $]

其中 $lambda_2(1)$ 是 1 与 2 相互作用的衰变率。式（2.4）中原子核与另一原子核相互作用的平均寿命定义直接显示了量 $< sigma v >$ 与各原子核产生和消灭的动力学方程之间的联系（Haubold 和 Mathai 1984）。
反应（2.1）的能量产生率 $epsilon_(12)$ 定义为：

#eqn("2.5")[$ epsilon_(12)=1/rho r_(12) E_(12), quad [epsilon_(12)]="erg" "g"^(-1)"s"^(-1), $]

其中 $E_(12)$ 是单次反应（2.1）中释放的能量。

根据定义，式（2.2）中的量 $< sigma v >$ 源于对相应反应截面乘以反应粒子的相对速度，再乘以粒子相对速度分布函数的积分：

#eqn("2.6")[$ < sigma v >=integral_0^(infinity) upright(d)^3 v sigma(v) v f(v)=integral_0^(infinity) upright(d)E sigma(E) ( (2E)/mu )^(1/2) f(E), quad [< sigma v >]="cm"^3 "s"^(-1), $]

其中 $upright(d)^3 v = 4 pi v^2 upright(d)v$；质心系中粒子的动能为 $E = mu v^2 / 2$，粒子的约化质量记为 $mu = (m_1 m_2)/(m_1 + m_2)$，反应截面分别为 $sigma(v)$ 和 $sigma(E)$。式（2.6）包含了我们预期用于描述在宇宙演化某些阶段以及恒星深层内部的高温中等密度等离子体中发生的核粒子间反应的基本量：出于量子力学原因的粒子反应截面，以及出于统计力学原因的反应粒子速度分布函数。
强相互作用、电磁相互作用和弱相互作用的时间反演不变性导致了正向和反向核反应截面之间的一个重要关系，此处应予以注意（参见 Blatt 和 Weisskopf 1959）：

#eqn("2.7")[$ (sigma_(34))/(sigma_(12))=( (1+delta_(34)) )/( (1+delta_(12)) ) (g_1 g_2)/(g_3 g_4) (A_1 A_2 E_(12))/(A_3 A_4 E_(34)), $]

对于式（2.6）中的量 $< sigma v >$，该关系读作：

#eqn("2.8")[$ (< sigma v >_(34))/(< sigma v >_(12))=( (1+delta_(34)) g_1 g_2 )/( (1+delta_(12)) g_3 g_4 ) ( (A_1 A_2)/(A_3 A_4) )^(3/2) exp(- (E_(34)-E_(12))/(k T) ), $]

其中 $g_i$ 表示自旋统计权重 $g_i = (2s_i + 1), i=1,2,3,4$。在高温下，许多核能级被占据，式（2.8）中的 $g_i$ 变为配分函数。式（2.7）强调了微观可逆性原理，式（2.8）代表了细致平衡原理（见 Haubold 和 Mathai 1984）。上述所有关系都被认为对非简并气体和非相对论粒子速度下的反应有效。

== 2.3 速度分布函数与核截面：麦克斯韦-玻尔兹曼分布函数

Fowler 等人（1967, 1975）的图表中给出的所有天体物理相关的核反应率解析表达式都强调了一个假设，即反应粒子的相对速度分布始终保持为麦克斯韦-玻尔兹曼分布。将粒子的相对速度分布固定为麦克斯韦-玻尔兹曼分布对核反应率理论具有严肃的物理意义（Haubold 和 Mathai 1984）。然而，如果我们目前在式（2.2）和（2.6）中选择麦克斯韦-玻尔兹曼方法来处理核反应率，那么粒子的相对速度分布可以写成以下形式：

#eqn("2.9")[$ f(v) upright(d)v=( mu / (2 pi k T) )^(3/2) exp(- (mu v^2)/(2 k T) ) 4 pi v^2 upright(d)v. $]

函数 $f(v)$ 满足归一化条件 $integral_0^(infinity) upright(d)v f(v) = 1$。如式（2.9）所示，我们可以将其视为非简并、非相对论粒子气体的麦克斯韦-玻尔兹曼相对动能谱（参见图 2.4）：

#eqn("2.10")[$ f(E) upright(d)E=2 / (pi^(1/2) (k T)^(3/2)) exp(- E / (k T) ) E^(1/2) upright(d)E. $]

关于应用式（2.10）或评估反应率的基础物理假设的详细讨论，请参见 Haubold 和 Mathai（1984）。

== 2.4 非共振中子俘获截面

在通过中子俘获进行的核反应情况下，相应薛定谔方程的解是平面波，可以在无穷远处归一化为单位粒子密度。那么截面由不弹性散射波函数 $psi$ 的绝对值平方与粒子流密度 $bold(s)$ 之比决定：

#eqn("2.11")[$ sigma(v)=(|psi|^2)/(|bold(s)|)=(|psi|^2)/(|rho bold(v)|) tilde.op 1/v, $]

其中 $rho$ 表示空间密度，$bold(v)$ 分别表示 $psi$ 场的流速度。在低能下，$s$ 波相互作用占主导地位。也就是说，反应主要通过特定的角动量状态 $l=0$ 发生。由式（2.11）可知 $sigma v$ 是一个常数。当能量较高、其他分波变得重要时，会出现偏离，此时方便的做法是将截面的非共振缓慢变化的速度依赖性：

#eqn("2.12")[$ sigma(v)=(T(v))/v, $]

表示为中子与原子核相对速度 $v$ 的麦克劳林级数的前三项：

#eqn("2.13")[$ T(v)=T(0)+T'(0)v+1/2 T''(0)v^2, $]
其中 $[T(0)] = "cm"^3 "s"^(-1)$，$[T'(0)] = "cm"^2$，且 $[T''(0)] = "cm s"$（Fowler 等，1967，1975）。在式（2.13）中，$T(0)$、$T'(0)$ 和 $T''(0)$ 是在核物理实验中测得的经验常数，撇号表示对 $v$ 求导。

== 2.5 非共振带电粒子截面

如果两个电荷分别为 $Z_1 e$ 和 $Z_2 e$、质量分别为 $m_1$ 和 $m_2$ 的原子核以相对运动的动能 $E = mu v^2 / 2$ 发生碰撞，那么根据非相对论量子散射理论，在球坐标系下的 $r = 0$ 处，可以得到波函数平方的表达式（Blatt 和 Weisskopf，1959）：

#eqn("2.14")[$ |psi(0)|^2 = |Gamma(1 - i eta(v))|^2 exp(-pi eta(v)), $]

其中

#eqn("2.15")[$ eta(v) = (Z_1 Z_2 e^2)/(h v) = (Z_1 Z_2 c alpha)/v; $]

$eta(v)$ 是索末菲参数，$h$ 是普朗克作用量子，$alpha$ 是索末菲精细结构常数，$Gamma(dot)$ 表示伽马函数，且 $i^2 = -1$。

根据伽马函数的基本性质，由式（2.14）可得：

#eqn("2.16")[$ |psi(0)|^2 &= Gamma(1 + i eta(v)) Gamma^ast(1 + i eta(v)) exp(-pi eta(v)) \ &= Gamma(1 + i eta(v)) Gamma(1 - i eta(v)) exp(-pi eta(v)) \ &= (pi eta(v))/(sinh(pi eta(v))) exp(-pi eta(v)) = (2 pi eta(v))/(exp(2 pi eta(v)) - 1). $]

出于物理原因，指数函数的自变量总是正的，因此式（2.16）中的量小于 1；对于强库仑相互作用，即 $2 pi eta(v) >> 1$ 时，它会变得指数级地小。这意味着对于强排斥和低能碰撞，波只能以迅速减小的振幅穿透原点处的势垒，其渐近形式为：

#eqn("2.17")[$ |psi(0)|^2 tilde.op 2 pi eta(v) exp(-2 pi eta(v)), $]

其中指数因子被称为伽马因子，式（2.17）即为势垒穿透因子。与式（2.11）类似，带电粒子反应的截面是通过将非弹性散射的波函数绝对值平方（2.17）除以与 $psi$ 场速度成正比的概率流密度得到的。于是，我们得到非共振带电粒子相互作用在低能下的核反应截面的总体速度依赖关系为：

#eqn("2.18")[$ sigma(v) tilde.op eta^2(v) exp(-2 pi eta(v)). $]

通常方便的做法是提取出能量依赖部分，并将截面 $sigma(E)$ 表示为：

#eqn("2.19")[$ sigma(E) = (S(E))/E exp(-2 pi eta(E)), $]

其中

#eqn("2.20")[$ eta(E) = (mu/2)^(1/2) (Z_1 Z_2 e^2)/(h E^(1/2)). $]

式（2.19）定义了截面因子 $S(E)$，它代表了核反应发生概率中本质上的核物理部分（参见 Salpeter 1952）。在有限的能量范围内，截面因子 $S(E)$ 通常被发现是常数或随能量缓慢变化的函数（Fowler 等，1967，1975）。在远离核共振的地方，$S(E)$ 可以方便地用幂级数展开式表示：

#eqn("2.21")[$ S(E) = S(0) + S'(0) E + 1/2 S''(0) E^2, $]

其中 $[S(0)] = "MeV barns"$，$[S'(0)] = "barns"$，且 $[S''(0)] = "barns MeV"^(-1)$。撇号表示对 $E$ 求导。

== 2.6 中子与带电粒子的共振截面

对于能量为 $E_r$ 的单个共振，核反应（2.1）的截面 $sigma(E)$ 可以作为能量的函数，用经典的布赖特-维格纳公式表示（Blatt 和 Weisskopf，1959）：

#eqn("2.22")[$ sigma(E) = pi lambda^2 omega (Gamma_(12) Gamma_(34))/((E_r - E)^2 + (Gamma/2)^2), $]

其中 $lambda = h / (mu v)$ 是约化德布罗意波长。统计因子 $omega$ 定义为 $omega = (2 J + 1) / [(2 J_1 + 1) (2 J_2 + 1)]$，其中 $J$ 是共振态的角动量，$J_1$ 和 $J_2$ 分别是粒子 1 和 2 的角动量。共振态的总宽度 $Gamma$ 由 $Gamma = h / tau = Gamma_(12) + Gamma_(34) + dots$ 给出，其中 $tau$ 是该状态的有效寿命。分宽度 $Gamma_(12)$ 是粒子 1 和 2 重新发射的宽度，$Gamma_(34)$ 是粒子 3 和 4 发射的宽度。

复合核吸收或发射某种粒子的分宽度 $Gamma_(34)$ 是一个强能量依赖函数，可以写为（Blatt 和 Weisskopf，1959）：

#eqn("2.23")[$ Gamma_(34)(E) = (2^(3/2) mu^(1/2) R_0 D)/h E^(1/2) P(E), $]

#figcetz("2.3", [热核反应率积分中各能量相关因子的示意图：麦克斯韦-玻尔兹曼分布函数、非共振核截面与共振核截面。其中 $R_0$ 为核内核子的特征波长（量级为 $10^(-13) "cm"$），$D$ 为能级平均间距，$P(E)$ 表示势垒穿透因子。], fig23-gamow(), width: 86%)

其中 $R_0$ 是原子核内核子的特征波长（数量级为 $10^(-13) "cm"$），$D$ 是能级的平均间距，$P(E)$ 表示势垒穿透因子。在低能下，s 波（$l = 0$）相互作用占主导地位，式（2.23）中的势垒穿透因子由式（2.17）给出，因此我们有：

#eqn("2.24")[$ P(E) = 2 pi (mu/2)^(1/2) (Z_1 Z_2 e^2)/(h E^(1/2)) exp(-2 pi (mu/2)^(1/2) (Z_1 Z_2 e^2)/(h E^(1/2))). $]

对于总宽度 $Gamma$，我们考虑如下形式的特设线性能量依赖关系：

#eqn("2.25")[$ Gamma(E) = Gamma_0 + Gamma_1 E, $]

其中 $Gamma_0$ 和 $Gamma_1$ 是在核物理实验中测得的经验常数。代入式（2.22）–（2.24）和（2.25），我们得到布赖特-维格纳单能级公式的参数化形式：

#eqn("2.26")[$ sigma(E) &= [(pi^2 h^2)/(2 mu E)] [(2^(3/2) mu^(1/2) R_0 E^(1/2))/h (2 pi mu^(1/2) Z_1 Z_2 e^2)/(2^(1/2) h E^(1/2)) exp(-(2 pi mu^(1/2) Z_1 Z_2 e^2)/(2^(1/2) h E^(1/2)))] \ &quad times [(omega Gamma_(12) D)/((E_r - E)^2 + ([Gamma_0 + Gamma_1 E]/2)^2)]. $]

== 2.7 热核反应率的参数化

在下文中，我们考虑第 2 章式（2.6）中量 $< sigma v >$ 的形式，同时考虑到式（2.9）和（2.10）中给出的相对粒子速度分布函数，以及分别在式（2.12）、（2.19）和（2.26）中推导出的核截面。

除了核反应中共振现象导致的洛伦兹因子外，决定量 $< sigma v >$ 的两个主导因子是库仑势垒（伽马因子）...
因子），它在低能处抑制反应率，以及粒子相对速度分布函数的尾部（麦克斯韦-玻尔兹曼因子），如图 2.3 所示。因此，式（2.6）中量 $< sigma v >$ 积分的核是一个快速上升的截面与一个陡峭下降的分布函数的乘积，这产生了一个并不完全对称的峰，称为伽莫夫峰。为了处理用于宇宙学或恒星核合成计算的核反应网络，必须尽可能以闭合形式评估这些积分，并将结果表示为易于处理的解析表达式（Fowler 等，1967, 1975；Haubold 和 John 1982；Haubold 和 Mathai 1984）。

为了直观感受量 $< sigma v >$ 的积分问题，我们参考图 2.4 中所示的典型带电粒子和中子的截面随质心系能量变化的示意图（Wagoner 1969）。

图 2.4 还显示了在感兴趣区域极限温度附近的两个粒子相对速度的麦克斯韦-玻尔兹曼分布函数（Wagoner 1969）。将麦克斯韦分布函数式（2.9）和（2.10）分别代入式（2.6），我们得到：

#figcetz("2.4", [带电粒子与中子截面随质心系能量的变化示意图，并给出麦克斯韦-玻尔兹曼分布函数（虚线）（Wagoner 1969）。两条虚线分别对应感兴趣区域边界附近温度的相对速度分布。], fig24-cross(), width: 84%)


#eqn("2.27")[$ < sigma v > = (mu / (2 pi k T))^(3/2) integral_0^infinity upright(d)v sigma(v) v^3 exp(- (mu v^2) / (2 k T)) $]

#eqn("2.28")[$ < sigma v > = (8 / (pi mu))^(1/2) 1 / ((k T)^(3/2)) integral_0^infinity upright(d)E sigma(E) E exp(- E / (k T)) $]

式（2.27）和（2.28）被积函数核中的剩余因子是核截面，它具有非常特殊的能量特性，取决于反应是通过共振还是非共振机制进行的。

根据 Wagoner (1969)（另见 Fowler 等，1967, 1975），将式（2.27）和（2.28）中的量 $< sigma v >$ 分为四个部分是方便的。

#eqn("2.29")[$ < sigma v > = < sigma v >_(n r) + (sum_("res") < sigma v >_r) + < sigma v >_(u c) + < sigma v >_(s c) . $]

如 2.1 节所述并由表 2.1 概述，式（2.29）中按能量增加顺序对 $< sigma v >$ 的拆分（如图 2.4 所示），对应于恒星世代中由轻元素连续合成重元素的过程。质子-质子链的核反应是非共振（nr）的，CNO 循环的核反应由一个或几个共振（r）支配，而碳燃烧、氖燃烧、氧燃烧和硅燃烧的特征是强重叠共振（非饱和连续谱（uc）和饱和连续谱（sc））。

正如已经指出的，量 $< sigma v >$ 强烈依赖于温度。在经历爆发性核合成的高度演化恒星中，能量的热分布具有足够宽的光谱，以至于大量的复合核能级对所考虑反应的有效平均截面做出贡献。因此，量 $< sigma v >$ 的高温区域，即式（4.3）等号右侧的最后两项，必须通过核统计模型（例如 HAUSER-FESHBACH 模型；参见 Fowler 1974；Fowler 等，1967, 1975）来处理。

但是，正如 Fowler 等 (1967, 1975) 所表明的，即使在共振间隔很近或重叠的情况下，非共振反应或在单个共振翼部进行的反应的热核反应率形式仍然有效。至少在所有提到的情况下，截面因子 $S(E)$ 都是能量的平滑变化函数，如图 2.3 所示。出于这个原因，在下文中，我们将集中讨论式（2.29）右侧前两项 $< sigma v >$ 的闭合形式评估。我们将分别考虑式（2.29）右侧前两项中每一项的解析表示。

== 2.8 非共振反应率

这里，我们考虑各种情况，如中性粒子、带电粒子等。

*情况 2.1 中性粒子情况*

将式（2.12）和（2.13）代入式（2.27），得到 $< sigma v >$ 的非共振中子俘获表示：

$ < sigma v > = 1 / (pi^(1/2)) sum_(nu=0)^2 (T^((nu))(0)) / (nu!) 2^(nu+1) ((k T) / mu)^nu integral_0^infinity upright(d)y y^(nu+1/2) exp(-y), $

其中 $y = mu v^2 / (2 k T)$，我们得到：

#eqn("2.30")[$ < sigma v > = 1 / (pi^(1/2)) sum_(nu=0)^2 (T^((nu))(0)) / (nu!) 2^(nu+1) ((k T) / mu)^nu Gamma(nu + 3/2), quad Re(nu) > -3/2 . $]

利用式（2.30）和（2.2），得到了中性粒子情况下非共振热核反应率的闭合形式表示（另见 Haubold 和 John 1982）。

*情况 2.2 具有严格麦克斯韦-玻尔兹曼分布函数的带电粒子情况*

如果反应发生在远离任何共振的地方，将式（2.19）和（2.21）代入式（2.28）可得到 $< sigma v >$ 的带电粒子表示：

$ < sigma v > = (8 / (pi mu))^(1/2) 1 / ((k T)^(3/2)) sum_(nu=0)^2 (S^((nu))(0)) / (nu!) integral_0^infinity upright(d)E E^nu exp(- E / (k T) - 2 pi eta(E)), $

其中索末菲参数 $eta(E)$ 由式（2.20）给出。通过代换 $y = E / (k T)$，我们得到：

#eqn("2.31")[$ < sigma v > = (8 / (pi mu))^(1/2) sum_(nu=0)^2 (S^((nu))(0)) / (nu!) 1 / ((k T)^(-nu+1/2)) integral_0^infinity upright(d)y y^nu e^(-y - z y^(-1/2)), $]

并从式（2.31）中提取出依赖于参数的积分：

#eqn("2.32")[$ N_(i_nu)(z) = integral_0^infinity upright(d)y y^nu e^(-y - z y^(-1/2)) . $]

利用式（2.32），我们将式（2.31）中的量 $< sigma v >$ 写为：

#eqn("2.33")[$ < sigma v > = (8/(pi mu))^(1/2) sum_(nu=0)^2 (S^((nu))(0))/(nu!) 1/((k T)^(-nu+1/2)) N_(i_nu)(z), $]

其中

#eqn("2.34")[$ z = 2 pi (mu/(2 k T))^(1/2) (Z_1 Z_2 e^2)/h. $]

为了包含比式（2.21）中给出的更一般的能量相关核截面因子 $S(E)$，我们考虑了以下广义碰撞概率积分（Haubold and Mathai 1984）：

#eqn("2.35")[$ N_1(z; a, rho, n, m) = a integral_0^infinity upright(d)t t^(-n rho) exp(-a t - z t^(-n/m)). $]

对于式（2.35）中积分 $N_1(z; a, rho, n, m)$ 的解析求值，我们首先给出一个一般性结果，然后将式（2.32）中的 $N_(i_nu)(z)$ 作为特例。关于处理式（2.35）这类积分的数学方法的详细描述，参见 Haubold 和 Mathai (1984)。以下定理最初由 Saxena (1960) 提出，Haubold 和 Mathai (1984) 利用随机变量给出了该定理的一个简单证明：

*定理 2.1*

#eqn("2.36")[$ N_1(z; a, rho, n, m) &= a integral_0^infinity upright(d)t t^(-n rho) exp(-a t - z t^(-n/m)) \ &= a^(n rho) (2 pi)^(1/2 (2-n-m)) m^(1/2) n^(1/2-n rho) \ &quad times G_(0, m+n)^(m+n, 0) [ (z^m a^n)/(m^m n^n) |_(0, 1/m, ..., (m-1)/m, (1-n rho)/n, ..., (n-n rho)/n) ], $]

对于 $Re(a) > 0$ 且 $Re(z) > 0$；$G_(0, m+n)^(m+n, 0)(dot)$ 表示梅耶尔 G 函数（参见 Mathai and Saxena 1973）。

考虑式（2.36）中 $m=2, n=1, a=1$ 且 $rho = -nu$ 的情况。那么，我们有（参见 Mathai 1971; Haubold and John 1982）

#eqn("2.37")[$ N_1(z; 1, -nu, 1, 2) = integral_0^infinity upright(d)y y^nu exp(-y - z y^(-1/2)) = 1/(pi^(1/2)) G_(0, 3)^(3, 0) [ z^2/4 |_(a, 1/2, 1+nu) ], $]

其中 $z$ 由式（2.34）给出。通过式（2.37）可知，利用 Mathai 和 Saxena (1973) 中给出的高效广义超几何函数理论，非共振热核反应率可以用闭合形式表示。

在采用麦克斯韦-玻尔兹曼方法处理非共振热核反应率的情况下，闭合形式表示中会出现 $G_(0, p)^(p, 0)(dot)$ 类型的梅耶尔 G 函数。关于非共振热核反应率解析求值现状的评述，参见 Haubold 和 John (1982)。Bahcall (1966) 和 Critchfield (1972) 的论文中给出了式（2.37）中 $N_(i_nu)(z)$ 的近似考量。

基于式（2.37）中梅耶尔 G 函数的复梅林-巴恩斯积分表示，可以推导出积分 $N_(i_nu)(z)$ 在参数 $nu$ 的所有五类情况下的级数表示：$nu != plus.minus lambda/2, lambda=0, 1, 2, ...$；$nu$ 为正整数；$nu$ 为负整数；$nu$ 为正半整数；$nu$ 为负半整数；详见 4.3 节（Haubold and Mathai 1984）。此外，还可以找到 $N_(i_nu)(z)$ 的级数表示，这些表示在变量 $z$（见式（2.34））的任何有限范围内都是逐项可积的，也可用于式（2.33）中 $< sigma v >$ 的数值计算。

=== 情况 2.3：具有削减型麦克斯韦-玻尔兹曼分布函数的带电粒子情况

在下文中，我们允许式（2.10）给出的反应粒子相对动能的麦克斯韦-玻尔兹曼分布函数的高能尾部发生削减。关于麦克斯韦-玻尔兹曼分布函数高能尾部削减的物理原因的讨论，请参阅 Haubold 和 John (1982) 以及 Haubold 和 Mathai (1986c) 的论文。

与严格的麦克斯韦-玻尔兹曼情况（2.32）相比，现在对于 $< sigma v >$ 的积分有

#eqn("2.38")[$ N_(i_nu)(z; delta) = integral_0^infinity upright(d)y y^nu exp(-y - y^delta - z y^(-1/2)). $]

考虑一般积分
$ N_2(z; a, b, delta, nu, n, m) = integral_0^infinity upright(d)t t^nu exp(-a t - b t^delta - z t^(-n/m)), $
其中 $z > 0, a > 0, b > 0, m, n = 1, 2, 3, ...$。由于
$ exp(-b t^delta) = sum_(k=0)^infinity ((-b)^k)/(k!) t^(k delta), $
我们有

#eqn("2.39")[$ N_2(z; a, b, delta, nu, n, m) = sum_(k=0)^infinity ((-b)^k)/(k!) integral_0^infinity upright(d)t t^(nu + k delta) exp(-a t - z t^(-n/m)). $]

根据定理 2.1（参见 Haubold and Mathai 1984），我们有：
$ N_2(z; a, b, delta, nu, n, m) &= sum_(k=0)^infinity ((-b)^k)/(k!) a^(-(nu + k delta + 1)) (2 pi)^(1/2 (2-n-m)) m^(1/2) n^(1/2 + nu + k delta) \ &quad times G_(0, m+n)^(m+n, 0) [ (z^m a^n)/(m^m n^n) |_(0, 1/m, ..., (m-1)/m, (1+nu+k delta)/n, ..., (n+nu+k delta)/n) ]. $

现在，我们考虑式（2.38），令 $a=1, b=1, n=1, m=2$，得到

#eqn("2.40")[$ N_2(z; 1, 1, delta, nu, 1, 2) = 1/(pi^(1/2)) sum_(k=0)^infinity ((-1)^k)/(k!) G_(0, 3)^(3, 0) [ z^2/4 |_(0, 1/2, 1+nu+k delta) $]

对于式（2.40）的数值计算，Haubold 和 Mathai (1984) 第 4.3 节中的所有情况均适用，只需将 $nu$ 替换为 $nu + k delta, k=0, 1, 2, ...$。注意，如果 $delta$ 是无理数，那么除非 $nu$ 也是合适的无理数，否则 $nu + k delta$ 不可能是负整数、负半整数、零、正整数或正半整数。因此，在这种情况下，被积函数的极点将是单极点，G 函数可以像 Haubold 和 Mathai (1984) 第 4.3 节的情况 (i) 那样容易地求值。

=== 情况 2.4：具有修正型麦克斯韦-玻尔兹曼分布函数的带电粒子情况

如果式（2.10）给出的麦克斯韦-玻尔兹曼分布函数的高能尾部发生截断，我们预期相应物理量 $< sigma v >$ 的闭合形式表示（由下式给出）：

#eqn("2.41")[$ N_(i_nu)(z; d) = integral_0^d upright(d)y y^nu exp(-y - z y^(-1/2)), $]

将不会导致我们在式（2.37）和（2.40）中分别得到的那种 $G_(0, p)^(p, 0)(dot)$ 类型的梅耶尔 G 函数。关于反应粒子相对动能的麦克斯韦-玻尔兹曼分布函数截断修正的物理原因的讨论，请参阅 Haubold 和 John (1982) 以及 Haubold 和 Mathai (1986a) 的论文。

同样，我们考虑式（2.41）中积分的一种更一般的形式：

#eqn("2.42")[$ N_3(z; d, a, rho, n, m) = integral_0^d upright(d)t t^(-n rho) exp(-a t - z t^(-n/m)), $]

其中 $a > 0, d > 0, z > 0$。这可以通过使用两种不同的技术计算两个独立实随机变量乘积的密度来求值。关于处理式（2.42）这类积分的数学方法的详细讨论，请参阅 Haubold 和 Mathai (1984, 1986a)。结果包含以下定理：

*定理 2.2* 对于 $z > 0, d > 0, a > 0$，$m$ 和 $n$ 为正整数，
$ N_3(z; d, a, rho, n, m) &= integral_0^d upright(d)t t^(-n rho) exp(-a t - z t^(-n/m)) = m^(1/2)/n (2 pi)^((1-m)/2) d^(-n rho + 1) \ &quad times sum_(r=0)^infinity ((-a d)^r)/(r!) G_(n, m+n)^(m+n, 0) [ z^m/(d^n m^m) |_( -rho + (r+1)/n + (j-1)/n, j=1, ..., n, (j-1)/m, j=1, ..., m )^( -rho + (r+2)/n + (j-1)/n, j=1, ..., n ) ] $
为了得到 (2.41) 中实现的特殊情况，我们令 $n=1, m=2, a=1, rho=nu$，得到

#eqn("2.43")[$ N_3(z; d, 1, nu, 1, 2) = (1)/(pi^(1/2)) d^(-nu+1) sum_(r=0)^(infinity) ((-d)^r)/(r!) G_(1, 3)^(3, 0) [ (z^2)/(4d) | (-nu+r+2)/(-nu+r+1, 0, 1/2) ]. $]

关于 (2.43) 中 $N_(i_nu)(z; d)$ 对于所有参数类 $-nu+r+1$ 的可计算级数表示，参见 Haubold 和 Mathai (1986a) 的第 4.4 节。

== 2.9 共振反应率

在此我们也将考虑各种情形。

*情况 2.5*
具有麦克斯韦-玻尔兹曼分布函数的带电粒子情况

我们将 (2.26) 代入 (2.28)，得到共振热核反应 (2.1) 的 $< sigma v >$ 表示：

#eqn("2.44")[$ < sigma v > &= (2 pi)^(5/2) (Z_1 Z_2 e^2 R_0 omega Gamma_(12) D)/(mu^(1/2) (k T)^(3/2)) integral_0^(infinity) upright(d) E exp { - E/(k T) - (overline(q))/(E^(1/2)) } \ &quad times [ (E_r - E)^2 + ( 1/2 (Gamma_0 + Gamma_1 E_1) )^2 ]^(-1) $]

其中 $overline(q)$ 由下式给出

#eqn("2.45")[$ overline(q) = 2 pi ( mu/2 )^(1/2) (Z_1 Z_2 e^2)/h = z (k T)^(1/2), $]

其中 $z$ 见 (2.34)。从 (2.44) 中提取积分

#eqn("2.46")[$ R = integral_0^(infinity) upright(d) E exp { - E/(k T) - (overline(q))/(E^(1/2)) } [ (E_r - E)^2 + ( 1/2 (Gamma_0 + Gamma_1 E) )^2 ]^(-1) $]

它可以更方便地写为：

#eqn("2.47")[$ R = [ 1 + ( Gamma_1/2 )^2 ]^(-1) integral_0^(infinity) upright(d) E exp { - E/(k T) - (overline(q))/(E^(1/2)) } [ (tilde(E)_r - E)^2 + ( (tilde(Gamma))/2 )^2 ]^(-1) $]

其中 $tilde(E)_r$ 表示修正后的共振能量，

#eqn("2.48")[$ tilde(E)_r = [ E_r - (Gamma_0 Gamma_1)/4 ] [ 1 + ( Gamma_1/2 )^2 ]^(-1), $]

$tilde(Gamma)$ 为修正后的总宽度，

#eqn("2.49")[$ tilde(Gamma) = [ Gamma_0 + E_r Gamma_1 ] [ 1 + ( Gamma_1/2 )^2 ]^(-1). $]

如果进行变换 $Gamma_0 arrow.r Gamma_0 + E Gamma_1$，则带有 $Gamma_0$ 的共振分母形式保持不变。选择变量 $E = y [ 1 + (Gamma_1 / 2)^2 ]^(-1)$ 导致
$ R = integral_0^(infinity) upright(d) y exp { -y [k T (1 + (Gamma_1 / 2)^2)]^(-1) - y^(-1/2) overline(q) (1 + (Gamma_1 / 2)^2)^(1/2) } \ times [ (E_r - y - Gamma_0 Gamma_1 / 4)^2 + ( (Gamma_0 + E_r Gamma_1) / 2 )^2 ]^(-1). $
利用记号
$ a = [k T (1 + (Gamma_1 / 2)^2)]^(-1), quad b = E_r - 1/4 Gamma_0 Gamma_1, \ g = 1/2 (Gamma_0 + E_r Gamma_1), quad q = overline(q) (1 + (Gamma_1 / 2)^2)^(1/2), $
我们得到
$ R(q, a, b, g) = integral_0^(infinity) upright(d) y (exp { -a y - q y^(-1/2) }) / ((b - y)^2 + g^2) $
且 (2.44) 可以写为：
$ < sigma v > = (2 pi)^(5/2) (Z_1 Z_2 e^2 R_0 omega Gamma_(12) D)/(mu^(1/2) (k T)^(3/2)) [ 1 + (Gamma_1 / 2)^2 ]^(-1) R(q, a, b, g) $
（参见 Haubold 和 John 1979；Haubold 和 Mathai 1986b）。

为了涵盖截面因子或部分宽度额外乘以能量相关因子的情形，我们考虑更一般的积分

#eqn("2.50")[$ R_1(q, a, b, g; nu, n, m) = integral_0^(infinity) upright(d) t (exp { -a t - q t^(-n/m) }) / ((b - t)^2 + g^2). $]

对于 $g^2 > 0$，我们可以用一个等效积分来替换 (2.50) 中的分母 $[(b - t)^2 + g^2]^(-1)$。即：

#eqn("2.51")[$ 1 / ((b - t)^2 + g^2) = integral_0^(infinity) upright(d) x exp { - [ (b - t)^2 + g^2 ] x }. $]

但是，我们可以写出

#eqn("2.52")[$ e^(-x(b-t)^2) &= sum_(k=0)^(infinity) ((-1)^k)/(k!) x^k (b - t)^(2 k) \ &= sum_(k=0)^(infinity) ((-1)^k)/(k!) x^k sum_(k_1=0)^(2 k) mat(2 k; k_1) (-1)^(k_1) b^(2 k - k_1) t^(k_1), $]

其中，例如 $mat(m; n) = (m!)/(n! (m - n)!), 0! = 1$。由 (2.50)、(2.51) 和 (2.52) 我们有，

#eqn("2.53")[$ R_1(q, a, b, g; nu, n, m) &= integral_0^(infinity) upright(d) x e^(-g^2 x) sum_(k=0)^(infinity) ((-1)^k)/(k!) x^k sum_(k_1=0)^(2 k) mat(2 k; k_1) (-1)^(k_1) b^(2 k - k_1) \ &quad times integral_0^(infinity) upright(d) t t^(nu + k_1) e^(-a t - q t^(-n/m)). $]

注意

#eqn("2.54")[$ integral_0^(infinity) upright(d) x x^k e^(-g^2 x) = integral_0^(infinity) upright(d) x x^((k+1)-1) e^(-g^2 x) = Gamma(k + 1) (g^2)^(-(k + 1)) = (k!) / (g^2 (g^2)^k), $]

且根据定理 2.1，我们有

#eqn("2.55")[$ &integral_0^(infinity) upright(d) t t^(nu + k_1) e^(-a t - q t^(-n/m)) = a^(-(nu + k_1 + 1)) (2 pi)^(1/2 (2 - n - m)) m^(1/2) n^(1/2 + nu + k_1) \ &quad times G_(0, m + n)^(m + n, 0) [ (q^m a^n) / (m^m n^n) | (0, 1/m, ..., (m-1)/m, (1+nu+k_1)/n, ..., (n+nu+k_1)/n) ] $]

（亦参见 Mathai 1971；Saxena 1960；Haubold 和 Mathai 1984）。将 (2.54) 和 (2.55) 代入 (2.53)，得到如下结果：

#eqn("2.56")[$ &R_1(q, a, b, g; nu, n, m) = sum_(k=0)^(infinity) ((-1)^k) / (g^2 (g^2)^k) sum_(k_1=0)^(2 k) mat(2 k; k_1) (-1)^(k_1) b^(2 k - k_1) \ &quad times a^(-(nu + k_1 + 1)) (2 pi)^(1/2 (2 - n - m)) m^(1/2) n^(1/2 + nu + k_1) \ &quad times G_(0, m + n)^(m + n, 0) [ (q^m a^n) / (m^m n^n) | (0, 1/m, ..., (m-1)/m, (1+nu+k_1)/n, ..., (n+nu+k_1)/n) ]. $]

令 $n=1, m=2, nu=0$，即可得到 $R(q, a, b, g)$。

当 $((b-v/a)^2)/(g^2)<1$ 时，其中 $v=(q^2 a/4)^(1/3)$（Haubold and Mathai 1986b），有

#eqn("2.57")[$ R_1(q,a,b,g; 0,1,2)=R(q,a,b,g) sum_(k=0)^infinity ((-1)^k)/(g^2)^k sum_(k_1=0)^(2k) binom(2k,k_1) ((-1)^(k_1))/(a^(k_1)) b^(2k-k_1) G^(3,0)_(0,3)( q^2 a/4 |_(0,1/2,1+k_1) ) $]

将共振结果（2.57）与非共振情形（2.37）进行比较，可以观察到，前者是非共振贡献的无穷和（注意 $q^2 a=z^2$）。式（2.57）中出现 $G^(p,0)_(0,p)(dot)$ 类型的 G 函数，是由于采用麦克斯韦-玻尔兹曼方法计算共振热核反应率所致。对于式（2.57）的数值计算，4.3 节（Haubold and Mathai 1984）中得到的全部结果均适用。

*情形 2.6*

*麦克斯韦-玻尔兹曼分布函数下的中性粒子情形*

考虑中子反应，即 $q=0$，此时我们处理的是与能量无关的部分宽度。在 $q=0$ 的情形下，这也意味着 $Gamma_1=0$。由式（2.53）可得

#eqn("2.58")[$ R_1(0,overline(a),overline(b),overline(g);0,0,0) = integral_0^infinity upright(d)x exp(-overline(g)^2 x) sum_(k=0)^infinity ((-1)^k)/(k!) x^k sum_(k_1=0)^(2k) binom(2k,k_1) (-1)^(k_1) overline(b)^(2k-k_1) integral_0^infinity upright(d)t t^(nu+k_1) exp(-overline(a)t) $]

其中

#eqn("2.59")[$ overline(a)=1/(k T), quad overline(b)=E_r, quad overline(g)=1/2 Gamma_0 $]

考虑式（2.53），由式（2.58）得到

#eqn("2.60")[$ R_1(0,overline(a),overline(b),overline(g);0,0,0) = sum_(k=0)^infinity ((-1)^k)/(overline(g)^2 (overline(g)^2)^k) sum_(k_1=0)^(2k) binom(2k,k_1) (-1)^(k_1) overline(b)^(2k-k_1) ((nu+k_1)!)/(overline(a) (overline(a))^(nu+k_1)) $]

利用式（2.60），即可得到中子反应共振热核反应率的闭式表示。

*情形 2.7*

*修正麦克斯韦-玻尔兹曼分布函数下的带电粒子情形*

下面考虑对共振核反应所采用的麦克斯韦-玻尔兹曼分布进行修正。我们不再使用式（2.50），而写成

#eqn("2.61")[$ R_2(q,a,b,c,g;nu,delta,n,m) = integral_0^infinity upright(d)t t^nu (exp(-a t-a t^delta-q t^(-n/m)))/((b-t)^2+g^2) $]

== 2.10 热核函数 $G^(3,0)_(0,3)(dot)$ 的级数表示

将积分式（2.61）的核的分母按照式（2.51）中的情形进行替换，记参数序列 $q,a,b,c,g;nu,delta,n,m$ 为 $W$，即 $W={q,a,b,c,g;nu,delta,n,m}$，可得

#eqn("2.62")[$ R_2(W) = integral_0^infinity upright(d)x exp(-g^2 x) integral_0^infinity upright(d)t t^nu exp(-a t-q t^(-n/m)-c t^delta-x(b-t)^2) $]

但是，

#eqn("2.63")[$ exp(-(c t^delta+x(b-t)^2)) &= sum_(k=0)^infinity ((-1)^k)/(k!) [c t^delta+x(b-t)^2]^k \
&= sum_(k=0)^infinity ((-1)^k)/(k!) sum_(k_1=0)^k binom(k,k_1) c^(k-k_1)t^(delta(k-k_1))x^(k_1)(b-t)^(2k_1) \
&= sum_(k=0)^infinity ((-1)^k)/(k!) sum_(k_1=0)^k binom(k,k_1)c^(k-k_1)x^(k_1) sum_(k_2=0)^(2k_1) binom(2k_1,k_2) b^(2k_1-k_2)(-1)^(k_2) t^(k_2+delta(k-k_1)) $]

因此，

#eqn("2.64")[$ R_2(W) &= sum_(k=0)^infinity ((-1)^k)/(k!) sum_(k_1=0)^k binom(k,k_1)c^(k-k_1) \
&quad times sum_(k_2=0)^(2k_1) binom(2k_1,k_2) b^(2k_1-k_2)(-1)^(k_2) \
&quad times integral_0^infinity upright(d)x x^(k_1) exp(-g^2 x) integral_0^infinity upright(d)t t^(nu+k_2+delta(k-k_1)) exp(-a t-q t^(-n/m)) $]

由定理 2.1，有

$ R_2(W)
= sum_(k=0)^infinity ((-1)^k)/(k!)
  sum_(k_1=0)^k binom(k,k_1)
  g^(-2(k_1+1)) k_1! c^(k-k_1)
  sum_(k_2=0)^(2k_1) binom(2k_1,k_2)
  b^(2k_1-k_2)(-1)^(k_2) $

$ quad times
  a^(-(nu+k_2+delta(k-k_1)+1))
  m^(1/2)
  n^(nu+k_2+delta(k-k_1)+1/2) $

$ quad times
  G^(m+n,0)_(0,m+n)(
    (q^m a^n)/(m^m n^n)
    |_(0,1/m,...,(m-1)/m,
      (1+nu+k_2+delta(k-k_1))/n,...,
      (n+nu+k_2+delta(k-k_1))/n)
  ) $

也就是说，

#eqn("2.65")[$ R_2(W) &= (2 pi)^((2-n-m)/2) m^(1/2) n^(nu+1/2) a^(-(nu+1)) g^(-1) \
&quad times sum_(k=0)^infinity ((-1)^k)/(k!) sum_(k_1=0)^k binom(k,k_1) g^(-k_1) k_1! c^(k-k_1) \
&quad times sum_(k_2=0)^(2k_1) binom(2k_1,k_2) b^(2k_1-k_2)(-1)^(k_2) a^(-(k_2+delta(k-k_1))) n^(k_2+delta(k-k_1)) \
&quad times G^(m+n,0)_(0,m+n)( (q^m a^n)/(m^m n^n) |_(0,1/m,...,(m-1)/m, (1+nu+k_2+delta(k-k_1))/n,..., (n+nu+k_2+delta(k-k_1))/n) ) $]

当 $abs(((b-(n/a)u^(1/(m+n)))^2)/(g^2))<1$ 时成立，其中 $u=q^m a^n/(m^m n^n)$。令 $n=1$、$m=2$、$nu=0$，得到

#eqn("2.66")[$ R_2(q,a,b,c,g;0,delta,1,2) &= (1)/(pi^(1/2) a g) sum_(k=0)^infinity ((-1)^k)/(k!) sum_(k_1=0)^k binom(k,k_1) g^(-k_1) k_1! c^(k-k_1) \
&quad times sum_(k_2=0)^(2k_1) binom(2k_1,k_2) b^(2k_1-k_2)(-1)^(k_2) a^(-(k_2+delta(k-k_1))) \
&quad times G^(3,0)_(0,3)( (q^2 a)/4 |_(0,1/2,1+k_2+delta(k-k_1)) ) $]

当 $abs((b-(q/(2a))^(4/3))/g^2)<1$ 时成立。式（2.66）中 G 函数数值计算所需的级数表示见 2.10 节。

现在回到碰撞概率积分，其中积分核的一部分包含麦克斯韦-玻尔兹曼分布函数项。考虑式（2.35）中的情形 $m=2$、$n=1$、$a=1$，以及 $rho=-nu$。此时，热核反应率积分的闭式表示包含如下类型的梅耶尔 G 函数；例如见式（2.37）：

#eqn("2.67")[$ pi^(-1/2) G^(3,0)_(0,3)( z^2/4 |_(0,1/2,1+nu) ) $]

下面将推导式（2.67）的表示形式，使其适用于数值计算。根据 Critchfield（1972）得到的结果，我们将式（2.67）称为热核函数；它们分别出现在式（2.37）、（2.40）、（2.57）和（2.66）中。
情况 2.8
$nu != plus.minus lambda/2, lambda = 0, 1, 2, dots$
此时式（2.67）的梅林-巴恩斯积分表示的极点是单极点，因此 G 函数具有简单的级数展开。考虑在此情况下 G 函数的计算（Mathai and Saxena 1973）：
$ G^(3,0)_(0,3) [ (z^2)/(4) |_(0, 1/2, 1+nu) ] = 1/(2 pi i) integral upright(d)s Gamma(s) Gamma(1/2 + s) Gamma(1+nu+s) ((z^2)/(4))^(-s) . $
极点位于 $s = 0, -1, -2, dots$；$s = -1/2, -1/2-1, dots$；$s = -1-nu, -1-nu-1, dots$。对应于极点 $s = 0, -1, -2, dots$ 的留数之和记为 $S_1$，如下所示：

#eqn("2.68")[$ S_1 &= sum_(r=0)^(infinity) ((-1)^r)/(r!) Gamma(1/2 - r) Gamma(1+nu-r) ((z^2)/(4))^r \ &= Gamma(1/2) Gamma(1+nu) sum_(r=0)^(infinity) ((-1)^r)/(r!) 1/((1/2)_r (-nu)_r) ((z^2)/(4))^r \ &= Gamma(1/2) Gamma(1+nu) ""_0 F_2 (-; 1/2, -nu; -(z^2)/(4)), $]

其中 $""_p F_q (dot)$ 表示广义超几何函数。对应于极点 $s = -1/2, -1/2-1, dots$ 的留数之和记为 $S_2$，如下所示：

#eqn("2.69")[$ S_2 &= sum_(r=0)^(infinity) ((-1)^r)/(r!) Gamma(-1/2 - r) Gamma(1/2 + nu - r) ((z^2)/(4))^(1/2 + r) \ &= Gamma(-1/2) Gamma(1/2 + nu) ((z^2)/(4))^(1/2) ""_0 F_2 (-; 3/2, 1/2 - nu; -(z^2)/(4)). $]

此外，对应于极点 $s = -1-nu, -1-nu-1, dots$ 的留数之和记为 $S_3$，如下所示：

#eqn("2.70")[$ S_3 &= sum_(r=0)^(infinity) ((-1)^r)/(r!) Gamma(-1-nu-r) Gamma(-1/2-nu-r) ((z^2)/(4))^(1+nu+r) \ &= Gamma(-1-nu) Gamma(-1/2-nu) ((z^2)/(4))^(1+nu) ""_0 F_2 (-; nu+2, nu+3/2; -(z^2)/(4)). $]

现在我们得到如下结果：
*定理 2.3* 由式（2.68）、（2.69）和（2.70）分别给出的 $S_1, S_2$ 和 $S_3$，对于 $nu != plus.minus lambda/2, lambda = 0, 1, 2, dots$，我们有
$ G^(3,0)_(0,3) [ (z^2)/(4) |_(0, 1/2, 1+nu) ] = S_1 + S_2 + S_3 $


注意级数 $S_1, S_2$ 和 $S_3$ 在任何有限范围内都是逐项可积的，因此可以使用这些 $""_0 F_2 (dot)$ 函数进行计算（参见 Mathai and Saxena 1973）。

情况 2.9
$nu$ 为正整数
在这种情况下，式（2.67）积分表示中伽马函数的极点如下：$Gamma(s)$ 的极点位于 $s = 0, -1, -2, dots, -nu, -nu-1, dots$。$Gamma(1+nu+s)$ 的极点位于 $s = -nu-1, -nu-2, dots$。$Gamma(1/2+s)$ 的极点位于 $s = -1/2, -1/2-1, dots$。注意，位于 $s = -1/2, -1/2-1, dots$ 和 $s = 0, -1, dots, -nu$ 的极点均为一阶极点，而位于 $s = -1-nu, -1-nu-1, dots$ 的极点均为二阶极点。

同样，为了方便起见，留数之和将记为 $S_j, j=1, 2, 3$。对应于极点 $s = -1/2, -1/2-1, dots$ 的留数之和记为 $S_1$，通过遵循与前一情况相同的步骤，得到：

#eqn("2.71")[$ S_1 = Gamma(-1/2) Gamma(1/2 + nu) ((z^2)/(4))^(1/2) ""_0 F_2 (-; 3/2, 1/2 - nu; -(z^2)/(4)). $]

对于对应于极点 $s = 0, -1, dots, -nu$ 的留数之和，记为 $S_2$，我们得到：

#eqn("2.72")[$ S_2 = Gamma(1+nu) Gamma(1/2) sum_(r=0)^(nu) 1/((1/2)_r (-nu)_r r!) ((z^2)/(4))^r. $]

对于二阶极点，当极点为高阶时，我们必须使用计算留数的通用公式，在本例中，被积函数必须求导一次。令式（2.67）中 G 函数的被积函数记为 $Delta(s)$。即：
$ Delta(s) = Gamma(s) Gamma(1+nu+s) Gamma(1/2+s) ((z^2)/(4))^(-s) . $
那么，对应于极点 $s = -nu-1, -nu-2, dots$ 的留数之和，记为 $S_3$，我们有：
$ S_3 &= sum_(r=0)^(infinity) lim_(s arrow.r -1-nu-r) partial/(partial s) { (s+1+nu+r)^2 Delta(s) } \ &= sum_(r=0)^(infinity) ((z^2)/(4))^(1+nu+r) lim_(s arrow.r -1-nu-r) { -ln((z^2)/(4)) + partial/(partial s) } B(s) \ B(s) &= { (s+1+nu+r)^2 Gamma(1+nu+s) Gamma(s) Gamma(s+1/2) }. $

但是，通过在分子和分母中插入因子 $(s+1+nu+r-1)^2 dots (s+1+nu)^2 (s+nu) (s+nu-1) dots s$，我们可以将 $B(s)$ 写成如下形式：
$ B(s) &= ((s+1+nu+r)^2 (s+nu+r)^2 dots (s+1+nu)^2 (s+nu) dots s)/((s+nu+r)^2 dots (s+1+nu)^2 (s+nu) dots s) \ & quad times Gamma(1+nu+r+s) Gamma(s) Gamma(1/2+s) \ &= (Gamma^2(s+r+nu+2) Gamma(1/2+s))/((s+r+nu)^2 dots (s+nu+1)^2 (s+nu) dots s) $
现在，通过取极限，我们将所得结果记为 $B_r$，得到：

#eqn("2.73")[$ B_r &= lim_(s arrow.r -1-nu-r) B(s) = (Gamma^2(1) Gamma(1/2-1-nu-r))/((-1)^2 dots (-r)^2 (-r-1) dots (-r-nu-1)) \ &= ((-1)^(1+nu+2r) Gamma^2(1) Gamma(-1/2-nu-r))/(r! (r+nu+1)!) = ((-1)^(1+nu+r) Gamma(-1/2-nu))/(r! (nu+r+1)! (3/2+nu)_r). $]

令
$ A(s) &= partial/(partial s) ln B(s) \ &= 2 psi(s+r+nu+2) + psi(1/2+s) - 2/(s+r+nu) - 2/(s+r+nu-1) - dots \ &- 2/(s+nu+1) - 1/(s+nu) - dots - 1/s. $
考虑极限并令

#eqn("2.74")[$ A_r &= lim_(s arrow.r -1-r-nu) A(s) \ &= 2 psi(1) + psi(-1/2-nu-r) + 2/1 + 2/2 + dots + 2/r + 1/(r+1) + dots + 1/(r+nu+1) \ &= psi(r+1) + psi(r+nu+2) + psi(-1/2-nu-r), $]

其中 $psi(z)$ 是 psi 函数或双伽马函数（参见 Mathai and Saxena 1973）。因此，对于对应于极点 $s = -1-nu, -1-nu-1, dots$ 的留数之和，我们得到

#eqn("2.75")[$ S_3 = sum_(r=0)^(infinity) ((z^2)/(4))^(1+nu+r) { -ln((z^2)/(4)) + A_r } B_r, $]
其中 $A_r$ 和 $B_r$ 分别在式（2.74）和（2.73）中定义。因此，我们得到以下结果：

*定理 2.4* 对于 $nu$ 为正整数，
$ pi^(-1/2) G_(0,3)^(3,0) [ (z^2)/(4) | 0, 1/2, 1+nu ] &= Gamma(1+nu) sum_(r=0)^(nu) (1)/((1/2)_r (-nu)_r r!) (-z^2/4)^r \
&- 2 Gamma(1/2+nu) (z^2/4)^(1/2) ""_0 F_2 (-; 3/2, 1/2-nu; -z^2/4) \
&+ pi^(-1/2) (z^2/4)^(1+nu) sum_(r=0)^(infinity) (z^2/4)^r { -ln(z^2/4) + A_r } B_r, $

其中 $B_r$ 和 $A_r$ 分别在式（2.73）和（2.74）中定义。


令 $nu = -mu, mu = 2, 3, dots$。在这种情况下，式（4.41）中 G 函数的极点为：$s = -1/2, -1/2-1, dots$，均为一阶极点；$s = -1-nu, -1-nu-1, dots, 1$ 或 $s = mu-1, mu-2, dots, 1$ 均为一阶极点；而极点 $s = 0, -1, -2, dots$ 为二阶极点。我们再次用 $S_j, j=1,2,3$ 表示留数之和。对应于极点 $s = -1/2, -1/2-1, dots$ 的留数之和与之前相同，等于：

#eqn("2.76")[$ S_1 = Gamma(-1/2) Gamma(1/2+nu) (z^2/4)^(1/2) ""_0 F_2 (-; 3/2, 1/2-nu; -z^2/4). $]

另一组一阶极点为 $s = -1-nu-r, r = 0, 1, dots, -nu-2$，其留数之和记为 $S_2$，如下：

#eqn("2.77")[$ S_2 &= sum_(r=0)^(-nu-2) lim_(s arrow.r -1-nu-r) (s+1+nu+r) Gamma(s+nu+1) Gamma(s) Gamma(1/2+s) (z^2/4)^(-s) \ &= (z^2/4)^(1+nu) sum_(r=0)^(-nu-2) (z^2/4)^r ((-1)^r)/(r!) Gamma(-nu-1-r) Gamma(-1/2-nu-r) \ &= (z^2/4)^(1+nu) Gamma(-nu-1) Gamma(-1/2-nu) sum_(r=0)^(-nu-2) ((-1)^r)/(r!) (z^2/4)^r (1)/((nu+2)_r (nu+3/2)_r). $]

二阶极点位于 $s = -r, r = 0, 1, 2, dots$。考虑以下关系：
$ (s+r)^2 = ((s+r)^2 (s+r-1)^2 dots (s)^2 (s-1) dots (s-nu+1))/((s+r-1)^2 dots s^2 (s-1) dots (s-nu+1)). $

则
$ (s+r)^2 Gamma(s) Gamma(s+nu+1) = (Gamma^2 (s+r+1))/((s+r-1)^2 dots s^2 (s-1) dots (s-nu+1)). $

令
#eqn("2.78")[$ B'_r &= lim_(s arrow.r -r) B'(s) = lim_(s arrow.r -r) [ (s+r)^2 Gamma(s) Gamma(s+nu+1) Gamma(1+s) ] \ &= (Gamma^2 (1) Gamma(1/2-r))/((-1)^2 (-2)^2 dots (-r)^2 (-r-1) dots (-r+nu+1)) \ &= (Gamma^2 (1) Gamma(1/2-r) (-1)^(nu+1))/(r! (r-nu-1)!). $]

令
#eqn("2.79")[$ A'_r &= lim_(s arrow.r -r) A'(s) = lim_(s arrow.r -r) { partial/(partial s) ln B'(s) } \ &= psi(r+1) + psi(r-nu) + psi(1/2-r). $]

因此，通过使用与之前类似的步骤，对应于极点 $s = -r, r = 0, 1, dots$ 的留数之和（记为 $S_3$）如下：

#eqn("2.80")[$ S_3 = sum_(0)^(infinity) (z^2/4)^r { -ln(z^2/4) + A'_r } B'_r, $]

其中 $B'_r$ 和 $A'_r$ 分别在式（2.78）和（2.79）中定义。据此，我们得到以下定理：

*定理 2.5* 对于 $nu$ 为负整数，
$ pi^(-1/2) (S_1 + S_2 + S_3) &= pi^(-1/2) G_(0,3)^(3,0) [ (z^2)/(4) | 0, 1/2, 1+nu ] \ &= pi^(-1/2) (z^2/4)^(1+nu) Gamma(-nu-1) Gamma(-1/2-nu) \ &quad times sum_(r=0)^(-nu-2) ((-1)^r)/(r!) (z^2/4)^r (1)/((nu+2)_r (nu+3/2)_r) \ &quad - 2 Gamma(1/2+nu) (z^2/4)^(1/2) ""_0 F_2 (-; 3/2, 1/2-nu; -z^2/4) \ &quad + pi^(-1/2) sum_(r=0)^(infinity) (z^2/4)^r { -ln(z^2/4) + A'_r } B'_r, $

其中 $B'_r$ 和 $A'_r$ 分别在式（2.78）和（2.79）中定义。

== 2.11 $nu$ 为正半整数的情况

令 $nu = m + 1/2, m = 0, 1, dots$。则
$ Gamma(s) Gamma(s+nu+1) Gamma(1/2+s) = Gamma(s) Gamma(s+m+3/2) Gamma(s+1/2) $
且式（2.67）中梅耶尔 G 函数的极点如下：$s = -r, r = 0, 1, dots$ 均为一阶极点；$s = -1/2-r, r = 0, 1, dots, m$ 均为一阶极点；$s = -m-3/2-r, r = 0, 1, dots$ 均为二阶极点。对应于极点 $s = -r, r = 0, 1, dots$ 的留数之和（再次记为 $S_1$）如下：

#eqn("2.81")[$ S_1 &= sum_(r=0)^(infinity) ((-1)^r)/(r!) (z^2/4)^r Gamma(1/2-r) Gamma(m+3/2-r) \ &= Gamma(1/2) Gamma(m+3/2) sum_(r=0)^(infinity) ((-1)^r)/(r!) (1)/((1/2)_r (-m-1/2)_r) (z^2/4)^r \ &= Gamma(1/2) Gamma(m+3/2) ""_0 F_2 (-; 1/2, -m-1/2; -z^2/4). $]

显然，对应于极点 $s = -1/2-r, r = 0, 1, dots, m$ 的留数之和（记为 $S_2$）如下：

#eqn("2.82")[$ S_2 &= sum_(r=0)^m ((-1)^r)/(r!) (z^2/4)^(1/2+r) Gamma(-1/2-r) Gamma(1+m-r) \ &= Gamma(-1/2) Gamma(1+m) (z^2/4)^(1/2) sum_(r=0)^m ((-1)^r)/(r!) (z^2/4)^r (1)/((3/2)_r (-m)_r). $]

令
$ C(s) = (s+m+3/2+r)^2 Gamma(1/2+s) Gamma(3/2+m+s) Gamma(s). $
如前几种情况所述，在分子和分母中插入以下因子：
$ (s+m+3/2+r-1)^2 dots (s+m+3/2)^2 (s+m+3/2-1) dots (s+1/2) $
并写成
$ C(s) = (Gamma^2 (s+m+3/2+r+1) Gamma(s))/((s+m+3/2+r-1)^2 dots (s+m+3/2)^2 (s+m+3/2-1) dots (s+1/2)). $
现在取极限并将结果记为 $C_r$，即

#eqn("2.83")[$ C_r &= lim_(s arrow.r -m-3/2-r) C(s) \ &= (Gamma^2(1) Gamma(-m-3/2-r))/((-1)^2 dots (-r)^2 (-r-1) dots (-m-1-r)) \ &= ((-1)^(m+1+r) Gamma(-m-3/2))/(r! (m+1+r)! (m+5/2)_r). $]

令 $D(s) = partial/partial s ln C(s)$ 且

#eqn("2.84")[$ D_r = lim_(s arrow.r -m-3/2-r) D(s) = psi(m+1) + psi(m+r+2) + psi(-m-3/2-r). $]

因此，对应于每个 2 阶极点的留数之和（记为 $S_3$）如下：

#eqn("2.85")[$ S_3 = sum_(r=0)^(infinity) (z^2/4)^(m+3/2+r) {-ln(z^2/4) + D_r} C_r. $]

因此，我们得到以下定理：

*定理 2.6* 对于正半整数 $nu$，即 $nu = m + 1/2, m = 0, 1, dots$
$ pi^(-1/2)(S_1+S_2+S_3) &= pi^(-1/2) G_(0,3)^(3,0) [z^2/4 | 0, 1/2, 1+nu] \ &= Gamma(m+3/2) ""_0 F_2 (-; 1/2, -m-1/2; -z^2/2) \ &- 2 Gamma(1+m) (z^2/4)^(1/2) sum_(r=0)^m ((-1)^r)/(r!) (z^2/4)^r 1/((3/2)_r (-m)_r) \ &+ pi^(-1/2) (z^2/4)^(m+3/2) sum_(r=0)^(infinity) (z^2/4)^r {-ln(z^2/4) + D_r} C_r, $
其中 $C_r$ 和 $D_r$ 分别在式（2.83）和（2.84）中定义。

*情况 2.12*
$nu$ 为负半整数
令 $nu = -m - 1/2, m = 0, 1, 2, dots$。在这种情况下，
$ Gamma(s) Gamma(s+1/2) Gamma(s+nu+1) = Gamma(s) Gamma(s+1/2) Gamma(s+1/2-m). $


位于 $s = -r, r = 0, 1, 2, dots$ 的极点均为 1 阶；位于 $s = m - 1/2 - r, r = 0, 1, dots, m-1$ 的极点均为 1 阶；而位于 $s = -1/2 - r, r = 0, 1, 2, dots$ 的极点均为 2 阶。同样，我们将留数之和记为 $S_j, j=1, 2, 3$。对应于极点 $s = -r, r = 0, 1, dots$ 的留数之和（记为 $S_1$）如下：

#eqn("2.86")[$ S_1 &= sum_(r=0)^(infinity) ((-1)^r)/(r!) (z^2/4)^r Gamma(1/2-r) Gamma(1/2-m-r) \ &= Gamma(1/2) Gamma(1/2-m) sum_(r=0)^(infinity) ((-1)^r)/(r!) (z^2/4)^r 1/((1/2)_r (m+1/2)_r) \ &= Gamma(1/2) Gamma(1/2-m) ""_0 F_2 (-; 1/2, m+1/2; -z^2/4). $]

对于极点 $s = m - 1/2 - r, r = 0, 1, dots, m-1$ 处的留数之和，我们得到如下结果（记为 $S_2$）：

#eqn("2.87")[$ S_2 &= sum_(r=0)^(m-1) ((-1)^r)/(r!) (z^2/4)^(r-m+1/2) Gamma(m-r) Gamma(m-1/2-r) \ &= (z^2/4)^(-m+1/2) Gamma(m) Gamma(m-1/2) sum_(r=0)^(m-1) ((-1)^r)/(r!) (z^2/4)^r 1/((-m+1)_r (-m+3/2)_r). $]

令
$ C'(s) = (s+1/2+r)^2 Gamma(s+1/2) Gamma(s+1/2-m) Gamma(s). $
如前几种情况所述，在分子和分母中插入以下因子
$ (s+1/2+r-1)^2 dots (s+1/2)^2 (s-1/2) dots (s+1/2-m) $
并写成
$ C'(s) = (Gamma^2(s+1/2+r+1))/((s+1/2+r-1)^2 dots (s+1/2)^2 (s-1/2) dots (s+1/2-m)). $
现在，取 $C'(s)$ 对数导数的极限并记作

#eqn("2.88")[$ D_r' = lim_(s arrow.r -1/2-r) partial/partial s ln C'(s) = psi(1) + psi(m+r+1) + psi(-1/2-r). $]

令

#eqn("2.89")[$ C_r' &= lim_(s arrow.r -1/2-r) C'(s) = (Gamma^2(1) Gamma(-1/2-r))/((-1)^2 (-2)^2 dots (-r)^2 (-r-1) dots (-r-m)) \ &= ((-1)^(m+r) Gamma(-1/2))/(r! (m+r)! (3/2)_r). $]

现在，我们可以将对应于极点 $s = -1/2 - r, r = 0, 1, dots$ 的留数之和写成如下形式（记为 $S_3$）：

#eqn("2.90")[$ S_3 = sum_(r=0)^(infinity) (z^2/4)^(r+1/2) {-ln(z^2/4) + D_r'} C_r', $]

其中 $D_r'$ 和 $C_r'$ 分别由式（2.88）和（2.89）给出。因此，我们得到以下定理：

*定理 2.7* 对于负半整数 $nu$，即 $nu = -m - 1/2, m = 0, 1, dots$
$ pi^(-1/2)(S_1+S_2+S_3) &= pi^(-1/2) G_(0,3)^(3,0) [z^2/4 | 0, 1/2, 1+nu] \ &= Gamma(1/2-m) ""_0 F_2 (-; 1/2, m+1/2; -z^2/4) \ &+ pi^(-1/2) (z^2/4)^(-m+1/2) Gamma(m) Gamma(m-1/2) sum_(r=0)^(m-1) ((-1)^r)/(r!) (z^2/4)^r \ &times 1/((-m+1)_r (-m+3/2)_r) \ &+ pi^(-1/2) (z^2/4)^(1/2) sum_(r=0)^(infinity) (z^2/4)^r {-ln(z^2/4) + D_r'} C_r', $
其中 $D_r'$ 和 $C_r'$ 分别由式（2.88）和（2.89）给出。


考虑到式（2.32）中具有修正麦克斯韦-玻尔兹曼分布的非共振核反应率积分，我们必须考虑式（2.33）中 $n=1, m=2$ 且 $a=1$ 的特殊情况：

#eqn("2.91")[$ & pi^(-1/2) d^(-rho+1) sum_(r=0)^(infinity) ((-d)^r)/(r!) G_(1,3)^(3,0) [ (z^2)/(4d) | _(-rho+r+1, 0, 1/2)^(-rho+r+2) ] \ &= pi^(-1/2) d^(-rho+1) sum_(r=0)^(infinity) ((-d)^r)/(r!) 1/(2 pi i) integral_(t-i infinity)^(t+i infinity) upright(d)s (Gamma(-rho+r+1+s) Gamma(s) Gamma(1/2+s))/(Gamma(-rho+r+2+s)) ((z^2)/(4d))^(-s) \ &= pi^(-1/2) d^(-rho+1) sum_(r=0)^(infinity) ((-d)^r)/(r!) 1/(2 pi i) integral_(t-i infinity)^(t+i infinity) upright(d)s (Gamma(s) Gamma(1/2+s))/(-rho+r+1+s) ((z^2)/(4d))^(-s). $]

关于 Meijer G 函数的 Mellin-Barnes 积分表示，详见 Mathai 和 Saxena (1973)。

情况 2.13
$-rho+r+1 != lambda/2, lambda=0,1,2,dots$

注意式（2.91）中被积函数的极点位于 $s=rho-r-1$，$s=0,-1,-2,dots$ 以及 $s=-1/2, -1/2-1, dots$。因此，如果 $-rho+r+1 != lambda/2, lambda=0,1,2,dots$，则所有极点均为一阶极点，其留数如下：

- 在 $s=rho-r-1$ 处，留数为 $Gamma(rho-r-1) Gamma(rho-r-1/2) ((z^2)/(4d))^(-rho+r+1)$
- 在 $s=-nu$ 处，留数为 $((-1)^nu Gamma(1/2-nu))/(nu! (-rho+r+1-nu)) ((z^2)/(4d))^nu$
- 在 $s=-1/2-nu$ 处，留数为 $((-1)^nu Gamma(-1/2-nu))/(nu! (-rho+r+1/2-nu)) ((z^2)/(4d))^(1/2+nu)$

因此，我们得到以下结果：

*定理 2.8* 对于 $z>0, d>0, -rho+r+1 != lambda/2, lambda=0,1,2,dots$

$
& pi^(-1/2) d^(-rho+1) sum_(r=0)^(infinity) ((-d)^r)/(r!) G_(1,3)^(3,0) [ (z^2)/(4d) | _(-rho+r+1, 0, 1/2)^(-rho+r+2) ] \
&= pi^(-1/2) d^(-rho+1) sum_(r=0)^(infinity) ((-d)^r)/(r!) { Gamma(rho-r-1) Gamma(rho-r-1/2) ((z^2)/(4d))^(-rho+r+1) \
& quad + sum_(nu=0)^(infinity) ((-1)^nu Gamma(1/2-nu))/(nu! (-rho+r+1-nu)) ((z^2)/4)^nu + sum_(nu=0)^(infinity) ((-1)^nu Gamma(-1/2-nu))/(nu! (-rho+r-nu+1/2)) ((z^2)/(4d))^(1/2+nu) }.
$

情况 2.14
$-rho+r-1=mu, mu=0,1,2,dots$

如果 $-rho+r-1=mu, mu=0,1,2,dots$，那么在 $s=-mu$ 处，式（2.91）的被积函数有一个二阶极点。其余极点为一阶极点。在 $s=-mu, mu=0,1,2,dots$ 处的留数记为 $S_1$，如下所示：

#eqn("2.92")[$ S_1 &= lim_(s arrow.r -mu) partial/(partial s) { ((s+mu)^2 C(s))/(s+mu) }, quad C(s)=Gamma(s) Gamma(1/2+s) ((z^2)/(4d))^(-s), \ &= ((z^2)/(4d))^mu { -ln((z^2)/(4d)) + A } B, "其中" \ B &= lim_(s arrow.r -mu) { (Gamma(s+mu+1) Gamma(s+1/2))/((s+mu-1) dots (s)) } = ((-1)^mu)/(mu!) Gamma(1/2-mu), $]

且

#eqn("2.93")[$ A &= lim_(s arrow.r -mu) partial/(partial s) ln { (Gamma(s+mu+1) Gamma(s+1/2))/((s+mu-1) dots (s)) } \ &= psi(mu+1) + psi(1/2-mu) $]

其中 $psi(z)$ 是 psi 函数 $psi(z) = partial/(partial s) ln Gamma(z)$ (Mathai and Saxena 1973)。因此，我们可以给出以下结果：

*定理 2.9* 对于 $z>0, d>0, -rho+r+1=mu, mu=0,1,2,dots$

#eqn("2.94")[$ & pi^(-1/2) d^(-rho+1) sum_(r=0)^(infinity) ((-d)^r)/(r!) G_(1,3)^(3,0) [ (z^2)/(4d) | _(-rho+r+1, 0, 1/2)^(-rho+r+2) ] \ &= pi^(-1/2) d^(-rho+1) sum_(r=0)^(infinity) ((-d)^r)/(r!) { sum_(nu=0, nu != mu)^(infinity) ((-1)^r Gamma(-nu+1/2))/(nu! (-rho+r+1-nu)) ((z^2)/(4d))^nu \ & quad + sum_(nu=0)^(infinity) ((-1)^nu Gamma(-nu-1/2))/(nu! (-rho+r-nu+1/2)) ((z^2)/(4d))^(1/2+nu) + ((z^2)/(4d))^mu { -ln((z^2)/(4d)) + A } B }, $]

其中 $A$ 和 $B$ 分别由式（2.93）和（2.92）给出。

情况 2.15
$-rho+r-1=lambda/2, lambda=1,3,5,dots$

如果 $-rho+r-1=lambda/2, lambda=1,3,5,dots$，那么在 $s=-lambda/2$ 处有一个二阶极点。在 $s=-lambda/2$ 处的留数简化为以下形式，记作 $S_1$：

#eqn("2.95")[$ S_1 &= lim_(s arrow.r -lambda/2) partial/(partial s) { ((s+lambda/2)^2 Gamma(s) Gamma(s+1/2))/(s+lambda/2) ((z^2)/(4d))^(-s) } \ &= ((z^2)/(4d))^(lambda/2) { -ln((z^2)/(4d)) + A_1 } B_1 $]

且

#eqn("2.96")[$ A_1 = psi(lambda_1+1) + psi(-lambda/2). $]

*定理 2.10* 对于 $z>0, d>0, -rho+r+1=lambda/2, lambda=1,3,5,dots, lambda/2=lambda_1+1/2$

$
& pi^(-1/2) d^(-rho+1) sum_(r=0)^(infinity) ((-d)^r)/(r!) G_(1,3)^(3,0) [ (z^2)/(4d) | _(-rho+r+1, 0, 1/2)^(-rho+r+2) ] \
&= pi^(-1/2) d^(-rho+1) sum_(r=0)^(infinity) ((-d)^r)/(r!) { sum_(nu=0, nu != lambda_1)^(infinity) ((-1)^nu Gamma(-nu-1/2))/(nu! (-rho-nu+r+1/2)) ((z^2)/(4d))^(1/2+nu) \
& quad + sum_(nu=0)^(infinity) ((-1)^nu Gamma(-nu+1/2))/(nu! (-rho+r-nu+1)) ((z^2)/(4d))^nu + ((z^2)/(4d))^(lambda/2) { -ln((z^2)/(4d)) + A_1 } B_1 },
$

其中 $B_1$ 和 $A_1$ 分别由式（2.95）和（2.96）给出。

请注意，在定理 2.8、2.9 和 2.10 中，内层级数无非是 $""_1 F_2 (z)$ 类型的超几何级数，因此对所有 $z$ 收敛。随后，这些定理中的外层求和由 $""_1 F_1 (z)$ 主导，后者对变量 $z$ 的所有值也都是收敛的。因此，定理 2.8、2.9 和 2.10 右侧的级数形式是收敛的（参见 Haubold 和 Mathai 1986a）。

== 参考文献

#reflist[
  #refitem(1)[Atkinson, R.D’E., Houtermans, F.G.: Z. Phys. 54, 656–665 (1929)]
  #refitem(2)[Bahcalll, J.N.: Astrophys. J. 143, 259–261 (1966)]
  #refitem(3)[Bethe, H.A.: Les Prix Nobel 1967. Almqvist and Wiksells, Stockholm 1967 (cp. also Die Naturwissenschftern) 55, 405–413 (1968)]
  #refitem(4)[Biswas, S., Ramadurai, S., Vahla, M.N.S.: Nucleosynthesis. Tata Institute of Fundamental Research Bombay, Bombay 1981. In: Proceedings of the Summer Workshop held in TIFR, Bombay during May 19–23 (1980)]
  #refitem(5)[Blatt, J.M., Weisskopf, V.F.: Theoretische Kernphysik. B.G. Teubner Verlangsgesellschaft, Leipzig (1959)]
  #refitem(6)[Burbidge, E.M., Burbidge, G.R., Fowler, W.A., Hoyle, F.: Rev. Mod. Phys. 29, 547–650 (1957)]
  #refitem(7)[Critchfield, C.L.: Cosmology, Fusion and Other Matters. George Gamow Memorial Volume. In: Reines, F. (ed.) University of Colorado Press, Colorado, pp. 186–191 (1972)]
  #refitem(8)[Fowler, W.A.: Q.J.R.A.S. 15, 82–106 (1974); The George Darwin Lecture (1973)]
  #refitem(9)[Fowler, W.A.: Rev. Mod. Phys. 56, 149–179 (1984); The Nobel Lecture (1983)]
  #refitem(10)[Fowler, W.A., Caughlan, G.R., Zimmerman, B.A.: Ann. Rev. Astron. Astrophys. 5, 525–570 (1967)]
  #refitem(11)[Fowler, W.A., Caughlan, G.R., Zimmerman, B.A.: Ann. Rev. Astron. Astrophys. 13, 69–112 (1975)]
  #refitem(12)[Gamow, G., Teller, E.: Phys. Rev. 53, 608–609 (1938)]
  #refitem(13)[Haubold, H.J., John, R.W.: Astron. Nachr. 300, 63–75 (1979); 303, 217 (1982)]
  #refitem(14)[Haubold, H.J., John, R.W.: Astron. Nachr. 303, 161–187 (1982)]
  #refitem(15)[Haubold, H.J., Mathai, A.M.: Ann. Phys. (Leipzig) 41, 380–396 (1984)]
  #refitem(16)[Haubold, H.J., Mathai, A.M.: Studies. Appl. Math. 75, 123–137 (1986a)]
  #refitem(17)[Haubold, H.J., Mathai, A.M.: J. Math. Phys. 27, 2203–2207 (1986b)]
  #refitem(18)[Haubold, H.J., Mathai, A.M.: J. Appl. Math. Phys. (ZAMP) 37, 685–695 (1986c)]
  #refitem(19)[Mahai, A.M.: Math. Nachr. 48, 129–139 (1971)]
  #refitem(20)[Mathai, A.M., Saxena, R.K.: Generalized Hypergeometric Functions with Applications in Statistics and Physical Sciences. Lecture Notes in Mathematics, vol. 348. Springer, Berlin-Heidelberg, New York (1973)]
  #refitem(21)[Salpeter, E.E.: Phys. Rev. 88, 547–553 (1952)]
  #refitem(22)[Saxena, R.K.: Proc. Nat. Acad. Sci. India 26, 400–413 (1960)]
  #refitem(23)[Wagoner, R.V.: Ap. J. Suppl. 18, 247–295 (1969)]
]
