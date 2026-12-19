// 11 Volume Scattering
#import "../cetz_figs.typ": *
= 第 11 章 体积散射

到目前为止，我们一直假设场景由真空中的表面集合构成，这意味着辐射亮度在表面之间的光线上保持不变。然而，在许多现实场景中，这一假设并不准确：雾和烟会衰减并散射光，而大气中颗粒的散射使天空呈蓝色、日落呈红色。本章介绍光穿过#emph[参与介质]时如何受到影响的数学原理；参与介质是在三维空间某个区域内分布着大量极小颗粒的介质。计算机图形学中的这些体积散射模型基于这样一个假设：颗粒数量如此之多，以至于散射最好建模为一个概率过程，而不是直接计算光与每个颗粒的相互作用。模拟参与介质的影响，可以渲染出带有大气雾霾、穿过云层的光束、穿过浑浊水体的光以及次表面散射的图像；其中，次表面散射是指光从固体对象表面进入后，在另一个位置离开。

本章首先介绍影响沿光线穿过参与介质的辐射亮度的基本物理过程，包括相函数，它刻画了空间某一点处被散射的光的分布。（它是 BSDF 在体积中的对应物。）随后介绍透射率，它描述了光在参与介质中的衰减。计算透射率的无偏估计可能很棘手，因此接下来讨论零散射；这是一种数学形式体系，可使透射率所对应的那类散射积分更容易采样。接着定义 #raw("Medium") 接口；它用于表示空间某一区域内参与介质的属性。#raw("Medium") 的实现提供其作用范围内各点处的散射属性信息。本章不涉及体积介质中光照计算和多重散射效应的相关技术；相关的蒙特卡洛积分算法，以及处理体积效应的 #raw("Integrator")s 实现，将是第 14 章的主题。

== 11.1 体积散射过程

在含有参与介质的环境中，影响辐射亮度分布的主要物理过程有三种：

- #emph[吸收]：光转化为热等其他形式的能量而导致辐射亮度减少。

- #emph[发射]：发光颗粒向环境中增加辐射亮度。

- #emph[散射]：沿某一方向传播的辐射亮度因与颗粒碰撞而被散射到其他方向。



所有这些属性的特征都可能是#emph[均匀]的，也可能是#emph[非均匀]的。均匀属性在空间的某个区域内保持恒定，而非均匀属性则随空间变化。图 11.1 展示了一个简单的体积散射示例：聚光灯穿过均匀参与介质，照亮介质中的颗粒，并投下体积阴影。

#figure(
  [
#image("/figures/Volume_Scattering__spotfog-dragon.jpg", width: 455.0pt)
  ],
  caption: [图 11.1：聚光灯穿过雾照亮的龙。介质中的颗粒将光散射回相机，使得即使在像素中没有可见表面反射聚光灯照明的情况下，也能看到聚光灯的光照。龙阻挡了光线，在图像右侧投下体积阴影。#emph[（龙模型由斯坦福计算机图形学实验室提供。）]],
  numbering: none,
  gap: 8pt,
)

所有这些过程在不同光波长下可能表现出不同的行为。波长相关的发射可以采用与表面发射体相同的方式处理，而波长相关的吸收和散射则需要在蒙特卡洛估计量中进行特殊处理。本章将略过这些细节，把相关讨论推迟到 14.2.2 节。

从物理上讲，这些过程都是离散发生的：某个光子要么被某个粒子吸收，要么不被吸收。然而，我们将把所有这些过程建模为连续过程，遵循与 #raw("pbrt")（4.1 节）中使用辐射度学来建模光时相同的假设。不过，当我们应用蒙特卡洛方法求解描述这一过程的积分时，最终会考虑这些过程在场景中特定点上的作用，我们将其称为#emph[散射事件]。注意，“散射事件”这一说法略有不当，因为除了散射之外，吸收也是一种可能。

本章所有模型都基于这样一个假设：粒子的位置互不相关——也就是说，尽管其密度可能在空间上变化，但除此之外它们的位置是相互独立的。（用 8.1.6 节中引入的噪声颜色术语来说，该假设即粒子位置服从白噪声分布。）这一假设对许多类型的物理介质并不成立；例如，两个粒子不可能同时位于空间中的同一点，因此真正的白噪声分布是不可能实现的。关于放宽这一假设的近期工作，请参见本章末尾的“延伸阅读”一节。

=== 11.1.1 吸收

考虑火焰产生的浓黑烟雾：烟雾遮蔽了其后的物体，因为它的粒子吸收了从物体传播到观察者的光。烟雾越浓，被吸收的光就越多。图 11.2 通过一个真实的云模型展示了这一效果。

#figure(
  [

  ],
  caption: [图 11.2：如果参与介质主要吸收穿过它的光，它就会呈现出暗色的外观，如图所示。（a）相对稠密的介质会产生更明显的边界以及更暗的结果。（b）较稀疏的介质则呈现更柔和的外观，因为有更多的光穿过了介质。#emph[（云模型由 Walt Disney Animation Studios 提供。）]],
  numbering: none,
  gap: 8pt,
)

吸收由介质的#emph[吸收系数] $sigma_(upright(a))$ 描述，它是光在介质中每传播单位距离被吸收的概率密度。（注意，介质吸收与 9.3.6 节中介绍的用于指定导体折射率的吸收系数是不同的概念。）它通常是一个随光谱变化的量，不过本章将忽略这一细节的影响，并在 14.2.2 节中再作讨论。它的单位是距离的倒数（$upright(m)^(-1)$），这意味着 $sigma_(upright(a))$ 可以取任意非负值；例如，它并不要求介于 0 和 1 之间。一般而言，吸收系数可能随位置 $upright(p)$ 和方向 $omega$ 而变化，不过 #raw("pbrt") 中的体积散射代码将其建模为纯粹的位置函数。因此，为了简化记号，我们在使用 $sigma_(upright(a))$ 及其他相关散射属性时有时会省略 $omega$，但在需要时重新引入也很容易。

图 11.3 展示了沿一段极短光线发生的吸收效果。有一定量的辐射亮度 $L_(upright(i)) (upright(p) , - omega)$ 到达点 $upright(p)$，我们希望求出在微元体积内经过吸收后的出射辐射亮度 $L_(upright(o)) (upright(p) , omega)$。沿微元光线长度 $upright(d) t$ 的辐射亮度变化由如下微分方程描述#footnote[Li 函数的位置实际上应为 p + dt ω，不过此处及后文我们会稍微滥用记号，统一使用 p。]

#align(center)[$ L_(upright(o)) (upright(p) , omega) - L_(upright(i)) (upright(p) , - omega) = upright(d) L_(upright(o)) (upright(p) , omega) = - sigma_(upright(a)) (upright(p) , omega) L_(upright(i)) (upright(p) , - omega) upright(d) t , $]

该式表明，沿光束的辐射亮度微分衰减是其初始辐射亮度的线性函数。（这是辐射度学中线性假设的又一实例：被吸收的光的比例不随光线的辐射亮度而变化，而始终是一个固定比例。）

#figure(
  [
#image("/figures/Volume_Scattering__pha11f03.png", width: 455.0pt)
  ],
  caption: [图 11.3：吸收会减少穿过参与介质的光线所携带的辐射亮度。考虑一条从方向 $- omega$ 携带入射辐射亮度到达点 $upright(p)$ 的光线。如果该光线穿过一个充满吸收性粒子的微元圆柱体，这些粒子的吸收所导致的辐射亮度变化为 $upright(d) L_(upright(o)) (upright(p) , omega) = - sigma_(upright(a)) (upright(p) , omega) L_(upright(i)) (upright(p) , - omega) upright(d) t$。],
  numbering: none,
  gap: 8pt,
)

对该微分方程求解，可以得到描述一条光线被吸收的光总比例的积分方程。假设光线从点 $upright(p)$ 出发，沿方向 $omega$ 在介质中传播距离 $d$，则原始辐射亮度中存留的部分为

#align(center)[$ upright(e)^(- integral_(0)^(d) sigma_(upright(a)) (upright(p) + t omega , omega) upright(d) t) . $]

=== 11.1.2 发射

吸收会减少光线穿过介质时的辐射亮度，而发射则通过将能量转化为可见光的化学、热或核过程使其增加。图 11.4 展示了一个微元体积中的发射，其中我们用在点 $upright(p)$ 处沿方向 $omega$ 每单位距离加到光线上的发射辐射亮度记为 $sigma_(upright(a)) (upright(p) , omega) L_(upright(e)) (upright(p) , omega)$。图 11.5 通过一次爆炸物理模拟的数据集展示了发射的效果。

#figure(
  [
#image("/figures/Volume_Scattering__pha11f04.png", width: 455.0pt)
  ],
  caption: [图 11.4：体积发射函数 $L_(upright(e)) (upright(p) , omega)$ 给出了光线穿过一个由发射性粒子构成的微元体积时辐射亮度的变化。每单位微分距离上由发射引起的辐射亮度变化由方程 (11.1) 给出。],
  numbering: none,
  gap: 8pt,
)

#figure(
  [

  ],
  caption: [图 11.5：以体积发射为主导效果的参与介质。#emph[（场景由 Jim Price 提供。）]],
  numbering: none,
  gap: 8pt,
)

给出由发射引起的辐射亮度变化的微分方程为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ upright(d) L_(upright(o)) (upright(p) , omega) = sigma_(upright(a)) (upright(p) , omega) L_(upright(e)) (upright(p) , omega) upright(d) t . $, text(size: 8.5pt)[( 11.1 )])

等式右侧出现 $sigma_(upright(a))$ 源于物体吸收光的效率与其发射光的效率之间的联系，如 4.4.1 节所介绍。当该微分方程转换为积分方程时，这一因子也保证了相应项具有辐射亮度的单位。

注意，该方程隐含了发射光 $L_(upright(e))$ 不依赖于入射光 $L_(upright(i))$ 的假设。在 #raw("pbrt") 所基于的线性光学假设下，这一点总是成立的。

=== 11.1.3 外散射与衰减

参与介质中的第三种基本光相互作用是散射。当光线穿过介质时，它可能与粒子发生碰撞并被散射到不同方向。这对光束携带的总辐射亮度有两个影响。它减少了从光束微元区域出射的辐射亮度，因为其中一部分被偏转到其他方向。这一效应称为#emph[外散射]（图 11.6），是本节的主题。然而，来自其他光线的辐射亮度也可能被散射到当前光线的路径上；这一#emph[内散射]过程是下一节的主题。我们有时会说这两种散射形式是#emph[真实散射]，以区别于将在 11.2.1 节中介绍的空散射。

#figure(
  [
#image("/figures/Volume_Scattering__pha11f06.png", width: 455.0pt)
  ],
  caption: [图 11.6：与吸收一样，出散射也会降低沿光线的辐射亮度。光线击中粒子后可能被散射到其他方向，从而使沿原方向离开该区域的辐射亮度减少。],
  numbering: none,
  gap: 8pt,
)

单位距离内发生出散射事件的概率由#emph[散射系数] $sigma_(upright(s))$ 给出。与吸收类似，由出散射导致的沿微分长度 $upright(d) t$ 的辐射亮度减少量为

#align(center)[$ upright(d) L_(upright(o)) (upright(p) , omega) = - sigma_(upright(s)) (upright(p) , omega) L_(upright(i)) (upright(p) , - omega) upright(d) t . $]

吸收和出散射造成的辐射亮度总减少量由二者之和 $sigma_(upright(a)) + sigma_(upright(s))$ 给出。吸收与出散射的这种联合作用称为#emph[衰减]或#emph[消光]。这两个系数之和记作衰减系数 $sigma_(upright(t))$：

#align(center)[$ sigma_(upright(t)) (upright(p) , omega) = sigma_(upright(a)) (upright(p) , omega) + sigma_(upright(s)) (upright(p) , omega) . $]

接下来有两个与衰减系数相关的量会很有用。第一个是#emph[单次散射反照率]，其定义为

#align(center)[$ rho (upright(p) , omega) = frac(sigma_(upright(s)) (upright(p) , omega), sigma_(upright(t)) (upright(p) , omega)) . $]

在辐射度量学的假设下，单次散射反照率始终介于 0 和 1 之间。它描述了一次散射事件中发生散射（而非吸收）的概率。第二个是#emph[平均自由程] $1 / sigma_(upright(t)) (upright(p) , omega)$，它给出了光线在衰减系数为 $sigma_(upright(t)) (upright(p) , omega)$ 的介质中与粒子发生相互作用之前所传播的平均距离。

=== 11.1.4 入散射

出散射会因光被散射到不同方向而降低沿光线的辐射亮度，而#emph[入散射]则描述由其他方向散射而来的光所增加的辐射亮度（图 11.7）。图 11.8 展示了云模型中入散射的效果。该模型中没有吸收，对应的单次散射反照率为 1。因此，光在云内部发生多次散射，使其外观大不相同。

#figure(
  [
#image("/figures/Volume_Scattering__pha11f07.png", width: 455.0pt)
  ],
  caption: [图 11.7：入散射描述了来自其他方向的光发生散射后，沿光线增加的辐射亮度。来自微分体积外部的辐射亮度被散射到光线方向，并叠加到入射辐射亮度上。],
  numbering: none,
  gap: 8pt,
)

#figure(
  [

  ],
  caption: [图 11.8：云模型中的入散射。在这些场景中不存在吸收，只有散射，因此得到的结果与图 11.2 中的云有很大不同。(a) 相对稠密的云。(b) 较稀薄的云。#emph[（云模型由 Walt Disney Animation Studios 提供。）]],
  numbering: none,
  gap: 8pt,
)

假设粒子间距至少是其半径的数倍，那么在描述某一位置的散射时便可以忽略粒子间的相互作用。在这一假设下，#emph[相函数] $p (omega , omega')$ 描述某一点处散射辐射的角分布；它是 BSDF 在体积中的对应形式。不过，这种 BSDF 类比并不完全准确。例如，相函数具有归一化约束：对于所有 $omega$，条件

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ integral_(cal(S)^(2)) p (omega , omega') upright(d) omega' = 1 $, text(size: 8.5pt)[( 11.2 )])

必须成立。#footnote[这种差异纯粹源于约定；同样也可以像 BSDF 那样，将反照率纳入相函数的定义。] 这一约束意味着，相函数就是沿特定方向散射的概率分布。

单位距离内增加的总辐射亮度由#emph[源函数] $L_(upright(s))$ 给出：

#align(center)[$ upright(d) L_(upright(o)) (upright(p) , omega) = sigma_(upright(t)) (upright(p) , omega) L_(upright(s)) (upright(p) , omega) upright(d) t . $]

它同时考虑了体积发射和入散射：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ L_(upright(s)) (upright(p) , omega) = frac(sigma_(upright(a)) (upright(p) , omega), sigma_(upright(t)) (upright(p) , omega)) L_(upright(e)) (upright(p) , omega) + frac(sigma_(upright(s)) (upright(p) , omega), sigma_(upright(t)) (upright(p) , omega)) integral_(cal(S)^(2)) p (upright(p) , omega_(upright(i)) , omega) L_(upright(i)) (upright(p) , omega_(upright(i))) upright(d) omega_(upright(i)) . $, text(size: 8.5pt)[( 11.3 )])

源函数中的入散射部分是反照率与某一点处增加的辐射亮度之积，后者由入射辐射亮度与相函数乘积的球面积分给出。注意，源函数与散射方程，即式 (4.14)，非常相似；主要区别在于这里没有余弦项，因为相函数作用于辐射亮度，而不是微分辐照度。

== 11.2 透射率

第 11.1 节中的散射过程都是根据它们在空间各点处的局部效应来描述的。然而，在渲染中，我们通常关注的是它们对沿光线辐射亮度的总体影响，这通常需要将微分方程转换为可用蒙特卡洛方法求解的积分方程。消光导致的光线上两点之间的辐射亮度减少量是一个经常用到的量；例如，在包含参与介质的场景中，为了计算光源发出并入射到表面某一点的衰减后辐射亮度，就需要估计这个值。

给定衰减系数 $sigma_(upright(t))$，描述消光的微分方程

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ frac(upright(d) L_(upright(o)) (upright(p) , omega), upright(d) t) = - sigma_(upright(t)) (upright(p) , omega) L_(upright(i)) (upright(p) , - omega) , $, text(size: 8.5pt)[( 11.4 )])

可以通过求解得到#emph[光束透射率] $T_(upright(r))$，它给出了两点之间能够透射的辐射亮度比例：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ T_(upright(r)) (upright(p) → upright(p)') = upright(e)^(- integral_(0)^(d) sigma_(upright(t)) (upright(p) + t omega , omega) upright(d) t) , $, text(size: 8.5pt)[( 11.5 )])

其中，$d = ‖ upright(p) - upright(p)' ‖$ 是 $upright(p)$ 与 $upright(p)'$ 之间的距离，$omega$ 是二者之间的归一化方向向量。注意，透射率始终介于 0 和 1 之间。因此，如果表面上一点 $upright(p)$ 沿给定方向 $omega$ 的出射辐射亮度为 $L_(upright(o)) (upright(p) , omega)$，那么在考虑消光后，另一点 $upright(p)'$ 处沿方向 $- omega$ 的入射辐射亮度为

#align(center)[$ T_(r) (upright(p) → upright(p)') L_(upright(o)) (upright(p) , omega) . $]

图 11.9 说明了这一概念。

#figure(
  [
#image("/figures/Volume_Scattering__pha11f09.png", width: 455.0pt)
  ],
  caption: [图 11.9：光束透射率 $T_(r) (upright(p) → upright(p)')$ 给出了光从一点透射到另一点的比例，其中考虑了吸收和出散射，但忽略了发射和入散射。给定一点 $upright(p)$ 沿方向 $omega$ 的出射辐射亮度（例如表面反射的辐射亮度），沿该光线在另一点 $upright(p)'$ 处可见的辐射亮度为 $T_(r) (upright(p) → upright(p)') L_(upright(o)) (upright(p) , omega)$。],
  numbering: none,
  gap: 8pt,
)

透射率不仅可用于模拟参与介质内部的光衰减，考虑阴影光线上的透射率还可以准确模拟介质对表面阴影的影响；见图 11.10。

#figure(
  [
#image("/figures/Volume_Scattering__bunny-cloud-ground-shadow.jpg", width: 455.0pt)
  ],
  caption: [图 11.10：投射阴影的体积兔子。这只完全由参与介质建模的兔子会在地平面上投下阴影，因为它会在太阳光（太阳位于左侧）到达地面的途中对其进行衰减。#emph[（兔子模型由 Stanford Computer Graphics Laboratory 提供；体积化增强由 OpenVDB 示例模型库提供。）]],
  numbering: none,
  gap: 8pt,
)

光束透射率有两个有用的性质：从一点到其自身的透射率为 1，$T_(r) (upright(p) → upright(p)) = 1$；在真空中，$sigma_(upright(t)) = 0$，因此对所有 $upright(p)'$ 都有 $T_(r) (upright(p) → upright(p)') = 1$。此外，如果衰减系数满足方向对称性 $sigma_(upright(t)) (omega) = sigma_(upright(t)) (- omega)$，或者不随方向变化 $omega$ 而只随位置变化，那么两点之间的透射率在两个方向上相同：

#align(center)[$ T_(r) (upright(p) → upright(p)') = T_(r) (upright(p)' → upright(p)) . $]

这一性质直接由式 (11.5) 得出。

#figure(
  [
#image("/figures/Volume_Scattering__pha11f11.png", width: 455.0pt)
  ],
  caption: [图 11.11：光束透射率还有一个有用的性质，即它具有乘法性：对于这里所示光线上的点 $upright(p)$ 和 $upright(p)''$，它们之间的透射率等于从 $upright(p)$ 到 $upright(p)'$ 的透射率乘以从 $upright(p)'$ 到 $upright(p)''$ 的透射率，其中 $upright(p)'$ 是 $upright(p)$ 与 $upright(p)''$ 之间的任意点。],
  numbering: none,
  gap: 8pt,
)

另一个在所有介质中都成立的重要性质是，透射率沿光线上的各点具有乘法性：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ T_(r) (upright(p) → upright(p)'') = T_(r) (upright(p) → upright(p)') T_(r) (upright(p)' → upright(p)'') , $, text(size: 8.5pt)[( 11.6 )])

对于介于 $upright(p)$ 和 $upright(p)''$ 之间的所有点 $upright(p)'$（图 11.11）都成立。这一性质对体积散射的实现非常有用，因为它使得沿光线在多个点处增量式地计算透射率成为可能：从原点到某点 $T_(r) (upright(o) → upright(p))$ 的透射率可以通过将到前一点 $T_(r) (upright(o) → upright(p)')$ 的透射率与前一点到当前点 $T_(r) (upright(p)' → upright(p))$ 之间区段的透射率相乘来计算。

式（11.5）中 $T_(r)$ 定义里的负指数称为这两点之间的#emph[光学厚度]（optical thickness），用符号 $tau$ 表示：

#align(center)[$ tau (upright(p) → upright(p)') = integral_(0)^(d) sigma_(upright(t)) (upright(p) + t omega , omega) upright(d) t . $]

在均匀介质中，$sigma_(upright(t))$ 是常数，因此定义 $tau$ 的积分可以直接求出，从而得到 #emph[Beer 定律]（Beer’s law）：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ T_(r) (upright(p) → upright(p)') = upright(e)^(- sigma_(upright(t)) d) . $, text(size: 8.5pt)[( 11.7 )])

看起来似乎可以直接应用蒙特卡洛方法来计算非均匀介质中的光束透射率。式（11.5）由一个沿光线参数化 $t$ 位置的一维积分再取指数构成；给定一种按照某个分布 $p$ 沿光线采样距离的方法 $t'$，就可以计算如下估计量：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ upright(e)^(- integral_(0)^(d) sigma_(upright(t)) (upright(p) + t omega , omega) upright(d) t) ≈ upright(e)^(- [frac(sigma_(upright(t)) (upright(p) + t' omega , omega), p (t'))]) . $, text(size: 8.5pt)[( 11.8 )])

然而，即使方括号中的估计量是沿光线光学厚度的一个无偏估计量，透射率的估计也#emph[不是]无偏的，而且实际上会低估其真实值：$E [upright(e)^(-X)] ≠ upright(e)^(- E [X])$。（这一现象可以由 #emph[Jensen 不等式]以及 $upright(e)^(-x)$ 是凸函数这一事实来解释。）

式（11.8）形式的估计量所引入的误差会随着光束透射率估计误差的减小而减小。对于许多应用而言，这种误差是可以接受的——在图形学中，以某种方式（例如通过黎曼和）估计 $tau$ 再据此计算透射率仍然是普遍的做法。然而，我们可以为透射率推导出另一个允许无偏估计的方程；#raw("pbrt") 中采用的就是这种方法。

首先，我们来考虑沿光线上两点 $upright(p)$ 和 $upright(p)'$ 之间辐亮度的变化。对式（11.4）积分，并且为了记号简洁而省略 $sigma_(upright(t))$ 对方向的依赖性，可以得到

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ integral_(0)^(d) frac(upright(d) L (upright(p) + t omega), upright(d) t) upright(d) t = L (upright(p)') - L (upright(p)) = integral_(0)^(d) - sigma_(upright(t)) (upright(p) + t omega) L (upright(p) + t omega) upright(d) t , $, text(size: 8.5pt)[( 11.9 )])

其中，与前面一样，$d$ 是 $upright(p)$ 与 $upright(p)'$ 之间的距离，$omega$ 是从 $upright(p)$ 指向 $upright(p)'$ 的归一化向量。

透射率是原始辐亮度所占的比例，因此有 $T_(upright(r)) (upright(p) → upright(p)') = L (upright(p)') / L (upright(p))$。于是，如果将式（11.9）除以 $L (upright(p))$ 并整理各项，可以发现

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ T_(upright(r)) (upright(p) → upright(p)') = 1 - integral_(0)^(d) sigma_(upright(t)) (upright(p) + t omega) T_(upright(r)) (upright(p) + t omega → upright(p)') upright(d) t . $, text(size: 8.5pt)[( 11.10 )])

我们得到了透射率以一个被积函数中包含透射率的积分来递归定义的形式；尽管这看起来似乎使问题变得更复杂了，但这个定义使得可以对积分应用蒙特卡洛方法并计算透射率的无偏估计。然而，很难对这个被积函数进行良好采样；在实践中，对它的估计会有很高的方差。因此，下一节将介绍它的另一种表述形式，这种形式易于采样，并使多种高效求解技术成为可能。

=== 11.2.1 空散射

使推导一个更易采样的透射率积分成为可能的关键思想是一种被称为#emph[空散射]（null scattering）的方法。空散射是一种数学形式体系，可以解释为引入一种额外的散射类型，它不对应任何物理散射过程，而是被指定为对光的分布没有任何影响。通过这种方式，空散射使得可以把非均匀介质当作均匀介质来处理，从而使采样算法更容易应用于非均匀介质。（在第 14 章中，我们将看到它不仅是透射率估计，也是更广泛的体积光传输算法的关键基础。）

#figure(
  [
#image("/figures/Volume_Scattering__pha11f12.png", width: 455.0pt)
  ],
  caption: [图 11.12：如果空散射系数按照式（11.11）使用主导函数（majorant）$sigma_(upright("maj"))$ 来定义，那么它可以解释为：（a）取一个非均匀介质（深色圆圈），然后（b）用虚构的粒子（浅色圆圈）将其填充，直到达到均匀密度。],
  numbering: none,
  gap: 8pt,
)

我们首先定义#emph[空散射系数]（null-scattering coefficient）$sigma_(upright(n))$。与其他散射系数类似，它给出了在介质中每单位传播距离发生一次空散射事件的概率。这里，我们通过一个在介质中所有点处都大于或等于 $sigma_(upright(a)) + sigma_(upright(s))$ 的常数 #emph[majorant] $sigma_(upright("maj"))$ 来定义 $sigma_(upright(n)) (upright(p))$：#footnote[细心的读者会注意到，在后面一些基于空散射的蒙特卡洛估计量中，并没有数学上的要求 σn 必须为正，因此所谓的 majorant 并不一定大于或等于 σa+σs。事实证明，包含负 σn 值的蒙特卡洛估计量往往具有很高的方差，所以在实践中使用的是真正的 majorant。]

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ sigma_(upright(n)) (upright(p) , omega) = sigma_(upright("maj")) - sigma_(upright(t)) (upright(p) , omega) . $, text(size: 8.5pt)[( 11.11 )])

这样，总散射系数 $sigma_(upright(a)) + sigma_(upright(s)) + sigma_(upright(n)) = sigma_(upright("maj"))$ 在整个介质中是均匀的。（这一思想如图 11.12 所示。）

有了 $sigma_(upright(n))$ 的这个定义，我们就可以用 majorant 和空散射系数来重写式（11.4）：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ frac(upright(d) L_(upright(o)) (upright(p) , omega), upright(d) t) = - (sigma_(upright("maj")) - sigma_(upright(n)) (upright(p) , omega)) L_(upright(i)) (upright(p) , - omega) . $, text(size: 8.5pt)[( 11.12 )])

这里我们不再给出完整的推导过程，但与式（11.10）一样，这个方程可以沿光线区段积分，再除以初始辐亮度 $L (upright(p))$，从而得到透射率的方程。结果是：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ T_(upright(r)) (upright(p) → upright(p)') = upright(e)^(- sigma_(upright("maj")) d) + integral_(0)^(d) upright(e)^(- sigma_(upright("maj")) t) sigma_(upright(n)) (upright(p) + t omega) T_(upright(r)) (upright(p) + t omega → upright(p)') upright(d) t . $, text(size: 8.5pt)[( 11.13 )])

注意，在透射率的这个表达式下，对于均匀介质有 $sigma_(upright(n)) = 0$，此时积分消失。第一项就对应于 Beer 定律。对于非均匀介质，第一项可以看作是对真实透射率的一个低估，而积分则对其余部分进行了补偿。

为了计算式（11.13）的蒙特卡洛估计，我们希望从某个与被积函数成正比的分布中采样距离 $t'$，然后应用常规的蒙特卡洛估计量。一个方便的采样分布是附录 A.4.2 节中推导的指数分布的概率密度函数（PDF）。在这种情况下，与 $upright(e)^(- sigma_(upright("maj")) t)$ 相关联的 PDF 为

#align(center)[$ p_(upright("maj")) (t) = sigma_(upright("maj")) upright(e)^(- sigma_(upright("maj")) t) $]

相应的采样方法可以通过 #raw("SampleExponential()") 函数获得。

由于 $p_(upright("maj"))$ 在范围 $[0 , ∞)$ 上非零，采样算法有时会生成样本 $t' > d$，这看起来似乎并不理想。然而，尽管我们可以为限制在 $[0 , d]$ 上的指数函数定义一个 PDF，但从 $p_(upright("maj"))$ 采样却提供了一种简单的方式来终止透射率的递归求值。要理解原因，可以考虑将式（11.13）的第二项改写为覆盖范围 $[0 , ∞)$ 的两个积分之和：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ integral_(0)^(d) upright(e)^(- sigma_(upright("maj")) t) sigma_(upright(n)) (upright(p) + t omega) T_(upright(r)) (upright(p) + t omega → upright(p)') upright(d) t + integral_(d)^(∞) 0 upright(d) t . $, text(size: 8.5pt)[( 11.14 )])

如果对这个和式应用蒙特卡洛估计量，可以看到 $t'$ 相对于 $d$ 的值决定了计算哪个被积函数，因此采样 $t' > d$ 可以方便地解释为终止式（11.13）递归估计的条件。

在决定从 $p_(upright("maj"))$ 采样之后，估计式（11.13）值的最直接方法也许就是按这种方式采样 $t'$，然后直接应用蒙特卡洛估计量，这样便得到

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ T_(upright(r)) (upright(p) → upright(p)') ≈ upright(e)^(- sigma_(upright("maj")) d) + cases(frac(sigma_(upright(n)) (upright(p) + t' omega), sigma_(upright("maj"))) T_(upright(r)) (upright(p) + t' omega → upright(p)') & t' < d, 0 & "否则" .) $, text(size: 8.5pt)[( 11.15 )])

该估计量称为#emph[下一飞行估计量]。它的优点是在均匀介质中方差为零，不过有趣的是，对于非均匀介质，它往往不如其他估计量高效。

其他估计量会在式 (11.13) 的两项之间随机选择，并且只计算其中一项。如果将 $p_(upright(e))$ 定义为计算第一项的离散概率，则透射率可估计为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ mat(delim: #none, align: #left, T_(upright(r)) (upright(p) → upright(p)') ≈ cases(frac(upright(e)^(- sigma_(upright("maj")) d), p_(upright(e))) & "以概率" p_(upright(e)), frac(1, 1 - p_(upright(e))) integral_(0)^(d) upright(e)^(- sigma_(upright("maj")) t) sigma_(upright(n)) (upright(p) + t omega) T_(upright(r)) (upright(p) + t omega → upright(p)') upright(d) t & "否则" .), ; , ) $, text(size: 8.5pt)[( 11.16 )])

#emph[比率追踪]估计量就是设定 $p_(upright(e)) = upright(e)^(- sigma_(upright("maj")) d)$ 后得到的结果。此时，式 (11.16) 的第一种情况得到的值为 1。利用 $t' > d$ 等于 $upright(e)^(- sigma_(upright("maj")) d)$ 的概率这一事实，我们还可以将两种情况之间的选择与对 $t'$ 的采样结合起来。（这可以通过 $p_(upright("maj"))$ 的累积分布函数（CDF），即式 (A.17)，看出来。）化简后，得到的估计量为：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ T_(upright(r)) (upright(p) → upright(p)') ≈ cases(1 & t' > d, frac(sigma_(upright(n)) (upright(p) + t' omega), sigma_(upright("maj"))) T_(upright(r)) (upright(p) + t' omega → upright(p)') & "否则" .) $, text(size: 8.5pt)[( 11.17 )])

将递归计算展开后，比率追踪会得到如下形式的估计量

#align(center)[$ T_(upright(r)) (upright(p) → upright(p)') ≈ product_(i)^(n) frac(sigma_(upright(n)) (p + t_(i) omega), sigma_(upright("maj"))) , $]

其中，$t_(i)$ 是从 $p_(upright("maj"))$ 采样得到的一系列 $t$ 值，而后续的 $t_(i)$ 值则从上一个值开始采样，直到某个采样值越过终点为止。第 14 章中 #raw("pbrt") 的光传输例程正是采用比率追踪来计算透射率。

比率追踪的一个缺点是，即使透射率已经变得很小，它仍会继续对介质进行采样。可以使用俄罗斯轮盘赌来终止递归计算，从而避免这一问题。如果每个采样点处的俄罗斯轮盘赌终止概率设为 $sigma_(upright(n))$ 与 $sigma_(upright("maj"))$ 之比，那么缩放因子会相互抵消，估计量变为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ T_(upright(r)) (upright(p) → upright(p)') ≈ cases(1 & t' > d, T_(upright(r)) (upright(p) + t' omega → upright(p)') & t' ≤ d "且" "以概率" frac(sigma_(upright(n)) (upright(p) + t' omega), sigma_(upright("maj"))), 0 & "否则" .) $, text(size: 8.5pt)[( 11.18 )])

因此，对透射率的递归估计会一直进行，直到因俄罗斯轮盘赌而终止，或者采样点越过终点。这种方法称为#emph[轨迹长度透射率估计量]，也称为#emph[德尔塔追踪]。

德尔塔追踪的一种物理解释是：在每次散射事件中，它随机决定光线是与真实粒子还是与虚拟粒子发生相互作用。与虚拟粒子的相互作用（对应于零散射）会被忽略，算法从采样点重新开始继续执行。与真实粒子的相互作用会导致消光，此时返回 0。如果光线穿过介质而没有发生消光，则返回 1。

德尔塔追踪还可用于沿光线采样位置 $t$，其概率与 $sigma_(upright(t)) (t) T_(upright(r)) (t)$ 成正比。算法如下列伪代码所示，其中假定函数 #raw("u()") 生成一个介于 0 和 1 之间的均匀随机数，并且递归已被改写为循环：

```
optional<Point> DeltaTracking(Point p, Vector w, Float sigma_maj, Float d) {
    Float t = SampleExponential(u(), sigma_maj);
    while (t < d) {
       Float sigma_n = /* evaluate sigma_n at p + t * w */;
       if (u() < sigma_n / sigma_maj)
           t += SampleExponential(u(), sigma_maj);
       else
           return p + t * w;
    }
    return {}; /* no sample before d */
}
```

== 11.3 相函数

正如有多种用于描述表面散射的 BSDF 模型一样，人们也提出了许多相函数。这些相函数涵盖了从参数化模型（可用少量参数拟合测量数据）到解析模型的多种形式；后者通过推导已知形状和材质的粒子（例如球形水滴）所产生的散射辐射亮度分布而得到。

对于自然界中的大多数介质，相函数是两个方向 $omega_(upright(o))$ 和 $omega_(upright(i))$ 之间夹角 $theta$ 的一维函数；这类相函数通常写作 $p (cos theta)$。具有这种相函数的介质称为#emph[各向同性]或#emph[对称]介质，因为它们对入射光照的响应在局部上不随旋转而改变。除了归一化之外，自然界中的相函数还有一个重要性质，即#emph[互易性]：交换两个方向后，相函数的值保持不变。注意，对称相函数显然满足互易性，因为 $cos (-theta) = cos (theta)$。

在由有序排列的粒子构成的#emph[各向异性]介质中，相函数可以是两个方向的四维函数，并满足一种更为复杂的互易关系。这类介质的例子包括晶体，或由取向一致的纤维构成的介质；“延伸阅读”一节对这些介质作了进一步讨论。

术语在这里有些令人困惑地发生了重叠使用：相函数本身也可以是各向同性或各向异性的。因此，各向同性介质中也可能存在各向异性相函数。各向同性相函数描述各个方向上相等的散射，因此与两个方向中的任何一个都无关。由于相函数是归一化的，因此这样的函数只有一个：

#align(center)[$ p (omega_(upright(o)) , omega_(upright(i))) = frac(1, 4 pi) . $]

#raw("PhaseFunction") 类定义了 #raw("PhaseFunction") 接口。目前 #raw("pbrt") 中只提供了一个相函数，但我们使用了 #raw("TaggedPointer") 机制，因此很容易添加其他相函数。它的实现位于文件 #raw("base/medium.h") 中。

```
<<PhaseFunction Definition>>=
class PhaseFunction : public TaggedPointer<HGPhaseFunction> {
  public:
    <<PhaseFunction Interface>>
};
```

#raw("p()") 方法返回给定方向对对应的相函数值。与 #raw("BSDF") 一样，#raw("pbrt") 采用的约定是两个方向都从发生散射的点向外指；这与散射文献中通常采用的约定不同（图 11.13）。

```
<<PhaseFunction Interface>>=
Float p(Vector3f wo, Vector3f wi) const;
```

#figure(
  [
#image("/figures/Volume_Scattering__pha11f13.svg", width: 121.8pt)
  ],
  caption: [图 11.13：#raw("pbrt") 中的相函数采用如下约定实现：入射方向和出射方向都从发生散射的点向外指。这与 #raw("pbrt") 中 BSDF 所采用的约定相同，但不同于散射文献中的约定；在后者中，入射方向通常指向散射点。两个方向之间的夹角记为 $theta$。],
  numbering: none,
  gap: 8pt,
)

此外，能够从相函数所描述的分布中获取样本也很有用。因此，#raw("PhaseFunction") 的实现必须提供一个 #raw("Sample_p()") 方法，用于在给定出射方向 $omega_(upright(o))$ 和 $[0 , 1)^(2)$ 中的一个样本值时，采样入射方向 $omega_(upright(i))$。

```
<<PhaseFunction Interface>>+=
pstd::optional<PhaseFunctionSample> Sample_p(Vector3f wo, Point2f u) const;
```

相函数的采样结果通过一个结构返回，该结构保存相函数值 #raw("p")、采样得到的方向 #raw("wi") 以及 PDF #raw("pdf")。

```
<<PhaseFunctionSample Definition>>=
struct PhaseFunctionSample {
    Float p;
    Vector3f wi;
    Float pdf;
};
```

配套的 #raw("PDF()") 方法返回给定方向对应的相函数采样 PDF 的值。

```
<<PhaseFunction Interface>>+=
Float PDF(Vector3f wo, Vector3f wi) const;
```

=== 11.3.1 Henyey–Greenstein 相函数

Henyey 和 Greenstein（1941）提出了一种广泛使用的相函数。该相函数专门设计为易于拟合实测散射数据。单个参数 $g$（称为#emph[不对称参数]）控制散射光的分布：#footnote[注意，分母中 2 g cos θ 项的符号与散射文献中使用的符号相反。这一差异源于我们对 BSDF 和相函数采用了相同的方向约定。]

#align(center)[$ p_(upright("HG")) (cos theta) = frac(1, 4 pi) frac(1 - g^(2), (1 + g^(2) + 2 g (cos theta))^(3 / 2)) . $]

#raw("HenyeyGreenstein()") 函数实现了这一计算。

```
<<Scattering Inline Functions>>+=
Float HenyeyGreenstein(Float cosTheta, Float g) {
    Float denom = 1 + Sqr(g) + 2 * g * cosTheta;
    return Inv4Pi * (1 - Sqr(g)) / (denom * SafeSqrt(denom));
}
```

Henyey–Greenstein 模型中的不对称参数 $g$ 具有精确的含义。它是给定相函数与 $omega'$ 和 $omega$ 之间夹角余弦的乘积的积分，被称为#emph[平均余弦]。给定任意相函数 $p$，$g$ 的值可以按如下方式计算：#footnote[这里同样存在一个与辐射传输文献不同的符号差异：由于我们对 BSDF 和相函数采用相同的方向约定，因此 p 的第一个参数取了相反数。]

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ g = integral_(cal(S)^(2)) p (- omega , omega') (omega ⋅ omega') upright(d) omega' = 2 pi integral_(0)^(pi) p (- cos theta) cos theta sin theta upright(d) theta . $, text(size: 8.5pt)[( 11.19 )])

因此，各向同性相函数如预期那样给出 $g = 0$。

可以有任意多个相函数满足这个方程；仅凭 $g$ 值不足以唯一地描述一个散射分布。尽管如此，能够方便地将复杂的散射分布转换为简单的参数化模型，其便利性往往比这种潜在的精度损失更重要。

那些无法用单个不对称参数很好描述的更复杂相函数，通常可以用多个相函数（如 Henyey–Greenstein）的加权和来建模，每个相函数具有不同的参数值：

#align(center)[$ p (omega , omega') = sum_(i = 1)^(n) w_(i) p_(i) (omega → omega') , $]

其中权重 $w_(i)$ 之和为一，以保持归一化。#raw("pbrt") 中并未提供这一推广形式，但很容易添加。

图 11.14 展示了不同不对称参数下 Henyey–Greenstein 相函数的曲线。该模型的 $g$ 值必须位于区间 $(-1 , 1)$ 内。$g$ 为负值对应#emph[后向散射]，即光主要被散射回入射方向；正值则对应前向散射。$g$ 的绝对值越大，散射就越集中在 $omega$ 或 $- omega$ 方向附近（分别对应后向散射和前向散射）。参见图 11.15 以比较前向散射与后向散射的视觉效果。

#figure(
  [
#image("/figures/Volume_Scattering__pha11f14.svg", width: 251.7pt)
  ],
  caption: [图 11.14：不对称参数 $g$ 分别为 $-$0.25 和 0.7 时 Henyey–Greenstein 相函数的曲线。负的 $g$ 值描述的相函数主要将光散射回入射方向，正的 $g$ 值描述的相函数主要将光沿其原本传播的方向向前散射（此处为沿 $+ x$ 轴）。],
  numbering: none,
  gap: 8pt,
)

#figure(
  [

  ],
  caption: [图 11.15：填充了参与介质的象头神（Ganesha）模型渲染结果：(左) 强后向散射 ($g = -0.9$)，(右) 强前向散射 ($g = 0.9$)。由于大部分光来自物体背后的光源，前向散射使得更多光到达相机。],
  numbering: none,
  gap: 8pt,
)

#raw("HGPhaseFunction") 类在 #raw("PhaseFunction") 接口的框架下实现了 Henyey–Greenstein 模型。

```
<<HGPhaseFunction Definition>>=
class HGPhaseFunction {
  public:
    <<HGPhaseFunction Public Methods>>
  private:
    <<HGPhaseFunction Private Members>>
};
```

它唯一的参数是 $g$，该参数传入构造函数并存储在一个成员变量中。

```
<<HGPhaseFunction Public Methods>>=
HGPhaseFunction(Float g) : g(g) {}
```

```
<<HGPhaseFunction Private Members>>=
Float g;
```

求值相函数只需调用 #raw("HenyeyGreenstein()") 函数即可。

```
<<HGPhaseFunction Public Methods>>+=
Float p(Vector3f wo, Vector3f wi) const {
    return HenyeyGreenstein(Dot(wo, wi), g);
}
```

可以直接从 Henyey–Greenstein 相函数的分布中采样。这一操作通过一个独立的工具函数提供。由于采样算法是精确的，且 Henyey–Greenstein 相函数是归一化的，因此 PDF 等于相函数在采样方向上的值。

```
<<Sampling Function Definitions>>+=
Vector3f SampleHenyeyGreenstein(Vector3f wo, Float g,
                                Point2f u, Float *pdf) {
    <<Compute
cosine theta












 for Henyey–Greenstein sample>>
    <<Compute direction wi for Henyey–Greenstein sample>>
    if (pdf) *pdf = HenyeyGreenstein(cosTheta, g);
    return wi;
}
```

Henyey–Greenstein 相函数的 PDF 可以分解为 $theta$ 和 $phi.alt$ 两个分量，其中 $p (phi.alt) = 1 / (2 pi)$ 按惯例处理。主要任务是采样 $cos theta$。按照 #raw("pbrt") 对方向向量朝向的约定，$theta$ 的分布为

#align(center)[$ cos theta = - frac(1, 2 g) (1 + g^(2) - (frac(1 - g^(2), 1 + g - 2 g xi))^(2)) $]

若 $g ≠ 0$；否则，$cos theta = 1 - 2 xi$ 给出在方向球面上的均匀采样。

```
<<Compute cosine theta for Henyey–Greenstein sample>>=
Float cosTheta;
if (std::abs(g) < 1e-3f)
    cosTheta = 1 - 2 * u[0];
else
    cosTheta = -1 / (2 * g) *
               (1 + Sqr(g) - Sqr((1 - Sqr(g)) / (1 + g - 2 * g * u[0])));
```

$(cos theta , phi.alt)$ 值指定的是相对于一个坐标系的方向，其中 #raw("wo") 沿 $+ z$ 轴。因此，在返回采样向量之前，需要将其变换到 #raw("wo") 的坐标系中。

```
<<Compute direction wi for Henyey–Greenstein sample>>=
Float sinTheta = SafeSqrt(1 - Sqr(cosTheta));
Float phi = 2 * Pi * u[1];
Frame wFrame = Frame::FromZ(wo);
Vector3f wi = wFrame.FromLocal(SphericalDirection(sinTheta, cosTheta, phi));
```

#raw("HGPhaseFunction") 采样方法现在很容易实现。

```
<<HGPhaseFunction Public Methods>>+=
pstd::optional<PhaseFunctionSample> Sample_p(Vector3f wo, Point2f u) const {
    Float pdf;
    Vector3f wi = SampleHenyeyGreenstein(wo, g, u, &pdf);
    return PhaseFunctionSample{pdf, wi, pdf};
}
```

由于采样是精确的且相函数是归一化的，其 #raw("PDF()") 方法只需对给定方向求值相函数即可。

```
<<HGPhaseFunction Public Methods>>+=
Float PDF(Vector3f wo, Vector3f wi) const { return p(wo, wi); }
```

== 11.4 介质

#raw("Medium") 接口的各种实现提供了空间区域中体积散射属性的多种表示方式。在复杂场景中，可能存在多个 #raw("Medium") 实例，分别表示场景中不同部分的不同散射类型。例如，一个户外湖泊场景可能用一个 #raw("Medium") 来建模大气散射，另一个来建模从湖面升起的雾气，第三个来建模悬浮在湖水中的颗粒。

#raw("Medium") 接口同样定义在文件 #raw("base/media.h") 中。

```
<<Medium Definition>>=
class Medium : public TaggedPointer<<<Medium Types>> > {
  public:
    <<Medium Interface>>
    <<Medium Public Methods>>
};
```

#raw("pbrt") 提供了五种介质实现。前三种将在本书中讨论，但 #raw("CloudMedium") 仅包含在本书的在线版本中，而最后一种 #raw("NanoVDBMedium") 则完全不会介绍。（它提供了在 #raw("pbrt") 中使用 #emph[NanoVDB] 格式定义的体积的支持。与书中其他地方一样，我们避免在正文中讨论第三方 API 的使用。）

```
<<Medium Types>>=
HomogeneousMedium, GridMedium, RGBGridMedium, CloudMedium, NanoVDBMedium
```

在介绍接口中各方法的规范之前，我们先描述一些与 #raw("pbrt") 中介质表示方式相关的细节。

场景中介质的空间分布和范围是通过将 #raw("Medium") 实例与场景中的相机、光源和图元相关联来定义的。例如，#raw("Camera") 存储一个 #raw("Medium")，表示相机所处的介质。离开相机的光线便携带与之关联的 #raw("Medium")。类似地，每个 #raw("Light") 存储一个 #raw("Medium") 来表示其介质。#raw("nullptr") 值可用于表示真空（即不发生体积散射的区域）。

在 #raw("pbrt") 中，两种不同散射介质之间的边界总是由图元的表面来表示。与光源和相机各自只存储一个 #raw("Medium") 不同，图元可以存储一个 #raw("MediumInterface")，其中保存图元表面两侧各自的介质。

```
<<MediumInterface Definition>>=
struct MediumInterface {
    <<MediumInterface Public Methods>>
    <<MediumInterface Public Members>>
};
```

#raw("MediumInterface") 持有两个 #raw("Medium")，一个对应图元内部，一个对应图元外部。

```
<<MediumInterface Public Members>>=
Medium inside, outside;
```

以这种方式指定参与介质的范围确实允许用户指定不可能或不一致的配置。例如，可以指定某图元外部为一种介质，同时指定相机处于另一种介质中，而相机与图元表面之间却没有 #raw("MediumInterface")。在这种情况下，从图元出发朝向相机的光线会被视为与从相机出发朝向图元的光线处于不同的介质中，进而导致光传输算法无法计算一致的结果。就 #raw("pbrt") 而言，我们认为可以合理地期望用户能够在场景中指定一致的介质配置，而为检查这一点增加代码复杂度并不值得。

#raw("MediumInterface") 可以用一个或两个 #raw("Medium") 值来初始化。若只提供一个，则表示界面两侧为同一种介质。

```
<<MediumInterface Public Methods>>=
MediumInterface(Medium medium) : inside(medium), outside(medium) {}
MediumInterface(Medium inside, Medium outside)
    : inside(inside), outside(outside) {}
```

#raw("IsMediumTransition()") 方法用于指示某个特定的 #raw("MediumInterface") 实例是否标记了两种不同介质之间的过渡。

```
<<MediumInterface Public Methods>>+=
bool IsMediumTransition() const { return inside != outside; }
```

有了这些背景知识，我们现在可以补上 #raw("SurfaceInteraction::SetIntersectionProperties()") 方法实现中缺失的一块——\<\<Set medium properties at surface intersection\>\> 片段的实现。（回顾一下，当找到交点时，该方法由 #raw("Primitive") 的 #raw("Intersect()") 方法调用。）

它并没有简单地将图元的 #raw("MediumInterface") 值复制到 #raw("SurfaceInteraction") 中，而是采用了略有不同的做法：只有当这个 #raw("MediumInterface") 指定了参与介质之间的正确过渡时，才使用它。否则，#raw("Ray::medium") 字段优先。以这种方式设置 #raw("SurfaceInteraction") 的 #raw("mediumInterface") 字段，可以大大简化包含介质的场景的描述：尤其不必在与介质接触的每个场景表面处都提供相应的 #raw("Medium")。相反，只有两侧介质不同的非不透明表面，才需要显式指定介质接口。在最简单的情形下，如果一个包含不透明物体的场景中充满了参与介质（例如薄雾），只需相应地指定相机和光源的介质即可。

```
<<Set medium properties at surface intersection>>=
if (primMediumInterface && primMediumInterface->IsMediumTransition())
    mediumInterface = primMediumInterface;
else
    medium = rayMedium;
```

设置 #raw("mediumInterface") 或 #raw("medium") 后，就可以实现返回局部介质信息的方法。对于表面交互，可以指定方向 #raw("w") 来选择表面的哪一侧。如果存储了 #raw("MediumInterface")，则根据它与表面法线的点积来确定应返回内侧还是外侧介质。否则，返回 #raw("medium")。

```
<<Interaction Public Methods>>+=
Medium GetMedium(Vector3f w) const {
    if (mediumInterface)
        return Dot(w, n) > 0 ? mediumInterface->outside :
                               mediumInterface->inside;
    return medium;
}
```

对于已知发生在参与介质内部的交互，还可以使用 #raw("GetMedium()") 的另一个变体，它不需要传入无关的出射方向向量。在这种情况下，如果存储了 #raw("MediumInterface *")，那么无论“内侧”还是“外侧”，它都应指向同一种介质。

```
<<Interaction Public Methods>>+=
Medium GetMedium() const {
    return mediumInterface ? mediumInterface->inside : medium;
}
```

与表示介质边界的形状相关联的图元，通常也关联了一个 #raw("Material")。例如，湖面可以使用 #raw("DielectricMaterial") 的一个实例来描述湖面处的散射，而湖面同时也是湖面升起的薄雾的 #raw("Medium") 与湖水自身的 #raw("Medium") 之间的边界。不过，有时我们只需要形状提供边界表面，用来限定参与介质的边界，而不希望看到该表面本身。例如，表示云的介质可能由一个三角形构成的盒体包围，这些三角形仅用于限定云的范围，除此之外不应影响穿过它们的光线。

虽然这种会消失且不影响光线路径的表面，可以准确地用一个 BTDF 来描述——该 BTDF 表示两侧折射率相同时的完全镜面透射——但处理这类表面会给 #raw("Integrator") 的实现增加额外负担（并非所有实现都能很好地处理这种镜面光传输）。因此，#raw("pbrt") 允许这类表面的 #raw("Material") 为 #raw("nullptr")，表示它们不会影响穿过自身的光线；相应地，#raw("SurfaceInteraction::GetBSDF()") 将返回一个未设置的 #raw("BSDF")。这样，光传输例程就无需考虑这类表面上的光散射，而只需处理当前介质在这些表面处发生的变化。关于表面散射所带来差异的示例，见图 11.16：其中有两个填充了散射介质的 Ganesha 模型实例，一个在边界处有散射表面，另一个则没有。

#figure(
  [

  ],
  caption: [图 11.16：Ganesha 内部的散射介质。两个模型内部都填充了相同的各向同性均匀散射介质。左图中，#raw("Material") 为 #raw("nullptr")，表示光线应忽略该表面，它仅用于界定参与介质的范围。右图中，模型表面具有电介质界面，这不仅使界面可见，还会散射一部分入射光，从而使内部更暗。],
  numbering: none,
  gap: 8pt,
)

=== 11.4.1 介质接口

#raw("Medium") 的实现必须包含三个方法。第一个是 #raw("IsEmissive()")，它指出其中是否包含任何体积发射。这个方法仅用于让 #raw("pbrt") 检查场景是否未指定任何光源，并在这种情况下打印一条提示性消息。

```
<<Medium Interface>>=
bool IsEmissive() const;
```

#raw("SamplePoint()") 方法以 #raw("MediumProperties") 对象的形式，返回指定渲染空间点处介质的散射和发射属性信息。

```
<<Medium Interface>>+=
MediumProperties SamplePoint(Point3f p,
                             const SampledWavelengths &lambda) const;
```

#raw("MediumProperties") 是一个简单的结构体，封装了描述介质内部某一点处散射和发射的各项数值。当其成员变量初始化为默认值时，它们共同表示不存在散射或发射。因此，如果指定点位于介质的空间范围之外，#raw("SamplePoint()") 的实现可以直接返回一个 #raw("MediumProperties")，而无需进一步初始化。

```
<<MediumProperties Definition>>=
struct MediumProperties {
    SampledSpectrum sigma_a, sigma_s;
    PhaseFunction phase;
    SampledSpectrum Le;
};
```

#raw("Medium") 的实现必须实现的第三个方法是 #raw("SampleRay()")，它提供沿光线范围的介质上界 $sigma_(upright("maj"))$ 的信息。该方法使用一个或多个 #raw("RayMajorantSegment") 对象来提供这些信息。每个对象描述光线某一段上的常量上界。

```
<<RayMajorantSegment Definition>>=
struct RayMajorantSegment {
    Float tMin, tMax;
    SampledSpectrum sigma_maj;
};
```

有些 #raw("Medium") 实现对整个介质只使用一个统一的上界（例如 #raw("HomogeneousMedium")），但对于散射系数在介质范围内变化显著的介质，通常最好使用不同的局部上界，在较小区域内对 $sigma_(upright(t))$ 给出约束。这些更紧的上界可以降低沿光线采样交互时发生空散射的频率，从而提升渲染性能。

沿光线的分段数量是可变的，既取决于光线的几何形状，也取决于介质对空间的离散方式。然而，我们不希望从 #raw("SampleRay()") 方法的实现中返回长度可变的 #raw("RayMajorantSegment") 数组。虽然可以使用 #raw("ScratchBuffer") 高效地处理存储这些数组所需的动态内存分配，但另一个不立即返回全部数组的理由是，光线沿途往往并不需要所有的 #raw("RayMajorantSegment")；如果光线路径终止，或者沿光线发生了散射，那么相应位置之后的任何额外 #raw("RayMajorantSegment") 都不会被使用，初始化它们只是白白浪费工作。

#figure(
  [
#image("/figures/Volume_Scattering__pha11f17.svg", width: 162.6pt)
  ],
  caption: [图 11.17：#raw("RayMajorantIterator") 的实现会返回沿光线、以 $t$ 为参数的一系列分段，其中每个分段都有一个上界，该上界限定了介质在该分段上的 $sigma_(upright(t))$ 值。实现可以自由指定长度不同的分段，也可以跳过没有散射的空间区域，但必须按从前到后的顺序提供这些分段。],
  numbering: none,
  gap: 8pt,
)

因此，#raw("RayMajorantIterator") 接口提供了一种机制，使 #raw("Medium") 的实现能够根据需要逐个返回 #raw("RayMajorantSegment")。该接口只有一个方法：#raw("Next()")。它的实现应按从前到后的顺序返回光线的上界分段，各分段在 $t$ 上不得重叠；不过，它可以跳过与无散射空间区域相对应的 $t$ 范围。（见图 11.17。）在返回沿光线的所有分段后，应返回一个未设置的 #raw("optional") 值。借助这一接口，不同的 #raw("Medium") 实现可以根据其内部的介质表示，以不同方式生成 #raw("RayMajorantSegment")。

```
<<RayMajorantIterator Definition>>=
class RayMajorantIterator : public TaggedPointer<HomogeneousMajorantIterator,
                                                 DDAMajorantIterator> {
  public:
    pstd::optional<RayMajorantSegment> Next();
};
```

现在回到 #raw("SampleRay()") 接口方法：在第 14 章和第 15 章中我们会发现，知道与特定 #raw("Medium") 类型相关联的 #raw("RayMajorantIterator") 的类型是很有用的。这样我们就可以把迭代器声明为存储在栈上的局部变量，这不仅避免了为它进行动态内存分配，还使编译器更容易将其存入寄存器，从而提高效率。因此，#raw("pbrt") 要求 #raw("Medium") 的实现在其类定义中包含一个 #raw("MajorantIterator") 的局部类型定义，用以给出其 #raw("RayMajorantIterator") 的类型。其 #raw("SampleRay()") 方法本身则应直接返回其 majorant 迭代器类型。具体来说，一个 #raw("Medium") 实现应在其类定义中包含类似下面的声明，其中的省略号替换为其 #raw("RayMajorantIterator") 类型。

```
using MajorantIterator = ...;
MajorantIterator SampleRay(Ray ray, Float tMax,
                           const SampledWavelengths &lambda) const;
```

（这种类型和方法定义的形式与 10.5 节中的 #raw("Material::GetBxDF()") 方法类似。）

对于介质类型在编译期未知的情况，#raw("Medium") 类本身提供了另一个 #raw("SampleRay()") 方法的实现：它接受一个 #raw("ScratchBuffer")，用它为该介质的光线迭代器分配合适大小的存储空间，然后调用该 #raw("Medium") 的 #raw("SampleRay()") 方法实现来初始化它。返回的 #raw("RayMajorantIterator") 随后可用于遍历各 majorant 区段。

该方法的实现使用了与 #raw("Material::GetBSDF()") 相同的技巧：利用 #raw("TaggedPointer") 的动态分发能力，自动为每种介质类型生成一次对所提供 lambda 函数的独立调用，其中 #raw("medium") 参数被特化为该 #raw("Medium") 的具体类型。

```
<<Medium Sampling Function Definitions>>=
RayMajorantIterator Medium::SampleRay(Ray ray, Float tMax,
        const SampledWavelengths &lambda, ScratchBuffer &buf) const {
    auto sample = [ray,tMax,lambda,&buf](auto medium) {
        <<Return RayMajorantIterator for medium’s majorant iterator>>
    };
    return DispatchCPU(sample);
}
```

传递给 lambda 函数的 #raw("Medium") 以指向介质类型的指针的引用形式到达；很容易去掉这些修饰得到其基本底层类型。由此，迭代器类型可从相关类中的 #raw("MajorantIterator") 类型声明得出。接着就可以为该迭代器类型分配存储空间并初始化它。由于返回值是 #raw("RayMajorantIterator") 接口类型，调用者无需关心实际类型即可继续。

```
<<Return RayMajorantIterator for medium’s majorant iterator>>=
using ConcreteMedium = typename std::remove_reference_t<decltype(*medium)>;
using Iter = typename ConcreteMedium::MajorantIterator;
Iter *iter = (Iter *)buf.Alloc(sizeof(Iter), alignof(Iter));
*iter = medium->SampleRay(ray, tMax, lambda);
return RayMajorantIterator(iter);
```

=== 11.4.2 均匀介质

#raw("HomogeneousMedium") 是最简单的介质。它表示一个在其整个范围内 $sigma_(upright(a))$、$sigma_(upright(s))$ 和 $L_(upright(e))$ 值均为常数的空间区域。它使用 Henyey–Greenstein 相函数来表示介质中的散射，其 $g$ 同样为常数。它的定义位于文件 #raw("media.h") 和 #raw("media.cpp") 中。图 11.15 和图 11.16 中的图像使用的就是这种介质。

```
<<HomogeneousMedium Definition>>=
class HomogeneousMedium {
  public:
    <<HomogeneousMedium Public Type Definitions>>
    <<HomogeneousMedium Public Methods>>
  private:
    <<HomogeneousMedium Private Data>>
};
```

它的构造函数（此处未列出）根据传入的参数初始化以下成员变量。它接受 #raw("Spectrum") 一般形式的光谱值，但会将其转换为 #raw("DenselySampledSpectrum") 的形式。虽然这会为每个实例带来约一千字节的内存开销，但它保证了光谱采样的效率相当高，例如不会需要 #raw("PiecewiseLinearSpectrum") 所使用的二分查找。场景中 #raw("HomogeneousMedium") 的不同实例数量不太可能多到使这部分内存开销变得显著。

```
<<HomogeneousMedium Private Data>>=
DenselySampledSpectrum sigma_a_spec, sigma_s_spec, Le_spec;
HGPhaseFunction phase;
```

#raw("IsEmissive()") 接口方法的实现很直接。

```
<<HomogeneousMedium Public Methods>>=
bool IsEmissive() const { return Le_spec.MaxValue() > 0; }
```

#raw("SamplePoint()") 只需在指定波长处采样各个常数散射属性即可。

```
<<HomogeneousMedium Public Methods>>+=
MediumProperties SamplePoint(Point3f p,
                             const SampledWavelengths &lambda) const {
    SampledSpectrum sigma_a = sigma_a_spec.Sample(lambda);
    SampledSpectrum sigma_s = sigma_s_spec.Sample(lambda);
    SampledSpectrum Le = Le_spec.Sample(lambda);
    return MediumProperties{sigma_a, sigma_s, &phase, Le};
}
```

#raw("SampleRay()") 的 #raw("RayMajorantIterator") 使用 #raw("HomogeneousMajorantIterator") 类。

```
<<HomogeneousMedium Public Type Definitions>>=
using MajorantIterator = HomogeneousMajorantIterator;
```

均匀介质中不存在空散射，因此一个覆盖光线整个范围的 #raw("RayMajorantSegment") 就足够了。#raw("HomogeneousMajorantIterator") 因此直接存储这样一个区段。

```
<<HomogeneousMajorantIterator Definition>>=
class HomogeneousMajorantIterator {
  public:
    <<HomogeneousMajorantIterator Public Methods>>
  private:
    RayMajorantSegment seg;
    bool called;
};
```

其默认构造函数将 #raw("called") 设为 true 且不存储任何区段；这样，当光线未穿过介质而没有有效区段时，就可以用一个默认初始化的 #raw("HomogeneousMajorantIterator") 来处理。

```
<<HomogeneousMajorantIterator Public Methods>>=
HomogeneousMajorantIterator() : called(true) {}
HomogeneousMajorantIterator(Float tMin, Float tMax,
                            SampledSpectrum sigma_maj)
    : seg{tMin, tMax, sigma_maj}, called(false) {}
```

如果指定了区段，则第一次调用 #raw("Next()") 时返回它。后续调用返回未设置的值，表示没有更多区段。

```
<<HomogeneousMajorantIterator Public Methods>>+=
pstd::optional<RayMajorantSegment> Next() {
    if (called) return {};
    called = true;
    return seg;
}
```

#raw("HomogeneousMedium::SampleRay()") 的实现现在非常简单。它唯一的任务是计算 majorant，即 $sigma_(upright(t)) = sigma_(upright(a)) + sigma_(upright(s))$。

```
<<HomogeneousMedium Public Methods>>+=
HomogeneousMajorantIterator SampleRay(
        Ray ray, Float tMax, const SampledWavelengths &lambda) const {
    SampledSpectrum sigma_a = sigma_a_spec.Sample(lambda);
    SampledSpectrum sigma_s = sigma_s_spec.Sample(lambda);
    return HomogeneousMajorantIterator(0, tMax, sigma_a + sigma_s);
}
```

=== 11.4.3 DDA Majorant 迭代器

在继续介绍其余两个 #raw("Medium") 实现之前，我们将描述另一种 #raw("RayMajorantIterator")，当介质的散射系数在其范围内变化时，它比 #raw("HomogeneousMajorantIterator") 高效得多。要理解在这种情况下单一 majorant 的问题，请回忆一下，平均自由程是散射事件之间的平均距离。它等于衰减系数的倒数，因此在给定 majorant $sigma_(upright("maj"))$ 的情况下，调用 #raw("SampleExponential()") 返回的平均 $t$ 步长为 $1 / sigma_(upright("maj"))$。现在考虑一种介质，它在几乎处处都有 $sigma_(upright(t)) = 1$，但在一个小区域内为 $sigma_(upright(t)) = 100$。如果处处都是 $sigma_(upright("maj")) = 100$，那么在较稀疏的区域中，99% 的采样距离将是空散射事件，光线迈出的步长将比 $sigma_(upright("maj"))$ 为 1 时短 100 倍。渲染性能也会相应下降。

这一问题促使我们使用一种数据结构来存储随空间变化的 majorant，从而允许更紧的 majorant 和更高效的采样操作。针对这一问题已有多种数据结构被使用过；详见“延伸阅读”一节。#raw("pbrt") 其余的 #raw("Medium") 实现都使用一个简单的网格，其中每个单元存储对应体积区域上的一个 majorant。这样，当光线穿过介质时，它会被按该网格切分为多个区段，并基于局部 majorant 进行采样。

更准确地说，局部 majorant 通过一个由标量密度体素组成的规则网格与一个 #raw("SampledSpectrum") $sigma_(upright(t))$ 值相结合来求得。每个体素中的 majorant 由 $sigma_(upright(t))$ 与该体素密度的乘积给出。#raw("MajorantGrid") 类存储这个体素网格。

```
<<MajorantGrid Definition>>=
struct MajorantGrid {
    <<MajorantGrid Public Methods>>
    <<MajorantGrid Public Members>>
};
```

#raw("MajorantGrid") 只存储网格的轴对齐包围盒、其体素值以及各维度上的分辨率。

```
<<MajorantGrid Public Members>>=
Bounds3f bounds;
pstd::vector<Float> voxels;
Point3i res;
```

体素数组按通常方式索引：$x$ 值在内存中连续排列，然后是 $y$，再是 $z$。两个简单的方法负责处理在网格中设置和查找值时的索引计算。

```
<<MajorantGrid Public Methods>>=
Float Lookup(int x, int y, int z) const {
    return voxels[x + res.x * (y + res.y * z)];
}
void Set(int x, int y, int z, Float v) {
    voxels[x + res.x * (y + res.y * z)] = v;
}
```

接下来，#raw("VoxelBounds()") 方法返回网格中指定体素对应的包围盒。注意，返回的边界是相对于 $[0 , 1]^(3)$ 的，而不是相对于 #raw("bounds") 成员变量的。

```
<<MajorantGrid Public Methods>>+=
Bounds3f VoxelBounds(int x, int y, int z) const {
    Point3f p0(Float(x)   / res.x, Float(y)   / res.y, Float(z)   / res.z);
    Point3f p1(Float(x+1) / res.x, Float(y+1) / res.y, Float(z+1) / res.z);
    return Bounds3f(p0, p1);
}
```

高效地枚举光线穿过的体素可以用一种在思想上与 Bresenham 经典直线绘制算法类似的技术来完成，该算法仅使用加法和比较操作从一个像素步进到下一个像素，逐步找出直线经过的一系列像素。（这类算法被称为#emph[数字微分分析器]（DDA）——这正是 #raw("DDAMajorantIterator") 名称的由来。）光线步进算法与 Bresenham 算法的主要区别在于，我们希望找出光线穿过的#emph[所有]体素，而 Bresenham 算法通常在直线经过的每一行或每一列中只点亮一个像素。

```
<<DDAMajorantIterator Definition>>=
class DDAMajorantIterator {
  public:
    <<DDAMajorantIterator Public Methods>>
  private:
    <<DDAMajorantIterator Private Members>>
};
```

在把传给它的参数复制到成员变量之后，构造函数的主要任务是计算表示 DDA 状态的若干数值。

```
<<DDAMajorantIterator Public Methods>>=
DDAMajorantIterator(Ray ray, Float tMin, Float tMax,
                    const MajorantGrid *grid, SampledSpectrum sigma_t)
    : tMin(tMin), tMax(tMax), grid(grid), sigma_t(sigma_t) {
    <<Set up 3D DDA for ray through the majorant grid>>
}
```

#raw("tMin") 和 #raw("tMax") 成员变量存储尚未生成 majorant 区段的光线参数范围；#raw("tMin") 在每一步之后向前推进。它们的默认值指定了一个退化范围，这使得默认初始化的 #raw("DDAMajorantIterator") 在其 #raw("Next()") 方法被调用时不返回任何区段。

```
<<DDAMajorantIterator Private Members>>=
SampledSpectrum sigma_t;
Float tMin = Infinity, tMax = -Infinity;
const MajorantGrid *grid;
```

网格体素的遍历由一个增量算法处理，该算法跟踪当前体素以及光线在每个方向进入下一个体素处的参数化 $t$。它沿具有最小此类 $t$ 值的方向逐步前进，直到光线离开网格或遍历被终止。该算法需要跟踪的值如下：

+ 当前正在考虑的体素的整数坐标 #raw("voxel")。

+ 光线在每个 $x$、$y$ 和 $z$ 方向上下一次穿越进入另一个体素时沿光线的参数化 $t$ 位置，即 #raw("nextCrossingT")（图 11.18）。


  #figure(
    [
  #image("/figures/Volume_Scattering__pha11f18.svg", width: 277.1pt)
    ],
    caption: [图 11.18：光线穿越体素网格。光线在 $x$ 方向上穿越进入下一个体素处沿光线的参数化距离存储在 #raw("nextCrossingT[0]") 中，$y$ 和 $z$ 方向类似（未画出）。例如，当光线穿越进入下一个 $x$ 体素时，可以通过加上一个固定值立即更新 #raw("nextCrossingT[0]") 的值，该固定值即 $x$ 方向上的体素宽度除以光线在该方向上的分量 $x$，即 #raw("deltaT[0]")。],
    numbering: none,
    gap: 8pt,
  )

+ 沿每个方向前进一步后当前体素坐标的变化量（$1$ 或 $-1$），存储在 #raw("step") 中。

+ 每个方向上体素之间沿光线的参数化距离，#raw("deltaT")。

+ 光线离开网格时穿过的最后一个体素之后的体素坐标，#raw("voxelLimit")。



前两个值随光线在网格中步进而更新，而后三个值对每条光线是恒定的。所有这些值都存储在成员变量中。

```
<<DDAMajorantIterator Private Members>>+=
Float nextCrossingT[3], deltaT[3];
int step[3], voxelLimit[3], voxel[3];
```

为了进行 DDA 计算，我们会将光线变换到一个网格覆盖 $[0 , 1]^(3)$ 的坐标系中，得到光线 #raw("rayGrid")。在这个空间中工作可以简化一些与 DDA 相关的计算。#footnote[如果你想知道为什么使用由 #raw("ray") 和 #raw("rayGrid") 计算得到的 #raw("tMin") 值来求点 #raw("gridIntersect") 是正确的，请回顾 6.1.4 节，并仔细思考 #raw("rayGrid") 的各分量是如何初始化的。]

```
<<Set up 3D DDA for ray through the majorant grid>>=
Vector3f diag = grid->bounds.Diagonal();
Ray rayGrid(Point3f(grid->bounds.Offset(ray.o)),
            Vector3f(ray.d.x / diag.x, ray.d.y / diag.y, ray.d.z / diag.z));
Point3f gridIntersect = rayGrid(tMin);
for (int axis = 0; axis < 3; ++axis) {
    <<Initialize ray stepping parameters for axis>>
}
```

每个维度的某些 DDA 状态值总是以相同的方式计算，而另一些则取决于光线在该维度上方向分量的符号。

```
<<Initialize ray stepping parameters for axis>>=
<<Compute current voxel for axis and handle negative zero direction>>
if (rayGrid.d[axis] >= 0) {
    <<Handle ray with positive direction for voxel stepping>>
} else {
    <<Handle ray with negative direction for voxel stepping>>
}
```

初始体素的整数坐标很容易通过网格交点求得。由于它是相对于 $[0 , 1]^(3)$ 立方体的，只需按每个维度的分辨率进行缩放并取该值的整数部分即可。然而，重要的是要将该值钳制到有效范围内，以防舍入误差导致越界的值。

接下来，#raw("deltaT") 通过将体素宽度（由于我们在 $[0 , 1]^(3)$ 中工作，宽度为分辨率分之一）除以当前轴上光线方向分量的绝对值来求得。（取绝对值是因为当 DDA 依次访问各个体素时，$t$ 只会不断增大。）

最后，必须处理一个与 IEEE 浮点表示相关的罕见而微妙的情况。回顾 6.8.1 节，浮点数可以同时表示“正”零和“负”零。通常无需区分它们，因为这种区别大多并不明显——例如，负零与正零的比较结果为真。然而，接下来的代码片段将利用这样一个事实：在浮点数中计算 $1 ⊘ 0$ 是合法的，其结果为无穷大。在那里我们总是希望得到正无穷，因此负零在此处被清理掉。

```
<<Compute current voxel for axis and handle negative zero direction>>=
voxel[axis] = Clamp(gridIntersect[axis] * grid->res[axis],
                    0, grid->res[axis] - 1);
deltaT[axis] = 1 / (std::abs(rayGrid.d[axis]) * grid->res[axis]);
if (rayGrid.d[axis] == -0.f)
    rayGrid.d[axis] = 0.f;
```

光线离开当前体素处的参数化 $t$ 值 #raw("nextCrossingT[axis]")，使用 6.1.2 节中的光线–平板求交算法、以穿过相应体素面的平面来求得。当方向分量为零时，#raw("nextCrossingT") 最终会得到浮点数的正 $∞$ 值。体素步进逻辑总是会决定沿其他某个方向步进，并且正确地绝不会沿该方向步进。

对于正方向，光线从体素范围的上端离开，因此在每个维度上前进一个体素。当到达网格的上限时，遍历完成。

```
<<Handle ray with positive direction for voxel stepping>>=
Float nextVoxelPos = Float(voxel[axis] + 1) / grid->res[axis];
nextCrossingT[axis] = tMin + (nextVoxelPos - gridIntersect[axis]) /
                              rayGrid.d[axis];
step[axis] = 1;
voxelLimit[axis] = grid->res[axis];
```

对于方向分量为负的光线，通过类似的表达式可以得到这些值。

```
<<Handle ray with negative direction for voxel stepping>>=
Float nextVoxelPos = Float(voxel[axis]) / grid->res[axis];
nextCrossingT[axis] = tMin + (nextVoxelPos - gridIntersect[axis]) /
                              rayGrid.d[axis];
step[axis] = -1;
voxelLimit[axis] = -1;
```

#raw("Next()") 方法负责为当前体素生成主控线段，并使用 DDA 步进到下一个体素。当剩余的参数化范围 $[t_(upright("min")) , t_(upright("max"))]$ 退化时，遍历终止。

```
<<DDAMajorantIterator Public Methods>>+=
pstd::optional<RayMajorantSegment> Next() {
    if (tMin >= tMax) return {};
    <<Find stepAxis for stepping to next voxel and exit point tVoxelExit>>
    <<Get maxDensity for current voxel and initialize RayMajorantSegment, seg>>
    <<Advance to next voxel in maximum density grid>>
    return seg;
}
```

#raw("Next()") 执行时的第一件事是确定沿哪个轴步进以访问下一个体素。这给出了光线离开当前体素处的 $t$ 值，即 #raw("tVoxelExit")。确定该轴需要求三个数中的最小值——即光线在每个维度上进入下一个体素处的参数化 $t$ 值，这是一个简单的任务。然而，在这种情况下可以进行一项优化，因为我们并不关心最小数的#emph[值]，只关心它在 #raw("nextCrossingT") 数组中对应的索引。可以在无任何分支的直线代码中计算该索引，这对性能是有益的。

下面这段巧妙的代码确定三个 #raw("nextCrossingT") 值中的最小者，并相应地设置 #raw("stepAxis")。它通过将一个整数的三个低位分别设置为三对 #raw("nextCrossingT") 值之间比较的结果来编码这一逻辑，然后使用一个表（#raw("cmpToAxis)") 将得到的整数映射到具有最小值的方向。

```
<<Find stepAxis for stepping to next voxel and exit point tVoxelExit>>=
int bits = ((nextCrossingT[0] < nextCrossingT[1]) << 2) +
           ((nextCrossingT[0] < nextCrossingT[2]) << 1) +
           ((nextCrossingT[1] < nextCrossingT[2]));
const int cmpToAxis[8] = {2, 1, 2, 1, 2, 2, 0, 0};
int stepAxis = cmpToAxis[bits];
Float tVoxelExit = std::min(tMax, nextCrossingT[stepAxis]);
```

计算当前体素的主控值只需将 #raw("sigma_t") 与该体素体积上的最大密度值相乘。

```
<<Get maxDensity for current voxel and initialize RayMajorantSegment, seg>>=
SampledSpectrum sigma_maj = sigma_t *
                            grid->Lookup(voxel[0], voxel[1], voxel[2]);
RayMajorantSegment seg{tMin, tVoxelExit, sigma_maj};
```

主控线段初始化完成后，该方法最后更新 #raw("DDAMajorantIterator") 的状态以反映沿光线路径步进到下一个体素。鉴于 \<\<Find #raw("stepAxis") for stepping to next voxel and exit point #raw("tVoxelExit")\>\> 片段已经将 #raw("stepAxis") 设置为具有最小 $t$ 步进、可前进到下一个体素的维度，这一步很容易完成。首先，#raw("tMin") 被暂时设置为当前体素的离开点，但如果步进导致光线离开网格，则将其推进到 #raw("tMax")。这样，下次调用 #raw("Next()") 方法时，其开头的 #raw("if") 测试将立即返回。

否则，DDA 步进到下一个体素坐标，并将所选方向的 #raw("nextCrossingT") 增加其 #raw("deltaT") 值，以便后续的遍历步骤知道再次沿该方向步进之前需要前进多远。

```
<<Advance to next voxel in maximum density grid>>=
tMin = tVoxelExit;
if (nextCrossingT[stepAxis] > tMax) tMin = tMax;
voxel[stepAxis] += step[stepAxis];
if (voxel[stepAxis] == voxelLimit[stepAxis]) tMin = tMax;
nextCrossingT[stepAxis] += deltaT[stepAxis];
```

#figure(
  [
#image("/figures/Volume_Scattering__pha11f19.png", width: 455.0pt)
  ],
  caption: [图 11.19：渲染性能与最大密度网格分辨率的关系。在 CPU 和 GPU 上渲染图 11.8 中的云模型时测量性能；结果相对于在相应处理器上使用单体素网格时的性能进行了归一化。低分辨率网格由于主控值过于宽松而导致大量零散射事件，性能较差；而高分辨率网格则因网格遍历开销而损害性能。],
  numbering: none,
  gap: 8pt,
)

#figure(
  [
#image("/figures/Volume_Scattering__pha11f20.png", width: 455.0pt)
  ],
  caption: [图 11.20：沿一条光线的消光系数与主控值。图中绘制了渲染图 11.8 图像时追踪的一条随机选取光线的这些量。主控网格分辨率为每边 256 个体素，这使得主控值能较好地拟合沿光线的实际消光系数。],
  numbering: none,
  gap: 8pt,
)

虽然网格能够通过提供更贴合局部介质密度的主控值来显著提升体积采样的效率，从而减少零散射事件的次数，但它也引入了使用 DDA 逐体素步进所需的额外计算开销。网格分辨率过低时，主控值可能无法很好地拟合体积；分辨率过高时，又会在遍历网格上花费过多时间。图 11.19 中的曲线图展示了这些权衡，绘制了体素网格分辨率与渲染图 11.2 和图 11.8 中云模型时的执行时间之间的关系。可以看到，CPU 和 GPU 上的性能特征相似，当网格每边大致为 64 到 256 个体素时，两者都能获得良好性能。图 11.20 展示了渲染云场景时光线追踪过程中一条随机选取光线上的消光系数和主控值；可以看到主控值最终很好地拟合了消光系数。

=== 11.4.4 均匀网格介质

#raw("GridMedium") 在一个规则的 3D 位置网格中存储介质密度以及（可选的）发射，类似于图像纹理用 2D 采样网格表示图像的方式。

```
<<GridMedium Definition>>=
class GridMedium {
  public:
    <<GridMedium Public Type Definitions>>
    <<GridMedium Public Methods>>
  private:
    <<GridMedium Private Members>>
};
```

构造函数接受一个存储介质密度和定义发射的值的 3D 数组，以及网格在介质空间中的边界和一个从介质空间变换到渲染空间的变换矩阵。它的大部分工作是对成员变量的直接初始化，这里我们省略了。其中唯一有趣的部分位于片段 \<\<Initialize #raw("majorantGrid") for #raw("GridMedium")\>\> 中，我们将在几页之后看到它。

```
<<GridMedium Private Members>>=
Bounds3f bounds;
Transform renderFromMedium;
```

求介质在一点处的 $sigma_(upright(a))$ 和 $sigma_(upright(s))$ 值需要两个步骤：首先，在指定波长处对这些系数的基准光谱值 #raw("sigma_a_spec") 和 #raw("sigma_s_spec") 进行采样，得到它们的 #raw("SampledSpectrum") 值。然后再用从 #raw("densityGrid") 插值得到的密度对其进行缩放。该介质中的相函数是均匀的，仅由 Henyey–Greenstein $g$ 参数进行参数化。

```
<<GridMedium Private Members>>+=
DenselySampledSpectrum sigma_a_spec, sigma_s_spec;
SampledGrid<Float> densityGrid;
HGPhaseFunction phase;
```

#figure(
  [
#image("/figures/Volume_Scattering__anemone-emission.jpg", width: 455.0pt)
  ],
  caption: [图 11.21：用光谱指定的体积发射。地球内部的发射由一个表示紫色的固定光谱指定，然后再乘以一个随空间变化的因子。#emph[（场景由 Jim Price 提供。）]],
  numbering: none,
  gap: 8pt,
)

#raw("GridMedium") 允许以两种方式之一指定体积发射。第一种是提供一个温度值网格；这些值被解释为以开尔文为单位的黑体发射温度（见 4.4.1 节）。另一种是提供单个通用的光谱分布。两者随后都会乘以来自 #raw("LeScale") 网格的值。尽管不支持随空间变化的通用光谱分布，但这些表示方式已经能够指定多种发射效果；图 11.5 使用了黑体发射，图 11.21 使用了缩放后的光谱。本章末尾的一道习题概述了如何将这种表示方式加以推广。

```
<<GridMedium Private Members>>+=
pstd::optional<SampledGrid<Float>> temperatureGrid;
DenselySampledSpectrum Le_spec;
SampledGrid<Float> LeScale;
```

布尔值 #raw("isEmissive") 指示是否指定了任何发射。它在 #raw("GridMedium") 构造函数中被初始化，这使得 #raw("IsEmissive()") 接口方法的实现变得简单。

```
<<GridMedium Public Methods>>=
bool IsEmissive() const { return isEmissive; }
```

```
<<GridMedium Private Members>>+=
bool isEmissive;
```

介质在给定点处的属性通过对相应网格中的值进行插值来求得。

```
<<GridMedium Public Methods>>+=
MediumProperties SamplePoint(Point3f p,
                             const SampledWavelengths &lambda) const {
    <<Sample spectra for grid medium
sigma Subscript normal a








 and
sigma Subscript normal s








>>
    <<Scale scattering coefficients by medium density at p>>
    <<Compute grid emission Le at p>>
    return MediumProperties{sigma_a, sigma_s, &phase, Le};
}
```

$sigma_(upright(a))$ 和 $sigma_(upright(s))$ 的初始值通过对基准值进行采样得到。

```
<<Sample spectra for grid medium sigma Subscript normal a and sigma Subscript normal s >>=
SampledSpectrum sigma_a = sigma_a_spec.Sample(lambda);
SampledSpectrum sigma_s = sigma_s_spec.Sample(lambda);
```

接下来，$sigma_(upright(a))$ 和 $sigma_(upright(s))$ 要乘以在 #raw("p") 处插值得到的密度。所提供的点必须先从渲染空间变换到介质空间，再重新映射到 $[0 , 1]^(3)$，然后才能调用网格的 #raw("Lookup()") 方法来插值密度。

```
<<Scale scattering coefficients by medium density at p>>=
p = renderFromMedium.ApplyInverse(p);
p = Point3f(bounds.Offset(p));
Float d = densityGrid.Lookup(p);
sigma_a *= d;
sigma_s *= d;
```

如果存在发射，则使用指定发射时所采用的方法来计算该点处的发射辐射亮度。这里的实现特意做了一些处理，以避免在不必要的情况下调用 #raw("Lookup()")，从而提升性能。

```
<<Compute grid emission Le at p>>=
SampledSpectrum Le(0.f);
if (isEmissive) {
    Float scale = LeScale.Lookup(p);
    if (scale > 0) {
        <<Compute emitted radiance using temperatureGrid or Le_spec>>
   }
}
```

给定非零的 #raw("scale")，通过查询当前用于指定发射的方法来获得 #raw("SampledSpectrum")。

```
<<Compute emitted radiance using temperatureGrid or Le_spec>>=
if (temperatureGrid) {
    Float temp = temperatureGrid->Lookup(p);
    Le = scale * BlackbodySpectrum(temp).Sample(lambda);
} else
    Le = scale * Le_spec.Sample(lambda);
```

如前所述，#raw("GridMedium") 使用 #raw("DDAMajorantIterator") 来提供其主控值，而不是使用单一的覆盖整个网格的主控值。

```
<<GridMedium Public Type Definitions>>=
using MajorantIterator = DDAMajorantIterator;
```

#raw("GridMedium") 构造函数以如下片段结束，该片段用一个包含其主控值的 #raw("MajorantGrid") 进行初始化。这只需遍历所有主控值单元、计算它们的边界并求出其上的最大密度即可。最大密度可以通过一个便捷的 #raw("SampledGrid") 方法轻松求得。

```
<<Initialize majorantGrid for GridMedium>>=
for (int z = 0; z < majorantGrid.res.z; ++z)
    for (int y = 0; y < majorantGrid.res.y; ++y)
        for (int x = 0; x < majorantGrid.res.x; ++x) {
            Bounds3f bounds = majorantGrid.VoxelBounds(x, y, z);
            majorantGrid.Set(x, y, z, densityGrid.MaxValue(bounds));
        }
```

```
<<GridMedium Private Members>>+=
MajorantGrid majorantGrid;
```

现在实现 #raw("SampleRay()") 的 #raw("Medium") 接口方法就很容易了。我们可以用一个直截了当的片段（此处未列出）求出光线与介质的重叠部分，并计算基准 $sigma_(upright(t))$ 值。有了这些信息，就足以初始化 #raw("DDAMajorantIterator") 了。

```
<<GridMedium Public Methods>>+=
DDAMajorantIterator SampleRay(Ray ray, Float raytMax,
                              const SampledWavelengths &lambda) const {
    <<Transform ray to medium’s space and compute bounds overlap>>
    <<Sample spectra for grid medium
sigma Subscript normal a








 and
sigma Subscript normal s








>>
SampledSpectrum sigma_t = sigma_a + sigma_s;
    return DDAMajorantIterator(ray, tMin, tMax, &majorantGrid, sigma_t);
}
```

=== 11.4.5 RGB 网格介质

#figure(
  [
#image("/figures/Volume_Scattering__rainbow-box.jpg", width: 455.0pt)
  ],
  caption: [图 11.22：用 RGB 系数指定的体积散射属性。#raw("RGBGridMedium") 类使得指定如图所示的彩色参与介质成为可能。#emph[（场景由 Jim Price 提供。）]],
  numbering: none,
  gap: 8pt,
)

我们要介绍的最后一个 #raw("Medium") 实现是 #raw("RGBGridMedium")。它是 #raw("GridMedium") 的一个变体，允许通过 RGB 颜色来指定吸收和散射系数以及体积发射。这使得渲染各种彩色的体积效果成为可能；一个例子如图 11.22 所示。

```
<<RGBGridMedium Definition>>=
class RGBGridMedium {
  public:
    <<RGBGridMedium Public Type Definitions>>
    <<RGBGridMedium Public Methods>>
  private:
    <<RGBGridMedium Private Members>>
};
```

它的构造函数（此处未列出）与 #raw("GridMedium") 的类似，大部分工作是用传入的值直接初始化成员变量。与 #raw("GridMedium") 一样，介质的范围由介质空间中的包围盒和一个从介质空间到渲染空间的变换共同指定。

```
<<RGBGridMedium Private Members>>=
Bounds3f bounds;
Transform renderFromMedium;
```

发射由一个可选的 #raw("RGBIlluminantSpectrum") 值的 #raw("SampledGrid") 和一个缩放因子组合指定。如果该网格存在且缩放因子非零，则 #raw("RGBGridMedium") 将自身报告为发射性的。这会漏掉 #raw("LeGrid") 完全为零的情况，不过我们假设这种情况并不常见。

```
<<RGBGridMedium Public Methods>>=
bool IsEmissive() const { return LeGrid && LeScale > 0; }
```

```
<<RGBGridMedium Private Members>>+=
pstd::optional<SampledGrid<RGBIlluminantSpectrum>> LeGrid;
Float LeScale;
```

在一点处对介质进行采样，主要是将各种 RGB 值转换为 #raw("SampledSpectrum") 值，然后对它们进行三线性插值以求得在查找点 #raw("p") 处的值。

```
<<RGBGridMedium Public Methods>>+=
MediumProperties SamplePoint(Point3f p,
                             const SampledWavelengths &lambda) const {
    p = renderFromMedium.ApplyInverse(p);
    p = Point3f(bounds.Offset(p));
    <<Compute
sigma Subscript normal a








 and
sigma Subscript normal s








 for RGBGridMedium>>
    <<Find emitted radiance Le for RGBGridMedium>>
    return MediumProperties{sigma_a, sigma_s, &phase, Le};
}
```

与前面的 #raw("Medium") 实现一样，该介质中的相函数是全程均匀的。

```
<<RGBGridMedium Private Members>>+=
HGPhaseFunction phase;
```

吸收和散射系数使用 #raw("RGBUnboundedSpectrum") 类存储。然而，该类不支持在 #raw("SampledGrid::Lookup()") 方法中执行三线性插值所必需的算术运算。对于这种情况，#raw("SampledGrid") 允许传入一个回调函数，将内存中的值转换为支持这些运算的另一种类型。这里，实现提供了一个转换为 #raw("SampledSpectrum") 的回调，该类型既支持算术运算，也与 #raw("MediumProperties") 中要返回的类型一致。

```
<<Compute sigma Subscript normal a and sigma Subscript normal s for RGBGridMedium>>=
auto convert = [=] (RGBUnboundedSpectrum s) { return s.Sample(lambda); };
SampledSpectrum sigma_a = sigmaScale *
    (sigma_aGrid ? sigma_aGrid->Lookup(p, convert) : SampledSpectrum(1.f));
SampledSpectrum sigma_s = sigmaScale *
    (sigma_sGrid ? sigma_sGrid->Lookup(p, convert) : SampledSpectrum(1.f));
```

由于 #raw("sigmaScale") 同时作用于 $sigma_(upright(a))$ 和 $sigma_(upright(s))$，它提供了一种便捷的方式来微调介质密度，而无需更新其所有单独的 RGB 值。

```
<<RGBGridMedium Private Members>>+=
pstd::optional<SampledGrid<RGBUnboundedSpectrum>> sigma_aGrid, sigma_sGrid;
Float sigmaScale;
```

体积发射的处理方式类似，使用一个 lambda 函数将 #raw("RGBIlluminantSpectrum") 值转换为 #raw("SampledSpectrum")，以便在 #raw("Lookup()") 方法中进行三线性插值。

```
<<Find emitted radiance Le for RGBGridMedium>>=
SampledSpectrum Le(0.f);
if (LeGrid && LeScale > 0) {
    auto convert =
      [=] (RGBIlluminantSpectrum s) { return s.Sample(lambda); };
    Le = LeScale * LeGrid->Lookup(p, convert);
}
```

#raw("DDAMajorantIterator") 也为 #raw("RGBGridMedium") 提供了主控值。

```
<<RGBGridMedium Public Type Definitions>>=
using MajorantIterator = DDAMajorantIterator;
```

#raw("DDAMajorantIterator") 所使用的 #raw("MajorantGrid") 由以下片段初始化，该片段在 #raw("RGBGridMedium") 构造函数的末尾运行。

```
<<Initialize majorantGrid for RGBGridMedium>>=
for (int z = 0; z < majorantGrid.res.z; ++z)
    for (int y = 0; y < majorantGrid.res.y; ++y)
        for (int x = 0; x < majorantGrid.res.x; ++x) {
            Bounds3f bounds = majorantGrid.VoxelBounds(x, y, z);
            <<Initialize majorantGrid voxel for RGB
sigma Subscript normal a








 and
sigma Subscript normal s








>>
        }
```

在解释主量网格体素如何初始化之前，我们先讨论为什么在 #raw("rgbDensityGrid") 中存储的是 #raw("RGBUnboundedSpectrum") 值，而不是更显而易见的选择 #raw("RGB") 值。最重要的原因是，4.6.6 节中的 RGB 到光谱的转换方法并不能保证光谱分布的值始终小于等于原始 RGB 分量的最大值。因此，如果存储 RGB 并基于 RGB 值的界限来设置主量，就无法为最终计算出的 #raw("SampledSpectrum") 值提供界限。

尽管如此，有人可能会尝试存储 RGB，在初始化主量网格时将这些 RGB 值转换为光谱，然后对这些光谱求界以得到主量。这种方法同样行不通，因为当两个 RGB 值进行线性插值时，对应的 #raw("RGBUnboundedSpectrum") 并不会在两个原始 RGB 值的 #raw("RGBUnboundedSpectrum") 分布之间线性变化。

因此，#raw("RGBGridMedium") 在网格采样点处存储 #raw("RGBUnboundedSpectrum") 值，并在查询点处对其 #raw("SampledSpectrum") 值进行线性插值。采用这种方法，我们可以保证：空间某一区域内 #raw("RGBUnboundedSpectrum") 值的界限（再加上三线性插值带来的少量余量）能够为 #raw("SamplePoint()") 方法中 #raw("SampledGrid::Lookup()") 返回的采样光谱值提供界限，从而满足主量网格的要求。

为了计算主量，我们使用一个 #raw("SampledGrid") 方法，它返回其在空间某一区域上的最大值，并接受一个 lambda 函数将其底层类型转换为另一种类型——这里即 #raw("MajorantGrid") 所用的 #raw("Float")。

主量的计算方式中有一个小瑕疵：下面的代码实际上假设 $sigma_(upright(a))$ 网格与 $sigma_(upright(s))$ 网格中的值是相互独立的。虽然它计算出的主量是有效的，但无法处理诸如两者被定义为满足某个常数 $c$ 时 $sigma_(upright(s)) = c - sigma_(upright(a))$ 这类情况。此时，得到的界限会比实际可能的更宽松。

```
<<Initialize majorantGrid voxel for RGB sigma Subscript normal a and sigma Subscript normal s >>=
auto max = [] (RGBUnboundedSpectrum s) { return s.MaxValue(); };
Float maxSigma_t = (sigma_aGrid ? sigma_aGrid->MaxValue(bounds, max) : 1) +
                   (sigma_sGrid ? sigma_sGrid->MaxValue(bounds, max) : 1);
majorantGrid.Set(x, y, z, sigmaScale * maxSigma_t);
```

```
<<RGBGridMedium Private Members>>+=
MajorantGrid majorantGrid;
```

主量网格初始化完成后，#raw("SampleRay()") 方法的实现就非常简单了。（不过，参见练习 11.3，其中给出了一种可能的改进方式。）

```
<<RGBGridMedium Public Methods>>+=
DDAMajorantIterator SampleRay(Ray ray, Float raytMax,
                              const SampledWavelengths &lambda) const {
    <<Transform ray to medium’s space and compute bounds overlap>>
SampledSpectrum sigma_t(1);
    return DDAMajorantIterator(ray, tMin, tMax, &majorantGrid, sigma_t);
}
```

== 延伸阅读

van de Hulst（1980）以及 Preisendorfer（1965, 1976）所著的书籍是体积光传输的优秀入门读物。Chandrasekhar（1960）的开创性著作是另一份出色的资料，尽管其数学内容颇具挑战性。d'Eon 的著作（2016）对该主题进行了严谨的阐述，并附有该领域工作的大量参考文献。Novák 等人的报告（2018）全面综述了截至 2018 年渲染中体积光传输的研究；关于该主题的更多参考文献，另见第 14 章的“延伸阅读”部分。

Henyey–Greenstein 相函数最初由 Henyey 和 Greenstein（1941）提出。关于散射与相函数的详细讨论，以及描述球体、圆柱体和其他简单形状独立散射的相函数的推导，可参见 van de Hulst 的著作（1981）。其中还广泛讨论了 Mie 散射和 Rayleigh 散射模型。Hansen 和 Travis 的综述文章也是了解各种常用相函数的良好入门（Hansen and Travis 1974）；关于实用相函数及其相关采样技术的目录，另见 d'Eon 的著作（2016）。

虽然 Henyey–Greenstein 模型通常效果不错，但有许多介质它无法准确表示。Gkioulekas 等人（2013a）证明，对于表示许多材质中的散射，Henyey–Greenstein 瓣与 von Mises-Fisher 瓣之和比单独使用 Henyey–Greenstein 更为准确，并推导出一个二维参数空间，可对半透明外观进行直观控制。

Raab 等人的论文（2006）向图形学引入了许多用于渲染参与介质的重要采样基础构件，包括针对非均匀介质的 delta 追踪算法。Delta 追踪曾在多个领域被独立发明；关于这段历史的更多细节，可参见 Kutz 等人（2017）和 Kettunen 等人（2021）。

比率追踪算法由 Novák 等人（2014）引入图形学，不过关于该方法与中子输运领域先前已有估计量之间关系的讨论，可参见 Novák 等人（2018）。Novák 等人（2014）还提出了#emph[残余比率追踪]（residual ratio tracking），它利用介质密度的下界来解析地积分光束透射率的一部分。Kutz 等人（2017）将该方法扩展到距离采样，并引入了 Galtier 等人（2013）提出的透射率积分形式。我们对积分透射率方程（11.10）和（11.13）的推导遵循 Georgiev 等人（2019），关于这些方程与各种透射率估计量之间联系的讨论也是如此。Georgiev 等人还开发了若干额外的透射率估计量，其误差可以显著低于 #raw("pbrt") 所使用的比率追踪估计量。

Kettunen 等人（2021）最近开发了一种显著改进的透射率估计量，其误差远低于以往的方法。值得注意的是，他们的估计量实质上是均匀光线步进与一个消除偏差的校正项的组合。

对于密度变化剧烈的介质，delta 追踪可能效率低下——穿过光学稀薄的区域需要走许多小步。Danskin 和 Hanrahan（1992）提出了一种使用层次数据结构进行高效体积光线步进的技术。Szirmay-Kalos 等人（2011）提出了另一种解决该问题的方法：他们使用网格将散射体积划分为单元格，并在光线穿过各单元格时以每个单元格的主量应用 delta 追踪。这实际上就是 #raw("pbrt") 的 #raw("DDAMajorantIterator") 中所实现的方法。其中实现的网格单元格遍历算法源自 Cleary 和 Wyvill（1988），并借鉴了 Bresenham 的直线绘制算法（Bresenham 1965）。存储在网格中的介质有时会在相机的投影空间中进行制表，从而可以在靠近相机处获得更多细节，而在远处减少细节。Gamito 最近针对这种情况开发了一种 DDA 遍历算法（Gamito 2021）。

Yue 等人（2010）使用 kd 树来存储主量，它比网格更能适应空间变化的密度。在后续工作中，他们推导了一种估计空间划分效率的方法，并利用它更有效地构建空间划分（Yue et al. 2011）。

由于在光学稀薄的介质中散射样本可能很少被采到，可能需要大量样本才能达到较低误差。为解决这一问题，Villemin 等人提出增加此类介质中的采样密度（Villemin et al. 2018）。

Kulla 和 Fajardo（2012）指出，基于透射率进行采样的技术忽略了另一个重要因素：散射系数在空间中的变化。他们提出了一种方法：针对每条穿过参与介质的光线，根据沿途若干点处光束透射率与散射系数的乘积，计算一个表格化的一维采样分布。随后从该分布中抽取样本，并取得了良好的效果。

像 #raw("GridMedium") 和 #raw("RGBGridMedium") 中实现的那样使用均匀网格存储采样值，可能会消耗过多内存；对于既包含大片空白空间、又在某些区域具有精细细节的介质而言尤其如此。Museth 的 VDB 格式（2013）以及 Wrenninge（2015）描述的 Field3D 系统都解决了这一问题，二者均采用自适应层次网格来降低存储需求。#raw("pbrt") 的 #raw("NanoVDBMedium") 基于 NanoVDB（Museth，2021），后者是 VDB 的一个更轻量化的版本。

正如纹理的程序化建模是表面着色的一种有效技术一样，体积密度的程序化建模也可用于描述云、烟等外观逼真的体积对象。Perlin 和 Hoffert（1989）介绍了这一领域的早期工作，Ebert 等人（2003）的著作中有多个章节专门讨论这一主题，并提供了更多参考文献。近来，对烟雾和火焰动力学的精确物理模拟产生了极其逼真的体数据，其中包括本章使用的数据集；该领域的早期工作可参见 Fedkiw、Stam 和 Jensen（2001）。Wrenninge（2012）的著作进一步介绍了参与介质的建模，并特别关注现代故事片制作中所使用的技术。

对于通过模拟生成的介质，可能需要考虑介质随时间的变化，以纳入运动模糊的效果。Clinton 和 Elendt（2009）描述了一种实现方法，即对存储介质的网格顶点进行变形；Kulla 和 Fajardo（2012）则采用了欧拉运动模糊，其中每个网格单元还存储一个速度向量，用于根据时间移动查找点。Wrenninge 提出了一种更高效的方法，转而将每个单元中的散射属性存储为紧凑的时变函数（Wrenninge，2016）。

本章忽略了与采样和抗锯齿相关的所有问题，这些问题涉及由三维网格中的样本表示的体积密度函数；不过，这些问题应当加以考虑，尤其是当体积在屏幕上只占几个像素时。此外，我们使用简单的三角滤波器在中间位置重建密度，但由于三角滤波器并不是高质量的图像重建滤波器，出于同样的原因，这种做法也并非最优。Marschner 和 Lobb（1994）介绍了三维数据集采样与重建的理论和实践，并应用了与第 8 章类似的思想。另请参阅 Theußl、Hauser 和 Gröller（2000）的论文，其中比较了用于体积重建的多种窗函数与 sinc 函数，并讨论了如何为体积重建滤波函数推导最优参数。

Hofmann 等人（2021）指出，即使采用三线性滤波，样本重建也可能带来显著的性能开销。他们提出了#emph[随机样本滤波]：按照滤波权重所给出的概率选择单个体积样本，并展示了由此带来的性能优势。然而，如果对样本值应用非线性函数，这种方法确实会引入偏差（例如在估计透射率时就是如此）。

获取真实世界对象的体积散射属性尤其困难，因为这需要求解一个逆问题，即确定能够产生测量结果的属性值。关于获取次表面散射属性的工作，请参阅 Jensen 等人（2001b）、Goesele 等人（2004）、Narasimhan 等人（2006）和 Peers 等人（2006）。近来，Gkioulekas 等人（2013b）对多种介质进行了精确测量。Hawkins 等人（2005）开发了测量烟雾等介质属性的技术，能够实时获取测量结果。Frisvad 等人（2007）提出了解决这一问题的另一种有趣方法，他们开发了根据介质散射属性的更低层次表征来计算这些属性的方法。Frisvad 等人（2020）对该领域的工作进行了全面综述。（有关这些问题的其他方法，另请参阅第 16.3.1 节对逆向渲染技术的讨论。）

获取参与介质的体积密度变化同样极具挑战性。Fuchs 等人（2007）、Atcheson 等人（2008）和 Gu 等人（2013a）针对这一问题提出了多种方法，这些方法通常以特定方式照明介质，同时从一个或多个视角对其进行拍摄。

=== 参考文献

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Atcheson, B., I. Ihrke, W. Heidrich, A. Tevs, D. Bradley, M. Magnor, and H.-P. Seidel. 2008. Time-resolved 3d capture of non-stationary gas flows. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia)] #emph[27] (5), 132:1–9.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Bresenham, J. E. 1965. Algorithm for computer control of a digital plotter. #emph[IBM Systems Journal] #emph[4] (1), 25–30.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Chandrasekhar, S. 1960. #emph[Radiative Transfer]. New York: Dover Publications. Originally published by Oxford University Press, 1950.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Cleary, J. G., and G. Wyvill. 1988. Analysis of an algorithm for fast ray tracing using uniform space subdivision. #emph[The Visual Computer] #emph[4] (2), 65–83.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Clinton, A., and M. Elendt. 2009. Rendering volumes with microvoxels. #emph[SIGGRAPH 2009 Talks], 47:1.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[d’Eon, E. 2016. #emph[A Hitchhiker’s Guide to Multiple Scattering]. http://www.eugenedeon.com/hitchhikers.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Danskin, J., and P. Hanrahan. 1992. Fast algorithms for volume ray tracing. In #emph[1992 Workshop on Volume Visualization], 91–98.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ebert, D., F. K. Musgrave, D. Peachey, K. Perlin, and S. Worley. 2003. #emph[Texturing and Modeling: A Procedural Approach]. San Francisco: Morgan Kaufmann.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Fedkiw, R., J. Stam, and H. W. Jensen. 2001. Visual simulation of smoke. #emph[Proceedings of ACM SIGGRAPH 2001], Computer Graphics Proceedings, Annual Conference Series, 15–22.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Frisvad, J. R., S. A. Jensen, J. S. Madsen, A. Correia, L. Yang, S. K. S. Gregersen, Y. Meuret, and P.-E. Hansen. 2020. Survey of models for acquiring the optical properties of translucent materials. #emph[Computer Graphics Forum (Eurographics State of the Art Report)] #emph[39] (2), 729–55.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Frisvad, J., N. Christensen, and H. W. Jensen. 2007. Computing the scattering properties of participating media using Lorenz-Mie theory. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2007)] #emph[26] (3), 60:1–10.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Fuchs, C., T. Chen, M. Goesele, H. Theisel, and H.-P. Seidel. 2007. Density estimation for dynamic volumes. #emph[Computers and Graphics] #emph[31] (2), 205–11.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Galtier, M., S. Blanco, C. Caliot, C. Coustet, J. Dauchet, M. El Hafi, V. Eymet, R. Fournier, J. Gautrais, A. Khuong, B. Piaud, and G. Terrée. 2013. Integral formulation of null-collision Monte Carlo algorithms. #emph[Journal of Quantitative Spectroscopy and Radiative Transfer] #emph[125], 57–68.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Gamito, M. N. 2021. Ray traversal of OpenVDB frustum grids. #emph[Journal of Computer Graphics Techniques] #emph[10] (1), 49–63.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Georgiev, I., Z. Misso, T. Hachisuka, D. Nowrouzezahrai, J. Křivánek, and W. Jarosz. 2019. Integral formulations of volumetric transmittance. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia)] #emph[38] (6), 154:1–17.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Gkioulekas, I., B. Xiao, S. Zhao, E. H. Adelson, T. Zickler, and K. Bala. 2013a. Understanding the role of phase function in translucent appearance. #emph[ACM Transactions on Graphics] #emph[32] (5), 147:1–19.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Gkioulekas, I., S. Zhao, K. Bala, T. Zickler, and A. Levin. 2013b. Inverse volume rendering with material dictionaries. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia 2013)] #emph[32] (6), 162:1–13.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Goesele, M., H. Lensch, J. Lang, C. Fuchs, and H.-P. Seidel. 2004. DISCO—Acquisition of translucent objects. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2004)] #emph[23] (3), 844–53.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Gu, J., S. K. Nayar, E. Grinspun, P. N. Belhumeur, and R. Ramamoorthi. 2013a. Compressive structured light for recovering inhomogeneous participating media. #emph[IEEE Transactions on Pattern Analysis and Machine Intelligence] #emph[35] (3), 845–58.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hansen, J. E., and L. D. Travis. 1974. Light scattering in planetary atmospheres. #emph[Space Science Reviews] #emph[16], 527–610.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hawkins, T., P. Einarsson, and P. Debevec. 2005. Acquisition of time-varying participating media. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2005)] #emph[24] (3), 812–15.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Henyey, L. G., and J. L. Greenstein. 1941. Diffuse radiation in the galaxy. #emph[Astrophysical Journal] #emph[93], 70–83.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hofmann, N., J. Hasselgren, P. Clarberg, and J. Munkberg. 2021. Interactive path tracing and reconstruction of sparse volumes. #emph[Proceedings of the ACM on Computer Graphics and Interactive Techniques] #emph[4] (1), 5:1–19.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Jensen, H. W., S. R. Marschner, M. Levoy, and P. Hanrahan. 2001b. A practical model for subsurface light transport. In #emph[Proceedings of ACM SIGGRAPH 2001], Computer Graphics Proceedings, Annual Conference Series, 511–18.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kettunen, M., E. d’Eon, J. Pantaleoni, and J. Novák. 2021. An unbiased ray-marching transmittance estimator. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[40] (4), 137:1–20.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kulla, C., and M. Fajardo. 2012. Importance sampling techniques for path tracing in participating media. #emph[Computer Graphics Forum (Proceedings of the 2012 Eurographics Symposium on Rendering)] #emph[31] (4), 1519–28.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kutz, P., R. Habel, Y. K. Li, and J. Novák. 2017. Spectral and decomposition tracking for rendering heterogeneous volumes. #emph[ACM Transactions on Graphics] #emph[36] (4), 111:1–16.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Marschner, S. R., and R. J. Lobb. 1994. An evaluation of reconstruction filters for volume rendering. In #emph[Proceedings of Visualization ’94], 100–107.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Museth, K. 2013. VDB: High-resolution sparse volumes with dynamic topology. #emph[ACM Transactions on Graphics] #emph[32] (3), 27:1–22.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Museth, K. 2021. NanoVDB: A GPU-friendly and portable VDB data structure for real-time rendering and simulation. #emph[ACM SIGGRAPH 2021 Talks], 1–2.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Narasimhan, S., M. Gupta, C. Donner, R. Ramamoorthi, S. Nayar, and H. W. Jensen. 2006. Acquiring scattering properties of participating media by dilution. #emph[ACM Transactions on Graphics] #emph[25] (3), 1003–12.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Novák, J., A. Selle, and W. Jarosz. 2014. Residual ratio tracking for estimating attenuation in participating media. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia 2014)] #emph[33] (6), 179:1–11.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Novák, J., I. Georgiev, J. Hanika, and W. Jarosz. 2018. Monte Carlo methods for volumetric light transport simulation. #emph[Computer Graphics Forum (Presented at Eurographics 2018–State of the Art Report)] #emph[37] (2), 551–76.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Peers, P., K. vom Berge, W. Matusik, R. Ramamoorthi, J. Lawrence, S. Rusinkiewicz, and P. Dutré. 2006. A compact factored representation of heterogeneous subsurface scattering. #emph[ACM Transactions on Graphics] #emph[25] (3), 746–53.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Perlin, K., and E. M. Hoffert. 1989. Hypertexture. In #emph[Computer Graphics (Proceedings of SIGGRAPH ’89)], Volume 23, 253–62.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Preisendorfer, R. W. 1965. #emph[Radiative Transfer on Discrete Spaces]. Oxford: Pergamon Press.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Preisendorfer, R. W. 1976. #emph[Hydrologic Optics]. Honolulu, Hawaii: U.S. Department of Commerce, National Oceanic and Atmospheric Administration.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Raab, M., D. Seibert, and A. Keller. 2006. Unbiased global illumination with participating media. #emph[Proc. Monte Carlo and Quasi-Monte Carlo Methods 2006], 591–605.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Szirmay-Kalos, L., B. Tóth, M. Magdics. 2011. Free path sampling in high resolution inhomogeneous participating media. #emph[Computer Graphics Forum] #emph[30] (1), 85–97.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Theußl, T., H. Hauser, and E. Gröller. 2000. Mastering windows: Improving reconstruction. In #emph[Proceedings of the 2000 IEEE Symposium on Volume Visualization], 101–8. New York: ACM Press.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[van de Hulst, H. C. 1980. #emph[Multiple Light Scattering]. New York: Academic Press.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[van de Hulst, H. C. 1981. #emph[Light Scattering by Small Particles]. New York: Dover Publications. Originally published by John Wiley & Sons, 1957.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Villemin, R., M. Wrenninge, and J. Fong. 2018. Efficient unbiased rendering of thin participating media. #emph[Journal of Computer Graphics Techniques (JCGT)] #emph[7] (3), 50–65.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wrenninge, M. 2012. #emph[Production Volume Rendering: Design and Implementation]. Boca Raton, Florida: A. K. Peters/CRC Press.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wrenninge, M. 2015. Field3D. http://magnuswrenninge.com/field3d.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wrenninge, M. 2016. Efficient rendering of volumetric motion blur using temporally unstructured volumes. #emph[Journal of Computer Graphics Techniques (JCGT)] #emph[5] (1), 1–34.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Yue, Y., K. Iwasaki, B.-Y. Chen, Y. Dobashi, and T. Nishita. 2010. Unbiased, adaptive stochastic sampling for rendering inhomogeneous participating media. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia 2010)] #emph[29] (5), 177:1–7.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Yue, Y., K. Iwasaki, B.-Y. Chen, Y. Dobashi, and T. Nishita. 2011. Toward optimal space partitioning for unbiased, adaptive free path sampling of inhomogeneous participating media. #emph[Computer Graphics Forum] #emph[30] (7), 1911–19.]]

#v(0.25em)

== 习题

+ 对于复杂的体积密度，#raw("GridMedium") 和 #raw("RGBGridMedium") 类会占用相当多的内存。请确定它们在处理复杂介质密度时的内存需求，并修改其实现以减少内存使用。一种方法是利用八叉树数据结构检测密度值恒定（或相对恒定）的空间区域，并仅在密度发生变化的区域细化八叉树。另一种可能是减少记录每个密度值所需的内存，例如先计算最小密度和最大密度，然后每个密度值使用 8 位或 16 位，在二者之间进行插值。如果过度使用这两种方法中的任何一种，会出现哪些类型的误差？

+ 改进 #raw("GridMedium")，使其允许指定由任意 #raw("Spectrum") 值组成的网格来定义发射。对于黑体发射分布，你的方法比当前实现多用多少内存？当前实现在这种情况下只存储浮点温度。当提供其他光谱表示时，你的方法会使用多少内存？你能否找到减少内存使用的方法，例如检测相同的光谱并只在内存中存储一次？

+ 由 #raw("RGBGridMedium") 计算出的上界的一个缺点是它们没有考虑散射系数的光谱变化——尽管是保守的，但在系数远低于最大值的波长处，它们可能给出一个宽松的界限。在光谱渲染器中计算更紧凑的上界并不简单：在使用 RGB 颜色进行渲染的渲染器中，很容易维护一个由 RGB 值组成的上界网格来代替 #raw("Float") 值，但使用光谱渲染器时这样做更困难，原因与为什么 #raw("RGBUnboundedSpectrum") 值而非 RGB 值存储在 $sigma_(upright(a))$ 和 $sigma_(upright(s))$ 的网格中相同。（参见 \<\<Initialize #raw("majorantGrid") voxel for RGB $sigma_(upright(a))$ and $sigma_(upright(s))$\>\> 片段之前关于该主题的讨论。）研究这个问题，并开发一种能够更好地考虑散射系数光谱变化的方法，使得在调用 #raw("RGBGridMedium::SampleRay()") 时返回随波长变化的上界。例如，你可能会找到一种方法来计算 #raw("RGBUnboundedSpectrum") 值，使其约束两个或更多其他值的最大值。你的表示引入了多少开销？对于含有彩色介质的场景，由于采样效率更高，使用它时渲染时间改善了多少？

+ 使用 #raw("MajorantGrid") 的 #raw("Medium") 实现目前都为其使用固定的网格分辨率，而不管其底层介质中密度的变化量。阅读 Yue 等人（2011）的论文，并使用他们的方法自适应地选择这些分辨率。然后，用各种体积密度测量一系列网格尺寸下的性能。是否存在某些情况下不同的网格分辨率会带来显著的性能提升？考虑到他们的假设和 #raw("pbrt") 的实现，你能解释他们启发式方法设定的网格尺寸与 #raw("pbrt") 中最高效分辨率之间的任何差异吗？

+ 阅读 Wrenninge 关于用于体积运动模糊的时变密度表示的论文（2016），并在 #raw("pbrt") 中实现这一方法。一个挑战是以这种表示生成体积；你可能需要实现一个物理模拟系统来自己制作一些体积。


