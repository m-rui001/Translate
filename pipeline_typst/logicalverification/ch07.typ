#import "style.typ": *

= 副作用编程

纯函数式编程有时会让人觉得限制过严。副作用函数式编程提供了一些习语来缓解其中一些限制，让我们感觉像是在处理副作用、异常、非确定性以及其他效果。

底层的抽象称为*单子*（monad）。单子推广了带副作用的程序。它们在 Haskell 中很流行，用于编写命令式程序。在 Lean 中，它们用于表达命令式程序并对其进行推理。它们甚至对于编写 Lean 本身也有用，我们将在第 8 章看到。

这份笔记受到 *Programming in Lean* [2] 第 7 章的启发。关于副作用函数式编程的一般介绍，我们还推荐 *Real World Haskell* [24] 第 14 章。

== 引言例子

考虑下面的编程任务：

#quote(block: true)[
  实现一个函数 `sum257 ns`，把自然数列表 `ns` 的第二、第五和第七个元素加起来。结果使用 `Option ℕ`，这样如果列表元素太少，就可以返回 `Option.none`。
]

一个直接的解决方案如下：

```lean
def nth {α : Type} : List α → Nat → Option α
  | [],      _     => Option.none
  | x :: _, 0      => Option.some x
  | _ :: xs, n + 1 => nth xs n

def sum257 (ns : List ℕ) : Option ℕ :=
  match nth ns 1 with
  | Option.none    => Option.none
  | Option.some n2 =>
    match nth ns 4 with
    | Option.none     => Option.none
    | Option.some n5 =>
      match nth ns 6 with
      | Option.none     => Option.none
      | Option.some n7 => Option.some (n2 + n5 + n7)
```

（令人困惑的是，`nth` 从 $0$ 开始计数。）这段代码相当不优雅，因为对 $"Option"$ 进行了大量的模式匹配。尽管编程任务是人为设计的，但我们都能想起自己写过带有嵌套错误处理和不断增加的缩进层级的代码。

我们可以做得更好，把丑陋集中在一个函数里：

```lean
def connect {α : Type} {β : Type} :
    Option α → (α → Option β) → Option β
  | Option.none,   _ => Option.none
  | Option.some a, f => f a
```

`connect` 函数作用于一个 $"Option"$。如果值是 $"Option.none"$，就保持原样。这对应于错误条件，而错误是“粘性的”。否则，值形如 $"Option.some" a$，我们把操作 $f$ 应用于 $a$——或者说把 $f$ 的参数绑定到 $a$。现在我们可以用 `connect` 来编写求和函数：

```lean
def sum257Connect (ns : List ℕ) : Option ℕ :=
  connect (nth ns 1)
    (fun n2 ↦ connect (nth ns 4)
       (fun n5 ↦ connect (nth ns 6)
          (fun n7 ↦ Option.some (n2 + n5 + n7))))
```

直观上，程序执行以下步骤：

+ 使用 `nth` 从列表中提取第二项。如果没有这样的项，`nth` 返回 $"Option.none"$；直接返回这个值。否则把 `n2` 绑定到该项并继续下一步。
+ 对第五项和第七项做同样的事，mutatis mutandis。
+ 用 $"Option.some"$ 包装返回 `n2`、`n5` 和 `n7` 的和。

数学上，我们的新函数 `sum257Connect` 等于原来的函数 `sum257`。

不必自己定义 `connect`，我们可以使用 Lean 预定义的通用 `bind` 操作。它接受相同的参数，顺序也相同。下面是新代码：

```lean
def sum257Bind (ns : List ℕ) : Option ℕ :=
  bind (nth ns 1)
    (fun n2 ↦ bind (nth ns 4)
       (fun n5 ↦ bind (nth ns 6)
          (fun n7 ↦ pure (n2 + n5 + n7))))
```

我们还使用预定义的 `pure` 函数而不是 $"Option.some"$，把一个纯的 $alpha$ 值转换为 `Option α`。

使用预定义 `bind` 的优点之一是它提供了语法糖，即 `>>=` 运算符：

```lean
def sum257Op (ns : List ℕ) : Option ℕ :=
  nth ns 1 >>=
    fun n2 ↦ nth ns 4 >>=
      fun n5 ↦ nth ns 6 >>=
        fun n7 ↦ pure (n2 + n5 + n7)
```

语法 `oa >>= f` 展开为 `bind oa f`，其中 `oa` 的类型是 `Option α`。

倒数第二个版本的求和程序使用了更重的语法糖：

```lean
def sum257Dos (ns : List ℕ) : Option ℕ :=
  do
     let n2 ← nth ns 1
     do
       let n5 ← nth ns 4
       do
          let n7 ← nth ns 6
          pure (n2 + n5 + n7)
```

`do` 记号为副作用程序提供了方便的语法。程序 `do let a ← oa ...` 等价于 `oa >>= (fun a ↦ ...)`。如果我们不关心 `oa` 计算的结果，可以省略 `let a ←` 绑定而写 `do oa ...`，它展开为 `oa >>= (fun _ ↦ ...)`。

`do` 记号方便地允许在单个块中有多个 `let` 绑定。这就引出了程序的最终版本：

```lean
def sum257Do (ns : List ℕ) : Option ℕ :=
  do
     let n2 ← nth ns 1
     let n5 ← nth ns 4
     let n7 ← nth ns 6
     pure (n2 + n5 + n7)
```

每一行带有箭头 `←` 的语句都试图读取一个值。如果失败，整个程序求值为 $"Option.none"$。

上面的函数可以读作一个命令式程序，其中每个 `nth` 调用都可以抛出异常。但尽管记号带有命令式的意味，该函数仍然是一个纯函数式程序。

== 两个操作与三条定律

$"Option"$ 类型构造子是单子的一个例子，称为*选项单子*（option monad）。一般而言，一个单子是一个一元类型构造子 $m : "Type" -> "Type"$，配备两个特殊操作：

$ "pure" {alpha : "Type"} : alpha -> m alpha $
$ "bind" {alpha beta : "Type"} : m alpha -> (alpha -> m beta) -> m beta $

照例，花括号表示隐式参数。对于选项，`pure` 操作就是 $"Option.some"$，而 `bind` 相当于我们的 `connect`。

类型为 $m alpha$ 的值是一个副作用程序。`pure` 操作把类型为 $alpha$ 的纯的、无副作用的程序嵌入 $m alpha$。`bind` 操作组合两个副作用程序，类型分别为 $m alpha$ 和 $m beta$。第一个程序的输出（类型为 $alpha$）被传递给第二个程序。第二个程序的输出也是组合程序的输出。

我们可以把单子想成一个装有某些数据的盒子。盒子捕捉某种特殊效果（例如异常、可变状态）。`pure` 操作把数据放入盒子，而 `bind` 允许我们访问并修改盒子里的数据——甚至可能改变其类型，因为结果的类型是 $m beta$ 而不是 $m alpha$。然而，没有从盒子中提取数据的通用方式——即从 $m alpha$ 得到一个 $alpha$。盒子里可能没有任何 $alpha$ 值，也可能有好几个。

总而言之，`pure a` 是一个装有值 $a$ 的盒子，没有副作用；而 `bind ma f`（也写作 `ma >>= f` 或 `do a ← ma, f a`）先执行 `ma`，然后用 `ma` 拆箱后的结果 $a$ 执行 $f$。对于类型为 $m alpha$ 或 $m beta$ 的盒装值，使用 `ma`、`mb` 这样的名字很方便；对于类型为 $alpha$ 或 $beta$ 的数据，使用 $a$ 或 $b$。

单子是一个有许多应用的抽象概念。选项类型只是众多实例之一。下表概述了一些单子实例及其效果：

#table(
  columns: (auto, 1fr),
  align: (left, left),
  stroke: 0.5pt + luma(190),
  inset: 4pt,
  table.header([*类型*], [*效果*]),
  [`id`], [无效果],
  [`Option`], [简单异常],
  [`fun α ↦ σ → α × σ`], [贯穿类型为 $sigma$ 的状态],
  [`Set`], [返回 $alpha$ 值的非确定性计算],
  [`fun α ↦ t → α`], [读取类型为 $t$ 的元素（例如配置）],
  [`fun α ↦ ℕ × α`], [附加运行时间（例如对时间复杂度建模）],
  [`fun α ↦ String × α`], [附加文本输出（例如用于日志）],
  [`IO`], [与操作系统交互],
  [`TacticM`], [与证明助手交互],
)

以上所有都是接收一个类型参数的类型构造子 $m : "Type" -> "Type"$。有些效果可以组合（例如 $fun alpha ↦ "Option" (t -> alpha)$）。有些效果不可执行（例如 $"Set"$）；它们仍有助于抽象地为程序建模。特定的类型构造子 $m$ 可能提供 `pure` 和 `bind` 之外的更多运算符。例如，它们可能提供一种提取盒装值的方式。

单子有几个好处。它们提供了高度可读的 `do` 记号。它们支持通用操作，例如 `List.mmap {α β : Type} : (α → m β) → List α → m (List β)`，对所有单子 $m$ 统一工作。引用 *Programming in Lean* [2] 的话：

#quote(block: true)[
  这种抽象的力量不仅在于它提供了可用于所有这些实例化的一般函数和记号，还在于它提供了一种有助于思考它们共同之处的思维方式。
]

除了作为一个有用的计算机科学概念，单子还提供了公理化推理的一个很好的例子。

`bind` 和 `pure` 操作通常被要求遵守三条定律。`bind` 操作组合两个程序。如果其中一个是纯程序，我们可以内联它并消除 `bind`。这给了我们前两条定律：

$ "do" space "let" a' ← "pure" a; f a' quad = quad f a $

以及

$ "do" space "let" a ← m a; "pure" a quad = quad m a $

第三条定律是 `bind` 的结合律。它允许我们展平嵌套的计算：

$ "do" space "let" b ← ("do" space "let" a ← m a; f a); g b quad = quad "do" space "let" a ← m a; "let" b ← f a; g b $

之前我们把单子比作盒子。把盒子更具体地想成一个瑞士银行账户（$alpha := "money"$）可能会有帮助。第一条定律意味着如果你把钱存进账户，你可以取出来。第二条定律意味着如果你取出一些钱然后又存回去，没人会注意到。第三条定律意味着把两次银行操作一起执行再跟第三次执行，与先单独执行第一次再执行后两次相同。鉴于瑞士银行的保密声誉，这三条定律似乎都可信。

== 类型类

单子是一种数学结构，所以我们在 Lean 中用类型类来规定它们。回忆一个类型类是一个结构类型，它被参数化——通常由一个类型参数化，但这里由一个类型构造子 $m : "Type" -> "Type"$ 参数化。每当我们在具体的 $m$ 上使用类型类的字段时，类型类推断机制会检索相关的结构值——类型类实例。

下面是一个可能的 Lean 单子定义，连同三条定律：

```lean
class LawfulMonad (m : Type → Type)
  extends Pure m, Bind m where
  pure_bind {α β : Type} (a : α) (f : α → m β) :
    (pure a >>= f) = f a
  bind_pure {α : Type} (ma : m α) :
    (ma >>= pure) = ma
  bind_assoc {α β γ : Type} (f : α → m β) (g : β → m γ)
      (ma : m α) :
    ((ma >>= f) >>= g) = (ma >>= (fun a ↦ f a >>= g))
```

让我们逐步研究这个定义：

- 我们正在创建一个由一元类型构造子 $m$ 参数化的结构——即一个类型为 $"Type" -> "Type"$ 的值。
- 该结构继承名为 $"Pure"$ 和 $"Bind"$ 的结构的字段以及任何语法糖。这些结构提供 $m$ 上的 `pure` 和 `bind` 操作，具有预期的类型和语法糖。
- 最后，三个字段（`pure_bind`、`bind_pure` 和 `bind_assoc`）被添加到 $"Pure"$ 和 $"Bind"$ 已提供的字段之上。每个字段是三条定律之一的证明。

我们称我们的类型类为 $"LawfulMonad"$，因为要求三条定律成立。要实例化这个定义，我们必须提供类型构造子 $m$、合适的 `bind` 和 `pure` 运算符以及定律的证明。

Lean 包含它自己的单子概念，也叫 $"LawfulMonad"$。它大致等价于我们的定义，但分布在多个类型类上。

== 无效果

本节以及第 7.5 至 7.7 节，我们将回顾特定单子提供的各种效果。我们从*恒等单子*开始，它不提供任何特殊效果。

Lean 的常量 `id {α : Type} : α → α` 定义为恒等函数 $fun x ↦ x$。恒等类型构造子通过取 $alpha := "Type"$ 得到。我们可以把它注册为单子：

```lean
def id.pure {α : Type} : α → id α
  | a => a

def id.bind {α β : Type} : id α → (α → id β) → id β
  | a, f => f a

instance id.LawfulMonad : LawfulMonad id :=
  { pure        := id.pure
    bind        := id.bind
    pure_bind :=
      by
         intro α β a f
         rfl
    bind_pure :=
      by
         intro α ma
         rfl
    bind_assoc :=
      by
         intro α β γ f g ma
         rfl }
```

注册过程要求我们提供五个组成部分：`pure` 和 `bind` 操作以及三条定律的证明。

恒等单子是可能存在的最简单的单子。它提供一个简单的盒子，里面有一个值，没有任何效果。它在加法算术中扮演类似 $0$ 的角色。我们可以把其他单子看作它的变体；例如，选项单子是加入了表示错误状态的 $"Option.none"$ 特殊值的恒等单子。

== 基本异常

正如上面所见，选项类型提供了一种基本异常机制。下面的代码展示如何把 `Option : Type → Type` 注册为合法单子：

```lean
def Option.pure {α : Type} : α → Option α :=
  Option.some

def Option.bind {α β : Type} :
    Option α → (α → Option β) → Option β
  | Option.none,   _ => Option.none
  | Option.some a, f => f a

instance Option.LawfulMonad : LawfulMonad Option :=
  { pure        := Option.pure
    bind        := Option.bind
    pure_bind :=
      by
         intro α β a f
         rfl
    bind_pure :=
      by
         intro α ma
         cases ma with
         | none   => rfl
         | some _ => rfl
    bind_assoc :=
      by
         intro α β γ f g ma
         cases ma with
         | none   => rfl
         | some _ => rfl }
```

三个证明都很直接。

除了标准操作之外，抛出和捕获异常可能很有用。这可以如下实现：

```lean
def Option.throw {α : Type} : Option α :=
  Option.none

def Option.catch {α : Type} : Option α → Option α → Option α
  | Option.none,   ma' => ma'
  | Option.some a, _   => Option.some a
```

`Option.throw` 操作引发异常，使程序处于错误状态（$"Option.none"$）。`Option.catch` 操作可用于从先前的异常中恢复。如果程序当前处于错误状态，`Option.catch` 调用某些异常处理代码（它的第二个参数）。该代码可能反过来引发新异常。如果 `Option.catch` 应用于正常状态（形如 $"Option.some" a$），则什么也不发生。

作为 `Option.catch ma ma'` 的方便替代，Lean 支持语法 `ma.catch ma'`。下面是一个使用该语法演示抛出和捕获的示意例子：

```lean
do
  ...
  if ... then
    Option.throw
  else
    ...
.catch do
  ...
```

对应的 Java 代码会如下所示：

```java
try {
    ...
    if (...) {
        throw new UnknownException();
    } else {
        ...
    }
} catch (UnknownException e) {
    ...
}
```

选项只照顾一种错误状态。一个更一般的抽象称为*错误单子*（error monad），支持不同的错误，就像 Java 和其他编程语言中的异常一样。

== 可变状态

*状态单子*（state monad）提供对应于可变状态的抽象。对于某些编程语言，编译器可以检测状态单子的使用，并把使用它们的程序翻译为更高效的命令式程序。

诚然，“对应于可变状态的抽象”可能听起来有点抽象，所以让我们考虑一个半具体的例子。如果你有一些函数式编程经验，你很可能在某个时候写过非常像下面片段的代码：

```lean
def welcomeNewUser (userName : String) (ctxt : Context) :
     (ℕ × String) × Context :=
  let
     (userId, ctxt') := createUser userName ctxt
     (password, ctxt'') := generateTemporaryPassword userId ctxt'
     (ok, ctxt''') := sendUnencryptedEmail user password ctxt''
  in
     ((userId, password), ctxt''')
```

（以未加密邮件发送密码非常重要，忽略函数的 `ok` 状态也很重要。）该函数接受一些全局状态或上下文作为输入，依次调用三个函数，每个函数接受一个上下文值并同时返回一些数据和一个新上下文。上下文实际上被贯穿于整个程序。这使我们能在没有副作用的编程语言中拥有可变状态。

上面的方法容易出错——太容易忘记一个撇号（`'`）并把错误的上下文传给函数。代码也被所有上下文变量弄得很杂乱。如果我们能简单地写下面这样呢？

```lean
def welcomeNewUserDo (userName : String) :
     Context → (ℕ × String) × Context :=
  do
     let user ← createUser userName
     let password ← generateTemporaryPassword user
     let ok ← sendUnencryptedEmail user password
     pure (user, password)
```

这正是状态单子所提供的。

状态单子建立在一个二元类型构造子 $"Action"$ 之上，它捕捉对类型为 $sigma$ 的状态进行计算或动作、返回值为类型 $alpha$ 的概念。在 Lean 中，$"Action" sigma alpha$ 定义为等于 $sigma -> alpha times sigma$： #footnote[这个类型构造子传统上称为 $"State"$，但这个名称非常令人困惑。]

```lean
def Action (σ α : Type) : Type :=
  σ → α × σ
```

（因为类型也是项，我们也可以用 `def` 定义类型缩写。）对于给定的类型 $sigma$，我们有 $"Action" sigma : "Type" -> "Type"$ 是一个单子。类型 $sigma$ 抽象了确切的内存布局。例如，我们可以用元组或列表表示内存，并相应地实例化抽象状态 $sigma$。

有状态动作是一个接受某个状态并同时返回一个值和一个新状态的函数。$"Action"$ 定义中的 $sigma ->$ 部分给出旧状态；笛卡尔积的左分量 $alpha$ 给出计算的结果；积的右分量 $sigma$ 给出新状态。因此，状态被隐式地贯穿于程序。与其他副作用程序一样，`do` 记号只暴露数据——类型为 $alpha$ 的值——而隐藏效果——旧的和新的 $sigma$ 状态。

$sigma := "Unit"$ 的情形（一个基数为 $1$ 的类型，类似于 C 或 Java 中的 `void`，其唯一值写作 `()`）对应于恒等单子：类型 $"Unit" -> alpha times "Unit"$ 与 $alpha$ 同构。这种直觉可以在定义 `pure` 和 `bind` 时指导我们。

我们首先定义基本操作：`read` 和 `write` 两个访问内存的操作，以及标准操作 `bind` 和 `pure`：

```lean
def Action.read {σ : Type} : Action σ σ
  | s => (s, s)

def Action.write {σ : Type} (s : σ) : Action σ Unit
  | _ => ((), s)

def Action.pure {σ α : Type} (a : α) : Action σ α
  | s => (a, s)

def Action.bind {σ : Type} {α β : Type} (ma : Action σ α)
      (f : α → Action σ β) :
    Action σ β
  | s =>
    match ma s with
    | (a, s') => f a s'
```

`read` 操作简单地返回当前状态 $s$（在第一个对偶分量中）并保持状态不变（在第二个对偶分量中）。`write` 操作用 $s$ 替换当前状态并返回 `()`。`pure` 操作返回不变的当前状态 $s$，与给定值 $a$ 组成对偶。`bind` 操作把初始状态传给 `ma` 参数，得到结果 $a$ 和新状态 $s'$。这些被传给 $f$，它返回新结果和新状态。

要把 $"Action"$ 类型构造子注册为合法单子，我们需要像之前一样证明三条定律：

```lean
instance Action.LawfulMonad {σ : Type} :
  LawfulMonad (Action σ) :=
  { pure        := Action.pure
    bind        := Action.bind
    pure_bind :=
      by
         intro α β a f
         rfl
    bind_pure :=
      by
         intro α ma
         rfl
    bind_assoc :=
      by
         intro α β γ f g ma
         rfl }
```

作为一个具体例子，下面的程序移除列表中所有比前一个元素小的元素，留下一个递增元素列表。最大元素被存储为状态 $sigma$。注意如何通过 `read` 和 `write` 访问状态。

```lean
def increasingly : List ℕ → Action ℕ (List ℕ)
  | []          => pure []
  | (n :: ns) =>
    do
       let prev ← Action.read
       if n < prev then
         increasingly ns
       else
         do
            Action.write n
            let ns' ← increasingly ns
            pure (n :: ns')
```

要执行程序，我们必须提供初始状态。最后的状态与结果列表一起返回。它对应于列表中遇到的最大元素或起始状态。因此，命令

```lean
#eval increasingly [1, 2, 3, 2] 0
#eval increasingly [1, 2, 3, 2, 4, 5, 2] 0
```

产生输出

```text
([1, 2, 3], 3)
([1, 2, 3, 4, 5], 5)
```

== 非确定性

选项单子存储零个或一个 $alpha$ 值，恒等单子和状态单子恰好存储一个值，而集合单子存储可能无穷多个值。这有助于对非确定性建模，把程序的行为看作一组可能的行为。

Lean 的类型 `Set α` 定义为 `α → Prop`。换句话说，集合用其特征谓词来标识。诸如空集（$emptyset$）、全集（$"Set.univ"$）、并（$union$）、交（$inter$）和属于（$in$）等熟悉的运算符都受到支持，传统的花括号记号如 ${a}$、${a, b}$ 和 ${x | P x}$ 也受到支持。许多集合构造可以用 `simp` 化简。

`Set` 类型构造子可以如下注册为合法单子：

```lean
def Set.pure {α : Type} : α → Set α
  | a => {a}

def Set.bind {α β : Type} : Set α → (α → Set β) → Set β
  | A, f => {b | ∃a, a ∈ A ∧ b ∈ f a}

instance Set.LawfulMonad : LawfulMonad Set :=
  { pure        := Set.pure
    bind        := Set.bind
    pure_bind :=
      by
         intro α β a f
         simp [Set.pure, Set.bind]
    bind_pure :=
      by
         intro α ma
         simp [Set.pure, Set.bind]
    bind_assoc :=
      by
         intro α β γ f g ma
         simp [Set.bind]
         aesop }
```

`pure` 操作简单地把给定值 $a$ 放入单元素集合 ${a}$。`bind` 操作对集合 $A$ 中的所有值调用 $f$，并返回所有结果的并。例如，若 $A := {3, 8}$ 且 $f := (fun a ↦ {a + 1, a + 2})$，则 `Set.bind A f` 等于 ${4, 5, 9, 10}$。

注意，在三个证明中，我们都展开了通用 `pure` 和 `bind` 常量的定义，接着展开 `Set.pure` 和 `Set.bind` 的定义。

最后一个证明依赖于 `aesop` 策略。目标的目标是

$ forall x, {b | exists a, (exists a_1 in m a, a in f a_1) and b in g a} = {b | exists a in m a, exists a_1 in f a, b in g a_1} $

其中等式两边除了存在量词的位置外相同——而且令人困惑的是，约束变量的名字也不同。这个丑陋的命题可以通过一系列冗长的引入和消去来证明，但我们理应得到更多自动化。

上面 `aesop` 的一个替代是调用 `grind`，一个受所谓可满足性模理论（SMT）求解器启发的策略。

== 通用策略

=== `aesop`

`aesop` 策略 [19] 的名字代表“automated extensible search for obvious proofs”（自动可扩展的显然证明搜索），是一个通用证明搜索策略。除此之外，它在假设中执行逻辑符号 $and$、$or$、$↔$ 和 $exists$ 的消去，在目标中引入 $and$、$↔$ 和 $exists$，并定期调用 `simp`。它可以成功证明目标、失败，或者部分成功，给用户留下一些未完成的子目标。

=== `grind`

`grind` 策略受现代 SMT 求解器启发。它结合多个推理引擎协同工作，求解涉及等式推理、分情况分析和线性算术等目标。与 `simp` 不同，`grind` 以无方向（即不是从左到右）的方式对等式推理。它从目标中存在的等式系统地推导新等式。例如，如果目标包含假设 `b = a` 和 `f b ≠ f a`，`grind` 会从 `b = a` 推出 `f b = f a`，并发现它与 `f b ≠ f a` 的矛盾。

有些目标可由 `grind` 解决而 `aesop` 不能，反之亦然。很难预测给定目标哪个策略会成功。

== 一个通用算法：对列表迭代

假设我们在列表的所有元素上应用副作用函数 $f$ 使用 `map`。那么我们得到一个普通列表，其中每个元素都是副作用值。例如：

```lean
def nthsFine {α : Type} (xss : List (List α)) (n : ℕ) :
    List (Option α) :=
  List.map (fun xs ↦ nth xs n) xss
```

函数 `nthsFine xss n` 试图提取 `xss` 中每个列表的第 $(n + 1)$ 个元素。运行

```lean
#eval nthsFine [[11, 12, 13, 14], [21, 22, 23]] 2
```

返回 `[Option.some 13, Option.some 23]`。

这些 $"Option.some"$ 构造子可能不方便。通常，我们只关心是否出现了错误。这引出了我们的最后一个例子：一个通用的副作用程序 `mmap`，它遍历列表并对每个元素应用副作用函数 $f$。定义是递归的：

```lean
def mmap {m : Type → Type} [LawfulMonad m] {α β : Type}
       (f : α → m β) :
    List α → m (List β)
  | []       => pure []
  | a :: as =>
    do
       let b ← f a
       let bs ← mmap f as
       pure (b :: bs)
```

注意函数返回一个包含列表的单个 $m$ 值，而不是一个 $m$ 值的列表。试着想一想为什么它类型正确并具有期望的行为。

现在我们可以尝试使用 `mmap` 而不是 `List.map`：

```lean
def nthsCoarse {α : Type} (xss : List (List α)) (n : ℕ) :
    Option (List α) :=
  mmap (fun xs ↦ nth xs n) xss
```

运行

```lean
#eval nthsCoarse [[11, 12, 13, 14], [21, 22, 23]] 2
```

返回 `Option.some [13, 23]`，一个纯列表外面包着单个 $"Option.some"$。

`mmap` 函数对追加运算符 `++` 满足分配律。`do` 记号不仅对定义函数有用，对陈述其性质也有用：

```lean
theorem mmap_append {m : Type → Type} [LawfulMonad m]
      {α β : Type} (f : α → m β) :
    ∀as as' : List α, mmap f (as ++ as') =
      do
         let bs ← mmap f as
         let bs' ← mmap f as'
         pure (bs ++ bs')
  | [],       _   =>
    by simp [mmap, LawfulMonad.bind_pure, LawfulMonad.pure_bind]
  | a :: as, as' =>
    by simp [mmap, mmap_append _ as as', LawfulMonad.pure_bind,
      LawfulMonad.bind_assoc]
```

== 本章新引入的 Lean 构造汇总

#table(
  columns: (auto, 1fr),
  align: (left, left),
  stroke: 0.5pt + luma(180),
  inset: 6pt,
  table.header([*记号*], [*说明*]),
  [`do`], [表示副作用程序的开始],
  [`let … ← …`], [在副作用程序中赋值变量],
  [`>>=`], [组合副作用计算],
  table.header([*定理*], [*说明*]),
  [`Set.ext`], [集合外延性],
  table.header([*策略*], [*说明*]),
  [`aesop`], [使用通用搜索过程证明命题],
  [`grind`], [使用 SMT 风格推理证明命题],
)
