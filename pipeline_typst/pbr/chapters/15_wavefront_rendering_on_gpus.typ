// 15 Wavefront Rendering on GPUs
#import "../cetz_figs.typ": *
= 第 15 章 GPU 上的波前渲染

#raw("pbrt") 在本版图书中的一个重大变化是增加了对 GPU 以及 CPU 上渲染的支持。凭借 GPU 提供的强大计算能力，以及近来可用于高效光线求交计算的定制硬件单元，GPU 成为光线追踪的一个极具吸引力的目标平台。例如，图 15.1 中的图像使用 #raw("pbrt") 在 2020 年代的高端 GPU 上以 $1500 × 1500$ 分辨率、每像素 2048 个样本渲染需要 318.6 秒。在 8 核 CPU 上，以相同设置渲染需要 11,983 秒——超过 37 倍。即使在高端 32 核 CPU 上，渲染也需要 2,669 秒（仍超过 8 倍）。#footnote[在这些测量中，GPU 为 NVIDIA RTX 3090。8 核 CPU 为 3.6GHz 的 Intel Core i9，32 核 CPU 为 3.7GHz 的 AMD Ryzen Threadripper 3970X。]

#figure(
  [
#image("/figures/Wavefront_Rendering_on_GPUs__kroken-cpu-gpu.jpg", width: 455.0pt)
  ],
  caption: [图 15.1：用于 CPU 与 GPU 光线追踪性能对比的场景。#emph[（场景由 Angelo Ferretti 提供。）]],
  numbering: none,
  gap: 8pt,
)

#raw("pbrt") 的 GPU 渲染路径只提供一种积分算法：体积路径追踪，遵循第 14.2.3 节中基于 CPU 的 #raw("VolPathIntegrator") 所使用的算法。除此之外，它支持 #raw("pbrt") 的全部功能，使用与前 14 章中介绍的相同的类和函数。因此，本章不会引入任何新的渲染算法，而是将重点放在并行性和内存中的数据布局等在 GPU 上取得良好性能所必需的主题上。

本章描述的积分器 #raw("WavefrontPathIntegrator") 采用#emph[波前]（wavefront）架构构建——实际上，许多光线被同时处理，渲染工作被组织在队列中，收集相关任务以便一起处理。（“波前”在此语境下的含义将在第 15.1.2 节中更精确地定义。）

本章讨论的部分代码比前几章中通常使用的更广泛地运用了高级 C++ 特性。虽然我们尽量避免不必要地使用这些特性，但我们会看到，在某些情况下，它们使得生成高度专门化的代码成为可能，这些代码的运行效率远高于不使用这些特性时的情况。此前我们回避了许多底层优化，因为它们对 CPU 的影响相对较小。然而，当以 GPU 为目标时，这类实现层面的决策可能会使渲染性能产生数量级的变化。

#raw("WavefrontPathIntegrator") 对 GPU 平台提出了三项要求：

+ 它必须支持#emph[统一地址空间]，即 CPU 和 GPU 都能访问 GPU 的内存，且所使用的指针在两类处理器上保持一致。这一能力对于在 CPU 上解析场景描述并初始化场景表示（包括在那里初始化基于指针的数据结构），然后让相同的数据结构在 GPU 上运行的代码中使用而言，是不可或缺的。

+ GPU 编译基础设施必须与 C++17 兼容，即 #raw("pbrt") 其余部分所使用的语言。这使得相同的类和函数实现可以在两类处理器上使用。

+ GPU 必须支持光线追踪，无论是通过硬件还是厂商提供的软件。（#raw("pbrt") 现有的加速结构以其当前形式在 GPU 上不会高效。）



细心的读者会注意到，CPU 本身就满足所有这些要求，第三项可以通过第 7 章中 #raw("pbrt") 的加速结构来实现。因此，#raw("pbrt") 使得 #raw("WavefrontPathIntegrator") 也可以在 CPU 上执行；当提供 #raw("–wavefront") 命令行选项时就会使用它。然而，波前组织方式通常并不适合 CPU，其性能几乎总是比使用 #raw("VolPathIntegrator") 时更差。尽管如此，CPU 波前路径对于在没有合适 GPU 的系统上调试和测试 #raw("WavefrontPathIntegrator") 的实现仍然很有用。

在撰写本书时，唯一提供全部这三项能力的 GPU 基于 NVIDIA 的 CUDA 平台，因此 NVIDIA 的 GPU 是 #raw("pbrt") 目前唯一支持的 GPU。我们希望将来能够支持其他平台。处理诸如分配统一内存、在 GPU 上启动工作以及在 GPU 上执行光线求交等底层细节，大约需要两千行平台特定的代码。与往常一样，我们不会在书中包含平台特定的代码，但请参阅 #raw("pbrt") 源代码发行版中的 #raw("gpu/") 目录以了解其实现。

== 15.1 将路径追踪映射到 GPU

要在 GPU 上取得良好性能，需要仔细考虑计算的组织方式以及数据在内存中的布局。我们将首先概述 GPU 的工作原理及其与 CPU 的差异。这一基础使我们能够讨论 GPU 光线追踪器的设计空间。在总结若干备选方案之后，我们将概述波前路径积分器的设计，后续章节将对其进行更深入的探讨。

=== 15.1.1 GPU 基本架构

CPU 与 GPU 之间的性能差异源于它们所面向的计算在根本上的不同。CPU 长期以来的设计目标是尽量降低#emph[延迟]——即尽可能高效地运行单个计算线程，尽快完成其工作。（随着多核 CPU 的出现，这一点有所改变，但每个核心仍然是针对延迟优化的。）与之相反，GPU 追求的是#emph[吞吐量]：它们被设计为并行处理大量计算并快速完成所有计算，这与尽快完成其中任何单个计算是两回事。

对吞吐量的关注使 GPU 可以在芯片上为缓存、分支预测硬件、乱序执行单元以及其他为提升 CPU 单线程性能而发明的特性分配少得多的空间。因此，在芯片面积固定的情况下，GPU 能够提供远多于 CPU 的、真正执行计算的算术逻辑单元（ALU）。然而，更多的 ALU 并不一定带来更高的性能：它们必须持续被占用、执行有效的工作。

如果 ALU 所需的输入值尚不可用，它就无法执行计算。在当前的处理器上，从内存读取一个值需要消耗数百个处理器周期，因此必须避免处理器在等待读取操作完成期间处于空闲状态的情况——否则可能会损失大量潜在的计算。CPU 和 GPU 处理这一问题的方法截然不同，理解各自的做法有助于阐明二者设计理念上的差异。

CPU 为此运用了一系列技术。它们拥有以缓存形式存在的较大片上内存；如果内存请求的目标位置已存在于缓存中，返回结果的速度会远快于从动态随机存取内存（DRAM）中读取。缓存访问通常只需几个周期，至多几十个周期。当必须等待内存读取时，CPU 还会采用乱序执行，继续执行读取指令之后的程序指令。在此过程中会仔细追踪依赖关系，与未完成计算无关的操作可以乱序执行。CPU 还可能投机地执行指令，一旦发现这些指令本不应运行，就准备好回滚其效果。如果这些手段仍不够用，还可能有另一个线程随时可以开始执行——现代 CPU 通常使用#emph[超线程]技术，在发生停顿时切换到另一个线程。这种线程切换可以零开销完成，远优于操作系统执行上下文切换所需的数千个处理器周期。

GPU 则专注于用单一机制来应对这类延迟：比 CPU 超线程所用线程数量多得多的、更加激进的线程切换。如果某个线程要从内存读取数据，GPU 会直接切换到另一个线程，从而省去了乱序执行逻辑所需的全部复杂性和芯片面积。如果那个线程也发出了读取请求，就再调度另一个线程。只要有足够多的线程以及内存访问之间的计算量，这种方法就足以让 ALU 持续获得有效的工作，同时避免长时间的闲置。

这种设计的一个推论是，GPU 要发挥其峰值性能，所需的并行度远高于 CPU。几十个线程——至多几百个——就足以充分利用现代多核 CPU，而 GPU 可能需要数以万计的线程。幸运的是，路径追踪涉及数百万个相互独立的计算（每个像素采样一个），这使它非常适合 GPU 这类面向吞吐量的架构。

==== 线程执行

GPU 包含一组独立的处理器，在撰写本书时其数量从几十个到近百个不等。在后面的内容中我们不常需要考虑它们，但在需要时会将其称为#emph[处理器]。#footnote[它们分别对应 AMD GPU 上的#emph[计算单元]（compute unit）、Intel GPU 上的#emph[执行单元]（execution unit），以及 NVIDIA GPU 上的#emph[流式多处理器]（streaming multiprocessor）。]每个处理器通常并发执行 32 或 64 个线程，可供调度的线程多达上千个。

GPU 的执行模型围绕#emph[内核]（kernel）这一概念展开，内核是指由指定数量的线程执行的、面向 GPU 的函数。传递给内核的参数会被转发给每个线程；#emph[线程索引]提供了区分不同线程所需的信息。#emph[启动]（launch）内核是指通知 GPU 并发执行某个特定内核函数的操作。它与普通函数调用的不同之处在于，内核会在稍后的某个时刻异步完成。像 CUDA 这样的框架提供了丰富的 API 功能，用于等待此类异步计算的结束，或在多个独立的内核启动之间强制施加顺序约束。在 GPU 上启动大量线程极其高效，因此无需像 #raw("pbrt") 中用于 CPU 并行的 #raw("ThreadPool") 类那样，通过线程池来摊销这一开销。

内核既可以从 CPU 启动，也可以从 GPU 启动，不过 #raw("pbrt") 只采用前者。与普通函数调用不同，内核启动无法向调用者返回任何值。因此，内核必须在退出之前将其结果写入内存。

区分 CPU 与 GPU 的一个重要硬件简化是：GPU 将多个线程捆绑成我们称之为#emph[线程组]（thread group）的单位。#footnote[该术语在 OpenCL 和 Vulkan 中对应#emph[子组]（subgroup），在 CUDA 的模型中对应#emph[warp]，在 AMD GPU 上对应#emph[wavefront]。]线程组（在当前大多数 GPU 上为 32 个线程）一起执行指令，这意味着组内可以共享单个指令解码器，而不需要每个执行中的线程各有一个。这样一来，原本用于指令译码的硅片面积就可以被用于增加 ALU，从而提升并行度。大多数 GPU 编程模型还会将线程组进一步组织成更大的聚合单位——不过 #raw("pbrt") 的 GPU 实现并未使用它们，因此我们在此不再深入讨论。

虽然线程组带来的硬件简化实现了额外的并行性，但取消每线程指令译码器也带来了可能对性能产生重大影响的限制。要在 GPU 上高效实现算法，需要对算法有透彻的理解。尽管线程组中的各个线程可以像不同 CPU 核心上的线程那样独立工作，但它们在程序中遵循的执行路径越相似，所能达到的性能就越好。这是一种与 CPU 不同的性能模型，在优化代码时是一个需要细致考虑的要点：性能不仅取决于单个线程所执行的计算，还取决于同样的计算在同一组内与其他线程同时执行的频率。

例如，考虑下面这段简单的代码：

```
if (condition) a();
else b();
```

在 CPU 上执行时，处理器会测试条件，然后根据条件的值执行 #raw("a()") 或 #raw("b()")。在 GPU 上，情况则更为复杂：如果线程组中的所有线程都遵循相同的控制流路径，那么执行过程与 CPU 上一样。然而，如果一部分线程需要求值 #raw("a()")，另一部分需要求值 #raw("b()")，那么 GPU 会执行两个函数的指令，只是每次执行时禁用其中一部分线程。这些被禁用的线程意味着错失了执行有效工作的机会。

在最坏的情况下，计算可能被完全串行化到单个线程的粒度，导致 $32 ×$ 的性能损失，这在很大程度上会抵消 GPU 的优势。路径追踪这类算法尤其容易受到这种行为的影响，这是光的物理特性所致：当一束光与物体交互时，它往往会发散开来，并最终以非零概率到达环境中的每一个部分。假设一组光线由一个线程组处理：由于这一特性，最初内聚的计算之后可能会遇到系统中分布在不同部分实现的许多不同形状和材质。需要额外的工作将计算重新排序为内聚的分组，以避免这种退化行为。

结合线程组来理解，10.3.3 节中 #raw("FloatMixTexture::Evaluate()") 方法的实现会更容易明白。其函数体为：

```
Float amt = amount.Evaluate(ctx);
Float t1 = 0, t2 = 0;
if (amt != 1) t1 = tex1.Evaluate(ctx);
if (amt != 0) t2 = tex2.Evaluate(ctx);
return (1 - amt) * t1 + amt * t2;
```

下面这种更自然的实现最终会计算出相同的结果：

```
Float amt = amount.Evaluate(ctx);
if (amt == 0) return tex1.Evaluate(ctx);
if (amt == 1) return tex2.Evaluate(ctx);
return (1 - amt) * tex1.Evaluate(ctx) + amt * tex2.Evaluate(ctx);
```

从 GPU 执行的角度来看，我们可以看出第一种实现的好处。如果一部分线程的 #raw("amt") 值为 0，一部分为 1，其余的介于两者之间，那么第二种实现会执行两次求值 #raw("tex1") 和 #raw("tex2") 的代码，每次针对不同的线程子集。#footnote[这里假设编译器无法自动地按照我们手动完成的方式重构代码。它也许可以，也许不行；我们的经验是，最好不要对编译器抱有过高期望，以免失望。] 而在第一种实现中，所有需要求值 #raw("tex1") 的线程会一起执行，#raw("tex2") 也是如此。

当线程组中的所有线程在程序中遵循相同的控制流路径时，我们称线程组内的执行是#emph[收敛的]（converged）；而在程序执行过程中，当一部分线程沿一条路径执行、另一部分线程沿另一条路径执行时，我们称执行在该处变得#emph[发散的]（divergent）。一定程度的发散是不可避免的，但发散越少越好。可以通过编写代码块时尽量减少独立控制路径的数量，以及通过对工作进行排序使线程块中的所有线程执行相同的操作，来改善收敛性。后一种思路将在 15.3 节讨论 #raw("WavefrontPathIntegrator") 所执行的一组内核时反复出现。

线程组带来的一个影响是，像俄罗斯轮盘赌这样的技术在 CPU 和 GPU 上可能产生不同的性能影响。对于 #raw("pbrt") 的 CPU 积分器，如果一条光线路径因俄罗斯轮盘赌而终止，CPU 线程可以立即开始处理一条新路径。而根据渲染计算在 GPU 上映射到线程的方式，终止一条光线路径未必带来同样的好处，因为它可能只是导致一个空闲线程随同原本仍然活跃的线程组一起继续存在。

==== 内存层次结构

CPU 和 GPU 内存系统体系结构的巨大差异进一步影响了系统应如何组织才能在各自类型的处理器上高效运行。表 15.1 总结了一款具有代表性的现代 CPU 和 GPU 的一些相关指标，在撰写本书时它们的价格大致相同。

#figure(
  [
#text(size: 8.5pt)[
#table(
  columns: (1fr, 1fr, 1fr,),
  align: (left + horizon,)*3,
  inset: 4pt,
  stroke: 0.4pt + luma(180),
  table.header([#strong[]], [#strong[AMD 3970x CPU]], [#strong[NVIDIA 3090 RTX GPU]]),
  [处理器], [32], [82],
  [峰值单精度 TFLOPS], [3.8], [36],
  [峰值内存带宽], [$∼ 100$ GiB/s], [936 GiB/s],
)
]
  ],
  caption: [表 15.1：一款具有代表性的现代 CPU 和 GPU 的关键特性。在撰写本书时，这款 CPU 和 GPU 的价格大致相同，但它们以截然不同的体系结构提供计算能力。本表总结了它们最重要的一些特性。],
  numbering: none,
  gap: 8pt,
)

有两个差异立刻显现出来：GPU 的峰值内存带宽和 TFLOPS（每秒万亿次浮点运算）数量都约为 CPU 的十倍。同样明显的是，仅靠对存储在内存中的值进行操作，两种处理器都无法达到其峰值性能。例如，CPU 所能实现的 3.8 TFLOPS，如果每操作一个 4 字节浮点值都要从内存中读取，就需要 15.2 TB/s 的内存带宽。因此，我们可以看出，诸如遍历一个大数组、读取每个值、求其平方、再把结果写回内存这样的计算，其性能不会受限于处理器的计算能力，而是受限于内存带宽。我们称这类计算是#emph[带宽受限的]（bandwidth limited）。

衡量计算的一个有用指标是其#emph[算术强度]（arithmetic intensity），通常以每访问一字节内存所执行的浮点运算次数来度量。将峰值 TFLOPS 除以峰值内存带宽，可以得到处理器达到峰值性能所需的算术强度。对于这款 CPU，我们可以看到大约是每字节 38 次浮点运算（FLOPS），即每从内存读取一个 4 字节的 #raw("float") 需要 152 次 FLOPS。对于 GPU，这两个值分别为 38.5 和 154——值得注意的是，两者几乎完全相同。鉴于这样的算术强度要求，计算很容易变成带宽受限的。

因此，必须通过某种组合方式——既复用从内存中读取的每个值，又复用存储在片上内存中的中间计算值——才能达到峰值浮点性能。处理器的寄存器堆和缓存层次结构对于保持其高效运转至关重要，它们使某些值可以从更快的片上内存中获取，不过它们对两类架构的影响截然不同。参见表 15.2，其中列出了与示例 CPU 和 GPU 上单个处理器相关的其他一些数据。

#figure(
  [
#text(size: 8.5pt)[
#table(
  columns: (1fr, 1fr, 1fr,),
  align: (left + horizon,)*3,
  inset: 4pt,
  stroke: 0.4pt + luma(180),
  table.header([#strong[]], [#strong[AMD 3970x CPU]], [#strong[NVIDIA 3090 RTX GPU]]),
  [并发执行线程数], [1], [32],
  [最大可用线程数], [2], [1,024],
  [线程], [32], [2],
  [每周期每线程 #raw("float") 操作数], [32], [2],
  [寄存器], [160 (#raw("float"))], [65,536],
  [L1 缓存], [32 KiB（数据）], [128 KiB],
  [L2 缓存], [512 KiB], [$∼ 75$ KiB],
  [L3 缓存], [4 MiB], [无],
)
]
  ],
  caption: [表 15.2：示例 CPU 和 GPU 处理器的关键属性。该表总结了表 15.1 中 CPU 和 GPU 的一些相关的单处理器数据。对于 CPU，“最大可用线程数”是指无需付出操作系统线程切换代价即可切换到的线程数量。此外，这里的 CPU 寄存器数量是乱序执行可用的寄存器总数，远多于指令集可见的数量。GPU 上的 L2 缓存由所有处理器共享，CPU 上的 L3 缓存由四个处理器共享；这里我们报告的是这些缓存大小除以共享它们的处理器数量后的结果。],
  numbering: none,
  gap: 8pt,
)

要理解这些差异，从缓存大小相对于运行线程数量的角度来比较两者是很有启发性的。（缓存空间并不会显式地分配给线程，但这仍是一个有用的思维练习。）该 CPU 的每个核心一次运行一个线程，另有一个线程随时可用于超线程，因此两个线程各自拥有 16 KiB 的 L1 缓存、256 KiB 的 L2 缓存和 2 MiB 的 L3 缓存。这样的内存容量足以提供一个相当宽的窗口来复用之前的值，也足以让我们无需担心 #raw("SurfaceInteraction") 结构的大小（它略小于 256 字节）；它可以轻松地放入靠近处理器的缓存中。这些宽裕的缓存层次结构对程序员是很大的帮助：他们只需确保程序在内存访问上具有一定的局部性，通常不必为此过度操心。

GPU 以 32 个线程为一组运行线程组，并有多达 31 个额外的线程组随时可以切换，因此共有 1,024 个线程在运行。这样每个线程只剩下 128 字节的 L1 缓存和 75 字节的 L2 缓存，分别是 CPU 的 $128 ×$ 倍和 $3500 ×$ 倍。如果 GPU 线程访问的是相互独立的内存位置，那么缓存所能提供的数据复用窗口就非常小。因此，合理组织 GPU 计算，使线程尽可能访问内存中相同的位置，可以显著提高缓存的有效性，从而提升性能。

GPU 用大容量寄存器堆部分弥补了其小缓存的不足；在本例中，每个 GPU 处理器有 65,536 个 32 位寄存器，即每个线程可分得 64 个或更多。（注意，这个寄存器堆的总存储容量实际上是该处理器 L1 缓存的两倍。）如果能够将计算组织成恰好装入其寄存器分配额度、且内存流量有限（尤其是与其他线程不同的读取）的形式，那么它就能在 GPU 上获得高性能。

分配给内核的寄存器数量必须在编译时确定；这需要编译器进行权衡。一方面，为内核分配更多寄存器可以给它提供更多片上存储，从而通常能减少它所需的内存带宽。然而，分配给内核的寄存器越多，处理器上能调度的线程就越少。以示例 GPU 为例，为内核的每个线程分配 64 个寄存器意味着一个处理器上可以同时运行 1,024 个线程；每线程 128 个寄存器则只能运行 512 个线程，依此类推。运行的线程越少，通过线程切换来隐藏内存延迟就越困难，当所有线程都因等待内存读取而停顿时，性能可能会下降。

这些约束带来的影响是：减小对象的尺寸可以显著提升 GPU 上的性能。这样做既减少了从内存读取它们时消耗的带宽（如果计算受带宽限制，这可能会提升性能），又可以减少它们被加载后存储所占用的寄存器数量，从而可能允许运行更多线程，进而更有效地隐藏延迟。这一主题在本章后面会反复出现。

线程组中各线程所访问内存位置的相干性也会影响性能。一个合理的思考模型是基于处理器的缓存行。常见的 GPU 缓存行大小为 128 字节。线程组中各线程进行一次内存访问的代价与它们访问的缓存行总数相关。最好的情况是它们都访问同一条缓存行，且该位置已在缓存中。（因此，在 128 字节缓存行大小下，32 个线程访问连续的、按缓存行对齐的 4 字节值（如 #raw("float")）时，只会访问一条缓存行。）如果所访问的位置对应于缓存中已有的少量缓存行，性能仍然是可以接受的。

发生缓存未命中时，必须读取整条缓存行。在这里，各线程所访问位置的相干性同样对性能有很大影响：如果所有位置都在同一条缓存行内，那么只需执行一次内存读取。如果 32 个线程访问的位置位于不同的缓存行，则需要 32 次独立的内存读取；不仅要为读取这么多数据付出可观的带宽代价，还会带来多得多的内存延迟——很可能多到无法有效隐藏。因此，后续实现中的另一个重要主题就是组织数据结构和计算，以提高线程组中各线程所访问内存位置的相干性。

与内存性能相关的最后一个问题，源于计算可能引用多种不同类型的内存。GPU 拥有自己的#emph[设备内存]，它不同于 CPU 使用的#emph[主机内存]。每个 GPU 处理器都提供一块小容量、高性能的#emph[共享内存]，可供运行于其上的线程使用。#footnote[共享内存对应于 OpenCL 中的本地内存、DirectX Compute 中的线程组共享内存，以及 CUDA 中的共享内存。] 最好将其理解为一种手动管理的缓存。共享内存以及 L1、L2 缓存的带宽远高于设备内存，延迟也低得多；而主机内存则是 GPU 访问成本最高的内存：任何读写都必须封装成事务，通过连接 CPU 与 GPU 的、相对较慢的 PCI Express 总线发送。在计算的多个阶段中以最优方式放置数据，并在必要时移动数据，需要专业知识和额外的工程投入。

#raw("pbrt") 通过使用#emph[托管内存]巧妙地回避了这个问题。托管内存位于统一的地址空间中，CPU 和 GPU 均可访问。其物理位置并不固定，可以按需迁移以提升性能。这种自动迁移会带来少许额外的性能开销，但相比不必再对内存分配进行微观管理所带来的便利，这点代价非常值得。在 #raw("pbrt") 中，CPU 在托管内存中初始化场景，而当 GPU 开始渲染时，只需支付一次这种迁移成本。最后，再从 #raw("Film") 中读回最终图像时，还会产生少量开销。在下面的实现中，当 CPU 代码在 GPU 上启动内核时，务必不要无意中访问 GPU 内存，否则会损害性能。

=== 15.1.2 组织渲染计算

牢记这些影响 GPU 性能的因素后，我们便可以考虑以不同方式组织 #raw("pbrt") 的渲染计算，使其适合在 GPU 上运行。首先，考虑采用与 #raw("ImageTileIntegrator") 中相同的并行分解方式：将图像的每个图块分配给一个线程，由该线程负责计算该图块中的像素采样。这种方法从一开始就不可行。它不仅不太可能提供足够多的线程来填满 GPU，而且当线程以组为单位执行时，图块之间的负载不均衡还会被进一步放大。（回想一下图 1.17，它展示了渲染图 1.11 中各图像块所耗时间的直方图。）由于一个线程组会一直执行到其中所有线程都完成为止，因此，与将耗时较长的线程集中在较少的线程组中相比，把它们分散到许多不同的线程组中会使性能更差。

另一种自然的方法是为每个像素采样分配一个线程，启动与像素采样数量相同的线程，并让每个线程执行与 CPU 上相同的代码来计算一个像素采样。这样，每个线程的任务就是生成一条相机光线、找出最近的交点、计算交点处的材质和纹理，依此类推。这称为#emph[巨型内核]方法，因为单个大型内核负责一条光线的全部渲染计算。这种方法为 GPU 提供了绰绰有余的并行性，但会严重受制于执行发散。虽然在找到交点之前，各线程的计算可能保持一致，但如果不同光线命中了具有不同材质的物体，或者命中了材质相同但纹理不同的物体，它们的执行就会发散，性能也会迅速恶化。

即使所有相机光线都命中了具有相同材质的物体，在追踪第一批间接光线时，这种一致性通常也会丧失：有些光线可能找不到交点并离开场景，有些可能命中具有各种材质的物体，还有一些最终可能在参与介质中发生散射。每种不同情况都会导致执行发散。例如，即使所有线程最终都要对光源 BVH 进行采样，它们也可能不会在同一时刻执行该操作，因此这段代码可能会被执行多次，正如采用较差的方式实现 #raw("FloatMixTexture") #raw("Evaluate()") 方法时的情况一样。可以预期，随着时间推移，所有线程都会完全发散，导致处理效率降低，降幅可达一个线程组中线程数量这一倍数。

通过在内核执行过程中加入工作调度与重排序，可以改善巨型内核光线追踪器的性能。这样的巨型内核光线追踪器实际上可以看作一个线程组级的状态机，它会依次选择要执行的操作：“生成相机光线”、“查找最近交点”、“计算并采样漫反射 BSDF”、“采样光源 BVH”等。它可以根据希望执行相应操作的线程数量来选择操作。

这种方法可以大幅改善执行的一致性。例如，如果只有一个线程正在等待计算并采样漫反射 BSDF，那么可以推迟这项工作，让其他线程继续追踪光线并执行其他渲染任务。也许其中一些光线会与漫反射表面相交，从而加入需要执行该操作的线程行列。当最终选中这项操作时，它便能服务于更多线程，从而避免重复执行。

直接实现巨型内核方法确实存在一些缺点。巨型内核本身可能包含大量代码（实际上涵盖了渲染器需要执行的全部工作），因此 Depending on 光线追踪器的复杂程度，编译时间可能会很长。此外，它们只能在同一线程组的线程之间寻找共同工作，至多也只能在单个 GPU 处理器上运行的线程之间寻找共同工作。因此，可能无法达到最优的线程一致性。尽管如此，这种方法仍然很好，也是如今实时光线追踪器最常采用的方法。

另一种主要的 GPU 光线追踪器架构称为#emph[波前]。波前光线追踪器将主要操作拆分到不同的内核中，每个内核并行处理大量像素采样：例如，一个内核生成相机光线，另一个内核查找光线交点，也许还有一个内核计算漫反射材质，另一个计算电介质材质，依此类推。这些内核以数据流架构组织，其中每个内核都可以将额外工作加入队列，交由后续的一个或多个内核执行。

波前方法的一大优势是，每个内核开始执行时都可以保持完全一致：漫反射材质内核仅针对材质为漫反射的交点调用，其他内核同理。虽然内核内部的执行仍可能发散，但经常从一致的执行状态开始，可以显著提升性能；对于拥有种类繁多的材质、BSDF、光源等的系统而言，尤其如此。

波形前沿方法的另一个优点是可以为不同的内核分配不同数量的寄存器。这样，简单的内核可以使用更少的寄存器，从而在更有效的延迟隐藏中获得收益，而只有较复杂的内核才需要承担这种权衡的代价。相比之下，巨型内核的寄存器分配必须按照整个渲染计算集合中的最坏情况来进行。

然而，波形前沿光线追踪器要付出带宽方面的代价。由于数据在内核启动之间不会驻留在片上，每个内核都必须从内存读取其全部输入，然后再把结果写回内存。相比之下，巨型内核通常可以把中间信息保留在片上。与巨型内核相比，波形前沿光线追踪器的性能更可能受限于内存带宽的容量而非 GPU 的计算能力。这是一种不理想的情况，因为据预测，在未来的处理器架构中，带宽的增长速度将继续慢于计算能力。

最近 GPU 增加了硬件光线追踪能力，这催生了一些图形编程接口，允许用户指定在光线追踪的各个阶段运行哪些内核。这为巨型内核和波形前沿两种方法提供了一种替代方案，避免了两者的许多缺点。使用这些 API，用户不仅为生成初始光线等操作提供单个内核，还可以指定在光线求交点处运行的多个内核——例如，在给定点运行的内核可以根据物体的材质来确定。调度的计算以及各阶段之间数据流的编排不再是用户的负担，GPU 的硬件和软件有机会以针对硬件架构调优的方式来调度工作。（这些 API 的语义将在 15.3.6 节中进一步讨论。）

=== 15.1.3 系统概述

这个版本的 #raw("pbrt") 在其 GPU 渲染路径中采用了波形前沿方法，不过它的某些内核将光线追踪计算的多个阶段融合在一起，以减少所使用的内存流量。考虑到 #raw("pbrt") 所支持的材质、#raw("BxDF") 和光源的多样性，我们发现这种方法非常合适。此外，像体积散射这样的渲染特性也能很好地融入其中：如果场景不包含这些效果，我们可以完全跳过相应的内核。

与面向 CPU 的 #raw("Integrator") 一样，#raw("BasicScene") 会解析场景描述并存储表示场景各组成部分的各种实体。当使用波形前沿积分器时，解析后的场景会被传递给 #raw("RenderWavefront()") 函数，该函数定义在文件 #raw("wavefront/wavefront.cpp") 中。除了一些例行整理工作之外，它的主要任务是分配一个 #raw("WavefrontPathIntegrator") 类的实例并调用其 #raw("Render()") 方法。由于这些整理工作并不有趣，我们不会在此给出其实现。

#raw("WavefrontPathIntegrator") 构造函数以与 CPU 渲染器相同的方式，将 #raw("BasicScene") 中的许多实体转换为 #raw("pbrt") 对象：所有光源都被转换为相应 #raw("Light") 类的实例，相机、胶片、采样器、光源采样器、介质、材质和纹理也是如此。然而，一个重要的区别是，为它们提供的 #raw("Allocator") 会分配托管内存，以便可以在 CPU 上初始化并由 GPU 访问。另一个区别是，只有部分形状通过 #raw("pbrt") 的 #raw("Shape") 实现来处理。像三角形这类得到 GPU 光线求交硬件原生支持的形状，则改用该硬件来处理。最后，图像贴图纹理使用一种专门的实现，利用 GPU 的纹理硬件进行纹理查找。

#figure(
  [
#image("/figures/Wavefront_Rendering_on_GPUs__pha15f02.svg", width: 422.5pt)
  ],
  caption: [图 15.2：波形前沿积分器所用内核的概览。箭头对应于各队列，内核可以在这些队列上为后续内核排入工作。在生成相机光线之后，后续内核会对每个光线深度执行一次，直至最大深度。为简单起见，处理次表面散射的内核未包含在此图中。],
  numbering: none,
  gap: 8pt,
)

一旦场景表示准备就绪，调用 #raw("WavefrontPathIntegrator::Render()") 即可开始渲染过程。该方法的实现细节将是本章后续几节的主题，但图 15.2 给出了它所启动内核的概览。#footnote[在本章余下部分描述 #raw("WavefrontPathIntegrator") 时，我们会频繁使用“启动内核”这一术语来描述其操作，尽管当它在 CPU 上运行时，“启动”只是一个函数调用，而内核也只是一个普通的类方法。] 计算的顺序与 #raw("VolPathIntegrator::Li()") 方法的顺序类似，只是被分解成了多个内核。队列被用于在内核之间缓冲工作：每个内核可以把工作推入一个或多个队列，以便在后续内核中处理。

渲染从一个为若干像素样本（通常约一百万个）生成相机光线的内核开始。有了相机光线之后，就可以开始循环直至最大光线深度。每轮循环中会执行以下内核：

- 首先，使用 #raw("Sampler") 生成供光线使用的样本，并将其存储在内存中，供后续内核使用。

- 求出每条光线与场景几何体的最近交点。求这些交点的内核会把工作推入多种队列，交由其他内核处理，其中包括一个用于逃逸出场景的光线的队列、一个用于命中发射几何体的光线的队列，以及一个用于穿过参与介质的光线的队列。与表面相交的光线则被推入按材质类型划分工作的队列。

- 随后处理穿过参与介质的光线，如果光线发生散射，可能会将阴影光线和间接光线排入队列。之前已发现与表面相交但未散射、且不穿过介质的光线，会被推入与求交内核所用相同类型的各种队列。

- 命中发射几何体的光线和离开场景的光线由两个内核处理，它们都会更新光线的辐射亮度估计，以纳入这类光线所发现的发射效果。

- 然后逐个处理每种材质，针对材质类型使用专门化的独立内核。先对纹理求值以初始化 #raw("BSDF")，然后对光源进行采样。这同样会导致间接光线和阴影光线被排入队列。

- 最后一个内核追踪阴影光线，并将其贡献计入光线的辐射亮度估计，其中包括计算光线在参与介质中的吸收。



在达到最大光线深度之前，循环会再次开始，队列中的间接光线将取代相机光线，成为接下来要追踪的光线。

== 15.2 实现基础

在讨论 wavefront 积分器的实现及其内核的细节之前，我们先来介绍它所依赖的一些底层能力，以及我们用来隐藏平台特定 API 细节的抽象。

=== 15.2.1 执行与内存空间的指定

如果你浏览过 #raw("pbrt") 的源代码，就会注意到许多函数的签名中包含一个 #raw("PBRT_CPU_GPU")。为了避免干扰阅读，到目前为止我们在书中正文中省略了所有这些内容。现在我们必须更仔细地关注它们。

当 #raw("pbrt") 在启用 GPU 支持的情况下编译时，编译器必须知道系统中的每个函数是仅用于 CPU 执行、仅用于 GPU 执行，还是在两类处理器上都可以执行。在某些情况下，一个函数可能只能在两者之一上运行——例如，如果它使用了另一类处理器不支持的底层功能。在其他情况下，它可能可以在两者上运行，尽管这样做未必合理。例如，一个执行大量串行处理的对象构造函数就不适合在 GPU 上运行。

#raw("PBRT_CPU_GPU") 隐藏了指示这些特性的平台特定细节。（在使用 CUDA 时，它会转换为 #raw("__host__") #raw("__device__") 说明符。）还有一个 #raw("PBRT_GPU") 宏，表示某个函数只能从 GPU 代码中调用。这些宏都定义在文件 #raw("pbrt.h") 中。如果没有提供说明符，则该函数只能从运行在 CPU 上的代码中调用。

这些说明符也可以用于变量声明，效果类似。#raw("pbrt") 只是偶尔将它们用于此目的，大多数情况下使用托管内存来实现。（还有一个 #raw("PBRT_CONST") 变量限定符，用于以 CPU 和 GPU 都能访问的方式定义大型常量数组。）

除了告知编译器应为哪些处理器编译函数之外，将这些说明符放在函数签名中还能让编译器判断一次函数调用是否有效：仅限 CPU 的函数直接调用仅限 GPU 的函数（或反之）会导致编译期错误。

=== 15.2.2 在 GPU 上启动内核

#raw("pbrt") 还提供了一些函数，用于抽象在 GPU 上启动内核的平台特定细节。它们都定义在文件 #raw("gpu/util.h") 和 #raw("gpu/util.cpp") 中。

其中最重要的是 #raw("GPUParallelFor()")，它会启动指定数量的 GPU 线程，并为每个线程调用所提供的内核函数，向其传入一个从零到线程总数之间的索引。传给一个线程组中所有线程的索引值总是跨越一个连续的范围。这是一个重要的性质，例如，使用该索引对 #raw("float") 数组进行索引就会产生连续的内存访问。

这个函数是 #raw("ParallelFor()") 在 GPU 上的对应物，区别在于它总是从零开始迭代，而不是接受一个一维范围，并且它还接受一个描述内核功能的描述字符串。其实现中包含跟踪每个内核在 GPU 上执行总耗时的代码，从而可以在渲染完成后使用所提供的描述字符串打印性能分解报告。

```
<<GPU Launch Function Declarations>>=
template <typename F>
void GPUParallelFor(const char *description, int nItems, F func);
```

与 #raw("ParallelFor()") 类似，一次 #raw("GPUParallelFor()") 调用的所有工作都会在后续 #raw("GPUParallelFor()") 调用的任何工作开始之前完成，而且它通常也与 lambda 函数一起使用。下面是一个简单的用法示例：回调函数 #raw("func") 以单个整数参数被调用，该参数对应于它所负责的条目索引。另请注意，lambda 函数需要带有 #raw("PBRT_GPU") 说明符，以表明它将从 GPU 代码中被调用。

```
float *array = /* allocate managed memory */;
GPUParallelFor("Initialize array", 100,
               [=] PBRT_GPU (int i) { array[i] = i; });
```

我们提供了一个宏，用于为 #raw("GPUParallelFor()") 及相关函数指定 lambda 函数，它会添加 #raw("PBRT_GPU") 说明符，并隐藏一些平台系统特定的细节（此处正文中未包含这些内容）。

```
<<GPU Macro Definitions>>=
#define PBRT_CPU_GPU_LAMBDA(...) [=] PBRT_CPU_GPU (__VA_ARGS__)
```

我们没有提供类似于 #raw("ParallelFor2D()") 的用于遍历二维数组的变体，尽管实现起来很容易；#raw("pbrt") 只是没有这种功能的需求。

尽管对 #raw("GPUParallelFor()") 的相继调用之间执行是串行化的，但必须意识到 CPU 和 GPU 的执行是解耦的。当 #raw("GPUParallelFor()") 调用在 CPU 上返回时，GPU 上对应的线程往往甚至尚未启动，更不用说完成了。GPU 上的工作是异步进行的。虽然这种执行模型因此需要在两个处理器之间进行显式的同步操作，但它对于实现高性能至关重要。考虑图 15.3 所示的两种方案；如果自动同步两个处理器的执行，就意味着在任一时刻只能有一个处理器在运行。

#figure(
  [
#image("/figures/Wavefront_Rendering_on_GPUs__pha15f03.svg", width: 209.6pt)
  ],
  caption: [图 15.3：同步与异步 CPU/GPU 执行的比较。(a) 如果两个处理器是同步的，则始终只有一个在执行。CPU 在 GPU 上启动内核后会停顿，而内核结束后 GPU 又会空闲，直到 CPU 恢复并启动下一个内核。(b) 在异步模型中，CPU 在启动每个内核后继续执行，并能够在 GPU 处理较早的内核时继续将更多内核加入队列。相应地，GPU 也不需要等待下一批工作。],
  numbering: none,
  gap: 8pt,
)

这种模型的一个含义是，CPU 在读取托管内存中由 GPU 计算的值时必须小心时机。例如，如果实现中的代码试图在启动最后一个渲染内核之后立即读取最终图像，那么它几乎肯定会读到不完整的结果。因此我们需要一种机制，让 CPU 能够等待之前所有内核启动完成。这一能力由 #raw("GPUWait()") 提供。同样，其实现未包含在此处，因为它基于平台特定的功能。

```
<<GPU Synchronization Function Declarations>>=
void GPUWait();
```

=== 15.2.3 结构体数组布局

如前所述，GPU 的线程组执行模型会影响程序执行所产生的内存访问模式。其后果之一是，数据在内存中的布局方式可能对性能产生显著影响。为了理解这个问题，考虑下面这个光线结构的定义：

```
struct SimpleRay {
    Point3f o;
    Vector3f d;
};
```

现在考虑一个以 #raw("SimpleRay") 队列作为输入的内核。例如，这样的内核可能负责找出每条光线最近的交点。该队列的一种自然表示是 #raw("SimpleRay") 的数组。（这种布局称为#emph[结构体数组]，有时缩写为 #emph[AOS]。）这样的队列在内存中的布局如图 15.4 所示，其中每个 #raw("SimpleRay") 占据一段连续的内存区域，其元素存储在内存中相邻的位置。

#figure(
  [
#image("/figures/Wavefront_Rendering_on_GPUs__pha15f04.svg", width: 279.1pt)
  ],
  caption: [图 15.4：#raw("SimpleRay") 结构体数组的内存布局。每条光线的各元素在内存中是连续存放的。],
  numbering: none,
  gap: 8pt,
)

现在考虑线程组中的线程将各自对应的光线读入内存时会发生什么。如果指向该数组的指针是 #raw("rays")，而传给每个线程 lambda 函数的索引是 #raw("i")，那么每个线程可能一开始就会用类似下面的代码来读取它的光线：

```
SimpleRay r = rays[i];
```

生成的代码通常会分别加载原点和方向的各个分量。图 15.5(a) 展示了线程组中的每个线程加载其光线原点的 #raw("x") 分量时所访问的内存位置分布。这些位置跨越了许多缓存行，因而会带来性能开销。

#figure(
  [
#image("/figures/Wavefront_Rendering_on_GPUs__pha15f05.png", width: 455.0pt)
  ],
  caption: [图 15.5：内存布局对读取相干性的影响。(a) 在采用结构体数组布局时，如果线程组中的线程 $upright(t)_(i)$ 加载其光线原点的 #raw("x") 分量，每个线程读取的内存位置都与前一个线程相隔 #raw("sizeof(SimpleRay)")；假设 #raw("Float") 占 4 字节，则这里相隔 24 字节。因此，必须访问多个缓存行，并产生相应的性能开销。(b) 采用结构数组布局时，线程组中的线程会访问连续的位置来读取 #raw("x") 分量；根据数组的对齐方式，这对应于 1 次或至多 2 次缓存行访问。其性能通常要好得多。],
  numbering: none,
  gap: 8pt,
)

另一种布局称为#emph[结构数组]，即 #emph[SOA]。这种方法的思路是有效地转置对象在内存中的布局：将所有原点的 #raw("x") 分量连续存储在一个由 #raw("Float") 组成的数组中，再将所有原点的 #raw("y") 分量连续存储在另一个 #raw("Float") 数组中，依此类推。我们可以声明一个专用结构体来表示按这种方式布局的 #raw("SimpleRay") 数组：

```
struct SimpleRayArray {
    Float *ox, *oy, *oz;
    Float *dx, *dy, *dz;
};
```

相应地，如果线程组中的线程想要加载其光线原点的 #raw("x") 分量，只需使用表达式 #raw("rays.ox[i]") 即可加载该值。所访问的位置在内存中连续，因而跨越的缓存行要少得多#footnote[另一种选择是#emph[结构数组的数组]，即 #emph[AOSOA]。它通过反复对固定大小（例如 32 个元素）的数组应用 SOA，并将这些数组收集到结构体中，在 AOS 与 SOA 之间提供了一种折中方案。这样既能获得 SOA 的许多优势，又能进一步改善内存访问的局部性。]（图 15.5(b)）。

然而，这种性能优势也带来了代码更加笨拙的代价。采用这种方法加载整条光线时，需要分别索引构成它的每个数组，例如

```
SimpleRay r(Point3f(rays.ox[i], rays.oy[i], rays.oz[i]),
            Vector3f(rays.dx[i], rays.dy[i], rays.dz[i]));
```

若要以 SOA 格式将光线写入内存，则需要进行更加冗长的人工索引；AOS 数组语法的简洁性已经不复存在。

为了避免这种复杂性，本章余下部分的代码大量使用 #raw("SOA") 模板类型，使我们能够以与结构体数组数据布局中的数组索引完全相同的语法来处理 SOA 数据。对于任何具有 #raw("SOA") 模板特化的类型（例如 #raw("pbrt") 中常规的 #raw("Ray") 类），都可以编写如下代码：

```
SOA<Ray> rays(1024, Allocator());
int index = ...;
Ray r = rays[index];
Transform transform = ...;
rays[index] = transform(r);
```

对该数组的读取和写入都使用常规的 C++ 数组索引语法来表达。

实现这类 #raw("SOA") 类在编程上并不困难，但相当繁琐，尤其是在有许多类型需要采用 SOA 布局时。因此，#raw("pbrt") 包含一个小型实用程序 #raw("soac")（#emph[结构数组编译器]），用于自动完成这一过程。其源代码位于 #raw("pbrt") 发行版的 #raw("cmd/soac.cpp") 文件中。它的实现并没有多少值得称道之处，因此这里不予讨论，但我们会介绍它的用法，以及它所生成的 #raw("SOA") 类型定义的形式。

#raw("soac") 采用如下形式的自定义格式来接收结构规范：

```
flat Float;
soa Point2f { Float x, y; };
```

这里，#raw("flat") 指定后面的类型应直接存储在数组中，而 #raw("soa") 指定一个结构体。虽然这里没有展示，但 #raw("soa") 结构体本身也可以包含其他 #raw("soa") 结构体类型。更多示例参见 #raw("pbrt") 源代码中的 #raw("pbrt.soa") 和 #raw("wavefront/workitems.soa") 文件。

这种格式易于解析，并且足以提供生成 #raw("pbrt") 的 #raw("SOA") 类型定义所需的信息。一种更稳健的解决方案是修改 C++ 编译器，使其能够选择性地为已经解析的类型生成 #raw("SOA") 类型定义，这样也无需编写代码来解析自定义格式。当然，这种方法的实现比 #raw("soac") 更加复杂。

编译 #raw("pbrt") 时，会调用 #raw("soac") 根据 #raw("*.soa") 规范生成头文件。例如，#raw("pbrt.soa") 会被转换为 #raw("pbrt_soa.h")；系统编译完成后，可以在 #raw("pbrt") 的构建目录中找到该文件。对于规范文件中定义的每一种 #raw("soa") 类型，#raw("soac") 都会生成一个 #raw("SOA") 模板特化。下面是针对 #raw("Point2f") 生成的特化。（这里我们将自动生成的代码放入了书中正文以便详细剖析，与书中所有其他代码的处理流程正好相反。）

```
<<Point2f SOA Definition>>=
template <> struct SOA<Point2f> {
    <<Point2f SOA Types>>
    <<Point2f SOA Public Methods>>
    <<Point2f SOA Public Members>>
};
```

构造函数使用所提供的分配器，为类的各个成员变量分别分配数组空间。使用 #raw("this->") 语法来初始化成员变量看起来似乎有些多余，但它能确保当某个成员变量与某个构造函数参数同名时，成员变量仍然得到正确初始化。

```
<<Point2f SOA Public Methods>>=
SOA(int n, Allocator alloc) : nAlloc(n) {
    this->x = alloc.allocate_object<Float>(n);
    this->y = alloc.allocate_object<Float>(n);
}
```

#raw("SOA") 类的成员用于存储数组大小以及各个成员变量的指针。#raw("PBRT_RESTRICT") 限定符告知编译器不会有其他指针指向这些数组，从而可能使其生成更高效的代码。

```
<<Point2f SOA Public Members>>=
int nAlloc;
Float * PBRT_RESTRICT x;
Float * PBRT_RESTRICT y;
```

生成一个对 SOA 数组进行索引以读取值的方法并不困难。请注意，生成的代码要求该类具有默认构造函数，并且能够直接初始化类的成员变量。如果这些成员变量是私有的，该类应使用 #raw("friend") 声明，使它们可供其 #raw("SOA") 特化访问。

```
<<Point2f SOA Public Methods>>+=
Point2f operator[](int i) const {
    Point2f r;
    r.x = this->x[i];
    r.y = this->y[i];
    return r;
}
```

如何支持使用常规数组索引语法进行赋值则不那么显而易见。#raw("soac") 通过一个辅助类 #raw("GetSetIndirector") 的间接作用提供了这一能力。当以非 #raw("const") 的 #raw("SOA") 对象调用 #raw("operator[]") 时，它会返回该类的一个实例。这个实例不仅记录了指向 #raw("SOA") 对象的指针，还记录了索引值。

```
<<Point2f SOA Public Methods>>+=
GetSetIndirector operator[](int i) {
    return GetSetIndirector{this, i};
}
```

赋值由 #raw("GetSetIndirector") 的 #raw("operator=") 方法处理。给定一个 #raw("Point2f") 值，它便能利用 #raw("SOA *") 和索引执行相应的赋值。

```
<<Point2f SOA Types>>=
struct GetSetIndirector {
    void operator=(const Point2f &a) {
        soa->x[i] = a.x;
        soa->y[i] = a.y;
    }
    SOA *soa;
    int i;
};
```

绝不应显式声明 #raw("GetSetIndirector") 类型的变量。这个结构体的作用是让形如 #raw("p[i] = Point2f(...)") 的赋值对应于下面的代码：其中，开头的带括号表达式对应于调用 #raw("SOA") 类的 #raw("operator[]")，以获得一个临时的 #raw("GetSetIndirector")；随后的赋值则由它的 #raw("operator=") 方法处理。

```
(p.operator[](i)).operator=(Point2f(...));
```

#raw("GetSetIndirector") 还提供了一个 #raw("operator Point2f()") 转换运算符（此处未列出），用于处理使用非 #raw("const") 的 #raw("SOA") 对象读取 SOA 数组的情况。

最后给出一个注意事项：SOA 布局在访问具有一致性时是有效的，但在访问不一致时可能反而有害。如果多个线程以不一致的方式访问某个结构体类型的数组，那么 AOS 可能是更好的选择：在这种情况下，虽然每个线程对该结构的首次访问可能导致缓存未命中，但如果该结构中相邻的值仍在缓存中，其后续访问可能是高效的。相反，对 SOA 数据的不一致访问可能导致每次访问每个结构成员都发生缓存未命中，并因引入大量其他线程并不访问的多余值而污染缓存。

=== 15.2.4 工作队列

在回到渲染之前，我们要做的最后一项准备工作是定义两个类，用于管理光线追踪管线中内核的输入和输出。这两个类都定义在文件 #raw("wavefront/workqueue.h") 中。

第一个是 #raw("WorkQueue")，它表示一个由指定类型 #raw("WorkItem") 的对象组成的队列。队列中的项以 SOA 布局存储；这是通过公开继承该条目类型的 #raw("SOA") 模板类来实现的。这种继承还允许通过 #raw("SOA") 公开方法，使用常规的数组索引语法来索引工作队列中的项。

```
<<WorkQueue Definition>>=
template <typename WorkItem>
class WorkQueue : public SOA<WorkItem> {
  public:
    <<WorkQueue Public Methods>>
  protected:
    <<WorkQueue Protected Methods>>
  private:
    <<WorkQueue Private Members>>
};
```

构造函数接受队列可存储的最大对象数以及一个分配器，但将实际分配工作留给 #raw("SOA") 基类。

```
<<WorkQueue Public Methods>>=
WorkQueue(int n, Allocator alloc) : SOA<WorkItem>(n, alloc) {}
```

这里只有一个私有成员变量：队列中存储的对象数量。它使用平台特定的原子类型表示。当 #raw("WorkQueue") 在 CPU 上使用时，一个 #raw("std::atomic") 就足够了；这里展示的就是这种情况。

```
<<WorkQueue Private Members>>=
std::atomic<int> size{0};
```

简单的方法返回队列的大小并将其重置，使其不存储任何条目。

```
<<WorkQueue Public Methods>>+=
int Size() const {
    return size.load(std::memory_order_relaxed);
}
void Reset() {
    size.store(0, std::memory_order_relaxed);
}
```

向队列添加条目的方式是，通过调用 #raw("AllocateEntry()") 为其找到一个槽位。我们将该功能单独实现，以便 #raw("WorkQueue") 的子类可以在向队列添加条目时若需要进一步处理，实现自己的添加方法。在这种情况下，只需使用 #raw("SOA") 索引运算符将提供的值存储到指定位置即可。

```
<<WorkQueue Public Methods>>+=
int Push(WorkItem w) {
    int index = AllocateEntry();
    (*this)[index] = w;
    return index;
}
```

当为队列中的新条目占用一个槽位时，#raw("size") 成员变量会通过原子操作递增，因此多个线程无需任何额外协调即可并发地向队列添加条目。

回到线程访问内存的话题，我们最好为线程组中所有向队列添加条目的线程分配连续的槽位。鉴于队列的 SOA 布局，这样的分配会使写入发生在连续的内存位置上，从而带来相应的性能收益。我们在这里对 #raw("fetch_add") 的使用并不能提供这种保证，因为每个线程都是独立调用它的。然而，在存在线程组的情况下实现原子加法的一种常见方式是，将该操作在线程组内所有活跃线程上聚合，并为它们执行一次加法，再将相应的各个结果分配回各个线程。我们这里的代码假定采用了这样的实现；在假设不成立的平台上，值得使用能够给出该结果的其他机制。

```
<<WorkQueue Protected Methods>>=
int AllocateEntry() {
      return size.fetch_add(1, std::memory_order_relaxed);
}
```

#raw("ForAllQueued()") 使得可以并行地对 #raw("WorkQueue()") 中存储的所有条目应用某个函数。所提供的回调函数会接收它所负责的 #raw("WorkItem")。

```
<<WorkQueue Inline Functions>>=
template <typename F, typename WorkItem>
void ForAllQueued(const char *desc, const WorkQueue<WorkItem> *q,
                  int maxQueued, F &&func) {
    if (Options->useGPU) {
        <<Launch GPU threads to process q using func>>
    } else {
        <<Process q using func with CPU threads>>
    }
}
```

如果使用 GPU，则会为队列可存储的最大条目数启动线程，而不仅仅是为实际存储的条目数启动线程。这是因为内核是从 CPU 启动的，而队列中实际对象的数量存储在托管内存中。不仅为了调用 #raw("GPUParallelFor()") 而从 GPU 内存读回队列的实际大小是低效的，而且获取正确的值还需要与 GPU 同步，这会进一步损害性能。

因此，会启动一定数量肯定足够的线程，而没有条目可处理的线程会立即退出。由于在 GPU 上创建线程的开销极低，这种方法不会引入明显的开销。如果这确实成为问题，也可以直接从 GPU 启动内核，在这种情况下就可以启动恰好正确数量的线程。这里我们选择始终从 CPU 启动内核，以获得更高的简单性。

```
<<Launch GPU threads to process q using func>>=
GPUParallelFor(desc, maxQueued, [=] PBRT_GPU (int index) mutable {
    if (index >= q->Size())
        return;
    func((*q)[index]);
});
```

对于 CPU 处理而言，读取 #raw("size") 字段没有任何问题，因此可以将恰好正确数量的待处理条目传给 #raw("ParallelFor()")。

```
<<Process q using func with CPU threads>>=
ParallelFor(0, q->Size(), [&](int index) { func((*q)[index]); });
```

我们还会发现，支持多种对象类型并维护多个队列（每种类型一个）的工作队列也很有用。这一功能由 #raw("MultiWorkQueue") 提供。

```
<<MultiWorkQueue Definition>>=
template <typename T> class MultiWorkQueue;
```

这个类的定义是一个#emph[可变参数模板]特化，它通过 #raw("TypePack") 接收它要管理的所有类型 #raw("Ts")。

```
<<MultiWorkQueue Definition>>+=
template <typename... Ts> class MultiWorkQueue<TypePack<Ts...>> {
public:
  <<MultiWorkQueue Public Methods>>
private:
  <<MultiWorkQueue Private Members>>
};
```

#raw("MultiWorkQueue") 在内部展开为一组按类型划分的 #raw("WorkQueue") 实例，这些实例存储在一个元组中。

```
<<MultiWorkQueue Private Members>>=
pstd::tuple<WorkQueue<Ts>...> queues;
```

请注意上面代码片段中的省略号（#raw("...")），它是一种 C++ 的#emph[模板包展开]。这种展开只有在包含模板包（此处为 #raw("Ts")）时才有效，它会为每个指定的模板参数插入一次前面的元素，同时将 #raw("Ts") 替换为相应的类型。例如，一个假想的 #raw("MultiWorkQueue<TypePack<A, B>>") 将包含形如 #raw("pstd::tuple<WorkQueue<A>, WorkQueue<B>>") 的元组。这个以及接下来的基于模板的变换显著减少了实现同等功能原本所需的大量重复代码。

下面的模板方法返回特定工作条目对应的队列，该工作条目必须是 #raw("MultiWorkQueue") 模板参数之一。对元组条目的查找在编译期完成，因此不会带来额外的运行时开销。

```
<<MultiWorkQueue Public Methods>>=
template <typename T>
WorkQueue<T> *Get() {
    return &pstd::get<WorkQueue<T>>(queues);
}
```

#raw("MultiWorkQueue") 构造函数接受队列可存储的最大条目数和一个分配器。第三个参数是一个布尔值 span，用于指示每种类型是否实际存在。当最大条目数很大且工作条目类型本身也很大时，为渲染器某次执行中不需要的类型节省内存是值得的。

```
<<MultiWorkQueue Public Methods>>+=
MultiWorkQueue(int n, Allocator alloc, pstd::span<const bool> haveType) {
    int index = 0;
    ((*Get<Ts>() = WorkQueue<Ts>(haveType[index++] ? n : 1, alloc)), ...);
}
```

再次注意上面片段中省略号的用法，这是模板包展开的一个更高级的用例，遵循 #raw("((expr),\n...)") 的模式。与之前一样，这种展开会为每个 #raw("Ts") 重复一次省略号前面的元素 #raw("(expr)")，并进行相应的替换。与之前的情况不同，这里展开的是表达式而非类型。这些表达式的实际值会被忽略，因为它们将由逗号运算符连接，而逗号运算符会忽略前一个表达式的值。最后，被重复的实际表达式具有副作用：它用一个合适的实例初始化每个元组条目，并且还会递增一个计数器 #raw("index")，该计数器用于访问 #raw("haveType") span 中对应的元素。

#raw("Size()") 方法返回队列的大小，#raw("Push()") 则追加一个元素。这两个方法都要求调用者指定工作项的具体类型 #raw("T")，从而可以直接调用相应队列的对应方法。

```
<<MultiWorkQueue Public Methods>>+=
template <typename T>
int Size() const { return Get<T>()->Size(); }
template <typename T>
int Push(const T &value) { return Get<T>()->Push(value); }
```

最后，通过调用 #raw("Reset()") 将所有队列重置。同样地，模板参数包展开通过下面这段简洁的代码生成对所有单个队列的 #raw("Reset()") 方法的调用。

```
<<MultiWorkQueue Public Methods>>+=
void Reset() { (Get<Ts>()->Reset(), ...); }
```

== 15.3 路径追踪器的实现

有了这些工具类，我们就可以转向 #raw("WavefrontPathIntegrator") 类的实现。如前所述，其功能与 #raw("VolPathIntegrator") 相同，只是经过重构以采用 wavefront 架构运行。

#raw("WavefrontPathIntegrator") 类的声明位于文件 #raw("wavefront/integrator.h") 中，其部分实现位于 #raw("wavefront/integrator.cpp") 中，不过它的许多方法实现分布在 #raw("wavefront/") 目录下的多个独立源文件中。这与我们在 #raw("pbrt") 其他地方采用的组织方式不同（在那里，定义于名为 #raw("file.h") 的文件中的某个类的所有非内联方法定义都放在 #raw("file.cpp") 中），之所以这样分散放置，是为了减少编译 #raw("pbrt") 所需的时间，因为其中许多方法用到了可能导致编译时间过长的 C++ 特性。将它们分散到多个文件中，可以让多个 CPU 核心并行编译这些实现。

```
<<WavefrontPathIntegrator Definition>>=
class WavefrontPathIntegrator {
  public:
    <<WavefrontPathIntegrator Public Methods>>
    <<WavefrontPathIntegrator Member Variables>>
};
```

构造函数将提供的 #raw("BasicScene") 转换为表示待渲染场景的各个对象。这里我们将略过其大部分实现，因为其中大部分只是调用各对象的相应 #raw("Create()") 方法来分配并初始化对应的对象（参见 C.3 节）。所有分配都通过使用所提供内存资源的 #raw("Allocator") 来完成。在 GPU 上渲染时，这会导致使用托管内存。

```
<<WavefrontPathIntegrator Public Methods>>=
WavefrontPathIntegrator(pstd::pmr::memory_resource *memoryResource,
                        BasicScene &scene);
```

```
<<WavefrontPathIntegrator Member Variables>>=
pstd::pmr::memory_resource *memoryResource;
```

以下是在构造函数中初始化的一些关键场景对象。与基于 CPU 的 #raw("Integrator") 一样，无限远光源被单独存储，以便对逃逸出场景的光线能够高效地遍历它们。

```
<<WavefrontPathIntegrator Member Variables>>+=
Filter filter;
Film film;
Sampler sampler;
Camera camera;
pstd::vector<Light> *infiniteLights;
LightSampler lightSampler;
```

还有一些额外的成员变量用于存储现在应该已经熟悉的配置选项。

```
<<WavefrontPathIntegrator Member Variables>>+=
int maxDepth, samplesPerPixel;
bool regularize;
```

为了限制内存使用，该积分器对同时处理的像素采样数量设置了上限。总体而言，每个活跃的像素采样大约需要 1,000 字节的额外存储空间，用于其状态变量，并确保所有队列都有足够的空间来存放该光线待完成的工作。（实际所需的存储量取决于场景，例如，构造函数会小心地在场景中没有参与性介质时不为体积散射内核分配工作队列。）

因此，#raw("WavefrontPathIntegrator") 构造函数中的以下代码片段先设置活跃采样的最大数量，然后据此确定对应的像素扫描行数。该值进而决定了覆盖完整图像分辨率所需的渲染遍数（每遍渲染这么多扫描行）。最后，#raw("scanlinesPerPass") 被设置为一个新值，以使每遍渲染的扫描行数更加均衡。这有助于负载均衡，避免最后一遍只剩下少量扫描行。

```
<<Compute number of scanlines to render per pass>>=
Vector2i resolution = film.PixelBounds().Diagonal();
int maxSamples = 1024 * 1024;
scanlinesPerPass = std::max(1, maxSamples / resolution.x);
int nPasses = (resolution.y + scanlinesPerPass - 1) / scanlinesPerPass;
scanlinesPerPass = (resolution.y + nPasses - 1) / nPasses;
maxQueueSize = resolution.x * scanlinesPerPass;
```

所有为在内核之间缓冲工作而分配的队列，其容量也都被分配为可存储 #raw("maxQueueSize") 个单独的工作项。这样，所有队列都能为每个活跃像素采样存储一个工作项。这个数量是足够的，因为当前实现中的任何内核在处理每个条目时，向队列中压入的条目都不会超过一个。然而，这可能会浪费大量内存。例如，有一个工作队列用于命中场景中发射表面的光线。虽然所有光线都命中发射体的情况很罕见，但必须为所有光线预留存储空间以防万一。另一种方案是在必要时动态增大队列容量，但在 GPU 大规模并行的环境下，这难以高效实现。

```
<<WavefrontPathIntegrator Member Variables>>+=
int scanlinesPerPass, maxQueueSize;
```

#raw("WavefrontPathIntegrator") 并非只使用队列来为内核提供输入值和传递结果。队列模型虽然优雅，但如果某些值很早就被计算出来、却要到很久之后才被使用，它可能效率低下。例如，考虑提供给 #raw("Film") 实现（如 #raw("GBufferFilm")）的 #raw("VisibleSurface") 结构：它在相机之后的第一次求交时被初始化，但其值直到整条光线路径追踪完毕、最后调用 #raw("Film::AddSample()") 方法时才会再次被使用。此外，#raw("VisibleSurface") 是一个相对较大的结构。在纯粹的基于队列的模型中，将它从一个内核传递到下一个内核直到最后，会消耗大量的内存带宽。

因此，#raw("PixelSampleState") 结构被用来存储所有这类值。后续我们会向其中添加各种成员变量。

```
<<PixelSampleState Definition>>=
struct PixelSampleState {
    <<PixelSampleState Public Members>>
};
```

#raw("WavefrontPathIntegrator") 维护一个按 SOA 方式组织的 #raw("PixelSampleState") 数组，分配了 #raw("maxQueueSize") 个条目。每个采样在该数组中的索引会贯穿整个渲染计算过程，从而便于确定哪个条目对应于正在处理的像素采样。

```
<<WavefrontPathIntegrator Member Variables>>+=
SOA<PixelSampleState> pixelSampleState;
```

=== 15.3.1 工作启动

由于 #raw("WavefrontPathIntegrator") 可能运行在 CPU 或 GPU 上，它提供了使用相应处理器来启动工作的方法。每个方法都会根据渲染器的配置选择合适的处理器类型。

第一个方法 #raw("ParallelFor()") 在两种并行 #raw("for") 循环类型之间进行选择。

```
<<WavefrontPathIntegrator Public Methods>>+=
template <typename F>
void ParallelFor(const char *description, int nItems, F &&func) {
    if (Options->useGPU)
        GPUParallelFor(description, nItems, func);
    else
        pbrt::ParallelFor(0, nItems, func);
}
```

#raw("Do()") 方法在单个线程中执行所提供的函数。在 CPU 上，它与普通的函数调用没有区别；而在 GPU 上，它会使用 #raw("GPUParallelFor()") 以单项循环的方式执行所提供的函数。基于前面已经说明的原因，这并不是在 GPU 上完成有意义工作量的好方法，但这一能力对于重置计数器、清空队列等操作是必要的。

```
<<WavefrontPathIntegrator Public Methods>>+=
template <typename F>
void Do(const char *description, F &&func) {
    if (Options->useGPU)
        GPUParallelFor(description, 1,
                       [=] PBRT_GPU (int) mutable { func(); });
    else
        func();
}
```

=== 15.3.2 Render() 方法

渲染由对 #raw("Render()") 的调用启动。（回顾 15.1.3 节中的图 15.2，它总结了该方法启动的各个内核。）与之前的积分器类似，它以渐进方式对所有像素采集更多采样，直到达到所请求的采样数量。该方法会记录渲染耗时并返回经过的秒数；我们在此没有包含处理这一点的几行简单代码。

一个微妙之处在于，开头对 #raw("pixelBounds") 变量的初始化对渲染性能非常重要。在后面实现 #raw("Render()") 时会需要这个值——但由于 #raw("Film") 存储在托管内存中，在 GPU 内核已启动之后调用 #raw("PixelBounds()") 方法可能会带来将数据拷回 CPU 的开销。

```
<<WavefrontPathIntegrator Method Definitions>>=
Float WavefrontPathIntegrator::Render() {
    Bounds2i pixelBounds = film.PixelBounds();
    Vector2i resolution = pixelBounds.Diagonal();
    <<Loop over sample indices and evaluate pixel samples>>
}
```

默认情况下，每个像素采集的采样数量由 #raw("Sampler") 决定；其 #raw("SamplesPerPixel()") 方法返回的值出于与上文缓存 #raw("pixelBounds") 相同的原因被缓存在一个成员变量中。可以使用 #raw("–debugstart") 命令行选项将渲染限制为单个指定的采样索引；这种情况下设置 #raw("firstSampleIndex") 和 #raw("lastSampleIndex") 的代码未在此列出。

```
<<Loop over sample indices and evaluate pixel samples>>=
int firstSampleIndex = 0, lastSampleIndex = samplesPerPixel;
for (int sampleIndex = firstSampleIndex; sampleIndex < lastSampleIndex;
     ++sampleIndex) {
    <<Render image for sample sampleIndex>>
}
```

给定一个样本索引后，下一步是遍历一个或多个扫描线块，并在其中的每个像素上计算一个样本。这段代码也与#raw("VolPathIntegrator")中的对应代码类似：计算每个样本时，首先生成一条相机光线，然后让它经历多次求交，直到光线终止或达到最大深度。关键区别在于，这里会一次对多达约一百万个像素样本执行这些任务。

```
<<Render image for sample sampleIndex>>=
for (int y0 = pixelBounds.pMin.y; y0 < pixelBounds.pMax.y;
     y0 += scanlinesPerPass) {
    <<Generate camera rays for current scanline range>>
    <<Trace rays and estimate radiance up to maximum ray depth>>
UpdateFilm();
}
```

在生成光线之前，需要重置用于存储光线的工作队列。我们需要维护不止一个光线队列：一个用于存放当前正在追踪的光线集合，另一个用于存放已生成、将在下一个深度进行追踪的间接光线。稍后定义的#raw("CurrentRayQueue()")方法会返回指定深度对应的队列。

使用 GPU 渲染时，极其重要的一点是必须从 GPU 而不是 CPU 调用#raw("Reset()")方法，因此这里使用了#raw("Do()")。从 CPU 重置队列不仅可能效率低下，因为这样会让 CPU 写入托管内存，而且考虑到 GPU 的异步执行，这几乎肯定会产生错误：它可能会重置一个仍被 GPU 上正在执行的代码使用的队列。

```
<<Generate camera rays for current scanline range>>=
RayQueue *cameraRayQueue = CurrentRayQueue(0);
Do("Reset ray queue", PBRT_CPU_GPU_LAMBDA () {
                          cameraRayQueue->Reset();
                      });
GenerateCameraRays(y0, sampleIndex);
```

#raw("RayQueue")类为#raw("WorkQueue")添加了一些便捷方法，我们将在接下来的几页中讨论它们。（#raw("RayWorkItem")也会在几页之后、接近首次使用它的位置定义。）

```
<<RayQueue Definition>>=
class RayQueue : public WorkQueue<RayWorkItem> {
  public:
    <<RayQueue Public Methods>>
};
```

#raw("WavefrontPathIntegrator")维护一对光线队列，而不是为直至最大深度的每个光线深度各分配一个队列。它通过#emph[双缓冲]来管理这两个队列：其中一个存储当前的活动光线集合，只应从中读取；另一个存储已入队、将在下一个深度追踪的光线，只应向其中写入。每进入下一个光线深度，两个队列的角色就会互换。

```
<<WavefrontPathIntegrator Member Variables>>+=
RayQueue *rayQueues[2];
```

有两个便捷方法会根据给定深度返回指向#raw("RayQueue")的指针。双缓冲逻辑实际上被封装在它们的实现中。

```
<<WavefrontPathIntegrator Public Methods>>+=
RayQueue *CurrentRayQueue(int wavefrontDepth) {
    return rayQueues[wavefrontDepth & 1];
}
RayQueue *NextRayQueue(int wavefrontDepth) {
    return rayQueues[(wavefrontDepth + 1) & 1];
}
```

=== 15.3.3 生成相机光线

与生成相机光线相关的两个方法是在文件#raw("wavefront/camera.cpp")中实现的，而不是在#raw("wavefront/integrator.cpp")中，因为我们已经使用 C++ 模板生成了这些方法的多个特化实例，每个实例都根据所涉及的某些对象类型进行了特化。如前所述，这类技术可能导致编译时间过长，因此值得将相机方法的实现隔离在单独的源文件中。

这里有两个#raw("GenerateCameraRays()")方法。第一个由#raw("WavefrontPathIntegrator::Render()")调用，它确定所使用的#raw("Sampler")的具体类型，然后调用第二个#raw("GenerateCameraRays()")方法；后者以#raw("Sampler")的类型作为模板参数。我们还会在其他方法中再次看到这种思路：CPU 代码在运行时确定计算所涉及的对象类型，从而执行针对这些类型专门化的代码。在 GPU 上运行时，这对性能尤其有利。

第一个方法定义了一个 lambda 函数#raw("generateRays")，然后调用#raw("TaggedPointer")的动态分派机制，该机制最终会使用#raw("Sampler")的具体类型来调用这个 lambda 函数。（在这里，我们使用#raw("DispatchCPU()")变体，因为只能在线程 CPU 上执行的代码必须使用它。）

```
<<WavefrontPathIntegrator Camera Ray Methods>>=
void WavefrontPathIntegrator::GenerateCameraRays(int y0, int sampleIndex) {
    <<Define generateRays lambda function>>
sampler.DispatchCPU(generateRays);
}
```

在下面这个 lambda 函数的参数声明中使用#raw("auto")，会使它像模板函数一样以#raw("sampler")的类型作为参数。（C++20 为模板化 lambda 函数提供了一种不那么晦涩的语法，不过这个版本的#raw("pbrt")只使用 C++17。）因此，#raw("sampler")的类型将是第 8.3 节中#raw("Sampler")声明所提供的某一种采样器类型的具体实例。

这里有一个小问题：#raw("sampler")是以指向特定#raw("Sampler")类型的指针的引用形式传递的；对#raw("using")声明稍作处理即可得到实际的#raw("Sampler")类型。另一个小问题是，我们必须过滤掉#raw("MLTSampler")和#raw("DebugMLTSampler")，前者仅由#raw("MLTIntegrator")使用，后者则是用于调试的一个变体。这些类使用了#raw("push_back()")之类不受 GPU 代码支持的#raw("vector")方法，因此无论如何都必须向编译器明确说明我们已知的情况：这里不会使用这些采样器。

有了具体的采样器类型后，就可以调用第二个#raw("GenerateCameraRays()")方法，并为模板特化提供该采样器类型。

```
<<Define generateRays lambda function>>=
auto generateRays = [=](auto sampler) {
    using ConcreteSampler = std::remove_reference_t<decltype(*sampler)>;
    if constexpr (!std::is_same_v<ConcreteSampler, MLTSampler> &&
                  !std::is_same_v<ConcreteSampler, DebugMLTSampler>)
        GenerateCameraRays<ConcreteSampler>(y0, sampleIndex);
};
```

现在可以继续讨论第二个#raw("GenerateCameraRays()")方法，它调用#raw("WavefrontPathIntegrator::ParallelFor()")并行生成所有光线。

```
<<WavefrontPathIntegrator Camera Ray Methods>>+=
template <typename ConcreteSampler>
void WavefrontPathIntegrator::GenerateCameraRays(int y0, int sampleIndex) {
    RayQueue *rayQueue = CurrentRayQueue(0);
    ParallelFor("Generate camera rays", maxQueueSize,
        PBRT_CPU_GPU_LAMBDA (int pixelIndex) {
            <<Enqueue camera ray and set pixel state for sample>>
        });
}
```

每条相机光线所执行的操作序列与之前看到的大体相同：计算给定循环索引对应的像素坐标后，生成样本，对一组波长进行采样，然后由#raw("Camera")生成光线。

```
<<Enqueue camera ray and set pixel state for sample>>=
<<Compute pixel coordinates for pixelIndex>>
<<Test pixel coordinates against pixel bounds>>
<<Initialize Sampler for current pixel and sample>>
<<Sample wavelengths for ray path>>
<<Generate CameraSample and corresponding ray>>
<<Initialize remainder of PixelSampleState for ray>>
<<Enqueue camera ray for intersection tests>>
```

给定胶片的像素范围，#raw("pixelIndex")值会被映射为像素坐标，其起点分别是由像素范围和#raw("y0")值给出的$(x , y)$下界。随后，线程按扫描线顺序分配给各像素。由于#raw("PBRT_GPU_LAMBDA")宏在 lambda 捕获中包含了#raw("*this")，因此可以直接在 lambda 函数中访问各种#raw("WavefrontPathIntegrator")成员变量，例如这里使用的#raw("film")。

随后将像素坐标存入#raw("PixelSampleState")。请注意，如果我们只是设置#raw("SOA")结构体的单个成员变量，而不是给整个结构体赋值，那么必须对该成员变量进行索引，而不能对#raw("pixelSampleState")结构体本身进行索引；在这种情况下，我们自动生成的#raw("SOA")类无法提供与结构体数组布局相同的语法。

```
<<Compute pixel coordinates for pixelIndex>>=
Bounds2i pixelBounds = film.PixelBounds();
int xResolution = pixelBounds.pMax.x - pixelBounds.pMin.x;
Point2i pPixel(pixelBounds.pMin.x + pixelIndex % xResolution,
               y0 + pixelIndex / xResolution);
pixelSampleState.pPixel[pixelIndex] = pPixel;
```

样本对应的像素坐标是我们对#raw("PixelSampleState")结构体所做的第一项补充。

```
<<PixelSampleState Public Members>>=
Point2i pPixel;
```

如果图像被划分为多个扫描线区段，那么最后一个遍历阶段中的并行循环迭代次数可能会比剩余待采样的像素数多出几个。与其在调用#raw("WavefrontPathIntegrator::ParallelFor()")时费心处理该问题以指定要启动的线程数，我们只需在内核中检查这一条件。越界像素对应的索引会在初始化#raw("PixelSampleState::pPixel")后返回，并且不会将任何光线加入队列。

```
<<Test pixel coordinates against pixel bounds>>=
if (!InsideExclusive(pPixel, pixelBounds))
    return;
```

接下来需要生成用于构造相机光线的样本。在这里，我们可以看到根据#raw("ConcreteSampler")类型对该方法进行特化的价值。理解下面这段代码时，最好在脑中把其中的#raw("ConcreteSampler")替换成比如#raw("HaltonSampler")。这样一来，#raw("pixelSampler")就是一个在栈上分配的#raw("HaltonSampler")，而#raw("TaggedPointer::Cast()")调用会给出该类型的指针；对其解引用后，每个线程都可以根据#raw("WavefrontPathIntegrator")所存储的那个采样器范例初始化自己的采样器。所有线程访问的都是相同的内存位置，因此从内存中读取#raw("Sampler")不会消耗太多带宽。

这种方法的收益来自将采样器分配在栈上。在 GPU 上，它的成员变量可以直接存储在寄存器中，从而在执行其方法时获得高性能。另一个额外好处是，#raw("StartPixelSample()")调用不存在动态分派开销：由于采样器的类型已知，可以直接调用适当的方法。该调用通常会在调用处被内联展开。

```
<<Initialize Sampler for current pixel and sample>>=
ConcreteSampler pixelSampler = *sampler.Cast<ConcreteSampler>();
pixelSampler.StartPixelSample(pPixel, sampleIndex, 0);
```

波长的采样方式与大多数其他积分器中的做法完全相同。

```
<<Sample wavelengths for ray path>>=
Float lu = pixelSampler.Get1D();
SampledWavelengths lambda = film.SampleWavelengths(lu);
```

#raw("CameraSample") 可以按常规方式初始化，然后就可以调用 #raw("Camera::GenerateRay()") 了。在这种情况下，该方法的调用同样通过 #raw("pbrt") 常规的动态分发机制来解析，与其他所有积分器中一样。另一种实现方式是根据所使用的 #raw("Camera") 的类型进一步特化 #raw("GenerateCameraRays()") 方法；毕竟，它对所有像素采样都是相同的，因此让所有线程为动态分发执行相同的计算有些浪费。但我们发现在实践中这种替代方案带来的性能提升微乎其微，因此这里的实现仍然基于动态分发。

另一点需要注意的是，波前积分器路径在这里生成的是常规的 #raw("Ray")，而不是 #raw("RayDifferential")。用于滤波的近似微分将在稍后计算，这是一种权衡：以牺牲部分抗锯齿质量为代价，换取因每条光线携带的信息更少而降低内存带宽占用所带来的更高性能。本章末尾的一道习题会重新审视这一选择。

```
<<Generate CameraSample and corresponding ray>>=
CameraSample cameraSample = GetCameraSample(pixelSampler, pPixel, filter);
pstd::optional<CameraRay> cameraRay =
    camera.GenerateRay(cameraSample, lambda);
```

现在可以设置存储在 #raw("PixelSampleState") 中的一些额外值了。如果 #raw("Film") 不会用到重量级的 #raw("VisibleSurface") 成员，我们就避免初始化它；#raw("initializeVisibleSurface") 成员变量会在 #raw("WavefrontPathIntegrator") 构造函数中被设置，以记录是否需要它。在可能的情况下节省这部分内存带宽，值得做这个简单的检查。

```
<<Initialize remainder of PixelSampleState for ray>>=
pixelSampleState.L[pixelIndex] = SampledSpectrum(0.f);
pixelSampleState.lambda[pixelIndex] = lambda;
pixelSampleState.filterWeight[pixelIndex] = cameraSample.filterWeight;
if (initializeVisibleSurface)
    pixelSampleState.visibleSurface[pixelIndex] = VisibleSurface();
```

在这些成员变量中，接下来我们会最常看到 #raw("L")。它存储着光线路径的累积辐射亮度估计值。路径终止后，它的值会被提供给 #raw("Film")。

```
<<PixelSampleState Public Members>>+=
SampledSpectrum L;
SampledWavelengths lambda;
Float filterWeight;
VisibleSurface visibleSurface;
```

如果 #raw("Camera") 成功生成了一条光线，就会把它连同其波长和关联的像素索引一起推入 #raw("RayQueue")，这样后续的内核便能够通过索引访问 #raw("WavefrontPathIntegrator::pixelSampleState")，检索与这条光线相关联的值。

```
<<Enqueue camera ray for intersection tests>>=
if (cameraRay) {
    rayQueue->PushCameraRay(cameraRay->ray, lambda, pixelIndex);
    pixelSampleState.cameraRayWeight[pixelIndex] = cameraRay->weight;
} else
    pixelSampleState.cameraRayWeight[pixelIndex] = SampledSpectrum(0);
```

```
<<PixelSampleState Public Members>>+=
SampledSpectrum cameraRayWeight;
```

一些工作队列提供了专门用于向其推送工作的方法；#raw("RayQueue") 就是其中之一。它为相机光线提供了 #raw("PushCameraRay()") 方法，为采样间接光照的散射光线提供了 #raw("PushIndirectRay()") 方法。这样做不仅使向队列推送工作的代码更加简洁，还使得可以为即将介绍的 #raw("RayWorkItem") 成员变量在相机光线情形下设置默认值，而无需在这里指定默认值。（例如，#raw("RayWorkItem") 携带路径采样 PDF，对相机光线初始化为 1。）这里我们略过该方法的实现，因为它只是在设置成员变量，要么来自传入的值，要么来自默认值。

```
<<RayQueue Public Methods>>=
int PushCameraRay(const Ray &ray, const SampledWavelengths &lambda,
                  int pixelIndex);
```

我们在这里开始 #raw("RayWorkItem") 结构体的定义。

```
<<RayWorkItem Definition>>=
struct RayWorkItem {
    <<RayWorkItem Public Members>>
};
```

正如从传递给 #raw("PushCameraRay()") 的参数可以预期的，#raw("RayWorkItem") 存储了一条光线、它的波长，以及指向 #raw("WavefrontPathIntegrator") 的 #raw("pixelSampleState") 数组的索引，通过该索引可以找到与这条光线相关联的其他数据。

```
<<RayWorkItem Public Members>>=
Ray ray;
int depth;
SampledWavelengths lambda;
int pixelIndex;
```

读者可能已经注意到，#raw("lambda") 既被推入光线队列，又存储在 #raw("PixelSampleState") 中，这确实有些冗余，但两者都有充分的理由。它的值必须存储在 #raw("PixelSampleState") 结构中，因为更新胶片时需要用到它，而胶片更新并不是通过工作队列调度的，而是通过遍历 #raw("PixelSampleState") 值的循环来完成的；关于这一设计的进一步讨论见第 15.3.11 节。

然而，如果沿途的其他内核通过 #raw("PixelSampleState") 访问 #raw("lambda")，性能会很差，因为 #raw("pixelIndex") 的值与线程组中线程之间的初始相关性在渲染过程中很快就会被打乱。因此，对 #raw("PixelSampleState") 的读取会高度不连贯。由于几乎每个内核都会用到它，#raw("lambda") 也会在波前积分器的各个队列中一路传递。由于它位于工作队列中，读取和保存其值的加载与存储操作在线程组内是连贯的，从而获得良好的性能。

=== 15.3.4 按光线深度循环

在相机向光线队列中放入了初始的一批光线之后，我们现在可以转向这个循环了，它会针对每一批相继的光线求交测试和着色计算执行一次，直到达到最大光线路径长度。一个微妙之处在于，这个循环是对“波前深度”的循环，它不同于其他积分器中所跟踪的光线深度。在这里，波前深度反映的是该循环执行的次数，即追踪一批光线并处理其求交结果的次数。每条光线跟踪自己的深度，通常与波前深度相同，不过命中用于划分体积介质边界的不可见表面的光线，在这些求交处深度不会递增（与其他积分器一样）。

这个循环总是在 CPU 上运行；当使用 GPU 进行渲染时，它负责启动适当的内核来执行渲染计算。这种设计以及 CPU 与 GPU 的解耦带来的一个后果是，CPU 无法了解 GPU 上光线追踪计算的状态。例如，如果所有光线在第一次求交后就终止了，CPU 仍会继续提交内核启动以执行光线追踪管线，即使没有任何工作流经其中。所有内核都会立即退出，但启动所有这些内核并让它们判定没有工作可做仍会产生开销。对许多场景来说这不是问题，但在最大光线深度很高时可能会损害该积分器的性能。本章末尾的一道习题给出了一些替代设计方案。

```
<<Trace rays and estimate radiance up to maximum ray depth>>=
for (int wavefrontDepth = 0; true; ++wavefrontDepth) {
    <<Reset queues before tracing rays>>
    <<Follow active ray paths and accumulate radiance estimates>>
}
```

除了保存当前这批光线的 #raw("RayQueue") 之外，所有工作队列都必须在每次迭代开始时清空。下面的代码片段为下一批间接光线清空 #raw("RayQueue")，并为其余队列添加了一个片段。随着定义和使用其他队列的代码的加入，我们还会在这个片段中添加更多的 #raw("Reset()") 调用。

```
<<Reset queues before tracing rays>>=
RayQueue *nextQueue = NextRayQueue(wavefrontDepth);
Do("Reset queues before tracing rays",
   PBRT_CPU_GPU_LAMBDA () {
       nextQueue->Reset();
       <<Reset queues before tracing next batch of rays>>
   });
```

队列清空之后，渲染过程基本按照与 #raw("VolPathIntegrator") 相同的步骤进行。首先，#raw("Sampler") 为所有光线计算采样值并将其存入内存。

```
<<Follow active ray paths and accumulate radiance estimates>>=
GenerateRaySamples(wavefrontDepth, sampleIndex);
```

然后为每条光线找到与表面的最近求交结果（如果存在的话）。

```
<<Follow active ray paths and accumulate radiance estimates>>+=
<<Find closest intersections along active rays>>
```

在考虑表面散射或发射之前，先对介质（如果有的话）进行采样。如果介质使光线发生散射或被吸收，那么任何表面求交结果都会被忽略。

```
<<Follow active ray paths and accumulate radiance estimates>>+=
SampleMediumInteraction(wavefrontDepth);
```

只有在介质采样之后，才会处理离开场景的光线。这样，穿过参与介质但未与其发生交互、随后离开场景的光线，就可以与未穿过介质而直接离开场景的光线在同一时间处理。

```
<<Follow active ray paths and accumulate radiance estimates>>+=
HandleEscapedRays();
```

发射表面对样本辐射亮度值的贡献同样只在介质采样之后才加入，因为如果介质使光线发生了散射或吸收，就不应包含这一贡献。

```
<<Follow active ray paths and accumulate radiance estimates>>+=
HandleEmissiveIntersection();
```

只有在发射表面被计入之后，波前深度循环才可能终止，因为基于 MIS 的直接光照计算会考虑它们的贡献。

```
<<Follow active ray paths and accumulate radiance estimates>>+=
if (wavefrontDepth == maxDepth)
    break;
```

如果循环不终止，此时才会处理表面求交：#raw("Material") 求值其纹理并返回 #raw("BSDF")，对光源进行采样，并将间接光线入队。

```
<<Follow active ray paths and accumulate radiance estimates>>+=
EvaluateMaterialsAndBSDFs(wavefrontDepth);
```

接下来，追踪由材质求值内核加入队列的阴影光线；未被遮挡的光线所贡献的辐射亮度会累加到 #raw("PixelSampleState") 中。

```
<<Follow active ray paths and accumulate radiance estimates>>+=
TraceShadowRays(wavefrontDepth);
```

下面几节将更详细地介绍这些步骤。

=== 15.3.5 样本生成

每次循环迭代的第一步，是为采样光照可能需要的所有样本维度生成数值；如果沿光线发现散射事件，无论它发生在参与介质中还是表面上，都可能用到这些样本。在单独的内核中提前生成所有这些样本，可以根据采样器类型对该内核进行特化，从而获得与 #raw("GenerateCameraRays()") 中相同的性能优势。

#raw("GenerateRaySamples()") 方法定义在文件 #raw("wavefront/samples.cpp") 中。与相机光线类似，主渲染循环中会调用一个初始的 #raw("GenerateRaySamples()") 方法，由它确定实际的 #raw("Sampler") 类型并调用相应的特化实现。由于这个分派方法与 #raw("GenerateCameraRays()") 中的对应方法几乎相同，这里不再给出，而是直接介绍特化后的方法。

```
<<WavefrontPathIntegrator Sampler Methods>>=
template <typename ConcreteSampler>
void WavefrontPathIntegrator::GenerateRaySamples(int wavefrontDepth,
                                                 int sampleIndex) {
    <<Generate description string desc for ray sample generation>>
RayQueue *rayQueue = CurrentRayQueue(wavefrontDepth);
    ForAllQueued(desc.c_str(), rayQueue, maxQueueSize,
        PBRT_CPU_GPU_LAMBDA (const RayWorkItem w) {
           <<Generate samples for ray segment at current sample index>>
   });
}
```

在仅支持 CPU 的积分器中，样本维度是根据运行时调用 #raw("Get1D()") 和 #raw("Get2D()") 方法的顺序隐式分配的；而在这里，维度是显式分配的，从而确保样本的不同用途会获得各不相同的维度。这样做会使该内核与后续内核中的样本使用方式相互耦合，也意味着可能会生成实际上并未使用的样本（例如，光线与理想镜面表面相交时）。为了换取在专用内核中生成样本所带来的性能优势，这些代价是值得的。

```
<<Generate samples for ray segment at current sample index>>=
<<Find first sample dimension>>
<<Initialize Sampler for pixel, sample index, and dimension>>
<<Initialize RaySamples structure with sample values>>
<<Store RaySamples in pixel sample state>>
```

第一项任务是找出要为这条光线的样本分配的第一个维度。前 5 个样本维度用于生成相机光线，随后用 1 个维度对波长进行采样。每个光线深度至少需要 7 个样本：调用 #raw("BSDF::Sample_f()") 需要 3 个，采样光源需要 1 个，在光源上采样位置需要 2 个，间接光线的俄罗斯轮盘赌还需要 1 个。采样参与介质还要额外消耗两个维度。（#raw("haveMedia") 的 #raw("WavefrontPathIntegrator") 成员变量会根据场景在其构造函数中设置。）

```
<<Find first sample dimension>>=
int dimension = 6 + 7 * w.depth;
if (haveMedia)
    dimension += 2 * w.depth;
```

该内核使用了与相机光线相同的技巧来获得栈分配的 #raw("Sampler")。在这种情况下，要确定光线对应哪个像素，需要读取 #raw("PixelSampleState")。

```
<<Initialize Sampler for pixel, sample index, and dimension>>=
ConcreteSampler pixelSampler = *sampler.Cast<ConcreteSampler>();
Point2i pPixel = pixelSampleState.pPixel[w.pixelIndex];
pixelSampler.StartPixelSample(pPixel, sampleIndex, dimension);
```

#raw("RaySamples") 结构将一条光线所需的样本集中在一起。一系列 #raw("Get1D()") 和 #raw("Get2D()") 调用会初始化它的成员变量。初始化间接光线样本的代码与此类似，因此略去。我们特意调整了下面各个样本生成方法调用的顺序，使其与 #raw("VolPathIntegrator") 中的使用顺序一致，这样两个积分器在每个像素样本上执行各项采样任务时就会使用相同的样本值。

```
<<Initialize RaySamples structure with sample values>>=
RaySamples rs;
rs.direct.uc = pixelSampler.Get1D();
rs.direct.u = pixelSampler.Get2D();
<<Initialize remaining samples in rs>>
```

```
<<RaySamples Definition>>=
struct RaySamples {
    <<RaySamples Public Members>>
};
```

用于采样光源的三个样本维度可在 #raw("direct") 子结构中获得。

```
<<RaySamples Public Members>>=
struct {
    Point2f u;
    Float uc;
} direct;
```

同样，用于 BSDF 采样和俄罗斯轮盘赌的维度也可在 #raw("indirect") 中获得。

```
<<RaySamples Public Members>>+=
struct {
    Float uc, rr;
    Point2f u;
} indirect;
```

#raw("haveMedia") 表示是否已经存储介质样本，因此在未设置这些样本时可以节省带宽。

```
<<RaySamples Public Members>>+=
bool haveMedia;
struct {
    Float uDist, uMode;
} media;
```

样本值被存放在 #raw("PixelSampleState") 中，而不是通过工作队列传递。这确实意味着，在这里存储样本值以及在后续内核中读取它们时，内存访问并不连贯，因为在生成初始相机光线之后，一个线程组中的各个 #raw("pixelIndex") 值不一定是连续的。然而，由于这些样本并不会在很多内核中使用，如果通过工作队列传递，就需要多次从一个队列中读取它们，只是为了再写入另一个队列，这会浪费带宽。我们发现，目前的方法在实际应用中性能略好一些。

```
<<Store RaySamples in pixel sample state>>=
pixelSampleState.samples[w.pixelIndex] = rs;
```

```
<<PixelSampleState Public Members>>+=
RaySamples samples;
```

本节实现的方法有一个缺点：即使光线没有与任何物体相交，仍然会为它生成样本。更优化的实现可能会尝试将样本生成推迟到明确知道需要哪些具体样本之后，不过收益可能很有限：在 GPU 上，如果一个线程组中各条光线所需的样本有所不同，那么鉴于 GPU 的线程组执行模型，只要其他线程仍需要执行这项工作，跳过部分线程的工作就可能无法带来任何节省。此外，样本生成通常只占整个渲染时间的百分之几，因此至少对于 #raw("pbrt") 的需求而言，没有必要采用更复杂的方案。

=== 15.3.6 相交测试

光线相交的处理方式取决于波前积分器运行在 CPU 还是 GPU 上。在 CPU 上，光线队列通过 #raw("ParallelFor()") 调用来消费，并使用第 7 章中 #raw("pbrt") 的常规加速结构来求交。在 GPU 上，则使用平台特定的功能来完成这项工作。为了抽象这两种方法之间的差异（并让新增对其他 GPU 架构的支持更加容易），由 #raw("WavefrontPathIntegrator") 执行的光线求和工作交由 #raw("WavefrontAggregate") 类的一个实现来处理，该类定义的接口反映了积分器的需求。

```
<<WavefrontAggregate Definition>>=
class WavefrontAggregate {
public:
    <<WavefrontAggregate Interface>>
};
```

#raw("WavefrontPathIntegrator") 在其 #raw("aggregate") 成员变量中存储了一个 #raw("WavefrontAggregate")。CPU 实现 #raw("CPUAggregate") 位于源文件 #raw("[EntityList: wavefront/cmd: -:\naggregate.h]") 和 #raw("wavefront/aggregate.cpp") 中。面向 NVIDIA GPU 的实现 #raw("OptiXAggregate") 位于 #raw("gpu/aggregate.h") 和 #raw("gpu/aggregate.cpp") 中。

```
<<WavefrontPathIntegrator Member Variables>>+=
WavefrontAggregate *aggregate = nullptr;
```

所有 #raw("WavefrontAggregate") 都必须提供一个返回整个场景包围范围的方法。

```
<<WavefrontAggregate Interface>>=
virtual Bounds3f Bounds() const = 0;
```

#raw("IntersectClosest()") 追踪一组光线，并找出它们与表面的最近交点。除了提供待追踪光线的队列之外，还必须向它提供若干其他队列。根据光线与表面相交的具体情况，一条光线的后续工作可能会被加入多个队列。

```
<<WavefrontAggregate Interface>>+=
virtual void IntersectClosest(int maxRays, const RayQueue *rayQ,
    EscapedRayQueue *escapedRayQ, HitAreaLightQueue *hitAreaLightQ,
    MaterialEvalQueue *basicMtlQ, MaterialEvalQueue *universalMtlQ,
    MediumSampleQueue *mediumSampleQ, RayQueue *nextRayQ) const = 0;
```

#raw("WavefrontPathIntegrator") 对 #raw("IntersectClosest()") 的调用大多会传递其成员变量中对应的队列，不过仍需调用 #raw("GetCurrentQueue()") 和 #raw("NextRayQueue()") 来获取这些队列的适当实例。

```
<<Find closest intersections along active rays>>=
aggregate->IntersectClosest(maxQueueSize, CurrentRayQueue(wavefrontDepth),
    escapedRayQueue, hitAreaLightQueue, basicEvalMaterialQueue,
    universalEvalMaterialQueue, mediumSampleQueue,
    NextRayQueue(wavefrontDepth));
```

为了讨论 #raw("IntersectClosest()") 各个实现所承担的职责，我们将重点介绍它在 #raw("CPUAggregate") 中的实现。这里不再重复那组冗长难用的参数，而是直接给出该方法的实现；它首先对队列中的各项执行一个并行的 #raw("for") 循环。

```
<<CPUAggregate::IntersectClosest() method implementation>>=
ParallelFor(0, rayQueue->Size(), [=] (int index) {
    const RayWorkItem r = (*rayQueue)[index];
    <<Intersect r’s ray with the scene and enqueue resulting work>>
});
```

存储在 #raw("CPUAggregate") 中的一个常规聚合体负责处理光线相交测试，随后根据光线是否与表面相交分别进入不同的分支。

```
<<Intersect r’s ray with the scene and enqueue resulting work>>=
pstd::optional<ShapeIntersection> si = aggregate.Intersect(r.ray);
if (!si)
    EnqueueWorkAfterMiss(r, mediumSampleQueue, escapedRayQueue);
else
    EnqueueWorkAfterIntersection(r, r.ray.medium, si->tHit, si->intr,
        mediumSampleQueue, nextRayQueue, hitAreaLightQueue,
        basicEvalMaterialQueue, universalEvalMaterialQueue);
```

为未发生相交的光线加入后续工作的细节由 #raw("EnqueueWorkAfterMiss()") 函数处理，该函数定义在文件 #raw("wavefront/intersect.h") 中。这个头文件提供了许多供基于 CPU 和 GPU 的光线求交代码共同使用的函数。将它们集中在这里，可以让两者共用同一份实现，从而降低这些 #raw("WavefrontAggregate") 实现的复杂度。

与 #raw("wavefront/intersect.h") 中的许多其他函数不同，#raw("EnqueueWorkAfterMiss()") 非常简单，甚至几乎没有必要单独定义成一个函数：如果光线穿过参与介质，就将它加入介质采样队列；否则，如果场景中存在无限远光源，就将它加入队列，以计算这些光源对其辐射亮度的贡献。

```
<<Wavefront Ray Intersection Enqueuing Functions>>=
void EnqueueWorkAfterMiss(RayWorkItem r,
                          MediumSampleQueue *mediumSampleQueue,
                          EscapedRayQueue *escapedRayQueue) {
    if (r.ray.medium)
        mediumSampleQueue->Push(r, Infinity);
    else if (escapedRayQueue)
        escapedRayQueue->Push(r);
}
```

对于确实与表面相交的光线，还有更多工作要做。#raw("EnqueueWorkAfterIntersection()") 函数（未在书中列出）负责处理以下所有细节。

如果光线正在穿过参与性介质，它会被加入队列以进行介质采样。只有当光线在介质采样内核中未被吸收或散射时，才会将表面求交的处理工作加入队列。

如果一条带有求交结果的光线未被参与性介质散射或吸收，并且命中了发射表面，它会被加入一个队列，以便将该表面散射的辐射亮度累加到光线的辐射亮度估计中。命中表面的光线还会根据表面材质及其纹理的复杂程度被排序到 #raw("basicEvalMaterialQueue") 或 #raw("universalEvalMaterialQueue") 中，二者都是 #raw("MultiWorkQueue")。（15.3.9 节描述了材质队列的组织方式。）最后，命中无材质表面（表示介质过渡）的光线会被推入 #raw("nextRayQueue")，以便在下一次迭代中继续，在表面求交的另一侧继续行进，并相应地更新其 #raw("medium") 成员变量。

==== GPU 光线求交

遵循本书不收录平台相关代码的惯例，我们不会讨论 #raw("pbrt") 在其 GPU 光线追踪实现中使用 CUDA 和 OptiX API 的细节，但会概述当前用于 GPU 光线追踪的抽象。不过，具体细节可参见文件 #raw("gpu/optix.h") 和 #raw("gpu/optix.cu")。

当前的 GPU 光线求交 API 采用的模型与第 7 章中面向 CPU 的加速结构不同。那些加速结构提供的是完全过程式的模型：用户调用接收单条光线的函数，函数同步执行并返回结果。GPU 光线追踪则基于可编程管线，其中一部分功能由 GPU 厂商提供（以硬件或软件形式），另一部分由用户以在管线中特定位置执行的代码形式提供。

用户提供的代码是一系列 #emph[着色器]，每个着色器都是在特定情况下被调用的函数。实际上，这些着色器的许多实例会按照 GPU 的线程组执行模型并发运行。光线追踪从 #emph[光线生成着色器] 开始，它负责生成一条光线并将其提交给 GPU 光线追踪函数。在 #raw("pbrt") 的实现中，光线生成着色器从 #raw("RayQueue") 中取出光线。

目前 GPU 仅原生支持光线与三角形的求交。如果场景中没有其他类型的形状，求交测试完全由 GPU 的光线追踪实现处理。对于其他类型的形状，用户可以提供自定义的 #emph[求交着色器]。用户指定形状的轴对齐包围盒，并将一个求交着色器与之关联。当光线与该包围盒相交时，会调用求交着色器来判断是否存在交点。如果存在，则可以返回光线上的参数化 $t$ 值以及若干额外的用户自定义值，与该交点关联起来。

#raw("pbrt") 对所有二次曲面形状以及 #raw("BilinearPatch") 都使用了自定义求交着色器，它们都遵循相同的模式。例如，对于双线性面片，求交着色器会调用之前定义的 #raw("IntersectBilinearPatch()") 函数。回忆一下，在发生相交时，该函数返回的是一个 #raw("BilinearIntersection")，而不是完整的 #raw("SurfaceInteraction")。这一设计是有意为之，因为 #raw("BilinearIntersection") 要小得多——只有 3 个 #raw("Float")。返回交点的紧凑表示有利于性能，因为它减少了必须写入内存的信息量。

Alpha 测试给求交测试带来了额外的复杂性（参见 7.1.1 节关于 alpha 纹理的讨论）。#emph[任意命中着色器]（any hit shader）会应用于所有带 alpha 纹理的图元，例如带 alpha 遮罩的树叶。任意命中着色器会在与这类图元的所有交点上执行，此时还不知道该交点是否是最近的。我们的实现使用任意命中着色器来评估 alpha 纹理并执行随机测试，就像 CPU 使用的 #raw("GeometricPrimitive") 类中的 \<\<Possibly ignore intersection based on stochastic alpha test\>\> 片段那样。如果测试未通过，则指示 GPU 完全忽略该交点。

光线求交测试完成后，会调用两个着色器之一。对于没有交点的光线，会调用 #emph[未命中着色器]（miss shader）。否则，会调用 #emph[最近命中着色器]（closest hit shader）在交点处进行处理。此时需要一个完整的 #raw("SurfaceInteraction")。所有使用自定义求交着色器处理的形状都有一个方法，用于将其紧凑的交点表示转换为 #raw("SurfaceInteraction")；例如，双线性面片对应的是 #raw("BilinearPatch::InteractionFromIntersection()")。GPU 会报告三角形交点的重心坐标，这足以让 #raw("Triangle::InteractionFromIntersection()") 方法完成其工作。

在得到最终交点（或确定光线未与任何物体相交）之后，会使用 #raw("wavefront/intersection.h") 中的函数将额外的工作加入队列，这与 wavefront CPU 光线追踪聚合体的做法相同。

=== 15.3.7 参与性介质

出于篇幅考虑，我们不会逐一讲解介质采样方法 #raw("SampleMediumInteraction()") 所启动内核的代码。在算法上，它与 #raw("VolPathIntegrator") 中的对应代码一致，因此我们只概述其中涉及的队列和工作类型。

对于任何 #raw("Medium") 非 #raw("nullptr") 的光线，光线求交代码会在 #raw("mediumSampleQueue") 中加入一个 #raw("MediumSampleWorkItem")。第一个与介质相关的内核会处理该队列中的所有条目。它的任务是调用光线所在介质的 #raw("SampleT_maj()") 方法，在每个采样点处累加发射，然后对吸收、真实散射或零散射之一进行采样。吸收会导致路径终止；真实散射会将工作加入另一个队列 #raw("mediumScatterQueue")，其中存放 #raw("MediumScatterWorkItem")；而零散射则使介质采样继续进行。路径吞吐量 $hat(T)$ 和路径采样 PDF 会在此过程中被更新。最终，如果光线既未被散射也未被吸收，则会以与最近命中着色器中未穿过介质的光线相同的方式将工作加入队列。

随后启动第二个内核来处理 #raw("mediumScatterQueue") 中的所有介质散射事件。接下来是常规的采样流程：先采样一个光源，再采样光源上的一点，计算路径采样 PDF，并将一条阴影光线加入队列。然后对相函数进行采样以生成间接光线方向。该光线的工作随后通过调用 #raw("PushIndirectRay()") 被加入下一层 wavefront 深度的 #raw("RayQueue")。

=== 15.3.8 光线发现的发射

有两个内核负责处理可能因与发射体交互而向其辐射亮度估计中添加发射的光线。第一个处理已离开场景的光线，第二个处理与发射表面相交的光线。

只有当场景中存在一个或多个无限大面积光源时，才会分配 #raw("escapedRayQueue")；否则，对这类光线没有任何工作要做。

```
<<WavefrontPathIntegrator Member Variables>>+=
EscapedRayQueue *escapedRayQueue = nullptr;
```

注意，如果没有队列（即没有无限大面积光源），#raw("HandleEscapedRays()") 会立即返回，从而省去了不必要的内核启动开销。

```
<<WavefrontPathIntegrator Method Definitions>>+=
void WavefrontPathIntegrator::HandleEscapedRays() {
    if (!escapedRayQueue) return;
    ForAllQueued("Handle escaped rays", escapedRayQueue, maxQueueSize,
        PBRT_CPU_GPU_LAMBDA (const EscapedRayWorkItem w) {
            <<Compute weighted radiance for escaped ray>>
            <<Update pixel radiance if ray’s radiance is nonzero>>
        });
}
```

#raw("EscapedRayQueue")（此处未列出）是一个由 #raw("EscapedRayWorkItem") 组成的 #raw("WorkQueue")。它提供了一个 #raw("Push()") 方法，该方法接受一个 #raw("RayWorkItem")，并从中复制内核所需的值。

```
<<EscapedRayWorkItem Definition>>=
struct EscapedRayWorkItem {
    <<EscapedRayWorkItem Public Members>>
};
```

逃逸光线的工作项存储光线的起点、方向、深度以及波长。光线关联的像素索引使得可以将找到的任何发射贡献加到其辐射亮度估计中。

```
<<EscapedRayWorkItem Public Members>>=
Point3f rayo;
Vector3f rayd;
int depth;
SampledWavelengths lambda;
int pixelIndex;
```

该内核的实现与 #raw("VolPathIntegrator") 中的 \<\<Accumulate contributions from infinite light sources\>\> 片段类似，只是使用来自 #raw("EscapedRayWorkItem") 的光线信息。

```
<<Compute weighted radiance for escaped ray>>=
SampledSpectrum L(0.f);
for (const auto &light : *infiniteLights) {
    if (SampledSpectrum Le = light.Le(Ray(w.rayo, w.rayd), w.lambda); Le) {
        <<Compute path radiance contribution from infinite light>>
    }
}
```

最终结果随后被加到光线关联的 #raw("PixelSampleState::L") 值上，前提是 #raw("L") 非零。如果它为零，考虑到 GPU 的执行模型，跳过这一不必要的更新未必能减少执行的指令数，但可以节省内存带宽，而这对性能同样重要。

```
<<Update pixel radiance if ray’s radiance is nonzero>>=
if (L) {
    L += pixelSampleState.L[w.pixelIndex];
    pixelSampleState.L[w.pixelIndex] = L;
}
```

对于直接可见或通过镜面反射遇到的无穷远面积光源，MIS 仅使用单向路径 PDF 来执行，因为这是该路径可能被采样的唯一方式。

```
<<Compute path radiance contribution from infinite light>>=
if (w.depth == 0 || w.specularBounce) {
    L += w.beta * Le / w.r_u.Average();
} else {
    <<Compute MIS-weighted radiance contribution from infinite light>>
}
```

路径吞吐量 #raw("beta") 用于对光源的贡献进行加权。此外，还必须跟踪上一次弹射是否由镜面反射引起。注意，这个值只需要一个比特；使用完整的 32 位 #raw("int") 是浪费的。更优化的实现可以通过从 #raw("pixelIndex") 中借用一个比特来节省一些带宽，因为它并不需要全部 32 位。

```
<<EscapedRayWorkItem Public Members>>+=
SampledSpectrum beta;
int specularBounce;
```

如果光线在逃逸之前经历了其他类型的散射，则使用光源采样和单向采样的 PDF 来计算 MIS 权重，其方法与 #raw("VolPathIntegrator") 中 \<\<Add infinite light contribution using both PDFs with MIS\>\> 片段所实现的相同。

```
<<Compute MIS-weighted radiance contribution from infinite light>>=
LightSampleContext ctx = w.prevIntrCtx;
Float lightChoicePDF = lightSampler.PMF(ctx, light);
SampledSpectrum r_l = w.r_l * lightChoicePDF *
    light.PDF_Li(ctx, w.rayd, true);
L += w.beta * Le / (w.r_u + r_l).Average();
```

为了计算 MIS 权重，#raw("EscapedRayWorkItem") 不仅必须提供重新缩放后的路径概率，还必须提供关于上一个路径散射顶点的几何信息。

```
<<EscapedRayWorkItem Public Members>>+=
SampledSpectrum r_u, r_l;
LightSampleContext prevIntrCtx;
```

第二个内核处理与发射表面相交的光线。

```
<<WavefrontPathIntegrator Method Definitions>>+=
void WavefrontPathIntegrator::HandleEmissiveIntersection() {
    ForAllQueued("Handle emitters hit by indirect rays", hitAreaLightQueue,
                 maxQueueSize,
        PBRT_CPU_GPU_LAMBDA (const HitAreaLightWorkItem w) {
            <<Find emitted radiance from surface that ray hit>>
            <<Compute area light’s weighted radiance contribution to the path>>
            <<Update L in PixelSampleState for area light’s radiance>>
        });
}
```

#raw("HitAreaLightQueue") 存储 #raw("HitAreaLightWorkItem")。

```
<<HitAreaLightQueue Definition>>=
using HitAreaLightQueue = WorkQueue<HitAreaLightWorkItem>;
```

```
<<WavefrontPathIntegrator Member Variables>>+=
HitAreaLightQueue *hitAreaLightQueue = nullptr;
```

```
<<HitAreaLightWorkItem Definition>>=
struct HitAreaLightWorkItem {
    <<HitAreaLightWorkItem Public Members>>
};
```

内核的第一步是计算光线交点处的发射辐射亮度。如果没有发射，内核可以立即返回。注意，因此如果添加一个 #raw("Light") 方法来对这种情况做快速的保守测试，可能会带来好处。这样的方法可以避免为某些情况付出入队工作的代价，例如单面光源在其非发射一侧被相交的情况。在当前实现中，这种情况只能在这里检测到，既消耗队列工作的带宽，又因返回的线程造成执行发散。（这样的方法应当保持简单，把更复杂的任务——比如为使用图像贴图调制发射的表面执行纹理查找——推迟处理，以免损害性能。）

我们还注意到，如果 #raw("pbrt") 有多个可用于发射表面的 #raw("Light") 实现，那么对 #raw("Light::L()") 的调用将成为执行发散的潜在来源。目前只有 #raw("DiffuseAreaLight")，所以这不是问题；但如果实现更多，为每种类型的面光源设置单独的队列以避免这种发散可能是值得的。

```
<<Find emitted radiance from surface that ray hit>>=
SampledSpectrum Le = w.areaLight.L(w.p, w.n, w.uv, w.wo, w.lambda);
if (!Le)
    return;
```

下面的 #raw("HitAreaLightWorkItem") 成员变量提供了从交点沿光线反向计算发射辐射亮度所需的信息。

```
<<HitAreaLightWorkItem Public Members>>=
Light areaLight;
Point3f p;
Normal3f n;
Point2f uv;
Vector3f wo;
SampledWavelengths lambda;
```

最终路径贡献的计算方式与逃逸光线和无穷远面积光源的情形类似。

```
<<Compute area light’s weighted radiance contribution to the path>>=
SampledSpectrum L(0.f);
if (w.depth == 0 || w.specularBounce) {
    L = w.beta * Le / w.r_u.Average();
} else {
    <<Compute MIS-weighted radiance contribution from area light>>
}
```

同样，#raw("specularBounce") 成员也可以打包到其他位置，以节省存储并降低带宽需求。

```
<<HitAreaLightWorkItem Public Members>>+=
int depth;
SampledSpectrum beta, r_u, r_l;
LightSampleContext prevIntrCtx;
int specularBounce;
int pixelIndex;
```

我们不会在此列出 \<\<Compute MIS-weighted radiance contribution from area light\>\> 片段，它与 #raw("VolPathIntegrator") 中的对应情形以及前面的 \<\<Compute MIS-weighted radiance contribution from infinite light\>\> 片段非常相似。

最终的加权辐射亮度值随后被累加到光线的 #raw("PixelSampleState") 中。

```
<<Update L in PixelSampleState for area light’s radiance>>=
L += pixelSampleState.L[w.pixelIndex];
pixelSampleState.L[w.pixelIndex] = L;
```

这两个内核的队列都需要在每次光线深度迭代开始时重置，因此我们将在前面定义的队列重置片段中添加相应的 #raw("Reset()") 调用。

```
<<Reset queues before tracing next batch of rays>>=
if (escapedRayQueue) escapedRayQueue->Reset();
hitAreaLightQueue->Reset();
```

看过这两个内核之后，人们自然会问：为什么不在光线求交和介质采样内核中立即处理这些情况，而是先付出入队工作的带宽成本，再在这里消耗它？这又是一次带宽与执行收敛性之间的权衡。在单独的内核中只为需要的情况做这些工作，意味着这些内核在开始执行时是完全收敛的，所有线程都在做有用的工作。而在求交和介质散射内核中，我们通常预期只有一部分光线会离开场景或与发射表面相交。在这种情况下，就会出现控制发散，并且只要线程组中有一条光线与发射表面相交，组内所有未相交的光线都要付出性能代价。最优的权衡取决于这些情况下所需计算的复杂度，以及 GPU 所提供的带宽大小。

=== 15.3.9 表面散射

使用 #raw("WavefrontPathIntegrator") 时，渲染时间的大部分通常花在负责表面散射的内核上。这些内核因表面的材质而异，进而因每种材质为其返回的 #raw("BSDF") 所使用的 #raw("BxDF") 类型而异。从光线与形状的求交开始，表面散射内核要处理从法线和凹凸贴图到材质求值、光源和 BSDF 采样，以及为后续处理将阴影光线和间接光线入队等所有事情。

这一切始于 #raw("Render()") 方法调用 #raw("EvaluateMaterialsAndBSDFs()")，后者实现在 #raw("wavefront/surfscatter.cpp") 中。在这个方法的实现中，我们会遇到一种用于编排内核启动的新惯用法：调用 #raw("ForEachType()")。在这里的用法中，该函数遍历 #raw("Material") 可能的所有类型，并对每一种类型调用一个回调函数。因此，如果为 #raw("pbrt") 扩展了一个新材质，只需在 #raw("base/material.h") 中的声明里把它加入 #raw("Material") 传递给它所继承的 #raw("TaggedPointer") 的材质列表中，就会自动在这里为该材质生成一个特化的内核。

```
<<WavefrontPathIntegrator Surface Scattering Methods>>=
void WavefrontPathIntegrator::EvaluateMaterialsAndBSDFs(
        int wavefrontDepth) {
    ForEachType(EvaluateMaterialCallback{wavefrontDepth, this},
                Material::Types());
}
```

仅用 lambda 函数不足以传给 #raw("ForEachType()")，因为它不会把给定类型的值传给回调，而是调用回调的函数调用运算符，传入该类型以用于模板特化。因此，我们把材质求值方法调用所需的值包装在一个小结构体中。

```
<<EvaluateMaterialCallback Definition>>=
struct EvaluateMaterialCallback {
    int wavefrontDepth;
    WavefrontPathIntegrator *integrator;
    <<EvaluateMaterialCallback Public Methods>>
};
```

#raw("ForEachType()") 会为每种材质类型调用下面的方法。这里我们跳过 #raw("MixMaterial")，因为它的所有实例在被入队到表面着色内核之前都会被解析为其他材质类型之一。（关于 #raw("MixMaterial") 用法中这一细节的讨论，参见 10.5.1 节。）

```
<<EvaluateMaterialCallback Public Methods>>=
template <typename ConcreteMaterial>
void operator()() {
    if constexpr (!std::is_same_v<ConcreteMaterial, MixMaterial>)
        integrator->EvaluateMaterialAndBSDF<ConcreteMaterial>(wavefrontDepth);
}
```

#raw("EvaluateMaterialAndBSDF()") 方法还不能直接启动内核——在此之前需要先处理两个问题。首先，对于场景中不存在的材质类型，该实现会跳过相应的专用 #raw("EvaluateMaterialAndBSDF()") 方法的启动。这类工作队列中没有任何条目，因此没必要为它们启动内核。这通过两个数组 #raw("haveBasicEvalMaterial") 和 #raw("haveUniversalEvalMaterial") 来实现，它们在 #raw("WavefrontPathIntegrator") 构造函数中初始化。（这两个数组还会根据材质纹理的复杂程度进一步区分材质，下一段代码之后将立即讨论这一点。）两个数组都使用 #raw("TaggedPointer") 的 #raw("TypeIndex()") 方法建立索引，该方法会为每个可表示的类型返回一个整数索引。

```
<<WavefrontPathIntegrator Surface Scattering Methods>>+=
template <typename ConcreteMaterial>
void WavefrontPathIntegrator::EvaluateMaterialAndBSDF(int wavefrontDepth) {
    int index = Material::TypeIndex<ConcreteMaterial>();
    if (haveBasicEvalMaterial[index])
        EvaluateMaterialAndBSDF<ConcreteMaterial, BasicTextureEvaluator>(
                                  basicEvalMaterialQueue, wavefrontDepth);
    if (haveUniversalEvalMaterial[index])
        EvaluateMaterialAndBSDF<ConcreteMaterial, UniversalTextureEvaluator>(
                                  universalEvalMaterialQueue, wavefrontDepth);
}
```

#raw("WavefrontPathIntegrator") 为材质维护两个工作队列，并根据材质纹理的复杂程度对它们进行划分。每个队列都是一个 #raw("MultiWorkQueue")，其中每种材质类型对应一个条目。

```
<<WavefrontPathIntegrator Member Variables>>+=
MaterialEvalQueue *basicEvalMaterialQueue = nullptr;
MaterialEvalQueue *universalEvalMaterialQueue = nullptr;
```

这样就又多了两个队列，需要在每个波前深度的光线追踪开始时与原有队列一起重置。

```
<<Reset queues before tracing next batch of rays>>+=
basicEvalMaterialQueue->Reset();
universalEvalMaterialQueue->Reset();
```

在继续介绍 #raw("EvaluateMaterialAndBSDF()") 的模板特化之前，我们先绕开一下，更详细地讨论波前积分器中的纹理求值。回想一下，在 10.5 节引入 #raw("Material") 接口时，其中包含了 #raw("TextureEvaluator") 的概念。诸如 #raw("GetBxDF()") 和 #raw("GetBSSRDF()") 这样的方法都以该类型作为模板参数，接收它的一个实例作为参数，并用它来对纹理求值，而不是直接调用纹理的 #raw("Evaluate()") 方法。

对于 CPU 渲染而言，这样做没有意义：在 CPU 上始终使用 #raw("UniversalTextureEvaluator")。它会立即将纹理求值请求转发给纹理。不过，#raw("pbrt") 的完整纹理集合涵盖的范围很广，复杂程度差异很大：从返回固定值的简单常量纹理，到计算噪声函数的复杂纹理，再到像 #raw("SpectrumMixTexture") 这样自身会递归地对其他纹理求值的纹理。

更复杂的纹理不仅会在 GPU 上占用更多寄存器，而且混合纹理中潜在的无界递归还要求编译器预留资源，以应对这种情况。反过来，编译器为复杂纹理所做的选择可能会损害简单纹理的求值性能。由于简单纹理很常见，因此值得根据材质纹理的复杂程度将材质分开，并为只使用简单纹理的材质设置独立的内核。#footnote[我们发现，对纹理求值工作进行这种划分，在当前 GPU 上最多可使渲染性能提升 20%。] 这样做还能通过减少控制流发散带来进一步的好处。下面的 #raw("BasicTextureEvaluator") 类有助于完成这项工作。

```
<<BasicTextureEvaluator Definition>>=
class BasicTextureEvaluator {
  public:
    <<BasicTextureEvaluator Public Methods>>
};
```

我们将常量纹理和普通图像贴图纹理归为“基本”纹理。因此，#raw("BasicTextureEvaluator") 的 #raw("CanEvaluate()") 方法会遍历所有给定的纹理，并检查每一个是否属于这两种类型。当需要在 #raw("EnqueueWorkAfterIntersection()") 函数中将材质求值工作加入队列时，会以 #raw("BasicTextureEvaluator") 为参数调用该材质的 #raw("Material::CanEvaluateTextures()") 方法，以确定这项工作是否适合放入基本材质求值队列。如果不适合，就将其放入相应的 #raw("universalEvalMaterialQueue")。

```
<<BasicTextureEvaluator Public Methods>>=
bool CanEvaluate(std::initializer_list<FloatTexture> ftex,
                 std::initializer_list<SpectrumTexture> stex) const {
    <<Return false if any FloatTextures cannot be evaluated>>
    <<Return false if any SpectrumTextures cannot be evaluated>>
    return true;
}
```

可以使用 #raw("TaggedPointer::Is()") 方法轻松检查纹理类型。（在使用 GPU 渲染时，场景初始化代码会创建 #raw("GPUFloatImageTexture") 的实例来代替 #raw("FloatImageTexture")。该类利用平台特定的功能执行经过滤波的纹理查找，比执行 #raw("Image") 方法更高效。#raw("GPUSpectrumImageTexture") 的处理方式与此类似。）

```
<<Return false if any FloatTextures cannot be evaluated>>=
for (FloatTexture f : ftex)
    if (f && !f.Is<FloatConstantTexture>() && !f.Is<FloatImageTexture>() &&
        !f.Is<GPUFloatImageTexture>())
        return false;
```

#raw("SpectrumTexture") 对应的代码片段与之等价，因此这里不再列出。

#raw("TextureEvaluator") 求值方法的实现是这种方法获得效率提升的关键。如果先根据纹理对材质排序，随后却仍使用 #raw("pbrt") 常规的动态分派机制进行纹理求值，那么这样做毫无益处：在这种情况下，编译器无法确定传给它的纹理必定是 #raw("CanEvaluate()") 所接受的简单类型之一。

因此，该求值方法会依次尝试将纹理转换为每一种受支持的类型，直到找到正确的类型。随后，它直接调用相应的求值方法。这样一来，编译器很容易判断出可能被调用的纹理求值方法只有 #raw("FloatConstantTexture")、#raw("FloatImageTexture") 和 #raw("GPUFloatImageTexture") 的方法，而无须为更复杂纹理类型的求值考虑资源分配。

```
<<BasicTextureEvaluator Public Methods>>+=
Float operator()(FloatTexture tex, TextureEvalContext ctx) {
    if (tex.Is<FloatConstantTexture>())
        return tex.Cast<FloatConstantTexture>()->Evaluate(ctx);
    else if (tex.Is<FloatImageTexture>())
        return tex.Cast<FloatImageTexture>()->Evaluate(ctx);
    else if (tex.Is<GPUFloatImageTexture>())
        return tex.Cast<GPUFloatImageTexture>()->Evaluate(ctx);
    else
        return 0.f;
}
```

光谱纹理的求值方法与之类似，因此这里不再列出。

理解了采用 #raw("BasicTextureEvaluator") 的动机之后，就能更好地理解为什么 10.4.1 节中的 #raw("ImageTextureBase") 会提供 #raw("scale") 和 #raw("invert") 参数，尽管使用缩放纹理和混合纹理也能得到相同的结果。既然可由 #raw("BasicTextureEvaluator") 求值的纹理直接具备这种能力，就可以更少地调用 #raw("UniversalTextureEvaluator")。实际上，#raw("pbrt") 包含一个纹理重写阶段，例如，它会将一个对图像纹理应用常量缩放系数的缩放纹理，直接转换为配置了相同缩放操作的图像纹理。（详情可参见 #raw("SpectrumScaledTexture::Create()") 方法的实现。）

下面给出的 #raw("MaterialEvalQueue") 类型定义 admittedly 很复杂，但它是 #raw("pbrt") 具备可扩展性的另一个关键。对于材质和 BSDF 求值，我们希望有一个 #raw("MultiWorkQueue")：#raw("pbrt") 支持的每一种 #raw("Material") 都对应一个独立队列，而工作项的类型则是模板类 #raw("MaterialEvalWorkItem")，并针对每种材质类型进行特化。虽然我们可以在模板参数中枚举当前支持的所有材质，但这样一来，向系统中添加一种新材质时，还必须修改波前积分器实现中一个晦涩难懂的部分，才能让它在那里也可用。

因此，我们费了一番周折来自动定义 #raw("MultiWorkQueue") 的类型。首先，#raw("Material") 所继承的 #raw("TaggedPointer") 类型包含一个类型声明 #raw("Types")，其中保存了该指针可表示的所有类型组成的 #raw("TypePack")。然后，我们使用 B.4.3 节中的 #raw("MapType") 功能，将每种材质类型包装在随后要介绍的 #raw("MaterialEvalWorkItem") 模板类中。这样就得到了最终的类型 #raw("TypePack")，可将其提供给 #raw("MultiWorkQueue")。

```
<<MaterialEvalQueue Definition>>=
using MaterialEvalQueue =
    MultiWorkQueue<typename MapType<MaterialEvalWorkItem,
                                    typename Material::Types>::type>;
```

```
<<MaterialEvalWorkItem Definition>>=
template <typename ConcreteMaterial>
struct MaterialEvalWorkItem {
    <<MaterialEvalWorkItem Public Methods>>
    <<MaterialEvalWorkItem Public Members>>
};
```

在 #raw("MaterialEvalWorkItem") 中保存指向材质的指针至关重要。注意，由于 #raw("MaterialEvalWorkItem") 是一个以 #raw("ConcreteMaterial") 类型为模板参数的模板类，因此该指针可以指向某个具体的材质类型，例如 #raw("DiffuseMaterial")。（本节余下部分将在代码中使用到 #raw("MaterialEvalWorkItem") 的其他成员变量时再逐一介绍它们。）

```
<<MaterialEvalWorkItem Public Members>>=
const ConcreteMaterial *material;
```

有了这些背景，我们就可以继续介绍 #raw("EvaluateMaterialAndBSDF()") 方法的实现。它同时以正在求值的具体材质类型和 #raw("TextureEvaluator") 作为模板参数，因此我们不仅能根据材质生成特化，还能根据两种 #raw("TextureEvaluator") 生成特化。

```
<<WavefrontPathIntegrator Surface Scattering Methods>>+=
template <typename ConcreteMaterial, typename TextureEvaluator>
void WavefrontPathIntegrator::EvaluateMaterialAndBSDF(
        MaterialEvalQueue *evalQueue, int wavefrontDepth) {
    <<Get BSDF for items in evalQueue and sample illumination>>
}
```

完成一些初始化工作，包括获取一个指向用于对 #raw("ConcreteMaterial") 进行材质求值的 #raw("WorkQueue") 的指针之后，队列中的工作项会被并行处理。

```
<<Get BSDF for items in evalQueue and sample illumination>>=
<<Construct desc for material/texture evaluation kernel>>
RayQueue *nextRayQueue = NextRayQueue(wavefrontDepth);
auto queue = evalQueue->Get<MaterialEvalWorkItem<ConcreteMaterial>>();
ForAllQueued(desc.c_str(), queue, maxQueueSize,
    PBRT_CPU_GPU_LAMBDA (const MaterialEvalWorkItem<ConcreteMaterial> w) {
        <<Evaluate material and BSDF for ray intersection>>
    });
```

材质求值与采样内核的结构，与 #raw("VolPathIntegrator::Li()") 中侧重表面散射的部分相对应。

```
<<Evaluate material and BSDF for ray intersection>>=
TextureEvaluator texEval;
<<Compute differentials for position and
left-parenthesis u comma v right-parenthesis














 at intersection point>>
<<Compute shading normal if bump or normal mapping is being used>>
<<Get BSDF at intersection point>>
<<Regularize BSDF, if appropriate>>
<<Initialize VisibleSurface at first intersection if necessary>>
<<Sample BSDF and enqueue indirect ray at intersection point>>
<<Sample light and enqueue shadow ray at intersection point>>
```

与 #raw("VolPathIntegrator") 的一个不同之处在于，波前积分器不会随其追踪的光线携带光线微分。因此，为了计算纹理过滤的滤波宽度，这里使用 #raw("Camera") 的 #raw("Approximate_dp_dxy()") 方法来计算交点处的近似微分。虽然在经过曲面的镜面反射或透射后，所得的滤波宽度估计会不够准确，但它们在实践中通常效果良好。请注意，通过在该片段末尾声明用于存储表面偏导数的局部变量 #raw("dpdu") 和 #raw("dpdv")，我们便能够复用前面的片段 \<\<估计 $(u , v)$ 的屏幕空间变化\>\>，来计算 $(u , v)$ 纹理导数。

```
<<Compute differentials for position and left-parenthesis u comma v right-parenthesis at intersection point>>=
Vector3f dpdx, dpdy;
Float dudx = 0, dudy = 0, dvdx = 0, dvdy = 0;
camera.Approximate_dp_dxy(Point3f(w.pi), w.n, w.time, samplesPerPixel,
                          &dpdx, &dpdy);
Vector3f dpdu = w.dpdu, dpdv = w.dpdv;
<<Estimate screen-space change in
left-parenthesis u comma v right-parenthesis














>>
```

#raw("MaterialEvalWorkItem") 还携带关于光线与形状交点处局部几何的各种信息；当材质评估工作入队时，这些信息会从 #raw("SurfaceInteraction") 复制过来。

```
<<MaterialEvalWorkItem Public Members>>+=
Point3fi pi;
Normal3f n;
Vector3f dpdu, dpdv;
Float time;
int depth;
```

在开展任何进一步工作之前，如有必要，先确定法线映射或凹凸映射对局部着色几何的影响。

```
<<Compute shading normal if bump or normal mapping is being used>>=
Normal3f ns = w.ns;
Vector3f dpdus = w.dpdus;
FloatTexture displacement = w.material->GetDisplacement();
const Image *normalMap = w.material->GetNormalMap();
if (normalMap) {
    <<Call NormalMap() to find shading geometry>>
} else if (displacement) {
    <<Call BumpMap() to find shading geometry>>
}
```

#raw("MaterialEvalWorkItem") 携带来自相交形状的初始着色几何信息，作为调用 #raw("NormalMap()") 或 #raw("BumpMap()") 的起点；如果交点处没有法线映射或凹凸映射，也可直接使用这些信息。

```
<<MaterialEvalWorkItem Public Members>>+=
Normal3f ns;
Vector3f dpdus, dpdvs;
Normal3f dndus, dndvs;
Point2f uv;
```

与前面一样，所有与法线映射相关的工作都在 #raw("NormalMap()") 函数中执行，而凹凸映射由 #raw("BumpMap()") 处理。请注意，由于 #raw("ConcreteMaterial") 是已知的具体材质类型，这里在调用材质的 #raw("GetDisplacement()") 和 #raw("GetNormalMap()") 方法时能够避免动态派发。如果存在位移纹理或法线贴图，用于调用 #raw("BumpMap()") 的 #raw("NormalBumpEvalContext") 来自一个此处未列出的 #raw("MaterialEvalWorkItem") 工具函数；它只是使用其成员变量中的适当值来初始化一个 #raw("NormalBumpEvalContext")。

在 GPU 上，这里可能存在几种执行分歧。首先，如果线程组中的一些线程有法线贴图或位移纹理，而另一些没有，那么所有线程都要承担执行 #raw("NormalMap()") 和 #raw("BumpMap()") 函数的成本。其次，一些线程可能有位移纹理，而另一些线程可能有法线贴图，这会导致执行分歧。最后，用于定义位移的 #raw("FloatTexture") 类型可能因线程而异。这些因素都可以用于更细粒度地排序工作，不过我们发现这种分歧在实践中并不会造成太大问题。

```
<<Call NormalMap() to find shading geometry>>=
NormalBumpEvalContext bctx = w.GetNormalBumpEvalContext(dudx, dudy,
                                                        dvdx, dvdy);
Vector3f dpdvs;
NormalMap(*normalMap, bctx, &dpdus, &dpdvs);
ns = Normal3f(Normalize(Cross(dpdus, dpdvs)));
ns = FaceForward(ns, w.n);
```

调用 #raw("BumpMap()") 进行凹凸映射的片段与用于法线映射的片段类似，因此此处不再列出。

此处初始化 #raw("BSDF") 的方式与 #raw("VolPathIntegrator") 中不同。由于 #raw("EvaluateMaterialAndBSDF()") 方法是针对材质类型特化的，并且 #raw("pbrt") 中的 #raw("Material") 必须为其关联的 #raw("BxDF") 提供类型定义，因此这里可以对 #raw("BxDF") 进行栈分配，而不必使用 #raw("ScratchBuffer") 类的实例来为它分配空间。随后便可以直接调用材质的 #raw("GetBxDF()") 方法，而不必通过调用 #raw("Material::GetBSDF()") 进行动态派发。

避免为 #raw("BxDF") 使用 #raw("ScratchBuffer") 所带来的收益非常显著：正如在摄像机光线生成和采样生成内核中对具体的 #raw("Sampler") 类型进行栈分配，使 #raw("Sampler") 的成员变量能够存储在 GPU 寄存器中一样，这种方法也能对 #raw("BxDF") 做到这一点；与将它们存储在设备内存中相比，这带来了显著的性能提升。

此处也未列出的 #raw("MaterialEvalWorkItem") 的 #raw("GetMaterialEvalContext()") 方法，会根据相应的成员变量初始化一个 #raw("MaterialEvalContext")。

```
<<Get BSDF at intersection point>>=
SampledWavelengths lambda = w.lambda;
MaterialEvalContext ctx = w.GetMaterialEvalContext(dudx, dudy, dvdx, dvdy,
                                                   ns, dpdus);
using ConcreteBxDF = typename ConcreteMaterial::BxDF;
ConcreteBxDF bxdf = w.material->GetBxDF(texEval, ctx, lambda);
BSDF bsdf(ctx.ns, ctx.dpdus, &bxdf);
<<Handle terminated secondary wavelengths after BSDF creation>>
```

```
<<MaterialEvalWorkItem Public Members>>+=
SampledWavelengths lambda;
```

上面对 #raw("GetBxDF()") 的调用可能会导致次级波长被终止，例如在发生色散时。因此，栈分配的 #raw("lambda") 值不仅必须在此内核中使用，还必须传递给后续的渲染内核，而不能使用来自 #raw("MaterialEvalWorkItem") 的初始 #raw("SampledWavelengths") 值。如果 #raw("lambda") 中的次级波长已被终止，就必须更新 #raw("PixelSampleState") 中该路径的 #raw("SampledWavelengths") 副本。请注意，在这种情况下，这里的实现最终可能会在后续交点处多次重复写入 #raw("lambda")。

```
<<Handle terminated secondary wavelengths after BSDF creation>>=
if (lambda.SecondaryTerminated())
    pixelSampleState.lambda[w.pixelIndex] = lambda;
```

```
<<MaterialEvalWorkItem Public Members>>+=
int pixelIndex;
```

BSDF 正则化仍按前述方式进行，仅在启用该选项且光线经历过非镜面散射事件时才会执行。

```
<<Regularize BSDF, if appropriate>>=
if (regularize && w.anyNonSpecularBounces)
    bsdf.Regularize();
```

#raw("anyNonSpecularBounces") 成员变量是另一个占用 32 位的单比特量。更节省带宽的实现会把这个值打包到 #raw("MaterialEvalWorkItem") 中其他位置的空闲位里。

```
<<MaterialEvalWorkItem Public Members>>+=
int anyNonSpecularBounces;
```

我们将省略在首次交点处初始化 #raw("VisibleSurface") 的片段，因为它并不特别有趣，也与基于 CPU 的渲染路径中的对应代码没有太大区别。

采样 BSDF 的片段中有两点新内容。首先，所使用的采样值来自 #raw("RaySamples") 对象，而不是来自对 #raw("Sampler") 方法的调用。其次，由于这里在编译时已知 #raw("ConcreteBxDF") 类型，因此可以调用接受 #raw("BxDF") 类型的模板化 #raw("BSDF::Sample_f()") 变体，从而避免动态派发，直接调用相应的 #raw("BxDF") 方法实现。

```
<<Sample BSDF and enqueue indirect ray at intersection point>>=
Vector3f wo = w.wo;
RaySamples raySamples = pixelSampleState.samples[w.pixelIndex];
pstd::optional<BSDFSample> bsdfSample =
    bsdf.Sample_f<ConcreteBxDF>(wo, raySamples.indirect.uc,
                                raySamples.indirect.u);
if (bsdfSample) {
    <<Compute updated path throughput and PDFs and enqueue indirect ray>>
}
```

```
<<MaterialEvalWorkItem Public Members>>+=
Vector3f wo;
```

路径吞吐量和重缩放后的路径概率以与 #raw("VolPathIntegrator") 的 \<\<在表面散射后更新体积积分器路径状态\>\> 片段相同的方式更新。

```
<<Compute updated path throughput and PDFs and enqueue indirect ray>>=
Vector3f wi = bsdfSample->wi;
SampledSpectrum beta = w.beta * bsdfSample->f * AbsDot(wi, ns)/bsdfSample->pdf;
SampledSpectrum r_u = w.r_u, r_l;
<<Update r_u based on BSDF sample PDF>>
<<Update etaScale accounting for BSDF scattering>>
<<Apply Russian roulette to indirect ray based on weighted path throughput>>
if (beta) {
    <<Initialize spawned ray and enqueue for next ray depth>>
}
```

只需要将单向重缩放路径概率传入此内核，因为光路概率会在其执行期间初始化。

```
<<MaterialEvalWorkItem Public Members>>+=
SampledSpectrum beta, r_u;
```

更新单向重缩放路径概率的逻辑也遵循 #raw("VolPathIntegrator")，包括如何处理来自 #raw("LayeredBxDF") 的按比例 BSDF 采样。不过，鉴于 #raw("BxDF") 在编译时已知，对 #raw("BSDF::PDF()") 方法的调用提供了另一个避免动态派发的机会。

```
<<Update r_u based on BSDF sample PDF>>=
if (bsdfSample->pdfIsProportional)
    r_l = r_u / bsdf.PDF<ConcreteBxDF>(wo, bsdfSample->wi);
else
    r_l = r_u / bsdfSample->pdf;
```

用于俄罗斯轮盘赌的 #raw("etaScale") 因子也以与之前相同的方式更新。

```
<<Update etaScale accounting for BSDF scattering>>=
Float etaScale = w.etaScale;
if (bsdfSample->IsTransmission())
    etaScale *= Sqr(bsdfSample->eta);
```

```
<<MaterialEvalWorkItem Public Members>>+=
Float etaScale;
```

我们将省略 \<\<根据加权路径吞吐量对间接光线应用俄罗斯轮盘赌\>\> 片段；它与 #raw("VolPathIntegrator") 的 \<\<可能使用俄罗斯轮盘赌终止体积路径\>\> 几乎完全相同，区别仅在于本例中俄罗斯轮盘赌测试的采样值来自 #raw("RaySamples.indirect.rr")。

对于间接光线，会初始化一条光线并将其压入 #raw("RayQueue")，用于光线树的下一层。（我们省略 #raw("RayQueue::PushIndirectRay()") 方法的实现；该方法会将提供的值存储在相应的成员变量中。）

```
<<Initialize spawned ray and enqueue for next ray depth>>=
Ray ray = SpawnRay(w.pi, w.n, w.time, wi);
<<Initialize ray medium if media are present>>
bool anyNonSpecularBounces = !bsdfSample->IsSpecular() ||
                             w.anyNonSpecularBounces;
LightSampleContext ctx(w.pi, w.n, ns);
nextRayQueue->PushIndirectRay(
    ray, w.depth + 1, ctx, beta, r_u, r_l, lambda,
    etaScale, bsdfSample->IsSpecular(), anyNonSpecularBounces, w.pixelIndex);
```

必须根据光线从表面的哪一侧出发，手动设置 #raw("Ray") 的 #raw("medium") 成员。

```
<<Initialize ray medium if media are present>>=
if (haveMedia)
    ray.medium = Dot(ray.d, w.n) > 0 ? w.mediumInterface.outside
                                     : w.mediumInterface.inside;
```

因此，#raw("MaterialEvalWorkItem") 需要交点处的 #raw("MediumInterface")。

```
<<MaterialEvalWorkItem Public Members>>+=
MediumInterface mediumInterface;
```

间接光线需要对 #raw("RayWorkItem") 类做几项补充，包括当前路径吞吐量 $beta$、重缩放后的路径概率，以及光线遇到发射时计算 MIS 权重所需的信息。

```
<<RayWorkItem Public Members>>+=
SampledSpectrum beta, r_u, r_l;
LightSampleContext prevIntrCtx;
Float etaScale;
int specularBounce;
int anyNonSpecularBounces;
```

直接光照计算遵循与 #raw("VolPathIntegrator") 中相似的流程。

```
<<Sample light and enqueue shadow ray at intersection point>>=
BxDFFlags flags = bsdf.Flags();
if (IsNonSpecular(flags)) {
    <<Choose a light source using the LightSampler>>
    <<Sample light source and evaluate BSDF for direct lighting>>
    <<Compute path throughput and path PDFs for light sample>>
    <<Enqueue shadow ray with tentative radiance contribution>>
}
```

我们将省略 \<\<使用 #raw("LightSampler") 选择光源\>\> 和 \<\<采样光源并评估用于直接光照的 BSDF\>\> 片段，因为它们与我们在前面的积分器中见过的对应片段基本相同。第一个片段给出存储 #raw("SampledLight") 的 #raw("sampledLight") 变量，第二个片段则使用该光源调用 #raw("Light::SampleLi()")，得到存储 #raw("LightLiSample") 的 #raw("ls") 变量。

路径吞吐量和路径采样权重的计算方式与 #raw("VolPathIntegrator::SampleLd()") 方法中相同，不过这里同样可以使用模板化的 #raw("BSDF::PDF()") 方法来计算 BSDF 的概率密度函数，从而避免动态分派开销。

```
<<Compute path throughput and path PDFs for light sample>>=
SampledSpectrum beta = w.beta * f * AbsDot(wi, ns);
Float lightPDF = ls->pdf * sampledLight->p;
Float bsdfPDF = IsDeltaLight(light.Type()) ? 0.f
                                           : bsdf.PDF<ConcreteBxDF>(wo, wi);
SampledSpectrum r_u = w.r_u * bsdfPDF;
SampledSpectrum r_l = w.r_u * lightPDF;
```

接着计算 #raw("Ld")，即阴影光线未被遮挡时，它将对像素样本的辐射亮度估计值产生的最终加权贡献。如果光线未被遮挡，但场景中存在参与介质，那么 #raw("Ld") 仍可能因阴影光线沿途的消光作用而减小；这一因子会在追踪阴影光线时处理。

```
<<Enqueue shadow ray with tentative radiance contribution>>=
SampledSpectrum Ld = beta * ls->L;
Ray ray = SpawnRayTo(w.pi, w.n, w.time, ls->pLight.pi, ls->pLight.n);
<<Initialize ray medium if media are present>>
shadowRayQueue->Push(ShadowRayWorkItem{ray, 1 - ShadowEpsilon, lambda, Ld,
                                       r_u, r_l, w.pixelIndex});
```

=== 15.3.10 阴影光线

在 #raw("EvaluateMaterialAndBSDF()") 方法中完成材质求值和直接光照计算后，需要追踪的阴影光线集合存储在 #raw("ShadowRayQueue") 中。

```
<<ShadowRayQueue Definition>>=
using ShadowRayQueue = WorkQueue<ShadowRayWorkItem>;
```

#raw("WavefrontPathIntegrator") 维护着单个 #raw("ShadowRayQueue")。

```
<<WavefrontPathIntegrator Member Variables>>+=
ShadowRayQueue *shadowRayQueue = nullptr;
```

队列中的工作项存储了待追踪的光线、其波长、暂定贡献 #raw("Ld")，以及截至该光线起点处的重缩放路径概率。

```
<<ShadowRayWorkItem Definition>>=
struct ShadowRayWorkItem {
    Ray ray;
    Float tMax;
    SampledWavelengths lambda;
    SampledSpectrum Ld, r_u, r_l;
    int pixelIndex;
};
```

#raw("WavefrontAggregate") 接口包含两种追踪阴影光线的方法：#raw("IntersectShadow()") 用于不含参与介质、只需进行二值可见性测试的场景；#raw("IntersectShadowTr()") 用于含有介质、因而必须计算透射率的场景。调用 #raw("WavefrontPathIntegrator::TraceShadowRays()") 方法会转而调用相应的方法；随后立即重置阴影光线队列。

```
<<WavefrontAggregate Interface>>+=
virtual void IntersectShadow(int maxRays, ShadowRayQueue *shadowRayQueue,
    SOA<PixelSampleState> *pixelSampleState) const = 0;
virtual void IntersectShadowTr(int maxRays, ShadowRayQueue *shadowRayQueue,
    SOA<PixelSampleState> *pixelSampleState) const = 0;
```

#raw("IntersectShadow()") 的 CPU 实现会并行处理队列中的工作项，并调用其聚合体的 #raw("IntersectP()") 方法来判断每条光线是否被遮挡。#raw("RecordShadowRayResult()") 是 CPU 与 GPU 聚合体共用的另一项实用函数，定义于 #raw("wavefront/intersect.h") 中，负责处理求交测试完成后的额外工作。

```
<<CPUAggregate Method Definitions>>=
void CPUAggregate::IntersectShadow(
        int maxRays, ShadowRayQueue *shadowRayQueue,
        SOA<PixelSampleState> *pixelSampleState) const {
    <<Intersect shadow rays from shadowRayQueue in parallel>>
}
```

```
<<Intersect shadow rays from shadowRayQueue in parallel>>=
ParallelFor(0, shadowRayQueue->Size(),
            [=] (int index) {
                const ShadowRayWorkItem w = (*shadowRayQueue)[index];
                bool hit = aggregate.IntersectP(w.ray, w.tMax);
                RecordShadowRayResult(w, pixelSampleState, hit);
            });
```

如果光线被遮挡，就无需再做任何工作。否则，将两个重缩放路径概率相除，即可得到最终经 MIS 加权的辐射亮度，然后将其加入该光线在 #raw("PixelSampleState") 中的辐射亮度估计值累加和。

```
<<Wavefront Ray Intersection Enqueuing Functions>>+=
void RecordShadowRayResult(const ShadowRayWorkItem w,
        SOA<PixelSampleState> *pixelSampleState, bool foundIntersection) {
    if (foundIntersection)
        return;
    SampledSpectrum Ld = w.Ld / (w.r_u + w.r_l).Average();
    SampledSpectrum Lpixel = pixelSampleState->L[w.pixelIndex];
    pixelSampleState->L[w.pixelIndex] = Lpixel + Ld;
}
```

存在参与介质时，阴影光线还有更多工作要做。计算过程与 #raw("VolPathIntegrator::SampleLd()") 方法的后三分之二完全相同：光线依次与场景几何体求交，一旦碰到不透明表面便终止。否则，调用 #raw("SampleT_maj()") 对介质进行采样，从而可以像该方法中的 \<\<Update transmittance for current ray segment\>\> 一样使用比率追踪估计透射率。鉴于两者高度相似，这里不再给出波前积分器的这部分代码。

=== 15.3.11 更新胶片

只有在所有像素样本都完成后，才会将每个像素样本的值提供给 #raw("Film")。也许有人会问：为什么不在光线路径终止时就将样本推入队列，并通过定期运行一个处理队列中工作项的核函数，更早地将样本加入胶片呢？这种方法有两项代价：第一，样本会以任意顺序加入胶片，因此同一线程组内各线程对 #raw("PixelSampleState::L") 之类值的访问会变得不规则，这可能损害性能。

第二项代价是，将工作推入队列并进行处理会消耗不必要的带宽。我们知道，在开始追踪每条路径时获取的每个像素样本最终都会加入胶片，因此没有必要单独枚举它们。基于这两个原因，使用普通的 #raw("GPUParallelFor()") 循环并按顺序处理 #raw("PixelSampleState") 结构会更高效。

```
<<WavefrontPathIntegrator Film Methods>>=
void WavefrontPathIntegrator::UpdateFilm() {
    ParallelFor("Update film", maxQueueSize,
        PBRT_CPU_GPU_LAMBDA (int pixelIndex) {
            <<Check pixel against film bounds>>
            <<Compute final weighted radiance value>>
            <<Provide sample radiance value to film>>
    });
}
```

回想一下，#raw("GenerateCameraRays()") 方法会为所有线程设置 #raw("PixelSampleState::pPixel") 坐标，但随后会让对应于图像末端之外额外扫描线的线程立即退出。因此，这里必须同样检查像素坐标是否位于胶片边界内，并且不对这类像素做进一步处理。

```
<<Check pixel against film bounds>>=
Point2i pPixel = pixelSampleState.pPixel[pixelIndex];
if (!InsideExclusive(pPixel, film.PixelBounds()))
    return;
```

最终的辐射亮度值会先乘以 #raw("Camera") 返回的相机光线权重，然后再提供给 #raw("Film").#footnote[对从 #raw("pixelSampleState") 读取的 #raw("L") 值进行显式 #raw("SampledSpectrum") 转换，是 #raw("SOA") 类中所用的 #raw("GetSetIndirector") 带来的一个令人遗憾的副作用。如果不立即将从数组中读取的值转换为 #raw("SampledSpectrum")，编译器就会看到一段看似试图将 #raw("GetSetIndirector") 类型与 #raw("SampledSpectrum") 相乘的代码，从而导致语法错误。]

```
<<Compute final weighted radiance value>>=
SampledSpectrum Lw = SampledSpectrum(pixelSampleState.L[pixelIndex]) *
                     pixelSampleState.cameraRayWeight[pixelIndex];
```

再从 #raw("pixelSampleState") 中读取几个值，我们就具备了调用 #raw("Film") 的 #raw("AddSample()") 方法所需的一切。该实现使用构造函数中设置的 #raw("initializeVisibleSurface") 成员变量来区分是否使用 #raw("VisibleSurface") 的 #raw("Film") 实现，以便在不会用到它时节省读取它所消耗的内存带宽。

```
<<Provide sample radiance value to film>>=
SampledWavelengths lambda = pixelSampleState.lambda[pixelIndex];
Float filterWeight = pixelSampleState.filterWeight[pixelIndex];
if (initializeVisibleSurface) {
    <<Call Film::AddSample() with VisibleSurface for pixel sample>>
} else
    film.AddSample(pPixel, Lw, lambda, nullptr, filterWeight);
```

一个值得注意的细节是，必须将 #raw("VisibleSurface") 从 SOA 格式加载到常规的 #raw("VisibleSurface") 结构布局中，才能将指向它的指针传递给 #raw("AddSample()") 方法；指向其当前内存表示的指针并不符合该方法所期望的布局。

```
<<Call Film::AddSample() with VisibleSurface for pixel sample>>=
VisibleSurface visibleSurface = pixelSampleState.visibleSurface[pixelIndex];
film.AddSample(pPixel, Lw, lambda, &visibleSurface, filterWeight);
```

== 延伸阅读

Purcell 等人（2002、2003）以及 Carr、Hall 和 Hart（2002）率先将通用光线追踪器映射到图形处理器上。

Aila 和 Laine（2009）的一篇经典论文仔细分析了当时 GPU 上光线追踪的性能，并基于他们的发现提出了改进的遍历算法。Laine 等人（2013）的后续工作讨论了波前架构对支持多种材质、纹理和光源的渲染系统所带来的优势。（本章路径追踪器采用波前方法的动机正是源于 Laine 等人的见解。）

GPU 光线追踪器的大多数性能优化工作都会分析：改善线程执行与内存收敛性所带来的收益，同为实现这些改善而重排工作的代价之间应如何权衡。#footnote[在 CPU 上进行光线包追踪或流式追踪时也存在类似问题；关于这一主题的相关工作，请参见第 16.2.3 节。] 早期具有影响力的工作包括 Hoberock 等人（2009）的研究，他们在执行表面着色器之前对大量交点重新排序，以构造相互连贯的工作集合。Novák 等人（2010）提出了 #emph[路径再生]，以便在原本因光线终止而空闲的线程中开始追踪新的光线路径。Wald（2011）和 van Antwerpen（2011）都采用了紧致化技术，将活跃线程紧密排列在线程组中。

Lier 等人（2018b）研究了一种非常规方法，即将单条光线的工作分配给多个 GPU 线程，并展示了它对不相干光线所带来的性能优势。（这种方法与高性能光线追踪中通常将计算映射到 CPU SIMD 单元的方式类似。）

对待追踪的光线重新排序，还可以通过提高求交测试期间内存访问的一致性来改善性能。这一领域的早期工作由 Garanzha 和 Loop（2010）以及 Costa 等人（2015）完成。Meister 等人（2020）近期在具有硬件加速求交测试的 GPU 背景下研究了光线重排序，并发现使用该方法能够带来收益。

与其任取一组光线，再从中寻找结构，另一种做法是一开始就生成天然具有相干性的光线。Szirmay-Kalos 和 Purgathofer（1998）以及 Hachisuka（2005）的算法都是这方面的例子：它们在每一层为所有间接光线选择同一个方向，从而可以使用带平行投影的光栅化器来追踪这些光线。更一般地说，为重要性采样所用的样本值添加结构，可以使被追踪的光线具有相干性。Keller 和 Heidrich（2001）提出了交错采样模式，在相距较远的像素之间复用样本值，以权衡样本的相干性与变化程度；Sadeghi 等人（2009）研究了将交错采样与在相邻像素中使用相同伪随机序列相结合的方法，以提高光线的相干性。Dufay 等人（2016）则使用小幅随机偏移对样本进行随机化，使相邻像素仍然具有相近的样本值。

由于所需的并行程度很高，在 GPU 上高效构建加速结构颇具挑战性；围绕这一主题已有大量研究。有关在 GPU 上构建 kd 树和 BVH 的技术，可参见 Zhou 等人（2008）、Lauterbach 等人（2009）、Pantaleoni 和 Luebke（2010）、Garanzha 等人（2011）、Karras 和 Aila（2013）、Domingues 和 Pedrini（2015）以及 Vinkler 等人（2016）的工作。关于在 GPU 上构建和遍历加速结构的算法的进一步讨论，另见第 7 章的“延伸阅读”部分。

GPU 的片上内存相对有限，因此，对于每条光线需要不止少量存储空间的光传输算法，要高效实现它们可能很困难。（例如，即使只存储双向路径追踪算法中一对子路径的所有顶点，也远超一个线程所能使用的片上存储量。）Davidovič 等人（2014）的论文全面概述了这些问题及相关前期工作，并讨论了多种复杂光传输算法在 GPU 上的实现。

Zellmann 和 Lang 使用 C++ 的编译期多态来提升 GPU 光线追踪器的性能（Zellmann and Lang 2017）；本章中的实现基于类似的思想。Zhang 等人（2021）比较了 GPU 上多种动态函数分派方法，并评估了它们的性能。

与 CPU 相比，关于在 GPU 上设计完整的基于光线追踪的渲染系统的论文较少。这一领域值得关注的论文包括 Pantaleoni 等人（2010）对 #emph[PantaRay] 的介绍——Weta Digital 曾使用它计算遮挡和光照——以及 Keller 等人（2017）对 #emph[Iray] 渲染系统架构的讨论。Bikker 和 van Schijndel（2013）介绍了面向路径追踪游戏的 #emph[Brigade]，该系统在 CPU 与 GPU 之间平衡工作，并调整工作负载以维持目标帧率。

==== 光线追踪硬件

尽管光线追踪计算的所有阶段——加速层次结构的构建与遍历、光线与图元求交，以及着色、光照和积分计算——都可以在 GPU 上用软件实现，但长期以来，人们一直希望设计专用硬件来执行光线与图元求交测试，以及加速层次结构的构建和遍历，从而获得更好的性能。Deng 等人的综述文章全面介绍了截至 2017 年的光线追踪硬件加速技术（Deng et al. 2017）；这里我们将重点讨论早期工作和较新的进展。

这一领域较早发表的工作包括 Woop 等人（2005）的论文，他们描述了一种“光线处理单元”（RPU）的设计。Aila 和 Karras（2010）讨论了处理非相干光线所涉及的一般架构问题，而这类光线在全局光照算法中很常见。较近一些，Shkurko 等人（2017）和 Vasiou 等人（2019）描述了一种硬件架构，其基础是重新排列光线求交计算，使其呈现可预测的流式内存访问。

Doyle 等人（2013）率先开展了使用专用硬件构建 SAH BVH 的研究。Viitanen 等人（2017，2018）在这一领域做了进一步研究，设计了面向动态场景的高效 HLBVH 构建架构，以及基于 SAH 的高质量 BVH 构建架构。

Imagination Technologies 曾宣布推出一款移动 GPU，采用来自 Caustic 的光线追踪架构（McCombe 2013），但该产品从未量产。NVIDIA Turing 架构（NVIDIA 2018）是首款获得广泛采用、具备硬件加速光线追踪能力的 GPU。其光线追踪硬件架构的细节并未公开，不过 Sanzharov 等人（2020）使用针对性基准测试测量了它的性能特征，以便对其实现方式提出假设。

=== 参考文献

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Aila, T., and S. Laine. 2009. Understanding the efficiency of ray traversal on GPUs. In #emph[Proceedings of High Performance Graphics 2009], 145–50.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Aila, T., and T. Karras. 2010. Architecture considerations for tracing incoherent rays. In #emph[Proceedings of High Performance Graphics 2010], 113–22.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Akenine-Möller, T., J. Nilsson., M. Andersson, C. Barré-Brisebois, R. Toth, and T. Karras. 2019. Texture level of detail strategies for real-time ray tracing. In E. Haines and T. Akenine-Möller (ed.), #emph[Ray Tracing Gems,] 321–45. Berkeley: Apress.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Bikker, J., and J. van Schijndel. 2013. The Brigade renderer: A path tracer for real-time games. #emph[International Journal of Computer Games Technology], Volume 8.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Carr, N., J. D. Hall, and J. Hart. 2002. The ray engine. In #emph[Proceedings of ACM SIGGRAPH Workshop on Graphics Hardware 2002], 37–46.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Costa, V., J. M. Pereira, and J. A. Jorge. 2015. Accelerating occlusion rendering on a GPU via ray classification. #emph[International Journal of Creative Interfaces and Computer Graphics] #emph[6] (2), 1–17.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Davidovič, T., J. Křivánek, M. Hašan, and P. Slusallek. 2014. Progressive light transport simulation on the GPU: Survey and improvements. #emph[ACM Transactions on Graphics] #emph[33] (3), 29:1–19.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Deng, Y., Y. Ni, Z. Li, S. Mu, and W. Zhang. 2017. Toward real-time ray tracing: A survey on hardware acceleration and microarchitecture techniques. #emph[ACM Computing Surveys] #emph[50] (4), 58:1–41.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Domingues, L. R., and H. Pedrini. 2015. Bounding volume hierarchy optimization through agglomerative treelet restructuring. #emph[Proceedings of High Performance Graphics (HPG ’15)], 13–20.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Doyle, M. J., C. Fowler, and M. Manzke. 2013. A hardware unit for fast SAH-optimised BVH construction. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2013)] #emph[32] (4), 139:1–10.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Dufay, D., P. Lecocq, R. Pacanowski, J.-E. Marvie, and X. Granier. 2016. Cache-friendly micro-jittered sampling. #emph[SIGGRAPH 2016 Talks], 36:1–2.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Garanzha, K., and C. Loop. 2010. Fast ray sorting and breadth-first packet traversal for GPU ray tracing. #emph[Computer Graphics Forum] #emph[29] (2), 289–98.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Garanzha, K., J. Pantaleoni, D. McAllister. 2011. Simpler and faster HLBVH with work queues. #emph[Proceedings of High Performance Graphics 2011], 59–64.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hachisuka, T. 2005. High-quality global illumination rendering using rasterization. In M. Pharr (ed.), #emph[GPU Gems II: Programming Techniques for High-Performance Graphics and General-Purpose Computation], 615–34. Reading, Massachusetts: Addison-Wesley.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hoberock, J., V. Lu, Y. Jia, J. Hart. 2009. Stream compaction for deferred shading. In #emph[Proceedings of High Performance Graphics 2009], 173–80.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Karras, T., and T. Aila. 2013. Fast parallel construction of high-quality bounding volume hierarchies. In #emph[Proceedings of High Performance Graphics 2013], 89–99.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Keller, A., and W. Heidrich. 2001. Interleaved sampling. #emph[Proceedings of the 12th Eurographics Workshop on Rendering Techniques], 269–76.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Keller, A., C. Wächter, M. Raab, D. Seibert, D. van Antwerpen, J. Korndörfer, and L. Kettner. 2017. The Iray light transport simulation and rendering system. arXiv:1705.01263 \[cs.GR\].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Laine, S., T. Karras, and T. Aila. 2013. Megakernels considered harmful: Wavefront path tracing on GPUs. In #emph[Proceedings of the Fifth High-Performance Graphics Conference (HPG ’13)], 137–43.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Lauterbach, C., M. Garland, S. Sengupta, D. Luebke, and D. Manocha. 2009. Fast BVH construction on GPUs. #emph[Computer Graphics Forum (Eurographics 2009 Conference Proceedings)] #emph[28] (2), 422–30.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Lier, A., M. Stamminger, and K. Selgrad. 2018b. CPU-style SIMD ray traversal on GPUs. #emph[Proceedings of High Performance Graphics (HPG ’18)], 7:1–4.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[McCombe, J. 2013. Low power consumption ray tracing. #emph[SIGGRAPH 2013 Course: Ray Tracing Is the Future and Ever Will Be].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Meister, D., J. Boksansky, M. Guthe, and J. Bittner. 2020. On ray reordering techniques for faster GPU ray tracing. #emph[Symposium on Interactive 3D Graphics and Games (I3D ’20)], 13:1–9.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Novák, J., V. Havran, and C. Daschbacher. 2010. Path regeneration for interactive path tracing. #emph[Eurographics 2010 Short Papers], 61–64.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[NVIDIA, Inc. 2018. NVIDIA Turing GPU Architecture. #emph[NVIDIA Whitepaper].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Pantaleoni, J., and D. Luebke. 2010. HLBVH: Hierarchical LBVH construction for real-time ray tracing of dynamic geometry. In #emph[Proceedings of the Conference on High Performance Graphics 2010], 87–95.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Pantaleoni, J., L. Fascione, M. Hill, and T. Aila. 2010. PantaRay: Fast ray-traced occlusion caching of massive scenes. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2010)] #emph[29] (4), 37:1–10.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Pharr, M., and W. R. Mark. 2012. ispc: A SPMD compiler for high-performance CPU programming. In #emph[Proceedings of Innovative Parallel Computing (InPar)], 1–13.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Purcell, T. J., C. Donner, M. Cammarano, H. W. Jensen, and P. Hanrahan. 2003. Photon mapping on programmable graphics hardware. In #emph[Graphics Hardware 2003], 41–50.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Purcell, T. J., I. Buck, W. R. Mark, and P. Hanrahan. 2002. Ray tracing on programmable graphics hardware. #emph[ACM Transactions on Graphics] #emph[21] (3), 703–12.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Sadeghi, I., B. Chen, and H. W. Jensen. 2009. Coherent path tracing. #emph[Journal of Graphics, GPU & Game Tools] #emph[14] (2), 33–43.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Sanzharov, V. V., V. A. Frolov, and V. A. Galaktionov. 2020. Survey of NVIDIA RTX Technology. #emph[Programming and Computer Software] #emph[46] (4), 297–304.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Shkurko, K., T. Grant, D. Kopta, I. Mallett, C. Yuksel, and E. Brunvand. 2017. Dual streaming for hardware-accelerated ray tracing. #emph[Proceedings of High Performance Graphics (HPG ’17)], 12:1–11.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Szirmay-Kalos, L., and W. Purgathofer. 1998. Global ray-bundle tracing with hardware acceleration. #emph[Rendering Techniques ’98: 9th Eurographics Workshop on Rendering], 247–58.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[van Antwerpen, D. 2011. Improving SIMD efficiency for parallel Monte Carlo light transport on the GPU. #emph[Proceedings of the High Performance Graphics (HPG ’11)], 41–50.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Vasiou, E., K. Shkurko, E. Brunvand, and C. Yuksel. 2019. Mach-RT: A many chip architecture for ray tracing. #emph[High Performance Graphics—Short Papers], 1–6.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Viitanen, T., M. Koskela, P. Jääskeläinen, A. Tervo, and J. Takala. 2018. PLOCTree: A fast, high-quality hardware BVH builder. #emph[Proceedings of the ACM on Computer Graphics and Interactive Techniques] #emph[1] (2), 35:1–19.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Viitanen, T., M. Koskela, P. Jääskeläinen, H. Kultala, and J. Takala. 2017. MergeTree: A fast hardware HLBVH constructor for animated ray tracing. #emph[ACM Transactions on Graphics] #emph[36] (5), 169:1–14.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Vinkler, M., V. Havran, J. Bittner, and J. Sochor. 2016. Parallel on-demand hierarchy construction on contemporary GPUs. #emph[IEEE Transactions on Visualization and Computer Graphics] #emph[22] (7), 1886–98.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wald, I. 2011. Active thread compaction for GPU path tracing. #emph[Proceedings of High Performance Graphics (HPG ’11)], 51–58.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Woop, S., J. Schmittler, and P. Slusallek. 2005. RPU: A programmable ray processing unit for realtime ray tracing. In #emph[ACM SIGGRAPH 2005 Papers], 434–44.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Zellmann, S., and U. Lang. 2017. C++ compile time polymorphism for ray tracing. #emph[Proceedings of the Conference on Vision, Modeling and Visualization (VMV ’17)], 129–36.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Zhang, M., A. Alawneh, and T. G. Rogers. 2021. Judging a type by its pointer: Optimizing GPU virtual functions. #emph[Proceedings of the 26th ACM International Conference on Architectural Support for Programming Languages and Operating Systems (ASPLOS 2021)], 241–54.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Zhou, K., Q. Hou, R. Wang, and B. Guo. 2008. Real-time kd-tree construction on graphics hardware. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia 2008)] #emph[27] (5), 126:1–11.]]

#v(0.25em)

== 习题

+ 修改 #raw("soac")，使它生成的代码在内存中保持对象的 AOS 布局，然后重新编译 #raw("pbrt")。（此外，你还需要手动更新 #raw("WavefrontPathIntegrator") 中少数几个只访问结构体单个字段的位置。）这一改动会对性能产生什么影响？

+ #raw("pbrt") 的 #raw("SampledWavelengths") 类为每个波长存储两个 #raw("Float")：一个用于波长值，另一个用于其 PDF。这个类会在几乎所有内核之间传递。请在 GPU 上渲染一个场景，并估算在内核之间传递这些值所消耗的带宽。（为此你可能需要做一些假设。）然后，为 #raw("SampledWavelengths") 实现一种替代性的 #raw("SOA") 表示，它只存储两个值：最初用于采样波长的 #raw("Float") 样本，以及一个表示次级波长是否已终止的布尔值。你可以使用符号位来编码该布尔值，甚至可以尝试 16 位编码：将 $[0 , 1)$ 样本值量化为 15 位，并用第 16 位表示是否终止。编写代码，在 #raw("SampledWavelengths") 被推入队列时将其编码为这种表示，并在通过调用 #raw("Film::SampleWavelengths()")、随后可能再调用 #raw("SampledWavelengths::TerminateSecondary()") 从队列中读取工作时，将该表示解码回 #raw("SampledWavelengths")。估算改进后的表示节省了多少带宽。运行时间性能会受到什么影响？对于运行这些内核时你的 GPU 究竟受内存限制还是受带宽限制，你能得出什么结论？

+ 如果场景中包含多种类型的光源，#raw("EvaluateMaterialsAndBSDFs()") 内核中的直接光照代码可能会在调用 #raw("Light::SampleLi()") 时产生分歧。请构建一个这样的场景，然后尝试将光源采样移到一个单独的内核中：使用工作队列向该内核提供工作，并将光源样本推入另一个队列，以供其余的直接光照计算使用。这对你的测试场景性能有什么影响？对于只有单一类型光源的场景，性能是否会受到负面影响？

+ 为 #raw("WavefrontPathIntegrator") 添加光线微分支持，包括为相机光线生成光线微分，以及为反射和折射光线计算更新后的微分。（你可能需要复用 10.1.3 节中 #raw("SurfaceInteraction") #raw("SpawnRay()") 方法实现里的代码。）在确保纹理滤波结果与 CPU 上运行的 #raw("pbrt") 一致之后，测量你所做修改对性能的影响。在内核之间传递光线微分所占用的带宽造成了多少性能损失？是否有内核的性能反而更好？如果有，你能解释原因吗？接下来，实现 Akenine-Möller 等人（2019）描述的某种更节省空间的、用光线表示导数信息的技术。与光线微分相比，其性能和滤波质量如何？

+ 当场景的最大光线深度非常高时，#raw("WavefrontPathIntegrator") 的性能可能受到影响：在高深度处剩余的活跃光线很少，进而导致 GPU 缺乏足以发挥其峰值能力的并行度。解决这一问题的一种方法是 #emph[路径再生]（path regeneration），由 Novák 等人（2010）描述。按照这一方法修改 #raw("pbrt")，使每条被追踪的光线在达到最大深度时各自处理自身的终止。在主渲染循环的每次迭代中执行一个修改后的相机光线生成内核，以便额外采集像素样本并生成相机光线，直到当前的 #raw("RayQueue") 被填满或没有更多样本可采集为止。注意，你必须以不同于当前实现的方式来处理 #raw("Film") 的更新——例如，在光线终止时通过一个工作队列来处理。你可能还需要处理多个线程更新同一像素样本的情况。最后，实现一种机制，让 GPU 在所有光线都终止时通知 CPU，使其知道何时停止启动内核。完成以上所有工作后，测量 #raw("pbrt") 在最大光线深度很高的场景中的性能。（包含高反照率介质的体积散射的场景是进行此项测量的好选择。）你的方法带来了多少性能提升？对于最大深度较低、不存在此问题的较简单场景，性能又受到怎样的影响？

+ 在 #raw("pbrt") 的当前实现中，当在 CPU 上运行时，wavefront 路径追踪器通常比 #raw("VolPathIntegrator") 慢。用这两种方式渲染几个场景，并对 #raw("pbrt") 的性能进行基准测试。能否看出在 CPU 上改进 wavefront 方式性能的机会？接下来，测量增大或减小队列大小（以及随之并行求值的像素样本数量）时性能的变化。当前的 #raw("WavefrontPathIntegrator::maxQueueSize") 值可能导致性能欠佳，因为它产生的队列远大于片上缓存所能容纳的规模。然而，队列太小又可能造成并行度不足，或导致每次 #raw("ParallelFor()") 调用完成的工作太少，这同样会损害性能。对 CPU 而言，是否存在比当前所用值更好的默认队列大小？

+ 当 #raw("WavefrontPathIntegrator") 在 CPU 上运行时，用队列来组织工作目前几乎没有性能收益。不过，队列提供了更便于在 CPU 上使用 SIMD 指令的可能性：例如，内核可以一次取出 8 个工作项，并用 256 位 SIMD 寄存器的 8 个元素一起处理它们。实现这一方法并研究 #raw("pbrt") 的性能。（你可能需要考虑使用 #raw("ispc")（Pharr and Mark 2012）这类语言，以避免手动编写基于 SIMD 内建函数的代码所带来的种种困难。）

+ 实现一个基于前几章 #raw("pbrt") 类实现的 GPU 光线追踪器，但使用 GPU 的光线追踪 API 来调度渲染工作，而不是本章所用的基于 wavefront 的架构。（你可以先只支持 #raw("WavefrontPathIntegrator") 完整功能的一个子集。）测量两种实现的性能并讨论它们的差异。你会发现使用性能分析器测量每种实现消耗的带宽很有启发意义。你能找到 wavefront 积分器的性能受限于可用内存带宽、而你的实现不受此限制的情形吗？


