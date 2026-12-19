#import "style.typ": *

= 基本数学结构

本章中，我们介绍关于群、域和线性序等基本数学结构的定义和证明。

== 单个二元运算符上的类型类

在数学中，群是一个集合 $G$ 配备一个二元运算符 $dot : G times G -> G$，满足以下性质，称为*群公理*：

- 结合律：对所有 $a, b, c in G$，有 $(a dot b) dot c = a dot (b dot c)$；
- 单位元：存在元素 $e in G$ 使得对所有 $a in G$，有 $e dot a = a$；
- 逆元：对每个 $a in G$，存在记作 $a^(-1)$ 的逆元使得 $a^(-1) dot a = e$。

在 Lean 中，群的一个类型类可以如下定义：

```lean
class Group (α : Type) where
  mul          : α → α → α
  one          : α
  inv          : α → α
  mul_assoc    : ∀a b c, mul (mul a b) c = mul a (mul b c)
  one_mul      : ∀a, mul one a = a
  mul_left_inv : ∀a, mul (inv a) a = one
```

然而，这不是官方定义。群是更大的代数结构层次结构的一部分。

群运算可以写成乘法形式（运算符 $*$，单位元 $1$，逆元 $a^(-1)$）或加法形式（运算符 $+$，单位元 $0$，逆元 $-a$）。这就是为什么 Lean 为群提供两个类型类：乘法的 `Group` 和加法的 `AddGroup`。它们本质相同，只是为其常量和性质使用不同的名字。

任何满足群公理的类型都可以注册为 `Group` 或 `AddGroup`。为了说明这一点，我们将定义模 $2$ 整数类型 `Int2`，也称为 $ZZ \/ 2 ZZ$ 或 $ZZ_2$，并把它注册为 `AddGroup`。类型 `Int2` 有两个元素：

```lean
inductive Int2 : Type where
  | zero
  | one
```

加法定义如下：

```lean
def Int2.add : Int2 → Int2 → Int2
  | Int2.zero, a        => a
  | Int2.one, Int2.zero => Int2.one
  | Int2.one, Int2.one  => Int2.zero
```

要实例化 `AddGroup`，我们需要提供以下常量和性质：

$ "add" : alpha -> alpha -> alpha $
$ "zero" : alpha $
$ "neg" : alpha -> alpha $
$ "add_assoc" : forall a b c, op("add") (op("add") a b) c = op("add") a (op("add") b c) $
$ "zero_add" : forall a, op("add") "zero" a = a $
$ "add_zero" : forall a, op("add") a "zero" = a $
$ "neg_add_cancel" : forall a, op("add") (op("neg") a) a = "zero" $
$ "nsmul" : NN -> alpha -> alpha $
$ "zsmul" : ZZ -> alpha -> alpha $

常量 $"AddGroup.add"$、$"AddGroup.zero"$ 和 $"AddGroup.neg"$ 对应于二元运算符、单位元和逆元。性质 $"AddGroup.add_assoc"$、$"AddGroup.zero_add"$ 和 $"AddGroup.neg_add_cancel"$ 对应于三条群公理。由于技术原因，我们还必须证明冗余性质 $"AddGroup.add_zero"$，并提供 $n$ 倍加法的定义 $"AddGroup.nsmul"$ 和 $"AddGroup.zsmul"$。

类型 `Int2` 可以如下注册为群：

```lean
instance Int2.AddGroup : AddGroup Int2 :=
  { add             := Int2.add
    zero            := Int2.zero
    neg             := fun a ↦ a
    add_assoc       :=
      by
         intro a b c
         cases a <;>
           cases b <;>
           cases c <;>
           rfl
    zero_add        :=
      by
         intro a
         cases a <;>
           rfl
    add_zero        :=
      by
         intro a
         cases a <;>
           rfl
    neg_add_cancel  :=
      by
         intro a
         cases a <;>
           rfl
    nsmul         :=
      @nsmulRec Int2 (Zero.mk Int2.zero) (Add.mk Int2.add)
    zsmul         :=
      @zsmulRec Int2 (Zero.mk Int2.zero) (Add.mk Int2.add)
        (Neg.mk (fun a ↦ a))
        (@nsmulRec Int2 (Zero.mk Int2.zero) (Add.mk Int2.add)) }
```

对于 $"AddGroup.nsmul"$ 和 $"AddGroup.zsmul"$，我们使用 mathlib 提供的默认定义。

多亏了上面的类型类实例，我们现在可以写 $0$、$+$、$-$ 等等：

```lean
#reduce Int2.one + 0 - 0 - Int2.one
```

代数层次结构还包含更多具有一个二元运算符的类型类。主要的一些列在下面：

#table(
  columns: (auto, 1fr, auto),
  align: (left, left, left),
  stroke: 0.5pt + luma(190),
  inset: 4pt,
  table.header([*类型类*], [*性质*], [*例子*]),
  [`Semigroup`], [$*$ 的结合律], [$RR, QQ, ZZ, NN$],
  [`Monoid`], [带单位 $1$ 的 `Semigroup`], [$RR, QQ, ZZ, NN$],
  [`LeftCancelSemigroup`], [带 $c * a = c * b -> a = b$ 的 `Semigroup`], [],
  [`RightCancelSemigroup`], [带 $a * c = b * c -> a = b$ 的 `Semigroup`], [],
  [`Group`], [带逆元 $a^(-1)$ 的 `Monoid`], [],
)

这些结构中的大多数都有交换版本（其中对所有元素 $a, b$ 有 $a dot b = b dot a$）：`CommSemigroup`、`CommMonoid`、`CommGroup`。这些结构也都有以 `Add` 为前缀的加法对应物：

#table(
  columns: (auto, 1fr, auto),
  align: (left, left, left),
  stroke: 0.5pt + luma(190),
  inset: 4pt,
  table.header([*类型类*], [*性质*], [*例子*]),
  [`AddSemigroup`], [$+$ 的结合律], [$RR, QQ, ZZ, NN$],
  [`AddMonoid`], [带单位 $0$ 的 `AddSemigroup`], [$RR, QQ, ZZ, NN$],
  [`AddLeftCancelSemigroup`], [带 $c + a = c + b -> a = b$ 的 `AddSemigroup`], [$RR, QQ, ZZ, NN$],
  [`AddRightCancelSemigroup`], [带 $a + c = b + c -> a = b$ 的 `AddSemigroup`], [$RR, QQ, ZZ, NN$],
  [`AddGroup`], [带逆元 $-$ 的 `AddMonoid`], [$RR, QQ, ZZ$],
)

尽管加法类型类只是其乘法对应物的副本，但在构造具有不止一个二元运算符的代数结构（如环和域）时，它们至关重要。为避免复制所有基于乘法类型类的定理和定义，复制过程通过元程序自动化。

`AddMonoid` 的一个例子实例是类型 `List α`，以空列表 `[]` 为零、追加运算符 `++` 为加法：

```lean
instance List.AddMonoid {α : Type} : AddMonoid (List α) :=
  { zero      := []
    add       := fun xs ys ↦ xs ++ ys
    add_assoc := List.append_assoc
    zero_add  := List.nil_append
    add_zero  := List.append_nil
    nsmul     :=
      @nsmulRec (List α) (Zero.mk [])
        (Add.mk (fun xs ys ↦ xs ++ ys))}
```

我们可以继续把 `List α` 连同 `[]` 和 `++` 注册为 `AddLeftCancelSemigroup` 和 `AddRightCancelSemigroup`。

下面的图说明了其中一些类型类之间的关系。在本图及后续图中，从 $X$ 到 $Y$ 的箭头表示“$X$ 继承 $Y$ 的所有常量和性质”。

#align(center)[
#table(
  columns: (auto, auto, auto),
  stroke: none,
  column-gutter: 18pt,
  row-gutter: 12pt,
  align: center,
  [`Semigroup` $arrow.r$ `Monoid`], [`Monoid` $arrow.r$ `Group`], [],
  [`CommSemigroup` $arrow.r$ `CommMonoid`], [`CommMonoid` $arrow.r$ `CommGroup`], [],
  [`AddSemigroup` $arrow.r$ `AddMonoid`], [`AddMonoid` $arrow.r$ `AddGroup`], [],
  [`AddCommSemigroup` $arrow.r$ `AddCommMonoid`], [`AddCommMonoid` $arrow.r$ `AddCommGroup`], [],
)
]

== 两个二元运算符上的类型类

加法结构和乘法结构被合并，形成具有两个二元运算符的更复杂结构。其中之一是*域*（field）。域 $F$ 由以下性质定义：

- $F$ 在称为加法的运算符 $+$ 下构成交换群，单位元为 $0$。
- $F without {0}$ 在称为乘法的运算符 $*$ 下构成交换群。
- 乘法对加法满足分配律——即对所有 $a, b, c in F$，有 $a * (b + c) = a * b + a * c$。

运行 `#print Field`，我们可以显示 `Field` 所需的所有常量和性质。同样，由于其构造方式，该类型类包含一些冗余的性质和定义。

现在我们通过用 `Field` 类型类实例化 `Int2` 来展示 `Int2` 是一个域。首先，我们必须定义 `Int2` 上的乘法：

```lean
def Int2.mul : Int2 → Int2 → Int2
  | Int2.one, a => a
  | Int2.zero, _ => Int2.zero
```

要声明 `Int2` 为域，我们可以使用语法 `Int2.AddGroup with` 复用上面定义的实例 `Int2.AddGroup`。我们可以如下证明其余性质：

```lean
instance Int2.Field : Field Int2 :=
  { Int2.AddGroup with
    one             := Int2.one
    mul             := Int2.mul
    inv             := fun a ↦ a
    add_comm        :=
      by
         intro a b
         cases a <;>
           cases b <;>
           rfl
    exists_pair_ne :=
      by
         apply Exists.intro Int2.zero
         apply Exists.intro Int2.one
         simp
    zero_mul        :=
      by
         intro a
         rfl
    mul_zero        :=
      by
         intro a
         cases a <;>
           rfl
    one_mul         :=
      by
         intro a
         rfl
    mul_one         :=
      by
         intro a
         cases a <;>
           rfl
    mul_inv_cancel :=
      by
         intro a h
         cases a
         · apply False.elim
           apply h
           rfl
         · rfl
    inv_zero        := by rfl
    mul_assoc       :=
      by
         intro a b c
         cases a <;>
         cases b <;>
         cases c <;>
         rfl
    mul_comm        :=
      by
         intro a b
         cases a <;>
           cases b <;>
           rfl
    left_distrib    :=
      by
         intro a b c
         cases a <;>
           cases b <;>
           rfl
    right_distrib :=
      by
         intro a b c
         cases a <;>
           cases b <;>
           cases c <;>
           rfl
    nnqsmul         := _
    nnqsmul_def     :=
      by
         intro a b
         rfl
    qsmul           := _
    qsmul_def :=
      by
         intro a b
         rfl
    nnratCast_def :=
      by
         intro q
         rfl }
```

有了这个类型类实例化，我们现在可以使用记号 $1$、$*$、$\/$ 等等：

```lean
#reduce (1 : Int2) * 0 / (0 - 1)
```

该命令打印 `Int2.zero`。这里类型注解 `: Int2` 是必要的，以告诉 Lean 我们想在 `Int2` 中而不是默认的 $NN$ 中计算。我们甚至可以在 `Int2` 中使用任意数字。例如，数字 $3$ 被解释为 $1 + 1 + 1$，它在 `Int2` 中等于 $1$：

```lean
#reduce (3 : Int2)
```

该命令打印 `Int2.one`。

除了 `Field` 之外，还有许多具有两个二元运算符的结构的类型类。主要的一些是：

#table(
  columns: (auto, 1fr, auto),
  align: (left, left, left),
  stroke: 0.5pt + luma(190),
  inset: 4pt,
  table.header([*类型类*], [*性质*], [*例子*]),
  [`Semiring`], [带分配律的 `Monoid` 和 `AddCommMonoid`], [$RR, QQ, ZZ, NN$],
  [`CommSemiring`], [带 $*$ 交换律的 `Semiring`], [$RR, QQ, ZZ, NN$],
  [`Ring`], [带分配律的 `Monoid` 和 `AddCommGroup`], [$RR, QQ, ZZ$],
  [`CommRing`], [带 $*$ 交换律的 `Ring`], [$RR, QQ, ZZ$],
  [`DivisionRing`], [带乘法逆元的 `Ring`], [$RR, QQ$],
  [`Field`], [带 $*$ 交换律的 `DivisionRing`], [$RR, QQ$],
)

下面的图说明了这些类型类之间的关系。

#align(center)[
#table(
  columns: (auto, auto, auto),
  stroke: none,
  column-gutter: 18pt,
  row-gutter: 12pt,
  align: center,
  [`Semiring` $arrow.r$ `Ring`], [`Ring` $arrow.r$ `DivisionRing`], [],
  [`CommSemiring` $arrow.r$ `CommRing`], [`CommRing` $arrow.r$ `Field`], [],
)
]

`Field` 类型类要求性质 $forall a, a \/ 0 = 0$。这只是一种使除法成为完全函数的约定。数学家会把除法看作部分函数。以这种方式把部分函数完全化没有害处。

一旦用特定类型实例化了类型类，我们就可以使用 `ring` 策略来规范化包含该类型上运算符的项。例如：

```lean
theorem ring_example (a b : Int2) :
    (a + b) ^ 3 = a ^ 3 + 3 * a ^ 2 * b + 3 * a * b ^ 2 + b ^ 3
    :=
  by ring
```

该策略可用于任何被声明为域或更一般地声明为交换半环的类型。

== 强制转换

当在同一个定理中组合来自 $NN$、$ZZ$、$QQ$ 和 $RR$ 的数时，我们可能想把一种类型转换为另一种类型。例如，给定一个自然数，我们可能需要把它转换为整数。考虑下面的定理，注意乘法参数的类型：

```lean
theorem neg_mul_neg_Nat (n : ℕ) (z : ℤ) :
    (- z) * (- n) = z * n :=
  by simp
```

令人惊讶的是，这个陈述不会报错，尽管否定 $-n$ 没有在 $n : NN$ 上定义，而且 $z : ZZ$ 与 $n : NN$ 的乘法也没有定义。

诊断命令 `#check neg_mul_neg_Nat` 告诉我们发生了什么：

```lean
neg_mul_neg_Nat : ∀ (n : ℕ) (z : ℤ), -z * -↑n = z * ↑n
```

Lean 有一种机制，在必要时引入*强制转换*（coercions），记作 $↑$ 或 `coe`。这个强制转换算子可以被设置为在任意类型之间提供隐式转换。许多强制转换已经就位，包括：

- `coe : ℕ → α` 把 $NN$ 转换为另一个半环 $alpha$；
- `coe : ℤ → α` 把 $ZZ$ 转换为另一个环 $alpha$；
- `coe : ℚ → α` 把 $QQ$ 转换为另一个除环 $alpha$。

我们可以提供类型注解来记录我们的意图或帮助 Lean 确定把强制转换放在哪里，如下例：

```lean
theorem neg_Nat_mul_neg (n : ℕ) (z : ℤ) :
    (- n : ℤ) * (- z) = n * z :=
  by simp
```

在涉及强制转换的证明中，`norm_cast` 策略可能很方便。它有助于像 $⊢ m n : NN, h : ↑m = ↑n ⊢ m = n$ 这样的目标：

```lean
theorem Eq_coe_int_imp_Eq_Nat (m n : ℕ)
      (h : (m : ℤ) = (n : ℤ)) :
    m = n :=
  by norm_cast at h
```

类似地，它有助于目标 $⊢ m n : NN ⊢ ↑m + ↑n = ↑(m + n)$：

```lean
theorem Nat_coe_Int_add_eq_add_Nat_coe_Int (m n : ℕ) :
    (m : ℤ) + (n : ℤ) = ((m + n : ℕ) : ℤ) :=
  by norm_cast
```

`norm_cast` 策略依赖于以下定理：

$ "Nat.cast_add" : forall a b : NN, ↑(a + b) = ↑a + ↑b $
$ "Int.cast_add" : forall a b : ZZ, ↑(a + b) = ↑a + ↑b $
$ "Rat.cast_add" : forall a b : QQ, ↑(a + b) = ↑a + ↑b $

== 规范化策略

代数策略 `ring` 和强制转换策略 `norm_cast` 通过规范化工作：它们重写表达式，希望它们变得语法相等，此时相等就很容易证明。与 `rw` 和 `simp` 一样，当它们取得一些进展但没有完全证明目标时，会产生子目标。

可选的位置参数与重写策略相同（第 3.5 节）。

=== `ring`

```lean
ring ⟦ at position ⟧
```

`ring` 策略通过规范化表达式并语法比较结果，证明交换环和半环（如 $NN$、$ZZ$、$QQ$ 和 $RR$）上的等式。

=== `norm_cast`

```lean
norm_cast ⟦ at position ⟧
```

`norm_cast` 策略把强制转换移到表达式外部，作为一种化简形式。

== 列表、多重集与有限集

前几章我们已经看到许多如何在列表上使用的例子。但在做出新定义或陈述新定理时，我们也应该反思诸如多重集和有限集之类的替代方案。

考虑下面的定义，它基于我们在第 5.8 节引入的二叉树：

```lean
def List.elems : Tree ℕ → List ℕ
  | Tree.nil        => []
  | Tree.node a l r => a :: List.elems l ++ List.elems r
```

该函数返回树中出现的所有元素的列表。它从左到右深度优先遍历树。但对于某些应用，我们可能不关心元素的顺序。

这就是*多重集*（multisets）发挥作用的地方。对于多重集，我们有 ${3, 2, 1, 2} = {1, 2, 2, 3}$，而两个列表 `[3, 2, 1, 2]` 和 `[1, 2, 2, 3]` 不同。多重集定义为列表对重排取的商类型。我们可以如下用多重集重做上面的定义：

```lean
def Multiset.elems : Tree ℕ → Multiset ℕ
  | Tree.nil        => ∅
  | Tree.node a l r =>
    {a} ∪ Multiset.elems l ∪ Multiset.elems r
```

使用这个定义，我们可以证明 `Multiset.elems t = Multiset.elems (mirror t)`，而 `List.elems t = List.elems (mirror t)` 一般不成立。

对于某些应用，我们可能想更进一步，不仅忽略顺序，还忽略每个元素在树中出现的次数，只区分出现与不出现。这就是*有限集*（finsets）发挥作用的地方。对于有限集，我们有 ${3, 2, 1, 2} = {1, 2, 3}$。有限集定义为不包含任何重复元素的多重集的子类型。（另一种可能的定义是有限集合的子类型。）我们可以如下用有限集重做上面的定义：

```lean
def Finset.elems : Tree ℕ → Finset ℕ
  | Tree.nil        => ∅
  | Tree.node a l r => {a} ∪ Finset.elems l ∪ Finset.elems r
```

对于列表和多重集，Lean 提供了求和与求积运算符来对所有元素相加或相乘。下面，前两条命令打印 $9$，后两条打印 $24$：

```lean
#eval List.sum [2, 3, 4]
#eval Multiset.sum ({2, 3, 4} : Multiset ℕ)

#eval List.prod [2, 3, 4]
#eval Multiset.prod ({2, 3, 4} : Multiset ℕ)
```

这些运算符要求元素类型被声明为 `AddMonoid`（用于求和）或 `Monoid`（用于求积）的实例。多重集版本还要求为 `AddCommMonoid` 或 `CommMonoid` 声明实例，因为结果不能依赖于元素相加或相乘的顺序。

== 序类型类

上面引入的许多结构都可以排序。例如，自然数上熟悉的序可以定义为

```lean
inductive Nat.le : ℕ → ℕ → Prop where
  | refl : ∀a : ℕ, Nat.le a a
  | step : ∀a b : ℕ, Nat.le a b → Nat.le a (b + 1)
```

这是一个*线性序*（linear order）的例子。线性序（或全序）是一个二元关系 $<=$，使得对所有 $a$、$b$ 和 $c$，以下性质成立：

- 自反性：$a <= a$；
- 传递性：若 $a <= b$ 且 $b <= c$，则 $a <= c$；
- 反对称性：若 $a <= b$ 且 $b <= a$，则 $a = b$；
- 完全性：$a <= b$ 或 $b <= a$。

如果一个关系有前三条性质，它是一个*偏序*（partial order）。例子是集合、有限集或多重集上的子集关系 $⊆$。如果一个关系有前两条性质，它是一个*预序*（preorder）。例子是按长度比较列表。

在 Lean 中，不同种类的序有类型类：`LinearOrder`、`PartialOrder` 和 `Preorder`。`Preorder` 类有一个常量和两条性质：

$ "le" : alpha -> alpha -> "Prop" $
$ "le_refl" : forall a : alpha, op("le") a a $
$ "le_trans" : forall a b c : alpha, op("le") a b -> op("le") b c -> op("le") a c $

`PartialOrder` 类有额外性质

$ "le_antisymm" : forall a b : alpha, op("le") a b -> op("le") b a -> a = b $

而 `LinearOrder` 有额外性质

$ "le_total" : forall a b : alpha, op("le") a b or op("le") b a $

我们可以如下声明按长度比较列表的 `List α` 上的预序：

```lean
instance List.length.Preorder {α : Type} : Preorder (List α) :=
  { le := fun xs ys ↦ List.length xs ≤ List.length ys
    lt := fun xs ys ↦ List.length xs < List.length ys
    le_refl :=
      by
         intro xs
         apply Nat.le_refl
    le_trans :=
      by
         intro xs ys zs
         exact Nat.le_trans
    lt_iff_le_not_ge :=
      by
         intro a b
         exact Nat.lt_iff_le_not_le }
```

我们在第 11 章讨论的完备格作为另一个类型类 `CompleteLattice` 形式化，它扩展 `PartialOrder`。

#align(center)[
#table(
  columns: (auto, auto, auto),
  stroke: none,
  column-gutter: 18pt,
  row-gutter: 12pt,
  align: center,
  [`Preorder` $arrow.r$ `PartialOrder`], [`PartialOrder` $arrow.r$ `LinearOrder`], [],
  [], [`PartialOrder` $arrow.r$ `CompleteLattice`], [],
)
]

最后，Lean 提供了把序与代数结构结合起来的类型类：`OrderedCancelCommMonoid`、`OrderedCommGroup`、`OrderedSemiring`、`LinearOrderedSemiring`、`LinearOrderedCommRing`、`LinearOrderedField`。所有这些数学结构都通过单调性规则（例如 $a <= b -> c <= d -> a + c <= b + d$）和消去规则（例如 $c + a <= c + b -> a <= b$）把 $<=$ 和 $<$ 与常量 $0$、$1$、$+$ 和 $*$ 联系起来。

== 本章新引入的 Lean 构造汇总

#table(
  columns: (auto, 1fr),
  align: (left, left),
  stroke: 0.5pt + luma(180),
  inset: 6pt,
  table.header([*记号*], [*说明*]),
  [`↑`], [强制转换算子 `coe`],
  table.header([*策略*], [*说明*]),
  [`norm_cast`], [规范化强制转换],
  [`ring`], [规范化环表达式],
)
