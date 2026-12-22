#import "../template.typ": *
#import "../refs.typ": *

== 组合性的建模 <sec:13>
=== 引言 <sec:13.1>
我们说过，语义理论最重要的目标之一是理解意义的组合性质，即使说话人能够正确预测词义如何在复杂表达中组合的知识。探索这一主题的一种方式是构造形式规则系统，以建模说话人在这方面的能力。

正如句法学家试图构造规则系统来复现母语者对句子合语性的判断，语义学家试图构造规则系统来复现说话人在特定使用语境中识别表达所指的能力，特别是确定句子在给定语境中真值的能力。这类分析的一个关键步骤是用非常明确的方式描述所讨论的情境，以便容易地检验关于所指的预测。对情境的明确描述称为#sc[模型]，因此这种一般语义学方法常被称为#sc[模型论]。#footnote[#sc[模型]也可以定义为使给定句子或句子集为真的一个解释 #cite(<Hodges2013>)。但通过明确说明所讨论句子中使用的基本表达的所指，模型也指定了关于特定情境的相关事实。]

本章非常简要地介绍研究组合性的模型论方法。这种方法已被证明非常有效，它涉及为能产句法过程所形成的成分陈述语义解释规则。我们在#ref(<sec:12>, supplement: none)中提到了两个这样的过程：主语名词短语与动词短语的组合，以及修饰形容词与中心名词的组合。本章将稍微详细一些说明我们如何为这些成分和其他成分制定语义解释规则。

本章的目标不是详细解释模型论方法，而只是让人一窥它如何运作以及其目标是什么。这将为未来章节讨论量词、情态、时态等主题提供有帮助的背景。

第 #ref(<sec:13.2>, supplement: none) 节简要描述这一方法背后的理由。在第 #ref(<sec:13.3>, supplement: none) 节中，我们引入描述集合及集合之间关系的一些基本术语和概念，因为我们的解释规则将用集合关系来陈述。第 #ref(<sec:13.4>, supplement: none) 节引入用来指定上述意义上的#sc[模型]的形式记号，第 #ref(<sec:13.5>, supplement: none) 节给出几个例子，说明如何为几类句法成分陈述语义解释规则。所有这些步骤的总目标是说明母语者确定给定句子所表达的命题在特定语境中为真或为假的能力。你们会记得，这一直是我们分析句子意义的基准。

=== 为什么模型可能有用 <sec:13.2>
语言是一个非常复杂的系统。在前面的章节中，我们研究了影响听者如何解释句子意义的各种因素：词汇歧义、模糊、比喻和其他被强制的涵义、隐涵和其他语用推理、关于世界的知识等。为了在理解组合性如何运作方面取得进展，模型论方法试图把组合词义的规则与这些其他复杂因素隔离开来。同样的基本策略也被许多其他研究领域采用。例如，如果医学研究人员正在调查可能导致心脏病或糖尿病的遗传因素，他们会尽一切可能控制饮食、年龄、运动、生活方式、环境因素等其他促成因素。如下所示，用明确模型来指定一个测试情境，在其中可以检验规则系统，是控制词汇歧义、模糊、对世界的不完全知识等的一种方式。

模型必须指定两件事：第一，情境中所有个体实体的集合；第二，语言基本词汇项的所指，至少是出现在被分析表达中的那些。这将包括起谓词作用的词（动词、形容词和普通名词）和专名，但不包括 #en[not]、#en[and]、#en[if] 等不指称的词。然后我们的语义分析可以用解释规则来陈述，这些规则将指定根据语言句法规则组合这些词汇项所形成的复杂表达的所指。

作为初步例子，想象一个非常简单的、只包含三个个体的情境：亨利八世、安妮·博林和托马斯·莫尔。我们对该情境的模型将包括列出这些个体，加上可供使用的实词的所指集合。让我们从仅由三个专名（#en[Henry]、#en[Anne] 和 #en[Thomas]）加大三个谓词（#en[snore]、#en[man] 和 #en[woman]）组成的有限词汇开始。#en[man] 的所指集合将包括亨利八世和托马斯·莫尔。#en[woman] 的所指集合将只包括安妮·博林。假设亨利八世是这个情境中唯一打鼾的人；那么他就是 #en[snore] 所指集合的唯一成员。专名 #en[Thomas] 的所指将是个体托马斯·莫尔，等等。

在#ref(<sec:12>, supplement: none)中，我们陈述了简单句的一条解释规则：（陈述）句子所表达的命题为真，当且仅当主语名词短语的所指对象是动词短语所指集合的成员。我们可以用这条规则相对于我们刚刚构造的模型所描述的情境来评价句子（#exr("ex:13.1")a）。该规则说，句子为真当且仅当名为 #en[Henry] 的个体（即亨利八世）是 #en[snore] 所指集合的成员。由于在我们的模型中这是真的，该句子相对于这个模型为真。同一解释规则使我们能够确定句子（#exr("ex:13.1")b）相对于这个模型为假。在#ref(<sec:14>, supplement: none)中我们将讨论额外规则，使我们能够评价（#exr("ex:13.1")c）（相对于这个模型为假）和（#exr("ex:13.1")d）（相对于这个模型为真）。

#ex[
#sublist[
#sub("a.", [
Henry snores.#linebreak()
])
#sub("b.", [
Anne snores.#linebreak()
])
#sub("c.", [
All men snore.#linebreak()
])
#sub("d.", [
No women snore.
])
]

]

注意这种方法试图说明组合意义，而不是个别实词的涵义。换句话说，模型论并不试图表征英语说话人确定亨利八世会被称为 #en[man]、安妮·博林会被称为 #en[woman] 等的过程。我们只是从一个指定实词所指集合的模型开始。采用这种方法并不否定词义在我们使用语言中的重要作用，也不把词义当作可以想当然的琐事。事实上，说明词义是一项非常复杂而困难的工作，正如我们早先的讨论所表明的。相反，模型论方法假定，在理解组合性方面取得进展是可能的，而不必解决围绕词义的所有困难问题；并且这一策略已被证明极其成功和富有成效。

正如我们已经暗示的，我们制定的解释规则将用集合成员资格和集合之间的关系来陈述。因此，在继续讨论组合性之前，我们需要引入一些用于谈论集合的基本术语和记号。

=== 集合论的基本概念 <sec:13.3>
（数学意义上的）#sc[集合]是定义明确的事物的汇集。我们用花括号（“curly brackets”）表示集合。例如，在上面描述的简单模型中，#en[man] 一词的所指集合可以如（#exr("ex:13.2")a）所示写出。这是一个包含两个元素或#sc[成员]的集合，两者都是男人。如果我们聚焦于实词的所指集合，集合的成员通常都会是同一类东西，如（#exr("ex:13.2")a）。然而对一般集合来说不必如此。（#exr("ex:13.2")b）定义的集合包含四个彼此非常不同的成员；但这仍然是一个定义明确的集合。

#ex[
#sublist[
#sub("a.", [
\{King Henry VIII, Thomas More\}
])
#sub("b.", [
\{Orwell’s novel #en[1984], Noam Chomsky, $sqrt(2)$, Sally McConnell-Ginet’s breakfast muffin on 4-Sept-1988\}#footnote[This example is taken from Chierchia & McConnell-Ginet#cite(<ChierchiaMcConnell-Ginet1990>, supplement: [431]).]
])
]

]

集合的身份由其成员资格定义。如果两个集合具有相同成员，它们事实上就是同一个集合。当我们列出集合的成员时，列出成员的顺序无关紧要；因此 #exr("ex:13.3") 中所示的所有排序都描述同一个集合：

#ex[

$\{a,b,c\} = \{b,a,c\} = \{c,a,b\} = \{a,b,c,b,a\}$, etc. 

]

我们用希腊字母 epsilon 表示某个元素属于给定集合。公式“$x ∈ B$”可以读作：“$x$ 是集合 $B$ 的成员（或元素）”。例如，如果 $B = \{x,y,z\}$，这为真；如果 $B = \{w,y,z\}$，则为假。公式“$x ∉ B$”表示 $x$ 不是集合 $B$ 的成员。

一个集合可以有无限多个成员。这类集合的例子包括所有整数的集合；所有有理数（即整数之商）的集合；所有由罗马字母表字母构成的有限字符串的集合；所有由《牛津英语词典》中词构成的有限字符串的集合；以及所有实数的集合。（最后这个集合的基数结果是比刚才提到的其他集合更高阶的无限；但这个主题与我们这里无关。）

一个集合可以没有成员。事实上，恰好存在一个这样的集合，它称为#sc[空集]（常符号化为“∅”）。只能有一个空集这一事实来自集合由其成员定义的原则。（如果有两个集合 A 和 B 都没有成员，那么它们将包含完全相同的成员；因此按上面陈述的原则，它们就是同一个集合。）

集合不同于它的任何成员。只含一个元素的集合与元素本身是不同的东西。例如，由单个个体组成的集合，如 \{Paul Kroeger\}，与这个个体本身不是同一个东西。\{Paul Kroeger\} 是一个抽象概念，而 Paul Kroeger（在写作时）是一个活着、呼吸着的人。再举一个例子，空集不同于虚无；它是一个不包含任何东西的集合。而包含空集的集合本身并不空；它恰好有一个成员，即空集：

#ex[

  \{∅\} ≠ ∅

]

集合的#sc[基数]是属于该集合的成员或元素的数量。例如，集合 $\{a,b,c\}$ 的基数是 3，因为它有三个成员。我们用符号 $|B|$ 指集合 $B$ 的基数；所以 $|\{a,b,c\}| = 3$。下面给出一些进一步的例子：

#ex[

$|\{a,b,c,d,f\}| = 5$#linebreak()
$|"∅"| = 0$#linebreak()
$|\{"∅"\}| = 1$

]

为了使给定的事物汇集成为定义明确的集合，必须能够精确确定什么是该集合的成员、什么不是。例如，短语 #en[the set of all sets that do not contain themselves] 并不识别一个定义明确的集合。这是因为其成员资格无法精确确定。事实上，所提出的集合定义导致一个悖论。假设这样的集合存在。这个集合包含它自己吗？如果包含，那么它就不是“不包含自己的集合”，因此不应当是该集合的成员。但如果它不是该集合的成员，那么它不包含自己，因此它必定属于该集合。#footnote[这个谜题是“罗素悖论”的一个版本，伯特兰·罗素于 1901 年发现它，并在 1902 年 6 月 16 日给弗雷格的信中描述。显然恩斯特·策梅洛几年前也注意到了它。它对弗雷格关于数学基础的工作构成了重大挑战。]

集合的成员资格可以通过列出其成员来指定，如（#exr("ex:13.2")–#exr("ex:13.3")），也可以通过陈述成员规则来指定（例如 #en[所有英国女性君主的集合]、#en[所有名称中含有字母“r”的月份的集合]、#en[所有整数的集合] 等）。定义集合成员资格的一种通用记号在 #exr("ex:13.6") 中说明，它是描述所有偶数集合（我们称这个集合为 $E$）的一种方式：“所有能被 2 整除的数的集合”。在这种记号中，变项被假定为当前相关#sc[全集]或论域的成员。#footnote[见#ref(<sec:4>, supplement: none)。] 这种记号中的冒号表示“使得”。（一些作者用竖线 | 代替冒号。）如果我们假定当前相关的全集是所有实数的集合，那么 #exr("ex:13.6") 中的集合描述可以读作：“所有使得 $x/2$ 为整数的实数 $x$ 的集合。”

#ex[

$ E = \{x: (x)/(2) " is an integer"\}$

]

==== 关系与函数 <sec:13.3.1>
到目前为止我们所有的例子都涉及个体的集合：数、字母、人等等。但我们也可以定义个体对（或三元组、四元组等）的集合。例如，1620 年秋乘坐 #en[Mayflower] 号横渡大西洋的所有已婚夫妇的集合是一个定义明确的集合。这个集合包含 18 个成员，每个成员是一对人：\{Isaac & Mary Allerton, William & Dorothy Bradford, William & Mary Brewster, Myles & Rose Standish, Edward & Elizabeth Winslow, …\}。由于集合被定义为对的集合，William Bradford（普利茅斯湾殖民地的第一任总督）本人不是这个集合的成员；但他属于一个确实属于该集合的对。

在这个例子中，每一对中的成员可以通过“先生”与“夫人”的头衔区分，无论先提到哪一个；但情况并不总是如此。正如我们将看到的，定义有序的事物对集合常常是有用的，其中每一对中的成员通过指定它们出现的顺序来区分。我们把这样的对称为#sc[有序对]，用记号 $⟨x,y⟩$ 表示由 $x$ 后跟 $y$ 组成的对。与集合不同，两个有序对可以有相同的成员但仍然不同，如果这些成员以不同顺序出现。所以 $⟨x,y⟩$ 和 $⟨y,x⟩$ 是两个不同的有序对，但 $\{x,y\}$ 和 $\{y,x\}$ 是表示同一个集合的两种不同方式。

有序对的集合称为#sc[关系]。关系的#sc[定义域]是每个对的第一个元素构成的集合，其#sc[值域]是所有第二个元素构成的集合。因此，参照 #exr("ex:13.7") 中定义的两个集合，$A$ 的定义域是集合 $\{a,c,f\}$，而 $A$ 的值域是集合 $\{3,4,6,7\}$。$B$ 的定义域是集合 $\{2,3,4,5,6,7\}$，而 $B$ 的值域是集合 $\{2,3,4,7\}$。

#ex[

$A = \{⟨ a,3⟩, ⟨ f,4⟩, ⟨ c,6⟩, ⟨ a,7⟩\}$#linebreak()
$B = \{⟨ 2,3⟩, ⟨ 3,2⟩, ⟨ 4,7⟩, ⟨ 5,2⟩, ⟨ 6,7⟩, ⟨ 7,4⟩\}$

]

有序对的集合定义从定义域到值域的#sc[映射]或对应。#exr("ex:13.8") 显示了集合 $A$ 和 $B$ 所定义的映射：

#ex[
#sublist[
#sub("a.", [
Set $A$#linebreak()
#cetz.canvas(length: 1cm, {
  import cetz.draw: *
  content((-1.1, 2.75), [定义域])
  content((1.1, 2.75), [值域])
  content((-1.0, 1.5), $a$)
  content((-1.0, 0), $c$)
  content((-1.0, -1.5), $f$)
  content((1.0, 2.25), $3$)
  content((1.0, 0.75), $7$)
  content((1.0, 0), $6$)
  content((1.0, -1.5), $4$)
  line((-0.65, 1.5), (0.65, 2.25), stroke: 0.8pt, mark: (end: ">"))
  line((-0.65, 1.5), (0.65, 0.75), stroke: 0.8pt, mark: (end: ">"))
  line((-0.65, 0), (0.65, 0), stroke: 0.8pt, mark: (end: ">"))
  line((-0.65, -1.5), (0.65, -1.5), stroke: 0.8pt, mark: (end: ">"))
})
])
#sub("b.", [
Set $B$#linebreak()
#cetz.canvas(length: 1cm, {
  import cetz.draw: *
  content((-1.1, 3.05), [定义域])
  content((1.1, 3.05), [值域])
  content((-1.0, 2.5), $2$)
  content((-1.0, 1.5), $3$)
  content((-1.0, 0.5), $4$)
  content((-1.0, -0.5), $5$)
  content((-1.0, -1.5), $6$)
  content((-1.0, -2.5), $7$)
  content((1.0, 2.0), $3$)
  content((1.0, 0.5), $2$)
  content((1.0, -0.5), $7$)
  content((1.0, -2.0), $4$)
  line((-0.65, 2.5), (0.65, 2.0), stroke: 0.8pt, mark: (end: ">"))
  line((-0.65, 1.5), (0.65, 0.5), stroke: 0.8pt, mark: (end: ">"))
  line((-0.65, 0.5), (0.65, -0.5), stroke: 0.8pt, mark: (end: ">"))
  line((-0.65, -0.5), (0.65, 0.5), stroke: 0.8pt, mark: (end: ">"))
  line((-0.65, -1.5), (0.65, -0.5), stroke: 0.8pt, mark: (end: ">"))
  line((-0.65, -2.5), (0.65, -2.0), stroke: 0.8pt, mark: (end: ">"))
})
])
] 
]

#sc[函数]是一种关系（=有序对的集合），其中定义域的每个元素被映射到值域中的单一唯一值。上面对应于集合 $A$ 的关系不是函数，因为 $A$ 包含两个具有相同第一个元素的不同有序对（$⟨a,3⟩$ 和 $⟨a,7⟩$）。对应于集合 $B$ 的关系是函数，尽管 $B$ 包含具有相同第二个元素的不同有序对（$⟨3,2⟩$ 和 $⟨5,2⟩$；$⟨4,7⟩$ 和 $⟨6,7⟩$）。重要的是定义域的每个成员只出现在一个有序对中。

函数 $B$ 在 #exr("ex:13.7") 中通过列出属于它的所有有序对来定义。定义同一函数的另一种方式在 #exr("ex:13.9") 中给出。每个有序对的第一个成员称为函数的#sc[论元]，而每个有序对的第二个成员称为#sc[值]。#exr("ex:13.9") 中的信息等价于（#exr("ex:13.8")b）中的信息，显示了函数如何把每个论元映射到唯一值。当我们不需要列出整个集合时，#exr("ex:13.9") 的格式对于陈述对应于单个论元的值更为方便。

#ex[

$B(2) = 3$#linebreak()
$B(3) = 2$#linebreak()
$B(4) = 7$#linebreak()
$B(5) = 2$#linebreak()
$B(6) = 7$#linebreak()
$B(7) = 4$

]

任何集合 $S$ 的成员资格都可以表达为一个把 $S$ 的元素映射到集合 $\{1,0\}$ 的函数。在这种语境中，1 表示“真”，0 表示“假”。这类函数称为#sc[特征函数]（有时也称“成员函数”）。例如，集合 $C$（披头士成员，如（#exr("ex:13.10")a）所指定）的特征函数是（#exr("ex:13.11")a）定义的函数 $f_1$。集合 $D$（10 到 20 之间的数，如（#exr("ex:13.10")b）所指定）的特征函数是（#exr("ex:13.11")b）定义的函数 $f_2$。（缩写“iff”代表“if and only if”。）

#ex[
#sublist[
#sub("a.", [
$C = \{"John", "Paul", "George", "Ringo"\}$#linebreak()
])
#sub("b.", [
$D = \{x: 10 < x < 20\}$
])
]

]

#ex[
#sublist[
#sub("a.", [
$f_(1)("John")   = 1$#linebreak()
$f_(1)("Paul")   = 1$#linebreak()
$f_(1)("George") = 1$#linebreak()
$f_(1)("Ringo")  = 1$#linebreak()
in all other cases, $f_1(x) = 0$
])
#sub("b.", [
$f_(2)(x) = 1$ iff $10 < x < 20$#linebreak()
in all other cases, $f_(2)(x) = 0$
])
] 
]

==== 集合上的运算与关系 <sec:13.3.2>
当我们把集合概念和术语用作解释句子的工具时，我们常常想要说明两个集合之间的关系，或以某些方式组合两个或更多集合来定义一个新集合。为了使这成为可能，我们必须假定所讨论的每个集合的元素都来自同一个全集。这个全集记为 $U$。

两个集合之间可能成立的一个非常重要的关系是#sc[子集]关系，也称为#sc[集合包含]。我们说集合 $A$ 是集合 $B$ 的#sc[子集]（写作“$A⊆ B$”），如果 $A$ 包含于 $B$；即如果所有属于 $A$ 的元素也都属于 $B$。我们可以用 #exr("ex:13.12") 中定义的集合来说明这种情况。假定全集 $U$ 是 1 到 10 之间的所有整数的集合。通过比较集合 $A$ 和集合 $B$ 中的元素，我们看到所有属于 $A$ 的元素也都属于 $B$；所以在这种语境中，“$A ⊆ B$”是一个真命题。然而，“$B ⊆ A$”在这种语境中为假，因为 $B$ 中有一些成员不是 $A$ 的成员，即 2、5 和 7。

#ex[

$U = \{1,2,3,4,5,6,7,8,9,10\}$#linebreak()
$A = \{3,4,6\}$#linebreak()
$B = \{2,3,4,5,6,7\}$

]

图 #fr("fig:13:1") 以图的形式说明子集关系，其中每个椭圆代表一个集合。#footnote[这种表示集合的方式称为文氏图。] #exr("ex:13.13") 提供了标准集合记号中的额外例子。

#figbox([
  // 子集关系：小椭圆 A 完全包含在大椭圆 B 之内
  #cetz.canvas(length: 1cm, {
    import cetz.draw: *
    circle((-0.35, 0), radius: (2.05, 1.35), stroke: 1pt + rgb("#233d5c"))
    circle((-0.35, 0), radius: (1.05, 0.72), stroke: 1pt + rgb("#233d5c"))
    content((-1.05, 0), $A$)
    content((1.15, 0.78), $B$)
  })
], [图 13.1：集合包含（子集关系）])

#ex[
#sublist[
#sub("a.", [
$\{a,b,c\} ⊆ \{a,b,c,d,f\}$#linebreak()
])
#sub("b.", [
$\{a,b,c\} ⊈ \{c,d,f\}$ #linebreak()
])
#sub("c.", [
$\{a,b,c\}  ⊆ \{a,b,c\}$#linebreak()
])
#sub("d.", [
$∀ S$ (where $S$ is a set), ${∅ ⊆ S}$
])
]

]

每个集合都是自身的子集，因为所有属于集合 $A$ 的元素按定义都是集合 $A$ 的成员。因此，只要 $A$ 是定义明确的集合，命题“$A⊆ A$”就为真，如（#exr("ex:13.13")c）所示。如果我们想指定集合 $A$ 是集合 $B$ 的子集，但两个集合不相等，可以写“$A⊂ B$”。这个符号表示集合 $A$ 是集合 $B$ 的#sc[真子集]。命题“$A⊂ A$”对任何集合 $A$ 都为假。

由于每个集合的元素都必须是当前全集 $U$ 的成员，“$A⊆ U$”必定总是为真。如果“$U⊆ A$”为真，那么必定有 $A=U$。

两个集合的#sc[交集]，写作“$A∩ B$”，定义为由所有既是 $A$ 的成员又是 $B$ 的成员的元素组成的集合。我们可以用 #exr("ex:13.14") 中定义的集合来说明这种情况。通过比较集合 $A$ 和集合 $B$ 中的元素，我们看到两个集合只共有以下元素：3、4 和 6；所以 $A∩ B$ = $\{3,4,6\}$。

#ex[

$U = \{1,2,3,4,5,6,7,8,9,10\}$#linebreak()
$A = \{2,3,4,6\}$#linebreak()
$B = \{3,4,5,6,7,8\}$

]

图 #fr("fig:13:2") 以图的形式说明集合交集：椭圆代表两个集合，标为 $A$ 和 $B$，而包含在两个椭圆中的阴影部分代表两个集合的交集（$A∩ B$）。#exr("ex:13.15") 提供了标准集合记号中的另一个例子。

#figbox([
  // 集合交集：仅给两个圆的重叠区域着色
  #cetz.canvas(length: 1cm, {
    import cetz.draw: *
    let c-a = (-0.72, 0)
    let c-b = (0.72, 0)
    let r = 1.35
    clip({ circle(c-a, radius: r) }, {
      circle(c-b, radius: r, fill: rgb("#b8c9de"), stroke: none)
    })
    circle(c-a, radius: r, stroke: 1pt + rgb("#233d5c"))
    circle(c-b, radius: r, stroke: 1pt + rgb("#233d5c"))
    content((-1.55, 0.55), $A$)
    content((1.55, 0.55), $B$)
    content((0, -1.75), $A inter B$)
    line((0, -1.25), (0, -1.55), mark: (end: ">"))
  })
], [图 13.2：集合交集])

#ex[

$\{a,b,c\} ∩ \{c,d,f\} = \{c\}$

]

两个集合的#sc[并集]，写作“$A∪ B$”，是由所有属于 $A$ 或属于 $B$ 的元素组成的集合。回到 #exr("ex:13.14") 中定义的集合，两个集合的并集通过组合来自两者的一切元素形成，得到如下结果：$A∪ B = \{2,3,4,5,6,7,8\}$。图 #fr("fig:13:3") 以图的形式说明这一点，#exr("ex:13.16") 提供了标准集合记号中的另一个例子。

#figbox([
  // 集合并集：两个圆的全部区域均着色
  #cetz.canvas(length: 1cm, {
    import cetz.draw: *
    let c-a = (-0.72, 0)
    let c-b = (0.72, 0)
    let r = 1.35
    circle(c-b, radius: r, fill: rgb("#b8c9de"), stroke: none)
    circle(c-a, radius: r, fill: rgb("#b8c9de"), stroke: none)
    circle(c-a, radius: r, stroke: 1pt + rgb("#233d5c"))
    circle(c-b, radius: r, stroke: 1pt + rgb("#233d5c"))
    content((-1.55, 0.55), $A$)
    content((1.55, 0.55), $B$)
    content((0, -1.75), $A union B$)
    line((0, -1.25), (0, -1.55), mark: (end: ">"))
  })
], [图 13.3：集合的并集])

#ex[

$\{a,b,c\} ∪ \{c,d,f\} = \{a,b,c,d,f\}$

]

集合 $A$ 的#sc[补集]，写作 $overline(A)$ 或 $A'$，定义为包含 $U$ 中所有不是 $A$ 的元素的集合。#exr("ex:13.17") 给出了一些简单例子。这里，$U$ 中唯一不在 $A$ 中的元素是 1 和 5，所以 $overline(A) = \{1,5\}$。同样，$U$ 中不在 $B$ 中的元素是 1、2、5 和 6；所以 $overline(B) = \{1,2,5,6\}$。

#ex[

$U = \{1,2,3,4,5,6\}$#linebreak()
$A = \{2,3,4,6\}$#linebreak()
$overline(A) = \{1,5\}$#linebreak()
$B = \{3,4\}$#linebreak()
$overline(B) = \{1,2,5,6\}$

]

这种补集的基本概念涉及相对于全集 $U$ 的补集。提及一个集合相对于另一个集合的补集常常很有用。$A$ 相对于 $B$ 的补集，写作“$B-A$”，是由所有属于 $B$ 但不属于 $A$ 的元素组成的集合。#footnote[这一运算有时称为“集合减法”。$B - A$，即在 $B$ 中但不在 $A$ 中的元素的集合，也称为 $A$ 在 $B$ 中的#sc[相对补集]，或 $B$ 与 $A$ 的#sc[集合差]。表示这个集合的另一个常见记号是 $B∖ A$。] 表达这一定义的另一种方式如下：$B-A = B∩overline(A)$。图 #fr("fig:13:4") 以图的形式说明这一点，#exr("ex:13.18") 提供了标准集合记号中的若干例子。

#figbox([
  // 集合差 B-A：只给属于 B 而不属于 A 的部分着色
  #cetz.canvas(length: 1cm, {
    import cetz.draw: *
    let c-a = (-0.72, 0)
    let c-b = (0.72, 0)
    let r = 1.35
    clip({ circle(c-a, radius: r) }, {
      circle(c-b, radius: r, fill: rgb("#b8c9de"), stroke: none)
    }, mode: "outside")
    circle(c-a, radius: r, stroke: 1pt + rgb("#233d5c"))
    circle(c-b, radius: r, stroke: 1pt + rgb("#233d5c"))
    content((-1.55, 0.55), $A$)
    content((1.55, 0.55), $B$)
    content((1.65, -1.75), $B - A$)
    line((1.15, -0.95), (1.45, -1.55), mark: (end: ">"))
  })
], [图 13.4：集合的补])

#ex[

$\{a,b,c\} - \{b,c\} = \{a\}$#linebreak()
$\{a,b,c,d,f\} - \{a,b,c,j,k,p\} = \{d,f\}$#linebreak()
$A - ∅ = A$#linebreak()
$∅ - A = ∅$#linebreak()
$U - A = overline(A)$

]

总结起来，我们定义了三种基本的集合运算（#sc[交集]、#sc[并集]和#sc[补集]或“差”），以及一种集合之间的关系，即#sc[包含]（#sc[子集]关系）。三种运算提供了组合两个已有集合以定义新集合的方式。重要的是注意“$A∩ B$”、“$A∪ B$”和“$B-A$”是集合的名称；但“$A⊆ B$”是一个命题，关于两个集合成员资格的声称，可以为真或为假。

例（19）给出了集合交集、并集、补和包含（子集关系）的更精确定义。这些定义将帮助我们理解，例如，为什么“and”陈述的解释常常涉及两个集合的交集，而“or”陈述的解释常常涉及两个集合的并集。

#ex[

$∀ x [x ∈ (A∩ B) ↔ ((x ∈ A) ∧  (x ∈ B))]$ #h(1fr) \[#sc[intersection]\]#linebreak()
$∀ x [x ∈ (A∪ B) ↔ ((x ∈ A) ∨    (x ∈ B))]$ #h(1fr) \[#sc[union]\]#linebreak()
$∀ x [x ∈ (A–B)     ↔ ((x ∈ A) ∧  (x ∉ B))]$ #h(1fr) \[#sc[complement]\]#linebreak()
$(A ⊆ B)            ↔ ∀ x [(x ∈ A) → (x ∈ B)]$ #h(1fr) \[#sc[subset]\]

]

=== 相对于模型的真 <sec:13.4>
我们已经多次指出，所指（包括指称表达的所指和句子的真值）只能相对于特定使用情境来评价。为了发展和检验一套解释规则，使其能在任何给定情境中正确预测特定表达的所指，为测试情境提供非常明确的描述是重要的。如上所述，这种对情境的描述称为#sc[模型]，必须包括两类信息：（i）#sc[定义域]，即情境中所有个体实体的集合；（ii）被分析表达中基本词汇项的所指集合。

作为系统如何运作的第一个说明，让我们回到只包含三个个体的简单情境：亨利八世、安妮·博林和托马斯·莫尔。我们对这个情境的模型（可称为模型 1）将提供 #exr("ex:13.20") 中列出的信息。我们常用名称“$U$”作为指定义域（个体的“全集”）的便利方式。记号 $⟦ x⟧$ 表示 $x$ 在当前模型中的所指（或“语义值”）。这个记号既可以用于对象语言表达，也可以用于逻辑公式；所以例如，$⟦"SNORE"⟧$ 与 $⟦"snores"⟧$ 命名同一个集合。回想在#ref(<sec:4>, supplement: none)中呈现的逻辑格式中，我们用小写字母表示逻辑“常项”，例如专名，用大写字母表示谓词。

#ex[
Model 1#linebreak()

#xenum((
[个体集合 $U$ = \{ 亨利八世，安妮·博林，托马斯·莫尔 \}],
[所指：#linebreak()

#table(columns: 3, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, [$⟦"MAN"⟧$], [=], [\{King Henry VIII, Thomas More\}], [$⟦"WOMAN"⟧$], [=], [\{Anne Boleyn\}], [$⟦"SNORE"⟧$], [=], [\{King Henry VIII\}], [$⟦ a⟧$], [=], [Anne Boleyn], [$⟦ h⟧$], [=], [King Henry VIII], [$⟦ t⟧$], [=], [Thomas More])],
))

]

所指集合编码关于世界当前状态的信息。例如，这个模型表明亨利八世是当前情境中唯一打鼾的人。我们可以用已定义的词汇项构建关于这个情境中个体的简单陈述句，然后尝试用集合成员资格为每个句子提供解释，如表 #tr("extab:13.21") 所示。这些解释表达每个句子的真值条件。我们可以用它们相对于模型 1 评价每个句子的真。例如，表 #tr("extab:13.21")a 中的句子 #en[Thomas More is a man] 在任何托马斯·莫尔是 #en[man] 一词所指集合之成员的情境中都为真。由于在模型 1 中情况如此，该句子相对于这个模型为真。

#tbl(caption: [表 13.1：句子解释示例], body: [
#table(columns: 5, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, table.hline(stroke: 0.5pt), [], [English sentence], [Logical form], [Interpretation], [Truth], [], [], [], [], [value], table.hline(stroke: 0.5pt), [a.], [Thomas More is a man.], [$"MAN"(t)$], [$"Thomas More" ∈ ⟦"MAN"⟧$], [T], table.hline(stroke: 0.5pt), [b.], [Anne Boleyn is a man or a woman.], [$"MAN"(a) ∨ "WOMAN"(a)$], [$"Anne Boleyn" ∈ (⟦"MAN"⟧ ∪ ⟦"WOMAN"⟧ )$], [T], table.hline(stroke: 0.5pt), [c.], [Henry VIII is a man who snores.], [$"MAN"(h) ∧ "SNORE"(h)$], [$"Henry VIII" ∈ (⟦"MAN"⟧ ∩ ⟦"SNORE"⟧)$], [T], table.hline(stroke: 0.5pt), [d.], [All men snore.], [$∀ x["MAN"(x) → "SNORE"(x)]$], [$⟦"MAN"⟧ ⊆ ⟦"SNORE"⟧$], [F], table.hline(stroke: 0.5pt), [e.], [No women snore.], [$¬ ∃ x["WOMAN"(x) ∧ "SNORE"(x)]$], [$⟦"WOMAN"⟧ ∩ ⟦"SNORE"⟧  = ∅$], [T])
])

表 #tr("extab:13.21")b–e 中的解释可以从相应逻辑形式基于 例（19） 中提供的交集、并集和子集定义推导出来。例如，表 #tr("extab:13.21")b 中的 #en[or] 陈述构成一个声称：某个个体（安妮·博林）是两个集合之并集的成员，因为 $A∪ B$ 的定义涉及一个 #en[or] 陈述。一旦真值条件用集合关系陈述，我们就可以通过检查模型中指定的所指集合的成员资格来确定每个句子的真值。表 #tr("extab:13.21")b 中的陈述相对于模型 1 为真，因为个体安妮·博林是集合 $⟦"WOMAN"⟧$ 的成员，因而是 $⟦"MAN"⟧ ∪ ⟦"WOMAN"⟧$ 的成员。

=== 解释规则 <sec:13.5>
为表 #tr("extab:13.21") 中的个别句子陈述真值条件是有用的第一步，但还不能复现说话人在能产地使用语言时所能做的事情。最终目标是提供一般解释规则，根据句子的句法结构预测正确的真值条件。作为朝这个目标迈出的又一步，让我们回到（#exr("ex:13.22")a）中的句子，我们已经多次讨论过它。

#ex[
#sublist[
#sub("a.", [
King Henry VIII snores.#linebreak()
])
#sub("b.", [
Anne Boleyn  snores.
])
]

]

我们已经为简单句陈述了一条非形式的解释规则：（陈述）句子所表达的命题为真，当且仅当主语名词短语的所指对象是动词短语所指集合的成员。现在我们可以用稍微更形式化的方式重述这条规则。我们将假定小句的基本句法结构是 \[NP VP\]。我们希望陈述的语义规则与许可这一结构的句法规则平行运作，如 #exr("ex:13.23") 所暗示。（回想句子的语义值即所指是其真值。）

#ex[

#en[Syntax]: S  $→$  NP#subs[subj]  VP#linebreak()
#en[Semantics]: The semantic value of a sentence is ‘true’ if the semantic value of the subject is a member of the set which is the semantic value of the VP, and ‘false’ otherwise; $⟦"S"⟧$  = ‘true’  iff  $⟦"NP"_"subj" ⟧ ∈ ⟦"VP"⟧$ 

]

把这条规则应用于（#exr("ex:13.22")a）中的句子，我们得到 #exr("ex:13.24") 中的公式。这个公式说，句子为真当且仅当亨利八世是 #en[snores] 所指集合的成员。由于在我们的模型中这是真的，该句子相对于这个模型为真。同一解释规则使我们能够确定句子（#exr("ex:13.22")b）相对于这个模型为假。

#ex[

$⟦"King Henry VIII snores"⟧$  = ‘true’  iff  $⟦"King Henry VIII"⟧ ∈ ⟦"snores"⟧$ 

]

#exr("ex:13.24") 中的陈述可以用逻辑记号表达为（#exr("ex:13.25")a）。这个公式是评价涉及一位谓词的命题真值的一般规则的一个具体实例。这一一般规则如（#exr("ex:13.25")b）所示，它陈述命题 $P(α)$ 为真当且仅当 $α$ 所指称的实体是 #en[P] 所指集合的元素。

#ex[
#sublist[
#sub("a.", [
$⟦"SNORE"(h)⟧$  = ‘true’  iff  $⟦ h⟧ ∈ ⟦"SNORE"⟧$
])
#sub("b.", [
if $α$ refers to an entity and $P$ is a one-place predicate,#linebreak()
  then  $⟦ P(α)⟧$  = ‘true’  iff  $⟦ α ⟧ ∈ ⟦ P⟧$
])
] 
]

现在让我们给简单模型添加一些词汇项，把新版本称为模型 1$'$。这个修订模型大概反映了婚姻早期（约公元 1532–1533 年），当时亨利和安妮幸福相爱。还要注意托马斯·莫尔大约在这时已经失宠于国王。

#ex[
 Model 1$'$#linebreak()

#xenum((
[个体集合 $U = \{"King Henry VIII", "Anne Boleyn", "Thomas More"\}$],
[所指：#linebreak()

#table(columns: 3, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, [$⟦"MAN"⟧$], [=], [\{King Henry VIII, Thomas More\}], [$⟦"WOMAN"⟧$], [=], [\{Anne Boleyn\}], [$⟦"SNORE"⟧$], [=], [\{King Henry VIII\}], [$⟦"HAPPY"⟧$], [=], [\{King Henry VIII, Anne Boleyn\}], [$⟦"LOVE"⟧$], [=], [\{ $⟨$King Henry VIII, Anne Boleyn$⟩$, $⟨$Anne Boleyn, King Henry VIII$⟩$ \}], [$⟦"ANGRY_AT"⟧$], [=], [\{ $⟨$King Henry VIII, Thomas More$⟩$ \}], [$⟦ a⟧$], [=], [Anne Boleyn], [$⟦ h⟧$], [=], [King Henry VIII], [$⟦ t⟧$], [=], [Thomas More])],
))

]

模型 1$'$ 包括一些二位（即及物）谓词，应当使我们能够评价像 #exr("ex:13.27") 中的简单及物句。像 LOVE 或 ANGRY\_AT 这样的及物谓词的所指集合不是个体集合，而是有序对集合。句子（#exr("ex:13.27")a）表达（#exr("ex:13.28")a）中逻辑公式所陈述的命题。这个命题的真值条件用集合成员资格陈述在（#exr("ex:13.28")b）中：命题为真当且仅当有序对 $⟨$亨利八世，安妮·博林$⟩$ 是 LOVE 所指集合的成员。由于在模型 1$'$ 中这是真的，句子（#exr("ex:13.27")a）相对于这个模型为真。（#exr("ex:13.28")b）中的公式是（#exr("ex:13.28")c）所陈述的一般模式的一个实例。

#ex[
#sublist[
#sub("a.", [
King Henry VIII loves Anne Boleyn.#linebreak()
])
#sub("b.", [
King Henry VIII is angry at  Thomas More.
])
]

]

#ex[
#sublist[
#sub("a.", [
LOVE($h,a$)#linebreak()
])
#sub("b.", [
$⟦"LOVE"(h,a)⟧$  = ‘true’  
    iff  
    $⟨⟦ h⟧,⟦ a⟧ ⟩ ∈ ⟦"LOVE"⟧$
])
#sub("c.", [
if $α, β$ refer to entities and $P$ is a two-place predicate,#linebreak()
  then  $⟦ P(α,β)⟧$  = ‘true’  
  iff  
  $⟨⟦ α⟧,⟦ β⟧ ⟩ ∈ ⟦ P⟧$
])
] 
]

到目前为止我们一直在一次性处理完整句子的意义。这仅对迄今讨论的非常简单的句子类型才可能，但更重要的是它错过了练习的要点。如果我们希望说明句子意义的组合性质，建模说话人和听者解释新句子的能力，我们需要注意句法结构。#exr("ex:13.27") 中的句子与 #exr("ex:13.22") 中的句子具有相同的基本句法结构，即 \[NP VP\]。这表明 #exr("ex:13.23") 中陈述的解释规则也应当适用于 #exr("ex:13.27") 中的句子。

#exr("ex:13.27") 中的句子与 #exr("ex:13.22") 中的句子之间的主要句法差异是动词短语的结构：前者及物，后者不及物。为了把规则 #exr("ex:13.23") 应用于 #exr("ex:13.27") 中的句子，我们需要另一条规则来提供及物动词短语的语义值。直观地说，规则 #exr("ex:13.23") 说（陈述）句子所表达的命题为真当且仅当主语名词短语的所指对象是动词短语所指集合的成员。所以我们需要说句子（#exr("ex:13.27")a）为真当且仅当亨利八世属于某个集合。相关集合是什么？它将是所有爱安妮·博林的个体的集合。这个集合将是动词短语 #en[loves Anne Boleyn] 的所指集合。定义这样一个集合的标准记号如（#exr("ex:13.29")a）所示，它说这个动词短语的所指集合将是所有使得有序对 $⟨x,"Anne Boleyn"⟩$ 是及物动词 #en[love] 所指集合之元素的个体 $x$ 的集合。

#ex[
#sublist[
#sub("a.", [
$⟦italic("loves Anne Boleyn")⟧  = \{x: ⟨ x, "Anne Boleyn"⟩ ∈ ⟦"LOVE"⟧ \}$
])
#sub("b.", [
#en[Syntax]: VP  $→$  V#subs[trans]  NP#subs[obj]#linebreak()
#en[Semantics]: The semantic value of a VP containing a transitive verb meaning $P$ together with an object NP meaning $α$ is the set of all individuals $x$ for which $P(x,α)$ is true;#linebreak()
$⟦"VP"⟧  =  \{x: ⟨ x, ⟦"NP"_"obj"⟧ ⟩ ∈ ⟦"V"_"trans"⟧ \}$
])
] 
]

推导及物动词短语所指集合的一般规则陈述在（#exr("ex:13.29")b）中。由这条规则形成的所指集合是个体集合，所以问主语名词短语的所指对象是否是这些所指集合之一的成员是有意义的。换句话说，由规则（#exr("ex:13.29")b）形成的所指集合是适合在规则 #exr("ex:13.23") 中充当动词短语所指的那类集合。所以这种方法使我们能够建模句子所指的逐步推导。 #exr("ex:13.23") 中陈述的解释规则适用于及物句和不及物句。在及物句的情况下，规则（#exr("ex:13.29")b）“馈入”或提供规则 #exr("ex:13.23") 的输入。

规则 #exr("ex:13.23") 也可以应用于像 #exr("ex:13.30") 这样带有非动词谓词的不及物句，只要我们能够确定动词短语的所指集合。

#ex[
#sublist[
#sub("a.", [
King Henry VIII is happy.#linebreak()
])
#sub("b.", [
King Henry VIII is a man.#linebreak()
])
#sub("c.", [
King Henry VIII is a happy man.
])
]

]

我们可以假定系词 #en[is] 的语义贡献基本为零（除了我们暂时忽略的时态）。这意味着动词短语 #en[is happy] 的所指集合将与 $⟦"HAPPY"⟧$ 相同，后者是个体集合。目前我们还假定谓语名词短语中不定冠词的语义贡献为零。#footnote[这一假定只适用于谓语名词短语，不适用于论元位置上的无定名词短语。] 所以动词短语 #en[is a man] 的所指集合将与 $⟦"MAN"⟧$ 相同，这也是个体集合。一般来说，普通名词和许多形容词的所指集合与不及物动词的所指集合属于同一类型；这在 #exr("ex:13.26") 中赋予的所指中可以观察到。因此使用规则 #exr("ex:13.23") 解释句子（#exr("ex:13.30")a–b）不需要额外工作。

句子（#exr("ex:13.30")c）更复杂，因为谓语名词短语既包含修饰形容词也包含中心名词。与及物动词一样，我们可以通过问该句子断言亨利八世属于什么集合来确定动词短语（在此例中是 #en[is a happy man]）的所指集合。这里相关集合是幸福男人的集合，即所有既幸福又是男人的个体的集合。

#en[happy man] 中词义的组合遵循我们已经结合短语 #en[yellow submarine] 讨论过的同一模式。（#exr("ex:13.30")c）中断言的命题可以用（#exr("ex:13.31")a）中的公式表示。这个命题的真值条件用集合成员资格陈述在（#exr("ex:13.31")b）中。（回想 例（19） 中给出的交集定义。）解释修饰形容词的一般规则陈述在（#exr("ex:13.31")c）中；我们用类别标签 N$'$ 表示由 A+N 形成的成分。再次忽略系词和不定冠词任何可能的语义贡献，动词短语 #en[is a happy man] 的所指集合就是 $⟦"HAPPY"⟧ ∩ ⟦"MAN"⟧$。这是个体集合，所以规则 #exr("ex:13.23") 也将正确适用于句子（#exr("ex:13.30")c）。

#ex[
#sublist[
#sub("a.", [
$"HAPPY"(h) ∧ "MAN"(h)$#linebreak()
])
#sub("b.", [
$⟦"HAPPY"(h) ∧ "MAN"(h)⟧$  = ‘true’  iff  $⟦ h⟧ ∈ (⟦"HAPPY"⟧ ∩ ⟦"MAN"⟧)$
])
#sub("c.", [
#en[Syntax]: N$'$ $→$  A N#linebreak()
     #en[Semantics]: The semantic value of an N$'$ constituent containing a modifying adjective and a head noun is the intersection of the semantic values of the adjective and noun;#linebreak()
$⟦"A N"⟧$  =  $⟦"A"⟧ ∩ ⟦"N"⟧$
])
] 
]

=== 结语 <sec:13.6>
本章对 #exr("ex:13.4")、#exr("ex:13.27") 和 #exr("ex:13.30") 中的简单句子的意义进行了一个组合分析。我们为形如 \[NP VP\] 的简单小句制定了语义解释规则（见规则 #exr("ex:13.23")），为及物动词短语制定了类似规则（规则（#exr("ex:13.29")b）），并为形容词修饰语制定了规则（（#exr("ex:13.31")c））。我们说明了这些规则如何能够以逐步方式应用，从句子所含词的所指以及这些词句法组合的方式推导出简单句子的真值条件。

在后面章节讨论量词、条件句、时态标记等的意义时，我们将更多地聚焦于理解现象而不是形式化规则系统，但我们仍将大量借助本章引入的概念。此外，后续一切内容中的一个重要假定是：我们对这些成分意义的描述必须与本章所例示的组合分析相容。

#readingbox([延伸阅读], [
关于集合论的良好简要导论，见 Allwood & Andersson 等 #cite(<AllwoodEtAl1977>, supplement: [ch. 2])、Martin #cite(<Martin1987>, supplement: [ch. 2])、Coppock #cite(<Coppock2016>, supplement: [ch. 2]) 和 McCawley #cite(<McCawley1981a>, supplement: [ch. 5])。可读的入门教材包括 Halmos #cite(<Halmos1960>) 和 Enderton #cite(<Enderton1977>)。真值条件语义学的形式导论见 Dowty & Wall 等 #cite(<DowtyEtAl1981>) 和 Heim & Kratzer #cite(<HeimKratzer1998>)。非形式讨论见 Bach #cite(<Bach1989>) 和 Portner #cite(<Portner2005>)。模型论的简要介绍见 Hodges #cite(<Hodges2013>)。该主题的标准教材包括 Chang & Keisler #cite(<ChangKeisler1990>) 和 Hodges #cite(<Hodges1997>)。
])

#readingbox([讨论练习], [
#para[A. Set theory.]

填写下列表格：

#table(columns: (auto, 1fr, 1fr, 1fr), align: (left + top, left + top, left + top, left + top), column-gutter: 0.8em, row-gutter: 0.4em,
  [], [集合 $A$], [集合 $B$], [$A ∩ B$],
  [a.], [所有哺乳动物的集合], [所有产卵动物的集合], [所有#sc[单孔类动物]#sups[#en[a]]的集合],
  [b.], [$\{p,q,s,t\}$], [$\{q,t,w,x\}$], [],
  [c.], [所有奇数的集合], [所有偶数的集合], [],
  [d.], [披头士所有成员的集合], [所有名字为双音节的人的集合], [],
  [e.], [所有好莱坞明星的集合], [所有加利福尼亚州长（过去和现在）的集合], [],
)#linebreak()#sups[#en[a]]鸭嘴兽加四种针鼹。

#table(columns: (auto, 1fr, 1fr, 1fr), align: (left + top, left + top, left + top, left + top), column-gutter: 0.8em, row-gutter: 0.4em,
  [], [集合 $A$], [集合 $B$], [$A ∪ B$],
  [a.], [旧约全书所有书卷的集合], [新约全书所有书卷的集合], [圣经正典书卷的集合],
  [b.], [$\{p,q,s,t\}$], [$\{q,t,w,x\}$], [],
  [c.], [所有奇数的集合], [所有偶数的集合], [],
  [d.], [英国上议院所有成员的集合], [英国下议院所有成员的集合], [],
  [e.], [所有英国女性君主的集合], [所有法国女性君主的集合#sups[#en[a]]], [],
)#linebreak()#sups[#en[a]]注：法国没有女性君主。

#table(columns: 4, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, table.hline(stroke: 0.5pt), [], [Set $A$], [Set $B$], [$A-B$], table.hline(stroke: 0.5pt), [a.], [nations that have won at least one FIFA World Cup title], [nations that have won a FIFA World Cup title playing in their own homeland], [\{Brazil, Spain\} (as of Dec. 2018)], table.hline(stroke: 0.5pt), [b.], [$\{p,q,s,t\}$], [$\{q,t,w,x\}$], [], table.hline(stroke: 0.5pt), [c.], [the set of all integers], [the set of all even numbers], [], table.hline(stroke: 0.5pt), [d.], [the set of all cordates], [the set of all renates], [], table.hline(stroke: 0.5pt), [e.], [the set of all French monarchs], [the set of all female French monarchs], [])

#table(columns: 4, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, table.hline(stroke: 0.5pt), [], [Set $A$], [Set $B$], [$A ⊆ B$?], table.hline(stroke: 0.5pt), [a.], [the set of all #sc[monotremes]], [the set of all mammals], [], table.hline(stroke: 0.5pt), [b.], [$\{p,q,s,t\}$], [$\{q,t,w,x\}$], [], table.hline(stroke: 0.5pt), [c.], [the set of all odd numbers], [the set of all integers], [], table.hline(stroke: 0.5pt), [d.], [the set of all cordates], [the set of all renates], [], table.hline(stroke: 0.5pt), [e.], [the set of all Indo-European  languages], [the set of all SVO languages], [])

#para[B. Model theory]

#ex[
#sublist[
#sub("a.", [
the set of individuals $U$ = \{Able, Baker, Charlie, Doug, Echo, Fred, Geronimo\}
])
#sub("b.", [
denotation assignments:#linebreak()
  
#table(columns: 3, align: center + horizon, inset: (x: 5pt, y: 3.2pt), stroke: none, [$⟦"FISH"⟧$], [=], [\{Able, Baker, Charlie, Doug\}], [$⟦"SUBMARINE"⟧$], [=], [\{Echo\}], [$⟦"SEAHORSE"⟧$], [=], [\{Fred, Geronimo\}], [$⟦"RED"⟧$], [=], [\{Able, Baker, Fred\}], [$⟦"GREEN"⟧$], [=], [\{Charlie, Geronimo\}], [$⟦"BLUE"⟧$], [=], [\{Doug, Echo\}], [$⟦"SWIM"⟧$], [=], [\{Able, Baker, Charlie, Doug, Fred, Geronimo\}], [$⟦"OCTOPUS"⟧$], [=], [∅], [$⟦"FOLLOW"⟧$], [=], [\{$⟨$Able, Echo$⟩$, $⟨$Doug, Able$⟩$, $⟨$Doug, Echo$⟩,⟨$Charlie, Fred$⟩$\}], [$⟦ a⟧$], [=], [Able], [$⟦ b⟧$], [=], [Baker], [$⟦ c⟧$], [=], [Charlie], [$⟦ d⟧$], [=], [Doug], [$⟦ e⟧$], [=], [Echo], [$⟦ f⟧$], [=], [Fred], [$⟦ g⟧$], [=], [Geronimo])
])
] 
    

]

#ex[
  
    Complete the table on the next page by providing logical formulae and set-theoretic interpretations for sentences (e–i), and evaluate the truth value of each sentence relative to the model provided above.

]

#ex[
#sublist[
#sub("a.", [
Henry snores.#linebreak()
])
#sub("b.", [
Henry loves Jane.#linebreak()
])
#sub("c.", [
Henry is a happy man.
])
]
    
]

#table(columns: (auto, 1.3fr, 1fr, 1.3fr, auto), align: (left + top, left + top, left + top, left + top, center + top), column-gutter: 0.6em, row-gutter: 0.4em,
  [], [英语句子], [逻辑形式], [集合解释], [真值],
  [a.], [#en[Geronimo is a seahorse].], [$"SEAHORSE"(g)$], [$"Geronimo" ∈ ⟦"SEAHORSE"⟧$], [T],
  [b.], [#en[Doug is a blue fish].], [$"BLUE"(d) ∧ "FISH"(d)$], [$"Doug" ∈ (⟦"BLUE"⟧ ∩ ⟦"FISH"⟧)$], [T],
  [c.], [#en[Charlie is red or green].], [$"RED"(c) ∨ "GREEN"(c)$], [$"Charlie" ∈ (⟦"RED"⟧ ∪ ⟦"GREEN"⟧)$], [T],
  [d.], [#en[All fish are red].], [$∀ x["FISH"(x) → "RED"(x)]$], [$⟦"FISH"⟧ ⊆ ⟦"RED"⟧$], [F],
  [e.], [#en[Echo swims].], [], [], [],
  [f.], [#en[All fish swim].], [], [], [],
  [g.], [#en[No submarine is red].], [], [], [],
  [h.], [#en[Some seahorse is green].], [], [], [],
  [i.], [#en[Two fish are red].], [], [], [],
)
])

#readingbox([家庭作业], [
#para[A:]

假定下列个体被包含在我们的论域中：#linebreak()

#columns(2)[
$⟦b⟧$ = 班纳特太太#linebreak() $⟦c⟧$ = 柯林斯先生#linebreak() $⟦d⟧$ = 达西先生#linebreak() $⟦e⟧$ = 伊丽莎白（班纳特）#linebreak() $⟦l⟧$ = 莉迪亚（班纳特）#linebreak() $⟦w⟧$ = 威克姆先生#linebreak()
]

为下列每个逻辑公式提供英语翻译和用集合记号陈述的解释。然后构造一个模型，使句子（2–3）为假，其余（包括 1）为真。#footnote[大致模仿 Saeed #cite(<Saeed2009>, supplement: [350])。]

#xenum((
[$"LOVE"(d,e)$

#readingbox([Model answer], [
英语翻译：“达西先生爱/爱过伊丽莎白。”真值条件：$⟨$达西，伊丽莎白$⟩ ∈ ⟦"LOVE"⟧$
])],
[$"REJECT"(e,c)$],
[$∀ x [("MAN"(x)∧ "WEALTHY"(x)) → "ADMIRE"(b,x)]$],
[$∃ x ["MAN"(x) ∧ "WEALTHY"(x) ∧ "ADMIRE"(b,x)]$],
[$¬ ∃ x ["WOMAN"(x) ∧ "LOVE"(x,c)]$],
[$"DECEIVE"(w,l) ∧ "RESCUE"(d,l)$],
[$∀ x ["WOMAN"(x) → "CHARM"(w,x)] ∧ ∀ y ["MAN"(y) → "ANGER"(w,y)]$],
))

])
