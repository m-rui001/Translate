#import "style.typ": *

= 函数式编程

我们更仔细地考察类型化函数式编程的精髓：归纳类型、归纳证明、递归函数、模式匹配、结构（记录）以及类型类。这里涵盖的概念在 *Theorem Proving in Lean 4* [13] 第 7 至 10 章中有更详细的描述。

== 归纳类型

归纳类型是仿照类型化函数式编程语言（如 Haskell、ML、OCaml）的数据类型建模的。它们也让人想起 Scala 中的 sealed class。在第 2 章，我们见过一些基本的归纳类型：自然数、算术表达式类型以及有限列表。本章中，我们重新审视列表并研究二叉树，还简要看一下长度为 $n$ 的向量这一依赖类型。

回忆自然数作为归纳类型的定义：

```lean
inductive Nat : Type where
  | zero : Nat
  | succ : Nat → Nat
```

这定义了类型 $"Nat"$ 以及两个常量 $"Nat.zero"$ 和 $"Nat.succ"$，称为*构造子*。该定义还断言了构造子的一些性质。此外，它引入了更多在内部用于支持归纳和递归的常量。

正如第 2.1 节所见，归纳类型是这样的类型：其成员恰好是能够通过有限次应用其构造子建立的所有值，且只有这些。格言：

- *没有垃圾*（No junk）：类型中除了能用构造子表达的值外，没有其他值。
- *没有混淆*（No confusion）：用不同构造子组合建立的值是不同的。

对自然数而言，“没有垃圾”意味着没有不能用 $"Nat.zero"$ 和 $"Nat.succ"$ 的有限组合表达的特殊值（如 $-1$、$epsilon$、$infinity$ 或 $"NaN"$）；而“没有混淆”确保对所有 $n$，$"Nat.zero" != "Nat.succ" n$，以及 $"Nat.succ"$ 是单射。此外，归纳类型的值总是有限的。无限项

$ "Nat.succ (Nat.succ (Nat.succ (Nat.succ" dots ")))" $

不是一个值。也不存在值 $n$ 使得 $"Nat.succ" n = n$，我们将在下面证明这一点。

归纳类型使用起来非常方便，因为它们支持归纳和递归，而且其构造子表现良好。但并非所有类型都能定义为归纳类型。特别是，像 $QQ$（有理数）和 $RR$（实数）这样的数学类型需要更精细的构造，基于商和子类型。这将在第 12 章和第 14 章解释。

== 结构归纳

结构归纳是数学归纳法对任意归纳类型的推广。要对 $n$ 进行结构归纳来证明目标 $n : NN ⊢ P[n]$，只需证明两个子目标，传统上称为基例和归纳步：

$ (⊢ P[0]) quad quad (k : NN, i h : P[k] ⊢ P[k + 1]) $

当然，我们也可以写 $"Nat.zero"$ 和 $"Nat.succ" k$ 而不是 $0$ 和 $k + 1$。

一般而言，情况更复杂。目标可能包含一些不依赖于 $n$ 的额外假设（如 $Q$），以及一些依赖于 $n$ 的假设（如 $R[n]$）。假设每种各有一个假设，初始目标为

$ h_Q : Q, n : NN, h_R : R[n] ⊢ S[n] $

对 $n$ 的结构归纳随后产生两个子目标

$ h_Q : Q, h_R : R[0] ⊢ S[0] $
$ h_Q : Q, k : NN, i h : R[k] -> S[k], h_R : R[k + 1] ⊢ S[k + 1] $

假设 $Q$ 只是原封不动地从初始目标带过来，而 $R[n] ⊢ S[n]$ 的处理几乎就等同于目标目标是 $R[n] -> S[n]$ 的情形。通过在上面第一个例子中取 $P[n] := R[n] -> S[n]$，很容易验证这一点。由于这个一般格式非常冗长且信息量不大（既然我们已经理解了它的工作原理），从现在起，我们将尽可能以最简单的形式呈现目标，不带额外假设。

对于列表，给定目标 $x s : "list" alpha ⊢ P[x s]$，对 $x s$ 的结构归纳产生

$ ⊢ P[[]] $
$ y : alpha, y s : "list" alpha, i h : P[y s] ⊢ P[y :: y s] $

当然，也可以写 $"List.nil"$ 和 $"List.cons" y y s$。$y$ 没有关联的归纳假设，因为 $y$ 不是列表类型。

对于算术表达式，基例是

$ i : ZZ ⊢ P["AExp.num" i] quad x : "String" ⊢ P["AExp.var" x] $

归纳步是

$ e_1 e_2 : "AExp", i h_1 : P[e_1], i h_2 : P[e_2] ⊢ P["AExp.add" e_1 e_2] $
$ e_1 e_2 : "AExp", i h_1 : P[e_1], i h_2 : P[e_2] ⊢ P["AExp.sub" e_1 e_2] $
$ e_1 e_2 : "AExp", i h_1 : P[e_1], i h_2 : P[e_2] ⊢ P["AExp.mul" e_1 e_2] $
$ e_1 e_2 : "AExp", i h_1 : P[e_1], i h_2 : P[e_2] ⊢ P["AExp.div" e_1 e_2] $

注意关于 $e_1$ 和 $e_2$ 的两个归纳假设。

一般而言，结构归纳为每个构造子产生一个子目标。在每个子目标中，对于我们进行归纳的类型，所有构造子参数都有归纳假设可用。

给定归纳类型 $tau$，计算子目标的过程总是相同的：

+ 把 $P[ ]$ 中的洞替换为每个可能的构造子应用于新变量（如 $y :: y s$），产生的子目标数量等于构造子数量。
+ 把这些新变量（如 $y, y s$）加入局部语境。
+ 为所有类型为 $tau$ 的新变量添加归纳假设。

作为一个例子，我们将证明对所有 $n : NN$，$"Nat.succ" n != n$。我们先从一个非形式证明开始：

#quote(block: true)[
  证明是对 $n$ 的结构归纳。\
  情形 $0$：我们必须证明 $"Nat.succ" 0 != 0$。这由归纳类型构造子的“没有混淆”性质推出。\
  情形 $"Nat.succ" k$：归纳假设是 $"Nat.succ" k != k$。我们必须证明 $"Nat.succ" ("Nat.succ" k) != "Nat.succ" k$。由 $"Nat.succ"$ 的单射性，$"Nat.succ" ("Nat.succ" k) = "Nat.succ" k$ 等价于 $"Nat.succ" k = k$。因此只需证明 $"Nat.succ" k != k$，这恰好对应于归纳假设。　□
]

注意这个非形式证明的主要特征，你在自己的非形式论证中应努力重现：

- 证明一开始就明确宣告我们正在进行的证明类型（例如，哪种归纳，对哪个变量）。
- 各情形被清楚标识，且对每个情形，目标的目标和假设都陈述出来。
- 证明所依赖的关键定理被显式援引（例如 $"Nat.succ"$ 的单射性）。

现在让我们在 Lean 中完成证明：

```lean
theorem Nat.succ_neq_self (n : ℕ) :
    Nat.succ n ≠ n :=
  by
    induction n with
    | zero        => simp
    | succ n' ih =>
      intro hsucc
      apply ih
      apply Nat.succ.inj hsucc
```

这个证明有些人为，因为它可以被一次 `simp` 调用替代，但仍然具有说明性。

== 结构递归

结构递归是一种递归形式，它允许我们从进行递归的值上剥去一个构造子。下面的阶乘函数是结构递归的：

```lean
def fact : ℕ → ℕ
  | 0     => 0
  | n + 1 => (n + 1) * fact n
```

这里我们剥去的构造子是 $"Nat.succ"$（写作 `+ 1`）。这类函数保证在递归停止前只调用自己有限次；例如 `fact 12345` 会调用自己 $12345$ 次。称该函数*终止*。这一性质有助于确保逻辑一致性。

在结构递归中，方程的个数等于构造子的个数。初学者常常忍不住提供额外的冗余分支，如下例：

```lean
def factThreeCases : ℕ → ℕ
  | 0     => 0
  | 1     => 1
  | n + 1 => (n + 1) * factThreeCases n
```

抵制这种诱惑对你最有利。定义中的分支越多，对它们进行推理的工作就越多。记住那句话：一个好的定义抵得上三个定理。

对于结构递归函数，Lean 可以自动证明终止性。对于更一般的递归模式，终止检查可能失败。有时失败是有充分理由的，如下例：

```lean
-- fails
def illegal : ℕ → ℕ
  | n => illegal n + 1
```

如果 Lean 接受这个定义，我们就可以利用它证明 $0 = 1$，方法是从等式 $"illegal" n = "illegal" n + 1$ 的两边减去 $"illegal" n$。由 $0 = 1$，我们可以推出 $"False"$，再由 $"False"$ 推出任何东西。显然，我们不希望这样。

如果使用 `opaque` 和 `axiom`，那就没什么能救我们了：

```lean
opaque immoral : ℕ → ℕ

axiom immoral_eq (n : ℕ) :
    immoral n = immoral n + 1

theorem proof_of_False :
    False :=
  have hi : immoral 0 = immoral 0 + 1 :=
    immoral_eq 0
  have him :
    immoral 0 - immoral 0 = immoral 0 + 1 - immoral 0 :=
    by rw [←hi]
  have h0eq1 : 0 = 1 :=
    by simp at him
  show False from
    by simp at h0eq1
```

偏好 `def` 而非 `opaque` 和 `axiom` 的另一个原因是定义等式可以用于计算。每次引入一个定义，像 `rfl` 这样在计算意义下合一的策略就会变得更强，诊断命令 `#eval` 和 `#reduce` 也可以用于已定义的常量。

细心的读者会注意到，上面的阶乘定义在数学上是错误的：`fact` 和 `factThreeCases` 令人震惊地无论参数是什么都返回 $0$。我们确实是 facto 了。这些令人尴尬的错误提醒我们要测试定义并证明它们的一些性质。尽管有缺陷的公理不时出现，但更常见的是未能捕捉预期概念的定义。仅仅因为函数名叫 `fact`，并不意味着它真的计算阶乘。

== 模式匹配表达式

模式匹配不仅可以在 `def` 命令的顶层进行，还可以通过 `match` 表达式在项的内部深处进行。该构造具有如下一般语法：

```lean
match term₁, ..., termₘ with
  | pattern₁₁, ..., pattern₁ₘ => result₁
        ...
  | patternₙ₁, ..., patternₙₘ => resultₙ
```

该构造让人想起一些现代编程语言中的 `match`。上述 `match` 表达式的英文翻译如下：

#quote(block: true)[
  考虑项 $"term"_1, dots, "term"_m$。\
  如果它们分别具有形式 $"pattern"_(1 1), dots, "pattern"_(1 m)$，则产生 $"result"_1$。\
  ……\
  如果它们分别具有形式 $"pattern"_(n 1), dots, "pattern"_(n m)$，则产生 $"result"_n$。
]

模式可以包含变量、构造子以及无名占位符 `_`。$"result"_i$ 表达式可以引用相应模式中引入的变量。

下面的函数定义演示了表达式内部模式匹配的语法：

```lean
def bcount {α : Type} (p : α → Bool) : List α → ℕ
  | []      => 0
  | x :: xs =>
    match p x with
    | true => bcount p xs + 1
    | false => bcount p xs
```

`bcount` 函数计算列表中满足给定谓词 `p` 的元素个数。谓词的值域是 $"Bool"$。作为一般规则，我们会在程序中使用布尔类型 $"Bool"$，而在陈述程序的性质时使用命题类型 $"Prop"$。类型 $"Bool"$ 的两个值称为 `false` 和 `true`（小写）。 #footnote[Lean 也允许我们使用 `True` 和 `False`，但它们会隐式地从 $"Prop"$ 转换为 $"Bool"$。我们通常建议避免这种隐式强制转换。遗憾的是，没有办法禁用它们。] 联结词称为 `or`（中缀 `||`）、`and`（中缀 `&&`）和 `not`（前缀 `!`）。

下面的图展示了 $"Bool"$ 和 $"Prop"$ 的解释：

```text
                   ·     ···
  Bool:    ··                    Prop:
                        ··              ···
```

点表示元素，圆表示类型，矩形表示类型的类型或宇宙。我们看到 $"Bool"$ 被解释为一个有两个值的集合，而 $"Prop"$ 由无穷多个命题（类型）组成，每个命题有零个或多个证明（元素）。我们将在第 6 章细化这幅图。

我们不能对命题（类型为 $"Prop"$）进行模式匹配，但可以使用 `if`–`then`–`else`。例如，自然数上的 `min` 运算符可以如下定义：

```lean
def min (a b : ℕ) : ℕ :=
  if a ≤ b then a else b
```

这需要一个可判定的（即可执行的）命题。对于 $<=$ 就是如此：给定具体参数如 $35$ 和 $49$，Lean 可以把 $35 <= 49$ 归约为 $"True"$。Lean 使用一种称为*类型类*的机制来追踪可判定性，这将在下面解释。

== 结构

Lean 提供了定义结构（也称为记录）的方便的语法。它们本质上是带有一些语法糖的非递归单构造子归纳类型。

下面的定义引入了一个称为 $"RGB"$ 的结构，具有三个类型为 $NN$ 的字段，称为 `red`、`green` 和 `blue`：

```lean
structure RGB where
  red   : ℕ
  green : ℕ
  blue  : ℕ
```

这个定义的效果大致与以下命令相同：

```lean
inductive RGB : Type where
  | mk : ℕ → ℕ → ℕ → RGB

def RGB.red : RGB → ℕ
  | RGB.mk r _ _ => r

def RGB.green : RGB → ℕ
  | RGB.mk _ g _ => g

def RGB.blue : RGB → ℕ
  | RGB.mk _ _ b => b
```

我们可以把新结构定义为已有结构的扩展。下面的定义用第四个字段 `alpha` 扩展 $"RGB"$：

```lean
structure RGBA extends RGB where
  alpha : ℕ
```

定义结构的一般语法是

```lean
structure structure-name (params₁ : type₁) ... (paramsₖ : typeₖ)
  extends structure₁, ..., structureₘ where
  field-name₁ : field-type₁
    ...
  field-nameₙ : field-typeₙ
```

参数 $"params"_1, dots, "params"_k$ 实际上是额外的字段，但与 $"field-name"_1, dots, "field-name"_n$ 不同，它们存储在类型中，作为类型构造子（$"structure-name"$）的参数。

值可以用多种语法指定：

```lean
def pureRed : RGB :=
  RGB.mk 0xff 0x00 0x00

def pureGreen : RGB :=
  { red   := 0x00
    green := 0xff
    blue  := 0x00 }

def semitransparentGreen : RGBA :=
  { pureGreen with
    alpha := 0x7f }
```

`semitransparentGreen` 的定义从 `pureGreen` 复制所有值，除了 `alpha` 字段，它被显式设置。

接下来，我们定义一个称为 `shuffle` 的操作：

```lean
def shuffle (c : RGB) : RGB :=
  { red   := RGB.green c
    green := RGB.blue c
    blue  := RGB.red c }
```

该定义依赖于生成的选取器 $"RGB.red"$、$"RGB.green"$ 和 $"RGB.blue"$。除了 `RGB.red c`，我们也可以写 `c.red`，其他字段类似。有时我们会在 Lean 的输出中看到这种记号，即使我们自己不使用它。

连续三次应用 `shuffle` 与完全不应用相同：

```lean
theorem shuffle_shuffle_shuffle (c : RGB) :
    shuffle (shuffle (shuffle c)) = c :=
  by rfl
```

== 类型类

类型类是 Haskell 推广开来的一种机制，存在于若干证明助手中。在 Lean 中，类型类是一个结合抽象常量及其性质的结构类型。 #footnote[尽管名字如此，Lean 的类型类机制与 Scala 的隐式参数关系更密切，而不是 Haskell 的类型类。] 可以通过为常量提供具体定义并证明性质成立，来把某个类型声明为某个类型类的实例。Lean 根据类型检索相关的实例。

一个简单的例子是类型类 $"Inhabited"$，它只需要一个常量 $"Inhabited.default"$ 而没有性质：

```lean
class Inhabited (α : Type) : Type where
  default : α
```

语法与结构相同，只是用关键字 `class` 代替 `structure`。参数 $alpha$ 表示任意可能属于该类的类型。这个特定的类型类只有一个参数和一个字段，但一般而言，一个类型类可以有多个参数和多个字段。

任何至少有一个元素的类型都可以注册为 $"Inhabited"$ 类型类的实例。例如，我们可以选择一个任意数字作为默认值来注册 $NN$：

```lean
instance Nat.Inhabited : Inhabited ℕ :=
  { default := 0 }
```

这指定了一个名为 $"Nat.Inhabited"$、类型为 $"Inhabited" NN$ 的值。因为我们使用关键字 `instance` 而不是 `def`，该结构值被注册为规范实例，每当需要类型为 $"Inhabited" NN$ 的结构时就使用它。在存储类型类实例的全局表中，现在有一条记录

$ "Inhabited" NN ↦ "Nat.Inhabited" $

对于列表，空列表是一个显然的默认值，即使 $alpha$ 没有居民也可以构造：

```lean
instance List.Inhabited {α : Type} : Inhabited (List α) :=
  { default := [] }
```

这向全局表添加如下条目：

$ "Inhabited" ("List" ?alpha) ↦ "List.Inhabited" $

作为一个例子，注意类型为 $alpha -> beta$ 的有限函数可以用其函数表来表示，其类型为 $beta times dots times beta$（有 $|alpha|$ 个 $beta$ 副本）。相应地，$|alpha -> beta| = |beta|^|alpha|$。要使其为 $0$，必须同时有 $|beta| = 0$ 和 $|alpha| != 0$。换句话说，类型 $alpha -> beta$ 有居民，当且仅当（1）$beta$ 有居民，或（2）$alpha$ 没有居民。我们关注情况（1）：

```lean
instance Fun.Inhabited {α β : Type} [Inhabited β] :
  Inhabited (α → β) :=
  { default := fun a : α ↦ Inhabited.default }
```

该实例本身依赖于同一类型类但不同类型的一个实例。这种情况经常发生。

对偶（pair）的类型 $alpha times beta$ 也称为积类型，包含形如 $(a, b)$ 的值，其中 $a : alpha$、$b : beta$。给定对偶 $a b : alpha times beta$，可以分别写 $"Prod.fst" a b$ 和 $"Prod.snd" a b$ 来提取第一和第二个分量。要提供 $alpha times beta$ 的居民，我们需要 $alpha$ 的居民和 $beta$ 的居民：

```lean
instance Prod.Inhabited {α β : Type}
    [Inhabited α] [Inhabited β] :
  Inhabited (α × β) :=
  { default := (Inhabited.default, Inhabited.default) }
```

使用 $"Inhabited"$ 类型类，我们可以定义列表上的 `head` 操作：返回列表第一个元素的函数。因为空列表不含元素，在这种情况下没有有意义的值可返回。给定属于 $"Inhabited"$ 类型类的类型，我们可以直接返回默认值：

```lean
def head {α : Type} [Inhabited α] : List α → α
  | []     => Inhabited.default
  | x :: _ => x
```

我们通过写 `[Inhabited α]` 要求 $alpha$ 属于 $"Inhabited"$。这使我们能够在定义中访问 $"Inhabited.default"$。

语法 `[Inhabited α]` 为 `head` 常量添加一个隐式参数。但与其他隐式参数不同，Lean 会遍历所有已声明的实例执行类型类搜索，以确定该参数的值。因此，当运行命令

```lean
#eval head ([] : List ℕ)
```

时，Lean 会寻找一个 $"Inhabited" NN$ 实例，并找到我们上面声明的 $"Nat.Inhabited"$。在那个声明中，我们把 `default` 设为 $0$，所以 `#eval` 打印的就是它。如果有多个实例适用而 Lean 选错了，我们可以用 `@` 语法把类型类参数变为显式参数，并提供所需的类型类实例。

让我们更仔细地看看 $"Inhabited.default"$：

$ "Inhabited.default" {alpha : "Type"} [ "Inhabited" alpha] : alpha $

注意方括号 `[ ]` 的使用。当我们用 `Inhabited.default α` 定义 `head` 时，Lean 在已注册实例的全局表和局部语境中寻找 $"Inhabited" alpha$ 的实例。全局表中有 $"Inhabited" NN$ 的条目，但没有匹配 $"Inhabited" alpha$ 的。另一方面，局部语境包含一个类型为 $"Inhabited" alpha$ 的匿名参数，可以使用。

Lean 的核心库恰好按我们的方式定义了 $"List.head"$。在实践中，几乎所有类型都是非空的（值得注意的例外是 $"False"$），所以 $"Inhabited"$ 限制几乎不是问题。

我们可以证明关于 $"Inhabited"$ 类型类的抽象定理，例如

```lean
theorem head_head {α : Type} [Inhabited α] (xs : List α) :
    head [head xs] = head xs
```

假设 `[Inhabited α]` 是必要的，以便在类型为 $"List" alpha$ 的列表上使用运算符 `head`。如果省略这个假设，Lean 会报错说类型类合成失败。

还有更多只有常量而没有性质的类型类，包括：

```lean
class Zero (α : Type) where
  zero : α

class One (α : Type) where
  one : α

class Neg (α : Type) where
  neg : α → α

class Inv (α : Type) where
  inv : α → α

class Add (α : Type) where
  add : α → α → α

class Mul (α : Type) where
  mul : α → α → α
```

这些*句法类型类*引入的常量在不同语境中具有不同语义。例如，`one` 可以代表自然数 $1$、整数 $1$、实数 $1$、单位矩阵以及许多其他“一”的概念。这些类型类的主要目的是为丰富的代数类型类层次结构（群、幺半群、环、域等）奠定基础，并允许常见数学符号如 `+`、`*`、`0`、`1` 和 $-1$ 的重载。

句法类型类对可声明为实例的类型没有施加严格限制。相反，*语义类型类*包含限制给定常量行为的性质。

在第 3.6 节，我们遇到了以下语义类型类：

```lean
class Std.Commutative (α : Type) (f : α → α → α) where
  comm : ∀a b, f a b = f b a

class Std.Associative (α : Type) (f : α → α → α) where
  assoc : ∀a b c, f (f a b) c = f a (f b c)
```

这一次，关联的不是从类型到常量，而是从类型和函数到性质。Lean 不介意这种滥用：尽管它们被称为类型类，Lean 的类型类非常灵活，可以用来表达各种约束。

概念上，$"Std.Commutative"$ 是三元组 $(alpha, f, "comm")$ 的依赖类型，$"Std.Associative"$ 类似。$f$ 的类型依赖于 $alpha$，`comm` 的类型依赖于 $alpha$ 和 $f$。虽然它们是参数，但 $alpha$ 和 $f$ 也与 `comm` 一起存储。

在第 3.6 节，我们把 $NN$ 上的 `add` 函数注册为交换且结合的操作：

```lean
instance Associative_add : Std.Associative add :=
  { assoc := add_assoc }

instance Commutative_add : Std.Commutative add :=
  { comm := add_comm }
```

每当我们尝试访问 `@Std.Commutative.comm ℕ add` 时，就得到 `add_comm`，`@Std.Associative.assoc ℕ add` 类似。`ac_rfl` 策略会尝试为问题中所有二元运算符查找 `comm` 和 `assoc` 性质，并在它们存在时利用这些性质。

定义类型类的一般语法如下：

```lean
class class-name (params₁ : type₁) ... (paramsₖ : typeₖ)
  extends structure₁, ..., structureₘ where
  constant-name₁ : constant-type₁
    ...
  constant-nameₙ : constant-typeₙ
  property-name₁ : proposition₁
    ...
  property-nameₚ : propositionₚ
```

实例化类型类的一般语法如下：

```lean
instance instance-name : type-class arguments :=
  { constant₁ := definition₁,
    ...
    constantₙ := definitionₙ,
    property₁ := proof₁,
    ...
    propertyₚ := proofₚ }
```

== 列表

Lean 为有限列表提供了一个丰富的函数库。本节中，我们将回顾其中一些，并定义一些自己的函数；这些是熟悉 Lean 中函数式编程的好练习。

在第一个例子中，我们对列表做分情况讨论：

```lean
theorem head_head_cases {α : Type} [Inhabited α]
       (xs : List α) :
     head [head xs] = head xs :=
  by
     cases xs with
     | nil         => rfl
     | cons x xs' => rfl
```

这个证明依赖于 `cases`，它是 `induction` 的亲戚。它对参数进行分情况讨论，但不产生归纳假设。调用 `cases xs` 把目标 $⊢ P[x s]$ 转换为两个子目标 $⊢ P[[]]$ 和 $⊢ P[x :: x s']$。我们也可以使用 `induction xs`。如果你在 `induction` 和 `cases` 之间犹豫，你总可以选择 `induction`，之后再看看是否用到了归纳假设——如果没有用到，用 `cases` 替换 `induction` 来记录这一事实是良好的风格。

在结构化证明中，我们可以使用 `match` 表达式进行分情况讨论：

```lean
theorem head_head_match {α : Type} [Inhabited α]
       (xs : List α) :
     head [head xs] = head xs :=
   match xs with
   | List.nil        => by rfl
   | List.cons x xs' => by rfl
```

在下一个例子中，我们展示如何利用构造子的单射性。`cases` 策略利用单射性来化简两边都应用了同一构造子的方程。在下面的证明中，化简前的方程是 `x :: xs = y :: ys`：

```lean
theorem injection_example {α : Type} (x y : α) (xs ys : List α)
       (h : x :: xs = y :: ys) :
     x = y ∧ xs = ys :=
  by
     cases h
     simp
```

`cases` 策略在整个目标中把 $y$ 替换为 $x$，把 $y s$ 替换为 $x s$，产生子目标

$ ⊢ x = x and x s = x s $

`simp` 可以轻松证明它。

当构造子不同时，`cases` 策略也可用来检测不可能的情形：

```lean
theorem distinctness_example {α : Type} (y : α) (ys : List α)
      (h : [] = y :: ys) :
    False :=
  by cases h
```

接下来，我们定义列表上的 `map` 函数：一个把其参数 $f$（本身是一个函数）应用于集合中存储的所有元素的函数。

```lean
def map {α β : Type} (f : α → β) : List α → List β
  | []      => []
  | x :: xs => f x :: map f xs
```

注意，由于 $f$ 在递归调用中不变，我们把它作为整个定义的参数。另一种方式（也是对于在递归调用中变化的参数唯一可行的方式）如下：

```lean
def mapArgs {α β : Type} : (α → β) → List α → List β
  | _, []      => []
  | f, x :: xs => f x :: mapArgs f xs
```

`map` 函数的一个基本性质是：如果其参数是恒等函数 $fun x ↦ x$，则它没有效果：

```lean
theorem map_ident {α : Type} (xs : List α) :
     map (fun x ↦ x) xs = xs :=
  by
     induction xs with
     | nil           => rfl
     | cons x xs' ih => simp [map, ih]
```

另一个基本性质是：连续的 `map` 可以压缩为单个 `map`，其参数是所涉及函数的复合：

```lean
theorem map_comp {α β γ : Type} (f : α → β) (g : β → γ)
       (xs : List α) :
     map g (map f xs) = map (fun x ↦ g (f x)) xs :=
  by
     induction xs with
     | nil           => rfl
     | cons x xs' ih => simp [map, ih]
```

引入新操作时，展示它们与其他操作组合使用时的行为很有用。下面是一个例子：

```lean
theorem map_append {α β : Type} (f : α → β)
       (xs ys : List α) :
     map f (xs ++ ys) = map f xs ++ map f ys :=
  by
     induction xs with
     | nil           => rfl
     | cons x xs' ih => simp [map, ih]
```

值得注意的是，后三个证明在文本上完全相同。它们是典型的 `induction`–`rfl`–`simp` 证明。

下一个列表操作移除列表的第一个元素，返回尾列表：

```lean
def tail {α : Type} : List α → List α
  | []      => []
  | _ :: xs => xs
```

对于 `[]`，我们简单地返回 `[]` 作为它自己的尾列表。

`tail` 的对偶是提取列表第一个元素的函数。我们已经在第 5.6 节使用 $"Inhabited"$ 类型类回顾了一种解决方案。另一种可能的定义使用 $"Option"$ 包装：

```lean
def headOpt {α : Type} : List α → Option α
  | []     => Option.none
  | x :: _ => Option.some x
```

类型 $"Option" alpha$ 有两个构造子：$"Option.none"$ 和 $"Option.some" a$，其中 $a : alpha$。当我们没有有意义的值可返回时使用 $"Option.none"$，否则使用 $"Option.some"$。我们可以把 $"Option.none"$ 看作函数式编程中的空指针，但与空指针（以及空引用）不同，类型系统会防止不安全解引用。要取出存储在 $"Option"$ 中的值，我们必须进行模式匹配。示意如下：

```lean
match headOpt xs with
  | Option.none   => handleTheError
  | Option.some x => doSomethingWithValue x
```

我们不能简单地写 `doSomethingWithValue (headOpt xs)`，因为这在类型上不正确。类型系统迫使我们考虑错误处理。

利用依赖类型的力量，我们有另一种实现部分函数的方法——即指定一个前置条件。调用者随后必须传递一个证明该前置条件满足的参数：

```lean
def headPre {α : Type} : (xs : List α) → xs ≠ [] → α
  | [],     hxs => by simp at *
  | x :: _, hxs => x
```

`headPre` 函数接受两个显式参数。第一个参数 `xs` 是一个列表。第二个参数 `hxs` 是 `xs ≠ []` 的证明。由于第二个参数的类型 `xs ≠ []` 依赖于第一个参数，我们必须使用依赖类型语法 `(xs : List α) →` 而不是 `List α →`，以便能命名第一个参数。函数的结果是类型为 $alpha$ 的值；多亏了前置条件，不需要 $"Option"$ 包装。

第二个参数用于排除 `xs` 为 `[]` 的情形。在那种情况下，参数（称为 `hxs`）是 `[] ≠ []` 的证明，这是不可能的。证明推出矛盾并利用它推出任意的 $alpha$。从矛盾中可以推出任何东西，甚至 $alpha$ 的一个居民。

然后我们可以如下调用该函数：

```lean
#eval headPre [3, 1, 4] (by simp)
```

这会打印 $3$。第二个参数 `by simp` 是 `[3, 1, 4]` 不是 `[]` 的证明。

现在，给定两个等长的列表 $[x_1, dots, x_n]$ 和 $[y_1, dots, y_n]$，`zip` 操作构造一个对偶列表 $[(x_1, y_1), dots, (x_n, y_n)]$：

```lean
def zip {α β : Type} : List α → List β → List (α × β)
  | x :: xs, y :: ys => (x, y) :: zip xs ys
  | [],      _       => []
  | _ :: _, []       => []
```

当一个列表比另一个短时，该函数也有定义。例如 `zip [a, b, c] [x, y] = [(a, x), (b, y)]`。注意这个具有三个分支的递归偏离了结构递归模式。

列表的长度通过递归定义：

```lean
def length {α : Type} : List α → ℕ
  | []      => 0
  | x :: xs => length xs + 1
```

我们可以对 `zip` 结果的长度说些有趣的事——它是两个输入列表长度的最小值：

```lean
theorem length_zip {α β : Type} (xs : List α) (ys : List β) :
     length (zip xs ys) = min (length xs) (length ys) :=
  by
     induction xs generalizing ys with
     | nil            => simp [zip, min, length]
     | cons x xs' ih =>
       cases ys with
       | nil         => rfl
       | cons y ys' => simp [zip, length, ih ys', min_add_add]
```

上面的证明教给我们又一个技巧。归纳假设是

$ i h : forall y s : "list" beta, op("length") (op("zip") x s y s) = op("min") (op("length") x s) (op("length") y s) $

为什么有一个 $forall$ 量词？`induction xs generalizing ys` 策略推广了定理陈述，使归纳假设不局限于某个固定的 `ys` 作为证明目标，而是可以用于任意的 `ys` 值。这里需要这种灵活性，因为我们想用量词实例化 `ys` 的尾（称为 `ys'`），而不是 `ys` 本身。

该证明依赖于一个关于 `min` 函数的定理，我们需要自己证明它：

```lean
theorem min_add_add (l m n : ℕ) :
     min (m + l) (n + l) = min m n + l :=
  by
     cases Classical.em (m ≤ n) with
     | inl h => simp [min, h]
     | inr h => simp [min, h]
```

回忆定义 `min a b = (if a ≤ b then a else b)`。要对 `min` 推理，我们常常需要对条件 $a <= b$ 做分情况讨论。这通过 `cases Classical.em (a ≤ b)` 实现。它产生两个子目标：一个以 $a <= b$ 为假设，一个以 $¬ (a <= b)$ 为假设。假设在每个分支中都以 `h` 可用。

在结构化证明中，有两种对命题做分情况讨论的方式：

```lean
theorem min_add_add_match (l m n : ℕ) :
    min (m + l) (n + l) = min m n + l :=
  match Classical.em (m ≤ n) with
  | Or.inl h => by simp [min, h]
  | Or.inr h => by simp [min, h]

theorem min_add_add_if (l m n : ℕ) :
    min (m + l) (n + l) = min m n + l :=
  if h : m ≤ n then
    by simp [min, h]
  else
    by simp [min, h]
```

我们再次看到，可用于编写函数式程序的机制（如 `match` 和 `if`–`then`–`else`）也可用于编写结构化证明（毕竟它们也是项）。现在我们可以向第 4.7 节末尾呈现的表格添加几行：

#table(
  columns: (auto, auto, auto),
  align: (left, left, left),
  stroke: 0.5pt + luma(190),
  inset: 5pt,
  table.header([*策略式证明*], [*结构化证明*], [*原始证明项*]),
  [`cases t`], [`match t with`], [`match t with`],
  [`cases Classical.em Q`], [`if Q then … else …`], [`if Q then … else …`],
)

我们以一个关于 `map` 和 `zip` 的分配律作结，用对偶上的 $"Prod.fst"$ 和 $"Prod.snd"$ 选择器表达：

```lean
theorem map_zip {α α' β β' : Type} (f : α → α')
      (g : β → β') :
    ∀xs ys,
      map (fun ab : α × β ↦
          (f (Prod.fst ab), g (Prod.snd ab)))
        (zip xs ys) =
      zip (map f xs) (map g ys)
  | x :: xs, y :: ys => by simp [zip, map, map_zip f g xs ys]
  | [],      _       => by rfl
  | _ :: _, []       => by rfl
```

左侧的模式恰好对应于 `zip` 定义中使用的模式。这比为 `xs` 做归纳并对 `ys` 单独做分情况讨论更简单，就像我们在证明 `length_zip` 时那样。好的证明常常遵循它们所依据的定义的结构。

在 `zip` 的定义和 `map_zip` 的证明中，我们小心地指定了三个不重叠的模式。也可以写出具有重叠模式的方程，如

```lean
def f {α : Type} : List α → ...
  | [] => ...
  | xs => ... xs ...
```

由于模式依次应用，上面的命令定义了与下面相同的函数：

```lean
def f {α : Type} : List α → ...
  | []      => ...
  | x :: xs => ... (x :: xs) ...
```

我们通常推荐后一种更显式的风格，因为它带来更少的意外。

== 二叉树

具有接受多个递归参数的构造子的归纳类型定义了树状对象。二叉树有至多两个子节点的节点。Lean 对二叉树的定义如下：

```lean
inductive Tree (α : Type) : Type
  | nil : Tree α
  | node : α → Tree α → Tree α → Tree α
```

对于二叉树，结构归纳产生两个归纳假设，每个内部节点的一个子树对应一个。要对 $t$ 进行结构归纳来证明目标 $t : "Tree" alpha ⊢ P[t]$，我们需要证明子目标

$ ⊢ P["Tree.nil"] $
$ a : alpha, l r : "Tree" alpha, i h_l : P[l], i h_r : P[r] ⊢ P["Tree.node" a l r] $

列表反转在树上的对应物是镜像操作：

```lean
def mirror {α : Type} : Tree α → Tree α
  | Tree.nil        => Tree.nil
  | Tree.node a l r => Tree.node a (mirror r) (mirror l)
```

镜像可以直接定义，无需借助某种 append 操作。因此，关于 `mirror` 的推理比关于 `reverse` 的推理更简单，如下所示：

```lean
theorem mirror_mirror {α : Type} (t : Tree α) :
     mirror (mirror t) = t :=
  by
     induction t with
     | nil                  => rfl
     | node a l r ih_l ih_r => simp [mirror, ih_l, ih_r]
```

更详细的非形式证明如下：

#quote(block: true)[
  证明是对 $t$ 的结构归纳。\
  情形 $"Tree.nil"$：我们必须证明 $"mirror" ("mirror" "Tree.nil") = "Tree.nil"$。这直接由 `mirror` 的定义推出。\
  情形 $"Tree.node" a l r$：归纳假设是\
  　（`ih_l`）$"mirror" ("mirror" l) = l$　　　（`ih_r`）$"mirror" ("mirror" r) = r$\
  我们必须证明 $"mirror" ("mirror" ("Tree.node" a l r)) = "Tree.node" a l r$。我们有\
  $op("mirror") (op("mirror") (op("Tree.node") a l r))$\
  $= op("mirror") (op("Tree.node") a (op("mirror") r) (op("mirror") l))$（由 `mirror` 的定义）\
  $= op("Tree.node") a (op("mirror") (op("mirror") l)) (op("mirror") (op("mirror") r))$（同上）\
  $= op("Tree.node") a l (op("mirror") (op("mirror") r))$（由 `ih_l`）\
  $= op("Tree.node") a l r$（由 `ih_r`）　□
]

为了在 Lean 证明中达到同样的详细程度，我们可以使用计算块（第 4.4 节）而不是 `simp`：

```lean
theorem mirror_mirror_calc {α : Type} :
    ∀t : Tree α, mirror (mirror t) = t
  | Tree.nil         => by rfl
  | Tree.node a l r =>
    calc
      mirror (mirror (Tree.node a l r))
      = mirror (Tree.node a (mirror r) (mirror l)) :=
         by rfl
      _ = Tree.node a (mirror (mirror l))
         (mirror (mirror r)) :=
         by rfl
      _ = Tree.node a l (mirror (mirror r)) :=
         by rw [mirror_mirror_calc l]
      _ = Tree.node a l r :=
         by rw [mirror_mirror_calc r]
```

我们以下面的定理作结，它将在第 6 章有用：

```lean
theorem mirror_eq_nil_iff {α : Type} :
    ∀t : Tree α, mirror t = Tree.nil ↔ t = Tree.nil
  | Tree.nil        => by simp [mirror]
  | Tree.node _ _ _ => by simp [mirror]
```

== `cases` 策略

=== `cases`

```lean
cases term with
| constructor₁ names₁ => tactics₁
    ...
| constructorₙ namesₙ => tacticsₙ
```

`cases` 策略对指定的项进行分情况讨论。这产生的子目标数量等于该项类型定义中的构造子数量。该策略类似于 `induction`，只是不产生归纳假设，并且自动排除不可能的情形。可选的名字 `names₁, …, namesₙ` 用于任何新出现的变量或假设。

```lean
cases hypothesis-of-the-form-l-equals-r
```

`cases` 策略也可以用在形如 $l = r$ 的假设 `h` 上。它把 $r$ 与 $l$ 匹配，并在目标的所有地方把 $r$ 中出现的变量替换为 $l$ 中对应的项。剩余的假设 $l = l$ 如有需要可以用 `clear h` 移除。

```lean
cases Classical.em (proposition) with
| inl name-if-true => tactics-if-true
| inr name-if-false => tactics-if-false
```

`cases` 策略也可以用来对命题进行分情况讨论。会产生两个情形：一个命题为真，一个命题为假。可选的名字 `name-if-true` 和 `name-if-false` 分别用于真和假情形中的假设。

== 依赖归纳类型

归纳类型 $"List" alpha$ 和 $"Tree" alpha$ 属于 Lean 的简单类型片段。归纳类型也可以依赖于（非类型的）项。一个典型例子是长度为 $n$ 的列表类型，即向量：

```lean
inductive Vec (α : Type) : ℕ → Type where
  | nil                               : Vec α 0
  | cons (a : α) {n : ℕ} (v : Vec α n) : Vec α (n + 1)
```

因此，项 `Vec.cons 3 (Vec.cons 1 Vec.nil)` 具有类型 `Vec ℕ 2`。通过把向量长度编码进类型，我们可以对函数的结果提供更精确的信息。像 `Vec.reverse` 这样反转向量的函数，会把类型为 `Vec α n` 的值映射到同一类型的另一个值，具有相同的 $n$。而 `Vec.zip` 可以要求它的两个参数长度相同。定长向量和矩阵在计算机科学和数学中很有用。

遗憾的是，这种更精确的信息是有代价的。当依赖归纳类型所依赖的项可证相等但在计算意义下不语法相等时（例如 $m + n$ 与 $n + m$），会产生困难。本指南中，我们一般会避免依赖归纳类型。为完整起见，本节简要介绍它们。明确地说：这不是考试内容。

下面的定义引入列表与向量之间的转换：

```lean
def listOfVec {α : Type} : ∀{n : ℕ}, Vec α n → List α
  | _, Vec.nil      => []
  | _, Vec.cons a v => a :: listOfVec v

def vecOfList {α : Type} :
    ∀xs : List α, Vec α (List.length xs)
  | []      => Vec.nil
  | x :: xs => Vec.cons x (vecOfList xs)
```

`listOfVec` 转换接受类型 $alpha$、长度 $n$ 以及 $alpha$ 上长度为 $n$ 的向量作为参数，返回 $alpha$ 上的列表。尽管我们不关心长度 $n$，它仍然需要是参数，因为它出现在第三个参数的类型中。我们把前两个参数 $alpha$ 和 $n$ 设为隐式，因为它们可以从第三个参数的类型推断出来。

`vecOfList` 转换接受类型 $alpha$ 以及 $alpha$ 上的列表作为参数，返回与列表等长的向量。Lean 的类型检查器足够强大，可以确定两个右侧具有期望的类型。

根据 PAT 原则，证明类似于函数定义。让我们验证把向量转换为列表保持其长度：

```lean
theorem length_listOfVec {α : Type} :
    ∀(n : ℕ) (v : Vec α n), List.length (listOfVec v) = n
  | _, Vec.nil      => by rfl
  | _, Vec.cons a v =>
    by simp [listOfVec, length_listOfVec _ v]
```

要对 $v$ 进行结构归纳来证明目标 $v : "Vec" alpha n ⊢ P[v]$，我们可能天真地以为只需证明以下两个子目标：

$ ⊢ P["Vec.nil"] $
$ m : NN, a : alpha, u : "Vec" alpha m, i h : P[u] ⊢ P["Vec.cons" a u] $

这很天真，因为这些子目标甚至类型都不正确：$P[ ]$ 中的洞具有类型 $"Vec" alpha n$（其原始居民 $v$ 的类型），所以我们不能简单地把 $"Vec.nil"$、$u$ 或 $"Vec.cons" a u$——它们的类型分别是 $"Vec" alpha 0$、$"Vec" alpha m$ 和 $"Vec" alpha (m + 1)$——塞进那个洞。我们必须每次都调整 $P$，把 $n$ 替换为 $0$、$m$ 或 $m + 1$。用记号 $P_t[ ]$ 表示 $P[ ]$ 中 $n$ 的所有出现都替换为项 $t$ 的变体，我们得到

$ ⊢ P_0["Vec.nil"] $
$ m : NN, a : alpha, u : "Vec" alpha m, i h : P_m[u] ⊢ P_(m+1)["Vec.cons" a u] $

使用 `cases` 策略的分情况证明类似，但没有归纳假设。通常，长度 $n$ 不是变量而是复杂项。此时 $P[ ]$ 中对 $n$ 的替换可能没有直观意义。使用 `cases` 时，对应的子目标会被静默消除。因此，对类型为 $"Vec" alpha 0$ 的值做分情况讨论只会产生一个形如 $⊢ P["Vec.nil"]$ 的子目标，因为 $0$ 永远不可能等于形如 $m + 1$ 的项。

依赖类型的模式匹配很微妙，因为我们匹配的值的类型可能随构造子而改变。给定 $v : "Vec" alpha n$，我们可能忍不住写

```lean
match v with
| Vec.nil      => ...
| Vec.cons a u => ...
```

但这和上面第一次归纳证明尝试一样天真。由于类型 $"Vec" alpha n$ 中的项 $n$ 可能随构造子改变，我们也必须对 $n$ 进行模式匹配：

```lean
match n, v with
| 0,     Vec.nil      => ...
| m + 1, Vec.cons a u => ...
```

本质上，这等价于

```lean
match n, v with
| 0,     @Vec.nil α        => ...
| m + 1, @Vec.cons α a m u => ...
```

通常，在第一列放占位符就足够了：

```lean
match n, v with
| _, Vec.nil      => ...
| _, Vec.cons a u => ...
```

只为了忽略结果而对 $n$ 进行模式匹配似乎很矛盾，但如果不这样做，Lean 就无法推断 $"Vec.cons"$ 的第二个隐式参数。在这方面，`cases` 比 `match` 对用户更友好。

== 本章新引入的 Lean 构造汇总

#table(
  columns: (auto, 1fr),
  align: (left, left),
  stroke: 0.5pt + luma(180),
  inset: 6pt,
  table.header([*声明*], [*说明*]),
  [`class`], [把结构类型声明为类型类],
  [`instance`], [把结构值声明为类型类实例],
  [`structure`], [引入结构类型及其选择器],
  table.header([*表达式*], [*说明*]),
  [`if … then … else`], [对可判定命题进行分情况讨论],
  [`match … with`], [执行模式匹配],
  table.header([*策略*], [*说明*]),
  [`cases`], [进行分情况讨论],
)
