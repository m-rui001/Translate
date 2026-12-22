#import "../template.typ": *

#chead(7)[静态分析工具的实现]

#chapgoal[
 *本章目标* 本章展示如何设计与实现一个静态分析工具,并揭示具体语义、具体解释器、静态分析定义及其实现之间的紧密对应关系。我们给出用 OCaml 编写的源代码,实现两个针对图 3.1 所引入的基本编程语言的简单分析,它们分别对应第 3 章的组合式风格与第 4 章的转换式风格。我们使用 OCaml 语言,因为它能以简洁直观的方式表达类型定义、抽象语法树上的操作以及符号计算。
]

我们假定第 3、4 章所述理论基础的主要要素已经掌握(也可以与这两章并行阅读,或在完全掌握其中最先进的内容之前阅读本章)。本章聚焦于非关系型静态分析的实现,因为正如第 3 章所指出的,关系型抽象域需要更复杂的数据结构与算法,超出了本书的范围。我们提供的代码不以效率为优化目标,而以规模小、尽可能易理解为目标(本章稍后也会讨论效率问题)。

#readingnote[*推荐阅读*:[S]、[D]。本章对静态分析工具的设计者很重要,对希望更深入理解静态分析器内部机制的读者和学生也很有用。事实上,它可以与第 3、4 章对照学习,因为本章考虑的是相同的语言。另一方面,对静态分析器内部不太感兴趣、或更关心静态分析器使用的读者可以跳过本章(尽管在使用静态分析工具时,很好地理解其内部设计是有帮助的)。]

#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[本章结构] 我们遵循前几章阐述的方法论:先定义语义,再固定抽象,最后从语义与抽象导出分析。7.1 节定义程序的表示,回顾具体语义,并展示它与具体解释器实现的关系。7.2 节描述表示抽象值的各种数据结构及其基本操作的实现。7.3 节聚焦于表达式与条件的静态分析实现。最后两节描述前面深入研究过的两类分析:7.4 节讨论基于组合式语义的静态分析器(如第 3 章所示),7.5 节描述基于转换式语义的静态分析器(如第 4 章所示)。

== 具体语义与具体解释器

设计分析的第一步是定义程序的语法及其语义。本节覆盖这一阶段。

#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[程序语法] 我们使用与第 3 章相同的语言,图 7.1(a) 回顾了图 3.1 的文法。

与第 4 章(4.4 节)的示例语言相比,该语言只缺少动态 goto(goto E)。为了示例的简洁性,我们在展示组合式和转换式静态分析器的实现代码时选择了这一最小公共语法。学习这些代码之后,读者会很容易把转换式代码扩展到覆盖其他语言构造(动态 goto、函数调用等)。

图 7.1(b) 给出了 OCaml 中相应数据类型的定义。该定义紧随图 7.1(a) 的文法,只是对于命令,数据类型还需要嵌入标号的概念,以支持第 4 章的转换式分析。常量由类型 `const` 表示,这里定义为 `int`,即机器整数。类似地,图 7.1(b) 让变量名用连续的非负整数(如 $x_0, x_1, dots$)表示,这会使后面的代码更简单。类型 `bop`、`rel`、`expr` 和 `command` 都归结为由构造器列表定义的和类型,这些构造器描述了构造相应类型值的所有方式。例如,`expr` 表示表达式,一个表达式要么是常量 `Ecst c`,要么是变量 `Evar v`,要么是对一对表达式应用二元算子 `Ebop (b, e_0, e_1)`(其中 $b$ 是算子,$e_0$ 和 $e_1$ 是子表达式)。条件由包含比较算子、变量和常量的积类型定义。命令由两个类型描述:首先,类型 `command` 也归结为和类型,有六个情况对应图 7.1(a) 的六种基本命令;其次,类型 `com` 由一个整数(标号类型)和一个 `command` 类型的元素组成:整数表示该命令所在的程序点,第二个元素定义该命令。

#figc("7.1", [程序语法。(a) 文法;(b) OCaml 数据类型。], width: 88%, [
#codeblock[
#codeblock[
#raw(block: true, lang: "text", ```
(* (a) Grammar of programs *)
e ::= c | x | e0 + e1 | e0 - e1 | e0 * e1 ...
b ::= e0 <= e1 | e0 >= e1 ...
c ::= skip | (x := e) | (x := input) | if b then c0 else c1
    | while b do c | c0; c1
```)
#v(0.3em)
#raw(block: true, lang: "ocaml", ```
(* (b) OCaml data types *)
type const = int
type var = int
type bop = Badd | Bmul (* ... *)
type rel = Cinfeq | Csup (* ... *)
type expr = Ecst of const | Evar of var | Ebop of bop * expr * expr
type cond = rel * var * const
type command =
  | Cskip
  | Cassign of var * expr
  | Cinput of var
  | Cif of cond * command * command
  | Cwhile of cond * command
  | Cseq of command * command
type label = int
type com = label * command
```)
]]])

#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[内存状态(或内存)的表示] 现在我们看到,具体语义与解释器惊人地接近——解释器读入抽象语法树和初始内存状态,并从该内存状态开始执行程序求值。

图 7.1(b) 已经给出了程序抽象语法树的表示,但我们还需要内存状态的表示。回顾第 3 章中内存被定义为从变量到值的函数:$M = X -> V$。在图 7.1(b) 中,变量的表示是整数值。假设程序的变量总是从 0 开始的连续整数序列,我们就可以简单地用数组表示内存,其中下标 $i$ 的单元表示变量 $i$ 的值。于是类型 `mem` 的定义就很简单,见图 7.2。下文用 `read` 和 `write` 表示读写变量的两个函数:

- 函数 `read : var -> mem -> const` 输入变量下标和内存,返回该变量的值。
- 函数 `write : var -> const -> mem -> mem` 输入变量下标、新值和内存,返回写入之后得到的内存。

此外,程序状态由一个标号和一个内存组成。因此,类型 `state` 定义为图 7.2 所示的积类型。

#figc("7.2", [内存状态与状态的类型定义。], width: 72%, [
#codeblock[
#raw(block: true, lang: "ocaml", ```
type mem = const array

let read x m = m.(x)

let write x v m =
  let m' = Array.copy m in
  m'.(x) <- v;
  m'

type state = label * mem
```)
]])

#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[表达式的语义] 图 7.3(a) 回顾了第 3 章定义的表达式语义,图 7.3(b) 给出了这一求值算法的实现。为清晰起见,我们在定义上方的注释中给出函数 `sem_expr` 的类型。该求值函数输入表达式和内存,返回表达式在该内存中的值。它像语义一样对表达式语法递归定义。它借助函数 `binop` 对任意一对值计算任意二元算子的应用结果,方式与 $f_dot$ 相同(该函数很简单,故省略)。注意,这个解释器遵循的结构与表达式语义完全一致。

按同样的原则,图 7.4 回顾条件测试的语义并给出其实现。该解释器只是应用一个函数 `relop`,它对任意一对值计算任意比较运算的值(该函数很简单,故省略)。同样,布尔表达式的语义与图 7.4(a) 所示的布尔条件解释器代码非常接近。

#figc("7.3", [表达式求值。(a) 语义;(b) 解释器。], width: 78%, [
#codeblock[
#raw(block: true, lang: "text", ```
(a) Semantics of expressions
[[c]]_M = { (c, m) ; m | ... }      (c, m) => m'
[[x]]_M = { (x, m) ; m | ... }      (x, m) => M(x)
[[e0 (+) e1]]_M = ...
```)
#v(0.25em)
#raw(block: true, lang: "ocaml", ```
(* sem_expr : expr -> mem -> const *)
let rec sem_expr e m =
  match e with
  | Ecst c -> c
  | Evar x -> read x m
  | Ebop (b, e0, e1) ->
      binop b (sem_expr e0 m) (sem_expr e1 m)
```)
]])

#figc("7.4", [布尔表达式求值。(a) 语义;(b) 解释器。], width: 78%, [
#codeblock[
#raw(block: true, lang: "text", ```
(a) Semantics of Boolean expressions
[[e0 = e1]]_M = ...
[[x <= n]]_M = ...
```)
#v(0.25em)
#raw(block: true, lang: "ocaml", ```
(* sem_cond : cond -> mem -> bool *)
let sem_cond (r, x, n) m =
  relop r (read x m) n
```)
]])

#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[命令的组合式语义] 图 7.5(a) 回顾命令语义的定义。由于它作用于内存状态的集合,该语义的形式与表达式和条件的语义略有不同。因此,对应的解释器与命令语义不同,因为它只模拟程序的一次运行。

图 7.5(b) 给出了其定义。如果不考虑它作用于单个元素而非集合,它与图 7.5(a) 的数学定义基本相似。即便如此,skip 命令、命令序列、赋值和输入命令这几种情况在两个版本中都非常相似。差异较小的情况出现在条件命令和循环命令。对于条件命令,语义需要计算两个分支输出状态的并集,而解释器根据条件结果只对一个分支求值。对于循环命令,我们也观察到同样的差异。原因在于解释器计算的是单次执行的效应,而语义考虑所有执行。可以设计一个计算程序所有执行的具体解释器,并非常忠实地遵循语义,但只要程序至少有一条不终止的执行,它就不会终止。尽管存在这一差异,这两种命令解释器代码的结构仍然与它们语义的数学定义相似。因此,解释器代码为语义定义提供了很强的直观,反之亦然,尽管两者并不完全相同。

#figc("7.5", [命令求值。(a) 语义;(b) 解释器。], width: 88%, [
#codeblock[
#raw(block: true, lang: "text", ```
(a) Compositional semantics of commands
[[skip]]_M = M
[[c0; c1]]_M = [[c1]]_M o [[c0]]_M
[[x := e]]_M = { (x := e, m) || m' = M[x <- [[e]]_M(m)] }
[[x := input]]_M = ...
[[if b then c0 else c1]]_M = ...
[[while b do c]]_M = lfp(...)
```)
#v(0.25em)
#raw(block: true, lang: "ocaml", ```
(* eval_com : command -> mem -> mem *)
let rec eval_com c m =
  match c with
  | Cskip -> m
  | Cseq (c0, c1) -> eval_com c1 (eval_com c0 m)
  | Cassign (x, e) -> write x (sem_expr e m) m
  | Cinput x -> write x (input ()) m
  | Cif (b, c0, c1) ->
      if sem_cond b m then eval_com c0 m else eval_com c1 m
  | Cwhile (b, c) ->
      if sem_cond b m then eval_com c (eval_com (Cwhile (b, c)) m) else m
```)
]])

#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[命令的转换式语义] 我们也可以为第 4 章使用的转换关系提供实现,它表达程序如何从一步状态转移到下一个状态。下文用数据类型 `prog` 表示程序。为了在程序中导航,我们假定已定义如下两个函数:

- 函数 `next : prog -> label -> label` 输入程序和标号(程序点),然后返回后继标号(例如按 4.4 节所定义)。
- 函数 `find : prog -> label -> com` 输入程序和标号,然后返回该标号对应的命令。

函数 `step` 输入程序 $p$ 与状态 $(l, m)$,首先查找位于标号 $l$ 的命令,然后根据该命令的形式计算程序下一步要执行的操作。该函数见图 7.6。

#figc("7.6", [单步转换。], width: 88%, [
#codeblock[
#raw(block: true, lang: "ocaml", ```
(* step : prog -> state -> state *)
let step p (l, m) =
  let (_, c) = find p l in
  let lnext = next p l in
  match c with
  | Cskip -> (lnext, m)
  | Cseq (c0, c1) -> ...
  | Cassign (x, e) -> (lnext, write x (sem_expr e m) m)
  | Cinput x -> (lnext, write x (input ()) m)
  | Cif (b, c0, c1) ->
      if sem_cond b m then (first c0, m) else (first c1, m)
  | Cwhile (b, c) ->
      if sem_cond b m then (first c, m) else (lnext, m)
```)
]])

在每个情况中,我们注意到其定义遵循与图 7.5 的组合式语义相同的结构。例如对于赋值命令,它也先求值表达式并执行写操作,然后返回得到的内存状态以及下一条要执行的语句对应的标号。对于输入语句,该函数假定从预言机读入一个值,从而计算单次执行。从这一角度看,它与图 7.5 的定义相似。

对该函数的调用求值对应于程序执行的单步(注意对于循环命令它不执行任何迭代)。要计算完整执行,只需反复调用该函数 `step`。

== 抽象域的实现

正如第 3 章所指出的,通常最好将抽象的设计与抽象解释器本身的设计分开。本章遵循同样的方法;因此,本节聚焦于抽象域的实现、表示抽象元素的数据结构,以及它们的基本操作(bottom 与 top 常量、抽象包含测试、抽象并、拓宽、标量操作、条件测试等)。

#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[数据类型] 首先需要确定非关系型抽象的表示。在这一段中,我们假定使用例 3.6(图 3.5(b))定义的基于符号的值抽象域。本节末尾将讨论其他非关系型抽象域。

抽象元素的类型见图 7.7。类型 `val_abs` 描述值抽象域的元素,它是一个和类型,包含四个构造器,分别对应每个抽象元素 $bottom, top, [>= 0], [<= 0]$。类型 `nr_abs` 描述非关系型抽象域的元素,用数组表示函数(因此它与具体解释器使用的类型 `mem` 非常相似;此外我们假定它支持相同的 `read` 和 `write` 操作,以访问或修改与变量相关的抽象值)。

#figc("7.7", [非关系型抽象机器表示。], width: 68%, [
#codeblock[
#raw(block: true, lang: "ocaml", ```
type val_abs = Abot | Atop | Apos | Aneg
type nr_abs = val_abs array
```)
]])

#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[值抽象域上的操作] 图 7.8 展示了值抽象域操作的源代码。其中包括:决定抽象序关系对一对抽象元素是否成立的函数 `val_incl`;实现 $phi_V$ 操作、把常量映射到其抽象过近似元素的函数 `val_cst`(在常量抽象的情形下它正好是最佳抽象函数);过近似条件测试效应的函数 `val_sat`;过近似具体并的函数 `val_ajoin`;以及为语言中每个算子 $dot$ 实现相应计算的函数 `val_binop`(未完整展示)。函数 `val_sat` 输入一个抽象值,按由比较算子和常量表达的条件对其进行细化;例如 `val_sat Csup 8 Atop` 返回 `Apos`,因为所有大于 8 的数都是正数。这些函数的结构都非常直接。函数 `val_binop`、`val_sat` 和 `val_join` 通过情况分析定义,正如它们所实现的数学函数一样。此外,常量 `val_top` 是 top 抽象值,它过近似任意标量集合;最后,常量 `val_bot` 定义 bottom 元素。注意该格的高度有限,因此 `val_join` 不仅可作为抽象并算子,还可作为拓宽使用(如 3.3.3 节所示)。

#figc("7.8", [值抽象上的操作实现。], width: 86%, [
#codeblock[
#raw(block: true, lang: "ocaml", ```
type val_abs = Abot | Atop | Apos | Aneg
let val_bot = Abot
let val_top = Atop
let val_incl a0 a1 = a0 = Abot || a1 = Atop || a0 = a1
let val_cst n = (* ... *)
let val_sat o n v =
  match o, v with
  | _, Abot -> Abot
  | Cinfeq, Acst i -> if i > n then Abot else v
  | Csup, Acst i -> if i <= n then Abot else v
  | _, _ -> v
let val_join a0 a1 =
  match a0, a1 with
  | Abot, a | a, Abot -> a
  | Atop, _ | _, Atop -> Atop
  | Acst _, Acst _ -> if a0 = a1 then a0 else Atop
let val_binop o v0 v1 =
  match o, v0, v1 with
  | _, Abot, _ | _, _, Abot -> Abot
  | Badd, Atop, _ | Badd, _, Atop -> Atop
  | Badd, Acst i0, Acst i1 -> Acst (i0 + i1)
  | ...
```)
]])

#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[非关系型抽象域上的操作] 图 7.9 展示了非关系型抽象元素上操作的实现。函数 `nr_is_le` 通过检查每个变量上的包含关系来决定抽象序关系,因此它归结为对抽象环境的迭代。函数 `nr_join` 计算存储集合之并的过近似,同样逐分量进行。函数 `nr_is_bot` 检查抽象元素是否精确描述空的内存状态集合。最后,函数 `nr_bot` 输入一个抽象元素,返回在同一组变量上描述空存储集合的元素。注意这些函数只是使用了值抽象域上的操作。

#figc("7.9", [非关系型抽象上的操作实现。], width: 86%, [
#codeblock[
#raw(block: true, lang: "ocaml", ```
(* nr_bot : nr_abs -> nr_abs *)
let nr_bot aenv = Array.map (fun _ -> Abot) aenv
(* nr_is_bot : nr_abs -> bool *)
let nr_is_bot aenv =
  Array.exists (fun a -> a = val_bot) aenv
(* nr_is_le : nr_abs -> nr_abs -> bool *)
let nr_is_le aenv0 aenv1 =
  let r = ref true in
  Array.iteri
    (fun x a0 -> r := !r && val_incl a0 (read x aenv1))
    aenv0;
  !r
(* nr_join : nr_abs -> nr_abs -> nr_abs *)
let nr_join aenv0 aenv1 =
  Array.mapi
    (fun x a0 -> val_join a0 (read x aenv1))
    aenv0
```)
]])

#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[使用另一个非关系型抽象域] 图 7.7、7.8、7.9 给出的抽象域实现看起来紧凑而平凡,但它对应一个非常简单的抽象域。实际的静态分析很可能需要表达力强得多的抽象域。如前一段所述,对于基于不同值抽象的非关系型域,我们只需复用图 7.9 的代码,并把符号格(包括图 7.7 的类型 `val_abs` 和图 7.9 所示操作)的实现替换为新的(也更现实的)值抽象域实现。为了说明这一点,我们考虑值抽象域的一个替代实现,它基于常量抽象。该值抽象基于以下抽象元素:

- $bottom$,表示没有值(与通常一样);
- 形如 $[n]_C$ 的抽象元素,对所有标量 $n$——元素 $[n]_C$ 只表示标量值 $n$;
- $top$,表示任意值集合。

值抽象域的这一实现见图 7.10。抽象元素表示的数据类型归结为一个简单和类型,有三个构造器,分别对应 $bottom$、形如 $[n]_C$ 的元素和 $top$。各操作紧随这一定义,其代码也相当直接。

#figc("7.10", [值抽象的替代实现:常量。], width: 86%, [
#codeblock[
#raw(block: true, lang: "ocaml", ```
type val_cst = Abot | Acst of int | Atop
let val_bot = Abot
let val_top = Atop
let val_incl a0 a1 = a0 = Abot || a1 = Atop || a0 = a1
let val_cst n = Acst n
let val_sat o n v =
  match o, v with
  | _, Abot -> Abot
  | Cinfeq, Acst i -> if i > n then Abot else v
  | Csup, Acst i -> if i <= n then Abot else v
  | _, _ -> v
let val_join a0 a1 =
  match a0, a1 with
  | Abot, a | a, Abot -> a
  | Atop, _ | _, Atop -> Atop
  | Acst _, Acst _ -> if a0 = a1 then a0 else Atop
let val_binop o v0 v1 =
  match o, v0, v1 with
  | _, Abot, _ | _, _, Abot -> Abot
  | Badd, Atop, _ | Badd, _, Atop -> Atop
  | Badd, Acst i0, Acst i1 -> Acst (i0 + i1)
  | ...
```)
]])

实现更复杂的非关系型域(例如区间)会遵循同样的原则。显然,当值域有无限链时需要一个单独的拓宽算子。使用关系型抽象域则需要更根本的改动,因为类型 `nr_abs` 不再复用,图 7.9 的所有函数都需要替换为实现完全不同算法的代码。本书不讨论这一主题,读者可参考 APRON 库 [63] 以了解关系型抽象域的接口。

== 表达式与条件的静态分析

现在我们假定标量抽象域的实现已可用,并遵循 7.2 节所示结构。本节实现标量表达式和布尔条件的静态分析函数。事实上,这些函数既对基于组合式语义的分析(第 3 章)有用,也对基于转换式语义的分析(第 4 章)有用。

#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[标量表达式的分析] 图 7.11 展示标量表达式的分析。图 7.11(a) 回顾 3.3 节给出的定义,图 7.11(b) 给出相应实现。这些函数在由给定抽象前置条件描述的内存中求值表达式时,计算结果的一个过近似。我们注意到两种定义的形式非常相似,都像表达式的具体语义(图 7.3)一样遵循标量表达式的归纳结构:

- 对于常量,近似由函数 `val_cst` 给出。
- 对于变量,其值的近似通过函数 `read` 从非关系型抽象状态中读出。
- 二元算子的效应由函数 `val_binop` 过近似。

我们注意到该函数中每个情况都只使用 7.2 节定义的值抽象域的操作。这解释了为什么图 7.11(b) 的代码如此简洁。用另一个非关系型域替换符号抽象域不需要修改函数 `ai_expr`。另一方面,如 3.3 节所指出,使用关系型抽象域需要根本的结构改动和更复杂的算法。

#figc("7.11", [标量表达式的静态分析。(a) 定义;(b) 实现。], width: 84%, [
#codeblock[
#raw(block: true, lang: "text", ```
(a) Static analysis of expressions
[[c]]^# = lambda M^#. ...
[[x]]^# = lambda M^#. M^#(x)
[[e0 (+) e1]]^# = lambda M^#. [[e0]]^#(M^#) (+) [[e1]]^#(M^#)
```)
#v(0.25em)
#raw(block: true, lang: "ocaml", ```
(* ai_expr : expr -> nr_abs -> val_abs *)
let rec ai_expr e aenv =
  match e with
  | Ecst c -> val_cst c
  | Evar x -> read x aenv
  | Ebop (b, e0, e1) ->
      val_binop b (ai_expr e0 aenv) (ai_expr e1 aenv)
```)
]])

#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[条件测试的分析] 正如 3.3 节和 4.4.4 节所指出的,条件测试 $B$ 的分析由函数 $cal(F)_B$ 或 $"filter"_B$ 的抽象解释构成,它根据状态是否满足 $B$ 将其过滤。如 5.5.1 节所指出,它可以被视为对布尔表达式标准语义(图 7.4 回顾)的后向分析,并用从条件导出的信息来丰富抽象状态。因此,它的结构与 `ai_expr` 不同。图 7.12 中的函数 `ai_cond` 应用 7.2 节定义的函数 `val_sat`,计算满足条件 $B$ 的值的可靠过近似。若条件不可行则返回抽象状态 $bottom$,否则返回细化后的抽象状态。

#figc("7.12", [条件测试的静态分析代码。], width: 76%, [
#codeblock[
#raw(block: true, lang: "ocaml", ```
(* ai_cond : cond -> nr_abs -> nr_abs *)
let ai_cond (o, x, n) aenv =
  let v = read x aenv in
  write x (val_sat o n v) aenv

let cneg (o, x, n) = (* negate comparison *)
  match o with
  | Cinfeq -> (Csup, x, n)
  | Csup -> (Cinfeq, x, n)
```)
]])

== 基于组合式语义的静态分析

至此,我们已经实现了与抽象域相关的操作,以及分析表达式和条件的函数。基于这些,现在构造一个静态分析器:它输入程序和抽象前置条件(对于完整程序的开头通常定义为 $top$,表示该点没有可用信息),计算过近似所有程序行为的抽象后置条件。该分析实现 3.3 节的定义。

#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[命令的分析] 命令的抽象语义由一个函数组成,它输入抽象前置条件并返回过近似的抽象后置条件。在 3.3 节中它通过对语法的归纳定义。图 7.13(a) 回顾了该定义。函数 `ai_com` 的直接实现见图 7.13(b),也通过对语法的归纳进行。让我们更具体地讨论几种命令的情况。

当输入抽象元素表示空的内存状态集合时,分析立即返回 bottom 元素。

序列的分析归结为各子命令分析的复合,正如具体语义复合各子命令的语义一样。与具体语义一样,赋值命令的分析求值表达式并把结果写入变量对应的位置。与具体语义的唯一区别在于,表达式的求值发生在值抽象域中(使用 `ai_expr`),而不是在机器整数集合上。

条件命令的分析分三个阶段:首先对条件测试进行分析(对真、假两个分支分别对应布尔表达式及其否定);其次分析两个分支;最后应用抽象并算子 `ai_join`(在 7.2 节定义)。

#figc("7.13", [程序的抽象解释。(a) 抽象语义;(b) 抽象解释器代码。], width: 90%, [
#codeblock[
#raw(block: true, lang: "text", ```
(a) Abstract semantics of commands
[[skip]]^#(M^#) = M^#
[[c0; c1]]^#(M^#) = [[c1]]^#([[c0]]^#(M^#))
[[x := e]]^#(M^#) = M^#[x |-> [[e]]^#(M^#)]
[[x := input]]^#(M^#) = M^#[x |-> top]
[[if b then c0 else c1]]^#(M^#) =
    [[c0]]^#(F_b^#(M^#)) join^# [[c1]]^#(F_{not b}^#(M^#))
[[while b do c]]^#(M^#) =
    F_{not b}^#(lfp([[c]]^# o F_b^#, M^#))
```)
#v(0.25em)
#raw(block: true, lang: "ocaml", ```
(* postlfp : (nr_abs -> nr_abs) -> nr_abs -> nr_abs *)
let rec postlfp f a =
  let anext = f a in
  if nr_is_le anext a then a
  else postlfp f (nr_join a anext)
(* ai_com : com -> nr_abs -> nr_abs *)
let rec ai_com (l, c) aenv =
  if nr_is_bot aenv then aenv
  else
    match c with
    | Cskip -> aenv
    | Cseq (c0, c1) -> ai_com c1 (ai_com c0 aenv)
    | Cassign (x, e) -> write x (ai_expr e aenv) aenv
    | Cinput x -> write x val_top aenv
    | Cif (b, c0, c1) ->
        nr_join
          (ai_com c0 (ai_cond b aenv))
          (ai_com c1 (ai_cond (cneg b) aenv))
    | Cwhile (b, c) ->
        let f_loop = fun a -> ai_com c (ai_cond b a) in
        ai_cond (cneg b) (postlfp f_loop aenv)
```)
]])

循环命令的情况更复杂也更有趣。循环的分析需要计算一串抽象迭代序列,直到收敛(3.3.3 节)。为实现这一点,我们定义高阶函数 `postlfp`:它输入函数 $f$ 和抽象元素 $a$,检查 $(f a)$ 按抽象序是否小于 $a$;若是则终止;否则计算抽象并并递归调用自身以再计算一个迭代。循环的分析随后简单地使用这个函数:以函数 `f_loop` 作为参数调用它,该函数描述循环一次迭代的分析,包括条件测试的分析(要留在循环中条件应求值为真)和循环体的分析。当迭代返回循环头不变量时,对循环退出再次应用条件测试的分析(此时条件应求值为假)。

注意我们假定了高度有限的格,因此任何递增的迭代序列最终会稳定。于是抽象迭代可以使用 `ai_join`;如果去掉这一假定,就需要使用实现拓宽的函数 `ai_widen` 代替 `ai_join`。

至此,分析设计的实现就完成了。要分析一个程序,我们只需以要分析的程序和抽象前置条件为参数调用函数 `ai_com`。通常我们不假设初始状态的任何信息,让抽象前置条件为 top 元素。

如 3.3 节所述,这个静态分析函数很容易插桩,以同时累积任意程序点上可达状态的抽象。这一修改需要一个把标号映射到局部抽象状态的全局表,并支持两个函数:

- `storage_find : label -> nr_abs`(取回给定标号处记录的——可能为 bottom 的——抽象状态);
- `storage_add : label -> nr_abs -> unit`(更新给定标号处的抽象状态)。

于是,累积任意程序点上可达抽象状态只需在函数 `ai_com` 开头加一行:把参数 `aenv` 与之前关联到全局表中 $l$ 的元素做并:

#codeblock[
#raw(block: true, lang: "ocaml", ```
storage_add l (nr_join aenv (storage_find l))
```)
]

#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[优化抽象状态的表示] 到目前为止,我们有意识地选择了一种代码更简单但效率较低的表示。选择高效的数据结构对于实现高效的静态分析算法至关重要。

首先,抽象状态可以表示为聚合积(例 5.5)。目前我们让 bottom 抽象状态表示为 `val_bot` 元素的数组,这使得检测 bottom 很低效。相比之下,聚合积表示建议用和类型描述 `nr_abs`,一个情况表示 bottom 抽象状态,另一个情况表示非 bottom 抽象状态。

其次,对非 bottom 抽象状态使用数组结构会在 `write` 中造成低效的复制。实际的静态分析器会使用更高效的数据结构,例如持久化结构,来减轻这种复制的需要。

#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[改进分析] 在第 5 章中我们展示了几项高级静态分析技术。其中许多可以应用到本节展示的静态分析器,而不会给代码增加太多复杂度。

我们已经在 7.2 节和前面几段中讨论了如何用另一个抽象域替换上面使用的基本符号抽象:

- 使用另一个非关系型域只需对值抽象做局部修改,如图 7.10 所示。
- 使用关系型域则需要影响 `ai_expr` 和 `ai_cond` 的更全局修改。
- 使用具有无限链的抽象域,需要在函数 `postlfp` 中用拓宽算子 `ai_widen` 代替抽象并。

5.2 节介绍了几种循环分析技术,如循环展开、延迟拓宽和递减迭代。它们都可以在函数 `postlfp` 和 `ai_com` 内部实现。例如,下面的 `postlfp` 函数会把所有循环展开两次:

#codeblock[
#raw(block: true, lang: "ocaml", ```
let rec postlfp f a =
  let rec loop n a =
    if n = 0 then a
    else
      let anext = f a in
      if nr_is_le anext a then a
      else loop (n - 1) (nr_join a anext)
  in
  loop 2 a
```)
]

该函数使用累加器分别对展开的迭代和未展开的迭代求并,除此之外,它的行为与最初的 `postlfp` 版本完全相同。

== 基于转换式语义的静态分析

现在给出第二个版本分析的实现,它依赖第 4 章的转换式框架。

#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[执行一步的抽象解释] 首先讨论计算从某个控制点和抽象状态出发所有可能单步转换效应的函数实现。本质上,该函数过近似转换关系的效应,而该关系正是设计第 4 章所述分析的基础。函数 `ai_step` 见图 7.14。它输入三个参数:

- 对 $(l, c)$ 表示一个程序点(标号)及关联的命令。
- 标号 $l_"next"$ 表示命令 $c$ 之后的下一个程序点;当从控制状态 $l$ 出发的单步执行可能完成命令 $c$ 并跳转到下一条命令时,这很有用。
- 抽象元素 `aenv` 表示程序点 $l$ 处的当前抽象内存。

它输出一个由程序点与非关系型抽象内存元素组成的对的表;表中的每个对表示从 $(l, "aenv")$ 经过一步转换后的一个程序点,以及该转换之后内存的过近似。该函数是可靠的,因为它考虑了从 $(l, "aenv")$ 出发的所有可能单步转换。

函数 `ai_step` 对语句 $c$ 做情况分析。大多数情况实际上可以直接对应 7.4 节中函数 `ai_com` 定义里的情况:

- skip 命令、赋值命令和输入命令归结为单步转换,因此分析方式与 7.4 节完全相同。
- 条件命令开头处的一步转换归结为测试求值和随后的分支;因此分析只需对两个分支分别应用条件测试分析函数 `ai_cond`,并返回由各分支第一个标号及相应新抽象状态组成的对。
- 循环语句的情况与条件命令非常相似;唯一区别是:为真时分支到循环头,为假时分支到下一条语句。

函数 `ai_step` 使用了 7.4 节定义的 `ai_com` 所用的全部基本函数。事实上,赋值语句的分析依赖同一个函数 `ai_expr` 来分析表达式,条件的分析也由同一个函数 `ai_cond` 完成。因此两种分析共享大部分代码。

#figc("7.14", [转换关系的抽象。], width: 88%, [
#codeblock[
#raw(block: true, lang: "ocaml", ```
(* ai_step : com -> label -> nr_abs
 *        -> (label * nr_abs) list *)
let rec ai_step (l, c) lnext aenv =
  match c with
  | Cskip -> [ (lnext, aenv) ]
  | Cseq (c0, c1) -> ai_step c0 (fst c1) aenv
  | Cassign (x, e) ->
      [ (lnext, write x (ai_expr e aenv) aenv) ]
  | Cinput x ->
      [ (lnext, write x val_top aenv) ]
  | Cif (b, c0, c1) ->
      [ (fst c0, ai_cond b aenv);
        (fst c1, ai_cond (cneg b) aenv) ]
  | Cwhile (b, c) ->
      [ (fst c, ai_cond b aenv);
        (lnext, ai_cond (cneg b) aenv) ]
```)
]])

#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[全局迭代函数] 为在抽象中计算任意长步序列的效应,需要对函数 `ai_step` 进行迭代。在第 4 章中这是用工作表算法完成的。因此,我们现在给出该算法的一个实现,见图 7.15。该函数过程如下:

- 它初始化全局表 `global_tbl`,用于存储与被分析程序各程序点(标号)关联的抽象状态。开始时该结构只在入口标号 $l$ 处存有一个不变量;随后每当分析访问某程序点时更新它。
- 它用入口程序标号初始化工作表 `wlist`;每当分析访问一个新的、尚未计算稳定不变量的控制状态时,也更新该结构。
- 然后它从工作表中取出一个程序标号 $l$,并执行从 $l$ 出发的所有转换的分析:
  - 取回 $l$ 处对应的命令 $c$ 和当前抽象内存 `aenv`。
  - 使用上一段展示的函数 `ai_step` 计算从该点出发的所有可能转换。
  - 对列表的每个元素 $(l_"next", "apost")$,检查新的抽象内存是否包含于此标号处先前已知的抽象内存。若是,则 $l_"next"$ 无需放回工作表;否则把 $l_"next"$ 加入工作表并更新该程序标号处的抽象内存。

#figc("7.15", [转换式语义的抽象解释:全局迭代器。], width: 88%, [
#codeblock[
#raw(block: true, lang: "ocaml", ```
(* ai_iter : prog -> nr_abs -> unit *)
let ai_iter p aenv =
  let (l, c) = first p in
  invs := I.add l aenv I.empty;
  let wlist = T.create () in
  T.add l wlist;
  while not (T.is_empty wlist) do
    let l = T.pop wlist in
    let c = find p l in
    let lnext = next p l in
    let aenv = I.find l !invs in
    let aposts = ai_step (l, c) lnext aenv in
    List.iter
      (fun (lnext, apost) ->
         let old_apost = storage_find lnext in
         if not (nr_is_le apost old_apost) then
           let new_apost = nr_join old_apost apost in
           invs := I.add lnext new_apost !invs;
           T.add lnext wlist
      ) aposts
  done
```)
]])

当函数 `ai_iter` 终止时,工作表为空,这意味着分析在所有标号(程序点)处都已稳定,因此 `global_tbl` 存储了所有可能到达程序中每个标号(程序点)的内存状态的可靠过近似。

注意,图 7.15 的实现与图 4.5 的算法之间有一些差距,但两者的等价性很容易看出。表面上的差异源于图 4.5 的算法是宏观的,而图 7.15 的实现是微观的。图 4.5 中的一次迭代访问工作表中的所有程序标号,并构造新的待访问标号工作表用于下一次迭代;而图 7.15 中的一次迭代从工作表中选出一个标号并访问它,新标号被加入工作表。图 4.5 中的 $F^sharp$ 部分也是宏观的,它对工作表中的所有标号做单步转换,按标号对结果分组,并在每个标号处把所有结果并成一个抽象内存。图 7.15 的实现与 $F^sharp$ 效果相同,只是它是微观的:从一个标号做单步转换,并把单步转换产生的内存与后继标号处已有的内存求并。

正如上面指出的,由组合式语义和转换式语义导出的静态分析实现在大部分代码上共享。主要区别在于处理迭代的方式。前者的迭代局限于循环分析,而其他语句的分析归结为函数复合;因此函数 `ai_com` 在需要分析循环时局部调用 `postlfp`。后者的迭代是全局的,主要分析函数是工作表迭代函数 `ai_iter`,它对每个转换的分析调用 `ai_step`。

#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[分析的改进] 与 7.4 节一样,图 7.14 和 7.15 所示分析的实现可以在很多方面改进。

由于所有与抽象域相关的代码都与 7.4 节的分析共享,向更具表达力的抽象域的任何改动都以相同的方式进行。若切换到具有无限链的域,则需要在迭代函数 `ai_iter` 中使用拓宽算子代替 `nr_join`。

与迭代策略相关的优化应在 `ai_iter` 函数内部完成。例如,展开(5.2.1 节)等技术应集成在那里。类似地,当使用拓宽算子且只在特定点应用它时,拓宽点的选择也应在该函数中进行。
