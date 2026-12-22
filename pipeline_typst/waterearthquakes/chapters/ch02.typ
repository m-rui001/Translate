#import "../style.typ": *

#chapter(2)[地下水流动与运移]

#block(width: 100%, above: 0.4em, below: 0.9em, {
  set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.55em)
  set text(size: 9.7pt, fill: luma(45))
  [#text(weight: "bold")[摘要]　我们总结地下水流动与运移的基本原理与控制方程。涵盖的主题包括压力与水头的概念、达西定律、渗透率与储水。我们比较饱和流动与非饱和流动，并介绍热量与溶质运移。
  ]
})

#heading(level: 2)[引言]

关于地下水流动与运移的理论和实践，已有许多优秀的教材可供参考（例如 Bear 1972; Freeze and Cheery 1979; de Marsily 1986; Fetter 2000; Ingebritsen et al. 2006）。这里我们概述其要点，以便后续讨论具备相应的背景和理论基础。

多孔介质中地下水流动的研究对若干相关学科都很重要，包括地下水水文地质学、污染物运移、油藏工程、化学工程，以及较晚近的地震水文学。自从 Henry Darcy 根据 1855 年和 1856 年进行的柱实验建立了我们今天所称的达西定律以来，这一直是一个活跃的研究领域。

含水层是一种具有渗透性和孔隙性的地质建造或裂隙带，它允许显著的流体流动，因而可以作为地下水源。近些年来，含水层越来越多地被用于储存油气勘探和核能生产过程中伴生的废水。隔水层（aquiclude）是不透水的地质单元，能阻止水的流动；弱透水层（aquitard）是半隔水的单元，可允许有限的水流通过。

承压含水层两侧均被弱透水层或隔水层所限制。无压含水层（也称潜水含水层或地下水面含水层）底部由弱透水层或隔水层限制，顶部则为地下水面。越流含水层仅顶部和（或）底部部分地被弱透水层所隔水。大多数含水层的性状介于承压与无压这两个端元之间。跨越承压含水层边界的垂向流动阻力并非无限大，含水层对外加荷载的响应可能取决于荷载的时间尺度。换言之，含水层的越流可能是频率依赖的。例如，承压含水层在低频下可能跨越边界交换水流；与此同时，无压含水层在高频下可能表现出某些承压行为。此外，当地下水系统受到应力作用（例如地震）时，其渗透率可能发生变化，因此承压性可能是一种动态性质。例如，承压含水层在地震之后可能变为越流含水层，其渗透率可能随时间恢复，也可能不会在震后很快恢复。

多孔地质单元由固体组分和空隙空间组成。固体组分构成骨架，空隙空间称为孔隙。大多数无压含水层的骨架由未固结沉积物组成，粒径从细砂到砾石，其渗透率随粒径和分选程度的增大而增大。粒径细于粉砂的沉积物通常没有足够高的渗透率来允许显著的流体流动。承压含水层既可以由未固结沉积物组成，也可以由固结沉积物（沉积岩）组成。某些火成岩，例如裂隙花岗岩、火山碎屑沉积物和熔岩，可能具有可观的连通孔隙和裂隙来传导地下水，因而可以构成良好的含水层。

将地下水作为连续介质研究时，需要定义代表性单元体（representative elementary volume, REV）：它相对于微观非均质性（矿物颗粒、孔隙）的尺度足够大，使得其平均水力性质在各处几乎保持恒定；但同时又足够小，以便在连续介质研究中被当作微观尺度处理。根据这一定义，我们可以把孔隙度定义为多孔岩石或沉积物 REV 中空隙体积与总体积之比，即

#eqn[(2.1)][$ phi = frac("REV 中空隙的体积", "REV 的总体积") $]

地壳物质的孔隙度在有些结晶岩中可以小到约 0，而在某些富黏土沉积物或火山沉积物中可以大到 80% 以上。我们进一步区分孤立孔隙度与连通孔隙度。只有连通孔隙度为地下水流动提供通道，记作 $phi_e$——有效孔隙度。然而，“孔隙度”一词常用来表示有效孔隙度，符号 $phi_e$ 的下标也常常省略。

地表以下的最上层通常是非饱和的，在这一层中含水率通常随深度增加，直到岩石或沉积物完全饱和。因此，如图 2.1 所示，地下可沿垂向划分为非饱和带（其中孔隙空间部分被地下水充填、部分被空气充填）与饱和带（其中所有孔隙都被地下水充填）。

地下水面是地下水面之上的一个压力为大气压的面；在平衡状态下，其高程就是井中水位的高程。地下水面的垂向位置会随时间变化，响应于降水、地震、潮汐、气压以及灌溉等人类活动。

#fig("2.1", [地下水赋存中的非饱和带与饱和带。$theta$ 为含水率（水的体积除以总体积），$theta_s$ 为饱和含水率，$theta_r$ 为残余含水率。], [#figph("2.1")])

饱和带上方的非饱和带一直延伸到地表。在这里，孔隙水与固体颗粒表面之间的毛管力会克服重力把地下水从地下水面向上吸引，形成一个负压且饱和度可变的带，也称为“毛管带”。在毛管力作用下，饱和带实际上会越过地下水面延伸一定距离进入包气带，该处压力为负。沿用前人（例如 Bear 1972; Gillham 1984）的术语，我们把地下水面之上这一饱和层称为“毛管边缘”（图 2.1）。

毛管带可能显著影响对地震的水文地质响应。例如，2010 年智利 M8.8 级马乌莱（Maule）地震之后，Mohr 等（2015）报道了智利海岸山脉河流流量增加，并提出流量增加是由于非饱和带中地下水的释放。Breen 等（2020）通过柱实验验证了这一假说，并表明强烈的振动（如地震晃动）可能破坏毛管张力，从而从非饱和砂中释放水分。已知毛管带还会显著影响含水层对海洋潮汐（例如 Barry et al. 1996）和固体潮（Wang et al. 2019）的响应。

在大多数地下水研究中，孔隙水被视为密度和黏度恒定的淡水。在研究水与地震的相互作用时，某些情况下这一点可能发生显著变化。一个值得注意的例子是由烃类生产伴生废水注入引起的诱发地震活动。此时，注入的高密度盐水可能驱动深部流动并引起持续的诱发地震（例如 Pollyea et al. 2019）。另一方面，在为开采地热能而开发的某些增强型地热系统（Enhanced Geothermal Systems, EGS）中，注入的水可能被地壳高温加热而体积膨胀，其黏度和密度可能与环境条件有显著差异。受热水的膨胀可能在岩石中产生张性裂隙并诱发非双力偶地震（例如 Martínez-Garzón et al. 2017）。在这些情况下，水的密度和黏度随压力和温度而变化，从而随空间和时间变化。

#heading(level: 2)[压力、水头与达西定律]

地下水流动既由压力能的梯度驱动，也由重力能（高程）驱动；在水文地质学中，二者可方便地合并为水头 $h$ [m]：

#eqn[(2.2)][$ h = frac(P, rho_f g) + z $]

其中 $P$ [Pa] 是流体压力，$g$ [m/s²] 是重力加速度，$rho_f$ [kg/m³] 是流体密度，$z$ [m] 是高程。方程右端第一项是压力水头，第二项是位置水头。

Henry Darcy 根据 1855 年和 1856 年进行的柱实验，建立了我们今天所说的达西定律。渗透率单位达西（darcy，约 $10^(-12) "m"^2$）以他的名字命名。根据达西定律，比流量 $bold(q)$ [m/s]（单位面积的体积通量）为

#eqn[(2.3)][$ bold(q) = -bold(K) dot nabla h $]

其中粗体符号表示矢量或张量。$bold(K)$ [m/s] 是水力传导率，为二阶张量，取决于流体（密度 $rho_f$ 和黏度 $mu$ [Pa·s]）与多孔材料（渗透率 $bold(k)$ [m²]）两方面的性质：

#eqn[(2.4)][$ bold(K) = frac(rho_f g bold(k), mu) $]

在大多数地下水研究中，水温几乎均匀，因而水的密度和黏度几乎恒定，此时使用参数 $bold(K)$ 而不是 $bold(k)$ 往往更为方便。此外，通常也方便把笛卡尔坐标系的坐标轴沿着 $bold(K)$ 张量的主方向取向，使对角元取主值 $K_x$、$K_y$、$K_z$，而非对角元为零。在这种情况下，达西定律（2.3）具有如下形式：

#eqn[(2.5a)][$ q_x = -K_x frac(partial h, partial x) $]
#eqn[(2.5b)][$ q_y = -K_y frac(partial h, partial y) $]
#eqn[(2.5c)][$ q_z = -K_z frac(partial h, partial z) $]

对于高达约 10 的雷诺数，达西定律被发现是一个良好的近似；雷诺数定义为 $rho_f v d \/ mu$，其中 $d$ 是孔隙尺度，$v$ 是流体本身的流速（又称间隙流速、孔隙流速、线流速或渗流流速），它不同于比流量，可近似为

#eqn[(2.6)][$ upsilon ~ q \/ phi $]

其中 $phi$ 是孔隙度。

#heading(level: 2)[层状介质的渗透率]

上一节表明，渗透率一般是二阶张量。本节将表明，水文地质环境中常见的层状岩石，其平均渗透率通常是各向异性的，即使每个单独层的渗透率是各向同性的。对于层状岩石，平行于层理和垂直于层理的平均渗透率分别为

#eqn[(2.7a)][$ k_parallel = frac(sum_i k_i b_i, b_t) $]
#eqn[(2.7b)][$ k_perp = frac(b_t, sum_i b_i \/ k_i) $]

其中 $k_i$ 是第 $i$ 层的渗透率，$b_i$ [m] 是第 $i$ 层的厚度，$b_t$ 是层状沉积物或岩石的总厚度。式（2.7a, b）表明，平行于层状岩石或沉积物层理的平均渗透率由导水系数（$b_i k_i$）最大的层主导，而垂直于层理的平均渗透率则由 $k_i \/ b_i$ 最小的层主导。因此，即使每一单独层的渗透率都是各向同性的，层状岩石的平均渗透率一般也是各向异性的。

渗透率也可能随时间演化，这归因于持续进行的地质与生物地球化学过程，例如溶解、沉淀以及黏土矿物、裂隙和裂缝的形成。方解石溶解的时间尺度为 $10^4$–$10^5$ 年，而二氧化硅沉淀的时间尺度为数周至数年。渗透率也可能在地震期间突然变化，时间尺度为一秒到数十秒。此外，渗透率还可以具有尺度依赖性并在空间上变化。

#heading(level: 2)[单位储水系数与给水度]

单位储水系数 $S_s$ [m⁻¹] 是饱和承压含水层中单位水头变化时、单位体积含水层所释放的水量，即

#eqn[(2.8)][$ S_s = frac(1, rho_f) (partial (phi rho_f))/(partial h) $]

将 $h$ 替换为 $P \/ (rho_f g)$ 并应用链式法则，$ (partial (phi rho_f))/(partial h) = (partial (phi rho_f))/(partial P) (partial P)/(partial h) $，我们得到

#eqn[(2.9)][$ S_s = rho_f g (beta_phi + phi beta_f) $]

其中 $beta_phi = (partial phi)/(partial P)$ 和 $beta_f = 1/rho_f (partial rho_f)/(partial P)$ 分别是孔隙度与水的压缩系数（单位 Pa⁻¹）。饱和承压含水层的储水系数为 $S = b S_s$，其中 $b$ 是含水层厚度。$S_s$ 的量纲为 [m⁻¹]，而 $S$ 是无量纲的。

无压含水层的给水度 $S_y$ 的定义与此类似，只不过这里从单位截面积的沉积物或岩石柱中释放的水量是由于地下水面的单位变化而非水头的单位变化引起的。排出的水体积与含水层体积之比即为给水度。

#heading(level: 2)[饱和流动]

#heading(level: 3)[等温流动]

大多数地震诱发水文过程的研究只考虑温度几乎恒定的最上部地壳；因此孔隙水的密度和黏度也几乎恒定，这显著简化了控制地下水流动的微分方程。我们将首先讨论这一点。

在没有流体源的情况下，饱和含水层中流体质量的连续性（质量守恒）方程为

#eqn[(2.10)][$ (partial (phi rho_f))/(partial t) = -nabla dot (rho_f bold(q)) + rho_f Q $]

其中 $Q$ 是单位体积的流体源（正）或汇（负）。

应用链式法则 $ (partial (phi rho_f))/(partial t) = (partial (phi rho_f))/(partial h) (partial h)/(partial t) $、达西定律（2.3）以及单位储水系数的定义（2.8），我们得到饱和流动的微分方程

#eqn[(2.11)][$ rho_f S_s (partial h)/(partial t) = nabla dot (rho_f K nabla h) + rho_f Q $]

在流体密度 $rho_f$ 为常数的大多数研究中，我们得到更熟悉的饱和流动方程形式

#eqn[(2.12a)][$ S_s (partial h)/(partial t) = nabla dot (K nabla h) + Q $]

我们取沿 $bold(K)$ 主方向的笛卡尔坐标系。若 $K_x$、$K_y$ 和 $K_z$ 在空间上为常数，式（2.12a）可写为

#eqn[(2.12b)][$ S_s (partial h)/(partial t) = K_x (partial^2 h)/(partial x^2) + K_y (partial^2 h)/(partial y^2) + K_z (partial^2 h)/(partial z^2) + Q $]

在研究流向水井的地下水流时，采用极坐标。此时含水层通常被视为水平且侧向各向同性的层，因此 $bold(K)$ 的主分量为 $K_r$ 和 $K_z$。式（2.12a）于是可写为

#eqn[(2.12c)][$ S_s (partial h)/(partial t) = K_r ( (partial^2 h)/(partial r^2) + 1/r (partial h)/(partial r) ) + K_z (partial^2 h)/(partial z^2) + Q $]

#heading(level: 3)[变温条件下的流动]

当地下水跨越相当大的深度流动，或出现在沿流动路径温度变化的地热区时，等温流动的假设不再成立。此时需要把地下水流动方程与热量运移方程“耦合”起来，使物理参数的温度依赖性可作为时间的函数计算出来，同时也能同时计算地下水流动对地下水温度的影响。这里我们仅考虑地下水温度对流动方程的影响。仅考虑温度对流体密度和流体黏度的影响，可将二维流动方程写为

#eqn[(2.13)][$ S_s (partial h)/(partial t) = partial/(partial x) ( (rho_w (T) g k_H)/(mu(T)) (partial h)/(partial x) ) + partial/(partial z) ( (rho_w (T) g k_V)/(mu(T)) (partial h)/(partial z) ) $]

其中 $k_H$ 和 $k_V$ 分别是水平和垂向渗透率，$rho_w$ 和 $mu$ 分别是水的密度和黏度；$S_s$ 是单位储水系数，定义为

#eqn[(2.14)][$ S_s = frac(1, rho_w (T)) (partial [phi rho_w (T)])/(partial h) $]

#heading(level: 2)[非饱和流动]

这里仅考虑等温流动。Richards（1931）表明，达西定律中流量与驱动力之间的基本比例关系（如前面对饱和流动所示，式 2.3）对非饱和流动仍然成立。饱和流动与非饱和流动的本质区别在于，后者的水力传导率 $K$ 是多孔介质含水率 $theta$ 的函数，含水率定义为

#eqn[(2.15)][$ theta = frac("REV 中水的体积", "REV 的总体积") $]

于是，非饱和流动的达西方程具有如下形式（Richards 1931）：

#eqn[(2.16)][$ bold(q) = -K(theta) dot nabla h $]

其中 $h$ 是水头，与式（2.2）相同，但由于毛管力作用而取负值，常称为吸力或“基质势”。$K(theta)$ 是非饱和水力传导率张量，通常表示为 $K(theta) = k_r (theta) K_s$，其中 $k_r (theta)$ 是相对传导率，在 0 到 1 之间变化，$K_s$ 是饱和水力传导率张量。

忽略流体源时，非饱和岩石中流体的连续性方程为

#eqn[(2.17)][$ (partial (theta rho_f))/(partial t) = -nabla dot (rho_f bold(q)) $]

若假设非饱和流动中的水不可压缩，式（2.17）变为

#eqn[(2.18)][$ (partial theta)/(partial t) = -nabla dot bold(q) $]

联立式（2.16）与（2.18），得到控制非饱和流动的方程

#eqn[(2.19)][$ C(theta) (partial h)/(partial t) = nabla dot [K(theta) nabla h] $]

其中 $C(theta)$ [m⁻¹] 是比水容量，定义为（Bear 1972, p 496）

#eqn[(2.20)][$ C(theta) = (partial theta)/(partial h) $]

对于水平层状多孔介质，含水率 $theta$ 仅在垂向变化；我们取 $z$ 轴沿垂向、$x$ 轴和 $y$ 轴位于水平面内并沿主方向的笛卡尔坐标系。于是 $K_z (theta)$ 依赖于 $z$，而 $K_x (theta)$ 和 $K_y (theta)$ 在空间上为常数。式（2.19）简化为

#eqn[(2.21)][$ C(theta) (partial h)/(partial t) = K_x (theta) (partial^2 h)/(partial x^2) + K_y (theta) (partial^2 h)/(partial y^2) + partial/(partial z) ( K_z (theta) (partial h)/(partial z) ) $]

类似地，对于流向水井的地下水流研究，有

#eqn[(2.22)][$ C(theta) (partial h)/(partial t) = K_r (theta) ( (partial^2 h)/(partial r^2) + 1/r (partial h)/(partial r) ) + partial/(partial z) ( K_z (theta) (partial h)/(partial z) ) $]

将式（2.21）和（2.22）与饱和流动方程（2.12b）和（2.12c）比较可以看出，饱和流动与非饱和流动的差别在于：非饱和流动的传导率是含水率的函数，且单位储水系数 $S_s$ 被比水容量 $C(theta)$ 取代。

#heading(level: 2)[热量运移]

地下水系统中的热量运移通过热传导和流体流动的平流两种方式发生。传导运移由傅里叶定律控制：

#eqn[(2.23)][$ bold(q)_h = -bold(K)_h dot nabla T $]

其中 $bold(q)_h$ [W/m²] 是传导热通量，$bold(K)_h$ [W/(m·K)] 是热导率张量，$T$ [K] 是温度。岩石的水力传导率可变化 16 个数量级，而平均热导率 $K_h$ 的变化不到 5 倍。黏土是导热性最差的材料之一，其 $K_h = 1$ W/(m·K)；而花岗岩是较好的热导体，其 $K_h = 3$ W/(m·K)。对于饱和多孔介质，平均热导率可估算为

#eqn[(2.24)][$ K_h = K_f^phi K_r^(1-phi) $]

其中 $K_f$ 和 $K_r$ 分别是孔隙流体和固体岩石的热导率。在 25 °C 时，$K_f$ 约为 0.6 W/(m·K)，因此饱和多孔岩石的热导率主要由矿物组成决定。

将傅里叶定律（2.23）与热能守恒定律结合，我们得到传导热输运的微分方程

#eqn[(2.25)][$ rho c (partial T)/(partial t) = nabla dot (bold(K)_h nabla T) + Q_h $]

其中 $rho$ [kg/m³] 和 $c$ [J/(kg·K)] 分别是含水层的体积密度与比热容，$Q_h$ 是单位体积的热源（正）或热汇（负）。若 $Q_h = 0$ 且含水层均匀各向同性（即 $K_h$ 为常数），式（2.25）化为简化的形式

#eqn[(2.26)][$ c rho (partial T)/(partial t) = K_h nabla^2 T $]

对于孔隙度为 $phi$ 的多孔岩石，乘积 $c rho$ 可由含水层固体和流体组分的算术平均估算，即 $c rho = phi rho_f c_f + (1 - phi) rho_r c_r$，其中 $c_f$ 是孔隙流体的比热容，$c_r$ 是岩石基质的比热容。

流体流动能有效地输运热量。平流输运量与热能的梯度及比流量成正比。因此，地下水中的热量运移既包括传导过程，也包括平流过程，其控制方程变为

#eqn[(2.27)][$ [phi rho_f c_f + (1 - phi) rho_r c_r] (partial T)/(partial t) = K_h nabla^2 T - rho_f c_f bold(q) dot nabla T $]

方程中的比流量 $bold(q)$ 把地下水流动与热量运移耦合起来。在大多数研究中，温度对流动的影响较小，流动与热量运移之间的“耦合”被当作“单向”处理，即把地下水流量纳入运移方程，而流动方程则假定为等温条件（2.12a）。

当地下水温度几乎恒定时，等温假设是可以接受的。然而，在当地下水跨越陡峭地温梯度的情形中（如地热系统），温度可能影响水的密度和黏度，进而影响地下水流速和流向。压力的影响相对较小，通常忽略。在这种情况下，地下水运移方程变为非线性，可表示为

#eqn[(2.28)][$ (partial [rho(T) c(T) T])/(partial t) = nabla dot [K_h (T) nabla T] - bold(q) dot nabla [rho_f (T) c_f (T) T] $]

其中 $c$ 和 $rho$ 分别是体积沉积物或岩石的比热容和密度，$K_h$ 是热导率，下标 $f$ 指水的性质。饱和沉积物的体积性质可近似为固体颗粒与孔隙水的线性混合物，例如 $K_h = phi K_f + (1 - phi) K_s$ 等，其中下标 $s$ 表示固体颗粒。此时地下水流动与运移之间是“双向”耦合，即温度影响流动（2.13, 2.14），而流动又影响地下水温度。求解方程（2.28）需要同时求解地下水流动方程（2.13）。求解这类耦合非线性方程通常需要数值方法。

平流与传导热输运的相对重要性可通过以下程序评估。由于跨越温差为 $Delta T$ 的区域的传导输运量级为 $K_h Delta T \/ L^2$，平流输运量级为 $rho_f c_f q Delta T \/ L$，其中 $L$ 是所研究区域的线尺度，因此平流与传导输运的相对重要性由比值给出：

#eqn[(2.29)][$ "Pe" = frac(rho_f c_f q Delta T \/ L, K_h Delta T \/ L^2) = frac(rho_f c_f q L, K_h) $]

该比值称为佩克莱数（Peclet number）。若 Pe 大于 1，则平流热输运比传导热输运更重要，反之亦然。

与多孔流动中热量输运有关的其他一些无量纲数还包括努塞尔数 Nu，它是总热量输运与传导输运之比：

#eqn[(2.30)][$ "Nu" = frac(c_f rho_f q T + (K_h Delta T) \/ L, (K_h Delta T) \/ L) $]

以及瑞利数 Ra，它表示孔隙流体趋于自由对流的倾向，即纯粹由密度差异驱动的流动：

#eqn[(2.31)][$ "Ra" = frac([(k alpha_f rho_f g Delta T) \/ mu] rho_f c_f L, K_h) $]

其中 $alpha_f$ 是孔隙流体的热膨胀系数。当 Ra 超过取决于边界条件的临界值时，流体将开始对流。

#heading(level: 2)[溶质运移]

地下水中溶质的浓度既可以用质量分数表示，也可以用单位体积质量表示。这里我们采用后者，即单位体积质量作为定义。设 $C_c$ [kg/m³] 为流体中某一化学成分的浓度。若 $C_c$ 存在梯度，就会发生扩散，其通量 $bold(q)_d$ [kg/(m²·s)] 由菲克定律给出：

#eqn[(2.32)][$ bold(q)_d = -D_w nabla C_c $]

其中 $D_w$ [m²/s] 是水中分子扩散系数。

在各向同性多孔介质中，化学成分的扩散除受有限孔隙空间的限制外，还受到曲折路径的阻碍；多孔介质的扩散系数 $D_m$ 与 $D_w$ 的关系可写为

#eqn[(2.33)][$ D_m = (phi_e \/ tau) D_w $]

其中 $phi_e$ 是有效孔隙度（即化学成分可随流动迁移的孔隙空间），$tau$ 是曲折度（即溶质分子通过多孔介质从一点到另一点的实际路径长度与两点间直线距离之比）。地质介质扩散系数的典型值范围为 $10^(-13)$ 至 $10^(-11)$ m²/s。这里菲克扩散定律修正为

#eqn[(2.34)][$ bold(q)_d = -D_m nabla C_c $]

溶质运移的连续性方程为

#eqn[(2.35)][$ (partial (phi_e C_c))/(partial t) = -nabla dot bold(q)_d $]

联立式（2.34）与（2.35），并假设 $phi_e$ 为常数，我们有

#eqn[(2.36)][$ phi_e (partial C_c)/(partial t) = D_m nabla^2 C_c $]

多孔流动是溶质运移的另一种重要机制，通过该机制输运的溶质量与地下水流速成正比。将扩散溶质运移（菲克定律）与平流溶质运移结合起来，我们得到多孔介质中地下水流动条件下溶质运移的控制方程

#eqn[(2.37)][$ (partial C_c)/(partial t) = nabla dot (bold(D) dot nabla C_c) - bold(v) dot nabla C_c + Q_c $]

其中 $bold(D) = D_m \/ phi_e$，$bold(v) = bold(q) \/ phi_e$，$Q_c$ 是单位体积中因化学反应而产生（正）或去除（负）溶质质量的速率。

多孔介质中的微观非均质性和跨孔隙的流速变化会引起机械弥散，即使多孔介质在宏观上是各向同性的，也会导致弥散各向异性。机械弥散与沿地下水流向及垂直于流向的分子扩散的联合效应，可用纵向与横向弥散度 $alpha_L$ 和 $alpha_T$ 表示：

#eqn[(2.38a)][$ D_L = alpha_L abs(bold(v)) + D $]
#eqn[(2.38b)][$ D_T = alpha_T abs(bold(v)) + D $]

其中 $D_L$ 和 $D_T$ 分别是纵向与横向水动力弥散系数。

平流与扩散溶质运移的相对重要性可通过与上一节热量输运类似的程序评估。由于扩散输运的量级为 $D C \/ L^2$，平流输运的量级为 $v C \/ L$，平流与扩散输运的相对重要性由比值给出：

#eqn[(2.39)][$ "Pe" = frac(v C \/ L, D C \/ L^2) = frac(v L, D) $]

这就是溶质运移的佩克莱数。若 Pe 大于 1，则平流溶质运移比扩散溶质运移更重要，反之亦然。

#heading(level: 2, numbering: none)[参考文献]

#block(above: 0.6em, below: 0.6em, {
  set par(first-line-indent: 0pt, leading: 0.74em, spacing: 0.5em, justify: true)
  set text(size: 9.1pt)
  let refs = (
    [Barry DA, Barry SJ, Parlange JY (1996) Capillarity correction to periodic solutions of shallow flow approximation. Coast Estuar Stud 50:495–510],
    [Bear J (1972) Dynamics of fluids in porous media. Dover],
    [Breen S, Zhang Z, Wang CY (2020) Shaking water out of sands: an experimental study. Water Resour Res 55:e2020WR028153. https://doi.org/10.1029/2020WR028153],
    [de Marsily G (1986) Quantitative hydrogeology. Academic Press, New York],
    [Fetter CW (2000) Applied hydrogeology, 4th edn. Prentice Hall, Upper Saddle River],
    [Freeze RA, Cheery JA (1979) Groundwater. Prentice-Hall, Englewood Cliffs],
    [Gillham RW (1984) The capillary fringe and its effect on water-table response. J Hydrol 67:307–324],
    [Ingebritsen SE, Sanford WE, Neuzil CE (2006) Groundwater in geologic processes, 2nd edn. Cambridge Univ Press, New York],
    [Martínez-Garzón P, Kwiatek G, Bonhoff M et al (2017) Volumetric components in the earthquake source related to fluid injection and stress state. Geophys Res Lett 44:800–809],
    [Mohr CH, Manga M, Wang C, Kirchner JW, Bronstert A (2015) Shaking water out of soil. Geology 43:207–210],
    [Pollyea RM, Chapman MC, Jayne RS, Wu H (2019) High density oilfield wastewater disposal causes deeper, stronger, and more persistent earthquakes. Nat Commun 10:3077. https://doi.org/10.1038/s41467-019-11029-8],
    [Richards LA (1931) Capillary conduction of liquids through porous mediums. Physics 1(5):318–333. https://doi.org/10.1063/1.1745010],
    [Wang CY, Zhu AY, Liao X et al (2019) Capillary effects on groundwater response to Earth tides. Water Resour Res 55. https://doi.org/10.1029/2019WR025166],
  )
  grid(
    columns: (2.1em, 1fr), column-gutter: 0.45em, row-gutter: 0.5em,
    ..refs.enumerate().map(pair => {
      let (i, r) = pair
      (align(left + top, [#("[" + str(i + 1) + "]")]), align(left + top, r))
    }).flatten(),
  )
})
