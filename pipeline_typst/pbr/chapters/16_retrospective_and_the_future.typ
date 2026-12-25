// 16 Retrospective and the Future
#import "../cetz_figs.typ": *
= 第 16 章 回顾与未来

在这最后一章中，我们首先回顾 #raw("pbrt") 这些年来的演变，并讨论计算机硬件的进步如何影响了它的设计与性能。然后我们概述渲染系统的一些其他可选架构，最后简要回顾本系统被采用的情况及其影响。

== 16.1 pbrt 这些年来的发展

在本书的四个版本以及随之而来的四个版本的 #raw("pbrt") 中，许多东西都发生了变化：路径追踪虽然从一开始就存在，但直到第三版才成为默认的积分技术。此外，前两版用大量篇幅介绍了诸如辐照度缓存之类的技术，它们在邻近点之间复用间接光照计算以缩短渲染时间。如今，除了光子映射之外，所有这些技术都已被移除，因为采样算法不断改进、计算机速度大幅提升，使得路径追踪及相关方法成为当今最合适的关注焦点。

随着时间推移，系统整体上有了大量改进——我们采用了随着算法发展以及我们自身对如何编写优秀渲染器理解加深而出现的更有效的算法；值得注意的是，用于生成采样模式以及对 BSDF 和光源进行重要性采样的技术，如今已远优于项目之初。这些改进也带来了额外的复杂度：系统的第一个版本 #raw("pbrt-v1") 大约有 20,000 行代码（不含表格化数据和自动生成的解析源文件）。按同样方式统计，本版本刚超过 60,000 行代码，不过其中一部分增长源于各种新特性的加入，例如次表面散射、体积光传输、#raw("RealisticCamera")，以及 #raw("Curve") 和 #raw("BilinearPatch") 图元。

尽管底层算法不断改进，系统的骨架却变化不大——#raw("Integrator") 一直是求解光传输方程的核心，而许多核心接口类型，如 #raw("Shape")、#raw("Light")、#raw("Camera")、#raw("Filter") 和 #raw("Sampler")，也始终存在并承担着同样的职责，尽管它们的接口和运作方式在此过程中有所改变。如今回看 #raw("pbrt-v1")，我们仍能找到许多自项目之初便存在、至今未变的代码片段。

为了量化 #raw("pbrt") 的算法改进，我们重新启用了 #raw("pbrt-v1")，并将它与本书所描述的 #raw("pbrt") 版本进行比较，渲染了图 16.1 所示的场景。#footnote[这在许多方面都不是精确的比较。其中包括：#raw("pbrt") 现在是光谱渲染器，而此前它使用 RGB 进行光照计算；诸如 #raw("CoatedDiffuseMaterial") 的材质现在需要随机求值；它的采样算法已经好了很多，但计算量也更大；此外，光线求交计算在几何鲁棒性方面的改进也带来了一些性能代价（第 6.8.8 节）。尽管如此，我们认为这些结果在趋势上仍然成立。] 最新版本的 #raw("pbrt") 使用路径追踪渲染该场景所需的时间比 #raw("pbrt-v1") 长 $1.47 ×$，但相对于参考图像的均方误差（MSE）改善了超过 $4.42 ×$。综合来看，仅凭算法改进，蒙特卡洛效率就提高了 $3.05 ×$。

#figure(
  [
#grid(
  columns: (1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Retrospective_and_the_Future__tt-v1-ref.svg", width: 100%)), align(center, text(size: 8pt)[(a) pbrt-v1 参考图])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Retrospective_and_the_Future__tt-v1.jpg", width: 100%)), align(center, text(size: 8pt)[(b) pbrt-v1])),
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Retrospective_and_the_Future__tt-v4-ref.svg", width: 100%)), align(center, text(size: 8pt)[(c) pbrt-v4 参考图])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Retrospective_and_the_Future__tt-v4.jpg", width: 100%)), align(center, text(size: 8pt)[(d) pbrt-v4])),
)
  ],
  caption: [图 16.1：由环境贴图照明的 Audi TT 汽车模型。(a) 参考图像，使用 #raw("pbrt-v1") 渲染，每像素 64k 个采样。(b) 使用 #raw("pbrt-v1") 渲染，每像素 16 个采样。(c) 参考图像，使用 #raw("pbrt-v4") 渲染，每像素 64k 个采样。(d) 使用 #raw("pbrt-v4") 渲染，每像素 16 个采样。（由于自 #raw("pbrt-v1") 以来材质模型发生了变化，预计图像会有一些差异。）从 (b) 到 (d) 的噪声降低非常显著；这完全归功于 #raw("pbrt") 生命周期期间采样算法和蒙特卡洛积分算法的改进。#emph[（汽车模型由 Marko Dabrovic 和 Mihovil Odak 提供。）]],
  numbering: none,
  gap: 8pt,
)

自 #raw("pbrt-v1") 以来，计算机计算能力的变化对渲染性能产生了更大的影响。#raw("pbrt") 在 20 世纪 90 年代末期的早期开发工作，很大一部分是在配备单核 366 MHz Pentium II CPU 的笔记本电脑上完成的。最新版本的一部分开发工作则是在一个拥有 32 个 CPU 核心的系统上进行的，每个核心的时钟频率都是前者的十倍，达到 3.7 GHz。

处理器时钟速度提高十倍，并不能完整说明 CPU 核心性能的变化：这些年来出现了许多微架构改进，例如更好的分支预测器、更积极的乱序执行以及多发射流水线。缓存容量也变大了，编译器同样有所改进。Rupp（2020）收集的数据提供了一种衡量总体改进的方式：从 1999 年到 2019 年末，以 SPECInt 基准测试（Standard Performance Evaluation Corporation 2006）衡量的单线程 CPU 性能提高了超过 $40 ×$。尽管 SPECInt 与 #raw("pbrt") 并不相同，我们仍然估计，综合单线程性能的提升以及多出 $32 ×$ 个可用核心，这两台计算机之间的总体性能差异远远超过 1000 倍。

$1,000 ×$ 的加速带来了极其巨大的影响。这意味着，过去在那台笔记本电脑上需要一小时才能完成的渲染，现在大约三秒就能完成。反过来，如今在 32 核系统上耗时一小时、令人痛苦的渲染计算，在那台笔记本电脑上需要难以忍受的 42 天。免得读者同情我们在早期不得不忍受如此缓慢的硬件，不妨想想 Kajiya 用于生成第一批路径追踪图像的 IBM 4341：它的浮点性能大约比我们笔记本电脑的 CPU 慢 $250 ×$，即 4341 约为 0.2 MFLOPS（Dongarra 1984），而 Pentium II 约为 50 MFLOPS（Longbottom 2017）。如果考虑在 GPU 上进行光线追踪，其中 #raw("pbrt") 通常比在 32 核 CPU 上快 10–20$×$，那么我们可以估计，如今进行路径追踪的速度大约比 Kajiya 当时快 $2,500,000 ×$。换句话说，如今 GPU 上的 #raw("pbrt") 只需大约十秒，就能完成他的计算机需要一年才能完成的渲染工作。

== 16.2 设计替代方案

#raw("pbrt") 只是渲染系统设计空间中的一个点。我们早期做出的基本决策——使用光线追踪作为几何可见性算法，将物理正确性作为系统的基石，以及将蒙特卡洛作为数值积分的主要方法——都对系统设计产生了深远影响。

编写渲染器有许多种方式，而最佳方案取决于许多因素：可移植性是否重要，还是系统可以只针对某一种类型的计算机系统？交互是否是必需的要求，还是渲染器采用批处理模式？时间是否受到约束（例如要求维持固定帧率），还是必须持续渲染直到达到特定质量水平？系统是否必须能够渲染任何场景，无论其多么复杂，还是可以对输入施加限制？

在整本书中，只要我们意识到存在重要的设计替代方案，或者我们在实现中做出了某种权衡，而对于目标不同于 #raw("pbrt") 的渲染系统，这种权衡很可能会采用不同做法，我们就尽量在章节末尾加入一道练习题。因此，即使你不打算做这些练习，也值得读一读。除了这些练习之外，我们还将讨论一些基于路径追踪的渲染系统中更为激进的设计替代方案；如果你正在亲自设计渲染器，了解这些方案会很有帮助。

=== 16.2.1 核外渲染

只要加速结构构建得当，光线追踪的一项优势就是，光线与图元求交所花费的时间会随着场景复杂度的增加而缓慢增长。因此，光线追踪器所能处理的最大复杂度，可能更多受内存而非计算能力的限制。由于光线在很短时间内可能穿过场景中的许多不同区域，虚拟内存在对复杂场景进行光线追踪时往往表现不佳，因为由此产生的内存访问模式是不连贯的。

提高渲染器所能处理的潜在复杂度的一种方法，是减少存储场景所使用的内存。例如，#raw("pbrt") 目前使用约 3.3 GB 的内存来存储图 7.2 中景观场景的 2400 万个三角形及其 BVH。这相当于平均每个三角形占用 148 字节。我们此前编写过一些光线追踪器，对于这类场景，平均每个三角形只需 40 字节，这相当于减少了 $3.7 ×$。降低内存开销需要仔细关注整个系统中的内存使用情况。例如，在前面提到的系统中，我们有三种不同的 #raw("Triangle") 实现：一种使用 8 位 #raw("uint8_t")s 存储顶点索引，一种使用 16 位 #raw("uint16_t")s，另一种使用 32 位 #raw("uint32_t")s。系统会在运行时选择足以覆盖网格中顶点索引范围的最小索引大小。Deering 关于几何压缩的论文（Deering 1995）和 Ward 的压缩颜色格式（Ward 1992）都为这方面的思考提供了很好的启发。有关更节省内存的加速结构表示方法，请参见第 7 章的“进一步阅读”部分。

如果场景的某些部分在从特定视点渲染时永远用不到，那么按需加载几何体和纹理也可以降低内存需求。这种方法的另一个优点是渲染往往能更快地启动。更进一步，可以缓存纹理（Peachey 1990）或几何体（Pharr and Hanrahan 1996），在内存中保存固定数量的数据，并在缓存已满时丢弃最近未被访问的内容。这种方法对于包含大量细分几何体的场景尤其有用，因为像细分曲面这样紧凑的高层形状表示可能会展开成数量庞大的三角形：当可用内存不足时，可以丢弃其中一部分几何体，并在需要时重新生成。随着每秒可提供数 GB 读取带宽的经济型闪存存储的出现，这种方法变得更具吸引力。

通过重排被追踪的光线以改善其空间（进而内存）一致性，可以显著提升这类缓存的性能（Pharr et al. 1997）。Christensen et al.（2003）描述了一种更易实现且更有效的改善缓存行为的方法，他们编写了一个在几何缓存中使用场景几何体简化表示的光线追踪器。最近，Yoon et al.（2006）、Budge et al.（2009）、Moon et al.（2010）和 Hanika et al.（2010）针对这一问题开发了改进的方法。关于在计算间接光照时如何使用简化场景表示的早期示例，参见 Rushmeier, Patterson, and Veerasamy（1993）。

迪士尼的 #emph[Hyperion] 渲染器就是一个面向电影长片的渲染器示例，它维护大量活跃光线并对其进行排序，以改善几何体和纹理缓存访问的一致性。其实现细节参见 Eisenacher et al.（2013）和 Burley et al.（2018）的论文。

=== 16.2.2 预着色的微多边形网格

电影长片制作所需的另一种复杂度体现在表面着色上；与 #raw("pbrt") 相当简单的纹理混合能力不同，制作级渲染器通常提供程序化着色语言，使得在用户提供的着色器程序中，可以通过组合多张图像贴图以及噪声函数等生成的程序化图案来计算材质参数。对这些着色器的求值可能成为渲染开销的主要组成部分。

Weta Digital 的 #emph[Manuka] 渲染器针对这一挑战实现了一种创新方案，相关内容在 Fascione et al.（2018）的论文中有所描述。在第一个渲染阶段，#emph[Manuka] 将所有场景几何体细分为由#emph[微多边形]（亚像素大小的三角形）组成的网格。（这一方法受到 Reyes 渲染算法的启发（Cook et al. 1987）。）随后在多边形顶点处求值程序化着色器，并将得到的材质参数存储起来。

然后路径追踪基于这些微多边形进行。在每个交点处无需进行着色器求值，而是从附近顶点插值材质参数来实例化 BSDF。由于微多边形是亚像素大小的，因此不在实际交点处求值表面着色器不会产生可见误差。

如果渲染过程中需要着色的光线求交总数大于微多边形的数量，这种方法通常是划算的。它还带来额外的好处：纹理图像贴图的访问具有一致性，并且在第一阶段可以同时在许多顶点处求值着色器，这使得工作负载适合 SIMD 处理。这种方法的缺点包括：如果场景中相当一部分几何体被遮挡而在渲染期间从未被访问，那么生成那些微多边形网格的工作就白费了。此外，由于存在第一阶段计算，启动时间会增加，从而在显示初始像素值之前需要等待更长时间。缓存预着色的微多边形网格可以缓解这一问题。

Munkberg et al.（2016）描述了一种相关的方法，他们在渲染过程中将着色结果缓存到表面纹理中。这些缓存值可以在动画的多个帧之间复用，并用于加速景深等渲染效果。

=== 16.2.3 数据包追踪

关于并行追踪的早期工作集中在多处理器（Cleary et al. 1983；Green and Paddon 1989；Badouel and Priol 1989）和计算机集群（Parker et al. 1999；Wald et al. 2001a, 2001b, 2002, 2003）上。

近年来，随着多核 CPU 成为常态，以及 CPU 通过更宽的 SIMD 向量单元增加了计算能力，高性能 CPU 光线追踪研究一直聚焦于有效利用多核与 SIMD 向量并行性。在单台计算机的多个 CPU 核心上并行化光线追踪并不太难；#raw("pbrt") 所使用的屏幕空间分解就是一种常见方法。而要充分利用 SIMD 单元则更为棘手；为了避免相应的代码复杂度，#raw("pbrt") 并未尝试这样做。

当前 CPU 上典型的 SIMD 宽度为 8 到 16 个 32 位 #raw("float")。因此，要发挥 CPU 的全部性能潜力，就必须有效地使用 SIMD。要充分利用 SIMD 向量单元，通常需要将整个计算以#emph[数据并行]的方式表达，即同时对许多数据元素执行相同的计算。在光线追踪器中提取数据并行性的一种自然方式是让每个处理核心一次负责追踪 $n$ 条光线，其中 $n$ 至少等于 SIMD 宽度。这样，每个 SIMD 向量通道只负责一条光线，每条向量指令对它所负责的每条光线执行一次标量计算。因此，高 SIMD 利用率便自然而然地实现了，至少在某些光线需要与其他光线不同的计算之前是如此。

这种方法即#emph[数据包追踪]（packet tracing），最早由 Wald et al.（2001a）提出，此后得到了广泛采用。在数据包追踪器中，加速结构遍历算法的实现方式是：只要数据包中有#emph[任意]一条光线穿过某个节点，就访问该节点；叶子节点中的图元则与数据包中的所有光线进行求交测试，依此类推。

Reshetov 等人（2005）推广了光线包追踪，表明将来自同一原点的许多光线汇聚成一个视锥体，再用该视锥体遍历加速结构，可以实现性能极高的光线追踪；随着遍历到达树的较低层级，他们会将视锥体细分为子视锥体，最终细化为单条光线。Reshetov（2007）后来提出了一种高效求光线集合与加速结构叶节点中三角形集合交的方法：为这些光线生成一个视锥体，并用它进行第一轮剔除。关于利用光线视锥体和光线包高效处理阴影光线的方法，参见 Benthin 和 Wald（2009）。

虽然光线包追踪对那些在加速结构中大多沿相同路径传播的相干光线集合很有效，但对于非相干光线集合，其效果要差得多，而这类光线在全局光照算法中很常见。为了解决这个问题，Christensen 等人（2006）、Ernst 和 Greiner（2008）、Wald 等人（2008）以及 Dammertz 等人（2008）提出，每次只让单条光线遍历加速结构，但在层次结构的每一步中同时用该光线测试多个包围盒，以此提高 SIMD 效率。Fuetterling 等人将这类方法扩展到了某些较新 CPU 上提供的 16 路 SIMD 单元（Fuetterling 等人，2017）。

Wald 等人（2014）的论文介绍了 #emph[Embree]，它是一个高性能开源渲染系统，既支持光线包追踪，也支持在 CPU 上高效地遍历单条光线。另见 Benthin 等人（2011）的论文，该文讨论了如何在这两种方法之间取得平衡。

解决光线非相干问题的另一种方法是对小批非相干光线重新排序，以提高 SIMD 效率；这一方向的代表性工作包括 Mansson 等人（2007）、Boulos 等人（2008）、Gribble 和 Ramani（2008）以及 Tsakok（2009）的论文。最近，Barringer 和 Akenine-Möller（2014）开发了一种 SIMD 光线遍历算法，在光线数量很大时带来了显著的性能提升。

要将 SIMD 有效应用于渲染计算的其余部分，通常需要对工作进行排序以提高相干性；例如，参见 Áfra 等人在流水线阶段之间对材质排序以提高 SIMD 利用率的方法（Áfra 等人，2016）。第 15 章“延伸阅读”一节中讨论的高效 GPU 光线追踪所采用的许多相同原则同样适用。

这些算法在实现时往往会显式地进行 SIMD 向量化：求交函数被编写为显式接收若干条光线作为参数，而不只是接收单条光线，诸如此类。相比之下，正如我们在第 15 章中所见，为 GPU 编写的程序中的并行性通常是隐式的：代码的写法仿佛它每次只处理一条光线，但底层硬件实际上会并行执行它。

在 CPU 上也可以使用这种隐式模型。Parker 等人（2007）的光线追踪着色语言就是将一种隐式数据并行语言编译为 CPU 上的 SIMD 指令集的示例。另见 Georgiev 和 Slusallek（2008）的工作，他们利用 C++ 中的泛型编程技术实现了一个高性能光线追踪器，并将光线包等细节很好地隐藏起来。Pharr 和 Mark（2012）的论文介绍了 #raw("ispc")，它为 CPU 向量单元提供了一种通用的“单程序多数据”（SPMD）语言，同样支持这种模型。由 DreamWorks 开发的 #emph[MoonRay] 渲染系统使用 #raw("ispc") 来面向 CPU SIMD 单元。Lee 等人（2017）的论文描述了它的实现，并讨论了计算表面着色器时维持数据并行计算这一重要问题。

如果渲染系统能够一次提供许多光线用于求交测试，那么除了光线包追踪之外，还有多种其他选择。例如，Keller 和 Wächter（2011）以及 Mora（2011）描述了在完全没有加速结构的情况下，将大量光线与场景几何体求交的算法。这些算法会递归地划分图元和光线，直到剩下较小的光线集合和图元集合，然后再执行求交测试。Áfra（2012）和 Nabata 等人（2013）描述了对这种方法的改进。

=== 16.2.4 交互式渲染与动画渲染

#raw("pbrt") 在很大程度上是一个逐帧渲染系统。专门面向动画的渲染器，或允许用户与正在渲染的场景进行交互的渲染器，运行时所受的约束有很大不同，因而会形成不同的设计。

交互式渲染系统还面临一项额外挑战：由于用户能够修改场景，待渲染的场景可能直到临近渲染时才会确定。快速构建或重新拟合加速结构的算法至关重要，而且为了达到目标帧率，可能还需要限制追踪的光线数量。因此，任务是在光线数量固定的情况下生成尽可能好的图像，这就要求能够从预算中分配光线。由于当前硬件通常无法以实时速率追踪足够多的光线来生成无噪声的路径追踪图像，这类系统通常还会将降噪算法深度集成到其显示流水线中。

为动画渲染一系列图像的系统有机会在时间维度上跨帧复用信息，复用对象既可以是像素值本身，也可以是表示场景中光分布的数据结构。Ghosh 等人（2006）描述了这一思想的一个早期应用，他们将其用于渲染由环境光源照明的光泽表面。Scherzer 等人（2011）对截至 2011 年这一领域的工作进行了全面综述。

近期应用时间复用的技术示例包括 SVGF 降噪算法（Schied 等人，2017、2018），它会在合适时跨帧复用重投影后的像素颜色；以及 ReSTIR 直接光照技术（Bitterli 等人，2020），它会在相邻像素和动画帧之间复用光照采样，从而显著提高包含许多光源的场景中的直接光照质量。这一领域的其他近期工作包括 Dittebrandt 等人的时间采样复用方法（2020）、Hasselgren 等人的时间自适应采样与降噪算法（2020），以及 Ouyang 等人（2021）将 ReSTIR 扩展到路径追踪间接光照的工作。

=== 16.2.5 专用编译

OptiX 由 Parker 等人（2010）提出，具有一个有趣的系统结构：它是内置功能（例如构建加速结构以及在其中遍历光线）与用户提供的扩展代码（例如形状求交和表面着色）的结合。多年来，许多渲染器都允许这种形式的用户扩展，通常通过某种插件架构实现。OptiX 的独特之处在于，它使用运行时编译系统构建，在优化之前将所有这些代码汇集在一起。

由于编译器在生成最终代码时能够看到整个系统，因此生成的定制渲染器可以自动以多种方式进行特化。例如，如果表面着色代码从不使用 $(u , v)$ 纹理坐标，那么在三角形形状求交测试中计算它们的代码就可以作为死代码被优化掉。再比如，如果光线的 time 字段从未被访问，那么设置它的代码甚至该结构成员本身都可以被消除。这种方法能够实现手动难以达到的特化程度（以及由此带来的性能提升），至少对于多于单一系统变体的情况是如此。

#emph[Rodent] 系统实现了一种更为激进的特化方法，该方法在 Pérard-Gayot 等人（2019）的一篇论文中有所描述，该论文还回顾了此前针对图形计算特化的相关工作。#emph[Rodent] 根据给定的场景描述对整个渲染器进行特化，消除不必要的逻辑以提升性能。

== 16.3 新兴主题

渲染研究仍然是一个充满活力的领域，从前几章末尾“延伸阅读”部分的篇幅之长就可见一斑。除了前面讨论的主题之外，还有两个重要的新兴渲染研究领域是本书未曾涉及的——逆向与可微渲染，以及机器学习技术在图像合成中的应用。这些领域的研究进展迅速，因此我们认为现在就在 #raw("pbrt") 中实现相关技术并在书中讨论为时尚早；无论我们选择哪些算法，很可能在一两年内就会过时。不过，鉴于这些领域的活跃程度，我们将对各自的概况做简要总结。

=== 16.3.1 逆向与可微渲染

本书到目前为止关注的是#emph[正向]渲染，即渲染算法将输入的场景描述（“$upright(x)$”）转换为在相应虚拟世界中拍摄的合成图像（“$upright(y)$”）。假设底层计算在多次运行之间保持一致，我们可以把整个过程看作对一个复杂函数 $f : cal(X) → cal(Y)$ 的求值，它满足 $f (upright(x)) = upright(y)$。基于物理的正向渲染方法的主要吸引力在于，它们能够考虑全局光传输效应，从而提升输出图像 $upright(y)$ 的视觉真实感。

然而，许多应用需要的是#emph[逆向] $f^(-1) (upright(y)) = upright(x)$，即推断出与给定图像 $upright(y)$ 相一致的场景描述 $upright(x)$，而该图像可能是真实世界的照片。需要这种逆运算的领域包括自动驾驶、机器人学、生物医学成像、显微成像、建筑设计等等。

求值 $f^(-1)$ 是一个极其困难且充满歧义的问题：例如，表面上的一个亮点可能由纹理或形状变化、来自光源的照明、来自另一物体的聚焦反射，或者仅仅是其他位置全部处于阴影之中来解释。消除这种歧义需要对场景的多次观测，以及能够考虑光传输与散射相互关联本质的重建技术。换言之，基于物理的方法不仅是可取的——它们是先决条件。

在某些情况下可以直接求逆 $f$，但这往往需要大幅度的简化假设：以 X 射线 CT 扫描仪采集的测量数据为例，它们需要进一步处理才能揭示样本的内部结构。（X 射线与可见光一样都是电磁辐射，只是其波长要短得多，在 0.1–10nm 范围内。）这种重建的标准方法假设介质是纯吸收的，在这种情况下，只需对所有数据做一次遍历即可求得三维密度。然而，当致密的骨骼或金属碎片反射了部分 X 射线时，这种近似求逆会产生伪影。

由 #raw("pbrt") 这类基于物理的渲染器计算的函数 $f$ 超出了这种显式求逆的能力范围。此外，能够完美复现从一组给定视点所见图像的场景可能根本不存在。因此，逆向渲染方法转而求解如下形式的松弛最小化问题：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ upright(x)^(∗) = upright("argmi") upright(n)_(upright(x) ∈ cal(X)) g (f (upright(x))) , $, text(size: 8.5pt)[( 16.1 )])

其中 $g : cal(Y) → bold(R)$ 指的是#emph[损失函数]，用于量化场景 $upright(x)$ 渲染图像的质量。例如，可以使用定义 $g (upright(y)') = ‖ upright(y)' - upright(y) ‖$ 来度量与参考图像 $upright(y)$ 之间的 $L_(2)$ 距离。这种类型的优化通常被称为#emph[分析合成法]（analysis-by-synthesis），因为它依赖于反复的模拟（合成）来获得对逆问题的理解。该方法很容易推广到多个视点的同时优化。通常还会在等式右侧添加一个仅依赖于场景参数的额外#emph[正则化]项 $R (upright(x))$，以编码关于合理参数范围的先验知识。与进一步的计算进行组合也是可行的：例如，我们可以改为优化 $g (f (N (upright(w))))$，其中 $upright(x) = N (upright(w))$ 是一个神经网络，它根据学习到的参数 $upright(w)$ 生成场景 $upright(x)$。

无论是否有这些扩展，式（16.1）中的非线性优化问题仍然过于困难，无法一步求解，必须使用迭代方法处理。关于迭代方法的常见注意事项在此同样适用：迭代方法需要一个初始猜测，并且可能不会收敛到最优解。这意味着选择初始配置以及纳入先验信息（有效参数范围、解的预期平滑性等）都是任何逆向渲染任务中的重要步骤。损失函数 $g : cal(Y) → bold(R)$ 的选择和场景的参数化方式也会对优化问题的凸性产生显著影响（例如，直接优化三角网格往往特别脆弱，而隐式表面表示则表现更好）。

真实的场景描述由数百万个浮点值组成，这些值共同规定了形状、BSDF、纹理、体积、光源和相机。每个值都会为一个极高维的优化域贡献一个自由度（例如，一个带有 $768 × 768$ RGB 图像映射纹理的四边形，会给 $cal(X)$ 增加大约 170 万个维度）。对如此高维的空间进行系统化探索是不可能的，因此基于梯度的优化成为解决这一问题的首选方法。梯度在这里极具价值，因为它给出了最速下降方向，能够引导优化过程走向场景参数空间中质量更高的区域。

下面考虑这一问题中最基本的梯度下降更新方程：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ upright(x) ← upright(x) - alpha frac(∂, ∂ upright(x)) g (f (upright(x))) , $, text(size: 8.5pt)[( 16.2 )])

其中 $alpha$ 表示步长。通过链式法则，这一优化的一次迭代可以拆分为四个各自更简单的步骤：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ mat(delim: #none, align: #left, upright(y), ← f (upright(x)) ,; delta_(upright(y)), ← J_(g) (upright(y)) ,; delta_(upright(x)), ← delta_(upright(y)) ⋅ J_(f) (upright(x)) ,; upright(x), ← upright(x) + alpha delta_(upright(x)) ,) $, text(size: 8.5pt)[( 16.3 )])

其中 $J_(f) ∈ bold(R)^(m × n)$ 和 $J_(g) ∈ bold(R)^(1 × m)$ 分别是渲染算法和损失函数的雅可比矩阵，$n$ 和 $m$ 分别表示场景参数和渲染像素的数量。这四个步骤对应于：

+ 渲染场景 $upright(x)$ 的图像。

+ 对损失函数求导，得到图像空间梯度向量 $delta_(upright(y))$。（该向量中的正分量表示，增大渲染图像中对应像素的值会降低损失；负分量的情况与之相反。）

+ 将图像空间梯度 $delta_(upright(y))$ 转换为参数空间梯度 $delta_(upright(x))$。

+ 执行一个梯度步。



在实际应用中，第 4 步通常会采用比式 (16.3) 中更复杂的下降变体，例如引入逐变量动量并跟踪梯度的方差，常用的 #emph[Adam]（Kigma 和 Ba，2014）优化器就是这样做的。在优化域上施加一种度量来对梯度步进行预条件化，可以显著加快收敛；Nicolet 等人（2021）在可微网格优化的案例中展示了这一点。

第三步需要计算向量-矩阵乘积 $delta_(upright(y)) ⋅ J_(f)$，这是这一流程中的主要挑战。在规模为 $m × n$ 时，渲染算法的雅可比矩阵 $J_(f)$ 过于庞大，既无法存储，甚至也无法计算，因为 $n$ 和 $m$ 都可能包含数百万个元素。因此，新兴的#emph[可微渲染]领域中的方法会直接计算这一乘积，而从不构造矩阵 $J_(f)$。本小节余下部分将回顾这些方法的发展历史和基本原理。

为完整起见，我们指出，已有大量技术利用导数来改进或加速基于物理的渲染过程；这些内容将在全书各处的“延伸阅读”章节中讨论。下文中，我们只关注用于逆问题的参数导数。

逆问题在计算机视觉中具有核心地位，因此，可微渲染的起源以及近年来的许多进展都出现在这一领域也就不足为奇了：继 Loper 和 Black（2014）关于 #emph[OpenDR] 的开创性工作之后，人们提出了许多近似可微渲染技术，并将其应用于具有挑战性的反演任务。例如，Rhodin 等人（2015）通过优化由高斯函数组成的半透明介质来重建人体姿态。Kato 等人（2018）和 Liu 等人（2019a）提出了不同的方法，将平滑性引入传统的光栅化管线。Laine 等人（2020）最近提出了一种高效的模块化 GPU 加速光栅化器，该光栅化器基于延迟着色，随后执行一个可微抗锯齿步骤。虽然基于光栅化的方法能够对直接受光物体的渲染进行微分，但它们难以处理阴影或相互反射这类耦合多个场景物体的效应。

早期使用基于物理的可微渲染的工作，主要关注少量参数的优化；在这种情况下，如何执行微分具有相当大的灵活性。例如，Gkioulekas 等人（2013b）使用随机梯度下降，重建由低维参数化表示的均匀介质。Khungurn 等人（2015）对传输模拟进行微分，以根据参考照片中的外观拟合织物参数。Hašan 和 Ramamoorthi（2013）使用体积导数，实现了对路径追踪的非均匀介质进行近乎即时的编辑。Gkioulekas 等人（2016）研究了对非均匀介质的局部属性进行微分所面临的挑战，而 Zhao 等人（2016）则执行基于局部梯度的优化，在保持外观的同时大幅缩小非均匀体积的规模。

除了局限于体积表示之外，这些方法还有一个共同的局限：它们无法高效地计算模拟关于完整场景参数集合的导数，尤其是在 $n$ 和 $m$ 很大时（换言之，它们并不适合作为前述流程的第三步）。后续工作采用了#emph[反向模式微分]，它能够同时将导数传播到本质上任意多的参数。（同样的方法也用于神经网络的训练，在那里它被称为#emph[反向传播]。）

尤其值得一提的是 Li 等人（2018）的开创性工作及其 #emph[redner] 参考实现；该实现通过手工编写必要导数的方式执行反向模式导数传播。在论文中，作者提出了一个重要观察：三维场景通常在物体轮廓处充满由可见性引起的不连续性，而辐射亮度函数会在这些位置发生突变。这通常不会给蒙特卡洛渲染器带来问题，但在求导之后却会造成严重问题。为说明原因，考虑一个假想积分，它计算位置 $upright(p)$ 处的平均入射光照。在计算这类运算的导数时，通常可以交换求导与积分的顺序：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ frac(∂, ∂ upright(x)) integral_(cal(S)^(2)) L_(upright(i)) (upright(p) , omega) upright(d) omega = integral_(cal(S)^(2)) frac(∂, ∂ upright(x)) L_(upright(i)) (upright(p) , omega) upright(d) omega . $, text(size: 8.5pt)[( 16.4 )])

左侧是所需的答案，而右侧表示对模拟代码求导得到的结果。不幸的是，当 $L_(upright(i)) (upright(p) , omega)$ 关于被积分的 $omega$ 参数不连续时，这一等式通常不再成立。Li 等人认识到，必须加入一个额外的修正项，以说明场景参数 $upright(x)$ 的扰动如何导致这些不连续性发生位移。他们通过像素重建滤波器对不连续性进行积分，从而解决主可见性问题；并使用层次化数据结构在轮廓上放置额外的边缘样本，以修正二次可见性。

在雷诺输运定理的基础上，Zhang 等人（2019）将这一方法推广为更一般的微分输运理论，该理论同时考虑了参与介质。（在这一框架下，Li 等人（2018）的修正也可以理解为雷诺输运定理在一个更简单的二维积分上的应用。）Zhang 等人还研究了其他导致问题性不连续的来源，例如开放边界和着色不连续，并展示了如何对它们进行无偏微分。

Gkioulekas 等人（2016）和 Azinović 等人（2019）观察到，除非格外注意对正向计算与微分计算（即步骤 1 和步骤 3）进行去相关——例如使用不同的随机种子——否则可微渲染器产生的梯度通常是有偏的。

对仿真代码进行手动微分可能成为沉重的开发和维护负担。这一问题可以通过#emph[自动微分]（AD）工具来解决，此时导数是通过对正向仿真代码的每一步进行机械化变换而获得的。关于 AD 技术的综述，可参阅 Griewank 和 Walther（2008）的优秀著作。微分的一个奇特之处在于，计算变得异常动态且依赖于具体问题：例如，导数传播可能只涉及程序变量的一小部分，而这一子集在用户启动实际优化之前可能无法得知。

与机器学习领域的类似发展相呼应，近期的可微渲染工作因此将 AD 与#emph[即时]（JIT）编译相结合，以应对这一问题的动态特性并利用优化机会。典型的机器学习工作负载与渲染工作负载之间存在几个值得注意的差异：前者往往由相对较少的算术密集型操作（如矩阵乘法和卷积）组成，而后者使用海量的简单算术操作。除这一差异外，光线追踪操作和多态在渲染代码中无处不在；多态指的是函数调用（例如纹理求值或 BSDF 采样）可以间接分支到大型代码库中许多不同部分的性质。这些差异催生了为可微渲染量身定制的 AD/JIT 框架。

Nimier-David 等人（2019）描述的 #emph[Mitsuba 2] 系统在追踪渲染算法中计算流的同时应用前向模式或反向模式 AD；随后将得到的代码 JIT 编译为 wavefront 风格的 GPU 内核。其后针对底层 #emph[Enoki] 即时编译器的工作增加了更多灵活性：除了 wavefront 风格的执行方式外，该系统还可以生成内存占用更低的 megakernel。具备多态感知能力的优化通道会简化生成的内核，最终将其编译为可在 CPU 或 GPU 上运行的向量化机器码。

任何基于反向模式微分的方法（无论使用 AD 还是手写导数）都存在一个根本问题：反向传播步骤需要访问正向仿真计算出的某些中间值。对这些值的访问顺序与原程序执行顺序相反，这很不方便，因为它们要么必须被存储，要么必须被多次重新计算。对一个真实仿真进行微分所需的中间状态很容易耗尽可用的系统内存，从而限制性能和可扩展性。

Nimier-David 等人（2020）和 Stam（2020）观察到，对光传输仿真进行微分本身可以解释为一种仿真，其中一种微分形式的辐射亮度在场景中传播。这种导数辐射从相机“发射”出来，被场景物体反射，最终被具有可微参数的场景物体“接收”。这一思想被称为#emph[辐射反向传播]，可以极大改善上述可扩展性限制（作者报告相比朴素的 AD 可获得高达 $1000 ×$ 的加速）。遵循这一思想，代价高昂的程序状态记录加反向模式微分可以替换为对“导数辐射”的蒙特卡洛仿真。原始辐射反向传播方法的运行时复杂度关于所仿真光路径的长度是二次的，这在高散射介质中可能令人望而却步。Vicini 等人（2021）解决了这一缺陷，通过利用两种不同形式的可逆性——光的物理互易性和渲染代码中确定性计算的数学可逆性——实现了线性时间的反向传播。

我们之前提到过，若不采取预防措施，与可见性相关的不连续会使计算出的梯度产生偏差。Li 等人（2018）最初的轮廓边采样方法的缺点是随几何复杂度的扩展性相对较差。Zhang 等人（2020）将可微渲染扩展到 Veach 的路径空间表述，这在上述具有挑战性的情形中带来了独特的优势：正如路径空间正向渲染方法为强大的采样技术打开了大门一样，微分路径空间方法同样使得此前不可行的轮廓边生成方式成为可能。例如，我们不必费力地搜索从某个特定场景位置可见的轮廓边，而是可以从场景中任意一条三角形边出发，简单地追踪一条光线来找到合适的场景位置。Zhang 等人（2021b）随后将这一方法扩展到包含体积散射相互作用的更大路径空间。

Loubet 等人（2019）指出，不连续积分本身并无害处：真正造成问题的是它们会随场景参数扰动而移动，从而在微分时引发麻烦。因此，他们提出了一种对所有球面积分的重参数化方法，其奇特之处在于它会随每处不连续一同移动。于是这些积分在新坐标系下是静态的，这使得积分号下微分成为合法操作。

Bangaru 等人（2020）对渲染方程进行微分，并应用散度定理将一个棘手的边界积分转换为更方便的内部积分，随后他们证明这等价于一种重参数化。他们还发现了 Loubet 等人方法中的一个缺陷，该缺陷会导致计算出的梯度有偏，并提出了一种构造方法，最终实现了对不连续积分的无偏微分。

在积分号下求导会改变被积函数，这意味着，为特定正向计算精心设计的采样策略，可能不再适用于其导数计算。Zeltner 等人（2021）研究了微分渲染算法 surprisingly 庞大的设计空间：重要性采样和 MIS 等标准构造可以按不同方式求导，例如，先求导再进行重要性采样，与先进行重要性采样再求导并不相同。他们还提出了一种专为微分传输模拟设计的新采样策略。与普通渲染积分不同，其求导后的对应积分同时包含正值区域和负值区域，因此从最小化方差的角度来看，反演法等标准采样方法不再是最优的。Zhang 等人（2021a）采用对偶采样来降低梯度方差，尤其针对在具有光泽互反射的场景中优化物体几何时出现的棘手情况。

尽管可微渲染仍然具有挑战性、容易出错且计算代价高昂，但持续的进展正不断提升其实用性，并由此催生出这一能力所带来的新应用。

=== 16.3.2 机器学习与渲染

正如 Hertzmann（2003）在一篇富有远见的早期论文中所指出的，机器学习为计算机图形学中的许多重要问题提供了有效方法，包括回归和聚类。然而，直到最近，该领域思想的实际应用仍然有限。不过，与计算机科学的其他领域一样，机器学习和深度神经网络近来已成为渲染研究前沿诸多技术的重要组成部分。

这项工作可以（大致）分为三大类，它们与本书所讨论主题的距离依次增大：

+ 应用#emph[学习得到的数据结构]，通常基于神经网络，来替代传统渲染算法中的传统数据结构。

+ 使用基于机器学习的算法（通常是深度卷积神经网络）来改进传统渲染算法生成的图像。

+ 使用深度神经网络直接合成逼真图像。



第一类工作的早期研究包括：Nowrouzezahrai 等人（2009）使用神经网络编码表示动态物体反射率的球谐系数；Dachsbacher（2011）使用神经网络表示物体之间的可见性；Ren 等人（2013）则使用神经网络编码场景的辐射亮度分布。

前面各章的“延伸阅读”部分已经讨论了许多基于学习得到的数据结构的技术，包括使用神经网络表示复杂材质（Rainer 等人，2019、2020；Kuznetsov 等人，2021）、复杂光源（Zhu 等人，2021），以及场景辐射亮度分布以改进采样（Müller 等人，2019、2020、2021）。许多其他基于场景中辐射亮度缓存与插值的技术，也可以从学习得到的数据结构这一视角来理解，其范围从 Vorba 等人（2014）对高斯混合模型的使用，一直延伸到辐照度缓存（Ward 等人，1988）等技术。

将学习得到的数据结构与传统渲染算法结合时，一个挑战在于，仅仅能够计算学习函数往往是不够的，因为有效的蒙特卡洛积分通常还要求能够从相匹配的分布中抽取样本，并量化这些样本的密度。另一个挑战是往往需要#emph[在线学习]，即在渲染进行过程中构建学习得到的数据结构，而不是预先初始化。对于动态场景的交互式渲染而言，增量更新学习得到的表示尤其有益。

更广泛地说，用神经表示来表达整个场景可能更为理想；并不要求将网格、BRDF、纹理、光源和介质这些抽象概念分别显式编码。此外，在逆向渲染应用中，学习此类表示的参数可能会因前文提到的歧义而变得困难。截至撰写本书时，#emph[神经辐射场]（NeRF）（Mildenhall 等人，2020）作为一种学习得到的场景表示正得到广泛采用，这得益于该方法的有效性和高效性。NeRF 是一种体积表示，能够给出给定位置和观察方向下的辐射亮度与不透明度。由于它基于体积渲染，因此还有一个额外优势：可以避免上一节讨论的光传输积分中的不连续性问题。

在渲染领域，第二类工作——使用机器学习改进传统方式渲染的图像——始于神经降噪算法，这些算法在第 5 章末尾的“延伸阅读”部分中有所讨论。这些算法可能极其有效；与计算机视觉的许多领域一样，深度卷积神经网络在解决这一问题上已迅速变得比以往的非学习方法有效得多。

#figure(
  [
#grid(
  columns: (1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Retrospective_and_the_Future__kroken-orig.jpg", width: 100%)), align(center, text(size: 8pt)[(a) 每像素 32 个样本])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Retrospective_and_the_Future__kroken-albedo.jpg", width: 100%)), align(center, text(size: 8pt)[(b) 表面反照率])),
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Retrospective_and_the_Future__kroken-ns.jpg", width: 100%)), align(center, text(size: 8pt)[(c) 表面法线])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Retrospective_and_the_Future__kroken-denoised.jpg", width: 100%)), align(center, text(size: 8pt)[(d) 降噪后])),
)
  ],
  caption: [图 16.2：现代神经降噪算法在渲染中的效果。(a) 每像素使用 32 个样本渲染得到的含噪图像。(b) 特征缓冲区，其中包含每个像素的平均表面反照率。(c) 特征缓冲区，其中包含每个像素的表面法线。(d) 降噪后的图像。#emph[（图像使用 NVIDIA OptiX 7.3 降噪器进行降噪。）]],
  numbering: none,
  gap: 8pt,
)

图 16.2 展示了使用此类降噪器所得结果的一个示例。给定一幅每像素使用 32 个样本渲染得到的含噪图像，以及两幅分别编码表面反照率和表面法线的辅助图像，降噪器能够在几十毫秒内生成一幅无噪图像。鉴于这样的结果，另一种选择——通过每个像素采集数千个样本来承担渲染干净图像的计算成本——就缺乏吸引力；这样做耗时会长得多，尤其是考虑到蒙特卡洛误差随样本数 $n$ 仅以 $O (n^(-1 / 2))$ 的速率下降。此外，神经降噪器通常能有效消除尖峰式高方差像素中的噪声，否则要使这些像素达到可接受的误差水平，将需要数量极其庞大的样本。

因此，如今大多数基于物理的渲染器都与降噪器配合使用。这就引出了一个重要的问题：#emph[如果渲染器的输出要被神经网络消费，那么渲染器的角色是什么？]有了降噪器之后，渲染器的任务不再是尽力为人类观察者生成最精确或最美观的图像，而是生成最容易被神经网络转换为期望的最终表示的输出。这个问题对渲染器和降噪器的设计都有深远的影响，未来几年可能会受到大量关注。（关于该领域近期工作的一个例子，可参见 Cho 等人（2021）的论文，他们通过直接利用渲染器追踪的路径信息而不仅仅是图像像素信息来改进降噪。）

渲染器角色的问题还因神经后处理方法而进一步凸显，这些方法远不止对图像降噪；一个近期的例子是 #emph[GANcraft]，它将 #emph[Minecraft] 场景的低保真方块化图像转换为接近照片级真实感的效果（Hao 等人，2021）。在这类极端方法与降噪等侵入性较弱的后处理方法之间，还存在一系列技术空间：#emph[深度着色]（deep shading，Nalbach 等人，2017）从一组廉价计算的 G-buffer（法线、反照率等）出发，合成开销高昂的效果。Granskog 等人（2020）利用从一组高质量参考图像中提取的额外视角无关上下文，改进了着色推断。更一般地，#emph[神经风格迁移]算法（Gatys 等人，2016）可以成为实现期望视觉风格的有效途径，而无需在渲染器中对其进行完整模拟。然而，如何为这类方法提供细腻的艺术控制，仍然是一个悬而未决的问题。

在第三类中，许多研究者探索了训练深度神经网络来编码从场景描述到图像的完整渲染算法。该领域的近期工作可参见 Hermosilla 等人（2019）和 Chen 等人（2021）。图像也可以完全不使用传统渲染算法来合成，而仅依靠从真实世界图像中学到的特征。这类#emph[生成模型]的一个近期例子是 #emph[StyleGAN]，由 Karras 等人（2018, 2020）开发；它能够生成高分辨率、照片级真实感的多种对象图像，包括人脸、猫、汽车和室内场景。基于#emph[分割图]（segmentation maps）的技术（Chen 和 Koltun 2017；Park 等人 2019）允许用户标注图像的各个区域应属于“天空”“水”“山”或“汽车”等一般类别，然后合成符合这些类别的逼真图像。关于这些领域近期工作的全面综述，可参见 Tewari 等人（2020）的报告。

== 16.4 未来

尽管过去二十年计算能力大幅提升，算法也不断改进，但渲染仍远未成为一个已解决的问题。渲染器能力的提升转化为更复杂的场景以及对光传输和散射更精确的模拟，而不是把同样的东西渲染得更快。我们相信，采样与渲染算法的创新在未来几年将变得越来越重要，尤其是随着摩尔定律放缓，从计算机硬件改进中获得进一步性能提升变得越来越困难。

最近在 GPU 中加入的专用光线追踪硬件为路径追踪开启了新的篇章，扩大了能够考虑使用该技术的开发者群体。创新通常以与该领域从业人数相关的速度推进，因此我们非常期待实时图形社区在未来几年为路径追踪带来的新想法。

== 16.5 结语

#raw("pbrt") 的构想诞生于 1999 年 10 月。在接下来的五年里，它从一个仅为支持斯坦福大学 CS348b 课程学生而设计的系统，演变为一个健壮、功能丰富且可扩展的渲染系统。自诞生以来，我们学到了很多关于构建渲染系统的经验——它不仅要能生成漂亮的图像，还要让其他人乐于使用和修改。然而，最困难的是设计一个让他人乐于#emph[阅读]的大型软件。这比实现任何渲染算法本身都更具挑战性（也更有回报）。

本书首次出版后，在全球的高级图形学课程中得到了广泛采用，这让我们深感欣慰。然而，我们没有预料到 #raw("pbrt") 对渲染研究的影响。从零开始编写一个光线追踪器是一项艰巨的任务（许多本科图形学课程的学生都可以作证），而创建一个健壮的基于物理的渲染器则更加困难。我们感到自豪的是，#raw("pbrt") 降低了有志于渲染研究的学者的入门门槛，使研究者更容易实验并展示渲染领域新想法的价值。我们一直很高兴地看到，在 SIGGRAPH、Eurographics Rendering Symposium、High Performance Graphics 以及其他图形学研究会议上，有许多论文要么基于 #raw("pbrt") 来实现其目标，要么将他们的图像与 #raw("pbrt") 进行比较，将其作为“真值”。

最近，我们又欣喜地看到路径追踪和基于物理的方法在实践中被快速采用，用于离线渲染，以及截至撰写本文时的游戏和交互式应用。虽然我们无疑是与众不同的人，但看到屏幕上令人惊叹的图形，并惊叹于其中数十亿个伪随机（或准随机）采样、数十亿条被追踪的光线，以及每一幅掠过的图像背后复杂的数学，仍是一种特别的乐趣。

我们衷心感谢所有基于这项工作开展自己的研究、构建新课程、创作精彩电影或游戏，或只是想更多了解渲染的人。我们希望这个新版能像之前的版本一样，继续服务于图形学社区。

== 延伸阅读

=== 参考文献

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Áfra, A. 2012. Incoherent ray tracing without acceleration structures. #emph[Eurographics 2012 Short Papers].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Áfra, A. T., C. Benthin, I. Wald, and J. Munkberg. 2016. Local shading coherence extraction for SIMD-efficient path tracing on CPUs. #emph[Proceedings of High Performance Graphics (HPG ’16)], 119–28.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Azinović, D., T.-M. Li, A. Kaplanyan, and M. Nießner. 2019. Inverse path tracing for joint material and lighting estimation. In #emph[IEEE Conference on Computer Vision and Pattern Recognition], 2442–51.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Badouel, D., and T. Priol. 1990. An efficient parallel ray tracing scheme for highly parallel architectures. In #emph[Proceedings of the Fifth Eurographics conference on Advances in Computer Graphics Hardware: Rendering, Ray Tracing and Visualization Systems (EGGH ’90)], 93–106.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Bangaru, S., T.-M. Li, and F. Durand. 2020. Unbiased warped-area sampling for differentiable rendering. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia)] #emph[39] (6), 245:1–18.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Barringer, R., and T. Akenine-Möller. 2014. Dynamic ray stream traversal. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2014)] #emph[33] (4), 151:1–9.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Benthin, C., and I. Wald. 2009. Efficient ray traced soft shadows using multi-frusta tracing. In #emph[Proceedings of High Performance Graphics 2009], 135–44.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Benthin, C., I. Wald, S. Woop, M. Ernst, and W. R. Mark. 2011. Combining single and packet ray tracing for arbitrary ray distributions on the Intel® MIC architecture. #emph[IEEE Transactions on Visualization and Computer Graphics] #emph[18] (9), 1438–48.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Bitterli, B., C. Wyman, M. Pharr, P. Shirley, A. Lefohn, and W. Jarosz. 2020. Spatiotemporal reservoir resampling for real-time ray tracing with dynamic direct lighting. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[39] (4), 148:1–17.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Boulos, S., I. Wald, and C. Benthin. 2008. Adaptive ray packet reordering. In #emph[Proceedings of IEEE Symposium on Interactive Ray Tracing], 131–38.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Budge, B., T. Bernardin, J. Stuart, S. Sengupta, K. Joy, and J. D. Owens. 2009. Out-of-core data management for path tracing on hybrid resources. #emph[Computer Graphics Forum (Proceedings of Eurographics 2009)] #emph[28] (2), 385–96.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Burley, B., D. Adler, M. J-Y. Chiang, H. Driskill, R. Habel, P. Kelly, P. Kutz, Y. K. Li, and D. Teece. 2018. The design and evolution of Disney’s Hyperion renderer. #emph[ACM Transactions on Graphics] #emph[37] (3), 33:1–22.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Chen, Q., and V. Koltun. 2017. Photographic image synthesis with cascaded refinement networks. #emph[IEEE/CVF International Conference on Computer Vision (ICCV)], 1511–20. arXiv:1707:09405 \[cs.CV\].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Chen, X., D. Cohen-Or, B. Chen, and N. J. Mitra. 2021. Towards a neural graphics pipeline for controllable image generation. #emph[Computer Graphics Forum] #emph[40] (2), 127–40.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Cho, I.-Y., Y. Huo, and S.-E. Yoon. 2021. Weakly-supervised contrastive learning in path manifold for Monte Carlo image reconstruction. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2021)] #emph[40] (4), 38:1–14.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Christensen, P. H., D. M. Laur, J. Fong, W. L. Wooten, and D. Batali. 2003. Ray differentials and multiresolution geometry caching for distribution ray tracing in complex scenes. In #emph[Computer Graphics Forum (Eurographics 2003 Conference Proceedings)] #emph[22] (3), 543–52.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Christensen, P. H., J. Fong, D. M. Laur, and D. Batali. 2006. Ray tracing for the movie #emph[Cars]. In #emph[Proceedings of the IEEE Symposium on Interactive Ray Tracing], 1–6.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Cleary, J. G., B. M. Wyvill, R. Vatti, and G. M. Birtwistle. 1983. Design and analysis of a parallel ray tracing computer. In #emph[Proceedings of Graphics Interface 1983], 33–38.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Cook, R. L., L. Carpenter, and E. Catmull. 1987. The Reyes image rendering architecture. #emph[Computer Graphics (Proceedings of SIGGRAPH ’87)] #emph[21] (4), 95–102.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Dachsbacher, C. 2011. Analyzing visibility configurations. #emph[IEEE Transactions on Visualization and Computer Graphics] #emph[17] (4), 475–86.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Dammertz, H., J. Hanika, and A. Keller. 2008. Shallow bounding volume hierarchies for fast SIMD ray tracing of incoherent rays. #emph[Computer Graphics Forum] #emph[27] (4), 1225–33.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Deering, M. F. 1995. Geometry compression. In #emph[Proceedings of SIGGRAPH ’95], Computer Graphics Proceedings, Annual Conference Series, 13–20.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Dittebrandt, A., J. Hanika, and C. Dachsbacher. 2020. Temporal sample reuse for next event estimation and path guiding for real-time path tracing. #emph[Eurographics Symposium on Rendering], 1–13.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Dongarra, J. J. 1984. Performance of various computers using standard linear equations software in a Fortran environment. #emph[ACM SIGNUM Newsletter] #emph[19] (1), 23–26.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Eisenacher, C., G. Nichols, A. Selle, and B. Burley. 2013. Sorted deferred shading for production path tracing. #emph[Computer Graphics Forum (Proceedings of the 2013 Eurographics Symposium on Rendering)] #emph[32] (4), 125–32.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ernst, M., and G. Greiner. 2008. Multi bounding volume hierarchies. In #emph[Proceedings of the IEEE Symposium on Interactive Ray Tracing 2008], 35–40.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Fascione, L., J. Hanika, M. Leone, M. Droske, J. Schwarzhaupt, T. Davidovič, A. Weidlich, and J. Meng. 2018. Manuka: A batch-shading architecture for spectral path tracing in movie production. #emph[ACM Transactions on Graphics] #emph[37] (3), 31:1–18.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Fuetterling, V., C. Lojewski, F.-J. Pfreundt, B. Hamann, and A. Ebert. 2017. Accelerated single ray tracing for wide vector units. #emph[Proceedings of High Performance Graphics (HPG ’17)], 6:1–9.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Gatys, L. A., A. S. Ecker, and M. Bethge. 2016. Image style transfer using convolutional neural networks. #emph[Proceedings of the IEEE Conference on Computer Vision and Pattern Recognition (CVPR)], 2414–23.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Georgiev, I., and P. Slusallek. 2008. RTfact: Generic concepts for flexible and high performance ray tracing. In #emph[Proceedings of IEEE Symposium on Interactive Ray Tracing], 115–22.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ghosh, A., A. Doucet, and W. Heidrich. 2006. Sequential sampling for dynamic environment map illumination. #emph[Proceedings of the Eurographics Symposium on Rendering], 115–26.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Gkioulekas, I., A. Levin, and T. Zickler. 2016. An evaluation of computational imaging techniques for heterogeneous inverse scattering. #emph[European Conference on Computer Vision (Proceedings of ECCV 2016)], 685–701.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Gkioulekas, I., S. Zhao, K. Bala, T. Zickler, and A. Levin. 2013b. Inverse volume rendering with material dictionaries. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia 2013)] #emph[32] (6), 162:1–13.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Granskog, J., F. Rousselle, M. Papas, and J. Novák. 2020. Compositional neural scene representations for shading inference. #emph[ACM Transactions on Graphics] #emph[39] (4), 135:1–13.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Green, S. A., and D. J. Paddon. 1989. Exploiting coherence for multiprocessor ray tracing. #emph[IEEE Computer Graphics and Applications] #emph[9] (6), 12–26.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Gribble, C., and K. Ramani. 2008. Coherent ray tracing via stream filtering. #emph[Proceedings of IEEE Symposium on Interactive Ray Tracing], 59–66.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Griewank, A., and A. Walther. 2008. #emph[Evaluating derivatives: Principles and techniques of algorithmic differentiation] (2nd ed.). Society for Industrial and Applied Mathematics.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hašan, M., and R. Ramamoorthi. 2013. Interactive albedo editing in path-traced volumetric materials. #emph[ACM Transactions on Graphics] #emph[32] (2), 11:1–11.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hanika, J., A. Keller, and H. P. A. Lensch. 2010. Two-level ray tracing with reordering for highly complex scenes. #emph[Proceedings of Graphics Interface 2010], 145–52.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hao, Z., A. Mallya, S. Belongie, and M.-Y. Liu. 2021. GANcraft: Unsupervised 3D neural rendering of Minecraft worlds. #emph[IEEE/CVF International Conference on Computer Vision (ICCV)]. arXiv:2104.07659 \[cs.CV\].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hasselgren, J., J. Munkberg, A. Patney, M. Salvi, and A. Lefohn. 2020. Neural temporal adaptive sampling and denoising. #emph[Computer Graphics Forum] #emph[39] (2), 147–55.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hermosilla, P., S. Maisch, T. Ritschel, and T. Ropinski. 2019. Deep-learning the latent space of light transport. #emph[Computer Graphics Forum] #emph[38] (4), 207–17.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hertzmann, A. 2003. Machine learning for computer graphics: A manifesto and tutorial. #emph[Proceedings of the 11th Pacific Conference on Computer Graphics and Applications (PG ’03)].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Karras, T., S. Laine, and T. Aila. 2018. A style-based generator architecture for generative adversarial networks. #emph[Computer Vision and Pattern Recognition], 4396–405.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Karras, T., S. Laine, M. Aittala, J. Hellsten, J. Lehtinen, and T. Aila. 2020. Analyzing and improving the image quality of StyleGAN. #emph[Computer Vision and Pattern Recognition], 8110–19.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kato, H., Y. Ushiku, and T. Harada. 2018. Neural 3D mesh renderer. #emph[IEEE Conference on Computer Vision and Pattern Recognition], 3907–16.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Keller, A., and C. Wächter. 2011. Efficient ray tracing without auxiliary acceleration data structure. #emph[High Performance Graphics 2011 Poster].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Khungurn, P., D. Schroeder, S. Zhao, K. Bala, and S. Marschner. 2015. Matching real fabrics with micro-appearance models. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2015)] #emph[35] (1), 1:1–26.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kingma, D. P., and J. Ba. 2014. Adam: A method for stochastic optimization. #emph[3rd International Conference on Learning Representations, (ICLR).] San Diego, CA, USA. arXIV:1412.6980 \[cs.LG\].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kuznetsov, A., K. Mullia, Z. Xu, M. Hašan, and R. Ramamoorthi. 2021. NeuMIP: Multi-resolution neural materials. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[40] (4), 175:1–13.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Laine, S., J. Hellsten, T. Karras, Y. Seol, J. Lehtinen, and T. Aila. 2020. Modular primitives for high-performance differentiable rendering. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia)] #emph[39] (6), 194:1–14.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Lee, M., B. Green, F. Xie, and E. Tabellion. 2017. Vectorized production path tracing. In #emph[Proceedings of High Performance Graphics (HPG ’17)], 10:1–11.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Li, T.-M., M. Aittala, F. Durand, and J. Lehtinen. 2018. Differentiable Monte Carlo ray tracing through edge sampling. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia)] #emph[37] (6), 222:1–11.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Liu, S., W. Chen, T. Li, and H. Li. 2019a. Soft rasterizer: Differentiable rendering for unsupervised single-view mesh reconstruction. #emph[IEEE/CVF International Conference on Computer Vision (ICCV)], 7708–17.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Longbottom, Roy. 2017. Roy Longbottom’s PC Benchmark Collection. http://www.roylongbottom.org.uk/linpack%20results.htm.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Loper, M. M., and M. J. Black. 2014. OpenDR: An approximate differentiable renderer. #emph[European Conference on Computer Vision (Proceedings of ECCV 2014)], 154–69.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Loubet, G., N. Holzschuch, and W. Jakob. 2019. Reparameterizing discontinuous integrands for differentiable rendering. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia)] #emph[38] (6), 1–14.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Müller, T., B. McWilliams, F. Rousselle, M. Gross, and J. Novák. 2019. Neural importance sampling. #emph[ACM Transaction on Graphics (presented at SIGGRAPH 2019)] #emph[38] (5), 145:1–19.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Müller, T., F. Rousselle, A. Keller, and J. Novák. 2020. Neural control variates. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia)] #emph[39] (6), 243:1–19.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Müller, T., F. Rousselle, J. Novák, and A. Keller. 2021. Real-time neural radiance caching for path tracing. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[40] (4), 36:1–16.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Mansson, E., J. Munkberg, and T. Akenine-Möller. 2007. Deep coherent ray tracing. In #emph[Proceedings of IEEE Symposium on Interactive Ray Tracing], 79–85.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Mildenhall, B., P. P. Srinivasan, M. Tancik, J. T. Barron, R. Ramamoorthi, and R. Ng. 2020. NeRF: Representing scenes as neural radiance fields for view synthesis. #emph[European Conference on Computer Vision (ECCV)]. arXiv:2003.08934 \[cs.CV\].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Moon, B., Y. Byun, T.-J. Kim, P. Claudio, H.-S. Kim, Y.-J. Ban, S. W. Nam, and S.-E. Yoon. 2010. Cache-oblivious ray reordering. #emph[ACM Transactions on Graphics] #emph[29] (3), 28:1–10.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Mora, B. 2011. Naive ray-tracing: A divide-and-conquer approach. #emph[ACM Transactions on Graphics] #emph[30] (5), 117:1–12.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Munkberg, J., J. Hasselgren, P. Clarberg, M. Andersson, and T. Akenine-Möller. 2016. Texture space caching and reconstruction for ray tracing. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia)] #emph[35] (6), 249:1–13.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Nabata, K., K. Iwasaki, Y. Dobashi, and T. Nishita. 2013. Efficient divide-and-conquer ray tracing using ray sampling. In #emph[Proceedings of High Performance Graphics 2013], 129–35.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Nalbach, O., E. Arabadzhiyska, D. Mehta, H.-P. Seidel, and T. Ritschel. 2017. Deep shading: Convolutional neural networks for screen space shading. #emph[Computer Graphics Forum] #emph[36] (4), 65–78.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Nicolet, B., A. Jacobson, and W. Jakob. 2021. Large steps in inverse rendering of geometry. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia)] #emph[40] (6), 248:1–13.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Nimier-David, M., D. Vicini, T. Zeltner, W. Jakob. 2019. Mitsuba 2: A retargetable forward and inverse renderer. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2019)] #emph[38] (6), 203:1–17.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Nimier-David, M., S. Speierer, B. Ruiz, and W. Jakob. 2020. Radiative backpropagation: An adjoint method for lightning-fast differentiable rendering. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[39] (4), 146:1–15.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Nowrouzezahrai, D., E. Kalogerakis, and E. Fiume. 2009. Shadowing dynamic scenes with arbitrary BRDFs. #emph[Computer Graphics Forum (Proceedings of Eurographics)] #emph[28] (2), 249–58.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ouyang, Y., S. Liu, M. Kettunen, M. Pharr, and J. Pantaleoni. 2021. ReSTIR GI: Path resampling for real-time path tracing. #emph[Computer Graphics Forum (Proceedings of High Performance Graphics 2021)], #emph[40] (8), 17–29.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Pérard-Gayot, A., R. Membarth, R. Leißa, S. Hack, and P. Slusallek. 2019. Rodent: Generating renderers without writing a generator. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2019)] #emph[38] (4), 40:1–12.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Park, T., M. Liu, T. Wang, and J. Zhu. 2019. Semantic image synthesis with spatially-adaptive normalization. #emph[IEEE/CVF Conference on Computer Vision and Pattern Recognition (CVPR)], 2332–41.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Parker, S. G., J. Bigler, A. Dietrich, H. Friedrich, J. Hoberock, D. Luebke, D. McAllister, M. McGuire, K. Morley, A. Robison, and M. Stich. 2010. OptiX: A general purpose ray tracing engine. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2010)] #emph[29] (4), 66:1–13.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Parker, S., S. Boulos, J. Bigler, and A. Robison. 2007. RTSL: A ray tracing shading language. In #emph[Proceedings of IEEE Symposium on Interactive Ray Tracing], 149–60.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Parker, S., W. Martin, P.-P. J. Sloan, P. S. Shirley, B. Smits, and C. Hansen. 1999. Interactive ray tracing. In #emph[1999 ACM Symposium on Interactive 3D Graphics], 119–26.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Peachey, D. R. 1990. Texture on demand. #emph[Pixar Technical Memo \#217].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Pharr, M., and P. Hanrahan. 1996. Geometry caching for ray-tracing displacement maps. In #emph[Eurographics Rendering Workshop 1996], 31–40.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Pharr, M., and W. R. Mark. 2012. ispc: A SPMD compiler for high-performance CPU programming. In #emph[Proceedings of Innovative Parallel Computing (InPar)], 1–13.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Pharr, M., C. Kolb, R. Gershbein, and P. M. Hanrahan. 1997. Rendering complex scenes with memory-coherent ray tracing. In #emph[Proceedings of SIGGRAPH ’97], Computer Graphics Proceedings, Annual Conference Series, 101–8.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Rainer, G., W. Jakob, A. Ghosh, and T. Weyrich. 2019. Neural BTF compression and interpolation. #emph[Computer Graphics Forum] #emph[38] (2), 235–44.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Rainer, R., A. Ghosh, W. Jakob, and T. Weyrich. 2020. Unified neural encoding of BTFs. #emph[Computer Graphics Forum] #emph[39] (2), 167–78.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ren, P., J. Wang, M. Gong, S. Lin, X. Tong, and B. Guo. 2013. Global illumination with radiance regression functions. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2013)] #emph[32] (4), 130:1–12.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Reshetov, A. 2007. Faster ray packets–triangle intersection through vertex culling. In #emph[Proceedings of IEEE Symposium on Interactive Ray Tracing], 105–12.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Reshetov, A., A. Soupikov, and J. Hurley. 2005. Multi-level ray tracing algorithm. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2005)] #emph[24] (3), 1176–85.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Rhodin, H., N. Robertini, C. Richardt, H.-P. Seidel, and C. Theobalt. 2015. A versatile scene model with differentiable visibility applied to generative pose estimation. #emph[IEEE/CVF International Conference on Computer Vision (ICCV)]. arXiv:1602.03725 \[cs.CV\].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Rupp, K. 2020. Microprocessor trend data. https://github.com/karlrupp/microprocessor-trend-data.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Rushmeier, H., C. Patterson, and A. Veerasamy. 1993. Geometric simplification for indirect illumination calculations. In #emph[Proceedings of Graphics Interface 1993], 227–36.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Scherzer, D., L. Yang, O. Mattausch, D. Nehab, P. V. Sander, M. Wimmer, and E. Eisemann. 2011. A survey on temporal coherence methods in real-time rendering. In #emph[EUROGRAPHICS 2011—State of the Art Reports], 101–26.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Schied, C., C. Peters, and C. Dachsbacher. 2018. Gradient estimation for real-time adaptive temporal filtering. #emph[Proceedings of the ACM on Computer Graphics and Interactive Techniques 1] (2), 24:1–16.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Schied, S., A. Kaplanyan, C. Wyman, A. Patney, C. R. Alla Chaitanya, J. Burgess, S. Liu, C. Dachsbacher, A. Lefohn, and M. Salvi. 2017. Spatiotemporal variance-guided filtering: Real-time reconstruction for path-traced global illumination. In #emph[Proceedings of High Performance Graphics (HPG ’17)], 2:1–12.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Stam, J. 2020. Computing light transport gradients using the adjoint method. arXiv:2006.15059 \[cs.GR\].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Standard Performance Evaluation Corporation. 2006. CINT2006 (Integer Component of SPEC CPU2006). https://www.spec.org/cpu2006/CINT2006/.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Tewari, A., O. Fried, J. Thies, V. Sitzmann, S. Lombardi, K. Sunkavalli, R. Martin-Brualla, T. Simon, J. Saragih, M. Nießner, R. Pandey, S. Fanello, G. Wetzstein, J.-Y. Zhu, C. Theobalt, M. Agrawala, E. Shechtman, D. B. Goldman, and M. Zollhöfer. 2020. State of the art on neural rendering. #emph[Computer Graphics Forum (Eurographics State of the Art Report)] #emph[39] (2), 701–27.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Tsakok, J. 2009. Faster incoherent rays: Multi-BVH ray stream tracing. In #emph[Proceedings of High Performance Graphics 2009], 151–58.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Vicini, D., S. Speierer, and W. Jakob. 2021. Path replay backpropagation: Differentiating light paths using constant memory and linear time. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[40] (4), 108:1–14.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Vorba, J., O. Karlík, M. Šik, T. Ritschel, and J. Křivánek. 2014. On-line learning of parametric mixture models for light transport simulation. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2014)] #emph[33] (4), 101:1–11.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wald, I., C. Benthin, and P. Slusallek. 2003. Interactive global illumination in complex and highly occluded environments. In #emph[Eurographics Symposium on Rendering: 14th Eurographics Workshop on Rendering], 74–81.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wald, I., C. Benthin, and S. Boulos. 2008. Getting rid of packets–efficient SIMD single-ray traversal using multibranching BVHs. In #emph[Proceedings of the IEEE Symposium on Interactive Ray Tracing 2008], 49–57.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wald, I., P. Slusallek, and C. Benthin. 2001b. Interactive distributed ray tracing of highly complex models. In #emph[Rendering Techniques 2001: 12th Eurographics Workshop on Rendering], 277–88.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wald, I., P. Slusallek, C. Benthin, and M. Wagner. 2001a. Interactive rendering with coherent ray tracing. #emph[Computer Graphics Forum] #emph[20] (3), 153–64.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wald, I., S. Woop, C. Benthin, G. S. Johnson, and M. Ernst. 2014. Embree: A kernel framework for efficient CPU ray tracing. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2014)] #emph[33] (4), 143:1–8.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wald, I., T. Kollig, C. Benthin, A. Keller, and P. Slusallek. 2002. Interactive global illumination using fast ray tracing. In #emph[Rendering Techniques 2002: 13th Eurographics Workshop on Rendering], 15–24.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ward, G. 1992. Real pixels. In J. Arvo (ed.), #emph[Graphics Gems IV], 80–83. San Diego: Academic Press.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ward, G. J., F. M. Rubinstein, and R. D. Clear. 1988. A ray tracing solution for diffuse interreflection. #emph[Computer Graphics (SIGGRAPH ’88 Proceedings)], Volume 22, 85–92.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Yoon, S.-E., C. Lauterbach, and D. Manocha. 2006. R-LODs: Fast LOD-based ray tracing of massive models. #emph[The Visual Computer] #emph[22] (9), 772–84.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Zeltner, T., S. Speierer, I. Georgiev, and W. Jakob. 2021. Monte Carlo estimators for differential light transport. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[40] (4), 78:1–16.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Zhang, C., B. Miller, K. Yan, I. Gkioulekas, and S. Zhao. 2020. Path-space differentiable rendering. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[39] (4), 143:1–19.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Zhang, C., L. Wu, C. Zheng, I. Gkioulekas, R. Ramamoorthi, and S. Zhao. 2019. A differential theory of radiative transfer. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia)] #emph[38] (6), 227:1–16.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Zhang, C., Z. Dong, M. Doggett, and S. Zhao. 2021a. Antithetic sampling for Monte Carlo differentiable rendering. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[40] (4), 77:1–12.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Zhang, C., Z. Yu, and S. Zhao. 2021b. Path-space differentiable rendering of participating media. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[40] (4), 76:1–15.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Zhao, S., L. Wu, F. Durand, and R. Ramamoorthi. 2016. Downsampling scattering parameters for rendering anisotropic media. #emph[ACM Transactions on Graphics] #emph[35] (6), 166:1–11.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Zhu, J., Y. Bai, Z. Xu, S. Bako, E. Velázquez-Armendáriz, L. Wang, P. Sen, M. Hašan, and L.-Q. Yan. 2021. Neural complex luminaires: Representation and rendering. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[40] (4), 57:1–12.]]

#v(0.25em)
