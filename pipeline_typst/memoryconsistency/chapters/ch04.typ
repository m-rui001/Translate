#import "../style.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

// 程序顺序/内存顺序记号的统一下标写法
#let _op(s) = text(size: 6pt, baseline: -0.3em, style: "italic", s)

// 顺序执行图公共组件：rows 为（"L"/"R"，标签）列表，自上而下即内存顺序
#let _tso_exec(rows, outcome: none, note: none, header: false, y0: 4.15, dy: 0.85) = {
  canvas({
    import draw: *
    let x1 = 0.45
    let xm = 6.3
    let x2 = 12.15
    let ytop = if header { y0 + 0.6 } else { y0 + 0.4 }
    // 三条竖线：C1 程序顺序、内存顺序、C2 程序顺序
    line((x1, ytop), (x1, 0.15), mark: (end: "stealth"), stroke: 0.5pt)
    line((xm, ytop), (xm, 0.15), mark: (end: "stealth"), stroke: 1.0pt)
    line((x2, ytop), (x2, 0.15), mark: (end: "stealth"), stroke: 0.5pt)
    if header {
      content((x1, ytop + 0.3), anchor: "center", text(size: 7.6pt)[核 C1 的程序顺序 (<#_op[p])])
      content((xm, ytop + 0.3), anchor: "center", text(size: 7.6pt)[内存顺序 (<#_op[m])])
      content((x2, ytop + 0.3), anchor: "center", text(size: 7.6pt)[核 C2 的程序顺序 (<#_op[p])])
    }
    let y = y0
    for (side, lab) in rows {
      if side == "L" {
        content((3.35, y + 0.25), anchor: "center", text(size: 7.2pt)[#raw(lab)])
        line((x1 + 0.06, y), (xm - 0.08, y), mark: (end: "stealth"), stroke: (paint: luma(50), thickness: 0.5pt, dash: "dashed"))
      } else {
        content((9.25, y + 0.25), anchor: "center", text(size: 7.2pt)[#raw(lab)])
        line((x2 - 0.06, y), (xm + 0.08, y), mark: (end: "stealth"), stroke: (paint: luma(50), thickness: 0.5pt, dash: "dashed"))
      }
      y -= dy
    }
    if outcome != none {
      content((9.25, 0.82), anchor: "center", text(size: 7.6pt)[结果：#outcome])
    }
    if note != none {
      content((9.25, 0.36), anchor: "center", text(size: 7.6pt, note))
    }
  })
}


= 全存储顺序与 x86 内存模型

一种被广泛实现的内存一致性模型是全存储顺序（total store order，TSO）。TSO 最早由 SPARC 引入，而且更重要的是，它似乎与广泛使用的 x86 体系结构的内存一致性模型相符。RISC-V 也支持 TSO 扩展 RVTSO，部分原因是为了帮助移植原本为 x86 或 SPARC 体系结构编写的代码。本章沿用上一章关于顺序一致性的类似模式来介绍这一重要的一致性模型。我们首先引出 TSO/x86 的动机（第 4.1 节），部分通过指出 SC 的局限；然后从直观层面介绍 TSO/x86（第 4.2 节），再给出更形式化的描述（第 4.3 节）；随后解释系统如何实现 TSO/x86，包括原子指令以及用于强制指令间顺序的指令（第 4.4 节）。最后讨论进一步学习 TSO/x86 的其他资源（第 4.5 节），并比较 TSO/x86 与 SC（第 4.6 节）。

== TSO/x86 的动机

处理器核长期以来使用写（存储）缓冲区暂存已提交（退休）的存储，直到内存系统的其余部分能够处理这些存储。存储在提交时进入写缓冲区，在待写入块以读写一致性状态位于缓存中时离开写缓冲区。值得注意的是，存储在缓存尚未获得待写入块的读写一致性权限之前就可以进入写缓冲区；因此写缓冲区隐藏了服务存储缺失的延迟。由于存储很常见，能够避免在大多数存储上停顿是一项重要收益。此外，不让核停顿似乎也是合理的，因为核并不需要任何东西——存储旨在更新内存，而不是核状态。

对于单核处理器，可以通过确保对地址 A 的加载返回对 A 最近一次存储的值（即使有一个或多个对 A 的存储在写缓冲区中），使写缓冲区在体系结构上不可见。这通常通过把对 A 最近一次存储的值绕过（bypass）给来自 A 的加载来实现（其中“最近”由程序顺序决定），或者在写缓冲区中存在对 A 的存储时停顿对 A 的加载。

在构建多核处理器时，很自然地会使用多个核，每个核都有自己的旁路写缓冲区，并假定写缓冲区继续在体系结构上不可见。

#tab([4.1], [r1 和 r2 能否同时被置为 0？])[
  #table(
    columns: 3, align: (left, left, left), stroke: 0.5pt + luma(120), inset: 5pt,
    [*核 C1*], [*核 C2*], [*说明*],
    [#raw("S1: x = NEW;")], [#raw("S2: y = NEW;")], [#raw("/* 初始时 x = 0 且 y = 0 */")],
    [#raw("L1: r1 = y;")], [#raw("L2: r2 = x;")], [],
  )
]

这个假定是错的。考虑表 4.1 中的示例代码（与上一章表 3.3 相同）。假定有一个顺序核的多核处理器，每个核有一个单项写缓冲区，并按如下序列执行代码：

- 核 C1 执行存储 S1，但把新存入的 NEW 值缓存在其写缓冲区中。
- 同样，核 C2 执行存储 S2，并把新存入的 NEW 值保存在其写缓冲区中。
- 接着，两个核执行各自的加载 L1 和 L2，得到旧值 0。
- 最后，两个核的写缓冲区用新存入的 NEW 值更新内存。

最终结果是 $(r_1, r_2) = (0, 0)$。如上一章所见，这是 SC 所禁止的执行结果。没有写缓冲区时，硬件是 SC 的；有了写缓冲区，硬件就不再是 SC 的，这使得写缓冲区在多核处理器中在体系结构上可见。

对写缓冲区可见的一种应对是关闭它们，但厂商由于潜在的性能影响一直不愿这样做。另一种选择是使用激进的推测式 SC 实现，使写缓冲区重新变得不可见，但这样做会增加复杂性，并可能在检测违规和处理推测错误时浪费功耗。

SPARC 以及后来 x86 选择的方案是放弃 SC，转用一种允许在每个核直接使用先进先出（FIFO）写缓冲区的内存一致性模型。新模型 TSO 允许结果“$(r_1, r_2) = (0, 0)$”。这个模型让一些人感到惊讶，但事实证明，它对大多数编程习语的表现与 SC 相似，并且在所有情况下都有良好定义。

== TSO/x86 的基本思想

随着执行推进，SC 要求每个核对连续操作的四种组合都保持其加载和存储的程序顺序：

- 加载 → 加载
- 加载 → 存储
- 存储 → 存储
- 存储 → 加载（SC 包含，TSO 省略）

TSO 包含前三个约束，但不包含第四个。这一省略对大多数程序没有影响。表 4.2 重复了上一章表 3.1 的示例程序。在这种情况下，TSO 允许与 SC 相同的执行，因为 TSO 保持核 C1 两个存储的顺序以及核 C2 两个（或更多）加载的顺序。图 4.1（与上一章图 3.2 相同）展示了该程序的执行。

#tab([4.2], [r2 是否总是应被置为 NEW？])[
  #table(
    columns: 3, align: (left, left, left), stroke: 0.5pt + luma(120), inset: 5pt,
    [*核 C1*], [*核 C2*], [*说明*],
    [#raw("S1: Store data = NEW;")], [], [#raw("/* 初始时 data = 0 且 flag ≠ SET */")],
    [#raw("S2: Store flag = SET;")], [#raw("L1: Load r1 = flag")], [#raw("/* L1 与 B1 可重复多次 */")],
    [], [#raw("B1: if (r1 ≠ SET) goto L1;")], [],
    [], [#raw("L2: Load r2 = data;")], [],
  )
]

#fig([4.1], [表 4.2 程序的一次 TSO 执行。])[
  #_tso_exec(
    (
      ("R", "L1: r1 = flag; /* 0 */"),
      ("L", "S1: data = NEW; /* NEW */"),
      ("R", "L1: r1 = flag; /* 0 */"),
      ("R", "L1: r1 = flag; /* 0 */"),
      ("L", "S2: flag = SET; /* SET */"),
      ("R", "L1: r1 = flag; /* SET */"),
      ("R", "L2: r2 = data; /* NEW */"),
    ),
    header: true, y0: 7.0, dy: 0.92,
  )
]

更一般地，对于以下常见编程习语，TSO 的表现与 SC 相同：

- C1 对内存位置 $D_1, ..., D_n$（通常是数据）执行加载和存储；
- C1 对 F（通常是同步标志）执行存储，以表明上述工作完成；
- C2 从 F 加载以观察上述工作完成（有时先自旋，且通常使用 RMW 指令）；
- C2 对内存位置 $D_1, ..., D_n$ 中的部分或全部执行加载和存储。

不过，TSO 允许某些非 SC 执行。在 TSO 下，表 4.1 的程序（重复上一章表 3.3）允许图 4.2 所示的全部四种结果。在 SC 下，只有前三种是合法结果（如上一章图 3.3 所示）。图 4.2(d) 中的执行说明了符合 TSO 但违反 SC 的执行：它没有遵守第四个约束（即存储 → 加载）。省略第四个约束允许每个核使用写缓冲区。注意，第三个约束意味着写缓冲区必须是 FIFO（例如不能是合并式的），才能保持存储—存储顺序。

程序员（或编译器）可以通过在核 C1 的 S1 与 L1 之间、以及在核 C2 的 S2 与 L2 之间插入 FENCE 指令，阻止图 4.2(d) 中的执行。在核 Ci 上执行 FENCE 确保 Ci 在 FENCE 之前（按程序顺序）的内存操作被放入内存顺序中，排在 Ci 在 FENCE 之后的内存操作之前。使用 TSO 的程序员很少使用 FENCE（又称内存屏障），因为 TSO 对大多数程序“做了正确的事”。尽管如此，FENCE 对下一章讨论的宽松模型仍扮演重要角色。

TSO 确实允许一些不直观的执行结果。表 4.3 给出了表 4.1 程序的一个修改版本，其中核 C1 和 C2 分别对 x 和 y 做本地副本。许多程序员可能会认为：如果 r2 和 r4 都等于 0，那么 r1 和 r3 也应当是 0，因为存储 S1 和 S2 必须被插入内存顺序中加载 L2 和 L4 之后。然而，图 4.3 展示了一次执行，其中 r1 和 r3 从各自核的写缓冲区旁路得到了值 NEW。事实上，为保持单线程顺序语义，每个核都必须按程序顺序看到自己存储的效果，即使该存储尚未被其他核观察到。因此，在所有 TSO 执行中，本地副本 r1 和 r3 将始终被置为 NEW 值。

#tab([4.3], [r1 或 r3 能否被置为 0？])[
  #table(
    columns: 3, align: (left, left, left), stroke: 0.5pt + luma(120), inset: 5pt,
    [*核 C1*], [*核 C2*], [*说明*],
    [#raw("S1: x = NEW;")], [#raw("S2: y = NEW;")], [#raw("/* 初始时 x = 0 且 y = 0 */")],
    [#raw("L1: r1 = x;")], [#raw("L3: r3 = y;")], [],
    [#raw("L2: r2 = y;")], [#raw("L4: r4 = x;")], [#raw("/* 假定 r2 = 0 且 r4 = 0 */")],
  )
]

== 一点 TSO/x86 的形式化

本节更精确地定义 TSO，其定义只对第 3.5 节的 SC 定义作三处修改。

// 图 4.2 由四个面板组成，允许在面板之间分页，但面板与其小标题、图注保持同页
#block(width: 100%, breakable: true, above: 1.05em, below: 1.05em)[
  #set par(first-line-indent: 0em, justify: false)
  #align(center)[
    #block(breakable: false)[
      #_tso_exec(
        (
          ("L", "S1: x = NEW; /* NEW */"),
          ("R", "S2: y = NEW; /* NEW */"),
          ("L", "L1: r1 = y; /* NEW */"),
          ("R", "L2: r2 = x; /* NEW */"),
        ),
        outcome: $(r_1, r_2) = ("NEW", "NEW")$, header: true,
      )
      #v(0.15em)
      #text(size: 8.5pt)[(a) TSO 与 SC 执行 1]
    ]
    #v(0.5em)
    #block(breakable: false)[
      #_tso_exec(
        (
          ("L", "S1: x = NEW; /* NEW */"),
          ("L", "L1: r1 = y; /* 0 */"),
          ("R", "S2: y = NEW; /* NEW */"),
          ("R", "L2: r2 = x; /* NEW */"),
        ),
        outcome: $(r_1, r_2) = (0, "NEW")$,
      )
      #v(0.15em)
      #text(size: 8.5pt)[(b) TSO 与 SC 执行 2]
    ]
    #v(0.5em)
    #block(breakable: false)[
      #_tso_exec(
        (
          ("R", "S2: y = NEW; /* NEW */"),
          ("R", "L2: r2 = x; /* 0 */"),
          ("L", "S1: x = NEW; /* NEW */"),
          ("L", "L1: r1 = y; /* NEW */"),
        ),
        outcome: $(r_1, r_2) = ("NEW", 0)$,
      )
      #v(0.15em)
      #text(size: 8.5pt)[(c) TSO 与 SC 执行 3]
    ]
    #v(0.5em)
    #block(breakable: false)[
      #canvas({
        import draw: *
        let x1 = 0.45
        let xm = 6.3
        let x2 = 12.15
        // 三条竖线
        line((x1, 4.55), (x1, 0.15), mark: (end: "stealth"), stroke: 0.5pt)
        line((xm, 4.55), (xm, 0.15), mark: (end: "stealth"), stroke: 1.0pt)
        line((x2, 4.55), (x2, 0.15), mark: (end: "stealth"), stroke: 0.5pt)
        // S1/L1：左侧存储被延迟到加载之后进入内存顺序（TSO 允许存储→加载重排）
        let dash4 = (paint: luma(50), thickness: 0.5pt, dash: "dashed")
        content((3.35, 4.4), anchor: "center", text(size: 7.2pt)[#raw("S1: x = NEW; /* NEW */")])
        line((x1 + 0.06, 4.05), (4.7, 4.05), (xm - 0.08, 1.7), mark: (end: "stealth"), stroke: dash4)
        content((3.35, 3.52), anchor: "center", text(size: 7.2pt)[#raw("L1: r1 = y; /* 0 */")])
        line((x1 + 0.06, 3.2), (xm - 0.08, 3.2), mark: (end: "stealth"), stroke: dash4)
        // S2/L2：右侧同理
        content((9.25, 4.4), anchor: "center", text(size: 7.2pt)[#raw("S2: y = NEW; /* NEW */")])
        line((x2 - 0.06, 4.05), (7.9, 4.05), (xm + 0.08, 1.5), mark: (end: "stealth"), stroke: dash4)
        content((9.25, 3.22), anchor: "center", text(size: 7.2pt)[#raw("L2: r2 = x; /* 0 */")])
        line((x2 - 0.06, 2.9), (xm + 0.08, 2.9), mark: (end: "stealth"), stroke: dash4)
        // 结果
        content((9.25, 0.82), anchor: "center", text(size: 7.6pt)[结果：$(r_1, r_2) = (0, 0)$])
      })
      #v(0.15em)
      #text(size: 8.5pt)[(d) TSO 执行，但不是 SC 执行]
      #v(0.25em)
      #align(center)[
        #block(width: 92%)[
          #set par(first-line-indent: 0em, justify: false, leading: 0.6em)
          #text(size: 9pt)[#text(weight: "bold")[图 4.2]：表 4.1 程序的四种备选 TSO 执行。]
        ]
      ]
    ]
  ]
]

#fig([4.3], [表 4.3 程序的一次 TSO 执行（带“旁路”）。])[
  #canvas({
    import draw: *
    let x1 = 0.45
    let xm = 6.3
    let x2 = 12.15
    // 三条竖线与表头
    line((x1, 4.75), (x1, 0.15), mark: (end: "stealth"), stroke: 0.5pt)
    line((xm, 4.75), (xm, 0.15), mark: (end: "stealth"), stroke: 1.0pt)
    line((x2, 4.75), (x2, 0.15), mark: (end: "stealth"), stroke: 0.5pt)
    let dash43 = (paint: luma(50), thickness: 0.5pt, dash: "dashed")
    content((x1, 5.05), anchor: "center", text(size: 7.6pt)[核 C1 的程序顺序 (<#_op[p])])
    content((xm, 5.05), anchor: "center", text(size: 7.6pt)[内存顺序 (<#_op[m])])
    content((x2, 5.05), anchor: "center", text(size: 7.6pt)[核 C2 的程序顺序 (<#_op[p])])
    // 左侧：S1 被延迟；L1/L2 直接进入内存顺序
    content((3.35, 4.4), anchor: "center", text(size: 7.2pt)[#raw("S1: x = NEW; /* NEW */")])
    line((x1 + 0.06, 4.15), (4.55, 4.15), (xm - 0.08, 2.2), mark: (end: "stealth"), stroke: dash43)
    content((3.12, 3.57), anchor: "center", text(size: 7.2pt)[#raw("L1: r1 = x; /* NEW */")])
    line((x1 + 0.06, 3.32), (xm - 0.08, 3.32), mark: (end: "stealth"), stroke: dash43)
    content((3.35, 2.77), anchor: "center", text(size: 7.2pt)[#raw("L2: r2 = y; /* 0 */")])
    line((x1 + 0.06, 2.52), (xm - 0.08, 2.52), mark: (end: "stealth"), stroke: dash43)
    // 右侧：S2 被延迟；L3/L4 直接进入内存顺序
    content((9.25, 4.4), anchor: "center", text(size: 7.2pt)[#raw("S2: y = NEW; /* NEW */")])
    line((x2 - 0.06, 4.15), (8.05, 4.15), (xm + 0.08, 2.25), mark: (end: "stealth"), stroke: dash43)
    content((9.62, 3.37), anchor: "center", text(size: 7.2pt)[#raw("L3: r3 = y; /* NEW */")])
    line((x2 - 0.06, 3.12), (xm + 0.08, 3.12), mark: (end: "stealth"), stroke: dash43)
    content((9.5, 2.57), anchor: "center", text(size: 7.2pt)[#raw("L4: r4 = x; /* 0 */")])
    line((x2 - 0.06, 2.32), (xm + 0.08, 2.32), mark: (end: "stealth"), stroke: dash43)
    // 写缓冲区旁路点（位于被延迟的存储斜线与另一行加载线的交点）与标注
    circle((5.26, 3.32), radius: 0.08, fill: black, stroke: none)
    content((5.62, 3.62), anchor: "center", text(size: 7pt)[旁路])
    circle((7.14, 3.12), radius: 0.08, fill: black, stroke: none)
    content((6.72, 3.42), anchor: "center", text(size: 7pt)[旁路])
    // 结果
    content((9.25, 0.95), anchor: "center", text(size: 7.6pt)[结果：$(r_2, r_4) = (0, 0)$])
    content((9.25, 0.5), anchor: "center", text(size: 7.6pt)[且 $(r_1, r_3) = ("NEW", "NEW")$])
  })
]

一次 TSO 执行要求如下。

+ 所有核把自己的加载和存储插入内存顺序 $<_(italic(m))$ 时尊重其程序顺序，无论它们针对相同还是不同地址（即 $a = b$ 或 $a != b$）。共有四种情形：
  - 若 $L(a) <_(italic(p)) L(b)$，则 $L(a) <_(italic(m)) L(b)$（加载 → 加载）；
  - 若 $L(a) <_(italic(p)) S(b)$，则 $L(a) <_(italic(m)) S(b)$（加载 → 存储）；
  - 若 $S(a) <_(italic(p)) S(b)$，则 $S(a) <_(italic(m)) S(b)$（存储 → 存储）；
  - *若 $S(a) <_(italic(p)) L(b)$，则 $S(a) <_(italic(m)) L(b)$（存储 → 加载）*（修改 1：启用 FIFO 写缓冲区）。

+ 每次加载从它之前对同一地址的最后一次存储取得值：
  - $"L(a) 的值" = "MAX"_(<_(italic(m))) { S(a) | S(a) <_(italic(m)) L(a) }$（修改 2：需要旁路）
  - $"L(a) 的值" = "MAX"_(<_(italic(m))) { S(a) | S(a) <_(italic(m)) L(a) "或" S(a) <_(italic(p)) L(a) }$

  最后这个令人费神的等式是说：加载的值，是对同一地址的、满足 (a) 在内存顺序中位于它之前或 (b) 在程序顺序中位于它之前（但可能在内存顺序中位于它之后）的最后一次存储的值，其中选项 (b) 优先（即写缓冲区旁路覆盖内存系统的其余部分）。

+ 第 (1) 部分必须扩充以定义 FENCE（修改 3：FENCE 排定一切顺序）：
  - 若 $L(a) <_(italic(p)) "FENCE"$，则 $L(a) <_(italic(m)) "FENCE"$（加载 → FENCE）；
  - 若 $S(a) <_(italic(p)) "FENCE"$，则 $S(a) <_(italic(m)) "FENCE"$（存储 → FENCE）；
  - 若 $"FENCE" <_(italic(p)) "FENCE"$，则 $"FENCE" <_(italic(m)) "FENCE"$（FENCE → FENCE）；
  - 若 $"FENCE" <_(italic(p)) L(a)$，则 $"FENCE" <_(italic(m)) L(a)$（FENCE → 加载）；
  - 若 $"FENCE" <_(italic(p)) S(a)$，则 $"FENCE" <_(italic(m)) S(a)$（FENCE → 存储）。

由于 TSO 已经要求除存储 → 加载之外的所有顺序，也可以把 TSO 的 FENCE 定义为只排序：

- 若 $S(a) <_(italic(p)) "FENCE"$，则 $S(a) <_(italic(m)) "FENCE"$（存储 → FENCE）；
- 若 $"FENCE" <_(italic(p)) L(a)$，则 $"FENCE" <_(italic(m)) L(a)$（FENCE → 加载）。

我们选择让 TSO 的 FENCE 冗余地排定一切顺序，因为这样做无害，而且使它们与下一章为更宽松模型定义的 FENCE 相似。

表 4.4 总结了 TSO 的顺序规则。该表与 SC 的类似表（表 3.4）有两个重要区别。第一，如果操作 1 是存储而操作 2 是加载，交叉处为“B”而不是“X”；如果这两个操作针对同一地址，则即使它们以违背程序顺序的方式进入内存顺序，加载也必须取得刚刚存储的值。第二，该表包含 FENCE，而 FENCE 在 SC 中并不必要；SC 系统表现得就好像每个操作前后已经有一条 FENCE。

#tab([4.4], [TSO 顺序规则。“X”表示被强制的顺序。“B”表示若两个操作针对同一地址则需要旁路。与 SC 顺序规则不同的项以底色和粗体标出。])[
  #table(
    columns: 5, align: center, stroke: 0.5pt + luma(120), inset: 5pt,
    table.cell(rowspan: 2, fill: luma(222))[\/\ *操作 1*\ /],
    table.cell(colspan: 4, fill: c-accent, text(fill: white, weight: "bold")[操作 2]),
    [*Load*], [*Store*], [*RMW*], [*FENCE*],
    [*Load*], [X], [X], [X], [X],
    [*Store*], table.cell(fill: rgb("#f6d6c8"))[#text(weight: "bold")[B]], [X], [X], [X],
    [*RMW*], [X], [X], [X], [X],
    [*FENCE*], [X], [X], [X], [X],
  )
]

人们普遍认为 x86 内存模型等价于 TSO（针对普通可缓存内存和普通指令），但据我们所知，AMD 和 Intel 都没有保证这一点，也没有发布正式的 x86 内存模型规约。AMD 和 Intel 通过示例和散文公开定义 x86 内存模型，这个过程在 Sewell 等人 [15] 的第 2 节中得到了很好的总结。所有示例都符合 TSO，所有散文似乎也与 TSO 一致。只有公开提供 x86 内存模型的形式化描述，才能证明这种等价性。如果能找到反例，显示存在 TSO 不允许的 x86 执行、x86 不允许的 TSO 执行，或者两者兼有，就可以否定这种等价性。

Sewell 等人 [15] 支持 x86 等价于 TSO 的观点，该工作在 CACM 中有总结，更详细的细节见其他文献 [9, 14]。特别地，作者提出了 x86-TSO 模型。该模型有两种形式，作者证明它们等价。第一种形式提供一个抽象机，它类似于下一节图 4.4(a)，但增加了一把单一的全局锁来建模 x86 的 LOCK 指令。第二种形式是一个带标号的变迁系统。第一种形式使模型易于被实践者理解，而后一种形式便于形式化证明。一方面，x86-TSO 似乎与 x86 规约中的非形式化规则和 litmus 测试一致；另一方面，在若干 AMD 和 Intel 平台上的经验测试并未发现任何违反 x86-TSO 模型的情况（但这并不能证明它们不可能违反）。总之，与 Sewell 等人一样，我们敦促 x86 硬件和软件的创造者采用无歧义且易于理解的 x86-TSO 模型。

#fig([4.4], [两种 TSO 实现。])[
  #set par(first-line-indent: 0em)
  // (a) 使用开关的 TSO 实现
  #align(center)[
    #canvas({
      import draw: *
      // 三个核、写缓冲区与加载/存储箭头
      for (x, lab) in ((1.3, [C1]), (3.7, [C2]), (6.5, [Cn])) {
        circle((x, 4.9), radius: 0.35, fill: white, stroke: 0.5pt + luma(90))
        content((x, 4.9), anchor: "center", text(size: 7.2pt, lab))
        // 加载向上、存储向下
        line((x - 0.12, 3.62), (x - 0.12, 4.5), mark: (end: "stealth"), stroke: 0.5pt)
        line((x + 0.08, 4.5), (x + 0.08, 3.62), mark: (end: "stealth"), stroke: 0.5pt)
        content((x - 0.28, 4.1), anchor: "east", text(size: 6.8pt)[加载])
        // FIFO 写缓冲区
        rect((x + 0.12, 3.82), (x + 0.56, 4.35), fill: white, stroke: 0.5pt + luma(90))
        content((x + 0.68, 4.08), anchor: "west", text(size: 6.8pt)[存储])
      }
      content((5.1, 4.9), anchor: "center", text(size: 8pt)[…])
      // 开关拱形、标签、选择指针与连线
      bezier((0.55, 2.95), (7.25, 2.95), (1.7, 3.38), (6.1, 3.38), stroke: 0.6pt)
      content((3.85, 2.58), anchor: "center", text(size: 7.4pt)[开关])
      circle((3.85, 2.18), radius: 0.06, fill: luma(40), stroke: none)
      line((3.85, 2.18), (4.55, 3.06), mark: (end: "stealth"), stroke: 0.5pt)
      line((3.85, 2.18), (3.85, 1.78), stroke: 0.5pt)
      // 内存
      rect((0.55, 1.1), (7.25, 1.78), fill: white, stroke: 0.6pt + luma(90))
      content((3.9, 1.44), anchor: "center", text(size: 7.6pt)[内存])
      // 右侧说明
      content((8.15, 4.45), anchor: "west", text(size: 7.8pt)[该实现与图 3.4 相同，\ 区别在于每个核 Ci 有一个\ FIFO 写缓冲区，缓存存储\ 直到它们进入内存。])
      // 子图标题
      content((3.9, 0.62), anchor: "center", text(size: 8.5pt)[(a) 使用开关的 TSO 实现])
    })
  ]
  #v(0.5em)
  // (b) 使用缓存一致内存系统的 TSO 实现
  #align(center)[
    #canvas({
      import draw: *
      for (x, lab) in ((1.3, [C1]), (3.7, [C2]), (6.5, [Cn])) {
        circle((x, 4.9), radius: 0.35, fill: white, stroke: 0.5pt + luma(90))
        content((x, 4.9), anchor: "center", text(size: 7.2pt, lab))
        line((x - 0.12, 3.62), (x - 0.12, 4.5), mark: (end: "stealth"), stroke: 0.5pt)
        line((x + 0.08, 4.5), (x + 0.08, 3.62), mark: (end: "stealth"), stroke: 0.5pt)
        content((x - 0.28, 4.1), anchor: "east", text(size: 6.8pt)[加载])
        rect((x + 0.12, 3.82), (x + 0.56, 4.35), fill: white, stroke: 0.5pt + luma(90))
        content((x + 0.68, 4.08), anchor: "west", text(size: 6.8pt)[存储])
      }
      content((5.1, 4.9), anchor: "center", text(size: 8pt)[…])
      // 缓存一致内存系统
      rect((0.55, 1.35), (7.25, 3.52), fill: white, stroke: 0.6pt + luma(90))
      content((3.9, 2.44), anchor: "center", text(size: 7.8pt, align(center)[缓存一致性的\ 内存系统]))
      // 右侧说明
      content((8.15, 3.75), anchor: "west", text(size: 7.8pt)[该 TSO 实现以类似于\ 对 SC 所做的方式，用缓存\ 一致性内存系统替换上方的开关。])
      // 子图标题
      content((3.9, 0.82), anchor: "center", text(size: 8.5pt)[(b) 使用缓存一致性的 TSO 实现])
    })
  ]
]

== 实现 TSO/x86

TSO/x86 的实现方式与 SC 相似，只是增加了每核的 FIFO 写缓冲区。图 4.4(a) 更新了图 3.4 的开关以容纳 TSO，其操作如下：

- 加载和存储按该核的程序顺序 $<_(italic(p))$ 离开每个核。
- 加载要么从写缓冲区旁路一个值，要么像以前一样等待开关。
- 存储进入 FIFO 写缓冲区的尾部；若缓冲区已满，则使核停顿。
- 当开关选择核 Ci 时，它执行下一次加载，或者执行写缓冲区头部的存储。

在第 3.7 节中，我们展示了对于 SC，开关可以替换为缓存一致的内存系统，并论证核可以推测执行和/或多线程化，且非绑定预取可以由核、缓存或软件发起。

如图 4.4(b) 所示，同样论证对 TSO 也成立，只需在每个核与缓存一致内存系统之间插入一个 FIFO 写缓冲区。因此，除写缓冲区之外，先前关于 SC 实现的所有讨论都适用于 TSO，并提供了构建 TSO 实现的方法。此外，当前大多数 TSO 实现似乎只采用上述方式：取一个 SC 实现并插入写缓冲区。

至于写缓冲区，关于推测执行核究竟如何实现它们的文献和产品空间超出了本章范围。例如，微体系结构可以在物理上合并存储队列（未提交存储）与写缓冲区（已提交存储），和/或物理上分离加载队列与存储队列。

最后，多线程给 TSO 带来了一个微妙的写缓冲区问题。TSO 写缓冲区在逻辑上对每个线程上下文（虚拟核）私有。因此，在多线程核上，一个线程上下文绝不应从另一个线程上下文的写缓冲区旁路。这种逻辑分离可以用每线程上下文写缓冲区实现，或者更常见地，使用共享写缓冲区，其表项带有线程上下文标识符标签，仅当标签匹配时才允许旁路。

#keybox([回顾小测验问题 4])[
  在具有多线程核的 TSO 系统中，线程可以绕过写缓冲区中的值，而不管该值是由哪个线程写入的。对还是错？

  *答案：* 错！线程可以旁路自己写入的值，但在该存储被插入内存顺序之前，其他线程看不到该值。
]

=== 实现原子指令

TSO 中原子 RMW 指令的实现问题与 SC 中原子指令的问题类似。关键区别在于 TSO 允许加载越过（即在顺序上排在前面）已经写入写缓冲区的较早存储。对 RMW 的影响是，“写”（即存储）部分可能被写入写缓冲区。

为了理解 TSO 中原子 RMW 的实现，我们把 RMW 看作立即跟随一个存储的加载。

RMW 的加载部分由于 TSO 的顺序规则不能越过较早的加载。初看起来，RMW 的加载部分似乎可以越过写缓冲区中较早的存储，但这并不合法。如果 RMW 的加载部分越过了较早的存储，那么 RMW 的存储部分也必须越过该较早的存储，因为 RMW 是一个原子对。但由于 TSO 中存储不允许彼此越过，RMW 的加载部分也不能越过较早的存储。

这些对 RMW 的顺序约束会影响实现。由于 RMW 的加载部分只有等较早的存储被排定顺序（即离开写缓冲区）之后才能执行，原子 RMW 实际上会在执行其加载部分之前排空写缓冲区。此外，为确保存储部分能紧接着排在加载部分之后，加载部分需要读写一致性权限，而不仅仅是普通加载所需的读权限。最后，为保证 RMW 的原子性，缓存控制器在加载与存储之间不得放弃该块的一致性权限。

RMW 的更优化实现是可能的。例如，只要满足以下条件，就不必排空写缓冲区：(a) 写缓冲区中已有的每个表项在缓存中都有读写权限，并保持该读写权限直到 RMW 提交；(b) 核执行 MIPS R10000 风格的加载推测检查（第 3.8 节）。在逻辑上，所有较早的存储和加载随后会作为一个单元（有时称为“块”）在 RMW 之前立即提交。

=== 实现 FENCE

支持 TSO 的系统不提供存储与后续（按程序顺序）加载之间的顺序，尽管它们要求该加载取得较早存储的值。在程序员希望这些指令有序的情形中，程序员必须通过在存储与后续加载之间放置 FENCE 指令来显式指定该顺序。FENCE 的语义规定：程序顺序中位于 FENCE 之前的所有指令必须排在程序顺序中位于 FENCE 之后的所有指令之前。因此，对于支持 TSO 的系统，FENCE 禁止加载越过较早的存储。在表 4.5 中，我们重新审视表 4.1 的例子，但添加了两条先前没有的 FENCE 指令。没有这些 FENCE，两个加载（L1 与 L2）会越过两个存储（S1 与 S2），导致 r1 和 r2 都被置为零的执行。添加的 FENCE 禁止这种重排，从而禁止该执行。

因为 TSO 只允许一种重排，FENCE 相当少见，FENCE 指令的实现也不那么关键。一种简单的实现——例如在执行 FENCE 时排空写缓冲区，并且在较早的 FENCE 提交之前不允许后续加载执行——可能提供可接受的性能。

然而，对于允许多得多的重排的一致性模型（下一章讨论），FENCE 指令更频繁，其实现可能对性能产生重大影响。

#tab([4.5], [r1 和 r2 能否同时被置为 0？])[
  #table(
    columns: 3, align: (left, left, left), stroke: 0.5pt + luma(120), inset: 5pt,
    [*核 C1*], [*核 C2*], [*说明*],
    [#raw("S1: x = NEW;")], [#raw("S2: y = NEW;")], [#raw("/* 初始时 x = 0 且 y = 0 */")],
    [FENCE], [FENCE], [],
    [#raw("L1: r1 = y;")], [#raw("L2: r2 = x;")], [],
  )
]

#keybox([边栏：非推测 TSO 优化])[
  *非推测 TSO 重排序。* 已有论文表明，利用一致性延迟，加载 [11, 12] 和存储 [13] 都可以非推测地重排，同时仍实现 TSO。如前所述，关键挑战是确保这些延迟不会导致循环依赖进而引起死锁，上述所有论文都解决了这一点。

  *无需排空写缓冲区的 RMW。* 第 4.4.1 节展示了如何利用推测把写缓冲区排空移出关键路径。Rajaram 等人 [10] 证明，如果重新定义 RMW 的原子性语义，则非推测地也能达到同样效果。回想我们先前要求 RMW 原子，是规定 RMW 的读和写操作必须在 TSO 全局内存顺序中连续出现。考虑如下放宽：只要对与 RMW 相同地址的写不出现在全局内存顺序中该 RMW 的读与写之间，就认为 RMW 是原子的。注意，这种放宽的定义符合 RMW 的直观定义，并且足以在同步场景中使用它们。同时，它允许一种 RMW 实现：RMW 的加载部分可以越过写缓冲区中较早的存储，而不需要 MIPS R10000 风格的加载推测检查。不过，确保 RMW 原子性需要在写缓冲区排空之前进行一致性延迟，这带来死锁风险。Rajaram 等人 [10] 展示了如何避免死锁。

  *越过 FENCE 的重排序。* 已有若干论文提出优化的 FENCE 实现 [3, 4, 6, 8]，允许位于 FENCE 之后的内存操作在位于 FENCE 之前的操作之前非推测地退休。这些技术使用一致性延迟、前驱串行化，或二者的结合。
]

== 关于 TSO 的进一步阅读

Collier [2] 刻画了其他内存一致性模型（包括 IBM System/370 的模型）：每个核有完整的内存副本，其加载从本地副本读取，其写按照定义该模型的一些限制更新所有副本。如果用这种模型定义 TSO，则每次存储会立即写入自己核的内存副本，然后可能稍后同时更新所有其他内存副本。

Goodman [7] 公开讨论了处理器一致性（processor consistency，PC）的思想：一个核的存储按顺序到达其他核，但不必在同一“时刻”到达其他核。Gharachorloo 等人 [5] 更精确地定义了 PC。TSO 和 x86-TSO 是 PC 的特例：其中每个核立即看到自己的存储，并且当任何其他核看到一个存储时，所有其他核都看到它。该性质在下一章（第 5.5 节）中称为*写原子性*。

据我们所知，TSO 最早由 Sindhu 等人 [16] 正式定义。如第 4.3 节所讨论，Sewell 等人 [9, 14, 15] 提出并形式化了 x86-TSO 模型，它似乎与 AMD 和 Intel 的 x86 文档及当前实现一致。

== 比较 SC 与 TSO

既然我们已经看到两种内存一致性模型，就可以对它们进行比较。SC、TSO 等之间关系如何？

- *执行：* SC 执行是 TSO 执行的真正子集；所有 SC 执行都是 TSO 执行，而某些 TSO 执行是 SC 执行，某些不是。见图 4.5(a) 的维恩图。
- *实现：* 实现遵循同样的规则：SC 实现是 TSO 实现的真正子集。见图 4.5(b)，它与图 4.5(a) 相同。

更一般地，如果所有 X 执行也都是 Y 执行，但反之不成立，则称内存一致性模型 Y 严格比内存一致性模型 X 更宽松（更弱）。若 Y 比 X 更宽松，则所有 X 实现也都是 Y 实现。两种内存一致性模型也可能不可比，因为二者都允许对方所禁止的执行。

如图 4.5 所示，TSO 比 SC 更宽松，但比不可比的模型 MC1 和 MC2 更严格。在下一章中，我们将看到 MC1 和 MC2 的候选者，包括 IBM Power 内存一致性模型的案例研究。

#fig([4.5], [比较内存一致性模型。])[
  #set par(first-line-indent: 0em)
  // 维恩图几何按原书比例：全集框 5.4×4.3，两模型大圆大幅相交，
  // TSO 圆位于交集上部、SC 圆内切于 TSO 顶部。
  #let _venn() = canvas({
    import draw: *
    rect((0.0, 0.0), (5.4, 4.3), fill: none, stroke: 0.5pt + luma(120))
    circle((2.61, 2.20), radius: 1.51, stroke: 0.5pt)
    circle((3.35, 2.20), radius: 1.51, stroke: 0.5pt)
    circle((3.02, 2.63), radius: 0.946, stroke: 0.5pt)
    circle((3.02, 3.25), radius: 0.443, stroke: 0.5pt)
    content((1.42, 2.20), anchor: "center", text(size: 7.6pt)[MC1])
    content((4.52, 2.20), anchor: "center", text(size: 7.6pt)[MC2])
    content((3.02, 3.25), anchor: "center", text(size: 7.2pt)[SC])
    content((3.02, 2.28), anchor: "center", text(size: 7.4pt)[TSO])
    content((2.97, 0.95), anchor: "center", text(size: 7.6pt)[ALL])
  })
  #align(center)[
    #grid(
      columns: 2, column-gutter: 1cm,
      {
        _venn()
        [#align(center, text(size: 8.5pt)[(a) 执行])]
      },
      {
        _venn()
        [#align(center, text(size: 8.5pt)[(b) 实现（与 (a) 相同）])]
      },
    )
  ]
]

#keybox([什么是好的内存一致性模型？])[
  一个好的内存一致性模型应当具备 Sarita Adve 的 3P [1]，再加上我们的第四个 P：

  - *可编程性（Programmability）：* 好的模型应当使编写多线程程序（相对）容易。模型应当对大多数用户（即使是没有读过细节的用户）都直观。它应当精确，以便专家能够拓展允许行为的边界。
  - *性能（Performance）：* 好的模型应当促进在合理功耗、成本等条件下实现高性能。它应当为实现者提供广泛的选项余地。
  - *可移植性（Portability）：* 好的模型应当被广泛采用，或者至少提供向后兼容性，或具备在模型之间转换的能力。
  - *精确性（Precision）：* 好的模型应当被精确定义，通常用数学。自然语言过于含混，无法让专家拓展允许行为的边界。

  *SC 与 TSO 有多好？* 用这 4P 来衡量：

  - *可编程性：* SC 最直观。TSO 接近 SC，因为它对常见编程习语表现得像 SC。不过，微妙的非 SC 执行仍可能给程序员和工具作者带来麻烦。
  - *性能：* 对于简单核，TSO 可以提供比 SC 更好的性能，但通过推测可以缩小差距。
  - *可移植性：* SC 被广泛理解，而 TSO 被广泛采用。
  - *精确性：* SC 和 TSO 都有形式化定义。

  底线是：SC 和 TSO 相当接近，尤其是与下一章讨论的更复杂、更宽松的内存一致性模型相比。
]

#heading(level: 2, numbering: none)[参考文献]

#refs-list[
[1] S. V. Adve. *Designing memory consistency models for shared-memory multiprocessors.* Ph.D. thesis, Computer Sciences Department, University of Wisconsin–Madison, November 1993.

[2] W. W. Collier. *Reasoning About Parallel Architectures.* Prentice-Hall, Inc., 1990.

[3] Y. Duan, A. Muzahid, and J. Torrellas. WeeFence: Toward making fences free in TSO. In *The 40th Annual International Symposium on Computer Architecture*, 2013. DOI: 10.1145/2485922.2485941.

[4] Y. Duan, N. Honarmand, and J. Torrellas. Asymmetric memory fences: Optimizing both performance and implementability. In *Proc. of the 20th International Conference on Architectural Support for Programming Languages and Operating Systems*, 2015. DOI: 10.1145/2694344.2694388.

[5] K. Gharachorloo, D. Lenoski, J. Laudon, P. Gibbons, A. Gupta, and J. Hennessy. Memory consistency and event ordering in scalable shared-memory. In *Proc. of the 17th Annual International Symposium on Computer Architecture*, pp. 15–26, May 1990. DOI: 10.1109/isca.1990.134503.

[6] K. Gharachorloo, M. Sharma, S. Steely, and S. Van Doren. Architecture and design of AlphaServer GS320. In *Proc. of the 9th International Conference on Architectural Support for Programming Languages and Operating Systems*, 2000. DOI: 10.1145/378993.378997.

[7] J. R. Goodman. Cache consistency and sequential consistency. Technical Report 1006, Computer Sciences Department, University of Wisconsin–Madison, February 1991.

[8] C. Lin, V. Nagarajan, and R. Gupta. Efficient sequential consistency using conditional fences. In *19th International Conference on Parallel Architectures and Compilation Techniques*, 2010. DOI: 10.1145/1854273.1854312.

[9] S. Owens, S. Sarkar, and P. Sewell. A better x86 memory model: x86-TSO. In *Proc. of the Conference on Theorem Proving in Higher Order Logics*, 2009. DOI: 10.1007/978-3-642-03359-9_27.

[10] B. Rajaram, V. Nagarajan, S. Sarkar, and M. Elver. Fast RMWs for TSO: Semantics and implementation. In *Proc. of ACM SIGPLAN Conference on Programming Language Design and Implementation*, 2013. DOI: 10.1145/2491956.2462196.

[11] A. Ros, T. E. Carlson, M. Alipour, and S. Kaxiras. Non-speculative load-load reordering in TSO. In *Proc. of the 44th Annual International Symposium on Computer Architecture*, 2017. DOI: 10.1145/3079856.3080220.

[12] A. Ros and S. Kaxiras. The superfluous load queue. In *51st Annual IEEE/ACM International Symposium on Microarchitecture*, 2018. DOI: 10.1109/micro.2018.00017.

[13] A. Ros and S. Kaxiras. Non-speculative store coalescing in total store order. In *45th ACM/IEEE Annual International Symposium on Computer Architecture*, 2018. DOI: 10.1109/isca.2018.00028.

[14] S. Sarkar, P. Sewell, F. Z. Nardelli, S. Owens, T. Ridge, T. Braibant, M. O. Myreen, and J. Alglave. The semantics of x86-CC multiprocessor machine code. In *Proc. of the 36th Annual ACM SIGPLAN-SIGACT Symposium on Principles of Programming Languages*, pp. 379–391, 2009. DOI: 10.1145/1480881.1480929.

[15] P. Sewell, S. Sarkar, S. Owens, F. Z. Nardelli, and M. O. Myreen. x86-TSO: A rigorous and usable programmer’s model for x86 multiprocessors. *Communications of the ACM*, July 2010. DOI: 10.1145/1785414.1785443.

[16] P. Sindhu, J.-M. Frailong, and M. Ceklov. Formal specification of memory models. Technical Report CSL-91–11, Xerox Palo Alto Research Center, December 1991. DOI: 10.1007/978-1-4615-3604-8_2.
]
