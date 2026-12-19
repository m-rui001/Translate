#import "style.typ": *

= 归纳谓词

*归纳谓词*（inductive predicates，或称归纳定义的命题）是规定类型为 $dots -> "Prop"$ 的函数的一种方便方式。它们让人想起形式系统（第 1.3 节）以及 Prolog 风格的逻辑编程。但 Lean 比 Prolog 表达力强得多，因此我们需要做一些工作来建立定理，而不仅仅是运行 Prolog 解释器。对 Lean 的一种可能看法：

$ "Lean" = "函数式编程" + "逻辑编程" + "更多逻辑" $

== 入门例子

除非你接触过 Prolog 或逻辑编程，否则你可能会好奇什么是归纳谓词以及它们为什么有用。我们首先回顾三个展示其多种用途的例子：偶数、网球比赛以及自反传递闭包。

=== 偶数

数学家常常把特定集合定义为满足某些条件的最小集合。考虑这个定义：

#quote(block: true)[
  偶数自然数集合 $E$ 定义为如下规则下封闭的最小集合 $S$：\
  （1）$0 in S$；\
  （2）对每个 $k in NN$，若 $k in S$，则 $k + 2 in S$。\
  由 Knaster–Tarski 定理，这样的集合存在。
]

（最后一句常被省略。）我们很容易让自己相信 $E$ 包含所有偶数且只包含偶数。让我们戴上数学家的帽子证明 $4$ 是偶数：

#quote(block: true)[
  由规则（1），我们有 $0 in E$。\
  由规则（2）（取 $k := 0$），我们有 $2 in E$。\
  于是由规则（2）（取 $k := 2$），我们有 $4 in E$，如所求。　□
]

相反，计算机科学家可能会使用一个由两条推导规则组成的形式系统来指定同一个集合：

$ frac((), 0 in E) "Zero" quad frac((k in E), k + 2 in E) "AddTwo" k $

证明则是一棵推导树：

```text
          0 ∈ E          Zero
          2 ∈ E          AddTwo 0
          4 ∈ E          AddTwo 2
```

如果向下读，证明是正向的；如果向上读，是反向的。

归纳谓词是逻辑学家达到同样结果的方式。在 Lean 中，我们不定义一个集合，而是归纳地定义一个特征谓词：

```lean
inductive Even : ℕ → Prop where
  | zero    : Even 0
  | add_two : ∀k : ℕ, Even k → Even (k + 2)
```

这应该看起来很熟悉。我们使用相同的语法，只是用 $"Prop"$ 代替 $"Type"$，来定义归纳类型。根据 PAT 原则，归纳类型和归纳谓词在 Lean 中由同一机制提供。

上面的命令定义了一个一元谓词 $"Even"$ 以及两条引入规则 $"Even.zero"$ 和 $"Even.add_two"$，它们可用来证明形如 $⊢ "Even" dots$ 的目标。回忆一个符号（如 $"Even"$）的引入规则是结论包含该符号的定理（第 4.3 节）。根据 PAT 原则，$"Even" n$ 可以看作像 $"Vec" alpha n$（第 5.10 节）那样的依赖归纳类型，而 $"Even.zero"$ 和 $"Even.add_two"$ 看作像 $"Vec.nil"$ 和 $"Vec.cons"$ 那样的构造子。

```lean
theorem Even_4 :
    Even 4 :=
  have Even_0 : Even 0 :=
    Even.zero
  have Even_2 : Even 2 :=
    Even.add_two _ Even_0
  show Even 4 from
    Even.add_two _ Even_2
```

如果把 Lean 定义翻译回英文，我们会得到类似上面 Knaster–Tarski 风格定义的东西：

#quote(block: true)[
  以下子句定义偶数。\
  （1）$0$ 是偶数；\
  （2）任何形如 $k + 2$ 的数都是偶数，假定 $k$ 是偶数。\
  任何其他数都不是偶数。
]

值得注意的是，归纳定义的符号没有定义。因此，我们无法用 `simp` 展开它们的定义。唯一可用的推理原则是引入和消去。

作为一个热身练习，下面是 $"Even" 4$ 的证明。其中证明项 `Even.add_two _ Even_0` 的类型是 $"Even" (0 + 2)$，它在计算意义下语法等于 $"Even" 2$，因此从类型检查器的角度看是相等的。下划线代表 $0$。

由于归纳定义的“没有垃圾”保证，$"Even.zero"$ 和 $"Even.add_two"$ 是构造 $⊢ "Even" dots$ 证明的仅有的两种方式。通过检查结论 $"Even" 0$ 和 $"Even" (k + 2)$，我们看到永远不可能证明 $1$ 是偶数。

看待上述归纳定义的另一种方式如下：第一行引入一个谓词，而第二、三行引入我们希望该谓词满足的公理。相应地，我们本可以写

```lean
opaque Even : ℕ → Prop
axiom Even.zero    : Even 0
axiom Even.add_two : ∀k : ℕ, Even k → Even (k + 2)
```

用 `opaque` 替换 `inductive`，用 `axiom` 替换 `|`。但这个公理化版本没有告诉我们 $"Even"$ 何时为假。我们无法用它证明 $¬ "Even" 1$ 或 $¬ "Even" 17$。就我们所知，$"Even"$ 可能对所有自然数都为真。相反，归纳定义保证我们得到满足引入规则 $"Even.zero"$ 和 $"Even.add_two"$ 的最小（即最假的）谓词，并提供消去和归纳原则，使我们能证明 $¬ "Even" 1$、$¬ "Even" 17$ 或 $¬ "Even" (2 * n + 1)$。

既然可以定义递归函数，为什么还要费心用归纳谓词？确实，下面的定义完全合法：

```lean
def evenRec : ℕ → Bool
  | 0     => true
  | 1     => false
  | k + 2 => evenRec k
```

每种风格都有优缺点。递归版本迫使我们指定一个假分支（第二个方程），并迫使我们担心终止性。另一方面，因为它是等式式的、可计算的，它与 `rfl`、`simp`、`#eval` 和 `#reduce` 配合良好。归纳版本可以说更抽象、更优雅。每条引入规则独立陈述。我们可以添加或删除规则，而不必考虑终止性或可执行性。

定义 $"Even"$ 的另一种方式是非递归定义，使用取模运算符（`%`）：

```lean
def evenNonrec (k : ℕ) : Prop :=
  k % 2 = 0
```

数学家可能更喜欢这个版本。但归纳版本是一个方便的“Hello, World!”例子，它类似于许多现实的归纳定义。它可能是个玩具，但也是有用的玩具。

=== 网球比赛

转移系统由连接“之前”和“之后”状态的转移规则组成。作为转移系统的一个样本，我们考虑一场网球比赛中可能的转移，从 $0$–$0$（“Love all”）开始。网球比赛也是一个玩具，但在第 9 章，我们将以类似风格把命令式编程语言的语义定义为一个转移系统。

下面复制了国际网球联合会《网球规则》中的计分规则。

#quote(block: true)[
  一局标准比赛计分如下，先报发球方得分：\
  　无得分 – “Love”\
  　第一分 – “15”\
  　第二分 – “30”\
  　第三分 – “40”\
  　第四分 – “Game”\
  除非双方各赢三分，此时比分为“Deuce”。在“Deuce”之后，赢得下一分的球员/组合的比分为“Advantage”。如果同一球员/组合又赢得下一分，该球员/组合赢得“Game”；如果对方球员/组合赢得下一分，比分再次为“Deuce”。在“Deuce”之后，球员/组合必须连续赢得两分才能赢得“Game”。
]

我们首先定义一个归纳类型来表示比分：

```lean
inductive Score : Type where
  | vs       : ℕ → ℕ → Score
  | advServ  : Score
  | advRecv  : Score
  | gameServ : Score
  | gameRecv : Score
```

像 $30$–$15$ 这样的比分表示为 `Score.vs 30 15`，我们也会用中缀记号写作 $30$–$15$。我们忽略计分规则中一些最琐碎的方面，用 $0$ 表示“Love”，用 $40$–$40$ 表示“Deuce”。如果需要，我们可以引入别名，如 `def love : ℕ := Score.vs 0 0`。

下一阶段是引入一个二元谓词 `Step`，确定一次转移是否可能：

```lean
inductive Step : Score → Score → Prop where
  | serv_0_15     : ∀n, Step (0–n) (15–n)
  | serv_15_30    : ∀n, Step (15–n) (30–n)
  | serv_30_40    : ∀n, Step (30–n) (40–n)
  | serv_40_game : ∀n, n < 40 → Step (40–n) Score.gameServ
  | serv_40_adv   : Step (40–40) Score.advServ
  | serv_adv_40   : Step Score.advServ (40–40)
  | serv_adv_game : Step Score.advServ Score.gameServ
  | recv_0_15     : ∀n, Step (n–0) (n–15)
  | recv_15_30    : ∀n, Step (n–15) (n–30)
  | recv_30_40    : ∀n, Step (n–30) (n–40)
  | recv_40_game : ∀n, n < 40 → Step (n–40) Score.gameRecv
  | recv_40_adv   : Step (40–40) Score.advRecv
  | recv_adv_40   : Step Score.advRecv (40–40)
  | recv_adv_game : Step Score.advRecv Score.gameRecv
```

令 $s ; t$ 缩写 `Step s t`。一局比赛是一个链 $s_0 ; s_1 ; s_2 ; dots ; s_n$，其中 $s_0 = 0$–$0$，且从 $s_n$ 出发没有可能的转移。该谓词允许无意义的转移，例如 $15$–$99 ; 30$–$99$，但由于比分 $15$–$99$ 无法从 $0$–$0$ 到达，这些转移是无害的。

有了形式定义，我们可以提出并形式地回答如下问题：比赛有最大长度吗？有多少种不同的最终比分是可能的？比分 $15$–$99$ 能从“Love all”到达吗？比分能回到 $0$–$0$ 吗？让我们用 Lean 推翻最后一个断言：

```lean
theorem no_Step_to_0_0 (s : Score) :
     ¬ s ; 0–0 :=
  by
     intro h
     cases h
```

下面的图总结了哪些比分可以从哪些比分到达：

```text
                             0–0
                   15–0            0–15
            30–0          15–15          0–30
      40–0         30–15         15–30         0–40
            40–15          30–30          15–40
                  40–30          30–40
                        40–40
            Score.advServ        Score.advRecv
       Score.gameServ                Score.gameRecv
```

=== 自反传递闭包

作为归纳谓词的一个特别有用的应用，考虑二元关系 $r$ 的*自反传递闭包* $r^*$。非形式地说，$r^*$ 是表示零步或多步 $r$ 的关系。例如，如果 $r$ 对应于在转移系统（如自动机）中走一步转移，那么 $r^*$ 对应于走任意多步，包括零步。更具体的例子：

$ r = {(1, 2), (2, 4), (4, 8)} $
$ r^* = {(n, n) | n in NN} union {(1, 2), (1, 4), (1, 8), (2, 4), (2, 8), (4, 8)} $

星号（$*$）运算符常常严格地定义为一个形式系统：

$ frac((a, b) in r, (a, b) in r^*) "Base" quad frac((), (a, a) in r^*) "Refl" quad frac((a, b) in r^* quad (b, c) in r^*, (a, c) in r^*) "Trans" $

这些规则把 $r^*$ 定义为包含 $r$（由 Base）且自反（由 Refl）、传递（由 Trans）的最小关系。如果我们想定义传递闭包 $r^+$，只需省略 Refl 规则。如果我们想要自反对称闭包，就把 Trans 规则替换为 Symm 规则。用形式系统，我们只需声明我们希望成立的性质，而不必考虑终止性或可执行性。

把上述推导规则翻译成归纳谓词的引入规则是直接的：

```lean
inductive Star {α : Type} (R : α → α → Prop) : α → α → Prop
where
  | base (a b : α)    : R a b → Star R a b
  | refl (a : α)      : Star R a a
  | trans (a b c : α) : Star R a b → Star R b c → Star R a c
```

我们把关系表示为二元谓词而不是对的集合，用 `R a b` 表示 $(a, b) in R$。关系和谓词可以互换，但谓词在证明助手中通常更方便使用。$R$ 的自反传递闭包写作 $"Star" R$。注意 $a$、$b$、$c$ 被声明为引入规则的参数，位于冒号左侧。我们也可以写

```lean
| base : ∀a b : α, R a b → Star R a b
```

或者在另一个极端写

```lean
| base (a b : α) (hab : R a b) : Star R a b
```

所有这些形式在逻辑上和操作上都是等价的。

归纳谓词的一般格式如下：

```lean
inductive predicate-name (params₁ : type₁) ... (paramsₖ : typeₖ) :
  typeₖ₊₁ → ... → typeₖ₊ₚ → Prop where
  | rule-name₁ (params₁₁ : type₁₁) ... (params₁ₘ₁ : type₁ₘ₁) :
    proposition₁
      ...
  | rule-nameₙ (paramsₙ₁ : typeₙ₁) ... (paramsₙₘₙ : typeₙₘₙ) :
    propositionₙ
```

其中每个 $"proposition"_j$ 的结论必须是把所定义谓词 $"predicate-name"$ 应用于某些参数。这些参数可以是任意项，不必是构造子模式。如果想让对应于参数的参数成为隐式的，我们也可以用花括号 `{ }` 代替圆括号 `( )`。

上面 $"Star"$ 的定义真正优雅。如果你仍然怀疑，试试把它实现为递归函数：

```lean
def starRec {α : Type} (R : α → α → Bool) :
    α → α → Bool :=
```

总而言之，归纳谓词 $P$ 的每条引入规则从左到右由以下部分组成：

- 一个名字；
- 可能出现在规则中的变量；
- 零个或多个必须满足的条件，它们可以递归地应用 $P$；
- 把 $P$ 应用于某些参数，形成一个模式。

相应地，对于规则 $"Star.base"$，模式是 $"Star" R a b$，条件是 $R a b$，变量是 $a$ 和 $b$。

=== 一个非例子

并非所有归纳定义都容许最小解。最简单的非例子是

```lean
-- fails
inductive Illegal : Prop where
  | intro : ¬ Illegal → Illegal
```

如果 Lean 接受这个定义，我们就可以用它证明等价式 $"Illegal" ↔ ¬ "Illegal"$，从中容易推出 $"False"$。幸运的是，Lean 拒绝这个定义，报错说 $"Illegal.intro"$ 的第 1 个参数中正在声明的数据类型出现了非正出现（non positive occurrence）。

它抱怨的非正出现就是 $"Illegal"$ 出现在否定之下。数学家会以 Knaster–Tarski 定理的单调性条件不满足为由拒绝该定义。

== 逻辑符号

尽管 $"Even"$ 是本指南中第一个公开的归纳谓词，但前面章节已经暗中给出了其他归纳谓词。最早的是相等（$=$），在第 2 章引入，随后是逻辑符号 $and$、$or$、$↔$、$exists$、$"True"$ 和 $"False"$。它们的定义值得仔细研究：

```lean
inductive And (a b : Prop) : Prop where
  | intro : a → b → And a b

inductive Or (a b : Prop) : Prop where
  | inl : a → Or a b
  | inr : b → Or a b

inductive Iff (a b : Prop) : Prop where
  | intro : (a → b) → (b → a) → Iff a b

inductive Exists {α : Type} (P : α → Prop) : Prop where
  | intro : ∀a : α, P a → Exists P

inductive True : Prop where
  | intro : True

inductive False : Prop where

inductive Eq {α : Type} : α → α → Prop where
  | refl : ∀a : α, Eq a a
```

（严格地说，在 Lean 中，上述有些定义实际上是结构而不是归纳谓词，但区别是表面的。正如第 5.5 节所见，结构本质上是带有一些语法糖的单构造子归纳谓词。）

传统记号 $exists x : alpha, P$ 和 $x = y$ 是 `Exists (fun x : α ↦ P)` 和 `Eq x y` 的语法糖。注意 `fun` 如何充当全能的绑定子。还要注意 $"False"$ 没有构造子。$"False"$ 没有证明，就像 $"Even" 1$ 没有证明一样。用归纳谓词，我们只声明我们希望为真的规则。

符号 $forall$（包括其特例 $arrow.r$）直接内建于逻辑中，不是定义为归纳谓词。它也没有显式的引入或消去规则。引入原则是匿名函数 $fun x ↦ dots$，消去原则是函数应用 $dots u$。

对于任何归纳谓词，只指定了引入规则。第 3.3 节和第 3.4 节给出的消去规则必须手动推导。

== 规则归纳

就像我们可以对归纳类型的项进行归纳一样，我们也可以对归纳谓词的证明进行归纳。例如，给定目标 $h : "Even" n ⊢ P n$，我们可以调用 `induction h`，得到两个子目标，分别对应 $"Even.zero"$ 和 $"Even.add_two"$。这称为对 $h$ 的推导结构的归纳，或简称*规则归纳*（rule induction），因为归纳是在谓词的引入规则（即证明项的构造子）上进行的。

看待规则归纳有两种方式：“最小谓词观”和“PAT 观”。要理解最小谓词观，回忆归纳定义引入一个符号作为满足引入规则的最小（即最假的）谓词。相应地，$"Even"$ 是满足性质 $"Even" 0$ 和 $forall k, "Even" k -> "Even" (k + 2)$ 的最小谓词 $Q$。因此，如果我们能对某个谓词 $P$ 证明 $P 0$ 和 $forall k, P k -> P (k + 2)$ 成立，那么 $P$ 要么就是 $"Even"$ 本身，要么大于（即比 $"Even"$ 更真）。结果是 $"Even" n$ 蕴涵 $P n$，这正是证明目标 $h : "Even" n ⊢ P n$ 所需要的。

最小谓词观给出了规则归纳的一个很好的直观说明，可用于非形式论证，例如下面的证明：$"Even" n$ 对所有 $n$ 蕴涵 $n mod 2 = 0$：

#quote(block: true)[
  证明是对假设 $"Even" n$ 的规则归纳。\
  情形 $"Even.zero"$：我们必须证明 $0 mod 2 = 0$。这由计算推出。\
  情形 $"Even.add_two" k$：归纳假设是 $k mod 2 = 0$。我们必须证明 $(k + 2) mod 2 = 0$。这由基本算术推理推出。　□
]

Lean 证明具有相同结构：

```lean
theorem mod_two_eq_zero_of_Even (n : ℕ) (h : Even n) :
     n % 2 = 0 :=
  by
     induction h with
     | zero            => rfl
     | add_two k hk ih => simp [ih]
```

PAT 原则给了我们另一种看待规则归纳的有成效的方式。关键思想是，在形如 $h : "Even" n ⊢ P[h]$ 的目标中对 $h$ 的规则归纳，完全类似于对依赖归纳类型（如 $"Vec" alpha n$，第 5.10 节）的值进行结构归纳。用 $P_u[ ]$ 表示 $P[ ]$ 中 $n$ 被某个项 $u$ 替换的变体，我们得到子目标

$ ⊢ P_0["Even.zero" : "Even" 0] $
$ k : NN, h_k : "Even" k, i h : P_k[h_k] ⊢ P_(k+2)["Even.add_two" k h_k : "Even" (k + 2)] $

这些实际上就是 `induction` 策略产生的子目标。

无论归纳谓词 $Q$ 是什么，计算子目标的过程总是相同的：

+ 把 $P[h]$ 中的 $h$ 替换为每个可能的引入规则应用于新变量（如 $"Even.add_two" k h_k$），并实例化 $P[ ]$ 中的 $n$ 以使 $P[ ]$ 类型正确。这产生的子目标数量等于引入规则的数量。
+ 把这些新变量（如 $k, h_k$）加入局部语境。
+ 为所有断言 $Q dots$ 的新假设添加归纳假设。

注意上面的假设中有 $h_k : "Even" k$。它在最小谓词观中不存在，也不是本质的，因为它总可以通过把 $P$ 加强为形如 $"Even" n and dots$ 来恢复。

在几乎所有实际情况下，$h$ 不会出现在 $P[h]$ 中。我们于是可以简单地写

$ ⊢ P_0 quad quad k : NN, h_k : "Even" k, i h : P_k ⊢ P_(k+2) $

在少数情况下，$h$ 会出现在 $P[h]$ 中。证明可能作为子项出现在任意项中，正如我们在第 5.7 节尝试提取列表头部时所看到的。

接下来，考虑自反传递闭包 $"Star" R$。给定目标 $h : "Star" R x y ⊢ P$，对 $h$ 的规则归纳产生以下子目标，其中 $P_(t, u)$ 表示 $P$ 中 $x$ 和 $y$ 分别替换为 $t$ 和 $u$ 的变体：

$ a b : alpha, h_(a b) : R a b ⊢ P_(a, b) $
$ a : alpha ⊢ P_(a, a) $
$ a b c : alpha, h_(a b) : "Star" R a b, h_(b c) : "Star" R b c, i h_(a b) : P_(a, b), i h_(b c) : P_(b, c) ⊢ P_(a, c) $

这就是“证明助手”中“助手”一面发挥作用的地方。$"Star"$ 的一个关键性质是幂等性——把 $"Star"$ 应用于 $"Star" R$ 没有效果。在 Lean 中，可以如下证明，使用规则归纳处理等价式的 $arrow.r$ 方向：

```lean
theorem Star_Star_Iff_Star {α : Type} (R : α → α → Prop)
      (a b : α) :
    Star (Star R) a b ↔ Star R a b :=
  by
    apply Iff.intro
    · intro h
      induction h with
      | base a b hab                  => exact hab
      | refl a                        => apply Star.refl
      | trans a b c hab hbc ihab ihbc =>
        apply Star.trans a b
        · exact ihab
        · exact ihbc
    · intro h
      apply Star.base
      exact h
```

我们小心地给出现的变量起直观的名字。在含有长自动生成名字的目标中很容易迷失。第 3.8 节引入的清理策略在目标很大时也会有帮助。

我们可以用相等而不是等价式来更传统地陈述幂等性：

```lean
@[simp] theorem Star_Star_Eq_Star {α : Type}
       (R : α → α → Prop) :
     Star (Star R) = Star R :=
  by
     apply funext
     intro a
     apply funext
     intro b
     apply propext
     apply Star_Star_Iff_Star
```

该证明使用两个由于 Lean 的逻辑是经典的而可用的定理：

$ "funext" : (forall x, ?f x = ?g x) -> ?f = ?g $
$ "propext" : (?a ↔ ?b) -> ?a = ?b $

函数外延性（`funext`）表明：如果两个函数对所有输入都产生相等的结果，那么这两个函数必定相等。命题外延性（`propext`）表明：命题的等价与相等一致。在这些说法中，外延性的意思大致是“所见即所得”。尽管这些性质可能看起来显然，但有些建立在更弱的直觉主义逻辑上的证明助手中，这些性质一般不成立。

我们把定理 $"Star_Star_Eq_Star"$ 注册为 simp 规则，因为把它看作从左到右的重写规则，确实是用更简单的项替换复杂项。很难想象有哪种情况我们不想让 `simp` 把 $"Star" ("Star" dots)$ 重写为 $"Star" dots$。

对于规则归纳，我们使用 `induction` 策略。由于微妙的逻辑原因（第 12 章会更清楚），通过模式匹配和递归进行的规则归纳是不允许的。

在第 5.4 节，我们看到一幅并排描绘 $"Bool"$ 和 $"Prop"$ 解释的图。该图暗示存在无穷多个命题，但现在我们知道恰好有两个命题：$"False"$ 和 $"True"$。下面是修改后的图：

```text
  Bool:    ··                  Prop:            ···
```

我们看到只有两个命题，一个没有证明，一个有若干证明。图中显示了三个证明。我们将在第 12 章再次细化这幅图。

== 线性算术策略

=== `linarith`

`linarith` 策略可用于证明涉及线性算术等式（`=`）、不等式（`<`、`>`、`≤`、`≥`）和不等（`≠`）的目标。线性意味着不出现乘法或除法，或者如果出现，则其中一个操作数必须是数值常量。例如 $2 * x < y$ 是线性约束（可以重写为 $x + x < y$），而 $x * y < y$ 是非线性的。

== 消去

给定一个归纳谓词 $Q$，其引入规则通常形如 $forall dots, dots -> Q dots$，可用于证明形如 $⊢ Q dots$ 的目标。消去的工作方式相反：它从定理或假设 $h : Q dots$ 中提取信息。消去有多种形式：`cases` 和 `induction` 策略、模式匹配以及消去规则（如 `And.left`）。

对 $h : Q dots$ 调用时，`cases h` 策略执行的规则归纳大致与 `induction h` 相同，但不产生任何归纳假设。我们在第 5 章遇到的两种习语现在可以分析了。

第一种习语是 $h$ 形如 $l = r$——即 $"Eq" l r$（第 6.2 节）。假设目标是 $h : l = r ⊢ P[h]$。第 6.3 节给出的过程产生子目标

$ a : alpha ⊢ P_(a, a)["Eq.refl" a : a = a] $

其中 $P_(t, u)[ ]$ 表示 $P[ ]$ 中 $l$ 和 $r$ 分别替换为 $t$ 和 $u$ 的变体。（严格地说，无用的假设 $h : a = a$ 也会出现在子目标中。）在实践中，$P[h]$ 很可能不依赖于 $h$。此外，`cases` 重用名字 $l$，而不是用像 $a$ 这样的不同名字。因此我们会得到

$ l : alpha ⊢ P_(l, l) $

换句话说，原目标中 $r$ 的所有出现都被替换为 $l$。这对应于我们在第 5.7 节观察到的行为。

第二种习语是策略 `cases Classical.em Q`，其中 $Q$ 是命题。`Classical.em Q` 部分是 $Q or ¬ Q$ 的证明项——即 $"Or" Q (¬ Q)$（第 6.2 节）。然后应用 `cases` 消去 $or$ 联结词。假设目标是 $⊢ P["Classical.em" Q]$。根据 $"Or"$ 谓词的定义，新子目标是

$ h_Q : Q ⊢ P["Or.inl" h_Q : Q or ¬ Q] $
$ h_(n Q) : ¬ Q ⊢ P["Or.inr" h_(n Q) : Q or ¬ Q] $

不需要修改 $P$，因为 $"Or.inl" h_Q$ 和 $"Or.inr" h_(n Q)$ 与 $"Classical.em" Q$ 具有相同的类型——即 $Q or ¬ Q$。在实践中，目标通常不含 $"Classical.em" Q$ 而只是 $⊢ P$，于是我们有子目标

$ h_Q : Q ⊢ P quad quad h_(n Q) : ¬ Q ⊢ P $

同样，这是我们在第 5.7 节观察到的行为。

在结构化证明中，我们可以使用 `match` 表达式（第 5.4 节）达到与 `cases` 相同的效果。这对逻辑符号很有效。然而，对于 $"Even"$ 和 $"Star"$ 这样的谓词，其参数在归纳过程中演化，我们最终会得到依赖类型的模式匹配，这很微妙（第 5.10 节）。一般让 `cases` 去弄清子目标应该长什么样，比进行模式匹配更容易。下面我们回顾两种风格的一个例子。

展开形如 $Q (c dots)$ 的假设（其中 $c$ 是构造子或其他常量）可能有用。我们可以陈述并证明一条*反演规则*（inversion rule）来支持这种消去式推理。典型的反演规则形如

$ forall x_1 dots x_n, Q (c x_1 dots x_n) -> (exists dots, dots and dots) or dots or (exists dots, dots and dots) $

把引入和消去结合为单个定理可能有用，该定理可用于重写假设和目标。格式相同，只是中间用 $↔$：

$ forall x_1 dots x_n, Q (c x_1 dots x_n) ↔ (exists dots, dots and dots) or dots or (exists dots, dots and dots) $

下面给出 $"Even"$ 的反演规则：

```lean
theorem Even_Iff (n : ℕ) :
     Even n ↔ n = 0 ∨ (∃m : ℕ, n = m + 2 ∧ Even m) :=
  by
     apply Iff.intro
     · intro hn
       cases hn with
       | zero         => simp
       | add_two k hk =>
         apply Or.inr
         apply Exists.intro k
         simp [hk]
     · intro hor
       cases hor with
       | inl heq => simp [heq, Even.zero]
       | inr hex =>
         cases hex with
         | intro k hand =>
           cases hand with
           | intro heq hk =>
             simp [heq, Even.add_two _ hk]
```

照例，策略式证明不是特别可读，但我们看到引入规则和消去式 `cases` 策略发挥了主要作用，无论对逻辑符号还是对 $"Even"$ 谓词都是如此。`simp` 策略完成最后的润色。

如果你更喜欢结构化证明，下面是一个对 $h_n : "Even" n$ 做依赖类型模式匹配的版本：

```lean
theorem Even_Iff_struct (n : ℕ) :
    Even n ↔ n = 0 ∨ (∃m : ℕ, n = m + 2 ∧ Even m) :=
  Iff.intro
    (assume hn : Even n
     match hn with
     | Even.zero         =>
       show 0 = 0 ∨ _ from
         by simp
     | Even.add_two k hk =>
       show _ ∨ (∃m, k + 2 = m + 2 ∧ Even m) from
         Or.inr (Exists.intro k (by simp [*])))
    (assume hor : n = 0 ∨ (∃m, n = m + 2 ∧ Even m)
     match hor with
     | Or.inl heq =>
       show Even n from
         by simp [heq, Even.zero]
     | Or.inr hex =>
       match hex with
       | Exists.intro m hand =>
         match hand with
         | And.intro heq hm =>
           show Even n from
             by simp [heq, Even.add_two _ hm])
```

== 更多例子

对归纳谓词有了更好的理解之后，现在我们准备依次回顾另外四个应用。

=== 有序列表

第一个例子是一个检查自然数列表是否按递增顺序有序的谓词：

```lean
inductive Sorted : List ℕ → Prop where
  | nil : Sorted []
  | single (x : ℕ) : Sorted [x]
  | two_or_more (x y : ℕ) {zs : List ℕ} (hle : x ≤ y)
      (hsorted : Sorted (y :: zs)) :
    Sorted (x :: y :: zs)
```

这个定义捕捉了下面的数学直觉：

#quote(block: true)[
  有序列表的集合定义为在如下规则下封闭的最小集合：\
  （1）列表 `[]` 是有序的；\
  （2）给定一个数 $x$，列表 `[x]` 是有序的；\
  （3）给定两个数 $x$、$y$ 和一个列表 `zs`，如果 $x <= y$ 且 `y :: zs` 有序，则 `x :: y :: zs` 有序。
]

总是通过在小的例子上测试来检验定义是个好主意。列表 `[3, 5]` 是有序的吗？看起来是的：

```lean
theorem Sorted_3_5 :
     Sorted [3, 5] :=
  by
     apply Sorted.two_or_more
     · simp
     · exact Sorted.single _
```

这个例子使用了有序谓词的两条引入规则。下面是一个使用证明项的更紧凑的证明：

```lean
theorem Sorted_3_5_raw :
    Sorted [3, 5] :=
  Sorted.two_or_more _ _ (by simp) (Sorted.single _)
```

同样的想法可用于证明 `[7, 9, 9, 11]` 是有序的：

```lean
theorem sorted_7_9_9_11 :
    Sorted [7, 9, 9, 11] :=
  Sorted.two_or_more _ _ (by simp)
    (Sorted.two_or_more _ _ (by simp)
       (Sorted.two_or_more _ _ (by simp)
          (Sorted.single _)))
```

反过来，我们可以展示某些列表不是有序的。为此，我们需要消去：

```lean
theorem Not_Sorted_17_13 :
     ¬ Sorted [17, 13] :=
  by
     intro h
     cases h with
     | two_or_more _ _ hlet hsorted => simp at hlet
```

从列表 `[17, 13]` 有序的假设中，我们提取不等式 $17 <= 13$。`cases` 策略静默地消除了 `nil` 和 `single` 分支，因为它们不能匹配两个元素的列表。然后我们调用 `simp` 来利用不可能的假设 $17 <= 13$。

=== 回文

回文是从左到右和从右到左读起来都相同的列表。例如 `[a, b, b, a]` 和 `[a, h, a]` 是回文。下面的归纳谓词为真当且仅当作为参数传入的列表是回文：

```lean
inductive Palindrome {α : Type} : List α → Prop where
  | nil : Palindrome []
  | single (x : α) : Palindrome [x]
  | sandwich (x : α) (xs : List α) (hxs : Palindrome xs) :
    Palindrome ([x] ++ xs ++ [x])
```

该定义区分三种情况：（1）`[]` 是回文；（2）对任意元素 $x$，单元素列表 `[x]` 是回文；（3）对任意元素 $x$ 和任意回文 $[y_1, dots, y_n]$，列表 $[x, y_1, dots, y_n, x]$ 是回文。

回文是归纳谓词大显身手的另一个例子。下面这个天真的递归定义不能工作，因为 `[x] ++ xs ++ [x]` 不是构造子模式，而且变量 $x$ 重复了：

```lean
-- fails
def palindromeRec {α : Type} : List α → Bool
  | []                 => true
  | [_]                => true
  | ([x] ++ xs ++ [x]) => palindromeRec xs
  | _                  => false
```

正确的递归定义是可能的，但超出了本指南的范围。

自然地，回文的逆序也是回文。这是一个好练习：

```lean
theorem Palindrome_reverse {α : Type} (xs : List α)
       (hxs : Palindrome xs) :
     Palindrome (reverse xs) :=
  by
     induction hxs with
     | nil                  => exact Palindrome.nil
     | single x             => exact Palindrome.single x
     | sandwich x xs hxs ih =>
       · simp [reverse, reverse_append]
         exact Palindrome.sandwich _ _ ih
```

非形式地：

#quote(block: true)[
  证明是对假设 `hxs` 的规则归纳。\
  情形 $"Palindrome.nil"$：我们必须证明 $"Palindrome" ("reverse" [])$。由 $"reverse" [] = []$，它由 $"Palindrome.nil"$ 推出。\
  情形 $"Palindrome.single" x$：我们必须证明 $"Palindrome" ("reverse" [x])$。由 $"reverse" [x] = [x]$，它由 $"Palindrome.single"$ 推出。\
  情形 $"Palindrome.sandwich" x x s h_(x s)$：在假设（`hxs`）$"Palindrome" x s$ 下，我们必须证明 $"Palindrome" ("reverse" ([x] ++ x s ++ [x]))$。归纳假设是 $"Palindrome" ("reverse" x s)$。通过化简，只需证明 $"Palindrome" ([x] ++ "reverse" x s ++ [x])$。由 $"Palindrome.sandwich"$，只需证明 $"Palindrome" ("reverse" x s)$，这正好是归纳假设。　□
]

=== 满二叉树

第三个例子基于第 5.8 节引入的二叉树类型。一棵二叉树是*满的*，如果它的所有节点都有零个或两个子节点。这可以编码为一个归纳谓词：

```lean
inductive IsFull {α : Type} : Tree α → Prop where
  | nil : IsFull Tree.nil
  | node (a : α) (l r : Tree α)
      (hl : IsFull l) (hr : IsFull r)
      (hiff : l = Tree.nil ↔ r = Tree.nil) :
    IsFull (Tree.node a l r)
```

第一种情况说明 `nil` 树是满树。第二种情况说明一棵非 `nil` 树是满树，如果它有两个子树，这两个子树自身是满的，并且它们要么都是 `nil`，要么都不是 `nil`。这两种情况干净地遵循归纳类型的结构，所以自然地复用名字 `nil` 和 `node`。

由 `node` 节点和两个 `nil` 子节点组成的树是满树。下面是一个简单的证明：

```lean
theorem IsFull_singleton {α : Type} (a : α) :
     IsFull (Tree.node a Tree.nil Tree.nil) :=
  by
     apply IsFull.node
     · exact IsFull.nil
     · exact IsFull.nil
     · rfl
```

满树的一个稍有趣的性质是，满性在镜像操作下保持。我们的第一个证明是对 `ht : IsFull t` 的规则归纳：

```lean
theorem IsFull_mirror {α : Type} (t : Tree α)
       (ht : IsFull t) :
     IsFull (mirror t) :=
  by
     induction ht with
     | nil                             => exact IsFull.nil
     | node a l r hl hr hiff ih_l ih_r =>
       · rw [mirror]
         apply IsFull.node
         · exact ih_r
         · exact ih_l
         · simp [mirror_eq_nil_iff, *]
```

由于 $"IsFull"$ 的定义遵循 $"Tree"$ 的定义，对树 $t$ 进行结构归纳也是合理的：

```lean
theorem IsFull_mirror_struct_induct {α : Type} (t : Tree α) :
     IsFull t → IsFull (mirror t) :=
  by
     induction t with
     | nil                   =>
       · intro ht
         exact ht
     | node a l r ih_l ih_r =>
       · intro ht
         cases ht with
         | node _ _ _ hl hr hiff =>
           · rw [mirror]
             apply IsFull.node
             · exact ih_r hr
             · apply ih_l hl
             · simp [mirror_eq_nil_iff, *]
```

这里的关键是对假设 `ht : IsFull (Tree.node a l r)` 的分情况讨论。`cases` 策略注意到 $"IsFull.nil"$ 引入规则不可能用于推导 `ht`，所以只产生一个情形，对应于 $"IsFull.node"$。照例，如果你在 Visual Studio Code 中移动光标，策略式证明会更有意义。

=== 一阶项

最后一个例子基于一阶项的归纳类型：

```lean
inductive Term (α β : Type) : Type where
  | var : β → Term α β
  | fn : α → List (Term α β) → Term α β
```

一阶项要么是变量 $x$，要么是函数符号 $f$ 应用于参数列表：$f(t_1, dots, t_n)$，其中数学变量 $t_1, dots, t_n$ 代表本身是项的参数。因此，$op("sin")(op("max")(x, y))$ 是一个一阶项。参数 $alpha$ 和 $beta$ 分别是函数符号和变量的类型。

并非所有项都是合法的。例如，项 $op("min")(op("cos")(a), op("cos")(a, b))$ 被认为是不合式的，因为函数 `cos` 以不一致的参数个数（$1$ 对 $2$）被调用。除了 $alpha$ 和 $beta$，我们还考虑元数（arity），由一个函数 `arity : α → ℕ` 表示，指明每个函数符号接受多少个参数。例如，二元符号的元数为 $2$。

然后 $"WellFormed"$ 谓词检查给定项是否只包含具有指定参数个数的函数符号应用：

```lean
inductive WellFormed {α β : Type} (arity : α → ℕ) :
  Term α β → Prop where
  | var (x : β) : WellFormed arity (Term.var x)
  | fn (f : α) (ts : List (Term α β))
      (hargs : ∀t ∈ ts, WellFormed arity t)
      (hlen : length ts = arity f) :
    WellFormed arity (Term.fn f ts)
```

`var` 分支说明变量总是合式的。`fn` 分支检查参数 `ts` 递归地合式，并且 `ts` 的长度等于所讨论函数符号 `f` 的指定元数。

一阶项的另一个有趣性质是它们是否包含变量。这可以用归纳谓词轻松检查：

```lean
inductive VariableFree {α β : Type} : Term α β → Prop where
  | fn (f : α) (ts : List (Term α β))
      (hargs : ∀t ∈ ts, VariableFree t) :
    VariableFree (Term.fn f ts)
```

没有对应于 $"Term.var"$ 的引入规则，因为变量永远不是无变量的。

== 归纳陷阱

对归纳谓词调用归纳时需要小心。归纳谓词的参数常常在归纳过程中演化。这些细节在非形式证明中常常被一带而过，但证明助手要求我们精确。

回忆偶数的定义：

```lean
inductive Even : ℕ → Prop where
  | zero    : Even 0
  | add_two : ∀k : ℕ, Even k → Even (k + 2)
```

如果目标形如 $h : "Even" n ⊢ P n$，对 $h$ 应用 `induction` 会产生以下子目标：

$ ⊢ P_0 quad quad k : NN, h_k : P k ⊢ P (k + 2) $

这如预期工作。

问题在于 $"Even"$ 的参数不是变量时。在目标 $h_(e v) : "Even" (2 * n + 1) ⊢ "False"$ 中对假设 $h_(e v)$ 应用 `induction` 会失败，报错：

```text
index in target's type is not a variable (consider using
the 'cases' tactic instead)
```

要解决这个问题，我们需要把 $2 * n + 1$ 替换为变量 $m$，并添加方程 $m = 2 * n + 1$ 作为假设：

$ m : 2 * n + 1, h_(e v) : "Even" m ⊢ "False" $

这个目标逻辑上等价，但现在 `induction` 产生两个子目标：

$ m n : NN, h_m : 0 = 2 * n + 1 ⊢ "False" $
$ m : 2 * n + 1, i h : m = 2 * n + 1 -> "False", h_m : m + 2 = 2 * n + 1 ⊢ "False" $

遗憾的是，第二个子目标不可证。问题在于我们想用 $n - 1$ 实例化归纳假设 `ih` 中的 $n$，但 $n$ 不可实例化。

解决办法？我们需要对 $n$ 全称量化，以便能在归纳假设中实例化它。这通过在 `induction h` 之后指定 `generalizing n` 实现。现在我们得到子目标

$ m n : NN, h_m : 0 = 2 * n + 1 ⊢ "False" $
$ m : 2 * n + 1, i h : forall n, m = 2 * n + 1 -> "False", h_m : m + 2 = 2 * n + 1 ⊢ "False" $

现在归纳假设中的变量 $n$ 与目标其余部分的变量 $n$ 断开，我们可以用 $n - 1$ 实例化假设中的 $n$。

把所有这些放在一起，我们得到

```lean
theorem Not_Even_two_mul_add_one (m n : ℕ)
       (hm : m = 2 * n + 1) :
     ¬ Even m :=
  by
     intro h
     induction h generalizing n with
     | zero             => linarith
     | add_two k hk ih =>
       apply ih (n - 1)
       cases n with
       | zero    => simp at *
       | succ n' =>
         simp at *
         linarith
```

我们使用定理 $"Nat.succ_eq_add_one"$ 把形如 $"Nat.succ" n$ 的项重写为 $n + 1$，并使用 `linarith` 策略执行简单的算术推理。当面对 $"Nat.succ"$ 和加法的混合时，该定理非常有用。

== 本章新引入的 Lean 构造汇总

#table(
  columns: (auto, 1fr),
  align: (left, left),
  stroke: 0.5pt + luma(180),
  inset: 6pt,
  table.header([*定理*], [*说明*]),
  [`funext`], [函数外延性],
  [`propext`], [命题外延性],
  table.header([*策略*], [*说明*]),
  [`linarith`], [调用线性算术过程],
)
