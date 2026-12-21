#import "../template.typ": *

#heading(level: 1, outlined: true, bookmarked: true)[第 14 章　光学元件与关键词（补充）]

#abstract-box[
  #text(weight: "bold", fill: accent)[摘要]　本章不是对ZGOUBI库中的$60 +$光学元件的回顾。它们在用户指南中进行了描述。这里的一个目的是，对于其中一些问题，简要回顾一些可能在用户指南中找不到但在理论提醒部分和练习中尚未解决或提及的方面。本章也不是对ZGOUBI中可用的$40 +$监控和命令关键字的回顾。然而，它通过诸如 MATRIX（根据射线集计算传输系数）、FAISCEAU（生成束流发射率参数）等关键字回顾了所使用的一些方法。本章还回顾了传输和束流矩阵方法的基础知识，特别是它提供了练习中使用的几个光学元件的一阶传输矩阵，主要是为了在模拟练习中与射线追踪得出的传输系数进行比较。
]

#heading(level: 2, outlined: true, bookmarked: true)[14.1　引言]

光学元件是带电粒子束线和加速器的基本模块。光学元件序列旨在将束流从一个位置引导到另一个位置，同时将其限制在参考光轴附近。

ZGOUBI库提供了约100个关键字的集合，其中约60个是光学元件，其他是命令（触发自旋跟踪、触发同步辐射、打印粒子坐标、计算束流参数等）。该库已经建立了半个多世纪，因此它可以模拟现实生活中加速器设施中遇到的大多数光学元件。通常，可用的元素提供了对特定光学组件进行建模的不同方法。例如，可以使用 AIMANT、BEND、CYCLOTRON、DIPOLE\[S\]\[-M\]、FFAG、FFAG-SPI、MULTIPOL、QUADISEX 或场图以及 TOSCA、CARTEMES 或 POLARMES 来模拟弯曲磁铁。这些不同的关键字都有各自的微妙之处，但更多信息可以在指南的“光学元件与关键字”部分找到\[1，第 12 页，227\]，其中说明“可以模拟哪些光学组件。可以使用哪些关键字来实现该目的”。有关光学元件的完整清单，请参阅用户指南的 A 部分 \[1，第 9 页\] 或 B 部分 \[1，第 229 页\] 开头的“关键字词汇表”。

ZGOUBI中的光学元件实际上是场模型，或者是场建模方法，例如读取和处理场地图。它们的作用是为数值积分器提供必要的场矢量，以沿着轨迹推动粒子及其可能的自旋。以下各节介绍了模拟练习所采用的分析场模型。

ZGOUBI 的坐标命名法，以及光学元件和视场图中使用的笛卡尔或圆柱参考系，已在第 1.2 节 和图 1.5 中介绍。

#heading(level: 2, outlined: true, bookmarked: true)[14.2　漂移段]

这是 DRIFT 或 ESL（法语“ESpace Libre”）光学元件，粒子通过它沿直线移动。从图 14.1 中的几何和符号来看，以 L 为漂移长度，坐标传输满足

#eqn("14.1", $
mat(delim: "|", X_f - X_i = L; Y_f - Y_i = L tan T; Z_f - Z_i = L tan P / cos T; upright("path length") d = L / (cos T cos P))
$)

#fig("14.1", [ZGOUBI (O;X,Y,Z) 坐标系中的 L 长巷道，原点位于巷道上游端。粒子从 $A ( Y_i thin Z_i )$ 飞向 $B ( Y_f thin Z_f )$，与 (X, Y) 平面成角度 P。其直线路径在 (X, Y) 平面中的投影 W 与 X 轴成角度 T], "figures/fig_14_0.jpg", width: 86%)

线性逼近

写出线性近似中从初始位置到最终位置的坐标传输（其中z无差别地代表x或y，下标i代表初始坐标，f代表最终坐标）（图14.2）

#fig("14.2", [长度为 $L = s_f - s_i$ 的漂移部分，以及 (s, z) 平面中直线轨迹的投影，与 s 轴成$z'$（代表$x'$ 或 $y'$）], "figures/fig_14_1.jpg", width: 86%)

#eqn("14.2", $
mat(delim: "|", z_f = z_i + L thin z'_i; z'_f = z'_i; delta l_f - delta l_i = beta c delta t = L / gamma^2 frac(delta p, p); delta p_f / p = delta p_i / p; #none) #h(2em) upright("or, ") quad T_(upright("drift")) = mat(delim: "(", 1, L, 0, 0, 0, 0; 0, 1, 0, 0, 0, 0; 0, 0, 1, L, 0, 0; 0, 0, 0, 1, 0, 0; 0, 0, 0, 0, 1, L / gamma^2; 0, 0, 0, 0, 0, 1)
$)

，其中$beta c$是粒子速度，$p = gamma m beta c$动量，$gamma$是洛伦兹相对论因子。

#heading(level: 2, outlined: true, bookmarked: true)[14.3　导引]

通常使用偶极磁铁提供垂直于弯曲平面的场矢量来确保束流引导。梯度偶极子将引导和聚焦结合在单个磁体中，在回旋加速器中就是这种情况，其中场指数经过定制以确保等时性，在标度 FFAG 中，其中 $B prop r^k$ 确保零色品特性。这也可能是强聚焦同步加速器的情况，例如 BNL AGS \[2\]、CERN PS \[3\]。偶极磁体有时包括用于补偿色差的六极组件 \[4\]。另外，还可以通过塑造入口和/或出口 EFB 来引入非线性光学效应，例如，$x^2$ 场积分依赖性的抛物线、$x^3$ 依赖性的三次曲线（参见第 13 章）。

低能束流引导还使用静电偏转器，其形状可提供垂直于轨迹弧的场，并可能具有聚焦特性。平面聚光镜也可用于束流控制，包括与磁场结合的束流过滤，并且在高能量下还可以用于诸如椒盐卷饼轨道分离、提取隔膜等功能。

引导光学元件是色散系统：轨迹偏转对粒子动量具有一阶依赖性。

#heading(level: 3, outlined: true, bookmarked: true)[14.3.1　弯曲偶极磁体]

这是 DIPOLE 元件（1972 年代 AIMANT \[1\] 的演变）或变体：DIPOLES、DIPOLE-M。磁体内的恒定磁场线是等心圆弧。磁体参考曲线是一条特定的圆弧，参考半径为$R_0$，其磁场值为$B_0$。中平面上的场可以写成

#eqn("14.3", $
B_Z ( r thin theta ) = upright("cal")(G) ( r thin theta ) B_0 (1 + N frac(r - R_0, R_0) + N' (frac(r - R_0, R_0))^2 + N'' (frac(r - R_0, R_0))^3 + dots.h.c)
$)

$N^(( n )) = d^n N / d Y^n$ 是场指数和导数。 $upright("cal")(G) ( r thin theta )$ 描述了场的方位角形状，从体内的稳定值到远离磁铁的零。可以写成\[5\]的形式

#eqn("14.4", $
upright("cal")(G) ( r thin theta ) = G_0 thin F ( d ( r thin theta ) )
$)

，其中$G_0$是常数因子，F(d)是场衰减的方便模型，例如第 14.3.3 节中讨论的Enge模型。在该模型中，取 $d ( r thin theta )$ 从粒子位置 (X, Y, Z) 到磁体 EFB 的距离，$lambda ( r )$ 场衰减的 r 相关特征范围（例如，表示偶极子间隙高度 $upright("gap") ( r )$ 的径向依赖性，使得$lambda ( r ) approx upright("gap") ( r )$）。后者允许对颤振的 r 依赖性及其对垂直聚焦的影响进行建模。

线性逼近

扇形偶极子的一阶传输矩阵，曲率半径为 $rho$，偏转为 $alpha$，索引为 n，在硬边模型中写为

#eqn("14.5", $
thin T_(upright("bend")) = mat(delim: "(", C_x, S_x, 0, 0, 0, r_x^2 / rho ( 1 - C_x ); C'_x, S'_x, 0, 0, 0, 1 / rho S_x; 0, 0, C_y, S_y, 0, 0; 0, 0, C'_y, S'_y, 0, 0; 1 / rho S_x, r_x^2 / rho ( 1 - C_x ), 0, 0, 1, r_x^3 / rho^2 ( rho alpha - S_x ); 0, 0, 0, 0, 0, 1) upright("with") [C = cos frac(rho alpha, r)\
C' = frac(d C, d s) = 1 / rho frac(d C, d alpha) = frac(- S, r^2)\
S = r sin frac(rho alpha, r)\
S' = frac(d S, d s) = 1 / rho frac(d S, d alpha) = C\
( * )_x : r = rho / sqrt(1 - n)\
( * )_y : r = rho / sqrt(n)
$)

或者，明确地说，

#eqn("14.6", $
T_(upright("bend")) = mat(delim: "(", cos sqrt(1 - n) alpha, rho / sqrt(1 - n) sin sqrt(1 - n) alpha, 0, 0, 0, frac(rho, 1 - n) ( 1 - cos sqrt(1 - n) alpha ); - sqrt(1 - n) / rho sin sqrt(1 - n) alpha, cos sqrt(1 - n) alpha, 0, 0, 0, 1 / sqrt(1 - n) sin sqrt(1 - n) alpha; 0, 0, cos sqrt(n) alpha, rho / sqrt(n) sin sqrt(n) alpha, 0, 0; 0, 0, - sqrt(n) / rho sin sqrt(n) alpha, cos sqrt(n) alpha, 0, 0; 1 / sqrt(1 - n) sin sqrt(1 - n) alpha, frac(rho, 1 - n) ( 1 - cos sqrt(1 - n) alpha ), 0, 0, 1, rho frac(sqrt(1 - n) alpha - sin sqrt(1 - n) alpha, ( 1 - n )^(3 / 2)); 0, 0, 0, 0, 0, 1)
$)

取消之前扇区偶极子中的指数，在入口和出口EFB处引入楔角$epsilon$，引入颤振项$psi$来解释垂直聚焦对边缘场范围的依赖性（参见第 14.4.1 节，式（14.20）。一阶传输矩阵，考虑入口和出口 EFB 楔块聚焦，然后写入

#eqn("14.7", $
T_(upright("bend")) = mat(delim: "(", frac(cos ( alpha - epsilon ), cos epsilon), rho sin alpha, 0, 0, 0, rho ( 1 - cos alpha ); - frac(sin ( alpha - 2 epsilon ), rho cos^2 epsilon), frac(cos ( alpha - epsilon ), cos epsilon), 0, 0, 0, frac(sin ( alpha - epsilon ) + sin epsilon, cos epsilon); 0, 0, 1 - alpha tan ( epsilon - psi ), rho alpha, 0, 0; 0, 0, - frac(tan ( epsilon - psi ), rho) ( 2 - alpha tan ( epsilon - psi ) ), 1 - alpha tan ( epsilon - psi ), 0, 0; sin alpha, 0, 0, 0, 1, rho ( alpha - sin alpha ); 0, 0, 0, 0, 0, 1)
$)

#heading(level: 3, outlined: true, bookmarked: true)[14.3.2　直型偶极磁体]

这是 MULTIPOL 元素。磁体内的恒定磁场线是直线。直偶极磁体的早期实例是 AGS 主偶极子（图 9.2），它结合了转向和聚焦，并且还具有一个小的六极缺陷组件 \[7\]。直偶极子笛卡尔坐标系中的多极分量 $B_(upright("n")) ( X thin Y thin Z )$ \[n = 1（偶极子）、2（四极子）、3（六极子）、...\] 通过微分从标量势导出

#eqn("14.8", $
V_n ( X thin Y thin Z ) = ( n ! )^2 (sum_(upright(q = 0))^oo ( - 1 )^q thin frac(upright("cal")(G)^(( 2 q )) ( X ) ( Y^2 + Z^2 )^q, 4^q q ! ( n + q ) !)) (sum_(upright(m = 0))^n frac(sin (m pi / 2) Y^(n - m) Z^m, m ! ( n - m ) !))
$)

其中$upright("cal")(G)^(( 2 q )) ( X ) = d^(2 q) upright("cal")(G) ( X ) / d X^(2 q)$。以纯偶极场为例

#eqn("14.9", $
V_1 ( X thin Y thin Z ) = upright("cal")(G) ( X ) thin Z - frac(upright("cal")(G)'' ( X ), 8) ( Y^2 + Z^2 ) + frac(upright("cal")(G)^(( 4 )) ( X ), 512) ( Y^2 + Z^2 ) thin Z . . .
$)

和

#eqn("14.10", $
& B_X ( X thin Y thin Z ) = - frac(partial V_1, partial X) = upright("cal")(G)' ( X ) thin Z - frac(upright("cal")(G)''' ( X ), 8) ( Y^2 + Z^2 ) . . .\
 & B_Y ( X thin Y thin Z ) = - frac(partial V_1, partial Y) = - frac(upright("cal")(G)'' ( X ), 4) thin Y + frac(upright("cal")(G)^(( 4 )) ( X ), 256) thin Y Z . .\
 & B_Z ( X thin Y thin Z ) = - frac(partial V_1, partial Z) = upright("cal")(G) ( X ) - frac(upright("cal")(G)'' ( X ), 4) thin Z + frac(upright("cal")(G)^(( 4 )) ( X ), 512) ( Y^2 + 3 Z^2 ) . . .
$)

纵向形状因数$upright("cal")(G) ( X )$ 考虑了磁体末端的磁场衰减，它是使用第 14.3.3 节 中讨论的Enge 模型进行建模的。

#heading(level: 3, outlined: true, bookmarked: true)[14.3.3　边缘场、建模与重叠]

这里描述了一个边缘场模型，该模型在ZGOUBI库的几个光学元件中得到了运用。

磁性或静电设备 EFB 处的场形状可以使用硬边模型进行模拟（假设场在 Heaviside 步骤后发生变化）。然而，当使用逐步射线追踪技术时，可以准确地考虑场的平滑变化。 Enge 的场形状因子是一个有效的模型 \[6\]

#eqn("14.11", $
F ( d ) = frac(1, 1 + exp P ( d ))
$)

#eqblock($
P ( d ) = C_0 + C_1 (d / lambda) + C_2 (d / lambda)^2 + C_3 (d / lambda)^3 + C_4 (d / lambda)^4 + C_5 (d / lambda)^5
$)

其中 d 是到场边界的距离，$lambda approx$ 间隙孔径是衰减的程度。后者通常与偶极子中的间隙孔径或多极子中的 $r_(upright(p o l e t i p)) / ( n - 1 )$ 相称（$n = 2 thin 3 thin dots.h$ 对于四极子、六极子...）。

#fig("14.3", [纵向磁场形状因数$upright("cal")(G) ( X )$（标准化为 1），沿磁体参考轴获取。实线：来自式（14.11）和14.12；方形标记：测量的现场数据。 $X = 0$ 是场图框中的原点，$X_(upright("EFB")) = - 5.62$ cm 处的垂直虚线是 EFB 的位置], "figures/fig_14_2.jpg", width: 86%)

作为说明，图 14.3 显示了与 BNL AGS 主磁体 \[8, 9\] 测量的端磁场相匹配的 F(d)，使用

#eqn("14.12", $
lambda = upright(g a p a p e r t u r e) approx 10 thin upright("cm") quad upright("and")
$)

#eqblock($
C_0 = 0.45473 thin C_1 = 2.4406 thin C_2 = - 1.5088 thin C_3 = 0.7335 thin C_4 = C_5 = 0
$)

这些$C_i$ 系数值是通过对测量现场数据进行插值得出的，这些值也在图中表示。 EFB 的位置由以下约束得出，这是匹配的一部分：衰减下侧的场积分（图 14.3 中从 A 到 X $=$ 0 的区域）等于衰减上升侧的场积分 1 的补码（图中 X $=$ 0 到 B 区域），其中写道

#eqn("14.13", $
integral_(X_A)^(X_("EFB")) F(X) d X = integral_(X_("EFB"))^(X_B) d X - integral_(X_("EFB"))^B F(X) d X quad arrow.r.double quad X_("EFB") = X_B - integral_A^B F(X) d X
$)

该模型的一个便利属性是，改变衰减的斜率（即改变$lambda$）不会影响 EFB 的位置。

模拟光学元件时，向内边缘场范围可能会重叠（图 14.4）。在这种情况下确保结果场形状因素连续性的一种方法是使用

#eqn("14.14", $
F = F_E + F_S - 1 #h(2em) upright("or") #h(2em) F = F_E * F_S
$)

，其中$F_E$ ($F_S$) 是入口（出口）外形尺寸，遵循式（14.11）。这两个表达式都可以扩展到两个以上的 EFB（例如 4，以说明偶极磁体的 4 个面：入口面和出口面、内径向边界和外径向边界）。请注意，在场范围重叠的情况下，场积分会受到影响，随着重叠程度的增加而减小，因此有必要更改场值（例如式（14.4）中的$B_0$）以恢复适当的积分强度。

#heading(level: 4, outlined: true, bookmarked: true)[重叠边缘场]

ZGOUBI 允许使用叠加技术来模拟一系列相邻磁铁中的磁场。该方法包括通过添加个体贡献来计算任意位置$( r thin theta )$的中面场，即\[5\]

#eqn("14.15", $
B_Z ( r thin theta ) = & sum_(upright(i = 1 thin N)) B_(upright("Z,i")) ( r thin theta ) = sum_(upright(i = 1 thin N)) B_(upright("Z,0,i")) thin upright("cal")(F)_i ( r thin theta ) thin upright("cal")(R)_i ( r )\
frac(partial^(k + l) bold("B")_Z ( r thin theta ), partial theta^k partial r^l) = & sum_(upright(i = 1 thin N)) frac(partial^(k + l) bold("B")_(upright("Z,i")) ( r thin theta ), partial theta^k partial r^l)
$)

与$upright("cal")(F)_i ( r thin theta )$ 和$upright("cal")(R)_i ( r )$ 对于系列中的每个偶极子独立获取（例如根据式（10.7） 和 10.15）。请注意，这样做并不意味着场叠加在现实中适用（如果磁体间隔很近，可能会发生串扰），但它似乎允许紧密地再现磁体计算代码结果。

#heading(level: 4, outlined: true, bookmarked: true)[短光学元件]

在某些情况下，考虑边缘场（任何类型：偶极子、多极子、静电等）的光学元件可能会被赋予足够小的长度 L，使其处于图 14.4 所示的配置中：入口和/或出口 EFB 场衰减向内延伸得足够大，以至于与其他 EFB 的衰减重叠。在 ZGOUBI 符号中，如果 $L < X_E + X_S$ 就会发生这种情况。提醒一下\[1\]：在存在边缘场的情况下，$X_E$（或$X_S$）是光学元件实际范围L上游（或下游）添加的逐步积分范围。

在这种情况下，ZGOUBI 使用场形状因子$F = F_E times F_S$ 计算沿元素的场和导数。 $F_E$（分别为$F_S$）是距入口（或出口）EFB 距离$d_E$（或$d_S$）处的Enge模型系数（式（14.11））的值。

这可能会产生直接影响，如图 14.4 所示，积分场不是输入数据 L 和 B 的预期值$B times L$，并且可能需要调整（增加）B 以恢复所需的$integral B thin d l$。

#fig("14.4", [重叠入口场形状因数 $F_E ( d_E )$（在入口“EFB-E”处）和出口 $F_S ( d_S )$（在出口“EFB-S”处）的草图。所得到的外形尺寸$F = F_E times F_S$实际上在现场建模中得到考虑], "figures/fig_14_3.jpg", width: 86%)

#heading(level: 3, outlined: true, bookmarked: true)[14.3.4　环形偏转器]

这是ZGOUBI中的ELCYLDEF元素。通过适当的参数，它可以用作球形、环形或圆柱形偏转器。

沿光轴运动，垂直于电场的半径为 r 的圆弧$bold("E")$，满足

#eqblock($
E r = v p / q = v ( B rho )
$)

以及 $p = m v$ 粒子动量、q 其电荷和 $( B rho ) = p / q$ 粒子刚度。

静电弯曲的一阶传输矩阵写为

#eqn("14.16", $
thin T_(upright("condenser")) = mat(delim: "(", C_x, S_x, 0, 0, 0, frac(2 - beta^2, p_x^2) r_0 ( 1 - C_x ); C'_x, S'_x, 0, 0, 0, frac(2 - beta^2, r_0) S_x; 0, 0, C_y, S_y, 0, 0; 0, 0, C'_y, S'_y, 0, 0; - frac(2 - beta^2, r_0) S_x, - frac(2 - beta^2, p_x^2) r_0 ( 1 - C_x ), 0, 0, 1, r_0 #h(0em) alpha [1 / gamma^2 - (frac(2 - beta^2, p_x^2))^2 ( 1 - frac(S_x, r_0 alpha) )]; 0, 0, 0, 0, 0, 1)
$)

#eqblock($
upright("with") [alpha = upright("deflection angle")\
C = cos p alpha\
C' = frac(d C, d s) = - p^2 / r^2 S\
S = r / p sin p alpha\
S' = frac(d S, d s) = C\
( * )_x : p = p_x = sqrt(2 - beta^2 - r_0 / R_0)\
( * )_y : p = p_y = sqrt(r_0 / R_0)
$)

#heading(level: 2, outlined: true, bookmarked: true)[14.4　聚焦]

粒子束通过聚焦技术和装置保持沿参考传播轴的限制。这里介绍了 ZGOUBI 中可用于模拟这些的方法。

#heading(level: 3, outlined: true, bookmarked: true)[14.4.1　楔角聚焦]

楔形聚焦如图 14.5 所示。与通过扇形磁铁的场积分相比，楔角 $epsilon$ 会导致局部偏移 x 处的粒子在场积分中经历变化 $integral B_y thin d s = x B_y tan epsilon$。在线性近似中，这会导致轨迹角度的变化

#eqn("14.17", $
Delta x' = frac(1, B rho) integral B_y thin d s = x frac(tan epsilon, rho_0)
$)

具有$B rho$ 粒子刚度和$rho_0$ 其在偶极子场$B_0$ 中的轨迹曲率半径。边缘场区域非零离中平面径向场分量$B_x$的垂直聚焦结果（图14.7）：由（麦克斯韦方程组）$frac(partial, partial y) integral B_x thin d s = frac(partial, partial x) integral B_y thin d s$和式（14.17）得出轨迹角度的变化为

#eqn("14.18", $
Delta y' = frac(1, B rho) integral B_x thin d s = - y frac(tan epsilon, rho_0)
$)

#fig("14.5", [左：调焦楔（按照惯例$upright(epsilon) < 0$）；打开该扇区会增加水平聚焦。右：散焦楔块（$upright(epsilon) > 0$）；关闭该扇区会降低水平聚焦。在垂直平面上效果相反，打开/关闭扇区会减少/增加垂直聚焦], "figures/fig_14_4.jpg", width: 86%)

#fig("14.6", [$B_y ( s )$ 偶极子 EFB 处的场衰减], "figures/fig_14_5.jpg", width: 86%)

#fig("14.7", [离开中平面的场分量，位于偶极子末端的边缘场区域（$y > 0$，此处参见图 14.6）。 $bold(B)_parallel$平行于粒子速度没有影响。在$bold("v") times bold("B")_x$分力的作用下，$B_x$将带正电的粒子拉离中平面。检查$y < 0$区域给出了相同的结果：电荷被拉离中平面], "figures/fig_14_6.jpg", width: 86%)

对垂直踢的一阶修正 $psi$ 考虑了边缘场范围（这是水平踢的二阶效应）：

#eqn("14.19", $
Delta y' = - y frac(tan ( epsilon - psi ), rho_0)
$)

与

#eqn("14.20", $
psi = I_1 lambda / rho_0 frac(1 + sin^2 epsilon, cos epsilon) quad upright("with") quad I_1 = integral_(upright("edge")) frac(B ( s ) thin ( B_0 - B ( s ) ), lambda thin B_0^2) thin d s
$)

$lambda$ 是边缘场范围，$I_(upright("1"))$ 量化颤振（参见第 4.2.1 节）；较长/较短的视场衰减（较小/较大的颤动）会减少/增加垂直聚焦。

线性逼近

楔形聚焦一阶传输矩阵写入

#eqn("14.21", $
T_(upright("wedge")) = mat(delim: "(", 1, 0, 0, 0, 0, 0; frac(tan epsilon, rho), 1, 0, 0, 0, 0; 0, 0, 1, 0, 0, 0; 0, 0, - frac(tan epsilon, rho), 1, 0, 0; 0, 0, 0, 0, 1, 0; 0, 0, 0, 0, 0, 1)
$)

替换为$epsilon$。

#heading(level: 3, outlined: true, bookmarked: true)[14.4.2　四极透镜]

四极透镜是带电粒子束的光学透镜，它们确保将束流限制在光轴附近。大多数情况下，在束流线和循环加速器中，引导和聚焦是独立的功能，聚焦由四极透镜保证，最常见的是磁性的，可能是低能静电的。

四极透镜中的场由双曲等势场产生，$V = a x y$。极剖面遵循这些等电位，采用 $2 pi / 4$ 对称布置，以实现技术简单性。

#heading(level: 4, outlined: true, bookmarked: true)[磁性四极透镜]

磁力四极透镜是高能束流的光学透镜（图14.8）。

#fig("14.8", [左：四极磁铁 \[11\]。右图：水平聚焦/垂直散焦四极透镜横截面上的场线和力（假设正电荷移出页面）], "figures/fig_14_7.jpg", width: 86%)

四极透镜中的理论场可以从标量势的式（14.8）导出，其中$n = 2$得出

#eqn("14.22", $
V_2 ( X thin Y thin Z ) = upright("cal")(G) ( X ) Y Z - frac(upright("cal")(G)'' ( X ), 12) thin ( Y^2 + Z^2 ) Y Z + frac(upright("cal")(G)^(( 4 )) ( X ), 384) thin ( Y^2 + Z^2 )^2 Y Z - dots.h.c
$)

和

#eqn("14.23", $
B_X ( X thin Y thin Z ) = - frac(partial V_2, partial X) = & upright("cal")(G)' ( X ) Y Z - frac(upright("cal")(G)''' ( X ), 12) thin ( Y^2 + Z^2 ) Y Z + dots.h.c
$)

#eqn("14.24", $
B_Y ( X thin Y thin Z ) = - frac(partial V_2, partial Y) = & upright("cal")(G) ( X ) Z - frac(upright("cal")(G)'' ( X ), 12) thin ( 3 Y^2 + Z^2 ) Z + dots.h.c
$)

#eqn("14.25", $
B_Z ( X thin Y thin Z ) = - frac(partial V_2, partial Z) = & upright("cal")(G) ( X ) Y - frac(upright("cal")(G)'' ( X ), 12) thin ( Y^2 + 3 Z^2 ) Y + dots.h.c
$)

$upright("cal")(G) ( X )$ 由 式（14.4） 给出，而

#eqn("14.26", $
G_0 = B_0 / a #h(2em) upright("and") quad K = frac(G_0, B rho)
$)

分别定义四极梯度和强度，后者相对于刚度$B rho$。如果$K > 0$，四极透镜水平聚焦和垂直散焦，如果$K < 0$则相反，如图14.9所示，它显示了具有相反符号的聚焦强度的双透镜四极透镜的效果。

#fig("14.9", [粒子轨迹在斑头四极双峰上的水平和垂直投影。第一个四极透镜（QF）是水平聚焦（$K > 0$；因此垂直散焦），第二个四极透镜（QD）具有相反的符号（$K < 0$）和相反的效果], "figures/fig_14_8.jpg", width: 86%)

线性逼近

长度为 L、梯度为 G、强度为 $K = G / B rho$ 的四极透镜一阶传输矩阵可写为

#eqn("14.27", $
T_(upright("quad")) = mat(delim: "(", C_x, S_x, 0, 0, 0, 0; C'_x, S'_x, 0, 0, 0, 0; 0, 0, C_y, S_y, 0, 0; 0, 0, C'_y, S'_y, 0, 0; 0, 0, 0, 0, 1, L / gamma^2; 0, 0, 0, 0, 0, 1) upright("with") [C_x = cos L sqrt(K) wide C'_x = frac(d C_x, d L) = - K S_x\
S_x = 1 / sqrt(K) sin L sqrt(K) wide S'_x = frac(d S_x, d L) = C_x\
C_y = upright("cosh") thin L sqrt(K) wide C'_y = frac(d C_y, d L) = K S_y\
S_y = 1 / sqrt(K) upright("sinh") thin L sqrt(K) wide S'_y = frac(d S_y, d L) = C_y
$)

$K > 0$ 用于聚焦四极透镜（按照惯例，在 $( x thin x' )$ 平面中，因此在 $( y thin y' )$ 平面中散焦）。在散焦四极透镜的情况下，排列水平和垂直 $2 times 2$ 子矩阵。

#heading(level: 4, outlined: true, bookmarked: true)[静电四极透镜]

假设为第 2.2.2 节：近轴运动、垂直于速度的场等。场和电势采用式（2.25）和2.26的符号，电极在水平面和垂直面的情况（图2.14）。电极电位为$plus.minus V / 2$，极尖半径为a，因此式（2.26）中的$K = - V / 2 a^2$。然后运动方程写成

#eqn("14.28", $
cases(delim: "[", frac(d^2 x, d s^2) + K_x x & = 0, frac(d^2 y, d s^2) + K_y y & = 0) quad upright(" with ") K_x = - K_y = frac(- q V, a^2 m v^2) = plus.minus V / a^2 underbrace(frac(1, | E rho |), upright(upright("electrical")\
upright("rigidity")))
$)

输运矩阵与磁四极透镜相同，式（14.27），针对该 K 值而取。

#heading(level: 3, outlined: true, bookmarked: true)[14.4.3　螺线管]

假设螺线管磁铁具有纵轴 (OX)。在圆柱坐标系$( O wide X thin r thin phi.alt )$中，图14.10（r是径向坐标，角度$phi.alt$在X法线平面上取），$B_(upright(phi.alt)) ( X thin r thin phi.alt ) equiv 0$。取螺线管长度 L、平均线圈半径 $r_0$ 和渐近场 $B_0 = mu_0 N I / L$，其中 NI = 安培匝数，$mu_0 = 4 pi times 10^(- 7)$ H/m。渐近场值定义为

#fig("14.10", [螺线管的草图以及用于定义它的数量], "figures/fig_14_9.jpg", width: 86%)

#eqn("14.29", $
integral_(upright(- oo))^oo B_X ( X thin r < r_0 ) thin d X = mu_0 N I = B_0 L #h(2em) upright(i n d e p e n d e n t o f r)
$)

有多种方法可以计算场向量$bold("B") ( X thin r )$。特别选择其中一个可能是计算速度和现场建模精度之间的折衷问题。一个简单的模型是轴上场

#eqn("14.30", $
B_X ( X thin r = 0 ) = B_0 / 2 [frac(L / 2 - X, sqrt(( L / 2 - X )^2 + r_0^2)) + frac(L / 2 + X, sqrt(( L / 2 + X )^2 + r_0^2))]
$)

和 $X = r = 0$ 在螺线管中心处拍摄。该模型假设线圈厚度与其平均半径$r_0$相比较小。磁力长度为

#eqn("14.31", $
L_(upright("mag")) equiv frac(integral_(upright(- oo))^oo B_X ( X thin r < r_0 ) d X, B_X ( X = r = 0 )) = L sqrt(1 + frac(4 r_0^2, L^2)) > L
$)

太满足了

#eqblock($
upright("on-axis ") B_X ( X = r = 0 ) = frac(mu_0 N I, L sqrt(1 + frac(4 r_0^2, L^2))) arrow.r^(r_0 lt.double X L) frac(mu_0 N I, L)
$)

麦克斯韦方程组和泰勒展开式提供了离轴场$bold("B") ( X thin r ) = ( B_X ( X thin r ) thin B_r ( X thin r ) )$。特别是在$r_0 lt.double X L$限制中，

#eqn("14.32", $
B_X ( X thin r ) = frac(mu_0 N I, L) quad upright("and") quad B_r ( X thin r ) = frac(- r, 2) frac(d B_X, d X)
$)

计算场向量$bold("B") ( X thin r )$的另一种方法是\[12\]中开发的椭圆积分技术，它分别构造$B_X ( X thin r )$和$B_r ( X thin r )$

#eqn("14.33", $
B_X ( X thin r ) = & frac(mu_0 N I, 4 pi) frac(c k, r) thin upright("cal")(X) thin [K + frac(r_0 - r, 2 r_0) ( Pi - K )]\
B_r ( X thin r ) = & mu_0 N I 1 / k sqrt(r_0 / r) thin [2 ( K - E ) - k^2 thin K]
$)

其中 K、E 和 $Pi$ 是三个完全椭圆积分，$upright("cal")(X)$ 是 X 和 L 相关的形状因子，并且

#eqblock($
k = 2 sqrt(r_0 r) / sqrt(( r_0 + r )^2 + upright("cal")(X)^2) wide c = 2 sqrt(r_0 r) / ( r_0 + r )
$)

#fig("14.11", [左：粒子轨迹在 $L = 1$ m 螺线管上的水平 (Y) 和垂直 (Z) 投影，线圈上游和下游额外 1 m 范围，以考虑扩展的场衰减。粒子以零入射角从横向位置 $Y = Z = 0.5$ mm 发射。 $0.001 lt.eq r_0 / L lt.eq 0.2$ 范围内的示例螺线管半径/长度值表明，仅对于最小的 $r_0 / L = 0.001$，轨迹才会以 $Y = Z = 0.5$ mm 结束并且准零入射角（较粗的 Y(X) 和 Z(X) 曲线），而较大的 $r_0 / L$ 会导致最终要偏移的 Y(X) 和 Z(X)。右：场$B_X ( X thin r )$沿着各种$r_0 / L$值的轨迹经历，急剧下降的情况是针对$r_0 / L = 0.001$], "figures/fig_14_10.jpg", width: 86%)

作为示例，图 14.11 显示了$L = 1$ m 螺线管的轨迹及其磁场衰减，以及在式（14.30） 的轴向模型中沿着该轨迹经历的磁场。在近轴近似中，螺距需要距离$l = 2 pi / K$，螺线管强度为$K = B_0 / B rho$，如果边缘场范围足够短（螺线管半径$r_0$足够小），这是这里满足的条件。

线性逼近

运动方程分别在中心区域（场$B_s$）和末端（$s = s_(upright("EFB"))$）写入坐标中的第一阶，

#eqn("14.34", $
mat(delim: "|", x'' - K thin z' = 0; z'' + K thin x' = 0) #h(2em) upright("and ") quad mat(delim: "|", x'' - K / 2 thin z thin delta ( s - s_(upright("EFB")) ) = 0; z'' + K / 2 thin x thin delta ( s - s_(upright("EFB")) ) = 0)
$)

长度为 L 的螺线管一阶传输矩阵写入

#eqn("14.35", $
thin T_(upright("sol")) = mat(delim: "(", C^2, 2 / K S C, S C, 2 / K S^2, 0, 0; frac(- K, 2) S C, C^2, - K / 2 S^2, S C, 0, 0; - S C, - 2 / K S^2, C^2, 2 / K S C, 0, 0; K / 2 S^2, - S C, - K / 2 S C, C^2, 0, 0; 0, 0, 0, 0, 1, L / gamma^2; 0, 0, 0, 0, 0, 1) quad upright("with") [K = frac(B_s, B rho)\
C = cos frac(K L, 2)\
S = sin frac(K L, 2)
$)

螺线管将解耦轴纵向旋转角度$alpha = K L / 2 = B_s L / 2 B rho$。

#heading(level: 2, outlined: true, bookmarked: true)[14.5　数据处理关键词]

#heading(level: 3, outlined: true, bookmarked: true)[14.5.1　集中椭圆：FAISCEAU、FIT\[2\]、MCOBJET 等]

将粒子束在水平、垂直或纵向相空间中的投影与均方根相空间浓度椭圆 (CE) 关联起来通常很有用。 ZGOUBI中的各种关键词都采用了集中省略号：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [例如，FAISCEAU 在 ZGOUBI.res 中打印出从粒子坐标中提取的 CE 参数，],
    [•], [MCOBJET 的随机粒子分布是使用 CE 参数定义的，],
    [•], [从 CE 计算出的椭圆参数是 FIT\[2\] 过程中可能的约束。],
  )
]

横向相空间图也计算 CE。

CE 方法在各种练习中使用，例如，将其从束的 rms 匹配中获得的椭圆参数与从一阶传输形式派生的理论束流参数（例如通过 MATRIX 或 TWISS 从射线计算）进行比较。

这些不同的关键词和数据处理过程中使用的CE方法如下。令 $z_i ( s ) thin z'_i ( s )$ 为沿光学序列在某个方位角 s 处观察到的一组$i = 1 thin n$ 粒子的相空间坐标。粒子分布的二阶矩为

#eqn("14.36", $
overline(z^2) ( s ) = 1 / n sum_(i = 1)^n ( z_i ( s ) - overline(z) ( s ) )^2\
overline(z z') ( s ) = 1 / n sum_(i = 1)^n ( z_i ( s ) - overline(z) ( s ) ) ( z'_i ( s ) - overline(z') ( s ) )\
overline(z' ""^2) ( s ) = 1 / n sum_(i = 1)^n ( z'_i ( s ) - overline(z') ( s ) )^2
$)

由此，定义了一个浓度椭圆，包含一个表面 $S_z ( s )$，公式为

#eqn("14.37", $
gamma_c ( s ) z^2 + 2 alpha_c ( s ) z z' + beta_c ( s ) z' ""^2 = S_z ( s ) / pi
$)

注意到$thin Delta = overline(z^2) ( s ) thin overline(z' ""^2) ( s ) - overline(z z')^2 ( s )$，椭圆参数写

#eqn("14.38", $
gamma_c ( s ) = frac(overline(z' ""^2) ( s ), sqrt(Delta)) thin alpha_c ( s ) = - frac(overline(z z') ( s ), sqrt(Delta)) thin beta_c ( s ) = frac(overline(z^2) ( s ), sqrt(Delta)) thin S_z ( s ) = 4 pi sqrt(Delta)
$)

根据这些约定，z 和 $z'$ 投影密度的均方根值满足

#eqn("14.39", $
sigma_z = sqrt(beta_z S_z / pi) upright(" and ") sigma_(z') = sqrt(gamma_z S_z / pi)
$)

#heading(level: 3, outlined: true, bookmarked: true)[14.5.2　传输系数：MATRIX、OPTICS、TWISS 等]

ZGOUBI 不知道矩阵传输，它不通过传输矩阵定义光学元件，它通过空间（可能还有时间）中的静电和/或磁场来定义它们。好吧，除了几个光学元件，例如 TRANSMAT（使用矩阵推动粒子坐标）或 SEPARA（通过维恩滤波器进行分析映射）。 ZGOUBI 也不使用矩阵乘积来传输粒子，而是通过这些$bold("E")$ 和/或 $bold("B")$ 场对洛伦兹力方程进行数值积分来实现这一点。

然而，处理光学元件或束流线的矩阵表示，或者从环形加速器的一阶或二阶单转映射得出的近轴参数的矩阵表示通常很有用。 ZGOUBI 中的几个命令执行所需的处理，以从粒子坐标导出这些信息。示例包括 MATRIX：从粒子样本的初始坐标和当前坐标计算高达三阶的矩阵传输系数。 OPTICS 使用 OBJET\[KOBJ $=$ 5.1\] 给定初始值来传输束流矩阵。 TWISS 从周期序列的 1 转映射中导出周期束流矩阵，并将其从一端传输到另一端，从而沿序列生成光学函数。

这些能力在练习中都会用到。例如，可能需要将从射线追踪导出的传输系数与相关光学元件的矩阵模型进行比较。或者计算周期性光学序列中的周期性束流矩阵，这就是贝塔函数的产生方式，通常仅仅是为了与矩阵代码结果进行比较，或者与分析模型的期望进行比较。

#heading(level: 4, outlined: true, bookmarked: true)[协调运输]

在高斯近似中（即轨迹角$theta tilde.op sin theta$），粒子遵循可以用简单函数描述的路径：抛物线、正弦曲线或双曲线。结果是一串光学元件以及通过后者的坐标传输可以用一个简单的数学工具箱来处理。泰勒展开（也称为传输）技术是其中的一部分，其中坐标偏移$v_2_i$（索引$i = 1 arrow.r 6$代表$x thin x' thin y thin y' thin delta s$或$delta p / p$）沿着位置$s_2$的某个参考轨迹该线是从上游位置 $s_1$ 的偏移 $thin v_1_i$ 获得的，通过

#eqn("14.40", $
v_2_i = sum_(j = 1)^6 R_(i j) thin v_1_j + sum_(j thin k = 1)^6 T_(i j k) thin v_1_j thin v_1_k + sum_(j thin k thin l = 1)^6 thin v_1_(i j k l) thin v_1_j thin v_1_k thin v_1_l thin + . . .
$)

这个泰勒展开式可以写成矩阵形式，例如对于非耦合运动，可以写成坐标中的一阶，

#eqn("14.41", $
vec(x, x', y, y', delta s, delta p / p)_2 = mat(delim: "(", T_11, T_12, 0, 0, 0, T_16; T_21, T_22, 0, 0, 0, T_26; 0, 0, T_33, T_34, 0, T_36; 0, 0, T_43, T_44, 0, T_46; 0, 0, 0, 0, T_55, T_56; 0, 0, 0, 0, T_65, T_66) vec(x, x', y, y', delta s, delta p / p)_1 = T ( s_2 arrow.l s_1 ) vec(x, x', y, y', delta s, delta p / p)_1
$)

这些是诸如 MATRIX \[1, cf. 第 6.5 节\] 和光学 \[1，参见。 第 6.4 节\]从粒子坐标计算。大多数时候，它们仅用于与理论矩阵进行比较，例如第 14.2 节–14.4中回顾的矩阵。

#heading(level: 4, outlined: true, bookmarked: true)[束流矩阵]

OPTICS 和 TWISS 关键字导致束流矩阵的传输。前者需要初始束流椭圆参数：这些参数由 OBJET 作为初始对象定义的一部分提供。后者首先从整个光学序列中的射线追踪产生的初始和最终粒子坐标导出周期性束流矩阵。这里回顾一下这些关键词在 ZGOUBI 中的工作方式的基本原则。它们在练习中经常使用。

在线性近似中，写出与粒子分布相关的横向相空间椭圆（例如，浓度椭圆，第 14.5.1 节）（z 代表无关紧要的 x 或 y）

#eqn("14.42", $
gamma_z ( s ) z^2 + 2 alpha_z ( s ) z z' + beta_z ( s ) z' ""^2 = epsilon_z / pi
$)

其中椭圆参数

#eqn("14.43", $
beta_z ( s ) thin alpha_z ( s ) = - 1 / 2 frac(d beta_z, d s) thin gamma_z ( s ) = frac(1 + alpha^2, beta_z)
$)

是沿光学序列的观察位置s的函数。如果束流在磁场中传播，则椭圆的表面$epsilon_z$是不变的，但是场非线性、相空间稀释等可能会扭曲分布并改变其均方根匹配浓度椭圆的表面。在存在加速或减速的情况下，不变量为$beta gamma epsilon_z$，其中洛伦兹相对论因子为$beta = v / c$和$gamma$。

椭圆式（14.42）可以写成矩阵形式

#eqn("14.44", $
[ z thin z' ] sigma_z^(- 1) ( s ) mat(delim: "[", z; z') = bold("1")
$)

与 $sigma_z$ 束流矩阵：

#eqn("14.45", $
sigma_z = epsilon_z / pi mat(delim: "(", beta_z ( s ), - alpha_z ( s ); - alpha_z ( s ), gamma_z ( s ))
$)

椭圆参数可以使用以下命令从 $s_1$ 传输到 $s_2$

#eqn("14.46", $
sigma_(z thin 2) = T sigma_(z thin 1) tilde(T)
$)

与 $T = T ( s_2 arrow.l s_1 )$ 传输矩阵（式（14.41） 和 $tilde(T)$ 其转置。这也可以写成以下形式

#eqn("14.47", $
vec(beta_z, alpha_z, gamma_z)_2 = mat(delim: "(", T_11^2, , - 2 T_11 T_12, , T_12^2; - T_11 T_21, , T_21 T_12 + T_11 T_22, , - T_12 T_22; T_21^2, , - 2 T_21 T_22, , T_22^2)_(upright(s_2 arrow.l s_1)) vec(beta_z, alpha_z, gamma_z)_1
$)

（水平面运动时通常使用下标1、2，$z = x$：垂直运动时改为3、4，$z = y$）。这种束流矩阵形式可以扩展到纵向相空间和坐标（$delta s$，$delta p / p$）。因此可以定义$6 times 6$波束矩阵，

#eqn("14.48", $
sigma = mat(delim: "(", sigma_11, sigma_12, 0, 0, 0, sigma_16; sigma_21, sigma_22, 0, 0, 0, sigma_26; 0, 0, sigma_33, sigma_34, 0, sigma_36; 0, 0, sigma_43, sigma_44, 0, sigma_46; 0, 0, 0, 0, sigma_55, sigma_56; 0, 0, 0, 0, sigma_65, sigma_66)
$)

如果运动是耦合的，这可以推广到非零反对角项。

#heading(level: 4, outlined: true, bookmarked: true)[周期结构]

在S-周期结构的假设中：具有重复图案的长束流线、循环加速器、横向运动稳定性需要从s到$s + S$一段时间内的输运矩阵满足

#eqn("14.49", $
[ T_(i j) ] ( s + S arrow.l s ) = I cos mu + J sin mu
$)

其中 $mu = integral_(( S )) d s / beta$ 是该周期内的电子感应加速器相位超前（与原点无关），

#eqn("14.50", $
I = mat(delim: "(", 1, 0; 0, 1) upright(" is the identity matrix, ") J = mat(delim: "(", alpha_z ( s ), beta_z ( s ); - gamma_z ( s ), - alpha_z ( s )) ( upright("and ") J^2 = - I )
$)

#heading(level: 2, outlined: true, bookmarked: true)[14.6　练习]

#exer("14.1", [扇形磁偶极子])

解答 14.1。

(a) 在硬边缘和软衰减边缘场模型的两种情况下，模拟 $rho = 0.5$ m 半径、$alpha = 60^compose$ 扇形偶极子和 n $= - 0.6$ 场指数。找到参考弧，使得 $integral_(upright("arc")) B thin d s = B L$ 其中 L 是硬边模型中的弧长，B 是沿该弧的场。

确保参考弧具有预期的长度。

针对边缘场范围的几个不同值，沿参考弧生成场。

(b) 可能的一阶检查：OBJET\[KOBJ $=$ 5\], MATRIX\[IORD $=$ 1, IFOC $=$ 0\] 可用于根据射线计算传输矩阵。将它给出的内容与理论进行比较。

#fig("14.12", [对称点对点聚焦，60$""^compose$ 或 180$""^compose$ 扇形偶极子的情况], "figures/fig_14_11.jpg", width: 86%)

(c) 考虑具有平行间隙、均匀场的扇形偶极子。显示如图 14.12 所示的众所周知的点对点聚焦的几何特性。

在像平面的水平相空间中产生像差曲线$x' ( x )$。

测试数值解与积分步长的收敛性。

(d) 沿参考轴传输质子，并以其自旋与轴相切的方式注入。将自旋旋转与理论进行比较。

测试数值解与积分步长的收敛性。

#exer("14.2", [四极双极])

解答 14.2。

重现图 14.9。

#exer("14.3", [螺线管])

解答 14.3。

螺线管简介。

(a) 重现图 14.11。使用 式（14.30） 和 14.33 的场模型并比较它们的结果，包括一阶近轴输运矩阵，以及一些高阶系数（根据进出轨迹坐标计算）。

(b) 将 (a) 中的最终坐标与一阶传输形式主义 (第 14.4.3 节) 的结果进行比较。

(c) 制作$r_0 = 10$ cm、$L = 1$ m 螺线管的一维（轴上）场图（即，网格大小的 X 网格节点处的场图$B_(upright("X,i")) ( X_i )$） $X_(upright(i + 1)) - X_i$）。使用该场图和关键字 BREVOL 重现 (a) 中的轨迹（案例 $r_0 = 10$ cm）。根据网格大小，使用场图检查最终粒子坐标的收敛性。

#tabimg("14.1", [输入数据文件：硬边场模型中带有索引的偶极子的定义。 \[\#S\_60dSectDip\_hardE:\#E\_60dSectDip\_hardE\] 段的定义，主要是为了可能进一步包含。在后续练习中，该文件将在名称 zoneDIP\_hardE.inc 下使用], "figures/tab_14_0.jpg", width: 90%)

#heading(level: 2, outlined: true, bookmarked: true)[14.7　本章习题解答：光学元件与关键词（补充）]

#exer("14.1", [扇形磁偶极子])

DIPOLE 输入数据。

(a) 表 14.1 给出了在硬边场模型中对 $rho = 0.5$ m 半径、60$""^compose$ 扇形偶极子、n $= - 0.6$ 场指数的模拟。表 14.2 给出了包含边缘场的模拟。

两者之间的主要区别在于场域 AT 的角度范围，以便允许包含边缘场范围，但还有更多差异，如下所示。

#tabimg("14.2", [输入数据文件：软边缘场模型中带有索引的偶极子的定义。 Enge 模型中的场范围（式（14.11） 被视为$g = 5 thin$cm（用户指南符号中的$lambda_E = lambda_S = g$），因此由角度$upright("atan") ( g / R M ) = 5.71059^compose$ 对向，因此很好地包含在10$""^compose$ 角度孔径是自由的，这里采用的 30$""^compose$ 是任意的，它只是保留在硬边缘设置中给出的值（表 14.1）。此输入包括 \[\#S\_60dSectDip\_softE:\#E\_60dSectDip\_softE\] 段的定义。在随后的练习中使用名称sectorDIP\_softE.inc], "figures/tab_14_1.jpg", width: 90%)

#fig("14.13", [用于定义带有索引的偶极磁体几何形状的参数，使用 DIPOLE \[13，参见 DIPOLE\]], "figures/fig_14_12.jpg", width: 86%)

硬边型号

有效场边界 (EFB) 必须放置在角度开口限制上，这意味着，在图 14.13 的表示中，并根据用户指南 \[13，参见 DIPOLE\]，

#eqblock($
omega^(+) = A C E N T > 0 thin quad omega^(-) = - A T + A C E N T < 0 thin quad omega^(+) - omega^(-) = A T > 0
$)

否则，在 AT 大于磁体偏转角$alpha = 60^compose$ 的情况下，粒子会在 EFB 上从零场跳跃到平台场值，从而错过部分场积分。请注意，仅出于代码特定的几何计算原因，它还要求 ACENT = AT/2，因此，总而言之，$omega^(+) = - omega^(-) = A T / 2$。

软边型号

AT 必须大于磁体偏转角$alpha = 60^compose$，以便包含超出入口和出口 EFB 的边缘场范围，因此，在图 14.13 的表示中，并根据用户指南，

#eqblock($
A C E N T > omega^(+) thin #h(2em) | omega^(-) | < A T - A C E N T
$)

积分方面，粒子将平滑地逐步穿过场衰减区域，那里没有场不连续性。请注意，与边缘场范围相比，运动积分精度要求步长足够小。在图 14.13 的符号中，AT 扇区内分别在入口侧和出口侧产生的附加光轴长度$l_E$ 和$l_S$，以考虑场衰减，写下

#eqblock($
l_E = R M times tan ( A C E N T - omega^(+) ) thin #h(2em) l_S = R M times tan [ A T - ( A C E N T - omega^(-) ) ]
$)

回头一查，幸运地发现

#eqblock($
underbrace(upright("atan") (frac(l_E, R M)), upright("entrance")\
upright("fringe") f i e l d) + underbrace(omega^(+) - omega^(-), upright("magnet") b o d y) + underbrace(upright("atan") (frac(l_S, R M)), upright("exit")\
upright("fringe") f i e l d) = A T
$)

边缘场建模还表明，参考轨迹（理想情况下是与磁体中的 R $=$ RM 重合的轨迹）以半径 RE 进入 AT 扇区，入射角为 TE。在设置入口和出口参考系时必须考虑这两个量，但是，关于参考系的选择，这是用户的问题：最常见（例如在同步加速器环中）参考曲线是 R $=$ RM，因此参考粒子的 Y 和 T 坐标为零（移动参考系的原点位于定义场的极坐标系的原点，并与粒子一起旋转，在图中顺时针方向） 14.13 表示）。因此，必须设置

#eqblock($
T E = - ( A C E N T - omega^(+) ) < 0 thin #h(2em) R E = R M / cos T E
$)

请注意，由于边缘场导致的小偏转，如果 DIPOLE 过程必须以具有零 Y 和 T 坐标的参考粒子结束，则需要调整 RS 和 TS。预计，RS 和 TS 值接近即可满足要求

#eqblock($
T S = A T - ( A C E N T - omega^(-) ) > 0 thin #h(2em) R S = R M / cos T S
$)

#tabimg("14.3", [输入数据文件：使用 FIT 或 FIT2 查找闭合轨道，并将逐步数据记录在 ZGOUBI.plt 中。为参考粒子（刚度为 $B rho = 5_([ upright("kG") ]) times 50_(upright([ c m ]))$ kG cm 的粒子）和动量偏移为 $plus.minus delta p / p$ 的粒子找到了闭合轨道。 FIT 从硬边模型产生的初始 $Y_0$ 半径值开始，即 $Y_0 = B rho / B = 250_([ k G thin c m ]) / 5_([ k G ])$ 和 $plus.minus 0.1 %$。该文件沿着这些轨迹产生场，这是 DIPOLE\[IL $=$ 2\] 的效果。包含表 14.2 的 \[\#S\_60dSectDip\_softE:\#E\_60dSectDip\_softE\] 段；只需替换 \[\#S\_60dSectDip\_hardE:\#E\_60dSectDip\_hardE\]（如表 14.1 中定义）即可使用硬边缘模型], "figures/tab_14_2.jpg", width: 90%)

参考圆弧的半径 R，使得 $integral_(upright("arc")) B thin d s = B L$ 和 L 为硬边模型中的圆弧长度。对于 $plus.minus 0.1 %$ 动量偏移处的弧也是如此。 FIT 可用于此目的（表 14.3）。

(b) 一阶运输。

这个留给读者吧。理论矩阵在式（14.6）和14.7中给出。

参考前面章节的练习，经常会进行这样的比较。

(c) 点对点聚焦。

可以使用表 14.1 的硬边模型 DIPOLE，并进行以下修改和附录，以模拟图 14.12 的对称 60$acute(upright("d"))$eg 扇区和漂移配置：

– 添加 OBJET\[KOBJ $=$ 1, IMAX $=$ 41\]，以便生成使用 $T_0 i n [ - 20 thin 20 ]$ mrad 发射的 41 个粒子，如下所示：

#codefig("figures/fig_14_13.jpg", width: 90%)

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [在 OBJET 之后添加一个长度为 $R M / tan ( 30^compose ) = 86.6025403784$ cm 的漂移，],
    [•], [在 DIPOLE 之后添加一个长度为$R M / tan ( 30^compose )$的漂移，],
    [•], [：将场指数设置为零，],
    [•], [在 DIPOLE 之后添加 AUTOREF\[I $=$ 3, I1 $=$ 1, I2 $=$ 2, I3 $=$ 3\]：这将导致计算粒子1、2、3形成的腰部位置，],
    [•], [在 AUTOREF 之后、END 之前添加 FAISTORE\[FNAME $=$ ZGOUBI.fai, IP $=$ 1\]。这会记录该位置的粒子数据。],
  )
]

#fig("14.14", [$180^compose$ 均匀场偶极子焦点处的像差曲线：二阶（六极）像差，$Y prop T^2$，典型的弯曲非线性], "figures/fig_14_14.jpg", width: 86%)

在ZGOUBI.res的执行列表中可以发现：

#codefig("figures/fig_14_15.jpg", width: 90%)

这表明AUTOREF证实了预期：找到了腰部

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [在$X C = 0$，这意味着就在下游漂流的尽头，],
    [•], [径向偏移 $Y C = 50$ cm 如预期（Y 轴原点位于 DIPOLE 曲率中心），],
    [•], [与参考系 X 轴与粒子 1 运动方向成角度 $A = 0$。],
  )
]

QED。

以下 gnuplot 脚本可用于打印图像平面上的水平相空间 T(Y)（图 14.14）

#codefig("figures/fig_14_16.jpg", width: 90%)

对于$alpha = 180^compose$ 偶极子，可以使用之前的输入数据文件，将 DIPOLE 角度更改为$A T = omega^(+) - omega^(-) = 180^compose$，例如$omega^(+) = - omega^(-) = 90^compose$。消除漂移以获得图 14.12 的$180^compose$ 扇区配置。

步长：

方法与练习 2.2(b)环形偏转器情况相同，可参考。

(d) 自旋进动。

在输入数据文件的开头添加 SPNTRK\[KSO $=$ 1\] 以跟踪旋转，从 X 轴开始对齐。跟踪自旋还需要 PARTICUL，以便定义粒子的质量、电荷和反常磁矩。

动坐标系中自旋进动角的理论值为$G gamma alpha$（式（3.32），在前面考虑的两种偏转情况下为$alpha = pi / 3$或$alpha = pi$。

这是逐步积分产生的值。

#tabimg("14.4", [输入数据文件：双焦点四极透镜双透镜透镜], "figures/tab_14_3.jpg", width: 84.4%)

#exer("14.2", [四极双极])

该问题的输入数据文件在表 14.4 中给出。

#exer("14.3", [螺线管])

(a) 近轴轨迹节距为$l = 2 pi thin B rho / B_0$ (第 14.4.3 节)。为简单起见，取 $L = 1$ m (图 14.11) 和 $B rho = 1$ T m，即 $B_0 = 2 pi$ T。假设从 $Y = Z = 1$ mm 发射的粒子为零入射角。扫描 $1 lt.eq r_0 lt.eq 200$ mm 范围内的电磁铁半径值以重现该图形。要绘制的数据（$X thin Y thin Z thin B_X$）是从 ZGOUBI.plt 中读取的。

束流光学模型如表 14.5 所示。请注意 OBJET 中 KOBJ $=$ 2 的使用，它允许使用任意初始坐标创建任意数量的粒子（这里只有一个）。 REBELOTE\[IOPT $=$ 1\] 用于重复序列，改变 SOLENOID 下的参数 $R_0$。

#tabimg("14.5", [输入数据文件：1 m 长螺线管，上游和下游边缘场范围均为 1 m。初始线圈半径为 $r_0 = 0.1$ cm，（由 REBELOTE）在 $1 lt.eq r_0 lt.eq 20$ cm 范围内进行扫描。对于每个$r_0$，发射一个粒子，初始位置为$Y = Z = 1$ mm，初始角度为$T = P = 0$], "figures/tab_14_4.jpg", width: 90%)

(b) 为了进行比较，必须针对矩阵传输螺线管模型的理论长度 L 计算理论矩阵 (式（14.35）)。跟踪必须在螺线管的上游和下游延伸，其距离远大于螺线管直径（后者决定磁场下降范围，式（14.30）（表 14.7）。

#tabimg("14.6", [输入数据文件：沿螺线管中心轴跟踪粒子，生成 3 m 长的一维场图，网格步长 5 cm], "figures/tab_14_5.jpg", width: 90%)

#tabimg("14.7", [输入数据文件：跟踪螺线管中的粒子，与表 14.6 的输入数据文件类似，但使用场映射模型], "figures/tab_14_6.jpg", width: 90%)

(c) 螺线管场的一维（轴上）场图$B_(X thin i) ( X_i )$，可以通过沿螺线管轴跟踪粒子来简单地生成。它必须在螺线管的上游和下游延伸，其距离远大于螺线管直径。积分步长就是网格尺寸，取厘米范围（$lt.tilde r_0$），这里是5厘米。中间阶段是必要的，其中包括从 ZGOUBI.plt 读取$X thin B_X ( X )$，并以适合关键字 BREVOL 使用的格式将其重写到专用 ASCII 文件中。

用于生成场并记录到 ZGOUBI.plt 的输入文件如表 14.6 所示。

类似的练习，生成一维场图并使用 BREVOL，可以在 ZGOUBI SourceForge 存储库 \[14\] 中找到。

#block(width: 100%, above: 0.8em, below: 0.4em)[
  #set par(first-line-indent: 0pt, leading: 0.7em)
  #set text(size: 7.9pt, fill: luma(108))
  开放获取 本章根据知识共享署名 4.0 国际许可证 (http:\//creativecommons.org/licenses/by/4.0/) 的条款获得许可，该许可证允许以任何媒介或格式使用、共享、改编、分发和复制，只要您对原作者和来源给予适当的认可，提供知识共享许可证的链接并表明是否进行了更改。除非材料的出处另有说明，本章中的图像或其他第三方材料均包含在本章的知识共享许可中。如果材料未包含在本章的知识共享许可中，并且您的预期用途不受法律法规允许或超出了允许的用途，则您将需要直接获得版权所有者的许可。
]

#heading(level: 2, outlined: true, bookmarked: true)[参考文献]

#bibitem("1", [Zgoubi Users’ Guide, updated Sourceforge version (at revision 2037, here): https:\//sourceforge.net/p/zgoubi/code/HEAD/tree/trunk/guide/Zgoubi.pdf. Méot, F.: Zgoubi Users’ Guide. Report BNL-98726-2012-IR, C-A/AP 470 (2012). https:\//www.osti.gov/servlets/purl/1062013])

#bibitem("2", [The AGS at the Brookhaven National Laboratory. https:\//www.bnl.gov/rhic/AGS.asp])

#bibitem("3", [The CERN PS. https:\//home.cern/science/accelerators/proton-synchrotron])

#bibitem("4", [J.T. Volk, Experiences with permanent magnets at the Fermilab recycler ring. James T Volk 2011 JINST6 T08003. https:\//iopscience.iop.org/article/10.1088/1748-0221/6/08/T08003/pdf])

#bibitem("5", [F. Méot, F. Lemuet, Developments in the ray-tracing code Zgoubi for 6-D multiturn tracking in FFAG rings. NIM A 547, 638–651 (2005)ADShttps:\//doi.org/10.1016/j.nima.2005.03.156])

#bibitem("6", [H.A. Enge, Deflecting magnets, in Focusing of Charged Particles, vol. II ed. by A. Septier (Academic Press Inc., 1967), pp. 203–264])

#bibitem("7", [Y. Dutheil, et al., A model of the AGS based on stepwise ray-tracing through the measured field maps of the main magnets, in Proceedings of IPAC2012, New Orleans, Louisiana, USA, TUPPC101, pp. 1395–1399. https:\//accelconf.web.cern.ch/IPAC2012/papers/tuppc101.pdf; F. Méot, et al., Modeling of the AGS using zgoubi - status, in Proceedings of IPAC2012, New Orleans, Louisiana, USA, MOPPC024, pp. 181–183. https:\//accelconf.web.cern.ch/IPAC2012/papers/moppc024.pdf])

#bibitem("8", [R.E. Thern, E. Bleser, The dipole fields of the AGS main magnets, BNL-104840-2014-TECH, 1/26/1996. https:\//technotes.bnl.gov/PDF?publicationId=31175])

#bibitem("9", [F. Méot, L. Ahrens, K. Brown, et al., A model of polarized-beam AGS in the ray-tracing code Zgoubi. BNL-112453-2016-TECH, C-A/AP/566 (2016). https:\//technotes.bnl.gov/PDF?publicationId=40470, https:\//www.osti.gov/biblio/1336073])

#bibitem("10", [G. Leleux, Accélérateurs Circulaires. Lectures at the Institut National des Sciences et Techniques du Nucléaire, CEA Saclay (1978). (unpublished)])

#bibitem("11", [Credit: Brookhaven National Laboratory. https:\//www.flickr.com/photos/brookhavenlab/8495311598/in/album-72157611796003039/])

#bibitem("12", [M.W. Garrett, Calculation of fields \[...\] by elliptic integrals. J. Appl. Phys. 34(9) (1963)])

#bibitem("13", [F. Méot, Zgoubi Users’ Guide. https:\//www.osti.gov/biblio/1062013-zgoubi-users-guide Sourceforge revision 1379 (2020-02-29). https:\//sourceforge.net/p/zgoubi/code/HEAD/tree/trunk/guide/Zgoubi.pdf])

#bibitem("14", [https:\//sourceforge.net/p/zgoubi/code/HEAD/tree/branches/exemples/KEYWORDS/BREVOL/])
