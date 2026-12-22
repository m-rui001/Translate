#import "../template.typ": *

#chead("附录 B","可靠性证明")

本附录包含第 3、4 章定理的证明。

== B.1 伽罗瓦连接的性质

本节证明 3.2.1 节列出的伽罗瓦连接的基本性质。

#thm("B.1", title: "伽罗瓦连接的性质")[
设 $(C, subset.eq)$ 和 $(A, prec.eq)$ 分别是具体域和抽象域,具有构成伽罗瓦连接(定义 3.5)的抽象函数 $alpha$ 和具体化函数 $gamma$:
$forall c in C, forall a in A, quad alpha(c) prec.eq a <==> c subset.eq gamma(a)$
则以下性质成立:

- $forall c in C, c subset.eq gamma(alpha(c))$(或等价地,$"id" subset.eq gamma compose alpha$);
- $forall a in A, alpha(gamma(a)) prec.eq a$(或等价地,$alpha compose gamma prec.eq "id"$);
- $gamma$ 和 $alpha$ 单调;且
- 若 $C$ 和 $A$ 都是 CPO(任意链有最小上界),则 $alpha$ 连续。
]

#proof[
假定伽罗瓦连接存在,逐项证明:

*$"id" subset.eq gamma compose alpha$*:令 $c$ 是具体元素。由序关系 $prec.eq$ 的自反性,有 $alpha(c) prec.eq alpha(c)$。由伽罗瓦连接定义,$c subset.eq gamma(alpha(c))$。

*$alpha compose gamma prec.eq "id"$*:令 $a$ 是抽象元素。由序关系 $subset.eq$ 的自反性,有 $gamma(a) subset.eq gamma(a)$。由伽罗瓦连接定义,$alpha(gamma(a)) prec.eq a$。

*$gamma$ 单调*:假定 $c_0, c_1$ 是具体元素且 $c_0 subset.eq c_1$。由于 $"id" subset.eq gamma compose alpha$,有 $c_0 subset.eq c_1 subset.eq gamma(alpha(c_1))$。于是由伽罗瓦连接定义,$alpha(c_0) prec.eq alpha(c_1)$。

*$alpha$ 单调*:假定 $a_0, a_1$ 是抽象元素且 $a_0 prec.eq a_1$。由于 $alpha compose gamma prec.eq "id"$,有 $alpha(gamma(a_0)) prec.eq a_0 prec.eq a_1$。于是由伽罗瓦连接定义,$gamma(a_0) subset.eq gamma(a_1)$。

*$alpha$ 连续*:令 $S$ 是 $C$ 中的链。由于 $C$ 是 CPO,最小上界 $union S$ 在 $C$ 中存在。由于 $alpha$ 单调,对链 $S$ 中所有元素 $x$,有 $alpha(x) prec.eq alpha(union S)$,因此 $union alpha(S) prec.eq alpha(union S)$。函数 $gamma compose alpha$ 单调,故把链变为链;于是 ${gamma(alpha(c)) mid c in S}$ 是链并在 CPO $C$ 中有最小上界。此外 $"id" subset.eq gamma compose alpha$;因此 $union S subset.eq union {gamma(alpha(c)) mid c in S} = gamma(alpha(union S))$。函数 $gamma$ 单调,且对链 $S$ 中每个元素 $c$,有 $alpha(c) prec.eq union alpha(S)$ 且因此 $gamma(alpha(c)) subset.eq gamma(union alpha(S))$。因此 $gamma(alpha(union S)) subset.eq gamma(union alpha(S))$。

复合上述两个不等式得 $union S subset.eq gamma(union alpha(S))$。由伽罗瓦连接定义,这蕴含 $alpha(union S) prec.eq union alpha(S)$。因此 $alpha(union S) = union alpha(S)$。证毕。
]

== B.2 第 3 章的可靠性证明

本节展示如何建立基本抽象解释器(如第 3 章所述分析)的可靠性,该证明原理可推广到许多其他静态分析器。下面每个小节形式化第 3 章主要定理之一的证明。这些定理共同建立组合式风格设计的非关系型抽象解释器(即基于组合式语义)的可靠性,前提是值域操作可靠(如 3.3 节定义)。

#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[B.2.1 表达式抽象解释的可靠性] 本节考虑定理 3.2,先回顾它。

#thm("B.2", title: "表达式抽象解释的可靠性")[
对所有表达式 $E$,对所有非关系型抽象元素 $M^\#$,以及所有满足 $m in gamma(M^\#)$ 的内存状态 $m$:
$op(|->|)E op(|->|)(m) in gamma_V(op(|->|)E op(|->|)^\#(M^\#))$
]

#proof[
证明对表达式结构归纳进行。确实,表达式是归纳定义的,因此可应用附录 A.3 所示的归纳证明原理对所有表达式证明该性质。为此,考虑每种表达式,并假定性质对所有子表达式成立,如下证明每种情况。

*常量表达式*:假定 $E$ 是由值 $n$ 定义的常量表达式。则 $op(|->|)E op(|->|)(m)=n$,$op(|->|)E op(|->|)^\#(M^\#)=phi_V(n)$。由值抽象域操作 $phi_V$ 的定义(如 3.3.1 节所述),$n in gamma_V(phi_V(n))$,本情况得证。

*变量表达式*:假定 $E$ 是读取变量 $x$ 的表达式。则 $op(|->|)E op(|->|)(m)=m(x)$,$op(|->|)E op(|->|)^\#(M^\#)=M^\#(x)$。按假定 $m in gamma(M^\#)$;因此 $m(x) in gamma_V(M^\#(x))$,本情况得证。

*二元算子应用于两个子表达式*:假定 $E$ 形如 $E_0 dot.o E_1$,其中 $E_0$ 和 $E_1$ 是子表达式,$dot.o$ 是二元算子。由于对表达式结构归纳,假定定理对 $E_0$ 和 $E_1$ 成立。因此归纳假设蕴含对所有 $i in {0,1}$,$op(|->|)E_i op(|->|)(m) in gamma_V(op(|->|)E_i op(|->|)^\#(M^\#))$。于是 $op(|->|)E op(|->|)(m) = f_dot.o(op(|->|)E_0 op(|->|)(m), op(|->|)E_1 op(|->|)(m))$ 且 $op(|->|)E op(|->|)^\#(M^\#) = op(|->|)E_0 op(|->|)^\#(M^\#) dot.o^\# op(|->|)E_1 op(|->|)^\#(M^\#)$。由归纳假设和值抽象域操作 ${dot.o}^\#$ 的可靠性定义(如 3.3.1 节所述),得 $f_dot.o(op(|->|)E_0 op(|->|)(m), op(|->|)E_1 op(|->|)(m)) in gamma_V(op(|->|)E_0 op(|->|)^\#(M^\#) dot.o^\# op(|->|)E_1 op(|->|)^\#(M^\#))$。本情况证毕。
]

*评论* 该证明很好地展示分析如何推进,并在表达式分析过程中逐步保持可靠性:归纳情况依赖过近似每个具体程序执行步效应的操作;此外,基本情况也设计为从可靠的过近似开始。对常量和二元运算的表示,我们依赖底层值抽象域操作的可靠性。这实际上是第 3、4 章方法的关键特征:这些操作的可靠性可对我们实际分析中可能使用的每个值域分别证明;因此在证明模块化方面获得与第 7 章实现模块化相同的好处。

由于这一依赖,可以认为证明很大部分需要在值抽象域层次完成。这确实正确,且这部分的证明严重依赖抽象值的表示及操作它们的算法。我们只给出几个例子和一般指南:

- 当值抽象域的抽象格有限时,操作的正确性可由直接情况分析证明。
- 当有多种抽象值时,情况分析往往有帮助和/或必要;例如在区间域情况下,二元运算的可靠性可通过分别考虑 $bot$ 与非 $bot$ 抽象值证明。
- 基本情况往往可由简单算术论证证明,例如基于区间算术。

#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[B.2.2 条件抽象解释的可靠性] 现在考虑条件表达式分析的可靠性定理(定理 3.3)。

#thm("B.3", title: "条件抽象解释的可靠性")[
对所有条件表达式 $B$,对所有非关系型抽象元素 $M^\#$,以及所有满足 $m in gamma(M^\#)$ 的内存状态 $m$:若 $op(|->|)B op(|->|)(m)="true"$,则 $m in gamma(cal(F)_B^\#(M^\#))$。
]

#proof[
令 $B$ 是条件表达式,$M^\#$ 是抽象状态,$m in gamma(M^\#)$ 且 $op(|->|)B op(|->|)(m)="true"$。按定义,值抽象域的操作 $cal(F)_B^\#$ 假定可靠;因此 $cal(F)_B(gamma(M^\#)) subset.eq gamma(cal(F)_B^\#(M^\#))$,其中 $cal(F)_B(M) = {m in M mid op(|->|)B op(|->|)(m)="true"}$。由于 $op(|->|)B op(|->|)(m)="true"$,$m$ 属于 $cal(F)_B(gamma(M^\#))$。证毕。
]

*评论* 该证明严重依赖过滤操作的可靠性,正如附录 B.2.1 中表达式抽象解释可靠性证明依赖底层值抽象域的操作。

#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[B.2.3 抽象并算子的可靠性] 本节给出定理 3.4 的证明,这里先回顾它。

#thm("B.4", title: "抽象并的可靠性")[
设 $M_0^\#$ 和 $M_1^\#$ 是两个抽象状态,则下列包含关系成立:
$gamma(M_0^\#) union gamma(M_1^\#) subset.eq gamma(M_0^\# join^\# M_1^\#)$
]

#proof[
只证明 $gamma(M_0^\#) subset.eq gamma(M_0^\# join^\# M_1^\#)$,另一不等式对称可类似证明。令 $m in gamma(M_0^\#)$。为证明 $m in gamma(M_0^\# join^\# M_1^\#)$,需对任意变量 $x$ 建立 $m(x) in gamma_V((M_0^\# join^\# M_1^\#)(x))$。由 $join^\#$ 的定义,$(M_0^\# join^\# M_1^\#)(x) = M_0^\#(x) join_V^\# M_1^\#(x)$。$join_V^\#$ 的可靠性保证 $m(x) in gamma_V(M_0^\#(x) join_V^\# M_1^\#(x))$,证毕。
]

*评论* 如前面小节,非关系型域中操作的可靠性来自值抽象域中操作 $join_V^\#$ 的可靠性。该操作通常可通过值抽象域元素上的情况分析和/或基本算术推理证明可靠。

#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[B.2.4 带拓宽的抽象迭代] 本节证明定理 3.5。

#thm("B.5", title: "带拓宽的抽象迭代")[
假定 $nabla$ 是非关系型抽象域 $A$ 上的拓宽算子,$F^\#$ 是从 $A$ 到自身的函数。则下面的算法终止并返回抽象元素 $M_"lim"^\#$:

算法:给定 $M^\#$,令 $T := M^\#$, $R := bot$;当 $R not prec.eq T$ 时,令 $R := T$,$T := T nabla F^\#(T)$;返回 $T$。

此外,若假定 $F : M -> M$ 连续,且按逐点包含满足 $F compose gamma subset.eq gamma compose F^\#$(即对所有抽象元素 $M^\#$,有 $gamma(F^\#(M^\#))$ 包含 $F(gamma(M^\#))$),则下式成立:
$"lfp" F subset.eq gamma(M_"lim"^\#)$
]

#proof[
先证明终止部分,它蕴含极限元素 $M_"lim"^\#$ 存在;然后证明极限的可靠性。

算法中的循环本质上计算如下序列:

$T_0 = M^\#, quad T_(n+1) = T_n nabla F^\#(T_n)$

确实,在循环体的第 $n$ 次迭代,$T$ 存储 $T_n$,$R$ 存储 $T_(n-1)$。由拓宽算子的定义(定义 3.11),且由于假定 $nabla$ 是拓宽,该序列最终稳定。这意味着存在秩 $n$ 使两个迭代相等,于是循环退出条件成立。因此算法终止,$M_"lim"^\# = T_N$ 良定义。

现在考虑可靠性。为建立可靠性,先证明如下包含关系:

$F^n(gamma(M^\#)) subset.eq gamma(T_n)$

这可对 $n$ 归纳证明:若 $n=0$,则 $T_0 = M^\#$,故两边都等于 $gamma(M^\#)$(其中 初始迭代 $n=0$ 时为空),性质成立。假定性质在秩 $n$ 成立,证明在秩 $n+1$ 成立。由于 $F$ 单调(因其连续),且由归纳假设及 $nabla$ 过近似集合并,导出
$F^(n+1)(gamma(M^\#)) = F(F^n(gamma(M^\#))) subset.eq F(gamma(T_n)) subset.eq gamma(F^\#(T_n)) subset.eq gamma(T_n nabla F^\#(T_n)) = gamma(T_(n+1))$。

上面已证明抽象迭代序列最终稳定,即最终收敛。令 $N$ 为达到极限的秩。上述不等式蕴含对任意秩 $k >= N$,
$F^k(gamma(M^\#)) subset.eq gamma(T_N)$。

因此 $"lfp" F subset.eq gamma(M_"lim"^\#)$。证毕。
]

*评论* 该证明对抽象迭代序列的终止与可靠性证明很有代表性:首先基于拓宽性质建立收敛和极限存在;其次把抽象层次执行的计算与具体语义定义联系起来以证明可靠性。第二部分实际上与本附录其他可靠性证明很相似,因为它依赖所应用操作(即 $F^\#$ 和 $nabla$)的可靠性。

#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[B.2.5 命令抽象解释的可靠性] 最后证明主要可靠性定理,它陈述程序分析将总是产生程序行为的过近似(定理 3.6)。

#thm("B.6", title: "可靠性")[
对所有命令 $C$ 和所有抽象状态 $M^\#$,计算 $op(|->|)C op(|->|)^\#(M^\#)$ 终止,且
$op(|->|)C op(|->|)(gamma(M^\#)) subset.eq gamma(op(|->|)C op(|->|)^\#(M^\#))$。
]

#proof[
程序命令是归纳定义的,因此证明也不出意料地对语法归纳进行,并遵循具体语义(图 3.4)和抽象语义(图 3.11)定义的结构。$M^\# = bot$ 的情况单独处理,此时分析返回 $bot$;这显然可靠,因为具体语义也把 $gamma(bot)=emptyset$ 映射到自身。

现在假定 $M^\# != bot$,考虑每种命令情况:

*$C$ 是 skip 语句*:则 $op(|->|)C op(|->|)(gamma(M^\#)) = gamma(M^\#) = gamma(op(|->|)C op(|->|)^\#(M^\#))$,性质平凡成立。

*$C$ 是序列*:假定性质对 $C_0$ 和 $C_1$ 成立,证明对 $C$ 成立。在该假定下,定理 3.1 适用并证明该性质。

*$C$ 是赋值 $x := E$*:令 $m in gamma(M^\#)$。需要证明 $"update"(m, x, op(|->|)E op(|->|)(m)) in gamma("update"^\#(M^\#, x, op(|->|)E op(|->|)^\#(M^\#)))$。由表达式分析的可靠性(定理 3.2),导出 $op(|->|)E op(|->|)(m) in gamma_V(op(|->|)E op(|->|)^\#(M^\#))$。由 $gamma$ 的定义,这意味着赋值分析可靠。

*$C$ 是输入语句 $"input"(x)$*:该情况与标准赋值类似;确实,唯一区别是具体中 $x$ 可被赋任意值,而抽象中它被映射到 $top_V$。注意到 $top_V$ 描述任意可能值,故对普通赋值命令提供的论证在这里同样适用。

*$C$ 是条件语句 $"if"(B){C_0}"else"{C_1}$*:假定性质对 $C_0$ 和 $C_1$ 成立,证明对 $C$ 成立:
$op(|->|)C op(|->|)(gamma(M^\#)) = op(|->|)C_0 op(|->|)(cal(F)_B(gamma(M^\#))) union op(|->|)C_1 op(|->|)(cal(F)_(not B)(gamma(M^\#)))$
$subset.eq gamma(op(|->|)C_0 op(|->|)^\#(cal(F)_B^\#(M^\#))) union gamma(op(|->|)C_1 op(|->|)^\#(cal(F)_(not B)^\#(M^\#)))$
$subset.eq gamma(op(|->|)C_0 op(|->|)^\#(cal(F)_B^\#(M^\#)) join^\# op(|->|)C_1 op(|->|)^\#(cal(F)_(not B)^\#(M^\#)))$。

*$C$ 是循环语句 $"while"(B){C_0}$*:假定性质对 $C_0$ 成立,证明它对 $C$ 也成立。为此证明如下包含关系(注意因已知 $cal(F)_(not B)^\#$ 可靠,它蕴含 $C$ 分析的可靠性):
$cal(F)_(not B)(op(|->|)C_0 op(|->|)_P^\#(cal(F)_B^\#("lfp" lambda a. op(|->|)C_0 op(|->|)^\#(cal(F)_B^\#(a)), M^\#))) subset.eq gamma(cal(F)_(not B)^\#(op(|->|)C_0 op(|->|)^\#(cal(F)_B^\#("lfp" ...)))))$。

为证明该包含关系,需要应用定理 3.5(证明见附录 B.2.4),对 $F$ 和 $F^\#$ 作如下定义:

$F = op(|->|)C_0 op(|->|) compose cal(F)_B, quad F^\# = op(|->|)C_0 op(|->|)^\# compose cal(F)_B^\#$。

首先建立定理的假定:第一,$F compose gamma subset.eq gamma compose F^\#$;确实,$cal(F)_B$ 可靠,$cal(F)_(not B)^\#$ 也可靠? 实际上由归纳假设 $op(|->|)C_0 op(|->|)^\#$ 可靠。第二,函数 $op(|->|)C_0 op(|->|)_P compose cal(F)_B$ 连续;确实,$cal(F)_B$ 连续(平凡的集合性质),且 $op(|->|)C_0 op(|->|)_P$ 连续(这需要对命令语法归纳证明;证明平凡但稍长,故省略)。因此定理 3.5 适用。证毕。
]

*评论* 尽管可靠性证明相当长,它实际由一系列很容易的步骤组成,只是封装了前面的定理。此外,若切换到关系型抽象域,该定理的证明保持不变;那种情况下只有基本操作正确性证明不同。类似地,若用额外构造扩充语言,该证明大部分可复用,只需为额外语言构造添加情况。

== B.3 第 4 章的可靠性证明

我们证明定理 4.2、4.3 和 4.4。证明依赖伽罗瓦连接的一些性质,它们在附录 B.1 中列出并证明。

#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[B.3.1 有限高度域上的转换式静态分析] 证明定理 4.2,这里先回顾它。

#thm("B.7", title: [$F^\#$ 的正确静态分析])[
给定程序,令 $F$ 和 $F^\#$ 如 4.2.3 节定义。若 $S^\#$ 高度有限($S^\#$ 中每条链有限),且 $F^\#$ 单调或扩张,则
$union_(i >= 0) F^\#(i)(bot^\#)$
有限可计算且过近似 $"lfp" F$:
$"lfp" F subset.eq gamma(union_(i >= 0) F^\#(i)(bot^\#))$。
]

#proof[
证明结构如下:

首先注意 $union_(i >= 0) F^\#(i)(bot^\#)$ 在 CPO $S^\#$ 中存在,因为 $F^\#$ 单调或扩张蕴含序列 $bot^\#, F^\#(bot^\#), dots$ 是链。

*(证明 B.1)* 由条件 $"Step" compose gamma subset.eq gamma compose "Step"^\#$ 推出 $"Step" compose gamma subset.eq gamma compose "Step"^\#$。回顾 $F = "Step" compose op(|->|)_P$ 且 $F^\# = "Step"^\# compose op(|->|)_P^\#$。注意 $op(|->|)_P^\# compose gamma subset.eq gamma compose op(|->|)_P^\#$? 实际上 $("id", join^\#) compose pi^\# compose op(|->|)^\# subset.eq op(|->|)_P^\# compose gamma$? 因为偏序 $prec.eq$ 是逐标号的,且 $(("id", join^\#) compose pi)$ 操作按标号划分结果集并返回每个划分中抽象内存的安全上界。因此
$F compose gamma = "Step" compose op(|->|)_P compose gamma subset.eq "Step" compose gamma compose op(|->|)_P^\# subset.eq gamma compose "Step"^\# compose op(|->|)_P^\# = gamma compose F^\#$。

*(证明 B.2)* 由 $F compose gamma subset.eq gamma compose F^\#$ 通过对 $n$ 归纳推出
$F^n(bot) subset.eq gamma(F^\#(n)(bot^\#))$。
基础情况 $n=0$ 成立,因为 $F^0(bot)=bot$。对归纳情况,假定 $F^n(bot) subset.eq gamma(F^\#(n)(bot^\#))$。则因 $F$ 单调(因其连续),
$F^(n+1)(bot) = F(F^n(bot)) subset.eq F(gamma(F^\#(n)(bot^\#))) subset.eq gamma(F^\#(F^\#(n)(bot^\#))) = gamma(F^\#(n+1)(bot^\#))$。

*(证明 B.3)* 由 $forall n, F^n(bot) subset.eq gamma(Y_n)$ 证明最终目标:注意 $union_(i >= 0) F^i(bot)$ 存在,因为序列 $(F^i(bot))_(i >= 0)$ 是 CPO $P(S)$ 中的链;而 $union_(i >= 0) F^\#(i)(bot^\#)$ 也在 CPO $S^\#$ 中存在,因为 $(F^\#(i)(bot^\#))_(i >= 0)$ 是链且 $gamma$ 单调蕴含 $(gamma(F^\#(i)(bot^\#)))_(i >= 0)$ 是链。因此由 $F^n(bot) subset.eq gamma(F^\#(n)(bot^\#))$ 推出
$"lfp" F = union_(i >= 0) F^i(bot) subset.eq union_(i >= 0) gamma(F^\#(i)(bot^\#)) = gamma(union_(i >= 0) F^\#(i)(bot^\#))$。
证毕。
]

#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[B.3.2 带拓宽的转换式静态分析] 证明定理 4.3,这里先回顾它。

#thm("B.8", title: [$F^\#$ 与拓宽算子 $nabla$ 的正确静态分析])[
给定程序,令 $F$ 和 $F^\#$ 如 4.2.3 节定义。令 $nabla$ 是定义 3.11 所定义的拓宽算子。则下列链 $Y_0 prec.eq Y_1 prec.eq dots$
有限,且其最后一个元素 $Y_"lim"$ 过近似 $"lfp" F$。
]

#proof[
第一,序列 $(Y_i)_(i >= 0)$ 是链。拓宽算子的第一个条件 $bot^\# nabla x = x$? 实际上 $Y_0 = bot^\#$, $Y_(i+1) = Y_i nabla F^\#(Y_i)$,故 $Y_i prec.eq Y_(i+1)$。因此 $Y_i prec.eq Y_"lim"$。

第二,由拓宽算子的第二个条件,链 $(Y_i)_(i >= 0)$ 有限稳定。令最后元素为 $Y_"lim"$。

我们对 $n$ 归纳证明
$F^n(bot) subset.eq gamma(Y_"lim"^\#)$,
这由于 $Y_"lim"$ 是 $(Y_i)_i$ 的最大元素,$F^n(bot) subset.eq gamma(Y_n) subset.eq gamma(Y_"lim"^\#)$。

*(证明 B.4)* 基础情况 $n=0$ 显然。对归纳情况,假定 $F^n(bot) subset.eq gamma(Y_"lim"^\#)$。则
$F^(n+1)(bot) = F(F^n(bot)) subset.eq F(gamma(Y_"lim"^\#)) subset.eq gamma(F^\#(Y_"lim"^\#)) subset.eq gamma(Y_"lim"^\# nabla F^\#(Y_"lim"^\#)) = gamma(Y_"lim"^\#)$,
其中最后等式因为 $Y_"lim"$ 是稳定点,即 $Y_"lim"^\# nabla F^\#(Y_"lim"^\#) = Y_"lim"^\#$。证毕。
]

#text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[B.3.3 转换式静态分析的使用示例] 现在证明定理 4.4,这里先回顾它。

#thm("B.9", title: [$op(->)^\#$ 的可靠性])[
考虑 4.4.2 节的单步转换关系及其 4.4.4 节的抽象版本。若语义算子满足可靠性性质
$op(|->|)^\# op(->) subset.eq op(->) gamma$,
则
$op(|->|)^\#(op(->)^\#) subset.eq gamma compose op(->)$。
($times$ 是两个集合的笛卡尔积算子。)
]

#proof[
不失一般性,考虑单元素集合 ${(l, m^\#)} in S^\#$ 并证明结论对该集合成立。对 $l$ 标号处命令做情况分析。

*$"if" B C_1 C_2$ 情况*:
$op(->)^\#(l, m^\#) = {(l_1, cal(F)_B^\#(m^\#)), (l_2, cal(F)_(not B)^\#(m^\#))}$,
其中 $l_1, l_2$ 是分支入口标签。由条件过滤可靠性,$cal(F)_B(gamma(m^\#)) subset.eq gamma(cal(F)_B^\#(m^\#))$ 且 $cal(F)_(not B)(gamma(m^\#)) subset.eq gamma(cal(F)_(not B)^\#(m^\#))$。于是包含关系成立。

*$x := E$ 情况*:
$op(->)^\#(l, m^\#) = {(l', "update"^\#(m^\#, x, op(|->|)E op(|->|)^\#(m^\#)))}$,
而具体转换为 $op(->)(l, m) = {(l', "update"(m, x, op(|->|)E op(|->|)(m)))}$。由表达式求值可靠性和更新操作可靠性得结果。

其他情况类似成立。证毕。
]

*评论* 证明的底层结构相当简单。注意 $op(->)$ 和 $op(->)^\#$ 是语义算子的复合,两者彼此同态。唯一区别是所涉及算子:$op(->)$ 使用具体算子,$op(->)^\#$ 使用其抽象对应物。上面每种情况的证明基本上是以不同形式重述如下证明:若每对具体算子及其抽象算子满足可靠性性质,则它们的同态复合对保持可靠性性质。

复合上的可靠性保持是大多数抽象解释所具有的常见性质。例如该性质也出现在组合式风格抽象解释中(定理 3.1)。
