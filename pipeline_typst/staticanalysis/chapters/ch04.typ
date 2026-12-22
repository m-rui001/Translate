#import "../template.typ": *

#chead(4)[基于迁移语义的一般静态分析框架]

#chapgoal[
  *本章目标*　本章对迁移风格的抽象解释静态分析作形式化介绍。该框架具有一般性，可以用不同语言和不同抽象实例化。我们给出在该框架中构造可靠静态分析的分步配方；遵循该配方将得到可靠的静态分析。这一可靠性保证总结在若干定理中，其证明见附录 B。我们假设读者已熟悉抽象解释中静态分析的关键概念。第 2 章传达的直觉支撑本框架的大部分内容；理解抽象概念并熟悉第 3.2.1 节的形式化概念是必要的。
]

#readingnote[*推荐阅读*：[S]、[D]、[U]。我们向所有读者推荐本章，因为它定义了静态分析的核心概念，并且是理解本书后续大多数章节的基础。对基础兴趣较小的读者可以跳过分析设计的某些部分；而希望完全理解静态分析如何获得可靠结果的读者，可以阅读附录 B 提供的证明。此外，对实现感兴趣的读者也可以把本章与第 7 章一起阅读。]

#chapgoal[
  *本章概览：迁移风格语义下构造抽象解释器的配方*　我们给出在迁移风格下通过抽象解释设计可靠静态分析的一般框架。该框架的呈现不绑定于特定编程语言，而完全在语义层面给出，不引用特定目标编程语言的语法；迁移风格语义允许这种参数化。

  #numlist(
    [第 4.1 节把语义定义为状态迁移，并展示一个程序片段的这种语义，然后给出定义具体状态迁移语义的配方。],
    [第 4.2 节给出定义抽象状态迁移语义的配方，它是第 4.1 节所定义具体语义的可靠过度近似。],
    [第 4.3 节给出计算第 4.2 节所定义抽象状态迁移语义的分析算法。],
    [第 4.4 节固定一种简单命令式语言，并示例说明如何用第 4.1、4.2 节的配方定义正确的分析。],
  )
]

#sec("4.1")[作为状态迁移的语义]

我们用迁移风格的方法定义语义，即用小步操作语义定义具体语义与抽象语义。

当一种语言的组合语义（也称指称语义）不明显时，这种语义风格很方便。例如，如果目标编程语言具有动态跳转（如函数调用、局部 goto、作为值的跳转标签、非局部 goto、函数指针、作为值的函数、动态方法分派或异常抛出），那么定义其组合语义就成为负担。有了 goto，程序可能以程序的任意部分为循环，而不限于 while 循环这类特定构造。为这类语言特征定义组合语义需要程序语言语义方面的高级知识。

另一方面，迁移语义（操作语义的一种风格）不需要具有组合性，一旦理解程序如何运行，就相对容易定义。

迁移风格也非常适合可达性性质的证明。对于该性质，静态分析目标是过度近似输入程序的可达状态集合。这个集合在迁移风格中很自然，因为语义显式暴露了程序执行的所有中间状态。

#subsec("4.1.1")[具体语义]

我们从具体语义开始。编程语言的具体语义定义其程序的运行时行为。非形式地说，一种语言的具体语义就是程序员编程时脑中关于其程序运行时行为的理解。

程序的迁移风格语义定义为从初始状态出发的所有可能状态迁移序列的集合。我们把具体状态迁移写成

#mathblock[$s arrow.r.long s'$]

状态迁移序列

#mathblock[$s_0 arrow.r.long s_1 arrow.r.long s_2 arrow.r.long dots.c$]

是把迁移 $s_0 arrow.r.long s_1$、$s_1 arrow.r.long s_2$、……连接起来的链。

程序的状态 $s in S$ 是由程序标签 $l$ 与执行期间该程序标签处的机器状态 $m$ 组成的对 $(l,m)$。程序标签表示程序下一部分要执行的部分。机器状态通常是包含程序迄今执行效果的内存状态，以及供程序继续执行的数据。对第 2 章的示例语言，机器状态是二维空间中的一个点，因为程序的执行步把一个点变换为另一个点。对具有局部块与函数调用的常规命令式语言，机器状态将由内存（从位置到可存储值的表）、环境（从程序变量到位置的表）以及继续（返回上下文栈，其中返回上下文是一个程序标签和函数返回时要恢复的环境）组成。

状态迁移关系的一步

#mathblock[$(l,m) arrow.r.long (l',m'),$]

由 $l$ 指向的程序部分所属的语言构造定义。下一个内存状态 $m'$ 是把 $l$ 处的程序部分执行一步的结果。

对简单语言，程序的下一个标签 $l'$（称为控制流）由程序语法决定。如果控制流不完全由语法决定，而是由程序执行决定（例如 goto 目标是值、函数指针、作为值的函数或动态方法分派），那么下一个程序标签 $l'$ 是由当前程序标签 $l$ 与当前机器状态 $m$ 求值得到的结果。

#example("4.1", [*（具体迁移序列）*　考虑如下程序：

#codeblock[
l0: x := input();
l1: while (x > 0) {
l2:   x := x - 1;
    }
l3: if (x == 0) { input(99); } else { input(100); }
l4: x := input();
lend:
]

该程序在文本与图形中的带标签表示分别为（图略）。设初始状态为空内存 $emptyset$。对某些整数输入的迁移序列如下：

#codeblock[
输入 0：
(0, ∅) ↪ (1, {x ↦ 0}) ↪ (4, {x ↦ 0}) ↪ (5, {x ↦ 0})

输入 3：
(0, ∅) ↪ (1, {x ↦ 3}) ↪ (2, {x ↦ 3}) ↪ (1, {x ↦ 2})
        ↪ (2, {x ↦ 2}) ↪ (1, {x ↦ 1}) ↪ (2, {x ↦ 1})
        ↪ (1, {x ↦ 0}) ↪ (4, {x ↦ 0}) ↪ (5, {x ↦ 0})
]

如果程序有不终止执行，程序的迁移序列可以无限长；如果初始状态可以有无限多个，迁移序列的数量也可以是无限的。])

#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[可达状态集合]　我们把分析兴趣限制为计算可达状态集合，即输入程序迁移序列中可能出现的所有状态的集合。

#example("4.2", [*（可达状态）*　对例 4.1 的程序，假设可能的输入只有 0、99 和 100。那么所有可达状态的集合就是三条迁移序列中出现状态的集合：

#codeblock[
(0,∅)↪(1,{x↦0})↪(4,{x↦0})↪(5,{x↦0})
(0,∅)↪(1,{x↦99})↪(2,{x↦99})↪(1,{x↦98})↪⋯↪(1,{x↦0})↪(4,{x↦0})↪(5,{x↦0})
(0,∅)↪(1,{x↦100})↪(2,{x↦100})↪⋯↪(1,{x↦0})↪(4,{x↦0})↪(5,{x↦0})
]

当然，若输入为 99，循环体还会产生中间状态 $x=98,dots.c,1$。])

给定程序，其所有可达状态的集合在操作意义上是直观的。从程序的所有初始状态集合开始，我们不断把下一个状态加入集合。下一个状态是通过对当前集合中每个状态应用单步迁移 $arrow.r.long$ 产生的。我们不断添加，直到不能再添加为止。最终集合就是所有可达状态的集合。

我们用数学术语定义这个可达状态集合。这一数学形式化是框架中的必要步骤，因为稍后它将成为证明所设计静态分析可靠性的参照。我们将看到，称为单调函数最小不动点的数学概念恰好定义可达集合。

给定程序，令 $I$ 为其初始状态集合，令 $"Step"$ 为 $arrow.r.long$ 的幂集提升版本：

#mathblock[$"Step" : cal(P)(S) -> cal(P)(S), quad "Step"(X) = {s' | exists s in X, s arrow.r.long s'}.$]

注意，从初始状态集合 $I$ 出发经过 $i$ 次迁移后立即可能出现的状态集合是 $"Step"^i(I)$，其中

#mathblock[$"Step"^0(I) = I, quad "Step"^(i+1)(I) = "Step"("Step"^i(I)).$]

#example("4.3", [*（$"Step"^i$ 操作）*　对例 4.1 的程序，假设初始状态集合 $I = {(0, emptyset)}$，并假设可能输入为 0、99 和 100，我们有：

#codeblock[
Step⁰(I) = {(0, ∅)}
Step¹(I) = {(1, {x ↦ 0}), (1, {x ↦ 99}), (1, {x ↦ 100})}
Step²(I) = {(4, {x ↦ 0}), (2, {x ↦ 99}), (2, {x ↦ 100})}
Step³(I) = {(5, {x ↦ 0}), (1, {x ↦ 98}), (1, {x ↦ 99})}
⋮
Step¹⁰²(I) = {(5, {x ↦ 0}), (1, {x ↦ 0})}
Step¹⁰³(I) = {(4, {x ↦ 0})}
Step¹⁰⁴(I) = {(5, {x ↦ 0})}
Step¹⁰⁵(I) = ∅
] ])

于是，程序所有可达状态的累积集合是 $i >= 0$ 的所有 $"Step"^i(I)$ 的汇集：

#eqn("4.1", $ union.big_(i >= 0) "Step"^i(I). $)

我们可以如下归纳定义这个集合。令 $C_i$ 为 0 至 $i$ 步迁移中的可达状态累积集合 $I union "Step"^1(I) union dots.c union "Step"^i(I)$。则 $C_i$ 可以归纳定义为

#mathblock[$C_0 = I, quad C_(i+1) = I union "Step"(C_i).$]

基础 $C_0$ 是初始集合 $I$。对归纳情形，注意 $"Step"(C_i)$ 生成从 $C_i$ 再经过一步（即在 1 至 $i+1$ 步迁移中）出现的状态。因此，0 至 $i+1$ 步迁移中的状态集合 $C_(i+1)$ 是 $I union "Step"(C_i)$。

所有可达状态的累积集合 (4.1) 是序列 $(C_i)_(i in NN)$ 的极限，即一个集合 $C$，使得再用 $I union "Step"(C)$ 累积仍等于 $C$。也就是说，极限是如下等式的最小解：

#mathblock[$X = I union "Step"(X).$]

这样的极限在数学上对应于连续单调函数 $F$ 的最小不动点：

#mathblock[$F(X) = I union "Step"(X),$]

记作 $"lfp" F$。$F$ 的最小不动点 $"lfp" F$ 可以构造如下。

#thm("4.1", [*（最小不动点）*　$F(X) = I union "Step"(X)$ 的最小不动点 $"lfp" F$ 为

#mathblock[$"lfp" F = union.big_(i >= 0) F^i(bot),$]

其中 $F^0(X) = X$，$F^(n+1)(X) = F(F^n(X))$。])

上述定理是 Kleene 不动点定理（定理 A.1）的一个版本，它成立是因为函数 $F : cal(P)(S) -> cal(P)(S)$ 关于带集合包含序的幂集 $cal(P)(S)$ 是连续的。（读者可参考附录 A.5 关于连续函数的定义。直观上，任何能精确实现为计算机程序的函数都是连续的。）

#defn("4.1", [*（具体语义，可达状态集合）*　给定程序，令 $S$ 为状态集合，$arrow.r.long$ 为从一个状态到另一个状态的一步迁移关系。令 $I$ 为其初始状态集合，令 $"Step"$ 为 $arrow.r.long$ 的幂集提升版本：

#mathblock[$"Step"(X) = {s' | exists s in X, s arrow.r.long s'}.$]

令

#mathblock[$F(X) = I union "Step"(X).$]

则程序的具体语义（从 $I$ 出发的所有可达状态集合）定义为 $F$ 的最小不动点 $"lfp" F$。])

#subsec("4.1.2")[定义具体迁移语义的配方]

为用编程语言 $L$ 编写的程序构建静态分析时，第一步是定义其具体语义。具体语义是后续静态分析步骤的基础。

#numlist(
  [对目标编程语言，定义要在其间定义单步迁移关系 $arrow.r.long$ 的状态集合。把该集合命名为 $S$。],
  [定义状态 $s$ 与 $s' in S$ 之间的 $s arrow.r.long s'$ 关系，并令 $"Step"$ 为其自然的幂集提升版本：
  #mathblock[$"Step"(X) = {s' | exists s in X, s arrow.r.long s'}.$]],
  [给定该语言的一个程序及其初始状态集合 $I subset.eq S$，令
  #mathblock[$F(X) = I union "Step"(X).$]
  定义为程序所有可达状态集合的具体语义，是连续函数 $F$ 的最小不动点：
  #mathblock[$"lfp" F = union.big_(i >= 0) F^i(bot), quad F^0(X) = X, quad F^(i+1)(X) = F(F^i(X)).$]],
)

具体语义不是我们作为静态分析器所实现的东西。实现该具体语义相当于是实现一个实际运行目标语言程序的解释器。

走向静态分析的下一步，是定义具体语义的抽象版本并检查其可靠性。这些步骤将引用具体语义。作为数学对象（最小不动点）的具体语义，为方便地形式化并证明静态分析设计及其可靠性检查提供了基础。

我们将看到，第 2 章勾画的关于可靠静态分析及其算法的直觉在数学中都有对应。

在继续之前，我们定义两个术语。

#defn("4.2", [*（语义域与语义函数）*　假设程序的具体语义由函数 $F : cal(P)(S) -> cal(P)(S)$ 的最小不动点给出。那么我们称函数 $F$ 为*具体语义函数*，称该语义函数之上的空间 $cal(P)(S)$ 为*具体语义域*（简称*具体域*），其偏序为子集序。])

#sec("4.2")[作为抽象状态迁移的抽象语义]

给定具体语义，现在我们关注设计有限可计算的抽象版本。

抽象语义函数 $F^♯$ 将具有与具体语义函数 $F$ 相同的结构：

#mathblock[
  $F : cal(P)(S) -> cal(P)(S), quad F(X) = I union "Step"(X)$ \
  $F^♯ : S^♯ -> S^♯, quad F^♯(X^♯) = I^♯ union.sq "Step"^♯(X^♯),$
]

其中 $I^♯$、$union.sq$ 与 $"Step"^♯$ 分别是 $I$、$union$ 与 $"Step"$ 的抽象版本。目标语言的具体语义由两部分组成：语义域 $cal(P)(S)$ 及其上的语义函数 $F : cal(P)(S) -> cal(P)(S)$。抽象语义也由两部分组成：抽象域 $S^♯$ 及其上的抽象语义函数 $F^♯ : S^♯ -> S^♯$。这个抽象版本的整个目的在于为目标语言的任何程序导出一个有限可计算而又可靠的语义。

接下来的框架将引导我们定义这样的抽象域 $S^♯$ 与抽象语义函数 $F^♯$，使得输入程序的抽象语义总是有限可计算的，并且是具体语义 $"lfp" F$ 的过度近似。

#subsec("4.2.1")[语义域的抽象]

具体语义域 $D$ 是具体状态的幂集：

#mathblock[$D = cal(P)(S).$]

具体状态集合 $S$ 定义为 $L$（程序标签）与 $M$（机器状态）的笛卡尔积（数对集合）。程序的具体语义（程序所有可达状态集合）是具体域 $D$ 的一个元素。给定程序，$L$ 集合定义为它有限且固定的标签集合。

#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[按程序标签的可达性]　本章考虑来自一个特定分析目标的一类抽象：*按程序标签的可达性*。我们关心每个程序标签处的可达集合；对每个程序标签，我们想知道执行期间在该标签处可能出现的内存集合。这种分析有时称为*流敏感的*，因为此时程序标签是沿程序控制流分配的。

在这种情况下，我们可以分两步看待抽象（图 4.1）。首先按状态的程序标签划分状态集合，然后把每个标签处收集的局部内存集合抽象为单个抽象内存：

#mathblock[
  $(cal(P)(L times M), subset.eq) arrow.l.r.double^(gamma_0, alpha_0) (L -> cal(P)(M), subset.eq_(L)) arrow.l.r.double^(gamma_1, alpha_1) (L -> M^♯, subset.eq)$
]

该抽象域的元素是从每个程序标签到抽象内存的表：

#mathblock[$S^♯ = L -> M^♯.$]

程序标签通常是语法元素，例如分配给程序每条语句和/或表达式的标签（如例 4.1 或第 2.4 节）。因此对任何输入程序，我们假设其标签集合 $L$ 在分析前有限且固定。对这一类抽象，剩下的是设计抽象内存空间 $M^♯$。$M^♯$ 是幂集 $cal(P)(M)$ 的抽象；这一抽象是参数，可以按静态分析要计算的目标性质以多种方式定义。

#fig("4.1", [按标签的状态抽象。每个 $M_l^♯$ 过度近似标签 $l$ 处收集的内存集合 $M_l$。], width: 84%)

#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[通过 Galois 连接的抽象域]　我们首先设计一个抽象域，即一个使程序抽象语义可以有限计算的抽象元素空间。

在本章中，抽象域是一个偏序，它有称为底（记作 $bot$）的最小元素，并且每个全序子集（这种子集称为*链*）都有最小上界。这种结构称为 *CPO*（完全偏序）（见附录 A.5）。

注意也可以使用 CPO 之外的不同结构。如同第 3 章，作为 $union.sq$-半格的抽象域也行。CPO 与 $union.sq$-半格的一般性不可比较。

抽象域需要保持具体域的偏序，即抽象域中的偏序在具体域中有对应的偏序。这一概念由两个域之间的 Galois 连接刻画。注意 Galois 连接之外的解也可以工作（例如第 3.3 节）。本章选择使用 Galois 连接方法。

我们把抽象域设计为一个与具体域 Galois 连接（第 3.2.1 节定义 3.5）的 CPO：

#mathblock[$(cal(P)(L times M), subset.eq) arrow.l.r.double^(gamma, alpha) (L -> M^♯, subset.eq).$]

抽象函数 $alpha$ 定义具体域中的每个元素（状态集合）如何被抽象为抽象域中的元素。伴随的具体化函数 $gamma$ 定义每个抽象状态所蕴涵的具体状态集合。偏序 $subset.eq.sq$ 是逐标签的序：

#mathblock[$a^♯ subset.eq.sq b^♯ quad "iff" quad forall l in L : a^♯(l) subset.eq.sq_M b^♯(l),$]

其中 $subset.eq.sq_M$ 是 $M^♯$ 的偏序。

上述 Galois 连接（抽象）可以理解为两个 Galois 连接的复合：

#mathblock[
  $(cal(P)(L times M), subset.eq) arrow.l.r.double^(gamma_0, alpha_0) (L -> cal(P)(M), subset.eq) arrow.l.r.double^(gamma_1, alpha_1) (L -> M^♯, subset.eq)$
]

第一种抽象 $alpha_0$ 按每个状态的标签划分状态集合，并为每个标签收集内存：

#mathblock[
  $alpha_0({{(0,m_0),(0,m_0'),dots.c}, {(1,m_1),(1,m_1'),dots.c}, dots.c, {(n,m_n),(n,m_n'),dots.c}}) = {(0,{m_0,m_0',dots.c}), (1,{m_1,m_1',dots.c}), dots.c, (n,{m_n,m_n',dots.c})}.$
]

这种划分是一个 Galois 连接。剩下的是为第二种抽象（对收集到的内存集合作逐标签抽象）找到 Galois 连接对 $alpha_1$ 与 $gamma_1$：

#mathblock[$(L -> cal(P)(M), subset.eq) arrow.l.r.double^(gamma_1, alpha_1) (L -> M^♯, subset.eq).$]

因此，定义第二个 Galois 连接对归结为在内存的幂集与抽象内存域之间定义 Galois 连接对：

#mathblock[$(cal(P)(M), subset.eq) arrow.l.r.double^(gamma_M, alpha_M) (M^♯, subset.eq.sq_M).$]

#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[记号]　继续之前，我们简要定义本章余下部分使用的记号。

- $A -> B$（从 $A$ 到 $B$ 的映射）的元素可互换地看作 $cal(P)(A times B)$ 的元素。例如，抽象状态 $L -> M^♯$ 的元素可互换地看作 $cal(P)(L times M^♯)$ 的元素，即由标签与抽象内存组成的数对的集合（所谓图）。
- 关系 $f subset.eq A times B$ 可互换地看作定义为 $f(a) = {b | (a,b) in f}$ 的函数 $f in A -> cal(P)(B)$。例如，具体一步迁移关系 $arrow.r.long subset.eq S times S$ 可互换地看作函数 $arrow.r.long in S -> cal(P)(S)$。
- 对函数 $f : A -> B$，我们写 $cal(P)(f)$ 表示其幂集版本，定义为 $cal(P)(f) : cal(P)(A) -> cal(P)(B)$，$cal(P)(f)(X) = union.big_(x in X) {f(x)}$。
- 对函数 $f : A -> cal(P)(B)$，我们写 $union compose cal(P)(f)$ 作为 $union compose cal(P)(f)$ 的简写。例如，关系 $arrow.r.long$ 的幂集提升函数 $"Step" : cal(P)(S) -> cal(P)(S)$，$"Step"(X) = {s' | s arrow.r.long s', s in X}$，等价地，把 $arrow.r.long$ 视为 $S -> cal(P)(S)$ 的函数时，$"Step" = union compose cal(P)(arrow.r.long)$。
- 对函数 $f : A -> B$ 与 $g : A' -> B'$，我们写 $(f,g)$ 表示 $(f,g) : A times A' -> B times B'$，$(f,g)(a,a') = (f(a),g(a'))$。

#subsec("4.2.2")[语义函数的抽象]

抽象状态上的抽象语义函数 $F^♯$ 定义如下。给定具体语义函数 $F$：

#mathblock[
  $S = L times M, quad F : cal(P)(S) -> cal(P)(S), quad F(X) = I union "Step"(X),$ \
  $"Step" = union compose cal(P)(arrow.r.long), quad arrow.r.long subset.eq (L times M) times (L times M),$
]

其抽象版本定义为

#mathblock[
  $S^♯ = L -> M^♯, quad F^♯ : S^♯ -> S^♯, quad F^♯(X^♯) = alpha(I) union.sq "Step"^♯(X^♯),$
]

其中

#eqn("4.2", $ "Step"^♯ = cal(P)("id", union.sq_M) compose pi compose cal(P)(arrow.r.long^♯), quad arrow.r.long^♯ subset.eq (L times M^♯) times (L times M^♯). $)

$"Step"^♯$ 函数是抽象状态 $L -> M^♯$ 上的一步迁移函数。它的定义 (4.2) 的理由如下：

- $cal(P)(arrow.r.long^♯)$：对作为集合 $subset.eq L times M^♯$ 的抽象状态，它对每个元素应用抽象迁移函数 $arrow.r.long^♯$ 并收集结果，返回集合 $subset.eq L times M^♯$。
- 算子 $pi$ 按 $L$ 中的标签划分 $cal(P)(arrow.r.long^♯)$ 的结果 $subset.eq L times M^♯$，返回集合 $subset.eq L times cal(P)(M^♯)$，其中每个标签只含一对——即 $L -> cal(P)(M^♯)$ 中元素的集合表示。
- 对 $pi$ 的结果 $subset.eq L times cal(P)(M^♯)$ 应用 $cal(P)("id", union.sq_M)$，返回集合 $subset.eq L times M^♯$，实际上就是抽象状态 $in L -> M^♯$，从而每个标签与单个抽象内存配对。这个单个抽象内存是每个标签处抽象内存集合的可靠近似。

#example("4.4", [*（一步迁移 $"Step"^♯$）*　假设程序有两个标签 $l_1$ 与 $l_2$，即 $L = {l_1,l_2}$。给定抽象状态 $X^♯ = {(l_1, M_1^♯), (l_2, M_2^♯)}$，$"Step"^♯$ 首先对它应用 $cal(P)(arrow.r.long^♯)$：

#mathblock[$cal(P)(arrow.r.long^♯)(X^♯) = {arrow.r.long^♯(l_1,M_1^♯)} union {arrow.r.long^♯(l_2,M_2^♯)}.$]

假设 $arrow.r.long^♯(l_1,M_1^♯)$ 返回 ${(l_1,M_(1,1)^♯), (l_2,M_(1,2)^♯)}$，且 $arrow.r.long^♯(l_2,M_2^♯)$ 返回 ${(l_2,M_(2,1)^♯)}$。那么结果为

#mathblock[${(l_1,M_(1,1)^♯), (l_2,M_(1,2)^♯), (l_2,M_(2,1)^♯)}.$]

随后应用算子 $pi$ 按标签划分结果为

#mathblock[${(l_1,{M_(1,1)^♯}), (l_2,{M_(1,2)^♯,M_(2,1)^♯})}.$]

最后的组织操作 $cal(P)("id",union.sq_M)$ 返回后抽象状态 $in L -> M^♯$：

#mathblock[${(l_1,M_(1,1)^♯), (l_2, M_(1,2)^♯ union.sq_M M_(2,1)^♯)}.$]])

#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[可靠的 $arrow.r.long^♯$、$union.sq$ 与 $union.sq_M$ 的条件]　抽象一步迁移关系 $arrow.r.long^♯$ 作为函数必须满足

#mathblock[$cal(P)(arrow.r.long) compose gamma subset.eq gamma compose cal(P)(arrow.r.long^♯).$]

图 4.2 用图展示上述条件。该条件是自然的：抽象一步迁移关系 $arrow.r.long^♯$ 必须覆盖具体语义中相应的具体一步关系 $arrow.r.long$ 的情形。注意抽象状态 $X^♯ in L -> M^♯$ 作为 $cal(P)(arrow.r.long^♯)$ 的参数被视为集合 $in L times M^♯$。

#fig("4.2", [可靠的一步抽象迁移 $arrow.r.long^♯$。], width: 82%)

同样地，抽象并算子 $union.sq$ 与 $union.sq_M$ 可靠的条件是

#mathblock[
  $union compose (gamma, gamma) subset.eq gamma compose union.sq, quad quad union.sq compose (gamma_M, gamma_M) subset.eq gamma_M compose union.sq_M.$
]

上述所有公设（具体语义域、具体语义函数 $F$、Galois 连接的抽象域、抽象语义函数 $F^♯$、可靠的 $arrow.r.long^♯$、可靠的 $union.sq$ 与可靠的 $union.sq_M$）共同贡献于所得抽象语义的正确性。

#subsec("4.2.3")[定义抽象迁移语义的配方]

总之，基于迁移语义获得可靠静态分析的配方如下。这样的静态分析过度近似输入程序的具体语义。

#numlist(
  [定义 $M$ 为程序执行期间可能出现的机器状态集合。令 $L$ 为给定程序有限且固定的标签集合。],
  [定义具体语义为 $"lfp" F$，其中
  #mathblock[$cal(P)(S) = cal(P)(L times M), quad F : cal(P)(S) -> cal(P)(S), quad F(X) = I union "Step"(X),$]
  #mathblock[$"Step" = union compose cal(P)(arrow.r.long), quad arrow.r.long subset.eq (L times M) times (L times M).$]
  $arrow.r.long$ 是 $L times M$ 上的一步迁移关系。],
  [如下定义其抽象域与抽象语义函数：
  #mathblock[$S^♯ = L -> M^♯, quad F^♯ : S^♯ -> S^♯, quad F^♯(X^♯) = alpha(I) union.sq "Step"^♯(X^♯),$]
  #mathblock[$"Step"^♯ = cal(P)("id", union.sq_M) compose pi compose cal(P)(arrow.r.long^♯), quad arrow.r.long^♯ subset.eq (L times M^♯) times (L times M^♯).$]
  $arrow.r.long^♯$ 是 $L times M^♯$ 上的一步抽象迁移关系。函数 $pi$ 按 $L$ 中的标签划分集合 $subset.eq L times M^♯$，返回 $L -> cal(P)(M^♯)$ 中表示为集合 $subset.eq L times cal(P)(M^♯)$ 的元素。],
  [检查抽象域 $S^♯$ 与 $M^♯$ 是 CPO，并分别与 $cal(P)(S)$ 与 $cal(P)(M)$ 构成 Galois 连接：
  #mathblock[$(cal(P)(S), subset.eq) arrow.l.r.double^(gamma, alpha) (S^♯, subset.eq.sq_M), quad (cal(P)(M), subset.eq) arrow.l.r.double^(gamma_M, alpha_M) (M^♯, subset.eq.sq_M).$]
  其中 $S^♯$ 的偏序 $subset.eq.sq$ 是逐标签的 $subset.eq.sq_M$：$a^♯ subset.eq.sq b^♯ "iff" forall l in L : a^♯(l) subset.eq.sq_M b^♯(l)$。],
  [检查抽象一步迁移 $arrow.r.long^♯$ 与抽象并 $union.sq$、$union.sq_M$ 满足
  #mathblock[$cal(P)(arrow.r.long) compose gamma subset.eq gamma compose cal(P)(arrow.r.long^♯), quad quad union compose (gamma, gamma) subset.eq gamma compose union.sq.$]],
  [则可靠静态分析可如下定义：
  (a) 若 $S^♯$ 有限高度（每条链有限）且 $F^♯$ 单调或扩张，则（定理 4.2）
  #mathblock[$"lfp" F^♯ = union.big_(i >= 0) (F^♯)^i(bot)$]
  有限可计算并且过度近似具体语义 $"lfp" F$。

  (b) 否则，找一个加宽算子 $nabla$（定义 3.11）；则如下链有限，其最后元素过度近似具体语义 $"lfp" F$：
  #mathblock[$X_0 = bot, quad X_(i+1) = X_i nabla F^♯(X_i), quad X_0 subset.eq.sq X_1 subset.eq.sq dots.c$]],
)

#thm("4.2", [*（由 $F^♯$ 的可靠静态分析）*　给定程序，令 $F$ 与 $F^♯$ 如第 4.2.3 节定义。若 $S^♯$ 具有有限高度（每条链有限）且 $F^♯$ 单调或扩张，则

#mathblock[$"lfp" F^♯ = union.big_(i >= 0) (F^♯)^i(bot)$]

有限可计算并且过度近似 $"lfp" F$：

#mathblock[$"lfp" F subset.eq gamma("lfp" F^♯) quad "或等价地" quad alpha("lfp" F) subset.eq.sq "lfp" F^♯.$]])

上述定理的证明见附录 B.3.1。

若抽象域可能有无限链，或者抽象语义函数 $F^♯$ 既非单调也非扩张，我们借助称为加宽算子的特殊算子，仍可以有限计算程序具体语义的上近似，如下。

#thm("4.3", [*（由 $F^♯$ 与加宽算子 $nabla$ 的可靠静态分析）*　给定程序，令 $F$ 与 $F^♯$ 如第 4.2.3 节定义，令 $nabla$ 为定义 3.11 定义的加宽算子。则如下链 $Y_0 subset.eq.sq Y_1 subset.eq.sq dots.c$

#mathblock[$Y_0 = bot, quad Y_(i+1) = Y_i nabla F^♯(Y_i)$]

有限，且其最后元素 $Y_"lim"$ 过度近似 $"lfp" F$：

#mathblock[$"lfp" F subset.eq gamma(Y_"lim") quad "或等价地" quad alpha("lfp" F) subset.eq.sq Y_"lim".$]])

上述定理的证明见附录 B.3.2。

注意，若加宽算子与单调或扩张的 $F^♯$ 一起使用，则定义 3.11 中加宽算子的第二个条件可以从“对所有序列 $(a_n)_(n in NN)$”放宽为“对所有链 $a_0 subset.eq.sq a_1 subset.eq.sq dots.c$”。

#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[使用分析结果]　与组合风格抽象语义的定理 3.6 一样，上述两个可靠性定理形式化地说明了分析所达到的效果：分析计算程序执行期间可能到达的所有状态的过度近似。

我们在定理 3.6 之后关于在实践中使用可靠分析的讨论在这里同样适用。如果过度近似的可达集合与错误状态集合不相交，那么我们就确定程序不会产生错误状态；否则，我们不能得出任何结论。非空交集可能由于分析的不精确，也可能由于程序确实能产生错误状态。面对这种未决情形，分析必须发出警报，让用户检查分析结果以判定警报是否为真。这一所谓分诊过程在第 6.3 节详细讨论。

#sec("4.3")[基于全局迭代的分析算法]

#subsec("4.3.1")[基本算法]

一旦按配方（第 4.2.3 节）设计了抽象语义函数 $F^♯$，分析实现可直接由定理 4.2 与 4.3 得出。

#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[来自定理 4.2 的算法]　若抽象域 $S^♯$ 具有有限高度，且 $F^♯$ 单调或扩张，则递增链

#mathblock[$bot subset.eq.sq (F^♯)^1(bot) subset.eq.sq (F^♯)^2(bot) subset.eq.sq dots.c$]

有限，且其最大元素等于

#mathblock[$"lfp" F^♯ = (F^♯)^h(bot) quad ("其中" h "是高度").$]

因此，分析算法是如图 4.3 所示的简单循环：

#codeblock[
function analysis(F♯, I♯):
  C := ⊥
  repeat
    C' := F♯(C)
    if C' = C then return C
    C := C'
]

作为附带说明，第 2.4.4 节通俗导论中的算法可以改写为下面计算 $"lfp" F^♯$ 上界的算法。与第 2.4.4 节从 $I^♯$ 开始迭代不同，当我们计算 $F^♯$ 的循环体时总包含 $I^♯$：

#codeblock[
function analysis-alt(F♯, I♯):
  C := ⊥
  repeat
    C' := C ∪♯ F♯(C)
    if C' = C then return C
    C := C'
]

注意该算法计算链

#mathblock[$Y_0 = bot, quad Y_(i+1) = Y_i union.sq F^♯(Y_i),$]

使得每个元素 $Y_i$ 都是第一个算法相应元素 $X_i$ 的上界，其中

#mathblock[$X_0 = bot, quad X_(i+1) = F^♯(X_i).$]

#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[来自定理 4.3 的算法]　若抽象域 $S^♯$ 具有无限高度，或者 $F^♯$ 既不单调也不扩张，我们就必须使用加宽算子 $nabla$。即使抽象域 $S^♯$ 具有有限高度，我们也可以用加宽算子加速分析步骤。

给定程序，带 $nabla$ 的分析算法如图 4.4 所示：

#codeblock[
function analysis-widen(F♯, I♯):
  C := ⊥
  repeat
    C' := C ∇ F♯(C)
    if C' = C then return C
    C := C'
]

该算法计算定理 4.3 所保证的有限递增链。

#subsec("4.3.2")[工作列表算法]

第 4.3.1 节的基本迭代算法有加速的余地。让我们重新考虑加宽版本，把操作 $F^♯(C)$ 内联以暴露其性能瓶颈：

#codeblock[
C' := C ∇ { l ↦ (C(l) ∪♯ Step♯(C)(l)) | l ∈ L }
]

注意，在每次迭代中，计算 $"Step"^♯(C)$ 会对程序中每个标签处的状态应用抽象迁移操作 $arrow.r.long^♯$。表 $C$ 的条目数与程序中标签数一样多。当程序每条语句都被唯一标记时，一个一百万条语句的程序就有一百万个标签。

我们可以通过减少每次迭代要访问的程序标签来加速。我们维护一个*工作列表*，即由于其输入内存发生变化而需要应用迁移的标签集合。每次迭代只对工作列表中的标签应用迁移。下一迭代的工作列表由上一迭代中输入内存发生变化的标签组成。

工作列表版本见图 4.5：

#codeblock[
function analysis-worklist(F♯, I♯):
  C := ⊥
  WorkList := L
  while WorkList ≠ ∅:
    C' := C
    R := (C ∇ F♯(C|WorkList))|WorkList
    for l in WorkList:
      if R(l) ⊄♯ C(l):
        C(l) := R(l)
        WorkList' := WorkList' ∪ {l | C(l) ⋢ C'(l)}
        WorkList' := WorkList' ∪ { l' | (l', M♯) ∈ F♯(C)(l), M♯ ⋢ C(l') }
    WorkList := WorkList'
  return C
]

作为记号，对从程序中所有标签到其抽象内存的表 $C$，$C|"WorkList"$ 是与表 $C$ 相同、但只限于 $"WorkList"$ 中标签的表。

该工作列表算法有两点需要改进：

- 注意，为下一迭代收集新工作列表 $"WorkList" <- {l | C(l) ⊄♯ R(l), l in L}$ 会重新扫描程序的所有标签。我们可以避免扫描所有标签。每次对 $(l,C(l))$ 应用 $arrow.r.long^♯$ 之后，如果结果状态 $(l',M^♯)$ 发生变化（$M^♯ ⊄♯ C(l')$），就把 $l'$ 加入新工作列表。
- 一般地，加宽算子会降低所得抽象元素的精度，因此只应在必要时应用。朴素地实现加宽操作 $nabla$ 会是浪费，即逐标签加宽：对每个 $(l,M^♯) in F^♯(C|"WorkList"$)，用 $M^♯$ 加宽 $C(l)$。如果只在 $l$ 是循环控制流的目标（例如 $l$ 标记的语句是 while 语句或循环 goto 的目标语句）时才应用加宽操作 [13]，精度会更好。对其他标签，我们应用上界操作 $union.sq$。

#sec("4.4")[框架的使用示例]

#subsec("4.4.1")[简单命令式语言]

我们考虑一种简单命令式语言（图 4.6），它与第 3 章组合风格框架中的语言几乎相同。为了展示迁移风格的优点，有一个区别：goto 语句的目标标签不是固定在程序文本中，而是在执行期间由其参数表达式计算。程序中的标签是唯一分配给程序每条语句的整数；我们假设程序员知道其程序各语句的标签。表达式计算值而不修改内存。表达式 $E$ 计算一个整数或一个程序标签；布尔表达式 $B$ 计算一个布尔值。

#fig("4.6", [一种简单命令式语言的语法。], width: 82%)

#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[程序标签与执行顺序]　给定程序，其每条语句都有作为自然数的唯一标签。例如图 4.7 展示一个示例程序，其中每条语句关联唯一标签。除 $"goto" E$ 外，程序语句之间的执行顺序（控制流）从程序语法一目了然。下面定义的函数 $<< C, l' >>$ 收集从语法上可得的 $C$ 中语句标签之间的所有执行顺序；$l'$ 是执行完 $C$ 后继续的下一个标签。因此，给定程序 $p$ 和程序结束标签 $l_"end"$，$<< p, l_"end" >>$ 收集 $"next"$、$"nextTrue"$ 与 $"nextFalse"$ 的函数图。我们用 $"label"(C)$ 表示语句 $C$ 的标签。

#fig("4.7", [带语句标签与执行顺序的示例程序（所有标签在静态已知）。], width: 86%)

#subsec("4.4.2")[具体状态迁移语义]

给定程序 $p$，令 $X$ 为其变量的有限集合。程序每条语句都被唯一标记，我们假设除 goto 情形外，$"next"$、$"nextTrue"$ 与 $"nextFalse"$ 函数事先由 $<< p, l_"end" >>$ 从语法上计算得到。

那么，对输入状态集合 $I$，程序的具体语义是连续函数

#mathblock[$F : cal(P)(S) -> cal(P)(S), quad F(X) = I union "Step"(X), quad "Step"(X) = union compose cal(P)(arrow.r.long)$]

的最小不动点 $"lfp" F$。状态集合是标签–内存对的集合

#mathblock[$S = L times M,$]

其中

#mathblock[$M = X -> V, quad V = ZZ union L.$]

状态迁移关系 $(l,m) arrow.r.long (l',m')$ 如下定义。迁移关系按标签 $l$ 所标记语句的分类讨论定义：

#codeblock[
l: skip         (l, m) ↪ (next(l), m)
l: x := E       (l, m) ↪ (next(l), update(x)(m, eval(E)(m)))
l: input(x)     (l, m) ↪ (next(l), update(x)(m, n))   对任意 n ∈ V
l: C1; C2       (l, m) ↪ (label(C1), m)（l = label(C1;C2)）
l: if (B) {C1} else {C2}
                (l, m) ↪ (label(C1), m)  若 filter(B)(m) = m
                (l, m) ↪ (label(C2), m)  若 filter(¬B)(m) = m
l: while (B) {C}
                (l, m) ↪ (label(C), m)   若 filter(B)(m) = m
                (l, m) ↪ (next(l), m)    若 filter(¬B)(m) = m
l: goto E       (l, m) ↪ (eval(E)(m), m)
]

内存更新操作 $"update"_x(m,v)$ 返回一个新内存，除 $x$ 的像为 $v$ 外与 $m$ 相同。表达式求值操作 $"eval"_E(m)$ 在给定内存 $m$ 下返回表达式 $E$ 的值。过滤操作 $"filter"_B(m)$（相应地，$"filter"_(not B)(m)$）在布尔表达式 $E$（应为 $B$）对 $m$ 的值为真（相应地，假）时返回 $m$，否则不发生相应的迁移关系。

#subsec("4.4.3")[抽象状态]

抽象域 $M^♯$ 是一个 CPO，使得

#mathblock[$(cal(P)(M), subset.eq) arrow.l.r.double^(gamma_M, alpha_M) (M^♯, subset.eq.sq_M).$]

我们把内存集合的抽象内存 $M^♯$ 定义为从程序变量到抽象值的单个映射：

#mathblock[$M^♯ in M^♯ = X -> V^♯,$]

其中 $V^♯$ 是一个 CPO 抽象域，使得

#mathblock[$(cal(P)(V), subset.eq) arrow.l.r.double^(gamma_V, alpha_V) (V^♯, subset.eq.sq_V).$]

我们设计 $V^♯$ 为

#mathblock[$V^♯ = ZZ^♯ times L^♯,$]

其中 $ZZ^♯$ 是与 $cal(P)(ZZ)$ Galois 连接的 CPO，$L^♯$ 是标签的幂集 $cal(P)(L)$。

注意所有抽象域都是 Galois 连接的 CPO。由于 $ZZ^♯$ 与 $L^♯$ 是 Galois 连接的 CPO，由它们构造的复合域也是：$V^♯$ 是 $ZZ^♯$ 与 $L^♯$ 的分量序对；$M^♯$ 是 $V^♯$ 的逐点序向量；$S^♯$ 是 $M^♯$ 的逐点序向量。

#subsec("4.4.4")[抽象状态迁移语义]

对抽象内存 $M^♯$，我们如下定义抽象状态迁移关系 $(l,M^♯) arrow.r.long^♯ (l',M^(♯'))$。按标签 $l$ 处语句的情形给出（与具体迁移对应，把 $"eval"$、$"update"$、$"filter"$ 替换为抽象对应物 $"eval"^♯$、$"update"^♯$、$"filter"^♯$）：

#codeblock[
l: skip         (l, M♯) ↪♯ (next(l), M♯)
l: x := E       (l, M♯) ↪♯ (next(l), update♯(x)(M♯, eval♯(E)(M♯)))
l: input(x)     (l, M♯) ↪♯ (next(l), update♯(x)(M♯, ⊤))
l: C1; C2       (l, M♯) ↪♯ (label(C1), M♯)
l: if (B) {C1} else {C2}
                (l, M♯) ↪♯ (label(C1), filter♯(B)(M♯))   若 filter♯(B)(M♯) ≠ ⊥
                (l, M♯) ↪♯ (label(C2), filter♯(¬B)(M♯))  若 filter♯(¬B)(M♯) ≠ ⊥
l: while (B) {C}
                (l, M♯) ↪♯ (label(C), filter♯(B)(M♯))    若 filter♯(B)(M♯) ≠ ⊥
                (l, M♯) ↪♯ (next(l), filter♯(¬B)(M♯))    若 filter♯(¬B)(M♯) ≠ ⊥
l: goto E       (l, M♯) ↪♯ (l', M♯)   对 l' ∈ eval♯(E)(M♯)
]

令 $F^♯$ 按框架定义：

#mathblock[$F^♯(X^♯) = alpha(I) union.sq "Step"^♯(X^♯), quad "Step"^♯ = cal(P)("id", union.sq_M) compose pi compose cal(P)(arrow.r.long^♯).$]

若 $"Step"^♯$ 与 $union.sq$ 分别是 $"Step"$ 与 $union$ 的可靠抽象（如框架所要求），则可以用 $F^♯$ 可靠地近似具体语义 $"lfp" F$（定理 4.2、4.3），并且如第 4.3 节算法那样是有限可计算的。

#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[定义可靠的 $arrow.r.long^♯$]　注意抽象迁移关系 $arrow.r.long^♯$ 与 $arrow.r.long$ 相同，只是使用语义算子的抽象对应物：$"eval"_E^♯$ 对应 $"eval"_E$，$"update"_x^♯$ 对应 $"update"_x$，$"filter"_B^♯$ 对应 $"filter"_B$，$"filter"_(not B)^♯$ 对应 $"filter"_(not B)$。若每个抽象语义算子都是其具体对应物的可靠抽象，则 $arrow.r.long^♯$ 是 $arrow.r.long$ 的可靠抽象，如下所示。

#thm("4.4", [*（$arrow.r.long^♯$ 的可靠性）*　考虑第 4.4.2 节的具体一步迁移关系与第 4.4.4 节的抽象迁移关系。若语义算子满足可靠性性质

#mathblock[$"eval"_E compose gamma_M subset.eq gamma_V compose "eval"_E^♯, quad "update"_x compose (gamma_M, "id") subset.eq gamma_M compose "update"_x^♯,$]

#mathblock[$"filter"_B compose gamma_M subset.eq gamma_M compose "filter"_B^♯, quad "filter"_(not B) compose gamma_M subset.eq gamma_M compose "filter"_(not B)^♯,$]

则 $arrow.r.long compose gamma_M subset.eq gamma_M compose arrow.r.long^♯$。（$times$ 是两个集合的笛卡尔积算子。）])

证明见附录 B.3。

#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[定义可靠的 $union.sq$ 与 $union.sq_M$]　对可靠的 $union.sq$，一个候选是：若 $S^♯$ 对最小上界算子 $union.sq$ 封闭，则可使用 $union.sq$，因为

#mathblock[$gamma(X_0^♯) union gamma(X_1^♯) subset.eq gamma(X_0^♯ union.sq X_1^♯).$]

同理，若 $M^♯$ 对最小上界算子 $union.sq_M$ 封闭，则可以用 $union.sq_M$ 作为可靠的 $union.sq_M$。

#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[使分析适应不同抽象]　可靠性定理 4.4 也提示了使分析适应不同抽象的方法。我们遵循第 4.2.3 节的配方，对不同分析需要使用不同的抽象域与语义算子。新的分析是可靠的，如果抽象迁移关系 $arrow.r.long^♯$ 与 $arrow.r.long$ 相同、只使用语义算子的抽象对应物，并且每个抽象语义算子 $f^♯ : A^♯ -> B^♯$ 满足模式 $cal(P)(f) compose gamma_A subset.eq gamma_B compose f^♯$。

事实上，许多静态分析工具对抽象域与语义算子的选择是参数化的。与分析参数设置相关的实践考虑在第 6.2 节讨论。
