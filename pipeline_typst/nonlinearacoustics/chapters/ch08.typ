#import "../template.typ": *

= 第 8 章　声束

#align(center)[#text(size: 9.5pt, fill: luma(90))[Mark F. Hamilton] ]

== 8.1 引言

医学超声、声呐、声学显微术与无损检测等领域都会遇到强定向声束。在高声强及真实流体中传播时，定向声辐射的恰当模型必须同时考虑衍射、吸收与非线性的共同作用。Khokhlov–Zabolotskaya–Kuznetsov（KZK）方程（Zabolotskaya 与 Khokhlov，1969；Kuznetsov，1971）一致地计及这三种效应，是本章的理论基础。8.2 节介绍 KZK 方程；8.3 节推导弱非线性轴对称声束中二次谐波、和频与差频产生的一般积分表达式，并对高斯幅值切趾源（未聚焦与聚焦）求解；给出参量阵及圆活塞辐射自解调的渐近表达式；8.4 节给出强非线性活塞辐射（未聚焦与聚焦）的数值结果，展示激波形成及准线性分析未计及的其他效应。

== 8.2 抛物型波动方程

本章全部分析基于 KZK 抛物型波动方程［式（3.65）］：

#eqn("8.1")[$ (partial^2 p)/(partial z partial tau) = c_0/2 nabla_p e r p^2 p + delta/(2 c_0^3) (partial^3 p)/(partial tau^3) + beta/(2 rho_0 c_0^3) (partial^2 p^2)/(partial tau^2) $]

其中 $p$ 为声压，$z$ 为沿声束轴（设沿 $+z$ 方向传播）的坐标，$tau = t - z/c_0$ 为延迟时间，$c_0$ 为小信号声速，$delta$ 为热黏性吸收对应的声扩散率，$beta$ 为非线性系数，$rho_0$ 为环境密度，$nabla_p e r p^2$ 是垂直于声束轴的 $(x, y)$ 平面内的 Laplacian。这里只考虑轴对称声束，$nabla_p e r p^2 = partial^2/(partial r^2) + r^(-1) partial/(partial r)$，$r^2 = x^2 + y^2$。对平面波 $nabla_p e r p^2 p = 0$，式（8.1）化为 Burgers 方程。抛物近似对式（8.1）模拟衍射精度的影响将在 8.3.2 节结合圆活塞辐射讨论。虽然式（8.1）用声压写出，但可一致地用线性平面波阻抗关系 $p = rho_0 c_0 u_z$ 把 KZK 方程及其解用质点速度 $z$ 分量 $u_z$ 表示。进一步讨论见 3.9 节。

== 8.3 准线性理论

下面推导轴对称源弱有限振幅辐射产生二次谐波、和频与差频的一般积分表达式，采用逐次近似法。先考虑单角频率 $omega$ 声束的二次谐波产生。设准线性解

#eqn("8.2")[$ p = p_1 + p_2 $]

其中 $p_1$ 是式（8.1）在频率 $omega$ 的线性解（一阶近似），$p_2$ 是 $p_1$ 的小修正（二阶近似，在非线性相互作用区域内 $|p_2| << |p_1|$），频率为 $2 omega$。写

#eqn("8.3")[$ p_n(r, z, tau) = 1/(2 j) q_n(r, z) e^(j n omega tau) + "c.c." , quad n = 1, 2 $]

其中 $q_1$、$q_2$ 为复声压幅值，c.c. 表示前项的复共轭。当 $q_n$ 为实数时，$p_n = q_n sin n omega tau$。把式（8.2）、（8.3）代入式（8.1），得 $q_1$、$q_2$ 的准线性方程组：

#eqn("8.4")[$ (partial q_1)/(partial z) + j/(2 k) nabla_p e r p^2 q_1 + alpha_1 q_1 = 0, quad (partial q_2)/(partial z) + j/(4 k) nabla_p e r p^2 q_2 + alpha_2 q_2 = (beta k)/(2 rho_0 c_0^2) q_1^2 $]

其中 $alpha_n = delta (n omega)^2/(2 c_0^3)$ 是频率 $n omega$ 处的热黏性衰减系数，$k = omega/c_0$。此后可用任意吸收律来定义 $alpha_1$、$alpha_2$（见 5.2 节，那里还计入频散）。源条件取 $p(r, 0, t) = 1/(2 j) q_1(r, 0) e^(j omega t) + "c.c."$，其中 $q_1(r, 0)$ 是计入幅值与相位切趾的任意分布；并假定源不辐射二次谐波，即 $q_2(r, 0) = 0$。

式（8.4）两式均为线性（第二式因 $q_1^2$ 独立已知），可用 Green 函数构造便于分析的积分形式。定义频率 $n omega$ 处的 Green 函数 $G_n(r, z | r', z')$ 为非齐次方程

#eqn("8.6")[$ (partial G_n)/(partial z) + (j)/(2 n k) nabla_p e r p^2 G_n + alpha_n G_n = 1/(2 pi r) delta(r - r') delta(z - z') $]

的解。利用零阶 Bessel 函数的 Hankel 变换对［式（8.7）］，变换式（8.6）得式（8.8），其解为式（8.9）（含 Heaviside 阶跃函数 $H(z - z')$，表示只有源平面与给定场点之间的非线性相互作用有显著贡献，这是抛物近似的数学结果，式（8.1）只描述前向传播波）。逆变换得

#eqn("8.10")[$ G_n(r, z | r', z') = (j n k)/(2 pi (z - z')) J_0((n k r r')/(z - z')) exp[-alpha_n(z - z') - (j n k (r^2 + r'^2))/(2(z - z'))] $]

用 Green 函数与相应源函数积分即得式（8.4）的解：

#eqn("8.11")[$ q_1(r, z) = 2 pi integral_0^infinity q_1(r', 0) G_1(r, z | r', 0) r' dif r' $]

#eqn("8.12")[$ q_2(r, z) = (pi beta k)/(rho_0 c_0^2) integral_0^z integral_0^infinity q_1^2(r', z') G_2(r, z | r', z') r' dif r' dif z' $]

可见准线性近似下二次谐波产生可解释为体积分布的虚源所辐射的声场，虚源强度正比于 $q_1^2(r', z')$。

同样可求 sum 与差频产生。对双频源，写

#eqn("8.13")[$ p_1 = 1/(2 j) [q_(1 a)(r, z) e^(j omega_a tau) + q_(1 b)(r, z) e^(j omega_b tau)] + "c.c." $]

#eqn("8.14")[$ p_2 = 1/(2 j) [q_(2 a) e^(j 2 omega_a tau) + q_(2 b) e^(j 2 omega_b tau) + q_+ e^(j omega_+ tau) + q_- e^(j omega_- tau)] + "c.c." $]

其中 $omega_plus.minus = omega_a plus.minus omega_b$（设 $omega_a > omega_b$），源处 $q_(2 a) = q_(2 b) = q_+ = q_- = 0$。则

#eqn("8.15")[$ q_plus.minus(r, z) = plus.minus (pi beta k_plus.minus)/(rho_0 c_0^2) integral_0^z integral_0^infinity q_(1 a)(r', z') q_(1 b)^((*))(r', z') G_plus.minus(r, z | r', z') r' dif r' dif z' $]

其中 $G_plus.minus$ 由式（8.10）把 $n k$ 换成 $k_plus.minus = omega_plus.minus/c_0$、$alpha_n$ 换成 $alpha_plus.minus$；复共轭仅用于差频分量。

把式（8.11）代入式（8.12）、（8.15），即可把 $q_2$、$q_plus.minus$ 表为直接依赖源函数的四重积分。Berntsen 等（1984）采用这些形式作数值计算并求远场一般渐近式。下面只对特定源函数（高斯源 8.3.1 节、均匀活塞 8.3.2 节）给出 $q_2$ 的渐近形式；这里先推导 $q_1$ 在远场的一般渐近式。设源标称半径为 $a$，$r' > a$ 时 $q_1(r', 0) = 0$；场点满足 $z >> z_0$，其中 $z_0 = 1/(2 k a^2)$ 称为 Rayleigh 距离，标志基波束近场与远场的过渡。把式（8.10）代入式（8.11），相位项 $-j k r'^2/(2 z)$ 在源点 $r' tilde.op a$ 处幅值至多为 $z_0/z << 1$，可忽略；与式（8.7）第一式比较得

#eqn("8.16")[$ q_1(theta, z) tilde.op (j k z^(-1) e^(-alpha_1 z)) tilde(q)_1(k tan theta, 0) exp(-1/2 j k z tan^2 theta) $]

其中 $theta$ 为与声束轴的夹角，$tan theta = r/z$。远场 $q_1$ 由源分布的 Hankel 变换确定［式（8.7）中 $kappa = k tan theta$］。式（8.16）表明基波束远场幅值按 $z^(-1) e^(-alpha_1 z)$ 衰减（球面扩散与吸收）；相位项 $-1/2 j k z tan^2 theta$ 在抛物近似框架内描述波前的球面曲率。定义归一化远场指向性函数

#eqn("8.17")[$ D_1(theta) = (tilde(q)_1(k tan theta, 0))/(tilde(q)_1(0, 0)), quad D_1(0) = 1 $]

=== 8.3.1 高斯源

高斯幅值切趾源在有限振幅声束模型中常用，因为准线性近似下常可得闭合解，有助于洞察衍射、吸收与非线性的共同效应。

先考虑二次谐波产生，设源函数

#eqn("8.18")[$ q_1(r, 0) = p_0 exp[-(r/a)^2] $]

其中 $p_0$ 为源峰值声压，$a$ 为有效源半径。代入式（8.11）得线性解

#eqn("8.19")[$ q_1(r, z) = (p_0 e^(-alpha_1 z))/(1 - j z/z_0) exp[-(r/a)^2/(1 - j z/z_0)] $]

其中 $z_0 = 1/2 k a^2$。对 $z << z_0$，式（8.19）化为 $q_1 tilde.op p_0 exp[-alpha_1 z - (r/a)^2]$，描述波前为平面、横向幅值分布与源处相同的准直束。远场解由式（8.16）给出，指向性函数为

#eqn("8.20")[$ D_1(theta) = exp[-1/4 (k a)^2 tan^2 theta] $]

$k a$ 越大（源尺寸与波长之比越大）声束越窄。式（8.19）在 $alpha_1 = 0$ 时的轴向幅值见图 8.1，为随距离单调减小的函数；$z/z_0 >> 1$ 时 $q_1$ 的轴向相位趋近 $90 d e g r e e$。

把式（8.19）代入式（8.12）得二次谐波声压的准线性解

#eqn("8.21")[$ q_2(r, z) = (j P_2 e^(-alpha_2 z + j(2 alpha_1 - alpha_2) z_0))/(1 - j z/z_0) exp[-(2(r/a)^2)/(1 - j z/z_0)] times {E_1[j(2 alpha_1 - alpha_2) z_0] - E_1[j(2 alpha_1 - alpha_2)(z_0 - j z)]} $]

其中 $P_2 = beta p_0^2 k^2 a^2/(4 rho_0 c_0^2)$，$E_1(xi) = integral_xi^infinity u^(-1) e^(-u) dif u$ 为指数积分，在衍射声束准线性解中经常出现。其两个有用渐近性质：$|xi| >> 1$ 时 $E_1(xi) tilde.op xi^(-1) e^(-xi)$；$|xi| << 1$ 时 $E_1(xi) tilde.op -(C + ln xi)$，其中 $C = 0.577$ 为 Euler 常数。比较式（8.19）与（8.21）可见 $q_2(r) prop q_1^2(r)$，表明二次谐波束宽在所有距离 $z$ 上都比基波束窄 $1/sqrt(2)$ 倍；谐波产生沿 $z$ 轴最有效，因为那里基波最强。

忽略吸收（$alpha_1 = alpha_2 = 0$）时，式（8.21）化为

#eqn("8.22")[$ q_2(r, z) = (j P_2 ln(1 - j z/z_0))/(1 - j z/z_0) exp[-(2(r/a)^2)/(1 - j z/z_0)] $]

在基波准直近场（$z << z_0$），展开式（8.22）得 $q_2 tilde.op (p_0^2 beta k z/(2 rho_0 c_0^2)) exp[-2(r/a)^2]$，描述与源附近平面波场二次谐波产生相同的线性增长率。对 $z >> z_0$，式（8.22）化为

#eqn("8.23")[$ q_2(theta, z) tilde.op P_2 (ln(z/z_0) - j pi/2)/(z/z_0) D_1^2(theta) exp(-j k z tan^2 theta) $]

二次谐波指向性等于基波指向性的平方。二次谐波最终衰减率为 $(z_0/z) ln(z/z_0)$，这是球面基波产生二次谐波的依赖关系［式（4.285）］，要到 $ln(z/z_0) >> 1$ 才达到。线性声学中 $z/z_0 >> 1$ 即远场，而无吸收时二次谐波远场由 $ln(z/z_0) >> 1$ 决定（Garrett 等，1984；Berntsen 等，1984）。无吸收时二次谐波主要在基波近场（$z < z_0$）内产生，超过后球面扩散降低相互作用强度；$q_2$ 的相位超前趋近 $180 d e g r e e$。

计入吸收时须区分衰减系数的频率依赖（Darvennes 等，1991）。对 $z >> z_0$，式（8.21）第二个指数积分变为 $E_1[(2 alpha_1 - alpha_2) z]$，其随 $z$ 指数增长还是衰减取决于 $(2 alpha_1 - alpha_2)$ 的符号。最常见的是 $2 alpha_1 < alpha_2$，适用于 $alpha prop omega^m$（$m > 1$）的流体（如经典热黏性流体 $m = 2$）；$m < 1$ 时 $2 alpha_1 > alpha_2$。

对 $2 alpha_1 < alpha_2$，大 $z$ 时式（8.21）第二个指数积分指数增长并主导第一个，得

#eqn("8.24")[$ q_2(theta, z) tilde.op (P_2 z_0)/(alpha_2 - 2 alpha_1) (e^(-2 alpha_1 z))/z^2 D_1^2(theta) exp(-j k z tan^2 theta) $]

即远场 $q_2(theta, z) prop q_1^2(theta, z)$（回忆式（8.16）、（8.17））：二次谐波只依赖基波束的局部性质。原因是二次谐波虚源分布幅值渐近正比于 $z^(-2) e^(-2 alpha_1 z)$（因正比于 $q_1^2$），而虚源辐射的二次谐波按 $z^(-1) e^(-alpha_2 z)$ 衰减（自由传播球面波）；当 $2 alpha_1 < alpha_2$ 时虚源衰减慢于其辐射的声，故远场二次谐波行为由相邻虚源行为即 $q_1^2$ 决定。

对 $2 alpha_1 > alpha_2$，大 $z$ 时第二个指数积分可略，二次谐波幅值渐近正比于 $z^(-1) e^(-alpha_2 z) D_1^2(theta)$，即与频率 $2 omega$ 的自由传播球面波相同的 $z$ 依赖，因为此时虚源分布比其辐射的声衰减更快。

最后考虑双频高斯源 $q_(1 a)(r, 0) = p_(0 a) exp[-(r/a)^2]$、$q_(1 b)(r, 0) = p_(0 b) exp[-(r/b)^2]$（$p_(0 a), p_(0 b), a, b$ 可不同）的 sum 与差频产生。忽略吸收时式（8.15）给出式（8.26）（含指数积分，见书），轴上化为

#eqn("8.27")[$ q_plus.minus(0, z) = (j P_plus.minus)/(f_plus.minus) ln(1 minus.plus j k_plus.minus z f_plus.minus/g_plus.minus) $]

远场指向性为基波指向性之积 $D_(1 a)(theta) D_(1 b)(theta)$。关于远场性质（与参量阵差频辐射的关系）见 8.3.4 节。式（8.26）可推广到有位移和偏转的源（Darvennes 与 Hamilton，1990），从而分析轴线以非零角度相交的声束产生的非线性效应，即声散射声（综述与早期理论实验见 Berntsen 等，1989）。

#fig("8.1")[高斯束中基波（$n=1$）与二次谐波（$n=2$）分量轴向幅值（实线）与相位（虚线）的预言传播曲线，无吸收。]

=== 8.3.2 活塞源

取源幅值分布

#eqn("8.28")[$ q_1(r, 0) = p_0 H(a - r) $]

用以模拟速度幅值 $u_0 = p_0/(rho_0 c_0)$ 的圆活塞振动。圆活塞辐射的解析研究比高斯源困难：式（8.11）的闭合解只在轴上与远场可得，式（8.12）、（8.15）也只有渐近闭式。把式（8.28）代入式（8.11）可改写为（Naze Tjøtta 与 Tjøtta，1980）

#eqn("8.29")[$ q_1(r, z) = p_0 e^(-alpha_1 z) [1 - e^(-j z_0/z) + 2 e^(-j z_0/z) integral_0^(r z_0/(a z)) e^(-j z xi^2/z_0) J_1(2 xi) dif xi] $]

其中 $J_1$ 为一阶 Bessel 函数。式（8.29）便于数值计算，因为 $r$ 只出现在积分上限中。注意 $z = 0$ 处有奇异性，其邻域解无效且不能恢复源条件（8.28）（高斯源条件则可从式（8.19）恢复）。轴上解中积分消失，余项合并为

#eqn("8.30")[$ q_1(0, z) = j 2 p_0 sin(z_0/(2 z)) exp(-alpha_1 z - j z_0/(2 z)) $]

展开带障板圆活塞辐射的 Helmholtz 方程解可证明，在 $z/a >> (k a)^(1/3)$（Kunitsyn 与 Rudenko，1978）即通常超过几个源半径时，式（8.30）与之吻合。随 $z$ 增大，式（8.30）幅值在 0 与 $2 p_0 e^(-alpha_1 z)$ 间振荡，在 $z = z_0/(2 m pi)$（$m = 1, 2, dots.h$）处过零。近场振荡伴随快速相位变化，在最后一个轴上零点（$m = 1$）之前不利于高效谐波产生；最后一个极大值在 $z tilde.op z_0/pi$，$z >> z_0$ 时幅值按 $z^(-1) e^(-alpha_1 z)$ 衰减。远场传播由式（8.16）描述，指向性函数为

#eqn("8.31")[$ D_1(theta) = (2 J_1(k a tan theta))/(k a tan theta) $]

刚性障板圆活塞小信号辐射的精确指向性函数是把式（8.31）中 $tan theta$ 换成 $sin theta$；$tan theta tilde.op sin theta$ 的程度（如 $theta = 20 d e g r e e$）可指示抛物近似有效的最大角度。更详细比较见 Naze Tjøtta 与 Tjøtta（1980）。

二次谐波准线性解一般含四重积分，须数值求值；故通常直接数值积分式（8.4）第二式乃至式（8.1）来模拟活塞场中二次谐波产生（8.4 节即如此）。这里仅关注二次谐波远场渐近解（Garrett 等，1984；Berntsen 等，1984）。对 $alpha_2 > 2 alpha_1$ 得

#eqn("8.32")[$ q_2(theta, z) tilde.op (beta p_0^2 k^3 a^4)/(8 rho_0 c_0^2 (alpha_2 - 2 alpha_1)) (e^(-2 alpha_1 z))/z^2 D_1^2(theta) exp(-j k z tan^2 theta) $]

形式与式（8.24）相同。在 $z_0 << z << L_a$（$L_a = min((2 alpha_1)^(-1), alpha_2^(-1))$ 为吸收长度）区域，场点超出基波近场但吸收尚不重要，对 $alpha_1 = alpha_2 = 0$ 有

#eqn("8.33")[$ q_2(theta, z) tilde.op (beta p_0^2 k^3 a^4)/(8 rho_0 c_0^2) exp(-j k z tan^2 theta) times 1/z [ln((2 z)/(nu z_0)) - j pi/2] D_1^2(theta) + D_(2 f)(theta) $]

其中 $nu = e^C = 1.78$，$D_(2 f)(theta)$ 为须数值计算的积分，与 $z$ 无关且量级与 $D_1^2(theta)$ 相同。因此乘积指向性 $D_1^2(theta)$ 要到 $ln(z/z_0) >> 1$ 才能准确表示束图，此前 $D_(2 f)$ 贡献不可忽略；$D_(2 f)$ 项代表附加旁瓣，可在约百倍 Rayleigh 距离内显著。

=== 8.3.3 聚焦源

对聚焦圆活塞或高斯源，可用几何聚焦变换（把源分布乘以聚焦相位因子）在准线性理论中处理。设源处附加相位 $-j k r'^2/(2 F)$（$F$ 为焦距），则高斯源线性解只需把 $z_0$ 换成等效参数；聚焦使焦区声强增强、二次谐波与高次谐波产生增强，焦后声束发散。对聚焦高斯束，束腰处（焦区）声压幅值放大因子约为 $F/z_0$，焦区长度约为 $2 z_0$。准线性解仍由式（8.21）等给出，只需把 $z/z_0$ 换成相应的复聚焦参数；强非线性数值结果见 8.4 节。

=== 8.3.4 参量阵

参量阵利用强高频“泵”波在有限振幅传播中的非线性相互作用，在吸收限制的相互作用区内产生沿同一方向传播的差频（及和频）定向声束（Westervelt，1963）。考虑两列共线基波 $omega_a > omega_b$，在强吸收极限（$L_a << z_0$）且场点远离相互作用区（$z >> L_a$）时，差频声压为

#eqn("8.43")[$ q_-(theta, z) tilde.op (j p_(0 a) p_(0 b) beta k_-^2 a^2)/(4 rho_0 c_0^2 alpha_T) (e^(-alpha_- z))/z D_W(theta) D_A(theta) exp(-1/2 j k_- z tan^2 theta) $]

其中 Westervelt 指向性 $D_W(theta) = 1/(1 + j(k_-/(2 alpha_T)) tan^2 theta)$ 来自对 $z'$ 的积分，孔径因子 $D_A(theta) = 2 J_1(k_- a tan theta)/(k_- a tan theta)$ 来自对 $r'$ 的积分。

主要限制为强吸收（标称 $L_a < z_0$）且场点远离非线性相互作用区（$z >> L_a$）。轴上差频声压幅值正比于阵长 $L_a$，随距离按 $z^(-1) e^(-alpha_- z)$ 变化。对 $k_- a$ 较小（通常 $omega_a >> omega_b$），$D_A$ 随 $theta$ 变化相对 $D_W$ 较弱，差频场指向性主要由 $D_W$ 决定：$|D_W|$ 随 $theta$ 单调减小，$theta = 0$ 处最大且无旁瓣。这种辐射图由阵的端射特性产生：基波沿 $z$ 轴以速度 $c_0$ 传播，构成相控线阵虚源，把能量共振地、最高效地泵入沿同方向传播的差频声。无旁瓣源于式（8.42）中 $e^(-alpha_T z')$ 因子造成的连续指数幅值渐削。与 $D_W$ 相关的半功率角定义为 $(k_-/(2 alpha_T)) tan^2 theta_(H P) = 1$；在抛物近似精度内（窄束）取 $tan theta_(H P) tilde.op theta_(H P)$，得

#eqn("8.45")[$ theta_(H P) = sqrt(2 alpha_T)/k_- = sqrt(2/(k_- L_a)) $]

基波束宽由 $k_a a$、$k_b a$ 经式（8.31）决定，而差频声束宽主要依赖 $k_- L_a$。只要吸收把非线性相互作用限制在基波近场并忽略孔径因子，差频束宽基本上与源半径 $a$ 无关。因此参量辐射能以较低频率、低得多的旁瓣产生比同半径 $a$ 源直接小信号辐射（其束图为 $D_A$）更定向的声束。此外，对 $omega_a >> omega_b$，任一基波频率的微小百分比变化对应差频的大百分比变化，从而可用窄带换能器（基波频率）产生宽带差频辐射。与常规声源相比的代价是参量产生的声效率较低。Bellin 与 Beyer（1962）报道了首次参量阵实验，验证了 Westervelt 理论的主要特征。

图 8.3 给出 Muir 与 Willette（1972）的测量：半径 $a = 3.8 thin "cm"$ 的圆活塞在水中辐射双频基波束，$omega_a/(2 pi) = 482 thin "kHz"$、$omega_b/(2 pi) = 418 thin "kHz"$，Rayleigh 距离 $z_0 = 1.4 thin "m"$，吸收长度 $L_a tilde.op 100 thin "m"$，故 $L_a >> z_0$，差频产生由基波远场非线性相互作用主导（Westervelt 模型未计及）。尽管如此，即使 $omega_a/omega_- = 7.5$，$omega_a$ 与 $omega_-$ 的束宽仍相近，且差频无旁瓣；$omega_+$ 处束图比基波窄，近似为 $D_(1 a)(theta) D_(1 b)(theta)$。右侧相应轴向传播曲线表明，吸收最终对基波、二次谐波与和频波造成更大损失，使差频分量成为远离声源处唯一幸存者。Muir 与 Willette 的数值结果（实线）只计远场非线性相互作用，即用式（8.16）代替式（8.41）作为基波束。

参量接收阵则利用强准直“泵”波束（频率 $omega_a$）确定低频信号（$omega_b << omega_a$）的传播方向：在泵束轴线上距源 $L$ 处放置接收器，检测两基波非共线相互作用产生的和/差频 $omega_plus.minus$（$<< omega_a$）。可证明接收器处 $q_plus.minus$ 幅值近似正比于 $D_b(theta) = sin Phi/Phi$，其中 $Phi = k_b L sin^2(theta/2)$，$theta$ 为泵束轴与低频信号传播方向夹角（Berktay 与 Al-Temini，1969；Zverev 与 Kalachev，1970）。$D_b(theta)$ 正是频率 $omega_b$、长度 $L$ 的连续端射阵指向性函数：泵束轴上的非线性相互作用合成了端射阵的微分元。主要优点是方向性由泵源与接收器间距 $L$ 决定，原则上可用两个较小换能器构成大有效孔径。Truchard（1975a, 1975b）作了广泛理论与实验研究；参量阵专著见 Novikov 等（1987）。

#fig("8.3")[水中参量阵产生的束图测量：（a）上基频，（b）差频，（c）和频，右侧为相应传播曲线（Muir 与 Willette，1972；实线为其理论模型）。]

=== 8.3.5 自解调

考虑活塞的如下瞬态源条件：

#eqn("8.46")[$ p(r, 0, t) = p_0 f(t) H(a - r), quad f(t) = E(t) sin[omega_0 t + phi(t)] $]

其中幅值调制 $E(t)$ 与相位调制 $phi(t)$ 相对 $sin omega_0 t$ 缓变，载波瞬时角频率 $Omega = omega_0 + dif phi/dif t$。如 8.3.4 节，取频率 $omega_0$ 处衰减系数 $alpha_0$ 足够大（$alpha_0 z_0 >> 1$，$z_0 = 1/2 k_0 a^2$，$k_0 = omega_0/c_0$），使非线性相互作用局限于近场。按参量阵模型，把基波束近似为准直平面波，并设指数衰减按瞬时角频率局部作用：

#eqn("8.47")[$ p_1(r, z, tau) tilde.op p_0 e^(-alpha(tau) z) E(tau) sin[omega_0 tau + phi(tau)] H(a - r) $]

对热黏性流体，$alpha(tau) = [Omega(tau)/omega_0]^2 alpha_0$。二次声压 $p_2$ 的频率成分由 $p_1^2$ 决定，含与 $E^2(tau) cos[2 omega_0 tau + 2 phi(tau)]$ 相关的高频及与 $E^2(tau)$ 相关的低频；高频谱比低频谱吸收更快，远场只剩低频贡献。保留后者并忽略高次谐波产生，写

#eqn("8.48")[$ p_1^2(r, z, tau) tilde.op 1/2 p_0^2 e^(-2 alpha(tau) z) E^2(tau) H(a - r) $]

令 $L_a = (2 alpha_0)^(-1)$ 表征非线性相互作用区长度，设 $L_a < z_0$，求 $z >> L_a$ 的解。再设非线性产生的低频分量吸收较弱（$E(t)$、$phi(t)$ 缓变，对应极低频率），对式（8.1）取 $delta = 0$ 积分得 $p_2$ 的非齐次波动方程

#eqn("8.49")[$ (partial p_2)/(partial z) - c_0/2 integral_(-infinity)^tau (nabla_p e r p^2 p_2) dif tau = beta/(2 rho_0 c_0^3) (partial p_1^2)/(partial tau) $]

时域轴上 Green 函数解由式（8.10）构造（$r = 0$、无吸收、$n k -> omega/c_0$）：

#eqn("8.50")[$ G_omega(0, z | r', z') = (j omega)/(2 pi c_0 (z - z')) exp(-(j omega r'^2)/(2 c_0 (z - z'))) $]

利用 Fourier 变换，轴上解为

#eqn("8.51")[$ p_2(0, z, tau) = beta/(2 rho_0 c_0^4) (partial^2)/(partial tau^2) integral_0^z integral_0^infinity p_1^2(r', z', tau - (r'^2)/(2 c_0 (z - z'))) (r' dif r' dif z')/(z - z') $]

取 $z$ 足够大忽略相位项 $r'^2/(2 c_0(z-z'))$，用 $dif z'/(z-z')$ 代替 $dif z'/z$ 并把 $z'$ 上限于 $infinity$，代入式（8.48）作初等积分得

#eqn("8.52")[$ p_2(0, z, tau) tilde.op (beta p_0^2 a^2)/(16 rho_0 c_0^4 z) (dif^2)/(dif tau^2) (E^2(tau))/(alpha(tau)) $]

一个导数来自式（8.49）右端，第二个与近场到远场传播相关（对应式（8.16）中首因子 $j k$）。$phi = "const"$ 从而 $alpha(tau) = alpha_0$ 时式（8.52）化为 Berktay（1965）解。Moffett 等（1970）首次测量自解调，并证明与 Berktay 预言的波形一致（Moffett 等，1971）。

计入热黏性吸收时可构造轴上完整解 $p = p_1 + p_2$。对式（8.46）第一式源条件、任意 $f(t)$，式（8.1）的线性轴向解为（Frøysa 等，1993）

#eqn("8.53")[$ p_1(0, z, tau) = p_0 [f(tau) - f(tau - a^2/(2 c_0 z))] * D(z, tau) $]

其中 $D(z, tau) = (c_0^3/(2 pi delta z))^(1/2) exp(-c_0^3 tau^2/(2 delta z))$ 为热黏性耗散函数，$*$ 表示对 $tau$ 的卷积。对 $f(t) = sin omega t$，式（8.53）化为 $q_1$ 由式（8.30）给出的结果。对 $z > L_a$，$p_2$ 的传播可用线性理论描述；设 $p_2$ 在源前紧致体积内产生，合并式（8.52）、（8.53）得轴上波形解（Averkiou 等，1993）

#eqn("8.54")[$ p(0, z, tau) tilde.op p_0 [f(tau) - f(tau - a^2/(2 c_0 z))] + (beta p_0 a^2)/(16 rho_0 c_0^4 z) (dif^2)/(dif tau^2) [E^2(tau)/alpha(tau)] * D(z, tau) $]

近源处（$z tilde.op L_a$）、$p_2$ 渐近式尚无效时，$p$ 的主要贡献为基波 $p_1$。与式（8.1）数值解比较表明 $alpha_0 z_0 > 1$ 时式（8.54）准确。

图 8.4 比较了中心频率 $omega_0/(2 pi) = 3.5 thin "MHz"$ 的音爆在甘油中由半径 $a = 6.4 thin "mm"$ 活塞辐射的自解调理论与实验（Averkiou 等，1993）：$z_0/L_a tilde.op 30$，非线性相互作用区远在基波近场内终止；理论由式（8.54）给出，取 $E(t) = exp[-(omega_0 t/(25 pi))^(10)]$、$phi(t) = 0$、$z_0/overline(z) = 1.6$，$overline(z) = rho_0 c_0^3/(beta p_0 omega_0)$ 为频率 $omega_0$ 处无损平面波激波形成距离。可见音爆相对低频“自解调”波形衰减极快，$z/z_0 = 1.15$ 时几乎只剩式（8.52）预言的波形；右侧频谱显示无显著二次谐波产生。

#fig("8.4")[甘油中脉冲声束自解调的轴向波形（理论与实验，前两列）及相应频谱（实验，第三列）；插口 dB 值表示相对源的电平（据 Averkiou 等，1993）。]

== 8.4 强非线性

强非线性指准线性理论无法模拟的效应，例如波形畸变与激波形成；通常须数值求解式（8.1）（见 11.3.1 节）。在讨论数值结果前，先介绍两种解析求解完全非线性 KZ 方程（即无损耗式（8.1））的方法，二者均假定源处高斯幅值切趾，但可推广到其他源分布。

第一种方法结合非线性几何声学技巧（Hamilton 等，1997）：从声压绕声束轴的展开得耦合方程，导出单频高斯束激波前区域的近似轴向解；解在时域给出，具有简单隐式解析形式；在衍射消失的高频几何声学极限下化为 KZ 方程的平面波解（无损 Burgers 方程解），也可在频域表为显式 Fourier 级数并在极高频极限下化为 Fubini 解；与 KZ 方程数值解吻合良好；按声马赫数幂展开可恢复准线性无损轴向解（8.19）、（8.22）。分析给出近似无损高斯束轴上激波形成距离 $overline(z)_G$ 的超越方程（源条件对应式（8.18））：

#eqn("8.55")[$ 1/4 ln^2[1 + (overline(z)_G/z_0)^2] + arctan^2(overline(z)_G/z_0) = (overline(z)/z_0)^2 $]

其中 $overline(z) = rho_0 c_0^3/(beta p_0 omega_0)$ 为相应平面波激波形成距离。可见 $z_0 -> infinity$（$a -> infinity$）时 $overline(z)_G -> overline(z)$，$z_0 -> 0$（$a -> 0$）时 $overline(z)_G -> z_0 e^(overline(z)/z_0)$，分别与平面波、球面波理论一致；结果也计入了聚焦效应。

第二种方法把重正化摄动技巧（10.4 节）与弱激波理论结合（Frøysa 与 Coulouvrat，1996）；虽也限于高斯束，但可处理脉冲、轴上与轴外，并计及激波形成；与数值解比较在很宽参数范围内准确，甚至远超激波形成距离，代价是复杂性增加（须在问题准线性解中作多次数值积分；确定激波位置也须精细步骤）。

现转向式（8.1）的直接数值解。为便于计算，常用变换（Hamilton 等，1985）：

#eqn("8.56")[$ P = (1 + z/z_0) p/p_0, quad R = (r/a)/(1 + z/z_0), quad Z = z/z_0, quad T = omega_0 tau - (r^2/a^2)/(1 + z/z_0) $]

其中 $a$ 为特征源半径，$omega_0$ 为参考频率，$z_0 = 1/2 k_0 a^2$（$k_0 = omega_0/c_0$），$p_0$ 为特征源幅值。代入式（8.1）并对 $T$ 积分得

#eqn("8.57")[$ (partial P)/(partial Z) = 1/(4(1 + Z)^2) integral_(-infinity)^T (nabla_R^2 P) dif T + A (partial^2 P)/(partial T^2) + N P/(1 + Z) (partial P)/(partial T) $]

其中 $nabla_R^2 = partial^2/(partial R^2) + R^(-1) partial/(partial R)$，$A = alpha_0 z_0$ 为无量纲衰减系数（$alpha_0$ 为频率 $omega_0$ 处衰减系数），$N = z_0/overline(z)$ 为无量纲非线性系数（$overline(z)$ 为无损平面波激波形成距离）。该变换保持式（8.1）的抛物形式，但系数随距离变化；$Z >> 1$ 时 $R tilde.op 1/2 k_0 a tan theta$、$T tilde.op omega_0 tau - k_0 r^2/(2 z)$，故常数 $R$、$T$ 分别对应远场径向发散与球面波前曲率。式（8.56）、（8.57）可修正以适应聚焦声束的会聚与随后发散（Hart 与 Hamilton，1988）。

式（8.57）可直接在时域积分（Lee 与 Hamilton，1995；另见 11.3.1.3 节），便于研究脉冲声束；时域数值解也已计入弛豫效应（Cleveland 等，1996）。对单频或双频源声束，频域算法往往更高效。此时解取 Fourier 级数形式

#eqn("8.58")[$ P(R, Z, T) = 1/2 sum_(n = 1)^M P_n(R, Z) e^(j n T) + "c.c." $]

级数在数值上截断到第 $M$ 次谐波；代入式（8.57）得可数值求解谱幅 $P_n$ 的耦合方程（Naze Tjøtta 等，1990；另见 11.3.1.2 节）：

#eqn("8.59")[$ (partial P_n)/(partial Z) = (nabla_R^2 P_n)/(j 4 n (1 + Z)^2) - n^2 A P_n + (j n N)/(4(1 + Z)) sum_(m = 1)^(n - 1) P_m P_(n - m) + 2 sum_(m = n + 1)^M P_m P_(m - n)^"*" $]

对衰减系数不按频率平方依赖的流体，式（8.59）中 $n^2 A$ 可换成任意系数 $A_n + j D_n$，其中 $D_n$ 也计入频散（见 5.2 节）。Baker（1992）、Baker 与 Humphrey（1992）以及 Baker 等（1988）的一系列文章报道了与基于 KZK 方程耦合谱方程数值解比较的首批系统实验。

图 8.5 把水中未聚焦圆活塞辐射声束谐波产生的测量与式（8.59）计算比较。图 8.5a 测量（Averkiou 与 Hamilton，1997）用半径 $a = 9.4 thin "mm"$ 的源在 $omega_0/(2 pi) = 2.25 thin "MHz"$ 辐射（$A = 0.053$，$N = 0.97$）；图 8.5b 束图测量（TenCate，1993）在 $z/z_0 = 2.9$ 处，用半径 $a = 12.1 thin "mm"$ 的源在 1 MHz 辐射（$A = 0.008$，$N = 0.42$）。如 8.3.2 节所述，高效谐波产生主要发生在基波最后一个轴上极小值之后（图 8.5a）。图 8.5b 表明第 $n$ 次谐波束图的旁瓣数为源频率束图的 $n$ 倍（Berntsen 等，1984；Hamilton 等，1985）；随 $n$ 增大，谐波分量更定向且旁瓣抑制更强。附加旁瓣是近场效应，可在约百倍 Rayleigh 距离内显著；TenCate（1993）测量表明二次谐波束图中附加旁瓣（对应式（8.33）中函数 $D_(2 f)(theta)$）幅值按 $z^(-1) e^(-alpha_2 z)$ 衰减。

图 8.6 显示数值结果（Hamilton 等，1985），展示吸收对圆活塞场中附加旁瓣相对电平的影响（$z/z_0 = 10$，$N = 1.5$）。强吸收（$A = alpha_0 z_0 = 1.0$，因而 $z = 10 alpha_0^(-1)$）时附加旁瓣完全被衰减，远场结构完全建立，第 $n$ 次谐波分量指向性函数几乎由 $D_n(theta) = D_1^n(theta)$ 给出（Lockwood 等，1973），$D_1$ 由式（8.31）定义。弱吸收（$alpha_0 z_0 = 0.01$，因而 $z = 0.1 alpha_0^(-1)$）时附加旁瓣非常显著，束图类似图 8.5b。此外，减小吸收效应（或类似地增大源级从而增大非线性相对效应）使主瓣变平，导致旁瓣相对电平升高；最终主瓣中非线性效应足够强，出现声饱和（Shooter 等，1974；另见 4.4.3.4 节），进一步增大源级不再增大给定距离处轴向声压。

高强度音爆传播的数值结果见图 8.7：源条件在 $z = 0$ 由式（8.46）给出，包络为高斯 $E(t) = exp[-(omega_0 t/(3 pi))^2]$、$phi(t) = 0$，脉宽较窄，故包含宽频谱；展示了波形随距离的演化、激波形成与谐波谱，以及非线性、衍射与吸收的共同作用。图 8.8 给出水中圆活塞脉冲声束的轴向传播与束图测量与数值计算比较，显示脉冲声束的谐波产生、自解调与定向特性。

#fig("8.5")[（a）水中圆活塞辐射谐波产生的轴向传播曲线（Averkiou 与 Hamilton，1997）与（b）束图（TenCate，1993）。]

#fig("8.6")[圆活塞场谐波束图随吸收变化的计算（$z = 10 z_0$；Hamilton 等，1985）：$n=1$（实线）、$n=2$（点划线）、$n=3$（虚线）、$n=4$（点线）。]

#fig("8.7")[圆活塞轴上脉冲声束的波形与频谱计算（Lee 与 Hamilton，1995）。]

#fig("8.8")[水中圆活塞脉冲声束轴向传播曲线与束图的测量（实线）与计算比较。]

== 参考文献

- Averkiou, M. A., and Hamilton, M. F. (1997). Nonlinear distortion of short pulses radiated by plane and focused circular pistons. J. Acoust. Soc. Am. 102, 2539–2548.
- Averkiou, M. A., Lee, C. P., and Hamilton, M. F. (1993). Self-demodulation of amplitude- and frequency-modulated pulses in a thermoviscous fluid. J. Acoust. Soc. Am. 94, 2876–2883.
- Baker, A. C. (1992). Nonlinear propagative effects for finite amplitude sound beams. Ph.D. dissertation, The University of Texas at Austin.
- Baker, A. C., and Humphrey, V. F. (1992). Distortion and high-frequency generation due to nonlinear propagation of short ultrasonic pulses from a plane circular piston. J. Acoust. Soc. Am. 92, 1699–1705.
- Baker, A. C., Berg, A. M., Sahin, A., and Tjøtta, J. N. (1988). Nonlinear propagation of short ultrasonic pulses. J. Acoust. Soc. Am. 84, 1078–1084.
- Bellin, J. L. S., and Beyer, R. T. (1962). Experimental investigation of the parametric end-fire array. J. Acoust. Soc. Am. 34, 1051–1054.
- Berntsen, J., Naze Tjøtta, J., and Tjøtta, S. (1984). Nearfield of a finite amplitude sound beam. J. Acoust. Soc. Am. 75, 1107–1115.
- Berntsen, J., Naze Tjøtta, J., and Tjøtta, S. (1989). Interaction of sound waves. Part IV: Scattering of sound by sound. J. Acoust. Soc. Am. 86, 1968–1983.
- Berktay, H. O. (1965). Possible exploitation of non-linear acoustics in underwater transmitting applications. J. Sound Vib. 2, 435–461.
- Berktay, H. O., and Al-Temini, S. (1969). Virtual arrays for underwater reception. J. Sound Vib. 9, 295–307.
- Cleveland, R. O., Hamilton, M. F., and Blackstock, D. T. (1996). Time-domain modeling of finite-amplitude sound in relaxing fluids. J. Acoust. Soc. Am. 99, 3312–3318.
- Darvennes, C. M., and Hamilton, M. F. (1990). Scattering of sound by sound from two Gaussian beams. J. Acoust. Soc. Am. 87, 1955–1964.
- Darvennes, C. M., Hamilton, M. F., Naze Tjøtta, J., and Tjøtta, S. (1991). Effects of absorption on the nonlinear interaction of sound beams. J. Acoust. Soc. Am. 89, 1028–1036.
- Frøysa, K.-E., and Coulouvrat, F. (1996). A renormalization method for nonlinear focusing of ultrasonic waves. J. Acoust. Soc. Am. 99, 3312–3318.
- Frøysa, K.-E., Naze Tjøtta, J., and Tjøtta, S. (1993). Finite amplitude sound beams (self-demodulation). J. Acoust. Soc. Am. 94, 2876–2883.
- Garrett, G. S., Tjøtta, J. N., and Tjøtta, S. (1983). Nearfield of a finite amplitude sound beam. J. Acoust. Soc. Am. 74, 1121–1128.
- Garrett, G. S., Tjøtta, J. N., and Tjøtta, S. (1984). Far-field of a finite amplitude sound beam. J. Acoust. Soc. Am. 75, 1116–1122.
- Hamilton, M. F., Tjøtta, J. N., and Tjøtta, S. (1985). Nonlinear effects in the farfield of a directive sound beam. J. Acoust. Soc. Am. 78, 202–211.
- Hamilton, M. F., Blackstock, D. T., and others (1997). Nonlinear acoustics of bounded sound beams. J. Acoust. Soc. Am. 101, 3106(A).
- Hart, T. S., and Hamilton, M. F. (1988). Nonlinear effects in focused sound beams. J. Acoust. Soc. Am. 84, 1488–1496.
- Khokhlov, R. V., and Zabolotskaya, E. A. (1969). Quasi-plane waves in the nonlinear acoustics of confined beams. Sov. Phys. Acoust. 15, 35–40.
- Kunitsyn, V. E., and Rudenko, O. V. (1978). The theory of nonlinear acoustics of inhomogeneous and bounded beams. Sov. Phys. Acoust. 24, 121–127.
- Kuznetsov, V. P. (1971). Equations of nonlinear acoustics. Sov. Phys. Acoust. 16, 467–470.
- Lee, C. P., and Hamilton, M. F. (1995). Time-domain modeling of pulsed finite-amplitude sound beams. J. Acoust. Soc. Am. 97, 906–917.
- Lockwood, J. C., Muir, T. G., and Blackstock, D. T. (1973). Directivity of harmonic generation by finite-amplitude sound beams. J. Acoust. Soc. Am. 54, 336–340.
- Moffett, M. B., Westervelt, P. J., and Beyer, R. T. (1970). Self-demodulation of amplitude-modulated sound. J. Acoust. Soc. Am. 47, 147–152.
- Moffett, M. B., Westervelt, P. J., and Beyer, R. T. (1971). Self-demodulation of amplitude-modulated sound. J. Acoust. Soc. Am. 49, 1642–1648.
- Muir, T. G., and Willette, J. G. (1972). Parametric acoustic array. J. Acoust. Soc. Am. 52, 1481–1485.
- Naze Tjøtta, J., and Tjøtta, S. (1965). Nonlinear interaction of two sound beams. J. Acoust. Soc. Am. 38, 449–450.
- Naze Tjøtta, J., and Tjøtta, S. (1980). Nonlinear equations of acoustics. J. Acoust. Soc. Am. 68, 334–339.
- Naze Tjøtta, J., Tjøtta, S., and Vefring, E. H. (1990). Effects of focusing on the nonlinear interaction between two collinear finite amplitude sound beams. J. Acoust. Soc. Am. 87, 1017–1027.
- Novikov, B. K., Rudenko, O. V., and Timoshenko, V. I. (1987). Nonlinear Underwater Acoustics (ASA, New York).
- Shooter, J. A., Muir, T. G., and Blackstock, D. T. (1974). Acoustic saturation of spherical waves in water. J. Acoust. Soc. Am. 55, 54–62.
- TenCate, J. A. (1993). Nonlinear effects in the farfield of a directive sound beam. J. Acoust. Soc. Am. 93, 640–646.
- Truchard, J. J. (1975a). Parametric receiving array. J. Acoust. Soc. Am. 57, 1148–1152.
- Truchard, J. J. (1975b). Parametric receiving array. J. Acoust. Soc. Am. 58, 147–151.
- Westervelt, P. J. (1963). Parametric acoustic array. J. Acoust. Soc. Am. 35, 535–537.
- Zabolotskaya, E. A., and Khokhlov, R. V. (1969). Quasi-plane waves in the nonlinear acoustics of confined beams. Sov. Phys. Acoust. 15, 35–40.
- Zverev, V. A., and Kalachev, A. I. (1970). Modulation of sound by sound in a parametric array. Sov. Phys. Acoust. 16, 204–208.

#openaccess[本章根据知识共享署名 4.0 国际许可协议（http://creativecommons.org/licenses/by/4.0/）的条款开放获取。]
