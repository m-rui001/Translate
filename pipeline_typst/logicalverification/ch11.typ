#import "style.typ": *

= 指称语义

现在我们来回顾规定编程语言语义的第三种方式：*指称语义*（denotational semantics）。指称语义直接规定程序作为数学对象的含义。如果说操作语义对应于理想化的解释器，霍尔逻辑对应于理想化的验证器，那么指称语义对应于理想化的编译器：它不把源程序翻译为汇编语言，而是直接翻译为数学。

本章的核心紧密仿照 *Concrete Semantics: With Isabelle/HOL* [23] 第 11 章。

== 组合性

指称语义把每个程序的含义定义为一个数学对象。抽象地看，它可以视为一个函数

$ ⟦·⟧ : "语法" -> "语义" $

指称语义的一个关键性质是*组合性*（compositionality）：复合语句的含义应当用其组成部分的含义来定义。考虑直接的定义

$ ⟦S⟧ = {(s, t) | (S, s) ⇒ t} $

它是用大步语义 $⇒$ 给出的。这个定义规定了期望的语义，但由于缺乏组合性，它不算作指称语义：复合语句（顺序组合、if–then–else 和 while）的含义是直接给出的，没有使用其组成部分的指称。

完全组合性的定义允许我们以等式方式对程序进行推理，这通常比使用 $⇒$ 的引入、消去和反演原则更方便。本质上，我们想要如下形式的结构递归方程

$ ⟦S; T⟧ = dots ⟦S⟧ dots ⟦T⟧ dots $
$ ⟦op("if") B op("then") S op("else") T⟧ = dots ⟦S⟧ dots ⟦T⟧ dots $
$ ⟦op("while") B op("do") S⟧ = dots ⟦S⟧ dots $

其中 $S$ 和 $T$ 除了作为 $⟦·⟧$ 的参数外不出现在右侧。

算术表达式的求值函数

$ op("eval") : "AExp" -> ("String" -> ZZ) -> ZZ $

满足如下方程

$ op("eval") ("AExp.add" e_1 e_2) "env" = op("eval") e_1 "env" + op("eval") e_2 "env" $

就是一个指称语义，因为 $"AExp.add" e_1 e_2$ 的语义是用 $e_1$ 和 $e_2$ 的语义定义的。

指称语义天然适合算术表达式，也适合函数式程序。现在我们想为命令式程序寻找一个方便的指称语义。由于 while 循环不保证终止，我们需要发展一些额外的数学概念，才能达到能够表述所需语义的地步。

== 关系指称语义

确定性语言的指称语义通常给定为从前状态到后状态的函数，但关系更一般，也更便于操作。我们给出一种关系指称语义。

一个程序的指称语义将是类型为 `Set (State × State)` 的数学对象。关系方法也曾用于大步语义，后者采取类型为 `State → State → Prop` 的谓词形式。这两个类型同构，但定义为 `α → Prop` 的 `Set α` 支持许多有用的操作和记号，如 $∅$、$∪$、$∩$、$in$ 和 ${dots | dots}$（第 7.7 节）。

我们的语义称为 `denote`，用 $⟦·⟧$ 作为语法糖。我们从定义的前四个方程开始，把 while 留到后面：

```lean
def denote : Stmt → Set (State × State)
  | Stmt.skip             => Id
  | Stmt.assign x a       => {(s, t) | t = s[x ↦ a s]}
  | Stmt.seq S T          => denote S # denote T
  | Stmt.ifThenElse B S T =>
    (denote S ⇃ B) ∪ (denote T ⇃ (fun s ↦ ¬ B s))
```

`skip` 语句被解释为状态上的恒等关系——即所有形如 $(s, s)$ 的对偶组成的集合。这捕捉了 `skip` 的期望语义：后状态总是等于前状态。

赋值的语义是那些第二个分量反映赋值结果的对偶组成的集合。

顺序组合的语义优雅地表达为关系复合 `#`，由下面的方程定义：

$ r_1 \# r_2 = {(a, c) | exists b, (a, b) in r_1 and (b, c) in r_2} $

if–then–else 语句的语义给定为两个分支语义的并，并根据分支限制为只包含其第一分量使布尔条件为真或为假的对偶。限制算子定义为

$ r ⇃ P = {(a, b) | (a, b) in r and P a} $

注意两个退化情形：若 $P := (fun _ ↦ "True")$，则 $r ⇃ P = r$；若 $P := (fun _ ↦ "False")$，则 $r ⇃ P = ∅$。

困难出现在我们试图定义 while 循环的语义时。我们想写

```lean
| Stmt.whileDo B S      =>
  ((denote S # denote (Stmt.whileDo B S)) ⇃ B)
  ∪ (Id ⇃ (fun s ↦ ¬ B s))
```

但由于对 `Stmt.whileDo B S` 的递归调用，这是不良基的。我们需要别的东西。我们在右侧寻找的是某个项 $X$，满足方程

$ X = ((op("denote") S \# X) ⇃ B) ∪ ("Id" ⇃ (fun s ↦ ¬ B s)) $

我们在寻找数学家所谓的*不动点*（fixpoint）。接下来的四节关注构造一个算子 `lfp`，为给定方程计算不动点。使用 `lfp`，我们将能够如下定义 while 循环的语义：

```lean
| Stmt.whileDo B S      =>
  lfp (fun X ↦ ((denote S # X) ⇃ B)
    ∪ (Id ⇃ (fun s ↦ ¬ B s)))
```

== 不动点

$f$ 的不动点（或固定点）是方程

$ X = f X $

中 $X$ 的解。一般而言，对某些 $f$，不动点可能根本不存在；例如，若 $f := "Nat.succ"$，则不存在值 $X$ 使得 $X = "Nat.succ" X$。也可能有多个不动点；例如，若 $f := (fun x ↦ x)$，则任何 $X$ 都是 $X = (fun x ↦ x) X = X$ 的解。在 $f$ 满足某些条件时，保证存在唯一的最小不动点和唯一的最大不动点。

考虑下面的不动点方程，其中 $X : NN -> "Prop"$：

$ X = (fun n : NN ↦ n = 0 or (exists m : NN, n = m + 2 and X m)) $

这是具有正确格式的方程的 $beta$ 归约变体：

$ X = (fun (P : NN -> "Prop") (n : NN) ↦ n = 0 or (exists m : NN, n = m + 2 and P m)) X $

一个解是 $X := "Even"$，即刻画偶数自然数的谓词。回忆我们在第 6.5 节证明了反演规则

$ "Even" n ↔ n = 0 or (exists m : NN, n = m + 2 and "Even" m) $

结果 $"Even"$ 是唯一的不动点。一般而言，最小不动点和最大不动点可能不同。考虑方程

$ X = (fun P ↦ P) X $

对 $X : NN -> "Prop"$。最小不动点是 $fun _ ↦ "False"$，最大不动点是 $fun _ ↦ "True"$。按约定，我们有 $"False" < "True"$，因此 $(fun _ ↦ "False") < (fun _ ↦ "True")$。类似地，对任何有居民的类型 $alpha$，有 $∅ < @ "Set.univ" alpha$。

对于 while 循环的语义，$X$ 将具有类型 `Set (State × State)`，即状态之间的关系，而 $f$ 对应于要么多取一次循环迭代（如果条件 $B$ 为真），要么取恒等关系（如果 $B$ 为假）。

我们应使用哪个不动点作为 while 的语义？最大不动点也会允许循环和发散的执行，而最小不动点只允许有限的（但可能无界的）执行。因此我们选择最小不动点。

== 单调函数

上面我们声称，在 $f$ 满足某些条件时，保证存在最小和最大不动点。是时候把它精确化了。令 $alpha$ 和 $beta$ 是任意类型，各自配备偏序 $<=$。函数 $f : alpha -> beta$ 是*单调的*（monotone），如果对所有 $a, b$，有 $a <= b -> f a <= f b$。若 $f$ 单调，则函数 $f : "Set" alpha -> "Set" alpha$ 容许最小和最大不动点。

许多集合上的运算（例如并 $∪$）、关系上的运算（例如复合 `#`）以及函数上的运算（例如恒等函数 $fun x ↦ x$、常函数 $fun _ ↦ k$、复合 $∘$）都是单调的或保持单调性。当然，并非所有函数都单调。下面是 $"Set" alpha$ 上非单调函数的一个例子，以 $⊆$ 为偏序：

$ f A = ("if" A = ∅ "then" op("Set.univ") "else" ∅) $

如果 $alpha$ 有居民，我们有 $∅ ⊆ op("Set.univ")$，但 $f ∅ = op("Set.univ") ⊈ ∅ = f op("Set.univ")$。

== 完备格

为了为集合（包括关系）定义 `lfp`，我们需要两个运算：子集 $⊆ : "Set" alpha -> "Set" alpha -> "Prop"$ 和大交 $⋂ : "Set (Set" alpha) -> "Set" alpha$，后者可以定义为

$ ⋂ X = {a | forall A, A in X -> a in A} $

如果 $X$ 是有限集 ${A_1, dots, A_n}$，则 $⋂ X = A_1 ∩ dots ∩ A_n$。

我们可以更一般地定义 `lfp`，使其不仅适用于集合，还适用于任何称为*完备格*（complete lattice）的代数结构的实例。一个完备格由以下部分组成：

+ 一个类型 $alpha$；
+ 一个偏序 $<= : alpha -> alpha -> "Prop"$（即自反、反对称且传递的二元谓词）；
+ 一个算子 $⨅ : "Set" alpha -> alpha$，称为*下确界*（infimum）。

该算子满足以下两个条件：

+ $⨅ A$ 是 $A$ 的一个下界：对所有 $b in A$，$⨅ A <= b$；
+ $⨅ A$ 是最大下界：对所有满足 $forall a, a in A -> b <= a$ 的 $b$，$b <= ⨅ A$。

条件 1 和 2 合起来确保 $⨅ A$ 是唯一的最大下界。

格算子 $<=$ 和 $⨅$ 推广了 $⊆ : "Set" alpha -> "Set" alpha -> "Prop"$ 和 $⋂ : "Set (Set" alpha) -> "Set" alpha$。注意 $⨅ A$ 不必在 $A$ 中。例如，$RR$ 上的开区间 $]a, b[$ 的下确界是 $a in.not ]a, b[$。一个集合的下确界是最小元素概念的推广。

下面是一些完备格的例子：

- 对任意类型 $alpha$，$"Set" alpha$ 关于 $⊆$ 和 $⋂$ 构成完备格；
- $"Prop"$ 关于 $arrow.r$ 和 $fun A ↦ forall a in A, a$ 构成完备格；
- $op("ENat") := NN ∪ {∞}$ 关于 $<=$ 和合适的下确界算子构成完备格；
- $op("EReal") := RR ∪ {-∞, ∞}$ 关于 $<=$ 和合适的下确界算子构成完备格。

如果 $alpha$ 是完备格，那么 $beta -> alpha$ 也是完备格。如果 $alpha$ 和 $beta$ 是完备格，那么 $alpha times beta$ 也是完备格。在这两种情况下，$<=$ 和 $⨅$ 都是逐分量定义的。

下面是一些非完备格的例子：$NN$、$ZZ$、$QQ$ 和 $RR$ 关于 $<=$。问题在于没有最大元素可以赋给 $∅$。另一个非例子是 $op("ERat") := QQ ∪ {-∞, ∞}$，因为 ${q | 2 < q * q}$ 的下确界是 $sqrt(2)$，它不在 $op("ERat")$ 中。

在 Lean 中，用类型类表示完备格很自然：

```lean
class CompleteLattice (α : Type)
  extends PartialOrder α : Type where
  Inf    : Set α → α
  Inf_le : ∀A b, b ∈ A → Inf A ≤ b
  le_Inf : ∀A b, (∀a, a ∈ A → b ≤ a) → b ≤ Inf A
```

类型 `Set α` 是该类型类的实例：

```lean
instance Set.CompleteLattice {α : Type} :
  CompleteLattice (Set α) :=
  { @Set.PartialOrder α with
    Inf         := fun X ↦ {a | ∀A, A ∈ X → a ∈ A}
    Inf_le      := by aesop
    le_Inf      := by aesop }
```

== 最小不动点

使用完备格，我们可以定义最小不动点算子：

$ op("lfp") f = ⨅ {x | f x <= x} $

在 Lean 中：

```lean
def lfp {α : Type} [CompleteLattice α] (f : α → α) : α :=
  CompleteLattice.Inf {a | f a ≤ a}
```

Knaster–Tarski 定理 #footnote[https://en.wikipedia.org/wiki/Knaster-Tarski_theorem]（我们在第 6.1 节简要提到过）对完备格上任何单调函数 $f$ 给出以下性质：

+ `lfp f` 是不动点：$op("lfp") f = f (op("lfp") f)$；
+ `lfp f` 小于任何其他不动点：$X = f X -> op("lfp") f <= X$。

== 关系指称语义（续）

有了 `lfp`，我们可以兑现承诺，完成 WHILE 程序的指称语义定义：

```lean
| Stmt.whileDo B S      =>
  lfp (fun X ↦ ((denote S # X) ⇃ B)
    ∪ (Id ⇃ (fun s ↦ ¬ B s)))
```

为了验证我们的定义，我们可以证明指称语义与大步语义之间的如下联系：

```lean
theorem denote_Iff_BigStep (S : Stmt) (s t : State) :
    (s, t) ∈ ⟦S⟧ ↔ (S, s) ⇒ t
```

证明请参考 *Concrete Semantics: With Isabelle/HOL* [23] 第 11 章或本章配套的演示文件。

== 应用于程序等价

基于指称语义，我们引入程序等价的概念。两个程序等价如果它们具有相同的语义：

```lean
def DenoteEquiv (S1 S2 : Stmt) : Prop :=
  ⟦S1⟧ = ⟦S2⟧
```

我们写 $S_1 ~ S_2$ 作为 `DenoteEquiv S1 S2` 的缩写。很容易看出 $~$ 是一个等价关系。

程序等价可用于把较大程序中的子程序替换为另一个具有相同语义的子程序。这由以下同余规则实现：

```lean
theorem DenoteEquiv.seq_congr {S1 S2 T1 T2 : Stmt}
        (hS : S1 ~ S2) (hT : T1 ~ T2) :
     S1; T1 ~ S2; T2 :=
  by
     simp [DenoteEquiv, denote] at *
     simp [*]

theorem DenoteEquiv.if_congr {B} {S1 S2 T1 T2 : Stmt}
       (hS : S1 ~ S2) (hT : T1 ~ T2) :
     Stmt.ifThenElse B S1 T1 ~ Stmt.ifThenElse B S2 T2 :=
  by
     simp [DenoteEquiv, denote] at *
     simp [*]

theorem DenoteEquiv.while_congr {B} {S1 S2 : Stmt}
      (hS : S1 ~ S2) :
    Stmt.whileDo B S1 ~ Stmt.whileDo B S2 :=
  by
      simp [DenoteEquiv, denote] at *
      simp [*]
```

*同余规则*是在某个上下文上提升等价关系的定理（这里，$~$ 在顺序组合、if–then–else 和 while 上）。

注意指称语义如何通过重写导致简短的证明。这并不令人惊讶，因为它被设计为等式式的和组合性的。如果我们改用大步语义作为程序等价的基础，这些证明会复杂得多。

现在我们可以通过等式推理证明简单程序等价：

```lean
theorem DenoteEquiv.skip_assign_id {x} :
    Stmt.assign x (fun s ↦ s x) ~ Stmt.skip :=
  by simp [DenoteEquiv, denote, Id]

theorem DenoteEquiv.seq_skip_left {S} :
    Stmt.skip; S ~ S :=
  by simp [DenoteEquiv, denote, Id, comp]

theorem DenoteEquiv.seq_skip_right {S} :
    S; Stmt.skip ~ S :=
  by simp [DenoteEquiv, denote, Id, comp]
```

我们用 `lfp` 算子定义了 while 的语义，但谁知道是否满足单调性——它保证最小不动点的存在？为了消除这种疑虑，我们证明以下定理：

```lean
theorem DenoteEquiv.if_seq_while {B S} :
     Stmt.ifThenElse B (S; Stmt.whileDo B S) Stmt.skip
     ~ Stmt.whileDo B S :=
  by
     simp [DenoteEquiv, denote]
     apply Eq.symm
     apply lfp_eq
     apply Monotone_while_lfp_arg
```

该定理给了我们展开或收缩循环一次迭代的方便方式。第二次 `apply` 调用定理 `lfp_eq : lfp f = f (lfp f)`，它说明 `lfp` 是不动点。最后一步应用一个定理让 Lean 相信 `lfp` 的参数是单调的。该定理的证明相当单调：

```lean
theorem Monotone_while_lfp_arg (S B) :
     Monotone (fun X ↦ ⟦S⟧ # X ⇃ B ∪ Id ⇃ (fun s ↦ ¬ B s)) :=
  by
     apply Monotone_∪
     · apply SorryTheorems.Monotone_restrict
       apply SorryTheorems.Monotone_comp
       · exact Monotone_const _
       · exact Monotone_id
     · apply SorryTheorems.Monotone_restrict
       exact Monotone_const _
```

== 基于归纳谓词的更简单方法

Lean 的归纳谓词对应于最小不动点，但它们内建于 Lean 的逻辑（归纳构造演算）中，而不使用像 `lfp` 这样的不动点算子。本节大部分内容致力于构造 `lfp` 算子。我们能否改用归纳谓词，省去这些工作？

答案是肯定的。首先，回忆类型 `Set (State × State)` 和 `State → State → Prop` 是 Lean 中二元关系的等价表示。因此我们可以构造下面的 `Awhile` 谓词，它类似于自反传递闭包，但当给定条件 $B$ 变为假时停止：

```lean
inductive Awhile (B : State → Prop)
    (r : Set (State × State)) :
  State → State → Prop
where
  | true {s t u} (hcond : B s) (hbody : (s, t) ∈ r)
      (hrest : Awhile B r t u) :
    Awhile B r s u
  | false {s} (hcond : ¬ B s) :
    Awhile B r s s
```

用这个算子，指称语义的定义变为

```lean
def denoteAwhile : Stmt → Set (State × State)
    ...
 | Stmt.whileDo B S      =>
   {st | Awhile B (denoteAwhile S) (Prod.fst st)
      (Prod.snd st)}
```

`Awhile` 谓词的引入规则与大步操作语义的 while 规则非常相似。在它们不同的外表之下，操作语义和指称语义毕竟并没有那么不同。
