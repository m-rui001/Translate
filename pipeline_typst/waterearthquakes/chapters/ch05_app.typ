#import "../style.typ": *

#heading(level: 2, numbering: none)[附录：方程的推导]

#heading(level: 3, numbering: none)[附录 5.1　承压含水层的解]

我们使用复数以便于推导解。首先推导远离井处的响应 $h_infinity$，然后从井筒储存的角度考虑井对含水层响应的影响。设井引起的水位扰动表示为

#eqn[(A5.1)][$ h(r, t) = h(r, t) - h_infinity (t) $]

其中 $h_infinity (t)$ [m] 是远离井处的水头，它仅是时间的函数，可通过把式（5.12）中的 $h$ 替换为 $h_infinity$ 求得：

#eqn[(A5.2)][$ 0 = S (partial h_infinity)/(partial t) - S (B K_u)/(rho g) (partial epsilon)/(partial t) $]

由于 $h_infinity$ 与 $epsilon$ 以相同频率 $omega$ 周期性变化，我们有

#eqn[(A5.3)][$ h_(infinity,o) = (B K_u epsilon_o)/(rho g) $]

其中 $h_(infinity,o)$ 是 $h_infinity$ 的复振幅，$epsilon_o$ 是 $epsilon$ 的振幅。

把式（5.14）–（5.16）中的 $h$ 替换为 $h + h_infinity$ 并利用式（5.18），我们有

#eqn[(A5.4)][$ T ((partial^2 h)/(partial r^2) + 1/r (partial h)/(partial r)) = S (partial h)/(partial t) $]

由于方程（A5.4）的稳态周期解具有 $h = h_o(r) e^(i omega t)$ 的形式，它可化为常微分方程

#eqn[(A5.5)][$ (d^2 h_o)/(d r^2) + 1/r (d h_o)/(d r) = (i omega S)/T h_o $]

边界条件为

#eqn[(A5.6)][$ h_o(r -> infinity) = 0 $]
#eqn[(A5.7)][$ h_o(r = r_w) = h_(w,o) - h_(infinity,o) = h_(w,o) - (B K_u epsilon_o)/(rho g) $]
#eqn[(A5.8)][$ 2 pi r_w T ((d h_o)/(d r))_(r=r_w) = i omega pi r_c^2 h_(w,o) $]

方程（A5.5）的解为 $h_o = C_I I_0(beta r) + C_K K_0(beta r)$，其中 $I_0$ 和 $K_0$ 分别是零阶第一类和第二类修正贝塞尔函数，且

#eqn[(A5.9)][$ beta = ((i omega S)/T)^(1\/2) $]

由于 $I_0(r)$ 在 $r$ 很大时趋于无穷，边界条件（A5.6）要求 $C_I = 0$；因此 $h_o = C_K K_0(beta r)$。利用方程（A5.8）求解 $C_K$，并记得 $(d K_0(r))/(d r) = -K_1(r)$（其中 $K_1$ 是一阶第二类修正贝塞尔函数），我们有

#eqn[(A5.10)][$ C_K = - (i omega r_c^2 h_(w,o))/(2 T beta r_w K_1(beta r_w)) $]

因此，

#eqn[(A5.11)][$ h_o = - (i omega r_c^2 h_(w,o) K_0(beta r))/(2 T beta r_w K_1(beta r_w)) $]

把方程（A5.11）代入方程（A5.7），得到解

#eqn[(A5.12)][$ h_(w,o) = 1/xi (B K_u epsilon_o)/(rho g) $]

其中

#eqn[(A5.13)][$ xi = 1 + (r_c^2 i omega)/(2 T beta) (K_0(beta r_w))/(r_w K_1(beta r_w)) $]

#heading(level: 3, numbering: none)[附录 5.2　越流含水层的解]

把式（5.28）–（5.31）中的 $h$ 替换为 $h + h_infinity$ 并利用式（5.34），我们有

#eqn[(A5.14)][$ T ((partial^2 h)/(partial r^2) + 1/r (partial h)/(partial r)) - (K')/(b') h = S (partial h)/(partial t) $]

它可化为常微分方程

#eqn[(A5.15)][$ (d^2 h_o)/(d r^2) + 1/r (d h_o)/(d r) - (K')/(T b') h_o = (i omega S)/T h_o $]

边界条件为

#eqn[(A5.16)][$ h_o(r -> infinity) = 0 $]
#eqn[(A5.17)][$ h_o(r = r_w) = h_(w,o) - h_(infinity,o) = h_(w,o) - (i omega S)/(i omega S + K'\/b') (B K_u epsilon_o)/(rho g) $]
#eqn[(A5.18)][$ 2 pi r_w T ((d h_o)/(d r))_(r=r_w) = i omega pi r_c^2 h_(w,o) $]

方程（A5.15）的解为 $h_o = C_I I_0(beta' r) + C_K K_0(beta' r)$，其中

#eqn[(A5.19)][$ beta' = ((K'/(T b') + i omega S)/T)^(1\/2) $]

边界条件（A5.16）要求 $C_I = 0$，边界条件（A5.17）给出

#eqn[(A5.20)][$ C_K = - (i omega r_c^2 h_(w,o))/(2 T beta' r_w K_1(beta' r_w)) $]

以及

#eqn[(A5.21)][$ h_o = - (i omega r_c^2 h_(w,o) K_0(beta' r))/(2 T beta' r_w K_1(beta' r_w)) $]

把方程（A5.21）代入方程（A5.17），得到解

#eqn[(A5.22)][$ h_(w,o) = (B K_u epsilon_o)/(rho g) (i omega S)/((i omega S + K'\/b') xi') = 1/(xi') h'_(infinity,o) $]

其中

#eqn[(A5.23)][$ xi' = 1 + (r_c^2 i omega)/(2 T beta') (K_0(beta' r_w))/(r_w K_1(beta' r_w)) $]

#heading(level: 3, numbering: none)[附录 5.3　有限弱透水层的气压响应]

为了把 Carslaw 和 Jaeger（1959, 3.7）中已有的解应用于有限厚度弱透水层中地下水垂向流动的研究，需要把式（5.60）中的 $P$ 替换为

#eqn[(A5.24)][$ P^* equiv P - A gamma cos omega t $]

并把式（5.60）重新表示为

#eqn[(A5.25)][$ D' (partial^2 P^*)/(partial z^2) = (partial P^*)/(partial t) $]

沿用 Carslaw 和 Jaeger（1959）的做法，推导中省略时间因子 $exp(i omega t)$，最后再补上。我们把 Carslaw 和 Jaeger 中的 $A$、$B$、$C$、$D$ 替换为 $E$、$F$、$G$、$H$，以避免与前面定义的气压振荡振幅 $A$ 和扩散系数 $D$ 混淆。使用该解时，还需要用下标 $t$ 和 $b$ 表示每层的顶部与底部，并用撇号表示弱透水层压力，以区别于不带撇的含水层压力。由于 $P^*_t = P'^*_t = P^*_b$、$q^*_t = q'^*_t = q^*_b$，我们有

#eqn[(A5.26)][$ vec(P^*_t, q^*_t) = mat(E, F; G, H) vec(P^*_b, q^*_b) $]
#eqn[(A5.27)][$ vec(P'^*_t, q'^*_t) = mat(E', F'; G', H') vec(P'^*_b, q'^*_b) $]
#eqn[(A5.28)][$ vec(P^*_t, q^*_t) = mat(E E' + F G', E F' + F H'; G E' + H G', G F' + H H') vec(P'^*_b, q'^*_b) $]

其中

#eqn[(A5.29)][$ E = cosh((1 + i) sqrt(R)) $]
#eqn[(A5.30)][$ F = L/(K (1 + i) sqrt(R)) sinh((1 + i) sqrt(R)) $]
#eqn[(A5.31)][$ G = - (K (1 + i) sqrt(R))/L sinh((1 + i) sqrt(R)) $]
#eqn[(A5.32)][$ H = E $]
#eqn[(A5.33)][$ R = L^2 omega \/ (2D) $]

其中 $L$、$K$ 和 $D$ 分别是含水层的厚度、水力传导率与扩散系数。弱透水层的参数 $E'$、$F'$、$G'$、$H'$ 定义类似，只是把 $L$、$K$、$D$、$R$ 分别替换为 $L'$、$K'$、$D'$、$R'$。

假定含水层底部为无流动条件，因此

$ q_b = 0 = G P^*_t + H q^*_t + (G E' + H G') P'^*_t + (G F' + H H') q'^*_t, $

从而

#eqn[(A5.34)][$ q'^*_t = - (G E' + H G')/(G F' + H H') P'^*_t $]

由（A5.26）与（A5.34），我们有

#eqn[(A5.35)][$ P'^*_b = E' P'^*_t + F' q'^*_t = [E' - F' (G E' + H G')/(G F' + H H')] P'^*_t $]

借助（A5.24），在式（A5.34）中把 $P'^*_b$ 替换为 $P'_b - A gamma exp(i omega t)$、把 $P'^*_t$ 替换为 $P'_t - A gamma exp(i omega t)$，得到

#eqn[(A5.36)][$ P'_b - A gamma exp(i omega t) = [E' - F' (G E' + H G')/(G F' + H H')] [P'_t - A gamma exp(i omega t)] $]

由于 $P'_b = P$（含水层压力），且

#eqn[(A5.37)][$ P'_t = P_a = A (M + i N) exp(i omega t) $]

我们得到含水层中的压力

#eqn[(A5.38)][$ P = A [gamma + (M + i N - gamma) (E' - F' (G E' + H G')/(G F' + H H'))] exp(i omega t) $]

#heading(level: 3, numbering: none)[附录 5.4　裂隙对地下水响应的影响]

裂隙中地下水的潮汐与气压响应尚未得到足够重视。现有模型（Hanson and Owen 1982; Bower 1983）只考虑与井相交的单一高导水平面裂隙中地下水的潮汐响应。建立这些模型是为了由井中水位潮汐响应确定导水裂隙的方位。Hanson 和 Owen（1982）以及 Bower（1982）都建立了该问题的数学解。下面给出 Hanson 和 Owen（1983）的结果，Barbour 等（2019）对其作了总结。

考虑一个饱和平面裂隙，其法向记为 $hat(n) = (cos alpha_1, cos alpha_2, cos alpha_3)$，其中 $alpha_1$、$alpha_2$、$alpha_3$ 分别是 $hat(n)$ 与东、北、上方向之间的夹角。裂隙中压力对时变潮汐应变张量 $e(t)$ 的响应为

#eqn[(A5.39)][$ p(t) = -C hat(n) e(t) hat(n)^T $]

其中 $C$ 是比例常数，取决于裂隙、围岩与流体的柔度。对频率为 $omega_k$ 的潮汐应变分量的压力响应可在频域中表示为

#eqn[(A5.40)][$ tilde(p)(omega_k) exp(i omega t) = -C hat(n) tilde(e)(omega_k) hat(n)^T exp(i omega t) $]

把潮汐应变张量表示为其地理分量：

#eqn[(A5.41)][$ tilde(e)(omega_k) = mat(tilde(e)_(lambda lambda)(omega_k), frac(1,2) tilde(e)_(lambda theta)(omega_k), 0; frac(1,2) tilde(e)_(lambda theta)(omega_k), tilde(e)_(theta theta)(omega_k), 0; 0, 0, tilde(e)_(z z)(omega_k)) $]

其中 $lambda$ 是经度（向东为正），$theta$ 是纬度（向北为正），$z$ 是垂向。把式（A5.41）代入式（A5.40），可把裂隙中压力的潮汐响应与裂隙方位、柔度常数 $C$ 及潮汐应变联系起来：

#eqn[(A5.42)][$ tilde(p)(omega_k) &= C (1 - nu)/nu [tilde(e)_(lambda lambda)(omega_k) + tilde(e)_(theta theta)(omega_k)] \
  &quad - C (1 - nu) cos^2 alpha_1 [tilde(e)_(lambda lambda)(omega_k) + nu tilde(e)_(theta theta)(omega_k)] \
  &quad - C (1 - nu) cos^2 alpha_2 [tilde(e)_(theta theta)(omega_k) + nu tilde(e)_(lambda lambda)(omega_k)] \
  &quad - C tilde(e)_(lambda theta)(omega_k) cos alpha_1 cos alpha_2 $]

其中使用了以下关系来简化表达式：

$ cos^2 alpha_1 + cos^2 alpha_2 + cos^2 alpha_3 = 1, $

以及 $tilde(e)_(z z) = -nu (tilde(e)_(lambda lambda) + tilde(e)_(theta theta)) \/ (1 - nu)$，它们在地球表面附近成立。

忽略海洋潮汐的影响，$tilde(e)_(lambda lambda)(omega_k)$ 与 $tilde(e)_(theta theta)(omega_k)$ 与潮汐势同相，而 $tilde(e)_(lambda theta)(omega_k)$ 比潮汐势超前（日潮分量）或滞后（半日潮分量）90°。记潮汐势的相位为 $phi_k$，我们有

$ op("arg") tilde(e)_(lambda lambda)(omega_k) = op("arg") tilde(e)_(theta theta)(omega_k) = phi_k, quad phi_k - op("arg") tilde(e)_(lambda theta)(omega_k) = -+ pi\/2. $

方程（A5.42）变为

#eqn[(A5.43)][$ tilde(p)(omega_k) &= C (1 - nu)/nu [abs(tilde(e)_(lambda lambda)(omega_k)) + abs(tilde(e)_(theta theta)(omega_k))] exp(i phi_k) \
  &quad - C (1 - nu) [abs(tilde(e)_(lambda lambda)(omega_k)) + nu abs(tilde(e)_(theta theta)(omega_k))] exp(i phi_k) cos^2 alpha_1 \
  &quad - C (1 - nu) [abs(tilde(e)_(theta theta)(omega_k)) + nu abs(tilde(e)_(lambda lambda)(omega_k))] exp(i phi_k) cos^2 alpha_2 \
  &quad -+ i C abs(tilde(e)_(lambda theta)(omega_k)) exp(i phi_k) cos alpha_1 cos alpha_2 $]

其中负号用于日潮，正号用于半日潮。

式（A5.43）右边的头三项是实数，最后一项是虚数。若现在把测得的压力响应参照潮汐势，我们有

#eqn[(A5.44a)][$ op("Re")[tilde(p)(omega_k) exp(-i phi_k)] &= C (1 - nu)/nu [abs(tilde(e)_(lambda lambda)(omega_k)) + abs(tilde(e)_(theta theta)(omega_k))] \
  &quad - C (1 - nu) [abs(tilde(e)_(lambda lambda)(omega_k)) + nu abs(tilde(e)_(theta theta)(omega_k))] cos^2 alpha_1 \
  &quad - C (1 - nu) [abs(tilde(e)_(theta theta)(omega_k)) + nu abs(tilde(e)_(lambda lambda)(omega_k))] cos^2 alpha_2 $]
#eqn[(A5.44b)][$ op("Im")[tilde(p)(omega_k) exp(-i phi_k)] = -+ i C abs(tilde(e)_(lambda theta)(omega_k)) cos alpha_1 cos alpha_2 $]

Hanson 和 Owen（1982）由流体水位潮汐响应的三个参数推断裂隙方位：一个日潮与一个半日潮的相位，以及这两个分量振幅之比。通过使用 M2 与 O1 潮汐振幅之比，避免了对裂隙柔度的依赖。压力变化相对于潮汐势的相位由下式给出：

#eqn[(A5.45)][$ op("arg")[tilde(p)(omega_k) exp(-i phi_k)] &= tan^(-1) ( (-+ (1 - nu) [abs(tilde(e)_(lambda theta)(omega_k))\/abs(tilde(e)_(theta theta)(omega_k))] cos alpha_1 cos alpha_2) / ( \
  &quad [abs(tilde(e)_(lambda lambda))\/abs(tilde(e)_(theta theta))] + nu) \
  &quad - cos^2 alpha_1 [1 + nu (abs(tilde(e)_(lambda lambda))\/abs(tilde(e)_(theta theta)))] \
  &quad - cos^2 alpha_2 [nu + (abs(tilde(e)_(lambda lambda))\/abs(tilde(e)_(theta theta)))] ) $]

其中负号用于日潮，正号用于半日潮；而 M2 与 O1 潮汐的振幅比为

#eqn[(A5.46)][$ (abs(tilde(p)(omega_j)))/(abs(tilde(p)(omega_k))) = sqrt((op("Re") tilde(p)(omega_j))^2 + (op("Im") tilde(p)(omega_j))^2) / sqrt((op("Re") tilde(p)(omega_k))^2 + (op("Im") tilde(p)(omega_k))^2) $]

Hanson 和 Owen（1982）指出，根据式（A5.45），NW 走向的裂隙（$cos alpha_1 cos alpha_2 > 0$）与 NE 走向的裂隙（$cos alpha_1 cos alpha_2 < 0$）对给定潮汐相对于潮汐势表现出符号相反的相移。对给定裂隙，日潮与半日潮相对于潮汐势表现出符号相反的相移。

Barbour 等（2019）采用同样的方法表明，裂隙模型可能无法解释阿巴克尔含水层水位的潮汐响应，这一判断是根据美国地质调查局俄克拉何马深井记录的水位得出的。
