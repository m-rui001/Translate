#import "../template.typ": *

= 数据结构
<chap:ds>

在计算机科学中，数据结构是一种用于组织、存储和访问数据的专门格式。从数学上看，数据结构构成一种所谓的代数结构：它由一个集合以及作用于该集合的函数组成。在本章中，我们回顾如何将数据结构融入可微程序，重点关注列表和字典。

== 列表
<ds:lists>
列表是元素构成的有序序列。我们只考虑所有元素都属于同一值空间 $cal(V)$ 的列表。形式上，我们将取值于 $cal(V)$ 的固定长度 $K$ 的列表记为一个 $K$ 元组 $ bold(l) colon.eq \( bold(l)_1 \, dots.h \, bold(l)_K \) in cal(L)_K \( cal(V) \) $ 其中每个 $bold(l)_i in cal(V)$，且 $ cal(L)_K \( cal(V) \) colon.eq cal(V)^K = underbrace(cal(V) times dots.h times cal(V), K upright(" times")) . $

=== 基本操作
<基本操作>
#heading(level: 4, numbering: none)[获取值]
<获取值>
我们首先介绍如何从列表 $bold(l) in cal(L)_K \( cal(V) \)$ 中检索值。我们定义函数 $upright(l i s t . g e t) : cal(L)_K \( cal(V) \) times \[ K \] arrow.r cal(V)$ 为 $ upright(l i s t . g e t) \( bold(l) \, i \) colon.eq bold(l)_i . $ 该函数关于 $bold(l) in cal(L)_K \( cal(V) \)$ 是连续且可微的，但关于 $i in \[ K \]$ 则不然，因为 $i$ 是离散变量。在 $cal(V) = bb(R)$ 的特殊情形下，$cal(L)_K \( cal(V) \)$ 等价于 $bb(R)^K$，因此我们可以写成 $ upright(l i s t . g e t) \( bold(l) \, i \) = chevron.l bold(l) \, bold(e)_i chevron.r \, $ 其中 ${ bold(e)_1 \, dots.h \, bold(e)_K }$ 是 $bb(R)^K$ 的标准基。

#heading(level: 4, numbering: none)[设置值]
<设置值>
我们现在介绍如何替换列表 $bold(l) in cal(L)_K \( cal(V) \)$ 中的值。我们定义函数 $upright(l i s t . s e t) : cal(L)_K \( cal(V) \) times \[ K \] times cal(V) arrow.r cal(L)_K \( cal(V) \)$ 为 $ \[ upright(l i s t . s e t) \( bold(l) \, i \, bold(v) \) \]_j colon.eq cases(delim: "{", bold(v) & upright(" 若 ") i = j, bold(l)_j & upright(" 若 ") i eq.not j) \, $ 其中 $j in \[ K \]$。本着函数式编程的精神，即使只修改了单个元素，该函数也会返回#strong[整个]新列表。同样，该函数关于 $bold(l) in cal(L)_K \( cal(V) \)$ 和 $bold(v) in cal(V)$ 是连续且可微的，但关于 $i in \[ K \]$ 则不然。在 $cal(V) = bb(R)$ 的特殊情形下，给定列表 $bold(l) = \( l_1 \, dots.h \, l_K \)$，我们可以通过 $ upright(l i s t . s e t) \( bold(l) \, i \, v \) = bold(l) + \( v - l_i \) bold(e)_i . $ 来设置值 $v in bb(R)$。也就是说，我们在 $bold(l)$ 中位置 $i in \[ K \]$ 处减去旧值 $l_i$ 并加上新值 $v$。

#heading(level: 4, numbering: none)[实现]
<实现>
固定长度的列表可以实现为#strong[数组]，它支持对单个元素的 $O \( 1 \)$ 随机访问。数组的硬件对应物是随机访问存储器（RAM），其中内存可以按地址（位置）检索。

=== 变长列表上的操作
<变长列表上的操作>
到目前为止，我们关注的是固定长度 $K$ 的列表。现在我们把注意力转向变长列表，其大小可以随时间减少或增加。除了 $upright(l i s t . g e t)$ 和 $upright(l i s t . s e t)$ 函数之外，它们还支持能够改变列表大小的函数。

#heading(level: 4, numbering: none)[初始化列表]
<初始化列表>
为了初始化一个列表，我们定义 $upright(l i s t . i n i t) : cal(V) arrow.r cal(L)_1 \( cal(V) \)$ 为 $ upright(l i s t . i n i t) \( bold(v) \) colon.eq \( bold(v) \) \, $ 其中我们用 $\( bold(v) \)$ 表示一个 $1$ 元组。

#heading(level: 4, numbering: none)[推入值]
<推入值>
为了在左侧或右侧添加新值，我们定义 $upright(l i s t . p u s h L e f t) : cal(L)_K \( cal(V) \) times cal(V) arrow.r cal(L)_(K + 1) \( cal(V) \)$ 为 $ upright(l i s t . p u s h L e f t) \( bold(l) \, bold(v) \) colon.eq \( bold(v) \, bold(l)_1 \, dots.h \, bold(l)_K \) . $ 并定义 $upright(l i s t . p u s h R i g h t) : cal(L)_K \( cal(V) \) times cal(V) arrow.r cal(L)_(K + 1) \( cal(V) \)$ 为 $ upright(l i s t . p u s h R i g h t) \( bold(l) \, bold(v) \) colon.eq \( bold(l)_1 \, dots.h \, bold(l)_K \, bold(v) \) . $

#heading(level: 4, numbering: none)[弹出值]
<弹出值>
为了从左侧或右侧移除值，我们定义 $upright(l i s t . p o p L e f t) : cal(L)_K \( cal(V) \) arrow.r cal(L)_(K - 1) \( cal(V) \) times cal(V)$ 为 $ upright(l i s t . p o p L e f t) \( bold(l) \) colon.eq \( bold(l)_2 \, dots.h \, bold(l)_K \) \, bold(l)_1 $ 并定义 $upright(l i s t . p o p R i g h t) : cal(L)_K \( cal(V) \) arrow.r cal(L)_(K - 1) \( cal(V) \) times cal(V)$ 为 $ upright(l i s t . p o p R i g h t) \( bold(l) \) colon.eq \( bold(l)_1 \, dots.h \, bold(l)_(K - 1) \) \, bold(l)_K . $ 集合 $cal(L)_0 \( cal(V) \)$ 是一个单元素集合，其中包含空列表。

#heading(level: 4, numbering: none)[插入值]
<插入值>
pushLeft 和 pushRight 函数只能在列表的开头和结尾分别插入值。我们现在研究 insert 函数，其目标是能够在任意位置添加一个新值，将所有值向右移动并使列表大小增加 $1$。我们定义函数 $upright(l i s t . i n s e r t) : cal(L)_K \( cal(V) \) times \[ K + 1 \] times cal(V) arrow.r cal(L)_(K + 1) \( cal(V) \)$ 为 $ \[ upright(l i s t . i n s e r t) \( bold(l) \, i \, bold(v) \) \]_j colon.eq cases(delim: "{", bold(l)_j & upright("若") med j < i, bold(v) & upright("若") med j = i, bold(l)_(j - 1) & upright("若") med j > i) \, $ 其中 $j in \[ K + 1 \]$。与 $upright(l i s t . s e t)$ 函数一样，$upright(l i s t . i n s e r t)$ 显然关于 $bold(l)$ 和 $bold(v)$ 是连续且可微的，但关于 $i$ 则不然，因为 $i$ 是离散变量。作为特殊情形，我们自然地得到 $ upright(l i s t . i n s e r t) \( bold(l) \, 1 \, bold(v) \) & = upright(l i s t . p u s h L e f t) \( bold(l) \, bold(v) \) \,\
upright(l i s t . i n s e r t) \( bold(l) \, K + 1 \, bold(v) \) & = upright(l i s t . p u s h R i g h t) \( bold(l) \, bold(v) \) . $

#heading(level: 4, numbering: none)[可微性]
<可微性>
$upright(l i s t . i n i t)$、$upright(l i s t . p u s h)$ 和 $upright(l i s t . p o p)$ 函数显然关于其参数是连续且可微的（无需连续松弛）。与 $upright(l i s t . s e t)$ 函数一样，$upright(l i s t . i n s e r t)$ 函数关于 $bold(l)$ 和 $bold(v)$ 是连续且可微的，但关于 $i$ 则不然。

#heading(level: 4, numbering: none)[实现]
<实现-1>
在底层，变长列表可以实现为链表或动态数组。链表的随机访问复杂度为 $O \( K \)$，而动态数组支持 $O \( 1 \)$ 随机访问，但代价是需要内存重新分配。

#heading(level: 4, numbering: none)[栈与队列]
<栈与队列>
$upright(l i s t . p u s h R i g h t)$ 和 $upright(l i s t . p o p R i g h t)$ 函数可用于实现#strong[栈]（后进先出，a.k.a.~即 LIFO 行为）。 $upright(l i s t . p u s h L e f t)$ 和 $upright(l i s t . p o p R i g h t)$ 函数可用于实现#strong[队列]（先进先出，a.k.a.~即 FIFO 行为）。

=== 使用软索引的连续松弛
<使用软索引的连续松弛>
#heading(level: 4, numbering: none)[获取值]
<获取值-1>
为了能够对 $upright(l i s t . g e t)$ 关于索引求微分，一个自然的想法是将整数索引 $i in \[ K \]$ 替换为一个分布 $bold(pi)_i in triangle.stroked.t^K$，我们可以将其解释为#strong[软索引]。整数索引 $i in \[ K \]$ 等价于一个 #strong[delta 分布] $bold(pi)_i in { bold(e)_1 \, dots.h \, bold(e)_K }$。我们定义连续松弛 $upright(l i s t . s o f t G e t) : cal(L)_K \( cal(V) \) times triangle.stroked.t^K arrow.r "conv" \( cal(V) \)$ 为 $ upright(l i s t . s o f t G e t) \( bold(l) \, bold(pi)_i \) & colon.eq sum_(j = 1)^K pi_(i \, j) bold(l)_j\
 & = upright(c o n d) \( bold(pi)_i \, bold(l)_1 \, dots.h \, bold(l)_K \)\
 & = bb(E)_(I tilde.op upright(C a t e g o r i c a l) \( bold(pi)_i \)) \[ bold(l)_I \] \, $ 其中 $upright(c o n d)$ 在 #link(<cf:sec:else_if>)[第 5.7 节] 中研究。在 $cal(V) = bb(R)$ 的特殊情形下，我们得到 $ upright(l i s t . s o f t G e t) \( bold(l) \, i \) = chevron.l bold(l) \, bold(pi)_i chevron.r . $ 这在 #link(<data_struct:fig:list_get>)[图 6.1] 中给出说明。

分布 $bold(pi)_i = \( pi_(i \, 1) \, dots.h \, pi_(i \, K) \)$ 的选择编码了元素 $\( bold(l)_1 \, dots.h \, bold(l)_K \)$ 相对于 $bold(l)_i$ 的重要性。 如果我们认为 $\| i - j \|$ 越小，$bold(l)_i$ 与 $bold(l)_j$ 的关联越紧密， 那么定义一个以 $i$ 为中心的分布（即分布的众数在 $i$ 处取得）就是合理的。 例如，若只考虑#strong[邻居] $bold(l)_(i - 1)$ 和 $bold(l)_(i + 1)$（即窗口大小为 $1$），我们可以定义稀疏分布 $ bold(pi)_i colon.eq 1 / 4 dot.op bold(e)_(i - 1) + 1 / 2 bold(e)_i + 1 / 4 dot.op bold(e)_(i + 1) in triangle.stroked.t^K . $ 在这一特殊情形下，$upright(l i s t . g e t)$ 函数的连续松弛可以表示为一个#strong[离散卷积]， $ upright(l i s t . s o f t G e t) \( bold(l) \, bold(pi)_i \) = (upright(l i s t . g e t) \( bold(l) \, dot.op \) * kappa) \( i \) = sum_(j = - oo)^oo upright(l i s t . g e t) \( bold(l) \, i - j \) kappa \( j \) \, $ 其中 $kappa \( - 1 \) colon.eq 1 / 4$，$kappa \( 1 \) colon.eq 1 / 4$，$kappa \( 0 \) colon.eq 1 / 2$，且当 $j in.not { - 1 \, 0 \, 1 }$ 时 $kappa \( j \) colon.eq 0$。 假设 $cal(V) = bb(R)^M$，则 $upright(l i s t . s o f t G e t)$ 的计算复杂度为 $O \( M dot.op \| upright(s u p p) \( bold(pi)_i \) \| \)$。

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/data_struct/fig/list_get.pdf", width: 88%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 6.1* #h(0.4em) $upright(l i s t . g e t) \( bold(l) \, i \)$ 函数对 $bold(l)$ 连续且可微，但对 $i$ 不可微。 其松弛 $upright(l i s t . s o f t G e t) \( bold(l) \, bold(pi)_i \)$ 对 $bold(l)$ 和 $bold(pi)_i$ 都可微。 当 $cal(V) = bb(R)$ 时，$upright(l i s t . s o f t G e t) \( bold(l) \, bold(pi)_i \)$ 可以看作是列表 $bold(l)$ 与概率分布 $bold(pi)_i$ 之间的内积，而不是与 delta 分布（典范向量）$bold(e)_i$ 的内积。]]
] <data_struct:fig:list_get>

#heading(level: 4, numbering: none)[设置值]
<设置值-1>
为了对索引求微分， 我们可以定义连续松弛 $upright(l i s t . s o f t S e t) : cal(L)_K \( cal(V) \) times triangle.stroked.t^K times cal(V) arrow.r cal(L)_K \( "conv" \( cal(V) \) \)$ 为 $ [upright(l i s t . s o f t S e t) \( bold(l) \, bold(pi)_i \, bold(v) \)]_j & colon.eq bb(E) \[ upright(l i s t . s e t) \( bold(l) \, I \, bold(v) \) \]_j\
 & = bb(P) \( I = j \) bold(v) + bb(P) \( I eq.not j \) bold(l)_j\
 & = pi_(i \, j) bold(v) + \( 1 - pi_(i \, j) \) bold(l)_j \, $ 其中 $j in \[ K \]$ 且 $I tilde.op upright(C a t e g o r i c a l) \( bold(pi)_i \)$。 等价地，我们可以写成 $ upright(l i s t . s o f t S e t) \( bold(l) \, bold(pi)_i \, bold(v) \) & = \( pi_(i \, 1) bold(v) + \( 1 - pi_(i \, 1) \) bold(l)_1 \, dots.h \, pi_(i \, K) bold(v) + \( 1 - pi_(i \, K) \) bold(l)_K \)\
 & = \( upright(i f e l s e) \( pi_(i \, 1) \, bold(v) \, bold(l)_1 \) \, dots.h \, upright(i f e l s e) \( pi_(i \, K) \, bold(v) \, bold(l)_K \) \) \, $ 其中 $upright(i f e l s e)$ 在 #link(<cf:sec:if_else>)[第 5.6 节] 中研究。 由于 $ upright(i f e l s e) \( pi \, bold(u)_1 \, bold(u)_0 \) = bb(E)_(I tilde.op upright(B e r n o u l l i) \( pi \)) \[ bold(u)_I \] \, $ 这一松弛相当于使用逐元素的期望。 因此，$upright(l i s t . s o f t S e t)$ 输出的列表取值于 $"conv" \( cal(V) \)$ 而非 $cal(V)$。 不过要注意，当 $cal(V) = bb(R)^M$ 时，$"conv" \( cal(V) \) = bb(R)^M$。

#heading(level: 4, numbering: none)[插入值]
<插入值-1>
为了对值插入的索引求微分， 我们可以定义连续松弛 $upright(l i s t . s o f t I n s e r t) : cal(L)_K \( cal(V) \) times triangle.stroked.t^(K + 1) times cal(V) arrow.r cal(L)_(K + 1) \( "conv" \( cal(V) \) \)$ 为 $ \[ upright(l i s t . s o f t I n s e r t) \( bold(l) \, bold(pi)_i \, bold(v) \) \]_j & colon.eq bb(E) \[ upright(l i s t . i n s e r t) \( bold(l) \, I \, bold(v) \) \]\
 & = bb(P) \( I > j \) bold(l)_j + bb(P) \( I = j \) bold(v) + bb(P) \( I < j \) bold(l)_(j - 1) \, $ 其中 $I tilde.op upright(C a t e g o r i c a l) \( bold(pi)_i \)$。 对 $j in \[ K + 1 \]$，所需的三个概率可以很容易地计算为 $ bb(P) \( I > j \) & = cases(delim: "{", 0 & upright("若 ") j = K + 1, sum_(k = j + 1)^(K + 1) pi_(i \, k) & upright("否则 "))\
bb(P) \( I = j \) & = pi_(i \, j) quad\
bb(P) \( I < j \) & = cases(delim: "{", 0 & upright("若 ") j = 1, sum_(k = 1)^(j - 1) pi_(i \, k) & upright("否则 ")) . $

#heading(level: 4, numbering: none)[多维索引]
<多维索引>
在多维列表（数组或张量）中， 列表 $bold(l) in cal(L)_(K_1 \, dots.h \, K_T) \( cal(V) \)$ 的每个元素 $bold(l)_(bold(i)) in cal(V)$ 现在可以由一个多元整数索引 $bold(i) = \( i_1 \, dots.h \, i_T \) in \[ K_1 \] times dots.h times \[ K_T \]$ 索引， 其中 $T in bb(N)$ 是 $bold(l)$ 的轴数。 我们总是可以通过把多维索引 $bold(i) in \[ K_1 \] times dots.h times \[ K_T \]$ 替换为扁平索引 $i in \[ K_1 dots.h K_T \]$，将多维列表展平为一维列表。 其逆操作，即把扁平的一维数组转换为多维数组，也是可行的。 因此，对 $K colon.eq K_1 dots.h K_T$，$\[ K \]$ 与 $\[ K_1 \] times dots.h times \[ K_T \]$ 之间存在一个#strong[双射]。

这意味着前面关于一维情形软索引的讨论可以直接应用于多维情形。 所需的只是能够定义一个概率分布 $bold(pi)_(bold(i)) in triangle.stroked.t^(K_1 times dots.h times K_T)$。例如，在处理图像时，我们可以定义一个只在像素 $bold(i)$ 的相邻像素上放置概率质量的概率分布，这是图像处理中的标准做法。 另一种简单的方法是使用逐轴概率分布的乘积。

== 字典
<ds:dict>
字典（a.k.a.~关联数组或映射）是一个由#strong[键值对]组成的无序列表，其中每个可能的键在列表中至多出现一次。我们用 $cal(K)$ 表示键的集合，用 $cal(V)$ 表示值的集合（两者都可能是无限的）。 于是我们可以定义从 $cal(K)$ 到 $cal(V)$ 的大小为 $L$ 的字典集合为 $ cal(D)_L \( cal(K) \, cal(V) \) colon.eq cal(L)_L \( cal(K) times cal(V) \) = \( cal(K) times cal(V) \)^L $ 并把其中一个字典定义为 $ bold(d) colon.eq \( \( bold(k)_1 \, bold(v)_1 \) \, dots.h \, \( bold(k)_L \, bold(v)_L \) \) in cal(D)_L \( cal(K) \, cal(V) \) . $

=== 基本操作
<基本操作-1>
#heading(level: 4, numbering: none)[获取值]
<获取值-2>
$upright(d i c t . g e t)$ 函数的目标是检索与某个键相关联的值，前提是字典中包含该键。 形式上，我们将函数 $upright(d i c t . g e t) : cal(D)_L \( cal(K) \, cal(V) \) times cal(K) arrow.r cal(V) union { oo }$ 定义为 $ upright(d i c t . g e t) \( bold(d) \, bold(k) \) colon.eq cases(delim: "{", bold(v)_i & upright("若 ") exists i in \[ L \] upright(" s.t. ") bold(k) = bold(k)_i, oo & upright("若 ") bold(k) in.not { bold(k)_1 \, dots.h \, bold(k)_L }) . $ 该函数对字典 $bold(d)$ 连续且可微，但对键 $bold(k)$ 不可微。 等价地，我们可以把该函数写成 $ upright(d i c t . g e t) \( bold(d) \, bold(k) \) colon.eq frac(sum_(i = 1)^L upright(e q) \( bold(k) \, bold(k)_i \) bold(v)_i, sum_(i = 1)^L upright(e q) \( bold(k) \, bold(k)_i \)) . $ 分母编码了这样一个事实：如果字典 $bold(d)$ 中没有键与键 $bold(k)$ 匹配，则该函数无定义。 假设 $bold(k) in { bold(k)_1 \, dots.h \, bold(k)_L }$ 且 $cal(V) = bb(R)^M$，我们也可以写成 $ upright(d i c t . g e t) \( bold(d) \, bold(k) \) = bold(v)_i quad upright("其中") quad i = "arg max"_(j in \[ L \]) parallel bold(k) - bold(k)_j parallel_2 \, $ 这表明我们可以把 $upright(d i c t . g e t)$ 看作一次#strong[最近邻搜索]。

#heading(level: 4, numbering: none)[设置值]
<设置值-2>
$upright(d i c t . s e t)$ 函数的目标是替换与已有键相关联的值。 形式上，我们将 $upright(d i c t . s e t) : cal(D)_L \( cal(K) \, cal(V) \) times cal(K) times cal(V) arrow.r cal(D)_L \( cal(K) \, cal(V) \)$ 函数定义为 $ \( upright(d i c t . s e t) \( bold(d) \, bold(k) \, bold(v) \) \)_i colon.eq cases(delim: "{", \( bold(k)_i \, bold(v) \) & upright("若") med bold(k)_i = bold(k), \( bold(k)_i \, bold(v)_i \) & upright("若") med bold(k)_i eq.not bold(k)) . $ 如果字典中没有任何键与输入键 $bold(k)$ 匹配，该函数将保持字典不变。 该函数关于 $bold(d)$ 和 $bold(v)$ 是连续且可微的，但关于 $bold(k)$ 不是。

#heading(level: 4, numbering: none)[实现]
<实现-2>
虽然我们将字典视为键值对列表，但在实践中，字典（a.k.a.~关联数组）通常使用 哈希表或搜索树来实现。 字典的硬件对应物称为内容寻址存储器（CAM），a.k.a.~相联存储器。

=== 使用核回归的连续松弛
<使用核回归的连续松弛>
#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/data_struct/fig/dict_kernel_estim.pdf", width: 60%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 6.2* #h(0.4em) 给定一组定义字典 $bold(d)$ 的键值对 $\( bold(k)_i \, bold(v)_i \) in cal(K) times cal(V)$， 我们可以使用 Nadaraya--Watson 核回归估计从 $cal(K)$ 到 $cal(V)$ 的连续映射（此处以 $cal(K) = cal(V) = bb(R)$ 为例）。 当键被归一化为单位范数时，这便恢复了 Transformer 中的 softargmax 注意力。]]
] <data_struct:fig:dict_kernel_estim>

字典可以看作一个（可能非单射的）函数，它为每个键 $bold(k)$ 关联一个值 $bold(v)$。为了得到与字典相关联的各操作的连续松弛， 我们可以采用从键到值这一映射的概率视角。 我们可以将键和值视为两个连续随机变量 $K$ 和 $V$。 我们可以用 $\( K \, V \)$ 的联合 PDF $f \( bold(k) \, bold(v) \)$ 和 $K$ 的边缘 PDF $f \( bold(k) \)$ 来表示 $V \| K$ 的条件 PDF $f \( bold(v) \| bold(k) \)$： $ f \( bold(v) \| bold(k) \) = frac(f \( bold(k) \, bold(v) \), f \( bold(k) \)) . $ 积分后，我们得到#strong[条件期望] $ bb(E) \[ V \| K = bold(k) \] = integral_(cal(V)) f \( bold(v) \| bold(k) \) bold(v) d bold(v) = integral_(cal(V)) frac(f \( bold(k) \, bold(v) \), f \( bold(k) \)) bold(v) d bold(v) . $ 这就是#strong[贝叶斯预测器]，其含义是：$bb(E) \[ V \| K \]$ 是 $bb(E) \[ \( h \( K \) - V \)^2 \]$ 在所有可测函数 $h : cal(K) arrow.r cal(V)$ 的空间上的最小化器。 利用 $L$ 个输入-输出对 $\( bold(k)_i \, bold(v)_i \)$ 的样本（在我们的情形中对应于键值对），#strong[Nadaraya--Watson 核回归] 使用#strong[核密度估计]（KDE）来估计联合 PDF 和边缘 PDF。对键值对使用各向同性核 $kappa_sigma$ 和 $rho_sigma$ 的乘积，我们可以定义 $ hat(f)_sigma \( bold(k) \, bold(v) \) colon.eq 1 / L sum_(i = 1)^L kappa_sigma \( bold(k) - bold(k)_i \) rho_sigma \( bold(v) - bold(v)_i \) . $ 键上相应的边缘分布则为 $ hat(f)_sigma \( bold(k) \) & colon.eq integral_(cal(V)) hat(f)_sigma \( bold(k) \, bold(v) \) d bold(v)\
 & = 1 / L sum_(i = 1)^L kappa_sigma \( bold(k) - bold(k)_i \) integral_(cal(V)) rho_sigma \( bold(v) - bold(v)_i \) d bold(v)\
 & = 1 / L sum_(i = 1)^L kappa_sigma \( bold(k) - bold(k)_i \) . $ 将 $f$ 替换为 $hat(f)_sigma$，我们得到条件期望的如下估计器 $ hat(bb(E)) \[ V \| K = bold(k) \] & colon.eq integral_(cal(V)) frac(hat(f)_sigma \( bold(k) \, bold(v) \), hat(f)_sigma \( bold(k) \)) bold(v) d bold(v)\
 & = integral_(cal(V)) frac(1 / L sum_(i = 1)^L kappa_sigma \( bold(k) - bold(k)_i \) rho_sigma \( bold(v) - bold(v)_i \), 1 / L sum_(i = 1)^L kappa_sigma \( bold(k) - bold(k)_i \)) bold(v) d bold(v)\
 & = frac(sum_(i = 1)^L kappa_sigma \( bold(k) - bold(k)_i \) integral_(cal(V)) rho_sigma \( bold(v) - bold(v)_i \) bold(v) d bold(v), sum_(i = 1)^L kappa_sigma \( bold(k) - bold(k)_i \))\
 & = frac(sum_(i = 1)^L kappa_sigma \( bold(k) - bold(k)_i \) bold(v)_i, sum_(i = 1)^L kappa_sigma \( bold(k) - bold(k)_i \)) . $ 在上式中，我们假设 $rho_sigma \( bold(v) - bold(v)_i \) = p_(bold(v)_i \, sigma) \( bold(v) \)$， 其中 $p_(bold(v)_i \, sigma) \( bold(v) \)$ 是均值为 $bold(v)_i$ 的分布的 PDF，从而 $ integral_(cal(V)) rho_sigma \( bold(v) - bold(v)_i \) bold(v) d bold(v) = bb(E)_(V tilde.op p_(bold(v)_i \, sigma)) \[ V \] = bold(v)_i . $ 给定字典 $bold(d) = \( \( bold(k)_1 \, bold(v)_1 \) \, dots.h \, \( bold(k)_L \, bold(v)_L \) \)$， 我们因此可以定义 $upright(d i c t . s o f t G e t) : cal(D)_L \( cal(K) \, cal(V) \) times cal(K) arrow.r "conv" \( cal(V) \)$ 函数为 $ upright(d i c t . s o f t G e t) \( bold(d) \, bold(k) \) colon.eq frac(sum_(i = 1)^L kappa_sigma \( bold(k) - bold(k)_i \) bold(v)_i, sum_(i = 1)^L kappa_sigma \( bold(k) - bold(k)_i \)) . $ 这一关于字典的核回归视角此前由 #cite(<zhang2021dive>, form: "prose") 指出。#link(<data_struct:fig:dict_kernel_estim>)[图 6.2] 以 $cal(K) = cal(V) = bb(R)$ 对其进行了说明。

=== 离散概率分布视角
<离散概率分布视角>
虽然可能的键的集合 $cal(K)$ 是潜在的无限的， 但与特定字典 $bold(d) = \( \( bold(k)_1 \, bold(v)_1 \) \, dots.h \, \( bold(k)_L \, bold(v)_L \) \)$ 相关联的键的集合 ${ bold(k)_1 \, dots.h \, bold(k)_L } subset cal(K)$ 是有限的。 因此，对于特定的键 $bold(k)$，我们可以在 $bold(d)$ 的键 $\( bold(k)_1 \, dots.h \, bold(k)_L \)$ 上关联一个离散概率分布 $bold(pi)_(bold(k)) = \( pi_(bold(k) \, 1) \, dots.h \, pi_(bold(k) \, L) \) in triangle.stroked.t^L$，其定义为 $ pi_(bold(k) \, i) colon.eq frac(kappa_sigma \( bold(k) - bold(k)_i \), sum_(j = 1)^L kappa_sigma \( bold(k) - bold(k)_j \)) quad forall i in \[ L \] . $ 该分布刻画了输入键 $bold(k)$ 与字典 $bold(d)$ 的键 $\( bold(k)_1 \, dots.h \, bold(k)_L \)$ 之间的亲和度。 如~#link(<data_struct:fig:dict_get>)[图 6.3] 所示，我们得到 $ upright(d i c t . s o f t G e t) \( bold(d) \, bold(k) \) & = bb(E)_(i tilde.op upright(C a t e g o r i c a l) \( bold(pi)_(bold(k)) \)) \[ bold(v)_i \]\
 & = sum_(i = 1)^L pi_(bold(k) \, i) bold(v)_i . $ 在 $sigma arrow.r 0$ 的极限下，我们恢复 $ upright(d i c t . g e t) \( bold(d) \, bold(k) \) = frac(sum_(i = 1)^L upright(e q) \( bold(k) \, bold(k)_i \) bold(v)_i, sum_(i = 1)^L upright(e q) \( bold(k) \, bold(k)_i \)) . $

#block(breakable: false, width: 100%, above: 1.0em, below: 1.1em)[
#align(center)[#image("/images/data_struct/fig/dict_get.pdf", width: 75%)]
#v(0.35em)
#align(center)[#text(size: 10pt)[*图 6.3* #h(0.4em) $upright(d i c t . s o f t G e t)$ 函数的计算图。 我们可以使用核 $kappa_sigma$ 生成离散概率分布 $bold(pi)_(bold(k)) = \( pi_(bold(k) \, 1) \, dots.h \, pi_(bold(k) \, L) \) in triangle.stroked.t^L$， 它刻画了字典键 $\( bold(k)_1 \, dots.h \, bold(k)_L \)$ 与输入键 $bold(k)$ 之间的亲和度。 于是，$upright(d i c t . s o f t G e t)$ 函数可以仅仅被看作值 $\( bold(v)_1 \, dots.h \, bold(v)_L \)$ 的一个凸组合（加权平均）， 并以概率值 $\( pi_(bold(k) \, 1) \, dots.h \, pi_(bold(k) \, L) \)$ 作为权重。]]
] <data_struct:fig:dict_get>

$upright(d i c t . g e t)$ 函数使用的是从键 $bold(k) in { bold(k)_1 \, dots.h \, bold(k)_L }$ 到整数索引 $\[ L \]$ 的映射，而 $upright(d i c t . s o f t G e t)$ 函数使用的是从键 $bold(k) in { bold(k)_1 \, dots.h \, bold(k)_L }$ 到分布 $bold(pi)_(bold(k)) in triangle.stroked.t^L$ 的映射。这一视角使我们能够复用在 #link(<ds:lists>)[第 6.1 节] 中为列表开发的软函数。例如，我们可以通过执行 $ upright(l i s t . s o f t S e t) \( bold(d) \, bold(pi)_(bold(k)) \, \( bold(k) \, bold(v) \) \) . $ 来软性地替换与键 $bold(k)$ 相关联的值。与 $upright(d i c t . s e t)$ 不同，该函数关于分布 $bold(pi)_(bold(k))$ 是可微的。

=== 与 Transformer 中注意力的联系
<与-transformer-中注意力的联系>
当 $kappa_sigma$ 为高斯核时，假设键已被归一化为单位范数（这在实际实现中经常如此~@schlag2021linear@dehghani2023scaling），我们得到 $ kappa_sigma \( bold(k) - bold(k)_i \) & = exp \( - parallel bold(k) - bold(k)_i parallel_2^2 \/ \( 2 sigma^2 \) \)\
 & = exp \( - \( parallel bold(k) parallel_2^2 + parallel bold(k)_i parallel_2^2 \) \/ \( 2 sigma^2 \) \) exp \( chevron.l bold(k) \, bold(k)_i chevron.r \/ sigma^2 \)\
 & = exp \( - 1 \/ sigma^2 \) exp \( chevron.l bold(k) \, bold(k)_i chevron.r \/ sigma^2 \) $ 因此 $ pi_(bold(k) \, i) & = frac(kappa_sigma \( bold(k) - bold(k)_i \), sum_(j = 1)^L kappa_sigma \( bold(k) - bold(k)_j \))\
 & = frac(exp \( chevron.l bold(k) \, bold(k)_i chevron.r \/ sigma^2 \), sum_(j = 1)^L exp \( chevron.l bold(k) \, bold(k)_j chevron.r \/ sigma^2 \)) . $ 我们识别出了 softargmax 算子。给定字典 \
$bold(d) = \( \( bold(k)_1 \, bold(v)_1 \) \, dots.h \, \( bold(k)_L \, bold(v)_L \) \)$， 我们由此恢复了 Transformer 中的注意力机制 @vaswani2017attention： $ upright(d i c t . s o f t G e t) \( bold(d) \, bold(k) \) & = sum_(i = 1)^L pi_(bold(k) \, i) bold(v)_i\
 & = sum_(i = 1)^L frac(exp \( chevron.l bold(k) \, bold(k)_i chevron.r \/ sigma^2 \) bold(v)_i, sum_(j = 1)^L exp \( chevron.l bold(k) \, bold(k)_j chevron.r \/ sigma^2 \)) . $ 因此，Transformer 可以被解释为依赖于一种可微的字典机制。除 Transformer 之外，基于内容的内存寻址也被用于神经图灵机 @graves2014neural。

== 小结
<小结>
- 列表上的运算关于列表是连续且可微的，但关于整数索引则不然。类似地，字典上的运算关于字典是连续且可微的，但关于输入键则不然。

- 与我们在条件语句中处理谓词的方式类似，我们可以用索引（相应地，键）上的概率分布来替换整数索引（相应地，键）。

- 这使我们能够得到列表运算的概率松弛。特别地，$upright(l i s t . g e t)$ 的松弛相当于执行一次卷积。$upright(d i c t . g e t)$ 的松弛相当于利用核回归计算条件期望。

- 当使用键被归一化为单位范数的高斯核时，我们恢复了 Transformer 中的 softargmax 注意力。
