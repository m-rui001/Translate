#import "../template.typ": *

#heading(level: 1, outlined: true, bookmarked: true)[第 13 章　谱仪；质量分离器]

#abstract-box[
  #text(weight: "bold", fill: accent)[摘要]　本章介绍核物理谱仪和质量分离器光学系统。光学特性的讨论依赖于前面章节中介绍的概念和理论材料，或者在光学元件和关键字 (第 14 章) 中找到的材料。本章首先简要概述质量分离技术及其用途，然后提醒基础束流光学原理。质量分离的模拟基本上需要 ZGOUBI 库中的三个光学元件。 DIPOLE\[S\] 允许弯曲 EFB 和场索引；它还允许使用多个延伸的匀场极板；探测器平面，如果它们位于 DIPOLE\[S\] 的边缘场区域，可以使用选项 IDRT 引入（所有这一切，继承自 ZGOUBI 的从头开始谱仪设计能力）。 QUADRUPOLE（或 MULTIPOL）用于模拟聚焦元件，DRIFT 用于模拟无场部分。束流监控依赖于 FAISCEAU、FAISTORE、IL = 2 标志等。图形处理是使用 zpop 或 gnuplot 执行的，可能通过 SYSTEM 调用来实现。
]

#heading(level: 2, outlined: true, bookmarked: true)[13.1　引言]

自 20 世纪 60 年代以来，磁谱仪就出现在核物理设施的实验区域。它们曾经是核物理的大型仪器，因为用于目标核反应的电子束和质子束被同步加速器、直线加速器、微加速器提升到GeV范围。它们如今是粒子物理 TeV 对撞机设施 LHC 的技术大教堂。

谱仪旨在对目标反应产物进行动量​​分析。反应产物的空间和时间分离是在光学组件中实现的。本章仅讨论这些系统的光学部分，目标和探测器等其他组件不在讨论范围内。核物理磁光谱测定组件有时包括分析器部分：类似于谱仪光学系统的磁性结构，可能是对称的，其作用是将母束流与后者匹配，从而允许在反应目标处呈现清洁的、低动量扩散的母束流。多极子花了一些时间才出现在核物理谱仪中，除了十二极子之外什么都没有，无论如何，为了几何可接受的目的，还出现了大孔径的大磁铁。在 1950-1960 年代的早期，多极子是设计复杂的组件，因为计算机辅助磁体设计的方式很少——仍然需要几年的时间才能从磁场形状到磁体的反问题从常规计算工具中受益。

高分辨率质量分离器基于与谱仪类似的光学方法 - 毕竟，在质量分离器的焦平面上添加探测器使其成为谱仪。它们的作用是净化发送到实验的束流，在某些情况下，实验恰好是光谱测定。高阶多极（静电或磁性）常用于质量分离器，用于补偿光学像差，一些设计采用多达 20 极透镜。

#fig("13.1", [密歇根州立大学 NSCL 的反冲谱仪 SECAR，用于天体物理学研究 \[2\]。上游质量分离器净化束流], "figures/fig_13_0.jpg", width: 86%)

#fig("13.2", [INFN/LN Legnaro 的 PRISMA 重离子谱仪 \[3\]], "figures/fig_13_1.jpg", width: 86%)

#fig("13.3", [磁谱仪。左：SPEG，自 1985 年开始运行，此处显示其上游分析部分。 SPEG 是由该代码的早期开发者 Birien 和 Saby Valero \[4\] 使用 ZGOUBI 设计的。右：LISE \[5\]，用于原子物理和同位素研究], "figures/fig_13_2.png", width: 86%)

#fig("13.4", [MAMI microtron 设施 \[6\] 的 3 谱仪垂直组件，用于强子敲除和介子产生的横截面测量，包括 KAOS 谱仪 \[7\]], "figures/fig_13_3.jpg", width: 86%)

#fig("13.5", [HRS 质量分离器，正在 LP2IB 进行调试。红色箭头具体化了束流路径 \[9\]], "figures/fig_13_4.jpg", width: 86%)

如今，质量分离器和谱仪遍布全球加速器设施的放射性离子束 (RIB) 工厂：CERN、FRIB、GANIL、GSI、RIKEN、TRIUMF...（图 13.1、13.2、13.3、13.4 和 13.5）。

#heading(level: 2, outlined: true, bookmarked: true)[13.2　基本概念与公式]

横向空间中的质量分离利用磁场通过动量来区分粒子。同时进行目标反应产物的质量和电荷的测定。分离和区分方法包括通过视镜测量飞行时间、dE/dx 能量损失。这些光学组件的束流尺寸控制采用四极透镜、多极校正器、滤波、准直。由于其选择性，谱仪中的入射背景，例如准直系统上的束流散射、中子、裂变碎片、硬辐射、核反应母束流，可以在很大程度上从所需束流或检测到的信号中去除。

磁谱仪 \[1\]

磁谱仪是色散光学系统，它们根据粒子的 q/A 比来分离粒子。粒子轨迹偏转差异导致分离

#eqn("13.1", $
alpha = q / p integral_(cal(L)) B_y ( s ) d s
$)

穿过磁性组件的路径 $cal(L)$。

谱仪通常是成像系统，由引导场和聚焦场组成，设计用于在物体的焦面上提供图像，该物体是束流-目标相互作用体积。该成像过程中的“射线”是感兴趣粒子的轨迹。

偶极场引起的色散$D_x = Delta x / thin delta p / p$ 决定了焦平面中图像之间的距离$Delta x$，这是由动量的相对差异$delta p$ 产生的。谱仪的特征在于其分辨率

#eqn("13.2", $
R = Delta x / D_x
$)

其中 $Delta x$ 是允许在焦平面区分图像的最小必要间隔。

谱仪是大型几何和动量接收设备，由大间隙、宽径向范围的偶极子组成，具有扩展的场衰减。偶极 EFB 可以设计为具有大楔角以及二阶和高阶曲率（图 13.6），以减轻光学像差对分辨率的影响。因此，偶极子上的磁场基本上是不均匀的。区分粒子的能力取决于沿轨迹的场积分的准确性，而不是场的准确局部知识。事实上，对于给定的场积分，沿着轨迹在小范围$Delta s$上的局部场不均匀性$delta B_y$，导致弯曲角的扰动$delta B_y Delta s / B rho$，在沿路径的其他地方找到其补偿$- delta B_y Delta s$。局部场不均匀性的全局效应是图像在焦平面处的偏移，并且不影响分辨率。

#fig("13.6", [SATURNE 3 GeV 同步加速器上的 SPES II QDD 谱仪 \[10\]。 CONCORDE 四极、A1 和 A2 偶极是大型接受磁铁。 DP 和反向场的 D’P 是主束流的逃逸轴。中心轨迹定义了从目标到焦面的参考光轴], "figures/fig_13_5.png", width: 86%)

在磁场中运动的带电粒子受到洛伦兹力的作用

#eqn("13.3", $
bold("F") = q bold("v") times bold("B")
$)

决定了它们的轨迹。解决运动框架中的近轴光学问题（图1.2），以$bold("v") = ( v_x thin v_y thin v_s )$为速度矢量，

#eqblock($
v_x / v lt.double v thin quad v_y / v lt.double v thin quad v_s approx v
$)

需要定义一个参考光轴或一组参考光轴，在参考动量处的一般轨迹适当地分布在光学系统的动量接受范围内（图 13.6）。根据第 14.5.2 节中提醒的传输系数技术，确定后者的聚焦和光学像差特性。

近轴坐标输运方法使用磁场和边缘场的理论模型，可实现$10^(- 3)$量级的分辨率。为了使动量分辨率达到几个 $10^(- 4)$ 甚至更好，光学像差补偿到高阶至关重要，这需要射线追踪：洛伦兹力方程的数值分辨率，包括使用计算或测量的磁体 3D 场图。事实上，目标分辨率的场测量精度取决于场积分，而不是局部场，因此放宽了制造和匀场公差以及磁测量设备的复杂性。

谱仪特性

表征器件的各种参数，包括，

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [其焦面：图像扫过谱仪动量接受区域所定义的表面（图13.6）；],
    [•], [光学倍率：$M = ( upright("image width)/(object width)")$；这适用于水平和垂直平面；],
    [•], [色散，$D_x = Delta x / delta p / p$；],
    [•], [分辨率（式（13.2）：可测量的最小$delta p / p$；极限由典型标准$upright("(image width)") < ( upright("image offset ") Delta x ( delta p ) )$给出，因此最终分辨率为],
    [•], [立体角，数量级为$10^(- 3) - 10^(- 2)$ srd；较大的立体角会增加光学像差并使其补偿更加困难；],
    [•], [动量接受度$Delta p / p$：可达百分之几十；这决定了焦面的径向范围；],
    [•], [焦面的横向范围，两个平面；它决定了谱仪检测系统的体积；],
    [•], [传输系数（近轴方法，式（14.41），第 14.5.2 节）；它们表征了各种光学特性，例如：],
    [•], [$R_11$、$R_33$：分别为$M_x$和$M_y$放大倍数；],
    [•], [$R_12$ 和 $R_34$ 系数：表征聚焦；如果为空则点对点聚焦；],
    [•], [$R_21$、$R_43$：焦距的倒数：$R_21 = - 1 / f_x$、$R_43 = - 1 / f_y$：],
    [•], [$R_16$、$R_26$：水平色散及其导数；如果$R_26 = 0$，具有不同动量的束流平行地离开光学系统。],
  )
]

#eqblock($
R approx M_x / D_x times upright("(object width)")
$)

剪裁$integral B_y ( s ) thin d l$

场积分$integral B_y ( s ) thin d l$ 决定谱仪的分辨率。虽然在大型偶极子中达到超过$10^(- 3) tilde.op upright(" a few ") 10^(- 4)$的场均匀性是一个微妙的过程，但场积分的精度却可以更容易地达到$10^(- 4)$及以上。沿路径的局部场波动不会改变场积分，也不会改变聚焦特性。

可以采用多种方法来定制$integral B_y ( s ) thin d l$，通过这种方式调整聚焦性能并补偿光学像差，如下所示。

在零阶：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [在偶极子末端匀场，或者在更大范围内，],
    [•], [介绍极片\[4，图6\]；它们减小了间隙高度，因此以百分比水平更改$integral B_y ( s ) thin d l$（图13.7）。],
  )
]

#fig("13.7", [极片减小了间隙高度，因此将 $B_y$ 修改为 x 的函数], "figures/fig_13_6.png", width: 86%)

#fig("13.8", [楔角引入四极效应，$B_y Delta l = B_y x tan epsilon prop x$], "figures/fig_13_7.png", width: 86%)

在订单 1 处：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [如果谱仪包括四极透镜：对于四极透镜中大约恒定偏移 x 的轨迹，$Delta (integral B_y ( s ) thin d l) approx Delta B_y thin integral d l approx G x thin L$；],
    [•], [为局部场指数 n 塑造偶极子入口和/或出口区域的间隙（双曲线间隙）（如图 9.11，第 9.2.1 节 所示）。这在磁体末端引入了$B_y = B_0 (1 - n x / R)$形式的四极效应；],
    [•], [楔角$epsilon$（图 13.8）：$Delta (integral B_y ( s ) thin d l) = B_0 x tan epsilon$（更多信息请参见第 14.4.1 节）。],
  )
]

在 2 阶及以上，像差补偿：

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [塑造间隙，在场校正中引入六极杆和高阶项，产生$B_y = B_0 (1 - n x / R + frac(n ( n - 1 ), 2) x^2 / R^2 + dots.h.c)$；],
    [•], [如上所述，极片通过修改间隙来修改$B_y$（图13.7）； $x^k$\-效应的依赖性 (k = 1, 2,...) 也源于塑造它们的边界；],
    [•], [弯曲入口和/或出口偶极 EFB，图 13.9；这允许六极效应（抛物线曲率）：$Delta (integral B_y ( s ) thin d l) = b x + c x^2$；八极效应（立方曲率）：$Delta (integral B_y ( s ) thin d l) = b x + d x^3$；及以上，参见FRIB 的 SECAR 谱仪磁体，具有 4 次多项式 EFB 分析功能（图 13.10）。],
  )
]

#fig("13.9", [弯曲 EFB。偶极子左端：楔形和抛物线曲率，$B_y Delta l = A x + C x^2$。右端：楔形和立方曲率，$B_y Delta l = D x + E x^3$], "figures/fig_13_8.png", width: 86%)

#fig("13.10", [偶极磁体，其入口和出口 EFB 是使用四次多项式建模设计的 \[2\]], "figures/fig_13_9.png", width: 86%)

轨迹重建

可以采用多种方法来确定具有给定动量的粒子离开目标的角度。无论如何，输运系数法都不允许接受足够大的动量和角度。例如，SPES II 使用的方法如下 \[10, 11\]。

SPES II 测量的现场图。对于由目标坐标$p thin y_t thin theta_t thin phi.alt_t$定义的轨迹，假设$x_t approx 0$（“窄”目标），可以计算焦点处的坐标$x_f thin y_f thin theta_f thin phi.alt_f$。最终坐标的多项式展开可以从探测器测量数据中以一定的精度恢复前者。该插值多项式的系数是使用某种拟合方法根据轨迹计算确定的。另一方面，在焦点处检测到的粒子在飞行时间和动量方面具有很大的色散，这是谱仪的大动量和水平接受能力的结果。利用从之前的参数化中已知的动量 p（p 由轨迹与焦面的交点给出），以及以类似方法确定的轨迹长度依赖性$L ( x_f thin theta_f )$，可以通过使用测距仪进行时间测量，以 1 ns 分辨率导出沿轨迹的飞行时间。从重建中确定垂直坐标$y_t$允许在一定程度上另外抑制背景。

质量分离器

质量分离器可净化目标束流中的污染产物。这需要以 1/20,000 及以上的高质量分辨率分离成分。质量分辨率可以定义为\[8\]

#eqn("13.4", $
R = frac(D_m, 2 sigma_0 M_x + sigma_A)
$)

哪里

#eqn("13.5", $
D_m = frac(delta x, delta m / m) = 1 / 2 frac(delta x, delta p / p) = 1 / 2 D_x
$)

是质量色散，$sigma_0$ 物体宽度，$M_x$ 水平放大倍率，$sigma_A$ 由于像差而导致的图像宽度的增加。为了实现此功能，质量分离器包括静电元件，例如用于质量独立光学元件的透镜或维恩滤波器。静电元件在第 2 章中引入，维恩滤波器在第 12.2.4 节中引入。沿着这些系统传播的带电粒子受到力

#eqn("13.6", $
bold("F") = q ( bold("E") + bold("v") times bold("B") )
$)

决定了它们的轨迹。

上述关于谱仪光学元件的许多光学约束、特性和设计方法都适用于质量分离器。毕竟，这两个原因的目标是相似的：根据粒子的质量、能量或电荷来分离粒子。

第一种方法的设计采用与谱仪类似的近轴传输技术，但在质量分辨率方面取得的成果有限。为了使设计实现高质量分辨率，需要准确了解光学像差（包括运动学和场起源）。所有场缺陷都很重要：不均匀性、边缘场、重叠场……，并且它们的知识至关重要。这需要借助计算的 3D 磁场和静电场图，以及洛伦兹力式（13.6） 的数值分辨率。

#heading(level: 2, outlined: true, bookmarked: true)[13.3　练习]

注意：这些模拟的一些输入数据文件可在 ZGOUBI SourceForge 存储库中找到，网址为 https:\//SourceForge.net/p/ZGOUBI/code/HEAD/tree/branches/exemples/book/ZGOUBIMaterial/spectrometers/。

#exer("13.1", [核物理谱仪，SPES II])

解答13.1

SPES II QDD 谱仪（图 13.6 和 13.11）曾经在 SATURNE 2（见图 9.3 中的实验区域）和 CERN PS 上运行。其双D结构旨在允许使用EFB曲率校正光学像差。 SPES II 很好地适应了三体反应，因为两个粒子以接近零的入射角向前发射，具有相当的动量，可以在焦面同时检测到。三个平面的线室允许定位离开谱仪的粒子。

本练习中，SPES II 安装在 ZGOUBI 中。随后的数值模拟再现了其光学特性、分辨率等。此处使用分析场建模来模拟 SPES II 四极透镜和偶极子，但是使用场图（可追溯到 1970 年代初期的场测量）的类似模拟可在 ZGOUBI 示例 SourceForge 存储库 \[12\] 中找到（另请参阅 \[13，C 部分，第 1 节\]）。

#fig("13.11", [SPES II QDD 谱仪 \[10\]。表示了三个不同参考动量的光轴，它们从左侧的目标（“CIBLE”）开始，沿着 CONCORDE 四极轴，向下到达右侧的焦面。 A1、A2分别为45吨、60吨，含卷材], "figures/fig_13_10.png", width: 86%)

SPES II 偶极子 A1 和 A2（图 13.11）的入口和出口 EFB 的方向有助于聚焦，其形状用于补偿焦面处的像差超过接受角度。该光学元件使得具有零入射（即沿四极轴行进）的不同动量的轨迹在扩展的动量范围内基本上平行地从 A2 出来。

(a) 在ZGOUBI中安装SPES II，使用图13.11和表13.1数据。对于 A1 和 A2 的模拟，无所谓地使用 DIPOLE 或 DIPOLE-M（后者生成场图——这对用户来说是透明的——可以使用 DIPOLE-M\[IC = 1 或 2\] 打印出来）。设置 DIPOLE\[IL = 2\] 以获取沿 ZGOUBI.plt 中记录的质子路径的磁场 \[13，参见。偶极\]。

关于A1和A2边缘场的模拟：取与其20cm间隙相当的衰减程度。 第 14.3.3 节中给出的Enge系数（可以使用式（14.12）。

将 670 MeV/c 视为中心动量（因此，670 MeV/c 轨迹与参考光轴（图 13.11 中的“P.1”）重合）。

#tabcap("13.1")[SPES II 参数，补充图 13.11。 A1 60.5°扇区的下游边缘与A2 40°扇区的上游边缘平行，中心光轴垂直于两者；结果是 A1 的总偏差为 2.5 + 60.5 = 63 度。在 A2 中，出口 EFB 组合半径 $R_1 thin R_2$ 和直线段 $U_1$、$U_2$ 模拟三级曲率]
#block(width: 100%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
  #set text(size: 8.2pt)
  #table(
    columns: (20fr, 9fr, 14fr,),
    align: left + top,
    inset: 3pt,
    stroke: none,
    table.hline(stroke: 0.7pt),
    [动量分辨率], [], [ $approx 5 times 10^(- 4)$ ],
    [动量范围], [ % ], [ $plus.minus 18$ ],
    [角度接受 $Delta theta$（水平）、$Delta phi.alt$（垂直）], [毫拉德, 毫拉德], [ $plus.minus 50 thin plus.minus 100$ ],
    [立体角$Delta theta times Delta phi.alt$], [msrd], [ 20 ],
    [水平放大倍率], [], [ 0.5 ],
    table.cell(colspan: 3)[标称场，相关性],
    [标称场a], [T], [ 1.7 ],
    [中心动力], [MeV/c], [ 670 ],
    [焦距范围], [MeV/c], [ 550–790 ],
    [焦面角度b], [度], [ $approx 37$ ],
    [焦面曲率], [], [小号],
    table.cell(colspan: 3)[非名义域，依赖性],
    [最大场], [T], [ 1.9 ],
    table.cell(colspan: 3)[1.8T场情况],
    [– 中心动力], [MeV/c], [ 707 ],
    [– 800 MeV/c 时的焦点距离 c], [毫米], [ 40 ],
    table.cell(colspan: 3)[四极透镜，垂直聚焦],
    [标称坡度], [T/米], [ –6.155 ],
    table.cell(colspan: 3)[偶极子 A1d],
    [中心轨迹偏差], [度], [ 60 + 2.5 ],
    [入口 EFB 楔角 $theta$], [度], [ 17.5 ],
    [入口 EFB 曲率半径 $R_1 = R_2$], [厘米], [ –57.24 ],
    [退出 EFB 楔角 $theta$], [度], [ –10 ],
    [出口 EFB 曲率半径 $R_1 thin R_2$], [厘米], [ –158, –126 ],
    table.cell(colspan: 3)[偶极子 A2d],
    [中心轨迹偏差], [度], [ 40 ],
    [入口 EFB 楔角 $theta$], [度], [ 20 ],
    [出口 EFB 曲率半径 $R_1 thin R_2$], [厘米], [ –350, +800 ],
    [出口 EFB 直段$U_1$、$U_2$], [厘米], [ –26.5, +20.5 ],
    table.hline(stroke: 0.7pt),
  )
]

检查中心轨迹长度和从 A2 的出口角度。根据需要进行微调，包括实际偶极子场（在本练习中，如有必要，请分别为 A1 和 A2 偶极子供电）。例如，图像可用于定位腰部。或 AUTOREF，用于将移动框架自动移动到腰部。

使用 IL = 2 标志，生成 A1 和 A2 上动量区域 670 MeV/c 和 $plus.minus 18$% 中的磁场图。确保 A1 或 A2 边界处的场没有被截断。

使用 OBJET\[KOBJ = 1\] 和 IMAGES，找到焦平面相对于中心参考轴的角度，超过 $p_(upright("ref")) plus.minus 18$%。给出焦面在水平面上的足迹图。使用 AUTOREF\[IL = 2\] 重复。

检查 A2 出口处的$( partial x' / partial p / p )$ 值。

(b) 使用多维网格蒙特卡罗对象 MCOBJET\[KOBJ = 2\] 创建高斯子束，假设每个 200 个粒子，在三个动量，$p_0$ 和 $p_0 plus.minus delta p$ 以及 $delta p / p_0 lt.triple 1$，以及一些分歧$Delta theta times Delta phi.alt$。生成焦平面处的三个图像的图表，对于 $p_o = p_(upright("ref")) = 670 thin$MeV/c。生成水平相空间肖像。

使用该对象，找到初始束流立体角$Delta theta times Delta phi.alt = plus.minus 50 thin upright("mrad") thin times plus.minus 100 thin upright("mrad")$ 焦面中心的分辨率（以图像之间的距离等于其半宽度，作为图像分辨率标准）。

确定最大水平发散度$Delta theta$和垂直发散度值$Delta phi.alt$，适当保证$5 thin times 10^(- 4)$焦点中心分辨率。在 $plus.minus 18$% 动量抵消处重复。

#exer("13.2", [SPES III 谱仪])

解13.2

SATURNE 的 SPES III 是 Elbeck 谱仪，图 13.12。它用于研究 kaon 和 pion 稀有衰变通道。虽然它是普通传导偶极子，但它过去常常被通电至饱和场 3 特斯拉，以通常达到 3.4 T m 梁刚度。

#fig("13.12", [SPES III Elbeck 谱仪示意图，以及几组动量汇聚在焦面上], "figures/fig_13_11.png", width: 86%)

#tabcap("13.2")[SPES III 参数，补充图 13.12]
#block(width: 100%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
  #set text(size: 8.2pt)
  #table(
    columns: (18fr, 9fr, 9fr,),
    align: left + top,
    inset: 3pt,
    stroke: none,
    table.hline(stroke: 0.7pt),
    [动量分辨率], [], [? ],
    [最大场动量范围], [], [? ],
    [角度接受 $Delta theta$（水平）、$Delta phi.alt$（垂直）], [毫拉德, 毫拉德], [?,? ],
    [水平放大倍率], [], [? ],
    [上游漂移，从目标到偶极子], [厘米], [ 77.3627 ],
    table.cell(colspan: 3)[偶极子数据，3 T],
    [中心动力], [MeV/c], [? ],
    [焦距范围], [MeV/c], [? ],
    [焦面角度a], [度], [? ],
    [焦面曲率], [], [? ],
    table.cell(colspan: 3)[偶极子数据b],
    [中心轨迹半径 RM], [厘米], [ 200 ],
    [中心轨迹偏差], [度], [ 80 ],
    [入口 EFB 楔角 $theta$], [度], [ 0 ],
    [入口 EFB 直线段 $U_1 thin U_2$], [厘米], [ 0 ],
    [入口 EFB 曲率半径 $R_1 = R_2$], [厘米], [ –65 ],
    [退出 EFB 楔角 $theta$], [度], [ +69 ],
    [退出 EFB 直线段 $U_1 thin U_2$], [厘米], [ 0, $oo$ ],
    [出口 EFB 曲率半径 $R_1 thin R_2$], [厘米], [ 85, $oo$ ],
    table.hline(stroke: 0.7pt),
  )
]

大多数 SPES III 参数在表 13.2 中给出。问号已经被引入，它们将作为练习的一部分，根据适当的模拟及其结果来回答。根据需要，请参阅 SPES II 数据表 13.1 以澄清表 13.2 的问题。

关于几何接受度，待确定：水平方向，估计偶极子的径向尺寸，参见图13.12；垂直方向，取 20 厘米的偶极间隙。使用 CHAMBR 拒绝撞击室壁的颗粒。

在实验室框架中产生SPES III 的等磁场线，如图13.12 所示。 DIPOLE-M\[IC = 2\] 可用于从其 $B ( R thin theta )$ 分析模型获取场图。另一种方法是使用 OPTIONS\[CONSTY\] 并在弯曲平面中跟踪一组适当的光线。在这个 iso-B 示意图上叠加 π 介子轨迹。

#exer("13.3", [高分辨率质量分离器])

解13.3

Bordeaux LP2IB#footnote[波尔多 2 Infinis 物理实验室。]; 高分辨率质量分离器（图 13.5 和 13.13）是一种用于 GANIL DESIR 实验大厅的束流传输系统，专为 $1 pi mu$rad m 束流的分辨能力$Delta m / m = 31 thin 000$ 设计发射率。束流线由两个 90 度磁偶极子以及静电聚焦和校正透镜组成，采用对称布置以最大限度地减少像差 \[8\]。本练习中，HRS安装在ZGOUBI中。模拟焦平面处的离子传输和分离。这些数值模拟基于表 13.3 中给出的参数。

从物体到像平面的束流线具有以下结构

#eqblock($
upright("OBJECT") - d 1 - M Q 1 - d 2 - M Q 2 - d 3 - F S 1 - d 4 - F Q 1 - d 5 - D - d 6 -
$)

#eqblock($
upright(M) - d 6 - D - d 5 - F Q 2 - d 4 - F S 2 - d 3 - M Q 3 - d 2 - M Q 4 - d 1 - I M A G E
$)

在此序列中，d1-6 是漂移，MQ 表示匹配静电四极透镜，FS 表示六极杆，FQ 表示聚焦四极透镜，均为静电，D 表示具有 36 度楔角的 90 度磁偶极子。 M 是一个静电 20 极透镜，旨在校正像差，位于两个偶极子之间的中间。该线相对于后一个位置是对称的，以最大限度地减少像差。

#fig("13.13", [GANIL DESIR 实验厅的 LP2IB HRS 示意图。束流线关于其中距离横向平面对称，位于 M], "figures/fig_13_12.png", width: 86%)

#tabcap("13.3")[HRS-DESIR 参数。弯曲的 Enge 系数是通过磁铁的 OPERA 磁场图匹配获得的]
#block(width: 100%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
  #set text(size: 8.2pt)
  #table(
    columns: (10fr, 10fr, 24fr,),
    align: left + top,
    inset: 3pt,
    stroke: none,
    table.hline(stroke: 0.7pt),
    table.header(table.cell(colspan: 3)[弹丸]),
    table.hline(stroke: 0.4pt),
    [物种], [], [$""^132$Sn$""^(+)$],
    [弥撒], [keV], [ 122.95721 ],
    [动能], [keV], [ 60 ],
    [ $beta = v / c$ ], [], [ $0.9879 thin times 10^(- 3)$ ],
    [束流线长度], [厘米], [ 1004 ],
    [漂移长度，d1–d6], [厘米], [ 42, 10, 55, 6, 95.5, 75 ],
    table.cell(colspan: 3)[迪波莱萨],
    [弯曲半径], [厘米], [ 85 ],
    [角度], [度], [ 90 ],
    [楔角], [度], [ 36 ],
    table.cell(colspan: 3)[四极b、长度、电压c],
    [MQ1、MQ4], [厘米，V], [ 18.5, –680 ],
    [MQ2、MQ3], [厘米，V], [ 18.5, 770 ],
    [FS], [厘米，V], [11，待定],
    [FQ], [厘米，V], [ 22, –860 ],
    [M], [厘米，V], [ 30, 0 ],
    table.hline(stroke: 0.7pt),
  )
]

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [(a)], [在ZGOUBI中安装HRS 90度弯曲磁铁。 BEND或者DIPOLE都可以用，无所谓。考虑边缘场（Enge 模型的系数（参见第 14.3.3 节）在表 13.3 中给出）。产生其传输矩阵。给出沿参考轨道的磁场图。],
    [(b)], [安装 d1-MQ1-d2-MQ2-½d3 双透镜部分。 ELMULT 用于模拟这些四极透镜。考虑边缘场（Enge 系数在表 13.3 中给出）。使用 FIT\[2\]，找到物体下游 1.165 m 处双焦点的电压设置；给出传输矩阵。沿四极透镜上的 $Y = Z = 1$ cm 线产生静电场，并在 1.165 m 距离上产生一些 $""^132$Sn$""^(+)$ 轨迹。],
    [(c)], [组装线路的上游一半，从物体到多极 M 的中间。FQ1 透镜使束流水平发散并垂直会聚。水平发散导致束流占据整个偶极磁体接受范围，从而使质量分散最大化。偶极子的入口和出口楔角的综合作用在水平方向产生平行束流。中平面的聚焦条件在Y方向上是点到平行，在Z方向上是点到点和平行到平行。找到合适的 MQ1、MQ2 和 FQ1 电压。],
    [(d)], [组装从物体到图像焦平面的完整线。分离器的第二（对称）半部分将束流重新聚焦在图像焦平面上。使用 MQ1、MQ2、FQ1 分别与 MQ4、MQ3、FQ2 耦合（对于相等电压），将水平和垂直放大倍数限制为$plus.minus 1$（符号待定）。找到新的 MQ 和 FQ 设置。生成中间双焦点、线条中间和图像平面处的传输矩阵。检查质量色散值$D_m$，与预期进行比较。],
    [(e)], [射线追踪由三个高斯子束组成的 6000 个粒子物体，分别以 $Delta p / p = 0$ 和 $Delta p / p = plus.minus 5 thin times 10^(- 4)$ 为中心。对于每个子束，取 rms $delta p / p = 0$、rms 水平宽度 0.5 mm、rms 发散度 2 mrad。取零垂直尺寸。通过中央多极，使用/组合其最多 20 极组件中的任何一个，最大限度地减少像平面的像差。使用这些模拟来确定谱仪分辨率（式（13.4） 取决于 M 设置。],
    [(f)], [构建终聚焦处图像挤压的动画，同时 M 多极场分量缓慢递增。使用 REBELOTE\[IOPT = 1\] 循环缓慢增量，并使用 FAISTORE\[ZGOUBI.fai\] 记录每个增量的粒子数据（gnuplot 可用于动画图，从 ZGOUBI.fai 读取）。],
  )
]

#heading(level: 2, outlined: true, bookmarked: true)[13.4　本章习题解答：谱仪；质量分离器]

#exer("13.1", [核物理谱仪，SPES II])

(a) SPES II 的 ZGOUBI 输入数据文件。中心动量/光轴。

CONCORDE 四极透镜使用 QUADRUPO 进行模拟。这里没有考虑边缘场，它们可能是任意选择，但预计不会产生重大影响。

DIPOLE-M 和 DIPOLE 均使用，分别用于 A1 和 A2。输入数据的不同之处仅在于前者需要一些场地图网格划分数据（RMIN、RMAX 等）。

DIPOLE\[-M\] 所需的 A1 和 A2 偶极子数据以及从 13.1 推导出来的详细信息请参见表 13.4，使用 ZGOUBI 用户指南符号，参见。 图 14.13，第 14 章。这些数据包括 A1 超过 60.5 度的 AT 额外范围和 A2 超过 40 度的 AT 额外范围的上游和下游负漂移补偿。

特别是，使用$u = 87.5^compose$ A1 的角度定位（距入射光轴 2.5 度，图 13.11），并考虑到 A1 和 A2 各自的 AT 和 ACENT 值，有

#block(width: 100%, above: 0.35em, below: 0.55em)[
  #set par(first-line-indent: 0pt, leading: 0.8em, spacing: 0.45em)
  #grid(
    columns: (auto, 1fr),
    row-gutter: 0.72em,
    column-gutter: 0.55em,
    align: (right + top, left + top),
    [•], [A1 和 A2 入射角 $T_E = - A C E N T + omega^(+)$，],
    [•], [A1 出射角$T_S = A T - A C E N T + omega^(-) - 2.5$，],
    [•], [A2 出射角$T_S = A T - A C E N T + omega^(-)$，],
    [•], [A1 入口漂移补偿量为$- R M sin u tan ( T_E - u$)，],
    [•], [A2入口漂移补偿：$- R M tan T_E$，],
    [•], [A1和A2出口漂移补偿：$- R M tan T_S$，],
    [•], [A1入口半径$R_E = R M sin u / sin ( A C E N T - omega^(+) + u )$，],
    [•], [A2入口半径$R_E = R M / cos T_E$，],
    [•], [A1 和 A2 出口半径 $R_S$：预计接近 $R M / cos T_S$，最终进行微调，使参考轨道的径向坐标（位置 Y 和角度 T）在偶极子出口处为零。],
  )
]

#tabcap("13.4")[ZGOUBI形式主义中SPES II A1和A2的参数]
#block(width: 100%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
  #set text(size: 8.2pt)
  #table(
    columns: (6fr, 5fr, 16fr, 16fr,),
    align: left + top,
    inset: 3pt,
    stroke: none,
    table.hline(stroke: 0.7pt),
    [], [], [A1], [A2],
    [场], [公斤], [ 17 ], [ 17 ($times$1.0159) ],
    [ $omega^(+) - omega^(-)$ ], [度], [ 60.5 ], [ 40 ],
    [ $omega^(+)$ ], [度], [ 31 ], [ 20 ],
    [ $omega^(-)$ ], [度], [ –29.5 ], [ –20 ],
    [AT], [度], [ 107 ], [ 83 ],
    [口音], [度], [ 50 ], [ 44 ],
    [RM], [厘米], [ 131 ], [ 131 ],
    [ $T_E$ ], [度（弧度）], [ –19 (–0.3316) ], [ –24 (–0.41888) ],
    [ $T_S$ ], [度（弧度）], [ 27.5 (0.47997) ], [ 19 (0.3316) ],
    [入口漂移补偿], [厘米], [ –44.48117 ], [ –58.3249 ],
    [出口漂移补偿], [厘米], [ –68.19428 ], [ –45.1069 ],
    [ $R_E$ ], [厘米], [ 136.496 ], [ 138.5483 ],
    [ $R_S$ ], [厘米], [ 147.687 ], [ 138.5483 ],
    table.hline(stroke: 0.7pt),
  )
]

表 13.5 中给出了这些设置产生的输入数据文件。

#tabimg("13.5", [仿真输入数据文件SPES2\_IMAGES.inc：SPES II 谱仪，计算焦面图像。该文件还定义了 SPES2\_S 到 SPES2\_E 段，以便在后续练习中包含在内], "figures/tab_13_4.png", width: 90%)

通过这些几何设置，以及 A1 和 A2 中的 17 kG 场，以及 OBJET\[KOBJ = 1\] 中定义的初始条件，中心动量（此处设置为 $p_(upright("ref")) = 670$ MeV/c）在参考轴附近且几乎平行于参考轴离开 A2。

微调

最终，对 A2 中的场进行 1.0159 倍的微调（DIPOLE 系列的标度因子，表 13.5；DIPOLE-M 保持不变，标度因子为 1。）确保 670 MeV/c 轨迹接近 A2 下游的预期中心轴，并与后者平行（A1 和 A2 可以改变，可能是串联的，以取消注释FIT，下表13.5中的数据文件）。以下来自 ZGOUBI.res 的摘录显示，这种微调在图像位置产生$Y = - 1.993$ cm（到中心轴的距离）和$T = 0.001$ mrad（相对于中心轴的角度）：

#codefig("figures/fig_13_13.png", width: 90%)

这种微调在 A1 和 A2 之间的间隔中产生以下坐标（摘自 ZGOUBI.res）：

– A1 出口 FAISCEAU 下：

#codefig("figures/fig_13_14.png", width: 90%)

– A2 入口处 FAISCEAU 下方：

#codefig("figures/fig_13_15.png", width: 90%)

这些数据显示相对于 A1 和 A2 之间的理论参考光轴，残余径向偏移：$Y approx 3.5$ cm，残余入射：$T approx - 4$ mrad。差异足够小，可以忽略（练习的目的不是对三体稀有衰变反应进行精细分析！）。

#tabcap("13.6")[目标到图像的距离（以毫米为单位），来自射线追踪，第一行，以及用于比较的图 13.11，第二行]
#block(width: 100%, above: 0.3em, below: 0.8em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.68em, spacing: 0.4em)
  #set text(size: 8.2pt)
  #table(
    columns: (6fr, 6fr, 9fr, 6fr,),
    align: left + top,
    inset: 3pt,
    stroke: none,
    table.hline(stroke: 0.7pt),
    [势头], [ –18% ], [670 MeV/c], [ +18% ],
    [射线追踪], [ 6787 ], [ 7140 ], [ 7515 ],
    [图13.11], [ 6228 ], [ 7168 ], [ 7678 ],
    table.hline(stroke: 0.7pt),
  )
]

最后，从图像中还可以得到从目标（在 OBJET 处）到焦平面的距离为 7.139608 m，而图 13.11 的 670 MeV/c 参考显示路径长度为

#eqblock($
600 + 400 + 730 + 1310 thin ( 60.5 + 40 ) pi / 180 + 1300 + 1840 = 7167.8 upright(thin) m m
$)

两个距离之间的一致性为$< 0.5$% 水平。

根据下面详述的进一步射线追踪结果，表 13.6 总结了从目标到焦点图像的距离。对于较低动量观察到较大的相对差异，这可能是边缘场的影响：与较高动量相比，较低动量在边缘场区域中行进相对较长的距离，图 13.14。

沿轨迹的场

在OBJET\[KOBJ = 1\]中，表13.5，在$plus.minus 18$%处添加几组动量，如下所示：

#codefig("figures/fig_13_16.png", width: 90%)

在 DIPOLE\[–M\] 下设置 IL = 2。 ZGOUBI.plt 中记录的逐步现场数据图显示了偶极子双峰上合理的 $B_Z ( s )$，图 13.14。在动量区域 $p_(upright("ref")) = 670$ MeV/c 和 $p_(upright("ref")) plus.minus 18$% 的水平束流开口$plus.minus 20$ mrad 内，未观察到 A1 或 A2 边界处的场截断。

#fig("13.14", [穿过 A1 和 A2 偶极子的磁场，沿动量轨迹 $p_(upright("ref")) = 670$ MeV/c 和 $p_(upright("ref")) plus.minus 18$%（分别为绿色/实线、红色/点线、蓝色/虚线），每种情况下与目标的三个水平起飞角度：T = 0 和$plus.minus 20$ 毫弧度。较低的动量通过 A2 经历强烈的场不均匀性。使用zpop获得的图表，菜单7：1/1打开ZGOUBI.plt； 2/\[6, 32\] $B_Z$ 与 s； 7 绘制], "figures/fig_13_17.png", width: 86%)

焦面的倾斜角度，使用IMAGES

使用 OBJET\[KOBJ = 1\]，IMAGES 将识别动量组并生成其各自图像的位置。

有关每个动量组的信息包括其图像的径向距离（Y 坐标）以及后者到垂直于参考的平面（X 坐标）的距离。 FAISCEAU 下的水平角，T，1 号轨迹是所关心的动量与中心光轴的角度。例如：

– 情况 D = 1.18：

#codefig("figures/fig_13_18.png", width: 90%)

– 情况 D = 0.82：

#codefig("figures/fig_13_19.png", width: 90%)

在下面的 OBJET 中，组数增加到 61，以获得一组密集的 (X, Y) 图像位置坐标：

#codefig("figures/fig_13_20.png", width: 90%)

使用这 61 个动量组运行表 13.5 的输入数据文件会生成图 13.15 的图（对 gnuplot 的 SYSTEM 调用的效果，图的底部）。

#fig("13.15", [焦面在 (X, Y) 弯曲平面（正方形）中的足迹，及其与中心动量轴的角度（圆形，右侧垂直轴）—$X approx 0$ 区域中的不连续性是由 X 和 $Y arrow.r 0$ 造成的。下面的 gnuplot 文件用于生成此图表，从 ZGOUBI.res 获取数据], "figures/fig_13_21.png", width: 86%)

使用 AUTOREF

AUTOREF\[I = 2\] 可用于类似的结果，因为它导致移动框架定位在腰部位置，其纵轴与粒子 1 的速度矢量对齐\[13，查找索引，AUTOREF\]。使用表13.5的仿真数据文件，改为OBJET\[KOBJ = 5\]并在末尾添加AUTOREF。后者之后还添加了 MATRIX，以获得$R_26$ 一阶传输系数。考虑三个不同的动量：$p_(upright("ref")) = 670$ MeV/c 和$p_(upright("ref")) plus.minus 18$%，该文件运行三次（可以使用 REBELOTE\[IOPT = 1\]，以在更大的动量集上重复），OBJET\[KOBJ = 5\] 中的参考动量分别连续取为 1、1.18 和 0.82。 AUTOREF 和 MATRIX 结果如下（摘录）：

$bullet$动量$p_(upright("ref")) + 18$%。

#codefig("figures/fig_13_22.png", width: 90%)

$bullet$ 动量 $p_(upright("ref")) = 670$ MeV/c

#codefig("figures/fig_13_23.png", width: 90%)

$bullet$动量$p_(upright("ref")) - 18$%。

#codefig("figures/fig_13_24.png", width: 90%)

这说明

– 两个动量$p_(upright("ref")) = 670 plus.minus 18$% MeV 处的参考轨迹分别与$p_(upright("ref")) = 670$ MeV/c 中心轨迹成-0.144265986 度和1.590332936 度角。这是一个小角度，并且$R_26 = partial x' / ( partial p / p ) approx 0$，所有三个动量都较小，正如预期的那样。这证实了焦平面上$plus.minus 18$%动量跨度的平行退出轨迹的预期属性；

– 忽略焦面的曲率和其他变形，它与中心光线的角度接近

#eqblock($
upright("atan") frac(Y C, X C) = upright("atan") frac(54.49 - 2, 110.6 - 3.6) approx 26^compose quad upright("and ") upright("atan") frac(Y C, X C) = upright("atan") frac(50.9 + 2, 62.8 + 3.6) approx 38^compose
$)

分别位于中轴的低动量侧和高动量侧，与第一种方法的预期大致相同，图 13.15。动量扫描可以以类似的方式执行，使用 REBELOTE\[IOPT = 1\] 迭代谱仪，在每次迭代时更改 OBJET 中的 D 坐标（相对刚度）。

$( partial x' / partial p / p )$ A2 出口处的值。

$R_26 = ( partial x' / partial p / p )$ 预计在较大的动量范围内为零或接近于零。这是不同动量平行出现的条件。之前的模拟给出了答案。

出于好奇，表 13.7 给出了获得类似结果的不同方法。该模拟使用 OBJET\[5.N\]（此处 N = 20）与 MATRIX 同时计算一系列超过 670 MeV/c ± 18% 范围的输运矩阵。 N = 20 矩阵中的每一个都是参考每 13 个粒子集中第一个粒子的轨迹来计算的。该粒子使 OBJET 的横坐标为空，这正是此处所需要的。

#tabimg("13.7", [模拟输入数据文件：SPES II 谱仪。焦面上的图像], "figures/tab_13_6.png", width: 90%)

传输矩阵可以在 ZGOUBI.res 中找到，对于所考虑的 5 个动量中的每一个，$p_(upright("ref")) = 670$ MeV/c、$p_(upright("ref")) plus.minus 9$%、$p_(upright("ref")) plus.minus 18$%。 （另一种可能性是使用 MATRIX\[PRINT\] 将传输系数 $R_(i j)$ 记录到 ZGOUBI.MATRIX.out）。矩阵第二行最右边的项是色散导数$R_26 = D'_x$。表 13.7 中给出的 gnuplot 脚本绘制了$R_26 ( p / p_(upright("ref")) )$，图 13.16。

#fig("13.16", [SPES II $R_26$（从目标到焦面）相对于$p = 670 thin upright("MeV/c") thin plus.minus 18 %$的演变], "figures/fig_13_25.png", width: 86%)

(b) 谱仪分辨率。

表13.5的模拟数据文件可以使用和修改/完成如下：

– 以 OBJET\[KOBJ = 1\] 替换 MCOBJET\[KOBJ = 2\]，格式如下：

#codefig("figures/fig_13_26.png", width: 90%)

– 通过在 HISTO 之前引入 FOCALE\[XL = 到图像的距离\]，移动图像上的观察位置；

– 添加 HISTO 关键字以获取该位置的坐标直方图，并在 ZGOUBI.res 中打印出来（图 13.17）。

#fig("13.17", [HISTO 结果，在 ZGOUBI.res 执行列表中。焦点表面处的粒子动量直方图 \[13，C 部分，第 1 节\] \[12\]], "figures/fig_13_27.png", width: 86%)

直方图也可以使用 zpop 或其他图形工具从 ZGOUBI.fai 读取最终坐标（在焦点表面）来获得。后者是通过在输入数据文件底部添加 FAISTORE\[FNAME = ZGOUBI.fai\] 生成的。

从这些模拟中，考虑到 SPES II 几何验收数据（来自表 13.1），完成上述 MCOBJET\[KOBJ = 2\]，并假设一些图像分离标准，例如两幅图像之间的距离$gt.eq$ 图像宽度，可以推导出焦表面处的谱仪分辨率。该模拟的预期结果是在 $plus.minus 18$% 动量范围内的 $Delta p / p approx 10^(- 3) tilde.op 5 times 10^(- 4)$。

更多详情，请参阅ZGOUBI用户指南\[13，C部分，第 1 节\]。

#exer("13.2", [SPES III 谱仪])

SPES III 的 ZGOUBI 输入数据文件如表 13.8 所示。使用DIPOLE-M时，它首先制作一个场图，然后ZGOUBI通过该场图推动π介子。 DIPOLE-M\[IC = 2\] 将该场图记录在 ZGOUBI.map 中，zpop 可以读取该图以生成各种磁场图，包括等值线。

Zpop 计算并绘制等磁场线。它允许叠加从ZGOUBI.plt读取的轨迹，结果如图13.18所示。

用缺失的数据填充表 13.2 留给读者——之前的 SPES II 练习可以作为导引。

其他详细信息，包括π介子束和衰变μ介子束在焦平面处的直方图，请参阅ZGOUBI用户指南\[13，C部分，第 3 节\]。

#tabimg("13.8", [SPES III 模拟输入数据文件。如果需要，可以通过取消注释 PARTICUL 并添加 MCDESINT\[M\@=muon Mass\] 命令来触发飞行中的 pion 衰变。如果是这样，衰变产生的μ子也将被追踪], "figures/tab_13_7.png", width: 90%)

#fig("13.18", [等磁场线，以及五种不同动量下的π介子轨迹，使用 DIPOLE-M。使用zpop获得的图表，菜单7：1/1打开ZGOUBI.plt； 2/\[48, 42\] 对于 Y(X)，实验室坐标系； 7 绘制。使用菜单 8 叠加场线，打开由 DIPOLE-M\[IC = 2\] 生成的 ZGOUBI.map], "figures/fig_13_28.png", width: 86%)

#exer("13.3", [高分辨率质量分离器])

(a) 90 度弯曲模拟的输入数据文件在 13.9 中给出，由表 13.3 中给出的参数得出。

#tabimg("13.9", [模拟输入数据文件：使用 BEND（顶部）或使用 DIPOLE（底部）进行 HRS 90 度弯曲。这两个问题是叠加在一起的，ZGOUBI 允许这样做。此序列定义了 HRS-BEND\_S:HRS-BEND\_E 和 HRS-DIPOLE\_S:HRS-DIPOLE\_E 段，以便在后续练习中包含在内], "figures/tab_13_8.png", width: 90%)

传输矩阵

BEND 的传输矩阵，摘自 ZGOUBI.res：

#codefig("figures/fig_13_29.png", width: 90%)

DIPOLE 的传输矩阵，摘自 ZGOUBI.res：

#codefig("figures/fig_13_30.png", width: 90%)

注意硬边缘模型中水平传输系数理论值的一致性（式（14.7）与$phi.alt = 90$度偏差和$alpha = 36$度楔角）：

#eqblock($
r 11 = frac(cos ( phi.alt - alpha ), cos alpha) = 0.72654 & & r 16 = R M ( 1 - cos phi.alt ) = 0.85\
r 21 = - frac(1, R M) frac(sin ( phi.alt - 2 alpha ), cos^2 alpha) = - 0.55545 & & r 26 = sin phi.alt + ( 1 - cos phi.alt ) tan alpha = 1.7265
$)

垂直系数的一致性不太好，即

#eqblock($
r 33 = 1 - phi.alt tan alpha = - 0.14125 & & r 34 = R M phi.alt = 1.3351\
r 43 = - frac(tan alpha, R M) ( 2 - phi.alt tan alpha ) = - 0.73402 & & r 44 = 1 - phi.alt tan alpha = - 0.14125
$)

如果考虑到边缘场范围的修正，这应该会有所改善。 式（14.19）和14.20详细说明了如何做到这一点，它需要计算$I_1$积分，可以使用Enge边缘场模型进行衰减（仿真数据文件中提供的系数$C_0 - C_5$，表13.9）。从那里，可以包括对楔角的一阶修正$psi$。这个练习留给读者。请注意，zpop 有一个选项可以根据场衰减轮廓计算$I_1$，即菜单 8（分析/图形）、子菜单 18（边缘场匹配）。

沿轨迹的场。

在 BEND 和 DIPOLE 下设置 IL = 2（或者，另一种可能性，使用 OPTIONS\[.plt, 2\]）。图 13.19 给出了场图。

#fig("13.19", [垂直磁场分量 $B_Z ( s )$ 沿参考轴并沿用 $Z = 2$ cm 发射的轨迹，穿过 BEND 和 DIPOLE。两个磁铁的$B_Z ( s )$曲线叠加得很好，在这个尺度上无法区分它们。入口 EFB 的过冲适用于 $Z = 2$ cm 的情况。使用zpop获得的图表，菜单7：1/1打开ZGOUBI.plt； 2/\[6, 32\] $B_Z$ 与 s； 7 绘制], "figures/fig_13_31.png", width: 86%)

(b) 调整四极透镜双极

输入数据文件如表 13.10 所示。 FIT 找到用于点对点成像的 MQ1 和 MQ2 电压。

#tabimg("13.10", [仿真输入数据文件 MQdoublet.inc：d1-MQ1-d2-MQ2-½d3 四极双峰部分。该列表定义了 HRS-MQ1-2\_S:HRS-MQ1-2\_E 段，以便在后续练习中包含在内], "figures/tab_13_9.png", width: 90%)

传输矩阵、场、轨迹

点对点成像的传输矩阵，摘自ZGOUBI.res：

#codefig("figures/fig_13_32.png", width: 90%)

沿$Y = Z = 1$ cm 线的场如图 13.20 所示。点对点成像如图13.21所示。这些图表是通过设置 ELMULT\[IL = 2\] 从 ZGOUBI.plt 中记录的数据获得的。

#fig("13.20", [电场分量$E_Z$。使用zpop获得的图表，菜单7：1/1打开ZGOUBI.plt； 2/\[8, 35\] $E_Z$ 与 X； 7 绘制], "figures/fig_13_33.png", width: 86%)

#fig("13.21", [离开物体的四个轨迹为 $Y'_0 = plus.minus 10$ mrad（红色，最大偏移）和 $Z'_0 = plus.minus 10$ mrad（蓝色）。使用zpop获得的图表，菜单7：1/1打开ZGOUBI.plt； Y（和 Z）与 s 的关系为 2/\[6, 2\]（和 2/\[6, 4\]）； 7 绘制], "figures/fig_13_34.png", width: 86%)

(c) 调整多极 M 中间的传输。

径向点到平行聚焦需要$R_22 = 0$。轴向点对点和平行对平行聚焦需要$R_34 = 0$和$R_43 = 0$。

匹配前，从物体到下游 502.0177 cm 的 M 多极子中间的传输矩阵为（摘自 ZGOUBI.res）：

#codefig("figures/fig_13_35.png", width: 90%)

$R_22$ 几乎为零，$R_34$ 和 $R_43$ 很小，是匹配过程的良好起点。这是通过运行输入数据文件来完成的，表 13.11。 FIT状态如下（摘自ZGOUBI.res）：

#codefig("figures/fig_13_36.png", width: 90%)

#tabimg("13.11", [仿真输入数据文件 objetToM.dat：从物平面到多极 M 的中间。FIT 程序为 $R_22 = 0$、$R_34 = 0$ 和 $R_43 = 0$ 找到正确的 MQ1、MQ2 和 FQ1 电压。此处包含的 FS-FQ.inc 文件由 (表 13.3) ½d3-FS1-d4-FQ1-d5 组成], "figures/tab_13_10.png", width: 90%)

它显示出向预期的 $R_22 = 0$、$R_34 = 0$ 和 $R_43 = 0$ 的收敛。这是通过四极电压获得的：

#eqblock($
M Q 1 : - 694.57599 thin upright("V") thin #h(2em) M Q 1 : 839.78984 thin upright("V") thin #h(2em) F Q 1 : - 909.05344 thin upright("V")
$)

生成的传输矩阵为（摘自 ZGOUBI.res）：

#codefig("figures/fig_13_37.png", width: 90%)

(d) 调整终聚焦处的传输。

一条完整的 HRS 线是通过逆向延长上游一半而获得的，表 13.11。现在将 $R_11 thin R_22$ 约束为 -1，将 $R_33 thin R_44$ 约束为 1，使用 MQ1、MQ2、FQ1 作为变量，分别与 MQ4、MQ3、FQ2 相结合。所需的 FIT 数据为：

#codefig("figures/fig_13_38.png", width: 90%)

有了这些变量和约束，FIT的最终状态是：

#codefig("figures/fig_13_39.png", width: 90%)

正如预期的那样。它表明这需要以下调整后的四极电压：

#eqblock($
M Q 1 thin M Q 4 / - 694.58 thin M Q 2 thin M Q 3 / + 839.79 thin F Q 1 thin F Q 2 / - 909.05
$)

经过这些电压调整，第一个焦点处的传输矩阵仍然接近点对点聚焦，两个平面：

#codefig("figures/fig_13_40.png", width: 90%)

多极中间的传输矩阵仍然接近于零$R_22 thin R_34 thin R_43$：

#codefig("figures/fig_13_41.png", width: 90%)

终聚焦处的矩阵具有预期的 $R_11 = R_22 = - 1$ 和 $R_33 = R_44 = + 1$：

#codefig("figures/fig_13_42.png", width: 90%)

根据该矩阵，质量色散 (式（13.5）) 为

#eqblock($
D_m = 1 / 2 D_x = - 33.6 thin upright("cm/%")
$)

相当接近预期的 $D_m approx 31$ cm/% 设计值 \[8\]。

(e) 6000 个粒子的初始物体。最小化二阶像差。

#tabimg("13.12", [输入数据文件：跟踪从物体到最终图像平面的 6,000 个 $upright("Sn132")^(+)$ 离子], "figures/tab_13_11.png", width: 90%)

要跟踪 6000 个粒子的初始对象，在之前的传输系数模拟中，将 OBJET\[KOBJ = 5\] 更改为蒙特卡洛对象定义。其格式和功能在 \[13, cf. MCOBJET，第 6.2 节\]。还添加 FAISTORE\[FNAME = ZGOUBI.fai FF\]，其中 FF 是放置在图像平面位置、线末端的 LABEL1（如“‘MARKER’FF”）。表 13.12 给出了结果输入数据文件。它从 HRSComplete.inc 文件（INCLUDE 语句）中获取段 \[HRS-MQ1-2\_S:FF\]，它是完整的 HRS 行序列（与问题 (d) 中使用的相同）。

#fig("13.22", [在HRS-DESIR的终聚焦处，对于三种不同的动量，$p = 121.46962 plus.minus 5 thin times 10^(- 4)$ MeV/c：水平相空间(Y’,Y)、垂直相空间(Z’Z)和(Y,Z)横截面。这些结果是在考虑两个 90 度弯曲的两个 EFB 处的二级 EFB 曲率（六极效应，图 13.9）而获得的], "figures/fig_13_43.png", width: 86%)

结果如图 13.22 所示。这些结果实际上是通过适当设置中面多极M来获得的，这减少了六极像差。找到必要的 M 分量留给读者； FIT\[IC = 3 或 4\] 可用于此目的。请注意，类似的模拟可以在 ZGOUBI SourceForge 存储库 https:\//SourceForge.net/p/ZGOUBI/code/HEAD/tree/branches/exemples/ 文件夹中找到。

图13.23进一步推动了高阶像差的最小化：设置M的六极、八极、十极、十二极和20极分量以最小化图像尺寸。本例中的初始物体由 300 个粒子组成，并且仅具有水平发散（粒子的初始 Y、Z 和 P 为零）。

#fig("13.23", [HRS-DESIR 终聚焦处中心动量的水平相空间，高阶像差逐渐最小化。该过程从未使用 M 的初始条件（Y 偏移较大的曲线）开始。最小化涉及 M 的六极、八极、十极、十二极和 20 极分量], "figures/fig_13_44.png", width: 86%)

(f) 图像挤压的动画。

图 13.23 显示了图像挤压动画的摘录。挤压本质上依赖于 REBELOTE\[IOPT = 1\] 的使用，它循环 M 多极中一组非线性场分量的不同值。 ZGOUBI 输入文件可以在 \[14\] 中找到。动画从 ZGOUBI.fai 样式文件中读取数据。

该模拟的文件可在 ZGOUBI SourceForge 存储库中找到：https:\//SourceForge.net/p/ZGOUBI/code/HEAD/tree/branches/exemples/book/ZGOUBIMaterial/spectrometers/HRS-DESIR\_massSeparator/animation。

#block(width: 100%, above: 0.8em, below: 0.4em)[
  #set par(first-line-indent: 0pt, leading: 0.7em)
  #set text(size: 7.9pt, fill: luma(108))
  开放获取 本章根据知识共享署名 4.0 国际许可证 (http:\//creativecommons.org/licenses/by/4.0/) 的条款获得许可，该许可证允许以任何媒介或格式使用、共享、改编、分发和复制，只要您对原作者和来源给予适当的认可，提供知识共享许可证的链接并表明是否进行了更改。除非材料的出处另有说明，本章中的图像或其他第三方材料均包含在本章的知识共享许可中。如果材料未包含在本章的知识共享许可中，并且您的预期用途不受法律法规允许或超出了允许的用途，则您将需要直接获得版权所有者的许可。
]

#heading(level: 2, outlined: true, bookmarked: true)[参考文献]

#bibitem("1", [J. Saudinos, Spectrométrie magnétique. Ecole d’été des Houches “Méthodes expérimentales en physique nucléaire” (1974)])

#bibitem("2", [F. Bødker et al., Magnets and Wien filters for SECAR, in Proceedings of IPAC2017 (Copenhagen, Denmark TUPVA051). Figure 13.1: copyrights under license CC-BY-3.0, https:\//creativecommons.org/licenses/by/3.0; no change to the material])

#bibitem("3", [Lezione 10: Magnetic Spectrometers. INFI LN-Legnaro, Italy. Figure 13.2: credit Dr. L. Corradi and Dr. E. Fioretto, INFN-LNL])

#bibitem("4", [L. Bianchi et al., SPEG: An energy loss spectrometer for GANIL. NIM A 276(3), 509–520 (1989)ADShttps:\//doi.org/10.1016/0168-9002(89)90577-9])

#bibitem("5", [L. Perrot et al., Status of the CAVIAR detector at LISE-GANIL. https:\//accelconf.web.cern.ch/HIAT2009/papers/g-02.pdf Figure 13.3, LISE: copyrights under license CC-BY-3.0, https:\//creativecommons.org/licenses/by/3.0; no change to the material])

#bibitem("6", [R. Heine et al., Extension of the 3-spectrometer beam transport line for the KAOS spectrometer at MAMI and recent status of MAMI, in MOPZ037 Proceedings of IPAC2011 (San Sebastián, Spain). Figure 13.4: copyrights under license CC-BY-3.0, https:\//creativecommons.org/licenses/by/3.0; no change to the material])

#bibitem("7", [A. Tkatchenko, F. Méot, Calculs optiques pour le spectromètre à kaons de GSI. Rapport Interne CEA/LNS/GT/88-07, Saclay (1988)])

#bibitem("8", [T. Kurtukian-Nieto et al., SPIRAL2/DESIR High Resolution Mass Separator. NIM B Volume 317, Part B, 2013, pp. 284–289. https:\//accelconf.web.cern.ch/ipac2021/papers/mopab264.pdf])

#bibitem("9", [J. Michaud et al., Commissioning of the DESIR high-resolution separator at CENB-G, in 12th International Particle Accelerator Conference IPAC2021 (Campinas, SP, Brazil). Figures 13.5, 13.13: copyrights under license CC-BY-3.0, https:\//creativecommons.org/licenses/by/3.0; no change to the material])

#bibitem("10", [J. Thirion, P. Birien, Le Spectromètre II. Rapport Interne DPh-N ME, CEA Saclay (1975)])

#bibitem("11", [H. Catz, Le Spectromètre SPES II (CEA Saclay, circa, Rapport Interne DPh-N ME, 1975)])

#bibitem("12", [SPES II input data files for Zgoubi simulations, using the early 1970s measured field maps of the three magnets, are available at https:\//sourceforge.net/p/zgoubi/code/HEAD/tree/branches/exemples/spectrometers/spes2\_spectrometer/usingFieldMaps/])

#bibitem("13", [F. Méot, Zgoubi Users’ Guide. https:\//www.osti.gov/biblio/1062013-zgoubi-users-guide. An up-to-date version of the guide can be found at: https:\//sourceforge.net/p/zgoubi/code/HEAD/tree/trunk/guide/Zgoubi.pdf])

#bibitem("14", [An animation of DESIR-HRS image squeeze using gnuplot, reading data from a zgoubi.fai style file, can be found at https:\//sourceforge.net/p/zgoubi/code/HEAD/tree/branches/exemples/CENBG/HRS-DESIR/animationAtFinalFocus/])

波尔多 2 Infinis 物理实验室。
