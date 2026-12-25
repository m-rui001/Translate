#import "style.typ": *

= 数学的逻辑基础

本章中，我们更深入地探讨 Lean 的逻辑基础。这里描述的大多数特性对于定义数学对象和证明关于它们的定理特别相关。更多细节请参考 Carneiro 的硕士论文 [5]。

== 宇宙

在依赖类型论中，不仅所有项都有类型，而且所有类型自身也有类型。我们已经看到过一些这样的例子。PAT 原则告诉我们要把证明看作项、把命题看作类型。例如，定理

$ @ "And.intro" : ∀ a b, a -> b -> a and b $

实际上是一个项 `@And.intro`，其类型为 $∀ a b, a -> b -> a and b$，而该类型又有类型：

$ ∀ a b, a -> b -> a and b : "Prop" $

那么 $"Prop"$ 的类型是什么呢？$"Prop"$ 与我们迄今构造的几乎所有其他类型具有相同的类型：

$ "Prop" : "Type" $

$"Type"$ 的类型是什么呢？最简单的解决方案是让 `Type : Type`，但这个选择导致 Girard 悖论，即类型论版本的 Russell 悖论。为了避免不一致，我们需要一个新鲜的、更大的类型来包含 $"Type"$，我们称之为 $"Type" 1$。$"Type" 1$ 自身的类型是 $"Type" 2$，依此类推：

$ "Type" : "Type" 1 $
$ "Type" 1 : "Type" 2 $
$ "Type" 2 : "Type" 3 $
$ dots $

实际上，不带参数的 $"Type"$ 是 $"Type" 0$ 的缩写。如果我们想在这个层级中纳入 $"Prop"$，可以使用语法 `Sort u`，其中 `Sort 0` 是 $"Prop"$ 的别名，而 `Sort (u + 1)` 是 $"Type" u$ 的别名。这个层级由以下类型判断捕捉：

$ frac((), C ⊢ op("Sort") u : op("Sort") (u + 1)) "Sort" $

所有这些包含其他类型的类型称为*宇宙*（universes），表达式 `Sort u` 中的 $u$ 是*宇宙层级*（universe level）。尽管宇宙层级看起来像类型为 $NN$ 的项，但实际上它们甚至不是项。

不必在所有地方都使用 $"Type"$，你可以写 `Type _` 来让定理稍微更一般，而不必考虑宇宙层级。Lean 随后会创建一个新鲜的宇宙变量。这有助于维持我们工作在一个满足 `Type : Type` 的方便逻辑中的错觉，而不引入任何悖论。在实践中，$"Type" 0$ 对于大多数计算机科学和数学来说已经足够大。

== Prop 的独特性

尽管 $"Prop"$ 似乎很好地融入了宇宙层级，但它在几个方面与其他宇宙不同。

=== 非直谓性

当从其他类型构造新类型时（例如从 $alpha : "Type" u$ 和 $beta : "Type" v$ 构造 $alpha -> beta$），新构造的类型比它的每个组成部分都更复杂，自然把它放入所涉及的最大宇宙中（例如 $alpha -> beta : "Type" (max u v)$）。这正是 Lean 所做的。以下类型规则对依赖类型一般地表达了这一思想：

$ frac((C ⊢ sigma : "Type" u quad C, x : sigma ⊢ tau[x] : "Type" v), C ⊢ (x : sigma) -> tau[x] : "Type" (max u v)) "Arrow-Type" $

$"Type"$ 宇宙的这种行为称为*直谓性*（predicativity）。一般而言，直谓性意味着一个对象不能用对其自身进行量化的量词来定义。

然而，让 $"Prop"$ 表现不同会更方便。我们希望表达式 $∀ n : NN, n = n$ 的类型是 $"Prop"$——毕竟它是一个命题。展开 $forall$ 的语法糖，这个表达式与 $(n : NN) -> n = n$ 相同。如果我们用 $"Type"$ 代替 $"Prop"$，上面的类型规则将给出

$ (n : NN) -> n = n : "Type" $

为了强制形如 $∀ n : NN, n = n$ 的表达式仍然具有类型 $"Prop"$，我们需要一条针对主体为 $"Prop"$ 的 $forall$ 表达式的特殊类型规则：

$ frac((C ⊢ sigma : op("Sort") u quad C, x : sigma ⊢ tau[x] : "Prop"), C ⊢ (∀ x : sigma, tau[x]) : "Prop") "Arrow-Prop" $

该规则给出

$ ∀ n : NN, n = n : "Prop" $

如我们所愿。上面的两条类型规则可以概括为单条规则

$ frac((C ⊢ sigma : op("Sort") u quad C, x : sigma ⊢ tau[x] : op("Sort") v), C ⊢ (x : sigma) -> tau[x] : op("Sort") (op("imax") u v)) "Arrow" $

其中 $op("imax") u 0 = 0$ 且 $op("imax") u (v + 1) = max u (v + 1)$。这种行为称为 $"Prop"$ 的*非直谓性*（impredicativity）。一般而言，非直谓性意味着一个对象可以通过对其自身进行量化的量词来定义。

=== 证明无关性

$"Prop"$ 与 $"Type"$ 之间的第二个区别是*证明无关性*（proof irrelevance）。它意味着同一命题 $a$ 的任意两个证明相等：

```lean
theorem proof_irrel {a : Prop} (h1 h2 : a) :
    h1 = h2 :=
  by rfl
```

在 Lean 中，这个相等是在计算意义下的语法相等，使我们能够使用 `rfl` 策略。当把命题看作类型、把证明看作该类型的元素时，证明无关性意味着命题要么是空类型，要么恰好有一个居民。如果命题是空类型，它为假。如果命题恰好有一个居民，它为真。证明无关性在对依赖类型推理时非常有用，我们将在本章后面看到。

在第 6.3 节，我们看到一幅并排描绘 $"Bool"$ 和 $"Prop"$ 解释的图。该图没有考虑证明无关性，显示了同一命题的多个证明。我们现在知道这并不准确。下面是修改后的图：

```text
  Bool:   ··                   Prop:             ·
```

如果我们在心里把 $"Bool"$ 的两个元素（`false` 和 `true`）与 $"Prop"$ 的两个类型（$"False"$ 和 $"True"$）联系起来，就会看到 $"Prop"$ 与 $"Bool"$ 几乎相同，只是 $"Prop"$ 类型的命题可以存储证明，这与 PAT 原则一致。下表总结了这种情况：

#table(
  columns: (auto, auto, auto),
  stroke: none,
  inset: 4pt,
  align: center,
  [`∅`], [`: False : Prop`], [],
  [`True.intro`], [`: True : Prop`], [],
  [`false`], [`: Bool : Type`], [],
  [`true`], [`: Bool : Type`], [],
)

为使证明无关性成立，Lean 必须放弃归纳谓词的“没有混淆”性质。确实，同一命题的各种证明当然应该被“混淆”。这只涉及归纳谓词（例如 $"Even"$），而不是一般意义上的归纳类型（例如 `List α`）。

其他系统和逻辑做出了不同的选择。例如，Rocq 默认是证明相关的，但可以兼容证明无关性。同伦类型论和其他构造性或直觉主义类型论建立在等式证明中的*数据*之上，因此与证明无关性不兼容。

=== 无大消去

$"Prop"$ 与 $"Type"$ 之间的另一个区别是 $"Prop"$ 不允许*大消去*（large elimination）：一般不可能从命题的证明中提取信息并在程序（即属于 $"Type"$ 的类型的值）中使用它。毕竟，由于证明无关性，给定命题的所有证明都相等，因此它们不能携带足以区分它们的特定信息。

想象我们可以在程序内部从证明中提取信息。例如，我们可以在函数定义中使用 `match` 构造，如下所示：

```lean
-- fails
def unsquare (i : ℤ) (hsq : ∃j, i = j * j) : ℤ :=
  match hsq with
  | Exists.intro j _ => j
```

`unsquare` 函数接受一个平方数 $i$ 和一个证明 `hsq` 说明 $i$ 确实是一个平方数，并返回平方前的数 $j$，该 $j$ 从证明中提取。Lean 抛出错误

```text
tactic 'induction' failed, recursor 'Exists.casesOn' can
only eliminate into Prop
```

如果它接受这个定义，我们可以如下推出 $"False"$。令

$ h_(s q 1) := "Exists.intro" 3 (op("by") op("linarith")) $
$ h_(s q 2) := "Exists.intro" (-3) (op("by") op("linarith")) $

是 `∃ j, (9 : ℤ) = j * j` 的两个证明。注意它们为 $j$ 使用了不同的见证（$3$ 与 $-3$）。那么我们有 `unsquare 9 hsq1 = 3` 和 `unsquare 9 hsq2 = -3`。然而由证明无关性，`hsq1 = hsq2`。因此 `unsquare 9 hsq2` 等于 $3$。但我们已经确定它等于 $-3$。这意味着 $3 = -3$，矛盾。

没有大消去的一个不幸后果是我们不能通过模式匹配和递归进行规则归纳（第 4.8 节）。这种归纳依赖于一个“度量”——一个到 $NN$ 的函数，给参数赋予大小。没有大消去，度量无法有意义地定义。这解释了为什么我们总是用 `induction` 策略进行规则归纳。

作为一种妥协，Lean 允许*小消去*（small elimination），它只消去到 $"Prop"$——而大消去可以消去到任意大的宇宙 $"Type" u$。这意味着我们可以用 `match` 分析证明的结构、提取存在见证等，只要 `match` 表达式本身位于证明中。

作为进一步的妥协，Lean 允许对*句法子单元素*（syntactic subsingletons）进行大消去：那些在 $"Prop"$ 中最多只能以一种方式证明的类型。例如，$"False"$ 没有证明，而 $a ∧ b$ 的所有证明都具有形式 `And.intro`。（递归地说，证明 $a$ 和 $b$ 可能有多种方式。）更精确地说，句法子单元素是一个至多有一个构造子的归纳定义，其参数要么是 $"Prop"$，要么在结果类型中作为直接参数出现。当我们把 `h : a ∧ b` 与 `And.intro ha hb` 匹配时，没有关于 `h` 的信息被泄露。

== 选择公理

Lean 的逻辑包含选择公理，它使得可以获取任何非空类型的任意元素。考虑下面的预定义谓词：

```lean
inductive Nonempty (α : Sort u) : Prop
  | intro (val : α) : Nonempty α
```

该谓词说明 $alpha$ 至少有一个元素。要证明 `Nonempty α`，我们必须向 `Nonempty.intro` 提供一个 $alpha$ 值：

```lean
theorem Nat.Nonempty :
    Nonempty ℕ :=
  Nonempty.intro 0
```

由于 `Nonempty` 生活在 $"Prop"$ 中，大消去不可用，因此我们不能提取用于证明 `Nonempty α` 的元素。

在 Lean 中，选择公理采取函数的形式：给定 `Nonempty α` 的证明，返回一个任意的 $alpha$ 值：

$ "Classical.choice" {alpha : op("Sort") u} : "Nonempty" alpha -> alpha $

我们无法知道返回的元素是否就是用于证明 `Nonempty α` 的那个元素。它只是 $alpha$ 的一个任意元素。

常量 `Classical.choice` 是*不可计算的*。如果我们用 `#reduce` 或 `#eval` 询问 Lean 它的值，它会拒绝计算它。换句话说，证明可以是项，但不一定是程序。这是某些逻辑学家偏好不使用选择公理的原因之一。相反，绝大多数数学家不反对该公理。

与证明无关性以及大消去和小消去不同，选择公理并没有内建于 Lean 内核；它只是核心库中的一条公理，我们完全可以自由地不使用它。如果定义使用 `Classical.choice` 在 $"Type"$ 中定义常量，Lean 要求我们用 `noncomputable` 关键字标记这些定义。

以下工具依赖于 `Classical.choice`：

- 函数 `Classical.choose`，称为 Hilbert 选择算子，帮助我们寻找 $∃ a : alpha, p a$ 的见证，如果我们不关心具体是哪一个。它的同伴 `Classical.choose_spec` 给出该见证确实是见证的证明。

$ "Classical.choose" : (∃ a : alpha, p a) -> alpha $
$ "Classical.choose_spec" : ∀ h : (∃ a : alpha, p a), p ("Classical.choose" h) $

直观上，选择算子告诉我们：“说服我存在满足 $p$ 的元素，我就给你这样一个元素。”

- 我们也可以推导出传统的选择公理：

$ "Classical.axiomOfChoice" (alpha beta : "Type") {R : alpha -> beta -> "Prop"} : \
  (∀ x : alpha, exists y : beta, R x y) -> (∃ f : alpha -> beta, ∀ x : alpha, R x (f x)) $

- 从选择公理以及命题外延性和函数外延性（`propext`、`funext`），我们可以推出排中律：

$ "Classical.em" : ∀ a : "Prop", a or ¬ a $

- 有了排中律，每个命题都是可判定的。这意味着我们可以基于某个命题是否为真来构造证明。

== 子类型

归纳类型在适用时是非常方便的定义机制，但许多数学构造并不适合这种模式。Lean 提供了两种替代方案来满足这些需求：子类型和商。

*子类型化*（subtyping）是一种从已有类型创建新类型的机制。给定基类型元素上的谓词，子类型只包含基类型中满足该谓词的那些元素。更精确地说，子类型包含“元素–证明”对，把一个基类型元素和该谓词对该元素为真的证明组合在一起。

下面的图描绘了通过保留基类型五个元素中的两个所创建的子类型：

```text
        ·                 ·
       ···               ···
        ·                 ·
      基类型           子类型
```

子类型化对于那些不能定义为归纳类型的类型很有用。例如，任何试图沿着下面思路定义有限集合类型的尝试

```lean
inductive Finset (α : Type) : Type where
  | empty : Finset α
  | insert : α → Finset α → Finset α
```

都注定失败，因为一个给定集合可能有多种表示。例如，${1, 2}$ 可以用以下任何方式表示，还有更多：

```lean
Finset.insert 1 (Finset.insert 2 Finset.empty)
Finset.insert 2 (Finset.insert 1 Finset.empty)
Finset.insert 1 (Finset.insert 1 (Finset.insert 2 Finset.empty))
```

相反，我们可以把有限集合定义为（可能无限的）集合中有限者的子类型。一般而言，子类型的语法是

$ {"变量" : "基类型" \/\/ "变量性质"} $

我们在第 4.6 节见过一个例子，即 `{i : ℕ // i ≤ n}`，它由满足 $i <= n$ 的自然数 $i$ 组成，其中 $n$ 在语境中固定。基类型是 $NN$，性质是 $fun i ↦ i <= n$。同一类型的一个不那么直观但也许不那么令人困惑的语法是 `@Subtype ℕ (fun i ↦ i ≤ n)`。我们的动机例子——某个类型 $alpha$ 上的有限集合类型——规定为 `{A : Set α // Set.Finite A}`，其中 `Set.Finite` 为真当且仅当其参数是有限的。最后注意，$alpha$ 上的任何集合 $A$ 都可以转换为类型 `{a : α // a ∈ A}`。

=== 第一个例子：满二叉树

为了说明子类型，我们基于第 5.8 节的 `Tree` 类型定义一个满二叉树类型。在第 6.6.3 节，我们引入了一个谓词 `IsFull`，当树的每个节点有零个或两个子节点时为真。基于这个类型和这个谓词，我们可以如下构造一个只包含满二叉树的子类型 `FullTree`：

```lean
def FullTree (α : Type) : Type :=
  {t : Tree α // IsFull t}
```

这是

```lean
def FullTree (α : Type) : Type :=
  @Subtype (Tree α) IsFull
```

的语法糖，其中 `Subtype` 定义如下：

```lean
inductive Subtype {α : Type} (p : α → Prop) : Type
  | mk : (x : α) → p x → Subtype p
```

`FullTree` 的元素本质上是依赖类型的对偶，其中第一个分量是树 $t$，第二个分量是 $t$ 是满的证明。例如，下面是 `nil` 满二叉树和由标记为 $6$ 的单个内部节点组成的满二叉树的定义：

```lean
def nilFullTree : FullTree ℕ :=
  Subtype.mk Tree.nil IsFull.nil

def fullTree6 : FullTree ℕ :=
  Subtype.mk (Tree.node 6 Tree.nil Tree.nil)
    (by
       apply IsFull.node
       apply IsFull.nil
       apply IsFull.nil
       rfl)
```

给定类型为 `FullTree` 的值，我们可以通过 `Subtype.val` 和 `Subtype.property` 取回其两个分量：

```lean
#reduce Subtype.val fullTree6
#check Subtype.property fullTree6
```

子类型最吸引人的方面是，只要基类型上的操作保持子类型性质，我们就可以把这些操作提升到子类型，而不必从头构建库。我们只需要围绕基类型的常量定义“包装器”。一般而言，围绕基类型上的操作 $f$ 定义这样的包装器涉及三个步骤：

+ 从包装器参数中提取基类型值；
+ 对那些基类型值调用 $f$；
+ 使用 `Subtype.mk` 封装结果，并附上结果基类型值满足子类型性质的证明。

使用这个过程，如果 `Tree` 函数保持性质 `IsFull`，我们可以把它们提升为 `FullTree` 函数。例如，要把 `mirror` 操作从类型 `Tree → Tree` 提升到类型 `FullTree → FullTree`，我们必须：

+ 从包装器参数中提取 `Tree`；
+ 对该 `Tree` 调用 `mirror`；
+ 使用 `Subtype.mk` 封装结果，并附上结果 `Tree` 满足 `IsFull` 的证明。

对于步骤 3，我们必须从参数中提取 `IsFull` 的证明，并使用第 6.6.3 节的定理 `IsFull_mirror`。把所有东西放在一起，我们得到

```lean
def FullTree.mirror {α : Type} (t : FullTree α) :
    FullTree α :=
  Subtype.mk (LoVe.mirror (Subtype.val t))
    (by
       apply IsFull_mirror
       apply Subtype.property t)
```

输入是子类型 `FullTree` 的元素 $t$。我们把 $t$ 分解为 `Subtype.val t : Tree` 和 `Subtype.property t : IsFull t`。我们用之前的 `mirror` 函数反转 $t$ 的树分量，并使用定理 `IsFull_mirror` 连同 $t$ 的性质分量来证明条件 `IsFull (mirror (Subtype.val t))`。

最后，我们使用 `Subtype.mk` 构造一个包含结果树以及该树是满的证明的对偶。`Subtype.mk` 构造子既可以看到类似对偶的构造子，也可以看到从 `Tree` 到 `FullTree` 的转换，第二个参数保证该转换是安全的。

对于关于子类型的证明，以下定理很有用：

$ "Subtype.eq" : "Subtype.val" ?a = "Subtype.val" ?b -> ?a = ?b $

该定理说明，如果两个子类型值的 `Subtype.val` 分量相等，则它们相等。证明在 Lean 中是无关的这一点至关重要，因为我们不希望子类型中出现仅在证明上不同的虚假重复值。下面是如何用 `Subtype.eq` 证明满二叉树的镜像的镜像就是该满二叉树本身：

```lean
theorem FullTree.mirror_mirror {α : Type}
       (t : FullTree α) :
     (FullTree.mirror (FullTree.mirror t)) = t :=
  by
     apply Subtype.eq
     simp [FullTree.mirror, LoVe.mirror_mirror]
```

应用定理 `Subtype.eq` 并展开 `FullTree.mirror` 的定义，得到子目标

$ op("mirror") (op("mirror") ("Subtype.val" t)) = "Subtype.val" t $

它与第 5.8 节的定理 `mirror_mirror` 的陈述匹配。

=== 第二个例子：向量

作为第二个例子，考虑下面的向量定义：

```lean
def Vector (α : Type) (n : ℕ) : Type :=
  {xs : List α // List.length xs = n}
```

向量定义为具有给定长度的列表。用列表的话，所有长度的列表只有一个类型。用向量的话，每种向量长度都有一个专用类型。这种方案的优点是向量加法和标量积等操作要求涉及的两个向量具有相同长度。我们在第 5.10 节见过一种不太实用的向量定义。

向量可以用 `Subtype.mk` 从列表构造：

```lean
def vector123 : Vector ℤ 3 :=
  Subtype.mk [1, 2, 3] (by rfl)
```

向量上的基本操作可以通过用 `Subtype.val` 和 `Subtype.property` 分解向量、操作底层列表、然后用 `Subtype.mk` 重新组合来定义。例如，我们可以如下定义整数向量的逐分量取负：

```lean
def Vector.neg {n : ℕ} (v : Vector ℤ n) : Vector ℤ n :=
  Subtype.mk (List.map Int.neg (Subtype.val v))
    (by
       rw [List.length_map]
       exact Subtype.property v)
```

我们使用函数 `List.map` 对底层列表的每个条目取负，并使用定理 `List.length_map` 证明这不改变列表长度。

使用 `Subtype.eq`，我们可以证明关于 `Vector.neg` 的以下定理：

```lean
theorem Vector.neg_neg (n : ℕ) (v : Vector ℤ n) :
     Vector.neg (Vector.neg v) = v :=
  by
     apply Subtype.eq
     simp [Vector.neg]
```

应用 `Subtype.eq` 把目标归约为证明底层列表上的相应性质。然后我们可以用 `simp` 完成证明。

== 商类型

商是数学中一个强大的构造，用于定义 $ZZ$、$RR$ 以及许多其他集合。Lean 支持*商类型*（quotient types），即类型上的对应物。与子类型化一样，商化从已有类型构造新类型。与子类型不同，商类型包含基类型的所有元素，只不过基类型中不同的某些元素在商类型中可能被认为是相等的。用数学术语说，商类型与基类型的一个划分同构。下面的图展示了从三路划分构造的商类型：

```text
        ·                 ·                  ·
       ···               ···                ···
        ·                 ·                  ·
      基类型           子类型            商类型
```

所描绘的商类型只有三个元素，用灰色椭圆表示。每个元素对应一个或多个基类型元素。

构造商类型的先决条件是基类型 $tau$ 和一个等价关系 $R : tau -> tau -> "Prop"$，它指定基类型的哪些元素在商中被认为相等。要构造商类型，我们首先需要证明 $R$ 是 $tau$ 上的等价关系。配备等价关系的类型 $tau$ 称为*集合体*（setoid）。在 Lean 中，`Setoid` 是一个类型类。我们可以用命令声明一个实例

```lean
instance τ.Setoid : Setoid τ :=
  { r     := R
    iseqv :=
      { refl := ...
        symm := ...
        trans := ... } }
```

其中省略号表示各性质缺失的证明。此外，这个实例声明引入了记号 $a ≈ b$ 表示 $R a b$。更重要的是，我们现在可以使用商类型 `Quotient τ.Setoid`。

每个元素 $a : tau$ 都属于 `Quotient τ.Setoid` 中的某个元素，由 `Quotient.mk τ.Setoid a` 给出，其中

$ "Quotient.mk" {alpha : "Type"} -> (s : "Setoid" alpha) -> alpha -> "Quotient" s $

表达式 `Quotient.mk τ.Setoid a` 相当拗口。幸运的是，Lean 让我们把它缩写为 $⟦a⟧$。

以下公理保证满足 $R$ 的元素对在商类型中确实相等：

$ "Quotient.sound" {a b : tau} : a ≈ b -> ⟦a⟧ = ⟦b⟧ $

一个定理陈述其逆：

$ "Quotient.exact" {a b : tau} : ⟦a⟧ = ⟦b⟧ -> a ≈ b $

最后，我们可以使用 `Quotient.lift` 把类型为 $tau -> upsilon$（其中 $upsilon$ 是某个任意类型）的函数提升到 `Quotient τ.Setoid → υ`，它满足以下在计算意义下的语法等式。给定某个 $f : tau -> upsilon$ 使得 $h : ∀ a b, a ≈ b -> f a = f b$，我们有

$ "Quotient.lift" f h ⟦a⟧ = f a $

对所有 $a : tau$ 成立。参数 $h$ 是 $f$ 与 $≈$ 兼容的证明；换句话说，它不区分 $≈$-等价的参数。

=== 第一个例子：整数

作为商类型的第一个例子，我们将构造整数。一种方便的方法是在自然数对偶上构造商。想法是自然数对偶 $(p, n)$ 表示整数 $p - n$。这样，我们可以用 $(p, 0)$ 表示所有非负整数 $p$，用 $(0, n)$ 表示所有负整数 $-n$。我们也会得到同一整数的更多表示；例如 $(7, 0)$、$(8, 1)$、$(9, 2)$ 和 $(10, 3)$ 都表示整数 $7$。

首先，我们需要注册想要使用的等价关系。我们希望两个对偶 $(p_1, n_1)$ 和 $(p_2, n_2)$ 在 $p_1 - n_1$ 与 $p_2 - n_2$ 产生相同整数时相等。然而条件 $p_1 - n_1 = p_2 - n_2$ 不行，因为 $NN$ 上的减法表现不好（例如 $0 - 1 = 0$）。相反，我们使用依赖加法的条件 $p_1 + n_2 = p_2 + n_1$。

我们给出等价关系的定义，随后是它自反、对称且传递的证明：

```lean
instance Int.Setoid : Setoid (ℕ × ℕ) :=
  { r :=
      fun pn1 pn2 : ℕ × ℕ ↦
         Prod.fst pn1 + Prod.snd pn2 =
         Prod.fst pn2 + Prod.snd pn1
    iseqv :=
      { refl :=
           by
             intro pn
             rfl
         symm :=
           by
             intro pn1 pn2 h
             rw [h]
         trans :=
           by
             intro pn1 pn2 pn3 h12 h23
             linarith } }
```

我们现在可以写 $≈$ 表示该等价关系：

```lean
theorem Int.Setoid_Iff (pn1 pn2 : ℕ × ℕ) :
    pn1 ≈ pn2 ↔
    Prod.fst pn1 + Prod.snd pn2 =
    Prod.fst pn2 + Prod.snd pn1 :=
  by rfl
```

然后我们可以把整数定义为

```lean
def Int : Type :=
  Quotient Int.Setoid
```

我们可以把整数零定义为

```lean
def Int.zero : Int :=
  ⟦(0, 0)⟧
```

事实上，任何形如 $⟦(m, m)⟧$ 的项都表示零：

```lean
theorem Int.zero_Eq (m : ℕ) :
     Int.zero = ⟦(m, m)⟧ :=
  by
     rw [Int.zero]
     apply Quotient.sound
     rw [Int.Setoid_Iff]
     simp
```

接下来，我们在新整数上定义加法。要在商类型上定义函数，我们不能像对归纳类型那样简单地用模式匹配定义。相反，我们首先在基类型上定义函数，然后把定义提升到商。为此，我们必须证明函数 $f$ 的定义不依赖于等价类所选的代表（即 $a ≈ b -> f a = f b$）。函数 `Quotient.lift`（用于一元函数）和 `Quotient.lift2`（用于二元函数）可用于以这种方式提升函数。

加法可以定义为逐分量相加自然数对偶。然后我们需要提供证明，通过展示 $op("pn")_1 ≈ op("pn")_1'$ 和 $op("pn")_2 ≈ op("pn")_2'$ 蕴涵

$ ⟦(op("prod.fst") op("pn")_1 + op("prod.fst") op("pn")_2, op("prod.snd") op("pn")_1 + op("prod.snd") op("pn")_2)⟧ \
  = ⟦(op("prod.fst") op("pn")_1' + op("prod.fst") op("pn")_2', op("prod.snd") op("pn")_1' + op("prod.snd") op("pn")_2')⟧ $

来表明这可以提升为商上的函数。形式上：

```lean
def Int.add : Int → Int → Int :=
  Quotient.lift2
    (fun pn1 pn2 : ℕ × ℕ ↦
       ⟦(Prod.fst pn1 + Prod.fst pn2,
         Prod.snd pn1 + Prod.snd pn2)⟧)
    (by
       intro pn1 pn2 pn1' pn2' h1 h2
       apply Quotient.sound
       rw [Int.Setoid_Iff] at *
       linarith)
```

得到的函数 `Int.add` 具有预期行为：

```lean
theorem Int.add_Eq (p1 n1 p2 n2 : ℕ) :
    Int.add ⟦(p1, n1)⟧ ⟦(p2, n2)⟧ =
    ⟦(p1 + p2, n1 + n2)⟧ :=
  by rfl
```

如果 Lean 让我们一开始就把这个定理作为 `Int.add` 的定义输入，那就非常方便了，大概使用以下语法：

```lean
-- fails
def Int.add : Int → Int → Int
  | ⟦(p1, n1)⟧, ⟦(p2, n2)⟧ => ⟦(p1 + p2, n1 + n2)⟧
```

这会是一个漂亮且直观的语法，但没有定义与 $≈$ 兼容的证明，我们就能定义无意义的函数并用它们推出 $"False"$。例如，我们可以定义

```lean
-- fails
def Int.fst : Int → ℕ
  | ⟦(p, n)⟧ => p
```

注意 `Int.fst ⟦(0, 0)⟧ = 0` 且 `Int.fst ⟦(1, 1)⟧ = 1`。然而由于 $⟦(0, 0)⟧ = ⟦(1, 1)⟧$，我们得到 $0 = 1$，矛盾。

我们可以使用特征定理 `Int.add_Eq` 来证明关于 `Int.add` 的其他定理，例如

```lean
theorem Int.add_zero (i : Int) :
    Int.add Int.zero i = i :=
  by
     induction i using Quotient.inductionOn with
     | h pn =>
       cases pn with
       | mk p n => simp [Int.zero, Int.add]
```

我们以 `Quotient.inductionOn` 作为归纳原则调用 `induction` 策略对 $i$ 进行分情况讨论，把 $i$ 替换为 $⟦op("pn")⟧$，其中 $op("pn")$ 是基类型 $NN times NN$ 的任意值。然后我们对 $op("pn")$ 进行分情况讨论，得到对偶 $(p, n)$。最后，我们使用 `Int.zero` 的定义和 `Int.add` 的特征方程化简目标。

=== 第二个例子：无序对偶

无序对偶是不区分第一和第二分量的对偶。它们通常写作 ${a, b}$。我们把 $alpha$ 上的无序对偶类型 `UPair α` 引入为对偶 $(a, b)$ 关于关系“包含相同元素”的商：

```lean
instance UPair.Setoid (α : Type) : Setoid (α × α) :=
  { r :=
      fun ab1 ab2 : α × α ↦
         ({Prod.fst ab1, Prod.snd ab1} : Set α) =
         ({Prod.fst ab2, Prod.snd ab2} : Set α)
    iseqv :=
      { refl := by simp
        symm := by aesop
        trans := by aesop } }

theorem UPair.Setoid_Iff {α : Type} (ab1 ab2 : α × α) :
    ab1 ≈ ab2 ↔
    ({Prod.fst ab1, Prod.snd ab1} : Set α) =
    ({Prod.fst ab2, Prod.snd ab2} : Set α) :=
  by rfl

def UPair (α : Type) : Type :=
  Quotient (UPair.Setoid α)
```

很容易证明我们的对偶确实是无序的：

```lean
theorem UPair.mk_symm {α : Type} (a b : α) :
     (⟦(a, b)⟧ : UPair α) = ⟦(b, a)⟧ :=
  by
     apply Quotient.sound
     rw [UPair.Setoid_Iff]
     aesop
```

无序对偶的另一种表示是基数为 $1$ 或 $2$ 的集合。下面的操作把 `UPair α` 值转换为那种表示：

```lean
def Set_of_UPair {α : Type} : UPair α → Set α :=
  Quotient.lift (fun ab : α × α ↦ {Prod.fst ab, Prod.snd ab})
    (by
       intro ab1 ab2 h
       rw [UPair.Setoid_Iff] at *
       exact h)
```

=== 通过规范化和子类型的替代定义

商类型的每个元素对应于基类型的一个 $≈$-等价元素类。如果存在一种系统化的方式为每个 $≈$-等价类获得规范代表，我们可以用子类型代替商，只保留规范代表并过滤掉其他元素。

考虑上面构造的整数商类型 `Int`。我们观察到 $(7, 0)$、$(8, 1)$、$(9, 2)$ 和 $(10, 3)$ 都表示整数 $7$，但直观上 $(7, 0)$ 似乎比其他几个更好。我们说对偶 $(p, n)$ 是*规范的*（canonical），如果 $p$ 或 $n$ 为 $0$：

```lean
inductive Int.IsCanonical : ℕ × ℕ → Prop where
  | nonpos {n : ℕ} : Int.IsCanonical (0, n)
  | nonneg {p : ℕ} : Int.IsCanonical (p, 0)
```

整数于是由规范的自然数对偶组成：

```lean
def Int : Type :=
  {pn : ℕ × ℕ // Int.IsCanonical pn}
```

显然，每个整数可以用且仅用一种方式表示。整数上的操作如 `+` 和 `*` 随后必须提供规范结果。幸运的是，规范化自然数对偶很容易：

```lean
def Int.normalize : ℕ × ℕ → ℕ × ℕ
  | (p, n) => if p ≥ n then (p - n, 0) else (0, n - p)

theorem Int.IsCanonical_normalize (pn : ℕ × ℕ) :
    Int.IsCanonical (Int.normalize pn)
```

对于无序对偶，没有明显的规范形式，除了总是把较小的元素放在前面（或后面）。这需要在 $alpha$ 上有线性序 $<=$：

```lean
def UPair.IsCanonical {α : Type} [LinearOrder α] :
    α × α → Prop
  | (a, b) => a ≤ b

def UPair (α : Type) [LinearOrder α] : Type :=
  {ab : α × α // UPair.IsCanonical ab}
```

回到 `Int.IsCanonical`，我们注意到 $(0, 0)$ 是规范的有两个证明，分别使用 `Int.IsCanonical.nonpos` 或 `Int.IsCanonical.nonneg`。这不是问题，因为由证明无关性这些证明必定相等。

== 本章新引入的 Lean 构造汇总

#table(
  columns: (auto, 1fr),
  align: (left, left),
  stroke: 0.5pt + luma(180),
  inset: 5pt,
  table.header([*声明*], [*说明*]),
  [`noncomputable`], [为非可计算声明加前缀],
  table.header([*常量*], [*说明*]),
  [`Classical.choice`], [返回非空类型任意元素的函数],
  [`Classical.choose`], [给定存在证明时返回见证的函数],
  [`Quotient`], [为给定集合体实例创建商类型的函数],
  [`Quotient.lift`], [把一元函数提升到商类型的函数],
  [`Quotient.lift2`], [把二元函数提升到商类型的函数],
  [`Setoid`], [带等价关系的类型的类型类],
  [`Sort u`], [层级为 $u$ 的宇宙],
  [`Subtype.mk`], [构造子类型值的函数],
  [`Subtype.property`], [从子类型值提取性质的函数],
  [`Subtype.val`], [从子类型值提取基值的函数],
  table.header([*记号*], [*说明*]),
  [`{x : α // P[x]}`], [$alpha$ 中所有满足 $P[x]$ 的 $x$ 的子类型],
  [`≈`], [集合体上的等价关系（用于商）],
  [`Prop`], [`Sort 0` 的缩写],
  [`Type u`], [`Sort (u + 1)` 的缩写],
  table.header([*定理*], [*说明*]),
  [`Classical.axiomOfChoice`], [传统选择公理],
  [`Classical.choose_spec`], [`Classical.choose` 的特征性质],
  [`Quotient.exact`], [商类型上的相等蕴涵基类型上的 $≈$],
  [`Quotient.inductionOn`], [商类型值的归纳原则],
  [`Quotient.sound`], [基类型上的 $≈$ 蕴涵商类型上的相等],
  [`Subtype.eq`], [基类型上的相等蕴涵子类型的相等],
)
