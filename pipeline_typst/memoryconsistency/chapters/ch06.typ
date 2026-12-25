#import "../style.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

= 一致性协议

本章回到第 2 章引入的缓存一致性主题。我们在第 2 章定义了一致性，以理解它在支持一致性模型中的作用，但没有深入探讨具体一致性协议如何工作或如何实现。本章先总体讨论一致性协议，再在接下来两章转向具体协议类别。我们从第 6.1 节给出一致性协议如何工作的总体图景开始，然后第 6.2 节展示如何规约协议。第 6.3 节给出一个简单具体的一致性协议示例，第 6.4 节探讨协议设计空间。

== 总体图景

一致性协议的目标是通过实现第 2.3 节引入并在此重述的不变量来维护一致性。

+ *单写者、多读者（SWMR）不变量。* 对任意内存位置 A，在任意给定（逻辑）时刻，只存在一个可以写 A（并且也可以读 A）的核，或者存在若干只能读 A 的核。
+ *数据值不变量。* 某个内存位置在某个纪元开始时的值，等于它在上一个读写纪元结束时的值。

为实现这些不变量，我们为每个存储结构——每个缓存以及 LLC/内存——关联一个有限状态机，称为*一致性控制器*。这些一致性控制器的集合构成一个分布式系统，其中各控制器相互交换消息，以确保对每个块而言，SWMR 与数据值不变量始终得到维护。这些有限状态机之间的交互由一致性协议规定。

一致性控制器有若干职责。缓存处的一致性控制器称为*缓存控制器*，如图 6.1 所示。缓存控制器必须服务两个来源的请求。在“核侧”，缓存控制器与处理器核接口：控制器接受来自核的加载和存储，并向核返回加载值。缓存缺失使控制器发起一次一致性事务，即为核所访问位置所在的块发出一个一致性请求（例如请求只读权限）。该一致性请求经互连网络发送给一个或多个一致性控制器。一次*事务*由请求以及为满足该请求而交换的其他消息（例如从另一个一致性控制器发给请求者的数据响应消息）组成。事务的类型以及每次事务中发送的消息取决于具体的一致性协议。

#fig([6.1], [缓存控制器。])[
  #canvas({
    import draw: *
    // 核（位于缓存控制器正上方）
    circle((4.6, 5.4), radius: 0.7, fill: white, stroke: 0.5pt + luma(90))
    content((4.6, 5.4), anchor: "center", text(size: 8pt)[核])
    // 缓存控制器
    rect((3.4, 2.95), (5.8, 4.0), fill: white, stroke: 0.6pt + luma(90))
    content((4.6, 3.475), anchor: "center", text(size: 7.6pt)[缓存\ 控制器])
    // 缓存（位于控制器右侧，竖向较高）
    rect((6.9, 2.55), (8.9, 4.45), fill: white, stroke: 0.5pt + luma(90))
    content((7.9, 3.5), anchor: "center", text(size: 8pt)[缓存])
    // 核侧：左侧向下为加载和存储，右侧向上为加载的值
    line((4.35, 4.62), (4.35, 4.03), mark: (end: "stealth"), stroke: 0.5pt)
    content((4.2, 4.33), anchor: "east", text(size: 7.2pt, align(right)[加载和\ 存储]))
    line((4.85, 4.03), (4.85, 4.62), mark: (end: "stealth"), stroke: 0.5pt)
    content((5.0, 4.33), anchor: "west", text(size: 7.2pt, align(left)[加载的\ 值]))
    // 缓存控制器与缓存之间的双向箭头
    line((5.85, 3.5), (6.85, 3.5), stroke: 0.5pt, mark: (start: "stealth", end: "stealth"))
    // 核侧 / 网络侧标注与分隔虚线
    content((1.9, 4.45), anchor: "center", text(size: 7.6pt, align(center)[核\ 侧]))
    content((1.9, 3.2), anchor: "center", text(size: 7.6pt, align(center)[网络\ 侧]))
    line((1.4, 3.85), (2.5, 3.85), stroke: (paint: luma(100), thickness: 0.5pt, dash: "dashed"))
    // 互连网络
    circle((4.6, 1.35), radius: (2.6, 0.38), fill: white, stroke: 0.5pt + luma(90))
    content((4.6, 1.35), anchor: "center", text(size: 8pt)[互连网络])
    // 网络侧：左侧向下为发出的一致性请求与响应，右侧向上为收到的一致性请求与响应
    line((4.35, 2.92), (4.35, 1.77), mark: (end: "stealth"), stroke: 0.5pt)
    content((4.2, 2.3), anchor: "east", text(size: 7.1pt, align(right)[发出的\ 一致性请求\ 与响应]))
    line((4.85, 1.77), (4.85, 2.92), mark: (end: "stealth"), stroke: 0.5pt)
    content((5.0, 2.3), anchor: "west", text(size: 7.1pt, align(left)[收到的\ 一致性请求\ 与响应]))
  })
]

在缓存控制器的“网络侧”，缓存控制器通过互连网络与系统其余部分接口。控制器接收并处理送达的一致性请求与一致性响应。与核侧一样，对到来的一致性消息的处理取决于具体的一致性协议。

位于 LLC/内存处的一致性控制器称为*内存控制器*，如图 6.2 所示。内存控制器与缓存控制器相似，只是通常只有网络侧。因此，它不（代表加载或存储）发出缓存一致性请求，也不接收缓存一致性响应。其他代理（例如 I/O 设备）可能根据自身具体需求表现得像缓存控制器、内存控制器或二者兼有。

每个一致性控制器实现一组有限状态机——逻辑上每块一个独立但相同的有限状态机——并根据块的状态接收和处理*事件*（例如到来的一致性消息）。当类型为 E 的事件（例如从核到缓存控制器的存储请求）作用于块 B 时，一致性控制器采取行动（例如发出请求读写权限的一致性请求），这些行动是 E 与 B 的状态（例如只读）的函数。采取这些行动之后，控制器可能改变 B 的状态。

#fig([6.2], [内存控制器。])[
  #canvas({
    import draw: *
    // LLC/内存控制器
    rect((3.2, 2.95), (5.8, 4.0), fill: white, stroke: 0.6pt + luma(90))
    content((4.5, 3.475), anchor: "center", text(size: 7.6pt)[LLC/内存\ 控制器])
    // 内存（位于控制器右侧的高矩形）
    rect((6.7, 2.35), (8.3, 4.6), fill: white, stroke: 0.5pt + luma(90))
    content((7.5, 3.475), anchor: "center", text(size: 8pt)[内存])
    line((5.85, 3.475), (6.65, 3.475), stroke: 0.5pt, mark: (start: "stealth", end: "stealth"))
    // 网络侧标注与分隔虚线
    content((1.85, 3.45), anchor: "center", text(size: 7.6pt, align(center)[网络\ 侧]))
    line((1.3, 3.85), (2.5, 3.85), stroke: (paint: luma(100), thickness: 0.5pt, dash: "dashed"))
    // 互连网络
    circle((4.5, 1.35), radius: (2.6, 0.38), fill: white, stroke: 0.5pt + luma(90))
    content((4.5, 1.35), anchor: "center", text(size: 8pt)[互连网络])
    // 网络侧：左侧向下为发出的一致性响应，右侧向上为收到的一致性请求
    line((4.25, 2.92), (4.25, 1.77), mark: (end: "stealth"), stroke: 0.5pt)
    content((4.1, 2.3), anchor: "east", text(size: 7.1pt, align(right)[发出的\ 一致性响应]))
    line((4.75, 1.77), (4.75, 2.92), mark: (end: "stealth"), stroke: 0.5pt)
    content((4.9, 2.3), anchor: "west", text(size: 7.1pt, align(left)[收到的\ 一致性请求]))
  })
]

== 规约一致性协议

我们通过规约一致性控制器来规约一致性协议。可以用许多方式规约一致性控制器，但一致性控制器的特定行为很适合表格规约 [9]。如表 6.1 所示，可以把控制器规约为一个表，其中行对应块状态，列对应事件。我们把表中一个状态/事件表项称为一个*迁移*；针对块 B 的事件 E 的迁移由 (a) 事件 E 发生时采取的动作和 (b) 块 B 的下一个状态组成。我们用“动作/下一状态”的格式表示迁移；如果下一状态就是当前状态，可以省略“下一状态”部分。作为表 6.1 中迁移的一个例子，如果从核收到对块 B 的存储请求且块 B 处于只读状态（RO），则表中显示控制器的迁移将是执行动作“发出请求读写权限的一致性请求（针对块 B）”并把块 B 的状态改为 RW。

表 6.1 中的示例出于简化故意不完整，但它展示表格规约方法捕捉一致性控制器行为的能力。要规约一个一致性协议，我们只需完整规定缓存控制器与内存控制器的表。

一致性协议之间的差异在于控制器规约的差异，包括不同的块状态集合、事务集合、事件集合与迁移集合。第 6.4 节将探讨这些方面的设计选项来描述一致性协议设计空间，但首先我们规约一个简单具体的协议。

#tab([6.1], [表格规约方法。这是一个不完整的缓存一致性控制器规约。表中每个表项规定所采取的行动以及块的下一状态。])[
  #set text(size: 8.4pt)
  #table(
    columns: 4, align: (left, left, left, left), stroke: 0.5pt + luma(120), inset: 5pt,
    table.cell(rowspan: 2)[*状态*],
    table.cell(colspan: 3, fill: luma(235))[*事件*],
    [*来自核的加载请求*], [*来自核的存储请求*], [*获取块读写状态的一致性请求*],
    [*不可读或不可写（N）*], [发出请求只读一致性请求/RO], [发出请求读写一致性请求/RW], [〈无动作〉],
    [*只读（RO）*], [从缓存向核提供数据], [发出请求读写一致性请求/RW], [〈无动作〉/N],
    [*读写（RW）*], [从缓存向核提供数据], [向缓存写入数据], [向请求者发送块/N],
  )
]

== 一个简单一致性协议示例

为帮助理解一致性协议，我们现在给出一个简单协议。系统模型是第 2.1 节的基线系统模型，但互连网络被限制为共享总线：一组共享导线，核在其上发出消息，所有核与 LLC/内存都能观察到。

每个缓存块可以处于两个稳定一致性状态之一：I（无效，Invalid）与 V（有效，Valid）。LLC/内存处的每个块也可以处于两个一致性状态之一：I 与 V。在 LLC/内存处，状态 I 表示所有缓存都以状态 I 持有该块，状态 V 表示一个缓存以状态 V 持有该块。缓存块还有一个瞬态状态 IVD，下文讨论。系统启动时，所有缓存块和 LLC/内存块都处于状态 I。每个核可以向其缓存控制器发出加载和存储请求；缓存控制器在需要为另一个块腾出空间时，会隐式生成一个“逐出块”（Evict Block）事件。缓存缺失的加载和存储会发起下文所述的一致性事务，以获得该缓存块的有效副本。与本引论中的所有协议一样，我们假定写回式缓存；即当存储命中时，只把存储值写入（本地）缓存，并等待响应“逐出块”事件时把整个块写回 LLC/内存。

有两类一致性事务，用三种总线消息实现：Get 请求一个块，DataResp 传送块的数据，Put 把块写回内存控制器。在加载或存储缺失时，缓存控制器通过发送 Get 消息并等待相应的 DataResp 消息来发起 Get 事务。Get 事务是原子的：在缓存发出 Get 与针对该 Get 的 DataResp 出现在总线上之间，不允许其他事务（Get 或 Put）使用总线。在“逐出块”事件时，缓存控制器向内存控制器发送一条携带整个缓存块的 Put 消息。

我们在图 6.3 中展示缓存控制器处稳定一致性状态之间的迁移。我们用前缀“Own”和“Other”区分给定缓存控制器发起的事务消息与其他缓存控制器发起的事务消息。注意，如果给定缓存控制器以状态 V 持有该块，而另一个缓存用 Get 消息（记作 Other-Get）请求它，则拥有该块的缓存必须用一条块响应（使用 DataResp 消息，图中未显示）并迁移到状态 I。

#fig([6.3], [缓存控制器处块的稳定状态之间的迁移。])[
  #canvas({
    import draw: *
    // 状态圆：V 在上，I 在下
    circle((4.2, 3.2), radius: 0.42, fill: white, stroke: 0.5pt + luma(90))
    content((4.2, 3.2), anchor: "center", text(size: 8pt)[V])
    circle((4.2, 1.0), radius: 0.42, fill: white, stroke: 0.5pt + luma(90))
    content((4.2, 1.0), anchor: "center", text(size: 8pt)[I])
    // 左侧弧：V → I（Own-Put 或 Other-Get）
    bezier((3.856, 2.959), (3.856, 1.241), (2.7, 2.7), (2.7, 1.5), mark: (end: "stealth"), stroke: 0.5pt)
    content((2.45, 2.1), anchor: "east", text(size: 7.6pt)[Own-Put 或 Other-Get])
    // 右侧弧：I → V（Own-Get+DataResp）
    bezier((4.544, 1.241), (4.544, 2.959), (5.7, 1.5), (5.7, 2.7), mark: (end: "stealth"), stroke: 0.5pt)
    content((5.95, 2.1), anchor: "west", text(size: 7.6pt)[Own-Get+DataResp])
  })
]

表 6.2 与表 6.3 更详细地规约该协议。表中的阴影表项表示不可能的迁移。例如，缓存控制器绝不应在总线上看到自己针对一个处于其缓存中状态 V 的块发出的 Put 请求（因为它本应已经迁移到状态 I）。

瞬态状态 IVD 对应一个处于状态 I、在迁移到状态 V 之前正在等待数据（通过 DataResp 消息）的块。当稳定状态之间的迁移不是原子的时候，就会出现瞬态。在这个简单协议中，单条消息的发送和接收是原子的，但从内存控制器取块需要发送 Get 消息并接收 DataResp 消息，二者之间存在不确定的间隙。IVD 状态表示协议正在等待 DataResp。我们将在第 6.4.1 节更深入地讨论瞬态。

这个一致性协议在许多方面都很简单且低效，但介绍它的目的是理解协议如何规约。我们将在本书中始终使用这种规约方法来呈现不同类型的一致性协议。

#tab([6.2], [缓存控制器规约。阴影表项为不可能事件，空白表项表示被忽略的事件。])[
  #text(size: 7.4pt)[
    #table(
      columns: 9, align: (left, left, left, left, left, left, left, left, left), stroke: 0.5pt + luma(110), inset: 3.8pt,
      table.cell(rowspan: 4, fill: luma(235))[*状态*],
      table.cell(colspan: 2, fill: luma(235))[*核事件*],
      table.cell(colspan: 6, fill: luma(235))[*总线事件*],
      table.cell(rowspan: 2, colspan: 3, fill: luma(245))[*本事务消息*],
      table.cell(rowspan: 2, colspan: 3, fill: luma(245))[*其他核事务消息*],
      [*Load 或 Store*], [*Evict Block*], [*Own-Get*], [*Own-Get 的 DataResp*], [*Own-Put*], [*Other-Get*], [*Other-Get 的 DataResp*], [*Other-Put*],
      [*I*], [发出 Get/IVD], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
      [*IVD*], [停顿加载或存储], [停顿逐出], [], [把数据复制进缓存，执行加载或存储/V], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
      [*V*], [执行加载或存储], [发出 Put（带数据）/I], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [发送 DataResp/I], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
    )
  ]
]

#tab([6.3], [内存控制器规约。])[
  #text(size: 8pt)[
    #table(
      columns: 3, align: (left, left, left), stroke: 0.5pt + luma(110), inset: 4.5pt,
      table.cell(rowspan: 2)[*状态*],
      table.cell(colspan: 2, fill: luma(235))[*总线事件*],
      [*Get*], [*Put*],
      [*I*], [用 DataResp 消息向请求者发送数据块/V], table.cell(fill: rgb("#d8e8dc"))[],
      [*V*], table.cell(fill: rgb("#d8e8dc"))[], [更新内存中的数据块/I],
    )
  ]
]

== 一致性协议设计空间概览

如第 6.1 节所述，一致性协议设计者必须为系统中每种一致性控制器选择状态、事务、事件与迁移。稳定状态的选择在很大程度上独立于一致性协议的其余部分。例如，有两类不同的一致性协议：监听式与目录式；体系结构设计师可以用同一组稳定状态设计监听协议或目录协议。我们在第 6.4.1 节独立于协议讨论稳定状态。类似地，事务的选择也在很大程度上独立于具体协议，我们在第 6.4.2 节讨论事务。然而，与稳定状态和事务的选择不同，事件、迁移以及具体瞬态高度依赖一致性协议，不能孤立讨论。因此，第 6.4.3 节讨论一致性协议中的若干主要设计决策。

=== 状态

在只有一个参与者（例如没有一致性 DMA 的单核处理器）的系统中，缓存块的状态要么有效，要么无效。如果需要区分脏块，缓存块也可能有两种有效状态。脏块的值比该块的其他副本更新。例如，在带写回式 L1 缓存的两级缓存层次结构中，L1 中的块相对于 L2 缓存中的过时副本可能是脏的。

有多个参与者的系统也可以只使用这两三种状态（如第 6.3 节），但我们常常希望区分不同种类的有效状态。有四种块特征希望在其状态中编码：有效性、脏性、独占性与所有权 [10]。后两个特征是多参与者系统所独有的。

- *有效性（Validity）：* 有效块具有该块最新的值。该块可以被读，但只有当它同时也是独占的时才能被写。
- *脏性（Dirtiness）：* 与单核处理器一样，如果缓存块的值是最新值、该值不同于 LLC/内存中的值，并且缓存控制器负责最终用这个新值更新 LLC/内存，则该缓存块是脏的。术语*干净*（clean）常作为脏的反义词。
- *独占性（Exclusivity）：* 如果缓存块是系统中该块唯一的私有缓存副本（即除共享 LLC 中可能有的副本外，该块未缓存在任何其他地方），则称该缓存块是独占的\ #footnote[这里的术语可能令人困惑，因为有一种缓存一致性状态称为“Exclusive”，但还有其他缓存一致性状态在此处定义的意义上也是独占的。]。
- *所有权（Ownership）：* 如果一个缓存控制器（或内存控制器）负责响应对该块的一致性请求，则它是该块的所有者。在大多数协议中，任意时刻给定块恰好只有一个所有者。被拥有的块不能因容量或冲突缺失而为了给另一个块腾出空间被逐出缓存，除非把该块的所有权交给另一个一致性控制器。在有些协议中，非拥有块可以被静默逐出（即不发送任何消息）。

本节先讨论一些常用的稳定状态——当前未处于一致性事务中的块所处的状态——然后讨论用于描述当前处于事务中的块的瞬态。

*稳定状态。* 许多一致性协议使用 Sweazey 与 Smith [10] 首先引入的经典五状态 MOESI 模型的某个子集。这些 MOESI（通常读作“MO-sey”或“mo-EE-see”）状态指缓存中块的状态；最基本的三个状态是 MSI，O 与 E 状态可以使用，但不是最基础的。每个状态具有前面所述特征的不同组合。

- *M（已修改，Modified）：* 块有效、独占、被拥有，并且可能有脏数据。该块可读可写。缓存持有该块唯一有效副本，缓存必须响应对该块的请求，而 LLC/内存中的块副本可能过时。
- *S（共享，Shared）：* 块有效，但不独占、不脏、不被拥有。缓存持有该块的只读副本。其他缓存可能持有该块的有效只读副本。
- *I（无效，Invalid）：* 块无效。缓存要么不包含该块，要么包含一个可能过时、不可读写该块的副本。本引论不区分这两种情况，尽管有时前者可记作“Not Present”状态。

最基本的协议只使用 MSI 状态，但有理由增加 O 与 E 状态以优化某些情形。我们将在后续章节讨论带或不带这些状态的监听与目录协议时讨论这些优化。现在先给出 MOESI 状态的完整列表：

- *M（已修改，Modified）*
- *O（拥有，Owned）：* 块有效、被拥有，并且可能有脏数据，但不独占。缓存持有该块的只读副本，必须响应对该块的请求。其他缓存可能持有该块的只读副本，但它们不是所有者。LLC/内存中的块副本可能过时。
- *E（独占，Exclusive）：* 块有效、独占且干净。缓存持有该块的只读副本。没有其他缓存持有该块的有效副本，且 LLC/内存中的块副本是最新的。本引论认为处于 Exclusive 状态的块被拥有，尽管有些协议不把 Exclusive 状态视为所有权状态。后续章节呈现 MESI 监听与目录协议时，将讨论让 Exclusive 块成为所有者与否所涉及的问题。
- *S（共享，Shared）*
- *I（无效，Invalid）*

我们在图 6.4 中给出 MOESI 状态的维恩图。该维恩图展示哪些状态共享哪些特征。除 I 外所有状态都有效。M、O 和 E 是所有权状态。M 和 E 都表示独占性，因为没有其他缓存持有该块的有效副本。M 和 O 都表示该块可能有脏数据。回到第 6.3 节的简单示例，可以看到该协议实际上把 MOES 状态压缩成了 V 状态。

#fig([6.4], [MOESI 状态。])[
  #canvas({
    import draw: *
    // 外层大圆：有效性；圆内矩形：所有权
    circle((3.7, 3.0), radius: 2.25, stroke: 0.5pt + luma(90))
    rect((2.45, 1.34), (4.95, 4.66), stroke: 0.5pt + luma(90))
    // 两个上下交叠的椭圆：上为脏性（M、O），下为独占性（M、E），交集为 M
    circle((3.7, 3.49), radius: (0.87, 0.99), stroke: 0.5pt + luma(90))
    circle((3.7, 2.44), radius: (0.87, 0.99), stroke: 0.5pt + luma(90))
    // 各区域对应的状态标签
    content((3.7, 3.95), anchor: "center", text(size: 7pt)[拥有 (O)])
    content((3.7, 2.97), anchor: "center", text(size: 6.8pt)[已修改 (M)])
    content((3.7, 1.95), anchor: "center", text(size: 7pt)[独占 (E)])
    content((3.7, 1.0), anchor: "center", text(size: 7pt)[共享 (S)])
    content((6.05, 0.72), anchor: "center", text(size: 7pt)[无效 (I)])
    // 右侧特征标注与引线
    content((6.85, 4.62), anchor: "west", text(size: 6.6pt, style: "italic")[所有权\ （注意：独占（E）状态不总被视为所有权状态）])
    line((6.66, 4.05), (4.97, 4.05), mark: (end: "stealth"), stroke: 0.4pt)
    content((6.85, 3.52), anchor: "west", text(size: 7pt, style: "italic")[有效性])
    line((6.66, 3.52), (5.93, 3.2), mark: (end: "stealth"), stroke: 0.4pt)
    content((6.85, 2.82), anchor: "west", text(size: 7pt, style: "italic")[脏性])
    line((6.66, 2.82), (4.50, 3.22), mark: (end: "stealth"), stroke: 0.4pt)
    content((6.85, 1.90), anchor: "west", text(size: 7pt, style: "italic")[独占性])
    line((6.66, 1.90), (4.53, 2.35), mark: (end: "stealth"), stroke: 0.4pt)
  })
]

MOESI 状态虽然相当常见，但并非稳定状态的穷尽集合。例如，F（转发，Forward）状态与 O 状态类似，只是它是干净的（即 LLC/内存中的副本是最新的）。一致性状态有很多可能，但本引论聚焦于熟知的 MOESI 状态。

*瞬态。* 到目前为止，我们只讨论了块当前没有一致性活动时出现的稳定状态，并且只有这些稳定状态用于指称协议（例如“采用 MESI 协议的系统”）。然而，正如我们在第 6.3 节示例中看到的，在一个稳定状态向另一个稳定状态迁移期间可能存在瞬态。在第 6.3 节中，我们有瞬态 IVD（处于 I，正前往 V，等待 DataResp）。在更复杂的协议中，我们可能遇到几十个瞬态。我们用记号 XYZ 编码这些状态，表示块正从稳定状态 X 过渡到稳定状态 Y，并且该过渡直到发生类型 Z 的事件才会完成。例如，在后续章节的协议中，我们用 IMD 表示块先前处于 I，一旦该块的 D（数据）消息到达就会变成 M。

*LLC/内存中块的状态。* 到目前为止讨论的状态（包括稳定与瞬态）都针对驻留在缓存中的块。LLC 和内存中的块也有关联状态，命名 LLC 和内存中块的状态有两种一般方法。命名约定的选择不影响功能或性能；它只是一个规约问题，可能让不熟悉该约定的体系结构设计师困惑。

- *以缓存为中心（Cache-centric）：* 在这种方法中（我们认为最常见），LLC 和内存中块的状态是该块在各缓存中状态的聚合。例如，如果某块在所有缓存中都为 I，则该块的 LLC/内存状态为 I；如果某块在一个或多个缓存中为 S，则 LLC/内存状态为 S；如果某块在单个缓存中为 M，则 LLC/内存状态为 M。
- *以内存为中心（Memory-centric）：* 在这种方法中，LLC/内存中块的状态对应内存控制器对该块的权限（而不是缓存的权限）。例如，如果某块在所有缓存中都为 I，则该块的 LLC/内存状态为 O（而不是像以缓存为中心方法那样为 I），因为 LLC/内存表现得像该块的所有者。如果某块在一个或多个缓存中为 S，则 LLC/内存状态也为 O，原因相同。然而，如果该块在单个缓存中为 M 或 O，则 LLC/内存状态为 I，因为 LLC/内存持有该块的无效副本。

本引论中的所有协议对 LLC 和内存中块的状态都使用以缓存为中心的命名。

*维护块状态。* 系统实现必须维护与缓存、LLC 和内存中块关联的状态。对于缓存和 LLC，这通常要求把每块缓存状态扩展至多几个比特，因为稳定状态数量通常很少（例如 MOESI 协议的 5 个状态每块需要 3 比特）。一致性协议可能有更多瞬态，但只需为有未决一致性事务的块维护这些状态。实现通常通过向未命中状态处理寄存器（MSHR）或用于跟踪这些未决事务的类似结构增加额外比特来维护这些瞬态 [4]。

对于内存，更大的总容量看起来可能带来重大挑战。然而，当前许多多核系统维护包含式（inclusive）LLC，这意味着 LLC 维护系统中任何位置缓存的每个块的副本（即使是“独占”块）。有了包含式 LLC，内存不需要显式表示一致性状态。如果某块驻留在 LLC 中，它在内存中的状态与它在 LLC 中的状态相同；如果该块不在 LLC 中，它在内存中的状态隐式为 Invalid，因为不在包含式 LLC 中意味着该块不在任何缓存中。边栏讨论了在具有包含式 LLC 的多核出现之前如何维护内存状态。以上对内存的讨论假定系统是单个多核芯片，本引论大部分内容也是如此。具有多个多核芯片的系统可能受益于在逻辑上于内存处维护显式一致性状态。

#keybox([边栏：多核之前——在内存处维护一致性状态])[
  传统的前多核协议需要为每个内存块维护一致性状态，且不能像第 6.4.1 节所述那样使用 LLC。我们简要讨论维护这种状态的几种方式及相关工程权衡。

  *为每个内存块增加状态位。* 最通用的实现是给每个内存块增加额外比特以维护一致性状态。如果内存有 N 种可能状态，则每块需要 $log_2 N$ 个额外比特。虽然该设计完全通用且概念上直接，但有几个缺点。第一，额外比特可能以两种方式增加成本：在现代面向块的 DRAM 芯片中增加两三个额外比特很困难，这些芯片通常至少 4 位宽，且常常宽得多；此外，内存的任何改动都会排除使用商品 DRAM 模块（例如 DIMM），从而显著增加成本。幸运的是，对于每块只需几个状态比特的协议，可以用修改的 ECC 码存储这些比特：通过在更大粒度（例如 512 位而非 64 位）上维护 ECC，可以腾出足够编码空间来“隐藏”少量额外比特，同时使用商品 DRAM 模块 [1, 5, 7]。第二个缺点是，把状态位存储在 DRAM 中意味着获取该状态要承担完整 DRAM 延迟，即使该块的最新版本存储在其他缓存中。某些情况下，这可能增加缓存到缓存一致性传输的延迟。最后，把状态存于 DRAM 意味着所有状态变化都需要一次 DRAM 读-改-写周期，可能影响功耗与 DRAM 带宽。

  *在内存处为每块增加单个状态位。* Synapse [3] 采用的设计选项是用与每个内存块关联的单个比特区分两个稳定状态（I 与 V）。很少有块处于瞬态，并且这些状态可以用一个小型专用结构维护。该设计是更完整的第一种设计的子集，存储成本极小。

  *零比特逻辑或（Zero-bit logical OR）。* 为避免修改内存，可以让缓存按需重构内存状态。一个块的内存状态是它在每个缓存中状态的函数，因此如果所有缓存聚合其状态，就能确定内存状态。系统可以通过让所有核向一个逻辑或门（或输入数等于缓存数的或门树）发送“IsOwned?”\ #footnote[这个 IsOwned 信号不要与 Owned 缓存状态混淆。IsOwned 信号由处于所有权状态的缓存置位，包括 Owned、Modified 与 Exclusive 缓存状态。] 信号来推断内存是否为某块的所有者。如果该或门输出高，表示有缓存是所有者；如果输出低，则内存是所有者。该方案避免了在内存中维护任何状态的需要。然而，实现快速或门（无论用逻辑门还是线或）可能很困难。
]

=== 事务

#tab([6.4], [常见事务])[
  #table(
    columns: 2, align: (left, left), stroke: 0.5pt + luma(120), inset: 5pt,
    [*事务*], [*请求者的目标*],
    [GetShared（GetS）], [以 Shared（只读）状态获得块],
    [GetModified（GetM）], [以 Modified（可读写）状态获得块\ #footnote[原文此处误作 read-only，按语义应为读写状态。]],
    [Upgrade（Upg）], [把块状态从只读（Shared 或 Owned）升级为读写（Modified）；Upg（不同于 GetM）不要求向请求者发送数据],
    [PutShared（PutS）], [逐出处于 Shared 状态的块\ #footnote[有些协议不要求通过一致性事务逐出 Shared 块和/或 Exclusive 块（即 PutS 和/或 PutE 是“静默的”）。]],
    [PutExclusive（PutE）], [逐出处于 Exclusive 状态的块],
    [PutOwned（PutO）], [逐出处于 Owned 状态的块],
    [PutModified（PutM）], [逐出处于 Modified 状态的块],
  )
]

虽然大多数协议使用类似的事务集合，但一致性控制器在完成事务时的交互方式差别很大。正如我们将在下一节看到的，在某些协议（例如监听协议）中，缓存控制器通过向系统中所有一致性控制器广播 GetS 请求来发起 GetS 事务，当前拥有该块的控制器用包含所需数据的消息响应请求者。相反，在另一些协议（例如目录协议）中，缓存控制器通过向一个特定的、预定义的一致性控制器发送单播 GetS 消息来发起 GetS 事务；该控制器可以直接响应，也可以把请求转发给另一个将响应请求者的一致性控制器。

#tab([6.5], [常见的核向缓存控制器请求])[
  #table(
    columns: 2, align: (left, left), stroke: 0.5pt + luma(120), inset: 5pt, text(size: 9pt)[
      [*事件*], [*（典型）缓存控制器的响应*],
      [加载], [若缓存命中，用缓存中的数据响应；否则发起 GetS 事务],
      [存储], [若在状态 E 或 M 命中，把数据写入缓存；否则发起 GetM 或 Upg 事务],
      [原子读-改-写], [若在状态 E 或 M 命中，以原子方式执行 RMW 语义；否则发起 GetM 或 Upg 事务],
      [取指令], [若在指令缓存中命中，用缓存中的指令响应；否则发起 GetS 事务],
      [只读预取], [若命中则忽略；否则可选地发起 GetS 事务\ #footnote[缓存控制器可以选择忽略来自核的预取请求。]],
      [读写预取], [若在状态 M 命中则忽略；否则可选地发起 GetM 或 Upg 事务],
      [替换], [根据块的状态，发起 PutS、PutE、PutO 或 PutM 事务],
    ]
  )
]

=== 主要协议设计选项

设计一致性协议有很多不同方式。即使对于相同的状态与事务集合，也有许多不同可能的协议。协议设计决定了每个一致性控制器可能发生哪些事件与迁移；与状态和事务不同，无法给出一个独立于协议的可能事件或迁移列表。

尽管一致性协议的设计空间巨大，有两个主要设计决策对协议其余部分影响重大，下面讨论它们。

*监听与目录。* 一致性协议主要有两类：监听式与目录式。这里简要概述这两类协议，详细讨论分别留到第 7 章和第 8 章。

- *监听协议：* 缓存控制器通过向所有其他一致性控制器广播请求消息来发起对某块的请求。各一致性控制器共同“做正确的事”，例如如果自己是所有者，就响应另一个核的请求发送数据。监听协议依赖互连网络以一致顺序把广播消息递送给所有核。大多数监听协议假定请求以全序到达，例如通过共享线总线；但更先进的互连网络与宽松顺序也是可能的。
- *目录协议：* 缓存控制器通过把块请求单播给该块的归属内存控制器来发起请求。内存控制器维护一个目录，其中保存 LLC/内存中每个块的状态，例如当前所有者的身份或当前共享者的身份。当对某块的请求到达归属时，内存控制器查找该块的目录状态。例如，如果请求是 GetS，内存控制器查找目录状态以确定所有者。如果 LLC/内存是所有者，内存控制器通过向请求者发送数据响应完成事务；如果某个缓存控制器是所有者，内存控制器把请求转发给所有者缓存；所有者缓存收到转发的请求后，通过向请求者发送数据响应完成事务。

监听与目录的选择涉及权衡。监听协议逻辑简单，但不随核数大量增加而扩展，因为广播不可扩展。目录协议可扩展，因为它们使用单播，但许多事务耗时更长，因为当归属不是所有者时需要额外发送一条消息。此外，协议选择还影响互连网络（例如经典监听协议要求请求消息具有全序）。

*无效化与更新。* 一致性协议的另一个主要设计决策是决定当核写一个块时该做什么。该决策独立于协议是监听式还是目录式。有两个选项。

- *无效化协议：* 当核希望写某块时，它发起一致性事务，使所有其他缓存中的副本无效。副本失效后，请求者就可以写该块，而不会出现另一个核读到该块旧值的可能。如果另一个核在副本失效后希望读该块，它必须发起新的一致性事务获取该块，并从写入该块的核取得副本，从而保持一致性。
- *更新协议：* 当核希望写某块时，它发起一致性事务，更新所有其他缓存中的副本，以反映它写入该块的新值。

同样，做此决策也涉及权衡。更新协议降低了核读取刚写入块的延迟，因为核无需发起 GetS 事务并等待其完成。然而，更新协议通常比无效化协议消耗大得多的带宽，因为更新消息比无效化消息大（包含地址和新值，而不只是地址）。此外，更新协议极大地复杂化了许多内存一致性模型的实现。例如，当多个缓存必须对块的多个副本应用多次更新时，保持写原子性（第 5.5 节）变得困难得多。由于更新协议的复杂性，它们很少被实现；本引论聚焦于更常见的无效化协议。

*混合设计。* 对两个主要设计决策，都可以选择发展混合方案。有些协议结合了监听与目录协议的方面 [2, 6]，有些协议结合了无效化与更新协议的方面 [8]。设计空间很丰富，体系结构设计师并不受限于遵循某种特定设计风格。

#heading(level: 2, numbering: none)[参考文献]

#refs-list[
[1] A. Charlesworth. The Sun Fireplane SMP interconnect in the Sun 6800. In *Proc. of the 9th Hot Interconnects Symposium*, August 2001. DOI: 10.1109/his.2001.946691.

[2] P. Conway and B. Hughes. The AMD Opteron northbridge architecture. *IEEE Micro*, 27(2):10–21, March/April 2007. DOI: 10.1109/mm.2007.43.

[3] S. J. Frank. Tightly coupled multiprocessor system speeds memory-access times. *Electronics*, 57(1):164–169, January 1984.

[4] D. Kroft. Lockup-free instruction fetch/prefetch cache organization. In *Proc. of the 8th Annual Symposium on Computer Architecture*, May 1981. DOI: 10.1145/285930.285979.

[5] H. Q. Le et al. IBM POWER6 microarchitecture. *IBM Journal of Research and Development*, 51(6), 2007. DOI: 10.1147/rd.516.0639.

[6] M. M. K. Martin, D. J. Sorin, M. D. Hill, and D. A. Wood. Bandwidth adaptive snooping. In *Proc. of the 8th IEEE Symposium on High-Performance Computer Architecture*, pp. 251–262, January 2002. DOI: 10.1109/hpca.2002.995715.

[7] A. Nowatzyk, G. Aybay, M. Browne, E. Kelly, and M. Parkin. The S3.mp scalable shared memory multiprocessor. In *Proc. of the International Conference on Parallel Processing*, vol. I, pp. 1–10, August 1995. DOI: 10.1109/hicss.1994.323149.

[8] A. Raynaud, Z. Zhang, and J. Torrellas. Distance-adaptive update protocols for scalable shared-memory multiprocessors. In *Proc. of the 2nd IEEE Symposium on High-Performance Computer Architecture*, February 1996. DOI: 10.1109/hpca.1996.501197.

[9] D. J. Sorin, M. Plakal, M. D. Hill, A. E. Condon, M. M. Martin, and D. A. Wood. Specifying and verifying a broadcast and a multicast snooping cache coherence protocol. *IEEE Transactions on Parallel and Distributed Systems*, 13(6):556–578, June 2002. DOI: 10.1109/tpds.2002.1011412.

[10] P. Sweazey and A. J. Smith. A class of compatible cache consistency protocols and their support by the IEEE Futurebus. In *Proc. of the 13th Annual International Symposium on Computer Architecture*, pp. 414–423, June 1986. DOI: 10.1145/17356.17404.
]
