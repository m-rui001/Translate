#import "style.typ": *

= 元编程

像大多数证明助手一样，Lean 可以用自定义策略和其他功能来扩展。编程 Lean 本身而不仅仅是使用它，称为*元编程*（metaprogramming）。Lean 的元编程框架大多使用与 Lean 输入语言相同的概念和语法，因此我们不需要学习一种不同的语言来编程 Lean。单子用于访问 Lean 的状态。

以归纳类型呈现的抽象语法树反映了内部数据结构。证明助手的内部通过 Lean 函数暴露出来，我们可以用这些函数访问当前目标、合一化项、查询和修改全局语境，以及设置属性（例如 `@[simp]`）。

下面是元编程的一些示例应用：

- 目标变换（例如应用安全引入规则、把目标化为否定范式）；
- 启发式证明搜索（例如带回溯地应用不安全引入规则）；
- 判定过程（例如用于线性算术、命题逻辑）；
- 定义生成器（例如用于归纳类型的 Haskell 风格 deriving）；
- 顾问工具（例如定理查找器、反例生成器）；
- 导出器（例如文档生成器）；
- 临时证明自动化（避免样板代码或重复）。

正如数学家和 Lean 用户 Kevin Buzzard 所写： #footnote[https://xenaproject.wordpress.com/2020/02/09/lean-is-better-for-proper-maths-than-all-the-other-theorem-provers/]

#quote(block: true)[
  如果你发现自己在“刷”（用一个电子游戏的词），一遍又一遍地做同样的事情，因为你需要这样才能取得进展，那么你可以试着说服一位计算机科学家写一个策略来替你完成（或者，如果你足够勇敢去写元 Lean 代码，甚至自己写一个策略）。
]

== 策略组合子

首先是一些术语：如果一个策略的应用产生错误，它就*失败*；否则它*成功*。策略成功的一种方式是完全证明目标；另一种是产生替换当前目标的新子目标。有些策略通过什么也不做而成功。

当编写自己的策略时，我们经常需要对若干目标重复某些动作，或者在某个策略失败时恢复。策略组合子在这种情况下有帮助。最有用的策略组合子之一是 `repeat'` 策略。它在所有目标上反复调用某个策略，然后在出现的子目标上，再在出现的子子目标上，依此类推，直到该策略在所有可用目标上都失败。下面是涉及第 6 章介绍的 $"Even"$ 谓词的 `repeat'` 例子：

```lean
theorem repeat'_example :
     Even 4 ∧ Even 7 ∧ Even 3 ∧ Even 0 :=
  by
     repeat' apply And.intro
     repeat' apply Even.add_two
```

在第一行 `repeat'` 之后，证明状态由四个目标组成：

$ ⊢ "Even" 4 quad quad ⊢ "Even" 7 quad quad ⊢ "Even" 3 quad quad ⊢ "Even" 0 $

注意所有合取都不见了。第二个 `repeat'` 反复应用定理 `Even.add_two : ∀k, Even k → Even (k + 2)`，给我们留下这些目标：

$ ⊢ "Even" 0 quad quad ⊢ "Even" 1 quad quad ⊢ "Even" 1 quad quad ⊢ "Even" 0 $

第一个和最后一个目标很烦人，因为它们对应于定理 $"Even.zero"$。我们可以通过每当应用 $"Even.add_two"$ 失败时尝试应用 $"Even.zero"$ 来证明它们。这如下实现：

```lean
theorem repeat'_first_example :
     Even 4 ∧ Even 7 ∧ Even 3 ∧ Even 0 :=
  by
     repeat' apply And.intro
     repeat'
       first
       | apply Even.add_two
       | apply Even.zero
```

策略组合子 `first | tactic₁ | ... | tacticₙ` 首先尝试执行其第一个参数 `tactic₁`。如果失败，就尝试 `tactic₂`，依此类推。如果所有指定的策略都失败，整个组合子失败。在上面的例子中，我们剩下两个不可证的目标：

$ ⊢ "Even" 1 quad quad ⊢ "Even" 1 $

下一个组合子 `all_goals tactic` 对每个目标恰好调用一次某个策略。该组合子只在策略对所有目标都成功时才成功。在下面的例子中它失败，因为 $"Even.add_two"$ 不能应用于目标 $⊢ "Even" 0$：

```lean
theorem all_goals_example :
     Even 4 ∧ Even 7 ∧ Even 3 ∧ Even 0 :=
  by
     repeat' apply And.intro
     all_goals apply Even.add_two  -- fails
```

要忽略策略的失败，我们可以把它包在 `try` 组合子中：

```lean
theorem all_goals_try_example :
     Even 4 ∧ Even 7 ∧ Even 3 ∧ Even 0 :=
  by
     repeat' apply And.intro
     all_goals try apply Even.add_two
```

得到的状态是

$ ⊢ "Even" 2 quad quad ⊢ "Even" 5 quad quad ⊢ "Even" 1 quad quad ⊢ "Even" 0 $

构造 `try tactic` 等价于 `first | tactic | skip`，其中 `skip` 是一个不做任何事就成功的策略。因此 `try tactic` 总是成功。一个相关的策略是 `done`：如果没有剩余目标就成功，否则失败。

另一个变体是 `any_goals` 策略组合子。它尝试对每个目标调用一次策略，但与 `all_goals` 不同，只要策略在任意一个目标上成功它就成功。例子

```lean
theorem any_goals_example :
     Even 4 ∧ Even 7 ∧ Even 3 ∧ Even 0 :=
  by
     repeat' apply And.intro
     any_goals apply Even.add_two
```

得到状态

$ ⊢ "Even" 2 quad quad ⊢ "Even" 5 quad quad ⊢ "Even" 1 quad quad ⊢ "Even" 0 $

这与前一个例子的状态相同。一般而言，区别在于 `any_goals tactic` 可能失败，而 `all_goals try tactic` 总是成功。

有时，除非能完全证明一个目标，否则我们想让它保持原样。组合子 `solve | tactic₁ | ... | tacticₙ` 首先尝试执行其第一个参数 `tactic₁`。如果这不能证明目标，就尝试 `tactic₂`，依此类推。如果所有指定的策略都不能证明目标，整个组合子失败。（把这种行为与 `first | tactic₁ | ... | tacticₙ` 比较，后者只要求指定的策略之一成功，不要求证明目标。）考虑这个例子：

```lean
theorem any_goals_solve_repeat_first_example :
     Even 4 ∧ Even 7 ∧ Even 3 ∧ Even 0 :=
  by
     repeat' apply And.intro
     any_goals
       solve
       | repeat'
           first
           | apply Even.add_two
           | apply Even.zero
```

第一个和第四个目标被证明，我们剩下两个不可证的目标，与定理陈述中的它们完全一样：

$ ⊢ "Even" 7 quad quad ⊢ "Even" 3 $

注意 `repeat'` 组合子可能导致无限循环。考虑这个例子：

```lean
theorem repeat'_Not_example :
    ¬ Even 1 :=
  by repeat' apply Not.intro
```

`Not.intro` 规则是 $(?a -> "False") -> ¬ ?a$，所以它应用一次把目标变换为 $⊢ "Even" 1 -> "False"$。因为 $¬ ?a$ 定义为 $?a -> "False"$，该规则再次应用，又产生相同的目标。策略就循环了。

最后，“然后”运算符 `<;>` 可用于连接两个策略。左侧在第一个目标上执行。右侧在每个出现的子目标上执行（但不在原来的第二个目标、第三个目标等上）。因此，我们可以写

```lean
by
  induction n <;>
    aesop
```

而不是更冗长的

```lean
by
     induction n with
     | zero       => aesop
     | succ n' ih => aesop
```

== 宏

让我们做一些实际的元编程，把自定义策略编码为一个宏。这个策略体现了我们在上面 `solve` 例子中硬编码的行为：

```lean
macro "intro_and_even" : tactic =>
  `(tactic|
      (repeat' apply And.intro
       any_goals
         solve
         | repeat'
             first
             | apply Even.add_two
             | apply Even.zero))
```

第一行把 `intro_and_even` 声明为属于 `tactic` 句法类别的宏。在剩下的行中，#raw("`(tactic| tactic)") 构造把指定的策略嵌入宏中。策略本身使用标准语法指定。

一旦定义了自定义策略，我们可以在证明中调用它：

```lean
theorem intro_and_even_example :
     Even 4 ∧ Even 7 ∧ Even 3 ∧ Even 0 :=
  by
     intro_and_even
```

这产生子目标

$ ⊢ "Even" 7 quad quad ⊢ "Even" 3 $

== 元编程单子

宏是一种可用于编程简单证明自动化的机制。然而，对于大多数元编程任务，我们需要使用元编程单子 `MetaM` 和 `TacticM`。

`MetaM` 结合了几种单子的属性：

- 它是一个状态单子，提供对全局语境（包括所有定义和归纳类型）、记号以及属性（例如 `@[simp]` 定理列表）等的访问。
- 它表现得像选项单子。元程序失败表示策略失败。
- 它支持追踪，因此我们可以使用程序 `logInfo` 显示消息。
- 它支持命令式构造，如 `for`–`in` 循环、`continue` 语句和 `return` 语句。

`TacticM` 扩展了 `MetaM`，增加了目标管理：它提供对目标列表的访问。它还允许我们运行 Lean 来填充表达式中的隐式 `{ }` 和类型类 `[ ]` 参数、展开宏等等。

在 Lean 内部，每个目标表示为一个元变量 $?m$，代表缺失的项（通常是证明项）。每个元变量有一个类型（通常是命题）和一个局部语境，指定可用于证明与该元变量关联的目标的变量和假设。

让我们实际使用 `TacticM`，定义一个策略，使用 `TacticM` 的追踪工具显示 Lean 版本号、目标列表以及第一个目标（Lean 称为*主目标*）的目标命题：

```lean
def traceGoals : TacticM Unit :=
  do
     logInfo m!"Lean version {Lean.versionString}"
     logInfo "All goals:"
     let goals ← getUnsolvedGoals
     logInfo m!"{goals}"
     match goals with
     | []     => return
     | _ :: _ =>
       logInfo "First goal's target:"
       let target ← getMainTarget
       logInfo m!"{target}"

elab "trace_goals" : tactic =>
  traceGoals
```

这段代码有许多有趣的特点：

- 第一行声明了一个类型为 `TacticM Unit` 的函数 `traceGoals`——这是返回 `Unit`（一个基数为 $1$ 的平凡类型）的策略类型。注意元编程函数使用与任何 Lean 函数相同的语法定义。
- 第二行进入单子。其余行是访问 Lean 内部的可产生副作用的操作。
- 语法 `m!"..."` 指定一个字符串，其中每个出现的 `{term}`（其中 `term` 是 Lean 项）都被求值并序列化为字符串。例如，如果 `Lean.versionString` 是 `"v4.24.0"`，那么 `m!"Lean version {Lean.versionString}"` 求值为字符串 `"Lean version v4.24.0"`。
- 最后两行用 `elab` 命令告诉 Lean 的解析器把字符串 `"trace_goals"` 识别为策略。当 Lean 遇到这个策略时，它运行 `elab` 命令主体中的元程序——这里是 `traceGoals`。（之前我们使用更高级的 `macro` 命令时，`elab` 是在底层被调用的。）

下面是一个如何使用新策略的例子：

```lean
theorem Even_18_and_Even_20 (α : Type) (a : α) :
     Even 18 ∧ Even 20 :=
  by
     apply And.intro
     trace_goals
     intro_and_even
```

输出（把鼠标悬停在 `trace_goals` 上可见）如下：

```text
Lean version v4.24.0
All goals:
[case left
α : Type
a : α
⊢ Even 18
,
  case right
α : Type
a : α
⊢ Even 20]
First goal's target:
Even 18
```

尽管 Lean 使用熟悉的 `C ⊢ P` 目标语法显示目标，它们实际上是元变量。

上面程序中使用的常量具有以下类型：

$ "logInfo" : "MessageData" -> "TacticM Unit" $
$ "getUnsolvedGoals" : "TacticM (List MVarId)" $
$ "getMainTarget" : "TacticM Expr" $

其中 $"MessageData"$ 表示消息，$"MVarId"$ 表示元变量标识符，$"Expr"$ 表示项。

== 第一个例子：假设策略

我们的第一个较大的例子实现一个假设策略，它像预定义的 `assumption` 策略一样，寻找具有正确类型（即正确命题）的假设并应用它来证明目标：

```lean
def hypothesis : TacticM Unit :=
  withMainContext
    (do
       let target ← getMainTarget
       let lctx ← getLCtx
       for ldecl in lctx do
         if ! LocalDecl.isImplementationDetail ldecl then
           let eq ← isDefEq (LocalDecl.type ldecl) target
           if eq then
             let goal ← getMainGoal
             MVarId.assign goal (LocalDecl.toExpr ldecl)
             return
       failure)

elab "hypothesis" : tactic =>
  hypothesis
```

在 `hypothesis` 函数中，我们首先提取第一个目标的目标和局部语境。为了确保 `getLCtx` 给出当前第一个目标的局部语境，我们把整个 `do` 块传给 `withMainContext` 函数。一般而言，任何 `TacticM` 计算都在一个环境局部语境中执行，该语境为表达式中出现的自由变量提供含义。`withMainContext` 函数把这个局部语境设置为当前第一个目标的局部语境。

在 `do` 块内，我们使用方便的 `for`–`in` 单子构造遍历局部语境中的所有声明。对于每个不是所谓*实现细节*（即由 Lean 插入、对用户不可见的假设）的局部变量或假设 `h`，我们检查其类型（通常是其命题）在计算意义下并实例化元变量后是否等于目标。如果是，我们获取与第一个目标关联的元变量并把 `h` 赋给它，从而证明目标。最后返回。

由于目标由元变量表示，把项赋给元变量 $?m$ 是 Lean 证明目标的底层方式。该项中出现的新元变量对应于必须证明的新子目标。

一个简单的 `hypothesis` 调用如下：

```lean
theorem hypothesis_example {α : Type} {p : α → Prop} {a : α}
      (hpa : p a) :
    p a :=
  by hypothesis
```

如果加上追踪，我们可以看到依次尝试 $alpha$、$p$ 和 $a$，然后找到匹配的假设 `hpa` 并成功应用。

该例子使用了以下新常量：

$ "getLCtx" : "TacticM LocalContext" $
$ "LocalDecl.isImplementationDetail" : "LocalDecl" -> "Bool" $
$ "isDefEq" : "Expr" -> "Expr" -> "TacticM Bool" $
$ "LocalDecl.type" : "LocalDecl" -> "Expr" $
$ "getMainGoal" : "TacticM MVarId" $
$ "MVarId.assign" : "MVarId" -> "Expr" -> "TacticM Unit" $
$ "LocalDecl.toExpr" : "LocalDecl" -> "Expr" $
$ "failure" {alpha : "Type"} : "TacticM" alpha $

== 表达式

元编程框架围绕表达式或项的类型 `Expr`。表达式的一个重要组成部分是名字，类型为 `Name`。我们从它们开始。

名字可以用单个反引号指定。例如，#raw("`x") 表示名字 `x`，可以赋给变量或常量。当引用常量时，我们必须指定全名，包括命名空间；因此，要引用第 6 章的 $"Even"$ 谓词，必须写 #raw("`LoVe.Even") 而不是 #raw("`Even")。

如果想要引用已存在的常量，Lean 提供了双反引号语法，它使用 Lean 通常的名字展开规则查找名字并展开为其全名。因此，#raw("``Even") 和 #raw("``LoVe.Even") 都指向名字 `LoVe.Even`；如果我们写一个未声明的名字，如 #raw("``EvenIf")，Lean 会报错。

类型 `Expr` 定义如下：

```lean
inductive Expr : Type where
  | const   : Name → List Level → Expr
  | sort    : Level → Expr
  | fvar    : FVarId → Expr
  | mvar    : MVarId → Expr
  | app     : Expr → Expr → Expr
  | lam     : Name → Expr → Expr → BinderInfo → Expr
  | bvar    : Nat → Expr
  | forallE : Name → Expr → Expr → BinderInfo → Expr
  | letE    : Name → Expr → Expr → Expr → Bool → Expr
  | lit     : Literal → Expr
  | mdata   : MData → Expr → Expr
  | proj    : Name → Nat → Expr → Expr
```

让我们回顾主要构造子：

- `Expr.const name levels` 表示一个名为 `name` 的常量，例如 `Nat.add` 或 $NN$。`levels` 参数表示宇宙层级，这个概念将在第 12 章解释。例如，`Expr.const ``Nat.add []` 表示 `Nat.add`，而 `Expr.const ``Nat []` 表示 `Nat`（即 $NN$）。
- `Expr.sort level` 用于表示类型的类型。例如，`Expr.sort Level.zero` 代表 $"Prop"$，而 `Expr.sort (Level.succ Level.zero)` 代表 $"Type"$。
- `Expr.fvar id` 表示局部语境中的自由变量（例如 $a$、$h$）。`id` 参数是该变量的唯一标识符。
- `Expr.mvar id` 表示元变量，即带问号的变量 $?m$。`id` 参数是该元变量的唯一标识符。
- `Expr.app t u` 表示把函数 $t$ 应用于参数 $u$。例如，表达式 `Expr.app (Expr.const ``Nat.succ []) (Expr.const ``Nat.zero [])` 表示 `Nat.succ Nat.zero`。
- `Expr.lam name σ t bi` 表示匿名函数（或 λ 表达式）。`name` 参数是约束变量的名字，$sigma$ 参数是约束变量的类型，$t$ 参数是函数的主体，`bi` 参数存储该变量是显式 `( )`、隐式 `{ }` 还是类型类 `[ ]` 参数。
- `Expr.bvar i` 表示约束变量，使用称为 De Bruijn 索引的记号。`Expr.bvar 0` 指由最近的绑定子约束的变量，`Expr.bvar 1` 指由第二近的绑定子约束的变量，依此类推。因此，

```lean
Expr.lam `x (Expr.const ``Nat []) (Expr.bvar 0)
  BinderInfo.default
```

表示 $fun x : NN ↦ x$，而

```lean
Expr.lam `x (Expr.const ``Nat [])
  (Expr.lam `y (Expr.const ``Nat []) (Expr.bvar 1)
     BinderInfo.default)
  BinderInfo.default
```

表示 $fun x y : NN ↦ x$。

- `Expr.forallE name σ τ bi` 表示可能依赖的函数类型。`name` 参数是约束变量的名字，$sigma$ 参数是定义域类型，$tau$ 参数是结果类型，`bi` 与上面的 `Expr.lam` 相同。例如，

```lean
Expr.forallE `n (Expr.const ``Nat [])
  (Expr.app (Expr.const ``Even []) (Expr.bvar 0))
  BinderInfo.default
```

表示 $(n : NN) -> "Even" n$（也写作 $forall n : NN, "Even" n$），而

```lean
Expr.forallE `dummy (Expr.const ``Nat [])
  (Expr.const ``Bool []) BinderInfo.default
```

表示 $NN -> "Bool"$。

== 第二个例子：析取合取的策略

本节和下一节中，我们定义另外两个完成定义明确的任务的策略。这两个策略中的第一个名为 `destruct_and`，它自动化前提中合取的消去。我们的目标是自动化如下证明：

```lean
theorem abc_a (a b c : Prop) (h : a ∧ b ∧ c) :
    a :=
  And.left h

theorem abc_b (a b c : Prop) (h : a ∧ b ∧ c) :
    b :=
  And.left (And.right h)

theorem abc_bc (a b c : Prop) (h : a ∧ b ∧ c) :
    b ∧ c :=
  And.right h

theorem abc_c (a b c : Prop) (h : a ∧ b ∧ c) :
    c :=
  And.right (And.right h)
```

在每种情况下，我们都想简单地写 `by destruct_and h` 作为证明。

我们的策略依赖于一个辅助函数，它接受一个证明项 `hP`（最初是假设 `h`）作为参数，从中提取合取项：

```lean
partial def destructAndExpr (hP : Expr) : TacticM Bool :=
  withMainContext
    (do
       let target ← getMainTarget
       let P ← inferType hP
       let eq ← isDefEq P target
       if eq then
         let goal ← getMainGoal
         MVarId.assign goal hP
         return true
       else
         match Expr.and? P with
         | Option.none         => return false
         | Option.some (Q, R) =>
            let hQ ← mkAppM ``And.left #[hP]
            let success ← destructAndExpr hQ
            if success then
              return true
            else
              let hR ← mkAppM ``And.right #[hP]
              destructAndExpr hR)
```

与 `hypothesis` 一样，我们把整个 `do` 块传给 `withMainContext` 函数。这确保 `inferType` 和 `isDefEq` 在正确的局部语境中操作。在 `do` 块内，我们首先提取第一个目标的目标和 `hP` 的类型（通常是其命题）$P$。如果它们在计算意义下并实例化元变量后相等，我们就像 `hypothesis` 例子中那样通过给目标的元变量赋值来关闭目标，并返回 `true` 表示成功。否则，我们检查 `hP` 的命题是否形如 $Q and R$。如果是，我们用证明项 `hQ := And.left hP`（它是 $Q$ 的证明）递归调用辅助函数。如果成功，就完成了；否则，尝试证明项 `hR := And.right hP`，它是 $R$ 的证明。

注意函数定义开头的关键字 `partial`。这里需要它，因为 Lean 无法证明该函数总是终止。由于该函数只作为元程序使用，而不在命题内部使用，终止性是可选的，我们可以通过指定 `partial` 来禁用终止检查。

同样值得注意的是 `mkAppM` 函数，它用于构造常量对一个参数数组的柯里化应用。数组类似于列表，但写作带有 `#` 前缀（例如 `#[1, 2, 3]`）。使用 `mkAppM` 比多次应用 `Expr.app` 构造子更方便。此外，`mkAppM` 允许我们省略隐式参数，如命题 $Q$ 和 $R$，否则我们必须把它们作为参数提供给 `And.left` 和 `And.right`。

主函数剩下的事情很少：

```lean
def destructAnd (name : Name) : TacticM Unit :=
  withMainContext
    (do
       let h ← getFVarFromUserName name
       let success ← destructAndExpr h
       if ! success then
         failure)

elab "destruct_and" h:ident : tactic =>
  destructAnd (getId h)
```

该函数使用 `getFVarFromUserName` 检索假设 `h`，并调用辅助函数。如果辅助函数返回 `false`，策略失败。

现在我们可以在动机例子上使用我们的新工具：

```lean
theorem abc_a_again (a b c : Prop) (h : a ∧ b ∧ c) :
    a :=
  by destruct_and h

theorem abc_b_again (a b c : Prop) (h : a ∧ b ∧ c) :
    b :=
  by destruct_and h

theorem abc_bc_again (a b c : Prop) (h : a ∧ b ∧ c) :
    b ∧ c :=
  by destruct_and h

theorem abc_c_again (a b c : Prop) (h : a ∧ b ∧ c) :
    c :=
  by destruct_and h
```

上述元程序中使用了以下新常量：

$ "inferType" : "Expr" -> "TacticM Expr" $
$ "Expr.and?" : "Expr" -> "Option (Expr" times "Expr)" $
$ "mkAppM" : "Name" -> "Array Expr" -> "TacticM Expr" $
$ "getFVarFromUserName" : "Name" -> "TacticM Expr" $

== 第三个例子：直接证明查找器

有时我们陈述一个定理、证明它，然后后来才意识到该定理已经存在。这可以通过使用 `prove_direct` 来防止，这是一个遍历所有可用定理并检查其中一个能否证明当前目标的策略。我们将分步回顾其代码。

第一步是一个函数 `isTheorem`，如果声明是公理或定理则返回 `true`，否则返回 `false`：

```lean
def isTheorem : ConstantInfo → Bool
  | ConstantInfo.axiomInfo _ => true
  | ConstantInfo.thmInfo _   => true
  | _                        => false
```

我们将用这个函数过滤掉不感兴趣的声明。

下一个函数把名为 `name` 的定理应用于当前目标：

```lean
def applyConstant (name : Name) : TacticM Unit :=
  do
     let cst ← mkConstWithFreshMVarLevels name
     liftMetaTactic (fun goal ↦ MVarId.apply goal cst)
```

给定一个名字，`mkConstWithFreshMVarLevels` 函数创建一个表示该常量的表达式 `cst`。函数名中提到的“新鲜元变量层级”将在第 12 章更清楚。然后 `MVarId.apply`（不要与 `MVarId.assign` 混淆）把常量应用于当前目标，设置 $?m := "cst" ?m_1 dots ?m_n$，并返回表示 `cst` 前提的新鲜元变量 $?m_j$。

`liftMetaTactic` 函数获取第一个目标的标识符，在底层 `MetaM` 单子中对该目标运行给定函数，并用该函数返回的子目标替换目标。

下一个函数实现一个行为类似 `<;>` 但可从元程序使用的组合子：

```lean
def andThenOnSubgoals (tac1 tac2 : TacticM Unit) :
     TacticM Unit :=
  do
     let origGoals ← getUnsolvedGoals
     let mainGoal ← getMainGoal
     setGoals [mainGoal]
     tac1
     let subgoals1 ← getUnsolvedGoals
     let mut newGoals := []
     for subgoal in subgoals1 do
       let assigned ← MVarId.isAssigned subgoal
       if ! assigned then
          setGoals [subgoal]
          tac2
          let subgoals2 ← getUnsolvedGoals
          newGoals := newGoals ++ subgoals2
     setGoals (newGoals ++ List.tail origGoals)
```

`TacticM` 单子追踪当前要证明的目标。我们可以用 `getGoals` 检索列表，用 `setGoals` 设置它。如果我们想让策略临时聚焦于特定子目标，设置子目标列表很有用。

这里，我们首先聚焦于第一个目标（`setGoals [mainGoal]`）并调用第一个策略。对于出现的每个子目标，我们聚焦于它（`setGoals [subgoal]`）并调用第二个策略。第二个策略产生的所有未解决的子子目标被收集在可变变量 `newGoals` 中。由于证明一个目标有时可能实例化另一个元变量，我们在每次迭代检查当前子目标元变量是否已被赋值，如果已被赋值就跳过该子目标。最后，我们更新目标以包含所有待处理目标：`newGoals` 中的以及 `origGoals` 中除第一个目标外的所有目标（我们尚未考虑第一个目标）。

一般而言，在策略结束时，我们应确保目标列表由所有仍需证明的目标组成。否则，我们可能得到晦涩的错误，如

```text
declaration has metavariables
```

我们还需要一个策略，它尝试使用按名字指定的定理来证明目标，并调用 `hypothesis` 来证明出现的任何子目标：

```lean
def proveUsingTheorem (name : Name) : TacticM Unit :=
  andThenOnSubgoals (applyConstant name) hypothesis
```

这是证明 `apply name <;> hypothesis` 的编程等价物。

最后，我们可以回顾主函数：

```lean
def proveDirect : TacticM Unit :=
  do
     let origGoals ← getUnsolvedGoals
     let goal ← getMainGoal
     setGoals [goal]
     let env ← getEnv
     for (name, info)
         in SMap.toList (Environment.constants env) do
       if isTheorem info && ! ConstantInfo.isUnsafe info then
         try
           proveUsingTheorem name
           logInfo m!"Proved directly by {name}"
           setGoals (List.tail origGoals)
           return
         catch _ =>
           continue
     failure

elab "prove_direct" : tactic =>
  proveDirect
```

我们聚焦于第一个目标，然后遍历环境中声明的所有常量。如果该常量是一个定理且不是“不安全”的（一个与我们的不安全规则和策略概念无关的 Lean 概念），我们尝试用辅助函数 `proveUsingTheorem` 应用它。如果成功，我们打印“Proved directly by name”（其中 `name` 是定理的名字），然后返回。失败时继续迭代。如果整个迭代耗尽，就报告失败。

下面是该策略的实际使用：

```lean
theorem Nat.symm (x y : ℕ) (h : x = y) :
     y = x :=
  by prove_direct
```

这会打印“Proved directly by symm.”。这条消息很有帮助，因为我们可以直接应用指定的定理，而不依赖相对较慢的 `prove_direct` 策略。具体地说，我们可以把定理 `symm` 与 `hypothesis` 结合应用如下：

```lean
theorem Nat.symm_manual (x y : ℕ) (h : x = y) :
     y = x :=
  by
     apply symm
     hypothesis
```

下面是本例中出现的新常量列表：

$ "mkConstWithFreshMVarLevels" : "Name" -> "TacticM Expr" $
$ "liftMetaTactic" : ("MVarId" -> "MetaM (List MVarId)") -> "TacticM Unit" $
$ "MVarId.apply" : "MVarId" -> "Expr" -> "MetaM (List MVarId)" $
$ "getGoals" : "TacticM (List MVarId)" $
$ "setGoals" : "List MVarId" -> "TacticM Unit" $
$ "MVarId.isAssigned" : "MVarId" -> "TacticM Bool" $
$ "getEnv" : "TacticM Environment" $
$ "SMap.toList" : "ConstMap" -> "List (Name" times "ConstantInfo)" $
$ "Environment.constants" : "Environment" -> "ConstMap" $
$ "ConstantInfo.isUnsafe" : "ConstantInfo" -> "Bool" $

到此我们结束对 `prove_direct` 的回顾。一个类似的策略在 mathlib 中作为 `apply?` 可用。

== 杂项策略

尽管本章的重点是开发新策略，但我们遇到了三个预定义策略。

=== `skip`

`skip` 策略不做任何事就成功。在开发自定义策略时，它有时作为构建块有用。

=== `done`

如果没有剩余目标，`done` 策略就成功；否则抛出失败。与 `skip` 一样，它可作为构建块。

=== `apply?`

`apply?` 策略在已加载的库中搜索恰好证明目标的定理。成功时，它建议一个形如 `exact ...` 的策略调用，可以插入形式化中。

== 本章新引入的 Lean 构造汇总

#table(
  columns: (auto, 1fr),
  align: (left, left),
  stroke: 0.5pt + luma(180),
  inset: 6pt,
  table.header([*声明*], [*说明*]),
  [`partial`], [为可能不终止的元程序声明加前缀],
  table.header([*引用*], [*说明*]),
  [#raw("`n")], [引用字面名字],
  [#raw("``n")], [引用经过展开和检查的字面名字],
  table.header([*策略*], [*说明*]),
  [`apply?`], [搜索证明当前目标的定理],
  [`done`], [如果有剩余目标则失败],
  [`skip`], [什么也不做],
  table.header([*策略组合子*], [*说明*]),
  [`<;>`], [对第一个策略产生的所有子目标调用第二个策略],
  [`all_goals`], [对每个目标调用一次策略，只接受全部成功],
  [`any_goals`], [对每个目标调用一次策略，至少接受一个成功],
  [`first | … | …`], [依次尝试策略直到一个成功],
  [`repeat'`], [在所有目标和子目标上反复调用策略直到失败],
  [`solve | … | …`], [依次尝试策略以完全证明当前目标],
  [`try`], [尝试调用策略；失败时什么也不做],
)
