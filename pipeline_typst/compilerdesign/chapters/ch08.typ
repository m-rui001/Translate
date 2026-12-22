#import "../template.typ": *
#import "../figures.typ": *

#chead(8)[中间表示]

#sec("8.1")[引言]

大多数生产级编译器都使用*中间表示*（intermediate representation，IR），它介于源语言的抽象结构和目标汇编语言的具体结构之间。

IR 的设计目标是具有简单而规则的结构，以便于优化、分析和高效的代码生成。模块化的编译器通常会把每个优化或分析工具实现为独立的模块，这些模块读取并生成相同的 IR，从而可以轻松地按不同顺序选择和组合优化。

IR 通常有一种定义好的外部格式，可以以文本形式写入文件，以便在不相关的工具之间交换。虽然坚定的程序员也许能够读懂它，但它的本意通常并不是易于阅读。当被加载到内存中时，IR 表示为一种数据结构，以便于遍历其结构的算法使用。

可以使用许多不同种类的 IR：有些非常接近我们目前使用的 AST，有些则与目标汇编语言只有很短的距离。有些编译器甚至在不断降低的抽象层次上使用多种 IR。本章将考察 IR 的不同方法，并考虑它们的长处与短处。

#sec("8.2")[抽象语法树]

首先指出，如果目标只是生成汇编语言而无需大量优化或其他变换，那么 AST 本身就可以作为一种可用的 IR。一旦类型检查完成，就可以直接对 AST 应用强度削减和常量折叠这样的简单优化。然后，要生成汇编语言，只需对 AST 做一次后序遍历，为每个节点生成几条汇编指令即可。#footnote[这是我们在一个学期的课程中实现项目编译器所采用的方法，因为到达生成汇编语言这一最终目标的时间有限。]

#fig("图 8.1", [DAG 数据结构定义示例。], {
  raw("typedef enum {\n  DAG_ASSIGN,\n  DAG_DEREF,\n  DAG_IADD,\n  DAG_IMUL,\n  ...\n  DAG_NAME,\n  DAG_FLOAT_VALUE,\n  DAG_INTEGER_VALUE\n} dag_kind_t;\n\nstruct dag_node {\n  dag_kind_t kind;\n  struct dag_node *left;\n  struct dag_node *right;\n  union {\n    const char *name;\n    double float_value;\n    int integer_value;\n  } u;\n};", block: true)
}, width: 72%)

不过，在生产级编译器中，AST 并不是 IR 的好选择，主要因为它的结构过于丰富。每个节点都有大量不同的选项和子结构：例如，一个加法节点可能表示整数加法、浮点加法、布尔或运算或字符串拼接，具体取决于所涉及值的类型。这使得进行稳健的变换以及生成外部表示都变得困难。我们需要一种更底层的表示。

#sec("8.3")[有向无环图]

*有向无环图*（directed acyclic graph，DAG）是比 AST 简化了一步的表示。DAG 与 AST 类似，区别在于它可以具有任意的图结构，而且各个节点被大大简化，除了每个节点的类型和值之外，几乎没有或完全没有辅助信息。这要求我们拥有更多种类的节点类型，每一种都明确表明自己的用途。例如，图 8.1 给出了一种与我们项目编译器兼容的 DAG 数据结构定义。

现在假设我们编译一个简单的表达式 `x=(a+10)*(a+10)`。该表达式的 AST 会直接捕捉其语法结构：

#diagram(fig8_ast())

完成类型检查后，我们可能得知 `a` 是一个浮点值，因此在执行浮点运算之前必须把 10 转换成浮点数。此外，`a+10` 的计算只需执行一次，其结果值可以使用两次。

所有这些都可以用下面的 DAG 表示：它引入了一种新节点 `ITOF` 来执行整数到浮点的转换，并用 `FADD` 和 `FMUL` 节点执行浮点运算：

#diagram(fig8_dag())

DAG 通常还会更详细地表示与指针和数组相关的地址计算，以便在可能的时候共享和优化它们。例如，数组查找 `x=a[i]` 在 AST 中的表示非常简单：

#diagram(fig8_array_ast())

然而，数组查找实际上是通过把数组 `a` 的起始地址与下标 `i` 乘以数组成员大小相加来完成的，而成员大小通过查询符号表确定。这可以在 DAG 中表示成这样：

#diagram(fig8_array_dag())

作为代码生成之前的最后一步，还可以展开 DAG，加入局部变量的地址计算。例如，如果 `a` 和 `i` 分别存储在栈上帧指针 `FP` 之后 16 字节和 20 字节处，那么 DAG 可以展开成这样：

#diagram(fig8_array_dag_fp())

可以使用*值编号*（value-number）方法从 AST 构造 DAG。其思路是建立一个数组，每个条目包含一个 DAG 节点类型以及各个子节点的数组下标。每次想向 DAG 添加节点时，就在数组中搜索匹配的节点并复用它，以避免重复。DAG 的构造方式是对 AST 做一次后序遍历，并把每个元素加入数组。上面的 DAG 可以用下面这个值编号数组表示：

#align(center)[
  #table(
    columns: (auto, auto, auto, auto, auto),
    inset: (x: 10pt, y: 3.6pt),
    align: center,
    stroke: (x, y) => if y == 0 { (bottom: 0.6pt + luma(120)) } else { none },
    table.header([*编号*], [*Type*], [*Left*], [*Right*], [*Value*]),
    [1], [`NAME`], [], [], [`a`],
    [2], [`INT`], [], [], [`10`],
    [3], [`ITOF`], [2], [], [],
    [4], [`FADD`], [1], [3], [],
    [5], [`FMUL`], [4], [4], [],
    [6], [`ASSIGN`], [1], [5], [],
  )
]

显然，每次添加新节点时都在表中搜索等价节点，其复杂度是多项式级的。不过，只要每个单独的表达式有它自己的 DAG，绝对规模就保持相对较小。

通过设计 DAG 的表示方式，使所有必要信息都编码进节点类型，编写可移植的外部表示就变得很容易。例如，我们可以把每个节点表示为一个符号，后面跟着括号中的子节点：

#raw("ASSIGN(x,DEREF(IADD(DEREF(IADD(FP,16)),\n                  IMUL(DEREF(IADD(FP,20)),4))))", block: true)

显然，这种代码不便于人手工阅读和编写，但它非常容易打印，也非常容易解析，因此很容易在编译器的各个阶段之间传递，用于分析和优化。

那么，用 DAG 可以做哪些优化呢？一种简单的优化是*常量折叠*（constant folding），即把仅由常量组成的表达式约简为单个值的过程。#footnote[常量折叠是更一般的“部分执行”技术的一个狭义例子：在编译期执行程序的一部分，而把其余部分留到运行期。]这个能力很方便，因为程序员可能为了可读性或可维护性而把某些表达式保留为显式形式，同时又希望在可执行代码中享受单个常量带来的性能优势。

#grammar([DAG 常量折叠算法])[
  递归地检查 DAG，把作用于两个常量的所有运算符折叠成单个常量。\
  `ConstantFold( DagNode n ):`\
  #pad(left: 1.2em)[
    若 `n` 是叶子：返回；\
    否则：\
    #pad(left: 1.2em)[
      `n.left = ConstantFold(n.left);`\
      `n.right = ConstantFold(n.right);`\
      若 `n.left` 和 `n.right` 都是常量：\
      #pad(left: 1.2em)[
        `n.value = n.operator(n.left, n.right);`\
        `n.kind = constant;`\
        删除 `n.left` 和 `n.right`;
      ]
    ]
  ]
]

#fig("图 8.2", [常量折叠示例。], fig8_2())

假设你有一个表达式，计算某个天数中一共包含多少秒。程序员把它写成 `secs=days*24*60*60`，以清楚地表明一天有 24 小时、一小时有 60 分钟、一分钟有 60 秒。图 8.2 展示了 `ConstantFold` 会如何约简这个 DAG：算法向下遍历树，把 `IMUL(60,60)` 合并为 3600，再把 `IMUL(3600,24)` 合并为 86400。

#sec("8.4")[控制流图]

需要注意的是，DAG 本身适合编码表达式，但对于控制流或其他有序的程序结构，它就没有那么有效了。公共子表达式被合并的前提是：它们可以按任意顺序求值（与运算符优先级一致），并且 DAG 中已有的值不会改变。当我们考虑多条修改值的语句，或者重复、跳过语句的控制流结构时，这个假设就不再成立。

为了反映这一点，我们可以用*控制流图*（control flow graph，CFG）表示程序更高层的结构。控制流图是一个有向图（可能带环），其中每个节点由一组顺序语句构成的*基本块*（basic block）组成，图的边表示基本块之间可能的控制流。条件结构（如 `if` 或 `switch`）会导致图中的分支，而循环结构（如 `for` 或 `while`）会导致反向边。

例如，下面这段代码：

#raw("for(i=0;i<10;i++) {\n  if(i%2==0) {\n    print \"even\";\n  } else {\n    print \"odd\";\n  }\n  print \"\\n\";\n}\nreturn;", block: true)

会产生如下控制流图：

#fig("图 8.3", [控制流图示例。], fig8_3())

注意，控制流图的结构与 AST 不同：for 循环的 AST 会把每个控制表达式作为循环节点的直接子节点，而控制流图则按照实际执行的顺序排列它们。同样，if 语句从条件的每个分支都有一条边指向后续节点，因此可以很容易地追踪从一个组件到下一个组件的执行流。

#sec("8.5")[静态单赋值形式]

*静态单赋值*（static single assignment，SSA）形式#footnote[见本章“延伸阅读”中的 Cytron 等人（1991）。]是一种常用于复杂优化的表示。SSA 利用控制流中的信息，并给每个基本块加上一条新限制：变量不能改变它们的值。相反，每当变量被赋予新值时，就给它一个新的版本号。

例如，假设我们有下面这段代码：

#raw("int x = 1;\nint a = x;\nint b = a + 10;\nx = 20 * b;\nx = x + 30;", block: true)

我们可以把它改写成如下的 SSA 形式：

#raw("int x_1 = 1;\nint a_1 = x_1;\nint b_1 = a_1 + 10;\nx_2 = 20 * b_1;\nx_3 = x_2 + 30;", block: true)

一个特殊之处出现在变量在条件语句的两个分支中获得不同值的时候。在条件语句之后，变量可能是其中任何一个值，但我们不知道是哪一个。为了表达这一点，我们引入一个新函数 $phi(x, y)$，它表示在运行期可以选择值 $x$ 或 $y$。φ 函数不一定翻译成汇编输出中的一条指令，它的作用是把新值与其可能的旧值联系起来，从而反映控制流图。

例如，下面这段代码：

#raw("if(y<10) {\n  x=a;\n} else {\n  x=b;\n}", block: true)

会变成：

#raw("if(y_1<10) {\n  x_2=a;\n} else {\n  x_3=b;\n}\nx_4 = phi(x_2,x_3);", block: true)

#sec("8.6")[线性 IR]

*线性 IR*（linear IR）是*有序*的指令序列，更接近汇编语言这一最终目标。它失去了 DAG 的某些灵活性（DAG 不承诺特定的顺序），但能在同一种数据结构中表达表达式、语句和控制流。这使一些跨越多个表达式的优化技术成为可能。

线性 IR 没有统一的标准。线性 IR 通常看起来像一种理想化的汇编语言，拥有大量（或无限多）寄存器以及通常的算术和控制流操作。这里，我们假定有一种 IR：用 `LOAD` 和 `STOR` 在内存与寄存器之间移动值，三地址算术运算从左到右读取两个寄存器并写入第三个寄存器。我们的示例表达式看起来会是这样：

#raw("1. LOAD a\n   -> %r1\n2. LOAD $10\n   -> %r2\n3. ITOF %r2\n   -> %r3\n4. FADD %r1, %r3 -> %r4\n5. FMUL %r4, %r4 -> %r5\n6. STOR %r5\n   -> x", block: true)

这种 IR 很容易高效地存储，因为每条指令都可以是固定大小的四元组，表示操作以及最多三个参数。它的外部表示也很直接。

如示例所示，最方便的做法是假装存在无穷多个*虚拟寄存器*，每个新计算出的值都写入一个新寄存器。在这种形式下，通过观察寄存器第一次被写入的位置和最后一次被使用的位置，就能轻松识别一个值的*生命周期*（lifetime）。在这两点之间，该寄存器的值必须被保留。例如，`%r1` 的生命周期是从指令 1 到指令 4。

在任意给定指令处，我们还可以观察到活跃的虚拟寄存器集合：

#raw("1. LOAD a\n   -> %r1      活跃：%r1\n2. LOAD $10\n   -> %r2      活跃：%r1 %r2\n3. ITOF %r2\n   -> %r3      活跃：%r1 %r2 %r3\n4. FADD %r1, %r3 -> %r4   活跃：%r1 %r3 %r4\n5. FMUL %r4, %r4 -> %r5   活跃：%r4 %r5\n6. STOR %r5\n   -> x         活跃：%r5", block: true)

这一观察使得与指令排序有关的操作变得很容易。只要某条指令读取的值没有被移动到它们的定义之前，该指令就可以（在一个基本块内）移到更早的位置；同样，只要某条指令写入的值没有被移动到它们的使用之后，该指令就可以移到更晚的位置。移动指令可以减少代码生成时所需的物理寄存器数量，还可以缩短在流水线架构中的执行时间。

#sec("8.7")[栈机器 IR]

一种更紧凑的中间表示是*栈机器 IR*（stack machine IR）。这种表示被设计为在没有传统寄存器、只有一个栈来保存中间寄存器的虚拟栈机器上执行。栈机器 IR 通常有一条 `PUSH` 指令，把变量或字面值压入栈；还有一条 `POP` 指令，取出一个元素并保存到内存。二元算术运算符（如 `FADD` 或 `FMUL`）隐式地从栈中弹出两个值并把结果压入栈；一元运算符（`ITOF`）弹出一个值并压入一个值。还需要一些用于操作栈的辅助指令，例如 `COPY` 指令把一个值复制一份压入栈。

要从 DAG 生成栈机器 IR，只需遍历 AST 并（按后序）为每个叶子值生成一条 `PUSH`，为每个内部节点生成一条算术指令，并用一条 `POP` 指令把值赋给变量。

我们的示例表达式在栈机器 IR 中看起来会是这样：

#raw("PUSH a\nPUSH 10\nITOF\nFADD\nCOPY\nFMUL\nPOP x", block: true)

假设 `a` 的值是 5.0，那么直接执行这段 IR 会得到：

#align(center)[
  #table(
    columns: (auto, auto, auto),
    inset: (x: 8pt, y: 3.4pt),
    align: (left, left, left),
    stroke: (x, y) => if y == 0 { (bottom: 0.6pt + luma(120)) } else { none },
    table.header([*IR 操作*], [*栈*], [*状态*]),
    [`PUSH a`], [`5.0`], [—],
    [`PUSH 10`], [`10.0`], [`5.0`],
    [`ITOF`], [`15.0`], [`5.0`],
    [`FADD`], [`15.0`], [—],
    [`COPY`], [`225.0`], [`15.0`],
    [`FMUL`], [—], [—],
    [`POP x`], [], [],
  )
]

栈机器 IR 有许多优点：它比三元组或四元组的线性表示紧凑得多，因为不需要记录寄存器的细节；而且这种语言也很容易用简单的解释器实现。

不过，基于栈的 IR 要翻译成传统的基于寄存器的汇编语言稍微困难一些，原因恰恰是显式的寄存器名丢失了。要进一步变换或优化这种形式，必须把栈式 IR 中的隐式信息依赖关系重新转换成更显式的形式，例如 DAG 或带有显式寄存器名的线性 IR。

#sec("8.8")[实例]

几乎每一种编译器或语言都有自己特有的中间表示，带有一些本地特有的性质。为了让你对可能性有个概念，本节比较三种在 2017 年由编译器使用的不同 IR。对每一种，我们都展示编译下面这个简单算术表达式所产生的输出：

#raw("float f( int a, int b, float x ) {\n  float y = a*x*x + b*x + 100;\n  return y;\n}", block: true)

#subsec("8.8.1")[GIMPLE —— GNU 简单表示]

GNU 简单表示（GNU Simple Representation，GIMPLE）是 GNU C 编译器最早阶段使用的内部 IR。可以把 GIMPLE 看作一种被大幅简化的 C 形式：其中所有表达式都已被分解为静态单赋值形式下对各个值的单独运算。允许基本条件语句，循环则用 `goto` 实现。

我们的简单函数会产生如下 GIMPLE。注意，每个 SSA 值都声明为局部变量（名字很长），而每个运算符的类型仍然从局部类型声明中推断出来。

#raw("f (int a, int b, float x)\n{\n  float D.1597D.1597;\n  float D.1598D.1598;\n  float D.1599D.1599;\n  float D.1600D.1600;\n  float D.1601D.1601;\n  float D.1602D.1602;\n  float D.1603D.1603;\n  float y;\n  D.1597D.1597 = (float) a;\n  D.1598D.1598 = D.1597D.1597 * x;\n  D.1599D.1599 = D.1598D.1598 * x;\n  D.1600D.1600 = (float) b;\n  D.1601D.1601 = D.1600D.1600 * x;\n  D.1602D.1602 = D.1599D.1599 + D.1601D.1601;\n  y = D.1602D.1602 + 1.0e+2;\n  D.1603D.1603 = y;\n  return D.1603D.1603;\n}", block: true)

#subsec("8.8.2")[LLVM —— 低层虚拟机]

*低层虚拟机*（Low-Level Virtual Machine，LLVM）#footnote[http://llvm.org]项目是一套语言及相应的工具集，用于构建优化编译器和解释器。各种编译器前端都支持生成 LLVM 中间代码，这些代码可以由各种独立工具优化，然后再翻译成本地机器码，或翻译成供 Oracle JVM、Microsoft CLR 等虚拟机使用的字节码。

我们的简单函数会产生如下的 LLVM。注意，开头的几条 `alloca` 指令为局部变量分配空间，随后的 `store` 指令把参数移动到局部变量中；然后表达式每一步都以 SSA 形式计算，结果存储到局部变量 `y`。代码在每一步都显式说明了每个值的类型（32 位整数或浮点数）和对齐方式。

#raw("define float @f(i32 %a, i32 %b, float %x) #0 {\n  %1 = alloca i32, align 4\n  %2 = alloca i32, align 4\n  %3 = alloca float, align 4\n  %y = alloca float, align 4\n  store i32 %a, i32* %1, align 4\n  store i32 %b, i32* %2, align 4\n  store float %x, float* %3, align 4\n  %4 = load i32* %1, align 4\n  %5 = sitofp i32 %4 to float\n  %6 = load float* %3, align 4\n  %7 = fmul float %5, %6\n  %8 = load float* %3, align 4\n  %9 = fmul float %7, %8\n  %10 = load i32* %2, align 4\n  %11 = sitofp i32 %10 to float\n  %12 = load float* %3, align 4\n  %13 = fmul float %11, %12\n  %14 = fadd float %9, %13\n  %15 = fadd float %14, 1.000000e+02\n  store float %15, float* %y, align 4\n  %16 = load float* %y, align 4\n  ret float %16\n}", block: true)

#subsec("8.8.3")[JVM —— Java 虚拟机]

*Java 虚拟机*（Java Virtual Machine，JVM）是基于栈的机器的抽象定义。用 Java 编写的高级代码被编译成 `.class` 文件，其中包含 JVM 字节码的二进制表示。JVM 的最早实现是解释器，按显而易见的方式读取并执行 JVM 字节码；后来的实现把字节码即时（JIT）编译成本地汇编语言，直接执行。

我们的简单函数会产生如下的 JVM 字节码。注意，每条 `iload` 指令都引用一个局部变量，其中参数被看作前几个局部变量。因此，`iload 1` 把第一个局部变量（`int a`）压入栈，而 `fload 3` 把第三个局部变量（`float x`）压入栈。固定常量存储在类文件的一个数组中，并通过位置引用，因此 `ldc #2` 把位置 2 处的常量（100）压入栈。

#raw("0:  iload\n1:  i2f\n2:  fload\n4:  fmul\n5:  fload\n7:  fmul\n8:  iload\n9:  i2f\n10: fload\n12: fmul\n13: fadd\n14: ldc #2\n16: fadd\n17: fstore\n19: fload\n21: freturn", block: true)

#sec("8.9")[习题]

#numbers(
  [给编译器添加一个步骤，通过后序遍历把 AST 转换成 DAG，为每个 AST 节点创建一个或多个对应的 DAG 节点。],
  [编写代码，把 DAG 导出为本章所示的那种简单外部表示。适当地扩展 DAG，使其能表示控制流结构和函数定义。],
  [编写一个扫描器和解析器，读入 DAG 的外部表示并把它重建为数据结构。仔细考虑 IR 的文法类别，选择能工作的最简单实现。],
  [在第 2、3 步的基础上，编写一个独立的优化工具：读入 DAG 格式，执行常量折叠这样的简单优化，再把 DAG 以相同格式写回。],
)

#sec("8.10")[延伸阅读]

#numbers(
  [R. Cytron、J. Ferrante、B. Rosen、M. Wegman 和 F. Kenneth Zadeck，“Efficiently computing static single assignment form and the control dependence graph”（《高效计算静态单赋值形式与控制依赖图》），ACM Transactions on Programming Languages and Systems (TOPLAS)，第 13 卷第 4 期，1991 年。https://doi.org/10.1145/115372.115320],
  [J. Merrill，“Generic and GIMPLE: A new tree representation for entire functions”（《Generic 与 GIMPLE：一种面向整个函数的新树表示》），GCC Developers Summit，2003 年。],
  [C. Lattner 和 V. Adve，“LLVM: A Compilation Framework for Lifelong Program Analysis & Transformation”（《LLVM：贯穿程序全生命周期的分析与变换编译框架》），IEEE International Symposium on Code Generation and Optimization，2004 年。https://dl.acm.org/citation.cfm?id=977673],
)
