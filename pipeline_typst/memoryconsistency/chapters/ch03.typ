#import "../style.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

// 程序顺序/内存顺序记号的统一下标写法（避免数学模式下标下沉并压住右括号）
#let _op(s) = text(size: 6pt, baseline: -0.3em, style: "italic", s)

= 内存一致性动机与顺序一致性

本章深入讨论内存一致性模型（又称内存模型），它们为程序员和实现者定义共享内存系统的行为。这些模型定义正确性，使程序员知道可以期待什么，实现者知道应当提供什么。我们首先说明为什么需要定义内存行为（第 3.1 节），阐明内存一致性模型应当做什么（第 3.2 节），并比较一致性与缓存一致性（第 3.3 节）。

随后，我们探讨（相对）直观的顺序一致性（sequential consistency，SC）模型。SC 之所以重要，是因为它是许多程序员对共享内存的期望，也为理解接下来两章介绍的更宽松（弱）内存一致性模型奠定基础。我们先给出 SC 的基本思想（第 3.4 节），并给出一个后续各章也会使用的形式化定义（第 3.5 节）。接着讨论 SC 的实现：从作为操作模型的朴素实现（第 3.6 节）开始，然后是借助缓存一致性的基本 SC 实现（第 3.7 节）、更优化的带缓存一致性 SC 实现（第 3.8 节），以及原子操作的实现（第 3.9 节）。最后以 MIPS R10000 案例研究（第 3.10 节）和进一步阅读指引（第 3.11 节）结束对 SC 的讨论。

== 共享内存行为的问题

为了理解为什么必须定义共享内存行为，考虑表 3.1 所描绘的两个核的执行示例\ #footnote[这里的“核”指软件视角下的核，它可能是真实物理核，也可能是多线程核的一个线程上下文。]。（本章所有示例都假定所有变量的初值为零。）大多数程序员都会期望核 C2 的寄存器 r2 应该得到值 NEW。然而，在当今某些计算机系统中，r2 可能为 0。

硬件可以通过重排核 C1 的存储 S1 和 S2，使 r2 取得值 0。从局部看（即只看 C1 的执行，而不考虑与其他线程的交互），这种重排序似乎是正确的，因为 S1 和 S2 访问不同地址。第 18 页的边栏描述了硬件可能重排内存访问（包括这些存储）的若干方式。非硬件专家的读者可以暂且相信这种重排序确实可能发生（例如使用非先进先出的写缓冲区）。

在 S1 与 S2 被重排后，执行顺序可能是 S2、L1、L2、S1，如表 3.2 所示。

#tab([3.1], [r2 是否总是应被置为 NEW？])[
  #table(
    columns: 3,
    align: (left, left, left),
    stroke: 0.5pt + luma(120),
    inset: 5pt,
    [*核 C1*], [*核 C2*], [*说明*],
    [#raw("S1: Store data = NEW;")], [], [#raw("/* 初始时 data = 0 且 flag ≠ SET */")],
    [#raw("S2: Store flag = SET;")], [#raw("L1: Load r1 = flag;")], [#raw("/* L1 与 B1 可重复多次 */")],
    [], [#raw("B1: if (r1 ≠ SET) goto L1;")], [],
    [], [#raw("L2: Load r2 = data;")], [],
  )
]

#tab([3.2], [表 3.1 程序的一种可能执行])[
  #table(
    columns: 5,
    align: (center, left, left, center, center),
    stroke: 0.5pt + luma(120),
    inset: 4.5pt,
    [*周期*], [*核 C1*], [*核 C2*], [*data 的一致性状态*], [*flag 的一致性状态*],
    [1], [#raw("S2: Store flag = SET")], [], [对 C2 只读], [对 C1 读写],
    [2], [], [#raw("L1: Load r1 = flag")], [对 C2 只读], [对 C2 只读],
    [3], [], [#raw("L2: Load r2 = data")], [对 C2 只读], [对 C2 只读],
    [4], [#raw("S1: Store data = NEW")], [], [对 C1 读写], [对 C2 只读],
  )
]

#keybox([边栏：核可能如何重排内存访问])[
  本边栏描述现代核可能重排对不同地址的内存访问的若干方式。不熟悉这些硬件概念的读者初读时可以跳过。现代核可能重排许多内存访问，但只需推理两个内存操作的重排序就足够了。大多数情况下，我们只需推理一个核对两个不同地址的内存操作进行重排，因为顺序执行（即冯·诺依曼）模型通常要求对同一地址的操作按原始程序顺序执行。我们按照被重排的内存操作是加载还是存储，把可能的重排序分成三种情形。

  *存储—存储重排序。* 如果核具有非 FIFO 写缓冲区，允许存储以不同于进入的顺序离开，那么两个存储就可能被重排。当第一个存储在缓存中缺失而第二个命中，或者第二个存储能与更早的存储（即第一个存储之前的存储）合并时，就可能发生这种情况。注意，即使核按程序顺序执行所有指令，这些重排序仍然可能发生。对不同内存地址的存储进行重排，对单线程执行没有影响。然而，在表 3.1 的多线程示例中，重排核 C1 的存储会使核 C2 在尚未看到对 data 的存储之前，先看到 flag 为 SET。注意，即使写缓冲区排入完全一致的存储层次结构，问题也不会解决：缓存一致性会让所有缓存不可见，但存储已经先被重排了。

  *加载—加载重排序。* 现代动态调度核可能按不同于程序顺序的顺序执行指令。在表 3.1 的示例中，核 C2 可能乱序执行加载 L1 和 L2。仅考虑单线程执行，这种重排序似乎是安全的，因为 L1 和 L2 访问不同地址。然而，重排核 C2 的加载与重排核 C1 的存储效果相同：如果内存引用按 L2、S1、S2、L1 的顺序执行，那么 r2 被赋值为 0。如果省略分支语句 B1，使 L1 与 L2 之间没有控制依赖，这种情形就更加可能发生。

  *加载—存储与存储—加载重排序。* 乱序核也可能重排同一线程中对不同地址的加载与存储。把较早的加载与较晚的存储重排（加载—存储重排序）会导致许多错误行为，例如在释放保护某个值的锁之后才加载该值（若该存储是解锁操作）。表 3.3 中的示例说明了把较早的存储与较晚的加载重排（存储—加载重排序）的影响。重排核 C1 的访问 S1、L1 以及核 C2 的访问 S2、L2，会得到反直觉的结果：r1 和 r2 都为 0。注意，即使核按程序顺序执行所有指令，常见 FIFO 写缓冲区中的局部绕过也可能导致存储—加载重排。

  读者可能会认为硬件不应允许部分或全部这些行为；但如果不更好地理解究竟允许哪些行为，就很难确定硬件能做什么、不能做什么的清单。
]

#tab([3.3], [r1 和 r2 能否同时被置为 0？])[
  #table(
    columns: 3,
    align: (left, left, left),
    stroke: 0.5pt + luma(120),
    inset: 5pt,
    [*核 C1*], [*核 C2*], [*说明*],
    [#raw("S1: x = NEW;")], [#raw("S2: y = NEW;")], [#raw("/* 初始时 x = 0 且 y = 0 */")],
    [#raw("L1: r1 = y;")], [#raw("L2: r2 = x;")], [],
  )
]

这一执行满足缓存一致性，因为 SWMR 性质未被违反，所以不一致并不是这个看似错误的结果的深层原因。

再考虑另一个由 Dekker 互斥算法启发的重要示例，如表 3.3 所示。执行后，r1 和 r2 允许取什么值？直觉上，人们可能期望有三种可能：

- $(r_1, r_2) = (0, "NEW")$，对应执行 S1、L1、S2、L2；
- $(r_1, r_2) = ("NEW", 0)$，对应 S2、L2、S1、L1；
- $(r_1, r_2) = ("NEW", "NEW")$，例如对应 S1、S2、L1、L2。

令人惊讶的是，大多数真实硬件（例如 Intel 和 AMD 的 x86 系统）也允许 $(r_1, r_2) = (0, 0)$，因为它们使用先进先出（FIFO）写缓冲区来提升性能。与表 3.1 的示例一样，所有这些执行都满足缓存一致性，甚至 $(r_1, r_2) = (0, 0)$ 也不例外。

有些读者可能会反对这个例子，因为它是不确定的（允许多个结果），而且可能是一种令人困惑的编程习语。然而，首先，当前所有多处理器默认都是不确定的；我们所知道的所有体系结构都允许并发线程执行之间存在多种可能的交错。确定性的幻象有时（但并非总是）由具有适当同步习语的软件创造。因此，定义共享内存行为时必须考虑非确定性。

此外，内存行为通常是针对所有程序的所有执行来定义的，甚至包括那些不正确或有意微妙的程序（例如用于非阻塞同步算法的程序）。不过在第 5 章中，我们会看到一些高级语言模型允许某些执行具有未定义行为，例如带数据竞争的程序的执行。

== 什么是内存一致性模型？

上一小节的例子表明，共享内存行为颇为微妙，因此精确地定义 (a) 程序员可以期待哪些行为以及 (b) 系统实现者可以使用哪些优化，颇有价值。内存一致性模型澄清了这些问题。

内存一致性模型（或更简单地说，内存模型）是对使用共享内存执行的多线程程序所允许行为的规约。对于使用特定输入数据执行的多线程程序，它规定动态加载可能返回哪些值。与单线程执行不同，它通常允许多个正确行为。

一般而言，内存一致性模型 MC 给出规则，把执行划分为遵守 MC 的执行（MC 执行）与不遵守 MC 的执行（非 MC 执行）。这种对执行的划分又进一步划分了实现：MC 实现是只允许 MC 执行的系统，而非 MC 实现有时允许非 MC 执行。

最后，我们此前对编程层次一直是含糊的。我们首先假定程序是硬件指令集体系结构中的可执行程序，并假定内存访问针对由物理地址标识的内存位置（即暂不考虑虚拟内存和地址翻译的影响）。在第 5 章中，我们将讨论高级语言（HLL）的问题。届时我们会看到，例如，编译器把变量分配到寄存器，会以类似于硬件重排内存引用的方式影响 HLL 内存模型。

== 一致性与缓存一致性之别

第 2 章用两个不变量定义了缓存一致性，这里非形式地重复一下。SWMR 不变量确保：对于给定地址的内存位置，在任意时刻，要么 (a) 一个核可以写（和读）该地址，要么 (b) 零个或多个核只能读它。数据值不变量确保对该内存位置的更新被正确传递，使该内存位置的缓存副本始终包含最新版本。

看起来缓存一致性似乎定义了共享内存行为。其实不然。从图 3.1 可以看出，一致性协议只是向处理器核流水线提供内存系统的抽象。单靠它无法决定共享内存行为；流水线同样重要。例如，如果流水线重排内存操作并以违背程序顺序的顺序把它们提交给一致性协议——即使一致性协议正确完成了自己的工作——共享内存的正确性也未必能保证。

总之：

- 缓存一致性不等于内存一致性。

- 内存一致性的实现可以把缓存一致性当作有用的“黑盒”。

#fig([3.1], [一致性模型由处理器核流水线与一致性协议共同实现。])[
  #canvas({
    import draw: *
    let dash = (paint: luma(80), thickness: 0.5pt, dash: "dashed")
    // 外层实线框：一致性模型；内部上下两个虚线框：流水线与缓存一致性
    // 纵向比例按原书图 3.1 的版式排布（私有缓存、LLC、主存依次靠下，底部留白）
    rect((0.35, 0.3), (13.55, 8.25), fill: white, stroke: 0.5pt + luma(100))
    rect((0.55, 4.52), (13.35, 8.05), fill: none, stroke: dash)
    rect((0.55, 0.88), (13.35, 4.45), fill: none, stroke: dash)
    content((0.18, 8.62), anchor: "west", text(size: 8pt)[一致性模型])
    content((0.68, 4.68), anchor: "west", text(size: 7.8pt)[流水线])
    content((0.68, 4.2), anchor: "west", text(size: 7.8pt)[缓存一致性])
    // 顶部三个程序框（平行四边形）
    for cx in (2.2, 7.0, 11.8) {
      line(
        (cx - 1.0, 9.42), (cx + 0.7, 9.42),
        (cx + 1.0, 10.04), (cx - 0.7, 10.04),
        close: true, fill: white, stroke: 0.5pt + luma(90),
      )
      content((cx, 9.73), anchor: "center", text(size: 8pt)[程序])
    }
    // 三个核流水线
    for cx in (2.2, 7.0, 11.8) {
      circle((cx, 6.45), radius: 0.85, fill: white, stroke: 0.6pt + luma(90))
      content((cx, 6.45), anchor: "center", text(size: 7.6pt, align(center)[核\ 流水线]))
    }
    content((4.6, 6.45), anchor: "center", text(size: 9pt)[…])
    content((9.4, 6.45), anchor: "center", text(size: 9pt)[…])
    // 中间核：程序与流水线之间的消息箭头
    line((6.55, 9.40), (6.55, 7.15), mark: (end: "stealth"), stroke: 0.6pt)
    line((7.45, 7.15), (7.45, 9.40), mark: (end: "stealth"), stroke: 0.6pt)
    content((6.38, 8.96), anchor: "east", text(size: 7.4pt)[#raw("load(...)")])
    content((6.38, 8.58), anchor: "east", text(size: 7.4pt)[#raw("store(...)")])
    content((7.62, 8.78), anchor: "west", text(size: 7.4pt)[#raw("load-response(...)")])
    // 流水线与私有缓存之间的一致性请求与响应
    line((6.55, 5.73), (6.55, 3.71), mark: (end: "stealth"), stroke: 0.6pt)
    line((7.45, 3.71), (7.45, 5.73), mark: (end: "stealth"), stroke: 0.6pt)
    content((6.38, 5.27), anchor: "east", text(size: 7.4pt)[#raw("read-request(...)")])
    content((6.38, 4.89), anchor: "east", text(size: 7.4pt)[#raw("write-request(...)")])
    content((7.62, 5.27), anchor: "west", text(size: 7.4pt)[#raw("read-response(...)")])
    content((7.62, 4.89), anchor: "west", text(size: 7.4pt)[#raw("write-response(...)")])
    // 私有缓存
    for cx in (2.2, 7.0, 11.8) {
      rect((cx - 0.65, 2.89), (cx + 0.65, 3.71), fill: white, stroke: 0.5pt + luma(90))
      content((cx, 3.3), anchor: "center", text(size: 7.6pt, align(center)[私有\ 缓存]))
    }
    // LLC 与主存
    rect((0.72, 2.04), (13.18, 2.67), fill: white, stroke: 0.5pt + luma(90))
    content((6.95, 2.355), anchor: "center", text(size: 8pt)[LLC])
    rect((0.72, 1.01), (13.18, 1.81), fill: white, stroke: 0.5pt + luma(90))
    content((6.95, 1.41), anchor: "center", text(size: 8pt)[主存])
  })
]

== 顺序一致性（SC）的基本思想

大概最直观的内存一致性模型就是 SC。它最早由 Lamport [12] 形式化：他称一个单处理器（核）是*顺序的*，“如果一次执行的结果与按程序指定的顺序执行这些操作的结果相同”；随后他称一个多处理器是*顺序一致的*，“如果任何一次执行的结果，都与所有处理器（核）的操作按某个顺序顺序执行的结果相同，并且每个单独处理器（核）的操作在这个序列中按程序指定的顺序出现”。这个操作的全序称为*内存顺序*（memory order）。在 SC 中，内存顺序尊重每个核的程序顺序；但其他一致性模型可能允许并不总是尊重程序顺序的内存顺序。

图 3.2 描绘了表 3.1 示例程序的一次执行。中间竖直向下的箭头表示内存顺序（$<_(italic(m))$），而每个核的向下箭头表示其程序顺序（$<_(italic(p))$）。我们用运算符 $<_(italic(m))$ 表示内存顺序，因此 $"op1" <_(italic(m)) "op2"$ 意味着在内存顺序中 op1 先于 op2。类似地，用 $<_(italic(p))$ 表示给定核的程序顺序，因此 $"op1" <_(italic(p)) "op2"$ 意味着在该核的程序顺序中 op1 先于 op2。在 SC 下，内存顺序尊重每个核的程序顺序。“尊重”是指 $"op1" <_(italic(p)) "op2"$ 蕴含 $"op1" <_(italic(m)) "op2"$。注释（`/* ... */`）中的值给出了加载或存储的值。这次执行最终使 r2 为 NEW。更一般地，表 3.1 程序的所有执行都以 r2 为 NEW 结束。唯一的非确定性——L1 在加载一次 SET 之前有多少次将 flag 加载为 0——并不重要。

这个例子体现了 SC 的价值。在第 3.1 节中，如果你期望 r2 必须是 NEW，那么你也许已经在独立地发明 SC，只是不如 Lamport 那样精确。

SC 的价值在图 3.3 中进一步展现：它展示了表 3.3 程序的四次执行。图 3.3(a)–(c) 描绘了与三个直观输出 $(r_1, r_2) = (0, "NEW")$、$("NEW", 0)$、$("NEW", "NEW")$ 对应的 SC 执行。注意，图 3.3(c) 只描绘了导致 $(r_1, r_2) = ("NEW", "NEW")$ 的四种可能 SC 执行之一；这次执行是 {S1, S2, L1, L2}，其余三种是 {S1, S2, L2, L1}、{S2, S1, L1, L2} 和 {S2, S1, L2, L1}。因此，图 3.3(a)–(c) 总共有六次合法的 SC 执行。

图 3.3(d) 展示了对应输出 $(r_1, r_2) = (0, 0)$ 的非 SC 执行。对于该输出，无法构造出尊重程序顺序的内存顺序。程序顺序要求：

- $"S1" <_(italic(p)) "L1"$
- $"S2" <_(italic(p)) "L2"$

但内存顺序要求：

- $"L1" <_(italic(m)) "S2"$（使 r1 为 0）
- $"L2" <_(italic(m)) "S1"$（使 r2 为 0）

同时满足所有这些约束会形成环，与全序不相容。图 3.3(d) 中额外的弧线说明了这个环。

我们刚刚看到了六次 SC 执行和一次非 SC 执行。这有助于理解 SC 实现：SC 实现必须允许前六次执行中的一次或多次，但不能允许第七次执行。

#fig([3.2], [表 3.1 程序的一次顺序一致执行。])[
  #canvas({
    import draw: *
    let x1 = 0.45
    let xm = 6.3
    let x2 = 12.15
    // 三条竖线：C1 程序顺序、内存顺序、C2 程序顺序
    line((x1, 7.55), (x1, 0.15), mark: (end: "stealth"), stroke: 0.5pt)
    line((xm, 7.55), (xm, 0.15), mark: (end: "stealth"), stroke: 1.0pt)
    line((x2, 7.55), (x2, 0.15), mark: (end: "stealth"), stroke: 0.5pt)
    content((x1, 7.9), anchor: "center", text(size: 8pt)[核 C1 的程序顺序 (<#_op[p])])
    content((xm, 7.9), anchor: "center", text(size: 8pt)[内存顺序 (<#_op[m])])
    content((x2, 7.9), anchor: "center", text(size: 8pt)[核 C2 的程序顺序 (<#_op[p])])
    // 操作按内存顺序自上而下排列；标签居于各自半栏中央，箭头指向内存顺序线
    let ops = (
      ("R", "L1: r1 = flag; /* 0 */"),
      ("L", "S1: data = NEW; /* NEW */"),
      ("R", "L1: r1 = flag; /* 0 */"),
      ("R", "L1: r1 = flag; /* 0 */"),
      ("L", "S2: flag = SET; /* SET */"),
      ("R", "L1: r1 = flag; /* SET */"),
      ("R", "L2: r2 = data; /* NEW */"),
    )
    let y = 7.0
    for (side, lab) in ops {
      if side == "L" {
        content((3.35, y + 0.25), anchor: "center", text(size: 7.2pt)[#raw(lab)])
        line((x1 + 0.06, y), (xm - 0.08, y), mark: (end: "stealth"), stroke: (paint: luma(50), thickness: 0.5pt, dash: "dashed"))
      } else {
        content((9.25, y + 0.25), anchor: "center", text(size: 7.2pt)[#raw(lab)])
        line((x2 - 0.06, y), (xm + 0.08, y), mark: (end: "stealth"), stroke: (paint: luma(50), thickness: 0.5pt, dash: "dashed"))
      }
      y -= 0.92
    }
  })
]

// 单幅 SC 执行图：rows 为（所属核 "L"/"R"，标签）列表，自上而下即内存顺序
#let _exec3(rows, outcome, note, arcs: false, header: false) = {
  canvas({
    import draw: *
    let x1 = 0.45
    let xm = 6.3
    let x2 = 12.15
    let ytop = if header { 4.75 } else { 4.55 }
    // 三条竖线：C1 程序顺序、内存顺序、C2 程序顺序
    line((x1, ytop), (x1, 0.15), mark: (end: "stealth"), stroke: 0.5pt)
    line((xm, ytop), (xm, 0.15), mark: (end: "stealth"), stroke: 1.0pt)
    line((x2, ytop), (x2, 0.15), mark: (end: "stealth"), stroke: 0.5pt)
    if header {
      content((x1, 5.05), anchor: "center", text(size: 7.6pt)[核 C1 的程序顺序 (<#_op[p])])
      content((xm, 5.05), anchor: "center", text(size: 7.6pt)[内存顺序 (<#_op[m])])
      content((x2, 5.05), anchor: "center", text(size: 7.6pt)[核 C2 的程序顺序 (<#_op[p])])
    }
    let y = 4.15
    let ys = ()
    for (side, lab) in rows {
      ys.push(y)
      if side == "L" {
        content((3.35, y + 0.25), anchor: "center", text(size: 7.2pt)[#raw(lab)])
        line((x1 + 0.06, y), (xm - 0.08, y), mark: (end: "stealth"), stroke: (paint: luma(50), thickness: 0.5pt, dash: "dashed"))
      } else {
        content((9.25, y + 0.25), anchor: "center", text(size: 7.2pt)[#raw(lab)])
        line((x2 - 0.06, y), (xm + 0.08, y), mark: (end: "stealth"), stroke: (paint: luma(50), thickness: 0.5pt, dash: "dashed"))
      }
      y -= 0.85
    }
    if arcs {
      // 额外弧线：L1 → S2 与 L2 → S1 的约束构成环（行序固定为 S2, L2, S1, L1）
      // bezier(起点, 终点, 控制点1, 控制点2)
      bezier(
        (xm - 0.1, ys.at(3)), (x2 - 0.15, ys.at(0)),
        (xm + 3.6, ys.at(3)), (x2 - 0.2, ys.at(3) + 1.0),
        mark: (end: "stealth"), stroke: 0.45pt + luma(70),
      )
      bezier(
        (xm + 0.12, ys.at(1)), (xm - 0.12, ys.at(2)),
        (xm - 1.0, ys.at(1) - 0.05), (xm - 1.0, ys.at(2) + 0.05),
        mark: (end: "stealth"), stroke: 0.45pt + luma(70),
      )
    }
    content((9.25, 0.82), anchor: "center", text(size: 7.6pt)[结果：#outcome])
    if note != none {
      content((9.25, 0.36), anchor: "center", text(size: 7.6pt, note))
    }
  })
}

// 图 3.3 四个面板保持在同一页，避免分页后后续面板缺少核标签
#block(width: 100%, breakable: false, above: 1.05em, below: 1.05em)[
  #set par(first-line-indent: 0em, justify: false)
  #align(center)[
    #block(breakable: false)[
      #_exec3(
        (
          ("L", "S1: x = NEW; /* NEW */"),
          ("L", "L1: r1 = y; /* 0 */"),
          ("R", "S2: y = NEW; /* NEW */"),
          ("R", "L2: r2 = x; /* NEW */"),
        ),
        $(r_1, r_2) = (0, "NEW")$, none, header: true,
      )
      #v(0.15em)
      #text(size: 8.5pt)[(a) SC 执行 1]
    ]
    #v(0.55em)
    #block(breakable: false)[
      #_exec3(
        (
          ("R", "S2: y = NEW; /* NEW */"),
          ("R", "L2: r2 = x; /* 0 */"),
          ("L", "S1: x = NEW; /* NEW */"),
          ("L", "L1: r1 = y; /* NEW */"),
        ),
        $(r_1, r_2) = ("NEW", 0)$, none,
      )
      #v(0.15em)
      #text(size: 8.5pt)[(b) SC 执行 2]
    ]
    #v(0.55em)
    #block(breakable: false)[
      #_exec3(
        (
          ("L", "S1: x = NEW; /* NEW */"),
          ("R", "S2: y = NEW; /* NEW */"),
          ("L", "L1: r1 = y; /* NEW */"),
          ("R", "L2: r2 = x; /* NEW */"),
        ),
        $(r_1, r_2) = ("NEW", "NEW")$, none,
      )
      #v(0.15em)
      #text(size: 8.5pt)[(c) SC 执行 3]
    ]
    #v(0.55em)
    #block(breakable: false)[
      #_exec3(
        (
          ("R", "S2: y = NEW; /* NEW */"),
          ("R", "L2: r2 = x; /* 0 */"),
          ("L", "S1: x = NEW; /* NEW */"),
          ("L", "L1: r1 = y; /* 0 */"),
        ),
        $(r_1, r_2) = (0, 0)$,
        // 额外弧线画出 L1 → S2 与 L2 → S1 的排序约束环
        [不是 SC 执行（存在约束环）], arcs: true,
      )
      #v(0.15em)
      #text(size: 8.5pt)[(d) 并非 SC 执行]
    ]
  ]
  #v(0.25em)
  #align(center)[
    #block(width: 92%)[
      #set par(first-line-indent: 0em, justify: false, leading: 0.6em)
      #text(size: 9pt)[#text(weight: "bold")[图 3.3]：表 3.3 程序的四次备选执行。]
    ]
  ]
]

== 一点 SC 形式化

本节更精确地定义 SC，尤其是为了便于在接下来两章中把 SC 与更弱的一致性模型进行比较。我们采用 Weaver 与 Germond [20] 的形式化框架——一种用公理方法规约一致性的方法，第 11 章会进一步讨论——记号如下：$L(a)$ 与 $S(a)$ 分别表示对地址 $a$ 的加载和存储。顺序 $<_(italic(p))$ 与 $<_(italic(m))$ 分别定义程序顺序与全局内存顺序。程序顺序 $<_(italic(p))$ 是每个核上的全序，刻画每个核逻辑上（顺序地）执行内存操作的顺序。全局内存顺序 $<_(italic(m))$ 是所有核的内存操作上的全序。

一次 SC 执行要求如下。

+ 所有核把自己的加载和存储插入 $<_(italic(m))$ 顺序时都尊重其程序顺序，无论它们针对相同还是不同地址（即 $a = b$ 或 $a != b$）。共有四种情形：
  - 若 $L(a) <_(italic(p)) L(b)$，则 $L(a) <_(italic(m)) L(b)$（加载 → 加载）；
  - 若 $L(a) <_(italic(p)) S(b)$，则 $L(a) <_(italic(m)) S(b)$（加载 → 存储）；
  - 若 $S(a) <_(italic(p)) S(b)$，则 $S(a) <_(italic(m)) S(b)$（存储 → 存储）；
  - 若 $S(a) <_(italic(p)) L(b)$，则 $S(a) <_(italic(m)) L(b)$（存储 → 加载）。

+ 每次加载从全局内存顺序中它之前对同一地址的最后一次存储取得值：

  $ "L(a) 的值" = "MAX"_(<_(italic(m))) { S(a) | S(a) <_(italic(m)) L(a) } , $

  其中 $"MAX"_(<_(italic(m)))$ 表示“在内存顺序中最新”。

原子读-改-写（RMW）指令（第 3.9 节将进一步讨论）会进一步约束允许的执行。例如，每次执行 test-and-set 指令，都要求测试所用的加载与置位所用的存储逻辑上在内存顺序中相邻出现（即相同或不同地址的其他内存操作不得插入二者之间）。

表 3.4 总结了 SC 的顺序要求。该表规定了一致性模型强制哪些程序顺序。例如，如果某线程在程序顺序中先加载后存储（即加载是表中的“操作 1”，存储是“操作 2”），则相应交叉处为“X”，表示这些操作必须按程序顺序执行。对于 SC，所有内存操作都必须看起来按程序顺序执行；在我们接下来两章研究的其他一致性模型中，部分顺序约束被放松（即其顺序表中的某些格不再有“X”）。

SC 实现只允许 SC 执行。严格地说，这是 SC 实现的安全性（safety）性质（不做有害之事）。SC 实现还应具有某些活性（liveness）性质（做有益之事）。具体而言，一次存储最终必须对反复尝试加载该位置的加载可见。这一性质称为*最终写传播*，通常由一致性协议保证。更一般地，避免饥饿和某种公平性也很有价值，不过这些问题超出了本讨论的范围。

#tab([3.4], [SC 顺序规则。“X”表示被强制的顺序。])[
  #table(
    columns: 4,
    align: center,
    stroke: 0.5pt + luma(120),
    inset: 5pt,
    table.cell(rowspan: 2, fill: luma(222))[*操作 1*],
    table.cell(colspan: 3, fill: c-accent, text(fill: white, weight: "bold")[操作 2]),
    [*Load*], [*Store*], [*RMW*],
    [*Load*], [X], [X], [X],
    [*Store*], [X], [X], [X],
    [*RMW*], [X], [X], [X],
  )
]

== 朴素的 SC 实现

SC 有两种朴素实现，它们有助于理解 SC 允许哪些执行。

*分时单处理器。* 第一，可以通过在单个顺序核（单处理器）上执行所有线程，为多线程用户级软件实现 SC。线程 T1 的指令在核 C1 上执行，直到上下文切换到线程 T2，依此类推。上下文切换时，任何挂起的内存操作都必须先完成，然后才能切换到新线程。由于每个线程在其时间片中的指令作为一个原子块执行（并且单处理器正确遵守内存依赖），所有 SC 规则都得到满足。

*开关。* 第二，可以用一组核 C、一个开关和内存来实现 SC，如图 3.4 所示。假定每个核按自己的程序顺序一次一个地向开关提交内存操作。每个核可以使用任何不影响其向开关提交内存操作顺序的优化。例如，可以使用带分支预测的简单五级顺序流水线。

#fig([3.4], [使用内存开关的简单 SC 实现。])[
  #canvas({
    import draw: *
    // 顶部各核
    for (x, lab) in ((1.0, [C1]), (2.7, [C2]), (5.4, [Cn])) {
      circle((x, 4.65), radius: 0.42, fill: white, stroke: 0.5pt + luma(90))
      content((x, 4.65), anchor: "center", text(size: 7.6pt, lab))
    }
    content((4.05, 4.65), anchor: "center", text(size: 9pt)[…])
    // 各核指向开关的箭头：终点停在拱形上方，避免穿线
    for x in (1.0, 2.7, 5.4) {
      line((x, 4.18), (x, 3.62), mark: (end: "stealth"), stroke: 0.5pt)
    }
    // 开关拱形轮廓（浅弧，避免遮挡核与标签）
    bezier((0.35, 2.85), (6.05, 2.85), (0.75, 3.72), (5.65, 3.72), stroke: 0.6pt)
    // 开关标签、选择指针与通往内存的竖线
    content((3.2, 3.02), anchor: "center", text(size: 7.8pt)[开关])
    circle((3.2, 2.48), radius: 0.07, fill: luma(40), stroke: none)
    line((3.2, 2.48), (4.0, 3.36), mark: (end: "stealth"), stroke: 0.5pt)
    line((3.2, 2.48), (3.2, 1.78), stroke: 0.5pt)
    // 内存框
    rect((0.45, 0.95), (6.05, 1.78), fill: white, stroke: 0.6pt + luma(90))
    content((3.25, 1.365), anchor: "center", text(size: 7.8pt)[内存])
    // 右侧说明文字
    content((6.75, 4.45), anchor: "west", text(size: 8pt)[每个核 Ci 按程序顺序 (<#_op[p]) \ 试图执行它的下一次内存访问。])
    content((6.75, 2.75), anchor: "west", text(size: 8pt)[开关选择一个核，允许它\ 完成一次内存访问，然后重复；\ 这定义了内存顺序 (<#_op[m])。])
  })
]

接下来假定开关挑选一个核，让内存完全满足该加载或存储，只要有请求存在就重复此过程。开关可以用任何不会使有就绪请求的核饥饿的方法（例如随机）挑选核。该实现通过构造在操作层面实现了 SC。

*评估。* 这些实现带来的好消息是，它们提供了操作模型，定义了 (1) 允许的 SC 执行，以及 (2) SC 实现的“黄金标准”。（第 11 章将看到，这类操作模型可用于形式化规约一致性模型。）开关实现还充当存在性证明：无需缓存或一致性也能实现 SC。

当然，坏消息是这些实现的性能不会随核数增加而扩展，因为在第一种情形中使用了单个核的顺序瓶颈，在第二种情形中使用了单个开关/内存。这些瓶颈使一些人错误地断言 SC 排除了真正的并行执行。事实并非如此，我们接下来就会看到。

== 带缓存一致性的基本 SC 实现

缓存一致性使 SC 的实现能够完全并行地执行不冲突的加载和存储——若两个操作针对同一地址且至少其中一个是存储，则二者冲突。此外，构建这样的系统在概念上很简单。

在这里，我们主要把一致性视为实现第 2 章 SWMR 不变量的黑盒。为了提供一些实现直觉，我们稍微打开一致性黑盒，露出简单的一级（L1）缓存，它们：

- 用状态*已修改*（M）表示一个核可以写和读的 L1 块；
- 用状态*共享*（S）表示一个或多个核只能读的 L1 块；
- 用 GetM 和 GetS 表示分别请求以 M 和 S 状态获得块的一致性请求。

我们不要求深入理解一致性是如何实现的，这将在第 6 章及以后讨论。

图 3.5(a) 描绘了图 3.4 的模型，其中开关和内存被替换为表示为黑盒的缓存一致性内存系统。每个核按程序顺序一次一个地向缓存一致性内存系统提交内存操作。内存系统在开始同一核的下一个请求之前，先完全满足当前请求。

图 3.5(b) 稍微“打开”内存系统黑盒，露出每个核连接自己的 L1 缓存（多线程留待稍后讨论）。如果内存系统拥有块 B 且具有适当的一致性权限（加载需要状态 M 或 S，存储需要 M），它就可以响应针对 B 的加载或存储。此外，只要相应的 L1 缓存具有适当权限，内存系统可以并行响应来自不同核的请求。例如，图 3.6(a) 描绘了四个核各自试图执行一次内存操作之前的缓存状态。这四个操作互不冲突，可由各自的 L1 缓存满足，因此可以并发完成。如图 3.6(b) 所示，我们可以任意排列这些操作，得到合法的 SC 执行模型。更一般地，能由 L1 缓存满足的操作总是可以并发完成，因为缓存一致性的 SWMR 不变量保证它们不冲突。

#fig([3.5], [用缓存一致性实现 SC。])[
  #set par(first-line-indent: 0em)
  // (a) 黑盒内存系统
  #align(center)[
    #canvas({
      import draw: *
      circle((0.9, 4.3), radius: 0.38, fill: white, stroke: 0.5pt + luma(90))
      content((0.9, 4.3), anchor: "center", text(size: 7.4pt)[C1])
      circle((2.5, 4.3), radius: 0.38, fill: white, stroke: 0.5pt + luma(90))
      content((2.5, 4.3), anchor: "center", text(size: 7.4pt)[C2])
      content((3.8, 4.35), anchor: "center", text(size: 9pt)[…])
      circle((5.1, 4.3), radius: 0.38, fill: white, stroke: 0.5pt + luma(90))
      content((5.1, 4.3), anchor: "center", text(size: 7.4pt)[Cn])
      for x in (0.9, 2.5, 5.1) {
        line((x, 3.85), (x, 3.15), mark: (end: "stealth"), stroke: 0.5pt)
      }
      rect((0.2, 1.45), (6.0, 3.1), fill: white, stroke: 0.6pt + luma(90))
      content((3.1, 2.28), anchor: "center", text(size: 8pt, align(center)[缓存一致的\ 内存系统]))
      content((6.8, 4.15), anchor: "west", text(size: 8pt)[每个核 Ci 按程序顺序 (<#_op[p]) \ 试图执行它的下一次内存访问。])
      content((6.8, 2.35), anchor: "west", text(size: 8pt)[内存系统*逻辑上*选择一个核，\ 允许它完成一次内存访问，然后重复；\ 这定义了内存顺序 (<#_op[m])。])
      // 子图标题放在图形正下方居中
      content((3.1, 0.95), anchor: "center", text(size: 8.5pt)[(a) 黑盒内存系统])
    })
  ]
  #v(0.55em)
  // (b) 暴露 L1 缓存
  #align(center)[
    #canvas({
      import draw: *
      circle((0.9, 4.8), radius: 0.38, fill: white, stroke: 0.5pt + luma(90))
      content((0.9, 4.8), anchor: "center", text(size: 7.4pt)[C1])
      circle((2.5, 4.8), radius: 0.38, fill: white, stroke: 0.5pt + luma(90))
      content((2.5, 4.8), anchor: "center", text(size: 7.4pt)[C2])
      content((3.8, 4.85), anchor: "center", text(size: 9pt)[…])
      circle((5.1, 4.8), radius: 0.38, fill: white, stroke: 0.5pt + luma(90))
      content((5.1, 4.8), anchor: "center", text(size: 7.4pt)[Cn])
      for x in (0.9, 2.5, 5.1) {
        line((x, 4.35), (x, 3.85), mark: (end: "stealth"), stroke: 0.5pt)
      }
      // L1 缓存
      rect((0.2, 3.2), (1.6, 3.8), fill: white, stroke: 0.5pt + luma(90))
      content((0.9, 3.5), anchor: "center", text(size: 6.8pt)[L1\$])
      rect((1.8, 3.2), (3.2, 3.8), fill: white, stroke: 0.5pt + luma(90))
      content((2.5, 3.5), anchor: "center", text(size: 6.8pt)[L1\$])
      content((3.8, 3.55), anchor: "center", text(size: 8pt)[…])
      rect((4.4, 3.2), (5.8, 3.8), fill: white, stroke: 0.5pt + luma(90))
      content((5.1, 3.5), anchor: "center", text(size: 6.8pt)[L1\$])
      // 其余组件
      rect((0.2, 1.75), (5.8, 3.05), fill: white, stroke: 0.6pt + luma(90))
      content((3.0, 2.4), anchor: "center", text(size: 8pt, align(center)[缓存一致性内存系统的\ 其他组件]))
      content((6.8, 4.65), anchor: "west", text(size: 8pt)[同上。])
      content((6.8, 2.9), anchor: "west", text(size: 8pt)[同上，但核可以并发完成对具有\ 足够（L1）缓存一致性权限的块的访问，\ 因为此类访问必然不冲突（针对不同块，\ 或全为加载），而且可以以任意逻辑顺序\ 放入内存顺序。])
      // 子图标题放在图形正下方居中
      content((3.0, 1.25), anchor: "center", text(size: 8.5pt)[(b) 暴露 L1 缓存的内存系统])
    })
  ]
]

// 图 3.6 的两个面板可跨页断开，但每个面板与其子图标题及整图图注保持同页
#block(width: 100%, breakable: true, above: 1.05em, below: 1.05em)[
  #set par(first-line-indent: 0em, justify: false)
  #block(width: 100%, breakable: false)[
    #align(center)[
      #canvas({
      import draw: *
      let xs = (0.85, 2.45, 4.05, 5.65)
      // 四个核及其待执行的内存操作
      for (x, cl, op) in (
        (xs.at(0), [C1], [存储 A, 7]),
        (xs.at(1), [C2], [存储 B, 9]),
        (xs.at(2), [C3], [加载 C]),
        (xs.at(3), [C4], [加载 C]),
      ) {
        circle((x, 4.7), radius: 0.32, fill: white, stroke: 0.5pt + luma(90))
        content((x, 4.7), anchor: "center", text(size: 7pt, cl))
        content((x, 4.02), anchor: "center", text(size: 6.8pt, op))
        line((x, 3.82), (x, 3.35), mark: (end: "stealth"), stroke: 0.5pt)
      }
      // 各核的 L1 缓存块
      for (i, lab, sh) in ((0, [AM0], luma(215)), (1, [BM1], luma(215)), (2, [CS6], luma(240)), (3, [CS6], luma(240))) {
        let cx = xs.at(i)
        rect((cx - 0.6, 2.75), (cx + 0.6, 3.3), fill: sh, stroke: 0.5pt + luma(90))
        content((cx, 3.025), anchor: "center", text(size: 6.6pt, lab))
      }
      // 内存系统的其他组件
      rect((0.2, 1.75), (6.3, 2.62), fill: white, stroke: 0.6pt + luma(90))
      content((3.25, 2.185), anchor: "center", text(size: 7.6pt, align(center)[缓存一致性内存系统的\ 其他组件]))
      // 右侧说明
      content((6.95, 4.62), anchor: "west", text(size: 8pt)[全部四次访问都可以并发执行，\ 并且逻辑上被排序。])
      content((6.95, 3.05), anchor: "west", text(size: 7.6pt, align(left)[核 1 的缓存以状态 M（读写）\ 拥有块 A，其值为 0；核 2 以状态 M\ 拥有 B，其值为 1；核 3 与核 4\ 都以状态 S（只读）拥有 C，其值为 6。\ （当然，真实缓存通常有多个字块。）]))
      // 子图标题放在图形正下方居中
      content((3.25, 1.2), anchor: "center", text(size: 8.5pt)[(a) 并发执行的四次访问])
      })
    ]
  ]
  #v(0.55em)
  #block(width: 100%, breakable: false)[
    #align(center)[
      #canvas({
      import draw: *
      let xm = 6.3
      // 内存顺序竖线
      content((xm, 4.75), anchor: "center", text(size: 8pt)[内存顺序 ($<_(italic(m))$)])
      line((xm, 4.45), (xm, 0.2), mark: (end: "stealth"), stroke: 1.1pt)
      // 四次访问按某种合法的 SC 内存顺序自上而下排列
      let ops = (
        ("L", "C1 的存储 A, 7 /* 7 */"),
        ("R", "C3 的加载 C /* 6 */"),
        ("L", "C2 的存储 B, 9 /* 9 */"),
        ("R", "C4 的加载 C /* 6 */"),
      )
      let y = 3.95
      for (side, lab) in ops {
        if side == "L" {
          content((3.2, y + 0.25), anchor: "center", text(size: 7.4pt)[#raw(lab)])
          line((0.45, y), (xm - 0.08, y), mark: (end: "stealth"), stroke: (paint: luma(90), thickness: 0.5pt, dash: "dashed"))
        } else {
          content((9.4, y + 0.25), anchor: "center", text(size: 7.4pt)[#raw(lab)])
          line((12.15, y), (xm + 0.08, y), mark: (end: "stealth"), stroke: (paint: luma(90), thickness: 0.5pt, dash: "dashed"))
        }
        y -= 0.9
      }
      // 子图标题
      content((xm, -0.35), anchor: "center", text(size: 8.5pt)[(b) 在 SC 执行中逻辑排序的四次访问（一种可能的顺序）])
      })
    ]
    #v(0.25em)
    #align(center)[
      #block(width: 92%)[
        #set par(first-line-indent: 0em, justify: false, leading: 0.6em)
        #text(size: 9pt)[#text(weight: "bold")[图 3.6]：带缓存一致性的并发 SC 执行。]
      ]
    ]
  ]
]

*评估。* 我们创建了 SC 的一个实现，它：

- 充分利用缓存的延迟与带宽优势；
- 与所使用的一致性协议具有同样的可扩展性；
- 把实现核的复杂性与实现一致性的复杂性解耦。

== 带缓存一致性的优化 SC 实现

大多数真实核实现都比我们带缓存一致性的基本 SC 实现更复杂。核采用预取、推测执行和多线程等特性来提升性能并容忍内存访问延迟。这些特性会与内存接口交互，现在讨论它们如何影响 SC 的实现。值得牢记的是，任何特性或优化都是合法的，只要它产生的最终结果（加载返回的值）不违反 SC。

*非绑定预取。* 对块 B 的非绑定预取是向一致性内存系统发出的请求，用以改变 B 在一个或多个缓存中的一致性状态。最常见的是，预取由软件、核硬件或缓存硬件请求，通过发出 GetS、GetM 等一致性请求，把 B 在 L1 缓存中的状态改为允许加载（例如 B 的状态为 M 或 S）或允许加载和存储（B 的状态为 M）。重要的是，非绑定预取在任何情况下都不会改变寄存器或块 B 中数据的状态。非绑定预取的效果仅限于图 3.5(a) 中“缓存一致内存系统”块内部，因此非绑定预取对内存一致性模型的影响在功能上等同于空操作。只要加载和存储按程序顺序执行，以什么顺序获得一致性权限并不重要。

实现可以执行非绑定预取而不影响内存一致性模型。这对于内部缓存预取（例如流缓冲区）以及更激进的核都很有用。

*推测执行的核。* 考虑一个按程序顺序执行指令、同时进行分支预测的核：后续指令（包括加载和存储）开始执行，但在分支预测错误时可能被冲刷（即其效果被作废）。可以让这些被冲刷的加载和存储看起来像非绑定预取，从而使这种推测正确，因为它对 SC 没有影响。分支预测之后的加载可以提交给 L1 缓存：若缺失则（引起一次非绑定 GetS 预取），若命中则向寄存器返回值。如果该加载被冲刷，核丢弃寄存器更新，抹去该加载的任何功能效果——就好像它从未发生。缓存不撤销非绑定预取，因为无此必要，而且如果该加载重新执行，预取该块可以提升性能。对于存储，核可以提前发出非绑定 GetM 预取，但在存储确定提交之前不会把它提交给缓存。

#keybox([回顾小测验问题 1])[
  在维护顺序一致性的系统中，核必须按程序顺序发出缓存一致性请求。对还是错？

  *答案：* 错！核可以以任意顺序发出缓存一致性请求。
]

*动态调度核。* 许多现代核动态地按程序顺序之外的顺序调度指令执行，以获得比必须严格按程序顺序执行指令的静态调度核更高的性能。采用动态或乱序调度的单核处理器只需保证程序内的真实数据依赖即可。然而，在多核处理器环境中，动态调度引入了一个新问题：*内存一致性推测*。考虑一个核希望动态重排两个加载 L1 与 L2 的执行（例如因为 L2 的地址比 L1 的地址更早计算出来）。许多核会推测地先执行 L2 再执行 L1，并预测这种重排对其他核不可见——若可见则会违反 SC。

对 SC 进行推测要求核验证预测正确。Gharachorloo 等人 [8] 提出了两种执行该检查的技术。第一种，在核推测执行 L2 之后、提交 L2 之前，核可以检查推测访问的块是否已离开缓存。只要该块仍在缓存中，它的值在加载执行与提交之间就不可能改变。为执行该检查，核跟踪 L2 加载的地址，并将其与被逐出的块以及到来的缓存一致性请求比较。到来的 GetM 表明另一个核可能乱序地观察到 L2，这意味着推测错误，于是冲刷推测执行。

第二种检查技术是在核准备提交该加载时重放每一次推测加载\ #footnote[Roth [17] 展示了一种通过判断何时无需重放来避免大量加载重放的方案。] [2, 17]。如果提交时加载得到的值与先前推测加载的值不相等，则预测不正确。在示例中，如果重放的 L2 加载值与最初推测加载的 L2 值不同，则加载—加载重排导致了可观察的不同执行，必须冲刷推测执行。

*动态调度核中的非绑定预取。* 动态调度核很可能乱序遇到加载和存储缺失。例如，假设程序顺序是加载 A、存储 B、然后存储 C。核可能乱序发起非绑定预取，例如先 GetM C，然后并行 GetS A 和 GetM B。SC 不受非绑定预取顺序的影响。SC 只要求一个核的加载和存储（看起来）按程序顺序访问其 L1 缓存。缓存一致性要求 L1 缓存块处于适当状态以接收加载和存储。

重要的是，SC（或任何其他内存一致性模型）：

- 规定加载和存储（看起来）应用于一致性内存的顺序，但
- 不规定缓存一致性活动的顺序。

#keybox([回顾小测验问题 2])[
  内存一致性模型规定了一致性事务的合法顺序。对还是错？

  *答案：* 错！
]

*多线程。* 多线程——粗粒度、细粒度或同时多线程——也可以纳入 SC 实现。每个多线程核都应在逻辑上等价于多个（虚拟）核，它们经由一个开关共享每个 L1 缓存，由该缓存选择下一个服务哪个虚拟核。此外，每个缓存实际上可以并发服务多个不冲突请求，因为它可以假装这些请求是按某个顺序服务的。一个挑战是确保线程 T1 不能在该存储对其他核上的线程变得“可见”之前，读取同一核上另一个线程 T2 写入的值。因此，尽管线程 T1 可以在线程 T2 把存储插入内存顺序（例如写入处于 M 状态的缓存块）后立即读取该值，但它不能从处理器核内的共享加载—存储队列中读取该值。

#keybox([边栏：高级 SC 优化])[
  *退休后推测。* 单核处理器通常使用一种称为写（存储）缓冲区的结构隐藏存储缺失的延迟；存储从处理器流水线退休进入写缓冲区，再从那里脱离关键路径排入缓存/内存系统。只要加载检查写缓冲区中是否有对同一地址的未决存储，这在单核上是安全的。然而，在多核上，SC 顺序规则排除了朴素地使用写缓冲区。动态调度核可以隐藏部分（但不是全部）存储缺失延迟。为了隐藏更多存储缺失延迟，已有许多激进 SC 实现的提议，利用指令窗口之外的推测。关键思想是推测地让加载和存储越过未决存储缺失退休，同时以细粒度 [9, 16] 或粗粒度块 [1, 3, 11, 19] 分别维护推测退休指令的状态。

  *非推测重排序。* 甚至在实现 SC 的同时非推测地乱序执行内存操作也是可能的，只要这种重排对其他核不可见 [7, 18]。在没有回滚恢复的情况下，如何确保重排对其他核不可见？

  一种方法（称为*一致性延迟*）是延迟一致性请求：具体而言，当较年轻的内存操作越过一个未决的较老操作退休时，对较年轻操作所在位置的一致性请求会被延迟，直到较老的内存操作退休。一致性延迟存在固有的死锁风险，需要小心避免死锁。在表 3.3 的例子中，如果两个加载 L1 与 L2 都越过存储退休，并且对相应位置的一致性请求被延迟，就可能阻止任一存储完成，从而导致死锁。

  另一种方法（称为*前驱串行化*）要求较老的内存操作做刚好足够的工作——通常是在中心点串行化——以确保较年轻的操作越过它是安全的。冲突排序 [6] 允许加载和存储越过未决存储缺失退休，只要该未决存储在目录处串行化并确定一个全局未决存储列表；只要较年轻的内存操作与该列表不冲突，就可以安全退休。Gope 与 Lipasti [4] 提出了一种为顺序处理器定制的方法：每个加载或存储按程序顺序从目录获得互斥锁，但可以乱序退休。

  最后，还可以借助编译器或内存管理单元来确定可安全重排的访问 [5]。例如，对线程私有或只读变量的两次访问可以安全重排。
]

== 带 SC 的原子操作

为了编写多线程代码，程序员需要能够同步线程，而这种同步通常涉及原子地执行成对的操作。这一功能由原子执行“读-改-写”（RMW）的指令提供，例如著名的“test-and-set”“fetch-and-increment”和“compare-and-swap”。这些原子指令对于正确同步至关重要，用于实现自旋锁和其他同步原语。对于自旋锁，程序员可能使用 RMW 来原子地读取锁的值是否未锁定（例如等于 0）并写入锁定值（例如等于 1）。要使 RMW 具有原子性，RMW 的读（加载）和写（存储）操作必须在 SC 要求的总操作顺序中连续出现。

在微体系结构中实现原子指令在概念上很直接，但朴素设计可能导致原子指令性能低下。一种正确但过于简单的原子指令实现方法是：核实际上锁住内存系统（即阻止其他核发出内存访问），然后对内存执行其读、改、写操作。这种实现虽然正确且直观，却牺牲了性能。

更激进的 RMW 实现利用如下洞见：SC 只要求所有请求的全序*外观*。因此，原子 RMW 可以这样实现：首先让核在其缓存中以状态 M 获得该块（如果尚未处于该状态）。随后核只需在其缓存中加载并存储该块——无需任何一致性消息或总线锁定——只要它把对服务该块到来的任何一致性请求推迟到存储之后。这种等待不会有死锁风险，因为该存储保证会完成。

#keybox([回顾小测验问题 3])[
  为了执行原子读-改-写指令（例如 test-and-set），核必须总是与其他核通信。对还是错？

  *答案：* 错！
]

RMW 的更优化实现可以允许加载部分与存储部分之间有更多时间，而不违反原子性。考虑块在缓存中处于只读状态的情形。RMW 的加载部分可以立即推测执行，同时缓存控制器发出请求将块状态升级为读写。当块以读写状态获得后，RMW 的写部分再执行。只要核能维持原子性的幻象，这种实现就是正确的。为检查原子性幻象是否维持，核必须检查被加载的块在加载部分与存储部分之间是否被逐出缓存；这种推测支持与 SC 中检测推测错误所需的支持相同（第 3.8 节）。

== 综合起来：MIPS R10000

MIPS R10000 [21] 提供了一个经典但清晰的商业实例：一个推测执行微处理器与缓存一致内存层次结构协作实现 SC。这里我们关注 R10000 中与实现内存一致性相关的方面。

R10000 是一个四路超标量 RISC 处理器核，具有分支预测和乱序执行。该芯片支持 L1 指令与 L1 数据的写回缓存，以及到（片外）统一 L2 缓存的专用接口。

该芯片的主系统接口总线支持最多四个处理器之间的缓存一致性，如图 3.7 所示（改编自 Yeager [21] 的图 1）。要构造具有更多处理器的基于 R10000 的系统（例如第 8.8.1 节详细讨论的 SGI Origin 2000），体系结构设计师实现了一种目录一致性协议，通过系统接口总线和专用 Hub 芯片连接 R10000 处理器。在两种情况下，R10000 处理器核都看到一个一致的内存系统，只不过它部分在片上、部分在片外。

执行期间，R10000 核按程序顺序把（推测的）加载和存储发入地址队列。加载从它之前对同一地址的最近一次存储（若没有则从数据缓存）获得（推测的）值。加载和存储按程序顺序提交，然后移除其地址队列项。要提交一个存储，L1 缓存必须以状态 M 持有该块，并且存储的值必须在提交时原子写入。

重要的是，若缓存块的逐出——无论由于一致性无效化还是为另一个块腾出空间——涉及地址队列中某个加载的地址，则会冲刷该加载及所有后续指令，随后重新执行。因此，当加载最终提交时，被加载的块从它执行到提交之间一直连续位于缓存中，所以它必然得到与在提交时执行相同的值。由于存储实际上在提交时写入缓存，R10000 在逻辑上按程序顺序向一致内存系统呈现加载和存储，从而实现了 SC，如前所述。

#fig([3.7], [一致 MESI 总线连接最多四个 MIPS R10000 处理器。])[
  #canvas({
    import draw: *
    // 四个相邻的 MIPS R10000 处理器盒
    for x in (1.5, 4.2, 6.9, 9.6) {
      rect((x, 2.6), (x + 2.6, 3.5), fill: white, stroke: 0.6pt + luma(90))
      content((x + 1.3, 3.05), anchor: "center", text(size: 8pt)[MIPS\ R10000])
    }
    // 粗黑总线与各盒到总线的双向箭头
    line((1.5, 1.55), (12.2, 1.55), stroke: 1.8pt + luma(20))
    for x in (2.8, 5.5, 8.2, 10.9) {
      line((x, 2.55), (x, 1.62), mark: (start: "stealth", end: "stealth"), stroke: 0.5pt)
    }
    content((6.85, 1.12), anchor: "center", text(size: 8pt)[一致 MESI 总线])
  })
]

== 关于 SC 的进一步阅读

下面重点介绍围绕 SC 的浩瀚文献中的少量论文。

Lamport [12] 定义了 SC。据我们所知，Meixner 与 Sorin [15] 最先证明：核按程序顺序向缓存一致内存系统呈现加载和存储的系统足以实现 SC，尽管这一结果此前一段时间已被直观地相信。

SC 可以与数据库可串行化（serializability）[10] 比较。两个概念相似之处在于，它们都坚持所有实体的操作看起来以串行顺序影响共享状态。二者不同则源于操作与共享状态的性质和期望。在 SC 中，每次操作是对易失状态（内存）的一次内存访问，并假定不会失败。在可串行化中，每次操作是数据库上的一个事务，可以读写多个数据库实体，并应遵守 ACID 性质：原子性——即使有故障也是全有或全无；一致性——使数据库保持一致；隔离性——不受并发事务影响；持久性——效果在崩溃和断电后仍保留。

我们跟随 Lamport 和 SPARC 定义了所有内存访问的全序。虽然这能让某些人更易形成直觉，但并非必要。回想两个访问冲突的条件是：来自不同线程、访问相同位置，并且至少一个是存储（或 RMW）。可以不必使用全序，而只需定义对冲突访问的约束，并让不冲突访问保持无序，这正是 Shasha 与 Snir [18] 的开创性做法。这种观点对第 5 章的宽松模型尤其有价值。

最后，一个警示性的故事。我们先前（第 3.7 节）指出，检查推测执行的加载是否可能被乱序观察的一种方法是：记住该加载推测读到的值 A，如果提交时该内存位置仍具有相同的值 A，则提交该加载。Martin 等人 [14] 证明，对于执行值预测 [13] 的核，情况并非如此。使用值预测时，加载执行时核可以推测其值。考虑一个核推测对块 X 的加载将产生值 A，而实际值为 B。在核对 X 的加载进行推测与它在提交时重放该加载之间，另一个核把块 X 的值改成了 A。核随后在提交时重放该加载，比较两个值，发现相等，于是错误地判定推测正确。如果系统以这种方式推测，就可能违反 SC。这种情形类似于所谓的 ABA 问题（http://en.wikipedia.org/wiki/ABA_problem），Martin 等人证明，在存在值预测时有一些检查推测的方法可以避免一致性违反的可能性（例如同时重放所有依赖于最初推测加载的加载）。这里讨论的要点不是深入这个特定边角情形或其解决方案的细节，而是说服你去证明自己的实现正确，而不是依赖直觉。

#heading(level: 2, numbering: none)[参考文献]

#refs-list[
[1] C. Blundell, M. M. K. Martin, and T. F. Wenisch. InvisiFence: Performance-transparent memory ordering in conventional multiprocessors. In *Proc. of the 36th Annual International Symposium on Computer Architecture*, June 2009. DOI: 10.1145/1555754.1555785.

[2] H. W. Cain and M. H. Lipasti. Memory ordering: A value-based approach. In *Proc. of the 31st Annual International Symposium on Computer Architecture*, June 2004. DOI: 10.1109/isca.2004.1310766.

[3] L. Ceze, J. Tuck, P. Montesinos, and J. Torrellas. BulkSC: Bulk enforcement of sequential consistency. In *Proc. of the 34th Annual International Symposium on Computer Architecture*, June 2007. DOI: 10.1145/1250662.1250697.

[4] D. Gope and M. H. Lipasti. Atomic SC for simple in-order processors. In *20th IEEE International Symposium on High Performance Computer Architecture*, 2014. DOI: 10.1109/hpca.2014.6835950.

[5] A. Singh, S. Narayanasamy, D. Marino, T. D. Millstein, and M. Musuvathi. End-to-end sequential consistency. In *39th International Symposium on Computer Architecture*, 2012. DOI: 10.1109/isca.2012.6237045.

[6] C. Lin, V. Nagarajan, R. Gupta, and B. Rajaram. Efficient sequential consistency via conflict ordering. In *Proc. of the 17th International Conference on Architectural Support for Programming Languages and Operating Systems (ASPLOS)*, 2012. DOI: 10.1145/2150976.2151006.

[7] K. Gharachorloo, S. V. Adve, A. Gupta, J. Hennessy, and M. D. Hill. Specifying system requirements for memory consistency models. Technical Report CSL-TR93-594, Stanford University, December 1993.

[8] K. Gharachorloo, A. Gupta, and J. Hennessy. Two techniques to enhance the performance of memory consistency models. In *Proc. of the International Conference on Parallel Processing*, vol. I, pp. 355–64, August 1991.

[9] C. Guiady, B. Falsafi, and T. Vijaykumar. Is SC + ILP = RC? In *Proc. of the 26th Annual International Symposium on Computer Architecture*, pp. 162–71, May 1999. DOI: 10.1109/isca.1999.765948.

[10] J. Gray and A. Reuter. *Transaction Processing: Concepts and Techniques.* Morgan Kaufmann Publishers, 1993.

[11] L. Hammond et al. Transactional memory coherence and consistency. In *Proc. of the 31st Annual International Symposium on Computer Architecture*, June 2004. DOI: 10.1109/isca.2004.1310767.

[12] L. Lamport. How to make a multiprocessor computer that correctly executes multiprocess programs. *IEEE Transactions on Computers*, C-28(9):690–91, September 1979. DOI: 10.1109/tc.1979.1675439.

[13] M. H. Lipasti and J. P. Shen. Exceeding the dataflow limit via value prediction. In *Proc. of the 29th Annual IEEE/ACM International Symposium on Microarchitecture*, pp. 226–37, December 1996. DOI: 10.1109/micro.1996.566464.

[14] M. M. K. Martin, D. J. Sorin, H. W. Cain, M. D. Hill, and M. H. Lipasti. Correctly implementing value prediction in microprocessors that support multithreading or multiprocessing. In *Proc. of the 34th Annual IEEE/ACM International Symposium on Microarchitecture*, pp. 328–37, December 2001. DOI: 10.1109/micro.2001.991130.

[15] A. Meixner and D. J. Sorin. Dynamic verification of memory consistency in cache-coherent multithreaded computer architectures. In *Proc. of the International Conference on Dependable Systems and Networks*, pp. 73–82, June 2006. DOI: 10.1109/dsn.2006.29.

[16] P. Ranganathan, V. S. Pai, and S. V. Adve. Using speculative retirement and larger instruction windows to narrow the performance gap between memory consistency models. In *Proc. of the 9th ACM Symposium on Parallel Algorithms and Architectures*, pp. 199–210, June 1997. DOI: 10.1145/258492.258512.

[17] A. Roth. Store vulnerability window (SVW): Re-execution filtering for enhanced load optimization. In *Proc. of the 32nd Annual International Symposium on Computer Architecture*, June 2005. DOI: 10.1109/isca.2005.48.

[18] D. Shasha and M. Snir. Efficient and correct execution of parallel programs that share memory. *ACM Transactions on Programming Languages and Systems*, 10(2):282–312, April 1988. DOI: 10.1145/42190.42277.

[19] T. F. Wenisch, A. Ailamaki, A. Moshovos, and B. Falsafi. Mechanisms for store-wait-free multiprocessors. In *Proc. of the 34th Annual International Symposium on Computer Architecture*, June 2007. DOI: 10.1145/1250662.1250696.

[20] D. L. Weaver and T. Germond, Eds. *SPARC Architecture Manual (Version 9).* PTR Prentice Hall, 1994.

[21] K. C. Yeager. The MIPS R10000 superscalar microprocessor. *IEEE Micro*, 16(2):28–40, April 1996. DOI: 10.1109/40.491460.
]
