#import "../style.typ": *
#import "../tables.typ": *

= 内存一致性模型与缓存一致性的规约与验证

至此，我们大概已经说服你：一致性模型与缓存一致性协议既复杂又微妙。本章讨论严格规约一致性模型与一致性协议并探索其允许行为的方法；也讨论规约其实现并验证其正确性的方法。

我们先简要概述规约并发系统的两种方法——操作语义法与公理化方法——重点是如何用这些方法规约一致性模型与一致性协议（第 11.1 节）。给定形式化一致性规约，讨论如何自动探索其行为（第 11.2 节）。最后简要巡览实现验证，涵盖形式化方法与基于测试的方法（第 11.3 节）。

== 规约

规约充当系统使用者与其实现者之间的契约，精确定义系统合法行为的集合。规约回答的问题是：系统允许哪些行为？相反，实现回答：系统如何强制所规定的行为？

所谓行为是什么？系统通过一组动作与用户（或环境）交互：(1) 输入动作：从用户到系统的动作；(2) 内部动作：发生在系统内部的动作；(3) 输出动作：从系统到用户的动作。其中只有输入与输出动作对用户可观察——内部动作不可观察。因此，可观察输入与输出动作的序列定义系统行为。我们关心两类行为性质：安全性与活性。

安全性性质断言坏事不应发生——即规定哪些可观察动作序列合法。对并发系统，由于非确定性，通常有多个合法序列。然而安全性不足以完整规约系统。考虑一个接受输入动作后简单停机的系统：虽然它没有表现出任何坏事，但显然没有用。因此规约还包含活性，断言好事最终必须发生。

在解释如何形式化规约行为之前，先考虑一致性模型与一致性协议的可观察动作是什么。

*一致性模型：可观察动作与行为。* 内存一致性模型是软件（用户）与硬件（实现者）之间的契约。给定包含每线程加载和存储序列的多线程程序，内存模型规定每次加载必须返回什么值。因此，相关输入动作是加载和存储（及其相关参数，包括处理器核 ID、地址，以及存储情况下要存储的值）。输出动作是响应加载返回的值。这些可观察动作（存储、加载以及返回的值）的序列表示内存一致性模型的行为。

*一致性协议：可观察动作与行为。* 回想处理器核流水线与一致性协议交互以共同强制所需内存一致性模型。因此，一致性协议的“用户”是通过两个输入动作与之交互的流水线：(1) 对程序中每次加载的 read-request；(2) 对程序中每次存储的 write-request。一致性协议输出动作是：(1) 为每次 read-request 返回值的 read-return；(2) 仅作为写确认的 write-return（流水线必须知道写何时完成）。这些可观察动作的序列表示一致性协议外部可观察的行为。

这里重要的是注意一致性协议与一致性模型中可观察内容的区别。在前者中，read-request 或 write-request 返回的瞬间是可观察的；而对一致性模型，加载或存储返回的瞬间不可观察——只有加载返回的值可观察。

接下来讨论规约系统行为的两大方法：操作语义法与公理化方法。前者用抽象参考实现描述系统，后者用数学公理描述系统行为。

=== 操作语义规约

操作语义规约用参考实现（通常以状态机形式表达）描述系统行为。参考实现表现出的行为（即输入/输出动作序列）定义系统所有合法行为的集合。操作模型通常使用内部状态与内部动作约束系统行为，从而确保安全性。操作模型中的活性取决于状态变化最终必须发生这一事实；通常活性用时间逻辑 [31] 书写的数学公理在外部（状态机规约之外）表达。

*操作地规约一致性模型与一致性协议。* 一致性模型可以用抽象实现操作地规约。与真实对应物一样，抽象实现通常既有处理器核流水线组件，也有内存系统组件。回想内存系统组件与一致性协议接口相同（即可观察动作集合相同：read-request、read-return、write-request、write-return），它规约一致性协议。

下面描述顺序一致性（SC）的两个操作模型。两个模型有相同的流水线组件，但内存系统组件不同——前者规约不依赖一致性的一致性协议，后者规约一致性导向的一致性协议。这使我们能操作地刻画二者差异。

*SC 操作规约 1：顺序流水线 + 原子内存。* 操作 SC 规约的一个例子类似于第 3.6 节描述的朴素 SC 实现（开关）。除可观察动作（存储、加载及返回值）外，模型使用内部状态（内存）约束加载可读的值。

该操作规约如下工作（假定每个核有程序计数器，指向下一条要取的指令）。

+ *取指：* 非确定地选择一个处理器核；它取下一条指令并插入本地指令队列。
+ *从流水线发出：* 再次非确定地选择一个核；它从指令队列译码下一条指令。如果是内存指令，流水线发出 read-request（加载）或 write-request（存储）并阻塞。
+ *原子内存系统：* 收到 read-request 时从内存读位置并返回值；收到 write-request 时写入内存并返回确认。
+ *返回流水线：* 流水线收到响应时解除阻塞：确认（存储）或值（加载）。

该规约产生的行为是程序顺序输入动作序列（步骤 1 的加载/存储）与输出动作（步骤 4 加载返回值）的序列。容易看出其行为满足 SC。例如，在表 11.1 的消息传递例子中，可以观察到序列：

⟨S1, S2, L1: r1 = "SET", L2: r2 = "NEW"⟩

同样，L1 重复一次或多次直到看到 SET 的其他若干序列也可能；但如下 SC 违例不可观察：

⟨S1, S2, L1: r1 = "SET", L2: r2 = 0⟩

#tab([11.1], [消息传递示例。])[ #text(size: 7.6pt)[#tbl-11x1()] ]

*SC 操作规约 2：顺序流水线 + 缓冲内存。* 现在考虑另一个 SC 操作模型：原子内存前面现在有全局 FIFO 存储队列，形成缓冲内存系统。存储队列每项包含地址、待存储值以及发出写请求的核 ID。缓冲内存系统对写请求响应两类确认：表示请求已插入写队列的确认，以及写已写入内存时的延迟确认（late-ack）。更具体地说，缓冲内存系统如下工作（步骤 1 与 4 与前一规约相同，故省略）。

+ *从流水线发出：* 非确定地选择一个核；它从指令队列译码下一条指令。如果是存储指令，流水线发出 write-request 并阻塞；如果是加载指令，流水线等待最新写被延迟确认，然后发出 read-request 并阻塞。
+ *缓冲内存系统：* 收到 write-request 时，缓冲内存系统把它插入全局存储队列并向流水线响应确认。（当写最终写入内存时，向发起该写的处理器核发送延迟确认。）收到 read-request 时，从内存读取值并返回流水线。

尽管有缓冲，模型产生的行为仍满足 SC。回到表 11.1 的例子：

⟨S1, S2, L1: r1 = "SET", L2: r2 = 0⟩

上面这个 SC 违例不可观察，因为全局存储队列是 FIFO，因而不会违反每核程序顺序地提交存储到内存。

*不依赖一致性与一致性导向一致性。* 回想第 2 章把一致性接口分为两类：不依赖一致性的与一致性导向的。原子内存系统（规约 1 的步骤 3）规约不依赖一致性协议，因为写同步发生——而缓冲内存系统（步骤 3'）是一致性导向协议规约的一个例子，因为写异步发生。（后者的更激进规约也是可能的 [3]。）虽然两个规约都与顺序流水线结合以强制 SC，但两个协议表现出不同行为。考虑表 11.2 所示的外部可观察动作序列：

⟨"write-request"(X, 1), "write-return"(X, 1), "read-request"(X), "read-return"(X, 0)⟩

#tab([11.2], [线性一致性与 SC：SC 允许读返回 0，而线性一致性不允许。])[ #text(size: 7.4pt)[#tbl-11x2()] ]

上述序列在原子内存系统中不可观察，尽管该序列不违反 SC。这是因为原子内存规约确保写在调用（t0）与响应（t1）之间实际写入内存，确保读返回 1 而不是 0。然而缓冲内存规约允许这种行为，因为读发生时对 X 的写可以缓冲在全局队列中，使读看到 0。

原子内存系统（或不依赖一致性一致性）可以用比 SC 更强的正确性条件——线性一致性（linearizability）[16] 来建模。除 SC 规则外，线性一致性要求写必须在其调用与响应之间的实时内生效。线性一致性是可组合性质：一个对象是线性一致的当且仅当它的组件是线性一致的。转换到我们的设置，内存系统是线性一致的当且仅当它的每个位置分别线性一致。因此，不依赖一致性一致性可以按每内存位置规定，即每内存位置线性一致性。这也解释了为什么各个位置的一致性可以独立强制，例如使用分布式目录。

相反，SC 不是可组合性质。即使所有内存位置独立满足 SC（且流水线不重排内存操作），也不意味着整个系统是 SC。回想第 2 章（边栏）我们看过类一致性的缓存一致性定义，把缓存一致性定义为每内存位置上的 SC。然而这种缓存一致性定义不能完整规约一致性协议。（因为线性一致性比 SC 强，每位置 SC 不足以规约不依赖一致性一致性；又因为 SC 不可组合，每位置 SC 也不足以规约一致性导向一致性。）不过，每内存位置 SC 是有用的缓存一致性安全检查。任何不依赖一致性协议——回想它满足每内存位置线性一致性——必然满足每内存位置 SC。即使对一致性导向一致性协议，每位置 SC 也是有用安全检查，因为大多数一致性模型显式规定每位置 SC（并称之为“coherence”公理！[4]）。

总之，不依赖一致性一致性暴露原子（线性一致）内存接口，而一致性导向一致性暴露目标一致性模型的接口。

*操作地规约实现。* 到目前为止，我们看到如何操作地规约一致性模型与一致性协议。操作语义方法的一个好处是，较低层实现（例如详细一致性协议）可以通过用实现特定的内部状态与动作精化基础规约来自然建模。

例如，向上述 SC 操作规约（规约 1）加入缓存，每个处理器现在持有本地缓存及其关联一致性控制器。来自流水线的每个读/写请求现在先发送给本地缓存控制器检查命中或缺失。若缺失，缓存控制器向目录/内存控制器发出 GetS 或 GetM 请求（如前面一致性协议各章所见）。确切状态迁移自然取决于所采用的一致性协议细节，但要点是：前面以表格形式讨论的一致性协议本质上是通过精化内存系统（步骤 3 或步骤 3'）得到的操作模型。类似地，可以精化流水线规约以建模额外流水线阶段，忠实建模流水线实现。

*工具支持。* 操作模型可以直接用任何表达状态机的语言表达，例如 Murphi（http://mclab.di.uniroma1.it/site/index.php/software/18-cmurphi）或 TLA（https://lamport.azurewebsites.net/tla/tla.html）。特别地，本书中每个一致性协议表都很容易表达为状态机。

=== 公理化规约

公理化规约是规约并发系统行为的更抽象方式，由可观察动作（及这些动作之间关系）组成的数学公理约束允许行为的集合。

*公理化规约一致性模型。* 前面章节描述 SC、TSO 与 XC 内存模型所用的形式化对应公理化方法。回想该形式化由以下组件组成：

- *可观察动作：* 加载、存储以及为加载返回的值。
- *关系：* 程序顺序关系定义为每核全序，表示加载和存储在每个核中出现的顺序；全局内存顺序定义为所有核内存操作上的全序。
- *公理：* 安全性公理与活性公理两类，分别规定安全性与活性性质。对 SC 有三条安全性公理：(1) 保持程序顺序公理——全局内存顺序尊重每个核的程序顺序；(2) 加载值公理——加载取得全局内存顺序中它之前最近一次存储所写的值；(3) 原子性公理——RMW 指令的加载和存储在全局内存顺序中连续出现。除这些安全性公理外，还有一条活性公理，规定没有内存操作之前必须是无限序列的其他内存操作；非形式地说，内存操作最终必须执行，不能被无限延迟。

对于任意可观察动作序列——如果我们能构造遵守上述公理的全局内存顺序，就称其为内存模型的合法行为。

*公理化规约一致性协议。* 前面看到如何操作地规约一致性协议。这里看如何更抽象地公理化规约它们，这对验证目的很有用。具体聚焦于规约满足线性一致性的不依赖一致性协议。（一致性导向协议可以类似一致性模型的公理化方式规约。）回想线性一致性比 SC 强，例如它不允许表 11.2 所示动作序列。因此，规约在 SC 之上增加一条额外公理来约束此类行为。

- *可观察动作：* 因为规约一致性协议，相关动作是 read-request、read-return、write-request 与 write-return 事件（处理器流水线看到的一致性协议接口）。
- *内部动作：* 除可观察动作外，我们增加两个内部动作——read-perform 与 write-perform——读或写生效的瞬间。
- *关系：* 与 SC 一样，全局内存顺序定义为所有核 read-perform 与 write-perform 事件上的全序。
- *公理：* 除与 SC 关联的三条安全性公理外，还有第四条公理：读或写必须在其调用与响应之间执行；更形式化地，write-perform（read-perform）动作必须在全局内存顺序中出现在 write-request（read-request）与 write-return（read-return）动作之间。最后，与 SC 一样还有活性公理，规定任何读或写请求最终必须返回。

*公理化规约实现。* 前面看到实现（例如一致性协议实现）如何通过用内部状态与动作扩展基础操作规约来自然操作地表达。类似地，实现也可以通过扩展基础公理化规约来公理化表达。本节聚焦如何按照 Lustig 等人 [20] 公理化规约处理器核流水线。

回想公理化规约的抽象性质：加载/存储被建模为单个瞬时动作。现在目标不同：不是规约正确性，而是忠实建模每个加载或存储经过多个流水线阶段的真实处理器核。因此，单个加载或存储动作现在展开为多个内部流水线子动作，每个子动作代表一个流水线阶段。

例如，考虑经典五级流水线。加载被分成五个子动作：取指、译码、执行、访存与写回。存储被分成七个动作：取指、译码、执行、访存、写回、退出存储缓冲区与内存写。（“访存”指流水线中的访存阶段，而“内存写”指值实际写入内存的子动作。）

回想公理化一致性规约的关键组件是保持程序顺序（ppo）公理，规定程序顺序必须在全局内存顺序中保持。类似于 ppo，思想是用流水线顺序公理规约微体系结构先行关系（happens-before）——即规约流水线是否保持不同指令子动作之间的顺序。同样，理解 ppo 与流水线顺序公理的微妙区别很重要：前者目标是规约正确性，后者目标是忠实建模流水线。事实上，流水线实现是否遵守（目标一致性模型的）ppo 公理是一个重要验证问题，下一节讨论。

对五级流水线，流水线顺序公理如下：

- *取指遵守程序顺序。* 如果指令 i1 在程序顺序（po）中先于 i2，则 i1 的取指先于 i2 的取指。即 i1 \<po i2 ⇒ i1:fetch \< i2:fetch。
- *译码按序。* 如果 i1 的取指先于 i2，则 i1 的译码先于 i2 的译码。即 i1:fetch \< i2:fetch ⇒ i1:decode \< i2:decode。
- 类似地，执行、访存与写回阶段保持顺序（省略）。
- *FIFO 存储缓冲区。* 如果存储 i1 的写回先于存储 i2 的写回，则 i1 在 i2 之前退出存储缓冲区。即 i1:writeback \< i2:writeback ⇒ i1:exits-store-buffer \< i2:exits-store-buffer。
- *有序写。* 如果 i1 在 i2 之前退出存储缓冲区，则 i1 在 i2 之前写入内存。即 i1:exits-store-buffer \< i2:exits-store-buffer ⇒ i1:memory-write \< i2:memory-write。

最后，加载值公理规定加载可以从同一地址的存储读取值的约束：

- *加载值公理：* 如果存储 i1 在加载 i2 的访存阶段之前写入内存（且中间没有其他存储的内存写），则 i2 读取 i1 写入的值。

遵守上述公理的任何流水线动作序列（以及加载返回值）都是合法行为。为更好理解，考虑表 11.3 的消息传递例子：当 L1 看到新值 SET 时，L2 能看到旧值 0 吗？如果能构造满足上述公理的全局流水线动作序列，五级流水线就允许该行为；若不能（即约束导致环），则不允许。让我们尝试构造全局序列：

- S1:memory-write → S2:memory-write（流水线顺序公理确保 S1 在 S2 之前写入内存）。
- S2:memory-write → L1:memory（S2 必须在 L1 的访存阶段之前写入内存——只有这样才能让 L1 从 S2 读取）。
- L1:memory → L2:memory（流水线顺序公理确保 L1 在 L2 之前执行访存阶段）。
- L2:memory → S1:memory-write（如果 L2 必须读旧值而不是 S1 产生的值，其访存阶段必须发生在 S1 内存写之前）。

#tab([11.3], [消息传递示例。])[ #text(size: 7.4pt)[#tbl-11x3()] ]

如我们所见，上述约束无法同时满足，因为形成环。因此五级流水线在该例中不允许该行为。

以上讨论没有显式建模缓存或缓存一致性。Manerkar 等人 [24] 展示如何扩展流水线的公理化规约以建模一致性协议/流水线交互。

总之，我们看到如何公理化规约流水线实现。建模实现的主要好处是便于验证。第 11.3.1 节将看到实现的公理模型如何根据其一致性规约验证。

*工具支持。* Alloy（http://alloy.mit.edu）或与 Herd 工具（http://diy.inria.fr/herd/）关联的 Cat 等规约语言可用于表达一致性模型的公理化规约。spec 领域特定语言允许公理化规约流水线与一致性协议实现（http://check.cs.princeton.edu/#tools）。

== 探索内存一致性模型的行为

因为一致性模型定义共享内存行为，对程序员与中间件作者（如编译器作者和内核开发者）而言，理解内存模型允许哪些行为、不允许哪些行为至关重要。通常，处理器厂商用散文规约内存一致性模型，往往含糊 [1]。形式化规约的内存一致性模型不仅无歧义，还能自动探索行为。但在深入探讨如何探索之前，先简要讨论 litmus 测试——揭示内存模型性质的简单程序。

=== Litmus 测试

内存一致性模型对使用同步库的高级程序员可能不太相关；但对开发同步构造的底层程序员很重要——无论实现语言级同步的编译器作者、开发内核级同步的内核作者，还是开发无锁数据结构的应用程序员。这些底层程序员希望知道内存模型表现出的行为，以便为手写同步场景获得期望行为。Litmus 测试是抽象同步情形的简单多线程代码序列；内存模型在这些测试中表现出的行为对底层程序员具有启发意义。例如，它们可以揭示获得期望行为是否需要特定 FENCE。处理器厂商手册也用这些 litmus 测试解释内存一致性模型的性质。

*示例。* 回想前面章节用此类 litmus 测试解释内存模型行为。例如表 3.3 称为 Dekker 的 litmus 测试，因为它抽象了 Dekker 互斥算法中的同步情形；表 3.1 常称为消息传递测试。考虑表 11.4 的另一个例子，称为“coherence”litmus 测试。一次执行若使 r1 读到 NEW 而 r2 读到旧值 0，就违反数据值不变量，从而违反 coherence litmus 测试。

#tab([11.4], [r1 能为 NEW 而 r2 为 0 吗？])[ #text(size: 7.4pt)[#tbl-11x4()] ]

=== 探索

给定内存模型形式化规约与 litmus 测试，能否自动探索该内存模型对该 litmus 测试的所有可能行为？幸运的是，有工具可以做到。直觉上，一旦内存模型被公理化或操作化形式化，就可以穷尽枚举 litmus 测试的每种可能调度，并对每次执行使用数学公理（公理化情形）或执行状态机（操作情形）来确定执行输出（加载返回的值）。

*工具支持。* 回想 herd 工具提供语言用数学表达一致性模型，并内置模拟器探索 litmus 测试行为。ppcmem 工具（https://www.cl.cam.ac.uk/~pes20/ppcmem/help.html）做类似的事，但专为 POWER 与 ARM 内存模型；CppMem 工具（http://svr-pes20-cppmem.cl.cam.ac.uk/cppmem/）面向 C/C++ 语言级内存模型。操作模型方面，RMEM 工具（https://www.cl.cam.ac.uk/~sf502/regressions/rmem/）内置 ARM（多种变体）、POWER（多种变体）、x86-TSO 与 RISC-V 的操作模型，也允许探索其行为。

如何生成 litmus 测试？当然可以手工生成以测试任何有趣的内存模型特性或同步情形，但也有工具支持。Litmus 测试可以通过测试生成器随机生成 [14, 15]。diy 工具（http://diy.inria.fr/doc/gen.html）根据测试形状（程序顺序关系与共享内存依赖）帮助生成 litmus 测试。最后，litmusttestgen（https://github.com/nvlabs/litmustestgen）是一种更自动的方法，为用公理表达的规约生成全面 litmus 测试集合。

虽然 litmus 测试是传达内存模型直觉的好方法，但它们通常不能作为内存模型的完整规约，因为一些潜在行为（测试未覆盖的）未被规定。但给定足够多测试以及内存模型的句法模板（含缺失部分），MemSynth（http://memsynth.uwplse.org/）展示如何合成满足 litmus 测试的完整内存模型。

== 验证实现

内存一致性强制横跨多个子系统，包括处理器流水线与缓存和内存子系统。所有这些子系统必须合作强制所承诺的内存一致性模型。验证它们正确做到这一点是本节主题。

穷尽验证完整实现满足所承诺的内存模型是最终目标。但现代多处理器的巨大复杂性使这成为非常困难的问题。因此有一系列验证技术，从形式化验证到非形式化测试。这本身就是一个巨大主题，可能值得一本专著。这里我们概览其中一些技术并指出进一步学习方向。

=== 形式化方法

这一类中，实现的形式化模型根据规约验证。我们按规约与实现是公理化还是操作化表达来分类这些方法，并通过考虑属于该类的一两个技术例子解释每类。最后给出关于操作化与公理化方法的一些收尾思考。

*操作化实现对公理化规约。*

*手工证明。* 给定操作模型形式的实现与公理模型形式的规约，可以通过手工证明展示实现满足规约的每条公理。

例如，考虑处理器流水线按程序顺序呈现加载和存储、缓存一致性协议确保 SWMR 与数据值不变量的系统。Meixner 与 Sorin [26] 证明这样的系统强制 SC：证明它满足每条 SC 公理。

构造证明的一种强大模板 [30] 遵循 Lamport 对分布式系统事件全序化的方法 [18]。思想是为每个独立动作（例如流水线中对存储指令的取指）分配假设时间戳，并推导因果相关事件的时间戳（例如由该存储引起的 GetM 请求获得更高时间戳）。这样导出所有内存操作的全局顺序。然后检查每个加载的值，确定它是否返回与加载值公理一致的值。

*模型检验。* 一致性协议的操作规约通常用模型检验器针对公理不变量验证。Murphi [12] 等模型检验器允许把类似前面章节表格形式描述的一致性协议用领域特定语言表达，也允许表达 SWMR 等公理。然后模型检验器探索协议整个状态空间，要么确保不变量成立，要么报告反例（违反不变量的状态序列）。然而由于状态空间爆炸，这种显式状态模型检验只能对实现的有限模型（例如两三个地址、值和处理器）进行。

应对状态空间爆炸有许多方法。符号模型检验器 [7] 使用逻辑操作状态集合（而非单个状态），从而扩展模型规模。有界模型检验器 [6] 在状态序列中只寻找有限长度反例，从而在穷尽性上妥协。最后，完整证明的一种方法是对有限系统穷尽模型检验，然后用参数化 [11, 17] 推广到任意处理器数、地址数等。

下面是用 Murphi 对非平凡一致性协议模型检验的具体例子：https://github.com/icsa-caps/c3d-protocol

*操作化实现对操作化规约。* 假定有两个状态机：实现 Q 与规约 S，具有相同的可观察动作集合。如何证明 Q 忠实实现 S？为此需要证明 Q 的所有行为（可观察动作序列）都包含在 S 中。

*精化。* 一种允许推理 Q 与 S 中状态对（而非序列）的程式化证明技术称为精化 [2]（又称模拟 [27]）。关键思想是确定抽象函数 F（又称精化映射或模拟关系），把实现的每个可达状态映射到规约状态，满足：

- 初始状态（q_0 ∈ Q, s_0 ∈ S）属于映射，即 F(q_0) = s_0；并且
- 抽象函数保持状态迁移，即对实现中两个状态 $q_i$ 与 $q_j$ 之间带某可观察动作 $a$ 的每个状态迁移 q_i --a--> q_j，抽象函数将在规约中导出具有相同可观察动作的两个状态，即 F(q_i) --a--> F(q_j)。

例如，考虑含缓存与全局内存、使用原子总线上的 MSI 一致性协议保持一致的系统（实现）。回想实现的总状态包括所有缓存状态（每个位置的值与 MSI 状态）以及全局内存状态。我们可以用精化展示缓存一致内存实现原子内存（规约）。为此确定一个把缓存一致内存状态关联到原子内存状态的抽象函数：给定位置的原子内存块的值由以下给出：(1) 如果该位置的缓存块处于 M 状态，则为该缓存块的值；(2) 否则，它与处于 S 状态的每个块以及全局内存中的值相同。证明随后查看协议中所有可能状态迁移，检查抽象函数是否成立。例如考虑某缓存块 X（初值为 0）的 S --Write(X,1)--> M 过渡：对进入 M 状态的缓存块，抽象函数成立，因为它将缓存最新值 1；对处于 S 状态的其他缓存块，抽象函数成立，只要 MSI 协议正确强制 SWMR 并使所有这些块失效。

因此，精化证明不仅需要确定抽象函数，还需要随后推理实现系统中的状态迁移；该过程可能揭示需要证明的其他不变量（例如上面揭示的 SWMR）。Kami 框架 [10] 用精化证明展示操作规约的处理器与缓存一致内存系统组合满足 SC。

*模型检验。* 展示实现满足规约的一种方式是让两个状态机以相同输入动作序列并排运行，观察它们是否产生相同输出动作。这种简单策略是可靠的，但未必总能成功。（当方法说状态机等价时它们肯定等价——但当方法说它们不等价时，它们可能仍等价。）这是因为并发系统固有的非确定性——有时规约与实现可能表现相同行为，但调度不同。话虽如此，当实现与规约概念上相似时，这是很有用的策略。Banks 等人 [5] 用该策略展示缓存一致性协议满足所承诺的一致性模型。

*公理化实现对公理化规约。* 我们看过如何公理化规约实现（例如核流水线实现）。如何形式化验证这种公理模型满足一致性模型的公理化规约\ #footnote[本节假定对公理化规约验证。对操作化规约验证实现的公理模型也类似，不过据我们所知该类别没有此类提议。]？

Check 系列工作 [20, 21, 24] 利用穷尽探索思想。给定 litmus 测试与内存模型的公理化规约，第 11.2 节看到如何穷尽探索内存模型对 litmus 测试的所有行为。此类穷尽探索也可对实现的公理化规约进行。然后可把 litmus 测试上的行为与抽象公理模型上的行为比较：如果实现表现出更多行为，表明实现有缺陷；如果实现表现出的行为少于规约，表明实现是保守的。然后对测试套件中其他 litmus 测试重复同样过程。

上述方法的一个局限是验证只对探索的 litmus 测试穷尽。完整验证需要探索所有可能程序。PipeProof [22] 通过对程序符号抽象进行归纳式证明实现这一点，允许建模任意数量指令的程序以及所有可能地址和值。

*总结：操作化 vs. 公理化。* 一般而言，公理化规约是声明式的：描述允许哪些行为而不完整描述系统如何实现。它们通常更抽象、更易用数学表达，因此探索其行为更快。另一方面，操作模型更接近实现，对体系结构设计师更直观，因此可以说操作地建模详细实现更容易。回想前面章节能够用表格形式自然描述相当复杂的一致性协议。总之，走公理化还是操作化路线没有简单答案。

最后，理解混合公理化/操作模型也是可能的很重要。例如，考虑用一致性协议保持缓存一致的多处理器：可以不操作地描述一致性协议，而是用 SWMR 与数据值不变量公理化抽象它。当把复杂验证问题分解为更简单问题时，这种方法可能有吸引力——例如，当验证流水线与内存系统组合正确强制一致性模型时，独立验证一致性协议然后用 SWMR 公理化抽象它可能合理。

=== 测试

形式化证明实现满足规约提供实现确实正确的高度信心。然而形式化验证不是万灵药，原因有三。第一，形式化验证难以扩展：模型检验等自动技术可能无法处理复杂实现的巨大状态空间；能处理如此大状态空间的技术不完全自动，对体系结构设计师也不容易使用。第二，正确形式化规约实现并不直接，可能容易出错。第三，即使模型准确，也可能不完整，因为实现的某些部分模型未考虑。因此彻底测试最终实现极其重要。我们把测试分为两类：离线测试与在线测试。前者（又称静态测试）在部署前对真实或模拟多处理器测试一致性违例；后者在部署后运行时检测违例。

*离线测试。* 思想是在真实（或模拟）机器上运行测试程序，观察其行为并验证。该方法引出两个问题：测试程序如何生成？其行为如何验证？

早期内存一致性测试工作之一 TSOtool [15] 使用伪随机生成器生成短测试程序。给定一个先前未见过的随机生成程序，如何验证其观察到的行为（读返回的值）？这是 TSOtool 解决的关键挑战。直觉上，这需要一个一致性检查器，从观察动态重构全局顺序并检查该顺序是否被一致性模型允许。虽然从读返回值重构全局顺序是 NP 完全问题，TSOtool 提出一种多项式算法，以准确性换取性能（可能漏掉一些违例）。MTraceCheck [19] 进一步改进该检查器。

也可以不用随机生成程序，而使用 litmus 测试（第 11.2.1 节）。使用 litmus 测试的优点是大多数内存模型已有测试套件；而且每个 litmus 测试的期望行为已知，无需复杂检查器重构全局内存顺序。litmus 工具 diy（http://diy.inria.fr/doc/litmus.html）是使用该方法测试真实处理器的框架。

虽然 litmus 测试与随机测试在硅后环境中有效，但在慢速模拟器环境中可能不那么有效。McVersi [14] 提出基于遗传编程的方法，利用模拟器环境的白盒性质生成更可能快速揭示一致性违例的测试程序。

*在线测试。* 离线测试当然有益，但由于测试的根本局限，可能漏掉一些缺陷。此外，即使离线测试没有漏掉任何缺陷，硬件瞬态错误和制造错误仍可能在实际运行中导致一致性违例。在线测试（又称动态测试）向多处理器增加硬件支持，在执行期间检测此类违例。一种概念上直接的方法是在硬件中实现类似 TSOtool 的一致性检查器。然而朴素实现这种方案在内存（元数据）和通信开销上会贵得不切实际。Chen 等人 [9] 提出大幅降低这些成本的方案，利用并非所有内存操作都需要跟踪这一事实（例如对局部变量的加载和存储无需跟踪）。Meixner 与 Sorin [25] 提出另一种策略，把验证任务缩减为验证两个不变量：(a) 检查缓存一致性协议正确强制 SWMR；(b) 检查流水线正确与一致性协议交互。值得注意的是，他们展示这两个不变量可以在硬件中高效检查。

== 历史与进一步阅读

在 Lamport 定义 SC 的同一篇论文中，他也给出了（其首个）操作规约。该规约是我们第 11.1.1 节 SC 操作规约 1 的变体，且语义等价。有趣的是，SC 的最早操作规约采用线性一致内存系统（Herlihy 与 Wing [16] 十年后形式化线性一致性）。首个采用一致性导向（即非线性一致）一致性协议的 SC 操作规约由 Afek 等人 [3] 提出。Shasha 与 Snir [34] 最先给出 SC 的公理化规约。

20 世纪 90 年代与 21 世纪初出现了大量形式化验证一致性协议的研究，不仅针对 SWMR 等不变量，也针对内存一致性模型 [32]。Park 与 Dill [29] 展示如何抽象并用品定理证明器验证 FLASH 多处理器协议。Qadeer [33] 证明针对 SC 验证是不可判定的，但对大多数实际协议可变得可处理。Chatterjee 等人 [8] 展示如何在模型检验器中自动验证流水线与一致性协议的组合针对弱内存模型操作规约的正确性。

由于形式化验证一致性协议的复杂性——状态空间爆炸加上参数化复杂性——已有工作致力于以支持对不定数量处理器进行直接参数化验证的方式设计一致性协议 [37, 38]。另一个有前景方向是一致性协议的正确构造（correct-by-construction）方法。TRANSIT [36] 与 verC3 [13] 利用程序合成技术，在给定部分实现时自动补全一致性协议。ProtoGen [28] 提出一种方法，在给定只有稳定状态与迁移的原子协议时自动生成完整并发协议（含瞬态与动作）。

本章聚焦验证微体系结构规约（例如流水线与一致性协议）是否满足体系结构一致性规约的方法。然而完整验证需要横跨从高级语言（经过编译器、ISA、微体系结构）到 RTL 的整个栈。TriCheck [35] 验证 HLL、编译器、ISA 与微体系结构对一组 litmus 测试满足语言级一致性规约。RTLCheck [23] 验证 RTL 对一组 litmus 测试忠实实现微体系结构一致性规约。

最后必须强调，我们只是触及这个主题的表面；尽管历史漫长，它仍在不断产生令人兴奋的新结果。

#heading(level: 2, numbering: none)[参考文献]

#refs-list[
[1] Linux Kernel mailing list: Spin unlock optimization. https://lists.gt.net/engine?post=105365;list=linux

[2] M. Abadi and L. Lamport. The existence of refinement mappings. *Theoretical Computer Science*, 82(2):253–284, 1991. DOI: 10.1109/lics.1988.5115

[3] Y. Afek, G. M. Brown, and M. Merritt. Lazy caching. *ACM Transactions on Programming Languages and Systems*, 15(1):182–205, 1993. DOI: 10.1145/151646.151651

[4] J. Alglave, L. Maranget, and M. Tautschnig. Herding cats: Modelling, simulation, testing, and data mining for weak memory. *ACM Transactions on Programming Languages and Systems*, 36(2):7:1–7:74, 2014. DOI: 10.1145/2627752

[5] C. J. Banks, M. Elver, R. Hoffmann, S. Sarkar, P. Jackson, and V. Nagarajan. Verification of a lazy cache coherence protocol against a weak memory model. In *Formal Methods in Computer Aided Design (FMCAD)*, pages 60–67, Vienna, Austria, October 2–6, 2017. DOI: 10.23919/fmcad.2017.8102242

[6] A. Biere, A. Cimatti, E. M. Clarke, and Y. Zhu. Symbolic model checking without BDDs. In *Tools and Algorithms for Construction and Analysis of Systems, 5th International Conference (TACAS)*, pages 193–207, Amsterdam, The Netherlands, March 22–28, 1999. DOI: 10.21236/ada360973

[7] J. R. Burch, E. M. Clarke, K. L. McMillan, and D. L. Dill. Sequential circuit verification using symbolic model checking. In *Proc. of the 27th ACM/IEEE Design Automation Conference*, pages 46–51, Orlando, FL, June 24–28, 1990. DOI: 10.1109/dac.1990.114827

[8] P. Chatterjee, H. Sivaraj, and G. Gopalakrishnan. Shared memory consistency protocol verification against weak memory models: Refinement via model-checking. In *Proc. Computer Aided Verification, 14th International Conference (CAV)*, pages 123–136, Copenhagen, Denmark, July 27–31, 2002. DOI: 10.1007/3-540-45657-0_10

[9] K. Chen, S. Malik, and P. Patra. Runtime validation of memory ordering using constraint graph checking. In *14th International Conference on High-Performance Computer Architecture (HPCA-14)*, pages 415–426, Salt Lake City, UT, February 16–20, 2008. DOI: 10.1109/hpca.2008.4658657

[10] J. Choi, M. Vijayaraghavan, B. Sherman, A. Chlipala, and Arvind. Kami: A platform for high-level parametric hardware specification and its modular verification. *PACMPL*, 1(ICFP):24:1–24:30, 2017. DOI: 10.1145/3110268

[11] C. Chou, P. K. Mannava, and S. Park. A simple method for parameterized verification of cache coherence protocols. In *Proc. Formal Methods in Computer-Aided Design, 5th International Conference (FMCAD)*, pages 382–398, Austin, TX, November 15–17, 2004. DOI: 10.1007/978-3-540-30494-4_27

[12] D. L. Dill. The Murphi verification system. In *Proc. Computer Aided Verification, 8th International Conference (CAV)*, pages 390–393, New Brunswick, NJ, July 31–August 3, 1996.

[13] M. Elver, C. J. Banks, P. Jackson, and V. Nagarajan. Verc3: A library for explicit state synthesis of concurrent systems. In *Design, Automation and Test in Europe Conference and Exhibition (DATE)*, pages 1381–1386, Dresden, Germany, March 19–23, 2018. DOI: 10.23919/date.2018.8342228

[14] M. Elver and V. Nagarajan. Mcversi: A test generation framework for fast memory consistency verification in simulation. In *IEEE International Symposium on High Performance Computer Architecture (HPCA)*, pages 618–630, Barcelona, Spain, March 12–16, 2016. DOI: 10.1109/hpca.2016.7446099

[15] S. Hangal, D. Vahia, C. Manovit, J. J. Lu, and S. Narayanan. TSOtool: A program for verifying memory systems using the memory consistency model. In *31st International Symposium on Computer Architecture (ISCA)*, pages 114–123, Munich, Germany, June 19–23, 2004. DOI: 10.1109/isca.2004.1310768

[16] M. Herlihy and J. M. Wing. Linearizability: A correctness condition for concurrent objects. *ACM Transactions on Programming Languages and Systems*, 12(3):463–492, 1990. DOI: 10.1145/78969.78972

[17] R. Jhala and K. L. McMillan. Microarchitecture verification by compositional model checking. In *Proc. Computer Aided Verification, 13th International Conference (CAV)*, pages 396–410, Paris, France, July 18–22, 2001. DOI: 10.1007/3-540-44585-4_40

[18] L. Lamport. Time, clocks, and the ordering of events in a distributed system. *Communications on ACM*, 21(7):558–565, 1978. DOI: 10.1145/359545.359563

[19] D. Lee and V. Bertacco. MTraceCheck: Validating non-deterministic behavior of memory consistency models in post-silicon validation. In *Proc. of the 44th Annual International Symposium on Computer Architecture (ISCA)*, pages 201–213, Toronto, ON, Canada, June 24–28, 2017. DOI: 10.1145/3079856.3080235

[20] D. Lustig, M. Pellauer, and M. Martonosi. PipeCheck: Specifying and verifying microarchitectural enforcement of memory consistency models. In *47th Annual IEEE/ACM International Symposium on Microarchitecture (MICRO)*, pages 635–646, Cambridge, UK, December 13–17, 2014. DOI: 10.1109/micro.2014.38

[21] D. Lustig, G. Sethi, M. Martonosi, and A. Bhattacharjee. COATCheck: Verifying memory ordering at the hardware-OS interface. In *Proc. of the 21st International Conference on Architectural Support for Programming Languages and Operating Systems (ASPLOS)*, pages 233–247, Atlanta, GA, April 2–6, 2016. DOI: 10.1145/2872362.2872399

[22] Y. A. Manerkar, D. Lustig, M. Martonosi, and A. Gupta. PipeProof: Automated memory consistency proofs for microarchitectural specifications. In *51st Annual IEEE/ACM International Symposium on Microarchitecture (MICRO)*, pages 788–801, Fukuoka, Japan, October 20–24, 2018. DOI: 10.1109/micro.2018.00069

[23] Y. A. Manerkar, D. Lustig, M. Martonosi, and M. Pellauer. RTLCheck: Verifying the memory consistency of RTL designs. In *Proc. of the 50th Annual IEEE/ACM International Symposium on Microarchitecture (MICRO)*, pages 463–476, Cambridge, MA, October 14–18, 2017. DOI: 10.1145/3123939.3124536

[24] Y. A. Manerkar, D. Lustig, M. Pellauer, and M. Martonosi. CCICheck: Using hb graphs to verify the coherence-consistency interface. In *Proc. of the 48th International Symposium on Microarchitecture (MICRO)*, pages 26–37, Waikiki, HI, December 5–9, 2015. DOI: 10.1145/2830772.2830782

[25] A. Meixner and D. J. Sorin. Dynamic verification of sequential consistency. In *32nd International Symposium on Computer Architecture (ISCA)*, pages 26–37, Madison, WI, June 4–8, 2005. DOI: 10.1109/isca.2005.25

[26] A. Meixner and D. J. Sorin. Dynamic verification of memory consistency in cache-coherent multithreaded computer architectures. In *Proc. International Conference on Dependable Systems and Networks (DSN)*, pages 73–82, Philadelphia, PA, June 25–28, 2006. DOI: 10.1109/dsn.2006.29

[27] R. Milner. An algebraic definition of simulation between programs. In *Proc. of the 2nd International Joint Conference on Artificial Intelligence*, pages 481–489, London, UK, September 1–3, 1971.

[28] N. Oswald, V. Nagarajan, and D. J. Sorin. ProtoGen: Automatically generating directory cache coherence protocols from atomic specifications. In *45th ACM/IEEE Annual International Symposium on Computer Architecture (ISCA)*, pages 247–260, Los Angeles, CA, June 1–6, 2018. DOI: 10.1109/isca.2018.00030

[29] S. Park and D. L. Dill. Verification of FLASH cache coherence protocol by aggregation of distributed transactions. In *SPAA*, pages 288–296, 1996. DOI: 10.1145/237502.237573

[30] M. Plakal, D. J. Sorin, A. Condon, and M. D. Hill. Lamport clocks: Verifying a directory cache-coherence protocol. In *SPAA*, pages 67–76, 1998. DOI: 10.1145/277651.277672

[31] A. Pnueli. The temporal logic of programs. In *18th Annual Symposium on Foundations of Computer Science*, pages 46–57, Providence, Rhode Island, October 31–November 1, 1977. DOI: 10.1109/sfcs.1977.32

[32] F. Pong and M. Dubois. Verification techniques for cache coherence protocols. *ACM Computing Surveys*, 29(1):82–126, 1997. DOI: 10.1145/248621.248624

[33] S. Qadeer. Verifying sequential consistency on shared-memory multiprocessors by model checking. *IEEE Transactions on Parallel and Distributed Systems*, 14(8):730–741, 2003. DOI: 10.1109/tpds.2003.1225053

[34] D. E. Shasha and M. Snir. Efficient and correct execution of parallel programs that share memory. *ACM Transactions on Programming Languages and Systems*, 10(2):282–312, 1988. DOI: 10.1145/42190.42277

[35] C. Trippel, Y. A. Manerkar, D. Lustig, M. Pellauer, and M. Martonosi. TriCheck: Memory model verification at the trisection of software, hardware, and ISA. In *Proc. of the 22nd International Conference on Architectural Support for Programming Languages and Operating Systems (ASPLOS)*, pages 119–133, Xi’an, China, April 8–12, 2017. DOI: 10.1145/3037697.3037719

[36] A. Udupa, A. Raghavan, J. V. Deshmukh, S. Mador-Haim, M. M. K. Martin, and R. Alur. TRANSIT: Specifying protocols with concolic snippets. In *ACM SIGPLAN Conference on Programming Language Design and Implementation (PLDI)*, pages 287–296, Seattle, WA, June 16–19, 2013. DOI: 10.1145/2491956.2462174

[37] M. Zhang, J. D. Bingham, J. Erickson, and D. J. Sorin. PVCoherence: Designing flat coherence protocols for scalable verification. In *20th IEEE International Symposium on High Performance Computer Architecture (HPCA)*, pages 392–403, Orlando, FL, February 15–19, 2014. DOI: 10.1109/mm.2015.48

[38] M. Zhang, A. R. Lebeck, and D. J. Sorin. Fractal coherence: Scalably verifiable cache coherence. In *43rd Annual IEEE/ACM International Symposium on Microarchitecture (MICRO)*, pages 471–482, Atlanta, GA, December 4–8, 2010. DOI: 10.1109/micro.2010.11
]
