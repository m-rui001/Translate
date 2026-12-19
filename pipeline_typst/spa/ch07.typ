#import "template.typ": *

#counter(heading).update((6,))
#heading(level: 1, outlined: true)[路径敏感性与关系分析]

到目前为止，我们忽略了分支和循环条件的值，只是把 `if` 和 `while` 语句当作两个分支之间的非确定性选择，这称为*控制不敏感分析*。这样的分析也是*路径不敏感*的，因为它们不区分到达给定程序点的不同路径。关于分支和路径的信息对精度可能很重要。例如，考虑下面的程序：

```text
x = input;
y = 0;
z = 0;
while (x > 0) {
    z = z+x;
    if (17 > y) { y = y+1; }
    x = x-1;
}
```

前面的区间分析（带拓宽）会断定在 while 循环之后，变量 `x` 在区间 $[-infinity, infinity]$ 中，`y` 在区间 $[0, infinity]$ 中，而 `z` 在区间 $[-infinity, infinity]$ 中。然而，鉴于所用的条件，这个结果过于悲观。

#ex(7.1)[在上面例子中，当使用 $"Interval"$ 格描述抽象值时，出口程序点处 $x$、$y$ 和 $z$ 的理想（即最精确但仍可靠的）分析结果会是什么？（本章稍后我们将看到一种能得到该结果的改进区间分析。）]

路径敏感性与关系分析是两个不同的概念，但二者都关注保留否则会在并运算中丢失的相关性。本章研究一种一般的划分技术，它说明了两者之间的联系。

#heading(level: 2)[使用断言的控制敏感性]

为了利用条件中可用的信息，我们用一个人工语句 `assert(E)` 扩展语言，其中 `E` 是布尔表达式。该语句在运行时如果 `E` 为假就中止执行，否则没有效果；不过，我们只会在 `E` 保证为真的地方插入它。在区间分析中，这些新语句的约束将通过利用条件中的信息来缩小各变量的区间。

对于示例程序，条件的含义可以通过以下程序变换来编码：

```text
x = input;
y = 0;
z = 0;
while (x > 0) {
    assert(x > 0);
    z = z+x;
    if (17 > y) { assert(17 > y); y = y+1; }
    x = x-1;
}
assert(!(x > 0));
```

（这里我们也用一元取反运算符 `!` 扩展 TIP。）忽略 `assert` 语句总是安全的，这相当于下面的平凡约束规则：

$ ⟦"assert"(E)⟧ = "JOIN"(v) $

有了这条约束规则，不会获得额外精度。要定义非平凡且可靠的断言约束，需要洞察特定的静态分析。对于区间分析，提取一般条件或谓词（例如 $E_1 > E_2$ 或 $E_1 == E_2$）相对于格元素所携带的信息是复杂的，本身就是一个值得大量研究的领域。为简单起见，我们只考虑 $X > E$ 和 $E > X$ 两类条件。前一类断言可以用以下约束规则处理：

$ "assert"(X > E): quad ⟦v⟧ = "JOIN"(v)[X mapsto "gt"("JOIN"(v)(X), "eval"("JOIN"(v), E))] $

其中 $"gt"$ 对大于运算符建模：

$ "gt"([l_1, h_1], [l_2, h_2]) = cases(
  [l_1, h_1] & "若" l_2 < l_1,
  [l_2 + 1, h_1] & "若" l_1 <= l_2 < h_1,
  ⊥ & "否则"
) $

#ex(7.2)[论证 `assert(X > E)` 的这条约束规则是可靠且单调的。]

#ex(7.3)[为 `assert(E > X)` 指定约束规则。]

取反条件用类似方式处理，所有其他条件默认赋予平凡约束。

经过这一改进，上述示例的区间分析将断定在 while 循环之后，变量 `x` 在区间 $[-infinity, 0]$ 中，`y` 在区间 $[0, 17]$ 中，而 `z` 在区间 $[0, infinity]$ 中。

#ex(7.4)[讨论如何为更多条件给出非平凡的 `assert` 约束，以进一步提高分析精度。]

由于分析现在考虑了分支条件中的信息，这类分析称为*控制敏感*（或*分支敏感*）分析。控制敏感性的一种不需要断言语句的替代方法是：用两个而不是一个约束变量对 CFG 中的每个分支节点建模，分别对应于分支条件求值的两种不同结果。另一种方法是把数据流约束关联到 CFG 的边而不是节点。这些方法的技术细节会与这里采用的方法不同，但总体思想相同。

#heading(level: 2)[路径与关系]

对于推理由于程序中的分支而产生的关系性质，控制敏感性是不够的。下面是一个典型例子：

```text
if (condition) {
    open();
    flag = 1;
} else {
    flag = 0;
}
...
if (flag) {
    close();
}
```

这里假定 `open` 和 `close` 是用于打开和关闭某个特定文件的内置函数。（涉及多个文件的更现实情形可以用第 11 章介绍的技术处理。）文件初始为关闭状态，`condition` 是某个复杂表达式，而 `...` 由不调用 `open` 或 `close`、也不修改 `flag` 的语句组成。我们希望设计一个分析，能够检查：只有当文件当前打开时才调用 `close`；只有当文件当前关闭时才调用 `open`；并且在程序出口文件确定是关闭的。在这个示例程序中，关键性质是：包含 `close` 调用的分支被执行，仅当包含 `open` 调用的分支在执行的较早时候被执行过。

作为出发点，我们使用下面的幂集格对文件的打开/关闭状态建模：

$ L = cal(P)({"open"}, {"closed"}) $

（对于幂集格，格序隐含为 $subset.eq$。）例如，格元素 ${"open"}$ 表示文件确定未关闭，而 ${"open"}, {"closed"}$ 表示文件状态未知。对每个 CFG 节点 $v$，变量 $⟦v⟧$ 表示该节点之后程序点处文件的可能状态。对于 `open` 和 `close` 语句，约束为：

$ ⟦"open"()⟧ = {"open"} $
$ ⟦"close"()⟧ = {"closed"} $

对于入口节点，我们定义：

$ ⟦"entry"⟧ = {"closed"} $

对于每个其他不修改文件状态的节点，约束简单地是

$ ⟦v⟧ = "JOIN"(v) $

其中 $"JOIN"$ 像通常的前向 may 分析那样定义：

$ "JOIN"(v) = union.big_(w in "pred"(v)) ⟦w⟧ $

在示例程序中，`close` 函数显然当且仅当 `open` 被调用时才被调用，但当前分析未能发现这一点。

#ex(7.5)[写出示例程序产生的约束，并证明 $⟦"flag"⟧$（最后一个 `if` 条件对应的节点）的解是 ${"open"}, {"closed"}$。]

论证程序具有所需性质显然涉及 `flag` 变量，而上面的格忽略了它。因此，我们可以尝试一个稍微精细一些的格——两个幂集格的乘积格，同时跟踪文件状态和 `flag` 的值：

$ L' = cal(P)({"open"}, {"closed"}) times cal(P)({"flag" = 0}, {"flag" != 0}) $

（格序隐含定义为两个幂集的分量式子集序。）例如，最右侧子格中的格元素 ${"flag" != 0}$ 表示 `flag` 确定不为 0，而 ${"flag" = 0, "flag" != 0}$ 表示 `flag` 的值未知。另外，我们插入断言语句来对条件建模：

```text
if (condition) {
    assert(condition);
    open();
    flag = 1;
} else {
    assert(!condition);
    flag = 0;
}
...
if (flag) {
    assert(flag);
    close();
} else {
    assert(!flag);
}
```

不过，这仍然不够。在第一个 if-else 语句之后的程序点，分析只知道 `open` 可能被调用过，而 `flag` 可能为 0。

#ex(7.6)[指定适合 $L'$ 格的约束。然后证明该分析在第一个 if-else 语句之后的程序点产生格元素 $({"open"}, {"closed"}), {"flag" = 0, "flag" != 0})$。]

目前的分析也称为*独立属性分析*，因为文件的抽象值与布尔变量 `flag` 的抽象值独立。我们需要的是能跟踪程序状态不同属性之间关系的*关系分析*。实现这一点的一种方法是将分析推广为每个程序点维护多个抽象状态。如果 $L$ 是上面定义的原始格，我们把它替换为映射格

$ L'' = "Partition" -> L $

其中 $"Partition"$ 是有限个划分组成的集合。一个划分通常是程序状态上的谓词 #footnote[选择 $"Partition"$ 的另一种方法是使用关于在 CFG 节点处走哪个分支的信息。]。一般地，每条语句随后在 $|"Partition"|$ 个不同划分中分析，每个划分描述通向该语句的一组执行路径。这给出一种路径敏感分析。对于上面的例子，我们可以使用 $"Partition" = {"flag" = 0, "flag" != 0}$。

现在 `open`、`close` 和 `entry` 的约束可以如下定义 #footnote[这里我们使用 lambda 抽象记号表示函数：如果 $f = lambda x . e$，则 $f(x) = e$。因此，$lambda p . {"open"}$ 是对任意输入 $p$ 都返回 ${"open"}$ 的函数。]：

$ ⟦"open"()⟧ = lambda p . {"open"} $
$ ⟦"close"()⟧ = lambda p . {"closed"} $
$ ⟦"entry"⟧ = lambda p . {"closed"} $

赋值的约束确保 `flag` 得到特殊处理：

$ "flag" = 0: quad ⟦v⟧ = ["flag" = 0 mapsto union.big_(p in "Partition") "JOIN"(v)(p), "flag" != 0 mapsto emptyset] $
$ "flag" = I: quad ⟦v⟧ = ["flag" != 0 mapsto union.big_(p in "Partition") "JOIN"(v)(p), "flag" = 0 mapsto emptyset] $
$ "flag" = E: quad ⟦v⟧ = lambda q . union.big_(p in "Partition") "JOIN"(v)(p) $

这里 $I$ 是除 0 以外的整数常量，$E$ 是非整数常量表达式。$"JOIN"$ 的定义来自格结构以及分析是前向的这一事实：

$ "JOIN"(v)(p) = union.big_(w in "pred"(v)) ⟦w⟧(p) $

`flag = 0` 情形的约束对如下事实建模：语句之后 `flag` 确定是 0，因此打开/关闭信息从前驱获得，与语句之前 `flag` 是否为 0 无关。另外，对于 `flag != 0`，打开/关闭信息被设为底元素 $emptyset$，因为该划分在 `flag = 0` 之后的程序点不可行。`flag = I` 的约束是对偶的，最后一条约束覆盖 `flag` 被赋予未知值的情况。

对于断言语句，我们也对 `flag` 特殊处理：

$ "assert"("flag"): quad ⟦v⟧ = ["flag" != 0 mapsto "JOIN"(v)("flag" != 0), "flag" = 0 mapsto emptyset] $

注意与 `flag = 1` 语句约束相比细微但重要的差别。与之前一样，取反表达式的情形类似。

#ex(7.7)[为 `assert(!flag)` 给出合适的约束。]

最后，对于任何其他节点 $v$（包括其他断言语句），约束把不同划分的数据流信息分开，但除此之外只是传播 CFG 中来自前驱的信息：

$ ⟦v⟧ = lambda p . "JOIN"(v)(p) $

虽然这是可靠的，但我们可以通过识别其他符合格所给抽象的模式，为断言节点构造更精确的约束。

对于示例程序，生成以下约束：

```text
⟦entry⟧ = λp.{closed}
⟦condition⟧ = ⟦entry⟧
⟦assert(condition)⟧ = ⟦condition⟧
⟦open()⟧ = λp.{open}
⟦flag = 1⟧ = [flag ≠ 0 ↦ ⋃_{p∈Partition} ⟦open()⟧(p), flag = 0 ↦ ∅]
⟦assert(!condition)⟧ = ⟦condition⟧
⟦flag = 0⟧ = [flag = 0 ↦ ⋃_{p∈Partition} ⟦assert(!condition)⟧(p), flag ≠ 0 ↦ ∅]
⟦...⟧ = λp. ⟦flag = 1⟧(p) ∪ ⟦flag = 0⟧(p)
⟦flag⟧ = ⟦...⟧
⟦assert(flag)⟧ = [flag ≠ 0 ↦ ⟦flag⟧(flag ≠ 0), flag = 0 ↦ ∅]
⟦close()⟧ = λp.{closed}
⟦assert(!flag)⟧ = [flag = 0 ↦ ⟦flag⟧(flag = 0), flag ≠ 0 ↦ ∅]
⟦exit⟧ = λp. ⟦close()⟧(p) ∪ ⟦assert(!flag)⟧(p)
```

最小解对每个 $⟦v⟧(p)$ 如下：

#tab(table(
  columns: (auto, auto, auto),
  stroke: 0.5pt + luma(180),
  align: (left, center, center),
  inset: 5pt,
  [], [flag = 0], [flag ≠ 0],
  [`⟦entry⟧`], [`{closed}`], [`{closed}`],
  [`⟦condition⟧`], [`{closed}`], [`{closed}`],
  [`⟦assert(condition)⟧`], [`{closed}`], [`{closed}`],
  [`⟦open()⟧`], [`{open}`], [`{open}`],
  [`⟦flag = 1⟧`], [`∅`], [`{open}`],
  [`⟦assert(!condition)⟧`], [`{closed}`], [`{closed}`],
  [`⟦flag = 0⟧`], [`{closed}`], [`∅`],
  [`⟦...⟧`], [`{closed}`], [`{open}`],
  [`⟦flag⟧`], [`{closed}`], [`{open}`],
  [`⟦assert(flag)⟧`], [`∅`], [`{open}`],
  [`⟦close()⟧`], [`{closed}`], [`{closed}`],
  [`⟦assert(!flag)⟧`], [`{closed}`], [`∅`],
  [`⟦exit⟧`], [`{closed}`], [`{closed}`],
), caption: [示例程序约束变量的最小解。])

分析在第一个 if-else 语句之后的程序点产生格元素 $"flag" = 0 mapsto {"closed"}, "flag" != 0 mapsto {"open"}$。`assert(flag)` 语句的约束将排除该点文件已关闭的可能性。这确保 `close` 只在文件打开时被调用，正如所需。

#ex(7.8)[对于当前例子，基础格 $L$ 定义为有限集合 $A = {"open"}, {"closed"}$ 的幂集。

(a) 证明对任意有限集合 $A$，$"Partition" -> cal(P)(A)$ 与 $cal(P)("Partition" times A)$ 同构。（这明确展示了划分如何表示 $"Partition"$ 与 $A$ 之间的关系信息。）

(b) 使用 $cal(P)({"flag" = 0, "flag" != 0} times {"open"}, {"closed"})$ 代替 $L''$ 重新表述分析（不影响分析精度）。]

#ex(7.9)[描述上面示例程序的一个变体，其中把当前分析与常量传播结合会改进分析。]

一般地，程序分析设计者需要选择 $"Partition"$。通常，$"Partition"$ 由程序中条件里出现的谓词的组合组成。这会迅速导致指数爆炸：对于 $k$ 个谓词，每条语句可能需要在 $2^k$ 个不同划分中分析。然而在实践中，这些分析步骤通常有大量冗余。因此，除了相对于格元素推理断言谓词的挑战之外，避免路径敏感分析中过多冗余计算也需要相当大的努力。一种方法是*迭代精化*：初始时 $"Partition"$ 是单个全域划分，然后通过添加相关谓词迭代地精化它，直到所需性质被证实或证伪，或者分析无法选择相关谓词而放弃 [6]。

#ex(7.10)[假定把 `open` 的规则从

$ ⟦"open"()⟧ = lambda p . {"open"} $

改为

$ ⟦"open"()⟧ = lambda p . "if" "JOIN"(v)(p) = emptyset "then" emptyset "else" {"open"} $

论证这是可靠的，并且对某些程序比原规则更精确。]

#ex(7.11)[下面是前面示例程序的一个变体：

```text
if (condition) {
    flag = 1;
} else {
    flag = 0;
}
...
if (flag) {
    open();
}
...
if (flag) {
    close();
}
```

（同样假定 `...` 是不调用 `open` 或 `close`、也不修改 `flag` 的语句。）本节描述的路径敏感分析能否也对这个程序表明 `close` 只在文件打开时才被调用？]

#ex(7.12)[构造又一个 open/close 示例程序的变体，使所需性质只能通过选择一个包含“不作为条件表达式出现在程序源代码中”的谓词的 $"Partition"$ 来建立。（这样的程序对迭代精化技术可能很有挑战性。）]

#ex(7.13)[下面的 TIP 代码计算 $x$ 的绝对值：

```text
if (x < 0) {
    sgn = -1;
} else {
    sgn = 1;
}
y = x * sgn;
```

设计一个分析（即定义一个格并描述相关约束规则），能够表明在这个程序最后一条赋值之后 $y$ 总是正数或零。]

#ex(7.14)[*轨迹划分*（trace partitioning）[48] 是一种路径敏感分析形式，它把来自不同执行路径的抽象状态在 CFG 汇合点之后仍保持分开，只在认为区分不再有用时才合并。考虑下面的程序：

```text
if (condition) {
    x = 0;
    y = 0;
} else {
    x = 1;
    y = 1;
}
z = x-y;
```

(a) 证明普通的控制敏感区间分析（在 if 语句之后立即合并两个分支）得到 $x, y in [0, 1]$ 且 $z in [-1, 1]$。

(b) 现在按执行了 if 语句的哪个分支来划分分析，并把两个抽象状态保持分开直到对 $z$ 赋值之后。证明此时分析得到 $z in [0, 0]$。

(c) 解释如何用形如 $"Partition" -> L$ 的格来表达这个分析，其中划分记录分支历史，而不是当前程序状态上的谓词。

(d) 讨论在程序更长的部分中保持这样的划分分开所涉及的精度与效率权衡。]
