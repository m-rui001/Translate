#import "../style.typ": *
#import "../tables.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

// ---- 插图辅助（CeTZ 坐标 y 轴向上）----
#let _arrow(a, b, bend: 0, both: false, stroke: 0.55pt) = {
  let marks = if both { (start: "stealth", end: "stealth") } else { (end: "stealth") }
  if bend == 0 {
    draw.line(a, b, mark: marks, stroke: stroke)
  } else {
    let dx = b.at(0) - a.at(0)
    let dy = b.at(1) - a.at(1)
    let L = calc.sqrt(dx * dx + dy * dy)
    let nx = -dy / L
    let ny = dx / L
    let m = ((a.at(0) + b.at(0)) / 2, (a.at(1) + b.at(1)) / 2)
    let c = (m.at(0) + nx * bend * 2, m.at(1) + ny * bend * 2)
    let c1 = (a.at(0) + 2 / 3 * (c.at(0) - a.at(0)), a.at(1) + 2 / 3 * (c.at(1) - a.at(1)))
    let c2 = (b.at(0) + 2 / 3 * (c.at(0) - b.at(0)), b.at(1) + 2 / 3 * (c.at(1) - b.at(1)))
    draw.bezier(a, b, c1, c2, mark: marks, stroke: stroke)
  }
}

= 一致性高级专题

在第 7 章和第 8 章中，我们是在足以解释监听与目录协议基本问题的最简系统模型背景下介绍这些协议的。本章从几个方向扩展对缓存一致性的讨论。第 9.1 节讨论为更复杂系统模型设计一致性协议所涉及的问题；第 9.2 节描述同时适用于监听与目录协议的优化；第 9.3 节解释如何确保一致性协议保持活性（即避免死锁、活锁与饥饿）；第 9.4 节介绍令牌一致性协议 [12]，这一类协议同时涵盖监听与目录协议；第 9.5 节简要讨论一致性的未来。

== 系统模型

到目前为止，我们假定简单系统模型：每个处理器核有单级、按物理地址访问的写回式数据缓存。该模型省略了商业系统中通常存在的许多特性，例如指令缓存（第 9.1.1 节）、转译后备缓冲器（第 9.1.2 节）、虚拟寻址缓存（第 9.1.3 节）、写直达缓存（第 9.1.4 节）、一致性 DMA（第 9.1.5 节）以及多级缓存（第 9.1.6 节）。

=== 指令缓存

所有现代核都至少有一级指令缓存，这引出是否以及如何支持指令缓存一致性的问题。尽管真正自修改的代码很少，但包含指令的缓存块可能在操作系统加载程序或库、即时（JIT）编译器生成代码，或动态运行时系统重新优化程序时被修改。

向一致性协议添加指令缓存表面上很直接：指令缓存中的块只读，因此处于稳定状态 I 或 S。此外，核从不直接写指令缓存；核通过对数据缓存执行存储来修改代码。因此，指令缓存的一致性控制器只在观察到来自另一个缓存（可能来自自己的 L1 数据缓存）对处于状态 S 的块的 GetM 时采取动作，简单地使该块失效。

指令缓存一致性在几个方面不同于数据缓存一致性。最重要的是，一条指令取入后可能在核的流水线中缓冲许多周期（例如，考虑一个核用一长串加载填满其 128 条指令窗口，每次加载都缺失一直到 DRAM）。修改代码的软件需要某种方式知道写何时影响了已取入的指令流。某些体系结构（例如 AMD Opteron）使用单独结构跟踪流水线中哪些指令，如果该结构检测到在途指令发生变化，就冲刷流水线。然而，因为指令被修改的频率远低于数据，其他体系结构要求软件显式管理一致性。例如，Power 体系结构提供 `icbi`（instruction cache block invalidate）指令使指令缓存项失效。

=== 转译后备缓冲器（TLB）

转译后备缓冲器（TLB）是保存特殊数据的缓存：从虚拟地址到物理地址的翻译。与其他缓存一样，必须保持它们一致。与指令缓存一样，历史上它们没有参与处理数据缓存的同一全硬件一致性协议。TLB 一致性的传统方法是 TLB 击落（shootdown）[18]，一种软件管理的一致性方案，可能带有部分硬件支持。在经典实现中，核使一个翻译项失效（例如清除页表项的 PageValid 位），并向所有核发送处理器间中断。每个核收到中断后陷入软件处理程序，从 TLB 中使特定翻译项失效或冲刷所有 TLB 项（取决于平台）。每个核还必须确保没有在途指令使用现已过时的翻译，通常通过冲刷流水线。随后每个核用处理器间中断向发起核发送确认。发起核等待所有确认，确保所有过时翻译项都已失效，然后才修改翻译（或复用物理页）。某些体系结构提供特殊支持以加速 TLB 击落。例如，Power 体系结构使用特殊 `tlbie`（TLB invalidate entry）指令，避免昂贵的处理器间中断；发起核执行 `tlbie` 指令，该指令把失效的虚拟页号广播给所有核，并在所有核完成失效后才完成。

近期研究提出取消 TLB 击落，把 TLB 纳入数据与指令缓存的现有全硬件一致性协议 [16]。这种全硬件方案比 TLB 击落更具可扩展性，但需要修改 TLB 使其能像数据与指令缓存一样被寻址。也就是说，TLB 必须监听内存中保存翻译的块的物理地址。

=== 虚拟缓存

当前系统中大多数缓存（以及本引论迄今讨论的所有缓存）都使用物理地址访问，但缓存也可以用虚拟地址访问。图 9.1 图示两种选项。按虚拟地址访问的缓存（“虚拟缓存”）相对于按物理地址访问的缓存（“物理缓存”）有一个关键优势：地址翻译的延迟脱离关键路径。\ #footnote[虚拟索引、物理标记的缓存具有同样优势，且没有虚拟缓存的缺点。] 该延迟优势对延迟至关重要的 L1 缓存很有吸引力，但对延迟不那么关键的低层缓存通常不那么明显。然而，虚拟缓存给一致性协议设计者带来几个挑战：

- 一致性协议总是按物理地址操作，以便与主存兼容（否则主存需要自己的 TLB）。因此，当一致性请求到达虚拟缓存时，请求地址必须经过反向翻译以获得访问缓存所需的虚拟地址。
- 虚拟缓存引入同义词（synonym）问题。同义词是映射到同一物理地址的多个虚拟地址。如果没有机制避免同义词，同义词可能同时存在于虚拟缓存中。因此，虚拟缓存不仅需要反向翻译机制，而且任何给定的反向翻译可能得到多个虚拟地址。

由于实现虚拟缓存的复杂性，当前系统中很少使用它们。不过它们曾在许多早期系统中使用，未来也可能再次变得重要。

#fig([9.1], [物理寻址缓存与虚拟寻址缓存。])[
  #canvas({
    import draw: *
    // (a) 虚拟寻址缓存：核直接用虚拟地址访问缓存
    circle((1.5, 3.7), radius: 0.42, fill: white, stroke: 0.6pt + luma(40))
    content((1.5, 3.7), anchor: "center", text(size: 7pt)[核])
    rect((5.2, 3.05), (7.2, 4.35), fill: white, stroke: 0.6pt + luma(40))
    content((6.2, 3.7), anchor: "center", text(size: 7pt)[缓存])
    _arrow((1.95, 3.7), (5.15, 3.7), stroke: 0.55pt)
    content((3.55, 4.02), anchor: "center", text(size: 6.8pt, style: "italic")[虚拟地址])
    content((4.3, 2.5), anchor: "center", text(size: 7.2pt)[(a) 虚拟寻址缓存])
    // (b) 物理寻址缓存：虚拟地址先经 TLB 翻译为物理地址，再访问缓存
    circle((1.5, 1.0), radius: 0.42, fill: white, stroke: 0.6pt + luma(40))
    content((1.5, 1.0), anchor: "center", text(size: 7pt)[核])
    rect((4.2, 0.35), (6.0, 1.65), fill: white, stroke: 0.6pt + luma(40))
    content((5.1, 1.0), anchor: "center", text(size: 7pt)[TLB])
    rect((8.6, 0.35), (10.6, 1.65), fill: white, stroke: 0.6pt + luma(40))
    content((9.6, 1.0), anchor: "center", text(size: 7pt)[缓存])
    _arrow((1.95, 1.0), (4.15, 1.0), stroke: 0.55pt)
    content((3.05, 1.32), anchor: "center", text(size: 6.6pt, style: "italic")[虚拟地址])
    _arrow((6.05, 1.0), (8.55, 1.0), stroke: 0.55pt)
    content((7.3, 1.32), anchor: "center", text(size: 6.6pt, style: "italic")[物理地址])
    content((4.3, -0.15), anchor: "center", text(size: 7.2pt)[(b) 物理寻址缓存])
  })
]

=== 写直达缓存

基线系统模型假定写回式 L1 数据缓存和共享写回式 LLC。另一种选择是写直达缓存，它有几个优点和缺点。明显的缺点包括把数据写到下一级存储层次结构需要大得多的带宽和功耗。在现代系统中，这些缺点实际上把写直达/写回决策限制在 L1 缓存上。

写直达 L1 的优点包括：

- 显著更简单的两状态 VI（Valid 与 Invalid）一致性协议：存储写直达 LLC 并使其他缓存中所有 Valid 副本失效。
- L1 逐出不需任何动作，只需把 L1 状态改为 Invalid，因为 LLC 总持有最新数据。
- 当 LLC 处理一致性请求时，它可以立即响应，因为它总拥有最新数据。
- 当 L1 观察到另一个核的写时，只需把缓存块状态改为 Invalid。重要的是，这使 L1 能用单个可清零触发器表示每个块状态，消除复杂仲裁或双端口状态 RAM。
- 最后，写直达缓存还有利于容错。虽然详细讨论超出本引论范围，但写直达 L1 缓存从不持有块唯一副本，因为 LLC 总持有有效副本。这使 L1 可以只使用奇偶校验，因为始终可以简单使有奇偶错误的块失效。

写直达缓存对多线程核和共享 L1 缓存带来一些挑战。回想 TSO 要求写原子性，因此所有线程（除执行存储的线程外）必须同时看到该存储。因此，如果两个线程 T0 与 T1 共享同一 L1 数据缓存，T0 对块 A 的存储必须阻止 T1 访问新值，直到其他缓存中所有副本都已失效（或更新）。尽管有这些复杂性和缺点，仍有若干设计使用写直达 L1 缓存，包括 Sun Niagara 处理器和 AMD Bulldozer。

=== 一致性直接内存访问（DMA）

第 2 章首次引入缓存一致性时，我们观察到只有当存在多个可读写缓存和内存的参与者时才可能出现不一致。如今最明显的参与者集合是单个芯片上的多个核，但缓存一致性问题最早出现在带单核与直接内存访问（DMA）的系统中。DMA 控制器是在显式系统软件控制下读写内存的参与者，通常以页为粒度。读内存的 DMA 操作应找到每个块的最新版本，即使该块以状态 M 或 O 驻留在缓存中。类似地，写内存的 DMA 操作需要使该块所有过时副本失效。

为 DMA 控制器增加一致性缓存、从而让 DMA 参与一致性协议，就能直接提供一致性 DMA。在这种模型中，DMA 控制器与专用核无法区分，保证 DMA 读总能找到块的最新版本，DMA 写使所有过时副本失效。

然而，由于若干原因，为 DMA 控制器增加一致性缓存并不可取。第一，DMA 控制器的局部性模式与传统核非常不同，它们流式经过内存，几乎没有时间复用。因此，DMA 控制器几乎不需要比单个块更大的缓存。第二，当 DMA 控制器写块时，通常写整个块。因此，用 GetM 取块是浪费的，因为整个数据都会被覆盖。许多一致性协议用特殊一致性操作优化这种情形。我们可以设想向本引论协议增加新的 GetM-NoData 请求：它请求 M 权限但只期望确认消息而不是 Data 消息。其他协议使用特殊 PutNewData 消息，更新内存并使所有其他副本（包括处于 M 与 O 的副本）失效。

DMA 也可以在没有硬件缓存一致性的情况下工作，要求操作系统有选择地冲刷缓存。例如，在发起对页 P 的 DMA 之前，操作系统可以用类似于 TLB 击落的协议（或使用其他页冲刷硬件支持）强制所有缓存冲刷页 P。这种方法效率低，因此通常只在某些嵌入式系统中出现，因为即使页中没有任何块在任何缓存中，操作系统也必须保守地冲刷该页。

=== 多级缓存与层次化一致性协议

基线系统假定单个多核芯片带两级缓存：每个核的私有 L1 数据缓存，以及保存数据与指令的共享最后一级内存侧缓存（LLC）。但芯片与缓存的许多其他组合都是可能的。例如，Intel Nehalem 与 AMD Opteron 处理器支持带多个多核芯片以及额外一级私有（每核）L2 缓存的系统。图 9.2 图示含两个多核处理器的系统，每个处理器有两个核，在私有 L1 与共享 LLC 之间有私有 L2 缓存。

接下来讨论单个多核芯片上的多级缓存、含多个多核处理器的系统，以及层次化一致性协议。

*多级缓存。* 有多级缓存时，一致性协议必须确保所有这些缓存保持一致。也许最直接的方案是完全独立地对待每个缓存。例如，L1、L2 与 LLC 各自独立处理所有到来的一致性请求；这是 AMD Opteron 采用的方法 [1]。

然而，我们也可以设计缓存层次结构，使并非每个缓存都需要监听每个一致性请求。如第 8.6 节所讨论，一个关键设计选项是使哪些缓存具有包含性。如果 L2 包含 L1 缓存中块的超集，则 L2 是包含的。考虑包含式 L2 监听来自另一个核对块 B 的 GetM 的情形：如果 B 不在 L2 中，则无需再监听 L1 缓存，因为 B 不可能在其中任何一个；因此包含式 L2 可以充当过滤器，减少 L1 缓存必须监听的一致性请求流量。反之，如果 B 在 L2 中，则 B 也可能在 L1 缓存中，于是 L1 缓存也必须监听请求。这是 AMD Bulldozer 采用的方法。

包含性的好处——减少 L1 监听带宽——必须与包含块冗余存储浪费的空间权衡。如果缓存层次结构是独占的（即块在 L2 则不在 L1 缓存中）或非包含的（既不包含也不独占），则可以容纳更多不同块。不提供包含的另一个原因是避免维护包含的复杂性（即在 L2 逐出块时从 L1 使该块失效）。

#fig([9.2], [含多个多核芯片的系统。])[
  #canvas({
    import draw: *
    // 两个多核芯片及其片外内存
    for (x0, memx) in ((1.8, 0.15), (8.5, 14.25)) {
      rect((x0, 1.0), (x0 + 5.6, 5.9), fill: luma(242), stroke: 0.6pt + luma(70))
      content((x0 + 2.8, 5.55), anchor: "center", text(size: 7.4pt)[多核芯片])
      for dx in (1.5, 4.3) {
        circle((x0 + dx, 4.6), radius: 0.38, fill: white, stroke: 0.6pt + luma(40))
        content((x0 + dx, 4.6), anchor: "center", text(size: 6.6pt)[核])
        rect((x0 + dx - 0.55, 3.4), (x0 + dx + 0.55, 3.95), fill: white, stroke: 0.6pt + luma(40))
        content((x0 + dx, 3.675), anchor: "center", text(size: 6.8pt)[L1])
        rect((x0 + dx - 0.55, 2.35), (x0 + dx + 0.55, 2.9), fill: white, stroke: 0.6pt + luma(40))
        content((x0 + dx, 2.625), anchor: "center", text(size: 6.8pt)[L2])
      }
      rect((x0 + 1.25, 1.3), (x0 + 4.95, 1.9), fill: white, stroke: 0.6pt + luma(40))
      content((x0 + 3.1, 1.6), anchor: "center", text(size: 7pt)[LLC])
      // 片外内存与该芯片的 LLC 双向相连
      rect((memx, 1.25), (memx + 1.3, 2.05), fill: white, stroke: 0.6pt + luma(40))
      content((memx + 0.65, 1.65), anchor: "center", text(size: 6.6pt)[内存])
      let lx = if memx < 1 { x0 + 1.25 } else { x0 + 4.95 }
      let mx = if memx < 1 { memx + 1.32 } else { memx - 0.02 }
      line((mx, 1.72), (lx, 1.72), mark: (end: "stealth"), stroke: 0.55pt)
      line((lx, 1.45), (mx, 1.45), mark: (end: "stealth"), stroke: 0.55pt)
    }
    // 芯片间互连网络（与两芯片 LLC 双向相连）
    circle((7.95, 0.1), radius: (6.4, 0.45), fill: white, stroke: 0.6pt + luma(40))
    content((7.95, 0.1), anchor: "center", text(size: 7.2pt)[芯片间互连网络])
    for x in (4.9, 11.6) {
      line((x - 0.15, 0.96), (x - 0.15, 0.55), mark: (end: "stealth"), stroke: 0.55pt)
      line((x + 0.15, 0.55), (x + 0.15, 0.96), mark: (end: "stealth"), stroke: 0.55pt)
    }
  })
]

*多个多核处理器。* 可以通过组合多个多核处理器芯片构建更大系统。对可扩展系统的完整讨论超出本引论范围，但考察一个关键问题：如何使用 LLC。在单芯片系统中，LLC 是逻辑上与内存关联的内存侧缓存，因此就一致性而言基本可以忽略。在多芯片系统中，LLC 也可以看作存储层次的另一级。我们从给定芯片（“本地”芯片）及其本地内存的视角提出选项；其他芯片是“远程”芯片。LLC 可以用作：

- 持有最近从本地内存请求的块的内存侧缓存。请求可以仅来自本地芯片，或同时来自本地与远程芯片。
- 持有芯片上核最近请求的块的核侧缓存。LLC 中的块可以归属本芯片或其他芯片。此时一致性协议通常必须运行在多个多核芯片的 LLC 与内存之间。

LLC 也可以用于两种目的，采用混合方案。在混合方法中，体系结构设计师必须决定如何把 LLC 分配给这些不同需求。

*层次化一致性协议。* 前面各章描述的协议是扁平协议，即所有缓存控制器以相同方式对待单一一致性协议。然而，一旦引入多级缓存，就可能需要层次化一致性协议。

有些系统天然是层次化的，包括由多个多核芯片组成的系统。每个芯片内部可以有片内协议，芯片之间可以有跨芯片协议。能由片内协议满足的一致性请求不与跨芯片协议交互；只有当请求无法由芯片上的另一个节点满足时，才提升到跨芯片协议。

一个层次上协议的选择在很大程度上独立于另一层次的选择。例如，片内监听协议可以与跨芯片目录协议兼容。每个芯片需要一个目录控制器，把整个芯片视为目录协议中的单个节点。跨芯片目录协议可以与第 8 章呈现的某个目录协议相同，目录状态自然以粗粒度方式表示。另一种可能的层次化系统可以在片内与跨芯片协议中都使用目录协议，两个目录协议可以相同甚至不同。

层次化协议对层次化系统的一个优势是，它能以简单、可能不可扩展的片内设计用于商品芯片。设计芯片时，不必设计一个能扩展到系统中可能存在的最大核数的单一协议，这是有益的。这样的协议对绝大多数单芯片系统很可能过于复杂。

层次化系统有许多层次化协议实例。Sun Wildfire 原型 [5] 用高层目录协议连接多个监听系统。AlphaServer GS320 [4] 有两级目录协议，一级在每个四处理器块内，另一级跨这些块。Stanford DASH 机器 [10] 由多个监听系统组成，用高层目录协议连接。

在含数百或数千核的系统中，单一一致性协议可能没有太大意义。系统更可能（静态或动态地）划分为域，每个域运行独立工作负载或独立虚拟机。在这样的系统中，实现层次化协议可能有意义：优化域内共享，同时仍允许域间共享。Marty 与 Hill [13] 的近期工作在扁平设计的多核芯片上叠加层次化一致性协议。该设计使常见情形——域内共享——快速，同时仍允许跨域共享。

== 性能优化

优化一致性协议性能的研究已有很长历史。我们不进行高层综述，而聚焦于两个基本独立于底层一致性协议是监听还是目录的优化。为什么选这两个？因为它们有效，并且展示了可能的优化种类。

=== 迁移共享优化

在许多多线程程序中，常见现象是迁移共享（migratory sharing）。例如，一个核可能先读再写一个数据块，然后第二个核读并写它，依此类推。这种模式常来自临界区（例如锁变量本身），其中数据块从一个核迁移到另一个核。在典型协议中，每个核执行 GetS 事务读取数据，然后执行后续 GetM 事务获得对同一块的写权限。然而，如果系统能预测数据符合迁移共享模式，核可以在第一次读块时获得独占副本，从而降低访问数据的延迟与带宽 [2, 15, 17]。迁移优化类似于 E 状态优化，区别是它不仅当块在所有缓存中处于状态 I 时返回独占副本，而且当块在某个缓存中处于状态 M 时也需要返回独占副本。

优化迁移共享有两种基本方法。第一，用某种硬件预测器预测特定块表现出迁移共享模式，并在加载缺失时发出 GetM 而不是 GetS。该方法不需要改变一致性协议，但引入几个挑战：

- *预测迁移共享：* 必须设计硬件机制预测块何时正在进行迁移共享。简单方法是用表记录哪些块先用 GetS 获得然后被写，从而需要 GetM。每次加载缺失时，一致性控制器可以查询预测器判断块是否表现出迁移共享模式；若是，则可发出 GetM 请求而不是 GetS。
- *预测错误：* 如果块并未迁移，该优化可能损害性能。考虑系统中核只发出 GetM 请求的极端情形：这样的系统永远不允许对多个核以只读状态共享块。

或者，我们可以用额外 Migratory M（MM）状态扩展一致性协议。从一致性角度看，MM 状态等价于状态 M（脏、独占、被拥有），但它表示块是针对预测的迁移共享模式通过 GetS 获得的。如果本地核继续修改处于 MM 的块，强化迁移共享模式，则把块改为状态 M。如果处于状态 M 的核收到来自另一个核的 GetS，它预测访问将是迁移的，并发送独占数据（使自己的副本失效）。如果 Other-GetS 发现块处于状态 MM，则迁移模式已被打破，核发送共享副本并退回 S（或可能 O）。因此，如果许多核发出 GetS 请求（没有后续存储与 GetM 请求），所有核都会收到 S 副本。

迁移共享只是诸多现象中的一个例子：若能检测，就可利用来提升一致性协议性能。已有许多针对特定现象的方案，以及更通用的预测一致性事件方法 [14]。

=== 伪共享优化

困扰一致性协议的一个性能问题可能是伪共享（false sharing）。当两个核读写恰好位于同一缓存块上的不同数据时，就发生伪共享。尽管各核实际上并未共享该块上的数据（即共享是假的），核之间仍可能为该块产生大量一致性流量。当核等待一致性权限访问块时，这种一致性流量损害性能，并增加互连网络负载。伪共享发生的可能性取决于块大小（更大的块可容纳更多无关数据，因此更容易伪共享）与工作负载。至少有两种优化可减轻伪共享影响。

*子块一致性。* 不减小块大小，我们可以在更细的子块粒度上执行一致性 [7]。因此，一个缓存块可以不同子块具有不同一致性状态。子块划分减少伪共享，但需要每块额外状态位保存子块状态。

*推测。* 体系结构设计师可以开发硬件机制，预测缓存中无效块何时是伪共享的受害者 [6]。如果预测器认为块无效是由于伪共享，核可以在获得块的一致性权限之前推测地使用块中数据。如果预测正确，该推测克服伪共享的延迟惩罚，但不减少互连网络上的流量。

== 维持活性

第 2 章定义了一致性及一致性协议必须维护的不变量。这些不变量是安全性不变量；若维护这些不变量，协议就永不允许不安全（错误）行为。说起来容易，提供安全性很容易，因为拔掉电源的计算机从不做错事！关键是同时提供安全性与活性，其中活性要求防止三类情形：死锁、活锁与饥饿。

=== 死锁

如第 8.2.3 节简要讨论，死锁是两个或多个参与者相互等待对方执行某动作、因而永远无法推进的情形。通常，死锁源于资源依赖的环。考虑两个节点 A、B 和两个资源 X、Y 的简单情形。假定 A 持有资源 Y，B 持有资源 X。如果 A 请求 X，B 请求 Y，那么除非某个节点放弃已持有的资源，两个节点将死锁。图 9.3 图示该循环依赖图。更一般地，死锁可源于涉及许多节点与资源的环。注意部分死锁（例如仅 A、B 之间死锁的简单情形）在其他节点等待死锁节点执行动作（例如节点 C 请求资源 X）时，可能很快变成整个系统死锁。

#fig([9.3], [循环资源依赖导致的死锁示例。圆形是节点，方形是资源。终止于资源的弧表示对该资源的请求；始于资源的弧表示该资源的持有者。])[
  #canvas({
    import draw: *
    // 节点 A、B（圆形）与资源 X、Y（方形）
    circle((1.8, 3.6), radius: 0.42, fill: white, stroke: 0.6pt + luma(40))
    content((1.8, 3.6), anchor: "center", text(size: 7pt)[A])
    rect((4.35, 3.12), (5.25, 4.02), fill: luma(235), stroke: 0.6pt + luma(40))
    content((4.8, 3.57), anchor: "center", text(size: 7pt)[X])
    circle((4.8, 0.95), radius: 0.42, fill: white, stroke: 0.6pt + luma(40))
    content((4.8, 0.95), anchor: "center", text(size: 7pt)[B])
    rect((1.35, 0.5), (2.25, 1.4), fill: luma(235), stroke: 0.6pt + luma(40))
    content((1.8, 0.95), anchor: "center", text(size: 7pt)[Y])
    // 请求（终止于资源）：A 请求 X，B 请求 Y
    _arrow((2.23, 3.58), (4.33, 3.58), stroke: 0.55pt)
    content((3.28, 3.86), anchor: "center", text(size: 6.6pt, style: "italic")[A 请求 X])
    _arrow((4.37, 0.95), (2.27, 0.95), stroke: 0.55pt)
    content((3.32, 0.64), anchor: "center", text(size: 6.6pt, style: "italic")[B 请求 Y])
    // 持有（始于资源）：X 被 B 持有，Y 被 A 持有
    _arrow((4.8, 3.03), (4.8, 1.38), stroke: 0.55pt)
    content((4.95, 2.2), anchor: "west", text(size: 6.6pt, style: "italic")[B 持有 X])
    _arrow((1.8, 1.42), (1.8, 3.17), stroke: 0.55pt)
    content((1.95, 2.2), anchor: "west", text(size: 6.6pt, style: "italic")[A 持有 Y])
  })
]

*协议死锁。* 在一致性协议中，死锁可发生在协议层、缓存资源分配以及网络中。协议死锁发生在一致性控制器等待永远不会发送的消息时。例如，考虑一个（有缺陷的）目录协议：发送 PutS 后不等待 Put-Ack，而是立即迁移到状态 I。如果目录控制器在向核 C0 发送 Inv（例如响应核 C1 的 GetM 请求）的同时，核 C0 向目录发送 PutS，则 C1 将永远得不到来自 C0 的 Inv-Ack，从而在等待中死锁。此类死锁代表协议错误，通常源于未测试的竞争条件。

*缓存资源死锁。* 缓存资源死锁发生在缓存控制器必须在执行某动作前分配资源时。这些死锁通常发生在处理另一个核的请求时或写回时。例如，考虑一个缓存控制器有一组共享缓冲区（例如事务缓冲区项 TBE），既可在核发起一致性请求时分配，也可在服务另一个核的请求时分配。如果核发出足够多的一致性请求耗尽所有缓冲区，那么在完成自己某个请求之前它无法处理另一个核的请求。如果所有核都达到该状态，系统就死锁。

*协议相关的网络死锁。* 网络死锁有两个原因：有缺陷路由算法导致的死锁（与消息类型和一致性协议无关），以及一致性协议运行期间交换的特定消息导致的网络死锁。这里聚焦后一类协议相关网络死锁。考虑一个目录协议，请求消息可导致转发请求，转发请求可导致响应。协议必须确保三个不变量以避免循环依赖进而死锁。

#keybox([边栏：虚拟网络])[
  可以不使用物理分离的网络，而使用不同的虚拟网络。考虑两个核用单条点对点链路连接。链路两端各有一个 FIFO 队列，在接收核处理之前保存到来消息。该单一网络如图 9.4(a) 所示。要添加另一个物理网络（图 9.4(b)），需复制链路与 FIFO 队列：请求在一个物理网络上传输，应答在另一个物理网络上传输。

  为避免复制链路与交换机（图中未显示交换机）的成本，我们可以添加虚拟网络，如图 9.4(c) 所示。虚拟网络的唯一成本是网络中每个交换机与端点处额外的 FIFO 队列。在该例中添加第二个虚拟网络使请求不会卡在应答后面。

  虚拟网络与虚拟通道 [3] 相关，有些论文互换使用这两个术语。不过我们倾向区分它们，因为它们解决不同类型的死锁。虚拟网络防止不同类别消息相互阻塞，从而避免消息级死锁。

  虚拟通道用在网络层，避免路由导致的死锁，与消息类型无关。为避免路由死锁，消息在多个虚拟通道上传输（例如 2D 环面中向西传输的消息可能被要求使用虚拟通道 2）。虚拟通道与虚拟网络一样，实现为网络中每个交换机与端点处额外的 FIFO 队列。虚拟通道与虚拟网络正交；每个虚拟网络可以有一些虚拟通道以避免路由死锁。
]

#fig([9.4], [虚拟网络。])[
  #canvas({
    import draw: *
    // 队列：输出端封闭（有竖线），输入端开放；双消息队列中间有分隔竖线
    let q(x0, x1, y0, y1, out: "right", l1: none, l2: none) = {
      line((x0, y1), (x1, y1), stroke: 0.55pt)
      line((x0, y0), (x1, y0), stroke: 0.55pt)
      let mid = (x0 + x1) / 2
      if out == "right" { line((x1, y0), (x1, y1), stroke: 0.55pt) } else { line((x0, y0), (x0, y1), stroke: 0.55pt) }
      if l2 != none {
        line((mid, y0), (mid, y1), stroke: 0.55pt)
        let xa = x0 + (x1 - x0) * 0.27
        let xb = x0 + (x1 - x0) * 0.74
        content((xa, (y0 + y1) / 2), anchor: "center", text(size: 6.4pt, l1))
        content((xb, (y0 + y1) / 2), anchor: "center", text(size: 6.4pt, l2))
      } else {
        content((mid, (y0 + y1) / 2), anchor: "center", text(size: 6.4pt, l1))
      }
    }
    // 外框
    rect((0.15, 0.12), (14.85, 12.35), fill: none, stroke: 0.7pt + luma(20))

    // ===== (a) 一个网络 =====
    circle((5.3, 10.35), radius: 0.44, fill: white, stroke: 0.6pt + luma(40))
    content((5.3, 10.35), anchor: "center", text(size: 6.6pt)[核 C1])
    circle((2.0, 8.35), radius: 0.44, fill: white, stroke: 0.6pt + luma(40))
    content((2.0, 8.35), anchor: "center", text(size: 6.6pt)[核 C2])
    q(1.1, 4.0, 9.95, 10.95, out: "right", l1: [B 的\ 应答], l2: [A 的\ 请求])
    _arrow((4.05, 10.45), (4.78, 10.4), stroke: 0.55pt)
    q(3.3, 6.4, 7.55, 8.55, out: "left", l1: [B 的\ 请求], l2: [A 的\ 应答])
    _arrow((3.25, 8.05), (2.52, 8.3), stroke: 0.55pt)
    // C2 的输出绕到左上队列的输入端
    line((1.55, 8.35), (0.75, 8.35), (0.75, 10.45), (1.05, 10.45), stroke: 0.55pt)
    _arrow((0.95, 10.45), (1.12, 10.45), stroke: 0.55pt)
    // C1 的输出绕到右下队列的输入端
    line((5.78, 10.35), (6.7, 10.35), (6.7, 8.05), (6.45, 8.05), stroke: 0.55pt)
    _arrow((6.5, 8.05), (6.38, 8.05), stroke: 0.55pt)
    content((2.55, 6.75), anchor: "center", text(size: 7pt)[(a) 一个网络])

    // ===== (b) 两个物理网络 =====
    circle((11.2, 10.55), radius: 0.44, fill: white, stroke: 0.6pt + luma(40))
    content((11.2, 10.55), anchor: "center", text(size: 6.6pt)[核 C1])
    circle((9.4, 8.25), radius: 0.44, fill: white, stroke: 0.6pt + luma(40))
    content((9.4, 8.25), anchor: "center", text(size: 6.6pt)[核 C2])
    q(7.6, 9.0, 10.35, 11.35, out: "right", l1: [A 的\ 请求])
    q(7.6, 9.0, 9.2, 10.2, out: "right", l1: [B 的\ 应答])
    _arrow((9.05, 10.85), (10.72, 10.65), stroke: 0.55pt)
    _arrow((9.05, 9.7), (10.8, 10.35), stroke: 0.55pt)
    line((8.95, 8.25), (7.0, 8.25), (7.0, 10.85), (7.35, 10.85), stroke: 0.55pt)
    _arrow((7.4, 10.85), (7.58, 10.85), stroke: 0.55pt)
    line((7.0, 9.7), (7.35, 9.7), stroke: 0.55pt)
    _arrow((7.4, 9.7), (7.58, 9.7), stroke: 0.55pt)
    q(10.9, 12.5, 7.6, 8.5, out: "left", l1: [B 的\ 请求])
    q(10.9, 12.5, 6.35, 7.25, out: "left", l1: [A 的\ 应答])
    _arrow((10.85, 8.05), (9.85, 8.25), stroke: 0.55pt)
    _arrow((10.85, 6.8), (9.88, 8.12), stroke: 0.55pt)
    line((11.68, 10.55), (13.7, 10.55), (13.7, 8.05), (12.55, 8.05), stroke: 0.55pt)
    _arrow((12.6, 8.05), (12.48, 8.05), stroke: 0.55pt)
    line((13.7, 6.8), (12.55, 6.8), stroke: 0.55pt)
    _arrow((12.6, 6.8), (12.48, 6.8), stroke: 0.55pt)
    content((9.15, 5.85), anchor: "center", text(size: 7pt)[(b) 两个物理网络])

    // ===== (c) 两个虚拟网络 =====
    circle((11.2, 4.5), radius: 0.44, fill: white, stroke: 0.6pt + luma(40))
    content((11.2, 4.5), anchor: "center", text(size: 6.6pt)[核 C1])
    circle((8.0, 2.85), radius: 0.44, fill: white, stroke: 0.6pt + luma(40))
    content((8.0, 2.85), anchor: "center", text(size: 6.6pt)[核 C2])
    q(4.4, 6.8, 4.45, 5.35, out: "right", l1: [A 的\ 请求])
    q(4.4, 6.8, 3.35, 4.25, out: "right", l1: [B 的\ 应答])
    _arrow((6.85, 4.9), (10.73, 4.6), stroke: 0.55pt)
    _arrow((6.85, 3.8), (10.75, 4.3), stroke: 0.55pt)
    // C2 的输出在左侧分叉为请求、应答两条虚拟网络
    line((7.54, 2.85), (2.4, 2.85), (2.4, 4.35), stroke: 0.55pt)
    _arrow((2.4, 4.35), (4.36, 4.9), bend: -0.15, stroke: 0.55pt)
    _arrow((2.4, 4.35), (4.36, 3.8), bend: 0.15, stroke: 0.55pt)
    content((3.4, 5.12), anchor: "center", text(size: 6.4pt, style: "italic")[请求])
    content((3.4, 3.58), anchor: "center", text(size: 6.4pt, style: "italic")[应答])
    q(9.6, 11.9, 1.7, 2.65, out: "left", l1: [B 的\ 请求])
    q(9.6, 11.9, 0.6, 1.55, out: "left", l1: [A 的\ 应答])
    _arrow((9.55, 2.18), (8.47, 2.77), stroke: 0.55pt)
    _arrow((9.55, 1.08), (8.48, 2.62), stroke: 0.55pt)
    // C1 的输出在右侧分叉为请求、应答两条虚拟网络
    line((11.64, 4.5), (12.95, 4.5), (12.95, 1.72), stroke: 0.55pt)
    _arrow((12.95, 1.72), (11.96, 2.2), bend: 0.15, stroke: 0.55pt)
    _arrow((12.95, 1.72), (11.96, 1.1), bend: -0.15, stroke: 0.55pt)
    content((12.5, 2.55), anchor: "center", text(size: 6.4pt, style: "italic")[请求])
    content((12.45, 0.85), anchor: "center", text(size: 6.4pt, style: "italic")[应答])
    content((8.0, 0.25), anchor: "center", text(size: 7pt)[(c) 两个虚拟网络])
  })
]

三个不变量是：

- 如第 8.2.3 节所解释，每类消息必须在其自己的网络上传输。网络可以是物理或虚拟的（见“虚拟网络”边栏），关键是避免一类消息在 FIFO 缓冲区中卡在另一类消息后面。在此例中，请求、转发请求与响应都在单独网络上传输。因此一致性控制器有三个到来 FIFO，每个网络一个。
- 消息类必须有依赖顺序。如果类别 A 的消息能导致一致性控制器发出类别 B 的消息，则一致性控制器不得在等待类别 A 消息时停顿类别 B 到来消息的处理。在目录例子中，一致性控制器不能在等待请求到达时停顿转发请求的处理，也不能在等待转发请求时停顿响应的处理。
- 该依赖链中最后一类消息——在目录例子中是响应消息——必须总能被“消化”。即如果一致性控制器收到响应消息，不能有任何消息类阻止它从到来队列中移除。

这三个不变量消除出现环的可能性。尽管请求可以在等待响应或转发请求时停顿，但每个请求最终都会被处理，因为响应与转发请求的数量受未决事务数量限制。

=== 活锁

活锁是两个或多个参与者执行动作并改变状态、却永远无法推进的情形。活锁是饥饿的特例，下一节讨论。活锁最常出现在使用否定确认消息（NACK）的一致性协议中。节点可能发出一致性请求却收到 NACK，促使重试。如果争用或与另一节点的某种可重复竞争导致该情形无限重复，节点就活锁。本引论协议不使用 NACK，因此我们聚焦于这些协议中可能出现的另一个著名活锁场景，涉及一致性权限。

这种活锁原因是所谓的“脆弱窗口”问题 [8]，表 9.1 给出一个例子。考虑监听协议：核 C1 为块 B 发出 GetS 请求并把 B 状态改为 ISAD（处于 I，正前往 S，等待 Own-GetS 与数据）。稍后某时刻，C1 在总线上观察到自己的 Own-GetS 并把 B 状态改为 ISD。在 B 进入 ISD 与 C1 收到数据响应之间，C1 可能观察到总线上来自另一个核对 B 的 GetM 请求。在优化协议中（如第 7.5.5 节协议），如果 GetM 在状态 ISD 时到达，C1 把 B 状态改为 ISDI。在该瞬态中，当 C1 稍后收到数据响应时，把 B 状态改为 I。因为 C1 无法对处于 I 的块执行加载，它必须为 B 再发 GetS。然而，下一个 GetS 同样易受脆弱窗口问题影响，因此 C1 可能永远无法取得进展。核仍在活动，因此系统未死锁，但永远无法推进。有些反常的是，这种情形最可能出现在高度争用的块上，这意味着大多数或所有核可能同时卡住，从而系统可能活锁。

该脆弱窗口可以通过要求 C1 在收到数据响应时至少执行一次加载来关闭。这次加载在逻辑上看起来发生在 C1 的 GetS 被排序的时刻（例如监听协议中在总线上），因此不违反一致性。然而，如果不满足某些条件，执行这次加载可能违反内存一致性模型。满足这些条件有时称为 Peekaboo 问题，边栏更详细讨论。

#tab([9.1], [监听协议中核 C1 试图加载块 B 的活锁示例。])[ #text(size: 7.4pt)[#tbl-9x1()] ]

#keybox([边栏：Peekaboo 一致性问题])[
  表 9.2 展示有时称为 Peekaboo 一致性问题。该例中位置 A 与 B 初值为 0，核 C0 先写 A 再写 B，核 C1 先读 B 再读 A。在 SC 与 TSO 内存一致性模型下，唯一非法结果是 r1=1 且 r2=0。该示例执行使用第 8.7.2 节的优化目录协议，但省略目录控制器动作（与例子无关）。PrefetchS 是该例中唯一的新操作：如果可读块尚未驻留在缓存中，则发出 GetS 请求。

  当块被预取、在收到权限之前失效、随后发生需求引用（由加载或存储要求，而非预取）时，就产生 Peekaboo 问题。如果我们在预取但已失效的 Data 到达时执行需求引用，那么需求引用实际上在块失效时就被排序了。在该例中，C1 的加载 A 实际在时刻 4（C1 收到块 A 的 Inv 时）被排序，而 C1 程序顺序中较早的加载 B 在时刻 7 被排序。重排这两个加载违反 SC 与 TSO。注意，无论预取操作来自显式预取指令、硬件预取器还是推测执行，该问题都可能发生；在优化监听协议（如第 7.5.5 节）中也可能发生。

  Peekaboo 问题最简单的解决方案是：当且仅当该加载在一致性请求首次发出时是程序顺序中最老的加载，才在脆弱窗口中执行加载。换言之，仅当 Peekaboo 加载之前程序顺序中的所有加载和存储都已在该 Peekaboo 加载的一致性请求首次发出之前执行时，才允许该加载访问被失效的数据 [11]。为什么该方案充分的完整分析见 Manerkar 等人 [11]，但直觉上，如果核按需求缺失顺序一次发出一个一致性请求，就不会出现问题。
]

#tab([9.2], [Peekaboo 一致性问题示例。])[ #text(size: 7pt)[#tbl-9x2()] ]

同样的脆弱窗口也存在于对处于 IMDS、IMDSI 或 IMDI 的块的存储。在这些情形中，对块的存储永远不会执行，因为事务结束时块状态为 I 或 S，不足以执行存储。幸运的是，我们为 ISDI 中加载给出的相同解决方案也适用于这些状态中的存储。发出 GetM 的核在收到数据时必须至少执行一次存储，并且核必须把新写入的数据转发给在观察到自己的 GetM 与收到响应数据之间以 S 和/或 M 请求该块的另一个（些）核。注意，避免 Peekaboo 问题所需的相同限制仍适用：当且仅当该存储在一致性请求发出时是程序顺序中最老的加载或存储时，才执行该存储。

=== 饥饿

饥饿是一个或多个核无法取得进展，而其他核仍在积极取得进展的情形。未取得进展的核被称为饥饿。饥饿有几个根本原因，但往往归为两类：不公平仲裁与错误使用否定确认。

当至少一个核无法获得关键资源，因为该资源总被其他核获得或持有时，就可能发生饥饿。经典例子是总线监听协议中不公平的总线仲裁机制。考虑按固定优先级顺序授予总线访问权的总线。如果核 C1 希望发出请求，它可以发出请求；如果 C2 希望发出请求，只有在 C1 没有先请求总线时它才能发出；C3 必须让位于 C1 与 C2，依此类推。在这样的系统中，低优先级核可能永远无法获得发出请求的许可，从而饥饿。这一著名问题也有著名解决方案：公平仲裁。

另一类主要饥饿原因是一致性协议中错误使用否定确认（NACK）。在某些协议中，收到一致性请求的一致性控制器可以向请求者发送 NACK（常作动词用，称“控制器 NACK 了该请求”），告知请求者请求未被满足、必须重发。协议一般用 NACK 简化所请求块另有事务在进行的情形。例如，在某些目录协议中，如果所请求块已处于事务中，目录可以 NACK 请求。用 NACK 解决这些协议竞争条件，至少初看概念上比设计协议处理这些罕见而复杂的情形更容易。然而挑战在于确保被 NACK 的请求最终成功。要保证没有饥饿，无论多少核同时请求同一块，都是具有挑战性的；本引论的一位作者坦承曾设计过使用 NACK 却导致饥饿的协议。

== 令牌一致性

直到相当近期，一致性协议可分类为监听、目录或二者混合。每类都有许多变体，也有若干混合，但协议根本上都是监听与目录的某种组合。2003 年，Martin 等人提出第三种协议分类，称为令牌一致性（Token Coherence）[12]。令牌一致性（TC）背后有两个关键思想。

TC 协议把令牌与每个块关联，而不是状态位。每块有固定数量的令牌，核可以交换——但不能创建或销毁——这些令牌。拥有块一个或多个令牌的核可以读块；拥有块全部令牌的核可以读写块。

TC 协议由两个不同部分组成：正确性基底（correctness substrate）与性能协议（performance protocol）。正确性基底负责确保安全性（令牌守恒）与活性（所有请求最终被满足）。性能协议规定缓存缺失时缓存控制器做什么。例如，在 TokenB 性能协议中，所有一致性请求都广播；在 TokenM 协议中，一致性请求多播到预测的共享者集合。

令牌一致性涵盖监听与目录协议，因为监听与目录协议可以解释为 TC 协议。例如，MSI 监听协议等价于采用广播性能协议的 TC 协议：MSI 状态等价于核拥有块的全部/部分/零个令牌。

== 一致性的未来

几乎自缓存一致性发明以来，就有人预测它很快就会消失，因为它增加硬件成本来存储额外状态、发送额外消息并验证一切正确。然而我们预测一致性仍将被普遍实现，因为在我们看来，处理不一致的软件成本往往相当大，而且由更广泛的软件工程师群体承担，而不是由面对一致性实现的少数硬件设计师承担。支持这一论断的一个证据是近期异构系统对一致性的采用，下一章将讨论。不过，与第 6 章至第 9 章讨论的协议不同，我们将看到异构系统适合采用一致性导向的缓存一致性协议，而不是不依赖一致性的一致性协议。\ #footnote[回想在一致性导向的一致性协议（第 2.3 节）中，缓存一致性与内存一致性没有清晰分离。]

#heading(level: 2, numbering: none)[参考文献]

#refs-list[
[1] P. Conway and B. Hughes. The AMD Opteron northbridge architecture. *IEEE Micro*, 27(2):10–21, March/April 2007. DOI: 10.1109/mm.2007.43.

[2] A. L. Cox and R. J. Fowler. Adaptive cache coherency for detecting migratory shared data. In *Proc. of the 20th Annual International Symposium on Computer Architecture*, pp. 98–108, May 1993. DOI: 10.1109/isca.1993.698549.

[3] W. J. Dally. Virtual channel flow control. *IEEE Transactions on Parallel and Distributed Systems*, 3(2):194–205, March 1992. DOI: 10.1109/71.127260.

[4] K. Gharachorloo, M. Sharma, S. Steely, and S. V. Doren. Architecture and design of AlphaServer GS320. In *Proc. of the 9th International Conference on Architectural Support for Programming Languages and Operating Systems*, pp. 13–24, November 2000. DOI: 10.1145/378993.378997.

[5] E. Hagersten and M. Koster. WildFire: A scalable path for SMPs. In *Proc. of the 5th IEEE Symposium on High-Performance Computer Architecture*, pp. 172–81, January 1999. DOI: 10.1109/hpca.1999.744361.

[6] J. Huh, J. Chang, D. Burger, and G. S. Sohi. Coherence decoupling: Making use of incoherence. In *Proc. of the 11th International Conference on Architectural Support for Programming Languages and Operating Systems*, October 2004. DOI: 10.1145/1024393.1024406.

[7] M. Kadiyala and L. N. Bhuyan. A dynamic cache sub-block design to reduce false sharing. In *Proc. of the International Conference on Computer Design*, 1995. DOI: 10.1109/iccd.1995.528827.

[8] J. Kubiatowicz, D. Chaiken, and A. Agarwal. Closing the window of vulnerability in multiphase memory transactions. In *Proc. of the 5th International Conference on Architectural Support for Programming Languages and Operating Systems*, pp. 274–84, October 1992. DOI: 10.1145/143365.143540.

[9] H. Q. Le et al. IBM POWER6 microarchitecture. *IBM Journal of Research and Development*, 51(6), 2007. DOI: 10.1147/rd.516.0639.

[10] D. Lenoski, J. Laudon, K. Gharachorloo, A. Gupta, and J. Hennessy. The directory-based cache coherence protocol for the DASH multiprocessor. In *Proc. of the 17th Annual International Symposium on Computer Architecture*, pp. 148–59, May 1990. DOI: 10.1109/isca.1990.134520.

[11] Y. A. Manerkar, D. Lustig, M. Pellauer, and M. Martonosi. CCICheck: Using hb graphs to verify the coherence-consistency interface. In *Proc. of the 48th International Symposium on Microarchitecture*, 2015. DOI: 10.1145/2830772.2830782.

[12] M. M. K. Martin, M. D. Hill, and D. A. Wood. Token coherence: Decoupling performance and correctness. In *Proc. of the 30th Annual International Symposium on Computer Architecture*, June 2003. DOI: 10.1109/isca.2003.1206999.

[13] M. R. Marty and M. D. Hill. Virtual hierarchies to support server consolidation. In *Proc. of the 34th Annual International Symposium on Computer Architecture*, June 2007. DOI: 10.1145/1250662.1250670.

[14] S. S. Mukherjee and M. D. Hill. Using prediction to accelerate coherence protocols. In *Proc. of the 25th Annual International Symposium on Computer Architecture*, pp. 179–90, June 1998. DOI: 10.1109/isca.1998.694773.

[15] J. Nilsson and F. Dahlgren. Improving performance of load-store sequences for transaction processing workloads on multiprocessors. In *Proc. of the International Conference on Parallel Processing*, pp. 246–55, September 1999. DOI: 10.1109/icpp.1999.797410.

[16] B. F. Romanescu, A. R. Lebeck, D. J. Sorin, and A. Bracy. UNified instruction/translation/data (UNITD) coherence: One protocol to rule them all. In *Proc. of the 15th International Symposium on High-Performance Computer Architecture*, January 2010. DOI: 10.1109/hpca.2010.5416643.

[17] P. Stenström, M. Brorsson, and L. Sandberg. An adaptive cache coherence protocol optimized for migratory sharing. In *Proc. of the 20th Annual International Symposium on Computer Architecture*, pp. 109–18, May 1993. DOI: 10.1109/isca.1993.698550.

[18] P. J. Teller. Translation-lookaside buffer consistency. *IEEE Computer*, 23(6), pp. 26–36, June 1990. DOI: 10.1109/2.55498.
]
