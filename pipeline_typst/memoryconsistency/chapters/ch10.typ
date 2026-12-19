#import "../style.typ": *
#import "../tables.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

= 异构系统的一致性与缓存一致性

这是一个专业化的时代。如今的服务器、移动和桌面处理器不仅包含传统 CPU，还包含各种加速器。加速器中最突出的是图形处理器（GPU）。其他类型的加速器，包括数字信号处理器（DSP）、AI 加速器（例如 Apple 的 Neural Engine、Google 的 TPU）、密码学加速器以及现场可编程门阵列（FPGA），也日益常见。

然而，这类异构体系结构带来了可编程性挑战：如何在加速器内部及加速器之间同步与通信？如何高效地做到这一点？一个有前景的趋势是在 CPU 与加速器之间暴露全局共享内存接口。回想共享内存不仅通过提供直观的加载—存储通信接口帮助可编程性，还通过程序员透明的缓存帮助收获局部性收益。

CPU、GPU 和其他加速器既可以紧密集成并实际共享同一物理内存（如移动片上系统那样），也可以具有物理独立的内存，由运行时提供共享内存的逻辑抽象。除非特别说明，我们假定前者。如图 10.1 所示，CPU、GPU 与加速器各自可能有多个核，带每核私有 L1 与共享 L2。CPU 与加速器还可能共享内存侧最后一级缓存（LLC），除非特别说明，该 LLC 是非包含的。（回想内存侧 LLC 不带来一致性问题。）LLC 还充当片上内存控制器。

共享内存自然引出问题：一致性模型是什么？一致性模型如何（高效地）实现？特别是，加速器内部的缓存（L1）以及 CPU 与加速器之间的缓存（L1 与 L2）如何保持一致？

本章讨论这一快速发展领域中这些问题的可能答案。我们先研究加速器内部（重点是 GPU）的一致性与缓存一致性，再考虑加速器与 CPU 之间的一致性与缓存一致性。

#fig([10.1], [含 CPU、GPU 与加速器的异构片上系统模型。SM 指流式多处理器；CTA 指协作线程阵列。])[
  #canvas({
    import draw: *
    for (x, lab) in ((0.4, [CPU]), (4.6, [GPU]), (9.6, [加速器])) {
      content((x + 1.8, 6.65), anchor: "center", text(size: 8pt, weight: "bold", lab))
    }
    // CPU
    for x in (0.8, 2.6) {
      circle((x, 5.9), radius: 0.35, fill: white, stroke: 0.5pt + luma(90))
      content((x, 5.9), anchor: "center", text(size: 6.2pt)[核])
      rect((x - 0.55, 4.95), (x + 0.55, 5.35), fill: white, stroke: 0.5pt + luma(90))
      content((x, 5.15), anchor: "center", text(size: 6pt)[L1])
    }
    // GPU SMs
    for x in (5.1, 6.9) {
      rect((x - 0.6, 4.85), (x + 0.6, 5.45), fill: white, stroke: 0.5pt + luma(90))
      content((x, 5.15), anchor: "center", text(size: 6pt)[SM])
      rect((x - 0.55, 5.5), (x + 0.55, 5.95), fill: white, stroke: 0.5pt + luma(90))
      content((x, 5.72), anchor: "center", text(size: 5.8pt)[L1])
    }
    // Accelerator
    for x in (10.0, 11.6) {
      circle((x, 5.9), radius: 0.32, fill: white, stroke: 0.5pt + luma(90))
      content((x, 5.9), anchor: "center", text(size: 6pt)[核])
      rect((x - 0.5, 4.95), (x + 0.5, 5.35), fill: white, stroke: 0.5pt + luma(90))
      content((x, 5.15), anchor: "center", text(size: 6pt)[L1])
    }
    // 范围标注
    content((5.9, 4.45), anchor: "center", text(size: 6.6pt)[CTA 范围])
    content((5.9, 3.75), anchor: "center", text(size: 6.6pt)[GPU 范围])
    // L2
    rect((0.6, 3.05), (3.6, 3.55), fill: white, stroke: 0.5pt + luma(90))
    content((2.1, 3.3), anchor: "center", text(size: 6.8pt)[L2])
    rect((4.8, 3.05), (7.6, 3.55), fill: white, stroke: 0.5pt + luma(90))
    content((6.2, 3.3), anchor: "center", text(size: 6.8pt)[L2])
    rect((9.4, 3.05), (12.2, 3.55), fill: white, stroke: 0.5pt + luma(90))
    content((10.8, 3.3), anchor: "center", text(size: 6.8pt)[L2])
    rect((0.6, 1.8), (12.2, 2.45), fill: luma(238), stroke: 0.5pt + luma(110))
    content((6.4, 2.12), anchor: "center", text(size: 7.2pt)[LLC + 内存控制器])
    content((6.4, 1.35), anchor: "center", text(size: 6.6pt)[系统范围])
    line((2.1, 4.9), (2.1, 3.6), stroke: 0.5pt)
    line((6.2, 4.85), (6.2, 3.6), stroke: 0.5pt)
    line((10.8, 4.9), (10.8, 3.6), stroke: 0.5pt)
    line((2.1, 3.0), (2.1, 2.5), stroke: 0.5pt)
    line((6.2, 3.0), (6.2, 2.5), stroke: 0.5pt)
    line((10.8, 3.0), (10.8, 2.5), stroke: 0.5pt)
  })
]

== GPU 的一致性与缓存一致性

本节先简要总结早期 GPU 体系结构及其编程模型，以帮助我们理解这些主要面向图形工作负载的 GPU 在一致性与缓存一致性方面的设计选择。然后讨论使用类似 GPU 的体系结构运行通用工作负载的趋势，即所谓通用图形处理器（GPGPU）[5]。具体而言，我们讨论 GPGPU 对一致性与缓存一致性提出的新需求，然后详细讨论满足这些需求的一些近期方案。

=== 早期 GPU：体系结构与编程模型

早期 GPU 主要面向高度并行（embarrassingly parallel）的图形工作负载。粗略地说，这些工作负载涉及独立计算构成显示的每个像素。因此，其特点是数据并行度极高，数据共享、同步与通信程度较低。

*GPU 体系结构。* 为利用大量并行性，GPU 通常有数十个称为流式多处理器（SM）\ #footnote[NVIDIA 术语为 SM；AMD 术语为计算单元（CU）。]的核，如图 10.1 所示。每个 SM 高度多线程化，能够运行约一千个线程。映射到某个 SM 的线程共享 L1 缓存与本地暂存器存储器（图中未显示）。所有 SM 共享 L2 缓存。

为摊销如此多线程取指令与译码的成本，GPU 通常以称为*线程束*（warp）\ #footnote[NVIDIA 术语为 warp；AMD 术语为 wavefront。]的组执行线程。一个 warp 中所有线程共享程序计数器（PC）与栈，但仍可用掩码位指定 warp 中哪些线程活动、哪些线程不执行，从而执行独立的线程特定路径。这种并行风格称为“单指令多线程”（SIMT）。因为 warp 中所有线程共享 PC，传统上 warp 中线程一起调度。不过近来 GPU 开始允许 warp 内线程有独立 PC 与栈，从而允许线程独立调度。我们余下讨论假定线程可以独立调度。

由于图形工作负载不共享数据也不频繁同步——同步与通信通常在较粗粒度上不频繁发生——早期 GPU 选择不为 L1 缓存实现硬件缓存一致性。（它们不强制 SWMR 不变量。）缺少硬件缓存一致性使同步对程序员更棘手，下面就会看到。

*GPU 编程模型。* 类似于 CPU 指令集体系结构（ISA），GPU 也有虚拟 ISA。例如 NVIDIA 的虚拟 ISA 称为 Parallel Thread Execution（PTX）。此外还有高级语言框架，其中两个尤其流行：CUDA 与 OpenCL。这些框架中的高级程序被编译为虚拟 ISA，虚拟 ISA 在安装内核时再翻译为本机二进制。*内核*（kernel）指 CPU 卸载到 GPU 上的一个工作单元，通常由大量软件线程组成。

GPU 虚拟 ISA 与语言框架通过称为*作用域*（scope）[15] 的线程层次结构向程序员暴露 GPU 体系结构的层次性。与所有线程“平等”的 CPU 线程不同，内核中的 GPU 线程被分组为称为协作线程阵列（CTA）\ #footnote[PTX 术语为 CTA；OpenCL 也称工作组；CUDA 称线程块。]的簇。CTA 作用域指同一 CTA 中的线程集合。这些线程保证映射到同一 SM，因而共享同一 L1；因此 CTA 作用域也隐含指这些线程共享的存储层次级别（L1\ #footnote[以及本地暂存器存储器（若有）。]）。GPU 作用域指同一 GPU 中的线程集合，这些线程可以来自同一 GPU 的相同或不同 CTA；所有这些线程共享 L2，因此 GPU 作用域隐含指 L2。最后，System 作用域指整个系统中所有线程的集合，这些线程可以来自构成系统的 CPU、GPU 或其他加速器；所有线程可能共享缓存（LLC），因此 System 作用域隐含指 LLC，或（若没有共享 LLC）统一共享内存。

为什么向软件暴露线程与存储层次？在没有硬件缓存一致性的情况下，这使程序员与硬件能够协作高效地实现同步。具体而言，如果程序员确保两个同步线程在同一 CTA 内，线程就可以通过 L1 缓存高效地同步与通信。

同一 GPU 内核中属于不同 CTA 的两个线程如何同步？有些令人惊讶的是，早期 GPU 一致性模型并不显式允许这一点。不过实践中，程序员可以通过精心构造的、绕过 L1 并在共享 L2 上同步的加载和存储实现 GPU 作用域同步。不用说，这给程序员造成了很多困惑 [8]。下一节用例子详细探讨 GPU 一致性。

*GPU 一致性。* GPU 支持宽松内存一致性模型。与宽松一致性 CPU 一样，GPU 只强制程序员指定的内存顺序，例如通过 FENCE 指令。然而，因为 GPU 缺少硬件缓存一致性，FENCE 指令的语义不同。回想多核 CPU 中的 FENCE 指令确保 FENCE 之前的加载和存储相对于所有线程都在 FENCE 之后的加载和存储之前执行。GPU FENCE 提供类似语义，但只相对于属于同一 CTA 的其他线程。其推论是 GPU 存储缺少原子性。回想存储原子性（第 5.5.2 节）要求一个线程的存储在逻辑上被所有其他线程同时看到；而在 GPU 中，存储可能先对属于同一 CTA 的线程可见，然后才对其他线程可见。

考虑表 10.1 的消息传递例子，程序员希望加载 Ld2 读到 NEW 而不是旧值 0。如何确保这一点？

#tab([10.1], [消息传递示例。T1 与 T2 属于同一 CTA。])[ #text(size: 7.4pt)[#tbl-10x1()] ]

首先注意，没有两条 FENCE 指令，Ld2 可能读到旧值 0——GPU 是宽松的，可能乱序执行加载和存储。

现在假定线程 T1 与 T2 属于同一 CTA，因而映射到同一 SM。在微体系结构层面，GPU FENCE 的工作方式类似于第 5 章讨论的 XC 中的 FENCE。重排单元确保强制 加载/存储→FENCE 与 FENCE→加载/存储 顺序。因为 T1 与 T2 共享 L1，遵守上述规则就足以确保 T1 的两次存储按程序顺序对 T2 可见，从而确保 Ld2 读到 NEW。

如果线程 T1 与 T2 属于不同 CTA，因而映射到不同 SM（SM1 与 SM2），则加载 Ld2 可能读到 0。考虑如下事件序列：

- 初始时，data 与 flag 都缓存在两个 L1 中。
- St1 与 St2 按程序顺序执行，分别在 SM1 的 L1 缓存中写入 NEW 与 SET。
- 持有 flag 的缓存行从 SM1 的 L1 逐出，flag=SET 被写入 L2。
- SM2 的 L1 中持有 flag 的缓存行被逐出。
- 加载 Ld1 执行，在 SM2 的 L1 中缺失，于是从 L2 取回该行并读到 SET。
- 加载 Ld2 执行，在 SM2 的 L1 中命中，读到 0。

因此，尽管 FENCE 确保两次存储按正确顺序写入 SM1 的 L1，在没有硬件缓存一致性的情况下，它们可能以不同顺序对 T2 可见。这就是为什么早期 GPU 编程手册明确不允许同一内核线程之间这种跨 CTA 同步。

那么跨 CTA 同步就不可能实现了吗？实践中可以用直接针对特定存储层次级别的特殊加载和存储指令作为变通。如表 10.2 所示，T1 中的两次存储显式写入 GPU 作用域（即 L2），绕过 L1；T2 中的两次加载同样绕过 L1 直接从 L2 读取。于是，GPU 作用域的两个线程 T1 与 T2 通过绕过 L1 的加载和存储显式在 L2 同步。

#tab([10.2], [消息传递示例。T1 与 T2 属于不同 CTA。])[ #text(size: 7.4pt)[#tbl-10x2()] ]

然而上述变通也有问题——主要问题是加载和存储绕过 L1 带来的性能低效。在这个简单例子中，涉及的两个变量必须跨 SM 通信，因此绕过是必要之恶。但变量更多时，若只有部分变量跨 SM 通信，绕过就可能有问题。此时程序员面对繁重任务：仔细把加载/存储导向适当的存储层次级别，才能有效利用 L1。

#keybox([回顾小测验问题 8])[
  GPU 不支持硬件缓存一致性，因此无法强制内存一致性模型。对还是错？

  *答案：* 错！早期 GPU 不支持硬件缓存一致性，却支持带作用域的宽松一致性模型。
]

*总结：局限与需求。* 早期 GPU 主要面向既不同步也不频繁共享数据的高度并行工作负载。因此，这类 GPU 选择不支持保持本地缓存一致的硬件缓存一致性，代价是采用只允许 CTA 内同步的带作用域内存一致性模型。更灵活的跨 CTA 同步要么效率太低，要么给程序员带来巨大负担。

程序员开始把 GPU 用于通用工作负载。这类负载往往涉及相对频繁的细粒度同步和更一般的共享模式。因此，GPGPU 希望具有：

- 严格且直观的内存一致性模型，允许所有线程之间同步；以及
- 在强制一致性模型的同时允许高效数据共享与同步的一致性协议，同时保持传统 GPU 体系结构的简单性，因为 GPU 仍将主要服务图形工作负载。

=== 宏观图景：GPGPU 的一致性与缓存一致性

我们已经概述了 GPGPU 一致性与缓存一致性期望的性质。满足这些需求的一种直接方法是采用类似多核 CPU 的一致性与缓存一致性方法，即使用一种不依赖一致性的一致性协议（第 6–9 章详述）来理想地强制强一致性模型，例如顺序一致性（SC）。尽管这几乎满足所有条件——一致性模型当然直观（没有作用域概念），一致性协议允许高效共享数据——但该方法不适合 GPU，有两个主要原因 [30]。

第一，类似 CPU 的一致性协议在写时使共享者失效，在 GPU 背景下会产生很高流量开销。这是因为 GPU 中本地缓存（L1）的总容量通常与 L2 大小相当甚至更大。例如 NVIDIA Volta GPU 的 L1 缓存总容量约 10 MB，而 L2 只有 6 MB。独立包含式目录不仅因重复标签带来大面积开销，还会因目录必须高度相联而带来显著复杂性；另一方面，嵌入包含式目录在 L2 逐出时会产生大量召回流量，因为合计 L1 很大。

第二，因为 GPU 维护数千个活动硬件线程，需要跟踪相应大量一致性事务，会带来显著硬件开销。

没有写者发起的无效化，存储如何传播到其他非本地 L1 缓存（即如何让存储对属于其他 CTA 的线程可见）？没有写者发起的无效化，如何强制一致性模型——更不用说强一致性模型？

第 10.1.3 与 10.1.4 节讨论两种采用*自无效化*（self-invalidation）[18] 的方案：处理器使本地缓存中的行使失效，以确保其他线程的存储变得可见。

自无效化协议能高效强制什么一致性模型？我们认为这类协议适合直接高效地强制宽松一致性模型，而不是强制 SWMR 不变量等不依赖一致性的不变量。

一致性模型是否应包含作用域仍在争论 [15, 16, 23]。作用域给程序员增加复杂性，但可以说简化了一致性实现。因为不能排除作用域，我们在第 10.1.4 节概述一种不把同步限制在作用域子集内的带作用域一致性模型。值得注意的是，我们引入的一致性模型在精神上类似于当今工业 GPU 使用的模型（它们都使用不把同步限制在作用域子集内的带作用域模型）。

=== 时间一致性

本节讨论一种基于自无效化的强制缓存一致性方法，称为时间一致性（temporal coherence）[30]。关键思想是每个读者在一段有限时间（称为*租约*，lease）内带入一个缓存块，租约结束时该块自无效化。我们讨论时间一致性的两个变体：(1) 强制 SWMR 的不依赖一致性变体，其中写者停顿直到该块的所有租约到期；(2) 更高效的一致性导向变体，直接强制宽松一致性模型，其中是 FENCE 而不是写者停顿。下面讨论假定共享缓存（L2）是包含的：不在共享 L2 中的块也不在任何本地 L1 中。我们还假定 L1 使用写直达/不写分配策略：写直接写入 L2（写直达），对不在 L1 中的块的写不在 L1 分配块（不写分配）。

*不依赖一致性的时间一致性。* 与 CPU 一致性中常见的写者使所有非本地缓存共享者失效不同，考虑一种协议：写者等待所有共享者逐出该块。通过让写等待直到没有共享者，协议确保写成功瞬间没有并发读者——从而强制 SWMR。

写者如何知道要等多久？即写者如何确定该块不再有共享者？时间一致性通过利用全局时间概念实现：要求每个 L1 与 L2 都能访问一个跟踪全局时间的寄存器。

在 L1 缺失时，读者预测它希望在 L1 中持有块多长时间，并把该时间长度（称为租约）告知 L2。每个 L1 缓存块标记一个时间戳（TS），保存该块的租约。对当前时间大于其租约的 L1 块的读被视为缺失。

此外，L2 中每个块也标记时间戳。当读者在 L1 缓存缺失时查询 L2，它把自己的期望租约告知 L2；L2 按不变量“该时间戳保存该块在所有 L1 中的最新租约”更新块的时间戳。

每次写——即使块存在于 L1 缓存中——都写直达 L2；写请求访问 L2 中保存的块时间戳，如果时间戳对应未来时间，写停顿直到该时刻。这确保写者在 L2 执行写时没有块共享者，从而强制 SWMR。

*示例。* 为理解时间一致性如何工作，考虑表 10.3 的消息传递例子，暂时忽略 FENCE 指令。假定线程 T1 与 T2 来自两个不同 CTA，映射到两个不同 SM（SM1 与 SM2），各自有独立本地 L1。

#tab([10.3], [消息传递示例。T1 与 T2 属于不同 CTA。])[ #text(size: 7.4pt)[#tbl-10x3()] ]

表 10.4 图示 SM1、SM2 与共享 L2 的事件时间线。初始时假定 flag、data1 与 data2 缓存在 SM2 的本地 L1 中，租约分别为 35、30 和 20。在 time=1，St1 执行。因为 L1 使用写直达/不写分配策略，向 L2 发出写请求。由于 data1 在 SM2 的 L1 缓存中有效直到 time=30，写停顿直到该时刻。在 time=31，写在 L2 执行。随后 St2 在 time=37 向 L2 发出写请求，time=42 到达 L2。此时 data2 的租约（20）早已到期，因此写在 L2 执行无需停顿。类似地，St3 在 time=48 发出写请求，flag 在 time=53 写入 L2 无需停顿，因为其租约届时已到期。与此同时，在 time=50，Ld1 检查 L1 发现 flag 的租约已到期，于是向 L2 发出读请求，在 time=60 完成。类似地，Ld2 在 time=61 向 L2 发出读请求，从 L2 读到期望值 NEW，在 time=71 完成。因为该时间一致性变体强制 SWMR，只要 GPU 线程按程序顺序发出内存操作，就强制 SC。\ #footnote[原论文 [30] 把 warp 视为等价于一个线程，而我们考虑更现代的 GPU 设置，其中线程可独立调度。因此我们设置的语义与其设置微妙不同。]

#tab([10.4], [时间一致性：表 10.3 例子的事件时间线。])[ #text(size: 6.9pt)[#tbl-10x4()] ]

*协议规约。* 表 10.5 与表 10.6 分别给出 L1 与 L2 控制器的详细协议规约。L1 有两个稳定状态：(I) 无效与 (V) 有效。L1 使用 GetV(t)、Write 与 WriteV(t) 请求与 L2 通信。GetV(t) 携带时间戳参数，请求把指定块以有效状态带入 L1，租约为所请求的时间长度，结束时块自无效化。Write 请求把指定值写直达 L2，而不把块带入 L1。WriteV(t) 请求用于写一个已在 L1 有效的块，携带保存其当前租约的时间戳参数。为呈现方便，我们只给出协议的高层规约（本章所有其他协议也如此），即只展示稳定状态及稳定状态之间的迁移。

状态 I 的加载导致向 L2 发送 GetV(t) 请求；收到 L2 数据后迁移到 V。状态 I 的存储导致向 L2 发送 Write 请求；收到 L2 确认（表示 L2 已写入数据）后存储完成。因为 L1 使用不写分配策略，数据不进入 L1，块状态保持 I。

回想块在全局时间超过其租约时变为无效——逻辑上由租约到期时的 V→I 迁移表示。\ #footnote[值得注意的是，实际实现中硬件不必主动检测块过期并迁移到 I 状态——块已过期可以在后续对该块的事务中懒惰发现。] 对状态 V 块的存储向 L2 发送 WriteV(t) 请求。WriteV(t) 的目的是利用如下事实：如果块由写者的 L1 私有持有，写无需在 L2 停顿；写可以简单更新 L2 以及 L1，并在租约用完之前继续在 L1 缓存该块。WriteV(t) 携带时间戳的原因是确定块是否由写者的 L1 私有持有，下面会看到。

现在描述 L2 控制器。L2 有四个稳定状态：(I) 无效，表示块既不在 L2 也不在任何 L1；(P) 私有，表示块恰在一个 L1 中；(S) 共享，表示块可能在一个或多个 L1 中；(Exp) 已过期，表示块在 L2 中，但在任何 L1 中都无效。状态 I 收到 GetV(t) 请求时，L2 从内存取块，按请求租约更新块时间戳，迁移到 P。状态 I 收到 Write 时，从内存取块，更新 L2 中的值，发回确认，迁移到 Exp（因为它在任何 L1 中都无效）。

状态 P 收到 GetV(t) 请求时，L2 响应数据；如果请求租约大于当前时间戳则延长时间戳，并迁移到 S。状态 P 收到 WriteV(t) 请求有两种情况。直接情形是私有持有该块的唯一 SM 在写它；此时 L2 可简单更新块而不停顿并回复确认。但有一个棘手边角情形：来自私有块的 WriteV(t) 消息被延迟，此时块仍私有持有，但在不同 SM！为区分两种情况，每条 WriteV(t) 消息携带该块租约的时间戳，与 L2 持有的时间戳匹配表示前一种直接情形；不匹配表示后一种情形，此时 WriteV(t) 请求停顿直到块过期，届时更新 L2 并向 L1 发回确认。另一方面，状态 S 收到的 WriteV(t) 或 Write 请求总是必须等到 L2 中块的租约到期。最后，L2 块只能在 Exp 状态被逐出，因为写必须知道要停顿多久才能强制 SWMR。

#tab([10.5], [通过时间一致性强制 SWMR：L1 控制器。])[ #text(size: 7.2pt)[#tbl-10x5()] ]
#tab([10.6], [通过时间一致性强制 SWMR：L2 控制器。])[ #text(size: 6.9pt)[#tbl-10x6()] ]

总结，我们看到时间一致性如何用带租约的读和停顿的写强制 SWMR。再结合按程序顺序呈现内存操作的处理器，时间一致性可用于强制顺序一致性（SC）。

*一致性导向的时间一致性。* 前面描述的时间一致性强制 SWMR，但代价显著：每次写未过期的共享块都需在 L2 控制器停顿。由于 L2 被所有线程共享，在 L2 停顿会间接影响所有线程，从而降低 GPU 总体吞吐率。

回想第 2.3 节讨论过两类一致性接口：不依赖一致性的与一致性导向的。不依赖一致性的一致性接口通过在写返回之前同步把写传播给其他线程来强制 SWMR。鉴于 GPU 设置中强制 SWMR 的成本，能否探索一致性导向的一致性？即，不把写同步变为对其他线程可见，而是在不违反一致性的前提下异步使它们可见？具体而言，像第 5 章 XC\ #footnote[目前假定内存模型中没有作用域。] 这样的宽松一致性模型只要求程序员通过 FENCE 指令指定的内存顺序，这样的模型允许写异步传播给其他线程。

考虑表 10.3 的消息传递例子，XC 只要求 St1 与 St2 在 St3 可见之前对 T2 可见，并不要求 St1 执行时已传播到 T2。换言之，XC 不要求 SWMR。因此，XC 允许时间一致性的一种变体：只有 FENCE 而不是写需要停顿。当写请求到达 L2 且块是共享的，L2 只需把与该块关联的时间戳回复给发起写的线程。我们称该时间为*全局写完成时间*（GWCT），因为它表示线程在命中 FENCE 时必须停顿到的时间，以确保写在全局对所有线程可见。

对映射到某 SM 的每个线程，SM 在每线程停顿时间寄存器中跟踪所返回写 GWCT 的最大值。命中 FENCE 时，把线程停顿到该时间，确保 FENCE 之前的所有写已在全局可见。

*示例。* 表 10.7 展示同一消息传递例子（表 10.3）的事件时间线，但现在考虑 FENCE 指令的效果，因为我们要强制类 XC 的宽松模型。在 time=1，St1 的写请求发给 L2。在 time=6，写在 L2 执行，无需停顿（尽管其租约 30 尚未到期）；L2 回复 GWCT=30，SM1 记入每线程停顿时间寄存器。类似地，St2 的写请求在 time=12 发出；在 time=17，写在 L2 执行，L2 回复 GWCT=20。SM1 收到 GWCT 后不更新停顿时间，因为当前值（30）更高。FENCE 指令在 time=23 执行，阻塞线程 T1 直到其停顿时间 30。在 time=31，St3 的写请求发给 L2，写在 time=36 于 L2 执行。由于 flag 的租约（35）已到期，L2 不回复 GWCT，St3 在 time=41 完成。与此同时，在 time=40，Ld1 试图从 L1 读 flag，但其租约在 time=35 已到期，因此向 L2 发出读请求，在 time=45 从 L2 读到 SET，在 time=50 完成。类似地，Ld2 的读请求在 time=51 发出，在 time=56 从 L2 读取，在 time=57 完成，返回期望值 NEW。

#tab([10.7], [一致性导向的时间一致性：表 10.3 的时间线。])[ #text(size: 6.9pt)[#tbl-10x7()] ]

*协议规约。* 一致性导向时间一致性的协议规约与不依赖一致性变体大体相似——表 10.8（L1 控制器）与表 10.9（L2 控制器）用粗体突出差异。

与 L1 控制器（表 10.8）的主要区别在于 L2 的 Write-Ack 现在携带 GWCT。因此，收到 Write-Ack 时，如果到来的 GWCT 大于当前为该线程持有的停顿时间，L1 控制器延长停顿时间。（回想命中 FENCE 时，线程停顿到停顿时间寄存器中保持的时间。）

与 L2 控制器（表 10.9）的主要区别在于 Write 请求不引起停顿；写被执行并随 Write-Ack 返回 GWCT。类似地，状态 S 的 WriteV(t) 请求也不停顿。

#tab([10.8], [一致性导向的时间一致性：L1 控制器（差异用粗体）。])[ #text(size: 7.2pt)[#tbl-10x8()] ]
#tab([10.9], [一致性导向的时间一致性：L2 控制器（差异用粗体）。])[ #text(size: 6.9pt)[#tbl-10x9()] ]

*时间一致性：总结与局限。* 我们看到时间一致性既可用于强制 SWMR，也可直接强制宽松一致性模型（如 XC）\ #footnote[时间一致性 [30] 强制 XC 的一个变体，其中写不是原子的。]。后一种方法的关键好处是消除 L2 中昂贵的停顿；写改为在命中 FENCE 时在 SM 停顿。还有更多优化可进一步减少停顿 [30]。然而，时间一致性有一些关键局限：

- 支持非包含 L2 缓存很麻烦。这是因为时间一致性要求在一个或多个 L1 中有效的块必须在 L2 有租约时间。可以有复杂变通：只要被逐出块的租约保存在某处（例如与 L2 未命中状态保持寄存器 MSHR 一起），未过期块可以从 L2 逐出 [30]。
- 需要全局时间戳。现代 GPU 面积相对较大，维护全局同步时间戳可能困难。不过近期方案展示了如何不使用全局时间戳实现时间一致性的一个变体 [25]。
- 性能可能对租约期选择敏感。租约太短增加 L1 缺失率；租约太长使写（或 FENCE）停顿更多。
- 时间一致性不能直接利用带作用域同步。例如，涉及 CTA 作用域同步的存储（直觉上）无需写入 L2——但时间一致性中每次存储都写入 L2，因为它是在写直达/不写分配 L1 缓存假设下设计的。
- 时间一致性涉及时间戳，给设计与验证过程带来复杂性（例如时间戳回绕）。

总之，虽然上述大多数局限都有变通办法，但它们确实会给已经非常规的基于时间戳的一致性协议增加复杂性。

=== 释放一致性导向的一致性

基于强大租约思想的时间一致性足够多用，既能强制不依赖一致性的一致性变体，也能强制一致性导向的变体。另一方面，涉及租约和时间戳的协议可以说很笨重。本节讨论另一种 GPGPU 一致性方法，称为释放一致性导向的一致性（release consistency-directed coherence，RCC），它直接强制释放一致性（RC）；RC 与 XC 的区别是区分 acquire 与 release，而 XC 对所有同步一视同仁。

RCC 在灵活性上作妥协，只能强制 RC 的变体。但作为减少灵活性的回报，RCC 可以说更简单，能自然利用作用域信息，并可与非包含 L2 缓存合作。下面先简要回顾 RC 内存模型，再用作用域扩展它，然后描述一个简单 RCC 协议和两个优化。每个协议都能强制带作用域和不带作用域的 RC 变体。

*释放一致性：不带作用域与带作用域变体。* 先讨论不带作用域的 RC 内存模型，再用作用域扩展。回想 RC（第 5.5.1 节引入）有特殊原子操作，只在一个方向上排序内存访问，而非 FENCE 强制的双向排序。具体而言，RC 有 release（Rel）存储和 acquire（Acq）加载，强制以下顺序：

- Acq 加载 → 加载/存储
- 加载/存储 → Rel 存储
- Rel 存储/Acq 加载 → Rel 存储/Acq 加载

考虑表 10.10 的消息传递例子。把 St2 标记为 release 确保 St1→St2；把 Ld1 标记为 acquire 确保 Ld1→Ld2 顺序。Acquire\ #footnote[Acquire 指标记 acquire 的加载，release 指标记 release 的存储。]（Ld1）读到 release（St2）写入的值。这样 release 与 acquire 同步，确保全局内存顺序中 St2→Ld1。结合所有上述顺序可推出 St1→Ld2，从而确保 Ld2 看到新值而不是 0。

#tab([10.10], [消息传递示例。不带作用域的 RC。])[ #text(size: 7.4pt)[#tbl-10x10()] ]

在不带作用域的内存模型变体中，只要 acquire 返回 release 写入的值，release 就与 acquire 同步，而不管它们所属线程是否来自相同或不同作用域。因此在上例中，无论 T1 与 T2 属于同一 CTA 还是不同 CTA，Ld2 都会看到新值。

*带作用域的 RC 模型。* 在带作用域的 RC 模型中，每个原子操作关联一个作用域。如果满足以下条件，称 release 与 acquire 同步：(1) acquire 加载返回 release 存储写入的值；(2) 每个原子操作的作用域包含执行另一个操作的线程。

例如，CTA 作用域的 release 只当执行 acquire 与 release 的两个线程属于同一 CTA 时，才与 CTA 作用域的 acquire 同步。另一方面，GPU 作用域的 release 与 GPU 作用域的 acquire 同步，而不管两个线程来自同一 CTA 还是不同 CTA（只要它们在同一个 GPU 上发出）。

#tab([10.11], [消息传递示例。带作用域的 RC。])[ #text(size: 7.4pt)[#tbl-10x11()] ]

为获得更多直觉，考虑表 10.11 的带作用域消息传递例子。Release St2 携带 GPU 作用域，而 acquire Ld1 只携带 CTA 作用域。如果 T1 与 T2 来自不同 CTA，则 acquire（Ld1）的作用域不包含 T1，因此称 release 不与 acquire 同步，意味着 r2 实际可能读到旧值 0。另一方面，如果 T1 与 T2 来自同一 CTA，r2 不能读到 0。

形式化带作用域 RC 的一种方式是采用 Shasha 与 Snir 形式化 [28] 的变体，使用偏序而不是全局内存顺序来排序冲突操作。更具体地说，并非所有冲突操作都被排序——只有相互同步的 release 与 acquire 被排序。值得注意的是 NVIDIA 采用该方法形式化其 PTX 内存一致性模型 [20]。

*释放一致性导向的一致性（RCC）。* 本节介绍一种直接强制 RC 而不是强制 SWMR 的协议。具体而言，协议不急切地把写传播到其他线程——即不强制 SWMR。写改为在 release 时写入 L2，并在另一个线程于 acquire 时自无效化 L1 并从 L2 拉入新值时对其可见。

下面假定写回/写分配 L1 缓存，且暂时忽略作用域，假定同步发生在来自两个不同 CTA 的线程之间。稍后描述 RCC 如何高效处理 CTA 内同步。RCC 主要步骤如下：

- 未标记 acquire 或 release 的加载和存储，行为像写回/写分配 L1 缓存中的普通加载和存储。
- 标记为 release 的存储执行时，L1 中除该 release 所写块之外的所有脏块都写入 L2；随后 release 所写块写入 L2，从而确保 加载/存储 → Rel 存储。
- 标记为 acquire 的加载从 L2 读该块的新副本；随后 L1 中除 acquire 所读块之外的所有有效块自无效化，从而确保 Acq 加载 → 加载/存储。

#tab([10.12], [RCC：L1 控制器。])[ #text(size: 6.8pt)[#tbl-10x12()] ]
#tab([10.13], [RCC：L2 控制器。])[ #text(size: 7.2pt)[#tbl-10x13()] ]

*示例。* 考虑表 10.10 的消息传递例子，假定 T1 与 T2 来自不同 CTA，映射到两个不同 SM（SM1 与 SM2）。初始假定包含 data1 与 flag 的缓存块缓存在 SM1 与 SM2 的 L1 中。表 10.14 图示事件时间线。在 time=t1，执行 St1，导致 NEW 写入缓存在 SM1 的 L1 中的 data1。在 time=t2，St2（标记 release）使 SM1 的 L1 中所有脏块写入 L2。因此 data1 在 time=t3 写入 L2。随后在 time=t4 执行 release 写，导致 SET 写入缓存在 SM1 的 L1 中的 flag，随后在 time=t5 写回 L2。在 time=t7，Ld1（标记 acquire）发出对 flag 的读，导致从 L2 读 flag=SET。在 time=t9 收到值时，SM2 的 L1 中除 acquire 所读块之外的所有有效块自无效化。于是 data1 自无效化。在 time=t10，Ld2 导致向 L2 发送对 data1 的读请求，读到最新值 NEW。

#tab([10.14], [RCC：事件时间线（针对表 10.10）。])[ #text(size: 6.9pt)[#tbl-10x14()] ]

*利用作用域。* 如果所有原子操作都是 GPU 作用域，上述协议原样适用，因为协议已经在 release 时把所有脏数据推送到 L2（对应 GPU 作用域的缓存级别），并在 acquire 时从 L2 拉取数据。值得注意的是，RCC 协议可以利用 CTA 作用域：CTA 作用域的 release 无需把脏块写回 L2；CTA 作用域的 acquire 无需自无效化 L1 中任何有效块。

*协议规约。* 表 10.12 与表 10.13 分别给出 L1 与 L2 控制器的详细规约。有两个稳定状态：(I) 无效与 V(有效)。假定块内每个字节标记脏位；若任何字节标脏，则整个块也标脏。L1 使用 GetV 与 Write-back 请求与 L2 通信。GetV 请求把指定块以 Valid 状态带入 L1。与时间一致性使用的 GetV(t) 不同，GetV 不带时间戳参数；通过 GetV 带入 L1 的块在 acquire 时自无效化。Write-back 请求把指定块内的脏字节从 L1 复制到 L2，而不从 L1 逐出该块。

表 10.12 展示 L1 控制器。CTA 作用域的 release 与 acquire 行为像写回/写分配缓存中的普通存储与加载。如果 release 与 acquire 是 GPU 作用域（或 release 与 acquire 不携带作用域信息），协议必须在 release 时写回所有脏块，在 acquire 时自无效化所有有效块。在 acquire 上自无效化块之前，若有脏块，则先写入 L2 以确保其值不丢失（也可以把脏块写回推迟到下一个 release）。

最后值得注意的是，协议不依赖缓存包含。确实，如表 10.13 所示，有效 L2 块可以被静默逐出而不通知 L1，因为 L2 不持有任何关键元数据（如共享者或所有权信息）。

*总结。* 总之，RCC 是直接强制 RC 的简单协议。因为 L2 不持有任何协议元数据，它不要求 L2 包含，并允许 L2 块静默逐出。协议可以利用作用域信息——具体而言，如果 release 与 acquire 是 CTA 作用域，它不需要昂贵写回或自无效化。另一方面，没有作用域知识时，CTA 内同步低效：RCC 必须保守假定 release 与 acquire 是 GPU 作用域，即使同步在一个 CTA 内也要从 L1 写回/自无效化数据。

*利用所有权：RCC-O。* release（导致所有脏行写回 L2）和 acquire（导致所有有效行自无效化）在上述简单协议中是昂贵操作。降低 release 与 acquire 成本的一种方法是跟踪所有权 [13, 16]，使被拥有块在 acquire 时无需自无效化，在 release 时无需写回。

关键思想是增加 O（拥有，Owned）状态——每次存储在后续 release 之前必须获得 L1 缓存行的所有权。对每个块，L2 维护所有者，即拥有该块的 L1 标识。收到所有权请求时，L2 先降级先前所有者（若有），使先前所有者把脏数据写回 L2。把当前数据发送给新所有者后，L2 改变所有权。因为处于 O 的块意味着没有远程写者，acquire 时无需自无效化 owned 块；因为 L2 跟踪所有者，release 时无需写回 owned 块。

所有权跟踪还有另一个好处：即使没有作用域信息，所有权跟踪也有助于降低 CTA 内 acquire 成本。考虑表 10.10 的消息传递例子，现在假定线程 T1 与 T2 属于同一 CTA。没有作用域信息时，回想 RCC 必须保守对待 release 与 acquire，在 release 时写回所有脏数据，在 acquire 时自无效化所有有效块。使用 RCC-O 时，release 仍须保守对待；release 之前的所有存储仍须获得所有权。如果 acquire 的块处于 Owned 状态，意味着相应 release 必来自同一 CTA 内的线程。因此，acquire 可像 CTA 作用域 acquire 一样处理，无需自无效化有效块。

#tab([10.15], [RCC-O：L1 控制器。在不带作用域版本中 scope=GPU。])[ #text(size: 6.8pt)[#tbl-10x15()] ]
#tab([10.16], [RCC-O：L2 控制器。])[ #text(size: 6.8pt)[#tbl-10x16()] ]

*协议规约。* 表 10.15 与表 10.16 分别给出 L1 与 L2 控制器的详细规约。主要变化是增加 O 状态。状态 V（或 I）中的每次存储都必须联系 L2 控制器请求所有权。获得所有权后，对该行的后续存储可简单更新 L1 中的行而不联系 L2。因此，处于 O 状态的块在 L2 可能过时。因此当 L2 收到对已处于 O 状态行的所有权请求时，L2 先请求先前所有者写回块，把最新数据发送给当前请求者，然后改变所有权。

命中 release（CTA 作用域、GPU 作用域或不带作用域）时，无需把脏数据从 L1 写回 L2；协议只要求先前所有存储已获得所有权。命中 acquire（GPU 作用域或不带作用域）时，只需自无效化非 owned 的有效块。如果 acquire 是 CTA 作用域，或者 acquire 的块已 owned，则意味着同步是 CTA 内的，因此无需自无效化。

最后，因为协议依赖 L2 维护所有权信息，处于 O 状态的 L2 块不能静默逐出；它必须首先降级当前所有者，请求其写回该块。

*总结。* 通过跟踪所有权，RCC-O 比 RCC 减少自无效化次数。没有作用域时，所有权跟踪还能检测 CTA 内 acquire，从而在此类情形中免去自无效化。然而，CTA 内 release 仍被保守对待——对先前未拥有块的每次存储在后续 release 前仍要获得所有权。最后，RCC-O 不允许状态 O 的块从 L2 静默逐出；必须先降级当前所有者。

*惰性释放一致性导向的一致性：LRCC。* 没有作用域信息时，RCC 对 release 与 acquire 都保守。RCC-O 中可检测并高效处理 CTA 内 acquire，但 release 仍被保守对待。

能否也高效处理 CTA 内 release？惰性释放一致性导向的一致性（LRCC）使之成为可能。在 LRCC 中，普通存储不获得所有权；只有 release 存储代表其程序顺序之前的存储获得所有权。当被 release 的块后来被 acquire 时，acquire 时块的状态决定一致性动作。

如果块由 acquiring 线程的 L1 拥有，意味着同步是 CTA 内的，因此无需自无效化。如果块由远程 L1 拥有，意味着同步是跨 CTA 的；此时先写回该远程 L1 中的脏缓存块，并自无效化 acquiring L1 中的有效块。因此，通过把一致性动作推迟到 acquire，LRCC 能非常高效地处理 CTA 内同步。

*示例：跨 CTA 同步。* 考虑表 10.10 的消息传递例子，假定线程 T1 与 T2 属于不同 CTA。初始假定包含 data1 与 flag 的缓存块缓存在 SM1 与 SM2 的 L1 中。表 10.17 图示事件时间线。在 time=t1，执行 St1，把 NEW 写入缓存在 SM1 的 L1 中的 data1，而不获得所有权。在 time=t2，执行 St2（标记 release），导致向 L2 发送对 flag 的所有权请求。flag 此前未被任何 SM 拥有，L2 通过简单把 owner 设为 SM1 并响应 SM1 来授予所有权。收到响应后，SET 写入 SM1 的 L1 中的 flag，St2 在 time=t4 完成。在 time=t5，执行 Ld1（标记 acquire），导致向 L2 发送对 flag 的读请求。在 L2，包含 flag 的块被发现由 SM1 的 L1 拥有，因此 L2 请求 SM1 的 L1 写回 flag。在 time=t7 收到该请求时，SM1 的 L1 先写回所有脏的非 owned 块（包括 data1=NEW）；然后在 time=t9 写回 flag=SET。在 time=t10，L2 收到 flag，本地写入并把值转发给 SM2。在 time=t11，SM2 收到 flag=SET，Ld1 完成。最后在 time=t12，Ld2 导致向 L2 发送对 data1 的读请求，读到最新值 NEW。

*示例：CTA 内同步。* 考虑表 10.10 的消息传递例子，现在假定线程 T1 与 T2 属于同一 CTA，因而映射到同一 SM（SM1）。表 10.18 图示事件时间线。在 time=t1，执行 St1，把 NEW 写入缓存在 L1 中的 data1。在 time=t2，执行 St2（标记 release），导致向 L2 发送对 flag 的所有权请求。获得所有权后，SET 写入缓存在 L1 中的 flag。在 time=t5，执行 Ld1（标记 acquire）。因为 flag 由 SM1 拥有，无需自无效化，直接从 L1 读 flag=SET。在 time=t6，执行 Ld2，从 L1 读 data1=NEW。

#tab([10.17], [LRCC：事件时间线（针对表 10.10），跨 CTA 同步。])[ #text(size: 6.8pt)[#tbl-10x17()] ]
#tab([10.18], [LRCC：事件时间线（针对表 10.10），CTA 内同步。])[ #text(size: 7pt)[#tbl-10x18()] ]

*协议规约。* 表 10.19 给出 L1 控制器的详细规约。L2 控制器与 RCC-O（表 10.16）相同。与 RCC-O 不同，并非所有存储都获得所有权；只有不带作用域/GPU 作用域的 release 获得所有权。与 RCC-O 一样，CTA 作用域 acquire 或对 L1 已拥有块的 acquire 意味着 CTA 内同步，因此无需自无效化。相反，GPU 作用域/不带作用域 acquire 对 L1 未拥有的块意味着跨 CTA 同步，需要自无效化。具体而言，向 L2 发送 GetV 请求以获得 acquire 块的最新值（如果在 L2 所请求块由不同 L1 拥有，L2 使该 L1 在写回所请求块之前写回所有脏的非 owned 块）。然后除 acquire 刚读块之外的所有有效非 owned L1 块自无效化。在块自无效化之前，若有非 owned 脏块，则先写回 L2 以确保其值不丢失（也可以推迟到下一个 release）。最后，与 RCC-O 一样，LRCC 依赖 L2 维护所有权信息；因此处于 O 状态的 L2 块不能静默逐出；必须降级当前所有者，请求其不仅写回该块，还写回该 L1 中其他非 owned 脏块。

#tab([10.19], [LRCC：L1 控制器。在不带作用域版本中 scope 设为 GPU。])[ #text(size: 6.5pt)[#tbl-10x19()] ]

*总结。* 通过把一致性动作推迟到 acquire，LRCC 即使没有作用域信息也能检测并高效处理 CTA 内同步。LRCC 不允许状态 O 块从 L2 静默逐出，但影响仅限于同步对象，因为只有 release 存储获得所有权。

*释放一致性导向的一致性：总结。* 本节讨论了三种释放一致性导向的一致性变体，可用于强制带作用域和不带作用域的释放一致性。所有变体都能利用作用域知识，而 LRCC 即使没有作用域也能高效处理 CTA 内同步。

既然 LRCC 即使没有作用域也能高效处理同步，能否去掉带作用域内存一致性模型？我们认为不能完全去掉。惰性虽然在 CTA 内同步时有助于避免浪费写回，却使跨 CTA acquire 更慢，因为惰性迫使释放线程 L1 的所有写回都处于 acquire 的关键路径上。在两个设备之间（例如 CPU 与 GPU 之间）同步时，这种影响更明显。

因此，GPU 与异构内存模型是否必须包含作用域，是一个复杂的可编程性与性能权衡。

== 不止 GPU 的异构性

本节考虑如何在由 CPU、GPU 和其他加速器组成的多个多核设备间暴露全局共享内存接口。

该问题之所以具有挑战性，是因为每个设备可能保证不同的一致性模型，并通过不同的一致性协议强制。例如，CPU 可能选择强制相对较强的一致性模型如 TSO，使用强制 SWMR 的不依赖一致性协议；GPU 可能选择强制带作用域 RC，采用一致性导向的惰性释放一致性协议。

当两个或多个具有不同一致性模型的设备集成时，异构设备最终的一致性模型是什么？如何编程？如何集成两个设备的一致性协议？这些问题大多正被学术界与工业界积极研究。下面尝试更好理解这些问题并勾勒设计空间。

=== 异构一致性模型

先理解组合两个不同一致性模型的语义。假定两个组件多核设备 A 与 B 集成以共享内存——最终的一致性模型是什么？

看似直接的答案是声明两个内存模型中较弱者为整体模型。然而如第 5.8.1 节所见，如果两个内存模型不可比，这个简单方案不成立。即使一个模型包含另一个，也可能有更高效的方案。

例如，假定多核 A 强制 SC，多核 B 满足 TSO，由 A 与 B 组成的异构多核如何行为？图 10.2 给出异构多核处理器的操作模型。直觉上，来自 A 的线程的操作应满足 A 的内存排序规则（本例为 SC），来自 B 的操作应满足 B 的内存模型排序规则（TSO）。

#fig([10.2], [异构体系结构的语义：核 C1 与 C2 支持 SC，而 C3 与 C4 支持 TSO。])[
  #canvas({
    import draw: *
    for (x, lab, sub) in ((1.4, [C1], [SC]), (3.0, [C2], [SC]), (5.6, [C3], [TSO]), (7.2, [C4], [TSO])) {
      circle((x, 4.9), radius: 0.42, fill: white, stroke: 0.5pt + luma(90))
      content((x, 4.9), anchor: "center", text(size: 7pt, lab))
      content((x, 4.35), anchor: "center", text(size: 6.2pt)[#sub])
    }
    content((4.3, 4.95), anchor: "center", text(size: 9pt)[…])
    line((2.2, 4.45), (2.2, 3.75), mark: (end: "stealth"), stroke: 0.5pt)
    line((3.8, 3.75), (3.8, 4.45), mark: (end: "stealth"), stroke: 0.5pt)
    content((1.8, 4.1), anchor: "east", text(size: 6.2pt)[加载])
    content((4.2, 4.1), anchor: "west", text(size: 6.2pt)[加载])
    content((0.9, 3.6), anchor: "east", text(size: 6.2pt)[存储])
    content((5.1, 3.6), anchor: "west", text(size: 6.2pt)[存储])
    arc((4.3, 3.0), start: 180deg, stop: 0deg, radius: 2.3, stroke: 0.6pt)
    content((4.3, 3.1), anchor: "center", text(size: 7pt)[开关])
    line((4.3, 2.85), (4.3, 2.35), stroke: 0.5pt)
    rect((1.2, 1.35), (7.4, 2.2), fill: white, stroke: 0.5pt + luma(90))
    content((4.3, 1.78), anchor: "center", text(size: 7.4pt)[内存])
  })
]

考虑表 10.20 的 Dekker 例子。Ld1 与 Ld2 是否可能都读到零？确实可能，因为 TSO 不强制 St2→Ld2 顺序。如表 10.21 所示，一旦在 St2 与 Ld2 之间插入 FENCE，就不可能了，因为 FENCE 强制 St2→Ld2。注意 St1 与 Ld1 之间不需要 FENCE，因为 SC 已经强制 St1→Ld1。

因此，由具有不同一致性模型的组件多核组合而成的异构共享内存体系结构，产生一种复合一致性模型：来自每个组件的内存操作满足该组件的内存排序规则。虽然这一概念看似直观，但据我们所知尚未形式化。

#tab([10.20], [Dekker 例子。组合的 SC + TSO 内存模型。线程 T1 映射到 SC 核，T2 映射到 TSO 核。])[ #text(size: 7.4pt)[#tbl-10x20()] ]
#tab([10.21], [在 TSO 侧插入 FENCE 的 Dekker 例子。组合的 SC + TSO 内存模型。])[ #text(size: 7.4pt)[#tbl-10x21()] ]

*使用异构一致性模型编程。* 如何为并非所有设备都支持同一一致性模型的异构共享内存体系结构编程？如上所述，一种方法直接面向复合一致性模型；但可以想象，使用复合内存模型编程很快会变得棘手，尤其涉及非常不同的内存一致性模型时。

更有前景的方法是使用 HSA 或 OpenCL 等语言，配以形式化规约的（带作用域）同步原语。回想 C11 是基于无数据竞争程序顺序一致性（“面向 DRF 的 SC”）的语言模型（第 5.4 节）。HSA 与 OpenCL 用作用域扩展了面向 DRF 的 SC 范式，称为面向无异构竞争程序的顺序一致性（SC for HRF）[15]。

HRF 概念上类似于上一节引入的带作用域 RC 模型，但有几个区别。第一，HRF 在语言层，而带作用域 RC 模型在虚拟 ISA 层。第二，HRF 不为有竞争的程序提供语义，而带作用域 RC 模型为此类代码提供语义。因此 HRF 与带作用域 RC 的关系类似于基于 DRF 的语言模型与 RC 的关系。

HRF 有两个变体：HRF-direct 与 HRF-indirect。HRF-direct 中，两个线程只有在其同步操作（release 与 acquire）具有完全相同作用域时才能同步。HRF-indirect 则允许使用不同作用域进行传递同步。例如，在 HRF-indirect 中，若线程 T1 用作用域 S1 与 T2 同步，随后 T2 用作用域 S2 与 T3 同步，则称 T1 与 T3 传递同步。HRF-direct 不允许这种传递性，可能对程序员有约束。值得注意的是，带作用域 RC 模型像 HRF-indirect 一样允许传递同步。

语言级带作用域同步原语被映射到硬件指令；每个具有唯一硬件一致性模型的设备有单独映射。Lustig 等人 [21] 提供称为 ArMOR 的框架，根据精确规约不同内存一致性模型的方式算法化推导正确映射。

使用异构性的第三种方法是以某个组件硬件内存一致性模型编程，同时给运行在其他每个组件中的代码插入 FENCE 及其他指令，确保它们与所选内存模型兼容。同样，ArMOR 框架可用于在内存一致性模型之间转换。

=== 异构一致性协议

考虑两个多核设备 A 与 B，每个设备遵循不同的一致性模型，通过不同的一致性协议强制。如图 10.3 所示，每个设备有本地一致性协议保持其本地 L1 一致。如何把两个设备集成为一个异构共享内存机器？特别是如何正确地把两个一致性协议缝合在一起？正确性取决于异构机器是否满足复合一致性模型，即来自每个设备的内存操作必须满足该设备一致性模型的内存排序规则。

我们先讨论层次化一致性，即通过更高层设备间一致性协议缝合两个设备内一致性协议；再讨论粗粒度一致性跟踪如何帮助减轻多芯片 CPU-GPU 系统使用层次化一致性时的带宽需求；最后以 CPU-GPU 一致性的简单方法收尾：CPU 缓存的块不在 GPU 中缓存。

*异构一致性的层次化方法。* 回想第 9.1.6 节引入层次化一致性以集成两个分离但同构的一致性协议。同一思想也可扩展到支持异构一致性。

更具体地说，层次化一致性如下工作：本地一致性控制器收到一致性请求后，尝试在设备内部本地满足请求。无法完全本地满足的请求（例如 GetM 请求有其他设备中的共享者）被转发给全局一致性控制器，后者再转发给另一个设备的本地一致性控制器。服务转发请求后，该本地控制器向全局一致性控制器响应，后者再把响应转发给请求者。

#fig([10.3], [通过层次化一致性把两个或多个设备集成为一个异构机器：通过全局一致性协议把两个本地一致性协议组合起来。])[
  #canvas({
    import draw: *
    for (x, lab) in ((0.5, [设备 A]), (7.4, [设备 B])) {
      rect((x, 1.55), (x + 6.0, 6.55), fill: luma(238), stroke: 0.5pt + luma(120))
      content((x + 3.0, 6.25), anchor: "center", text(size: 7.6pt, weight: "bold", lab))
      for dx in (1.0, 4.2) {
        circle((x + dx, 5.55), radius: 0.36, fill: white, stroke: 0.5pt + luma(90))
        content((x + dx, 5.55), anchor: "center", text(size: 6.6pt)[核])
        rect((x + dx - 0.52, 4.55), (x + dx + 0.52, 5.0), fill: white, stroke: 0.5pt + luma(90))
        content((x + dx, 4.78), anchor: "center", text(size: 6.2pt)[L1])
      }
      content((x + 2.6, 5.6), anchor: "center", text(size: 8pt)[…])
      rect((x + 0.6, 3.3), (x + 2.4, 3.9), fill: white, stroke: 0.5pt + luma(90))
      content((x + 1.5, 3.6), anchor: "center", text(size: 6.8pt)[L2])
      rect((x + 3.0, 3.3), (x + 5.4, 3.9), fill: white, stroke: 0.5pt + luma(90))
      content((x + 4.2, 3.6), anchor: "center", text(size: 6.5pt, align(center)[本地一致性\ 控制器 #if x < 1 [A] else [B]]))
      rect((x + 0.6, 2.3), (x + 5.4, 2.85), fill: luma(245), stroke: 0.5pt + luma(110))
      content((x + 3.0, 2.57), anchor: "center", text(size: 6.8pt)[垫片（Shim）])
    }
    rect((0.5, 0.85), (13.4, 1.45), fill: luma(232), stroke: 0.5pt + luma(110))
    content((6.95, 1.15), anchor: "center", text(size: 7.2pt)[全局一致性控制器 + 可选 LLC])
    rect((4.2, 0.1), (9.6, 0.65), fill: luma(240), stroke: 0.5pt + luma(110))
    content((6.9, 0.37), anchor: "center", text(size: 7.2pt)[内存])
    line((3.0, 2.25), (3.0, 1.5), stroke: 0.5pt)
    line((10.0, 2.25), (10.0, 1.5), stroke: 0.5pt)
  })
]

为使这一切可行：

- 全局控制器接口必须足够丰富，能处理设备本地控制器发起的一致性请求；并且
- 每个本地控制器必须用垫片（shim）扩展，垫片不仅是本地与全局一致性控制器接口之间的翻译器，还选择合适的全局一致性请求并恰当解释全局一致性响应。

为更好理解全局一致性接口必须是什么样、垫片的任务是什么，考虑以下场景。

*场景 1：不依赖一致性 + 不依赖一致性。* 假定想把多核 CPU 与类 CPU 加速器连接。假定两个设备都采用不依赖一致性、强制 SWMR 的一致性协议，但两个设备采用的协议不同：CPU 用目录协议，加速器用总线监听。又假定两个协议通过带粗粒度共享者列表的全局目录协议缝合，维护缓存块是否存在于一个或多个设备中。

现在假定 CPU 核向一个在 CPU 与加速器之间全局共享的块执行存储。如图 10.4 所示，CPU 核 1 向本地目录发送 Upg(rade) 请求，本地目录不仅要使 CPU 内共享者失效，还要 2 向全局目录发送 Upg 请求以使加速器中的共享者失效。全局目录收到 Upg 后，3 必须把 Inv(alidation) 请求转发给加速器的本地监听控制器。本地监听控制器必须把该 Inv 请求解释为 GetM，因为在监听协议中 GetM 是使共享者失效的请求。4 本地监听控制器随后在本地总线上发出 GetM 使共享者失效，5 数据返回，6、7、8 确认逐级返回。

#fig([10.4], [缝合两个不依赖一致性协议：CPU 核存储的一致性事务。])[
  #canvas({
    import draw: *
    let xs = (1.3, 4.2, 6.8, 9.4, 11.8)
    let labs = ([CPU 核], [本地目录], [全局目录], [本地监听控制器], [加速器核])
    for (i, x) in xs.enumerate() {
      rect((x - 0.8, 2.6), (x + 0.8, 3.45), fill: white, stroke: 0.5pt + luma(90))
      content((x, 3.02), anchor: "center", text(size: 5.8pt, labs.at(i)))
    }
    let steps = ("1. Upg", "2. Upg", "3. Inv", "4. GetM", "5. Data", "6. Ack", "7. Ack", "8. Ack")
    for i in range(0, 4) {
      line((xs.at(i) + 0.8, 3.85), (xs.at(i + 1) - 0.8, 3.85), mark: (end: "stealth"), stroke: 0.45pt)
      content(((xs.at(i) + xs.at(i + 1)) / 2, 4.1), anchor: "center", text(size: 5.6pt, steps.at(i)))
    }
    for i in range(0, 4) {
      let j = 7 - i
      line((xs.at(i + 1) - 0.8, 2.2), (xs.at(i) + 0.8, 2.2), mark: (end: "stealth"), stroke: 0.45pt)
      content(((xs.at(i) + xs.at(i + 1)) / 2, 1.95), anchor: "center", text(size: 5.6pt, steps.at(j)))
    }
  })
]

因此，缝合不依赖一致性协议时，全局一致性控制器接口必须能处理类似第 6 章表 6.4 的请求与响应。此外，垫片必须按全局控制器接口向全局控制器发请求，并按本地控制器接口解释全局控制器转发的请求与响应。例如，监听控制器必须把来自全局目录的 Inv 请求解释为 GetM。

*场景 2：一致性导向 + 一致性导向。* 假定想通过作为全局一致性控制器的共享 LLC 把一个 GPU 与另一个类 GPU 加速器连接。假定 GPU 与加速器都用释放一致性导向一致性协议的变体强制不带作用域释放一致性：GPU 采用 LRCC，加速器采用 RCC。

考虑表 10.10 的消息传递例子，假定 T1 在 GPU 上，T2 在加速器上。假定 St1 与 St2 已执行，包含 flag 与 data 的缓存行位于 GPU 的某个 L1 中，flag 处于 O(wned) 状态。图 10.5 展示当加速器中的 T2 执行 acquire Ld1 时必须生成的一致性事务序列。1 加速器向本地 L2 控制器发送对 flag 的 GetV 请求。因加速器本地 L2 没有包含 flag 的块，2 其垫片必须把 GetV 转发给全局 LLC 控制器。全局 LLC 控制器发现 flag 由 GPU 拥有，3 必须向 GPU 本地 L2 控制器发送请求，要求写回所有脏块。GPU L2 控制器 4 把该请求转发给拥有该块的 GPU L1。5 GPU L1 控制器随后把所有脏块（包括 flag 与 data）写回 GPU L2。6 GPU L2 必须把脏块写回 LLC，它现在是一致性点。然后 7 全局 LLC 控制器向加速器 L2 控制器响应包含 flag 的块；8 加速器 L2 向请求者响应，完成请求。

#fig([10.5], [缝合两个一致性导向协议。])[
  #canvas({
    import draw: *
    let xs = (1.3, 4.2, 6.8, 9.4, 11.8)
    let labs = ([加速器核 (T2)], [L2（加速器）], [全局 LLC], [L2（GPU）], [L1（GPU）])
    for (i, x) in xs.enumerate() {
      rect((x - 0.85, 2.6), (x + 0.85, 3.45), fill: white, stroke: 0.5pt + luma(90))
      content((x, 3.02), anchor: "center", text(size: 5.4pt, labs.at(i)))
    }
    let steps = ("1. GetV(flag)", "2. GetV(flag)", "3. Req-Write-back", "4. Req-Write-back", "5. Write-back", "6. Write-back", "7. Data(flag)", "8. Data(flag)")
    for i in range(0, 4) {
      line((xs.at(i) + 0.85, 3.85), (xs.at(i + 1) - 0.85, 3.85), mark: (end: "stealth"), stroke: 0.45pt)
      content(((xs.at(i) + xs.at(i + 1)) / 2, 4.1), anchor: "center", text(size: 5.2pt, steps.at(i)))
    }
    for i in range(0, 4) {
      let j = 7 - i
      line((xs.at(i + 1) - 0.85, 2.2), (xs.at(i) + 0.85, 2.2), mark: (end: "stealth"), stroke: 0.45pt)
      content(((xs.at(i) + xs.at(i + 1)) / 2, 1.95), anchor: "center", text(size: 5.2pt, steps.at(j)))
    }
  })
]

因此，就缝合一致性导向协议而言，全局 LLC 控制器充当一致性点；垫片必须把请求（例如写回）转发给 LLC。

*场景 3：不依赖一致性 + 一致性导向。* 假定想把 CPU 与 GPU 连接。假定 CPU 用不依赖一致性的 MSI 目录协议强制 SC；GPU 用一致性导向的 LRCC 协议强制不带作用域 RC。又假定通过嵌入全局共享 LLC 的全局目录连接二者（图 10.3）。两个一致性协议应如何缝合？

考虑表 10.22 的消息传递例子，假定 T1 来自 CPU，T2 来自 GPU。初始假定 data 与 flag 都缓存在 GPU 以及 CPU 的 L1 中，初值为 0。

#tab([10.22], [T1 来自 CPU，遵循 SC；T2 来自 GPU，遵循不带作用域 RC。])[ #text(size: 7.4pt)[#tbl-10x22()] ]

当 CPU 执行 St1 时，如图 10.6 所示，它会 1 向本地目录控制器发送对 data1 的 Upg 请求，后者 2 必须把请求转发给全局目录。重要的是，尽管 GPU 缓存了 data1，全局目录无需把 Upg 转发给 GPU。这是因为 GPU 上的 LRCC 协议不要求写时使共享者失效，因为共享者在 acquire 时自无效化。因此全局目录 3 可简单响应 Ack。当 CPU 执行 release（St2）时，必须产生类似的一致性事务序列。

#fig([10.6], [缝合不依赖一致性与一致性导向协议：CPU 执行 St1 的一致性事务。])[
  #canvas({
    import draw: *
    let xs = (1.6, 5.0, 8.4)
    let labs = ([CPU 核 (T1)], [本地目录], [全局目录])
    for (i, x) in xs.enumerate() {
      rect((x - 1.0, 2.6), (x + 1.0, 3.45), fill: white, stroke: 0.5pt + luma(90))
      content((x, 3.02), anchor: "center", text(size: 6.4pt, labs.at(i)))
    }
    line((xs.at(0) + 1.0, 3.9), (xs.at(1) - 1.0, 3.9), mark: (end: "stealth"), stroke: 0.5pt)
    content((3.3, 4.15), anchor: "center", text(size: 6.2pt)[1. Upg (data1)])
    line((xs.at(1) + 1.0, 3.9), (xs.at(2) - 1.0, 3.9), mark: (end: "stealth"), stroke: 0.5pt)
    content((6.7, 4.15), anchor: "center", text(size: 6.2pt)[2. Upg (data1)])
    line((xs.at(2) - 1.0, 2.2), (xs.at(1) + 1.0, 2.2), mark: (end: "stealth"), stroke: 0.5pt)
    content((6.7, 1.95), anchor: "center", text(size: 6.2pt)[3. Ack])
    line((xs.at(1) - 1.0, 2.2), (xs.at(0) + 1.0, 2.2), mark: (end: "stealth"), stroke: 0.5pt)
    content((3.3, 1.95), anchor: "center", text(size: 6.2pt)[4. Ack])
  })
]

当 GPU 中的 T2 执行 acquire Ld1 时，如图 10.7 所示，它会 1 向 GPU L2 控制器发送对 flag 的 GetV，后者 2 必须把请求转发给全局 LLC/目录。全局目录发现包含 flag 的块在 CPU 中处于 M(odified) 状态，3 必须向 CPU 目录发送 Fwd-GetS 请求；4 CPU 目录必须把请求转发给以状态 M 包含该块的 CPU L1；5 CPU L1 随后响应包含 flag 的块，最终必须转发给请求者。

#fig([10.7], [缝合不依赖一致性与一致性导向协议：GPU 执行 Acquire Ld1 的一致性事务。])[
  #canvas({
    import draw: *
    let xs = (1.3, 4.2, 6.8, 9.4, 11.8)
    let labs = ([GPU 核 (T2)], [L2（GPU）], [全局 LLC], [目录（CPU）], [L1（CPU）])
    for (i, x) in xs.enumerate() {
      rect((x - 0.85, 2.6), (x + 0.85, 3.45), fill: white, stroke: 0.5pt + luma(90))
      content((x, 3.02), anchor: "center", text(size: 5.4pt, labs.at(i)))
    }
    let top = ("1. GetV(flag)", "2. GetV(flag)", "3. Fwd-GetS(flag)", "4. Fwd-GetS(flag)")
    let bot = ("5. Data", "6. Data", "7. Data", "8. Data")
    for i in range(0, 4) {
      line((xs.at(i) + 0.85, 3.85), (xs.at(i + 1) - 0.85, 3.85), mark: (end: "stealth"), stroke: 0.45pt)
      content(((xs.at(i) + xs.at(i + 1)) / 2, 4.1), anchor: "center", text(size: 5.2pt, top.at(i)))
    }
    for i in range(0, 4) {
      line((xs.at(i + 1) - 0.85, 2.2), (xs.at(i) + 0.85, 2.2), mark: (end: "stealth"), stroke: 0.45pt)
      content(((xs.at(i) + xs.at(i + 1)) / 2, 1.95), anchor: "center", text(size: 5.2pt, bot.at(i)))
    }
  })
]

再考虑同一消息传递例子，现在假定 T1 在 GPU 上，T2 在 CPU 上，如表 10.23 所示。当 GPU 执行 St1 时，它只把 data1 写入本地 L1。

#tab([10.23], [T1 来自 GPU，遵循不带作用域 RC；T2 来自 CPU，遵循 SC。])[ #text(size: 7.4pt)[#tbl-10x23()] ]

当 GPU 执行 release St2 时，如图 10.8 所示，GPU 会 1 向 GPU L2 控制器发出对 flag 的 GetO 请求，后者 2 必须转发给全局目录。因为 flag 缓存在 CPU 中，全局目录 3 必须向 CPU 本地目录控制器转发 Inv 请求，后者 6 在使 flag 的缓存副本失效后响应。

#fig([10.8], [缝合一致性导向与不依赖一致性协议：GPU 执行 St1 的一致性事务。])[
  #canvas({
    import draw: *
    let xs = (1.3, 4.2, 6.8, 9.4, 11.8)
    let labs = ([GPU 核 (T1)], [L2（GPU）], [全局 LLC], [目录（CPU）], [L1（CPU）])
    for (i, x) in xs.enumerate() {
      rect((x - 0.85, 2.6), (x + 0.85, 3.45), fill: white, stroke: 0.5pt + luma(90))
      content((x, 3.02), anchor: "center", text(size: 5.4pt, labs.at(i)))
    }
    let top = ("1. GetO(flag)", "2. GetO", "3. Inv", "4. Inv")
    let bot = ("5. Ack", "6. Ack", "7. Data(flag)", "8. Data(flag)")
    for i in range(0, 4) {
      line((xs.at(i) + 0.85, 3.85), (xs.at(i + 1) - 0.85, 3.85), mark: (end: "stealth"), stroke: 0.45pt)
      content(((xs.at(i) + xs.at(i + 1)) / 2, 4.1), anchor: "center", text(size: 5.2pt, top.at(i)))
    }
    for i in range(0, 4) {
      line((xs.at(i + 1) - 0.85, 2.2), (xs.at(i) + 0.85, 2.2), mark: (end: "stealth"), stroke: 0.45pt)
      content(((xs.at(i) + xs.at(i + 1)) / 2, 1.95), anchor: "center", text(size: 5.2pt, bot.at(i)))
    }
  })
]

当 CPU 执行 Ld1 时，如图 10.9 所示，1 向本地目录控制器发送对 flag 的 GetS 请求，后者 2 必须转发给全局 LLC/目录控制器。全局目录控制器发现包含 flag 的块由 GPU 拥有，3 必须向 GPU 本地 L2 控制器发送请求，要求写回所有脏块。GPU L2 控制器必须依次 4 向该 L1 请求写回所有脏块。GPU L1 控制器收到请求后，5 把其脏块（包括 data1 与 flag）写回 GPU L2 控制器；GPU L2 控制器必须依次 6 把这些块写回全局目录/LLC。当 data1 的写回到达全局目录/LLC 时，LLC 发现该块在 CPU 中有共享者，必须 7 向 CPU 本地目录转发对 data1 的 Inv 请求，后者 8 使 data1 的 L1 缓存副本失效并响应确认。当 flag 的写回到达全局目录/LLC 时，它必须 9 把值转发给 CPU 的 L2，后者 10 转发给 L1，从而完成 Ld1 请求。因为 data1 现在在 CPU L1 中无效，当 CPU 执行 Ld2 时，它会从 LLC 取得正确值 NEW。

#fig([10.9], [缝合一致性导向与不依赖一致性协议：CPU 执行 Acquire Ld1 的一致性事务。])[
  #canvas({
    import draw: *
    let xs = (1.3, 4.2, 6.8, 9.4, 11.8)
    let labs = ([CPU 核 (T1)], [L2（CPU）], [全局 LLC], [L2（GPU）], [L1（GPU）])
    for (i, x) in xs.enumerate() {
      rect((x - 0.85, 2.6), (x + 0.85, 3.45), fill: white, stroke: 0.5pt + luma(90))
      content((x, 3.02), anchor: "center", text(size: 5.4pt, labs.at(i)))
    }
    let top = ("1. GetS(flag)", "2. GetS", "3. Req-Write-back", "4. Req-Write-back")
    let mid = ("5. Write-back(data1/flag)", "6. Write-back(data1/flag)", "7. Inv(data1)", "8. Inv(data1)")
    let bot = ("9. Data(flag)", "10. Data(flag)")
    for i in range(0, 4) {
      line((xs.at(i) + 0.85, 3.85), (xs.at(i + 1) - 0.85, 3.85), mark: (end: "stealth"), stroke: 0.45pt)
      content(((xs.at(i) + xs.at(i + 1)) / 2, 4.1), anchor: "center", text(size: 5.0pt, top.at(i)))
    }
    for i in range(0, 4) {
      line((xs.at(i + 1) - 0.85, 2.2), (xs.at(i) + 0.85, 2.2), mark: (end: "stealth"), stroke: 0.45pt)
      content(((xs.at(i) + xs.at(i + 1)) / 2, 1.95), anchor: "center", text(size: 5.0pt, mid.at(i)))
    }
  })
]

场景 3 的例子揭示了全局一致性接口应如何行为。任何由 GPU 存储引起的一致性请求必须使该块的 CPU 共享者失效。因此，对这类请求，如果存在共享者，全局一致性接口必须向 CPU 转发无效化。相反，任何由 CPU 存储引起的一致性请求无需使 GPU 共享者失效，因为 GPU 负责在 acquire 时自无效化其缓存块。换言之，全局一致性接口必须区分 CPU 共享者与 GPU 共享者。实现方式之一是在接口中有两类 Read 请求：(1) GetS，请求块用于读并要求目录跟踪该块，以便远程写时使块失效；(2) GetV [10]，请求块用于读并由自己负责自无效化块，因此目录无需跟踪块。

*总结。* 层次化一致性是集成异构一致性协议的优雅方案。层次化一致性需要：(1) 接口足够丰富、能处理一系列一致性协议的全局一致性协议；(2) 对原一致性协议的扩展（垫片），用于与全局一致性协议接口。

是否存在可用于缝合任意两个一致性协议的通用一致性接口？虽然第 6 章表 6.4 规约的接口能处理任何类型的不依赖一致性协议，但不足以处理一致性导向的一致性协议。具体而言，一致性导向一致性协议的特征是读请求由请求者自己负责使行失效。GetV 相对于 GetS 很匹配此类读请求。值得注意的是，学术界（Crossing guard [22] 与 Spandex [10]）和工业界（CCIX [2]、OpenCAPI [4]、Gen-Z [3] 与 AMBA CHI [1]）都提出了许多此类一致性接口。

*减轻异构一致性的带宽需求。* 层次化一致性的一个问题——尤其是 CPU-GPU 多芯片系统——是芯片间一致性互连可能成为瓶颈。

顾名思义，在多芯片系统中 CPU 与 GPU 位于不同芯片，因此 GPU 必须通过片外一致性互连访问全局目录。因为 GPU 工作负载通常有高缓存缺失率，全局目录需要被频繁访问，这解释了为什么一致性互连会饱和。

减轻该带宽需求的一种方法 [24] 是采用粗粒度一致性跟踪 [12]：在 GPU（以及 CPU）本地以粗粒度（例如页大小粒度）跟踪一致性状态。当 GPU 发生缺失且该位置对应的页已知为 GPU 私有或只读时，无需访问全局目录；块可通过高带宽总线直接从内存访问。

*CPU-GPU 异构一致性的低复杂性方案。* CPU 与 GPU 并不总由同一厂商设计。不幸的是，层次化一致性通常需要同时扩展 CPU 与 GPU 协议（垫片）。

多芯片系统中 CPU-GPU 一致性的一种简单方法是选择性 GPU 缓存 [7]：任何映射到 CPU 内存的数据都不在 GPU 中缓存；此外，当前缓存在 CPU 中的任何 GPU 内存数据也不在 GPU 中缓存。这个简单策略直接强制一致性。为强制该策略，GPU 维护粗粒度远程目录，记录当前由 CPU 缓存的数据。每当 CPU 访问来自 GPU 内存的块时，该粗粒度区域被插入远程目录（若 GPU 正在缓存该行，则冲刷该行）。远程目录中存在的任何位置都不在 GPU 中缓存。

不幸的是，上述简单方案可能带来显著惩罚，因为任何在 CPU 中缓存的位置必须从 CPU 取回。为抵消成本，已有若干优化，包括 GPU 请求合并（多个对 CPU 的请求合并）和 CPU 侧缓存（用于 GPU 远程请求的特殊 CPU 侧缓存）[7]。

== 进一步阅读

本章看到一致性导向一致性协议如何用于保持 GPU 一致。虽然大多数 CPU 一致性文献使用不依赖一致性的定义，也有一些经典工作把一致性协议面向一致性模型。

Afek 等人 [6] 提出惰性一致性（lazy coherence），直接强制 SC 而不满足 SWMR。Lebeck 与 Wood 提出动态自无效化 [18]，首个基于自无效化的一致性协议，直接面向 SC 以及更弱模型而不满足 SWMR。Kontothanassis [17] 为 CPU 处理器提出惰性释放一致性，是后来为 GPU 提出的类似协议的前身。

多核的出现引发了对一致性导向一致性协议的重新兴趣。DeNovo [13] 表明面向 DRF 模型的一致性可产生更简单可扩展的一致性协议。VIPS [26] 提出无目录方法直接强制释放一致性，依赖 TLB 跟踪私有与只读数据。TSO-CC [14] 与 Tardis [31] 分别直接面向 TSO 与 SC。

许多 GPU 一致性方案改编自 CPU 一致性协议。时间一致性 [30] 最先为 GPU 提出一致性，改编自库一致性（library coherence）[19]——一种基于时间戳的 CPU 一致性协议。HRF [15] 把 DRF 扩展到异构背景，并展示如何强制带作用域一致性模型。同时，Sinclair 等人 [16, 29] 为 GPU 改编 DeNovo——具体通过为存储获得所有权——并表明不带作用域内存模型性能几乎与带作用域模型一样好 [16]。Alsop 等人 [9] 通过为 GPU 改编惰性释放一致性改进这一点。最后，Ren 与 Lis [25] 为 GPU 改编 Tardis，表明 SC 可在 GPU 上高效强制。

我们尚未明确处理的一个挑战是，加速器尤其是 GPU 除缓存外常有程序员控制的存储器，称为暂存器（scratchpad）。已有一批工作研究把暂存器和缓存集成到全局地址空间 [11, 16, 27]。

#heading(level: 2, numbering: none)[参考文献]

#refs-list[
[1] The AMBA CHI Specification. https://developer.arm.com/architectures/system-architectures/amba/amba-5

[2] The CCIX Consortium. https://www.ccixconsortium.com/

[3] The GenZ Consortium. https://genzconsortium.org/

[4] The OpenCAPI Consortium. https://opencapi.org/

[5] T. M. Aamodt, W. W. L. Fung, and T. G. Rogers. *General-Purpose Graphics Processor Architectures.* Synthesis Lectures on Computer Architecture. Morgan & Claypool Publishers, 2018. DOI: 10.2200/s00848ed1v01y201804cac044

[6] Y. Afek, G. M. Brown, and M. Merritt. Lazy caching. *ACM Transactions on Programming Languages and Systems*, 15(1):182–205, 1993. DOI: 10.1145/151646.151651

[7] N. Agarwal, D. W. Nellans, E. Ebrahimi, T. F. Wenisch, J. Danskin, and S. W. Keckler. Selective GPU caches to eliminate CPU-GPU HW cache coherence. In *IEEE International Symposium on High Performance Computer Architecture (HPCA)*, Barcelona, Spain, March 12–16, 2016. DOI: 10.1109/hpca.2016.7446089

[8] J. Alglave, M. Batty, A. F. Donaldson, G. Gopalakrishnan, J. Ketema, D. Poetzl, T. Sorensen, and J. Wickerson. GPU concurrency: Weak behaviours and programming assumptions. In *Proc. of the 20th International Conference on Architectural Support for Programming Languages and Operating Systems (ASPLOS)*, pages 577–591, Istanbul, Turkey, March 14–18, 2015. DOI: 10.1145/2775054.2694391

[9] J. Alsop, M. S. Orr, B. M. Beckmann, and D. A. Wood. Lazy release consistency for GPUs. In *49th Annual IEEE/ACM International Symposium on Microarchitecture (MICRO)*, pages 26:1–26:13, Taipei, Taiwan, October 15–19, 2016. DOI: 10.1109/micro.2016.7783729

[10] J. Alsop, M. D. Sinclair, and S. V. Adve. Spandex: A flexible interface for efficient heterogeneous coherence. In *ISCA*, 2018. DOI: 10.1109/isca.2018.00031

[11] L. Alvarez, L. Vilanova, M. Moretó, M. Casas, M. González, X. Martorell, N. Navarro, E. Ayguadé, and M. Valero. Coherence protocol for transparent management of scratchpad memories in shared memory manycore architectures. In *Proc. of the 42nd Annual International Symposium on Computer Architecture*, pages 720–732, Portland, OR, June 13–17, 2015. DOI: 10.1145/2749469.2750411

[12] J. F. Cantin, J. E. Smith, M. H. Lipasti, A. Moshovos, and B. Falsafi. Coarse-grain coherence tracking: RegionScout and region coherence arrays. *IEEE Micro*, 26(1):70–79, 2006. DOI: 10.1109/mm.2006.8

[13] B. Choi, R. Komuravelli, H. Sung, R. Smolinski, N. Honarmand, S. V. Adve, V. S. Adve, N. P. Carter, and C. Chou. DeNovo: Rethinking the memory hierarchy for disciplined parallelism. In *International Conference on Parallel Architectures and Compilation Techniques (PACT)*, pages 155–166, Galveston, TX, October 10–14, 2011. DOI: 10.1109/pact.2011.21

[14] M. Elver and V. Nagarajan. TSO-CC: Consistency directed cache coherence for TSO. In *20th IEEE International Symposium on High Performance Computer Architecture (HPCA)*, pages 165–176, Orlando, FL, February 15–19, 2014. DOI: 10.1109/hpca.2014.6835927

[15] D. R. Hower, B. A. Hechtman, B. M. Beckmann, B. R. Gaster, M. D. Hill, S. K. Reinhardt, and D. A. Wood. Heterogeneous-race-free memory models. In *Architectural Support for Programming Languages and Operating Systems (ASPLOS)*, pages 427–440, Salt Lake City, UT, March 1–5, 2014. DOI: 10.1145/2541940.2541981

[16] R. Komuravelli, M. D. Sinclair, J. Alsop, M. Huzaifa, M. Kotsifakou, P. Srivastava, S. V. Adve, and V. S. Adve. Stash: Have your scratchpad and cache it too. In *Proc. of the 42nd Annual International Symposium on Computer Architecture*, pages 707–719, Portland, OR, June 13–17, 2015. DOI: 10.1145/2872887.2750374

[17] L. I. Kontothanassis, M. L. Scott, and R. Bianchini. Lazy release consistency for hardware-coherent multiprocessors. In *Proc. Supercomputing*, page 61, San Diego, CA, December 4–8, 1995. DOI: 10.21236/ada290062

[18] A. R. Lebeck and D. A. Wood. Dynamic self-invalidation: Reducing coherence overhead in shared-memory multiprocessors. In *Proc. of the 22nd Annual International Symposium on Computer Architecture (ISCA)*, pages 48–59, Santa Margherita Ligure, Italy, June 22–24, 1995. DOI: 10.1109/isca.1995.524548

[19] M. Lis, K. S. Shim, M. H. Cho, and S. Devadas. Memory coherence in the age of multicores. In *IEEE 29th International Conference on Computer Design (ICCD)*, Amherst, MA, October 9–12, 2011. DOI: 10.1109/iccd.2011.6081367

[20] D. Lustig, S. Sahasrabuddhe, and O. Giroux. A formal analysis of the NVIDIA PTX memory consistency model. In *Proc. of the 24th International Conference on Architectural Support for Programming Languages and Operating Systems (ASPLOS)*, 2019. DOI: 10.1145/3297858.3304043

[21] D. Lustig, C. Trippel, M. Pellauer, and M. Martonosi. ArMOR: Defending against memory consistency model mismatches in heterogeneous architectures. In *Proc. of the 42nd Annual International Symposium on Computer Architecture*, pages 388–400, Portland, OR, June 13–17, 2015. DOI: 10.1145/2749469.2750378

[22] L. E. Olson, M. D. Hill, and D. A. Wood. Crossing guard: Mediating host-accelerator coherence interactions. In *Proc. of the 22nd International Conference on Architectural Support for Programming Languages and Operating Systems (ASPLOS)*, pages 163–176, Xi’an, China, April 8–12, 2017. DOI: 10.1145/3093336.3037715

[23] M. S. Orr, S. Che, A. Yilmazer, B. M. Beckmann, M. D. Hill, and D. A. Wood. Synchronization Using Remote-Scope Promotion. In *Proc. of the 22nd International Conference on Architectural Support for Programming Languages and Operating Systems (ASPLOS)*, pages 73–86, Istanbul, Turkey, March 14–18, 2015. DOI: 10.1145/2694344.2694350

[24] J. Power, A. Basu, J. Gu, S. Puthoor, B. M. Beckmann, M. D. Hill, S. K. Reinhardt, and D. A. Wood. Heterogeneous system coherence for integrated CPU-GPU systems. In *The 46th Annual IEEE/ACM International Symposium on Microarchitecture (MICRO-46)*, pages 457–467, Davis, CA, December 7–11, 2013. DOI: 10.1145/2540708.2540747

[25] X. Ren and M. Lis. Efficient sequential consistency in GPUs via relativistic cache coherence. In *IEEE International Symposium on High Performance Computer Architecture (HPCA)*, pages 625–636, Austin, TX, February 4–8, 2017. DOI: 10.1109/hpca.2017.40

[26] A. Ros and S. Kaxiras. Complexity-effective multicore coherence. In *International Conference on Parallel Architectures and Compilation Techniques (PACT)*, pages 241–252, Minneapolis, MN, September 19–23, 2012. DOI: 10.1145/2370816.2370853

[27] Y. S. Shao, S. L. Xi, V. Srinivasan, G. Wei, and D. M. Brooks. Co-designing accelerators and SOC interfaces using gem5-aladdin. In *49th Annual IEEE/ACM International Symposium on Microarchitecture (MICRO)*, pages 48:1–48:12, Taipei, Taiwan, October 15–19, 2016. DOI: 10.1109/micro.2016.7783751

[28] D. E. Shasha and M. Snir. Efficient and correct execution of parallel programs that share memory. *ACM Transactions on Programming Languages and Systems*, 10(2):282–312, 1988. DOI: 10.1145/42190.42277

[29] M. D. Sinclair, J. Alsop, and S. V. Adve. Chasing away RAts: Semantics and evaluation for relaxed atomics on heterogeneous systems. In *Proc. of the 44th Annual International Symposium on Computer Architecture (ISCA)*, pages 161–174, New York, NY, ACM, 2017. DOI: 10.1145/3079856.3080206

[30] I. Singh, A. Shriraman, W. W. L. Fung, M. O’Connor, and T. M. Aamodt. Cache coherence for GPU architectures. In *19th IEEE International Symposium on High Performance Computer Architecture (HPCA)*, pages 578–590, Shenzhen, China, February 23–27, 2013. DOI: 10.1109/mm.2014.4

[31] X. Yu and S. Devadas. Tardis: Time traveling coherence algorithm for distributed shared memory. In *International Conference on Parallel Architecture and Compilation (PACT)*, pages 227–240, San Francisco, CA, October 18–21, 2015. DOI: 10.1109/pact.2015.12
]
