#import "template.typ": *

= 第 6 章 跨消息接口的推断

HOPPL 中的程序可以表示无界数量的随机变量。对于这类程序，我们在第~3
章中提出的编译策略将无法终止，因为该程序表示的图模型包含无限多个节点和顶点。在第~4
章中，我们提出了通过对程序求值来生成样本的推断方法。在 FOPPL
的语境下，基于图的方法与基于求值的方法之间的根本区别在于 if
形式的语义：基于图的方法采用及早求值，而基于求值的方法采用惰性求值。在本章中，我们将基于求值的推断推广到采用
HOPPL 等通用语言的概率程序。这一策略背后有一个简单却重要的洞见：HOPPL
程序的每一次终止执行都只涉及有限多个随机变量，因此程序求值提供了一种系统化方式，用来选择程序中所使用的随机变量的有限子集。

与第~4
章一样，本章中的推断算法将程序求值作为其核心子例程之一。不过，为了更清楚地说明如何通过扩展现有语言来实现基于求值的推断，我们不再根据求值器来定义推断算法，而是采用一种更独立于具体语言的表述；我们将推断方法定义为
HOPPL 程序的非标准调度器。这一表述背后的指导性直觉是：HOPPL
程序中的大多数操作都是确定性的，并且具有引用透明性，例外是 #raw("sample")
和 #raw("observe")，它们具有随机性并会产生副作用。在第~4
章的求值器中，这一点体现为只有 #raw("sample") 和 #raw("observe")
表达式与具体算法相关；所有其他表达式形式始终以相同方式求值。换言之，概率程序是一种在很大程度上与推断无关的计算。本章将采用的抽象是：程序是一种确定性计算，可以在
#raw("sample") 和 #raw("observe")
表达式处被中断。此时，程序将控制权交给推断控制器，由后者以特定于算法的方式实现概率操作和随机操作。

将概率程序表示为可中断的计算还可以提高计算效率。如果我们实现一种用于"分叉"计算的操作，从而允许多次相互独立的求值，那么就可以避免推断过程中不必要的重复求值。在第~4
章的单点 Metropolis-Hastings
算法中，每次更新都会对整个程序重新求值，即使这次更新只改变了一个随机变量的值。在序贯蒙特卡洛算法中，情况甚至更糟；我们需要在
`observe`
处重新求值程序，这导致总体运行时间相对于观测数量呈二次增长，而不是线性增长。正如我们将看到的，在
`sample` 和 `observe` 表达式处对计算进行分叉可以避免这种重复求值，

而在 HOPPL 这样的语言中，由于 `sample` 和 `observe`
之外不存在副作用，这种分叉操作几乎是免费的。

== 6.1 模型与推断代码的显式分离
使用高阶概率编程语言的一个主要优势是，我们可以利用面向现实世界语言的现有编译器，而不必编写定制的求值器和定制语言。在此处考虑的接口中，我们假设概率程序是一种确定性计算，会在每个
`sample` 和 `observe`
表达式处被中断。推断由一个"控制器"进程执行。控制器需要能够启动程序的执行，在执行终止时接收返回值，并最终在每个
`sample` 和 `observe` 表达式处控制程序的执行。

推断控制器通过消息协议与程序执行交互。当程序到达 `sample` 或 `observe`
表达式时，它会向控制器发送一条消息并等待响应。该消息通常包含随机变量的唯一标识符（即地址），以及
$mono("sample")$ 和 $mono("observe")$
的已完全求值参数的表示。随后，控制器执行推断所需的任何操作，并向正在运行的程序发回一条消息。该消息指明程序应当继续执行、分叉自身并执行多次，还是停止。对于
`sample`
形式，推断控制器还必须为随机变量提供一个值（在继续执行时），或为该随机变量提供多个值（在分叉时）。

该接口定义了程序执行与推断之间的抽象边界。从推断控制器的角度看，概率程序执行中的确定性步骤可以被视为黑盒。只要程序执行实现了消息接口，推断算法就可以用独立于具体语言的方式实现。事实上，推断算法和程序甚至不必使用同一种语言实现，也不必在同一台物理机器上执行。我们将在第~6.4
节中明确阐述这一思想。

#strong[示例：似然加权。]~为了建立直观认识，我们先概述控制器如何利用消息接口实现似然加权（精确规范将在第~6.5
节中给出）。在第~4.1
节中似然加权的基于求值的实现里，我们通过从先验中采样来计算 `sample`
表达式，并在每个 `observe`
表达式处递增对数重要性权重。该推断策略的控制器会重复执行以下操作：

- 控制器启动 HOPPL 程序的一次新执行， 并将其对数权重初始化为
  $log W = 0.0$；

- 控制器反复从正在运行的程序接收消息， 并根据消息类型进行分派：

  - 对于 $#raw("(sample d)")$ 形式，控制器从分布 $d$ 中采样 $x$，并将采样值 $x$
    发回程序以继续执行；

  - 对于 $#raw("(observe d c)")$ 形式，控制器用 $c$ 在 $d$ 下的对数概率递增
    $log W$，并发送一条消息以继续执行；

  - 如果程序以值 $c$ 终止， 控制器就存储一个加权样本 $\( c \, log W \)$
    并退出循环。

#strong[消息接口。]~在上述推断算法中，程序会在每个 `sample` 和 `observe`
形式处暂停，向推断进程发送消息并等待响应。在似然加权中，响应始终是继续执行。为了支持序贯蒙特卡洛等算法，程序执行进程还需要实现一种分叉操作，该操作启动多个独立进程，并让每个进程从执行中的同一点恢复。

为了支持这些操作，我们将定义一个接口，推断进程可以通过该接口向执行进程发送三种消息：

- $\( #raw("\"start\"") \, sigma \)$：以进程 ID $sigma$ 启动一次新执行。

- $\( #raw("\"continue\"") \, sigma \, c \)$： 使用 $c$ 作为参数值，继续 ID 为
  $sigma$ 的进程的执行。

- $\( #raw("\"fork\"") \, sigma \, sigma' \, c \)$： 将 ID 为 $sigma$
  的进程分叉为 ID 为 $sigma'$ 的新进程，并使用参数 $c$ 继续执行。

- $\( #raw("\"kill\"") \, sigma \)$： 终止 ID 为 $sigma$ 的进程。

反过来，我们假设程序执行进程可以向推断控制器发送三类消息：

- $\( #raw("\"sample\"") \, sigma \, alpha \, d \)$： ID 为 $sigma$
  的执行已到达一个 `sample` 表达式，其地址为 $alpha$、分布为 $d$。

- $\( #raw("\"observe\"") \, sigma \, alpha \, d \, c \)$： ID 为 $sigma$
  的执行已到达一个 `observe` 表达式，其地址为 $alpha$、分布为 $d$、值为
  $c$。

- $\( #raw("\"return\"") \, sigma \, c \)$： ID 为 $sigma$
  的执行已终止，返回值为 $c$。

#strong[中断与分叉的实现。]~为了实现该接口，程序执行需要支持中断、恢复和分叉。中断相对直接。对于
HOPPL，我们假设存在两个原语 #raw("(send μ)") 和 #raw("(receive id)")。在每个 `sample`
和 `observe` 处，我们向推断进程发送消息 $mu$，然后接收进程 ID 为 $sigma$
的响应。对 #raw("receive")
的调用随后会有效地暂停执行，直至响应到达。我们将在第~6.4
节中更详细地讨论这一实现。

分叉支持可以通过多种方式实现。在第~4
章中，我们编写的求值器可以以随机值迹为条件，从而以确定性方式重新执行程序。这一策略同样可用于实现分叉；我们只需从头重新执行程序，并以父执行中已经求值的
`sample`
表达式的值为条件即可。正如前文所述，这种实现的效率并不高，因为它要求程序中的每个
`observe` 都使程序重新执行一次，导致计算成本相对于 `observe`
表达式的数量呈二次增长，而不是线性增长。

另一种策略是实现一个求值器，用来跟踪机器的当前执行状态；也就是说，它显式管理程序能够访问的所有内存，并跟踪当前的执行位置。若要中断正在运行的程序，只需存储内存状态。随后，可以通过将已保存内存的（深）副本复制回解释器并恢复执行来分叉程序。这种实现的困难在于，尽管其渐近性能可能更好------因为此时分叉的计算成本取决于已保存内存的大小，而不是程序执行的总长度------但运行具有显式内存模型的解释型语言而非编译型语言，会产生很高的固定开销。

在某些情况下，可以利用语言本身，甚至操作系统本身对进程控制的支持。一个例子是
probabilistic C [96]，它直接使用系统调用 #raw("fork")
来实现分叉。对于 Turing [29]，其实现语言（Julia）提供了协程，协程可以指定可被中断并在之后恢复的计算。

Turing
为克隆协程提供了一种写时复制实现，用于支持进程分叉，同时避免立即复制进程的内存状态。

事实证明，如果限制建模语言以禁止可变状态，分叉就会变得直接得多。在这类语言的概率变体中，恰好只有两个有状态操作：`sample`
和
`observe`。所有其他操作都保证没有副作用。在没有可变状态的语言中，分叉时无需复制与进程关联的内存，因为变量一旦定义就不能被原地修改。

在 HOPPL
中，我们将通过续体传递风格（CPS）变换来实现对程序执行的中断与分叉支持。这是在纯函数式语言中支持程序中断的标准技术。Anglican
和 WebPPL 都使用了这种变换：前者的底层语言 Clojure
使用默认不可变的数据类型，后者的底层 Javascript
语言则被限制为一个纯函数式子集。直观地说，这种变换使程序中的每个过程调用都成为其调用者的最后一步，因此程序不再需要维护用于存储每次过程调用信息的调用栈。这类无栈程序很容易停止和恢复，因为我们可以避免保存和恢复它们的调用栈，而这正是操作系统中任何调度器通常需要完成的工作。

在本章余下的部分中，我们将首先描述 HOPPL
的两种源代码变换。第一种变换是地址化变换，它与我们在第~4.2
节中介绍的变换有些类似，确保我们能够为每个 `sample` 和 `observe`
表达式处需要发送的消息关联一个唯一地址。第二种变换将 HOPPL
程序转换为续体传递风格。与第 3 章中的图编译器和第 4
章中的自定义求值器不同，这两种代码变换都以 HOPPL
程序作为输入，产生的输出仍然是 HOPPL
程序------它们并不改变语言本身。如果 HOPPL
已有一个高效的编译器，我们仍然可以使用该编译器来编译经过地址化和 CPS
变换后的输出代码。将模型代码变换为这种格式后，我们将展示如何实现一个轻量的客户端---服务器层，并用它定义第
4 章中许多基于求值的推断算法的 HOPPL 变体；这一次，无需显式编写求值器。

== 6.2 地址化变换
地址化变换将程序的源代码修改为一个新程序。该新程序在执行原有计算的同时，跟踪一个#emph[地址]：即程序当前执行点的表示。这个地址应当唯一标识程序执行过程中可能到达的任意
`sample` 和 `observe` 表达式。由于 HOPPL 程序可以计算无界数量的 `sample`
和 `observe` 表达式，我们在第~4.2
节中用于引入地址的变换在这里并不适用，因为该变换会内联所有函数应用的主体，以创建一个穷尽的
`sample` 和 `observe` 语句列表，而对于 HOPPL 程序而言，这可能无法做到。

最常见的地址概念是栈跟踪。每当调试一个提前终止的程序时都会遇到它：栈跟踪不仅显示当前正在执行哪一行代码（即词法位置），还显示将我们带到该执行点的函数调用嵌套关系。

在 HOPPL
这样的函数式编程语言中，栈跟踪实际上为程序执行中的当前位置提供了一个唯一标识符。特别地，这使我们能够在运行时而非编译时为每个
`sample` 和 `observe`
表达式关联一个唯一地址，随后便可在推断方法的实现中使用该地址。

这里给出的地址化变换遵循 [137]
提出的设计；所有函数调用、`sample` 语句和 `observe`
语句都会被修改，以接受一个提供当前地址的额外参数。我们将使用符号 $alpha$
表示地址参数，它必须是一个在程序其他任何位置都不出现的新变量。与前几章一样，我们将使用关系
$\( e \, alpha arrow.b.double_(upright(a d d r)) e' \)$
描述地址化变换，该关系将 HOPPL 表达式 $e$ 和变量 $alpha$
转换为一个包含地址的新表达式。我们另外定义一个作用于顶层 HOPPL 程序 $q$
的辅助关系
$arrow.b_(upright(a d d r))$。这个辅助求值器用于定义顶层外部地址，也就是栈跟踪的基址。

#strong[变量、过程名、常量与
if。]~由于地址跟踪调用栈，因此计算那些不会增加调用栈深度的表达式时，地址保持不变。变量
$v$ 和过程名 $f$ 在地址化变换下保持不变：
$ v \, alpha arrow.b.double_(upright(a d d r)) v #h(2em) f \, alpha arrow.b.double_(upright(a d d r)) f $
常量的计算同样忽略地址化。基础类型（例如布尔值或浮点数）保持不变，而原语过程则被变换为接受一个地址参数。由于我们无法"步入"原语过程调用，这些调用不会增加调用栈的深度。这意味着原语过程调用中的地址参数可以被忽略。
$ frac(c med upright("是常量值"), c \, alpha arrow.b.double_(upright(a d d r)) c) #h(2em) frac(c med upright("是具有 ") n upright(" 个参数的原语函数"), c \, alpha arrow.b.double_(upright(a d d r)) #raw("(fn [α v₁ … vₙ] (c v₁ … vₙ))")) $
用户定义函数同样会被更新为接受一个额外的地址参数，该参数可以在函数主体中引用：
$ frac(e \, alpha arrow.b.double_(upright(a d d r)) e', #raw("(fn [v₁ … vₙ] e)") \, alpha arrow.b.double_(upright(a d d r)) #raw("(fn [α' v₁ … vₙ] eprime)")) $
这里，变换后的表达式 $e'$ 可以包含自由变量
$alpha$。如上所述，该变量必须是一个唯一符号，不能出现在原表达式 $e$
的任何位置。

在我们的实现中，#raw("if")
形式的计算同样不会修改地址，这意味着只需变换其中每个子表达式形式。
$ frac(e_1 \, alpha arrow.b.double_(upright(a d d r)) e'_1 quad e_2 \, alpha arrow.b.double_(upright(a d d r)) e'_2 quad e_3 \, alpha arrow.b.double_(upright(a d d r)) e'_3, #raw("(if e₁ e₂ e₃)") \, alpha arrow.b.double_(upright(a d d r)) #raw("(if eprime₁ eprime₂ eprime₃)")) $
这并不是该规则唯一可行的选择：只要每个随机变量仍能被唯一标识，使地址变得更加复杂完全没有问题。如果希望地址具有可解释性，那么可以采用与紧随其后的规则
somewhat
类似的方式，向地址中加入一个表示条件分支的值。这可能对调试或其他形式的图模型检查很有用。

#strong[函数、sample 与
observe。]~到目前为止，我们只是将一个地址贯穿整个程序，但在上述任何表达式形式中都没有修改该地址。我们在每次函数调用时增加调用栈的深度：
$ frac(e_i \, alpha arrow.b.double_(upright(a d d r)) e'_i med upright("对于") med i = 0 \, dots.h \, n quad upright("选择一个新值 ") c, #raw("(e₀ e₁ … eₙ)") \, alpha arrow.b.double_(upright(a d d r)) #raw("(eprime₀ (push-addr α c) eprime₁ … eprimeₙ)")) $
在这条规则中，我们首先变换表达式 $e_0$，得到变换后的函数
$e'_0$，该函数现在接受一个地址参数。地址参数会被更新，以反映我们目前在调用栈中又深入了一层。为此，我们假设存在一个原语
#raw("(push-addr α c)")，它通过将当前地址 $alpha$ 与某个在变换时生成的唯一标识符 $c$
组合起来创建一个新地址。由于变量 $alpha$ 在表达式 #raw("(push-addr α c)")
中未被绑定，变换后的表达式将包含一个新的自由变量 $alpha$。我们将使用
$arrow.b_(upright(a d d r))$ 关系把 $alpha$ 绑定到一个顶层地址。

如果从字面上理解栈跟踪这一比喻，那么可以把 $alpha$
看作一种类似列表的数据结构，并把 #raw("push-addr") 看作将一个新的唯一标识符
$c$ 追加到该列表末尾的操作。或者，#raw("push-addr") 也可以对 $alpha$ 和 $c$
执行某种哈希，从而无论递归深度如何都生成大小恒定的地址。标识符 $c$
可以是任何值，例如程序源代码中函数调用数量的整数计数器，或者一个随机哈希值。此外，如果希望地址便于人工阅读，那么
$c$ 可以是表达式 #raw("(e₀ e₁ … eₙ)")
的字符串表示，也可以是它在源代码中的词法位置。

翻译规则 `sample` 和 `observe` 可以看作一般函数应用规则的特殊情形。
$ frac(e \, alpha arrow.b.double_(upright(a d d r)) e' quad upright("选择一个全新的值 ") c, #raw("(sample e)") arrow.b.double_(upright(a d d r)) #raw("(sample (push-addr α c) eprime)")) $
$ frac(e_1 \, alpha arrow.b.double_(upright(a d d r)) e'_1 quad e_2 \, alpha arrow.b.double_(upright(a d d r)) e'_2 quad upright("选择一个全新的值 ") c, #raw("(observe e₁ e₂)") arrow.b.double_(upright(a d d r)) #raw("(observe (push-addr α c) eprime₁ eprime₂)")) $
这一变换的结果是，程序中的每个 `sample` 和 `observe`
表达式现在都有一个与之关联的唯一地址。这些地址在运行时动态构造，但它们是良定义的，因为一个
`sample` 或 `observe`
表达式的地址完全由其调用栈决定。这意味着该地址方案适用于任何 HOPPL
程序，包括能够实例化无界数量变量的程序。

#strong[顶层地址与程序变换。]~函数调用的变换会向表达式中引入一个未绑定变量
$alpha$。为了给程序执行关联一个顶层地址，我们定义关系
$arrow.b_(upright(a d d r))$，它负责变换程序主体并将其包装在一个函数中。
$ frac(upright("选择一个全新的变量 ") alpha #h(2em) e \, alpha arrow.b.double_(upright(a d d r)) e', e \, alpha arrow.b_(upright(a d d r)) #raw("(fn [α] eprime)")) $
对于包含顶层用户自定义函数的程序，该关系还会向每个函数定义中插入额外的地址参数。
$ frac(upright("选择一个全新的变量 ") alpha #h(2em) e \, alpha arrow.b.double_(upright(a d d r)) e' #h(2em) q arrow.b_(upright(a d d r)) q', #raw("(defn f [v₁ … vₙ] e) q") arrow.b_(upright(a d d r)) #raw("(defn f [α v₁ … vₙ] eprime) qprime")) $
这些规则将程序变换为地址增强版本；除了 `sample` 和 `observe`
的定义之外，该版本仍然使用同一种语言，而这两个原语被重新定义为接受一个额外参数。

== 6.3 续体传递风格变换
既然程序中的每次函数调用都已增加了一个地址，用于跟踪其在程序执行中的位置，那么下一步就是以一种允许我们暂停和恢复计算的方式变换计算，并在需要时可能将其分叉多次。续体传递风格（CPS）变换是函数式编程中的一种标准方法，能够实现这些目标。

CPS
变换将计算线性化为一系列分步计算。该计算中的每一步都会对程序中的一个表达式求值，并将其值传递给一个函数；这个函数称为续体，负责完成计算的其余部分。我们可以把续体看作计算中某个中间状态的"快照"，因为它同时表示已经求值的表达式，以及为完成计算仍需求值的表达式。

在本章定义的消息接口语境下，CPS 变换恰好能够实现暂停、恢复和分叉。一旦将
HOPPL 程序变换为 CPS 形式，我们就能在每个 `sample` 和 `observe`
表达式处获得续体。该续体可以被调用一次以继续计算，也可以被调用多次以分叉计算。

将程序变换为续体传递风格的方法有很多。这里我们将介绍一种相对简单的变换；关于优化效果更好的
CPS 变换，参见 [6]。我们定义 $arrow.b.double_c$ 关系
$ e \, thin kappa \, thin sigma arrow.b.double_c e' . $ 这里 $e$ 是一个
HOPPL 表达式，$kappa$ 是续体。最后的 $e'$ 是在续体 $kappa$ 下对 $e$ 进行
CPS
变换所得的结果。与其他关系一样，我们通过分别考察每种表达式形式并使用推断规则记法来定义
$arrow.b.double_c$ 关系。与地址化变换一样，随后我们使用该关系定义程序
$q$ 的 CPS 变换，该变换由另一个关系指定：
$ q \, thin sigma arrow.b_c q' . $ 为了保证通用性，我们将引入参数
$sigma$；它通常并不是 CPS 变换的一部分。

该变量用于存储可变状态，或任何需要贯穿整个计算传递的信息。例如，如果我们想实现对函数记忆化的支持，那么
$sigma$ 将保存记忆化表。

在 Anglican 和 WebPPL 中，$sigma$
保存推断算法需要跟踪的所有状态，因此其作用类似于我们在第~6
章的求值器中贯穿传递的变量
$sigma$。在本章定义的消息接口中，所有推断状态都由控制器进程存储。此外，HOPPL
中不存在可变状态。因此，唯一需要传递给执行过程的状态是进程
id；执行过程在向控制器进程发送消息时，需要用它来传达自己的
id。为简化记法，在接下来的各节中，我们使用 $sigma$ 同时表示 CPS
状态和进程 id。

#strong[变量、过程名与常量]~$ v \, thin kappa \, thin sigma arrow.b.double_c #raw("(") kappa med sigma med v #raw(")") #h(2em) f \, thin kappa \, thin sigma arrow.b.double_c #raw("(") kappa med sigma med f #raw(")") #h(2em) frac(upright(c p s) \( c \) = overline(c), c \, thin kappa \, thin sigma arrow.b.double_c #raw("(") kappa med sigma med overline(c) #raw(")")) $
当 $e$ 是变量 $v$ 或过程名 $f$ 时，CPS
变换只是以该变量的值为参数调用续体。对于布尔值、整数和实数等基类型常量值
$c$，情况也是如此。需要特殊处理的是常量原语函数
$c$：它们需要经过变换，以接受续体和状态作为参数。我们使用子程序
$upright(c p s) \( c \)$
完成这一操作；它保持基类型常量不变，并将这些原语函数变换为过程
$ overline(c) = upright(c p s) \( c \) = #raw("(fn[v₁ v₂ κ state](κ state (c v₁ v₂)))") . $
变换后的过程接受 $kappa$ 和 $sigma$ 作为额外参数。调用时，它会计算返回值
#raw("(c v₁ v₂)")，并将该值连同状态 $sigma$ 一起传递给续体
$kappa$。对于所有常见运算符 $c$，例如 #raw("+") 和 #raw("*")，我们用
$overline(c)$ 表示其 CPS 变体，例如 $overline(#raw("+"))$ 和
$overline(#raw("*"))$。

#strong[If 形式。]~对 if
形式求值包含两个步骤。首先计算谓词，然后计算条件为真时的分支或另一分支。在将
if 形式变换为 CPS
时，我们会把这一顺序"由内向外翻转"，也就是说，首先变换两个分支，然后使用变换后的分支定义一个变换后的
if 表达式；该表达式先计算谓词，再选择正确的分支
$ frac(e_2 \, thin kappa \, thin sigma arrow.b.double_c e'_2 & e_3 \, thin kappa \, thin sigma arrow.b.double_c e'_3\
upright("选择一个全新的变量 ") v med med & e_1 \, #raw("(fn [state v] (if v eprime₂ eprime₃))") \, thin sigma arrow.b.double_c e', #raw("(if e₁ e₂ e₃)") \, thin kappa \, thin sigma arrow.b.double_c e') $
该推断规则首先在续体 $kappa$ 下变换两个分支 $e_1$ 和
$e_2$。这会得到表达式 $e'_1$ 和
$e'_2$，它们将各自分支的值传递给续体。给定这些表达式后，我们再定义一个新的续体
#raw("(fn [state v] (if v e'₂ e'₃))")，它接受谓词的值并选择相应的分支。然后，我们使用这个续体来变换谓词表达式
$e_1$。

这条推断规则展示了 CPS
变换的一项基本机制，即在求值过程中#emph[动态地]创建续体。为了说明这一点，我们考虑表达式
#raw("(if true 1 0)")，它被变换为

#plaincode[
```clojure
    ((fn [σ v]
      (if v
       (κ σ 1)
       (κ σ 0))) σ true)
```
]

CPS 变换接受一个 HOPPL 程序以及两个变量 $kappa$ 和 $sigma$，并返回一个
HOPPL 程序，其中 $kappa$ 和 $sigma$
是自由变量。对该程序求值时，我们会把状态和谓词的值传递给一个新创建的匿名过程，该过程以相应分支的值为参数调用续体
$kappa$。重要之处在于，CPS
变换创建的是一个过程的#emph[源代码]，而不是过程本身。换言之，直到对变换后的程序求值时，顶层续体才会被创建。当我们定义过程调用的
CPS 变换时，这一性质将被证明是至关重要的。

#strong[过程定义]~要变换一个匿名过程，我们需要将该过程变换为接受续体和状态参数的过程，并将过程体变换为把返回值传递给续体。我们使用以下规则：
$ frac(upright("选择一个新的变量 ") kappa' #h(2em) e \, thin kappa' \, thin sigma arrow.b.double_c e', #raw("(fn [v₁ … vₙ] e)") \, thin kappa \, thin sigma arrow.b.double_c #raw("(κ state (fn [v₁ … vₙ") #raw("κprime state]")#raw("eprime))")) $
我们引入一个新的续体变量 $kappa'$，并在这个新的 $kappa'$
下递归地变换过程体 $e$。然后，我们使用变换后的过程体 $e'$
定义一个新过程，并将其传递给原来的续体
$kappa$。注意，原来的续体期望接收的是一个过程，而不是过程的返回值。例如，
$ #raw("(fn []1)") \, thin kappa \, thin sigma arrow.b.double_c #raw("(κ state(fn [") kappa' med sigma #raw("](") kappa' med sigma med 1#raw(")))") $
续体参数 $kappa'$ 接收原过程的结果 $1$，而当前续体 $kappa$
接收的是该过程本身的 CPS 变换版本。

#strong[过程调用]~要计算一个过程调用，我们通常会先计算每个参数，将参数值绑定到参数变量，然后计算过程体。在执行
CPS 变换时，我们再次反转这一顺序：
$ frac(upright("选择新的变量 ") v_0 \, dots.h \, v_n\
e_n \, thin #raw("(fn [state vₙ] (v₀ v₁… vₙ κ state))") \, thin sigma arrow.b.double_c e'_n\
e_i \, thin #raw("(fn [state vᵢ]") med e'_(i + 1) #raw(")") \, thin sigma arrow.b.double_c e'_i med med upright("其中 ") i = \( n - 1 \) \, dots.h \, 0, #raw("(e₀ e₁ … eₙ)") \, thin kappa \, thin sigma arrow.b.double_c e'_0) $
我们首先构造一个续体 #raw("(fn [state vₙ] (v₀ v₁ … vₙ κ state))") 它以续体 $kappa$ 和状态 $sigma$
调用变换后的过程 $v_0$。注意，这个续体是"不完整的"，因为
$v_0 \, dots.h \, v_(n - 1)$
是未绑定变量，并没有传递给该续体。为了绑定这些变量，我们变换表达式，并将结果
$e'_n$ 放入另一个为变量 $v_(n - 1)$
创建续体的表达式中。我们递归地继续执行这种"先变换、再嵌套"的过程，直到定义出创建续体
#raw("(fn [σ v₀] …)")
的源代码，该续体接受变换后的过程作为参数。这里，动态创建续体的能力变得至关重要；我们在前面对
if 表达式的讨论中已经强调了这一点。

为了更好地理解其中的过程，让我们考虑 HOPPL 表达式
#raw("(+ 1 2)")。根据上面定义的规则，我们知道 1 和 2 保持不变，而原语函数
#raw("+") 将被变换为一个过程
$overline(#raw("+"))$，该过程额外接受一个续体和一个状态作为参数。#raw("(+ 1 2)")
的 CPS 变换为

#plaincode[
```clojure
    ((fn [σ v₀]
       ((fn [σ v₁]
          ((fn [σ v₂]
             (v₀ v₁ v₂ κ σ)
           ) σ 2)
        ) σ 1)
     ) σ cps+)
```
]

这个表达式初看起来可能不太容易阅读。它等价于下面嵌套的 #raw("let")
表达式，后者更容易理解（你可以通过去除语法糖来验证这一点）：

#plaincode[
```clojure
    (let [σ σ
          v₀ cps+]
      (let [σ σ
            v₁ 1]
        (let [σ σ
              v₂ 2]
          (v₀ v₁ v₂ κ σ))))
```
]

为了突出续体的定义位置，我们也可以将每个匿名过程赋给一个变量名，从而等价地重写该表达式：

#plaincode[
```clojure
    (let [κ₀ (fn [σ v₀]
              (let [κ₁ (fn [σ v₁]
                        (let [κ₂ (fn [σ v₂]
                                  (v₀ v₁ v₂ κ σ))]
                          (κ₂ σ 2)))]
                (κ₁ σ 1)))
      (κ₀ σ cps+))
```
]

从表达式的这种形式可以清楚地看到，我们在运行时以嵌套方式定义了 3
个续体。最外层的续体 $kappa_0$ 接受 $sigma$ 和
$overline(#raw("+"))$。该续体 $kappa_0$ 又定义了一个续体
$kappa_1$，后者接受 $sigma$ 和第一个参数。续体 $kappa_1$ 定义第三个续体
$kappa_2$，后者接受 $sigma$ 和第二个参数，并调用经过 CPS 变换的函数。

这个例子说明了续体如何同时记录计算的剩余部分以及迄今为止已经定义的变量。$kappa_2$
引用了 $v_0$ 和 $v_1$；这两个变量之所以在作用域内，是因为 $kappa_2$
定义在对 $kappa_1$ 的调用内部（其中定义了 $v_1$），而 $kappa_1$
又定义在对 $kappa_0$ 的调用内部（其中定义了
$v_0$）。用函数式编程的术语来说，续体 $kappa_2$ #emph[捕获了]变量 $v_0$
和 $v_1$。如果我们想中断计算，那么可以返回一个元组
#raw("[κ₂ σ v₂]")，而不是计算续体调用 #raw("(κ₂ σ v₂)")。此时，续体 $kappa_2$
实际上包含了变量 $v_0$ 和 $v_1$ 的一个快照。

#strong[观测与采样]~$ frac(upright("选择新的变量 ") v_(upright(a d d r)) \, v_1 \, v_2\
e_2 \, thin #raw("(fn [state v₂] (") overline(#raw("observe")) #raw("vₐddᵣ v₁ v₂ κ state))") \, thin sigma arrow.b.double_c e'_2\
e_1 \, thin #raw("(fn [state v₁] e₂prime")#raw(")") \, thin sigma arrow.b.double e'_1\
e_(upright(a d d r)) \, thin #raw("(fn [state vₐddᵣ] e₁prime")#raw(")") \, thin sigma arrow.b.double e'_(upright(a d d r)), #raw("(observe eₐddᵣ e₁ e₂)") \, thin kappa \, thin sigma arrow.b.double_c e'_(upright(a d d r)))\
\
frac(upright("选择新的变量 ") v_(upright(a d d r)) \, v\
e \, thin #raw("(fn [state v] (") overline(#raw("sample")) #raw("vₐddᵣ v κ state))") \, thin sigma arrow.b.double_c e'\
e_(upright(a d d r)) \, thin #raw("(fn [state vₐddᵣ] eprime")#raw(")") \, thin sigma arrow.b.double e'_(upright(a d d r)), #raw("(sample eₐddᵣ e)") \, thin kappa \, thin sigma arrow.b.double_c e'_(upright(a d d r))) $
这两条规则是概率编程语言 CPS 变换所特有的。它们将 `observe` 和 `sample`
算子替换为各自的 CPS 等价形式 $overline(mono("observe"))$ 和
$overline(mono("sample"))$；后者额外接受两个参数：表示当前续体的 $kappa$
和表示当前状态的
$sigma$。在这一翻译中，我们假设已经应用了地址化变换，从而为 sample 和
observe 添加了地址 $e_(upright(a d d r))$ 作为参数。

实现 $overline(mono("observe"))$ 和 $overline(mono("sample"))$
就相当于为概率程序编写推断算法。当程序执行遇到
$overline(mono("observe"))$ 或 $overline(mono("sample"))$
表达式之一时，它会暂停执行，并将控制权交还给推断算法，同时提供有关地址
$alpha$、参数、当前续体 $kappa$ 和当前状态 $sigma$
的信息。在下一节中，我们将讨论如何实现这些操作。

#strong[程序翻译]~

目前已经定义的表达式 CPS 变换使程序翻译成为可能。下面的推断规则使用关系
$q arrow.b_c q'$ 来表示这一过程，该关系意味着程序 $q$ 的 CPS 变换为
$q'$：
$ frac(upright("选择新的变量 ") v \, sigma \, sigma' #h(2em) e \, thin #raw("(fn [state v] (return v state))") \, thin sigma' arrow.b.double_c e', #raw("(fn [α] e)") arrow.b_c #raw("(fn [α state'] eprime)")) $
$ frac(upright("选择新的变量 ") kappa \, sigma #h(2em) e \, thin kappa \, thin sigma arrow.b.double_c e' #h(2em) q arrow.b_c q', #raw("(defn f [v₁ … vₙ] e) q") arrow.b_c #raw("(defn f [v₁ … vₙ κ state] eprime) qprime")) $
程序的 CPS 变换与表达式的 CPS
变换之间的主要区别在于，第一条规则使用了默认续体；该续体通过调用
#raw("return") 函数返回其输入 $v \, sigma$。

== 6.4 消息接口实现
现在，我们已经将地址插入程序，并将程序变换为 CPS
形式，可以开始执行推断了。为此，我们将实现第~6.1
节中概述的消息接口。在该接口中，推断控制器进程启动概率程序的多个副本，而每个
`sample` 和 `observe`
表达式都会中断这些副本的执行。中断时，每次程序执行都会向控制器发送一条消息，然后由控制器执行需要完成的任何推断操作。这些操作可能包括采样一个新值、重用已存储的值、计算对数概率，以及对程序执行进行重采样。完成这些操作后，控制器会向各程序执行发送消息，以继续或分叉计算。

正如我们之前指出的，消息接口在控制器进程与执行进程之间建立了一个抽象边界。只要每个进程都能够发送和接收消息，它就无需了解另一个进程的内部实现。这意味着，如有必要，这两个进程可以用不同的语言实现，甚至可以在不同的机器上执行。

为了清晰突出模型执行与推断之间的这种分离，我们将采用客户端-服务器架构来实现消息协议。服务器负责执行程序，客户端则负责推断过程，它向服务器发送请求，以启动、继续和分叉进程。我们假设存在一个接口，能够以请求和响应的形式支持集中协调的异步消息传递。ZeroMQ
[103]
等常见网络软件包为这些模式提供了抽象。我们还假设存在一种用于定义消息并将其序列化的机制，例如
protobuf
[38]。在操作层面，该接口最重要的要求是能够序列化和反序列化分布对象；这实际上意味着推断过程和建模语言必须实现同一组分布原语。

#strong[推断控制器中的消息。]~在实现推断控制器（即客户端）的语言中，我们假设存在一个具有
4 种参数签名的 $upright(s e n d)$ 方法，这些签名已在前面的第~6.1
节中介绍过：

- $upright(s e n d) \( #raw("\"start\"") \, sigma \)$：以 为 ID
  启动一个新进程。

- $upright(s e n d) \( #raw("\"continue\"") \, sigma \, c \)$：以参数 $c$
  继续进程 。

- $upright(s e n d) \( #raw("\"fork\"") \, sigma \, sigma' \, c \)$：将进程
  分叉为一个 ID 为 $sigma'$ 的新进程，并以参数 $c$ 继续执行。

- $upright(s e n d) \( #raw("\"kill\"") \, sigma \)$：停止进程 的执行。

此外，我们假设存在一个 $upright(r e c e i v e)$
方法，用于监听来自执行服务器的响应。

#strong[执行服务器中的消息。]~运行经 CPS 变换的 HOPPL
程序的执行服务器，本身完全可以用 HOPPL
实现。执行服务器必须能够接收来自推断控制器的请求并返回响应。为此，我们假设原语函数
#raw("receive") 和 #raw("send") 已经存在。我们在第~6.1 节中定义的 3
种响应是：

- #raw("(send \"sample\" id α d)")：进程 $sigma$ 已到达一个 `sample` 表达式，其地址为
  $alpha$，分布为 $d$。

- #raw("(send \"observe\" id α d c)")：进程 $sigma$ 已到达一个 `observe` 表达式，其地址为
  $alpha$，分布为 $d$，值为 $c$。

- #raw("(send \"return\" id c)")：进程 $sigma$ 已终止，返回值为 $c$。

为了实现这种消息架构，我们需要改变 `sample` 和 `observe`
的行为。回忆一下，在 CPS 变换中，我们使用了对应的 CPS 形式
$overline(mono("sample"))$ 和
$overline(mono("observe"))$。为了中断计算，我们将提供一种返回元组而非调用续体的实现。类似地，我们还将实现
#raw("return")，使其产生一个包含状态（即进程 ID）和返回值的元组：

#plaincode[
```clojure
  (defn cpssample [id α d  κ]
    ["sample" id α d κ])

  (defn cpsobserve [id α d c κ]
    ["observe" id α d c κ])

  (defn return [id c]
    ["return" id c])
```
]

现在，我们假设执行服务器从文件中读入某个程序源代码，解析该源代码，应用地址化变换和
CPS 变换，然后对源代码求值以创建程序：

#plaincode[
```clojure
  (def program
    (eval (cps-transform
            (address-transform
              (parse "program.hoppl")))))
```
]

定义这个程序之后，我们将实现一个请求处理器，它接受一个进程表和一条传入消息。

#plaincode[
```clojure
  (defn handler [processes message]
    (let [request-type (first message)]
      (case request-type
        "start" (let [[id] (rest message)
                      output (program default-addr id)]
                  (respond processes output))
        "continue" (let [[id c] (rest message)
                         κ (get processes id)
                         output (κ id c)]
                     (respond processes output))
        "fork" (let [[id id' c] (rest message)
                     κ (get processes id)
		     output (κ id' c)]
		 (respond (put processes id' κ) output))
	"kill" (let [[id] (rest message)]
		 (remove processes id)))))
```
]

为了处理消息，处理器会根据请求类型进行分派。对于
#raw("\"start\"")，它通过调用编译后的 #raw("program") 启动一个新进程。对于
#raw("\"kill\"")，它只是从进程表中删除相应的续体。对于 #raw("\"continue\"") 和
#raw("\"fork\"")，它从进程表中取出一个续体并继续执行。对于每一种请求类型，程序或续体都会返回一个元组，该元组是对
、 或 #raw("return") 的一次调用的输出。随后，处理器调用第二个函数：

#plaincode[
```clojure
  (defn respond [processes output]
    (let [response-type (first output)]
      (case response-type
        "sample" (let [[id α d κ] (rest output)]
                    (send "sample" id α d)
                    (put processes id κ))
        "observe" (let [[id α d c κ] (rest output)]
                    (send "observe" id α d c)
                    (put processes id κ))
        "return" (let [[id c] (rest output)]
                   (send "return" σ c)
                   (remove processes id)))))
```
]

该函数根据响应类型进行分派，发送相应的消息，并返回一个进程表；如果需要，该进程表会更新为包含相应续体。现在，所有机制都已就绪，我们可以将执行循环定义为一个递归函数：

#plaincode[
```clojure
  (defn execution-loop [processes]
    (let [processes (handler processes (receive))]
      (execution-loop processes)))
```
]

== 6.5 似然加权
为了具备运行、中断、恢复和分叉 HOPPL
程序的能力，我们做了相当多的工作。不过，其回报是，我们现在已经实现了一个接口，可以用它轻松编写许多不同的推断算法。下面通过一系列推断算法来说明这一优势，首先是似然加权。

算法~6.1
明确给出了似然加权的推断控制器；在本章开头，我们曾从较高层次描述过该控制器。在这一实现中，我们启动程序的
$L$ 次执行。对于每次执行，我们使用函数 定义一个唯一的进程 ID
$sigma$，并将初始对数权重设为
$log W_sigma arrow.l 0$。然后，我们反复监听响应。在 #raw("\"sample\"")
中断处，我们从先验中采样并继续执行。在 #raw("\"observe\"") 中断处，我们更新 ID
为 $sigma$ 的进程的对数权重，并以观测值继续执行。当一次执行以
#raw("\"return\"") 中断完成时，我们通过调用过程 输出返回值 $c$ 和累积的对数权重
$log W_sigma$；根据实际需要，该过程可以将结果保存到磁盘、打印到标准输出，或将样本存入某个数据库。

请注意，这个控制器进程是完全异步的。这意味着，如果我们将函数 #raw("execution-loop")
实现为多线程的，就可以直接利用似然加权算法天然易于并行的特性来加速执行。

#algblock([6.1], [似然加权的推断控制器])[
#block(inset: (left: 0.0em))[#strong[对] $ell = 1 \, dots.h \, L$ #strong[执行]]
#block(inset: (left: 1.5em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 启动程序的 $L$ 个副本]]
#block(inset: (left: 1.5em))[$sigma arrow.l upright(n e w i d) \( \)$]
#block(inset: (left: 1.5em))[$log W_sigma arrow.l 0$]
#block(inset: (left: 1.5em))[$upright(s e n d) \( #raw("\"start\"") \, thin sigma \)$]
#block(inset: (left: 0.0em))[$l arrow.l 0$]
#block(inset: (left: 0.0em))[#strong[当] $l < L$ #strong[时]]
#block(inset: (left: 1.5em))[$mu arrow.l$ $\( \)$]
#block(inset: (left: 1.5em))[#strong[分支] $mu$]
#block(inset: (left: 3.0em))[#strong[情形] $\( #raw("\"sample\"") \, thin sigma \, thin alpha \, thin d \)$]
#block(inset: (left: 4.5em))[$x arrow.l$ $\( d \)$]
#block(inset: (left: 4.5em))[$\( #raw("\"continue\"") \, thin sigma \, thin x \)$]
#block(inset: (left: 3.0em))[#strong[情形] $\( #raw("\"observe\"") \, thin sigma \, thin alpha \, thin d \, thin c \)$]
#block(inset: (left: 4.5em))[$log W_sigma arrow.l log W_sigma + upright(l o g - p r o b) \( d \, thin c \)$]
#block(inset: (left: 4.5em))[$\( #raw("\"continue\"") \, thin sigma \, thin c \)$]
#block(inset: (left: 3.0em))[#strong[情形] $\( #raw("\"return\"") \, thin sigma \, thin c \)$]
#block(inset: (left: 4.5em))[$l arrow.l l + 1$]
#block(inset: (left: 4.5em))[$\( c \, thin log W_sigma \)$]
]

== 6.6 Metropolis-Hastings 算法
接下来，我们使用该接口实现一个单点 Metropolis-Hastings 算法。
完整算法见算法~6.2，其总体结构与第~4.2节中针对一阶语言给出的基于求值的算法非常接近。

#algblock([6.2], [Metropolis-Hastings 的推断控制器])[
#block(inset: (left: 0.0em))[$ell arrow.l 0$]
#block(inset: (left: 0.0em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 迭代计数器]]
#block(inset: (left: 0.0em))[$r \, cal(X) \, log cal(P) arrow.l #raw("nil") \, \[ \] \, \[ \]$]
#block(inset: (left: 0.0em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 当前迹]]
#block(inset: (left: 0.0em))[$cal(X)' \, log cal(P)'$]
#block(inset: (left: 0.0em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 提议迹]]
#block(inset: (left: 0.0em))[#strong[函数] `accept`\($beta \, cal(X)' \, cal(X) \, log cal(P)' \, log cal(P)$)]
#block(inset: (left: 1.5em))[… #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 与算法~4.4相同]]
#block(inset: (left: 0.0em))[$ell arrow.l ell + 1$]
#block(inset: (left: 0.0em))[$beta tilde.op upright(u n i f o r m) \( upright(d o m) \( cal(X) \) \)$]
#block(inset: (left: 0.0em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 选择一个要修改的地址]]
#block(inset: (left: 0.0em))[\(#raw("\"start\""), ())]
#block(inset: (left: 0.0em))[$mu arrow.l$ $\( \)$]
#block(inset: (left: 0.0em))[#strong[分支] $mu$]
#block(inset: (left: 1.5em))[#strong[情形] $\( #raw("\"sample\"") \, thin sigma \, thin alpha \, thin d \)$]
#block(inset: (left: 3.0em))[#strong[若] $alpha in upright(d o m) \( cal(X) \) without { beta }$]
#block(inset: (left: 4.5em))[$cal(X)' \( alpha \) arrow.l cal(X) \( alpha \)$]
#block(inset: (left: 3.0em))[#strong[否则]]
#block(inset: (left: 4.5em))[$cal(X)' \( alpha \) arrow.l$ $\( d \)$]
#block(inset: (left: 3.0em))[$log cal(P)' \( alpha \) arrow.l$ $\( d \, cal(X)' \( alpha \) \)$]
#block(inset: (left: 3.0em))[$\( #raw("\"continue\"") \, sigma \, cal(X)' \( alpha \) \)$]
#block(inset: (left: 1.5em))[#strong[情形] $\( #raw("\"observe\"") \, thin sigma \, thin alpha \, thin d \, thin c \)$]
#block(inset: (left: 3.0em))[$log cal(P)' \( alpha \) arrow.l$ $\( d \, c \)$]
#block(inset: (left: 3.0em))[$\( #raw("\"continue\"") \, sigma \, c \)$]
#block(inset: (left: 1.5em))[#strong[情形] $\( #raw("\"return\"") \, thin sigma \, thin c \)$]
#block(inset: (left: 3.0em))[#strong[若] $ell = 1$]
#block(inset: (left: 4.5em))[$u arrow.l 1$]
#block(inset: (left: 4.5em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 第一次迭代总是接受]]
#block(inset: (left: 3.0em))[#strong[否则]]
#block(inset: (left: 4.5em))[$u tilde.op upright(u n i f o r m - c o n t i n u o u s) \( 0 \, 1 \)$]
#block(inset: (left: 3.0em))[#strong[若] $u < upright(a c c e p t) \( beta \, cal(X)' \, cal(X) \, log cal(P)' \, log cal(P) \)$]
#block(inset: (left: 4.5em))[$r \, cal(X) \, log cal(P) arrow.l c \, cal(X)' \, log cal(P)'$]
#block(inset: (left: 3.0em))[$\( r \, 0.0 \)$]
#block(inset: (left: 3.0em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ MH 样本不带权重]]
]

该算法与第~4.2节中的算法之间的主要差异源于动态地址化。在 FOPPL
中，每个函数都保证只被调用有限次。这意味着我们可以展开整个计算过程，将函数内联，并为每一个可能被求值的
`sample` 和 `observe` 形式实际标注一个唯一标识符。而在 HOPPL
中，程序可能包含无界多个可被遇到的地址，因此必须采用我们在第~6.1节中定义的地址化变换。

与第~4.2节中基于求值器的实现一样，推断控制器为当前样本维护一条迹
$cal(X)$，并为当前提议维护一条迹 $cal(X)'$，用于记录每个被求值的
`sample` 形式的取值。我们还维护映射 $log cal(P)$ 和
$log cal(P)'$，其中保存每个 `sample` 和 `observe`
形式的对数概率。接受率的计算方式与算法~4.4完全相同。

与第~4章中的实现一样，该算法的一个低效之处在于，当提议修改单个随机选择时，我们需要重新运行整个程序。相比之下，第~3.4节中基于图模型的
MH
采样器能够避免重新求值那些不引用已更新随机变量的表达式。近期研究探索了多种避免这一开销的方法。在基于
CPS 的实现中，我们在每个地址 $alpha$ 处存储续体函数。当提议更新变量
$alpha$ 时，我们知道计算中位于 $alpha$
之前的任何步骤都不会发生变化。这意味着可以通过调用 $alpha$
处的续体来跳过程序这一部分的重新执行。Anglican 中的实现采用了这一优化
[128]。第二种优化是调用点缓存 [111]，它以同时考虑参数值和函数闭包所捕获环境的方式记忆化函数的返回值；当参数和环境完全相同时，便可跳过提议中的重新执行。

== 6.7 序贯蒙特卡洛
#algblock([6.3], [SMC 的推断控制器])[
#block(inset: (left: 0.0em))[$log hat(Z) arrow.l 0.0$]
#block(inset: (left: 0.0em))[#strong[对] $l$ ∈ $1 \, dots.h \, L$ #strong[执行]]
#block(inset: (left: 1.5em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 启动程序的 $L$ 个副本]]
#block(inset: (left: 1.5em))[\(#raw("\"start\""), ())]
#block(inset: (left: 0.0em))[$l arrow.l 0$]
#block(inset: (left: 0.0em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 粒子计数器]]
#block(inset: (left: 0.0em))[#strong[当] $l < L$ #strong[时]]
#block(inset: (left: 1.5em))[$mu arrow.l$ $\( \)$]
#block(inset: (left: 1.5em))[#strong[分支] $mu$]
#block(inset: (left: 3.0em))[#strong[情形] $\( #raw("\"sample\"") \, thin sigma \, thin alpha \, thin d \)$]
#block(inset: (left: 4.5em))[$x arrow.l$ $\( d \)$]
#block(inset: (left: 4.5em))[$\( #raw("\"continue\"") \, sigma \, x \)$]
#block(inset: (left: 3.0em))[#strong[情形] $\( #raw("\"observe\"") \, thin sigma \, thin alpha \, thin d \, thin c \)$]
#block(inset: (left: 4.5em))[$l arrow.l l + 1$]
#block(inset: (left: 4.5em))[$sigma_l \, log W_l arrow.l sigma \, upright(l o g - p r o b) \( d \, c \)$]
#block(inset: (left: 4.5em))[#strong[若] $l = 1$]
#block(inset: (left: 6.0em))[$alpha_(upright("cur")) arrow.l alpha$]
#block(inset: (left: 6.0em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 设置当前 `observe` 的地址]]
#block(inset: (left: 4.5em))[#strong[若] $l > 1$]
#block(inset: (left: 6.0em))[$bold("assert") med alpha_(upright("cur")) = alpha$]
#block(inset: (left: 6.0em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 确保地址相同]]
#block(inset: (left: 4.5em))[#strong[若] $l = L$]
#block(inset: (left: 6.0em))[$o_1 \, dots.h \, o_L arrow.l$ $\( W_1 \, dots.h \, W_L \)$]
#block(inset: (left: 6.0em))[$log hat(Z) arrow.l log hat(Z) + log 1 / L sum_(l = 1)^L W_l$]
#block(inset: (left: 6.0em))[#strong[对] $l' = 1 \, dots.h \, L$ #strong[执行]]
#block(inset: (left: 7.5em))[#strong[对] $i = 1 \, dots.h \, o_l$ #strong[执行]]
#block(inset: (left: 9.0em))[\(#raw("\"fork\""), $sigma_(l')$, (), $c$)]
#block(inset: (left: 7.5em))[\(#raw("\"kill\""), $sigma_(l')$)]
#block(inset: (left: 6.0em))[$l arrow.l 0$]
#block(inset: (left: 6.0em))[ #h(0.8em)#text(fill: luma(105), style: "italic")[\/\/ 重置粒子计数器]]
#block(inset: (left: 3.0em))[#strong[情形] $\( #raw("\"return\"") \, thin sigma \, thin c \)$]
#block(inset: (left: 4.5em))[$l arrow.l l + 1$]
#block(inset: (left: 4.5em))[$\( c \, log hat(Z) \)$]
]

尽管前两个算法与针对 FOPPL 给出的算法非常相似，但在 HOPPL 环境中运行 SMC
要稍微复杂一些，不过这也为推断的扩展性和效率带来了重要机遇。我们需要利用
$#raw("\"fork\"")$ 消息；此外，由于 HOPPL
代码的执行方式（可能）具有异步性，我们需要谨慎地跟踪模型程序各个运行副本的执行
ID。

算法~6.3给出了一个 SMC 推断控制器。与似然加权的实现一样，我们并行启动
$L$
次执行，然后监听响应。当某次执行到达采样中断时，我们只需从先验中采样并继续执行。当其中某次执行到达一个
`observe` 时，我们需要执行重采样步骤，但必须等到所有执行都到达同一个
`observe` 后才能进行。因此，我们将当前 `observe` 的地址存储在变量
$alpha_(upright("cur"))$ 中，并使用粒子计数器 $l$
跟踪已有多少次执行到达当前 `observe`。对于每次执行，我们在该 `observe`
处存储进程 ID $sigma_l$ 和增量对数权重
$log W_l$。注意，由于从运行中的程序接收消息的顺序是不确定的，因此不同粒子的各个索引
$1 \, dots.h \, L$ 在相邻两个 `observe` 之间并不具有任何特定含义。

该算法中一个重要的考虑因素同样适用于第~4.3节中的实现，即 SMC
中的重采样必须发生在程序的每次执行都会到达的某个中断序列上。在第~4.3节中，我们在用户指定的一系列断点地址
$y_1 \, dots.h \, y_N$ 处执行重采样。这里，我们只是简单地假设 HOPPL
程序总会以相同顺序求值相同的 `observe`
序列，并在不满足这一条件时抛出错误。该策略的一个局限在于，它无法处理条件性出现的
`observe` 形式；例如，出现在 #raw("if") 形式分支内部的 `observe`
形式。如果我们需要为这类程序支持 SMC
推断，那么可以只在一部分保证会在程序的每次执行中以相同顺序出现的
`observe` 形式处进行重采样。这可以通过手动扩展 `observe` 形式（以及
$#raw("\"observe\"")$ 消息）来实现，以标注哪些 `observe`
应被视为触发重采样。另一种方法是实现一种有序的地址方案，也就是说，我们可以定义比较关系
$alpha < alpha'$，用于表示求值过程中地址 $alpha$ 处的中断是否先于地址
$alpha'$ 处的中断。当地址有序时，便可以实现多种由 SMC
推广而来的重采样策略 [135]，例如，当所有尚未重采样的执行都已到达地址满足
$alpha' > alpha$ 的中断时，在地址 $alpha$
处对这部分执行进行重采样的策略。

该 SMC 算法还可以作为粒子 MCMC 算法 [5]
的构建模块；这类算法将包含 $L$ 个粒子的一次 SMC 扫描用作
Metropolis-Hastings 算法中的块提议。针对 HOPPL 语言的粒子 MCMC 算法在
[141] 和 [96] 中有详细讨论。
