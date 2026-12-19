#import "template.typ": *
#import "@preview/cetz:0.3.4": canvas

#counter(heading).update((1,))
#heading(level: 1, outlined: true)[一种微型命令式编程语言]

在后续各章中，我们使用一种称为 TIP 的微型命令式编程语言。它被设计为具有极简语法，同时包含所有使静态分析有趣且富有挑战性的构造。不同语言特性与不同静态分析概念相关，因此在每一章中我们关注该语言的一个合适片段。

#heading(level: 2)[TIP 的语法]

本节给出 TIP 语言的形式语法，用上下文无关文法表达。TIP 程序通过从整数流（例如来自用户键盘）读取输入，并把输出作为另一个整数流（到用户屏幕）写入，来与世界交互。该语言缺少常用编程语言中的许多特性，例如全局变量、嵌套函数、对象和类型标注。我们将在后续章节的练习中考虑其中一些特性。

*基本表达式。* 基本表达式都表示整数值：

```text
Int → 0 | 1 | -1 | 2 | -2 | ...
Id  → x | y | z | ...
Exp → Int
    | Id
    | Exp + Exp | Exp - Exp | Exp * Exp | Exp / Exp | Exp > Exp | Exp == Exp
    | ( Exp )
    | input
```

表达式 `Exp` 包括整数字面量 `Int` 和变量（标识符）`Id`。`input` 表达式从输入流读取一个整数。比较运算符为假产生 0、为真产生 1。函数调用、指针操作和记录操作将在后面加入。整个 TIP 中，子表达式从左到右求值。

*语句。* 简单语句 `Stm` 是熟悉的：

```text
Stm → Id = Exp ;
    | output Exp ;
    | Stm Stm
    | if ( Exp ) { Stm } else { Stm }?
    | while ( Exp ) { Stm }
```

我们用记号 `...?` 表示可选部分。在条件中，我们把 0 解释为假，所有其他值解释为真。`output` 语句把一个整数值写到输出流。

*函数。* 函数声明 `F` 包含函数名、参数列表、局部变量声明、函数体语句和返回表达式：

```text
Fun → Id ( Id , ..., Id ) {
          var Id , ..., Id ;?
          Stm return Exp; }
```

函数名和参数是标识符，就像变量一样。`var` 块声明一组未初始化的局部变量。函数调用是一种额外表达式：

```text
Exp → ... | Id ( Exp,...,Exp )
```

我们有时把 `var` 块和 `return` 指令当作语句。

*函数作为值。* 我们也允许函数作为一等值。函数名可以用作一种指向该函数的变量，这样的函数值可以赋给普通变量、作为参数传给函数以及从函数返回。

我们加入一种广义的函数调用形式（有时称为计算调用或间接调用，以区别于前面描述的简单直接调用）：

```text
Exp → ... | Exp ( Exp , ..., Exp )
```

与简单函数调用不同，现在被调用的函数是一个求值为函数值的表达式。函数值使我们能说明面向对象语言中方法以及函数式语言中高阶函数出现的主要挑战。

下面的示例程序包含三个函数：

```text
twice(f, x) {
    return f(f(x));
}
inc(y) {
    return y+1;
}
main(z) {
    return twice(inc, z);
}
```

在 `main` 函数中，`inc` 函数作为参数传给 `twice` 函数，后者把给定函数调用两次。

*指针。* 为了能构建数据结构并动态分配内存，我们引入指针：

```text
Exp → ...
    | alloc Exp
    | & Id
    | * Exp
    | null
```

第一个表达式在堆中分配一个新单元，初始化为给定表达式的值，并产生指向该单元的指针。第二个表达式创建指向程序变量的指针，第三个表达式解引用指针值（也称为加载操作）。为了通过指针赋值，我们允许另一种赋值形式（称为存储操作）：

```text
Stm → ... | * Exp = Exp;
```

在这类赋值中，如果左端表达式求值为指向某个单元的指针，那么右端表达式的值被存储到该单元。指针和整数是不同的值，且指针运算不可能。

下面的例子说明各种指针操作：

```text
x = alloc null;
y = &x;
*x = 42;
z = **y;
```

第一行分配一个初始持有 `null` 的单元；第二行之后 `y` 指向变量 `x`；第三行把值 42 赋给第一行分配的单元（从而覆盖 `null` 值）；第四行通过两次指针解引用读取该单元的新值。

*记录。* 记录是字段的集合，每个字段有名字和值。创建记录和读取字段值的语法如下：

```text
Exp → ...
    | { Id : Exp , ..., Id : Exp }
    | Exp . Id
```

这里是一个例子：

```text
x = {f: 1, g: 2};
y = x.f;
```

第一行创建一个有两个字段的记录：一个名为 `f`、值为 1，一个名为 `g`、值为 2。第二行读取 `f` 字段的值。

为更新记录字段的值，我们允许另外两种赋值形式，分别用于直接写入变量持有的记录或通过指针间接写入：

```text
Stm → ...
    | Id . Id = Exp ;
    | ( * Exp ) . Id = Exp;
```

考虑这个例子：

```text
x = {f: 1, g: 2};
y = &x;
x.f = 3;
(*y).g = 4;
```

这里，`x` 持有一个记录，`y` 持有指向同一记录的指针，最后两条赋值更新记录字段 `f` 和 `g` 的值。

记录按值传递，因此例如若 `x` 持有记录，简单赋值 `z = x;` 会把记录复制给 `z`。为简单起见，记录字段的值本身不能是记录（但可以是例如指向记录的指针）。

*程序。* 完整程序只是函数的集合：

```text
Prog → Fun ... Fun
```

（我们有时也把单个函数或语句称为程序。）对于完整程序，名为 `main` 的函数是启动执行的函数。它的参数从输入流开头依次提供，其返回值追加到输出流。

我们常使用元变量 $I in "Int"$、$X in "Id"$、$E in "Exp"$、$S in "Stm"$、$F in "Fun"$、$P in "Prog"$（有时带下标）遍历不同语法范畴。为保持表述简短，我们有意没有规定 TIP 语言的语法或语义的所有细节。

#ex(2.1)[找出 TIP 语言中一些未完全规定的部分，并提出有意义的选择使其更良定义。]

在第 12 章中，我们为 TIP 的一部分形式地定义语义。

#heading(level: 2)[示例程序]

下面的 TIP 程序都计算给定整数的阶乘。第一个是迭代版本：

```text
ite(n) {
    var f;
    f = 1;
    while (n>0) {
        f = f*n;
        n = n-1;
    }
    return f;
}
```

第二个程序是递归版本：

```text
rec(n) {
    var f;
    if (n==0) { f=1; }
    else { f=n*rec(n-1); }
    return f;
}
```

第三个程序不必要地复杂：

```text
foo(p,x) {
    var f,q;
    if (*p==0) { f=1; }
    else {
        q = alloc 0;
        *q = (*p)-1;
        f=(*p)*(x(q,x));
    }
    return f;
}
main() {
    var n;
    n = input;
    return foo(&n,foo);
}
```

更多示例程序可以在 TIP 的 Scala 实现中找到。

#heading(level: 2)[归一化]

丰富而灵活的语法在编写程序时很有用，但在描述和实现静态分析时，使用语法上更简单的语言常常很方便。为此，我们有时通过把程序变换为等价但语法更简单的程序来*归一化*程序。一种特别有用的归一化是展平嵌套指针表达式，使指针解引用总是形如 `*Id` 而不是更一般的 `*Exp`；类似地，函数调用总是形如 `Id(Id,...,Id)` 而不是 `Exp(Exp,...,Exp)`。展平算术表达式、直接调用的参数、分支条件和返回表达式也可能有用。

例如，

```text
x = f(y+3)*5;
```

可以归一化为

```text
t1 = y+3;
t2 = f(t1);
x = t2*5;
```

其中 `t1` 和 `t2` 是新变量，使得每条语句只执行一个操作。

#ex(2.2)[论证任何 TIP 程序都可以归一化，使得除赋值右端表达式外，所有表达式都是变量。（这有时称为 A-范式 [19]。）]

#ex(2.3)[说明下面的语句如何归一化：

```text
x = (**f)(g()+h());
```]

#ex(2.4)[假定我们想归一化指针操作，使加载操作限制为形如 `Id = * Id ;` 的语句，存储操作限制为形如 `*Id = Id ;` 的语句。解释语句 `**x=**y;` 如何归一化为这种受限语法。]

TIP 使用词法作用域；不过，为简化记号我们假定程序中所有声明的变量名和函数名都唯一，即没有标识符被声明多次。

#ex(2.5)[论证任何 TIP 程序都可以归一化，使所有声明的标识符都唯一。]

对于真实编程语言，我们常使用编译器或虚拟机的中间表示变体作为实现分析器的基础，而不是使用高层源代码。

#heading(level: 2)[抽象语法树]

从编译原理中熟知的抽象语法树（AST）提供了一种适合流不敏感分析的程序表示，例如类型分析（第 3 章）、控制流分析（第 10 章）和指针分析（第 11 章）。此类分析忽略函数或块中语句的执行顺序，这使 AST 成为方便的表示。

作为例子，`ite` 程序的 AST 可以如下图示。

#fig(canvas({
  import "@preview/cetz:0.3.4": draw
  draw.set-style(mark: (fill: black))
  // `ite` 程序的 AST：圆角方框表示语法树节点，直线连接父节点与子节点
  let N = (
    ite: (0, 5.2, 0.9, [`ite`]),
    n0: (-6.2, 4.3, 0.5, [`n`]),
    _var: (-4.5, 4.3, 0.95, [`var`]),
    f0: (-4.5, 3.4, 0.5, [`f`]),
    f1: (-2.3, 4.3, 1.2, [`f = ⋯`]),
    one: (-2.3, 3.4, 0.55, [`1`]),
    wh: (0.8, 4.3, 1.25, [`while`]),
    gt: (-1.5, 3.4, 0.65, [`>`]),
    fn: (-2.2, 2.5, 0.5, [`n`]),
    zero: (-0.85, 2.5, 0.55, [`0`]),
    f2: (0.8, 3.4, 1.2, [`f = ⋯`]),
    star: (0.8, 2.5, 0.65, [`*`]),
    ff: (0.25, 1.6, 0.5, [`f`]),
    fn2: (1.35, 1.6, 0.5, [`n`]),
    n2: (3.5, 3.4, 1.2, [`n = ⋯`]),
    minus: (3.5, 2.5, 0.65, [`-`]),
    mn: (3.05, 1.6, 0.5, [`n`]),
    m1: (3.95, 1.6, 0.55, [`1`]),
    ret: (4.8, 4.3, 1.55, [`return`]),
    rf: (4.8, 3.4, 0.5, [`f`]),
  )
  for (a, b) in (
    ("ite", "n0"), ("ite", "_var"), ("ite", "f1"), ("ite", "wh"), ("ite", "ret"),
    ("_var", "f0"), ("f1", "one"), ("ret", "rf"),
    ("wh", "gt"), ("wh", "f2"), ("wh", "n2"),
    ("gt", "fn"), ("gt", "zero"), ("f2", "star"), ("n2", "minus"),
    ("star", "ff"), ("star", "fn2"), ("minus", "mn"), ("minus", "m1"),
  ) {
    let p = N.at(a); let q = N.at(b)
    draw.line((p.at(0), p.at(1) - 0.22), (q.at(0), q.at(1) + 0.22), stroke: 0.4pt)
  }
  for (_, v) in N {
    draw.rect((v.at(0) - v.at(2) / 2, v.at(1) - 0.22), (v.at(0) + v.at(2) / 2, v.at(1) + 0.22), radius: 2pt, stroke: 0.5pt)
    draw.content((v.at(0), v.at(1)), v.at(3), anchor: "center")
  }
}), caption: [`ite` 程序的抽象语法树（AST）。])

有了这种表示，很容易为程序中每个函数提取语句集合及其结构。

#heading(level: 2)[控制流图]

对于流敏感分析，特别是数据流分析（第 5 章）——其中语句顺序很重要——把程序视为*控制流图*更方便，它是程序代码的另一种表示。这一思想可追溯到优化编译器中的最早程序分析器 [1]。

我们首先考虑由单个函数体组成、不含指针的 TIP 语言子集。包含多个函数的程序的控制流图在第 8 和 10 章处理。

*控制流图*（CFG）是一个有向图，其中节点对应于语句，边表示可能的控制流。为方便起见且不失一般性，可以假定 CFG 总是有唯一的入口点（记作 `entry`）和唯一的出口点（记作 `exit`）。可以把它们看作空操作语句。

如果 $v$ 是 CFG 中的节点，那么 $"pred"(v)$ 表示前驱节点集合，$"succ"(v)$ 表示后继节点集合。

对于完全归一化的程序（参见第 2.3 节），每个节点只对应一个操作。

目前我们只考虑简单语句，其 CFG 可以用归纳方式构造。赋值、输出、返回语句和声明的 CFG 如下：

#fig(canvas({
  import "@preview/cetz:0.3.4": draw
  draw.set-style(mark: (fill: black))
  // 四种简单语句的 CFG：入口小圆 → 语句框 → 出口小圆
  let stmt(x, lab, w) = {
    draw.circle((x, 1.9), radius: 0.11, stroke: 0.5pt)
    draw.line((x, 1.79), (x, 1.47), stroke: 0.5pt, mark: (end: ">"))
    draw.rect((x - w / 2, 0.98), (x + w / 2, 1.46), radius: 2pt, stroke: 0.5pt)
    draw.content((x, 1.22), lab, anchor: "center")
    draw.line((x, 0.98), (x, 0.68), stroke: 0.5pt, mark: (end: ">"))
    draw.circle((x, 0.56), radius: 0.11, stroke: 0.5pt)
  }
  stmt(-4.7, [`var X`], 1.5)
  stmt(-1.65, [`X = E`], 1.5)
  stmt(1.55, [`output E`], 1.85)
  stmt(4.85, [`return E`], 1.85)
}), caption: [赋值、输出、返回与声明语句的控制流图。])

对于序列 $S_1 S_2$，我们消除 $S_1$ 的出口节点和 $S_2$ 的入口节点，把语句粘在一起：

#fig(canvas({
  import "@preview/cetz:0.3.4": draw
  draw.set-style(mark: (fill: black))
  // 序列 $S_1 S_2$：消去 $S_1$ 的出口与 $S_2$ 的入口后垂直相连
  draw.circle((0, 2.15), radius: 0.11, stroke: 0.5pt)
  for (y, lab) in ((1.55, [$S_1$]), (0.65, [$S_2$])) {
    draw.rect((-0.625, y - 0.24), (0.625, y + 0.24), radius: 2pt, stroke: 0.5pt)
    draw.content((0, y), lab, anchor: "center")
  }
  draw.circle((0, 0.05), radius: 0.11, stroke: 0.5pt)
  draw.line((0, 2.04), (0, 1.80), stroke: 0.5pt, mark: (end: ">"))
  draw.line((0, 1.31), (0, 0.90), stroke: 0.5pt, mark: (end: ">"))
  draw.line((0, 0.41), (0, 0.18), stroke: 0.5pt, mark: (end: ">"))
}), caption: [序列语句 S₁S₂ 的 CFG 拼接。])

类似地，其他控制结构用归纳图构造建模（有时带有标记为 `true` 和 `false` 的分支边）：

#fig(canvas({
  import "@preview/cetz:0.3.4": draw
  draw.set-style(mark: (fill: black))
  // 控制结构的 CFG：入口/出口为小圆，条件 $E$ 与语句 $S_i$ 为方框
  let entry(x, y) = draw.circle((x, y), radius: 0.1, stroke: 0.5pt)
  let node(x, y, lab, w: 1.2, h: 0.48) = {
    draw.rect((x - w / 2, y - h / 2), (x + w / 2, y + h / 2), radius: 2pt, stroke: 0.5pt)
    draw.content((x, y), lab, anchor: "center")
  }
  let arrow(a, b) = draw.line(a, b, stroke: 0.5pt, mark: (end: ">"))

  // (a) if without else：false 分支从左侧绕过 $S_1$ 到达出口
  let cx = -4.6
  entry(cx, 2.32)
  arrow((cx, 2.22), (cx, 1.91))
  node(cx, 1.65, [$E$], w: 1.2)
  arrow((cx, 1.41), (cx, 0.87))
  draw.content((cx + 0.16, 1.12), [`true`], anchor: "west")
  node(cx, 0.62, [$S_1$], w: 1.15)
  arrow((cx, 0.38), (cx, -0.04))
  entry(cx, -0.15)
  draw.bezier((cx - 0.4, 1.42), (cx - 0.11, -0.15), (cx - 1.35, 1.15), (cx - 1.35, -0.15), stroke: 0.5pt, mark: (end: ">"))
  draw.content((cx - 1.05, 1.06), [`false`], anchor: "east")

  // (b) if-else：true 到 $S_1$、false 到 $S_2$，再汇入出口
  let cx2 = 0.0
  entry(cx2, 2.32)
  arrow((cx2, 2.22), (cx2, 1.91))
  node(cx2, 1.65, [$E$], w: 1.2)
  node(cx2 - 1.2, 0.55, [$S_1$], w: 1.15)
  node(cx2 + 1.2, 0.55, [$S_2$], w: 1.15)
  arrow((cx2 - 0.35, 1.42), (cx2 - 1.08, 0.81))
  draw.content((cx2 - 0.95, 1.27), [`true`], anchor: "east")
  arrow((cx2 + 0.35, 1.42), (cx2 + 1.08, 0.81))
  draw.content((cx2 + 0.95, 1.27), [`false`], anchor: "west")
  entry(cx2, -0.25)
  arrow((cx2 - 1.2, 0.31), (cx2 - 0.07, -0.18))
  arrow((cx2 + 1.2, 0.31), (cx2 + 0.07, -0.18))

  // (c) while：true 分支经右侧弧线回到 $E$，false 分支经左侧到出口
  let cx3 = 4.6
  entry(cx3, 2.32)
  arrow((cx3, 2.22), (cx3, 1.91))
  node(cx3, 1.65, [$E$], w: 1.2)
  arrow((cx3, 1.41), (cx3, 0.87))
  draw.content((cx3 + 0.16, 1.12), [`true`], anchor: "west")
  node(cx3, 0.62, [$S_1$], w: 1.25)
  arrow((cx3, 0.38), (cx3, -0.04))
  entry(cx3, -0.15)
  draw.bezier((cx3 + 0.63, 0.62), (cx3 + 0.62, 1.72), (cx3 + 1.35, 0.55), (cx3 + 1.35, 1.78), stroke: 0.5pt, mark: (end: ">"))
  draw.bezier((cx3 - 0.4, 1.42), (cx3 - 0.11, -0.15), (cx3 - 1.35, 1.15), (cx3 - 1.35, -0.15), stroke: 0.5pt, mark: (end: ">"))
  draw.content((cx3 - 1.05, 1.06), [`false`], anchor: "east")
}), caption: [条件与循环等控制结构的 CFG 构造。])

使用这种系统化方法，迭代阶乘函数得到如下 CFG：

#fig(canvas({
  import "@preview/cetz:0.3.4": draw
  draw.set-style(mark: (fill: black))
  // 阶乘函数的 CFG：主体垂直排列，循环从右侧返回，false 分支从左侧绕行
  let node(y, lab, w) = {
    draw.rect((-w / 2, y - 0.24), (w / 2, y + 0.24), radius: 2pt, stroke: 0.5pt)
    draw.content((0, y), lab, anchor: "center")
  }
  let arrow(a, b) = draw.line(a, b, stroke: 0.5pt, mark: (end: ">"))
  draw.circle((0, 6.0), radius: 0.1, stroke: 0.5pt)
  arrow((0, 5.90), (0, 5.57)); node(5.32, [`var f`], 1.4)
  arrow((0, 5.08), (0, 4.73)); node(4.48, [`f = 1`], 1.4)
  arrow((0, 4.24), (0, 3.89)); node(3.64, [`n > 0`], 1.4)
  arrow((0, 3.40), (0, 2.85)); draw.content((0.12, 3.12), [`true`], anchor: "west")
  node(2.60, [`f = f*n`], 1.85)
  arrow((0, 2.36), (0, 1.81)); node(1.56, [`n = n-1`], 1.85)
  node(0.28, [`return f`], 1.85)
  arrow((0, 0.04), (0, -0.54)); draw.circle((0, -0.63), radius: 0.1, stroke: 0.5pt)
  // 循环边：从 n = n-1 右侧绕回 n > 0
  draw.bezier((0.3, 1.32), (0.38, 3.88), (1.55, 0.45), (1.7, 4.25), stroke: 0.5pt, mark: (end: ">"))
  // false 分支：从 n > 0 左侧绕过循环体到达 return f
  draw.bezier((-0.7, 3.64), (-0.94, 0.4), (-1.75, 2.9), (-1.75, 0.5), stroke: 0.5pt, mark: (end: ">"))
  draw.content((-1.27, 3.0), [`false`], anchor: "east")
}), caption: [迭代阶乘函数的控制流图。])

#ex(2.6)[为第 2.2 节的 `rec` 程序画出 AST 和 CFG。]

#ex(2.7)[如果 TIP 用 `do-while` 构造扩展（如 `do { x=x-1; } while(x>0)`），相应的控制流图会是什么样？]
