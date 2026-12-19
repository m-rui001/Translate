#import "style.typ": *

= 反向证明

*策略*（tactic）是一种作用于*目标*（goal，即待证明的命题）的过程，它要么完全证明目标，要么产生新的子目标，要么失败。当我们陈述一个定理时，定理陈述就是初始目标。一旦所有（子）目标都通过合适的策略被消除，证明就完成了。这里描述的大多数策略在 *Theorem Proving in Lean 4* [13] 第 5 章中有更详细的文档。

策略是一种*反向证明*机制。它们从目标出发，朝着已经证明的定理反向推进。考虑定理 $a$、$a -> b$、$b -> c$ 以及目标 $⊢ c$。（目标和类型判断一样，用符号 $⊢$ 标识。）一个非形式化的反向证明如下：

#quote(block: true)[
  要证明 $c$，由 $b -> c$ 只需证明 $b$。\
  要证明 $b$，由 $a -> b$ 只需证明 $a$。\
  要证明 $a$，我们使用 $a$。　□
]

反向证明的标志性说法是“只需证明”（it suffices to）。注意我们如何从一个目标推进到另一个目标（$⊢ c$、$⊢ b$、$⊢ a$），直到没有目标需要证明。相反，正向证明会从定理 $a$ 出发，一次一个定理地朝期望的定理 $c$ 推进：

#quote(block: true)[
  由 $a$ 和 $a -> b$，我们得到 $b$。\
  由 $b$ 和 $b -> c$，我们得到 $c$，如所求。　□
]

正向证明只操作定理，不操作目标。我们将在第 4 章更深入地研究正向证明。

非形式证明有时会混合使用两种风格。只要反向步骤通过诸如“要证明……，只需证明……”这样的措辞清楚标识，这就是可管理的。在目标前面加上 $⊢$ 符号作为提醒，表明这些断言尚未被证明，可能会有帮助。

你可能熟悉的另一种表达证明的格式是*自然演绎*（natural deduction）。与上面证明对应的自然演绎推导如下：

```text
            ⊢ a → b        ⊢ a
            ───────────────── →E
⊢ b → c                 ⊢ b
──────────────────────────── →E
            ⊢ c
```

从上往下读推导，它对应正向证明；从下往上读，它对应反向证明。

== 策略模式

在第 2 章，每当需要证明时，我们只使用了 `sorry` 占位符。对于策略式证明，我们现在用 `by` 进入*策略模式*。在这种模式下，我们可以调用一系列策略。

策略作用于目标，目标由我们想证明的命题 $Q$ 和一个局部语境 $C$ 组成。局部语境由形如 $x : sigma$ 的变量声明和形如 $h : P$ 的假设组成。我们写 $C ⊢ Q$ 表示一个目标，其中 $C$ 是变量和假设的列表，$Q$ 是目标的目标命题。

为了更具体，考虑下面的 Lean 例子：

```lean
theorem fst_of_two_props :
    ∀a b : Prop, a → b → a :=
  by
    intro a b
    intro ha hb
    apply ha
```

注意蕴涵箭头 $arrow.r$ 是右结合的；这意味着 $a -> b -> a$ 与 $a -> (b -> a)$ 相同。直观地说，该陈述的意思是“$a$ 蕴涵 $b$ 蕴涵 $a$”，或者等价地说“$a$ 和 $b$ 蕴涵 $a$”。

我们逐行回顾这个证明。关键字

```lean
by
```

表明我们进入策略模式，在这种模式下可以用策略来指定证明。随后是策略，每行一条，所有策略具有相同的缩进。

如果把光标放在 `by` 关键字上，Visual Studio Code 会报告当前目标就是原来的定理陈述：

$ ⊢ forall a b : "Prop", a -> b -> a $

接下来，策略

```lean
intro a b
```

告诉 Lean 固定两个自由变量 $a$ 和 $b$，对应于两个同名的约束变量。该策略模拟数学家在纸上的工作方式：要证明一个 $forall$ 量化的命题，只需对约束变量的某些任意但固定的值证明它。目标变为

$ a b : "Prop" ⊢ a -> b -> a $

其中命题 $a$ 和 $b$ 声明在目标的局部语境中，位于 $⊢$ 符号左侧。我们经常给自由变量与约束变量取相同的名字，就像这里做的那样，但这并非必须。一般而言，好的做法是使用唯一的名字，避免遮蔽已有变量。

除了用两个变量名调用一次 `intro` 之外，我们也可以调用两次 `intro`，如 `intro a` 后面跟 `intro b`。一般而言，每次带有 $n$ 个参数的 `intro` 调用会提取接下来的 $n$ 个量化变量。

`intro` 策略并不限于量化变量。在我们的证明脚本中，

```lean
intro ha hb
```

告诉 Lean 把假设 $a$ 和 $b$（来自 $a -> b -> dots$）移到局部语境中，并把这些假设称为 `ha` 和 `hb`。

确实，要证明一个蕴涵，只需把其左侧作为假设并证明其右侧。于是目标变为

$ a b : "Prop", h_a : a, h_b : b ⊢ a $

习惯上给假设名加上 `h` 前缀。

最后，策略

```lean
apply ha
```

告诉 Lean 把假设 $a$（名为 `ha`）与目标 $⊢ a$ 相匹配。由于 $a$ 与 $a$ 语法上相等，我们得到匹配。这就完成了证明。

非形式地说，用一种 reminiscent 纸笔数学的风格，我们可以如下写出证明：

#quote(block: true)[
  设 $a$ 和 $b$ 是命题。\
  假设（`ha`）$a$ 为真且（`hb`）$b$ 为真。\
  要证明 $a$，我们使用假设 `ha`。　□
]

（数学家大概会用 $(1)$ 和 $(2)$ 这样的数字标签，而不是信息丰富的名字来标记假设。）

回到 Lean 证明，我们可以通过把变量和假设声明为定理的参数来避免 `intro` 调用，如下所示：

```lean
theorem fst_of_two_props_params (a b : Prop) (ha : a) (hb : b) :
    a :=
  by apply ha
```

目标是

$ a b : "Prop", h_a : a, h_b : b ⊢ a $

定理的所有参数都立即在语境中可用。目标由 `apply ha` 证明，就像前面的例子一样。

下面是一个连续多次使用 `apply` 的例子：

```lean
theorem prop_comp (a b c : Prop) (hab : a → b) (hbc : b → c) :
     a → c :=
  by
     intro ha
     apply hbc
     apply hab
     apply ha
```

戴上数学家的帽子，我们可以把最后一个证明表述如下：

#quote(block: true)[
  假设（`ha`）$a$ 为真。\
  要证明 $c$，由假设 `hbc` 只需证明 $b$。\
  要证明 $b$，由假设 `hab` 只需证明 $a$。\
  要证明 $a$，我们使用假设 `ha`。　□
]

== 基本策略

`intro` 和 `apply` 是策略式证明的主食。其他基本策略包括 `exact`、`assumption`、`rfl` 和 `ac_rfl`。如果我们有足够耐心使用它们进行推理，而不诉诸更强的证明自动化，这些策略可以走得很远。它们也可以用来解决各种逻辑谜题。

下面，细大的方括号 `⟦ ⟧` 括起可选的语法。

=== `intro`

```lean
intro ⟦ name₁ ... nameₙ ⟧
```

`intro` 策略把目标命题中开头的 $forall$ 量化变量或开头的假设 $a -> dots$ 从目标的目标移到局部语境中。该策略接受一个可选参数，作为在语境中给变量或假设起的名字，覆盖默认名字。如果提供多个名字（即 $n > 1$），则移动多个变量或假设。

给定一个可证目标，`intro` 总是产生一个可证目标。因此它被称为*安全的*（safe）。

=== `apply`

```lean
apply theorem-or-hypothesis
```

`apply` 策略把目标的目标与指定定理或假设的结论相匹配，并把该定理或假设的前提作为新目标加入。匹配是在计算意义下进行的。

我们必须谨慎调用 `apply`，因为它可能把一个可证目标变成不可证的子目标。例如，如果目标是 $⊢ "True"$，而我们应用定理 $"False" -> "True"$，则结论 $"True"$ 与目标的目标 $"True"$ 匹配，最终得到不可证的子目标 $⊢ "False"$。我们说 `apply` 是*不安全的*。

=== `exact`

```lean
exact theorem-or-hypothesis
```

`exact` 策略把目标的目标与指定的定理或假设相匹配，从而证明目标。在这些情况下我们通常可以使用 `apply`，但 `exact` 更好地传达了我们的意图。

=== `assumption`

`assumption` 策略从局部语境中寻找一个与目标的目标匹配的假设，并应用它来证明目标。

=== `rfl`

`rfl` 策略证明形如 $⊢ l = r$ 的目标，其中两边 $l$ 和 $r$ 在计算意义下语法相等。计算首先是指定义的展开，但也包括匿名函数对参数的应用之归约等等。这些转换有传统的名称。主要转换列在下面，并附有在包含 `def double (n : ℕ) : ℕ := n + n` 的全局语境中的例子：

#table(
  columns: (auto, auto, 1fr),
  align: (left, left, left),
  stroke: none,
  inset: (x: 4pt, y: 3pt),
  [$alpha$ 转换], [$fun x ↦ f x = fun y ↦ f y = (fun x ↦ f x) = (fun y ↦ f y)$], [],
  [$beta$ 转换], [$(fun x ↦ f x) a = f a$], [],
  [$delta$ 转换], [$"double" 5 = 5 + 5$], [],
  [$zeta$ 转换], [$("let" n : NN := 2; n + n) = 4$], [],
  [$eta$ 转换], [$(fun x ↦ f x) = f$], [],
  [$iota$ 转换], [$"Prod.fst" (a, b) = a$], [],
)

反复地把转换作为从左到右的重写规则应用称为*归约*（reduction）；反向应用一次转换称为*展开*（expansion）。

简而言之，要证明 $⊢ l = r$，`rfl` 策略展开 $l$ 和 $r$ 中的定义，执行 $beta$ 归约及其他归约。如果在归约过程的某个时刻 $l$ 和 $r$ 变为语法相同，它就成功。通常，在数学家会说“按定义”的地方，`rfl` 就能成功。

=== `ac_rfl`

`ac_rfl` 类似于 `rfl`，但它可用于在结合律（如 $(a + b) + c = a + (b + c)$）和交换律（如 $a + b = b + a$）意义下推理。这适用于被注册为结合且交换的二元运算，例如算术类型上的 `+` 和 `*`，以及集合上的 $union$ 和 $inter$。我们将在第 3.6 节看到一个例子。

=== `sorry`

我们在第 2 章遇到的 `sorry` 证明命令可以在策略式证明的任何位置作为策略使用。它“证明”当前目标，但并不真正证明它。请谨慎使用。

== 关于联结词与量词的推理

在学会对自然数、列表或其他数据类型进行推理之前，我们必须先学会对 Lean 的逻辑联结词和量词进行推理。让我们从一个简单的例子开始：合取的交换律（$and$）。

```lean
theorem And_swap (a b : Prop) :
     a ∧ b → b ∧ a :=
  by
     intro hab
     apply And.intro
     apply And.right
     exact hab
     apply And.left
     exact hab
```

此时，我们建议你把光标移到 Visual Studio Code 中的例子上，观察证明状态序列。把光标放在每条命令上或紧随其后，就能看到该命令对这一行的影响。对于最后一行，Lean 只是报告“No goals”。

这个证明是典型的 `intro`–`apply`–`exact` 混合。它使用定理

$ "And.intro" : ?a -> ?b -> ?a and ?b $
$ "And.left" : ?a and ?b -> ?a $
$ "And.right" : ?a and ?b -> ?b $

其中问号（$?$）表示可以被实例化的变量——例如通过把目标的目标与定理的结论匹配。这些称为*元变量*（metavariables）。

上面的三个定理是与合取相关联的引入规则和两条消去规则。逻辑符号（如 $and$）的*引入规则*是一个结论以该符号为最外层符号的定理。对偶地，*消去规则*在某个假设中含有该符号。对于每个逻辑符号，引入规则告诉我们如何证明一个以该符号为最外层位置的命题。相反，消去规则告诉我们这样的命题必定是如何被证明的。

在上面的证明中，我们应用 $and$ 的引入规则来证明目标 $⊢ b and a$，并应用两条消去规则从假设 $a and b$ 中提取 $b$ 和 $a$。我们通过使用所谓的引入规则来在 $⊢ b and a$ 中“消去”$and$，听起来可能有些奇怪。术语是反的，因为我们的证明是反向的。

问号也可能出现在目标中。它们表示可以任意实例化的变量。在上面证明的中间，就在策略 `apply And.right` 之后，我们有目标

$ a b : "Prop", h_a b : a and b ⊢ ?"left.a" and b $

其中 $?"left.a"$ 是一个元变量。策略 `exact hab` 把（目标中的）$?"left.a"$ 与（`hab` 中的）$a$ 匹配。用于实例化变量以使两个项语法相等的过程称为*合一*（unification）。匹配是合一的一个特例，其中两个项之一不含变量，就像这里。

顺便说一句，每当目标中出现元变量时，也会出现额外的子目标，每个元变量的类型作为一个子目标（如 $⊢ "Prop"$）。这些令人困惑的子目标只是提醒我们，需要用具有正确类型的项来实例化元变量。我们通常可以忽略这些子目标。一旦元变量被实例化（通常是在我们解决另一个子目标时），与它关联的子目标也会消失。

在 Lean 中，合一是在计算意义下进行的。例如，项 $(fun x ↦ ?m) a$ 和 $b$ 可以通过取 $?m := b$ 来合一，因为 $(fun x ↦ b) a$ 和 $b$ 在 $beta$ 转换意义下语法相等。

下面是定理 `And_swap` 的另一个证明：

```lean
theorem And_swap_braces :
     ∀a b : Prop, a ∧ b → b ∧ a :=
  by
     intro a b hab
     apply And.intro
     · exact And.right hab
     · exact And.left hab
```

该定理的陈述方式不同，$a$ 和 $b$ 是 $forall$ 量化的变量，而不是定理的参数。逻辑上这是等价的，但在证明中我们必须除了 `hab` 之外再引入 $a$ 和 $b$。

另一个区别是在子证明前使用了项目符号（$·$）。当我们面临两个或更多待证明的目标时，通常的良好风格是在每个子证明前加一个圆点。$·$ 策略组合子聚焦于第一个子目标；随后的策略必须证明它。在我们的例子中，`apply And.intro` 策略产生两个子目标 $⊢ b$ 和 $⊢ a$。

第三个区别是我们现在通过并置，直接把 `And.right` 和 `And.left` 应用于假设 $a and b$，分别得到 $b$ 和 $a$，而不是等待定理的前提作为新子目标出现。这是在原本反向的证明中的一小步正向推进。同样的语法既用于消去（即证明）一个假设，也用于实例化 $forall$ 量词。这种方法的一个好处是我们避免了可能令人困惑的 $?"left.a"$ 元变量。

在下一个例子中，我们用并置来实例化一个 $forall$ 量词：

```lean
theorem f5_if (h : ∀n : ℕ, f n = n) :
    f 5 = 5 :=
  by exact h 5
```

如果 `h` 是定理 $forall n, f n = n$，那么 `h 5` 就是定理 $f 5 = 5$。

析取（$or$）的引入和消去规则如下：

$ "Or.inl" : forall b : "Prop", ?a -> ?a or b $
$ "Or.inr" : forall b : "Prop", ?a -> b or ?a $
$ "Or.elim" : ?a or ?b -> (?a -> ?c) -> (?b -> ?c) -> ?c $

`Or.inl`（“左引入”）和 `Or.inr`（“右引入”）中的 $forall$ 量词可以通过把定理名直接应用于我们想要实例化的值来实例化，即通过简单的并置。因此，`Or.inl False` 对应于定理 $?a -> ?a or "False"$。这是正向风格。

或者，我们可以在形如 $dots ⊢ c or d$ 的目标上调用 `apply Or.inl`。这在定理中设置 $?a := c$ 和 $?b := d$。新的子目标是 $dots ⊢ c$。这是反向风格。

`Or.inl` 和 `Or.inr` 都是不安全的：如果你应用了二者中错误的一个，或者在证明中过早应用其中任何一个，就可能得到不可证的子目标。考虑可证目标 $⊢ "True" or "False"$：应用 `Or.inr` 会产生不可证子目标 $⊢ "False"$，这就很容易看出。

`Or.elim` 规则乍看之下可能反直觉。本质上，它说的是：如果我们有 $a or b$，那么要证明任意的 $c$，只需在 $a$ 成立时证明 $c$，并在 $b$ 成立时证明 $c$。你可以把 $(?a -> ?c) -> (?b -> ?c) -> ?c$ 看作一种巧妙的技巧，只用蕴涵来表达析取的含义。

等价（$↔$）的引入和消去规则如下：

$ "Iff.intro" : (?a -> ?b) -> (?b -> ?a) -> (?a ↔ ?b) $
$ "Iff.mp" : (?a ↔ ?b) -> ?a -> ?b $
$ "Iff.mpr" : (?a ↔ ?b) -> ?b -> ?a $

存在量化（$exists$）的引入和消去规则是

$ "Exists.intro" : forall w, (?P w -> (exists x, ?P x)) $
$ "Exists.elim" : (exists x, ?P x) -> (forall a, ?P a -> ?c) -> ?c $

$exists$ 的引入规则可用于用一个*见证*（witness）——使量词主体为真的一个值——来实例化存在量词。例如：

```lean
theorem Exists_double_iden :
     ∃n : ℕ, double n = n :=
  by
     apply Exists.intro 0
     rfl
```

同样，我们以正向方式实例化一个 $forall$ 量词：`Exists.intro 0` 是定理 $?P 0 -> (exists x, ?P x)$。该规则是不安全的：为 $x$ 选择错误的见证会导致不可证的目标。例如，如果目标是 $⊢ exists n, n > 5$，而我们取 $3$ 作为见证，就得到不可证子目标 $⊢ 3 > 5$。

$exists$ 的消去规则让人想起 $or$ 的消去规则。确实，把量化 $exists n, ?P n$ 看作一个可能无穷的析取 $?P 0 or ?P 1 or dots$ 是富有成效的。类似地，$forall n, ?P n$ 可以看作 $?P 0 and ?P 1 and dots$。

对于真（$"True"$），只有引入规则：

$ "True.intro" : "True" $

真不携带任何信息。如果它作为假设出现，就完全无用，也没有消去规则能从中提取任何信息。第 3.8 节描述的 `clear` 策略可用于移除这种无用的假设。

对偶地，对于假（$"False"$），只有消去规则：

$ "False.elim" : "False" -> ?a $

没有办法证明假，但如果我们以某种方式从某处得到它（例如从假设中得到），那么就可以推出 ?anything。

事实上，否定（$"Not"$）是用蕴涵和假来定义的：$¬a$ 缩写为 $a -> "False"$。直观上，它们意思相同。我们可以把“非 $a$”理解为“$a$ 会推出某种荒谬的东西（因此不是 $a$）”。

Lean 的逻辑是经典的，支持排中律和反证法：

$ "Classical.em" : forall a : "Prop", a or ¬a $
$ "Classical.byContradiction" : (¬?a -> "False") -> ?a $

蕴涵（$arrow.r$）和全称量化（$forall$）是著名的“没有叫的狗”。它们没有引入或消去规则。相反，对两者而言，`intro` 策略是引入原理，而应用（如在 λ 演算中）是消去原理。例如，给定定理 `hab : a → b` 和 `ha : a`，应用 `hab ha` 就是陈述 $b$ 的定理。

对于涉及联结词和量词的逻辑谜题，我们提倡一种“无脑的”“电子游戏”式推理风格，主要依赖 `intro` 和 `apply` 等基本策略。下面是一些常常有效的策略：

- 如果目标的目标是蕴涵 $P -> Q$，调用 `intro hP` 把 $P$ 移入你的假设：$dots, h_P : P ⊢ Q$。
- 如果目标的目标是全称量化 $forall x : sigma, Q$，调用 `intro x` 把 $x$ 移入局部语境：$dots, x : sigma ⊢ Q$。
- 寻找一个定理或假设，其结论与目标的目标具有相同形状（可能包含可匹配的变量），并应用它。例如，如果目标的目标是 $Q$，而你有一个形如 `hPQ : P → Q` 的定理或假设，试试 `apply hPQ`。
- 否定的目标 $⊢ ¬P$ 在计算意义下与 $⊢ P -> "False"$ 语法相等，因此你可以调用 `intro hP` 产生子目标 $h_P : P ⊢ "False"$。通过调用 `rw [Not]`（在第 3.5 节描述）展开否定的定义，常常是个好策略。
- 有时进入 `apply False.elim` 把目标替换为 $"False"$ 可以取得进展。下一步，你通常会应用一个形如 $P -> "False"$ 或 $¬P$ 的定理或假设。
- 当你面对多个选择时（例如在 `Or.inl` 和 `Or.inr` 之间），记住你做了哪些选择，并在到达死胡同或感到没有进展时回溯。
- 如果你怀疑可能已到达死胡同，检查目标在给定假设下是否确实可证。即使你从一个可证的定理陈述开始，当前目标也可能是不可证的（例如，如果你应用了不安全的规则）。

== 关于等式的推理

等式（$=$）也是一个基本逻辑常量。它由以下引入和消去规则刻画：

$ "Eq.refl" : forall a, a = a $
$ "Eq.symm" : ?a = ?b -> ?b = ?a $
$ "Eq.trans" : ?a = ?b -> ?b = ?c -> ?a = ?c $
$ "Eq.subst" : ?a = ?b -> ?P ?a -> ?P ?b $

前三个定理是引入规则，说明 $=$ 是一个等价关系。第四个定理是消去规则，允许我们在任意语境中把相等的东西替换为相等的东西，该语境由元变量 $?P$ 表示。

一个例子将展示其中一些规则的作用。下面，我们应用 `Eq.trans` 和 `Eq.symm`，用等式 $a = b$ 和 $c = b$ 证明 $a = c$：

```lean
theorem Eq_trans_symm {α : Type} (a b c : α)
       (hab : a = b) (hcb : c = b) :
     a = c :=
  by
     apply Eq.trans
     · exact hab
     · apply Eq.symm
       exact hcb
```

由于以这种方式重写是如此常见的操作，Lean 提供了一个 `rw` 策略来达到同样的结果。如果 `rfl` 适用，该策略也会应用它：

```lean
theorem Eq_trans_symm_rw {α : Type} (a b c : α)
        (hab : a = b) (hcb : c = b) :
      a = c :=
   by
      rw [hab]
      rw [hcb]
```

关于解析的一点说明：等式的结合比逻辑联结词更紧。因此，$a = b and c = d$ 被读作 $(a = b) and (c = d)$。

== 重写策略

重写策略 `rw` 及其亲属 `simp` 把相等的东西替换为相等的东西。它们把等式用作从左到右的重写规则，把左侧的出现替换为右侧。

默认情况下，它们作用于目标的目标，但也可以用来重写用 `at` 关键字指定的假设：

- `at h₁ … hₙ`：重写指定的假设；
- `at *`：重写所有假设和目标。

=== `rw`

```lean
rw [theorem-or-constant₁, ..., theorem-or-constantₙ] ⟦ at position ⟧
```

`rw` 策略使用一个或多个等式作为从左到右的重写规则来重写目标。它搜索与第一个等式左侧匹配的第一个子项；一旦找到，该子项的所有出现都被替换为右侧。如果等式含有变量，这些变量会按需实例化。若要反向使用一个定理，即作为从右到左的重写规则，在定理名前面放一个短左箭头（$arrow.l$）。如果指定了多个等式，它们依次被应用。

因此，给定定理 `hg : ∀x, g x = f x` 和目标 $⊢ h (f a) (g b) (g c)$，策略 `rw [hg]` 产生子目标 $⊢ h (f a) (f b) (g c)$，而 `rw [←hg]` 产生子目标 $⊢ h (g a) (g b) (g c)$。

除了定理，也可以指定常量的名字。这会尝试使用该常量的某条定义等式作为重写规则。

=== `simp`

```lean
simp ⟦ at position ⟧
```

`simp` 策略使用一组标准重写规则（称为 *simp 集*）穷尽地重写目标。simp 集中的每个等式都用作从左到右的重写规则。simp 集包含关于预定义符号（例如算术和列表运算符）的各种规则，并且可以通过在合适的定理上放置 `@[simp]` 属性来扩展。

```lean
simp [theorem-or-constant₁, ..., theorem-or-constantₙ] ⟦ at position ⟧
```

对于上面的 `simp` 变体，指定的定理被临时加入 simp 集。在定理列表中，星号（`*`）可以用来代表所有假设。定理名前的负号（`-`）把该定理临时从 simp 集中移除。一个强大的咒语是 `simp [*] at *`：它既化简假设，又用结果来化简目标的目标。

给定定理 `hg : ∀x, g x = f x` 和目标 $⊢ h (f a) (g b) (g c)$，策略 `simp [hg]` 产生子目标 $⊢ h (f a) (f b) (f c)$，其中 $g b$ 和 $g c$ 都被重写了。除了定理，也可以指定常量的名字。这会临时把该常量的定义等式加入 simp 集。

此时，你可能会问：“那么 `simp` 究竟做什么？”当然，你可以研究源代码或查阅科学文献。但这可能不是利用时间的最有效方式。事实上，即使是证明助手的专家用户也不完全理解他们日常使用的策略的行为。最成功的用户采取一种放松的、运动式的态度：依次尝试策略，并研究出现的子目标（如果有的话），看看是否走在正确的道路上。

随着你继续使用 `simp` 和其他策略，你会对它们擅长处理哪类目标形成一些直觉。这是交互式定理证明只能通过实践来学习的众多原因之一。通常，你不会完全理解 Lean 做了什么——为什么一个策略成功或失败。定理证明有时会非常令人沮丧。印在《银河系漫游指南》封面上的大号友好字母的建议在这里适用：不要恐慌。

== 数学归纳法证明

`induction` 策略对归纳类型的值执行*结构归纳*（structural induction）。结构归纳意味着归纳遵循归纳类型的结构。对于由 $"Nat.zero"$ 和 $"Nat.succ"$ 构造的自然数，结构归纳对应于标准数学归纳法：要证明 $p n$，只需证明 $p 0$ 和 $forall k, p k -> p (k + 1)$。有了 `induction`，我们就可以对第 2.2 节中通过递归定义的加法和乘法运算进行推理。

加法是在其第二个参数上递归定义的。我们将证明两个定理 `add_zero` 和 `add_succ`，它们给我们提供在第一个参数上递归的替代等式。我们从 `add_zero` 开始：

```lean
theorem add_zero (n : ℕ) :
     add 0 n = n :=
  by
     induction n with
     | zero       => rfl
     | succ n' ih => simp [add, ih]
```

`induction` 策略后面跟两个子证明，由它们对应的构造子标识。此外，特定于子证明的任何变量或假设都可以在构造子名字后显式命名。

第一个分支标记为 `zero`，对应于基例 $⊢ op("add") 0 0 = 0$。第二个分支标记为 `succ`，对应于归纳步

$ n' : NN, i h : op("add") 0 n' = n' ⊢ op("add") 0 ("Nat.succ" n') = "Nat.succ" n' $

在 `succ` 后指定的名字 `n'` 和 `ih` 分别是给 $"Nat.succ"$ 的参数和归纳假设起的名字。其他名字也可以，但习惯上把归纳假设称为 `ih`。

我们可以继续通过结构归纳证明定理：

```lean
theorem add_succ (m n : ℕ) :
      add (Nat.succ m) n = Nat.succ (add m n) :=
   by
      induction n with
      | zero       => rfl
      | succ n' ih => simp [add, ih]

theorem add_comm (m n : ℕ) :
      add m n = add n m :=
   by
      induction n with
      | zero       => simp [add, add_zero]
      | succ n' ih => simp [add, add_succ, ih]

theorem add_assoc (l m n : ℕ) :
      add (add l m) n = add l (add m n) :=
   by
      induction n with
      | zero       => rfl
      | succ n' ih => simp [add, ih]
```

一旦我们证明了一个二元运算符是交换且结合的，让 Lean 的自动化（尤其是 `ac_rfl`）知道这一点是个好主意。以下命令为 `add` 做到这一点：

```lean
instance Associative_add : Std.Associative add :=
  { assoc := add_assoc }

instance Commutative_add : Std.Commutative add :=
  { comm := add_comm }
```

（`instance` 机制将在第 5 章解释。）下面的例子使用 `ac_rfl` 策略在 `add` 的结合律和交换律意义下推理：

```lean
theorem mul_add (l m n : ℕ) :
      mul l (add m n) = add (mul l m) (mul l n) :=
   by
      induction n with
      | zero       => rfl
      | succ n' ih =>
        simp [add, mul, ih]
        ac_rfl
```

这里有一些进行归纳证明的提示：

- 通常有益的做法是按照目标中出现的某个函数的定义结构来做归纳。特别是，如果一个函数在其第 $n$ 个参数上递归定义，那么在该参数上做归纳可能是有意义的。
- 如果归纳的基例很难，这通常表明选错了变量，或者应该先证明某些定理。

== 归纳策略

上面我们已经看到了 `induction` 策略的实际使用。作为参考，下面给出它的完整语法。一般而言，本指南正文中介绍的每个策略都伴随一个称为“X 策略”的小节中的句法描述。

=== `induction`

```lean
induction term with
| constructor₁ names₁ => tactics₁
    ...
| constructorₙ namesₙ => tacticsₙ
```

`induction` 策略对指定的项执行结构归纳。这产生的子目标数量等于该项类型定义中的构造子数量。归纳假设作为假设出现在对应于递归构造子（如 $"Nat.succ"$ 或 $"List.cons"$）的子目标中。可选的名字 `names₁, …, namesₙ` 用于任何新出现的变量或假设。

== 清理策略

以下策略帮助我们清理目标。到目前为止还不需要它们，但它们在证明探索过程中可能会有帮助。

=== `clear`

```lean
clear variable-or-hypothesis₁ ... variable-or-hypothesisₙ
```

`clear` 策略移除指定的变量和假设，只要它们没有在目标的其它地方被使用。

=== `rename`

```lean
rename type-of-variable-or-proposition-of-hypothesis => new-name
```

`rename` 策略更改变量或假设的名字。

== 本章新引入的 Lean 构造汇总

#table(
  columns: (auto, 1fr),
  align: (left, left),
  stroke: 0.5pt + luma(180),
  inset: 6pt,
  table.header([*属性*], [*说明*]),
  [`@[simp]`], [把一个定理加入 simp 集],
  table.header([*证明命令*], [*说明*]),
  [`by`], [开始一个策略式证明],
  table.header([*策略*], [*说明*]),
  [`ac_rfl`], [在结合律和交换律意义下证明 $l = r$],
  [`apply`], [把目标的目标与定理的结论匹配],
  [`assumption`], [使用假设证明目标],
  [`clear`], [从目标中移除变量或假设],
  [`exact`], [使用指定定理证明目标],
  [`induction`], [对归纳类型的变量执行结构归纳],
  [`intro`], [把 $forall$ 量化变量移入目标的假设],
  [`rename`], [重命名变量或假设],
  [`rfl`], [在计算意义下证明 $l = r$],
  [`rw`], [使用给定定理作为重写规则重写一次],
  [`simp`], [使用预注册重写规则集穷尽地重写],
  [`sorry`], [代表缺失的证明],
  table.header([*策略组合子*], [*说明*]),
  [`·`], [聚焦于第一个子目标；需要证明该子目标],
)
