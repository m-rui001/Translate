#import "style.typ": *

= 正向证明

策略式证明是反向工作的：它们从目标出发，把目标归约到现有定理和假设。但常常以正向方式工作也很有意义：从现有定理和假设出发，一步一步地向目标推进。*结构化证明*（structured proofs）是支持这种推理的风格。策略式证明往往更容易写但更难读。大多数用户会结合两种风格，视情况选用最合适的一种。结构化证明较高的可读性使它们受到一些用户的欢迎。

结构化证明是撒在 Lean 证明项上的语法糖。它们使用 `assume`、`have`、`let` 和 `show` 等关键字来模仿纸笔证明。所有 Lean 证明，无论是策略式的还是结构化的，在内部都会归约为证明项。我们在第 3 章已经见过一些样本：给定假设 `ha : a` 和 `hab : a → b`，项 `hab ha` 是命题 $b$ 的一个证明项，我们写作 `hab ha : b`。定理和假设的名字（如 `ha` 和 `hab`）也是证明项。进一步推进这个想法，给定 `hbc : b → c`，我们可以为命题 $c$ 构造证明项 `hbc (hab ha)`。我们可以把 `hab` 看作把 $a$ 的证明转换为 $b$ 的证明的函数，`hbc` 类似。

结构化证明是 Lean 的默认风格。它们可以在策略模式之外使用。要进入策略模式，必须使用 `by` 命令。

本节涵盖的概念在 *Theorem Proving in Lean 4* [13] 第 2 至 4 章中有更详细的描述。Nederpelt 和 Geuvers 的教材 [22] 是另一个有用的参考。

== 结构化证明

作为第一个例子，考虑下面的结构化证明：

```lean
theorem fst_of_two_props :
    ∀a b : Prop, a → b → a :=
  fix a b : Prop
  assume ha : a
  assume hb : b
  show a from
    ha
```

每个由 $forall$ 量词约束的变量以及每个蕴涵的假设，都在证明中使用 `fix` 和 `assume` 命令显式引入。可以同时引入多个变量。我们经常省略变量的类型，特别是当可以从名字猜出时；不过，为了增加可读性，我们总是把命题完整写出并每行写一个——毕竟可读性正是结构化风格的主要潜在优势之一。末尾的 `show ... from` 命令为了可读性重复待证明的命题，并在关键字 `from` 之后给出证明。此时的目标是 $a b : "Prop", h_a : a, h_b : b ⊢ a$。

非形式地，我们可以如下写出证明：

#quote(block: true)[
  固定一些命题 $a$ 和 $b$。\
  假设（`ha`）$a$ 和（`hb`）$b$ 为真。\
  我们必须证明 $a$。这由 `ha` 平凡地推出。　□
]

有些作者会在“命题”前插入“任意的但固定的”这样的限定语，或者写“设 $a$ 和 $b$ 是某些命题”。所有这些变体都是等价的。而不用“□”，我们也可以写“QED”来结束证明。

上面的 Lean 证明有些不典型，因为目标的目标出现在假设中。通常，我们必须执行一些中间推理步骤，本质上形如“由某某，我们有某某”。在 Lean 中，每个中间步骤都采取一条 `have` 命令的形式，如下面的例子：

```lean
theorem prop_comp (a b c : Prop) (hab : a → b) (hbc : b → c) :
    a → c :=
  assume ha : a
  have hb : b :=
    hab ha
  have hc : c :=
    hbc hb
  show c from
    hc
```

非形式地：

#quote(block: true)[
  假设（`ha`）$a$ 为真。\
  由 `ha` 和 `hab`，我们有（`hb`）$b$。\
  由 `hb` 和 `hbc`，我们有（`hc`）$c$。\
  我们必须证明 $c$。这由 `hc` 平凡地推出。　□
]

注意这是一个正向证明：它一次一个定理地从假设 $a$ 推进到期望的定理 $c$。肯定前件式（“由 $a$ 和 $a -> b$，推出 $b$”）通过简单的并置表达（如 `hab ha`）。

一般而言，`fix`–`assume`–`show` 骨架重复定理的陈述。我们经常按照目标中的约束变量来命名固定的变量，就像这里做的那样，但这并非必须。此外，好的做法是避免遮蔽已有变量。在最后一个 `fix` 或 `assume` 与 `show` 之间，我们可以有任意多条 `have` 命令，取决于我们想让论证有多详细。细节可以增加可读性，但提供太多可能会让读者不堪重负。

`have` 命令的语法与 `theorem` 相似，但出现在结构化证明内部。我们也可以把 `have` 看作一个定义。在 `have hb : b := hab ha` 中，右侧 `hab ha` 是 $b$ 的一个证明项，左侧 `hb` 被定义为该证明项的同义词。从那时起，`hb` 和 `hab ha` 可以互换使用。由于 `hb` 和 `hc` 只用了一次，而且它们的证明非常短，专家倾向于把它们内联，将 `hc` 替换为 `hbc hb`，再将其中的 `hb` 替换为 `hab ha`，得到

```lean
theorem prop_comp_inline (a b c : Prop) (hab : a → b)
    (hbc : b → c) :
  a → c :=
  assume ha : a
  show c from
    hbc (hab ha)
```

典型的结构化证明具有如下 `fix`–`assume`–`have`–`show` 格式：

```lean
theorem hr :
    ∀(c₁ : σ₁) ... (cₗ : σₗ), P₁ → ... → Pₘ → R :=
  fix (c₁ : σ₁) ... (cₗ : σₗ)
  assume h₁ : P₁
    ...
  assume hₘ : Pₘ
  have k₁ : Q₁ := ...
    ...
  have kₙ : Qₙ := ...
  show R from ...
```

== 结构化构造

上一节介绍了写结构化证明的主要命令：`fix`、`assume`、`have` 和 `show`。现在我们更系统地回顾结构化证明的组成部分。

=== 定理或假设

除了 `sorry` 之外，最简单的结构化证明就是定理或假设的名字。如果我们有

```lean
theorem two_add_two_Eq_four :
    2 + 2 = 4 :=
  by ...
```

那么定理名 `two_add_two_Eq_four` 以后可以用作 $2 + 2 = 4$ 的证明。例如：

```lean
theorem this_time_with_feeling :
    2 + 2 = 4 :=
  two_add_two_Eq_four
```

我们可以向定理传递参数，以实例化 $forall$ 量词并解除假设。假设定理 `add_comm (m n : ℕ) : add m n = add n m` 可用，并且我们想证明它的实例 `add 0 n = add n 0`。这可以通过定理名和两个参数干净地实现：

```lean
theorem add_comm_zero_left (n : ℕ) :
    add 0 n = add n 0 :=
  add_comm 0 n
```

这等价于策略式证明 `by exact add_comm 0 n`，但更简洁。可以把 `exact` 策略看作 `by` 的逆操作。为什么进入策略模式只是为了立刻离开它呢？

与 `exact` 和 `apply` 一样，定理或假设的陈述与当前目标在计算意义下匹配。这提供了一些灵活性。

=== `fix`

```lean
fix names : type
```

`fix` 命令把 $forall$ 量化的变量从目标的目标移到局部语境中。它是 `intro` 策略的结构化版本。

注意，Lean 中固定变量的标准策略是 `fun`。我们更喜欢使用由 LoVelib 提供的 `fix`，作为更可读的替代品。我们会保留 `fun` 用于指定匿名函数。

=== `assume`

```lean
assume name : proposition
```

`assume` 命令把目标命题中的开头假设移到局部语境中。它可以看作 `intro` 策略的结构化版本。

注意，Lean 中陈述假设的标准策略是 `fun`。我们更喜欢使用由 LoVelib 提供的 `assume`，作为更可读的替代品。我们会保留 `fun` 用于指定匿名函数。

=== `have`

```lean
have name : proposition :=
  proof
```

`have` 命令让我们陈述并证明一个中间定理，它可以引用先前 `fix`、`assume` 和 `have` 引入的名字。证明可以是策略式的或结构化的。一般而言，我们倾向于用结构化证明来勾勒主要论证，而用策略式证明来证明子目标或无趣的中间步骤。另一种混合出现在向定理名传递参数时。例如，给定 `hab : a → b` 和 `ha : a`，策略 `exact hab ha` 将证明目标 $⊢ b$。这里 `hab ha` 是嵌套在策略中的证明项。

=== `let`

```lean
let name : type := term
```

`let` 命令引入一个新的局部定义。它可以用来给一个在证明后面出现多次的复杂对象命名。它类似于 `have`，但用于可计算的数据，而非证明。展开或引入 `let` 对应于 $zeta$ 转换（第 3.2 节）。

构造 `let name : type := term` 后面必须跟一个换行或分号（`;`）。

=== `show`

```lean
show proposition from
  proof
```

`show` 命令让我们重复待证明的目标，这作为文档可能有用。它还允许我们以在计算意义下语法相等的形式重述目标。如果不想重复目标且不需要重述它，可以简单地写 `proof`，而不是语法 `show proposition from proof`。证明可以是策略式的或结构化的。

== 关于联结词与量词的正向推理

以正向方式关于逻辑联结词和量词进行推理，使用与策略模式下相同的引入和消去规则（第 3.3 节）。几个例子就能让人领略其风味。让我们从合取开始：

```lean
theorem And_swap (a b : Prop) :
    a ∧ b → b ∧ a :=
  assume hab : a ∧ b
  have ha : a :=
    And.left hab
  have hb : b :=
    And.right hab
  show b ∧ a from
    And.intro hb ha
```

即使不知道 `And.left` 等含义的读者也能理解：我们从 $a and b$ 中提取 $a$ 和 $b$，再把它们作为 $b and a$ 放回去。数学家理解这个证明大概会比理解其策略式对应物更容易：

```lean
theorem And_swap_tactical (a b : Prop) :
     a ∧ b → b ∧ a :=
  by
     intro hab
     apply And.intro
     apply And.right
     exact hab
     apply And.left
     exact hab
```

一般而言，反向证明更容易“无脑地”推导出来，而且证明助手提供的大部分自动化都是反向工作的。这很合理：想象你是正在调查谋杀案的 Marple 小姐或 Hercule Poirot。反向调查会从犯罪现场开始，试图提取可能把少数嫌疑人联系到犯罪的线索。相反，正向调查可能会从询问多达八十亿人开始，以确定他们是否有不在场证明。哪种方法更可能成功？

接下来的例子涉及*单点规则*（one-point rules）。这些定理可以在约束变量实际上只能取一个值时用来消去量词。例如，命题 $forall n, n = 666 -> op("beast") >= n$ 可以化简为 $op("beast") >= 666$。下面的定理证明了这种化简的合理性：

```lean
theorem Forall.one_point {α : Type} (t : α) (P : α → Prop) :
    (∀x, x = t → P x) ↔ P t :=
  Iff.intro
    (assume hall : ∀x, x = t → P x
     show P t from
       by
         apply hall t
         rfl)
    (assume hp : P t
     fix x : α
     assume heq : x = t
     show P x from
       by
         rw [heq]
         exact hp)
```

这个证明看起来可能令人生畏，但开发起来并不难。关键是每次前进一步。起初，我们观察到目标是一个等价式，于是写下

```lean
Iff.intro (_) (_)
```

其中 `Iff.intro` 是 $↔$ 的引入规则（第 3.3 节）。这两个占位符对于使证明良构很重要。我们使用括号是因为强烈怀疑子证明会是非平凡的。因为证明本质上是项，而项本质上是程序，我们在第 1.4 节给出的建议在这里同样适用，mutatis mutandis：

#quote(block: true)[
  关键思想是：证明在任何时候都应语法正确。我们在 Visual Studio Code 中看到的红色下划线应当只出现在占位符下面。一般而言，证明开发的一条良好原则是：从能编译的证明开始，做尽可能小的修改以获得一个能编译的新证明，如此重复，直到证明完成。
]

把鼠标悬停在第一个占位符上会使相应的子目标出现。我们可以看到 Lean 期望一个 $⊢ (forall x, x = t -> P x) -> P t$ 的证明，于是我们提供一个合适的骨架。蕴涵的结构化证明由一个 `assume` 后跟一个 `show` 组成：

```lean
Iff.intro
  (assume hall : ∀x, x = t → P x
   show P t from
     _)
  (_)
```

剩下的每个占位符都可以用结构化证明或策略式证明替换。要消去第一个占位符，我们进入策略模式，把假设 $forall x, x = t -> P x$ 的实例 $t = t -> P t$ 应用于目标 $⊢ P t$。这留下证明义务 $t = t$，我们用 `rfl` 策略解除：

```lean
Iff.intro
  (assume hall : ∀x, x = t → P x
   show P t from
     by
       apply hall t
       rfl))
  (_)
```

第二个占位符代表 $⊢ P t -> forall x, x = t -> P x$。要消去它，我们为第一个蕴涵的假设写 `assume`，为 $forall$ 写 `fix`，为第二个蕴涵的假设写 `assume`，为结论写 `show`：

```lean
  (assume hp : P t
   fix x : α
   assume heq : x = t
   show P x from
     _)
```

`show` 的证明是策略式的：我们把 $⊢ P x$ 中的 $x$ 重写为 $t$，得到 $⊢ P t$，它与假设 `hp` 匹配：

```lean
  (assume hp : P t
   fix x : α
   assume heq : x = t
   show P x from
     by
       rw [heq]
       exact hp)
```

让我们检查单点规则在我们的动机例子中是否确实有效：

```lean
theorem beast_666 (beast : ℕ) :
    (∀n, n = 666 → beast ≥ n) ↔ beast ≥ 666 :=
  Forall.one_point _ _
```

它有效。除了 `Forall.one_point _ _`，我们也可以写 `Forall.one_point 666 (fun m ↦ beast ≥ m)`。

最后，$exists$ 的单点规则演示了如何在结构化证明中使用 $exists$ 的引入和消去规则：

```lean
theorem Exists.one_point {α : Type} (t : α) (P : α → Prop) :
    (∃x : α, x = t ∧ P x) ↔ P t :=
  Iff.intro
    (assume hex : ∃x, x = t ∧ P x
     show P t from
       Exists.elim hex
         (fix x : α
          assume hand : x = t ∧ P x
          have hxt : x = t :=
            And.left hand
          have hpx : P x :=
            And.right hand
          show P t from
            by
              rw [←hxt]
              exact hpx))
    (assume hp : P t
     show ∃x : α, x = t ∧ P x from
       Exists.intro t
         (have tt : t = t :=
            by rfl
          show t = t ∧ P t from
            And.intro tt hp))
```

尽管证明看起来可能让人不知所措，但它大多是在没有太多思考的情况下，使用与 $forall$ 单点规则证明相同的过程开发出来的。

首先，我们使用 $↔$ 的引入规则：

```lean
Iff.intro (_) (_)
```

对于第一个占位符，我们必须在假设 $exists x : alpha, x = t and P x$ 下提供 $P t$ 的证明。因此，我们把证明骨架展开为

```lean
Iff.intro
  (assume hex : ∃x : α, x = t ∧ P x
   show P t from
     _)
  (_)
```

此时，我们想从假设 `hex` 中提取 $x$ 的见证。为此，我们使用 $exists$ 的消去规则：

```lean
Iff.intro
  (assume hex : ∃x : α, x = t ∧ P x
   show P t from
     Exists.elim hex (_))
  (_)
```

第一个占位符要求证明子目标 $⊢ forall x, x = t and P x -> P t$。我们勾勒一个：

```lean
Iff.intro
  (assume hex : ∃x : α, x = t ∧ P x
   show P t from
     Exists.elim hex
       (fix x : α
        assume hand : x = t ∧ P x
        show P t from
          _))
  (_)
```

注意子证明如何镜像子目标：`fix` 对应 $forall$，`assume` 对应 $arrow.r$ 的假设，`show` 对应 $arrow.r$ 的结论。现在我们可以访问见证 $x$ 及其特征性质 $x = t and P x$。

接下来，我们使用 `have` 命令和 $and$ 的消去规则（`And.left` 和 `And.right`）提取 $x = t and P x$ 的两个合取项：

```lean
Iff.intro
  (assume hex : ∃x : α, x = t ∧ P x
   show P t from
     Exists.elim hex
       (fix x : α
        assume hand : x = t ∧ P x
        have hxt : x = t :=
          And.left hand
        have hpx : P x :=
          And.right hand
        show P t from
          _))
  (_)
```

现在我们可以尝试证明 $P t$。我们把目标中的 $t$ 重写为 $x$，并应用假设 $P x$：

```lean
Iff.intro
  (assume hex : ∃x : α, x = t ∧ P x
   show P t from
     Exists.elim hex
       (fix x : α
        assume hand : x = t ∧ P x
        have hxt : x = t :=
          And.left hand
        have hpx : P x :=
          And.right hand
        show P t from
          by
             rw [←hxt]
             exact hpx))
  (_)
```

对于剩下的占位符，我们先依据子目标 $⊢ P t -> exists x : alpha, x = t and P x$ 提供一个证明骨架：

```lean
  (assume hp : P t
   show ∃x : α, x = t ∧ P x from
     _)
```

然后我们使用 $exists$ 的引入规则提供见证 $t$：

```lean
  (assume hp : P t
   show ∃x : α, x = t ∧ P x from
     Exists.intro t (_))
```

接下来是更多样板代码：

```lean
  (assume hp : P t
   show ∃x : α, x = t ∧ P x from
     Exists.intro t
       (show t = t ∧ P t from
          _))
```

最后一个合取 $t = t and P t$ 很容易证明：其左侧由自反性推出，其右侧就是假设 `hp`。最后，我们得到

```lean
  (assume hp : P t
   show ∃x : α, x = t ∧ P x from
     Exists.intro t
       (have tt : t = t :=
          by rfl
        show t = t ∧ P t from
          And.intro tt hp))
```

为了开发上述结构化证明，我们使用的程序与展示一个类型的居民（第 1.4 节）大致相同，把函数箭头理解为蕴涵。这两个过程的相似性并非巧合，我们将在第 4.7 节看到。

== 计算式证明

在非形式数学中，我们经常把证明表达为等式、不等式或等价式的传递链（例如 $a = b = c$、$a >= b >= c$ 或 $a ↔ b ↔ c$）。在 Lean 中，这类*计算式证明*（calculational proofs）由 `calc` 命令支持，它提供了轻量级语法，并负责为预注册的关系（如相等和算术比较运算符）应用传递性定理。

一般语法如下：

```lean
calc
  term₀ op₁ term₁ :=
     proof₁
  _ op₂ term₂ :=
     proof₂
       ...
  _ opₙ termₙ :=
     proofₙ
```

下划线 `_` 是语法的一部分。每个 `proofᵢ` 证明陈述 $"term"_(i-1) "op"ᵢ "term"ᵢ$。运算符 $"op"ᵢ$ 不必完全相同，但它们必须彼此兼容。例如，`=`、`<` 和 `≤` 兼容，而 `>` 和 `<` 不兼容。

下面是一个简单的例子：

```lean
theorem two_mul_example (m n : ℕ) :
    2 * m + n = m + n + m :=
  calc
    2 * m + n = m + m + n :=
       by rw [Nat.two_mul]
    _ = m + n + m :=
       by ac_rfl
```

数学家（假设他们愿意屈尊为一个如此平凡的结果提供理由）可以把上面的证明大致写成如下形式：

#quote(block: true)[
  $2 * m + n = (m + m) + n$　（因为 $2 * m = m + m$）\
  $quad quad quad quad quad quad = m + n + m$　（由 $+$ 的结合律和交换律）　□
]

在 Lean 证明中，下划线代表项 $(m + m) + n$；如果不使用 `calc` 写证明，我们就得重复它：

```lean
theorem two_mul_example_have (m n : ℕ) :
     2 * m + n = m + n + m :=
   have hmul : 2 * m + n = m + m + n :=
     by rw [Nat.two_mul]
   have hcomm : m + m + n = m + n + m :=
     by ac_rfl
   show _ from
     Eq.trans hmul hcomm
```

注意，使用 `have` 时，我们还需要显式调用 `Eq.trans`，并给两个中间步骤命名。

== 使用策略的正向推理

许多用户更喜欢策略模式而不是结构化证明。但即使在策略模式下，以正向方式推理、混合正向和反向推理步骤也可能有用。结构化证明命令 `have`、`let` 和 `calc` 也都可以作为策略使用，使这成为可能。

下面的例子在一个我们已经多次见过的定理上演示 `have` 和 `let` 策略：

```lean
theorem prop_comp_tactical (a b c : Prop) (hab : a → b)
     (hbc : b → c) :
     a → c :=
  by
     intro ha
     have hb : b :=
       hab ha
     let c' := c
     have hc : c' :=
       hbc hb
     exact hc
```

=== `have`

```lean
have name : proposition :=
  proof
```

`have` 策略让我们在策略模式中陈述并证明一个中间定理。之后，该定理作为假设在目标状态中可用。

=== `let`

```lean
let name : type := term
```

`let` 策略让我们在策略模式中引入一个局部定义。之后，所定义的符号及其定义在目标状态中可用。

=== `calc`

```lean
calc
  term₀ op₁ term₁ :=
     proof₁
  _ op₂ term₂ :=
     proof₂
       ...
  _ opₙ termₙ :=
     proofₙ
```

`calc` 策略让我们在策略模式中进入一个计算式证明（第 4.4 节）。该策略与同名的结构化证明命令具有相同的语法。我们可以把 `calc ...`（此时 `calc` 是策略）看作 `apply (exact calc ...)`（此时 `calc` 是上面描述的结构化证明命令）的别名。

== 依赖类型

依赖类型是依赖类型论逻辑家族的定义性特征。尽管你可能不熟悉这个术语，但你很可能以某种形式熟悉这个概念。

考虑一个函数 `pick`，它接受一个自然数 $n$（即来自 $NN = {0, 1, 2, dots}$ 的一个值）并返回一个介于 $0$ 和 $n$ 之间的自然数。直观上，`pick n` 应具有类型 ${0, 1, dots, n}$（即由所有满足 $i <= n$ 的自然数 $i$ 组成的类型）。在 Lean 中，这个类型写作 `{i : ℕ // i ≤ n}`。这将是 `pick n` 的类型。有数学倾向的读者可能想把 `pick` 想成一个以 $NN$ 为索引的项族

`pick n : {i : ℕ // i ≤ n}`（$n : NN$）

其中每个项的类型依赖于索引——例如 `pick 5 : {i : ℕ // i ≤ 5}`。但 `pick` 本身的类型会是什么呢？我们想表达 `pick` 是一个接受参数 $n : NN$ 并返回类型 `{i : ℕ // i ≤ n}` 的值的函数。为了刻画这一点，我们将写

`pick : (n : ℕ) → {i : ℕ // i ≤ n}`

这是一个*依赖类型*（dependent type）：结果的类型依赖于参数 $n$ 的值。（变量名 $n$ 本身无关紧要；我们也可以写 $m$ 或 $x$。）

除非另有说明，依赖类型指依赖于一个（非类型）项的类型，就像上面那样，以 $n : NN$ 为项，以 `{i : ℕ // i ≤ n}` 为依赖于它的类型。但是：

- 一个类型也可以依赖于另一个类型——例如类型构造子 $"List"$、它的 $eta$ 展开变体 $fun alpha : "Type" ↦ "List" alpha$，或者函数具有相同定义域和值域的多态类型 $fun alpha : "Type" ↦ alpha -> alpha$。
- 一个项可以依赖于一个类型——例如多态恒等函数 $fun alpha : "Type" ↦ fun x : alpha ↦ x$。
- 当然，一个项也可以依赖于一个项——例如 $fun n : NN ↦ n + 2$。

总之，$fun x ↦ t$ 有四种情况：

#table(
  columns: (auto, auto, 1fr),
  align: (left, left, left),
  stroke: 0.5pt + luma(190),
  inset: 5pt,
  table.header([*主体（$t$）*], [*参数（$x$）*], [*描述*]),
  [依赖于项的项], [项], [简单类型 λ 表达式],
  [依赖于项的类型], [项], [依赖类型（狭义）],
  [依赖于类型的项], [类型], [多态项],
  [依赖于类型的类型], [类型], [多态类型构造子],
)

最后三行对应于 Henk Barendregt 的 λ 立方体的三个轴。 #footnote[https://en.wikipedia.org/wiki/Lambda_cube]

第 1.3 节中给出的 App 和 Fun 规则必须推广以处理依赖类型：

$ frac((C ⊢ t : (x : sigma) -> tau[x]) quad (C ⊢ u : sigma), C ⊢ t u : tau[u]) "App′" $

$ frac((C, x : sigma ⊢ t : tau[x]), (C ⊢ (fun x : sigma ↦ t) : (x : sigma) -> tau[x])) "Fun′" $

记号 $tau[x]$ 表示可能包含 $x$ 的类型，$tau[u]$ 表示同一个类型中所有 $x$ 的出现都被替换为 $u$。

当 $x$ 不在 $tau[x]$ 中出现时，就出现简单类型的情形。此时，我们可以简单地写 $sigma ->$ 而不是 $(x : sigma) ->$。熟悉的记号 $sigma -> tau$ 等价于 $(x : sigma) -> tau$。很容易验证：当 $x$ 不在 $tau[x]$ 中出现时，App′ 和 Fun′ 与 App 和 Fun 一致。

下面的例子演示 App′：

$ frac((⊢ "pick" : (n : NN) -> {i : NN slash slash i <= n}) quad (⊢ 5 : NN), ⊢ "pick" 5 : {i : NN slash slash i <= 5}) "App′" $

下一个例子演示 Fun′：

$ frac(frac((alpha : "Type", x : alpha ⊢ x : alpha), (alpha : "Type" ⊢ (fun x : alpha ↦ x) : alpha -> alpha)) "Fun" , (⊢ (fun alpha : "Type" ↦ fun x : alpha ↦ x) : (alpha : "Type") -> alpha -> alpha)) "Fun′" $

这幅图还不完整，因为我们只检查了项——冒号（`:`）左侧的实体——是否类型正确。类型——冒号右侧的实体——也应该用同样的类型系统检查。

例如，$"Nat.succ"$ 的类型是 $NN -> NN$，其类型是 $"Type"$。类型的类型，如 $"Type"$ 和 $"Prop"$，称为*宇宙*（universes）。我们将在第 12 章更仔细地研究它们。

值得注意的是，全称量化只是依赖类型的一个别名：$forall x : sigma, tau$ 缩写为 $(x : sigma) -> tau$。这一点在下面会更清楚。

== PAT 原则

你可能已经注意到，同一个符号 $arrow.r$ 既用于蕴涵（如 $"False" -> "True"$），也用作函数的类型构造子（如 $ZZ -> NN$）。没有上下文，我们无法判断 $a -> b$ 指的是定义域为 $a$、值域为 $b$ 的函数的类型，还是命题“$a$ 蕴涵 $b$”。

事实证明，这两个概念不仅看起来一样，它们就是同一个东西。这称为 *PAT 原则*，其中 PAT 是一个双重助记：

$ "PAT" = "命题即类型" quad quad "PAT" = "证明即项" $

此外，因为类型也是项，它也意味着命题是项。不过，PAT 不是四重助记（$"PAT" = "证明即类型"$）。还要注意，并非所有类型都是命题，也并非所有项都是证明。

通过用项和类型来表示证明和命题，依赖类型论达到了概念上的极大经济性。问题

$ "“"H" 是 "P" 的证明吗？" $

等价于

$ "“项 "H" 具有类型 "P" 吗？" $

因此，在 Lean 内部没有证明检查器，只有类型检查器。证明由类型检查器检查。

让我们逐一回顾登场角色。我们用数学变量 $sigma, tau$ 表示类型；$P, Q$ 表示命题；$t, u, x$ 表示项；$h, G, H$ 表示证明。

从“命题即类型”开始，对于类型，我们有：

- $sigma -> tau$ 是从 $sigma$ 到 $tau$ 的函数类型。
- $(x : sigma) -> tau[x]$ 是从 $x : sigma$ 到 $tau[x]$ 的函数的依赖类型。

相反，对于命题，我们有：

- $P -> Q$ 可以读作“$P$ 蕴涵 $Q$”，或者读作把 $P$ 的证明映射到 $Q$ 的证明的函数类型。
- $forall x : sigma, Q[x]$ 可以读作“对所有 $x$，$Q[x]$”，或者读作类型为 $(x : sigma) -> Q[x]$ 的函数类型，它把类型为 $sigma$ 的值 $x$ 映射到 $Q[x]$ 的证明。

继续“证明即项”，对于项，我们有：

- 常量是项。
- 变量是项。
- $t u$ 是函数 $t$ 对参数 $u$ 的应用。
- $fun x ↦ t[x]$ 是把 $x$ 映射到 $t[x]$ 的函数。

相反，对于证明（即证明项），我们有：

- 定理或假设的名字是证明。
- $H t$ 是用项 $t$ 实例化证明 $H$ 的陈述中开头的 $forall$ 量词，它是证明。
- $H G$ 是用证明 $G$ 解除 $H$ 的陈述中开头的假设，它是证明。这个操作称为肯定前件式。
- $fun h : P ↦ H[h]$ 是 $P -> Q$ 的证明，前提是对所有 $h : P$，$H[h]$ 是 $Q$ 的证明。
- $fun x : sigma ↦ H[x]$ 是 $forall x : sigma, Q[x]$ 的证明，前提是对所有 $x : sigma$，$H[x]$ 是 $Q[x]$ 的证明。

最后两种情况由 Fun′ 规则证明其合理性。在结构化证明中，与原始证明项不同，我们会写 `assume` 或 `fix` 而不是 `fun`，而且为了可读性，我们可能想用 `show` 重复结论，如下所示：

```lean
theorem case_4 :
    P → Q :=
  assume h : P
  show Q from
    H[h]
```

```lean
theorem case_5 :
    ∀x : σ, Q[x] :=
  fix x : σ
  show Q[x] from
    H[x]
```

依赖类型论的术语可能相当令人困惑，因为有些词有狭义和广义之分。下面的示意图捕捉了重要词汇的各种含义：

```text
             term                type
            ┌───────┐          ┌────────┐
            2 + 2       :      ℕ          : Type :        ⋯
            True.intro  :      True       : Prop :        ⋯
            │       │          │      │
             proof              proposition
                                       universes
  ─────────────────────────────────────────────
                     types
  ─────────────────────────────────────────────
                     terms
```

在广义上，任何表达式都是项；任何可以出现在类型判断右侧的表达式是类型；任何可以出现在左侧为类型的类型判断右侧的表达式是宇宙。这与把 $t : u$ 读作“$t$ 具有类型 $u$”以及宇宙是类型的类型这一观念一致。

有些 Lean 命令有两个名字，但根据 PAT 原则本质上是同一个东西。`fix` 和 `assume` 就是这种情况；确实，两者都是 `fun` 的 LoVelib 别名。还有些成对命令行为略有不同，如 `def`/`theorem` 和 `let`/`have`。根本区别在于：当我们定义某个函数或数据时，我们不仅关心类型，还关心主体——行为。另一方面，一旦我们证明了某个定理，证明本身就变得无关紧要了。唯一重要的是存在一个证明。我们将在第 12 章回到证明无关性的话题。

下表总结了策略式证明、结构化证明和原始证明项之间的差异：

#table(
  columns: (auto, auto, auto),
  align: (left, left, left),
  stroke: 0.5pt + luma(190),
  inset: 5pt,
  table.header([*策略式证明*], [*结构化证明*], [*原始证明项*]),
  [`intro x`], [`fix x : τ`], [`fun x ↦`],
  [`intro h`], [`assume h : P`], [`fun h ↦`],
  [`have k := H`], [`have k := H`], [`(fun k ↦ …) H`],
  [`let x := t`], [`let x := t`], [`(fun x ↦ …) t`],
  [`exact (H : P)`], [`show P from H`], [`H : P`],
  [`calc`], [`calc`], [`calc`],
)

注意，`let x := t` 后跟 `u` 本质上就是写 $(fun x ↦ u) t$ 的一种方式，只不过 $beta$ 归约被禁用了。

== 通过模式匹配和递归进行归纳

在第 3.6 节，我们回顾了使用 `induction` 策略进行归纳证明。另一种更灵活的风格依赖于模式匹配和 PAT 原则。

回忆第 2.2.3 节末尾列表反转的定义：

```lean
def reverse {α : Type} : List α → List α
  | []      => []
  | x :: xs => reverse xs ++ [x]
```

事实上，`reverse` 在 Lean 标准库中作为 `List.reverse` 存在，其定义更高效但推理起来不太方便。一个有用的待证性质是 `reverse` 是自己的逆：对所有列表 `xs`，`reverse (reverse xs) = xs`。然而，如果我们尝试用归纳来证明它，很快就会遇到障碍。归纳步是

$ i h : forall x s, op("reverse") (op("reverse") x s) = x s ⊢ op("reverse") (op("reverse") x s ++ [x]) = x :: x s $

注意双重重写“三明治”内部令人不快地出现了 `++ [x]`。我们需要一种方法把外层的 `reverse` “分配”到 `++` 上，以获得与归纳假设左侧匹配的项。诀窍是证明并使用下面的定理：

```lean
theorem reverse_append {α : Type} :
    ∀xs ys : List α,
      reverse (xs ++ ys) = reverse ys ++ reverse xs
  | [],      ys => by simp [reverse]
  | x :: xs, ys => by simp [reverse, reverse_append xs]
```

该定理的证明看起来更像递归函数定义而非证明。左侧的模式 `[]` 和 `x :: xs` 对应于 $forall$ 量化变量 `xs` 的两个构造子。每个 `=>` 符号的右侧是对应分支的证明。我们可以进行模式匹配的变量是那些出现在 $forall$ 量词中的变量，按出现顺序排列（这里是 `xs` 和 `ys`）。在归纳步的证明内部，归纳假设以与我们正在证明的定理相同的名字（`reverse_append`）可用。

我们显式地把 `xs` 作为参数传递给归纳假设。这限制该假设只适用于 `xs`，而不适用于其他列表。特别是，这确保定理不会被应用于 `x :: xs`，否则可能导致循环证明：“要证明 `reverse_append (x :: xs)`，使用 `reverse_append (x :: xs)`。”Lean 的终止检查器会注意到该证明是不良基的并报错，但我们想避免这种情况。此外，显式参数 `xs` 作为文档很有用，实际上是在说：“我们需要的唯一递归定理实例是关于 `xs` 的那个。”

作为参考，策略式证明如下：

```lean
theorem reverse_append_tactical {α : Type} (xs ys : List α) :
     reverse (xs ++ ys) = reverse ys ++ reverse xs :=
  by
     induction xs with
     | nil           => simp [reverse]
     | cons x xs' ih => simp [reverse, ih]
```

如果把 `ys` 换成 `[y]`，该定理也是可证的，并且有用。但尽量一般地陈述定理是一个好习惯。这会带来更可复用的库。此外，在归纳证明中获得足够强的归纳假设时，这通常是必要的。一般而言，找到合适的归纳和定理可能需要思考和创造力。

支持对多个变量同时进行模式匹配（例如上面的 `xs` 和 `ys`）。此时模式用逗号分隔。一般格式是

```lean
theorem name (params₁ : type₁) ... (paramsₘ : typeₘ) :
    statement
  | patterns₁ => proof₁
       ...
  | patternsₙ => proofₙ
```

注意与 `def` 语法的强烈相似性（第 2.2 节）。这两个命令实际上几乎相同，但 `theorem` 把所定义的项或证明视为不透明的，而 `def` 保持其透明。由于定理一旦证明，实际证明就无关紧要（第 12 章），以后无需展开它们。`let` 和 `have` 之间也存在类似的区别。

根据 PAT 原则，通过模式匹配和递归进行的归纳证明与递归证明项是同一回事。当我们调用归纳假设时，实际上只是在递归地调用一个递归函数。这解释了为什么归纳假设与我们所证明的定理同名。Lean 的终止检查器用于确立归纳证明的良基性。

有了 `reverse_append` 定理，我们可以回到最初的目标：

```lean
theorem reverse_reverse {α : Type} :
    ∀xs : List α, reverse (reverse xs) = xs
  | []      => by rfl
  | x :: xs =>
    by simp [reverse, reverse_append, reverse_reverse xs]
```

通过模式匹配和递归进行归纳在 Lean 用户中很流行。其主要优点是语法方便，以及支持良基归纳，这比 `induction` 策略提供的结构归纳更强大（第 3.7 节）。然而，在本指南中，我们不需要良基归纳的全部力量。此外，由于微妙的逻辑原因，通过模式匹配和递归进行归纳对于归纳谓词不可用，而归纳谓词是第 6 章的主题。由于这些原因，我们通常更喜欢 `induction` 策略。

== 本章新引入的 Lean 构造汇总

#table(
  columns: (auto, 1fr),
  align: (left, left),
  stroke: 0.5pt + luma(180),
  inset: (x: 6pt, y: 3.4pt),
  table.header([*证明命令*], [*说明*]),
  [`assume`], [陈述假设],
  [`calc`], [通过传递性组合证明],
  [`fix`], [固定变量],
  [`have`], [陈述一个中间定理],
  [`let`], [引入一个局部定义],
  [`show`], [陈述目标],
  table.header([*策略*], [*说明*]),
  [`calc`], [通过传递性组合证明],
  [`have`], [陈述一个中间定理],
  [`let`], [引入一个局部定义],
)
