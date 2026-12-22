#import "../template.typ": *
#import "../figures.typ": *

#chead(11)[代码生成]

#sec("11.1")[引言]

恭喜你，你已经到达编译器的最后一个阶段！在扫描和解析源代码、构造 AST、执行类型检查并生成中间表示之后，我们现在准备生成代码了。

首先，我们将采用一种朴素的代码生成方法：孤立地考虑程序中的每个元素。每个表达式和语句都将作为一个独立单元生成，不参考相邻元素。这简单直接，但比较保守，会产生大量非最优代码。不过它能工作，并为思考更高级的技术提供了起点。

示例将聚焦于 X86-64 汇编代码，但它们不难按需改编到 ARM 和其他汇编语言。与之前各阶段一样，我们将为程序的每个元素定义一个方法：`decl_codegen` 为声明生成代码，对语句调用 `stmt_codegen`，对表达式调用 `expr_codegen`，等等。这些关系如图 11.1 所示。

一旦学会了这种基本的代码生成方法，你就可以进入下一章，考虑生成更高度优化代码的更复杂方法。
#fig("图 11.1", [代码生成器各函数之间的关系（`decl_codegen`、`stmt_codegen`、`expr_codegen` 及支持函数）。], fig11_1())



#sec("11.2")[支持函数]

在生成一些代码之前，我们需要设置几个支持函数来跟踪一些细节。为了生成表达式，你需要一些暂存寄存器来保存运算符之间的中间值。编写三个具有如下接口的函数：

#raw("int scratch_alloc();\nvoid scratch_free( int r );\nconst char * scratch_name( int r );", block: true)

回顾第 10 章可以看到，我们为每个寄存器指定了用途：一些用于函数参数，一些用于栈帧管理，还有一些可用于暂存值。把这些暂存寄存器放进下面这样的表中：

#align(center)[
  #table(
    columns: (auto, auto, auto, auto, auto, auto, auto, auto),
    inset: (x: 8pt, y: 3pt),
    align: center,
    stroke: (x, y) => if y == 0 { (bottom: 0.6pt + luma(120)) } else { none },
    table.header([*r*], [`%rbx`], [`%r10`], [`%r11`], [`%r12`], [`%r13`], [`%r14`], [`%r15`]),
    [*inuse*], [], [X], [X], [], [], [], [],
  )
]

然后编写 `scratch_alloc`，在表中找到一个未使用的寄存器，把它标记为使用中，并返回寄存器编号 `r`。`scratch_free` 应把指定的寄存器标记为可用。`scratch_name` 应在给定寄存器编号 `r` 时返回寄存器的名字。暂存寄存器有可能用完，但不太可能，我们将在下面看到。现在，如果 `scratch_alloc` 找不到空闲寄存器，就发出错误信息并停止。

接下来，我们需要生成大量唯一的匿名标签，作为跳转和条件分支的目标。编写两个函数来生成和显示标签：

#raw("int label_create();\nconst char * label_name( int label );", block: true)

`label_create` 只是递增一个全局计数器并返回当前值。`label_name` 把该标签以字符串形式返回，因此标签 15 表示为 `".L15"`。

最后，我们需要一种方式把程序中的符号映射到表示这些符号的汇编语言代码。为此，编写一个函数来生成符号的地址：

#raw("const char * symbol_codegen( struct symbol *s );", block: true)

该函数返回一个字符串，它是一段指令片段，表示给定符号所需的地址计算。编写 `symbol_codegen` 时，首先检查符号的作用域。全局变量很容易：汇编语言中的名字与源语言中的相同。如果你有一个表示全局变量 `count:integer` 的符号结构，那么 `symbol_codegen` 应简单地返回 `count`。

表示局部变量和函数参数的符号则应返回一个地址计算，给出该局部变量或参数在栈上的位置。这方面的工作已经在类型检查阶段奠定了基础，在那里你为每个参数和每个局部变量分配了唯一的序号。

例如，假设你有这样的函数定义：

#raw("f: function void ( x: integer, y: integer ) =\n{\n  z: integer = 10;\n  return x + y + z;\n}", block: true)

在这种情况下，`x` 的参数位置是 0，`y` 的位置是 1，`z` 是局部变量 0。现在回顾图 10.5，它展示了 X86-64 处理器上的栈布局：参数位置 0 位于地址 `-8(%rbp)`，参数 1 位于 `-16(%rbp)`，然后局部变量 0 跟在后面，位于 `-24(%rbp)`。

据此，你现在可以扩展 `symbol_codegen`，使其只根据符号在栈帧中的位置，就返回描述局部变量和参数精确栈地址的字符串。

#sec("11.3")[生成表达式]

为表达式生成汇编代码的基本方法是：对 AST 或 DAG 做一次后序遍历，为每个节点生成一条或多条指令。主要思路是跟踪每个中间值存储在哪个寄存器中。为此，给 AST 或 DAG 节点结构添加一个 `reg` 字段，用来保存 `scratch_alloc` 返回的寄存器编号。访问每个节点时，生成一条指令，并把包含该值的寄存器编号放入 `reg` 字段。当节点不再需要时，调用 `scratch_free` 释放它。

假设我们要为下面的 DAG 生成 X86 代码，其中 `a`、`b`、`c` 是全局整数：

#fig("图 11.2", [从 DAG 生成 X86 代码的示例。], {
  grid(columns: (1fr, 1fr), column-gutter: 1.2em, align: (center + horizon, left + horizon),
    diagram(fig11_2dag()),
    raw("1. MOVQ a, R0\n2. MOVQ $3, R1\n3. ADDQ R0, R1\n4. MOVQ b, R0\n5. SUBQ R0, R1\n6. MOVQ R1, c", block: true),
  )
})

后序遍历会按如下顺序访问节点：

#numbers(
  [访问 `a` 节点。调用 `scratch_alloc` 分配一个新寄存器（0），并把它保存在 `node->reg` 中。然后生成指令 `MOVQ a, R0` 把值加载到寄存器零。#footnote[注意，寄存器 R0 的实际名字是 `scratch_name(0)`，即 `%rbx`。为保持示例清晰，我们现在称它们为 R0、R1 等。]],
  [访问 `3` 节点。调用 `scratch_alloc` 分配一个新寄存器（1），并生成指令 `MOVQ $3, R1`。],
  [访问 `IADD` 节点。检查该节点的两个子节点，可以看到它们的值分别存储在寄存器 R0 和 R1 中，因此生成一条把它们相加的指令：`ADDQ R0, R1`。这是一条破坏性的二地址指令，结果留在 R1 中。R0 不再需要，因此调用 `scratch_free(0)`。],
  [访问 `b` 节点。调用 `scratch_alloc` 分配一个新寄存器（0），并生成 `MOVQ b, R0`。],
  [访问 `ISUB` 节点。生成 `SUBQ R0, R1`，结果留在 R1 中，并释放寄存器 R0。],
  [访问 `c` 节点，但不生成任何东西，因为它是赋值的目标。],
  [访问 `ASSIGN` 节点并生成 `MOVQ R1, c`。],
)

下面是使用 `scratch_name` 提供的实际寄存器名写出的同一段代码：

#raw("MOVQ a, %rbx\nMOVQ $3, %r10\nADDQ %r10, %rbx\nMOVQ b, %rbx\nSUBQ %rbx, %r10\nMOVQ %r10, c", block: true)

下面是在代码中实现它的方法。编写一个名为 `expr_codegen` 的函数，先递归调用左右子节点的 `expr_codegen`。这会使每个子节点生成代码，结果留在 `reg` 字段所记的寄存器编号中。然后当前节点使用这些寄存器生成代码，并释放不再需要的寄存器。图 11.3 给出了这种方法的骨架。

#fig("图 11.3", [表达式生成骨架。], {
  raw("void expr_codegen( struct expr *e )\n{\n  if(!e) return;\n  switch(e->kind) {\n  // 叶子节点：分配寄存器并加载值。\n  case EXPR_NAME:\n    e->reg = scratch_alloc();\n    printf(\"MOVQ %s, %s\\n\",\n      symbol_codegen(e->symbol),\n      scratch_name(e->reg));\n    break;\n  // 内部节点：生成子节点，然后相加。\n  case EXPR_ADD:\n    expr_codegen(e->left);\n    expr_codegen(e->right);\n    printf(\"ADDQ %s, %s\\n\",\n      scratch_name(e->left->reg),\n      scratch_name(e->right->reg));\n    e->reg = e->right->reg;\n    scratch_free(e->left->reg);\n    break;\n  case EXPR_ASSIGN:\n    expr_codegen(e->left);\n    printf(\"MOVQ %s, %s\\n\",\n      scratch_name(e->left->reg),\n      symbol_codegen(e->right->symbol));\n    e->reg = e->left->reg;\n    break;\n  . . .\n  }\n}", block: true)
}, width: 100%)

基本过程还需要几点改进。

第一，并非所有符号都是简单的全局变量。当符号构成指令的一部分时，使用 `symbol_codegen` 返回给出该符号具体地址的字符串。例如，如果 `a` 是函数的第一个参数，那么序列中的第一条指令应改为：

#raw("MOVQ -8(%rbp), %rbx", block: true)

第二，DAG 中的某些节点可能需要多条指令，以处理指令集的特殊之处。回想一下，X86 的 `IMUL` 只接受一个参数，因为第一个参数总是 `%rax`，结果也总是放在 `%rax` 中，溢出放在 `%rdx` 中。要执行乘法，必须把一个子寄存器移入 `%rax`，乘以另一个子寄存器，然后把结果从 `%rax` 移到目标暂存寄存器。例如，表达式 `(x*10)` 会翻译成：

#raw("MOV $10, %rbx\nMOV x, %r10\nMOV %rbx, %rax\nIMUL %r10\nMOV %rax, %r11", block: true)

当然，这也意味着在乘法进行期间，`%rax` 和 `%rdx` 不能用于其他目的。由于我们有大量暂存寄存器可用，在基本代码生成器中我们干脆不把 `%rdx` 用于其他任何目的。

第三，如何调用函数？回想一下，函数由单个 `CALL` 节点表示，每个参数都在一棵不平衡的 `ARG` 节点树中。图 11.4 给出了表示表达式 `a=f(10,b+c)` 的 DAG 示例。

#fig("图 11.4", [为函数调用生成代码。], {
  grid(columns: (1fr, 1fr), column-gutter: 1.2em, align: (center + horizon, left + horizon),
    diagram(fig11_4dag()),
    raw("MOVQ $10, %rbx\nMOVQ b, %r10\nMOVQ c, %r11\nADDQ %r10, %r11\nMOVQ %r11, %rsi\nMOVQ %rbx, %rdi\nPUSHQ %r10\nPUSHQ %r11\nCALL f\nPOPQ %r11\nPOPQ %r10\nMOVQ %rax, %rbx\nMOVQ %rbx, a", block: true),
  )
})

代码生成器必须对每个 `ARG` 节点求值，计算其左子节点的值。如果机器采用栈调用约定，那么每个 `ARG` 节点对应一次压栈。如果机器采用寄存器调用约定，则先生成所有参数，等所有参数都生成之后，再把每个参数复制到合适的参数寄存器中。然后，在保存任何调用者保存的寄存器之后，对函数名生成 `CALL`。函数调用返回时，把值从返回寄存器（`%rax`）移到新分配的暂存寄存器中，并恢复调用者保存的寄存器。

最后，要仔细注意表达式的*副作用*。每个表达式都产生一个值，该值被计算出来并留在暂存寄存器中，供父节点使用。有些表达式还有副作用，即除值之外的动作。对于某些运算符，很容易忽略其中之一！

例如，表达式 `(x=10)` 产生值 10，这意味着你可以在任何期望值的地方使用该表达式。这使你能够写 `y=x=10` 或 `f(x=10)`。该表达式还有把值 10 存入变量 `x` 的副作用。在为 `x=10` 赋值生成代码时，务必执行把 10 存入 `x` 的副作用（这很明显），同时还要在表示该表达式值的寄存器中保留值 10。

#sec("11.4")[生成语句]

既然已经把表达式生成封装到单个函数 `expr_codegen` 中，我们就可以开始构建依赖表达式的更大代码结构。`stmt_codegen` 将为所有控制流语句生成代码。先写出如下 `stmt_codegen` 骨架：

#fig("图 11.5", [语句生成器骨架。], {
  raw("void stmt_codegen( struct stmt *s )\n{\n  if(!s) return;\n  switch(s->kind) {\n  case STMT_EXPR:\n    ...\n    break;\n  case STMT_DECL:\n    ...\n    break;\n  ...\n  }\n  stmt_codegen(s->next);\n}", block: true)
}, width: 76%)

现在依次考虑每种语句，从简单的情况开始。如果语句描述的是局部变量的声明 `STMT_DECL`，那么只需调用 `decl_codegen` 来委托处理：

#raw("case STMT_DECL:\n  decl_codegen(s->decl);\n  break;", block: true)

由表达式组成的语句（`STMT_EXPR`）只需对该表达式调用 `expr_codegen`，然后释放包含表达式顶层值的暂存寄存器。（事实上，每次调用 `expr_codegen` 时，都应释放一个暂存寄存器。）

#raw("case STMT_EXPR:\n  expr_codegen(s->expr);\n  scratch_free(s->expr->reg);\n  break;", block: true)

`return` 语句必须对一个表达式求值，把它移入指定的返回值寄存器 `%rax`，然后跳转到函数尾声，由尾声展开栈并返回调用点。（关于前导部分的更多细节见下文。）

#raw("case STMT_RETURN:\n  expr_codegen(s->expr);\n  printf(\"MOV %s, %%rax\\n\",scratch_name(s->expr->reg));\n  printf(\"JMP .%s_epilogue\\n\",function_name);\n  scratch_free(s->expr->reg);\n  break;", block: true)

（细心的读者会注意到，这段代码需要知道包含该语句的函数名。你必须想出一种把该信息向下传递的方法。）

控制流语句更有意思。先考虑我们希望输出的汇编语言是什么样子，再倒推生成它的代码，这会很有帮助。

下面是条件语句的模板：

#raw("if ( expr ) {\n  true-statements\n} else {\n  false-statements\n}", block: true)

要用汇编表达它，我们必须对控制表达式求值，使它的值位于一个已知的寄存器中。然后用 `CMP` 表达式测试该值是否等于零（假）。如果表达式为假，就用 `JE`（相等则跳转）语句跳转到语句的假分支；否则继续执行真分支。在真分支末尾，必须用 `JMP` 跳过 `else` 体，跳到语句末尾。

#raw("expr\nCMP $0, register\nJE  false-label\ntrue-statements\nJMP done-label\nfalse-label:\nfalse-statements\ndone-label:", block: true)

一旦有了所需代码的骨架，编写代码生成器就很容易了：首先生成两个新标签，然后对每个表达式调用 `expr_codegen`、对每条语句调用 `stmt_codegen`，并按需要替换少量附加指令以构成整体结构。

#raw("case STMT_IF:\n  int else_label = label_create();\n  int done_label = label_create();\n  expr_codegen(s->expr);\n  printf(\"CMP $0, %s\\n\",scratch_name(s->expr->reg));\n  scratch_free(s->expr->reg);\n  printf(\"JE  %s\\n\",label_name(else_label));\n  stmt_codegen(s->body);\n  printf(\"JMP %s\\n\",label_name(done_label));\n  printf(\"%s:\\n\",label_name(else_label));\n  stmt_codegen(s->else_body);\n  printf(\"%s:\\n\",label_name(done_label));\n  break;", block: true)

类似的方法可用于生成循环。下面是 for 循环的源代码模板：

#raw("for ( init-expr ; expr ; next-expr ) {\n  body-statements\n}", block: true)

下面是相应的汇编模板。首先对初始化表达式求值。然后，在循环的每次迭代中，对控制表达式求值；若为假，就跳到循环末尾；否则执行循环体，然后对下一个表达式求值。

#raw("init-expr\ntop-label:\nexpr\nCMP $0, register\nJE  done-label\nbody-statements\nnext-expression\nJMP top-label\ndone-label:", block: true)

编写代码生成器留给读者作为练习。只需记住，for 循环中的三个表达式都可以省略：如果省略了 `init-expr` 或 `next-expr`，它们就没有作用；如果省略了 `expr`，则假定它为真。#footnote[是的，for 循环的三个组成部分都是表达式。习惯上第一个具有初始化的副作用（`i=0`），第二个是比较（`i<10`），第三个具有产生下一个值的副作用（`i++`），但它们都只是普通表达式。]

许多语言都有 `continue;` 和 `break;` 这样的循环控制结构。在这些情况下，编译器必须跟踪与当前正在生成的循环相关联的标签，并分别把它们转换为跳到 `top-label` 或 `done-label` 的 `JMP`。

B-Minor 中的 `print` 语句是命令式语句的一个特例，其行为随待打印表达式的类型而变。例如，下面的 print 语句必须为要打印的整数、布尔值和字符串生成稍有区别的代码：

#raw("i: integer = 10;\nb: boolean = true;\ns: string = \"\\n\";\nprint i, b, s;", block: true)

显然，显示一个整数并没有简单的汇编指令与之对应。在这种情况下，常见的做法是把任务归约到我们已经知道的抽象上：打印整数、布尔值、字符串等可以委托给显式执行这些动作的函数调用。`print i, b, s` 生成的代码等价于：

#raw("print_integer(i);\nprint_boolean(b);\nprint_string(s);", block: true)

因此，要生成 print 语句，我们只需为每个待打印的表达式生成代码，用 `expr_typecheck` 确定表达式的类型，然后生成相应的函数调用。

当然，这些函数都必须编写出来，然后链接进每个 B-Minor 程序实例，以便在需要时可用。这些函数以及任何其他必要的函数，统称为 B-Minor 程序的*运行时库*（runtime library）。一般规律是：编程语言越高层，需要的运行时支持就越多。

#sec("11.5")[条件表达式]

既然知道了如何生成控制流语句，我们必须回到表达式生成的一个方面。条件表达式（小于、大于、等于等）比较两个值并返回布尔值。它们最常出现在控制流表达式中，但也可以像下面这样用作普通值：

#raw("b: boolean = x < y;", block: true)

问题在于，没有一条指令能简单地执行比较并把布尔结果放入寄存器。相反，你必须绕远路，构造一个控制流结构来比较两个表达式，然后构造出所需结果。

例如，对于像下面这样的条件表达式：

#raw("left-expr < right-expr", block: true)

可以按如下模板生成代码：

#raw("left-expr\nright-expr\nCMP left-register, right-register\nJLT true-label\nMOV false, result-register\nJMP done-label\ntrue-label:\nMOV true, result-register\ndone-label:", block: true)

当然，对不同的条件运算符，要在合适的位置使用不同的跳转指令。稍作变通，同样的方法还可以实现许多语言中的三目条件运算符（`x?a:b`）。

这种方法的一个有趣结果是：如果你以显而易见的方式为 `if(x>y){...}` 这样的 if 语句生成代码，最终会在汇编代码中得到两个条件结构。第一个条件计算 `x>y` 的结果并放入寄存器；第二个条件把该结果与零比较，然后跳转到语句的真分支或假分支。只要稍加留心，就可以检查这种常见情况，生成单个条件语句，对表达式求值并用一次条件跳转实现该语句。

#sec("11.6")[生成声明]

最后，输出整个程序就是遍历每条代码或数据声明并输出其基本结构。声明可以分为三种情况：全局变量声明、局部变量声明和全局函数声明。（B-Minor 不允许局部函数声明。）

全局数据声明只是输出一个标签以及适当的指示符，以保留所需空间，并在需要时给出初始化值。例如，下面这些处于全局作用域的 B-Minor 声明：

#raw("i: integer = 10;\ns: string = \"hello\";\nb: array [4] boolean = {true, false, true, false};", block: true)

应产生如下输出指示符：

#raw("        .data\ni:      .quad 10\ns:      .string \"hello\"\nb:      .quad 1, 0, 1, 0", block: true)

注意，全局变量声明只能用常量值（而不是一般表达式）初始化，恰恰因为程序的数据段只能包含常量（而不是代码）。如果程序员不小心在初始化式中放了代码，类型检查器应当在代码生成开始之前就发现并报错。

输出局部变量声明要容易得多。（这只会在函数声明内部由 `stmt_codegen` 调用 `decl_codegen` 时发生。）这里可以假定函数前导部分已经为局部变量分配了空间，因此不需要操作栈。不过，如果变量声明带有初始化表达式（`x:integer=y*10;`），就必须为表达式生成代码、把它存入局部变量并释放寄存器。

函数声明是最后一部分。要生成函数，必须输出一个以函数名命名的标签，后面跟着函数前导部分。前导部分必须考虑参数和局部变量的数量，在栈上分配适当大小的空间。接下来是函数体，然后是函数尾声。尾声应有一个唯一的标签，以便 `return` 语句可以轻松跳转到那里。

#sec("11.7")[习题]

#numbers(
  [如果使用本章描述的技术，编写一个会耗尽六个可用暂存寄存器的合法表达式。一般来说，为一个任意表达式树生成代码需要多少个寄存器？],
  [使用寄存器调用约定时，为什么必须先生成所有函数参数的值，再把值移入参数寄存器？],
  [全局变量声明的初始化表达式可以不是常量吗？解释原因。],
  [假设 B-Minor 包含 switch 语句。为它实现找出两种不同的汇编语言模板。],
  [按本章所述，为 X86-64 体系结构编写完整的代码生成器。],
  [编写若干测试程序，测试 B-Minor 的所有方面，然后用你的编译器构建、测试并运行它们。],
  [把你编译器在测试程序上的汇编输出，与像 `gcc` 这样的生产级编译器对等价 C 程序的输出进行比较。你看到了哪些差异？],
  [为编译器添加一个额外的代码生成器，输出另一种汇编语言（如 ARM）或另一种中间表示（如 LLVM）。描述所需的方法上的任何改变。],
)
