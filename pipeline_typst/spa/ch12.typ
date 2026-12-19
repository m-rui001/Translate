#import "template.typ": *
#import "@preview/cetz:0.3.4": canvas

#counter(heading).update((11,))
#heading(level: 1, outlined: true)[抽象解释]

在前面各章中，我们只是非正式地使用分析*可靠性*（soundness）这个术语：如果分析是可靠的，那么它为给定程序推断出的性质在程序的所有实际执行中都成立。抽象解释理论通过把分析规约与编程语言的形式语义联系起来，为分析可靠性的含义提供了坚实的数学基础。抽象解释的另一个用途是理解一个分析设计（或分析设计的某部分）相对于所选分析格是否尽可能精确，以及不精确可能来自哪里。抽象解释的基本思想由 Cousot 和 Cousot 在 20 世纪 70 年代提出 [8, 9, 11]。

#heading(level: 2)[TIP 的收集语义]

我们首先为我们用于第 4.1 和 5.1 节符号分析的同一 TIP 子集定义形式语义，即忽略函数调用、指针和记录。在此过程中，我们澄清练习 2.1 讨论的 TIP 中一些未完全规定的地方。我们不使用传统语义风格（如操作语义、指称语义或公理语义），而选择一种基于约束的方法，它与前面各章中分析的表述很好地契合。此外，我们选择基于 TIP 程序的 CFG 表示来定义语义。这些选择使我们能更简洁地把语义与分析联系起来。重要的是，语义刻画了程序在普通执行中的含义，而没有任何近似。语义指定具体程序执行如何工作，而我们的分析可以看作抽象解释器 #footnote[抽象解释研究文献有时把我们这里称为语义的东西称为“具体语义”，而分析规约称为“抽象语义”。]。

具体状态是从程序变量到整数的部分映射 #footnote[我们用记号 $A arrow.r.bar B$ 表示从 $A$ 到 $B$ 的部分函数集合。]：

$ "ConcreteState" = "Var" arrow.r.bar ZZ $

对每个 CFG 节点 $v$，我们有一个取值范围为具体状态集合的约束变量：

$ ⟦v⟧_c subset.eq "ConcreteState" $

其思想是 $⟦v⟧_c$ 表示在程序的某次执行中，紧接节点 $v$ 所表示指令之后的程序点处可能的具体状态集合。这称为*收集语义*，因为它“收集”可能的状态。在练习 12.59–12.64 中，我们将研究其他种类的收集语义，它们收集适合其他分析（例如活跃变量分析）的相关信息。我们选择关注 CFG 节点指令*之后*而不是之前的程序点，以与我们的符号分析及第 5 章的其他前向分析保持一致。

考虑这个简单程序作为例子：

```text
var x;
x = 0;
while (input) {
    x = x + 2;
}
```

它的 CFG 如下，其中圆点表示具有关联约束变量的程序点。

#fig(image("figures/ch12_cfg.png", width: 24%), caption: [示例程序的控制流图及程序点。])

我们感兴趣的解把约束变量 $⟦x = 0⟧_c$ 映射到 $x$ 为零的单个状态，把 $⟦x = x + 2⟧_c$ 映射到 $x$ 为正偶数的所有状态集合，其他程序点类似。

作为第一步，我们定义一些有用的辅助函数 $"ceval"$、$"csucc"$ 和 $"CJOIN"$，它们与符号分析规约中使用的辅助函数有密切联系，但现在针对具体执行而不是抽象执行。

函数 $"ceval" : "ConcreteState" times "Exp" -> cal(P)(ZZ)$ 给出相对于具体状态 $rho in "ConcreteState"$ 求值表达式 $E in "Exp"$ 的语义，结果是一个可能整数值集合，归纳定义如下 #footnote[我们用 $I$ 同时表示任意语法数字及其所描述的数学整数，为简单起见不把数值计算限制为例如 64 位有符号整数。]：

$ "ceval"(rho, X) = cases(
  {rho(X)} & "若" X in "dom"(rho),
  emptyset & "否则"
) $
$ "ceval"(rho, I) = {I} $
$ "ceval"(rho, "input") = ZZ $
$ "ceval"(rho, E_1 + E_2) = {z_1 + z_2 | z_1 in "ceval"(rho, E_1) and z_2 in "ceval"(rho, E_2)} $
$ "ceval"(rho, E_1 \/ E_2) = {z_1 \/ z_2 | z_1 in "ceval"(rho, E_1) and z_2 in "ceval"(rho, E_2)} $

其他二元运算符的求值类似定义。在我们这里考虑的 TIP 简单子集中，求值表达式不能影响程序变量的值。另注意除以零简单地产生空的值集合。

我们重载 $"ceval"$ 使其也作用于具体状态集合，$"ceval" : cal(P)("ConcreteState") times "Exp" -> cal(P)(ZZ)$：

$ "ceval"(R, E) = union.big_(rho in R) "ceval"(rho, E) $

函数 $"csucc" : "ConcreteState" times "Node" -> cal(P)("Node")$ 给出相对于具体状态的 CFG 节点的可能后继集合。如果 $v$ 是分支条件为 $E$ 的 `if` 或 `while` 节点，且 $rho in "ConcreteState"$，那么若存在某个 $z != 0$ 使 $z in "ceval"(rho, E)$，则 $"csucc"(rho, v)$ 包含 $v$ 在 CFG 中的真后继；若 $0 in "ceval"(rho, E)$，则包含 $v$ 的假后继；不包含其他节点。（由于如上所述求值表达式不影响程序变量的值，方便的是，传给 $"csucc"$ 第一参数的状态属于 `if`/`while` 节点之前还是之后并不重要。）注意 $"csucc"$ 甚至对单个具体状态也可能返回两个后继（如果分支条件包含 `input`），也可能返回零个后继（除以零时）。对于所有其他种类节点，令 $"csucc"(rho, v) = "succ"(v)$。与 $"ceval"$ 的定义类似，我们也重载 $"csucc"$ 使其作用于具体状态集合，$"csucc" : cal(P)("ConcreteState") times "Node" -> cal(P)("Node")$：

$ "csucc"(R, v) = union.big_(rho in R) "csucc"(rho, v) $

对于 CFG 节点 $v$，$"CJOIN"(v)$ 表示紧接 $v$ 所表示指令之前的程序点处状态集合，它相对于根据 $"csucc"$ 函数的相关其他节点之后的程序点状态 #footnote[注意 $"CJOIN"(v)$ 是整个程序所有约束变量 $⟦v_1⟧_c, ..., ⟦v_n⟧_c$ 的函数，就像 $"JOIN"(v)$ 是所有约束变量 $⟦v_1⟧, ..., ⟦v_n⟧$ 的函数一样。]：

$ "CJOIN"(v) = {rho in "ConcreteState" | exists w in "Node" : rho in ⟦w⟧_c and v in "csucc"(rho, w)} $

#ex(12.1)[说服自己这个 $"CJOIN"$ 定义是有意义的，尤其是对于 $v$ 是有多条入边的节点（如第 174 页例子中的 `input`）或是分支的第一个节点（如例子中的 `x = x + 2`）的情形。]

现在，表示赋值语句 $X = E$ 的节点 $v$ 的语义可以表达为以下约束规则：

$ ⟦X = E⟧_c = {rho[X mapsto z] | rho in "CJOIN"(v) and z in "ceval"(rho, E)} $

这条规则形式化赋值的运行时行为：对执行赋值之前可能出现的每个状态 $rho$，赋值之后的状态通过把 $X$ 的值覆盖为求值 $E$ 的结果得到。

如果 $v$ 是变量声明 `var X₁, ..., Xₙ`，我们使用这条规则：

$ ⟦"var" X_1, ..., X_n⟧_c = {rho[X_1 mapsto z_1, ..., X_n mapsto z_n] | rho in "CJOIN"(v) and z_1 in ZZ and dots and z_n in ZZ} $

忽略 `main` 的参数，入口节点处唯一可能的初始状态是对所有程序变量未定义的部分映射，记作 $[thin]$：

$ ⟦"entry"⟧_c = {[thin]} $

对于所有其他种类节点，我们有以下平凡约束规则：

$ ⟦v⟧_c = "CJOIN"(v) $

注意与第 5.1 节分析约束的相似之处。

#ex(12.2)[定义一个合适的约束规则，在我们的收集语义中表达 `assert` 语句的语义（见第 7.1 节）。（本练习中，把 `assert` 语句看作程序员在程序任意位置显式编写的，而不只是用于控制敏感分析。）]

方便的是，每个约束变量的取值范围构成幂集格（见第 4.3 节），即按子集排序的 $cal(P)("ConcreteState")$。对于整个程序，我们于是有乘积格 $cal(P)("ConcreteState")^n$，其中 $n$ 是程序的 CFG 节点数。具体值的幂集 $cal(P)(ZZ)$ 类似地构成完全格。

含 $n$ 个 CFG 节点 $v_1, ..., v_n$ 的程序因此由 $n$ 个方程表示：

$ ⟦v_1⟧_c = "cf"_(v_1)(⟦v_1⟧_c, ..., ⟦v_n⟧_c) $
$ ⟦v_2⟧_c = "cf"_(v_2)(⟦v_1⟧_c, ..., ⟦v_n⟧_c) $
$ dots.v $
$ ⟦v_n⟧_c = "cf"_(v_n)(⟦v_1⟧_c, ..., ⟦v_n⟧_c) $

每个 CFG 节点 $v$ 的约束是一个函数 $"cf"_v : cal(P)("ConcreteState")^n -> cal(P)("ConcreteState")$，很像第 4.4 和 5.1 节中分析被表达为方程组。同样，我们可以把 $n$ 个函数合并为一个 $"cf" : cal(P)("ConcreteState")^n -> cal(P)("ConcreteState")^n$，定义为

$ "cf"(x_1, ..., x_n) = ("cf"_(v_1)(x_1, ..., x_n), ..., "cf"_(v_n)(x_1, ..., x_n)) $

此时方程组形如

$ x = "cf"(x) $

其中 $x in cal(P)("ConcreteState")^n$。于是 $"cf"$ 把程序语义捕获为单个函数，正如第 5 章的 $"af"$（第 54 页）把程序分析捕获为单个函数。

#ex(12.3)[证明以上规则定义的约束是单调的。然后证明组合约束函数 $"cf"$ 也是单调的。]

有了这些定义和观察，我们可以把给定程序的语义定义为所生成约束的最小解。与通常一样，约束系统的解是满足所有约束的约束变量赋值——换言之，是 $"cf"$ 的不动点。由于根据练习 12.3 函数 $"cf"$ 是单调的，第 6 章的 Tarski 不动点定理（第 81 页）立刻告诉我们它有唯一最小不动点，因此约束总是存在唯一最小解。

为了说明为什么我们关心最小解，再次考虑第 174 页的示例程序。它只包含一个变量，所以 $"Var" = {x}$。下面是语义约束的两个不同解：

#tab(table(
  columns: (auto, auto, auto),
  stroke: 0.5pt + luma(180),
  align: (left, center, center),
  inset: 4pt,
  [], [解 1], [解 2],
  [`⟦entry⟧_c`], [`{[]}`], [`{[]}`],
  [`⟦var x⟧_c`], [`{[x ↦ z] | z ∈ Z}`], [`{[x ↦ z] | z ∈ Z}`],
  [`⟦x = 0⟧_c`], [`{[x ↦ 0]}`], [`{[x ↦ 0]}`],
  [`⟦input⟧_c`], [`{[x ↦ z] | z ∈ {0, 2, 4, ...}}`], [`{[x ↦ z] | z ∈ Z}`],
  [`⟦x = x + 2⟧_c`], [`{[x ↦ z] | z ∈ {2, 4, ...}}`], [`{[x ↦ z] | z ∈ Z}`],
  [`⟦exit⟧_c`], [`{[x ↦ z] | z ∈ {0, 2, 4, ...}}`], [`{[x ↦ z] | z ∈ Z}`],
), caption: [示例程序语义约束的两个不同解。])

自然，对这个特定程序，我们希望一个解使得循环中以及出口处的 $x$ 只能是非负偶数，而不是任意整数。

#ex(12.4)[(a) 检查上面两个解确实都是该特定程序约束的解。(b) 再给出另一个解的例子。(c) 论证解 1 是所有解中最小的。]

回忆第 4.1 和 5.1 节的示例程序：

```text
var a,b,c;
a = 42;
b = 87;
if (input) {
    c = a + b;
} else {
    c = a - b;
}
```

对于这个程序，根据收集语义，在紧接赋值 `b = 87` 之后的程序点、紧接赋值 `c = a - b` 之后（`else` 分支末尾）的程序点以及出口处，可能出现以下具体状态集合：

$ ⟦b = 87⟧_c = {[a mapsto 42, b mapsto 87, c mapsto z] | z in ZZ} $
$ ⟦c = a - b⟧_c = {[a mapsto 42, b mapsto 87, c mapsto -45]} $
$ ⟦"exit"⟧_c = {[a mapsto 42, b mapsto 87, c mapsto 129], [a mapsto 42, b mapsto 87, c mapsto -45]} $

#ex(12.5)[检查该程序语义约束的最小不动点确实是这三个程序点的上述集合。]

相比之下，第 5.1 节指定的符号分析对相同程序点计算以下抽象状态：

$ ⟦b = 87⟧ = [a mapsto +, b mapsto +, c mapsto ⊤] $
$ ⟦c = a - b⟧ = [a mapsto +, b mapsto +, c mapsto ⊤] $
$ ⟦"exit"⟧ = [a mapsto +, b mapsto +, c mapsto ⊤] $

在这个特定情况下，用那种分析格选择，分析结果几乎是我们所能期望的最好结果。注意在 `c = a - b` 之后的程序点处 $c$ 的抽象值是 ⊤，尽管具体执行中唯一可能的值是 $-45$。这是保守分析结果的例子。

如上所示，Tarski 不动点定理确保收集语义是良定义的——尽管它一般不可计算。第 4 章（第 47 页）的 Kleene 不动点定理变体不够强，无法确保这一性质，因为格具有无限高度。

#ex(12.6)[证明格 $(cal(P)("ConcreteState"))^n$ 具有无限高度。]

使用 Tarski 不动点定理的另一种选择是利用如下事实：当 $f$ 保持任意非空并时（即对每个非空 $A subset.eq L$ 有 $f(limits(⊔) A) = limits(⊔)_(a in A) f(a)$），Kleene 不动点定理对无限高度格也成立。注意如果 $f$ 保持任意非空并，则它也单调 #footnote[关于只要求单调性的 Kleene 定理变体，见练习 4.32。]。

以上规则定义的收集语义的所有约束都不仅单调，而且保持任意非空并。

#ex(12.7)[证明保持任意非空并的函数是单调的。]

#ex(12.8)[证明如果 $L$ 是完全格（不一定有限高度）且函数 $f : L -> L$ 保持任意非空并，则 $"lfp"(f) = limits(⊔)_(i >= 0) f^i(⊥)$ 是 $f$ 的最小不动点。]

#ex(12.9)[证明以上规则为收集语义定义的约束（包括组合约束函数 $"cf"$）确实保持任意非空并。]

#ex(12.10)[对于熟悉传统操作语义、指称语义或公理语义的读者：为上面考虑的同一 TIP 子集指定语义，但这次使用操作语义、指称语义或公理语义。你的语义与上面指定的语义应在以下意义下等价：对每个程序 $P$、$P$ 中每个程序点 $p$，在 $P$ 的某次执行中可能出现在 $p$ 的具体状态集合对两种语义风格是相同的。然后证明你的语义具有这一性质。（我们在第 12.6 节继续这个话题。）]

为本章后面使用，引入记号 $⟦P⟧_c = "lfp"("cf")$ 和 $⟦P⟧ = "lfp"("af")$，其中给定程序 $P$ 的 $"cf"$ 是语义约束函数，$"af"$ 是分析约束函数。换言之，$⟦P⟧_c$ 表示 $P$ 的语义，$⟦P⟧$ 表示 $P$ 的分析结果。

#heading(level: 2)[抽象与具体化]

为了澄清符号分析例子中具体信息与抽象信息之间的联系，考虑三个不同的抽象函数，它们告诉我们语义格中的每个元素如何由分析格中的元素最精确地描述。这些函数把具体值集合、具体状态集合以及具体状态集合的 $n$ 元组映射到其最精确可能的抽象对应物：

$ alpha_a : cal(P)(ZZ) -> "Sign" $
$ alpha_b : cal(P)("ConcreteState") -> "State" $
$ alpha_c : cal(P)("ConcreteState")^n -> "State"^n $

与以前一样，$cal(P)(ZZ)$ 是按子集排序的整数集合上的幂集格，$"Sign"$ 是第 4.1 节的符号格，我们定义 $"ConcreteState" = "Var" arrow.r.bar ZZ$ 和 $"State" = "Var" -> "Sign"$ 分别如第 12.1 和 4.1 节，$n$ 是 CFG 节点数。这些函数定义如下，以精确捕获前面给出的非正式描述：

$ alpha_a(D) = cases(
  ⊥ & "若" D "为空",
  + & "若" D "非空且只包含正整数",
  - & "若" D "非空且只包含负整数",
  0 & "若" D "非空且只包含整数 0",
  ⊤ & "否则"
) quad "对任意" D in cal(P)(ZZ) $

$ alpha_b(R) = sigma quad "其中" sigma(X) = alpha_a({rho(X) | rho in R, X in "dom"(rho)}) $
$ quad "对任意" R subset.eq "ConcreteState" "和" X in "Var" $

$ alpha_c(R_1, ..., R_n) = (alpha_b(R_1), ..., alpha_b(R_n)) quad "对任意" R_1, ..., R_n subset.eq "ConcreteState" $

抽象函数单调是一个自然条件。直观上，更大的具体值或状态集合不应由格序中更小的抽象元素表示。

#ex(12.11)[论证上面为符号分析定义的三个函数 $alpha_a, alpha_b, alpha_c$ 都是单调的。]

对偶地，我们可以定义*具体化函数*，用具体值、状态以及状态 $n$ 元组来表达分析格元素的含义：

$ gamma_a : "Sign" -> cal(P)(ZZ) $
$ gamma_b : "State" -> cal(P)("ConcreteState") $
$ gamma_c : "State"^n -> cal(P)("ConcreteState")^n $

定义为

$ gamma_a(s) = cases(
  emptyset & "若" s = ⊥,
  {1, 2, 3, ...} & "若" s = +,
  {-1, -2, -3, ...} & "若" s = -,
  {0} & "若" s = 0,
  ZZ & "若" s = ⊤
) quad "对任意" s in "Sign" $

$ gamma_b(sigma) = {rho in "ConcreteState" | rho(X) in gamma_a(sigma(X)) "对所有" X in "dom"(rho)} $
$ quad "对任意" sigma in "State" $

$ gamma_c(sigma_1, ..., sigma_n) = (gamma_b(sigma_1), ..., gamma_b(sigma_n)) $
$ quad "对任意" (sigma_1, ..., sigma_n) in "State"^n $

具体化函数与抽象函数一样自然也是单调的。

#ex(12.12)[论证符号分析例子中的三个函数 $gamma_a, gamma_b, gamma_c$ 都是单调的。]

此外，开发程序分析时自然产生的抽象函数与具体化函数密切相关。如果 $L_1$ 和 $L_2$ 是完全格，$alpha : L_1 -> L_2$ 是抽象函数，$gamma : L_2 -> L_1$ 是具体化函数，那么 $alpha$ 和 $gamma$ 通常具有以下性质：

- $gamma compose alpha$ 是扩张的（意思是 $x ⊑ gamma(alpha(x))$ 对所有 $x in L_1$；见练习 4.18），以及
- $alpha compose gamma$ 是缩减的（意思是 $alpha(gamma(y)) ⊑ y$ 对所有 $y in L_2$）。

单调函数对 $alpha$ 和 $gamma$ 若满足这两个性质，称为*伽罗瓦连接*（Galois connection）。第一个性质的直观含义是抽象可能丢失精度但必须安全。解释第二个性质的一种方式是：抽象函数应总是为语义格中任何元素给出最精确可能的抽象描述。在许多情况下，$alpha compose gamma$ 是恒等函数。这两个性质可以如下图示，以符号分析中的 $alpha_c$ 和 $gamma_c$ 为例：

#fig(canvas({
  import "@preview/cetz:0.3.4": draw
  draw.set-style(mark: (fill: black))
  // 伽罗瓦连接：左图 γ_c∘α_c 是扩张的，右图 α_c∘γ_c 是缩减的
  let oval(cx) = draw.circle((cx, 0), radius: (0.75, 1.25), stroke: 0.6pt)
  let dot(p) = draw.circle(p, radius: 0.06, fill: black, stroke: none)

  // 左对：x ⊑ γ_c(α_c(x))
  let (l0, r0) = (-4.5, -1.9)
  oval(l0); oval(r0)
  draw.content((l0, -1.7), [$(cal(P)("ConcreteState"))^n$], anchor: "north")
  draw.content((r0, -1.7), [$"State"^n$], anchor: "north")
  let x = (l0 - 0.35, -0.55); let x2 = (l0 - 0.35, 0.35); let y = (r0 - 0.15, -0.05)
  draw.line(x, x2, stroke: 0.5pt)
  draw.bezier(x, (r0 - 0.18, -0.12), (l0 + 0.25, -1.25), (r0 - 0.65, -1.15), stroke: 0.5pt, mark: (end: ">"))
  draw.content(((l0 + r0) / 2, -1.05), [$alpha_c$], anchor: "north")
  draw.bezier(y, (l0 - 0.3, 0.42), (r0 - 0.65, 0.95), (l0 + 0.15, 1.05), stroke: 0.5pt, mark: (end: ">"))
  draw.content(((l0 + r0) / 2, 0.9), [$gamma_c$], anchor: "south")
  for p in (x, x2, y) { dot(p) }
  draw.content((l0 - 0.48, -0.55), [$x$], anchor: "east")

  // 右对：α_c(γ_c(y)) ⊑ y
  let (l1, r1) = (1.7, 4.3)
  oval(l1); oval(r1)
  draw.content((l1, -1.7), [$(cal(P)("ConcreteState"))^n$], anchor: "north")
  draw.content((r1, -1.7), [$"State"^n$], anchor: "north")
  let x1 = (l1 - 0.25, 0.05); let y1 = (r1 + 0.15, 0.4); let y2 = (r1 - 0.05, -0.45)
  draw.line(y1, y2, stroke: 0.5pt)
  draw.bezier(y1, (l1 - 0.21, 0.12), (r1 - 0.45, 1.05), (l1 + 0.2, 0.95), stroke: 0.5pt, mark: (end: ">"))
  draw.content(((l1 + r1) / 2, 0.9), [$gamma_c$], anchor: "south")
  draw.bezier(x1, (r1 - 0.09, -0.52), (l1 + 0.5, -1.05), (r1 - 0.55, -1.2), stroke: 0.5pt, mark: (end: ">"))
  draw.content(((l1 + r1) / 2, -0.98), [$alpha_c$], anchor: "north")
  for p in (x1, y1, y2) { dot(p) }
  draw.content((r1 + 0.27, 0.4), [$y$], anchor: "west")
}), caption: [伽罗瓦连接中 α∘γ 与 γ∘α 的性质示意。])

#ex(12.13)[证明符号分析例子中的三对抽象与具体化函数 $(alpha_a, gamma_a)$、$(alpha_b, gamma_b)$ 和 $(alpha_c, gamma_c)$ 都是伽罗瓦连接。（另见练习 12.29。）]

#ex(12.14)[证明对符号分析中的三对抽象与具体化函数，$alpha_a compose gamma_a$、$alpha_b compose gamma_b$ 和 $alpha_c compose gamma_c$ 都等于恒等函数。]

#ex(12.15)[论证当 $alpha : L_1 -> L_2$ 是抽象函数、$gamma : L_2 -> L_1$ 是某个分析的关联具体化函数时，$gamma compose alpha$ 通常不是恒等函数。（提示：考虑符号分析例子中的 $alpha_a$ 和 $gamma_a$。）]

#ex(12.16)[给出一个具有抽象函数 $alpha$ 和具体化函数 $gamma$ 的分析例子，使 $alpha compose gamma$ 不是恒等函数。]

#ex(12.17)[假定 $L_1$ 和 $L_2$ 是完全格，$alpha$ 和 $gamma$ 是函数，$alpha : L_1 -> L_2$，$gamma : L_2 -> L_1$。如果满足以下条件，则称函数对 $alpha$ 和 $gamma$ 是 $L_1$ 与 $L_2$ 之间的*伴随*（adjunction）：

$ forall x in L_1, y in L_2 : alpha(x) ⊑ y <==> x ⊑ gamma(y) $

证明 $alpha$ 和 $gamma$ 构成伽罗瓦连接（即 $alpha$ 和 $gamma$ 单调、$gamma compose alpha$ 扩张、$alpha compose gamma$ 缩减），当且仅当它们是 $L_1$ 与 $L_2$ 之间的伴随。

这个定理对本章后面一些练习有用。]

#ex(12.18)[证明如果 $alpha : L_1 -> L_2$ 和 $gamma : L_2 -> L_1$ 构成两个完全格 $L_1$ 与 $L_2$ 之间的伽罗瓦连接，则 $alpha$ 是完全并同态，即对每个 $A subset.eq L_1$，$alpha(limits(⊔) A) = limits(⊔)_(a in A) alpha(a)$。（提示：见练习 12.17。）]

我们将在第 12.3 节的可靠性论证中使用这个结果。毫不奇怪，对偶性质也成立：当 $alpha$ 和 $gamma$ 构成伽罗瓦连接时，对每个 $B subset.eq L_2$，$gamma$ 满足 $gamma(limits(∩) B) = limits(∩)_(b in B) gamma(b)$。（满足此性质的函数 $gamma$ 称为完全交同态。）

#ex(12.19)[证明如果 $alpha$ 和 $gamma$ 构成伽罗瓦连接，则 $alpha(⊥) = ⊥$ 且 $gamma(⊤) = ⊤$。（提示：见练习 4.9 和 12.18。）]

我们已经论证，伽罗瓦连接性质对任何合理的抽象函数与具体化函数对都是自然的，包括符号分析例子中出现的那些。下面的练习告诉我们，总是只需指定 $alpha$ 或 $gamma$ 之一，如果要求它们共同构成伽罗瓦连接，则另一个就被唯一确定。

#ex(12.20)[证明关于伽罗瓦连接的以下性质：

如果 $L_1$ 和 $L_2$ 是完全格且函数 $alpha : L_1 -> L_2$ 和 $gamma : L_2 -> L_1$ 构成伽罗瓦连接，则 $gamma$ 由 $alpha$ 唯一确定：

$ gamma(y) = limits(⊔) {x in L_1 | alpha(x) ⊑ y} quad "对所有" y in L_2 $

反过来，$alpha$ 由 $gamma$ 唯一确定：

$ alpha(x) = limits(⊓) {y in L_2 | x ⊑ gamma(y)} quad "对所有" x in L_1 $

（提示：见练习 12.17。）]

练习 12.20 的结果意味着，一旦分析设计者指定了收集语义、分析格和约束规则，语义域与分析域之间的关系就可以用抽象函数 $alpha$（或具体化函数 $gamma$）指定，然后关联的具体化函数 $gamma$（或抽象函数 $alpha$）就被唯一确定——只要存在一个使两函数构成伽罗瓦连接。

这引出一个有趣的问题：在什么条件下 $alpha$（或 $gamma$）存在相应的 $gamma$（或 $alpha$）使它们构成伽罗瓦连接？一个答案是练习 12.18 所示性质的反命题也成立，如下面的练习所示。

#ex(12.21)[证明如果 $L_1$ 和 $L_2$ 是完全格且 $alpha : L_1 -> L_2$ 是完全并同态，则存在函数 $gamma : L_2 -> L_1$ 使 $alpha$ 和 $gamma$ 构成伽罗瓦连接。]

对偶性质也成立：如果对每个 $B subset.eq L_2$ 有 $gamma(limits(⊔) B) = limits(⊔)_(b in B) gamma(b)$（即 $gamma$ 是完全交同态），则存在函数 $alpha : L_1 -> L_2$ 使 $alpha$ 和 $gamma$ 构成伽罗瓦连接。

下面的练习表明伽罗瓦连接性质可在设计分析格时用作“合理性检查”。

#ex(12.22)[代替使用第 5.1 节的通常 $"Sign"$ 格，假定我们选择基于这个格设计符号分析：

#fig(canvas({
  import "@preview/cetz:0.3.4": draw
  // 练习 12.22 的四元格：0− 与 0+ 位于 ⊤、⊥ 之间
  let top = (0, 1.65); let bot = (0, 0)
  let l = (-0.85, 0.82); let r = (0.85, 0.82)
  for (a, b) in ((top, l), (top, r), (l, bot), (r, bot)) {
    draw.line(a, b, stroke: 0.5pt)
  }
  for (pos, lab) in ((top, [$⊤$]), (l, [$0-$]), (r, [$0+$]), (bot, [$⊥$])) {
    draw.content(pos, lab, anchor: "center", fill: white, stroke: none, frame: "rect", padding: 0.04)
  }
}), caption: [练习 12.22 所用四元格的格结构。])

其元素含义由这个具体化函数表达：

$ gamma_a(s) = cases(
  emptyset & "若" s = ⊥,
  {0, 1, 2, 3, ...} & "若" s = 0+,
  {0, -1, -2, -3, ...} & "若" s = 0-,
  ZZ & "若" s = ⊤
) $

乍看之下这似乎是一个合理的分析格，但它有些奇怪：我们应如何定义 $"eval"(sigma, 0)$？或者等价地，如何定义 $alpha_a({0})$？我们可以在某种程度上任意选择 $0+$ 或 $0-$。

证明用这种格选择，不存在抽象函数 $alpha_a$ 使 $alpha_a$ 和 $gamma_a$ 构成伽罗瓦连接。]

尽管练习 12.22 的例子缺乏伽罗瓦连接，在这个特定情况下我们仍可以继续基于这个替代格设计符号分析的变体，而不牺牲可靠性或终止性。然而，在缺少伽罗瓦连接性质时，后续各节讨论的许多有用性质可能不成立，分析可能产生潜在令人惊讶的结果。例如，假定我们用练习 12.22 的修改格对下面程序执行控制不敏感符号分析（即忽略分支条件的符号分析），且分析设计者选择了 $alpha_a({0}) = 0-$ 和 $alpha_a({0, 1}) = 0+$。

```text
x = input > 3;
if (!x) {
    output x;
}
```

第一条语句之后，$x$ 的抽象值是 $0+$（因为 `>` 产生 0 或 1），所以在输出语句处 $x$ 的抽象值仍是 $0+$。这意味着分析足够精确，可以断定输出值确定不是负数。现在考虑一种情形：分析设计者希望通过使用第 7 章的方法给分析添加控制灵敏度，以普遍提高分析精度。把分支条件表示为 `assert` 语句后，简单分支条件 `!x` 可由以下规则建模：

$ "assert"(!x): quad ⟦v⟧ = cases(
  sigma[x mapsto alpha_a({0})] & "若" 0 in gamma_a(sigma(x)),
  ⊥ & "否则"
) quad "其中" sigma = "JOIN"(v) $

这条规则可靠地对如下事实建模：只有 $x$ 值为 0 的执行才满足分支条件。然而，经过这一分析变化，输出语句处 $x$ 的抽象值现在是 $0-$，所以分析不再能断定输出值确定不是负数。换言之，尽管添加一种简单形式的控制敏感性表面上使分析更精确，但它对某些程序反而更不精确，这可能违反直觉。

#ex(12.23)[继续练习 12.22：在 $0-$ 和 $0+$ 之下、$⊥$ 之上添加格元素 $0$，且 $gamma_a(0) = {0}$。证明经此修改，存在抽象函数 $alpha_a$ 使 $alpha_a$ 和 $gamma_a$ 构成伽罗瓦连接。]

#ex(12.24)[在区间分析（第 6.1 节）中，我们使用表示具体值集合的域 $cal(P)(ZZ)$ 和表示抽象值的域 $"Interval"$。这两个域之间的抽象函数和具体化函数是什么？它们构成伽罗瓦连接吗？]

对于符号分析（使用普通 $"Sign"$ 格），我们还可以用表示函数 $beta : ZZ -> "Sign"$ 来指定 $ZZ$ 中的具体值与 $"Sign"$ 中的抽象值之间的联系：

$ beta(d) = cases(
  + & "若" d > 0,
  - & "若" d < 0,
  0 & "若" d = 0
) $

抽象函数 $alpha_a$ 于是可以由表示函数诱导：

$ alpha_a(D) = limits(⊔) {beta(d) | d in D} $

#ex(12.25)[证明这个 $alpha_a$ 定义与第 179 页的定义一致。]

直观上，对给定具体值集合，$alpha_a$ 的这种构造选择最精确的抽象元素，它安全地近似每个具体值的表示。通常指定表示函数比指定抽象函数或具体化函数更自然。下面的练习表明，只要可以定义合适的表示函数，这总是可行的。

#ex(12.26)[假定 $beta : V -> L$，其中 $V$ 是集合，$L$ 是完全格。定义 $alpha : cal(P)(V) -> L$ 和 $gamma : L -> cal(P)(V)$ 为 $alpha(D) = limits(⊔) {beta(d) | d in D}$ 和 $gamma(x) = {v in V | beta(v) ⊑ x}$。证明 $alpha$ 和 $gamma$ 构成伽罗瓦连接。]

接下来两个练习表明我们可以用乘积格和映射格构造伽罗瓦连接（见第 4.3 节）。

#ex(12.27)[假定 $L_1, L_2, L'_1, L'_2$ 是完全格，$alpha : L_1 -> L_2$ 和 $gamma : L_2 -> L_1$ 构成伽罗瓦连接，$alpha' : L'_1 -> L'_2$ 和 $gamma' : L'_2 -> L'_1$ 构成伽罗瓦连接。对所有 $x in L_1, x' in L'_1, y in L_2, y' in L'_2$，定义 $alpha'' : L_1 times L'_1 -> L_2 times L'_2$ 和 $gamma'' : L_2 times L'_2 -> L_1 times L'_1$ 为 $alpha''(x, x') = (alpha(x), alpha'(x'))$ 和 $gamma''(y, y') = (gamma(y), gamma'(y'))$。证明 $alpha''$ 和 $gamma''$ 在乘积格 $L_1 times L'_1$ 与 $L_2 times L'_2$ 之间构成伽罗瓦连接。]

#ex(12.28)[假定 $L_1$ 和 $L_2$ 是完全格，$S$ 是集合，$alpha : L_1 -> L_2$ 和 $gamma : L_2 -> L_1$ 构成伽罗瓦连接。对所有 $x : S -> L_1, y : S -> L_2, s in S$，定义 $alpha' : (S -> L_1) -> (S -> L_2)$ 和 $gamma' : (S -> L_2) -> (S -> L_1)$ 为 $alpha'(x)(s) = alpha(x(s))$ 和 $gamma'(y)(s) = gamma(y(s))$。证明 $alpha'$ 和 $gamma'$ 在映射格 $S -> L_1$ 与 $S -> L_2$ 之间构成伽罗瓦连接。]

#ex(12.29)[利用练习 12.27 和 12.28 的结果，给出练习 12.13 的更简单解法。]

#heading(level: 2)[可靠性]

现在我们可以形式地定义分析可靠性的含义。令 $alpha : L_1 -> L_2$ 为抽象函数，其中 $L_1$ 是收集语义的格，$L_2$ 是分析的格。例如，第 12.2 节定义的 $alpha_c : cal(P)("ConcreteState")^n -> "State"^n$ 就是符号分析的这样一个函数。如果以下性质对给定程序 $P$ 成立，则称分析相对于语义和抽象函数是*可靠的*：

$ alpha(⟦P⟧_c) ⊑ ⟦P⟧ $

换言之，可靠性意味着分析结果过近似程序语义的抽象。对于符号分析，该性质可以如下图示：

#fig(image("figures/ch12_soundness1.png", width: 60%), caption: [可靠性：分析结果过近似程序语义的示意。])

对于第 12.1 节考虑的简单 TIP 示例程序，可靠性性质确实满足（这里仅展示紧接 `c = a - b` 语句之后程序点的信息）：

$ alpha_c(dots, ⟦c = a - b⟧_c, dots) = alpha_c(dots, [a mapsto 42, b mapsto 87, c mapsto -45], dots) ⊑ $
$ quad (dots, [a mapsto +, b mapsto +, c mapsto ⊤], dots) = (dots, ⟦c = a - b⟧, dots) $

如果我们用具体化函数而不是抽象函数来指定两个域之间的关系，我们可以对偶地把可靠性定义为分析结果的具体化过近似程序语义：

$ ⟦P⟧_c ⊑ gamma(⟦P⟧) $

对于符号分析，它使用具体化函数 $gamma_c : "State"^n -> cal(P)("ConcreteState")^n$，该性质可以如下图示：

#fig(image("figures/ch12_soundness2.png", width: 60%), caption: [可靠性：分析结果的具体化过近似程序语义的示意。])

#ex(12.30)[证明如果 $alpha$ 和 $gamma$ 构成伽罗瓦连接，则上面陈述的两种可靠性定义是等价的。（提示：见练习 12.17。）]

我们常常使用分析可靠性这个术语而不提及具体程序。如果分析对每个程序都可靠，则称它是可靠的。

在第 12.2 节中，我们建立了语义的具体域与分析抽象域之间的关系。为证明分析可靠，我们还需要把语义约束与分析约束联系起来。下面以符号分析为例概述此类证明涉及的步骤。我们假定域之间的关系用抽象函数指定；如果改用具体化函数，需要建立的性质是对偶的，类似于上面基于具体化函数的可靠性定义。

首先，$"eval"$ 是 $"ceval"$ 的可靠抽象，意思是以下性质对每个表达式 $E$ 和每个具体状态集合 $R subset.eq "ConcreteState"$ 成立：

$ alpha_a("ceval"(R, E)) ⊑ "eval"(alpha_b(R), E) $

#ex(12.31)[证明 $"eval"$ 是 $"ceval"$ 的可靠抽象，按上面定义的意义。（提示：对 TIP 表达式的结构归纳。作为证明的一部分，你需要证明每个抽象运算符是对应具体运算符的可靠抽象，例如加法运算符：$alpha_a({z_1 + z_2 | z_1 in D_1 and z_2 in D_2}) ⊑ alpha_a(D_1) hat(+) alpha_a(D_2)$ 对所有集合 $D_1, D_2 subset.eq ZZ$。）]

函数 $"succ"$ 是 $"csucc"$ 的可靠抽象：

$ "csucc"(R, v) subset.eq "succ"(v) quad "对任意" R subset.eq "ConcreteState" $

而 $"JOIN"$（定义在第 52 页）是 $"CJOIN"$ 的可靠抽象，意思是只要 $"JOIN"$ 和 $"CJOIN"$ 定义中使用的约束变量对所有 $w in "Node"$ 满足 $alpha_b(⟦w⟧_c) ⊑ ⟦w⟧$，就有

$ alpha_b("CJOIN"(v)) ⊑ "JOIN"(v) $

对每个 CFG 节点 $v in "Node"$。

#ex(12.32)[证明 $"succ"$ 是 $"csucc"$ 的可靠抽象，且 $"JOIN"$ 是 $"CJOIN"$ 的可靠抽象，按上面定义的意义。]

令 $"cf"_v : cal(P)("ConcreteState")^n -> cal(P)("ConcreteState")$ 和 $"af"_v : "State"^n -> "State"$ 分别表示每个 CFG 节点 $v$ 的语义约束函数和分析约束函数。例如，如果 $v$ 表示赋值语句 $X = E$，我们有：

$ "cf"_v(⟦v_1⟧_c, ..., ⟦v_n⟧_c) = {rho[X mapsto z] | rho in "CJOIN"(v) and z in "ceval"(rho, E)} $
$ "af"_v(⟦v_1⟧, ..., ⟦v_n⟧) = sigma[X mapsto "eval"(sigma, E)] quad "其中" sigma = "JOIN"(v) $

如果以下性质对所有 $R_1, ..., R_n subset.eq "ConcreteState"$ 成立，则函数 $"af"_v$ 是 $"cf"_v$ 的可靠抽象：

$ alpha_b("cf"_v(R_1, ..., R_n)) ⊑ "af"_v(alpha_b(R_1), ..., alpha_b(R_n)) $

如果考虑整个程序的组合约束函数，

$ "cf"(⟦v_1⟧_c, ..., ⟦v_n⟧_c) = ("cf"_(v_1)(⟦v_1⟧_c, ..., ⟦v_n⟧_c), ..., "cf"_(v_n)(⟦v_1⟧_c, ..., ⟦v_n⟧_c)) $

和

$ "af"(⟦v_1⟧, ..., ⟦v_n⟧) = ("af"_(v_1)(⟦v_1⟧, ..., ⟦v_n⟧), ..., "af"_(v_n)(⟦v_1⟧, ..., ⟦v_n⟧)) $

那么 $"af"$ 是 $"cf"$ 的可靠抽象意味着

$ alpha_c("cf"(R_1, ..., R_n)) ⊑ "af"(alpha_c(R_1, ..., R_n)) $

这可以如下图示：

#fig(canvas({
  import "@preview/cetz:0.3.4": draw
  draw.set-style(mark: (fill: black))
  // 可靠性图示：α_c(cf(R)) ⊑ af(α_c(R))
  let oval(cx) = draw.circle((cx, 0), radius: (1.3, 1.45), stroke: 0.6pt)
  let dot(p) = draw.circle(p, radius: 0.06, fill: black, stroke: none)
  oval(-1.9); oval(1.9)
  draw.content((-1.9, -1.75), [$(cal(P)("ConcreteState"))^n$], anchor: "north")
  draw.content((1.9, -1.75), [$"State"^n$], anchor: "north")

  // 左椭圆：R（下）与 cf(R)（上）；右椭圆：α_c(R)、α_c(cf(R))、af(α_c(R))
  let R = (-1.75, -0.45); let cfR = (-1.95, 0.4)
  let aR = (2.0, -0.65); let acf = (1.8, 0.2); let afR = (2.0, 0.75)

  // cf 边
  draw.bezier(R, (-2.0, 0.34), (-2.45, -0.4), (-2.5, 0.15), stroke: 0.5pt, mark: (end: ">"))
  draw.content((-2.5, -0.05), [$"cf"$], anchor: "east")
  // 两条 α_c 边
  draw.bezier(cfR, (1.72, 0.19), (-0.9, 0.05), (0.75, 0.0), stroke: 0.5pt, mark: (end: ">"))
  draw.content((-0.25, 0.0), [$alpha_c$], anchor: "north")
  draw.bezier(R, (1.93, -0.59), (-0.8, -0.95), (0.8, -1.0), stroke: 0.5pt, mark: (end: ">"))
  draw.content((0.25, -0.92), [$alpha_c$], anchor: "north")
  // af 边与表示序关系的连线
  draw.bezier(aR, (2.0, 0.67), (2.75, -0.3), (2.75, 0.45), stroke: 0.5pt, mark: (end: ">"))
  draw.content((2.66, 0.05), [$"af"$], anchor: "west")
  draw.line(acf, afR, stroke: 0.5pt)
  for p in (R, cfR, aR, acf, afR) { dot(p) }
}), caption: [约束函数可靠性关系的示意。])

#ex(12.33)[对每种 CFG 节点 $v$，证明符号分析约束 $"af"_v$ 是语义约束 $"cf"_v$ 的可靠抽象。（最有趣的情况是 $v$ 为赋值节点。）然后用该结果证明 $"af"$ 是 $"cf"$ 的可靠抽象。]

我们可以如下给出抽象可靠性的—般定义，涵盖上面所有变体。假定 $L_1$ 和 $L'_1$ 是收集语义中使用的格，$L_2$ 和 $L'_2$ 是分析中使用的格。令 $alpha : L_1 -> L_2$ 和 $alpha' : L'_1 -> L'_2$ 是抽象函数，$gamma : L_2 -> L_1$ 和 $gamma' : L'_2 -> L'_1$ 是具体化函数，使 $alpha, gamma, alpha', gamma'$ 构成两个伽罗瓦连接。考虑两个单调函数 $"cg" : L_1 -> L'_1$ 和 $"ag" : L_2 -> L'_2$。如果以下性质成立，我们说 $"ag"$ 是 $"cg"$ 的可靠抽象：

$ alpha' compose "cg" ⊑ "ag" compose alpha $

下面的练习给出另一种基于具体化函数而不是抽象函数的可靠性定义。

#ex(12.34)[证明如果 $alpha, alpha', gamma, gamma'$ 如上构成两个伽罗瓦连接，则 $"ag" compose alpha$ 与 $"cg"$ 满足 $alpha' compose "cg" ⊑ "ag" compose alpha$ 当且仅当 $"cg" compose gamma ⊑ gamma' compose "ag"$。]

作为符号分析的例子，$"eval"$ 是 $"ceval"$ 的可靠抽象意味着 $alpha_a compose "ceval" ⊑ "eval" compose alpha_b$（对固定表达式），可以如下图示：

#fig(image("figures/ch12_eval_sound.png", width: 62%), caption: [表达式求值可靠性关系的示意。])

直观上，当从具体状态集合出发，如果我们先抽象状态再用 $"eval"$ 抽象地求值，得到的抽象值过近似先具体地用 $"ceval"$ 求值再抽象值所得的结果。

有了练习 12.33 的结果，符号分析相对于语义及抽象/具体化函数是可靠的，如下所示。

回忆给定程序 $P$ 的分析结果计算为 $⟦P⟧ = "lfp"("af")$（如果不使用拓宽，我们将在本节后面讨论）。由第 12.1 节的不动点定理，$P$ 的语义类似地由 $⟦P⟧_c = "lfp"("cf")$ 给出。根据可靠性定义，我们因此需要证明 $alpha("lfp"("cf")) ⊑ "lfp"("af")$（如果格之间的联系用抽象函数 $alpha$ 指定）或 $"lfp"("cf") ⊑ gamma("lfp"("af"))$（如果使用具体化函数 $gamma$，参见练习 12.17）。

我们需要的核心结果是以下*可靠性定理*：

#rulebox[
如果 $L_1$ 和 $L_2$ 是带具体化函数 $gamma : L_2 -> L_1$ 的完全格，$"cf" : L_1 -> L_1$ 和 $"af" : L_2 -> L_2$ 单调，且 $"af"$ 相对于 $gamma$ 是 $"cf"$ 的可靠抽象（即 $"cf" compose gamma ⊑ gamma compose "af"$），则 $"lfp"("cf") ⊑ gamma("lfp"("af"))$。
]

把该定理应用于符号分析相当于设置 $L_1 = cal(P)("ConcreteState")^n$，$L_2 = "State"^n$，且 $gamma = gamma_c$。函数 $"cf"$ 和 $"af"$ 分别是被分析程序 $P$ 的语义约束函数和分析约束函数。

得益于 Tarski 不动点定理（见第 81 页），该定理的证明很直接。假定 $L_1, L_2, gamma, "cf", "af"$ 的条件满足。由 Tarski 不动点定理知 $"lfp"("cf")$ 和 $"lfp"("af")$ 良定义。由于 $"lfp"("af")$ 是 $"af"$ 的不动点，有 $"af"("lfp"("af")) = "lfp"("af")$，所以 $gamma("af"("lfp"("af"))) = gamma("lfp"("af"))$。由于 $"af"$ 是 $"cf"$ 的可靠抽象，我们有 $"cf"(gamma("lfp"("af"))) ⊑ gamma("lfp"("af"))$。这意味着 $gamma("lfp"("af")) in {x in L_1 | "cf"(x) ⊑ x}$，所以由 Tarski 不动点定理，$"lfp"("cf") ⊑ gamma("lfp"("af"))$。

总结起来，指定和证明分析可靠性的一般配方包括以下步骤：

1. 指定分析，即分析格（完全格）和约束生成规则，并检查所有分析约束函数是单调的（如我们在第 5.1 节符号分析例子中所做）。
2. 指定收集语义，并检查语义约束函数是单调的（如我们在第 12.1 节符号分析例子中所做）。收集语义必须捕获具体执行的期望方面，使它能形式化分析旨在近似的理想性质。对于符号分析例子，我们设计收集语义使其收集每个程序点的可达状态；其他分析可能需要其他种类的收集语义（见第 12.6 节）。
3. 建立语义格与分析格之间的联系（如我们在第 12.2 节符号分析例子中所做），用抽象函数或具体化函数。或者可以使用表示函数（练习 12.26）并诱导抽象和具体化函数。对于符号分析例子，格分三层定义，引出 $alpha_a, alpha_b, alpha_c$ 和 $gamma_a, gamma_b, gamma_c$ 的定义。通过确保伽罗瓦连接性质成立，借助第 12.2 节的伽罗瓦连接对偶性，用抽象函数还是具体化函数指定这一联系只是偏好问题。（不过注意，可靠性定理并不要求存在伽罗瓦连接，只要求抽象函数和具体化函数单调。）
4. 对所有程序证明分析约束的每个组成部分是对应语义约束组成部分的可靠抽象（相对于具体化函数）（如我们在第 12.31、12.32 和 12.33 节练习中为符号分析例子所做）。
5. 分析可靠性于是由上面的可靠性定理得出。

对于使用拓宽的分析，由练习 6.9 知分析结果总是分析约束最小解的安全近似。这意味着可靠性定理也可用于此类分析。

#ex(12.35)[证明带拓宽的区间分析（第 6.1 节，使用第 86 页的 $nabla$ 定义）相对于第 12.1 节的收集语义是可靠的。]

为现实世界编程语言的现实分析证明可靠性是一项重大工作 [30]。一种务实的轻量替代是*可靠性测试* [3]，即以尽可能高的覆盖率具体运行给定程序若干次，测试所有观察到的运行时事实都被静态分析结果过近似。

#heading(level: 2)[最优性]

假定我们正在开发一个新分析，并已选择了分析格以及为各种编程语言构造生成分析约束的规则。为使分析的可靠性与精度可形式推理，我们还为该编程语言提供了合适的收集语义（如第 12.1 节）以及定义分析格元素含义的抽象/具体化函数（如第 12.2 节）。此外，假定我们已用第 12.3 节的方法证明了分析可靠。现在我们可以问：相对于所选分析格，我们的分析约束是否尽可能精确（同时可靠）？

与上一节一样，令 $alpha : L_1 -> L_2$ 为抽象函数，其中 $L_1$ 是收集语义的格，$L_2$ 是分析的格，使 $alpha$ 和 $gamma$ 构成伽罗瓦连接；并考虑两个函数 $"cf" : L_1 -> L_1$ 和 $"af" : L_2 -> L_2$，它们分别表示给定程序的语义约束和分析约束。如果

$ "af" = alpha compose "cf" compose gamma $

则称 $"af"$ 是 $"cf"$ 的*最优* #footnote[在抽象解释文献中，有时用术语“best”代替“optimal”。] 抽象（也可写作：对所有 $b in L_2$，$"af"(b) = alpha("cf"(gamma(b)))$）。使用符号分析例子中的格和抽象/具体化函数，该性质可以如下图示。

#fig(image("figures/ch12_optimal.png", width: 62%), caption: [最优抽象 af = α∘cf∘γ 的示意。])

（与第 189 页可靠性的图示比较。）要看出 $alpha compose "cf" compose gamma$ 确实是 $"cf"$ 的最精确的、作为可靠抽象的单调函数，假定 $g : L_2 -> L_2$ 是 $"cf"$ 的某个可靠抽象单调函数，即对所有 $a in L_1$ 有 $alpha("cf"(a)) ⊑ g(alpha(a))$。则对所有 $a' in L_2$，$alpha("cf"(gamma(a'))) ⊑ g(alpha(gamma(a'))) ⊑ g(a')$。最后一个不等式成立是因为 $alpha compose gamma$ 是缩减的且 $g$ 单调。因此 $alpha compose "cf" compose gamma ⊑ g$，意味着 $alpha compose "cf" compose gamma$ 是最精确的此类函数。

注意最优性条件告诉我们什么：对给定分析格元素 $y$，我们可以先具体化 $y$，再应用语义函数 $"cf"$，最后抽象，从而获得 $"cf"$ 在当前分析格下可能的最好（即最精确但仍可靠）抽象。遗憾的是，这一观察不会自动给出计算最优抽象的实用算法，但它使我们能推理手工指定分析约束的精度。

上面的最优性定义关注 $"af"$ 和 $"cf"$，但可以如下推广到分析的所有层次。假定 $L_1$ 和 $L'_1$ 是收集语义中使用的格，$L_2$ 和 $L'_2$ 是分析中使用的格。令 $alpha : L_1 -> L_2$ 和 $alpha' : L'_1 -> L'_2$ 是抽象函数，$gamma : L_2 -> L_1$ 和 $gamma' : L'_2 -> L'_1$ 是具体化函数，使 $alpha, gamma, alpha', gamma'$ 构成两个伽罗瓦连接。考虑两个函数 $"cg" : L_1 -> L'_1$ 和 $"ag" : L_2 -> L'_2$。如果以下性质成立，我们说 $"ag"$ 是 $"cg"$ 的最优抽象：

$ "ag" = alpha' compose "cg" compose gamma $

让我们看符号分析中的一些例子。首先，容易看出我们对抽象乘法的定义 $hat(*) $（第 53 页）是具体乘法（记作“·”）的最优抽象：

$ s_1 hat(*) s_2 = alpha_a(gamma_a(s_1) dot gamma_a(s_2)) $

对任意 $s_1, s_2 in "Sign"$，其中我们重载 $dot$ 运算符使其作用于整数集合：对任意 $D_1, D_2 subset.eq ZZ$，$D_1 dot D_2 = {z_1 dot z_2 | z_1 in D_1 and z_2 in D_2}$。

#ex(12.36)[证明第 5.1 节定义的所有抽象运算符（$hat(+), hat(-), hat(>)$ 等）都是其具体对应物的最优抽象。（本练习可看作练习 5.4 的形式化版本。）]

尽管有上一练习的结果，第 5.1 节的 $"eval"$ 函数并不是 $"ceval"$ 的最优抽象。这里有一个简单反例：令 $sigma in "State"$ 使 $sigma(x) = ⊤$，并考虑 TIP 表达式 `x - x`。我们有

$ "eval"(sigma, x - x) = ⊤ $

而

$ alpha_a("ceval"(gamma_b(sigma), x - x)) = 0 $

（这本质上与练习 5.9 中的观察相同，但这次表述更形式化。）有趣的是，用最优抽象归纳地、组合地定义 $"eval"$ 函数并不会使该函数本身最优。

#ex(12.37)[假定我们只处理归一化的 TIP 程序（如练习 2.2）。给出符号分析中 $"eval"$ 的一个可计算的替代定义（即对任意抽象状态 $sigma$ 和归一化 TIP 表达式 $E$ 计算 $"eval"(sigma, E)$ 的算法），使 $"eval"$ 是 $"ceval"$ 的最优抽象。]

#ex(12.38)[是否可能在不需要归一化假设的情况下求解练习 12.37？]

回忆第 6 章（第 80 页）区间分析中抽象运算符的定义：

$ hat("op")([l_1, h_1], [l_2, h_2]) = [min_(x in [l_1, h_1], y in [l_2, h_2]) x op y, max_(x in [l_1, h_1], y in [l_2, h_2]) x op y] $

其中 $[l_1, h_1], [l_2, h_2] in "Interval"$。注意按构造这就是最优抽象。如练习 6.2 所指出的，它不能直接实现，因此实践中可能更倾向于非最优（但仍可靠）的替代。

#ex(12.39)[区间分析（第 6.1 节）中使用的其他抽象哪些是最优的？]

为了能推理例如活跃变量分析或到达定值分析中使用的抽象的最优性，我们首先需要一种适合这些分析的收集语义风格，我们在第 12.6 节再回到这一点。

#heading(level: 2)[完备性]

与逻辑中通常一样，可靠性的对偶是*完备性*。在第 12.3 节中，我们把分析对程序 $P$ 的可靠性定义为性质 $alpha(⟦P⟧_c) ⊑ ⟦P⟧$。因此自然地把分析对 $P$ 的完备性定义为以下性质成立：

$ ⟦P⟧ ⊑ alpha(⟦P⟧_c) $

如果分析对所有程序都完备，则称它是完备的。如果分析对 $P$ 既可靠又完备，我们有 $alpha(⟦P⟧_c) = ⟦P⟧$ #footnote[抽象解释文献常常用“完备”表示我们所说的“可靠且完备”，因为它在可靠分析的假设下工作。]。

在第 12.4 节中我们研究了抽象最优性的概念，动机是希望相对于所选分析格把分析约束定义得尽可能精确。我们同样可以问：程序 $P$ 的分析结果 $⟦P⟧$ 对当前使用的分析格是否尽可能精确？更形式化地说，问题是 $alpha(⟦P⟧_c) = ⟦P⟧$ 是否成立；换言之，该性质与分析对 $P$ 既可靠又完备重合。

即使我们设法解决练习 12.37 并获得符号分析中 $"eval"$ 的最优定义，分析也不是对所有（归一化）程序都可靠且完备，如下面的反例所示：

```text
x = input;
y = x;
z = x - y;
```

令 $sigma$ 表示语句 `y = x` 之后的抽象状态，使 $sigma(x) = sigma(y) = ⊤$。对单条语句 `z = x - y` 语义的任何可靠抽象都会产生一个把 $z$ 映射到 ⊤ 的抽象状态，但答案 0 会更精确，且对最终程序点的分析结果仍然可靠。直观上，分析不知道 $x$ 和 $y$ 之间的相关性。

对这个特定示例程序，我们原则上可以通过改变约束生成规则来识别由语句 `y = x` 后跟 `z = x - y` 组成的特殊模式，从而提高分析精度。但与其采用这种获取精度的特设方法，关系分析（见第 7 章）通常是更可行的解。

在第 12.3 节我们观察到（练习 12.30）分析可靠性可以等价地定义为性质 $⟦P⟧_c ⊑ gamma(⟦P⟧)$。然而，类似的等价对完备性不成立，如下面两个练习所示。

#ex(12.40)[由练习 12.17 知，如果 $alpha$ 和 $gamma$ 构成伽罗瓦连接，则对所有 $x, y$ 有 $alpha(x) ⊑ y <==> x ⊑ gamma(y)$。证明其反性质不成立（通过给出反例），即 $alpha(x) ⊒ y <==> x ⊒ gamma(y)$ 不一定成立。（提示：考虑符号分析中的 $alpha_a$ 和 $gamma_a$。）]

#ex(12.41)[给出一个程序 $P$ 的例子，使对符号分析有 $⟦P⟧ ⊑ alpha(⟦P⟧_c)$ 但 $gamma(⟦P⟧) ⊑ ⟦P⟧_c$ 不成立。] // fix below

因此，$⟦P⟧_c = gamma(⟦P⟧)$ 是比 $alpha(⟦P⟧_c) = ⟦P⟧$ （强得多）的性质。如果满足 $⟦P⟧_c = gamma(⟦P⟧)$，分析精确捕获了 $P$ 的语义而没有任何近似；我们说分析对 $P$ 是*精确的*。每个非平凡抽象都会丢失信息，因此没有有趣的分析对所有程序都精确 #footnote[这些观察表明，我们原则上可以选择用具体化函数 $gamma$ 而不是抽象函数 $alpha$ 来定义完备性概念，但那会用处小得多。]。（不过该性质可能对某些程序成立。）

#ex(12.42)[(a) 解释为什么符号分析对这个程序既完备又精确：

```text
var x;
x = 0;
```

(b) 解释为什么符号分析对这个程序完备但不精确：

```text
var x;
x = 1;
```]

建立了分析完备性概念（以及不那么有趣的精确性概念）之后，我们继续定义分析中使用的各个抽象的完备性概念，以理解不精确可能来自哪里。

如前面几节，假定 $L_1$ 和 $L'_1$ 是收集语义中使用的格，$L_2$ 和 $L'_2$ 是分析中使用的格。令 $alpha : L_1 -> L_2$ 和 $alpha' : L'_1 -> L'_2$ 是抽象函数，$gamma : L_2 -> L_1$ 和 $gamma' : L'_2 -> L'_1$ 是具体化函数，使 $alpha, gamma, alpha', gamma'$ 构成两个伽罗瓦连接。考虑两个函数 $"cg" : L_1 -> L'_1$ 和 $"ag" : L_2 -> L'_2$。如果以下性质成立，我们说 $"ag"$ 是 $"cg"$ 的*完备抽象*：

$ "ag" compose alpha ⊑ alpha' compose "cg" $

（与第 189 页抽象可靠性定义比较。）

再次以符号分析为例。第 12.4 节看到抽象乘法是最优的。事实上它也是完备的：

$ alpha_a(D_1) hat(*) alpha_a(D_2) ⊑ alpha_a(D_1 dot D_2) $

对任意 $D_1, D_2 subset.eq ZZ$。这告诉我们，也许令人惊讶的是，分析在乘法处从不丢失任何精度。

对于抽象加法，情况不同，如下面的练习所示。

#ex(12.43)[符号分析中的抽象加法不完备。给出两个集合 $D_1, D_2 subset.eq ZZ$ 的例子，使 $alpha_a(D_1) hat(+) alpha_a(D_2) ⊑.not alpha_a(D_1 + D_2)$。（这里我们重载 $+$ 运算符使其作用于整数集合，像之前对乘法所做的那样。）

是否可能改变抽象加法的定义，使其可靠且完备（不改变分析格）？]

#ex(12.44)[对于 $-, \/, >, ==$ 中哪些运算符，符号分析是完备的？`input` 呢？]

注意只要 $L_1$ 与 $L_2$ 之间存在伽罗瓦连接，分析格 $L_2$ 中的最小上界总是相应收集语义格 $L_1$ 中最小上界的可靠且完备抽象：

$ alpha(limits(⊔) A) = limits(⊔)_(a in A) alpha(a) quad "其中" A subset.eq L_1 $

（该结果直接来自练习 12.18。）直观上，这也许令人惊讶地意味着，合并抽象信息（例如 `if` 语句之后分支汇合时）从不应对精度损失负责。

#ex(12.45)[在符号分析中，给定 $E$ 是 $"eval"$ 完备的表达式，赋值的分析约束函数 $"af"_(X=E)$ 是否是对应语义约束函数 $"cf"_(X=E)$ 的完备抽象？]

对于可靠的抽象，完备性蕴含最优性（但反过来不成立，参见练习 12.36 和 12.43）：

#ex(12.46)[证明如果 $"ag"$ 相对于 $"cg"$ 可靠且完备，则它也是最优的。]

我们在第 12.4 节看到，对任何伽罗瓦连接，每个具体运算都存在最优（尽管常常不可计算）抽象。可靠性和完备性则不然，如下面的练习所示。

#ex(12.47)[证明给定具体运算 $"cg"$ 存在可靠且完备的抽象 $"ag"$，当且仅当 $"cg"$ 的最优抽象可靠且完备。（我们已经看到最优但不完备的抽象的例子，因此该结果意味着可靠且完备的抽象并不总是存在。）]

下面的练习提供“可靠性与完备性定理”，它是第 190 页可靠性定理的变体。

#ex(12.48)[证明如果 $"af"$ 相对于 $"cf"$ 可靠且完备，则 $alpha(⟦P⟧_c) = ⟦P⟧$，其中 $"cf"$ 是给定程序 $P$ 的语义约束函数，$"af"$ 是分析约束函数，$alpha$ 是抽象函数。]

该定理依赖如下事实：与最优抽象不同，可靠且完备抽象对复合封闭，如下面的练习所示。

#ex(12.49)[(a) 证明如果 $"af"$ 相对于 $"cf"$ 可靠且完备，则 $"af" compose "af"$ 相对于 $"cf" compose "cf"$ 可靠且完备。（提示：见你对练习 12.48 的解答。）

(b) 证明下面陈述一般不成立：如果 $"af"$ 是 $"cf"$ 的最优抽象，则 $"af" compose "af"$ 是 $"cf" compose "cf"$ 的最优抽象。（提示：考虑第 195 页的示例程序。）]

由于由不动点定理 $⟦P⟧ = limits(⊔)_(i >= 0) "af"^i(⊥)$，这个结果 (b) 表明即使给定程序 $P$ 的分析约束 $"af"$ 是可能最精确的（相对于所选分析格），分析结果 $⟦P⟧$ 也可能不是可能最精确的（能在分析格中表达的）。相比之下，(a) 是练习 12.48 中可靠性与完备性定理证明的中心性质。

#ex(12.50)[区间分析（第 6.1 节）中使用的抽象哪些是完备的？特别是抽象加法完备吗？]

不完备的抽象可能在某些情形下完备；例如，符号分析中的抽象加法一般不完备（练习 12.43），但在例如两个参数都是正值的情形下完备。因此，尽管很少有分析对所有程序可靠且完备，许多分析对某些程序或程序片段可靠且完备。

#ex(12.51)[证明符号分析中的抽象加法在两个参数都是正值时完备。即证明对所有 $D_1, D_2 subset.eq {1, 2, 3, ...}$ 有 $alpha_a(D_1) hat(+) alpha_a(D_2) ⊑ alpha_a(D_1 + D_2)$。]

我们的简单符号分析完备且给出非平凡分析结果的程序并不多，因此为了演示这些观察如何有用，让我们修改分析，使用下面稍微不同的格代替第 5.1 节的普通 $"Sign"$ 格。

#fig(canvas({
  import "@preview/cetz:0.3.4": draw
  // 修改后的符号格：⊤ > 0−, 0+ > 0 > ⊥
  let top = (0, 2.05); let bot = (0, 0)
  let l = (-0.85, 1.35); let r = (0.85, 1.35); let mid = (0, 0.72)
  for (a, b) in ((top, l), (top, r), (l, mid), (r, mid), (mid, bot)) {
    draw.line(a, b, stroke: 0.5pt)
  }
  for (pos, lab) in ((top, [$⊤$]), (l, [$0-$]), (r, [$0+$]), (mid, [$0$]), (bot, [$⊥$])) {
    draw.content(pos, lab, anchor: "center", fill: white, stroke: none, frame: "rect", padding: 0.04)
  }
}), caption: [修改后的符号抽象域格结构。])

元素含义由这个具体化函数 $gamma_a$ 表达：

$ gamma_a(s) = cases(
  emptyset & "若" s = ⊥,
  {0} & "若" s = 0,
  {0, 1, 2, 3, ...} & "若" s = 0+,
  {0, -1, -2, -3, ...} & "若" s = 0-,
  ZZ & "若" s = ⊤
) $

由练习 12.23 知存在抽象函数 $alpha_a$ 使 $alpha_a$ 和 $gamma_a$ 构成伽罗瓦连接。

#ex(12.52)[为形如 $t * t$（$t$ 是任意程序变量）的表达式给出最优的 $"eval"$ 定义（回忆练习 12.37）。]

其余抽象运算符可以类似定义，$"eval"$ 函数的其他部分以及其他分析约束可以复用自普通符号分析。

修改后的符号分析对下面这个小程序得出结论 `output` 为 $0+$：

```text
x1 = input;
x2 = input;
y1 = x1 * x1;
y2 = x2 * x2;
output y1 + y2;
```

#ex(12.53)[解释为什么修改后的符号分析对这个程序可靠且完备。]

假定分析被构建为：如果被分析程序对某个输入的输出是负值，就发出警报。在这种情况下，它不会为该程序发出警报，而由于我们知道分析可靠（过近似程序的所有可能行为），这必定是正确的。现在假定分析被构建为：如果被分析程序对某个输入的输出是正值，就发出警报。在这种情况下，它确实发出警报，而由于我们知道分析对这个程序完备（虽然并非对所有程序），这同样是正确的结果——必定存在程序的一次执行输出正值；我们可以相信该警报不是误报。

#ex(12.54)[设计一个对第 195 页三行程序可靠且完备的关系符号分析。]

练习 12.50 和 12.54 可能让人以为提高分析精度通常会使分析对更多程序完备，但事实并非如此：使用单元素分析格的平凡分析对所有程序可靠且完备，但它显然无用，因为其抽象丢弃了被分析程序的所有信息。

关于完备性概念的进一步讨论，见 Giacobazzi 等人的工作 [22, 21]。

#heading(level: 2)[轨迹语义]

第 12.1 节介绍的 TIP 语义称为*可达状态收集语义*，因为对每个程序点它收集程序执行对某个输入到达该点时可能的状态集合。如我们所见，这精确捕获了 TIP 程序的含义，使我们能证明例如符号分析的可靠性。然而，对其他分析，可达状态收集语义不够，因为它没有捕获关于 TIP 程序如何执行的所有信息。一个平凡的例子是程序

```text
main(x) {
    return x;
}
```

可达状态收集语义只会告诉我们函数入口处状态集合和函数出口处状态集合都是 ${[x mapsto z] | z in ZZ}$，但它没有告诉我们返回值总是与输入值相同。换言之，可达状态收集语义不提供关于一个程序点处的状态如何与其他程序点处状态相关联的信息。为捕获 TIP 程序执行的这些方面，我们可以改用*轨迹语义*，它把 TIP 程序的含义表达为程序运行时可能出现的轨迹集合。*轨迹*是由程序点（表示为 CFG 节点）与状态的二元组组成的有限序列 #footnote[对集合 $X$，Kleene 星运算 $X^*$ 表示由 $X$ 中元素组成的有限序列集合，包括空序列。]：

$ "Trace" = ("Node" times "ConcreteState")^* $

我们首先把单个 CFG 节点的语义定义为从具体状态到具体状态集合的函数（作为第 5.10 节传递函数的具体对应物）：$"ct"_v : "ConcreteState" -> cal(P)("ConcreteState")$。

对于赋值节点，$"ct"_v$ 可如下定义：

$ "ct"_(X=E)(rho) = {rho[X mapsto z] | z in "ceval"(rho, E)} $

变量声明节点的语义可以类似定义。所有其他种类节点不改变状态：

$ "ct"_v(rho) = {rho} $

程序 $P$ 的轨迹语义是有限轨迹集合，写作 $⟨ P ⟩ in cal(P)("Trace")$。我们可以把 $⟨ P ⟩$ 定义为从程序入口开始、每一步按 CFG 进行的有限轨迹集合。（我们不要求轨迹到达程序出口。）更形式化地，若 `main` 有参数 $x_1, ..., x_n$，我们把 $⟨ P ⟩$ 定义为以下两条约束的最小解（类似于前面定义 $⟦P⟧$ 和 $⟦P⟧_c$）：

$ ("entry", [x_1 mapsto z_1, ..., x_n mapsto z_n]) in ⟨ P ⟩ quad "对所有" z_1, ..., z_n in ZZ $

$ pi dot (v, rho) in ⟨ P ⟩ and v' in "csucc"(rho, v) and rho' in "ct"_(v')(rho) ==> pi dot (v, rho) dot (v', rho') in ⟨ P ⟩ $

第一条约束说程序入口点在给 `main` 参数赋任意整数值的每个初始状态中都可达。第二条约束说如果程序有一条轨迹结束于状态 $rho$ 中的节点 $v$，使得 $v'$ 是可能后继节点且 $rho'$ 是从状态 $rho$ 执行 $v'$ 可能得到的状态，那么扩展了额外二元组 $(v', rho')$ 的轨迹也是可能的。

作为例子，如果 $P$ 是上面的平凡程序，我们有

```text
⟨[P]⟩ = {(entry, [x ↦ 0]) · (return x, [x ↦ 0]) · (exit, [x ↦ 0]),
         (entry, [x ↦ 1]) · (return x, [x ↦ 1]) · (exit, [x ↦ 1]),
         ...}
```

它包含这样的信息：在任何执行中，入口和出口处 $x$ 的值相同。

#ex(12.55)[描述第 174 页程序的轨迹语义。]

#ex(12.56)[解释为什么把轨迹语义定义为约束的最小解是有意义的。（提示：见第 177 页对可达状态收集语义的讨论。）]

有趣的是，可达状态收集语义与轨迹语义之间的关系可以表达为由抽象函数

$ alpha_t : cal(P)("Trace") -> cal(P)("ConcreteState")^n $

诱导的伽罗瓦连接，定义为

$ alpha_t(T) = (R_1, ..., R_n) quad "其中" R_i = {rho | dots dot (v_i, rho) dot dots in T} "对每个" i = 1, ..., n $

直观上，给定轨迹集合，$alpha_t$ 简单地提取每个 CFG 节点的可达状态集合。

集合 $cal(P)("Trace")$ 构成幂集格，$alpha_t$ 是完全并同态，所以由练习 12.21 知存在具体化函数 $gamma_t$ 使 $alpha_t$ 和 $gamma_t$ 构成伽罗瓦连接。

#ex(12.57)[证明 $alpha_t$（如上定义）确实是完全并同态。]

这个伽罗瓦连接的存在表明，可达状态收集语义的域在某种意义上是对轨迹语义域的抽象。

下面的练习表明伽罗瓦连接的复合产生新的伽罗瓦连接。

#ex(12.58)[令 $alpha_1 : L_1 -> L_2$、$gamma_1 : L_2 -> L_1$、$alpha_2 : L_2 -> L_3$ 和 $gamma_2 : L_3 -> L_2$。假定 $(alpha_1, gamma_1)$ 和 $(alpha_2, gamma_2)$ 都是伽罗瓦连接。证明 $(alpha_2 compose alpha_1, gamma_1 compose gamma_2)$ 也是伽罗瓦连接。]

在第 12.2 节中，我们建立了可达状态收集语义域 $cal(P)("ConcreteState")^n$ 与符号分析域 $"State"^n$ 之间的伽罗瓦连接，现在也建立了轨迹语义域 $cal(P)("Trace")$ 与域 $cal(P)("ConcreteState")^n$ 之间的伽罗瓦连接。应用练习 12.58 的结果便得到 $cal(P)("Trace")$ 与 $"State"^n$ 之间的伽罗瓦连接，可以如下图示：

#fig(canvas({
  import "@preview/cetz:0.3.4": draw
  draw.set-style(mark: (fill: black))
  // 轨迹语义、具体状态收集语义与抽象状态域之间的复合伽罗瓦连接
  let oval(cx) = draw.circle((cx, 0), radius: (0.95, 1.6), stroke: 0.6pt)
  let dot(p) = draw.circle(p, radius: 0.06, fill: black, stroke: none)
  let (x0, x1, x2) = (-3.6, 0, 3.6)
  oval(x0); oval(x1); oval(x2)
  draw.content((x0, -2.05), [$cal(P)("Trace")$], anchor: "north")
  draw.content((x1, -2.05), [$(cal(P)("ConcreteState"))^n$], anchor: "north")
  draw.content((x2, -2.05), [$"State"^n$], anchor: "north")

  let lu = (-3.8, 0.85); let ll = (-3.5, -0.55)
  let mu = (-0.1, 0.85); let ml = (-0.1, -0.55)
  let ru = (3.75, 0.85); let rl = (3.75, -0.55)
  // 相邻的 γ 与 α 边
  draw.bezier(mu, (-3.70, 0.83), (-1.2, 0.62), (-2.6, 0.62), stroke: 0.5pt, mark: (end: ">"))
  draw.content((-1.95, 0.58), [$gamma_t$], anchor: "north")
  draw.bezier(ru, (-0.20, 0.83), (2.55, 0.62), (1.1, 0.62), stroke: 0.5pt, mark: (end: ">"))
  draw.content((1.85, 0.58), [$gamma_c$], anchor: "north")
  draw.bezier(ll, (-0.20, -0.53), (-2.55, -0.32), (-1.1, -0.32), stroke: 0.5pt, mark: (end: ">"))
  draw.content((-1.8, -0.30), [$alpha_t$], anchor: "south")
  draw.bezier(ml, (3.65, -0.53), (1.1, -0.32), (2.55, -0.32), stroke: 0.5pt, mark: (end: ">"))
  draw.content((1.85, -0.30), [$alpha_c$], anchor: "south")
  // 复合边：上方 γ_t∘γ_c，下方 α_c∘α_t
  draw.bezier(ru, (-3.74, 0.93), (2.7, 2.3), (-2.7, 2.3), stroke: 0.5pt, mark: (end: ">"))
  draw.content((1.3, 2.02), [$gamma_t compose gamma_c$], anchor: "south")
  draw.bezier(ll, (3.69, -0.63), (-2.6, -1.8), (2.7, -1.8), stroke: 0.5pt, mark: (end: ">"))
  draw.content((-1.5, -1.53), [$alpha_c compose alpha_t$], anchor: "north")
  for p in (lu, ll, mu, ml, ru, rl) { dot(p) }
}), caption: [轨迹语义、收集语义与抽象状态域之间的复合伽罗瓦连接。])

#ex(12.59)[证明可达状态收集语义相对于轨迹语义是可靠的。（尽管收集语义不是可计算的分析，我们仍可以应用可靠性概念和第 12.3 节的证明技术。）]

为演示轨迹语义的用途，让我们考虑如何证明第 5.7 节到达定值分析的可靠性。回忆赋值 $X = E$（称为 $X$ 的一个*定值*）到达程序点 $v$，如果在程序的某次执行中到达了 $v$，并且 $X$ 最后被赋值的正是该赋值。

首先，我们更形式化地定义给定程序点的到达定值集合的含义。我们通过先定义一个*插桩轨迹语义*来做这件事，它在轨迹信息中增加从变量到最后赋值位置的映射：

$ "TraceRD" = ("Node" times "ConcreteState" times "ReachingDef")^* $
$ "ReachingDef" = "Var" arrow.r.bar "Node" $

这里，我们给轨迹的每个元素添加了第三个分量：从变量到 CFG 节点的映射。类似前面定义普通轨迹语义 $⟨ P ⟩$，定义 $⟨ P ⟩_("RD")$ 为以下两条约束的最小解，但捕获到达定值信息：

$ ("entry", [x_1 mapsto z_1, ..., x_n mapsto z_n], [thin]) in ⟨ P ⟩_("RD") quad "对所有" z_1, ..., z_n in ZZ $

$ pi dot (v, rho, delta) in ⟨ P ⟩_("RD") and v' in "csucc"(rho, v) and rho' in "ct"_(v')(rho) ==> $
$ quad pi dot (v, rho, delta) dot (v', rho', delta') in ⟨ P ⟩_("RD") $

其中

$ delta' = cases(
  delta[X mapsto v'] & "若" v' "是赋值" X = E,
  delta & "否则"
) $

在轨迹的每个元素中，前两个分量与以前完全一样。第三个分量中的到达定值映射初始为空，每当遇到赋值时更新。

我们还定义抽象函数 $alpha_("RD") : cal(P)("TraceRD") -> (cal(P)("Node"))^n$，它从给定含 $n$ 个程序点的程序的插桩轨迹集合中提取语义上的到达定值集合：

$ alpha_("RD")(T) = (R_1, ..., R_n) quad "其中" R_i = {w | dots dot (v_i, rho, delta) dot dots in T "且对某" rho, delta, X "有" delta(X) = w} $

对 $i = 1, ..., n$。直观上，当执行在程序点 $v_i$ 时，$delta$ 函数包含到达 $v_i$ 的定值。

现在我们可以形式地陈述到达定值分析对程序 $P$ 可靠意味着什么：

$ alpha_("RD")(⟨ P ⟩_("RD")) ⊑ ⟦P⟧_("RD") $

其中 $⟦P⟧_("RD")$ 表示 $P$ 的到达定值分析结果。

#ex(12.60)[对 $P$ 为第 5.7 节的示例程序，描述 $⟨ P ⟩_("RD")$ 和 $⟦P⟧_("RD")$。]

#ex(12.61)[用这个插桩轨迹语义，使用第 12.3 节的方法证明第 5.7 节到达定值分析是可靠的。]

对其他分析进行推理通常需要其他形式的插桩语义来捕获感兴趣的语义性质。

#ex(12.62)[使用第 12.3 节的方法和适当的插桩轨迹语义，证明第 5.5 节可用表达式分析是可靠的。（这比练习 12.61 更棘手，因为可用表达式分析是“must”分析！）]

#ex(12.63)[使用第 12.3 节的方法和适当的插桩轨迹语义，证明第 5.4 节活跃变量分析是可靠的。作为其中一部分，你需要指定合适的收集语义来形式化捕获变量活跃的含义（见第 5.4 节的非正式定义）。（这比练习 12.61 更棘手，因为活跃变量分析是“后向”分析！）]

#ex(12.64)[对前面各章分析中使用的某些抽象（例如活跃变量分析或到达定值分析），研究它们是否最优和/或完备。]

#ex(12.65)[考虑上面为到达定值定义的插桩轨迹语义 $⟨ P ⟩_("RD")$。定义抽象函数

$ alpha : cal(P)("TraceRD") -> cal(P)("Trace") $

从插桩轨迹中移除到达定值分量。证明 $alpha$ 在 $cal(P)("TraceRD")$ 与 $cal(P)("Trace")$ 之间诱导伽罗瓦连接，且 $alpha(⟨ P ⟩_("RD")) = ⟨ P ⟩$。]
