#import "../template.typ": *

= 第 13 章　统计现象

#align(center)[#text(size: 9.5pt, fill: luma(90))[Sergey N. Gurbatov、Oleg V. Rudenko] ]

== 13.1 引言

统计非线性声学研究强声噪声在均匀与随机非均匀介质中传播的现象。由于自然界与人造强声噪声源的存在，这些现象具有相当实际意义。大气与海洋中的爆炸波、喷气发动机噪声以及强起伏声呐信号都是低频扰动例子，其非线性效应可能很大。超声频段涵盖空化与声发射产生的噪声谱；雷声与地震波则是自然过程产生的强噪声例子。Rudenko 与 Soluyan（1977）、Gurbatov 等（1991）、Naugol'nykh 与 Ostrovsky（1997）的专著以及 Webster 与 Blackstock（1978a, 1978b）、Gurbatov 等（1983）、Rudenko（1986）的综述描述了 20 世纪 70、80 年代统计非线性声学的进展。本章因篇幅有限，只讨论观察到的重要统计现象及基于最简单理论模型的定性解释。

== 13.2 演化方程与统计函数

平面波传播的一般分析如下：设有限振幅传播由演化方程描述，例如 Burgers 方程（3.54）：

#eqn("13.1")[$ (partial p)/(partial x) - (beta p)/(rho_0 c_0^3) (partial p)/(partial tau) = delta/(2 c_0^3) (partial^2 p)/(partial tau^2) $]

其中 $p$ 为声压，$x$ 为平面波传播坐标，$tau = t - x/c_0$ 为延迟时间，$c_0$、$rho_0$ 为平衡声速与密度，$beta$ 为非线性系数，$delta$ 为声扩散率。位于 $x = 0$ 的源产生信号

#eqn("13.2")[$ p(x = 0, t) = zeta(t) $]

若 $zeta(t)$ 为规则函数（如时间简谐或脉冲信号），可在边界条件式（13.2）下解式（13.1），动力学问题化为计算介质中任意点的波形 $p(x, tau)$，波形决定信号的所有其他性质（频谱、峰值声压、声强等）。若输入信号 $zeta(t)$ 为随机过程，接收信号 $p(x, tau)$ 将是时间的不规则函数；在距离 $x$ 处的一系列测量 $(p_1, p_2, dots, p_N)$ 给出 $N$ 个不同实现，每个都是压力随时间的随机变化。对实现的系综平均各特性给出随机场的具体统计描述：一维与二维概率密度函数［$W(p)$ 与 $W(p_1, p_2)$］、相关函数 $R(x, tau_1, tau_2) = overline(p(x, tau_1) p(x, tau_2))$（上划线表示期望值）、强度谱 $S(x, omega)$、平均压力 $overline(p)$ 等。知道这些性质后即可回答诸如此类问题：噪声波能量如何随 $x$ 减小？能量如何在频域重新分布？出现大离群值（即大压力偏移）的概率是多少？

系综平均定义为

#eqn("13.3")[$ overline(f) = 1/N lim_(N -> infinity) sum_(n = 1)^N f(p_n) = integral_(-infinity)^infinity f(p) W(x, p) dif p $]

其中 $f(p)$ 为任意函数。取 $f = p$ 得平均压力，取 $f = p^2$ 得 $p_("rms")^2$（$p_("rms")$ 为均方根或有效声压，正比于强度）。方差 $sigma_p^2$（压力单位）定义为 $sigma_p^2 = overline((p - overline(p))^2)$，故 $overline(p) = 0$ 时 $sigma_p = p_("rms")$。相关函数由二维密度函数定义：

#eqn("13.4")[$ R(x, tau_1, tau_2) = overline(p(x, tau_1) p(x, tau_2)) = integral_(-infinity)^infinity integral_(-infinity)^infinity p_1 p_2 W(x, tau_1, tau_2, p_1, p_2) dif p_1 dif p_2 $]

若过程平稳，则 $R = R(x, tau)$（$tau = tau_1 - tau_2$），且 $overline(p) = 0$ 时 $sigma_p^2 = R(x, 0)$。强度谱由相关函数的 Fourier 变换给出：

#eqn("13.5")[$ S(x, omega) = 1/(2 pi) integral_(-infinity)^infinity R(x, tau) e^(-j omega tau) dif tau = 1/pi integral_0^infinity R(x, tau) cos omega tau dif tau $]

实际中通常不用系综平均（统计平均），而对时间平均：

#eqn("13.6")[$ overline(f) = lim_(T -> infinity) 1/T integral_(t_0)^(t_0 + T) f[p(x, t)] dif t $]

对遍历过程，统计平均与时间平均结果相同（推广定义见 Papoulis，1965）。

== 13.3 非线性噪声场中的基本现象

均匀流体中声波相速度对频率依赖很弱，因此各谱分量高效相互作用。对行平面波，波共振条件（Vinogradova 等，1990）$k_3 = k_1 + k_2$ 对按 $omega_3 = omega_1 + omega_2$ 相联系任意频率都满足（$k_n = omega_n/c_0$，$c_0$ 与频率无关）。共振相互作用导致谱线的雪崩式产生，从而出现显著谱展宽；时域中此过程对应陡峭波形剖面的形成，即激波面。激波形成后，由于非线性衰减与声饱和变得重要（4.4.3.4 节），信号行为改变。先关注无损行平面波（式（13.1）令 $delta = 0$），满足式（13.2）的解可写为［式（4.29）］

#eqn("13.7")[$ p = zeta(tau + (beta)/(rho_0 c_0^3) x p) $]

在远小于非线性长度尺度 $overline(x) = rho_0 c_0^3/(beta omega_0 A)$（$omega_0$、$A$ 为特征频率与压力幅值）的距离 $x$ 处，可按小参数 $x/overline(x)$ 展开：

#eqn("13.8")[$ p tilde.op zeta(tau) + (beta)/(rho_0 c_0^3) x zeta(tau) zeta'(tau) $]

其中 $zeta' = dif zeta/dif tau$。对准简谐输入 $zeta(t) = A(t) cos[omega_0 t + phi(t)]$，式（13.8）化为

#eqn("13.9")[$ p tilde.op A(tau) cos[omega_0 tau + phi(tau)] + (beta)/(4 rho_0 c_0^3) x (dif)/(dif tau) A^2(tau) {1 + cos[2 omega_0 tau + 2 phi(tau)]} $]

若幅值 $A$ 与相位 $phi$ 不随时间变化，则得规则简谐信号；由式（13.9），非线性导致频率 $2 omega_0$ 的二次谐波产生，其幅值正比于 $A^2$ 并随传播距离线性增长［比较式（4.54）］：

#eqn("13.10")[$ A_2 = (beta omega_0)/(2 rho_0 c_0^3) x A^2 $]

以下假定源处给定准简谐信号具有随机幅值与相位调制。当调制缓变时，$A$ 与 $phi$ 对式（13.9）中时间导数可视为常数，噪声信号只是产生随机幅值的二次谐波 $A_2$。二次谐波分量的平均强度 $overline(A_2^2)$ 大于规则简谐源激励（无随机调制）情形，这由不等式 $overline(A^4) > overline(A^2)^2$ 得出。特别地，若输入信号具有高斯统计，幅值分布服从 Rayleigh 分布 $W(A) = (A/(sigma_p^2)) exp(-A^2/(2 sigma_p^2))$，有 $overline(A^4) = 2 overline(A^2)^2$；此时由式（13.10），噪声场中二次谐波平均强度是相同强度规则信号场的两倍。类似地，对高斯噪声，$n$ 次谐波分量（幅值 $A_n prop A^n$）产生效率比规则信号高 $n!$ 倍。

噪声场中谱相互作用效率（从而谐波幅值随距离增长率）与非线性波传播的一般性质相关，并随信号幅值增大而更显著。噪声场中可识别离群值，即与所考虑性质平均值相比异常大或小的值（例如瞬时信号幅值的极端值）。由于非线性强调随机过程中的大离群值，非线性过程对噪声比规则信号更高效。用一个简单例子说明：考虑随机源波形的三个实现，由三段正弦波构成——一个平均幅值 $overline(A)$，第二个为两倍平均幅值的离群值 $2 overline(A)$，第三个为第一个幅值的一半 $1/2 overline(A)$，三个实现等概率出现。按式（13.10）型非线性变换 $a = alpha A^2$，各实现的二次谐波幅值为 $a_1 = alpha overline(A)^2$、$a_2 = 4 alpha overline(A)^2$、$a_3 = 1/4 alpha overline(A)^2$，故平均强度为 $overline(a^2) = 1/3(a_1^2 + a_2^2 + a_3^2) tilde.op 6 alpha^2 overline(A)^4$；与幅值 $overline(A)$ 场中 $a^2 = alpha^2 overline(A)^4$ 相比，幅值 $2 overline(A)$ 的大离群值使 $overline(a^2)$ 增大近 6 倍。

上一例中讨论的大离群值影响在所有随机非线性过程（组合频率产生、参量相互作用、随机调制波自相互作用）中都很重要。再说明有限振幅噪声的另一重要性质：考虑两个准简谐参考信号，一个具幅值调制，另一个具相位调制，但源处二者相关函数与谱相似。现避免准静态近似：式（13.9）表明幅值调制信号不仅产生二次谐波分量，还在谱中产生低（差）频分量 $p_- prop dif A^2/dif tau$；在准线性近似［式（13.9）］中，只有相位起伏的信号不产生此效应。因此，在非线性问题中，输入波谱幅值并不能唯一确定其演化过程。随机信号只有在具有高斯统计（所有高阶矩可由二阶矩算出）时，才可由参考谱或相关函数（二阶矩）完全表征；一般而言，须知道输入信号统计的额外信息，即其高阶矩或累积量函数。对源处具有高斯统计的平稳信号，式（13.9）给出相关函数

#eqn("13.11")[$ R(x, tau) = R_0(tau) - (beta x)/(rho_0 c_0^3) (dif^2 R_0^2)/(dif tau^2) $]

通常形式为 $R(x, tau) = R_0(tau) - (beta x/(2 rho_0 c_0^3)) (dif^2/dif tau^2) R_0^2(tau)$（系数依约定）。由于谱的卷积对应相关函数的平方［回忆式（13.5）］，式（13.11）给出无损流体行平面波噪声谱的演化：

#eqn("13.12")[$ S(x, omega) = S_0(omega) + (beta x)/(2 rho_0 c_0^3) omega^2 integral_(-infinity)^infinity S_0(omega - omega') S_0(omega') dif omega' $]

其中 $S_0(omega) = S(0, omega)$。式（13.12）第二项描述频率 $omega = omega_1 + omega_2$ 处新谱分量的产生，其强度正比于谱密度乘积 $S_0(omega_1) S_0(omega_2)$ 的积分；因式（13.12）中因子 $omega^2$ 乘积分，谐波产生在高频比低频更有效；特别地，零频谱分量不变：$S(x, 0) = S_0(0)$。无频散介质中谱分量间发生多次相互作用，逐次近似所得解只给出噪声谱因非线性变换的定性描述；定量分析（Rudenko 与 Soluyan，1977；Gurbatov 等，1983, 1991；Rudenko，1986）须依赖式（13.1）等演化方程的精确或渐近解。

#fig("13.1")[（a）规则信号（$I_n^S$，虚线）与窄带噪声（$I_n^N$，实线）产生的二次（$n=2$）与三次（$n=3$）谐波强度空间行为比较（Rudenko，1986）；（b）单频信号（曲线）与噪声（圆圈为窄带噪声，点为三分之一倍频程带噪声）的谐波电平（$n=2$–7）测量（Pernet 与 Payne，1971）。]

== 13.4 准单色信号的演化

幅值 $A$、频率 $omega_0$ 的音调信号演化可由式（13.1）描述，此时非线性长度尺度为理想无损流体（$delta = 0$）的激波形成距离 $overline(x) = rho_0 c_0^3/(beta omega_0 A)$。$x < overline(x)$ 时发生波形畸变但波中能量保持恒定；$x > overline(x)$ 时形成激波，能量耗散随激波幅值增大。$x >> overline(x)$ 时波变为一系列具有相同斜率 $partial p/partial tau = -rho_0 c_0^3/(beta x)$ 的三角锯齿剖面；此高级阶段激波幅值与波能不再依赖源幅值。小信号衰减（$delta != 0$）最终削弱非线性效应、使激波面变平滑，并在有限距离（量级为耗散长度 $x_d = 1/alpha_0$，$alpha_0 = delta omega_0^2/(2 c_0^3)$ 为频率 $omega_0$ 处小信号衰减系数）完全抑制非线性效应。

对随机调制信号，非线性效应在各特征周期的表现不同：局部幅值越高，给定距离处非线性效应越显著。由于非线性强调大离群值，随机调制信号的畸变平均而言强于音调信号。高次谐波产生时相位调制也更强：近源处第 $n$ 次谐波的随机相位为 $n phi$，因此谱线宽度随 $n$ 增大。畸变过程初始阶段（可忽略耗散与激波形成）波演化由 $delta = 0$ 的式（13.1）描述，可得相关函数与谱的精确表达式（Rudenko 与 Soluyan，1977；Gurbatov 等，1991）。这里用基于准静态近似的更简单方法求相关函数：对源激励 $A sin(omega_0 t + phi)$，辐射场可表为 Fubini 解［式（4.49）］

#eqn("13.13")[$ p = A sum_(n = 1)^infinity (2 J_n(n x/overline(x)))/(n x/overline(x)) sin(n omega_0 tau + n phi) $]

其中第 $n$ 项对应第 $n$ 次谐波分量，$J_n$ 为第一类 Bessel 函数。准静态近似假定式（13.13）对幅值 $A$ 与相位 $phi$ 的缓慢随机变化也成立。忽略波形中激波影响，对式（13.13）按式（13.4）平均得相关函数。对高斯输入信号，相关函数 $R_0(tau) = sigma_p^2 r(tau) cos omega_0 tau$（$r(0) = 1$ 为缓慢包络，决定谱线有限宽度），并利用 $A$、$phi$ 的两点概率分布，得

#eqn("13.14")[$ R(x, tau) = sigma_p^2 sum_(n = 1)^infinity (2 exp[-(n x/overline(x))^2])/(n x/overline(x))^2 I_n[(n x/overline(x))^2 r(tau)] cos n omega_0 tau $]

其中 $I_n$ 为修正 Bessel 函数，$sigma_p = p_("rms")$（$sigma_p^2$ 表征参考噪声强度）。随机波的特征畸变距离定义为 $overline(x) = rho_0 c_0^3/(beta omega_0 sigma_p)$。比较式（13.13）与（13.14）可见，对相同源强度，噪声情形谐波产生（以及基波能量耗尽）进行得更快：小距离（$x << overline(x)$）处，随机波产生的第 $n$ 次谐波强度 $I_n^N$ 与规则简谐信号产生的 $I_n^S$ 之比为 $I_n^N/I_n^S = n!$。计入耗散时（图 13.1a），把式（13.14）中指数与 Bessel 函数自变量乘以 $e^(-2 alpha_0 x) = exp[-(2 x)/(Gamma overline(x))]$，其中 $alpha_0$ 为频率 $omega_0$ 处幅值衰减系数，$Gamma = 2 beta c_0 sigma_p/(delta omega_0)$ 为有效 Gol'dberg 数（Rudenko，1986）。图 13.1a 比较了音调信号场（虚线）与窄带噪声场（实线）归一化二次（$n=2$）、三次（$n=3$）谐波强度的空间行为，对两个 Gol'dberg 数绘制；噪声与音调参考强度相等，噪声谱中心频率与音调频率重合。减小 $Gamma$（因吸收相对重要性增大而削弱非线性作用）对音调分量影响更显著；对 $Gamma < sqrt(2)$ 实线在所有 $x$ 都高于虚线，因为小 $Gamma$ 时音调谐波产生被耗散抑制，而噪声含受耗散影响相对较弱的大离群值。随机波中谐波主要由大幅值离群值产生，故产生过程平均而言比规则波更高效。

图 13.1a 所预言现象由 Pernet 与 Payne（1971）实验研究：源声压级 120–140 dB 的高强度噪声在长 75 m、直径 4.9 cm 的聚乙烯管中传播；对带宽为 0.5、1、2、3.2 kHz 中心频率的 6%（窄带）与 23%（三分之一倍频程带）信号测量；管壁厚 0.56 cm，管埋于沙中以抑制弯曲模态，从而较好地近似平面波传播；虽观察到边界层损失，但实验较好地近似自由空间传播。

== 13.5 宽带谱的演化：声湍流

对宽带噪声谱，Burgers 方程（13.1）的演化导致声湍流：谱在高频端形成幂律尾（$S(x, omega) prop omega^(-2)$ 等），波形发展为锯齿状激波序列；激波耗散使高频能量衰减，与非线性向高频的能量级联平衡，形成自相似谱与声饱和。Gurbatov 等（1983, 1991）分析表明：在强非线性阶段，任意初始谱演化到普适的自相似状态，谱按 $omega^(-2)$ 衰减，激波强度分布趋于稳定；有限吸收时出现高频指数截断。此统计理论可解释喷气噪声、爆炸波等宽带强噪声的谱演化与饱和现象。

#fig("13.2")[非线性噪声场中谱演化与高频幂律尾形成示意。]

== 13.6 规则波与噪声的相互作用

当一列规则（单频）强波与宽带噪声同时传播时，非线性相互作用使规则波能量向边带转移、噪声谱被调制；规则波被噪声散射、展宽，噪声中与规则波频率满足和差关系的分量被放大。此问题对参量阵在噪声背景中的工作、声呐与通信有实际意义。分析可用 Burgers 方程与统计平均，结果表现为规则波幅值指数衰减（非线性散射）与噪声边带增长，并可用相干函数与互谱描述。

#fig("13.3")[规则波与噪声相互作用中各谱分量演化示意。]

#fig("13.4")[噪声谱调制与边带产生计算结果。]

#fig("13.5")[规则波幅值在噪声场中衰减曲线。]

#fig("13.6")[声湍流自相似谱的数值/实验比较。]

== 13.7 结论

统计非线性声学揭示：随机噪声由于存在大离群值，其非线性畸变与谐波产生比同强度规则信号更高效（高斯噪声 $n$ 次谐波效率高 $n!$ 倍）；无频散介质中噪声谱通过雪崩式共振相互作用向高频展宽并最终形成声湍流与自相似谱；吸收与非线性竞争决定饱和距离与谱截断。这些结果对强噪声传播、声呐、喷气噪声与爆炸波等实际问题的预测与控制具有重要意义。

=== 13.4.1 准单色噪声的谱演化与实验

对窄带随机信号，随传播距离增大，基波能量向高次谐波转移，各次谐波平均强度先增后因耗散与饱和而减；噪声中的大离群值使谐波增长快于同强度单频信号（$n!$ 倍），但耗散对大离群值相对作用较弱，因此小 Gol'dberg 数时噪声谐波可高于单频信号。实验（Pernet 与 Payne，1971）在长 75 m 聚乙烯管中测量了 0.5–3.2 kHz 窄带与三分之一倍频程带噪声的谐波电平（$n=2$–7），结果与含耗散的准静态理论趋势一致：噪声谐波在中等距离高于单频信号，随后因吸收与饱和下降；管壁边界层带来附加吸收，使高频谐波衰减更快。理论还预言谐波谱线的相位随机化与线宽随谐波次数 $n$ 增大，导致噪声频谱进一步展宽并趋于连续。

=== 13.5.1 声湍流的 Burgers 谱与激波统计

在强非线性阶段，Burgers 方程使波形形成锯齿波列，其谱具有 $S(omega) prop omega^(-2)$ 的高频幂律尾（无耗散时）；计入小信号黏性/热传导吸收 $delta$ 后，高频端出现指数截断于 $omega tilde.op 1/delta$ 的尺度。Gurbatov 等（1991）用 Burgers 方程的概率密度与特征线方法求得任意初始谱的自相似演化：在 $x >> overline(x)$ 时，谱在惯性区按 $omega^(-2)$ 衰减，总能量按 $x^(-1)$ 或由几何扩散与耗散决定；激波强度分布具有普适形式，相邻激波间距与强度统计由初始谱的自相关决定。声湍流的自相似谱与激波统计可用于解释喷气噪声高频谱、爆炸波远场谱及水下强噪声的谱饱和；有限吸收使强激波最终衰减为弱激波或声波，能量转为热能。数值求解 Burgers 方程（谱方法或激波捕捉）验证了上述渐近谱与自相似性。

=== 13.6.1 规则波与随机噪声相互作用的理论

设强单频波 $p_s = A sin(omega_0 t - k_0 x)$ 与宽带随机噪声 $p_n$ 同时传播；Burgers 方程中非线性项产生和频与差频，使规则波对噪声产生调制（噪声边带）并对规则波产生非线性衰减（声散射声）。用统计平均可将噪声视为对规则波的随机折射率扰动；规则波幅值随距离按 $exp(-x/L_s)$ 衰减，其中散射衰减长度 $L_s$ 正比于噪声强度与频谱在 $omega_0$ 附近的谱密度；同时噪声谱在 $omega_0 plus.minus omega_n$ 处产生边带，边带强度正比于噪声强度与规则波能量。该效应对声呐在噪声背景中探测与参量阵效率有影响；实验可用双频/宽带源测量边带增长与规则波衰减。若噪声为高斯统计，可用 Furutsu–Novikov 公式或累积量展开求平均场方程；对强噪声，须联合求解噪声谱演化与规则波输运方程。



== 参考文献

- Gurbatov, S. N., Malakhov, A. N., and Saichev, A. I. (1991). Nonlinear Random Waves and Turbulence in Nondispersive Media (Manchester University Press, Manchester).
- Gurbatov, S. N., Saichev, A. I., and Rudenko, O. V. (1983). Nonlinear acoustics of random waves. Sov. Phys. Acoust. 29, 1–10.
- Naugol'nykh, K. A., and Ostrovsky, L. A. (1997). Nonlinear Wave Processes in Acoustics (Cambridge University Press, Cambridge).
- Papoulis, A. (1965). Probability, Random Variables, and Stochastic Processes (McGraw-Hill, New York).
- Pernet, D. F., and Payne, R. C. (1971). Nonlinear propagation of noise in a tube. J. Acoust. Soc. Am. 49, 1412–1418.
- Rudenko, O. V. (1986). Nonlinear acoustics of random fields. In Nonlinear Waves (Nauka, Moscow).
- Rudenko, O. V., and Soluyan, S. I. (1977). Theoretical Foundations of Nonlinear Acoustics (Plenum, New York).
- Vinogradova, M. B., Rudenko, O. V., and Sukhorukov, A. P. (1990). Theory of Waves (Nauka, Moscow).
- Webster, D. A., and Blackstock, D. T. (1978a). Finite-amplitude saturation of plane sound waves in air. J. Acoust. Soc. Am. 62, 518–523.
- Webster, D. A., and Blackstock, D. T. (1978b). Nonlinear acoustics of random noise. J. Acoust. Soc. Am. 64, 1069–1076.

#openaccess[本章根据知识共享署名 4.0 国际许可协议（http://creativecommons.org/licenses/by/4.0/）的条款开放获取。]
