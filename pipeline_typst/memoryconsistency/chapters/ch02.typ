#import "../style.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

= 一致性基础

本章介绍足够多的缓存一致性知识，以便理解一致性模型如何与缓存交互。第 2.1 节给出贯穿本引论的系统模型。为简化本章及后续各章的阐述，我们选取足以说明重要问题的最简系统模型；与更复杂系统模型相关的问题留到第 9 章讨论。第 2.2 节解释必须解决的缓存一致性问题，以及不一致的可能性如何产生。第 2.3 节精确定义缓存一致性。

== 基线系统模型

本引论考虑多个共享内存的处理器核。也就是说，所有核都可以对所有（物理）地址执行加载和存储。基线系统模型包括单个多核处理器芯片与片外主存，如图 2.1 所示。多核处理器芯片由多个单线程核组成，每个核都有自己的私有数据缓存，此外还有一个由所有核共享的最后一级缓存（last-level cache，LLC）。本引论中，当我们使用“缓存”一词时，指的是核的私有数据缓存，而非 LLC。每个核的数据缓存以物理地址访问，并且是写回式（write-back）的。各核与 LLC 通过互连网络通信。LLC 尽管位于处理器芯片上，但逻辑上是“内存侧缓存”，因此不会引入另一层一致性问题。LLC 在逻辑上就位于内存前面，用于降低内存访问的平均延迟并提高内存的有效带宽。LLC 还充当片上内存控制器。

该基线系统模型省略了许多常见、但本引论大部分内容并不需要的特性，包括指令缓存、多级缓存、多个核共享的缓存、虚拟寻址缓存、TLB 以及一致性直接内存访问（DMA）。基线系统模型也省略了多个多核芯片的可能性。我们稍后会讨论所有这些特性，但就目前而言，它们只会带来不必要的复杂性。

#fig([2.1], [本引论通篇使用的基线系统模型。])[
  #canvas({
    import draw: *
    // 多核处理器芯片外框
    rect((0.5, 2.55), (14.3, 8.55), fill: luma(238), stroke: 0.5pt + luma(120))
    content((14.0, 2.95), anchor: "east", text(size: 8pt)[多核处理器芯片])
    // 两个核
    for cx in (2.6, 9.6) {
      circle((cx, 9.15), radius: 0.48, fill: white, stroke: 0.6pt + luma(90))
      content((cx, 9.15), anchor: "center", text(size: 8pt)[核])
      // 核与缓存控制器之间的双向箭头
      line((cx - 0.15, 8.64), (cx - 0.15, 7.96), mark: (end: "stealth"), stroke: 0.6pt)
      line((cx + 0.15, 7.96), (cx + 0.15, 8.64), mark: (end: "stealth"), stroke: 0.6pt)
      // 缓存控制器与私有数据缓存（中间留出箭头间距）
      rect((cx - 0.8, 6.9), (cx + 0.8, 7.9), fill: white, stroke: 0.6pt + luma(90))
      content((cx, 7.4), anchor: "center", text(size: 7.6pt, align(center)[缓存\ 控制器]))
      rect((cx + 1.8, 6.9), (cx + 4.0, 7.9), fill: white, stroke: 0.6pt + luma(90))
      content((cx + 2.9, 7.4), anchor: "center", text(size: 7.6pt, align(center)[私有\ 数据缓存]))
      line((cx + 0.86, 7.58), (cx + 1.74, 7.58), mark: (end: "stealth"), stroke: 0.6pt)
      line((cx + 1.74, 7.24), (cx + 0.86, 7.24), mark: (end: "stealth"), stroke: 0.6pt)
      // 缓存控制器到互连网络的双向箭头
      line((cx - 0.15, 6.86), (cx - 0.15, 6.36), mark: (end: "stealth"), stroke: 0.6pt)
      line((cx + 0.15, 6.36), (cx + 0.15, 6.86), mark: (end: "stealth"), stroke: 0.6pt)
    }
    // 两个私有数据缓存之间的虚线
    line((6.7, 7.4), (8.7, 7.4), stroke: (paint: luma(120), thickness: 0.5pt, dash: "dashed"))
    // 互连网络
    circle((7.4, 5.85), radius: (6.4, 0.48), fill: white, stroke: 0.6pt + luma(90))
    content((7.4, 5.85), anchor: "center", text(size: 8pt)[互连网络])
    // LLC/内存控制器与最后一级缓存
    rect((1.8, 3.1), (4.2, 4.3), fill: white, stroke: 0.6pt + luma(90))
    content((3.0, 3.7), anchor: "center", text(size: 7.4pt, align(center)[LLC/内存\ 控制器]))
    rect((5.4, 3.1), (8.0, 4.3), fill: white, stroke: 0.6pt + luma(90))
    content((6.7, 3.7), anchor: "center", text(size: 7.4pt, align(center)[最后一级\ 缓存 (LLC)]))
    line((4.26, 3.86), (5.34, 3.86), mark: (end: "stealth"), stroke: 0.6pt)
    line((5.34, 3.54), (4.26, 3.54), mark: (end: "stealth"), stroke: 0.6pt)
    // 互连网络与 LLC/内存控制器之间的双向箭头
    line((2.85, 5.43), (2.85, 4.36), mark: (end: "stealth"), stroke: 0.6pt)
    line((3.15, 4.36), (3.15, 5.43), mark: (end: "stealth"), stroke: 0.6pt)
    // 主存（位于芯片外）
    rect((1.8, 1.2), (6.4, 2.15), fill: luma(232), stroke: 0.5pt + luma(90))
    content((4.1, 1.675), anchor: "center", text(size: 8pt)[主存])
    // LLC/内存控制器与主存之间的双向箭头
    line((2.85, 3.04), (2.85, 2.2), mark: (end: "stealth"), stroke: 0.6pt)
    line((3.15, 2.2), (3.15, 3.04), mark: (end: "stealth"), stroke: 0.6pt)
  })
]

#fig([2.2], [流水线—一致性接口。])[
  #canvas({
    import draw: *
    // 上方外框：流水线
    rect((0.3, 4.4), (13.0, 7.6), fill: white, stroke: 0.6pt + luma(100))
    content((0.5, 7.36), anchor: "west", text(size: 8pt)[流水线])
    // 三个流水线核
    for cx in (1.6, 6.2, 11.0) {
      circle((cx, 6.3), radius: 0.75, fill: white, stroke: 0.6pt + luma(90))
      content((cx, 6.3), anchor: "center", text(size: 8pt, align(center)[核\ 流水线]))
    }
    content((3.1, 6.3), anchor: "center", text(size: 9pt)[…])
    content((8.6, 6.3), anchor: "center", text(size: 9pt)[…])
    // 接口消息：请求位于向下箭头左侧，响应位于向上箭头右侧
    content((5.65, 5.28), anchor: "east", text(size: 8pt)[#raw("read-request(...)")])
    content((5.65, 4.86), anchor: "east", text(size: 8pt)[#raw("write-request(...)")])
    content((7.65, 5.28), anchor: "west", text(size: 8pt)[#raw("read-response(...)")])
    content((7.65, 4.86), anchor: "west", text(size: 8pt)[#raw("write-response(...)")])
    // 下方外框：缓存一致性
    rect((0.3, 0.25), (13.0, 4.15), fill: white, stroke: 0.6pt + luma(100))
    content((0.5, 3.92), anchor: "west", text(size: 8pt)[缓存一致性])
    // 请求/响应箭头：跨越两个外框之间的间隔，止于私有缓存上方
    line((5.9, 4.32), (5.9, 3.3), mark: (end: "stealth"), stroke: 0.6pt)
    line((7.4, 3.3), (7.4, 4.32), mark: (end: "stealth"), stroke: 0.6pt)
    // 私有缓存
    for cx in (1.6, 6.2, 11.0) {
      rect((cx - 0.8, 2.55), (cx + 0.8, 3.25), fill: white, stroke: 0.6pt + luma(90))
      content((cx, 2.9), anchor: "center", text(size: 7.6pt, align(center)[私有\ 缓存]))
    }
    // LLC 与主存
    rect((0.8, 1.65), (11.8, 2.25), fill: white, stroke: 0.6pt + luma(90))
    content((6.3, 1.95), anchor: "center", text(size: 8pt)[LLC])
    rect((0.8, 0.55), (11.8, 1.2), fill: luma(232), stroke: 0.6pt + luma(90))
    content((6.3, 0.875), anchor: "center", text(size: 8pt)[主存])
    // 中间私有缓存连到 LLC
    line((6.2, 2.53), (6.2, 2.27), stroke: 0.6pt)
  })
]

== （不依赖一致性的）一致性不变量

一致性协议必须满足哪些不变量，才能使缓存不可见并提供原子内存系统的抽象？

教科书和已发表论文中出现过若干种一致性定义，我们无意全部列出。相反，我们给出自己偏好的定义，因为它能洞察一致性协议的设计。在边栏中，我们讨论其他定义以及它们与我们所偏好定义的关系。

我们通过*单写者—多读者*（single-writer–multiple-reader，SWMR）不变量来定义一致性。对于任意给定的内存位置，在任意给定时刻，要么只有一个核可以写它（并且也可以读它），要么有若干核可以读它。因此，绝不会出现某个内存位置由一个核写入、同时又被任何其他核读取或写入的时刻。看待该定义的另一种方式是：对每个内存位置，其生命周期被划分为若干*纪元*（epoch）。在每个纪元中，要么单个核拥有读写权限，要么若干核（可以为零个）拥有只读权限。图 2.3 展示了一个内存位置的生命周期，它被划分为四个保持 SWMR 不变量的纪元。

#fig([2.3], [把给定内存位置的生命周期划分为若干纪元。])[
  #canvas({
    import draw: *
    // 时间轴与分界竖线
    line((0.3, 2.15), (12.7, 2.15), mark: (end: "stealth"), stroke: 0.6pt)
    content((12.6, 2.35), anchor: "east", text(size: 8pt)[时间])
    for x in (0.3, 3.5, 5.6, 8.9) {
      line((x, 2.15), (x, 1.35), stroke: 0.6pt + luma(120))
    }
    // 四个纪元的标注
    content((1.9, 1.85), anchor: "center", text(size: 8pt, align(center)[只读\ 核 2 与核 5]))
    content((4.55, 1.85), anchor: "center", text(size: 8pt, align(center)[读写\ 核 3]))
    content((7.25, 1.85), anchor: "center", text(size: 8pt, align(center)[读写\ 核 1]))
    content((10.75, 1.85), anchor: "center", text(size: 8pt, align(center)[只读\ 核 1、2 与 3]))
  })
]

除 SWMR 不变量之外，一致性还要求给定内存位置的值被正确传播。为了解释为什么值很重要，让我们重新考虑图 2.3 中的例子。即使 SWMR 不变量成立，如果第一个只读纪元中核 2 与核 5 能读到不同的值，系统仍然是不一致的。类似地，如果核 1 在其读写纪元期间未能读到核 3 上一次写入的值，或者核 1、2、3 中任何一个在其读写纪元期间未能读到核 1 上一次写下的值，系统也是不一致的。

因此，一致性定义必须在 SWMR 不变量之外，再增加一个与值如何从一个纪元传播到下一个纪元有关的数据值不变量。该不变量指出：一个内存位置在某个纪元开始时的值，等于它在上一个读写纪元结束时的值。

这些不变量还有其他等价的解释。一个值得注意的例子 [5] 用令牌来解释 SWMR 不变量。这些不变量如下：对每个内存位置，存在固定数量的令牌，其数目至少与核的数量一样多。如果一个核拥有全部令牌，它就可以写该内存位置；如果一个核拥有一个或多个令牌，它就可以读该内存位置。因此在任意时刻，一个核在写该内存位置的同时，不可能有其他核在读或写它。

#block(width: 100%, stroke: 0.6pt + luma(110), inset: 9pt, above: 1em, below: 1em)[
  #set par(first-line-indent: 0em)
  #align(center, text(size: 9.5pt, weight: "bold")[一致性不变量])
  #v(0.2em)
  #enum(numbering: "1.", indent: 1.2em)[
    *单写者、多读者（SWMR）不变量。* 对任意内存位置 A，在任意给定时刻，只存在一个可以写 A（并且也可以读 A）的核，或者存在若干只能读 A 的核。

    *数据值不变量。* 某个内存在位置在某个纪元开始时的值，等于它在上一个读写纪元结束时的值。
  ]
]

=== 维护一致性不变量

上一节给出的一致性不变量为一致性协议如何工作提供了一些直觉。绝大多数一致性协议（称为“无效化协议”，invalidate protocols）都显式地设计用来维护这些不变量。如果一个核想读某个内存位置，它就向其他核发送消息，以获得该内存位置的当前值，并确保没有其他核以读写状态缓存该位置的副本。这些消息结束任何活动的读写纪元，并开始一个只读纪元。如果一个核想写某个内存位置，它就向其他核发送消息：若它尚未拥有有效的只读缓存副本，则先获得该内存位置的当前值；同时确保没有其他核以只读或读写状态缓存该位置的副本。这些消息结束任何活动的读写或只读纪元，并开始新的读写纪元。本引论关于缓存一致性的各章（第 6 章至第 9 章）将在这一抽象描述的基础上大幅展开无效化协议，但基本直觉保持不变。

=== 一致性的粒度

一个核可以以多种粒度执行加载和存储，常见范围从 1 字节到 64 字节。理论上，缓存一致性可以在最细的加载/存储粒度上进行。然而在实践中，缓存一致性通常以缓存块为粒度维护。也就是说，硬件逐个缓存块地强制一致性。实践中，SWMR 不变量很可能是：对于任意内存块，要么只有一个写者，要么有若干读者。在典型系统中，一个核在写某块第一个字节的同时，另一个核不能写该块内的另一个字节。尽管以缓存块为粒度很常见，而且本引论余下部分也作此假设，但读者应当知道，也曾有协议在更细或更粗的粒度上维护一致性。

#keybox([边栏：类一致性（consistency-like）的缓存一致性定义])[
  我们所偏好的一致性定义从实现角度定义它——规定不同核对某个内存位置的访问权限以及在核之间传递的数据值方面由硬件强制的不变量。

  还存在另一类定义，从程序员角度定义一致性，这与内存一致性模型规定加载和存储在体系结构层面可见顺序的方式相似。

  一种类似一致性模型的缓存一致性规约方式与顺序一致性的定义相关。顺序一致性（SC）是我们在第 3 章深入讨论的内存一致性模型，它规定系统必须表现为：所有线程对所有内存位置的加载和存储按某个全序执行，且该全序尊重每个线程的程序顺序；每次加载取得该全序中最近一次存储的值。与 SC 定义类似的一致性定义是：一个一致的系统必须表现为，所有线程对*单个*内存位置的加载和存储按某个尊重每个线程程序顺序的全序执行。该定义突显了文献中缓存一致性与内存一致性的一个重要区别：缓存一致性是针对每个内存位置分别规定的，而内存一致性是针对所有内存位置规定的。值得注意的是，任何满足 SWMR 与数据值不变量的一致性协议（再结合不会对任一特定位置的访问进行重排序的流水线），也保证满足这种类一致性（consistency-like）的缓存一致性定义。（不过反过来未必成立。）

  另一种缓存一致性定义 [1, 2] 用两个不变量来规定一致性：(1) 每次存储最终都对所有核可见；(2) 对同一内存位置的写被串行化（即所有核观察到相同顺序）。IBM 在 Power 体系结构 [4] 中持有类似观点，部分原因是为了方便实现这样一种情形：某个核发出的一串存储可能已经到达某些核（其值对这些核的加载可见），但尚未到达另一些核。不变量 2 等价于我们前面描述的类一致性定义。与作为安全性不变量（坏事不得发生）的不变量 2 相对，不变量 1 是活性不变量（好事最终必须发生）。

  另一种由 Hennessy 与 Patterson [3] 给出的一致性定义包含三个不变量：(1) 一个核对内存位置 A 的加载取得该核先前对 A 的存储值，除非期间有另一个核存储过 A；(2) 如果另一次核对 A 的存储 S 与该加载“在时间上充分分离”，且 S 与加载之间没有其他存储发生，则该加载取得 S 的值；(3) 对同一内存位置的存储被串行化（与前一定义中的不变量 2 相同）。与上一个定义一样，这组不变量同时刻画了安全性与活性。
]

=== 一致性何时相关？

无论选择哪种定义，缓存一致性的定义都只在某些情形下相关，体系结构设计师必须清楚它何时适用、何时不适用。下面讨论两个重要问题。

- 缓存一致性适用于所有保存共享地址空间块的存储结构，包括 L1 数据缓存、L2 缓存、共享的最后一级缓存（LLC）以及主存；也包括 L1 指令缓存和转译后备缓冲器（TLB）\ #footnote[在某些体系结构中，TLB 保存的映射未必严格是共享内存块的副本。]。

- 缓存一致性并不直接对程序员可见。相反，处理器流水线与一致性协议共同实现一致性模型——对程序员可见的只有一致性模型。

#heading(level: 2, numbering: none)[参考文献]

#refs-list[
[1] K. Gharachorloo. *Memory consistency models for shared-memory multiprocessors.* Ph.D. thesis, Computer System Laboratory, Stanford University, December 1995.

[2] K. Gharachorloo, D. Lenoski, J. Laudon, P. Gibbons, A. Gupta, and J. Hennessy. Memory consistency and event ordering in scalable shared-memory. In *Proc. of the 17th Annual International Symposium on Computer Architecture*, pp. 15–26, May 1990. DOI: 10.1109/isca.1990.134503.

[3] J. L. Hennessy and D. A. Patterson. *Computer Architecture: A Quantitative Approach*, 4th ed. Morgan Kaufmann, 2007.

[4] IBM. Power ISA Version 2.06 Revision B. http://www.power.org/resources/downloads/PowerISA_V2.06B_V2_PUBLIC.pdf, July 2010.

[5] M. M. K. Martin, M. D. Hill, and D. A. Wood. Token coherence: Decoupling performance and correctness. In *Proc. of the 30th Annual International Symposium on Computer Architecture*, June 2003. DOI: 10.1109/isca.2003.1206999.
]
