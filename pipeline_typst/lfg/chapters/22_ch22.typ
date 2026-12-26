#import "../template.typ": *

// 与 template.typ 中的 refitem 版式一致
#let refitem(body) = block(width: 100%, above: 0pt, below: 0.42em)[
  #set par(first-line-indent: 0pt, hanging-indent: 1.3em, justify: false, leading: 0.72em)
  #set text(size: 8.9pt)
  #body
]

// 例句中的多列规则表
#let rulerow(..cells) = grid(
  columns: cells.pos().len(), column-gutter: 0.55em,
  align: (left + horizon,), ..cells.pos()
)

#chap(22, [LFG 的形式与计算性质])
#byline[罗纳德·M. 卡普兰（Ronald M. Kaplan）、于尔根·韦德金德（Jürgen Wedekind）]
#affil[斯坦福大学（Stanford University）；哥本哈根大学（University of Copenhagen）]

#abstract[
本章首先回顾词汇功能语法（LFG）形式理论所依据的基本架构概念。LFG 形式体系提供了一组简单的装置，用以描写所有人类语言的共同性质以及个别语言的特有性质。它为一句话设定两个句法表征层级：成分结构和功能结构；二者由一种逐段对应（piecewise correspondence）相关联，从而可以借助成分结构短语的构型来描写抽象的功能结构。随后我们考察这一简单框架的数学与计算性质。我们证明：对于不加限制的 LFG 形式体系中的语法，识别/剖析、实现/生成、空性以及其他更为具体的判定问题都是不可解的。第一组限制确保识别、实现等判定问题对于仍适合语言描写的语法具有可判定性，但在最坏情形下，这些问题的求解在计算上是不切实际的。满足另一组额外限制的 LFG 语法类等价于弱上下文敏感语法类，因而这一类语法中的识别与实现问题不仅可判定，而且也是可处理的。
]

#sec[引言]

LFG 形式体系的基本特征相当简单，并且自 Kaplan & Bresnan (1982) 首次提出以来一直保持显著稳定。#footnote[于尔根·韦德金德（Jürgen Wedekind）在本章工作即将完成时辞世。于尔根是 LFG 形式体系的大师，对它的数学与计算性质以及这些性质如何与语言分析的重要原则相关联有着深刻洞见。他的早逝是 LFG 学界的巨大损失；我们也失去了一位亲密的朋友和合作者。——R. M. K.] 一个 LFG 语法为其语言中的每个句子指派至少一个成分结构（c-结构）和至少一个功能结构（f-结构）。c-结构是一棵短语结构树，表示词序及其组合成短语的方式。f-结构是一个层级性的属性—值矩阵，表示由 c-结构节点构型所表达的底层语法关系。c-结构按传统方式由上下文无关语法规则决定。f-结构则是功能描写（f-description）的最小模型，而该功能描写由与许可 c-结构节点的规则范畴相关联的标注构造而成。f-描写的获得方式是：假定 c-结构节点与某个满足条件的 f-结构的单元之间存在逐段对应 #box[$phi$]，并在此假定下将那些标注实例化。

这一简单的对应架构至今仍处于 LFG 理论的核心，尽管它已经被扩展和精炼，以对长距离依存（Kaplan & Zaenen 1989）、并列（Kaplan & Maxwell 1988）及其他句法现象提供更具洞察力的说明。在本章中，我们聚焦于基本形式体系的数学与计算性质。众所周知，它的表达力远远超出上下文无关的 c-结构语法的能力。这是因为标注可以把来自不同（且可能任意遥远）节点的信息关联到同一个 f-结构单元上。其结果是，这样一个单元必须满足来自字符串中的词或树中的节点的要求，而这些词或节点并不处于局部母子关系之中。如果一个串的 c-结构在其他方面良构，但这些上下文敏感的 f-结构要求不一致，那么该串就被排除出该语言。我们知道，识别和剖析自然语言需要一定程度的上下文敏感性（Bresnan et al. 1982, Culy 1985, Shieber 1985），但基本 LFG 形式体系所允许的表达力可能超出实际所需。

事实上，Kaplan & Bresnan (1982) 利用从图灵机停机问题出发的归约证明了：对于不受限制的 LFG 语法，识别/剖析问题是不可判定的（另见 Johnson 1988）。这是计算上重要的问题：判断给定字符串是否属于该语法的语言，并至少被指派一个 c-结构及相应的 f-结构。Wedekind (2014) 证明了实现问题的不可判定性，该问题同样具有实践意义。实现问题是：判断该语言是否至少包含一个字符串，使得某个任意给定的 f-结构被指派给该字符串。Wedekind 的不可判定性证明使用了从上下文无关语言交集的空性问题出发的归约。他还利用这一归约证明了不受限制 LFG 的空性问题的不可判定性（Wedekind 1999）。空性问题是：判断给定 LFG 语法的语言中究竟是否存在任何字符串。此前，LFG 的空性问题已通过从希尔伯特第十问题（Roach 1983）和 Post 对应问题（Nishino 1991）出发的归约被证明为不可判定。

我们将在第 4 节重新讨论这些不可判定性结果，并在一个统一且概念上简单的框架内给出替代证明。在附录 A 中，我们利用这一框架证明其他更具体的判定问题同样不可解。

在第 5 节中，我们考察一些足以保证识别问题和实现问题可判定性的形式条件。Kaplan & Bresnan (1982) 证明，如果排除带有非分支支配（NBD）链和/或无限空节点的 c-结构，则识别是可判定的；他们论证说，对于描写自然语言的 LFG 语法而言，这是一个合理的限制。这一面向剖析的限制并不会降低生成的复杂度（Wedekind 2014），但一个与此无关的限制已被证明可以确保该问题的可判定性（Wedekind & Kaplan 2012）。这就引出了一个问题：是否存在一个单一的、在语言上可信的条件，能够同等地适用于剖析和生成？我们在第 5 节引入这样一个统一条件，即适当锚定（proper anchoring），但我们也证明，这一特定条件尚不足以保证这些问题能够以实际有效的效率求解。在最坏情形下，识别与生成可能需要与输入句子或 f-结构的长度成指数关系的时间。

这促使我们在第 7 节考察一组更强的限制，它们不仅保证识别、实现以及空性的可判定性，而且保证这些问题可以在多项式时间内求解。这是因为满足这些额外限制的 LFG 语法在其表达力上属于弱上下文敏感的，因此也具有该类形式语法的已知数学与计算性质。

#sec[基本 LFG 形式体系]

图 1 展示了 (1) 中的带标注 c-结构规则和 (2) 中的词汇条目将指派给句子 He sees the girl 的 c-结构和 f-结构。

#ex(1)[
  #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.4em, align: (left + horizon, left + horizon, left + horizon, left + horizon, left + horizon),
    [S], [$arrow.r$], [NP], [VP],
    [], [], [#box[$(arrow.t "subj") = arrow.b$]], [#box[$arrow.t = arrow.b$]],
    [], [], [], [#box[$(arrow.t "tense")$]],
    [NP], [$arrow.r$], [Det], [N],
    [], [], [#box[$arrow.t = arrow.b$]], [#box[$arrow.t = arrow.b$]],
    [VP], [$arrow.r$], [V], [NP],
    [], [], [#box[$arrow.t = arrow.b$]], [#box[$(arrow.t "obj") = arrow.b$]]
  )
]

#ex(2)[
  #grid(columns: (auto, auto, auto), column-gutter: 1.1em, row-gutter: 0.45em, align: (left + horizon, left + horizon, left + horizon),
    text(style: "italic")[he], [N], grid(columns: (auto,), row-gutter: 0.25em,
      [#box[$(arrow.t "pred") = "‘pro’"$]],
      [#box[$(arrow.t "agr pers") = 3$]],
      [#box[$(arrow.t "agr num") = "sg"$]]),
    text(style: "italic")[sees], [V], grid(columns: (auto,), row-gutter: 0.25em,
      [#box[$(arrow.t "pred") = "‘see〈subj obj〉’"$]],
      [#box[$(arrow.t "tense") = "pres"$]],
      [#box[$(arrow.t "subj agr pers") = 3$]],
      [#box[$(arrow.t "subj agr num") = "sg"$]]),
    text(style: "italic")[the], [Det], grid(columns: (auto,), row-gutter: 0.25em,
      [#box[$(arrow.t "spec") = "def"$]]),
    text(style: "italic")[girl], [N], grid(columns: (auto,), row-gutter: 0.25em,
      [#box[$(arrow.t "pred") = "‘girl’"$]],
      [#box[$(arrow.t "agr pers") = 3$]],
      [#box[$(arrow.t "agr num") = "sg"$]],
      [#box[$(arrow.t "spec")$]])
  )
]

#figblock(1, [基本 LFG 架构示意：c-结构 #box[$c$] 与 f-结构 #box[$f$] 由从 #box[$c$] 的节点到 #box[$f$] 的单元的对应函数 #box[$phi$] 关联。f-结构单元以其对应的节点作为索引。], [
  #grid(columns: (1fr, auto, 1.05fr), column-gutter: 0.7em, align: horizon)[
    #ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 0.95, (
      [S#sub[#text(size: 7pt)[root]]],
      ([NP#sub[#text(size: 7pt)[n1]]], ([N#sub[#text(size: 7pt)[n3]]], [He])),
      ([VP#sub[#text(size: 7pt)[n2]]],
        ([V#sub[#text(size: 7pt)[n4]]], [sees]),
        ([NP#sub[#text(size: 7pt)[n5]]],
          ([Det#sub[#text(size: 7pt)[n6]]], [the]),
          ([N#sub[#text(size: 7pt)[n7]]], [girl])))
    )))
  ][
    #align(center)[
      #text(size: 9pt)[#box[$phi$]]\
      #text(size: 7.6pt, fill: luma(100))[虚线对应]
    ]
  ][
    #align(center)[
      #fs(
        ("subj", $n_1 thick n_3$),
        ("tense", "pres"),
        ("pred", "‘see〈subj obj〉’"),
        ("obj", fs(
          ("pred", "‘girl’"), ("spec", "def"),
          ("agr", fs(("pers", "3"), ("num", "sg")))))
      )
    ]
  ]
])

图 1 中的 f-结构单元嵌入了节点标识符 #box[$"root"$]、#box[$n_1$]、#box[$n_2$] 等，冗余地指示对应关系。即使在这个简单例子中也能看到，函数 #box[$phi$] 通常是多对一的（语法成分的中心词和协同中心词映射到同一个 f-结构），但不是满射（agr/一致 f-结构单元不是任何节点的像）。如果某些为 c-结构良构性所必需的节点没有 f-结构意义，那么 #box[$phi$] 还可以是部分的。

这个 c-结构的短语范畴显然满足带标注重写规则 (1) 的节点可接受条件。词汇条目也被解释为带标注的重写规则，它们将 c-结构的词汇范畴与句子的词联系起来。例如，the 的词条被解释为规则

#ex(3)[
  #grid(columns: (auto, auto, auto), column-gutter: 0.9em, align: (left + horizon, center + horizon, left + horizon),
    [Det], [$arrow.r$], [the],
    [], [], [#box[$(arrow.t "spec") = "def"$]]
  )
]

正常的节点可接受条件也因而许可该树正确的词汇扩展。

#figblock(2, [依据 (1) 中的规则和 (2) 中的词库为 He sees the girl 得到的带标注 c-结构。], [
  #ctreebox(above: 0.15em, below: 0.15em, ctree(spread: 1.35, (
    [S#sub[#text(size: 7pt)[root]]],
    ([NP#sub[#text(size: 7pt)[n1]] #linebreak() #text(size: 7.2pt)[#box[$(arrow.t "subj")=arrow.b$]])],
      ([N#sub[#text(size: 7pt)[n3]] #linebreak() #text(size: 7.2pt)[#box[$arrow.t=arrow.b$]])],
        [He #linebreak() #text(size: 6.9pt)[#box[$(arrow.t "pred")="‘pro’"$]] #linebreak() #text(size: 6.9pt)[#box[$(arrow.t "agr pers")=3$]] #linebreak() #text(size: 6.9pt)[#box[$(arrow.t "agr num")="sg"$]]])),
    ([VP#sub[#text(size: 7pt)[n2]] #linebreak() #text(size: 7.2pt)[#box[$arrow.t=arrow.b$]] #linebreak() #text(size: 7.2pt)[#box[$(arrow.t "tense")$]])],
      ([V#sub[#text(size: 7pt)[n4]] #linebreak() #text(size: 7.2pt)[#box[$arrow.t=arrow.b$]])],
        [sees #linebreak() #text(size: 6.9pt)[#box[$(arrow.t "pred")="‘see〈subj obj〉’"$]] #linebreak() #text(size: 6.9pt)[#box[$(arrow.t "tense")="pres"$]] #linebreak() #text(size: 6.9pt)[#box[$(arrow.t "subj agr pers")=3$]] #linebreak() #text(size: 6.9pt)[#box[$(arrow.t "subj agr num")="sg"$]]]),
      ([NP#sub[#text(size: 7pt)[n5]] #linebreak() #text(size: 7.2pt)[#box[$(arrow.t "obj")=arrow.b$]])],
        ([Det#sub[#text(size: 7pt)[n6]] #linebreak() #text(size: 7.2pt)[#box[$arrow.t=arrow.b$]])], [the #linebreak() #text(size: 6.9pt)[#box[$(arrow.t "spec")="def"$]]]),
        ([N#sub[#text(size: 7pt)[n7]] #linebreak() #text(size: 7.2pt)[#box[$arrow.t=arrow.b$]])], [girl #linebreak() #text(size: 6.9pt)[#box[$(arrow.t "pred")="‘girl’"$]] #linebreak() #text(size: 6.9pt)[#box[$(arrow.t "agr pers")=3$]] #linebreak() #text(size: 6.9pt)[#box[$(arrow.t "agr num")="sg"$]] #linebreak() #text(size: 6.9pt)[#box[$(arrow.t "spec")$]]])))
  )))
])

f-结构必须满足的描写，是根据许可 c-结构中特定节点的规则的女儿范畴所关联的标注构造起来的。等式的每一侧都指称相应 f-结构中的一个元素；当两侧指称同一元素时，等式即得到满足。标注指示符中的元变量 #box[$arrow.b$] 实例化为与匹配该规则范畴的节点相对应的 f-结构（对于 S 规则中附加在 NP 上的标注 #box[$(arrow.t "subj")=arrow.b$]，NP 对应的实例化是 #box[$n_1$]）；元变量 #box[$arrow.t$] 表示与该节点母亲相对应的 f-结构（对该规则而言是节点 #box[$"root"$]）。更精确地说，若 #box[$∗$] 实例化为匹配的节点，而 #box[$M(∗)$] 实例化为其母亲，那么 #box[$arrow.b$] 和 #box[$arrow.t$] 分别是 #box[$phi(∗)$] 和 #box[$phi(M(∗))$] 的缩写。从图 2 的带标注 c-结构中很容易读出元变量的实例化。那是一棵短语结构树，其节点标有语法规则和词汇条目中出现的范畴—标对。

第一个 NP 被标识为 #box[$n_1$]，其母亲是 #box[$"root"$]，因此标注 #box[$(arrow.t "subj")=arrow.b$] 直接实例化为 #box[$(phi("root") "subj")=phi(n_1)$]。由于带括号的指示符表示从某个起始 f-结构出发沿属性路径到达的元素，图 1 中的 f-结构满足这个等式，因为在图示的 #box[$phi$] 对应下 #box[$phi(n_1)$] 正是 #box[$phi("root")$] 的 subj。这个带标注 c-结构的完整 f-描写是从其所有节点收集到的实例化等式的合取，见 (4)。

#ex(4)[
  #grid(columns: (1fr, 1fr), column-gutter: 1.0em, row-gutter: 0.3em, align: (left, left),
    [#box[$(phi("root") "subj")=phi(n_1)$]],
    [#box[$(phi(n_2) "obj")=phi(n_5)$]],
    [#box[$phi("root")=phi(n_2)$]],
    [#box[$phi(n_5)=phi(n_6)$]],
    [#box[$(phi("root") "tense")$]],
    [#box[$phi(n_5)=phi(n_7)$]],
    [#box[$phi(n_1)=phi(n_3)$]],
    [#box[$(phi(n_6) "spec")="def"$]],
    [#box[$(phi(n_3) "pred")="‘pro’"$]],
    [#box[$(phi(n_7) "pred")="‘girl’"$]],
    [#box[$(phi(n_3) "agr pers")=3$]],
    [#box[$(phi(n_7) "agr pers")=3$]],
    [#box[$(phi(n_3) "agr num")="sg"$]],
    [#box[$(phi(n_7) "agr num")="sg"$]],
    [#box[$phi(n_2)=phi(n_4)$]],
    [#box[$(phi(n_7) "spec")$]],
    [#box[$(phi(n_4) "pred")="‘see〈subj obj〉’"$]],
    [],
    [#box[$(phi(n_4) "tense")="pres"$]],
    [],
    [#box[$(phi(n_4) "subj agr pers")=3$]],
    [],
    [#box[$(phi(n_4) "subj agr num")="sg"$]],
    []
  )
]

我们可以逐一检验每个等式，以核实图 1 中的 f-结构满足 (4) 中的所有规定。例如，等式 #box[$(phi(n_4) "subj agr num")="sg"$] 得到满足，因为 #box[$phi$] 把 #box[$n_4$] 映射到最外层的 f-结构，而该 f-结构具有从 subj 经由 agr 到 num 的路径，终点为原子值 sg。该值与等式 #box[$(phi(n_3) "agr num")="sg"$] 对 #box[$n_3$] 的 f-结构所施加的要求一致。相比之下，这个语法不会给字符串 They sees the girl 指派任何 f-结构，因为其 c-结构的 f-描写将要求主语 f-结构在 agr num 上具有不一致的值，违反了 Kaplan & Bresnan (1982) 的唯一性条件。#box[$phi$] 对应和实例化后的元变量确保主语 NP 的性质与动词的一致规定相协调，尽管它们并不出现在局部的母子构型中。

这一构型中的 f-结构还满足 LFG 理论的额外良构条件。我们看到，它是 f-描写的最小模型，意思是若移除任何属性或值，就至少有一个等式或等式组合不再得到满足（例如，若缺少 obj 的 spec 特征，则 #box[$(phi(n_6) "spec")="def"$] 失败）。#footnote[严格地说，f-描写的最小模型不仅包含 f-结构的属性和值，还包含这些元素与 c-结构节点之间经由 #box[$phi$] 对应而实例化的关联，如图 1 所示。技术上，我们通常视为 f-结构的东西，是这种模型仅限制到那些属性和值上的部分。] 反之，若一个结构含有超出已有特征之外的任何特征，例如给 subj 增加 tense past，它就不是最小的，因为移除该特征后 f-描写仍然得到满足。对于给定的带标注 c-结构，最小模型是唯一的#footnote[作为一种记法上的便利，LFG 形式体系允许把基本标注嵌入析取公式中，而这样的公式可能有多个解。存在一个明显的语法变换，可以把规则中的标注析取转换为等价的一组标注不再析取的备选规则。对于经过这种变换的语法规则所指派的带标注 c-结构，其最小模型是唯一的。]，并且它恰好包含由句子中的词所表达的所有与语言相关的特征。

最小模型在 LFG 理论中之所以重要还有另一个原因：它是区分定义性标注与约束性标注的基础。定义性标注是两个指示符之间的简单等式，其实例化决定最小模型的属性和值。然后 f-结构还必须满足任何约束性标注在 f-描写中的实例化。语法 (1) 含有两个约束性标注，即肯定存在约束 #box[$(arrow.t "tense")$] 和 #box[$(arrow.t "spec")$]。实例化 #box[$(phi("root") "tense")$] 得到满足，因为 f-描写中定义等式的合取为对应于 S 节点的 f-结构中的属性 tense 规定了一个特定值（pres）。这一约束排除了主动词为分词而非限定形式的字符串（例如 \*He seeing the girl），而不必依赖分词通过添加一个 otherwise 多余且无信息的值（如 none）来制造唯一性冲突。类似地，实例化 #box[$(phi(n_7) "spec")$] 排除了没有限定词的普通单数名词（例如 \*He sees girl）。该形式体系还允许检验最小模型是否缺少某个特征，例如 #box[$not (arrow.t "obj")$]；检验是否存在或缺少某个特定属性值，例如 #box[$(arrow.t "voice")=c "passive"$] 或 #box[$(arrow.t "voice") != "active"$]；检验两个 f-结构是否同一，例如 #box[$(arrow.t "subj")=c (arrow.t "obj")$]；以及检验某个值是否不同于特定值，例如 #box[$(arrow.t "subj num") != "sg"$]。约束性标注有助于避免 f-结构中的杂乱：它们赋予无标记或默认特征的出现与否以句法意义，并捕捉提供特征值的成分与检验这些值的成分之间的区别。关于 LFG 中欠指定值的更充分讨论，见 Kaplan (2019)。

图 1 中 pred 属性的带引号值承载着它们所表示谓词的次范畴化限制，它们刻画句法与语义之间的本质互动，同时对任何特定底层语义理论的细节保持中立。语义形式 ‘see〈subj obj〉’ 含有该谓词次范畴化要求的语法功能指示符列表。完整性条件要求所有列出的功能都局部地出现在最小 f-结构中；连贯性条件则排除任何不在列表中的可支配功能（comp、obl、xcomp……）的局部出现。语义形式还表明 see 是语义关系，并且根据其在列表中的顺序，表明 subj 和 obj 分别映射到该关系的第一个和第二个论元。语义形式在我们的形式分析中不需要特殊处理，因为它们可以被解释为其他标注集合的简洁缩写。因此，肯定和否定约束 (5a–b) 表达了 ‘see〈subj obj〉’ 的次范畴化要求。语义关系以及功能到论元的映射可以用区分性属性 rel、arg1、arg2 来编码，如 (5c–d) 所示。#footnote[Halvorsen & Kaplan (1988) 引入了一个独立的语义投射 #box[$sigma$]，作为在表述这些句法—语义接口本质性质时使用区分性属性的替代方案。在那一种更显性的安排中，#box[$sigma$] 会成为 (5c–d) 指示符上的限定词。在 Glue 语义学中，这些性质在由线性逻辑前提构成的集合中得到展开（Dalrymple et al. 1993, Dalrymple 1999）。]

#ex(5)[
  #grid(columns: (auto, auto), column-gutter: 0.8em, row-gutter: 0.32em, align: (left + horizon, left + horizon),
    [a.], [完整性：#box[$(arrow.t "subj")$]　#box[$(arrow.t "obj")$]],
    [b.], [连贯性：#box[$not (arrow.t "comp")$]　#box[$not (arrow.t "obl")$]　#box[$not (arrow.t "xcomp")$] ...],
    [c.], [语义关系：#box[$(arrow.t "rel")="see"$]],
    [d.], [论元映射：#box[$(arrow.t "arg1")=(arrow.t "subj")$]　#box[$(arrow.t "arg2")=(arrow.t "obj")$]],
    [e.], [实例化：#box[$(arrow.t "pred source")=∗$]]
  )
]

在 LFG 理论中，语义形式会被实例化，以标记由句法蕴含的语义共指（如功能控制构式中的情形）与相似表达式的无关重复之间的区别。等式 (5e) 把引入某个特定 pred 的女儿节点记录为额外区分性属性 source 的值。这使每次出现都独一无二，并且还支持一种可用于调节长距离依存的先后顺序（见 Kaplan 2023 [本卷]）。

#sec[技术预备]

为了给后面几节的数学分析作准备，我们现在引入 LFG 推导机制的更精确规定。

带标注 c-结构常被描述为一个针对 LFG 语法 #box[$G$] 的特殊推导过程的结果，该过程把范畴和标注分开处理。但为了形式推理，把它视为 #box[$G$] 的带标注 c-结构语法（一个规则集经过系统修改的普通上下文无关语法）的普通推导，会更有帮助。假设在传统 LFG 语法格式的规则右侧有一个带标注范畴 #box[$X:A$]。那么对于每一条展开 #box[$X$] 的规则，带标注语法中都包含一个左侧也同样装饰有这些特定标注的版本。例如，由于 (1) 中的 NP 在 S 中带有 subj 指派标注、在 VP 中带有 obj 指派标注，NP 规则就被 (6) 中的规则所替换。

#ex(6)[
  #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.5em, row-gutter: 0.42em, align: (left + horizon, left + horizon, left + horizon, left + horizon, left + horizon),
    [NP #linebreak() #text(size: 8.4pt)[#box[$(arrow.t "subj")=arrow.b$]])], [$arrow.r$], [(Det) #linebreak() #text(size: 8.4pt)[#box[$arrow.t=arrow.b$]])], [N #linebreak() #text(size: 8.4pt)[#box[$arrow.t=arrow.b$]])],
    [NP #linebreak() #text(size: 8.4pt)[#box[$(arrow.t "obj")=arrow.b$]])], [$arrow.r$], [(Det) #linebreak() #text(size: 8.4pt)[#box[$arrow.t=arrow.b$]])], [N #linebreak() #text(size: 8.4pt)[#box[$arrow.t=arrow.b$]]]
  )
]

借助这一重新表述，上下文无关推导的正常范畴匹配使我们能够直接利用上下文无关语法及其推导的所有已知性质（可判定性、封闭性、泵引理）。图 1 中的传统 LFG c-结构显然只是图 2 中带标注 c-结构去掉标注后的投影。

对于每个带标注 c-结构，只要其 f-描写可满足，就存在一个实例化的 f-描写，它定义一个函数 #box[$phi$]，把该结构的节点映射到相应的最小模型 f-结构单元。还存在一个函数 Yield，把节点映射到它们所支配的句子子串。于是 #box[$G$] 的推导集合由 (7) 中定义的关系 #box[$Delta_G$] 刻画。

#ex(7)[
  #box[$Delta_G (s, c, f)$] 当且仅当 #box[$c$] 是 #box[$G$] 的一个带标注 c-结构，#box[$s$] 是 #box[$c$] 的终结符串，且 #box[$f$] 是由 #box[$c$] 实例化得到的可满足 f-描写的最小模型。
]

注意，在一个推导三元组中，带标注 c-结构 #box[$c$] 唯一地决定字符串 #box[$s$] 和 f-结构 #box[$f$] 二者。此外，无须进一步规定我们就知道：字符串长度 #box[$|s|$] 和 f-结构中的单元数 #box[$|f|$] 都受 #box[$|c|$]（c-结构中的节点数）的函数所界定。也就是说，存在依赖于语法的函数 #box[$vec(b)_G$] 和 #box[$vec(b)_G$]，使得

#ex(8)[
  对所有 #box[$(s, c, f) in Delta_G$]，有 #box[$|s| <= vec(b)_G (|c|)$] 且 #box[$|f| <= vec(b)_G (|c|)$]。
]

函数 #box[$vec(b)_G$] 依赖于最长 c-结构规则中的女儿数目，而 #box[$vec(b)_G$] 依赖于最复杂的带标注范畴。

#box[$Delta_G$] 的语言、f-结构、剖析和生成投影在 (9) 中定义。

#ex(9)[
  #grid(columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.38em, align: (left + horizon, left + horizon),
    [#box[$L(G)$]], [#box[$= \{ s mid Delta_G (s, c, f) "对某" c "和" f \}$] = #box[$G$] 的语言],
    [#box[$F(G)$]], [#box[$= \{ f mid Delta_G (s, c, f) "对某" s "和" c \}$] = #box[$G$] 的 f-结构],
    [#box[$"Par"_G (s)$]], [#box[$= \{ f mid Delta_G (s, c, f) "对某" c \} subset.eq F(G)$]],
    [#box[$"Gen"_G (f)$]], [#box[$= \{ s mid Delta_G (s, c, f) "对某" c \} subset.eq L(G)$]]
  )
]

针对 LFG 语法 #box[$G$] 的剖析器，对任意给定字符串 #box[$s$] 提供与该串由该语法相关联的所有 f-结构（如果有的话）；生成器则提供该语法与给定 f-结构相关联的所有字符串（如果有的话）。

这些投影使我们能够简洁地陈述空性、识别和实现判定问题 (10)。

#ex(10)[
  #grid(columns: (auto, 1fr), column-gutter: 0.7em, row-gutter: 0.36em, align: (left + horizon, left + horizon),
    [空性：], [#box[$L(G)$] 是空的吗？（等价地，#box[$F(G)$] 或 #box[$Delta_G$] 是空的吗？）],
    [识别：], [对任意字符串 #box[$s$]，#box[$"Par"_G (s)$] 是空的吗？],
    [实现：], [对任意 f-结构 #box[$f$]，#box[$"Gen"_G (f)$] 是空的吗？]
  )
]

我们将在下一节证明，对于不受限制的 LFG 语法，空性、识别和实现问题全都是不可判定的。这立即意味着剖析和生成也不可解。我们的演示只涉及带有初等定义性标注的简单短语结构规则，如 (11) 所例示。

#ex(11)[
  #grid(columns: (auto, 1fr), column-gutter: 0.8em, row-gutter: 0.34em, align: (left + horizon, left + horizon),
    [#box[$(arrow.t \/ arrow.b "subj num")="sg"$]], [指派一个原子值],
    [#box[$(arrow.t "subj")=arrow.b$]], [把功能指派给一个女儿 f-结构],
    [#box[$(arrow.b "obj")=(arrow.t "subj")$]], [女儿—母亲控制],
    [#box[$(arrow.t "xcomp subj")=(arrow.t "subj")$]], [传统的功能控制]
  )
]

这些类型的标注并不特殊，它们常见于语言学语法中。

#sec[不可判定问题]

证明某个形式问题不可判定的标准方法是归约技术。若对问题 #box[$P$] 的任意实例，都能构造出 #box[$P′$] 的一个实例，使得求解该 #box[$P′$] 实例也将求解该 #box[$P$] 实例，则称问题 #box[$P$] 可归约到问题 #box[$P′$]。因此，若 #box[$P$] 归约到 #box[$P′$] 且 #box[$P$] 不可判定，则 #box[$P′$] 也必定不可判定。如前所述，这一一般策略已被应用于从不同的源问题（图灵机停机、希尔伯特第十问题、Post 对应问题、上下文无关交集空性）出发的归约，以处理 LFG 的空性、识别和实现问题。这里我们提出一个统一的归约源框架，它基于上下文无关交集的空性问题，并重述此前的这些结果。

#subsec[空性问题]

上下文无关交集的空性问题，是判断两个给定上下文无关语法 #box[$G_1$] 和 #box[$G_2$] 所生成的语言是否具有空交集（#box[$L(G_1) inter L(G_2) = emptyset$]）的问题。该问题已知是不可判定的。把这个空性问题归约到 LFG 形式体系的问题，取决于能否对每个上下文无关语法 #box[$G$] 构造一个 LFG 语法，使其 f-结构包含且仅包含 #box[$L(G)$] 的所有字符串的编码。我们在 (12) 中展示一种把字符串 pqr 编码进 f-结构属性和值的方式，即头（h）-尾（t）列表表示。

#ex(12)[
  #align(center)[
    #fs(
      ("h", "p"),
      ("t", fs(("h", "q"), ("t", fs(("h", "r")))))
    )
  ]
]

不失一般性，设 #box[$G$] 是乔姆斯基范式下的任意上下文无关语法，即只有形如 #box[$A arrow.r B C$] 的二叉分支规则（用于非终结符展开）和形如 #box[$A arrow.r a$] 的一元规则（用于终结符）的上下文无关语法。(13) 中的图式规则为 LFG 语法 #box[$"String"(G)$] 提供了一个模板，该语法为 #box[$L(G)$] 的字符串生成头尾编码 (12)。

#ex(13)[
  #grid(columns: (1.6em, auto, 1fr), column-gutter: 0.5em, row-gutter: 0.42em, align: (left + top, left + top, left + top),
    [a.], [#box[$A arrow.r$]], [#grid(columns: (auto,), row-gutter: 0.22em,
      [B #h(0.9em) #box[$(arrow.t "l")=arrow.b$]],
      [#h(0.8em) #box[$(arrow.b "b")=(arrow.t "b")$]],
      [C #h(0.9em) #box[$(arrow.t "r")=arrow.b$]],
      [#h(0.8em) #box[$(arrow.b "e")=(arrow.t "e")$]],
      [#h(0.8em) #box[$(arrow.t "l e")=(arrow.t "r b")$]])],
    [b.], [#box[$A arrow.r$]], [#grid(columns: (auto,), row-gutter: 0.22em,
      [a #h(0.9em) #box[$(arrow.t "b h")=a$]],
      [#h(0.8em) #box[$(arrow.t "b t")=(arrow.t "e")$]])]
  )
]

二叉规则 (13a) 上的标注把字符串编码从女儿 f-结构传递到母亲 f-结构。属性 l(eft) 和 r(ight) 是把女儿编码连接起来所需的脚手架：把左女儿编码的末端链接到右女儿编码的开端。形如 (13b) 的规则为每个终结符创建其右侧的一元头尾编码，用 b 和 e 属性标记其开头和结尾。像 #box[$(arrow.b "b")=(arrow.t "b")$] 和 #box[$(arrow.t "b t")=(arrow.t "e")$] 这样的控制等式，是这里以及其他字符串编码表述的关键成分：至关重要的是，它们允许终结符串信息透明地穿过所有中间节点传播到根的 f-结构。图 3 展示了一棵带标注 c-结构以及一个推导的图形化 f-结构表示，该推导包含单个字符串的头尾编码。

#figblock(3, [利用形如 (13) 的头尾字符串编码规则推导出的带标注 c-结构和 f-结构。粗线表示字符串编码，细线表示构造脚手架；#box[$phi$] 对应以虚线描绘。], [
  #grid(columns: (1.15fr, 1fr), column-gutter: 0.8em, align: horizon)[
    #ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 1.3, (
      [S#sub[#text(size: 7pt)[root]]],
      ([PQ#sub[#text(size: 7pt)[n1]] #linebreak() #text(size: 6.9pt)[#box[$(arrow.t "l")=arrow.b$]] #linebreak() #text(size: 6.9pt)[#box[$(arrow.b "b")=(arrow.t "b")$]]],
        ([P#sub[#text(size: 7pt)[n3]] #linebreak() #text(size: 6.9pt)[#box[$(arrow.t "l")=arrow.b$]] #linebreak() #text(size: 6.9pt)[#box[$(arrow.b "b")=(arrow.t "b")$]]],
          [p #linebreak() #text(size: 6.6pt)[#box[$(arrow.t "b h")=p$]] #linebreak() #text(size: 6.6pt)[#box[$(arrow.t "b t")=(arrow.t "e")$]]]),
        ([Q#sub[#text(size: 7pt)[n4]] #linebreak() #text(size: 6.9pt)[#box[$(arrow.t "r")=arrow.b$]] #linebreak() #text(size: 6.9pt)[#box[$(arrow.b "e")=(arrow.t "e")$]] #linebreak() #text(size: 6.9pt)[#box[$(arrow.t "l e")=(arrow.t "r b")$]]],
          [q #linebreak() #text(size: 6.6pt)[#box[$(arrow.t "b h")=q$]] #linebreak() #text(size: 6.6pt)[#box[$(arrow.t "b t")=(arrow.t "e")$]]])),
      ([R#sub[#text(size: 7pt)[n2]] #linebreak() #text(size: 6.9pt)[#box[$(arrow.t "r")=arrow.b$]] #linebreak() #text(size: 6.9pt)[#box[$(arrow.b "e")=(arrow.t "e")$]] #linebreak() #text(size: 6.9pt)[#box[$(arrow.t "l e")=(arrow.t "r b")$]]],
        [r #linebreak() #text(size: 6.6pt)[#box[$(arrow.t "b h")=r$]] #linebreak() #text(size: 6.6pt)[#box[$(arrow.t "b t")=(arrow.t "e")$]]])
    )))
  ][
    #align(center)[
      #canvas(length: 1cm, {
        let nd(x, y, body) = {
          draw.circle((x, y), radius: 0.28, fill: white, stroke: 0.45pt + luma(90))
          draw.content((x, y), text(size: 6.4pt, body))
        }
        nd(0.5, 1.25, [l])
        nd(2.85, 1.25, [r])
        nd(1.7, 1.25, [b])
        nd(1.7, 0.35, [e])
        nd(0.5, 0.35, [p])
        nd(1.15, 0.35, [q])
        nd(2.85, 0.35, [r])
        nd(1.7, 0.85, [t])
        nd(1.15, 1.45, [h])
        draw.line((0.78, 1.25), (1.4, 1.25), stroke: 1.4pt + luma(30))
        draw.line((2.0, 1.25), (2.55, 1.25), stroke: 1.4pt + luma(30))
        draw.line((0.5, 1.0), (0.5, 0.6), stroke: 0.5pt + luma(120))
        draw.line((1.15, 0.6), (2.85, 0.6), stroke: 0.5pt + luma(120))
        draw.line((2.85, 0.6), (2.85, 0.95), stroke: 0.5pt + luma(120))
        draw.line((1.7, 1.0), (1.7, 0.65), stroke: 0.5pt + luma(120))
        draw.line((1.45, 1.45), (1.0, 1.45), stroke: 0.5pt + luma(120))
        draw.line((1.4, 1.45), (2.4, 1.45), stroke: (paint: luma(130), thickness: 0.45pt, dash: "dashed"))
        draw.content((1.75, 1.62), text(size: 7pt)[#box[$phi$]])
        draw.content((0.95, 0.86), text(size: 5.8pt, fill: luma(90))[b/e])
      })
    ]
  ]
])

现在设 #box[$G_1$] 和 #box[$G_2$] 是乔姆斯基范式下的任意上下文无关语法，并不失一般性地假定它们的非终结符互不相交，且每个语言的字符串都以一个区别于所有其他终结符的标记 \# 结尾。我们通过把 #box[$"String"(G_1)$] 和 #box[$"String"(G_2)$] 的规则分别与根范畴 S1、S2 合并，并引入带起始规则 (14) 的新根范畴 S，来构造新的 LFG 语法 #box[$G$]。

#ex(14)[
  #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.6em, align: (left + horizon, left + horizon, left + horizon, left + horizon),
    [S], [$arrow.r$], [S1], [S2],
    [], [], [#box[$(arrow.b "b")=(arrow.t "b")$]], [#box[$(arrow.b "b")=(arrow.t "b")$]]
  )
]

根据字符串语法和起始规则的 b 标注，两个推导出的 f-结构的字符串编码只能彼此发生互动。由于字符串编码只有在所推导出的字符串相同时才相容，LFG 语言 #box[$L(G)$] 恰好包含所有满足 #box[$s in L(G_1) inter L(G_2)$] 的字符串 #box[$s s$]。上下文无关交集空性是不可判定的，因此 #box[$L(G)$] 是否为空的问题也必定不可判定。

#subsec[识别问题]

我们通过展示一个特定字符串来证明 LFG 识别问题不可判定，该字符串属于 #box[$L(G)$] 仅当 #box[$L(G_1) inter L(G_2) != emptyset$]。我们修改 #box[$G_1$] 和 #box[$G_2$] 的字符串语法：把除 \# 以外的每个终结符 #box[$a$] 当作非终结符范畴，并为它们各自添加一条平凡规则

#ex(15)[
  #box[$a arrow.r epsilon$]
]

其效果是：只有字符串 \# 属于每个修改后的字符串语法的语言，但这唯一的字符串被指派了恰好编码原上下文无关语言的全部 f-结构。再结合起始规则 (14)，字符串连接 \#\# 属于修改后语法的语言，当且仅当 #box[$L(G_1) inter L(G_2) != emptyset$]，也就是说，当且仅当 #box[$"Par"_G ("##")$] 非空。

一些现代 LFG 版本不倾向于空节点，特别是当长距离依存用功能不确定性而非语迹来刻画时（Kaplan & Zaenen 1989, Dalrymple et al. 2015）。但识别的不可判定性也可以用重新定义的 #box[$"String"(G_1)$] 和 #box[$"String"(G_2)$] 语法来证明，使它们无需空节点之便，从非分支支配链产生同样的头尾字符串编码。

对于每条二叉规则 #box[$A arrow.r B C$]，字符串编码语法现在将包含一条形如 (16a) 的非分支规则。它立即只推导出左女儿 B，而把右女儿范畴 C 压入一个模拟栈中，留待推导更低处展开。由于 B 是 A 的左女儿，它们终结符串的编码具有共同的 b(eginning)。

#ex(16)[
  #grid(columns: (1.6em, auto, 1fr), column-gutter: 0.55em, row-gutter: 0.42em, align: (left + top, left + top, left + top),
    [a.], [#box[$A arrow.r$]], [#grid(columns: (auto,), row-gutter: 0.22em,
      [B #h(0.9em) #box[$(arrow.b "stk cat")=C$]],
      [#h(0.8em) #box[$(arrow.b "stk nxt")=(arrow.t "stk")$]],
      [#h(0.8em) #box[$(arrow.b "b")=(arrow.t "b")$]])],
    [b.], [#box[$A arrow.r$]], [#grid(columns: (auto,), row-gutter: 0.22em,
      [C #h(0.9em) #box[$(arrow.t "stk cat")=C$]],
      [#h(0.8em) #box[$(arrow.t "stk nxt")=(arrow.b "stk")$]],
      [#h(0.8em) #box[$(arrow.t "b t")=(arrow.b "b")$]],
      [#h(0.8em) #box[$(arrow.t "b h")=a$]])],
    [c.], [#box[$A arrow.r$]], [#grid(columns: (auto,), row-gutter: 0.22em,
      [\# #h(0.9em) #box[$(arrow.t "b h")=\#$]])]
  )
]

与每条终结符规则 #box[$A arrow.r a$]（#box[$a != \#$]）相对应，有一组形如 (16b) 的规则，对每个其展开可能被推迟到在栈顶重新出现时才进行的右女儿范畴 C 各有一条。这些标注把该范畴从栈中弹出，同时把终结符 #box[$a$] 加到 C 之下终结符串头尾编码的前端。最后，对每条一元规则 #box[$A arrow.r \#$]，字符串语法包含一条形如 (16c) 的规则，以终止 NBD 推导，并把 \# 安装为每个字符串编码的最后一项。由于 \# 是特定的串尾标记，这些前终结符从不会作为二叉规则的左女儿出现，因而总是最后从栈中移除的范畴。和前面一样，若把 NBD 字符串语法 #box[$"String"(G_1)$] 和 #box[$"String"(G_2)$] 与规则 (14) 合并为 LFG 语法 #box[$G$]，则 #box[$"Par"_G ("##") != emptyset$] 当且仅当 #box[$L(G_1) inter L(G_2) != emptyset$]。

识别的复杂度源于这样一个事实：为了给无限语言的字符串指派 f-结构，带标注 c-结构语法必须包含递归子推导的规则（即从标有带标注范畴 A 的支配节点推导出标有 A 的节点的规则序列），并且这样的递归子推导必须被允许一个叠一个地堆叠起来。我们不可判定性证明中的字符串语法表明，递归子推导可以把一个无限上下文无关语言的每个字符串各编码成一个 f-结构，并把这一组 f-结构指派给单个字符串（\#）。与对应于自然语言句子的 f-结构不同，这些 f-结构仅由非终结符范畴上的标注决定，而不顾及输入字符串携带的任何词汇信息，甚至不顾及它的长度（不存在界定所有推导三元组中 #box[$c$] 和 #box[$f$] 大小的 #box[$|s|$] 的函数）。

#subsec[实现问题]

我们现在转向实现问题。Wedekind (2014) 同样利用从上下文无关交集 emptiness 出发的归约，证明了如果输入 f-结构存在循环路径，则对于不受限制的 LFG 语法，实现问题是不可判定的。#footnote[Wedekind & Kaplan (2012) 证明，如果输入 f-结构 #box[$f$] 不含循环，则实现问题是可判定的。对于无环 f-结构，字符串集合 #box[$"Gen"_G (f)$] 可以由上下文无关语法描述，而上下文无关语法的空性问题是可判定的。] 空性和识别的演示基于头尾字符串编码，而 Wedekind 的证明则用另一种语言字符串编码方式来表述，即 (17) 所例示的下降属性链。

#ex(17)[
  #align(center)[
    #fs(
      ("b", fs(("p", fs(("q", fs(("r", fs(("e", [])))))))))
    )
  ]
]

字符串 pqr 编码的开头仍然可以作为属性 b 的值访问，但末端现在由顶层 e 属性的重入值来标识。以这种方式编码上下文无关语言的语法，是通过把终结符规则 (13b) 上的标注替换为 (18) 中的功能控制标注来创建的。

#ex(18)[
  #grid(columns: (auto, auto, auto), column-gutter: 0.8em, align: (left + horizon, center + horizon, left + horizon),
    [A], [$arrow.r$], [a],
    [], [], [#box[$(arrow.t "b" a)=(arrow.t "e")$]]
  )
]

图 3 所示的脚手架不变，但底部的 h 属性被移除，t 属性序列被终结符属性序列所取代。

Wedekind (2014) 证明的实质于是被下述构造所捕捉：把针对任意上下文无关语法 #box[$G_1$] 和 #box[$G_2$] 的属性链字符串编码语法与起始规则 (19) 合并为 LFG 语法 #box[$G$]。

#ex(19)[
  #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.36em, align: (left + horizon, left + horizon, left + horizon, left + horizon, left + horizon),
    [S], [$arrow.r$], [S1], [S2], [\#],
    [], [], [#box[$(arrow.t "l")=arrow.b$]], [#box[$(arrow.t "r")=arrow.b$]], [#box[$(arrow.t "e1 e1")=arrow.t$]],
    [], [], [#box[$(arrow.b "b")=(arrow.t "b")$]], [#box[$(arrow.b "b")=(arrow.t "b")$]], [#box[$(arrow.t "e2 e1")=(arrow.t "e2 e1" x)$] (对所有属性 #box[$x$])],
    [], [], [#box[$(arrow.b "e")=(arrow.t "e1")$]], [#box[$(arrow.b "e")=(arrow.t "e2")$]], []
  )
]

在缺少原子值的情况下，不可能出现原子值冲突来排除不匹配的组合，因此语言 #box[$L(G)$] 包含所有满足 #box[$s_1 in L(G_1)$]、#box[$s_2 in L(G_2)$] 的字符串 #box[$s_1 s_2 \#$]。然而，属于 #box[$L(G_1)$] 与 #box[$L(G_2)$] 交集的字符串有一个显著特征：它们下降属性链编码的端点 e1 和 e2 相同。此时 #box[$(phi("root") "e1")=(phi("root") "e2")$]，而 \# 终结符上的标注通过简单替换可推出对所有属性 #box[$x$] 有 #box[$(phi("root") x)=phi("root")$]。因此，恰好所有满足 #box[$s in L(G_1) inter L(G_2)$] 的字符串 #box[$s s \#$] 都获得 (20) 中的单元循环 f-结构 #box[$f$]。

#ex(20)[
  #align(center)[
    #fs(
      ("b", "…"),
      ("e1", "…"),
      ("e2", "…"),
      ("e", "…"),
      ("l", "…"),
      ("r", "…")
    ) #h(0.5em) #text(size: 8.6pt)[#box[$"所有终结符形成循环"$]]
  ]
]

实现问题不可判定，因为 #box[$"Gen"_G (f) != emptyset$] 当且仅当 #box[$L(G_1) inter L(G_2) != emptyset$]。它与识别证明共有一个性质：为了确定是否存在至少一个与某个固定大小的单一输入（这里是循环 f-结构）相关联的推导，可能不得不检查无限多任意大小的带标注 c-结构。#footnote[循环 f-结构已在复杂附加和并列构式的分析中被提出（Zweigenbaum 1988, Fang & Sells 2007, Haug & Nikitina 2012, Przepiórkowski & Patejuk 2012），因此不能从 LFG 形式体系中排除。更切题的是，附录 A 中的例 (52b) 表明，任意 LFG 语法是否产生循环 f-结构是不可判定的。]

我们在这里证明的不可判定性结果，再加上从上下文无关交集空性问题出发的其他简单归约，可以用来证明不受限制的 LFG 形式体系的其他性质也是不可判定的。以下是这些不可判定问题的不完全列表。

#ex(21)[
  #grid(columns: (auto, 1fr), column-gutter: 0.45em, row-gutter: 0.34em, align: (left + horizon, left + horizon),
    [a.], [从欠指定 f-结构生成：是否存在一个句子实现一个比给定 f-结构具有更多特征的 f-结构？（Wedekind 1999）],
    [b.], [保持歧义的生成：是否存在一个字符串实现两个不同的 f-结构？（Wedekind & Kaplan 1996）],
    [c.], [有限歧义与无限歧义：该语言中是否有任何字符串具有无限歧义？（Jaeger et al. 2005）],
    [d.], [优选论 LFG 中的排序：最优推导是否总能被识别？（Kuhn 2003）],
    [e.], [表达经济性：给定 f-结构的最小 c-结构是否可以被识别？#footnote[这可由如下事实推出：一般在实现不可判定（正如刚才所勾勒的）：若无法判定某个 f-结构输入究竟是否存在任何 c-结构，那么就无法确定最小的这种结构。]]
  )
]

附录 A 给出了简单证明，表明若干更具体的问题同样不可判定。为使一种在数学上可驾驭的语言学形式体系成为可能，显然需要额外的限制。

#sec[守恒性与可判定性]

对于不受限制的 LFG 语法，识别问题和实现问题不可判定，因为不存在有限的（大小有界的）带标注 c-结构集合，使得检查这些结构就足以判定给定输入字符串/f-结构是否存在有效推导。其结果是，字符串长度与其 f-结构剖析的大小之间、或 f-结构大小与其生成的字符串长度之间，没有系统性的关系。此外，一个语法可以把无限多个 f-结构指派给单个字符串，也可以把无限多个字符串指派给单个 f-结构。这些性质对于作为交流媒介的语言而言似乎不合情理。

从更广的视角看，这些过度之处可以用“语法映射问题”来表述，即以一种有解释力且可计算的方式刻画句子的语言与其意义表征（想必是可在世界表征中解释的逻辑公式）之间的关系 #box[$Gamma$] 的问题（Kaplan & Bresnan 1982, Kaplan 1987）。若 #box[$s$] 是某语言的句子，而 #box[$m$] 表示其一种意义（即 #box[$(s, m) in Gamma$]），那么前理论上我们期望在 #box[$s$] 与 #box[$m$] 之间进行转译的推导机制在以下意义上是信息守恒的。

#ex(22)[
  #box[守恒原则] 对所有 #box[$(s, m) in Gamma$]，#box[$|m|$] 受 #box[$|s|$] 界定，且 #box[$|s|$] 受 #box[$|m|$] 界定。
]

意义表征的大小可以用任何合理方式定义。关键主张是：推导机制本身不会在任一方向上任意增加或减少信息量。作为直接推论，就得到在语言上同样吸引人的双向有限歧义性质。

#ex(23)[
  #box[有限歧义] 若 #box[$Gamma$] 是守恒的，则每个句子只表达有限多种意义，且每种意义只由有限多个句子表达。
]

在基于 LFG 的方法中，语法映射 #box[$Gamma$] 通常被概念化为由语法定义的句法推导 #box[$Delta_G$] 与主要把句法 f-结构映射到相应意义表征的语义推导 #box[$Sigma$] 的复合。#footnote[这并非贬低那些可能在 LFG 对应架构中其他投射里形式化的语言学特征的影响。守恒原则的界定要求也会支配包含那些其他投射的映射。]

#ex(24)[
  #box[$(s, m) in Gamma_G$] 当且仅当存在某个 c-结构 #box[$c$]，使得 #box[$(f, m) in Sigma$] 且 #box[$(s, c, f) in Delta_G$]。
]

端到端映射 #box[$(s, m) in Gamma_G$] 是守恒的，如果语义推导 #box[$(f, m) in Sigma$] 在两个方向上都有依赖语法的界（从而是信息守恒的），并且三元组 #box[$(s, c, f) in Delta_G$] 中的 #box[$s$] 和 #box[$f$] 也互相界定（句法推导也是守恒的）。回顾在任何推导三元组中 #box[$|s|$] 和 #box[$|f|$] 都受 #box[$|c|$] 界定 (8)，由此得到

#ex(25)[
  LFG 句法推导 #box[$(s, c, f) in Delta_G$] 是守恒的，如果 #box[$|c|$] 也同时受 #box[$|s|$] 和 #box[$|f|$] 界定。
]

如果按照原则 (22)，只把守恒推导定义为在语言学上相关的，那么句法识别/剖析与实现/生成问题就是可解的。在每个方向上，只需枚举并检查有限多个大小有限的带标注 c-结构，就能判定某个推导是否属于 #box[$Delta_G$]。#footnote[然而，即使只关注守恒推导，空性问题仍然不可判定。用规则 (13) 和 (14) 构造的语法的所有推导按 (25) 的意义都是守恒的。空性需要考虑所有可能的字符串或 f-结构输入，而不仅仅是呈现出来供剖析或生成的特定输入。同样地，给定语法的所有推导是否守恒也是不可判定的。]

关于 #box[$Sigma$]，Glue 语义学（Dalrymple et al. 1993, Dalrymple 1999）通过把线性逻辑演算应用于与指派给某字符串的 f-结构 #box[$f$] 相关联的一组前提，来确定该字符串的意义表征 #box[$m$]。线性逻辑的资源敏感性质暗示 #box[$m$] 自然会受 #box[$|f|$] 界定，但这一点尚未被明确确立。此外，对应于给定意义表征 #box[$m$] 的 f-结构是否受 #box[$|m|$] 界定、或在什么额外条件下受其界定，也仍然未知。#footnote[从不受 #box[$|m|$] 界定的 f-结构出发的生成，可以归约到从任意欠指定 f-结构生成这一不可判定问题（Wedekind 1999）。] 预期这些问题将在未来研究中得到解决，因此我们在此回到对 #box[$Gamma_G$] 的句法成分 #box[$Delta_G$] 的关注。

Kaplan & Bresnan (1982) 最先证明不受限制的 LFG 语法的识别问题不可判定，也最先通过给 #box[$Delta_G$] 中的推导施加信息守恒约束来处理它。他们的约束限制带标注 c-结构语法的推导，从而限制空节点和非分支支配链的分布。#footnote[LFG 中的 NBD 约束是一个特定而较早的例子，属于后来被统称为 Off-line Parsability（离线可解析性）条件的一族条件。针对其他语法框架，人们已提出了若干 Off-line Parsability 变体。综述见 Jaeger et al. 2005。] 其效果是：只有那些每个递归子推导都至少包含一对支配终结符的姐妹节点的 c-结构才被算作 NBD 有效。这恰好排除了我们识别不可判定性演示所依赖的推导。所有 NBD 有效推导在剖析方向上都是守恒的，因为带标注 c-结构受字符串长度界定，因此识别和剖析问题可解。

通过对称的论证，如果把句法推导限制为带标注 c-结构的大小作为 f-结构大小的函数有界，那么这些推导在生成方向上也将是守恒的。不幸的是，NBD 条件不足以只挑出那些信息守恒的推导，从而确保实现和生成问题也可判定（参看 Wedekind (2014), Wedekind & Kaplan (2020)）。实现不可判定性证明中使用的属性链字符串编码语法以及合并起始规则 (19) 都是 #box[$epsilon$] 无关的，并且只有（非递归的）终结符规则不分支。需要比 NBD 限制更强的条件来保证生成是守恒的，从而是可判定的。

另一方面，人们也注意到，原来的 NBD 条件可能过强。它在所有语境中都禁止递归非分支支配链，即使那个偏离常规的子推导是一个不连续成分的组成部分，而该成分直觉上由字符串别处的某个元素所支撑。例如，Johnson (1986) 观察到，它排除了 Bresnan et al. (1982) 的语法对荷兰语双重不定式构式所提供的直接分析，如 (26) 所示。

#ex(26)[
  #grid(columns: (auto, auto, auto, auto, auto, auto, auto), column-gutter: 0.5em, row-gutter: 0.3em, align: center,
    [(dat)], [hij], [het], [boek], [heeft], [kunnen], [lezen],
    [(that)], [he], [the], [book], [has], [able], [read]
  )
  #align(left)[#text(size: 9pt)[‘（那）他能够读这本书’]]
]

要匹配不连续扩展中心词构型中 obj “het boek” 的层级与其支配谓词的层级，需要递归应用非分支 VP 规则 (27)。#footnote[Johnson 的这个具体例子并不违反该约束很早的一个精炼版本，该版本在判定一个范畴是否递归时也把功能标注考虑在内。这一精炼在最初表述之后不久被引入，后来由 Kaplan & Maxwell (1996) 和 Dalrymple (2001) 描述。但这个稍弱的版本仍然会排除含有更多非及物动词和更深 xcomp 嵌套的句子的预期分析，例如

#grid(columns: (auto, auto, auto, auto, auto, auto, auto, auto), column-gutter: 0.5em, row-gutter: 0.3em, align: center,
  [(dat)], [hij], [het], [boek], [moet], [haben], [kunnen], [lezen],
  [(that)], [he], [the], [book], [must], [have], [able], [read]
)
#align(left)[#text(size: 9pt)[‘（那）他一定能够读这本书’]]]

#ex(27)[
  #grid(columns: (auto, auto, auto), column-gutter: 0.8em, align: (left + horizon, center + horizon, left + horizon),
    [VP], [$arrow.r$], [VP],
    [], [], [#box[$(arrow.t "xcomp")=arrow.b$]]
  )
]

我们通过引入一种替代方式来应对 Kaplan 和 Bresnan 的 NBD 限制的这些不足：识别守恒推导的一个子类，使其更契合语言信息的自然流动。这一方式利用 c-结构与 f-结构之间的架构对应，对生成 c-结构的大小施加新界，同时放宽剖析方向上的界。我们的新条件使用以下定义。

设 #box[$c$] 是带标注 c-结构，#box[$n$] 和 #box[$n′$] 是 #box[$c$] 中两个不同的节点，且 #box[$n$] 支配 #box[$n′$]。从 #box[$n$] 到 #box[$n′$] 的子推导记为 #box[$c_n^(n′)$]，是从 #box[$c$] 出发、在以 #box[$n$] 为根的子树中移除 #box[$n′$] 以下的子树而得到的推导。两个子推导 #box[$c_n^(n′)$] 和 #box[$c_tilde(n)^(tilde(n)′)$] 称为堆叠的，如果一个子推导的底部节点支配另一个的顶部节点。若 #box[$n$] 和 #box[$n′$] 都标有相同的带标注范畴，则子推导 #box[$c_n^(n′)$] 是递归的。

递归子推导的可容许性随后用 f-结构锚点和字符串锚点来定义。

#ex(28)[
  设 #box[$c$] 是终结符串为 #box[$s$]、f-结构为 #box[$f$] 的带标注 c-结构。我们说递归子推导 #box[$c_n^(n′)$]
  #grid(columns: (auto, 1fr), column-gutter: 0.45em, row-gutter: 0.3em, align: (left + horizon, left + horizon),
    [a.], [在 #box[$f_k$] 中是 f-锚定的，若存在 #box[$c_n^(n′)$] 的一个节点 #box[$overline(n)$] 使得 #box[$phi(overline(n)) = f_k$]；并且],
    [b.], [在 #box[$s_j$] 中是 s-锚定的，若存在 #box[$c_n^(n′)$] 的一个节点 #box[$overline(n)$] 使得 #box[$overline(n)$] 或 #box[$phi^(-1) compose phi(overline(n))$] 中的一个节点支配 #box[$s_j$]。]
  )
  我们把 #box[$f_k$] 和 #box[$s_j$] 称为 #box[$c_n^(n′)$] 的 f-锚点和 s-锚点。
]

适当锚定推导的子类随后定义如下。

#ex(29)[
  推导 #box[$(s, c, f) in Delta_G$] 是适当锚定的，当且仅当
  #grid(columns: (auto, 1fr), column-gutter: 0.45em, row-gutter: 0.3em, align: (left + horizon, left + horizon),
    [a.], [#box[$c$] 的每个递归子推导 #box[$c_n^(n′)$] 都是 f-锚定且 s-锚定的；并且],
    [b.], [一个堆叠中任意两个递归子推导的 f-锚点互不相同，它们的 s-锚点也互不相同。]
  )
]

若 #box[$(s, c, f)$] 是适当锚定推导，则每个递归子推导都在 f-结构的一个功能单元和字符串的一个元素中锚定 (29a)。此外，要求 (29b) 确保堆叠递归子推导的锚定是一对一的。这种 c-结构的堆叠递归子推导的锚定方式见图 4。

若 #box[$N$] 是语法 #box[$G$] 的带标注非终结符范畴集合，则任何路径长度等于 #box[$|N|$] 的子推导 #box[$c_n^(n′)$] 必定是递归的。因此，适当锚定推导的带标注 c-结构受其相应字符串和 f-结构大小的界定，如下述引理所述。

#ex(30)[
  对于长度为 #box[$|s|$] 的字符串和含 #box[$|f|$] 个单元的 f-结构，所有适当锚定推导 #box[$(s, c, f) in Delta_G$] 的 c-结构 #box[$c$] 的深度分别受 #box[$|N|(|s|+1)$] 和 #box[$|N|(|f|+1)$] 界定。
]

#figblock(4, [带有两个堆叠子推导的 c-结构，以灰色高亮。两个子推导分别在 #box[$f_k, s_i$] 和 #box[$f_l, s_j$] 处被 f-锚定和 s-锚定，其中 #box[$k != l$] 且 #box[$i != j$]。上面的子推导是不连续地字符串锚定的，因为其内部节点都不支配一个终结符（它推导出空串 #box[$epsilon$]）；而下面的子推导是连续地字符串锚定的。], [
  #align(center)[
    #canvas(length: 1cm, {
      draw.rect((0.2, 0.2), (4.0, 2.8), fill: luma(235), stroke: none)
      let nd(x, y, body, size: 8pt) = {
        draw.circle((x, y), radius: 0.24, fill: white, stroke: 0.5pt + luma(60))
        draw.content((x, y), text(size: size, body))
      }
      nd(2.1, 2.95, [A])
      nd(2.1, 2.25, [A])
      nd(1.0, 1.6, [B])
      nd(2.1, 1.6, [B])
      nd(0.45, 0.72, [s#sub[i]])
      nd(1.45, 0.72, [s#sub[j]])
      nd(2.75, 0.72, [#box[$epsilon$]])
      draw.line((2.1, 2.7), (2.1, 2.5), stroke: 0.6pt)
      draw.line((2.1, 2.0), (1.0, 1.85), stroke: 0.6pt)
      draw.line((2.1, 2.0), (2.1, 1.85), stroke: 0.6pt)
      draw.line((1.0, 1.35), (0.45, 0.97), stroke: 0.6pt)
      draw.line((1.0, 1.35), (1.45, 0.97), stroke: 0.6pt)
      draw.line((2.1, 1.35), (2.75, 0.97), stroke: 0.6pt)
      draw.rect((5.0, 0.55), (7.0, 2.6), stroke: 0.55pt + luma(60))
      draw.content((5.5, 2.2), text(size: 8.4pt)[#box[$f_k$]])
      draw.content((6.45, 2.2), text(size: 8.4pt)[#box[$f_l$]])
      draw.line((5.0, 2.0), (7.0, 2.0), stroke: 0.35pt + luma(130))
      draw.content((5.5, 1.55), text(size: 7.4pt)[#box[$f_k$] 锚点])
      draw.content((6.45, 1.55), text(size: 7.4pt)[#box[$f_l$] 锚点])
      draw.line((2.1, 2.9), (5.0, 2.45), stroke: (paint: luma(120), thickness: 0.45pt, dash: "dashed"))
      draw.line((2.1, 1.55), (5.0, 1.55), stroke: (paint: luma(120), thickness: 0.45pt, dash: "dashed"))
      draw.content((3.65, 2.85), text(size: 7pt)[#box[$phi$]])
    })
  ]
])

引理 (30) 意味着，不受限制 LFG 语法的适当锚定推导是守恒的，因此若把未锚定推导排除出语言考量，识别问题和实现问题就是可判定的。这是因为求解这些问题只需检查有限多个大小有界的带标注 c-结构。

适当锚定的条件包含 NBD 条件不接纳的推导，也排除 NBD 判为有效的推导。不过，对于 (31) 中的图式语法，NBD 与适当锚定对推导状态的判断是一致的。

#ex(31)[
  #grid(columns: (1.5em, 1fr), column-gutter: 0.5em, row-gutter: 0.45em, align: (left + top, left + top),
    [a.], [
      #grid(columns: (auto, auto), column-gutter: 0.5em, row-gutter: 0.25em,
        [#box[$S arrow.r$]], [#grid(columns: (auto, auto), column-gutter: 0.45em,
          [S], [#box[$(arrow.t "gf")=arrow.b$]],
          [a], [#box[$(arrow.t "pred")="‘p〈gf〉’"$]])],
        [#box[$S arrow.r$]], [#grid(columns: (auto, auto), column-gutter: 0.45em,
          [a], [#box[$(arrow.t "pred")="‘a’"$]])]
      )
      #h(0.4em) #text(size: 8.6pt, fill: luma(70))[NBD 有效；已锚定]
    ],
    [b.], [
      #grid(columns: (auto, auto), column-gutter: 0.5em, row-gutter: 0.25em,
        [#box[$S arrow.r$]], [#grid(columns: (auto, auto), column-gutter: 0.45em,
          [S], [#box[$(arrow.t "gf")=arrow.b$]],
          [], [#box[$(arrow.t "pred")="‘p〈gf〉’"$]])],
        [#box[$S arrow.r$]], [#grid(columns: (auto, auto), column-gutter: 0.45em,
          [a], [#box[$(arrow.t "pred")="‘a’"$]])]
      )
      #h(0.4em) #text(size: 8.6pt, fill: luma(70))[NBD 无效；共享 s-锚点]
    ]
  )
]

(31a) 的递归子推导是分支的，因此它们既有效又适当字符串锚定。每个子推导还 f-锚定到其 f-结构的 gf 层级中的一个不同单元。若 gf 是可支配语法功能，则所有推导的 f-结构都完整且连贯，并对应于由重复变长的字符串所承载的词汇意义。语法 (31b) 提供同一组完整且连贯的 f-结构，但把它们全都关联到单个一元字符串上。该字符串具有无限歧义，并且递归子推导所决定的构造意义表征大小没有界。这些在语言上难以置信的子推导是非分支的，其字符串锚点不可能互不相同 (29b)。它们被恰当地排除，既非 NBD 有效，也非适当锚定。

在 (32) 中我们展示的语法为集合 #box[$\{a^n mid n > 1\}$] 中的每个字符串提供分支推导，因此每个推导都是 NBD 有效的，但仅在字符串方面是适当锚定的。这些语法的递归子推导被排除，因为它们不满足 (29) 的 f-锚定条件。

#ex(32)[
  #grid(columns: (1.5em, 1fr), column-gutter: 0.5em, row-gutter: 0.45em, align: (left + top, left + top),
    [a.], [
      #grid(columns: (auto, auto), column-gutter: 0.7em, row-gutter: 0.25em,
        [#box[$S arrow.r S thin a$]], [],
        [#box[$S arrow.r a$]], []
      )
      #h(0.4em) #text(size: 8.6pt, fill: luma(70))[NBD 有效；无 f-锚点]
    ],
    [b.], [
      #grid(columns: (auto, auto), column-gutter: 0.7em, row-gutter: 0.25em,
        [#box[$S arrow.r$]], [#grid(columns: (auto, auto), column-gutter: 0.45em,
          [S], [#box[$arrow.t=arrow.b$]],
          [a], [])],
        [#box[$S arrow.r$]], [#grid(columns: (auto, auto), column-gutter: 0.45em,
          [a], [#box[$(arrow.t "pred")="‘a’"$]])]
      )
      #h(0.4em) #text(size: 8.6pt, fill: luma(70))[NBD 有效；共享 f-锚点]
    ]
  )
]

(32a) 的子推导没有 f-锚点 (28a)，而 (32b) 的子推导的 f-锚点不是两两不同的 (29b)。对这些构型而言，适当锚定条件的效果与其他排除性提议一致，特别是表达经济性的“不同词”版本（Dalrymple et al. 2015）。

作为最后一点比较，我们注意到，当递归子推导被堆叠时，NBD 条件的分支要求本质上是字符串锚定条件 (29) 的一个特例。有效推导的字符串锚点必须由各特定子推导内部的节点所支配。相比之下，(28b) 允许堆叠的递归子推导，其不同锚点可以由 c-结构别处的节点所支配。语言学上重要的关系由复合 #box[$phi^(-1) compose phi$] 来捕捉。它只要求那个支配节点是递归子推导中某个节点的扩展（协同）中心词，属于同一个不连续成分（Zaenen & Kaplan 1995, Bresnan et al. 2016）。语法 (33) 示意了这种情形。

#ex(33)[
  #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.42em, align: (left + top, left + top, left + top, left + top, left + top),
    [S], [$arrow.r$], [A], [P], [],
    [], [], [#box[$arrow.t=arrow.b$]], [#box[$arrow.t=arrow.b$]], [#text(size: 8.4pt)[NBD 无效；已锚定]],
    [A], [$arrow.r$], [A], [], [],
    [], [], [#box[$(arrow.t "gf")=arrow.b$]], [], [],
    [P], [$arrow.r$], [P], [], [],
    [], [], [#box[$(arrow.t "gf")=arrow.b$]], [], [],
    [], [], [p], [#box[$(arrow.t "pred")="‘p〈gf〉’"$]], [],
    [A], [$arrow.r$], [a], [#box[$(arrow.t "pred")="‘a’"$]], [],
    [P], [$arrow.r$], [p], [#box[$(arrow.t "pred")="‘p〈gf〉’"$]], []
  )
]

最高的 A 和 P 节点各自支配一个独立的递归子推导栈。P 栈的子推导含有其各自不同的 p 字符串锚点，但 A 栈是覆盖单个终结符的非分支（无效）链。由于并行的 gf 功能指派，P 节点充当 A–P 不连续成分中 A 节点的扩展中心词，因此 p 终结符可以充当 A 子推导的不同 s-锚点。#footnote[这种并行功能指派的安排产生了所谓的“拉链”构型，下文以及 Maxwell & Kaplan (1996) 和 Kaplan & Wedekind (2020) 会讨论。] 因此，每个适当锚定推导中 A 子推导的数目受 p 子串长度的界定，并且只有有限多个这样的推导可供完整性条件与连贯性次范畴化条件进一步筛选。这类推导为 Johnson (1986) 的荷兰语双重不定式例子中的不连续成分提供了自然说明的基础。#footnote[还要注意，同一批动词可以被重新用作另一个递归子推导栈的锚点，例如，假设语言允许用双及物下层动词和一个移位的 obl NP 来扩展该构型。这是因为两两不同性 (29b) 是按每个栈分别适用的。]

适当锚定条件 (29) 借助递归 c-结构在 LFG 句法架构中所起的媒介作用，在字符串与 f-结构之间建立了一种可驾驭的关系。这一关系按 (22) 和 (25) 的意义是信息守恒的。它关键依赖于 #box[$phi$] 对应以及语言学上动机明确的扩展中心词概念，从而如引理 (30) 所示，把 c-结构递归深度与字符串、f-结构的大小关联起来。给定字符串或 f-结构的适当锚定推导集合是有限可枚举的。于是，对于这一受限推导子集，识别和实现是可判定的，(21) 及附录 A 中列出的其他输入特定问题也是如此。例如，可以为给定 f-结构识别最经济（适当锚定）的推导，因为只有有限多个候选的 c-结构需要比较。然而，适当锚定不足以确保空性问题的可判定性（第 4.1 节的演示只涉及适当锚定推导），其他需要考虑所有可能字符串和 f-结构输入的问题也仍然不可判定。

#sec[剖析与生成的难处理性]

对于任意 LFG 语法的守恒的、适当锚定推导，识别/剖析、实现/生成及其他问题都是可判定的。但给定输入的推导数目有限，并不意味着它很小；事实上，求解这些问题的计算代价可能非常高。本节我们证明，识别和实现在最坏情形下是难处理的，也就是说，对于任意语法，它们无法在关于给定输入规模的多项式步数内求解。其难处理性通过通常的技术来演示：把这些问题归约到另一个已知难处理的问题。该技术要求归约本身可在多项式时间内计算，从而我们知道归约过程不会隐藏我们感兴趣的问题的复杂度。

3-SAT 问题是 NP 完全复杂度类中常用于多项式时间归约以确立其他问题难处理性的问题。它是判断一个合取范式布尔公式是否可满足的问题，其中每个合取子句都是三个文字的析取。也就是说，每个公式是形如 #box[$C_1 and dots.c and C_n$] 的合取，每个子句 #box[$C_j$] 是形如 #box[$l_(j 1) or l_(j 2) or l_(j 3)$] 的析取，每个文字 #box[$l_(j i)$] 是一个命题变元 #box[$p_k$] 或一个否定变元 #box[$not p_k$]。问题是：是否存在至少一种给变元指派真值的方式使所有子句都为真。(34a) 中的三子句公式是一个简单问题，它在若干指派下可满足，其中之一是 (34b)。

#ex(34)[
  #grid(columns: (auto, 1fr), column-gutter: 0.5em, row-gutter: 0.36em, align: (left + horizon, left + horizon),
    [a.], [#box[$(p_1 or p_2 or p_3) and (not p_1 or not p_2 or p_3) and (not p_1 or p_2 or not p_3)$]],
    [b.], [#box[$p_1 = "true", p_2 = "false", p_3 = "false"$]]
  )
]

我们通过提供一个小型 LFG 语法 #box[$G$] 来证明识别问题是难处理的，使得 f-结构集合 #box[$"Par"_G (s) != emptyset$] 当且仅当字符串 #box[$s$] 是某个可满足的合取范式布尔问题的编码。公式被呈现为一个子串序列，每个子句对应一个子串。第 #box[$i$] 个子句的子串以字母 c 开头，后跟表示整数 #box[$i$] 的数字串 #box[$d_1 dots d_j$]。其后是标识组成该子句的文字的子串。每次出现肯定文字 #box[$p_k$] 编码为字符 + 后跟表示整数 #box[$k$] 的数字；每次出现否定文字 #box[$not p_k$] 编码为字符 − 后跟 #box[$k$] 的数字。按照这一方案，公式 (34a) 被呈现为字符串 (35)。#footnote[当然，对于有十个或更多子句或变元的问题，我们会看到更长的数字串，而不仅是单个数字。]

#ex(35)[
  #align(center)[
    #box[#text(font: ("Consolas", "Noto Sans SC"), size: 9.2pt)[c1 +1+2+3　c2 −1−2+3　c3 −1+2−3]]
  ]
]

存在一个简单的信息守恒 LFG 语法 #box[$G$]，它把表示任意可满足布尔问题的字符串映射到重述该问题并显式给出解题真值指派的 f-结构。子句和文字子串的线性顺序被重铸为 f-结构中数字属性的下降链。所有文字的带符号命题变元序列被附加到其所在子句属性链的底部，因此子句内文字的分组得以保持。(36) 中所示的下方 prob(lem) 子结构#footnote[子句和命题变元下标 c 与 p 仅为可读性而提供；它们实际上不是形式结构的一部分。]对应于问题字符串 (35)。

#ex(36)[
  #align(center)[
    #fs(
      ("sol", fs(
        ([1#sub[p]], fs(("val", "true"))),
        ([2#sub[p]], fs(("val", "false"))),
        ([3#sub[p]], fs(("val", "false")))
      )),
      ("prob", fs(
        ([1#sub[c]], fs(("+", fs(
          ([1#sub[p]], fs(("val", "true"))),
          ([2#sub[p]], fs(("val", "true"))),
          ([3#sub[p]], fs(("val", "true")))
        )))),
        ([2#sub[c]], fs(
          ("+", fs(([3#sub[p]], fs(("val", "true"))))),
          ("−", fs(([1#sub[p]], fs(("val", "false"))), ([2#sub[p]], fs(("val", "false")))))
        )),
        ([3#sub[c]], fs(
          ("+", fs(([2#sub[p]], fs(("val", "true"))))),
          ("−", fs(([1#sub[p]], fs(("val", "false"))), ([3#sub[p]], fs(("val", "false")))))
        ))
      ))
    )
  ]
]

上方 sol(ution) 子结构对应于使所有子句为真的真值指派 (34b)。

设 S#sub[num] 是一个下降属性链语法的根范畴，该语法针对任意长数字序列的正则语言 Digit#super[+]；脚手架属性 b 和 e 分别提供对下降链顶端和底端的访问（如上面的 (17)）。那么 (37) 中的规则为每个良构且可满足的布尔公式的字符串编码提供一个 c-结构和一个 f-结构。特别地，字符串 (35) 的某个推导的 f-结构在不显示无害脚手架属性时即呈现为 (36)。

#ex(37)[
  #grid(columns: (1.6em, auto, 1fr), column-gutter: 0.55em, row-gutter: 0.42em, align: (left + top, left + top, left + top),
    [a.], [#box[$S arrow.r "Clause"^+$]], [#grid(columns: (auto,), row-gutter: 0.22em,
      [#box[$(arrow.t "prob")=(arrow.b "b")$]],
      [#box[$(arrow.t "sol")=(arrow.b "sol")$]])],
    [b.], [#box[$"Clause" arrow.r c$]], [#grid(columns: (auto,), row-gutter: 0.22em,
      [S#sub[num] #h(0.4em) #box[$(arrow.t "b")=(arrow.b "b")$]],
      [#h(0.8em) #box[$(arrow.b "e")=(arrow.t "ce")$]],
      [Lit#super[\*] #h(0.4em) #box[$(arrow.t "ce")=arrow.b$]],
      [Lit #h(0.4em) #box[$(arrow.t "ce")=arrow.b$]],
      [#h(0.8em) #box[$(arrow.t "sol")=(arrow.b "+")$]],
      [#h(0.8em) #box[$(arrow.t "sol")=(arrow.b "−")$]],
      [Lit#super[\*] #h(0.4em) #box[$(arrow.t "ce")=arrow.b$]])],
    [c.], [#box[$"Lit" arrow.r \{ + "S"_"num" | - "S"_"num" \}$]], [#grid(columns: (auto,), row-gutter: 0.22em,
      [#box[$(arrow.t "+")=(arrow.b "b")$] #h(0.8em) #box[$(arrow.t "−")=(arrow.b "b")$]],
      [#box[$(arrow.b "e val")="true"$] #h(0.8em) #box[$(arrow.b "e val")="false"$]])]
  )
]

起始规则 (37a) 识别任意多个子句成分的合取。#footnote[为简洁清晰起见，我们使用 LFG 传统的 Kleene + 和 \* 记法来规定重复的范畴序列，而不是其右递归等价形式。例如，单条规则 (37a) 等价于两条规则

#grid(columns: (auto, auto, auto), column-gutter: 0.45em, row-gutter: 0.22em, align: (left + horizon, left + horizon, left + horizon),
  [#box[$S arrow.r$]], ["Clause"], [],
  [], [#box[$(arrow.t "prob")=(arrow.b "b")$]], [],
  [], [#box[$(arrow.t "sol")=(arrow.b "sol")$]], [],
  [#box[$S arrow.r$]], ["Clause"], [#box[$S$]],
  [], [#box[$(arrow.t "prob")=(arrow.b "b")$]], [#box[$arrow.t=arrow.b$]],
  [], [#box[$(arrow.t "sol")=(arrow.b "sol")$]], []
).] 每个子句由一个或多个文字组成，每个文字由一个肯定或否定标记后跟其命题变元的标识符组成。#box[$(arrow.t "prob")=(arrow.b "b")$] 标注把所有子句属性链提升到 problem 子结构。额外的子句末尾脚手架属性 ce 使得可以把肯定和否定文字连接到其所在子句链的底部。(37c) 中的真值指派把值 true 附加到肯定文字的变元链底部，把 false 附加到否定文字底部，从而编码使每个文字为真的真值指派。最后，只选取一个为真的文字使子句为真，sol 标注则把该文字（无论恰好是肯定还是否定）的变元和真值指派并入全局解。

#box[$G$] 中的推导只有当地为每个子句独立选择的文字产生全局一致的 sol 真值指派时才会成功。如果问题是不可满足的，则每条 c-结构推导的 f-描写都会不一致。因此，对于编码任意布尔问题的字符串 #box[$s$]，#box[$"Par"_G (s) != emptyset$] 当且仅当该问题在至少一组一致的真值指派下可满足。#footnote[Berwick (1982) 给出了 LFG 识别问题最早的一个 NP 完全性证明，Stanley Peters (1982, 个人通信) 提供了另一种论证。这里的演示使用的 LFG 机制远少于那些早期证明，并且推广到具有任意数量子句和变元的问题。]

借助这个抽象形式语法，很容易看出 LFG 识别潜在计算复杂度的来源。对每个子句的每个文字，规则 (37b) 都会产生一个带标注 c-结构的备选，它对 sol 作出不同的贡献。因此，在最坏情形下，必须为全局一致性而检查的适当锚定推导数目随子句数指数增长。例如，在一个有 #box[$n$] 个子句、每个子句有三个文字的 3-SAT 问题中，将有 #box[$3^n$] 个推导需要考虑。如果语言语法以其固定数目的规则描写覆盖整个输入字符串长度的形态句法一致依存，它们也会具有这种指数复杂度剖面。我们还可以示意性地看到一种足以保证可处理性、同时仍允许任意长度输入字符串的构型。假设存在一个常数 #box[$k$] 限定单个 S 可以扩展到的子句数目，如 (38) 所示，但有一个新的起始范畴 S′ 允许任意多个受 #box[$k$] 限制的 S 连接起来。

#ex(38)[
  #grid(columns: (auto, auto), column-gutter: 0.7em, row-gutter: 0.35em, align: (left + horizon, left + horizon),
    [#box[$S′ arrow.r S^+$]], [],
    [#box[$S arrow.r$]], [#grid(columns: (auto, auto), column-gutter: 0.5em, row-gutter: 0.22em,
      [Clause #h(0.3em) $<= k$], [],
      [], [#box[$(arrow.t "prob")=(arrow.b "b")$]],
      [], [#box[$(arrow.t "sol")=(arrow.b "sol")$]])]
  )
]

关键在于，S′ 上没有标注来连接各 S 节点的 f-结构，因此嵌入子句的真值指派之间不可能发生互动。对于由 #box[$n$] 个三文字子句组成的字符串，最坏情形复杂度与 #box[$n^k dot 3^k$] 成正比。它关于依赖语法的常数 #box[$k$] 是指数的，但关于输入长度是多项式的。这预示了我们将在下一节讨论的 #box[$k$]-有界 LFG 语法的可处理性。

对于识别，布尔问题字符串和 f-结构被组织成使带符号命题变元按子句分组，语法检验全局 sol 结构中变元真值的一致性。为了把 LFG 实现问题归约到布尔可满足性，字符串和相应的 f-结构被转置，使布尔问题以其子句按命题变元分组的方式呈现。我们再次提供一个小型 LFG 语法 #box[$G′$]，这次具有如下性质：字符串集合 #box[$"Gen"_(G′)(f) != emptyset$] 当且仅当 #box[$f$] 是某个可满足布尔问题的编码。#footnote[关于技术问题（特别是实现问题）的更充分讨论，见 Wedekind & Kaplan (2021)。] 问题 (34a) 的转置字符串呈现及等价 f-结构见 (39)。

#ex(39)[
  #grid(columns: (auto, 1fr), column-gutter: 0.6em, row-gutter: 0.42em, align: (left + horizon, left + horizon),
    [a.], [#grid(columns: (auto, auto, auto, auto), column-gutter: 0.7em,
      [p1], [+1−2−3], [], [],
      [p2], [+1−2+3], [], [],
      [p3], [+1+2−3], [], [])],
    [b.], [#align(center)[
      #fs(
        ([1#sub[p]], fs(
          ("+", fs(([1#sub[c]], []))),
          ("−", fs(([2#sub[c]], []), ([3#sub[c]], [])))
        )),
        ([2#sub[p]], fs(
          ("+", fs(([1#sub[c]], []), ([3#sub[c]], []))),
          ("−", fs(([2#sub[c]], [])))
        )),
        ([3#sub[p]], fs(
          ("+", fs(([1#sub[c]], []), ([2#sub[c]], []))),
          ("−", fs(([3#sub[c]], [])))
        ))
      )
    ]]
  )
]

该字符串表示变元 1 在第一个子句中出现在肯定文字中，而在第二和第三个子句中出现在否定文字中。字符串中变元和子句的线性顺序反映在 f-结构的下降属性链中。子句标识符按照包含它们的文字的带符号命题变元进行分组。

(40) 中的 LFG 语法 #box[$G′$] 建立了任何良构布尔公式（无论可满足与否）的等价字符串与 f-结构表达式之间的关系。

#ex(40)[
  #grid(columns: (auto, auto, 1fr), column-gutter: 0.55em, row-gutter: 0.42em, align: (left + top, left + top, left + top),
    [a.], [#box[$S arrow.r "Var"^+$]], [#grid(columns: (auto,), row-gutter: 0.22em,
      [#box[$(arrow.t "prob")=(arrow.b "b")$]],
      [#box[$(arrow.t "sol")=(arrow.b "sol")$]])],
    [b.], [#box[$"Var" arrow.r p$]], [#grid(columns: (auto,), row-gutter: 0.22em,
      [S#sub[num] #h(0.4em) #box[$(arrow.t "b")=(arrow.b "b")$]],
      [#h(0.8em) #box[$(arrow.b "e")=(arrow.t "ve")$]],
      [\{ + #h(0.4em) S#sub[num] #h(0.4em) #box[$(arrow.t "ve +")=(arrow.b "b")$]],
      [− #h(0.4em) S#sub[num] #h(0.4em) #box[$(arrow.t "ve −")=(arrow.b "b")$]],
      [\}#super[+]])]
  )
]

一个句子由一系列命题变元子串组成，每个子串以变元标识符开头，后跟任意多个表示该变元出现于哪些子句中的数字子串。每个子句前缀以 + 或 −，以表明该变元出现在肯定文字还是否定文字中。标注把变元的下降数字链提升到顶部，并根据子句带肯定标记还是否定标记，把子句标识符附加到每条变元链底部的 + 或 − 属性之下。这产生 (39b) 中所示的 f-结构（同样省略脚手架属性 b/e 以及现在的 ve）。若 #box[$f$] 是这样一个实现输入 f-结构，用这种方式表达任意布尔问题，则集合 #box[$"Gen"_(G′)(f)$] 包含形如 (39a) 的字符串。

输入 f-结构和语法都必须加以细化，以便 LFG 实现能够区分可满足与不可满足的布尔问题。除了具体问题的编码之外，f-结构还必须规定一个解的充分必要条件，即每个子句在至少一组一致的变元真值指派下为真。输入 f-结构通过在顶层 sol 子结构中、以及问题编码中每个子句出现在 prob 下的所有位置，在该子句标识符底部附加值 true 来表示这一要求。f-结构 (41) 是 (39b) 加入这一额外信息后的细化。

#ex(41)[
  #align(center)[
    #fs(
      ("sol", fs(
        ([1#sub[c]], fs(("val", "true"))),
        ([2#sub[c]], fs(("val", "true"))),
        ([3#sub[c]], fs(("val", "true")))
      )),
      ("prob", fs(
        ([1#sub[p]], fs(
          ("+", fs(([1#sub[c]], fs(("val", "true"))))),
          ("−", fs(([2#sub[c]], fs(("val", "true"))), ([3#sub[c]], fs(("val", "true")))))
        )),
        ([2#sub[p]], fs(
          ("+", fs(([1#sub[c]], fs(("val", "true"))), ([3#sub[c]], fs(("val", "true"))))),
          ("−", fs(([2#sub[c]], fs(("val", "true")))))
        )),
        ([3#sub[p]], fs(
          ("+", fs(([1#sub[c]], fs(("val", "true"))), ([2#sub[c]], fs(("val", "true"))))),
          ("−", fs(([3#sub[c]], fs(("val", "true")))))
        ))
      ))
    )
  ]
]

在这一描绘中，虚线表示解中的子句标识符及其真值等同于它们在问题陈述子结构中的所有出现。

若把上面的单条 Var 展开规则替换为 (42) 中的备选规则，则 f-结构 (41) 被正确地指派给可满足的问题字符串 (39a)。

#ex(42)[
  #grid(columns: (auto, auto, 1fr), column-gutter: 0.55em, row-gutter: 0.42em, align: (left + top, left + top, left + top),
    [a.], [#box[$"Var" arrow.r p$]], [#grid(columns: (auto,), row-gutter: 0.22em,
      [S#sub[num] #h(0.4em) #box[$(arrow.t "b")=(arrow.b "b")$]],
      [#h(0.8em) #box[$(arrow.b "e")=(arrow.t "ve")$]],
      [\{ + #h(0.4em) S#sub[num] #h(0.4em) #box[$(arrow.t "ve +")=(arrow.b "b")$] #h(0.5em) #box[$(arrow.t "sol")=(arrow.b "b")$] #h(0.5em) #box[$(arrow.b "e val")="true"$]],
      [− #h(0.4em) S#sub[num] #h(0.4em) #box[$(arrow.t "ve −")=(arrow.b "b")$] #h(0.5em) #box[$(arrow.t "sol")=(arrow.b "b")$]],
      [\}#super[+]])],
    [b.], [#box[$"Var" arrow.r p$]], [#grid(columns: (auto,), row-gutter: 0.22em,
      [S#sub[num] #h(0.4em) #box[$(arrow.t "b")=(arrow.b "b")$]],
      [#h(0.8em) #box[$(arrow.b "e")=(arrow.t "ve")$]],
      [\{ + #h(0.4em) S#sub[num] #h(0.4em) #box[$(arrow.t "ve +")=(arrow.b "b")$] #h(0.5em) #box[$(arrow.t "sol")=(arrow.b "b")$]],
      [− #h(0.4em) S#sub[num] #h(0.4em) #box[$(arrow.t "ve −")=(arrow.b "b")$] #h(0.5em) #box[$(arrow.t "sol")=(arrow.b "b")$] #h(0.5em) #box[$(arrow.b "e val")="true"$]],
      [\}#super[+]])]
  )
]

两个版本中的 sol 标注都把全部子句标识符（无论肯定还是否定）提升到顶层。不同之处在于：(42a) 还把值 true 只附加到每条肯定子句链的底部，而 (42b) 把 true 只附加到每条否定子句的底部。因此，对每个变元，每次推导都在两个展开之间有一次选择，对应于对每个变元猜测一致的真值指派。

如果问题是可满足的，则每个子句都会在至少一个变元下被指派 true，该值将随子句标识符带入 sol 结构，并通过相等传播到该子句的所有其他（肯定或否定）出现。结果将是一个按 (41) 配置的 f-结构，而对应于问题子结构的字符串将成为该 f-结构的一个实现。

语法 #box[$G′$] 也会为表示不可满足问题的字符串推导带标注 c-结构和 f-结构，但其中每个 f-结构都会缺少至少一个子句所要求的真值。对于平凡不可满足问题 #box[$p_1 and not p_1$]，实现的输入 #box[$f$] 是 f-结构 (43a)，(43b) 是其对应字符串表达式。

#ex(43)[
  #grid(columns: (auto, 1fr), column-gutter: 0.6em, row-gutter: 0.4em, align: (left + horizon, left + horizon),
    [a.], [#align(center)[
      #fs(
        ("sol", fs(([1#sub[c]], fs(("val", "true"))), ([2#sub[c]], fs(("val", "true"))))),
        ("prob", fs(
          ([1#sub[p]], fs(
            ("+", fs(([1#sub[c]], fs(("val", "true"))))),
            ("−", fs(([2#sub[c]], fs(("val", "true")))))
          ))
        ))
      )
    ]],
    [b.], [#box[#text(font: ("Consolas", "Noto Sans SC"), size: 9.2pt)[p1 +1−2]]]
  )
]

只有一个变元时，备选 Var 展开规则之间只有一次选择，产生两条推导。把 true 指派给肯定文字产生 f-结构 (44a)，若选择否定文字则得到 (44b)。这两者都不能对 (43a) 的所有属性和值完备，因此字符串 (43b)（以及对应于问题子结构的任何其他字符串）不属于 #box[$"Gen"_(G′)(f)$]。

#ex(44)[
  #grid(columns: (1fr, 1fr), column-gutter: 0.8em, align: (center, center),
    [
      #text(size: 8.8pt)[a.]
      #fs(
        ("sol", fs(([1#sub[c]], fs(("val", "true"))), ([2#sub[c]], []))),
        ("prob", fs(
          ([1#sub[p]], fs(
            ("+", fs(([1#sub[c]], fs(("val", "true"))))),
            ("−", fs(([2#sub[c]], [])))
          ))
        ))
      )
    ],
    [
      #text(size: 8.8pt)[b.]
      #fs(
        ("sol", fs(([1#sub[c]], []), ([2#sub[c]], fs(("val", "true"))))),
        ("prob", fs(
          ([1#sub[p]], fs(
            ("+", fs(([1#sub[c]], []))),
            ("−", fs(([2#sub[c]], fs(("val", "true")))))
          ))
        ))
      )
    ]
  )
]

因此，只要把问题翻译成一个编码该问题以及所有子句为真这一要求的输入 f-结构，任何布尔可满足性问题都可以归约到简单 LFG 语法 #box[$G′$] 的实现问题。#box[$G′$] 的推导把字符串映射到该 f-结构，当且仅当该布尔问题可满足。与识别一样，实现是难处理的，因为必须与输入比较的 f-结构的推导数目关于问题规模（这里是其包含的变元数）是指数的。

#sec[#box[$k$]-有界 LFG 语法与可处理性]

这些关于任意语法的守恒、适当锚定推导的难处理性结果引出了一个问题：是否存在其他形式限制，能够保证计算上重要的识别和实现问题可以在多项式时间内求解。Seki et al. (1993) 最先确立了 LFG 语法的一个严格得多的子类与线性上下文无关重写系统（LCFRS）之间的联系；后者只能描写弱上下文敏感依存，并且其识别问题可处理（Kallmeyer 2010）。Seki 等人的有限复制语法允许带有 (45a) 中极为有限功能标注的规则，只要它们的所有推导也满足界定条件 (45b)。

#ex(45)[
  #grid(columns: (auto, 1fr), column-gutter: 0.45em, row-gutter: 0.34em, align: (left + horizon, left + horizon),
    [a.], [规则右侧的每个范畴至多可带一个形如 #box[$(arrow.t f)=arrow.b$] 的功能指派标注，以及任意多个仅形如 #box[$(arrow.t a)=v$] 的原子值指派。],
    [b.], [存在常数 #box[$k$]，使得任何推导中映射到同一 f-结构元素 #box[$f$] 的节点不超过 #box[$k$] 个。也就是说，对每个 #box[$f$] 有 #box[$|phi^(-1)(f)| <= k$]。#footnote[这一条件也可以用扩展中心词的表述来表达：对每个 c-结构节点 #box[$n$] 有 #box[$|phi^(-1) compose phi(n)| <= k$]。参数 #box[$k$] 也可以看作语言学概念“不连续度”（Chomsky 1953）的形式刻画。]]
  )
]

有限复制语法中的结构共享只能通过实例化的功能指派标注来实现。这种特定类型的结构共享有时称为“拉链”合一。也就是说，如果两个不同节点 #box[$n_1$] 和 #box[$n_2$] 在某个推导中映射到同一 f-结构，那么必定总存在一个支配这些节点的节点 #box[$hat(n)$]，使得从 #box[$hat(n)$] 到 #box[$n_1$] 和 #box[$n_2$] 的路径上的功能指派标注序列相同，即形成一个“拉链”。

界定条件 (45b) 限制了可通过结构共享产生的非局部依存数目，从而禁止产生大小超过常数 #box[$k$] 的拉链的 c-结构递归。事实上，Seki 等人已证明，对于满足记法限制 (45a) 但不满足界定条件 (45b) 的语法，识别问题是 NP 完全的。因此，即使在有限复制形式体系的严格记法限制下，界定条件对可处理的性能也是至关重要的。

带有这些有限标注的语法足以规定图 5 所描绘的那类推导。左边的推导由 (46a) 中的简单递归规则产生，右边的推导则由语法 (46b) 推导。

#ex(46)[
  #grid(columns: (auto, auto, 1fr), column-gutter: 0.55em, row-gutter: 0.42em, align: (left + top, left + top, left + top),
    [a.], [#box[$S arrow.r$]], [#grid(columns: (auto, auto), column-gutter: 1.2em, row-gutter: 0.22em, align: (left, left),
      [S], [S],
      [#box[$(arrow.t "l")=arrow.b$]], [#box[$(arrow.t "l")=arrow.b$]])],
    [], [#box[$S arrow.r$]], [#grid(columns: (auto, auto), column-gutter: 0.5em,
      [a], [#box[$(arrow.t "l")=\#$]])],
    [b.], [#box[$S arrow.r$]], [#grid(columns: (auto, auto, auto), column-gutter: 0.8em, row-gutter: 0.22em, align: (left, left, left),
      [A], [A], [A],
      [#box[$(arrow.t "l")=arrow.b$]], [#box[$(arrow.t "l")=arrow.b$]], [#box[$(arrow.t "l")=arrow.b$]])],
    [], [#box[$A arrow.r$]], [#grid(columns: (auto, auto), column-gutter: 0.8em, row-gutter: 0.22em,
      [A], [a],
      [#box[$(arrow.t "l")=arrow.b$]], [])],
    [], [#box[$A arrow.r$]], [#grid(columns: (auto, auto), column-gutter: 0.5em,
      [a], [#box[$(arrow.t "l")=\#$]])]
  )
]

这两个语法都满足有限复制记法限制 (45a)，并且两者的推导都有处在虚线所示拉链构型中共享结构的节点。但这些结构共享构型的差异对应于计算复杂度的差异。对于语法 (46a) 的所有推导，集合 #box[$phi^(-1)(f)$] 中的节点数关于这些节点的高度 #box[$H$] 是指数的，如图 5a 所示。相比之下，对于语法 (46b) 的所有推导，结构共享集合中的节点数受一个与其高度无关的常数（这里为 3）界定（图 5b）。语法 (46b) 满足有限有界性质 (45b)，而 (46a) 不满足；对于这类记法受限语法的所有推导，这是一个可判定性质。注意，在两个语法的推导中，字符串与 f-结构的大小都是相关的，因此它们并不由适当锚定条件加以区分。

#figblock(5, [深度平衡 c-结构中的拉链节点], [
  #grid(columns: (1fr, 1fr), column-gutter: 1.0em, align: (center, bottom))[
    #canvas(length: 1cm, {
      let nd(x, y, body, size: 6.8pt, fill: white) = {
        draw.circle((x, y), radius: 0.21, fill: fill, stroke: 0.45pt + luma(70))
        draw.content((x, y), text(size: size, body))
      }
      nd(1.5, 3.25, [S])
      nd(0.85, 2.55, [S])
      nd(2.15, 2.55, [a])
      nd(0.5, 1.85, [S])
      nd(1.2, 1.85, [a])
      nd(0.25, 1.15, [a])
      nd(0.8, 0.65, [a])
      draw.line((1.5, 3.05), (0.85, 2.75), stroke: 0.45pt)
      draw.line((1.5, 3.05), (2.15, 2.75), stroke: 0.45pt)
      draw.line((0.85, 2.35), (0.5, 2.05), stroke: 0.45pt)
      draw.line((0.85, 2.35), (1.2, 2.05), stroke: 0.45pt)
      draw.line((0.5, 1.65), (0.25, 1.35), stroke: 0.45pt)
      draw.line((0.5, 1.65), (0.8, 0.85), stroke: 0.45pt)
      draw.line((0.85, 2.55), (0.8, 0.65), stroke: (paint: luma(120), thickness: 0.45pt, dash: "dashed"))
      draw.content((1.5, 0.15), text(size: 7.4pt)[#box[$|phi^(-1)(f)| = 2^H$]])
      draw.content((1.5, -0.35), text(size: 7.4pt)[a. 语法 (46a) 的 c-结构])
    })
  ][
    #canvas(length: 1cm, {
      let nd(x, y, body, size: 6.8pt) = {
        draw.circle((x, y), radius: 0.21, fill: white, stroke: 0.45pt + luma(70))
        draw.content((x, y), text(size: size, body))
      }
      nd(1.7, 3.3, [S])
      nd(0.75, 2.45, [A])
      nd(1.7, 2.45, [A])
      nd(2.65, 2.45, [A])
      nd(0.75, 1.55, [A])
      nd(1.7, 1.55, [A])
      nd(2.65, 1.55, [A])
      nd(0.75, 0.7, [a])
      nd(1.7, 0.7, [a])
      nd(2.65, 0.7, [a])
      draw.line((1.7, 3.1), (0.75, 2.65), stroke: 0.45pt)
      draw.line((1.7, 3.1), (1.7, 2.65), stroke: 0.45pt)
      draw.line((1.7, 3.1), (2.65, 2.65), stroke: 0.45pt)
      for x in (0.75, 1.7, 2.65) {
        draw.line((x, 2.25), (x, 1.75), stroke: 0.45pt)
        draw.line((x, 1.35), (x, 0.9), stroke: 0.45pt)
      }
      draw.line((0.75, 0.7), (2.65, 0.7), stroke: (paint: luma(120), thickness: 0.45pt, dash: "dashed"))
      draw.content((1.7, 0.15), text(size: 7.4pt)[#box[$|phi^(-1)(f)| = 3$]])
      draw.content((1.7, -0.35), text(size: 7.4pt)[b. 语法 (46b) 的 c-结构])
    })
  ]
])

限制 (45a) 显然对语言描写来说过于严格。例如，这种记法不允许标记谓词功能域中中心词和协同中心词的平凡 #box[$arrow.t=arrow.b$] 标注、功能控制等式 #box[$(arrow.t "xcomp subj")=(arrow.t "obj")$] 以及所有其他关联不同节点 f-结构的方式。它还排除了编码一致要求的多属性值规定（如 #box[$(arrow.t "subj num")="sg"$]）以及对女儿节点特征值的任何直接规定（如 #box[$(arrow.b "case")="nom"$]）。

Wedekind & Kaplan (2020) 以 Seki et al. (1993) 的有限复制语法为起点，发展出一个更适合语言描写、但表达力同样受限的 LFG 语法子类。Wedekind 和 Kaplan 的 #box[$k$]-有界 LFG 语法允许 (47) 中更丰富的标注集合。

#ex(47)[
  #grid(columns: (auto, auto, 1fr), column-gutter: 0.8em, row-gutter: 0.34em, align: (left + horizon, left + horizon, left + horizon),
    [], [基本标注], [],
    [], [#box[$arrow.t=arrow.b$]], [（协同）中心词标识符],
    [], [#box[$(arrow.t f)=arrow.b$]], [功能指派],
    [], [#box[$(arrow.t \/ arrow.b a b c dots.c)=v$]], [一般原子值指派],
    [], [重入], [],
    [], [#box[$(arrow.t f)=(arrow.t h)$]], [局部话题链接],
    [], [#box[$(arrow.b g)=(arrow.t h)$]], [女儿—母亲控制],
    [], [#box[$(arrow.b g)=(arrow.b h)$]], [女儿共享],
    [], [#box[$(arrow.b g)=arrow.t$]], [提升],
    [], [#box[$(arrow.t f)=arrow.t$]], [母亲循环],
    [], [#box[$(arrow.b g)=arrow.b$]], [女儿循环],
    [], [#box[$(arrow.t f g)=(arrow.t h)$]], [功能控制]
  )
]

这一扩充集合中的标注包括自然语言语法中常用的那些，并且与功能局部性原则（Kaplan & Bresnan 1982）等理论约定相容。在 #box[$k$]-有界语法中，这些更灵活的标注伴随着额外条件，同样限制可通过结构共享产生的非局部依存数目。因此，#box[$k$]-有界 LFG 语法享有 Seki 等人所确认的相同数学与计算性质：它们只刻画识别可处理的弱上下文敏感语言。#box[$k$]-有界语法 #box[$G$] 必须满足的额外条件列于 (48)。

#ex(48)[
  #grid(columns: (auto, 1fr), column-gutter: 0.45em, row-gutter: 0.32em, align: (left + horizon, left + horizon),
    [a.], [每个右侧范畴至多带一个功能指派 #box[$(arrow.t f)=arrow.b$]，并且（协同）中心词标识符 #box[$arrow.t=arrow.b$] 与功能指派总是呈互补分布（以把中心词与其补足语的性质分开）。],
    [b.], [#box[$G$] 的功能域（映射到同一 f-结构的 #box[$arrow.t=arrow.b$] 标注节点集合）受依赖语法的常数 #box[$h$] 界定（因此 #box[$G$] 可以转换为一个不含 #box[$arrow.t=arrow.b$] 标注的等价语法 #box[$G^(backslash arrow.t=arrow.b)$]）。],
    [c.], [从 #box[$G^(backslash arrow.t=arrow.b)$] 中移除所有重入后形成的语法的推导受依赖语法的常数 #box[$k$] 界定，如 (45b) 所示。（Wedekind & Kaplan (2020) 把 #box[$G$] 的这个部分称为无重入内核。）],
    [d.], [重入是非构造性的。]
  )
]

非构造性是广覆盖 LFG 语法中推导的一个隐含性质，LFG 文献中曾提到（但没有很好形式化）它是功能不确定性和路外约束的要求（Crouch et al. 2011, Zaenen & Kaplan 1995）（Dalrymple et al. 1995: 133）。如果语法的重入不能把从 c-结构节点到 f-结构单元的 #box[$phi$] 映射扩展到简单功能指派（有限复制语法中形成拉链的标注）所建立的对应之外，则这些重入是非构造性的。

构造性重入与非构造性重入的差别见图 6。在左侧，重入是构造性的，因为它们导致节点 #box[$n_2$] 和 #box[$n_5$] 映射到同一个 f-结构元素。如果重入是非构造性的，如右侧推导所示，它们不会引入仅由功能指派无法推出的节点到 f-结构的映射，因此不会影响功能指派在 #box[$phi^(-1)$] 节点类上建立的界。非构造性重入只传播语法附加到单个节点上的有限原子值信息，而不传播可能递归地与整棵子树相关联的不受调控的信息量。

#figblock(6, [构造性重入与非构造性重入。], [
  #grid(columns: (1fr, 1fr), column-gutter: 1.2em, align: (center, center))[
    #canvas(length: 1cm, {
      let cat(x, y, body, ann, size: 7.2pt) = {
        draw.content((x, y), text(size: size, body))
        if ann != none { draw.content((x, y - 0.32), text(size: 6.4pt, ann)) }
      }
      cat(1.5, 2.75, [S#sub[n1]], none)
      cat(0.55, 1.95, [NP#sub[n2]], [#box[$(arrow.t "obj")=arrow.b$]])
      cat(2.35, 1.95, [VP#sub[n3]], [#box[$(arrow.t "obj")=(arrow.b "subj")$]])
      cat(2.35, 1.1, [VP#sub[n4]], [#box[$(arrow.t "subj")=(arrow.b "subj")$]])
      cat(2.35, 0.25, [X#sub[n5]], [#box[$(arrow.t "subj")=arrow.b$]])
      draw.line((1.5, 2.55), (0.55, 2.18), stroke: 0.45pt)
      draw.line((1.5, 2.55), (2.35, 2.18), stroke: 0.45pt)
      draw.line((2.35, 1.45), (2.35, 1.3), stroke: 0.45pt)
      draw.line((2.35, 0.6), (2.35, 0.45), stroke: 0.45pt)
      draw.line((0.25, 1.55), (0.85, 1.55), stroke: 0.45pt)
      draw.line((0.25, 1.25), (0.85, 1.55), stroke: 0.45pt)
      draw.line((0.25, 1.25), (0.85, 1.25), stroke: 0.45pt)
      draw.line((2.05, 0.0), (2.65, 0.0), stroke: 0.45pt)
      draw.line((2.05, -0.3), (2.65, 0.0), stroke: 0.45pt)
      draw.line((2.05, -0.3), (2.65, -0.3), stroke: 0.45pt)
      draw.content((1.5, -0.9), text(size: 7.6pt)[构造性])
      draw.content((1.5, -1.35), text(size: 7.4pt)[#box[$phi(n_2)=phi(n_5)$]])
    })
  ][
    #canvas(length: 1cm, {
      let cat(x, y, body, ann, size: 7.2pt) = {
        draw.content((x, y), text(size: size, body))
        if ann != none { draw.content((x, y - 0.32), text(size: 6.4pt, ann)) }
      }
      cat(1.5, 2.75, [S#sub[n1]], none)
      cat(0.55, 1.95, [NP#sub[n2]], [#box[$(arrow.t "obj")=arrow.b$]])
      cat(2.35, 1.95, [VP#sub[n3]], [#box[$(arrow.t "obj")=(arrow.b "subj")$]])
      cat(2.35, 1.1, [VP#sub[n4]], [#box[$(arrow.t "subj")=(arrow.b "subj")$]])
      cat(2.35, 0.25, [X#sub[n5]], [#box[$(arrow.t "subj agr")=v$]])
      draw.line((1.5, 2.55), (0.55, 2.18), stroke: 0.45pt)
      draw.line((1.5, 2.55), (2.35, 2.18), stroke: 0.45pt)
      draw.line((2.35, 1.45), (2.35, 1.3), stroke: 0.45pt)
      draw.line((2.35, 0.6), (2.35, 0.45), stroke: 0.45pt)
      draw.line((0.25, 1.55), (0.85, 1.55), stroke: 0.45pt)
      draw.line((0.25, 1.25), (0.85, 1.55), stroke: 0.45pt)
      draw.line((0.25, 1.25), (0.85, 1.25), stroke: 0.45pt)
      draw.line((2.05, 0.0), (2.65, 0.0), stroke: 0.45pt)
      draw.line((2.05, -0.3), (2.65, 0.0), stroke: 0.45pt)
      draw.line((2.05, -0.3), (2.65, -0.3), stroke: 0.45pt)
      draw.content((1.5, -0.9), text(size: 7.6pt)[非构造性])
      draw.content((1.5, -1.35), text(size: 7.4pt)[#box[$(phi(n_2) "obj agr")=v$]])
    })
  ]
])

Wedekind & Kaplan (2020) 已证明，如果语法的 #box[$phi^(-1)$] 节点类是 #box[$k$]-有界的，并且任何双属性功能控制标注都可以归约为更短的标注（例如当与 #box[$(arrow.t "xcomp")=arrow.b$] 合取时，把 #box[$(arrow.t "xcomp subj")=(arrow.t "obj")$] 缩短为 #box[$(arrow.b "subj")=(arrow.t "obj")$]），那么非构造性条件 (48d) 是可判定的。虽然在一般情况下，每个功能控制标注是否都可缩短是不可判定的（见附录 A 中的例 (52c)），但在满足连贯性条件要求的推导中，它们总是可以归约为女儿—母亲控制。Wedekind & Kaplan (2020) 对非构造性、这一连贯性的预期后果以及其他技术要求给出了形式规定，这些条件足以判定任意 LFG 语法是否属于 #box[$k$]-有界子类，从而只描写弱上下文敏感语言。

Wedekind & Kaplan (2020) 还证明，对于任何满足 (47) 和 (48) 所定义性质的 LFG 语法 #box[$G$]，都存在一个线性上下文无关重写系统，它接受且仅接受 #box[$L(G)$] 中的字符串，并允许恢复 #box[$G$] 指派给每个这样的字符串的 f-结构。因此，LCFRS 识别的可处理性对 #box[$k$]-有界 LFG 语法确立了一点：单个输入字符串的识别可以在关于其长度的多项式时间内完成。这里我们勾勒一个完全在 LFG 形式体系内部表述的更简单演示。它基于 Lang (1994) 等人为上下文无关语法的识别问题所发展的一条论证路线。

在这种上下文无关识别方法中，解分为两个阶段。给定输入字符串 #box[$s$] 和含 #box[$|G|$] 条规则的任意上下文无关语法 #box[$G$]，第一步是把 #box[$G$] 特化为上下文无关语法 #box[$G_s$]，使得 #box[$s in L(G)$] 当且仅当 #box[$L(G_s) != emptyset$]。第二步则是判定语言 #box[$L(G_s)$] 是否为空。在上下文无关情形中，把 #box[$G$] 特化到 #box[$s$] 的过程以及所得语法的大小都关于输入长度是多项式的，并且对上下文无关语法，空性问题受语法规模的多项式界定。由此（在众多其他论证中）可推出上下文无关识别受 #box[$|s|$] 的多项式界定。

这一两阶段策略直接适用于 LFG 识别。把任意 LFG 语法 #box[$G$] 特化到给定输入 #box[$s$]，可以从若干上下文无关剖析算法所提供的图表数据结构中提取；这些算法经修改以跟踪匹配 c-结构范畴的标注（等价地，直接对如上面 (6) 那样的左侧带标注规则运行）。这是一个多项式过程，得到一个带标注 LFG 语法 #box[$G_s$]，其大小也关于 #box[$|s|$] 是多项式的，并且它指派给 #box[$s$] 的恰好是 #box[$G$] 指派给 #box[$s$] 的所有 f-结构。特别地，#box[$"Par"_G (s) = emptyset$] 当且仅当 #box[$"Par"_(G_s)(s) = emptyset$]，而这等价于问 #box[$L(G_s) = emptyset$] 是否成立。

我们上面注意到，即使只考虑适当锚定推导，任意 LFG 语法的空性问题仍然不可判定。然而，若 #box[$G$] 属于 #box[$k$]-有界语法子类，则 #box[$G_s$] 也属于，而任意 #box[$k$]-有界语法的空性问题不仅可判定，而且最坏情形复杂度关于语法规模是多项式的。附录 B 概述了该性质的证明。因此，依照上下文无关的论证，对于任意输入字符串 #box[$s$] 和 #box[$k$]-有界 LFG 语法 #box[$G$]，可以在关于 #box[$|s|$] 的多项式时间内判定 #box[$s in L(G)$] 是否成立。

Wedekind & Kaplan (2012) 应用类似的两阶段策略，证明了对于任意 LFG 语法 #box[$G$] 和任意无环输入 f-结构 #box[$f$]，实现问题是可判定的（另见 Kaplan & Wedekind (2000)）。他们把 #box[$G$] 特化为语法 #box[$G_f$]，使得字符串集合 #box[$"Gen"_G (f) = emptyset$] 当且仅当 #box[$L(G_f) = emptyset$]。语法 #box[$G_f$] 是上下文无关的，因此其空性可判定。在一般情况下，特化阶段不可处理，且所得的 #box[$G_f$] 可能比 #box[$G$] 指数级增大。然而，若 #box[$G$] 是 #box[$k$]-有界的，则对任何 #box[$f$]（甚至循环的 #box[$f$]），所有 LFG 推导的一致性和完整性都可以用 #box[$G$] 的范畴与规则的一个无标注多项式扩张来模拟。

因此，#box[$k$]-有界语法的识别和实现问题可以在多项式时间内求解：对任意输入，都可以判定集合 #box[$"Par"_G (s)$] 和 #box[$"Gen"_G (f)$] 是否为空。但 #box[$k$]-有界限制不足以保证这些集合只含有限多个元素。例如，如果 #box[$G$] 允许在不在 #box[$phi$] 投射域中的节点所在子树里出现无限多个形态标记，那么上下文无关语法 #box[$G_f$] 可以描述一个含任意长字符串的语言。而如果语法允许堆叠递归子推导，给定字符串的 f-结构也可以任意大。如果从 #box[$G_f$] 中移除无用规则，并且如附录 B 所述在语法 #box[$G_s^*$] 中携带标注，那么上下文无关语法的生成算法可以用来逐个枚举 #box[$"Gen"_G (f)$] 和 #box[$"Par"_G (s)$] 的元素，每个元素在线性时间内完成。但显然面对无限歧义时，生成和剖析的枚举将永不终止。即使识别和实现的空性检验有可处理的解，#box[$k$]-有界语法的推导按 (25) 的意义也不一定是守恒的。

适当锚定/守恒与 #box[$k$]-有界限制针对的是不同来源的数学与计算复杂度。适当锚定限制一个栈中递归子推导的高度，但对单个推导中栈的数目不施加约束。#box[$k$]-有界限制限制不连续度，但对字符串与 f-结构大小的关系不作任何说明。两类约束的结合提供了守恒的、有限歧义的推导，并具有可处理的识别与实现。我们上面已提示，守恒是自然交流的一个可信的前理论性质；我们也论证过，#box[$k$]-有界的信息流模式与其他语言学原则相容（Kaplan & Wedekind 2019, Wedekind & Kaplan 2020）。#box[$k$]-有界限制 (47–48) 与适当锚定条件 (29) 是节制基本 LFG 形式体系过度的数学与计算能力的两种不同方式，同时以不同方式保留其适用于语言描写的特性。

#sec[总结]

词汇功能语法装备了一个简单的架构，它把不同类型的结构之间的逐段对应形式化：成分结构的短语结构树与功能结构的属性—值矩阵。我们已表明，可以借助该形式体系最原始的标注直接生成任意上下文无关语法字符串的 f-结构编码。由此容易证明识别/剖析、实现/生成以及其他数学与计算问题都是不可判定的。

这种过度能力的一个来源（至少对识别和实现问题而言）是：不受限制的语法可能不在输入字符串大小与相应 f-结构大小之间建立系统性关系。这与守恒原则 (22) 不一致；我们提出该原则是语言作为交流媒介的一个前理论性质：在字符串与其 f-结构之间双向映射的推导机制不会任意增加或减少信息量。如果从考量中排除非守恒推导，那么与特定输入相关的问题（包括识别/剖析和实现/生成）就变得可判定。

带标注 c-结构是 LFG 形式体系的生成成分，并充当字符串与 f-结构之间的中介。因此，我们提出了一个关于递归 c-结构子推导的条件，确保字符串与 f-结构处于守恒关系之中。一个推导是适当锚定的，如果每个递归子推导都在字符串和 f-结构的元素中锚定，并且同一栈中的递归子推导不共享相同锚点。对剖析而言，这一条件改进了原先对带有非分支支配链推导的禁止，同时也适用于生成问题。

适当锚定条件强到足以确保可判定性，但我们证明它还不够强以保证可处理性。识别和实现的可处理性是 #box[$k$]-有界 LFG 语法及推导在计算上的重要性质。这些语法属于弱上下文敏感语法类，尽管其推导不一定是守恒的。同时满足适当锚定与 #box[$k$]-有界性条件的 LFG 语法及推导子类具有吸引人的数学与计算性质，并可能成为自然语言句法形式理论的更好基础。

#sec[附录 A：其他不可判定问题]

在第 4 节中，我们使用任意乔姆斯基范式上下文无关语法的下降属性链字符串编码 (17) 证明了实现问题的不可判定性。这里我们应用同一编码来证明若干更具体的性质对于不受限制的 LFG 语法也是不可判定的。起始规则 (49) 沿用前面 (19) 中给出的模式。它把 #box[$S_1$] 和 #box[$S_2$] 子串的末端分别表示为 #box[$E_1$] 和 #box[$E_2$]，并包含一个占位符 #box[$P$]，用于语法片段，我们将用它编码其他判定问题。如前所述，属性链字符串编码中没有原子值，因此没有原子值冲突，推导集合只能通过 #box[$P$] 中具体说明的性质来筛选。

#ex(49)[
  #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.34em, align: (left + top, left + top, left + top, left + top, left + top),
    [S], [$arrow.r$], [S1], [S2], [#box[$P$]],
    [], [], [#box[$(arrow.t "l")=arrow.b$]], [#box[$(arrow.t "r")=arrow.b$]], [],
    [], [], [#box[$(arrow.b "b")=(arrow.t "b")$]], [#box[$(arrow.b "b")=(arrow.t "b")$]], [],
    [], [], [#box[$(arrow.b "e")=(arrow.t "e1")$]], [#box[$(arrow.b "e")=(arrow.t "e2")$]], []
  )
]

如果 #box[$P$] 的任何实现都表达某个仅在 #box[$F(G)$] 含有 E1 和 E2 值相等的 f-结构时才满足的性质，那么该性质必定不可判定。

作为第一个例子，(50) 中 \# 终结符上的备选标注表明：最小模型是否满足两个 f-结构单元之间的定义性或约束性等式，是不可判定的。

#ex(50)[
  #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.34em, align: (left + top, left + top, left + top, left + top, left + top),
    [S], [$arrow.r$], [S1], [S2], [\#],
    [], [], [#box[$(arrow.t "l")=arrow.b$]], [#box[$(arrow.t "r")=arrow.b$]], [#box[$\{ (arrow.t "e1")=(arrow.t "e2")$]],
    [], [], [#box[$(arrow.b "b")=(arrow.t "b")$]], [#box[$(arrow.b "b")=(arrow.t "b")$]], [#box[$(arrow.t "e1")=c (arrow.t "e2")$]],
    [], [], [#box[$(arrow.b "e")=(arrow.t "e1")$]], [#box[$(arrow.b "e")=(arrow.t "e2")$]], [#box[$(arrow.t "e1") != (arrow.t "e2") \}$]]
  )
]

(51) 中 X 和 Y 上的功能指派表明：一般地，是否存在节点被 #box[$phi$] 映射到同一 f-结构的推导，是不可判定的。

#ex(51)[
  #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.34em, align: (left + top, left + top, left + top, left + top, left + top),
    [S], [$arrow.r$], [S1], [S2], [X],
    [], [], [#box[$(arrow.t "l")=arrow.b$]], [#box[$(arrow.t "r")=arrow.b$]], [#box[$(arrow.t "e1")=arrow.b$]],
    [], [], [#box[$(arrow.b "b")=(arrow.t "b")$]], [#box[$(arrow.b "b")=(arrow.t "b")$]], [#box[$(arrow.t "e1")=(arrow.t "e2")$]],
    [], [], [#box[$(arrow.b "e")=(arrow.t "e1")$]], [#box[$(arrow.b "e")=(arrow.t "e2")$]], [Y],
    [], [], [], [], [#box[$(arrow.t "e2")=arrow.b$]]
  )
]

由此可推出，任何其他依赖于节点映射到同一 f-结构的性质也是不可判定的。

这样，用规则 (52a) 展开非终结符 X 和 Y，就表明存在性约束或原子值之间约束的可满足性不可判定；作为结果，完整性（Completeness）和连贯性（Coherence）也不可判定。(52b) 中的标注表明，任意 LFG 语法是否产生循环 f-结构不可判定；(52c) 则表明，功能控制标注不能可判定地归约为功能指派与女儿—母亲控制的组合。

#ex(52)[
  #grid(columns: (auto, auto, 1fr), column-gutter: 0.55em, row-gutter: 0.38em, align: (left + top, left + top, left + top),
    [a.], [#box[$X arrow.r x$]], [#box[$(arrow.t f)=v$]],
    [], [#box[$Y arrow.r y$]], [#box[$\{ (arrow.t f), not (arrow.t f), (arrow.t f)=c v, (arrow.t f) != v \}$]],
    [b.], [#box[$X arrow.r x$]], [#box[$(arrow.t "f g")=(arrow.t h)$]],
    [], [#box[$Y arrow.r y$]], [#box[$(arrow.t f)=(arrow.t h)$]],
    [c.], [#box[$X arrow.r x$]], [#box[$(arrow.t "f g")=(arrow.t h)$]],
    [], [#box[$Y arrow.r y$]], [#box[$(arrow.t f)=arrow.b$]]
  )
]

#sec[附录 B：#box[$k$]-有界 LFG 语法的空性]

这里我们概述如下证明：任意 #box[$k$]-有界 LFG 语法 #box[$G$] 的空性问题的复杂度关于 #box[$|G|$]（其规则集大小）是多项式的。论证利用 (53) 中列出的三个语法变换。每个变换都可以在多项式时间内完成（如下所述），并且每个都保证 #box[$G$] 与变换后的语法 #box[$G′$] 共同为空，即推导集合 #box[$Delta_G = emptyset$] 当且仅当 #box[$Delta_(G′) = emptyset$]。

#ex(53)[
  #grid(columns: (auto, 1fr), column-gutter: 0.45em, row-gutter: 0.32em, align: (left + horizon, left + horizon),
    [a.], [#box[$arrow.t=arrow.b$] 去除：对任意 #box[$k$]-有界 LFG 语法 #box[$G$]，存在一个共同为空的无 #box[$arrow.t=arrow.b$] 的 #box[$k$]-有界语法 #box[$G^(backslash arrow.t=arrow.b)$]。],
    [b.], [拉链去除：对任意无 #box[$arrow.t=arrow.b$] 的 #box[$k$]-有界 LFG 语法 #box[$G$]，存在一个共同为空的 1-有界（无拉链）LFG 语法 #box[$G_z$]。#footnote[与许多用于其他形式语言性质证明的变换不同，拉链去除并不保持语言 #box[$L(G)$]：语法 #box[$G$] 与 #box[$G′$] 一般不是弱等价的。]],
    [c.], [标注去除：对任意 1-有界 LFG 语法 #box[$G$]，存在一个共同为空的无线标注语法 #box[$G_a$]，且 #box[$G_a$] 是上下文无关的。]
  )
]

把这三个变换依次应用于任意 #box[$k$]-有界 LFG 语法 #box[$G$]，得到一个共同为空的上下文无关语法 #box[$G^* = G^(backslash arrow.t=arrow.b, z, a)$]，其大小 #box[$|G^*|$] 是 #box[$|G|$] 的多项式函数。字符串集合 #box[$L(G) = emptyset$] 当且仅当上下文无关语言 #box[$L(G^*) = emptyset$]，而这可以由著名的上下文无关语法空性算法判定，该算法关于语法规模是多项式的。

对于 (53a)，任意 #box[$k$]-有界语法 #box[$G$] 中的 #box[$arrow.t=arrow.b$] 标注可通过以下方式消除：把某条规则中每个带 #box[$arrow.t=arrow.b$] 标注的范畴替换为展开该范畴的每条规则的右侧。设 #box[$R$] 是包含 #box[$G$] 的规则并对约定 (54) 封闭的最小集合。在这个模板中，#box[$delta$]、#box[$theta$] 和 #box[$psi$] 是带标注范畴串，#box[$alpha$] 可以是一组把 #box[$arrow.t$] 替换为 #box[$arrow.b$] 的标注。

#ex(54)[
  若 #box[$R$] 包含形如
  #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.3em, align: (left + top, left + top, left + top, left + top, left + top),
    [A], [$arrow.r$], [#box[$delta$]], [B], [#box[$alpha$]],
    [], [], [], [#box[$arrow.t$]], [#box[$theta$]]
  )
  的规则，以及
  #grid(columns: (auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.3em,
    [B], [$arrow.r$], [#box[$psi$]]
  )
  那么 #box[$R$] 还包含规则
  #grid(columns: (auto, auto, auto, auto, auto), column-gutter: 0.55em, row-gutter: 0.3em, align: (left + top, left + top, left + top, left + top, left + top),
    [A], [$arrow.r$], [#box[$delta psi$]], [], [#box[$alpha$]],
    [], [], [], [], [#box[$theta$]]
  )
]

无 #box[$arrow.t=arrow.b$] 的语法 #box[$G^(backslash arrow.t=arrow.b)$] 通过从 #box[$R$] 中移除任何带 #box[$arrow.t=arrow.b$] 标注的规则来构造。注意，替换序列的长度绝不会超过功能域中节点数的限制，即条件 (48b) 的参数 #box[$h$]。因此，语法的增长受 #box[$|G|$] 的多项式界定。此外，所得语法 #box[$G^(backslash arrow.t=arrow.b)$] 接受且仅接受与 #box[$G$] 相同的字符串，并给它们指派相同的 f-结构，尽管其 c-结构不那么深。

对于 (53b)，无拉链的 1-有界语法的规则由无 #box[$arrow.t=arrow.b$] 的 #box[$k$]-有界语法 #box[$G$] 的最多 #box[$k$] 条规则的集合创建。拉链女儿（具有相同功能指派的右侧范畴出现）被替换为单个新女儿；该新女儿的标签是拉链女儿标签的连接（用 #box[$dot$] 记法），并标注以拉链女儿标注的并集。现在设 #box[$R$] 是包含无 #box[$arrow.t=arrow.b$] 语法 #box[$G$] 的规则并对下列操作封闭的最小集合：

#ex(55)[
  #grid(columns: (auto, 1fr), column-gutter: 0.45em, row-gutter: 0.34em, align: (left + horizon, left + horizon),
    [a.], [若 #box[$A_1 arrow.r delta_1, dots.c, A_j arrow.r delta_j$]（#box[$1 <= j <= k$]）是 #box[$R$] 中的规则，则 #box[$R$] 还包含规则 #box[$A_1 dot.c A_j arrow.r delta_1 dots.c delta_j$]。],
    [b.], [若 #box[$R$] 包含形如 #box[$A arrow.r delta ~ B_1 ~ (arrow.t f)=arrow.b ~ alpha_1 ~ theta ~ B_2 ~ (arrow.t f)=arrow.b ~ alpha_2 ~ psi$] 的规则，则 #box[$R$] 还包含规则 #box[$A arrow.r B_1 dot B_2 ~ (arrow.t f)=arrow.b ~ alpha_1 alpha_2 ~ delta theta psi$]。]
  )
]

然后从 #box[$R$] 中移除任何对同一功能有多个指派或带有局部不可满足标注的规则，即创建无拉链语法 #box[$G_z$]。带有 #box[$n$] 个女儿的规则的局部（规则内）可满足性，通过把所有元变量实例化为不同常数 #box[$b_0, b_1, ..., b_n$]（代表一个假定的母亲节点及其女儿）来检验。#box[$b_0$] 在所有标注中替换 #box[$arrow.t$]，#box[$b_i$] 替换第 #box[$i$] 个女儿标注中的 #box[$arrow.b$]。这样产生的局部 f-描写随后用标准演绎闭包技术求解。

无拉链语法 #box[$G_z$] 的大小关于 #box[$k$] 是指数的，但关于 #box[$|G|$] 是多项式的，因为需要考虑的规则组合至多有 #box[$|G|^k$] 个。对于 #box[$G$] 中某个字符串 #box[$s$] 的每条带有某个特定语法功能不连续子树的推导，都存在 #box[$G_z$] 中的一条相应推导，它把同一 f-结构指派给字符串 #box[$s_z$]。两个字符串包含相同的词但不一定顺序相同：词经过置换，使得 #box[$s$] 的不连续子树的词在 #box[$s_z$] 中连续。

标注去除变换 (53c) 基于如下事实：在 1-有界语法中，原子值只能在单个子树内的母亲与女儿之间传播。这是因为根据定义，不存在位于不同子树中的节点 #box[$n$] 和 #box[$n′$] 满足 #box[$phi(n)=phi(n′)$]。姐妹子树中的原子值可以对某个特定特征取不同值，但这只有在相对于共同母亲的标注链把它们联系起来时，才会导致整体 f-描写不可满足。1-有界 LFG 推导中由范畴携带的原子值标注链，可以在相应的无标注推导中通过一组细化的 c-结构范畴来模拟。无标注推导是上下文无关的，并且当且仅当该 1-有界 LFG 推导的 f-描写不可满足时失败。

(56) 中的无 #box[$arrow.t=arrow.b$]、无拉链规则为句子 He walks 提供推导 (57a)。

#ex(56)[
  #grid(columns: (auto, auto, 1fr), column-gutter: 0.55em, row-gutter: 0.38em, align: (left + top, left + top, left + top),
    [S], [$arrow.r$], [#grid(columns: (auto, auto), column-gutter: 1.2em, row-gutter: 0.22em, align: (left, left),
      [NP], [walks],
      [#box[$(arrow.t "subj")=arrow.b$]], [#box[$(arrow.t "pred")="‘walk〈subj〉’"$]],
      [#box[$(arrow.b "case")="nom"$]], [#box[$(arrow.t "tense")="pres"$]],
      [], [#box[$(arrow.t "subj num")="sg"$]])],
    [NP], [$arrow.r$], [#grid(columns: (auto,), row-gutter: 0.22em,
      [he],
      [#box[$(arrow.t "pred")="‘pro’"$]],
      [#box[$(arrow.t "gend")=m$]],
      [#box[$(arrow.t "num")="sg"$]],
      [#box[$(arrow.t "case")="nom"$]])]
  )
]

#ex(57)[
  #block(width: 100%, breakable: false)[
    #text(size: 8.6pt)[a.]
    #ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 1.1, (
      [S#sub[#text(size: 7pt)[root]]],
      ([NP#sub[#text(size: 7pt)[n1]]], [he#sub[#text(size: 7pt)[n3]]]),
      [walks#sub[#text(size: 7pt)[n2]]]
    )))
    #v(0.8em)
    #block(width: 100%)[#align(center)[#fs(
      ("subj", $n_1$),
      ("pred", "‘walk〈subj〉’"),
      ("tense", "pres")
    )]]
    #v(0.5em)
    #text(size: 8.6pt)[b.]
    #ctreebox(above: 0.1em, below: 0.1em, ctree(spread: 1.35, (
      [S′ #linebreak() #text(size: 6.6pt)[#box[$emptyset$]]],
      ([S #linebreak() #text(size: 6.6pt)[#box[$(∗"pred")="‘walk〈subj〉’"$]] #linebreak() #text(size: 6.6pt)[#box[$(∗"tense")="pres"$]]],
        ([NP #linebreak() #text(size: 6.6pt)[#box[$(∗"pred")="‘pro’"$]] #linebreak() #text(size: 6.6pt)[#box[$(∗"gend")=m$]] #linebreak() #text(size: 6.6pt)[#box[$(∗"num")="sg"$]] #linebreak() #text(size: 6.6pt)[#box[$(∗"case")="nom"$]]],
          [he #linebreak() #text(size: 6.6pt)[#box[$emptyset$]]]),
        [walks #linebreak() #text(size: 6.6pt)[#box[$emptyset$]]])
    )))
  ]
]

从新范畴 S′ 出发，树 (57b) 是由 (58) 中经范畴细化、无标注的规则提供的上下文无关推导。

#ex(58)[
  #grid(columns: (auto,), row-gutter: 0.55em, align: left,
    [S′ #text(size: 7.4pt)[#box[$emptyset$]] #h(0.5em) → #h(0.5em) S #linebreak() #text(size: 7.4pt)[#box[$(∗"pred")="‘walk〈subj〉’"$] #linebreak() #box[$(∗"tense")="pres"$]]],
    [S #h(0.5em) → #h(0.5em) NP #h(0.35em) walks #linebreak() #text(size: 7.4pt)[#box[$(∗"pred")="‘walk〈subj〉’"$] #linebreak() #box[$(∗"tense")="pres"$]] #linebreak() #text(size: 7.4pt)[#box[$(∗"pred")="‘pro’"$] #linebreak() #box[$(∗"gend")=m$] #linebreak() #box[$(∗"num")="sg"$] #linebreak() #box[$(∗"case")="nom"$]]],
    [NP #h(0.5em) → #h(0.5em) he #linebreak() #text(size: 7.4pt)[#box[$(∗"pred")="‘pro’"$] #linebreak() #box[$(∗"gend")=m$] #linebreak() #box[$(∗"num")="sg"$] #linebreak() #box[$(∗"case")="nom"$]]]
  )
]

注意，字符串 Him walks 的 c-结构推导会具有不可满足的 f-描写。相应的范畴不匹配排除了使用细化范畴的推导。

对于任意 1-有界语法 #box[$G$]，共同为空的无标注语法 #box[$G_a$] 产生的推导树，其节点标有这种形式的细化范畴。细化范畴是一个对 #box[$c:m$]，由 #box[$G$] 的一个 c-结构范畴标签 #box[$c$] 以及一个由原子值特征指定符 #box[$(∗ p q r dots.c)=v$] 构成的细化矩阵 #box[$m$] 组成。如所例示，特征指定符在 #box[$G_a$] 推导中模拟相应 #box[$G$] 推导的 f-描写中原子值之间可能的互动。重要的是，Wedekind & Kaplan (2020) 证明，一个有限指定符集合就足以模拟所有可能的原子值互动。这些指定符所含 #box[$G$] 的属性不超过 #box[$cal(L)$] 个，其中 #box[$cal(L)$] 是 #box[$G$] 中最长原子值指派里的属性数。

设 #box[$N$] 是细化范畴的最小集合，#box[$R$] 是细化规则（带细化范畴标签的规则）的最小集合，它们对以下条件封闭（更多技术细节见 Wedekind & Kaplan 2020）。

#ex(59)[
  #grid(columns: (auto, 1fr), column-gutter: 0.45em, row-gutter: 0.34em, align: (left + horizon, left + horizon),
    [a.], [若 S 是 #box[$G$] 的起始符号，且 #box[$S′$] 是不同于其他 #box[$G$] 范畴的范畴，则 #box[$N$] 包含 #box[$S:emptyset$] 和 #box[$S′:emptyset$]，且 #box[$R$] 包含 #box[$S′:emptyset arrow.r S:emptyset$]。],
    [b.], [若 #box[$"term"$] 是 #box[$G$] 的终结符号，则 #box[$N$] 包含 #box[$"term":emptyset$]。],
    [c.], [若 #box[$r$] 是 #box[$G$] 的规则 #box[$A_0 arrow.r A_1^(alpha_1) dots.c A_n^(alpha_n)$] 用 #box[$N$] 中的细化范畴序列 #box[$A_0:m_0, dots.c, A_n:m_n$] 得到的细化，则 #box[$R$] 包含 #box[$r$]，且 #box[$N$] 包含 #box[$r$] 的细化范畴。]
  )
]

#box[$G$] 的规则 #box[$A_0 arrow.r A_1^(alpha_1) dots.c A_n^(alpha_n)$] 用细化范畴序列 #box[$A_0:m_0, dots.c, A_n:m_n$] 的细化，是通过用不同母亲—女儿常数 #box[$b_0, b_1, dots.c, b_n$]（如上）实例化 #box[$arrow.t$] 与 #box[$arrow.b$] 元变量，同时在局部 f-描写中纳入由特征指定符矩阵实例化得到的原子值等式来产生的。附加等式是把每个 #box[$m_i$] 中的所有星号替换为 #box[$b_i$] 而创建的。如果这个增广的 f-描写可满足，就构造一条细化规则 #box[$r$]。原 #box[$G$] 规则中的每个范畴 #box[$A_i$]（包括母亲范畴）都被替换为细化范畴 #box[$A_i:m′_i$]，其中 #box[$m′_i$] 的特征指定符是把每个长度为限的原子值等式 #box[$(b_i p q r dots.c)=v$]（由 f-描写蕴含）中的 #box[$b_i$] 替换为 #box[$*$] 而形成的。新细化的范畴被加入 #box[$N$]。

然后按如下方式构造无标注语法 #box[$G_a$]。#box[$S′:emptyset$] 是其起始范畴；其终结符范畴对 #box[$G$] 的每个终结符 #box[$"term"$] 形如 #box[$"term":emptyset$]；其上下文无关规则由 #box[$R$] 中的细化规则构造：先用标准上下文无关算法消除无用规则（即不能参与成功推导的规则），然后移除它们的功能标注。#box[$G_a$] 中的上下文无关推导恰好对应于 #box[$G$] 中所有 f-描写可满足的 c-结构。由于细化范畴中的特征指定符长度受语法参数 #box[$cal(L)$] 限制，#box[$|G_a|$] 只比 #box[$|G|$] 多项式地增大，其空性可以在多项式时间内判定。我们还注意到，如果不从 #box[$R$] 的有用规则中移除标注，那么带有这些仍带标注规则的语法的 f-结构集合将恰好是 #box[$G$] 的 f-结构。

#sec[致谢]

本章受益于 John Maxwell、Mary Dalrymple 以及三位匿名审稿人的有益评论和建议。

#refhead()

#refitem[Berwick, Robert C. 1982. Computational complexity and Lexical-Functional Grammar. American Journal of Computational Linguistics 8(3–4). 97–109. DOI: 10.3115/981923.981926.]

#refitem[Bresnan, Joan, Ash Asudeh, Ida Toivonen & Stephen Wechsler. 2016. Lexical-Functional Syntax. 2nd edn. (Blackwell Textbooks in Linguistics 16). Malden, MA: Wiley-Blackwell.]

#refitem[Bresnan, Joan, Ronald M. Kaplan, Stanley Peters & Annie Zaenen. 1982. Cross-serial dependencies in Dutch. Linguistic Inquiry 13(4). 613–635. https://www.jstor.org/stable/4178298. Reprinted in Savitch, Bach, Marsh & Safran-Naveh (1987: 286-319).]

#refitem[Chomsky, Noam. 1953. Systems of syntactic analysis. Journal of Symbolic Logic 18(3). 242–256. DOI: 10.2307/2267409.]

#refitem[Crouch, Richard, Mary Dalrymple, Ronald M. Kaplan, Tracy Holloway King, John T. III Maxwell & Paula S. Newman. 2011. XLE Documentation. Xerox Palo Alto Research Center. Palo Alto, CA. https://ling.sprachwiss.uni-konstanz.de/pages/xle/doc/xle_toc.html.]

#refitem[Culy, Christopher D. 1985. The complexity of the vocabulary of Bambara. Linguistics and Philosophy 8. 345–351.]

#refitem[Dalrymple, Mary (ed.). 1999. Semantics and syntax in Lexical Functional Grammar: The resource logic approach (Language, Speech, and Communication). Cambridge, MA: The MIT Press. DOI: 10.7551/mitpress/6169.001.0001.]

#refitem[Dalrymple, Mary. 2001. Lexical Functional Grammar (Syntax and Semantics 34). New York: Academic Press. DOI: 10.1163/9781849500104.]

#refitem[Dalrymple, Mary, Ronald M. Kaplan & Tracy Holloway King. 2015. Economy of Expression as a principle of syntax. Journal of Language Modelling 3(2). 377–412. DOI: 10.15398/jlm.v3i2.82.]

#refitem[Dalrymple, Mary, Ronald M. Kaplan, John T. III Maxwell & Annie Zaenen (eds.). 1995. Formal issues in Lexical-Functional Grammar. Stanford: CSLI Publications.]

#refitem[Dalrymple, Mary, John Lamping & Vijay Saraswat. 1993. LFG semantics via constraints. In Proceedings of the 6th conference of the European chapter of the ACL (EACL 1993), 97–105. Association for Computational Linguistics. DOI: 10.3115/976744.976757.]

#refitem[Fang, Ji & Peter Sells. 2007. A formal analysis of the verb copy construction in Chinese. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’07 conference, 198–213. Stanford: CSLI Publications.]

#refitem[Halvorsen, Per-Kristian & Ronald M. Kaplan. 1988. Projections and semantic description in Lexical-Functional Grammar. In Proceedings of the International Conference on Fifth Generation Computer Systems, 1116–1122. Tokyo. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 279–292).]

#refitem[Haug, Dag & Tatiana Nikitina. 2012. The many cases of non-finite subjects: The challenge of “dominant” participles. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’12 conference, 292–311. Stanford: CSLI Publications.]

#refitem[Jaeger, Efrat, Nissim Francez & Shuly Wintner. 2005. Unification grammars and off-line parsability. Journal of Logic, Language and Information 14(2). 199–234. DOI: 10.1007/s10849-005-4511-1.]

#refitem[Johnson, Mark. 1986. The LFG treatment of discontinuity and the double infinitive construction in Dutch. In Proceedings of the 5th West Coast Conference on Formal Linguistics, 102–118. Stanford: CSLI Publications.]

#refitem[Johnson, Mark. 1988. Attribute-value logic and the theory of grammar. Stanford: CSLI Publications.]

#refitem[Kallmeyer, Laura. 2010. On mildly context-sensitive non-linear rewriting. Research on Language and Computation 8. 341–363. DOI: 10.1007/s11168-011-9081-6.]

#refitem[Kaplan, Ronald M. 1987. Three seductions of computational psycholinguistics. In Peter Whitelock, Mary McGee Wood, Harold L. Somers, Rod Johnson & Paul Bennett (eds.), Linguistic theory and computer applications, 149–188. London: Academic Press. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 339–367).]

#refitem[Kaplan, Ronald M. 2019. Formal aspects of underspecified features. In Cleo Condoravdi & Tracy Holloway King (eds.), Tokens of meaning: Papers in honor of Lauri Karttunen, 349–369. Stanford: CSLI Publications.]

#refitem[Kaplan, Ronald M. 2023. Unbounded dependencies. In Mary Dalrymple (ed.), Handbook of Lexical Functional Grammar, 425–481. Berlin: Language Science Press. DOI: 10.5281/zenodo.10185954.]

#refitem[Kaplan, Ronald M. & Joan Bresnan. 1982. Lexical-Functional Grammar: A formal system for grammatical representation. In Joan Bresnan (ed.), The mental representation of grammatical relations, 173–281. Cambridge, MA: The MIT Press. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 29–130).]

#refitem[Kaplan, Ronald M. & John T. III Maxwell. 1988. Constituent coordination in Lexical-Functional Grammar. In COLING ’88: Proceedings of the 12th Conference on Computational Linguistics, 303–305. Budapest. DOI: 10.3115/991635.991696. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 199–210).]

#refitem[Kaplan, Ronald M. & John T. III Maxwell. 1996. LFG Grammar Writer’s Workbench. Xerox Palo Alto Research Center. Palo Alto, CA. https://www.researchgate.net/profile/John_Maxwell5/publication/2760068_Grammar_Writer’s_Workbench/links/0c96052405e97928e9000000.pdf.]

#refitem[Kaplan, Ronald M. & Jürgen Wedekind. 2000. LFG generation produces context-free languages. In COLING 2000 volume 1: The 18th International Conference on Computational Linguistics, 425–431. DOI: 10.3115/990820.990882.]

#refitem[Kaplan, Ronald M. & Jürgen Wedekind. 2019. Tractability and discontinuity. In Miriam Butt, Tracy Holloway King & Ida Toivonen (eds.), Proceedings of the LFG ’19 Conference, 130–148. Stanford: CSLI Publications.]

#refitem[Kaplan, Ronald M. & Jürgen Wedekind. 2020. Zipper-driven parsing for LFG grammars. In Miriam Butt & Ida Toivonen (eds.), Proceedings of the LFG ’20 conference, 169–189. Stanford: CSLI Publications.]

#refitem[Kaplan, Ronald M. & Annie Zaenen. 1989. Long-distance dependencies, constituent structure, and functional uncertainty. In Mark Baltin & Anthony Kroch (eds.), Alternative conceptions of phrase structure, 17–42. Chicago: University of Chicago Press. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 137–165).]

#refitem[Kuhn, Jonas. 2003. Optimality-Theoretic Syntax – A declarative approach. Stanford: CSLI Publications.]

#refitem[Lang, Bernard. 1994. Recognition can be harder than parsing. Computational Intelligence 10(4). 486–494. DOI: 10.1111/j.1467-8640.1994.tb00011.x.]

#refitem[Maxwell, John T. III & Ronald M. Kaplan. 1996. Unification-based parsers that automatically take advantage of context freeness. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’96 conference, 1–31. Stanford: CSLI Publications.]

#refitem[Nishino, Tetsuro. 1991. Mathematical analysis of Lexical-Functional Grammars — complexity, parsability, and learnability. Language Research 27(1). 867–915.]

#refitem[Przepiórkowski, Adam & Agnieszka Patejuk. 2012. The puzzle of case agreement between numeral phrases and predicative adjectives in Polish. In Miriam Butt & Tracy Holloway King (eds.), Proceedings of the LFG ’12 conference, 490–502. Stanford: CSLI Publications.]

#refitem[Roach, Kelly. 1983. LFG languages over a one-letter alphabet. Unpublished manuscript, Xerox Palo Alto Research Center.]

#refitem[Savitch, Walter J., Emmon W. Bach, William Marsh & Gila Safran-Naveh (eds.). 1987. The formal complexity of natural language (Studies in Linguistics and Philosophy). Dordrecht: Springer. DOI: 10.1007/978-94-009-3401-6.]

#refitem[Seki, Hiroyuki, Ryuichi Nakanishi, Yuichi Kaji, Sachiko Ando & Tadao Kasami. 1993. Parallel multiple context-free grammars, finite-state translation systems, and polynomial-time recognizable subclasses of Lexical-Functional Grammars. In Proceedings of the 31st annual meeting of the Association for Computational Linguistics, 130–139. Columbus, OH: Association for Computational Linguistics. DOI: 10.3115/981574.981592.]

#refitem[Shieber, Stuart M. 1985. Evidence against the context-freeness of natural language. Linguistics and Philosophy 8(3). 333–343. DOI: 10.1007/978-94-009-3401-6_12.]

#refitem[Wedekind, Jürgen. 1999. Semantic-driven generation with LFG- and PATR-style grammar. Computational Linguistics 25(2). 277–281. https://www.aclweb.org/anthology/J99-2006.]

#refitem[Wedekind, Jürgen. 2014. On the universal generation problem for unification grammars. Computational Linguistics 40(3). 533–538. DOI: 10.1162/coli_a_00191.]

#refitem[Wedekind, Jürgen & Ronald M. Kaplan. 1996. Ambiguity-preserving generation with LFG- and PATR-style grammars. Computational Linguistics 22(4). 555–558. https://www.aclweb.org/anthology/J96-4005.]

#refitem[Wedekind, Jürgen & Ronald M. Kaplan. 2012. LFG generation by grammar specialization. Computational Linguistics 38(4). 867–915. DOI: 10.1162/coli_a_00113.]

#refitem[Wedekind, Jürgen & Ronald M. Kaplan. 2020. Tractable Lexical-Functional Grammar. Computational Linguistics 46(2). 515–569. DOI: 10.1162/coli_a_00384.]

#refitem[Wedekind, Jürgen & Ronald M. Kaplan. 2021. LFG generation from acyclic f-structures is NP-hard. Computational Linguistics. DOI: 10.1162/coli_a_00419.]

#refitem[Zaenen, Annie & Ronald M. Kaplan. 1995. Formal devices for linguistic generalizations: West Germanic word order in LFG. In Jennifer S. Cole, Georgia M. Green & Jerry L. Morgan (eds.), Linguistics and computation, 3–27. Stanford: CSLI Publications. Reprinted in Dalrymple, Kaplan, Maxwell & Zaenen (1995: 215–240).]

#refitem[Zweigenbaum, Pierre. 1988. Attributive adjectives, adjuncts and cyclic f-structures in Lexical-Functional Grammar. DIAM Rapport Interne RI-58a. Paris: Departement Intelligence Artificielle et Medecine.]
