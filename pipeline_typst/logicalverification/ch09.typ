#import "style.typ": *

= 操作语义

本章以及接下来两章中，我们将看到如何使用 Lean 规定编程语言的语法和语义，证明语义的性质，以及对具体程序进行推理。

本章深受 *Concrete Semantics: With Isabelle/HOL* [23] 第 7 章启发。

== 形式语义

形式语义使我们能够规定并推理一门编程语言以及用该语言编写的单个程序。它可以成为经过验证的编译器、解释器、验证器、静态分析器、类型检查器等的基础。没有形式证明，这些工具几乎总是不正确的。

考虑 WebAssembly，一种用于网页浏览器的新式类汇编语言，设计为编译 C++、Rust 等高级语言的可移植目标。研究人员 Conrad Watt [27] 使用 Isabelle/HOL 证明助手形式化了它的语义和类型系统。他发现了很多问题（斜体为原文所加）：

#quote(block: true)[
  我们为 WebAssembly 语言的核心执行语义和类型系统构造了完整的 Isabelle 机械化。此外，我们为工作组论文中陈述的类型健全性性质构造了机械化证明。为了完成这个证明，官方 WebAssembly 规范中的若干缺陷——由我们的证明和建模工作所揭示——需要由规范作者修正。在某些情况下，这些缺陷意味着类型系统原本是不健全的。\
  我们与工作组的成员保持着建设性对话，在规范中加入新特性时对其进行机械化并验证。特别是，WebAssembly 实现与其宿主环境接口的机制在工作组原始论文中没有被形式规定。把我们的机械化扩展到对该特性建模，揭示了 WebAssembly 规范中的一个缺陷，它破坏了类型系统的健全性。
]

Watt 的研究只是众多例子之一。证明助手广泛用于编程语言研究。每年在 Principles of Programming Languages（POPL）会议上发表的论文中，有相当大比例是经过形式化的。这是可能的，因为入门所需机制相对较少。证明往往有大量分支，这与计算机很匹配。此外，当我们用更多特性扩展编程语言时，证明助手对于追踪需要修改什么非常方便。

== 一门极简的命令式语言

我们引入 WHILE #footnote[缩写爱好者可能会喜欢这个：Weak Hypothetical Imperative Language Example。] ，一门极简的命令式语言，具有以下语法：

$ S ::= &"skip" &("空操作") \
       | &x := a &("赋值") \
       | &S; S &("顺序组合") \
       | &"if" b "then" S "else" S &("条件语句") \
       | &"while" b "do" S &("while 循环") $

其中 $S$ 表示语句（也称命令或程序），$x$ 表示程序变量，$a$ 表示算术表达式，$b$ 表示布尔表达式。

在我们的语法中，故意没有规定算术表达式和布尔表达式的语法。在 Lean 中，我们有选择：

- 可以使用像第 2.1 节中的 $"AExp"$ 这样的类型，布尔表达式类似。
- 也可以直接规定算术表达式是从状态到数的函数（例如 $"State" -> NN$），布尔表达式是状态上的谓词（例如 $"State" -> "Bool"$ 或 $"State" -> "Prop"$）。$"State"$ 是从程序变量到值的映射。于是 $x + y + 1$ 可以表示为函数 $fun s : "State" ↦ s "x" + s "y" + 1$，$a != b$ 可以表示为谓词 $fun s : "State" ↦ s "a" != s "b"$。

这两个选项对应于*深嵌入*与*浅嵌入*的区别。对某种语法（表达式、公式、程序等）的深嵌入由在证明助手中规定的抽象语法树（例如 $"AExp"$）加上一个语义（例如 `eval`）组成。相反，浅嵌入简单地重用逻辑中相应的机制（例如函数和谓词）。

深嵌入允许我们对程序的语法进行推理。浅嵌入更轻量，因为我们可以直接使用它，无需定义语义。浅嵌入就是它自己的语义。

在第 7 章，我们使用了副作用程序的浅嵌入。这里，我们将使用程序的深嵌入（我们觉得它有趣并想仔细研究）以及算术和布尔表达式的浅嵌入（我们觉得它们不太有趣）。我们的程序 Lean 定义如下：

```lean
inductive Stmt : Type where
  | skip       : Stmt
  | assign     : String → (State → ℕ) → Stmt
  | seq        : Stmt → Stmt → Stmt
  | ifThenElse : (State → Prop) → Stmt → Stmt → Stmt
  | whileDo    : (State → Prop) → Stmt → Stmt
```

中缀语法 `S; T` 缩写 `Stmt.seq S T`。

归纳类型的构造子与 WHILE 语法规则之间的对应应该很清楚。变量用字符串表示。类型 $"State"$ 定义为 `String → ℕ`，即从变量名到值的映射。为简单起见，我们的程序变量都是自然数类型，并且所有可能的变量名都存在于状态中并被赋予一个值。

下面这个小编程示例说明了深嵌入的 WHILE 语法（以及它的浅嵌入方面）：

```lean
def sillyLoop : Stmt :=
  Stmt.whileDo (fun s ↦ s "x" > s "y")
    (Stmt.skip;
     Stmt.assign "x" (fun s ↦ s "x" - 1))
```

== 大步语义

操作语义对应于一个理想化的解释器。主要有两种变体：大步语义和小步语义。我们首先给 WHILE 语言一个大步语义。

在大步操作语义（也称自然语义）中，判断的形式为 $(S, s) ⇒ t$，具有以下直观解释：

#quote(block: true)[
  从状态 $s$ 出发，执行 $S$ 可能终止于状态 $t$。
]

对于 WHILE 这样的确定性语言，由于程序总是只有一个结果，“可能终止”的意思与“必定终止”或“终止”相同。

按照 WHILE 程序的定义，状态 $s$ 是类型为 `String → ℕ` 的函数。一个判断例子如下：

$ (x := x + y; y := 0, [x ↦ 3, y ↦ 5]) ⇒ [x ↦ 8, y ↦ 0] $

我们使用非形式记号 $[x ↦ 3, y ↦ 5]$ 表示函数 $fun v ↦ "if" v = "x" "then" 3 "else if" v = "y" "then" 5 "else" 0$，$[x ↦ 8, y ↦ 0]$ 类似。直观上，该判断成立。

规定这种语义的传统方式是通过一个推导规则形式系统，风格与第 1.3 节和第 4.6 节给出的类型规则相似。大步语义判断的推导规则如下。这些规则可以看作 WHILE 程序的理想化解释器。

#let bigrule(num, prem, concl, side) = block(
  width: 100%, above: 6pt, below: 6pt, breakable: false,
)[
  #grid(
    columns: (1fr, 5.2em), column-gutter: 4pt,
    align: (center + bottom, right + bottom),
    [
      #if prem != none { $#prem$; v(2pt) }
      #line(length: 78%)
      #v(2pt)
      $#concl$
    ],
    text(size: 9pt)[#num#if side != none [\（#side）]]
  )
]
#set par(first-line-indent: 0em)

#bigrule("Skip", none, $(op("skip"), s) ⇒ s$, none)
#bigrule("Assign", none, $(x := a, s) ⇒ s[x ↦ a s]$, none)
#bigrule("Seq", $(S, s) ⇒ t quad quad (T, t) ⇒ u$, $(S; T, s) ⇒ u$, none)
#bigrule("If-True", $(S, s) ⇒ t$, $("if" b "then" S "else" T, s) ⇒ t$, [若 $b s$ 为真])
#bigrule("If-False", $(T, s) ⇒ t$, $("if" b "then" S "else" T, s) ⇒ t$, [若 $b s$ 为假])
#bigrule("While-True", $(S, s) ⇒ t quad quad ("while" b "do" S, t) ⇒ u$, $("while" b "do" S, s) ⇒ u$, [若 $b s$ 为真])
#bigrule("While-False", none, $("while" b "do" S, s) ⇒ s$, [若 $b s$ 为假])

在规则中，$a s$ 表示算术表达式 $a$ 在状态 $s$ 中的值，$b s$ 类似。此外，语法 $s[x ↦ n]$ 表示与 $s$ 相同、只是把变量 $x$ 映射到 $n$ 的状态。形式上：

$ s[x ↦ n] = (fun v ↦ "if" v = x "then" n "else" s v) $

这种语法由 LoVelib 提供。

最复杂的规则无疑是 While-True。直观上，它可以理解如下：

#quote(block: true)[
  假设条件 $b$ 在状态 $s$ 中为真。如果（1）在状态 $s$ 中执行 $S$ 导致状态 $t$，且（2）从状态 $t$ 执行 `while b do S` 导致状态 $u$，那么在状态 $s$ 中执行 `while b do S` 导致状态 $u$。
]

看待 While-True 的另一种方式是把它看作循环展开。如果循环条件为真，`while b do S` 等价于复合语句 `S; while b do S`。While-True 的两个前提对应于 `S; while b do S` 的 Seq 规则实例的两个前提。

作为一个练习，让我们推导上面的例子判断。令 $s := [x ↦ 3, y ↦ 5]$、$t := [x ↦ 8, y ↦ 5]$、$u := [x ↦ 8, y ↦ 0]$。那么我们有

```text
       (x := x + y, s) ⇒ t          (y := 0, t) ⇒ u
       ───────────────────────────────────────────── Seq
              (x := x + y; y := 0, s) ⇒ u
```

推导规则可以直观地理解。考虑 Seq：

#quote(block: true)[
  如果（1）在状态 $s$ 中执行 $S$ 导致状态 $t$，且（2）在状态 $t$ 中执行 $T$ 导致状态 $u$，那么在状态 $s$ 中执行顺序组合 $S; T$ 导致状态 $u$。
]

条件（1）和（2）对应于 Seq 的两个前提。

在 Lean 中，大步语义判断由一个归纳谓词表示，其引入规则紧密遵循上面的推导规则：

```lean
inductive BigStep : Stmt × State → State → Prop where
  | skip (s) :
    BigStep (Stmt.skip, s) s
  | assign (x a s) :
    BigStep (Stmt.assign x a, s) (s[x ↦ a s])
  | seq (S T s t u) (hS : BigStep (S, s) t)
      (hT : BigStep (T, t) u) :
    BigStep (S; T, s) u
  | if_true (B S T s t) (hcond : B s)
      (hbody : BigStep (S, s) t) :
    BigStep (Stmt.ifThenElse B S T, s) t
  | if_false (B S T s t) (hcond : ¬ B s)
      (hbody : BigStep (T, s) t) :
    BigStep (Stmt.ifThenElse B S T, s) t
  | while_true (B S s t u) (hcond : B s)
      (hbody : BigStep (S, s) t)
      (hrest : BigStep (Stmt.whileDo B S, t) u) :
    BigStep (Stmt.whileDo B S, s) u
  | while_false (B S s) (hcond : ¬ B s) :
    BigStep (Stmt.whileDo B S, s) s
```

使用归纳谓词而不是递归函数，使我们能够处理不终止（发散的 `while`），以及对于比 WHILE 更丰富的语言处理非确定性。它还可以说提供了更漂亮的语法，更接近科学文献中传统使用的判断规则。如果我们尝试递归定义，如

```lean
def eval : Stmt → State → State
  | Stmt.skip,             s => s
  | Stmt.assign x a,       s => s[x ↦ a s]
  | Stmt.ifThenElse b S T, s =>
    if b s then eval S s else eval T s
  | S; T,                  s => eval T (eval S s)
  | Stmt.whileDo b S,      s =>
    if b s then eval (Stmt.whileDo b S) (eval S s) else s
```

就会面临 $"Stmt.whileDo"$ 分支不终止的问题。确实，由于程序 `Stmt.whileDo (fun _ ↦ True) Stmt.skip` 永远循环，尝试用 `eval` 求值它将永不返回。

有了大步语义，我们可以对具体程序（如第 9.2 节定义的那个）进行推理，并证明如下定理：

```lean
theorem sillyLoop_from_1_BigStep :
    (sillyLoop, (fun _ ↦ 0)["x" ↦ 1]) ⇒ (fun _ ↦ 0) :=
  by
     rw [sillyLoop]
     apply BigStep.while_true
     · simp
     · apply BigStep.seq
       · apply BigStep.skip
       · apply BigStep.assign
     · simp
       apply BigStep.while_false
       simp
```

== 大步语义的性质

大步语义使我们能够对具体程序进行推理，证明联系最终状态与初始状态的定理。也许同样重要的是，它使我们能够证明编程语言的性质，如确定性和不终止性。

我们从确定性开始。它看起来可能是一个平凡的性质，但很容易把规则打错而得到非确定性。例如，在赋值规则中，如果我们误写为 `BigStep (Stmt.assign x a, s) (s[y ↦ a s])`，用 $y$ 而不是 $x$，就会突然能用这条规则随意修改任何变量 $y$。换句话说，程序的一次执行可能随机修改任何变量。所以让我们验证 WHILE 语言确实是确定性的：

```lean
theorem BigStep_deterministic {Ss l r} (hl : Ss ⇒ l)
      (hr : Ss ⇒ r) :
    l = r
```

Lean 证明在本章的演示文件中。由于技术原因，对偶 $(S, s)$ 用单个变量 `Ss` 表示。我们满足于一个非形式证明草稿：

#quote(block: true)[
  证明是对 $(S, s) ⇒ l$ 的规则归纳。\
  情形 Skip：要有 $(op("skip"), s) ⇒ l$，我们需要 $l = s$。类似地，对 $(op("skip"), s) ⇒ r$ 做情况分析得到 $r = s$。因此 $l = r$。\
  情形 Assign：类似于 Skip。\
  情形 Seq：我们有假设 $(S, s) ⇒ t$、$(T, t) ⇒ l$、$(S, s) ⇒ t'$、$(T, t') ⇒ r$，以及归纳假设 $forall r, (S, s) ⇒ r -> t = r$ 和 $forall r, (T, t) ⇒ r -> l = r$。由第一个归纳假设与 $(S, s) ⇒ t'$，推出 $t = t'$。由第二个归纳假设与 $(T, t') ⇒ r$，推出 $l = r$。\
  情形 If-True：由于 $b s$ 为真，$(op("if") b op("then") S op("else") T, s) ⇒ r$ 只能由 If-True 推出，因此 $(S, s) ⇒ r$。归纳假设是 $forall r, (S, s) ⇒ r -> l = r$。把 $(S, s) ⇒ r$ 应用于它得到 $l = r$。\
  情形 If-False：类似于 If-True。\
  情形 While-True：类似于 Seq。\
  情形 While-False：类似于 Skip。　□
]

鉴于 WHILE 语言是确定性的，对于大步语义，终止性将意味着以下内容：

```lean
theorem BigStep_terminates {S s} :
    ∃t, (S, s) ⇒ t
```

该性质意味着对每个语句 $S$ 和状态 $s$，存在状态 $t$ 使得从 $s$ 开始执行 $S$ 可能终止于 $t$。由于 WHILE 是确定性的，“可能终止”的意思与“必定终止”相同。然而，该性质并不成立。

在对归纳谓词进行推理时，使用反演规则常常很方便（第 6.5 节）。因此，我们证明以下规则：

```lean
@[simp] theorem BigStep_skip_Iff {s t} :
    (Stmt.skip, s) ⇒ t ↔ t = s

@[simp] theorem BigStep_assign_Iff {x a s t} :
    (Stmt.assign x a, s) ⇒ t ↔ t = s[x ↦ a s]

@[simp] theorem BigStep_seq_Iff {S T s u} :
    (S; T, s) ⇒ u ↔ (∃t, (S, s) ⇒ t ∧ (T, t) ⇒ u)

@[simp] theorem BigStep_if_Iff {B S T s t} :
    (Stmt.ifThenElse B S T, s) ⇒ t ↔
    (B s ∧ (S, s) ⇒ t) ∨ (¬ B s ∧ (T, s) ⇒ t)

theorem BigStep_while_Iff {B S s u} :
    (Stmt.whileDo B S, s) ⇒ u ↔
    (B s ∧ ∃t, (S, s) ⇒ t ∧ (Stmt.whileDo B S, t) ⇒ u)
    ∨ (¬ B s ∧ u = s)

@[simp] theorem BigStep_while_true_Iff {B S s u}
      (hcond : B s) :
    (Stmt.whileDo B S, s) ⇒ u ↔
    (∃t, (S, s) ⇒ t ∧ (Stmt.whileDo B S, t) ⇒ u)

@[simp] theorem BigStep_while_false_Iff {B S s t}
      (hcond : ¬ B s) :
    (Stmt.whileDo B S, s) ⇒ t ↔ t = s
```

我们把规则加入 simp 集，除了 `BigStep_while_Iff`，它会使 `simp` 循环。

== 小步语义

大步语义的一个局限是它不让我们对中间状态进行推理。从判断 $(S, s) ⇒ t$ 中，我们只能看到初始状态 $s$ 和最终状态 $t$。这太粗粒度了，无法对多线程程序进行推理，因为多个进程可能与彼此的中间状态交互。此外，对于非确定性语言，大步语义没有表达终止性的一般方式：判断表示一种可能性（在状态 $s$ 中执行 $S$ 可能得到状态 $t$），而不是必然性。

小步操作语义提供了更精细的视图。转移谓词 $⇒$ 的类型为 `Stmt × State → Stmt × State → Prop`。直观上，$(S, s) ⇒ (T, t)$ 意味着在状态 $s$ 中执行程序 $S$ 的一步后，留下程序 $T$ 在状态 $t$ 中待执行。如果没有剩下要执行的东西，我们就放 `skip`。

一次执行是一个由“小”步组成的有限或无限链 $(S_0, s_0) ⇒ (S_1, s_1) ⇒ dots$。对偶 $(S, s)$ 称为*配置*（configuration）；如果对任何 $(T, t)$，都不存在形如 $(S, s) ⇒ (T, t)$ 的转移，则称它是*最终的*。下面是一次执行：

$ (x := x + y; y := 0, [x ↦ 3, y ↦ 5]) $
$ ⇒ (op("skip"); y := 0, [x ↦ 8, y ↦ 5]) $
$ ⇒ (y := 0, [x ↦ 8, y ↦ 5]) $
$ ⇒ (op("skip"), [x ↦ 8, y ↦ 0]) $

如果我们借用计算机处理器的类比，配置 $(S, s)$ 的 $S$ 分量可以看作程序计数器，它指明接下来应该执行哪些指令。程序一步一步的执行类似于在调试器中运行程序并每一步都设断点。

有效的小步判断由推导规则给出：

#bigrule("Assign", none, $(x := a, s) ⇒ (op("skip"), s[x ↦ a s])$, none)
#bigrule("Seq-Step", $(S, s) ⇒ (S', s')$, $(S; T, s) ⇒ (S'; T, s')$, none)
#bigrule("Seq-Skip", none, $(op("skip"); T, s) ⇒ (T, s)$, none)
#bigrule("If-True", none, $(op("if") b op("then") S op("else") T, s) ⇒ (S, s)$, [若 $b s$ 为真])
#bigrule("If-False", none, $(op("if") b op("then") S op("else") T, s) ⇒ (T, s)$, [若 $b s$ 为假])
#bigrule("While", none, $(op("while") b op("do") S, s) ⇒ (op("if") b op("then") (S; op("while") b op("do") S) op("else") op("skip"), s)$, none)

这些规则让人想起第 6.1.2 节的网球比赛转移系统。那些规则也指定了小步：从 $0$–$0$ 到 $15$–$0$，到 $15$–$15$，等等。

与大步语义不同，在小步语义中没有 `skip` 的规则。这是因为形如 $(op("skip"), s)$ 的配置被认为是最终的；`skip` 被理解为执行是平凡的语句。通过检查规则，我们可以让自己相信配置是最终的当且仅当它的第一个分量是 `skip`。

有两条规则涉及顺序组合 $S; T$。第一条规则在执行 $S$ 能取得进展时适用。但如果 $S$ 是 `skip`，就无法取得进展，此时第二条规则适用。

`if` 的规则检查条件 $b$，根据其真值把 `then` 分支或 `else` 分支作为剩余要执行的计算。

对于 `while` 循环，有一条无条件的规则展开循环的一次迭代，引入一个 `if` 语句。然后由 If-True 和 If-False 规则处理这个 `if`。在 If-True 情形中，我们最终又回到 `while` 循环。对于无限循环，这可以永远持续下去。

在 Lean 中，小步语义规定如下：

```lean
inductive SmallStep : Stmt × State → Stmt × State → Prop
   where
  | assign (x a s) :
    SmallStep (Stmt.assign x a, s) (Stmt.skip, s[x ↦ a s])
  | seq_step (S S' T s s') (hS : SmallStep (S, s) (S', s')) :
    SmallStep (S; T, s) (S'; T, s')
  | seq_skip (T s) :
    SmallStep (Stmt.skip; T, s) (T, s)
  | if_true (B S T s) (hcond : B s) :
    SmallStep (Stmt.ifThenElse B S T, s) (S, s)
  | if_false (B S T s) (hcond : ¬ B s) :
    SmallStep (Stmt.ifThenElse B S T, s) (T, s)
  | whileDo (B S s) :
    SmallStep (Stmt.whileDo B S, s)
      (Stmt.ifThenElse B (S; Stmt.whileDo B S) Stmt.skip, s)
```

基于小步语义，我们可以如下定义大步语义：

$ (S, s) ⇒ t quad "当且仅当" quad (S, s) ⇒^* (op("skip"), t) $

其中 $p^*$ 表示二元谓词 $p$ 的自反传递闭包（RTC）。或者，如果我们已经定义了大步语义，可以证明上述等价性定理来验证我们的定义。

小步语义的主要缺点是现在有两个谓词 $⇒$ 和 $⇒^*$，推导规则和证明往往比大步时更复杂。这在下面的例子中清晰可见，其中我们需要为每个小步应用一次定理

$ "RTC.head" : ?R ?a ?b -> "RTC" ?R ?b ?c -> "RTC" ?R ?a ?c $

```lean
theorem sillyLoop_from_1_SmallStep :
     (sillyLoop, (fun _ ↦ 0)["x" ↦ 1]) ⇒*
     (Stmt.skip, (fun _ ↦ 0)) :=
  by
     rw [sillyLoop]
     apply RTC.head
     · apply SmallStep.whileDo
     · apply RTC.head
       · apply SmallStep.if_true
         aesop
       · apply RTC.head
         · apply SmallStep.seq_step
           apply SmallStep.seq_skip
         · apply RTC.head
           · apply SmallStep.seq_step
             apply SmallStep.assign
           · apply RTC.head
             · apply SmallStep.seq_skip
             · apply RTC.head
               · apply SmallStep.whileDo
               · apply RTC.head
                 · apply SmallStep.if_false
                    simp
                 · simp
                    apply RTC.refl
```

== 小步语义的性质

我们可以证明配置 $(S, s)$ 是最终的当且仅当 $S = op("skip")$。这样做确保我们没有遗漏任何推导规则，因此小步语义不会卡住。定理陈述如下：

```lean
theorem SmallStep_final (S s) :
    (¬ ∃T t, (S, s) ⇒ (T, t)) ↔ S = Stmt.skip
```

证明是对 $S$ 的结构归纳。

与大步语义一样，小步语义也是确定性的：

```lean
theorem SmallStep_deterministic {Ss Ll Rr}
      (hl : Ss ⇒ Ll) (hr : Ss ⇒ Rr) :
    Ll = Rr
```

证明是对 `hl` 或 `hr` 的规则归纳。

对于小步语义，如果从配置 $(S_0, s_0)$ 开始的所有执行都是有限的：$(S_0, s_0) ⇒ (S_1, s_1) ⇒ dots ⇒ (S_n, s_n)$，则称它*终止*。如果存在无限链 $(S_0, s_0) ⇒ (S_1, s_1) ⇒ dots$，则称它*不终止*。整个编程语言终止当且仅当它的所有配置终止。很容易证明 WHILE 语言是不终止的，取 $S_0 := op("Stmt.whileDo") (fun _ ↦ "True") op("Stmt.skip")$。对任何 $s_0$，我们有

$ (S_0, s_0) ⇒ (S_0, s_0) ⇒ (S_0, s_0) ⇒ dots $

我们可以定义关于小步语义的反演规则，例如：

```lean
theorem SmallStep_skip {S s t} :
    ¬ ((Stmt.skip, s) ⇒ (S, t))

@[simp] theorem SmallStep_seq_Iff {S T s Ut} :
    (S; T, s) ⇒ Ut ↔
    (∃S' t, (S, s) ⇒ (S', t) ∧ Ut = (S'; T, t))
    ∨ (S = Stmt.skip ∧ Ut = (T, s))

@[simp] theorem SmallStep_if_Iff {B S T s Us} :
    (Stmt.ifThenElse B S T, s) ⇒ Us ↔
    (B s ∧ Us = (S, s)) ∨ (¬ B s ∧ Us = (T, s))
```

一个更基本的结果是大步语义与小步语义之间的等价性：

```lean
theorem BigStep_Iff_RTC_SmallStep {Ss t} :
    Ss ⇒ t ↔ Ss ⇒* (Stmt.skip, t)
```

回忆 $⇒^*$ 表示小步谓词 $⇒$ 的自反传递闭包。该定理的证明超出本课程范围。请参考 *Concrete Semantics: With Isabelle/HOL* [23] 第 7 章或本章的演示文件。
