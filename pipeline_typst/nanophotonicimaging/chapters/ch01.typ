#import "../template.typ": *
#chapter(1, "STED 纳米显微术")[
#chap-author[Alexander Egner、Claudia Geisler、René Siegmund]
#chap-affil[德国格廷根激光实验室（Laser-Laboratorium Göttingen），Hans-Adolf-Krebs-Weg 1，37077 Göttingen，德国]

#epigraph([对显微镜的每一种理解，其第一步都是……熟悉这样一个观念：它是自成一类的事物。], attr: [Ernst Abbe [1]])

= 荧光显微术基础

本节介绍荧光显微术的基础知识。我们从物镜焦斑内的强度分布出发，讨论成像过程并推导经典的衍射极限分辨率公式；随后介绍共聚焦探测的原理。

== 矢量衍射理论与焦斑内的强度分布

光学系统焦区内的复电场矢量 $bold(E)(bold(r))$ 可按修正的惠更斯—菲涅耳原理，表示为出瞳处次级平面波的相干叠加 [2, 3]：

#eqn("1.1")[$ bold(E)(bold(r)) = - (i k)/(2 pi) integral.double_Omega sqrt(R_1 R_2) bold(E)_p (bold(s)) e^(i k bold(s) dot bold(r)) dif Omega, $]

#noind[其中 $Omega$ 为立体角，$bold(E)_p$ 为次级平面波的复振幅，$R_1$ 和 $R_2$ 是出瞳处波前的主曲率半径，$bold(s)$ 是相应传播方向上的单位矢量，见图 1.1a。波数 $k = 2 pi n \/ lambda_0$，其中 $n$ 为折射率，$lambda_0$ 为真空波长。注意几何焦点位于 $bold(r) = (0, 0, 0)$。为了对消像差成像系统（即轴上无像差并满足正弦条件的系统，例如显微镜物镜）导出 $bold(E)(bold(r))$，必须确定 $bold(E)_p (bold(s))$、$R_1$ 与 $R_2$ [4]。]

无限远校正透镜的典型聚焦情形如图 1.1b 所示。不失一般性，先假设物镜入瞳处的光沿 $x$ 方向线偏振：

#eqn("1.2")[$ bold(E)_0 (x_0, y_0) = E_0 bold(e)_x e^(i P(x_0, y_0)), $]

#noind[其中 $E_0$ 是电场的（实值）振幅，$bold(e)_x$ 是 $x$ 方向的单位矢量，$P$ 是编码入瞳处电场相位分布的瞳函数 [5]。对于任意偏振态，可以通过对相应的线偏振入瞳场解 $bold(E)(bold(r))$ 并作相干叠加来计算；非偏振光的情形则对所有可能偏振态取平均。]

根据图 1.1b，入瞳处的面元

#eqn("1.3")[$ dif S_0 = r_0 dif phi_0 dif r_0 $]

#noind[经物镜变换为出瞳处的面元]

#eqn("1.4")[$ dif S_p = f^2 sin theta_s dif phi_s dif theta_s, $]

#noind[其中 $r_0$ 为面元到光轴的距离，$f$ 为透镜焦距。由于透镜满足正弦条件]

#eqn("1.5")[$ r_0 = f sin theta_s $]

#noind[和几何光学强度定律 [6]]

#eqn("1.6")[$ E_0^2 dif S_0 = E_p^2 dif S_p $]

#noind[所以出瞳处的电场振幅为]

#eqn("1.7")[$ E_p = sqrt((r_0)/(f sin theta_s) (dif r_0)/(f dif theta_s)) E_0 = sqrt(cos theta_s) E_0. $]

#noind[为了确定出瞳处电场的偏振，宜对穿过物镜的每条光线在相应的子午面内引入两个单位矢量]

#eqn("1.8")[$ bold(g)_0 = mat(delim: "(", cos phi_0; sin phi_0; 0) quad "和" quad bold(g)_p = mat(delim: "(", cos theta_s cos phi_s; cos theta_s sin phi_s; sin theta_s) $]

#noind[并引入两个垂直于子午面的单位矢量]

#eqn("1.9")[$ bold(g)_0^(*) = mat(delim: "(", -sin phi_0; cos phi_0; 0) quad "和" quad bold(g)_p^(*) = mat(delim: "(", -sin theta_s; cos phi_s; 0), $]

#noind[见图 1.1b。注意 $phi_0 = phi_s$。当光线穿过透镜时，其电场中原本指向 $bold(g)_0$ 方向的分量被重新偏振到 $bold(g)_p$ 方向，而指向 $bold(g)_0^(*)$ 方向的分量偏振不变。因此，利用 (1.2)、(1.7)、(1.8) 和 (1.9)，次级平面波的振幅可写为]

#eqn("1.10")[$ bold(E)_p = sqrt(cos theta_s) [(bold(E)_0 dot bold(g)_0) bold(g)_p + (bold(E)_0 dot bold(g)_0^(*)) bold(g)_p^(*)] $]

#noind[展开后得到]

#eqn("1.11")[$ bold(E)_p = sqrt(cos theta_s) E_0 mat(delim: "(", cos theta_s + (1 - cos theta_s) sin^2 phi_s; (cos theta_s - 1) cos phi_s sin phi_s; sin theta_s cos phi_s) e^(i P(x_0, y_0)). $]

#noind[注意透镜对电场相位的影响已经通过上述几何关系完整计入，并且 $x_0 = f sin(theta_s) cos(phi_s)$、$y_0 = f sin(theta_s) sin(phi_s)$。三个方向上的电场分量如图 1.2 所示。$bold(E)_(p,z)$ 的最大强度约为 $bold(E)_(p,x)$ 最大强度的一半，而 $bold(E)_(p,y)$ 又低三倍。$bold(E)_(p,x)$ 在整个孔径上指向同一方向，而 $y$ 分量和 $z$ 分量都会变号。后面会看到，这直接影响焦点内偏振的分布，特别是 $y$ 分量与 $z$ 分量在光轴（$x = y = 0$）上相消干涉。]

若假设物镜入瞳被均匀照明，并在 (1.1) 中取主曲率半径 $R_1 = R_2 = f$，则焦区内电场矢量为

#eqn("1.12")[$
  E_x (bold(r)) &= - (i A)/pi integral_0^alpha integral_0^(2 pi) sqrt(cos theta_s) sin theta_s [cos theta_s + (1 - cos theta_s) sin^2 phi_s] e^(i (k bold(r) dot bold(s) + P(theta_s, phi_s))) dif phi_s dif theta_s \
  E_y (bold(r)) &= + (i A)/pi integral_0^alpha integral_0^(2 pi) sqrt(cos theta_s) sin theta_s [(1 - cos theta_s) cos phi_s sin phi_s] e^(i (k bold(r) dot bold(s) + P(theta_s, phi_s))) dif phi_s dif theta_s \
  E_z (bold(r)) &= + (i A)/pi integral_0^alpha integral_0^(2 pi) sqrt(cos theta_s) sin theta_s [sin theta_s cos phi_s] e^(i (k bold(r) dot bold(s) + P(theta_s, phi_s))) dif phi_s dif theta_s
$]

#noind[其中]

#eqn("1.13")[$ A = (k f E_0)/2 $]

#noind[为常数，$alpha$ 是物镜的半孔径角。注意 $theta_s$ 定义为沿负 $z$ 方向，因此 $E_z$ 分量的符号需要改变。通常用数值孔径]

#eqn("1.14")[$ "NA" = n dot sin(alpha) $]

#noind[代替 $alpha$ 表示物镜的孔径角，其中 $n$ 为浸没介质的折射率。]

对于入射平面波，$P(theta_s, phi_s)$ 为常数（例如 0），关于 $phi_s$ 的积分可以解析完成，$bold(E)(bold(r))$ 的解析解为 [4]

#eqn("1.15")[$
  E_x (bold(r)) &= -i A (I_0 + I_2 cos 2 phi_r) \
  E_y (bold(r)) &= -i A I_2 sin 2 phi_r \
  E_z (bold(r)) &= -2 A I_1 cos phi_r,
$]

#noind[其中场用球坐标 $bold(r) = (r, theta_r, phi_r)$ 表示，衍射积分定义为]

#eqn("1.16")[$
  I_0 (r) &= integral_0^alpha sqrt(cos theta_s) sin theta_s (1 + cos theta_s) J_0 (k r sin theta_r sin theta_s) e^(i k r cos theta_r cos theta_s) dif theta_s \
  I_1 (r) &= integral_0^alpha sqrt(cos theta_s) sin^2 theta_s J_1 (k r sin theta_r sin theta_s) e^(i k r cos theta_r cos theta_s) dif theta_s \
  I_2 (r) &= integral_0^alpha sqrt(cos theta_s) sin theta_s (1 - cos theta_s) J_2 (k r sin theta_r sin theta_s) e^(i k r cos theta_r cos theta_s) dif theta_s,
$]

#noind[$J_n$ 为 $n$ 阶第一类贝塞尔函数。焦斑附近的总强度为]

#eqn("1.17")[$ I (bold(r)) = E_x^2 (bold(r)) + E_y^2 (bold(r)) + E_z^2 (bold(r)). $]

#noind[图 1.3a 给出了焦平面内各偏振方向电场对强度的贡献以及总强度。可以清楚地看到，出瞳处偏振方向分布的对称性被传递到焦平面，因此强度分布并不具有旋转对称性。例如，焦斑在垂直于入射场偏振方向上的尺寸更窄。不过，采用圆偏振光可以使焦点对称，如图 1.3b 所示。许多情况下不必精确知道焦点内的全部强度分布，此时可用具有相应半高全宽（FWHM）的高斯函数来近似。由图 1.4 可见，这种近似在中心区域相当好。]

#figfile("1.1", [聚焦波前的次级平面波以及强度与偏振。a：对离开光学成像系统出瞳的波前 $W$ 上的每一点 $G$，都可定义一列次级平面波，其次级平面波前在 $G$ 处与 $W$ 相切。b：通过透镜聚焦时，电矢量场在子午面上的投影会改变偏振方向（矢量 $bold(g)_0$ 和 $bold(g)_p$）；正交于子午面的矢量场分量保持偏振方向（矢量 $bold(g)_0^(*)$ 和 $bold(g)_p^(*)$）。由于从平面波前过渡到球面波前，相应面元（$dif S_0$ 和 $dif S_p$）内的电场强度发生变化，使穿过面元的能量保持恒定。], width: 86%)

#figfile("1.2", [初始沿 $x$ 方向偏振的平面波前通过透镜后，指向 $x$、$y$、$z$ 方向的电场分量。], width: 84%)

#figfile("1.3", [物镜入瞳处 a 线偏振光和 b 圆偏振光照明时，焦平面内各偏振方向电场的贡献与总强度。计算采用 NA 1.4 油浸物镜（$lambda = 640$ nm，$n = 1.518$）。标尺 250 nm。], width: 88%)

#figfile("1.4", [模拟强度分布与高斯近似。通过几何焦点的 $x$-$y$ 平面（左）和 $x$-$z$ 平面（右）内的强度分布 a，以及沿 $x$ 方向（左）和 $z$ 方向（右）的相应强度剖面 b，显示高斯近似在中心区域吻合良好。计算采用 NA 1.4 油浸物镜（$lambda = 640$ nm，$n = 1.518$）和圆偏振光。标尺 250 nm。], width: 86%)

== 非相干成像

远场荧光显微术已成为生命科学及其他领域强大而通用的工具 [7–11]。它能够以非侵入方式对足够透明样品内部进行三维成像，因此非常适合在活体条件下成像生物样品 [12, 13]。此外，用荧光标记物标记目标蛋白或表位——例如用有机荧光团进行免疫标记，或表达荧光融合蛋白——赋予该方法优异的分子特异性 [14–16]。为了理解荧光显微镜的实现原理，宜先考察分子层面上的荧光过程。

图 1.5a 以雅布隆斯基图（Jablonski diagram）展示单重态内相关的分子能级与跃迁。$S_0$ 表示电子基态，$S_1$ 表示第一激发电子态。这里忽略更高的激发态以及三重态，因为理解基础原理并不需要它们。粗线表示最低振动能级，细线表示更高振动能级。在环境温度下，按照玻尔兹曼分布，分子通常处于 $S_0$ 的最低振动能级 [17]。吸收一个能量合适的光子后，分子可被激发到 $S_1$ 的较高振动能级；随后它无辐射地弛豫到最低振动能级，这一过程通常在一皮秒或更短时间内完成 [18]。当分子自发回到 $S_0$ 的较高振动能级时，便发射一个荧光光子。该跃迁也可能通过内转换而无辐射发生；但对这里讨论的荧光分子而言，此过程并不重要。分子在 $S_1$ 中停留的时间称为荧光寿命，取决于分子本身及其环境，通常为几纳秒，因而比振动弛豫的特征时间长三到四个数量级 [18]。随后经振动弛豫回到 $S_0$ 的最低振动能级，完成整个循环。

上述激发与发射过程有两个直接相关的推论。第一，由于振动能级扩展成谱带，能量在一定范围内的光子都能激发分子；同样，荧光光子也具有能量分布。第二，激发后的振动弛豫会耗散能量，因此发射光子的能量总低于吸收光子的能量。图 1.5b 以波长而非能量展示了这些特点，给出典型荧光分子的吸收谱和发射谱。由于光子波长与能量成反比，发射谱位于吸收谱的长波侧。这一红移称为斯托克斯位移（Stokes shift）[17]，可在荧光显微镜的设计中加以利用。

图 1.5c 给出这种显微镜的简单落射照明结构。宽带光源（例如金属卤化物灯或发光二极管）经带通滤光片（BP）进行光谱滤波，使所选波长范围落在相应荧光分子的吸收谱内。激发光经二向色镜反射，通过物镜进入样品。典型实现中，激发光被聚焦到物镜后孔径，以便在较大面积上照明样品（宽场照明）。样品中所有荧光分子被同等激发，其荧光由同一物镜收集。由于荧光相对激发光红移，它能透过二向色镜，从而与激发光高效分离。经过带通滤光片（阻挡残余激发光并抑制所需探测窗口以外的杂散环境光）后，荧光由筒镜成像到相机上。激发与探测带通滤光片的透射范围在图 1.5b 中以阴影线区域表示。

样品平面中发射的荧光经由透镜成像到探测平面，因而也受衍射影响。一个可视为电磁辐射点源的荧光分子，其像不是点，而是扩展的强度分布（参见第 1.1.1 节）。该图样投影回样品中的分布称为点扩散函数（PSF），它是显微镜的重要特性，决定其分辨能力（参见第 1.1.3 节）。由于荧光发射是自发过程，不同来源的发射光之间没有恒定相位关系，光是非相干的。因此，多个点源（例如样品中的荧光团分布）的像由彼此重叠的单个 PSF 组成。用数学语言说，反投影回样品平面的像 $I_"image"$ 是真实物体 $O$ 与 PSF $h$ 的卷积：

#eqn("1.18")[$ I_"image" (bold(r)) = O (bold(r)) ** h (bold(r)) $]

#figfile("1.5", [荧光显微术原理。a：荧光分子的雅布隆斯基图。吸收光子后，分子可从电子基态 $S_0$ 被激发到 $S_1$ 的任意振动能级；在一皮秒内快速无辐射弛豫到 $S_1$ 的最低能级。分子可通过自发发射光子（荧光）返回 $S_0$ 的任意振动能级，再经无辐射弛豫回到最低振动能级。b：荧光分子的吸收谱（蓝）与发射谱（绿）；阴影线区域表示相应带通滤光片的透射范围。c：典型实验装置中，激发光被聚焦到物镜后孔径，以在样品内产生均匀光分布，样品中的所有荧光团被同等激发（右插图）。荧光信号由物镜收集，经二向色镜和探测带通滤光片与激发光分离，并成像到 CCD 相机等面阵探测器上。左插图表示相机上的像（绿）。荧光团位置仅为示意。], width: 88%)

== 经典分辨率极限

光学系统（例如显微镜）的分辨率描述其区分两个物体的能力。显微镜的空间分辨率因此定义为：能够分辨两个结构之像时二者之间的最小距离。

=== 阿贝极限

通过研究线光栅，Ernst Abbe 于 1873 年发现，光学显微镜的横向分辨率仅取决于所用光的波长和物镜的数值孔径 [19]。要分辨两条相邻谱线，它们的间距至少应为

#eqn("1.19")[$ d_min = lambda_0 / (2 "NA"), $]

#noind[其中 $lambda_0$ 为所用光的真空波长。这一基本极限常称为衍射极限。不过，阿贝的考虑并不能给出关于发光物体或显微镜轴向分辨率的结论。]

=== 瑞利判据

如第 1.1.1 节所述，点的像不是点，而是一个模糊斑。若假设入射平面波并忽略聚焦过程对电场偏振方向的改变，式 (1.12) 简化为

#eqn("1.20")[$ bold(E)(bold(r)) = E_x (bold(r)) = - (i A)/pi integral_0^alpha integral_0^(2 pi) sqrt(cos theta_s) sin theta_s e^(i k bold(r) dot bold(s)) dif theta_s dif phi_s. $]

#noind[此时关于 $phi_s$ 的积分可直接完成，得到（比较 (1.16)）]

#eqn("1.21")[$ bold(E)(bold(r)) = -i A integral_0^alpha sqrt(cos theta_s) sin theta_s J_0 (k r sin theta_r sin theta_s) e^(i k r cos theta_r cos theta_s) dif theta_s. $]

#noind[注意 $r sin(theta_r)$ 是 $bold(r)$ 到光轴的距离，$r cos(theta_r)$ 对应 $bold(r)$ 的 $z$ 坐标。若只考察焦平面（$z = 0$）或光轴（$x = y = 0$），并假设孔径角较小（近轴近似），关于 $theta_s$ 的积分也可完成，得到]

#eqn("1.22")[$
  bold(E)(x, y, 0) &= -i A (J_1 (k sqrt(x^2 + y^2) sin alpha))/(k sqrt(x^2 + y^2) sin alpha) \
  bold(E)(0, 0, z) &= -i A (sin((k)/4 z sin^2 alpha))/((k)/4 z sin^2 alpha).
$]

#noind[$bold(E)(x, y, 0)$ 的模方给出焦平面内所谓的艾里图样。图 1.6 显示三个不同间距下两个点状发射体的像以及沿白色虚线的相应强度剖面。蓝色和黄色虚线表示各单个发射体的剖面，红线表示二者同时发光时的总剖面。当两个发射体间距足够大时，很容易把它们识别为独立的发射体。根据瑞利判据，当两个空间分离点源中一个的衍射图样主极大与另一个的第一极小重合时，二者恰可分辨 [6, 20]，如图 1.6b 所示。注意瑞利判据只适用于非相干辐射源。当发射体间距进一步减小时，便无法再区分，如图 1.6c 所示。]

艾里图样主极大与第一极小之间的距离常用作横向分辨率的量度：

#eqn("1.23")[$ d_(x,y) = 0.61 lambda_0 / "NA". $]

#noind[类似地，轴向（$z$ 方向）分辨率可定义为主极大与 $z$ 方向第一极小之间的距离：]

#eqn("1.24")[$ d_z = 2.00 (n lambda_0)/(("NA")^2). $]

=== 半高全宽判据

从图 1.6b 可见，即使两点间距等于瑞利判据，只要信噪比足够高，仍可分辨它们；而当间距等于艾里图样的 FWHM 时则不再能分辨，如图 1.6c。若按这种方式定义分辨率，则

#eqn("1.25")[$ d_(x,y) = 0.51 lambda_0 / "NA" quad "和" $]

#eqn("1.26")[$ d_z = 1.77 (n lambda_0)/(("NA")^2). $]

#noind[因此，按此判据，显微镜的横向分辨率极限约为波长的一半，轴向分辨率极限约为波长的两倍。当用高斯函数近似 PSF 时（众所周知高斯函数没有极小值），FWHM 定义尤其适用。此时分辨率可用标准差 $sigma$ 表示，或用半高全宽表示（$"FWHM" = 2 sqrt(2 ln 2) sigma$）。]

#figfile("1.6", [两个点发射体在不同间距下的像及沿白色虚线的相应强度剖面。a：间距较大时，两个发射体很容易识别。b：根据瑞利判据，当一个发射体的极大与另一个的极小重合时，达到可分辨的最小距离。c：间距小于该距离的发射体在像中无法分辨。], width: 88%)

== 共聚焦显微术

宽场荧光显微术可以一次性对物镜的整个视场成像。然而，宽场照明也有一个决定性缺点：它不仅激发焦平面内的染料分子，也同时激发整个样品体积中的分子。来自轴向远离焦点处的发光分子也会被探测到，在像中形成明亮背景，使轴向扩展样品的高质量数据采集变得困难。

在共聚焦显微术 [21] 中，可以缩小样品中能够把信号送入探测器的轴向区域。激发时，将点状光源成像到样品平面。由于传统荧光灯在空间上扩展，其光需先聚焦到针孔再经透镜准直。激光作为明亮且强度高的点状光源出现后，激发针孔便不再需要，并很快促成了首批共聚焦激光扫描显微镜 [22, 23]。

典型共聚焦荧光显微镜的主要部件如图 1.7 所示。准直激发光束由物镜聚焦到样品中，产生衍射受限的激发 PSF $h_"ex" (bold(r))$。图 1.7a 右侧插图表示焦平面与激发斑。$h_"ex" (bold(r))$ 内的荧光标记物以正比于光强的概率被激发，因而可发射荧光。为了采集图像，可以让样品扫过焦点，或反过来让焦点扫过样品。

每个被激发的荧光团发射的荧光由物镜收集，经二向色镜和探测带通滤光片与激发光分离，并成像到针孔上。针孔确保只有来自几何焦点附近区域的荧光被探测。由于光路可逆，这可解释为把针孔成像到焦平面。该像称为探测 PSF $h_"det" (bold(r))$，描述探测到位置 $bold(r)$ 处发射光子的概率。图 1.7a 左侧插图中的灰色圆圈表示针孔，只有源自该圆圈内的荧光才以高概率被探测。注意每个荧光分子的像仍然是衍射受限的。

探测针孔的另一个优点如图 1.7b 所示。来自轴向远离焦平面的荧光被探测针孔阻挡。因此，共聚焦显微镜相对于传统显微镜的关键特征在于：它只高效而清晰地成像体积样品中位于焦平面附近薄层内的区域。换言之，它能抑制（有效衰减）来自样品离焦区域的光 [24–28]。

共聚焦显微镜的 PSF 由荧光团被激发的概率与其荧光被探测的概率相乘得到：

#eqn("1.27")[$ h_"conf" (bold(r)) = h_"ex" (bold(r)) dot h_"det" (bold(r)). $]

#noind[在探测针孔无限小、照明波长 $lambda_"ex"$ 与探测波长 $lambda_"det"$ 相同的理论极限下，共聚焦显微镜把分辨率提高 $sqrt(2)$ 倍 [24]。]

图 1.8 给出探测针孔尺寸对横向分辨率（黑线）、轴向分辨率（蓝线）以及探测信号（红线）的影响。这些曲线是通过计算并分析油浸物镜（NA = 1.4，$n = 1.518$，$lambda_"ex" = 640$ nm，$lambda_"det" = 680$ nm）对点发射体所成的像、改变针孔直径并用 (1.17) 分析得到的。针孔直径以艾里单位（AU）计量，1 AU 对应焦平面内艾里斑的直径（1 AU $= 1.22 lambda \/ "NA"$）。可以清楚看到，各方向上的最佳分辨率在无限小针孔时达到；针孔增大，共聚焦显微镜的分辨率下降，而探测信号则增强 [29]。实验上需要有限大小的针孔以收集足够信号，常在收集信号与分辨率之间折中选用约 1 AU 的针孔。虽然该范围内横向分辨率提升已几乎可以忽略，但光学切片能力仍然保留。

对于圆形探测针孔，针孔函数为

#eqn("1.28")[$ p (bold(r)) = p (x, y, z = 0) = cases(1 & "当" sqrt(x^2 + y^2) <= p_0, 0 & "其他"), $]

#noind[其中 $p_0$ 为针孔半径。实际探测 PSF $h_("det","real") (bold(r))$ 是 $h_"det" (bold(r))$ 与针孔函数的卷积：]

#eqn("1.29")[$ h_("det","real") (bold(r)) = h_"det" (bold(r)) ** p (bold(r)). $]

#figfile("1.7", [共聚焦显微镜原理。a：典型实验装置中，准直激发激光由物镜聚焦到样品内，形成衍射受限激发斑；该斑内荧光团以正比于激发光强的概率被激发。荧光信号由物镜收集，经二向色镜和探测带通滤光片与激发光分离后成像到探测器。探测器前的共聚焦针孔确保只探测来自特定区域的荧光。右插图表示样品平面内激发斑及相应被激发的荧光团，左插图表示被激发分子在针孔平面上的像；灰色圆圈为探测针孔，只有圆圈内的荧光才被探测。b：此外，远离焦平面的荧光被探测针孔阻挡，因而可分析薄光学切片的信号。荧光团位置仅为示意。], width: 86%)

#figfile("1.8", [针孔直径对横向分辨率（黑）、轴向分辨率（蓝）及探测信号（红）的影响。计算采用 NA 1.4 油浸物镜（$lambda_"ex" = 640$ nm，$lambda_"det" = 680$ nm，$n = 1.518$）。增大针孔会提高探测信号，但也会降低可达分辨率。共聚焦显微镜常采用 1 AU 针孔，因为此时既能收集足够信号，又基本保持光学切片能力。], width: 86%)

= STED 显微术基础

长期以来，显微镜的分辨率被认为受衍射限制。但在过去几十年里，远场荧光显微术中出现了多种绕过衍射壁垒的物理光学方法 [30]。这些新的超分辨显微术——简称“纳米显微术”（nanoscopy）——获得了 2014 年诺贝尔化学奖，并能把分辨率提高至少一个数量级。此类方法中最早的是受激发射损耗（STED）显微术，由 Hell 与 Wichmann 于 1994 年提出 [31]，并由 Klar 与 Hell 于 1999 年演示 [32]。

自诞生以来，超分辨显微技术已成为非侵入研究结构的通用工具。例如，STED 显微镜能够在固定细胞 [33, 34] 和活细胞 [35, 36] 中测量细胞内结构，原则上具有无限分辨率 [31]。通过成像单个荧光分子，已演示了 15 nm 的横向分辨率 [37]；在金刚石单个氮空位中心上，分别演示了 5.8 nm [38] 和 2.4 nm [39] 的分辨率。此外，STED 显微镜还被用于测量胶体结构 [40]、嵌段共聚物 [41, 42] 等，其基本原理也被用于 STED 光刻 [43, 44]。由于 STED 显微术是前沿技术，新的改进采集方案不断被开发和集成（例如 RESCue-STED [45] 或 DyMIN [46]）。

== 基本思想

当荧光标记物不再仅仅被视为对比剂，而且其分子跃迁还被用来选择性地开启和关闭一部分标记物发光能力时，光学显微镜可达分辨率便取得了根本性突破。由此，一个衍射受限斑内各标记物的荧光可以在时间上分离，从而被顺序读出。

如上所述，共聚焦显微术采用定点读出方案：让衍射受限焦点扫过样品，再通过计算把探测到的荧光归到已知位置，从而逐像素生成图像。在这种模式下，提高分辨率等同于缩小探测荧光的区域范围。STED 显微术通过受激发射过程主动关闭荧光标记物来实现这一点：迫使标记物回到电子基态 $S_0$ 而不发射荧光光子（图 1.9a）。这可通过让激发斑与一个空间扩展的强度分布 $I(bold(r), t)$ 重叠来实现；该分布至少有一个零强度区域，因为关断需要 $I(bold(r), t) > 0$，而在 $I(bold(r), t) = 0$ 处不发生关断。若 STED 焦点呈中心强度为零的环形（甜甜圈形），则环上的分子被关断，中心分子不被关断，从而在空间上压缩荧光斑，其尺寸决定显微镜的分辨率。理论上分辨率可以任意好，它不仅取决于所施加的 STED 强度，还取决于荧光团的光物理性质。第 1.2.2 节将详细讨论染料分子的光物理。

STED 显微镜的关键部件如图 1.9c 所示，装置以共聚焦显微镜为基础（参见图 1.7）。此外，波长为荧光谱红端的 STED 激光（参见图 1.9b；例如 Abberior STAR 635P 的 $lambda_"em"^max = 654$ nm、$lambda_"STED" = 775$ nm）经相位调制后与激发激光叠加。第 1.2.3 节将进一步说明如何塑造 STED 光束。发射的荧光在光谱上与激光束分离，并由点探测器（例如单光子计数模块）探测。

图 1.9c 右侧插图表示样品平面内激发光束与 STED 光束的重叠。只有损耗图样中心区域的荧光分子能够留在激发态，因而能发射荧光并贡献探测信号。左侧插图表示像平面，灰色圆圈表示探测针孔。STED 显微术中通常使用脉冲激光作为激发和损耗光源。中央插图表明，为高效抑制荧光，激发脉冲与损耗脉冲之间需要时间延迟（参见第 1.2.2 节）。此外还画出了螺旋相位掩模，它通过与 STED 光束施加 $0$ 到 $2 pi$ 的相位延迟，产生甜甜圈形损耗图样。

#figfile("1.9", [STED 显微镜原理。a：荧光分子的雅布隆斯基图；在激发和自发发射之外，现在还用受激发射以定向方式关断受激分子。b：荧光分子的吸收谱与发射谱；损耗激光位于荧光团发射谱远红端。c：与共聚焦显微镜相比，现在把另一束损耗激光与激发光束叠加。螺旋相位掩模给 STED 光束施加 $0$ 到 $2 pi$ 的相位延迟，成像到样品平面后产生甜甜圈形损耗图样。右侧插图表示焦平面内激发光束与 STED 光束的重叠：STED 强度足够高处的受激荧光团被驱动到关断态，因此只有 STED 强度可忽略的区域才发射荧光。该荧光与激光分离后成像到点探测器。多数 STED 显微镜采用脉冲激光激发和损耗；中央插图表明，为有效抑制荧光，激发脉冲与 STED 脉冲之间需要时间延迟。], width: 88%)

== 染料分子的基本光物理

如上节所述，STED 显微术的关键原理是用受激发射抑制荧光发射。这种荧光损耗的效率是决定 STED 显微镜性能的关键参数，取决于激发光、STED 光与荧光分子的相互作用。下面详细讨论这一点，特别关注激发光与 STED 光之间的时序以及所需 STED 功率。参照 [47]，我们将为荧光分子电子态的布居建立速率方程并讨论其含义。

在 STED 显微术中，荧光团可建模为简单的四能级系统，忽略光漂白、中间暗态以及从 $S_1$ 到 $S_0$ 的无辐射衰变（参见图 1.10a）。与图 1.9a 相比，较高振动能级的光谱被各合并为一个能级，并引入跃迁速率 $k$ 与布居概率 $N$。具体而言，$N_1$ 和 $N_3$ 分别对应 $S_0$ 与 $S_1$ 最低振动能级的布居，$N_4$ 与 $N_2$ 表示较高振动态 $S_1, "vib"$ 和 $S_0, "vib"$ 的布居。由于 $N_i$（$i = 1, 2, 3, 4$）是概率，故 $sum_i N_i = 1$。

布居概率 $N_1$ 至 $N_4$ 的时间演化由一组耦合速率方程描述：

#eqn("1.30")[$
  (partial N_1 (t))/(partial t) &= k_"ex" [N_4 (t) - N_1 (t)] + k_("vib"2) N_2 (t) \
  (partial N_2 (t))/(partial t) &= k_f N_3 (t) - k_"STED" [N_2 (t) - N_3 (t)] - k_("vib"2) N_2 (t) \
  (partial N_3 (t))/(partial t) &= -k_f N_3 (t) + k_"STED" [N_2 (t) - N_3 (t)] + k_("vib"4) N_4 (t) \
  (partial N_4 (t))/(partial t) &= -k_"ex" [N_4 (t) - N_1 (t)] - k_("vib"4) N_4 (t)
$]

#noind[这里 $k_f$、$k_("vib"2)$ 和 $k_("vib"4)$ 分别是 $S_1$ 的荧光衰变速率常数以及 $S_0, "vib"$ 和 $S_1, "vib"$ 的振动衰变速率常数。这些自发过程的速率由初态寿命的倒数给出：$k_f^(-1) = tau_f$ 在几纳秒范围，$k_("vib")^(-1) = tau_"vib"$ 在一皮秒或更短量级 [18]。注意这里忽略了 STED 光把 $S_0$ 激发到 $S_1, "vib"$ 的过程。]

激发速率常数 $k_"ex"$ 与受激发射速率常数 $k_"STED"$ 则取决于激发光和 STED 光的强度，由相应跃迁的分子截面 $sigma$ 与光强 $I$ 的乘积除以光子能量 $h c \/ lambda_0$ 给出：

#eqn("1.31")[$ k = (sigma I)/(h c \/ lambda_0), $]

#noind[其中 $h$ 为普朗克常数，$c$ 为光速，$lambda_0$ 为真空波长。为便于阅读，这里及下文中省略了下标 $"ex"$ 与 $"STED"$，后文再重新引入。]

考察 (1.30) 第三行可知，要高效损耗荧光，受激发射导致的 $S_1$ 排空不仅必须压过自发荧光发射，还必须压过激发后由振动弛豫从 $S_1, "vib"$ 对 $S_1$ 的再填充。因此，脉冲方案是有利的 [48]（图 1.9b 已暗示这一点）：先施加激发脉冲，再施加 STED 脉冲，从而在时间上分开激发与受激发射，使 $S_1$ 在荧光损耗期间不被再填充。此外，脉冲激光通常具有高峰值强度，同时平均激光功率乃至样品所受光剂量保持较低。

为对脉冲方案建模，需要把速率方程 (1.30) 中依赖强度的速率常数 $k_"ex"$ 与 $k_"STED"$ 写成含时形式。假设激光脉冲在时间上为高斯形状（参见图 1.10b），含时强度为

#eqn("1.32")[$ I (t) = J (h c)/lambda_0 sqrt((4 ln 2)/(pi tau^2)) e^(-4 ln 2 ((t - t_0)^2)/(tau^2)), $]

#noind[其中 $J$ 为每脉冲光子注量（以每面积每脉冲的光子数计），$tau$ 为时间 FWHM，$t_0$ 为脉冲中心位置。]

实验中通常不能直接测量焦平面内的每脉冲注量，但激光功率 $P$ 很容易获得，因此下面把注量 $J$ 用功率 $P$ 表示。每个激光脉冲的光子总数 $n$ 为

#eqn("1.33")[$ n = P / (r_"rep" h c \/ lambda_0), $]

#noind[其中 $r_"rep"$ 为激光脉冲重复频率，分母中为光子能量。焦平面内光子注量的分布 $J(x, y)$ 为]

#eqn("1.34")[$ J(x, y) = n h(x, y), $]

#noind[其中 $h$ 为单个光子的焦区概率分布。注意与前面的记号不同，这里的 PSF $h$ 不再解释为强度分布，而是光子出现在某位置的概率，因此归一化为]

#eqn("1.34b")[$ integral_(-oo)^oo h(x, y) dif x dif y = 1. $]

#noind[结合 (1.31)、(1.32)、(1.33) 和 (1.34)，得到含时含位置的速率常数]

#eqn("1.35")[$ k(x, y, t) = sigma P / (r_"rep" h c \/ lambda_0) sqrt((4 ln 2)/(pi tau^2)) e^(-4 ln 2 ((t - t_0)^2)/(tau^2)) h(x, y), $]

#noind[它包含依赖分子、依赖激光和依赖显微镜的部分。出于实际考虑，可用 FWHM 为 $d_(x,y) approx lambda_0 \/ (2 "NA")$ 的高斯函数近似 PSF（参见第 1.1.3 节与 (1.25)），进一步简化：]

#eqn("1.36")[$ h(x, y) approx (4 ln 2)/(pi d_(x,y)^2) e^(-4 ln 2 (x^2 + y^2) \/ d_(x,y)^2) $]

#noind[并在几何焦点位置取值：]

#eqn("1.37")[$ k(0, 0, t)_i approx 3.32 sigma_i P_i / (r_"rep" h c lambda_i tau_i) e^(-4 ln 2 ((t - t_(0,i))^2)/(tau_i^2)) "NA"^2, $]

#noind[其中 $i in { "ex", "STED" }$。这里重新引入了 $"ex"$ 与 $"STED"$ 下标。该式只依赖容易获得的实验参数，可直接测量或查阅数据手册。把它代入速率方程 (1.30)，便可分析脉冲 STED 方案中荧光分子的含时态布居。特别关心的量是总发射荧光]

#eqn("1.38")[$ F = integral_0^oo k_f N_3 (t) dif t $]

#noind[及其对实验参数的依赖，因为 STED 显微镜的性能直接受荧光损耗效率影响。]

=== 激光参数对荧光损耗的影响

在脉冲方案中成功实现 STED 成像，尤其要考虑激光脉冲间的相对时序和 STED 激光功率对荧光损耗效率的影响，因为这两个参数需要显微操作者常规设定。下面通过数值求解速率方程 (1.30) 来模拟总发射荧光 (1.38)。速率常数 $k_"ex"$ 与 $k_"STED"$ 设为含时，并按 (1.37) 在位置 $(x, y) = (0, 0)$ 处分析。从实验角度，这相当于测量位于激发光与（未作空间整形的）STED 光叠加焦斑正中心的微小珠子的荧光。

模拟中荧光团参数仿照典型 STED 荧光团设置：$tau_f = 3.3$ ns，$tau_("vib"2) = tau_("vib"4) = 1$ ps，$sigma_"ex" = 4.6 times 10^(-16)$ $"cm"^2$，$sigma_"STED" = 4.6 times 10^(-17)$ $"cm"^2$。忽略偏振与跃迁分子偶极取向的影响。物镜 NA 取 1.4。激光波长设为 $lambda_"ex" = 640$ nm、$lambda_"STED" = 775$ nm，这是红色荧光团 STED 成像的典型值；激光重复频率取 $r_"rep" = 20$ MHz。

#figfile("1.10", [荧光团的四能级系统及数值计算中使用的激光脉冲时序。a：荧光分子可描述为四能级系统，$S_0$ 与 $S_0, "vib"$ 分别是电子基态的最低和较高振动能级，$S_1$ 与 $S_1, "vib"$ 是第一激发态的相应能级；$N_1$ 至 $N_4$ 为相应布居概率。直线箭头表示激发（蓝，速率常数 $k_"ex"$）、荧光发射（绿，$k_f$）与受激发射（红，$k_"STED"$），波浪箭头表示振动弛豫（$k_("vib"2)$ 与 $k_("vib"4)$）。b：高斯形激发脉冲（蓝）与 STED 脉冲（红）分别在时刻 $t_(0,"ex")$ 和 $t_(0,"STED")$ 达到最大强度，脉冲间延迟为 $Delta t$。], width: 84%)

关于合适的激光脉冲长度需作简短说明：一皮秒量级的极短激发脉冲是有利的，因为此时激发期间的荧光衰变可忽略；但对 STED 激光的最短可行脉宽有明确限制。从 $S_1$ 到 $S_0, "vib"$ 的受激发射速率等于从 $S_0, "vib"$ 回到 $S_1$ 的再激发速率，因此除非有足够时间让 $S_0, "vib"$ 发生振动弛豫到 $S_0$，否则最多只能使两态布居相等。正是依靠 $S_0, "vib"$ 的这种排空，$S_1$ 才能被高效耗尽。因此 STED 脉宽应远长于振动寿命 [48]；另一方面，它又应短于荧光寿命，因为分子已经发出荧光后才到达的 STED 光子不起作用，白白浪费。综合考虑这些因素以及商用激光系统规格，取激发与 STED 脉冲长度为 $tau_"ex" = 50$ ps、$tau_"STED" = 800$ ps。

模拟结果见图 1.11。图中相对荧光 $eta$ 表示施加 STED 光时剩余荧光与不施加 STED 光时荧光之比。STED 功率取 $P_"STED" = 0.25$ mW，$P_"ex" = 10$ $mu$W，使激发期间不发生饱和效应。

图 1.11a 改变激发脉冲与 STED 脉冲的相对时序 $Delta t = t_(0,"STED") - t_(0,"ex")$。该脉冲延迟范围从 $-1.5$ ns 到 $12.5$ ns，正值表示 STED 脉冲峰值在激发脉冲峰值之后到达样品。若 $Delta t$ 过短，STED 效率低：要么 STED 光子到达样品时分子尚未被激发，要么分子尚未经振动弛豫到达 $S_1$ 最低能级。这导致左侧陡峭上升，其斜率由 $tau_"STED"$ 决定。若脉冲延迟过长、STED 脉冲到达太晚，则一部分分子已经发出荧光，因此右侧斜率取决于 $tau_f$。在最佳延迟处相对荧光最小，本例中为 $Delta t = 440$ ps。

图 1.11b 给出最佳延迟下相对荧光随 $P_"STED"$ 的变化。荧光降到一半时的 STED 功率称为饱和功率 $P_"sat"$。曲线形状与指数衰变非常相似；事实上，若忽略染料被 STED 光的再激发（简单二能级系统），$eta$ 由下式给出 [49]：

#eqn("1.39")[$ eta = e^(-sigma_"STED" J_"STED"). $]

#noind[代入 (1.34) 与 (1.33) 中的 $J_"STED"$，得到所施加 STED 光引起荧光抑制的焦区分布]

#eqn("1.40")[$ eta(x, y) = e^(-sigma_"STED" (P_"STED")/(r_"rep" h c \/ lambda_"STED") h_"STED" (x, y)), $]

#noind[同样包含依赖染料、激光和显微镜的部分。在 PSF 中心计算相对荧光 $eta$ 并令其为 $1\/2$：]

#eqn("1.41")[$ eta(0, 0) = e^(-sigma_"STED" (P_"STED")/(r_"rep" h c \/ lambda_"STED") h_"cal" (0, 0)) = 1/2, $]

#noind[得到饱和功率 $P_"sat"$ 的解析表达式]

#eqn("1.42")[$ P_"sat" = (ln 2 \/ sigma_"STED")/(h_"cal" (0, 0) r_"rep" h c \/ lambda_"STED"). $]

#noind[这里引入校准 PSF $h_"cal"$，使该表达式也适用于更复杂的 $h_"STED"$ 形状，例如具有中心强度零点的情况。实际中，如此定义的 $P_"sat"$ 表示把高斯形 STED PSF 中心处荧光抑制一半所需的 STED 光功率。它取决于显微镜的光学性质、染料的光物理性质以及 STED 激光参数，并使相对荧光 (1.40) 可写成特别简洁的形式]

#eqn("1.43")[$ eta(x, y) = e^(-ln 2 zeta h_"STED" (x, y) \/ h_"cal" (0, 0)), $]

#noind[其中饱和因子 $zeta = P_"STED" \/ P_"sat"$。]

#figfile("1.11", [脉冲延迟 $Delta t$（a）与 STED 功率 $P_"STED"$（b）对相对荧光的影响。a：相对荧光在 $Delta t = 440$ ps 处出现明显极小值，计算取 $P_"STED" = 0.25$ mW。b：在最佳脉冲延迟 $Delta t = 440$ ps 下，相对荧光在 $P_"STED" = 0.09$ mW 处降为一半（红线）；其余参数同正文。], width: 86%)

== STED 光束的整形

如第 1.2.1 节所述，STED 纳米显微术的基本思想是限制几何焦点附近分子发荧光的能力。由于荧光由受激发射抑制，必须把 STED 光的强度分布整形为在几何焦点处为零。为充分利用可用 STED 光的最大功率，须设计物镜入瞳处电场相位分布 $P(x_0, y_0)$，使所有次级平面波 $bold(E)_p$ 对焦点的贡献相消干涉。

=== 中心相位延迟

产生中心零强度最简单的方法之一，是在孔径中心圆形区域引入 $pi$ 相位延迟 [50]：

#eqn("1.44")[$ P(x_0, y_0) = cases(pi & sqrt(x_0^2 + y_0^2) <= r_0, 0 & "其他"). $]

#noind[若忽略聚焦对 $bold(E)_p$ 偏振方向的影响，则 $r_0$ 恰为入瞳直径除以 $sqrt(2)$；但对通常使用的高 NA 透镜，它略小（比较 (1.11) 与图 1.2）。如图 1.12a 所示，次级平面波在原始偏振方向上的贡献相互抵消。正交的偏振方向也相消干涉，因为相位掩模不改变出瞳处相应场分量的旋转对称性（比较图 1.2 与 1.3）。用圆偏振光照明该相位掩模产生的强度分布如图 1.12b 所示。由于来自孔径中心区域的次级平面波相位随 $z$ 的变化明显快于边界区域，焦平面上方和下方会出现强相长干涉斑。因此，该相位掩模通常用于提高轴向分辨率。]

=== 螺旋相位延迟

产生损耗图样的另一种方法是让 STED 光束产生螺旋相位延迟 [51]：

#eqn("1.45")[$ P(x_0, y_0) = phi, $]

#noind[其中 $phi$ 是矢量 $(x_0, y_0)$ 与 $x$ 轴的夹角。该相位掩模的工作原理与前述相同：聚焦沿 $x$ 偏振的平面波前时，电场的 $y$ 分量和 $z$ 分量在光轴上消失（比较图 1.2 与 1.3）。由于关于光轴镜像对称的两点总存在 $pi$ 相位差，它们的电场 $x$ 分量和 $y$ 分量在几何焦点处相互抵消（图 1.13a）。然而这同时使这些点的 $bold(E)_p$ 的 $z$ 分量指向同一方向，在焦斑处相长干涉。使用圆偏振光可以避免这一点：对原本 $x$ 偏振的照明场部分，该效应仍存在；但原本 $y$ 偏振部分在相对原考察点旋转 $phi = 90^degree$ 的两点处，$z$ 分量方向相反，于是两对点的 $z$ 分量相互抵消（图 1.13a）。注意只有当光的圆偏振旋向与螺旋相位掩模的旋转方向匹配时才能实现该效应；否则上述效应相反，几何焦点处场分布的 $z$ 分量达到最大。照明光场圆偏振方向正确时的强度分布如图 1.13b 所示，在光轴周围形成空心圆柱。已证明，螺旋相位延迟能给出焦平面内各向同性分辨率增强的最佳抑制图样 [51]。]

#figfile("1.12", [中心相位延迟。a：孔径中心区域 $pi$ 相位延迟（见右上角插图）使中心区与外围区次级平面波的 $x$ 分量相互抵消；图示给出沿 $x$ 偏振光照明时内外区两个相对点的 $bold(E)_p$。b：圆偏振光照明时焦斑附近横向和轴向电场分量强度及总强度。计算采用 NA 1.4 油浸物镜（$lambda = 775$ nm，$n = 1.518$）。标尺 250 nm。], width: 88%)

#figfile("1.13", [螺旋相位延迟。a：螺旋相位延迟（见右上角插图）使相对点的次级平面波横向场分量相互抵消；图示给出 $x$ 偏振（红）与 $y$ 偏振（蓝）光照明时两个相对点的 $bold(E)_p$，两对点彼此旋转 $90^degree$，$x$ 偏振光与 $y$ 偏振光之间相位延迟设为 $pi\/2$。b：圆偏振光照明时焦斑附近横向和轴向电场分量强度及总强度。计算采用 NA 1.4 油浸物镜（$lambda = 775$ nm，$n = 1.518$）。标尺 250 nm。], width: 88%)

== 分辨率

本节推导 STED 显微镜的有效 PSF，它描述仍允许荧光的体积，其空间范围是分辨率的量度。作为例子，考察使用螺旋相位掩模的二维 STED 显微镜。

假设激发光与 STED 光以时间分离的脉冲施加，脉宽远短于荧光寿命。忽略光漂白、中间暗态或 STED 光对染料的再激发（简单二能级模型），并假设染料分子旋转足够快，使分子跃迁偶极相对于激发光和 STED 光偏振的取向被平均。在这些条件下，STED 显微镜的有效 PSF $h_"eff"$ 是激发 PSF 与存在 STED 光时剩余荧光的乘积 [49]：

#eqn("1.46")[$ h_"eff" (x, y) = h_"ex" (x, y) eta(x, y). $]

#noind[根据第 1.1.3 节，焦平面内激发 PSF 可很好地用 FWHM 为 $d_(x,y) approx lambda_0 \/ (2 "NA")$ 的对称二维高斯峰近似：]

#eqn("1.47")[$ h_"ex" (x, y) prop e^(-4 ln 2 (x^2 + y^2) \/ d_(x,y)^2), $]

#noind[其中略去了归一化常数。]

对于足够大的饱和因子，STED 显微镜有效中心斑的 FWHM 远小于所用波长，中心斑形状只由焦斑附近的 STED 强度分布形状决定。在该区域，由螺旋相位延迟产生的焦区分布 $h_"STED"$（参见第 1.2.3 节）可很好地近似为二维抛物线 [52]：

#eqn("1.48")[$ (h_"STED" (x, y))/(h_"cal" (0, 0)) approx 4 a (x^2 + y^2). $]

#noind[这里 $h_"cal" (0, 0)$ 是第 1.2.2 节已知的校准因子，$a$ 为所谓图样陡度，正比于 $h_"STED"$ 在几何焦点处的曲率。图 1.14a 给出二维 STED 强度分布（上，参见图 1.13b）以及抛物线拟合的良好吻合（中）。注意图样陡度的定义与早先定义不同：这里相对 $h_"cal" (0, 0)$ 归一化，而 Harke 等人把 $a$ 相对焦平面内 $h_"STED" (x, y)$ 的最大强度归一化 [52]。]

把 (1.46)、(1.47)、(1.48) 与第 1.2.2 节的 $eta(x, y)$ 的 (1.43) 结合，得到有效 STED PSF $h_"eff"$ 的较简单表达式，它呈二维高斯峰形：

#eqn("1.49")[$ h_"eff" (x, y) = e^(-4 ln 2 (x^2 + y^2)(d_(x,y)^(-2) + a zeta)). $]

#noind[其横向 FWHM 为]

#eqn("1.50")[$ d_"STED" = d_(x,y) / sqrt(1 + d_(x,y)^2 a zeta). $]

#noind[对于足够大的饱和因子，STED 显微镜可达分辨率仅由图样陡度与饱和因子的乘积决定：]

#eqn("1.51")[$ d_"STED" = 1 / sqrt(a zeta). $]

#noind[图 1.14a（下）给出按 (1.50) 横向 STED 分辨率随饱和因子 $zeta$ 的变化。本例计算采用 NA 1.4 油浸物镜（$n = 1.518$，$lambda_"ex" = 640$ nm，$lambda_"STED" = 775$ nm），当 $zeta approx 28$ 时达到 50 nm 分辨率，对应分辨率提高 5 倍。]

该分辨率公式不限于这里的二维 STED 图样；只要零强度斑附近可以合理使用抛物线拟合，它都适用，特别是通常用于提高轴向分辨率的 STED 图样（参见第 1.2.3 节与图 1.12b）。图 1.14b 显示拟合与沿轴向的相应焦区强度分布吻合良好，并给出可达轴向分辨率。这里同样采用 NA = 1.4 的油浸物镜（$lambda_"ex" = 640$ nm，$lambda_"STED" = 775$ nm）。由于 FWHM 更大且图样陡度更小，$zeta = 28$ 时轴向分辨率仅为 103 nm，但仍对应分辨率提高 6 倍。

对三维结构成像时，往往希望三个方向的分辨率都提高，这可通过两个 STED 图样的非相干叠加实现。研究表明，把总可用功率的 30% 分配给二维图样、70% 分配给轴向图样，在焦体积大小与轴向分辨率方面较为有利 [40]。

#figfile("1.14", [螺旋相位延迟（a）与中心相位延迟（b）情形下的图样陡度与分辨率。上：通过几何焦点的 $x$-$y$ 平面与 $x$-$z$ 平面内的焦区强度分布。中：沿白色虚线（黑）的强度剖面在两种情形下都可在极小值附近用抛物线（红）很好地拟合。下：利用拟合得到的图样陡度及相应方向上给出的激发 PSF FWHM，按 (1.50) 计算横向和轴向分辨率。计算采用 NA 1.4 油浸物镜（$n = 1.518$），$lambda_"ex" = 640$ nm，$lambda_"STED" = 775$ nm。], width: 88%)

= 成像示例

STED 显微术已成为生命科学不可或缺的工具，因为它能以非侵入方式揭示传统光学显微镜看不到的细节。迄今，纳米显微术已成功应用于免疫学、信号传导、病毒学、细菌学和癌症生物学等多个领域 [53]。特别是同时标记不同类型蛋白质，并以超分辨记录其相对空间分布，可为蛋白质共定位与相互作用提供重要洞见。为展示 STED 显微术当前的性能，下面给出若干细胞成像例子。

=== 例 1：高尔基体与核孔复合体

图 1.15 显示 Vero 细胞中结构复杂的高尔基体（蓝）。这种细胞器是内质网蛋白质产物的收集与分发站，合成并修饰质膜成分，并产生初级溶酶体。高尔基体旁边可见易于辨认的卵形细胞核，呈红色。更准确地说，图中显示的是核孔复合体——包围细胞核的核被膜的一部分，它允许物质跨核被膜运输。

共聚焦和 STED 成像时，GM130（高尔基体）与 NUP98（核孔复合体）两种蛋白质先由靶向相应蛋白的一抗标记，再由结合一抗的染料标记二抗（Abberior STAR ORANGE、Abberior STAR RED）进行免疫标记。显然，RESCue STED 图像中结构被分辨出更多细节，尤其能辨认核孔复合体蛋白的环状排列（参见图 1.15 插图中的虚线圆）。单个 NUP98 环的直径约为 70 nm。为便于观察，插图中的 STED 图像经过平滑处理。数据由德国 Abberior Instruments 提供。

#figfile("1.15", [Vero 细胞核孔复合体亚基（NUP98，红）与高尔基体（GM130，蓝）的共聚焦与 RESCue STED 图像。样品用 Abberior STAR RED 与 Abberior STAR ORANGE 进行间接免疫标记，采用 Abberior Instruments Facility Line STED 显微镜采集。图示为原始图像栈的最大投影。插图表明 RESCue STED 显微术能分辨核孔复合体蛋白的环状组织（白色虚线圆所示）。单个 NUP98 环的直径约为 70 nm。为便于观察，插图中的 STED 图像经过平滑处理。数据由德国 Abberior Instruments 提供。], width: 88%)

=== 例 2：神经元的纳米显微成像

神经元是高度特化的细胞，是神经系统的基本构建单元，在全身传递信息。STED 纳米显微术揭示，神经元轴突、树突和棘颈中的短肌动蛋白丝由血影蛋白四聚体桥接，形成约 190 nm 的周期结构 [53]。

图 1.16 给出原代大鼠海马神经元轴突中肌动蛋白（蓝）与 $beta$ II 血影蛋白（红）分布的典型测量。共聚焦图像中只能获得很少的共定位信息，而在 STED 图像中，$beta$ II 血影蛋白以及肌动蛋白的特征周期性清晰可见。插图突出了先前被掩盖、在 STED 图像中清晰可见的细节。

#figfile("1.16", [原代大鼠海马神经元中血影蛋白周期性的共聚焦与 STED 图像。注意远端轴突上特征性的约 190 nm $beta$ II 血影蛋白周期性（红、蓝），它只在 STED 图像中可见。标记结构：$beta$ II 血影蛋白（红，Abberior STAR635P）、肌动蛋白（蓝，Abberior STAR 580）。采用 Abberior Instruments STEDYCON 显微镜采集，图示为原始数据。数据由德国 Abberior Instruments 提供。], width: 88%)

=== 例 3：线粒体的纳米显微成像

线粒体虽以细胞“动力工厂”著称，也是执行凋亡——真核细胞中严格调控的自杀程序——的关键角色 [53]。此外，线粒体损伤及其后功能障碍是多种人类疾病的重要因素。培养的哺乳动物细胞中线粒体直径约为 300–500 nm，传统光学显微镜无法触及这一结构。

STED 纳米显微术揭示，外膜转位酶复合体的跨膜受体蛋白 Tom20 在线粒体表面成簇分布 [53]。超分辨研究还表明，线粒体拟核的直径为 70–110 nm，并可据此推断每个拟核中线粒体 DNA（mtDNA）的拷贝数 [53]。

#figfile("1.17", [Vero 细胞中线粒体蛋白（Tom20，红）与线粒体基因组（双链 DNA，绿）的共聚焦与 STED 图像。样品用 Abberior STAR RED 与 Abberior STAR ORANGE 进行间接免疫标记，采用 Abberior Instruments Facility Line STED 显微镜采集。图示为原始数据。数据由德国 Abberior Instruments 提供。], width: 88%)

图 1.17 显示 Vero 细胞线粒体的像。Tom20 蛋白呈红色，mtDNA 呈绿色。同样，STED 图像清楚显示两种蛋白的成簇与共定位，而共聚焦图像只能得出很少结论。

#block(width: 100%, above: 1em, below: 0.5em)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
  #set text(size: 9.1pt, fill: luma(55))
  *致谢*　感谢 Andreas Schönle 与 Jan Keller-Findeisen 提供按矢量衍射理论计算电场的软件，感谢 Jan Keller-Findeisen 对饱和功率的定义，感谢 Abberior Instruments 提供应用图像，并感谢 Jaydev Jethwa 审校。
]

#refhead()

#refs-list(
  [1. Abbe, E.: On the Estimation of aperture in the microscope. J. Royal Microsc. Soc. *1*(3), 388–423 (1881)（London, UK: Williams & Norgate）],
  [2. Wolf, E.: Electromagnetic diffraction in optical systems. I. An Integral Representation of the Image Field. Proc. R. Soc. London, Ser. A *253*, 349–357 (1959)],
  [3. Egner, A., Hell, S.W.: Equivalence of the Huygens-Fresnel and Debye approach for the calculation of high aperture point-spread functions in the presence of refractive index mismatch. J. Microsc. *193*, 244–249 (1999)],
  [4. Richards, B., Wolf, E.: Electromagnetic diffraction in optical systems. II. Structure of the image field in an aplanatic system. Proc. R. Soc. London, Ser. A *253*, 358–379 (1959)],
  [5. Egner, A., Schrader, M., Hell, S.W.: Refractive index mismatch induced intensity and phase variations in fluorescence confocal, multiphoton and 4Pi-microscopy. Opt. Commun. *153*, 211–217 (1998)],
  [6. Born, M., Wolf, E.: Principles of Optics. Pergamon Press Ltd., Oxford (1999)],
  [7. Haustein, E., Schwille, P.: Trends in fluorescence imaging and related techniques to unravel biological information. HFSP J. *1*, 169–180 (2007)],
  [8. Lichtman, J.W., Conchello, J.-A.: Fluorescence microscopy. Nat. Methods *2*, 910–919 (2005)],
  [9. Rost, F.W.D.: Fluorescence Microscopy, vol. 2. Cambridge University Press, Cambridge, New York (1992)],
  [10. Wöll, D., Flors, C.: Super-resolution fluorescence imaging for materials Science. Small Methods *1*, 1700191 (2017)],
  [11. Yuste, R.: Fluorescence microscopy today. Nat. Methods *2*, 902–904 (2005)],
  [12. Ettinger, A., Wittmann, T.: Fluorescence live cell imaging. In: Waters, J.C., Wittman, T. (eds.), Quantitative Imaging in Cell Biology. Methods in Cell Biology, vol. 123, pp. 77–94. Elsevier (2014)],
  [13. Stephens, D.J., Allan, V.J.: Light microscopy techniques for live cell imaging. Science *300*, 82–86 (2003)],
  [14. Drummen, G.P.C.: Fluorescent probes and fluorescence (microscopy) techniques—illuminating biological and biomedical research. Molecules *17*, 14067–14090 (2012)],
  [15. Shaner, N.C., Steinbach, P.A., Tsien, R.Y.: A guide to choosing fluorescent proteins. Nat. Methods *2*, 905–909 (2005)],
  [16. Suzuki, T., Matsuzaki, T., Hagiwara, H., Aoki, T., Takata, K.: Recent advances in fluorescent labeling techniques for fluorescence microscopy. Acta Histochem. Cytochem. *40*, 131–137 (2007)],
  [17. Valeur, B.: Molecular Fluorescence Principles and Applications. Wiley-VCH Verlag GmbH, Weinheim, New York, Chichester, Brisbane, Singapor, Toronto (2001)],
  [18. Lakowicz, J.R.: Principles of Fluorescence Spectroscopy, 3rd edn. Springer, New York (2006)],
  [19. Abbe, E.: Beiträge zur Theorie des Mikroskops und der mikroskopischen Wahrnehmung. Archiv f. mikrosk. Anatomie *9*, 413–468 (1873)],
  [20. Lord Rayleigh Sec. R.S.: XV. On the theory of optical images, with special reference to the microscope. London Edinb. Dublin Philos. Mag. J. Sci. *42*, 167–195 (1896)],
  [21. Minsky, M.: Microscopy apparatus, US Patent US3013467A, 19 Dec 1961],
  [22. Davidovits, P., Egger, M.D.: Scanning laser microscope. Nature *223*, 831–831 (1969)],
  [23. Davidovits, P., Egger, M.D.: Scanning laser microscope for biological investigations. Appl. Opt. *7*, 1615 (1971)],
  [24. Sheppard, C.J.R., Choudhury, A.: Image formation in the scanning microscope. Opt. Acta *24*, 1051–1073 (1977)],
  [25. Wilson, T.: Optical sectioning in confocal fluorescent microscopes. J. Microsc. *154*, 143–156 (1989)],
  [26. Wilson, T.: Optical sectioning in fluorescence microscopy. J. Microsc. *242*, 111–116 (2010)],
  [27. Wilson, T.: Resolution and optical sectioning in the confocal microscope. J. Microsc. *244*, 113–121 (2011)],
  [28. Wilson, T., Sheppard, C.: Theory and Practice of Scanning Optical Microscopy. Academic Press Inc., London (1984)],
  [29. Cox, I.J., Sheppard, C.J.R.: Information capacity and resolution in an optical system. J. Opt. Soc. Am. A *3*, 1152 (1986)],
  [30. Hell, S.W.: Far-field optical nanoscopy. Science *316*, 1153–1158 (2007)],
  [31. Hell, S.W., Wichmann, J.: Breaking the diffraction resolution limit by stimulated emission: stimulated-emission-depletion fluorescence microscopy. Opt. Lett. *19*, 780–782 (1994)],
  [32. Klar, T.A., Hell, S.W.: Subdiffraction resolution in far-field fluorescence microscopy. Opt. Lett. *24*, 954–956 (1999)],
  [33. Willig, K.I., Rizzoli, S.O., Westphal, V., Jahn, R., Hell, S.W.: STED microscopy reveals that synaptotagmin remains clustered after synaptic vesicle exocytosis. Nature *440*, 935–939 (2006)],
  [34. Wurm, C.A., Neumann, D., Lauterbach, M.A., Harke, B., Egner, A., Hell, S.W., Jakobs, S.: Nanoscale distribution of mitochondrial import receptor Tom20 is adjusted to cellular conditions and exhibits an inner-cellular gradient. Proc. Natl. Acad. Sci. USA *108*, 13546–13551 (2011)],
  [35. Takasaki, K.T., Ding, J.B., Sabatini, B.L.: Live-cell superresolution imaging by pulsed STED two-photon excitation microscopy. Biophys. J. *104*, 770–777 (2013)],
  [36. Westphal, V., Rizzoli, S.O., Lauterbach, M.A., Kamin, D., Jahn, R., Hell, S.W.: Video-rate far-field optical nanoscopy dissects synaptic vesicle movement. Science *320*, 246–249 (2008)],
  [37. Westphal, V., Hell, S.W.: Nanoscale resolution in the focal plane of an optical microscope. Phys. Rev. Lett. *94*, 143903 (2005)],
  [38. Rittweger, E., Han, K.Y., Irvine, S.E., Eggeling, C., Hell, S.W.: STED microscopy reveals crystal colour centres with nanometric resolution. Nat. Photonics *3*, 144–147 (2009)],
  [39. Wildanger, D., Patton, B.R., Schill, H., Marseglia, L., Hadden, J.P., Knauer, S., Schönle, A., Rarity, J.G., O’Brien, J.L., Hell, S.W., Smith, J.M.: Solid immersion facilitates fluorescence microscopy with nanometer resolution and sub-angström emitter localization. Adv. Opt. Mater. *24*, OP309–OP313 (2012)],
  [40. Harke, B., Ullal, C.K., Keller, J., Hell, S.W.: Three-dimensional nanoscopy of colloidal crystals. Nano Lett. *8*, 1309–1313 (2008)],
  [41. Ullal, C.K., Schmidt, R., Hell, S.W., Egner, A.: Block copolymer nanostructures mapped by far-field optics. Nano Lett. *9*, 2497–2500 (2009)],
  [42. Ullal, C.K., Primpke, S., Schmidt, R., Böhm, U., Egner, A., Vana, P., Hell, S.W.: Flexible microdomain specific staining of block copolymers for 3D optical nanoscopy. Macromolecules *44*, 7508–7510 (2011)],
  [43. Klar, T.A., Wollhofen, R., Jacak, J.: Sub-Abbe resolution: from STED microscopy to STED lithography. Phys. Scr. *2014*, 014049 (2014)],
  [44. Wollhofen, R., Katzmann, J., Hrelescu, C., Jacak, J., Klar, T.A.: 120 nm resolution and 55 nm structure size in STED-lithography. Opt. Express *21*, 10831 (2013)],
  [45. Staudt, T., Engler, A., Rittweger, E., Harke, B., Engelhardt, J., Hell, S.W.: Far-field optical nanoscopy with reduced number of state transition cycles. Opt. Express *19*, 5644–5657 (2011)],
  [46. Heine, J., Reuss, M., Harke, B., D’Este, E., Sahl, S.J., Hell, S.W.: Adaptive-illumination STED nanoscopy. Proc. Natl. Acad. Sci. *114*, 9797–9802 (2017)],
  [47. Klar, T.A.: Progress in Stimulated Emission Depletion Microscopy. (Berichte aus der Physik). Shaker Verlag, Aachen (2001)],
  [48. Hell, S.W.: Increasing the resolution of far-field fluorescence light microscopy by point-spread-function engineering. In: Lakowicz, J.R. (ed.) Topics in Fluorescence Spectroscopy, vol. 5, pp. 361–426. Kluwer Academic Publishers, New York, Boston, Dordrecht, London, Moscow (2002)],
  [49. Dyba, M., Keller, J., Hell, S.W.: Phase filter enhanced STED-4Pi fluorescence microscopy: theory and experiment. New J. Phys. *7*, 134 (2005)],
  [50. Klar, T.A., Jakobs, S., Dyba, M., Egner, A., Hell, S.W.: Fluorescence microscopy with diffraction resolution barrier broken by stimulated emission. Proc. Natl. Acad. Sci. USA *97*, 8206–8210 (2000)],
  [51. Keller, J., Schönle, A., Hell, S.W.: Efficient fluorescence inhibition patterns for RESOLFT microscopy. Opt. Express *15*, 3361–3371 (2007)],
  [52. Harke, B., Keller, J., Ullal, C.K., Westphal, V., Schönle, A., Hell, S.W.: Resolution scaling in STED microscopy. Opt. Express *16*, 4154–4162 (2008)],
  [53. Sahl, S.J., Hell, S.W., Jakobs, S.: Fluorescence nanoscopy in cell biology. Nat. Rev. Mol. Cell Biol. *18*, 685–701 (2017)],
)
]
