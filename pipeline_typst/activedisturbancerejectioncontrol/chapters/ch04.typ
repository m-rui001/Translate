#import "../template.typ": *
#import "../figures.typ": *

#h1[第 4 章　时域与频域之间]
#block(width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #set text(size: 9.4pt, fill: luma(55))
  #text(font: sans, weight: "bold", size: 9.4pt, fill: accent)[摘要]　本章把 ADRC 置于已有线性控制系统领域的语境中加以解读。首先用现有状态空间控制方法诠释 ADRC；其次转向频域——实际控制工程的很大一部分都在频域中进行。从频域视角分析和理解 ADRC，能更容易地从 PID 控制器世界迁移过来。
]

#h2[4.1 作为状态空间控制器的 ADRC]

第 3 章已经看到，构成本书所有控制器核心的 ADRC 变体只由线性系统理论中众所周知的工具组成：观测器、状态反馈与扰动补偿。因此本节要精确揭示它与“经典”状态空间控制的联系。

#h3[带扰动补偿的状态反馈控制]

为引入基于观测器的带扰动补偿状态反馈控制这一“教科书”方法，考虑一个对象的状态空间描述，其输出 $y$、输入 $u$ 与输入扰动 $d$ 均为标量：
#eqn("4.1", $ dot(bold(x))(t) = bold(A) dot bold(x)(t) + bold(b) dot u(t) + bold(e) dot d(t), quad y(t) = bold(c)^T dot bold(x)(t). $)
假设不可测扰动 $d(t)$ 背后的动态可由如下方程描述#footnote[式（4.2）中的下标“d”指本节的扰动 $d$。在本书后面 8.1 节，该下标将改用于离散时间值；请勿混淆。]：
#eqn("4.2", $ dot(bold(x))_d(t) = bold(A)_d dot bold(x)_d(t), quad d(t) = bold(c)_d^T dot bold(x)_d(t). $)
这两个方程可合并为扩张的过程描述：
#eqn("4.3", $ mat(dot(bold(x))(t); dot(bold(x))_d(t)) = mat(bold(A), bold(e) dot bold(c)_d^T; 0, bold(A)_d) dot mat(bold(x)(t); bold(x)_d(t)) + mat(bold(b); 0) dot u(t), quad y(t) = mat(bold(c)^T, 0) dot mat(bold(x)(t); bold(x)_d(t)). $)
假设只有对象输出 $y(t)$ 可测，现在为经扰动模型扩张的过程模型建立全阶龙伯格观测器，以作为状态反馈控制的基础：
#eqn("4.4", $ mat(dot(hat(bold(x)))(t); dot(hat(bold(x)))_d(t)) = underbrace(mat(bold(A), bold(e) dot bold(c)_d^T; 0, bold(A)_d), bold(A)_o) dot mat(hat(bold(x))(t); hat(bold(x))_d(t)) + underbrace(mat(bold(b); 0), bold(b)_o) dot u(t) + bold(k)_o dot (y(t) - underbrace(mat(bold(c)^T, 0), bold(c)_o^T) dot mat(hat(bold(x))(t); hat(bold(x))_d(t))). $)
观测器（4.4）内部的反馈增益为 $bold(k)_o$。利用对象状态的估计 $hat(bold(x))(t)$ 与扰动发生器模型的估计状态 $hat(bold(x))_d(t)$，现在可按如下方式实现状态反馈控制律：
#eqn("4.5", $ u(t) = k_s dot r(t) - bold(k)_c^T dot hat(bold(x))(t) - bold(k)_d^T dot hat(bold(x))_d(t). $)
整个控制回路如图 4.1 所示，其中控制器（4.5）包含如下要素：
#blist((
  [*状态反馈*：以增益向量 $bold(k)_c^T$ 反馈估计状态 $hat(bold(x))(t)$，按期望的闭环动态移动对象极点，闭环动态由 $bold(A) - bold(b) bold(k)_c^T$ 的特征值决定。],
  [*静态增益补偿*：为保证稳态时 $r = y$，必须按式（4.6）把 $k_s$ 设为回路增益的倒数：
    #eqc($ k_s = - (bold(c)^T dot (bold(A) - bold(b) bold(k)_c^T)^(-1) dot bold(b))^(-1). $)],
  [*扰动补偿*：通过 $bold(k)_d^T$ 反馈 $hat(bold(x))_d(t)$，补偿扰动 $d(t)$ 对对象的影响。把式（4.5）代入（4.1）可知，若能准确估计且能达到 $bold(b) dot bold(k)_d^T = bold(e) dot bold(c)_d^T$，扰动可被完全抑制。],
))

#fig("4.1", [标量输入/输出信号的基于观测器状态反馈控制回路一般结构。观测器用扰动 $d$ 的模型加以扩张。状态反馈包含一条以 $bold(k)_d$ 进行扰动补偿的通路，以及一条以 $bold(k)_c$ 反馈对象估计状态的通路], fig-4-1())

#h3[与线性 ADRC 的比较]

现在已经掌握所有事实，可把 ADRC 与带扰动补偿的基于观测器状态反馈控制的一般方法作详细比较。
#blist((
  [*扰动发生器模型*：式（3.9）中 ADRC 的扰动模型是总扰动 $f(t)$ 的一个未知常值，因此 $hat(bold(x))_d(t)$ 只包含一个标量。若相应地令 $d(t) = f(t)$ 且 $hat(bold(x))_d(t) = hat(x)_d(t) = hat(f)(t)$，则扰动发生器模型（4.2）为
    #eqn("4.7", $ bold(A)_d = mat(0), quad bold(c)_d^T = mat(1). $)],
  [*对象模型*：比较式（4.4）与（3.9）中的相应元素，得到对象（4.1）的 $bold(A)$、$bold(b)$、$bold(c)^T$：
    #eqn("4.8", $ bold(A) = mat(0_((N-1) times 1), bold(I)_((N-1) times (N-1)); 0, 0_(1 times (N-1))), quad bold(b) = mat(0_((N-1) times 1); b_0), quad bold(c)^T = mat(1, 0_(1 times (N-1))). $)
    此外，利用式（4.7）的值，可从（4.4）读出 $bold(e)$：
    #eqn("4.9", $ bold(e) = mat(0_((N-1) times 1); 1). $)],
  [*控制律*：比较式（3.15）中 ADRC 的控制律与（4.5），得到
    #eqn("4.10", $ k_s = k_1/b_0, quad bold(k)_c^T = 1/b_0 dot bold(k)^T = 1/b_0 dot mat(k_1, dots, k_N)^T, quad bold(k)_d^T = k_d = 1/b_0. $)],
))

至此我们确定了对象与扰动发生器模型的值，并看到控制律在结构上完全吻合。现在确认一般控制律（4.5）中的增益整定会给出式（4.10）所得结果。
#blist((
  [*状态反馈增益*：必须选择控制器增益 $bold(k)_c^T$ 以达到 $bold(A) - bold(b) bold(k)_c^T$ 的期望特征值。除输入增益 $b_0$ 外，式（4.8）与（3.17）完全相同。忽略 $b_0$，整定 $bold(k)_c^T$ 恰好对应于 3.2.1 节所述步骤。瞄准相同的特征值（例如采用带宽参数化）将因此给出相同的增益。现在补偿被忽略的输入增益 $b_0$，其效果与 ADRC 的对象增益求逆因子 $1\/b_0$ 相同。因此可确认结果：
    #eqn("4.11", $ bold(k)_c^T = 1/b_0 dot bold(k)^T = 1/b_0 dot mat(k_1, dots, k_N). $)],
  [*静态增益补偿*：把式（4.8）与（4.11）代入（4.6），得到补偿内环增益所需的 $k_s$：
    #eqc($ k_s = - (mat(1, 0_(1 times (N-1))) dot (mat(0_((N-1) times 1), bold(I)_((N-1) times (N-1)); 0, 0_(1 times (N-1))) - mat(0_((N-1) times 1); b_0) dot 1/b_0 dot mat(k_1, dots, k_N)^T)^(-1) dot mat(0_((N-1) times 1); b_0))^(-1). $)
    化简此式即确认式（4.10）的结果：
    #eqn("4.12", $ k_s = k_1/b_0. $)],
  [*扰动补偿增益*：如上所述，若观测器提供状态 $hat(bold(x))_d(t)$ 的准确估计，则在满足如下条件时可完全补偿扰动 $d(t)$：
    #eqc($ bold(b) dot bold(k)_d^T = bold(e) dot bold(c)_d^T, quad "即" quad mat(0_((N-1) times 1); b_0) dot k_d = mat(0_((N-1) times 1); 1) dot 1. $)
    因此可确认由式（4.10）比较得到的值：
    #eqn("4.13", $ k_d = 1/b_0. $)],
))

既然利用（4.7）与（4.8）也已确立观测器（4.4）中扩张对象模型的完全等价，显然用同样方法（如带宽参数化）整定观测器增益 $bold(k)_o$ 将得到与 3.2.2 节所述 ADRC 观测器整定相同的结果，即 $bold(k)_o = bold(l)$ 成立。

#h3[讨论]

现在我们已经把线性 ADRC 追溯到带扰动补偿的“经典”基于观测器的状态反馈控制，并确立了完全的结构等价性。这意味着什么？ADRC 是否不过是某种特定参数选择，并无新意？

既是也不是。与线性控制系统中众所周知的方法结构等价，意味着所有分析稳定性与性能的方法都可应用于 LADRC，这是好消息。然而，指出 LADRC 归结为一种参数选择，却忽视了它的要点。这就好比声称 PID 控制器不过是传递函数（在拉普拉斯域中）的一种参数选择。这在技术上没错，但 ADRC 主要的哲学差异在于这些参数如何获得。在经典状态反馈控制中，观测器配备了尽可能准确的对象模型；而 ADRC 则有意对积分器链模型作出（错误）假设，无论对象实际行为如何。这大大简化了对象建模，代表了对既有的基于模型的控制学派的背离#footnote[在第 7 章关于 ADRC 的历史与文献综述中，我们将指出正是这一事实被视为真正的“范式转变”，也是 ADRC 的关键卖点之一。]。

最后还要提到，对 ADRC 而言，扰动发生器模型不必总是简单到常值扰动。不过这是一个非常合理的默认选择，其结构对应于任何带积分分量的经典控制器（如 PI、PID 或纯 I 控制器）的扰动抑制能力。更精细的扰动模型是可能的，第 7 章将讨论其中一些例子。例如，当试图完全抑制正弦扰动时可能就需要它们。本章提供的洞见应作为起点，用以针对具体应用定制带专用扰动发生器模型的 ADRC。

#h2[4.2 传递函数表示]

前面 4.1 节看到了线性 ADRC 如何根植于成熟的状态空间控制系统世界。既然我们把 ADRC 定位为旨在驰骋于 PI 与 PID 控制器领域的实用工具，就希望提供从经典控制工程视角理解 ADRC 的手段，而这通常涉及频域处理。为此，这里推导传递函数表示。而且正如 4.2.2 节将展示的，只需稍加努力，ADRC 甚至可以用可实现的传递函数来表示。把这些传递函数与现有控制器作比较，能够获得对 ADRC 更深的洞见与理解，尤其对天生熟悉频域世界的控制工程师而言。并且，传递函数表示将为高效实现 ADRC 铺平道路——第 8 章后面将针对离散时间情形详细讨论。

传递函数的推导从闭环观测器动态开始。把控制律（3.15）的拉普拉斯变换代入观测器（3.16）：
#eqn("4.14", $ hat(bold(x))(s) = (s bold(I) - (bold(A) - bold(l) bold(c)^T - 1/b_0 bold(b) bold(k)^T bold(1)))^(-1) dot (k_1/b_0 bold(b) dot r(s) + bold(l) dot y(s)), $)
其中引入 4.14 中的缩写系统矩阵 $bold(A)_"CL"$ 表示闭环控制器/观测器动态：
#eqn("4.15", $ bold(A)_"CL" = bold(A) - bold(l) bold(c)^T - 1/b_0 bold(b) bold(k)^T bold(1) = mat(0_(N times 1), bold(I)_(N times N); 0, 0_(1 times N)) - mat(bold(l), 0_((N+1) times N)) - mat(0_((N-1) times N), 0; bold(k)^T, 1; 0_(1 times N), 0). $)
完整写出式（4.15）可看出，虽然它是 $(N + 1) times (N + 1)$ 矩阵，但 $bold(A)_"CL"$ 的秩不会超过 N，因为其最右列总是零：
#eqn("4.16", $ bold(A)_"CL" = mat(-l_1, 1, 0, dots, 0, 0, 0; -l_2, 0, 1, dots, 0, 0, 0; -l_3, 0, 0, dots, 0, 0, 0; dots.v, dots.v, dots.v, dots.down, dots.v, dots.v, dots.v; -l_(N-1), 0, 0, dots, 0, 1, 0; -l_N - k_1, -k_2, -k_3, dots, -k_(N-1), -k_N, 0; -l_(N+1), 0, 0, dots, 0, 0, 0). $)
现在把式（4.14）代回（3.15）的拉普拉斯变换，从方程中消去 $hat(bold(x))(s)$，即可得到控制器的传递函数：
#eqn("4.17", $ u(s) = k_1/b_0 r(s) - 1/b_0 bold(k)^T bold(1) dot (s bold(I) - bold(A)_"CL")^(-1) dot (k_1/b_0 bold(b) r(s) + bold(l) y(s)). $)
这可以用公分母多项式改写为：
#eqn("4.18", $ u(s) = (b_0 dot det(s bold(I) - bold(A)_"CL"))^(-1) dot ( (k_1 dot det(s bold(I) - bold(A)_"CL") - k_1/b_0 dot mat(bold(k)^T, 1) dot "adj"(s bold(I) - bold(A)_"CL") dot bold(b)) dot r(s) \
  quad - mat(bold(k)^T, 1) dot "adj"(s bold(I) - bold(A)_"CL") dot bold(l) dot y(s) ). $)
式（4.18）把 ADRC 控制律的两个输入（$r$ 与 $y$）在拉普拉斯域中与其输出（$u$）联系起来，可作为接下来引入的两种传递函数表示的共同起点。

#h3[4.2.1 含两个传递函数的不可实现表示]

为体现式（4.18）中 $r(s)$ 与 $y(s)$ 到 $u(s)$ 的两条不同路径，可以如下用两个传递函数给出 ADRC 的控制律，如图 4.2 所示：
#eqn("4.19", $ u(s) = C_"FB"(s) dot (C_"PF"^"NR"(s) dot r(s) - y(s)). $)
其中 $C_"FB"(s)$ 表示反馈控制器传递函数，可直接从式（4.18）读出：
#eqn("4.20", $ C_"FB"(s) = (bold(k)^T bold(1) dot "adj"(s bold(I) - bold(A)_"CL") dot bold(l))/(b_0 dot det(s bold(I) - bold(A)_"CL")). $)

#fig("4.2", [连续时间 ADRC 控制回路的传递函数表示，由反馈控制器 $C_"FB"(s)$ 与不可实现的前置滤波器 $C_"PF"^"NR"(s)$ 组成], fig-4-2())

项 $C_"FB"(s)$ 是依赖于 $bold(A)_"CL"$ 预解式的严格真传递函数。式（4.16）表明 $bold(A)_"CL"$ 的秩为 N，因为其最右列为零——当然假设控制器与观测器增益均非零。这意味着分母多项式 $det(s bold(I) - bold(A)_"CL")$ 给 $C_"FB"(s)$ 带来一个积分器极点。

从式（4.18）可提取的第二个传递函数描述作用于参考信号输入 $r(s)$ 的前置滤波器：
#eqn("4.21", $ C_"PF"^"NR"(s) = (k_1 dot det(s bold(I) - bold(A)_"CL") - k_1/b_0 dot bold(k)^T bold(1) dot "adj"(s bold(I) - bold(A)_"CL") dot bold(b))/(bold(k)^T bold(1) dot "adj"(s bold(I) - bold(A)_"CL") dot bold(l)). $)
式（4.21）中分子的阶次高于分母。非真——或不可实现——正是我们在式（4.19）、（4.21）与图 4.2 中给 $C_"PF"^"NR"(s)$ 加上上标“NR”的原因。

式（4.19）中的两个传递函数 $C_"FB"(s)$ 与 $C_"PF"^"NR"(s)$ 可写成如下形式，并且可清楚看到 $C_"PF"^"NR"(s)$ 的分母将抵消 $C_"FB"(s)$ 的零点：
#eqn("4.22", $ C_"FB"(s) = K_I/s dot (1 + sum_(i=1)^N beta_i dot s^i)/(1 + sum_(i=1)^N alpha_i dot s^i) quad "与" quad C_"PF"^"NR"(s) = (1 + sum_(i=1)^(N+1) gamma_i dot s^i)/(1 + sum_(i=1)^N beta_i dot s^i). $)
对实践最相关的情形（$N = 1$ 与 $N = 2$），式（4.22）提到的所有 $alpha$、$beta$、$gamma$ 系数与 $K_I$ 的完整细节见附录 A.2。

#h4[讨论]

LADRC 的核心回路负责其扰动抑制行为，由反馈控制器 $C_"FB"(s)$ 构成，它是一个积分器与 N 阶超前—滞后滤波器串联。对阶次 $N = 1$ 和 $N = 2$，$C_"FB"(s)$ 在结构上等价于电力电子中所谓的 2 型或 3 型控制器。它们等价于装有额外一阶或二阶低通滤波器的 PI 或 PID 控制器，而这在“经典”控制工程中正是推荐做法。本书 5.3.3 节将对 $C_"FB"(s)$ 作更详细的频域分析。

尽管 ADRC 传递函数表示的这种结构从经典控制工程来看众所周知——反馈控制器加前置滤波器以塑造回路响应——但 $C_"PF"^"NR"(s)$ 不可实现的缺点仍然存在。因此这种表示主要适用于控制回路的数学分析。出于这个原因，我们不在这里给出“烹饪配方”——这种形式的 ADRC 无法在真实世界中“烹制”。幸运的是，可以找到解决方案，将在下面给出。

#h3[4.2.2 可实现传递函数表示]

由式（4.22）明显可见，问题在于 $C_"PF"^"NR"(s)$ 分子中的 $s^(N+1)$ 项。然而，若能将其分子多项式的阶次从 $N+1$ 降到 $N$，前置滤波器就可实现。假设这是可能的，我们可用如下传递函数表示前置滤波器，它与式（4.22）仅相差省略了 $gamma_(N+1) dot s^(N+1)$ 项：
#eqn("4.23", $ C_"PF"(s) = (1 + sum_(i=1)^N gamma_i dot s^i)/(1 + sum_(i=1)^N beta_i dot s^i). $)
这正是可能的。$C_"PF"^"NR"(s)$ 的不可实现部分可用第三个传递函数旁路反馈控制器 $C_"FB"(s)$ 来实现，如图 4.3 所示——我们把 $C_"PF"^"NR"(s)$ 的实现拆分为两个传递函数 $C_"PF"(s)$ 与 $C_"FF"(s)$。现在选择新的前馈传递函数 $C_"FF"(s)$，使从 $r(s)$ 到 $u(s)$ 具有相同的传递行为：
#eqc($ C_"PF"^"NR"(s) dot C_"FB"(s) =^(!) C_"PF"(s) dot C_"FB"(s) + C_"FF"(s). $)
利用（4.23）与（4.22），得到
#eqc($ C_"FF"(s) = (C_"PF"^"NR"(s) - C_"PF"(s)) dot C_"FB"(s) = (gamma_(N+1) s^(N+1))/(1 + sum_(i=1)^N beta_i s^i) dot K_I/s dot (1 + sum_(i=1)^N beta_i s^i)/(1 + sum_(i=1)^N alpha_i s^i). $)
抵消相同项后，得到可实现 N 阶高通滤波器形式的 $C_"FF"(s)$：
#eqn("4.24", $ C_"FF"(s) = K_I dot gamma_(N+1) dot s^N/(1 + sum_(i=1)^N alpha_i s^i). $)
以同样目标也可由式（4.18）推导 $C_"FF"(s)$ 与 $C_"PF"(s)$，得到
#eqc($ C_"PF"(s) = (k_1 dot (det(s bold(I) - bold(A)_"CL") - s^(N+1)) - 1/b_0 dot bold(k)^T bold(1) dot "adj"(s bold(I) - bold(A)_"CL") dot bold(b))/(bold(k)^T bold(1) dot "adj"(s bold(I) - bold(A)_"CL") dot bold(l)) $)
以及
#eqc($ C_"FF"(s) = (k_1 dot s^(N+1))/(b_0 dot det(s bold(I) - bold(A)_"CL")). $)

总之，连续时间 ADRC 的可实现传递函数表示可由如下控制律给出：
#eqn("4.25", $ u(s) = C_"FB"(s) dot [C_"PF"(s) dot r(s) - y(s)] + C_"FF"(s) dot r(s), $)
其中
#eqc($ C_"FB"(s) = K_I/s dot (1 + sum_(i=1)^N beta_i s^i)/(1 + sum_(i=1)^N alpha_i s^i), quad C_"PF"(s) = (1 + sum_(i=1)^N gamma_i s^i)/(1 + sum_(i=1)^N beta_i s^i), $)
以及
#eqc($ C_"FF"(s) = (K_I dot gamma_(N+1) dot s^N)/(1 + sum_(i=1)^N alpha_i s^i). $)
重要的是注意，4.2.1 节式（4.22）中使用的相同 $alpha$、$beta$、$gamma$ 系数与 $K_I$ 在这里被复用于 $C_"FB"(s)$、$C_"PF"(s)$ 与 $C_"FF"(s)$——它们只是被分配到三个而非两个传递函数。从已有状态空间整定或带宽参数化获得这些系数的方程完整细节见附录 A.3。

#fig("4.3", [采用可实现传递函数的连续时间 ADRC 控制回路表示，由反馈控制器 $C_"FB"(s)$、前置滤波器 $C_"PF"(s)$ 与前馈项 $C_"FF"(s)$ 组成], fig-4-3())

#recipe([ADRC，传递函数形式], [
  要实现并整定本节推导的 ADRC 可实现传递函数形式，须执行以下步骤：
  #dlist((
    ([1.], [*对象建模*：确定对象模型的阶次 $N$ 与增益参数 $b_0$。]),
    ([2.], [*控制器与观测器整定*：采用带宽参数化时，整定参数为 $omega_"CL"$ 与 $k_"ESO"$。对一阶与二阶 ADRC，可直接把这些值代入第 194 页表 A.2.2 与表 A.2.3 所列 $K_I$ 及 $alpha, beta, gamma$ 系数的设计方程。也可由以其他方式获得的状态空间控制器与观测器增益 $bold(k)^T$ 和 $bold(l)$ 计算这些系数。]),
    ([3.], [*实现*：控制律（4.25）的结构如图 4.3 所示，由反馈控制器 $C_"FB"(s)$、前置滤波器 $C_"PF"(s)$ 与前馈项 $C_"FF"(s)$ 组成。反馈控制器 $C_"FB"(s)$ 含有一个积分器，为避免积分饱和问题，应以输出限幅实现。]),
  ))
])

所有相关方程与细节再次汇编于附录，其中不可实现与可实现传递函数表示分别见附录 A.2 与 A.3。
