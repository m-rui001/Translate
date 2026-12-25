#import "../style.typ": *
#import "../tables.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

// ---- 插图辅助（CeTZ 坐标 y 轴向上；所有图共用）----
#let _rot(body) = rotate(-90deg, reflow: true, body)
// 矩形框 + 居中文字
#let _box(x0, y0, x1, y1, lab, size: 7pt, fill: white) = {
  draw.rect((x0, y0), (x1, y1), fill: fill, stroke: 0.6pt + luma(60))
  draw.content(((x0 + x1) / 2, (y0 + y1) / 2), anchor: "center", text(size: size, lab))
}
// 直线/弧线箭头：bend = 弧的鼓起高度（正方向为行进方向左侧，y 轴向上即向上/左）
#let _arrow(a, b, bend: 0, both: false, stroke: 0.55pt, mark: "stealth") = {
  let marks = if both { (start: mark, end: mark) } else { (end: mark) }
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
    // CeTZ 的 bezier 签名：bezier(起点, 终点, 控制点1, 控制点2)
    draw.bezier(a, b, c1, c2, mark: marks, stroke: stroke)
  }
}

= 目录式一致性协议

本章介绍目录一致性协议。目录协议最初是为了解决监听协议缺乏可扩展性而发展的。传统监听系统在有序互连网络上广播所有请求，所有一致性控制器监听所有请求。相比之下，目录协议使用一层间接性，既避免有序广播网络，也避免每个缓存控制器处理每个请求。

我们先在高层次介绍目录协议（第 8.1 节），然后给出一个完整但朴素的三状态（MSI）目录协议系统（第 8.2 节）。该系统和协议作为基线，之后我们在其上添加系统特性与协议优化。接着解释如何把 Exclusive 状态（第 8.3 节）与 Owned 状态（第 8.4 节）加入基线 MSI 协议。然后讨论如何表示目录状态（第 8.5 节）以及如何设计与实现目录本身（第 8.6 节）。随后描述提升性能和降低实现成本的技术（第 8.7 节）。之后讨论采用目录协议的商业系统（第 8.8 节），最后以目录协议及其未来的讨论结束本章（第 8.9 节）。

只满足于学习目录一致性协议基础的读者可以略读或跳过第 8.3 节至第 8.7 节，不过这些部分的一些材料有助于更好理解第 8.8 节的案例研究。

== 目录协议简介

目录协议的关键创新是建立目录，维护每个块一致性状态的全局视图。目录跟踪哪些缓存持有每个块以及处于什么状态。想要发一致性请求（例如 GetS）的缓存控制器直接把它发给目录（即单播消息），目录查找该块状态以决定下一步动作。例如，目录状态可能表明所请求块由核 C2 的缓存拥有，因此应把请求（例如用新的 Fwd-GetS 请求）转发给 C2 以取得块副本。C2 的缓存控制器收到转发的请求后，向请求缓存控制器单播一个响应。

比较目录协议与监听协议的基本操作很有启发。在目录协议中，目录维护每个块的状态，缓存控制器把所有请求发给目录；目录要么响应请求，要么把请求转发给一个或多个其他一致性控制器，由它们再响应。一致性事务通常涉及两步（单播请求，随后单播响应）或三步（单播请求、K−1 个转发请求和 K 个响应，其中 K 是共享者数量）。有些协议甚至有第四步，或者因为响应经由目录间接传递，或者因为请求者在事务完成时通知目录。相反，监听协议把块状态分布在可能所有一致性控制器上；由于这种分布式状态没有中心汇总，一致性请求必须广播给所有一致性控制器。因此监听一致性事务总是涉及两步（广播请求，随后单播响应）。

与监听协议一样，目录协议需要定义一致性事务何时以及如何相对于其他事务排序。在大多数目录协议中，一致性事务在目录处排序。多个一致性控制器可能同时向目录发送一致性请求，事务顺序由请求在目录处串行化的顺序决定。如果两个请求竞争到目录，互连网络实际上选择目录先处理哪个请求。第二个到达请求的命运取决于目录协议以及竞争的是什么类型的请求。第二个请求可能：(a) 在第一个请求之后立即被处理；(b) 在目录处等待第一个请求完成；或 (c) 被否定确认（NACKed）。后一种情况下，目录向请求者发送否定确认消息（NACK），请求者必须重新发出请求。本章不考虑使用 NACK 的协议，但会在第 9.3.2 节讨论 NACK 的可能使用及其如何导致活锁问题。

以目录作为排序点，是目录协议与监听协议的另一个关键区别。传统监听协议通过在有全序广播网络上串行化所有事务来创建全序。监听的全序不仅确保每个块的请求按每块顺序处理，也便于实现内存一致性模型。回想传统监听协议用全序广播串行化所有请求；因此当请求者观察到自己的缓存一致性请求时，这充当通知：它的一致性纪元可以开始。特别地，当监听控制器看到自己的 GetM 请求时，它可以推断其他缓存将使其 S 块失效。我们在表 7.4 中证明，这种串行化通知足以支持强内存一致性模型 SC 与 TSO。

相比之下，目录协议在目录处对事务排序，以确保冲突请求由所有节点按每块顺序处理。然而，缺少全序意味着目录协议中的请求者需要另一种策略来确定自己的请求何时被串行化，从而何时可以安全开始其一致性纪元。因为（大多数）目录协议不使用全序广播，没有全局的串行化概念。相反，请求必须分别相对于所有（可能）持有块副本的缓存串行化。需要显式消息来通知请求者其请求已被每个相关缓存串行化。特别是，对于 GetM 请求，每个持有共享（S）副本的缓存控制器在串行化无效化消息后必须发送显式确认（Ack）消息。

目录协议与监听协议的比较突显了二者的根本权衡：目录协议以一层间接性为代价（即某些事务需要三步而不是两步）获得了更好的可扩展性（因为所需带宽更少）。这额外的间接层增加了某些一致性事务的延迟。

== 基线目录系统

本节给出带直接、适度优化目录协议的基线系统。该系统洞察目录协议的关键特性，同时揭示促成本章后续各节特性与优化的低效之处。

=== 目录系统模型

图 8.1 展示目录系统模型。与监听协议不同，互连网络的拓扑被故意画得模糊；它可以是网格、环面或体系结构设计师希望使用的任何其他拓扑。本章假定的互连网络限制之一是强制点对点顺序：如果控制器 A 向控制器 B 发送两条消息，则消息按发送顺序到达控制器 B。\ #footnote[严格地说，我们只对特定类型消息要求点对点顺序，该细节推迟到第 8.7.3 节。] 点对点顺序降低了协议复杂性；无顺序网络的讨论推迟到第 8.7.3 节。

该目录系统模型与图 2.1 基线系统模型的唯一区别是增加了目录，并把内存控制器改名为目录控制器。目录的大小与组织有很多方式；目前假定最简单模型：内存中的每个块对应一个目录项。第 8.6 节考察并比较更实际的目录组织选项。我们还假定带单一目录控制器的单一整体式 LLC；第 8.7.1 节解释如何把该功能分布到多个 LLC 存储体与多个目录控制器上。

=== 高层次协议规约

基线目录协议只有三个稳定状态：MSI。除非块在某个缓存中处于状态 M，否则块由目录控制器拥有。每个块的目录状态包括稳定一致性状态、所有者身份（若块处于状态 M），以及用一位热独热向量编码的共享者身份（若块处于状态 S）。图 8.2 图示目录项。第 8.5 节讨论目录项的其他编码。

#fig([8.1], [目录系统模型。])[
  #canvas({
    import draw: *
    // 多核处理器芯片外框（核、缓存控制器、私有缓存、互连网络与 LLC 均位于框内）
    rect((0.2, 0.35), (14.6, 9.45), fill: luma(240), stroke: 0.6pt + luma(110))
    content((14.25, 0.75), anchor: "east", text(size: 7.4pt, style: "italic")[多核处理器芯片])
    for (cx, bx) in ((2.45, 1.3), (9.65, 8.5)) {
      // 核
      circle((cx, 8.25), radius: 0.45, fill: white, stroke: 0.6pt + luma(70))
      content((cx, 8.25), anchor: "center", text(size: 7.2pt)[核])
      // 核 ↔ 缓存控制器（两条方向相反的箭头）
      line((cx - 0.16, 7.76), (cx - 0.16, 7.4), mark: (end: "stealth"), stroke: 0.55pt)
      line((cx + 0.16, 7.4), (cx + 0.16, 7.76), mark: (end: "stealth"), stroke: 0.55pt)
      // 缓存控制器
      rect((bx, 6.35), (bx + 2.1, 7.35), fill: white, stroke: 0.6pt + luma(70))
      content((bx + 1.05, 6.85), anchor: "center", text(size: 6.8pt, align(center)[缓存\ 控制器]))
      // 私有数据 (L1) 缓存
      rect((bx + 2.85, 6.35), (bx + 5.95, 7.35), fill: white, stroke: 0.6pt + luma(70))
      content((bx + 4.4, 6.85), anchor: "center", text(size: 6.8pt, align(center)[私有数据 (L1)\ 缓存]))
      // 缓存控制器 ↔ 私有缓存（双向）
      line((bx + 2.16, 6.63), (bx + 2.79, 6.63), mark: (end: "stealth"), stroke: 0.6pt)
      line((bx + 2.79, 7.07), (bx + 2.16, 7.07), mark: (end: "stealth"), stroke: 0.6pt)
      // 缓存控制器 ↔ 互连网络（双向）
      line((bx + 0.9, 6.3), (bx + 0.9, 5.72), mark: (end: "stealth"), stroke: 0.55pt)
      line((bx + 1.2, 5.72), (bx + 1.2, 6.3), mark: (end: "stealth"), stroke: 0.55pt)
    }
    // 两个缓存控制器之间的虚线（省略其余核）
    line((7.35, 6.85), (8.45, 6.85), stroke: (paint: luma(40), thickness: 0.8pt, dash: "dashed"))
    // 互连网络
    circle((7.4, 5.1), radius: (6.6, 0.5), fill: white, stroke: 0.6pt + luma(70))
    content((7.4, 5.1), anchor: "center", text(size: 7.6pt)[互连网络])
    // LLC/目录控制器、最后一级缓存与目录
    rect((2.2, 3.15), (4.8, 4.2), fill: white, stroke: 0.6pt + luma(70))
    content((3.5, 3.675), anchor: "center", text(size: 6.8pt, align(center)[LLC/目录\ 控制器]))
    rect((5.7, 3.15), (8.2, 4.2), fill: white, stroke: 0.6pt + luma(70))
    content((6.95, 3.675), anchor: "center", text(size: 6.8pt, align(center)[最后一级\ 缓存]))
    rect((8.9, 3.15), (10.7, 4.2), fill: white, stroke: 0.6pt + luma(70))
    content((9.8, 3.675), anchor: "center", text(size: 6.8pt)[目录])
    // 互连网络 ↔ LLC/目录控制器（双向）
    line((3.3, 4.55), (3.3, 4.25), mark: (end: "stealth"), stroke: 0.55pt)
    line((3.6, 4.25), (3.6, 4.55), mark: (end: "stealth"), stroke: 0.55pt)
    // LLC/目录控制器 ↔ 最后一级缓存（双向）
    line((4.86, 3.67), (5.64, 3.67), mark: (end: "stealth"), stroke: 0.55pt)
    line((5.64, 3.92), (4.86, 3.92), mark: (end: "stealth"), stroke: 0.55pt)
    // 主存 ↔ LLC/目录控制器（双向）
    rect((2.2, 1.35), (7.3, 2.3), fill: luma(232), stroke: 0.6pt + luma(70))
    content((4.75, 1.825), anchor: "center", text(size: 7.4pt)[主存])
    line((3.3, 3.1), (3.3, 2.35), mark: (end: "stealth"), stroke: 0.55pt)
    line((3.6, 2.35), (3.6, 3.1), mark: (end: "stealth"), stroke: 0.55pt)
  })
]

#fig([8.2], [含 N 个节点的系统中一个块的目录项。])[
  #canvas({
    import draw: *
    rect((0.5, 1.2), (11.8, 2.4), fill: white, stroke: 0.6pt + luma(90))
    line((1.5, 1.2), (1.5, 2.4), stroke: 0.5pt)
    line((4.4, 1.2), (4.4, 2.4), stroke: 0.5pt)
    content((1.0, 2.75), anchor: "center", text(size: 7.6pt)[2 位])
    content((2.95, 2.75), anchor: "center", text(size: 7.6pt)[$log_2 N$ 位])
    content((8.1, 2.75), anchor: "center", text(size: 7.6pt)[N 位])
    content((1.0, 1.8), anchor: "center", text(size: 7.4pt)[状态])
    content((2.95, 1.8), anchor: "center", text(size: 7.4pt)[所有者])
    content((8.1, 1.8), anchor: "center", text(size: 7.4pt)[共享者列表（一位热独热向量）])
  })
]

在给出详细规约之前，先图示协议的更高层抽象以理解其基本行为。图 8.3 展示缓存控制器发出一致性请求以改变权限的事务：I→S、I 或 S→M、M→I 以及 S→I。与上一章监听协议一样，我们用*以缓存为中心*的记号规定块的目录状态（例如目录状态 M 表示存在一个缓存以状态 M 持有块）。注意缓存控制器不能静默逐出 Shared 块，即存在显式 PutS 请求。带静默逐出共享块的协议及其比较推迟到第 8.7.4 节。

大多数事务相当直接，但有两个事务值得进一步讨论。第一是当缓存试图把权限从 I 或 S 升级到 M 且目录状态为 S 时发生的事务。缓存控制器向目录发送 GetM，目录采取两个动作。首先，它向请求者响应一条包含数据和“AckCount”的消息；AckCount 是当前共享者的数量。目录把 AckCount 发送给请求者，告知请求者有多少共享者必须确认已使其块失效以响应 GetM。其次，目录向所有当前共享者发送无效化（Inv）消息。每个共享者收到无效化后，向请求者发送无效化确认（Inv-Ack）。一旦请求者收到目录的消息以及所有 Inv-Ack 消息，它就完成事务。收到所有 Inv-Ack 后，请求者知道该块不再有任何读者，因此可以写该块而不违反一致性。

第二个值得进一步讨论的事务发生在缓存试图逐出处于状态 M 的块时。本协议中，我们让缓存控制器向目录发送携带数据的 PutM 消息，目录以 Put-Ack 响应。如果 PutM 没有随带数据，那么协议将需要第三条消息——从缓存控制器到目录的、携带曾处于状态 M 的被逐出块的数据消息——作为 PutM 事务的一部分发送。本目录协议中的 PutM 事务不同于监听协议中的情形，在监听协议中 PutM 不携带数据。

#fig([8.3], [MSI 目录协议的高层描述。在每个过渡中，请求事务的缓存控制器记作“Req”。])[
  #canvas({
    import draw: *
    // 状态节点圆：第一行为控制器名称，其余为状态迁移
    let node(x, y, name, trans) = {
      circle((x, y), radius: 0.56, fill: white, stroke: 0.6pt + luma(40))
      content((x, y), anchor: "center", text(size: 6.1pt, align(center, name + "\n" + trans)))
    }
    // 两个节点之间的带标签弧线箭头
    let arc(p, q, bend: 0.55, lab: none, lp: none, r: 0.56) = {
      let dx = q.at(0) - p.at(0)
      let dy = q.at(1) - p.at(1)
      let L = calc.sqrt(dx * dx + dy * dy)
      let a = (p.at(0) + dx / L * r, p.at(1) + dy / L * r)
      let b = (q.at(0) - dx / L * r, q.at(1) - dy / L * r)
      _arrow(a, b, bend: bend, stroke: 0.55pt)
      if lab != none {
        let m = ((a.at(0) + b.at(0)) / 2, (a.at(1) + b.at(1)) / 2)
        let l = if lp == none { (m.at(0) - dy / L * (bend + 0.24), m.at(1) + dx / L * (bend + 0.24)) } else { lp }
        content(l, anchor: "center", text(size: 6.2pt, lab))
      }
    }
    let heading(y, lab) = content((7.7, y), anchor: "center", text(size: 7.4pt, weight: "bold", lab))

    // ===== 第一组：I→S =====
    node(1.7, 14.3, "Req", "I→S")
    node(4.7, 14.3, "Dir", "I→S\nS→S")
    arc((1.7, 14.3), (4.7, 14.3), bend: 0.65, lab: "(1) GetS", lp: (3.2, 15.5))
    arc((4.7, 14.3), (1.7, 14.3), bend: 0.65, lab: "(2) Data", lp: (3.2, 13.05))
    node(7.2, 14.3, "Req", "I→S")
    node(9.9, 14.3, "Dir", "M→S")
    node(12.7, 14.3, "Owner", "M→S")
    arc((7.2, 14.3), (9.9, 14.3), bend: 0.55, lab: "(1) GetS", lp: (8.55, 15.45))
    arc((9.9, 14.3), (12.7, 14.3), bend: 0.55, lab: "(2) Fwd-GetS", lp: (11.3, 15.45))
    arc((12.7, 14.3), (9.9, 14.3), bend: 0.5, lab: "(3) Data", lp: (11.3, 13.05))
    arc((12.7, 14.3), (7.2, 14.3), bend: 1.05, lab: "(3) Data", lp: (9.95, 12.65))
    heading(12.2, [从 I 到 S 的过渡])

    // ===== 第二组：I 或 S → M =====
    node(1.7, 10.7, "Req", "I→M")
    node(4.7, 10.7, "Dir", "I→M")
    arc((1.7, 10.7), (4.7, 10.7), bend: 0.55, lab: "(1) GetM", lp: (3.2, 11.9))
    arc((4.7, 10.7), (1.7, 10.7), bend: 0.55, lab: "(2) Data[ack=0]", lp: (3.2, 9.45))
    node(7.2, 10.7, "Req", "I→M")
    node(9.9, 10.7, "Dir", "M→M")
    node(12.7, 10.7, "Owner", "M→I")
    arc((7.2, 10.7), (9.9, 10.7), bend: 0.55, lab: "(1) GetM", lp: (8.55, 11.85))
    arc((9.9, 10.7), (12.7, 10.7), bend: 0.55, lab: "(2) Fwd-GetM", lp: (11.3, 11.85))
    arc((12.7, 10.7), (9.9, 10.7), bend: 0.5, lab: "(3) Data[ack=0]", lp: (11.3, 9.45))
    arc((12.7, 10.7), (7.2, 10.7), bend: 1.05, lab: "(3) Data[ack=0]", lp: (9.95, 9.05))
    // 目录为 S：向共享者发 Inv、回收 Inv-Ack
    node(1.7, 6.1, "Req", "I→M\nS→M")
    node(4.7, 6.1, "Dir", "S→M")
    node(7.9, 6.95, "Sharer", "S→I")
    node(7.9, 5.25, "Sharer", "S→I")
    arc((1.7, 6.1), (4.7, 6.1), bend: 0.55, lab: "(1) GetM", lp: (3.0, 6.85))
    arc((4.7, 6.1), (1.7, 6.1), bend: 0.6, lab: "(2) Data[ack>0]", lp: (2.55, 5.05))
    arc((4.7, 6.1), (7.9, 6.95), bend: 0.35, lab: "(2) Inv", lp: (5.7, 7.1))
    arc((4.7, 6.1), (7.9, 5.25), bend: -0.35, lab: "(2) Inv", lp: (5.7, 4.7))
    arc((7.9, 6.95), (1.7, 6.1), bend: -1.85, lab: "(3) Inv-Ack", lp: (4.4, 8.75))
    arc((7.9, 5.25), (1.7, 6.1), bend: 1.8, lab: "(3) Inv-Ack", lp: (4.4, 4.15))
    content((11.6, 5.3), anchor: "center", text(size: 6.2pt, style: "italic", align(center)[注：唯一的共享者可能就是请求者；\ 此时不发送任何 Invalidation 消息，且 Dir 发给 Req 的\ Data 消息中 AckCount 为零。]))
    heading(3.0, [从 I 或 S 到 M 的过渡])

    // ===== 第三组：M 或 S → I =====
    node(1.7, 1.55, "Req", "M→I")
    node(4.7, 1.55, "Dir", "M→I")
    arc((1.7, 1.55), (4.7, 1.55), bend: 0.55, lab: "(1) PutM+data", lp: (3.2, 2.75))
    arc((4.7, 1.55), (1.7, 1.55), bend: 0.55, lab: "(2) Put-Ack", lp: (3.2, 0.35))
    node(7.2, 1.55, "Req", "S→I")
    node(9.9, 1.55, "Dir", "S→I\nS→S")
    arc((7.2, 1.55), (9.9, 1.55), bend: 0.55, lab: "(1) PutS", lp: (8.55, 2.7))
    arc((9.9, 1.55), (7.2, 1.55), bend: 0.55, lab: "(2) Put-Ack", lp: (8.55, 0.35))
    heading(-0.2, [从 M 或 S 到 I 的过渡])
  })
]

=== 避免死锁

本协议中，收到消息可能使一致性控制器发送另一条消息。一般地，如果事件 A（例如收到消息）能引发事件 B（例如发送消息），且这两个事件都需要资源分配（例如网络链路与缓冲区），则必须小心避免循环资源依赖造成的死锁。例如，GetS 请求可能使目录控制器发出 Fwd-GetS 消息；如果这些消息使用相同资源（例如网络链路与缓冲区），系统可能死锁。图 8.4 展示一个死锁：两个一致性控制器 C1 与 C2 正在相互响应对方的请求，但到来的队列已满其他一致性请求。如果队列是 FIFO，响应无法越过请求。因为队列已满，每个控制器在尝试发送响应时停顿；因为队列 FIFO，控制器无法转而处理后续请求（或取到响应）。于是系统死锁。

避免一致性协议死锁的著名方案是为每类消息使用单独网络。网络可以物理分离或逻辑分离（称为虚拟网络），关键是避免消息类别之间的依赖。图 8.5 展示请求与响应消息在不同物理网络上传输的系统：响应不会被另一个请求阻塞，最终会被目的节点消耗，打破循环依赖。

本节的目录协议使用三个网络避免死锁。因为请求可引发转发请求，转发请求可引发响应，所以有三类消息各自需要自己的网络。请求消息是 GetS、GetM 与 PutM；转发请求消息是 Fwd-GetS、Fwd-GetM、Inv（无效化）与 Put-Ack；响应消息是 Data 与 Inv-Ack。本章协议要求转发请求网络提供点对点顺序；其他网络没有顺序约束，不同网络上传输的消息之间也没有顺序约束。

我们将在第 9.3 节更彻底地讨论死锁避免，包括虚拟网络及避免死锁的确切要求。

#fig([8.4], [死锁示例。])[
  #canvas({
    import draw: *
    // 控制器
    circle((5.58, 2.89), radius: 0.50, fill: white, stroke: 0.5pt + luma(80))
    content((5.58, 2.89), anchor: "center", text(size: 7.4pt)[C1])
    circle((5.58, 0.865), radius: 0.50, fill: white, stroke: 0.5pt + luma(80))
    content((5.58, 0.865), anchor: "center", text(size: 7.4pt)[C2])
    // 左上请求队列（左侧开口，三条消息表示队列已满）
    line((2.17, 3.26), (3.73, 3.26), stroke: 0.55pt + luma(80))
    line((2.17, 2.51), (3.73, 2.51), stroke: 0.55pt + luma(80))
    line((3.73, 2.51), (3.73, 3.26), stroke: 0.55pt + luma(80))
    for x in (2.81, 3.08, 3.31) {
      line((x, 3.08), (x, 2.65), stroke: 0.45pt + luma(90))
    }
    content((2.95, 3.62), anchor: "center", text(size: 6.6pt, style: "italic")[请求队列已满])
    // 右下请求队列（右侧开口）
    line((7.33, 1.24), (8.87, 1.24), stroke: 0.55pt + luma(80))
    line((7.33, 0.48), (8.87, 0.48), stroke: 0.55pt + luma(80))
    line((7.33, 0.48), (7.33, 1.24), stroke: 0.55pt + luma(80))
    for x in (7.78, 8.03, 8.28) {
      line((x, 1.06), (x, 0.63), stroke: 0.45pt + luma(90))
    }
    content((8.10, 1.54), anchor: "center", text(size: 6.6pt, style: "italic")[请求队列已满])
    // C2 的数据响应绕左侧进入 C1 的请求队列
    line((5.08, 0.78), (0.56, 0.78), (0.56, 2.79), (2.19, 2.79),
      mark: (end: "stealth"), stroke: 0.55pt)
    content((3.05, 1.15), anchor: "center", text(size: 7pt)[数据响应])
    // 请求队列把请求交给 C1
    line((3.73, 2.83), (4.92, 2.83), mark: (end: "stealth"), stroke: 0.55pt)
    // C1 的数据响应绕右侧进入 C2 的请求队列
    line((6.09, 2.88), (10.70, 2.88), (10.70, 0.87), (9.0, 0.87),
      mark: (end: "stealth"), stroke: 0.55pt)
    content((7.75, 3.28), anchor: "center", text(size: 7pt)[数据响应])
    // 请求队列把请求交给 C2
    line((7.33, 0.82), (6.15, 0.82), mark: (end: "stealth"), stroke: 0.55pt)
  })
]

#fig([8.5], [用单独网络避免死锁。])[
  #canvas({
    import draw: *
    // 控制器
    circle((5.63, 3.45), radius: 0.50, fill: white, stroke: 0.5pt + luma(80))
    content((5.63, 3.45), anchor: "center", text(size: 7.4pt)[C1])
    circle((5.63, 1.43), radius: 0.50, fill: white, stroke: 0.5pt + luma(80))
    content((5.63, 1.43), anchor: "center", text(size: 7.4pt)[C2])
    // C1 左上两个请求队列（左侧开口）
    line((2.27, 4.75), (3.80, 4.75), stroke: 0.55pt + luma(80))
    line((2.27, 4.01), (3.80, 4.01), stroke: 0.55pt + luma(80))
    line((3.80, 4.01), (3.80, 4.75), stroke: 0.55pt + luma(80))
    for x in (2.90, 3.17, 3.40) {
      line((x, 4.58), (x, 4.15), stroke: 0.45pt + luma(90))
    }
    line((2.22, 3.82), (3.76, 3.82), stroke: 0.55pt + luma(80))
    line((2.22, 3.08), (3.76, 3.08), stroke: 0.55pt + luma(80))
    line((3.76, 3.08), (3.76, 3.82), stroke: 0.55pt + luma(80))
    for x in (2.86, 3.13, 3.36) {
      line((x, 3.64), (x, 3.22), stroke: 0.45pt + luma(90))
    }
    // C2 右下两个请求队列（右侧开口）
    line((7.38, 1.80), (8.92, 1.80), stroke: 0.55pt + luma(80))
    line((7.38, 1.06), (8.92, 1.06), stroke: 0.55pt + luma(80))
    line((7.38, 1.06), (7.38, 1.80), stroke: 0.55pt + luma(80))
    for x in (7.83, 8.08, 8.33) {
      line((x, 1.62), (x, 1.19), stroke: 0.45pt + luma(90))
    }
    line((7.38, 0.81), (8.92, 0.81), stroke: 0.55pt + luma(80))
    line((7.38, 0.07), (8.92, 0.07), stroke: 0.55pt + luma(80))
    line((7.38, 0.07), (7.38, 0.81), stroke: 0.55pt + luma(80))
    for x in (7.83, 8.08, 8.33) {
      line((x, 0.63), (x, 0.20), stroke: 0.45pt + luma(90))
    }
    // C2 的数据响应走左侧单独网络，分别进入 C1 的两个请求队列
    line((5.17, 1.22), (0.29, 1.22), (0.29, 4.41), (2.28, 4.41),
      mark: (end: "stealth"), stroke: 0.55pt)
    line((5.14, 1.34), (0.63, 1.34), (0.63, 3.35), (2.23, 3.35),
      mark: (end: "stealth"), stroke: 0.55pt)
    // 队列输出到 C1
    line((3.80, 4.37), (5.20, 3.70), mark: (end: "stealth"), stroke: 0.55pt)
    line((3.76, 3.39), (5.14, 3.39), mark: (end: "stealth"), stroke: 0.55pt)
    // C1 的数据响应走右侧单独网络，分别进入 C2 的两个请求队列
    line((6.10, 3.61), (10.94, 3.61), (10.94, 0.45), (8.93, 0.45),
      mark: (end: "stealth"), stroke: 0.55pt)
    line((6.13, 3.44), (10.75, 3.44), (10.75, 1.36), (8.93, 1.36),
      mark: (end: "stealth"), stroke: 0.55pt)
    // 队列输出到 C2
    line((7.38, 1.38), (6.15, 1.38), mark: (end: "stealth"), stroke: 0.55pt)
    line((7.38, 0.48), (6.07, 1.19), mark: (end: "stealth"), stroke: 0.55pt)
    // 标签
    content((3.05, 2.85), anchor: "center", text(size: 6.6pt, style: "italic")[请求队列已满])
    content((8.15, 2.08), anchor: "center", text(size: 6.6pt, style: "italic")[请求队列已满])
    content((8.15, 3.84), anchor: "center", text(size: 7pt)[数据响应])
    content((3.08, 0.96), anchor: "center", text(size: 7pt)[数据响应])
  })
]

=== 详细协议规约

表 8.1 与表 8.2 给出包括所有瞬态在内的详细协议规约。与第 8.2.2 节的高层描述相比，最显著区别是瞬态。一致性控制器必须管理处于一致性事务中的块状态，包括缓存控制器在向目录发出请求到收到所有必要响应消息（包括 Data 和可能的 Inv-Ack）之间，收到另一控制器转发的请求的情形。缓存控制器可以把该状态保存在未命中状态处理寄存器（MSHR）中，核用它们跟踪未完成的缓存一致性请求。记号上，我们用 XYAD 形式表示这些瞬态，其中上标 A 表示等待确认，上标 D 表示等待数据。（该记号不同于监听协议，监听协议中上标 A 表示等待请求出现在总线上。）

#tab([8.1], [MSI 目录协议——缓存控制器。])[ #text(size: 6.2pt)[#tbl-8x1()] ]
#tab([8.2], [MSI 目录协议——目录控制器。])[ #text(size: 6.6pt)[#tbl-8x2()] ]

由于这些表乍看有些吓人，下一节走查若干示例场景。

=== 协议操作

该协议使缓存能够以状态 S 与 M 获取块，并以这两种状态之一向目录替换块。

*I 到 S（常见情形 #1）。* 缓存控制器向目录发送 GetS 请求并把块状态从 I 改为 ISD。目录收到请求后，如果目录是所有者（即当前没有缓存以 M 持有块），目录用 Data 消息响应，把块状态改为 S（若尚不是 S），并把请求者加入共享者列表。Data 到达请求者后，缓存控制器把块状态改为 S，完成事务。

*I 到 S（常见情形 #2）。* 缓存控制器向目录发送 GetS 请求并把块状态从 I 改为 ISD。如果目录不是所有者（即存在缓存当前以 M 持有块），目录把请求转发给所有者并把块状态改为瞬态 SD。所有者通过向请求者发送 Data 来响应 Fwd-GetS 消息，并把块状态改为 S。现在的先前所有者还必须向目录发送 Data，因为它把所有权交给目录，目录必须拥有该块的最新副本。Data 到达请求者后，请求者缓存控制器把块状态改为 S 并认为事务完成；Data 到达目录后，目录把它复制到内存、把块状态改为 S 并认为事务完成。

*I 到 S（竞争情形）。* 上述两个 I→S 场景代表常见情形：只有一个针对该块的事务在进行。协议的大部分复杂性来自处理同一块有多个在途事务的不常见情形。例如，读者可能惊讶地发现缓存控制器可以对处于状态 ISD 的块收到 Invalidation。考虑核 C1 发出 GetS 并进入 ISD，而另一核 C2 对同一块发出 GetM，且该 GetM 在 C1 的 GetS 之后到达目录。目录先响应 C1 的 GetS 发送 Data，然后响应 C2 的 GetM 发送 Invalidation。因为 Data 与 Invalidation 在不同网络上传输，它们可能乱序到达，因此 C1 可能在 Data 之前收到 Invalidation。

*I 或 S 到 M。* 缓存控制器向目录发送 GetM 并把块状态从 I 改为 IMAD。在该状态，缓存等待 Data 以及（可能的）Inv-Ack，后者表明其他缓存已使其处于状态 S 的副本失效。缓存控制器知道应期待多少个 Inv-Ack，因为 Data 消息包含 AckCount，它可能为零。图 8.3 图示目录响应 GetM 请求的三种常见情形。如果目录处于状态 I，它只需发送 AckCount 为零的 Data 并转到状态 M。如果处于状态 M，目录控制器把请求转发给所有者并更新块的所有者；现在的先前所有者通过发送 AckCount 为零的 Data 响应 Fwd-GetM。最后一种常见情形是目录处于状态 S：目录响应 Data 和一个等于共享者数量的 AckCount，并向共享者列表中的每个核发送 Invalidations。收到 Invalidations 的缓存控制器使共享副本失效并向请求者发送 Inv-Ack。请求者收到最后一个 Inv-Ack 时迁移到状态 M。注意表 8.1 中特殊的 Last-Inv-Ack 事件简化了协议规约。

这些常见情形忽略了某些可能突显目录协议并发性的竞争。例如，核 C1 的缓存块处于状态 IMA 并收到来自 C2 缓存控制器的 Fwd-GetS。这种情况之所以可能，是因为目录已经向 C1 发送 Data、向共享者发送 Invalidation 消息并把状态改为 M。当 C2 的 GetS 到达目录时，目录直接把它转发给所有者 C1。该 Fwd-GetS 可能在所有 Inv-Ack 到达 C1 之前到达 C1。此时我们的协议只是停顿，缓存控制器等待 Inv-Ack。由于 Inv-Ack 在单独网络上传输，保证不会阻塞在未处理的 Fwd-GetS 后面。

*M 到 I。* 要逐出处于状态 M 的块，缓存控制器发送携带数据的 PutM 请求并把块状态改为 MIA。目录收到 PutM 后更新 LLC/内存、以 Put-Ack 响应并迁移到状态 I。在请求者收到 Put-Ack 之前，块状态实际上仍为 M，缓存控制器必须响应对该块的转发一致性请求。如果缓存控制器在发送 PutM 与收到 Put-Ack 之间收到转发的请求（Fwd-GetS 或 Fwd-GetM），它响应该请求并把块状态分别改为 SIA 或 IIA。这些瞬态实际上分别是 S 与 I，但表示缓存控制器必须等待 Put-Ack 以完成到 I 的过渡。

*S 到 I。* 与上一章的监听协议不同，我们的目录协议不静默逐出处于状态 S 的块。要替换处于状态 S 的块，缓存控制器发送 PutS 请求并把块状态改为 SIA。目录收到 PutS 后以 Put-Ack 响应。在请求者收到 Put-Ack 之前，块状态实际上是 S。如果缓存控制器在发送 PutS 之后、收到 Put-Ack 之前收到 Invalidation 请求，它把块状态改为 IIA。该瞬态实际上是 I，但表示缓存控制器必须等待 Put-Ack 以完成从 S 到 I 的事务。

=== 协议简化

该协议相对直接，为获得这种简单性牺牲了一些性能。现在讨论两个简化：

- 除只有三个稳定状态外，最显著的简化是协议在某些情形下停顿。例如，缓存控制器在瞬态中收到转发请求时会停顿。更高性能的选项（第 8.7.2 节讨论）是处理消息并增加更多瞬态。
- 第二个简化是目录针对正在从 S 改为 M 的缓存发送 Data（以及 AckCount）。缓存已经拥有有效数据，因此目录只需发送不含数据的 AckCount 就足够。我们把添加这种新消息类型推迟到第 8.4 节呈现 MOSI 协议时。

== 增加 Exclusive 状态

正如我们在监听协议背景下所讨论的，增加 Exclusive（E）状态是重要优化，因为它使核先读后写块只需一次一致性事务，而不是 MSI 协议所需的两次。最高层上，该优化独立于缓存一致性使用监听还是目录。如果核发出 GetS 且块当前未被其他核共享，请求者可以以状态 E 获得块。随后核可以静默地把块状态从 E 升级到 M，而无需再发一致性请求。

本节把 E 状态加入基线 MSI 目录协议。与上一章 MESI 监听协议一样，协议操作取决于 E 状态是否被视为所有权状态。与 MESI 监听协议一样，主要操作差异在于确定哪个一致性控制器应响应目录以状态 E 交给缓存的块的请求：自目录以 E 交给缓存以来，该块可能已被静默从 E 升级到 M。

在 E 块被拥有的协议中，方案很简单：以 E（或 M）持有块的缓存是所有者，因此必须响应请求。发给目录的一致性请求将被转发给以状态 E 持有块的缓存。因为 E 状态是所有权状态，E 块的逐出不能静默进行；缓存必须向目录发出 PutE 请求。没有显式 PutE，目录就不会知道自己现在是所有者、应响应到来的缓存一致性请求。由于本引论假定 E 块被拥有，这就是本节 MESI 协议实现的简单方案。

在 E 块不被拥有的协议中，E 块可以静默逐出，但协议复杂性增加。考虑核 C1 以状态 E 获得块，随后目录收到核 C2 的 GetS 或 GetM。目录知道 C1 要么 (i) 仍处于 E；(ii) 处于 M（若 C1 通过从 E 到 M 的静默升级执行了存储）；要么 (iii) 处于 I（若协议允许 C1 执行静默 PutE）。如果 C1 处于 M，目录必须把请求转发给 C1，使 C1 能提供最新数据版本。如果 C1 处于 E，C1 或目录都可以响应，因为它们拥有相同数据。如果 C1 处于 I，目录必须响应。一种方案（在第 8.8.1 节 SGI Origin [10] 案例研究中更详细描述）是让 C1 与目录都响应；另一种方案是让目录把请求转发给 C1：若 C1 处于 I，C1 通知目录响应 C2；否则 C1 响应 C2 并通知目录无需响应。

=== 高层协议规约

图 8.6 规定事务的高层视图，突出与 MSI 协议的不同之处。只有两个显著区别。第一，存在从 I 到 E 的过渡，当目录收到处于状态 I 的块的 GetS 时发生。第二，存在用于逐出状态 E 块的 PutE 事务。因为 E 是所有权状态，E 块不能静默逐出。与状态 M 的块不同，E 块是干净的，因此 PutE 无需携带数据；目录已经拥有该块的最新副本。

#fig([8.6], [MESI 目录协议的高层描述。在每个过渡中，请求事务的缓存控制器记作“Req”。])[
  #canvas({
    import draw: *
    // 状态节点：bold 表示相对 MSI 协议新增/改变的过渡
    let node(x, y, name, trans, bold: false) = {
      circle((x, y), radius: 0.52, fill: white, stroke: (if bold { 1.3pt } else { 0.55pt }) + luma(30))
      content((x, y), anchor: "center", text(size: 5.7pt, weight: if bold { "bold" } else { "regular" }, align(center, name + "\n" + trans)))
    }
    let arc(p, q, bend: 0.5, lab: none, lp: none, r: 0.52, bold: false) = {
      let dx = q.at(0) - p.at(0)
      let dy = q.at(1) - p.at(1)
      let L = calc.sqrt(dx * dx + dy * dy)
      let a = (p.at(0) + dx / L * r, p.at(1) + dy / L * r)
      let b = (q.at(0) - dx / L * r, q.at(1) - dy / L * r)
      _arrow(a, b, bend: bend, stroke: if bold { 1.25pt } else { 0.55pt })
      if lab != none {
        let m = ((a.at(0) + b.at(0)) / 2, (a.at(1) + b.at(1)) / 2)
        let l = if lp == none { (m.at(0) - dy / L * (bend + 0.22), m.at(1) + dx / L * (bend + 0.22)) } else { lp }
        content(l, anchor: "center", text(size: 5.9pt, weight: if bold { "bold" } else { "regular" }, lab))
      }
    }
    let heading(x, y, lab) = content((x, y), anchor: "center", text(size: 6.9pt, weight: "bold", lab))

    // ===== 第一行：I→S（两种情形）与 I→E =====
    node(1.4, 12.7, "Req", "I→S")
    node(3.4, 12.7, "Dir", "S→S")
    arc((1.4, 12.7), (3.4, 12.7), bend: 0.45, lab: "(1) GetS", lp: (2.4, 13.7))
    arc((3.4, 12.7), (1.4, 12.7), bend: 0.45, lab: "(2) Data", lp: (2.4, 11.7))
    node(6.0, 12.7, "Req", "I→S")
    node(8.0, 12.7, "Dir", "M→S")
    node(10.1, 12.7, "Owner", "M→S\nE→S")
    arc((6.0, 12.7), (8.0, 12.7), bend: 0.4, lab: "(1) GetS", lp: (7.0, 13.65))
    arc((8.0, 12.7), (10.1, 12.7), bend: 0.4, lab: "(2) Fwd-GetS", lp: (9.05, 13.65))
    arc((10.1, 12.7), (8.0, 12.7), bend: 0.4, lab: "(3) Data", lp: (9.05, 11.75))
    arc((10.1, 12.7), (6.0, 12.7), bend: 0.95, lab: "(3) Data", lp: (8.05, 11.15))
    node(12.9, 12.7, "Req", "I→E", bold: true)
    node(14.9, 12.7, "Dir", "I→E", bold: true)
    arc((12.9, 12.7), (14.9, 12.7), bend: 0.5, lab: "(1) GetS", lp: (13.9, 13.75), bold: true)
    arc((14.9, 12.7), (12.9, 12.7), bend: 0.5, lab: "(2) Data", lp: (13.9, 11.65), bold: true)
    heading(2.4, 10.95, [从 I 到 S 的过渡])
    heading(13.9, 10.95, [从 I 到 E 的过渡])

    // ===== 第二行：I→M 与 M→M / E→M =====
    node(1.4, 9.6, "Req", "I→M")
    node(3.4, 9.6, "Dir", "I→M")
    arc((1.4, 9.6), (3.4, 9.6), bend: 0.45, lab: "(1) GetM", lp: (2.4, 10.65))
    arc((3.4, 9.6), (1.4, 9.6), bend: 0.45, lab: "(2) Data[ack=0]", lp: (2.4, 8.6))
    node(6.0, 9.6, "Req", "I→M")
    node(8.0, 9.6, "Dir", "M→M\nE→M", bold: true)
    node(10.1, 9.6, "Owner", "M→I\nE→I", bold: true)
    arc((6.0, 9.6), (8.0, 9.6), bend: 0.4, lab: "(1) GetM", lp: (7.0, 10.55))
    arc((8.0, 9.6), (10.1, 9.6), bend: 0.4, lab: "(2) Fwd-GetM", lp: (9.05, 10.55))
    arc((10.1, 9.6), (6.0, 9.6), bend: 1.0, lab: "(3) Data[ack=0]", lp: (9.05, 8.1))

    // ===== 第三行：S→M（含共享者失效）=====
    node(1.4, 5.9, "Req", "I→M\nS→M")
    node(3.4, 5.9, "Dir", "S→M")
    node(6.7, 6.75, "Sharer", "S→I")
    node(6.7, 5.05, "Sharer", "S→I")
    arc((1.4, 5.9), (3.4, 5.9), bend: 0.45, lab: "(1) GetM", lp: (2.7, 6.55))
    arc((3.4, 5.9), (1.4, 5.9), bend: 0.45, lab: "(2) Data[ack>0]", lp: (2.4, 4.95))
    arc((3.4, 5.9), (6.7, 6.75), bend: 0.3, lab: "(2) Inv", lp: (5.3, 6.9))
    arc((3.4, 5.9), (6.7, 5.05), bend: -0.3, lab: "(2) Inv", lp: (5.3, 4.55))
    arc((6.7, 6.75), (1.4, 5.9), bend: -1.85, lab: "(3) Inv-Ack", lp: (4.0, 8.55))
    arc((6.7, 5.05), (1.4, 5.9), bend: 1.8, lab: "(3) Inv-Ack", lp: (4.0, 4.0))
    content((11.6, 5.8), anchor: "center", text(size: 6.1pt, style: "italic", align(center)[注：唯一的共享者可能就是请求者；\ 此时不发送任何 Invalidation 消息，且 Dir 发给 Req 的\ Data 消息中 AckCount 为零。]))
    heading(5.6, 2.85, [从 I 或 S 到 M 的过渡。从 E 到 M 的过渡是静默的])

    // ===== 第四行：M / E / S → I =====
    node(1.4, 1.1, "Req", "M→I")
    node(3.4, 1.1, "Dir", "M→I")
    arc((1.4, 1.1), (3.4, 1.1), bend: 0.45, lab: "(1) PutM+data", lp: (2.4, 2.15))
    arc((3.4, 1.1), (1.4, 1.1), bend: 0.45, lab: "(2) Put-Ack", lp: (2.4, 0.05))
    node(5.9, 1.1, "Req", "E→I", bold: true)
    node(7.9, 1.1, "Dir", "E→I", bold: true)
    arc((5.9, 1.1), (7.9, 1.1), bend: 0.5, lab: "(1) PutE (no data)", lp: (6.9, 2.2), bold: true)
    arc((7.9, 1.1), (5.9, 1.1), bend: 0.5, lab: "(2) Put-Ack", lp: (6.9, 0.0), bold: true)
    node(10.4, 1.1, "Req", "S→I")
    node(12.4, 1.1, "Dir", "S→I\nS→S")
    arc((10.4, 1.1), (12.4, 1.1), bend: 0.45, lab: "(1) PutS", lp: (11.4, 2.1))
    arc((12.4, 1.1), (10.4, 1.1), bend: 0.45, lab: "(2) Put-Ack", lp: (11.4, 0.05))
    heading(6.9, -0.55, [从 M、E 或 S 到 I 的过渡])
  })
]

=== 详细协议规约

表 8.3 与表 8.4 给出 MESI 协议包括瞬态在内的详细规约。与 MSI 协议的不同之处用粗体标出。协议在缓存状态集合中既增加稳定 E 状态，也增加瞬态以处理初始处于 E 状态块的事务。

该协议比 MSI 协议复杂一些，增加的复杂性大多在目录控制器。除了状态更多，目录控制器还必须区分更多可能事件。例如，当 PutS 到达时，目录必须区分这是否是“最后一个” PutS，即该 PutS 是否来自当前唯一共享者。如果这是最后一个 PutS，则目录状态变为 I。

#tab([8.3], [MESI 目录协议——缓存控制器。])[ #text(size: 5.9pt)[#tbl-8x3()] ]
#tab([8.4], [MESI 目录协议——目录控制器。])[ #text(size: 6.6pt)[#tbl-8x4()] ]

== 增加 Owned 状态

与第 7 章向基线 MSI 监听协议添加 Owned 状态的理由相同，体系结构设计师可能希望向第 8.2 节的基线 MSI 目录协议添加 Owned 状态。回想第 2 章：如果缓存以 Owned 状态持有块，则该块有效、只读、脏（即最终必须更新内存）并被拥有（即缓存必须响应对该块的一致性请求）。添加 Owned 状态在三个方面重要地改变协议（与 MSI 相比）：(1) 持有状态 M 块的缓存观察到 Fwd-GetS 时把状态改为 O，无需（立即）把数据复制回 LLC/内存；(2) 更多一致性请求由缓存（处于 O 状态）满足，而不是由 LLC/内存满足；(3) 存在更多 3 跳事务（在 MSI 协议中本应由 LLC/内存满足）。

=== 高层协议规约

图 8.7 规定事务的高层视图，突出与 MSI 协议的不同之处。最有趣的差异是：当所有者缓存中的块处于 O、一个或多个共享者缓存中的块处于 S 时，处于 I 或 S 的块的请求者向目录发送 GetM 的事务。此时目录把 GetM 转发给所有者并附上 AckCount，同时向每个共享者发送 Invalidations。所有者收到 Fwd-GetM 后向请求者发送 Data 和 AckCount。请求者利用收到的 AckCount 确定何时收到最后一个 Inv-Ack。如果 GetM 的请求者就是所有者（处于状态 O），也有类似事务；区别在于目录直接把 AckCount 发给请求者，因为请求者就是所有者。

该协议有一个 PutO 事务，与 PutM 事务几乎相同。它包含数据的原因与 PutM 相同，即 M 与 O 都是脏状态。

#fig([8.7], [MOSI 目录协议的高层描述。在每个过渡中，请求事务的缓存控制器记作“Req”。])[
  #canvas({
    import draw: *
    let node(x, y, name, trans, bold: false) = {
      circle((x, y), radius: 0.52, fill: white, stroke: (if bold { 1.3pt } else { 0.55pt }) + luma(30))
      content((x, y), anchor: "center", text(size: 5.7pt, weight: if bold { "bold" } else { "regular" }, align(center, name + "\n" + trans)))
    }
    let arc(p, q, bend: 0.5, lab: none, lp: none, r: 0.52, bold: false) = {
      let dx = q.at(0) - p.at(0)
      let dy = q.at(1) - p.at(1)
      let L = calc.sqrt(dx * dx + dy * dy)
      let a = (p.at(0) + dx / L * r, p.at(1) + dy / L * r)
      let b = (q.at(0) - dx / L * r, q.at(1) - dy / L * r)
      _arrow(a, b, bend: bend, stroke: if bold { 1.25pt } else { 0.55pt })
      if lab != none {
        let m = ((a.at(0) + b.at(0)) / 2, (a.at(1) + b.at(1)) / 2)
        let l = if lp == none { (m.at(0) - dy / L * (bend + 0.22), m.at(1) + dx / L * (bend + 0.22)) } else { lp }
        content(l, anchor: "center", text(size: 5.9pt, weight: if bold { "bold" } else { "regular" }, lab))
      }
    }
    let heading(x, y, lab) = content((x, y), anchor: "center", text(size: 6.9pt, weight: "bold", lab))

    // ===== 第一行：I→S（Dir 直接响应 / 经 Owner 转发）=====
    node(1.5, 16.2, "Req", "I→S")
    node(3.6, 16.2, "Dir", "I→S\nS→S")
    arc((1.5, 16.2), (3.6, 16.2), bend: 0.45, lab: "(1) GetS", lp: (2.55, 17.25))
    arc((3.6, 16.2), (1.5, 16.2), bend: 0.45, lab: "(2) Data", lp: (2.55, 15.15))
    node(6.4, 16.2, "Req", "I→S")
    node(8.6, 16.2, "Dir", "M→O\nO→O", bold: true)
    node(10.8, 16.2, "Owner", "M→O\nO→O", bold: true)
    arc((6.4, 16.2), (8.6, 16.2), bend: 0.4, lab: "(1) GetS", lp: (7.5, 17.2))
    arc((8.6, 16.2), (10.8, 16.2), bend: 0.4, lab: "(2) Fwd-GetS", lp: (9.7, 17.2))
    arc((10.8, 16.2), (6.4, 16.2), bend: 1.0, lab: "(3) Data", lp: (8.6, 14.65))
    heading(2.55, 14.3, [从 I 到 S 的过渡])

    // ===== 第二行：I→M 与 M→M =====
    node(1.5, 12.9, "Req", "I→M")
    node(3.6, 12.9, "Dir", "I→M")
    arc((1.5, 12.9), (3.6, 12.9), bend: 0.45, lab: "(1) GetM", lp: (2.55, 13.95))
    arc((3.6, 12.9), (1.5, 12.9), bend: 0.45, lab: "(2) Data[ack=0]", lp: (2.55, 11.85))
    node(6.4, 12.9, "Req", "I→M")
    node(8.6, 12.9, "Dir", "M→M")
    node(10.8, 12.9, "Owner", "M→I")
    arc((6.4, 12.9), (8.6, 12.9), bend: 0.4, lab: "(1) GetM", lp: (7.5, 13.9))
    arc((8.6, 12.9), (10.8, 12.9), bend: 0.4, lab: "(2) Fwd-GetM", lp: (9.7, 13.9))
    arc((10.8, 12.9), (6.4, 12.9), bend: 0.85, lab: "(3) Data[ack=0]", lp: (8.6, 11.6))

    // ===== 第三行左：S→M（含共享者）=====
    node(1.5, 9.7, "Req", "I→M\nS→M")
    node(3.6, 9.7, "Dir", "S→M")
    node(6.9, 10.55, "Sharer", "S→I")
    node(6.9, 8.85, "Sharer", "S→I")
    arc((1.5, 9.7), (3.6, 9.7), bend: 0.45, lab: "(1) GetM", lp: (3.0, 10.4))
    arc((3.6, 9.7), (1.5, 9.7), bend: 0.45, lab: "(2) Data[ack>0]", lp: (2.55, 8.7))
    arc((3.6, 9.7), (6.9, 10.55), bend: 0.3, lab: "(2) Inv", lp: (5.3, 10.55))
    arc((3.6, 9.7), (6.9, 8.85), bend: -0.3, lab: "(2) Inv", lp: (5.3, 8.4))
    arc((6.9, 10.55), (1.5, 9.7), bend: -1.85, lab: "(3) Inv-Ack", lp: (4.0, 11.45))
    arc((6.9, 8.85), (1.5, 9.7), bend: 1.8, lab: "(3) Inv-Ack", lp: (4.0, 6.95))
    // ===== 第三行右：Dir 为 O 的 S→M（Owner 处于 O）=====
    node(8.7, 9.7, "Req", "I→M\nS→M")
    node(10.9, 9.7, "Dir", "O→M", bold: true)
    node(13.6, 10.55, "Owner", "O→I", bold: true)
    node(13.6, 8.85, "Sharer", "S→I")
    arc((8.7, 9.7), (10.9, 9.7), bend: 0.4, lab: "(1) GetM", lp: (9.7, 10.3))
    arc((10.9, 9.7), (13.6, 10.55), bend: 0.45, lab: "(2) Fwd-GetM[ack>=0]", lp: (11.6, 11.25), bold: true)
    arc((13.6, 10.55), (8.7, 9.7), bend: -1.25, lab: "(3) Data[ack>=0]", lp: (10.9, 11.95), bold: true)
    arc((10.9, 9.7), (13.6, 8.85), bend: -0.45, lab: "(2) Inv", lp: (12.35, 8.5))
    arc((13.6, 8.85), (8.7, 9.7), bend: 1.25, lab: "(3) Inv-Ack", lp: (11.0, 6.95))
    heading(7.3, 7.9, [从 I 或 S 到 M 的过渡])

    // ===== 第四行左：O→M（Req 即 Owner）=====
    node(1.5, 5.5, "Req", "O→M", bold: true)
    node(3.6, 5.5, "Dir", "O→M", bold: true)
    node(6.9, 6.35, "Sharer", "S→I")
    node(6.9, 4.65, "Sharer", "S→I")
    arc((1.5, 5.5), (3.6, 5.5), bend: 0.45, lab: "(1) GetM", lp: (2.9, 6.2))
    arc((3.6, 5.5), (1.5, 5.5), bend: 0.45, lab: "(2) AckCount", lp: (2.55, 4.55), bold: true)
    arc((3.6, 5.5), (6.9, 6.35), bend: 0.3, lab: "(2) Inv", lp: (5.3, 6.6))
    arc((3.6, 5.5), (6.9, 4.65), bend: -0.3, lab: "(2) Inv", lp: (5.3, 4.2))
    arc((6.9, 6.35), (1.5, 5.5), bend: -1.85, lab: "(3) Inv-Ack", lp: (4.0, 8.1))
    arc((6.9, 4.65), (1.5, 5.5), bend: 1.8, lab: "(3) Inv-Ack", lp: (4.0, 2.95))
    heading(4.2, 2.35, [从 O 到 M 的过渡])

    // ===== 第四行中：PutO+data =====
    node(8.6, 5.5, "Req", "O→I", bold: true)
    node(10.7, 5.5, "Dir", "O→I\nO→S", bold: true)
    arc((8.6, 5.5), (10.7, 5.5), bend: 0.5, lab: "(1) PutO+data", lp: (9.65, 6.65), bold: true)
    arc((10.7, 5.5), (8.6, 5.5), bend: 0.5, lab: "(2) Put-Ack", lp: (9.65, 4.45), bold: true)

    // ===== 第四行右：PutS 与 PutM+data =====
    node(13.2, 6.9, "Req", "S→I")
    node(15.1, 6.9, "Dir", "S→I\nS→S")
    arc((13.2, 6.9), (15.1, 6.9), bend: 0.45, lab: "(1) PutS", lp: (14.15, 7.9))
    arc((15.1, 6.9), (13.2, 6.9), bend: 0.45, lab: "(2) Put-Ack", lp: (14.15, 5.9))
    node(13.2, 4.2, "Req", "M→I")
    node(15.1, 4.2, "Dir", "M→I")
    arc((13.2, 4.2), (15.1, 4.2), bend: 0.45, lab: "(1) PutM+data", lp: (14.15, 5.2))
    arc((15.1, 4.2), (13.2, 4.2), bend: 0.45, lab: "(2) Put-Ack", lp: (14.15, 3.2))
    heading(13.6, 2.35, [从 M、O 或 S 到 I 的过渡])
  })
]

=== 详细协议规约

表 8.5 与表 8.6 给出 MOSI 协议包括瞬态在内的详细规约。与 MSI 协议的不同之处用粗体标出。协议在缓存状态集合中既增加稳定 O 状态，也增加瞬态 OMAC、OMA 与 OIA 来处理初始处于 O 状态块的事务。状态 OMAC 表示缓存既等待来自缓存的 Inv-Ack（A），又等待来自目录的 AckCount（C），但不等待数据；因为该块初始处于 O，它已有有效数据。

当核 C1 的缓存控制器持有处于 OMAC 或 SMAD 的块并收到来自核 C2 对该块的 Fwd-GetM 或 Invalidation 时，会出现有趣情形。要使该情形发生，C2 的 GetM 必须已在目录处排在 C1 的 GetM 之前。因此目录状态在观察到 C1 的 GetM 之前就已变为 M（由 C2 拥有）。当 C2 的 Fwd-GetM 或 Invalidation 到达 C1 时，C1 必须意识到 C2 的 GetM 先被排序。于是 C1 的缓存状态从 OMAC 或 SMAD 改为 IMAD。来自 C2 的转发 GetM 或 Invalidation 使 C1 的缓存块失效，现在 C1 必须同时等待 Data 与 Inv-Ack。

#tab([8.5], [MOSI 目录协议——缓存控制器。])[ #text(size: 5.8pt)[#tbl-8x5()] ]
#tab([8.6], [MOSI 目录协议——目录控制器。])[ #text(size: 6.4pt)[#tbl-8x6()] ]

== 表示目录状态

前面各节假定完整的目录：目录维护每个块的完整状态，包括所有（可能）持有共享副本的缓存完整集合。然而这一假定与目录协议的主要动机——可扩展性——相矛盾。在缓存数量很大（即潜在共享者数量很大）的系统中，为每个块维护完整共享者集合需要大量存储，即使使用紧凑的位向量表示。对于缓存数量适中的系统，维护完整集合可能合理，但更大规模系统的体系结构设计师可能希望更可扩展的目录状态维护方案。

减少目录为每个块维护的状态有很多方式。这里讨论两种重要技术：粗粒度目录与有限指针目录。我们分别讨论它们，但注意它们可以组合。我们把每种方案与基线设计（图 8.8 顶部项所示）对比。

#fig([8.8], [含 C 个节点的系统中一个块的目录状态表示。])[
  #canvas({
    import draw: *
    // 完整目录
    content((0.4, 5.75), anchor: "west", text(size: 6.8pt)[完整目录：共享者列表每位表示一个缓存])
    rect((0.4, 4.9), (11.6, 5.55), fill: white, stroke: 0.5pt + luma(90))
    line((1.3, 4.9), (1.3, 5.55), stroke: 0.4pt)
    line((3.9, 4.9), (3.9, 5.55), stroke: 0.4pt)
    content((0.85, 5.2), anchor: "center", text(size: 6.2pt)[状态])
    content((2.6, 5.2), anchor: "center", text(size: 6.2pt)[所有者])
    content((7.75, 5.2), anchor: "center", text(size: 6.2pt)[完整共享者列表（一位热独热，C 位）])
    // 粗目录
    content((0.4, 4.25), anchor: "west", text(size: 6.8pt)[粗粒度目录：每位表示 K 个缓存])
    rect((0.4, 3.4), (11.6, 4.05), fill: white, stroke: 0.5pt + luma(90))
    line((1.3, 3.4), (1.3, 4.05), stroke: 0.4pt)
    line((3.9, 3.4), (3.9, 4.05), stroke: 0.4pt)
    content((0.85, 3.7), anchor: "center", text(size: 6.2pt)[状态])
    content((2.6, 3.7), anchor: "center", text(size: 6.2pt)[所有者])
    content((7.75, 3.7), anchor: "center", text(size: 6.2pt)[粗共享者列表（C/K 位）])
    // 有限指针
    content((0.4, 2.75), anchor: "west", text(size: 6.8pt)[有限指针目录：i 个指针，每个 $log_2 C$ 位])
    rect((0.4, 1.9), (11.6, 2.55), fill: white, stroke: 0.5pt + luma(90))
    line((1.3, 1.9), (1.3, 2.55), stroke: 0.4pt)
    line((3.9, 1.9), (3.9, 2.55), stroke: 0.4pt)
    content((0.85, 2.2), anchor: "center", text(size: 6.2pt)[状态])
    content((2.6, 2.2), anchor: "center", text(size: 6.2pt)[所有者])
    content((7.75, 2.2), anchor: "center", text(size: 6.2pt)[指向 i 个共享者的指针])
  })
]

=== 粗粒度目录

拥有完整共享者集合使目录能只向持有状态 S 块的那些缓存控制器发送 Invalidation 消息。减少目录状态的一种方式是保守地维护一个实际共享者集合的超集的粗共享者列表。即共享者列表中的每一项对应一组 K 个缓存，如图 8.8 中间项所示。如果该组中一个或多个缓存（可能）以状态 S 持有块，则置位共享者列表中的对应位。GetM 会使目录控制器向该组中所有 K 个缓存发送 Invalidation。因此，粗粒度目录以额外互连网络带宽（用于不必要的 Invalidation 消息）以及缓存控制器处理这些额外消息的带宽为代价，减少目录状态。

=== 有限指针目录

在含 C 个缓存的芯片中，完整共享者列表需要 C 项、每项一位，共 C 位。然而研究表明，许多块没有共享者或只有一个共享者。有限指针目录利用这一观察，设 $i$（$i < C$）项，每项需要 $log_2 C$ 位，共 i·$log_2 C$ 位，如图 8.8 底部项所示。有限指针目录需要某种额外机制来处理系统试图添加第 i+1 个共享者（希望不常见）的情形。处理这些情形有三种经过充分研究的方案，用记号 DiriX [2, 8] 表示，其中 i 指共享者指针数，X 指系统试图添加第 i+1 个共享者时的处理机制。

- *广播（DiriB）：* 如果已有 i 个共享者而另一个 GetS 到达，目录控制器把块状态设为表示后续 GetM 需要目录向所有缓存广播 Invalidation（即新的“共享者过多”状态）。DiriB 的缺点是即使只有 K 个共享者（$i < K < C$），目录也可能必须向所有 C 个缓存广播，要求目录控制器发送（并让缓存控制器处理）C−K 条不必要的 Invalidation 消息。极限情形 Dir0B 把这种方法推到极致：消除所有指针，并对所有一致性操作要求广播。最初的 Dir0B 提议每块维护两个状态位，编码三个 MSI 状态外加特殊的“单共享者”状态 [3]。这个新状态有助于在缓存试图把 S 副本升级为 M 副本时消除广播（类似于 Exclusive 状态优化）。类似地，目录的 I 状态在内存拥有块时消除广播。AMD 的 Coherent HyperTransport [6] 实现了 Dir0B 的一个版本，不使用任何目录状态，放弃了这些优化但消除了存储任何目录状态的需要；所有发送到目录的请求随后被广播给所有缓存。

- *不广播（DiriNB）：* 如果已有 i 个共享者而另一个 GetS 到达，目录要求当前某个共享者使自己失效，为新的请求者在共享者列表中腾出空间。由于使共享者失效花费时间，这种方案对广泛共享的块（即被超过 i 个节点共享的块）可能带来显著性能损失。DiriNB 对带一致性指令缓存的系统尤其成问题，因为代码经常被广泛共享。

- *软件（DiriSW）：* 如果已有 i 个共享者而另一个 GetS 到达，系统陷入软件处理程序。陷入软件带来很大灵活性，例如在软件管理的数据结构中维护完整共享者列表。然而，由于陷入软件带来显著性能成本和实现复杂性，这种方法在商业上接受度有限。

== 目录组织

逻辑上，目录为每个内存块包含一个目录项。许多传统的基于目录的系统把目录控制器与内存控制器集成，直接通过在内存上增加存储来实现这种逻辑抽象。例如，SGI Origin 增加额外 DRAM 芯片来存储每个内存块的完整目录状态 [10]。

然而，在当今具有大型 LLC 的多核处理器中，传统目录设计不太合理。第一，体系结构设计师不希望目录访问片外内存的延迟与功耗开销，尤其是对片上缓存的数据。第二，系统设计师不愿接受巨大的片外目录状态，因为在任意时刻几乎所有的内存块都没有被缓存。这些缺点促使体系结构设计师通过只在片上缓存目录项子集来优化常见情形。本节余下部分讨论目录缓存设计，其中若干设计曾由 Marty 与 Hill [13] 分类。

与常规指令和数据缓存一样，目录缓存 [7] 提供对完整目录状态子集的更快访问。因为目录汇总了一致性缓存的状态，它们表现出类似于指令和数据访问的局部性，但只需存储每个块的一致性状态而非数据。因此，相对较小的目录缓存就能达到高命中率。目录缓存不影响一致性协议的功能，只是降低平均目录访问延迟。在多核处理器时代，目录缓存变得更加重要。在核位于不同芯片和/或板卡的旧系统中，消息延迟足够长，往往能摊销目录访问延迟。在多核处理器内部，消息从一个核到另一个核只需几个周期，片外目录访问延迟往往使通信延迟相形见绌，成为瓶颈。因此，多核处理器有强烈动机实现片上目录缓存，避免代价高昂的片外访问。

片上目录缓存包含完整目录项集合的一个子集。因此关键设计问题是处理目录缓存缺失，即当一致性请求到达时，其块的目录项不在目录缓存中。

表 8.7 总结这些设计选项，下面依次描述。

#tab([8.7], [比较目录缓存设计。])[ #text(size: 7pt)[#tbl-8x7()] ]

=== 由 DRAM 支撑的目录缓存

最直接的设计是像传统多芯片多处理器那样把完整目录保存在 DRAM 中，并使用单独的目录缓存结构降低平均访问延迟。在该目录缓存中缺失的一致性请求导致访问该 DRAM 目录。这种设计虽然直接，但有几个重要缺点。第一，它需要大量 DRAM 保存目录，包括绝大多数当前未在片上缓存的块的状态。第二，因为目录缓存与 LLC 解耦，可能出现在 LLC 命中但在目录缓存缺失，从而即使数据在本地可用也要承担 DRAM 访问。最后，目录缓存替换必须把目录项写回 DRAM，带来高延迟与功耗开销。

=== 包含式目录缓存

我们可以利用“只需为正在片上缓存的块缓存目录状态”这一观察，设计更具成本效益的目录缓存。如果目录缓存持有片上所有缓存块超集的目录项，我们称其为*包含式目录缓存*（inclusive directory cache）。包含式目录缓存充当“完美”目录缓存：对片上缓存块的访问从不缺失。不需要在 DRAM 中存储完整目录。包含式目录缓存中的缺失表示块处于状态 I；缺失不是访问某个后备目录存储的前兆。

现在讨论两种包含式目录缓存设计，以及适用于二者的一个优化。

*嵌入包含式 LLC 的包含式目录缓存。* 最简单的目录缓存设计依赖与上层缓存保持包含关系的 LLC。缓存包含意味着如果块在上层缓存中，那么它也必须在更低层缓存中。对于图 8.1 的系统模型，LLC 包含意味着如果块在核的 L1 缓存中，那么它也必须在 LLC 中。

LLC 包含的一个结果是：如果块不在 LLC 中，它也不在 L1 缓存中，因此片上所有缓存中必处于状态 I。包含式目录缓存利用这一性质，把每个块的一致性状态嵌入 LLC。如果一致性请求发给 LLC/目录控制器且所请求地址不在 LLC 中，目录控制器知道所请求块未被片上缓存，因此在所有 L1 中都处于状态 I。

因为目录镜像 LLC 内容，整个目录缓存可以简单地通过给 LLC 中每个块添加额外位来嵌入 LLC。这些增加的位可能带来不小开销，取决于核数与目录状态的表示格式。图 8.9 展示把该目录状态加入 LLC 缓存块的情形，并与没有 LLC 嵌入目录缓存的系统 LLC 块对比。

不幸的是，LLC 包含有几个重要缺点。第一，尽管 LLC 包含对私有缓存层次结构可以自动维护（若下层缓存有足够相联度 [4]），但对于我们系统模型中的共享缓存，一般在替换 LLC 中块时有必要发送特殊的“Recall”请求以使 L1 缓存中的块失效（本节稍后讨论）。更重要的是，LLC 包含需要维护上层缓存中块的多余副本。在多核处理器中，上层缓存的合计容量可能占 LLC 容量的相当大比例（有时甚至更大）。

#fig([8.9], [实现 LLC 嵌入目录缓存的成本。])[
  #canvas({
    import draw: *
    rect((0.6, 4.0), (4.0, 4.7), fill: white, stroke: 0.5pt + luma(90))
    rect((4.0, 4.0), (7.0, 4.7), fill: white, stroke: 0.5pt + luma(90))
    content((2.3, 4.35), anchor: "center", text(size: 7.4pt)[Tag])
    content((5.5, 4.35), anchor: "center", text(size: 7.4pt)[Data])
    content((3.8, 3.45), anchor: "center", text(size: 7.4pt)[(a) 典型 LLC 块])
    rect((0.6, 1.9), (2.1, 2.6), fill: luma(235), stroke: 0.5pt + luma(90))
    rect((2.1, 1.9), (5.0, 2.6), fill: white, stroke: 0.5pt + luma(90))
    rect((5.0, 1.9), (7.0, 2.6), fill: white, stroke: 0.5pt + luma(90))
    content((1.35, 2.25), anchor: "center", text(size: 7pt)[目录状态])
    content((3.55, 2.25), anchor: "center", text(size: 7.4pt)[Tag])
    content((6.0, 2.25), anchor: "center", text(size: 7.4pt)[Data])
    content((3.2, 1.35), anchor: "center", text(size: 7.4pt)[(b) 带 LLC 嵌入目录缓存的 LLC 块])
  })
]

*独立的包含式目录缓存。* 现在给出不依赖 LLC 包含的包含式目录缓存设计。该设计中，目录缓存是逻辑上与目录控制器关联的独立结构，而不是嵌入 LLC 本身。要使目录缓存具有包含性，它必须包含所有 L1 缓存中块并集的目录项，因为位于 LLC 但不在任何 L1 缓存中的块必处于状态 I。因此，在该设计中，目录缓存由所有 L1 缓存标签的重复副本组成。与前一设计相比，该设计因不要求 LLC 包含而更灵活，但重复标签带来额外存储成本。

该包含式目录缓存有一些显著实现成本。最值得注意的是，它需要高相联度目录缓存（若把目录缓存嵌入包含式 LLC，则 LLC 也必须高相联度）。考虑含 C 个核的芯片，每个核有 K 路组相联 L1 缓存。目录缓存必须为 C·K 路相联才能容纳所有 L1 缓存标签，而相联度不幸随核数线性增长。图 8.10 以 K=2 展示该问题。

#fig([8.10], [包含式目录缓存结构（假定 2 路 L1 缓存）。每项是对应列顶部核的该组该路标签。])[
  #canvas({
    import draw: *
    for (i, x) in (0.3, 2.9, 9.5).enumerate() {
      content((x + 1.1, 5.55), anchor: "center", text(size: 7pt, if i == 2 [核 C−1] else [核 #i]))
      for row in (0, 1, 2) {
        let y = 4.8 - row * 1.05
        for w in (0, 1) {
          rect((x + w * 1.05, y), (x + w * 1.05 + 1.0, y + 0.55), fill: white, stroke: 0.4pt + luma(120))
          content((x + w * 1.05 + 0.5, y + 0.28), anchor: "center", text(size: 5.6pt)[W#w])
        }
        content((x - 0.15, y + 0.28), anchor: "east", text(size: 5.8pt)[组 #row])
      }
    }
    content((6.3, 4.55), anchor: "center", text(size: 9pt)[…])
    content((6.3, 2.75), anchor: "center", text(size: 9pt)[…])
  })
]

该包含式目录缓存设计还引入一些复杂性以保持目录缓存最新。当块从 L1 缓存逐出时，缓存控制器必须通过发出显式 PutS 请求通知目录缓存哪个块被替换（例如不能使用带静默逐出的协议，如第 8.7.4 节所讨论）。一个常见优化是把显式 PutS 捎带在 GetS 或 GetX 请求上。由于索引位必须相同，可以通过指定替换了哪一路来编码 PutS。这有时称为“替换提示”，尽管一般而言它是必需的（并非真正的“提示”）。

*限制包含式目录缓存的相联度。* 为克服前一实现中高相联度目录缓存的成本，我们给出一项限制其相联度的技术。我们不是为最坏情形（C·K 相联度）设计目录缓存，而是通过不允许最坏情形发生来限制相联度。即设计目录缓存为 A 路组相联（$A < C dot K$），且不允许映射到给定目录缓存组的在片上缓存项超过 A 个。当缓存控制器发出一致性请求向缓存添加块，而目录缓存中对应组已充满有效项时，目录控制器先从所有缓存中逐出该组的一个块。目录控制器通过向所有以有效状态持有该块的缓存发出“Recall”请求执行该逐出，各缓存以确认响应。一旦通过 Recall 释放目录缓存中的一项，目录控制器就可处理触发 Recall 的原始一致性请求。

使用 Recall 消除了目录缓存高相联度的需要，但若设计不谨慎，可能导致较差性能。如果目录缓存太小，Recall 会频繁发生，性能受损。Conway 等人 [6] 提出经验法则：目录缓存至少应覆盖它所包含的合计缓存大小，但也可以更大以降低 Recall 率。此外，为避免不必要的 Recall，该方案最适合对状态 S 块进行非静默逐出。若静默逐出，会向已不再持有被召回块的缓存发送不必要 Recall。

=== 空目录缓存（无后备存储）

成本最低的目录缓存是完全没有目录缓存。回想目录状态有助于修剪应转发一致性请求的一致性控制器集合。但与粗粒度目录（第 8.5.1 节）一样，若修剪不完整，协议仍能正确工作，只是会发送不必要消息，协议效率不如最优。推到极致，Dir0B 协议（第 8.5.2 节）完全不做修剪，因此实际上根本不需要目录（或目录缓存）。每当一致性请求到达目录控制器，目录控制器直接把它转发给所有缓存（即广播转发请求）。这种目录缓存设计称为*空目录缓存*，看似简单，但在中小规模系统中很流行，因为它不产生存储成本。

如果没有目录状态，人们可能质疑目录控制器存在的意义，但它有两个重要作用。第一，与本章所有其他系统一样，目录控制器负责 LLC；更准确地说，它是 LLC/目录控制器。第二，目录控制器在协议中充当排序点：如果多个核并发请求同一个块，请求在目录控制器处排序，由目录控制器解决哪个请求先发生。

== 性能与可扩展性优化

本节讨论若干提升目录协议性能与可扩展性的优化。

=== 分布式目录

到目前为止，我们假定单个目录附属于单一整体式 LLC。该设计显然可能在这个共享的中心资源上形成性能瓶颈。中心瓶颈问题的一般典型解决方案是分布资源。给定块的目录仍固定在某一处，但不同块可以有不同的目录。

在较旧的多芯片多处理器中，有 N 个节点——每个节点由多个芯片组成，包括处理器核与内存——每个节点通常关联 1/N 的内存以及相应 1/N 的目录状态。

图 8.11 展示这种系统模型。内存地址到节点的分配通常是静态的，且往往可用简单算术计算。例如，在有 N 个目录的系统中，块 B 的目录项可能在目录 B mod N。每个块有一个*归属*（home），即保存其内存与目录状态的目录。于是系统中有多个独立目录管理不同块集合的一致性。多个目录比所有一致性流量都通过单个中心资源提供更大的一致性事务带宽。重要的是，分布目录不影响一致性协议。

在今天具有大型 LLC 与目录缓存的多核处理器世界中，分布目录的方法在逻辑上与传统多芯片多处理器相同。我们可以分布（分体）LLC 与目录缓存。每个块有一个归属 LLC 体及其关联的目录缓存体。

#fig([8.11], [带分布式目录的多处理器系统模型。])[
  #canvas({
    import draw: *
    // 每个节点：核、缓存控制器、缓存、内存、目录与目录控制器
    for x0 in (0.3, 8.1) {
      content((x0 + 3.1, 6.05), anchor: "center", text(size: 7.2pt)[节点])
      rect((x0, 0.5), (x0 + 6.2, 5.7), radius: 0.22, fill: luma(242), stroke: 0.6pt + luma(110))
      // 核与缓存控制器（双向）
      circle((x0 + 1.15, 5.0), radius: 0.45, fill: white, stroke: 0.6pt + luma(60))
      content((x0 + 1.15, 5.0), anchor: "center", text(size: 6.8pt)[核])
      line((x0 + 1.0, 4.54), (x0 + 1.0, 3.98), mark: (end: "stealth"), stroke: 0.55pt)
      line((x0 + 1.3, 3.98), (x0 + 1.3, 4.54), mark: (end: "stealth"), stroke: 0.55pt)
      // 缓存控制器与缓存（双向）
      rect((x0 + 0.55, 2.95), (x0 + 2.1, 3.95), fill: white, stroke: 0.6pt + luma(60))
      content((x0 + 1.325, 3.45), anchor: "center", text(size: 6.2pt, align(center)[缓存\ 控制器]))
      rect((x0 + 2.65, 2.95), (x0 + 4.25, 3.95), fill: white, stroke: 0.6pt + luma(60))
      content((x0 + 3.45, 3.45), anchor: "center", text(size: 6.6pt)[缓存])
      line((x0 + 2.16, 3.62), (x0 + 2.59, 3.62), mark: (end: "stealth"), stroke: 0.55pt)
      line((x0 + 2.59, 3.28), (x0 + 2.16, 3.28), mark: (end: "stealth"), stroke: 0.55pt)
      // 内存、目录与目录控制器
      rect((x0 + 4.35, 4.45), (x0 + 5.5, 5.6), fill: white, stroke: 0.6pt + luma(60))
      content((x0 + 4.925, 5.025), anchor: "center", text(size: 6.6pt)[内存])
      rect((x0 + 5.65, 4.45), (x0 + 6.0, 5.6), fill: white, stroke: 0.6pt + luma(60))
      content((x0 + 5.825, 5.025), anchor: "center", text(size: 6.4pt, _rot[目录]))
      line((x0 + 4.8, 4.4), (x0 + 4.8, 4.0), mark: (end: "stealth"), stroke: 0.55pt)
      line((x0 + 5.1, 4.0), (x0 + 5.1, 4.4), mark: (end: "stealth"), stroke: 0.55pt)
      rect((x0 + 4.35, 2.95), (x0 + 5.75, 3.95), fill: white, stroke: 0.6pt + luma(60))
      content((x0 + 5.05, 3.45), anchor: "center", text(size: 6.2pt, align(center)[目录\ 控制器]))
      // 缓存控制器与目录控制器分别连到互连网络（双向）
      line((x0 + 0.95, 2.9), (x0 + 0.95, 0.55), mark: (end: "stealth"), stroke: 0.55pt)
      line((x0 + 1.3, 0.55), (x0 + 1.3, 2.9), mark: (end: "stealth"), stroke: 0.55pt)
      line((x0 + 4.72, 2.9), (x0 + 4.72, 0.55), mark: (end: "stealth"), stroke: 0.55pt)
      line((x0 + 5.07, 0.55), (x0 + 5.07, 2.9), mark: (end: "stealth"), stroke: 0.55pt)
    }
    // 节点之间的省略（虚线）
    line((6.55, 3.45), (8.05, 3.45), stroke: (paint: luma(40), thickness: 0.8pt, dash: "dashed"))
    // 互连网络
    circle((7.4, 0.15), radius: (7.1, 0.42), fill: white, stroke: 0.6pt + luma(60))
    content((7.4, 0.15), anchor: "center", text(size: 7.2pt)[互连网络])
  })
]

=== 非停顿目录协议

前面协议的一个性能局限是一致性控制器在若干情形下停顿。特别是，缓存控制器在收到针对某些瞬态块（例如 IMA）的转发请求时停顿。表 8.8 与表 8.9 给出基线 MSI 协议的一个变体，在这些场景下不停顿。例如，当缓存控制器持有状态 IMA 的块并收到 Fwd-GetS 时，它处理请求并把块状态改为 IMAS。该状态表示：在缓存控制器的 GetM 事务完成（即最后一个 Inv-Ack 到达）后，缓存控制器将把块状态改为 S。此时，缓存控制器还必须把块发送给 GetS 的请求者以及现在是所有者的目录。通过不在 Fwd-GetS 上停顿，缓存控制器可以继续处理其到来队列中排在该 Fwd-GetS 后面的其他转发请求，从而提升性能。

非停顿协议的一个复杂之处是，处于状态 IMAS 时可能到达 Fwd-GetM。缓存控制器不停顿，而是处理该请求并把块状态改为 IMASI（处于 I，正前往 M，等待 Inv-Ack，然后前往 S，再前往 I）。处于 SMA 的块也会出现类似的一组瞬态。去除停顿一般会导致更多瞬态，因为一致性控制器必须（用新瞬态）跟踪它正在处理而不停顿的额外消息。

我们没有去除目录控制器的停顿。与第 7 章监听协议的内存控制器一样，要在所有可能场景下避免停顿，需要增加不切实际的大量瞬态。

#tab([8.8], [非停顿 MSI 目录协议——缓存控制器。])[ #text(size: 6pt)[#tbl-8x8()] ]
#tab([8.9], [非停顿 MSI 目录协议——目录控制器。])[ #text(size: 6.6pt)[#tbl-8x9()] ]

=== 无点对点顺序的互连网络

在第 8.2 节讨论基线 MSI 目录协议的系统模型时，我们提到假定互连网络对转发请求网络提供点对点顺序。当时我们说点对点顺序简化了体系结构设计师设计协议的工作，因为顺序消除了某些竞争的可能性。

现在给出一个若互连网络没有点对点顺序就可能发生的竞争示例。我们假定第 8.4 节的 MOSI 协议。核 C1 的缓存以状态 M 拥有块。核 C2 向目录发送 GetS 请求，核 C3 向目录发送 GetM 请求。目录先收到 C2 的 GetS，然后收到 C3 的 GetM；对两个请求，目录都把它们转发给 C1。

- *有点对点顺序（图 8.12）：* C1 收到 Fwd-GetS，用 Data 响应并把块状态改为 O；然后 C1 收到 Fwd-GetM，用 Data 响应并把块状态改为 I。这是预期结果。
- *无点对点顺序（图 8.13）：* 来自 C3 的 Fwd-GetM 可能先到达 C1。C1 向 C3 响应 Data 并把块状态改为 I。随后来自 C2 的 Fwd-GetS 到达 C1。C1 处于 I，无法响应。C2 的 GetS 请求将永远无法满足，系统最终死锁。

我们目前呈现的目录协议与不为转发请求网络提供点对点顺序的互连网络不兼容。为使协议兼容，必须修改协议以正确处理上述竞争。消除此类竞争的一种典型方法是增加额外握手消息。在上例中，目录可以等待缓存控制器确认收到发送给它的每个转发请求，然后再向它转发另一个请求。

鉴于点对点顺序降低复杂性，这似乎是显而易见的设计决定。然而，强制点对点顺序禁止我们在互连网络中实现某些可能有用的优化，特别是禁止无限制使用自适应路由（adaptive routing）。

自适应路由使消息在网络中穿行时动态选择路径，通常是为了避开拥塞的链路或交换机。自适应路由对分散流量和缓解拥塞很有用，但它使端点之间的消息走不同路径，从而可能按不同于发送顺序的顺序到达。考虑图 8.14 的例子：交换机 A 向交换机 D 先发送 M1 后发送 M2。使用自适应路由时它们走不同路径。如果交换机 B 恰好比交换机 C 更拥塞，那么 M2 可能在 M1 之前到达 D，尽管它在 M1 之后发送。

#fig([8.12], [有点对点顺序的例子。])[
  #canvas({
    import draw: *
    // 左侧：时间与 C1 的状态
    content((0.75, 4.45), anchor: "center", text(size: 6.4pt)[时间])
    content((2.0, 4.45), anchor: "center", text(size: 6.4pt)[C1 的状态])
    let step(x, y, n) = {
      rect((x - 0.17, y - 0.17), (x + 0.17, y + 0.17), fill: luma(20))
      content((x, y), anchor: "center", text(size: 5.4pt, fill: white, n))
    }
    step(0.75, 3.75, "1")
    content((2.0, 3.75), anchor: "center", text(size: 6.6pt)[M])
    step(0.75, 2.95, "4")
    content((2.0, 2.95), anchor: "center", text(size: 6.6pt)[O])
    step(0.75, 2.15, "6")
    content((2.0, 2.15), anchor: "center", text(size: 6.6pt)[I])
    // 控制器节点
    circle((7.6, 3.6), radius: 0.42, fill: white, stroke: 0.6pt + luma(40))
    content((7.6, 3.6), anchor: "center", text(size: 7pt)[Dir])
    circle((3.3, 2.45), radius: 0.42, fill: white, stroke: 0.6pt + luma(40))
    content((3.3, 2.45), anchor: "center", text(size: 7pt)[C1])
    circle((7.6, 1.1), radius: 0.42, fill: white, stroke: 0.6pt + luma(40))
    content((7.6, 1.1), anchor: "center", text(size: 7pt)[C2])
    circle((11.9, 2.45), radius: 0.42, fill: white, stroke: 0.6pt + luma(40))
    content((11.9, 2.45), anchor: "center", text(size: 7pt)[C3])
    // C2 的 GetS 与 C3 的 GetM 到达 Dir
    _arrow((7.6, 1.54), (7.6, 3.16), stroke: 0.55pt)
    step(7.6, 2.15, "1")
    content((8.4, 2.2), anchor: "center", text(size: 6.4pt)[GetS])
    _arrow((11.52, 2.68), (8.0, 3.52), stroke: 0.55pt)
    step(10.1, 3.22, "2")
    content((10.7, 3.5), anchor: "center", text(size: 6.4pt)[GetM])
    // Dir 向 C1 转发两个请求：Fwd-GetS 先到、Fwd-GetM 后到
    _arrow((7.22, 3.62), (3.7, 2.62), bend: 0.55, stroke: 0.55pt)
    content((5.7, 4.0), anchor: "center", text(size: 6.2pt)[Fwd-GetS (C2)])
    step(4.15, 3.38, "3")
    _arrow((7.22, 3.4), (3.7, 2.38), bend: 0.22, stroke: 0.55pt)
    content((5.9, 2.42), anchor: "center", text(size: 6.2pt)[Fwd-GetM (C3)])
    step(4.15, 2.86, "5")
    // C1 先以 O 响应 C2，再以 I 响应 C3
    _arrow((3.55, 2.15), (7.2, 1.06), bend: -0.5, stroke: 0.55pt)
    step(4.1, 1.88, "4")
    content((5.3, 0.8), anchor: "center", text(size: 6.4pt)[Data])
    _arrow((3.35, 2.0), (11.87, 2.05), bend: -1.65, stroke: 0.55pt)
    step(4.0, 1.72, "6")
    content((5.3, 0.35), anchor: "center", text(size: 6.4pt)[Data])
  })
]

#fig([8.13], [无点对点顺序的例子。注意 C2 的 Fwd-GetS 到达 C1 时 C1 已处于状态 I，因此 C1 不响应。])[
  #canvas({
    import draw: *
    // 左侧：时间与 C1 的状态
    content((0.75, 4.45), anchor: "center", text(size: 6.4pt)[时间])
    content((2.0, 4.45), anchor: "center", text(size: 6.4pt)[C1 的状态])
    let step(x, y, n) = {
      rect((x - 0.17, y - 0.17), (x + 0.17, y + 0.17), fill: luma(20))
      content((x, y), anchor: "center", text(size: 5.4pt, fill: white, n))
    }
    step(0.75, 3.75, "1")
    content((2.0, 3.75), anchor: "center", text(size: 6.6pt)[M])
    step(0.75, 2.95, "4")
    content((2.0, 2.95), anchor: "center", text(size: 6.6pt)[I])
    // 控制器节点
    circle((7.6, 3.6), radius: 0.42, fill: white, stroke: 0.6pt + luma(40))
    content((7.6, 3.6), anchor: "center", text(size: 7pt)[Dir])
    circle((3.3, 2.45), radius: 0.42, fill: white, stroke: 0.6pt + luma(40))
    content((3.3, 2.45), anchor: "center", text(size: 7pt)[C1])
    circle((7.6, 1.1), radius: 0.42, fill: white, stroke: 0.6pt + luma(40))
    content((7.6, 1.1), anchor: "center", text(size: 7pt)[C2])
    circle((11.9, 2.45), radius: 0.42, fill: white, stroke: 0.6pt + luma(40))
    content((11.9, 2.45), anchor: "center", text(size: 7pt)[C3])
    // C2 的 GetS 与 C3 的 GetM 到达 Dir
    _arrow((7.6, 1.54), (7.6, 3.16), stroke: 0.55pt)
    step(7.6, 2.15, "1")
    content((8.4, 2.2), anchor: "center", text(size: 6.4pt)[GetS])
    _arrow((11.52, 2.68), (8.0, 3.52), stroke: 0.55pt)
    step(10.1, 3.22, "2")
    content((10.7, 3.5), anchor: "center", text(size: 6.4pt)[GetM])
    // 无点对点顺序：Fwd-GetM 先到 C1，Fwd-GetS 后到
    _arrow((7.22, 3.62), (3.7, 2.62), bend: 0.55, stroke: 0.55pt)
    content((5.7, 4.0), anchor: "center", text(size: 6.2pt)[Fwd-GetM (C3)])
    step(4.15, 3.38, "3")
    _arrow((7.22, 3.4), (3.7, 2.38), bend: 0.22, stroke: 0.55pt)
    content((5.9, 2.42), anchor: "center", text(size: 6.2pt)[Fwd-GetS (C2)])
    step(4.15, 2.86, "5")
    // C1 只响应 C3 的 Fwd-GetM；随后到达的 Fwd-GetS 得不到响应
    _arrow((3.35, 2.0), (11.87, 2.05), bend: -1.65, stroke: 0.55pt)
    step(4.0, 1.72, "4")
    content((5.3, 0.42), anchor: "center", text(size: 6.4pt)[Data])
  })
]

#fig([8.14], [自适应路由示例。])[
  #canvas({
    import draw: *
    let a = (1.2, 3.0)
    let b = (4.2, 4.2)
    let c = (4.2, 1.8)
    let d = (7.2, 3.0)
    for (p, lab) in ((a, [A]), (b, [B]), (c, [C]), (d, [D])) {
      circle(p, radius: 0.38, fill: white, stroke: 0.5pt + luma(90))
      content(p, anchor: "center", text(size: 7pt, lab))
    }
    line((1.6, 3.2), (3.85, 4.1), mark: (end: "stealth"), stroke: 0.5pt)
    line((4.55, 4.05), (6.85, 3.2), mark: (end: "stealth"), stroke: 0.5pt)
    content((3.05, 4.75), anchor: "center", text(size: 6.6pt)[消息 M1])
    line((1.6, 2.8), (3.85, 1.95), mark: (end: "stealth"), stroke: 0.5pt)
    line((4.55, 2.0), (6.85, 2.8), mark: (end: "stealth"), stroke: 0.5pt)
    content((3.05, 1.3), anchor: "center", text(size: 6.6pt)[消息 M2])
  })
]

=== 状态 S 块的静默与非静默逐出

我们的基线目录协议设计成缓存不能静默逐出处于状态 S 的块（即不向目录发 PutS 通知）。要逐出 S 块，缓存必须向目录发送 PutS 并等待 Put-Ack。另一种选择是允许静默逐出 S 块。（如果认为 E 状态不是所有权状态，也可以对 E 块作类似讨论，此时 E 块的静默逐出是可能的。）

*静默 PutS 的优点。* 显式 PutS 的缺点是消耗互连网络带宽——尽管只是小的无数据 PutS 与 Put-Ack 消息——即使最终没有帮助。例如，如果核 C1 向目录发送 PutS，随后又想对该块执行加载，C1 向目录发送 GetS 并重新以 S 获得块。如果 C1 在其他核的中途 GetM 请求之前发送第二个 GetS，则 PutS 事务毫无作用，只消耗了带宽。

*显式 PutS 的优点。* 发送 PutS 的主要动机是它使目录能从共享者列表中移除不再共享该块的缓存。更精确的共享者列表有三个好处。第一，后续 GetM 到达时，目录无需向该缓存发送 Invalidation，通过消除 Invalidation 并避免等待后续 Inv-Ack 加速 GetM 事务。第二，在 MESI 协议中，如果目录精确计数共享者，它可以识别最后一个共享者已逐出块的情形；当目录知道没有共享者时，可以用 Exclusive 数据响应 GetS。第三，回想第 8.6.2 节，使用 Recall 的目录缓存可以从显式 PutS 消息中受益，避免不必要 Recall 请求。

发送 PutS 的次要动机（也是我们基线协议确实发送 PutS 的原因）是它通过消除某些竞争简化协议。值得注意的是，没有 PutS 时，一个静默逐出 S 块然后发送 GetS 重新以 S 获得该被逐出块的缓存，可能在收到其 GetS 数据之前收到来自目录的 Invalidation。此时缓存不知道 Invalidation 是针对它第一次持有 S 的时期还是第二次时期（即 Invalidation 排在 GetS 之前还是之后）。该竞争最简单的解决方案是悲观地假定最坏情形（Invalidation 针对第二个时期），并在数据到达时立即使块失效。存在更高效的方案，但会使协议复杂化。

== 案例研究

本节讨论几种商业目录一致性协议。我们先从传统多芯片系统 SGI Origin 2000 开始，然后讨论较新发展的目录协议，包括 AMD 的 Coherent HyperTransport 及随后的 HyperTransport Assist，最后介绍 Intel 的 QuickPath Interconnect（QPI）。

=== SGI Origin 2000

Silicon Graphics Origin 2000 [10] 是 20 世纪 90 年代中期设计的商业多芯片多处理器，可扩展到 1024 个核。对可扩展性的强调要求可扩展的一致性协议，使其成为最早使用目录协议的商业共享内存系统之一。Origin 的目录协议从 Stanford DASH 多处理器 [11] 的设计演变而来，因为 DASH 与 Origin 的体系结构团队有重叠。

如图 8.15 所示，Origin 最多由 512 个节点组成，每个节点包括两个通过总线连接到称为 Hub 的专用 ASIC 的 MIPS R10000 处理器。与类似设计不同，Origin 的处理器总线不利用监听一致性，只是把处理器彼此以及节点 Hub 连接起来。Hub 管理缓存一致性协议并把节点连接到互连网络。Hub 还连接节点所属的分布式内存与目录部分。网络不支持任何顺序，甚至节点之间的点对点顺序也没有。因此，如果处理器 A 向处理器 B 发送两条消息，它们可能按不同于发送顺序的顺序到达。

#fig([8.15], [SGI Origin。])[
  #canvas({
    import draw: *
    // 左半部分：多个节点连接到互连网络
    let node(x, y, name) = {
      rect((x - 0.85, y - 0.85), (x + 0.85, y + 0.85), fill: white, stroke: 0.6pt + luma(40))
      content((x, y), anchor: "center", text(size: 6.4pt, name))
    }
    node(1.3, 5.9, "节点 A")
    node(3.5, 5.9, "节点 B")
    node(5.7, 5.9, "节点 C")
    line((4.4, 5.9), (4.8, 5.9), stroke: (paint: luma(40), thickness: 0.8pt, dash: "dashed"))
    for x in (1.3, 3.5, 5.7) {
      line((x - 0.15, 5.0), (x - 0.15, 3.2), mark: (end: "stealth"), stroke: 0.55pt)
      line((x + 0.15, 3.2), (x + 0.15, 5.0), mark: (end: "stealth"), stroke: 0.55pt)
    }
    circle((3.5, 2.55), radius: (3.2, 0.5), fill: white, stroke: 0.6pt + luma(50))
    content((3.5, 2.55), anchor: "center", text(size: 7.2pt)[互连网络])
    // 右半部分：节点 C 的放大图（虚线引出）
    line((6.6, 6.75), (7.7, 7.35), stroke: (paint: luma(40), thickness: 0.7pt, dash: "dashed"))
    line((6.6, 5.05), (7.7, 3.4), stroke: (paint: luma(40), thickness: 0.7pt, dash: "dashed"))
    rect((7.7, 1.75), (15.0, 7.7), fill: white, stroke: 0.6pt + luma(40))
    // 两个 MIPS R10000 处理器
    for x in (9.3, 11.9) {
      circle((x, 6.65), radius: 0.6, fill: white, stroke: 0.6pt + luma(40))
      content((x, 6.65), anchor: "center", text(size: 5.5pt, align(center)[MIPS\ R10000]))
      line((x - 0.15, 6.02), (x - 0.15, 5.05), mark: (end: "stealth"), stroke: 0.55pt)
      line((x + 0.15, 5.05), (x + 0.15, 6.02), mark: (end: "stealth"), stroke: 0.55pt)
    }
    // 处理器总线（非一致性）
    line((8.0, 4.95), (13.0, 4.95), stroke: 1.4pt + luma(20))
    // 总线 ↔ Hub
    line((10.45, 4.85), (10.45, 3.62), mark: (end: "stealth"), stroke: 0.55pt)
    line((10.75, 3.62), (10.75, 4.85), mark: (end: "stealth"), stroke: 0.55pt)
    content((11.0, 4.25), anchor: "west", text(size: 6.2pt)[总线（非一致性）])
    // Hub
    circle((10.6, 3.12), radius: (1.15, 0.5), fill: luma(238), stroke: 0.6pt + luma(40))
    content((10.6, 3.12), anchor: "center", text(size: 7pt)[Hub])
    // Hub ↔ 内存与目录
    line((11.82, 3.27), (12.55, 3.27), mark: (end: "stealth"), stroke: 0.55pt)
    line((12.55, 2.97), (11.82, 2.97), mark: (end: "stealth"), stroke: 0.55pt)
    rect((12.65, 2.67), (14.8, 3.57), fill: white, stroke: 0.6pt + luma(40))
    content((13.725, 3.12), anchor: "center", text(size: 6.4pt, align(center)[内存与\ 目录]))
    // Hub → 网络
    line((10.45, 2.6), (10.45, 1.95), mark: (end: "stealth"), stroke: 0.55pt)
    line((10.75, 1.95), (10.75, 2.6), mark: (end: "stealth"), stroke: 0.55pt)
    content((11.0, 2.2), anchor: "west", text(size: 6.2pt, style: "italic")[到网络])
  })
]

Origin 的目录协议有几个值得讨论的显著特征。第一，由于其可扩展性，每个目录项的位数少于表示所有可能共享缓存的必要位数。目录为每个目录项动态选择使用粗位向量表示或有限指针表示（第 8.5 节）。

协议第二个有趣特征是，由于网络不提供顺序，可能出现若干新的一致性消息竞争条件。特别是第 8.7.3 节的例子可能发生。为保持正确性，协议必须考虑网络不强制顺序引入的所有这些可能竞争条件。

第三个有趣特征是协议使用非所有权 E 状态。因为 E 状态不是所有权状态，缓存可以静默逐出处于状态 E（或 S）的块。

Origin 的第四个有趣特征是它提供特殊 Upgrade 一致性请求，从 S 过渡到 M 而无需不必要地请求数据；这虽不罕见，但引入新竞争。在处理器 P1 发出 Upgrade 到 Upgrade 在目录处串行化之间有一个脆弱窗口；如果另一个处理器的 GetM 或 Upgrade 先被串行化，则 P1 的 Upgrade 到达目录时 P1 的状态为 I，P1 实际上需要数据。此时目录向 P1 发送否定确认（NACK），P1 必须向目录发送 GetM。

Origin 的 E 状态的另一个有趣特征是如何满足处理器处于 E 时的请求。考虑处理器 P1 以状态 E 获得块。如果 P2 现在向目录发送 GetS，目录必须考虑 P1：(a) 可能已静默逐出块；(b) 可能拥有未修改的块值（即与内存中相同的值）；或 (c) 可能拥有已修改的块值。为处理所有这些可能，目录向 P2 响应数据，同时也把请求转发给 P1。P1 向 P2 发送新数据（若处于 M）或仅发送确认。P2 必须等待两个响应都到达，以知道使用哪条消息的数据。

Origin 另一个特点是它只使用两个网络（请求与响应），而不是避免死锁所需的三个网络。目录协议有三类消息（请求、转发请求、响应），名义上需要三个网络。Origin 协议改为检测何时可能死锁，并在响应网络上向请求者发送“退避”（backoff）消息。退避消息包含该请求需要发送到的节点列表，请求者随后可在请求网络上向它们发送。

=== Coherent HyperTransport

目录协议最初是为满足高度可扩展系统需求而发展的，SGI Origin 是这类系统的经典例子。然而近来，目录协议即使对中小规模系统也有吸引力，因为它们便于在互连网络中使用点对点链路。目录协议的这一优势促成了 AMD 的 Coherent HyperTransport（HT）[5] 设计。Coherent HT 使 AMD 处理器能够以无胶合逻辑方式连接成小规模多处理器。也许讽刺的是，Coherent HT 实际上使用广播，这证明目录协议在此情形下的吸引力在于使用点对点链路，而不是可扩展性。

AMD 观察到，含最多八个处理器芯片的系统可以只用每个芯片三条点对点链路、最大芯片间距离三条链路来构建。八个处理器芯片每个 6 核，意味着一个相当可观的 48 核系统。为保持协议简单，Coherent HT 使用 Dir0B 目录协议（第 8.5.2 节）的变体，不保存任何稳定目录状态。任何发往目录的一致性请求都被转发给所有缓存控制器（即广播）。Coherent HT 也可以看作空目录缓存的例子：请求总是在（空）目录缓存中缺失，因此总是广播。由于广播，协议无法扩展到大规模系统，但这不是目标。

在 Coherent HT 系统中，每个处理器芯片包含若干核、一个或多个集成内存控制器、一个或多个集成 HyperTransport 控制器，以及一到三条到其他处理器芯片的 Coherent HT 链路。“节点”由处理器芯片及其归属内存组成。

有许多可行的互连网络拓扑，例如图 8.16 所示的四节点系统。重要的是，该协议不要求一致性请求的全序，这为互连网络提供了更大灵活性。

#fig([8.16], [四节点 Coherent HyperTransport 系统（改编自 [5]）。])[
  #canvas({
    import draw: *
    // 四个多核处理器节点（2×2 网格）；每个节点的归属 DRAM 位于其外侧
    let proc(x, y) = {
      rect((x, y), (x + 3.4, y + 2.2), fill: luma(242), stroke: 0.6pt + luma(60))
      content((x + 1.7, y + 1.1), anchor: "center", text(size: 6.6pt, align(center)[多核\ 处理器]))
    }
    proc(0.7, 4.9)
    proc(5.3, 4.9)
    proc(0.7, 2.0)
    proc(5.3, 2.0)
    // 归属 DRAM
    for x in (0.7, 5.3) {
      for y in (7.75, 0.65) {
        rect((x + 0.8, y), (x + 2.6, y + 0.7), fill: white, stroke: 0.6pt + luma(60))
        content((x + 1.7, y + 0.35), anchor: "center", text(size: 6.4pt)[DRAM])
      }
    }
    for x in (2.4, 7.0) {
      line((x, 4.85), (x, 4.25), stroke: 0.55pt)
      line((x, 7.1), (x, 7.7), stroke: 0.55pt)
      line((x, 1.95), (x, 1.4), stroke: 0.55pt)
    }
    // 粗线：Coherent HT 链路（构成环）
    line((4.15, 6.0), (5.25, 6.0), stroke: 2.2pt + luma(20))
    line((4.15, 3.1), (5.25, 3.1), stroke: 2.2pt + luma(20))
    line((2.4, 4.85), (2.4, 4.25), stroke: 2.2pt + luma(20))
    line((7.0, 4.85), (7.0, 4.25), stroke: 2.2pt + luma(20))
    // 链路标签与指示箭头
    content((0.15, 4.55), anchor: "west", text(size: 5.8pt, style: "italic")[Coherent HT 链路])
    _arrow((2.02, 4.55), (2.34, 4.55), stroke: 0.55pt)
    // 放大图（虚线引出）：一个节点内部
    line((8.75, 7.05), (9.65, 7.6), stroke: (paint: luma(40), thickness: 0.7pt, dash: "dashed"))
    line((8.75, 5.0), (9.65, 3.65), stroke: (paint: luma(40), thickness: 0.7pt, dash: "dashed"))
    rect((9.65, 2.6), (15.1, 8.1), fill: white, stroke: 0.6pt + luma(40))
    // 两个核
    circle((10.75, 7.45), radius: 0.4, fill: white, stroke: 0.6pt + luma(40))
    content((10.75, 7.45), anchor: "center", text(size: 6.4pt)[核])
    circle((12.45, 7.45), radius: 0.4, fill: white, stroke: 0.6pt + luma(40))
    content((12.45, 7.45), anchor: "center", text(size: 6.4pt)[核])
    line((11.2, 7.45), (12.0, 7.45), stroke: (paint: luma(40), thickness: 0.7pt, dash: "dashed"))
    // 交叉开关
    rect((10.3, 5.35), (12.8, 6.15), fill: white, stroke: 0.6pt + luma(40))
    content((11.55, 5.75), anchor: "center", text(size: 6.6pt)[交叉开关])
    for x in (10.75, 12.45) {
      line((x - 0.15, 7.0), (x - 0.15, 6.22), mark: (end: "stealth"), stroke: 0.55pt)
      line((x + 0.15, 6.22), (x + 0.15, 7.0), mark: (end: "stealth"), stroke: 0.55pt)
    }
    // 内存控制器
    rect((13.2, 5.35), (13.8, 7.95), fill: white, stroke: 0.6pt + luma(40))
    content((13.5, 6.65), anchor: "center", text(size: 6.2pt, _rot[内存控制器]))
    line((12.86, 5.9), (13.14, 5.9), mark: (end: "stealth"), stroke: 0.55pt)
    line((13.14, 5.6), (12.86, 5.6), mark: (end: "stealth"), stroke: 0.55pt)
    // 两个 HT 控制器
    for x in (10.3, 11.75) {
      rect((x, 3.55), (x + 0.95, 4.55), fill: white, stroke: 0.6pt + luma(40))
      content((x + 0.475, 4.05), anchor: "center", text(size: 6.2pt, _rot[HT 控制器]))
    }
    for x in (10.78, 12.23) {
      line((x - 0.13, 5.3), (x - 0.13, 4.62), mark: (end: "stealth"), stroke: 0.55pt)
      line((x + 0.13, 4.62), (x + 0.13, 5.3), mark: (end: "stealth"), stroke: 0.55pt)
    }
  })
]

一致性事务如下工作。核向归属节点的目录控制器单播一致性请求，如典型目录协议。因为目录没有状态，无法确定哪些核需要观察该请求，目录控制器随后把转发请求广播给所有核，包括请求者。（该广播类似于监听协议中的广播，但不具有全序，也不由请求者发起。）每个核随后收到转发请求并向请求者发送响应（数据或确认）。一旦请求者收到所有响应，它向归属节点目录控制器发送消息完成事务。

观察该协议，可以把它看作集两家之长或两家之短。乐观地看，它有点对点链路，没有目录状态或复杂性，并且对最多八个处理器足够可扩展。悲观地看，它具有目录的长三跳延迟——如果算上请求者向归属发送完成事务的消息则是四跳，尽管该消息不在关键路径——同时又有监听的高广播流量。事实上，Coherent HT 比监听使用更多带宽，因为所有广播的转发请求都会产生响应。Coherent HT 的缺点促成了称为 HyperTransport Assist 的增强设计 [6]。

=== HyperTransport Assist

对于代号 Magny Cours 的 12 核 AMD Opteron 处理器系统，AMD 开发了 HyperTransport Assist [6]。HT Assist 通过消除广播每条转发一致性请求的需要来增强 Coherent HT。HT Assist 不使用 Coherent HT 类似 Dir0B 的协议，而是使用类似于第 8.6.2 节设计的目录缓存。每个多核处理器芯片有一个包含式目录缓存，对满足 (a) 它是归属且 (b) 在系统任何地方被缓存的每个块有目录项。没有 DRAM 目录，因此保留了 Coherent HT 的一个关键特征。目录缓存缺失表示块未在任何地方缓存。HT Assist 的目录缓存使用 Recall 请求处理目录缓存已满且需要添加新项的情形。尽管从目前描述看 HT Assist 很像第 8.6.2 节的设计，但它有几个我们更详细呈现的显著特征。

第一，目录项只提供足够信息来确定一致性请求必须转发给所有核、转发给单个核，还是由归属节点内存满足。即目录没有足够状态区分需要把请求转发给两个核与需要转发给所有核。该设计决定消除了维护每块精确共享者数量的存储成本；改用两个目录状态区分“一个共享者”与“多于一个共享者”。

第二，HT Assist 设计小心避免产生大量 Recall。AMD 遵循一条经验法则：目录项数量至少应是被缓存块数量的两倍。有趣的是，AMD 选择不发送显式 PutS 请求；他们的实验显然使他们相信额外 PutS 流量换来的 Recall 减少收益有限，不值得。

第三，目录缓存共享 LLC。LLC 在启动时由 BIOS 静态划分，默认分配 1 MB 给目录缓存，其余 5 MB 给 LLC 本身。分配给目录缓存的每个 64 字节 LLC 块被解释为 16 个 4 字节目录项，组织为四个 4 路组相联组。

=== Intel QPI

Intel 从 2008 年 Intel Core 微体系结构开始开发 QuickPath Interconnect（QPI）[9, 12] 来连接处理器芯片，QPI 首次随 Intel Core i7-9xx 处理器出货。在此之前，Intel 用称为前端总线（FSB）的共享导线总线连接处理器芯片。FSB 从单条共享总线演变为多条总线，但 FSB 方法从根本上受总线电信号极限的瓶颈。为克服该限制，Intel 设计 QPI 以点对点（即非总线）链路连接处理器芯片。QPI 规定了从物理层到协议层的多层网络栈。本引论重点讨论这里的协议层。

QPI 支持五个稳定一致性状态：典型 MESI 状态加上 F（转发，Forward）状态。F 状态是干净、只读状态，与 S 状态的区别在于处于 F 的缓存可以用数据响应（即转发数据）一致性请求。任意时刻只有一个缓存能以状态 F 持有块。F 状态与 O 状态有些类似，但不同之处在于 F 块不脏，因此可以静默逐出；希望逐出 O 块的缓存必须把块复制回内存。F 状态的好处是允许从缓存提供只读数据，这往往比从内存提供更快（当块为只读时内存通常响应请求）。

QPI 提供两种协议模式，取决于系统规模：“home snoop”（归属监听）与“source snoop”（源监听）。

QPI 的 Home Snoop 模式实际上是可扩展的目录协议（不要被名字中的“snoop”一词迷惑\ #footnote[Intel 用“snoop”一词指核在收到来自另一个节点的一致性请求时所做的事。]）。与典型目录协议一样，核 C1 向归属节点 C2 的目录发出请求，目录只把该请求转发给需要看到它的节点，例如 C3（处于 M 的所有者）。C3 向 C1 响应数据，并向 C2 发送消息通知目录。当 C2 的目录收到 C3 的通知时，向 C1 发送“完成”消息，此时 C1 可以使用从 C3 收到的数据。目录充当协议中的串行化点并解决消息竞争。

QPI 的 Source Snoop 协议模式旨在具有更低延迟的一致性事务，代价是不能很好地扩展到许多节点的大型系统。核 C1 向所有节点（包括归属）广播请求。每个核向归属响应一个“监听响应”，表明块在该核处曾处于什么状态；如果块处于状态 M，该核除向归属发送监听响应外，还向请求者发送块。一旦归属收到某请求的所有监听响应，该请求就被排序。此时归属要么向请求者发送数据（若没有核以 M 拥有块），要么向请求者发送非数据消息；请求者收到任一消息都完成事务。

Source Snoop 使用广播请求类似于监听协议，但关键区别是广播请求不在全序广播网络上传输。因为网络不是全序的，协议必须有机制解决竞争（即两个广播竞争，使核 C1 先看到广播 A 后看到 B，而核 C2 先看到 B 后看到 A）。该机制由归属节点提供，尽管方式不同于典型目录协议中的竞争排序。通常，所请求块归属处的目录根据哪个请求先到达归属来排序两个竞争请求；QPI 的 Source Snoop 则根据哪个请求的监听响应全部先到达归属来排序请求。

考虑如下竞争情形：块 A 初始在 C1 与 C2 缓存中都处于状态 I。C1 与 C2 都决定对 A 广播 GetM 请求（即向另一核与归属发送 GetM）。当每个核收到另一核的 GetM 时，它向归属发送监听响应。假定 C2 的监听响应先于 C1 的监听响应到达归属。此时 C1 的请求先被排序，归属向 C1 发送数据并通知 C1 存在竞争。C1 随后向归属发送确认，归属再向 C1 发送一条消息，既完成 C1 的事务又告诉 C1 把块发送给 C2。处理该竞争比典型目录协议（请求到达目录时排序）更复杂。

由于广播，Source Snoop 模式比 Home Snoop 使用更多带宽，但 Source Snoop 的常见情形（无竞争）事务延迟更小。Source Snoop 与 Coherent HyperTransport 有些类似，但有一个关键区别：在 Coherent HT 中，请求单播到归属，归属广播请求；在 Source Snoop 中，请求者广播请求。因此 Source Snoop 在解决竞争方面引入更多复杂性，因为没有单一位置可对请求排序；Coherent HT 用归属来完成该目的。

== 讨论与目录协议的将来

目录协议已主导市场。即使在小规模系统中，目录协议也比监听协议更常见，主要因为它们便于在互连网络中使用点对点链路。此外，对于要求可扩展缓存一致性的系统，目录协议是唯一选择。尽管有许多优化和实现技巧可以缓解监听的瓶颈，但从根本上没有一个能消除这些瓶颈。对于需要扩展到数百甚至数千节点的系统，目录协议是唯一可行的一致性选项。由于其可扩展性，我们预计目录协议在可预见的将来将继续主导。

不过，未来高度可扩展的系统可能不一致，或者至少不是整个系统一致。也许这类系统会被划分为一致的子系统，但子系统之间不维护一致性；或者这类系统会跟随 Cray 等超级计算机的做法：要么不提供一致性 [14]，要么提供一致性但限制哪些数据可被缓存 [1]。

#heading(level: 2, numbering: none)[参考文献]

#refs-list[
[1] D. Abts, S. Scott, and D. J. Lilja. So many states, so little time: Verifying memory coherence in the Cray X1. In *Proc. of the International Parallel and Distributed Processing Symposium*, 2003. DOI: 10.1109/ipdps.2003.1213087.

[2] A. Agarwal, R. Simoni, M. Horowitz, and J. Hennessy. An evaluation of directory schemes for cache coherence. In *Proc. of the 15th Annual International Symposium on Computer Architecture*, pp. 280–89, May 1988. DOI: 10.1109/isca.1988.5238.

[3] J. K. Archibald and J.-L. Baer. An economical solution to the cache coherence problem. In *Proc. of the 11th Annual International Symposium on Computer Architecture*, pp. 355–62, June 1984. DOI: 10.1145/800015.808205.

[4] J.-L. Baer and W.-H. Wang. On the inclusion properties for multi-level cache hierarchies. In *Proc. of the 15th Annual International Symposium on Computer Architecture*, pp. 73–80, May 1988. DOI: 10.1109/isca.1988.5212.

[5] P. Conway and B. Hughes. The AMD Opteron northbridge architecture. *IEEE Micro*, 27(2):10–21, March/April 2007. DOI: 10.1109/mm.2007.43.

[6] P. Conway, N. Kalyanasundharam, G. Donley, K. Lepak, and B. Hughes. Cache hierarchy and memory subsystem of the AMD Opteron processor. *IEEE Micro*, 30(2):16–29, March/April 2010. DOI: 10.1109/mm.2010.31.

[7] A. Gupta, W.-D. Weber, and T. Mowry. Reducing memory and traffic requirements for scalable directory-based cache coherence schemes. In *Proc. of the International Conference on Parallel Processing*, 1990. DOI: 10.1007/978-1-4615-3604-8_9.

[8] M. D. Hill, J. R. Larus, S. K. Reinhardt, and D. A. Wood. Cooperative shared memory: Software and hardware for scalable multiprocessors. *ACM Transactions on Computer Systems*, 11(4):300–18, November 1993. DOI: 10.1145/161541.161544.

[9] Intel Corporation. *An Introduction to the Intel QuickPath Interconnect.* Document Number 320412–001US, January 2009.

[10] J. Laudon and D. Lenoski. The SGI Origin: A ccNUMA highly scalable server. In *Proc. of the 24th Annual International Symposium on Computer Architecture*, pp. 241–51, June 1997. DOI: 10.1145/264107.264206.

[11] D. Lenoski, J. Laudon, K. Gharachorloo, W.-D. Weber, A. Gupta, J. Hennessy, M. Horowitz, and M. Lam. The Stanford DASH multiprocessor. *IEEE Computer*, 25(3):63–79, March 1992. DOI: 10.1109/2.121510.

[12] R. A. Maddox, G. Singh, and R. J. Safranek. *Weaving High Performance Multiprocessor Fabric: Architecture Insights into the Intel QuickPath Interconnect.* Intel Press, 2009.

[13] M. R. Marty and M. D. Hill. Virtual hierarchies to support server consolidation. In *Proc. of the 34th Annual International Symposium on Computer Architecture*, June 2007. DOI: 10.1145/1250662.1250670.

[14] S. L. Scott. Synchronization and communication in the Cray T3E multiprocessor. In *Proc. of the 7th International Conference on Architectural Support for Programming Languages and Operating Systems*, pp. 26–36, October 1996.
]
