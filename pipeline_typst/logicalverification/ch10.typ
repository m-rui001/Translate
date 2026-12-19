#import "style.typ": *

= 霍尔逻辑

如果操作语义对应于理想化的解释器，那么霍尔逻辑对应于理想化的验证器。霍尔逻辑可用于规定编程语言的语义，但它对于推理具体程序并证明其正确尤其方便。它以其发明者 Charles Antony Richard（Tony）Hoare 命名。霍尔逻辑也称为*公理语义*。

本章深受 *Concrete Semantics: With Isabelle/HOL* [23] 第 12 章启发。

== 霍尔三元组

霍尔逻辑是一个使用一组推导规则以机械方式演绎有效正确性公式的框架。它让我们直接对程序的语法进行推理，而不必操心其操作语义。该方法在推导规则的适用性可以很容易检查的意义上是机械的。

我们首先抽象地引入霍尔逻辑，不与 Lean 联系。第二步，我们将看到如何把霍尔逻辑判断嵌入 Lean。

霍尔逻辑的基本判断称为*霍尔三元组*（Hoare triples）。它们形如 ${P} S {Q}$，其中 $S$ 是 WHILE 语句，$P$ 和 $Q$ 是关于程序变量的逻辑公式。目前，我们把公式想象为用熟悉的联结词和量词构造的句法对象。霍尔三元组的预期含义如下：

#quote(block: true)[
  如果前置条件 $P$ 在 $S$ 执行前为真且执行正常终止，那么后置条件 $Q$ 在终止时为真。
]

这是一个*部分正确性*（partial correctness）陈述：如果程序正常终止，则它是正确的；否则，程序可能任意行为。对于 WHILE 程序，不正常终止的唯一方式是进入无限循环。对于其他编程语言，无限递归和运行时错误（如除零）也可能导致发散或异常终止。

直观上，下面所有霍尔三元组都应该是有效的：

$ {op("True")} quad b := 4 quad {b = 4} $
$ {a = 2} quad b := 2 * a quad {a = 2 and b = 4} $
$ {b >= 5} quad b := b + 1 quad {b >= 6} $
$ {op("False")} quad op("skip") quad {b = 10} $
$ {op("True")} quad op("while") i != 10 op("do") i := i + 1 quad {i = 10} $

前三个霍尔三元组应该相当自然。第四个三元组空洞地为真，因为前置条件 $"False"$ 永远不可能满足。霍尔三元组定义中的“如果前置条件 $P$ 为真”部分总是假的；因此该三元组为真。该三元组等价于命题 $"False" -> b = 10$，它对 $b$ 的任何值都成立。至于第五个三元组，没有保证控制会逃出循环，但如果确实逃出，那么循环条件在退出时必须为假，因此我们有后置条件 $i = 10$。

下面是些奇怪但有趣的三元组：

$ {op("False")} quad S quad {op("True")} $
$ {op("False")} quad S quad {op("False")} $
$ {op("True")} quad S quad {op("True")} $
$ {op("True")} quad S quad {op("False")} $

前两个三元组对任何语句 $S$ 都为真（因此无意义）：前置条件永远不满足，所以任何后置条件都空洞地成立。第三个三元组也总是为真，无论 $S$ 是什么。第四个三元组为真如果 $S$ 永不终止（例如 $S := op("while") op("True") op("do") op("skip")$）；否则为假。

== 霍尔规则

下面我们给出一套完整的推导规则，用于推理 WHILE 程序：

#let hrule(num, prem, concl, side) = block(width: 100%, above: 6pt, below: 6pt, breakable: false)[
  #grid(
    columns: (1fr, 5.2em), column-gutter: 4pt,
    align: (center + bottom, right + bottom),
    [
      #if prem != none { $#prem$; v(2pt) }
      #line(length: 78%)
      #v(2pt)
      $#concl$
    ],
    text(size: 9pt)[#num#if side != none [（#side）]]
  )
]
#set par(first-line-indent: 0em)

#hrule("Skip", none, ${P} op("skip") {P}$, none)
#hrule("Assign", none, ${Q[a \/ x]} x := a {Q}$, none)
#hrule("Seq", ${P} S {R} quad quad {R} T {Q}$, ${P} S; T {Q}$, none)
#hrule("If", ${P and B} S {Q} quad quad {P and ¬B} T {Q}$, ${P} op("if") B op("then") S op("else") T {Q}$, none)
#hrule("While", ${P and B} S {P}$, ${P} op("while") B op("do") S {P and ¬B}$, none)
#hrule("Conseq", $P' -> P quad quad {P} S {Q} quad quad Q -> Q'$, ${P'} S {Q'}$, none)

在 Assign 规则中，表达式 $Q[a \/ x]$ 表示条件 $Q$ 中所有 $x$ 的出现都被替换为 $a$。该规则有时也呈现为

#hrule("Assign", none, ${Q[a]} x := a {Q[x]}$, none)

其中 $[x]$ 把 $Q$ 中 $x$ 的出现提取出来。

Assign 规则可能看起来反直觉，因为它反方向工作：从后置条件计算前置条件。不过，它正确捕捉了赋值语句的语义，如下所示：

$ {0 = 0} quad x := 0 quad {x = 0} $
$ {0 = 0 and y = 5} quad x := 0 quad {x = 0 and y = 5} $
$ {x + 1 >= 5} quad x := x + 1 quad {x >= 5} $

用初等算术，我们可以化简计算出的前置条件；例如 $0 = 0$ 等价于 $"True"$，$x + 1 >= 5$ 等价于 $x >= 4$。

Seq 规则要求我们提出一个中间条件 $R$，它在执行 $S$ 之后、执行 $T$ 之前成立。下面是 Seq 实际使用的一个例子：

```text
        {a = 2} b := a {b = 2}          {b = 2} c := b {c = 2}
        ─────────────────────────────────────────────────────── Seq
                {a = 2} b := a; c := b {c = 2}
```

While 规则最为错综复杂。条件 $P$ 称为*不变量*（invariant）。它既是循环本身的前置和后置条件，也是循环体的前置和后置条件。循环体的前置条件用“执行循环体之前 $B$ 必须为真”这一知识加强。类似地，循环的后置条件用“循环退出时 $B$ 必须为假”这一知识加强。

考虑一个具有 $n$ 次迭代的循环执行。假设初始状态是 $s_0$，循环第 $i$ 次迭代后的状态是 $s_i$。那么以下条件成立：

$ P s_0 quad quad P s_1 and B s_1 quad quad dots quad quad P s_(n-1) and B s_(n-1) quad quad P s_n and ¬ B s_n $

如果 $n = 0$，我们立即有 $P s_0 and ¬ B s_0$，且从不进入循环。

Conseq 是唯一在前提出中不含霍尔三元组而含逻辑公式的规则。这些条件必须被解除，无论用纸笔还是证明助手。Conseq 可用于加强前置条件（即使其更严格）、减弱后置条件（即使其更宽松），或两者兼用。下面是一个推导例子：

```text
  x > 8 → x > 4     {x > 4} y := x {y > 4}      y > 4 → y > 0
  ─────────────────────────────────────────────────────────── Conseq
                 {x > 8} y := x {y > 0}
```

从上往下读树，我们把三元组的前置条件从 $x > 4$ 加强为 $x > 8$，并把后置条件从 $y > 4$ 减弱为 $y > 0$。我们也可以从下往上读树：要证明三元组 ${x > 8} y := x {y > 0}$，只需证明 ${x > 4} y := x {y > 4}$，其中前置条件被减弱而后置条件被加强。

除 Conseq 外，这些规则是语法驱动的：在每种情况下，仅通过检查手头的语句，我们就知道要应用哪条规则。对于赋值，应用 Assign；对于 while 循环，应用 While；依此类推。

Seq、If 和 Conseq 规则是双向的：它们的结论形如 ${P} dots {Q}$，其中 $P$、$Q$ 是不同的数学变量。这使它们便于应用。通过把其他规则与 Conseq 结合，我们可以推导出双向变体：

#hrule("Skip′", $P -> Q$, ${P} op("skip") {Q}$, none)
#hrule("Assign′", $P -> Q[a \/ x]$, ${P} x := a {Q}$, none)
#hrule("While′", ${P and B} S {P} quad quad P and ¬B -> Q$, ${P} op("while") B op("do") S {Q}$, none)

你可以作为练习尝试把上述每条规则从 Skip、Assign 或 While 与 Conseq 一起推导出来。

== 霍尔逻辑的语义方法

在 Lean 中编码霍尔逻辑的一种自然方式是像我们处理大步和小步语义那样：定义一个句法的霍尔三元组概念和一个归纳谓词，每条核心霍尔规则对应一条引入规则；为了表示前置和后置条件，使用状态上的谓词（`State → Prop`）。然后我们可以证明关于大步语义的健全性，意思是：每当 ${P} S {Q}$ 可推导时，若 $P s$ 且 $(S, s) ⇒ t$，则 $Q t$。这只是霍尔三元组直观含义的逻辑改写：

#quote(block: true)[
  如果前置条件 $P$ 在 $S$ 执行前为真（即 $P s$）且执行正常终止（即 $(S, s) ⇒ t$），那么后置条件 $Q$ 在终止时为真（即 $Q t$）。
]

我们不去追求这种方法，而是提议根据大步语义在 Lean 中语义地定义霍尔三元组，使它们按定义正确。然后我们把霍尔规则推导为定理，而不是陈述为引入规则。结合使用谓词表示公式，这种方法完全是语义性的。

（部分正确性的）霍尔三元组定义如下：

```lean
def PartialHoare (P : State → Prop) (S : Stmt)
    (Q : State → Prop) : Prop :=
  ∀s t, P s → (S, s) ⇒ t → Q t
```

除了写 `PartialHoare P S Q`，我们引入一些语法糖以允许 `{* P *} (S) {* Q *}`，这更接近非形式语法 ${P} S {Q}$。

核心霍尔规则陈述如下：

```lean
theorem skip_intro {P} :
    {* P *} (Stmt.skip) {* P *}

theorem assign_intro (P) {x a} :
    {* fun s ↦ P (s[x ↦ a s]) *} (Stmt.assign x a) {* P *}

theorem seq_intro {P Q R S T} (hS : {* P *} (S) {* Q *})
      (hT : {* Q *} (T) {* R *}) :
    {* P *} (S; T) {* R *}

theorem if_intro {B P Q S T}
      (hS : {* fun s ↦ P s ∧ B s *} (S) {* Q *})
      (hT : {* fun s ↦ P s ∧ ¬ B s *} (T) {* Q *}) :
    {* P *} (Stmt.ifThenElse B S T) {* Q *}

theorem while_intro (P) {B S}
      (h : {* fun s ↦ P s ∧ B s *} (S) {* P *}) :
    {* P *} (Stmt.whileDo B S) {* fun s ↦ P s ∧ ¬ B s *}

theorem consequence {P P' Q Q' S}
      (h : {* P *} (S) {* Q *}) (hp : ∀s, P' s → P s)
      (hq : ∀s, Q s → Q' s) :
    {* P' *} (S) {* Q' *}
```

上述所有定理都有基于大步语义的证明。有些三元组——例如 `assign_intro` 中的前置条件——需要引用状态。此时我们用匿名函数访问它。回忆 $P$ 和 $fun s ↦ P s$ 相等（由 $eta$ 转换）。此外，对于非形式写为 $P -> Q$ 的前提，在 Lean 中必须写 `∀s, P s → Q s`。与第 9 章一样，赋值规则中的语法 $s[x ↦ n]$ 表示与 $s$ 相同、只是把 $x$ 映射到 $n$ 的状态。

以下便利规则可从核心规则推导：

```lean
theorem consequence_left (P') {P Q S}
      (h : {* P *} (S) {* Q *}) (hp : ∀s, P' s → P s) :
    {* P' *} (S) {* Q *}

theorem consequence_right (Q) {Q' P S}
      (h : {* P *} (S) {* Q *}) (hq : ∀s, Q s → Q' s) :
    {* P *} (S) {* Q' *}

theorem skip_intro' {P Q} (h : ∀s, P s → Q s) :
    {* P *} (Stmt.skip) {* Q *}

theorem assign_intro' {P Q x a}
      (h : ∀s, P s → Q (s[x ↦ a s])):
    {* P *} (Stmt.assign x a) {* Q *}

theorem seq_intro' {P Q R S T} (hT : {* Q *} (T) {* R *})
      (hS : {* P *} (S) {* Q *}) :
    {* P *} (S; T) {* R *}

theorem while_intro' {B P Q S} (I)
      (hS : {* fun s ↦ I s ∧ B s *} (S) {* I *})
      (hP : ∀s, P s → I s)
      (hQ : ∀s, ¬ B s → I s → Q s) :
    {* P *} (Stmt.whileDo B S) {* Q *}
```

使用双向的 `assign_intro'`，我们可以推导出赋值规则的正向版本：

```lean
theorem assign_intro_forward (P) {x a} :
     {* P *}
     (Stmt.assign x a)
     {* fun s ↦ ∃n0, P (s[x ↦ n0]) ∧ s x = a (s[x ↦ n0]) *} :=
  by
     apply assign_intro'
     intro s hP
     apply Exists.intro (s x)
     simp [*]
```

变量 $n_0$ 代表赋值前 $x$ 的值。因此，在后置条件中，$s[x ↦ n_0]$ 表示赋值前的状态。由于 $P$ 是前置条件，我们有 $P (s[x ↦ n_0])$。此外，$x$ 的新值（由 $s x$ 给出）必须等于表达式 $a$ 在旧状态 $s[x ↦ n_0]$ 中求值的结果。

正向规则不如反向规则方便，因为后置条件含有存在量词。可以用类似风格陈述一条反向规则，揭示出隐藏的对称性：

```lean
theorem assign_intro_backward (Q) {x a} :
    {* fun s ↦ ∃n', Q (s[x ↦ n']) ∧ n' = a s *}
    (Stmt.assign x a)
    {* Q *}
```

注意这个存在量词可以用单点规则消去（第 4.3 节）。然后我们得到熟悉的规则 `assign_intro`，以前置条件 $fun s ↦ P (s[x ↦ a s])$ 表示。

== 第一个程序：交换两个变量

让我们用霍尔逻辑验证第一个程序：一个三行程序，使用 `t` 作为临时存储来交换变量 `a` 和 `b` 的值。程序定义如下：

```lean
def SWAP : Stmt :=
  Stmt.assign "t" (fun s ↦ s "a");
  Stmt.assign "a" (fun s ↦ s "b");
  Stmt.assign "b" (fun s ↦ s "t")
```

正确性陈述如下：

```lean
theorem SWAP_correct (a0 b0 : ℕ) :
    {* fun s ↦ s "a" = a0 ∧ s "b" = b0 *}
    (SWAP)
    {* fun s ↦ s "a" = b0 ∧ s "b" = a0 *}
```

逻辑变量 $a_0$ 和 $b_0$ “冻结”程序变量 $a$ 和 $b$ 的初始值，以便我们能在后置条件中引用它们。毕竟，用 $fun s ↦ s "a" = s "b" and s "b" = s "a"$ 作为后置条件毫无意义。

正确性证明如下：

```lean
  by
    apply PartialHoare.seq_intro'
    apply PartialHoare.seq_intro'
    apply PartialHoare.assign_intro
    apply PartialHoare.assign_intro
    apply PartialHoare.assign_intro'
    aesop
```

顺序组合和赋值规则的应用由程序的语法引导。程序中有两个顺序组合和三个赋值，因此调用了相应规则同样多次。我们最终得到一个美学上很成问题的子目标：

$ ⊢ forall s : "State", s "a" = a_0 and s "b" = b_0 -> \
  quad s["t" ↦ s "a"]["a" ↦ s["t" ↦ s "a"] "b"]["b" ↦ s["t" ↦ s "a"]["a" ↦ s["t" ↦ s "a"] "b"] "t"] "a" = b_0 \
  quad and s["t" ↦ s "a"]["a" ↦ s["t" ↦ s "a"] "b"]["b" ↦ s["t" ↦ s "a"]["a" ↦ s["t" ↦ s "a"] "b"] "t"] "b" = a_0 $

幸好，`simp [*] at *` 可以大幅化简该子目标，而 `aesop` 甚至可以完全自动地证明它。

== 第二个程序：两个数相加

第二个例子仅使用这些基本操作来计算 $m + n$，把结果留在 $m$ 中：$k + 1$、$k - 1$ 和 $k != 0$（对任意 $k$）：

```lean
def ADD : Stmt :=
  Stmt.whileDo (fun s ↦ s "n" ≠ 0)
    (Stmt.assign "n" (fun s ↦ s "n" - 1);
     Stmt.assign "m" (fun s ↦ s "m" + 1))
```

由于存在 while 循环，证明更复杂：

```lean
theorem ADD_correct (n0 m0 : ℕ) :
    {* fun s ↦ s "n" = n0 ∧ s "m" = m0 *}
    (ADD)
    {* fun s ↦ s "n" = 0 ∧ s "m" = n0 + m0 *} :=
  PartialHoare.while_intro' (fun s ↦ s "n" + s "m" = n0 + m0)
    (by
       apply PartialHoare.seq_intro'
       · apply PartialHoare.assign_intro
       · apply PartialHoare.assign_intro'
         aesop)
    (by aesop)
    (by aesop)
```

第一步是带循环不变量应用推导出的 while 规则。我们的不变量是：程序变量 `n` 和 `m` 的和必须等于期望的数学结果 $n_0 + m_0$，其中 $n_0$ 和 $m_0$ 对应于 `n` 和 `m` 的初始值，如前置条件所要求。

我们是如何想出这个不变量的？即使对简单的循环，找到合适的不变量也可能具有挑战性。困难在于不变量必须：

+ 在进入循环时为真；
+ 如果迭代前为真，则在每次迭代后仍为真；
+ 足够强以蕴涵期望的循环后置条件。

像 $"True"$ 这样的不变量满足要求 1 和 2，但通常不满足 3。类似地，$"False"$ 满足要求 2 和 3，但不满足 1。在实践中，不变量往往形如

$ "已完成的工作" + "剩余的工作" = "期望结果" $

其中 $+$ 表示某个合适的运算符（不一定是加法）。进入循环时，“已完成的工作”通常是 $0$（或某个其他合适的“零”值），不变量变为

$ "剩余的工作" = "期望结果" $

这个方程必须能在循环开始时证明——要么从前一条语句的后置条件，要么在没有前一条语句时从整个程序的期望前置条件证明。退出循环时，“剩余的工作”应为 $0$（或类似变体），不变量变为

$ "已完成的工作" = "期望结果" $

通常，“已完成的工作”采取我们累积结果的变量的形式，而“剩余的工作”类似于期望结果，但依赖于循环内值会改变的程序变量，并计入已完成的工作。

对于 ADD 程序的循环，“已完成的工作”是 $m$，“剩余的工作”是 $n$，期望结果是 $n_0 + m_0$。进入循环时，不变量 $m + n = n_0 + m_0$ 成立，因为此时 $m = m_0$ 且 $n = n_0$。（不寻常的是，本例子中“已完成的工作”不是 $0$，因为我们把输入 $m$ 复用为累加器作为一种优化。）退出循环时，我们有 $n = 0$，所以不变量变为 $m = n_0 + m_0$。我们可以从 $m$ 取回结果。

`while_intro'` 定理直接用作证明项。它产生三个子目标。由期望前置条件蕴涵不变量以及不变量蕴涵期望后置条件的证明是平凡的：它们由一次 `aesop` 调用组成。唯一非平凡的子目标是执行循环体保持不变量这一条件。

对这个例子，霍尔逻辑确实有帮助。直接对大步语义推理会不方便，因为我们需要归纳来对 while 循环推理。用霍尔逻辑，这个归纳在 `while_intro` 规则的证明中一次性地完成了。

== 验证条件生成器

*验证条件生成器*（VCG）是应用霍尔逻辑规则、产生必须手动证明的验证条件的程序。我们可以把它们看作处理霍尔逻辑官僚事务的机械公务员。作为用户，我们必须在程序中以注解形式提供足够强的循环不变量。数百个程序验证工具基于这些原理。

VCG 通常从后置条件反向工作，使用反向规则——即以后置条件为任意 $Q$ 陈述的规则。这很有效，因为霍尔逻辑的核心规则——赋值规则——就是反向的。

我们可以用 Lean 的元编程框架定义一个简单的 VCG。首先，我们引入一个常量 `Stmt.invWhileDo`，它除了携带循环条件 $B$ 和循环体 $S$ 之外，还携带用户提供的不变量 $I$：

```lean
def Stmt.invWhileDo (I B : State → Prop) (S : Stmt) : Stmt :=
  Stmt.whileDo B S
```

我们为该构造提供两条霍尔规则：一条反向规则和一条双向规则。两者都依据双向的 `while_intro'` 规则证明：

```lean
theorem invWhile_intro {B I Q S}
      (hS : {* fun s ↦ I s ∧ B s *} (S) {* I *})
      (hQ : ∀s, ¬ B s → I s → Q s) :
    {* I *} (Stmt.invWhileDo I B S) {* Q *} :=
  while_intro' I hS (by aesop) hQ

theorem invWhile_intro' {B I P Q S}
      (hS : {* fun s ↦ I s ∧ B s *} (S) {* I *})
      (hP : ∀s, P s → I s) (hQ : ∀s, ¬ B s → I s → Q s) :
    {* P *} (Stmt.invWhileDo I B S) {* Q *} :=
  while_intro' I hS hP hQ
```

上述规则只是把不变量注解用作它们的不变量。使用该框架时，我们必须小心地为所有 while 循环标注合适的不变量。如果指定了错误的不变量，就会面对不可证的子目标，表明我们必须修改不变量。

VCG 的代码相当简洁：

```lean
def matchPartialHoare : Expr → Option (Expr × Expr × Expr)
  | (Expr.app (Expr.app (Expr.app
       (Expr.const ``PartialHoare _) P) S) Q) =>
    Option.some (P, S, Q)
  | _ =>
    Option.none

partial def vcg : TacticM Unit :=
  do
     let goals ← getUnsolvedGoals
     if goals.length != 0 then
       let target ← getMainTarget
       match matchPartialHoare target with
       | Option.none           => return
       | Option.some (P, S, Q) =>
         if Expr.isAppOfArity S ``Stmt.skip 0 then
           if Expr.isMVar P then
             applyConstant ``PartialHoare.skip_intro
           else
             applyConstant ``PartialHoare.skip_intro'
         else if Expr.isAppOfArity S ``Stmt.assign 2 then
           if Expr.isMVar P then
             applyConstant ``PartialHoare.assign_intro
           else
             applyConstant ``PartialHoare.assign_intro'
         else if Expr.isAppOfArity S ``Stmt.seq 2 then
           andThenOnSubgoals
             (applyConstant ``PartialHoare.seq_intro') vcg
         else if Expr.isAppOfArity S ``Stmt.ifThenElse 3 then
           andThenOnSubgoals
             (applyConstant ``PartialHoare.if_intro) vcg
         else if Expr.isAppOfArity S ``Stmt.invWhileDo 3 then
           if Expr.isMVar P then
             andThenOnSubgoals
                (applyConstant ``PartialHoare.invWhile_intro) vcg
           else
             andThenOnSubgoals
                (applyConstant ``PartialHoare.invWhile_intro')
                vcg
         else
           failure

elab "vcg" : tactic =>
  vcg
```

VCG 提取第一个目标的目标并检查它。如果是霍尔三元组，VCG 检查其前置条件 $P$ 和语句 $S$。如果前置条件是元变量（例如 $?P$），VCG 在存在反向规则时应用反向规则（通过我们在第 8.7 节定义的 `applyConstant` 函数），因为这会实例化元变量。否则使用双向规则，以前置条件为任意变量，可与目标的前置条件匹配。对于 while 循环，我们只考虑使用 `Stmt.invWhileDo` 的程序，因为一般无法以编程方式猜出不变量。

对于复合语句，VCG 对所有新出现的子目标递归调用自己（通过我们在第 8.7 节定义的 `andThenOnSubgoals` 函数）。

== 再次审视第二个程序：两个数相加

使用验证条件生成器，我们可以重新审视上面给出的 ADD 程序正确性证明：

```lean
theorem ADD_correct_vcg (n0 m0 : ℕ) :
    {* fun s ↦ s "n" = n0 ∧ s "m" = m0 *}
    (ADD)
    {* fun s ↦ s "n" = 0 ∧ s "m" = n0 + m0 *} :=
  show {* fun s ↦ s "n" = n0 ∧ s "m" = m0 *}
     (Stmt.invWhileDo (fun s ↦ s "n" + s "m" = n0 + m0)
        (fun s ↦ s "n" ≠ 0)
        (Stmt.assign "n" (fun s ↦ s "n" - 1);
          Stmt.assign "m" (fun s ↦ s "m" + 1)))
     {* fun s ↦ s "n" = 0 ∧ s "m" = n0 + m0 *} from
  by
    vcg <;>
      aesop
```

首先，我们用 `show` 给 while 循环标注不变量。回忆 `show` 命令以计算等价的方式重述目标。这里，我们利用这个设施把 `Stmt.whileDo` 替换为 `Stmt.invWhileDo`，后者按定义等于 `Stmt.whileDo`。程序及其前置和后置条件在其他方面与定理陈述相同。

我们调用 `vcg` 作为第一个证明步骤。这会应用所有必要的霍尔规则，并给我们留下一些子目标，`aesop` 可以轻松处理它们。

== 全正确性的霍尔三元组

到目前为止，本章的重点是部分正确性。当我们陈述霍尔三元组 ${P} S {Q}$ 时，我们声称如果程序 $S$ 终止，则最终状态满足 $Q$，但对 $S$ 不终止时什么也没说。特别是，我们可以为发散程序 `while True do skip` 证明任何后置条件。诚然这太宽松了：如果考试要求你编写排序算法，你当然不应给出 `while True do skip` 作为答案。

*全正确性*（total correctness）是一个更强的概念，它除了部分正确性之外，还断言程序正常终止。我们首先关注部分正确性，因为它更简单，而且它本来就是全正确性的必要组成部分。

全正确性的霍尔三元组形式为 $[P] S [Q]$，预期含义如下：

#quote(block: true)[
  如果前置条件 $P$ 在 $S$ 执行前成立，则执行正常终止，且后置条件 $Q$ 在最终状态中成立。
]

对于确定性程序，这可以等价地表达如下：

#quote(block: true)[
  如果前置条件 $P$ 在 $S$ 执行前成立，则存在一个状态使得执行正常终止，且后置条件 $Q$ 在该状态中成立。
]

下面是一个有效的霍尔三元组例子：

$ [i <= 10] op("while") i < 10 op("do") i := i + 1 [i = 10] $

对于 WHILE 语言，部分正确性与全正确性的区别只涉及 while 循环（以及包含它们的程序）。while 的霍尔规则现在必须用*变体*（variant）$v$ 标注——一个每迭代一次减少一个或多个的自然数：

#hrule("While-Var", $[P and B and v = v_0] S [P and v < v_0]$, $[P] op("while") B op("do") S [P and ¬B]$, none)

这里，$v_0$ 是一个冻结 $v$ 初始值的逻辑变量，其作用域是整个前提；而 $v$ 是一个数学变量（像 $P$、$B$、$S$ 一样）。对于上面的例子，我们可以取 $10 - i$ 作为变体（或 $50 - i$ 或 $1024 - i * i$）。

考虑对应于 $n$ 次循环迭代的执行 $s_0, s_1, dots, s_(n-1), s_n$，如第 10.2 节。以下条件将成立：

$ P s_0 quad quad P s_1 and B s_1 quad quad dots quad quad P s_(n-1) and B s_(n-1) quad quad P s_n and ¬ B s_n $
$ v s_0 > v s_1 > dots > v s_(n-1) > v s_n $

全正确性霍尔三元组的理论在本章的练习单中展开。
