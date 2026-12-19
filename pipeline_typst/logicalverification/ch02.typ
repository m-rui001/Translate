#import "style.typ": *

= 程序与定理

我们继续学习 Lean 的基础，重点关注程序与定理，但暂不进行任何证明。具体而言，我们回顾如何定义新的类型和函数，以及如何把预期的性质陈述为定理。

== 类型定义

Lean 的归纳构造演算的一个显著特点是内建支持*归纳类型*（inductive types）。归纳类型是一种其值通过应用称为*构造子*（constructors）的特殊常量来建立的类型。归纳类型是程序中表示无环数据的一种简洁方式。你可能在其他（大体同义的）名称下见过它们，包括代数数据类型、归纳数据类型、自由生成数据类型、递归数据类型以及数据类型。

=== 自然数的定义

归纳类型的“Hello, World!”例子是自然数类型 $"Nat"$（$NN$）。在 Lean 中，可以这样定义：

```lean
inductive Nat : Type where
  | zero : Nat
  | succ : Nat → Nat
```

第一行向世界宣告我们正在引入一个名为 $"Nat"$ 的新类型，用来表示自然数。第二行和第三行声明了两个新构造子 $"Nat.zero" : "Nat"$ 和 $"Nat.succ" : "Nat" -> "Nat"$，可用它们建立类型为 $"Nat"$ 的值。按照计算机科学和逻辑中的既有约定，计数从零开始。第二个构造子让这个归纳定义变得有趣——它需要一个类型为 $"Nat"$ 的参数来产生一个类型为 $"Nat"$ 的值。项

$ "Nat.zero" quad
  "Nat.succ Nat.zero" quad
  "Nat.succ (Nat.succ Nat.zero)" quad dot.c quad dot.c quad dot.c $

表示类型 $"Nat"$ 的不同值——零、它的后继、它后继的后继，等等。这种记号称为*一元记号*，或*皮亚诺记号*，得名于逻辑学家 Giuseppe Peano。关于 Lean 中皮亚诺数的另一种解释（以及一些惊人的电子游戏画面），见 Kevin Buzzard 的文章“Can computers prove theorems?” #footnote[http://chalkdustmagazine.com/features/can-computers-prove-theorems/]

类型声明的一般格式是

```lean
inductive type-name (params₁ : type₁) ... (paramsₖ : typeₖ) : Type
  where
  | constructor-name₁ : constructor-type₁
      ...
  | constructor-nameₙ : constructor-typeₙ
```

对于自然数，可以让 Lean 使用熟悉的名称 $0, 1, 2, dots$，事实上预定义的 $NN$ 类型就提供了这种语法糖。但使用较长的记号更能揭示 Lean 类型定义的含义。

在本章配套的 Lean 文件中，$"Nat"$ 的定义位于一个命名空间内，由 `namespace MyNat` 和 `end MyNat` 界定，从而把它的作用域限制在文件的一部分。在 `end MyNat` 之后，任何对 $"Nat"$、$"Nat.zero"$ 或 $"Nat.succ"$ 的出现都将指 Lean 预定义的自然数类型。类似地，整个文件放在 `LoVe` 命名空间中，以防与现有 Lean 库发生名字冲突。

我们可以在 Lean 中随时用 `#print` 命令检查一个先前的定义。例如，在 `MyNat` 命名空间内执行 `#print Nat` 会显示如下信息：

```lean
inductive LoVe.MyNat.Nat : Type
number of parameters: 0
constructors:
LoVe.MyNat.Nat.zero : Nat
LoVe.MyNat.Nat.succ : Nat → Nat
```

对自然数的关注是本指南中体现计算机科学偏向的众多特点之一。数论学家可能对整数 $ZZ$ 和有理数 $QQ$ 更感兴趣；分析学家则想研究实数 $RR$ 和复数 $CC$。但自然数在计算机科学中无处不在，而且作为归纳类型有着非常简单的定义。它们还可以用来构造其他类型，我们将在第 12 章看到这一点。

=== 算术表达式的定义

下一个例子使用整数。如果我们要设计一个计算器程序或一种编程语言，很可能需要定义一个类型，把算术表达式表示为抽象语法树。下面的例子展示了如何在 Lean 中做到这一点：

```lean
inductive AExp : Type where
  | num : ℤ → AExp
  | var : String → AExp
  | add : AExp → AExp → AExp
  | sub : AExp → AExp → AExp
  | mul : AExp → AExp → AExp
  | div : AExp → AExp → AExp
```

在数学上，这个定义等价于用以下形成规则归纳地定义类型 $"AExp"$：

+ 对每个整数 $i$，项 $"AExp.num" i$ 是一个 $"AExp"$ 值。（直观上，构造子 $"AExp.num"$ 把一个整数“装箱”成一个算术表达式。）
+ 对每个字符串 $x$，项 $"AExp.var" x$ 是一个 $"AExp"$ 值。
+ 如果 $e_1$ 和 $e_2$ 是 $"AExp"$ 值，那么 $"AExp.add" e_1 e_2$、$"AExp.sub" e_1 e_2$、$"AExp.mul" e_1 e_2$ 和 $"AExp.div" e_1 e_2$ 也是。

上述定义是穷尽的。$"AExp"$ 唯一可能的值就是用形成规则 1 到 3 构造出来的那些。此外，用不同形成规则构造出的 $"AExp"$ 值彼此不同。归纳类型的这两条性质可以用 Joseph Goguen 提出的格言来概括：“没有垃圾，没有混淆”（No junk, no confusion）。

把上面简洁的 Lean 规范与实现同样功能的 Java 程序作比较可能很有启发。该程序由一个接口和六个实现它的类组成，对应于 $"AExp"$ 类型及其六个构造子：

```java
public interface AExp { }

public class Num implements AExp {
    public int num;
    public Num(int num) { this.num = num; }
}

public class Var implements AExp {
    public String var;
    public Var(String var) { this.var = var; }
}

public class Add implements AExp {
    public AExp left;
    public AExp right;
    public Add(AExp left, AExp right)
    { this.left = left; this.right = right; }
}

public class Sub implements AExp {
    public AExp left;
    public AExp right;
    public Sub(AExp left, AExp right)
    { this.left = left; this.right = right; }
}

public class Mul implements AExp {
    public AExp left;
    public AExp right;
    public Mul(AExp left, AExp right)
    { this.left = left; this.right = right; }
}

public class Div implements AExp {
    public AExp left;
    public AExp right;
    public Div(AExp left, AExp right)
    { this.left = left; this.right = right; }
}
```

在 Python 中，类声明会如下所示：

```python
class AExp:
    pass

class Num(AExp):
    def __init__(self, num):
        self.num = num

class Var(AExp):
    def __init__(self, var):
        self.var = var

class Add(AExp):
    def __init__(self, left, right):
        self.left = left
        self.right = right

class Sub(AExp):
    def __init__(self, left, right):
        self.left = left
        self.right = right

class Mul(AExp):
    def __init__(self, left, right):
        self.left = left
        self.right = right

class Div(AExp):
    def __init__(self, left, right):
        self.left = left
        self.right = right
```

=== 列表的定义

我们考虑的下一个类型是有限列表：

```lean
inductive List (α : Type) where
  | nil : List α
  | cons : α → List α → List α
```

该类型是多态的：它以类型 $alpha$ 为参数，我们可以用具体类型来实例化它。例如，$"List" ZZ$ 是整数列表的类型，$"List" ("List" RR)$ 是实数列表的列表的类型。类型构造子 $"List"$ 接受一个类型作为参数并返回一个类型。就像 Java 中的泛型和 C++ 中的模板一样，多态是一种提供参数化类型的机制。

以下命令显示构造子的类型：

```lean
#check List.nil
#check List.cons
```

Lean 的内建列表提供了书写列表的语法糖：

$ "[]" quad "表示" quad "List.nil" $
$ x :: x s quad "表示" quad "List.cons" x x s $
$ [x_1, dots, x_n] quad "表示" quad x_1 :: dots :: x_n :: [] $

$::$ 运算符像所有其他二元运算符一样，结合得比函数应用更松。因此，$f x :: "List.reverse" y s$ 被解析为 $(f x) :: ("List.reverse" y s)$。避免不必要的括号是一种好习惯，它们很快就会损害可读性。此外，在中缀运算符两侧加空格很重要，以提示正确的优先级。

函数式程序员经常用 $x s$、$y s$、$z s$ 这样的名字表示列表，不过在 Lean 中 $l$ 也很常见。一个列表包含许多元素，所以用复数形式很自然。猫的列表可以叫 $"cats"$；猫的列表的列表可以叫 $"catss"$。当把一个非空列表表示为首元素和尾列表时，我们通常写作例如 $x :: x s$ 或 $"cat" :: "cats"$。

== 函数定义

如果我们只想声明一个函数，可以使用 `opaque` 命令（第 1.2 节）。但通常我们想定义函数的行为，这时可以使用 `def` 命令。因为 Lean 的根源在于函数式编程，函数被定义为求值得到一个值的数学表达式，而不是修改某种状态的命令式程序。因此，递归而非用 `while` 或 `for` 的迭代，是遍历数据的主要机制。

=== 自然数上的递归

让我们用一个简单的例子看看递归如何工作。斐波那契数的 Lean 定义如下：

```lean
def fib : ℕ → ℕ
  | 0     => 0
  | 1     => 1
  | n + 2 => fib (n + 1) + fib n
```

左侧的模式对应于函数的参数。这里，`fib` 声明为接受一个类型为 $NN$ 的参数，因此我们对单个自然数进行模式匹配。当输入具有给定形式时，模式被触发。例如，如果输入是 $1$，则模式 $1$ 匹配它，并求值相应的右侧。如果输入是 $5$，则模式 $n + 2$ 被触发，取 $n := 3$。然后右侧在 $n$ 设为 $3$ 的情况下求值，得到 $"fib" 4 + "fib" 3$。

递归定义的一般格式是

```lean
def name (params₁ : type₁) ... (paramsₘ : typeₘ) : type
  | patterns₁ => result₁
      ...
  | patternsₙ => resultₙ
```

参数 $"params"_1$ 到 $"params"_m$ 不能进行模式匹配，只有 `type` 中声明的其余参数可以。如果在一行上提供多个模式，它们用逗号分隔。模式可以包含变量（这些变量随后在相应的右侧可见）以及构造子。

自然数上的基本算术运算，如加法、乘法和幂运算，都可以通过递归定义。当然，它们在 Lean 中已经定义好了（分别对应 `+`、`*` 和 `^`），但这些是有用的练习。我们从加法开始：

```lean
def add : ℕ → ℕ → ℕ
  | m, Nat.zero   => m
  | m, Nat.succ n => Nat.succ (add m n)
```

我们同时对两个参数进行模式匹配，区分第二个参数为零和非零的情况。每次对 `add` 的递归调用都会从第二个参数上剥去一个 $"Nat.succ"$ 构造子。Lean 也允许我们用 $0$ 和 $n + 1$ 作为语法糖来代替 $"Nat.zero"$ 和 $"Nat.succ" n$。

我们可以用 `#eval` 或 `#reduce` 计算把 `add` 应用于数字的结果：

```lean
#eval add 2 7
#reduce add 2 7
```

这两条命令在 Visual Studio Code 中都会打印 $9$。`#eval` 使用优化的解释器，而 `#reduce` 使用 Lean 的推理内核，效率较低。

每次定义函数时提供几个测试是一个好习惯，以确保它按预期工作。你甚至可以把 `#eval` 或 `#reduce` 调用留在 Lean 文件中作为文档。

乘法的定义与加法类似：

```lean
def mul : ℕ → ℕ → ℕ
  | _, Nat.zero   => Nat.zero
  | m, Nat.succ n => add m (mul m n)
```

下划线 `_` 表示未使用的变量。我们本可以给它起个名字（例如 $m$），但 `_` 更能表达我们的意图。

下面的 `#eval` 命令如预期打印 $14$：

```lean
#eval mul 2 7
```

幂运算（“$m$ 的 $n$ 次方”）可以用多种方式定义。我们的第一个方案在结构上与乘法定义相同：

```lean
def power : ℕ → ℕ → ℕ
  | _, Nat.zero   => 1
  | m, Nat.succ n => mul m (power m n)
```

我们可以把第一个参数 $m$ 提取出来，放在函数名旁边作为参数，位于引入函数类型的冒号之前（此时函数类型不再包含参数 $m$）：

```lean
def powerParam (m : ℕ) : ℕ → ℕ
  | Nat.zero   => 1
  | Nat.succ n => mul m (powerParam m n)
```

从外部看，这两个定义没有区别。事实上，我们已经见过这种针对 $"List"$ 构造子的类型参数 $alpha$ 的语法（第 2.1 节）。

还有一种定义方式：先引入一个通用迭代器，然后用合适的参数调用它：

```lean
def iter (α : Type) (z : α) (f : α → α) : ℕ → α
  | Nat.zero   => z
  | Nat.succ n => f (iter α z f n)

def powerIter (m n : ℕ) : ℕ :=
  iter ℕ 1 (mul m) n
```

`iter` 函数接受一个类型 $alpha$、一个“零”值 $z$、一个一元函数 $f$ 和一个自然数 $n$，并计算

$ underbrace(f (f (dots (f z) dots)), n "次") $

这是一个*高阶函数*的例子：接受另一个函数（这里是 $f$）作为参数的函数。在函数式编程中，函数像其他对象一样被对待，可以作为参数，也可以作为函数的结果。这里，我们用 `iter` 计算 $m$ 的 $n$ 次方：

$ underbrace(op("mul") m (op("mul") m (dots (op("mul") m 1) dots)), n "次") $

最后注意，`powerIter` 的定义不是递归的。对于没有模式匹配的非递归函数，语法很简单：

```lean
def name (params₁ : type₁) ... (paramsₘ : typeₘ) : type :=
  result
```

=== 算术表达式上的递归

回到算术表达式的类型。如果我们想在 Java 中实现一个 `eval` 函数，很可能会把它作为 $"AExp"$ 接口的一部分加入，并在每个子类中实现它。对于 `Add`、`Sub`、`Mul` 和 `Div`，我们会递归地对左右两个对象调用 `eval`。

在 Lean 中，语法非常紧凑。我们定义一个函数，并用模式匹配区分六种情况：

```lean
def eval (env : String → ℤ) : AExp → ℤ
  | AExp.num i     => i
  | AExp.var x     => env x
  | AExp.add e1 e2 => eval env e1 + eval env e2
  | AExp.sub e1 e2 => eval env e1 - eval env e2
  | AExp.mul e1 e2 => eval env e1 * eval env e2
  | AExp.div e1 e2 => eval env e1 / eval env e2
```

注意这个函数是高阶的：它接受一个函数 `env`，表示把值赋给变量的“环境”。环境在 $"AExp.var"$ 分支中用于求值一个变量，并在递归分支（$"AExp.add"$、$"AExp.sub"$、$"AExp.mul"$ 和 $"AExp.div"$）中被贯穿传递。

也许你担心 $"AExp.div"$ 分支中的除零问题。让我们看看 `#eval` 对此怎么说，用一个把所有变量都赋值为 $7$ 的环境：

```lean
#eval eval (fun x ↦ 7) (AExp.div (AExp.var "y") (AExp.num 0))
```

输出为 $0$。在 Lean 中，除法方便地定义为一个完全函数，当分母为零时返回零。关于为什么这并不危险，Buzzard 的博客中有清晰的解释。 #footnote[https://xenaproject.wordpress.com/2020/07/05/division-by-zero-in-type-theory-a-faq/]

=== 列表上的递归

列表上的递归函数可以用类似方式定义：

```lean
def append (α : Type) : List α → List α → List α
  | List.nil,       ys => ys
  | List.cons x xs, ys => List.cons x (append α xs ys)
```

`append` 函数接受三个参数：一个类型 $alpha$ 以及两个类型为 $"List" alpha$ 的列表。

```lean
#eval append ℕ [3, 1] [4, 1, 5]
#eval append _ [3, 1] [4, 1, 5]
```

通过传入占位符 `_`，我们让 Lean 根据另外两个参数的类型推断出类型 $NN$。

要使类型参数 $alpha$ 成为隐式的，可以把它放在花括号 `{ }` 中：

```lean
def appendImplicit {α : Type} : List α → List α → List α
  | List.nil,       ys => ys
  | List.cons x xs, ys => List.cons x (appendImplicit xs ys)

#eval appendImplicit [3, 1] [4, 1, 5]
```

at 符号 `@` 可以用来把隐式参数显式化。这偶尔是必要的，以引导 Lean 的解析器。

```lean
#eval @appendImplicit ℕ [3, 1] [4, 1, 5]
#eval @appendImplicit _ [3, 1] [4, 1, 5]
```

我们可以在定义中使用语法糖，既可用在 `=>` 左侧的模式中，也可用在右侧：

```lean
def appendPretty {α : Type} : List α → List α → List α
  | [],      ys => ys
  | x :: xs, ys => x :: appendPretty xs ys
```

在 Lean 的标准库中，`append` 函数是一个称为 `++` 的中缀运算符。我们可以用它定义一个反转列表的函数：

```lean
def reverse {α : Type} : List α → List α
  | []      => []
  | x :: xs => reverse xs ++ [x]
```

== 定理陈述

Lean 之所以既是编程语言又是证明助手，在于我们可以对定义的类型和常量陈述定理，并证明它们成立。在交互式定理证明中，定理（theorem）、引理（lemma）、推论（corollary）、事实（fact）、性质（property）和真陈述（true statement）这些词大体上可以互换使用。类似地，命题（proposition）、逻辑公式（logical formula）和陈述（statement）也都表示同样的东西。

在 Lean 中，命题就是类型为 $"Prop"$ 的项。这与一阶逻辑形成对比，在一阶逻辑中，项和公式在语法上传统上是区分的。一个可以证明的命题称为*定理*（或引理、推论等）；否则就是一个非定理或假陈述。数学家有时用“命题”作为定理的同义词（例如“命题 3.14”），但在形式逻辑中，命题也可以是假的。

下面是关于第 2.2 节中定义的加法、乘法和列表反转运算的一些真陈述的例子：

```lean
theorem add_comm (m n : ℕ) :
    add m n = add n m :=
  sorry

theorem add_assoc (l m n : ℕ) :
    add (add l m) n = add l (add m n) :=
  sorry

theorem mul_comm (m n : ℕ) :
    mul m n = mul n m :=
  sorry

theorem mul_assoc (l m n : ℕ) :
    mul (mul l m) n = mul l (mul m n) :=
  sorry

theorem mul_add (l m n : ℕ) :
    mul l (add m n) = add (mul l m) (mul l n) :=
  sorry

theorem reverse_reverse {α : Type} (xs : List α) :
    reverse (reverse xs) = xs :=
  sorry
```

一般格式是

```lean
theorem name (params₁ : type₁) ... (paramsₘ : typeₘ) :
    statement :=
  proof
```

`:=` 符号将定理的陈述与其证明分开。`theorem` 的语法与没有模式匹配的 `def` 命令非常相似，只是用 `statement` 代替 `type`，用 `proof` 代替 `result`。在上面的例子中，我们用标记 `sorry` 作为实际证明的占位符。这个标记相当字面地是对未来读者以及对 Lean 的道歉，因为缺少证明。在设法消除它之前，它也是一个令人担忧的理由。在第 3 章和第 4 章，我们将看到如何做到这一点。

带 `sorry` 证明的 `theorem` 命令的直观语义是：“这个命题应该可证，但我还没有给出证明——抱歉。”有时，我们想表达一个相关的思想，即：“让我们假定这个命题成立。”Lean 为此提供了 `axiom` 命令，它常与 `opaque` 一起使用。例如：

```lean
opaque a : ℤ
opaque b : ℤ

axiom a_less_b :
    a < b
```

在执行 `opaque` 命令之后，除了类型之外，我们对 $a$ 和 $b$ 一无所知。公理指定了它们应具有的一个性质。该命令的一般格式是

```lean
axiom name (params₁ : type₁) ... (paramsₘ : typeₘ) :
    statement
```

公理是危险的，因为它们可能导致逻辑不一致，从而可以推出 $"False"$。例如，如果我们再加一条公理说明 $a > b$，就能轻易推出 $"False"$。交互式定理证明的历史铺满了不一致的公理。许多轶事中的一则：在 2020 年 Certified Programs and Proofs 会议上，一篇投稿论文因一个有缺陷的公理而被拒，其中一位审稿人从该公理推出了 $"False"$。 #footnote[该投稿的一位作者报告说，该公理现已修订，并作为定理推导出来。整个形式化开发现在已无公理。修订后的论文已被会议 Computer Aided Verification 2020 接收 [8]。] 因此，我们通常会避免公理。

从 Lean 的角度看，带 `sorry` 证明的定理实际上就是一条公理，可以用来破坏逻辑的一致性。为避免误解，最好只把 `sorry` 当作开发证明过程中的临时手段，而不要把它当作更明确、更诚实的 `axiom` 的替代品。

== 本章新引入的 Lean 构造汇总

#table(
  columns: (auto, 1fr),
  align: (left, left),
  stroke: 0.5pt + luma(180),
  inset: 6pt,
  table.header([*诊断命令*], [*说明*]),
  [`#eval`], [使用优化的解释器执行一个项],
  [`#print`], [打印一个常量的定义],
  [`#reduce`], [使用 Lean 的推理内核执行一个项],
  table.header([*声明*], [*说明*]),
  [`axiom`], [陈述一条公理],
  [`def`], [定义一个新常量],
  [`inductive`], [引入一个类型及其构造子],
  [`namespace … end`], [把声明收集到一个命名作用域中],
  [`theorem`], [陈述一个定理及其证明],
  table.header([*证明命令*], [*说明*]),
  [`sorry`], [代表缺失的证明或定义],
)
