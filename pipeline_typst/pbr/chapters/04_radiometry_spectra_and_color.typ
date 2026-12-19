// 4 Radiometry, Spectra, and Color
#import "../cetz_figs.typ": *
= 第 4 章 辐射度量学、光谱与颜色

为了准确描述如何表示光并对其进行采样以计算图像，我们必须先掌握一些#emph[辐射度量学]方面的背景知识——这门学科研究电磁辐射在环境中的传播。本章将首先介绍描述电磁辐射的四个关键量：通量、辐射强度、辐照度和辐射亮度。

这些辐射度量通常随波长而变化。每一种量的变化都由其#emph[光谱分布]描述——这是一种给出各个波长处光量的分布函数。（我们将交替使用#emph[光谱]一词来表示光谱分布，并用其复数形式表示多个光谱分布。）在渲染中尤其值得关注的是波长（$lambda$）大约介于 380 nm 和 780 nm 之间的电磁辐射，它们构成了人眼可见的光。#footnote[人眼可感知的完整波长范围略微超出这一区间，不过人眼在这些波长处的灵敏度要低许多个数量级。在编制光谱曲线表时，通常使用 360–830 nm 作为保守的边界。] 第 4.5 节定义了 #raw("pbrt") 中用于表示光谱分布的各种类。

光谱分布是一个纯粹的物理概念，而颜色则与人类如何感知光谱有关。波长较短的光（$lambda ≈ 400 upright("nm")$）称为偏蓝的颜色，中等波长的光（$lambda ≈ 550 upright("nm")$）称为绿色，波长较长的光（$lambda ≈ 650 upright("nm")$）称为红色。拥有准确的颜色模型有两个重要原因：第一，显示器等显示设备需要用颜色而不是光谱来描述像素值，因此将光谱准确转换为合适的颜色对于显示渲染图像十分重要。第二，场景中物体的发射和反射属性通常用颜色指定；必须将这些颜色转换为光谱，才能用于渲染。本章末尾的第 4.6 节将更详细地介绍颜色的性质，并包含 #raw("pbrt") 中颜色相关功能的实现。

== 4.1 辐射度量学

辐射度量学提供了一套用于描述光传播与反射的概念和数学工具。它是推导本书后续各章所用渲染算法的基础。有趣的是，辐射度量学最初并不是从光物理学的基本原理推导出来的，而是建立在一种将光抽象为在空间中流动的粒子的模型之上。因此，光的偏振等效应并不能自然地纳入这一框架，不过后来人们建立了辐射度量学与麦克斯韦方程组之间的联系，从而赋予了辐射度量学坚实的物理基础。

#emph[辐射传输]是对辐射能量传递过程的唯象研究。它以辐射度量学原理为基础，并在#emph[几何光学]层面上运作；在这一层面，光的宏观性质足以描述光如何与尺寸远大于其波长的物体相互作用。将波动光学模型中的现象纳入其中并不罕见，但这些结果需要用辐射传输的基本抽象概念来表达。

通过这种方式，可以描述光与尺寸和光波长大致相同的物体之间的相互作用，进而对色散和干涉等效应建模。在更精细的层面上，则需要用量子力学来描述光与原子之间的相互作用。幸运的是，解决计算机图形学中的渲染问题并不需要直接模拟量子力学原理，因此避免了这种方法难以处理的困难。

在 #raw("pbrt") 中，我们将假定几何光学足以描述光和光散射。这会引出一些关于光行为的基本假设，整个系统都将隐式地使用这些假设：

- #emph[线性：]两个输入对光学系统产生的综合效应，始终等于每个输入单独产生的效应之和。只有在涉及极高能量的物理实验中才会观察到非线性散射行为，因此这通常是一个合理的假设。

- #emph[能量守恒：]当光从表面或参与介质中散射时，散射事件产生的能量绝不会超过散射前所具有的能量。

- #emph[无偏振：]包括可见光在内的电磁辐射都是#emph[偏振]的。理解偏振的一个很好的思维类比是沿绷紧的细绳传播的振动。抖动绳子的一端会产生垂直于绳子的波并向另一端传播。然而，除了简单的线性运动之外，绷紧的绳子还可以进行其他形式的振荡：例如，运动可以是顺时针或逆时针的，轨迹可以是圆形或椭圆形。所有这些可能性在光的情形中都有类似的对应。有趣的是，若不借助专用相机或偏振太阳镜等辅助工具，人眼几乎完全无法感知光的这一额外偏振状态。因此，在 #raw("pbrt") 中，我们将采用一个常见假设：光是非偏振的——也就是说，光是具有多种不同偏振状态的波的叠加，因而只有它们的平均行为会被感知到。于是，光唯一相关的属性就是它按波长（或等价地，按频率）的分布。

- #emph[无荧光或磷光：]光在某一波长下的行为与其他波长或其他时刻的光的行为完全无关。与偏振一样，如果需要，将这些效应纳入考虑并不困难。

- #emph[稳态：]假设环境中的光已达到平衡状态，因此其辐射亮度分布不随时间变化。在真实场景中，光的这一过程几乎是瞬间完成的，所以在实践中这并不是一个限制。注意，磷光同样违反稳态假设。



采用几何光学模型最大的损失在于它与衍射和干涉效应不兼容。尽管这种不兼容是可以规避的——例如，用#emph[维格纳分布函数]（Wigner distribution function）的概念取代辐射亮度（Oh 2010, Cuypers et al. 2012）——但此类扩展超出了本书的范围。

=== 4.1.1 基本物理量

有四个辐射度量学量是渲染的核心：通量、辐照度/辐出度、强度和辐射亮度。它们都可以从能量出发，通过对时间、面积和方向依次取极限而导出。所有这些辐射度量学量通常都与波长有关，不过我们将把这一话题推迟到 4.1.3 节再讨论。

==== 能量

我们的出发点是能量，其单位是焦耳（J）。光源发射光子，每个光子具有特定的波长并携带特定的能量。所有基本的辐射度量学量实际上都是度量光子的不同方式。波长为 $lambda$ 的光子携带的能量为

#align(center)[$ Q = frac(h c, lambda) , $]

其中 $c$ 是光速，$299,472,458 upright(m) / upright(s)$，$h$ 是普朗克常数，$h ≈ 6.626 × 10^(-34) upright(m)^(2) upright("kg") / upright(s)$。

==== 通量

能量度量的是某段时间内所做的功，但在渲染中通常采用的稳态假设下，我们主要关注的是在某一瞬间对光的度量。#emph[辐射通量]（radiant flux），也称为#emph[功率]（power），是单位时间内通过某一表面或空间区域的总能量。辐射通量可以通过对单位时间内的微分能量取极限得到：

#align(center)[$ upright(Phi) = lim_(upright(Delta) t → 0) frac(upright(Delta) Q, upright(Delta) t) = frac(upright(d) Q, upright(d) t) . $]

其单位是焦耳/秒（J/s），或更常用的瓦特（W）。

例如，给定一个在一小时内发射 $Q = 200,000 upright(J)$ 能量的光源，如果这一小时内能量始终以恒定速率发射，那么我们可以求出该光源的通量为

#align(center)[$ upright(Phi) = 200,000 upright(J) / 3600 upright(s) ≈ 55.6 upright(W) . $]

反过来，若给定通量作为时间的函数，我们可以对一个时间区间积分来计算总能量：

#align(center)[$ Q = integral_(t_(0))^(t_(1)) upright(Phi) (t) upright(d) t . $]

注意，我们这里的记号稍显不严谨：除其他问题外，由于光子是离散的量子，对趋于零的微分时间取极限是没有意义的。但对于渲染而言，相对于我们感兴趣的度量而言光子数量极其庞大，因此这一细节并不会带来问题。

光源的总发射通常用通量来描述。图 4.1 展示了点光源的通量，它是通过围绕光源的假想球面的总能量来度量的。注意，图 4.1 中在两个球面上测得的通量总量是相同的——尽管通过大球面任一局部区域的能量少于小球面，但大球面更大的面积使得总通量保持不变。

#figure(
  [
#image("/figures/Radiometry__Spectra__and_Color__pha04f01.svg", width: 127.4pt)
  ],
  caption: [图 4.1：辐射通量 $upright(Phi)$ 度量的是通过某一表面或空间区域的能量。这里，点光源的通量是在围绕光源的球面上度量的。],
  numbering: none,
  gap: 8pt,
)

==== 辐照度与辐出度

任何对通量的度量都需要一个面积，以便在其上度量单位时间内的光子数。给定一个有限面积 $A$，我们可以用 $E = upright(Phi) / A$ 定义该面积上的平均功率密度。这个量要么是#emph[辐照度]（irradiance，E），即到达某一表面的通量面积密度；要么是#emph[辐出度]（radiant exitance，M），即离开某一表面的通量面积密度。这些度量的单位是 W/m$""^(2)$。（#emph[辐照度]一词有时也被用来指离开表面的通量，但为了清晰起见，我们对这两种情形使用不同的术语。）

对于图 4.1 中的点光源例子，外球面上一点的辐照度小于内球面上一点的辐照度，因为外球面的表面积更大。特别地，如果点光源向所有方向发射等量的光照，那么对于该配置下半径为 $r$ 的球面，有

#align(center)[$ E = frac(upright(Phi), 4 pi r^(2)) . $]

这一事实解释了为什么在一点处从光源接收到的能量随该点到光源距离的平方而衰减。

更一般地，我们可以通过对点 $upright(p)$ 处单位面积的微分功率取极限来定义辐照度和辐出度：

#align(center)[$ E (upright(p)) = lim_(upright(Delta) A → 0) frac(upright(Delta) upright(Phi) (upright(p)), upright(Delta) A) = frac(upright(d) upright(Phi) (upright(p)), upright(d) A) . $]

我们也可以对一个面积上的辐照度积分来求得功率：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ upright(Phi) = integral_(A) E (upright(p)) upright(d) A . $, text(size: 8.5pt)[( 4.1 )])

辐照度方程还能帮助我们理解#emph[朗伯定律]（Lambert's law）的来源，该定律指出：到达某一表面的光能量与光照方向和表面法线之间夹角的余弦成正比（图 4.2）。考虑一个面积为 $A$、通量为 $upright(Phi)$ 的光源照射某一表面。如果光垂直向下照射该表面（如图中左侧所示），那么表面上接收光照的面积 $A_(1)$ 等于 $A$。此时 $A_(1)$ 内任意一点的辐照度为

#align(center)[$ E_(1) = frac(upright(Phi), A) . $]

然而，如果光以一定角度照射表面，则表面上接收光照的面积会更大。若 $A$ 较小，则接收通量的面积 $A_(2)$ 大约为 $A / cos theta$。因此，对于 $A_(2)$ 内的点，辐照度为

#align(center)[$ E_(2) = frac(upright(Phi) cos theta, A) . $]

#figure(
  [
#fig-lambert()
  ],
  caption: [图 4.2：朗伯定律。到达某一表面的辐照度随光照入射角的余弦而变化，因为在入射角较大时，光照分布在更大的面积上。],
  numbering: none,
  gap: 8pt,
)

==== 强度

现在考虑一个发射光子的无穷小光源。如果把这个光源置于单位球心，我们就可以计算发射功率的角密度。#emph[强度]（Intensity）记作 $I$，即该量，其单位为 $upright(W) / upright("sr")$。在整个方向球上，我们有

#align(center)[$ I = frac(upright(Phi), 4 pi) , $]

但更一般地，我们感兴趣的是对一个微小的方向锥取极限：

#align(center)[$ I = lim_(upright(Delta) omega → 0) frac(upright(Delta) upright(Phi), upright(Delta) omega) = frac(upright(d) upright(Phi), upright(d) omega) . $]

照例，我们可以通过积分强度回到功率：给定作为方向函数的强度 $I (omega)$，我们可以对有限的方向集合 $upright(Omega)$ 积分来恢复功率：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ upright(Phi) = integral_(upright(Omega)) I (omega) upright(d) omega . $, text(size: 8.5pt)[( 4.2 )])

强度描述了光的方向分布，但它只对点光源才有意义。

==== 辐射亮度

最后一个也是最重要的辐射度量是#emph[辐射亮度]（radiance），$L$。辐照度和辐出度给出了某点处每微分面积的微分功率 $upright(p)$，但它们并未区分功率的方向分布。辐射亮度走出了这最后一步，它相对于立体角来度量辐照度或辐出度。其定义为

#align(center)[$ L (upright(p) , omega) = lim_(upright(Delta) omega → 0) frac(upright(Delta) E_(omega) (upright(p)), upright(Delta) omega) = frac(upright(d) E_(omega) (upright(p)), upright(d) omega) , $]

其中我们用 $E_(omega)$ 表示垂直于方向 $omega$ 的表面上的辐照度。换言之，辐射亮度并非相对于 $upright(p)$ 所在表面上入射的辐照度来度量。实际上，这种度量面积的改变相当于在辐射亮度的定义中消去了朗伯定律中的 $cos theta$ 因子。

辐射亮度是每单位面积、每单位立体角的通量密度。用通量来表示，其定义为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ L = frac(upright(d)^(2) upright(Phi), upright(d) omega upright(d) A^(⊤)) , $, text(size: 8.5pt)[( 4.3 )])

其中 $upright(d) A^(⊤)$ 是 $upright(d) A$ 在一个垂直于 $omega$ 的假想表面上的投影面积（图 4.3）。因此，它是当所关注的入射方向锥 $upright(d) omega$ 变得非常小、且表面上所关注的局部区域 $upright(d) A$ 也变得非常小时，表面处入射光度量的极限。

#figure(
  [
#image("/figures/Radiometry__Spectra__and_Color__pha04f03.svg", width: 102.1pt)
  ],
  caption: [图 4.3：辐射亮度 $L$ 定义为每单位立体角 $upright(d) omega$、每单位投影面积 $upright(d) A^(⊤)$ 的通量。],
  numbering: none,
  gap: 8pt,
)

在所有这些辐射度量中，辐射亮度将是本书剩余部分中使用最频繁的一个。直观的原因在于，从某种意义上说它是所有辐射度量中最基本的量；只要给定辐射亮度，所有其他量都可以通过对辐射亮度在面积和方向上的积分计算出来。辐射亮度的另一个良好性质是，它沿穿过真空的光线保持不变。因此它是用光线追踪来计算的一个自然量。

=== 4.1.2 入射与出射辐射亮度函数

当光与场景中的表面相互作用时，辐射亮度函数 $L$ 在表面边界处通常不连续。在最极端的完全不透明表面（例如镜子）的情况下，表面上方和下方附近的辐射亮度函数可能完全无关。

因此，在间断处取单侧极限来区分表面上方和下方的辐射亮度函数是有意义的：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ mat(delim: #none, align: #left, L^(+) (upright(p) , omega), = lim_(t → 0^(+)) L (upright(p) + t bold(n)_(upright(p)) , omega) ,; L^(-) (upright(p) , omega), = lim_(t → 0^(-)) L (upright(p) + t bold(n)_(upright(p)) , omega) ,) $, text(size: 8.5pt)[( 4.4 )])

其中 $bold(n)_(upright(p))$ 是 $upright(p)$ 处的表面法线。然而，在全书行文中始终跟踪单侧极限是不必要的繁琐。

我们更倾向于通过区分到达某点的辐射亮度（例如来自光源的照明）和离开该点的辐射亮度（例如来自表面的反射）来解决这一歧义。

考虑物体表面上的一个点 $upright(p)$。到达该点的辐射亮度存在某种分布，可以用位置和方向的函数在数学上加以描述。该函数记作 $L_(upright(i)) (upright(p) , omega)$（图 4.4）。描述该点处从表面出射的反射辐射亮度的函数记作 $L_(upright(o)) (upright(p) , omega)$。注意，在两种情况下方向向量 $omega$ 都取向为背离 $upright(p)$，但要注意有些作者采用的记号中，$omega$ 项的 $L_(upright(i))$ 是反向的，使其指向 $upright(p)$。

#figure(
  [
#image("/figures/Radiometry__Spectra__and_Color__pha04f04.svg", width: 233.8pt)
  ],
  caption: [图 4.4：(a) 入射辐射亮度函数 $L_(upright(i)) (upright(p) , omega)$ 描述了到达某点的辐射亮度作为位置和方向函数的分布。(b) 出射辐射亮度函数 $L_(upright(o)) (upright(p) , omega)$ 给出了离开该点的辐射亮度的分布。注意，对于这两个函数，$omega$ 都取向为背离表面，因此例如 $L_(upright(i)) (upright(p) , - omega)$ 给出的是到达表面另一侧（而非 $omega$ 所在那一侧）的辐射亮度。],
  numbering: none,
  gap: 8pt,
)

这些更直观的入射与出射辐射亮度函数与式 (4.4) 中的单侧极限之间存在简单的关系：

#align(center)[$ mat(delim: #none, align: #left, L_(upright(i)) (upright(p) , omega), = cases(L^(+) (upright(p) , - omega) , & omega ⋅ bold(n)_(upright(p)) > 0, L^(-) (upright(p) , - omega) , & omega ⋅ bold(n)_(upright(p)) < 0); L_(upright(o)) (upright(p) , omega), = cases(L^(+) (upright(p) , omega) , & omega ⋅ bold(n)_(upright(p)) > 0, L^(-) (upright(p) , omega) , & omega ⋅ bold(n)_(upright(p)) < 0 .)) $]

在本书中，我们将使用入射与出射辐射亮度函数的概念来解决边界处辐射亮度函数的歧义。

另一个需要记住的性质是，在没有表面的空间点（即自由空间中），$L$ 是连续的，因此 $L^(+) = L^(-)$，这意味着

#align(center)[$ L_(upright(o)) (upright(p) , omega) = L_(upright(i)) (upright(p) , - omega) = L (upright(p) , omega) . $]

换言之，$L_(upright(i))$ 与 $L_(upright(o))$ 仅相差一个方向反转。

=== 4.1.3 辐射度量的光谱分布

到目前为止，所有辐射度量的定义都没有考虑其在波长上分布的变化。因此它们实际上是依赖于波长的量在某个（未指明的）所关注波长范围上的积分。正如我们能够用其他量的极限来定义各种辐射度量一样，我们也可以通过对小波长范围取极限来定义它们的光谱变体。

例如，我们可以把#emph[光谱辐射亮度]（spectral radiance）$L_(lambda)$ 定义为辐射亮度在无穷小波长区间 $upright(Delta) lambda$ 上的极限：

#align(center)[$ L_(lambda) = lim_(upright(Delta) lambda → 0) frac(upright(Delta) L, upright(Delta) lambda) = frac(upright(d) L, upright(d) lambda) . $]

反过来，辐射亮度可以通过对光谱辐射亮度在一个波长范围上积分得到：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ L = integral_(lambda_(0))^(lambda_(1)) L_(lambda) (lambda) upright(d) lambda . $, text(size: 8.5pt)[( 4.5 )])

其他辐射度量的定义与此类似。所有这些光谱变体的单位中都多出一个 1/m 因子。

=== 4.1.4 亮度与光度学

所有辐射度量，如通量、辐射亮度等，都有对应的光度学度量。#emph[光度学]（photometry）是从人类视觉系统感知的角度研究可见电磁辐射的学科。每种光谱辐射度量都可以通过对照光谱响应曲线 $V (lambda)$ 积分而转换为对应的光度学量，该曲线描述了人眼对各种波长的相对敏感度。#footnote[光谱响应曲线模型基于在正常照明的室内环境中进行的实验。由于在黑暗环境中对颜色的敏感度会下降，它并不能很好地建模人类视觉系统在所有光照情况下的响应。尽管如此，它仍构成了亮度及其他相关光度学性质定义的基础。]

#emph[亮度]（luminance）度量一个光谱功率分布在人类观察者看来有多亮。例如，亮度解释了这样一个事实：在绿色波长上具有特定能量的光谱分布，对人眼而言会比在蓝色上具有相同能量的光谱分布显得更亮。

我们将把亮度记作 $Y$；它与光谱辐射亮度的关系为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ Y = integral_(lambda) L_(lambda) (lambda) V (lambda) upright(d) lambda . $, text(size: 8.5pt)[( 4.6 )])

亮度与光谱响应曲线 $V (lambda)$ 密切相关，后者将在第 4.6.1 节中介绍。

亮度的单位是坎德拉每平方米（$upright("cd") / upright(m)^(2)$），其中坎德拉是辐射强度在光度学中的对应量。表 4.1 给出了一些有代表性的亮度值。

#figure(
  [
#text(size: 8.5pt)[
#table(
  columns: (1fr, 1fr,),
  align: (left + horizon,)*2,
  inset: 4pt,
  stroke: 0.4pt + luma(180),
  table.header([#strong[条件]], [#strong[亮度（cd/m$""^(2)$，或尼特）]]),
  [地平线处的太阳], [600,000],
  [60 瓦白炽灯泡], [120,000],
  [晴朗天空], [8,000],
  [典型办公室], [100–1,000],
  [典型计算机显示器], [1–100],
  [街道照明], [1–10],
  [阴天月光], [0.25],
)
]
  ],
  caption: [表 4.1：若干照明条件下的典型亮度值。],
  numbering: none,
  gap: 8pt,
)

本章介绍的所有其他辐射度量在光度学中都有对应的量；它们汇总在表 4.2 中。#footnote[各种光度学量的名称都相当特别；Jim Kajiya 对这种略显混乱的状况作了精辟的总结：“因此，1 尼特等于每球面度 1 勒克斯，等于每平方米 1 坎德拉，也等于每平方米每球面度 1 流明。明白了吗？”]

#figure(
  [
#text(size: 8.5pt)[
#table(
  columns: (1fr, 1fr, 1fr, 1fr,),
  align: (left + horizon,)*4,
  inset: 4pt,
  stroke: 0.4pt + luma(180),
  table.header([#strong[辐射度量]], [#strong[单位]], [#strong[光度量]], [#strong[单位]]),
  [辐射能], [焦耳（$upright(J)$）], [光能], [塔耳博特（$upright(T)$）],
  [辐射通量], [瓦特（$upright(W)$）], [光通量], [流明（$upright("lm")$）],
  [辐射强度], [$upright(W) / upright("sr")$], [发光强度], [$upright("lm") / upright("sr")$ = 坎德拉（$upright("cd")$）],
  [辐照度], [$upright(W) / upright(m)^(2)$], [光照度], [$upright("lm") / upright(m)^(2)$ = 勒克斯 ($upright("lx")$)],
  [辐射亮度], [$upright(W) / (upright(m)^(2) upright("sr"))$], [亮度], [$upright("lm") / (upright(m)^(2) upright("sr")) = upright("cd") / upright(m)^(2) = upright("nit")$],
)
]
  ],
  caption: [表 4.2：辐射度量及其光度学对应量。],
  numbering: none,
  gap: 8pt,
)

== 4.2 处理辐射度量积分

渲染中的一项常见任务是计算辐射度量的积分。本节将介绍一些能让这一工作更轻松的技巧。为了说明这些技术的用法，我们以计算某一点处的辐照度为例。在表面法线为 $bold(n)$ 的点 $upright(p)$ 处，由一组方向 $upright(Omega)$ 上的辐射亮度所产生的辐照度为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ E (upright(p) , bold(n)) = integral_(upright(Omega)) L_(upright(i)) (upright(p) , omega) abs(cos theta) upright(d) omega , $, text(size: 8.5pt)[( 4.7 )])

其中 $L_(upright(i)) (upright(p) , omega)$ 是入射辐射亮度函数（图 4.5），被积函数中的 $cos theta$ 因子来自辐射亮度定义中的 $upright(d) A^(⊤)$ 因子。$theta$ 是 $omega$ 与表面法线 $bold(n)$ 之间的夹角。辐照度通常是围绕给定表面法线 $bold(n)$ 的半球方向集 $cal(H)^(2) (bold(n))$ 来计算的。

#figure(
  [
#image("/figures/Radiometry__Spectra__and_Color__pha04f05.svg", width: 198.6pt)
  ],
  caption: [图 4.5：点 $upright(p)$ 处的辐照度由辐射亮度与入射方向余弦的乘积在该点上方整个上半球上的积分给出。],
  numbering: none,
  gap: 8pt,
)

式 (4.7) 中的积分是关于半球上的立体角的，测度 $upright(d) omega$ 对应于单位半球上的表面面积。（回顾 3.8.1 节中立体角的定义。）

=== 4.2.1 对投影立体角的积分

辐射度量积分中的各种余弦因子常常会干扰对积分所表达内容的理解。这个问题可以通过使用#emph[投影立体角]而非立体角来度量被积对象所张的面积来避免。一个对象所张的投影立体角的确定方式是：先像立体角那样把对象投影到单位球上，然后再把得到的形状投影到垂直于表面法线的单位圆盘上（图 4.6）。关于余弦加权立体角的半球方向积分可以改写为关于投影立体角的积分。

#figure(
  [
#image("/figures/Radiometry__Spectra__and_Color__pha04f06.svg", width: 230.9pt)
  ],
  caption: [图 4.6：一个对象所张的投影立体角就是它所张的余弦加权立体角。其计算方法是：先求出该对象的立体角，再将其投影到垂直于表面法线的平面上，并测量其在该平面上的面积。因此，投影立体角取决于测量它时所用的表面法线，因为法线决定了投影平面的方向。],
  numbering: none,
  gap: 8pt,
)

投影立体角测度与立体角测度之间的关系为

#align(center)[$ upright(d) omega^(⊤) = abs(cos theta) upright(d) omega , $]

因此，由辐射亮度求半球上辐照度的积分可以更简洁地写为

#align(center)[$ E (upright(p) , bold(n)) = integral_(cal(H)^(2) (bold(n))) L_(upright(i)) (upright(p) , omega) upright(d) omega^(⊤) . $]

在本书的其余部分，我们将以立体角而非投影立体角的形式来书写关于方向的积分。但在其他资料中可能会使用投影立体角，因此始终要注意被积函数的实际测度。

=== 4.2.2 对球坐标的积分

利用式 (3.7) 将关于立体角的积分转换为关于球坐标 $(theta , phi.alt)$ 的积分通常很方便。为了把立体角积分转换为关于 $(theta , phi.alt)$ 的积分，我们需要能够表达一组方向 $upright(d) omega$ 的微分面积与一对 $(theta , phi.alt)$ 的微分面积之间的关系（图 4.7）。单位球面上的微分面积 $upright(d) omega$ 是其各边微分长度的乘积，即 $sin theta upright(d) phi.alt$ 和 $upright(d) theta$。因此，

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ upright(d) omega = sin theta upright(d) theta upright(d) phi.alt . $, text(size: 8.5pt)[( 4.8 )])

（这个结果也可以用 2.4.1 节的多维变换方法推导出来。）

#figure(
  [
#image("/figures/Radiometry__Spectra__and_Color__pha04f07.svg", width: 230.9pt)
  ],
  caption: [图 4.7：一个微分立体角所张的微分面积 $upright(d) omega$ 是两条边 $sin theta upright(d) phi.alt$ 和 $upright(d) theta$ 的微分长度的乘积。所得的关系式 $upright(d) omega = sin theta upright(d) theta upright(d) phi.alt$ 是在立体角积分与球坐标角积分之间相互转换的关键。],
  numbering: none,
  gap: 8pt,
)

由此可以看到，半球上的辐照度积分，即取 $upright(Omega) = cal(H)^(2) (bold(n))$ 时的式 (4.7)，可以等价地写为

#align(center)[$ E (upright(p) , bold(n)) = integral_(0)^(2 pi) integral_(0)^(pi / 2) L_(upright(i)) (upright(p) , theta , phi.alt) cos theta sin theta upright(d) theta upright(d) phi.alt . $]

如果来自所有方向的辐射亮度都相同，该方程可简化为 $E = pi L_(upright(i))$。

=== 4.2.3 对面积的积分

最后一种有用的变换是把关于方向的积分转换为关于面积的积分。再次考虑式 (4.7) 中的辐照度积分，假设存在一个具有恒定出射辐射亮度的四边形，我们想计算它在点 $upright(p)$ 处产生的辐照度。以方向 $omega$ 或球坐标 $(theta , phi.alt)$ 的积分来计算这个值通常并不直接，因为给定一个具体方向后，判断该四边形在该方向上是否可见（即是否为 $(theta , phi.alt)$）并非易事。而以四边形面积的积分来计算辐照度则容易得多。

表面上的微分面积 $upright(d) A$ 与从点 $upright(p)$ 看去的微分立体角之间的关系为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ upright(d) omega = frac(upright(d) A cos theta, r^(2)) , $, text(size: 8.5pt)[( 4.9 )])

其中 $theta$ 是 $upright(d) A$ 的表面法线与指向 $upright(p)$ 的向量之间的夹角，$r$ 是从 $upright(p)$ 到 $upright(d) A$ 的距离（图 4.8）。我们在此不推导这个结果，但可以直观地理解它：如果 $upright(d) A$ 与 $upright(p)$ 相距为 1，且恰好定向为垂直于 $upright(d) omega$，那么 $upright(d) omega = upright(d) A$、$theta = 0$，式 (4.9) 成立。当 $upright(d) A$ 离 $upright(p)$ 更远，或旋转到与 $upright(d) omega$ 的方向不对齐时，$r^(2)$ 和 $cos theta$ 因子会相应地补偿，从而减小 $upright(d) omega$。

#figure(
  [
#image("/figures/Radiometry__Spectra__and_Color__pha04f08.svg", width: 230.9pt)
  ],
  caption: [图 4.8：微分面积 $upright(d) A$ 所张的微分立体角 $upright(d) omega$ 等于 $upright(d) A cos theta / r^(2)$，其中 $theta$ 是 $upright(d) A$ 的表面法线与指向点 $upright(p)$ 的向量之间的夹角，$r$ 是从 $upright(p)$ 到 $upright(d) A$ 的距离。],
  numbering: none,
  gap: 8pt,
)

因此，我们可以把该四边形光源的辐照度积分写为

#align(center)[$ E (upright(p) , bold(n)) = integral_(A) L cos theta_(upright(i)) frac(cos theta_(upright(o)) upright(d) A, r^(2)) , $]

其中 $L$ 是四边形表面发出的辐射亮度，$theta_(upright(i))$ 是 $upright(p)$ 处的表面法线与从 $upright(p)$ 指向光源上点 $upright(p)'$ 的方向之间的夹角，$theta_(upright(o))$ 是光源上 $upright(p)'$ 处的表面法线与从 $upright(p)'$ 指向 $upright(p)$ 的方向之间的夹角（图 4.9）。

#figure(
  [
#image("/figures/Radiometry__Spectra__and_Color__pha04f09.svg", width: 230.9pt)
  ],
  caption: [图 4.9：要计算四边形光源在点 $upright(p)$ 处产生的辐照度，对光源的表面积进行积分要比对它所张的不规则方向集进行积分更容易。式 (4.9) 给出的立体角与面积之间的关系让我们可以在这两种方法之间来回转换。],
  numbering: none,
  gap: 8pt,
)

== 4.3 表面反射

当光入射到表面上时，表面会散射光，把其中一部分反射回环境中。要为这种反射建模，需要描述两个主要效应：反射光的光谱分布和方向分布。例如，柠檬皮主要吸收蓝色波长的光，但反射大部分红色和绿色波长的光。因此，当它被白光照射时，呈现黄色。无论从哪个方向观察，它的颜色都基本相同，尽管在某些方向上可以看到高光——一个比黄色更偏白的较亮区域。相比之下，镜子上某一点反射的光几乎完全取决于观察方向。在镜面上的固定点，随着观察角度的变化，镜中反射的物体也随之改变。

半透明表面的反射更为复杂；从皮肤、叶片到蜡和液体等多种材料都会表现出#emph[次表面光传输]，即光从表面某一点进入后，会在相隔一定距离的另一点射出。（例如，用手电筒照口腔时，脸颊会亮起来，这是因为从脸颊内侧进入的光穿过皮肤后从面部射出。）

描述这些光反射机制有两种抽象：BRDF 和 BSSRDF，分别在第 4.3.1 节和第 4.3.2 节中介绍。BRDF 描述表面上一点处的反射，并忽略次表面光传输的影响。对于这种传输机制影响不显著的材料，这一简化引入的误差很小，还能使渲染算法的实现高效得多。BSSRDF 是 BRDF 的推广，用于描述半透明材料光反射这一更一般的情形。

=== 4.3.1 BRDF 与 BTDF

#emph[双向反射分布函数]（BRDF）提供了一种描述表面反射的形式化方法。考虑图 4.10 中的情形：我们想知道，由于沿方向 $omega_(upright(i)) , L_(upright(i)) (upright(p) , omega_(upright(i)))$ 入射的辐射亮度，有多少辐射亮度沿方向 $omega_(upright(o))$ 离开表面并到达观察者 $L_(upright(o)) (upright(p) , omega_(upright(o)))$。（在考虑表面某一点处的光散射时，#raw("pbrt") 采用的约定是：$omega_(upright(i))$ 表示所关注量——本例中为辐射亮度——到达的方向，而不是 #raw("Integrator") 到达表面的方向。）

#figure(
  [
#image("/figures/Radiometry__Spectra__and_Color__pha04f10.svg", width: 210.7pt)
  ],
  caption: [图 4.10：BRDF。双向反射分布函数是一个定义在方向对 $omega_(upright(i))$ 和 $omega_(upright(o))$ 上的四维函数，用于描述沿 $omega_(upright(i))$ 入射的光有多少被表面散射到方向 $omega_(upright(o))$。],
  numbering: none,
  gap: 8pt,
)

如果将方向 $omega_(upright(i))$ 视为一个微分方向锥，则 $upright(p)$ 处的微分辐照度为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ upright(d) E (upright(p) , omega_(upright(i))) = L_(upright(i)) (upright(p) , omega_(upright(i))) cos theta_(upright(i)) upright(d) omega_(upright(i)) . $, text(size: 8.5pt)[( 4.10 )])

在该辐照度作用下，会有一个微分的辐射亮度沿方向 $omega_(upright(o))$ 被反射。由于几何光学中的线性假设，反射的微分辐射亮度与辐照度成正比

#align(center)[$ upright(d) L_(upright(o)) (upright(p) , omega_(upright(o))) ∝ upright(d) E (upright(p) , omega_(upright(i))) . $]

这个比例常数定义了该表面在特定方向对 $omega_(upright(i))$ 和 $omega_(upright(o))$ 下的 BRDF $f_(upright(r))$：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ f_(upright(r)) (upright(p) , omega_(upright(o)) , omega_(upright(i))) = frac(upright(d) L_(upright(o)) (upright(p) , omega_(upright(o))), upright(d) E (upright(p) , omega_(upright(i)))) = frac(upright(d) L_(upright(o)) (upright(p) , omega_(upright(o))), L_(upright(i)) (upright(p) , omega_(upright(i))) cos theta_(upright(i)) upright(d) omega_(upright(i))) . $, text(size: 8.5pt)[( 4.11 )])

光谱 BRDF 是用光谱辐射亮度代替辐射亮度来定义的。

基于物理的 BRDF 具有两个重要性质：

+ #emph[互易性：]对于所有方向对 $omega_(upright(i))$ 和 $omega_(upright(o))$，都有 $f_(upright(r)) (upright(p) , omega_(upright(i)) , omega_(upright(o))) = f_(upright(r)) (upright(p) , omega_(upright(o)) , omega_(upright(i)))$。

+ #emph[能量守恒：]反射光的总能量小于或等于入射光的能量。对于所有方向 $omega_(upright(o))$，


  #align(center)[$ integral_(cal(H)^(2) (bold(n))) f_(upright(r)) (upright(p) , omega_(upright(o)) , omega') cos theta' upright(d) omega' ≤ 1 . $]



注意，BRDF 在方向对 $omega_(upright(i))$ 和 $omega_(upright(o))$ 上的取值#emph[并不]一定小于 1；只有它的积分才受到这一归一化约束。

有两个基于 BRDF 的量偶尔会很有用。第一个是#emph[半球-方向反射率]，它是一个二维函数，给出半球上恒定照明在某一特定方向上产生的总反射；等价地，它也给出某一特定方向入射的光在整个半球上产生的总反射。#footnote[这两个量之所以相等，是由于反射函数具有互易性。] 其定义为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ rho_(upright("hd")) (omega_(upright(o))) = integral_(cal(H)^(2) (bold(n))) f_(upright(r)) (upright(p) , omega_(upright(o)) , omega_(upright(i))) abs(cos theta_(upright(i))) upright(d) omega_(upright(i)) . $, text(size: 8.5pt)[( 4.12 )])

BRDF 的#emph[半球-半球反射率]记作 $rho_(upright("hh"))$，它给出当入射光在所有方向上都相同时，表面所反射的入射光比例。其定义为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ rho_(upright("hh")) = frac(1, pi) integral_(cal(H)^(2) (bold(n))) integral_(cal(H)^(2) (bold(n))) f_(upright(r)) (upright(p) , omega_(upright(o)) , omega_(upright(i))) abs(cos theta_(upright(o)) cos theta_(upright(i))) upright(d) omega_(upright(o)) upright(d) omega_(upright(i)) . $, text(size: 8.5pt)[( 4.13 )])

表面的#emph[双向透射分布函数]（BTDF）描述透射光的分布，可以用与 BRDF 类似的方式定义。BTDF 通常记作 $f_(upright(t)) (upright(p) , omega_(upright(o)) , omega_(upright(i)))$，其中 $omega_(upright(i))$ 和 $omega_(upright(o))$ 位于 $upright(p)$ 周围相对的两个半球内。值得注意的是，BTDF 并不满足上文定义的互易性；我们将在第 9.5.2 节详细讨论这一问题。

为便于在公式中表示，我们将 BRDF 和 BTDF 合称为 $f (upright(p) , omega_(upright(o)) , omega_(upright(i)))$，并称之为#emph[双向散射分布函数]（BSDF）。第 9 章将专门介绍多种对渲染有用的 BSDF。

根据 BSDF 的定义，我们有

#align(center)[$ upright(d) L_(upright(o)) (upright(p) , omega_(upright(o))) = f (upright(p) , omega_(upright(o)) , omega_(upright(i))) L_(upright(i)) (upright(p) , omega_(upright(i))) abs(cos theta_(upright(i))) upright(d) omega_(upright(i)) . $]

这里给 $cos theta_(upright(i))$ 因子加上了绝对值。这样做是因为 #raw("pbrt") 中的表面法线不会被重新定向到与 $omega_(upright(i))$ 位于表面的同一侧（许多其他渲染系统会这样做，但我们发现，保留它们由 #raw("Shape") 给出的自然朝向更有用）。这使得在系统的其他地方更容易一致地应用诸如“表面法线假定指向表面外部”之类的约定。因此，对这类 $cos theta$ 因子取绝对值可以确保计算出所需的量。

我们可以在 $upright(p)$ 周围的入射方向球面上对该方程积分，从而计算来自所有方向、$upright(p)$ 处的入射照明在方向 $omega_(upright(o))$ 上产生的出射辐射亮度：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ L_(upright(o)) (upright(p) , omega_(upright(o))) = integral_(cal(S)^(2)) f (upright(p) , omega_(upright(o)) , omega_(upright(i))) L_(upright(i)) (upright(p) , omega_(upright(i))) abs(cos theta_(upright(i))) upright(d) omega_(upright(i)) . $, text(size: 8.5pt)[( 4.14 )])

这是渲染中的一个基本方程；它描述了表面上一点处的入射光分布如何根据表面的散射性质转化为出射光分布。当积分域为整个球面 $cal(S)^(2)$（如本例）时，它通常称为#emph[散射方程]；当仅对上半球 $cal(H)^(2) (bold(n))$ 积分时，则称为#emph[反射方程]。第 13 章至第 15 章中的积分例程有一项关键任务，就是在场景表面的各点处计算这个积分。

=== 4.3.2 BSSRDF

#emph[双向散射表面反射分布函数]（BSSRDF）是描述表现出次表面光传输的材料散射特性的形式化方法。它是一个分布函数 $S (upright(p)_(upright(o)) , omega_(upright(o)) , upright(p)_(upright(i)) , omega_(upright(i)))$，描述点 $upright(p)_(upright(o))$ 处沿方向 $omega_(upright(o))$ 出射的微分辐射亮度与点 $upright(p)_(upright(i))$ 处来自方向 $omega_(upright(i))$ 的入射微分通量之比（图 4.11）：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ S (upright(p)_(upright(o)) , omega_(upright(o)) , upright(p)_(upright(i)) , omega_(upright(i))) = frac(upright(d) L_(upright(o)) (upright(p)_(upright(o)) , omega_(upright(o))), upright(d) upright(Phi) (upright(p)_(upright(i)) , omega_(upright(i)))) . $, text(size: 8.5pt)[( 4.15 )])

#figure(
  [
#image("/figures/Radiometry__Spectra__and_Color__pha04f11.svg", width: 217.0pt)
  ],
  caption: [图 4.11：双向散射表面反射分布函数将 BSDF 推广到光从进入点以外的其他位置离开表面的情形。它的计算通常比 BSDF 更困难，尽管次表面光传输对许多现实世界物体的外观有着重要贡献。],
  numbering: none,
  gap: 8pt,
)

将散射方程推广到 BSSRDF 时，需要同时对表面积#emph[和]入射方向积分，从而把二维散射方程 (4.14) 变为四维积分。

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ L_(upright(o)) (upright(p)_(upright(o)) , omega_(upright(o))) = integral_(A) integral_(cal(H)^(2) (bold(n))) S (upright(p)_(upright(o)) , omega_(upright(o)) , upright(p)_(upright(i)) , omega_(upright(i))) L_(upright(i)) (upright(p)_(upright(i)) , omega_(upright(i))) abs(cos theta_(upright(i))) upright(d) omega_(upright(i)) upright(d) A . $, text(size: 8.5pt)[( 4.16 )])

由于多了两个需要积分的维度，在渲染算法中处理它比处理方程 (4.14) 更加复杂。不过，随着点 $upright(p)_(upright(i))$ 与 $upright(p)_(upright(o))$ 之间的距离增大，$S$ 的值通常会减小。这一事实对次表面散射算法的实现有很大帮助。

表面之下的光传输与参与介质中的体积光传输遵循相同的原理，并由传输方程描述，该方程将在 14.1 节中介绍。因此，次表面散射与云和烟中的光散射基于相同的效应——只是尺度更小。

== 4.4 光发射

温度高于绝对零度的物体，其原子处于运动之中。而正如麦克斯韦方程组所描述的，带有电荷的原子粒子的运动会使物体在一定波长范围内发射电磁辐射。我们很快会看到，在室温下，大部分发射位于红外频率；物体需要达到更高的温度，才能在可见光频率上发射出有意义的电磁辐射量。

人们发明了许多不同类型的光源来将能量转换为发射的电磁辐射。发光的物体被称为#emph[灯]或#emph[施照体]，不过我们避免使用后一种术语，因为我们通常用“施照体”来指代发射的光谱分布（4.4.2 节）。灯安装在#emph[灯具]中，灯具包括固定和保护光源的所有物体，以及诸如反射器或漫射器等用于塑造光分布的物体。

了解发射所涉及的一些物理过程，有助于在渲染中准确地建模光源。目前广泛使用的相应类型灯具有：

- 白炽灯（钨丝灯）有一根细小的钨丝。电流流过钨丝使其发热，进而使其发射电磁辐射，其波长分布取决于钨丝的温度。通常会使用磨砂玻璃外壳，将发射扩散到比钨丝更大的面积上，并吸收部分产生的波长，以获得所需的按波长分布的发射。对于白炽灯，很大一部分发射功率位于红外波段，这意味着灯消耗的很大一部分能量转化为了热量而非光。

- 卤素灯同样有钨丝，但其周围的外壳中充有卤素气体。随着时间推移，白炽灯的钨丝在受热时会部分蒸发；卤素气体能使蒸发的钨回到钨丝上，从而延长灯的寿命。由于蒸发的钨回到了钨丝上，它不会附着在灯泡表面（普通白炽灯泡中会如此），这也防止了灯泡变暗。

- 气体放电灯让电流通过氢、氖、氩或气化的金属气体，从而使其发射出特定波长的光，这些波长取决于气体中的特定原子。（所选的气体原子在无用的红外频率上发射的电磁辐射相对较少。）由于更宽的波长光谱通常在视觉上比所选原子直接产生的波长更理想，因此常在灯泡内壁涂覆荧光涂层，将发射的波长转换为更宽的范围。（荧光涂层还通过将紫外波长转换为可见波长来提高效率。）

- LED 灯基于电致发光：它们使用因电流通过而发射光子的材料。



对于所有这些光源，其底层物理过程都是电子与原子碰撞，将原子的外层电子推到更高的能级。当这样的电子回到较低能级时，就会发射一个光子。还有许多其他有趣的光产生过程，包括化学发光（如荧光棒中所见）和生物发光——生物发光是化学发光的一种形式，见于萤火虫。虽然它们本身就很有趣，但我们在此不再进一步讨论其机制。

#emph[发光效能]衡量光源将功率转换为可见照明的有效程度，它考虑了这样一个事实：对于人类观察者而言，非可见波长上的发射几乎没有价值。有趣的是，它是光度量（发射的光通量）与辐射量（光源消耗的总功率，或其在所有波长上发射的总功率，以通量度量）之比：

#align(center)[$ frac(integral upright(Phi)_(upright(e)) (lambda) V (lambda) upright(d) lambda, integral upright(Phi)_(upright(i)) (lambda) upright(d) lambda) , $]

其中 $V (lambda)$ 是 4.1.4 节中介绍的光谱响应曲线。

发光效能的单位是流明每瓦。如果 $upright(Phi)_(upright(i))$ 是光源消耗的功率（而非发射功率），那么发光效能还包含了光源将功率转换为电磁辐射的有效程度的度量。发光效能也可以定义为表面上某一点的发光出射度（辐出度的光度学对应量）与辐照度之比，或者定义为表面上某一点在特定方向的出射亮度与辐射亮度之比。

典型的白炽钨丝灯泡的发光效能约为 $15 upright("lm") / upright(W)$。它可能达到的最大值是 683，对应于一个把所有光都发射在 $lambda = 555 upright("nm")$（即 $V (lambda)$ 函数的峰值）处的完美高效光源。（虽然这样的光效能很高，但对人类观察者来说未必令人愉悦。）

=== 4.4.1 黑体发射体

#emph[黑体]是一种完美的发射体：它以物理上可能的最高效率将功率转换为电磁辐射。虽然真正的黑体在物理上无法实现，但一些发射体表现出接近黑体的行为。黑体还有一个有用的闭式表达式，描述其按波长分布的发射随温度的变化，这对于建模非黑体发射体很有用。

黑体之所以得名，是因为它完全吸收所有入射功率，不反射任何一部分。直观地说，完美吸收体同时也是完美发射体的原因在于：吸收是发射的逆操作。因此，如果时间倒流，所有被完美吸收的功率都会以完美的效率重新发射出来。

#emph[普朗克定律]给出了黑体发射的辐射亮度作为波长 $lambda$ 和以开尔文为单位的温度 $T$ 的函数：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ L_(upright(e)) (lambda , T) = frac(2 h c^(2), lambda^(5) (upright(e)^(h c / lambda k_(b) T) - 1)) , $, text(size: 8.5pt)[( 4.17 )])

其中 $c$ 是光在介质中的速度（真空中为 $299,792,458 upright(m) / upright(s)$），$h$ 是普朗克常数，$6.62606957 × 10^(-34) upright(J) upright(s)$，$k_(b)$ 是玻尔兹曼常数，$1.3806488 × 10^(-23) upright(J) / upright(K)$，其中开尔文（K）是温度的单位。黑体发射体是完全漫反射的；它们在所有方向上均匀地发射辐射亮度。

图 4.12 绘出了黑体在若干温度下的发射辐射亮度分布。

#figure(
  [
#image("/figures/Radiometry__Spectra__and_Color__pha04f12.svg", width: 236.4pt)
  ],
  caption: [图 4.12：由公式（4.17）给出的若干温度下黑体辐射体的发射辐射亮度随波长变化的曲线。注意，随着温度升高，发射光中落入可见光频率范围（约为 380 nm–780 nm）的部分增多，并且光谱分布由偏红色向偏蓝色移动。如公式（4.19）中的斯特藩–玻尔兹曼定律所述，发射能量总量会随温度升高而迅速增加。],
  numbering: none,
  gap: 8pt,
)

#raw("Blackbody()") 函数计算给定温度 #raw("T")（单位为开尔文）和给定波长 #raw("lambda") 下的发射辐射亮度。

```
<<Spectrum Function Declarations>>=
Float Blackbody(Float lambda, Float T) {
    if (T <= 0) return 0;
    const Float c = 299792458.f;
    const Float h = 6.62606957e-34f;
    const Float kb = 1.3806488e-23f;
    <<Return emitted radiance for blackbody at wavelength lambda>>
}
```

传给 #raw("Blackbody()") 的波长以 nm 为单位，但公式（4.17）中的常量以米为单位。因此，必须先乘以 $10^(-9)$，将波长转换为米。

```
<<Return emitted radiance for blackbody at wavelength lambda>>=
Float l = lambda * 1e-9f;
Float Le = (2 * h * c * c) /
    (Pow<5>(l) * (FastExp((h * c) / (l * kb * T)) - 1));
return Le;
```

非黑体的发射由#emph[基尔霍夫定律]描述。该定律指出，在任意频率处，发射辐射亮度分布等于理想黑体在该频率处的发射量，乘以物体在该频率处吸收的入射辐射亮度比例。（这一关系源于物体处于热平衡状态的假设。）被吸收的辐射亮度比例等于 1 减去反射量，因此发射辐射亮度为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ L'_(upright(e)) (T , omega , lambda) = L_(upright(e)) (T , lambda) (1 - rho_(upright("hd")) (omega)) , $, text(size: 8.5pt)[( 4.18 )])

其中，$L_(upright(e)) (T , lambda)$ 是由公式（4.17）中的普朗克定律给出的发射辐射亮度，$rho_(upright("hd")) (omega)$ 是公式（4.12）中的半球-方向反射率。

#emph[斯特藩–玻尔兹曼定律]给出了黑体辐射体在点 $upright(p)$ 处的辐出度（回想一下，它就是出射辐照度）：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ M (upright(p)) = sigma T^(4) , $, text(size: 8.5pt)[( 4.19 )])

其中，$sigma$ 是斯特藩–玻尔兹曼常数，$5.67032 × 10^(-8) upright(W) upright(m)^(-2) upright(K)^(-4)$。注意，所有频率上的总发射量增长得非常快，其增长率为 $T^(4)$。因此，将黑体辐射体的温度翻倍，会使其发射的总能量增加 16 倍。

黑体发射分布通过#emph[色温]这一概念，为描述非黑体辐射体的发射特性提供了有用的度量。如果某个辐射体的发射光谱分布形状与某一温度下的黑体分布相似，就可以说该辐射体具有相应的色温。求色温的一种方法是取光的发射强度最高处的波长，再利用#emph[维恩位移定律]求出相应温度。该定律给出了黑体在给定温度下发射达到最大值时的波长：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ lambda_(upright("max")) = frac(b, T) , $, text(size: 8.5pt)[( 4.20 )])

其中，$b$ 是维恩位移常数，$2.8977721 × 10^(-3) upright(m) upright(K)$。

白炽钨灯的色温通常约为 2700 K，钨卤素灯约为 3000 K。荧光灯的色温范围可从 2700 K 一直到 6500 K。一般而言，高于 5000 K 的色温被描述为“冷”，而 2700–3000 K 被描述为“暖”。

=== 4.4.2 标准照明体

对光发射分布进行分类的另一种有用方式，是采用国际照明委员会（Commission Internationale de l’Éclairage，CIE）定义的一系列“标准照明体”。

标准照明体 A 于 1931 年推出，旨在代表普通的白炽灯光。它对应于温度约为 $2856 upright(K)$ 的黑体辐射体。（它最初被定义为温度为 $2850 upright(K)$ 的黑体，但后来普朗克定律所用常量的精度有所提高。因此，该规范更新为采用 1931 年的常量，从而保证该照明体保持不变。）图 4.13 给出了 A 照明体的光谱分布曲线。

#figure(
  [
#image("/figures/Radiometry__Spectra__and_Color__pha04f13.svg", width: 179.7pt)
  ],
  caption: [图 4.13：CIE 标准照明体 A 的光谱功率分布随波长（单位为 nm）变化的曲线图。该照明体代表白炽照明，并且接近温度为 $2856 upright(K)$ 的黑体。],
  numbering: none,
  gap: 8pt,
)

（B 和 C 照明体旨在模拟一天中两个时段的日光，由 A 照明体结合特定滤光片生成。它们已不再使用。E 照明体被定义为具有恒定的光谱分布，仅用于与其他照明体进行比较。）

D 照明体描述日光在不同阶段的状态。它基于对各种日光光谱进行的特征向量分析而定义，因此可以将日光表示为三个项的线性组合（一个固定项和两个加权项）。其中一个权重基本上对应于云量引起的黄蓝色彩变化，另一个则对应于大气中的水分（来自雾霭等）引起的粉绿色彩变化。D65 的色温大致为 $6504 upright(K)$（而不是 $6500 upright(K)$——这同样是由于普朗克定律所用常量的数值发生了变化），旨在对应于欧洲的正午阳光。（见图 4.14。）除非有特定理由不这样做，否则 CIE 建议使用该照明体表示日光。

#figure(
  [
#image("/figures/Radiometry__Spectra__and_Color__pha04f14.svg", width: 179.2pt)
  ],
  caption: [图 4.14：CIE 标准 D65 照明体的光谱分布随波长（单位为 nm）变化的曲线图。该照明体代表欧洲纬度地区的正午日光，通常用于定义色彩空间的白点（第 4.6.3 节）。],
  numbering: none,
  gap: 8pt,
)

最后，F 系列照明体描述荧光灯，它基于对多种实际荧光灯的测量。图 4.15 展示了其中两种照明体的光谱分布。

#figure(
  [
#image("/figures/Radiometry__Spectra__and_Color__pha04f15.svg", width: 216.1pt)
  ],
  caption: [图 4.15：F4 和 F9 标准照明体随波长（单位为 nm）变化的曲线图。它们代表两种荧光灯。注意，这两种分布差异很大。两条分布中的尖峰对应于气体中的原子直接发射的波长，而其他波长则由灯泡的荧光涂层产生。F9 照明体是一种“宽带”发射体，它使用多种荧光粉来获得更加均匀的光谱分布。],
  numbering: none,
  gap: 8pt,
)

== 4.5 光谱分布的表示

#figure(
  [
#image("/figures/Radiometry__Spectra__and_Color__pha04f16.svg", width: 191.9pt)
  ],
  caption: [图 4.16：柠檬表皮反射的光谱分布。],
  numbering: none,
  gap: 8pt,
)

现实世界中的光谱分布可能很复杂；我们已经看到了各种复杂的发射光谱，图 4.16 则给出了柠檬表皮反射率的光谱分布曲线。为了渲染包含各种复杂光谱的场景，渲染器必须能够高效而准确地表示光谱分布。本节将介绍 #raw("pbrt") 中用于表示光谱分布并对其进行计算的抽象；相应代码可在文件 #raw("util/spectrum.h") 和 #raw("util/spectrum.cpp") 中找到。

我们先定义一组常量，用来给出可见波长的范围。无论在这里还是在 #raw("pbrt") 其余的光谱代码中，波长都以纳米为单位；这一量级使可见波长的数值便于阅读。

```
<<Spectrum Constants>>=
constexpr Float Lambda_min = 360, Lambda_max = 830;
```

=== 4.5.1 光谱接口

在 #raw("pbrt") 中，我们会发现多种光谱表示方式都很有用，范围涵盖按波长制成表的光谱采样值，以及黑体函数这类函数式描述。这就引出了第一个接口类 #raw("Spectrum")。#raw("Spectrum") 对应于一个指向类的指针，该类实现其中一种光谱表示。

#raw("Spectrum") 继承自 #raw("TaggedPointer")，后者负责处理运行时多态的细节。#raw("TaggedPointer") 要求将 #raw("Spectrum") 实现的所有类型作为模板参数提供，这使它能够为每个类型关联一个唯一的整数标识符。（其实现细节见 B.4.4 节。）

```
<<Spectrum Definition>>=
class Spectrum
    : public TaggedPointer<ConstantSpectrum, DenselySampledSpectrum,
                           PiecewiseLinearSpectrum, RGBAlbedoSpectrum,
                           RGBUnboundedSpectrum, RGBIlluminantSpectrum,
                           BlackbodySpectrum> {
  public:
    <<Spectrum Interface>>
};
```

与其他基于 #raw("TaggedPointer") 的类一样，#raw("Spectrum") 定义了一个必须由所有光谱表示实现的接口。C++ 中的典型做法是在 #raw("Spectrum") 中用纯虚方法来指定这样的接口，并让各 #raw("Spectrum") 实现继承 #raw("Spectrum") 并实现这些方法。而采用 #raw("TaggedPointer") 的方式时，接口是隐式指定的：对于接口中的每个方法，#raw("Spectrum") 中都有一个对应方法，负责将调用分派到相应类型的实现。这里我们将以单个方法为例讨论其工作细节，但对于其他 #raw("Spectrum") 方法和其他接口类则不再赘述，因为它们都遵循同样的样板模式。

#raw("Spectrum") 定义的最重要方法是 #raw("operator()")，它接受单个波长 $lambda$，并返回光谱分布在该波长处的值。

```
<<Spectrum Interface>>=
Float operator()(Float lambda) const;
```

对应的方法实现虽然简短，却相当紧凑。对 #raw("TaggedPointer::Dispatch()") 的调用会启动方法调用的分派过程。#raw("TaggedPointer") 类在对象指针之外还存储了一个整数标签，用于编码其类型；因此 #raw("Dispatch()") 能够在运行时确定指针的具体类型。随后，它会调用提供给它的回调函数，并传入一个指向该对象的指针，且已将其转换为指向其实际类型的指针。

此处被调用的 lambda 函数 #raw("op") 的参数是一个带有 #raw("auto") 类型说明符的指针。在 C++17 中，这样的 lambda 函数相当于一个模板函数；用具体类型调用它，相当于实例化一个接受该类型的 lambda。因此，lambda 主体中的调用 #raw("(*ptr)(lambda)") 最终会成为对相应方法的直接调用。

```
<<Spectrum Inline Method Definitions>>=
inline Float Spectrum::operator()(Float lambda) const {
    auto op = [&](auto ptr) { return (*ptr)(lambda); };
    return Dispatch(op);
}
```

#raw("Spectrum") 的实现还必须提供一个 #raw("MaxValue()") 方法，返回光谱分布在其波长范围内的最大值的上界。该方法在 #raw("pbrt") 中的主要用途是计算光源发射功率的上界，以便根据光源对场景光照的预期贡献来对光源进行采样。

```
<<Spectrum Interface>>+=
Float MaxValue() const;
```

=== 4.5.2 通用光谱分布

在指定了 #raw("Spectrum") 接口之后，我们将首先定义几个对光谱分布函数的值进行显式列表存储的 #raw("Spectrum") 类实现。#raw("ConstantSpectrum") 是其中最简单的：它表示在所有波长上恒定的光谱分布。#raw("ConstantSpectrum") 类在 #raw("pbrt") 中最常见的用途，是在某种特定形式的散射不存在时定义一个值为零的光谱分布。

#raw("ConstantSpectrum") 的实现很直接，我们在此省略其平凡的 #raw("MaxValue()") 方法。注意，它并不继承自 #raw("Spectrum")。这是与使用带虚函数的传统 C++ 抽象基类的另一个区别——就 C++ 类型系统而言，#raw("ConstantSpectrum") 与 #raw("Spectrum") 之间没有显式的关联。

```
<<Spectrum Definitions>>=
class ConstantSpectrum {
  public:
    ConstantSpectrum(Float c) : c(c) {}
    Float operator()(Float lambda) const { return c; }
  private:
    Float c;
};
```

更具表现力的是 #raw("DenselySampledSpectrum")，它在给定的整数波长范围 $[lambda_(upright("min")) , lambda_(upright("max"))]$ 内以 1 nm 的间隔存储采样得到的光谱分布。

```
<<Spectrum Definitions>>+=
class DenselySampledSpectrum {
  public:
    <<DenselySampledSpectrum Public Methods>>
  private:
    <<DenselySampledSpectrum Private Members>>
};
```

其构造函数接受另一个 #raw("Spectrum")，并在该范围内的每个波长处对该光谱分布求值。如果所提供的光谱分布的计算开销较大，#raw("DenselySampledSpectrum") 会很有用，因为它使得后续的求值只需从内存中读取单个值即可完成。

```
<<DenselySampledSpectrum Public Methods>>=
DenselySampledSpectrum(Spectrum spec, int lambda_min = Lambda_min,
                       int lambda_max = Lambda_max, Allocator alloc = {})
    : lambda_min(lambda_min), lambda_max(lambda_max),
      values(lambda_max - lambda_min + 1, alloc) {
    if (spec)
        for (int lambda = lambda_min; lambda <= lambda_max; ++lambda)
            values[lambda - lambda_min] = spec(lambda);
}
```

```
<<DenselySampledSpectrum Private Members>>=
int lambda_min, lambda_max;
pstd::vector<Float> values;
```

求给定波长 #raw("lambda") 处的光谱值，只需对有效范围之外的波长返回零，否则对存储的值进行索引即可。

```
<<DenselySampledSpectrum Public Methods>>+=
Float operator()(Float lambda) const {
    int offset = std::lround(lambda) - lambda_min;
    if (offset < 0 || offset >= values.size()) return 0;
    return values[offset];
}
```

虽然以 1 nm 的波长间隔对光谱分布进行采样对于渲染中的大多数用途而言精度已经足够，但存储一个覆盖可见波长范围的分布需要近 2 kB 的内存。#raw("PiecewiseLinearSpectrum") 提供了另一种通常更为紧凑的表示方式；其分布由一组值对 $(lambda_(i) , v_(i))$ 指定，光谱分布通过在它们之间进行线性插值来定义；见图 4.17。对于在某些区域平滑而在另一些区域变化迅速的光谱，这种表示方式使得可以在变化最剧烈的区域以更高的密度指定分布。

```
<<Spectrum Definitions>>+=
class PiecewiseLinearSpectrum {
  public:
    <<PiecewiseLinearSpectrum Public Methods>>
  private:
    <<PiecewiseLinearSpectrum Private Members>>
};
```

#figure(
  [
#image("/figures/Radiometry__Spectra__and_Color__piecewise-linear-spectrum.svg", width: 187.5pt)
  ],
  caption: [图 4.17：#raw("PiecewiseLinearSpectrum") 使用一组采样值 $(lambda_(i) , v_(i))$ 来定义光谱分布，然后通过在它们之间进行线性插值来定义连续分布。],
  numbering: none,
  gap: 8pt,
)

此处未列出的 #raw("PiecewiseLinearSpectrum") 构造函数会检查所提供的 #raw("lambda") 值是否已排序，然后将它们及对应的光谱值存储到相应的成员变量中。

```
<<PiecewiseLinearSpectrum Public Methods>>=
PiecewiseLinearSpectrum(pstd::span<const Float> lambdas,
    pstd::span<const Float> values, Allocator alloc = {});
```

```
<<PiecewiseLinearSpectrum Private Members>>=
pstd::vector<Float> lambdas, values;
```

求给定波长处的值时，需要先在 #raw("lambdas") 数组中找到包围该波长的一对值，然后在它们之间进行线性插值。

```
<<Spectrum Method Definitions>>=
Float PiecewiseLinearSpectrum::operator()(Float lambda) const {
    <<Handle PiecewiseLinearSpectrum corner cases>>
    <<Find offset to largest lambdas below lambda and interpolate>>
}
```

与 #raw("DenselySampledSpectrum") 一样，指定范围之外的波长被赋予零值。

```
<<Handle PiecewiseLinearSpectrum corner cases>>=
if (lambdas.empty() || lambda < lambdas.front() || lambda > lambdas.back())
    return 0;
```

如果 #raw("lambda") 在范围内，那么 #raw("FindInterval()") 给出的是小于等于 #raw("lambda") 的最大 #raw("lambdas") 值的偏移量。进而，#raw("lambda") 在该波长与下一个波长之间的偏移比例，即为与存储值一起使用的线性插值参数。

```
<<Find offset to largest lambdas below lambda and interpolate>>=
int o = FindInterval(lambdas.size(),
                     [&](int i) { return lambdas[i] <= lambda; });
Float t = (lambda - lambdas[o]) / (lambdas[o + 1] - lambdas[o]);
return Lerp(t, values[o], values[o + 1]);
```

利用 #raw("std::max_element()") 可以轻松找到分布的最大值，它执行的是线性搜索。该函数目前并未在 #raw("pbrt") 中任何对性能敏感的部分被调用；如果将来需要，缓存该值以避免重复计算可能是值得的。

```
<<Spectrum Method Definitions>>+=
Float PiecewiseLinearSpectrum::MaxValue() const {
    if (values.empty()) return 0;
    return *std::max_element(values.begin(), values.end());
}
```

另一个有用的 #raw("Spectrum") 实现是 #raw("BlackbodySpectrum")，它给出指定温度下黑体辐射体的光谱分布。

```
<<Spectrum Definitions>>+=
class BlackbodySpectrum {
  public:
    <<BlackbodySpectrum Public Methods>>
  private:
    <<BlackbodySpectrum Private Members>>
};
```

黑体的开尔文温度是构造函数的唯一参数。

```
<<BlackbodySpectrum Public Methods>>=
BlackbodySpectrum(Float T) : T(T) {
    <<Compute blackbody normalization constant for given temperature>>
}
```

```
<<BlackbodySpectrum Private Members>>=
Float T;
```

由于黑体发射的功率随温度增长极快（回顾斯特藩–玻尔兹曼定律，式 (4.19)），#raw("BlackbodySpectrum") 表示的是归一化后的黑体光谱分布，其在任意波长处的最大值为 1。维恩位移定律（式 (4.20)）给出了发射辐射亮度达到最大值时的波长（单位为米）；在调用 #raw("Blackbody()") 求相应辐射亮度值之前，我们必须将该值转换为 nm。

```
<<Compute blackbody normalization constant for given temperature>>=
Float lambdaMax = 2.8977721e-3f / T;
normalizationFactor = 1 / Blackbody(lambdaMax * 1e9f, T);
```

```
<<BlackbodySpectrum Private Members>>+=
Float normalizationFactor;
```

返回分布在给定波长处取值的方法，随后返回 #raw("Blackbody()") 返回的值与归一化因子的乘积。

```
<<BlackbodySpectrum Public Methods>>+=
Float operator()(Float lambda) const {
    return Blackbody(lambda, T) * normalizationFactor;
}
```

=== 4.5.3 内嵌光谱数据

#raw("pbrt") 的场景描述格式提供了多种指定光谱数据的方式，从黑体温度到用于指定分段线性光谱的 $lambda$-值对数组。为方便起见，许多有用的光谱分布也被直接内嵌在 #raw("pbrt") 可执行文件中，包括描述各类光源发射特性、各类导体散射属性以及各类玻璃随波长变化的折射率的光谱。完整列表请参见在线的 #raw("pbrt") 文件格式文档。

#raw("GetNamedSpectrum()") 函数会在这些光谱中进行搜索，如果给定的命名光谱可用，则返回与之对应的 #raw("Spectrum")。

```
<<Spectral Function Declarations>>=
Spectrum GetNamedSpectrum(std::string name);
```

许多重要的光谱可直接通过相应的函数获得，这些函数都位于 #raw("Spectra") 命名空间中。其中包括 #raw("Spectra::X()")、#raw("Spectra::Y()") 和 #raw("Spectra::Z()")，它们返回第 4.6.1 节介绍的配色曲线；还包括 #raw("Spectra::D()")，它返回一个表示给定温度下 D 光源的 #raw("DenselySampledSpectrum")。

```
<<Spectrum Function Declarations>>+=
DenselySampledSpectrum D(Float T, Allocator alloc);
```

=== 4.5.4 采样光谱分布

细心的读者可能已经注意到，尽管 #raw("Spectrum") 可以计算光谱分布函数，但除了在指定波长处对其值进行采样之外，它并不能对这些函数执行太多计算。然而，例如，计算反射方程 (4.14) 的被积函数时，需要将两个光谱分布相乘，其中一个表示 BSDF，另一个表示入射辐射亮度函数。

如果使用目前介绍的抽象来提供这一功能，实现很快就会变得难以驾驭。例如，两个 #raw("DenselySampledSpectrum") 的乘积可以准确地表示为另一个 #raw("DenselySampledSpectrum")，但考虑两个 #raw("PiecewiseLinearSpectrum") 的乘积：所得函数将是分段二次函数，而后续的乘积只会进一步提高它的次数。此外，不同类型的 #raw("Spectrum") 实现之间的运算不仅需要为每一种组合提供专门的实现，还需要为每个结果选择合适的 #raw("Spectrum") 表示。

#raw("pbrt") 通过在图像合成已经执行的蒙特卡洛积分过程中，在一组离散波长上进行光谱计算，从而避免了这种复杂性。为了理解其工作原理，考虑计算表面法线为 $bold(n)$ 的某一点 $upright(p)$ 在某个感兴趣波长范围 $[lambda_(0) , lambda_(1)]$ 内的（非光谱）辐照度。根据用入射辐射亮度表示辐照度的式 (4.7)，以及用光谱辐射亮度表示辐射亮度的式 (4.5)，可得

#align(center)[$ E = integral_(upright(Omega)) integral_(lambda_(0))^(lambda_(1)) L_(upright(i)) (upright(p) , omega , lambda) abs(cos theta) upright(d) omega upright(d) lambda , $]

其中，$L_(upright(i)) (upright(p) , omega , lambda)$ 是波长 $lambda$ 处的入射光谱辐射亮度。

应用标准蒙特卡洛估计量，并利用 $omega$ 与 $lambda$ 相互独立这一事实，可以看出，$E$ 的估计值可通过以下方式计算：从某个分布 $p_(omega)$ 中采样方向 $omega_(i)$，从某个分布 $p_(lambda)$ 中采样波长 $lambda_(i)$，然后计算：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ E ≈ frac(1, n) sum_(i = 1)^(n) frac(L_(upright(i)) (upright(p) , omega_(i) , lambda_(i)) abs(cos theta_(i)), p_(omega) (omega_(i)) p_(lambda) (lambda_(i))) . $, text(size: 8.5pt)[( 4.21 )])

因此，我们只需能够在指定的离散波长处计算被积函数，就能估计辐照度。更一般地，我们将看到，#raw("pbrt") 输出的所有光谱量都可以表示为对波长的积分。例如，第 4.6 节表明，当渲染使用 RGB 颜色表示的图像时，可以通过将到达像素的光谱辐射亮度与模拟红、绿、蓝颜色响应的函数进行积分，来计算每个像素的颜色。因此，#raw("pbrt") 仅使用离散光谱采样进行光谱计算。

为了继续实现与光谱采样以及使用光谱采样执行计算相关的类，我们在这里定义一个常量，用于设置光谱采样的数量。（第 4.6.5 节将更详细地讨论选择该值时涉及的权衡。）#raw("pbrt") 默认使用 4 个波长采样；这个值很容易更改，但更改后需要重新编译系统。

```
<<Spectrum Constants>>+=
static constexpr int NSpectrumSamples = 4;
```

==== SampledSpectrum

#raw("SampledSpectrum") 类存储一个由 #raw("NSpectrumSamples") 值组成的数组，这些值表示光谱分布在各离散波长处的取值。它提供了一组方法，可对这些值执行各种数学运算。

```
<<SampledSpectrum Definition>>=
class SampledSpectrum {
  public:
    <<SampledSpectrum Public Methods>>
  private:
    pstd::array<Float, NSpectrumSamples> values;
};
```

它的构造函数包括：一个允许为所有波长提供同一个值的构造函数，以及一个接受大小适当的 #raw("pstd::span")、其中包含各波长取值的构造函数。

```
<<SampledSpectrum Public Methods>>=
explicit SampledSpectrum(Float c) { values.fill(c); }
SampledSpectrum(pstd::span<const Float> v) {
    for (int i = 0; i < NSpectrumSamples; ++i)
        values[i] = v[i];
}
```

此外还提供了常规的索引操作，用于访问和设置每个波长的值。

```
<<SampledSpectrum Public Methods>>+=
Float operator[](int i) const { return values[i]; }
Float &operator[](int i) { return values[i]; }
```

了解 #raw("SampledSpectrum") 中的所有值是否均为零通常很有用。例如，如果某个表面的反射率为零，那么光传输例程就可以省去投射反射光线的计算开销，因为这些光线的贡献最终都会乘以零。该功能通过一个转换为 #raw("bool") 的类型转换运算符提供。#footnote[C++ 秘闻：#raw("explicit") 限定符可确保不会在未经显式转换的情况下，无意间将 #raw("SampledSpectrum") 作为 #raw("bool") 参数传递给函数。不过，如果将 #raw("SampledSpectrum") 用作“if”测试中的条件，它仍会在不经转换的情况下自动转换为布尔值。]

```
<<SampledSpectrum Public Methods>>+=
explicit operator bool() const {
    for (int i = 0; i < NSpectrumSamples; ++i)
        if (values[i] != 0) return true;
    return false;
}
```

#raw("SampledSpectrum") 对象的所有标准算术运算均已提供；每种运算都对存储的值逐分量执行。下面给出 #raw("operator+=") 的实现。其他运算与之类似，因此正文中不再列出。

```
<<SampledSpectrum Public Methods>>+=
SampledSpectrum &operator+=(const SampledSpectrum &s) {
    for (int i = 0; i < NSpectrumSamples; ++i)
        values[i] += s.values[i];
    return *this;
}
```

#raw("SafeDiv()") 对两个采样光谱执行除法，但当除数在某个采样处为零时，该采样处的结果为零。

```
<<SampledSpectrum Inline Functions>>=
SampledSpectrum SafeDiv(SampledSpectrum a, SampledSpectrum b) {
    SampledSpectrum r;
    for (int i = 0; i < NSpectrumSamples; ++i)
        r[i] = (b[i] != 0) ? a[i] / b[i] : 0.;
    return r;
}
```

除基本算术运算外，#raw("SampledSpectrum") 还提供了 #raw("Lerp()")、#raw("Sqrt()")、#raw("Clamp()")、#raw("ClampZero()")、#raw("Pow()")、#raw("Exp()") 和 #raw("FastExp()") 函数，它们同样逐分量作用于 #raw("SampledSpectrum") 对象；其中一些运算对于计算第 9 章中的某些反射模型以及第 14 章中的体积散射模型是必需的。最后，#raw("MinComponentValue()") 和 #raw("MaxComponentValue()") 分别返回所有值中的最小值和最大值，#raw("Average()") 返回它们的平均值。这些方法都很简单，因此正文中不再列出。

==== SampledWavelengths

另一个独立的类 #raw("SampledWavelengths") 存储了 #raw("SampledSpectrum") 所采样的一组波长。因此，不仅要仔细追踪单个 #raw("SampledSpectrum") 所表示的 #raw("SampledWavelengths")，还必须避免对在不同波长处采样的 #raw("SampledSpectrum") 执行任何合并运算。

```
<<SampledWavelengths Definitions>>=
class SampledWavelengths {
  public:
    <<SampledWavelengths Public Methods>>
  private:
    <<SampledWavelengths Private Members>>
};
```

为了用于蒙特卡洛积分，#raw("SampledWavelengths") 中存储的波长必须从某个概率分布中采样。因此，该类既存储波长本身，也存储每个波长的概率密度。

```
<<SampledWavelengths Private Members>>=
pstd::array<Float, NSpectrumSamples> lambda, pdf;
```

最简单的波长采样方法是在给定范围内均匀采样。该方法在 #raw("SampleUniform()") 方法中实现，它接受一个均匀采样值 #raw("u") 和一个波长范围。

```
<<SampledWavelengths Public Methods>>=
static SampledWavelengths SampleUniform(Float u,
        Float lambda_min = Lambda_min, Float lambda_max = Lambda_max) {
    SampledWavelengths swl;
    <<Sample first wavelength using u>>
    <<Initialize lambda for remaining wavelengths>>
    <<Compute PDF for sampled wavelengths>>
    return swl;
}
```

它首先在该范围内均匀地选择第一个波长。

```
<<Sample first wavelength using u>>=
swl.lambda[0] = Lerp(u, lambda_min, lambda_max);
```

其余波长通过从第一个波长出发，以均匀步长 #raw("delta") 依次选取；如果传入 #raw("lambda_max")，则越界后回绕到范围起点。最终得到的是一组仅使用单个随机数生成的分层波长采样。与为每个波长使用独立的均匀采样值相比，以这种方式采样波长的一个优点是，可以更改 #raw("NSpectrumSamples") 的值，而无需修改调用 #raw("SampleUniform()") 的代码来调整传递给该方法的采样值数量。

```
<<Initialize lambda for remaining wavelengths>>=
Float delta = (lambda_max - lambda_min) / NSpectrumSamples;
for (int i = 1; i < NSpectrumSamples; ++i) {
    swl.lambda[i] = swl.lambda[i - 1] + delta;
    if (swl.lambda[i] > lambda_max)
        swl.lambda[i] = lambda_min + (swl.lambda[i] - lambda_max);
}
```

由于采样分布是均匀分布，因此每个采样的概率密度很容易计算。

```
<<Compute PDF for sampled wavelengths>>=
for (int i = 0; i < NSpectrumSamples; ++i)
    swl.pdf[i] = 1 / (lambda_max - lambda_min);
```

其他方法提供了访问各个波长及其全部 PDF 的能力。PDF 值以 #raw("SampledSpectrum") 的形式返回，这使得计算相关蒙特卡洛估计量的值变得很容易。

```
<<SampledWavelengths Public Methods>>+=
Float operator[](int i) const { return lambda[i]; }
Float &operator[](int i) { return lambda[i]; }
SampledSpectrum PDF() const { return SampledSpectrum(pdf); }
```

在某些情况下，不同波长的光在散射事件之后可能沿不同路径传播。最常见的例子是光发生色散时，不同波长的光折射到不同方向。一旦发生这种情况，就无法再用单条光线追踪多个波长。针对这种情况，#raw("SampledWavelengths") 提供了终止除一个波长之外所有波长的能力；后续计算便可以只考虑这一个幸存的波长。

```
<<SampledWavelengths Public Methods>>+=
void TerminateSecondary() {
    if (SecondaryTerminated()) return;
    <<Update wavelength probabilities for termination>>
}
```

存储在 #raw("lambda[0]") 中的波长总是幸存者：只要每个 #raw("lambda") 值都是从同一分布中随机采样得到的（例如 #raw("SampleUniform()") 就是如此），就无需随机选择幸存的波长。注意，这意味着如果 #raw("SampledWavelengths::SampleUniform()") 总是把 #raw("lambda[0]") 放在 #raw("lambda_min") 与 #raw("lambda_min+delta") 之间的第一个波长分层中，把 #raw("lambda[1]") 放在第二个分层中，依此类推，那将是错误的。#footnote[这个错误是作者在 #raw("pbrt") 中最初开发该功能时遇到的 bug 之一。]

被终止的波长的 PDF 值会被设为零；因此，使用 #raw("SampledWavelengths") 计算蒙特卡洛估计量的代码必须检测这种情况，并相应地忽略被终止的波长。幸存波长的 PDF 会通过乘以波长在终止事件中幸存的概率 #raw("1 / NSpectrumSamples") 来更新，以计入该终止事件。（这与应用俄罗斯轮盘赌对蒙特卡洛估计量的影响类似——参见 2.2.4 节。）

```
<<Update wavelength probabilities for termination>>=
for (int i = 1; i < NSpectrumSamples; ++i)
    pdf[i] = 0;
pdf[0] /= NSpectrumSamples;
```

#raw("SecondaryTerminated()") 用于指示 #raw("TerminateSecondary()") 是否已被调用过。由于第一个波长之后只有路径终止才会导致 PDF 值为零，因此检查 PDF 值就足以完成这项测试。

```
<<SampledWavelengths Public Methods>>+=
bool SecondaryTerminated() const {
    for (int i = 1; i < NSpectrumSamples; ++i)
        if (pdf[i] != 0)
            return false;
    return true;
}
```

我们经常会得到一个 #raw("Spectrum") 以及一组希望对其求值的波长。因此，我们将在 #raw("Spectrum") 接口中添加一个 #raw("Sample()") 方法，该方法接受一组波长，在每个波长处对其光谱分布函数求值，并返回一个 #raw("SampledSpectrum")。这一便捷方法使得在这种常见情况下无需显式地循环遍历波长并逐个调用 #raw("Spectrum::operator()")。该方法的实现都很简单，此处不再列出。

```
<<Spectrum Interface>>+=
SampledSpectrum Sample(const SampledWavelengths &lambda) const;
```

==== 讨论

既然已经介绍了 #raw("SampledWavelengths") 和 #raw("SampledSpectrum")，一个合理的问题是：为什么它们是两个独立的类，而不是一个同时存储波长及其采样值的类？诚然，这种设计的一个优点是可以在运行时检测到对两个存储了不同波长值的 #raw("SampledSpectrum") 实例执行运算的情况——这种运算毫无意义，意味着系统中存在 bug。

然而，在实践中，渲染过程中会创建大量 #raw("SampledSpectrum") 对象，其中许多是在计算涉及光谱的表达式时产生的临时值。因此，尽量减小该对象的大小是值得的，哪怕只是为了避免额外数据的初始化和复制。虽然 #raw("pbrt") 基于 CPU 的积分器不会同时在内存中保存很多 #raw("SampledSpectrum") 值，但 GPU 渲染路径会保存数百万个，这进一步说明了减小其大小的必要性。

根据我们的经验，因在不同波长间混用计算而导致的 bug 很少见。在 #raw("pbrt") 的计算组织方式下，波长通常在开始追踪光线穿过场景的路径时采样，之后沿路径的所有光谱计算都使用同一组波长。因此，在 #raw("SampledSpectrum") 实例中无意间混用采样到的波长的机会很小。事实上，在系统的早期版本中，#raw("SampledSpectrum") 在调试构建中确实携带一个 #raw("SampledWavelengths") 成员变量，以便检测这种情况。但在存在数月而未发现任何 bug 之后，为了简化而被移除了。

== 4.6 颜色

“光谱分布”和“颜色”看似是同一事物的两个名称，实则不同。光谱分布是一个纯粹的物理概念，而颜色描述的是人眼对光谱的感知。因此，颜色与人类视觉系统的生理机制以及大脑对视觉刺激的处理密切相关。

尽管 #raw("pbrt") 中的大部分渲染计算都基于光谱分布，但颜色仍需谨慎处理。例如，渲染图像中每个像素处的光谱分布必须转换为 RGB 颜色才能在显示器上显示。要准确执行这一转换，需要使用显示器的颜色特性信息。渲染器还会在场景描述中遇到用颜色来描述反射率和光发射的情况。虽然人们用颜色来描述建模场景的外观很方便，但如果渲染器在光传输模拟中使用光谱分布，这些颜色就必须转换为光谱。遗憾的是，这是一个欠定问题。人们已经为此开发了多种方法；#raw("pbrt") 中实现的方法将在 4.6.6 节中介绍。

颜色感知的#emph[三色理论]（tristimulus theory）指出，对于人类观察者而言，所有可见的光谱分布都可以用三个标量值准确地表示。其依据是眼睛中有三种类型的感光视锥细胞，各自对不同波长的光敏感。该理论自 19 世纪提出以来已在大量实验中得到验证，并催生了#emph[光谱匹配函数]（spectral matching functions）的发展——它们是波长的函数，可用于计算光谱分布的三色表示。

将光谱分布 $S (lambda)$ 与三个三色匹配函数 $m_({1 , 2 , 3}) (lambda)$ 的乘积进行积分，可得到三个#emph[三色值]（tristimulus values）$v_(i)$：

#align(center)[$ v_(i) = integral S (lambda) m_(i) (lambda) upright(d) lambda . $]

这些匹配函数由此定义了一个#emph[颜色空间]（color space），即三色值构成的 3D 向量空间：两个光谱之和的三色值等于它们各自三色值之和，而光谱被常数缩放后对应的三色值可以通过用同一因子缩放三色值得到。注意，根据这些定义，两个光谱分布乘积的三色值#emph[并不]等于它们各自三色值的乘积。正是这一细节导致使用 RGB 之类的三色颜色进行渲染可能得不到准确的结果；我们将在 4.6.6 节进一步讨论这一话题。

#raw("pbrt") 发行版中的文件 #raw("util/color.h") 和 #raw("util/color.cpp") 包含本节介绍的颜色相关功能的实现。

=== 4.6.1 XYZ 颜色

#figure(
  [
#image("/figures/Radiometry__Spectra__and_Color__pha04f18.svg", width: 216.5pt)
  ],
  caption: [图 4.18：XYZ 颜色匹配曲线。给定光谱分布可以通过将其分别与三条匹配曲线相乘并对结果积分，利用式 (4.22) 计算出 $x_(lambda)$、$y_(lambda)$ 和 $z_(lambda)$ 的值，从而转换为 XYZ。],
  numbering: none,
  gap: 8pt,
)

一组重要的颜色匹配函数由国际照明委员会（CIE）这一标准机构在一系列以人类受试者为对象的实验之后确定。它们定义了 #emph[XYZ 色彩空间]，并绘制在图 4.18 中。XYZ 是一种#emph[设备无关]的色彩空间，这意味着它不描述某个特定显示器或颜色测量设备的特性。

给定一个光谱分布 $S (lambda)$，其 XYZ 色彩空间坐标 $x_(lambda)$、$y_(lambda)$ 和 $z_(lambda)$ 可通过将其分别与光谱匹配曲线 $X (lambda)$、$Y (lambda)$ 和 $Z (lambda)$ 相乘后积分得到：#footnote[定义这些积分时采用了多种约定，有时会使用其他归一化因子，有时则完全不使用。在 #raw("pbrt") 中使用时，以 Y 匹配曲线积分的倒数进行归一化很方便，因为这样会使取值恒为 1 的光谱分布具有 yλ=1。]

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ mat(delim: #none, align: #left, x_(lambda), = frac(1, integral_(lambda) Y (lambda) upright(d) lambda) integral_(lambda) S (lambda) X (lambda) upright(d) lambda; y_(lambda), = frac(1, integral_(lambda) Y (lambda) upright(d) lambda) integral_(lambda) S (lambda) Y (lambda) upright(d) lambda; z_(lambda), = frac(1, integral_(lambda) Y (lambda) upright(d) lambda) integral_(lambda) S (lambda) Z (lambda) upright(d) lambda .) $, text(size: 8.5pt)[( 4.22 )])

CIE 的 $Y (lambda)$ 三刺激曲线被选定为与 $V (lambda)$ 光谱响应曲线成正比，后者用于定义式 (4.6) 中的亮度等光度量。二者的关系为：$V (lambda) = 683 Y (lambda)$。

值得注意的是，分布差异很大的光谱可能具有非常相近的 $x_(lambda)$、$y_(lambda)$ 和 $z_(lambda)$ 值。对人类观察者而言，这样的光谱看起来是相同的。这类成对的光谱称为#emph[同色异谱色]。

图 4.19 展示了 XYZ 空间中的一条曲线的三维图，该曲线对应于可见光范围内各个单波长光的 XYZ 系数。因此，更复杂的光谱分布所对应的系数，就是这条曲线上各点的线性组合。尽管所有光谱分布都可以用 XYZ 系数表示，但并非所有 XYZ 系数值都对应于可实现的光谱；这样的系数集合称为#emph[假想色]。

#figure(
  [
#image("/figures/Radiometry__Spectra__and_Color__pha04f19.svg", width: 172.4pt)
  ],
  caption: [图 4.19：可见光范围内各个光波长的 XYZ 颜色系数图。曲线使用与每个波长对应的 RGB 颜色进行着色。],
  numbering: none,
  gap: 8pt,
)

#raw("Spectra") 命名空间中的三个函数提供了 CIE XYZ 匹配曲线，它们以 1 nm 为间隔，在 360 nm 至 830 nm 的范围内采样。

```
<<Spectral Function Declarations>>+=
namespace Spectra {
    const DenselySampledSpectrum &X();
    const DenselySampledSpectrum &Y();
    const DenselySampledSpectrum &Z();
}
```

$Y (lambda)$ 的积分已预先计算，并作为一个常量提供。

```
<<Spectrum Constants>>+=
static constexpr Float CIE_Y_integral = 106.856895;
```

还有一个表示 XYZ 颜色的 #raw("XYZ") 类。

```
<<XYZ Definition>>=
class XYZ {
  public:
    <<XYZ Public Methods>>
    <<XYZ Public Members>>
};
```

它的实现很直观，使用三个 #raw("Float") 值表示三个颜色分量。为 #raw("XYZ") 提供的所有常规算术运算都实现在方法中，这些方法未收录于此处的正文中。

```
<<XYZ Public Methods>>=
XYZ(Float X, Float Y, Float Z) : X(X), Y(Y), Z(Z) {}
```

```
<<XYZ Public Members>>=
Float X = 0, Y = 0, Z = 0;
```

#raw("SpectrumToXYZ()") 函数按照式 (4.22) 计算光谱分布的 XYZ 系数，并使用下面的 #raw("InnerProduct()") 实用函数处理每个分量。

```
<<Spectrum Function Definitions>>=
XYZ SpectrumToXYZ(Spectrum s) {
    return XYZ(InnerProduct(&Spectra::X(), s),
               InnerProduct(&Spectra::Y(), s),
               InnerProduct(&Spectra::Z(), s)) / CIE_Y_integral;
}
```

对于两个光谱的简单一维积分，无须使用蒙特卡洛，因此 #raw("InnerProduct()") 改为在整数波长上计算黎曼和：

#align(center)[$ integral_(lambda_(upright("min")))^(lambda_(upright("max"))) f (lambda) g (lambda) upright(d) lambda ≈ sum_(lambda = lambda_(upright("min")))^(lambda_(upright("max"))) f (lambda) g (lambda) . $]

```
<<Spectrum Inline Functions>>=
Float InnerProduct(Spectrum f, Spectrum g) {
    Float integral = 0;
    for (Float lambda = Lambda_min; lambda <= Lambda_max; ++lambda)
        integral += f(lambda) * g(lambda);
    return integral;
}
```

能够计算 #raw("SampledSpectrum") 的 XYZ 系数也很有用。由于 #raw("SampledSpectrum") 只在预先确定的波长处具有光谱分布的点样本，因此需要利用波长 $lambda_(i)$ 处采样得到的光谱值 $s_(i)$ 及其对应的概率密度函数，对式 (4.22) 进行蒙特卡洛估计：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ x_(lambda) ≈ frac(1, integral_(lambda) Y (lambda) upright(d) lambda) (frac(1, n) sum_(i = 1)^(n) frac(s_(i) X (lambda_(i)), p (lambda_(i)))) , $, text(size: 8.5pt)[( 4.23 )])

依此类推，其中 $n$ 是波长样本的数量。

#raw("SampledSpectrum::ToXYZ()") 计算该估计量的值。

```
<<Spectrum Method Definitions>>+=
XYZ SampledSpectrum::ToXYZ(const SampledWavelengths &lambda) const {
    <<Sample the
upper X






,
upper Y






, and
upper Z






 matching curves at lambda>>
    <<Evaluate estimator to compute
left-parenthesis x comma y comma z right-parenthesis

















 coefficients>>
}
```

第一步是在指定波长处对匹配曲线进行采样。

```
<<Sample the upper X , upper Y , and upper Z matching curves at lambda>>=
SampledSpectrum X = Spectra::X().Sample(lambda);
SampledSpectrum Y = Spectra::Y().Sample(lambda);
SampledSpectrum Z = Spectra::Z().Sample(lambda);
```

式 (4.23) 中的求和项很容易用现有值计算出来。这里，我们用一个表达式计算每个求和中的所有项。使用 #raw("SampledSpectrum::SafeDiv()") 除以概率密度函数的值，可以处理某些波长处概率密度函数为零的情况；如果调用了 #raw("SampledWavelengths::TerminateSecondary()")，就可能出现这种情况。最后，#raw("SampledSpectrum::Average()") 会方便地完成各个项的求和，并除以 $n$，从而计算每个系数对应的估计量值。

```
<<Evaluate estimator to compute left-parenthesis x comma y comma z right-parenthesis coefficients>>=
SampledSpectrum pdf = lambda.PDF();
return XYZ(SafeDiv(X * *this, pdf).Average(),
           SafeDiv(Y * *this, pdf).Average(),
           SafeDiv(Z * *this, pdf).Average()) / CIE_Y_integral;
```

为了避免在只需要亮度时计算 $X$ 和 $Z$ 系数的开销，这里提供了一个 #raw("y()") 方法，它只返回 $Y$。它的实现显然是 #raw("XYZ()") 的一个子集，因此未在此处给出。

==== 色度与 xyY 颜色

颜色可以分解为#emph[明度]和#emph[彩度]：明度描述它相对于某种白色有多亮，彩度则描述它相对于白色的色彩鲜艳程度。量化彩度的一种方法是使用 $x y z$ #emph[色度坐标]，它们基于 XYZ 色彩空间坐标定义。

#align(center)[$ mat(delim: #none, align: #left, x, = frac(x_(lambda), x_(lambda) + y_(lambda) + z_(lambda)); y, = frac(y_(lambda), x_(lambda) + y_(lambda) + z_(lambda)); z, = frac(z_(lambda), x_(lambda) + y_(lambda) + z_(lambda)) = 1 - x - y .) $]

注意，其中任意两个坐标便足以确定色度。

只考察 $x$ 和 $y$ 时，可以绘制一幅#emph[色度图]来直观呈现它们的值，见图 4.20。只包含单一波长光的光谱，即纯光谱色，位于色度图的曲线部分。这一部分对应于图 4.19 中三维 XYZ 曲线在 $x y$ 上的投影。所有有效颜色都位于倒置的马蹄形内部；该区域之外的点对应于假想色。

#figure(
  [
#image("/figures/Radiometry__Spectra__and_Color__pha04f20.svg", width: 162.1pt)
  ],
  caption: [图 4.20：$x y$ 色度图。所有有效颜色都位于着色区域内部。],
  numbering: none,
  gap: 8pt,
)

xyY 色彩空间将颜色的色度与明度分离开来。它使用 XYZ 中的 $x$ 和 $y$ 色度坐标以及 $y_(lambda)$，因为 $Y (lambda)$ 匹配曲线被定义为与亮度成正比。#raw("pbrt") 对 xyY 颜色的使用有限，因此没有提供表示它们的类，但 #raw("XYZ") 类提供了一个方法，以 #raw("Point2f") 的形式返回其 $x y$ 色度坐标。

```
<<XYZ Public Methods>>+=
Point2f xy() const {
    return Point2f(X / (X + Y + Z), Y / (X + Y + Z));
}
```

还有一个对应的方法，可根据给定的 $x y$ 以及可选的 $y_(lambda)$ 坐标，将 xyY 转换为 XYZ。

```
<<XYZ Public Methods>>+=
static XYZ FromxyY(Point2f xy, Float Y = 1) {
    if (xy.y == 0)
        return XYZ(0, 0, 0);
    return XYZ(xy.x * Y / xy.y, Y, (1 - xy.x - xy.y) * Y / xy.y);
}
```

=== 4.6.2 RGB 颜色

在渲染应用中，RGB 颜色比 XYZ 更常用。在 RGB 色彩空间中，颜色由分别对应于红、绿、蓝的三个值组成，通常称为 #emph[RGB]。不过，RGB 三元组本身没有意义；它必须相对于某个特定的 RGB 色彩空间来定义。

要理解原因，可以考虑在显示器上显示 RGB 颜色时会发生什么：显示出的光谱由三条光谱发射曲线的加权和给出，分别对应红、绿、蓝；这些曲线由显示元件发出，无论这些元件是荧光粉、LED 或 LCD 元件，还是等离子体单元。#footnote[诚然，这个模型是一种简化，因为它忽略了显示器所进行的任何额外处理；尤其是，许多显示器会对显示值进行非线性重映射，这一主题将在 B.5.6 节中讨论。] 图 4.21 绘出了 LCD 显示器和 LED 显示器发出的红、绿、蓝分布；注意，它们差异显著。图 4.22 则展示了在这两台显示器上显示 RGB 颜色 $(0.6 , 0.3 , 0.2)$ 所得到的光谱分布。不出所料，最终得到的光谱也大不相同。

#figure(
  [
#image("/figures/Radiometry__Spectra__and_Color__pha04f21.svg", width: 336.2pt)
  ],
  caption: [图 4.21：LCD 显示器和 LED 显示器的红、绿、蓝发射曲线。第一幅图展示 LCD 显示器的曲线，第二幅图展示 LED 显示器的曲线。这两台显示器的发射特性截然不同。#emph[（数据由 X-Rite, Inc. 提供。）]],
  numbering: none,
  gap: 8pt,
)

#figure(
  [
#image("/figures/Radiometry__Spectra__and_Color__pha04f22.svg", width: 156.5pt)
  ],
  caption: [图 4.22：在 LED（红色）和 LCD（蓝色）显示器上显示 RGB 颜色 $(0.6 , 0.3 , 0.2)$ 所得到的光谱分布。由于图 4.21 所示的发射曲线不同，即使 RGB 值相同，最终发出的分布仍然差异显著。],
  numbering: none,
  gap: 8pt,
)

如果已知显示器的 $R (lambda)$、$G (lambda)$ 和 $B (lambda)$ 曲线，就可以通过将 $S (lambda)$ 分别与各条曲线积分，求出在该显示器上显示光谱分布 $S (lambda)$ 所需的 RGB 系数：

#align(center)[$ r = integral R (lambda) S (lambda) upright(d) lambda , $]

依此类推。上一节用于计算光谱 XYZ 值的方法，同样可以用来计算这些积分的值。

另一种方法是，如果已经有 $S (lambda)$ 的 $(x_(lambda) , y_(lambda) , z_(lambda))$ 表示，就可以直接将 XYZ 系数转换为相应的 RGB 系数。例如，计算光谱分布 $S (lambda)$ 的红色分量：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ mat(delim: #none, align: #left, r, = integral R (lambda) S (lambda) upright(d) lambda; , ≈ integral R (lambda) (x_(lambda) X (lambda) + y_(lambda) Y (lambda) + z_(lambda) Z (lambda)) upright(d) lambda; , = x_(lambda) integral R (lambda) X (lambda) upright(d) lambda + y_(lambda) integral R (lambda) Y (lambda) upright(d) lambda + z_(lambda) integral R (lambda) Z (lambda) upright(d) lambda ,) $, text(size: 8.5pt)[( 4.24 )])

其中第二步利用了颜色感知的三刺激理论。

对于给定的响应曲线，可以预先计算 RGB 响应函数与 XYZ 匹配函数乘积的积分，从而将整个转换表示为一个矩阵：

#align(center)[$ mat(delim: "[", r; g; b) = mat(delim: "(", integral R (lambda) X (lambda) upright(d) lambda, integral R (lambda) Y (lambda) upright(d) lambda, integral R (lambda) Z (lambda) upright(d) lambda; integral G (lambda) X (lambda) upright(d) lambda, integral G (lambda) Y (lambda) upright(d) lambda, integral G (lambda) Z (lambda) upright(d) lambda; integral B (lambda) X (lambda) upright(d) lambda, integral B (lambda) Y (lambda) upright(d) lambda, integral B (lambda) Z (lambda) upright(d) lambda) mat(delim: "[", x_(lambda); y_(lambda); z_(lambda)) . $]

#raw("pbrt") 经常采用这种方法，以便高效地将颜色从一个颜色空间转换到另一个颜色空间。

#raw("pbrt") 还提供了一个 #raw("RGB") 类，它采用直观的表示方式，并提供多种实用的算术运算（正文中未列出）。

```
<<RGB Definition>>=
class RGB {
  public:
    <<RGB Public Methods>>
    <<RGB Public Members>>
};
```

```
<<RGB Public Methods>>=
RGB(Float r, Float g, Float b) : r(r), g(g), b(b) {}
```

```
<<RGB Public Members>>=
Float r = 0, g = 0, b = 0;
```

=== 4.6.3 RGB 颜色空间

定义颜色空间并不需要完整的光谱响应曲线。例如，可以使用 $x y$ 色度坐标来指定三个#emph[基色]，从而定义一个颜色空间。由这些基色可以推导出在该颜色空间与 XYZ 颜色之间相互转换的矩阵。在其他方面不需要显式光谱响应曲线的情况下，这是一种便捷的颜色空间定义方式。

定义在文件 #raw("util/colorspace.h") 和 #raw("util/colorspace.cpp") 中的 #raw("RGBColorSpace") 类采用了这种方法，它封装了 RGB 颜色空间的表示，并提供了多种实用操作，例如在 XYZ 颜色与该颜色空间之间进行转换。

```
<<RGBColorSpace Definition>>=
class RGBColorSpace {
  public:
    <<RGBColorSpace Public Methods>>
  private:
    <<RGBColorSpace Private Members>>
};
```

RGB 颜色空间由红、绿、蓝三个基色的色度定义。这些基色决定了颜色空间的#emph[色域]，即 RGB 值在 0 到 1 之间时所能表示的颜色集合。对于三个基色，色域在色度图上形成一个三角形，每个基色的色度确定其中一个顶点。#footnote[有些显示器使用三个以上的基色来扩大色域，不过这里我们假定使用常规的 RGB。]

除基色外，还必须指定颜色空间的#emph[白点]，即三个基色都以最大发射强度开启时所显示的颜色。这一点可能是必要的，听起来或许有些出人意料——毕竟，白色难道不应对应于各个波长取值相同的光谱分布吗？然而，白色是一种颜色；作为颜色，它正是人类#emph[感知]为均匀并称为“白色”的东西。白色的光谱往往在对应蓝色和绿色的较短波长处具有更多功率，而在对应橙色和红色的较长波长处功率较少。第 4.4.2 节介绍并在图 4.14 中绘出的 D65 照明体，是指定颜色空间白点时的一种常见选择。

虽然白点的色度足以定义一个颜色空间，但 #raw("RGBColorSpace") 构造函数仍接收其完整光谱分布，这对接下来的颜色到光谱分布转换代码很有用。保存照明体光谱后，渲染器用户就可以使用 RGB 颜色指定光源的发射；所提供的照明体随后给出 RGB 白色的光谱分布，$(1 , 1 , 1)$。

```
<<RGBColorSpace Method Definitions>>=
RGBColorSpace::RGBColorSpace(Point2f r, Point2f g, Point2f b,
        Spectrum illuminant, const RGBToSpectrumTable *rgbToSpec,
        Allocator alloc)
    : r(r), g(g), b(b), illuminant(illuminant, alloc),
      rgbToSpectrumTable(rgbToSpec) {
    <<Compute whitepoint primaries and XYZ coordinates>>
    <<Initialize XYZ color space conversion matrices>>
}
```

#raw("RGBColorSpace") 将照明体表示为 #raw("DenselySampledSpectrum")，以便按波长高效查找。

```
<<RGBColorSpace Public Members>>=
Point2f r, g, b, w;
DenselySampledSpectrum illuminant;
```

#raw("RGBColorSpace")s 还会存储一个指向 #raw("RGBToSpectrumTable") 类的指针，该类保存了将颜色空间中的 RGB 值转换为完整光谱分布所需的信息；它将在稍后的第 4.6.6 节中介绍。

```
<<RGBColorSpace Private Members>>=
const RGBToSpectrumTable *rgbToSpectrumTable;
```

为了求出颜色空间中的 RGB 值，能够在它与 XYZ 之间相互转换会很有用。这可以使用 $3 × 3$ 矩阵来完成。计算这些矩阵时，我们需要各基色色度和白点的 XYZ 坐标。

```
<<Compute whitepoint primaries and XYZ coordinates>>=
XYZ W = SpectrumToXYZ(illuminant);
w = W.xy();
XYZ R = XYZ::FromxyY(r), G = XYZ::FromxyY(g), B = XYZ::FromxyY(b);
```

我们先推导矩阵 $M$，它将颜色空间中的 RGB 系数变换为 XYZ：

#align(center)[$ mat(delim: "[", x_(lambda); y_(lambda); z_(lambda)) = M mat(delim: "[", r; g; b) . $]

考虑 RGB 三元组 $(1 , 1 , 1)$ 与白点 XYZ 坐标之间的关系，即可求得该矩阵；白点的 XYZ 坐标可从 #raw("W") 中获得。在这种情况下，我们知道 $w_(x_(lambda))$ 必定与红、绿、蓝三个基色的 $x_(lambda)$ 坐标之和成比例，因为这里考虑的是 RGB 为 $(1 , 1 , 1)$ 的情况。$y_(lambda)$ 和 $z_(lambda)$ 也同理。这一关系可表示为

#align(center)[$ mat(delim: "[", w_(x_(lambda)); w_(y_(lambda)); w_(z_(lambda))) = mat(delim: "(", r_(x_(lambda)), g_(x_(lambda)), b_(x_(lambda)); r_(y_(lambda)), g_(y_(lambda)), b_(y_(lambda)); r_(z_(lambda)), g_(z_(lambda)), b_(z_(lambda))) mat(delim: "(", c_(r), 0, 0; 0, c_(g), 0; 0, 0, c_(b)) mat(delim: "[", 1; 1; 1) = mat(delim: "(", r_(x_(lambda)), g_(x_(lambda)), b_(x_(lambda)); r_(y_(lambda)), g_(y_(lambda)), b_(y_(lambda)); r_(z_(lambda)), g_(z_(lambda)), b_(z_(lambda))) mat(delim: "[", c_(r); c_(g); c_(b)) , $]

其中只有 $c_(r)$、$c_(g)$ 和 $c_(b)$ 是未知量。将白点的 XYZ 坐标乘以其余矩阵的逆矩阵，即可求得它们。然后对该矩阵求逆，便得到从 XYZ 转换到 RGB 的矩阵。

```
<<Initialize XYZ color space conversion matrices>>=
SquareMatrix<3> rgb(R.X, G.X, B.X,
                    R.Y, G.Y, B.Y,
                    R.Z, G.Z, B.Z);
XYZ C = InvertOrExit(rgb) * W;
XYZFromRGB = rgb * SquareMatrix<3>::Diag(C[0], C[1], C[2]);
RGBFromXYZ = InvertOrExit(XYZFromRGB);
```

```
<<RGBColorSpace Public Members>>+=
SquareMatrix<3> XYZFromRGB, RGBFromXYZ;
```

有了颜色空间的 XYZ/RGB 转换矩阵，只需进行一次矩阵与向量的乘法，就能将任意 XYZ 三元组转换到该颜色空间，也能将该颜色空间中的任意 RGB 值转换为 XYZ。

```
<<RGBColorSpace Public Methods>>=
RGB ToRGB(XYZ xyz) const { return Mul<RGB>(RGBFromXYZ, xyz); }
XYZ ToXYZ(RGB rgb) const { return Mul<XYZ>(XYZFromRGB, rgb); }
```

此外，利用这些矩阵并以 XYZ 颜色为中介，很容易计算出从一个颜色空间转换到另一个颜色空间的矩阵。

```
<<RGBColorSpace Method Definitions>>+=
SquareMatrix<3> ConvertRGBColorSpace(const RGBColorSpace &from,
                                     const RGBColorSpace &to) {
    if (from == to) return {};
    return to.RGBFromXYZ * from.XYZFromRGB;
}
```

#raw("SampledSpectrum") 提供了一个便捷方法，同样经由 XYZ 将颜色转换为给定颜色空间中的 RGB。

```
<<Spectrum Method Definitions>>+=
RGB SampledSpectrum::ToRGB(const SampledWavelengths &lambda,
                           const RGBColorSpace &cs) const {
    XYZ xyz = ToXYZ(lambda);
    return cs.ToRGB(xyz);
}
```

==== 标准颜色空间

有许多广泛使用的标准颜色空间，#raw("pbrt") 为它们提供了内置支持。其中一些例子包括：

- sRGB 开发于 20 世纪 90 年代，多年来广泛用于显示器。其开发动机之一是实现网页颜色的标准化。

- DCI-P3 是为数字电影放映开发的，其色域比 sRGB 更宽。截至本书写作时，它正越来越多地被计算机显示器和手机采用。

- Rec2020 的色域更宽，用于 UHDTV 电视标准。

- ACES2065-1 的基色位于可表示颜色范围之外，并通过合理设置，使其能够表示所有颜色。这样选择的一个原因是让它适合作为长期归档存储的格式。



图 4.23 展示了这些颜色空间各自的色域。

#figure(
  [
#image("/figures/Radiometry__Spectra__and_Color__pha04f23.svg", width: 165.4pt)
  ],
  caption: [图 4.23：sRGB、DCI-P3、Rec2020 和 ACES2065-1 颜色空间的色域，以色度图的形式可视化。sRGB 的色域最小，DCI-P3 次之，Rec2020 更大。ACES2065-1 对应最大的三角形，其特点是使用了对应于虚拟颜色的基色。因此，与其他颜色空间不同，它能够表示所有有效颜色。],
  numbering: none,
  gap: 8pt,
)

#raw("RGBColorSpace") 类为其中每一种颜色空间都提供了预初始化的 #raw("RGBColorSpace")s。

```
<<RGBColorSpace Public Members>>+=
static const RGBColorSpace *sRGB, *DCI_P3, *Rec2020, *ACES2065_1;
```

也可以通过名称查找色彩空间，或者通过指定原色的色度坐标和白点来查找。

```
<<RGBColorSpace Public Methods>>+=
static const RGBColorSpace *GetNamed(std::string name);
static const RGBColorSpace *Lookup(Point2f r, Point2f g, Point2f b,
                                   Point2f w);
```

=== 4.6.4 为什么需要光谱渲染？

到目前为止，我们在描述 #raw("pbrt") 的实现时，一直默认它使用点采样的光谱来表示光谱量。鉴于 #raw("pbrt") 的物理基础以及对蒙特卡洛积分的普遍采用，这看似理所当然，但它与当前渲染中普遍使用 RGB 颜色进行光谱计算的实践并不相符。我们在本节开头曾暗示过这种做法存在一个重大问题；在介绍了 RGB 色彩空间之后，现在可以进一步展开讨论。

如前所述，由于色彩空间是向量空间，在同一色彩空间中两个颜色相加，等价于先将底层光谱相加再求所得光谱的颜色。但对于乘法而言并非如此。为了理解这个问题，假设我们正在渲染一个颜色均匀的物体（例如绿色），它被同样颜色的光均匀照射。为简单起见，假设光照和物体的反射率值都用 RGB 颜色 $(0 , 1 , 0)$ 表示。那么散射光由反射率与入射光照的乘积给出：

#align(center)[$ mat(delim: "(", 0; 1; 0) ⊙ mat(delim: "(", 0; 1; 0) = mat(delim: "(", 0; 1; 0) , $]

其中 RGB 颜色的逐分量乘法用“$⊙$”运算符表示。

在 sRGB 色彩空间中，绿色 $(0 , 1 , 0)$ 映射到可表示颜色色域的上顶点（图 4.24），并且该 RGB 颜色值在乘法之后保持不变。

现在假设我们改用宽色域色彩空间 ACES2065-1。可以求出 sRGB 颜色 $(0 , 1 , 0)$ 在该色彩空间中为 $(0.38 , 0.82 , 0.12)$——也就是说，它映射到可表示颜色集合内部的一个位置。执行同样的逐分量乘法得到的结果是：

#align(center)[$ mat(delim: "(", 0.38; 0.82; 0.12) ⊙ mat(delim: "(", 0.38; 0.82; 0.12) ≈ mat(delim: "(", 0.14; 0.67; 0.01) $]

这一次，所得颜色的强度比原来更低，并且由于绿色光相对比例的增加而变得更加饱和。这导致了图 4.24 所示的颇为怪异的情形：在这种新色彩空间中的逐分量乘法不仅产生了不同的颜色——它还使饱和度大幅提升，以至于颜色被推出了物理上可实现的 CIE 马蹄形范围之外！

#figure(
  [
#image("/figures/Radiometry__Spectra__and_Color__pha04f24.svg", width: 165.4pt)
  ],
  caption: [图 4.24：同一个颜色在具有不同形状色域的 RGB 色彩空间中表达时，其 RGB 值可能差别很大。sRGB 色域（内三角形）中的绿色原色 $(0 , 1 , 0)$ 的色度坐标为 $(0.3 , 0.6)$（白点）。在宽色域的 ACES2065-1 色彩空间（外三角形）中，同一颜色的 RGB 值为 $(0.38 , 0.82 , 0.12)$。],
  numbering: none,
  gap: 8pt,
)

对光谱值进行乘法运算的能力，对于在渲染中评估材质与光源之间的相互作用至关重要。同时，这个例子也展示了为此目的使用 RGB 值时的问题：乘法运算在某种意义上是任意的，因为其行为严重依赖于所选的色彩空间。因此，即使最终需要的是 RGB 输出（#raw("pbrt") 就是这种情况），使用光谱模型进行渲染仍然是更可取的。

在渲染中使用光谱表示还有其他好处：它们使得色散很容易建模，而且先进的反射模型通常对波长有天然的依赖关系，以表现薄层中的虹彩效应或表面微结构引起的衍射。

=== 4.6.5 选择波长采样数

尽管 #raw("pbrt") 在光传输模拟中使用光谱模型，其输出通常仍是 RGB 之类的三刺激值颜色表示的图像。在描述了这些颜色是如何计算的——即光谱与式 (4.23) 形式的匹配函数乘积的蒙特卡洛估计——之后，我们将简要回到 #raw("SampledSpectrum") 类使用多少个光谱采样的问题。相应的蒙特卡洛估计量很容易计算，但其中的误差会在图像中导致#emph[颜色噪声]。图 4.25 展示了这种现象的一个例子。

#figure(
  [
#image("/figures/Radiometry__Spectra__and_Color__pha04f25.svg", width: 426.0pt)
  ],
  caption: [图 4.25：(a) 示例场景的参考图像。(b) 如果场景渲染时每个像素只使用一个图像采样，且每个采样只采样一个波长，那么像素 RGB 颜色的蒙特卡洛估计误差会产生大量方差。(c) 使用四个波长采样（#raw("pbrt") 的默认值）时，方差大幅降低，但颜色噪声仍然明显。实践中，由于每个像素通常会取多个图像采样，四个波长采样通常已经足够。#emph[（模型由 Yasutoshi Mori 提供。）]],
  numbering: none,
  gap: 8pt,
)

图 4.25(a) 展示了一个由点光源照明的场景，其中只包含来自光源的直接光照。在这个简单设定下，散射光的蒙特卡洛估计量在所有波长处方差均为零，因此蒙特卡洛误差的唯一来源是颜色匹配函数的积分。当每个像素只有一条光线路径且每条路径只追踪一个波长时，图像噪声相当大，如图 4.25(b) 所示。直观地说，这种情况下的困难可以理解为：渲染器试图在每个像素处估计三个值——红、绿、蓝——而它们全部来自单一波长处的光谱值。

增加像素采样数可以减少这种误差（只要它们采样不同的波长），不过更有效的做法是让每条光线关联多个波长采样。光线在场景中的路径通常与波长无关，而在多个波长处计算光照的额外开销，相对于光线求交以及计算其他与波长无关的量的开销而言通常很小。（为每条光线考虑多个波长可以看作是 2.2.5 节所述蒙特卡洛分裂技术的一种应用。）图 4.25(c) 展示了每条光线关联四个波长所带来的改进；颜色噪声大幅减少。

#figure(
  [
#image("/figures/Radiometry__Spectra__and_Color__pha04f26.svg", width: 336.5pt)
  ],
  caption: [图 4.26：(a) 渲染图 4.25 场景的渲染时间，绘制为波长采样数的函数，并以一个波长采样时的渲染时间归一化。(b) 独立采样和分层采样两种情况下，均方误差随波长采样数的变化。(c) 蒙特卡洛效率随分层波长采样数的变化。这些结果表明至少 32 个波长采样是最优的。],
  numbering: none,
  gap: 8pt,
)

然而，对每条光线使用过多波长来计算散射，会因计算光谱量所需的运算增加而降低效率。为研究这一权衡，我们使用不同数量的波长样本渲染了图 4.25 中的场景，分别采用独立波长采样和分层波长采样。（两种情况下，波长均在 360–830 nm 范围内均匀采样。#footnote[在 5.4.2 节中我们将看到，非均匀的波长采样是有益的，但为简单起见，这里我们仍采用均匀采样。]）图 4.26 给出了结果。

图 4.26(a) 表明，对于该场景，使用 32 个波长样本渲染所需的时间几乎比使用单个波长样本多 $1.6 ×$。（独立采样与分层采样的渲染性能实际上相同。）然而，如图 4.26(b) 所示，增加波长样本带来的收益十分显著。在该双对数图中可以看到，使用独立样本时，均方误差以 $O (1 / n)$ 的速率下降，与样本数增加时方差下降的速率一致。分层采样的表现非常出色，不仅误差降低了几个数量级，而且渐近收敛速率也更快。

图 4.26(c) 绘制了两种方法的蒙特卡洛效率（注意，$y$ 轴采用对数刻度）。结果显而易见：32 个分层波长样本的效率比单个样本高出一百万倍以上，而且曲线在该处尚未趋于平缓。为什么只测量到 32 个样本？又为什么 #raw("pbrt") 的 #raw("NSpectrumSamples") 参数仍默认使用四个波长样本？

#figure(
  [
#image("/figures/Radiometry__Spectra__and_Color__pha04f27.svg", width: 336.7pt)
  ],
  caption: [图 4.27：(a) 一个更复杂的场景，其中蒙特卡洛估计量的方差还来自波长采样之外的多种来源。(b) 均方误差随分层波长样本数量变化的曲线。波长样本超过六个后，继续增加样本的收益有限。(c) 蒙特卡洛效率随分层波长样本数量的变化，并以单个波长样本时的效率归一化。对于该场景，八个样本最优。],
  numbering: none,
  gap: 8pt,
)

当前设置主要有三个原因。首先，尽管图 4.26(a) 显示波长样本数从 8 个增加到 32 个时，误差几乎降低了 $500 ×$，但这两幅图像几乎无法区分——由于显示技术和人类视觉系统的局限，这种误差差异并无实际意义。其次，为了降低其他蒙特卡洛估计量带来的误差，通常会在每个像素中沿多条光线路径进行渲染。当以较少的波长采集更多像素样本时，对每个像素的值产生贡献的波长总数也会增加。

最后，也是最重要的一点，这些其他蒙特卡洛误差来源对总体误差的贡献往往大于波长采样。图 4.27(a) 展示了一个复杂得多的场景，其光照条件颇具挑战性，并采用蒙特卡洛进行采样。图 4.27(b) 给出了均方误差随波长样本数量变化的曲线，图 4.27(c) 则给出了蒙特卡洛效率。显而易见，超过八个波长样本后，继续增加样本所带来的额外成本不再划算。

=== 4.6.6 从 RGB 到光谱

尽管将光谱转换为用于图像输出的 RGB 是一项定义明确的操作，但将 RGB 颜色转换为光谱分布却并非如此。这是一项重要任务，因为渲染器的输入通常有很大一部分是 RGB 颜色。当前 3D 建模工具所创作的场景，通常使用 RGB 参数和纹理来指定物体的反射属性与光源的发射。在光谱渲染器中，必须以某种方式将这些 RGB 值转换为等效的颜色光谱，但遗憾的是，由于同色异谱色的存在，任何此类转换都不可避免地存在歧义。既然问题定义得如此不明确，我们如何才能找到合理的解决方案？换个角度看，这种歧义也有积极的一面：它留下了很大的答案空间，其中包含简单而高效的技术。

#figure(
  [
#image("/figures/Radiometry__Spectra__and_Color__pha04f28.svg", width: 191.7pt)
  ],
  caption: [图 4.28：若干色卡色块的光谱反射率。每条曲线均以对应的 RGB 颜色着色。],
  numbering: none,
  gap: 8pt,
)

使这项任务更加复杂的是，我们必须考虑三种截然不同的光谱分布：

- #emph[照明体光谱]，用于指定光源发射分布的光谱依赖性。它们非负且无上界，其形状既可以是平滑的（白炽光源、LED），也可以具有极其尖锐的峰（激光中的受激辐射，或氙弧灯与荧光灯中的气体放电）。

- #emph[反射率光谱]，用于描述吸收性表面的反射。反射率光谱在每个波长处都满足能量守恒，这意味着其取值不能超出 $[0 , 1]$ 范围。在可见光波长范围内，它们通常是平滑函数。#footnote[需要注意的是，这一观察并不总是成立：在紫外和红外波长范围内，吸收带会使反射率光谱出现尖锐的峰。此外，虹彩等波动光学效应会产生振荡式的光谱变化。这些行为或许可以使用专门的转换技术来处理，但这超出了此处所讨论的简单方法的范围。]（图 4.28 展示了色卡中若干反射率光谱的示例。）

- #emph[无界光谱]，它们非负且无上界，但并不描述发射。常见示例包括随波长变化的折射率，以及用于描述介质散射特性的系数。



本节首先介绍一种方法，将各分量位于 0 到 1 之间的 RGB 颜色值转换为相应的反射率光谱，随后将其推广到无界光谱和照明体光谱。该转换利用问题本身的歧义来实现以下目标：

- #emph[恒等性]：如果将一个 RGB 值转换为光谱，那么将该光谱转换回 RGB 时，应得到相同的 RGB 系数。

- #emph[平滑性]：基于前面对真实世界反射率光谱的观察，输出光谱应尽可能平滑。另一种意义上的平滑性同样重要：输入 RGB 颜色的轻微扰动应只引起输出光谱的相应微小变化。不连续是不理想的，因为在不同照明体下观察时，它们会在带纹理的物体上产生可见接缝。

- #emph[能量守恒]：给定位于 $[0 , 1]$ 内的 RGB 值，相应的光谱分布也应位于 $[0 , 1]$ 之内。



尽管真实世界中的反射率光谱形态多样，但它们通常可以很好地近似为常数曲线（白色、黑色）、近似线性的曲线，或具有一个峰（绿色、黄色）或两个峰（蓝紫色）的峰形曲线。

这里选择的方法试图使用一个函数族来表示这类光谱。该函数族设计得简单、平滑且便于在运行时高效求值，同时又提供足够多的自由度，以精确重现任意 RGB 颜色值。

多项式通常是这类构造中的标准基础构件；事实上，二次多项式既可以表示常量和线性曲线，也可以表示在波长范围中部或靠近端点处达到峰值的曲线。然而，多项式不满足能量守恒，这是一个问题，我们使用 sigmoid 函数来解决：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ s (x) = frac(1, 2) + frac(x, 2 sqrt(1 + x^(2))) . $, text(size: 8.5pt)[( 4.25 )])

该函数如图 4.29 所示，严格单调，并且当 $x → ∓ ∞$ 时平滑地趋近端点 $0$ 和 $1$。

#figure(
  [
#image("/figures/Radiometry__Spectra__and_Color__pha04f29.svg", width: 179.6pt)
  ],
  caption: [图 4.29：Sigmoid 曲线。术语 #emph[sigmoid] 指的是将所有输入映射到有界输出区间的平滑 S 形曲线。这里使用的 sigmoid 类型由代数函数定义，因此运行时求值非常高效。],
  numbering: none,
  gap: 8pt,
)

我们将这个 sigmoid 应用于由三个系数 $c_(i)$ 定义的二次多项式，把它的定义域压缩到区间 $[0 , 1]$，从而保证能量守恒。

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ S (lambda) = s (c_(0) lambda^(2) + c_(1) lambda + c_(2)) . $, text(size: 8.5pt)[( 4.26 )])

用这种表示来表示理想吸收和理想反射的光谱（即 $S (lambda) = 0$ 或 $1$）有些别扭，因为多项式必须求值为正无穷或负无穷才能达到这两个极限。这又会导致式 (4.25) 中出现形如 $± ∞ / ∞$ 的分式，在 IEEE-754 算术中其求值结果为非数值（not-a-number）。我们需要单独处理这一极限情形。

我们从定义一个类开始，该类封装系数 $c_(i)$ 并对式 (4.26) 求值。

```
<<RGBSigmoidPolynomial Definition>>=
class RGBSigmoidPolynomial {
  public:
    <<RGBSigmoidPolynomial Public Methods>>
  private:
    <<RGBSigmoidPolynomial Private Methods>>
    <<RGBSigmoidPolynomial Private Members>>
};
```

它具有符合预期的构造函数和成员变量。

```
<<RGBSigmoidPolynomial Public Methods>>=
RGBSigmoidPolynomial(Float c0, Float c1, Float c2)
    : c0(c0), c1(c1), c2(c2) {}
```

```
<<RGBSigmoidPolynomial Private Members>>=
Float c0, c1, c2;
```

给定系数值后，很容易在指定波长处对该光谱函数求值。

```
<<RGBSigmoidPolynomial Public Methods>>+=
Float operator()(Float lambda) const {
    return s(EvaluatePolynomial(lambda, c2, c1, c0));
}
```

sigmoid 函数遵循前面的定义，并增加了一个特殊情况处理，以应对正无穷和负无穷。

```
<<RGBSigmoidPolynomial Private Methods>>=
static Float s(Float x) {
    if (IsInf(x)) return x > 0 ? 1 : 0;
    return .5f + x / (2 * std::sqrt(1 + Sqr(x)));
};
```

#raw("MaxValue()") 方法返回该光谱分布在 360–830 nm 可见波长范围内的最大值。由于 sigmoid 函数单调递增，这个问题可以归结为求式 (4.25) 中二次多项式的最大值，并在该处对模型求值。

我们保守地检查区间端点，以及通过令多项式导数为零并求解波长 #raw("lambda") 所找到的极值点。如果该值恰好是局部极小值，则将其忽略。

```
<<RGBSigmoidPolynomial Public Methods>>+=
Float MaxValue() const {
    Float result = std::max((*this)(360), (*this)(830));
    Float lambda = -c1 / (2 * c0);
    if (lambda >= 360 && lambda <= 830)
        result = std::max(result, (*this)(lambda));
    return result;
}
```

现在我们转向 #raw("RGBSigmoidPolynomial") 的后半部分，即针对给定 RGB 颜色计算合适系数 $c_(0) , c_(1) , c_(2)$ 的过程。这一步依赖于颜色原色的光谱发射曲线，通常没有显式解。我们将其表述为一个优化问题，通过计算正向和反向转换后输入与输出 RGB 值之间的差异，来最小化往返误差（即前面提到的 #emph[identity] 目标）。精确的优化目标是

#align(center)[$ (c_(0)^(∗) , c_(1)^(∗) , c_(2)^(∗)) = upright("argmi") upright(n)_(c_(0) , c_(1) , c_(2)) ‖ mat(delim: "[", r; g; b) - integral mat(delim: "[", R (lambda); G (lambda); B (lambda)) S (lambda , c_(0) , c_(1) , c_(2)) W (lambda) upright(d) lambda ‖ , $]

其中 $R (lambda) , G (lambda) , B (lambda)$ 描述颜色原色的发射曲线，$W (lambda)$ 表示白点（例如 sRGB 色彩空间中的 D65，见图 4.14）。在这个优化问题中包含白点，可以确保单色 RGB 值映射到均匀的反射率光谱。

在色域相对紧凑的空间（如 sRGB）中，无论采用何种颜色距离度量方式，该优化都能达到零误差。在更大的色彩空间中，尤其是包含虚构色（imaginary colors）的空间（如 ACES2065-1），零往返误差显然无法实现，此时范数 $‖ ⋅ ‖$ 的选择就变得重要了。原则上我们可以直接使用 2-范数——然而这种简单选择的问题在于它不具备#emph[感知均匀性]（perceptually uniform）：给定大小的误差是否真正可见，取决于它在 RGB 立方体中的位置。我们改用 CIE76 $upright(Delta) E$，它先将两种颜色变换到称为 CIELAB 的色彩空间中，再计算 $L_(2)$-距离。

随后我们使用 Gauss–Newton 算法（牛顿法的一种近似形式）求解这个优化问题。该优化的耗时在几微秒量级，如果每次需要将 RGB 值转换为光谱时都执行一次（例如对高分辨率纹理的每个像素执行一次），就会导致效率低下。

为避免这种低效，我们在 #raw("pbrt") 首次编译时预计算覆盖 $[0 , 1]^(3)$ RGB 颜色立方体的系数表。值得注意的是，这种制表原则上也可以在更低维的 2D 色度空间上进行：例如，表示最大饱和度红色 $(1 , 0 , 0)$ 的计算光谱可以简单地按比例缩放，以再现饱和度较低的 RGB 颜色 $(c , 0 , 0)$，其中 $c ∈ (0 , 1)$。然而，高饱和度颜色的光谱必须在很小的波长范围内达到峰值才能实现这种饱和度，而饱和度较低的颜色则可以由更平滑的光谱表示。鉴于物理现实中反射率光谱固有的平滑性，只要可能，通常更倾向于使用后者。

因此，我们为 #raw("pbrt") 支持的每种 RGB 色彩空间（目前为 sRGB、DCI-P3、Rec2020 和 ACES2065-1）预计算完整的 3D 表。这一优化步骤的实现包含在文件 #raw("cmd/rgb2spec_opt.cpp") 中，不过我们在此不详细讨论；更多信息请参见“延伸阅读”一节。图 4.30 展示了若干 RGB 值对应的光谱曲线图。

#figure(
  [
#image("/figures/Radiometry__Spectra__and_Color__pha04f30.svg", width: 180.8pt)
  ],
  caption: [图 4.30：由 RGB 值计算得到的光谱。由 #raw("RGBSigmoidPolynomial") 表示的反射率光谱曲线图，对应 RGB 颜色 $(0.7 , 0.5 , 0.8)$（紫色线）、$(0.25 , 0.44 , 0.33)$（绿色线）和 $(0.36 , 0.275 , 0.21)$（棕色线）。每条线都用其对应的 RGB 颜色着色。],
  numbering: none,
  gap: 8pt,
)

生成的表存储在 #raw("pbrt") 二进制文件中。系统启动时，会为每种 RGB 色彩空间创建一个 #raw("RGBToSpectrumTable")。

```
<<RGBToSpectrumTable Definition>>=
class RGBToSpectrumTable {
  public:
    <<RGBToSpectrumTable Public Constants>>
    <<RGBToSpectrumTable Public Methods>>
  private:
    <<RGBToSpectrumTable Private Members>>
};
```

#raw("RGBToSpectrumTable") 的主要方法返回与给定 RGB 颜色对应的 #raw("RGBSigmoidPolynomial")。

```
<<RGBToSpectrumTable Method Definitions>>=
RGBSigmoidPolynomial RGBToSpectrumTable::operator()(RGB rgb) const {
    <<Handle uniform rgb values>>
    <<Find maximum component and compute remapped component values>>
    <<Compute integer indices and offsets for coefficient interpolation>>
    <<Trilinearly interpolate sigmoid polynomial coefficients c>>
    return RGBSigmoidPolynomial(c[0], c[1], c[2]);
}
```

如果三个 RGB 值相等，最好确保返回的光谱严格为常量。（否则在某些情况下，使用系数表插值得到的值可能会出现轻微的颜色偏移。）当式 (4.26) 中 $c_(0) = c_(1) = 0$ 时会得到常量光谱，而相应的 $c_(2)$ 值可以通过对 sigmoid 函数求逆得到。

```
<<Handle uniform rgb values>>=
if (rgb[0] == rgb[1] && rgb[1] == rgb[2])
    return RGBSigmoidPolynomial(
        0, 0, (rgb[0] - .5f) / std::sqrt(rgb[0] * (1 - rgb[0])));
```

#figure(
  [
#image("/figures/Radiometry__Spectra__and_Color__pha04f31.svg", width: 398.2pt)
  ],
  caption: [图 4.31：光谱多项式系数 $c_(i)$ 的曲线图。这些图展示了 sRGB 色彩空间中相应 $x y$ 色度的多项式系数。(a) $c_(0)$、(b) $c_(1)$ 和 (c) $c_(2)$ 大体上平滑变化，但会出现急剧的过渡。(d) 按红、绿、蓝中哪个分量幅值最大来划分色域，与这些过渡紧密对应；因此系数在这三个区域内被独立制表。],
  numbering: none,
  gap: 8pt,
)

优化得到的系数 $c_(i)$ 通常平滑变化；RGB 的微小变化一般只会导致其值的微小变化。（这一性质也有助于实现 #emph[平滑性] 目标。）然而，RGB 空间中有少数区域系数变化剧烈，这使得直接对它们进行三维表格化在这些区域容易出错——见图 4.31(a)、(b) 和 (c)。更好的做法是根据红、绿、蓝三个 RGB 系数中哪个幅值最大，将它们分别独立表格化。这种划分与系数的不连续性吻合得很好，如图 4.31(d) 所示。

在三个分区各自的内部仍存在三维表格化问题。我们以红色分量 $r$ 幅值最大的那个分区为例，说明表格的索引方式。对于给定的 $(r , g , b)$，第一步是计算一个重新归一化的坐标

#align(center)[$ (x , y , z) = (frac(g, r) , frac(b, r) , r) . $]

（按照惯例，最大的分量总是被映射到 $z$。）若 $g$ 或 $b$ 是最大分量，则应用类似的重映射。经过这种映射，三个坐标都覆盖 $[0 , 1]$ 的范围，从而能更好地利用固定网格中的采样点。

```
<<Find maximum component and compute remapped component values>>=
int maxc = (rgb[0] > rgb[1]) ? ((rgb[0] > rgb[2]) ? 0 : 2) :
                               ((rgb[1] > rgb[2]) ? 1 : 2);
float z = rgb[maxc];
float x = rgb[(maxc + 1) % 3] * (res - 1) / z;
float y = rgb[(maxc + 2) % 3] * (res - 1) / z;
```

表格化的分辨率 #raw("res") 在三个维度上相同。由于这里将其设为编译期常量，若要改变表格大小就需要重新编译 #raw("pbrt")。

```
<<RGBToSpectrumTable Public Constants>>=
static constexpr int res = 64;
```

系数表中 $x$ 和 $y$ 坐标采用等间距离散化，而 $z$ 则通过一个非线性函数重映射，该函数在 0 和 1 附近分配更多采样点。$c_(i)$ 系数在该区域变化最剧烈，因此这种重映射能更有效地分配采样点。

#raw("zNodes") 数组（含 #raw("res") 个元素）存储重映射的结果：若 $f$ 是重映射函数，则 #raw("zNodes") 的第 $i$ 个元素存储 $f (i / mono("res"))$。

```
<<RGBToSpectrumTable Private Members>>=
const float *zNodes;
```

由于采用了等间距离散化，在表中查找 $x$ 和 $y$ 的整数坐标很简单。对于 $z$，则需要在 #raw("zNodes") 中进行二分查找。得到这些坐标后，再计算相对它们的浮点偏移量，供插值使用。

```
<<Compute integer indices and offsets for coefficient interpolation>>=
int xi = std::min((int)x, res - 2), yi = std::min((int)y, res - 2),
    zi = FindInterval(res, [&](int i) { return zNodes[i] < z; });
Float dx = x - xi, dy = y - yi,
      dz = (z - zNodes[zi]) / (zNodes[zi + 1] - zNodes[zi]);
```

现在我们可以实现这一片段：在 $(x , y , z)$ 查找点周围的八个系数之间进行三线性插值。索引系数表的细节由 #raw("co") lambda 函数处理，我们将在描述表在内存中的布局之后不久定义它。注意，尽管 $z$ 坐标经过了非线性映射，我们仍在 $z$ 中对系数采样做线性插值。实践中这样做带来的误差极小。

```
<<Trilinearly interpolate sigmoid polynomial coefficients c>>=
pstd::array<Float, 3> c;
for (int i = 0; i < 3; ++i) {
    <<Define co lambda for looking up sigmoid polynomial coefficients>>
    c[i] = Lerp(dz, Lerp(dy, Lerp(dx, co(0, 0, 0), co(1, 0, 0)),
                             Lerp(dx, co(0, 1, 0), co(1, 1, 0))),
                    Lerp(dy, Lerp(dx, co(0, 0, 1), co(1, 0, 1)),
                             Lerp(dx, co(0, 1, 1), co(1, 1, 1))));
}
```

系数存储在一个五维数组中。第一维对应 $r$、$g$、$b$ 中哪个幅值最大，接下来三维分别对应 $z$、$y$ 和 $x$。最后一维对应三个系数 $c_(i)$。

```
<<RGBToSpectrumTable Public Constants>>+=
using CoefficientArray = float[3][res][res][res][3];
```

```
<<RGBToSpectrumTable Private Members>>+=
const CoefficientArray *coeffs;
```

系数查找 lambda 函数只需为数组的每个维度使用正确的值即可。在此过程中，提供的整数增量会应用于 $x$、$y$ 和 $z$。

```
<<Define co lambda for looking up sigmoid polynomial coefficients>>=
auto co = [&](int dx, int dy, int dz) {
    return (*coeffs)[maxc][zi + dz][yi + dy][xi + dx][i];
};
```

随着 #raw("RGBSigmoidPolynomial") 的实现完成，我们现在可以为 #raw("RGBColorSpace") 添加一个方法，把其色彩空间中的 RGB 变换为 #raw("RGBSigmoidPolynomial")。

```
<<RGBColorSpace Method Definitions>>+=
RGBSigmoidPolynomial RGBColorSpace::ToRGBCoeffs(RGB rgb) const {
    return (*rgbToSpectrumTable)(ClampZero(rgb));
}
```

有了这些能力，我们就可以定义 #raw("RGBAlbedoSpectrum") 类了，它实现 #raw("Spectrum") 接口，依据 sigmoid 多项式模型返回光谱采样。

```
<<Spectrum Definitions>>+=
class RGBAlbedoSpectrum {
  public:
    <<RGBAlbedoSpectrum Public Methods>>
  private:
    <<RGBAlbedoSpectrum Private Members>>
};
```

构造函数中的运行时断言（此处未展示）用于验证所提供的 RGB 值介于 0 和 1 之间。

```
<<Spectrum Method Definitions>>+=
RGBAlbedoSpectrum::RGBAlbedoSpectrum(const RGBColorSpace &cs, RGB rgb) {
    rsp = cs.ToRGBCoeffs(rgb);
}
```

唯一必需的成员变量是用于存储多项式系数的变量。

```
<<RGBAlbedoSpectrum Private Members>>=
RGBSigmoidPolynomial rsp;
```

实现所需的 #raw("Spectrum") 方法只需将请求转发给相应的 #raw("RGBSigmoidPolynomial") 方法。与大多数 #raw("Spectrum") 实现一样，我们在此不包含 #raw("Sample()") 方法，因为它只是遍历各波长并对每个波长求值式 (4.26)。

```
<<RGBAlbedoSpectrum Public Methods>>=
Float operator()(Float lambda) const { return rsp(lambda); }
Float MaxValue() const { return rsp.MaxValue(); }
```

==== 无界 RGB

对于无界（取正值）的 RGB 值，#raw("RGBSigmoidPolynomial") 这套基础方案仍然可用——只需增加一个缩放因子，把其取值范围重映射到给定 RGB 所需的范围。这一方法在 #raw("RGBUnboundedSpectrum") 类中实现。

```
<<Spectrum Definitions>>+=
class RGBUnboundedSpectrum {
  public:
    <<RGBUnboundedSpectrum Public Methods>>
  private:
    <<RGBUnboundedSpectrum Private Members>>
};
```

缩放因子的一个自然选择是红、绿、蓝颜色分量最大值的倒数。然后我们用它先对 RGB 值归一化再求多项式系数，并相应地对 #raw("RGBSigmoidPolynomial") 返回的值重新缩放。然而，若改为将 RGB 归一化到最大值为 $1 / 2$ 而不是 1，则可能获得更好的结果。原因如图 4.32 所示：由于反射率光谱不得超过 1，当给定高度饱和的颜色时，所得光谱可能出现异常特征，包括在光谱的非饱和区域出现较大的幅值。缩放到 $1 / 2$ 给拟合留出了更多余地，因为归一化约束不会立即对其产生影响。

#figure(
  [
#image("/figures/Radiometry__Spectra__and_Color__pha04f32.svg", width: 273.1pt)
  ],
  caption: [图 4.32：采用 sigmoid 多项式表示时，高度饱和的颜色其光谱可能出现意料之外的特征。这里我们绘制了 #raw("RGBAlbedoSpectrum") 对 RGB 颜色 $(0.95 , 0.05 , 0.025)$ 返回的光谱，以及该颜色所有分量除以二后的光谱。对于原始颜色，可以看到较高波长处有大范围接近 1 的值，而较低波长处的能量也比预期更多。若将该颜色除以二，所得光谱表现更好，但注意其在较高波长处的幅值超过了原始红色值 $0.475$。],
  numbering: none,
  gap: 8pt,
)

```
<<Spectrum Method Definitions>>+=
RGBUnboundedSpectrum::RGBUnboundedSpectrum(const RGBColorSpace &cs,
                                           RGB rgb) {
    Float m = std::max({rgb.r, rgb.g, rgb.b});
    scale = 2 * m;
    rsp = cs.ToRGBCoeffs(scale ? rgb / scale : RGB(0, 0, 0));
}
```

```
<<RGBUnboundedSpectrum Private Members>>=
Float scale = 1;
RGBSigmoidPolynomial rsp;
```

与 #raw("RGBAlbedoSpectrum") 的实现相比，这里的波长求值和 #raw("MaxValue()") 方法只是额外乘以了缩放因子。#raw("Sample()") 方法也做了类似更新，但此处不再列出。

```
<<RGBUnboundedSpectrum Public Methods>>=
Float operator()(Float lambda) const { return scale * rsp(lambda); }
Float MaxValue() const { return scale * rsp.MaxValue(); }
```

==== RGB 光源

正如 4.4.2 节中光源光谱图所示，现实世界中的光源往往具有复杂的光谱分布。对于以 RGB 颜色指定的光源，我们不试图推断出复杂的光谱分布，而是坚持使用经过适当缩放的平滑光谱。具体细节由 #raw("RGBIlluminantSpectrum") 类处理。

```
<<Spectrum Definitions>>+=
class RGBIlluminantSpectrum {
  public:
    <<RGBIlluminantSpectrum Public Methods>>
  private:
    <<RGBIlluminantSpectrum Private Members>>
};
```

除了一个与 #raw("RGBUnboundedSpectrum") 中所用等价、用于允许任意最大 RGB 值的缩放因子之外，#raw("RGBIlluminantSpectrum") 还会将给定波长处返回的值乘以该色彩空间标准光源在该波长处的值。光源光谱建模中一个不直观的方面是：均匀光谱在转换为 RGB 后通常并不对应中性白色。色彩空间总是假设观察者已适应某种环境光照，而这种光照会影响颜色感知以及中性色的概念。例如，常用的 D65 白点是对典型日光照明条件的平均。因此，为了再现具有目标颜色的光源，我们采用一种粗糙但有效的解决方案：将白点与合适的反射率光谱相乘。从概念上讲，这类似于透过一片有色胶片观察白色参考光源。它还确保了被白光照亮的白色物体在渲染图像中产生白色的像素值。

```
<<Spectrum Method Definitions>>+=
RGBIlluminantSpectrum::RGBIlluminantSpectrum(const RGBColorSpace &cs,
                                             RGB rgb)
    : illuminant(&cs.illuminant) {
    Float m = std::max({rgb.r, rgb.g, rgb.b});
    scale = 2 * m;
    rsp = cs.ToRGBCoeffs(scale ? rgb / scale : RGB(0, 0, 0));
}
```

因此，一个指向该光源的指针保存在成员变量中。

```
<<RGBIlluminantSpectrum Private Members>>=
Float scale;
RGBSigmoidPolynomial rsp;
const DenselySampledSpectrum *illuminant;
```

各种 #raw("Spectrum") 接口方法的实现如下；这里给出的是在单个波长处求值光谱分布的实现。一个细节是，它必须处理 #raw("nullptr") #raw("illuminant") 的情况——当 #raw("RGBIlluminantSpectrum") 被默认初始化时就会出现这种情况。此时，结果应为一个全零的光谱。

```
<<RGBIlluminantSpectrum Public Methods>>=
Float operator()(Float lambda) const {
    if (!illuminant) return 0;
    return scale * rsp(lambda) * (*illuminant)(lambda);
}
```

我们在此不给出 #raw("Sample()") 和 #raw("MaxValue()") 方法的实现，因为它们的实现与预期一致。

== 延伸阅读

McCluney 关于辐射度学的著作是该主题的优秀入门读物（McCluney 1994）。Preisendorfer（1965）也以通俗易懂的方式讲解了辐射度学，并深入探讨了辐射度学与光的物理学之间的关系。Nicodemus 等人（1977）对 BRDF、BSSRDF 以及可由它们导出的各种量进行了严谨的定义。

Moon 和 Spencer（1936, 1948）以及 Gershun（1939）的著作是辐射度学早期的经典入门文献。Lambert 在 18 世纪中叶关于光度学的开创性著作已由 DiLaura 译成英文（Lambert 1760）。

Preisendorfer（1965）将辐射传输理论与描述电磁场的麦克斯韦经典方程联系起来，Fante（1981）在该领域做了进一步的工作。在早期使用 Wigner 分布函数表示辐射亮度以建模波动效应的工作（Oh 2010；Cuypers 等 2012）的基础上，Steinberg 和 Yan（2021）最近提出了一种基于波动模型的全面光传输模型，包括光传输方程的一个推广。

正确实现辐射度计算可能颇为棘手：漏掉一个余弦因子，计算出的量就会与预期完全不同。调试这类问题可能非常耗时。Ou 和 Pellacini（2010）展示了如何利用 C++ 的类型系统将单位与这类计算中的每一项关联起来，例如，尝试将一个辐射亮度值与另一个表示辐照度的值相加会触发编译期错误。

McCluney（1994）和 Malacara（2002）的著作详细讨论了黑体辐射体和标准光源。标准光源定义于一份 CIE 技术报告（2004）中；Judd 等人（1964）提出了用于定义 D 系列标准光源的方法。

Wilkie 和 Weidlich（2011）指出，渲染中的常见做法是使用式（4.17）的黑体分布来建模光发射，而基尔霍夫定律即式（4.18）会更准确。他们还指出，当物体变热时，其 BRDF 往往会发生变化，这使得基尔霍夫定律更难采用，尤其是因为考虑温度变化对 BRDF 影响的模型通常并不存在。

==== 光谱表示

Meyer 是最早深入研究图形学中光谱表示的研究者之一（Meyer 和 Greenberg 1980；Meyer 等 1986）。Hall（1989）总结了截至 1989 年光谱表示技术的发展状况，Glassner 的《Principles of Digital Image Synthesis》（1995）则涵盖了 20 世纪 90 年代中期的相关内容。Hall（1999）、Johnson 和 Fairchild（1999）以及 Devlin 等人（2002）的综述文章是该主题早期工作的良好参考资料。

Borges（1991）分析了三刺激值表示用于光谱计算时引入的误差。人们开发了多种基于基函数表示光谱的方法，其中包括 Peercy（1993），他提出了一种技术，通过考虑场景中光源和反射物体的光谱分布，以依赖于场景的方式选择基函数。Rougeron 和 Péroche（1997）将场景中的所有光谱投影到一个层次基（Haar 小波）上，并证明这种自适应表示可以在期望的误差界限内使用。Ward 和 Eydelberg-Vileshin（2002）提出了一种方法，通过在渲染前仔细调整提供给系统的颜色值，来提升常规纯 RGB 渲染系统的光谱保真度。

Sun 等人（2001）研究了另一种光谱表示方法，他们将光谱分布划分为一个平滑的基分布和一组尖峰，并对两部分采用不同的表示，使用对分布各部分都行之有效的基函数。Drew 和 Finlayson（2003）应用了一种“尖锐”基，它是自适应的，并且具有这样的性质：在该基下计算两个函数的乘积不需要像许多其他基表示那样进行完整的矩阵乘法。

Walter 等人（1997）和 Morley 等人（2006）都描述了基于将单个波长与每条光路相关联的光传输算法。Evans 和 McCool（1999）用#emph[分层波长簇]对这些技术进行了推广，这实际上正是 #raw("SampledSpectrum") 和 #raw("SampledWavelengths") 中所实现的方法。

Radziszewski 等人（2009）指出，当色散等效应发生在非镜面界面时，不必终止所有次级光谱波长；他们证明了可以为单条路径计算所有波长的贡献，并使用多重重要性采样对结果进行加权。Wilkie 等人（2014）在波长域使用了等间距的点采样，并展示了该方法如何也可用于光子映射以及参与介质的渲染。

==== 颜色

关于人类视觉系统特性的背景知识，Wandell 关于视觉的著作是一个极好的起点（Wandell 1995）。Ferwerda（2001）概述了人类视觉系统在图形学中的应用，Malacara（2002）简明地概述了色彩理论以及人类视觉系统处理颜色的基本特性。Ciechanowski（2019）对色彩空间做了极佳的交互式介绍；他对 XYZ 色彩空间和色度的讲解影响了本书的相关论述。

人们已经开发出多种不同的方法，将色域之外的颜色映射到可在具有特定显示基色的设备上显示的颜色。这个问题可能以几种方式出现：颜色的色度可能超出可显示范围；其色度可能有效但亮度太高而无法显示；或者两者都超出范围。

关于如何处理色度不可显示的颜色的问题，可参见 Rougeron 和 Péroche 的综述文章，其中引用了许多相关方法（Rougeron 和 Péroche 1998）。Hall（1989）也讨论了这一主题。Morovi 的著作（2008）涵盖了该主题，Faridul 等人（2016）则撰写了较新的综述。

虽然能够显示宽强度范围的高动态范围显示器如今已开始问世，但其中大多数仍无法再现渲染图像中的全部亮度范围。这个问题可以通过#emph[色调再现]算法来解决，这类算法利用人类视觉响应模型来充分利用显示器可用的动态范围。自 Tumblin 和 Rushmeier（1993）的工作开始，该主题成为一个活跃的研究领域。Devlin 等人（2002）的综述文章总结了截至 2002 年该领域的大部分工作，并给出了原始论文的指引。另见 Reinhard 等人关于高动态范围成像的著作（2010），其中全面涵盖了截至 2010 年的这一主题。最近，Reinhard 等人（2012）开发了同时考虑准确亮度与颜色再现的色调再现算法，还考虑了显示器与观察环境；Eilertsen 等人（2017）则对视频色调映射算法进行了综述。

==== 从 RGB 到光谱

Glassner（1989b）在将 RGB 值转换为光谱分布方面做了早期工作。Smits（1999）基于“在这种扩展空间中进行线性插值往往会产生更平滑的反射光谱”这一观察，优化了离散反射光谱以再现原色（红、绿、蓝）及原色的组合（黄、青、品红、白）。Mallett 和 Yuksel（2019）给出了一个令人惊讶的结果，表明三个精心挑选的光谱的线性插值可以完全覆盖 sRGB 色域，尽管在平滑性上有一定代价。Meng 等人（2015）基于对色度 $x y$ 空间的密集采样，优化了一种高度平滑的光谱插值函数，使其使用不依赖于任何特定的 RGB 色域。

第 4.6.6 节所述方法由 Jakob 和 Hanika（2019）开发。有几个特性促成了在 #raw("pbrt") 中对它的选择：该光谱表示基于一个具有 3 个参数的平滑函数族（即与 RGB 相同的维度）。转换因此可以分两步进行：预处理步骤（例如逐纹素）将 RGB 值替换为多项式系数，而渲染时对性能敏感的求值只需少量浮点指令。Jung 等人（2019）扩展了这一方法，利用荧光来允许转换那些仅靠反射无法再现的高饱和度 RGB 值。

Peters 等人（2019）提出了一种基于傅里叶系数的平滑反射光谱的强大参数化方法。他们没有在截断傅里叶级数中使用这些系数（那样会产生振铃），而是基于矩理论来重建平滑且能量守恒的光谱。

上述方法都将平滑性作为核心设计约束。虽然自然光谱确实往往趋于平滑，但最大程度平滑的光谱并不一定最自然，尤其是当可以获得关于底层材质类型的更多信息时。Otsu 等人（2018b）处理了一个大型实测光谱数据库，使用主成分分析创建了一个数据驱动的插值函数。Tódová 等人（2021）在 Peters 等人（2019）基于矩的方法之上，预计算了一个高效的光谱插值函数，该函数被设计为对某些 RGB 输入能够再现用户指定的光谱。

=== 参考文献

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Borges, C. 1991. Trichromatic approximation for computer graphics illumination models. #emph[Computer Graphics (Proceedings of SIGGRAPH ’91)] #emph[25], 101–4.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[CIE Technical Report. 2004. Colorimetry. #emph[Publication 15:2004 (3rd ed.)], CIE Central Bureau, Vienna.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ciechanowski, B. 2019. Color spaces. https://ciechanow.ski/color-spaces/.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Cuypers, T., T. Haber, P. Bekaert, S. B. Oh, and R. Raskar. 2012. Reflectance model for diffraction. #emph[ACM Transactions on Graphics] #emph[31] (5), 122:1–11.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Devlin, K., A. Chalmers, A. Wilkie, and W. Purgathofer. 2002. Tone reproduction and physically based spectral rendering. #emph[Proceedings of Eurographics 2002], 101–23.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Drew, M., and G. Finlayson. 2003. Multispectral rendering without spectra. #emph[Journal of the Optical Society of America A] #emph[20] (7), 1181–93.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Eilertsen, G., R. K. Mantiuk, and J. Unger. 2017. A comparative review of tone-mapping algorithms for high dynamic range video. #emph[Computer Graphics Forum (Eurographics State of the Art Report)] #emph[36] (2), 565–92.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Evans, G., and M. McCool. 1999. Stratified wavelength clusters for efficient spectral Monte Carlo rendering. #emph[Proceedings of Graphics Interface 1999], 42–49.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Fante, R. L. 1981. Relationship between radiative-transport theory and Maxwell’s equations in dielectric media. #emph[Journal of the Optical Society of America] #emph[71] (4), 460–68.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Faridul, H. S., T. Pouli, C. Chamaret, J. Stauder, E. Reinhard, D. Kuzovkin, and A. Tremeau. 2016. Colour mapping: A review of recent methods, extensions and applications. #emph[Computer Graphics Forum] #emph[35] (1), 59–88.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ferwerda, J. A. 2001. Elements of early vision for computer graphics. #emph[IEEE Computer Graphics and Applications] #emph[21] (5), 22–33.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Gershun, A. 1939. The light field. #emph[Journal of Mathematics and Physics] #emph[18] (1-4), 51–151.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Glassner, A. 1989b. How to derive a spectrum from an RGB triplet. #emph[IEEE Computer Graphics and Applications] #emph[9] (4), 95–99.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Glassner, A. 1995. #emph[Principles of Digital Image Synthesis]. San Francisco: Morgan Kaufmann.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hall, R. 1989. #emph[Illumination and Color in Computer Generated Imagery]. New York: Springer-Verlag.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hall, R. 1999. Comparing spectral color computation methods. #emph[IEEE Computer Graphics and Applications] #emph[19] (4), 36–46.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Jakob, W., and J. Hanika. 2019. A low-dimensional function space for efficient spectral upsampling. #emph[Computer Graphics Forum (Proceedings of Eurographics)] #emph[38] (2), 147–55.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Johnson, G. M., and M. D. Fairchild. 1999. Full spectral color calculations in realistic image synthesis. #emph[IEEE Computer Graphics and Applications] #emph[19] (4), 47–53.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Judd, D. B., D. L. MacAdam, and G. Wyszecki. 1964. Spectral distribution of typical daylight as a function of correlated color temperature. #emph[Journal of the Optical Society of America] #emph[54] (8), 1031–40.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Jung, A., A. Wilkie, J. Hanika, W. Jakob, and C. Dachsbacher. 2019. Wide gamut spectral upsampling with fluorescence. #emph[Computer Graphics Forum] #emph[38] (4), 87–96.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Lambert, J. H. 1760. #emph[Photometry, or, On the Measure and Gradations of Light, Colors, and Shade]. The Illuminating Engineering Society of North America. Translated by David L. DiLaura in 2001.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Malacara, D. 2002. #emph[Color Vision and Colorimetry: Theory and Applications]. SPIE—The International Society for Optical Engineering. Bellingham, WA.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Mallett, I., and C. Yuksel. 2019. Spectral primary decomposition for rendering with sRGB reflectance. #emph[Eurographics Symposium on Rendering–DL-only and Industry Track].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[McCluney, W. R. 1994. #emph[Introduction to Radiometry and Photometry]. Boston: Artech House.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Meng, J., F. Simon, J. Hanika, and C. Dachsbacher. 2015. Physically meaningful rendering using tristimulus colours. #emph[Computer Graphics Forum (Proceedings of the 2015 Eurographics Symposium on Rendering)] #emph[34] (4), 31–40.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Meyer, G. W., and D. P. Greenberg. 1980. Perceptual color spaces for computer graphics. In #emph[Computer Graphics (Proceedings of SIGGRAPH ’80)], Volume 14, 254–61.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Meyer, G. W., H. E. Rushmeier, M. F. Cohen, D. P. Greenberg, and K. E. Torrance. 1986. An experimental evaluation of computer graphics imagery. #emph[ACM Transactions on Graphics] #emph[5] (1), 30–50.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Moon, P., and D. E. Spencer. 1936. #emph[The Scientific Basis of Illuminating Engineering]. New York: McGraw-Hill.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Moon, P., and D. E. Spencer. 1948. #emph[Lighting Design]. Reading, Massachusetts: Addison-Wesley.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Morley, R. K., S. Boulos, J. Johnson, D. Edwards, P. Shirley, M. Ashikhmin, and S. Premoze. 2006. Image synthesis using adjoint photons. In #emph[Proceedings of Graphics Interface 2006], 179–86.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Morovi, J. 2008. #emph[Color Gamut Mapping]. New York: John Wiley & Sons.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Nicodemus, F., J. Richmond, J. Hsia, I. Ginsburg, and T. Limperis. 1977. #emph[Geometrical Considerations and Nomenclature for Reflectance]. NBS Monograph 160, Washington, D.C.: National Bureau of Standards, U.S. Department of Commerce.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Oh, S. B., S. Kashyap, R. Garg, S. Chandran, and R. Raskar. 2010. Rendering wave effects with augmented light field. #emph[Computer Graphics Forum] (#emph[Eurographics 2010]) #emph[29] (2), 507–16.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Otsu, H., M. Yamamoto, and T. Hachisuka. 2018b. Reproducing spectral reflectances from tristimulus colours. #emph[Computer Graphics Forum] #emph[37] (6), 370–381.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ou, J., and F. Pellacini. 2010. SafeGI: Type checking to improve correctness in rendering system implementation. #emph[Computer Graphics Forum (Proceedings of the 2010 Eurographics Symposium on Rendering)] #emph[29] (4), 1267–77.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Peercy, M. S. 1993. Linear color representations for full spectral rendering. #emph[Computer Graphics (SIGGRAPH ’93 Proceedings)], Volume 27, 191–98.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Peters, C., S. Merzbach, J. Hanika, and C. Dachsbacher. 2019. Using moments to represent bounded signals for spectral rendering. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[38] (4), 136:1–14.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Preisendorfer, R. W. 1965. #emph[Radiative Transfer on Discrete Spaces]. Oxford: Pergamon Press.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Radziszewski, M., K. Boryczko, and W. Alda. 2009. An improved technique for full spectral rendering. #emph[Journal of WSCG] #emph[17] (1-3), 9–16.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Reinhard, E., G. Ward, P. Debevec, S. Pattanaik, W. Heidrich, and K. Myszkowski. 2010. #emph[High Dynamic Range Imaging: Acquisition, Display, and Image-Based Lighting]. San Francisco: Morgan Kaufmann.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Reinhard, E., T. Pouli, T. Kunkel, B. Long, A. Ballestad, and G. Damberg. 2012. Calibrated image appearance reproduction. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia 2012)] #emph[31] (6), 201:1–11.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Rougeron, G., and B. Péroche. 1997. An adaptive representation of spectral data for reflectance computations. In #emph[Eurographics Rendering Workshop 1997], 126–38.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Rougeron, G., and B. Péroche. 1998. Color fidelity in computer graphics: A survey. #emph[Computer Graphics Forum] #emph[17] (1), 3–16.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Smits, B. 1999. An RGB-to-spectrum conversion for reflectances. #emph[Journal of Graphics Tools] #emph[4] (4), 11–22.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Steinberg, S., and L.-Q. Yan. 2021. A generic framework for physical light transport. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[40] (4), 139:1–20.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Sun, Y., F. D. Fracchia, M. S. Drew, and T. W. Calvert. 2001. A spectrally based framework for realistic image synthesis. #emph[The Visual Computer] #emph[17] (7), 429–44.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Tódová, L., A. Wilkie, and L. Fascione. 2021. Moment-based constrained spectral uplifting. #emph[Proceedings of the Eurographics Symposium on Rendering], 215–24.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Tumblin, J., and H. E. Rushmeier. 1993. Tone reproduction for realistic images. #emph[IEEE Computer Graphics and Applications] #emph[13] (6), 42–48.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Walter, B., P. M. Hubbard, P. Shirley, and D. F. Greenberg. 1997. Global illumination using local linear density estimation. #emph[ACM Transactions on Graphics] #emph[16] (3), 217–59.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wandell, B. 1995. #emph[Foundations of Vision]. Sunderland, Massachusetts: Sinauer Associates.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ward, G., and E. Eydelberg-Vileshin. 2002. Picture perfect RGB rendering using spectral prefiltering and sharp color primaries. In #emph[Proceedings of 13th Eurographics Workshop on Rendering], 117–24.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wilkie, A., and A. Weidlich. 2011. A physically plausible model for light emission from glowing solid objects. #emph[Computer Graphics Forum (Proceedings of the 2011 Eurographics Symposium on Rendering)] #emph[30] (4), 1269–76.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wilkie, A., S. Nawaz, M. Droske, A. Weidlich, and J. Hanika. 2014. Hero wavelength spectral sampling. #emph[Computer Graphics Forum (Proceedings of the 2014 Eurographics Symposium on Rendering)] #emph[33] (4), 123–31.]]

#v(0.25em)

== 习题

+ 一个发射单一波长 $lambda = 600 upright("nm")$ 光的 50 瓦灯泡在 1 秒内会发射多少个光子？

+ 计算一个点处的辐照度，该点正上方 $h$ 单位处有一个单位半径的圆盘，其具有恒定的 10 W/$upright(m)^(2) upright("sr")$ 的出射辐射亮度。请计算两次：一次作为对立体角的积分，一次作为对面积的积分。（提示：如果结果起初不一致，请参见 A.5.1 节。）

+ 类似地，计算一个点处的辐照度，该点由一个出射辐射亮度为 10 W/$upright(m)^(2) upright("sr")$ 的正方形四边形产生，该四边形边长为 1，且沿其表面法线方向位于该点正上方 1 单位处。

+ 修改 #raw("SampledSpectrum") 类，使其同时存储与样本及其 PDF 相关联的波长。使用 #raw("pbrt") 的断言宏，添加检查以确保不会使用与不同波长相关联的 #raw("SampledSpectrum") 值进行计算。测量 #raw("pbrt") 在有和没有你的修改时的性能。运行时开销有多大？你在 #raw("pbrt") 中发现了任何 bug 吗？


