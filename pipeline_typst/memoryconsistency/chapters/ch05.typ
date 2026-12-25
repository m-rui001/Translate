#import "../style.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

// 程序顺序/内存顺序记号的统一下标写法
#let _op(s) = text(size: 6pt, baseline: -0.3em, style: "italic", s)

// 表格统一使用小字号（与原书排版一致）
#show table: set text(size: 8.4pt)

= 宽松内存一致性

前两章探讨了顺序一致性（SC）与全存储顺序（TSO）这两种内存一致性模型。这两章把 SC 呈现为直观的模型，把 TSO 呈现为被广泛实现（例如在 x86 中）的模型。二者有时都称为*强*模型，因为每个模型的全局内存顺序通常尊重（保持）每线程的程序顺序。回想 SC 对同一线程的两个内存操作保持全部四种加载/存储组合的顺序（加载 → 加载、加载 → 存储、存储 → 存储、存储 → 加载），而 TSO 保持前三种顺序，但不保持存储 → 加载顺序。

本章考察更宽松（弱）的内存一致性模型，它们只求保持程序员“需要”的顺序。这种方法的主要好处是：强制更少的顺序约束可以允许更多硬件和软件（编译器与运行时系统）优化，从而有助于获得更高性能。主要缺点是：宽松模型必须形式化“何时需要”顺序，并提供机制让程序员或底层软件把这种顺序要求传达给实现；此外，厂商未能就单一宽松模型达成一致，损害了可移植性。

对宽松一致性模型的完整探讨超出了本章范围。本章是一篇引论，旨在提供基本直觉，并帮助读者意识到对这些模型的简单理解有其局限。具体而言，我们给出宽松模型的动机（第 5.1 节），介绍并形式化一个示例宽松一致性模型 XC（第 5.2 节），讨论 XC 的实现（包括原子指令和用于强制顺序的指令，第 5.3 节），引入面向无数据竞争程序的顺序一致性（第 5.4 节），介绍其他宽松模型概念（第 5.5 节），给出 RISC-V 与 IBM Power 内存模型案例研究（第 5.6 节），指出进一步阅读和其他商业模型（第 5.7 节），比较各模型（第 5.8 节），并触及高级语言内存模型（第 5.9 节）。

== 动机

我们很快会看到，掌握宽松一致性模型可能比理解 SC 和 TSO 更具挑战性。这些缺点引出一个问题：究竟为什么要费心使用宽松模型？本节先展示程序员并不关心指令顺序的一些常见情形（第 5.1.1 节），再讨论在不强制不必要顺序时可以利用的一些优化（第 5.1.2 节）。

=== 重排内存操作的机会

考虑表 5.1 描绘的例子。大多数程序员会期望 r2 总是取得值 NEW，因为 S1 在 S3 之前，而 S3 在加载到值 SET 的动态 L1 实例之前，后者又在 L2 之前。可以记作：

- S1 → S3 → L1 加载 SET → L2。

类似地，大多数程序员会期望 r3 总是取得值 NEW，因为：

- S2 → S3 → L1 加载 SET → L3。

除了上面这两个期望的顺序之外，SC 和 TSO 还要求顺序 S1 → S2 和 L2 → L3。保持这些额外顺序可能限制有助于性能的实现优化，但程序正确运行并不需要这些额外顺序。

表 5.2 描绘了两个使用同一锁的临界区之间交接的更一般情形。假定硬件支持锁获取（例如用 test-and-set 执行读-改-写并循环直到成功）和锁释放（例如存储值 0）。设核 C1 获得锁，执行临界区 1（其中加载 L1i 与存储 S1j 任意交错），然后释放锁。类似地，设核 C2 执行临界区 2，其中包括加载 L2i 与存储 S2j 的任意交错。

从临界区 1 到临界区 2 的正确交接依赖于这些操作的顺序：

- 所有 L1i，所有 S1j → R1 → A2 → 所有 L2i，所有 S2j，

其中逗号“,”分隔顺序未指定的操作。

正确运行并不依赖每个临界区内部加载和存储的任何顺序——除非这些操作针对同一地址（此时需要顺序以维持顺序处理器模型）。也就是说：

- 所有 L1i 与 S1j 彼此之间可以任意排序，并且
- 所有 L2i 与 S2j 彼此之间可以任意排序。

如果正确运行并不依赖许多加载和存储之间的顺序，那么放松它们之间的顺序也许能获得更高性能，因为加载和存储通常比锁获取和释放频繁得多。这正是宽松模型或弱模型所做的。

#tab([5.1], [什么顺序能保证 r2 和 r3 总是取得 NEW？])[
  #table(
    columns: 3, align: (left, left, left), stroke: 0.5pt + luma(120), inset: 4.5pt,
      [*核 C1*], [*核 C2*], [*说明*],
      [#raw("S1: data1 = NEW;")], [], [#raw("/* 初始时 data1 与 data2 = 0 且 flag ≠ SET */")],
      [#raw("S2: data2 = NEW;")], [], [],
      [#raw("S3: flag = SET;")], [#raw("L1: r1 = flag")], [#raw("/* 自旋循环：L1 与 B1 可重复多次 */")],
      [], [#raw("B1: if (r1 ≠ SET) goto L1;")], [],
      [], [#raw("L2: r2 = data1;")], [],
      [], [#raw("L3: r3 = data2;")], [],
  )
]

#tab([5.2], [什么顺序能保证临界区 1 到 2 的正确交接？])[
  #table(
    columns: 3, align: (left, left, left), stroke: 0.5pt + luma(120), inset: 4.5pt,
      [*核 C1*], [*核 C2*], [*说明*],
      [#raw("A1: acquire(lock)")], [], [],
      [#raw("/* 临界区 1 开始 */")], [], [],
      [#raw("一些加载 L1i 与一些存储 S1j 交错")], [], [#raw("/* L1i 与 S1j 任意交错 */")],
      [#raw("/* 临界区 1 结束 */")], [], [#raw("/* 从临界区 1 交接 */")],
      [#raw("R1: release(lock)")], [#raw("A2: acquire(lock)")], [#raw("/* 到临界区 2 */")],
      [], [#raw("/* 临界区 2 开始 */")], [],
      [], [#raw("一些加载 L2i 与一些存储 S2j 交错")], [#raw("/* L2i 与 S2j 任意交错 */")],
      [], [#raw("/* 临界区 2 结束 */")], [],
      [], [#raw("R2: release(lock)")], [],
  )
]

=== 利用重排的机会

暂且假定有一种宽松内存一致性模型：除非两个内存操作之间有 FENCE，否则允许重排任何内存操作。这种宽松模型迫使程序员推理哪些操作需要排序，这是一个缺点，但它也促成了许多可以提升性能的优化。我们讨论几种常见且重要的优化，更深入的讨论超出本引论范围。

*非 FIFO 的合并式写缓冲区。* 回想 TSO 启用了 FIFO 写缓冲区，它通过隐藏已提交存储的部分或全部延迟来提升性能。虽然 FIFO 写缓冲区改善了性能，但更优化的设计会使用非 FIFO 写缓冲区，允许写合并（即在程序顺序中不相邻的两次存储可以写入写缓冲区中的同一表项）。然而，非 FIFO 合并式写缓冲区通常违反 TSO，因为 TSO 要求存储按程序顺序出现。我们的示例宽松模型允许存储在非 FIFO 写缓冲区中合并，只要这些存储之间没有用 FENCE 分隔。

*对核推测的更简单支持。* 在具有强一致性模型的系统中，核可以推测地按程序顺序之外的顺序执行加载，然后才准备提交它们。回想支持 SC 的 MIPS R10000 核如何利用这种推测获得比不做推测的朴素实现更好的性能。然而关键在于，支持 SC 的推测式核通常必须包含检查推测是否正确的机制，即使推测错误很少发生 [15, 21]。R10000 通过把被逐出缓存块的地址与核已经推测加载但尚未提交的地址列表（即核的加载队列内容）比较来检查推测。这种机制增加了硬件的成本与复杂性，消耗额外功耗，并且代表另一种可能约束指令级并行性的有限资源。在具有宽松内存一致性模型的系统中，核可以按程序顺序之外的顺序执行加载，而无需把这些加载的地址与到来的缓存一致性请求地址比较。相对于宽松一致性模型，这些加载并不是推测的（尽管相对于例如分支预测或同一线程较早对同一地址的存储而言，它们可能是推测的）。

*耦合一致性与缓存一致性。* 我们之前提倡把一致性与缓存一致性解耦，以管理智力上的复杂性。另一种选择是，宽松模型可以通过“打开一致性盒子”提供比强模型更好的性能。例如，某个实现可以允许一部分核从一次存储中加载新值，而其余核仍然可以加载旧值，从而暂时打破缓存一致性的单写者—多读者不变量。例如，当两个线程上下文逻辑上共享每核写缓冲区，或者两个核共享一个 L1 数据缓存时，就可能发生这种情况。然而，“打开一致性盒子”会带来相当大的智力与验证复杂性，让人想起希腊神话中的潘多拉魔盒。如第 5.6.2 节所讨论，IBM Power 允许上述优化。第 10 章还将探讨 GPU 与异构处理器为什么以及如何通常在实现一致性的同时打开一致性盒子。但首先，我们探讨将一致性盒子密封得很紧的宽松模型。

== 一个示例宽松一致性模型（XC）

出于教学目的，本节介绍一个示例宽松一致性模型（eXample relaxed Consistency model，XC），它抓住宽松内存一致性模型的基本思想以及部分实现潜力。XC 假定存在全局内存顺序，就像强模型 SC 与 TSO、以及很大程度上已过时的 Alpha [33] 和 SPARC 宽松内存顺序（RMO）[34] 模型那样。

=== XC 模型的基本思想

XC 提供 FENCE 指令，使程序员可以表明何时需要顺序；否则默认情况下，加载和存储无序。其他宽松一致性模型把 FENCE 称为 barrier、memory barrier、membar 或 sync。设核 Ci 执行一些加载和/或存储 $X_i$，然后执行一条 FENCE 指令，然后执行另一些加载和/或存储 $Y_i$。FENCE 确保内存顺序把 FENCE 之前的所有 $X_i$ 操作排在 FENCE 之前，而 FENCE 又排在所有 $Y_i$ 操作之前。FENCE 指令不指定地址。同一核的两条 FENCE 也保持有序。然而，FENCE 不影响其他核的内存操作顺序（这就是为什么“fence”也许是比“barrier”更好的名字）。某些体系结构包含具有不同排序属性的多种 FENCE 指令；例如，某个体系结构可以包含一条强制除存储 → 后续加载之外所有顺序的 FENCE。不过本章只考虑对所有类型操作排序的 FENCE。

XC 的内存顺序保证对以下操作尊重（保持）程序顺序：

- 加载 → FENCE
- 存储 → FENCE
- FENCE → FENCE
- FENCE → 加载
- FENCE → 存储

XC 仅对同一地址的两次访问保持 TSO 的排序规则：

- 对同一地址的加载 → 加载
- 对同一地址的加载 → 存储
- 对同一地址的存储 → 存储

这些规则强制顺序处理器模型（即顺序核语义），并禁止可能让程序员惊讶的行为。例如，存储 → 存储规则防止一个先执行“A = 1”再执行“A = 2”的临界区奇怪地以 A 被置为 1 结束。同样，加载 → 加载规则确保：如果 B 初值为 0，另一个线程执行“B = 1”，则当前线程不能执行“r1 = B”然后“r2 = B”却让 r1 得 1、r2 得 0，好像 B 的值从新变回了旧。

XC 确保加载立即看到自身存储造成的更新（如同 TSO 的写缓冲区旁路）。该规则保持单线程的顺序性，同样是为了避免让程序员惊讶。

=== XC 下使用 FENCE 的示例

表 5.3 展示程序员或底层软件应如何在表 5.1 的程序中插入 FENCE，使其在 XC 下正确运行。这些 FENCE 确保：

- S1, S2 → F1 → S3 → L1 加载 SET → F2 → L2, L3。

F1 这条对存储排序的 FENCE 对大多数读者而言是合理的，但有些人会对需要 F2 这条对加载排序的 FENCE 感到惊讶。然而，如果允许加载乱序执行，它们就能使按序存储看起来像乱序执行。例如，如果执行可以按 L2、S1、S2、S3、L1、L3 的顺序进行，那么 L2 可能取得值 0。对于不包含 B1 控制依赖的程序，这种结果尤其可能发生：此时 L1 与 L2 是对不同地址的连续加载，重排看起来合理，其实并不合理。

#tab([5.3], [为表 5.1 的程序添加 XC 的 FENCE])[
  #table(
    columns: 3, align: (left, left, left), stroke: 0.5pt + luma(120), inset: 4.5pt,
      [*核 C1*], [*核 C2*], [*说明*],
      [#raw("S1: data1 = NEW;")], [], [#raw("/* 初始时 data1 与 data2 = 0 且 flag ≠ SET */")],
      [#raw("S2: data2 = NEW;")], [], [],
      [#raw("F1: FENCE")], [], [],
      [#raw("S3: flag = SET;")], [#raw("L1: r1 = flag;")], [#raw("/* L1 与 B1 可重复多次 */")],
      [], [#raw("B1: if (r1 ≠ SET) goto L1;")], [],
      [], [#raw("F2: FENCE")], [],
      [], [#raw("L2: r2 = data1;")], [],
      [], [#raw("L3: r3 = data2;")], [],
  )
]

表 5.4 展示程序员或底层软件可以如何在表 5.2 的临界区程序中插入 FENCE，使其在 XC 下正确运行。这种在每次锁获取和锁释放前后都放 FENCE 的插入策略出于说明目的是保守的；稍后我们会展示其中一些 FENCE 可以删除。特别地，FENCE F13 与 F22 确保临界区之间的正确交接，因为：

- 所有 L1i，所有 S1j → F13 → R11 → A21 → F22 → 所有 L2i，所有 S2j。

接下来，我们形式化 XC，然后说明为什么上述两个例子能正确工作。

#tab([5.4], [为表 5.2 的临界区程序添加 XC 的 FENCE。（注意并非所有 FENCE 对正确性都是严格必要的。）])[
  #table(
    columns: 3, align: (left, left, left), stroke: 0.5pt + luma(120), inset: 4.5pt,
      [*核 C1*], [*核 C2*], [*说明*],
      [#raw("F11: FENCE")], [], [],
      [#raw("A11: acquire(lock)")], [], [],
      [#raw("F12: FENCE")], [], [],
      [#raw("一些加载 L1i 与一些存储 S1j 交错")], [], [#raw("/* L1i 与 S1j 任意交错 */")],
      [#raw("F13: FENCE")], [], [],
      [#raw("R11: release(lock)")], [#raw("F21: FENCE")], [#raw("/* 从临界区 1 交接 */")],
      [#raw("F14: FENCE")], [#raw("A21: acquire(lock)")], [#raw("/* 到临界区 2 */")],
      [], [#raw("F22: FENCE")], [],
      [], [#raw("一些加载 L2i 与一些存储 S2j 交错")], [#raw("/* L2i 与 S2j 任意交错 */")],
      [], [#raw("F23: FENCE")], [],
      [], [#raw("R22: release(lock)")], [],
      [], [#raw("F24: FENCE")], [],
  )
]

=== 形式化 XC

这里我们沿用前两章的记号和方法来形式化 XC。再次令 $L(a)$ 与 $S(a)$ 分别表示对地址 $a$ 的加载和存储。顺序 $<_(italic(p))$ 与 $<_(italic(m))$ 分别定义每处理器的程序顺序与全局内存顺序。

更形式化地，一次 XC 执行要求如下。

+ 所有核把自己的加载、存储和 FENCE 插入 $<_(italic(m))$ 顺序时尊重：
  - 若 $L(a) <_(italic(p)) "FENCE"$，则 $L(a) <_(italic(m)) "FENCE"$（加载 → FENCE）；
  - 若 $S(a) <_(italic(p)) "FENCE"$，则 $S(a) <_(italic(m)) "FENCE"$（存储 → FENCE）；
  - 若 $"FENCE" <_(italic(p)) "FENCE"$，则 $"FENCE" <_(italic(m)) "FENCE"$（FENCE → FENCE）；
  - 若 $"FENCE" <_(italic(p)) L(a)$，则 $"FENCE" <_(italic(m)) L(a)$（FENCE → 加载）；
  - 若 $"FENCE" <_(italic(p)) S(a)$，则 $"FENCE" <_(italic(m)) S(a)$（FENCE → 存储）。

+ 所有核把对同一地址的加载和存储插入 $<_(italic(m))$ 顺序时尊重：
  - 若 $L(a) <_(italic(p)) L'(a)$，则 $L(a) <_(italic(m)) L'(a)$（对同一地址的加载 → 加载）；
  - 若 $L(a) <_(italic(p)) S(a)$，则 $L(a) <_(italic(m)) S(a)$（对同一地址的加载 → 存储）；
  - 若 $S(a) <_(italic(p)) S'(a)$，则 $S(a) <_(italic(m)) S'(a)$（对同一地址的存储 → 存储）。

+ 每次加载从它之前对同一地址的最后一次存储取得值：

  $ "L(a) 的值" = "MAX"_(<_(italic(m))) { S(a) | S(a) <_(italic(m)) L(a) "或" S(a) <_(italic(p)) L(a) } $（与 TSO 类似）。

我们在表 5.5 中总结这些顺序规则。该表与 SC 和 TSO 的类似表有很大不同。直观上，该表表明：只有对同一地址的操作或者使用 FENCE 时才强制顺序。与 TSO 一样，如果操作 1 是“对 C 的存储”而操作 2 是“对 C 的加载”，该存储可以在全局顺序中排在该加载之后，但该加载必须已经看到新存储的值。

只允许 XC 执行的实现就是 XC 实现。

#tab([5.5], [XC 顺序规则。“X”表示被强制的顺序。“B”表示若操作针对同一地址则需要旁路。“A”表示仅当操作针对同一地址时才强制的顺序。与 TSO 不同的项以底色和粗体标出。])[
  #table(
    columns: 5, align: center, stroke: 0.5pt + luma(120), inset: 5pt,
    table.cell(rowspan: 2, fill: luma(222))[\/\ *操作 1*\ /],
    table.cell(colspan: 4, fill: c-accent, text(fill: white, weight: "bold")[操作 2]),
    [*Load*], [*Store*], [*RMW*], [*FENCE*],
    [*Load*], table.cell(fill: rgb("#eef3e2"))[A], table.cell(fill: rgb("#eef3e2"))[A], table.cell(fill: rgb("#eef3e2"))[A], [X],
    [*Store*], table.cell(fill: rgb("#f6d6c8"))[#text(weight: "bold")[B]], table.cell(fill: rgb("#eef3e2"))[A], table.cell(fill: rgb("#eef3e2"))[A], [X],
    [*RMW*], table.cell(fill: rgb("#eef3e2"))[A], table.cell(fill: rgb("#eef3e2"))[A], table.cell(fill: rgb("#eef3e2"))[A], [X],
    [*FENCE*], [X], [X], [X], [X],
  )
]

=== 展示 XC 正确工作的示例

借助上一节的形式化，我们现在可以揭示第 5.2.2 节的两个例子为什么能正确工作。图 5.1(a) 展示了表 5.3 示例的一次 XC 执行，其中核 C1 的存储 S1 和 S2 被重排，核 C2 的加载 L2 和 L3 也被重排。然而，这两种重排都不影响程序的结果。因此，就程序员能观察到的而言，这次 XC 执行等价于图 5.1(b) 描绘的 SC 执行，其中两对操作都没有被重排。

类似地，图 5.2(a) 描绘了表 5.4 临界区示例的一次执行，其中核 C1 的加载 L1i 与存储 S1j 彼此重排，核 C2 的 L2i 与存储 S2j 也彼此重排。再次，这些重排不影响程序结果。因此，就程序员能观察到的而言，这次 XC 执行等价于图 5.2(b) 描绘的 SC 执行，其中没有加载或存储被重排。

这些例子表明，只要有足够的 FENCE，像 XC 这样的宽松模型在程序员看来可以像 SC。第 5.4 节将讨论如何从这些例子推广，但首先让我们实现 XC。

#fig([5.1], [表 5.3 程序的两次等价执行。])[
  #set par(first-line-indent: 0em)
  // 单幅执行图：cross 为 true 时画出存储/加载被重排后的交叉箭头
  #let _e51(cross) = {
    canvas({
      import draw: *
      let x1 = 0.45
      let xm = 6.3
      let x2 = 12.15
      let dash = (paint: luma(50), thickness: 0.5pt, dash: "dashed")
      // 三条竖线
      line((x1, 7.45), (x1, 0.35), mark: (end: "stealth"), stroke: 0.5pt)
      line((xm, 7.45), (xm, 0.15), mark: (end: "stealth"), stroke: 1.0pt)
      line((x2, 7.45), (x2, 0.35), mark: (end: "stealth"), stroke: 0.5pt)
      content((x1, 7.75), anchor: "center", text(size: 7.4pt)[核 C1 的程序顺序 (<#_op[p])])
      content((xm, 7.75), anchor: "center", text(size: 7.4pt)[内存顺序 (<#_op[m])])
      content((x2, 7.75), anchor: "center", text(size: 7.4pt)[核 C2 的程序顺序 (<#_op[p])])
      // 左列 C1 的四个操作（占第 0~3 行）
      let left = (
        (7.0, 6.9, "S1: data1 = NEW; /* NEW */"),
        (6.15, 6.05, "S2: data2 = NEW; /* NEW */"),
        (5.3, 5.2, "F1: FENCE"),
        (4.45, 4.35, "S3: flag = SET; /* SET */"),
      )
      // 右列 C2 的七个操作（占第 0~6 行）
      let right = (
        (7.0, 6.9, "L1: r1 = flag; /* 0 */"),
        (6.15, 6.05, "L1: r1 = flag; /* 0 */"),
        (5.3, 5.2, "L1: r1 = flag; /* 0 */"),
        (4.45, 4.35, "L1: r1 = flag; /* SET */"),
        (3.6, 3.5, "F1: FENCE"),
        (2.75, 2.65, "L2: r2 = data1; /* NEW */"),
        (1.9, 1.8, "L3: r3 = data2; /* NEW */"),
      )
      for (i, row) in left.enumerate() {
        let (ly, ay, t) = row
        let wt = if t.contains("FENCE") { "bold" } else { "regular" }
        content((3.35, ly + 0.12), anchor: "center", text(size: 7.0pt, weight: wt)[#raw(t)])
        if cross and i == 0 {
          // S1 与 S2 重排：S2 提前到 S1 之前，S1 落到 S2 之后
          line((x1 + 0.06, ay), (5.5, ay), (xm - 0.08, 6.1), mark: (end: "stealth"), stroke: dash)
        } else if cross and i == 1 {
          line((x1 + 0.06, ay), (5.5, ay), (xm - 0.08, 6.85), mark: (end: "stealth"), stroke: dash)
        } else {
          line((x1 + 0.06, ay), (xm - 0.08, ay), mark: (end: "stealth"), stroke: dash)
        }
      }
      for (i, row) in right.enumerate() {
        let (ly, ay, t) = row
        let wt = if t.contains("FENCE") { "bold" } else { "regular" }
        content((9.35, ly + 0.12), anchor: "center", text(size: 7.0pt, weight: wt)[#raw(t)])
        if cross and i == 5 {
          // L2 与 L3 重排：L3 提前，L2 落到 L3 之后
          line((x2 - 0.06, ay), (7.1, ay), (xm + 0.08, 1.95), mark: (end: "stealth"), stroke: dash)
        } else if cross and i == 6 {
          line((x2 - 0.06, ay), (7.1, ay), (xm + 0.08, 2.55), mark: (end: "stealth"), stroke: dash)
        } else {
          line((x2 - 0.06, ay), (xm + 0.08, ay), mark: (end: "stealth"), stroke: dash)
        }
      }
    })
  }
  #align(center)[
    #_e51(true)
    #v(0.1em)
    #text(size: 8.5pt)[(a) 一次 XC 执行]
    #v(0.45em)
    #_e51(false)
    #v(0.1em)
    #text(size: 8.5pt)[(b) 一次 SC 执行]
  ]
]

#fig([5.2], [表 5.4 临界区程序的两次等价执行。])[
  #set par(first-line-indent: 0em)
  // 单幅执行图：cross 为 true 时“临界区内加载与存储”各用三条交叉短箭头表示重排
  #let _e52(cross) = {
    canvas({
      import draw: *
      let x1 = 1.4
      let xm = 6.3
      let x2 = 11.2
      let dash = (paint: luma(50), thickness: 0.5pt, dash: "dashed")
      line((x1, 7.15), (x1, 0.95), mark: (end: "stealth"), stroke: 0.5pt)
      line((xm, 7.15), (xm, 0.75), mark: (end: "stealth"), stroke: 1.0pt)
      line((x2, 7.15), (x2, 0.95), mark: (end: "stealth"), stroke: 0.5pt)
      content((x1, 7.45), anchor: "center", text(size: 7.3pt)[核 C1 的程序顺序 (<#_op[p])])
      content((xm, 7.45), anchor: "center", text(size: 7.3pt)[内存顺序 (<#_op[m])])
      content((x2, 7.45), anchor: "center", text(size: 7.3pt)[核 C2 的程序顺序 (<#_op[p])])
      let r1 = ("F11: FENCE", "A11: acquire(lock)", "F12: FENCE", "一些加载 L1i 与存储 S1j", "F13: FENCE", "R11: release(lock)", "F14: FENCE")
      let ay1 = (6.55, 6.15, 5.65, 5.15, 4.55, 4.15, 3.75)
      for (i, r) in r1.enumerate() {
        let wt = if r.contains("FENCE") { "bold" } else { "regular" }
        content((3.55, ay1.at(i) + 0.27), anchor: "center", text(r, size: 6.7pt, weight: wt))
        if i == 3 {
          // 临界区内加载与存储：原图只用短箭头，起点靠近内存顺序线
          if cross {
            line((5.05, 5.0), (xm - 0.08, 5.48), mark: (end: "stealth"), stroke: dash)
            line((5.05, 5.18), (xm - 0.08, 5.25), mark: (end: "stealth"), stroke: dash)
            line((5.05, 5.36), (xm - 0.08, 5.02), mark: (end: "stealth"), stroke: dash)
          } else {
            for yy in (5.02, 5.18, 5.34) {
              line((5.05, yy), (xm - 0.08, yy), mark: (end: "stealth"), stroke: dash)
            }
          }
        } else {
          line((x1 + 0.05, ay1.at(i)), (xm - 0.08, ay1.at(i)), mark: (end: "stealth"), stroke: dash)
        }
      }
      let r2 = ("F21: FENCE", "A21: acquire(lock)", "F22: FENCE", "一些加载 L2i 与存储 S2j", "F23: FENCE", "R22: release(lock)", "F24: FENCE")
      let ay2 = (4.05, 3.65, 3.2, 2.6, 2.1, 1.7, 1.3)
      for (i, r) in r2.enumerate() {
        let wt = if r.contains("FENCE") { "bold" } else { "regular" }
        content((9.0, ay2.at(i) + 0.27), anchor: "center", text(r, size: 6.7pt, weight: wt))
        if i == 3 {
          if cross {
            line((7.35, 2.42), (xm + 0.08, 2.85), mark: (end: "stealth"), stroke: dash)
            line((7.35, 2.60), (xm + 0.08, 2.60), mark: (end: "stealth"), stroke: dash)
            line((7.35, 2.78), (xm + 0.08, 2.35), mark: (end: "stealth"), stroke: dash)
          } else {
            for yy in (2.42, 2.60, 2.78) {
              line((7.35, yy), (xm + 0.08, yy), mark: (end: "stealth"), stroke: dash)
            }
          }
        } else {
          line((x2 - 0.05, ay2.at(i)), (xm + 0.08, ay2.at(i)), mark: (end: "stealth"), stroke: dash)
        }
      }
    })
  }
  #align(center)[
    #_e52(true)
    #v(0.1em)
    #text(size: 8.5pt)[(a) 一次 XC 执行]
    #v(0.45em)
    #_e52(false)
    #v(0.1em)
    #text(size: 8.5pt)[(b) 一次 SC 执行]
  ]
]

== 实现 XC

本节讨论如何实现 XC。我们沿用前两章实现 SC 与 TSO 的类似方法，把核操作的重排与缓存一致性分开。回想 TSO 系统中的每个核都通过一个 FIFO 写缓冲区与共享内存分隔。对于 XC，每个核将由一个更通用的重排单元（reorder unit）与内存分隔，它可以同时重排加载和存储。

如图 5.3(a) 所示，XC 的操作如下：

- 加载、存储和 FENCE 按核 Ci 的程序顺序 $<_(italic(p))$ 离开 Ci，进入 Ci 重排单元的尾部。
- Ci 的重排单元把操作排队，并从尾部传到头部，或者按程序顺序，或者按下面规定的规则在其内部重排。FENCE 到达重排单元头部时被丢弃。
- 当开关选择核 Ci 时，它执行 Ci 重排单元头部的加载或存储。

重排单元遵守关于 (1) FENCE、(2) 对同一地址的操作，以及 (3) 旁路的规则。

+ FENCE 可以用几种不同方式实现（见第 5.3.2 节），但它们必须强制顺序。具体而言，无论地址如何，重排单元都不得重排：加载 → FENCE、存储 → FENCE、FENCE → FENCE、FENCE → 加载或 FENCE → 存储。
+ 对同一地址，重排单元不得重排：加载 → 加载、加载 → 存储、存储 → 存储（到同一地址）。
+ 重排单元必须确保加载立即看到自身存储造成的更新。

毫不奇怪，所有这些规则都对应第 5.2.3 节的规则。

在前两章中，我们论证了 SC 与 TSO 实现中的开关和内存可以由缓存一致内存系统替换。同样的论证对 XC 也成立，如图 5.3(b) 所示。因此，如同 SC 和 TSO，XC 实现可以把核（重）排序规则与缓存一致性的实现分开。和以前一样，缓存一致性实现全局内存顺序。不同之处在于，由于重排单元的重排，内存顺序更常不尊重程序顺序。

那么，从 TSO 转向像 XC 这样的宽松模型能带来多少性能收益？不幸的是，正确答案取决于第 5.1.2 节讨论的因素，例如 FIFO 与合并式写缓冲区的差别，以及推测支持。

20 世纪 90 年代末，我们中的一位看到推测式核的趋势正在削弱宽松模型存在的理由（更好的性能），于是主张回到 SC 或 TSO 更简单的接口 [22]。尽管我们仍然相信简单接口是好的，但这种转变并未发生。原因之一是企业的惯性。另一个原因是，由于嵌入式芯片和/或具有许多（非对称）核的芯片受功耗限制，未来的核并非都将高度推测化。

#fig([5.3], [两种 XC 实现。])[
  #set par(first-line-indent: 0em)
  // (a) 使用开关的 XC 实现
  #align(center)[
    #canvas({
      import draw: *
      for (x, lab) in ((1.3, [C1]), (3.7, [C2]), (6.5, [Cn])) {
        circle((x, 5.25), radius: 0.32, fill: white, stroke: 0.5pt + luma(90))
        content((x, 5.25), anchor: "center", text(size: 7.2pt, lab))
        line((x, 4.88), (x, 4.68), mark: (end: "stealth"), stroke: 0.5pt)
        // 重排单元
        rect((x - 0.55, 4.05), (x + 0.55, 4.65), fill: white, stroke: 0.5pt + luma(90))
        content((x, 4.35), anchor: "center", text(size: 7.0pt)[重排])
        // 箭头止于开关拱形上（中间箭头落在拱顶附近，两侧落在拱形斜坡上）
        let ay = if x == 3.7 { 3.26 } else { 3.10 }
        line((x, 4.0), (x, ay), mark: (end: "stealth"), stroke: 0.5pt)
      }
      content((5.1, 5.25), anchor: "center", text(size: 8pt)[…])
      content((5.1, 4.35), anchor: "center", text(size: 8pt)[…])
      // 开关拱形、标签、选择指针与连线
      bezier((0.55, 2.95), (7.25, 2.95), (1.7, 3.36), (6.1, 3.36), stroke: 0.6pt)
      content((3.62, 2.58), anchor: "center", text(size: 7.4pt)[开关])
      circle((3.9, 2.16), radius: 0.06, fill: luma(40), stroke: none)
      line((3.9, 2.16), (4.6, 3.04), mark: (end: "stealth"), stroke: 0.5pt)
      line((3.9, 2.16), (3.9, 1.78), stroke: 0.5pt)
      // 内存
      rect((0.55, 1.1), (7.25, 1.78), fill: white, stroke: 0.6pt + luma(90))
      content((3.9, 1.44), anchor: "center", text(size: 7.6pt)[内存])
      // 右侧说明
      content((8.15, 4.45), anchor: "west", text(size: 7.8pt)[该 XC 实现模仿上一章\ 的 SC 与 TSO 开关实现，\ 只是由一个更通用的重排\ 单元分隔核与内存开关。])
      // 子图标题
      content((3.9, 0.62), anchor: "center", text(size: 8.5pt)[(a) 使用开关的 XC 实现])
    })
  ]
  #v(0.5em)
  // (b) 使用缓存一致内存系统的 XC 实现
  #align(center)[
    #canvas({
      import draw: *
      for (x, lab) in ((1.3, [C1]), (3.7, [C2]), (6.5, [Cn])) {
        circle((x, 5.25), radius: 0.32, fill: white, stroke: 0.5pt + luma(90))
        content((x, 5.25), anchor: "center", text(size: 7.2pt, lab))
        line((x, 4.88), (x, 4.68), mark: (end: "stealth"), stroke: 0.5pt)
        rect((x - 0.55, 4.05), (x + 0.55, 4.65), fill: white, stroke: 0.5pt + luma(90))
        content((x, 4.35), anchor: "center", text(size: 7.0pt)[重排])
        line((x, 4.0), (x, 3.58), mark: (end: "stealth"), stroke: 0.5pt)
      }
      content((5.1, 5.25), anchor: "center", text(size: 8pt)[…])
      content((5.1, 4.35), anchor: "center", text(size: 8pt)[…])
      // 缓存一致的内存系统
      rect((0.55, 1.35), (7.25, 3.52), fill: white, stroke: 0.6pt + luma(90))
      content((3.9, 2.44), anchor: "center", text(size: 7.8pt, align(center)[缓存一致性\ 内存系统]))
      // 右侧说明
      content((8.15, 3.75), anchor: "west", text(size: 7.8pt)[该 XC 实现以类似于\ 前几章对 SC 与 TSO 所做的\ 方式，用缓存一致性内存系统\ 替换上方的开关。])
      // 子图标题
      content((3.9, 0.82), anchor: "center", text(size: 8.5pt)[(b) 使用缓存一致性的 XC 实现])
    })
  ]
]

=== XC 中的原子指令

在支持 XC 的系统中，有几种可行的方法来实现原子 RMW 指令。RMW 的实现还取决于系统如何实现 XC；本节假定 XC 系统由动态调度核组成，每个核通过非 FIFO 合并式写缓冲区连接到内存系统。

在这种 XC 系统模型中，一个简单可行的方案是借用我们为 TSO 使用的实现。在执行原子指令之前，核排空写缓冲区，以读写缓存一致性权限获得该块，然后执行加载部分和存储部分。由于该块处于读写状态，存储部分直接对缓存执行，旁路写缓冲区。在加载部分执行与存储部分执行之间，如果存在这样的窗口，缓存控制器不得逐出该块；如果有到来的缓存一致性请求，必须推迟到 RMW 的存储部分执行之后再处理。

借用 TSO 的 RMW 实现方案虽然简单，但过于保守，牺牲了一些性能。值得注意的是，不需要排空写缓冲区，因为 XC 允许 RMW 的加载部分和存储部分都越过较早的存储。因此，只需获得该块的读写缓存一致性权限，然后执行加载部分和存储部分，并在这两个操作之间不放弃该块即可。

其他原子 RMW 实现也是可能的，但超出了本引论范围。XC 与 TSO 的一个重要区别在于原子 RMW 如何用于实现同步。表 5.6 描绘了 TSO 与 XC 中典型的临界区（包括锁获取和锁释放）。在 TSO 中，原子 RMW 用于尝试获取锁，并用一条存储释放锁。在 XC 中，情况更复杂。对于获取操作，XC 默认不约束 RMW 相对于临界区内操作的重排。为避免这种情况，锁获取之后必须跟一条 FENCE。类似地，锁释放默认不被约束为相对于临界区内它之前的操作有序。为避免这种情况，锁释放之前必须有一条 FENCE。

#tab([5.6], [TSO 中的同步与 XC 中的同步])[
  #table(
    columns: 3, align: (left, left, left), stroke: 0.5pt + luma(120), inset: 4.5pt,
      [*代码*], [*TSO*], [*XC*],
      [*获取锁*], [#raw("RMW: test-and-set L /* 读 L，写 L=1 */")], [#raw("RMW: test-and-set L /* 读 L，写 L=1 */")],
      [], [#raw("if L==1, goto RMW /* 若锁被持有，重试 */")], [#raw("if L==1, goto RMW /* 若锁被持有，重试 */")],
      [], [], [#raw("FENCE")],
      [*临界区*], [加载和存储], [加载和存储],
      [*释放锁*], [#raw("Store L=0")], [#raw("FENCE")],
      [], [], [#raw("Store L=0")],
  )
]

=== XC 中的 FENCE

如果核 C1 执行一些内存操作 $X_i$，然后执行一条 FENCE，然后执行内存操作 $Y_i$，则 XC 实现必须保持顺序。具体而言，XC 实现必须排出 $X_i <_(italic(m)) "FENCE" <_(italic(m)) Y_i$。我们看到三种基本方法：

- 实现可以实现 SC，并把所有 FENCE 视为空操作。这在商业产品中（尚）未采用，但已有学术提案，例如通过隐式事务内存 [16]。
- 实现可以等待所有内存操作 $X_i$ 执行完毕，认为 FENCE 完成，然后开始内存操作 $Y_i$。这种“FENCE 即排空”方法很常见，但使 FENCE 代价高昂。
- 实现可以激进地只做必要之事，在不排空的情况下强制 $X_i <_(italic(m)) "FENCE" <_(italic(m)) Y_i$。究竟如何做到超出了本引论范围。虽然这种方法设计和验证起来可能更复杂，但可以比排空带来更好的性能。

在所有情况下，FENCE 实现都必须知道每个操作 $X_i$ 何时完成（或至少被排定顺序）。对于绕过通常缓存一致性的存储（例如到 I/O 设备的存储，或使用某些花哨写更新优化的存储），知道操作何时完成可能特别棘手。

=== 一个注意事项

最后，XC 实现者可能会说：“我实现的是宽松模型，所以什么都可以。”事实并非如此。必须遵守许多 XC 规则，例如对同一地址的加载 → 加载顺序（这种特定顺序在乱序核中实际上并不容易强制）。此外，所有 XC 实现都必须足够强，能够为在每对指令之间都放有 FENCE 的程序提供 SC，因为这些 FENCE 要求内存顺序尊重所有程序顺序。

== 无数据竞争程序的顺序一致性

孩子和计算机体系结构设计师都希望“鱼与熊掌兼得”。对内存一致性模型而言，这意味着让程序员能够用（相对）直观的 SC 模型来推理，同时仍然获得在像 XC 这样的宽松模型上执行的性能收益。

幸运的是，对于重要的无数据竞争（data-race-free，DRF）程序类 [3]，同时实现两个目标是可能的。非形式地说，当两个线程访问同一内存位置、至少一次访问是写、且中间没有同步操作时，就发生*数据竞争*。数据竞争常常（但并非总是）是编程错误的结果，许多程序员力求编写 DRF 程序。面向 DRF 的 SC 要求程序员通过编写正确同步的程序并标记同步操作，确保程序在 SC 下是 DRF 的；然后要求实现者确保 DRF 程序在宽松模型上的所有执行也都是 SC 执行，其方法是将被标记的同步操作映射为宽松内存模型支持的 FENCE 与 RMW。XC 和大多数商业宽松内存模型都有必要的 FENCE 指令与 RMW 来恢复 SC。此外，这种方法也构成了 Java 与 C++ 高级语言（HLL）内存模型的基础（第 5.9 节）。

#tab([5.7], [XC 中有数据竞争的例子，有四种结果])[
  #table(
    columns: 3, align: (left, left, left), stroke: 0.5pt + luma(120), inset: 4.2pt,
      [*核 C1*], [*核 C2*], [*说明*],
      [#raw("F11: FENCE")], [], [#raw("/* 初始时 data1 与 data2 = 0 */")],
      [#raw("A11: acquire(lock)")], [], [],
      [#raw("F12: FENCE")], [], [],
      [#raw("S1: data1 = NEW;")], [#raw("L1: r2 = data2;")], [],
      [#raw("S2: data2 = NEW;")], [#raw("L2: r1 = data1;")], [#raw("/* XC 下四种可能结果：")],
      [#raw("F13: FENCE")], [], [#raw("(r1, r2) = (0,0),(0,NEW),(NEW,0),(NEW,NEW)")],
      [#raw("R11: release(lock)")], [], [#raw("但有数据竞争 */")],
      [#raw("F14: FENCE")], [], [],
  )
]

#tab([5.8], [XC 中无数据竞争、与 SC 一样的例子，有两种结果])[
  #table(
    columns: 3, align: (left, left, left), stroke: 0.5pt + luma(120), inset: 4.2pt,
      [*核 C1*], [*核 C2*], [*说明*],
      [#raw("F11: FENCE")], [], [#raw("/* 初始时 data1 与 data2 = 0 */")],
      [#raw("A11: acquire(lock)")], [], [],
      [#raw("F12: FENCE")], [], [],
      [#raw("S1: data1 = NEW;")], [], [],
      [#raw("S2: data2 = NEW;")], [], [],
      [#raw("F13: FENCE")], [], [],
      [#raw("R11: release(lock)")], [#raw("F21: FENCE")], [],
      [#raw("F14: FENCE")], [#raw("A21: acquire(lock)")], [],
      [], [#raw("F22: FENCE")], [],
      [], [#raw("L1: r2 = data2;")], [],
      [], [#raw("L2: r1 = data1;")], [#raw("/* XC 下两种可能结果：")],
      [], [#raw("F23: FENCE")], [#raw("(r1, r2) = (0,0) 或 (NEW,NEW)")],
      [], [#raw("R22: release(lock)")], [#raw("与 SC 相同 */")],
      [], [#raw("F24: FENCE")], [],
  )
]

我们用两个例子来引出“面向 DRF 的 SC”。表 5.7 与表 5.8 都描绘了核 C1 存储两个位置（S1 与 S2）、核 C2 以相反顺序加载这两个位置（L1 与 L2）的例子。两个例子的区别在于：表 5.7 中核 C2 不做同步，而表 5.8 中核 C2 获取与核 C1 相同的锁。

由于表 5.7 中核 C2 不做同步，它的加载可以与核 C1 的存储并发执行。由于 XC 允许核 C1 重排存储 S1 与 S2（或不重排），也允许核 C2 重排加载 L1 与 L2（或不重排），因此可能出现四种结果：$(r_1, r_2) = (0, 0)$、$(0, "NEW")$、$("NEW", 0)$ 或 $("NEW", "NEW")$。例如，如果加载与存储按 S2、L1、L2、然后 S1 的顺序执行，或者按 L2、S1、S2、然后 L1 的顺序执行，就会出现输出 $(0, "NEW")$。然而，这个例子包含两个数据竞争（S1 与 L2，以及 S2 与 L1），因为核 C2 没有获取核 C1 使用的锁。

表 5.8 描绘了核 C2 获取与核 C1 所获取相同锁的情形。此时，核 C1 的临界区将先于核 C2 的临界区完整执行，或反之。这允许两种结果：$(r_1, r_2) = (0, 0)$ 或 $("NEW", "NEW")$。重要的是，这些结果不受核 C1 在其临界区内是否重排存储 S1 与 S2、和/或核 C2 是否重排加载 L1 与 L2 的影响。“一棵树在森林中倒下（重排的存储），但没有人听到（没有并发加载）。”此外，XC 的结果与 SC 下允许的结果相同。“面向 DRF 的 SC”从这两个例子推广为如下论断：

- 要么一次执行存在数据竞争，暴露出 XC 对加载或存储的重排；
- 要么该 XC 执行是无数据竞争的，并且与某次 SC 执行不可区分。

更具体地理解“面向 DRF 的 SC”需要一些定义。

- 一些内存操作被标记为同步（“同步操作”），其余默认标记为数据（“数据操作”）。同步操作包括锁获取与释放。
- 两个数据操作 $D_i$ 与 $D_j$ *冲突*，如果它们来自不同核（线程）（即不被程序顺序排序）、访问同一内存位置，并且至少一个是存储。
- 两个同步操作 $S_i$ 与 $S_j$ *冲突*，如果它们来自不同核（线程）、访问同一内存位置（例如同一把锁），并且至少其中一个同步操作是写（例如自旋锁的 acquire 与 release 冲突，而读者—写者锁上的两个 read_lock 不冲突）。
- 两个同步操作 $S_i$ 与 $S_j$ *传递地冲突*，如果 $S_i$ 与 $S_j$ 冲突，或者 $S_i$ 与某个同步操作 $S_k$ 冲突、$S_k <_(italic(p)) S_k'$（即在核 K 的程序顺序中 $S_k$ 早于 $S_k'$），并且 $S_k'$ 传递地与 $S_j$ 冲突。
- 两个数据操作 $D_i$ 与 $D_j$ *竞争*，如果它们冲突，并且在全局内存顺序中出现时，中间没有由相同核（线程）$i$ 与 $j$ 发出的一对传递冲突的同步操作。换言之，一对冲突的数据操作 $D_i <_(italic(m)) D_j$ 不是数据竞争，当且仅当存在一对传递冲突的同步操作 $S_i$ 与 $S_j$，使得 $D_i <_(italic(m)) S_i <_(italic(m)) S_j <_(italic(m)) D_j$。
- 一次 SC 执行是*无数据竞争的*（DRF），如果没有数据操作竞争。
- 一个程序是 DRF 的，如果它的所有 SC 执行都是 DRF 的。
- 一个内存一致性模型支持“面向 DRF 程序的 SC”，如果所有 DRF 程序的所有执行都是 SC 执行。这种支持通常需要对同步操作采取一些特殊动作。

考虑内存模型 XC。要求程序员或底层软件确保所有同步操作前后都有 FENCE，如表 5.8 所示。

在同步操作前后都有 FENCE 的情况下，XC 支持面向 DRF 程序的 SC。虽然证明超出了本书范围，但这一结果背后的直觉来自上面讨论的表 5.7 与表 5.8 的例子。

支持面向 DRF 程序的 SC，使许多程序员可以用 SC 而不是 XC 更复杂的规则来推理程序，同时还能从 XC 相对于 SC 带来的任何硬件性能改进或简化中受益。问题在于——不是总有“但是”吗？——在高性能前提下保证 DRF（即不把过多操作标记为同步）可能颇具挑战性。

- 要精确判定哪些内存操作可能竞争、因而必须标记为同步，是不可判定的。图 5.4 描绘了一次执行：只有能够判定 C1 的初始代码块是否不停机（当然不可判定）时，核 C2 的存储才应被标记为同步——这决定了 FENCE 是否真的必要。可以通过在不确定是否需要 FENCE 时都加上 FENCE 来避免不可判定性。这总是正确的，但可能损害性能。极端情况下，可以在所有内存操作前后都加 FENCE，以保证任何程序都表现出 SC 行为。

- 最后，程序可能因缺陷而存在违反 DRF 的数据竞争。坏消息是，发生数据竞争之后，执行可能不再遵守 SC，迫使程序员去推理底层宽松内存模型（例如 XC）。好消息是，至少直到第一次数据竞争之前，所有执行都遵守 SC，从而仅用 SC 推理就能进行一些调试 [5]。

总之，使用宽松内存系统的程序员可以通过两种选择来推理其程序：

- 直接使用模型排序与不排序的规则（例如表 5.5 等）进行推理；或者
- 插入足够的同步以确保没有数据竞争（同步竞争仍允许），并使用相对简单的顺序一致性模型来推理程序——该模型看起来从不乱序执行内存操作。

我们几乎总是推荐后一种“面向无数据竞争程序的顺序一致性”方法，把前一种方法只留给编写同步库或设备驱动程序之类代码的专家。

#fig([5.4], [FENCE 的最优放置是不可判定的。])[
  #canvas({
    import draw: *
    // 左侧核 C1：竖直程序顺序线、停机判定框与三个操作
    content((1.6, 5.0), anchor: "center", text(size: 8pt)[C1])
    line((1.6, 4.78), (1.6, 4.58), mark: (end: "stealth"), stroke: 0.5pt)
    rect((0.65, 3.55), (2.55, 4.55), fill: white, stroke: 0.5pt + luma(90))
    content((1.6, 4.05), anchor: "center", text(size: 7.2pt, align(center)[这段代码\ 会停机吗？]))
    line((1.6, 3.52), (1.6, 0.25), mark: (end: "stealth"), stroke: 0.5pt)
    content((1.45, 3.0), anchor: "east", text(size: 7.4pt)[F1: FENCE])
    content((1.45, 2.35), anchor: "east", text(size: 7.4pt)[$X = 1$])
    content((1.45, 1.65), anchor: "east", text(size: 7.4pt)[F2: FENCE])
    // 右侧核 C2：竖直程序顺序线与操作
    content((5.2, 5.0), anchor: "center", text(size: 8pt)[C2])
    line((5.2, 4.78), (5.2, 0.25), mark: (end: "stealth"), stroke: 0.5pt)
    content((5.4, 4.0), anchor: "west", text(size: 7.4pt)[F3: FENCE?])
    content((5.4, 3.35), anchor: "west", text(size: 7.4pt)[$X = 2$])
    content((5.4, 2.7), anchor: "west", text(size: 7.4pt)[F4: FENCE?])
    // 斜线标出可能的竞争（原图为无箭头细实线）
    line((1.65, 1.95), (5.15, 3.85), stroke: 0.45pt)
    content((3.7, 2.42), anchor: "center", text(size: 7.2pt)[竞争？])
    // 右侧说明
    content((7.5, 4.15), anchor: "west", text(size: 7.4pt, align(left)[核 C2 的 FENCE F3 与 F4\ 仅在核 C1 实际执行“X = 1”时\ 才是必要的。判定“X = 1”是否执行\ 不可判定，因为这需要求解不可判定\ 的停机问题。]))
  })
]

== 一些宽松模型概念

学术文献提供了许多其他宽松内存模型与概念。这里我们回顾浩瀚文献中的一些宽松内存概念，以提供基本理解，但完整而形式化的探讨超出本引论范围。幸运的是，面向 DRF 的 SC 的使用者（可能是大多数程序员）不必掌握这一困难小节中的概念。初读时，读者可以略读或跳过本节。

=== 释放一致性

在 Adve 与 Hill 提出“面向 DRF 的 SC”的同一场 ISCA 1990 会议上，Gharachorloo 等人 [20] 提出了释放一致性（release consistency，RC）。用本章的术语来说，RC 的关键观察是：在所有同步操作前后都加 FENCE 属于过度杀伤。更深入地理解同步后，同步获取只需要一条后继 FENCE，而同步释放只需要一条前驱 FENCE。

对于表 5.4 的临界区例子，FENCE F11、F14、F21 和 F24 可以省略。让我们关注“R11: release(lock)”。FENCE F13 很重要，因为它把临界区的加载（L1i）与存储（S1j）排在锁释放之前。FENCE F14 可以省略，因为即使核 C1 后续的内存操作（表中未显示）在释放 R11 之前提前执行，也没有问题。

RC 实际上允许这些后续操作最早在临界区开始时执行，而 XC 的 FENCE 不允许这种顺序。RC 提供与 FENCE 类似的 ACQUIRE 与 RELEASE 操作，但它们只在一个方向上对内存访问排序，不像 FENCE 那样双向排序。更一般地，RC 只要求：

- ACQUIRE → 加载、存储（但不要求 加载、存储 → ACQUIRE）；
- 加载、存储 → RELEASE（但不要求 RELEASE → 加载、存储）；以及
- ACQUIRE 与 RELEASE 之间的 SC 顺序：
  - ACQUIRE → ACQUIRE
  - ACQUIRE → RELEASE
  - RELEASE → ACQUIRE
  - RELEASE → RELEASE。

=== 因果性与写原子性

这里说明宽松模型的两个微妙性质。第一个性质是*因果性*，它要求：“如果我看到了它并告诉了你，那么你也会看到它。”例如，考虑表 5.9：核 C1 执行存储 S1 更新 data1。设核 C2 自旋直到看到 S1 的结果（r1==NEW），执行 FENCE F1，然后执行 S2 更新 data2。类似地，核 C3 在加载 L2 上自旋直到看到 S2 的结果（r2==NEW），执行 FENCE F2，然后执行 L3 观察存储 S1。如果保证核 C3 能观察到 S1 已完成（r3==NEW），则因果性成立。反之，如果 r3 为 0，则违反因果性。

第二个性质是*写原子性*（又称存储原子性或多副本原子性），它要求一个核的存储在逻辑上同时被所有其他核看到。XC 按定义是写原子的，因为其内存顺序（$<_(italic(m))$）规定了存储在内存中生效的逻辑原子点。在此点之前，没有其他核能看到新存储的值；在此点之后，所有其他核必须看到新值或后续存储的值，而不能看到被该存储覆盖的旧值。写原子性允许一个核在其他核看到之前看到自己存储的值，正如 XC 所要求的那样，这使一些人认为“写原子性”是个不恰当的名字。

写原子性的一个必要但不充分条件，是正确处理独立读独立写（Independent Read Independent Write，IRIW）例子。IRIW 如表 5.10 所示，其中核 C1 与 C2 分别执行存储 S1 与 S2。假定核 C3 的加载 L1 观察到 S1（r1==NEW），核 C4 的 L3 观察到 S2（r3==NEW）。如果 C3 的 L2 加载到 0（r2==0），且 C4 的 L4 加载到 0（r4==0），会怎样？前者意味着核 C3 在看到 S2 之前看到存储 S1，而后者意味着 C4 在看到 S1 之前看到 S2。此时，存储 S1 与 S2 不仅是被“重排”，而是根本不存在存储的顺序，写原子性被违反。反之未必成立：正确处理 IRIW 并不自动意味着存储原子性。还有一些可能让你头疼并渴望 SC、TSO 或面向 DRF 的 SC 的事实：

- 写原子性蕴含因果性。例如在表 5.9 中，核 C2 观察到存储 S1，执行 FENCE，然后执行存储 S2。在写原子性下，这确保 C3 看到存储 S1 已完成。
- 因果性不蕴含写原子性。对于表 5.10，假定核 C1 与 C3 是一个多线程核的两个共享写缓冲区的线程上下文；核 C2 与 C4 同理。让 C1 把 S1 放入 C1–C3 写缓冲区，因此它只被 C3 的 L1 观察到。类似地，C2 把 S2 放入 C2–C4 写缓冲区，因此 S2 只被 C4 的 L3 观察到。让 C3 执行 L2、C4 执行 L4，且都在任一存储离开写缓冲区之前。这次执行违反写原子性。然而，利用表 5.9 的例子可以看出，这种设计提供因果性。

#tab([5.9], [因果性：如果我看到一个存储并告诉你，你必须也看到它吗？])[
  #table(
    columns: 3, align: (left, left, left), stroke: 0.5pt + luma(120), inset: 4.3pt,
      [*核 C1*], [*核 C2*], [*核 C3*],
      [#raw("S1: data1 = NEW;")], [], [#raw("/* 初始时 data1 与 data2 = 0 */")],
      [], [#raw("L1: r1 = data1;")], [],
      [], [#raw("B1: if (r1 ≠ NEW) goto L1;")], [],
      [], [#raw("F1: FENCE")], [],
      [], [#raw("S2: data2 = NEW;")], [],
      [], [], [#raw("L2: r2 = data2;")],
      [], [], [#raw("B2: if (r2 ≠ NEW) goto L2;")],
      [], [], [#raw("F2: FENCE")],
      [], [], [#raw("L3: r3 = data1; /* r3==NEW? */")],
  )
]

#tab([5.10], [IRIW 例子：存储必须有某种顺序吗？])[
  #table(
    columns: 4, align: (left, left, left, left), stroke: 0.5pt + luma(120), inset: 4.3pt,
      [*核 C1*], [*核 C2*], [*核 C3*], [*核 C4*],
      [#raw("S1: data1 = NEW;")], [#raw("S2: data2 = NEW;")], [], [#raw("/* 初始时 data1 = data2 = 0 */")],
      [], [], [#raw("L1: r1 = data1; /* NEW */")], [],
      [], [], [#raw("F1: FENCE")], [#raw("L3: r3 = data2; /* NEW */")],
      [], [], [#raw("L2: r2 = data2; /* NEW? */")], [#raw("F2: FENCE")],
      [], [], [], [#raw("L4: r4 = data1; /* NEW? */")],
  )
]

最后，XC 内存模型既是存储原子的，又保持因果性。我们先前已论证 XC 是存储原子的；XC 保持因果性，因为存储原子性蕴含因果性。

== 宽松内存模型案例研究

本节给出两个内存模型案例研究：RISC-V 的 RVWMO（RISC-V Weak Memory Order）与 IBM 的 Power 内存模型。

=== RISC-V 弱内存顺序（RVWMO）

RISC-V 实现了一种内存模型 RVWMO\ #footnote[RISC-V 还规定了称为 zTSO 的 TSO 变体，本节不讨论。]，它可以理解为释放一致性（RC）与 XC 的混合。与 XC 类似，RVWMO 用全局内存顺序（所有内存操作的全序）来定义，并具有多种变体的 FENCE 指令。与 RC 类似，加载和存储可以携带注解：加载指令可以携带 ACQUIRE 注解，存储指令可以携带 RELEASE 注解，RMW 指令可以标注 RELEASE、ACQUIRE，或者同时标注二者。下面概述 RVWMO 内存模型，解释 RVWMO 如何结合 XC 与 RC 的方面；我们还会讨论 RVWMO 在某些方面如何微妙地强于 XC，而在其他方面又弱于 XC。

*RELEASE/ACQUIRE 顺序。* ACQUIRE 注解有两类：ACQUIRE-RCpc 与 ACQUIRE-RCsc\ #footnote[PC 表示处理器一致性，SC 表示顺序一致性。PC（第 4.5 节）是 TSO 的不那么形式化的前身，没有 TSO 的写原子性性质。]。类似地，RELEASE 注解有两类：RELEASE-RCpc 与 RELEASE-RCsc。加载（存储）可以携带任一种 ACQUIRE（RELEASE）注解，而 RMW 只能携带 RCsc 注解。这些注解保持以下顺序：

- ACQUIRE → 加载、存储（ACQUIRE 指 ACQUIRE-RCsc 与 ACQUIRE-RCpc）；
- 加载、存储 → RELEASE（RELEASE 指 RELEASE-RCsc 与 RELEASE-RCpc）；
- RELEASE-RCsc → ACQUIRE-RCsc。

*FENCE 顺序。* RVWMO 有几种 FENCE 指令变体。其中有一条强 FENCE 指令 FENCE RW,RW\ #footnote[R 表示读（加载），W 表示写（存储）。]，它像 XC 中的 FENCE 一样强制加载、存储 → 加载、存储顺序。此外还有五种其他非平凡的组合：FENCE RW,W；FENCE R,RW；FENCE R,R；FENCE W,W；以及 FENCE.TSO。例如，FENCE R,R 只强制加载 → 加载顺序。FENCE.TSO 强制加载 → 加载、存储 → 存储以及加载 → 存储顺序，但不强制存储 → 加载顺序。

*一个例子。* 表 5.11 展示了一个同时使用 RELEASE-ACQUIRE 与 FENCE 顺序的例子。在核 C1 中，由于前者强制了 S1 → L1；在核 C2 中，由于后者强制了 S2 → L2。因此，二者结合确保 r1 和 r2 都不能读到 0。

#tab([5.11], [RVWMO：FENCE 与 RELEASE-ACQUIRE 顺序确保 r1 和 r2 都不能读到 0])[
  #table(
    columns: 3, align: (left, left, left), stroke: 0.5pt + luma(120), inset: 4.3pt,
      [*核 C1*], [*核 C2*], [*说明*],
      [#raw("S1: RELEASE-RCSC x = NEW;")], [#raw("S2: y = NEW;")], [初始时 x=y=0],
      [#raw("L1: ACQUIRE-RCSC r1 = y;")], [#raw("FENCE RW,RW;")], [],
      [], [#raw("L2: r2 = x;")], [],
  )
]

*依赖诱导的顺序。* RVWMO 在某些方面微妙地强于 XC：地址依赖、数据依赖和控制依赖可以在 RVWMO 中诱发内存顺序，而在 XC 中则不会。考虑表 5.12 的例子。核 C1 先向 data2 写入 NEW，然后设置 pointer 指向 data2 的位置（两次存储 S1 与 S2 通过 FENCE W,W 排序）。在核 C2 中，L1 把 pointer 的值加载到 r1，然后加载 L2 解引用 r1。尽管两个加载 L1 与 L2 没有被显式排序，RVWMO 隐式强制 L1 → L2，因为 L1 与 L2 之间存在地址依赖：L1 产生的值被 L2 解引用。

#tab([5.12], [地址依赖诱导的顺序。r1=&data2 且 r2=0 可以吗？])[
  #table(
    columns: 3, align: (left, left, left), stroke: 0.5pt + luma(120), inset: 4.3pt,
      [*核 C1*], [*核 C2*], [*说明*],
      [#raw("S1: data2 = NEW;")], [#raw("L1: r1 = pointer;")], [初始时 pointer = &data1，data1 = 0],
      [#raw("FENCE W,W")], [], [],
      [#raw("S2: pointer = &data2;")], [#raw("L2: r2 = *r1;")], [],
  )
]

考虑表 5.13 的例子，也称为加载缓冲（load buffering）。假定 x 和 y 初值都为 0。r1 和 r2 是否都可以被允许读出任意值（比如 42），凭空出现？有些令人惊讶的是，XC 并不禁止这种行为。因为 L1 与 S1 之间、L2 与 S2 之间都没有 FENCE，XC 不强制任何加载 → 存储顺序。这可能导致如下执行：

- S1 预测 L1 将读到 42，然后推测地向 y 写入 42；
- L2 从 y 读到 42 到 r2；
- S2 向 x 写入 42；
- L1 从 x 读到 42 到 r1，从而使最初的预测“正确”。

然而，RVWMO 通过隐式强制两个加载 → 存储顺序（L1 → S1 与 L2 → S2）来禁止这种行为，因为每个加载与其后的存储之间存在数据依赖：每个加载所读的值正是随后的存储所写的值。

#tab([5.13], [数据依赖诱导的顺序。r1 和 r2 能读到 42 吗？])[
  #table(
    columns: 3, align: (left, left, left), stroke: 0.5pt + luma(120), inset: 4.3pt,
      [*核 C1*], [*核 C2*], [*说明*],
      [#raw("L1: r1 = x;")], [#raw("L2: r2 = y;")], [初始时 x=y=0],
      [#raw("S1: y = r1;")], [#raw("S2: x = r2;")], [],
  )
]

类似地，RVWMO 还隐式强制加载与随后对该加载有控制依赖的存储之间的顺序。这是为了防止因果循环，例如表 5.14 所示：其中存储能够影响前面加载所读的值，而该加载决定该存储是否必须执行。

#tab([5.14], [控制依赖诱导的顺序。r1 读到 42，会导致 S1（间接地）影响自身执行吗？])[
  #table(
    columns: 3, align: (left, left, left), stroke: 0.5pt + luma(120), inset: 4.3pt,
      [*核 C1*], [*核 C2*], [*说明*],
      [#raw("L1: r1 = x;")], [#raw("L2: r2 = y;")], [初始时 x = y = 0],
      [#raw("B1: if r1 ≠ 42 return;")], [], [],
      [#raw("S1: y = 42;")], [#raw("S2: x = r2;")], [],
  )
]

值得注意的是，上述所有依赖都是句法依赖而非语义依赖，即是否存在依赖取决于寄存器的标识，而非实际的值。除地址、数据和控制之外，RVWMO 还强制“流水线依赖”以反映大多数处理器流水线实现的行为；对此的讨论超出本引论范围，读者可参考 RISC-V 规约 [31]。

*同一地址顺序。* 回想 XC 对同一地址的访问保持 TSO 排序规则。与 XC 一样，RVWMO 也强制加载 → 存储、存储 → 存储顺序，并且不强制对同一地址的存储 → 加载顺序。与 XC 不同的是，RVWMO 并非在所有情况下都强制对同一地址的加载 → 加载顺序；它仅在以下情况下强制：(a) 两个加载之间没有对同一地址的存储，并且 (b) 两个加载返回由不同存储写入的值。关于这一微妙之处的详细讨论，读者可参考 RISC-V 规约 [31]。

*RMW。* RISC-V 支持两类 RMW：原子内存操作（AMO）和加载保留/条件存储（LdR/StC）。AMO 来自单条指令（例如 fetch-and-increment），而 LdR/StC 实际上由两条独立指令组成：LdR 把值和保留（reservation）带入核，StC 仅在保留仍被持有时成功。两类 RMW 的原子性语义微妙不同。与 XC 的 RMW 类似，如果加载和存储在全局内存顺序中连续出现，则称 AMO 是原子的。LdR/StC 更弱。假定 LdR 读到由存储 s 产生的值；只要全局内存顺序中 s 与 StC 之间没有对同一地址的存储，就称该 LdR/StC 是原子的。

*总结。* 总之，RVWMO 是一种较新的宽松内存模型，结合了 XC 与 RC 的方面。关于详细的散文与形式化规约，读者可参考 RISC-V 规约 [31]。

=== IBM Power

IBM Power 实现了 Power 内存模型 [23]（尤其参见 Book II 第 1 章第 4.4 节与附录 B）。我们尝试在此给出 Power 内存模型的要点，但请读者参看 Power 手册以获得权威阐述，尤其是在用 Power 编程时。我们不像对 SC 那样给出表 5.5 形式的排序表，因为不敢保证能正确规定所有表项。我们只讨论普通可缓存内存（启用“Memory Coherence”，禁用“Write Through Required”，禁用“Caching Inhibited”），不讨论 I/O 空间等。PowerPC [24] 代表了当前 Power 模型更早的版本。初读本引论时，读者可以略读或跳过本节；这个内存模型比本引论此前介绍的模型复杂得多。

Power 提供一种表面上与 XC 相似的宽松模型，但有一些重要差异，包括以下方面。

第一，Power 中的存储是相对于其他核执行的，而不是相对于内存。当核 C2 对同一地址的任何加载都将看到新存储的值或后续存储的值，而不会看到被该存储覆盖的先前值时，称核 C1 的存储“相对于核 C2 已执行”。Power 确保：如果核 C1 用 FENCE 把存储 S1 排在 S2 之前、S2 排在 S3 之前，那么这三个存储将相对于每个其他核 Ci 按相同顺序执行。然而，在没有 FENCE 时，核 C1 的存储 S1 可能相对于核 C2 已执行，但尚未相对于 C3 执行。因此，Power 不保证像 XC 那样创建全内存顺序（$<_(italic(m))$）。

第二，Power 中的一些 FENCE 被定义为*累积的*（cumulative）。设核 C2 执行一些内存访问 $X_1, X_2, ...$，然后一条 FENCE，然后一些内存访问 $Y_1, Y_2, ...$。令集合 $X = {X_i}$，集合 $Y = {Y_i}$。（Power 手册分别称它们为集合 A 和 B。）定义“累积”包含三件事：(a) 把其他核的、排在 FENCE 之前的内存访问加入集合 X（例如，如果核 C1 的存储 S1 在 C2 的 FENCE 之前相对于核 C2 执行，则把 S1 加入 X）；(b) 把其他核的、通过数据依赖、控制依赖或另一条 FENCE 排在 FENCE 之后的内存访问加入集合 Y；(c) 递归向后应用 (a)（例如对于先前与核 C1 有序访问的核），并递归向前应用 (b)。（XC 中的 FENCE 也是累积的，但其累积行为由 XC 的全内存顺序自动提供，而非由 FENCE 专门提供。）

第三，Power 有三种 FENCE（对 I/O 内存还有更多），而 XC 只有一种 FENCE。

- SYNC 或 HWSYNC（“HW”意为“重量级”，“SYNC”代表“同步”）把所有 X 访问排在所有 Y 访问之前，并且是累积的。
- LWSYNC（“LW”意为“轻量级”）把 X 中的加载排在 Y 中的加载之前，把 X 中的加载排在 Y 中的存储之前，并把 X 中的存储排在 Y 中的存储之前。LWSYNC 是累积的。注意，LWSYNC 不把 X 中的存储排在 Y 中的加载之前。
- ISYNC（“I”意为“指令”）有时用于对同一核的两个加载排序，但它不是累积的，而且尽管名字如此，它不像 HWSYNC 和 LWSYNC 那样是一条 FENCE，因为它排序的是指令而不是内存访问。因此，我们在例子中不使用 ISYNC。

第四，Power 在某些情况下即使没有 FENCE 也会对访问排序。例如，如果加载 L1 得到的值被用于计算后续加载 L2 的有效地址，则 Power 把加载 L1 排在加载 L2 之前。又如，如果加载 L1 得到的值被用于计算后续存储 S2 的有效地址或数据值，则 Power 把加载 L1 排在存储 S2 之前。

表 5.15 展示了 Power 的 LWSYNC 的作用。核 C1 执行一条 LWSYNC，把数据存储 S1 与 S2 排在 S3 之前。注意 LWSYNC 并不对存储 S1 与 S2 彼此排序，但这并不需要。这里 LWSYNC 提供了足够的顺序，因为它把 X 中的存储（S1 与 S2）排在 Y 中的存储（S3）之前。类似地，核 C2 在其条件分支 B1 之后执行一条 LWSYNC，确保加载 L1 完成且 r1 被赋为 SET 之后，加载 L2 与 L3 才执行。不需要 HWSYNC，因为两个核都不需要把存储排在加载之前。

表 5.16 展示了 Power 的 HWSYNC 在 Dekker 算法关键部分的作用。HWSYNC 确保核 C1 的存储 S1 在加载 L1 之前，核 C2 的存储 S2 在加载 L2 之前。这防止执行以 r1=0 且 r2=0 终止。使用 LWSYNC 不能防止该执行，因为 LWSYNC 不把较早的存储排在较晚的加载之前。

如表 5.17 所示，Power 的 LWSYNC 可用于使表 5.9 的因果性例子表现合理（即 r3 总是被置为 NEW）。LWSYNC F1 仅在加载 L1 看到 data1 的新值之后执行，这意味着存储 S1 已相对于核 C2 执行。LWSYNC F1 通过累积性质把 S1 相对于核 C2 排在 S2 之前。LWSYNC F2 仅在加载 L2 看到 data2 的新值之后执行，这意味着存储 S2 已相对于核 C3 执行。累积性质还确保存储 S1 已在 S2 之前相对于核 C3 执行（因为 LWSYNC F1）。最后，LWSYNC F2 把加载 L2 排在 L3 之前，确保 r3 取得值 NEW。

#tab([5.15], [Power 使用 LWSYNC 确保 r2 与 r3 总是取得 NEW])[
  #table(
    columns: 3, align: (left, left, left), stroke: 0.5pt + luma(120), inset: 4.2pt,
      [*核 C1*], [*核 C2*], [*说明*],
      [#raw("S1: data1 = NEW;")], [], [#raw("/* 初始时 data1 与 data2 = 0 且 flag ≠ SET */")],
      [#raw("S2: data2 = NEW;")], [], [],
      [#raw("F1: LWSYNC")], [], [#raw("/* 确保 S1 和 S2 在 S3 之前 */")],
      [#raw("S3: flag = SET;")], [#raw("L1: r1 = flag;")], [#raw("/* 自旋循环：L1 与 B1 可重复多次 */")],
      [], [#raw("B1: if (r1 ≠ SET) goto L1;")], [],
      [], [#raw("F2: LWSYNC")], [#raw("/* 确保 B1 在 L2 与 L3 之前 */")],
      [], [#raw("L2: r2 = data1;")], [],
      [], [#raw("L3: r3 = data2;")], [],
  )
]

#tab([5.16], [Power 使用 HWSYNC 确保 r1 与 r2 都不会被置为 0])[
  #table(
    columns: 3, align: (left, left, left), stroke: 0.5pt + luma(120), inset: 4.2pt,
      [*核 C1*], [*核 C2*], [*说明*],
      [#raw("S1: x = NEW;")], [#raw("S2: y = NEW;")], [#raw("/* 初始时 x = 0 且 y = 0 */")],
      [#raw("F1: HWSYNC")], [#raw("F2: HWSYNC")], [#raw("/* 确保 S1 在 Li 之前（i = 1,2）*/")],
      [#raw("L1: r1 = y;")], [#raw("L2: r2 = x;")], [],
  )
]

#tab([5.17], [Power 使用 LWSYNC 确保因果性（r3 == NEW）])[
  #table(
    columns: 3, align: (left, left, left), stroke: 0.5pt + luma(120), inset: 4.2pt,
      [*核 C1*], [*核 C2*], [*核 C3*],
      [#raw("S1: data1 = NEW;")], [], [#raw("/* 初始时 data1 与 data2 = 0 */")],
      [], [#raw("L1: r1 = data1;")], [],
      [], [#raw("B1: if (r1 ≠ NEW) goto L1;")], [],
      [], [#raw("F1: LWSYNC")], [],
      [], [#raw("S2: data2 = NEW;")], [],
      [], [], [#raw("L2: r2 = data2;")],
      [], [], [#raw("B2: if (r2 ≠ NEW) goto L2;")],
      [], [], [#raw("F2: LWSYNC")],
      [], [], [#raw("L3: r3 = data1; /* r3 == NEW? */")],
  )
]

如表 5.18 所示，Power 的 HWSYNC 可用于使表 5.10 的独立读独立写（IRIW）例子表现合理（即禁止结果 r1==NEW、r2==0、r3==NEW 且 r4==0）。使用 LWSYNC 不够。例如，核 C3 的 F1 HWSYNC 必须累积地把核 C1 的存储 S1 排在核 C3 的加载 L2 之前。

观察 Power 内存模型的另一种方式是规定使 Power 表现如 SC 所需的 FENCE。可以通过在每对访问内存的指令之间插入一条 HWSYNC 把 Power 限制为 SC 执行\ #footnote[当使用多种访问大小时，FENCE 无法在 IBM Power 上恢复 SC [19]。]。以上是思想实验，绝不是获得 Power 良好性能的推荐方法。

#tab([5.18], [Power 在 IRIW 例子中使用 HWSYNC])[
  #table(
    columns: 4, align: (left, left, left, left), stroke: 0.5pt + luma(120), inset: 4.2pt,
      [*核 C1*], [*核 C2*], [*核 C3*], [*核 C4*],
      [#raw("S1: data1 = NEW;")], [#raw("S2: data2 = NEW;")], [], [#raw("/* 初始时 data1 = data2 = 0 */")],
      [], [], [#raw("L1: r1 = data1; /* NEW */")], [#raw("L3: r3 = data2; /* NEW */")],
      [], [], [#raw("F1: HWSYNC")], [#raw("F2: HWSYNC")],
      [], [], [#raw("L2: r2 = data2; /* NEW? */")], [#raw("L4: r4 = data1; /* NEW? */")],
  )
]

== 进一步阅读与商业宽松内存模型

=== 学术文献

以下是浩瀚宽松内存一致性文献中的一些亮点。最早发展的宽松模型之一是 Dubois 等人 [18] 的弱顺序（weak ordering）。Adve 与 Hill 把弱顺序推广为“面向 DRF 的 SC”[3, 4] 中对程序员严格必要的顺序。Gharachorloo 等人 [20] 发展了释放一致性，以及“正确标记”（可视为“面向 DRF 的 SC”的推广）和允许同步操作遵循 TSO 的模型（“RCPC”）。Adve 与 Gharachorloo [2] 撰写了一篇具有开创性的内存模型教程，总结了 20 世纪 90 年代中期的最新技术。

据我们所知，Meixner 与 Sorin [29] 最先证明：用一个受特定规则支配的重排单元把核与缓存一致内存系统分隔开，所实现的宽松内存模型是正确的。

=== 商业模型

除 Power [23] 外，商业宽松内存模型还包括 Alpha [33]、SPARC RMO [34] 与 ARM [9, 10]。

Alpha [33] 已基本过时，但与 XC 一样假定全内存顺序。Alpha 仍有一定重要性，因为它对 Linux 同步有很大影响，因为 Linux 曾在 Alpha 上运行 [28]（尤其参见第 12 章与附录 C）。McKenney [28] 指出，Alpha 甚至不对两个加载排序，即使第一个加载提供了第二个加载的有效地址。更一般地，McKenney 的在线书是了解 Linux 同步及其与内存一致性模型交互的很好来源。Alglave 等人 [8] 为同样的问题提供了形式化且可执行的模型。

SPARC 宽松内存顺序（RMO）[34] 也像 XC 那样提供全内存顺序。尽管 SPARC 允许操作系统在 TSO、PSO 与 RMO 之间选择内存模型，但当前所有 SPARC 实现在所有情况下都以 TSO 运行。TSO 是 PSO 与 RMO 的合法实现，因为它严格更强。

ARMv7 [9, 10] 提供的精神上类似于 IBM Power 的内存模型。与 Power 一样，它似乎不保证全内存顺序。与 Power 一样，ARM 有多种 FENCE，包括可以排序所有内存访问或只排序存储的数据内存屏障，以及像 Power 的 ISYNC 那样的指令同步屏障，还有用于 I/O 操作的其他 FENCE。对于 ARMv8 [11]，ARM 转向了提供全内存顺序的多副本原子内存模型。该模型精神上类似于 RISC-V 的 RVWMO\ #footnote[但定义于 RVWMO 被规定之前。]，允许加载和存储携带 ACQUIRE 与 RELEASE 注解。

== 比较内存模型

=== 宽松内存模型之间及其与 TSO 和 SC 的关系

回想：如果所有 X 执行（实现）也都是 Y 执行（实现），但反之不成立，则内存一致性模型 Y 严格比内存一致性模型 X 更宽松（更弱）。两种内存一致性模型也可能不可比，因为二者都允许对方所禁止的执行（实现）。

图 5.5 重复了上一章的一张图，其中 Power 替换了先前未指定的 MC1，而 MC2 可以是 Alpha、ARM、RMO 或 XC。它们如何比较？

- Power 比 TSO 更宽松，TSO 比 SC 更宽松。
- Alpha、ARM、RMO 与 XC 比 TSO 更宽松，TSO 比 SC 更宽松。
- 在有人证明一方比另一方更宽松或二者等价之前，假定 Power 相对于 Alpha、ARM、RMO 和 XC 不可比。

Mador-Haim 等人 [26] 开发了一种自动比较内存一致性模型（包括 SC、TSO 与 RMO）的技术，但没有考虑 ARM 或 Power。ARM 与 Power 可能等价，但我们在等待证明。

=== 宽松模型有多好？

如上一章所讨论，好的内存一致性模型应当具备 Sarita Adve 的 3P 加上我们的第四个 P。

- *可编程性：* 对于使用“面向 DRF 的 SC”的人而言，宽松模型的可编程性可以接受；深入理解宽松模型（例如为编写编译器和运行时系统）则很困难。
- *性能：* 宽松内存模型可以提供比 TSO 更好的性能，但对许多核微体系结构而言差距更小。
- *可移植性：* 停留在“面向 DRF 的 SC”内进行移植是可控的；触及宽松模型（尤其是不可比模型）的极限则很难。
- *精确性：* 许多宽松模型只有非形式化定义，而且宽松模型的形式化定义往往晦涩难懂。

底线是……没有简单的底线。

#fig([5.5], [比较内存一致性模型。])[
  #set par(first-line-indent: 0em)
  // 维恩图几何与图 4.5 一致（按原书比例重排：TSO 圆位于交集上部）
  #let _venn55() = canvas({
    import draw: *
    rect((0.0, 0.0), (5.4, 4.3), fill: none, stroke: 0.5pt + luma(120))
    circle((2.61, 2.20), radius: 1.51, stroke: 0.5pt)
    circle((3.35, 2.20), radius: 1.51, stroke: 0.5pt)
    circle((3.02, 2.63), radius: 0.946, stroke: 0.5pt)
    circle((3.02, 3.25), radius: 0.443, stroke: 0.5pt)
    content((1.42, 2.20), anchor: "center", text(size: 7.2pt)[Power])
    content((4.52, 2.20), anchor: "center", text(size: 7.2pt)[MC2])
    content((3.02, 3.25), anchor: "center", text(size: 7.2pt)[SC])
    content((3.02, 2.28), anchor: "center", text(size: 7.4pt)[TSO])
    content((2.97, 0.95), anchor: "center", text(size: 7.6pt)[ALL])
  })
  #align(center)[
    #grid(
      columns: 2, column-gutter: 1cm,
      {
        _venn55()
        [#align(center, text(size: 8.5pt)[(a) 执行])]
      },
      {
        _venn55()
        [#align(center, text(size: 8.5pt)[(b) 实现（与 (a) 相同）])]
      },
    )
  ]
]

== 高级语言模型

前两章和本章到目前为止讨论的都是硬件与底层软件接口处的内存一致性模型，讨论 (a) 软件作者应当期待什么，以及 (b) 硬件实现者可以做什么。

为高级语言（HLL）定义内存模型也很重要，规定 (a) HLL 软件作者应当期待什么，以及 (b) 编译器、运行时系统和硬件实现者可以做什么。图 5.6 图示了 (a) 高级语言与 (b) 底层内存模型之间的区别。

由于许多 HLL 是在很大程度上单线程的世界中出现的，它们的规约省略了内存模型。（你还记得 Kernighan 与 Ritchie [25] 中的内存模型吗？）Java 可能是首个具有内存模型的主流语言，但其第一版有一些问题 [30]。

不过近来，Java [27] 与 C++ [14] 的内存模型已被重新规定。幸运的是，两个模型的基石都是熟悉的“面向 DRF 的 SC”[3]——部分归功于 Sarita Adve 共同撰写了这三篇论文。为了允许同步竞争（但不允许数据竞争），当变量可能竞争时，程序员必须用 `atomic` 之类关键字把变量标记为同步，或者用 Java 的类监视器 `synchronized` 方法隐式创建同步锁。在所有情况下，只要无数据竞争程序遵守 SC，实现就可以自由地重排引用。

特别地，实现可以重排或消除同步访问之间的内存访问。图 5.7 给出了一个例子。图 5.7(a) 给出 HLL 代码，图 5.7(b) 与 (c) 展示核 C1 上的执行：分别是不做寄存器分配，以及把变量 A 分配到寄存器 r1，使加载 L3 被重排并与加载 L1 合并。这种重排是正确的，因为借助“面向 DRF 的 SC”，没有其他线程“能偷看”。除寄存器分配外，许多（即使不是大多数）编译器和运行时优化——例如常量传播、公共子表达式消除、循环分裂/融合、循环不变量代码外提、软件流水线和指令调度——都可以重排内存访问。因为“面向 DRF 的 SC”允许这些优化，编译器和运行时系统可以生成性能与单线程代码相当的代码。

如果 HLL 程序意外地或有意地存在数据竞争呢？或者专家程序员希望利用应用知识对同步操作施加最小顺序（甚至无顺序）呢？在这种情况下，另一个线程可能观察到非 SC 执行。对于图 5.7，核 C2（未显示）可以更新 A 和 C，而核 C1 观察到对 C 的更新，却看不到已被寄存器分配的 A 的更新。这次执行在 HLL 层面违反了 SC。

更一般地，存在数据竞争或非 SC 同步操作时，线程能观察到什么的界限在哪里？具体而言，Java 要求对所有程序提供安全保证；C++ 出于性能考虑支持多种弱于 SC 的同步操作（称为低级原子操作）。因此，Java 和 C++ 必须规定所有情况下的行为，目标如下：

+ 允许高性能 DRF 程序的所有优化；
+ 明确地规定所有程序的允许行为；
+ 使这一明确规约保持简单。

#fig([5.6], [(a) 高级语言（HLL）与 (b) 硬件内存模型。])[
  #canvas({
    import draw: *
    // 按原书 5.6 的布局比例重排（图宽约 10.5 cm）
    // (a) 高级语言层：两个胶囊形程序框及其下方各自的粗分界线
    content((2.81, 4.45), anchor: "center", text(size: 8pt)[(a)])
    rect((3.85, 4.68), (6.50, 5.18), radius: 0.25, fill: white, stroke: 0.5pt + luma(100))
    content((5.18, 4.93), anchor: "center", text(size: 8pt)[C++ 程序])
    rect((7.43, 4.68), (10.08, 5.18), radius: 0.25, fill: white, stroke: 0.5pt + luma(100))
    content((8.76, 4.93), anchor: "center", text(size: 8pt)[Java 程序])
    line((3.49, 4.42), (6.88, 4.42), stroke: 2pt + luma(20))
    line((7.10, 4.42), (10.50, 4.42), stroke: 2pt + luma(20))
    // 编译器、运行时与底层程序
    content((0.35, 2.93), anchor: "west", text(size: 8pt)[(b)])
    rect((0.58, 3.13), (3.20, 3.63), radius: 0.25, fill: white, stroke: 0.5pt + luma(100))
    content((1.89, 3.38), anchor: "center", text(size: 7.6pt)[底层程序])
    content((5.19, 3.75), anchor: "center", text(size: 8pt)[C++ 编译器])
    rect((7.22, 3.60), (10.29, 4.08), fill: white, stroke: 0.5pt + luma(100))
    content((8.76, 3.84), anchor: "center", text(size: 7.8pt)[Java 编译器])
    rect((7.22, 3.01), (10.29, 3.50), fill: white, stroke: 0.5pt + luma(100))
    content((8.76, 3.255), anchor: "center", text(size: 7.8pt)[Java 运行时])
    // 底层内存模型分界粗条与硬件
    line((0.48, 2.78), (10.50, 2.78), stroke: 2pt + luma(20))
    rect((0.51, 1.94), (10.39, 2.59), fill: white, stroke: 0.5pt + luma(100))
    content((5.45, 2.265), anchor: "center", text(size: 8pt)[硬件])
  })
]

#fig([5.7], [寄存器分配影响内存顺序。])[
  #canvas({
    import draw: *
    let box-stroke = 0.5pt + luma(80)
    let dash = (paint: luma(50), thickness: 0.5pt, dash: "dashed")
    // 左栏：总标题框与 (a)(b)(c) 三个代码框（原图用衬线等宽外形的边框行）
    rect((0.18, 8.50), (3.5, 8.96), fill: white, stroke: box-stroke)
    content((0.36, 8.73), anchor: "west", text(size: 8.4pt)[核 C1 的各种变体])
    // (a) 高级语言
    rect((0.18, 6.92), (3.5, 8.28), fill: white, stroke: box-stroke)
    content((0.36, 7.98), anchor: "west", text(size: 8.4pt)[(a) 高级语言])
    content((0.42, 7.64), anchor: "west", text(size: 8.3pt)[B = 2*A;])
    content((0.42, 7.32), anchor: "west", text(size: 8.3pt)[D = C - A;])
    // (b) 朴素实现
    rect((0.18, 3.86), (3.5, 6.62), fill: white, stroke: box-stroke)
    content((0.36, 6.34), anchor: "west", text(size: 8.4pt)[(b) 朴素实现])
    let b-lines = (
      "L1: r1 = A;", "X1: r2 = 2*r1;", "S1: B = r2;", "L2: r3 = C;",
      "L3: r1 = A;", "X2: r2 = r3 - r1;", "S2: D = r2;",
    )
    for (i, s) in b-lines.enumerate() {
      content((0.42, 6.02 - i * 0.33), anchor: "west", text(size: 8.3pt, s))
    }
    // (c) 寄存器分配
    rect((0.18, 0.78), (3.5, 3.68), fill: white, stroke: box-stroke)
    content((0.36, 3.4), anchor: "west", text(size: 8.4pt)[(c) 寄存器分配])
    let c-lines = (
      "L1, L3: r1 = A;", "X1: r2 = 2*r1;", "S1: B = r2;", "L2: r3 = C;",
      "/* L3: r1 = A; moved */", "X2: r2 = r3 - r1;", "S2: D = r2;",
    )
    for (i, s) in c-lines.enumerate() {
      content((0.42, 3.08 - i * 0.33), anchor: "west", text(size: 8.3pt, s))
    }
    // 右栏上方：朴素实现的程序顺序与内存顺序
    content((5.6, 8.72), anchor: "center", text(size: 7.4pt)[程序顺序 (<#_op[p])])
    content((9.85, 8.72), anchor: "center", text(size: 7.4pt)[内存顺序 (<#_op[m])])
    line((5.55, 8.45), (5.55, 5.48), mark: (end: "stealth"), stroke: 0.5pt)
    line((9.85, 8.45), (9.85, 5.35), mark: (end: "stealth"), stroke: 1.3pt)
    let top-ops = (
      "L1: r1 = A", "S1: B = r2", "L2: r3 = C", "L3: r1 = A", "S2: D = r2",
    )
    for (i, s) in top-ops.enumerate() {
      let yy = 8.0 - i * 0.5
      content((5.78, yy), anchor: "west", text(size: 8pt, s))
      line((5.62, yy - 0.25), (9.78, yy - 0.25), mark: (end: "stealth"), stroke: dash)
    }
    // 右栏下方：寄存器分配后的内存顺序（L3 加载上移合并到 L1 之后）
    line((5.55, 5.12), (5.55, 1.02), mark: (end: "stealth"), stroke: 0.5pt)
    line((9.85, 5.02), (9.85, 0.88), mark: (end: "stealth"), stroke: 1.3pt)
    let bot-ops = (
      "L1: r1 = A", "S1: B = r2", "L2: r3 = C", "L3: r1 = A", "S2: D = r2",
    )
    for (i, s) in bot-ops.enumerate() {
      let yy = 4.75 - i * 0.6
      content((5.78, yy), anchor: "west", text(size: 8pt, s))
      let ay = yy - 0.25
      if i == 3 {
        // L3 的加载被上移到 L1 之后：折线从本行出发，斜向上插到 L3 应在的位置
        line((5.62, ay), (6.95, ay), (9.78, 4.38), mark: (end: "stealth"), stroke: dash)
      } else {
        line((5.62, ay), (9.78, ay), mark: (end: "stealth"), stroke: dash)
      }
    }
  })
]

在我们看来，2005 年的 Java 内存模型取得了实质性进展：可以说在第 (2) 点取得成功，在第 (1) 点大体成功——它禁止了一些编译器优化 [32]——但在第 (3) 点没有成功。幸运的是，大多数程序员可以使用“面向 DRF 的 SC”，而不必承受 Java 内存模型“黑暗角落”的后果。然而，编译器和运行时软件的作者必须在某种程度上面对它们。考虑这样一个必须理解的“黑暗角落”：无论怎样优化，对地址 A 的加载必须总是返回某个时刻（也许在初始化时）存入地址 A 的值，而不是像表 5.13 所示那样“凭空出现”的值。遗憾的是，这并不是必须面对的复杂性的唯一例子 [12]。

满足上述全部三项要求仍然是一个开放问题，在 C++ 背景下正被积极研究 [13, 17]。

#keybox([回顾小测验问题 5])[
  相对于高级语言一致性模型（例如 Java）编写了正确同步代码的程序员，无需考虑体系结构的内存一致性模型。对还是错？

  *答案：* 视情况而定。对于典型的应用层程序员，答案为“对”，因为他们的程序表现得符合预期（期望 SC）。对于编译器和运行时系统的程序员，答案为“错”。
]

因此，Java 与 C++ 等 HLL 采用“面向 DRF 的 SC”这一宽松内存模型方法。当这些 HLL 在硬件上运行时，硬件的内存模型是否也应当宽松？一方面，(a) 宽松硬件可以提供最佳性能，(b) 编译器和运行时软件只需把 HLL 的同步操作转换为特定硬件的底层同步操作和 FENCE，以提供必要的顺序。另一方面，(a) SC 与 TSO 可以提供良好性能，(b) 编译器和运行时软件可以生成更可移植的代码，而无需因不可比内存模型产生 FENCE。尽管争论尚未定论，但很明显：宽松的 HLL 模型并不要求宽松的硬件。

#heading(level: 2, numbering: none)[参考文献]

#refs-list[
[1] *(Don’t) Do It Yourself: Weak Memory Models.* http://diy.inria.fr/

[2] S. V. Adve and K. Gharachorloo. Shared memory consistency models: A tutorial. *IEEE Computer*, 29(12):66–76, December 1996. DOI: 10.1109/2.546611.

[3] S. V. Adve and M. D. Hill. Weak ordering—a new definition. In *Proc. of the 17th Annual International Symposium on Computer Architecture*, pp. 2–14, May 1990. DOI: 10.1109/isca.1990.134502.

[4] S. V. Adve and M. D. Hill. A unified formalization of four shared-memory models. *IEEE Transactions on Parallel and Distributed Systems*, June 1993. DOI: 10.1109/71.242161.

[5] S. V. Adve, M. D. Hill, B. P. Miller, and R. H. B. Netzer. Detecting data races on weak memory systems. In *Proc. of the 18th Annual International Symposium on Computer Architecture*, pp. 234–43, May 1991. DOI: 10.1145/115952.115976.

[6] J. Alglave, L. Maranget, S. Sarkar, and P. Sewell. Fences in weak memory models. In *Proc. of the International Conference on Computer Aided Verification*, July 2010. DOI: 10.1007/978-3-642-14295-6_25.

[7] J. Alglave, L. Maranget, S. Sarkar, and P. Sewell. Litmus: Running tests against hardware. In *Proc. of the International Conference on Tools and Algorithms for the Construction and Analysis of Systems*, March 2011. DOI: 10.1007/978-3-642-19835-9_5.

[8] J. Alglave, L. Maranget, P. E. McKenney, A. Parri, and A. Stern. Frightening small children and disconcerting grown-ups: Concurrency in the Linux kernel. In *ASPLOS*, 2018. DOI: 10.1145/3296957.3177156.

[9] ARM. *ARM Architecture Reference Manual, ARMv7-A and ARMv7-R Edition Errata Markup.* Downloaded January 13, 2011.

[10] ARM. *ARM v7A+R Architectural Reference Manual.* Available from ARM Ltd.

[11] ARM. *ARM v8 Architectural Reference Manual.* Available from ARM Ltd.

[12] M. Batty, K. Memarian, K. Nienhuis, J. Pichon-Pharabod, and P. Sewell. The problem of programming language concurrency semantics. In *ESOP*, 2015. DOI: 10.1007/978-3-662-46669-8_12.

[13] M. Batty, S. Owens, S. Sarkar, P. Sewell, and T. Weber. Mathematizing C++ concurrency. In *POPL*, 2011. DOI: 10.1145/1926385.1926394.

[14] H.-J. Boehm and S. V. Adve. Foundations of the C++ concurrency memory model. In *Proc. of the Conference on Programming Language Design and Implementation*, June 2008. DOI: 10.1145/1375581.1375591.

[15] H. W. Cain and M. H. Lipasti. Memory ordering: A value-based approach. In *Proc. of the 31st Annual International Symposium on Computer Architecture*, June 2004. DOI: 10.1109/isca.2004.1310766.

[16] L. Ceze, J. Tuck, P. Montesinos, and J. Torrellas. BulkSC: Bulk enforcement of sequential consistency. In *Proc. of the 34th Annual International Symposium on Computer Architecture*, June 2007. DOI: 10.1145/1250662.1250697.

[17] S. Chakraborty and V. Vafeiadis. Grounding thin-air reads with event structures. In *POPL*, 2019. DOI: 10.1145/3290383.

[18] M. Dubois, C. Scheurich, and F. A. Briggs. Memory access buffering in multiprocessors. In *Proc. of the 13th Annual International Symposium on Computer Architecture*, pp. 434–42, June 1986. DOI: 10.1145/285930.285991.

[19] S. Flur, S. Sarkar, C. Pulte, K. Nienhuis, L. Maranget, K. E. Gray, A. Sezgin, M. Batty, and P. Sewell. Mixed-size concurrency: ARM, POWER, C/C++11, and SC. In *Proc. of the 44th ACM SIGPLAN Symposium on Principles of Programming Languages*, pp. 429–442, January 2017. DOI: 10.1145/3009837.3009839.

[20] K. Gharachorloo, D. Lenoski, J. Laudon, P. Gibbons, A. Gupta, and J. Hennessy. Memory consistency and event ordering in scalable shared-memory. In *Proc. of the 17th Annual International Symposium on Computer Architecture*, pp. 15–26, May 1990. DOI: 10.1109/isca.1990.134503.

[21] C. Gniady, B. Falsafi, and T. Vijaykumar. Is SC + ILP = RC? In *Proc. of the 26th Annual International Symposium on Computer Architecture*, pp. 162–71, May 1999. DOI: 10.1109/isca.1999.765948.

[22] M. D. Hill. Multiprocessors should support simple memory consistency models. *IEEE Computer*, 31(8):28–34, August 1998. DOI: 10.1109/2.707614.

[23] IBM. *Power ISA Version 2.06 Revision B.* http://www.power.org/resources/downloads/PowerISA_V2.06B_V2_PUBLIC.pdf, July 2010.

[24] IBM Corporation. *Book E: Enhanced PowerPC Architecture*, Version 0.91, July 21, 2001.

[25] B. W. Kernighan and D. M. Ritchie. *The C Programming Language*, 2nd ed., Prentice Hall, 1988.

[26] S. Mador-Haim, R. Alur, and M. M. K. Martin. Generating litmus tests for contrasting memory consistency models. In *Proc. of the 22nd International Conference on Computer Aided Verification*, July 2010. DOI: 10.1007/978-3-642-14295-6_26.

[27] J. Manson, W. Pugh, and S. V. Adve. The Java memory model. In *Proc. of the 32nd Symposium on Principles of Programming Languages*, January 2005. DOI: 10.1145/1040305.1040336.

[28] P. E. McKenney. *Is Parallel Programming Hard, And, If So, What Can You Do About It?* 2011.

[29] A. Meixner and D. J. Sorin. Dynamic verification of memory consistency in cache-coherent multithreaded computer architectures. In *Proc. of the International Conference on Dependable Systems and Networks*, pp. 73–82, June 2006. DOI: 10.1109/dsn.2006.29.

[30] W. Pugh. The Java memory model is fatally flawed. *Concurrency: Practice and Experience*, 12(1):1–11, 2000.

[31] The RISC-V Instruction Set Manual, Volume I: Unprivileged ISA. https://github.com/riscv/riscv-isa-manual/releases/download/draft-20190521-21c6a14/riscv-spec.pdf DOI: 10.21236/ada605735.

[32] J. Ševčík and D. Aspinall. On validity of program transformations in the Java memory model. In *ECOOP*, 2008. DOI: 10.1007/978-3-540-70592-5_3.

[33] R. L. Sites, Ed. *Alpha Architecture Reference Manual.* Digital Press, 1992.

[34] D. L. Weaver and T. Germond, Eds. *SPARC Architecture Manual (Version 9).* PTR Prentice Hall, 1994.
]
