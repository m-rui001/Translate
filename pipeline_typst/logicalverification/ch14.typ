#import "style.typ": *

= 有理数与实数

前几章中，我们已经看到如何把自然数 $NN$ 定义为归纳类型，以及如何把整数 $ZZ$ 定义为 $NN times NN$ 上的商。本章中，我们回顾有理数 $QQ$ 和实数 $RR$ 的构造。用于这些构造的工具是归纳类型、子类型和商。

以下过程可用于构造具有特定性质的类型：

+ 创建一个足够大以表示所有元素的新类型，但不一定以唯一的方式表示。
+ 对该表示取商，按需要把元素等同起来。
+ 通过从基类型提升函数来定义商类型上的运算符，并证明它们与商关系兼容。

我们在第 12.5.1 节用这种方法构造了类型 $ZZ$。它也可用于 $QQ$ 和 $RR$。

== 有理数

有理数是可表示为整数 $n$ 和 $d$（其中 $d != 0$）的分数 $n \/ d$ 的数：

```lean
structure Fraction where
  num            : ℤ
  denom          : ℤ
  denom_Neq_zero : denom ≠ 0
```

数 $n$ 称为*分子*（numerator），数 $d$ 称为*分母*（denominator）。有理数作为分数的表示不是唯一的。例如，有理数 $1 \/ 2$、$2 \/ 4$ 和 $-1 \/ -2$ 都相等。这种作为分数的表示将作为我们取其商的基类型。

两个分数 $n_1 \/ d_1$ 和 $n_2 \/ d_2$ 表示同一个有理数，如果分子与分母的比值相同：$n_1 * d_2 = n_2 * d_1$。为了关于这个关系在类型 `Fraction` 上构造商，我们证明该关系是等价关系。这通过把 `Fraction` 声明为 `Setoid` 类型类的实例实现：

```lean
namespace Fraction

instance Setoid : Setoid Fraction :=
  { r :=
      fun a b : Fraction ↦ num a * denom b = num b * denom a
    iseqv :=
      { refl := by aesop
        symm := by aesop
        trans :=
          by
            intro a b c heq_ab heq_bc
            apply Int.eq_of_mul_eq_mul_right (denom_Neq_zero b)
            calc
              num a * denom c * denom b
              = num a * denom b * denom c :=
                 by ac_rfl
              _ = num b * denom a * denom c :=
                 by rw [heq_ab]
              _ = num b * denom c * denom a :=
                 by ac_rfl
              _ = num c * denom b * denom a :=
                 by rw [heq_bc]
              _ = num c * denom a * denom b :=
                 by ac_rfl } }

theorem Setoid_Iff (a b : Fraction) :
    a ≈ b ↔ num a * denom b = num b * denom a :=
  by rfl

end Fraction
```

然后我们可以把有理数类型定义为关于这个集合体的商：

```lean
def Rat : Type :=
  Quotient Fraction.Setoid
```

要定义零、一、加法、乘法和其他运算，我们首先在 `Fraction` 类型上定义它们。要加两个分数，我们把它们转换为公分母并相加分子。最简单的公分母就是两个分母的乘积：

```lean
namespace Fraction

instance Add : Add Fraction :=
  { add := fun a b : Fraction ↦
      { num            := num a * denom b + num b * denom a
        denom          := denom a * denom b
        denom_Neq_zero := by simp [denom_Neq_zero] } }
```

我们把这些运算注册为诸如 `Add` 之类句法类型类的实例，以便能在 `Fraction` 上使用诸如 `+` 的方便记号。类似地，我们把零定义为 $0 := 0 \/ 1$，一定义为 $1 := 1 \/ 1$，乘法定义为分子与分母的逐对相乘。

要把这些运算提升到有理数类型 `Rat`，我们必须证明它们与 $≈$ 兼容：

```lean
@[simp] theorem add_num (a b : Fraction) :
    num (a + b) = num a * denom b + num b * denom a :=
  by rfl

@[simp] theorem add_denom (a b : Fraction) :
    denom (a + b) = denom a * denom b :=
  by rfl

theorem Setoid_add {a a' b b' : Fraction} (ha : a ≈ a')
       (hb : b ≈ b') :
     a + b ≈ a' + b' :=
  by
     simp [Setoid_Iff, add_denom, add_num] at *
     calc
       (num a * denom b + num b * denom a)
            * (denom a' * denom b')
       = num a * denom a' * denom b * denom b'
          + num b * denom b' * denom a * denom a' :=
          by grind
       _ = num a' * denom a * denom b * denom b'
              + num b' * denom b * denom a * denom a' :=
          by simp [*]
       _ = (num a' * denom b' + num b' * denom a')
              * (denom a * denom b) :=
          by grind

end Fraction
```

然后我们可以使用 `Quotient.lift2` 定义 `Rat` 运算，并可以实例化相关的句法类型类，例如

```lean
namespace Rat

instance Add : Add Rat :=
  { add := Quotient.lift2 (fun a b : Fraction ↦ mk (a + b))
      (by
         intro a b a' b' ha hb
         apply Quotient.sound
         exact Fraction.Setoid_add ha hb) }

end Rat
```

从这里，我们可以继续证明使 `Rat` 成为 `Field` 实例所需的所有性质。

#heading(level: 3, numbering: none)[有理数的替代定义]

在 mathlib 中，定义有理数使用了另一种方法。类型 `Rat` 定义为 `Fraction` 的子类型，要求分母为正且分子与分母互素（即除 $1$ 和 $-1$ 外没有公因数）：

```lean
def Rat.IsCanonical (a : Fraction) : Prop :=
  Fraction.denom a > 0
  ∧ Nat.Coprime (Int.natAbs (Fraction.num a))
      (Int.natAbs (Fraction.denom a))

def Rat : Type :=
  {a : Fraction // Rat.IsCanonical a}
```

这是第 12.5.3 节所述一般策略的一个实例。用这种方法，不需要商，计算更高效，并且更多性质在计算意义下是语法等式。缺点是函数定义因需要规范化分数而变得更复杂。

== 实数

有些有理数序列似乎收敛，因为序列中的数彼此越来越接近，但又不收敛到有理数。序列

$ a_0 = 1 $
$ a_1 = 1.4 $
$ a_2 = 1.41 $
$ a_3 = 1.414 $
$ a_4 = 1.4142 $
$ dots $

其中 $a_n$ 是小数点后 $n$ 位且满足 $a_n^2 < 2$ 的最大数，就是这样一个序列。它似乎收敛，因为每个 $a_n$ 与任何后续数最多相差 $10^(-n)$，但极限是 $sqrt(2) in.not QQ$。在这个意义上，有理数是不完备的，而实数是它们的完备化。为了构造实数，我们需要填补这些似乎收敛但不收敛的序列所揭示的空隙。

柯西序列捕捉了“似乎收敛的序列”这一概念。序列 $a_0, a_1, dots$ 是*柯西序列*（Cauchy），如果对任意 $epsilon > 0$，存在 $N in NN$ 使得对所有 $m >= N$，有 $|a_N - a_m| < epsilon$。换句话说，无论我们选择多小的 $epsilon$，总能找到序列中的一点，从该点起所有后续数偏离都小于 $epsilon$。

我们把有理数序列形式化为函数 $f : NN -> QQ$，并用 `abs` 表示绝对值 $|·|$。这给出以下柯西序列的 Lean 定义：

```lean
def IsCauchySeq (f : ℕ → ℚ) : Prop :=
  ∀ε > 0, ∃N, ∀m ≥ N, abs (f N - f m) < ε
```

并非每个序列都是柯西序列：

```lean
theorem id_Not_CauchySeq :
     ¬ IsCauchySeq (fun n : ℕ ↦ (n : ℚ)) :=
  by
     rw [IsCauchySeq]
     intro h
     cases h 1 zero_lt_one with
     | intro i hi =>
       have hi_succi :=
         hi (i + 1) (by simp)
       simp at hi_succi
```

我们把柯西序列的类型定义为一个子类型：

```lean
def CauchySeq : Type :=
  {f : ℕ → ℚ // IsCauchySeq f}
```

有一个辅助函数从 `CauchySeq` 提取实际序列会很方便：

```lean
def seqOf (f : CauchySeq) : ℕ → ℚ :=
  Subtype.val f
```

构造的基本思想是用柯西序列表示实数。每个柯西序列表示以其极限为值的实数；例如，序列 $a_n = 1 \/ n$ 表示实数 $0$，序列 $1, 1.4, 1.41, dots$ 表示实数 $sqrt(2)$。

两个不同的柯西序列可以表示同一个实数；例如，序列 $a_n = 1 \/ n$ 和常序列 $b_n = 0$ 都表示 $0$。因此，我们需要对表示同一实数的序列取商。两个序列表示同一实数当它们的差收敛到零：

```lean
namespace CauchySeq

instance Setoid : Setoid CauchySeq :=
{ r :=
    fun f g : CauchySeq ↦
      ∀ε > 0, ∃N, ∀m ≥ N, abs (seqOf f m - seqOf g m) < ε
  iseqv :=
    { refl :=
        by
           intro f ε hε
           apply Exists.intro 0
           aesop
      symm :=
        by
           intro f g hfg ε hε
           cases hfg ε hε with
           | intro N hN =>
             apply Exists.intro N
             intro m hm
             rw [abs_sub_comm]
             apply hN m hm
      trans :=
        by
           intro f g h hfg hgh ε hε
           cases hfg (ε / 2) (by linarith) with
           | intro N1 hN1 =>
             cases hgh (ε / 2) (by linarith) with
             | intro N2 hN2 =>
               apply Exists.intro (max N1 N2)
               intro m hm
               calc
                 abs (seqOf f m - seqOf h m)
                 ≤ abs (seqOf f m - seqOf g m)
                    + abs (seqOf g m - seqOf h m) :=
                    by apply abs_sub_le
               _ < ε / 2 + ε / 2 :=
                 add_lt_add (hN1 m (le_of_max_le_left hm))
                    (hN2 m (le_of_max_le_right hm))
               _ = ε :=
                 by simp } }

theorem Setoid_iff (f g : CauchySeq) :
    f ≈ g ↔
    ∀ε > 0, ∃N, ∀m ≥ N, abs (seqOf f m - seqOf g m) < ε :=
  by rfl

end CauchySeq
```

使用这个 `Setoid` 实例，我们现在可以定义实数：

```lean
def Real : Type :=
  Quotient CauchySeq.Setoid
```

与有理数一样，我们需要定义零、一、加法、乘法和其他运算符。我们首先在 `CauchySeq` 上定义它们，然后把它们提升到 `Real`。对于常量 $0$ 和 $1$，我们可以简单地把它们定义为常序列。任何常序列都是柯西序列：

```lean
namespace CauchySeq

def const (q : ℚ) : CauchySeq :=
  Subtype.mk (fun _ : ℕ ↦ q)
    (by
       rw [IsCauchySeq]
       intro ε hε
       aesop)

end CauchySeq
```

我们可以声明 `Real` 为句法类型类 `Zero` 和 `One` 的实例：

```lean
namespace Real

instance Zero : Zero Real :=
  { zero := ⟦CauchySeq.const 0⟧ }

instance One : One Real :=
  { one := ⟦CauchySeq.const 1⟧ }

end Real
```

定义实数加法需要多费一些功夫。我们通过逐对相加序列元素来定义柯西序列上的加法：

```lean
namespace CauchySeq

instance Add : Add CauchySeq :=
  { add := fun f g : CauchySeq ↦
      Subtype.mk (fun n : ℕ ↦ seqOf f n + seqOf g n) sorry }
```

这个定义需要证明给定 $f$ 和 $g$ 是柯西序列时结果是柯西序列。证明很长，上面用 `sorry` 代替了。

接下来，我们需要证明这个加法与 $≈$ 兼容：

```lean
theorem Setoid_add {f f' g g' : CauchySeq} (hf : f ≈ f')
       (hg : g ≈ g') :
     f + g ≈ f' + g' :=
  by
     intro ε0 hε0
     simp
     cases hf (ε0 / 2) (by linarith) with
     | intro Nf hNf =>
       cases hg (ε0 / 2) (by linarith) with
       | intro Ng hNg =>
          apply Exists.intro (max Nf Ng)
          intro m hm
          calc
            abs (seqOf (f + g) m - seqOf (f' + g') m)
            = abs ((seqOf f m + seqOf g m)
              - (seqOf f' m + seqOf g' m)) :=
              by rfl
            _ = abs ((seqOf f m - seqOf f' m)
                 + (seqOf g m - seqOf g' m)) :=
              by
                 have arg_eq :
                   seqOf f m + seqOf g m
                     - (seqOf f' m + seqOf g' m) =
                   seqOf f m - seqOf f' m
                     + (seqOf g m - seqOf g' m) :=
                   by linarith
                 rw [arg_eq]
            _ ≤ abs (seqOf f m - seqOf f' m)
                 + abs (seqOf g m - seqOf g' m) :=
              by apply abs_add_le
            _ < ε0 / 2 + ε0 / 2 :=
              add_lt_add (hNf m (le_of_max_le_left hm))
                 (hNg m (le_of_max_le_right hm))
            _ = ε0 :=
              by simp

end CauchySeq
```

为了证明 $f + g ≈ f' + g'$，我们被给定 $epsilon_0 > 0$，必须证明存在数 $N$ 使得

$ forall m, m >= N -> abs(op("seqOf") (f + g) m - op("seqOf") (f' + g') m) < epsilon_0 $

为得到 $N$，我们使用 $f ≈ f'$ 和 $g ≈ g'$。等价 $f ≈ f'$ 对任意 $epsilon > 0$ 给出数 $N_f$ 使得对所有 $m >= N_f$，$abs(op("seqOf") f m - op("seqOf") f' m) < epsilon$。事实 $g ≈ g'$ 给出具有类似性质的数 $N_g$。为使最终计算成立，我们取 $N_f$ 和 $N_g$ 对应于 $epsilon := epsilon_0 \/ 2$ 的值。然后我们选择 $N$ 为 $N_f$ 和 $N_g$ 的最大值，这样对任意 $m >= N$ 都得到不等式。证明末尾的 `calc` 块确立了：对所有 $m >= N$，

$ abs(op("seqOf") (f + g) m - op("seqOf") (f' + g') m) < epsilon_0 $

已经证明了柯西序列上的加法与 $≈$ 兼容，我们可以定义 `Real` 上的加法：

```lean
namespace Real

instance Add : Add Real :=
{ add := Quotient.lift2 (fun a b : CauchySeq ↦ ⟦a + b⟧)
    (by
       intro a b a' b' ha hb
       apply Quotient.sound
       exact CauchySeq.Setoid_add ha hb) }

end Real
```

我们可以继续以这种方式处理乘法和其他运算符。总之，实数定义为对柯西序列的商，而柯西序列又定义为 `ℕ → ℚ` 的子类型。

#heading(level: 3, numbering: none)[实数的替代定义]

在 mathlib 中，实数的构造本质上如上面所述。有些定义以更一般的方式陈述，以便构造其他代数结构，例如 $p$-进数 [18]。

另外，实数也可以用 Dedekind 切割来定义。此时数 $r : RR$ 表示为集合 ${x : QQ | x < r}$。一种不依赖于 $QQ$ 的替代方案是使用二进制序列 `ℕ → Bool` 定义 $RR$。序列的元素表示数的位。如果我们只需要实数区间 $[0, 1]$，这种方法特别有效。

== 最后的勉励

我们现在已经到达本指南的终点。你现在了解了交互式定理证明的基本理论与技术，以及一些应用领域。尽管我们使用了 Lean，但你学到的内容应该可以迁移到其他系统，尤其是那些基于简单类型论或依赖类型论的系统。而且你应该能够阅读该领域的大多数科学论文。

即使你不选择从事定理证明的职业，作者们也希望你能把证明助手带在身边，在合理的时候使用它们——或者因为它们高度可信，或者因为它们便于追踪复杂的证明目标。

如果你继续使用 Lean，自然的下一步是熟悉 mathlib 及其文档。如果你在课堂环境之外使用 Lean，你会经常发现自己要查找定义和定理。你肯定会发现 `#find` 命令很有用。 #footnote[https://leanprover-community.github.io/mathlib4_docs/Mathlib/Tactic/Find.html] 而且大多数 Lean 用户使用 Lean Zulip 聊天室。 #footnote[https://leanprover.zulipchat.com/]

== 本章新引入的 Lean 构造汇总

#table(
  columns: (auto, 1fr),
  align: (left, left),
  stroke: 0.5pt + luma(180),
  inset: 6pt,
  table.header([*诊断命令*], [*说明*]),
  [`#find`], [通过模式匹配查找定义或定理],
)
