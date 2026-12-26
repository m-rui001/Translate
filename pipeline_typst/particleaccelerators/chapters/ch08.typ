#import "../template.typ": *

#heading(level: 1, outlined: true, bookmarked: true)[第 8 章　弱聚焦同步加速器]

#abstract-box[
  #text(weight: "bold", fill: accent)[摘要]　本章介绍弱聚焦同步加速器，以及模拟练习所需的理论材料。首先简要回顾历史背景，然后基于前面章节介绍的基本带电粒子光学和加速概念，继续介绍弱聚焦同步加速器原理和方法所依赖的束流光学和加速技术。它进一步解决了以下几个方面： – 固定闭合轨道， – 周期结构， – 周期运动稳定性， – 光学功能， – 同步加速器运动， – 去极化共振。弱聚焦同步加速器晶格的模拟只需要两个光学元件：DIPOLE或BEND来模拟组合功能偶极子，以及DRIFT来模拟直线部分。加速需要第三个元素 CAVITE。使用 zpop 计算同步辐射 (SR) 坡印廷和光谱亮度。颗粒物监测需要前面章节中介绍过的关键字，包括FAISCEAU、FAISTORE、PICKUPS 等。自旋运动计算和监测采用 SPNTRK、SPNPRT 和 FAISTORE。光学匹配和优化使用FIT\[2\]。使用 INCLUDE，主要是为了缩短输入数据文件。 SYSTEM 主要用于使用 gnuplot 来结束对一些特定图形（轨道、场等）的模拟，这些图形是通过从输出文件读取数据而获得的，例如 ZGOUBI.fai（由使用 FAISTORE 产生的结果）、ZGOUBI.plt（由 IL $=$ 2 产生的结果）或由 PRINT 产生的其他 ZGOUBI.\*.out 文件命令。
]

#heading(level: 2, outlined: true, bookmarked: true)[8.1　引言]

同步加速器是 20 世纪 40 年代中期相位聚焦谐振加速概念的成果 \[1, 2\]。 1946 年，在使用固定 RF 的现有电子感应加速器中，通过将电子加速从 4 MeV 到 8 MeV，证明了相位聚焦或同步加速，磁场缓慢变化，以将束流保持在恒定轨道和恒定 RF 相位上 \[3\]。这一原理验证之后，GEC 建造并运行了 70 MeV 同步加速器（弱聚焦……当时别无选择）。后者恰好是第一次观察可见光超强反射的机会，这是由于真空室由玻璃制成的偶然结果\[4\]。观察结果包括，当能量降低至 40 MeV#footnote[在 70 MeV 下，弯曲半径为 0.5 m，临界波长 $lambda_c = 4 pi rho / 3 gamma^3$ (第 5.2.3 节) 落在可见光范围内。]; 时，辐射颜色从蓝色变为黄色\[5\]——更多内容见坡印廷模拟练习 8.3。当时对辐射特性进行了测量，而 SR 获得了束流监测工具的地位，这是一个长故事的开始，仍在进行中......

同步加速器的弱聚焦同步加速器版本中的横向束流限制，加速到最高能量所需的数千圈，是基于当时已知的技术，继承自回旋加速器和电子感应加速器：弱聚焦，

相位聚焦指出，如果束中的粒子到达振荡电压的适当相位（同步相位）附近的加速间隙，从而使束在加速过程中保持在一起，则获得纵向运动的稳定性（纵向聚焦）。同步加速器通常在非等时状态下运行：公转周期随能量变化。因此，RF，$f_(upright("rf")) = h f_(upright("rev"))$，必须从注入到最高能量连续变化，以便在同步相位上保持加速束。同步加速器中的参考轨道通过与加速度同步地倾斜主偶极子中的引导场来保持恒定半径，如电子感应加速器 \[6\]。

同步加速器概念提高了当时粒子加速器的能量范围。它导致了一系列能量不断增加的质子环的构建\[8\]：伯明翰（1953）的1 GeV，Cosmotron（布鲁克海文国家实验室，1953-1969）的3.3 GeV，Bevatron（伯克利，1954-1993）的6.2 GeV，同步相位加速器（JINR，杜布纳，1957-2003），以及 20 世纪 50 年代末的其他一些人。弱聚焦磁体体积相当庞大，对进一步增加能量造成了实际限制。#footnote[据说，在杜布纳同步相位加速器的真空室中骑自行车是可能的。]; 这个问题通过 20 世纪 50 年代初期设计的强聚焦方法 (第 9 章) 得到了解决。这些第一台弱聚焦同步加速器的总体布局包括直线部分（通常为 4，图 8.1 和 8.2），以允许插入注入和提取系统、加速腔、轨道校正和束流监测设备（图 8.3）。

#fig("8.1", [SATURNE 1 \[7\]，一个 3 GeV、4 周期、周长 68.9 m 的弱聚焦同步加速器，建于 1956 年至 1958 年。前景中可以看到注入管线。注入来自 3.6 MeV Van de Graaff（不可见）], "figures/fig_8_0.jpg", width: 86%)

#fig("8.2", [SATURNE 1 偶极子的切片 \[7\]。轻微的间隙逐渐变细，向外增加，决定了弱指数条件$0 < n < 1$], "figures/fig_8_1.jpg", width: 84.2%)

#fig("8.3", [洛马琳达大学医学同步加速器 \[9\]，1989 年在设计它的费米实验室国家加速器实验室进行调试期间], "figures/fig_8_2.jpg", width: 86%)

弱聚焦同步加速器应用于固定目标核与粒子物理、材料科学、医学、工业等领域。值得注意的是，它是对撞机环历史上的一个里程碑（如果不是起点#footnote[MURA 小组构建的第三个电子模型是 50 MeV 固定场交变梯度 (FFAG) 环，于 1961 年开始，在对撞机模式下使用两束反向旋转电子束运行 \[12, 13\]。];），AdA Anello di Accumulazione，它展示了长期束流存储（和 Touschek 效应），并在早期产生了第一次 e+e- 碰撞20 世纪 60 年代，是一个弱聚焦同步加速器，一个基于 $n = 0.55$ 梯度偶极子的 250 MeV 环 \[14\]。

#fig("8.4", [建设中的阿贡 ZGS \[15\]。 12 GeV、8 偶极子、4 周期、周长 172 m、楔形聚焦同步加速器。背景中环内外的两个人可以了解磁铁的大小], "figures/fig_8_3.jpg", width: 86%)

偏振束流

同步加速器允许将偏振束流加速到高能。#footnote[偏振质子束和氘核束已在静电柱 (第 2.1 节) 中加速，不久之后在回旋加速器中加速，此时偏振束源可用。]; 阿贡 ZGS（零梯度同步加速器）从早期就考虑了这种可能性，这是一个 12 GeV 弱聚焦同步加速器，运行于 1964 年至 1979 年 \[16\]（图 8.4）。 ZGS 将偏振质子束加速至 17.5 GeV/c，具有明显的偏振度 \[17\]。偏振保持技术包括谐波轨道校正和最强去偏振共振下的快速贝塔振荡工作点跳跃\[18\]（参见第 8.2.4 节，图8.19）。进行实验以评估强聚焦同步加速器中偏振传输的可能性以及对撞机中潜在的偏振寿命\[19\]。极化氘核的加速是在 20 世纪 70 年代末实现的\[20\]。

弱聚焦同步加速器至今仍然是热门话题，很大程度上是因为它相对简单，低能束应用中相对较低的电流不是问题，例如在强子治疗中（图 8.3）\[10, 11\]。它只需要单一类型的简单弱梯度偶极子、单一电源、单一加速间隙。与（同步）回旋加速器相比，它具有在需要时束流操纵灵活性的优点。

#heading(level: 2, outlined: true, bookmarked: true)[8.2　基本概念与公式]

同步加速器基于两个关键原理。首先，缓慢变化的磁场在加速过程中保持恒定的轨道，

#eqn("8.1", $
B ( t ) thin rho = p ( t ) / q thin quad rho = c o n s t a n t thin
$)

其中 p(t) 为粒子动量，$rho$ 为偶极子的弯曲半径。其次，纵向相位稳定性可以实现同步加速。在速度随能量变化不可忽视的情况下（非超相对论粒子），后者需要调制加速电压频率以满足

#eqn("8.2", $
f_(upright("rf")) ( t ) = h f_(upright("rev")) ( t ) #h(2em) upright("with h an integer")
$)

加速电压振荡和粒子旋转之间的同步使束团保持同步相位。在电子高于几兆伏的情况下，同步加速在技术上更简单，因为不需要频率调制。例如，从 10 MeV 的$v / c = 0.9987$ 到$v / c arrow.r 1$，旋转频率的相对变化相当于$delta f_(upright("rev")) / f_(upright("rev")) = delta beta / beta < 0.0013$。

一方面是变化的场和射频，另一方面是固定轨道，这是与回旋加速器相比的重大演变，在回旋加速器中，场和射频是固定的，加速轨道呈螺旋状向外延伸。固定轨道减少了各个引导磁体的径向范围，从而允许形成由圆形偶极子串组成的结构。相反，同步回旋加速器使用单个大型偶极子（铁的体积随束刚性增加超过二次方），其径向范围较宽，允许场积分跨度超过$integral.cont B_(upright("injection")) thin d l = frac(2 pi p_(upright("min")), q) thin - thin integral.cont B_(upright("extraction")) thin d l = frac(2 pi p_(upright("max")), q)$。

弱聚焦同步加速器中使用弱折射率（$- 1 < k < 0$、第 3.2.2 节）和/或楔形聚焦（参见第 14.4.1 节）。横向稳定性仅基于 Argonne ZGS 的后者。 ZGS 的弱聚焦导致弱去极化共振，这在这方面是一个优势 \[19\]。

同步加速器是一种脉冲加速器，因为需要倾斜磁场以保持恒定轨道。加速从注入到最高能量重复循环。循环重复率取决于电源类型。如果斜坡使用恒定电动势，则

#eqn("8.3", $
B ( t ) prop ( 1 - e^(- t / tau) ) = 1 - [1 - (t / tau) + (t / tau)^2 - . . .] approx t / tau
$)

基本上是线性的。 $dot(B) = d B / d t$ 不超过几特斯拉/秒，加速循环的重复率约为赫兹量级。相反，如果磁体绕组是谐振电路的一部分，则磁场会从注入阈值振荡到最大值 $B ( t ) : B_0 arrow.r B_0 + hat(B)$，如电子感应加速器中那样。在这种情况下，重复率可以高达几十赫兹。无论如何，在这两种情况下，B 都会施加其定律，并且其他量（特别是 RF 频率）也将遵循。

为了比较：在同步回旋加速器中，场是恒定的，因此加速可以在电压频率摆动允许的范围内尽可能快地循环（通常的做法是数百赫兹）。保守的每转 10 kV 需要 10,000 转，质子才能达到 100 MeV，速度 $0.046 < v / c < 0.43$ 从 1 到 100 MeV。为了简单起见，以$v approx c$为例，几米的周长，加速度因此需要$approx 10^4 times cal(C) / c approx$毫秒，可能允许kHz范围内的重复率，超过快速循环脉冲同步加速器所能达到的数量级。

#heading(level: 3, outlined: true, bookmarked: true)[8.2.1　周期稳定性]

本节介绍横向聚焦的各种要素以及周期稳定的条件。它以经典回旋加速器第 3 章中引入的材料为基础。

#heading(level: 4, outlined: true, bookmarked: true)[闭合轨道]

闭合轨道是固定的，如电子感应加速器中一样，并通过确保满足式（8.1） 的关系在加速过程中保持不变。在完美的环中，闭合轨道沿着弯曲磁体中的弧线并沿着漂移直线，如图 8.5 所示。粒子运动在 Serret-Frénet 框架 (O; s, x, y) 中定义，图 3.8。

#fig("8.5", [一个四重对称结构，有四个长度为 2l 的漂移空间。参考动量$p_0$的轨道长度为$cal(C) = 2 pi rho_0 + 8 l$。 (O; s, x, y) 是沿着参考轨道的移动坐标系。动量轨道$p = p_0 + Delta p$（此处为$Delta p < 0$）与参考轨道的距离恒定为$Delta x = D_x frac(Delta p, p_0)$], "figures/fig_8_4.png", width: 86%)

#heading(level: 4, outlined: true, bookmarked: true)[横向聚焦]

轴对称偶极子场中绕参考闭合轨道的径向运动稳定性需要场指数 (第 3.2.2 节)，

#eqn("8.4", $
n = - rho_0 / B_0 frac(partial B_y, partial x)|_(upright(x = 0 thin y = 0))
$)

在偶极子中的参考弧上计算的该量满足弱聚焦条件（式（3.12）和$n = - k$）

#eqn("8.5", $
0 < n < 1
$)

这种条件可以通过锥形间隙（如图 SATURNE 1 偶极子，图 8.2）获得，从而产生径向和轴向聚焦（图 8.6 和 8.7）。请注意此处的符号约定，与回旋加速器使用的符号约定相反（式（3.11）。无论是否存在漂移，该条件都成立。添加漂移会定义两个半径，即，

#fig("8.6", [几何聚焦：在聚焦指数为$n = 0$的扇形偶极子中，等动量的平行入射光线经历相同的曲率半径$rho$，因此它们的轨迹会聚，因为外部轨迹在场中具有较长的路径。索引值 n $=$ 1 消除了该效果：平行入射光线平行出射], "figures/fig_8_5.png", width: 86%)

#fig("8.7", [轴向运动稳定性需要正确塑造磁力线：$B_y$ 必须随半径减小。拉普拉斯力以速度将正电荷（位于 I 处）拉向页面外，朝向中平面。增加场梯度（n 更接近 1，间隙打开得更快）会增加聚焦], "figures/fig_8_6.png", width: 86%)

(i) 磁体曲率半径$rho_0$，

(ii) 平均半径$R = thin cal(C) / 2 pi thin = rho_0 + N l / pi$（其中$cal(C)$为参考闭合轨道的长度，N为漂移数，2l其长度）（图8.5）也可以写成

#eqn("8.6", $
R = rho_0 ( 1 + k ) thin #h(2em) k = frac(N l, pi rho_0)
$)

添加漂移空间会降低环周围的平均聚焦。

几何聚焦

横向运动稳定域的极限 $n arrow.r 1$ 对应于几何聚焦的取消（图 8.6）：在恒定场偶极子（径向场指数 n $=$ 0）中，以较大（相应较小）半径进入磁体的平行轨迹在磁场中的较长（相应较短）路径导致收敛。如果曲率中心与入口半径无关，则此效果会被取消（即，无论入口半径如何，弯曲角度都相同）：$O O' = 0$、$O'' O = 0$。如果外（内）半径处的轨迹经历更小（更大）的场以满足$B L = B rho thin = C^(s t)$，就会发生这种情况。微分 $B rho = C^(s t)$ 得到 $frac(Delta B, B) + frac(Delta rho, rho) = 0$，与 $Delta rho = Delta x$，因此产生 $n = - rho_0 / B_0 frac(Delta B, Delta x) = 1$。与曲率相关的焦距为（式（3.13）与$R = rho_0$）$f = rho_0^2 / cal(L)$。

楔形聚焦

可以使用入口和出口楔角来保证横向聚焦，图8.8：打开磁扇区增加水平聚焦（并减少垂直聚焦）；关闭磁区会产生相反的效果（参见第 14.4.1 节）。

#fig("8.8", [左：调焦楔（$epsilon < 0$）；打开该扇区会增加水平聚焦并减少垂直聚焦。右：散焦楔子 ($epsilon > 0$)，关闭扇区，具有相反的效果。这就是 ZGS 零梯度偶极子聚焦的起源], "figures/fig_8_7.png", width: 86%)

在楔子处，轨迹经历与到光轴的距离成比例的偏差，相当于

#eqn("8.7", $
Delta x' = frac(tan epsilon, rho_0) Delta x thin quad Delta y' = - frac(tan ( epsilon - psi ), rho_0) Delta y
$)

角度$psi$ 是对边缘场范围的校正（式（14.20）；对垂直聚焦的影响为一阶，水平聚焦为二阶。

刻画磁体间隙以调整焦距使磁体变得复杂；平行间隙$n = 0$使其更简单，因此边缘聚焦可能是首选。该方法有利于 ZGS 中偏振束流的加速，因为在八个主要偶极子的 EFB 处遇到的径向场分量（负责去偏振）因此很弱 \[17\]。在高能量下保持束流偏振需要严格控制调谐，通过在偶极子末端添加极面绕组来实现 0.01 级的控制 \[21, 22\]。

弱聚焦方法的缺点包括径向和轴向聚焦的相互依赖性，请参见下面的工作点部分。

#heading(level: 4, outlined: true, bookmarked: true)[贝塔振荡运动]

运动坐标系中运动的一阶微分方程（图 8.5）由洛伦兹方程导出

#eqn("8.8", $
frac(d m arrow(v), d t) = q arrow(v) times arrow(B) arrow.r.double m frac(d, d t) mat(delim: "{", frac(d s, d t) arrow(s); frac(d x, d t) arrow(x); frac(d y, d t) arrow(y)) = q mat(delim: "{", (frac(d x, d t) B_y - frac(d y, d t) B_x) arrow(s); - frac(d s, d t) B_y arrow(x); frac(d s, d t) B_x arrow(y))
$)

弱折射率偶极场中的运动在第 3.2.2 节，经典回旋加速器章节中解决：在式（3.7）中将$rho$替换为R，$n = - rho_0 / B_0 frac(partial B_y, partial x)$替换为$- k$ (式（3.11），并在参考轨道上进行评估。移动坐标系中横向场分量的泰勒展开导致

#eqn("8.9", $
& B_y ( rho ) |_(upright(y = 0)) = B_0 ( 1 - n x / rho_0 ) + cal(O) ( x^2 )\
 & B_x ( 0 + y ) = - n B_0 / rho_0 y + cal(O) ( y^3 )
$)

假设横向稳定性：$0 < n < 1$。在近似 $d s approx v d t$ (式（3.14） 式（8.8）) 中，和 8.9 导出运动微分方程

#eqn("8.10", $
frac(d^2 x, d s^2) + frac(1 - n, rho_0^2) x = 0 thin quad frac(d^2 y, d s^2) + n / rho_0^2 y = 0
$)

在由梯度偶极子、楔子和漂移空间组成的周期结构中，运动微分方程采用希尔方程的一般形式，即（u代表x或y），

#eqn("8.11", $
mat(delim: "{", align: #left, frac(d^2 u, d s^2) + K_u (s) u = 0 quad K_u (s + S) = K_u (s); "偶极磁铁内：" quad K_x = frac(1 - n, rho_0^2), quad K_y = frac(n, rho_0^2); "在" s = s_0 "处的楔角：" quad K_((x, y)) = frac(plus.minus tan epsilon, rho_0) delta (s - s_0); "漂移空间内：" quad frac(1, rho_0) = 0, quad K_x = K_y = 0)
$)

这里$K_(upright("u")) ( s )$ 是周期性的，$S = 2 pi R / N$（$S = cal(C) / 4$ 例如在 4 周期环中，图 8.1 和 8.5）。

式（8.11） 的解并不像回旋加速器中那样简单，其中环周围有一个常数 $K_(upright("u"))$（式（3.15） 导致正弦运动（式（3.17））。正弦运动增加了漂移，但仍然是一个合理的近似值，请参见下文，弱聚焦近似值。

Floquet 建立\[23\]，带周期系数的 Hill 二阶微分方程的两个独立解具有形式\[24\]

#eqn("8.12", $
cases(delim: "{",
  u_1 ( s ) & = sqrt(beta_(upright("u")) ( s )) thin e^(i integral_0^s frac(d s, beta_(upright("u")) ( s ))),
  d u_1 ( s ) / d s & = frac(i - alpha_(upright("u")) ( s ), beta_(upright("u")) ( s )) thin u_1 ( s )
) quad upright("and") quad cases(delim: "{",
  u_2 ( s ) & = u_1^(*) ( s ),
  d u_2 ( s ) / d s & = d u_1^(*) ( s ) / d s
)
$)

其中 $beta_(upright("u")) ( s )$ 和 $alpha_(upright("u")) ( s ) = - beta'_(upright("u")) ( s ) / 2$ 是周期函数，由此得出

#eqn("8.13", $
u_(upright(1\
2)) ( s + S ) = u_(upright(1\
2)) ( s ) thin e^(plus.minus i integral_(upright(s_0))^s frac(d s, beta_(upright("u")) ( s )))
$)

，其中$integral_(upright(s_0))^s frac(d s, beta_(upright("u")) ( s ))$是电子感应加速器相位超前，从原点$s_0$开始。希尔方程的实数解是线性组合$A thin u_1 ( s ) + A^(*) thin u_2^(*) ( s )$。将$A = 1 / 2 sqrt(epsilon_(upright("u")) / pi) e^(i phi.alt)$按照常规记法，$phi.alt$原点$s = s_0$的运动相位，式（8.11）的通解为

#eqn("8.14", $
cases(delim: "{",
  u ( s ) & = sqrt(beta_(upright("u")) ( s ) epsilon_(upright("u")) / pi) thin cos (integral_(upright(s_0))^s frac(d s, beta_(upright("u"))) + phi.alt),
  u' ( s ) & = - sqrt(frac(epsilon_(upright("u")) / pi, beta_(upright("u")) ( s ))) thin sin (integral_(upright(s_0))^s frac(d s, beta_(upright("u"))) + phi.alt) + alpha_(upright("u")) ( s ) thin cos (integral_(upright(s_0))^s frac(d s, beta_(upright("u"))) + phi.alt)
)
$)

运动的 Courant-Snyder 不变量为

#eqn("8.15", $
epsilon_(upright("u")) / pi = frac(1, beta_(upright("u")) ( s )) [u^2 + (alpha_(upright("u")) ( s ) u + beta_(upright("u")) ( s ) u')^2]
$)

在周期结构的给定方位角 s 处，观察到的逐向运动位于该椭圆上（图 8.9）。椭圆的形状和方向通过$alpha_(upright("u")) ( s )$（s很小）和$beta_(upright("u")) ( s )$（弱调制）各自的局部值对观测方位角s有弱依赖性，并且其面积$epsilon_(upright("u"))$是一个不变量。 式（8.14）取$alpha_(upright("u")) ( s ) = 0$（椭圆直立处的观测方位角s）表明沿椭圆的运动是顺时针方向。请注意，在坐标系 $( u thin (alpha_(upright("u")) ( s ) u + beta_(upright("u")) ( s ) u') )$ 中，粒子在半径为 $epsilon_(upright("u")) / pi$ 的圆上移动。

#fig("8.9", [在 ZGS 43 m 单元中经过一千次，在长漂移的中心观察到，其中$alpha_x ( s ) = 0$，实现了直立水平 Courant-Snyder 不变量。前五次经过已标记，运动按顺时针方向进行，细胞相位提前$0.21 times 2 pi$。椭圆的长宽比仅弱取决于 s，其面积（此处$epsilon_(upright("x")) = 100 pi thin mu$ m）是运动的不变量], "figures/fig_8_8.png", width: 86%)

N 周期环中的相位超前一圈（从椭圆上的一个位置到下一个位置，图 8.9）产生波数

#eqn("8.16", $
nu_(upright("u")) = frac(1, 2 pi) integral_(upright(s_0))^(s_0 + N S) frac(d s, beta_(upright("u")) ( s )) = frac(N, 2 pi) integral_(upright("period")) frac(d s, beta_(upright("u")) ( s )) = frac(N mu_(upright("u")), 2 pi)
$)

弱聚焦近似

在圆柱对称结构中，正弦运动是一阶运动微分方程的精确解（式（3.16）和3.17，经典回旋加速器章节），系数$K_x = ( 1 - n ) / rho_0^2$和$K_y = n / rho_0^2$与s无关。添加漂移空间导致希尔微分方程具有周期系数$K ( s + S ) = K ( s )$（式（8.11），解为伪简谐运动（式（8.14））。由于弱聚焦，波束包络仅受到弱调制（参见下文），因此也是$beta_(upright("u")) ( s )$。在实践中，调制$beta_(upright("u")) ( s )$ 不超过几个百分点，证明引入平均值 $overline(beta)_(upright("u"))$ 来近似相位超前是合理的

#eqn("8.17", $
integral_0^s frac(d s, beta_(upright("u")) ( s )) approx s / overline(beta)_(upright("u")) = nu_(upright("u")) s / R
$)

通过将此近似应用于每周期的相位超前，可以得到正确的等式，即

#eqn("8.18", $
mu_(upright("u")) = integral_(upright(s_0))^(s_0 + S) frac(d s, beta_(upright("u")) ( s )) approx S / overline(beta_(upright("u")))
$)

并引入N周期光学结构的波数（式（8.16），使得

#eqn("8.19", $
overline(beta_(upright("u"))) = R / nu_(upright("u"))
$)

贝塔振荡的波长。使用$k lt.double 1$并使用式（8.23），

#eqn("8.20", $
overline(beta_x) = frac(rho_0 ( 1 + k / 2 ), sqrt(1 - n)) thin quad overline(beta_y) = frac(rho_0 ( 1 + k / 2 ), sqrt(n))
$)

代入$nu_(upright("u")) s / R$到$integral frac(d s, beta_(upright("u")) ( s ))$，得到近似解

#eqn("8.21", $
cases(delim: "{",
  u ( s ) & approx sqrt(beta_(upright("u")) ( s ) epsilon_(upright("u")) / pi) thin cos (nu_(upright("u")) s / R + phi.alt),
  u' ( s ) & approx - sqrt(frac(epsilon_(upright("u")) / pi, beta_(upright("u")) ( s ))) thin sin (nu_(upright("u")) s / R + phi.alt) + alpha_(upright("u")) ( s ) thin cos (nu_(upright("u")) s / R + phi.alt)
)
$)

束流包络

束流包络$hat(u) ( s )$（u 代表 x 或 y）由最大不变量 $epsilon_(upright("u")) / pi$ 上的粒子确定。它完全由下式给出

#eqn("8.22", $
hat(u) ( s ) = plus.minus sqrt(beta_(upright("u")) ( s ) epsilon_(upright("u")) / pi)
$)

#fig("8.10", [沿着 ZGS 2 偶极子 43 m 单元的多圈粒子偏移（绝对值 |x(s)| 和 |y(s)|）。运动极值（$[beta_(upright("u")) ( s ) epsilon_(upright("u")) / pi]^(1 / 2)$、式（8.22） 与包络相切，分别是水平（红色，穿过偶极子）和垂直（蓝色）。包络仅受到弱调制。它们具有细胞的对称性], "figures/fig_8_9.png", width: 86%)

由于 $beta_(upright("u")) ( s )$ 是 S 周期的，因此包络 $hat(u) ( s + S ) = hat(u) ( s )$ 也是 S 周期的。在具有对称性的单元中，束流包络具有相同的对称性，如图 8.10 中的 ZGS 所示：相对于单元中心的对称性。包络极值位于$beta_(upright("u")) ( s )$极值处，即$d hat(u) ( s ) / d s prop beta'_(upright("u")) ( s ) = 0$或$alpha_(upright("u")) = 0$为$beta'_(upright("u")) = - 2 alpha_(upright("u"))$。

工作点

同步加速器的“工作点”是加速器工作的波数对$( nu_x thin nu_y )$，它充分表征了聚焦。在圆柱对称结构中（如经典回旋加速器）$nu_x = sqrt(1 - n)$和$nu_y = sqrt(n)$（式（3.18）使得$nu_x^2 + nu_y^2 = 1$：当径向场指数n改变时，工作点保持在稳定图（或“调谐图”）中半径为1的圆上， 8.11）如果添加漂移空间，从式（8.19）和8.20，有$1 + k / 2 approx sqrt(R / rho_0)$（式（8.6））

#eqn("8.23", $
nu_x approx sqrt(( 1 - n ) R / rho_0) thin quad nu_y approx sqrt(n R / rho_0) thin #h(2em) nu_x^2 + nu_y^2 approx R / rho_0
$)

因此工作点位于半径为$sqrt(R / rho_0) > 1$的圆上（图8.11），曲调不能超出限制

#eqblock($
0 < nu_(upright(x thin thin y)) lt.tilde sqrt(R / rho_0)
$)

水平和垂直聚焦不是独立的（式（8.11）：如果$nu_x$ 增加，则$nu_y$ 减少，反之亦然。这是缺乏灵活性的问题，强聚焦通过提供两个允许单独调节的旋钮来克服。

#fig("8.11", [曲调图中工作点的位置。 (A) 旋转对称场：$( nu_x thin nu_y )$ 在半径为 1 的圆上； (B) 索引为$0 < n < 1$且漂移空间为$( nu_x thin nu_y )$的扇形场位于半径为$sqrt(R / rho_0)$的圆上； (C) 聚焦能力强，AG指数$| n | gt.double 1$或分离功能：$nu_x$和$nu_y$较大，独立设置], "figures/fig_8_10.png", width: 86%)

偏离动量轨道；周期性色散

在$Delta p / p_0$ 的线性近似中，动量偏移$Delta p = p - p_0$ 将mv 更改为式（8.8） 中的$m v ( 1 + Delta p / p_0 )$。这将水平运动方程 (式（8.10） 更改为

#eqn("8.24", $
frac(d^2 x, d s^2) + K_x x = 1 / rho_0 frac(Delta p, p_0) thin quad upright("or") quad frac(d^2 x, d s^2) + K_x (x - frac(1, rho_0 K_x) frac(Delta p, p_0)) = 0
$)

改变变量$x - frac(1, K_x rho_0) frac(Delta p, p_0) arrow.r x$（与$1 / thin rho_0 K_x = rho_0 / ( 1 - n )$）可恢复未受扰动的运动方程；因此不同动量$p = p_0 + Delta p$的轨道被分开

#eqn("8.25", $
Delta x = frac(rho_0, 1 - n) frac(Delta p, p_0)
$)

（图8.12）。引入几何半径$R = ( 1 + k ) rho_0$（式（8.6）来考虑增加的漂移，这会产生色散函数

#eqn("8.26", $
D_x = frac(Delta x, Delta p / p_0) equiv frac(Delta R, Delta p / p_0) = frac(R, ( 1 - n ) ( 1 + k )) = frac(rho_0, 1 - n) thin quad upright("constant") thin p o s i t i v e
$)

$D_x$ 是轨道的色散，一个与 s 无关的量：在轴对称结构中，无论是否包含漂移部分（图 8.5）（例如经典和 AVF 回旋加速器），比率 $Delta x thin / thin Delta p / p_0$ 与方位角 s 无关，即围绕环的色轨道相对于参考轨道是恒定的。

#fig("8.12", [在径向指数为 $n eq.not 0$ 的扇形偶极子中，闭合轨道遵循恒定场弧。位于 $p_0 + Delta p$ 的闭合轨道遵循半径为 $rho_0 + Delta rho$、$Delta rho = Delta p / ( 1 - n ) q B_0$ 的圆弧], "figures/fig_8_11.png", width: 86%)

鉴于$n < 1$，

– 更高动量轨道，$p > p_0$，具有更大的半径，

– 较低动量轨道，$p < p_0$，半径较小。

非动量粒子的水平运动是贝塔振荡运动（$u = x$ 的希尔式（8.21）的解）和非齐次方程的特定解（式（8.24），即

#eqn("8.27", $
x ( s ) = sqrt(beta_(upright("u")) ( s ) epsilon_(upright("u")) / pi) thin cos (nu_(upright("u")) s / R + phi.alt) + frac(rho_0, 1 - n) frac(Delta p, p_0)
$)

垂直运动不变。

色轨道长度

在轴对称结构中，动量差异导致的闭轨长度差异$Delta cal(C) = 2 pi Delta R$ 来自偶极子，因为所有轨道在漂移中都是平行的（图 8.5）。因此，根据式（8.26），相对闭轨道延长因子或动量压缩为

#eqn("8.28", $
alpha = frac(Delta cal(C), cal(C)) #scale(x: 180%, y: 180%)[/] frac(Delta p, p_0) equiv frac(Delta R, R) #scale(x: 180%, y: 180%)[/] frac(Delta p, p_0) = frac(1, ( 1 - n ) ( 1 + k )) approx 1 / nu_x^2
$)

与 $k = N l / pi rho_0$ (式（8.6）)。请注意，为旋转对称结构建立的动量压实与水平波数之间的关系$alpha approx 1 / nu_x^2$ (式（3.22）) 在添加漂移时仍然成立。

#heading(level: 3, outlined: true, bookmarked: true)[8.2.2　加速]

同步加速器中的磁场 B 在加速过程中发生变化（由磁体电源执行的函数），同时束团动量 p 发生变化（由加速腔执行的函数），从而使束流保持在设计轨道上。考虑到所涉及的能量，磁体供应遵循其定律 B(t)（图 8.13），并且腔体会尽力遵循该定律。通过尽可能确保加速电压$hat(V) ( t ) sin omega_(upright("rf")) t$与公转运动保持同步，

#fig("8.13", [在脉冲同步加速器中循环 B(t)。忽略饱和度，斜坡期间的 B(t) 与磁体电源电流 I(t) 成正比。束流注入发生在 A 区域的低场处，而引出发生在高场平台的顶部能量处。 (AB)：场加速（加速）； (BC)：平顶； (CD)：场坡道下降； (DA’)：热弛豫。 (AA’)：重复周期； (1/AA’)：重复率；斜率：斜坡速度$dot(B) = d B / d t$ (T/s)], "figures/fig_8_12.png", width: 86%)

#eqblock($
omega_(upright("rf")) = h omega_(upright("rev")) = h c / R frac(B ( t ), sqrt((frac(m_0 c, q rho))^2 + B^2 ( t )))
$)

通常，对于$cal(C) = 2 pi R approx 70$ m 圆周环，#footnote[SATURNE 1 弱聚焦同步加速器案例（图 8.1），参见。 练习 8.1，表 8.1]; 从注入（3.6 MeV 质子）时的$beta = v / c approx 0.09$ 加速到最高能量（3 GeV）时的$beta approx 1$，即公转周期$T_(upright("rev")) = cal(C) / beta c$ 和频率 $omega_(upright("rev")) / 2 pi = 1 / T_(upright("rev"))$ 跨度

#eqblock($
cases(delim: "{",
  T_(upright("rev")) & : 2.6 thin mu upright("s") arrow.r 0.24 thin mu upright("s"),
  f_(upright("rev")) & : 380 thin upright("kHz") arrow.r 4.2 thin upright("MHz")
)
$)

能量增益

一圈内粒子能量的变化相当于力$F = d p / d t = q rho d B / d t$ 对腔内电荷的做功，即

#eqn("8.29", $
Delta W = F dot.op 2 pi R = 2 pi R q rho dot(B)
$)

在慢速循环同步加速器中，$dot(B)$ 通常在大部分加速周期内保持恒定（式（8.3），$Delta W$。例如，在 SATURNE 1 处）

#eqblock($
frac(Delta W, q) = 2 pi R rho dot(B) = 68.9_(upright([ m ])) times 8.42_(upright([ m ])) times 1.8_(upright([ T / s ])) = 1044 thin upright("volts/turn")
$)

场坡道持续

#eqblock($
Delta t = ( B_(upright("max")) - B_(upright("min")) ) / dot(B) approx B_(upright("max")) / dot(B) = 0.8 thin upright(s)
$)

到达顶部能量 ($W_(upright("max")) approx 3$ GeV) 的圈数为

#eqblock($
N = frac(W_("max"), Delta W) = frac(3 times 10^9 thin "eV", 1044 thin "eV/turn") approx 3 times 10^6 thin "turns"
$)

粒子质量对场写入的依赖性

#eqblock($
m ( t ) = gamma ( t ) m_0 = frac(q rho, c) sqrt((frac(m_0 c, q rho))^2 + B^2 ( t ))
$)

贝塔振荡的绝热阻尼

粒子动量在加速间隙处增加，导致贝塔振荡幅度减小（如果减速则增大）。该机制如图 8.14 所示（运动方程的解在 第 10.2.3 节 中解决）。空腔处的斜率为

#eqblock($
upright("before the cavity: ") frac(d u, d s) = frac(m frac(d u, d t), m frac(d s, d t)) = p_(upright("u")) / p_(upright("s")) thin #h(2em) upright("after: ") frac(d u, d s)|_2 = frac(m frac(d u, d t), m frac(d s, d t))|_2 = p_(upright("u,2")) / p_(upright("s,2"))
$)

其中 u 代表 x 或 y。由于动量的冲击是纵向的，$d p_(upright("u")) / d t = 0$，因此$p_(upright("u,2")) = p_(upright("u"))$，而动量的增加是纯粹纵向的，$p_(upright("s,2")) = p_(upright("s")) + Delta p_s$。因此

#eqblock($
frac(d u, d s)|_2 = frac(p_(upright("u")), p_(upright("s")) + Delta p_s) approx p_(upright("u")) / p_(upright("s")) ( 1 - frac(Delta p_s, p_(upright("s"))) )
$)

因此斜率 du/ds 在整个腔体中变化，

#eqblock($
Delta (frac(d u, d s)) = frac(d u, d s)|_2 - frac(d u, d s) = - frac(d u, d s) frac(Delta p_(upright("s")), p_(upright("s"))) thin #h(2em) upright("proportional to the slope")
$)

如果$Delta p / p > 0$（加速度），则斜率减小。这种变化对贝塔振荡有两个影响（图 8.14）：

– 电子感应加速器相位的变化，

– 电子感应加速器振幅的修改。

#fig("8.14", [贝塔振荡的绝热阻尼。在横向相空间中，由于 $Delta (frac(d u, d s))$，粒子运动不变量 $epsilon_u$ 减小], "figures/fig_8_13.png", width: 86%)

协调运输

型腔处

#eqblock($
cases(delim: "{",
  u_2 & = u,
  u'_2 & approx p_(upright("u")) / p_(upright("s")) ( 1 - frac(d p, p) ) = u' ( 1 - frac(d p, p) )
)
$)

以矩阵形式，

#eqn("8.30", $
vec(u_2, u'_2) = [ C ] vec(u, u') quad upright("with") quad [ C ] = mat(delim: "[", 1 , 0; 0 , 1 - frac(d p, p))
$)

由于$d e t [ C ] = 1 - frac(d p, p) eq.not 1$，系统是非保守的，相空间中束流椭圆的面积不守恒。假设环中有一个空腔，并记下 $[ T ] times [ C ]$ 以空腔入口为原点的一圈坐标传输矩阵。其行列式是

#eqblock($
d e t [ T ] times d e t [ C ] = d e t [ C ] = 1 - frac(d p, p)
$)

横向椭圆面积的变化满足$epsilon_(upright("u")) = ( 1 - frac(d p, p) ) epsilon_0$，或者，与$d epsilon_(upright("u")) = epsilon_(upright("u")) - epsilon_0$，$frac(d epsilon_(upright("u")), epsilon_(upright("u"))) = - frac(d p, p)$，解为

#eqn("8.31", $
p epsilon_(upright("u")) = upright("constant,  or ") beta gamma epsilon_(upright("u")) = upright("constant")
$)

经过 N 圈，坐标传输矩阵为$[ T_N ] = ([ T ] [ C ])^N$，因此椭圆面积改变了一个因子

#eqblock($
d e t [ C ]^N = ( 1 - frac(d p, p) )^N approx 1 - N frac(d p, p)
$)

相位稳定性

纵向相空间$( phi.alt thin delta p / p )$ 中粒子的运动通过相位稳定性或纵向聚焦机制稳定在同步相$phi.alt_(upright("s"))$ 附近（图8.15）。它需要

(i) 存在频率锁定在旋转时间上的射频腔，

(ii) 束质心位于振荡电压的上升斜率（低能状态）或下降斜率（高能量状态）。

同步粒子遵循参考闭合轨道，其速度满足$v ( t ) = frac(q B rho ( t ), m)$。每转达到振荡电压同步相位$phi.alt_(upright("s"))$时的加速间隙，并经历能量增益

#eqblock($
Delta W = q hat(V) sin phi.alt_(upright("s"))
$)

条件$| sin phi.alt_(upright("s")) | < 1$ 对发生加速的腔电压施加下限。根据式（8.29），

#eqblock($
hat(V) > 2 pi R rho dot(B)
$)

#fig("8.15", [相位稳定机制示意图，本例中为$h = 3$。对于在 A、A'、A” 到达间隙时间之一处采取的同步相，会出现以下过渡相稳定性。超出过渡时，稳定相位于 B、B'、B' 位置之一], "figures/fig_8_14.png", width: 86%)

参照图8.15，同步相可置于振荡电压波峰的左侧（A、A’、A”…系列）或右侧（B、B’、B”…系列）。这两种可能性中的一种且只有一种，并且哪一种取决于光学晶格和粒子能量，确保一堆中的粒子保持分组在同步粒子附近。

过渡发生在这两个飞行时间状态之间。考虑与同步粒子相比具有更高能量的粒子：

– 如果围绕环的路径长度的增加快于速度的增加（经典回旋加速器和同步回旋加速器的情况；以及高能电子同步加速器，速度基本不变），绕环旋转需要更多时间，粒子较晚到达加速间隙（$phi.alt ( t ) > phi.alt_(upright("s"))$）；为了让它被拉向束中心（即，绕环花费更少的时间），它必须降低其能量增量；这是B系列，上面有过渡；

– 如果速度增加快于路径长度增加（通常是低能同步加速器的情况），绕环旋转所需的时间更少，粒子提前到达加速间隙（$phi.alt ( t ) < phi.alt_(upright("s"))$）；为了让它被拉向束中心（即，在环上花费更多时间），它必须降低其能量增量；这是A系列，下面是过渡。

过渡能

两个飞行时间状态之间的转换发生在$frac(d T_(upright("rev")), T_(upright("rev"))) = 0$ 时。使用$T = 2 pi / omega = cal(C) / v$，可以写成

#eqblock($
frac(d omega_(upright("rev")), omega_(upright("rev"))) = - frac(d T_(upright("rev")), T_(upright("rev"))) = frac(d v, v) - frac(d cal(C), cal(C))
$)

加上$frac(d v, v) = 1 / gamma^2 frac(d p, p)$和动量压缩$alpha = frac(d cal(C), cal(C)) thin / thin frac(d p, p)$，（式（8.28），就变成

#eqn("8.32", $
frac(d omega_(upright("rev")), omega_(upright("rev"))) = - frac(d T_(upright("rev")), T_(upright("rev"))) = (1 / gamma^2 - alpha) frac(d p, p) = eta frac(d p, p)
$)

引入了相滑因子

#eqn("8.33", $
eta = overbrace(1 / gamma^2, upright("kinematics")) - underbrace(alpha, upright("lattice")) = 1 / gamma^2 - 1 / gamma_(upright("tr"))^2
$)

“过渡伽玛”，$gamma_(upright("tr"))$，是晶格的属性。

在弱聚焦晶格中，经过式（8.28）和经典回旋加速器的式（3.22）之后，

#eqn("8.34", $
gamma_(upright("tr")) = 1 / sqrt(alpha) approx nu_x
$)

因此相位稳定状态为

#eqn("8.35", $
upright("below transition") thin upright(i . e .) phi.alt_(upright("s")) < pi / 2 thin quad upright("if") quad gamma < nu_x\
upright("above transition") thin upright(i . e .) thin phi.alt_(upright("s")) > pi / 2 thin quad upright("if") quad gamma > nu_x
$)

在弱聚焦同步加速器中，水平调谐$nu_x = sqrt(( 1 - n ) R / rho_0)$（式（8.23）可能是$> < 1$，随后$gamma_(upright("tr")) > 1$是可能的，$gamma_(upright("tr"))$可能必须交叉例如，在 SATURNE 1 时，使用 $nu_x approx 0.7$ (表 8.1) 和 $gamma_(upright("tr")) < 1$，则在加速期间没有过渡伽玛。因此，能量斜坡不需要跨越过渡伽玛。

#heading(level: 3, outlined: true, bookmarked: true)[8.2.3　同步辐射坡印廷矢量]

可见光超共振首次在 GEC 70 MeV 弱聚焦同步加速器中观察到\[4\]。因此，SR 理论的基础可能会在这里被回顾一下 \[26, 27\]。该理论材料还可以用于练习。该主题在 第 9.2.6 节 中得到了进一步探讨，它解决了使用可见光 SR 进行高能电子或质子束成像的一些方面。

在解决低能SR时，坡印廷矢量

#eqblock($
arrow(P) = arrow(E) times arrow(B)
$)

是相关数量 \[27, 28\]。电磁场由长距离近似中的 Liénard-Wiechert 方程给出

#eqn("8.36", $
arrow(E) ( arrow(n) thin tau ) = frac(q, 4 pi epsilon_0 c) thin frac(arrow(n) ( t ) times [(arrow(n) ( t ) - arrow(beta) ( t )) times d arrow(beta) / d t], r ( t ) (1 - arrow(n) ( t ) dot.op arrow(beta) ( t ))^3) thin thin #h(2em) arrow(B) = 1 / c arrow(n) times arrow(E)
$)

其中$arrow(n) = arrow(r) / r$ 是观测方向（图 8.16），$arrow(beta) = arrow(v) / c$，$dot(arrow(beta)) = d arrow(beta) / d t$，t 是粒子发射辐射的“延迟时间”，$tau$ 是观察者时间，稍晚一些。也就是说，当相对于观察者处于位置$arrow(r) ( t )$时，粒子发出信号，该信号在某个时间到达观察者

#eqn("8.37", $
tau = t + r ( t ) / c
$)

电脉冲，来自射线追踪 \[29，第 3.2.1 节\]

向量$arrow(n)$、$arrow(beta)$、$dot(arrow(beta))$ 是粒子运动逐步积分的子乘积。它们用于计算 zpop 中的$arrow(E) ( arrow(n) thin tau )$（实际上是其子例程 sref.f）。

电场脉冲$arrow(E) ( arrow(n) thin tau )$ 分解为两个偏振分量$E_(upright(sigma)) ( arrow(n) thin tau )$ 和$E_(upright(pi)) ( arrow(n) thin tau )$，分别平行于和垂直于弯曲平面（图8.17）。

作为示例，图 8.17 中给出了 GEC 70 MeV 同步加速器的结果：电场脉冲是使用式（8.36） 和 8.37 从逐步射线追踪获得的电子轨迹得出的。光谱亮度如下：式（8.38）和8.39。

#fig("8.16", [加速粒子辐射电场定义中输入的坐标系和矢量（式（8.36）。这里使用ZGOUBI符号（图1.3）：（X，Y）：水平面；Z：垂直轴；$arrow(R) ( t )$是实验室坐标系（O，X，Y，Z）中的粒子位置。此外， $arrow(u)$ 是观察者的位置； $arrow(r) ( t ) = arrow(u) - arrow(R) ( t )$ 是粒子相对于观察者的位置； $arrow(n) ( t ) = arrow(r) ( t ) / | arrow(r) ( t ) |$ 是（归一化）观察方向； $arrow(beta) = ( 1 / c ) d arrow(R) / d t$ 是粒子的归一化速度矢量；], "figures/fig_8_15.png", width: 86%)

#fig("8.17", [左：在GEC 70 MeV同步加速器中沿$phi.alt = 0 thin psi approx 0.1 / gamma$方向观察到的$E_(sigma thin pi) ( tau )$脉冲的典型形状（相比之下，在$phi.alt = psi = 0$、$E_sigma ( tau )$）略有不同，而$E_pi ( tau ) equiv 0$）。右：光谱亮度，峰值接近$ℏ omega_c = 2 gamma^3 c / 2 rho approx 2.7$ eV ($lambda_c = 0.47 thin mu$m)；在如此小的$psi approx 0.1 / gamma$下，$pi$辐射分量（蓝色曲线）与$sigma$分量（红色曲线）相比相当弱], "figures/fig_8_16.png", width: 86%)

光谱亮度 \[29, 第 3.2.2 节\]

电场脉冲分量$E_(upright(sigma)) ( arrow(n) thin tau )$和$E_(upright(pi)) ( arrow(n) thin tau )$各自的傅立叶变换，即

#eqn("8.38", $
tilde(E)_(upright(sigma thin thin pi)) ( phi.alt thin psi thin omega ) = integral E_(upright(sigma thin thin pi)) ( phi.alt thin psi thin t ) e^(- i omega tau) d tau / sqrt(2 pi)
$)

提供光谱角亮度（图8.17）

#eqn("8.39", $
frac(partial^3 P_(upright(sigma thin thin pi)), partial phi.alt partial psi partial omega) = 2 epsilon.alt_0 c r^2 lr(|tilde(E)_(upright(sigma thin thin pi)) ( phi.alt thin psi thin omega )|)^2
$)

与 $phi.alt$ 和 $psi$ $arrow(n)$ 分别与 (X, Z) 和 (X, Y) 平面的角度。 Zpop 计算 $tilde(E)_(upright(sigma thin thin pi)) ( phi.alt thin psi thin omega )$ 和 $frac(partial^3 P_(upright(sigma thin thin pi)), partial phi.alt partial psi partial omega)$（实际上是它的子例程 srdw.f）。

电脉冲，分析 \[27\] \[29，第 3.2 节\]

练习中会用到以下理论提示，例如与电脉冲计算的数值结果$arrow(E) ( arrow(n) thin tau )$（数值积分中的式（8.36））进行比较。参见图8.16，观察者方向和速度向量写为

#eqn("8.40", $
arrow(n) = ( cos psi cos phi.alt thin cos psi sin phi.alt thin sin psi ) thin arrow(beta) = beta ( cos omega_0 t thin sin omega_0 t thin 0 )
$)

观察者时间$tau$，以及为了订购$1 / gamma^2$，其微分元素是从粒子时间 t（数值积分时间）获得的，使用

#eqn("8.41", $
tau = frac(1 + gamma^2 psi^2, 2 gamma^2) t + omega_0^2 / 6 t^3 thin thin quad frac(d tau, d t) = 1 - arrow(n) ( t ) dot.op arrow(beta) ( t ) tilde.eq frac(1 + gamma^2 psi^2, 2 gamma^2) + 1 / 2 ( omega_0 t - phi.alt )^2
$)

与 $omega_0 approx c / rho$ 和 $rho$ 为局部曲率半径。观察者时间的原点位于$phi.alt = psi = 0$，即与粒子轨迹相切的方向。辐射的电脉冲结果，即

#eqn("8.42", $
E_sigma ( t ) = & frac(q omega_0 gamma^4, pi epsilon.alt_0 c r) frac(( 1 + gamma^2 psi^2 ) - gamma^2 ( omega_0 t - phi.alt )^2, (1 + gamma^2 psi^2 + gamma^2 ( omega_0 t - phi.alt )^2)^3) upright("rect") (frac(t, 2 T))\
E_pi ( t ) = & frac(q omega_0 gamma^4, pi epsilon.alt_0 c r) frac(- 2 gamma psi gamma ( omega_0 t - phi.alt ), (1 + gamma^2 psi^2 + gamma^2 ( omega_0 t - phi.alt )^2)^3) upright("rect") ( frac(t, 2 T) )
$)

，其中$upright(" rect") ( x ) = 1 upright( i f ) - 1 / 2 < x < 1 / 2$，否则为零，定义数值积分的边界，即在粒子偏离角$alpha = plus.minus omega_0 T$上。粒子时间中的脉冲分量$E_(sigma thin pi) ( t )$与观察者处的$E_(sigma thin pi) ( tau )$形状相似，式（8.43）（图8.17），它们的宽度不同，因为后者根据$tau ( t )$收缩而被挤压（式（8.41）——由双多普勒频移从实验室中的电子轨迹弧到电子框架，然后返回到实验室中观察到的辐射，$Delta tau approx Delta t / gamma^2$。立方依赖$tau ( t )$（式（8.41）有一个解析解；将该解$t ( tau )$替换为式（8.42）产生解析）观察者时间场脉冲的表达式，

#eqn("8.43", $
E_sigma ( phi.alt thin psi thin tau ) = frac(q omega_0 gamma^4, pi epsilon.alt_0 c r) frac(1 - 4 upright("hsin")^2 [ 1 / 3 upright("Ahsin") u ( phi.alt thin psi thin tau ) ], ( 1 + gamma^2 psi^2 )^2 ( 1 + 4 upright("hsin")^2 [ 1 / 3 upright("Ahsin") u ( phi.alt thin psi thin tau ) ] )^3) upright("rect") [ frac(tau, 2 Gamma ( phi.alt thin psi )) ] #h(2em) thin thin thin\
E_pi ( phi.alt thin psi thin tau ) = frac(q omega_0 gamma^4, pi epsilon.alt_0 c r) frac(4 gamma psi upright("hsin") [ 1 / 3 upright("Ahsin") u ( phi.alt thin psi thin tau ) ], ( 1 + gamma^2 psi^2 )^(5 / 2) ( 1 + 4 upright("hsin")^2 [ 1 / 3 upright("Ahsin") u ( phi.alt thin psi thin tau ) ] )^3) upright("rect") [ frac(tau, 2 Gamma ( phi.alt thin psi )) ] quad quad #h(2em)
$)

，其中$Gamma ( phi.alt thin psi )$是与观察方向相关的信号持续时间，$u = 1 / 2 frac(gamma phi.alt, sqrt(1 + gamma^2 psi^2)) (3 + frac(gamma^2 phi.alt^2, 1 + gamma^2 psi^2)) - 2 frac(omega_c, ( 1 + gamma^2 psi^2 )^(3 / 2)) tau$。临界频率$omega_c$将功率谱分为两个相等的部分，$integral_0^(omega_c) frac(d P, d omega) = integral_(omega_c)^oo frac(d P, d omega)$。 式（8.43）可用于检查数值积分结果。有关更多详细信息，请参阅 \[26, 27, 第 4.4 节\]。

观察者时间内脉冲的典型宽度是熟悉的

#eqn("8.44", $
Delta tau_c = plus.minus 1 / omega_c (1 + gamma^2 psi^2)^(3 / 2) quad upright("with") quad omega_c = frac(3 gamma^3 c, 2 rho) upright(" the critical frequency")
$)

#fig("8.18", [实验室框架中的电子轨迹$cal(R)$（右）和$cal(R)'$ 中的电子轨迹平行于其速度（左）。辐射在$cal(R)'$中跨越$plus.minus p i / 2$角，被限制在$cal(R)$中开口$plus.minus Delta phi.alt_c approx plus.minus 1 / gamma$的前锥体中], "figures/fig_8_17.png", width: 86%)

考虑到$gamma^2$双多普勒频移收缩，$Delta tau_c$因此对应于轨迹弧长$l_c approx c Delta tau_c times gamma^2 approx rho / gamma$。从观察者的角度来看，在所有频谱上积分的 SR 功率大部分包含在 rms 开度角中 \[26, 第 5.5.2 节\]（图 8.18）

#eqn("8.45", $
Delta phi.alt_(c thin upright("rms")) = 0.83 1 / gamma
$)

对于给定的观测频率 $omega$，均方根张角是频率的函数，并且满足 \[26, 第 5.5.1 节\]

#eqn("8.46", $
Delta phi.alt_c ( omega ) approx 0.72 1 / gamma (omega_c / omega)^(1 / 3)
$)

辐射能量更低，开口更宽。

#heading(level: 3, outlined: true, bookmarked: true)[8.2.4　去极化共振]

ZGS 中的场指数为零，横向聚焦由八个偶极子末端的楔角确保，这是唯一存在非零水平场分量的位置。后者很弱，因此去极化共振也很弱：“正如我们从表中看到的，\[从自旋态$psi_(upright(1 / 2))$到自旋态$psi_(upright(- 1 / 2))$\]的跃迁概率相当小，直到$gamma = 7.1$”\[17\]，即质子$G gamma = 12.73$、$p = 6.6$GeV/c。所引用的表格规定了跃迁概率$P_(upright(1 / 2 thin - 1 / 2)) < 0.042$，而超出该能量范围的共振特征为$P_(upright(1 / 2 thin - 1 / 2)) > 0.36$。在这些共振的影响下，束流去极化高达 6 GeV/c，如图 8.19 所示。

#fig("8.19", [通过强固有共振 $G gamma_R = 7.2$ ($p = 3.65$ GeV/c) 和 8.8 (4.51 GeV/c)（黑色圆圈）在 ZGS \[33\] 处的偏振损耗。垂直调谐跳跃方法保留偏振（空心圆圈）], "figures/fig_8_18.png", width: 86%)

在使用梯度偶极子的同步加速器中，粒子在经历垂直贝塔振荡时会经历径向场$B_x ( y ) = - n B_0 / rho_0 y$ \[17,30,31\]。由于 n 很小，这些径向场分量很弱，它们对自旋运动的影响也很弱。

在 P 周期环中，垂直贝塔振荡运动激发“系统内在”自旋共振，位于

#eqblock($
G gamma_R = k thin P plus.minus nu_y thin #h(2em) k i n b b(N)
$)

如果光学元件的 P 周期性丢失（由于光学缺陷），则所有共振（系统和非系统）$G gamma_R = upright("integer") plus.minus nu_y$ 都会被激发。例如，在 ZGS 中，$nu_y approx 0.8$（表 8.2），环是 $P = 4$ 周期性的，因此是 $G gamma_R = 4 k plus.minus 0.8$。最强的固有共振位于

#eqblock($
G gamma_R = k thin m thin P plus.minus nu_y
$)

，其中 m 为每个超周期的细胞数量 \[32，第 3 节.II\]。在 ZGS 中，m $=$ 2 时最强共振发生在（图 8.19）

#eqblock($
G gamma_R = 2 times 4 k plus.minus 0.8 = 7.2 ( 3.65 thin upright("GeV/c") ) wide 8.8 ( 4.51 thin upright("GeV/c") ) wide 15.2 ( 7.9 thin upright("GeV/c") ) wide . . .
$)

在存在垂直轨道缺陷的情况下，沿着闭合轨道会经历非零横向场，它们激发“不完美”，又名“整数”，去极化共振，位于

#eqblock($
G gamma_R = k thin #h(2em) k i n b b(N)
$)

在轨道周期性为晶格 P 的周期性的情况下，位于$G gamma_R = k P$ 的唯一缺陷共振被激发。最强的缺陷共振位于 \[32, 第 3 节.II\]

#eqblock($
G gamma_R = k thin m thin P
$)

旋转进动轴。共振宽度

考虑自旋向量

#eqblock($
arrow(S) ( theta ) = ( S_(upright(eta)) thin S_(upright(xi)) thin S_y )
$)

，其中$theta$围绕加速器的轨道角。引入$arrow(S)$在折弯平面的投影$s ( theta )$

#eqn("8.47", $
s ( theta ) = S_(upright(eta)) ( theta ) + j S_(upright(xi)) ( theta ) #h(2em) ( upright("and") S_y^2 = 1 - s^2 )
$)

#fig("8.20", [$s ( Delta ) = sqrt(1 - S_y^2 ( Delta ))$ 的图表。 $s = 1$ 在共振 ($Delta = 0$) 上，自旋矢量位于弯曲平面内。 $s = 1 / 2$ 距离 $G gamma_R$ $Delta = plus.minus sqrt(3) epsilon.alt_R$，自旋向量位于 $30^compose$ 到 y 轴], "figures/fig_8_19.png", width: 86%)

#fig("8.21", [接近整数共振，在任何方位角 $theta$ 绕环旋转 $arrow(S) ( m )$（m 是圈数，$arrow(S) ( m )$ 垂直开始，此处）绕固定轴以频率 $omega = sqrt(Delta^2 + | epsilon.alt_R |^2)$ 进动$arrow(n)_0 ( theta )$，其方向沿环变化。 $arrow(n)_0$ 沿$overline(arrow(S))$ 对齐，$arrow(S) ( m )$ 的平均值翻转], "figures/fig_8_20.png", width: 75.3%)

在自旋运动平稳解的情况下，即围绕环的静止自旋进动轴（图8.21）\[31，第 3.6.1 节\]，s满足\[31\]（图8.20）

#eqn("8.48", $
s^2 = frac(1, 1 + frac(Delta^2, | epsilon.alt_R |^2))
$)

与 $Delta = G gamma - G gamma_R$ 到共振点的距离；因此，共振宽度似乎是其强度的衡量标准。感兴趣的量是自旋进动方向与垂直轴的角度$phi.alt$。

由（图8.22）给出

#eqn("8.49", $
cos^2 phi.alt ( Delta ) equiv S_y^2 ( Delta ) = 1 - s^2 = frac(Delta^2 / | epsilon.alt_R |^2, 1 + Delta^2 / | epsilon.alt_R |^2)
$)

在共振中，对于$Delta = 0$，自旋进动轴位于弯曲平面：$phi.alt = plus.minus pi / 2$。 1% 的去极化 (|$S_y | = 0.99$) 对应于共振$Delta = 7 | epsilon.alt_R |$ 的距离，自旋进动轴与垂直方向成$phi.alt = upright("acos") ( 0.99 ) = 8^compose$ 角度。

相反，

#eqn("8.50", $
frac(Delta^2, | epsilon.alt_R |^2) = frac(S_y^2, 1 - S_y^2)
$)

进动轴对于所有自旋都是通用的，而 $S_y$ 是沿垂直轴偏振的度量，

#eqblock($
S_y = frac(N^(+) - N^(-), N^(+) + N^(-))
$)

其中$N^(+)$和$N^(-)$分别表示处于自旋状态$1 / 2$和$- 1 / 2$的粒子数量。

内在共振附近的情况有点复杂 \[31, 第 3.6.2 节\]，进动轴不是静止的，它绕其旋转进动，同时绕垂直方向进动，图 8.23。

#fig("8.22", [偏振对共振距离的依赖性。例如 $| S_y | = 0.99$，$Delta = plus.minus 7 | epsilon.alt_R |$ 处有 1% 去极化。 $S_y = 0$，谐振完全去极化（$Delta = 0$），进动轴位于弯曲平面内], "figures/fig_8_21.png", width: 86%)

#fig("8.23", [接近固有共振，以频率 $omega$ 绕轴 $arrow(n)$ 自旋 $arrow(S) ( m )$ 进动，轴本身以频率 $G gamma$ 绕垂直轴进动], "figures/fig_8_22.png", width: 86%)

共振穿越

穿过孤立谐振（图 8.19 和 8.24）极化会受到 Froissart-Stora 定律的影响 \[34\], \[31, 第 2.3.6 节\]，

#eqn("8.51", $
P_f / P_i = 2 e^(- pi / 2 frac(| epsilon.alt_R |^2, alpha)) - 1
$)

从上游值$P_i$ 到谐振下游的渐近值$P_f$。在这个表达式中

#eqn("8.52", $
alpha = G frac(d gamma, d theta) = frac(1, 2 pi) frac(Delta E, M)
$)

是每转能量增益$Delta E$ 的穿越速度。

#fig("8.24", [自旋运动的垂直分量$S_y ( theta )$ 通过弱去极化共振（式（8.53））。垂直线位于共振位置，与轨道角原点重合], "figures/fig_8_23.png", width: 86%)

通过弱共振进行自旋运动

在弱聚焦同步加速器中，去极化共振弱至几个 GeV，因为径向和/或纵向场很弱。因此假设$S_(upright("y,f")) approx S_(upright("y,i"))$，$S_(upright("y,f"))$和$S_(upright("y,i"))$分别为共振上游和下游的渐近垂直自旋分量值。以共振时的轨道角为原点（图8.24），并引入菲涅尔积分\[31\]

#eqblock($
C ( x ) = integral_0^x cos (pi / 2 t^2) thin d t thin #h(2em) S ( x ) = integral_0^x sin (pi / 2 t^2) thin d t
$)

极化满足

#eqn("8.53", $
upright("if ") theta < 0 : (frac(S_(upright("y")) ( theta ), S_(upright("y,i"))))^2 = 1 - frac(pi | epsilon.alt_R |^2, alpha) {[1 / 2 - C (- theta sqrt(alpha / pi))]^2 + [1 / 2 - S (- theta sqrt(alpha / pi))]^2}\
upright("if ") theta > 0 : (frac(S_(upright("y")) ( theta ), S_(upright("y,i"))))^2 = 1 - frac(pi | epsilon.alt_R |^2, alpha) {[1 / 2 + C (theta sqrt(alpha / pi))]^2 + [1 / 2 + S (theta sqrt(alpha / pi))]^2}
$)

在渐进极限下，

#eqn("8.54", $
frac(S_y ( theta ), S_(upright("y,i"))) arrow.r^(theta arrow.r oo) 1 - pi / alpha | epsilon.alt_R |^2
$)

与 Froissart-Stora 公式的泰勒展开一致，式（8.51），在$| epsilon.alt_R |^2 / alpha$ 中一阶。这种近似在可以忽略高阶项的情况下成立。

#heading(level: 2, outlined: true, bookmarked: true)[8.3　练习]

#exer("8.1", [建造 SATURNE 1 同步加速器。自旋共振])

解答 8.1。

在本练习中，对弱聚焦 3 GeV 同步加速器 SATURNE 1（图 8.1）进行了建模。观察到弱偶极子梯度晶格中的自旋共振。

#tabcap("8.1")[SATURNE 1 弱聚焦同步加速器参数\[35\]。 $rho_0$ 表示偶极子中的参考弯曲半径；参考轨道、场指数、波数等都是沿着该半径获取的]
#block(width: 100%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
  #set text(size: 8.2pt)
  #table(
    columns: (11fr, 5fr, 12fr,),
    align: left + top,
    inset: 3pt,
    stroke: none,
    table.hline(stroke: 0.7pt),
    table.header([轨道长度，$cal(C)$], [厘米], [ 6890 ]),
    table.hline(stroke: 0.4pt),
    [平均半径，$R = cal(C) / 2 pi$], [厘米], [ 1096.58 ],
    [通管长度，2l], [厘米], [ 400 ],
    [磁半径，$rho_0$], [厘米], [ 841.93 ],
    [ $R / rho_0 = 1 + k$ ], [], [ 1.30246 ],
    [场指数 n，标称], [], [ 0.6 ],
    [波数 $nu_x$、$nu_y$，标称], [], [ 0.72, 0.89 ],
    [稳定极限], [], [ $0.5 < n < 0.757$ ],
    [注入能量（质子）], [MeV], [ 3.6 ],
    [注射场], [千克], [ 0.326 ],
    [顶级能量], [GeV], [ 2.94 ],
    [顶级能量场，$B_(upright("max"))$], [千克], [ 14.9 ],
    [ $dot(B)$ ], [千克/秒], [ 18 ],
    [同步能量增益], [keV/转], [ 1.160 ],
    [射频谐波], [], [ 2 ],
    table.hline(stroke: 0.7pt),
  )
]

#fig("8.25", [SATURNE 1 的布局示意图，$2 pi / 4$ 轴对称结构，由 4 个径向场指数 90$""^compose$ 偶极子和 4 个漂移空间组成。模拟练习中的单元被视为$pi / 2$象限：半漂移/90$""^compose$\-偶极子/半漂移], "figures/fig_8_24.png", width: 86%)

(a) 使用 DIPOLE 在硬边模型中构建 SATURNE 1 90$""^compose$ 单元偶极子模型。使用表 8.1 和图 8.25 中给出的参数作为导引。为了进行束流监测，将偶极子分成两半 45$""^compose$。在 DIPOLE 中取 RM $=$ 841.93 cm 是明智的，因为这是定义径向指数的参考半径。采用厘米范围内的积分步长——足够小以确保数值收敛，尽可能大以实现更快的多圈射线追踪。

通过生成细胞偶极子的$6 times 6$ 传输矩阵（MATRIX\[IFOC=0\] 可用于此目的，并使用 OBJET\[KOBJ=5\] 定义一组适当的近轴初始坐标）并对照理论进行验证（第 14.1 节、式（14.6））来验证模型。

(b) 构建 SATURNE 1 细胞模型，原点位于漂移中心。找到闭合轨道，即漂移中所有坐标均为零的特定轨迹：使用 DIPOLE\[KPOS\] 取消 DIPOLE 末端的闭合轨道坐标。在那里，检查色散（式（8.26））和动量压缩（式（8.28），来自彩色闭合轨道（即非动量粒子的轨道）的射线追踪）的预期值。将这两个轨道（动量和非动量）绘制在一张通用图表上，绕环一周。

使用 OBJET\[KOBJ=5\] 和 MATRIX\[IORD=1,IFOC=11\]、或 TWISS、或 OBJET\[KOBJ=6\] 和 MATRIX\[IORD=2,IFOC=11\] 计算细胞周期光学函数和调谐；根据理论检查它们的值。检查与之前的分散函数和动量压缩结果的一致性。

沿着单元以不同的方位角 s 移动晶格的原点：验证虽然传输矩阵取决于原点，但其轨迹却不然。

生成沿单元的光学函数（贝塔函数和色散）图。检查贝塔函数的预期平均值 (式（8.20）.

在场指数范围 $0.5 lt.eq n lt.eq 0.757$ 上生成乐曲扫描。 REBELOTE\[IOPT=1\] 可用于在该范围内重复更改 n。叠加理论曲线$nu_x ( n )$、$nu_y ( n )$。

(c) 证明将贝塔振荡视为正弦振荡，即

#eqblock($
y ( theta ) = A thin cos ( nu_y theta + phi.alt )
$)

，其中$theta = s / R$，$R = integral.cont d s / 2 pi$。

(d) 发射一些均匀分布在公共近轴水平 Courant-Snyder 不变量上的粒子，垂直运动取零（可以使用 OBJET\[KOBJ=8\]），单次穿过单元。使用 DIPOLE\[IL=2\] 和 DRIFT\[split,N=20,IL=2\] 将粒子数据沿着 ZGOUBI.plt 中的单元存储。使用它们生成束流包络图。

使用式（8.22）与(b)中得到的结果进行比较。求贝塔函数的最小值和最大值及其方位角$s ( m i n [ beta_x ] )$、$s ( m a x [ beta_x ] )$。根据理论检查后者。

重复垂直运动，取$epsilon_x = 0$、$epsilon_y$ 近轴。

重复，使用单个粒子追踪几十圈，而不是在公共不变量上使用多个粒子。

(e) 对于在每个平面中共同的 $10^(- 4) thin pi$m 初始不变量上发射的一些粒子，产生从 3.6 MeV 到 3 GeV 的加速周期。忽略同步加速器运动（在这种情况下可以使用 CAVITE\[IOPT=3\]）。取峰值电压 $hat(V) = 200$ kV（为了更快的射线追踪 — 但不现实，因为这会导致令人望而却步的 $dot(B)$ (式（8.29）) 和同步相位 $phi.alt_(upright("s")) = 150^compose$ （证明合理） $phi.alt_(upright("s")) > pi / 2$）。

检查加速范围内的电子感应加速器阻尼：与理论比较（式（8.31）.

数值积分有多接近辛（根据定义它不是辛，是一种截断泰勒级数方法 \[36, 式（1.2.4）\]），取决于积分步长以及 DIPOLE\[IORDRE,Resol\] 方法中飞行网格的大小 \[36, 图 20\]；检查电子感应加速器阻尼作为这些参数的函数是否可能偏离理论。

生成加速周期内水平和垂直波数值的图表。

(f) 现在进行一些旋转运动。在 (e) 中使用的序列开头添加 SPNTRK 将确保自旋跟踪。

根据问题（d）计算出的输入数据文件，通过固有共振$G gamma_R = 4 - nu_y$，模拟单个粒子的加速度，从共振上游几倍共振强度的距离（这需要在OBJET下确定BORO值）到共振下游几倍共振强度的距离，加速率为10 kV/转。

OBJET\[KOBJ=8\] 可用于轻松定义初始不变值。

从垂直旋转开始。在一个常见的图表上，针对垂直电子感应加速器不变量的几个不同值绘制$S_y ( t u r n )$（水平不变量值并不重要 - 解释一下该语句，它可以取零）。从该跟踪中得出共振强度，并与理论进行检查。

重复，不同的穿越速度。

将跟踪推到$G gamma = 2 times 4 + nu_y$ 之外：验证唯一的系统共振$G gamma = upright("integer") times P plus.minus nu_y$ 是否被激发 — $P = 4$ 环的周期性。

通过扰动 4 个偶极子之一的折射率（例如 10%）来打破晶格的 4 周期，验证所有共振 $G gamma = upright("integer") plus.minus nu_y$ 现在都被激发。

(g) 考虑弱共振交叉的情况，单粒子（即$P_f / P_i approx 1$，取自（f）的情况；如果需要，可以增加交叉速度，或降低粒子不变性），表明它满足式（8.53）。将其逐向跟踪数据与式（8.53）进行匹配，以获得垂直贝塔振荡工作点$nu_y$、共振位置$G gamma_(upright("R"))$及其强度。

(h) 本题考虑静止自旋运动（即固定能量）。跟踪距共振 $Delta = G gamma - G gamma_R = G gamma - ( 4 - nu_y )$ 的距离均匀跨越区间 $Delta i n [ 0 thin 7 times epsilon.alt_R ]$ 的一些粒子。

在通用图上生成这些粒子的自旋运动 $S_y ( t u r n )$，如沿环的某个方位角观察到的那样。

绘制平均翻转次数图表，$⟨S_y⟩ #h(-0.17em) |_(upright("turn")) ( Delta )$（如图 8.22 所示）。产生垂直电子感应加速器曲调$nu_y$、共振位置$G gamma_(upright("R"))$及其强度$epsilon.alt_R$，从$⟨S_y⟩ #h(-0.17em) |_(upright("turn")) ( Delta )$与(式（8.49）)的匹配获得

#eqblock($
chevron.l S_y chevron.r ( Delta ) = frac(| Delta |, sqrt(| epsilon.alt_R |^2 + Delta^2))
$)

(i) 跟踪 200 个粒子 6-D 束，具有高斯横向密度 $epsilon_(upright("x,y"))$ 一些 $mu$m，以及高斯$delta p / p$ 和 $sigma_(delta p / p) = 10^(- 4)$。生成 200 个粒子集上垂直自旋分量 $S_y$ 的平均值的图表，作为 $G gamma$ 的函数，跨越 $G gamma_R = 4 - nu_y$ 共振。在该图上标出谐振 $G gamma_R$ 值的位置。

对粒子不变量的五个不同值执行此共振交叉：$epsilon_y / pi = 2 thin 10 thin 20 thin 40 thin 200 thin mu$m。在每种情况下计算$P_f / P_i$，检查对$epsilon_y$与理论的依赖关系。

根据该跟踪计算共振强度$epsilon_y$。

针对不同的穿越速度（以$hat(V) = 10$ kV）和几个垂直不变值重新进行穿越模拟，计算由此获得的$P_f / P_i$。根据理论检查$P_f / P_i$的穿越速度依赖性。

#exer("8.2", [建造ZGS同步加速器。自旋共振])

解答 8.2。

在本练习中，对 ZGS 12 GeV 同步加速器进行了建模。解决了零梯度、楔形聚焦同步加速器中的自旋共振问题。

在ZGS隧道拍摄的照片如图8.4所示；环的布局示意图如图 8.26 所示，双偶极子单元的草图如图 8.27 所示。 表 8.2 详细列出了这些模拟中使用的同步加速器的参数。

#fig("8.26", [ZGS \[33\]的示意性布局，一种$pi$周期性结构，由8个零折射率偶极子、4个长直段和4个短直段组成], "figures/fig_8_25.png", width: 86%)

#fig("8.27", [ZGS 单元布局草图。在定义磁体的入口面和出口面 (EFB) 时，束流从左向右传播。长直段 ($epsilon_1$) 和短直段 ($epsilon_2$) 的楔角不同], "figures/fig_8_26.png", width: 86%)

(a) 使用 DIPOLE 在硬边模型中构建 ZGS 45$""^compose$ 单元偶极子模型。使用表 8.2、图 8.26 和 8.27 中给出的参数作为导引。为了进行束流监测，将偶极子分成两半 22.5$""^compose$。将闭合轨道半径作为 DIPOLE 中的参考 RM $=$ 2076 cm：假设轨道在所有能量下都相同。#footnote[请注意，实际上 ZGS 中的参考轨道在加速过程中向外移动\[37\]。]; 采用厘米范围内的积分步长 — 小到足以确保数值收敛，尽可能大以实现快速多圈射线追踪。

通过生成两个偶极子的 $6 times 6$ 输运矩阵（可以使用 MATRIX\[IFOC=0\]，使用 OBJET\[KOBJ=5\] 定义一组适当的近轴初始坐标）并对照理论（第 14.1 节、式（14.6））来验证模型。

#tabcap("8.2")[文献\[37, 38\] \[33, 第288页–294, 第716页\]（第2列，当它们已知时）和当前简化模型和数值模拟（第3列）中的ZGS弱聚焦同步加速器参数。请注意，实际轨道在 ZGS 加速周期期间移动，调谐也会发生变化 - 为简单起见，当前建模中未考虑这一点]
#block(width: 100%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
  #set text(size: 8.2pt)
  #table(
    columns: (11fr, 5fr, 19fr, 19fr,),
    align: left + top,
    inset: 3pt,
    stroke: none,
    table.hline(stroke: 0.7pt),
    [], [], [来自文献 \[37, 38\]], [简化模型],
    [注入能量], [MeV], table.cell(colspan: 2)[ 50 ],
    [顶级能量], [GeV], table.cell(colspan: 2)[ 12.5 ],
    [$G gamma$跨度], [], table.cell(colspan: 2)[ 1.888387–25.67781 ],
    [中心轨道长度], [米], [ 171.8 ], [ 170.90457 ],
    [直线段总长度], [米], [ 41.45 ], [ 40.44 ],
    table.cell(colspan: 4)[格子],
    [波数$nu_x wide nu_y$], [], [ 0.82; 0.79 ], [ 0.849; 0.771 ],
    [最大。 $beta_x wide beta_y$], [米], [], [ 32.5; 37.1 ],
    table.cell(colspan: 4)[磁铁],
    [长度], [米], [ 16.3 ], [ $upright(16.30486) upright(( m a g n e t i c ))$ ],
    [磁半径], [米], [ 21.716 ], [ 20.76 ],
    [最小视野；最大限度。], [千克], [ 0.482; 21.5 ], [ 0.4986; 21.54 ],
    [场指数], [], table.cell(colspan: 2)[ 0 ],
    [轭角范围], [度], [ 43.02590 ], [ 45 ],
    [楔角], [度], [ $approx$10 ], [13 和 8],
    table.cell(colspan: 4)[射频],
    [转速频率], [兆赫], [ 0.55–1.75 ], [ 0.551–1.751 ],
    [射频谐波 h=$omega_(upright("rf")) / omega_(upright("rev"))$], [], table.cell(colspan: 2)[ 8 ],
    [峰值电压], [kV], [ 20 ], [ 200 ],
    [B 点，标称/最大。], [T/s], [ 2.15/2.6 ], [],
    [能量增益，标称/最大。], [keV/转], [ 8.3/10 ], [ 100 ],
    [同步相位，标称值], [度], table.cell(colspan: 2)[ 150 ],
    table.cell(colspan: 4)[横梁],
    [$epsilon_x$； $epsilon_y$（注射时）], [$pi mu$m], table.cell(colspan: 2)[ 25; 150 ],
    [动量分布，均方根], [], table.cell(colspan: 2)[ $3 times 10^(- 4)$ ],
    [注射时的极化], [ % ], [ \>75 ], [ 100 ],
    table.hline(stroke: 0.7pt),
  )
]

在 DIPOLE\[$lambda$,$C_0 - C_5$\] 中添加边缘场，练习的其余部分将使用该模型。获取边缘场范围和系数值

#eqn("8.55", $
lambda = 60 thin upright("cm") thin thin C_0 = 0.1455 thin C_1 = 2.2670 thin C_2 = - 0.6395 thin C_3 = 1.1558 thin C_4 = C_5 = 0
$)

（$C_0 - C_5$ 确定场衰减的形状，它们是根据典型的测量场轮廓 B(s) 计算得出的）。

(b) 构建考虑偶极子边缘场的 ZGS 单元模型，原点位于长漂移的中心。这样做时，使用 DIPOLE\[KPOS\] 取消 DIPOLE 端的闭合轨道坐标。

使用 MATRIX\[IORD=1,IFOC=11\]（或 OBJET\[KOBJ=6\] 和 MATRIX\[IORD=2, IFOC=11\]）计算单元末端的周期性光学函数和单元调谐；根据理论检查它们的值。

将原点移动到贝塔函数极值的位置（沿单元的方位角 s）：验证虽然传输矩阵取决于原点，但其轨迹却不然。验证局部贝塔函数极值和色散函数是否具有预期值。

绘制沿单元的光学函数（贝塔函数和色散）图。

(c) 关于模型的额外验证。

生成 B(s) 域的图

– 沿着动量闭轨道和非动量色闭轨道，穿过一个细胞；

– 沿着大水平偏移的轨道；

– 沿着大垂直偏移的轨道。

对于所有这些情况，从图表中定性验证 B(s) 是否按预期出现。

(d) 证明将贝塔振荡视为正弦振荡，即

#eqblock($
y ( theta ) = A thin cos ( nu_y theta + phi.alt )
$)

，其中$theta = s / R$，$R = integral.cont d s / 2 pi$。

(e) 对于在公共 $10^(- 5) thin pi$m 垂直初始不变量上发射的一些粒子，产生从 50 MeV 到 $tilde.op$17 GeV 的加速周期，具有小的水平不变量。忽略同步加速器运动（在这种情况下可以使用 CAVITE\[IOPT=3\]）。取峰值电压$hat(V) = 200$ kV（这是不现实的，但计算速度比实际$hat(V) = 20$ kV快10倍，表8.2）和同步相位$phi.alt_(upright("s")) = 150^compose$（证明$phi.alt_(upright("s")) > pi / 2$）。针对下一个问题 (f)，使用 SPNTRK 添加自旋。

检查加速范围内电子感应加速器阻尼与理论值的准确性。数值积分有多接近辛（根据定义，它不是辛 \[29，式（1.2.4）\]），取决于积分步长以及 DIPOLE 方法中飞行网格的大小 \[36，图 20\]；检查电子感应加速器阻尼作为这些参数的函数是否可能偏离理论。

生成加速周期期间水平和垂直波数演变的图表。

(f) 使用 (e) 中开发的射线追踪材料：生成一些粒子的垂直自旋分量的图表，以及 200 个粒子束的平均值，作为$G gamma$ 的函数。在该图上标出谐振 $G gamma_R$ 值的位置。

(g) 基于 (f) 中使用的模拟文件，通过一种特定的固有共振，模拟单个粒子的加速度，从上游几千转到下游几千转。

针对粒子不变量的不同值执行此共振交叉。确定最终/初始垂直旋转分量值对不变值的依赖性；检查理论。

以不同的穿越速度重新进行穿越模拟。根据理论检查如此获得的最终/初始垂直旋转分量的交叉速度依赖性。

(h) 在 ZGS 环中引入垂直轨道缺陷。

求闭轨道。

将在该封闭轨道上发射的粒子加速，从 50 MeV 到 $tilde.op$17 GeV 左右，生成垂直自旋分量的图表。

选择一个特定的共振，重现(g)的两种方法，检查共振在$G gamma_R =$整数处的位置，并找出其强度。

#exer("8.3", [来自 GEC 70 MeV 同步加速器的可见光 SR])

解答 8.3。

在 GEC 同步加速器中产生 70 MeV 电子辐射的电场脉冲，如在与轨道相切的平面中的垂直高度 $psi eq.not 0$ 处观察到的。 MULTIPOL 可用于模拟具有几个 $1 / gamma$ 偏差的轨迹弧。设置 IL=2 以记录 ZGOUBI.plt 中的逐步粒子坐标。

产生该方向辐射的光谱亮度。

Zpop 菜单 8/16 可以用于这两个问题。另一种方法是在界面中（例如使用 Python）对相关方程（式（8.36）et seqs.）进行编程。

GEC同步加速器中的70 MeV轨道半径为29.2厘米。

#heading(level: 2, outlined: true, bookmarked: true)[8.4　本章习题解答：弱聚焦同步加速器]

#exer("8.1", [建造 SATURNE 1 同步加速器。自旋共振])

图 8.1 显示了 SATURNE 1 同步加速器的照片。图 8.25 给出了环和 90$""^compose$ 单元的示意性布局。下面在构建 SATURNE 1 环时将参考该图和表 8.1。

(a) SATURNE 1 同步加速器模型。

DIPOLE 用于模拟 90$""^compose$ 单元偶极子，本练习中数据设置为硬边模型（对于包含边缘场的 DIPOLE 模型，请参考 ZGS 案例练习 8.2）。

#fig("8.28", [使用 DIPOLE \[36\] 定义偶极磁铁的数据表示], "figures/fig_8_27.png", width: 86%)

有关 DIPOLE 数据的一些导引，参见图 8.28：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [DIPOLE 是在圆柱坐标系中定义的。],
    [•], [AT 给出弯曲扇区范围的值：$A T = 90^compose$。偶极子 EFB 与偶极子入口和出口边界重合。],
    [•], [RM 的曲率半径值是 $R M = B rho / B = 0.274426548 thin upright([ T thin m ]) / 0.03259493 thin upright([ T ]) = 8.4193$ m，因为它适合环周围光轴的几何形状。场值与 OBJET 下的参考刚度相匹配，这些是注入能量值，3.6 MeV，质子。],
    [•], [ACENT=45$""^compose$ 是参考方位角，用于入口和出口 EFB 的定位。它取 AT 范围的一半，任意选择。],
    [•], [KPOS=2 允许取消粒子 1 在 DIPOLE 入口和出口处的坐标（此处视为参考轨迹，与环周围的光轴重合）：闭轨道上的粒子（即沿设计光轴行进的粒子）进出 AT 扇区的入口和出口半径为 $R E = R S = R M$。角TE与入口EFB处的闭轨道角一致：TE=0，闭轨道垂直于EFB。对于 EFB 出口处的 TS 也是如此。],
  )
]

硬边模型中 90$""^compose$ 扇区的仿真如表 8.3 所示；请注意，该扇区已分为两半 45$""^compose$，这是为了允许插入束流监视器，因此需要$A T = 45^compose$、$omega^(+) = - omega^(-) = 22.5^compose$。位于 DIPOLE 旁边的 FAISCEAU 表示以半径 $R = R M$ 进入 DIPOLE 的轨迹，通常到 EFB（因此，OBJET 中的 $Y_0 = 0$ 和 $T_0 = 0$）以 $Y = 0$ 退出，并且$T = 0$。此阶段的数据验证可以通过比较使用 MATRIX 计算的 DIPOLE 传输矩阵（表 8.4）和理论期望（第 14.1 节、式（14.6）：

#eqn("8.56", $
[ T_(upright("ij")) ] & alpha = pi / 2 thin \
 & rho = 8.4193\
 & n = 0.6\
 & =\
 & ( E q . 14.6 ) quad mat(delim: "(", 0.545794, 11.15444, 0, 0, 0, 9.560222; 0.062944, 0.545794, 0, 0, 0, 1.324865; 0, 0, 0.346711, 10.19506, 0, 0; 0, 0, - 0.086295, 0.346711, 0, 0; 1.324865, 9.560222, 0, 0, 1, 5.17640; 0, 0, 0, 0, 0, 1)
$)

#tabimg("8.3", [仿真输入数据文件：SATURNE 1 90$""^compose$ DIPOLE 在硬边缘模型中被分成一对相邻的 45$""^compose$ 扇区。 FAISTORE 或（此处）FAISCEAU 插入后两者之间，用于束流监控。参考光轴具有相同的入口（RE）和出口（RS）位置以及零角（TE和TS），它与扇区内半径为$R = R M$的圆弧重合。此输入数据文件名为 SatI$\_$DIP.inc，定义单元序列段 S$\_$SatI$\_$DIP 到 E$\_$SatI$\_$DIP，用于 INCLUDE后续练习中的陈述。当前文件配备 OBJET\[KOBJ=5\] 和 MATRIX\[IFOC=0\] 计算偶极传输矩阵], "figures/tab_8_2.png", width: 90%)

#tabimg("8.4", [表 8.3 的 DIPOLE 模拟结果], "figures/tab_8_3.png", width: 90%)

边缘领域介绍

SATURNE 环模拟使用硬边缘模型，但是，此时可能需要添加 DIPOLE 边缘场。在这种情况下需要进行以下更改：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [弯曲扇区为 90$""^compose$，但是场区域范围 AT 必须包含 90$""^compose$ 扇区两端的边缘场。采用 5$""^compose$ 扩展（即 $A C E N T - omega^(+) = A T - A C E N T + omega^(-) = 5^compose$），总共 $A T = 100^compose$，允许 $R M times tan ( A C E N T - omega^(+) ) approx 74$ cm；这种大的延伸确保了在束流的整个径向偏移上 AT 扇区边界处的边缘场不会被截断。],
    [•], [ACENT $= 50^compose$ 是参考方位角（任意值；为方便起见，取 AT 范围的一半），用于入口和出口 EFB 的定位。],
    [•], [AT 扇区的入口半径为$R E = R M / cos ( A C E N T - omega^(+) ) = R M / cos ( 5^compose )$，$omega^(+) = 45^compose$ 入口 EFB 相对于 ACENT 的定位。类似地，对于出口参考系的定位，$R S = R M / cos ( A T - ( A C E N T - omega^(-) ) ) = R M / cos ( 5^compose )$ 和 $omega^(-) = - 45^compose$ 出口 EFB 的定位。注意$omega^(+) - omega^(-) = 90^compose$，扇形角的值。],
    [•], [入射角TE与扇区的角度增量一致：TE=5$""^compose$。同样，对于出口帧的定位，5$""^compose$ 位于出口 EFB 的下游，因此 TS $= 5^compose$。],
    [•], [等长度的负漂移 $R M times tan ( A C E N T - omega^(+) ) = R M times tan ( A T - ( A C E N T - omega^(-) ) ) = 0.7366545469 thin upright("cm")$ 需要在 DIPOLE 的上游和下游添加，以考虑 5$""^compose$ 角范围内的光轴附加长度。],
  )
]

(b) SATURNE 1 细胞。

表 8.5 给出了原点位于漂移中间的单元，它包括分裂偶极子，两端添加了一对 2 m 半漂移（图 8.25）。

#tabimg("8.5", [仿真输入数据文件：SATURNE 1 单元，由表 8.3 中的 INCLUDE-ing DIPOLE 和两个半漂移组装而成。该输入数据文件名为 SatI\_cell.inc，定义 SATURNE 1 细胞序列段 S\_SatI\_cell 到 E\_SatI\_cell，用于后续练习中的 INCLUDE 语句], "figures/tab_8_4.png", width: 90%)

封闭轨道；色闭轨道

动量闭合轨道沿漂移设置为零（参见表 8.4 中的坐标：$Y_0 = Y = 0$, $T_0 = T = 0$）， $T E = T S = 0$\]（表 8.3）。

非动量色轨道的径向坐标可以根据色散式（8.26）估计，即

#eqblock($
Y_(upright(delta)) = frac(rho_0, 1 - n) frac(delta p, p) = frac(841.93, 1 - ( - 0.6 )) 10^(- 4) approx 0.21048 thin upright("cm")
$)

而绕环的轨道角为零（动量和离动闭轨道平行于光轴）。

另外，

– $Y_(upright(delta))$ 的精确值的计算是在单元末尾添加 FIT 进行的；

– 为了分别对动量和 $delta p / p = plus.minus 10^(- 4)$ 处的三个粒子进行射线追踪，使用 OBJET\[KOBJ=2\]；

– 为了围绕环进行光线追迹，为了绘制闭合轨道坐标，4 单元序列遵循 FIT 程序。

这会产生表 8.6 中给出的输入数据文件。运行此文件根据 FIT 过程生成以下坐标（摘自 ZGOUBI.res 执行列表）：

#codefig("figures/fig_8_28.png", width: 90%)

局部坐标 Y、T 和初始坐标 $Y_0$、$T_0$（在 OBJET 下定义）分别优于$5 thin mu$m、$0.5 thin mu$rad，确认了这些色品的周期性轨迹。围绕环的轨道坐标如图 8.29 所示。

#tabimg("8.6", [仿真输入数据文件：首先通过一个单元找到$delta p / p = 0 thin plus.minus 10^(- 4)$处的三个周期轨道； FIT 完成后，完成 4 节单元转动], "figures/tab_8_5.png", width: 90%)

#fig("8.29", [围绕环的轨道的径向坐标，动量，以及 $d p / p = plus.minus 10^(- 3)$。使用zpop获得的图表：菜单7； 1/1 打开ZGOUBI.plt； 2/\[6,2\] 对于 Y 与距离 s； 7 绘制。表 8.6 给出了类似图表的 gnuplot 脚本], "figures/fig_8_29.png", width: 86%)

晶格参数

TWISS 命令沿着序列（表 8.5）产生表 8.7 所示的周期波束矩阵结果； MATRIX\[IFOC=11\] 也会。它还生成一个 ZGOUBI.TWISS.out 文件，其中详细说明了沿序列（在光学元件的下游端）的光学功能。该文件的标题详细介绍了该结构的光学参数（表 8.8）。

#tabimg("8.7", [运行表 8.5 SATURNE 1 单元的模拟输入数据文件获得的结果——摘自 ZGOUBI.res 执行列表], "figures/tab_8_6.png", width: 90%)

#tabimg("8.8", [ZGOUBI.TWISS.out 列表的标题部分来自表 8.5 的 SATURNE 1 单元模拟。环波数是当前单元值Q1、Q2的4倍。沿光学序列的光学函数（贝塔函数和导数、轨道、相位超前等）遵循 ZGOUBI.TWISS.out 中的此标题], "figures/tab_8_7.png", width: 90%)

#fig("8.30", [沿 SATURNE 1 细胞的光学功能。它们是从原点（OBJET）的 beta 函数的传输中获得的，使用从 ZGOUBI.plt 中存储的逐步粒子坐标计算出的传输矩阵], "figures/fig_8_30.png", width: 86%)

移动单元格原点

可以通过将两个漂移放置在 DIPOLE 的末端来移动序列的原点。它也可以在 DIPOLE 的中间拍摄，因为后者已被分割。在执行列表 ZGOUBI.res 的顶部提供了一个输入数据序列（扩展了 INCLUDE），它可用于复制粘贴片段。然后可以检查电子感应加速器的音调、色品、动量压缩（表 8.7）没有改变，而束流矩阵却改变了。

沿细胞的光学功能

它们是通过从原点传输束流矩阵来计算的。 ZGOUBI SourceForge 包工具箱中提供的 Fortran 程序 betaFromPlt \[36\] 按以下方式执行此计算： OBJET\[KOBJ=5.1\] 提供初始 beta 函数值（在上一个问题中确定）； DIPOLE 下 IL=2 记录 ZGOUBI.plt 中的逐步粒子数据； DRIFT 下添加的“split 10 2”也可以做到这一点\[36，DRIFT\]。程序 betaFromPlt 使用 ZGOUBI.plt 中读取的粒子坐标计算从序列原点（在 OBJET 处）到所考虑的沿序列的 $upright("step")_(upright("i"))$ 的传输矩阵 $T_(upright(s t e p_i))$ - 与 MATRIX 所做的类似计算\[36，MATRIX Sect.\]。然后使用 (式（14.46）) 将束流矩阵$sigma = mat(delim: "[", beta, - alpha; - alpha, gamma)$从原点传输到$upright("step")_(upright("i"))$

#eqblock($
sigma_(upright(s t e p_i)) = T_(upright(s t e p_i)) sigma_(upright("origin")) tilde(T)_(upright(s t e p_i))
$)

结果如图 8.30 所示。

调谐扫描

表 8.9 给出了一个模拟，源自表 8.5：MATRIX\[IFOC=11\] 已被替换为 TWISS，REBELOTE do 循环重复更改 n。图 8.31 给出了扫描图，表 8.10 详细介绍了一些值。

#tabimg("8.9", [模拟输入数据文件：调扫描，使用REBELOTE重复改变DIPOLE场索引n。束流矩阵和波数由 MATRIX 根据 OBJET\[KOBJ=5\] 生成的 13 个粒子样本的坐标计算得出], "figures/tab_8_8.png", width: 90%)

#fig("8.31", [SATURNE 1 中$0.5 lt.eq n lt.eq 0.757$ 的波数和$sqrt(nu_Y^2 + nu_Z^2) approx sqrt(R / rho_0) = 1.141$ 的扫描。实线来自理论近似值（式（8.23），标记来自数值模拟], "figures/fig_8_31.png", width: 86%)

(c) 贝塔振荡运动的正弦近似。

#tabcap("8.10")[波数对索引 n 的依赖性，来自数值射线追踪（表示为“ray-tr.”的列）和理论]
#block(width: 100%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
  #set text(size: 8.2pt)
  #table(
    columns: (7fr, 10fr, 10fr, 10fr, 10fr,),
    align: left + top,
    inset: 3pt,
    stroke: none,
    table.hline(stroke: 0.7pt),
    table.header(table.cell(rowspan: 2)[n], table.cell(colspan: 2)[ $nu_Y$ ], table.cell(colspan: 2)[ $nu_Z$ ]),
    table.hline(stroke: 0.4pt),
    [射线-tr。], [ $sqrt(( 1 - n ) R / rho_0)$ ], [射线-tr。], [ $sqrt(n R / rho_0)$ ],
    [ 0.5 ], [ 0.810353 ], [ 0.806987 ], [ 0.810353 ], [ 0.806987 ],
    [ 0.6 ], [ 0.724125 ], [ 0.721791 ], [ 0.888583 ], [ 0.884010 ],
    [ 0.7 ], [ 0.626561 ], [ 0.625089 ], [ 0.960806 ], [ 0.954840 ],
    [ 0.757 ], [ 0.563635 ], [ 0.562580 ], [ 0.999804 ], [ 0.992955 ],
    table.hline(stroke: 0.7pt),
  )
]

近似值

#eqblock($
y ( theta ) = A thin cos ( nu_Z theta + phi.alt )
$)

（考虑水平运动会得出类似的结论）。该表达式中各个参数的值确定如下：

– 用于比较的粒子射线追踪以初始偏移 $Z_0 ( theta = 0 ) = 5$ cm 启动。在发射点（漂移的中间），束流椭圆是直立的（见下文），而相空间运动是顺时针的，因此

#eqblock($
upright(A) = 5 thin c m quad a n d quad phi.alt = 0
$)

– 4 单元环的垂直贝塔振荡工作点为（表 8.8）

#eqblock($
upright(nu)_Z = 4 times 0.222146 = 0.888284
$)

– $theta = s / R$ 和 $R = integral.cont d s / 2 pi$ 以及（表 8.8）

#eqblock($
upright(2) pi R = c i r c u m f e r e n c e = 2 pi times 10.9658 = 68.9 thin m
$)

与正弦近似的一致性如图 8.32 所示。

#fig("8.32", [垂直贝塔振荡运动，围绕 SATURNE 1 环五圈，来自射线追踪（调制振荡）和正弦近似，叠加], "figures/fig_8_32.png", width: 86%)

(d) 波束包络，周期椭圆。

使用 OBJET\[KOBJ=8\]，通过单元发射一些粒子，初始坐标采用公共不变量（水平和/或垂直）。输入数据文件如表 8.11 所示。初始椭圆参数（在 OBJET 下）是周期值 $alpha_Y = alpha_Z = 0$、$beta_Y = 14.426$ m、$beta_Z = 11.411$ m，可在 ZGOUBI.TWISS.out（表 8.8）中找到。这样生成的包络和数量$u^2 ( s ) / thin epsilon_u / pi$（式（8.22））如图8.33所示。$u^2 ( s ) / thin epsilon_u / pi$的极值分别为$hat(beta)_Y = 15.7 thin$m和$hat(beta)_Z = 13.08 thin$m，与之前的推导一致（表 8.8 和图 8.30 中的 BETXMAX 和 BETYMAX 值）。

此射线追踪还提供了粒子在其共同直立不变量上的坐标（图 8.34）

#eqblock($
u^2 / beta_u + beta_u u' ""^2 = epsilon_u / pi
$)

在单元格的开头和结尾（$epsilon_u / pi = 10^(- 4)$，此处）。这允许检查初始椭圆参数（在 OBJET 下，表 8.11）是否是有效的周期性值，以及光线跟踪是否正确，即通过观察初始椭圆和最终椭圆是否重叠。

#tabimg("8.11", [模拟输入数据文件：对 SATURNE 1 单元中的 60 个粒子进行射线追踪以生成束流包络。将粒子数据沿着 DIPOLE 和分割 DRIFT 存储在 ZGOUBI.plt 中。 INCLUDE 文件和段的定义见表 8.5], "figures/tab_8_10.png", width: 90%)

#fig("8.33", [左：通过绘制 SATURNE 1 单元上的坐标 Y(s)（较大偏移，红色，沿着漂移和偶极子）或 Z(s)（较小偏移，蓝色）生成的水平和垂直包络，60 个粒子均匀分布在公共 $10^(- 4) thin pi$m 不变量上，水平或垂直（而另一个不变量为零）。右：$Y^2 ( s ) / thin epsilon_Y / pi$和$Z^2 ( s ) / thin epsilon_Z / pi$的图；它们的极值分别与$beta_Y ( s )$和$beta_Z ( s )$一致。使用zpop获得的图表：菜单7； 1/1 打开ZGOUBI.plt； 2/\[6,2\]（或\[6,4\]），Y 与 s（或 Z 与 s）； 7 绘图；选项 3/14 将 Y（或 Z）求平方并标准化为 $epsilon_(Y thin Z) / pi$], "figures/fig_8_33.png", width: 86%)

#fig("8.34", [60 个均匀分布在共同周期不变量上的粒子（$epsilon_Y = 10^(- 4) pi$m 和 $epsilon_Z = 0$，左图，或相反的右图）已在细胞中被跟踪。初始和最终相空间坐标显示在这些图中：初始和最终椭圆叠加。图中给出的光学函数值来自均方根匹配，无论初始坐标还是最终坐标；他们确实同意 TWISS 结果（表 8.8）。使用zpop获得的图表：菜单7； 1/5 打开ZGOUBI.fai； T 与 Y（或 P 与 Z）为 2/\[2,3\]（或 \[4,5\]）； 7 绘制], "figures/fig_8_34.png", width: 86%)

(e) 加速循环。辛性检查。

发射 11 个粒子，以 30,000 转的速度加速

#eqblock($
Delta W = q hat(V) thin sin phi.alt_s = 200 times sin 150^0 = 100 upright(thin) k e V / t u r n
$)

($E : 3.6 thin upright("MeV ") arrow.r 3.0036$ GeV)，全部均匀分布在相同的初始垂直不变量上

#eqn("8.57", $
Z^2 / beta_Z + beta_Z Z' ""^2 = epsilon_Z / pi
$)

与 $epsilon_Z / pi = 10^(- 4) upright(thin) m$，或者标准化后的$beta gamma epsilon_Z / pi = 0.08768 times 10^(- 4) upright(thin) m$。

仿真文件如表 8.12 所示。使用 CAVITE\[IOPT=3\]，它提供 RF 相位独立升压

#eqblock($
Delta W = q hat(V) sin phi.alt_s
$)

，因为这里不需要包括同步加速器运动，甚至更好，对自旋问题（f）的预期这确保了恒定的去极化共振交叉速度，因此排除了任何多次交叉的可能性（关于该效果可以参考\[40\]）。

#tabimg("8.12", [模拟输入数据文件：跟踪在同一垂直不变量上发射的 11 个粒子。 INCLUDE 添加 SATURNE 1 单元四次，后者在表 8.5 中定义], "figures/tab_8_11.png", width: 90%)

电子感应加速器阻尼

图 8.35 显示了各个粒子在加速范围内的阻尼垂直运动，以及 11 个粒子在椭圆不变量上的初始和最终分布。加速周期结束时与匹配椭圆的偏离 3 GeV（式（8.57） 和 $epsilon_Z / pi = 1.0745 times 10^(- 6)$ m）是微乎其微的。

数值积分的非辛度

作为积分步长函数的非辛度如图 8.36 所示。初始运动被视为近轴，垂直运动被认为是因为它采用离中平面泰勒展开场\[36，偶极子部分\]，这是一项严格的测试，因为后者预计会进一步恶化洛伦兹方程积分方法（截断泰勒级数方法\[36，式（1.2.4）\]）固有的非辛性。

#fig("8.35", [左：阻尼垂直运动，30,000 圈内从 3.6 MeV 到 3.004 GeV。右图：11 个粒子（方块）的初始坐标采用共同不变量 $epsilon_Z ( 0 ) = 10^(- 4) thin pi$m（在 3.6 MeV，$beta gamma = 0.0877$，因此$beta gamma epsilon_Z ( 0 ) = 8.77 times 10^(- 6) thin pi$m）； 30,000 圈（交叉）后的最终坐标似乎仍然是（偏差可忽略不计）在一个共同不变量上，其值为 $epsilon_Z ( f i n a l ) = 2.149 times 10^(- 6) thin pi$m，或 $beta gamma epsilon_Z ( f i n a l ) = 8.77 times 10^(- 6) thin pi$m（在 3.004 GeV，$beta gamma = 4.08045$），等于初始值$beta gamma epsilon_Z ( 0 )$], "figures/fig_8_35.png", width: 86%)

#fig("8.36", [归一化不变量的逐轮演化，$beta gamma epsilon_Z ( t u r n ) / beta gamma epsilon_Z ( 0 )$（初始$epsilon_Z ( 0 )$采用近轴），积分步长为 1、2 和 4 cm], "figures/fig_8_36.png", width: 86%)

波数的演变

Fortran 工具unesFromFai\_iterate 可用于计算作为圈数或能量函数的曲调，它从 ZGOUBI.fai 读取逐圈粒子数据，并在如此多的圈（例如几十个，例如此处 100 个）、每隔这么多圈（此处为 300 个）上计算离散傅里叶变换 \[41\]。典型结果如图 8.37 所示，曲调具有预期值：$nu_Y = 0.7241$、$nu_Z = 0.8885$。采用 100 keV/转的加速率（即$hat(V) = 200$ kV 和$phi.alt_s = 150^compose$），以节省计算时间。使用选项 NTIM=$- 1$ 进行标度会导致磁场严格遵循 CAVITE 的动量增强。

#fig("8.37", [水平分数环调谐（左垂直轴），$nu_Y approx 0.7241$，和垂直环调谐（右垂直轴），$nu_Z approx 0.8885$，作为匝数的函数，超过 30,000 转（$E : 0.0036 arrow.r 3$ GeV，速率为 100 keV/ 转）], "figures/fig_8_37.png", width: 86%)

(f) 穿过孤立的固有去极化共振。

仿真使用表 8.12 的输入数据文件，并进行以下更改：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [在 OBJET 下：第 1 行，更改$G gamma_R = 4 - nu_Z approx 3.1$ 上游的初始$G gamma approx 2.95$ 的参考刚度 BORO；第三行，请求单个粒子（“1 1 1”，代替 11，“1 11 1”）；第6行，将不变式$epsilon_Z / pi$设置为所需的值，$epsilon_Y / pi$值无关紧要。生成的对象：],
    [•], [更改 DIPOLE 下的场值（例如通过 SCALING）与新的 BORO 值一致，以便保持曲率半径 $rho_0 = B O R O / B = 8.4193$ m（表 8.1），],
    [•], [在 CAVITE 下，将峰值电压设置为所需值，],
    [•], [，将圈数设置为合适的值：总共15,000圈，其中8,000圈在谐振上游左右，方便10 keV/圈的加速率。],
  )
]

#codefig("figures/fig_8_38.png", width: 90%)

改变粒子不变值

通过孤立共振的七个不同不变值$epsilon_Z / pi = 1 thin 2 thin 10 thin 20 thin 40 thin 80 thin 200 thin mu$m 的粒子自旋运动，在光学序列开始时观察到（FAISTORE\[b\_polarLand.fai\] 位置，表 8.12），如图 8.38 所示。

#fig("8.38", [通过孤立共振 $G gamma_R = 4 - nu_Z$ 逐轮旋转运动，对于从（上到下）$1 thin mu$m 到 $200 thin mu$m 的 7 个不同的粒子不变量值，发生完全自旋翻转。使用zpop获得的图表：菜单7； 1/8 打开b\_polarLand.fai； 2/\[39,23\] $S_Z$ 与回合； 7 绘制], "figures/fig_8_39.png", width: 86%)

固有共振强度满足 $| epsilon.alt_R |^2 = A thin epsilon_Z$，A 为表征晶格的因子（参见第 9.2.7 节、式（9.53））。 另一方面，根据 Froissart-Stora 公式（式（8.51））可得

#eqn("8.58", $
| epsilon.alt_R |^2 = frac(2 alpha, pi) ln (frac(2, 1 + S_(upright("Z,f")) / S_(upright("Z,i")))) arrow.r^(S_(upright("Z,f")) approx S_(upright("Z,i"))) alpha / pi (1 - S_(upright("Z,f")) / S_(upright("Z,i")))
$)

与 $alpha$，交叉速度（式（8.52），一个常数。因此，人们期望找到 $1 / epsilon_Z ln (frac(2, 1 + S_(upright("Z,f")) / S_(upright("Z,i"))))$ 常数。

根据$P_f / P_i$跟踪结果计算共振强度，使用式（8.58），需要穿越速度的值，即

#eqn("8.59", $
alpha = frac(1, 2 pi) frac(Delta E, M) = frac(1, 2 pi) frac(20 times 10^3 times sin 30^compose thin "eV/turn", 938.27208 times 10^6 thin "eV") = 1.696 times 10^(-6)
$)

表 8.13，最右一列，显示了如此获得的比率 $| epsilon.alt_R |^2 / epsilon_Z / pi$，基本上与预期一致。

#tabcap("8.13")[不变值$epsilon_Z / pi$ 与数量$ln (frac(2, 1 + S_(upright("Z,f")) / S_(upright("Z,i")))) prop | epsilon.alt_R |^2$ (式（8.58）。$hat(V) = 20$ kV，此处穿越速度$alpha = 1.696 times 10^(- 6)$ (式（8.59）. $S_(upright("Z,i")) = 1$ 始终，而 $S_(upright("Z,f"))$（第 2 列）是图 8.38 中的粗略估计。最右列给出了结果比率 $| epsilon.alt_R |^2 / epsilon_Z / pi$，基本恒定。]
#block(width: 100%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
  #set text(size: 8.2pt)
  #table(
    columns: (9fr, 8fr, 10fr, 10fr,),
    align: left + top,
    inset: 3pt,
    stroke: none,
    table.hline(stroke: 0.7pt),
    table.header([$epsilon_Z / pi$ ($mu$ m)], [ $S_(upright("Z,f")) / S_(upright("Z,i")) equiv S_(upright("Z,f"))$ ], [ $ln frac(2, 1 + S_(upright("Z,f")))$ ], [ $frac(| epsilon.alt_R |^2, epsilon_Z / pi)$ ($times 10^(- 8)$) ]),
    table.hline(stroke: 0.4pt),
    [ 1 ], [ 0.89 ], [ 0.024568 ], [ 2.652645 ],
    [ 2 ], [ 0.795 ], [ 0.046965 ], [ 2.535451 ],
    [ 10 ], [ 0.17 ], [ 0.232844 ], [ 2.514034 ],
    [ 20 ], [ −0.35 ], [ 0.488116 ], [ 2.635115 ],
    [ 40 ], [ −0.78 ], [ 0.958607 ], [ 2.587537 ],
    [ 80 ], [ −0.975 ], [ 1.903089 ], [ 2.568474 ],
    table.hline(stroke: 0.7pt),
  )
]

改变穿越速度

使用$hat(V) = 10$ kV，交叉速度降低了 2 倍，因此匝数加倍，达到 30,000，这是对上一个问题中使用的输入数据模拟文件的唯一修改。跟踪结果（表 8.14）显示 $frac(hat(V), epsilon_Z / pi) times ln (frac(2, 1 + S_(upright("Z,f")) / S_(upright("Z,i"))))$ 是恒定的，正如预期的那样。

#tabcap("8.14")[加速度$Delta E prop hat(V)$ 与数量$ln (frac(2, 1 + S_(upright("Z,f")) / S_(upright("Z,i"))))$ 的关系。归一化为 $epsilon_Z / pi$，他们的乘积（最右边的列）看起来基本上是恒定的，正如预期的那样]
#block(width: 100%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
  #set text(size: 8.2pt)
  #table(
    columns: (8fr, 7fr, 9fr, 7fr, 7fr,),
    align: left + top,
    inset: 3pt,
    stroke: none,
    table.hline(stroke: 0.7pt),
    table.header([$epsilon_Z / pi$ ($mu$m)], [$hat(V)$ (kV)], [ $S_(upright("Z,f")) / S_(upright("Z,i")) equiv S_(upright("Z,f"))$ ], [ $ln frac(2, 1 + S_(upright("Z,f")))$ ], [ $frac(hat(V), epsilon_Z / pi) times ln frac(2, 1 + S_(upright("Z,f")))$ ]),
    table.hline(stroke: 0.4pt),
    [ 1 ], [ 10 ], [ $+$0.79 ], [ 0.048 ], [ 0.482 ],
    [ 10 ], [ 10 ], [ −0.33 ], [ 0.475 ], [ 0.475 ],
    [ 20 ], [ 10 ], [ −0.78 ], [ 0.959 ], [ 0.479 ],
    [ 1 ], [ 20 ], [ $+$0.89 ], [ 0.025 ], [ 0.49 ],
    [ 2 ], [ 20 ], [ $+$0.795 ], [ 0.047 ], [ 0.47 ],
    table.hline(stroke: 0.7pt),
  )
]

#fig("8.39", [SATURNE 1 中的共振穿越，$S_Z ( G gamma )$ 的逐回合记录。 4 周期晶格中的系统共振 $G gamma = 4 k plus.minus nu_Z$（红色），以及 1 周期扰动光学晶格中的随机共振 $G gamma = k plus.minus nu_Z$（蓝色）。使用zpop获得的图表：菜单7； 1/8 打开b\_polarLand.fai； 2/\[59,23\] $S_Z$ 与 $G gamma$； 7 绘制], "figures/fig_8_40.png", width: 86%)

系统共振、随机共振

单粒子跟踪超出了$G gamma = 8 + nu_Z approx 8.89$，以 100 kV/圈的速率旋转了 40,000 圈。由此产生的$S_Z ( G gamma )$，图 8.39，表明在 4 周期晶格中，唯一的系统共振被激发，而如果 4 周期被破坏，所有共振都会被激发 - 此处，通过将一个偶极子中的索引更改为$n = - 0.66$，周期为 1。

(g) 穿过弱去极化共振的自旋运动。

目标是根据菲涅尔积分模型 (式（8.53）) 检查数值结果。使用小幅度垂直运动和快速交叉获得弱共振。

在以下条件下对单个粒子进行射线追踪：

– 要跨越的共振：$G gamma_R = 4 - nu_y approx 3.1115$，

– 加速度：峰值电压$hat(V) = 100$ kV，同步相位$phi.alt_s = 30^compose$，

– 粒子不变量$epsilon_Z / pi = 10^(- 6)$ m。

初始刚度取共振上游几百圈，即$B rho_(upright("ref")) = 4.0880774$ T m，605.226550 MeV，$G gamma = 2.94931241$，到$G gamma_R$ 的距离为$4 - nu_Z - 2.949312415 approx 0.16223$。跟踪超出$G gamma_R$延伸几千圈，使得$S_Z$达到其渐近值，从中可以使用式（8.58）计算谐振强度$| epsilon.alt_R |$。

仿真文件如表8.15所示。请注意标度因子 SCL 的新设置：DIPOLE 场设置为曲率半径 $rho_0 = 8.4193$ m，给定参考刚度 $B rho_(upright("ref")) equiv B O R O = 0.274426548$ Tm（表 8.3）。然而，参考刚度现在更改为 $B rho_(upright("ref")) = 4.0880774$ T m，因此保持 $rho_0$ 需要在第 1 圈将 DIPOLE 中的场标度 $4.0880774 / 0.274426548 = 14.8968$：这是标度下的新因子 $S C L = 14.8968$（表 8.15）。 SCALING 下的选项 NT=$- 1$ 确保标度因子将自动逐圈地跟随 CAVITE 的刚性提升，从而保持恒定的曲率半径 $rho_0 = 8.4193$ m。

由此产生的逐向旋转运动如图 8.40 所示。叠加了菲涅耳积分模型（式（8.53）），后者参数如下：

– 穿越速度$alpha = frac(1, 2 pi) frac(Delta E, M) = frac(1, 2 pi) frac(10^5 times sin 30^compose thin "eV/turn", 938.27208 times 10^6 thin "eV") = 8.4812 times 10^(-6)$，

– 渐近 $S_(upright("Z,f")) = 0.999780$，而初始$S_(upright("Z,i")) = 1$，因此 (式（8.58）

#eqblock($
| epsilon.alt_R |^2 = 5.939 times 10^(- 10)
$)

– 轨道角原点设定在$G gamma_R$位置，即1699转。

#tabimg("8.15", [模拟输入数据文件：跟踪在垂直不变量$epsilon_y / pi = 10^(- 6) thin$m 上发射的粒子，水平运动无关，此处取零。 INCLUDE 添加 SATURNE 1 单元四次，后者在表 8.5 中定义], "figures/tab_8_14.png", width: 90%)

#fig("8.40", [通过孤立共振$G gamma_R = 4 - nu_Z$逐匝旋转运动，共振强度较弱的情况。调制曲线（蓝色）：来自射线追踪。平滑曲线（黑色）：菲涅尔积分模型], "figures/fig_8_41.png", width: 86%)

(h) 共振附近的静止自旋运动。

表 8.15 的模拟输入数据文件可用于这些固定能量试验，但有一些变化，如下：

– 使用 OBJET\[KOBJ=1\] 是因为它允许定义一组具有采样动量偏移的粒子，即：

#codefig("figures/fig_8_42.png", width: 90%)

– BORO 更改后，更接近$G gamma_R = 4 - nu_y approx 3.1115$，DIPOLE 场需要设置为 5.27284 kG，

– REBELOTE\[IPASS$approx$几千\] 的匝数至少会导致 $S_Z ( t u r n )$ 的振荡（进动频率随着距谐振的距离而增加，谐振上的最小值为 $omega = | epsilon.alt_R |$ \[43，图 3.4\]），其中方便确定$⟨S_Z⟩$。

图 8.41 显示了自旋垂直分量在绕特征向量$arrow(n)$进动时的逐轮演化\[43，第 3.6.2 节，图 3.3\]。

#fig("8.41", [SATURNE 1 中以固定能量进动的自旋垂直分量的逐轮值，在序列开始时观察到，其中自旋开始垂直 ($S_Z = 1$)。到共振的距离越大（或越小），进动轴越接近垂直（或弯曲平面），振荡频率越大（或越小）$omega = sqrt(Delta^2 + | epsilon.alt_R |^2)$], "figures/fig_8_43.png", width: 86%)

进动轴垂直分量的快速且足够准确的近似是 $⟨S_Z⟩ #h(-0.17em) |_(upright("period")) = 1 / 2 {m i n [S_Z ( theta )] + m a x [S_Z ( theta )]}$，它产生图 8.42 的 $⟨S_Z⟩ ( Delta )$ 图。

#fig("8.42", [自旋进动轴的垂直分量（绝对值）作为$G gamma$ 的函数，位于共振附近。标记来自跟踪（656 个粒子），实线和$G gamma_R$ 和$nu_Z$ 的数值来自使用式（8.49） 的拟合], "figures/fig_8_44.png", width: 86%)

$⟨S_Z⟩$ 值的匹配 (式（8.49）

#eqblock($
| S_Z ( Delta ) | = frac(| Delta |, sqrt(Delta^2 + | epsilon.alt_R |^2))
$)

给定$G gamma_R = 4 - nu_Z$，分别产生垂直调和共振强度值，

#eqblock($
nu_Z = 0.88845 #h(2em) upright("and") #h(2em) | epsilon.alt_R | = 2.77 times 10^(- 4)
$)

垂直调音$nu_Z$ 与之前的结果相当一致，$epsilon_Z / pi = 79 times 10^(- 6)$ m 的$| epsilon.alt_R | = 2.77 times 10^(- 4)$ 也与上一题（h）中的$epsilon_Z / pi = 10^(- 6)$ m 的$| epsilon.alt_R | = 2.44 times 10^(- 5)$ 一致。差异值得进一步检查，这个留给读者。

(i) 束去极化。

自旋去极化共振位于（图 8.43 和 8.44）

#eqblock($
G gamma_R = k plus.minus nu_Z = k plus.minus 0.888284 quad equiv 4 - 0.888284 thin 4 + 0.888284 thin 8 - 0.888284
$)

其中 $nu_Z$ 取自表 8.8 或表 8.37。 $G gamma_R$ 以$G gamma ( 3 thin upright("GeV") ) = 7.525238 < 8 + nu_Z$为界

用于跟踪这些共振的模拟数据文件与问题 (e)、表 8.12 中的相同，但以下内容除外：

– 将 MCOBJET（待注释）替换为 OBJET（待注释），

– 在 CAVITE 下将峰值电压 $V = 20$ kV 替换为 $V = 200$ kV，

– 在 REBELOTE 下，请求 300,000 转周期而不是 30,000。

MCOBJET 创建具有高斯横向和纵向密度的 200 个粒子束，在 3.6 MeV 时具有以下 rms 值：

#eqblock($
epsilon_Y / pi = 25 thin mu upright("m") thin quad epsilon_Z / pi = 10 thin mu upright("m") thin quad frac(d p, p) = 10^(- 4)
$)

CAVITE 以 $q hat(V) sin ( phi.alt_s ) = 10$ keV/转（$hat(V) = 20 thin k V$、$phi.alt_s = 150^compose$）的速率将该束从 3.6 MeV 加速到 3 GeV，共 300,000 转。

图 8.43 显示了在 200 个跟踪的粒子中选取的一些粒子的样本 $S_Z$ 自旋分量。 图 8.44 显示了$⟨S_Z⟩$，束的平均偏振（表 8.16 中给出的 gnuplot 脚本）。

#fig("8.43", [一些粒子的垂直自旋分量从 3.6 MeV 加速到 3 GeV。使用zpop获得的图表：菜单7； 1/2 打开b\_ZGOUBI.fai； 2/\[39,23\] $S_Z$ 与回合； 7 绘制], "figures/fig_8_45.png", width: 86%)

#fig("8.44", [200 个粒子束的平均垂直自旋分量，从 3.6 MeV 加速到 3 GeV], "figures/fig_8_46.png", width: 86%)

#tabimg("8.16", [一个 gnuplot 脚本，用于沿加速斜坡绘制 200 个粒子集的平均垂直自旋分量（图 8.44）。平均值是由 awk 脚本预先计算的，该脚本从 ZGOUBI.fai 读取必要的数据。], "figures/tab_8_15.png", width: 90%)

可以使用式（8.58），根据 200 个粒子的上游和下游束极化的平均值，计算出三个交叉共振中任意一个的强度。可以使用不同的垂直发射率（在 MCOBJET 下）重复此跟踪模拟来执行对束的垂直发射率的依赖。

检查共振去极化效应对交叉速度的依赖性可以通过以不同的加速率 $hat(V) thin sin ( phi.alt_s )$ 重复此跟踪模拟来执行。

#exer("8.2", [建造ZGS同步加速器。自旋共振])

(a) ZGS同步加速器模型。

DIPOLE 用于模拟两个单元偶极子。在填写 DIPOLE 下的数据列表时，手头需要有图 8.28（除了用户指南之外）。关于这些数据的一些评论：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [DIPOLE 场是在圆柱坐标系中定义的。],
    [•], [弯曲扇区为45$""^compose$，这也是初步硬边模型中的场区延伸角AT。],
    [•], [考虑边缘场时，角度范围 AT 必须包含 45$""^compose$ 扇区两端的边缘场：额外的 5$""^compose$ 负责处理，总共 AT=55$""^compose$，这确保了不存在截断AT 扇区边界处的边缘场，覆盖束流的所有径向偏移。],
    [•], [RM 给出曲率半径值，$R M = B rho / B = 1.035270_(upright([ T thin m ])) / 0.04986851_(upright([ T ])) = 20.76$ m，这使得磁体定位和闭合轨道检查更容易（见下文）。],
    [•], [场刚度和参考刚度针对注入能量，50 MeV，任意选择。],
    [•], [ACENT=27.5$""^compose$ 是入口和出口 EFB 定位的参考方位角。它取于 AT 范围的中间，任意选择。],
    [•], [AT 扇区的入口半径为$R E = R M / cos ( A T - omega^(+) ) = R M / cos ( 5^compose )$，$omega^(+) = 22.5^compose$ 入口 EFB 相对于 ACENT 的定位（图 8.28）。类似地，对于出口参考系的定位，$R S = R M / cos ( A T - ( A C E N T - omega^(-) ) ) = R M / cos ( 5^compose )$ 和 $omega^(-) = - 22.5^compose$ 出口 EFB 的定位。请注意$omega^(+) - omega^(-) = 45^compose$，弯曲角度的值。],
    [•], [入射角TE与45$""^compose$扇区的延伸一致，即TE=-5$""^compose$。同样，对于出口框架的定位，出口 EFB 下游 5$""^compose$，TS=5$""^compose$。],
  )
]

为了构建单元，首先构建两个单元偶极子（它们是镜像对称的，因此构建一个，然后构建另一个），最好按以下步骤进行：

#tabimg("8.17", [仿真输入数据文件：硬边模型中的 45$""^compose$ 扇形弯曲。参考轨迹具有相同的入口和出口位置以及相反的符号角。它与圆弧$R = R M$重合。 MATRIX 计算偶极子的传输矩阵（此表的底部），用于与边缘场模型进行比较], "figures/tab_8_16.png", width: 90%)

(i) 首先在硬边模型中构建一个 45$""^compose$ 扇区（表 8.17）。位于 DIPOLE 旁边的 FAISCEAU 结果表明，以半径 $R = R M$ 进入 DIPOLE 的轨迹，垂直于 EFB（因此，OBJET 中的 $Y_0 = 0$ 和 $T_0 = 0$）确实以 Y 退出$=$ 0 和 T $=$ 0。此阶段的数据验证可以通过比较用 MATRIX 计算的 DIPOLE 传输矩阵和理论期望（式（14.6）之后：

#eqblock($
T = mat(delim: "(", cos alpha, rho sin alpha, 0, 0, 0, rho ( 1 - cos alpha ); - 1 / rho sin alpha, cos alpha, 0, 0, 0, sin alpha; 0, 0, 1, rho alpha, 0, 0; 0, 0, 0, 1, 0, 0; sin alpha, 0, 0, 0, 1, rho ( alpha - sin alpha ); 0, 0, 0, 0, 0, 1) quad ""^(alpha = pi / 4 thin ) quad mat(delim: "(", 0.7071, 14.6795, 0, 0, 0, 6.0804; - 0.03406, 0.7071, 0, 0, 0, 0.7071; 0, 0, 1, 16.3048, 0, 0; 0, 0, 0, 1, 0, 0; 0.7071, 0, 0, 0, 1, 1.6253; 0, 0, 0, 0, 0, 1)
$)

MATRIX 计算结果可以在表 8.18 中找到进行比较。

#tabimg("8.18", [表 8.17 模拟文件结果], "figures/tab_8_17.png", width: 90%)

(ii) 接下来，添加边缘场，包括添加到 AT 的 5$""^compose$ 扩展（表 8.19）。在两端添加了长度为 $R M tan ( 5^compose ) = 181.62646548$ cm 的负漂移，以便恢复实际的 45$""^compose$ 扇区开口。 FIT 过程找到恢复精确轨道偏差所需的场值，因为轨道偏差在引入边缘场时会受到扰动。同样，FAISCEAU 允许检查 DIPOLE 数据的正确性：出口坐标为 Y $=$ 0 和 T $=$ 0；然而，在边缘场的影响下，穿过偶极子的路径发生了变化，因此其长度：s $=$ 1630.459 cm 与硬边缘情况相比略有不同（半径为$R M = 2076$ cm 的圆弧，长度为 1630.487 cm）

#tabimg("8.19", [仿真输入数据文件：ZGS 45$""^compose$ 扇形弯曲，具有入口和出口 EFB 楔角和边缘场。参考轨迹具有相同的入口和出口位置以及相反的符号角。它靠近弧$R = R M$，但由于边缘场而与后者不严格重合。 MATRIX 计算偶极子的传输矩阵，以便与硬边缘模型进行比较。添加长度为 $R M tan ( 5^compose ) = 181.62646548$ cm 的负漂移以恢复硬边路径长度], "figures/tab_8_18.png", width: 90%)

(iii) 接下来，添加 EFB 角度：扇区正在闭合（按照惯例楔角$epsilon_1 > 0$ 和$epsilon_2 > 0$），因此 DIPOLE 下的 EFB 倾斜角$theta$ 在入口处为正，在出口处为负（图 8.28）。为了达到正确的波数值（这将在下面讨论），楔角取为$epsilon_1 = 13^compose$和$epsilon_2 = 8^compose$。这些考虑导致以下结果：

– 单元上游偶极子的入口（分别是出口）EFB 相对于参考轨道倾斜角度 $theta = + 13^compose$（分别为 $theta = - 8^compose$）（图 8.27），

– 下游偶极子的入口（或出口）EFB 相对于参考轨道倾斜角度 $theta = + 8^compose$（或$theta = - 13^compose$）。

最后一步需要再次重新调整偶极子的径向定位（RE 和 RS，分别为入口和出口半径）和场。为了这个目标，表 8.19 中的 FIT 过程添加了一个变量：耦合的 RE 和 RS 半径，以及一个约束：参考轨道在偶极子出口处的径向偏移为零。该 FIT 导致重新调整磁场和 RE、RS 定位，并具有各自的值

#eqblock($
B_0 = 0.49860858 thin k G quad upright(" and") quad R E = R S = 2084.5090 thin c m
$)

这些是表 8.20 中 ZGS 单元模拟中使用的值，

(iv)，最后，将这个偶极子及其镜像对称组装在一个单元中（图 8.27 和表 8.20）。通过仅排列入口和出口楔角即可获得镜像对称。该单元在两端各有一个半长漂移，在偶极子之间有一个短漂移。为简化起见，三者均等长，均为 3.37 m。

#tabimg("8.20", [仿真输入数据文件：ZGS 单元简化模型，通过将 8.19 中的 DIPOLE 及其表镜像对称组装起来，并添加漂移空间得到。该输入数据文件定义了ZGS单元序列段S\_ZGS\_cell至E\_ZGS\_cell。它还定义了偶极子段 S\_ZGS-DIP\_UP 至 E\_ZGS-DIP\_UP（单元的第一个偶极子）和 S\_ZGS-DIP\_DW 至 E\_ZGS-DIP\_DW（单元的第二个偶极子）。在进一步的 INCLUDE 语句中，该文件以 ZGS\_cell.inc 名称使用], "figures/tab_8_19.png", width: 73.1%)

晶格参数

TWISS 命令沿序列（表 8.20）生成表 8.21 中所示的周期性束流矩阵结果。它还生成一个 ZGOUBI.TWISS.out 文件，其中详细说明了沿序列（在光学元件的下游端）的光学功能。该文件的标题详细说明了该结构的光学参数（表 8.22）。

#tabimg("8.21", [运行表 8.20 的模拟输入数据文件获得的结果，ZGS 单元——摘自 ZGOUBI.res 执行列表], "figures/tab_8_20.png", width: 90%)

#tabimg("8.22", [表 8.20 的 ZGS 单元模拟产生的 ZGOUBI.TWISS.out 文件摘录。请注意，环（4 周期）波数是下面单元格值 Q1、Q2 的 4 倍。沿着光学序列的光学函数（贝塔函数和导数、轨道、相位超前等）被列为标题后面的 ZGOUBI.TWISS.out 的一部分。该列表的顶部和底部部分如下所示], "figures/tab_8_21.png", width: 90%)

(b) ZGS 单元的 Betatron 功能。

在沿序列（以及整个偶极子）产生贝塔函数的各种方法中，基于逐步射线追踪过程中 ZGOUBI.plt 中粒子坐标的存储，有两种可能性：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [1.], [一种直接的方式是使用 OBJET\[KOBJ=5\] 并将如此获得的 13 粒子集传输到序列中；然后，ZGOUBI工具箱\[39\]中的betaFromPlt可用于根据逐步积分过程中记录在ZGOUBI.plt中的粒子坐标值，沿着序列逐步计算从原点开始的传输矩阵；],
    [2.], [一种间接方法，包括在公共不变量（水平和/或垂直）上发射一些粒子，然后绘制 s 相关量 $hat(Y)^2 ( s ) / epsilon_Y$ 和/或 $hat(Z)^2 ( s ) / epsilon_Z$。后者的最大值是距离 s 的函数，是沿序列的贝塔函数$beta_(upright("Y,Z")) ( s )$。],
  )
]

这里采用的是第二种方法（这是任意选择，练习题可以在使用第一种方法的各个章节中找到，可以参考）。

按照上述方法(2)导出贝塔函数的输入数据文件如表 8.23 所示。初始椭圆参数（在 OBJET 下）是周期值，即 $alpha_Y = alpha_Z = 0$、$beta_Y = 28.63$ m、$beta_Z = 37.01$ m，它们是 (a) 中执行的 TWISS 过程的子产品，可在 ZGOUBI.TWISS.out 中找到（表 8.22）。生成的包络及其平方值如图 8.45 所示。请注意，此射线追踪还提供了 60 个粒子在其共同直立不变量上的坐标

#eqblock($
x^2 / beta_x + beta_x x' ""^2 = epsilon_x / pi
$)

位于单元格的开头和结尾（其中 x 代表 Y 或 Z，此处为 $epsilon_(upright("Y,Z")) / pi = 10^(- 4)$）。这允许检查初始椭圆参数（在 OBJET 下，表 8.23）是否是有效的周期性值，并且光线跟踪是否正确，即通过观察初始和最终椭圆是否重叠（图 8.46）。

#tabimg("8.23", [模拟输入数据文件：穿过 ZGS 单元的射线追踪 60 个粒子以生成束流包络。将粒子数据沿着 DIPOLE 和分割 DRIFT 存储在 ZGOUBI.plt 中。 INCLUDE 文件和段的定义见表 8.20], "figures/tab_8_22.png", width: 90%)

#fig("8.45", [左：通过绘制 ZGS 单元上的坐标 Y(s)（粗线，红色，仅沿着漂移）或 Z(s)（细线，蓝色）生成的水平和垂直包络，60 个粒子均匀分布在公共 $10^(- 4) thin pi$m 不变量上，水平或垂直（而另一个不变量为零）。右：$Y^2 ( s ) / epsilon_Y$ 和$Z^2 ( s ) / epsilon_Z$ 的绘图：极值分别与$beta_Y ( s )$ 和$beta_Z ( s )$ 一致。极值分别为 $hat(beta)_Y = 32.5 thin$m 和 $hat(beta)_Z = 37.1 thin$m。使用zpop获得的图表：菜单7； 1/1 打开ZGOUBI.plt； 2/\[6,2\]（或\[6,4\]），Y 与 s（或 Z 与 s）； 7 绘图；选项 3/14 将 Y（或 Z）求平方并标准化为 $epsilon_(Y thin Z) / pi$], "figures/fig_8_47.png", width: 86%)

色散函数

#fig("8.46", [60 个粒子均匀分布在一个共同的周期不变量上（其值为 $epsilon_Y = 10^(- 4) pi$m 和 $epsilon_Z = 0$，左图，或相反的右图），已从单元的开始到结束进行了跟踪。这些周期不变量的定义是假设周期椭圆参数由先前的 TWISS 确定，如表 8.22 所示；图中给出了坐标均方根匹配得出的值，并且与 TWISS 数据一致。图中显示了起始和结束不变量的良好叠加（起始和结束均方根匹配椭圆参数显示出可以忽略不计的差异），这证实了周期椭圆参数的正确值，即左图：单元的起始（十字）和结束（点）处的水平相空间；右图：单元的起点（十字）和终点（点）处的垂直相空间], "figures/fig_8_48.png", width: 86%)

对色闭轨道上的非动量粒子进行射线追踪可提供周期性色散函数。为此，可以使用表 8.23 的输入数据文件，只需将 OBJET 更改为以下内容：

#codefig("figures/fig_8_49.png", width: 90%)

偏移$Delta p / p = plus.minus 10^(- 3)$的彩色粒子的位置和角度是由周期色散$eta_Y = 36.85$ m及其导数$eta'_Y approx 0$（表8.22）得出，即$Y_0 = eta_Y thin Delta p / p = plus.minus 3.685$厘米和$T_0 = eta_Y thin Delta p / p = 0$。

使用这个新 OBJET 运行表 8.23 模拟会在 FAISCEAU 处生成以下坐标，位于序列末尾（摘自 ZGOUBI.res 执行列表）：

#codefig("figures/fig_8_50.png", width: 90%)

局部坐标 Y、T（FAISCEAU 下，右侧）等于初始坐标 $Y_0$、$T_0$（OBJET 下，左侧），优于$5 thin mu$m、$0.5 thin mu$rad分别准确度（可以参考 ZGOUBI.fai 了解这些值的双精度），从而确认这些色品轨迹的周期性。 图 8.47 显示了通过两个偶极子的粒子轨迹。动量轨迹和非动量轨迹之间的差异如预期产生准常数 $eta_Y approx 36.8$ m，而 $eta'_Y approx 0$。

#fig("8.47", [动量粒子（其在偶极体中的径向位置为 $R_0 approx 20.7628$ m，对应于该图中的 Y=0）和两个粒子在 DIPOLE 范围（即 $A T = 55^compose$ 范围，表 8.20）内的径向偏移图$d p / p = plus.minus 10^(- 3)$。 DIPOLE 端的发散部分位于 5$""^compose$ 边缘场区域。使用zpop获得的图表：菜单7； 1/1 打开ZGOUBI.plt； 2/\[6,2\] 对于 Y 与距离； 7 绘制], "figures/fig_8_51.png", width: 86%)

轨道差

该方法可用于计算色散函数。这需要跟踪具有$plus.minus d p / p$动量偏移的粒子。 gnuplot 脚本可以计算并绘制轨道差，并标准化为 dp/p；结果是周期色散，如图 8.48 所示。

#fig("8.48", [沿 ZGS 晶胞的色散函数，通过轨道差获得。不连续性是伪影，它们位于光学序列 DIPOLE 和 DRIFT 之间的重叠区域（表 8.23）], "figures/fig_8_52.png", width: 86%)

(c) 关于模型的一些验证。

沿大偏移轨道的场可以在 DIPOLE 下使用选项 IL=2（或 20、或 200 等，每 10、或 100 等积分步骤打印输出）记录在 ZGOUBI.plt 中。

表 8.23 的模拟文件用于对 5 个粒子进行射线追踪，OBJET 改为如下：

#codefig("figures/fig_8_53.png", width: 90%)

除了动量粒子（列表中的第二个）之外，该 OBJET 在 $Delta p / p = plus.minus 1 %$ 色轨道上定义了两个粒子（列表中的第一个和第三个），这是几十厘米的偏移，按要求大，如 $Delta x approx 38 times d p / p$。 OBJET 还定义了 2 个粒子，分别以 $Z_0 = 5$ cm 和 $Z_0 = 20$ cm 发射到细胞中。

磁场作为偶极坐标系中方位角的函数，沿着穿过单元上游偶极的这些轨迹，如图 8.49 所示。由于楔角的原因，除了边缘场区域（图 8.49）外，前四个轨迹的场曲线基本上是重叠的。这符合预期。可以根据 ZGOUBI.plt 中的粒子坐标和现场数据进行详细检查，这超出了当前问题的范围。

沿第 5 个粒子轨迹的场具有超调（图 8.49），这是由于较大的垂直偏移（入口边缘场区域中的$Z approx 20$ cm）。它看起来很合理，但在该区域中场的高阶导数很大的情况下，它可能是一个伪影，这是由用于中平面场外推的截断泰勒级数方法产生的\[36，第 1.3.3 节\]。

#fig("8.49", [沿着上游偶极子的 5 个不同轨迹的磁场，包括四个大的水平和垂直偏移情况，以及入口边缘场区域的放大], "figures/fig_8_54.png", width: 86%)

(d) 贝塔振荡运动的正弦近似。

近似值

#eqblock($
y ( theta ) = A thin cos ( nu_Z theta + phi.alt )
$)

（考虑水平运动会得出类似的结论）。该表达式中各个参数的值确定如下：

– 用于比较的粒子射线追踪以初始偏移 $Z_0 ( theta = 0 ) = 5$ cm 启动（OBJET 中的第 4 个粒子，上方）。在发射点（长漂移的中间），束流椭圆是直立的（见下文），而相空间运动是顺时针的，因此

#eqblock($
upright(A) = 5 thin c m quad a n d quad phi.alt = pi / 2
$)

– 4 单元环的垂直贝塔振荡工作点为（表 8.22）

#eqblock($
upright(nu)_Z = 4 times 0.192869 = 0.77147
$)

– $theta = s / R$ 和 $R = integral.cont d s / 2 pi$ 以及（表 8.22）

#eqblock($
upright(2) pi R = c i r c u m f e r e n c e = 4 times 42.72614331 = 170.90457 thin m
$)

与正弦近似的一致性如图 8.50 所示。

#fig("8.50", [垂直贝塔振荡运动，绕 ZGS 环五圈，来自射线追踪（连续线）和正弦近似，叠加（虚线）], "figures/fig_8_55.png", width: 86%)

(e) 加速循环。辛性检查。

发射 11 个粒子，进行 65,000 次转弯跟踪，速度为

#eqblock($
Delta W = q hat(V) thin sin phi.alt_s = 400 times sin 150^0 = 200 upright(thin) k e V / t u r n
$)

($E : 0.05 arrow.r 13.05$ GeV)，全部均匀分布在相同的初始垂直不变量上

#eqn("8.60", $
Z^2 / beta_Z + beta_Z Z' ""^2 = epsilon_Z / pi
$)

与 $epsilon_Z / pi = 10^(- 4) upright(thin) m$，或者标准化后，$beta gamma epsilon_Z / pi = 0.33078 times 10^(- 4) upright(thin) m$。

仿真文件如表 8.24 所示。使用 CAVITE\[IOPT=3\]，它提供 RF 相位独立升压

#eqblock($
Delta W = q hat(V) sin phi.alt_s
$)

，因为这里不需要包括同步加速器运动，甚至更好，对自旋问题（f）的预期这确保了恒定的去极化共振交叉速度，因此排除了任何多次交叉的可能性（关于该效果可以参考\[40\]）。

#tabimg("8.24", [模拟输入数据文件：跟踪在同一垂直不变量上发射的 11 个粒子，水平不变量为零。 INCLUDE 添加 ZGS 单元四次，后者在表 8.20 中定义。 MCOBJET 已注释，用于后续旋转跟踪练习], "figures/tab_8_23.png", width: 90%)

电子感应加速器阻尼

图 8.51 显示了各个粒子在加速范围内的阻尼垂直运动，以及 11 个粒子在椭圆不变量上的初始和最终分布。加速周期结束时与匹配椭圆的偏离 13 GeV（式（8.60） 与 $epsilon_Z / pi = 2.2244 times 10^(- 7)$ m）是微乎其微的。

#fig("8.51", [左：阻尼垂直运动，从 50 MeV 到 13.05 GeV，65,001 圈。右图：11 个粒子（正方形）的初始坐标采用共同不变量 $epsilon_Z ( 0 ) = 10^(- 5) thin pi$m（在 50 MeV 时，$beta gamma = 0.33078$，因此为 $beta gamma epsilon_Z ( 0 ) = 0.33078 times 10^(- 5) thin pi$ m）； 65,000 圈（交叉）后的最终坐标似乎仍然（偏离可忽略不计）在值 $epsilon_Z ( f i n a l ) = 2.2244 times 10^(- 7) thin pi$ m 或 $beta gamma epsilon_Z ( f i n a l ) = 0.33076 times 10^(- 5) thin pi$ m（在 13 GeV，$beta gamma = 14.869842$）的常见不变量上，等于初始值], "figures/fig_8_56.png", width: 86%)

数值积分的非辛度

作为积分步长函数的非辛度如图 8.52 所示。初始运动被视为近轴，垂直运动被认为是因为它采用离中平面泰勒展开场\[36，偶极子部分\]，这是一项严格的测试，因为后者预计会进一步恶化洛伦兹方程积分方法（截断泰勒级数方法\[36，式（1.2.4）\]）固有的非辛性。

#fig("8.52", [归一化不变量的逐轮演化，$beta gamma epsilon_Z ( t u r n ) / beta gamma epsilon_Z ( 0 )$（初始$epsilon_Z ( 0 )$采用近轴），积分步长为 1、2 和 4 cm], "figures/fig_8_57.png", width: 86%)

波数的演变

Fortran 工具unesFromFai\_iterate 可用于将曲调计算为匝数或能量的函数，它从 ZGOUBI.fai 读取逐匝粒子数据，并在如此多的匝（例如几十个）上计算离散傅立叶变换，每隔这么多匝 \[41\]。典型结果如图 8.53 所示，曲调具有预期值：$nu_Y = 0.849$、$nu_Z = 0.771$。采用 200 keV/转的加速率（即$hat(V) = 400$ kV 和$phi.alt_s = 150^0$），以节省计算时间。请注意，逐向射线追踪允许确定沿加速周期的所有 $gamma$ 处的调谐值（因此例如发生共振的 $gamma$ 值，请参见 (f)）。无论如何，在这些模拟中，水平和垂直调谐在整个周期中基本上是恒定的：它是由楔角决定的，只要参考轨道不改变，楔角就不会充电。后者在这里成立，因为 SCALING\[NTIM=-1\] 导致磁场严格遵循 CAVITE 的动量增强。

#fig("8.53", [水平环调谐（左垂直轴），$nu_Y approx 0.8494$，和垂直环调谐（右垂直轴），$nu_Z approx 0.77147$，作为匝数的函数，超过 65,000 转（$E : 0.05 arrow.r 13$ GeV，速率为 200 keV/转）。该图显示积分步长为 1、2 和 4 cm 的结果，基本收敛], "figures/fig_8_58.png", width: 86%)

(f) 穿过孤立的固有去极化共振。

仿真使用表 8.24 的输入数据文件，并进行以下更改：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [在OBJET：第1行下，将参考刚度BORO更改为合适的值，在要跨越的共振上游几千转；第三行，请求单个粒子（“1 1 1”，代替“1 11 1”）；第6行，将不变式$epsilon_Z / pi$设置为所需的值，$epsilon_Y / pi$值无关紧要；],
    [•], [将 DIPOLE 下的场值更改为与新的 BORO 值一致，以保持预期的曲率半径$rho_0 = B O R O / B = 20.76$ m（表 8.2）；],
    [•], [在CAVITE下，提供所需的峰值电压$hat(V)$；],
    [•], [，设置匝数：谐振上游和下游几千匝。],
  )
]

在练习 8.1的问题(f)–(i)中进行类似的模拟。请参考这些 SATURNE 1 模拟的解答。

(g) 缺陷去极化共振的研究。

这里可以使用问题(f)的模拟数据文件，并进行必要的修改，并遵循(f)中的方法。

练习 8.1的问题(f)–(i)以及“强聚焦同步加速器”章节练习中提出了类似的模拟。请参考这些练习的解答。

(h) 旋转跟踪。束极化。

ZGS 中的自旋去极化共振位于

#eqblock($
G gamma_R = k P plus.minus nu_Z quad = 4 - nu_Z thin 4 + nu_Z thin 8 - nu_Z thin 8 + nu_Z thin 12 - nu_Z thin upright("etc") .
$)

，其中 P $=$ 4 为环的超周期性，$nu_Z = 0.77147$ 取自表 8.22 或图 8.53。在本仿真中，$G gamma_R$ 受$G gamma ( 17.4 thin G e V ) = 35.0 < 9 P - nu_Z$ 限制。预计$G gamma_R = 2 times 4 k plus.minus nu_Z = 8 - nu_Z thin 8 + nu_Z thin 16 - nu_Z$等处的共振会更强，每个超周期的细胞数量增加2倍\[32，第 3 节.II\]。

跟踪这些共振的模拟数据文件与问题 (e) 8.24 中的相同，除了表 MCOBJET（未注释）替换为 OBJET（待注释）。 MCOBJET 创建具有高斯横向和纵向密度的 200 个粒子束，在 50 MeV 时具有以下 rms 值：

#eqblock($
epsilon_Y / pi = 25 thin mu upright("m") thin quad epsilon_Z / pi = 10 thin mu upright("m") thin quad frac(d p, p) = 10^(- 4)
$)

可能接近 ZGS 偏振质子运行 \[33\]。 CAVITE 以 $q hat(V) sin ( phi.alt_s ) = 200$ keV/转（$hat(V) = 400 thin k V$、$phi.alt_s = 30^compose$）的速度，在 87,000 转内将该束能量从 50 MeV 加速到 17.4 GeV 左右。

图 8.54 显示了在 200 个跟踪的粒子中选取的一些粒子的样本 $S_Z$ 自旋分量。 图 8.55 显示了$⟨S_Z⟩$，束团的垂直偏振分量（表 8.16 中给出的 gnuplot 脚本）。

#fig("8.54", [20 个粒子的单个垂直自旋分量在 ZGS 中以 200 keV/转的速率从 50 MeV 加速到 17.4 GeV。使用zpop获得的图表：菜单7； 1/2 打开b\_ZGOUBI.fai； 2/\[20,23\] $S_Z$ 与能量； 7 绘制], "figures/fig_8_59.png", width: 86%)

#fig("8.55", [200 个粒子束的偏振矢量的平均垂直分量，从 50 MeV 加速到 17.4 GeV。垂直线具体化了去极化共振的位置$G gamma_R = 4 k plus.minus nu_Z$。共振在 $G gamma_R = 8 k plus.minus nu_Z$ 处最强（如标签所示）], "figures/fig_8_60.png", width: 86%)

#exer("8.3", [来自 GEC 70 MeV 同步加速器的可见光 SR])

表 8.25 中给出了模拟 GEC 偶极子中电子轨迹的输入数据文件。

临界能量为$omega_c / 2 pi = 3 gamma^3 c / ( 4 pi rho ) = 2.6635$ eV，临界波长为$lambda_c = 0.4655 thin mu$m，在可见光范围内。 GEC 玻璃真空室是透明的，这使得可以观察同步加速器光。

#tabimg("8.25", [模拟输入数据文件：计算偶极场中 70 MeV 电子的 29.2 cm 半径轨迹], "figures/tab_8_24.png", width: 90%)

辐射的均方根角孔径为$tilde.op #h(-0.17em) 1 / gamma = 7.247$ rad。通过使用 22 厘米长的磁铁，通过与圆弧相切的方向观察捕获的锥体延伸超过 $Delta phi.alt = 22_([ upright("cm") ]) / ( rho / gamma ) approx plus.minus 52$ 倍 SR 角孔径$1 / gamma$，远远超出电脉冲的峰值区域。因此，这种截断只涉及脉冲的准零尾部区域（图8.17），其傅里叶变换可以认为足够准确。

$( phi.alt thin psi ) = ( 0 thin 0.1 / gamma )$ 方向上的电场脉冲的两个分量及其光谱亮度如图 8.17 所示。正如预期的那样，$sigma$ 组件的峰值接近 $ℏ omega_c = 2.6635$ eV。

#block(width: 100%, above: 0.8em, below: 0.4em)[
  #set par(first-line-indent: 0pt, leading: 0.7em)
  #set text(size: 7.9pt, fill: luma(108))
  开放获取 本章根据知识共享署名 4.0 国际许可证 (http:\//creativecommons.org/licenses/by/4.0/) 的条款获得许可，该许可证允许以任何媒介或格式使用、共享、改编、分发和复制，只要您对原作者和来源给予适当的认可，提供知识共享许可证的链接并表明是否进行了更改。除非材料的出处另有说明，本章中的图像或其他第三方材料均包含在本章的知识共享许可中。如果材料未包含在本章的知识共享许可中，并且您的预期用途不受法律法规允许或超出了允许的用途，则您将需要直接获得版权所有者的许可。
]

#heading(level: 2, outlined: true, bookmarked: true)[参考文献]

#bibitem("1", [V.I. Veksler, A new method of accelerating relativistic particles. Comptes-Rendus de l’Académie des Sciences de l’URSS 43(8), 329–331 (1944)])

#bibitem("2", [E.M. McMillan, The synchrotron. Phys. Rev. 68, 143–144 (1945)ADShttps:\//doi.org/10.1103/PhysRev.68.143])

#bibitem("3", [F.K. Goward, D.E. Barnes, Experimental 8 MeV synchrotron for electron acceleration. Nature 158, 413 (1946)ADShttps:\//doi.org/10.1038/158413a0])

#bibitem("4", [H.C. Pollock, The discovery of synchrotron radiation. Am. J. Phys. (1983)])

#bibitem("5", [F.R. Elder et al., Radiation from electrons in a synchrotron. Phys. Rev. 71, 829–Published 1 June 1947])

#bibitem("6", [D.W. Kerst, The acceleration of electrons by magnetic induction. Phys. Rev. 60, 47–53 (1941)ADShttps:\//doi.org/10.1103/PhysRev.60.47])

#bibitem("7", [SATURNE 1 photos: credit CEA Saclay. Archives historiques du CEA. Copyright CEA/Service de documentation])

#bibitem("8", [A. Sessler, E. Wilson, Engines of Discovery. A Century of Particle Accelerators (World Scientific, 2007)])

#bibitem("9", [Fig. 8.3: Credit Reider Hahn, Fermilab])

#bibitem("10", [K. Endo et al., Compact proton and carbon ion synchrotrons for radiation therapy. MOPRI087, in Proceedings of EPAC 2002, Paris, France, pp. 2733–2735. https:\//accelconf.web.cern.ch/e02/PAPERS/MOPRI087.pdf])

#bibitem("11", [V.A. Vostrikov, et al., Novel approach to design of the compact proton synchrotron magnetic lattice. tupsa17, 26th Russian Particle Accelerator Conference RUPAC2018, Protvino, Russia (2018). https:\//accelconf.web.cern.ch/rupac2018/papers/tupsa17.pdf])

#bibitem("12", [K.R. Symon, MURA Days, in Proceedings of the 2003 Particle Accelerator Conference. https:\//accelconf.web.cern.ch/p03/PAPERS/WOPA003.PDF])

#bibitem("13", [T. Ohkawa, Two-beam fixed field alternating gradient accelerator. Rev. sci. Instrum. 29, 108–17, 1])

#bibitem("14", [Bernardini, C., AdA: the first electron-positron collider. Phys. Perspect. 6 (2004). 156–183 1422-6944/04/020156-28. https:\//link.springer.com/article/10.1007/s00016-003-0202-y])

#bibitem("15", [Image by Argonne National Laboratory, Comm (L.A, Martinez, ANL, Apr. 2023)])

#bibitem("16", [D. Cohen, Feasibility of accelerating polarized protons with the argonne ZGS. Rev. Sci. Instrum. 33, 161 (1962). https:\//doi.org/10.1063/1.1746524])

#bibitem("17", [L.G. Ratner, T.K. Khoe, Acceleration of polarized protons in the zero gradient synchrotron, in Procs. PAC 1973 Conference, Washington (1973). http:\//accelconf.web.cern.ch/p73/PDF/PAC1973\_0217.PDF])

#bibitem("18", [J. Bywatwr, T. Khoe et al., A pulsed quadrupole system for preventing depolarization. IEEE Trans. Nucl. Sci. 20(3) (1973)])

#bibitem("19", [Y. Cho et als., Effects of depolarizing resonances on a circulating beam of polarized protons during or storage in a synchrotron. IEEE Trans. Nucl. Sci. NS-24(3) (1977)])

#bibitem("20", [E.F. Parker, High energy polarized deuterons at the argonne national laboratory zero gradient synchrotron. IEEE Trans. Nucl. Sci. NS-26(3), 3200–3202 (1979)])

#bibitem("21", [D.E. Suddeth et als., Pole face winding equipment for eddy current correction at the zero gradient synchrotron, in Procs. PAC 1973 Conference, Washington (1973). http:\//accelconf.web.cern.ch/p73/PDF/PAC1973\_0397.PDF])

#bibitem("22", [A.V. Rauchas, A.J. Wright, Betatron tune profile control in the zero gradient synchrotron (ZGS) using the main magnet pole face windings, in Procs. PAC1977 Conference, IEEE Transactions on Nuclear Science, NS-24(3) (1977)])

#bibitem("23", [G. Floquet, Sur les équations différentielles linéaires à coefficients périodiques. Annales scientifiques de l’E.N.S. 2e série, tome 12, pp. 47–88 (1883). http:\//www.numdam.org/item?id=ASENS\_1883\_2\_12\_\_47\_0])

#bibitem("24", [G. Leleux, Accélérateurs Circulaires Lecture Notes (INSTN, CEA Saclay, 1978)])

#bibitem("25", [T. Risselada, Transition gamma jump schemes, in Proceedings of Jyv askyl a CERN Accelerator School, 7–18 Sept. 1992. Yellow Report CERN 94-01])

#bibitem("26", [A. Hofmann, The physics of synchrotron radiation. Cambridge monographs on particle physics, in Nuclear Physics and Cosmology (20) (Cambridge University Press, 2004)])

#bibitem("27", [F. Méot, A theory of low frequency far-field synchrotron radiation. Part. Accel. 62, 215–239 (1999)])

#bibitem("28", [F. Méot, L. Ponce, N. Ponthieu, Low frequency interference between short SR sources. PRST-AB 4, 062801 (2001)])

#bibitem("29", [F. Méot, Zgoubi Users’ Guide. https:\//www.osti.gov/biblio/1062013-zgoubi-users-guide. Sourceforge latest version. https:\//sourceforge.net/p/zgoubi/code/HEAD/tree/trunk/guide/Zgoubi.pdf])

#bibitem("30", [G. Leleux, Traversée des résonances de dépolarisation. Rapport Interne LNS/GT-91-15, SATURNE, Groupe Théorie, CEA Saclay (février, 1991)])

#bibitem("31", [F. Méot, Spin dynamics. In: Polarized beam dynamics and instrumentation in particle accelerators, in USPAS Summer 2021 Spin Class Lectures (Springer Nature, Open Acess, 2023). https:\//link.springer.com/book/10.1007/978-3-031-16715-7])

#bibitem("32", [S.Y. Lee, Spin Dynamics and Snakes in Synchrotrons (World Scientific, 1997)])

#bibitem("33", [T.K. Khoe et al., The high energy polarized beam at the ZGS, in Procs. IXth International Conference on High Energy Accelerators, Dubna, pp. 288–294 (1974). Figure 8.19: Copyrights under license CC-BY-3.0. https:\//creativecommons.org/licenses/by/3.0; no change to the material])

#bibitem("34", [M. Froissart, R. Stora, Dépolarisation d’un faisceau de protons polarisés dans un synchrotron. Nucl. lnst. Meth. 7, 297 (l960)])

#bibitem("35", [H. Bruck, P. Debraine, R. Levy-Mandel, J. Lutz, I. Podliasky, F. Prevot, J. Taieb, S.D. Winter, R. Maillet, Caractéristiques principales du Synchrotron à Protons de Saclay et résultats obtenus lors de la mise en route, rapport CEA no. 93, CEN-Saclay (1958)])

#bibitem("36", [F. Méot, Zgoubi Users’ Guide. https:\//www.osti.gov/biblio/1062013-zgoubi-users-guide Sourceforge latest version. https:\//sourceforge.net/p/zgoubi/code/HEAD/tree/trunk/guide/Zgoubi.pdf])

#bibitem("37", [M.H. Foss et al., The argonne ZGS magnet. IEEE 1965, 377–382 (1965)])

#bibitem("38", [L.A. Klaisner et al., IEEE 1965, 133–137 (1965)])

#bibitem("39", [A post-processing tool to transport betatron functions step-by-step, using raytracing data stored in zgoubi.plt. https:\//sourceforge.net/p/zgoubi/code/HEAD/tree/trunk/toolbox/betaFromPlt/])

#bibitem("40", [T. Aniel et al., Polarized particles at SATURNE. Journal de Physique, Colloque C2, supplément au n02, Tome 46, février, pp. C2–499 (1985). https:\//hal.archives-ouvertes.fr/jpa-00224582])

#bibitem("41", [The Fortran tunesFrmFai\_iterate.f, together with a README and an example of its use, can be found at https:\//sourceforge.net/p/zgoubi/code/HEAD/tree/trunk/toolbox/tunesFromFai/])

#bibitem("42", [https:\//stackoverflow.com/questions/42677017/plot-average-of-nth-rows-in-gnuplot])

#bibitem("43", [F. Méot, Spinor methods, in Polarized Beam Dynamics and Instrumentation in Particle Accelerators. USPAS Summer 2021 Spin Class Lectures (Springer Nature, Open Access, 2023). https:\//link.springer.com/book/10.1007/978-3-031-16715-7])

在 70 MeV 处，弯曲半径为 0.5 m，临界波长 $lambda_c = 4 pi rho / 3 gamma^3$ (第 5.2.3 节) 落在可见光范围内。

据说，在杜布纳同步相位加速器的真空室中骑自行车是可能的。

MURA 小组建立的第三个电子模型是一个 50 MeV 固定场交变梯度 (FFAG) 环，于 1961 年开始，在对撞机模式下使用两束反向旋转电子束运行 \[12, 13\]。

偏振质子束和氘核束已在静电柱 (第 2.1 节) 中加速，不久之后在回旋加速器中加速，此时偏振束源可用。

SATURNE 1 弱聚焦同步加速器的案例（图 8.1），参见。 练习 8.1，表 8.1

跃迁-$gamma$ 交叉 (第 8.2.2 节) 是强聚焦同步加速器加速过程中常见的纵向相空间束流操纵。它需要射频相位跳跃\[25\]。

请注意，实际上 ZGS 中的参考轨道在加速过程中向外移动\[37\]。
