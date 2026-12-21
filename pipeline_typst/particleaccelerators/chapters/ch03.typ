#import "../template.typ": *

#heading(level: 1, outlined: true, bookmarked: true)[第 3 章　经典回旋加速器]

#abstract-box[
  #text(weight: "bold", fill: accent)[摘要]　本章介绍经典回旋加速器以及模拟练习所需的理论材料。首先简要回顾历史背景，然后介绍束流光学以及经典回旋加速器所依赖的原理和方法，包括循环加速器中的离子轨道、弱聚焦和周期性横向运动、公转周期和等时性、电压间隙和共振加速度、回旋加速器方程。

  离子轨道，

  弱聚焦和周期性横向运动，

  公转周期和等时线，

  电压间隙和谐振加速度，

  回旋加速器方程。

  回旋偶极子的模拟要么采用场的分析模型：光学元件 DIPOLE，要么采用场图和关键字 TOSCA 来处理它并进行射线追踪。练习中需要额外的加速器设备 CAVITE，模拟局部振荡电压。运行仿真会生成多种输出文件，包括执行列表ZGOUBI.res、always以及其他ZGOUBI.plt、ZGOUBI.CAVITE.out、ZGOUBI.MATRIX.out等，目的是查找程序执行情况、存储后处理数据、生成图表等。根据需要引入额外的关键字，如匹配过程FIT\[2\]； FAISCEAU 和 FAISTORE 将本地粒子数据记录在 ZGOUBI.res 或用户定义的辅助文件中；标记； “系统调用”命令SYSTEM； REBELOTE，一个“do 循环”；还有更多。本章除了介绍加速器磁体中的自旋运动外，还介绍了加速器磁体中的自旋运动。专用模拟练习包括各种关键字：SPNTRK，自旋跟踪请求，SPNPRT 或 FAISTORE，分别在 ZGOUBI.res 或某些辅助文件中记录自旋矢量分量，以及在 ZGOUBI.plt 文件中记录逐步粒子数据（包括自旋矢量）的“IL = 2”标志。模拟包括使用 MATRIX 和 TWISS 关键字从光线导出传输矩阵、束流矩阵、光学函数及其传输。
]

#heading(level: 2, outlined: true, bookmarked: true)[3.1　引言]

回旋加速器是最广泛使用的加速器类型，目前有数千人使用，主要应用是同位素生产。本章专门介绍第一个循环加速器：20 世纪 30 年代早期的经典回旋加速器，其概念仅限于低能，即几十 MeV/核子。十年后，方位变场（AVF）技术克服了这一限制，这是下一章的主题。

经典回旋加速器基于四个主要原理：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(i)], [利用电磁体间隙中的圆柱对称磁场（图 3.1）来维持离子在圆形轨迹上],
    [(ii)], [通过磁场的缓慢径向减小获得的束流的横向垂直限制。一种称为弱聚焦的技术，多年来应用于所有循环加速器：微加速器、电子感应加速器、同步回旋加速器、同步加速器。这些弱聚焦加速器物种今天仍然是景观的一部分],
    [(iii)], [通过在准恒定旋转时间上同步定频加速电压实现谐振加速（图 3.1）],
    [(iv)], [使用高电压，减轻逐匝射频相位滑差的影响。],
  )
]

谐振加速的优点是，小间隙电压足以加速，原则上没有能量限制，与当时开发的静电技术相比，静电技术需要产生全电压，例如范德格拉夫，其火花限制在几十兆伏。

回旋加速器的概念可以追溯到 20 年代末 \[1\]，但直到 1930 年代初回旋加速器才首次投入运行 \[2\]。图 3.1 总结了其原理：在一对电极（“de”）上施加振荡电压，形成加速间隙并放置在电磁体的两极之间。在电压波加速阶段到达间隙的离子会经历能量提升；在dees内部没有体验到任何场。在每半转间隙处能量增加的作用下，它们在偶极子的准恒定场中螺旋出。

#fig("3.1", [左：回旋加速器电磁铁，即此处用于 20 世纪 40 年代早期伯克利 184 英寸回旋加速器模型的模型 \[3\]。间隙中的磁场随着半径的增加而减小。右：共振加速运动示意图；一圈又一圈，加速的离子在准均匀场（上）中螺旋出（下）。双齿（或者变体，面对开槽电极的单齿）形成加速间隙。施加的固定频率振荡电压V(t)是旋转频率的谐波。离子在间隙处经历适当的电压相位，依次加速。隔膜电极允许束流提取], "figures/fig_3_0.jpg", width: 86%)

第一台回旋加速器于 1931 年在伯克利实现了将$H_2^(+)$ 氢离子加速至 80 keV \[2\]。该设备使用一个 D 型电极与一个开槽电极形成电压间隙，该整体安装在一个直径 5 英寸的真空室中，并放置在 1.3 特斯拉的电磁体磁场中。 $approx 12 thin$MHz 真空管振荡器提供 1 kV 间隙电压。

开发这项技术的一个预见目标是将质子加速到 MeV 能量范围，以研究原子核。在后台，还有丰富的潜在应用。随后，11 英寸回旋加速器以 1.22 MeV 发射 0.01 $mu$A $H_2^(+)$ 束流 \[4\]，27 英寸回旋加速器随后达到 6 MeV（图 3.2）\[5\]。目标安装在 11 英寸回旋加速器的外围，在 1932 年观察到解体。并且在 1933 年：“查德威克在 1932 年识别出了中子。到 1933 年，我们已经从氘核轰击的每个目标中产生并观察了中子。”\[5，M.S. Livingston，第 22 页\]。

#fig("3.2", [伯克利 27 英寸回旋加速器，于 1934 年投入运行，将氘核加速至 6 MeV。左图：直径为 22 的双 Dee（在真空室中看到，盖掉）产生加速间隙：例如，对氘核施加 13 kV、12 MHz 射频电压（通过右上角看到的两条馈线）。将该装置浸入直径 27、重 75 吨的电磁体的 1.6 特斯拉偶极场中。从偶极子中心开始，偶极子场随半径略有减小，可确保轴向束流聚焦。随着能量的增加，离子从中心盘旋而出，最终撞击目标（红色箭头）。右：提取束流对空气的电离（1936）；该视图还显示了挤压在电磁体极片之间的真空室 \[3\]], "figures/fig_3_1.jpg", width: 86%)

#fig("3.3", [伯克利184直径、4000吨回旋加速器正在建设中\[3\]。两个磁极周围的线圈绕组清晰可见。 1946 年，纵向聚焦发明后，它实际上作为同步回旋加速器运行。右边的人给出了比例], "figures/fig_3_2.jpg", width: 86%)

预见了广泛的应用：“此时生物实验开始了。\[...\]大约在同一时间，首次在人类身上进行放射性示踪剂实验\[...\]治疗用途的简单开始，稍后出现，其中使用中子辐射，例如治疗癌症。\[...\]1936 年的另一个亮点是有人第一次尝试人工制造天然存在的放射性核素。（a铋同位素）”\[5，McMillan，第 26 页\]。

伯克利的 184 台回旋加速器是最大的（图 3.3），于 1941 年投入使用，旨在将氘核加速到 100 MeV 以产生介子。然而，在第二次世界大战期间，其磁铁被转用于生产原子弹所需的铀 \[1\]。由于相聚焦的发现，该加速器于 1946 年重新启动，实际上是作为同步回旋加速器（第 7 章 中提及的加速器种类）运行的。

能量限制

对经典回旋加速器中离子动力学的理解花了一些时间，带来了两个消息，一个坏消息一个好消息，

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(i)], [第一个坏处：能量限制。由于离子质量的相对论性增加而导致等时性丧失的结果，因此“\[...\]建造比现有回旋加速器更大的回旋加速器似乎是无用的\[...\]半径为 37 的加速室足以产生 11 MeV 能量的氘核，这是尽可能高的\[...\]”\[6\]，或者以不同的形式：“如果你在 20 世纪 40 年代读研究生，这个不等式（ $- 1 < k < 0$）加速器理论讨论结束”\[7\]。],
    [(ii)], [现在的好消息是：通过将磁极塑造成山谷和丘陵区域，可以消除因质量增加而产生的能量限制。这就是方位变场 (AVF) 回旋加速器技术，由 L.H. Thomas 于 1938 年提出 \[8\]。这一突破花了几年时间才看到效果（图 3.4）。 AVF 是第 4 章 的对象。],
  )
]

#fig("3.4", [多年来各种回旋加速器种类数量的演变\[9\]。从 20 世纪 50 年代开始，AVF 回旋加速器迅速取代了 20 世纪 30 年代的经典回旋加速器], "figures/fig_3_3.jpg", width: 86%)

随着磁体计算工具、计算机速度和束流动力学模拟的进步，AVF 回旋加速器的设计和构建本质上变得简单：它在所有能量领域总体上取代了经典回旋加速器（图 3.4）。

#fig("3.5", [共振加速：在$h = 1$ 配置中，离子束在加速阶段，在时间 t 处穿过间隙 A 遇到振荡场 $bold("E")$；半圈后，在时间 $t + T_(upright("rev")) / 2$ 再次相遇，跨越间隙 A’ 的加速阶段，依此类推：磁场使束团反复通过间隙再循环。更高的谐波允许更多的束：当前配置中的下一个可能性是 h = 3，以及 3 个束，间隔 120$""^compose$，与$bold("E")$ 同步], "figures/fig_3_4.jpg", width: 86%)

#heading(level: 2, outlined: true, bookmarked: true)[3.2　基本概念与公式]

回旋加速器被认为是克服线性布局中长系列高静电电压电极的技术难度的一种手段，而是通过与振荡电压同步的单个加速间隙重复再循环（图3.5）。当加速团团在均匀磁场中呈螺旋状向外延伸时，速度随着轨道长度的增加而增加；最终结果是旋转周期$T_(upright("rev"))$随着能量的缓慢增加，然而，通过适当的固定$f_(upright("rf")) approx h / T_(upright("rev"))$，旋转运动和振荡电压可以保持足够接近的同步，$T_(upright("rev")) approx T_(upright("rf")) / h$，该束将在足够多的匝数上在加速阶段过渡电压间隙（图3.6）它获得了显着的能量提升。

#fig("3.6", [在 RF 阶段到达双深度间隙$omega_(upright("rf")) t = phi.alt_A$ 或 $omega_(upright("rf")) t = phi.alt_B$ 的离子被加速。如果到达$omega_(upright("rf")) t = phi.alt_C$处的间隙，则会减速], "figures/fig_3_5.jpg", width: 86%)

轨道运动量：半径R、离子刚度BR、公转频率$f_(upright("rev"))$，满足

#eqn("3.1", $
upright("BR") = frac(p, q), quad 2 pi f_("rev") = omega_("rev") = frac(v, R) = frac(q B, m) = frac(q B, gamma m_0)
$)

这些关系完全成立$gamma$，因此涵盖了经典回旋加速器域（$v lt.double c$、$gamma approx 1$）以及等时回旋加速器（其中离子能量的增加与其质量相称）。为了了解旋转频率，在极限 $gamma = 1$ 中，对于质子，有 $f_(upright("rev")) / B = q / 2 pi m = 15.25 upright(thin) M H z / T$。

回旋加速器设计将恒定射频频率$f_(upright("rf")) = omega_(upright("rf")) / 2 pi$ 设置为沿加速周期的中间值$h f_(upright("rev"))$。离子在时间 t 穿过间隙时的能量增益或损失为

#eqn("3.2", $
Delta W ( t ) = q hat(V) sin phi.alt ( t ) quad upright("with") phi.alt ( t ) = omega_(upright("rf")) t - omega_(upright("rev")) t + phi.alt_0
$)

和$phi.alt$ 相对于间隙处射频信号的相位（图 3.6）、$phi.alt_0 = phi.alt ( t = 0 )$ 和$omega_(upright("rev")) t$ 轨道角。假设磁场B恒定，则公转周期随离子能量的增加满足

#eqn("3.3", $
frac(Delta T_(upright("rev")), T_(upright("rev"))) = gamma - 1
$)

RF 和回旋加速器频率之间引起的不匹配是逐匝累积效应，并对可容忍的等时性缺陷 $Delta T_(upright("rev")) / T_(upright("rev")) approx$ 2–3% 或最高速度 $beta = v / c approx 0.22$ 设置了限制。例如，这导致质子的实际限制为 $approx$25 MeV，D 和 $alpha$ 粒子的实际限制为 $approx$50 MeV，但这一限制取决于每转的能量增益。

开发了多间隙加速结构，其中“多$Delta$”电极图案替代了“双D”。一个例子是 GANIL C0 注入器，具有 4 个加速间隙和$h = 4$ 和$h = 8$ RF 谐波操作 \[10\]。

#heading(level: 3, outlined: true, bookmarked: true)[3.2.1　固定能量轨道与回旋周期]

在实验室框架 (O; x, y, z) 中，具有 (O; x, z) 弯曲平面（图 3.7），假设 $bold("B") |_(y = 0) = bold("B")_y$，恒定。离子以一定速度从原点发射

#eqblock($
bold("v") = (frac(d x, d t) thin frac(d y, d t) thin frac(d z, d t)) = ( v sin alpha thin 0 thin v cos alpha )
$)

与 z 轴成$alpha$ 角度。解决

#fig("3.7", [离子在垂直于均匀磁场$bold("B")$ 的平面中的圆周运动。轨道以$x_C = - v cos alpha / omega_(upright("rev"))$、$z_C = v sin alpha / omega_(upright("rev"))$为中心，半径为$v / omega_(upright("rev"))$], "figures/fig_3_6.jpg", width: 86%)

#eqn("3.4", $
m dot(bold("v")) = q bold("v") times bold("B")
$)

与 $bold("B") = ( 0 thin B_y thin 0 )$ 产生运动参数方程

#eqn("3.5", $
{x ( t ) = v / omega_(upright("rev")) cos ( omega_(upright("rev")) t - alpha ) - frac(v cos alpha, omega_(upright("rev")))\
y ( t ) = upright("constant")\
z ( t ) = v / omega_(upright("rev")) sin ( omega_(upright("rev")) t - alpha ) + frac(v sin alpha, omega_(upright("rev")))
$)

导致

#eqn("3.6", $
(x + frac(v cos alpha, omega_(upright("rev"))))^2 + (z - frac(v sin alpha, omega_(upright("rev"))))^2 = (v / omega_(upright("rev")))^2
$)

半径为 $R = v / omega_(upright("rev"))$ 以 $( x_C thin z_C )$ = $( - frac(v cos alpha, omega_(upright("rev"))) thin frac(v sin alpha, omega_(upright("rev"))) )$ 为中心的圆形轨迹。

循环运动的稳定性——初始速度矢量定义了回旋偶极子中面的参考闭合轨道； $alpha$ 或 v 中的小扰动会在参考点附近产生新轨道。另一方面，轴向速度分量 $v_y$ 会导致离子随时间垂直、线性地偏离参考值，因为没有轴向恢复力。下一节将研究必要的场特性，以确保将循环运动限制在中平面参考轨道附近。

#fig("3.8", [沿参考圆形轨道移动框架$( M_0 wide s thin x thin y )$。曲率$1 / R_0$沿轨道恒定，$( M_0 wide s thin x thin y )$可以视为等效于圆柱框架$( upright("cal")(C) wide theta thin R_0 thin y )$], "figures/fig_3_7.jpg", width: 86%)

#heading(level: 3, outlined: true, bookmarked: true)[3.2.2　弱聚焦]

在经典回旋加速器（电磁体中心区域，能量高达数十keV/u）的早期加速转弯中，加速电场为具有适当射频相位的粒子提供垂直聚焦\[11，第 8 节\]，而均匀性$d B / B < 10^(- 4)$的平坦磁场足以维持等时性。然而，超出这个低能区域，在更大的半径处，必须引入磁场梯度以确保横向稳定性：磁场必须随 R 减小。

离子坐标定义在移动坐标系$( M_0 wide s thin x thin y )$（图3.8）中，该坐标系沿参考轨道（半径$R_0$）移动，原点$M_0$为参考离子在轨道上的位置； s 轴与后者相切，x 轴垂直于 s，y 轴垂直于弯曲平面。假定场的中平面对称，因此径向场分量 $B_R |_(y = 0) = 0$ 在所有 R 处（图 3.9）。

#fig("3.9", [轴向运动稳定性需要正确塑造磁力线：$B_y$ 必须随半径减小。拉普拉斯力将正电荷以速度从页面 I 处拉向中平面。增加场梯度（k 更接近 -1，间隙打开更快）会增加聚焦], "figures/fig_3_8.jpg", width: 86%)

考虑小运动偏移$x ( t ) = r ( t ) - R_0 lt.double R_0$；引入场分量的泰勒展开，

#eqn("3.7", $
& B_y ( R_0 + x ) = B_y ( R_0 ) + x frac(partial B_y, partial R)|_(R_0) + frac(x^2, 2 !) frac(partial^2 B_y, partial R^2)|_(R_0) + dots.h.c approx B_y ( R_0 ) + x frac(partial B_y, partial R)|_(R_0)\
 & B_R ( 0 + y ) = y underbrace(frac(partial B_R, partial y)|_0, = frac(partial B_y, partial R)|_(R_0)) + frac(y^3, 3 !) frac(partial^3 B_R, partial y^3)|_0 + dots.h.c approx y frac(partial B_y, partial R)|_(R_0)
$)

使用这些，并注意$accent(( * ), ̇) = d ( * ) / d t$，运动坐标系中运动微分方程的线性近似可写为

#eqn("3.8", $
F_x = m dot.double(x) = - q v B_y ( R ) & + frac(m v^2, R_0 + x) approx - q v (B_y ( R_0 ) + frac(partial B_y, partial R)|_(R_0) #h(-0.17em) #h(-0.17em) x) + frac(m v^2, R_0) (1 - x / R_0)\
 & arrow.r m dot.double(x) = - frac(m v^2, R_0^2) (R_0 / B_0 frac(partial B_y, partial R)|_(R_0) + 1) x\
F_y = m dot.double(y) = & q v B_R ( y ) = q v frac(partial B_R, partial y)|_(y = 0) #h(-0.17em) #h(-0.17em) #h(-0.17em) y + upright(h i g h e r o r d e r) arrow.r m dot.double(y) = q v frac(partial B_y, partial R) y
$)

注释$B_y ( R_0 ) = B_0$并介绍

#eqn("3.9", $
omega_R^2 = omega_(upright("rev"))^2 (1 + R_0 / B_0 frac(partial B_y, partial R)) thin omega_y^2 = - omega_(upright("rev"))^2 R_0 / B_0 frac(partial B_y, partial R)
$)

代入式（3.8），得到

#eqn("3.10", $
dot.double(x) + omega_R^2 x = 0 & upright("and") dot.double(y) + omega_y^2 y = 0
$)

恢复力（x 和 y 中的线性项，式（3.10） 由径向变化的场产生，由场指数表征

#eqn("3.11", $
k = R_0 / B_0 frac(partial B_y, partial R)|_(R = R_0 thin y = 0)
$)

径向稳定性：径向力会增加几何聚焦（$omega_R^2$、式（3.9）、图 3.10 中的曲率项“1”）。在弱递减场 B(R) 中，动量为 $p = m v$ 的离子在 $R_0$ 半径参考轨道附近运动，在运动框架中受到合力 $F_t = - q v B + m v^2 / r$（图 3.11），其中（向外）分量$f_c = m v^2 / r$ 随 r 减小的速率高于拉普拉斯（向内）分量 $f_B = - q v B ( r )$ 的减小速率。换句话说，径向稳定性要求 BR 随着 R 的增加而增加，$frac(partial B R, partial R) = B + R frac(partial B, partial R) > 0$，尤其是$R_0$，因此$1 + k > 0$。

#fig("3.10", [几何聚焦：取k=0；从$r = R_0 plus.minus delta R$（实线，逆时针方向）开始的两条圆形轨迹围绕参考轨道$r = R_0$恰好经历一次振荡。负 k（三角形）用于轴向聚焦，会降低径向会聚；正 k（方形标记）会增加径向会聚并增加垂直发散], "figures/fig_3_9.jpg", width: 86%)

轴向稳定性需要指向中间平面的恢复力。参考图 3.9，这意味着$F_y = - a times y$（具有正数），因此意味着$B_R < 0$，即$( r thin y eq.not 0 )$。这是通过设计一个随半径$frac(partial B_R, partial y) < 0$减小的引导场来实现的。参考式（3.11），这意味着$k < 0$。

由这些径向和轴向约束，得出绕圆形平衡轨道横向运动稳定性的“弱聚焦”条件，即

#eqn("3.12", $
- 1 < k < 0
$)

几何聚焦注意事项：与弧长$upright("cal")(L)$的磁体曲率相关的焦距是通过对$frac(d^2 x, d s^2) + 1 / R_0^2 x = 0$积分并与聚焦特性$Delta x' = - x / f$辨识得到的，即：

#eqn("3.13", $
Delta x' = integral frac(d^2 x, d s^2) d s approx frac(- x, R^2) integral d s = frac(- x upright("cal")(L), R^2) thin upright("thus") f = R^2 / upright("cal")(L)
$)

#fig("3.11", [径向运动稳定性。 $p = m v$处的轨迹弧表示：$k = 0$（细黑线）、$- 1 < k < 0$（粗蓝线）和$k = - 1$（同心虚线圆）的情况。 k 朝$- 1$ 方向减小会减少几何聚焦，增加轴向聚焦。拉普拉斯力和离心力的合力$F_t = - q v B + m v^2 / r$在I处为零，如果$F_t$在i处朝向I，即$q v B_i < m v^2 / R_i$，并且在e处也朝向I，即运动稳定。 $q v B_e > m v^2 / R_e$], "figures/fig_3_10.jpg", width: 86%)

等时性：轴向聚焦约束，B 随 R 减小，通过 $omega_(upright("rev")) prop B$ 有助于打破等时性（除了质量增加的影响）。

近轴横坐标

在式（3.10）中引入路径变量s作为自变量，忽略横向速度分量（$1 + x / R_0 approx 1 thin y lt.double 0$），得

#eqn("3.14", $
( 3.14 )
$)

因此运动坐标系中的运动方程（式（3.10） 的形式为

#eqn("3.15", $
frac(d^2 x, d s^2) + frac(1 + k, R_0^2) x = 0 #h(2em) upright("and") #h(2em) frac(d^2 y, d s^2) - k / R_0^2 y = 0
$)

给定 $- 1 < k < 0$，运动是谐振子在两个平面上的运动，具有各自的恢复常数 $( 1 + k ) / R_0^2$ 和 $- k / R_0^2$，均为正量。解为正弦运动，

#eqn("3.16", $
cases(delim: "{", r ( s ) - R_0 & = x ( s ) = x_0 cos sqrt(1 + k) / R_0 ( s - s_0 ) + x'_0 R_0 / sqrt(1 + k) sin sqrt(1 + k) / R_0 ( s - s_0 ), r' ( s ) & = x' ( s ) = - x_0 sqrt(1 + k) / R_0 sin sqrt(1 + k) / R_0 ( s - s_0 ) + x'_0 cos sqrt(1 + k) / R_0 ( s - s_0 ))
$)

#eqn("3.17", $
{y ( s ) = y_0 cos sqrt(- k) / R_0 ( s - s_0 ) + y'_0 R_0 / sqrt(- k) sin sqrt(- k) / R_0 ( s - s_0 )\
y' ( s ) = - y_0 sqrt(- k) / R_0 sin sqrt(- k) / R_0 ( s - s_0 ) + y'_0 cos sqrt(- k) / R_0 ( s - s_0 )
$)

可以引入径向波数和轴向波数，

#eqn("3.18", $
nu_R = omega_R / omega_(upright("rev")) = sqrt(1 + k) quad upright("and") quad nu_y = omega_y / omega_(upright("rev")) = sqrt(- k)
$)

即绕参考圆形轨道绕一圈的近轴运动的正弦振荡次数，分别是径向和轴向。两者都小于 1：一圈中正弦振荡少于一次。此外，由于场的旋转对称性，

#eqn("3.19", $
nu_R^2 + nu_y^2 = 1
$)

偏离动量轨道

在具有旋转对称性的结构中，动量 ${upright(p)_0 upright(p) = p_0 + Delta p$ 的平衡轨迹位于半径 ${R_0 upright(" with ") B_0 R_0 = p_0 / q R upright(" with ") B R = p / q$ 处，其中 $cases(delim: "{", B = B_0 + (frac(partial B, partial x))_0 Delta x + dots.h.c, R = R_0 + Delta x)$

另一方面

#eqblock($
B R = p / q arrow.r.double [B_0 + (frac(partial B, partial x))_0 Delta x + dots.h.c] ( R_0 + Delta x ) = frac(p_0 + Delta p, q)
$)

，忽略$( Delta x )^2$中的项，并给出$B_0 R_0 = p_0 / q$，留下$Delta x [(frac(partial B, partial x))_0 R_0 + B_0] = frac(Delta p, q)$。使用$k = R_0 / B_0 (frac(partial B, partial x))_0$，得出

#eqn("3.20", $
Delta x = D thin frac(Delta p, p_0) #h(2em) upright("with") #h(2em) D = frac(R_0, 1 + k) quad upright(" the dispersion function")
$)

由于场的旋转对称性，色散 D 是一个与 s 无关的量（k 和 R = p/qB 与 s 无关）。

对于坐标系中的第一阶，垂直坐标 y(s)、y’(s) (式（3.17） 在动量偏移的影响下不变，水平轨迹角 x’(s) (式（3.16） 也不变（圆形轨道是同心的，图 3.12），而 x(s) 满足

#eqn("3.21", $
x ( s thin p_0 + Delta p ) = x ( s thin p_0 ) + Delta p frac(partial x, partial p)|_(s thin p_0) = x ( s thin p_o ) + D frac(Delta p, p_0)
$)

#fig("3.12", [A 位置的平衡半径为$R_0$，动量为$p_0$，刚度为$B_0 R_0$。 B 处的平衡半径为 R，动量为 p，刚度为 BR], "figures/fig_3_11.jpg", width: 86%)

轨道和公转周期延长

A $delta p$ 动量抵消导致 (式（3.20）

#eqn("3.22", $
frac(delta upright("cal")(C), upright("cal")(C)) = frac(delta R, R) = frac(delta x, R) = alpha frac(delta p, p) quad upright("with") quad alpha = frac(1, 1 + k) = 1 / nu_R^2
$)

与 $alpha$ 动量压缩，正量：轨道长度随动量增加。代入$frac(delta beta, beta) = 1 / gamma^2 frac(delta p, p)$，转周期变化$T_(upright("rev")) = upright("cal")(C) / beta c$随动量写入

#eqn("3.23", $
frac(delta T_(upright("rev")), T_(upright("rev"))) = frac(delta upright("cal")(C), C) - frac(delta beta, beta) = (alpha - 1 / gamma^2) frac(delta p, p)
$)

给定$- 1 < k < 0$和$gamma gt.tilde 1$，则得出$alpha - 1 / gamma^2 > 0$：公转周期随着能量的增加而增加，半径的增加快于速度的增加。

#heading(level: 3, outlined: true, bookmarked: true)[3.2.3　准等时共振加速]

加速离子的能量W（在经典回旋加速器的非相对论能量域）满足频率依赖性

#eqn("3.24", $
W = 1 / 2 m v^2 = 1 / 2 m (2 pi R f_(upright("rev")))^2 = 1 / 2 m (2 pi R f_(upright("rf")) / h)^2
$)

顺便观察一下：给定回旋加速器尺寸（半径 R），$f_(upright("rf"))$ 和 h 设置加速范围的限制。旋转频率随着能量的增加而降低，并且与振荡电压$f_(upright("rf")) = h f_(upright("rev"))$同步的条件仅在$omega_(upright("rf")) = q B / m$的特定半径处满足（图3.13-左）。离子到达间隙时 RF 的异相$Delta phi.alt$ 逐圈累积，在第一阶段减小（朝向图 3.13 右侧的较低电压），然后增加回$phi.alt = pi / 2$，并进一步朝向$pi$。超过$phi.alt = pi$，射频电压正在减速。

#fig("3.13", [左：某一点的同步条件草图（假设 h = 1）。右：加速周期内能量增益$Delta W = q hat(V) sin phi.alt$的同相跨度（式（3.2））], "figures/fig_3_12.jpg", width: 86%)

两个间隙通道之间的 $omega_(upright("rev"))$ 常数，微分 $phi.alt ( t )$ （式（3.2） 产生 $dot(phi.alt) = omega_(upright("rf")) - omega_(upright("rev"))$。另一方面，在两个间隙通道之间，$Delta phi.alt = dot(phi.alt) Delta T = dot(phi.alt) T_(upright("rev")) / 2 = dot(phi.alt) frac(pi R, v)$，产生的相移

#eqn("3.25", $
upright("half-turn ") Delta phi.alt = pi (frac(omega_(upright("rf")), omega_(upright("rev")) ( R )) - 1) = pi (frac(m omega_(upright("rf")), q B ( R )) - 1)
$)

因此，异相是一个接一个间隙的累积效应。因此，经典回旋加速器需要快速加速（匝数少），这意味着高电压（数十至数百千伏）。正如预期的那样，在 $omega_(upright("rf"))$ 和 B 恒定的情况下，$phi.alt$ 在达到精确等时性的$omega_(upright("rf")) = omega_(upright("rev")) = q B / m$ 处呈现最小值 ($dot(phi.alt) = 0$)（图 3.13）。 $phi.alt$ 的上限由条件$Delta W > 0$：加速度设定。

回旋加速器方程确定可实现的能量范围，具体取决于注入能量 $E_i$、注入时的 RF 相位 $phi.alt_i$、RF 频率 $omega_(upright("rf"))$ 和间隙电压 $hat(V)$。它写道\[12\]

#eqn("3.26", $
cos phi.alt = cos phi.alt_i + pi [1 - omega_(upright("rf")) / omega_(upright("rev")) frac(E + E_i, 2 M)] frac(E - E_i, q hat(V))
$)

式（3.26） 如图 3.14 所示，用于注入$phi.alt_i$ 时的峰值电压和相位的各种值。 $M thin [ upright("eV/c")^2 ]$和$E thin [ upright("eV") ]$分别为静止质量和相对论能量，$q hat(V)$以电子伏特表示，下标i表示注入参数。

#fig("3.14", [回旋加速器方程图（式（3.26），针对三种不同的加速电压：100、200 和 400 kV/间隙（分别为方形、圆形和三角形标记）。导致$- 1 < cos phi.alt ( E ) < 1$、$forall E$ 的唯一设置允许完全加速至最高能量。例如，$phi.alt_i = pi / 4$ 在注入时不起作用（上三条曲线） $phi.alt_i = 3 pi / 4$ 工作（下三条曲线），电压低至 100 kV/间隙。], "figures/fig_3_13.jpg", width: 86%)

#heading(level: 3, outlined: true, bookmarked: true)[3.2.4　束流引出]

从 $R = p / q B$ 并假设 $B ( R ) approx$ 常数（这是合法的，因为 k 通常很小），在非相对论近似 ($W lt.double M$, $W = p^2 / 2 M$) 中，得到

#eqn("3.27", $
frac(d R, R) = 1 / 2 frac(d W, W)
$)

积分产量

#eqn("3.28", $
R^2 = R_i^2 W / W_i
$)

与 $R_i$、$W_i$ 初始条件。由式（3.27）和3.28，假设$W_i lt.double W$和恒定加速度dW，使得$W = n thin d W$经过n圈后，得到标度定律

#eqn("3.29", $
R prop sqrt(n) thin #h(2em) d R prop R / W prop 1 / R prop d W thin #h(2em) frac(d R, d n) = frac(R, 2 n)
$)

匝距dR与每匝能量增益成正比，与轨道半径成反比。

连续匝之间的径向距离随着能量的增加而减小，趋向于零（图 3.15），最终导致插入提取隔片的间距不足。

轨道调制

考虑在参考轨道附近注入回旋加速器中的离子束，并具有一些 $( x_0 thin x'_0 )$ 条件，并假设缓慢加速。当加速时，束团围绕平衡轨道进行振荡运动（式（3.16））。在提取隔膜处观察到，这种振荡调节束团到局部平衡轨道的距离，根据匝数向外或向内移动，从而调节加速匝之间的距离。可以利用这种效应，从而增加最后两匝之间的间隔，从而提高提取效率\[9\]。

#fig("3.15", [连续匝之间的径向距离随着能量的增加而减小，与轨道半径成反比。这里的红色和蓝色部分表示加速差距], "figures/fig_3_14.jpg", width: 86%)

#heading(level: 3, outlined: true, bookmarked: true)[3.2.5　自旋舞]

“自旋运动的大部分物理原理可以使用最简单的存储环模型来说明，该模型由均匀的水平弯曲且没有直线部分组成”\[13\]。

通过这个陈述，本章初步介绍了磁场中的自旋运动。此外，事实证明，回旋加速器恰好是第一个加速偏振束流的圆形机器（偏振束流的第一次加速发生在 20 世纪 60 年代早期，在电压发生器上使用静电柱，当时偏振质子和氘核源开始运行 \[14\]）。

回旋加速器偶极子的磁场$bold("B")$ 对离子的自旋角动量$bold("S")$ 施加扭矩，使其按照 Thomas-BMT 微分方程进动 \[15\]

#eqn("3.30", $
frac(d bold("S"), d t) = bold("S") thin times underbrace(q / m thin [( 1 + G ) bold("B")_parallel + ( 1 + G gamma ) bold("B")_tack.t], upright(bold(omega))_(upright("sp")))
$)

其中 t 是时间； $upright(bold(omega))_(upright("sp"))$ 进动矢量：$bold("B")$ 的$bold("B")_parallel$ 和$bold("B")_tack.t$ 分量的组合，分别与离子速度矢量平行和正交。 G 是旋磁异常，

G = 1.7928474 (质子), –0.178 (Li), –0.143 (氘核), –4.184 ($""^3$He) ... 此方程中的$bold("S")$ 位于离子静止坐标系中，所有其他量均位于实验室坐标系中。

如果离子在偶极子的中平面$bold("B")_(upright(parallel)) = 0$ 中移动，则进动轴平行于磁场矢量$bold("B")_y$，因此$upright(bold(omega))_(upright("sp")) = q / m thin ( 1 + G gamma ) bold("B")_y$。轨迹弧$upright("cal")(L)$上的自旋进动角为

#eqn("3.31", $
theta_(upright("sp") thin thin L a b) = 1 / v integral_(( upright("cal")(L) )) omega_(upright("sp")) thin d s = ( 1 + G gamma ) frac(integral_(( upright("cal")(L) )) B thin d s, B R) = ( 1 + G gamma ) alpha
$)

和 $alpha$ 速度矢量进动（图 3.16）。移动坐标系中的进动角（后者沿$upright("cal")(L)$旋转角度$alpha$）为

#eqn("3.32", $
theta_(upright("sp")) = G gamma alpha
$)

因此围绕回旋加速器的每个离子轨道的$2 pi$ 自旋进动数为$G gamma$。通过与波数类比（式（3.18），这定义了“旋转调”）

#eqn("3.33", $
nu_(upright("sp")) = G gamma
$)

#fig("3.16", [恒定场中的自旋和速度矢量进动，分别从$bold("S")$到$bold("S")'$和$bold("v")$到$bold("v")'$。在移动坐标系中，沿圆弧$upright("cal")(L) = R alpha$的自旋进动为$G gamma alpha$，在实验室坐标系中，自旋进动为$( 1 + G gamma ) alpha$], "figures/fig_3_15.jpg", width: 86%)

#heading(level: 2, outlined: true, bookmarked: true)[3.3　练习]

注意：这些模拟的一些输入数据文件可在 ZGOUBI SourceForge 存储库中找到，网址为 https:\//SourceForge.net/p/ZGOUBI/code/HEAD/tree/branches/exemples/book/ZGOUBIMaterial/cyclotron\_classical/

#exer("3.1", [回旋加速器偶极子建模：使用场图])

解答3.1

在本练习中，使用场图模拟回旋加速器偶极子，对离子轨迹进行射线追踪，恢复前面提到的各种光学特性。制作现场地图是练习的第一步。

使用场图的好处在于，它是一种解释奇特的磁体几何形状和场的简单方法，包括场梯度和可能的缺陷。可以使用数学场模型、磁体计算代码或磁测量来生成场图。这里使用第一种方法。 TOSCA\[MOD.MOD1 = 22.1\] 关键字 \[16，参见。 INDEX\] 用于通过地图进行射线追踪。

工作假设：考虑中平面的二维$m ( R thin theta )$极网格划分（图3.17）。它在 (O; X, Y) 框架中定义，并覆盖几十度的角扇区。中平面场图是网格节点处的一组值$B_Z ( R thin theta )$。在射线追踪期间，TOSCA\[MOD.MOD1 = 22.1\] 从 2D 极坐标图 \[16\] 沿 3D 空间 $( R thin theta thin Z )$ 离子轨迹推断场。

#fig("3.17", [极坐标二维场图原理，覆盖$180^compose$ 扇区（在右侧 dee 上方）。网格节点$m ( R thin theta )$径向距离$Delta R$，方位角$Delta theta$。该地图使用两次来覆盖此处绘制的 $360^compose$ 回旋加速器偶极子，同时允许在两个 de 之间插入加速间隙], "figures/fig_3_16.jpg", width: 86%)

(a) 构建$180^compose$ 中平面场$B_Z ( R thin theta )$ 的二维图，适合模拟回旋加速器中的场，如图 3.1 所示。使用以下两种方法之一：（i）编写独立程序，或（ii）使用ZGOUBI及其分析场模型DIPOLE，以及关键字OPTIONS\[CONSTY = ON\] \[16，参见。指数\]。

此外：使用均匀网格（图 3.17），覆盖从 Rmin = 1 到 Rmax = 76 cm，径向增量为 $Delta R = 0.5$ cm，方位增量为 $Delta theta = 0.5 thin upright("[cm]") / R_0$，以及 $R_0$ 一些参考半径（例如 50 cm，考虑到后续练习），以及恒定的轴向场 $B_Z = 5$ kG。 TOSCA\[MOD.MOD1 = 22.1\] 读取的场映射数据的适当 6 列格式如下： $R cos theta thin Z thin R sin theta thin B Y thin B Z thin B X$，其中 $theta$ 首先变化，R 第二变化； Z 是垂直方向（垂直于地图网格），在本例中为 $Z equiv 0$。请注意，TOSCA 的正常运行要求场图以以下数值行开头： Rmin \[cm\] $Delta R$ \[cm\] $Delta theta$ \[deg\] Z \[cm\]

生成$B_Z ( R thin theta )$ 场地图内容的图表。

(b) 射线追踪一些以偶极子中心为中心的同心圆形中面轨迹，范围在 $10 lt.eq R lt.eq 80$ cm 内。在 (O; X, Y) 实验室框架中生成这些同心轨迹的图表。

初始坐标可以使用 OBJET 定义，逐步射线追踪过程中沿着轨迹的粒子坐标可以通过在 TOSCA 下设置 IL = 2 记录在 ZGOUBI.plt 中。为了找到对应于特定动量的拉莫尔半径，可以使用匹配过程FIT。为了对一系列不同的动量重复后者，可以使用 REBELOTE\[IOPT = 1\]。

解释为什么可以将射线追踪推到场图的 76 厘米径向范围之外。

(c) 计算轨道半径 R 和公转周期 $T_(upright("rev"))$ 作为动能 W 或刚度 BR 的函数。制作一个图表，包括用于比较$T_(upright("rev"))$ 的理论依赖性。

(d) 检查网格密度（$Delta R$和$Delta theta$值的选择，即节点数$N_theta times N_R = ( 1 + frac(180^compose, Delta theta) ) times ( 1 + frac(80 thin upright("cm"), Delta R) )$）对轨迹和飞行时间计算精度的影响。

(e) 通过在 200 keV 和 5 MeV（质子）下考虑小 $Delta s = 1$ cm 和大 $Delta s = 10$ cm，检查积分步长对轨迹和飞行时间计算精度的影响，并与理论进行比较。

(f) 考虑一个周期轨道，因此在对一圈运动进行逐步积分后，其半径 R 应保持不变。然而，数值积分步长$Delta s$的大小对半径的最终值有影响：

对于两种不同的情况，200 keV（小轨道）和 5 MeV（较大轨道），提供一圈后相对误差 $delta R / R$ 对积分步长 $Delta s$ 的依赖关系图（考虑一定范围内的一系列 $Delta s$ 值） $Delta s : 0.1 thin upright("mm") arrow.r 20$厘米）。 REBELOTE\[IOPT = 1\] do-loop 可用于使用不同的 $Delta s$ 重复一轮射线追踪。

#exer("3.2", [回旋加速器偶极子建模：使用解析场模型])

解答3.2

此练习类似于练习 3.1，但使用分析建模 DIPOLE，而不是场图。 DIPOLE 提供投影$m ( R thin theta thin Z = 0 )$ 离子位置（图 3.18）处的 Z 平行中平面场$bold("B") ( R thin theta thin Z = 0 ) equiv bold("B")_Z ( R thin theta thin Z = 0 )$，而粒子位置处的 通过外推获得。

#fig("3.18", [DIPOLE 提供 m 处中位平面场的值 $B_Z ( m )$，即粒子位置 $M ( R thin theta thin Z )$ 在中位平面中的投影。 $bold("B") ( R thin theta thin Z )$ 通过外推得到], "figures/fig_3_17.jpg", width: 86%)

(a) 模拟$180^compose$扇形偶极子； DIPOLE 需要参考半径 \[16, 式（6.3.19）–6.3.21\]，此处注明$R_0$；为了与其他练习保持一致，建议取$R_0 = 50$厘米。取恒定轴向磁场$B_Z = 5$ kG。

解释在 DIPOLE 中定义场模拟的各种数据：几何形状、$R_0$ 的作用、场和场索引、边缘场、积分步长等。

生成$B_Z ( R thin theta )$ 的图表。

(b) 重复练习 3.1的问题(b)。

(c) 重复练习 3.1的问题(c)。

(d) 如练习 3.1的问题(e)，检查积分步长对轨迹和飞行时间计算精度的影响。

重复练习 3.1的问题(f)。

(e) 从两个系列的结果（练习 3.1 和当前结果）中，评论两种方法（场图与解析场模型）的各种优缺点。

#exer("3.3", [共振加速度])

解答3.3

在前面的练习的基础上，使用场图（TOSCA）或场分析模型（DIPOLE），在两个二极管之间引入正弦电压，峰值为100 kV。假设离子运动不依赖于 RF 相位：通过间隙的升压在所有通道中都是相同的，请使用 CAVITE\[IOPT = 3\] \[16，参见.索引\] 为此。请注意，使用 CAVITE 需要事先指定离子种类和数据，这是计算能量提升所必需的 (式（3.2）.

(a) 以初始动能 20 keV 加速质子，最高可达 5 MeV，谐波 h = 1。在实验室框架中生成加速轨迹图。

(b) 提供质子动量 p 和总能量 E 作为其动能的函数的图，这两个图都来自该数值实验（射线追踪数据可以使用 FAISTORE 存储）和理论，全部在同一张图上。

(c) 提供归一化速度 $beta = v / c$ 作为动能函数的图，包括数值和理论，在后一种情况下包括经典和相对论。

(d) 提供速度 $Delta beta / beta$ 和轨道长度 $Delta upright("cal")(C) / upright("cal")(C)$ 的相对变化图，作为动能的函数，包括数值和理论。从它们的演化中可以得出结论：飞行时间随着能量的增加而增加。

(e) 重复前面的问题，假设谐波 h=3 RF 频率。

#exer("3.4", [自旋舞])

解3.4

回旋加速器建模可以无差别地使用练习 3.1或3.2技术（即场图或分析场模型）。

(a) 添加自旋传输，使用 SPNTRK \[16，cf.指数\]。生成模拟列表 (ZGOUBI.res)，包括旋转结果。

注意：这里 PARTICUL 是必要的，对于自旋运动方程（需要求解式（3.30） \[16, 第 2 节\]。SPNPRT 可用于在 ZGOUBI.res 中列出局部自旋坐标（按照 FAISCEAU 列出局部粒子坐标的方式）。

(b) 考虑质子情况，取初始自旋纵向，计算一转内的自旋进动，作为 12 keV$arrow.r$5 MeV 范围内能量的函数。给出与理论的图形比较。

FAISTORE 可用于在 ZGOUBI.fai 样式输出文件中存储本地粒子数据，其中包括自旋坐标。 IL = 2 \[16，参见。 INDEX\]（在 DIPOLE 或 TOSCA 下，无论使用哪种建模）可用于在逐步积分过程中将粒子和自旋运动数据打印到 ZGOUBI.plt。

(c) 注入具有纵向初始自旋$bold("S")_i$的质子。给出绕环几圈的纵向旋转分量值作为方位角函数的图形。从该计算中推导出自旋调谐。对几种不同的能量重复上述步骤。

将 FAISCEAU 和 SPNPRT 命令放在第一个偶极扇区之后，并使用它们在第一次通过第一个扇区之后检查自旋旋转及其与粒子旋转的关系。

(d) 自旋舞蹈：这里假设输入数据文件光学序列模拟完整的旋转。以与水平面成一定角度的方式注入初始旋转（这是为了获得非零垂直分量），在环上旋转几圈，生成自旋舞蹈的 3D 动画。

(e) 对另外两个离子重复问题 (b–d)：氘核（自旋进动速度慢得多）、$""^3 H e^(2 +)$（自旋进动速度快得多）。

#exer("3.5", [同步自旋力矩])

解答3.5

同步旋转踢叠加在轨道运动上。完整回旋加速器的输入数据文件被视为问题练习 3.4(d)，例如六个60$""^compose$偶极子，或两个180$""^compose$偶极子。

在光学序列的末尾（即围绕回旋加速器的一圈轨道之后）插入绕纵轴几度的局部自旋旋转。为此可以使用 SPINR，而不是局部磁场，以避免任何轨道效应。在各自的平衡轨道上追踪 4 个粒子，能量分别为 0.2、108.412、118.878 和 160.746 MeV。

绘制垂直自旋分量 $S_y$ 沿圆形轨道的运动图。

绘制球体上自旋矢量运动的图。

#exer("3.6", [弱聚焦])

解答3.6

(a) 考虑如早期练习中那样的 60$""^compose$ 扇区（构建场图并使用 TOSCA，如练习 3.1 中，或使用 DIPOLE，如练习 3.2 中），构造考虑非零径向指数 k 的扇区，以便引入轴向聚焦，例如$k = - 0.03$，假设参考半径为$R_0$，参考能量为200 keV（需要$R_0$和$B_0$来定义索引k，式（3.11）。射线追踪200 keV 参考轨道，将其绘制在实验室框架中：确保其结果符合预期，即半径恒定，最终角度和初始角度为零。

(b) 使用 FIT\[2\]，根据覆盖 20 keV 至 5 MeV 的 BR 范围内的射线追踪，找到并绘制轨道刚度 BR(R) 的半径依赖性；叠加理论曲线。 REBELOTE\[IOPT = 1\] 可用于执行扫描。

(c) 生成 1 MeV 质子在几圈内的近轴运动图（在 TOSCA 或 DIPOLE 下使用 IL = 2，以在 ZGOUBI.plt 中逐步记录粒子和场数据）。通过比较几个不同指数值（包括接近 –1 和接近 0）的轨迹来检查聚焦强度的效果。

(d) 绘制离子沿着这些轨迹所经历的磁场图。

#exer("3.7", [等时性丢失])

解3.7

在公共图形上比较场指数值$k approx - 0.95 thin - 0.5 thin - 0.03 thin 0$ 的旋转周期$T_(upright("rev")) ( R )$。 练习 3.6的扫描方法，基于REBELOTE\[IOPT=1\]，前面是FIT\[2\]，可以参考。

#exer("3.8", [离子轨迹])

解3.8

在此练习中计算单个离子轨迹。可以无差别地使用 DIPOLE 或 TOSCA 磁场建模。以 $B_0 = 5$ kG 为例，参考 $R_0$ 200 keV 半径。这里没有加速，离子以恒定能量围绕回旋加速器旋转。

(a) 生成具有刚性 $B R ( R_0 )$ 和近轴运动的离子绕回旋加速器旋转几圈的水平 x(s) 和垂直 y(s) 轨迹坐标图。根据匝数，给出波数的估计。检查与预期的$nu_R ( k )$、$nu_y ( k )$值（式（3.18））是否一致。

(b) 现在考虑回旋加速器中的质子，远离参考能量 $E ( R_0 )$，例如 1 MeV 和 5 MeV。波数随能量变化：通过跟踪计算 k(E) 并检查与理论的一致性。

(c) 考虑一个质子，200 keV 能量，将射线追踪中的 x(s) 与其来自 式（3.16） 的值之间的差异绘制为 s 的函数。与 式（3.17） 相比，y(s) 相同。 IL = 2 可用于在 ZGOUBI.plt 中存储 DIPOLE 上的逐步粒子坐标。

(d) 对 200 keV−5 MeV 能量区间的波数进行扫描，使用 OBJET\[KOBJ = 5\] 和 MATRIX\[IORD = 1, IFOC = 11\] 或 OBJET\[KOBJ = 6\] 和 MATRIX\[IORD = 2, IFOC = 11\] 计算，并使用 REBELOTE\[IOPT = 1\] 进行重复一系列能量值的矩阵。

#exer("3.9", [加速间隙处的射频相位])

解3.9

考虑练习 3.6 的回旋加速器模型：场指数 $k = - 0.03$ 定义于 $R_0 = 50$ cm，场 $B_0 = 5$ kG 在该半径上，两个角度，双倍加速间隙。

将质子从 1 MeV 加速到 5 MeV：获得间隙处的逐匝相移；使用CAVITE\[IOPT=7\]来模拟加速度。将如此得到的$upright("half-turn ") Delta phi.alt$与理论期望(式（3.25）)进行比较。生成与图3.13相似的图B(R)和$Delta W ( phi.alt )$。

加速多圈，观察粒子减速。

#exer("3.10", [回旋加速器方程])

解答3.10

练习 3.3 的回旋加速器模型考虑：两个角，双加速间隙，均匀场$B = 5$ kG，这里不需要场梯度（无垂直运动）。

(a) 设置输入数据文件，用于模拟 0.2 到 20 MeV 的质子加速度。特别是，假设$cos ( phi.alt )$在$W_m = 10$ MeV处达到最大值；在$W_m$处找到$d ( cos phi.alt ) / d W = 0$的射频电压频率。

(b) 从模拟和理论中给出能量-相位关系图（式（3.26），对于$phi.alt_i = frac(3 pi, 4) thin pi / 2 thin pi / 4$）。

#exer("3.11", [回旋萃取])

解3.11

(a) 首先考虑质子在均匀场$B = 5$ kG 中的加速（场假设如练习 3.3）。 RF 相位被忽略：CAVITE\[IOPT = 3\] 可用于加速。采用 100 kV 间隙电压。

计算匝间距离 $Delta R$，作为匝数和能量的函数，范围为 $E : 0.02 arrow.r 5$ MeV。以图形方式与理论预期进行比较。

(b) 假设束流具有高斯动量分布和均方根动量分布$delta p / p = 10^(- 3)$。提取隔片放置在两个连续圈之间的中间，提供提取时束流损失百分比与提取圈数的函数关系的图表。 COLLIMA 可用于该模拟和颗粒计数，它还允许可能的隔膜厚度。

(c) 重复 (a) 和 (b)，考虑具有索引的场：以 $B_0 = 5$ kG 和 $k = - 0.03$ 在 $R_0 = R ( 0.2 thin upright("MeV") ) = 12.924888$ cm 处为例。

(d) 研究注入条件$( Y_i thin T_i )$ 对匝间距离调制的影响。

尝试并在数值上确认，在缓慢加速的情况下，初始 $| T_i | = | frac(x_0 nu_R, R) |$ 的振荡最小化（文献\[9，第 133 页\]之后）。

#exer("3.12", [6 维偏振束的加速和提取])

解3.12

考虑练习 3.10a的回旋加速器模拟假设；帐户或$k = - 0.02$场指数。

添加一条短的“高能”提取线，例如 1 m，在光学序列中的 REBELOTE 之后，以“Beam\_Dump”标记结束。

(a) 使用以下初始参数创建 1,000 个离子束：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [随机高斯横向相空间密度，以平衡轨道为中心，以 3 sigma 截断，归一化 rms 发射度 $epsilon_Y = epsilon_Z = 1 thin pi mu$m，两个发射度均与 0.2 MeV 轨道光学相匹配，],
    [•], [均匀束团动量密度$0.2 times ( 1 - 10^(- 3) ) lt.eq p lt.eq 0.2 times ( 1 + 10^(- 3) )$ MeV，与色散匹配，即(式（3.21），$Delta x = D frac(Delta p, p)$，],
    [•], [随机均匀纵向分布$- 0.5 lt.eq s lt.eq 0.5 thin$mm，注意：创建此对象的两种方法是，（i）使用MCOBJET\[KOBJ = 3\]生成随机分布，或（ii）使用OBJET\[KOBJ = 3\]读取外部粒子坐标文件。添加旋转跟踪请求（SPNTRK），所有初始旋转垂直于弯曲平面。生成与 200 keV 周期性光学相匹配的三个初始二维相空间图：(Y, T)、(Z, P)、($delta l$、$delta p / p$)。提供Y、Z、dp/p、$delta l$和$S_Z$直方图（可以使用HISTO），检查分布参数。],
  )
]

(b) 使用以下 RF 条件将该偏振束加速至 20 MeV：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [200 kV 峰值电压，],
    [•], [射频谐波 1，],
    [•], [初始射频阶段$phi.alt_i = 3 pi / 4$。绘制在萃取管线下游观察到的三相空间图。提供 Y、Z、dp/p、$delta l$ 和 $S_Z$ 直方图。将分布参数与初始值进行比较。是什么导致自旋偏离垂直方向？],
  )
]

#heading(level: 2, outlined: true, bookmarked: true)[3.4　本章习题解答]

#tabimg("3.1", [一个 Fortran 程序，可生成 $180^compose$ 中平面场图。该角度以及场幅度可以改变，可以添加场索引。该程序可以按原样编译和运行。它生成的场图记录在geneSectorMap.out中], "figures/tab_3_0.jpg", width: 90%)

#exer("3.1", [回旋加速器偶极子建模：使用场图])

(a) 经典回旋加速器磁体的$180^compose$扇区的场图。

这里保留第一个选项：一个 Fortran 程序，geneSectorMap.f，如表 3.1 所示。构造所需的场分布图$B_Z ( R thin theta )$，随后通过使用关键字 TOSCA \[16，查找索引\] 进行读取和射线追踪。

关于第二个选项：使用分析模型 DIPOLE 与关键字 OPTIONS\[CONSTY = ON\] 一起构建场映射，示例可以在 FFAG 章节练习（第 10 章）中找到。

#fig("3.19", [TOSCA 使用的原理 2-D 场地图网格和 (O; X, Y) 坐标系。 A、B：(X、Y)平面内的笛卡尔网格，分别为9点和25点插值网格的情况；网格增量为$Delta X$和$Delta Y$。 C：极坐标网格和增量$Delta R$和$Delta alpha$（文中的$Delta theta$），以及沿半径为$R_M$的参考弧移动的(O; X, Y)框架。粒子位置处的场是根据最近的 $3 times 3$ 或 $5 times 5$ 节点处的值进行插值的], "figures/fig_3_18.jpg", width: 86%)

保留极坐标网格（图 3.19），而不是笛卡尔网格，与回旋加速器磁体对称性一致。该程序可以编译（gfortran -ogeneSectorMapgeneSectorMap.f 将提供可执行文件geneSectorMap）并按原样运行。场图保存在名称geneSectorMap.out下，预期内容的摘录如表3.2所示。该名称出现在该模拟的 ZGOUBI 输入数据文件的 TOSCA 下（表 3.3）。 图 3.20 显示了 $180^compose$ 方位角范围内的场（使用 gnuplot 脚本，表 3.2 底部）。

#tabimg("3.2", [场映射文件geneSectorMap.out 的前几行和最后几行。该文件以 8 行标题开头，其中第一行由 ZGOUBI 有效使用（以下 7 行未使用）并按顺序指示：地图网格的最小半径 Rmi、径向增量 dR、方位角增量 dA、轴向增量 dZ（在二维场地图的当前情况下为空且未使用），单位分别为 cm、cm、度、cm。附加的 7 行为用户提供有关在geneSectorMap.f 执行中使用的或由其产生的数值的各种指示。特别是第 5 行中的前 5 个数字数据将在 TOSCA 关键字下的 ZGOUBI 输入数据文件中报告。文件的其余部分由 8 列组成，前三列给出节点坐标，接下来的三列给出该节点的场分量值，最后两列是（方位角和径向）节点编号，在本例中从 (1, 1) 到 (315, 151)], "figures/tab_3_1.jpg", width: 90%)

#tabimg("3.3", [模拟输入数据文件FieldMapSector.inc：它被设置为允许通过计算以地图中心为中心的三个圆形轨迹来对场图geneSectorMap.out（由Fortran 程序geneSectorMap 生成，表3.1）进行初步测试。该文件还定义了标签之间的 INCLUDE 段（LABEL1 类型 \[16, 第 7.7 节\]）\#S\_halfDipole 和 \#E\_halfDipole], "figures/tab_3_2.jpg", width: 90%)

请注意以下事项：

(i) 场图方位角范围（在geneSectorMap中设置为$180^compose$）可以更改，例如模拟60度扇区；

(ii) 场是垂直的，即偶极磁体的中平面场。在此练习中，场在整个地图网格中保持不变，$forall R thin forall theta$，而在接下来的练习中，将引入聚焦索引，这将使$B_Z equiv B_Z ( R )$成为依赖于R的量（在解决托马斯聚焦和等时回旋加速器的第 4 章中，练习将进一步诉诸$B_Z equiv B_Z ( R thin theta )$， R- 和 $theta$ 相关数量）。

使用表 3.3 的示例可以轻松测试该场图，该示例在以场图中心为中心的圆形轨迹上跟踪 $E_k = 0.12 thin 0.2$ 和 5.52 MeV 质子。轨迹半径分别为 $R = 10.011 thin 12.924$ 和 67.998 cm（表 3.3），已预先确定

#eqn("3.34", $
upright("Rigidity ") B rho = B_0 times R quad upright("and") quad B rho = p / c = sqrt(E_k ( E_k + 2 thin M )) / c
$)

与 $B_0 = 0.5$ T (表 3.1) 和 $M = 938.272 upright(thin) M e V / c^2$ 质子质量。

此粒子射线追踪的光学序列使用以下关键字：

(i) OBJET 定义（任意）参考刚度和初始粒子坐标

(ii) TOSCA，通过读取场图和射线追踪（以及 TOSCA 的“IL = 2”标志将逐步粒子数据存储到 ZGOUBI.plt）

(iii) FAISCEAU 打印 ZGOUBI.res 执行列表中的粒子坐标

(iv) 射线追踪完成后运行 gnuplot 脚本（表 3.3）的系统

(v) MARKER，定义两个特定的“LABEL\_1”类型标签\[16，查找索引\]（\#S\_halfDipole 和 \#E\_halfDipole），在后续练习中与 INCLUDE 一起使用。

由表 3.3 的数据文件得出的 dee 中的三个圆形轨迹如图 3.20 所示。检查 ZGOUBI.res 执行列表可以发现 FAISCEAU 下的 D、Y、T、Z、P、S 粒子坐标，在回旋加速器中转动一圈后，在 OBJET（左）和当前（右）处（不变，因为轨迹形成闭合轨道）：

#codefig("figures/fig_3_19.jpg", width: 90%)

#fig("3.20", [左：180 度扇区、76 厘米径向范围内的恒定磁场图。右图：使用该场图计算的三个圆形轨迹，分别为 0.12、0.2 和 5.52 MeV], "figures/fig_3_20.jpg", width: 86%)

#tabimg("3.4", [模拟输入数据文件：寻找一系列不同动量下的回旋加速器闭合轨道的光学序列。 INCLUDE 将表 3.3 序列的 \#S\_halfDipole 插入到 \#E\_halfDipole TOSCA 段], "figures/tab_3_3.jpg", width: 90%)

(b) 中平面内的同心轨迹。

本练习的光学序列如表 3.4 所示。与之前的序列（表 3.3）相比，（i）TOSCA 段已被替换为 INCLUDE，仅仅是为了使该模拟的输入数据文件更短，并且（ii）引入了其他关键字，包括

– FIT，找到特定动量的圆形轨道，

– FAISCEAU，一种检查局部粒子坐标的方法，

– REBELOTE，它重复序列的执行（REBELOTE 将执行指针发送回数据文件的顶部）以获得 REBELOTE 本身定义的新动量值（之前）。

#fig("3.21", [回旋加速器中平面的圆形轨迹，以场图中心为中心。根据假设，最外层轨道位于 R = 80 cm，因此$B R = B_0 times R = 0.4$ T m，$E_k = 7.632$ MeV。这些逐步的$( R thin theta )$数据是从ZGOUBI.plt中读取的，ZGOUBI极坐标系命名法中的坐标（Y，X）（第 8.3 节\[16\]）], "figures/fig_3_21.jpg", width: 86%)

为了计算并绘制轨迹（图 3.21），ZGOUBI 进行如下操作：搜索 \[10, 80\] cm 范围内一系列不同半径的轨道圆，使用 FIT 找到合适的动量。 REBELOTE 用于在一系列不同的 R 值上重复拟合；在重复之前，REBELOTE 修改 OBJET 中的初始粒子坐标 $Y_0$。由于 TOSCA 关键字下的 IL = 2，在 FIT 之前的第一遍以及 FIT 完成后的最后一遍，通过偶极场的逐步粒子数据被记录在 ZGOUBI.plt 中。这里的一个关键点是：ZGOUBI.plt（\[16\]，第 8.3 节）第 51 列中记录的标志 FITLST 在最后一次传递时被设置为 1（最后一次传递在 FIT 执行完成后并使用更新的 FIT 变量值）。

在 ZGOUBI 输入数据文件的底部，SYSTEM 命令通过执行 gnuplot 脚本生成离子轨迹图（表 3.4 的底部）。请注意 FITLST 上的测试，它允许选择 FIT 完成后的最后一次通过。图形结果如图 3.21 所示。

之所以可以将射线追踪推到 76 厘米半径场地图范围之外而不损失精度，是因为场是恒定的。因此，参考使用的多项式插值技术\[16，第 1.4 节\]，从地图中进行外推将使场值保持不变。

(c) 轨道半径和飞行时间的能量和刚度依赖性。

轨道半径 R 和公转时间 $T_(upright("rev"))$ 作为动能 $E_k$ 和刚度 BR 的函数通过与练习 (b) 类似的扫描获得。结果如图3.22所示。

可以观察到旋转周期随着能量的缓慢增加，这是由于质量的增加。

#fig("3.22", [轨道半径 R 和公转周期 $T_(upright("rev"))$ 的数值（标记）和理论（实线）值与动能（顶部刻度）和刚度（底部刻度）。这里的网格密度是$N_theta times N_R = 315 times 151$。积分步长为$Delta s = 1$ cm，因此确保收敛结果（到$Delta R / R$和$Delta T_(upright("rev")) / T_(upright("rev")) < 10^(- 6)$）], "figures/fig_3_22.jpg", width: 86%)

请注意，这些结果针对步长而收敛，达到高精度（参见 (d)），因为其值足够小，即 $Delta s = 1$ cm。例如，这对应于图 3.21 中 120 keV、$R = 12.9$ cm 较小半径轨迹的 80 步来完成一转。

(d) 数值收敛：网格密度。

这个问题涉及运动微分方程 \[16, 式（1.2.1）\] 的解的数值收敛性对网格密度的依赖性。

(b) 中用于生成场图（表 3.1）的程序被修改为构造具有各种径向和方位网格密度的 $B_Z ( R thin theta )$ 场图。更改这些只需修改表 3.1 程序中的量 dR（半径增量$Delta R$）和$R thin d A$（R 乘以方位角增量$Delta theta$）即可。如此为各种(dR、RdA)对生成的场图geneSectorMap.out可以以不同的名称保存并单独使用。

表 3.5 显示了在$60^compose$ 扇区被$N_theta times N_R = frac(60^compose, Delta theta) times frac(75 thin upright("cm"), Delta R) = 360^compose / 120^compose times frac(75 thin upright("cm"), 37.5 upright("cm")) = 3 times 3$ 节点覆盖的情况下，完整的 9 行 TOSCA 场图。现在需要六个扇区来覆盖完整的回旋加速器偶极子：ZGOUBI 输入数据需要相应更改，即声明 TOSCA（可能通过 INCLUDE）六次，而不是在 180$""^compose$ 扇区的情况下仅声明两次。

#tabimg("3.5", [$60^compose$ 恒定场扇区的场映射。场映射已完成，节点数尽可能少为$N_theta times N_R = 3 times 3 = 9$。表头第一行是ZGOUBI使用的（后面7行不使用），即地图中半径的最小值、半径增量、方位角增量、垂直增量（此处为空，因为这是单张中平面地图）], "figures/tab_3_4.jpg", width: 90%)

#fig("3.23", [收敛性与网格密度和步长的关系：轨道半径 R（左轴）和公转周期 $T_(upright("rev"))$（右轴）与动能（顶部比例）和刚度（底部比例）的关系图。实心标记用于$Delta s = 1$ cm 和$N_theta times N_R = 3 times 3$ 节点网格，大空心圆圈用于$Delta s = 10$ cm 和$N_theta times N_R = 106 times 151$ 节点网格。实线来自理论，显示在 $3 times 3$ 节点和 $Delta s = 1$ cm 情况下的收敛], "figures/fig_3_23.jpg", width: 86%)

预期结果：与 $N_theta times N_R = 106 times 151$ 相比，网格减少至$N_theta times N_R = 3 times 3$，但半径和飞行时间应保持不变。图 3.23 显示了两种情况，能量跨度为 $E_k : 0.12 arrow.r 5$ MeV（假设为质子）。没有网格密度影响的原因是场是恒定的。因此，基于泰勒级数的数值积分器中的场导数均为零\[16，第 1.2 节\]：在评估泰勒级数时仅留下$B_Z$，但是$B_Z$是恒定的。因此，当将离子推动$Delta s$步长时，R保持不变，并且累积路径长度（闭合轨道长度）和旋转时间（路径长度除以速度）最终保持不变。注意：在后续练习中，当引入径向场指数以引起垂直聚焦时，这种情况将不再出现。

(e) 数值收敛：积分步长

图 3.23 显示了两种步长大小的情况：$Delta s approx 1$ cm 和$Delta s = 10$ cm。

从图 3.22 可以看出，$Delta s approx 1$ cm 足够小，使得数值积分收敛，与理论预期吻合较好。

R 值的差异似乎很弱，只有在 R 值足够小以至于一转的步数低至 $2 pi R / Delta s approx 2 pi times 14.5 / 10 approx 9$ 的图表比例下才明显。由于步长较大而导致的飞行时间变化相当于相对的$10^(- 3)$。

步长在数值积分中至关重要，原因是从初始位置 $M_0$ 推入$Delta s$ 后，产生新位置向量$bold("R") ( M_1 )$ 和速度向量$bold("v") ( M_1 )$ 的泰勒级数系数是速度的导数向量 \[16, 第 1.2 节\]，如果 $bold("v") ( s )$ 快速变化，则可能会取很大的值。在这种情况下，取太大的 $Delta s$ 值会使高阶项变得显着，并且泰勒级数截断 \[16, 式（1.2.4）\] 对于精度来说是致命的（不管级数收敛半径可能存在的额外问题）。

(f) 数值收敛：$frac(delta R, R) ( Delta s )$

面临的问题如下：

– $delta R ( Delta s ) / R$在逃$Delta s$的增加已在上面解决；

– 一个小的$Delta s$容易导致$delta R ( Delta s ) / R$的增加，因为计算机精度：截断有限位数的数值可能会导致$Delta s$推送导致$bold("R") ( M_1 )$没有变化（位置）和 $bold("u") ( M_1 )$（规范速度）数量 \[16，式（1.2.4）\]。

问题的详细答案，包括图表，留给读者，方法与(e)相同。

#exer("3.2", [回旋加速器偶极子建模：使用解析场模型])

本练习介绍了使用 DIPOLE \[16，查找索引\] 的偶极子分析建模，并将结果与​​练习 3.1 的场图情况进行比较。该练习尚未完全解决，但提供了所需的所有材料，并给出了完成练习的指示。

(a) 分析建模。

DIPOLE 关键字提供了场的解析模型来模拟带有索引的扇形偶极子，即\[16，查找INDEX\]

#eqn("3.35", $
B_Z = upright("cal")(F ( theta )) B_0 [1 + k (frac(R - R_0, R_0)) + k' (frac(R - R_0, R_0))^2 + k'' (frac(R - R_0, R_0))^3]
$)

$R_0$ 是参考半径，$B_0 = B_Z ( R_0 ) |_(upright("cal")(F) equiv 1)$ 是参考场值，k 是场指数，$k' thin k^('')$ 齐次于其相对于 R 的一阶和二阶导数（式（3.11）. $upright("cal")(F ( theta ))$ 是一个方位角形状因子，由边缘场模型定义，在偶极子体中大概取值 1。在本例中，考虑硬边缘场模型，因此

#eqn("3.36", $
upright("cal")(F) = cases(delim: "{", 1 & upright("inside") , 0 & upright("outside")) upright("the") #h(0em) upright("dipole") #h(0em) upright("magnet")
$)

设置 DIPOLE 下的输入数据列表（表 3.6）需要仔细检查图 3.24，其中详细介绍了 DIPOLE 所组成的场区域的全角开口等几何参数，AT；参考角 ACN，允许将有效场边界定位在$omega^(+)$ 和 $omega^(-)$；场和索引； $A C N - omega^(+)$（入口）和$A C N - omega^(-)$（出口）的边缘场区域；楔角等

#tabimg("3.6", [仿真输入数据文件 60degSector.inc：使用 DIPOLE 对偶极磁体进行分析建模。该文件定义了标签（LABEL1 类型 \[16, 第 7.7 节\]）\#S\_60degSectorUnifB 和 \#E\_60degSectorUnifB，用于后续练习中的 INCLUDE。它还使用 REBELOTE 实现了回旋加速器轨道的 60 个样本动量扫描，从 200 keV 到 5 MeV], "figures/tab_3_5.jpg", width: 87.2%)

为方便起见，此处使用 60 度扇区，详细信息见表 3.6（表 3.7 提供了 180 度扇区的定义，以便与现有的三扇区组件进行比较）。

在设置 DIPOLE 数据时，已考虑以下值：

– $R_0 = 50$ cm，任意值（与其他练习一致），大约是偶极子范围的一半，

– $B_0 = B_Z ( R_0 ) = 5$ kG，如上一个练习中所示。顺便请注意，$R_0 = 50$ cm因此对应于$B R = 0.25$ T m，$E_k = 2.988575$ MeV质子动能，

– 暂时径向场索引$k = 0$（恒定场$( R thin theta )$），

– $upright("cal")(F)$ (式（3.36）) 的硬边场模型。例如，以这种方式，两个连续的 60 度扇区形成连续的 120 度扇区。

$B_Z ( R thin theta )$ 的图表可以通过计算恒定半径轨道来生成，例如一系列能量范围在 0.12–5.52 MeV 的轨道。 DIPOLE\[IL = 2\] 导致 ZGOUBI.plt 中逐步记录粒子数据，包括粒子位置和磁场矢量；可以读取并绘制这些数据，以产生与图 3.20 类似的结果。

(b) 中平面内的同心轨迹。

可以使用练习 3.1b（表 3.4）的光学序列，只需更改 INCLUDE 来说明 180$""^compose$ DIPOLE（而不是 TOSCA），即

#codefig("figures/fig_3_24.jpg", width: 90%)

其中 60degSector.inc 是表 3.6 的数据文件名

\[\#S\_60degSectorUnifB:\#E\_60degSectorUnifB\] 是后者定义的 DIPOLE 段。请注意，该段代表 60$""^compose$ DIPOLE，因此它被包含 3 次。

#fig("3.24", [用于定义带有索引的偶极磁体几何形状的参数，使用 DIPOLE。文中ACENT记为ACN\[16，图9\]], "figures/fig_3_25.jpg", width: 86%)

#tabimg("3.7", [DIPOLE 扇区的$180^compose$版本，其中上述数量$A T = 60^compose$、$A C N = omega^(+) = - omega^(-) = 30^compose$已更改为$A T = 180^compose$， $A C N = omega^(+) = - omega^(-) = 90^compose$—在进一步练习中使用的名为 180 degSector.inc 的文件], "figures/tab_3_6.jpg", width: 90%)

表 3.4 文件的修改版本中的附加关键字包括

– FIT，找到特定动量的圆形轨道，

– FIT 完成后 FAISTORE 打印粒子数据，

– REBELOTE，针对 REBELOTE 本身定义的新动量值重复执行序列（REBELOTE 将执行指针发送回数据文件的顶部）。

其余与练习 3.1b 相同。结果是一样的，图3.21。

(c) 轨道半径和飞行时间的能量和刚度依赖性。

轨道半径 R 和公转时间 $T_(upright("rev"))$ 作为动能 $E_k$ 和刚度 BR 的函数通过与练习 (b) 类似的扫描获得。步骤与练习 3.1c相同。预计结果也将相同（图 3.22）。

可以使用表 3.6 的模拟文件进行旋转周期的比较，该文件恰好设置为动量扫描并产生图 3.25，与图 3.22 进行比较：只要两种方法收敛，DIPOLE 和 TOSCA 都会产生相同的结果，从积分步长大小的角度来看（足够小），并且从场图网格密度角度来看 TOSCA（足够密集）。

#fig("3.25", [与半径相关的旋转频率的扫描。使用回旋加速器偶极子的分析模型，具有均匀场（此时没有径向梯度）], "figures/fig_3_26.jpg", width: 86%)

(d) 数值收敛：积分步长； $frac(delta R, R) ( Delta s )$。

该问题涉及运动微分方程解的数值收敛性对积分步长的依赖关系。

遵循练习 3.1e 的程序：预计会得到与图 3.23 类似的结果 - 使用 DIPOLE 的当前分析模型忽略网格密度。

$frac(delta R, R)$ 对积分步长$Delta s$ 的依赖性在练习 3.1e 中进行了注释，并且无论场建模方法（场图或分析模型）如何，都成立。

(e) 优点和缺点。

使用场图是解释复杂的一维、二维或三维场分布的便捷方法。

然而，使用解析场模型可以确保积分方法具有更高的准确性。

CPU 时间方面，一种或另一种方法可能更快，具体取决于问题。

#exer("3.3", [共振加速])

这里使用 180$""^compose$ 扇区的场图和 TOSCA \[16，查找索引\] 模型（任意选择，解析场建模 DIPOLE 也可以），配置是图 3.5 的一对扇区的配置。

使用 CAVITE\[IOPT = 3\] 模拟两个 dees 之间的加速间隙，在序列中添加 PARTICUL 以指定 CAVITE 运行所需的离子种类和数据。间隙处的加速度不考虑 IOPT = 3 选项中的粒子到达时间：无论如何，CAVITE 增强将与纵向运动相同（此处是不必要的考虑）。

表 3.8 中给出了该模拟的输入数据文件。它使用 180$""^compose$ 扇区的场映射模型两次使用 INCLUDE 来创建双间隙序列。 INCLUDE 插入磁体本身，即表 3.3 序列的 \#S\_halfDipole 到 \#E\_halfDipole TOSCA 段。注意：表 3.6 的理论场模型，\#S\_60degSectorUnifB 到 \#E\_60degSectorUnifB 段（要包含 3 次，两次）可以替代使用：练习 3.2 已表明，场图和解析场模型这两种方法可提供相同的结果。

在 FAISTORE\[LABEL=cavity\] 的影响下，两次出现 CAVITE 时的粒子数据均记录在 ZGOUBI.fai 中，表 3.8。考虑到每个半转以不同的能量执行，为了获取每个半转的速度、飞行时间等参数的演变，这是必要的

(a) 加速质子。

初始动能 20 keV 的质子在其闭合轨道半径 $R_0 = p / q B = 4.087013$ cm 上发射。由于存在位于序列末尾的 REBELOTE\[NPASS = 24\]，它加速超过 25 圈。能量范围 20 keV 至 5 MeV，加速率：每腔 0.1 MeV，每圈 0.2 MeV，确定圈数$upright("italic")("NPASS+1") = ( 5 - 0.02 ) / 0.2 approx 25$。加速轨迹在固定磁场中呈螺旋状向外延伸，如图3.26所示，从ZGOUBI.plt读取数据。

#tabimg("3.8", [模拟输入数据文件：在双 Dee 回旋加速器中将质子从 20 keV 加速到 5 MeV，每间隙 100 kV，与 RF 相位无关（纵向运动被冻结 - 请参阅问题 (e) 处理 CAVITE\[IOPT = 7\] 以了解未冻结运动）。请注意，在两次 CAVITE 出现时，粒子数据均记录在 ZGOUBI.fai 中（在 FAISTORE 的影响下）。 INCLUDE 文件 FieldMapSector.inc 取自表 3.3], "figures/tab_3_7.jpg", width: 90%)

#fig("3.26", [质子的二十五圈螺旋轨迹在均匀的 0.5 T 场中以每圈 200 kV 的速度（100 kV 间隙电压）从 20 keV 加速到 5 MeV。垂直粗线体现了间隙，上半部分（红色）对应于序列（表 3.8）中第一次出现的 CAVITE，下半部分（蓝色）对应于 CAVITE 的第二次出现], "figures/fig_3_27.jpg", width: 86%)

(b) 动量和能量。

质子动量 p 和总能量 E 作为动能的函数（从 ZGOUBI.fai 读取逐向粒子数据，由于 FAISTORE 进行了填充），以及理论预期，即$p ( E_k ) = sqrt(E_k ( E_k + 2 M) )$ 和 $E = E_k + M$。

#fig("3.27", [左：质子动量 p（左轴）和总能量 E（右轴）的能量依赖性，右：质子归一化速度 $beta = v / c$。标记：来自射线追踪；实线：理论预期], "figures/fig_3_28.jpg", width: 86%)

(c) 速度。

质子标准化速度$beta = v / c$ 作为射线追踪动能的函数，以及理论预期，即$beta ( E_k ) = p / ( E_k + M )$。

#fig("3.28", [速度 $Delta beta / beta$（空心圆）、周长 $Delta upright("cal")(C) / upright("cal")(C)$（实心圆盘）和旋转时间 $Delta T / T$（三角形）的相对变化，作为能量的函数，来自射线追踪。还显示了后者的理论预期（实线），以供比较], "figures/fig_3_29.jpg", width: 86%)

(d) 相对速度、轨道长度和飞行时间。

随着能量的增加，速度的相对增加量小于轨道长度的相对增加量（如图 3.28 所示）。因此，旋转时间的相对变化式（3.23）为正；换句话说，旋转时间随着能量的增加而增加，旋转频率降低。射线追踪结果如图 3.28 所示，它们是使用表 3.8 中给出的 gnuplot 脚本获得的。请注意，路径长度差（视为公共线上同源量的差）始终位于连续交叉的两个 CAVITE 之间（粒子数据在两次出现 CAVITE 时记录），即半圈。公共线上同源速度数据之间的差异也是如此，它对应于 CAVITE 的两个连续交叉点，即半圈。该图包括理论$delta T_(upright("rev")) / T_(upright("rev"))$（式（3.23），用于与射线追踪进行比较；在低速状态下出现一些差异，这可能是由于间隙处的 100 kV 加速度所产生的大$Delta beta$ 阶跃所致。

(e) 谐波 h = 3 RF。

表 3.9 中给出了该模拟的输入数据文件。 RF 位于旋转频率的谐波 h = 3 上。它经过调整可确保加速高达 3 MeV。使用 CAVITE\[IOPT = 7\] 模拟两个 dees 之间的加速间隙：与之前的练习（使用 CAVITE\[IOPT = 3\]）相比，现在考虑了离子到达间隙时的 RF 相位。

#tabimg("3.9", [模拟输入数据文件：使用谐波 3 RF 将双 Dee 回旋加速器中的质子从 20 keV 加速到 5 MeV。 INCLUDE 文件取自表 3.6], "figures/tab_3_8.jpg", width: 90%)

重复问题 (b–d) 很简单，只需更改表 3.9 输入数据文件中需要更改的内容即可。

#exer("3.4", [自旋舞])

此处使用 练习 3.2（表 3.6）的 DIPOLE 分析场模型，而不是使用场图和 TOSCA，因为如果需要，它允许在场中进行更直接的更改。

(a) 自旋传输。

自旋输运是通过添加SPNTRK获得的。为了求解 Thomas-BMT 运动方程，PARTICUL 是必要的 \[16, 第 2 节\]。这会产生表 3.10 中给出的输入数据文件（不包括 FIT 和 REBELOTE 关键字，为以下问题 (b) 引入）。

使用 SPNTRK 会产生以下结果（摘自 ZGOUBI.res 执行列表）：

#tabimg("3.10", [模拟输入数据文件：在表3.6的回旋模拟中添加自旋。当前的输入文件包括其中定义的 60$""^compose$ 扇区 DIPOLE 的六个副本], "figures/tab_3_9.jpg", width: 90%)

#codefig("figures/fig_3_30.jpg", width: 90%)

自旋坐标使用 SPNPRT 记录在 ZGOUBI.res 执行列表中。围绕回旋加速器的五次样本传递（REBELOTE 的四次迭代）在 ZGOUBI.res 中的 SPNPRT 下产生以下结果：

#codefig("figures/fig_3_31.jpg", width: 90%)

(b) 自旋进动。

质子情况，使用表3.10输入数据文件进行模拟。初始旋转平行于 X 轴（纵向）。对于特定动量，粒子在圆形闭合轨道上绕一圈进行射线追踪。 FIT 产生的粒子数据（FIT 通过改变初始$Y_0$ 强制轨道闭合）由 FAISTORE 记录在 ZGOUBI.fai 中。使用 REBELOTE 重复计算，其方式与在 练习 3.2 中完成能量扫描的方式相同，能量范围为 12 keV$arrow.r$5 MeV。

图 3.29（使用表 3.10 中给出的 gnuplot 脚本获得）显示了自旋进动所产生的能量依赖性，$theta_(upright("sp")) ( E )$，及其与理论预期$theta_(upright("sp")) ( E ) = G E / M times 2 pi = G gamma times 2 pi$（质子旋磁异常$G = 1.792847$）的差异。

#fig("3.29", [$G gamma$ 在移动框架（左轴）中，自旋进动角与围绕回旋加速器旋转的关系，以及两个积分步长 $Delta s = 0.5 upright("and") 1$ cm（右轴）与 $G gamma$ 的相对差异，标记来自射线追踪，实线用于引导眼睛], "figures/fig_3_32.jpg", width: 86%)

(c) 旋转调谐。

两个质子以纵向初始自旋 $bold("S")_i upright("parallel")$ OX 轴注入，各自的能量为 12 keV 和 5.52 MeV，因此得到以下 OBJET（对表 3.10 数据略有修改）：

#codefig("figures/fig_3_33.jpg", width: 90%)

FAISCEAU 可以控制动量和轨迹半径匹配，这意味着 OBJET 处的坐标和 FAISCEAU 处的当前坐标相等。例如，检查 ZGOUBI.res 执行列表显示，经过 4 轮后：

#codefig("figures/fig_3_34.jpg", width: 90%)

#fig("3.30", [纵向自旋分量运动（左纵轴），在运动参考系中观察到，能量为 0.2 MeV 的情况，R = 12.924888 cm（左图），能量为 5.52 MeV 的情况，R = 67.998 cm（右图）。标记来自射线追踪，实线是理论期望（式（3.37）。右侧垂直轴（三角形标记；实线用于引导眼睛）显示两者之间的绝对差异。振荡如预期在 5.52 MeV 稍快一些：频率的比率是$gamma ( 5.52 thin upright("MeV") ) / gamma ( 0.2 thin upright("MeV") ) = 1.00566$], "figures/fig_3_35.jpg", width: 86%)

图 3.30 给出了光线追迹中旋转运动在纵轴上几圈的投影图，以及运动参数方程的纵向分量

#eqn("3.37", $
{S_X = hat(S) thin cos ( G gamma theta )\
S_Y = hat(S) thin sin ( G gamma theta )
$)

运动幅度为$hat(S) = sin phi.alt$，$phi.alt$ 为自旋矢量与垂直进动轴所成的角度。在此仿真中，$bold("S")$与OX并行启动，因此$phi.alt = pi / 2$和$hat(S) = 1$。

现在，检查自旋进动：

将 FAISCEAU 和 SPNPRT 命令放在第一个偶极扇区之后，可以检查自旋进动及其与粒子旋转的关系，为简单起见，在第一次通过第一个扇区之后，如下所示。 FAISCEAU 和 SPNPRT（表 3.10）的产量分别为：

#codefig("figures/fig_3_36.jpg", width: 90%)

#codefig("figures/fig_3_37.jpg", width: 90%)

SPNPRT 告诉我们，

– 第一个粒子的情况，上面标记为“m”；其能量为200 keV，$gamma = 1.00021315$，

其自旋调整为$nu_(s p) = G gamma = 1.793229$初始自旋向量和最终自旋向量之间的“$( S_i thin S_f )$”角度的计算值为–107.594（截断），负数，因为自旋进动具有质子旋转的符号。理论期望为$G gamma alpha = - 107.59377$度。如上所述，得到的自旋分量为$S_X = cos ( - 107.59377 ) = - 0.302266$和$S_Y = sin ( - 107.59377 ) = - 0.9532235$。

– 第二个粒子的情况，标记为“o”；它的能量是5.52 MeV，$gamma = 1.00588315$，

其自旋调整为$nu_(s p) = G gamma = 1.803394$‘$( S_i thin S_f )$’的计算值为–108.204（截断）。理论期望为$G gamma alpha = - 108.20370$度。

现在，考虑粒子旋转以获得实验室坐标系中的自旋坐标：

– 上面的 FAISCEAU 结果表明，穿过 60 度扇区后，两个粒子的角度值为 $T = 0$，这是预期的，因为它们以零入射角发射，并且 DIPOLE 使用极坐标系 \[16\]，其粒子坐标在移动（旋转）坐标系中计算。后者也经历了 -60 度顺时针旋转，因此这是实验室框架中粒子的隐式旋转。实验室坐标系中的自旋进动结果为：

– 第一个粒子的情况：$( 1 + G gamma ) alpha = - 167.59377 thin$deg。

– 第二个粒子的情况：$( 1 + G gamma ) alpha = - 168.20370$ 度。

(d) 自旋舞。

注入 200 keV 质子，其初始自旋矢量与垂直轴成 80 度。表 3.11 给出了该模拟的输入数据文件以及动画的 gnuplot 脚本。后者同时绘制了三件事：

– 粒子在 (X,Y) 平面中的圆形轨迹：这是图 3.31 中 Z = 0 处的曲线，由逐步积分得到的一组点 ${ ( R cos ( - X ) thin R sin ( - X ) thin 0 ) }$。请注意，ZGOUBI.fai 中 X 为顺时针正数（与 DIPOLE 参数的定义一致，\[16\]中的图 9），因此“-X”为旋转角度；

#tabimg("3.11", [模拟输入数据文件：自旋舞，绕均匀场回旋加速器旋转20圈。 INCLUDE 文件 60degSector.inc 取自表 3.6], "figures/tab_3_10.jpg", width: 90%)

– 自旋矢量：它的脚附着在粒子上（前一组点），而其尖端位于 ${ ( S_X cos ( - X ) - S_Y sin ( - X ) thin S_X sin ( - X ) + S_Y cos ( - X ) thin S_Z }$，$S_X thin S_Y thin S_Z$ 是从 ZGOUBI.fai 读取的移动坐标系中的自旋矢量分量。当进动轴平行于 Z 轴时，$S_Z$ 是恒定的。应用于$( S_X thin S_Y )$向量的$mat(delim: "(", cos ( - X ), - sin ( - X ); sin ( - X ), cos ( - X ))$旋转解释了从移动坐标系到实验室坐标系的变换；

– 自旋矢量尖端的摆线形状轨迹（前一组点）。

图 3.31 给出了质子绕环旋转约 2.5 圈的自旋舞蹈的冻结视图。

#fig("3.31", [200 keV 质子围绕回旋加速器旋转 2.5 圈的自旋舞蹈（此处已冻结）。左边的圆圈，或者右边底部的闭合曲线，是质子的轨迹。摆线曲线表示自旋矢量尖端在运动坐标系中的运动], "figures/fig_3_38.jpg", width: 86%)

(e) 氘核

可以比照使用为问题（b-e）设置的输入数据文件，如下。

射线追踪不同的粒子需要更改 OBJET 下的参考刚度 BORO，并更改 PARTICUL 下的粒子数据。该参考刚度由偶极子模型中的场值（即$B_0 = 5$ kG）确定。

这两个粒子的粒子数据为（分别为质量 (MeV/c$""^2$)、电荷 (C)、G 因子）：

#eqblock($
d e u t e r o n : quad 1875.612928 quad 1.602176487 times 10^(- 19) quad - 0.14301
$)

#eqblock($
""^3 H e^(2 +) : quad 2808.391585 quad 3.204352974 times 10^(- 19) quad - 4.1841
$)

#exer("3.5", [同步自旋力矩])

这里可以使用练习 3.4(d)的模拟输入数据文件，进行一些补充或修改，如下：

(i) 必须针对相关的四种能量计算 OBJET 下的初始离子坐标 D（相对于参考 BORO = 64.6244440 的刚度）；

(ii) 必须找到 0.2、108.412、118.878 和 160.746 MeV 处的闭轨道半径；计算很简单，因为这里考虑的场是垂直的、均匀的，即$B_Z$ =常数= 5 kG，$forall R$，因此$R = B rho / B_Z$；否则，在给定刚性的情况下，可以使用 FIT 程序来查找轨道半径，正如在各种练习中已经完成的那样 \[16，查找“闭合轨道”\]，这可以在存在径向指数或场缺陷等情况下有所帮助；

(iii) 为方便起见，初始旋转设置为垂直，但这不是强制性的；

(iv) 多圈跟踪设置为几十圈，以允许一些自旋进动；

(v) 通过 DIPOLE 的粒子数据通过 IL = 2 逐步保存在 ZGOUBI.plt 中（积分步长为 1 cm（表 3.6），因此 ZGOUBI.plt 可能会变得庞大）；

(vi)逐向数据通过FAISTORE保存在ZGOUBI.fai中；

(vii) SPINR 添加在序列末尾，以赋予旋转所需的 X 倾斜。

这会产生更新后的模拟输入数据文件，如表 3.12 所示。

当离子绕环轨道运行时垂直自旋分量的振荡运动如图 3.32 所示。自旋指向上方，与开始时的垂直轴平行；在本例中，SPINR 反冲为 10 度。在 $G gamma = 2$，自旋在一个质子轨道之后总是发现自己回到 (Y, Z) 横向平面，这种同步性导致 SPINR 处的累积自旋倾斜值为 $N times 10$ 度（其中 N 为轨道数）。因此，经过 18 个质子轨道、36 个自旋进动后，自旋指向向下；完成一次振荡需要 36 个轨道，即 226.194 rad。如果 $G gamma$ 远离整数，则自旋会在圆锥体的范围内以有界幅度倾斜。

#tabimg("3.12", [模拟输入数据文件：在 Thomas-BMT $2 pi G gamma$ Z 进动之上叠加旋转的逐向局部 10 度 X 旋转（使用 SPINR\[$phi.alt = 0 thin mu = 10$\]）。 INCLUDE 文件 60degSector.inc 取自表 3.6], "figures/tab_3_11.jpg", width: 90%)

#fig("3.32", [$S_Z$ 运动与轨道角的关系，而离子在圆周上运行。 $S_Z$ 在一周内保持恒定，然后在 10 度 X 倾斜时经历不连续性，因此是阶跃函数。在 $G gamma = 2$ 处，需要 36 圈或 226.194 rad 才能完成振荡。使用zpop获得的图表：菜单7； 1/1 打开ZGOUBI.plt； 2/\[6,23\] $S_Z$ 与 $theta$； 7 绘制], "figures/fig_3_39.jpg", width: 86%)

#tabimg("3.13", [仿真输入数据文件：与表 3.12 类似，针对不同的$G gamma$ 值，即 1.79322、2 和 2.5。 SPINR 的旋转踢已更改为 20 度。关于 OBJET\[IEX\] 选项的使用：IEX = –9 允许禁止跟踪相关粒子，其余保持不变；这里至少需要有一个 IEX = 1 的粒子，才能正确运行 gnuplot 脚本。 INCLUDE 文件 60degSector.inc 取自表 3.6], "figures/tab_3_12.jpg", width: 90%)

使用表 3.13 的模拟文件获得其他图表和详细信息。该文件模拟三种不同情况下的自旋运动，$G gamma = 1.79322$、$G gamma = 2$，整数，在回旋加速器周围的一个质子轨道上产生整数个自旋进动，以及$G gamma = 2.5$，半整数，在一个质子轨道上产生半整数个自旋进动。结果如图 3.33 所示，它逐步显示了投影在 (X,Y) 平面（水平）和球体上的自旋运动。在这种情况下，SPINR 的旋转踢为 20 度。如果$G gamma = 1.793229$，远非整数，$bold("S")$，最初垂直，与垂直轴保持一定角度，从一个圆踢到另一个圆，一圈又一圈；如果 $G gamma = 2$ 自旋向量在 SPINR 处的 (Y, Z) 平面上翻转 20$""^compose$，则一圈接着一圈；如果$G gamma = 2.5$，半整数，自旋矢量在绕回旋加速器的一个轨道上经历半整数进动，它在垂直和20$""^compose$ Z轴锥体的表面之间跳跃和交替。

#fig("3.33", [顶行：旋转坐标与转弯；中间行：在正中平面中的投影（两个连续圆之间的线段通过 SPINR 实现了 X-kick 的位置）；底行：球体上的投影。 $G gamma = 1.793229$：远非整数，$bold("S")$ 仍处于缩小孔径的圆锥体内。 $G gamma = 2$：自旋矢量在向上和向下方向之间振荡，以 20 度为步长； SPINR 处的 X 进动需要 180/20 = 9 个轨道才能翻转自旋； $G gamma = 2.5$：经过一个轨道和半整数进动次数后，自旋矢量发现自己回到了 SPINR 位置的 (Y,Z) 平面；每次绕回旋加速器运行一圈后，它会在垂直和与垂直 20 度之间交替], "figures/fig_3_40.jpg", width: 86%)

#exer("3.6", [弱聚焦])

(a) 添加场指数。

对于 R 中的第一阶，在中平面 (Z = 0) 中并注意$R = R_0 + d R$、$B_Z ( R_0 ) = B_0$、$B_Z ( R ) = B$，场写入 (第 3.2.2 节) $B ( R ) = B_0 + d R frac(partial B, partial R)|_(R_0)$。使用$k = R_0 / B_0 frac(partial B, partial R)$（式（3.11）），得出

#eqn("3.38", $
B ( R ) = B_0 + B_0 / R_0 thin k thin d R
$)

假设之前的200 keV条件为参考，则取

(a) 构建$180^compose$ 中平面场$B_Z ( R thin theta )$ 的二维图，适合模拟回旋加速器中的场，如图 3.1 所示。使用以下两种方法之一：（i）编写独立程序，或（ii）使用ZGOUBI及其分析场模型DIPOLE，以及关键字OPTIONS\[CONSTY = ON\] \[16，参见。指数\]。

以$k = - 0.03$为例，场随 R 缓慢减小，以确保适当的垂直聚焦，同时对回旋加速器的径向范围产生边际影响。例如，使用该索引值，5 MeV 轨道的半径为 75.75467 cm（参见表 3.3 中的 OBJET）（沿轨道给出 $B = 0.3235$ T），而如果 k = 0，则 $R = 75.75467$ cm 是 6.8463 MeV 轨道半径($B = 0.3788$T)。

#tabimg("3.14", [一个 Fortran 程序，可生成具有非零横向场 k 的 $60^compose$ 中平面场图。它生成的场图记录在geneSectorMapIndex.out中], "figures/tab_3_13.jpg", width: 90%)

场映射是使用与练习 3.1类似的Fortran程序生成的（见表3.1），并作必要的修改，即引入参考半径$R_0$和场索引k。生成的程序如表 3.14 所示，可以编译并执行，得到的现场数据文件摘录如表 3.15 所示，图表$B_Z ( R thin theta )$ 如图 3.34 所示。对三种不同能量的轨道半径进行了评估，似乎与理论预期一致（图3.34-右）。与图3.20右图的比较显示了负折射率对轨道径向分布的影响，包括在5 MeV范围内半径增大了约20%。表 3.16 给出了查找这些轨迹的输入数据文件：

#tabimg("3.15", [场映射文件geneSectorMapIndex.out 的前几行和最后几行。该文件以8行标题开头，其中第一个是ZGOUBI有效使用的，后面的7行只是注释], "figures/tab_3_14.jpg", width: 90%)

#fig("3.34", [左：60 度磁区的磁场图，具有径向索引，径向范围为 76 厘米。场从环中心（$( X_(upright("Lab")) thin Y_(upright("Lab")) ) = ( 0 thin 0 )$）开始减小。右：六分仪上的三个圆弧轨迹，从左到右分别为：0.02 MeV、0.2 MeV（参考半径上的能量）和5 MeV], "figures/fig_3_41.jpg", width: 86%)

– 文件定义了一个 INCLUDE 段，\#S\_60degSectorIndx 到 \#E\_60degSectorIndx，在后续练习中使用；

– 该文件设置为允许对场图geneSectorMapIndex.out（由表3.14中给出的程序生成）进行初步测试，通过计算以图中心为中心的三个圆形轨迹，分别为20 keV、200 keV（定义梯度指数k的参考能量）和5 MeV（大半径）；

– 请注意，一旦 FIT 过程完成，ZGOUBI 将继续按顺序进行，因此通过场图对 3 个离子进行射线追踪，这次，在 TOSCA 下将 IL 设置为 2，以将逐步粒子数据记录在 ZGOUBI.plt 中。

#tabimg("3.16", [模拟输入数据文件 FieldMapSectorIndex.inc：用于测试具有径向索引的场地图轨迹的文件。该文件还定义了 LABEL\_1s \#S\_60degSectorIndx 和 \#E\_60degSectorIndx 之间的 INCLUDE 段], "figures/tab_3_15.jpg", width: 90%)

#tabimg("3.17", [模拟输入数据文件：扫描轨道以获得动量依赖性。两个问题堆叠起来，按顺序执行：在第一阶段，FIT 找到一个闭合轨道，当 FIT 完成时，其坐标将记录在initialRs.fai 文件中，遵循 REBELOTE 重复的额外 20 个动量；在第二阶段，OBJET 从initialRs.fai 中获取 21 组离子坐标，并且这些离子在 6 个扇区（即一整圈）上进行射线追踪。 INCLUDE 文件 FieldMapSectorIndex.inc 取自表 3.16], "figures/tab_3_16.jpg", width: 90%)

(b) 轨道刚度的 R 依赖性。

方法与练习 3.1(b)类似（见3.4）：FIT 表求出给定离子刚度的闭轨道半径R，REBELOTE 用于对一系列不同动量重复，此处为20。表 3.17 中给出了本次练习的输入数据文件，它包括 21 个离子 1 圈射线追踪，与之前的 21 轨道发现顺序排列。

$k = - 0.03$、$R_0 = R ( E = 200 thin upright("keV") ) = 12.924888$ cm、$B_0 = B ( R_0 ) = 0.5$ T 的射线追踪结果如图 3.35 所示，以及理论期望（以及式（3.7） 中的 B(R)）

#eqn("3.39", $
upright("Rigidity ") B R ( R ) = B_0 (1 + frac(R - R_0, R_0) k) thin R
$)

#fig("3.35", [场指数 k = –0.03 的情况。左：一系列不同刚度的闭合轨道。右：射线追踪结果（标记）与理论（实线，式（3.39））的$B rho ( R )$比较], "figures/fig_3_42.jpg", width: 86%)

#tabimg("3.18", [仿真输入数据文件sectorWithIndex.inc：带索引偶极子的定义，分析场建模的情况，即此处k = –0.03 和参考半径$R_0 = 50$ cm。 \[\#S\_60degSectorWIdx:\#E\_60degSectorWIdx\] 段的定义], "figures/tab_3_17.jpg", width: 90%)

(c) 近轴运动。

此处考虑能量为 1 MeV 的质子。使用 DIPOLE \[16，查找索引\]而不是场映射，因此允许自由更改 k 索引值（使用 TOSCA 则需要在更改 k 时计算新的场映射）。

#tabimg("3.19", [模拟输入数据文件：扫描轨道以获得动量依赖性；该文件实际上堆叠了两个按顺序执行的模拟；第二次模拟使用第一次模拟产生的数据，如下所示。文件的第一部分找到闭合轨道，它们取决于垂直偏移，并且由于场索引而不完全为零；当 FIT 完成时，如此找到的闭合轨道坐标将记录在initialRs.fai 中。文件的第二部分从 OBJET 的第二次出现开始，它从initialRs.fai 读取初始粒子坐标，并通过 120 个扇区偶极子的序列（即 20 圈）跟踪这些粒子。表 3.18 的 \[\#S\_60degSectorWIdx:\#E\_60degSectorWIdx\] 段已包含在此处], "figures/tab_3_18.jpg", width: 90%)

表 3.18 中给出了 60 度扇区的输入数据，本质上是表 3.6 的均匀偶极场情况的副本，其中添加了索引值$k = - 0.03$（DIPOLE 下的第 3 行）。绕回旋加速器多圈轨迹计算的输入数据序列如表 3.19 所示：第一级采用 FIT 寻轨，能量为 1 MeV；在随后的第二阶段中，4个质子的初始水平坐标位于闭合轨道上，并且其初始垂直起飞角不同，被跟踪超过120个扇区，即绕环20圈。

图3.36 显示垂直正弦运动。指数越强（k 越接近 –1），垂直聚焦越强，因此如 式（3.18） 所预期的那样会有更多的振荡，并且如 式（3.17） 所预期的那样，运动幅度更小。后者可以写成

#eqn("3.40", $
Z ( s ) = P_0 R_0 / sqrt(- k) sin sqrt(- k) / R_0 ( s - s_0 ) quad upright("and") quad hat(Z) = P_0 R_0 / sqrt(- k)
$)

请注意，这种垂直振荡会导致沿轨迹的场调制（参见本练习的问题 (d)），从而导致径向振荡，即二阶 Y-Z 耦合效应（极弱），如图 3.37 所示。

#fig("3.36", [围绕回旋加速器旋转几圈的垂直正弦运动，速度为 1 MeV。垂直起飞角为$P_0 = 0 thin 0.1 thin 0.2 thin 0.3$ mrad。左：k = –0.03，$nu_Z = sqrt(0.03) approx 0.173$ 每转振荡；右：当 k = –0.2 时，$nu_Z = sqrt(0.2) approx 0.447$ 每转振荡], "figures/fig_3_43.jpg", width: 86%)

#fig("3.37", [1 MeV 水平运动，绕回旋加速器旋转 20 圈，垂直起飞角度为 $P_0 = 0 thin 0.1 thin 0.2 thin 0.3$ mrad。左：k = –0.03，$nu_R = sqrt(1 + 0.03) approx 1.015$ 每转振荡；右：当 k = –0.2 时，$nu_R = sqrt(1 + 0.2) approx 1.095$ 每转振荡], "figures/fig_3_44.jpg", width: 86%)

(d) 磁场。

1 MeV 质子在四种不同起飞角$P_0$（图 3.36）下沿各自轨迹所经历的磁场，索引值为$k = - 0.03$，如图 3.38 所示。正如预期的那样，它基本上是恒定的。

#fig("3.38", [1 MeV 质子沿着各自的轨迹，以四种不同的起飞角度$P_0$（图 3.36）所经历的磁场。外壳$k = - 0.03$。这些$B_Z ( s )$曲线的阶梯结构是由于场变化处于计算机截断相关精度的极限], "figures/fig_3_45.jpg", width: 86%)

#exer("3.7", [等时性丢失])

为了扫描 $T_(upright("rev")) ( R )$ 以获得不同的 k 值，这里使用 DIPOLE \[16，查找索引\]，因为它允许轻松改变 k 并随后使用 FIT 找到闭合轨道。采用练习 3.6的方法来获得扫描。表 3.17 的输入数据文件是进行此练习的一个很好的起点，更改 INCLUDE 以考虑 DIPOLE，而不是使用 TOSCA 的场映射建模：可以从表 3.19 重现正确的 INCLUDE 格式。 DIPOLE 下的 IL 可以设置为 IL = 0，因为此处未使用 ZGOUBI.plt。 FIT后引入FAISTORE存储本地粒子数据（其中包括飞行时间，这里关注的数量，需要在OBJET后面加上PARTICUL\[PROTON\]）。

表 3.20 给出了为此模拟构建的新输入数据文件。

#tabimg("3.20", [模拟输入数据文件：扫描旋转时间。表 3.18 的 \[\#S\_60degSectorWIdx:\#E\_60degSectorWIdx\] 段已包含在此处], "figures/tab_3_19.jpg", width: 90%)

#fig("3.39", [旋转时间的扫描，从 0.02 到 1 MeV，及其对场指数 k 的依赖性。右纵轴仅涉及情况$k = 0$，其中旋转时间的变化很弱，并且仅由于质量增加（在$T_(upright("rev")) = 2 pi thin gamma m_0 / q B$中）。右图显示，与质量增加的影响（k = 0 曲线）相比，高达 5 MeV 的聚焦指数的贡献相对重要，即使 k = –0.03 很弱。标记来自射线追踪，实线来自理论], "figures/fig_3_46.jpg", width: 86%)

该输入数据文件针对四个不同的 k 值运行，即在 DIPOLE 下（参见表 3.18），行“30. 5. –0.03 0. 0.”陆续变更为${upright(3) 0 . 5 . 0 0 . 0 . upright(3) 0 . 5 . - 0.5 0 . 0 . upright(3) 0 . 5 . - 0.95 0 . 0 .$。相应的 ZGOUBI.fai 文件保存在用于绘图的专用副本下，请参见表 3.20 底部的“gnuplot 脚本 gnuplot\_Zfai\_scanTrev.gnu”。

这些$T_(upright("rev"))$ 扫描的结果如图 3.39 所示。在$k = 0$的情况下，等时性的损失仅是由于质量的相对论变化造成的，非零 k 增强了效果。等时性的丧失是造成经典回旋加速器$approx 20$ MeV质子能量极限的原因。

#exer("3.8", [离子轨迹])

建立ZGOUBI数据文件用于粒子轨迹的计算，在参考半径为$B_0 ( R_0 ) = 0.5$T上取场值，参考能量为200 keV（质子）。这些假设确定了参考半径值。使用 DIPOLE \[16，查找索引\]（表 3.21），与使用 TOSCA 和磁场图相比，它在改变磁体参数、磁场和径向磁场指数等方面具有更大的灵活性。

(a) 横向运动。

首先要检查质子能量为 200 keV 的 OBJET 中的初始轨道半径$Y_0$ 与 DIPOLE 中的参考半径$R_0$ 的值（式（3.35））是否一致。其理论值为$R_0 = B O R O / 5 [ k G ] = 12.924889$ cm，可以使用FIT进行闭合轨道寻找，也可以参考之前练习的解答，以检查与射线追踪结果的一致性。

#tabimg("3.21", [输入数据文件 60DegSectorR200.inc：它将 DIPOLE 定义为由“LABEL\_1”类型标签 \[16，第 7.7 节\] \#S\_60DegSectorR200 和 \#E\_60DegSectorR200 之间组成的序列段。这里的 DIPOLE 具有索引 $k = - 0.03$，参考半径 $R_0 equiv R_0 ( E_k = 200 thin upright("keV") ) = 12.924888$ cm 和 $B_0 = B ( R_0 ) = 0.5$ T。请注意，(i) 该文件可以单独运行：它被设计为提供该 DIPOLE 的传输矩阵； (ii) 出于某些练习的目的，DIPOLE 下的 IL = 2（可选）会导致在每个积分步骤中打印 ZGOUBI.plt 中的粒子数据（这是以 CPU 时间和内存容量为代价的）], "figures/tab_3_20.jpg", width: 90%)

#tabimg("3.22", [模拟输入数据文件：绕回旋加速器几圈的射线追踪，具有不同动量的三个粒子，以及 0.1 mrad 水平和垂直起飞角。 INCLUDE 段取自表 3.21], "figures/tab_3_21.jpg", width: 90%)

(b) 1 和 5 MeV 处的波数。

这些考虑因素导致表 3.22 中给出的输入数据文件，用于计算多圈轨迹。请注意其中的$R_0 = 12.924889$ cm，而在其他练习中可以取$R_0 = 50$ cm 的值。在本练习中，场索引导数$k' thin k'' thin . . .$ 取空。

三个具有近轴径向和轴向运动的粒子在几圈内进行射线追踪。它们的起始半径是各自能量的闭合轨道半径，而每个粒子在垂直和水平方向上都有 0.1 mrad 的起飞角。

能量 E 处的聚焦指数$k_E$ 的值可以用 DIPOLE 数据来表示，即$R_0$ 处的指数值 k (式（3.11），参考半径 $R_0$，场$B_0 = B_Z ( R_0 )$，即

#eqblock($
k_E = R_E / B_E frac(partial B, partial R) = frac(R_0 + Delta R, B_0 + Delta B) frac(partial B, partial R) approx k thin frac(1 + Delta R / R_0, 1 + k Delta R / R_0) approx k #scale(x: 180%, y: 180%)[[] 1 + ( 1 - k ) frac(Delta R, R_0) #scale(x: 180%, y: 180%)[]]
$)

，其中$Delta R$假设很小，$partial B / partial R = k B_E / R_E$是与能量无关的量，索引E表示在参考能量处获取的量。后一个属性如图 3.40 所示，是使用表 3.23 的输入数据文件生成的。

#fig("3.40", [在 DIPOLE 场模型中（式（3.35），$frac(partial B, partial R)$ 是常数：该图显示了场的线性减小$B_Z ( R )$（式（3.38），从跨越 0.2-5 MeV 能量的轨道上的中位平面中循环的粒子的射线追踪获得）范围], "figures/fig_3_47.jpg", width: 86%)

10 圈内产生的径向和轴向运动如图 3.41 所示，该图还说明了对于某个参考能量下的近轴运动，聚焦强度（或波数）和运动幅度的能量依赖性。

#tabimg("3.23", [磁场扫描的模拟输入数据文件。 INCLUDE 段取自表 3.21], "figures/tab_3_22.jpg", width: 90%)

#fig("3.41", [分别绕 200 keV（最小振幅）、1 MeV（中间）和 5 MeV（最大振幅）闭合轨道的径向（左）和轴向（右）近轴运动（后者为圆形，位于正中平面，半径分别为 $R_(200 thin k e V) = 12.924888$ cm、$R_(1 thin M e V) = 30.107898$ cm 和$R_(5 thin M e V) = 75.754671$ 厘米）。该图中的横轴是$s / upright("cal")(C)_E$：能量E处闭合轨道圆周上的路径长度，纵轴是运动偏移], "figures/fig_3_48.jpg", width: 86%)

波数的估计可以通过每次振荡圈数的倒数来获得，即

#eqblock($
nu_R = frac(upright("cal")(C)_E, Delta s_M)|_E quad upright("and ") quad nu_Z = frac(upright("cal")(C)_E, Delta s_M)|_E
$)

和 $Delta s_M$ 是图 3.41 中关注的正弦曲线中两个连续最大值之间的测量距离，$upright("cal")(C)_E$ 是关注能量的闭合轨道长度。这两个量都是从 ZGOUBI.plt 中的运动记录中获得的。由此得出表 3.24 中的值，并将其与理论预期进行比较，即 (式（3.18）、$nu_R = sqrt(1 + k)$ 和 $nu_Z = sqrt(- k)$)。

振荡的最大幅度也是从ZGOUBI.plt 记录中获得的，这产生了表3.25 的结果。为了进行比较，理论值是（式（3.16）和3.17，分别为$x_0 = 0 thin x'_0 = T_0$和$y_0 = 0 thin y'_0 = P_0$）$hat(Y) = T_0 R_E / sqrt(1 + k)$和$hat(Z) = P_0 R_E / sqrt(- k)$。其中$R_E$表示能量E处的闭轨道半径（记录为：$R_E equiv R_0$在能量$E = 200$keV处，如上所述）。

(c) 与理论的比较。

图 3.42 使用临时 gnuplot 脚本显示了数值和理论垂直运动偏移之间的差异。数值积分中使用积分步长$Delta s = 2$ cm。

#tabcap("3.24")[波数，来自数值射线追踪（表示为“ray-tr”的列）、来自理论以及来自多圈跟踪的离散傅立叶变换（“DFT”列）]
#block(width: 100%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
  #set text(size: 8.2pt)
  #table(
    columns: (8fr, 10fr, 9fr, 9fr, 9fr, 9fr, 9fr, 9fr,),
    align: left + top,
    inset: 3pt,
    stroke: none,
    table.hline(stroke: 0.7pt),
    table.header(table.cell(rowspan: 2)[E (兆电子伏)], [ $k_E$ ], table.cell(colspan: 3)[ $nu_R =$ ], table.cell(colspan: 3)[ $nu_Z =$ ]),
    table.hline(stroke: 0.4pt),
    [], [射线-tr。], [ $sqrt(1 + k)$ ], [DFT], [射线-tr。], [ $sqrt(- k)$ ], [DFT],
    [ 0.2 ], [ –0.03 ], [ 0.98520 ], [ 0.9849 ], [ 0.98513 ], [ 0.17320 ], [ 0.1732 ], [ 0.17321 ],
    [ 1 ], [ –0.07279 ], [ 0.96187 ], [ 0.96292 ], [ 0.96291 ], [ 0.26980 ], [ 0.26979 ], [ 0.26981 ],
    [ 5 ], [ –0.20586 ], [ 0.89083 ], [ 0.89115 ], [ 0.89115 ], [ 0.45326 ], [ 0.45371 ], [ 0.45371 ],
    table.hline(stroke: 0.7pt),
  )
]

#tabcap("3.25")[振荡的最大幅度，来自射线追踪（表示为“ray-tr.”的列）和理论。 $R_E$ 是关注能量的闭轨道半径，$T_0 = P_0 = 0.1$ mrad 是原点处的轨迹角，原点处的位置为零]
#block(width: 100%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
  #set text(size: 8.2pt)
  #table(
    columns: (8fr, 11fr, 8fr, 11fr, 8fr, 8fr,),
    align: left + top,
    inset: 3pt,
    stroke: none,
    table.hline(stroke: 0.7pt),
    table.header(table.cell(rowspan: 2)[E (兆电子伏)], [k], table.cell(colspan: 2)[ $hat(Y)$ ], table.cell(colspan: 2)[ $hat(Z)$ ]),
    table.hline(stroke: 0.4pt),
    [], [射线-tr。 ($times 10^(- 5)$)], [ $T_0 R_E / sqrt(1 + k)$ ], [射线-tr。 ($times 10^(- 5)$)], [ $P_0 R_E / sqrt(- k)$ ],
    [ 0.2 ], [ –0.03 ], [ 1.3123 ], [ 1.3125 ], [ 7.4622 ], [ 7.4624 ],
    [ 1 ], [ –0.072787 ], [ 3.1270 ], [ 3.1267 ], [ 1.1160 ], [ 1.1160 ],
    [ 5 ], [ –0.20586 ], [ 8.5010 ], [ 8.5008 ], [ 1.6697 ], [ 1.6697 ],
    table.hline(stroke: 0.7pt),
  )
]

#fig("3.42", [1 MeV 轨迹超过 20 圈的垂直偏移（左纵轴），以及与 式（3.17） 理论预期的差异（右纵轴）。该图显示了两条正弦曲线：一条分段曲线，较粗，来自数值积分；一条较细的曲线，叠加，来自 式（3.17）], "figures/fig_3_49.jpg", width: 86%)

(d) 波数能量依赖性的扫描。

使用表 3.26 中给出的输入数据文件（本质上是表 3.23 的输入数据文件的副本，其中 INCLUDE 占 6 个偶极子 \[16，查找索引\]）执行对 200 keV−5 MeV 能量范围内的波数的扫描，并使用矩阵计算调谐。

OBJET\[KOBJ = 5\] 生成 13 个具有近轴水平、垂直和纵向采样的粒子，适合通过 MATRIX 计算一阶传输系数和波数。 REBELOTE 对一系列不同的粒子刚度重复 MATRIX 计算。它之前是 FIT，它找到闭合轨道。 MATRIX 包括一个 PRINT 命令，该命令导致传输系数（以及 MATRIX 计算的各种其他结果）被记录在 ZGOUBI.MATRIX.out 中。这允许使用表 3.26 底部给出的 gnuplot 脚本生成图 3.43 中的图形。

#exer("3.9", [加速间隙处的射频相位])

根据第 3.2.3 节（图3.13），RF 取加速范围的一半左右，即参考图3.39、$T_(upright("rev")) = 0.131 thin mu$s 和$f_(upright("rf")) = 1 / T_(upright("rev")) = 7.633$ MHz。

表 3.27 中给出了该模拟的输入数据文件。

与图 3.13 类似，得到的 B(R) 曲线如图 3.44 所示，得到的 $Delta W ( phi.alt )$ 曲线如图 3.45 所示。

#tabimg("3.26", [模拟输入数据文件：对于本次波数扫描，INCLUDE 段取自 3.21], "figures/tab_3_25.jpg", width: 90%)

#fig("3.43", [水平和垂直波数能量依赖性的扫描。标记来自射线追踪，实线来自理论（式（3.18）。该图还显示射线追踪产生$nu_R^2 + nu_y^2 = 1 thin forall E$，正如预期的那样）], "figures/fig_3_50.jpg", width: 86%)

#tabimg("3.27", [模拟输入数据文件：加速质子以获得 RF 相位的演化 表 3.18 的 \[\#S\_60degSectorWIdx:\#E\_60degSectorWIdx\] 段已包含在此处], "figures/tab_3_26.jpg", width: 90%)

通过更改输入数据文件（表 3.27）中 REBELOTE 下的参数来执行更多轮次，在本例中从 42 更改为 75。作为 RF 相位函数的质子能量增益如图 3.46 所示。图 3.47 中的第一张图显示了其相对刚度的演变，即 D-1 作为距离的函数，其中 $D = B rho ( s ) / B O R O$ 和 BORO = 64.624444 kG cm 是 OBJET 下定义的参考刚度；第二张图显示了其轨道半径与距离的函数关系。

#exer("3.10", [回旋加速器方程])

回旋加速器模型设置练习 3.3，首先：两个dees，双加速间隙，均匀场$B = 0.5$T。使用解析场建模DIPOLE\[16，查找索引\]。

(a) 模拟数据文件。

加速度超过能量范围\[0.2, 20\] MeV，$cos ( phi.alt )$（图3.14）的最大值位于$E_k = E_(k thin m) = 10$ MeV。

回旋加速器方程（式（3.26） 可以写成以下形式

#eqn("3.41", $
cos phi.alt = cos phi.alt_i - frac(pi, q hat(V)) [frac(omega_(r f), 2 M omega_(upright("rev"))) ( E^2 - E_i^2 ) - ( E - E_i )]
$)

，其中索引 i 表示注入参数，$phi.alt$ 是粒子到达加速间隙时的 RF 相位，$hat(V)$ 是峰值间隙电压，$E = E_k + M$ 是 M 为静止质量的总能量。 $cos phi.alt$最大值处的$E_k$的值取自$d ( cos phi.alt ) / d E_k = 0$，即

#eqn("3.42", $
E_(k thin m) = (omega_(upright("rev")) / omega_(r f) - 1) thin M
$)

服用 $E_(k thin m) = 10$ MeV 一得到

#eqblock($
omega_(upright("rev")) / omega_(r f) approx 1 + 0.106578 thin #h(2em) f_(r f) approx 0.989454 omega_(upright("rev")) / 2 pi = 7.542209 thin upright("MHz")
$)

#fig("3.44", [磁场在加速度范围内的径向依赖性。参考半径 $R_0 = 0.5$ m 处的磁场为 0.5 T，斜率由索引 $k = - 0.03$ 得出。使用zpop获得的图表：菜单7； 1/1 打开ZGOUBI.plt； 2/\[2,32\] $B_Z$ 与 Y； 7 绘制], "figures/fig_3_51.jpg", width: 86%)

#fig("3.45", [能量增益$Delta W = q hat(V) sin phi.alt$ 在 200 keV 至 5 MeV 加速范围内的相位跨度。左侧两个 $Delta W ( phi.alt )$ 分支（上面的 $Delta phi.alt < 0$ 和下面的 $Delta phi.alt > 0$）的垂直分离是人为的（表 3.27 的 gnuplot 脚本中的“–(\$6–50)/10000.”“技巧”），为了清楚起见，它们实际上是叠加的], "figures/fig_3_52.jpg", width: 86%)

#fig("3.46", [能量增益$Delta W = q hat(V) sin phi.alt$ 在加速和减速周期内的相位跨度，从 200 keV 开始。左右两端$Delta W ( phi.alt )$分支的垂直分离是人为的], "figures/fig_3_53.jpg", width: 86%)

#fig("3.47", [左：质子的相对刚度偏移作为绕环距离的函数，在累积相移的作用下加速超过一半路径，然后减速回到初始能量。右图：轨道半径随着方位角距离的变化先增大后减小], "figures/fig_3_54.jpg", width: 86%)

对应的输入数据文件如表3.28所示。 图 3.48 显示了两个粒子以每圈 400 kV 的速率加速的情况，一个粒子由 $phi.alt_i = pi / 2$ 间隙处的初始相产生，约 52 圈后达到 20 MeV，另一个粒子由$phi.alt_i = 3 pi / 4$ 初始相产生，约 64 圈后达到 20 MeV。在后一种情况下，$pi / 4$相移是由初始路径长度偏移引起的

#eqblock($
delta s = beta c T_(upright("rf")) / 4 = 10.26647 upright(thin) c m
$)

如 OBJET 中指定（$beta c = 0.020648 c$ 是$E_i = 200$ keV 处的质子速度），产生 $delta phi.alt = omega_(upright("rf")) delta s thin / thin beta c = pi / 4$。图中的第三条曲线是针对 200 kV 电压和间隙$phi.alt = pi / 2$ 处的初始相位，在这种情况下，$cos ( phi.alt )$ 在约 4 MeV、32 圈处达到值 1，粒子开始减速。

#tabimg("3.28", [仿真输入数据文件：回旋加速器方程（式（3.26））。这需要一个均匀场，因为表 3.6 的 \[\#S\_60degSectorUnifB:\#E\_60degSectorUnifB\] 段已包含在此处。注意 CAVITE 下的 PRINT 指令：它会导致在 ZGOUBI.CAVITE.out 中打印出 CAVITE 计算数据。射线追踪，包括可以绘制的 RF 相位和离子能量（下面的 gnuplot 脚本，由 SYSTEM 调用，图 3.48）。OBJET 下的第二个粒子在闭合轨道上发射，其在电压间隙处的初始相位为 $pi / 2$。第一个和第三个粒子在 OBJET 处以初始纵向位移 $delta s = minus.plus 10.26647$ cm 离开，结果为$pi / 4$ 和 $3 pi / 4$ 电压间隙处的初始相位], "figures/tab_3_27.jpg", width: 90%)

(b) 能相关系。

图 3.49 给出了$phi.alt_i = frac(3 pi, 4)$ 和 $pi / 2$ 在三种不同间隙电压 $hat(V) = 100 thin 200$ 和 400 kV 下通过射线追踪获得的能量相位关系图以及理论期望值 (式（3.26）.

#exer("3.11", [回旋提取])

(a) 转弯之间的距离。

练习 3.3 的仿真输入数据，表3.8，可参考构建当前仿真文件的导引。

质子在均匀场$B_0 = 0.5$ T 中加速 26 圈，从 20 keV（刚性 $B O R O times D = 0.064624444 times 0.3162126 = 0.0204350634608$ T m，注入半径 $Y_0 = B R / B_0 = 4.08701269216$ cm）加速到 5.02 MeV。 RF 相位被忽略，因此使用 CAVITE\[IOPT = 3\]，间隙电压为 100 kV。表 3.29 给出了该模拟的输入数据文件。

加速轨道和匝间距离$Delta R$ 如图 3.50 所示。还显示了理论期望（慢加速情况下的式（3.27）（通常为图3.21的固定能量闭轨道配置），以供比较。

(b) 束流损耗。

解决此练习的指示：

– 具有高斯动量分布和均方根动量分布的束流 $delta p / p = 10^(- 3)$ 可以使用 MCOBJET 定义，

– 使用 REBELOTE 加速指定圈数，

– 可以使用 COLLIMA 模拟放置在两个连续匝之间中间的提取隔膜，放置在 REBELOTE 之后（一旦 REBELOTE do-loop 完成，执行指针将悄悄地继续超出 REBELOTE do-loop）。 COLLIMA 计数粒子停止。 FAISTORE（或 FAISCNL）可以放置在 COLLIMA 之后，以记录粒子数据：被 COLLIMA 停止的粒子将其 IEX 标记设置为 IEX = –4 \[16，查找 COLLIMA\]。

更改 REBELOTE 下 NPASS 的值以获得不同的加速圈数，以及相应的 COLLIMA 定位数据。

#fig("3.48", [质子能量与匝数的关系，(表 3.28) 电压 400 kV/匝的情况，两个质子分别具有初始相位 $pi / 2$ ($delta s = 0$) 和 $3 pi / 4$ ($delta s = 10.26647$) cm），使其达到 20 MeV 及以上。第三种情况，电压 200 kV/匝，初始阶段$pi / 2$ ($delta s = 0$)，最大能量为 4 MeV，并从那时开始减速。使用zpop获得的图表：菜单7； 1/5从ZGOUBI.fai读取； 2/\[39,2\] 对于 Y 与回合], "figures/fig_3_55.jpg", width: 86%)

#fig("3.49", [电压间隙到达相位的能量依赖性图，针对几个不同的间隙电压值$hat(V)$ 和初始相位$phi.alt_i$。标记来自射线追踪，针对$hat(V)$和$phi.alt_i$的各种值重复使用表3.28的输入数据文件。叠加实线来自理论（式（3.26）和图3.14）], "figures/fig_3_56.jpg", width: 86%)

(c) 更改场指数。

这里使用表 3.21 的回旋加速器模型，参考场$B_0 = 5$ kG 在 200 keV 轨道上，场指数 k = –0.03。质子加速了 26 圈，从 20 keV 加速到 5.02 MeV，如问题 (a) 所示。 20 keV 闭合轨道半径（作为注入半径）与问题（a）不同，因为指数 k = –0.03，可以使用 FIT 程序找到（表 3.30）；结果是$Y_0 = 4.0040586$厘米。

本练习的输入数据文件如表 3.31 所示。

得到的质子轨迹如图 3.51 所示（使用表 3.31 中给出的 gnuplot 脚本）。与（a）（图3.50）中的均匀场情况相比，这种情况下的加速轨道有很大不同，这是由于匝间距离的调制造成的，这是加速轨道（围绕局部动量半圆轨道弧）所经历的振荡运动的影响。通过引起径向调制以最大化隔膜位置处的匝间隔，可以利用这种效应来提高提取效率\[17\]。

(d) 优化提取。

通过优化注射条件$( x_0 thin x'_0 )$，可以最大限度地减少调制（或在最后一轮可能增强调制，以最大限度地减少提取时的损失）。

#exer("3.12", [6 维偏振束的加速和提取])

可以使用之前练习中的材料来设置此模拟。这里还没有完全开发，给出了导引方针。

#tabimg("3.29", [模拟输入数据文件：加速质子以检查$Delta R / R$ 在带有索引的偶极场中的演化。包含表 3.6 的 \#S\_180degSectorUnifB 到 \#E\_180degSectorUnifB 段], "figures/tab_3_28.jpg", width: 90%)

#fig("3.50", [左：在均匀场中以每转 200 keV 的速率加速轨道，从 20 keV 加速到 5.02 MeV，持续 26 圈。粗水平线（彩色）表示加速差距。右：根据射线追踪（标记）和理论（实线）得出的轨道间隔$Delta R$对半径的依赖关系；理论曲线假设 dE 小（绝热加速度，同心轨道），但 $Delta E = 200$ keV/turn 的情况并非如此], "figures/fig_3_57.jpg", width: 86%)

#tabimg("3.30", [仿真输入数据文件：使用 FIT 在存在非零索引 k 的情况下查找 20 keV 注入半径 INCLUDE 段取自表 3.21], "figures/tab_3_29.jpg", width: 90%)

#tabimg("3.31", [模拟输入数据文件：加速质子以检查$Delta R / R$在带有索引的偶极场中的演化。包含表 3.21 的 \[\#S\_60DegSectorR200:\#E\_60DegSectorR200\] 段], "figures/tab_3_30.jpg", width: 90%)

考虑练习 3.10a的回旋加速器模拟假设，本练习的输入数据文件可以根据表3.28构建，并进行一些修改，即：

– REBELOTE 下游，添加 1 米 DRIFT：“高能线”的胚胎，在提取时将束引导至其中；

– DRIFT 之前是 CHANGREF，将当前参考系置于加速轨道的最终坐标 Y 和 T 上；后者必须通过事先的射线追踪来确定；

#fig("3.51", [左：从 20 keV 到 5.02 MeV 的加速轨道，在具有指数的偶极子场中，以每转 200 keV 的速度运行 26 圈。粗水平线（彩色）表示加速差距。右：在第二个间隙处观察到的轨道间隔$Delta R$对半径的依赖关系], "figures/fig_3_58.jpg", width: 86%)

– 添加直方图（记录在 ZGOUBI.res 中），用于观察提取时束中横向和纵向粒子坐标密度。这会根据需要多次使用 HISTO。

#block(width: 100%, above: 0.8em, below: 0.4em)[
  #set par(first-line-indent: 0pt, leading: 0.7em)
  #set text(size: 7.9pt, fill: luma(108))
  开放获取 本章根据知识共享署名 4.0 国际许可证 (http:\//creativecommons.org/licenses/by/4.0/) 的条款获得许可，该许可证允许以任何媒介或格式使用、共享、改编、分发和复制，只要您对原作者和来源给予适当的认可，提供知识共享许可证的链接并表明是否进行了更改。除非材料的出处另有说明，本章中的图像或其他第三方材料均包含在本章的知识共享许可中。如果材料未包含在本章的知识共享许可中，并且您的预期用途不受法律法规允许或超出了允许的用途，则您将需要直接获得版权所有者的许可。
]

#heading(level: 2, outlined: true, bookmarked: true)[参考文献]

#bibitem("1", [A. Sessler, E. Wilson, Engines of Discovery. A Century of Particle Accelerators (World Scientific, 2007)])

#bibitem("2", [E.O. Lawrence, M.S. Livingston, Phys. Rev. 37, 1707 (1931); Phys. Rev. 38, 136, (1931); Phys. Rev. 40, 19 (1932)])

#bibitem("3", [Credit: Lawrence Berkeley National Laboratory. The Regents of the University of California, Lawrence Berkeley National Laboratory])

#bibitem("4", [E.O. Lawrence, M.S. Livingston, The production of high speed light ions without the use of high voltages. Phys. Rev. 40, 19–35 (1932)])

#bibitem("5", [M.S. Livingston, E.M. McMillan, History of the cyclotron. Phys. Today 12(10) (1959). https:\//escholarship.org/uc/item/29c6p35w])

#bibitem("6", [H.E. Bethe, M.E. Rose, Maximum energy obtainable from cyclotron. Phys. Rev. 52, 1254 (1937)ADShttps:\//doi.org/10.1103/PhysRev.52.1254.2])

#bibitem("7", [F.T. Cole, O Camelot! A Memoir of the MURA Years (1994). https:\//accelconf.web.cern.ch/c01/cyc2001/extra/Cole.pdf])

#bibitem("8", [L.H. Thomas, the paths of ions in the cyclotron. Phys. Rev. 54, 580, (1938); M.K. Craddock, AG focusing in the thomas cyclotron of 1938, in Proceedings of PAC09 (Vancouver, BC, Canada, FR5REP1)])

#bibitem("9", [T. Stammbach, Introduction to cyclotrons. CERN accelerator school, cyclotrons, linacs and their applications. IBM International Education Centre, La Hulpe, Belgium, 28 April-5 May 1994. Fig. 8; T. Stammbach, Introduction to Cyclotrons. CERN Yellow Report 96-02 (1996), Figure 8, page 15. Copyright/License CERN CC-BY-3.0 https:\//creativecommons.org/licenses/by/3.0, no change to the material])

#bibitem("10", [E. Baron et al., The GANIL injector, in Proceedings of the 7th International Conference on Cyclotrons and their Applications (Zürich, Switzerland, 1975). http:\//accelconf.web.cern.ch/c75/papers/b-05.pdf])

#bibitem("11", [L.B. Cohen, Cyclotrons and synchrocyclotrons, in Encyclopedia of Physics, Vol. XLIV, Nuclear Instrumentation I, ed. by S. Flūgge (Springer, 1959)])

#bibitem("12", [J. Le Duff, Longitudinal Beam Dynamics in Circular Accelerators (CERN Accelerator School, Jyvaskyla, Finland, 1992)])

#bibitem("13", [B.W. Montague, Polarized beams in high energy storage rings. Phys. Rep. (Rev. Sect. Phys. Lett.) 113(1), 1–96 (1984)])

#bibitem("14", [T. Roser, A. Zelensky, Private communication, BNL, June 2021. Günther Clausnitzer: History of Polarized Ion Source Developments, in International Workshop on Polarized Ion Sources and Polarized Gas Jets (KEK, Tsukuba, Japan, 1990). KEK Report 90–15, November 1990, ed. by Y. MORI. https:\//inis.iaea.org/collection/NCLCollectionStore/\_Public/22/051/22051667.pdf])

#bibitem("15", [F. Méot, Spin dynamics, in Polarized Beam Dynamics and Instrumentation in Particle Accelerators, USPAS Summer 2021 Spin Class Lectures (Springer Nature, Open Access, 2023). https:\//link.springer.com/book/10.1007/978-3-031-16715-7])

#bibitem("16", [F. Méot, Zgoubi Users’ Guide. https:\//www.osti.gov/biblio/1062013-zgoubi-users-guide. Sourceforge latest version: https:\//sourceforge.net/p/zgoubi/code/HEAD/tree/trunk/guide/Zgoubi.pdf])

#bibitem("17", [T. Stammbach, Introduction to Cyclotrons, in CERN Accelerator School, Cyclotrons, Linacs and Their Applications (IBM International Education Centre, La Hulpe, Belgium, 1994)])
