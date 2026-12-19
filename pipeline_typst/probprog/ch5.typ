#import "template.typ": *

= 第 5 章 一种带递归的概率语言

在前三章中，我们介绍了一阶概率编程语言，并描述了基于图和基于求值的推断方法。FOPPL
的决定性特征在于，它受到了适当的限制，从而确保任何由程序表示的模型中都只能包含有限个随机变量。

本章将放宽这一限制，引入一种高阶概率编程语言（HOPPL）。该语言支持高阶过程和一般递归等编程语言特性。

HOPPL
程序可以表示包含无界多个随机变量的模型。这直接排除了基于图的求值策略，因为无限图无法在容量有限的计算机上表示。不过，事实证明，只要在任何特定时刻只考虑有限个随机变量，基于求值的推断策略仍然可以发挥作用，这正是下一章将要讨论的内容。

在 FOPPL 中，我们通过对语言施加若干限制，确保程序能够被编译为有限图：

- #raw("defn") 形式不允许递归；

- 函数不是一等对象，这意味着无法编写以函数作为参数的高阶函数；

- #raw("loop") 形式的第一个参数，即循环深度，必须是常量，因为 #raw("loop")
  是在编译时展开为嵌套 let 表达式的语法糖。

假设我们希望移除最后一项限制，并且希望能够根据程序变量的运行时值所确定的范围进行循环。

这意味着循环构造不能再是语法糖，而必须是一个以循环上界作为参数的函数，并在这个动态确定的上界内重复执行循环体。

如果我们想实现一个支持动态循环次数的循环函数，可以采用如下方式：

#plaincode[
```clojure
(defn loop-helper [i c v f a₁ … aₙ]
  (if (= i c)
      v
      (let [v' (f i v a₁ … aₙ)]
         (loop-helper (+ i 1) c v' f a₁ … aₙ))))
(defn loop [c v f a₁ … aₙ]
  (loop-helper 0 c v f a₁ … aₙ)).
```
]

为了实现这个函数，我们必须允许 #raw("defn") 形式进行递归调用，这与 FOPPL
的限制相比是一个重大改变。这样一来，我们就能够编写循环上界在运行时而非编译时确定的程序，而大多数程序员在编写任何程序时都期望能够使用这一特性。

然而，一旦 loop 成为以运行时值作为上界的函数，我们就可以编写如下程序：

#plaincode[
```clojure
(defn flip-and-sum [i v]
  (+ v (sample (bernoulli 0.5))))
(let [c (sample (poisson 1))]
  (loop c 0 flip-and-sum)).
```
]

这个程序表示公平硬币抛掷结果之和的分布，其中抛掷次数服从泊松分布。它是能够具体说明何谓"表示无限多个随机变量的程序"的最短程序之一。尽管这个程序并不特别实用，但我们很快就会展示编写这类程序的许多实际理由。

如果在这里尝试采用 FOPPL 的循环去糖方法，就需要针对 $c$
可能取到的所有常量值对该循环进行去糖。由于泊松分布的支撑集在上方无界，因此需要无限期地进行循环去糖，从而在展开后的表达式中产生无限多个随机变量（即伯努利抽样）。相应的图模型将包含无限多个节点，这意味着该模型已无法再被编译为图。

随机变量数量的无界性是核心问题。当使用随机递归时，这个问题会自然出现，而随机递归是实现某些随机变量的一种常见方式。考虑下面的例子：

#plaincode[
```clojure
(defn geometric-helper [n dist]
  (if (sample dist)
       n
       (geometric-helper (+ n 1))))
(defn geometric [p]
 (let [dist (flip p)]
    (geometric-helper 0 dist))).
```
]

这是一个广为人知的几何分布随机变量采样器。尽管概率编程语言肯定会提供几何分布的原语（例如在
FOPPL
中），但这个例子的重点在于说明：引入随机递归后，会随之出现对无限多个随机变量的使用。

值得注意的是，在这里，这一次特定计算可能永远不会终止，因为在递归的每个阶段，#raw("(sample dist)")
都可能以概率 #raw("p") 返回
#raw("false")。利用引用透明性，可以尝试将上面的辅助函数内联为

#plaincode[
```clojure
(defn geometric [p]
 (let [dist (flip p)]
    (if (sample dist)
      0
      (if (sample dist)
        1
        (if (sample dist)
          2
          ⋮
            (if (sample dist)
               ∞
               (geometric-helper (+ ∞ 1))))))))
```
]

但这样做的困难很快就会显现出来。由于没有确定性的循环上界，内联过程无法终止，这表明所表示的模型包含无限多个随机变量。任何要求对
if
语句进行及早求值的推断方法，例如上一章中的图编译技术，通常都无法适用。

虽然扩展可表示模型的范围很重要，但引入高阶建模语言所带来的这些复杂性，主要原因在于我们最终希望能够直接使用任何#emph[现有的]编程语言作为建模语言来进行概率编程。如果作出这一选择，就需要能够处理该语言中可能编写的所有模型；一般而言，我们无法从语法上禁止随机循环上界，也无法禁止对大小直到运行时才已知的数据进行条件化。

此外，在下一章中，我们将展示如何不仅使用现有语言的语法，还使用现有的编译器和运行时基础设施来进行概率编程。届时，我们甚至可能无法访问模型的源代码。以这种方式扩展现有语言的概率编程方法，通常面向的模型族大致与可使用
HOPPL 定义的模型属于同一类。

== 5.1 语法
相对于第~2章中的一阶语言，这里引入的高阶语言增加了两项特性。第一，函数可以递归。第二，函数是该语言中的一等值，这意味着我们可以定义高阶函数（即接受其他函数作为参数的函数）。HOPPL
的语法如语言~5.1所示。

#langblock([5.1], [高阶概率编程语言（HOPPL）])[
$v : :=$ $upright("变量")$ \
$c : :=$ $upright("常量值或原语运算")$ \
$f : :=$ $upright("过程")$ \
$e : :=$ $c$ | $v$ | $f$ | (if $e$ $e$ $e$) | ($e$ $e_1 dots.h e_n$) |
(sample $e$) \
| (observe $e$ $e$) | (fn \[$v_1 dots.h v_n$\] $e$) \
$q : :=$ $e$ | (defn $f$ \[$v_1 dots.h v_n$\] $e$) $q$.
]

在 FOPPL 中，过程必须在全局声明；而在 HOPPL 中，可以使用表达式
#raw("(fn [v₁ … vₙ] e)") 在局部创建函数。此外，HOPPL 取消了 FOPPL 的一项限制：在
FOPPL 中，过程调用里的运算符仅限于全局声明的过程 $f$ 或原语运算
$c$；正如语法中的 #raw("(e e₁ … eₙ)") 一项所表明的，在 HOPPL 中，一般表达式 $e$
可以作为过程调用中的运算符出现。最后，HOPPL
取消了所有过程均不可递归的约束。在 HOPPL 中使用 #raw("(defnf [v₁ … vₙ] e)") 定义过程 $f$
时，不再禁止在该过程的主体 $e$ 中调用 $f$。

还要再次注意，FOPPL 与 HOPPL
程序之间的关键区别在于随机变量的基数是有限还是无界。为这两种特定语言选择名称和缩写
FOPPL 与
HOPPL，是为了描述各自可用的语言特性之间的区别。不过请注意，还存在其他机制（例如在不具备一等函数的命令式语言中使用带有随机守卫的循环）可以引入变量基数无界的模型。因此，将一种语言描述为"一个
FOPPL"或"一个 HOPPL"时应谨慎，而应明确指向这里讨论的特定 FOPPL 和 HOPPL
语言。

不过，在设计这些语言时，我们的目标是确立有限随机变量基数语言（FRVCL）与无界随机变量基数语言（URVCL）之间的区别。这些缩写很糟糕。我们有时会随意地把
FRVCL 称为 FOPPL，把 URVCL 称为 HOPPL，但这样做时真正想表达的是 FRVCL 与
URVCL 之间的区别，而不是一种语言具有一等函数而另一种语言没有。PPL
社区一直难以明确标示这一关键区别，反而使用"图灵完备"和"通用"等术语来实际描述
URVCL。

Church、Venture、Anglican 和 WebPPL 都具备这些高阶语言特性，而要对
Probabilistic-C、Turing、Pyro 和 PyProb
等语言进行推理，也需要这些特性。下面，我们将通过一些简短而直观的源代码示例，说明具备这些特性所带来的好处，以及现在能够表达哪些高级概率模型。下一章将描述一类推断算法，它们适合在如此富有表达力的高阶概率编程语言所可表示的模型中执行推断。

== 5.2 语法糖
我们将定义一些语法糖，以重新引入 HOPPL 的若干便捷语法特性。请注意，HOPPL
的语法省略了 #raw("let") 表达式。这是因为它可以用嵌套函数定义为

#plaincode[
```clojure
(let [x e₁] e₂) = ((fn [x] e₂) e₁).
```
]

例如，

#plaincode[
```clojure
(let [a (+ k 2)
      b (* a 6)]
  (print (+ a b))
  (* a b))
```
]

首先会被去语法糖为以下表达式

#plaincode[
```clojure
(let [a (+ k 2)]
  (let [b (* a 6)]
    (let [c (print (+ a b))]
      (* a b))))
```
]

其中 #raw("c")
是一个新变量。随后，它可以按如下方式进一步去语法糖为不含 #raw("let")
的表达式

#plaincode[
```clojure
((fn [a]
   ((fn [b]
     ((fn [c] (* a b))
      (print (+ a b))))
    (* a 6)))
 (+ k 2)).
```
]

尽管我们已经在前文描述过 HOPPL 的 #raw("loop") 实现，
但我们略去了这样一个事实：FOPPL 的 #raw("loop")
接受可变数量的参数，而这一语言特性 尚未在此处明确介绍。 可以将 FOPPL 的
loop 原样实现为 HOPPL 的语法糖，其中 loop 的去语法糖 先于 let
的去语法糖进行。如果我们定义辅助函数

#plaincode[
```clojure
(defn loop-helper [i c v g]
  (if (= i c)
      v
      (let [v' (g i v)]
         (loop-helper (+ i 1) c v' g))))
```
]

则表达式 #raw("(loop c e f e₁ ⋯ eₙ)") 可以被去语法糖为

#plaincode[
```clojure
(let [bound c
      initial-value e
      a₁ e₁
         ⋮
      aₙ eₙ
      g (fn [i w] (f i w a₁ … aₙ))]
  (loop-helper 0 bound initial-value g)).
```
]

定义了上述 loop 和 let 语法糖，并且 foreach
的实现也很直接之后，任何有效的 FOPPL 程序也都是有效的 HOPPL 程序。

== 5.3 示例
在 HOPPL 中，我们将采用函数式编程中的若干设计模式，
从而能够编写更为常规的代码，而不必像在 FOPPL
中那样为了绕开其限制而采取特殊写法。

在重新讨论第~2章中介绍过的模型并引入依赖新语言特性的示例之前，
我们先给出一些在 HOPPL 中实现和使用高阶函数的示例。

=== 5.3.1 高阶函数示例
我们会经常依赖高阶函数 #raw("map") 和 #raw("reduce")。
可以将它们显式编写为以函数作为参数的 HOPPL
函数；在考察生成模型代码之前， 我们先通过这种方式介绍 HOPPL 的用法。

#strong[Map.]~高阶函数 #raw("map") 接受两个参数：一个函数和一个序列。
随后，它将函数应用于序列中的每个元素，并据此构造并返回一个新序列。

#plaincode[
```clojure
(defn map [f values]
  (if (empty? values)
    values
    (prepend (map f (rest values))
             (f (first values)))))
```
]

这里的 #raw("prepend") 是一个原语，用于将一个值添加到序列的开头。
这个"循环"的工作方式是：先将 #raw("f") 应用于集合 #raw("values")
的第一个元素， 然后以同一个函数对序列的其余部分递归调用 #raw("map")。
在基准情形中，当输入 #raw("values") 为空时，我们返回空的值序列。

#strong[Reduce.]~#raw("reduce") 操作也称为"fold"，它接受
一个函数和一个序列作为输入，并带有一个初始状态；与 #raw("map")
不同，它返回单个值。我们在 FOPPL 中定义为语法糖的定长 #raw("loop") 构造
可以看作一种简易版的 #raw("reduce")。传递给 #raw("reduce")
的函数接受一个状态和一个值，
并计算出新状态。通过反复将该函数应用于当前状态和列表中的第一项，
并递归处理列表的其余部分，我们得到最终输出。

#plaincode[
```clojure
(defn reduce [f x values]
  (if (empty? values)
    x
    (reduce f (f x (first values)) (rest values))))
```
]

#raw("map") 将一个值序列映射为一个函数输出序列，而 #raw("reduce")
则生成单个结果。 #raw("reduce")
的一个适用场景是编写计算序列中所有元素之和的函数：

#plaincode[
```clojure
(defn sum [items]
  (reduce + 0.0 items))
```
]

请注意，#raw("reduce") 的输出取决于所提供函数的返回类型。
例如，若要返回一个与原列表元素相同但顺序相反的列表， 我们可以使用
#raw("reduce")，并传入一个从后向前构造列表的函数：

#plaincode[
```clojure
(defn reverse [values]
  (reduce prepend [] values))
```
]

#strong[无需内联数据。]~允许模型中包含无界数量的随机变量所带来的一个结果是，
我们不再需要"内联"数据。在 FOPPL 中，每个 #raw("loop")
都必须带有一个显式的 整数字面量来表示迭代总数，以便将其去语法糖为
#raw("let") 形式。
因此，我们编写的每个程序都不得不将任何数据集中的实例总数硬编码进去。
灵活的循环结构意味着我们可以采用更自然的方式将数据读入
HOPPL；假设存在用于文件访问等功能的库，
我们便可以从磁盘读取数据，并使用递归函数遍历各个条目，直至到达文件末尾。

例如，考虑 FOPPL 中由程序~2.4 给出的隐马尔可夫模型。
在该实现中，我们将循环迭代次数（该例中为 16）硬编码为数据的长度。 而在
HOPPL 中，假设我们有一个能够读取任意长度数据的函数。

#plaincode[
```clojure
(defn read-data []
  (read-data-from-disk "filename.csv"))

;; 采样下一个 HMM 隐状态并进行条件化
(defn hmm-step [trans-dists obs-dists]
  (fn [states data]
    (let [state (sample (get trans-dists
                             (last states)))]
      (observe (get obs-dists state) data)
      (conj states state))))

(let [trans-dists [(discrete [0.10 0.50 0.40])
                   (discrete [0.20 0.20 0.60])
                   (discrete [0.15 0.15 0.70])]
      obs-dists [(normal -1.0 1.0)
                 (normal 1.0 1.0)
                 (normal 0.0 1.0)]
      state [(sample (discrete [0.33 0.33 0.34]))]]
  ;; 遍历数据并返回隐状态
  (reduce (hmm-step trans-dists obs-dists)
          [state]
          (read-data)))
```
]

#raw("hmm-step") 函数现在接受一个包含当前状态的向量， 以及一个我们对其进行
`observe` 的#emph[单个]数据点。 无需使用显式的迭代计数器
$n$，我们可以使用 #raw("reduce") 递归遍历数据，
同时构造并返回已访问状态的向量。

=== 5.3.2 开放宇宙高斯混合模型
编写迭代次数未知或随机的循环，不仅是让代码更易读的便捷工具；
正如递归几何采样器示例所暗示的，它还提高了模型类别的表达能力。
考虑我们在 FOPPL 的程序~2.3 中实现的高斯混合模型示例：
其中有两个显式循环，
一个遍历数据点的数量，另一个遍历混合成分的数量，而后者必须在编译时固定。
作为替代方案，我们可以重写高斯混合模型，使其定义在成分数量上的分布。
为此，我们为混合成分的数量引入一个先验；这个先验例如可以采用泊松分布，
它为所有正整数赋予非零概率。

为了实现这一点，我们可以定义一个高阶函数 #raw("repeatedly")， 它接受一个数 $n$
和一个函数 $f$，并构造一个长度为 $n$ 的序列，其中每个元素都通过调用 $f$
生成。

#plaincode[
```clojure
(defn repeatedly [n f]
  (if (<= n 0)
    []
    (append (repeatedly (- n 1) f) (f))))
```
]

#raw("repeatedly") 函数可以替代 FOPPL 实现中用于从先验采样混合成分的定长循环。
程序~5.1 给出了一个示例实现。

#progblock([5.1], [HOPPL：成分数量未知的开放宇宙高斯混合模型])[
```clojure
(defn sample-likelihood []
  (let [sigma (sample (gamma 1.0 1.0))
        mean (sample (normal 0.0 sigma))]
    (normal mean sigma)))

(let [ys [1.1 2.1 2.0 1.9 0.0 -0.1 -0.05]
      K (sample (poisson 3)) ;; 随机，均值为 3
      ones (repeatedly K (fn [] 1.0))
      z-prior (discrete (sample (dirichlet ones)))
      likes (repeatedly K sample-likelihood)]
  (map (fn [y]
         (let [z (sample z-prior)]
           (observe (nth likes z) y)
           z))
       ys))
```
]

这里我们仍然使用了一个固定的小型数据集（#raw("ys")
的值与之前一样被内联），
但如果将其替换为更大的数据集，模型代码无需改变。
像这样的模型，其混合成分数量 $K$
上的分布没有上界，有时被称为#emph[开放宇宙]模型：
在数据量较小时，我们可能会推断只存在少量簇； 然而，如果向 #raw("ys")
中添加越来越多的条目并重新运行推断，
我们并不会排除存在比先前考虑的更多簇（即更大的 $K$ 值）的可能性。

请注意，我们编写该模型的方式将从 $z$ 中采样与观测 $y$ 的值交替进行，
而不是预先采样所有值 $z_1 \, z_2 \, z_3 \, dots.h$。
尽管这不会改变模型的定义（即不会改变观测变量与隐变量上的联合分布），
但采用将 `observe` 语句尽可能提前（或者等价地，推迟对 `sample`
的调用）的形式来编写模型， 可以得到更高效的 SMC 推断。

=== 5.3.3 带约束的采样
一种常见的设计模式是在满足约束条件的前提下从某个分布中模拟。
显而易见的应用包括从已知分布的截断变体中采样，例如带有正性约束的正态分布；
然而，此类拒绝采样器实际上远不止这些应用。
事实上，大多数标准分布（例如高斯分布、伽马分布和狄利克雷分布）的采样器，
在底层都是作为拒绝采样器实现的：它们从某个已知的更简单分布中提出样本，
并计算接受准则； 它们会持续循环，直到该准则的计算结果为真。

在完全一般的形式下，我们可以将该算法写成一个高阶函数，它接受两个函数作为参数：
一个用于模拟候选点的 #raw("proposal") 函数， 以及一个 #raw("is-valid?")
函数；当传入的值满足约束时，后者返回真。

#plaincode[
```clojure
(defn rejection-sample [proposal is-valid?]
  (let [value (proposal)]
    (if (is-valid? value)
      value
      (rejection-sample proposal is-valid?))))
```
]

这种接受-拒绝算法可能需要迭代未知多次，因此无法在 FOPPL 中表达。

#raw("rejection-sample")
函数可用于为原本没有采样器的分布实现采样器，例如在物理科学中基于仿真的模型内进行受约束采样时。

=== 5.3.4 程序综合
作为一个更复杂、且必须利用高阶语言特性才能编写的建模示例，
我们考虑为数学函数编写一个生成模型。
这里使用的函数表示实际上就是直接写在 HOPPL 中的代码：
也就是说，我们的生成模型将产生函数体 #raw("(fn [] …)") 的样本。
为了便于说明，假设我们将范围限制在只有一个变量的简单算术函数上，
这些函数可以用如下语法生成：

#plaincode[
```clojure
  op ::= + | - | * | /
  num ::= 0 | 1 | … | 9
  e ::= num | x | (op e e)
  f ::= (fn [x] (op e e))
```
]

我们可以从初始的 $f$ 展开规则开始，递归应用各条规则来填充
$italic(o p)$、$italic(n u m)$ 和 $e$ 的值，直到只剩下终结符，
从而对由数字与 #raw("+")、#raw("-")、#raw("*") 和 #raw("/")
组合生成的所有函数 $f \( x \)$ 所构成的空间进行采样。
为此，我们需要在展开的每个阶段为采样每条规则分配一个概率。
在下面的示例中，展开每个 $e$ 时，我们以概率 $0.4$ 选择一个数字，以概率
$0.3$ 选择符号 $x$，并以概率 $0.3$ 选择一个新的函数应用；运算符和数字
$0 \, dots.h \, 9$ 都均匀选取。

#progblock([5.2], [单变量函数的生成模型])[
```clojure
(defn gen-operation []
  (sample (uniform [+ - * /])))

(defn gen-expr []
  (let [expr-prior (discrete [0.4 0.3 0.3])
        expr-type (sample expr-prior)]
    (case expr-type
      0 (sample (uniform-discrete 0 10))
      1 (quote x)
      2 (let [operation (gen-operation)]
          (list operation
                (gen-expr)
                (gen-expr))))))

(defn gen-function []
  (list (quote fn) [(quote x)]
    (list (gen-operation)
          (gen-expr)
          (gen-expr))))
```
]

在这个程序中，我们使用了两种此前尚未遇到的构造。第一种是 #raw("(case v e₁ … eₙ)")
形式，它是一种语法糖，使我们能够根据变量 $v$
的值在两个以上的分支之间进行选择。第二种是 #raw("list") 数据类型。调用
#raw("(list 1 2 3)") 会返回值列表 #raw("(1 2 3)")。我们使用圆括号 #raw("(...)")
而不是方括号 #raw("[...]")，以此区分列表和向量。

在这个程序中，我们看到了继承自 LISP 和 Scheme 的语言所具有的一项优势：在
HOPPL 中以程序方式生成代码非常直接，只需对一个基本的 #raw("list")
数据类型执行标准操作。程序~5.2 中的函数 #raw("gen-function")
返回的是一个列表，而不是一个"函数"。也就是说，它并不直接产生一个可以调用的
HOPPL 函数，而是产生该函数的源代码。在定义源代码时，我们使用 #raw("quote")
函数将源代码中的关键字和符号封装起来，例如
#raw("(quote x)")。这个原语会阻止源代码被求值，因此变量名 #raw("x")
会被加入列表，而不是变量的值（该值并不存在）。

反复调用 #raw("(gen-function)")
会产生来自该语法的样本，这些样本可用作一种基本诊断：

#progblock([5.3], [通过调用 #raw("(gen-function)") 从算术表达式生成模型中得到的未条件化样本])[
```clojure
(fn [x] (- (/ (- (* 7 0) 2) x) x))
(fn [x] (- x 8))
(fn [x] (* 5 8))
(fn [x] (+ 7 6))
(fn [x] (* x x))
(fn [x] (* 2 (+ 0 1)))
(fn [x] (/ 6 x))
(fn [x] (- 0 (+ 0 (+ x 5))))
(fn [x] (- x 6))
(fn [x] (* 3 x))
(fn [x]
  (+ (+ 2
        (- (/ x x)
           (- x (/ (- (- 4 x) (* 5 4))
                   (* 6 x)))))
     x))
(fn [x] (- x (+ 7 (+ x 4))))
(fn [x] (+ (- (/ (+ x 3) x) x) x))
(fn [x] (- x (* (/ 8 (/ (+ x 5) x)) (- 0 1))))
(fn [x] (/ (/ x 7) 7))
(fn [x] (/ x 2))
(fn [x] (* 8 x))
```
]

生成的大多数表达式都相当短，其中许多只包含一次函数应用。
这是因为程序~5.2
中的概率选择偏向于避免嵌套的函数应用；产生一个数字或变量 $x$ 的概率是
$0.7$，远大于产生一次函数应用的概率 $0.3$。
然而，采样任意大规模表达式仍然具有正概率------模型中没有任何因素显式限制函数应用的数量。
如果不对递归深度引入硬性上界，这样的模型就无法在 FOPPL 中编写。 在 HOPPL
中，得益于 #raw("if") 语句的及早求值，以及完全无需枚举可能的随机选择，
我们可以让函数在必要时增长得很长，同时仍然偏好较短的结果。

需要注意的是，在定义能够生成可数无穷多个隐随机变量的模型时必须谨慎：有些程序可能不一定终止。
在这个示例中，如果我们为展开规则 #raw("e →(op e e)") 分配了足够高的概率，
那么该程序就有可能以正概率#emph[永不]终止。 相比之下，在 FOPPL
中不可能无意中写出无限循环。

如果希望将函数拟合到数据，仅仅生成该函数的源代码是不够的------我们还需要真正对它求值。
这一步实际上需要调用编译器或解释器，对函数的符号表示（即一个包含符号的列表）进行解析，
并将其计算为一个用户定义的函数，
这就如同我们在原始程序定义中直接包含表达式 #raw("(fn [x] …)") 一样。
这里的关键词是 #raw("eval")，我们假定 HOPPL 目标语言将它作为原语提供。
我们使用 #raw("eval") 对先前通过 #raw("quote") 引用过的代码求值。 考虑函数
#raw("(fn [x] (- x 8))")。 使用
#raw("quote")，我们可以定义一段源代码（以列表形式表示），
随后可以对其进行求值以产生函数本身，

#plaincode[
```clojure
;; 这两行完全相同：
(eval (quote (fn [x] (- x 8))))
(fn [x] (- x 8))
```
]

就我们的目的而言，我们需要在特定输入处对生成的函数求值，以了解它们与某组特定目标数据的吻合程度，例如

#plaincode[
```clojure
;; 在 x=10 处调用函数（输出：2）
(let [f (eval (quote (fn [x] (- x 8))))]
  (f 10))
```
]

运行一个单点 Metropolis-Hastings
采样器，并使用与第~4.2节中的算法类似的算法
（我们将在第~6.6节中精确描述它）， 就可以在给定特定数据时抽取后验样本。
图~5.1 展示了一些以三组输入-输出对为条件的示例函数。

#figblock([5.1], [从同一条 MH 链中抽取的后验函数样本示例。])[
#grid(
  columns: (1fr, 1fr),
  gutter: 8pt,
  image("figures/hoppl-function-induction-f1.pdf", width: 100%),
  image("figures/hoppl-function-induction-f2.pdf", width: 100%),
  image("figures/hoppl-function-induction-f3.pdf", width: 100%),
  image("figures/hoppl-function-induction-f4.pdf", width: 100%),
)

]

=== 5.3.5 破解验证码
现在我们还可以重新审视第 1 章中讨论过的破解验证码示例， 并在 HOPPL
中为验证码图像编写一个生成模型。 与 FOPPL 不同，HOPPL
是一种完全通用的编程语言，
可以用来编写诸如验证码渲染器之类的函数，生成与图~1.1 中相似的图像。
如果我们编写一个 #raw("render")
函数，它接受待编码的文本字符串以及若干控制失真的参数作为输入，
并返回渲染后的图像，那么将这个函数纳入一个概率程序并进一步用于推断就非常直接。
我们只需在文本和参数上定义一个分布（甚至可以是均匀分布）

#plaincode[
```clojure
;; 定义一个对单个字符进行采样的函数
(defn sample-char []
  (sample (uniform ["a" "b" … "z"
                    "A" "b" … "Z"
                    "0" "1" … "9"])))

;; 定义一个生成验证码的函数
(defn generate-captcha [text]
  (let [char-rotation (sample (normal 0 1))
        add-distortion? (sample (flip 0.5))
        add-lines? (sample (flip 0.5))
        add-background? (sample (flip 0.4))]
    ;; 渲染验证码图像
    (render text char-rotation
            add-distortion? add-lines? add-background?)))
```
]

然后对文本执行推断

#plaincode[
```clojure
(let [image ( ... ) ;; 从磁盘读取目标验证码
      num-chars (sample (poisson 4))
      text (repeatedly num-chars sample-char)
      generated (generate-captcha text)]
  ;; 使用任意图像相似度度量进行评分
  (factor (image-similarity image generated))
  text)
```
]

这里我们将 #raw("render") 函数视为一个黑盒， 并且只假定 HOPPL
程序可以调用它。 事实上，只要 #raw("render") 的行为完全确定且没有副作用，
它实际上完全可以用另一种语言编写，甚至可以是一个黑盒预编译二进制文件；
唯一必要的是，HOPPL 代码能够以某种方式调用它
（例如通过外部函数接口，或某种进程间通信机制）。
