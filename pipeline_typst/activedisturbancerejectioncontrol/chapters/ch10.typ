#import "../template.typ": *
#import "../figures.typ": *
#import "refs_data.typ": *

#let codelisting(num, caption, body) = block(
  width: 100%,
  breakable: true,
  above: 0.85em,
  below: 0.85em,
)[
  #block(width: 88%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #set text(size: 9.3pt, fill: luma(45))
    #text(weight: "bold")[代码清单 #num]　#caption
  ]
  #v(0.3em)
  #block(
    width: 100%,
    fill: luma(247),
    stroke: 0.4pt + luma(200),
    inset: (x: 7pt, y: 6pt),
    radius: 1.5pt,
    breakable: true,
  )[
    #set par(first-line-indent: 0pt, leading: 0.62em, justify: false)
    #show raw.where(block: true): set text(font: ("Consolas", "Noto Sans SC"), size: 7.5pt)
    #body
  ]
]

#h1[第 10 章　软件实现]
#block(width: 100%)[
  #set par(first-line-indent: 0pt, leading: 0.78em)
  #set text(size: 9.4pt, fill: luma(55))
  #text(font: sans, weight: "bold", size: 9.4pt, fill: accent)[摘要]　本书的“烹饪配方”旨在为自定义 ADRC 实现提供指引与鼓励。为展示从原理到实践的转变可基于前面各章结果立即实现，本章以软件形式实现离散时间变体：既用基于模型的环境，也用手写 C 语言编程。
]

#h2[10.1 MATLAB/Simulink 中的实现]

MATLAB/Simulink#footnote[MATLAB 与 Simulink 是 The MathWorks, Inc. 的注册商标。]在工业界与学术界都广泛使用，提供特别适合控制系统设计、分析与实现的编程与仿真环境。本书后面附录 B 将讨论 Simulink 现有 ADRC 方案。不过本节要展示的是：自定义 Simulink ADRC 实现可以直截了当地创建，并鼓励读者自己动手。

利用本书给出的框图与方程（尤其是附录 A 中 ADRC 变体的精简汇编），在 Simulink 这类基于模型的环境中自行实现 ADRC 是直接的任务。我们通过实现 5.2 节二阶示例的控制回路来演示，这次采用 8.1 节引入、并在附录 A.5 中精简总结的离散时间状态空间 ADRC 变体。基于模型的 ADRC 实现由以下部分组成：

• 离散时间控制律（A.5.1）；

• 8.1 节推导的离散时间观测器（A.5.2）；

• 9.1 节讨论的控制器输出信号（幅值）限幅，包括把受限控制器输出反馈到观测器所提供的简单而有效的抗饱和保护。

#fig("10.1", [采用附录 A.5 总结的离散时间状态空间 ADRC，对 5.2 节控制回路进行自定义 Simulink 实现。所需初始化脚本见代码清单 10.1。零阶保持块与单位延迟块的采样时间参数均设为 $T_s$。含矩阵 $bold(A)_"ESO"$ 与向量 $[bold(K), 1]$ 的两个增益块必须配置为矩阵乘法。若不需要控制信号限幅，饱和块可参数化为 $plus.minus infinity$], image("../figures/fig10.1.svg", width: 96%))

#codelisting("10.1", [图 10.1 中 ADRC 实现的 MATLAB 初始化代码])[
```matlab
% 整定参数
b0 = 1; omegaCL = 2*pi*0.2; kESO = 5;
% 离散时间控制器/观测器增益，参见第 198 页表 A.5.1
Ts = 0.1;
zCL = exp(-omegaCL*Ts); zESO = exp(-kESO*omegaCL*Ts);
K = [(1-zCL)^2/Ts^2,
     (4-(1+zCL)^2)/(2*Ts)];
L = [(1-zESO^3);
     3/(2*Ts)*(1-zESO)^2*(1+zESO);
     1/Ts^2*(1-zESO)^3];
% 对 N = 2 计算 ESO 矩阵/向量 A 与 b，参见第 198 页表 A.5.2
A_ESO = [1-L(1),        Ts-L(1)*Ts,      1/2*Ts^2-1/2*L(1)*Ts^2; ...
        -L(2),          1-L(2)*Ts,       Ts-1/2*L(2)*Ts^2; ...
        -L(3),          -L(3)*Ts,        1-1/2*L(3)*Ts^2];
B_ESO = [1/2*b0*Ts^2 - 1/2*L(1)*b0*Ts^2; ...
         b0*Ts-1/2*L(2)*b0*Ts^2; ...
         -1/2*L(3)*b0*Ts^2];
```
]

从图 10.1 可见，所得 ADRC 块是图 A.5.1 的直接复现。饱和块必须按允许的控制信号输出范围（$u_min$ 与 $u_max$）参数化。标量、向量与矩阵增益块利用变量 `b0`（标量，关键增益参数，须由对象建模获得）、`K`（包含控制器增益 $bold(k)^T$ 的行向量）、`L`（观测器增益 $bold(l)$ 的列向量）、`A_ESO`（观测器系统矩阵 $bold(A)_"ESO"$）与 `B_ESO`（列向量，观测器输入增益 $bold(b)_"ESO"$）。

由 ADRC 整定参数建立所需矩阵与向量的初始化脚本见代码清单 10.1。用户自定义值为关键增益参数 $b_0$、两个带宽整定参数 $omega_"CL"$ 与 $k_"ESO"$ 以及采样间隔 $T_s$。随后控制器与观测器增益 $bold(k)^T$、$bold(l)$ 以及观测器矩阵/向量 $bold(A)_"ESO"$、$bold(b)_"ESO"$ 会自动按阶次 $N = 2$ 的表 A.5.1 与 A.5.2 精确计算。

#h2[10.2 C 语言中的实现]

实现离散时间 ADRC 的第二个重要选择是手写源代码。这里使用 C 编程语言——嵌入式系统的通用语言，可面向几乎所有可用处理器或微控制器平台。

#h3[10.2.1 状态空间形式]

第一个例子展示附录 A.5 总结的离散时间状态空间 ADRC 如何用 C 源代码实现，并关注第 9 章讨论的实践问题。图 A.5.1 所示 $N = 1$ 的 ADRC 结构的一种可能实现包含以下步骤。

*数据结构*：首先声明保存控制器参数与内部状态变量的数据结构。检查 $N = 1$ 的（A.5.1）与（A.5.2）可知，需要两个状态变量（对应 $hat(x)_1$ 与 $hat(x)_2$）和十个系数（控制器与观测器增益、$b_0$、观测器矩阵/向量元素）。用一个结构体完成，如代码清单 10.2 所示，并包含控制器输出限幅参数。用户须实例化该结构体并把实例传给下面实现的 C 函数。当然，也可以采用把系数与状态变量分开的更精细方法。

#codelisting("10.2", [一阶 ADRC 离散时间状态空间实现：保存控制器参数与状态的组合数据结构定义])[
```c
struct ADRC1_SS
{
  /* 状态空间矩阵 A 与向量 b 的系数 */
  double AESO11, AESO12, AESO21, AESO22, bESO1, bESO2;
  /* 控制器与观测器增益、关键增益参数 */
  double k1, l1, l2, b0;
  /* 控制信号限幅参数 */
  double u_min, u_max;
  /* 观测器状态变量 */
  double x1, x2;
};
```
]

*参数整定*：控制器与观测器增益可用带宽参数化求得，如表 A.5.1 所列。据此可按表 A.5.2 计算观测器矩阵/向量元素。因此实现一个 C 函数，根据整定值 $omega_"CL"$、$k_"ESO"$ 以及 $b_0$、$T_s$ 计算系数。把所得代码清单 10.3 与表格对照，可以确认给定方程确实可以相当直接地转换为 C 源代码。

#codelisting("10.3", [一阶 ADRC 离散时间状态空间实现：使用带宽参数化初始化系数值])[
```c
void ADRC1_SS_init_coefficients(struct ADRC1_SS * const adrc,
    double Tsample, double b0, double omegaCL, double kESO)
{
  /* z 域中用于极点配置的位置 */
  double zCL = exp(-omegaCL*Tsample);
  double zESO = exp(-kESO*omegaCL*Tsample);

  /* 控制器与观测器增益，参见表 A.5.1（第 198 页） */
  adrc->k1 = (1.0 - zCL) / (Tsample);
  adrc->b0 = b0;
  adrc->l1 = 1.0 - zESO*zESO;
  adrc->l2 = (1.0 - zESO)*(1.0 - zESO) / Tsample;

  /* 观测器矩阵 AESO 与向量 bESO，参见表 A.5.2（第 198 页） */
  adrc->AESO11 = 1.0 - adrc->l1;
  adrc->AESO12 = Tsample*(1.0 - adrc->l1);
  adrc->AESO21 = -adrc->l2;
  adrc->AESO22 = 1.0 - Tsample*adrc->l2;
  adrc->bESO1 = b0*Tsample*(1.0 - adrc->l1);
  adrc->bESO2 = -b0*Tsample*adrc->l2;
}
```
]

*控制律与观测器更新*：为理解控制律的实现，我们把 $N = 1$ 的图 A.5.1 重绘为图 10.2，引入所需状态变量（$x_1$ 与 $x_2$）。为缩短所得代码，引入了若干中间变量（此处命名为 `f1` 与 `f2`）。这些值通过状态反馈控制律反馈，并且更新状态变量（即单位延迟的存储变量）也需要它们。图 10.2 把所需源代码各行与其在框图中的来源联系起来。如 9.1 节所述，每个实用控制器都应限制输出并具备抗饱和措施。因此给控制器增加输出幅值限幅，这在框图中已可见。用于计算新受限控制器输出值的 C 函数见代码清单 10.4。

#fig("10.2", [一阶离散时间 ADRC 状态空间形式框图，含输出幅值限幅块，并标出控制器输出方程与内部更新方程的一种可能实现所对应的 C 源代码行], image("../figures/fig10.2.svg", width: 96%))

#codelisting("10.4", [一阶 ADRC 离散时间状态空间实现：计算新的受限控制器输出值并更新内部状态])[
```c
double ADRC1_SS_compute_output(struct ADRC1_SS * const adrc,
    double r, double y)
{
  /* 用当前输出测量增强内部状态变量 */
  double f1 = adrc->x1 + adrc->l1*y;
  double f2 = adrc->x2 + adrc->l2*y;

  /* 计算控制器输出并施加幅值限幅 */
  double u = (adrc->k1*(r - f1) - f2) / adrc->b0;
  double u_lim = (u > adrc->u_max) ? adrc->u_max
      : ((u < adrc->u_min) ? adrc->u_min : u);

  /* 为下一时间步准备内部状态变量 */
  adrc->x1 = adrc->AESO11*f1 + adrc->AESO12*f2 + adrc->bESO1*u_lim;
  adrc->x2 = adrc->AESO21*f1 + adrc->AESO22*f2 + adrc->bESO2*u_lim;
  return u_lim;
}
```
]

*定制*：为增加从 $y$ 和/或 $u$ 的非零初始条件启用控制器的能力，实现 9.2 节讨论的直接初始化策略，以确保无扰切换。所得函数见代码清单 10.5。

#codelisting("10.5", [一阶 ADRC 离散时间状态空间实现：为从手动模式无扰切换到稳定状态 $r = y$ 初始化内部状态，参见 9.2 节])[
```c
void ADRC1_SS_init_states(struct ADRC1_SS * const adrc,
    double y, double u_initial)
{
  /* 状态 x1：使用对象输出测量值，减去 l1*y 项 */
  adrc->x1 = y - adrc->l1*y;
  /* 状态 x2：实现无扰切换的总扰动，减去 l2*y */
  adrc->x2 = -adrc->b0*u_initial - adrc->l2*y;
}
```
]

至此完成一阶离散时间 ADRC 状态空间形式示例实现。该实现的使用者须：

• 实例化代码清单 10.2 的数据结构；

• 调用代码清单 10.3 的函数初始化系数（“整定控制器”）；

• 在无扰启用控制器前，用代码清单 10.5 的函数初始化内部状态变量；

• 周期性（每个 $T_s$ 一次）调用代码清单 10.4 的更新函数，由最近测量的对象输出计算下一控制器输出，再把控制器输出馈给用户应用中的执行器。

#h3[10.2.2 双反馈传递函数形式]

第二个例子展示如何把传递函数形式 ADRC 从框图转为 C 源代码。选择图 A.7.2 中 $N = 1$ 最小占用实现的双反馈传递函数形式，按以下步骤实现。

*数据结构*：检查图 A.7.2 可知需要两个状态变量（对应两个单位延迟块）与七个系数。与前一例子类似，用一个结构体保存参数与内部状态变量。结果见代码清单 10.6，同样包含控制器输出限幅参数。

#codelisting("10.6", [一阶 ADRC 离散时间双反馈传递函数实现：保存控制器参数与状态的组合数据结构定义])[
```c
struct ADRC1_DFTF
{
  /* 离散时间传递函数系数 */
  double alpha1, alpha2, beta0, beta1, gamma0, gamma1, k1_b0;
  /* 控制信号限幅参数 */
  double u_min, u_max;
  /* 状态变量 */
  double x1, x2;
};
```
]

*参数整定*：传递函数系数值可用带宽参数化求得，如表 A.7.2 所列。代码清单 10.7 中的 C 函数根据整定值 $omega_"CL"$、$k_"ESO"$ 以及 $b_0$、$T_s$ 计算这些系数。再次与表 A.7.2 对照可知，给定方程可以轻松转换为 C 源代码。

#codelisting("10.7", [一阶 ADRC 离散时间双反馈传递函数实现：使用带宽参数化初始化系数值])[
```c
void ADRC1_DFTB_init_coefficients(struct ADRC1_DFTF * const adrc,
    double Tsample, double b0, double omegaCL, double kESO)
{
  double zCL = exp(-omegaCL*Tsample);
  double zESO = exp(-kESO*omegaCL*Tsample);

  /* 带宽参数化系数值，参见表 A.7.2（第 203 页） */
  adrc->alpha1 = -2.0*zESO;
  adrc->alpha2 = zESO*zESO;
  adrc->beta0 = (zCL*zESO*zESO-2.0*zESO-zCL+2.0)/(b0*Tsample);
  adrc->beta1 = (2.0*zCL*zESO-2.0*zCL*zESO*zESO+zESO*zESO-1.0)/(b0*Tsample);
  adrc->gamma0 = zCL*zESO*zESO-2.0*zESO+1.0;
  adrc->gamma1 = zESO*zESO*(1.0-zCL);
  adrc->k1_b0 = (1 - zCL)/(b0*Tsample);
}
```
]

*控制律*：实现实际控制律时要自上而下梳理图 A.7.2，包括更新两个状态变量（单位延迟块），此处命名为 `x1` 与 `x2`。引入一个中间变量——此处命名为 `f`——它通过 $alpha$ 系数反馈，也很有用。为更好帮助理解从框图到编程语言的转换过程，图 10.3 给出标有 C 源代码行的框图。控制器输出已加入幅值限幅。用于计算控制器输出值的 C 函数见代码清单 10.8。

#fig("10.3", [一阶离散时间 ADRC 最小占用双反馈传递函数形式框图（来自图 A.7.2，现含输出幅值限幅块），并标出实现控制器输出与内部更新方程所需的 C 源代码行], image("../figures/fig10.3.svg", width: 96%))

#codelisting("10.8", [一阶 ADRC 离散时间双反馈传递函数实现：计算新的受限控制器输出值并更新内部状态，如图 10.3 所示])[
```c
double ADRC1_DFTF_compute_output(struct ADRC1_DFTF * const adrc,
    double r, double y)
{
  /* 计算（未受限）控制器输出 */
  double f = adrc->x1 - adrc->beta0*y;
  double u = adrc->k1_b0*r + f;

  /* 对控制器输出施加幅值限幅 */
  double u_lim = (u > adrc->u_max) ? adrc->u_max
      : ((u < adrc->u_min) ? adrc->u_min : u);

  /* 更新内部状态（单位延迟） */
  adrc->x1 = adrc->x2 - adrc->alpha1*f - adrc->beta1*y + adrc->gamma0*u_lim;
  adrc->x2 = adrc->gamma1*u_lim - adrc->alpha2*f;
  return u_lim;
}
```
]

*定制*：为从 $y$ 和/或 $u$ 的非零初始条件无扰启用控制器，此处同样应用 9.2 节的直接初始化策略，得到代码清单 10.9。

#codelisting("10.9", [一阶 ADRC 离散时间双反馈传递函数实现：为从手动模式无扰切换初始化内部状态])[
```c
void ADRC1_DFTF_init_states(struct ADRC1_DFTF * const adrc,
    double y, double u_initial)
{
  /* 为无扰切换初始化状态，参见 9.2 节 */
  double f = u_initial - adrc->k1_b0*y;
  adrc->x2 = adrc->gamma1*u_initial - adrc->alpha2*f;
  adrc->x1 = adrc->x2 - adrc->alpha1*f - adrc->beta1*y
      + adrc->gamma0*u_initial;
}
```
]

至此完成本实现。从用户角度看，该实现的使用方式与 10.2.1 节状态空间形式完全相同。使用这些函数需要：

• 实例化代码清单 10.6 的数据结构；

• 调用代码清单 10.7 的函数初始化系数（=整定控制器）；

• 在无扰启用控制器前，用代码清单 10.9 的函数初始化内部状态变量；

• 周期性（每个采样间隔 $T_s$ 一次）调用代码清单 10.8 的更新函数，由最近测量的对象输出计算下一控制器输出。所得控制器输出随后必须馈给用户应用的执行器。
