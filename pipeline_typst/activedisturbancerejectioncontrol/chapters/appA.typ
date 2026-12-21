#import "../template.typ": *
#import "../figures.typ": *
#import "refs_data.typ": *

#let atbl(headers, rows, width-col: none, size: 8.8pt) = {
  set text(size: size)
  set par(first-line-indent: 0pt, justify: true, leading: 0.7em)
  table(
    columns: if width-col == none { range(headers.len()).map(_ => 1fr) } else { width-col },
    stroke: 0.45pt + luma(185),
    inset: (x: 4pt, y: 3.5pt),
    align: (x, y) => if y == 0 { center + horizon } else { left + top },
    fill: (x, y) => if y == 0 { luma(236) } else { none },
    ..headers.map(h => text(weight: "bold", h)),
    ..rows.flatten(),
  )
}

#h1[附录 A　线性 ADRC 速查手册]
本章旨在作为线性 ADRC 的综合参考指南，重复并总结实现与整定本书介绍的所有 ADRC 变体所需的全部相关方程——无论状态空间还是传递函数形式、连续还是离散时间。对特别相关的一阶与二阶情形（ADRC 分别替代 PI 与 PID 控制器），所有所需系数以表格形式简洁给出。

#h2[A.1 连续时间 ADRC，状态空间形式]
线性 ADRC 的原型是其连续时间状态空间形式。如图 A.1.1 所示，控制器块有一个输出——控制信号 $u(t)$——以及三个输入：参考 $r(t)$、对象测量输出 $y(t)$ 与受限控制信号 $u_"lim"(t)$。这种形式允许对控制信号施加用户自定义限制（如幅值和/或速率约束），由图 A.1.1 中的占位符“限幅器”块表示。

连续时间状态空间 ADRC 的控制律为
#eqn("A.1.1", $ u(t) = 1/b_0 dot (k_1 dot r(t) - mat(bold(k)^T, 1) dot hat(bold(x))(t)) quad "其中" quad bold(k)^T = mat(k_1, dots, k_N) quad "且" quad hat(bold(x)) = mat(hat(x)_1, dots, hat(x)_(N+1))^T, $)
而观测器动态由下式描述：
#eqn("A.1.2", $ dot(hat(bold(x)))(t) = bold(A) dot hat(bold(x))(t) + bold(b) dot u_"lim"(t) + bold(l) dot (y(t) - bold(c)^T dot hat(bold(x))(t)) quad "其中" quad bold(l) = mat(l_1, dots, l_(N+1))^T. $)
再次注意控制器输出为 $u(t)$，而观测器接收 $u_"lim"(t)$，即任意用户自定义控制信号限制块的输出。由带宽参数化得到的控制器与观测器增益 $bold(k)^T$ 与 $bold(l)$ 见表 A.1.1；观测器矩阵 $bold(A)$ 与向量 $bold(b)$、$bold(c)^T$ 见表 A.1.2。

#fig("A.1.1", [连续时间状态空间 ADRC，带外部用户自定义控制信号限幅器], image("../figures/figA1.1.png", width: 82%))

#tab("A.1.1", [连续时间 ADRC 状态空间形式：由带宽参数化得到的控制器与观测器增益。整定参数为 $omega_"CL"$（期望闭环带宽）与 $k_"ESO"$（相对闭环动态的观测器带宽因子）], atbl(([阶次], [控制器增益], [观测器增益]), (
  ([一阶], [$k_1 = omega_"CL"$], [$l_1 = 2 k_"ESO" omega_"CL"$ #linebreak() $l_2 = k_"ESO"^2 omega_"CL"^2$]),
  ([二阶], [$k_1 = omega_"CL"^2$ #linebreak() $k_2 = 2 omega_"CL"$], [$l_1 = 3 k_"ESO" omega_"CL"$ #linebreak() $l_2 = 3 k_"ESO"^2 omega_"CL"^2$ #linebreak() $l_3 = k_"ESO"^3 omega_"CL"^3$]),
  ([$N$ 阶], [$k_i = (N!)/((N-i+1)! (i-1)!) dot omega_"CL"^(N-i+1)$ #linebreak() $forall i = 1, dots, N$], [$l_i = ((N+1)!)/((N-i+1)! i!) dot (k_"ESO" omega_"CL")^i$ #linebreak() $forall i = 1, dots, N+1$]),
), width-col: (auto, 1fr, 1fr)))

#tab("A.1.2", [连续时间 ADRC 状态空间形式：扩张状态观测器（ESO）的矩阵与向量 $bold(A)$、$bold(b)$、$bold(c)^T$], atbl(([阶次], [$bold(A)$], [$bold(b)$], [$bold(c)^T$]), (
  ([一阶], [$mat(0, 1; 0, 0)$], [$mat(b_0; 0)$], [$mat(1, 0)$]),
  ([二阶], [$mat(0, 1, 0; 0, 0, 1; 0, 0, 0)$], [$mat(0; b_0; 0)$], [$mat(1, 0, 0)$]),
  ([$N$ 阶], [$mat(0_(N times 1), bold(I)_(N times N); 0, 0_(1 times N))$], [$mat(0_((N-1) times 1); b_0; 0)$], [$mat(1, 0_(1 times N))$]),
), width-col: (auto, 1fr, 1fr, 1fr), size: 8.4pt))

#h2[A.2 连续时间 ADRC，传递函数形式]
连续时间 ADRC 的传递函数形式可用两个传递函数给出，如图 A.2.1 所示：反馈控制器 $C_"FB"(s)$（带超前/滞后环节的积分器）与不可实现的预滤波器 $C_"PF"^"NR"(s)$，得到如下控制律：
#eqn("A.2.1", $ u(s) = C_"FB"(s) dot (C_"PF"^"NR"(s) dot r(s) - y(s)). $)

#fig("A.2.1", [连续时间 ADRC 传递函数形式的控制回路，由反馈控制器 $C_"FB"(s)$ 与不可实现预滤波器 $C_"PF"^"NR"(s)$ 组成], image("../figures/figA2.1.png", width: 80%))

对一阶与二阶 ADRC，这些传递函数见表 A.2.1。相应系数在表 A.2.2 与 A.2.3 中同时以带宽参数化整定参数和控制器/观测器增益给出，便于从任意控制器/观测器整定的状态空间形式转换。

#tab("A.2.1", [一阶与二阶 ADRC 的连续时间传递函数形式。相应 $alpha$、$beta$、$gamma$ 系数与 $K_I$ 分别在表 A.2.2 与 A.2.3 中给出], atbl(([阶次], [反馈控制器], [参考信号预滤波器]), (
  ([一阶], [$C_"FB"(s) = K_I/s dot (1 + beta_1 s)/(1 + alpha_1 s)$], [$C_"PF"^"NR"(s) = (1 + gamma_1 s + gamma_2 s^2)/(1 + beta_1 s)$]),
  ([二阶], [$C_"FB"(s) = K_I/s dot (1 + beta_1 s + beta_2 s^2)/(1 + alpha_1 s + alpha_2 s^2)$], [$C_"PF"^"NR"(s) = (1 + gamma_1 s + gamma_2 s^2 + gamma_3 s^3)/(1 + beta_1 s + beta_2 s^2)$]),
), width-col: (auto, 1fr, 1fr)))

再次强调这种传递函数形式不可实现，因此主要用于理论分析；它不能在实践中实现，甚至仿真系统也可能拒绝处理 $C_"PF"^"NR"(s)$。可实现传递函数形式见 A.3 节。

#tab("A.2.2", [连续时间 ADRC：一阶情形的传递函数系数。带宽参数化整定参数为 $b_0$（对象模型增益参数）、$omega_"CL"$（期望闭环带宽）与 $k_"ESO"$（相对闭环的观测器带宽）。“一般项”指状态空间中已有控制器/观测器整定，见附录 A.1], atbl(([系数], [一般项], [带宽参数化]), (
  ([$K_I$], [$(1/b_0) dot (k_1 l_2)/(k_1 + l_1)$], [$(1/b_0) dot (k_"ESO"^2 omega_"CL"^2)/(1 + 2 k_"ESO")$]),
  ([$alpha_1$], [$1/(k_1 + l_1)$], [$1/(omega_"CL" dot (1 + 2 k_"ESO"))$]),
  ([$beta_1$], [$(l_1/l_2 + 1)/k_1$], [$(2 + k_"ESO")/(k_"ESO" omega_"CL")$]),
  ([$gamma_1$], [$l_1/l_2$], [$2/(k_"ESO" omega_"CL")$]),
  ([$gamma_2$], [$1/l_2$], [$1/(k_"ESO"^2 omega_"CL"^2)$]),
), width-col: (auto, 1fr, 1fr)))

#tab("A.2.3", [连续时间 ADRC：二阶情形的传递函数系数。整定参数定义同表 A.2.2], atbl(([系数], [一般项], [带宽参数化]), (
  ([$K_I$], [$(1/b_0) dot (k_1 l_3)/(k_1 + k_2 l_1 + l_2)$], [$(1/b_0) dot (k_"ESO"^3 omega_"CL"^3)/(1 + 6 k_"ESO" + 3 k_"ESO"^2)$]),
  ([$alpha_1$], [$(k_2 + l_1)/(k_1 + k_2 l_1 + l_2)$], [$(2 + 3 k_"ESO")/(omega_"CL" dot (1 + 6 k_"ESO" + 3 k_"ESO"^2))$]),
  ([$alpha_2$], [$1/(k_1 + k_2 l_1 + l_2)$], [$1/(omega_"CL"^2 dot (1 + 6 k_"ESO" + 3 k_"ESO"^2))$]),
  ([$beta_1$], [$l_2/l_3 + k_2/k_1$], [$(1/omega_"CL") dot (3/k_"ESO" + 2)$]),
  ([$beta_2$], [$l_1/l_3 + (k_2/k_1) dot (l_2/l_3) + 1/k_1$], [$(1/omega_"CL"^2) dot (3/k_"ESO"^2 + 6/k_"ESO" + 1)$]),
  ([$gamma_1$], [$l_2/l_3$], [$3/(k_"ESO" omega_"CL")$]),
  ([$gamma_2$], [$l_1/l_3$], [$3/(k_"ESO"^2 omega_"CL"^2)$]),
  ([$gamma_3$], [$1/l_3$], [$1/(k_"ESO"^3 omega_"CL"^3)$]),
), width-col: (auto, 1fr, 1fr), size: 8.5pt))

#h2[A.3 连续时间 ADRC，可实现传递函数形式]
连续时间 ADRC 的可实现传递函数形式可用三个传递函数，得到如下控制律，如图 A.3.1 所示：
#eqn("A.3.1", $ u(s) = C_"FB"(s) dot [C_"PF"(s) dot r(s) - y(s)] + C_"FF"(s) dot r(s). $)

#fig("A.3.1", [连续时间 ADRC 可实现传递函数形式，由反馈控制器 $C_"FB"(s)$、预滤波器 $C_"PF"(s)$ 与前馈 $C_"FF"(s)$ 组成], image("../figures/figA3.1.png", width: 82%))

与附录 A.2 的不可实现形式相比，增加了具有高通滤波器特性的新前馈块 $C_"FF"(s)$，使预滤波器 $C_"PF"(s)$ 可实现。对一阶与二阶 ADRC，这些传递函数见表 A.3.1。注意相应系数与不可实现形式相同，即表 A.2.2 与 A.2.3 的值同样适用。

#tab("A.3.1", [一阶与二阶 ADRC 的连续时间可实现传递函数形式。$alpha$、$beta$、$gamma$ 系数与 $K_I$ 分别在表 A.2.2 与 A.2.3 中给出], atbl(([阶次], [反馈控制器], [参考信号预滤波器], [参考信号前馈]), (
  ([一阶], [$C_"FB"(s) = K_I/s dot (1 + beta_1 s)/(1 + alpha_1 s)$], [$C_"PF"(s) = (1 + gamma_1 s)/(1 + beta_1 s)$], [$C_"FF"(s) = (K_I gamma_2 s)/(1 + alpha_1 s)$]),
  ([二阶], [$C_"FB"(s) = K_I/s dot (1 + beta_1 s + beta_2 s^2)/(1 + alpha_1 s + alpha_2 s^2)$], [$C_"PF"(s) = (1 + gamma_1 s + gamma_2 s^2)/(1 + beta_1 s + beta_2 s^2)$], [$C_"FF"(s) = (K_I gamma_3 s^2)/(1 + alpha_1 s + alpha_2 s^2)$]),
), width-col: (auto, 1fr, 1fr, 1fr), size: 8.3pt))

与连续时间状态空间形式相比，这种传递函数形式的缺点是：控制信号限幅及抗饱和不能像以前那样容易地并入，因为在推导反馈控制器传递函数的过程中，受限控制信号输出经观测器的内反馈路径被消去了。

#h2[A.4 连续时间基于误差的 ADRC]
#h3[A.4.1 状态空间形式]
基于误差 ADRC 的状态空间框图如图 A.4.1 所示。矩阵 $bold(A)$ 与向量 $bold(b)$、$bold(c)^T$ 以及控制器与观测器增益 $bold(k)^T$、$bold(l)$ 与附录 A.1 基于输出的变体相同，分别见表 A.1.1 与 A.1.2。控制律与观测器动态为：
#eqn("A.4.1", $ u(t) = 1/b_0 dot mat(bold(k)^T, 1) dot hat(bold(x))(t), $)
#eqn("A.4.2", $ dot(hat(bold(x)))(t) = bold(A) dot hat(bold(x))(t) - bold(b) dot u_"lim"(t) + bold(l) dot (e(t) - bold(c)^T dot hat(bold(x))(t)). $)

#fig("A.4.1", [连续时间基于误差 ADRC，带外部控制信号限幅], image("../figures/figA4.1.png", width: 76%))

#h3[A.4.2 传递函数形式]
（A.4.3）中基于误差 ADRC 的传递函数形式只包含反馈控制器，见图 A.4.2；它与附录 A.2 中基于输出 ADRC 的 $C_"FB"(s)$ 相同。对一阶与二阶情形，传递函数可相应取表 A.2.1，系数取表 A.2.2 与 A.2.3。因此，去掉预滤波器（以及可实现情形中的前馈）传递函数即可把基于输出 ADRC 转为基于误差 ADRC。
#eqn("A.4.3", $ u(s) = C_"FB"(s) dot e(s). $)

#fig("A.4.2", [连续时间基于误差 ADRC 传递函数形式], image("../figures/figA4.2.png", width: 66%))

#h2[A.5 离散时间 ADRC，状态空间形式]
离散时间状态空间 ADRC 如图 A.5.1 所示，由零阶保持离散化及优选采用的所谓当前观测器方法得到。控制律为
#eqn("A.5.1", $ u(k) = 1/b_0 dot (k_1 dot r(k) - mat(bold(k)^T, 1) dot hat(bold(x))(k)) quad "其中" quad bold(k)^T = mat(k_1, dots, k_N), $)
而观测器由可用缩写 $bold(A)_"ESO"$ 与 $bold(b)_"ESO"$ 紧凑表出的方程支配：
#eqn("A.5.2", $ hat(bold(x))(k) = bold(A)_"ESO" dot hat(bold(x))(k-1) + bold(b)_"ESO" dot u_"lim"(k-1) + bold(l) dot y(k) quad "其中" quad bold(l) = mat(l_1, dots, l_(N+1))^T. $)

#fig("A.5.1", [离散时间 ADRC 状态空间形式，带外部控制信号限幅器], fig-9-1())

由带宽参数化得到的控制器与观测器增益 $bold(k)^T$、$bold(l)$ 见表 A.5.1。用于实现观测器方程的矩阵 $bold(A)_"ESO"$ 与向量 $bold(b)_"ESO"$ 在表 A.5.2 中完整给出。

与附录 A.1 连续时间情形一样，应注意虽然 $u(k)$ 是控制律输出，但馈入观测器的是 $u_"lim"(k)$。$u_"lim"(k)$ 是任意用户自定义控制信号限制块的输出，在图 A.5.1 中记为“限幅器”。同时施加幅值与离散时间速率约束的一个可能例子见图 9.3。

ADRC 的一个重要优点是：把 $u_"lim"(k)$ 而非 $u(k)$ 用作观测器输入，是防止控制器可能饱和所需的唯一措施——当然，首先要有合适的限幅块。

#tab("A.5.1", [离散时间 ADRC 状态空间形式：由带宽参数化得到的控制器与观测器增益。整定参数为 $T_s$（采样时间）、$omega_"CL"$（期望闭环带宽）与 $k_"ESO"$（相对观测器带宽）。据此计算 $z$ 域极点位置 $z_"CL" = e^(-omega_"CL" T_s)$ 与 $z_"ESO" = e^(-k_"ESO" omega_"CL" T_s)$ 并代入给定方程。注意多数实践情形（采样频率足够高）下控制器增益与连续时间基本相同，见表 A.1.1。给定近似在 $omega_"CL" T_s "≪" 1$ 时有效], atbl(([阶次], [控制器增益], [观测器增益]), (
  ([一阶], [$k_1 = (1 - z_"CL")/T_s approx omega_"CL"$], [$l_1 = 1 - z_"ESO"^2$ #linebreak() $l_2 = 1/T_s dot (1 - z_"ESO")^2$]),
  ([二阶], [$k_1 = (1 - z_"CL")^2/T_s^2 approx omega_"CL"^2$ #linebreak() $k_2 = (4 - (1 + z_"CL")^2)/(2 T_s) approx 2 omega_"CL"$], [$l_1 = 1 - z_"ESO"^3$ #linebreak() $l_2 = 3/(2 T_s) dot (1 - z_"ESO")^2 dot (1 + z_"ESO")$ #linebreak() $l_3 = 1/T_s^2 dot (1 - z_"ESO")^3$]),
  ([$N$ 阶 $dagger$], [极点配置，即解 #linebreak() $det(z bold(I) - bold(A)_("VP",d) - bold(b)_("VP",d) bold(k)^T) = (z - z_"CL")^N$], [极点配置，即解 #linebreak() $det(z bold(I) - bold(A)_"ESO") = (z - z_"ESO")^(N+1)$]),
), width-col: (auto, 1fr, 1fr), size: 8.3pt))
其中 $dagger$ 的矩阵 $bold(A)_"ESO"$ 定义见表 A.5.2，$bold(A)_("VP",d)$ 与 $bold(b)_("VP",d)$ 见（8.12）。

#tab("A.5.2", [离散时间 ADRC 状态空间形式：基于零阶保持离散化（ZOH，采样时间 $T_s$）与当前观测器方法的 ESO 矩阵 $bold(A)_"ESO"$ 与向量 $bold(b)_"ESO"$。$bold(A)_"ESO"$、$bold(b)_"ESO"$ 是为紧凑实现 $hat(bold(x))(k) = bold(A)_"ESO" dot hat(bold(x))(k-1) + bold(b)_"ESO" dot u_"lim"(k-1) + bold(l) dot y(k)$ 而引入的缩写。注意由于观测器内反馈回路，$bold(A)_"ESO"$ 也依赖观测器增益 $bold(l)$，更新 $bold(l)$ 时须记住这一点], atbl(([阶次], [$bold(A)_"ESO"$], [$bold(b)_"ESO"$]), (
  ([一阶], [$mat(1 - l_1 T_s, -l_1 T_s; -l_2, 1 - l_2 T_s)$], [$mat(b_0 T_s - l_1 b_0 T_s; -l_2 b_0 T_s)$]),
  ([二阶], [$mat(1 - l_1 T_s, -l_1 T_s, 1/2 T_s^2 - 1/2 l_1 T_s^2; -l_2, 1 - l_2 T_s, T_s - 1/2 l_2 T_s^2; -l_3, -l_3 T_s, 1 - 1/2 l_3 T_s^2)$], [$mat(1/2 b_0 T_s^2 - 1/2 l_1 b_0 T_s^2; b_0 T_s - 1/2 l_2 b_0 T_s^2; -1/2 l_3 b_0 T_s^2)$]),
  ([$N$ 阶 $dagger$], [$bold(A)_d - bold(l) dot bold(c)_d^T dot bold(A)_d$], [$bold(b)_d - bold(l) dot bold(c)_d^T dot bold(b)_d$ #linebreak() 其中 $bold(A)_d = bold(I) + sum_(i=1)^infinity (bold(A)^i T_s^i)/(i!)$，$bold(b)_d = (sum_(i=1)^infinity (bold(A)^(i-1) T_s^i)/(i!)) dot bold(b)$，$bold(c)_d^T = bold(c)^T$]),
), width-col: (auto, 1fr, 1fr), size: 8.2pt))
其中 $dagger$ 的连续时间矩阵与向量 $bold(A)$、$bold(b)$、$bold(c)^T$ 定义见表 A.1.2。

#h2[A.6 离散时间 ADRC，传递函数形式]
与连续时间情形不同，离散时间 ADRC 的传递函数形式不存在可实现性问题。使用两个传递函数——反馈控制器 $C_"FB"(z)$ 与预滤波器 $C_"PF"(z)$——的变体如图 A.6.1 所示，控制律为：
#eqn("A.6.1", $ u(z) = C_"FB"(z) dot [C_"PF"(z) dot r(z) - y(z)]. $)

#fig("A.6.1", [离散时间 ADRC 传递函数形式，由反馈控制器 $C_"FB"(z)$ 与预滤波器 $C_"PF"(z)$ 组成], fig-8-7())

传递函数 $C_"FB"(z)$ 与 $C_"PF"(z)$ 见表 A.6.1，一阶与二阶情形的相应系数分别在表 A.6.2 与 A.6.3 中给出。

#tab("A.6.1", [图 A.6.1 中离散时间 ADRC 形式的传递函数。系数 $alpha$、$beta$、$gamma$ 在一阶与二阶情形分别见表 A.6.2 与 A.6.3], atbl(([阶次], [反馈控制器], [参考信号预滤波器]), (
  ([一阶], [$C_"FB"(z) = (beta_0 + beta_1 z^(-1))/(1 + alpha_1 z^(-1)) dot 1/(1 - z^(-1))$], [$C_"PF"(z) = (gamma_0/beta_0 + gamma_1/beta_0 z^(-1) + gamma_2/beta_0 z^(-2))/(1 + beta_1/beta_0 z^(-1))$]),
  ([二阶], [$C_"FB"(z) = (beta_0 + beta_1 z^(-1) + beta_2 z^(-2))/(1 + alpha_1 z^(-1) + alpha_2 z^(-2)) dot 1/(1 - z^(-1))$], [$C_"PF"(z) = (gamma_0/beta_0 + gamma_1/beta_0 z^(-1) + gamma_2/beta_0 z^(-2) + gamma_3/beta_0 z^(-3))/(1 + beta_1/beta_0 z^(-1) + beta_2/beta_0 z^(-2))$]),
  ([$N$ 阶], [$C_"FB"(z) = (sum_(i=0)^N beta_i z^(-i))/(1 + sum_(i=1)^N alpha_i z^(-i)) dot 1/(1 - z^(-1))$], [$C_"PF"(z) = 1/beta_0 dot (sum_(i=0)^(N+1) gamma_i z^(-i))/(1 + 1/beta_0 sum_(i=1)^N beta_i z^(-i))$]),
), width-col: (auto, 1fr, 1fr), size: 8.1pt))

由表 A.6.1 立即可见，反馈控制器 $C_"FB"(z)$ 包含一个离散时间积分器极点，它被提取为因子形式，原因有几点：
• 与连续时间形式的结构相似性更明显，因为表 A.2.1 与 A.3.1 中积分器也被提取；
• 与把积分器极点并入分母多项式的形式相比，这种形式少需要一个系数，从而在运行时节省一次乘法；
• 实现积分器极点时可用饱和积分器，从而至少并入基本形式的抗饱和机制。

#tab("A.6.2", [离散时间 ADRC：一阶情形的传递函数系数。“一般项”指已有离散时间状态空间控制器/观测器整定，见附录 A.5。带宽参数化使用 $z_"CL" = e^(-omega_"CL" T_s)$（闭环）与 $z_"ESO" = e^(-k_"ESO" omega_"CL" T_s)$（观测器）处的离散时间极点配置，基于整定参数 $omega_"CL"$（期望闭环带宽）与 $k_"ESO"$（相对观测器带宽）。公共参数为 $T_s$（离散实现采样时间）与 $b_0$（对象模型增益参数）], atbl(([系数], [一般项], [带宽参数化]), (
  ([$alpha_1$], [$(T_s k_1 - 1) dot (1 - l_1)$], [$-z_"CL" z_"ESO"^2$]),
  ([$beta_0$], [$(1/b_0) dot (k_1 l_1 + l_2)$], [$(1/(b_0 T_s)) dot (z_"CL" z_"ESO"^2 - 2 z_"ESO" - z_"CL" + 2)$]),
  ([$beta_1$], [$(1/b_0) dot (T_s k_1 l_2 - k_1 l_1 - l_2)$], [$(1/(b_0 T_s)) dot (2 z_"CL" z_"ESO" - 2 z_"CL" z_"ESO"^2 + z_"ESO"^2 - 1)$]),
  ([$gamma_0$], [$k_1/b_0$], [$(1 - z_"CL")/(b_0 T_s)$]),
  ([$gamma_1$], [$(k_1/b_0) dot (T_s l_2 + l_1 - 2)$], [$-2 z_"ESO" dot (1 - z_"CL")/(b_0 T_s)$]),
  ([$gamma_2$], [$(k_1/b_0) dot (1 - l_1)$], [$z_"ESO"^2 dot (1 - z_"CL")/(b_0 T_s)$]),
), width-col: (auto, 1fr, 1fr), size: 8.3pt))

这种带预滤波器与反馈控制器的结构在控制工程中很常见，可更好地把 ADRC 与其他离散时间控制器比较，甚至可用对应这些传递函数的现有软件块实现 ADRC，且所需乘法比状态空间实现少。但须注意，其抗饱和行为与更强大的状态空间形式不同——后者把 $u_"lim"(k)$ 馈入观测器，而推导传递函数时该反馈路径被消去。不过，存在既保持离散时间状态空间版本精确抗饱和行为、又比这两个传递函数计算占用更低的变体，见附录 A.7。

#tab("A.6.3", [离散时间 ADRC：二阶情形的传递函数系数。“一般项”指已有离散时间状态空间控制器/观测器整定，见附录 A.5。带宽参数化使用 $z_"CL" = e^(-omega_"CL" T_s)$ 与 $z_"ESO" = e^(-k_"ESO" omega_"CL" T_s)$ 处的离散时间极点配置，整定参数与公共参数同表 A.6.2], atbl(([系数], [一般项], [带宽参数化]), (
  ([$alpha_1$], [$(T_s^2)/2 dot (k_1 - k_1 l_1 - k_2 l_2) + T_s k_2 + T_s l_2 + l_1 - 2$], [$-1/8 (1 + z_"CL")^2 (1 + z_"ESO")^3 + z_"CL"^2 z_"ESO"^3 + 1$]),
  ([$alpha_2$], [$(T_s^2 k_1/2 - T_s k_2 + 1) dot (1 - l_1)$], [$z_"CL"^2 z_"ESO"^3$]),
  ([$beta_0$], [$(1/b_0) dot [k_1 l_1 + k_2 l_2 + l_3]$], [$(1/(b_0 T_s^2)) dot [(1/4 (1 + z_"CL")^2 (1 + z_"ESO")^3 - 2)(z_"CL"^2 z_"ESO"^3 + 2 z_"CL" + 3 z_"ESO" - 2)]$]),
  ([$beta_1$], [$(1/b_0) dot [T_s^2 k_1 l_3/2 + T_s k_1 l_2 + T_s k_2 l_3 - 2(k_1 l_1 + k_2 l_2 + l_3)]$], [$(1/(b_0 T_s^2)) dot [(-(1 + z_"CL")^2 (1 + z_"ESO")^3 + 2(1 + z_"CL")^2 + 6)(z_"CL"^2 z_"ESO"^3 + 2 z_"CL" z_"ESO" + z_"ESO"^2 + z_"ESO" - 1)]$]),
  ([$beta_2$], [$(1/b_0) dot [T_s^2 k_1 l_3/2 - T_s k_1 l_2 - T_s k_2 l_3 + (k_1 l_1 + k_2 l_2 + l_3)]$], [$(1/(b_0 T_s^2)) dot [(-1/4 (1 + z_"CL")^2 (1 + z_"ESO")^3 + 2)(-2 z_"CL"^2 z_"ESO"^3 + 3 z_"CL"^2 z_"ESO"^2 + 2 z_"CL" z_"ESO"^3 + 1)]$]),
  ([$gamma_0$], [$k_1/b_0$], [$(1 - z_"CL")^2/(b_0 T_s^2)$]),
  ([$gamma_1$], [$(k_1/b_0) dot (T_s^2 l_3/2 + T_s l_2 + l_1 - 3)$], [$-3 z_"ESO" (1 - z_"CL")^2/(b_0 T_s^2)$]),
  ([$gamma_2$], [$(k_1/b_0) dot (T_s^2 l_3/2 - T_s l_2 - 2 l_1 + 3)$], [$3 z_"ESO"^2 (1 - z_"CL")^2/(b_0 T_s^2)$]),
  ([$gamma_3$], [$(k_1/b_0) dot (l_1 - 1)$], [$-z_"ESO"^3 (1 - z_"CL")^2/(b_0 T_s^2)$]),
), width-col: (auto, 1fr, 1.35fr), size: 7.6pt))

#h2[A.7 离散时间 ADRC，双反馈传递函数形式]
把状态空间版本的精确行为与传递函数较低计算占用相结合的离散时间传递函数形式如图 A.7.1 所示。它由置于反馈路径中的两个传递函数及作用于 $r(k)$ 的单个增益因子组成，得到控制律：
#eqn("A.7.1", $ u(z) = k_1/b_0 dot r(z) - C_("FB" y)(z) dot y(z) + C_("FB" u)(z) dot u_"lim"(z). $)

#fig("A.7.1", [离散时间 ADRC 双反馈传递函数形式], fig-8-8())

与附录 A.6 传递函数方法不同，这里保留受限控制信号 $u_"lim"(k)$ 的显式反馈，允许用户像附录 A.5 状态空间情形那样自由选择控制信号限制块。

传递函数 $C_("FB" y)(z)$ 与 $C_("FB" u)(z)$ 见表 A.7.1，一阶与二阶情形所需系数见表 A.7.2 与 A.7.3。利用叠加与转置直接 II 型，可把计算占用降到最小，详见图 A.7.2。

#tab("A.7.1", [双反馈离散时间 ADRC 形式的传递函数。系数 $alpha$、$beta$、$gamma$ 在一阶与二阶情形分别见表 A.7.2 与 A.7.3], atbl(([阶次], [对象输出反馈], [控制信号反馈]), (
  ([一阶], [$C_("FB" y)(z) = (beta_0 + beta_1 z^(-1))/(1 + alpha_1 z^(-1) + alpha_2 z^(-2))$], [$C_("FB" u)(z) = z^(-1) dot (gamma_0 + gamma_1 z^(-1))/(1 + alpha_1 z^(-1) + alpha_2 z^(-2))$]),
  ([二阶], [$C_("FB" y)(z) = (beta_0 + beta_1 z^(-1) + beta_2 z^(-2))/(1 + alpha_1 z^(-1) + alpha_2 z^(-2) + alpha_3 z^(-3))$], [$C_("FB" u)(z) = z^(-1) dot (gamma_0 + gamma_1 z^(-1) + gamma_2 z^(-2))/(1 + alpha_1 z^(-1) + alpha_2 z^(-2) + alpha_3 z^(-3))$]),
  ([$N$ 阶 $dagger$], [$C_("FB" y)(z) = 1/b_0 dot mat(bold(k)^T, 1) dot (bold(I) - z^(-1) bold(A)_"ESO")^(-1) dot bold(l)$], [$C_("FB" u)(z) = (-z^(-1))/b_0 dot mat(bold(k)^T, 1) dot (bold(I) - z^(-1) bold(A)_"ESO")^(-1) dot bold(b)_"ESO"$]),
), width-col: (auto, 1fr, 1fr), size: 8.2pt))
其中 $dagger$ 的矩阵 $bold(A)_"ESO"$ 与向量 $bold(b)_"ESO"$、$bold(k)^T$、$bold(l)$ 见表 A.5.1 与 A.5.2。

#fig("A.7.2", [基于图 A.7.1 双反馈传递函数形式的一阶与二阶离散时间 ADRC 最小占用形式。由表 A.7.1 可见 $C_("FB" y)(z)$ 与 $C_("FB" u)(z)$ 共享相同分母。因此这里所示的转置直接 II 型实现利用叠加，使乘法与存储变量数最少。系数见表 A.7.2 与 A.7.3], image("../figures/fig8.9.png", width: 92%))

#tab("A.7.2", [离散时间 ADRC 双反馈传递函数形式：一阶情形的系数。“一般项”指已有离散时间状态空间控制器/观测器整定，见附录 A.5。带宽参数化使用 $z_"CL" = e^(-omega_"CL" T_s)$（闭环）与 $z_"ESO" = e^(-k_"ESO" omega_"CL" T_s)$（观测器）处的离散时间极点配置，基于整定参数 $omega_"CL"$ 与 $k_"ESO"$。公共参数为 $T_s$ 与 $b_0$], atbl(([系数], [一般项], [带宽参数化]), (
  ([$alpha_1$], [$l_1 + T_s l_2 - 2$], [$-2 z_"ESO"$]),
  ([$alpha_2$], [$1 - l_1$], [$z_"ESO"^2$]),
  ([$beta_0$], [$(1/b_0) dot (k_1 l_1 + l_2)$], [$(1/(b_0 T_s)) dot (z_"CL" z_"ESO"^2 - 2 z_"ESO" - z_"CL" + 2)$]),
  ([$beta_1$], [$(1/b_0) dot (T_s k_1 l_2 - k_1 l_1 - l_2)$], [$(1/(b_0 T_s)) dot (2 z_"CL" z_"ESO" - 2 z_"CL" z_"ESO"^2 + z_"ESO"^2 - 1)$]),
  ([$gamma_0$], [$T_s dot (-k_1 + k_1 l_1 + l_2)$], [$z_"CL" z_"ESO"^2 - 2 z_"ESO" + 1$]),
  ([$gamma_1$], [$T_s k_1 dot (1 - l_1)$], [$z_"ESO"^2 - z_"CL" z_"ESO"^2$]),
  ([$k_1/b_0$], [$k_1/b_0$], [$(1 - z_"CL")/(b_0 T_s)$]),
), width-col: (auto, 1fr, 1fr), size: 8.3pt))

#tab("A.7.3", [离散时间 ADRC 双反馈传递函数形式：二阶情形的系数。整定参数与公共参数同表 A.7.2], atbl(([系数], [一般项], [带宽参数化]), (
  ([$alpha_1$], [$l_1 + T_s l_2 + T_s^2 l_3/2 - 3$], [$-3 z_"ESO"$]),
  ([$alpha_2$], [$-2 l_1 - T_s l_2 + T_s^2 l_3/2 + 3$], [$3 z_"ESO"^2$]),
  ([$alpha_3$], [$l_1 - 1$], [$-z_"ESO"^3$]),
  ([$beta_0$], [$(1/b_0) dot [k_1 l_1 + k_2 l_2 + l_3]$], [$(1/(b_0 T_s^2)) dot [(1/4 (1 + z_"CL")^2 (1 + z_"ESO")^3 - 2)(z_"CL"^2 z_"ESO"^3 + 2 z_"CL" + 3 z_"ESO" - 2)]$]),
  ([$beta_1$], [$(1/b_0) dot [T_s^2 k_1 l_3/2 + T_s^2 k_1 l_2 + T_s k_2 l_3 - 2(k_1 l_1 + k_2 l_2 + l_3)]$], [$(1/(b_0 T_s^2)) dot [(-(1 + z_"CL")^2 (1 + z_"ESO")^3 + 2(1 + z_"CL")^2 + 6)(z_"CL"^2 z_"ESO"^3 + 2 z_"CL" z_"ESO" + z_"ESO"^2 + z_"ESO" - 1)]$]),
  ([$beta_2$], [$(1/b_0) dot [T_s^2 k_1 l_3/2 - T_s k_1 l_2 - T_s k_2 l_3 + (k_1 l_1 + k_2 l_2 + l_3)]$], [$(1/(b_0 T_s^2)) dot [(-1/4 (1 + z_"CL")^2 (1 + z_"ESO")^3 + 2)(-2 z_"CL"^2 z_"ESO"^3 + 3 z_"CL"^2 z_"ESO"^2 + 2 z_"CL" z_"ESO"^3 + 1)]$]),
  ([$gamma_0$], [$T_s/2 dot [-T_s k_1 + T_s k_1 l_1 - 2 k_2 + T_s k_2 l_2 + T_s l_3]$], [$1/8 (1 + z_"CL")^2 (1 + z_"ESO")^3 - z_"ESO"(z_"CL"^2 z_"ESO"^2 + 3)$]),
  ([$gamma_1$], [$T_s/2 dot [4 k_2 - 2 k_2 l_1 - T_s k_2 l_2 + T_s l_3]$], [$-1/8 (1 + z_"CL")^2 (1 + z_"ESO")^3 + 3 z_"ESO"^2 + 1$]),
  ([$gamma_2$], [$T_s/2 dot [(T_s k_1 - 2 k_2) dot (1 - l_1)]$], [$z_"ESO"^3 (z_"CL"^2 - 1)$]),
  ([$k_1/b_0$], [$k_1/b_0$], [$(1 - z_"CL")^2/(b_0 T_s^2)$]),
), width-col: (auto, 1fr, 1.35fr), size: 7.5pt))

#h2[A.8 离散时间基于误差的 ADRC]
#h3[A.8.1 状态空间形式]
作为附录 A.5 的对应，离散时间基于误差 ADRC 的状态空间形式如图 A.8.1 所示。方程为
#eqn("A.8.1", $ u(k) = 1/b_0 dot mat(bold(k)^T, 1) dot hat(bold(x))(k), $)
#eqn("A.8.2", $ hat(bold(x))(k) = bold(A)_"ESO" dot hat(bold(x))(k-1) - bold(b)_"ESO" dot u_"lim"(k-1) + bold(l) dot e(k). $)
观测器矩阵 $bold(A)_"ESO"$ 与向量 $bold(b)_"ESO"$ 与离散时间基于输出 ADRC 相同，见表 A.5.2。整定同样不变，因此控制器与观测器增益 $bold(k)^T$、$bold(l)$ 见表 A.5.1。

#fig("A.8.1", [离散时间基于误差 ADRC 状态空间形式，带外部控制信号限幅器], fig-8-10())

#h3[A.8.2 传递函数形式]
与连续时间情形类似，离散时间基于误差 ADRC 的传递函数形式可由基于输出变体省略预滤波器得到，只留下单个反馈控制器，如图 A.8.2 所示：
#eqn("A.8.3", $ u(z) = C_"FB"(z) dot e(z). $)
$C_"FB"(z)$ 的结构与所有系数与附录 A.6 基于输出对应完全相同，即 $C_"FB"(z)$ 见表 A.6.1，一阶与二阶系数见表 A.6.2 与 A.6.3。

#fig("A.8.2", [离散时间基于误差 ADRC 传递函数形式], fig-8-11())

#h3[A.8.3 双反馈传递函数形式]
离散时间基于误差 ADRC 的双反馈形式复用与附录 A.7 基于输出情形相同的两个传递函数：
#eqn("A.8.4", $ u(z) = C_("FB" y)(z) dot e(z) + C_("FB" u)(z) dot u_"lim"(z). $)
$C_("FB" y)(z)$ 与 $C_("FB" u)(z)$ 详见表 A.7.1，一阶与二阶系数见表 A.7.2 与 A.7.3。同样可实现最小占用实现，如图 A.8.4 所示。

#fig("A.8.3", [离散时间基于误差 ADRC 双反馈传递函数形式], fig-8-12())

#fig("A.8.4", [基于图 A.8.3 形式的一阶与二阶离散时间基于误差 ADRC 最小占用形式。系数见表 A.7.2 与 A.7.3], image("../figures/fig8.13.png", width: 92%))
