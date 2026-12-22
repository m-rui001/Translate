#import "../template.typ": *

#heading(level: 1, outlined: true, bookmarked: true)[第 9 章　强聚焦同步加速器]

#abstract-box[
  #text(weight: "bold", fill: accent)[摘要]　本章介绍强聚焦交替梯度（AG）和分离功能同步加速器。它提供了模拟练习所依赖的理论材料。本章首先简要回顾历史背景，然后继续介绍束流光学、色品、加速度、共振和共振提取、同步加速器辐射 (SR) 的动力学效应、电磁 SR 脉冲和去极化共振。这诉诸了前面章节中介绍的基本带电粒子光学、加速度和磁场动力学。强聚焦AG同步加速器的模拟只需要ZGOUBI库中的两个光学元件：DIPOLE或MULTIPOL来模拟组合功能偶极子，以及DRIFT来模拟直线段。分离功能同步加速器中的主偶极子可以使用BEND。它还需要另外的四极透镜，使用 QUADRUPO 或 MULTIPOL 进行模拟。后者可以模拟更高阶的透镜，否则可以采用 SEXTUPOL、OCTUPOLE 等。加速使用 CAVITE。考虑同步辐射 (SR) 能量损失需要 SRLOSS。 Monte Carlo SR 监控可以使用 SRPRNT，它将数据记录在 ZGOUBI.res 中。 SRPRNT\[PRINT\] 另外将数据记录在 ZGOUBI.SRPRNT.Out 中。使用 zpop 计算同步辐射 (SR) 坡印廷和光谱亮度。颗粒监控需要前面章节中介绍的关键字，包括 FAISCEAU、FAISTORE、可能还有 PICKUPS 等。自旋运动计算和监测采用 SPNTRK、SPNPRT、FAISTORE。光学匹配和优化使用FIT\[2\]。使用 INCLUDE，主要是为了简化输入数据文件。 SYSTEM 主要用于借助 gnuplot 来结束一些特定图形的模拟。后者的数据是从代码执行期间填充的输出文件中读取的，例如 ZGOUBI.fai（由使用 FAISTORE 产生）、ZGOUBI.plt（由 IL$=$2 产生）或由 PRINT 命令产生的其他 ZGOUBI.\*.out 文件。 zpop 接口使用记录在 ZGOUBI.plt 中的逐步粒子数据来计算 SR 的电场脉冲以及随后的辐射谱角能量密度。
]

#heading(level: 2, outlined: true, bookmarked: true)[9.1　引言]

就像 1930 年代至 1940 年代的回旋加速器、电子感应加速器、微加速器、弱聚焦同步加速器（至今仍在使用）其概念和设计原理基本上没有改变一样，今天组合功能交替梯度 (AG) 偶极子的间隙轮廓、磁轭和电流线圈几何形状基本上仍然与 1950 年获得专利的一样（图 9.1）\[1\]。

#fig("9.1", [用于离子和电子聚焦系统的弯曲磁极轮廓 \[1\]。假设曲率中心向左，左侧（相应右侧）轮廓散焦（相应聚焦），中间轮廓的折射率为零], "figures/fig_9_0.jpg", width: 86%)

#fig("9.2", [顶部：AGS 组合功能主偶极子。双曲线轮廓极是可见的，部分被励磁线圈隐藏。底部：周长 809 m 的 AGS 同步加速器，由 240 个此类偶极子组成 \[2\]], "figures/fig_9_1.jpg", width: 86%)

1952 年，在有关宇宙加速器的研究背景下，布鲁克海文国家实验室 (BNL) 设计了强聚焦：“强聚焦力是由于同步加速器中磁导场的连续扇区中大的正负 n 值的交替而产生的。这种交替会聚和发散磁透镜的序列 \[...\] 导致振荡幅度显着减小”\[3\]。它导致了 20 世纪 50 年代末建造了第一批 30 GeV 范围内的两个高能 AG 质子同步加速器 (PS)：CERN PS 和 BNL 的 AGS（图 9.2）。 60 年后，两者仍然是运行中的两个最大对撞机 LHC 和 RHIC 各自注入链的主要部分。 BNL 的早期工作为同步加速器中的束流动力学分析提供了理论形式主义，至今仍在发挥作用 \[4\]。

#fig("9.3", [萨克雷的 SATURNE 2 强聚焦 3 GeV 同步加速器 \[5\]，是 1970 年代末 SATURNE 1 弱聚焦同步加速器的后继者（图 8.1）。它是第一个加速偏振离子束的强聚焦同步加速器], "figures/fig_9_2.jpg", width: 86%)

#fig("9.4", [1957 年 LBL 的四极磁铁，用于 184 英寸回旋加速器的束线。显然，这里的一个早期样本是 20 世纪 50 年代早期强聚焦概念的衍生品 \[6\]], "figures/fig_9_3.jpg", width: 86%)

分离功能聚焦，即由均匀场偶极子保证束流引导，而由四极子单独保证聚焦（图9.3），是后者（图9.4）发展而来的，是强折射率技术的衍生品\[7\]。

通过强聚焦大幅减小横向束流尺寸，可以引导和聚焦小孔径磁体，从最低能：例如 100 MeV 范围内的医用同步加速器，到最高能量：数百 GeV 至多 TeV 范围的粒子物理和核物理对撞机（图 9.5）。所有这些机器中的束流基本上都被限制在亚厘米或亚毫米级的横向空间内。同步加速器是一串偶极和多极磁体，直径几厘米（强子环）或几毫米（电子）的真空管穿过其中。环的尺寸基本上由其周长决定，与磁刚度成正比。这彻底改变了高能竞赛，从之前的几个 GeV 弱聚焦同步加速器及其巨大磁铁，到今天的 7 TeV、27 公里长的大型强子对撞机，以及进一步计划的 100 TeV、100 公里周长的对撞机 \[8\]。强聚焦促进了世界各地高能同步加速器光源的发展，电子存储环中产生的高亮度同步加速器辐射（SR）从紫外线到伽马射线，能量范围高达数GeV。

#fig("9.5", [在布鲁克海文国家实验室的 RHIC 隧道中 \[2\]。 255 GeV 偏振质子束和重离子对撞机的两个环平行运行超过 3.8 公里，并在 STAR 和 SPHENIX 两个实验处相交], "figures/fig_9_4.jpg", width: 86%)

#fig("9.6", [离子快速循环医疗同步加速器（iRCMS）\[9\]，一种用于治疗癌症肿瘤的离子束 RCS], "figures/fig_9_5.jpg", width: 86%)

AG聚焦至今仍在使用，例如在强子治疗应用（图9.6）、光源晶格\[10\]和其他高能对撞机设计\[11\]中，因为它具有紧凑的优点。另一方面，分离功能光学元件的灵活性使其更受欢迎：它允许在复杂的环设计中引入模块化功能，例如色散抑制部分、低β或插入装置部分、长直管等。通过引入纵向场梯度弯曲系统来最小化平衡束流发射率，低发射率、高亮度光源晶格的聚焦变得更加复杂\[12\]。

由于为了保持恒定轨道而需要场的斜坡，同步加速器加速器是脉冲的，在某些情况下还有存储环，特别是高能对撞机，以使束流达到最高存储能量。在离子加速器中，从注入到最高能量，加速和加速电压频率都是循环的。如果斜坡使用恒定电动势，则 (式（8.3）

#eqn("9.1", $
B ( t ) approx t / tau
$)

$dot(B) = d B / d t$ 不超过几特斯拉/秒，因此加速循环的重复率约为赫兹量级。相反，如果磁体绕组是谐振电路的一部分，则磁场会振荡，

#eqn("9.2", $
B ( t ) = B_0 + hat(B) / 2 ( 1 - cos omega t )
$)

，使得在半个电压重复周期（即$t : 0 arrow.r pi / omega$）的间隔内，磁场从注入阈值增加到最高刚性时的最大值$B ( t ) : B_0 arrow.r B_0 + hat(B)$。后者决定了可达到的最高能量：$hat(E) = p c / beta = q hat(B) rho c / beta$。谐振磁体循环的重复率可以达到几十赫兹，这种技术被称为快速循环同步加速器（RCS）。无论如何，在这两种情况下，B 都会施加其定律和其他参数，包括加速周期，特别是 RF 频率，将遵循 B(t)。

#fig("9.7", [康奈尔快循环同步加速器，CESR存储环5 GeV注入器\[13\]], "figures/fig_9_6.jpg", width: 86%)

RCS环的实例包括康奈尔12 GeV、60 Hz电子AG同步加速器\[14\]（图9.7），于1967年投入使用，具有7 GeV束流，当时的世界纪录，半个世纪后仍在运行，作为康奈尔5 GeV存储环（CESR/CHESS）的注入器\[15\]； Fermilab 8 GeV、60 Hz 助推器，为产生中微子束提供质子；日本 30 GeV 500 kW 质子束 J-PARC 设施。离子治疗应用中也考虑了快速循环（图 9.6）。

#fig("9.8", [RHIC 复合体（左）\[2\]，由 4 个强聚焦离子同步加速器级联组成：AGS 及其助推器，以及周长 3.8 公里的相交 RHIC 环，正在朝着 EIC 项目（右）\[16\] 方向发展，该项目将添加 2 个电子同步加速器：一个 18 GeV 存储环及其 RCS 注入器], "figures/fig_9_7.jpg", width: 86%)

总结这些预备知识，让我们提一下核（NP）和粒子（HEP）物理研究实验室等加速器设施中的巨头：到目前为止，强聚焦同步加速器恰好是构建它们的基石。欧洲核子研究组织大型强子对撞机综合体就是如此。这在图 9.8 中也很明显，它显示了 RHIC 重离子对撞机复合体及其计划的演变，即电子离​​子对撞机 \[17\]#footnote[束流偏振研究已在所有五个 EIC 同步加速器中使用 ZGOUBI。];。下一个对撞机可能是直线加速器，它是在 SLAC 的 SLC \[18\]，这是 TESLA \[19\]、NLC \[20\] 等项目的计划。 NP 和 HEP 的兴趣将决定研究工具：用于 μ 子对撞机 \[21\]、FCC-ee、-hh 和其他 -eh \[8\] 的更大同步加速器环，或用于 ILC \[22\] 或 ReLic $upright("e")^(+) upright("e")^(-)$ 对撞机 \[23\] 的高梯度直线加速器。或者新的加速方法和技术？

#heading(level: 2, outlined: true, bookmarked: true)[9.2　基本概念与公式]

交替梯度聚焦如图 9.9 所示。聚焦指数的数量级可以根据这些结构中遇到的场进行估计：假设偶极间隙中的最大 B$tilde.op$1 特斯拉，在四极$tilde.op$离轴 10 厘米的极尖处也是如此。后者的结果为$frac(Delta B, Delta x) tilde.op #h(-0.17em) 10$ T/m，前者的结果为米到数十米偶极子曲率半径。总而言之，从绝对值来看，

#eqn("9.3", $
n = - rho / B frac(partial B, partial x) tilde.op #h(-0.17em) 10_(upright([ m ]))^(0 tilde.op #h(-0.17em) 2) / 1_(upright([ T ])) times 10_(upright([ T / m ])) tilde.op #h(-0.17em) 10^(1 tilde.op #h(-0.17em) 3) quad gt.double 1
$)

远大于弱聚焦结构，其特点是$0 < n < 1$。

#fig("9.9", [水平聚焦镜头（视场指数$n gt.double 0$，红色实线轨迹）垂直散焦（$n lt.double 0$，蓝色虚线轨迹），反之亦然。这对两个平面施加交替梯度，以便序列全局聚焦], "figures/fig_9_8.jpg", width: 86%)

#heading(level: 3, outlined: true, bookmarked: true)[9.2.1　强聚焦光学元件]

#heading(level: 4, outlined: true, bookmarked: true)[组合功能 (AG) 光学元件]

这通常是 BNL AGS 和 CERN PS 光学元件，使用偶极子确保束流引导和聚焦（图 9.2）。后来引入了单独的四极和多极透镜，因为它们提供了用于调整光学功能和其他参数的旋钮。 AG 光学元件在现代设计中仍然是热门话题，如 iRCMS 中，其六个 $60^compose$ 弧由一系列五个聚焦和散焦组合功能偶极子组成 \[9\]，图 9.6。

#heading(level: 5, outlined: true, bookmarked: true)[场]

参考常导磁体技术，双曲极剖面（图 9.1）是方程的等势（恒定标量势 V 的线）

#eqblock($
V_(upright("pole")) = A thin x y
$)

位于磁场$arrow(B) = std.math.accent(g r a d, ⃗) thin V$ 的原点，处处垂直于等位线。具有中面几何对称性的组合函数偶极子是通过在 $plus.minus V_(upright("pole"))$ 处实现两个等势来定义的（图 9.10）。这会产生垂直场分量 $B_y = partial V / partial y = A x$，从而产生径向场指数

#eqblock($
n = - rho / B_y frac(partial B_y, partial x)|_(upright(y = 0)) = rho / B_y A
$)

A 是一个常数，通常高达 $tilde.op 10$ T/m，参见式（9.3）。极轮廓向内（朝向曲率中心，水平聚焦偶极子，垂直散焦）或向外（垂直聚焦偶极子，水平散焦）打开，图9.11。

#fig("9.10", [杆轮廓的对称物化，位于 $plus.minus V$。没有什么可以阻止在 $V_1$ 和 $- V_2$ 电势上实现极点，并且极点之间具有相同的结果场], "figures/fig_9_9.jpg", width: 86%)

#fig("9.11", [组合功能偶极子中的束流聚焦。曲率中心位于左侧。极剖面遵循等电位$V = A x y$。顶部：磁极轮廓向曲率中心$arrow.r$ 展开，偶极子水平会聚（垂直发散：电流 I 从页面出来，力 $arrow(F)$ 来自场 $arrow(B)$）。底部：极轮廓向曲率中心闭合$arrow.r$偶极子水平发散，垂直会聚], "figures/fig_9_10.jpg", width: 86%)

在弯曲 AG 偶极子中，恒定场线是圆弧；该场沿着中平面中的弧引导参考粒子。中平面场可以表示为以下形式

#eqn("9.4", $
B_y ( r thin theta ) = cal(G) ( r thin theta ) B_0 (1 + n frac(r - r_0, r_0) + n' (frac(r - r_0, r_0))^2 + n'' (frac(r - r_0, r_0))^3 + . . .)
$)

与 $r_0$ 参考（通常是轨道）半径。高阶指数，六极子$n'$，八极子$n'' thin dots.h$，可能是制造公差、磁饱和、磁轭随年变形等的残余效应，或者是设计中包含的，具有重要价值。

在直 AG 偶极子中，恒定场线是一条直线； AGS 主磁体就是一个例子（图 9.2）。另一个例子是费米实验室回收电弧永磁偶极子，它包括四极子和六极子组件\[24, 25\]。直组合函数偶极子中场的建模可以从式（9.5）的标量势导出。

#heading(level: 4, outlined: true, bookmarked: true)[分离功能光学元件]

分离功能点阵四极透镜保证了聚焦的本质，主弯折射率为零。但在较小的环中，弯曲磁体的几何聚焦可能很重要（第 8.2.1 节，图 8.6）。此外，还可以引入楔角并有助于水平和垂直聚焦/散焦（图 8.8）。

高阶多极透镜用于补偿不利影响：耦合、像差、空间电荷、阻抗等，以及束流操纵：控制耦合、谐振提取等。

n 阶多极场（$n = 1 thin thin 2 thin thin 3 thin thin upright(e t c .)$：偶极子、四极子、六极子等）通过 $arrow(B) = std.math.accent(g r a d, ⃗) V$ 从拉普拉斯势导出 \[26\]

#eqn("9.5", $
V_n = ( n ! )^2 {sum_(upright(q = 0))^oo ( - 1 )^q alpha_(upright("n,0"))^(( 2 q )) #h(-0.17em) ( s ) frac(( x^2 + y^2 )^q, 4^q q ! ( n + q ) !)} {sum_(m = 0)^n frac(x^(n - m) y^m, m ! ( n - m ) !) sin m pi / 2}
$)

其中 $alpha_(upright("n,0"))^(( 2 q )) ( s ) = d^(2 q) alpha_(upright("n,0")) ( s ) / d s^(2 q)$ 解释了电势的 s 相关性。多极和组合多极技术包括极分析、永磁体 \[24, 27\]、超导 $cos n theta$ 绕组（如 RHIC 和 LHC 对撞机及其变体）。

在硬边场模型中，$sum_(upright(q = 0))^oo$ 系列简化为$q = 0$ 项，具有以下结果 \[28, 29\]。

#heading(level: 5, outlined: true, bookmarked: true)[四极透镜]

等势（极剖面）是等边双曲线，由直立四极透镜中的方程 $G x y =$ 常数（下左图）和 $pi / 4$ 斜四极透镜中的 $G ( x^2 - y^2 ) =$ 常数（右图）组成。结果场写入

#codefig("figures/fig_9_11.jpg", width: 90%)

直立四极透镜用于聚焦，倾斜四极透镜用于补偿或引入横向耦合。聚焦强度

#eqn("9.6", $
K = 1 / L frac(integral G ( s ) thin d s, p / q)
$)

与动量相关。

#heading(level: 5, outlined: true, bookmarked: true)[六极]

等电位满足 $H ( 3 x^2 y - y^3 ) =$ 直立六极杆中的常数（左），$H ( x^3 - 3 x y^2 ) =$ $pi / 6$ 倾斜六极杆中的常数（右），以及结果场

#codefig("figures/fig_9_12.jpg", width: 90%)

直立六极子引入了垂直场分量$B_y prop x^2$，它们用于校正光学像差，修改波数的动量依赖性$nu_x thin nu_y$，以及共振提取等束流操纵。斜六极镜引入了径向场分量$B_x prop y^2$，它们用于校正光学像差。

#heading(level: 5, outlined: true, bookmarked: true)[八极]

等势极剖面满足 $O ( x^3 y - x y^3 ) =$ 直立八极杆中的常数（左），$O ( x^4 - 6 x^2 y^2 + y^4 ) =$ $pi / 8$ 倾斜八极杆中的常数（右），产生磁场

#codefig("figures/fig_9_13.jpg", width: 90%)

直立八极子用于引入垂直场分量$B_y prop x^3$；斜八极子引入了垂直场分量$B_y prop y^3$。八极杆用于校正像差，或修改波数的振幅依赖性。

#heading(level: 3, outlined: true, bookmarked: true)[9.2.2　横向运动]

循环加速器S周期晶格中粒子的横向运动，在设计动量$p_0$和曲率半径$rho_0$下，满足希尔方程#footnote[加速或减速添加速度项，电子感应加速器阻尼结果。这在“电子感应加速器阻尼”第 10.2.3 节 中得到了解决，其中还考虑了非恒定变化的轨道半径。];

#eqn("9.7", $
frac(d^2 x, d s^2) + K_x ( s ) x = 1 / rho_0 frac(Delta p, p_0) thin #h(2em) frac(d^2 y, d s^2) + K_y ( s ) y = 0
$)

，其中$K_x ( s )$，$K_y ( s )$具有晶格的周期性（$K_(x y) ( s + S ) = K_(x y) ( s )$），并且局部取决于光学元件的性质，如下所示。

案例

#eqn("9.8", $
- thin upright(d i p o l e :) & {K_x = frac(1 - n, rho_0^2)\
K_y = n / rho_0^2 #h(2em) (n = - rho_0 / B_0 frac(partial B_y, partial x))
$)

#eqblock($
- thin upright("a wedge at") thin s = s_w : & {K_(x\
y) = plus.minus frac(tan epsilon, rho_0) delta ( s - s_w ) quad (upright("with ") epsilon <\
> 0 upright("if ") upright("focusing")\
upright("defocusing"))
$)

#eqblock($
- thin upright(q u a d r u p o l e :) & K_(x\
y) = frac(plus.minus upright("G"), B rho) wide 1 / rho_0 = 0 quad (upright("gradient") G = upright(f i e l d thin a t thin p o l e thin t i p) / upright(r a d i u s thin a t thin p o l e thin t i p))
$)

#eqblock($
- upright(d r i f t s p a c e :) & K_x = K_y = 0 wide 1 / rho_0 = 0
$)

与电子感应加速器和弱聚焦技术相比，强聚焦具有独立聚焦（$G > 0$）和散焦（$G < 0$）梯度系列，可以单独调整水平和垂直聚焦强度以及波数。

动量 ($p = p_0$) 闭合轨道与光学元件的参考轴重合。动量粒子的贝塔振荡运动满足式（9.7）和$Delta p = 0$。解决后者（参见“贝塔振荡运动”部分）需要引入两个独立的解答$u_(1 2) ( s )$（式（8.12），其线性组合产生伪简谐运动（式（8.14））

#eqn("9.9", $
mat(delim: "|", u ( s ) = sqrt(beta_u ( s ) epsilon_u / pi) thin cos (integral frac(d s, beta_u ( s )) + phi_u); u' ( s ) = - sqrt(frac(epsilon_u / pi, beta_u ( s ))) thin sin (integral frac(d s, beta_u ( s )) + phi_u) + alpha ( s ) thin cos (integral frac(d s, beta_u ( s )) + phi_u))
$)

运动满足Courant-Snyder不变量，即（图9.12）

#eqn("9.10", $
gamma_u ( s ) u^2 + 2 alpha_u ( s ) u u' + beta_u ( s ) u' ""^2 = epsilon_u / pi
$)

即相空间椭圆的表面是运动常数。由于贝塔函数的强调制（图 9.13），其形状和方向（图 9.12）沿周期发生变化，远远超过以弱电子感应加速器调制为特征的弱聚焦晶格：$alpha_u ( s ) approx 0$ 和 $beta_u ( s ) approx$ 常数（图 8.9 和 8.10）。

#fig("9.12", [Courant-Snyder 不变量和沿不变量的逐圈简谐运动，在某些方位角 s 处观察到。椭圆的长宽比取决于观测方位角s，但其面积$epsilon_(upright("u"))$不变], "figures/fig_9_14.jpg", width: 86%)

#fig("9.13", [SATURNE 2 同步加速器（4 周期 FODO 晶胞晶格）周围的光学函数], "figures/fig_9_15.jpg", width: 86%)

束流包络由极值给出，

#eqn("9.11", $
hat(x)_(upright("env")) ( s ) = plus.minus sqrt(beta_x ( s ) epsilon_x / pi) thin #h(2em) hat(y)_(upright("env")) ( s ) = plus.minus sqrt(beta_y ( s ) epsilon_y / pi)
$)

#heading(level: 4, outlined: true, bookmarked: true)[相空间运动]

写出两个独立的解$u_(1 2) ( s )$（表格下的式（8.12）

#eqn("9.12", $
u_1 ( s ) = underbrace(F ( s ), upright(S - p e r i o d i c)) times underbrace(e^(i mu s / S), frac(2 pi upright("S"), mu) - upright("periodic")) quad upright("and") quad u_2 ( s ) = u_1^(*) ( s ) = F^(*) ( s ) thin e^(- i mu s / S)
$)

哪里

#eqn("9.13", $
F ( s ) = sqrt(beta_u ( s )) thin e^(i (integral_0^s frac(d s, beta_u ( s )) thin - mu s / S))
$)

介绍

#eqn("9.14", $
psi_u ( s ) = integral_0^s frac(d s, beta_u ( s )) thin - mu s / S
$)

这样$F ( s ) = sqrt(beta_u ( s )) thin e^(i psi_u ( s ))$。 式（9.9）因此采用以下形式

#eqn("9.15", $
mat(delim: "|", u ( s ) = overbrace(sqrt(beta_u ( s ) epsilon_u / pi), S - upright("periodic")) thin overbrace(cos #scale(x: 120%, y: 120%)[[] nu s / R + underbrace(psi_u ( s ), upright(S - p e r .)) + phi_u #scale(x: 120%, y: 120%)[]], frac(2 pi S, mu) - upright("periodic")); u' ( s ) = - sqrt(frac(epsilon_u / pi, beta_u ( s ))) thin sin #scale(x: 120%, y: 120%)[[] nu s / R + psi_u ( s ) + phi_u #scale(x: 120%, y: 120%)[]] + alpha ( s ) thin cos #scale(x: 120%, y: 120%)[[] nu s / R + psi_u ( s ) + phi_u #scale(x: 120%, y: 120%)[]])
$)

其中$nu = frac(N mu, 2 pi)$。因此，由于贝塔函数$beta_u ( s )$和相位$psi_u ( s )$是S周期的，因此在给定方位角s（即$u ( s ) thin u ( s + S ) thin u ( s + 2 S ) thin$...）处观察到的逐向运动是正弦曲线，其频率是$nu = N mu / 2 pi$。相空间中的连续粒子位置$( u ( s ) thin u' ( s ) )$位于Courant-Snyder不变量（式（9.10））上。工作点$( nu_x thin nu_y )$充分表征了晶格的一阶光学设置。

#heading(level: 5, outlined: true, bookmarked: true)[离动量运动]

非动量粒子的运动满足非齐次希尔水平微分式（9.7）。色闭轨道

#eqn("9.16", $
x_(upright("ch")) ( s ) = D_x ( s ) frac(delta p, p)
$)

是方程的特解，它的周期性就是细胞的周期性。

与色闭轨道平行的弱聚焦晶格相比（式（8.26），在强聚焦晶格中它们是扭曲的（图 9.13），它们的偏移取决于 (i) 色散元素（即偶极子）和 (ii) 聚焦沿晶胞的分布。

非动量粒子的水平运动是特定解 (式（9.16）) 和贝塔振荡运动的叠加，齐次希尔方程 (式（9.15），即

#eqn("9.17", $
x ( s ) = x_beta ( s ) + x_(upright("ch")) ( s ) = sqrt(beta_x ( s ) epsilon_x / pi) thin cos (integral frac(d s, beta_x) + phi_x) + D_x ( s ) frac(delta p, p_0)
$)

而垂直运动不变（式（9.15）取自$u ( s ) equiv y ( s )$）。

#heading(level: 5, outlined: true, bookmarked: true)[色品]

组合功能偶极子和四极子的聚焦强度是粒子刚性$B rho = p / q$（式（9.8））的递减函数。在环中，这会影响水平和垂直波数，量化为色品的影响，$xi_(upright("x,y"))$。到第一阶$delta p / p$，这样写

#eqn("9.18", $
delta nu_(upright("x,y")) = xi_(upright("x,y")) thin frac(delta p, p)
$)

线性晶格具有自然色品。在距离 $cal(L)$ 上，由下式给出

#eqn("9.19", $
xi_(upright("x,y")) = frac(- 1, 4 pi) integral_(cal(L)) beta_(upright("x,y")) ( s ) K_(upright("x,y")) ( s ) d s
$)

使用圆积分，如果是环则使用$integral.cont$。自然色品是一个负量：聚焦随着动量的增加而减少。

色品的一个结果是束流动量扩展$delta p / p$ 导致调谐扩展$delta nu_(upright("x,y")) = xi_(upright("x,y")) times delta p / p$，束流在调谐图中占据了扩展区域。特别是由于这个原因，通常要校正色品。这是通过将六极透镜放置在色散部分中来实现的，至少有两个系列：位于大$beta_x$的水平透镜系列（强度$H_x$）和位于大$beta_y$的垂直透镜系列（强度$H_y$）。

依赖的效果如下：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [贝塔振荡运动$x_beta ( s )$ 围绕偏心、色闭轨道$x_(upright("ch")) ( s )$ (式（9.16）；],
    [•], [引入六极杆导致局部梯度为$B_y prop ( x_(upright("ch")) + x_beta )^2 = x_(upright("ch"))^2 + 2 x_(upright("ch")) x_beta + x_beta^2$，即$frac(partial B_y, partial x)|_(x = x_(upright("ch"))) = 2 x_(upright("ch")) = 2 D_x frac(Delta p, p)$。这导致聚焦力与$delta p / p$成比例。六极子有助于色品（或其补偿）如下],
  )
]

#eqn("9.20", $
xi_(upright("x,y")) = frac(1, 4 pi) integral H_(upright("x,y")) ( s ) beta_(upright("x,y")) ( s ) D_x ( s ) d s
$)

#heading(level: 3, outlined: true, bookmarked: true)[9.2.3　共振]

考虑由位于环上某个方位角的频率为 $Omega$ 的发生器激励横向梁运动 \[29\]。激励$S times sin Omega t$对振荡运动u(t)的作用可以写成以下形式

#eqn("9.21", $
frac(d^2 u, d t^2) + omega^2 u = S sin Omega t
$)

为简单起见，假设简谐运动（如在弱聚焦晶格中）。取发电机振幅$S =$恒定，解（齐次微分方程的解与非齐次微分方程的特定解的叠加）写为

#eqn("9.22", $
u ( t ) = U cos ( omega t + phi_u ) + frac(S, omega^2 - Omega^2) sin Omega t
$)

若贝塔振荡运动与激励同步，即共振，$omega = Omega$，则式（9.21）的特解为

#codefig("figures/fig_9_16.jpg", width: 90%)

振荡运动的幅度随着时间的推移以$| S t / 2 Omega |$ 的速率快速增长。

假设振幅S为$T'$\-周期，角频率$omega' = 2 pi / T'$，取其傅里叶展开

#eqblock($
S ( t ) = sum_(p = 0)^oo a_p cos ( p omega' t + phi_p )
$)

运动方程这样写

#eqn("9.23", $
frac(d^2 u, d t^2) + omega^2 u = sum_(p = 0)^oo a_p cos ( p omega' t + phi_p ) thin sin Omega t =\
sum_(p = 0)^oo a_p / 2 #scale(x: 180%, y: 180%)[[] sin [ ( Omega - p omega' ) t + phi_p ] + sin [ ( Omega + p omega' ) t + phi_p ] #scale(x: 180%, y: 180%)[]]
$)

发电机频率$Omega = omega plus.minus p omega'$ 可能会发生共振，其强度取决于励磁谐波的幅度$a_p$。晶格中某个点的发生器会激发具有相等幅度的所有谐波$a_p$。在扩展激励源的情况下，低谐波才重要。

#heading(level: 4, outlined: true, bookmarked: true)[六极和八极共振]

六极子存在时的水平运动 ($B_y ( theta ) |_(upright(y = 0)) = S ( theta ) x^2$) 满足

#eqn("9.24", $
frac(d^2 x, d theta^2) + nu_x^2 x = S ( theta ) x^2
$)

假设运动有弱扰动，则$x ( theta ) approx hat(x) cos ( nu_x theta + phi_x )$，为无扰动运动的解。还假设 $S ( theta )$ $2 pi$\-周期性。将其傅立叶级数展开$S ( theta ) = sum_(p = 0)^oo a_p cos ( p theta + phi_p )$代入式（9.24），展开可得

#eqn("9.25", $
frac(d^2 x, d theta^2) + nu_x^2 x = hat(x)^2 / 2 [sum_(upright(p = 0))^oo a_p cos ( p theta + phi_p ) +\
1 / 2 sum_(upright(p = 0))^oo a_p [cos [ ( p - 2 nu_x ) theta + phi_p - 2 phi_x ] + cos [ ( p + 2 nu_x ) theta + phi_p + 2 phi_x ]]]
$)

因此，共振可能发生在贝塔振荡频率族$nu_x = plus.minus p$、$nu_x = plus.minus ( p - 2 nu_x )$和$nu_x = plus.minus ( p + 2 nu_x )$，即：

#eqblock($
[nu_x = upright("p")\
3 nu_x = upright("p")
$)

在环中只有一个六极子的情况下，所有谐波 p 都以相同的幅度$a_p$ 激发。

八极杆引入了场组件$B_y ( theta ) |_(upright(y = 0)) = O ( theta ) x^3$。类似的开发成果

#eqblock($
[nu_x = upright("p")\
2 nu_x = upright("p")\
4 nu_x = upright("p")
$)

一般而言，谐振发生在贝塔振荡频率满足

#eqblock($
m nu_x + n nu_y = upright("integer")
$)

在这种耦合状态下，有

#eqn("9.26", $
epsilon_x / m - epsilon_y / n = upright("constant") thin quad upright(" an invariant of the motion")
$)

由此得出，

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [如果 m 和 n 具有相反的符号，则共振会导致水平和垂直运动之间的能量交换：$frac(epsilon_x, | m |) + frac(epsilon_y, | n |) = upright("constant")$，$epsilon_x$ 的增加与$epsilon_y$ 的减少相关，反之亦然。例如，存在线性耦合时，$nu_x - nu_y = upright("integer")$、$epsilon_x + epsilon_y = upright("constant")$。无论如何，运动幅度的增加都可能导致粒子损失，这是回旋加速器中的一个问题，其中沃金肖共振$nu_x = 2 nu_y$由于$epsilon_y$的增加而导致垂直束流损失；],
    [•], [如果 m 和 n 具有相同的符号，则共振容易引起运动不稳定：$epsilon_x / m - epsilon_y / n = upright("constant")$、$epsilon_x$ 和 $epsilon_y$ 都可能无限增加。],
  )
]

#heading(level: 4, outlined: true, bookmarked: true)[共振提取]

共振提取基于非线性力对动力系统的影响。线性状态在线性力的作用下满足式（9.7）。如果 x(s) 是稳定解，则 $lambda x ( s )$ 也是稳定解（$lambda$ 比例常数）。引入非线性力可以修改运动方程，例如

$diamond.stroked.small$ $frac(d^2 x, d s^2) + K_x ( s ) x = S ( s ) x^2$：六极微扰，

$diamond.stroked.small$ $frac(d^2 x, d s^2) + K_x ( s ) x = O ( s ) x^3$：八极微扰，

如果 x(s) 是稳定解，则$lambda x ( s )$ 可能不再是这样。如果 x(s) 足够小，则在线性和非线性力的作用下，运动是准线性且稳定的。然而，增加运动幅度有时会导致运动不稳定。在 $( x thin x' )$ 相空间中，稳定区域由分界线界定。在后者之外，运动本质上是不稳定的，或者容易达到超出加速器横向可接受范围的幅度（图 9.14）。

#fig("9.14", [接近第三个整数共振的水平运动。在三角形分界线内运动是稳定的。在三角形之外，运动达到很大的幅度。静电隔膜提取运动过程中跳至隔膜右侧（进入提取通道）的颗粒], "figures/fig_9_17.jpg", width: 86%)

#heading(level: 3, outlined: true, bookmarked: true)[9.2.4　加速与同步运动]

纵向相空间中的粒子运动$upright(( p h a s e thin m o m e n t u m ))$ 及其稳定性由晶格和加速度参数决定，如第 8.2.2 节 中所述。它们包括

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [射频$f_(upright("rf")) = h f_(upright("rev"))$，],
    [•], [电压$V ( t ) = hat(V) integral sin omega_(upright("rf")) d t$，],
    [•], [同步相位$phi.alt_s$（与RF振荡同步的粒子相位），每转增加$2 pi h$，],
    [•], [过渡$gamma_(upright("tr")) = 1 / sqrt(alpha)$（图8.15）。],
  )
]

在弱调制贝塔函数的情况下（弱聚焦晶格；某种程度上是 AG 晶格），$alpha approx 1 / nu_x^2$ 使得

#eqblock($
gamma_(upright("tr")) approx nu_x
$)

这是 SATURNE 1 的情况：弱聚焦晶格（参见 第 8 章 和那里的模拟练习）在过渡上方运行为 $gamma_(upright("tr")) = nu_x approx 0.6$。在 BNL 的 AGS 中，工作点是$nu_x approx 8.7$，而$gamma_(upright("tr")) = 8.4 approx nu_x$；当质子束从$gamma approx 3$加速到$gamma approx 25$时，会发生跃迁。相反，SATURNE 2强聚焦晶格在负$alpha$操作，$eta = 1 / gamma^2 - alpha$不取消，$gamma_(upright("tr"))$纯虚数。

腔体每转的能量增益为

#eqblock($
Delta W = 2 pi R thin q rho dot(B) = q hat(V) sin phi.alt_s
$)

$Delta W$ 由场定律强加，以确保同步粒子动量始终满足

#eqblock($
p_s ( t ) = q B ( t ) rho
$)

#fig("9.15", [在存在射频的情况下，粒子在同步相位附近振荡。在此示意图中，上方过渡], "figures/fig_9_18.jpg", width: 86%)

#heading(level: 4, outlined: true, bookmarked: true)[相位稳定性]

具有相位和动量偏移的粒子 $( Delta phi.alt thin Delta p / p ) = ( phi.alt - phi.alt_s thin ( p - p_s ) / p_s )$ 在$( phi.alt_s thin p_s )$ 同步粒子附近经历周期性纵向振荡（图 9.15）。纵向运动满足微分方程

#eqn("9.27", $
frac(d Delta phi.alt, d t) = h eta omega_s frac(Delta p, p) thin #h(2em) frac(d ( Delta p / p ), d t) = frac(e hat(V) omega_s, 2 pi beta_s^2 E_s) [ sin phi.alt - sin phi.alt_s ]
$)

如果峰值幅度很小，则微分 式（9.27） 产量

#eqn("9.28", $
frac(d^2 Delta phi.alt, d t^2) + Omega_s^2 Delta phi.alt = 0
$)

运动为正弦波，具有同步加速器角频率

#eqn("9.29", $
Omega_s = c / R sqrt(frac(eta h q hat(V) cos phi.alt_s , 2 pi E_s))
$)

同步加速器调谐，每转同步振荡的数量，写道

#eqn("9.30", $
nu_s = Omega_s / omega_(upright("rev")) = 1 / beta_s sqrt(frac(eta h q hat(V) cos phi.alt_s , 2 pi E_s))
$)

同步振荡较慢，通常为 $nu_s tilde.op nu_(upright("x, y")) / 10^(2 tilde.op 3)$。运动稳定性需要$Omega_s^2 > 0$，或

#eqblock($
eta cos phi.alt_s > 0
$)

$( phi.alt thin dot(phi.alt) / Omega_s )$ 相空间中的纵向运动在圆上。小振幅振荡的相位和能量或动量范围满足

#eqn("9.31", $
std.math.accent(Delta phi.alt, ̂) = frac(h eta E_s, p_s R Omega_s) std.math.accent(Delta E, ̂) / E_s = frac(h eta E_s, p_s R Omega_s) beta_s^2 std.math.accent(Delta p, ̂) / p
$)

束长度为

#eqn("9.32", $
L_(upright("bunch")) = R / h std.math.accent(Delta phi.alt, ̂)
$)

#heading(level: 5, outlined: true, bookmarked: true)[分离体]

如果峰值振幅很大，则振荡是非线性的，并且假设加速缓慢

#eqn("9.33", $
frac(d^2 Delta phi.alt, d t^2) + Omega_s^2 frac(sin phi.alt - sin phi.alt_s, cos phi.alt_s) = 0
$)

该方程的第一个积分是分界线方程（图 9.16）

#eqn("9.34", $
dot(phi.alt)^2 / 2 - Omega_s^2 frac(cos phi.alt + phi.alt sin phi.alt_s, cos phi.alt_s) = - Omega_s^2 frac(cos ( pi - phi.alt_s ) + ( pi - phi.alt_s ) sin phi.alt_s, cos phi.alt_s)
$)

定义了$dot(phi.alt)$改变符号的两个位置，即$dot(phi.alt) = 0$，即

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(i)], [ $phi.alt_1 = pi - phi.alt_s$, ],
    [(ii)], [$phi.alt_2$使得$cos phi.alt_2 + phi.alt_2 sin phi.alt_s = cos ( pi - phi.alt_s ) + ( pi - phi.alt_s ) sin phi.alt_s$。],
  )
]

运动是稳定的、振荡的，在“桶”域$phi.alt i n [ phi.alt_1 thin phi.alt_2 ]$ 范围内，并且在范围之外无界。铲斗高度为$phi.alt = phi.alt_s$，即从式（9.34）获得

#eqn("9.35", $
dot(phi.alt)_(upright("max")) / Omega_s = sqrt(2 [2 - ( pi - 2 phi.alt_s ) tan phi.alt_s])
$)

用动量来表达，

#eqn("9.36", $
plus.minus std.math.accent(Delta p, ̂) / p = plus.minus 1 / beta_s sqrt(frac(q hat(V), pi h eta E_s) [2 cos phi.alt_s - ( pi - 2 phi.alt_s ) sin phi.alt_s])
$)

其对$phi.alt_s$ 的依赖性如图 9.17 所示。固定铲斗模式，即$sin phi.alt_s = 0$，接受度最高。后者在加速铲斗模式下减小为$phi.alt_s arrow.r pi / 2$（图9.16）。

#fig("9.16", [$( phi.alt thin d p / p )$ 相空间中的纵向运动分界线，以及一些稳定的无界运动。 SATURNE 2 的情况，注入能量为 50 MeV。从左到右依次为：$phi.alt_s = 0$（固定铲斗）、$phi.alt_s = 15 thin 30 thin$、$60^compose$。小运动以$phi.alt_s$为中心，其同步加速器调谐满足式（9.30）。动量接受度（分界线高度）满足式（9.36），分别为$plus.minus std.math.accent(Delta p, ̂) / p approx 0.00496 thin 0.00392 thin 0.00290$和0.00107], "figures/fig_9_19.jpg", width: 86%)

#fig("9.17", [铲斗动量范围$#scale(x: 120%, y: 120%)[(]$标准化为$1 / beta_s sqrt(frac(q hat(V), pi h eta E_s)) #scale(x: 120%, y: 120%)[)]$对同步相位$phi.alt_s$的依赖性。其值在 $sqrt(2) arrow.r 0$ 中为 $sin phi.alt_s : thin 0 arrow.r 1$], "figures/fig_9_20.jpg", width: 86%)

#heading(level: 5, outlined: true, bookmarked: true)[同步振荡的绝热阻尼]

运动方程式（9.33），假设缓慢的加速度$d T_(upright("rev")) / d t lt.double 1$，使得$p_s ( t )$，$eta$，可能为$hat(V)$，因此$Omega_s$ 在同步振荡期间变化缓慢，因此可以认为是恒定的。加速过程中的极端相位和动量偏移满足

#eqn("9.37", $
std.math.accent(Delta phi.alt, ̂) prop (frac(eta, R^2 gamma hat(V) cos phi.alt_s))^(1 / 4)\
std.math.accent(Delta p, ̂) / p prop 1 / beta_s (frac(hat(V) cos phi.alt_s, eta gamma^3 R^2))^(1 / 4)
$)

在固定轨道（半径R恒定）上加速的情况下，

#eqn("9.38", $
std.math.accent(Delta phi.alt, ̂) times std.math.accent(Delta p, ̂) = upright("constant")
$)

#heading(level: 5, outlined: true, bookmarked: true)[贝塔振荡的绝热阻尼]

该机制在第 8.2.2 节（图8.14）中描述，运动方程在第 10.2.3 节中解决。在动量绝热变化$p = beta gamma m_0 c$（与贝塔振荡运动振荡频率相比变化缓慢）的情况下，横向运动阻尼满足

#eqn("9.39", $
p epsilon_u = upright("constant") thin quad upright("or ") beta gamma epsilon_u = upright("constant")
$)

坐标阻尼满足（式（10.22）轨道半径$R =$常数）

#eqn("9.40", $
x thin y prop 1 / sqrt(p) thin #h(2em) x' thin y' prop 1 / sqrt(p) .
$)

#heading(level: 3, outlined: true, bookmarked: true)[9.2.5　同步辐射与动力学效应]

SR 的发射增长在高 $gamma$ 环、迄今为止的电子环、未来可能的 μ 子对撞机 \[30\] 和其他 FCC 轻子和强子对撞机 \[8\] 中都很重要。

SR 的随机性质及其导致的能量损失，已在第 5 章 中介绍。这里进一步讨论了同步加速器环中的动力学效应 \[31, 32\]。

#heading(level: 4, outlined: true, bookmarked: true)[运动不变量]

在没有同步辐射扰动的情况下，粒子运动满足 Courant-Snyder (式（9.41）) 和纵向 (式（9.42）) 相空间不变量

#eqn("9.41", $
epsilon_u = gamma_u ( s ) u^2 + 2 alpha_u ( s ) u u' + beta_u ( s ) u' ""^2 ( u = x o r y )
$)

#eqn("9.42", $
epsilon_l = frac(alpha E_s, 2 thin Omega_s) (std.math.accent(delta E, ̂) / E_s)^2
$)

在随机SR的影响下，个体不变量一般无法确定，而是考虑粒子集合的平均值（下文中注明$overline(( * ))$），它们根据以下公式演化

#eqn("9.43", $
frac(d overline(epsilon)_u, d t) = - overline(epsilon)_u / tau_u + C_u
$)

走向固定解

#eqn("9.44", $
epsilon_(u thin e q) = C_u thin tau_u
$)

其中$C_u$ 是固定能量（存储环）下的常数，具有特征时间

#eqn("9.45", $
tau_u = frac(T_(r e v) thin E_s, U_s thin J_u)
$)

$J_(n = x thin y thin l)$ 为分区数（晶格属性），分别为水平、垂直、纵向、

#eqn("9.46", $
J_x = 1 - cal(D) thin quad J_y = 1 thin quad J_l = 2 + cal(D)
$)

哪里

#eqblock($
cal(D) = overline(D_x ( 1 - 2 n ) / rho^3) / overline(1 / rho^2)
$)

在此表达式中，$overline(( * )) = frac(1, 2 pi R) integral_(upright("dipoles")) ( * ) d s$，n 为场索引——组合函数偶极子的情况，$D_x$ 为色散函数，分区数满足 Robinson 定理

#eqn("9.47", $
J_x + J_y + J_l = 4
$)

在等磁晶格假设中，用于计算能量损失和平衡量的常用表达式如表 9.1 所示。

#tabcap("9.1")[在等磁晶格假设中，每匝能量损失的常用表达式，$U_s$（E-loss），用于阻尼时间和平衡发射率。第 2 行给出了它们与 $gamma$ 的标度比例]
#block(width: 100%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
  #set text(size: 8.2pt)
  #table(
    columns: (5fr, 4fr, 4fr, 4fr, 4fr, 4fr, 4fr, 4fr, 4fr,),
    align: left + top,
    inset: 3pt,
    stroke: none,
    table.hline(stroke: 0.7pt),
    [], [E-损耗], [ $epsilon_(l thin e q)$ ], [ $sigma_l$ ], [ $tau_l$ ], [ $epsilon_(x thin e q)^(upright("a"))$ ], [ $tau_x$ ], [ $epsilon_(y thin e q)$ ], [ $tau_y$ ],
    [标度比例：], [ $gamma^(bold("4"))$ ], [ $gamma^(upright(bold(3 / 2)))$ ], [ $bold("1") / gamma^(upright(bold(1 / 2)))$ ], [ $bold("1") / gamma^(bold("3"))$ ], [ $gamma^(bold("2"))$ ], [ $bold("1") / gamma^(bold("3"))$ ], [], [ $bold("1") / gamma^(bold("3"))$ ],
    [], [ $cal(C)_gamma E_s^4 / rho$ ], [ $frac(alpha E_s, Omega_s) frac(cal(C)_q gamma^2, J_l thin rho)$ ], [ $frac(alpha c, Omega_s) sigma_(frac(Delta E, E))$ ], [ $frac(T_(r e v) E_s, U_s J_l)$ ], [ $frac(cal(C)_q gamma^2, J_x rho) #h(-0.17em) overline(cal(H))$ ], [ $frac(T_(r e v) E_s, U_s J_x)$ ], [ $lt.double #h(-0.17em) epsilon_x$ ], [ $frac(T_(r e v) E_s, U_s J_y)$ ],
    table.hline(stroke: 0.7pt),
  )
]

垂直发射率由耦合产生，总是存在于环中，例如由于中位平面对称性的损失，或边缘场，或故意激发以控制垂直发射率，如光源中的垂直发射率。给定耦合因子$kappa$——通常为$< 0.1$，垂直和水平发射率满足

#eqn("9.48", $
epsilon.alt_y = kappa epsilon.alt_x thin #h(2em) epsilon.alt_x + epsilon.alt_y = epsilon.alt_0
$)

其中$epsilon.alt_0$ 是没有耦合时的平衡水平发射率（表 9.1）。

上述基本考虑适用于无缺陷的平面环。事情可能（像往常一样）更加复杂，例如在存在垂直分散的情况下。

#heading(level: 5, outlined: true, bookmarked: true)[场标度]

粒子刚度降低会导致场强增加（偶极子中的$1 / rho$，四极子中的$G / B rho$ 等）。对于束线（可能包括高能 ERL \[11\]），可以通过将磁场标度到理论平均能量损失（式（5.12），即

#eqn("9.49", $
Delta E_(s c a l i n g) = sum_(b e n d s) 2 / 3 r_0 e c gamma^3 B Delta theta
$)

在存储环中，SR 损失的能量由 RF 系统恢复，弯曲和透镜在恒定场下运行。在脉冲状态下，例如在增压喷射器中，弯曲和透镜在加速过程中以恒定强度操作。

#heading(level: 3, outlined: true, bookmarked: true)[9.2.6　可见同步辐射与干涉]

可见光 SR 首次在 GEC 70 MeV 处被观测到。因此，弱聚焦同步加速器章节第 8.2.3 节中对此进行了介绍。该能量峰值处的 SR 光谱在可见光区域有其临界频率。本章将进一步讨论使用可见光 SR 进行电子和高能质子环束诊断的问题 \[31, 33\]。

在 CERN SPS 中发现了使用来自质子束的可见 SR 的示例，其中使用 270 GeV 的边缘辐射进行束流成像 \[34\]。在 SPS 的该能量下，临界频率（峰值亮度）位于红外区域。在 $upright("p") - overline(upright("p"))$ 对撞机时代（1980 年代），波荡器辐射更强烈，使用低至 200 GeV \[35\]。另一个例子是大型强子对撞机同步加速器光剖面监视器，这是注入能量 450 GeV 的主要束流监测工具 \[36, 37，附录 C\]。

在前 LEP 中发现了使用来自高能电子束的可见光 SR 的示例，它是在专用的 4 偶极微型扭摆器中产生的。高能电子环的临界频率远高于可见光范围。在这种情况下，可见SR可以根据低频SR来处理\[38\]，这种方法可以扩展到SR干扰的分析处理\[37\]。这里回顾了基础理论材料。在练习中使用它来交叉检查射线追踪的坡印廷计算（使用式（8.36））。

#fig("9.18", [左：坡印廷矢量的$E_sigma ( tau )$和$E_pi ( t )$电脉冲分量的典型形状，由2.5 GeV电子在$rho = 53.6$米圆形轨迹上$l = 20$厘米长偶极子发射，如在实验室观察到。 $E_(sigma thin thin pi) ( tau )$是通过磁铁对电子运动进行逐步积分而获得的，这提供了计算式（8.36）的成分，考虑了延迟时间$t = tau - r ( t ) / c$（式（8.37）。右：辐射的$sigma$组件的光谱亮度允许舒适可见光范围内的束流诊断条件 ($ℏ omega tilde.op 0.5$ eV)], "figures/fig_9_21.jpg", width: 86%)

#fig("9.19", [干扰频谱，LEP 4-偶极微型扭摆器的情况\[39\]。与单偶极子情况相比（图 9.18），$sigma$ 分量的光谱亮度在光谱的低能端抵消], "figures/fig_9_22.jpg", width: 86%)

#heading(level: 4, outlined: true, bookmarked: true)[低频SR]

LEP 微型摆动偶极子的典型电场脉冲以及实验室观察到的光谱亮度如图 9.18 所示。 LEP 4 偶极子微型扭摆器受到 4 个相干光源的可见光干扰，效果如图 9.19 所示。

LEP 迷你摆动偶极子的双峰，无论是同号偶极子还是异号偶极子，都是练习 9.6 中数值模拟的对象。另一方面，它在\[37, 第 3.1 节\]中得到了理论上的处理。后者为电子运动逐步积分的数值结果的交叉检查提供了所有必要的材料。

#heading(level: 3, outlined: true, bookmarked: true)[9.2.7　极化与共振]

在弱聚焦光学晶格中，粒子在垂直贝塔振荡运动过程中所经历的径向场分量很小，这导致弱的去偏振共振（第 8.2.4 节）。相反，强聚焦光学元件的组合功能偶极子和/或聚焦透镜中的强聚焦场梯度导致强径向场分量并因此导致强去偏振共振。

循环加速器磁性组件中的自旋进动和共振自旋运动已在第 3.2.5 节和4.2.5中介绍。发生去极化共振的一般条件已在第 8.2.4 节中介绍。在强聚焦同步加速器中，它们本质上是由聚焦磁体中的径向场分量产生的，并且它们的强度由晶格光学决定，如下所示。

#heading(level: 4, outlined: true, bookmarked: true)[不完美共振的强度]

不完美或整数去极化共振由非消失垂直闭合轨道 $y_(upright("co")) ( theta )$ 驱动，导致自旋在聚焦磁体中经历周期性径向场、组合功能晶格中的偶极子和分离功能晶格中的四极子，即

#eqn("9.50", $
B_x ( theta ) = G thin y ( theta ) = K ( theta ) times B_0 rho_0 times y_(upright("co")) ( theta )
$)

以及$theta$ 轨道角和$B_0 rho_0$ 晶格刚度。如果自旋在一圈内经历整数次进动，就会发生共振：然后它会经历一圈周期扭矩，这会导致它远离稳定的$arrow(n)_0$方向，因为沿着闭合轨道的场扰动会相干地累加。因此，共振发生在整数值处

#eqblock($
G gamma_n = n
$)

这些微扰场的傅里叶展开产生$G gamma_n$ 谐波的强度 \[40, 第 2.3.5.1 节\]

#eqblock($
epsilon.alt_n^(upright("imp")) = ( 1 + G gamma ) frac(R, 2 pi) thin integral.cont K ( theta ) thin thin y_(upright("co")) ( theta ) thin e^(- j G gamma ( theta - alpha )) thin e^(j n theta) thin d theta
$)

在薄透镜近似中，在 $G gamma - n arrow.r 0$ 的谐振附近，这简化为四极场上的级数，

#eqn("9.51", $
epsilon.alt_n^(upright("imp")) = frac(1 + G gamma_n, 2 pi) thin sum_(upright("Qpoles")) [cos G gamma_n thin alpha_i + sin G gamma_n thin alpha_i] ( K L )_i thin thin y_(upright("co")) ( theta_i )
$)

和 $theta_i$ 四极位置，$( K L )_i$ 综合强度（在 AG 晶格中根据需要切片偶极子以使该级数收敛）和 $alpha_i$ 累积轨道偏差。

贝塔振荡工作点 ($n = G gamma_n approx nu_y$) 附近的轨道谐波会激发强烈的共振。如果电子感应加速器调整 $nu_y approx upright("integer") times m times P$ \[41, 第 3 章\-I\]，则在具有 m 细胞超周期的 P 超周期环中，不完美共振强度会进一步放大。

#heading(level: 5, outlined: true, bookmarked: true)[内在共振的强度]

固有去极化共振由贝塔振荡运动驱动，导致自旋在四极中经历强径向场分量，即

#eqn("9.52", $
B_x ( theta ) = G thin y ( theta ) = K ( theta ) times B_0 rho_0 times y_beta ( theta )
$)

共振对自旋的影响取决于电子感应加速器的振幅和相位，其对束流偏振的影响取决于束流发射度。相比之下，偶极子末端的纵向场通常较弱并被忽略。固有共振的位置取决于电子感应加速器的调谐，它以 M 周期结构给出：

#eqblock($
G gamma_n = n M plus.minus nu_y
$)

微扰场的傅里叶展开产生了两个强度族 \[40, 第 2.3.5.2 节\]

#eqblock($
epsilon.alt_n^(upright("intr"))^plus.minus = frac(lambda_x rho_0, 4 pi) integral_0^(2 pi) K ( theta ) thin sqrt(beta_y ( theta ) epsilon_y / pi) e^(plus.minus j (integral_0^(s ( theta )) frac(d s, beta_y) - nu_y theta)) thin e^(- j G gamma ( theta - alpha ( theta ) )) thin e^(j n theta) d theta
$)

在薄透镜近似中，在 $G gamma plus.minus nu_y - n arrow.r 0$ 的谐振附近，这简化为四极场上的级数，

#eqn("9.53", $
mat(delim: "{", cal(R) e ( epsilon.alt_n^(upright("intr"))^plus.minus ) +; j thin cal(I) #h(-0.17em) m ( epsilon.alt_n^(upright("intr"))^plus.minus )) = frac(1 + G gamma_n, 4 pi) thin sum_(upright("Qpoles")) mat(delim: "{", cos ( G gamma_n alpha_i plus.minus phi_i ) +; j thin sin ( G gamma_n alpha_i plus.minus phi_i )) ( K L )_i thin sqrt(beta_(y thin i) epsilon_y / pi)
$)

#heading(level: 5, outlined: true, bookmarked: true)[自旋扩散]

自旋扩散源于磁场中光子的随机发射 (第 5.2.3 节)。由于光子的发射，粒子的能量偏移$Delta E$发生变化$delta$，导致局部自旋进动方向发生变化$partial arrow(n) / partial delta$。在色散截面中，在存在垂直色散的情况下，它还会导致水平不变量$partial epsilon.alt_x / partial delta$以及垂直不变量$partial epsilon.alt_y / partial delta$的变化，进而导致扰动$partial arrow(n) / partial epsilon.alt_(x thin y)$。

就数值积分而言，自旋扩散是 Thomas-BMT 方程（第 3.2.5 节）逐步积分和光子随机发射模拟（第 5.2.3 节）的子产品。它正在康奈尔 RCS 模拟中运行，练习 9.4。

#heading(level: 2, outlined: true, bookmarked: true)[9.3　练习]

作为对当前练习的补充，可以在\[40，第 14 章\]中找到有关强聚焦同步加速器中去极化共振的教程。使用 BNL 的 AGS 助推器晶格考虑质子、氦气和电子束。模拟探索了保持偏振的方法，包括调谐跳跃四极透镜、螺线管、西伯利亚蛇、电子情况下的自旋旋转器，包括同步加速器辐射和对偏振寿命的影响。

注意：这些模拟的输入数据文件可在 ZGOUBI SourceForge 存储库中找到，网址为 https:\//SourceForge.net/p/ZGOUBI/code/HEAD/tree/branches/exemples/book/ZGOUBIMaterial/synchrotron\_strongFocusing/。

#exer("9.1", [建造SATURNE 2同步加速器])

解答 9.1。

在 1978-1997 年间，萨克雷的 3 GeV 同步加速器 SATURNE 2（图 9.3 和 9.20）提供了偏振质子束、偏振氘核和$""^6$Li 束，高达 1.1 GeV/核子，用于中能核物理研究，包括介子生产 \[42, 43、45\]。分离功能同步加速器是从头开始设计的，用于加速偏振离子束\[44\]，而第一个这样做的强聚焦同步加速器——ZGS，第一个加速偏振束、质子和氘核，是一个弱聚焦同步加速器（第 8 章）。

SATURNE 2 是一个缺少偶极子的 FODO 晶格。其参数如表9.2所示。

#fig("9.20", [SATURNE 2同步加速器及其实验区，包括质谱仪SPES I至SPES IV，是典型的核物理加速器设施。偏振离子源 Dioné 和 Hypérion 位于左上方，后面是 20 MeV 直线加速器。在 20 世纪 80 年代初期，添加了同步加速器助推器 MIMAS，以实现更高的极化离子性能], "figures/fig_9_23.jpg", width: 86%)

#tabcap("9.2")[SATURNE 2 分离函数 FODO 晶格的参数。 $rho_0$为主偶极子参考轨道的半径]
#block(width: 100%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
  #set text(size: 8.2pt)
  #table(
    columns: (12fr, 6fr, 18fr,),
    align: left + top,
    inset: 3pt,
    stroke: none,
    table.hline(stroke: 0.7pt),
    [轨道长度，$cal(C)$], [米], [ 105.5556 ],
    [平均半径，$R = cal(C) / 2 pi$], [米], [ 16.8 ],
    table.cell(colspan: 3)[直段，长度：],
    [– 短], [米], [ 0.716256 ],
    [– 长], [米], [ 3.92148 ],
    table.cell(colspan: 3)[偶极子：],
    [– 弯曲角度，$alpha$], [度], [ 22.5 ],
    [– 磁半径，$rho_0$], [米], [ 6.3381 ],
    [– 楔角，$epsilon$], [度], [ 2.45 ],
    table.cell(colspan: 3)[四极透镜：],
    [– 梯度范围], [T/米], [ 0.5–10.56 ],
    [– 磁力长度 F/D], [米], [ 0.46723/0.486273 ],
    [波数，典型，$nu_x$； $nu_y$], [], [ 3.64; 3.60 ],
    [色品，$xi_x$； $xi_y$], [], [负数，几个单位],
    [动量压缩$alpha$], [], [ 0.015 ],
    [注入能量（质子）], [MeV], [ 20 ],
    [顶级能量], [GeV], [ 3 ],
    [ $dot(B)$ ], [T/s], [ 4.2 ],
    [同步能量增益], [keV/转], [ 1.160 ],
    [射频谐波], [], [ 3 ],
    table.hline(stroke: 0.7pt),
  )
]

(a) 使用 BEND 模拟主偶极子。偶极子边缘场在这个小环中很重要，假设 $lambda = 8$ cm 范围和以下 Enge 系数值（式（14.11）、第 14.3.3 节）将其考虑在内：

#eqblock($
C_0 = 0.2401 thin C_1 = 1.8639 thin C_2 = - 0.5572 thin C_3 = 0.3904 thin C_4 = C_5 = 0
$)

产生偶极子的传输矩阵，与理论进行检验。与硬边模型的矩阵进行比较。

绘制偶极子、中平面和 5 厘米垂直距离处的场图。 OPTIONS\[CONSTY$=$ON\] 可用于强制粒子保持恒定的 Y 和 Z。

分别使用 QUADRUPOLE 和 MULTIPOL 模拟 F 和 D 四极透镜。将矩阵与理论进行比较。

构建单元格。产生机器参数（曲调、色品），对照数据检查，表 9.2。

构建 4 单元环。生成光学函数图。产生束流矩阵。

(b) 加速由几十个具有高斯密度分布的粒子组成的束（可以使用 MCOBJET 定义），从注入到最高能量，50 MeV 到 3 GeV。使用谐波 3 RF 频率，取（不现实的，对于减少的匝数）峰值 RF 电压 $hat(V) = 1$ MV，以及同步相位 $phi.alt_s = 30^compose$。

生成 Y、Z 和 dp/p 与转弯的图表。根据理论检查横向阻尼。

(c) 确定环在 50 MeV、$hat(V) = 10$ kV 峰值电压下的动量接受情况，在以下四种情况下：静止桶（同步相$phi.alt_s = 0$）和加速桶（$phi.alt_s = 15 thin 30 thin upright("and") 60^compose$）。

再现图 9.16 中显示的纵向相空间图。

#exer("9.2", [SATURNE 2 中的非线性运动])

解答 9.2。

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(a)], [模拟第三整数共振附近的水平粒子运动。提供横向相空间的图。],
    [(b)], [模拟四分之一整数共振附近的水平粒子运动。提供横向相空间的图。],
  )
]

#exer("9.3", [SVD 轨道修正])

解答 9.3。

使用 SATURNE 2 环，注入偶极子缺陷并使用 SVDOC 找到校正轨道。

可以通过以下方式完成：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [将水平拾取器（HPU）、偶极子缺陷（HDEF，使用薄透镜 MULTIPOL，长度例如 1e-3 cm）和偶极子校正器（HKIC，使用薄透镜 MULTIPOL）放置在 FODO 单元的 QF 四极透镜中间，],
    [•], [以类似的方式，将VPU、VDEF和VKIC放置在FODO单元QD的上游，],
    [•], [通过使用 ERRORS 在 HDEF 和 VDEF 中注入随机缺陷来激发 V 和 H 闭合轨道。],
  )
]

使用SVDOC求轨道修正。

提供校正前后 PU 的轨道图。

在之前的设置中，有 24 个缺陷（12 H 和 12 V）和 24 个校正器（12 H 和 12 V）。对 24 个缺陷重复此操作，每个平面仅使用 12 个校正器。

#exer("9.4", [康奈尔电子 RCS。辐射能量损失])

解答 9.4。

注意：有关这些模拟及其解答的详细信息可以在技术中找到。注 EIC/57；BNL-114452-2017-IR \[46\]。

本练习的目标是模拟康奈尔 RCS 晶格和加速束，首先没有同步辐射，然后将其考虑在内。在第四步中，添加电子自旋并评估通过加速循环的偏振传输。

#tabcap("9.3")[当前简化晶格模拟中的 Cornell RCS 参数]
#block(width: 100%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
  #set text(size: 8.2pt)
  #table(
    columns: (21fr, 12fr, 13fr,),
    align: left + top,
    inset: 3pt,
    stroke: none,
    table.hline(stroke: 0.7pt),
    [顶级能量], [GeV], [ 7 ],
    [注入能量], [MeV], [ 320 ],
    [周长，简化的 6-supercell 情况], [米], [ 786.947 ],
    table.cell(colspan: 3)[束],
    [$epsilon_x$、$epsilon_y$], [$pi mu$m], [ 25 ],
    [束长], [毫米], [ 6 ],
    [注射时的 dE/E], [], [ $5 times 10^(- 3)$ ],
    table.cell(colspan: 2)[组合函数格], [$48 times$FFDD],
    [F 和 D 细胞偶极子的 Nb], [], [ 192 ],
    [ $rho_F$, $rho_D$ ], [米], [ $approx$95, 92 ],
    [7 GeV 场], [T], [ 0.25 ],
    [Max. $beta_x$、$beta_y$], [m], [ 29, 26 ],
    [$nu_x$，$nu_y$，天然], [], [ 9.62, 13.82 ],
    [$xi_x$，$xi_y$，自然色], [], [ $- 13$, $- 16$ ],
    table.cell(colspan: 3)[RF, synch.辐射],
    [重复率], [Hz], [up to 60],
    [加速度], [MV/turn], [ 3 ],
    [5、10 GeV 时每转的电损耗], [MeV], [ 0.6, 9 ],
    [$tau_(upright("x")) ( approx 2.5 / E^3 )$ 5、10 GeV], [ms], [ 16, 2 ],
    table.hline(stroke: 0.7pt),
  )
]

#tabimg("9.4", [聚焦（左）和散焦（右）组合功能偶极子的仿真输入数据文件。它们分别定义段 F\_BEND\_S:F\_BEND\_E 和 D\_BEND\_S:D\_BEND\_E，供 INCLUDE 命令在进一步的输入数据文件中使用。这些文件可以按原样运行：FIT 将以磁体上的闭合轨道为中心，通过 SCALING 下的临时系数考虑磁场标度], "figures/tab_9_3.jpg", width: 90%)

#tabimg("9.5", [聚焦（左）和散焦（右）双透镜峰的定义，供进一步的 INCLUDE 命令使用], "figures/tab_9_4.jpg", width: 90%)

#tabimg("9.6", [FODO 单元的模拟输入数据文件], "figures/tab_9_5.jpg", width: 90%)

#tabimg("9.7", [超级单元的模拟输入数据文件], "figures/tab_9_6.jpg", width: 80.7%)

#tabimg("9.8", [康奈尔 RCS 环仿真输入数据文件], "figures/tab_9_7.jpg", width: 90%)

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(a)], [RCS 几何和晶格的详细信息可以在文献 \[14\] 中找到，但是这里考虑的是环的简化 6 超周期版本，具有 6 个相同的长直线和 6 个相同的弧。 RCS 参数如表 9.3 所示。输入数据文件在表 9.4 和 9.5 中给出：聚焦和散焦弯曲以及聚焦和散焦双透镜透镜的定义； 表 9.6：FODO 单元的定义； 表 9.7：超级单元的定义； 表 9.8：6 超胞环的定义。产生环的光学参数。为此可以使用 TWISS 命令。生成环周围的闭合轨道和光学函数图。],
    [(b)], [对数十个粒子绕环旋转 2300 圈进行射线追踪，从 320 MeV 到 8 GeV 左右，忽略辐射能量损失。假设归一化发射度$epsilon_x = epsilon_y = 25 thin pi mu$m，高斯密度，初始均方根$delta p / p = 5 thin times 10^(- 3)$。使用CAVITE\[IOPT$=$3\]进行加速。生成三相空间的图表，生成横向和纵向偏移与匝数的图表，再次检查阻尼期望。],
    [(c)], [根据“Betatron”第 5 章 中介绍的 SR 损失理论材料，重新进行同步辐射能量损失 (b)。使用 SRLOSS 进行辐射，使用 CAVITE\[IOPT$=$11, Facility$=$CornellSynch, $U_00 = 9.48145321 times 10^(- 6)$\] 进行加速。检查平衡发射率。],
    [(d)], [生成 (c) 中加速周期内的平均束团极化图，从所有自旋都以注入能量开始。检查$a gamma : 0.7 arrow.r 18$ 上的共振谱。],
  )
]

#exer("9.5", [光源存储环中的耦合])

解答 9.5。

在本练习中，建议在耦合光源晶格的情况下重现 SR 阻尼模拟，详见 JINST 文章 \[48\]。

使用逐步射线追踪方法模拟环中的辐射阻尼（涉及原始（1990 年代）ESRF 晶格 - 今天的 ESRF 晶格完全不同，发射率最小，非等磁）。

早期 ESRF 晶格的输入数据文件可以在 https:\//SourceForge.net/p/ZGOUBI/code/HEAD/tree/branches/exemples/SRDamping/ESRFRing/ Coupled 找到。它通过放置在晶格起始处的单个倾斜四极透镜来解释$kappa = 0.58$光学耦合。

重现此耦合情况的数值结果，如 JINST 文章 \[48\] 的 第 5 节 中详述。

#exer("9.6", [微型扭摆器中的 SR 电脉冲和干扰])

解答 9.6。

在本练习中，产生短偶极子中同步加速器辐射的电场分量。干涉光谱由一对偶极子产生。本练习基于 LEP miniwigller 配置 \[37\]。

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(a)], [生成输入数据文件，用于模拟图 9.21 中所示的 LEP 微型摆动偶极子之一中的电子轨迹。偶极子长度为 $L = 52.602$ cm，弯曲角 0.8 mrad。电子能量为$E = 45$GeV。产生沿$phi.alt = psi = 0$方向远距离观测的电场脉冲。产生它的光谱。检查各种量：电场脉冲的持续时间、频谱的临界频率等。],
    [(b)], [考虑图 9.21 中的偶极子对。取偶极子之间的距离$d = 23.098$ m。产生沿$phi.alt = psi = 0$方向远距离观测的电场脉冲。产生它的光谱。检查各种量：电场脉冲的持续时间、频谱的临界频率。沿$phi.alt = 0 thin psi = 0.2$ mrad 方向重复。],
    [(c)], [重复 (b)，对于图 9.21 中布置的偶极子对 \[37，第 4 节\]一个\]。],
    [(d)], [对图 9.22 的配置重复 (c)，边缘辐射干扰的情况 \[37，第 2 节\] B\]。],
  )
]

#exer("9.7", [SATURNE 2 中的去极化共振])

解答 9.7。

出乎意料的是，由于它不是系统共振，$G gamma = 7 - nu_y$被发现对束流偏振有害。对于一些具有不同动量和垂直不变性 $epsilon_Z approx 10 pi thin mu$m 的粒子，产生该共振的交叉。取峰值电压 6 kV，同步相位$phi.alt_s = 0.2363176$ rad。

表 9.14 中给出的输入数据文件是练习 9.15 的结果，可用作此模拟的起点。

#exer("9.8", [离子和电子极化。保持偏振])

更多模拟

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [自旋极化离子以及在加速过程中保持极化的特殊装置和方法，包括调跳、部分和全部西伯利亚蛇等，],
    [•], [存储环中的电子自旋扩散及其抑制、自旋匹配、极化寿命等，可以在 USPAS 2021 年夏季自旋课程讲座“粒子加速器中的偏振束动力学和仪器”中找到完整的解答\[47，第 14 章\]。],
  )
]

#fig("9.21", [同步辐射电场脉冲，其中$phi.alt$如图所示的弯曲平面角度，$psi$与弯曲平面的角度。该示意图定义了观察方向$phi.alt = 0$], "figures/fig_9_24.jpg", width: 86%)

#fig("9.22", [两个偶极子具有相同的符号。该示意图定义了观察方向$phi.alt = 0$], "figures/fig_9_25.jpg", width: 86%)

#heading(level: 2, outlined: true, bookmarked: true)[9.4　本章习题解答：强聚焦同步加速器]

#exer("9.1", [建造SATURNE 2同步加速器])

(a) SATURNE 2 同步加速器模型。

$bullet$ 使用 BEND 对主偶极子进行仿真，如表 9.9 所示，仿真包括使用 FIT 找到参考轨道，并给出输运矩阵。理论传输矩阵式（14.7）可用于检查后者。

#tabimg("9.9", [仿真输入数据文件 saturneBEND.inc：计算 SATURNE 2 偶极子的输运矩阵。它通过利用 FIT 进行参数调整，通过施加对称定位和零进出参考轨道坐标来实现这一点。该文件定义 SATURNE 2 序列段 satBEND\_S 到 satBEND\_E，以便在后续 INCLUDE 语句中使用], "figures/tab_9_8.jpg", width: 90%)

查看ZGOUBI.res的执行列表，发现通过BEND进行逐步射线追踪所使用的参数（摘录）：

#codefig("figures/fig_9_26.jpg", width: 90%)

#codefig("figures/fig_9_27.jpg", width: 90%)

$bullet$ BEND 的传输矩阵位于 ZGOUBI.res 执行列表底部 MATRIX 下：

#codefig("figures/fig_9_28.jpg", width: 90%)

相比之下，例如从 式（14.7） 可以得到合理的一致

#eqblock($
T_(upright("11")) = frac(cos ( alpha - epsilon ), cos epsilon) = 0.9389152 thin T_(upright("12")) = rho sin alpha = 2.42548586 thin T_(upright("26")) = frac(sin ( alpha - epsilon ) + sin epsilon, cos epsilon) = 0.3856742
$)

#eqblock($
T_(upright("33")) = 1 - alpha tan epsilon = 0.984570 thin T_(upright("43")) = - frac(tan epsilon, rho) ( 2 - tan epsilon ) = - 0.012302
$)

请注意，$T_(upright("33"))$ 和 $T_(upright("43"))$ 中的楔角$epsilon$（硬边缘模型系数）实际上应针对边缘场的范围进行校正（$lambda = 8$ cm）， 式（14.19），14.20：目前的协议表明这种影响是边际的。

$bullet$ 弯曲处的磁场是使用表 9.10 的输入数据文件产生的，该文件求助于 OPTIONS\[CONSTY ON\]。如图9.23所示。 BEND 在笛卡尔坐标系中定义，其轴是直线，因此 OPTIONS\[CONSTY\] 与该轴保持恒定距离，从而产生直线轨迹。使用 DIPOLE 会产生圆形轨迹，距 RM 半径参考弧的距离恒定，因为 DIPOLE 是在极坐标系中定义的。

#tabimg("9.10", [模拟输入数据文件，用于在直轴和偏离中平面 5 厘米的 BEND 上产生磁场。获得相同结果的另一种可能性是，不使用 OPTIONS\[CONSTY\]，而是发射具有较大相对刚度 D 的两个粒子，因此它们会直线运动], "figures/tab_9_9.jpg", width: 90%)

#fig("9.23", [弯曲处、中平面内 5 厘米处的磁场。在后一种情况下，变化的场会导致衰减区域出现过冲。使用zpop获得的图表：菜单7； 1/1 打开ZGOUBI.plt； 2/\[6, 32\] $B_Z$ 与 s； 7 绘制], "figures/fig_9_29.jpg", width: 86%)

$bullet$ SATURNE 单元由半弧（表 9.11）和 FODO 单元（表 9.12）构成。单元模拟如下，表 9.13，环是 4 单元组件，表 9.14。

#tabimg("9.11", [模拟输入数据文件：半SATURNE 2弧，从QF中心到QF中心；计算其传输矩阵。此输入数据文件 saturneHalfArc.inc 定义弧序列段 sat\_HalfArc\_S 到 sat\_HalfArc\_E，以便在后续 INCLUDE 语句中使用。这里没有使用 PUH、HDEF、HKIC 以及 PUV、VDEF、VKIC 标记和薄透镜，它们是为后续使用 SVDOC 的 SVD 轨道校正模拟提供的], "figures/tab_9_10.jpg", width: 90%)

#tabimg("9.12", [仿真输入数据文件：SATURNE 2 FODO cell，从QF中心到QF中心；计算其传输矩阵。此输入数据文件 saturneFODO.inc 定义 FODO 序列段 sat\_HalfArc\_S 到 sat\_HalfArc\_E，以便在后续 INCLUDE 语句中使用。这里没有使用 PUH、HDEF、HKIC 以及 PUV、VDEF、VKIC 标记和薄透镜，它们是为后续使用 SVDOC 的 SVD 轨道校正模拟提供的], "figures/tab_9_11.jpg", width: 90%)

为确定沿环的光学函数而执行的 TWISS 命令（表 9.14）具有在 ZGOUBI.res 执行中记录的优点，随着光学函数沿序列的传播，列出各个光学元件的传输矩阵。查阅 ZGOUBI.res 可以找到聚焦四极透镜的例子：

#codefig("figures/fig_9_30.jpg", width: 90%)

与式（14.27）与$L = 46.723$ cm、$K = 0.763695 thin upright("m")^(- 1)$ 获得的传输系数值可以观察到一致，即，

#eqblock($
& T_(upright("11")) = cos L sqrt(K) = 0.9177929 thin T_(upright("21")) = - sqrt(K) sin L sqrt(K) - 0.3469888\
 & T_(upright("33")) = cosh L sqrt(K) = 1.084523 thin T_(upright("21")) = sqrt(K) sinh L sqrt(K) = 0.3668189
$)

对于散焦四极透镜也观察到类似的一致性。

使用表 9.13 的输入数据文件计算环的光学函数，如图 9.24 所示。

#tabimg("9.13", [仿真输入数据文件：SATURNE 2 单元，由两个半弧和一个 FODO 单元组成；使用 TWISS 计算其光学函数。 gnuplot 脚本 gnuplot\_TWISS.gnu 是从 \[pathTo\]/branches/ZGOUBI-code/toolbox/gnuplotFiles/gnuplot\_Zfai/ 库复制的，该库是 ZGOUBI SourceForge 包的一部分], "figures/tab_9_12.jpg", width: 90%)

#fig("9.24", [准零闭合轨道，以及 SATURNE 2 中的光学函数，来自 TWISS 命令（表 9.14）], "figures/fig_9_31.jpg", width: 86%)

束流矩阵和光学参数（调谐、动量压缩等）可在环模拟产生的 ZGOUBI.res 执行列表中找到（表 9.14），即：

#codefig("figures/fig_9_32.jpg", width: 90%)

(b) 六维束加速。电子感应加速器阻尼。

表 9.15 中给出了该模拟的输入数据文件。

主要变化是BORO值，设置为1.03527036749193 T m，即动能50 MeV。引入标度是为了将所有磁性元件中的磁场标度到该刚度值。 SCALING\[NTIM $= - 1$\] 将导致场进一步标度以增加 CAVITE 的参考刚度。

MCOBJET 下的周期束流参数取自问题 (a) 中 TWISS 运行产生的束流矩阵。 CAVITE 使用谐波 $h = 3$ 和同步相位 $30^compose$ 进行编程。

各种跟踪结果如图9.25所示。加速过程中，贝塔振荡幅度衰减为$1 / sqrt(beta gamma)$（式（9.40））。在除能量之外的所有参数保持恒定的情况下，$std.math.accent(Delta p, ̂) / p$衰减为$1 / thin beta gamma^(1 / 4)$（式（9.37））。

(c) 势头接受。纵向分界线。

这里可以使用表9.15的输入数据文件，进行必要的修改，如下。

计算纵向相空间运动

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [超过几千回合：使用REBELOTE\[IPASS$=$几千\]，],
    [•], [对于分界线附近的一些粒子：使用 OBJET\[KOBJ$=$2\] 定义单个粒子。粒子以零纵向偏移（OBJET\[$S_0 = 0$\]）发射，dp/p 接近动量接受。例如，对于固定桶箱：],
    [•], [CAVITE 中的同步相位必须设置为正确的值。],
  )
]

#codefig("figures/fig_9_33.jpg", width: 90%)

#tabimg("9.14", [仿真输入数据文件：SATURNE 2环，由4个cell组成；使用 TWISS 计算其光学函数；对 gnuplot 脚本的系统调用可以将它们绘制出来], "figures/tab_9_13.jpg", width: 86.0%)

#tabimg("9.15", [仿真输入数据文件：SATURNE 2 环中从 50 MeV 加速到 3 GeV。为了节省 CPU 时间和大量日志文件 ZGOUBI.plt，OPTIONS\[.plt 0\] 确保不同磁体（表 9.9、9.11 和 9.12）中的任何 $I L eq.not 0$ 值都被 $I L = 0$ 覆盖。该模拟包含 30 个粒子，使用 3 GHz 时钟 CPU 大约需要 6 分钟。 gnuplot 脚本 gnuplot\_Zfai\_YZD.vs.turn\_multiplot.gnu 是从 \[pathTo\]/branches/ZGOUBI-code/toolbox/gnuplotFiles/gnuplot\_Zfai/ 库复制的，该库是 ZGOUBI SourceForge 包的一部分 注意：此文件以及它所依赖的所有 INCLUDE 文件都可以在 ZGOUBI SourceForge 存储库中找到https:\//SourceForge.net/p/ZGOUBI/code/HEAD/tree/branches/exemples/book/ZGOUBIMaterial/synchrotron\_strongFocusing/SaturneII/accelerationCycle], "figures/tab_9_14.jpg", width: 88.8%)

#fig("9.25", [超过$E : 50 thin upright("MeV") arrow.r 3 thin upright("GeV")$ 的加速度：阻尼 Y、Z 运动和$D - 1 = delta p / p$，作为转弯的函数。从 ZGOUBI.fai 读取逐段数据], "figures/fig_9_34.jpg", width: 86%)

跟踪假设在表 9.16 中进行了概括，结果显示在图 9.16 (第 9.2.4 节) 中。近轴同步加速器调谐和桶高度，表 9.17，可以分别对照 式（9.30）、9.36 进行检查。

#tabcap("9.16")[固定铲斗跟踪：工作假设]
#block(width: 100%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
  #set text(size: 8.2pt)
  #table(
    columns: (10fr, 12fr,),
    align: left + top,
    inset: 3pt,
    stroke: none,
    table.hline(stroke: 0.7pt),
    [$E_s$ (兆电子伏)], [质子质量 + 50],
    [$B rho$ (T米)], [ 1.035 ],
    [小时], [ 3 ],
    [V (kV)], [ 10 ],
    [$phi.alt_s$（度）], [0、15、30 或 60],
    [阿尔法], [ 0.01505 ],
    [预计], [ 0.8863 ],
    [T 转。 ($mu$s)], [ 0.35 ],
    [射频 (MHz)], [ 8.5 ],
    table.hline(stroke: 0.7pt),
  )
]

#tabcap("9.17")[加速桶：理论预期（左）和跟踪结果（右）。 $nu_s$ 的数值是闭合相空间椭圆所需匝数的倒数]
#block(width: 100%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
  #set text(size: 8.2pt)
  #table(
    columns: (15fr, 15fr, 10fr, 10fr,),
    align: left + top,
    inset: 3pt,
    stroke: none,
    table.hline(stroke: 0.7pt),
    table.cell(colspan: 2)[], [理论], [数字],
    table.cell(colspan: 2)[同步。调$nu_s$ ($times 10^(- 4)$) (式（9.30）], [7.5779 (式（9.30）], [7.5758 (式（9.30）],
    [ $std.math.accent(Delta p, ̂) / p$ ($times 10^(- 3)$) ], [ $phi.alt_s = 0$ ], [ 4.9562 ], [ 5.05 ],
    table.cell(rowspan: 3)[(式（9.36）], [ $phi.alt_s = 15$ ], [ 3.9249 ], [ 3.97 ],
    [ $phi.alt_s = 30$ ], [ 2.9002 ], [ 2.94 ],
    [ $phi.alt_s = 60$ ], [ 1.0693 ], [ 1.10 ],
    table.hline(stroke: 0.7pt),
  )
]

#exer("9.2", [SATURNE 2 中的非线性运动])

(a, b) 第三或第四整数相空间肖像。

有必要在第三个整数水平调谐$nu_Y approx 3 + 2 / 3$附近运行晶格，该调谐接近标称调谐，以避免光学元件过度扰动。 （分别是第四个整数水平调整，$nu_Y approx 3 + 3 / 4$。）垂直调整保持不变。

初步 FIT 将为 QUADRUPO（聚焦四极透镜系列）和 MULTIPOL（散焦四极透镜系列）提供所需的 SCALING 系数。表 9.18 中给出了该文件。在ZGOUBI.res执行列表中找到的FIT结果如下：

– $nu_Y = 3 + 2 / 3$ 的情况：

#codefig("figures/fig_9_35.jpg", width: 90%)

– $nu_Y = 3 + 3 / 4$ 的情况：

#codefig("figures/fig_9_36.jpg", width: 90%)

#tabimg("9.18", [模拟输入数据文件：找到聚焦和散焦四极透镜系列设置，水平调谐值$nu_Y = 3 + 2 / 3$（或$nu_Y = 3 + 3 / 4$）。 INCLUDE 文件 saturneCell.inc 在 练习 9.1\-a 中定义], "figures/tab_9_17.jpg", width: 90%)

最后，使用表 9.19 中给出的输入数据文件生成固定能量下的非线性水平相空间肖像，该文件本质上是 9.15 中文件表的副本，并进行了以下修改：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [使用 OBJET\[KOBJ$=$2\] 定义具有不同不变值的单个粒子。刚度的值并不重要；],
    [•], [修改 QUADRUPO 和 MULTIPOL 系列的 SCALING 因子，以便将水平调谐设置为适当的值，接近第 3 个或第 4 个整数；],
    [•], [去除甲维特；],
    [•], [添加薄透镜以激发共振。可以使用 MULTIPOL，带有六极组件来激发 $nu_Y = 3 + 2 / 3$ 附近的第 3 次整数共振运动（或使用八极组件来激发 $nu_Y = 3 + 3 / 4$ 附近的第 4 次整数共振运动）。],
  )
]

得到的相空间肖像如图 9.26 所示。

#tabimg("9.19", [模拟输入数据文件：生成固定能量的非线性相空间。使用表 9.15 的输入数据文件，并进行一些修改。特别是，QUADRUPO 系列和 MULTIPOL 系列 SCALING 系数根据之前的 FIT 结果进行更新], "figures/tab_9_18.jpg", width: 83.1%)

#fig("9.26", [第三整数和第四整数共振相空间肖像，大约$10^4$ 圈。使用zpop获得的图表：菜单7； 1/5 打开ZGOUBI.fai； 2/\[2,3\] 对于 T 与 Y； 7 绘制], "figures/fig_9_37.jpg", width: 86%)

#exer("9.3", [SVD 轨道修正])

表 9.20 给出了使用 SVDOC 进行 SATURNE 2 轨道修正的输入数据文件。对其数据进行了评论，以澄清操作方式。该文件包含取自练习 9.1的SATURNE环序列，因此它有12个PUH和12个PUV系列； 12 HKIC 和 12 VKIC 系列，用于校正轨道的薄透镜； 12 HDEF 和 12 VDEF 系列，用于激发 H 和 V 轨道的薄透镜。后者分别位于聚焦和散焦四极透镜处。

闭合轨道坐标由 FIT2 找到，它们在校正前后的拾取器处的值、PUH 和 PUV 都记录在输出文件 ZGOUBI.SVDOrbits.out 中，该文件是 SVDOC 执行产生的文件之一。该文件还包含校正器设置。 A 矩阵记录在 ZGOUBI.SVD\_Amatrix.out 中。

两种不同 SVDOC 运行的结果，其中一个涉及 24 个 PU 和 24 个校正器，另一个涉及 24 个 PU 和 12 个校正器，如图 9.27 所示。

#tabimg("9.20", [仿真输入数据文件：SATURNE 2 环中的 SVD 轨道修正，使用 SVDOC。使用saturneCell.inc文件（表9.13），其中包括（见表9.11和9.12）12个PUH和12个PUV； 12 HKIC 及 12VKIC（更正者）； 12 HDEF 和 12 VDEF（激发轨道缺陷）。例如，评论 24 个 PU $times$ 12 个校正器系统的所有其他校正器], "figures/tab_9_19.jpg", width: 84.5%)

注意：运行 SVDOC 问题还会生成原始文件 ZGOUBI.SVD.out.dat 的副本，并使用 SVDOC 找到的校正器值进行更新（类似地，FIT 会在 ZGOUBI.FIT.out.dat 中生成原始问题的副本，并使用 FIT 找到的变量值进行更新）。该文件 ZGOUBI.SVD.out.dat 可以按原样运行，并将产生与图 9.27 相同的结果（确保它包含 FAISTORE\[ZGOUBI.fai PU\*\] 指令，以保存所有 PUH 和 PUV 处的粒子数据），或 FAISTORE\[ZGOUBI.fai all\] 指令，以保存所有光学元件处的粒子数据）。

#exer("9.4", [康奈尔电子 RCS。辐射能量损失])

(a) 康奈尔 RCS 光学元件。

运行表 9.8 中的输入文件以产生晶格参数。然而，在此之前，有必要将聚焦和散焦组合功能偶极子系列（BF 和 BD）的相应四极子分量设置为其预期标称值，产生 $nu_Y approx 9.62$、$nu_Z approx 13.82$（表 9.3）。

这需要迭代运行几次，

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [表 9.4 中的输入文件，计算 BF 和 BD 之间的轨道，以便将其归零，],
    [•], [表 9.8 中的输入文件，它使用 FIT 计算 BF 和 BD 系列场标度系数，以产生预期的调谐值。],
  )
]

这次迭代的原因是，改变场标度以匹配曲调，也会改变组合函数偶极子的轨道。

结果可在执行列表 ZGOUBI.res 的 TWISS 下找到。它们也记录在 ZGOUBI.TWISS.out 标头中：

#fig("9.27", [在 PU 处观测到的缺陷闭合轨道，以及使用 SVDOC 获得的校正轨道，H 和 V 情况。这些数据是从 SVDOC 过程输出文件 ZGOUBI.SVDOrbits.out 中读取的。左：同一位置有 24 个缺陷（QF 和 QD 四极透镜）和 24 个校正器的情况。右：移除所有其他校正器，只留下 12 个用于轨道校正的情况], "figures/fig_9_38.jpg", width: 86%)

#codefig("figures/fig_9_39.jpg", width: 90%)

TWISS 将光学函数记录在 ZGOUBI.TWISS.out 中。使用来自 SourceForge 存储库 \[49\] 的 gnuplot 脚本来绘制它们，图 9.28。

#fig("9.28", [准零闭合轨道，以及康奈尔 RCS 中的光学函数，来自 TWISS 命令（表 9.8）], "figures/fig_9_40.jpg", width: 86%)

(b) 一个加速循环，没有辐射能量损失。

表9.21给出了输入数据文件，它是从表9.8中比照得出的。

特别注意 CAVITE 下的“CornellSynch”参数。这导致 cavite.f 程序求助于硬编码的 Cornell RCS 电压函数 \[46\]

#eqblock($
V ( t ) = 4.4 sin ( 2 pi f t ) + 8.8 sin^8 ( 2 pi f t / 2 ) thin quad f = 60 upright(thin H z)
$)

标度\[NT $= - 1$\] 确保磁场跟随 CAVITE 赋予的逐圈刚度增加。

预期粒子运动如图 9.29 所示。

#tabimg("9.21", [Cornell RCS 加速循环的仿真输入数据文件，从 320 MeV 到 $tilde.op$8 GeV], "figures/tab_9_20.jpg", width: 90%)

#fig("9.29", [横向和纵向相空间，从 0.32 GeV 到 7.2 GeV 2,300 圈，忽略 SR。运动阻尼在三相空间中很明显], "figures/fig_9_41.jpg", width: 86%)

(c, d) 模拟具有辐射损失​​和自旋的加速循环。

这里提供了指示：详细的模拟留给读者。进一步的导引，包括方法和数据及其结果，可以在\[46\]中找到。

#fig("9.30", [康奈尔 RCS 加速过程中的粒子运动，从注入能量 0.32 GeV 到高达 8 GeV \[46\]。径向运动具有抗阻尼功能], "figures/fig_9_42.jpg", width: 86%)

使用表 9.21 中的输入数据文件：按指示注释和取消注释，以便从忽略 SR 变为考虑它。预期的典型粒子动力学结果如图 9.30 所示。

通过在组合函数偶极子中引入随机梯度缺陷可以激发非系统自旋共振。这是通过在 INCLUDE 之前添加 ERRORS 命令来实现的，如下所示：

#codefig("figures/fig_9_43.jpg", width: 90%)

随机缺陷的幅度，$10^(- 2)$ 相对值，在此可以更改以控制共振的强度。

#fig("9.31", [康奈尔 RCS 中的去极化共振交叉，在几个电子的情况下，在不变量$beta gamma epsilon_y / pi = 100 thin mu$m 上发射\[46\]。该晶格包含误差：1.2 mm rms 垂直闭合轨道、$plus.minus 1$% 中的梯度缺陷 dK1/K1 和 $plus.minus 0.02^compose$ 中的 $K_0$ 滚动，在所有主弯曲中都是随机均匀的], "figures/fig_9_44.jpg", width: 86%)

跟踪预计会在与共振线谱重合的$a gamma$ 位置显示平均偏振下降。后者可以使用式（9.53）（使用$a equiv G = 1.159652 times 10^(- 3)$）计算。从问题 (a) 中生成的 ZGOUBI.TWISS.out 文件中读取所需的光学函数和四极透镜强度。在当前的简化晶格中，第一个强去极化共振位于$a gamma = nu_Z = 13.82$。 图 9.31 显示了加速期间共振交叉的模拟，这是典型的预期结果。

#exer("9.5", [光源存储环中的耦合])

JINST 文章“使用逐步射线追踪方法模拟环中的辐射阻尼”\[48\]，提供了有关工作假设的所有必要细节，以及基于早期 ESRF 晶格的阻尼模拟导引。

关于耦合晶格的当前情况，涉及该文章中的第 5 节。在图形形式下，应复制图 7 和图 8。如果是这样，那么射线追踪结果符合式（24）–26。

除了参考ZGOUBI用户指南\[50\]之外，有关当前模拟的一般导引，例如处理ZGOUBI i/o文件的方式，各种选项，包括SRLOSS，可以在之前的练习中找到，并且可以在ZGOUBI SourceForge存储库中找到的模拟示例中找到，文件夹为https:\//SourceForge.net/p/ZGOUBI/code/HEAD/tree/branches/exemples/。

处理当前模拟的细节留给读者。

#exer("9.6", [微型扭摆器中的 SR 电脉冲和干扰])

可以根据第 8.2.3 节中给出的方程编写程序来计算电场脉冲及其频谱。粒子数据可以从ZGOUBI.plt读取。另一方面，zpop 确实执行 SR 计算（其菜单 8/16），此处使用它。 Zpop 的文件 sref.f 管理电场脉冲的计算，使用式（8.42），考虑式（8.37）的延迟时间；文件 srdw.f 使用 式（8.38） 和 8.39 管理光谱亮度的计算。

(a) 模拟一对偶极子，其配置与 LEP 微型扭摆器中的配置相同。

输入数据文件如表 9.22 所示。如此获得的轨迹如图 9.32 所示。

#tabimg("9.22", [一对偶极子的仿真输入数据文件。初始电子入射为$alpha / 2$，因此观察方向$phi.alt = psi = 0$与偶极子中心的轨迹弧相切], "figures/tab_9_21.jpg", width: 90%)

#fig("9.32", [电子轨迹穿过一对符号相反的偶极子。使用zpop获得的图表：菜单7； 1/1 打开ZGOUBI.plt； 2/\[6,2\] 对于 Y 与 s； 7 绘制], "figures/fig_9_45.jpg", width: 86%)

(a) 单偶极子。电场脉冲，光谱亮度。

使用表 9.22 数据文件，解释单个偶极子辐射的一种方法是在其中一个或另一个中设置 MULTIPOL\[IL$=$2\]。或者在第一个偶极子后面插入 END（或法语 FIN）。

#fig("9.33", [单偶极子电脉冲$E_sigma ( tau )$及其频谱。 $E_pi ( tau ) equiv 0$ 位于弯曲平面内。使用zpop获得的图：菜单8； 16日将开通ZGOUBI.plt； 2/\[1,E\] 对于粒子 1，电子； 5 表示电脉冲或 6 表示频谱], "figures/fig_9_46.jpg", width: 86%)

在观测时间内来自第一个偶极子的电场脉冲$E_sigma ( phi.alt = psi = 0 thin t )$ 如图 9.33 所示。它的符号与第二个偶极子相反。 $E_pi ( t ) = 0$ 位于弯曲平面内。

脉冲的预期持续时间：在观察时间中，在弯曲平面 ($psi = 0$) 中，脉冲的典型宽度为 (式（8.44） $Delta tau_c = 2 rho / ( 3 gamma^3 c ) approx ( 2 times 657 ) / ( 3 ( 2000 E_([ G e V ]) )^3 c ) approx 3 thin times 10^(- 21)$ s。这与图 9.33 中的$E_sigma ( tau$) 持续时间一致。弯曲平面中的频谱预计在 (式（8.44） $ℏ omega_c = ℏ / ( 2 pi Delta tau_c ) approx 0.3_([ s ]) ℏ / e approx 0.2$ MeV) 处达到峰值。这与图 9.33 中的频谱结果一致。

(b) 两个偶极子之间的干扰。电场脉冲，光谱亮度。

弯曲平面辐射情况：结果如图9.34所示。

$phi.alt = 0 thin psi = 0.2$ mrad 方向观测辐射情况：结果如图 9.35 所示。

#fig("9.34", [$phi.alt = 0 thin psi = 0$方向观测到的偶极子双峰电脉冲（左）及其干扰谱-单偶极子谱叠加对比（右）。使用zpop获得的图：菜单8； 16日将开通ZGOUBI.plt； 2/\[1,E\] 对于粒子 1，电子； 5 表示电脉冲或 6 表示频谱], "figures/fig_9_47.jpg", width: 86%)

#fig("9.35", [左：观察时间中偶极子双峰的电脉冲分量 $E_sigma ( tau )$ 和 $E_pi ( tau )$，方向为 $phi.alt = 0 thin psi = 0.2$ mrad。右：它们的干涉光谱], "figures/fig_9_48.jpg", width: 86%)

(b) 干扰。同号偶极子。

，将第一个偶极子中的磁场符号更改为负，并将 OBJET 下粒子的发射角度更改为$- 0.8$ mrad。生成的轨迹如图 9.36 所示。

$phi.alt = 0 thin psi = 0.2$ mrad 方向上产生的电脉冲和频谱如图 9.37 所示。

#fig("9.36", [电子轨迹穿过一对同号偶极子。使用zpop获得的图表：菜单7； 1/1 打开ZGOUBI.plt； 2/\[6, 2\] 对于 Y 与 s； 7 绘制], "figures/fig_9_49.jpg", width: 86%)

#fig("9.37", [左：来自同号偶极子双峰的电脉冲分量 $E_sigma ( tau )$ 和 $E_pi ( tau )$，在观测时间内，方向为 $phi.alt = 0 thin psi = 0.2$ mrad。右：它们的干涉光谱。这是边缘辐射的一个例子，干扰是来自上游偶极子下游端和下游偶极子上游端的脉冲之间的干扰], "figures/fig_9_50.jpg", width: 86%)

#exer("9.7", [SATURNE 2 中的去极化共振])

交叉$G gamma = 7 - nu_Z$ 非系统自旋共振

输入数据文件复制自表 9.15，并进行以下修改：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [使用 OBJET\[KOBJ$=$2\] 定义单个粒子。如果初始坐标不在各自的色闭轨道上也没关系，因为共振强度不依赖于水平不变值；],
    [•], [将刚度更改为 5.01 T m，相应地将 SCALING 因子更改为相同值；这将跟踪的起始点设置在共振上游几千转处，在此处感觉不到其影响；],
    [•], [添加SPNTRK\[KSO$=$3\]，将所有粒子的初始自旋设置为垂直；],
    [•], [添加一个薄透镜来打破 4 周期性——这是在穿过 $G gamma = 7 - nu_Z$ 时获得任何去偏振的必要条件，因为它是非系统自旋共振。],
  )
]

表 9.23 中给出了产生的共振交叉输入数据文件。

#tabimg("9.23", [模拟输入数据文件：通过$G gamma = 7 - nu_Z$ 自旋共振加速。为了避免耗时记录到 ZGOUBI.plt，OPTIONS\[.plt=0\] 在所有磁铁中强制使用 $I L = 0$], "figures/tab_9_22.jpg", width: 75.8%)

跟踪结果如图 9.38 和 9.39 所示。自旋运动在$d p / p eq.not 0$（图9.40）三种情况下具有多重共振交叉，这是同步加速器运动的效应。

#fig("9.38", [通过$G gamma = 7 - nu_Z$ 自旋共振加速：Y、Z 粒子运动和$D - 1 = delta p / p$，作为转动的函数。从 ZGOUBI.fai 读取逐段数据], "figures/fig_9_51.jpg", width: 86%)

#fig("9.39", [通过$G gamma = 7 - nu_Z$自旋共振进行自旋运动。使用zpop获得的图表：菜单7； 1/5 打开ZGOUBI.fai； 2/\[39,23\] $S_Z$ 与回合； 7 绘制], "figures/fig_9_52.jpg", width: 86%)

#fig("9.40", [由于能量振荡而产生多重共振交叉。自旋共振位于$G gamma = 7 - nu_Z approx 3.39$，即$E approx 836$ MeV（水平线）], "figures/fig_9_53.jpg", width: 86%)

#block(width: 100%, above: 0.8em, below: 0.4em)[
  #set par(first-line-indent: 0pt, leading: 0.7em)
  #set text(size: 7.9pt, fill: luma(108))
  开放获取 本章根据知识共享署名 4.0 国际许可证 (http:\//creativecommons.org/licenses/by/4.0/) 的条款获得许可，该许可证允许以任何媒介或格式使用、共享、改编、分发和复制，只要您对原作者和来源给予适当的认可，提供知识共享许可证的链接并表明是否进行了更改。除非材料的出处另有说明，本章中的图像或其他第三方材料均包含在本章的知识共享许可中。如果材料未包含在本章的知识共享许可中，并且您的预期用途不受法律法规允许或超出了允许的用途，则您将需要直接获得版权所有者的许可。
]

#heading(level: 2, outlined: true, bookmarked: true)[参考文献]

#bibitem("1", [N. Christofilos, Focussing system for ions and electrons. US Patent Office Application filed March 10, 1950, Serial No. 148,920. https:\//patentimages.storage.googleapis.com/fa/bb/52/0ce28e28b492a6/US2736799.pdf])

#bibitem("2", [Credit: Brookhaven National Laboratory. https:\//www.flickr.com/photos/brookhavenlab/8495311598/in/album-72157611796003039/])

#bibitem("3", [E.D. Courant, M.S. Livingston, H.S. Snyder, The strong-focusing synchrotron - a new high energy accelerator. Phys. Rev. 88, 1190 (1952)])

#bibitem("4", [E.D. Courant, H.S. Snyder, Theory of the alternating-gradient synchrotron. Ann. Phys. 3, 1–48 (1958)ADShttps:\//doi.org/10.1016/0003-4916(58)90012-5])

#bibitem("5", [SATURNE 2 photo: credit CEA Saclay. Archives historiques du CEA. Copyright CEA/Service de documentation])

#bibitem("6", [Credit: Lawrence Berkeley National Laboratory. The Regents of the University of California, Lawrence Berkeley National Laboratory])

#bibitem("7", [Radial focusing in the linear accelerator. Phys. Rev. 88(5) (1952)])

#bibitem("8", [M. Benedikt, F. Zimmermann, Status of the future circular collider study, in TUYMH01 Proceedings of RuPAC2016, St. Petersburg, Russia. https:\//accelconf.web.cern.ch/rupac2016/papers/tuymh01.pdf])

#bibitem("9", [F. Méot, et al., Progress on the optics modeling of BMI’s ion rapid-cycling medical synchrotron at BNL, in THPMP050, 10th International Particle Accelerator Conference IPAC2019, Melbourne, Australia. https:\//accelconf.web.cern.ch/ipac2019/papers/thpmp050.pdf Copyrights under license CC-BY-3.0, https:\//creativecommons.org/licenses/by/3.0; no change to the material])

#bibitem("10", [N. Nishimori, A new compact 3 GeV light source in Japan, in 13th International Particle Accelerator Conference IPAC2022, Bangkok, Thailand. https:\//accelconf.web.cern.ch/ipac2022/papers/thixsp1.pdf])

#bibitem("11", [F. Méot, eRHIC ERL modeling in Zgoubi. BNL-111832-2016-TECH; EIC/49;BNL-111832-2016-IR. https:\//technotes.bnl.gov/PDF?publicationId=38865. https:\//www.osti.gov/biblio/1335396])

#bibitem("12", [C. Benabderrahmane, Status of the ESRF-EBS magnets, in WEPMK009, 9th International Particle Accelerator Conference, IPAC2018, Vancouver, BC, Canada. https:\//accelconf.web.cern.ch/ipac2018/papers/wepmk009.pdf])

#bibitem("13", [F. Méot, et al.: Plans for polarized bunch R &D at Cornell rapid-cycling synchrotron, in MOPMF013, 9th International Particle Accelerator Conference IPAC2018, Vancouver, BC, Canada. https:\//accelconf.web.cern.ch/ipac2018/papers/mopmf013.pdf Figure 9.7: Copyrights under license CC-BY-3.0, https:\//creativecommons.org/licenses/by/3.0; no change to the material])

#bibitem("14", [R.R. Wilson, The 10 to 20 GeV Cornell electron synchrotron. Report CS-33, Laboratory of Nuclear Studies, Cornell University, Ithaca, New York (May 1, 1967)])

#bibitem("15", [D.L. Rubin, et al., Upgrade of the Cornell electron storage ring as a synchrotron light source, in WEPOB36, Proceedings of NAPAC2016, Chicago, IL, USA. https:\//accelconf.web.cern.ch/napac2016/papers/wepob36.pdf])

#bibitem("16", [CERN Courrier: Partnership yields big wins for the EIC. 27 September 2021 issue. https:\//cerncourier.com/a/partnership-yields-big-wins-for-the-eic/])

#bibitem("17", [https:\//www.bnl.gov/eic/])

#bibitem("18", [https:\//www.slac.stanford.edu/gen/grad/GradHandbook/slac.html])

#bibitem("19", [https:\//www.desy.de/\~teslatdr/tdr\_web/pages/latest\_version.html])

#bibitem("20", [https:\//www-project.slac.stanford.edu/lc/])

#bibitem("21", [https:\//muoncollider.web.cern.ch/node/25])

#bibitem("22", [https:\//linearcollider.org/])

#bibitem("23", [N.V. Litvinenko, N. Bachhawat, M. Chamizo-Llatas, Y. Jing, F. Méot, I. Petrushina, T. Roser, The ReLiC: recycling linear e+e- Collider. arXiv:2203.06476 \[hep-ex\]])

#bibitem("24", [G. Jackson (Ed.), Fermilab recycler ring technical design report. Rev. 1.1. FERMILAB-TM-1981 (July 1996). http:\//inspirehep.net/record/424541/files/fermilab-tm-1981.PDF])

#bibitem("25", [F. Méot, On the Effects of Fringe Fields in the Recycler Ring. FERMILAB-TM-2016 (Aug. 1997). http:\//inspirehep.net/record/448603/files/fermilab-tm-2016.PDF])

#bibitem("26", [G. Leleux, Compléments sur la Physique des Accélérateurs. DEA “Physique et Technologie des Grands Instruments”, Université Paris VI. Rapport interne LNS\//86-101, CEA Saclay (1986)])

#bibitem("27", [F. Méot, et al., Beam dynamics validation of the Halbach technology FFAG cell for Cornell-BNL energy recovery Linac. Nuclear Inst. Methods Phys. Res. A 896, 60–67 (2018)])

#bibitem("28", [H. Bruck, Accélérateurs circulaires de particules. Presses Universitaires de France (1966)])

#bibitem("29", [G. Leleux, Accélérateurs Circulaires. INSTN lectures, internal report CEA Saclay (1978), unpublished])

#bibitem("30", [B.J. King, Further studies on the prospects for many-TeV muon colliders, in Proceedings of PAC 2001 Particle Accelerator Conference, 18–22 June 2001, Chicago, IL, USA. https:\//accelconf.web.cern.ch/p01/PAPERS/RPPH314.PDF])

#bibitem("31", [A. Hofmann, The Physics of Synchrotron Radiation. Cambridge Monographs on Particle Physics, Nuclear Physics and Cosmology (20) (Cambridge University Press, 2004)])

#bibitem("32", [G. Leleux, Rayonnement synchrotron (Aspect machine). Note technique, Laboratoire National SATURNE, CEA Saclay (1993) (unpublished)])

#bibitem("33", [A. Hofmann, F. Méot, Optical resolution of beam cross-section measurements by means of synchrotron radiation. Nucl. Inst. Methods 203, 483–493 (1982)https:\//doi.org/10.1016/0167-5087(82)90663-9])

#bibitem("34", [R. Bossart, et al., Proton beam profile measurements with synchrotron light. CERN-SPS-80-8-ABM, 18 June 1980])

#bibitem("35", [F. Méot, Mesure de profil par rayonnement ondulateur des faisceaux de protons et antiprotons. Ph.D. Thesis. Report CERN/SPS 81-21 (ABM) 30 October 1981])

#bibitem("36", [L. Ponce, R. Jung, F. Méot, LHC proton beam diagnostics using synchrotron radiation. Yellow Report CERN-2004-007])

#bibitem("37", [F. Méot, L. Ponce, N. Ponthieu, Low frequency interference between short SR sources. PRST-AB 4, 062801 (2001)])

#bibitem("38", [F. Méot, A theory of low frequency far-field synchrotron radiation. Part Accel 62, 215–239 (1999)])

#bibitem("39", [F. Méot, Synchrotron radiation interferences at the LEP miniwiggler. CERN SL/94-22 (AP) (1994)])

#bibitem("40", [F. Méot, Polarized Beam Dynamics and Instrumentation in Particle Accelerators. USPAS Summer 2021 Spin Class Lectures, Open Access (Springer Nature, 2023). https:\//link.springer.com/book/10.1007/978-3-031-16715-7])

#bibitem("41", [S.Y. Lee, Spin Dynamics and Snakes in Synchrotrons (World Scientific, 1997)])

#bibitem("42", [The 20 years of the synchrotron SATURNE-2, in Proceedings of the Colloquium, Paris, France, 04–05 May 1998, ed. by A. Boudard, P.-A. Chamouard. Edited By CEA - Laboratoire National SATURNE & CEN Saclay, France. https:\//doi.org/10.1142/3965])

#bibitem("43", [Plus d’anneaux autour de SATURNE (pp. 33–34) Published in: Courrier CERN Volume 39, Num. 2, Mars 1999. https:\//cds.cern.ch/record/1740121])

#bibitem("44", [E. Grorud, J.L. Laclare, G. Leleux, Crossing of depolarization resonances in strongly modulated structures. IEEE Trans. Nucl. Sci. NS-26(3) (1979). https:\//accelconf.web.cern.ch/p79/PDF/PAC1979\_3209.PDF])

#bibitem("45", [J.P. Aknin, et al., Status report on rejuvenating SATURNE and future aspects. PAC 1979 Conference. IEEE Tans. Nucl. Sci. NS-26(3) (1979). https:\//accelconf.web.cern.ch/p79/PDF/PAC1979\_3138.PDF])

#bibitem("46", [F. Méot, Polarized e-bunch acceleration at Cornell RCS: tentative tracking simulations. Tech. Note BNL-114452-2017-TECHEIC/57;BNL-114452-2017-IR (2017). https:\//technotes.bnl.gov/PDF?publicationId=42654https:\//www.osti.gov/biblio/1408712])

#bibitem("47", [USPAS Summer 2021 Spin Class Lectures, Polarized Beam Dynamics and Instrumentation in Particle Accelerators, ed. by F. Méot et al. (Springer, Particle Acceleration and Detection, 2022). https:\//doi.org/10.1007/978-3-031-16715-7])

#bibitem("48", [F. Méot, Simulation of radiation damping in rings, using stepwise ray-tracing methods. 2015 JINST 10 T06006. http:\//iopscience.iop.org/1748-0221/10/06/T06006])

#bibitem("49", [Gnuplot scripts to plot optical functions, reading from zgoubi.TWISS.out, can be found at https:\//sourceforge.net/p/zgoubi/code/HEAD/tree/trunk/toolbox/gnuplotFiles/gnuplot\_TWISS/])

#bibitem("50", [F. Méot, Zgoubi users’ guide. https:\//www.osti.gov/biblio/1062013-zgoubi-users-guide. Sourceforge latest version: https:\//sourceforge.net/p/zgoubi/code/HEAD/tree/trunk/guide/Zgoubi.pdf. The betaFromPlt.f program is available here: https:\//sourceforge.net/p/zgoubi/code/HEAD/tree/trunk/toolbox/betaFromPlt/])

束流偏振研究已在所有五个 EIC 同步加速器中使用 ZGOUBI。

加速或减速添加速度项，电子感应加速器阻尼结果。这在“电子感应加速器阻尼”第 10.2.3 节 中得到了解决，其中还考虑了非恒定变化的轨道半径。
