#import "../template.typ": *
#import "../refs.typ": *

== 量词 <sec:14>
=== 引言 <sec:14.1>
正如我们在#ref(<sec:13>, supplement: none)中指出的，（#exr("ex:14.1")a–c）中的句子似乎需要对迄今发展出的简单解释规则作一些修改：

#ex[
#sublist[
#sub("a.", [
All men snore.#linebreak()
])
#sub("b.", [
No women snore.#linebreak()
])
#sub("c.", [
Some man snores.
])
]

]

那一章讨论的大多数句子都以专名作论元。我们把那些句子分析为断言某个特定个体（主语名词短语的所指对象）是某个特定集合（动词短语的所指集合）的成员。（#exr("ex:14.1")a–c）中的句子提出了新挑战，因为主语名词短语是量化名词短语，并不指称特定个体。

像 #en[all]、#en[some] 和 #en[no] 这样的量词词项已被语义学家深入研究，本章概述其中一些研究。在第 #ref(<sec:14.2>, supplement: none) 节中，我们为如下有点令人惊讶的主张提供证据：量词词项表达两个集合之间的关系。这一洞见（我们将论证它来自组合性的一般原则）为后续一切提供了关键基础。在第 #ref(<sec:14.3>, supplement: none) 节中，我们说明为什么我们在#ref(<sec:4>, supplement: none)中引入的标准谓词逻辑记号不能表达某些种类量词的意义。然后我们引入一种不同的格式，称为#sc[受限量词]记号，它克服了这个问题。在第 #ref(<sec:14.4>, supplement: none) 节中，我们讨论两类量词词项：#sc[基数词量词]与#sc[比例量词]，它们在语义属性和句法分布上都不同。第 #ref(<sec:14.5>, supplement: none) 节讨论量词的一个重要属性，在#ref(<sec:4>, supplement: none)中简要提及过，即它们可能与同一句子中出现的其他量词（或各种其他类型表达）产生歧义辖域关系。

=== 量词作为集合之间的关系 <sec:14.2>
让我们先问句子（#exr("ex:14.1")a）对世界作出了什么声称。它在什么情况下为真？直观地说，在任何所有是男人的个体都具有打鼾属性的情境中，它为真；也就是说，当 $⟦"MAN"⟧$ 所指集合的每个成员也是 $⟦"SNORE"⟧$ 所指集合的成员时。但正如我们可以从 例（19） 最后一行所示的子集关系定义中看到的（#ref(<sec:13>, supplement: none)，例（19）），这等价于说 $⟦"MAN"⟧$ 是 $⟦"SNORE"⟧$ 的子集。

现在让我们思考这个意义如何组合。我们说过句子 #en[All men snore] 表达一个断言：所有男人的集合是所有打鼾实体的集合的子集。这一解释表达在 #exr("ex:14.2") 的公式中。显然，#en[men] 的语义贡献是 $⟦"MAN"⟧$，#en[snore] 的语义贡献是 $⟦"SNORE"⟧$。这意味着 #en[all] 的语义贡献只能是子集关系本身。

#ex[

$⟦$#en[All men snore]$⟧ =$ true ↔  $⟦$MAN$⟧$  ${⊆}$ $⟦$SNORE$⟧$ 

]

现在，说 #en[all] 实际上意味着“子集”可能显得古怪，但组合性原则似乎把我们引向这个结论。子集关系是两个集合之间的关系。因此，我们可以把限定词 #en[all] 看作指示某两个集合之间成立某种关系（在此例中，所有男人的集合与所有打鼾个体的集合）。

现在考虑句子（#exr("ex:14.1")b）#en[No women snore]。这个句子在什么情况下为真？直观地说，在任何没有一个女人具有打鼾属性的情境中它为真；也就是说，当没有任何个体同时是 $⟦"WOMAN"⟧$ 所指集合和 $⟦"SNORE"⟧$ 所指集合的成员时。但根据#ref(<sec:13>, supplement: none)的 例（19） 中给出的#en[交集]定义（例（19）），这等价于说 $⟦"WOMAN"⟧$ 与 $⟦"SNORE"⟧$ 的交集是空的。这个解释表达在 #exr("ex:14.3") 的公式中。用我们上面所用的同样推理，组合性原则使我们得出结论：限定词 #en[no] 意味着“空交集”。这同样是两个集合之间的关系。

#ex[

$⟦$#en[No woman snores]$⟧ =$ true ↔  ($⟦$WOMAN$⟧$  ${∩}$ $⟦$SNORE$⟧ =$ ∅)

]

句子（#exr("ex:14.1")c）#en[Some man snores] 在任何至少有一个是男人的个体具有打鼾属性的情境中为真。这等价于说 $⟦"MAN"⟧$ 与 $⟦"SNORE"⟧$ 的交集非空，如 #exr("ex:14.4") 所示。组合性原则使我们得出结论：限定词 #en[some] 意味着“非空交集”。

#ex[

$⟦$#en[Some man snores]$⟧ =$ true ↔  ($⟦$MAN$⟧$  ${∩}$ $⟦$SNORE$⟧ ≠$ ∅)

]

帮助语义学家理解 #en[all]、#en[some] 和 #en[no] 这类量词词项意义贡献的关键洞见是：这些词命名两个集合之间的关系。#exr("ex:14.5") 中的表列出了这些以及另外几个量化限定词，显示它们的解释被陈述为两个集合之间的关系。在这些例子中，两个集合是 $⟦"STUDENT"⟧$（所有学生的集合，为方便我们称为 $S$）和 $⟦"BRILLIANT"⟧$（所有才华出众者的集合，为方便我们称为 $B$）。

#ex[
#sublist[
#sub("a.", [
All students are brilliant.$S ⊆ B$
])
#sub("b.", [
No students are brilliant.$S  ∩ {B} = ∅$
])
#sub("c.", [
Some students are brilliant.$|S ∩ B| ≥ 2$
])
#sub("d.", [
A/Some student is brilliant.$S  ∩ B ≠ ∅$; or:  $|S ∩ B| ≥ 1$
])
#sub("e.", [
Four students are brilliant.$|S ∩ B | = 4$
])
#sub("f.", [
Most students are brilliant.$|S ∩ B | > |S - B|$; or: $|S ∩ B| > 1/2|S|$
])
#sub("g.", [
Few students are brilliant.\[t\]5.7cm$|S ∩ B | <$ some contextually defined#linebreak()#h(1em)#h(1fr) number
])
] 
]

回想#ref(<sec:9>, supplement: none)，数词似乎允许两种不同解释。鉴于那一讨论，这个句子根据语境可以意味着 $|S ∩ B| = 4$ 或 $|S ∩ B| ≥ 4$。就本章目的而言，我们忽略“至少”读法。

注意我们通过说明复数 #en[some]（如 #exr("ex:14.5")c）表示基数至少为二的交集，区分了 #en[some] 的复数用法与单数用法。#exr("ex:14.5h") 中暗示的解释表明 #en[both] 的意义包括子集关系和第一个集合基数等于二的断言。这等于说 #en[both] 意味着“它们全部两个”。严格说来，把关于基数的信息当作预设可能更准确，因为意义的那部分在疑问句（#en[Are both students brilliant?]）、条件句（#en[If both students are brilliant, then …]）等中得以保留。不过我们在这里不深入这个问题。

#exr("ex:14.5") 中的所有例子都涉及两个集合之间的关系。我们可以把这类量词称为二位量词。三位量词也可能，即表达三个集合之间关系的量词。#exr("ex:14.6") 提供了一些例子。

#ex[
#sublist[
#sub("a.", [
#en[Half as many] guests attended #en[as] were invited.#linebreak()
| $⟦$GUEST$⟧$  ${∩}$ $⟦$ATTEND$⟧$  |  $=  $  ½  | $⟦$GUEST$⟧$  ${∩}$ $⟦$INVITED$⟧$  |
])
#sub("b.", [
In every Australian election from 1967 to 1998, #en[more] men #en[than] women voted for the Labor party.#linebreak()
$|⟦ "MAN" ⟧ ∩  \{x$: $⟨ x, l⟩ ∈ ⟦"VOTE_FOR"⟧ \}|  >$ #linebreak() 
$| ⟦ "WOMAN" ⟧ ∩ \{x$: $⟨ x, l⟩ ∈ ⟦ "VOTE_FOR"⟧ \}|$
])
] 
]

量化限定词所表达的那类意义也可以由副词表达。Lewis #cite(<Lewis1975>) 把 #en[always]、#en[sometimes]、#en[never] 等副词称为“非选择量词”，因为它们可以量化各种不同种类的事物。#exr("ex:14.7") 中的例子显示这些副词量化时间：#en[always] 意味着“在所有时间”，#en[never] 意味着“在任何时间都不”，等等。#exr("ex:14.8") 中的例子显示这些同样的副词量化个体实体。如果（#exr("ex:14.8")b）中的 #en[usually] 被解释为量化时间，那将意味着狗眼睛的颜色可能从一刻到下一刻改变。如果（#exr("ex:14.8")c）中的 #en[sometimes] 被解释为量化时间，那将意味着一块煤的硫含量可能从一刻到下一刻改变。

#ex[
#sublist[
#sub("a.", [
In his campaigns Napoleon #en[always] relied upon surprise and speed.#footnote[#link("http://www.usafa.edu/df/dfh/docs/Harmon28.pdf")[http://www.usafa.edu/df/dfh/docs/Harmon28.pdf]] #linebreak()
])
#sub("b.", [
Churchill #en[usually] took a nap after lunch.#linebreak()
])
#sub("c.", [
De Gaulle #en[sometimes] scolded his aide-de-camp (= Chief of Staff).#linebreak()
])
#sub("d.", [
George Washington #en[never] told a lie.
])
]

]

#ex[
#sublist[
#sub("a.", [
A triangle #en[always] has three sides. (= ‘#en[All] triangles have three sides.’)#linebreak()
])
#sub("b.", [
Dogs #en[usually] have brown eyes. (= ‘#en[Most] dogs have brown eyes.’)#linebreak()
])
#sub("c.", [
Bituminous coal #en[sometimes] contains more than one percent sulfur by weight. (= ‘#en[Some] bituminous coal contains more than one percent sulfur by weight.’)#linebreak()
])
#sub("d.", [
A rectangle #en[never] has five corners. (= ‘#en[No] rectangles have five corners.’)
])
]

]

在一些语言中（包括英语），像 #en[all] 这样的量化限定词可以选择性地出现在状语位置，如 #exr("ex:14.9") 所示。这种交替常被称为#sc[量词浮动]：

#ex[
#sublist[
#sub("a.", [
#en[All] the children will go to the party.#linebreak()
])
#sub("b.", [
The children will #en[all] go to the party.
])
]

]

并非所有语言都使用量化限定词；状语量词在跨语言上似乎更常见。表达量词意义的其他策略也有证实：量词性词根、动词词缀、小品词等。据称有些语言中可用来表达量化的句法手段限制了所能表达的量词意义范围。#footnote[Baker #cite(<Baker1995>)、Bittner #cite(<Bittner1995>)、Koenig & Michelson #cite(<KoenigMichelson2010>)。] 下面讨论中的大多数例子涉及英语量化限定词，它们一直是大量研究的焦点。然而我们不应忘记其他量化策略也很常见。

=== 逻辑形式中的量词 <sec:14.3>
我们把 #en[all] 分析为指称子集关系、把 #en[no] 解释为“空交集”、把 #en[some] 解释为“非空交集”，这反映在我们在#ref(<sec:4>, supplement: none)中为涉及这些词的句子提出的逻辑形式中。这些逻辑形式在 #exr("ex:14.10") 中重复。

#ex[
#sublist[
#sub("a.", [
#en[All men snore].  $∀ x ["MAN"(x) → "SNORE"(x)]$#linebreak()
])
#sub("b.", [
#en[No women snore].  $¬∃ x["WOMAN"(x) ∧ "SNORE"(x)]$#linebreak()
])
#sub("c.", [
#en[Some man snores].  $∃ x["MAN"(x) ∧ "SNORE"(x)]$
])
]

]

现在我们可以理解为什么这些形式可以作为英语量词词项的翻译。（#exr("ex:14.10")a）中材料蕴涵（$→$）的使用来自我们在#ref(<sec:13>, supplement: none)中呈现的子集关系定义，这里在（#exr("ex:14.11")a）中重复。（#exr("ex:14.10")b–c）中逻辑 $∧$“且”的使用来自#ref(<sec:13>, supplement: none)中呈现的集合交集定义，这里在（#exr("ex:14.11")b）中重复。

#ex[
#sublist[
#sub("a.", [
$(A ⊆ B)  ↔   ∀ x[(x ∈ A) → (x ∈ B)]$  #h(1fr) \[#sc[subset]\] #linebreak()
$(⟦ "MAN" ⟧ ⊆ ⟦ "SNORE" ⟧ )  ↔   ∀ x[(x ∈ ⟦ "MAN"⟧ ) → (x ∈ ⟦ "SNORE" ⟧ )]$
])
#sub("b.", [
$∀ x[x ∈ (A ∩ B)  ↔   ((x ∈ A) ∧ (x ∈ B))]$  #h(1fr) \[#sc[intersection]\] #linebreak()
($⟦ "MAN"⟧ ∩ ⟦ "SNORE"⟧ ≠ ∅$) $↔  ∃ x[(x ∈ ⟦ "MAN" ⟧) ∧ (x ∈ ⟦ "SNORE" ⟧)]$
])
] 
]

许多其他量词意义也可以用基本谓词逻辑记号表达。例如，名词短语 #en[four men] 可以如 #exr("ex:14.12") 所示翻译：

#ex[

#en[Four men snore].#linebreak()
$∃ w ∃ x ∃ y ∃ z [w≠ x ≠ y ≠ z ∧ "MAN"(w) ∧ "MAN"(x) ∧ "MAN"(y) ∧ "MAN"(z) ∧ "SNORE"(w) ∧ "SNORE"(x) ∧ "SNORE"(y) ∧ "SNORE"(z)]$

]

即使在这个简单例子中我们也能看到，标准谓词逻辑记号对这项任务来说是一种有点笨拙的工具。此外，事实证明有些量词意义完全不能用我们迄今引入的谓词逻辑表达。例如，（#exr("ex:14.5")f）中对 #en[most] 暗示的解释是：两个集合之交集的基数大于第一个集合基数的一半。这里的基本问题是我们迄今使用的逻辑谓词表示个体实体的属性。这类逻辑称为#sc[一阶逻辑]。然而，集合的基数不是任何个体的属性，而是集合整体的属性。为了表达像 #en[most] 这样的量词意义，我们需要某种版本的#sc[二阶逻辑]，它处理个体集合的属性。

例如，我们可以把像 #en[most men] 这样的名词短语的所指集合定义为大多数男人都为真的所有属性的集合。句子 #en[Most men snore] 为真当且仅当打鼾的属性是 $⟦$#en[most men]$⟧$ 的成员。#footnote[这种把量化名词短语视为指称集合之集合的分析称为广义量词方法。量化名词短语本身的意义称为广义量词，这导致 #en[quantifier] 一词的使用有一定歧义。有时用它指整个名词短语，有时只指量化限定词。] 然而这种方法的数学形式体系比本书所能处理的更复杂。我们与其试图推演所有技术细节，不如从这里开始采用更具描写性的方法。

表达包含像 #en[most] 这类量词意义的命题的一种便利方式称为#sc[受限量词]记号。这种记号由三部分组成：量词算子、限制和核域。在例（#exr("ex:14.13")a）中，算子是 #en[most]；限制是开放命题“$"STUDENT"(x)$”；核域是开放命题“$"BRILLIANT"(x)$”。这一格式也可用于其他量词，如（#exr("ex:14.13")b–c）所示。

#ex[
#sublist[
#sub("a.", [
#en[Most students are brilliant].  \[#en[most] $x$: $"STUDENT"(x)$\] $"BRILLIANT"(x)$#linebreak()
#h(1em)#sc[(operator] = “#en[most]”; #sc[restriction] = “$"STUDENT"(x)$”;#linebreak()
#h(1em)#sc[scope] = “$"BRILLIANT"(x)$”)
])
#sub("b.", [
#en[No women snore].  \[#en[no] $x$: $"WOMAN"(x)$\] $"SNORE"(x)$#linebreak()
])
#sub("c.", [
#en[All brave men are lonely].  \[#en[all] $x$: $"MAN"(x) ∧ "BRAVE"(x)$\] $"LONELY"(x)$
])
] 
]

与标准逻辑记号相比，使用这种受限量词记号使我们能够采用统一程序把含有量化限定词的句子翻译成逻辑公式：

#xbullets((
[量化限定词本身指定算子；],
[包含量化限定词的名词短语其余部分指定限制中的材料；],
[句子其余部分指定核域中的材料。],
))

例如，（#exr("ex:14.13")c）中的量化限定词是 #en[all]；它决定算子。包含量化限定词的名词短语其余部分是 #en[brave men]；它指定限制中的材料（$"MAN"(x) ∧ "BRAVE"(x)$）。句子其余部分（#en[are lonely]）指定核域中的材料（$"LONELY"(x)$）。#exr("ex:14.14") 提供了额外例子。

#ex[
#sublist[
#sub("a.", [
#en[Most men who snore are libertarians].#linebreak()
  \[#en[most] $x$: $"MAN"(x) ∧ "SNORE"(x)$\] $"LIBERTARIAN"(x)$#linebreak()
])
#sub("b.", [
#en[Few strict Baptists drink or smoke].#linebreak()
  \[#en[few] $x$: $"BAPTIST"(x) ∧ "STRICT"(x)$\] $"DRINK"(x) ∨ "SMOKE"(x)$#footnote[This logical rendering of the sentence meaning ignores the fact that #en[strict] is actually a non-intersective adjective. See #ref(<sec:15>, supplement: none) for discussion.]
])
]

]

当然，这种格式的翻译并不告诉我们量化限定词实际意味着什么；每个量词的意义需要单独定义，如 #exr("ex:14.15") 所示：

#ex[
#sublist[
#sub("a.", [
$Q(x)  ↔   ⟦ P⟧  ⊆ ⟦ Q ⟧$ #linebreak()
])
#sub("b.", [
\[#en[no] $x$: $P(x)$\] $Q(x)  ↔   ⟦ P ⟧ ∩ ⟦ Q ⟧ = ∅$ #linebreak()
])
#sub("c.", [
\[#en[four] $x$: $ P(x)$\] $Q(x) ↔   | ⟦ P ⟧ ∩ ⟦ Q ⟧| =  4$#linebreak()
])
#sub("d.", [
\[#en[most] $x$: $ P(x)$\] $Q(x)  ↔  | ⟦ P ⟧ ∩ ⟦ Q ⟧ | >  "½" |⟦ P ⟧|$
])
]

]

正如这些定义所示，量化限定词命名两个集合之间的关系：一个由限制中的谓词定义（在 #exr("ex:14.15") 的公式中由 P 表示），另一个由辖域中的谓词定义（由 Q 表示）。#exr("ex:14.13") 中例子的解释在 #exr("ex:14.16") 中给出。利用这些例子研究受限量词记号中逻辑形式的限制内容和辖域内容如何被插入到集合论解释中。

#ex[
#sublist[
#sub("a.", [
#en[Most students are brilliant].#linebreak()
\[#en[most] $x$: $ "STUDENT"(x)$\] $"BRILLIANT"(x)$#linebreak()
$|⟦ "STUDENT" ⟧ ∩ ⟦ "BRILLIANT" ⟧ | > "½" | ⟦ "STUDENT" ⟧|$
])
#sub("b.", [
#en[No women snore].#linebreak()
\[#en[no] $x$: $ "WOMAN"(x)$\] $"SNORE"(x)$#linebreak()
$⟦ "WOMAN" ⟧ ∩ ⟦ "SNORE" ⟧ = ∅$#linebreak()
])
#sub("c.", [
#en[All brave men are lonely].#linebreak()
\[#en[all] $x$: $ "MAN"(x) ∧ "BRAVE"(x)$\] $"LONELY"(x)$#linebreak()
$(⟦ "MAN" ⟧ ∩ ⟦ "BRAVE" ⟧ ) ⊆ ⟦ "LONELY" ⟧$
])
] 
]

无论量化名词短语是主语、宾语还是旁格论元，同一程序都适用。#exr("ex:14.17") 给出了一些量化宾语名词短语的例子。

#ex[
#sublist[
#sub("a.", [
#en[John loves all pretty girls.]#linebreak()
\[#en[all] $x$: $ "GIRL"(x) ∧ "PRETTY"(x)$\] $"LOVE"(j,x)$#linebreak()
$(⟦ "GIRL" ⟧ ∩ ⟦ "PRETTY" ⟧) ⊆  \{x$: $ ⟨ j,x⟩  ∈ ⟦ "LOVE" ⟧ \}$
])
#sub("b.", [
#en[Susan has married a cowboy who teases her.]#linebreak()
\[#en[an] $x$: $ "COWBOY"(x) ∧ "TEASE"(x,s)$\] $"MARRY"(s,x)$#linebreak()
$(⟦ "COWBOY" ⟧ ∩ \{x$: $ ⟨ x,s ⟩ ∈  ⟦ "TEASE" ⟧ \}) ∩  \{y$: $ ⟨ s,y ⟩  ∈ ⟦ "MARRY" ⟧  \} ≠ ∅$
])
] 
]

至少暂时，我们将把冠词 #en[the] 和 #en[a(n)] 暂时当作量化限定词。我们将在下面第 #ref(<sec:14.4>, supplement: none) 节讨论定冠词。目前我们把不定冠词当作存在量词，如（#exr("ex:14.17")b）所示。（注意这适用于论元名词短语中的不定冠词，不适用于谓语名词短语。我们在#ref(<sec:13>, supplement: none)中提出，谓语名词短语中的不定冠词通常不贡献任何独立意义。）

像 #en[someone]、#en[everyone]、#en[no one]、#en[something]、#en[nothing]、#en[anything]、#en[everywhere] 等复合词包含一个量词词根加上另一个把量化限制到一般类别（人、物、地点等）的词根。把这一“分类词”意义作为谓词包含在量词的限制中常常是有帮助的，如 #exr("ex:14.18") 所示。

#ex[
#sublist[
#sub("a.", [
#en[Everyone loves Snoopy].         #h(1fr)  \[#en[all] $x$: $"PERSON"(x)$\] $"LOVE"(x,s)$#linebreak()
])
#sub("b.", [
#en[Columbus discovered something]. #h(1fr) \[#en[some] $x$: $"THING"(x)$\] $"DISCOVER"(c,x)$#linebreak()
])
#sub("c.", [
#en[Nowhere on Earth is safe].      #h(1fr) \[#en[no] $x$: $"PLACE"(x) ∧ "ON"(x,e)$\] $"SAFE"(x)$
])
]

]

=== 两类量词 <sec:14.4>
像 #en[all]、#en[every] 和 #en[most] 这样的量词限定词称为#sc[比例量词]，因为它们表达这样一个想法：某一类别的一定比例包含在另一个类别中。某些复杂限定词如 #en[four out of (every) five] 也是比例量词。相比之下，像 #en[no]、#en[some]、#en[four] 和 #en[several] 这样的量词限定词称为#sc[基数词量词]，因为它们提供关于两个集合之交集的基数信息。#footnote[比例量词有时称为#sc[强量词]，基数词量词有时称为#sc[弱量词]。] #en[Several] 是模糊的；对大多数说话人来说，它大概表示包含不止两个成员的集合，但不会多太多（少于十个？少于七个？）。不过它清楚表达的是基数而不是比例。

限定词 #en[many] 和 #en[few] 在基数涵义与比例涵义之间有歧义。句子（#exr("ex:14.19")a）可以以一种不矛盾的方式解释，即使加州理工学院的学生人数只占美国总人口的极小部分。然而这种解释必须涉及 #en[many] 和 #en[few] 的比例涵义；基数涵义会产生矛盾。句子（#exr("ex:14.19")b）只能解释为涉及 #en[many] 和 #en[few] 的基数涵义，因为该句子没有唤起任何可从中指定一定比例的特定问题或解决方案集合。

#ex[
#sublist[
#sub("a.", [
Few people in America have an IQ over 145, but many students at Cal Tech are in that range.#linebreak()
])
#sub("b.", [
Today we are facing many problems, but we have few solutions.
])
]

]

#en[many] 和 #en[few] 的基数涵义与比例涵义都是模糊的，这会使在某些语境中区分两种涵义变得棘手。基数 #en[many] 大概意味着多于若干，但多多少？一般来说，比例 #en[many] 大概应当多于一半，比例 #en[few] 大概应当少于一半；但多多少或少多少？而且在某些语境中，甚至这种倾向也不必成立。在一个通常有 80% 公民出来投票的国家，如果投票率降到 60% 以下，我们可能说 #en[Few people bothered to vote this year]。在一个通常不到 20% 公民费心参加地方选举投票的城市，如果投票率达到 40%，我们可能说 #en[Many people came to vote this year]。所以像其他模糊表达一样，#en[many] 和 #en[few] 的意义部分依赖语境。

基数词量词表达的关系一般是对称的，如（#exr("ex:14.20")–#exr("ex:14.23")）中的例子所示：#footnote[这种对称性来自基数词量词通常具有形如 $|A∩ B|=n$ 的意义；交运算函数是可交换的（$A ∩ B = B ∩ A$）。]

#ex[
#sublist[
#sub("a.", [
No honest men are lawyers. #h(1fr)  ($a$ entails $b$)#linebreak()
])
#sub("b.", [
No lawyers are honest men.
])
]

]

#ex[
#sublist[
#sub("a.", [
Three senators are Vietnam War veterans. #h(1fr)  ($a$ entails $b$)#linebreak()
])
#sub("b.", [
Three Vietnam War veterans are senators.
])
] 

]

#ex[
#sublist[
#sub("a.", [
Some drug dealers are federal employees. #h(1fr)  ($a$ entails $b$)#linebreak()
])
#sub("b.", [
Some federal employees are drug dealers.
])
] 

]

#ex[
#sublist[
#sub("a.", [
Several Indo-European languages are verb-initial. #h(1fr)  ($a$ entails $b$)#linebreak()
])
#sub("b.", [
Several verb-initial languages are Indo-European.
])
]

]

相比之下，比例量词表达的关系不是对称的，如（#exr("ex:14.24")–#exr("ex:14.26")）中的例子所示：

#ex[
#sublist[
#sub("a.", [
All brave men are lonely. #h(1fr)  ($a$ does not entail $b$)#linebreak()
])
#sub("b.", [
All lonely men are brave.
])
]

]

#ex[
#sublist[
#sub("a.", [
Most Popes are Italian.  #h(1fr)  ($a$ does not entail $b$)#linebreak()
])
#sub("b.", [
Most Italians are Popes.
])
] 

]

#ex[
#sublist[
#sub("a.", [
Few people are Zoroastrians.  #h(1fr) ($a$ does not entail $b$, #linebreak()
#h(1fr) in proportional sense of #en[few])#linebreak()
])
#sub("b.", [
Few Zoroastrians are people.
])
]

]

有几个分布差异区分这两类限定词。其中最著名的一个与存在构式有关。只有基数词量词可以出现在存在句 #en[there] 构式的“枢纽”位置；比例量词在这个环境中不合语法。#footnote[Milsark #cite(<Milsark1977>)。]（重要的是把存在 #en[there] 与涉及 #en[there] 的其他几个构式区分开。像（#exr("ex:14.27")b–c）这样的句子在方位 #en[there] 或列举 #en[there]（如 #en[There’s John, there’s Bill, there’s all our cousins…]）下可能合语法；但这些其他用法与当前讨论无关。）

#ex[
#sublist[
#sub("a.", [
\[\]There are several/some/no/many/six unicorns in the garden.
])
#sub("b.", [
\[\*\]There are all/most unicorns in the garden.
])
#sub("c.", [
\[\*\]There is every unicorn in the garden.
])
]

]

这一对比可能与如下事实有关：比例量词似乎预设存在一个语境相关且可识别集合。#footnote[Barwise & Cooper #cite(<BarwiseCooper1981>) 提出，对大多数比例量词短语来说，断言存在是同义反复，如果参照集合为空则空洞为真，如果不空则必然为真。对像 #en[neither] 这样的比例量词来说则是矛盾。] 为了使句子（#exr("ex:14.28")a）成为可理解的陈述，需要一个特殊语境来指定相关的人群集合。例如，我们可能在讨论一个大多数人是浸信会信徒的城镇。同样，如果句子（#exr("ex:14.28")b）意图成为可理解的陈述，就需要特殊语境来指定相关的学生集合。例如，我们可能在讨论某个特定语言学项目的毕业要求。比例量词要求限制集合具有这种“语篇熟悉性”，而基数词量词不要求。#exr("ex:14.29") 中的句子不需要任何特定语境就可接受。（当然语境可能与确定模糊量词 #en[many] 的意义有关。）

#ex[
#sublist[
#sub("a.", [
Most people attend the Baptist church.#linebreak()
])
#sub("b.", [
All students are required to pass phonetics.
])
]

]

#ex[
#sublist[
#sub("a.", [
Many people attend the Baptist church.#linebreak()
])
#sub("b.", [
Six hundred students got grants from the National Science Foundation this year.#linebreak()
])
#sub("c.", [
No aircraft are allowed to fly over the White House.
])
]

]

语篇熟悉性当然是确定性的一种。我们上面提出，不定冠词 #en[a(n)] 可以被分析为存在量词，大致与单数 #en[some] 同义。在这种分析下，#en[a(n)] 将是基数词量词，因为它指定非空交集。同样，分析定冠词 #en[the] 的一种方式是把当作特殊全称量词，复数名词时大致意味“它们全部”，单数名词时意味“它们全部一个”。既然 #en[all] 是比例量词，这一分析预测 #en[the] 也应起比例量词作用。#en[the] 的使用似乎触发一个预设：它所在的名词短语命名的一个体或群体在话语语境中唯一可识别。这一预设可以被视为来自比例量词限制集合的语篇熟悉性的一般要求。#footnote[Kearns #cite(<Kearns2000>)。]

这种冠词分析得到如下观察的部分支持：#en[a(n)] 可以而 #en[the] 不能与存在 #en[there] 共现。如果 #en[a(n)] 是基数词量词而 #en[the] 是比例量词，这正是我们所预期的。

#ex[

  There is a/\*the unicorn in the garden.  (under existential reading)

]

=== 辖域歧义 <sec:14.5>
正如#ref(<sec:4>, supplement: none)中指出的，当一个量词与另一个量词、否定或某些其他种类成分结合时，它可以产生辖域歧义。例如，句子 #en[I did not find many valuable books] 允许两种读法，如 #exr("ex:14.31") 所示。第一种读法可以释义为“有许多有价值的书我没有找到”。第二种读法可以释义为“我找到的有价值的书不多”。两种读法的差异取决于否定的辖域：在读法（b）中它对量化名词短语取辖域，而在读法（a）中不对其取辖域。

#ex[
#sublist[
#sub("a.", [
$¬ "FIND"("speaker",x)$#linebreak()
])
#sub("b.", [
¬\[#en[many] $x$: $"BOOK"(x) ∧ "VALUABLE"(x)$\] $"FIND"("speaker",x)$
])
]

]

这是真正的语义歧义，因为两种读法具有不同真值条件。例如，假设一个图书馆有一万本书，其中 600 本被认为有价值。一天图书馆起火。第二天图书管理员进去寻找幸存的书，找到 300 本被认为有价值的书。在这种语境中，300 本书可以被合理地描述为“许多”，在这种情况下第一种读法为真而第二种为假。

在#ref(<sec:4>, supplement: none)中我们指出，谚语 #en[All that glitters is not gold] 实际上有两种可能的读法。歧义再次来自量词与小句否定之间的相互作用：任一个都可能出现在另一个的辖域内，如 #exr("ex:14.32") 所示。然而许多英语说话人并未意识到这句谚语有任何歧义。#exr("ex:14.33") 中的嘲弄三段论被提出作为谬误推理的例子。事实上，在谚语的一种可能读法（（a）读法）下推理是可靠的，但在谚语的意图读法（（b）读法）下则不然。

#ex[
#sublist[
#sub("a.", [
\[#en[all] $x$: $"GLITTER"(x)$\] $¬"GOLD"(x)$#linebreak()
])
#sub("b.", [
¬\[#en[all] $x$: $"GLITTER"(x)$\] $"GOLD"(x)$
])
]

]

#ex[

All that glitters is not gold.#linebreak()
This rock glitters.#linebreak()
Therefore, this rock is not gold.#footnote[#link("http://www.fallacyfiles.org/scopefal.html")[http://www.fallacyfiles.org/scopefal.html]]

]

说话人不觉得谚语有歧义的部分原因在于，只有一种读法符合我们对世界的了解。然而其他一些因素也有助于在特定情况下使一种读法比另一种显得更合理。这些因素包括语法功能（如主语与宾语）、语篇功能（话题与焦点）、语序效应、语言语境、语用合理性等。

另一个重要因素是我们在说话时尽可能避免歧义的一般倾向。如果无歧义的释义（例如 #en[not all X are Y] 或 #en[no X is Y]）是可能的，有歧义的形式 #en[all X are not Y] 可能显得不自然且难以处理。尽管如此，这种模式的自然出现例子很容易找到，而且两种可能读法中的任一种都可能被意图表达。（#exr("ex:14.34")–#exr("ex:14.41")）中的例子来自互联网。如语境所清楚表明的，#exr("ex:14.34") 中列出的例子的意图读法给予全称量词最宽辖域。例如，例（#exr("ex:14.34")c）意图表示没有人是完美的。

#ex[
#sublist[
#sub("a.", [
All social features are not working.#linebreak()
])
#sub("b.", [
All external storage devices are not being detected as drives.#linebreak()
])
#sub("c.", [
Every person is not perfect.
])
]

]

在 #exr("ex:14.41") 列出的例子中，意图读法（由语境确定）给予否定对全称量词的宽辖域。例如，例（#exr("ex:14.41")b）意图表示并非所有选项都摆在桌上。

#ex[
#sublist[
#sub("a.", [
All of us are not trained for those jobs.#linebreak()
])
#sub("b.", [
Headline:“All Options Are Not on the Table as Biden Moves Troops Closer to Ukraine"#linebreak()
])
#sub("c.", [
All enzymes are proteins, but all proteins are not enzymes.
])
]

]

例 #exr("ex:14.35") 说明歧义如何可以（并且经常确实）从两个量词之间的相互作用产生：任一个都可能出现在另一个的辖域内。（a）读法说有许多个别语言学家读过乔姆斯基的每一篇论文。（b）读法说对于乔姆斯基的任何给定论文，都有许多语言学家读过它。这两种解释显然对世界作出不同声称：在同样情况下（b）读法可能为真而（a）读法为假。

#ex[
#sublist[
#sub("a.", [
\[#en[many] $x$: $"LINGUIST"(x)$\] (\[#en[every] $y$: $"PAPER"(y) ∧ "BY"(y,c)$\] $"READ"(x,y)$)#linebreak()
])
#sub("b.", [
\[#en[every] $y$: $"PAPER"(y) ∧ "BY"(y,c)$\] (\[#en[many] $x$: $"LINGUIST"(x)$\] $"READ"(x,y)$)
])
]

]

涉及两个量词的辖域歧义往往似乎比涉及一个量词加否定的辖域歧义更明显（例如对受话人而言）。这可能是因为各种读法的无歧义释义更难构造，而且在许多情况下结构会比原（有歧义）句子更复杂。这种额外复杂性可能降低受话人对说话人会选择无歧义形式的预期。

#exr("ex:14.36") 给出了涉及两个量词的另一个例子。（a）读法说某个语境决定的集合中的每个学生（例如某门课程的所有注册学生）都懂两种语言；但每个学生可能懂不同的一对语言。（b）读法说存在某一对特定语言（例如乌尔都语和斯瓦希里语），相关集合中的每个学生都懂。（#ref(<sec:4>, supplement: none) 中也提到过这种类型的另一个例子，例 #exr("ex:4.29")a。）

#ex[
#sublist[
#sub("a.", [
\[#en[every] $x$: $"STUDENT"(x)$\] (\[#en[two] $y$:  $"LANGUAGE"(y)$\] $"KNOW"(x, y)$)#linebreak()
])
#sub("b.", [
\[#en[two] $y$: $"LANGUAGE"(y)$\] (\[#en[every] $x$: $"STUDENT"(x)$\] $"KNOW"(x, y)$)
])
]

]

当一个量词与情态助动词结合时也会产生辖域歧义，如（#exr("ex:14.37")–#exr("ex:14.38")）所示。（符号 ${◇}$ 代表“可能为真”，符号 ${□}$ 代表“必然为真”。）正如我们将在#ref(<sec:16>, supplement: none)中看到的，许多情态词似乎具有词汇歧义，但这不是这些例子中歧义的来源。与否定一样，情态算子既可以被解释在量词的辖域内（（a）读法），也可以对量词取辖域（（b）读法）。试着为这些句子中的每一个释义两种读法。

#ex[
#sublist[
#sub("a.", [
$∀ x["STUDENT"(x) → ◇ "FAIL"(x)]$#linebreak()
])
#sub("b.", [
$◇ ∀ x["STUDENT"(x) → "FAIL"(x)]$
])
] 

]

#ex[
#sublist[
#sub("a.", [
$∃ x["SANCTION"(x) ∧ □ "BE-IMPOSED"(x)]$#linebreak()
])
#sub("b.", [
$□ ∃ x["SANCTION"(x) ∧ "BE-IMPOSED"(x)]$
])
] 
]

我们再提一个可能的辖域歧义来源，即量词与命题态度动词之间的相互作用。考虑 #exr("ex:14.39") 中的例子：

#ex[
#sublist[
#sub("a.", [
\[#en[all] $x$: $"STATE"(x)$\] $("THINK"(j, "VISIT"(j,x)))$#linebreak()
])
#sub("b.", [
$"THINK"(j, [a l l  x$: $"STATE"(x)]$ $"VISIT"(j,x))$
])
]

]

如果约翰完全不知道美国有多少个州，但对 50 个州中的每一个，当你问他是否去那个特定州时，他回答“我想去过”，那么（a）读法可以为真而（b）读法为假。如果约翰相信只有 48 个州，并知道自己去过所有这些州，而且知道自己没去过阿拉斯加或夏威夷，但不相信它们是州，那么（b）读法可以为真而（a）读法为假。

如果我们把不定冠词当作存在量词，许多 #en[de dicto-de re] 歧义（#ref(<sec:12>, supplement: none)）可以被分析为涉及命题态度动词的辖域歧义。#exr("ex:14.40") 给出了一个例子。（a）读法说存在某个是牛仔的特定个体，苏珊想嫁给这个个体。这是 #en[de re] 读法。即使苏珊没有意识到她未来的丈夫是牛仔，它也可能为真。（b）读法说无论苏珊嫁给谁，她都希望他是牛仔。这是 #en[de dicto] 读法。即使苏珊还没有任何特定人选，它也可能为真。

#ex[
#sublist[
#sub("a.", [
$∃ x["COWBOY"(x) ∧ "WANT"(s, "MARRY"(s,x))]$#linebreak()
])
#sub("b.", [
$"WANT"(s, ∃ x["COWBOY"(x) ∧ "MARRY"(s,x)])$
])
]

]

基于这一分析，#en[de re] 读法常被称为“宽辖域”读法，意思是存在量词对命题态度动词取辖域。#en[de dicto] 读法常被称为“窄辖域”读法，意思是量词出现在命题态度动词辖域内。#footnote[一些学者论证 #en[de dicto-de re] 歧义不能总是化约为辖域关系；例如参见 Fodor & Sag #cite(<FodorSag1982>)。]

=== 结语 <sec:14.6>
我们论证了量词的意义贡献（无论由限定词、副词还是其他类别表达）最好被理解为两个集合之间的关系。我们引入了一种涉及量化的逻辑公式新格式——受限量词记号，它足够灵活，可以处理各种量词。这种记号还使陈述以更统一方式处理量词的语义解释规则成为可能，尽管我们没有详细说明可能如何做到的技术细节。量词解释中一个非常重要的步骤是确定其辖域，我们讨论了若干辖域相互作用可以产生歧义句的语境。

这些概念在后续章节中很重要，特别是在#ref(<sec:16>, supplement: none)中我们讨论情态时。正如那一章将讨论的，一种非常有影响的情态分析基于如下主张：像 #en[may]、#en[must]、#en[could] 等情态表达实际上是一类特殊量词。

#readingbox([延伸阅读], [
Kearns #cite(<Kearns2000>, supplement: [ch. 4]) 对量化作了清晰而有帮助的介绍。这一庞大主题的简要概述见 Gutierrez-Rexach #cite(<Gutierrez-Rexach2013>)，较长概述见 Szabolcsi #cite(<Szabolcsi2015>)。Lewis #cite(<Lewis1975>) 是关于量化副词的经典著作。Barwise & Cooper #cite(<BarwiseCooper1981>) 是广义量词的奠基性著作之一，详细讨论见 Peters & Westerståhl #cite(label("PetersWesterståhl2006"))。
])

#readingbox([讨论练习], [
#para[A. Restricted quantifier notation.]

用受限量词记号表达下列句子，并用集合关系提供解释：

#xenum((
[#en[Every Roman is patriotic].#linebreak()

#readingbox([Model answer], [
\[#en[every] $x$: $"ROMAN"(x)$\] $"PATRIOTIC"(x)$#linebreak() $⟦ "ROMAN" ⟧ ⊆ ⟦ "PATRIOTIC"⟧$
])],
[Some wealthy Romans are patriotic.],
[Both Romans are patriotic.],
[Caesar loves all Romans who obey him.],
[Most loyal Romans love Caesar.],
))

#para[B. Scope Ambiguities.]

用逻辑记号表达下列句子的两种读法，并说明如果你能判断的话哪种读法最可能是意图表达的。

#xenum((
[Some man loves every woman.],
[Many theologians do not understand this doctrine.],
[This doctrine is not understood by many theologians.],
[Two-thirds of the members did not vote for the amendment.],
[You can fool some of the people all of the time. \[注：目前你可以忽略情态词 #en[can]。\]],
[A woman gives birth in the United States every five minutes.],
[He tries to read Plato’s #en[Republic] every year.#footnote[Marilyn Quayle 谈她丈夫的阅读习惯；《华尔街日报》（#en[Wall Street Journal]），1993 年 1 月 20 日。]],
))

])

#readingbox([家庭作业], [
#para[Exercise A:]

把下列句子翻译成谓词逻辑，对存在量词和全称量词 ${∃}$ 和 ${∀}$ 使用#strong[#sc[标准]] \[非受限\]格式。如果任何句子允许两种解释，请提供两种读法的逻辑公式。#linebreak()

#xenum((
[Solomon answered every riddle.

#readingbox([Model answer], [
$∀ x["RIDDLE"(x) → "ANSWER"(s,x)]$
])],
[All ambitious politicians visit Paris.],
[Someone betrayed Caesar.],
[All critical systems are not working.],
[No German general supported Stalin.],
[Not every German general supported Hitler.],
[Some people believe every wild rumor.],
[Socrates inspires all sincere scholars who read Plato.],
))

#para[Exercise B:]

把下列句子翻译成逻辑公式，使用受限量词记号。#footnote[例 B-C 仿照 Kearns #cite(<Kearns2000>, supplement: [89–90])。]

#xenum((
[Arthur eats everything that Susan cooks.

#readingbox([Model answer], [
\[Every $x$: $"THING"(x) ∧ "COOK"(s,x)$\] $"EAT"(a,x)$
])],
[Boris mistrusts most reports from Brussels.#linebreak() \[提示：把 #en[from] 当作二位谓词\]],
[Few who know him like Arthur.],
[William sold Betsy every arrowhead that he found.],
[Twenty-one movies were directed and produced by Alfred Hitchcock.],
[Most travelers entering or leaving Australia visit Sydney.],
[No one#subs[i] remembers every promise he#subs[i] makes.],
[Some officials who boycotted both meetings were sacked by Reagan.],
[Jane Austen and E. M. Forster wrote six novels each.],
[Rachel met and interviewed several famous musicians.],
[Most children will not play if they are sad.],
))

#para[Exercise C:]

下面句子中的斜体短语可以被分析为量词。用集合关系陈述这些句子的真值条件。

#xenum((
[#en[More than twenty] senators are guilty.

#readingbox([Model answer], [
$|⟦ "SENATOR" ⟧ ∩ ⟦ "GUILTY" ⟧ | > 20$
])],
[#en[Between six and twelve] generals are loyal.],
[#en[Both] sisters are champions.],
[#en[The twelve] apostles were Jewish.],
[#en[Just two of the seven] guides are bilingual.],
[#en[Neither] candidate is honest.],
[#en[Fewer than five] crewmen are sober. #linebreak()

下面例子中的非连续限定词表达三位量词意义：],
[#en[More] men #en[than] women snore.],
[#en[Exactly as many] Americans are lawyers #en[as] are prisoners.#footnote[实际上数字只是近似相等，但两者显然都太多了。]],
[#en[Fewer] wrestlers #en[than] boxers are famous.],
))

])
