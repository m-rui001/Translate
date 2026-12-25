#import "../template.typ": *
#import "../figures.typ": *
#import "refs_data.typ": *

#h1[第 8 章　离散时间线性自抗扰控制]
#block(width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #set text(size: 9.4pt, fill: luma(55))
  #text(font: sans, weight: "bold", size: 9.4pt, fill: accent)[摘要]　本书来到一个重要里程碑，从本章起我们从 ADRC 的理论基础走向其应用。把 ADRC 付诸实践几乎总是软件实现形式，无论是在嵌入式系统还是在 PLC 上。考虑到目标处理器系统固有的离散时间性质，显然迄今讨论的连续时间 ADRC 变体在要求实际实现时还不是答案。为跨越本书副标题所确立的“理论”与“实践”之界，本章给出若干具有不同特性集的线性 ADRC 离散时间变体，从状态空间形式到为低计算量优化的传递函数形式，全部可在工业实践中使用。
]

#h2[8.1 状态空间形式]

基于第 3 章引入的线性 ADRC 连续时间状态空间描述，现在推导离散时间版本，涉及控制器、观测器以及两者的整定方法。

从连续时间到离散时间是有损过程，存在多种方法，可分为三类#footnote[参考文献中的编号 [1] 等指本章末所列文献，与第 7 章参考文献编号体系独立。]：数值积分、极点零点映射与保持等价。[2] 中的比较表明对 ADRC 零阶保持（ZOH）等价表现最好，本书遵循这一建议。

回顾 3.1.5 节总结的线性 ADRC 方程，显然控制律（3.15）仅由静态状态反馈组成。因此只需把连续时间变量 $t$ 替换为整数采样时刻 $k$，就足以得到离散时间控制律：
#eqn("8.1", $ u(k) = 1/b_0 dot (k_1 dot r(k) - mat(k_1, dots, k_N, 1) dot hat(bold(x))(k)) quad "其中" quad bold(k)^T = mat(k_1, dots, k_N). $)
这里假设在 $t_k = k dot T_s$ 处均匀采样（采样间隔 $T_s$），并沿用 $x(k)$ 表示 $x$ 在 $t_k$ 时刻值的常见记号。不要把采样时刻 $k$ 与控制器增益 $k_(1, dots, N)$ 混淆！

#h3[8.1.1 观测器的离散化]

ADRC 中唯一需要离散化的动态系统是观测器（ESO）。记住在结构上 ESO（3.16）就是普通龙伯格观测器，因此可以非常一般地处理离散化问题。起点是连续时间观测器方程：
#eqn("8.2", $ dot(hat(bold(x)))(t) = bold(A) dot hat(bold(x))(t) + bold(b) dot u(t) + bold(l) dot (y(t) - bold(c)^T dot hat(bold(x))(t)). $)
对（8.2）作零阶保持离散化，得到如下离散时间等价，如图 8.1 所示：
#eqn("8.3", $ hat(bold(x))_p (k+1) = bold(A)_d dot hat(bold(x))_p (k) + bold(b)_d dot u(k) + bold(l)_p dot (y(k) - bold(c)^T dot hat(bold(x))_p (k)), $)
其中
#eqc($ bold(A)_d = bold(I) + sum_(i=1)^infinity (bold(A)^i T_s^i)/(i!), quad bold(b)_d = (sum_(i=1)^infinity (bold(A)^(i-1) T_s^i)/(i!)) dot bold(b), quad bold(c)_d^T = bold(c)^T. $)

#fig("8.1", [离散时间预测观测器。注意从 $y$ 到状态估计 $hat(bold(x))_p$ 路径中的 $z^(-1)$（延迟），意味着当前估计是用先前测量值预测的], fig-8-1())

我们本可在此宣布任务完成，但还有改进可能。由（8.2）注意到最新测量 $y(k)$ 影响时刻 $k+1$ 的 $hat(bold(x))$：估计被向前预测一个周期。因此该观测器也称预测观测器 [1]，这正是我们给 $hat(bold(x))_p$ 与 $bold(l)_p$ 加下标“p”的原因。虽然“预测”听起来不错，但这意味着控制律（8.1）的输出 $u(k)$ 只基于截至 $k-1$ 时刻的测量，尽管 $y(k)$ 可能已经可用。

作为这方面的改进，可采用称为当前观测器 [1] 的替代观测器变体——这是 Miklosovic 等人 [2] 对离散时间 ADRC 提出的另一项建议。当前观测器通过把估计分成两步（预测与校正）来解决把最新测量 $y(k)$ 纳入当前估计 $hat(bold(x))(k)$ 的问题，类似于离散时间卡尔曼滤波器。更新方程如下，如图 8.2 所示：
#eqc($ hat(bold(x))(k | k-1) = bold(A)_d dot hat(bold(x))(k-1 | k-1) + bold(b)_d dot u(k-1) quad ("预测") $)
#eqc($ hat(bold(x))(k | k) = hat(bold(x))(k | k-1) + bold(l)_c dot (y(k) - bold(c)_d^T dot hat(bold(x))(k | k-1)) quad ("校正"). $)

#fig("8.2", [离散时间当前观测器。与图 8.1 的预测观测器相比，当前估计 $hat(bold(x))$ 现在包含最新测量 $y$], fig-8-2())

把预测代入校正方程并简记 $hat(bold(x))(k | k) = hat(bold(x))(k)$，得到当前观测器的组合方程，如图 8.3 所示：
#eqn("8.4", $ hat(bold(x))(k) = (bold(A)_d - bold(l)_c dot bold(c)_d^T dot bold(A)_d) dot hat(bold(x))(k-1) + (bold(b)_d - bold(l)_c dot bold(c)_d^T dot bold(b)_d) dot u(k-1) + bold(l)_c dot y(k). $)

#fig("8.3", [离散时间当前观测器，由框图代数从图 8.2 得到的精简形式。我们将用该形式实现离散时间 ADRC], fig-8-3())

由于当前观测器是 ADRC 的首选变体，从现在起我们只把离散时间观测器增益记为 $bold(l) = bold(l)_c$。此外引入缩写矩阵 $bold(A)_"ESO" = bold(A)_d - bold(l) dot bold(c)_d^T dot bold(A)_d$ 与向量 $bold(b)_"ESO" = bold(b)_d - bold(l) dot bold(c)_d^T dot bold(b)_d$，以给出观测器方程（8.4）的紧凑形式。

对实际（通常基于软件的）实现，图 8.2 或 8.3 都可用。本书沿用后者，它在运行时的中间变量数、系数与算术运算数方面降低实现的计算量。但天下没有免费午餐：这种更高效形式的缺点是观测器增益 $bold(l)$ 也嵌入矩阵 $bold(A)_"ESO"$ 与向量 $bold(b)_"ESO"$ 中。因此（重新）整定观测器时，必须同时更新 $bold(A)_"ESO"$ 与 $bold(b)_"ESO"$。

结束离散时间扩张状态观测器的推导，现在可给出其紧凑形式方程，它作为图 8.4 离散时间 ADRC 框图的一部分展示：
#eqn("8.5", $ hat(bold(x))(k) = bold(A)_"ESO" dot hat(bold(x))(k-1) + bold(b)_"ESO" dot u(k-1) + bold(l) dot y(k), $)
其中
#eqc($ bold(l) = mat(l_1, dots, l_(N+1))^T, quad bold(A)_"ESO" = bold(A)_d - bold(l) dot bold(c)_d^T dot bold(A)_d, quad bold(b)_"ESO" = bold(b)_d - bold(l) dot bold(c)_d^T dot bold(b)_d, $)
而
#eqc($ bold(A)_d = bold(I) + sum_(i=1)^infinity (bold(A)^i T_s^i)/(i!), quad bold(b)_d = (sum_(i=1)^infinity (bold(A)^(i-1) T_s^i)/(i!)) dot bold(b), quad bold(c)_d^T = bold(c)^T. $)

#fig("8.4", [离散时间状态空间形式 ADRC 的控制回路框图，由控制律（8.1）与观测器（8.5）组成，后者基于零阶保持（ZOH）离散化与当前观测器方法], fig-8-4())

对一阶与二阶 ADRC，下面详细给出实现观测器所需的矩阵与向量：

#strong[对 $N = 1$：] 连续时间 $bold(A)$ 与 $bold(b)$ 为
#eqc($ bold(A) = mat(0, 1; 0, 0) quad "与" quad bold(b) = mat(b_0; 0). $)
零阶保持离散化得到
#eqc($ bold(A)_d = mat(1, T_s; 0, 1) quad "与" quad bold(b)_d = mat(b_0 T_s; 0). $)
因此对观测器方程（8.5）得到 $bold(A)_"ESO"$ 与 $bold(b)_"ESO"$ 为
#eqc($ bold(A)_"ESO" = mat(1 - l_1 T_s, -l_1 T_s; -l_2, 1 - l_2 T_s) quad "与" quad bold(b)_"ESO" = mat(b_0 T_s - l_1 b_0 T_s; -l_2 b_0 T_s). $)

#strong[对 $N = 2$：] 同样从连续时间 $bold(A)$ 与 $bold(b)$ 出发：
#eqc($ bold(A) = mat(0, 1, 0; 0, 0, 1; 0, 0, 0) quad "与" quad bold(b) = mat(0; b_0; 0). $)
零阶保持离散化得到
#eqc($ bold(A)_d = mat(1, T_s, 1/2 T_s^2; 0, 1, T_s; 0, 0, 1) quad "与" quad bold(b)_d = mat(1/2 b_0 T_s^2; b_0 T_s; 0). $)
最终结果 $bold(A)_"ESO"$ 与 $bold(b)_"ESO"$ 相应为
#eqc($ bold(A)_"ESO" = mat(1 - l_1 T_s, -l_1 T_s, 1/2 T_s^2 - 1/2 l_1 T_s^2; -l_2, 1 - l_2 T_s, T_s - 1/2 l_2 T_s^2; -l_3, -l_3 T_s, 1 - 1/2 l_3 T_s^2) quad "与" quad bold(b)_"ESO" = mat(1/2 b_0 T_s^2 - 1/2 l_1 b_0 T_s^2; b_0 T_s - 1/2 l_2 b_0 T_s^2; -1/2 l_3 b_0 T_s^2). $)

#h3[8.1.2 离散时间观测器的整定]

采用当前观测器方法，误差动态取决于观测器系统矩阵 $bold(A)_"ESO" = bold(A)_d - bold(l) dot bold(c)_d^T dot bold(A)_d$：
#eqc($ bold(e)_x(k+1) = bold(x)(k+1) - hat(bold(x))(k+1) = bold(A)_"ESO" dot (bold(x)(k) - hat(bold(x))(k)). $)
与连续时间情形类似，可方便地利用带宽参数化，把 $bold(A)_"ESO"$ 的所有特征值放在公共位置 $z_"ESO"$（须先从 $s$ 域映射到 $z$ 域）。对 N 阶 ADRC，须配置 $N+1$ 个观测器极点：
#eqn("8.6", $ det(z bold(I) - bold(A)_"ESO") =^(!) (z - z_"ESO")^(N+1) quad "其中" quad z_"ESO" = e^(-k_"ESO" dot omega_"CL" dot T_s). $)
可见除采样间隔 $T_s$ 外，（8.6）使用的整定参数 $k_"ESO"$ 与 $omega_"CL"$ 与连续时间情形（3.23）相同。然后须对嵌入矩阵 $bold(A)_"ESO" = bold(A)_d - bold(l) dot bold(c)_d^T dot bold(A)_d$ 的观测器增益 $bold(l)$ 求解。为更具体，下面针对特别重要的一阶与二阶 ADRC 详细进行：

#strong[对 $N = 1$：] 整定方法（8.6）为 $det(z bold(I) - bold(A)_"ESO") =^(!) (z - z_"ESO")^2$。详细地，
#eqc($ det(mat(z - 1 + l_1, -T_s + l_1 T_s; l_2, z - 1 + l_2 T_s)) =^(!) z^2 - 2 z_"ESO" z + z_"ESO"^2, $)
#eqc($ z^2 + (l_1 + l_2 T_s - 2) z + (1 - l_1) =^(!) z^2 - 2 z_"ESO" z + z_"ESO"^2. $)
比较（8.7）左右两边的系数，得到观测器增益：
#eqn("8.8", $ l_1 = 1 - z_"ESO"^2 quad "与" quad l_2 = 1/T_s dot (1 - z_"ESO")^2. $)

#strong[对 $N = 2$：] 整定方法（8.6）为 $det(z bold(I) - bold(A)_"ESO") =^(!) (z - z_"ESO")^3$。展开右边为
#eqn("8.9", $ (z - z_"ESO")^3 = z^3 - 3 z_"ESO" z^2 + 3 z_"ESO"^2 z - z_"ESO"^3, $)
左边为
#eqn("8.10", $ det(z bold(I) - bold(A)_"ESO") &= det(mat(z - 1 + l_1, -T_s + l_1 T_s, -1/2 T_s^2 + 1/2 l_1 T_s^2; l_2, z - 1 + l_2 T_s, -T_s + 1/2 l_2 T_s^2; l_3, l_3 T_s, z - 1 + 1/2 l_3 T_s^2)) \
  &= z^3 + (l_3 T_s^2 / 2 + l_2 T_s + l_1 - 3) z^2 + (l_3 T_s^2 / 2 - l_2 T_s - 2 l_1 + 3) z + (l_1 - 1). $)
比较（8.9）与（8.10）的系数，得到观测器增益 $l_1, l_2, l_3$ 的整定规则：
#eqn("8.11", $ l_1 = 1 - z_"ESO"^3, quad l_2 = 3/(2 T_s) dot (1 - z_"ESO")^2 dot (1 + z_"ESO"), quad l_3 = 1/T_s^2 dot (1 - z_"ESO")^3. $)

#h3[8.1.3 离散时间控制器的整定]

ADRC 的外层状态反馈控制器由静态反馈增益向量 $bold(k)^T$ 组成，意味着控制器没有需要离散化的动态。然而，由于待 $bold(k)^T$ 控制的虚拟对象状态现在由离散时间观测器提供，对象动态也应离散时间描述，以便为控制器增益的离散时间设计提供基础。因此遵循 [3]，用零阶保持离散化推导虚拟对象（3.17）的离散时间状态空间模型：
#eqn("8.12", $ hat(bold(x))_"VP"(k+1) = bold(A)_("VP",d) dot hat(bold(x))_"VP"(k) + bold(b)_("VP",d) dot u(k), quad y_"VP"(k) = bold(c)_("VP",d)^T dot hat(bold(x))_"VP"(k), $)
其中
#eqc($ bold(A)_("VP",d) = bold(I) + sum_(i=1)^infinity (bold(A)_"VP"^i T_s^i)/(i!), quad bold(b)_("VP",d) = (sum_(i=1)^infinity (bold(A)_"VP"^(i-1) T_s^i)/(i!)) dot bold(b)_"VP", quad bold(c)_("VP",d)^T = bold(c)_"VP"^T. $)
采用带宽参数化，期望闭环动态的所有极点放在 $z$ 域同一位置 $z_"CL"$，由 $s$ 平面用 $z_"CL" = e^(-omega_"CL" T_s)$ 映射。因此极点配置方法为
#eqn("8.13", $ det(z bold(I) - (bold(A)_("VP",d) - bold(b)_("VP",d) bold(k)^T)) =^(!) (z - z_"CL")^N quad "其中" quad z_"CL" = e^(-omega_"CL" T_s). $)
对实践中重要的一阶与二阶 ADRC，下面详细给出（8.13）的解：

#strong[对 $N = 1$：] $bold(A)_("VP",d)$ 与 $bold(b)_("VP",d)$ 的元素直接得到：$bold(A)_("VP",d) = mat(1)$、$bold(b)_("VP",d) = mat(T_s)$。于是式（8.13）成为
#eqc($ z + (T_s k_1 - 1) =^(!) z - z_"CL", $)
容易得到唯一控制器增益的解：
#eqn("8.14", $ k_1 = (1 - z_"CL")/T_s. $)
式（8.14）是基于带宽参数化（$z_"CL" = e^(-omega_"CL" T_s)$）的一阶 ADRC 离散时间控制器整定规则。

#strong[对 $N = 2$：] $bold(A)_("VP",d)$ 与 $bold(b)_("VP",d)$ 的元素为
#eqc($ bold(A)_("VP",d) = mat(1, T_s; 0, 1) quad "与" quad bold(b)_("VP",d) = mat(1/2 T_s^2; T_s). $)
式（8.13）现为
#eqc($ z^2 + (k_1 T_s^2 / 2 + k_2 T_s - 2) z + (k_1 T_s^2 / 2 - k_2 T_s + 1) =^(!) z^2 - 2 z_"CL" z + z_"CL"^2, $)
由此求解 $k_1$ 与 $k_2$，得到控制器增益：
#eqn("8.15", $ k_1 = (1 - z_"CL")^2/T_s^2 quad "与" quad k_2 = (4 - (1 + z_"CL")^2)/(2 T_s). $)

#h3[8.1.4 比较与总结]

#h4[离散时间与连续时间整定]

若采样频率相对于闭环带宽足够高，离散时间虚拟对象的行为与其连续时间版本不可区分。在这种（可视为实践中最常见的）情形，状态反馈控制器可用连续时间方法整定，得到已知更简单的 $bold(k)^T$ 方程。下面针对一阶与二阶情形演示。回忆实值指数函数的幂级数刻画，可把 $z_"CL"$ 表为
#eqc($ z_"CL" = e^(-omega_"CL" T_s) = 1 + (-omega_"CL" T_s) + ((-omega_"CL" T_s)^2)/(2!) + ((-omega_"CL" T_s)^3)/(3!) + dots, $)
在 $omega_"CL" T_s "≪" 1$（对远高于期望闭环带宽的采样频率可作此假设；实用经验规则建议 $omega_"CL" T_s < 0.05$ 左右）时截断到第二项之后，缩减为如下近似：
#eqn("8.16", $ z_"CL" approx 1 - omega_"CL" T_s. $)
把（8.16）代入（8.14）与（8.15）得
#eqn("8.17", $ k_1 = (1 - z_"CL")/T_s approx (1 - (1 - omega_"CL" T_s))/T_s = omega_"CL" $)
对一阶 ADRC，以及
#eqn("8.18", [
  #set par(spacing: 0.3em, leading: 0.7em, justify: false)
  $ k_1 = (1 - z_"CL")^2/T_s^2 approx (1 - (1 - omega_"CL" T_s))^2/T_s^2 = omega_"CL"^2, $
  $ k_2 = (4 - (1 + z_"CL")^2)/(2 T_s) approx (4 - (1 + (1 - omega_"CL" T_s))^2)/(2 T_s) = omega_"CL" dot (2 - omega_"CL" T_s)/2 approx 2 omega_"CL". $
])
对二阶情形，从而得到（3.19）的整定值。这些近似对许多实践情形足够准确，此时连续时间控制器整定可直接转用于离散时间实现。图 8.5 比较了（8.17）、（8.18）与（3.19）。可见仅在 $omega_"CL" T_s > 0.1$ 左右以上时连续时间设计才导致过大的控制器增益。

类似地，可考察（采用带宽参数化时）离散与连续时间观测器增益之间的关系，尤其是因为（8.8）与（8.11）给出的解看起来与（3.24）的连续时间增益非常不同。若 $k_"ESO" omega_"CL" T_s "≪" 1$ 成立，$z_"ESO"$ 可近似表为
#eqn("8.19", $ z_"ESO" = e^(-k_"ESO" omega_"CL" T_s) = 1 + (-k_"ESO" omega_"CL" T_s) + ((-k_"ESO" omega_"CL" T_s)^2)/(2!) + dots approx 1 - k_"ESO" omega_"CL" T_s. $)
对一阶情形，把（8.19）代入（8.8），必要时利用 $k_"ESO" omega_"CL" T_s "≪" 1$ 假设进一步化简，得到
#eqn("8.20", [
  #set par(spacing: 0.3em, leading: 0.7em, justify: false)
  $ l_1 = 1 - z_"ESO"^2 approx 1 - (1 - omega_"CL" T_s)^2 approx T_s dot 2 k_"ESO" omega_"CL", $
  $ l_2 = 1/T_s dot (1 - z_"ESO")^2 approx 1/T_s dot (1 - (1 - k_"ESO" omega_"CL" T_s))^2 = T_s dot k_"ESO"^2 omega_"CL"^2. $
])
对二阶情形，得到
#eqn("8.21", [
  #set par(spacing: 0.3em, leading: 0.7em, justify: false)
  $ l_1 = 1 - z_"ESO"^3 approx 1 - (1 - k_"ESO" omega_"CL" T_s)^3 approx T_s dot 3 k_"ESO" omega_"CL", $
  $ l_2 = 3/(2 T_s) dot (1 - z_"ESO")^2 dot (1 + z_"ESO") approx 3/(2 T_s) dot (k_"ESO" omega_"CL" T_s)^2 dot (2 - k_"ESO" omega_"CL" T_s) approx T_s dot 3 k_"ESO"^2 omega_"CL"^2, $
  $ l_3 = 1/T_s^2 dot (1 - z_"ESO")^3 approx 1/T_s^2 dot (1 - (1 - k_"ESO" omega_"CL" T_s))^3 = T_s dot k_"ESO"^3 omega_"CL"^3. $
])
两种情形（$N = 1$ 与 $N = 2$）下，若 $T_s$ 足够小以支持 $k_"ESO" omega_"CL" T_s "≪" 1$ 假设，离散时间观测器增益与（3.24）连续时间增益近似相差因子 $T_s$。图 8.6 还比较了该假设被违反时的离散与连续时间观测器增益。缩放因子 $T_s$ 可归因于离散时间观测器中用累加器替代连续时间积分器。

总结连续与离散时间控制器及观测器整定之比较：虽然可以把连续时间增益复用于离散时间观测器实现，我们不建议这样做。对观测器设计，由于相对带宽因子 $k_"ESO"$，更容易违反 $k_"ESO" omega_"CL" T_s "≪" 1$ 假设。因此本书只使用精确的离散时间观测器增益。尽管多数实践情形 $omega_"CL" T_s "≪" 1$ 很可能成立，本书也默认对外层控制回路使用离散时间极点配置的精确解。后续各节推导离散时间 ADRC 传递函数形式时，我们仍将始终提供使用自定义整定（如连续时间增益）的选项作为替代。

#fig("8.5", [连续与离散时间整定所得一阶、二阶 ADRC 控制器增益之比。在 $omega_"CL" T_s < 0.05$ 左右以下，采样频率 $1\/T_s$ 足够高，两种设计结果几乎相同], image("../figures/fig8.5.svg", width: 80%))

#fig("8.6", [连续与离散时间整定所得一阶、二阶 ADRC 观测器增益之比。为便于比较，连续时间增益须乘以采样间隔宽度 $T_s$，因为离散时间情形中连续时间观测器的积分器被累加器替代。与图 8.5 类似，可认为在 $k_"ESO" omega_"CL" T_s < 0.05$ 左右以下，采样频率 $1\/T_s$ 足够高，可把连续时间整定复用于离散时间实现。但须注意，与图 8.5 比较 $omega_"CL"$ 与 $1\/T_s$ 不同，这里必须考虑额外的相对带宽因子 $k_"ESO"$。因此观测器整定时比外层控制回路的 $omega_"CL" T_s < 0.05$ 更可能违反 $k_"ESO" omega_"CL" T_s < 0.05$。由于此时连续与离散时间增益失配更明显，我们建议始终使用精确的离散时间观测器增益], image("../figures/fig8.6.svg", width: 80%))

#bottomline[
  结合本章迄今讨论的离散观测器、控制器及其整定要素，我们准备好给出第一个离散时间 ADRC 的“烹饪配方”——这里是其状态空间形式。
]

#recipe([离散时间 ADRC，状态空间形式], [
  要实现并整定本节推导的 ADRC 离散时间状态空间变体，须执行以下步骤：
  #dlist((
    ([1.], [*对象建模*：确定对象模型的阶次 $N$ 与增益参数 $b_0$。]),
    ([2a.], [*控制器整定*：采用带宽参数化时，整定参数为 $omega_"CL"$。采样间隔为 $T_s$ 的离散时间实现所需的 N 个控制器增益 $k_(1, dots, N)$ 通过求解（8.13）得到。对足够小的采样间隔 $omega_"CL" T_s "≪" 1$（最可能的情形），也可直接使用连续时间控制器整定（3.19）。]),
    ([2b.], [*观测器整定*：带宽参数化时必须选择额外整定参数 $k_"ESO"$（相对观测器带宽）。然后通过求解（8.6）得到 $N + 1$ 个观测器增益 $l_(1, dots, N+1)$。]),
    ([3.], [*实现*：ADRC 的离散时间状态空间形式由控制律（8.1）与观测器方程（8.5）组成，按图 8.4 实现。]),
    ([4.], [*定制*：实用控制器至少需要控制信号限幅与抗积分饱和的附加机制，9.1 节将涵盖。可先行告知该变体已为此准备充分：若在控制律之外算出限幅控制信号值 $u_"lim"$，只需把 $u_"lim"(k-1)$ 而非 $u(k-1)$ 反馈回观测器（8.5），即可避免积分饱和。]),
  ))
])

实现与整定 ADRC 所需的全部细节再次汇编于附录，离散时间状态空间变体见附录 A.5。

#h2[8.2 传递函数形式]

ADRC 作为通用控制器、经典 PI 或 PID 控制器的替代方案登场。后者几乎从不以状态空间形式实现（如上一节对 ADRC 所做）。这可能给采用 ADRC 带来若干障碍：
#blist((
  [人们更熟悉控制器的传递函数形式，难以进行比较；],
  [已有（软件）构建块用于传递函数控制器实现，却无法复用；],
  [至少对 $N >= 2$，观测器（8.5）中的矩阵乘法比典型离散时间传递函数控制器实现计算量更大。],
))
因此本节如 [4] 所做，引入一种与“经典”控制器实现高度相似的离散时间 ADRC 传递函数形式，解决上述全部问题。

#h3[推导]

与状态空间形式不同，传递函数直接把控制器输入信号 $r$ 与 $y$ 与其输出信号 $u$ 联系起来。推导传递函数表示时，状态变量 $hat(bold(x))$ 将不再可用。

为获得离散时间传递函数，先把控制器（8.1）与观测器（8.5）的时域方程变换到 $z$ 域：
#eqn("8.22", $ u(z) = 1/b_0 dot (k_1 dot r(z) - mat(k_1, dots, k_N, 1) dot hat(bold(x))(z)), $)
#eqn("8.23", $ hat(bold(x))(z) = z^(-1) dot bold(A)_"ESO" dot hat(bold(x))(z) + z^(-1) dot bold(b)_"ESO" dot u(z) + bold(l) dot y(z). $)
把（8.22）代入（8.23），得到离散时间观测器的闭环动态，引入矩阵 $bold(Phi)_"ESO"$ 作为简记：
#eqn("8.24", $ hat(bold(x))(z) = bold(Phi)_"ESO" dot (z^(-1) dot k_1/b_0 dot bold(b)_"ESO" dot r(z) + bold(l) dot y(z)), $)
其中
#eqn("8.25", $ bold(Phi)_"ESO" = (bold(I) - z^(-1) dot (bold(A)_"ESO" - 1/b_0 dot bold(b)_"ESO" dot bold(k)^T bold(1)))^(-1). $)
这样可把（8.24）代回（8.22）消去 $hat(bold(x))(z)$。包含闭环观测器动态的控制律现在为
#eqn("8.26", [
  #set par(spacing: 0.3em, leading: 0.7em, justify: false)
  $ u(z) = k_1/b_0 dot r(z) - 1/b_0 dot bold(k)^T bold(1) dot bold(Phi)_"ESO" dot (z^(-1) dot k_1/b_0 dot bold(b)_"ESO" dot r(z) + bold(l) dot y(z)) $
  $ = k_1/b_0 dot (1 - z^(-1) dot bold(k)^T bold(1) dot bold(Phi)_"ESO" dot 1/b_0 dot bold(b)_"ESO") dot r(z) - (1/b_0 dot bold(k)^T bold(1) dot bold(Phi)_"ESO" dot bold(l)) dot y(z). $
])
本可从（8.26）读出把 $r$、$y$ 与 $u$ 联系起来的两个传递函数并结束，但我们不这样做。很快将揭示的充分理由是，先要从（8.26）中提取从 $y(z)$ 到 $u(z)$ 的传递函数，使事情暂时更复杂：
#eqn("8.27", $ u(z) = (1/b_0 dot bold(k)^T bold(1) dot bold(Phi)_"ESO" dot bold(l)) dot [ (k_1/b_0 dot (1 - z^(-1) dot bold(k)^T bold(1) dot bold(Phi)_"ESO" dot 1/b_0 dot bold(b)_"ESO"))/(1/b_0 dot bold(k)^T bold(1) dot bold(Phi)_"ESO" dot bold(l)) dot r(z) - y(z) ]. $)
式（8.27）非常像典型的具有两个传递函数的离散时间控制器结构，由反馈控制器 $C_"FB"(z)$ 与前置滤波器 $C_"PF"(z)$ 组成，如图 8.7 所示：
#eqn("8.28", $ u(z) = C_"FB"(z) dot [C_"PF"(z) dot r(z) - y(z)]. $)

#fig("8.7", [ADRC 的离散时间传递函数形式], fig-8-7())

比较（8.27）与（8.28），可读出反馈控制器 $C_"FB"(z)$ 与前置滤波器 $C_"PF"(z)$ 的传递函数：
#eqn("8.29", $ C_"FB"(z) = 1/b_0 dot bold(k)^T bold(1) dot bold(Phi)_"ESO" dot bold(l), $)
#eqn("8.30", $ C_"PF"(z) = (k_1/b_0 dot (1 - z^(-1) dot bold(k)^T bold(1) dot bold(Phi)_"ESO" dot 1/b_0 dot bold(b)_"ESO"))/(1/b_0 dot bold(k)^T bold(1) dot bold(Phi)_"ESO" dot bold(l)). $)
回忆 4.2 节连续时间传递函数表示中，反馈控制器包含积分器。因此 $C_"FB"(z)$ 将在 $z = 1$ 处有离散时间积分器极点。把这个极点从 $C_"FB"(z)$ 中提取出来并非严格必要，但有益：
#eqn("8.31", $ C_"FB"(z) = Delta C_"FB"(z) dot 1/(1 - z^(-1)). $)
这样 $C_"FB"(z)$ 可实现为离散时间滤波器与累加器的串联，具有若干优点：
#blist((
  [式（8.31）的结构更匹配其在（4.22）中的连续时间对应 $C_"FB"(s)$，那里积分器也被提取出来。],
  [$Delta C_"FB"(z)$ 分母多项式的一个多余（相关）系数被消除，节省一个需存储的参数与运行时一次乘法。],
  [式（8.31）中的累加器可容易地实现为钳位积分器，提供简单却相当有效的抗积分饱和——$Delta C_"FB"(z)$ 已被化为所谓增量或速度形式 [5, 6]。],
))
两个传递函数现可如（8.32）表示。其系数由把控制器与观测器增益代入（8.29）与（8.30）得到。$alpha$、$beta$、$gamma$ 的现成方程列于附录 A.6。我们在 $C_"PF"(z)$ 中提取了 $1/beta_0$，以便复用 $beta$ 并使 $gamma$ 系数方程更紧凑。
#eqn("8.32", $ C_"FB"(z) = (sum_(i=0)^N beta_i z^(-i))/(1 + sum_(i=1)^N alpha_i z^(-i)) dot 1/(1 - z^(-1)) quad "与" quad C_"PF"(z) = 1/beta_0 dot (sum_(i=0)^(N+1) gamma_i z^(-i))/(1 + 1/beta_0 sum_(i=1)^N beta_i z^(-i)). $)

#h4[讨论]

现在可评论我们为何偏好（8.27）而非（8.26）的传递函数结构。由于反馈控制器 $C_"FB"(z)$ 含积分器，只能向其馈入控制误差。这确保控制误差消除时稳态积分器保持常值。在（8.26）的结构中，两个传递函数都含积分器，对任何非零参考 $r$ 其积分器状态会发散到无穷。理论上不是问题，实践上却大有问题！

与 4.2 节连续时间情形不同，$C_"PF"(z)$ 分子多项式阶次高于分母不产生可实现性问题。离散时间域无需引入第三个（前馈）传递函数。

若控制器实现的运行性能重要，这种传递函数形式比 8.1 节状态空间变体更高效。这里乘法与加法数量仅随 N 线性增长，而状态空间情形运算量呈二次增长 [7]。

与状态空间形式相比，推导传递函数时移除了限幅控制信号值的可能反馈路径，导致在控制信号限幅与抗积分饱和性能方面灵活性较低。8.3 节将引入第三种离散时间形式，结合传递函数的效率与状态空间形式的灵活性。

#recipe([离散时间 ADRC，传递函数形式], [
  要实现并整定本节推导的 ADRC 离散时间传递函数形式，须执行以下步骤：
  #dlist((
    ([1.], [*对象建模*：确定对象模型的阶次 $N$ 与增益参数 $b_0$。]),
    ([2.], [*控制器与观测器整定*：采用带宽参数化时，整定参数为 $omega_"CL"$ 与 $k_"ESO"$。对一阶与二阶 ADRC，可直接把这些值（连同样本间隔 $T_s$ 与对象增益 $b_0$）代入附录 A.6 所列 $alpha$、$beta$、$gamma$ 系数的设计方程。也可由以其他方式获得的状态空间控制器与观测器增益 $bold(k)^T$ 和 $bold(l)$ 计算这些系数。]),
    ([3.], [*实现*：控制律（8.28）的结构如图 8.7 所示，是控制工程实践中熟知的形式。它包含参考信号前置滤波器 $C_"PF"(z)$ 与反馈控制器 $C_"FB"(z)$，后者最好采用（8.32）那样提取积分器的形式，并以输出限幅实现。]),
  ))
])

与本书一贯做法，所有相关方程与细节再次汇编于附录，该离散时间传递函数形式见附录 A.6。

#h2[8.3 双反馈传递函数形式]

8.2 节推导中把观测器动态折叠进传递函数时，控制器输出返回观测器的反馈路径被移除。本节给出 [7] 引入的离散时间 ADRC 另一种传递函数形式，它保留前一控制器输出 $u(k-1)$ 的反馈路径。这样可在实际控制器之外施加任意控制信号限幅，并像状态空间变体那样把限幅信号 $u_"lim"(k-1)$ 反馈回来；同时还能实现比 8.2 节传递函数变体更高效的实现。

#h3[推导]

再次从把离散时间控制器（8.1）与观测器（8.5）变换到 $z$ 域开始：
#eqn("8.33", $ u(z) = 1/b_0 dot (k_1 dot r(z) - mat(k_1, dots, k_N, 1) dot hat(bold(x))(z)), $)
#eqn("8.34", $ hat(bold(x))(z) = z^(-1) dot bold(A)_"ESO" dot hat(bold(x))(z) + z^(-1) dot bold(b)_"ESO" dot u(z) + bold(l) dot y(z). $)
对（8.34）解出 $hat(bold(x))(z)$：
#eqn("8.35", $ hat(bold(x))(z) = (bold(I) - z^(-1) bold(A)_"ESO")^(-1) dot (z^(-1) dot bold(b)_"ESO" dot u(z) + bold(l) dot y(z)). $)
式（8.35）把观测器输入 $u(z)$、$y(z)$ 与其输出 $hat(bold(x))(z)$ 联系起来。我们已多次提到，为防控制信号限幅时可能出现的积分饱和问题，把限幅控制信号值 $u_"lim"(z)$ 馈入观测器有益（应当使用限幅）。在（8.35）中把 $u(z)$ 替换为 $u_"lim"(z)$，再代入（8.33），得到
#eqn("8.36", $ u(z) = 1/b_0 dot (k_1 dot r(z) - mat(k_1, dots, k_N, 1) dot (bold(I) - z^(-1) bold(A)_"ESO")^(-1) dot (z^(-1) dot bold(b)_"ESO" dot u_"lim"(z) + bold(l) dot y(z))). $)
至此得到由三个传递函数（其中一个是增益因子 $k_1/b_0$）组成的控制律，把控制器输入 $r(z)$、$y(z)$、$u_"lim"(z)$ 与输出 $u(z)$ 联系起来，也可写成：
#eqn("8.37", $ u(z) = k_1/b_0 dot r(z) - C_("FB" y)(z) dot y(z) + C_("FB" u)(z) dot u_"lim"(z), $)
其中
#eqn("8.38", $ C_("FB" y)(z) = 1/b_0 dot mat(k_1, dots, k_N, 1) dot (bold(I) - z^(-1) bold(A)_"ESO")^(-1) dot bold(l) $)
以及
#eqn("8.39", $ C_("FB" u)(z) = -z^(-1)/b_0 dot mat(k_1, dots, k_N, 1) dot (bold(I) - z^(-1) bold(A)_"ESO")^(-1) dot bold(b)_"ESO". $)
式（8.37）的两个反馈传递函数 $C_("FB" y)(z)$ 与 $C_("FB" u)(z)$ 具有如下结构：
#eqn("8.40", $ C_("FB" y)(z) = (sum_(i=0)^N beta_i z^(-i))/(1 + sum_(i=1)^(N+1) alpha_i z^(-i)) quad "与" quad C_("FB" u)(z) = z^(-1) dot (sum_(i=0)^N gamma_i z^(-i))/(1 + sum_(i=1)^(N+1) alpha_i z^(-i)). $)
其系数由把控制器与观测器增益代入（8.38）与（8.39）得到。$alpha$、$beta$、$gamma$ 的现成方程列于附录 A.7。

#fig("8.8", [离散时间 ADRC 双反馈传递函数表示的控制回路], fig-8-8())

#h4[讨论]

在“经典”控制回路中只有一个传递函数，反馈控制误差。本 ADRC 形式中 $u_"lim"(z)$ 与 $y(z)$ 的双反馈结构促使我们在名称中体现这一事实。对 $u_"lim"(z)$ 的专门反馈确保在控制信号限幅与抗积分饱和方面与状态空间形式具有完全相同的灵活性与行为。

若不使用控制信号限幅，$u_"lim"(z) = u(z)$ 会反馈到更新的控制器输出 $u(z)$。但无论如何，由于 $C_("FB" u)(z)$ 中有一拍延迟（$z^(-1)$），这里不产生代数环。

注意在（8.37）中 $C_("FB" y)(z) dot y(z)$ 以负号反馈，而我们对 $C_("FB" u)(z) dot u(z)$ 选择正反馈。后者与 [7] 原始推导相比符号改变，但有充分理由，下面将揭示。

两个传递函数 $C_("FB" y)(z)$ 与 $C_("FB" u)(z)$ 共享同一分母。假设带宽参数化，可把（8.38）与（8.39）表为
#eqc($ C_("FB" y)(z) = 1/b_0 dot (mat(k_1, dots, k_N, 1) dot "adj"(bold(I) - z^(-1) bold(A)_"ESO") dot bold(l))/(1 - z^(-1) z_"ESO")^(N+1), quad C_("FB" u)(z) = -z^(-1)/b_0 dot (mat(k_1, dots, k_N, 1) dot "adj"(bold(I) - z^(-1) bold(A)_"ESO") dot bold(b)_"ESO")/(1 - z^(-1) z_"ESO")^(N+1). $)
现在可清楚看到其分母是整定方法（8.6）所设计的离散时间观测器动态特征多项式。这意味着两个传递函数的所有极点都在 $z_"ESO" = e^(-k_"ESO" dot omega_"CL" dot T_s)$。那么——积分器在哪里？

原来 $C_("FB" u)(z)$ 的稳态增益为 $C_("FB" u)(z -> 1) = 1$。再看图 8.8：用正反馈与 $C_("FB" u)(z -> 1) = 1$ 闭合控制信号限幅器周围的内环，意味着内环充当带滤波反馈的有限累加器。没有限幅器时其传递函数为
#eqc($ 1/(1 - C_("FB" u)(z)) = 1/(1 - z^(-1) dot (-1/b_0 dot mat(k_1, dots, k_N, 1) dot (bold(I) - z^(-1) bold(A)_"ESO")^(-1) dot bold(b)_"ESO"))_( "滤波器，单位稳态增益" ), $)
由此与离散时间累加器 $1/(1-z^(-1))$ 的相似性应当明显。清楚表明这一行为正是我们在控制律（8.37）中对 $C_("FB" u)(z) dot u(z)$ 使用正反馈的原因。

#h4[高效实现]

采用两个传递函数时，离散时间 ADRC 的双反馈变体已与 8.2 节传递函数方法同样高效，同时保持 8.1 节状态空间形式的精确行为与特性。然而由于 $C_("FB" y)(z)$ 与 $C_("FB" u)(z)$ 分母相同，利用叠加原理可让实现更高效：
#eqn("8.41", $ u(z) = (k_1/b_0 dot r(z) + (-sum_(i=0)^N beta_i z^(-i)) dot y(z) + z^(-1) dot (sum_(i=0)^N gamma_i z^(-i)) dot u_"lim"(z))/(1 + sum_(i=1)^(N+1) alpha_i z^(-i)). $)
最后，如 [7] 所建议，选用数字信号处理中已知的（转置）“直接 II 型” [8]，可把运行时所需存储变量数降到与状态空间形式一样低。这样得到迄今所有 ADRC 变体中存储变量数与代数运算数均最少的实现，[7] 相应称之为“最小占用”形式。对一阶与二阶 ADRC，所得控制器结构如图 8.9 所示。上述推导与讨论可总结为如下“烹饪配方”。

#fig("8.9", [基于双反馈传递函数方法的一阶与二阶离散时间 ADRC 最小占用形式], image("../figures/fig8.9.svg", width: 90%))

#recipe([离散时间 ADRC，双反馈传递函数形式], [
  要实现并整定这种替代的离散时间传递函数形式，须执行以下步骤：
  #dlist((
    ([1.], [*对象建模*：确定对象模型的阶次 $N$ 与增益参数 $b_0$。]),
    ([2.], [*控制器与观测器整定*：带宽参数化时整定参数为 $omega_"CL"$ 与 $k_"ESO"$。连同采样间隔 $T_s$ 与对象增益 $b_0$，可直接把这些值代入附录 A.7 对一阶与二阶情形列出的 $alpha$、$beta$、$gamma$ 系数设计方程。也可由以其他方式获得的状态空间控制器与观测器增益 $bold(k)^T$ 和 $bold(l)$ 计算这些系数。]),
    ([3.], [*实现*：该双反馈传递函数变体的控制器结构如图 8.8 所示。控制律（8.37）可选用（8.40）中两个分离传递函数 $C_("FB" y)(z)$ 与 $C_("FB" u)(z)$ 实现，或采用图 8.9 所示更高效的（8.41）形式。]),
    ([4.], [*定制*：与状态空间形式一样，可向采用该 ADRC 变体的控制回路加入任意控制信号限幅附加块，由 $u$ 计算 $u_"lim"$。通过 $C_("FB" u)(z)$ 反馈 $u_"lim"$ 是防止积分饱和的简单而有效措施。]),
  ))
])

如书中其他 ADRC 变体，所有相关方程与细节汇编于附录，该双反馈传递函数形式见附录 A.7。

#h2[8.4 离散时间基于误差的 ADRC]

本章 8.1、8.2、8.3 节推导了三种离散时间 ADRC 形式。本节明确称它们为“基于输出”的 ADRC 变体，因为我们要为 6.4 节引入的线性 ADRC 基于误差形式发展同样的选择。

6.4 节先前发现的基于输出与基于误差 ADRC 之间的紧密联系，也适用于其离散时间形式。这使得可像 [3] 那样以非常简洁的方式推导离散时间基于误差的 ADRC 变体。将看到基于输出 ADRC 的精确矩阵、向量、整定增益、传递函数与系数都可复用。因此不为每个变体单独给“烹饪配方”，而以一个共同配方总结，因为只有控制器结构改变，所需参数不变。

#h3[8.4.1 状态空间形式]

回忆 8.1 节离散时间基于输出 ADRC 的状态空间推导。由于 ADRC 控制律是估计状态的静态反馈，给出离散时间方程是平凡的。然而须离散化的是提供这些估计状态的扩张状态观测器动态。若比较图 3.5 与 6.12 中基于输出与基于误差 ADRC 的连续时间状态空间框图，显然观测器非常相似。基于误差 ADRC 仅有两个差别：使用输入 $e(t)$ 而非 $y(t)$，以及控制器输出 $u(t)$（或其限幅值 $u_"lim"(t)$）以负号进入观测器。

无需重复 8.1 节离散化过程，可直接给出基于误差 ADRC 连续时间方程（控制器（6.27）与观测器（6.26））的离散时间对应：
#eqn("8.42", $ u(k) = 1/b_0 dot mat(k_1, dots, k_N, 1) dot hat(bold(x))(k) quad "其中" quad bold(k)^T = mat(k_1, dots, k_N), $)
#eqn("8.43", $ hat(bold(x))(k) = bold(A)_"ESO" dot hat(bold(x))(k-1) - bold(b)_"ESO" dot u_"lim"(k-1) + bold(l) dot e(k) quad "其中" quad bold(l) = mat(l_1, dots, l_(N+1))^T. $)
比较基于输出与基于误差 ADRC 所得离散时间观测器方程（8.5）与（8.43），仅有两个差别再次是：输入 $e(k)$ 而非 $y(k)$，以及（8.43）中 $u_"lim"(k-1)$ 的负号。比较图 8.10 与基于输出版本图 8.4 也可见。

实现控制器与观测器所需全部矩阵、向量及其整定方法与基于输出情形相同，见附录 A.5 表 A.5.1 与 A.5.2。

#fig("8.10", [离散时间基于误差的 ADRC 状态空间形式，带外部控制信号限幅器], fig-8-10())

#h3[8.4.2 传递函数形式]

既然离散时间基于误差的 ADRC 已以状态空间引入，可按 8.2 节对基于输出 ADRC 的同样方式推导传递函数形式。

以基于误差控制律（8.42）与观测器（8.43）的 $z$ 域表示为起点。如 8.2 节所见，推导传递函数时限幅控制器输出的反馈路径将被移除。因此在（8.43）中须先令 $u(k-1) = u_"lim"(k-1)$ 再作 $z$ 变换：
#eqn("8.44", $ u(z) = 1/b_0 dot mat(k_1, dots, k_N, 1) dot hat(bold(x))(z), $)
#eqn("8.45", $ hat(bold(x))(z) = z^(-1) dot bold(A)_"ESO" dot hat(bold(x))(z) - z^(-1) dot bold(b)_"ESO" dot u(z) + bold(l) dot e(z). $)
把（8.44）代入（8.45）得闭环观测器方程：
#eqc($ hat(bold(x))(z) = (bold(I) - z^(-1) dot (bold(A)_"ESO" - 1/b_0 dot bold(b)_"ESO" dot bold(k)^T bold(1)))^(-1) dot bold(l) dot e(z), $)
最后代回（8.44）：
#eqn("8.46", $ u(z) = underbrace((1/b_0 dot mat(k_1, dots, k_N, 1) dot (bold(I) - z^(-1) dot (bold(A)_"ESO" - 1/b_0 dot bold(b)_"ESO" dot bold(k)^T bold(1)))^(-1) dot bold(l)), C_"FB"(z)) dot e(z). $)
式（8.46）是使用与（8.29）为基于输出 ADRC 推导的完全相同传递函数 $C_"FB"(z)$ 的控制律，因此可表为
#eqn("8.47", $ u(z) = C_"FB"(z) dot e(z) quad "其中" quad C_"FB"(z) = (sum_(i=0)^N beta_i z^(-i))/(1 + sum_(i=1)^N alpha_i z^(-i)) dot 1/(1 - z^(-1)). $)
因此（8.46）中的 $alpha$ 与 $beta$ 系数可在基于输出变体的参考材料附录 A.6（具体为表 A.6.2 与 A.6.3）中找到。

#fig("8.11", [离散时间基于误差的 ADRC，传递函数形式], fig-8-11())

如图 8.11 所示，这种基于误差的 ADRC 形式只需一个传递函数，等价于其 6.4 节引入的连续时间对应。因此从基于输出 ADRC 的离散时间传递函数形式出发，只需省略前置滤波器即可容易地转为基于误差形式。所得图 8.11 中的“教科书”控制回路是实际数字控制工程常用作起点的结构，因此也应被理解为邀请读者针对具体应用需求定制该结构。最显著的是可加入用户定义的参考信号前置滤波器，以真正二自由度意义塑造控制回路动态，如 6.4 节已讨论。

#h3[8.4.3 双反馈传递函数形式]

离散时间 ADRC 双反馈传递函数形式的等价物也可为基于误差 ADRC 推导。再次从观测器（8.43）的 $z$ 变换开始：
#eqc($ hat(bold(x))(z) = z^(-1) dot bold(A)_"ESO" dot hat(bold(x))(z) - z^(-1) dot bold(b)_"ESO" dot u_"lim"(z) + bold(l) dot e(z), $)
解出 $hat(bold(x))(z)$ 得
#eqc($ hat(bold(x))(z) = (bold(I) - z^(-1) bold(A)_"ESO")^(-1) dot (-z^(-1) dot bold(b)_"ESO" dot u_"lim"(z) + bold(l) dot e(z)), $)
把它代入基于误差控制器（8.42）的 $z$ 变换 $u(z) = 1/b_0 mat(k_1, dots, k_N, 1) dot hat(bold(x))(z)$，得到控制律：
#eqn("8.48", $ u(z) = underbrace(-z^(-1)/b_0 dot mat(k_1, dots, k_N, 1) dot (bold(I) - z^(-1) bold(A)_"ESO")^(-1) dot bold(b)_"ESO", C_("FB" u)(z)) dot u_"lim"(z) \
quad + underbrace(1/b_0 dot mat(k_1, dots, k_N, 1) dot (bold(I) - z^(-1) bold(A)_"ESO")^(-1) dot bold(l), C_("FB" y)(z)) dot e(z). $)
这意味着可用基于输出对应（8.37）中相同的两个传递函数 $C_("FB" y)(z)$ 与 $C_("FB" u)(z)$ 简写控制律（8.48）：
#eqn("8.49", $ u(z) = C_("FB" y)(z) dot e(z) + C_("FB" u)(z) dot u_"lim"(z), $)
其中
#eqc($ C_("FB" y)(z) = (sum_(i=0)^N beta_i z^(-i))/(1 + sum_(i=1)^(N+1) alpha_i z^(-i)) quad "与" quad C_("FB" u)(z) = z^(-1) dot (sum_(i=0)^N gamma_i z^(-i))/(1 + sum_(i=1)^(N+1) alpha_i z^(-i)). $)
图 8.12 中（8.49）的可视化便于与图 8.8 中基于输出对应比较。为清楚表明使用的是基于输出变体的完全相同传递函数，尽管现在输入该传递函数的是控制误差 $e$，我们仍沿用记号 $C_("FB" y)(z)$。

#fig("8.12", [离散时间基于误差的 ADRC 双反馈传递函数表示的控制回路], fig-8-12())

利用 8.3 节相同思想可得到高效实现。利用 $C_("FB" y)(z)$ 与 $C_("FB" u)(z)$ 的公分母，控制律（8.49）可写成：
#eqn("8.50", $ u(z) = ((sum_(i=0)^N beta_i z^(-i)) dot e(z) + z^(-1) dot (sum_(i=0)^N gamma_i z^(-i)) dot u_"lim"(z))/(1 + sum_(i=1)^(N+1) alpha_i z^(-i)). $)
对（8.50）使用（转置）直接 II 型，可将运行时所需存储变量（延迟）数降至最少，一阶与二阶情形如图 8.13 所示。

#fig("8.13", [一阶与二阶离散时间基于误差的 ADRC 双反馈传递函数表示的最小占用形式], image("../figures/fig8.13.svg", width: 90%))

由于所有系数 $alpha$、$beta$、$gamma$ 不变，可从附录 A.7 双反馈基于输出 ADRC 的表格获得。现在用一个共同“烹饪配方”结束关于三种离散时间基于误差 ADRC 变体的小节。

#recipe([离散时间基于误差的 ADRC], [
  要以 (a) 状态空间、(b) 传递函数或 (c) 双反馈传递函数形式之一实现并整定离散时间基于误差的 ADRC，须执行以下步骤：
  #dlist((
    ([1.], [*对象建模*：确定对象模型的阶次 $N$ 与增益参数 $b_0$。]),
    ([2.], [*控制器与观测器整定*：带宽参数化时整定参数为 $omega_"CL"$ 与 $k_"ESO"$。连同采样间隔 $T_s$ 与对象增益 $b_0$，须把这些值代入特定形式所需系数的相应方程：状态空间形式用表 A.5.1（控制器与观测器增益）与表 A.5.2（观测器矩阵/向量元素）；传递函数形式用表 A.6.2 或 A.6.3（对应表 A.6.1 所列传递函数）；双反馈传递函数形式用表 A.7.2 或 A.7.3（对应表 A.7.1 所列双反馈传递函数）。]),
    ([3.], [*实现*：状态空间形式用控制律（8.42）与观测器（8.43），如图 8.10；传递函数形式用控制律（8.47），如图 8.11；双反馈传递函数形式用控制律（8.49），如图 8.12，或采用图 8.13 所示高效实现（8.50）。]),
    ([4.], [*定制*：在状态空间与双反馈传递函数形式中，可向控制回路加入任意控制信号限幅附加块（分别如图 8.10 与 8.12），无需进一步抗积分饱和措施。基于误差的 ADRC 还可方便地结合自定义前置滤波器以塑造参考跟踪动态，如 6.4.2 节所述、图 6.16 连续时间情形所示。]),
  ))
])

作为附录的一部分，三种离散时间基于误差 ADRC 形式的方程再次汇总于附录 A.8。

#h2[8.5 总结与展望]

本章涵盖离散时间 ADRC 的三种形式，它们都可为基于输出与基于误差 ADRC 发展——参见表 8.1。每种方法具有不同特性集：
#dlist((
  ([1.], [*状态空间*：用零阶保持离散化与当前观测器方法得到的形式，是第 3 章引入的连续时间线性 ADRC 的离散时间对应。]),
  ([2.], [*传递函数*：基于状态空间方程的 $z$ 变换，推导把参考信号与测量对象输出联系到更新控制信号的离散时间传递函数。推导中移除控制器输出的内反馈路径。虽在抗积分饱和措施方面灵活性较低，仍可实现简单形式的积分饱和保护：为此从反馈控制器传递函数中提取了累加器。这是 4.2 节连续时间传递函数表示的离散时间对应，代表控制工程实践中常见的结构。]),
  ([3.], [*双反馈传递函数*：保留（通常限幅的）前一控制器输出的反馈路径，该变体基于反馈路径中两个传递函数，复现状态空间形式的精确行为，同时可实现三种方法中最低的计算量。]),
))

#tab("8.1", [本章引入的基于输出与基于误差 ADRC 的离散时间形式及其所在位置], fig-8-table1(), breakable: false)

对采样频率高的实现（例如电力电子应用），特定控制器变体的运行时成本不仅可能明显，甚至可能成为瓶颈。因此在表 8.2 中比较离散时间基于输出 ADRC 变体的计算量。

若强调跟踪性能，或希望用参考信号路径中的自定义前置滤波器实现真正二自由度设计，应考虑基于误差的 ADRC 变体。在基于输出 ADRC 中，跟踪与扰动抑制动态相互耦合。它对多数具有固定、分段常值或缓慢变化设定值的应用提供良好的开箱性能，因为整定为临界阻尼控制回路响应。

#tab("8.2", [本章发展的三种离散时间选择具有不同占用。给出 $N = 1, 2, N$ 阶基于输出 ADRC 在运行时可预期的计算成本（乘法、加法与存储变量；不含可选限幅器的成本）。为公平比较，两种传递函数方法均以直接 II 型实现为基础。最优值突出显示。双反馈变体在运算数与存储变量数两方面结合了有利性质], fig-8-table2())

#h3[下一步]

本章选择并推导了若干基本离散时间 ADRC 变体。接下来三章基于这些结果展示在实际场景中实现 ADRC 的多个方面。
#blist((
  [第 9 章描述可进一步促进 ADRC 成功部署、从而帮助弥合理论—实践鸿沟的各种特性。],
  [第 10 章支持从方程到实际软件实现的过渡，包括基于模型与手写源代码实现。],
  [第 11 章记录上述离散时间 ADRC 在实际应用例子中的使用，展示制作的“烹饪配方”在应用于需要实际硬件实现的真实控制问题时的表现。],
))

#h2[参考文献]
// 本章参考文献（按原文编号，与第 7 章为独立列表）
#let dt-refs = (
  [Franklin, G.F., Powell, D., Workman, M.L.: Digital Control of Dynamic Systems, 3rd edn. Addison-Wesley Longman Publishing, Boston, MA, USA (1997)],
  [Miklosovic, R., Radke, A., Gao, Z.: Discrete implementation and generalization of the extended state observer. In: Proceedings of the American Control Conference, pp. 2209–2214 (2006). https://doi.org/10.1109/ACC.2006.1656547],
  [Herbst, G., Madonski, R.: Tuning and implementation variants of discrete-time ADRC. Control Theory Technol. 21, 72–88 (2023). https://doi.org/10.1007/s11768-023-00127-0],
  [Herbst, G.: Transfer function analysis and implementation of active disturbance rejection control. Control Theory Technol. 19, 19–34 (2021). https://doi.org/10.1007/s11768-021-00031-5],
  [Peng, Y., Vrančič, D., Hanus, R.: Anti-windup, bumpless, and conditioned transfer techniques for PID controllers. IEEE Control. Syst. Mag. 16(4), 48–57 (1996). https://doi.org/10.1109/37.526915],
  [Åström, K.J., Hägglund, T.: Advanced PID Control. International Society of Automation, New York (2006)],
  [Herbst, G.: A minimum-footprint implementation of discrete-time ADRC. In: Proceedings of the European Control Conference, pp. 107–112 (2021). https://doi.org/10.23919/ECC54610.2021.9655120],
  [Oppenheim, A., Schafer, R.: Discrete-Time Signal Processing, 3rd edn. Prentice Hall, New York (2010)],
)
#for (i, r) in dt-refs.enumerate() {
  block(above: 0.26em, below: 0.26em)[
    #grid(columns: (auto, 1fr), column-gutter: 0.5em, align: (right + top, left + top), [#(i + 1).],
      [#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.3pt)
       #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
       #r])
  ]
}
