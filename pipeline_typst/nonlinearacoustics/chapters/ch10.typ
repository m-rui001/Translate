#import "../template.typ": *

= 第 10 章　摄动方法

#align(center)[#text(size: 9.5pt, fill: luma(90))[Jerry H. Ginsberg] ]

== 10.1 背景

摄动技术已被证明是导出流体中有限振幅波解析描述的有效方法。摄动法所得解为潜在物理现象提供了物理洞察，也为评估计算方法所得解提供了基准。可用方法有多种，各自在实现难易与普适程度之间权衡；全面论述见 Nayfeh（1973）的教材。

声马赫数 $epsilon$（代表性位置峰值质点速度与小信号声速之比）是摄动展开的小参数。非线性效应在控制方程中表现为状态变量的二次及更高次乘积，比线性项小一个量级；因此在摄动分析第一阶段会遇到线性化问题。

理想流体中声波的一个重要物理特点是 absence of dispersion（无频散），这导致各次谐波之间持续交换能量。用平面波线性解近似控制方程中的非线性项，相当于用一个以与小信号波相同速度传播的源场驱动微分方程，这代表共振场激发，导致波形畸变累积增长。从数学与物理上看，描述这种增长须认识到至少有两个相关长度尺度：一个是波长的短尺度，在该尺度上波传播与小信号极限足够接近，可用直接摄动法；另一个是波的长尺度，由激波形成距离表征，在这样量级的传播距离上，非线性效应的累积常使波显著不同于线性理论预言。

摄动法的主要限制在于依赖线性解作为出发点。多数分析处理的是对应小信号波波前与射线与可分离坐标（如直角坐标与球坐标）重合的情形。强衍射效应（尤其在声束中）会带来很大复杂性；这并不奇怪，因为声束整个声场尚无闭合线性解。许多摄动技术在非线性声学中的应用基于支配理想气体速度势的精确非线性波动方程（Goldstein，1960）。该方程推导见 3.3.2 节，把质量、动量守恒方程与等熵状态方程结合，以速度势 $phi$ 消去声压 $p$、质点速度 $bold(u)$ 与超额密度 $rho'$，结果为

#eqn("10.1")[$ bold(u) = nabla phi $]

#eqn("10.2")[$ rho/rho_0 + 1 = (p/P_0 + 1)^(1/gamma) $]

#eqn("10.3")[$ integral_(p_0)^p (dif p)/rho = c_0^2/(gamma - 1) [(p/P_0 + 1)^((gamma - 1)/gamma) - 1] = -(partial phi)/(partial t) - 1/2 nabla phi dot nabla phi $]

#eqn("10.4")[$ (partial^2 phi)/(partial t^2) - c_0^2 nabla^2 phi = -2 nabla ((partial phi)/(partial t) + 1/2 nabla phi dot nabla phi) dot nabla phi - (gamma - 1) ((partial phi)/(partial t) + 1/2 nabla phi dot nabla phi) nabla^2 phi $]

其中 $c_0 = (gamma P_0/rho_0)^(1/2)$ 为小信号声速，$P_0$、$rho_0$ 为环境压强与密度，$gamma$ 为比热比。

== 10.2 正则摄动法

声学状态变量（声压、质点速度分量、密度变化）均为 $O(epsilon)$ 或更小。可合理预期势函数解析依赖 $epsilon$，于是势函数可按 $epsilon$ 展开为幂级数；鉴于声信号为 $O(epsilon)$，写

#eqn("10.5")[$ phi(bold(x), t, epsilon) = epsilon phi_1(bold(x), t) + epsilon^2 phi_2(bold(x), t) + O(epsilon^3) $]

摄动分析的基本思想是展开对任意足够小的 $epsilon$ 都成立，因此代入任一控制方程后各阶系数应逐一匹配。对式（10.4）作此步骤所得一阶项为

#eqn("10.6")[$ (partial^2 phi_1)/(partial t^2) - c_0^2 nabla^2 phi_1 = 0 $]

用该式消去 $phi_1$ 的 Laplacian，可使相应二阶方程略为简化：

#eqn("10.7")[$ (partial^2 phi_2)/(partial t^2) - c_0^2 nabla^2 phi_2 = -(partial)/(partial t)(nabla phi_1 dot nabla phi_1) + (beta - 1)/c_0^2 ((partial phi_1)/(partial t))^2 $]

其中引入非线性系数 $beta = (gamma + 1)/2$ 以容纳液体（$beta = 1 + B/(2A)$，见式（2.16））；只有不进行到三阶近似时才允许此替换。式（10.7）的写法提示了解题顺序：先解一阶方程求 $phi_1$，再把该解作为驱动二阶方程的源项。求得两个摄动方程并按式（10.5）构成 $phi$ 后，质点速度可直接由式（10.1）确定；求压强须由式（10.3）解出，利用二项式定理并注意 $phi$ 为 $O(epsilon)$，得

#eqn("10.8")[$ p = -rho_0 ((partial phi)/(partial t) + 1/2 |nabla phi|^2) - (rho_0)/(2 c_0^2) ((partial phi)/(partial t))^2 $]

更准确地，$p = -rho_0 [partial phi/partial t + 1/2 |nabla phi|^2] - (rho_0/(2 c_0^2)) (partial phi/partial t)^2$。

式（10.5）与通常幂级数的区别在于：不是寻求关于 $epsilon$ 的收敛无穷级数，而是期望存在足够小的 $epsilon$，使两项表示达到所需精度。若 $O(epsilon^2)$ 项的幅值与位置 $bold(x)$、时间 $t$ 无关，则称渐近级数一致有效（uniformly valid）。由于马赫数 $epsilon$ 很小，若式（10.5）一致有效，二阶项 $phi_2$ 代表非常小的效应，无需再往下；按定义，线性解对应 $epsilon -> 0$ 极限，故 $epsilon phi_1$ 代表线性近似，式（10.5）称为准线性解。正则摄动级数在非线性声学中的首次应用是 Airy（1849）对平面波的研究（历史背景见 1.2.3 节）。

由于线性理论中许多波型无频散，正则摄动级数常导致非一致有效的解，其中二阶项随距离增长。非一致项的出现意味着该效应变得重要，必须更仔细描述。以谐波激励在 $x = 0$ 处产生平面波 $u_x = epsilon c_0 sin omega t$ 为例，将 $u_x$ 换成 $partial phi/partial x$ 并匹配 $epsilon$ 同阶项，得摄动边界条件

#eqn("10.9")[$ partial phi_1/partial x = c_0 sin omega t, quad partial phi_2/partial x = 0 quad ("at" x = 0) $]

任务是满足摄动微分方程式（10.6）、（10.7）及上述边界条件与辐射条件（解代表沿正 $x$ 方向传播的波）。一阶解易识别为简谐波：

#eqn("10.10")[$ phi_1 = c_0/k cos(omega t - k x), quad k = omega/c_0 $]

代入二阶微分方程得

#eqn("10.11")[$ c_0^2 (partial^2 phi_2)/(partial x^2) - (partial^2 phi_2)/(partial t^2) = (beta omega^3)/k^2 sin(2 omega t - 2 k x) $]

由于线性近似无频散，所产生的二次谐波总与一阶解同相并持续接收能量；用常数变易法设 $phi_2 = A(x) sin(2 omega t - 2 k x) + B(x) cos(2 omega t - 2 k x)$，匹配正弦与余弦同阶系数，解得

#eqn("10.13")[$ A = C_A, quad B = 1/4 beta c_0 x + C_B $]

其中 $C_A$、$C_B$ 为常数（对应式（10.11）的补解），可由二阶边界条件确定，但下文表明无需其值。$B(x)$ 随 $x$ 增长，使 $phi_2$ 的解类似无阻尼单自由度振子的共振响应。$phi_2$ 随 $x$ 增长意味着解非一致有效；但势函数并非代表流体状态的物理量，此结论为时过早（例如若质点速度有常数 $O(epsilon^2)$ 项，相应势函数将正比于 $x$），故须考察由该势函数导出的质点速度与压强。把 $epsilon phi_1 + epsilon^2 phi_2$ 代入式（10.1）与（10.8），得

#eqn("10.14")[$ u_x &= epsilon c_0 sin(omega t - k x) + epsilon^2 [(2 k C_B + 1/2 beta omega x) sin(2 omega t - 2 k x) \
  &quad + (1/4 beta omega - 2 k C_A) cos(2 omega t - 2 k x)] + O(epsilon^3) $]

#eqn("10.15")[$ p &= rho_0 c_0^2 epsilon sin(omega t - k x) + rho_0 epsilon^2 [(1/2 beta omega c_0 x + 2 omega C_A) sin(2 omega t - 2 k x) \
  &quad - 2 omega C_A cos(2 omega t - 2 k x)] + O(epsilon^3) $]

两式均出现 $epsilon^2 x$ 项，故非一致有效；相比之下 $C_A$、$C_B$ 在各处均为 $O(epsilon^2)$。取 $C_A = C_B = 0$ 可简化分析而不显著影响精度；凡在 $p$ 或 $u$ 中保持 $O(epsilon^2)$ 且与 $x$ 无关的项均可忽略。由于二阶项相对一阶项随 $x$ 无界增长，正则摄动解在 $x -> infinity$ 有奇异性，但准线性解仍可能包含有用特征。例如 Fubini 解（Fubini-Ghiron，1935）在固定 $x$ 处的声压［式（4.49）］为

#eqn("10.16")[$ p(x) = sum_(n = 1)^infinity P_n(x) sin[n(omega t - k x)], quad P_n(x) = epsilon rho_0 c_0^2 (2 J_n(epsilon n beta k x))/(epsilon n beta k x) $]

幅值 $P_n$ 按 $epsilon$ 幂展开的首项为

#eqn("10.17")[$ P_n = epsilon rho_0 c_0^2 1/(n!) (1/2 epsilon n beta k x)^(n - 1) + O(epsilon^(n + 1)) $]

式（10.15）中基波与二次谐波的系数（取 $C_A = C_B = 0$）分别与上式 $n = 1$、$n = 2$ 吻合。若 $epsilon x$ 足够小，准线性解与精确解的谐波幅值差可忽略——这正是许多声束与参量阵分析的思想（见 8.3 节）。此外，非一致有效的准线性解提示了累积畸变效应的行为方式，奇异摄动技术正是以此为基础获得一致有效解。

== 10.3 多尺度法

平面波正则摄动解非一致有效，是因为未认识到必须描述波长的另一长度尺度；非线性振动中频率弱依赖幅值也有类似情形。设该效应由 $epsilon << 1$ 表征，考虑 Taylor 展开

#eqn("10.18")[$ sin[(omega + epsilon)t] = sin omega t + epsilon t cos omega t + O(epsilon^2) $]

这里截断到第二项导致在 $t -> infinity$ 有奇异性的非一致有效表达式，尽管完整 Taylor 级数对任意 $t$ 收敛。同样，平面波正则摄动解的非一致有效性可解释为对非线性波完整 Taylor 级数截断不当。式（10.18）中系数含 $t$ 的项称为长期项（secular term），因为它不是周期响应。已发展出有力技术消除长期项，从而导出一致有效解；其中一种方法（多尺度法）在非线性声学中的早期应用见 Nayfeh 与 Kluwick（1976）。把式（10.9）的边界条件推广到任意激励：

#eqn("10.19")[$ ((partial phi)/(partial x))_(x = 0) = epsilon c_0 f(t) $]

由于正则摄动解中较为棘手的第二项幅值正比于 $epsilon x$，其变化比线性解长度尺度 $x$ 慢得多，故设势函数显式依赖两个长度变量

#eqn("10.20")[$ x_0 = x, quad x_1 = epsilon x $]

相应地，势函数摄动展开取为

#eqn("10.21")[$ phi = epsilon phi_1(x_0, x_1, t, epsilon) + epsilon^2 phi_2(x_0, x_1, t, epsilon) + O(epsilon^3) $]

其导数为式（10.22）的链式法则展开。代入非线性波动方程式（10.4）与边界条件式（10.19），匹配各 $epsilon$ 幂，得摄动方程组：

#eqn("10.23")[$ O(epsilon): (partial^2 phi_1)/(partial t^2) - c_0^2 (partial^2 phi_1)/(partial x_0^2) = 0, quad ((partial phi_1)/(partial x_0))_(x_0 = x_1 = 0) = c_0 f(t) $]

#eqn("10.24")[$ O(epsilon^2): & (partial^2 phi_2)/(partial t^2) - c_0^2 (partial^2 phi_2)/(partial x_0^2) = 2 c_0^2 (partial^2 phi_1)/(partial x_0 partial x_1) \
  &quad - 2 (partial phi_1)/(partial x_0) (partial^2 phi_1)/(partial x_0 partial t) - 2(beta - 1) (partial phi_1)/(partial t) (partial^2 phi_1)/(partial x_0^2), \
  &quad ((partial phi_2)/(partial x_0))_(x_0 = x_1 = 0) = -((partial phi_1)/(partial x_1))_(x_0 = x_1 = 0) $]

沿正 $x$ 方向传播的一阶方程通解为

#eqn("10.25")[$ phi_1 = phi_1(tau, x_1), quad tau = t - x_0/c_0 $]

代入二阶方程得

#eqn("10.26")[$ (partial^2 phi_2)/(partial t^2) - c_0^2 (partial^2 phi_2)/(partial x_0^2) = -2 c_0 (partial^2 phi_1)/(partial tau partial x_1) - 2 beta/c_0^2 (partial phi_1)/(partial tau) (partial^2 phi_1)/(partial tau^2) $]

右端是 $tau$ 的函数，而任意 $tau$ 的函数也是齐次解，故若右端不为零，$phi_2$ 将含长期项。令其为零得 $phi_1$ 对 $x_1$ 依赖的判据：

#eqn("10.27")[$ (partial^2 phi_1)/(partial tau partial x_1) + beta/c_0^3 (partial phi_1)/(partial tau) (partial^2 phi_1)/(partial tau^2) = 0 $]

式（10.25）把 $phi_1$ 的边界条件化为

#eqn("10.28")[$ ((partial phi_1)/(partial tau))_(x_0 = x_1 = 0) = -c_0^2 f(tau) $]

Nayfeh 与 Kluwick（1976）给出满足边界条件的式（10.27）解：

#eqn("10.29")[$ phi_1 = -c_0^2 g(zeta) + beta/(2 c_0) x_1 f^2(zeta), quad g'(zeta) = f(zeta), quad tau = t - x_0/c_0 = zeta - (beta/c_0) x_1 f(zeta) $]

由于避免了长期项，$phi_2$ 只含一致 $O(epsilon^2)$ 的项，无需实际求 $phi_2$。最后一步是求对应 $phi = epsilon phi_1 + O(epsilon^2)$ 的质点速度与压强；因 $phi_1$ 依赖 $zeta$，应用式（10.1）、（10.8）须用链式法则。隐式微分式（10.29）第二式（用 $x_0 = x$、$x_1 = epsilon x$）得 $partial zeta/partial t$ 与 $partial zeta/partial x$ 的式（10.30）。相应质点速度与压强为

#eqn("10.31")[$ bold(u) = epsilon c_0 f(zeta) + O(epsilon^2) $]

#eqn("10.32")[$ p = epsilon rho_0 c_0^2 f(zeta) + O(epsilon^2) $]

其中 $O(epsilon^2)$ 表示对所有 $x$ 同量级的项。把式（10.31）中 $f(zeta) = u/(epsilon c_0)$ 代入式（10.29），解出 $zeta$，再代回式（10.31），可得

#eqn("10.33")[$ u = epsilon c_0 f(t - x/hat(c)), quad hat(c) = c_0 (1 - beta u/c_0)^(-1) $]

因 $u$ 为 $O(epsilon)$，上述相速度 $hat(c)$ 到 $O(epsilon^2)$ 与 Poisson 解中的相速度［式（3.19）］相同。

多尺度解表明：虽然消除了激发 $phi_2$ 的长期项，所得一阶势 $phi_1$ 仍含随 $x$ 增长的项，这与此前观察（不能仅从势函数先验判断哪些项导致非一致有效性）一致；防止 $phi_2$ 出现长期项的必要性源于式（10.22）：这些项会导致导数中出现同量级项。多尺度法的主要困难是避免长期项会导出一个或多个关于缩放自变量的偏微分方程；本题平面波情形下，Nayfeh 与 Kluwick 可能得益于该方程与 Poisson（1808）所解方程的相似性。随着基本问题复杂性增加（例如多方向传播波），求得长期项方程解析解的可能性大大降低；但即使不能精确求解，多尺度方程阶数低于完整非线性波动方程，可能更适于数值分析（已用于研究声束 KZK 方程，见 11.3.1 节），且提供不同视角（例如式（10.27）对时间积分即得无损 Burgers 方程，另见 3.7 节）。

== 10.4 重正化法

多尺度法要求认识到非线性引入了可观照波传播的额外参考系。Lighthill 的应变坐标法（1949）早于多尺度法，从不同视角处理问题：它把非线性的主要效应视为时空网格的畸变，使线性解可在位置与时间（由一组应变化坐标给出）处获得；通过重新表述（重正化）坐标，把长期项吸收到应变坐标中，从而获得一致有效解（参见 10.2、10.3 节的长期项及其消除）。重正化法特别适用于波前/特征线分析；其思想与多尺度法在数学上相关但实现不同。

== 10.5 振动板的辐射

本节把摄动方法用于有限振幅振动板辐射的声场。设无限大刚性障板中有一块板作横向振动，其速度分布由 Fourier 级数或模式展开给出；在障板前（$z > 0$）的半空间辐射声波。线性解可用 Rayleigh 积分表示为板面速度分布与自由空间 Green 函数的卷积。对有限振幅，把一阶线性声场代入二阶方程（含非线性源项），求解非齐次 Helmholtz 方程，得到二次谐波与和差频场的积分表达式；辐射指向性由板的模态形状与波数匹配决定。若板面分布包含多个波数分量，则只有满足相位匹配（同步）条件的组合才能高效产生差频/和频与谐波；这与参量阵原理相同。本节还讨论近场与远场、衰减与衍射对谐波辐射的影响，并给出数值例子。

#fig("10.1")[周期性支撑板上方辐射的波前与射线示意图。]

#fig("10.2")[辐射波形示意图（按 10.5 节所述）。]

== 10.6 曲线坐标

许多实际问题（管道、弯曲波导、球壳等）中，线性波方程在曲线坐标（柱坐标、球坐标、椭球坐标等）下可分离。本节把多重尺度/正则摄动方法推广到曲线坐标：在正交曲线坐标 $(xi^1, xi^2, xi^3)$ 中写出质量、动量与状态方程，引入延迟坐标与慢变坐标，按 $epsilon$ 展开并消除长期项，得到沿特征线传播的非线性输运方程（含几何扩散因子与坐标度规）。对于沿管或射线管传播的波，该方程具有广义 Burgers 方程形式，源项与几何扩散、吸收、非线性及坐标度规的导数有关；在球面波、柱面波与弯曲声线情形可退化为已知结果（如球面、柱面广义 Burgers 方程）。曲线坐标方法为第 12 章非线性射线理论提供了基础。

== 10.7 波群

本节分析有限振幅波群（wave group）的传播。对窄带信号，可把声压写成载波与慢变包络的乘积 $p = 1/2 A(X, T) e^(i(k_0 x - omega_0 t)) + "c.c."$，其中包络 $A$ 随慢坐标 $X = epsilon x$、$T = epsilon t$ 变化。代入非线性波方程，按 $epsilon$ 展开，得包络的演化方程。在线性无频散介质中包络以群速度传播且形状不变；计入非线性后，包络演化由非线性 Schrödinger 型方程或 KdV 型方程描述，具体取决于频散与非线性平衡方式。对无频散流体，包络演化可由无频散 Burgers 型方程给出，波群各部分的传播速度依赖局部幅值，导致包络畸变与激波形成；波群中的能量交换与谐波产生可借此分析。在频散介质（如波导、含气泡液体）中，频散与非线性平衡可形成孤子（KdV 情形）或包络孤子（非线性 Schrödinger 情形），相关理论与实验参见 Ablowitz 与 Segur（1981）等。

=== 10.4.1 重正化法的实施与结果

重正化（或应变坐标）法的核心是把线性解中的自变量替换为一组应变化坐标，使按小参数展开的近似解满足消去长期项的方程。具体做法是：在正则摄动解中保留最低阶长期项，把它吸收到传播时间或坐标的重新定义中，例如令 $tau = t - x/c_0 + beta u x / c_0^2$ 类型的应变时间，然后要求重新展开后二阶项不再长期增长。这样得到的一阶解自动包含非线性波形畸变的隐式形式，等价于 Poisson/Earnshaw 解或 Burgers 无损解；在更高阶，重复重正化可得到包含高阶非线性与耗散修正的近似。与多尺度法相比，重正化法的优势是直接作用于原方程与解，不必预先识别多个长度尺度；其局限是须知道正则解的结构并把所有导致长期项的项一致地吸收，对复杂多维问题较难系统化。对平面波，出发点是式（10.14）、（10.15）中正比于 $x$ 的二阶项；把 $c u = epsilon c_0 f(zeta)$ 的关系代入，定义应变坐标后即可消去 $epsilon^2 x$ 项，恢复式（10.33）的 Poisson 形式并得到 Fubini 型高阶谐波。重正化法与多尺度法给出的首阶结果一致，二者本质上是同一奇异摄动思想的不同表述。

=== 10.5.1 有限振幅振动板的辐射场

设无限大刚性障板位于 $z = 0$，其中一部分 $S$ 作横向振动，法向速度 $w(bold(x)_s, t)$ 已知；半空间 $z > 0$ 中辐射声场。线性声场可用 Rayleigh 积分表示：

#eqn("10.34")[$ p_1(bold(r), t) = (rho_0)/(2 pi) integral_S (partial w(bold(x)_s, t - R/c_0))/(partial t) 1/R dif S $]

其中 $R = |bold(r) - bold(x)_s|$，$bold(x)_s$ 为板面点。将 $p_1$ 代入二阶波动方程（含非线性源项）可得二次谐波声压 $p_2$ 的积分表达式；其远场 $R >>$ 板尺寸与波长时化为板面速度 Fourier 谱与指向性因子的乘积。若板面速度分布包含若干空间波数分量，则相位匹配（$bold(k)_1 + bold(k)_2 = bold(k)_s$ 型条件）决定哪些分量对有效产生谐波；差频/和频辐射同样只对满足匹配的波数组合有效。板面有限尺寸产生孔径因子，与 Line 8.3 节的圆活塞指向性相同形式；振动模式若含多个节线，则声场由各模式叠加，非线性混频可产生组合频率。对单频振动板，轴向及远场二次谐波随距离先按线性近场规律增长，在近场-远场过渡后按球面/柱面扩散衰减；吸收限制谐波增长。振动板辐射理论在超声换能器、参量阵与声学显微镜中有应用。

=== 10.6.1 正交曲线坐标中的非线性输运方程

在正交曲线坐标 $(xi^1, xi^2, xi^3)$ 中，$bold(x)$ 的度规因子 $h_1, h_2, h_3$ 满足 $dif s_i = h_i dif xi^i$。连续性、动量与状态方程按曲线坐标写出后，引入相位函数 $S(bold(x))$ 与慢变幅值 $A(bold(x))$，用几何声学射线/特征线作多尺度展开，可得沿射线的非线性输运方程。若以 $s$ 为沿射线弧长、$tau = t - integral dif s/c_0$ 为延迟时间，则一阶输运方程形如

#eqn("10.35")[$ (partial p)/(partial s) + (1)/(2 A)(dif A)/(dif s) p - (beta)/(rho_0 c_0^3) p (partial p)/(partial tau) = (delta)/(2 c_0^3) (partial^2 p)/(partial tau^2) $]

其中 $A(s)$ 为射线管横截面积（含曲线坐标度规与射线汇聚效应），$beta$ 与 $c_0$ 可随位置缓变；$A$ 项即几何扩散，$beta$ 项为非线性陡化，$delta$ 项为吸收。对球面波 $A prop r^2$，得球面广义 Burgers 方程；对柱面波 $A prop r$，得柱面形式；对弯曲管道/声线管，$A(s)$ 由相邻射线 Jacobian 决定。曲线坐标展开还可给出由于坐标曲线弯曲造成的相位修正与声线方程（Hamilton 射线方程）；在弱非均匀介质中这些修正为 $O(epsilon)$，与非线性同阶时应一并保留。输运方程（10.35）是第 12 章非线性射线理论的基础；在无耗、均匀情形化为标准 Burgers 方程。

=== 10.7.1 波群的调制方程

对窄带波群，声压写成 $p = 1/2 A(X, T) e^(j(k_0 x - omega_0 t)) + "c.c."$，其中包络 $A$ 随慢变量 $X = epsilon x$、$T = epsilon t$ 缓变。对无色散流体，线性色散关系 $omega = c_0 k$，群速度等于相速度 $c_0$；将上述形式代入非线性波动方程并按 $epsilon$ 展开，可得包络方程

#eqn("10.36")[$ (partial A)/(partial X) + beta k_0^2/(omega_0) A (partial A)/(partial T) = 0 $]

（无耗情形），它与无损 Burgers 方程在包络形式下等价；其特征在于波群局部能量传播速度依赖局部幅值，导致包络压缩与激波形成。对有色散介质，线性色散关系 $omega(k)$ 给出群速度 $c_g = dif omega/dif k$ 与色散系数 $beta_2 = dif^2 omega/dif k^2$；在弱非线性与弱色散平衡时得 KdV 方程（长波）或非线性 Schrödinger 方程（调制波包），分别支持孤子与包络孤子。波群方法把非线性声学与非线性光学、孤子理论联系起来；在水波、光纤与声波导中均有实验验证。对强非线性波群，可用多尺度/重正化法或直接数值求解。



== 参考文献

- Airy, G. B. (1849). On the difficulty of the theory of sound. Phil. Mag. 3, 188–195.
- Fubini-Ghiron, E. (1935). Anomalie nella propagazione di onde acustiche di grande ampiezza. Alta Frequenza 4, 530–581.
- Goldstein, M. E. (1960). A new formulation of the acoustic wave equation. J. Acoust. Soc. Am. 32, 1275–1280.
- Lamb, H. (1945). Hydrodynamics (Dover, New York).
- Lighthill, M. J. (1949). A method for the solution of certain nonlinear differential equations. Phil. Mag. 40, 1161–1170.
- Nayfeh, A. H. (1973). Perturbation Methods (Wiley, New York).
- Nayfeh, A. H., and Kluwick, A. (1976). A uniformly valid solution for nonlinear plane waves. J. Sound Vib. 45, 135–143.
- Ablowitz, M. J., and Segur, H. (1981). Solitons and the Inverse Scattering Transform (SIAM, Philadelphia).

#openaccess[本章根据知识共享署名 4.0 国际许可协议（http://creativecommons.org/licenses/by/4.0/）的条款开放获取。]
